import 'package:mailer/mailer.dart';
import 'package:mailer/smtp_server.dart';
import 'package:serverpod/serverpod.dart' hide Message;
import 'package:serverpod_auth_idp_server/core.dart';
import 'package:serverpod_auth_idp_server/providers/email.dart';

/// Sign-in emails. On Serverpod Cloud they go through its own service. Anywhere else, set the passwords `smtpHost`,
/// `smtpPort`, `smtpUser`, `smtpPassword` and `smtpFrom`, and any mail provider works.
IdentityProviderBuilder emailSignIn(Serverpod pod, {required String appName}) {
  String? set(String name) {
    final value = pod.getPassword(name)?.trim();
    return value == null || value.isEmpty ? null : value;
  }

  final host = set('smtpHost');
  if (host == null) {
    return ServerpodCloudEmailIdpConfig(appDisplayName: appName);
  }
  final user = set('smtpUser');
  final sender = set('smtpFrom') ?? user;
  if (sender == null) {
    throw ArgumentError(
      'Set smtpFrom, the address the sign-in emails come from.',
    );
  }
  final port = int.parse(set('smtpPort') ?? '587');
  final server = SmtpServer(
    host,
    port: port,
    ssl: port == 465,
    username: user,
    password: set('smtpPassword'),
  );
  final from = Address(sender, appName);

  Future<void> sendCode(String email, String code) => send(
    Message()
      ..from = from
      ..recipients.add(email)
      ..subject = 'Your $appName code: $code'
      ..text =
          'Your $appName code is $code\n\n'
          'If you didn’t ask for it, you can ignore this email.',
    server,
  );

  return EmailIdpConfigFromPasswords(
    sendRegistrationVerificationCode:
        (
          session, {
          required email,
          required accountRequestId,
          required verificationCode,
          required transaction,
        }) => sendCode(email, verificationCode),
    sendPasswordResetVerificationCode:
        (
          session, {
          required email,
          required passwordResetRequestId,
          required verificationCode,
          required transaction,
        }) => sendCode(email, verificationCode),
    sendOtpLoginVerificationCode:
        (
          session, {
          required email,
          required otpLoginRequestId,
          required verificationCode,
          required transaction,
        }) => sendCode(email, verificationCode),
  );
}
