import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:heycrew_client/heycrew_client.dart';

import 'flutter.dart';
import 'look.dart';

class Glyph extends StatelessWidget {
  const Glyph(this.name, {this.size = 22, this.color = Paints.ink, super.key});

  final String name;
  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) => SvgPicture.asset(
    'assets/icons/$name.svg',
    width: size,
    height: size,
    colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
    excludeFromSemantics: true,
  );
}

enum Fill { dark, outline, quiet, white }

/// The wide round button.
class Pill extends StatelessWidget {
  const Pill(
    this.label, {
    required this.onTap,
    this.fill = Fill.dark,
    this.icon,
    this.height = 56,
    this.padding = 24,
    super.key,
  });

  final String label;
  final VoidCallback? onTap;
  final Fill fill;
  final String? icon;
  final double height;
  final double padding;

  @override
  Widget build(BuildContext context) {
    final off = onTap == null;
    final (back, front) = switch (fill) {
      _ when off && fill == Fill.dark => (Paints.quiet, Paints.hint),
      Fill.dark => (Paints.ink, Colors.white),
      Fill.outline => (Colors.transparent, off ? Paints.hint : Paints.ink),
      Fill.quiet => (Paints.quiet, Paints.ink),
      Fill.white => (Colors.white, Paints.ink),
    };
    return Semantics(
      button: true,
      enabled: !off,
      child: Material(
        color: back,
        shape: StadiumBorder(
          side: fill == Fill.outline
              ? BorderSide(color: front, width: 2)
              : BorderSide.none,
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: height),
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: padding, vertical: 6),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (icon != null) ...[
                    Glyph(icon!, size: 20, color: front),
                    const SizedBox(width: 8),
                  ],
                  Flexible(
                    child: Text(
                      label,
                      style: Type.bodyMStrong.on(front),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class RoundButton extends StatelessWidget {
  const RoundButton(
    this.icon, {
    required this.label,
    required this.onTap,
    this.back = Colors.white,
    this.color = Paints.ink,
    super.key,
  });

  final String icon;
  final String label;
  final VoidCallback? onTap;
  final Color back;
  final Color color;

  @override
  Widget build(BuildContext context) => Tooltip(
    message: label,
    child: Material(
      color: back,
      shape: const CircleBorder(),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: SizedBox.square(
          dimension: 44,
          child: Center(child: Glyph(icon, color: color)),
        ),
      ),
    ),
  );
}

/// A text field in the look of the design.
class Field extends StatelessWidget {
  const Field({
    required this.controller,
    required this.hint,
    this.onSubmit,
    this.keyboard,
    this.autofill,
    this.autofocus = false,
    this.focus,
    super.key,
  });

  final FocusNode? focus;
  final TextEditingController controller;
  final String hint;
  final VoidCallback? onSubmit;
  final TextInputType? keyboard;
  final List<String>? autofill;
  final bool autofocus;

  @override
  Widget build(BuildContext context) => TextField(
    controller: controller,
    autofocus: autofocus,
    focusNode: focus,
    keyboardType: keyboard,
    autofillHints: autofill,
    autocorrect: false,
    style: Type.bodyL,
    onSubmitted: (_) => onSubmit?.call(),
    decoration: InputDecoration(
      hintText: hint,
      hintStyle: Type.bodyL.on(Paints.hint),
      filled: true,
      fillColor: Paints.quiet,
      contentPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(28),
        borderSide: BorderSide.none,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(28),
        borderSide: const BorderSide(color: Paints.ink, width: 2),
      ),
    ),
  );
}

/// Does something with the hub and tells you in plain words when it didn't work.
Future<bool> attempt(BuildContext context, Future<void> Function() work) async {
  final messenger = ScaffoldMessenger.maybeOf(context);
  try {
    await work();
    return true;
  } catch (error) {
    if (messenger != null) say(messenger, problemWords(error));
    return false;
  }
}

String problemWords(Object error) => switch (error) {
  HubProblem(:final message) => message,
  FormatException(:final message) => message,
  _ => 'That didn’t reach the hub. Check your internet and try again.',
};

void say(ScaffoldMessengerState messenger, String text) => messenger
  ..hideCurrentSnackBar()
  ..showSnackBar(
    SnackBar(
      content: Text(text, style: Type.bodyM.on(Colors.white)),
      backgroundColor: Paints.ink,
      behavior: SnackBarBehavior.floating,
      width: MediaQuery.sizeOf(messenger.context).width > 640 ? 600 : null,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
    ),
  );

/// What a crew member says: `code` and **bold** are drawn, the rest stays as it is.
class Said extends StatelessWidget {
  const Said(this.text, {this.style, super.key});

  final String text;
  final TextStyle? style;

  static final _marks = RegExp(
    r'```[a-zA-Z]*\n?([\s\S]*?)```|`([^`\n]+)`|\*\*([^*\n]+)\*\*',
  );

  static List<InlineSpan> spans(String text, TextStyle base) {
    final spans = <InlineSpan>[];
    final code = Type.codeM.copyWith(
      fontSize: base.fontSize! - 1.5,
      height: base.height! * base.fontSize! / (base.fontSize! - 1.5),
      color: base.color,
    );
    var from = 0;
    for (final mark in _marks.allMatches(text)) {
      spans.add(TextSpan(text: text.substring(from, mark.start)));
      final inCode = mark.group(1)?.trimRight() ?? mark.group(2);
      spans.add(
        inCode != null
            ? TextSpan(text: inCode, style: code)
            : TextSpan(
                text: mark.group(3),
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                  fontVariations: [FontVariation('wght', 600)],
                ),
              ),
      );
      from = mark.end;
    }
    return spans..add(TextSpan(text: text.substring(from)));
  }

  @override
  Widget build(BuildContext context) {
    final base = style ?? Type.bodyL;
    final tidy = text
        .trim()
        .replaceAll(RegExp(r'^[-*] ', multiLine: true), '•  ')
        .replaceAll(RegExp(r'^#+ ', multiLine: true), '');
    return SelectionArea(
      child: Text.rich(TextSpan(style: base, children: spans(tidy, base))),
    );
  }
}

/// A page for one thing: back button, title, content. On a laptop it stays as wide as a phone.
class Sheet extends StatelessWidget {
  const Sheet({
    required this.title,
    required this.children,
    this.about,
    this.top,
    super.key,
  });

  final String title;
  final String? about;
  final Widget? top;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) => AnnotatedRegion(
    value: SystemUiOverlayStyle.dark,
    child: Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 600),
            child: ListView(
              padding: const EdgeInsets.fromLTRB(20, 6, 20, 32),
              children: [
                Align(
                  alignment: Alignment.centerLeft,
                  child: Transform.translate(
                    offset: const Offset(-8, 0),
                    child: RoundButton(
                      'back',
                      label: 'Back',
                      onTap: () => Navigator.maybePop(context),
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                Semantics(
                  header: true,
                  child: Text(title, style: Type.displayL),
                ),
                if (about != null) ...[
                  const SizedBox(height: 6),
                  Text(about!, style: Type.bodyM.on(Paints.muted)),
                ],
                const SizedBox(height: 18),
                ...children,
              ],
            ),
          ),
        ),
      ),
    ),
  );
}

bool h24(BuildContext context) => MediaQuery.alwaysUse24HourFormatOf(context);
