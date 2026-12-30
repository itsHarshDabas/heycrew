import 'package:heycrew_client/heycrew_client.dart';

/// A plan the Lead wrote, and what it said around it.
class Plan {
  Plan(this.title, this.steps, this.said);

  final String title;
  final List<PlanStep> steps;
  final String said;

  static final _title = RegExp(
    r'^[ \t#>*_]*plan[ \t*_]*:[ \t*_]*(.+?)[ \t*_]*$',
    caseSensitive: false,
    multiLine: true,
  );
  static final _step = RegExp(r'^\s*[*_]*\d{1,2}[.)][*_]*\s+(.+)$');
  static final _who = RegExp(r'\s*[(\[]([^()\[\]]+)[)\]][.*_\s]*$');
  static const _most = 12;

  /// Finds `PLAN: name` with numbered steps below it. Null when the reply is just a reply.
  ///
  /// [names] is every way to write a crew member's name, in small letters, with its role.
  static Plan? find(String reply, Map<String, String> names) {
    // The last one counts, when the Lead changed its mind on the way.
    for (final match in _title.allMatches(reply).toList().reversed) {
      final steps = <PlanStep>[];
      final after = <String>[];
      for (final line in reply.substring(match.end).split('\n')) {
        final step = _step.firstMatch(line);
        if (step != null && after.isEmpty) {
          steps.add(_read(step[1]!, names));
        } else if (line.trim().isNotEmpty) {
          if (steps.isNotEmpty && after.isEmpty && line.startsWith('  ')) {
            final last = steps.removeLast();
            steps.add(last.copyWith(text: '${last.text} ${line.trim()}'));
          } else {
            after.add(line.trim());
          }
        }
      }
      if (steps.isEmpty) continue;
      return Plan(
        match[1]!.trim(),
        steps.take(_most).toList(),
        [
          reply.substring(0, match.start).trim(),
          after.join('\n'),
        ].where((s) => s.isNotEmpty).join('\n\n'),
      );
    }
    return null;
  }

  static PlanStep _read(String text, Map<String, String> names) {
    text = text.trim();
    final who = _who.firstMatch(text);
    final role = who == null ? null : names[who[1]!.trim().toLowerCase()];
    return PlanStep(
      text: _plain(role == null ? text : text.substring(0, who!.start)),
      role: role ?? 'lead',
    );
  }

  static String _plain(String text) =>
      text.replaceAll('**', '').replaceAll('__', '').trim();
}
