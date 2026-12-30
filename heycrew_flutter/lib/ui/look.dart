import 'flutter.dart';

/// The colors from the design. Yellow is only used while the crew waits for you.
abstract final class Paints {
  static const ink = Color(0xFF121A33);
  static const muted = Color(0xFF525C78);
  static const hint = Color(0xFF6B7590);
  static const sheet = Color(0xFFFFFFFF);
  static const quiet = Color(0xFFF0F3FA);
  static const line = Color(0xFFDCE2EE);
  static const call = Color(0xFFFFC61A);
  static const callPressed = Color(0xFFEFB100);
  static const good = Color(0xFF007A5B);
  static const bad = Color(0xFFC4262E);
  static const night = Color(0xFF1B2440);
  static const nightRaised = Color(0xFF2C375C);
  static const nightText = Color(0xFFC5CFEA);
}

/// The text styles from the design.
abstract final class Type {
  static final displayXXL = _title(84, 84, 800, -2);
  static final displayXL = _title(44, 46, 800, -0.6);
  static final displayL = _title(32, 36, 800, -0.3);
  static final displayM = _title(24, 28, 700, -0.1);
  static final displayS = _title(19, 24, 700, 0);
  static final bodyL = _text(17, 26, 400);
  static final bodyM = _text(16, 24, 400);
  static final bodyMStrong = _text(16, 24, 600);
  static final bodyS = _text(14, 20, 400);
  static final bodySStrong = _text(14, 20, 600);
  static final bodyXS = _text(12, 16, 500);
  static final codeM = _style('JetBrains Mono', 16, 25, 500, 0);
  static final codeS = _style('JetBrains Mono', 13, 20, 500, 0);
  static final codeXS = _style('JetBrains Mono', 12, 16, 500, 0);

  static TextStyle _title(double size, double line, int weight, double space) =>
      _style('Gabarito', size, line, weight, space);

  static TextStyle _text(double size, double line, int weight) =>
      _style('Onest', size, line, weight, 0);

  static TextStyle _style(
    String family,
    double size,
    double line,
    int weight,
    double space,
  ) => TextStyle(
    fontFamily: family,
    fontSize: size,
    height: line / size,
    fontWeight: FontWeight(weight),
    fontVariations: [FontVariation('wght', weight.toDouble())],
    letterSpacing: space,
    leadingDistribution: TextLeadingDistribution.even,
    color: Paints.ink,
  );
}

extension Tinted on TextStyle {
  TextStyle on(Color color) => copyWith(color: color);
}

/// From this width on, the crew, the chat and the log stand next to each other.
const wideFrom = 1000.0;

bool isWide(BuildContext context) =>
    MediaQuery.sizeOf(context).width >= wideFrom;

ThemeData theme() => ThemeData(
  colorScheme: ColorScheme.fromSeed(
    seedColor: Paints.ink,
    primary: Paints.ink,
    surface: Paints.sheet,
  ),
  scaffoldBackgroundColor: Paints.sheet,
  fontFamily: 'Onest',
  splashFactory: InkRipple.splashFactory,
  textSelectionTheme: const TextSelectionThemeData(
    cursorColor: Paints.ink,
    selectionColor: Color(0x552F62F5),
    selectionHandleColor: Paints.ink,
  ),
);
