import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import '../crew/feed.dart';
import '../crew/words.dart';
import '../ui/flutter.dart';
import '../ui/look.dart';
import '../ui/parts.dart';

/// The message box. It's locked while the PC is offline, and turns into Stop while the crew works.
class Composer extends StatelessWidget {
  const Composer({
    required this.feed,
    required this.controller,
    required this.focus,
    required this.changing,
    required this.onSend,
    required this.onStop,
    required this.onCancel,
    super.key,
  });

  final CrewFeed feed;
  final TextEditingController controller;
  final FocusNode focus;

  /// You are saying what should be different in the plan.
  final bool changing;
  final VoidCallback onSend;
  final VoidCallback onStop;
  final VoidCallback onCancel;

  @override
  Widget build(BuildContext context) {
    final Widget inside;
    if (!feed.pc.online) {
      inside = _resting('Waiting for ${feed.pc.name}', icon: 'lock');
    } else if (!feed.connected) {
      inside = _resting('Waiting for the hub', icon: 'lock');
    } else if (feed.busy && !changing) {
      final who = headline(feed).$1.split(' is ').first;
      inside = Row(
        children: [
          Expanded(child: _resting('$who is working')),
          Pill('Stop', icon: 'stop', height: 44, padding: 18, onTap: onStop),
        ],
      );
    } else {
      inside = Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Expanded(
            child: CallbackShortcuts(
              bindings: {
                // On a phone the enter key makes a new line, there is no shift to press with it.
                if (kIsWeb ||
                    !const {
                      TargetPlatform.android,
                      TargetPlatform.iOS,
                    }.contains(defaultTargetPlatform))
                  const SingleActivator(LogicalKeyboardKey.enter): onSend,
              },
              child: TextField(
                controller: controller,
                focusNode: focus,
                minLines: 1,
                maxLines: 6,
                textCapitalization: TextCapitalization.sentences,
                style: Type.bodyM,
                decoration: InputDecoration(
                  hintText: changing
                      ? 'What should be different?'
                      : 'Message the Lead',
                  hintStyle: Type.bodyM.on(Paints.hint),
                  border: InputBorder.none,
                  isDense: true,
                  contentPadding: const EdgeInsets.fromLTRB(16, 8, 12, 13),
                ),
              ),
            ),
          ),
          if (changing)
            RoundButton(
              'cross',
              label: 'Leave the plan as it is',
              back: Colors.transparent,
              onTap: onCancel,
            ),
          RoundButton(
            'send',
            label: 'Send',
            back: Paints.ink,
            color: Colors.white,
            onTap: onSend,
          ),
        ],
      );
    }
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: Paints.quiet,
          borderRadius: BorderRadius.circular(30),
        ),
        child: Padding(padding: const EdgeInsets.all(8), child: inside),
      ),
    );
  }

  Widget _resting(String text, {String? icon}) => SizedBox(
    height: 44,
    child: Row(
      children: [
        const SizedBox(width: 16),
        if (icon != null) ...[
          Glyph(icon, size: 20, color: Paints.hint),
          const SizedBox(width: 10),
        ],
        Expanded(
          child: Text(
            text,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: Type.bodyM.on(Paints.hint),
          ),
        ),
      ],
    ),
  );
}
