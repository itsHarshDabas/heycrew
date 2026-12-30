@Tags(['end-to-end'])
@Timeout(Duration(minutes: 2))
library;

import 'dart:async';
import 'dart:io';

import 'package:heycrew_client/heycrew_client.dart';
import 'package:heycrew_gateway/heycrew_gateway.dart';
import 'package:path/path.dart' as p;
import 'package:test/test.dart';

/// Phone, hub, gateway and HeyAgent, all real. Only the AI is played by `fake/claude.py`.
///
/// Needs HeyAgent (`pip install hey-agent`) and a running hub in development mode:
///   HEYCREW_TEST_HUB=http://localhost:8080/ dart test -t end-to-end
void main() {
  final hub = Platform.environment['HEYCREW_TEST_HUB'];
  final skip = hub == null ? 'Set HEYCREW_TEST_HUB to run this' : null;

  test(
    'an idea goes from the phone to the PC and back, until it is done',
    () async {
      final temp = Directory.systemTemp.createTempSync('heycrew-e2e');
      addTearDown(() => temp.deleteSync(recursive: true));
      final project = Directory(p.join(temp.path, 'project'))..createSync();
      File(p.join(project.path, 'main.dart')).writeAsStringSync('// app\n');
      final home = Directory(p.join(temp.path, 'heyagent'))..createSync();

      final config =
          addCrew(
            '[audio]\nenabled = false\n',
            folder: project.path,
          ).text.replaceAll(
            'type = "claude-code"',
            'type = "claude-code"\ncommand = "${p.absolute('test/fake/claude.py')}"',
          );
      File(p.join(home.path, 'config.toml')).writeAsStringSync(config);
      final daemon = await Process.start(
        'heyagent',
        ['run', '--quiet'],
        environment: {'HEYAGENT_HOME': home.path},
      );
      addTearDown(() async {
        // It tidies up its folder while it stops, so that has to end before the folder is deleted.
        daemon.kill();
        await daemon.exitCode.timeout(
          const Duration(seconds: 15),
          onTimeout: () {
            daemon.kill(ProcessSignal.sigkill);
            return daemon.exitCode;
          },
        );
      });
      unawaited(daemon.stderr.pipe(stderr));
      unawaited(daemon.stdout.drain<void>());
      await _until(() => File(p.join(home.path, 'control.json')).existsSync());

      final lines = <String>[];
      final gateway = Gateway(
        hub: hub!,
        settings: Settings.load(Directory(p.join(temp.path, 'heycrew'))),
        heyAgent: home,
        pcName: 'TEST-PC',
        print: lines.add,
        retry: const Duration(milliseconds: 200),
      );
      final running = gateway.run();
      addTearDown(() async {
        gateway.stop();
        await running;
      });

      final phone = await _signIn(hub, '${temp.path.hashCode}@example.com');
      await _until(() => lines.any((l) => l.contains('Type this code')));
      final code = RegExp(
        r'(?:[A-Z0-9] ){5}[A-Z0-9]',
      ).firstMatch(lines.join('\n'))![0]!.replaceAll(' ', '');
      final pc = await phone.crew.pair(code);

      Pc? now;
      final entries = <UuidValue, Entry>{};
      final asks = <UuidValue, Ask>{};
      final watching = phone.crew.watch(pc.id!).listen((u) {
        now = u.pc ?? now;
        for (final e in u.entries) {
          entries[e.id!] = e;
        }
        for (final a in u.asks) {
          asks[a.id!] = a;
        }
      });
      addTearDown(watching.cancel);
      Ask? open() => asks.values.where((a) => a.answer == null).firstOrNull;
      bool made(String file) => File(p.join(project.path, file)).existsSync();

      await _until(() => now?.online ?? false, 'the PC');
      expect(now!.crew.map((m) => m.role), containsAll(['lead', 'reviewer']));

      final sent = DateTime.now();
      await phone.crew.say(pc.id!, 'Add a reset page');
      await _until(() => open()?.kind == AskKind.plan, 'the plan');
      printOnFailure('Plan after ${DateTime.now().difference(sent)}');
      expect(open()!.steps.map((s) => s.role), ['lead', 'reviewer']);
      expect(
        made('too-early.dart'),
        isFalse,
        reason: 'read-only before the plan',
      );

      await phone.crew.answer(pc.id!, open()!.id!, AskAnswer.yes);
      await _until(() => open()?.kind == AskKind.command, 'the command');
      expect(made('reset_page.dart'), isTrue, reason: 'the plan covers this');
      expect(made('command-ran'), isFalse);
      expect(open()!.title, 'touch command-ran && echo done');
      final left = open()!.expiresAt.difference(DateTime.now()).inSeconds;
      expect(left, inInclusiveRange(200, 240));

      await phone.crew.answer(pc.id!, open()!.id!, AskAnswer.yes);
      await _until(() => now!.phase == CrewPhase.done, 'the end');
      expect(made('command-ran'), isTrue);
      expect(entries.values.map((e) => (e.kind, e.role)), [
        (EntryKind.you, ''),
        (EntryKind.step, 'lead'),
        (EntryKind.step, 'lead'),
        (EntryKind.said, 'lead'),
        (EntryKind.said, 'lead'),
        (EntryKind.step, 'lead'),
        (EntryKind.step, 'lead'),
        (EntryKind.said, 'lead'),
        (EntryKind.asked, 'lead'),
        (EntryKind.step, 'reviewer'),
        (EntryKind.answered, 'reviewer'),
        (EntryKind.said, 'lead'),
      ]);

      // A second task, and this time the command is refused.
      File(p.join(project.path, 'command-ran')).deleteSync();
      await phone.crew.say(pc.id!, 'And again');
      await _until(() => open()?.kind == AskKind.plan, 'the second plan');
      await phone.crew.answer(pc.id!, open()!.id!, AskAnswer.yes);
      await _until(() => open()?.kind == AskKind.command, 'the command');
      await phone.crew.answer(pc.id!, open()!.id!, AskAnswer.no);
      await _until(() => now!.phase == CrewPhase.stopped, 'the stop');
      expect(made('command-ran'), isFalse);
      printOnFailure(
        entries.values.map((e) => '${e.kind.name} ${e.text}').join('\n'),
      );
      expect(now!.line, contains('You said no'));

      // Removing the PC cuts it off.
      await phone.crew.forget(pc.id!);
      await _until(
        () => lines.any((l) => l.contains('removed')),
        'the goodbye',
      );
    },
    skip: skip,
  );
}

Future<void> _until(bool Function() ok, [String what = '']) async {
  final end = DateTime.now().add(const Duration(seconds: 30));
  while (!ok()) {
    if (DateTime.now().isAfter(end)) fail('Waited too long for $what');
    await Future<void>.delayed(const Duration(milliseconds: 20));
  }
}

class _Token implements ClientAuthKeyProvider {
  _Token(this.token);
  final String token;
  @override
  Future<String?> get authHeaderValue async =>
      wrapAsBearerAuthHeaderValue(token);
}

/// Signs up with a password. The code that would be emailed is in the hub's log, in development mode.
Future<Client> _signIn(String hub, String email) async {
  final log = File(Platform.environment['HEYCREW_TEST_HUB_LOG']!);
  final client = Client(hub);
  final request = await client.emailIdp.startRegistration(email: email);
  String? code;
  await _until(() {
    code = RegExp(
      '${RegExp.escape(email)}: <([^>]+)>',
    ).allMatches(log.readAsStringSync()).lastOrNull?[1];
    return code != null;
  }, 'the code');
  final token = await client.emailIdp.verifyRegistrationCode(
    accountRequestId: request,
    verificationCode: code!,
  );
  final signedIn = await client.emailIdp.finishRegistration(
    registrationToken: token,
    password: 'a-long-password-1',
  );
  return client..authKeyProvider = _Token(signedIn.token);
}
