import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

/// Where everything about a crew is saved and passed on. The phone, the PC and the demo crew all go through here,
/// so what you see on the phone is what is in the log.
abstract final class Hub {
  static const maxText = 8000;
  static const maxTitle = 2000;
  static const _shownEntries = 400;
  static const _shownTasks = 30;

  /// What the phones that look at this PC listen to.
  static String phones(UuidValue pcId) => 'phones:$pcId';

  /// What the gateway on this PC listens to.
  static String gateway(UuidValue pcId) => 'gateway:$pcId';

  // --------------------------------------------------------------- to the phone

  static Future<CrewUpdate> snapshot(Session session, UuidValue pcId) async {
    final entries = await Entry.db.find(
      session,
      where: (t) => t.pcId.equals(pcId),
      orderBy: (t) => t.at.desc(),
      limit: _shownEntries,
    );
    final asks = await Ask.db.find(
      session,
      where: (t) => t.pcId.equals(pcId),
      orderBy: (t) => t.at.desc(),
      limit: _shownEntries,
    );
    final tasks = await CrewTask.db.find(
      session,
      where: (t) => t.pcId.equals(pcId),
      orderBy: (t) => t.startedAt.desc(),
      limit: _shownTasks,
    );
    return CrewUpdate(
      snapshot: true,
      pc: await Pc.db.findById(session, pcId),
      tasks: tasks.reversed.toList(),
      entries: entries.reversed.toList(),
      asks: asks.reversed.toList(),
    );
  }

  static Future<void> _tell(
    Session session,
    UuidValue pcId, {
    Pc? pc,
    CrewTask? task,
    Entry? entry,
    List<Ask> asks = const [],
  }) async {
    await session.messages.postMessage(
      phones(pcId),
      CrewUpdate(pc: pc, tasks: [?task], entries: [?entry], asks: asks),
    );
  }

  /// Changes some columns of a PC, so that two changes at the same time don't undo each other.
  static Future<Pc?> _change(
    Session session,
    UuidValue pcId,
    List<ColumnValue<dynamic, dynamic>> Function(PcUpdateTable t) values, {
    WhereExpressionBuilder<PcTable>? only,
  }) async {
    final changed = await Pc.db.updateWhere(
      session,
      columnValues: values,
      where: (t) =>
          only == null ? t.id.equals(pcId) : t.id.equals(pcId) & only(t),
    );
    if (changed.isEmpty) return null;
    await _tell(session, pcId, pc: changed.first);
    return changed.first;
  }

  static Future<void> addEntry(
    Session session,
    UuidValue pcId, {
    required UuidValue? taskId,
    required EntryKind kind,
    String role = '',
    String? toRole,
    required String text,
  }) async {
    final entry = await Entry.db.insertRow(
      session,
      Entry(
        pcId: pcId,
        taskId: taskId,
        kind: kind,
        role: role,
        toRole: toRole,
        text: _cut(text, maxText),
      ),
    );
    await _tell(session, pcId, entry: entry);
  }

  // -------------------------------------------------------------- from the phone

  /// A new idea. Only taken when the crew is free, because it does one task at a time.
  static Future<void> say(Session session, Pc pc, String text) async {
    text = text.trim();
    if (text.isEmpty) throw HubProblem(message: 'Type a message first.');
    if (text.length > maxText) {
      throw HubProblem(message: 'That message is too long. Make it shorter.');
    }
    final pcId = pc.id!;
    final task = await session.db.transaction((transaction) async {
      final task = await CrewTask.db.insertRow(
        session,
        CrewTask(pcId: pcId, title: _firstLine(text)),
        transaction: transaction,
      );
      final taken = await Pc.db.updateWhere(
        session,
        columnValues: (t) => [
          t.phase(CrewPhase.planning),
          t.role('lead'),
          t.line('Reading your message'),
          t.taskId(task.id),
        ],
        where: (t) =>
            t.id.equals(pcId) &
            t.online.equals(true) &
            t.phase.inSet({CrewPhase.ready, CrewPhase.done, CrewPhase.stopped}),
        transaction: transaction,
      );
      if (taken.isEmpty) {
        throw HubProblem(
          message: 'The crew is busy or your PC just went offline. Try again.',
        );
      }
      return task;
    });
    await _tell(
      session,
      pcId,
      pc: await Pc.db.findById(session, pcId),
      task: task,
    );
    await addEntry(
      session,
      pcId,
      taskId: task.id,
      kind: EntryKind.you,
      text: text,
    );
    await command(session, pcId, SayToLead(text: text));
  }

  static Future<void> answer(
    Session session,
    Pc pc,
    UuidValue askId,
    AskAnswer answer,
    String text,
  ) async {
    text = text.trim();
    if (answer == AskAnswer.timeout) {
      throw HubProblem(message: 'Pick an answer.');
    }
    if (!pc.online) {
      throw HubProblem(message: 'Your PC is offline, so nothing was answered.');
    }
    final asked = await Ask.db.findById(session, askId);
    if (asked == null || asked.pcId != pc.id) {
      throw HubProblem(message: 'That question is gone.');
    }
    if (answer == AskAnswer.change &&
        (asked.kind != AskKind.plan || text.isEmpty)) {
      throw HubProblem(message: 'Say what should be different.');
    }
    // The first answer counts, also when two phones answer at the same moment.
    final closed = await Ask.db.updateWhere(
      session,
      columnValues: (t) => [t.answer(answer), t.answeredAt(DateTime.now())],
      where: (t) =>
          t.id.equals(askId) &
          t.answer.equals(null) &
          (t.expiresAt > DateTime.now()),
    );
    if (closed.isEmpty) {
      throw HubProblem(message: 'Too late, that question is already closed.');
    }
    await _tell(session, pc.id!, asks: closed);
    if (answer == AskAnswer.change) {
      await addEntry(
        session,
        pc.id!,
        taskId: asked.taskId,
        kind: EntryKind.you,
        text: text,
      );
    }
    await command(
      session,
      pc.id!,
      AnswerAsk(key: asked.key, answer: answer, text: _cut(text, maxText)),
    );
  }

  static Future<void> command(
    Session session,
    UuidValue pcId,
    HubCommand command,
  ) => session.messages.postMessage(gateway(pcId), command);

  // ----------------------------------------------------------------- from the PC

  static Future<void> receive(
    Session session,
    UuidValue pcId,
    GatewayEvent event,
  ) async {
    final pc = await Pc.db.findById(session, pcId);
    if (pc == null) throw NotPaired(message: 'This PC was removed.');
    switch (event) {
      case GatewayHello():
        await _closeAsks(session, pcId, except: event.openAsks.toSet());
        await _change(
          session,
          pcId,
          (t) => [
            t.name(_cut(event.pcName, 60)),
            t.online(true),
            t.lastSeen(DateTime.now()),
            t.crew(event.crew),
          ],
        );
        await _phase(session, pc, event.phase, event.role, event.line);
      case GatewayHeartbeat():
        // Not worth a message to the phone: it only shows this once the PC is gone.
        await Pc.db.updateWhere(
          session,
          columnValues: (t) => [t.lastSeen(DateTime.now())],
          where: (t) => t.id.equals(pcId),
        );
      case CrewChanged():
        await _change(session, pcId, (t) => [t.crew(event.crew)]);
      case PhaseChanged():
        await _phase(session, pc, event.phase, event.role, event.line);
      case EntryAdded():
        await addEntry(
          session,
          pcId,
          taskId: pc.taskId,
          kind: event.kind,
          role: event.role,
          toRole: event.toRole,
          text: event.text,
        );
      case AskOpened():
        final known = await Ask.db.findFirstRow(
          session,
          where: (t) => t.pcId.equals(pcId) & t.key.equals(event.key),
        );
        if (known != null) return;
        final ask = await Ask.db.insertRow(
          session,
          Ask(
            pcId: pcId,
            taskId: pc.taskId,
            key: event.key,
            expiresAt: event.expiresAt,
            kind: event.kind,
            role: event.role,
            title: _cut(event.title, maxTitle),
            what: _cut(event.what, maxTitle),
            cut: event.cut,
            steps: event.steps,
            folder: event.folder,
          ),
        );
        await _tell(session, pcId, asks: [ask]);
        if (event.kind == AskKind.plan && pc.taskId != null) {
          // The Lead's name for it reads better in the log than your first message.
          final named = await CrewTask.db.updateWhere(
            session,
            columnValues: (t) => [t.title(_cut(event.title, 200))],
            where: (t) => t.id.equals(pc.taskId),
          );
          await _tell(session, pcId, task: named.firstOrNull);
        }
      case AskClosed():
        final closed = await Ask.db.updateWhere(
          session,
          columnValues: (t) => [
            t.answer(event.answer),
            t.answeredAt(DateTime.now()),
            t.onPc(event.onPc),
          ],
          where: (t) =>
              t.pcId.equals(pcId) &
              t.key.equals(event.key) &
              t.answer.equals(null),
        );
        await _tell(session, pcId, asks: closed);
    }
  }

  static Future<void> _phase(
    Session session,
    Pc before,
    CrewPhase phase,
    String? role,
    String line,
  ) async {
    final free = const {
      CrewPhase.ready,
      CrewPhase.done,
      CrewPhase.stopped,
    }.contains(phase);
    // The PC says hello again after its internet was away. That must not wipe "All done".
    if (phase == CrewPhase.ready &&
        const {CrewPhase.done, CrewPhase.stopped}.contains(before.phase)) {
      return;
    }
    await _change(
      session,
      before.id!,
      (t) => [t.phase(phase), t.role(role), t.line(_cut(line, 300))],
    );
    if (!free || before.taskId == null) return;
    final ended = await CrewTask.db.updateWhere(
      session,
      columnValues: (t) => [
        t.endedAt(DateTime.now()),
        t.done(phase == CrewPhase.done),
      ],
      where: (t) => t.id.equals(before.taskId) & t.endedAt.equals(null),
    );
    if (ended.isNotEmpty) {
      await _tell(session, before.id!, task: ended.first);
    }
  }

  static Future<void> _closeAsks(
    Session session,
    UuidValue pcId, {
    Set<String> except = const {},
  }) async {
    final open = await Ask.db.find(
      session,
      where: (t) => t.pcId.equals(pcId) & t.answer.equals(null),
    );
    final over = {
      for (final ask in open)
        if (!except.contains(ask.key)) ask.id!,
    };
    if (over.isEmpty) return;
    final closed = await Ask.db.updateWhere(
      session,
      columnValues: (t) => [
        t.answer(AskAnswer.timeout),
        t.answeredAt(DateTime.now()),
      ],
      where: (t) => t.id.inSet(over) & t.answer.equals(null),
    );
    await _tell(session, pcId, asks: closed);
  }

  /// The PC is gone. Its open questions stay: the gateway says which ones still count when it's back.
  static Future<void> offline(Session session, UuidValue pcId) async {
    await _change(
      session,
      pcId,
      (t) => [t.online(false), t.lastSeen(DateTime.now())],
    );
  }

  /// After a restart of the hub, nobody is connected until they say so.
  static Future<void> everyoneOffline(Session session) async {
    await Pc.db.updateWhere(
      session,
      columnValues: (t) => [t.online(false)],
      where: (t) => t.online.equals(true) & t.demo.equals(false),
    );
  }

  static String _firstLine(String text) => _cut(text.split('\n').first, 80);

  static String _cut(String text, int limit) =>
      text.length <= limit ? text : '${text.substring(0, limit - 1)}…';
}
