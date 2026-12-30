import 'dart:io';

import 'package:path/path.dart' as p;
import 'package:toml/toml.dart';

/// HeyAgent's config file, read only. The gateway needs the folders in it.
class HeyAgentConfig {
  HeyAgentConfig(this._values);

  factory HeyAgentConfig.read(Directory home) {
    final file = File(p.join(home.path, 'config.toml'));
    try {
      return HeyAgentConfig(
        TomlDocument.parse(file.readAsStringSync()).toMap(),
      );
    } on Object {
      return HeyAgentConfig(const {});
    }
  }

  final Map<String, dynamic> _values;

  Map<String, dynamic>? _section(String name) =>
      _values[name] is Map<String, dynamic>
      ? _values[name] as Map<String, dynamic>
      : null;

  /// As it's written there, so maybe with a ~. Null when it isn't set.
  String? folderOf(String role) {
    final agent = _section('agents')?[role];
    final folder = agent is Map ? agent['workdir'] : null;
    return folder is String && folder.isNotEmpty ? folder : null;
  }

  num? get approvalTimeout {
    final value = _section('general')?['approval_timeout'];
    return value is num ? value : null;
  }
}

/// HeyAgent gives Claude Code 300 seconds for an answer, so stay well below that.
const approvalTimeout = 240;

String _toml(String text) =>
    '"${text.replaceAll(r'\', '/').replaceAll('"', r'\"')}"';

String _agent(String role, String label, String folder, String prompt) =>
    '''

[agents.$role]
type = "claude-code"
label = "$label"
wake_words = ["$role"]
workdir = ${_toml(folder)}
timeout = 3600
permission = "read-only"
prompt = """
$prompt
"""
''';

const _leadPrompt = '''
You are the Lead Engineer of HeyCrew, a small crew of AI agents on this computer. The user reads you on a phone, so write short, plain sentences without headings, tables or long code. \\
You begin every task in read-only mode. For a question, just answer it. When the task needs any change, look at the code first and then end your reply with a plan, exactly like this: \\
a line "PLAN: " with a short name for it, and below it one numbered line for each step with who does it in brackets, like "1. Add a reset link to the sign-in page (Lead)". \\
Use at most 7 short steps, only name members of the crew that you know exist, and end with a step where the Reviewer checks the changes. Write nothing after the plan and wait. \\
Once the user approved the plan, work on a new git branch whose name starts with crew/, do your steps, and then ask the Reviewer to check. Fix what the Reviewer finds. \\
When the user doesn't allow a command, don't try another way: say what is missing and stop. Never merge, push or publish unless the plan says so. \\
At the end say in two or three sentences what you did, on which branch, and what is still open.''';

const _reviewerPrompt = '''
You are the Reviewer of HeyCrew, a small crew of AI agents on this computer. You read changes and never edit anything. \\
Look at the diff of the current branch and the code around it. Report real problems only, the most serious first, each with its file and why it matters, in 150 words or less. \\
If there is nothing to fix, say so in one sentence.''';

class SetupResult {
  SetupResult(this.text, this.changes);
  final String text;
  final List<String> changes;
}

/// Adds what the crew needs to HeyAgent's config, and leaves everything that's there as it is.
SetupResult addCrew(String config, {required String folder}) {
  final changes = <String>[];
  final known = config.trim().isEmpty
      ? HeyAgentConfig(const {})
      : HeyAgentConfig(TomlDocument.parse(config).toMap());
  var text = config;

  final timeout = known.approvalTimeout;
  if (timeout == null || timeout < approvalTimeout || timeout >= 300) {
    text = setNumber(text, 'general', 'approval_timeout', approvalTimeout);
    changes.add('$approvalTimeout seconds to answer a question');
  }
  final minutes = known._section('team')?['max_minutes'];
  if (minutes is! num || minutes < 60) {
    text = setNumber(text, 'team', 'max_minutes', 60);
    changes.add('60 minutes for one task between the crew');
  }
  final agents = known._section('agents') ?? const {};
  for (final (role, label, prompt) in const [
    ('lead', 'Lead', _leadPrompt),
    ('reviewer', 'Reviewer', _reviewerPrompt),
  ]) {
    if (agents.containsKey(role)) continue;
    text = '${text.trimRight()}\n${_agent(role, label, folder, prompt)}';
    changes.add('$label, working in $folder');
  }
  // Never leave HeyAgent with a file that it can't read.
  TomlDocument.parse(text);
  return SetupResult(text, changes);
}

/// Sets one number in a section, without touching comments or the order of the file.
String setNumber(String text, String section, String key, num value) {
  final lines = text.split('\n');
  final header = RegExp('^\\s*\\[\\s*${RegExp.escape(section)}\\s*\\]');
  final start = lines.indexWhere(header.hasMatch);
  if (start < 0) {
    final before = text.trimRight();
    return '${before.isEmpty ? '' : '$before\n\n'}[$section]\n$key = $value\n';
  }
  var end = lines.indexWhere((l) => l.trimLeft().startsWith('['), start + 1);
  if (end < 0) end = lines.length;
  final line = RegExp('^\\s*${RegExp.escape(key)}\\s*=');
  for (var i = start + 1; i < end; i++) {
    if (line.hasMatch(lines[i])) {
      lines[i] = '$key = $value';
      return lines.join('\n');
    }
  }
  lines.insert(start + 1, '$key = $value');
  return lines.join('\n');
}
