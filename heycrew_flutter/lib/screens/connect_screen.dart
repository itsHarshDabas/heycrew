import 'dart:async';

import 'package:flutter/services.dart';
import 'package:heycrew_client/heycrew_client.dart';

import '../client.dart';
import '../crew/roles.dart';
import '../ui/crew_views.dart';
import '../ui/flutter.dart';
import '../ui/look.dart';
import '../ui/parts.dart';

/// The PC shows a code, you type it here.
class ConnectScreen extends StatefulWidget {
  const ConnectScreen({
    required this.onPaired,
    this.onDemo,
    this.onSignOut,
    this.pair,
    super.key,
  });

  final void Function(Pc) onPaired;
  final Future<void> Function()? onDemo;
  final VoidCallback? onSignOut;

  /// Instead of asking the hub. For tests.
  final Future<Pc> Function(String code)? pair;

  static const codeLength = 6;

  @override
  State<ConnectScreen> createState() => _ConnectScreenState();
}

class _ConnectScreenState extends State<ConnectScreen> {
  final _code = TextEditingController();
  final _focus = FocusNode();
  late final Timer _wait;
  var _busy = false;

  @override
  void initState() {
    super.initState();
    _code.addListener(() => setState(() {}));
    _focus.addListener(() => setState(() {}));
    // Not at once: in a browser the keyboard gets lost while the screen before is still sliding away.
    _wait = Timer(const Duration(milliseconds: 500), _focus.requestFocus);
  }

  @override
  void dispose() {
    _wait.cancel();
    _code.dispose();
    _focus.dispose();
    super.dispose();
  }

  bool get _full => _code.text.length == ConnectScreen.codeLength;

  Future<void> _connect() async {
    if (!_full || _busy) return;
    setState(() => _busy = true);
    await attempt(context, () async {
      final pc = await (widget.pair ?? client.crew.pair)(_code.text);
      if (mounted) widget.onPaired(pc);
    });
    if (mounted) setState(() => _busy = false);
  }

  @override
  Widget build(BuildContext context) {
    final typing = MediaQuery.viewInsetsOf(context).bottom > 0;
    final canGoBack = Navigator.of(context).canPop();
    return AnnotatedRegion(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: Paints.night,
        body: SafeArea(
          bottom: false,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(24, 14, 16, 0),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (canGoBack)
                      Padding(
                        padding: const EdgeInsets.only(right: 12),
                        child: RoundButton(
                          'back',
                          label: 'Back',
                          back: Paints.nightRaised,
                          color: Colors.white,
                          onTap: () => Navigator.pop(context),
                        ),
                      ),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Semantics(
                            header: true,
                            child: Text(
                              'Wake up your crew',
                              style: Type.displayL.on(Colors.white),
                            ),
                          ),
                          Text(
                            'Connect the PC they’ll work on.',
                            style: Type.bodyS.on(Paints.nightText),
                          ),
                        ],
                      ),
                    ),
                    if (widget.onSignOut != null)
                      TextButton(
                        onPressed: widget.onSignOut,
                        child: Text(
                          'Sign out',
                          style: Type.bodySStrong.on(Paints.nightText),
                        ),
                      ),
                  ],
                ),
              ),
              if (!typing)
                SizedBox(
                  height: (MediaQuery.sizeOf(context).height * 0.27).clamp(
                    0.0,
                    250.0,
                  ),
                  child: Padding(
                    padding: const EdgeInsets.only(top: 40),
                    child: CrewGroup(crew: _sleepers, mood: Mood.asleep),
                  ),
                )
              else
                const SizedBox(height: 16),
              Expanded(
                child: Container(
                  decoration: const BoxDecoration(
                    color: Paints.sheet,
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(28),
                    ),
                  ),
                  child: Center(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 560),
                      child: _sheet(),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  static final _sleepers = [
    for (final role in const ['lead', 'reviewer', 'designer'])
      CrewMember(
        role: role,
        label: role,
        brain: '',
        models: [],
        permission: 'ask',
        permissions: [],
      ),
  ];

  Widget _sheet() => SafeArea(
    top: false,
    child: Column(
      children: [
        Expanded(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(24, 28, 24, 12),
            children: [
              _step(
                '1',
                'Start the HeyCrew Gateway on the PC that runs HeyAgent.',
              ),
              const SizedBox(height: 20),
              _step('2', 'Type the code it shows.'),
              const SizedBox(height: 20),
              _boxes(),
              const SizedBox(height: 20),
              Text(
                'Your PC connects out to the hub, so nothing at home is opened up. '
                'Messages and commands pass through the hub.',
                style: Type.bodyS.on(Paints.muted),
              ),
              if (widget.onDemo != null) ...[
                const SizedBox(height: 16),
                Align(
                  alignment: Alignment.centerLeft,
                  child: TextButton(
                    onPressed: widget.onDemo,
                    style: TextButton.styleFrom(padding: EdgeInsets.zero),
                    child: Text(
                      'No PC near you? Try the demo crew',
                      style: Type.bodySStrong.copyWith(
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(24, 8, 24, 20),
          child: SizedBox(
            width: double.infinity,
            child: Pill(
              _busy ? 'Connecting' : 'Connect',
              onTap: _full && !_busy ? _connect : null,
            ),
          ),
        ),
      ],
    ),
  );

  Widget _step(String number, String text) => Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      SizedBox(width: 32, child: Text(number, style: Type.displayS)),
      Expanded(child: Text(text, style: Type.bodyL)),
    ],
  );

  /// Six boxes to look at, with one real text field on top that shows nothing itself.
  Widget _boxes() => SizedBox(
    height: 68,
    child: Stack(
      children: [
        ExcludeSemantics(
          child: Row(
            children: [
              for (var i = 0; i < ConnectScreen.codeLength; i++) ...[
                if (i > 0) const SizedBox(width: 8),
                Expanded(child: _box(i)),
              ],
            ],
          ),
        ),
        Positioned.fill(
          child: TextField(
            controller: _code,
            focusNode: _focus,
            showCursor: false,
            style: const TextStyle(color: Colors.transparent, fontSize: 44),
            selectionControls: emptyTextSelectionControls,
            decoration: InputDecoration(
              border: InputBorder.none,
              label: Semantics(
                label: 'The code on your PC',
                child: const SizedBox(),
              ),
            ),
            keyboardType: TextInputType.visiblePassword,
            textCapitalization: TextCapitalization.characters,
            autocorrect: false,
            enableSuggestions: false,
            inputFormatters: [_CodeFormatter()],
            onSubmitted: (_) => _connect(),
          ),
        ),
      ],
    ),
  );

  Widget _box(int i) {
    final here = _focus.hasFocus && i == _code.text.length;
    return Container(
      height: 68,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: here ? Paints.sheet : Paints.quiet,
        borderRadius: BorderRadius.circular(20),
        border: here ? Border.all(color: Paints.ink, width: 2) : null,
      ),
      child: Text(
        i < _code.text.length ? _code.text[i] : '',
        style: Type.displayL,
      ),
    );
  }
}

/// Takes a pasted code too, with spaces or a dash in it.
class _CodeFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue old,
    TextEditingValue now,
  ) {
    var text = now.text.toUpperCase().replaceAll(RegExp('[^A-Z0-9]'), '');
    if (text.length > ConnectScreen.codeLength) {
      text = text.substring(0, ConnectScreen.codeLength);
    }
    return TextEditingValue(
      text: text,
      selection: TextSelection.collapsed(offset: text.length),
    );
  }
}
