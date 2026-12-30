import 'package:heycrew_client/heycrew_client.dart';

import 'feed.dart';
import 'roles.dart';
import 'words.dart';

enum LogFilter {
  everything('Everything'),
  answers('Your answers'),
  commands('Commands');

  const LogFilter(this.label);
  final String label;
}

/// What you did, with its own sign.
enum You { wrote, yes, no, late }

class LogLine {
  const LogLine(
    this.at,
    this.text, {
    this.role = '',
    this.you,
    this.code = '',
    this.detail = '',
    this.filters = const {},
  });

  final DateTime at;
  final String text;
  final String role;
  final You? you;
  final String code;
  final String detail;
  final Set<LogFilter> filters;
}

class LogGroup {
  const LogGroup(this.title, this.about, this.lines);
  final String title;
  final String about;
  final List<LogLine> lines;
}

/// The log, one group for each task, the newest first.
List<LogGroup> logOf(
  CrewFeed feed, {
  LogFilter filter = LogFilter.everything,
  DateTime? now,
}) {
  final groups = <LogGroup>[];
  for (final task in feed.tasks.reversed) {
    final lines = [
      for (final line in _linesOf(feed, task))
        if (filter == LogFilter.everything || line.filters.contains(filter))
          line,
    ];
    if (lines.isEmpty) continue;
    final ended = task.endedAt;
    final how = ended == null
        ? 'still going'
        : task.done
        ? 'done in ${lasted(ended.difference(task.startedAt))}'
        : 'stopped';
    groups.add(
      LogGroup(task.title, '${day(task.startedAt, now: now)}, $how', lines),
    );
  }
  return groups;
}

List<LogLine> _linesOf(CrewFeed feed, CrewTask task) {
  final pc = feed.pc;
  final lines = <LogLine>[];

  for (final ask in feed.asks.where((a) => a.taskId == task.id)) {
    final who = labelOf(pc, ask.role);
    final plan = ask.kind == AskKind.plan;
    final filters = {LogFilter.answers, if (!plan) LogFilter.commands};
    final steps = ask.steps.length;
    lines.add(
      LogLine(
        ask.at,
        plan
            ? '$who sent a plan with $steps ${steps == 1 ? 'step' : 'steps'}'
            : ask.what.isEmpty
            ? '$who asked to run'
            : '$who asked to ${ask.what}',
        role: ask.role,
        code: plan ? '' : ask.title,
        filters: filters,
      ),
    );
    final answer = ask.answer;
    if (answer == null) continue;
    final (you, text) = switch (answer) {
      AskAnswer.yes when plan => (You.yes, 'You approved the plan'),
      AskAnswer.yes => (
        You.yes,
        ask.onPc ? 'You allowed it at the PC' : 'You allowed it',
      ),
      AskAnswer.change => (You.wrote, 'You asked for a different plan'),
      AskAnswer.no when plan => (You.no, 'You said no to the plan'),
      AskAnswer.no => (
        You.no,
        ask.onPc ? 'You didn’t allow it, at the PC' : 'You didn’t allow it',
      ),
      AskAnswer.timeout => (
        You.late,
        plan
            ? 'No answer from you, so no'
            : 'No answer from you, so not allowed',
      ),
    };
    lines.add(
      LogLine(
        ask.answeredAt ?? ask.expiresAt,
        text,
        you: you,
        filters: filters,
      ),
    );
  }

  var reading = <Entry>[];
  var changing = <Entry>[];
  void flush() {
    if (reading.isNotEmpty) {
      lines.add(_together(pc, reading, 'read'));
    }
    if (changing.isNotEmpty) {
      lines.add(_together(pc, changing, 'changed'));
    }
    reading = [];
    changing = [];
  }

  for (final entry in feed.entries.where((e) => e.taskId == task.id)) {
    final who = labelOf(pc, entry.role);
    if (entry.kind == EntryKind.step) {
      final before = reading.lastOrNull ?? changing.lastOrNull;
      if (before != null && before.role != entry.role) flush();
      if (entry.text.startsWith('Reading ')) {
        reading.add(entry);
      } else if (entry.text.startsWith('Editing ') ||
          entry.text.startsWith('Writing ')) {
        changing.add(entry);
      } else if (entry.text.startsWith('Running ')) {
        flush();
        lines.add(
          LogLine(
            entry.at,
            '$who ran',
            role: entry.role,
            code: entry.text.substring('Running '.length),
            filters: const {LogFilter.commands},
          ),
        );
      }
      continue;
    }
    flush();
    switch (entry.kind) {
      case EntryKind.you:
        lines.add(
          LogLine(entry.at, 'You wrote', you: You.wrote, detail: entry.text),
        );
      case EntryKind.asked:
        lines.add(
          LogLine(
            entry.at,
            '$who asked ${labelOf(pc, entry.toRole)}',
            role: entry.role,
            detail: entry.text,
          ),
        );
      case EntryKind.answered:
        lines.add(
          LogLine(
            entry.at,
            '$who answered',
            role: entry.role,
            detail: entry.text,
          ),
        );
      case EntryKind.note:
        lines.add(
          LogLine(
            entry.at,
            entry.text,
            role: entry.role.isEmpty ? 'lead' : entry.role,
          ),
        );
      case EntryKind.said || EntryKind.step:
        break;
    }
  }
  flush();

  final ended = task.endedAt;
  if (ended != null) {
    lines.add(
      LogLine(
        ended,
        task.done ? 'Lead finished' : 'The crew stopped',
        role: 'lead',
      ),
    );
  }
  final order = {for (final (i, line) in lines.indexed) line: i};
  return lines..sort((a, b) {
    final time = a.at.compareTo(b.at);
    return time != 0 ? time : order[a]! - order[b]!;
  });
}

LogLine _together(Pc pc, List<Entry> steps, String verb) {
  final names = {
    for (final step in steps) step.text.substring(step.text.indexOf(' ') + 1),
  };
  final who = labelOf(pc, steps.first.role);
  return names.length == 1
      ? LogLine(
          steps.first.at,
          '$who $verb',
          role: steps.first.role,
          code: names.first,
        )
      : LogLine(
          steps.first.at,
          '$who $verb ${names.length} files',
          role: steps.first.role,
        );
}
