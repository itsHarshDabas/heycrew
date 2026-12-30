import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart';

import '../client.dart';
import '../ui/flutter.dart';
import '../ui/look.dart';
import '../ui/parts.dart';

/// Signing in with a code by email. There is no password, and a new address gets an account by itself.
class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  final _email = TextEditingController();
  final _code = TextEditingController();
  final _codeFocus = FocusNode();
  UuidValue? _request;
  var _busy = false;
  String? _problem;

  @override
  void dispose() {
    _email.dispose();
    _code.dispose();
    _codeFocus.dispose();
    super.dispose();
  }

  Future<void> _do(Future<void> Function() work) async {
    if (_busy) return;
    setState(() {
      _busy = true;
      _problem = null;
    });
    try {
      await work();
    } catch (error) {
      if (mounted) {
        setState(() => _problem = _words(error));
        if (_request != null) {
          // Ready for the next try.
          _code.clear();
          _codeFocus.requestFocus();
        }
      }
    }
    if (mounted) setState(() => _busy = false);
  }

  Future<void> _sendCode() => _do(() async {
    final email = _email.text.trim();
    if (!RegExp(r'^\S+@\S+\.\S+$').hasMatch(email)) {
      throw const FormatException('That isn’t an email address.');
    }
    final request = await client.emailIdp.startOtpLogin(email: email);
    if (!mounted) return;
    _code.clear();
    setState(() => _request = request);
  });

  Future<void> _check() => _do(() async {
    final verified = await client.emailIdp.verifyOtpLoginCode(
      otpLoginRequestId: _request!,
      verificationCode: _code.text.trim(),
    );
    final signedIn = verified.accountExists
        ? await client.emailIdp.finishOtpLogin(otpLoginToken: verified.token)
        : await client.emailIdp.finishOtpRegistration(
            otpLoginToken: verified.token,
          );
    if (mounted) Navigator.of(context).pop(signedIn);
  });

  static String _words(Object error) => switch (error) {
    EmailAccountRequestException(:final reason) => switch (reason) {
      EmailAccountRequestExceptionReason.expired =>
        'That code is too old. Get a new one.',
      EmailAccountRequestExceptionReason.tooManyAttempts =>
        'Too many tries. Wait a while and get a new code.',
      EmailAccountRequestExceptionReason.invalid =>
        'That code isn’t right. Check the email again.',
      _ => 'That didn’t work. Try again.',
    },
    _ => problemWords(error),
  };

  @override
  Widget build(BuildContext context) {
    final sent = _request != null;
    return Sheet(
      title: sent ? 'Check your email' : 'Sign in',
      about: sent
          ? 'We sent a code to ${_email.text.trim()}.'
          : 'You get a code by email. No password, and no account to set up first.',
      children: [
        AutofillGroup(
          child: sent
              ? Field(
                  key: const ValueKey('code'),
                  controller: _code,
                  focus: _codeFocus,
                  hint: 'The code',
                  autofocus: true,
                  keyboard: TextInputType.visiblePassword,
                  autofill: const [AutofillHints.oneTimeCode],
                  onSubmit: _check,
                )
              : Field(
                  key: const ValueKey('email'),
                  controller: _email,
                  hint: 'Your email',
                  autofocus: true,
                  keyboard: TextInputType.emailAddress,
                  autofill: const [AutofillHints.email],
                  onSubmit: _sendCode,
                ),
        ),
        if (_problem != null)
          Padding(
            padding: const EdgeInsets.fromLTRB(4, 12, 4, 0),
            child: Semantics(
              liveRegion: true,
              child: Text(_problem!, style: Type.bodySStrong.on(Paints.bad)),
            ),
          ),
        const SizedBox(height: 16),
        Pill(
          _busy
              ? 'One moment'
              : sent
              ? 'Sign in'
              : 'Send me a code',
          onTap: _busy
              ? null
              : sent
              ? _check
              : _sendCode,
        ),
        if (sent) ...[
          const SizedBox(height: 10),
          Pill(
            'Use another email or get a new code',
            fill: Fill.outline,
            onTap: _busy
                ? null
                : () => setState(() {
                    _request = null;
                    _problem = null;
                  }),
          ),
        ],
      ],
    );
  }
}
