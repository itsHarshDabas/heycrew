import 'dart:async';

import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../hub/hub.dart';
import '../hub/secrets.dart';

/// Where a PC connects. It isn't signed in as you: it proves who it is with a secret it made up itself.
class GatewayEndpoint extends Endpoint {
  static const _codeLasts = Duration(minutes: 10);

  /// A gateway sends something every 20 seconds. After this long without, the PC is gone.
  static const silence = Duration(seconds: 60);

  /// The connection that counts, for each PC. A newer one takes over.
  static final _connected = <UuidValue, StreamController<HubCommand>>{};

  /// Hangs up on a PC that was removed.
  static void cutOff(UuidValue pcId) {
    final commands = _connected[pcId];
    if (commands == null || commands.isClosed) return;
    commands.addError(NotPaired(message: 'This PC was removed.'));
    unawaited(commands.close());
  }

  /// The code to show on the PC. Typing it on the phone links this secret to an account.
  Future<String> requestCode(
    Session session,
    String secret,
    String pcName,
  ) async {
    if (secret.length < 32) {
      throw NotPaired(message: 'The secret is too short.');
    }
    final hash = hashOf(secret);
    if (await _pcOf(session, hash) != null) {
      throw HubProblem(message: 'This PC is already connected.');
    }
    await Pairing.db.deleteWhere(
      session,
      where: (t) => t.secretHash.equals(hash) | (t.expiresAt < DateTime.now()),
    );
    final pairing = await Pairing.db.insertRow(
      session,
      Pairing(
        code: newCode(),
        secretHash: hash,
        pcName: pcName.length > 60 ? pcName.substring(0, 60) : pcName,
        expiresAt: DateTime.now().add(_codeLasts),
      ),
    );
    return pairing.code;
  }

  Future<bool> isPaired(Session session, String secret) async =>
      await _pcOf(session, hashOf(secret)) != null;

  /// The line between a PC and the hub: the PC's news goes in, the phone's commands come out.
  Stream<HubCommand> connect(
    Session session,
    String secret,
    Stream<GatewayEvent> events,
  ) async* {
    final pc = await _pcOf(session, hashOf(secret));
    if (pc == null) throw NotPaired(message: 'This PC isn’t connected yet.');
    final pcId = pc.id!;
    final commands = StreamController<HubCommand>();
    final before = _connected[pcId];
    _connected[pcId] = commands;
    unawaited(before?.close());

    void hangUp([Object? error]) {
      if (commands.isClosed) return;
      if (error != null) commands.addError(error);
      unawaited(commands.close());
    }

    session.messages.addListener(Hub.gateway(pcId), (command) {
      if (!commands.isClosed) commands.add(command as HubCommand);
    });
    var watchdog = Timer(silence, hangUp);
    // One at a time and in order, so the log reads the way it happened.
    unawaited(() async {
      try {
        await for (final event in events) {
          if (commands.isClosed) return;
          watchdog.cancel();
          watchdog = Timer(silence, hangUp);
          await Hub.receive(session, pcId, event);
        }
        hangUp();
      } catch (e, stackTrace) {
        if (e is! NotPaired) {
          session.log(
            'The line to a PC broke',
            level: LogLevel.warning,
            exception: e,
            stackTrace: stackTrace,
          );
        }
        hangUp(e is NotPaired ? e : null);
      }
    }());

    try {
      yield* commands.stream;
    } finally {
      watchdog.cancel();
      if (!commands.isClosed) unawaited(commands.close());
      if (identical(_connected[pcId], commands)) {
        _connected.remove(pcId);
        await Serverpod.instance.withSession(
          (session) => Hub.offline(session, pcId),
        );
      }
    }
  }

  Future<Pc?> _pcOf(Session session, String hash) =>
      Pc.db.findFirstRow(session, where: (t) => t.secretHash.equals(hash));
}
