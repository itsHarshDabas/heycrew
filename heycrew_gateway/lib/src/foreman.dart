import 'dart:async';

import 'package:heycrew_client/heycrew_client.dart';

import 'edits.dart';
import 'plan.dart';

/// The jobs HeyCrew knows, by the name of the agent's section in HeyAgent's config.
const roles = [
  'lead',
  'reviewer',
  'designer',
  'backend',
  'frontend',
  'tester',
  'security',
  'scout',
];

const _onlyRead = {'reviewer', 'security', 'scout'};
const _checks = {'reviewer', 'security', 'tester', 'scout'};

const readOnly = 'read-only';
const ask = 'ask';

String usualPermission(String role) =>
    _onlyRead.contains(role) ? readOnly : ask;

/// Keeps the crew to the rules, between HeyAgent on this PC and the hub.
///
/// - Everybody is read-only until you approve a plan, and again once the task is over.
/// - An approved plan covers edits of normal files in the project folder. Every command is a question to you.
/// - No answer is a no.
/// - The hub can only ask for the few things in [command]. It never reaches HeyAgent directly.
class Foreman {
  Foreman({
    required Map<String, dynamic> hello,
    required this.tellHeyAgent,
    required this.tellHub,
    required this.projectOf,
    Map<String, String> permissions = const {},
    this.savePermissions,
    this.log,
    this.planWait = const Duration(hours: 1),
    this.settle = const Duration(milliseconds: 1500),
    this.patience = const Duration(seconds: 8),
  }) : _permissions = {...permissions} {
    _takeSnapshot(hello);
    if (!_agents.containsKey('lead')) {
      throw StateError('HeyAgent has no agent called "lead".');
    }
    for (final role in _agents.keys) {
      tellHeyAgent({'cmd': 'models', 'agent': role});
    }
    _allReadOnly();
  }

  final void Function(Map<String, Object?> command) tellHeyAgent;
  final void Function(GatewayEvent event) tellHub;

  /// The folder an agent works in, or null when that isn't known.
  final String? Function(String role) projectOf;
  final void Function(Map<String, String> permissions)? savePermissions;
  final void Function(String line)? log;
  final Duration planWait;

  /// How long it has to be quiet after the Lead's last words before the task counts as done.
  final Duration settle;

  /// How long HeyAgent may take to change a permission.
  final Duration patience;

  /// What each of the crew may do once a plan is approved.
  final Map<String, String> _permissions;
  final _agents = <String, Map<String, dynamic>>{};
  final _models = <String, List<ModelChoice>>{};
  final _changed = StreamController<void>.broadcast(sync: true);
  List<CrewMember> _shown = [];

  CrewPhase _phase = CrewPhase.ready;
  String? _role;
  String _line = '';

  bool _busy = false;
  bool _approved = false;

  /// We are changing permissions ourselves right now.
  bool _settling = false;
  Set<String> _builders = {};
  DateTime _started = DateTime.now();
  int _asked = 0;

  /// The last thing that happened was a no. When nothing follows, the task ended there.
  AskAnswer? _refused;
  String? _failed;
  AskOpened? _plan;
  Timer? _planTimer;
  AskOpened? _question;
  Timer? _end;
  bool _muted = false;
  bool _mutedByUs = false;
  String _before = '';

  /// Questions of any agent that HeyAgent waits for. Text we send now would count as the answer.
  final _heyAgentAsks = <String>{};
  final _writing = <String, StringBuffer>{};

  bool get busy => _busy;

  GatewayHello helloToHub(String pcName) => GatewayHello(
    pcName: pcName,
    crew: _crew(),
    phase: _phase,
    role: _role,
    line: _line,
    openAsks: [?_plan?.key, ?_question?.key],
  );

  // --------------------------------------------------------------- from the phone

  Future<void> command(HubCommand command) async {
    switch (command) {
      case SayToLead():
        await _newTask(command.text);
      case AnswerAsk():
        await _answer(command);
      case StopCrew():
        _stop();
      case PickModel():
        final known = _models[command.role] ?? const [];
        if (known.any((m) => m.id == command.model)) {
          tellHeyAgent({
            'cmd': 'set_model',
            'agent': command.role,
            'model': command.model,
          });
        }
      case PickPermission():
        final role = command.role;
        if (!_agents.containsKey(role) ||
            !_possible(role).contains(command.permission)) {
          return;
        }
        // It counts from the next approved plan on. Until then everybody only reads anyway.
        _permissions[role] = command.permission;
        savePermissions?.call(_permissions);
        _showCrew();
    }
  }

  Future<void> _newTask(String text) async {
    if (_busy) return;
    if (_heyAgentAsks.isNotEmpty) {
      _note('HeyAgent waits for an answer on your PC. Answer that first.');
      _setPhase(CrewPhase.stopped, 'lead', 'Waiting for you at your PC');
      return;
    }
    _busy = true;
    _approved = false;
    _builders = {};
    _started = DateTime.now();
    _asked = 0;
    _refused = null;
    _failed = null;
    _writing.clear();
    _setPhase(CrewPhase.planning, 'lead', 'Reading your message');
    if (!await _readOnlyNow()) return;
    if (!_muted) {
      // You are at your phone. Without this, the microphone of the PC could give the Lead other ideas.
      _mutedByUs = true;
      tellHeyAgent({'cmd': 'mute', 'value': true});
    }
    _say(
      '$text\n\n[HeyCrew: ${_before}You are in read-only mode until the user approves a plan. '
      'If this needs any change, reply with a plan.]',
    );
    _before = '';
  }

  Future<void> _answer(AnswerAsk answer) async {
    final question = _question;
    if (question != null && question.key == answer.key) {
      final yes = answer.answer == AskAnswer.yes;
      _question = null;
      _refused = yes ? null : AskAnswer.no;
      tellHeyAgent({
        'cmd': 'approval_decide',
        'id': question.key,
        // Never "always": you allowed this one command.
        'decision': yes ? 'allow' : 'deny',
      });
      return;
    }
    final plan = _plan;
    if (plan == null || plan.key != answer.key) return;
    _closePlan();
    switch (answer.answer) {
      case AskAnswer.yes:
        await _build(plan);
      case AskAnswer.change:
        _setPhase(CrewPhase.planning, 'lead', 'Changing the plan');
        _say(
          'The user wants the plan to be different: ${answer.text}\n\n'
          '[HeyCrew: you are still in read-only mode. Reply with the whole new plan.]',
        );
      case AskAnswer.no || AskAnswer.timeout:
        _before = 'The user said no to your last plan. ';
        _finish(
          CrewPhase.stopped,
          'You said no to the plan. Nothing was changed',
        );
    }
  }

  Future<void> _build(AskOpened plan) async {
    final helpers = {
      for (final step in plan.steps)
        if (step.role != 'lead' && _agents.containsKey(step.role)) step.role,
    };
    _setPhase(CrewPhase.building, 'lead', 'Getting started');
    final wanted = {
      for (final role in _agents.keys)
        role: role == 'lead' || helpers.contains(role)
            ? _permissionOf(role)
            : readOnly,
    };
    if (!await _setPermissions(wanted)) {
      if (!_busy) return;
      _note('HeyAgent didn’t change the permissions, so nothing was started.');
      _finish(CrewPhase.stopped, 'Nothing was changed');
      return;
    }
    if (!_busy) return;
    _approved = true;
    _builders = {'lead', ...helpers};
    // HeyAgent lets the Lead write to those that are named here.
    final names = helpers.map(_label).join(' and ');
    _say(
      'The user approved the plan. Go ahead.'
      '${names.isEmpty ? '' : ' Do your part first, then work with $names as planned.'}',
    );
  }

  void _stop() {
    if (!_busy) return;
    tellHeyAgent({'cmd': 'stop', 'cancel': true});
    _finish(CrewPhase.stopped, 'You stopped the crew');
  }

  // ---------------------------------------------------------------- from HeyAgent

  void heard(Map<String, dynamic> event) {
    final agent = event['agent'] as String?;
    switch (event['type']) {
      case 'snapshot':
        _takeSnapshot(event);
        final failed = _failed;
        _failed = null;
        if (_busy && failed != null) {
          _spoke('lead');
          _note(failed);
          _finish(CrewPhase.stopped, '${_label('lead')} ran into a problem');
        }
        return;
      case 'state':
        _muted = event['muted'] == true;
        return;
      case 'models':
        _takeModels(event);
        return;
      case 'approval':
        _heyAgentAsks.add('${event['id']}');
        if (_busy && _agents.containsKey(agent)) _takeQuestion(event, agent!);
        return;
      case 'approval_result':
        _heyAgentAsks.remove('${event['id']}');
        _questionOver(event);
        return;
      case 'team_message':
        if (_busy) _teamMessage(event);
        return;
    }
    if (!_busy || !_agents.containsKey(agent)) return;
    final role = agent!;
    if (const {'partial', 'activity', 'transcript'}.contains(event['type'])) {
      _failed = null;
    }
    switch (event['type']) {
      case 'partial':
        _end?.cancel();
        (_writing[role] ??= StringBuffer()).write(event['text'] ?? '');
      case 'activity':
        final text = '${event['text'] ?? ''}';
        if (event['team'] == true || text.isEmpty) return;
        _end?.cancel();
        _spoke(role);
        _turnOf(role, text);
        _entry(EntryKind.step, role, text);
      case 'transcript':
        if (event['role'] == 'user') return;
        _replied(role, '${event['text'] ?? ''}');
      case 'cancelled':
        _finish(CrewPhase.stopped, 'Stopped on your PC');
      case 'error':
        // HeyAgent also reports trouble with its voice this way. When the turn itself failed, a snapshot follows
        // at once and nothing else.
        if (role == 'lead' && !(_end?.isActive ?? false)) {
          _failed = '${event['message'] ?? 'Something went wrong.'}';
        }
    }
  }

  /// HeyAgent stopped, so nothing it was doing goes on.
  void heyAgentGone() {
    if (_busy) {
      _note('HeyAgent was closed on your PC.');
      _finish(CrewPhase.stopped, 'HeyAgent was closed');
    }
    dispose();
  }

  void dispose() {
    _planTimer?.cancel();
    _end?.cancel();
    unawaited(_changed.close());
  }

  /// Passes on what somebody wrote so far, before the next thing they do.
  void _spoke(String role) {
    final text = _writing.remove(role)?.toString().trim() ?? '';
    if (text.isNotEmpty) _entry(EntryKind.said, role, text);
  }

  void _replied(String role, String whole) {
    final streamed = _writing.remove(role)?.toString().trim() ?? '';
    final last = streamed.isEmpty ? whole.trim() : streamed;
    if (role != 'lead') {
      if (last.isNotEmpty) _entry(EntryKind.said, role, last);
      return;
    }
    if (!_approved) {
      final plan = Plan.find(last, _names()) ?? Plan.find(whole, _names());
      if (plan != null) {
        if (plan.said.isNotEmpty) {
          _entry(EntryKind.said, 'lead', plan.said);
        }
        _showPlan(plan);
        return;
      }
    }
    if (last.isNotEmpty) _entry(EntryKind.said, 'lead', last);
    // It may have written to somebody else as well, and then the work goes on.
    _end?.cancel();
    _end = Timer(settle, _leadIsDone);
  }

  void _leadIsDone() {
    if (!_busy || _question != null || _plan != null) return;
    switch (_refused) {
      case AskAnswer.timeout:
        _finish(CrewPhase.stopped, 'No answer, so no. Lead stopped');
      case AskAnswer.no:
        _finish(CrewPhase.stopped, 'You said no, so Lead stopped');
      default:
        if (_approved) {
          _finish(
            CrewPhase.done,
            doneLine(DateTime.now().difference(_started), _asked),
          );
        } else {
          _finish(CrewPhase.ready, 'Nothing was changed');
        }
    }
  }

  void _showPlan(Plan plan) {
    final asked = AskOpened(
      key: 'plan-${DateTime.now().microsecondsSinceEpoch}',
      kind: AskKind.plan,
      role: 'lead',
      title: plan.title,
      steps: plan.steps,
      folder: projectOf('lead') ?? '',
      expiresAt: DateTime.now().add(planWait),
    );
    _plan = asked;
    _asked++;
    _planTimer = Timer(planWait, () {
      _closePlan();
      _before = 'The user didn’t answer your last plan, which means no. ';
      tellHub(AskClosed(key: asked.key, answer: AskAnswer.timeout));
      _finish(CrewPhase.stopped, 'No answer, so nothing was changed');
    });
    tellHub(asked);
  }

  void _closePlan() {
    _planTimer?.cancel();
    _plan = null;
  }

  void _teamMessage(Map<String, dynamic> event) {
    final from = '${event['agent']}';
    final to = '${event['to']}';
    if (!_agents.containsKey(from) && !_agents.containsKey(to)) return;
    _end?.cancel();
    if (!_agents.containsKey(from) || !_agents.containsKey(to)) {
      // An agent outside the crew has its own permissions, and those may be "approve all".
      tellHeyAgent({'cmd': 'stop', 'cancel': true});
      _note(
        '${_label(from)} wrote to ${event['to_label'] ?? to}, who isn’t in the crew, so I stopped it.',
      );
      _finish(CrewPhase.stopped, 'Only the crew works on your task');
      return;
    }
    _spoke(from);
    final answer = event['kind'] == 'answer';
    _entry(
      answer ? EntryKind.answered : EntryKind.asked,
      from,
      '${event['text'] ?? ''}',
      to,
    );
    _refused = null;
    _turnOf(to, answer ? 'Reading the answer' : 'Reading the message');
  }

  void _takeQuestion(Map<String, dynamic> event, String role) {
    final id = '${event['id']}';
    final tool = '${event['tool'] ?? ''}';
    final detail = '${event['detail'] ?? ''}';
    _end?.cancel();
    void decide(String decision) => tellHeyAgent({
      'cmd': 'approval_decide',
      'id': id,
      'decision': decision,
    });
    if (!_approved) {
      // Read-only agents don't ask. If one does anyway, something is off, and nobody said yes to a plan.
      decide('deny');
      _entry(
        EntryKind.note,
        role,
        'Not allowed before you approve a plan: ${event['summary'] ?? tool}',
      );
      return;
    }
    if (_builders.contains(role) &&
        planCovers(tool: tool, file: detail, project: projectOf(role))) {
      decide('allow');
      return;
    }
    _spoke(role);
    final isCommand = const {'Bash', 'PowerShell', 'Monitor'}.contains(tool);
    final summary = '${event['summary'] ?? ''}';
    final expires = event['expires'];
    final question = AskOpened(
      key: id,
      kind: AskKind.command,
      role: role,
      title: detail.isEmpty ? (summary.isEmpty ? tool : summary) : detail,
      what: isCommand
          ? ''
          : editTools.contains(tool)
          ? 'change this file'
          : 'do this: ${summary.isEmpty ? tool : summary}',
      cut: detail.length >= heyAgentCut,
      steps: [],
      folder: projectOf(role) ?? '',
      expiresAt: expires is num
          ? DateTime.fromMillisecondsSinceEpoch((expires * 1000).round())
          : DateTime.now().add(const Duration(seconds: 90)),
    );
    _question = question;
    _asked++;
    tellHub(question);
  }

  void _questionOver(Map<String, dynamic> event) {
    final question = _question;
    if (question == null || question.key != '${event['id']}') return;
    _question = null;
    final (answer, onPc) = switch (event['decision']) {
      'allow' || 'always' => (AskAnswer.yes, true),
      'deny' => (AskAnswer.no, true),
      _ => (AskAnswer.timeout, false),
    };
    _refused = answer == AskAnswer.yes ? null : answer;
    tellHub(AskClosed(key: question.key, answer: answer, onPc: onPc));
  }

  // ------------------------------------------------------------------ permissions

  String _permissionOf(String role) {
    final wanted = _permissions[role] ?? usualPermission(role);
    return _possible(role).contains(wanted) ? wanted : readOnly;
  }

  /// "ask" and "read-only", as far as the program behind it can keep to them.
  List<String> _possible(String role) => [
    for (final mode in (_agents[role]?['permissions'] as List? ?? const []))
      if (mode is Map &&
          mode['available'] == true &&
          (mode['id'] == ask || mode['id'] == readOnly))
        mode['id'] as String,
  ];

  void _allReadOnly() {
    for (final role in _agents.keys) {
      if (_agents[role]?['permission'] != readOnly) {
        tellHeyAgent({
          'cmd': 'set_permission',
          'agent': role,
          'mode': readOnly,
        });
      }
    }
  }

  Future<bool> _readOnlyNow() async {
    final unable = [
      for (final role in _agents.keys)
        if (!_possible(role).contains(readOnly)) _label(role),
    ];
    final ok =
        unable.isEmpty &&
        await _setPermissions({for (final r in _agents.keys) r: readOnly});
    if (!_busy) return false;
    if (!ok) {
      _note(
        unable.isEmpty
            ? 'HeyAgent didn’t set the crew to read-only, so nothing was started.'
            : '${unable.join(' and ')} can’t be held to read-only, so nothing was started. Use another program for that role.',
      );
      _finish(CrewPhase.stopped, 'Nothing was started');
    }
    return ok;
  }

  /// Asks HeyAgent for these permissions and waits until it says that they are set.
  Future<bool> _setPermissions(Map<String, String> wanted) async {
    bool set() => wanted.entries.every(
      (e) => _agents[e.key]?['permission'] == e.value,
    );
    for (final MapEntry(key: role, value: mode) in wanted.entries) {
      if (_agents[role]?['permission'] != mode) {
        tellHeyAgent({'cmd': 'set_permission', 'agent': role, 'mode': mode});
      }
    }
    if (set()) return true;
    _settling = true;
    try {
      await _changed.stream.firstWhere((_) => set()).timeout(patience);
      return true;
    } on TimeoutException {
      return false;
    } on StateError {
      return false; // HeyAgent was closed
    } finally {
      _settling = false;
    }
  }

  // --------------------------------------------------------------------- the crew

  void _takeSnapshot(Map<String, dynamic> event) {
    _muted = event['muted'] == true;
    final agents = <String, Map<String, dynamic>>{
      for (final agent in (event['agents'] as List? ?? const []))
        if (agent is Map<String, dynamic>) '${agent['name']}': agent,
    };
    _agents
      ..clear()
      ..addAll({
        for (final role in roles)
          if (agents[role] != null) role: agents[role]!,
      });
    final waiting = event['approval'];
    if (waiting is Map) _heyAgentAsks.add('${waiting['id']}');
    if (waiting == null) _heyAgentAsks.clear();
    if (!_changed.isClosed) _changed.add(null);
    if (_busy && !_approved && !_settling) {
      // Somebody gave one of them more at the PC, in the middle of planning.
      _allReadOnly();
    }
    _showCrew();
  }

  void _takeModels(Map<String, dynamic> event) {
    final role = '${event['agent']}';
    if (!_agents.containsKey(role)) return;
    _models[role] = [
      for (final m in (event['models'] as List? ?? const []))
        if (m is Map)
          ModelChoice(
            id: '${m['id']}',
            name: '${m['label'] ?? m['id']}',
            about: '${m['about'] ?? ''}',
          ),
    ];
    _showCrew();
  }

  List<CrewMember> _crew() => [
    for (final MapEntry(key: role, value: agent) in _agents.entries)
      CrewMember(
        role: role,
        label: _label(role),
        brain: _brain('${agent['type']}'),
        model: '${agent['model'] ?? ''}',
        modelName: '${agent['model_name'] ?? ''}',
        models: _models[role] ?? [],
        permission: _permissionOf(role),
        permissions: _possible(role),
        available: agent['available'] == true,
        detail: agent['available'] == true ? '' : '${agent['detail'] ?? ''}',
      ),
  ];

  void _showCrew() {
    final crew = _crew();
    if (crew.toString() == _shown.toString()) return;
    _shown = crew;
    tellHub(CrewChanged(crew: crew));
  }

  String _label(String role) => '${_agents[role]?['label'] ?? role}';

  Map<String, String> _names() => {
    for (final role in _agents.keys) ...{
      role: role,
      _label(role).toLowerCase(): role,
    },
  };

  static String _brain(String type) =>
      const {
        'claude-code': 'Claude',
        'anthropic': 'Claude',
        'codex': 'Codex',
        'gemini': 'Gemini',
        'opencode': 'OpenCode',
        'cline': 'Cline',
        'kilo': 'Kilo Code',
        'copilot': 'Copilot',
        'qwen': 'Qwen Code',
        'droid': 'Droid',
        'pi': 'Pi',
        'omp': 'Oh My Pi',
        'hermes': 'Hermes',
        'openclaw': 'OpenClaw',
        'dsh': 'DeepSeek',
      }[type] ??
      type;

  // -------------------------------------------------------------------- reporting

  void _say(String text) =>
      tellHeyAgent({'cmd': 'text', 'agent': 'lead', 'text': text});

  void _turnOf(String role, String line) => _setPhase(
    !_approved
        ? CrewPhase.planning
        : _checks.contains(role)
        ? CrewPhase.checking
        : CrewPhase.building,
    role,
    line,
  );

  void _setPhase(CrewPhase phase, String? role, String line) {
    if (phase == _phase && role == _role && line == _line) return;
    _phase = phase;
    _role = role;
    _line = line;
    tellHub(PhaseChanged(phase: phase, role: role, line: line));
  }

  void _finish(CrewPhase phase, String line) {
    for (final role in _writing.keys.toList()) {
      _spoke(role);
    }
    final plan = _plan;
    if (plan != null) {
      _closePlan();
      tellHub(AskClosed(key: plan.key, answer: AskAnswer.no));
    }
    final question = _question;
    if (question != null) {
      _question = null;
      tellHub(AskClosed(key: question.key, answer: AskAnswer.no));
    }
    _end?.cancel();
    _busy = false;
    _approved = false;
    _builders = {};
    _allReadOnly();
    if (_mutedByUs) {
      _mutedByUs = false;
      tellHeyAgent({'cmd': 'mute', 'value': false});
    }
    _setPhase(phase, 'lead', line);
  }

  void _entry(EntryKind kind, String role, String text, [String? to]) =>
      tellHub(EntryAdded(kind: kind, role: role, toRole: to, text: text));

  void _note(String text, [String role = 'lead']) {
    log?.call(text);
    _entry(EntryKind.note, role, text);
  }
}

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
