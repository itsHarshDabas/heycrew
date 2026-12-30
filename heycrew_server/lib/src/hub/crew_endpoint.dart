import 'dart:async';

import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';

import '../demo/demo_crew.dart';
import '../gateway/gateway_endpoint.dart';
import '../generated/protocol.dart';
import 'hub.dart';
import 'secrets.dart';

/// Everything the phone can do.
class CrewEndpoint extends Endpoint {
  static final _pairingTries = Tries(10, const Duration(minutes: 10));

  @override
  bool get requireLogin => true;

  /// Your PCs, the newest first.
  Future<List<Pc>> pcs(Session session) => Pc.db.find(
    session,
    where: (t) => t.ownerId.equals(_me(session)),
    orderBy: (t) => t.createdAt.desc(),
  );

  /// Connects the PC that shows this code to your account.
  Future<Pc> pair(Session session, String code) async {
    final me = _me(session);
    if (await _isGuest(session, me)) {
      throw HubProblem(message: 'Sign in with your email to connect a PC.');
    }
    if (!_pairingTries.take('$me')) {
      throw HubProblem(message: 'Too many tries. Wait ten minutes.');
    }
    // Taking the code away is what claims it, so it works for one person only.
    final claimed = await Pairing.db.deleteWhere(
      session,
      where: (t) =>
          t.code.equals(code.trim().toUpperCase()) &
          (t.expiresAt > DateTime.now()),
    );
    if (claimed.isEmpty) {
      throw HubProblem(
        message: 'That code doesn’t work. Check the one on your PC.',
      );
    }
    return Pc.db.insertRow(
      session,
      Pc(
        ownerId: me,
        secretHash: claimed.first.secretHash,
        name: claimed.first.pcName,
        phase: CrewPhase.ready,
        crew: [],
      ),
    );
  }

  /// Forgets a PC with its whole log. Its gateway is cut off.
  Future<void> forget(Session session, UuidValue pcId) async {
    final pc = await _mine(session, pcId);
    await Hub.command(session, pcId, StopCrew());
    await Pc.db.deleteRow(session, pc);
    GatewayEndpoint.cutOff(pcId);
  }

  /// The demo crew. It needs no PC, and every visitor gets their own.
  Future<Pc> demo(Session session) async {
    final me = _me(session);
    final known = await Pc.db.findFirstRow(
      session,
      where: (t) => t.ownerId.equals(me) & t.demo.equals(true),
    );
    return known ??
        await Pc.db.insertRow(
          session,
          Pc(
            ownerId: me,
            name: 'DEMO-PC',
            demo: true,
            online: true,
            phase: CrewPhase.ready,
            crew: DemoCrew.members,
          ),
        );
  }

  /// First everything about this PC, then every change as it happens.
  Stream<CrewUpdate> watch(Session session, UuidValue pcId) async* {
    final pc = await _mine(session, pcId);
    if (pc.demo) await DemoCrew.wakeUp(session, pc);
    // Listen before reading, so that nothing gets lost in between.
    final updates = StreamController<CrewUpdate>();
    session.messages.addListener(
      Hub.phones(pcId),
      (update) => updates.add(update as CrewUpdate),
    );
    try {
      yield await Hub.snapshot(session, pcId);
      yield* updates.stream;
    } finally {
      await updates.close();
    }
  }

  Future<void> say(Session session, UuidValue pcId, String text) async =>
      Hub.say(session, await _awake(session, pcId), text);

  Future<void> answer(
    Session session,
    UuidValue pcId,
    UuidValue askId,
    AskAnswer answer, {
    String? text,
  }) async => Hub.answer(
    session,
    await _awake(session, pcId),
    askId,
    answer,
    text ?? '',
  );

  Future<void> stop(Session session, UuidValue pcId) async {
    await _awake(session, pcId);
    await Hub.command(session, pcId, StopCrew());
  }

  Future<void> pickModel(
    Session session,
    UuidValue pcId,
    String role,
    String model,
  ) async {
    final member = _member(await _awake(session, pcId), role);
    if (!member.models.any((m) => m.id == model)) {
      throw HubProblem(message: '${member.label} doesn’t have that model.');
    }
    await Hub.command(session, pcId, PickModel(role: role, model: model));
  }

  /// "Approve all" isn't possible from the phone, on purpose. The gateway refuses it too.
  Future<void> pickPermission(
    Session session,
    UuidValue pcId,
    String role,
    String permission,
  ) async {
    final member = _member(await _awake(session, pcId), role);
    if (!const {'ask', 'read-only'}.contains(permission) ||
        !member.permissions.contains(permission)) {
      throw HubProblem(message: '${member.label} can’t do that.');
    }
    await Hub.command(
      session,
      pcId,
      PickPermission(role: role, permission: permission),
    );
  }

  // --------------------------------------------------------------------- checks

  UuidValue _me(Session session) => session.authenticated!.authUserId;

  Future<bool> _isGuest(Session session, UuidValue user) async =>
      await AnonymousAccount.db.findFirstRow(
        session,
        where: (t) => t.authUserId.equals(user),
      ) !=
      null;

  Future<Pc> _mine(Session session, UuidValue pcId) async {
    final pc = await Pc.db.findById(session, pcId);
    if (pc == null || pc.ownerId != _me(session)) {
      throw HubProblem(message: 'This PC isn’t connected to your account.');
    }
    return pc;
  }

  Future<Pc> _awake(Session session, UuidValue pcId) async {
    final pc = await _mine(session, pcId);
    if (!pc.online) throw HubProblem(message: '${pc.name} is offline.');
    if (pc.demo) await DemoCrew.wakeUp(session, pc);
    return pc;
  }

  CrewMember _member(Pc pc, String role) => pc.crew.firstWhere(
    (m) => m.role == role,
    orElse: () => throw HubProblem(message: 'Nobody in the crew does that.'),
  );
}
