import 'dart:async';

import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../hub/hub.dart';
import 'demo_script.dart';

/// A crew that only pretends, for people without a PC to connect. It stands where the gateway would: it gets the
/// same commands and reports the same events, so the phone and the log can't tell the difference.
class DemoCrew {
  DemoCrew._(this._session, this._pcId, this._members);

  static final _awake = <UuidValue, DemoCrew>{};
  static const _sleepsAfter = Duration(minutes: 45);

  /// How long one step takes. Tests make it shorter.
  static Duration pace = const Duration(milliseconds: 1300);
  static const commandWait = Duration(minutes: 4);
  static const planWait = Duration(minutes: 30);

  final Session _session;
  final UuidValue _pcId;
  List<CrewMember> _members;
  late Timer _sleep;

  /// Grows with every task and every stop, so that an older task notices that it's over.
  int _run = 0;
  int _keys = 0;
  (String, Completer<AnswerAsk>)? _waiting;

  static const _models = [
    ('opus', 'Opus', 'For most work'),
    ('sonnet', 'Sonnet', 'For lighter work'),
    ('haiku', 'Haiku', 'The fastest'),
    ('fable', 'Fable', 'For the hardest tasks'),
  ];

  static List<CrewMember> get members => [
    for (final (role, label, model, name, permission) in const [
      ('lead', 'Lead', 'opus', 'Opus', 'ask'),
      ('reviewer', 'Reviewer', 'sonnet', 'Sonnet', 'read-only'),
      ('designer', 'Designer', 'sonnet', 'Sonnet', 'ask'),
    ])
      CrewMember(
        role: role,
        label: label,
        brain: 'Claude',
        model: model,
        modelName: name,
        models: [
          for (final (id, name, about) in _models)
            ModelChoice(id: id, name: name, about: about),
        ],
        permission: permission,
        permissions: ['read-only', 'ask'],
      ),
  ];

  /// Gets the crew of this visitor going, if it isn't.
  static Future<void> wakeUp(Session session, Pc pc) async {
    final pcId = pc.id!;
    final known = _awake[pcId];
    if (known != null) {
      known._stayAwake();
      return;
    }
    final own = await Serverpod.instance.createSession();
    final crew = _awake[pcId] = DemoCrew._(own, pcId, pc.crew);
    crew._sleep = Timer(_sleepsAfter, crew._goToSleep);
    own.messages.addListener(
      Hub.gateway(pcId),
      (command) => crew._on(command as HubCommand),
    );
    // Whatever it was doing before the hub restarted is gone.
    if (!const {CrewPhase.ready, CrewPhase.done, CrewPhase.stopped}.contains(
      pc.phase,
    )) {
      await crew._tell(
        GatewayHello(
          pcName: pc.name,
          crew: pc.crew,
          phase: CrewPhase.stopped,
          role: 'lead',
          line: 'The demo started over. Send your idea again',
          openAsks: [],
        ),
      );
    }
  }

  /// Old visitors, with everything they did.
  static Future<void> cleanUp(
    Session session, {
    Duration olderThan = const Duration(days: 2),
  }) => Pc.db.deleteWhere(
    session,
    where: (t) =>
        t.demo.equals(true) &
        (t.createdAt < DateTime.now().subtract(olderThan)),
  );

  static Future<void> allToSleep() async {
    for (final crew in _awake.values.toList()) {
      await crew._goToSleep();
    }
  }

  void _stayAwake() {
    _sleep.cancel();
    _sleep = Timer(_sleepsAfter, _goToSleep);
  }

  Future<void> _goToSleep() async {
    _run++;
    _sleep.cancel();
    _awake.remove(_pcId);
    await _session.close();
  }

  Future<void> _tell(GatewayEvent event) => Hub.receive(_session, _pcId, event);

  void _on(HubCommand command) {
    switch (command) {
      case SayToLead():
        unawaited(_guard(() => _work(command.text)));
      case AnswerAsk():
        final waiting = _waiting;
        if (waiting != null && waiting.$1 == command.key) {
          _waiting = null;
          waiting.$2.complete(command);
        }
      case StopCrew():
        unawaited(_guard(_stop));
      case PickModel():
        unawaited(
          _guard(
            () => _change(command.role, (m) {
              final model = m.models.firstWhere((x) => x.id == command.model);
              return m.copyWith(model: model.id, modelName: model.name);
            }),
          ),
        );
      case PickPermission():
        unawaited(
          _guard(
            () => _change(
              command.role,
              (m) => m.copyWith(permission: command.permission),
            ),
          ),
        );
    }
  }

  /// The visitor may be gone, or removed, while something still runs.
  Future<void> _guard(Future<void> Function() work) async {
    try {
      await work();
    } on _Over {
      // Stopped, or a newer task took its place.
    } catch (e, stackTrace) {
      if (!_awake.containsKey(_pcId)) return;
      _session.log(
        'The demo crew stumbled',
        level: LogLevel.warning,
        exception: e,
        stackTrace: stackTrace,
      );
    }
  }

  Future<void> _change(
    String role,
    CrewMember Function(CrewMember) change,
  ) async {
    _members = [for (final m in _members) m.role == role ? change(m) : m];
    await _tell(CrewChanged(crew: _members));
  }

  Future<void> _stop() async {
    _run++;
    final waiting = _waiting;
    _waiting = null;
    if (waiting != null) {
      await _tell(AskClosed(key: waiting.$1, answer: AskAnswer.no));
    }
    await _phase(CrewPhase.stopped, 'lead', 'You stopped the crew');
  }

  // ----------------------------------------------------------------------- a task

  Future<void> _work(String message) async {
    final run = ++_run;
    final started = DateTime.now();
    final task = taskFor(message);
    var asked = 0;

    for (final beat in task.looks) {
      await _play(run, beat, CrewPhase.planning);
    }
    var steps = task.plan;
    while (true) {
      asked++;
      final answer = await _ask(
        run,
        (key) => AskOpened(
          key: key,
          kind: AskKind.plan,
          role: 'lead',
          title: task.title,
          steps: steps,
          expiresAt: DateTime.now().add(planWait),
        ),
        planWait,
      );
      if (answer.answer == AskAnswer.yes) break;
      if (answer.answer != AskAnswer.change) {
        await _phase(
          CrewPhase.stopped,
          'lead',
          answer.answer == AskAnswer.timeout
              ? 'No answer, so nothing was changed'
              : 'You said no to the plan. Nothing was changed',
        );
        return;
      }
      await _phase(CrewPhase.planning, 'lead', 'Changing the plan');
      await _pause(run);
      await _play(
        run,
        const Says('Good point. Here’s the plan with your change in it.'),
        CrewPhase.planning,
      );
      steps = [
        ...steps.take(steps.length - 1),
        PlanStep(text: answer.text, role: 'lead'),
        steps.last,
      ];
    }

    for (final beat in task.build) {
      if (beat is! Asks) {
        await _play(run, beat, CrewPhase.building);
        continue;
      }
      asked++;
      final answer = await _ask(
        run,
        (key) => AskOpened(
          key: key,
          kind: AskKind.command,
          role: 'lead',
          title: beat.command,
          steps: [],
          folder: '~/projects/demo',
          expiresAt: DateTime.now().add(commandWait),
        ),
        commandWait,
      );
      if (answer.answer != AskAnswer.yes) {
        final late = answer.answer == AskAnswer.timeout;
        await _play(run, Says(beat.ifNo), CrewPhase.building);
        await _phase(
          CrewPhase.stopped,
          'lead',
          late
              ? 'No answer, so no. Lead stopped'
              : 'You said no, so Lead stopped',
        );
        return;
      }
    }
    _check(run);
    await _phase(
      CrewPhase.done,
      'lead',
      doneLine(DateTime.now().difference(started), asked),
    );
  }

  Future<void> _play(int run, Beat beat, CrewPhase phase) async {
    _check(run);
    switch (beat) {
      case Says():
        await _phase(phase, beat.role, 'Writing to you');
        await _pause(run);
        await _entry(EntryKind.said, beat.role, beat.text);
      case Does():
        await _phase(
          beat.role == 'lead' ? phase : CrewPhase.checking,
          beat.role,
          beat.what,
        );
        await _entry(EntryKind.step, beat.role, beat.what);
        await _pause(run);
      case Writes():
        await _entry(
          beat.answer ? EntryKind.answered : EntryKind.asked,
          beat.from,
          beat.text,
          beat.to,
        );
        await _pause(run);
      case Asks():
        throw StateError('Questions wait for an answer');
    }
  }

  Future<AnswerAsk> _ask(
    int run,
    AskOpened Function(String key) question,
    Duration wait,
  ) async {
    _check(run);
    final key = 'demo-${DateTime.now().microsecondsSinceEpoch}-${_keys++}';
    final answer = Completer<AnswerAsk>();
    _waiting = (key, answer);
    await _tell(question(key));
    final got = await answer.future.timeout(
      wait,
      onTimeout: () => AnswerAsk(key: key, answer: AskAnswer.timeout),
    );
    if (got.answer == AskAnswer.timeout) {
      _check(run);
      _waiting = null;
      await _tell(AskClosed(key: key, answer: AskAnswer.timeout));
    }
    _check(run);
    return got;
  }

  Future<void> _phase(CrewPhase phase, String role, String line) =>
      _tell(PhaseChanged(phase: phase, role: role, line: line));

  Future<void> _entry(
    EntryKind kind,
    String role,
    String text, [
    String? toRole,
  ]) => _tell(EntryAdded(kind: kind, role: role, toRole: toRole, text: text));

  Future<void> _pause(int run) async {
    await Future<void>.delayed(pace);
    _check(run);
  }

  void _check(int run) {
    if (run != _run) throw _Over();
  }
}

class _Over implements Exception {}

/// "Took 28 minutes and asked you three times"
String doneLine(Duration took, int asked) {
  const words = [
    '',
    'once',
    'twice',
    'three times',
    'four times',
    'five times',
  ];
  final minutes = took.inMinutes;
  final time = minutes < 1
      ? 'less than a minute'
      : minutes == 1
      ? 'a minute'
      : '$minutes minutes';
  if (asked == 0) return 'Took $time';
  return 'Took $time and asked you '
      '${asked < words.length ? words[asked] : '$asked times'}';
}
