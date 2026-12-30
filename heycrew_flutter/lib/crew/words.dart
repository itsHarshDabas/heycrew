import 'package:heycrew_client/heycrew_client.dart';

import 'feed.dart';
import 'roles.dart';

/// "6:02 PM", or "18:02" when the phone is set that way.
String clock(DateTime at, {bool h24 = false, bool suffix = true}) {
  final t = at.toLocal();
  final minutes = '${t.minute}'.padLeft(2, '0');
  if (h24) return '${'${t.hour}'.padLeft(2, '0')}:$minutes';
  final hour = t.hour % 12 == 0 ? 12 : t.hour % 12;
  return '$hour:$minutes${suffix ? (t.hour < 12 ? ' AM' : ' PM') : ''}';
}

const _months = [
  'January',
  'February',
  'March',
  'April',
  'May',
  'June',
  'July',
  'August',
  'September',
  'October',
  'November',
  'December',
];

String day(DateTime at, {DateTime? now}) {
  final t = at.toLocal();
  final today = (now ?? DateTime.now()).toLocal();
  final days = DateTime.utc(
    today.year,
    today.month,
    today.day,
  ).difference(DateTime.utc(t.year, t.month, t.day)).inDays;
  return switch (days) {
    0 => 'Today',
    1 => 'Yesterday',
    _ => '${t.day} ${_months[t.month - 1]}',
  };
}

String lasted(Duration time) {
  if (time.inSeconds < 60) return 'less than a minute';
  if (time.inMinutes == 1) return '1 minute';
  if (time.inMinutes < 90) return '${time.inMinutes} minutes';
  final hours = (time.inMinutes / 60).round();
  return '$hours hours';
}

String _number(int n) =>
    const [
      'none',
      'one',
      'two',
      'three',
      'four',
      'five',
      'six',
      'seven',
      'eight',
      'nine',
    ].elementAtOrNull(n) ??
    '$n';

const _past = {
  'Running': 'Ran',
  'Editing': 'Edited',
  'Writing': 'Wrote',
  'Reading': 'Read',
  'Searching': 'Searched',
  'Looking': 'Looked',
  'Opening': 'Opened',
  'Starting': 'Started',
  'Updating': 'Updated',
  'Checking': 'Checked',
  'Using': 'Used',
  'Browsing': 'Browsed',
};

/// "Reading main.dart" as (what, which one). Things that sit in a file or a terminal are shown as code.
(String, String) stepWords(String step, {required bool over}) {
  final space = step.indexOf(' ');
  final verb = space < 0 ? step : step.substring(0, space);
  final rest = space < 0 ? '' : step.substring(space + 1);
  final word = over ? (_past[verb] ?? verb) : verb;
  final code =
      const {'Running', 'Editing', 'Writing', 'Reading', 'Opening'}.contains(
        verb,
      ) &&
      !const {
        'a command',
        'files',
        'a file',
        'the message',
        'the answer',
        'your message',
      }.contains(rest);
  return code ? (word, rest) : ('$word $rest'.trim(), '');
}

/// The big line at the top and the small one under it.
(String, String) headline(CrewFeed feed, {bool h24 = false}) {
  final pc = feed.pc;
  String name(String? role) => labelOf(pc, role ?? 'lead');
  if (!pc.online) {
    if (feed.loaded && pc.crew.isEmpty) {
      return ('Almost there', 'Waiting for ${pc.name} to say hello');
    }
    return (
      'Your PC is offline',
      'The crew wakes up when it’s back. Last seen ${_when(pc.lastSeen, h24)}',
    );
  }
  final ask = feed.open;
  if (ask != null) {
    return (
      'Your call',
      ask.kind == AskKind.plan
          ? '${name(ask.role)} has a plan for you'
          : '${name(ask.role)} is waiting for your answer',
    );
  }
  switch (pc.phase) {
    case CrewPhase.ready:
      final awake = pc.crew.where((m) => m.available).length;
      return (
        'Ready when you are',
        awake < pc.crew.length
            ? '$awake of ${pc.crew.length} are awake'
            : switch (awake) {
                1 => '${pc.crew.first.label} is awake',
                2 => 'Both are awake',
                _ => 'All ${_number(awake)} are awake',
              },
      );
    case CrewPhase.planning:
      return ('${name(pc.role)} is planning', pc.line);
    case CrewPhase.building:
      return ('${name(pc.role)} is building', pc.line);
    case CrewPhase.checking:
      return ('${name(pc.role)} is checking', pc.line);
    case CrewPhase.done:
      final task = feed.task;
      final ended = task?.endedAt;
      if (task == null || ended == null) return ('All done', pc.line);
      final asked = feed.asks.where((a) => a.taskId == task.id).length;
      final time = 'Took ${lasted(ended.difference(task.startedAt))}';
      return (
        'All done',
        switch (asked) {
          0 => time,
          1 => '$time and asked you once',
          2 => '$time and asked you twice',
          _ => '$time and asked you ${_number(asked)} times',
        },
      );
    case CrewPhase.stopped:
      final last = feed.asks.where((a) => a.taskId == pc.taskId).lastOrNull;
      return last?.answer == AskAnswer.timeout
          ? ('No answer, so no', 'Lead stopped and waits for you')
          : ('Stopped', pc.line);
  }
}

String _when(DateTime at, bool h24) {
  final date = day(at);
  final time = clock(at, h24: h24);
  return date == 'Today' ? time : '${date.toLowerCase()} at $time';
}

String commandQuestion(Pc pc, Ask ask) => ask.what.isEmpty
    ? 'Can ${labelOf(pc, ask.role)} run this command?'
    : 'Can ${labelOf(pc, ask.role)} ${ask.what}?';

/// What happened to a question, for the card that stays in the chat.
String planOutcome(Ask ask, {bool h24 = false}) {
  final at = clock(ask.answeredAt ?? ask.expiresAt, h24: h24);
  return switch (ask.answer) {
    AskAnswer.yes => 'You approved this at $at',
    AskAnswer.no => 'You said no at $at',
    AskAnswer.change => 'You asked for changes at $at',
    AskAnswer.timeout || null => 'No answer, so nothing was changed',
  };
}
