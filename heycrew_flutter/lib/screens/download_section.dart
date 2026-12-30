import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';

import '../client.dart';
import '../crew/roles.dart';
import '../ui/flutter.dart';
import '../ui/look.dart';
import '../ui/parts.dart';

/// Where the downloads are. They stay there, whatever server the hub runs on.
const _source = 'https://github.com/itsHarshDabas/heycrew';
const _files = '$_source/releases/latest/download';

/// Get the app, set up the PC, connect the two.
class DownloadSection extends StatelessWidget {
  const DownloadSection({this.hub, super.key});

  final String? hub;

  static void _get(String url) =>
      launchUrl(Uri.parse(url), webOnlyWindowName: '_self');

  @override
  Widget build(BuildContext context) {
    final address = hub ?? client.host;
    final steps = [
      _Step(
        role: 'designer',
        title: 'Get the app',
        text:
            'Install it on your Android phone. On any other device, sign in on this page. It’s the same app.',
        children: [
          Pill(
            'Download for Android',
            onTap: () => _get('$_files/heycrew.apk'),
          ),
        ],
      ),
      _Step(
        role: 'backend',
        title: 'Set up your PC',
        text:
            'The crew works through HeyAgent. The HeyCrew Gateway connects it to your phone.',
        children: [
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final (name, file) in const [
                ('Windows', 'heycrew-windows-x64.zip'),
                ('macOS', 'heycrew-macos-arm64.tar.gz'),
                ('Linux', 'heycrew-linux-x64.tar.gz'),
              ])
                Pill(
                  name,
                  fill: Fill.outline,
                  height: 44,
                  padding: 18,
                  onTap: () => _get('$_files/$file'),
                ),
            ],
          ),
          const SizedBox(height: 12),
          const Command('pip install hey-agent'),
          const Command('heycrew setup --folder my-project'),
        ],
      ),
      _Step(
        role: 'lead',
        title: 'Connect the two',
        text:
            'Start HeyAgent and the Gateway. It shows a code. Type that in the app and send your first idea.',
        children: [
          const Command('heyagent start'),
          Command('heycrew start --hub $address'),
        ],
      ),
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text('Get your own crew', style: Type.displayL),
        const SizedBox(height: 20),
        LayoutBuilder(
          builder: (context, box) => box.maxWidth < 800
              ? Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    for (final step in steps)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 16),
                        child: step,
                      ),
                  ],
                )
              : IntrinsicHeight(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      for (final (i, step) in steps.indexed) ...[
                        if (i > 0) const SizedBox(width: 20),
                        Expanded(child: step),
                      ],
                    ],
                  ),
                ),
        ),
        const SizedBox(height: 20),
        Text(
          'Your code and your Claude sign-in stay on your PC. Messages, plans and commands pass through the hub, '
          'so it can read those. You can run the hub yourself.',
          style: Type.bodyS.on(Paints.muted),
        ),
        Align(
          alignment: Alignment.centerLeft,
          child: TextButton(
            onPressed: () => _get(_source),
            style: TextButton.styleFrom(padding: EdgeInsets.zero),
            child: Text(
              'The source code is on GitHub',
              style: Type.bodySStrong.copyWith(
                decoration: TextDecoration.underline,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _Step extends StatelessWidget {
  const _Step({
    required this.role,
    required this.title,
    required this.text,
    required this.children,
  });

  final String role;
  final String title;
  final String text;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(20),
    decoration: BoxDecoration(
      color: Role.of(role).tint,
      borderRadius: BorderRadius.circular(28),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            CrewArt(role, size: 56),
            const SizedBox(width: 12),
            Expanded(child: Text(title, style: Type.displayM)),
          ],
        ),
        const SizedBox(height: 12),
        Text(text, style: Type.bodyM),
        const SizedBox(height: 16),
        ...children,
      ],
    ),
  );
}

/// A line for the terminal. A tap copies it.
class Command extends StatelessWidget {
  const Command(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 8),
    child: Tooltip(
      message: 'Copy',
      child: Material(
        color: Paints.ink,
        borderRadius: BorderRadius.circular(16),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: () {
            Clipboard.setData(ClipboardData(text: text));
            say(ScaffoldMessenger.of(context), 'Copied');
          },
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Text(text, style: Type.codeS.on(Colors.white)),
          ),
        ),
      ),
    ),
  );
}
