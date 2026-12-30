import 'package:flutter/foundation.dart';

import '../client.dart';
import '../crew/roles.dart';
import '../ui/crew_views.dart';
import '../ui/flutter.dart';
import '../ui/look.dart';
import '../ui/parts.dart';
import 'download_section.dart';

/// The first screen. In a browser it's also the page where people get the app.
class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({
    required this.onSignIn,
    required this.onDemo,
    required this.onHub,
    this.web = kIsWeb,
    this.hub,
    super.key,
  });

  final VoidCallback onSignIn;
  final Future<void> Function() onDemo;

  /// Another hub was picked.
  final VoidCallback onHub;
  final bool web;

  /// The address to show in the set-up steps. Normally that of the hub in use.
  final String? hub;

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> {
  var _waking = false;
  final _setUp = GlobalKey();

  static const _what =
      'A dev team that works on your own PC. Send an idea, approve the plan, watch it get built.';

  Future<void> _demo() async {
    setState(() => _waking = true);
    await widget.onDemo();
    if (mounted) setState(() => _waking = false);
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: Role.of('lead').tint,
    body: isWide(context) ? _wide(context) : _narrow(context),
  );

  List<Widget> get _buttons => [
    if (widget.web) ...[
      Pill(
        _waking ? 'Waking them up' : 'Try it',
        onTap: _waking ? null : _demo,
      ),
      const SizedBox(height: 10),
      Pill('Sign in', fill: Fill.outline, onTap: widget.onSignIn),
    ] else ...[
      Pill('Sign in', onTap: widget.onSignIn),
      const SizedBox(height: 10),
      Pill(
        _waking ? 'Waking them up' : 'Try the demo crew',
        fill: Fill.outline,
        onTap: _waking ? null : _demo,
      ),
    ],
    const SizedBox(height: 10),
    Text(
      widget.web
          ? 'It runs right here, without an account or a PC.'
          : 'The demo needs no account and no PC.',
      style: Type.bodyS.on(Paints.muted),
      textAlign: TextAlign.center,
    ),
  ];

  Widget _narrow(BuildContext context) {
    final media = MediaQuery.of(context);
    final height = media.size.height;
    final pile = (height * 0.45).clamp(180.0, 425.0);
    final top = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: media.padding.top + 2),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Semantics(
            header: true,
            child: FittedBox(child: Text('HeyCrew', style: Type.displayXXL)),
          ),
        ),
        ClipRect(
          child: SizedBox(
            height: pile,
            width: double.infinity,
            child: const CrewPile(),
          ),
        ),
      ],
    );
    final sheet = Container(
      width: double.infinity,
      constraints: BoxConstraints(
        minHeight: (height - media.padding.top - 88 - pile).clamp(0, height),
      ),
      decoration: const BoxDecoration(
        color: Paints.sheet,
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      padding: EdgeInsets.fromLTRB(24, 28, 24, media.padding.bottom + 20),
      child: Center(
        heightFactor: 1,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 560),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(_what, style: Type.bodyL),
              const SizedBox(height: 24),
              ..._buttons,
              if (widget.web) ...[
                const SizedBox(height: 44),
                DownloadSection(hub: widget.hub),
              ] else
                _hubLink(context),
            ],
          ),
        ),
      ),
    );
    return SingleChildScrollView(child: Column(children: [top, sheet]));
  }

  Widget _wide(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    return SingleChildScrollView(
      child: Column(
        children: [
          SizedBox(
            height: (height * 0.8).clamp(520.0, 760.0),
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 1240),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 48),
                  child: Row(
                    children: [
                      Expanded(
                        flex: 5,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            FittedBox(
                              fit: BoxFit.scaleDown,
                              child: Semantics(
                                header: true,
                                child: Text(
                                  'HeyCrew',
                                  style: Type.displayXXL.copyWith(
                                    fontSize: 120,
                                    letterSpacing: -3,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(height: 12),
                            ConstrainedBox(
                              constraints: const BoxConstraints(maxWidth: 440),
                              child: Text(
                                _what,
                                style: Type.bodyL.copyWith(
                                  fontSize: 21,
                                  height: 1.5,
                                ),
                              ),
                            ),
                            const SizedBox(height: 28),
                            SizedBox(
                              width: 340,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  ..._buttons,
                                  const SizedBox(height: 4),
                                  TextButton(
                                    onPressed: () => Scrollable.ensureVisible(
                                      _setUp.currentContext!,
                                      duration: const Duration(
                                        milliseconds: 400,
                                      ),
                                    ),
                                    child: Text(
                                      'Get the app and set up your PC',
                                      style: Type.bodySStrong.copyWith(
                                        decoration: TextDecoration.underline,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      const Expanded(
                        flex: 6,
                        child: Padding(
                          padding: EdgeInsets.only(top: 28),
                          child: CrewPile(),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          Container(
            key: _setUp,
            width: double.infinity,
            decoration: const BoxDecoration(
              color: Paints.sheet,
              borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
            ),
            padding: const EdgeInsets.fromLTRB(48, 48, 48, 56),
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 1144),
                child: DownloadSection(hub: widget.hub),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _hubLink(BuildContext context) => Padding(
    padding: const EdgeInsets.only(top: 12),
    child: TextButton(
      onPressed: () async {
        if (await _pickHub(context)) widget.onHub();
      },
      child: Text(
        'Use your own hub',
        style: Type.bodyS
            .on(Paints.muted)
            .copyWith(decoration: TextDecoration.underline),
      ),
    ),
  );

  Future<bool> _pickHub(BuildContext context) async {
    final field = TextEditingController(text: await ownHub() ?? '');
    if (!context.mounted) return false;
    final picked = await showDialog<bool>(
      context: context,
      builder: (dialog) => AlertDialog(
        backgroundColor: Paints.sheet,
        title: Text('Your own hub', style: Type.displayM),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'The address of the hub you run yourself. Leave it empty for the normal one.',
              style: Type.bodyM,
            ),
            const SizedBox(height: 16),
            Field(
              controller: field,
              hint: 'https://hub.example.com',
              keyboard: TextInputType.url,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialog, false),
            child: Text('Cancel', style: Type.bodyMStrong),
          ),
          TextButton(
            onPressed: () async {
              if (await attempt(context, () => useHub(field.text)) &&
                  dialog.mounted) {
                Navigator.pop(dialog, true);
              }
            },
            child: Text('Use it', style: Type.bodyMStrong),
          ),
        ],
      ),
    );
    field.dispose();
    return picked ?? false;
  }
}
