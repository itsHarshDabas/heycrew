import 'package:heycrew_client/heycrew_client.dart';

/// A PC with a task, the way the hub tells it.
final start = DateTime(2026, 12, 30, 18, 2);
const uuid = Uuid();
final pcId = uuid.v4obj();
final taskId = uuid.v4obj();

DateTime after(int seconds) => start.add(Duration(seconds: seconds));

CrewMember member(
  String role, {
  String permission = 'ask',
  bool available = true,
}) => CrewMember(
  role: role,
  label: role[0].toUpperCase() + role.substring(1),
  brain: 'Claude',
  model: 'opus',
  modelName: 'Opus',
  models: [
    ModelChoice(id: 'opus', name: 'Opus', about: 'For most work'),
    ModelChoice(id: 'haiku', name: 'Haiku', about: 'The fastest'),
  ],
  permission: permission,
  permissions: ['read-only', 'ask'],
  available: available,
);

Pc pc({
  CrewPhase phase = CrewPhase.ready,
  String? role,
  String line = '',
  bool online = true,
  bool demo = false,
  List<CrewMember>? crew,
}) => Pc(
  id: pcId,
  name: 'WORK-PC',
  demo: demo,
  online: online,
  lastSeen: start,
  phase: phase,
  role: role,
  line: line,
  taskId: taskId,
  crew:
      crew ??
      [
        member('lead'),
        member('reviewer', permission: 'read-only'),
        member('designer'),
      ],
);

CrewTask task({DateTime? endedAt, bool done = false}) => CrewTask(
  id: taskId,
  pcId: pcId,
  title: 'Forgot password page',
  startedAt: start,
  endedAt: endedAt,
  done: done,
);

Entry entry(
  int second,
  EntryKind kind,
  String text, {
  String role = 'lead',
  String? to,
}) => Entry(
  id: uuid.v4obj(),
  pcId: pcId,
  taskId: taskId,
  at: after(second),
  kind: kind,
  role: kind == EntryKind.you ? '' : role,
  toRole: to,
  text: text,
);

Ask ask(
  AskKind kind, {
  int second = 60,
  String title = 'dart pub add mailer',
  String what = '',
  AskAnswer? answer,
  bool cut = false,
  DateTime? expiresAt,
}) => Ask(
  id: uuid.v4obj(),
  pcId: pcId,
  taskId: taskId,
  key: uuid.v4(),
  at: after(second),
  expiresAt: expiresAt ?? DateTime.now().add(const Duration(minutes: 4)),
  kind: kind,
  role: 'lead',
  title: title,
  what: what,
  cut: cut,
  folder: '~/projects/demo',
  steps: kind == AskKind.plan
      ? [
          PlanStep(text: 'Add a reset link', role: 'lead'),
          PlanStep(text: 'Check every change', role: 'reviewer'),
        ]
      : [],
  answer: answer,
  answeredAt: answer == null ? null : after(second + 30),
);

CrewUpdate all(
  Pc pc, {
  List<Entry> entries = const [],
  List<Ask> asks = const [],
  CrewTask? of,
}) => CrewUpdate(
  snapshot: true,
  pc: pc,
  tasks: [of ?? task()],
  entries: entries,
  asks: asks,
);
