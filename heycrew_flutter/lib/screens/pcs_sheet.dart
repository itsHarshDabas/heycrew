import 'package:heycrew_client/heycrew_client.dart';

import '../ui/flutter.dart';
import '../ui/look.dart';
import '../ui/parts.dart';

/// Your PCs: go to another one, connect one, or remove one.
Future<void> showPcs(
  BuildContext context, {
  required List<Pc> pcs,
  required Pc current,
  required bool account,
  required void Function(Pc) onPick,
  required VoidCallback onConnect,
  required Future<void> Function(Pc) onForget,
  required VoidCallback onSignOut,
}) => showModalBottomSheet<void>(
  context: context,
  backgroundColor: Paints.sheet,
  isScrollControlled: true,
  constraints: const BoxConstraints(maxWidth: 560),
  shape: const RoundedRectangleBorder(
    borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
  ),
  builder: (sheet) {
    void then(VoidCallback work) {
      Navigator.pop(sheet);
      work();
    }

    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 24, 20, 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text('Your PCs', style: Type.displayM),
            const SizedBox(height: 12),
            for (final pc in pcs)
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Material(
                  color: Paints.quiet,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                    side: pc.id == current.id
                        ? const BorderSide(color: Paints.ink, width: 2)
                        : BorderSide.none,
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: InkWell(
                    onTap: pc.id == current.id
                        ? () => Navigator.pop(sheet)
                        : () => then(() => onPick(pc)),
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(16, 8, 8, 8),
                      child: Row(
                        children: [
                          const Glyph('pc'),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(pc.name, style: Type.bodyMStrong),
                          ),
                          if (!pc.demo)
                            TextButton(
                              onPressed: () async {
                                if (await _sure(sheet, pc) && sheet.mounted) {
                                  then(() => onForget(pc));
                                }
                              },
                              child: Text(
                                'Remove',
                                style: Type.bodySStrong.on(Paints.bad),
                              ),
                            )
                          else
                            const SizedBox(height: 40),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            const SizedBox(height: 8),
            Pill(
              account ? 'Connect another PC' : 'Sign in to connect your own PC',
              onTap: () => then(onConnect),
            ),
            const SizedBox(height: 8),
            Pill(
              account ? 'Sign out' : 'Leave the demo',
              fill: Fill.outline,
              onTap: () => then(onSignOut),
            ),
          ],
        ),
      ),
    );
  },
);

Future<bool> _sure(BuildContext context, Pc pc) async =>
    await showDialog<bool>(
      context: context,
      builder: (dialog) => AlertDialog(
        backgroundColor: Paints.sheet,
        title: Text('Remove ${pc.name}?', style: Type.displayM),
        content: Text(
          'Its chat and log are deleted from the hub, and the crew stops. Your files stay as they are. '
          'You can connect it again with a new code.',
          style: Type.bodyM,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialog, false),
            child: Text('Keep it', style: Type.bodyMStrong),
          ),
          TextButton(
            onPressed: () => Navigator.pop(dialog, true),
            child: Text('Remove', style: Type.bodyMStrong.on(Paints.bad)),
          ),
        ],
      ),
    ) ??
    false;
