import 'package:heycrew_client/heycrew_client.dart';

import '../crew/roles.dart';
import 'flutter.dart';

/// The whole crew side by side, looking over the edge of the sheet. Whoever works stands taller.
/// The bottom of this widget is the edge; everybody is drawn further down than that, behind the sheet.
class CrewRow extends StatelessWidget {
  const CrewRow({
    required this.crew,
    required this.active,
    required this.activeMood,
    required this.othersMood,
    super.key,
  });

  static const height = 104.0;

  final List<CrewMember> crew;
  final String? active;
  final Mood activeMood;
  final Mood othersMood;

  @override
  Widget build(BuildContext context) => SizedBox(
    height: height,
    child: LayoutBuilder(
      builder: (context, box) {
        const side = 8.0;
        final each =
            (box.maxWidth - 2 * side) / (crew.isEmpty ? 1 : crew.length);
        return Stack(
          clipBehavior: Clip.none,
          children: [
            for (final (i, member) in crew.indexed)
              _place(member, side + each * i + each / 2, each),
          ],
        );
      },
    ),
  );

  Widget _place(CrewMember member, double center, double each) {
    final up = member.role == active && activeMood != Mood.asleep;
    final mood = !member.available
        ? Mood.asleep
        : up
        ? activeMood
        : othersMood;
    var (size, shows) = switch (mood) {
      _ when up => (124.0, 104.0),
      Mood.done => (104.0, 98.0),
      Mood.asleep => (104.0, 72.0),
      _ => (88.0, 60.0),
    };
    final fits = (each * (up ? 1.25 : 0.95) / size).clamp(0.0, 1.0);
    size *= fits;
    shows *= fits;
    return AnimatedPositioned(
      key: ValueKey(member.role),
      duration: const Duration(milliseconds: 350),
      curve: Curves.easeOutBack,
      left: center - size / 2,
      top: height - shows,
      width: size,
      height: size,
      child: FittedBox(child: CrewArt(member.role, mood: mood, size: 120)),
    );
  }
}

/// The crew together, with the Lead in front. Fills its box and is cut off at the bottom by whatever comes next.
class CrewGroup extends StatelessWidget {
  const CrewGroup({
    required this.crew,
    required this.mood,
    this.front = 'lead',
    this.frontMood,
    this.close = false,
    super.key,
  });

  final List<CrewMember> crew;
  final Mood mood;
  final String front;
  final Mood? frontMood;

  /// For a narrow, tall place: whoever is in front gets most of the width, and two others stand before them.
  final bool close;

  // Center from the middle, top, size. For a Lead of 206 that shows 176.
  static const _others = [
    (-124.0, 56.0, 142.0),
    (128.0, 40.0, 150.0),
    (-92.0, -22.0, 112.0),
    (92.0, -22.0, 112.0),
    (-172.0, 2.0, 100.0),
    (172.0, 0.0, 100.0),
    (0.0, -66.0, 100.0),
  ];

  static const _before = [(-97.0, 92.0, 106.0), (97.0, 84.0, 110.0)];

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, box) {
      final others = [
        for (final m in crew)
          if (m.role != front) m,
      ].take(_others.length).toList();
      final above = others.length > 6
          ? 66.0
          : others.length > 2
          ? 22.0
          : 0.0;
      final scale = [
        box.maxHeight / (176 + above),
        box.maxWidth / (close ? 296 : 412),
        2.0,
      ].reduce((a, b) => a < b ? a : b);
      final base = box.maxHeight - 176 * scale;
      Widget at(String role, Mood mood, double x, double top, double size) =>
          Positioned(
            left: box.maxWidth / 2 + (x - size / 2) * scale,
            top: base + top * scale,
            child: CrewArt(role, mood: mood, size: size * scale),
          );
      Widget other(int i) {
        final m = others[i];
        final (x, top, size) = close && i < 2 ? _before[i] : _others[i];
        return at(m.role, m.available ? mood : Mood.asleep, x, top, size);
      }

      final lead = at(front, frontMood ?? mood, 0, 0, 206);
      return Stack(
        clipBehavior: Clip.none,
        children: [
          for (var i = others.length - 1; i >= (close ? 2 : 0); i--) other(i),
          lead,
          if (close)
            for (var i = 0; i < others.length && i < 2; i++) other(i),
        ],
      );
    },
  );
}

/// All eight, piled up, for the first screen.
class CrewPile extends StatelessWidget {
  const CrewPile({super.key});

  static const size = Size(412, 425);

  @override
  Widget build(BuildContext context) => FittedBox(
    fit: BoxFit.contain,
    alignment: Alignment.bottomCenter,
    clipBehavior: Clip.none,
    child: SizedBox.fromSize(
      size: size,
      child: const Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned(left: 51, top: 7, child: CrewArt('security', size: 134)),
          Positioned(left: 218, top: 4, child: CrewArt('scout', size: 142)),
          Positioned(left: -6, top: 105, child: CrewArt('backend', size: 144)),
          Positioned(left: 133, top: 88, child: CrewArt('tester', size: 146)),
          Positioned(
            left: 274,
            top: 146,
            child: CrewArt('frontend', size: 146),
          ),
          Positioned(
            left: -14,
            top: 236,
            child: CrewArt('designer', size: 168),
          ),
          Positioned(
            left: 264,
            top: 262,
            child: CrewArt('reviewer', size: 164),
          ),
          Positioned(left: 104, top: 242, child: CrewArt('lead', size: 204)),
        ],
      ),
    ),
  );
}
