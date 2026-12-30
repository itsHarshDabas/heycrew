import 'package:flutter_svg/flutter_svg.dart';
import 'package:heycrew_client/heycrew_client.dart';

import '../ui/flutter.dart';

enum Mood { ready, working, asking, done, asleep }

/// How a crew member looks and what it's for.
class Role {
  const Role(this.art, this.tint, this.job);

  final String art;
  final Color tint;
  final String job;

  static const _known = {
    'lead': Role('lead', Color(0xFFB7CCFF), 'Plans and talks to you'),
    'reviewer': Role('reviewer', Color(0xFFA2E8D1), 'Reads every change'),
    'designer': Role(
      'designer',
      Color(0xFFFFC5DF),
      'Look, copy and UI review',
    ),
    'backend': Role('backend', Color(0xFFFFCFB3), 'Servers and data'),
    'frontend': Role('frontend', Color(0xFFDACCFF), 'Pages and screens'),
    'tester': Role('tester', Color(0xFFAFE6F3), 'Tries to break it'),
    'security': Role('security', Color(0xFFFFC4C2), 'Looks for weak spots'),
    'scout': Role('scout', Color(0xFFEBD5B8), 'Looks things up'),
  };

  /// A role you made up yourself gets one of the shapes too, always the same one.
  static Role of(String role) {
    final known = _known[role];
    if (known != null) return known;
    final others = _known.values.toList().sublist(3);
    final sum = role.codeUnits.fold(0, (a, b) => a + b);
    final look = others[sum % others.length];
    return Role(look.art, look.tint, 'Your own role');
  }

  static const all = [
    'lead',
    'reviewer',
    'designer',
    'backend',
    'frontend',
    'tester',
    'security',
    'scout',
  ];
}

/// Drawing a crew member. They are square.
class CrewArt extends StatelessWidget {
  const CrewArt(
    this.role, {
    this.mood = Mood.ready,
    required this.size,
    super.key,
  });

  final String role;
  final Mood mood;
  final double size;

  @override
  Widget build(BuildContext context) => RepaintBoundary(
    child: SvgPicture.asset(
      'assets/crew/${Role.of(role).art}-${mood.name}.svg',
      width: size,
      height: size,
      excludeFromSemantics: true,
    ),
  );
}

String labelOf(Pc? pc, String? role) {
  if (role == null || role.isEmpty) return 'You';
  for (final member in pc?.crew ?? const <CrewMember>[]) {
    if (member.role == role) return member.label;
  }
  return role[0].toUpperCase() + role.substring(1);
}
