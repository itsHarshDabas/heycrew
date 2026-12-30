import 'dart:async';
import 'dart:io';

import 'package:heycrew_client/heycrew_client.dart';
import 'package:heycrew_gateway/heycrew_gateway.dart';
import 'package:path/path.dart' as p;
import 'package:test/test.dart';

/// Answers like HeyAgent does, without any agents.
class FakeHeyAgent {
  final sent = <Map<String, Object?>>[];
  late Foreman foreman;
  bool obeys = true;
  bool muted = false;
  final modes = {
    'lead': 'ask',
    'reviewer': 'ask',
    'designer': 'approve-all',
    'claude': 'approve-all',
  };

  Map<String, dynamic> snapshot() => {
    'type': 'snapshot',
    'muted': muted,
    'approval': null,
    'agents': [
      for (final MapEntry(:key, :value) in modes.entries)
        <String, dynamic>{
          'name': key,
          'label': key[0].toUpperCase() + key.substring(1),
          'type': 'claude-code',
          'model': 'opus',
          'model_name': 'Opus',
          'permission': value,
          'permissions': [
            for (final id in ['ask', 'read-only', 'approve-all'])
              {'id': id, 'available': true},
          ],
          'available': true,
        },
    ],
  };

  void send(Map<String, Object?> command) {
    sent.add(command);
    scheduleMicrotask(() {
      if (command['cmd'] == 'set_permission' && obeys) {
        modes['${command['agent']}'] = '${command['mode']}';
        foreman.heard(snapshot());
      }
      if (command['cmd'] == 'mute') {
        muted = command['value'] == true;
        foreman.heard({'type': 'state', 'muted': muted});
      }
      if (command['cmd'] == 'approval_decide') {
        foreman.heard({
          'type': 'approval_result',
          'id': command['id'],
          'decision': command['decision'],
        });
      }
    });
  }

  List<String> get texts => [
    for (final c in sent)
      if (c['cmd'] == 'text') '${c['text']}',
  ];
  Iterable<Map<String, Object?>> of(String cmd) =>
      sent.where((c) => c['cmd'] == cmd);
}

const plan =
    'Here it is.\nPLAN: Reset page\n1. Build it (Lead)\n2. Check it (Reviewer)';

void main() {
  late FakeHeyAgent heyAgent;
  late Foreman foreman;
  late List<GatewayEvent> hub;
  late Directory project;

  Iterable<T> told<T extends GatewayEvent>() => hub.whereType<T>();
  Future<void> settle([int ms = 5]) =>
      Future<void>.delayed(Duration(milliseconds: ms));

  void lead(String type, [Map<String, dynamic> more = const {}]) =>
      foreman.heard({'type': type, 'agent': 'lead', ...more});
  void replies(String text) =>
      lead('transcript', {'role': 'agent', 'text': text});
  void asks(String id, String tool, String detail, {String agent = 'lead'}) =>
      foreman.heard({
        'type': 'approval',
        'id': id,
        'agent': agent,
        'tool': tool,
        'summary': 'Doing it',
        'detail': detail,
        'expires': DateTime.now().millisecondsSinceEpoch / 1000 + 240,
      });

  Foreman make({Duration planWait = const Duration(hours: 1)}) {
    hub = [];
    heyAgent = FakeHeyAgent();
    foreman = Foreman(
      hello: heyAgent.snapshot(),
      tellHeyAgent: heyAgent.send,
      tellHub: (e) => hub.add(e),
      projectOf: (_) => project.path,
      settle: const Duration(milliseconds: 20),
      patience: const Duration(milliseconds: 50),
      planWait: planWait,
    );
    return heyAgent.foreman = foreman;
  }

  setUp(() async {
    project = Directory.systemTemp.createTempSync('heycrew');
    make();
    await settle();
  });
  tearDown(() {
    foreman.dispose();
    project.deleteSync(recursive: true);
  });

  Future<void> approved() async {
    await foreman.command(SayToLead(text: 'Add a reset page'));
    replies(plan);
    await foreman.command(
      AnswerAsk(key: told<AskOpened>().last.key, answer: AskAnswer.yes),
    );
    await settle();
  }

  test('the crew only reads until a plan is approved', () async {
    expect(heyAgent.modes['claude'], 'approve-all', reason: 'not in the crew');
    expect(heyAgent.modes['designer'], 'read-only');
    await foreman.command(SayToLead(text: 'Add a reset page'));
    expect(heyAgent.texts.single, startsWith('Add a reset page'));
    expect(heyAgent.modes['lead'], 'read-only');

    replies(plan);
    final asked = told<AskOpened>().single;
    expect((asked.kind, asked.title), (AskKind.plan, 'Reset page'));
    expect(heyAgent.modes['lead'], 'read-only');

    await foreman.command(AnswerAsk(key: asked.key, answer: AskAnswer.yes));
    expect(heyAgent.modes['lead'], 'ask');
    expect(heyAgent.modes['reviewer'], 'read-only');
    expect(heyAgent.modes['designer'], 'read-only', reason: 'not in the plan');
    expect(heyAgent.texts.last, contains('work with Reviewer'));
  });

  test('nothing starts when HeyAgent doesn’t hold them back', () async {
    heyAgent.modes['lead'] = 'ask';
    foreman.heard(heyAgent.snapshot());
    heyAgent.obeys = false;
    await foreman.command(SayToLead(text: 'Do it'));
    expect(heyAgent.texts, isEmpty);
    expect(told<PhaseChanged>().last.phase, CrewPhase.stopped);
  });

  test('a no to the plan, and none at all, change nothing', () async {
    await foreman.command(SayToLead(text: 'Do it'));
    replies(plan);
    await foreman.command(
      AnswerAsk(key: told<AskOpened>().single.key, answer: AskAnswer.no),
    );
    expect(heyAgent.texts, hasLength(1));
    expect(told<PhaseChanged>().last.phase, CrewPhase.stopped);
    foreman.dispose();

    make(planWait: const Duration(milliseconds: 20));
    await settle();
    await foreman.command(SayToLead(text: 'Do it'));
    replies(plan);
    await settle(60);
    expect(told<AskClosed>().single.answer, AskAnswer.timeout);
    await foreman.command(
      AnswerAsk(key: told<AskOpened>().single.key, answer: AskAnswer.yes),
    );
    expect(heyAgent.texts, hasLength(1), reason: 'too late');
    expect(heyAgent.modes['lead'], 'read-only');
  });

  test('a changed plan has to be approved again', () async {
    await foreman.command(SayToLead(text: 'Do it'));
    replies(plan);
    await foreman.command(
      AnswerAsk(
        key: told<AskOpened>().single.key,
        answer: AskAnswer.change,
        text: 'In blue',
      ),
    );
    expect(heyAgent.texts.last, contains('In blue'));
    expect(heyAgent.modes['lead'], 'read-only');
    replies(plan);
    expect(told<AskOpened>(), hasLength(2));
  });

  test('edits in the project go through, everything else asks', () async {
    await approved();
    asks('e1', 'Edit', p.join(project.path, 'a.dart'));
    await settle();
    expect(heyAgent.of('approval_decide').single['decision'], 'allow');
    expect(told<AskOpened>().where((a) => a.kind == AskKind.command), isEmpty);

    asks('e2', 'Write', '/etc/passwd');
    asks('c1', 'Bash', 'dart test');
    await settle();
    expect(heyAgent.of('approval_decide'), hasLength(1));
    final asked = told<AskOpened>().last;
    expect((asked.key, asked.title, asked.what), ('c1', 'dart test', ''));

    await foreman.command(AnswerAsk(key: 'c1', answer: AskAnswer.yes));
    expect(heyAgent.sent.last, {
      'cmd': 'approval_decide',
      'id': 'c1',
      'decision': 'allow',
    });
  });

  test('says so when a command is longer than what HeyAgent tells', () async {
    await approved();
    asks('c1', 'Bash', 'x' * 400);
    expect(told<AskOpened>().last.cut, isTrue);
  });

  test('no answer to a command ends as a no', () async {
    await approved();
    asks('c1', 'Bash', 'git push');
    foreman.heard({
      'type': 'approval_result',
      'id': 'c1',
      'decision': 'timeout',
    });
    expect(told<AskClosed>().single.answer, AskAnswer.timeout);
    replies('I didn’t push.');
    await settle(60);
    expect(told<PhaseChanged>().last.line, contains('No answer'));
    expect(heyAgent.modes['lead'], 'read-only');
  });

  test('works with the Reviewer and is done after that', () async {
    await approved();
    lead('partial', {'text': 'Starting. '});
    lead('activity', {'text': 'Editing a.dart'});
    replies('Asking Reviewer.');
    foreman.heard({
      'type': 'team_message',
      'kind': 'ask',
      'agent': 'lead',
      'to': 'reviewer',
      'text': 'Check it',
    });
    await settle(60);
    expect(told<PhaseChanged>().last.phase, CrewPhase.checking);
    foreman.heard({
      'type': 'team_message',
      'kind': 'answer',
      'agent': 'reviewer',
      'to': 'lead',
      'text': 'Fine',
    });
    replies('All done.');
    await settle(60);
    expect(told<PhaseChanged>().last.phase, CrewPhase.done);
    expect(
      [for (final e in told<EntryAdded>()) (e.kind, e.role, e.text)],
      [
        (EntryKind.said, 'lead', 'Here it is.'),
        (EntryKind.said, 'lead', 'Starting.'),
        (EntryKind.step, 'lead', 'Editing a.dart'),
        (EntryKind.said, 'lead', 'Asking Reviewer.'),
        (EntryKind.asked, 'lead', 'Check it'),
        (EntryKind.answered, 'reviewer', 'Fine'),
        (EntryKind.said, 'lead', 'All done.'),
      ],
    );
    expect(heyAgent.modes['lead'], 'read-only', reason: 'the task is over');
    expect(heyAgent.muted, isFalse);
  });

  test('stops when the Lead writes to an agent outside the crew', () async {
    await foreman.command(SayToLead(text: 'Use the claude api'));
    foreman.heard({
      'type': 'team_message',
      'kind': 'ask',
      'agent': 'lead',
      'to': 'claude',
      'text': 'Do it for me',
    });
    expect(heyAgent.of('stop').single['cancel'], isTrue);
    expect(told<PhaseChanged>().last.phase, CrewPhase.stopped);
  });

  test('a message never answers a question by accident', () async {
    foreman.heard({'type': 'approval', 'id': 'x', 'agent': 'claude'});
    await foreman.command(SayToLead(text: 'yes please add it'));
    expect(heyAgent.texts, isEmpty);
    foreman.heard({'type': 'approval_result', 'id': 'x', 'decision': 'deny'});
    await approved();
    expect(heyAgent.texts, hasLength(2));
  });

  test('stop closes the open question', () async {
    await approved();
    asks('c1', 'Bash', 'dart test');
    await foreman.command(StopCrew());
    expect(told<AskClosed>().single.key, 'c1');
    expect(heyAgent.of('stop'), isNotEmpty);
    expect(heyAgent.modes['lead'], 'read-only');
    lead('activity', {'text': 'Editing b.dart'});
    expect(
      told<EntryAdded>().map((e) => e.text),
      isNot(contains('Editing b.dart')),
    );
  });

  test('refuses "approve all"', () async {
    await foreman.command(
      PickPermission(role: 'lead', permission: 'approve-all'),
    );
    await approved();
    expect(heyAgent.modes['lead'], 'ask');
    expect(
      heyAgent.of('set_permission').map((c) => c['mode']),
      isNot(contains('approve-all')),
    );
  });

  test('tells a failed turn from trouble with the voice', () async {
    await approved();
    lead('error', {'message': 'Playback failed'});
    lead('activity', {'text': 'Editing a.dart'});
    foreman.heard(heyAgent.snapshot());
    expect(foreman.busy, isTrue);
    lead('error', {'message': 'Claude is not signed in'});
    foreman.heard(heyAgent.snapshot());
    expect(foreman.busy, isFalse);
    expect(told<EntryAdded>().last.text, 'Claude is not signed in');
  });

  test('a question is answered with a reply, not a plan', () async {
    await foreman.command(SayToLead(text: 'What is this?'));
    replies('A Flutter app.');
    await settle(60);
    expect(told<AskOpened>(), isEmpty);
    expect(told<PhaseChanged>().last.phase, CrewPhase.ready);
  });
}
