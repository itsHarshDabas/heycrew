import 'dart:async';

import 'package:heycrew_server/src/demo/demo_crew.dart';
import 'package:heycrew_server/src/generated/protocol.dart';
import 'package:serverpod/serverpod.dart';
import 'package:test/test.dart';

import 'test_tools/serverpod_test_tools.dart';

const secret = '0123456789abcdef0123456789abcdef0123456789abcdef';
final harsh = UuidValue.fromString('550e8400-e29b-41d4-a716-446655440000');
final stranger = UuidValue.fromString('550e8400-e29b-41d4-a716-446655440001');

final crew = [
  for (final (role, permission) in [('lead', 'ask'), ('reviewer', 'read-only')])
    CrewMember(
      role: role,
      label: role,
      brain: 'Claude',
      models: [ModelChoice(id: 'opus', name: 'Opus')],
      permission: permission,
      permissions: ['read-only', 'ask'],
    ),
];

/// Keeps the newest version of everything, the way the app does.
class Phone {
  Phone(Stream<CrewUpdate> updates) {
    _sub = updates.listen((u) {
      pc = u.pc ?? pc;
      for (final e in u.entries) {
        entries[e.id!] = e;
      }
      for (final a in u.asks) {
        asks[a.id!] = a;
      }
      for (final t in u.tasks) {
        tasks[t.id!] = t;
      }
    });
  }

  late final StreamSubscription<CrewUpdate> _sub;
  Pc? pc;
  final entries = <UuidValue, Entry>{};
  final asks = <UuidValue, Ask>{};
  final tasks = <UuidValue, CrewTask>{};

  Iterable<Ask> get open => asks.values.where((a) => a.answer == null);

  Future<void> until(bool Function() ok, [String what = '']) async {
    final end = DateTime.now().add(const Duration(seconds: 8));
    while (!ok()) {
      if (DateTime.now().isAfter(end)) {
        fail('Waited too long for $what. Phase: ${pc?.phase}, ${pc?.line}');
      }
      await Future<void>.delayed(const Duration(milliseconds: 10));
    }
  }

  Future<void> close() => _sub.cancel();
}

void main() {
  withServerpod('The hub', rollbackDatabase: RollbackDatabase.disabled, (
    guest,
    endpoints,
  ) {
    TestSessionBuilder as(UuidValue user) => guest.copyWith(
      authentication: AuthenticationOverride.authenticationInfo('$user', {}),
    );
    final me = as(harsh);

    tearDown(() async {
      await DemoCrew.allToSleep();
      final session = guest.build();
      await Pc.db.deleteWhere(session, where: (t) => Constant.bool(true));
      await Pairing.db.deleteWhere(session, where: (t) => Constant.bool(true));
    });

    Future<Pc> paired() async {
      final code = await endpoints.gateway.requestCode(guest, secret, 'MY-PC');
      return endpoints.crew.pair(me, code.toLowerCase());
    }

    group('pairing', () {
      test('links a PC to whoever types its code, once', () async {
        final code = await endpoints.gateway.requestCode(guest, secret, 'PC');
        expect(code, matches(RegExp(r'^[A-Z2-9]{6}$')));
        expect(await endpoints.gateway.isPaired(guest, secret), isFalse);
        final pc = await endpoints.crew.pair(me, code);
        expect(pc.name, 'PC');
        expect(await endpoints.gateway.isPaired(guest, secret), isTrue);
        await expectLater(
          endpoints.crew.pair(as(stranger), code),
          throwsA(isA<HubProblem>()),
        );
        expect(await endpoints.crew.pcs(as(stranger)), isEmpty);
      });

      test('refuses a code that ran out', () async {
        final code = await endpoints.gateway.requestCode(guest, secret, 'PC');
        await Pairing.db.updateWhere(
          guest.build(),
          columnValues: (t) => [
            t.expiresAt(DateTime.now().subtract(const Duration(seconds: 1))),
          ],
          where: (t) => t.code.equals(code),
        );
        await expectLater(
          endpoints.crew.pair(me, code),
          throwsA(isA<HubProblem>()),
        );
      });

      test('stops somebody who guesses codes', () async {
        final guesser = as(UuidValue.fromString(const Uuid().v4()));
        for (var i = 0; i < 10; i++) {
          await expectLater(
            endpoints.crew.pair(guesser, 'AAAAA$i'),
            throwsA(isA<HubProblem>()),
          );
        }
        final code = await endpoints.gateway.requestCode(guest, secret, 'PC');
        await expectLater(
          endpoints.crew.pair(guesser, code),
          throwsA(
            isA<HubProblem>().having(
              (e) => e.message,
              'message',
              contains('Too many'),
            ),
          ),
        );
      });
    });

    test('keeps strangers and guests out', () async {
      final pc = await paired();
      final other = as(stranger);
      for (final attempt in <Future<void> Function()>[
        () => endpoints.crew.say(other, pc.id!, 'hi'),
        () => endpoints.crew.stop(other, pc.id!),
        () => endpoints.crew.forget(other, pc.id!),
        () => endpoints.crew.pickPermission(other, pc.id!, 'lead', 'ask'),
      ]) {
        await expectLater(attempt(), throwsA(isA<HubProblem>()));
      }
      await expectLater(
        endpoints.crew.watch(other, pc.id!).first,
        throwsA(isA<HubProblem>()),
      );
      await expectLater(
        endpoints.crew.pcs(guest),
        throwsA(isA<ServerpodUnauthenticatedException>()),
      );
      await expectLater(
        endpoints.gateway
            .connect(guest, 'x' * 48, const Stream<GatewayEvent>.empty())
            .toList(),
        throwsA(isA<NotPaired>()),
      );
    });

    group('with a PC', () {
      late Pc pc;
      late StreamController<GatewayEvent> events;
      late List<HubCommand> commands;
      late StreamSubscription<HubCommand> line;
      late Phone phone;

      GatewayHello hello({List<String> openAsks = const []}) => GatewayHello(
        pcName: 'MY-PC',
        crew: crew,
        phase: CrewPhase.ready,
        line: '',
        openAsks: openAsks,
      );

      Future<void> connect(GatewayHello first) async {
        events = StreamController<GatewayEvent>();
        commands = [];
        line = endpoints.gateway
            .connect(guest, secret, events.stream)
            .listen(commands.add);
        events.add(first);
        await phone.until(() => phone.pc?.online ?? false, 'the PC');
      }

      setUp(() async {
        pc = await paired();
        phone = Phone(endpoints.crew.watch(me, pc.id!));
        await phone.until(() => phone.pc != null, 'the snapshot');
        await connect(hello());
      });

      tearDown(() async {
        await phone.close();
        await line.cancel();
        await events.close();
      });

      test('a message makes the round trip', () async {
        await endpoints.crew.say(me, pc.id!, 'Add a page');
        await phone.until(() => commands.isNotEmpty, 'the command');
        expect((commands.single as SayToLead).text, 'Add a page');
        expect(phone.pc!.phase, CrewPhase.planning);
        events.add(
          EntryAdded(kind: EntryKind.said, role: 'lead', text: 'Hello!'),
        );
        await phone.until(() => phone.entries.length == 2, 'the answer');
        expect(phone.entries.values.map((e) => e.text), [
          'Add a page',
          'Hello!',
        ]);
        await expectLater(
          endpoints.crew.say(me, pc.id!, 'And another'),
          throwsA(isA<HubProblem>()),
        );
        events.add(
          PhaseChanged(phase: CrewPhase.done, role: 'lead', line: 'Took 1'),
        );
        await phone.until(
          () => phone.tasks.values.any((t) => t.done),
          'the end',
        );
      });

      AskOpened question(
        String key, {
        Duration wait = const Duration(minutes: 4),
      }) => AskOpened(
        key: key,
        kind: AskKind.command,
        role: 'lead',
        title: 'dart test',
        steps: [],
        expiresAt: DateTime.now().add(wait),
      );

      test('takes one answer to a question', () async {
        events.add(question('a'));
        await phone.until(() => phone.open.isNotEmpty, 'the question');
        final ask = phone.open.single;
        await endpoints.crew.answer(me, pc.id!, ask.id!, AskAnswer.yes);
        await phone.until(() => commands.isNotEmpty, 'the answer');
        final answer = commands.single as AnswerAsk;
        expect((answer.key, answer.answer), ('a', AskAnswer.yes));
        await expectLater(
          endpoints.crew.answer(me, pc.id!, ask.id!, AskAnswer.no),
          throwsA(isA<HubProblem>()),
        );
        expect(commands, hasLength(1));
      });

      test('refuses a late answer', () async {
        events.add(question('late', wait: const Duration(milliseconds: 1)));
        await phone.until(() => phone.open.isNotEmpty, 'the question');
        await expectLater(
          endpoints.crew.answer(
            me,
            pc.id!,
            phone.open.single.id!,
            AskAnswer.yes,
          ),
          throwsA(isA<HubProblem>()),
        );
        expect(commands, isEmpty);
      });

      test(
        'keeps a question through a short break, and drops the rest',
        () async {
          events
            ..add(question('kept'))
            ..add(question('gone'));
          await phone.until(() => phone.open.length == 2, 'the questions');
          await line.cancel();
          await phone.until(() => !phone.pc!.online, 'offline');
          await expectLater(
            endpoints.crew.say(me, pc.id!, 'Anybody there?'),
            throwsA(isA<HubProblem>()),
          );
          await connect(hello(openAsks: ['kept']));
          await phone.until(() => phone.open.length == 1, 'one to close');
          expect(phone.open.single.key, 'kept');
        },
      );

      test('never passes on "approve all"', () async {
        for (final mode in ['approve-all', '', 'own']) {
          await expectLater(
            endpoints.crew.pickPermission(me, pc.id!, 'lead', mode),
            throwsA(isA<HubProblem>()),
          );
        }
        expect(commands, isEmpty);
      });

      test('a second gateway takes over without going offline', () async {
        final old = line;
        final oldEvents = events;
        await connect(hello());
        await old.asFuture<void>().timeout(const Duration(seconds: 5));
        await Future<void>.delayed(const Duration(milliseconds: 200));
        expect(phone.pc!.online, isTrue);
        await oldEvents.close();
      });
    });

    group('the demo crew', () {
      late Pc pc;
      late Phone phone;

      setUp(() async {
        DemoCrew.pace = const Duration(milliseconds: 5);
        pc = await endpoints.crew.demo(me);
        phone = Phone(endpoints.crew.watch(me, pc.id!));
        await phone.until(() => phone.pc != null, 'the snapshot');
      });

      tearDown(() => phone.close());

      Future<Ask> nextAsk() async {
        await phone.until(() => phone.open.isNotEmpty, 'a question');
        return phone.open.first;
      }

      test('goes from an idea to done', () async {
        await endpoints.crew.say(me, pc.id!, 'Add a forgot password page');
        final plan = await nextAsk();
        expect(plan.kind, AskKind.plan);
        expect(plan.steps, hasLength(4));
        await endpoints.crew.answer(
          me,
          pc.id!,
          plan.id!,
          AskAnswer.change,
          text: 'Use our own colors',
        );
        final second = await nextAsk();
        expect(second.steps.map((s) => s.text), contains('Use our own colors'));
        await endpoints.crew.answer(me, pc.id!, second.id!, AskAnswer.yes);
        for (var i = 0; i < 2; i++) {
          final command = await nextAsk();
          expect(command.kind, AskKind.command);
          await endpoints.crew.answer(me, pc.id!, command.id!, AskAnswer.yes);
        }
        await phone.until(() => phone.pc!.phase == CrewPhase.done, 'done');
        expect(phone.pc!.line, contains('asked you four times'));
        expect(phone.tasks.values.single.title, 'Forgot password page');
      });

      test('stops at a no, and when told to', () async {
        await endpoints.crew.say(me, pc.id!, 'Something new');
        await endpoints.crew.answer(
          me,
          pc.id!,
          (await nextAsk()).id!,
          AskAnswer.no,
        );
        await phone.until(() => phone.pc!.phase == CrewPhase.stopped, 'no');
        await endpoints.crew.say(me, pc.id!, 'Something else');
        await nextAsk();
        await endpoints.crew.stop(me, pc.id!);
        await phone.until(() => phone.pc!.phase == CrewPhase.stopped, 'stop');
        expect(phone.open, isEmpty);
      });

      test('changes a model', () async {
        await endpoints.crew.pickModel(me, pc.id!, 'reviewer', 'haiku');
        await phone.until(
          () => phone.pc!.crew[1].modelName == 'Haiku',
          'the model',
        );
      });

      test('is cleaned up after some days', () async {
        await DemoCrew.cleanUp(guest.build());
        expect(await endpoints.crew.pcs(me), hasLength(1));
        await DemoCrew.cleanUp(guest.build(), olderThan: Duration.zero);
        expect(await endpoints.crew.pcs(me), isEmpty);
      });
    });
  });
}
