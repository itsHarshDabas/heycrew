import 'package:heycrew_client/heycrew_client.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';

import 'client.dart';
import 'crew/actions.dart';
import 'crew/feed.dart';
import 'screens/connect_screen.dart';
import 'screens/home_screen.dart';
import 'screens/pcs_sheet.dart';
import 'screens/sign_in_screen.dart';
import 'screens/welcome_screen.dart';
import 'ui/flutter.dart';
import 'ui/look.dart';
import 'ui/parts.dart';

/// Decides what you see first: the welcome, connecting a PC, or your crew.
class Front extends StatefulWidget {
  const Front({super.key});

  @override
  State<Front> createState() => _FrontState();
}

class _FrontState extends State<Front> with WidgetsBindingObserver {
  List<Pc>? _pcs;
  CrewFeed? _feed;

  /// You have an account. Guests only have the demo crew.
  var _account = false;
  Object? _problem;

  bool get _signedIn => client.auth.authInfoListenable.value != null;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    if (_signedIn) _load();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _feed?.dispose();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) _feed?.hurry();
  }

  Future<void> _load() async {
    setState(() => _problem = null);
    try {
      final account = await client.emailIdp.hasAccount();
      final pcs = await client.crew.pcs();
      if (!mounted) return;
      _account = account;
      // A guest whose demo was cleaned up starts over.
      if (pcs.isEmpty && !account) return await _leave();
      _pcs = pcs;
      _show(pcs.where((pc) => !pc.demo).firstOrNull ?? pcs.firstOrNull);
    } catch (error) {
      if (!mounted) return;
      // The hub may have ended the sign-in, for example after it was set up again.
      if (!_signedIn) return _leave();
      setState(() => _problem = error);
    }
  }

  void _show(Pc? pc) {
    final old = _feed;
    setState(
      () => _feed = pc == null
          ? null
          : CrewFeed(pc, watch: () => client.crew.watch(pc.id!)),
    );
    WidgetsBinding.instance.addPostFrameCallback((_) => old?.dispose());
  }

  void _home() => Navigator.of(context).popUntil((route) => route.isFirst);

  /// Signs out and goes back to the welcome.
  Future<void> _leave() async {
    try {
      await client.auth.signOutDevice();
    } catch (_) {
      // The hub can't be reached. This device forgets the sign-in anyway.
      await client.auth.updateSignedInUser(null);
    }
    if (!mounted) return;
    _account = false;
    _pcs = null;
    _problem = null;
    _show(null);
  }

  Future<void> _tryDemo() => attempt(context, () async {
    if (!_signedIn) {
      await client.auth.updateSignedInUser(await client.anonymousIdp.login());
    }
    final demo = await client.crew.demo();
    if (!mounted) return;
    _home();
    _pcs = [
      for (final pc in _pcs ?? <Pc>[])
        if (!pc.demo) pc,
      demo,
    ];
    _show(demo);
  });

  Future<void> _signIn() async {
    final result = await Navigator.of(context).push<AuthSuccess>(
      MaterialPageRoute(builder: (_) => const SignInScreen()),
    );
    if (result == null || !mounted) return;
    // A guest becomes somebody with an account. The demo stays behind.
    await client.auth.updateSignedInUser(result);
    if (!mounted) return;
    _pcs = null;
    _show(null);
    await _load();
  }

  void _paired(Pc pc) {
    _home();
    _pcs = [pc, ...?_pcs];
    _show(pc);
  }

  void _connectPc() => Navigator.of(context).push(
    MaterialPageRoute<void>(
      builder: (_) => ConnectScreen(onPaired: _paired),
    ),
  );

  Future<void> _forget(Pc pc) async {
    if (!await attempt(context, () => client.crew.forget(pc.id!)) || !mounted) {
      return;
    }
    _pcs = [
      for (final other in _pcs!)
        if (other.id != pc.id) other,
    ];
    if (_feed?.pc.id == pc.id) _show(_pcs!.firstOrNull);
  }

  void _openPcs() {
    final feed = _feed!;
    showPcs(
      context,
      pcs: [
        for (final pc in _pcs!) pc.id == feed.pc.id ? feed.pc : pc,
      ],
      current: feed.pc,
      account: _account,
      onPick: _show,
      onConnect: _account ? _connectPc : _signIn,
      onForget: _forget,
      onSignOut: _leave,
    );
  }

  @override
  Widget build(BuildContext context) {
    if (!_signedIn) {
      return WelcomeScreen(
        onSignIn: _signIn,
        onDemo: _tryDemo,
        onHub: () => setState(() {}),
      );
    }
    final feed = _feed;
    if (feed != null) {
      return HomeScreen(
        feed: feed,
        actions: CrewActions(client.crew, feed.pc.id!),
        onPcs: _openPcs,
        onSignIn: _account ? null : _signIn,
        onLeave: _account ? null : _leave,
      );
    }
    if (_pcs != null) {
      return ConnectScreen(
        onPaired: _paired,
        onDemo: _tryDemo,
        onSignOut: _leave,
      );
    }
    return Scaffold(
      body: Center(
        child: _problem == null
            ? const CircularProgressIndicator(color: Paints.ink)
            : Padding(
                padding: const EdgeInsets.all(32),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      problemWords(_problem!),
                      style: Type.bodyL,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 20),
                    Pill('Try again', onTap: _load),
                    const SizedBox(height: 8),
                    Pill('Sign out', fill: Fill.outline, onTap: _leave),
                  ],
                ),
              ),
      ),
    );
  }
}
