import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heycrew/crew/actions.dart';
import 'package:heycrew/crew/feed.dart';
import 'package:heycrew/screens/connect_screen.dart';
import 'package:heycrew/screens/home_screen.dart';
import 'package:heycrew/screens/welcome_screen.dart';
import 'package:heycrew/ui/flutter.dart';
import 'package:heycrew/ui/look.dart';
import 'package:heycrew_client/heycrew_client.dart';

import 'crew_data.dart';

/// Remembers what the app told the crew.
class FakeActions implements CrewActions {
  final told = <String>[];

  @override
  Future<void> say(String text) async => told.add('say $text');

  @override
  Future<void> answer(Ask ask, AskAnswer answer, {String? text}) async {
    if (answer == AskAnswer.no) throw HubProblem(message: 'Too late.');
    told.add(['answer', answer.name, ?text].join(' '));
  }

  @override
  Future<void> stop() async => told.add('stop');

  @override
  Future<void> pickModel(String role, String model) async =>
      told.add('$role $model');

  @override
  Future<void> pickPermission(String role, String permission) async =>
      told.add('$role $permission');
}

const phone = Size(412, 917);
const smallPhone = Size(320, 568);
const laptop = Size(1280, 800);

void main() {
  late FakeActions actions;
  CrewFeed? feed;

  /// A test that puts everything away at the end, also the timer of an open question.
  void check(String name, Future<void> Function(WidgetTester) body) =>
      testWidgets(name, (tester) async {
        await body(tester);
        await tester.pumpWidget(const SizedBox());
        feed?.dispose();
        feed = null;
      });

  setUpAll(() async {
    for (final (family, file) in const [
      ('Gabarito', 'Gabarito'),
      ('Onest', 'Onest'),
      ('JetBrains Mono', 'JetBrainsMono'),
    ]) {
      await (FontLoader(
        family,
      )..addFont(rootBundle.load('assets/fonts/$file.ttf'))).load();
    }
  });

  Future<void> put(WidgetTester tester, Widget screen, Size size) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = size;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(MaterialApp(theme: theme(), home: screen));
    await tester.pump(const Duration(milliseconds: 500));
  }

  Future<void> show(
    WidgetTester tester,
    CrewUpdate update, {
    Size size = phone,
  }) async {
    actions = FakeActions();
    feed?.dispose();
    final shown = feed = CrewFeed(update.pc!)..apply(update);
    await put(
      tester,
      HomeScreen(feed: shown, actions: actions, onPcs: () {}),
      size,
    );
  }

  final talk = [
    entry(0, EntryKind.you, 'Add a forgot password page'),
    entry(1, EntryKind.said, 'It is on `crew/forgot`, **not** merged.'),
    entry(2, EntryKind.step, 'Reading pubspec.yaml'),
    entry(3, EntryKind.asked, 'Check it', to: 'reviewer'),
    entry(4, EntryKind.answered, 'One problem.', role: 'reviewer', to: 'lead'),
    entry(5, EntryKind.note, 'HeyAgent was closed on your PC.'),
  ];

  // Every state on every size. A line that doesn't fit makes the test fail.
  final states = {
    'nothing yet': all(pc()),
    'planning': all(
      pc(phase: CrewPhase.planning, role: 'lead', line: 'Reading a.dart'),
      entries: talk,
    ),
    'a plan': all(
      pc(phase: CrewPhase.planning),
      entries: talk,
      asks: [ask(AskKind.plan)],
    ),
    'a command': all(
      pc(phase: CrewPhase.building),
      entries: talk,
      asks: [ask(AskKind.command, title: 'flutter test ' * 60, cut: true)],
    ),
    'an edit outside the plan': all(
      pc(phase: CrewPhase.building),
      entries: talk,
      asks: [
        ask(AskKind.command, title: '/etc/hosts', what: 'change this file'),
      ],
    ),
    'checking': all(
      pc(
        phase: CrewPhase.checking,
        role: 'reviewer',
        line: 'Reading ${'very/long/' * 20}a.dart',
      ),
      entries: talk,
    ),
    'done': all(
      pc(phase: CrewPhase.done),
      of: task(endedAt: after(1700), done: true),
      entries: talk,
    ),
    'offline': all(pc(online: false), entries: talk),
    'nobody said hello': all(pc(online: false, crew: [])),
    'eight in the crew': all(
      pc(
        phase: CrewPhase.building,
        role: 'scout',
        crew: [
          for (final role in [
            'lead',
            'reviewer',
            'designer',
            'backend',
            'frontend',
            'tester',
            'security',
            'scout',
          ])
            member(role, available: role != 'tester'),
        ],
      ),
      entries: talk,
    ),
  };
  for (final MapEntry(key: name, value: update) in states.entries) {
    check('$name fits on every screen', (tester) async {
      for (final size in [phone, smallPhone, laptop]) {
        await show(tester, update, size: size);
        expect(tester.takeException(), isNull, reason: '$name at $size');
        await tester.pumpWidget(const SizedBox());
      }
    });
  }

  check('an idea goes into the box first and is sent on tap', (
    tester,
  ) async {
    await show(tester, all(pc()));
    await tester.tap(find.text('Review my last commit'));
    await tester.pump();
    expect(actions.told, isEmpty);
    await tester.tap(find.byTooltip('Send'));
    await tester.pump();
    expect(actions.told, ['say Review my last commit']);
  });

  check(
    'while a plan waits there is no message box, until you change it',
    (tester) async {
      await show(tester, states['a plan']!);
      expect(find.byType(TextField), findsNothing);
      await tester.tap(find.text('Change it'));
      await tester.pump();
      await tester.enterText(find.byType(TextField), 'No email');
      await tester.tap(find.byTooltip('Send'));
      await tester.pump();
      expect(actions.told, ['answer change No email']);
    },
  );

  check('a plan is approved with one tap', (tester) async {
    await show(tester, states['a plan']!);
    await tester.tap(find.text('Approve the plan'));
    await tester.pump();
    expect(actions.told, ['answer yes']);
  });

  check('a command takes the whole phone, and the chat is one tap away', (
    tester,
  ) async {
    await show(
      tester,
      all(
        pc(phase: CrewPhase.building),
        entries: talk.sublist(0, 1),
        asks: [ask(AskKind.command)],
      ),
    );
    expect(find.text('Can Lead run this command?'), findsOneWidget);
    expect(find.text('dart pub add mailer'), findsOneWidget);
    expect(find.text('Add a forgot password page'), findsNothing);
    await tester.tap(find.byTooltip('See the chat first'));
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.text('Add a forgot password page'), findsOneWidget);
    expect(find.byType(TextField), findsNothing);
    await tester.tap(find.text('Allow once'));
    await tester.pump();
    expect(actions.told, ['answer yes']);
  });

  check('when the hub says no, you read why', (tester) async {
    await show(tester, states['a plan']!);
    await tester.tap(find.text('No'));
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.text('Too late.'), findsOneWidget);
  });

  check('nothing can be sent to a PC that is off', (tester) async {
    await show(tester, states['offline']!);
    expect(find.text('Waiting for WORK-PC'), findsOneWidget);
    expect(find.byTooltip('Send'), findsNothing);
  });

  check('a busy crew can be stopped', (tester) async {
    await show(tester, states['planning']!);
    await tester.tap(find.text('Stop'));
    await tester.pump();
    expect(actions.told, ['stop']);
  });

  check(
    'the crew: another model, another permission, never "approve all"',
    (tester) async {
      await show(tester, all(pc()));
      await tester.tap(find.byTooltip('Your crew'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Reviewer'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Haiku'));
      await tester.tap(find.text('Ask first'));
      await tester.pump();
      expect(actions.told, ['reviewer haiku', 'reviewer ask']);
      expect(find.textContaining('Approve all'), findsNothing);
    },
  );

  check('the log opens and filters', (tester) async {
    await show(
      tester,
      all(
        pc(),
        entries: talk,
        asks: [ask(AskKind.command, answer: AskAnswer.yes)],
      ),
    );
    await tester.tap(find.byTooltip('Log'));
    await tester.pumpAndSettle();
    expect(find.text('You wrote'), findsOneWidget);
    await tester.tap(find.text('Commands'));
    await tester.pumpAndSettle();
    expect(find.text('You wrote'), findsNothing);
    expect(find.text('You allowed it'), findsOneWidget);
  });

  check('connect works from the sixth letter on', (tester) async {
    final codes = <String>[];
    Pc? paired;
    await put(
      tester,
      ConnectScreen(
        pair: (code) async {
          codes.add(code);
          return pc();
        },
        onPaired: (pc) => paired = pc,
      ),
      phone,
    );
    await tester.enterText(find.byType(TextField), 'k7q4');
    await tester.pump();
    await tester.tap(find.text('Connect'));
    expect(codes, isEmpty);
    await tester.enterText(find.byType(TextField), 'k7q-4 xm');
    await tester.pump();
    await tester.tap(find.text('Connect'));
    await tester.pump();
    expect(codes, ['K7Q4XM']);
    expect(paired, isNotNull);
  });

  check(
    'the first screen fits everywhere, and has downloads in a browser',
    (tester) async {
      for (final web in [true, false]) {
        for (final size in [phone, smallPhone, laptop, const Size(1000, 600)]) {
          await put(
            tester,
            WelcomeScreen(
              onSignIn: () {},
              onDemo: () async {},
              onHub: () {},
              web: web,
              hub: 'https://hub.example.com/',
            ),
            size,
          );
          expect(tester.takeException(), isNull, reason: '$web at $size');
        }
        expect(find.text('Download for Android'), findsWidgets);
      }
    },
  );
}
