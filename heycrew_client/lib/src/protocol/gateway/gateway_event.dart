/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:heycrew_client/src/protocol/protocol.dart' as _inc4h5bs;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import '../ask_answer.dart' as _iww4js3l;
import '../ask_kind.dart' as _ihmomtfy;
import '../crew_member.dart' as _i415jxpl;
import '../crew_phase.dart' as _i7q5axmp;
import '../entry_kind.dart' as _i59teq0g;
import '../plan_step.dart' as _i02e50sf;
import '../protocol.dart' as _iv35mfmj;
part 'ask_closed.dart';
part 'ask_opened.dart';
part 'crew_changed.dart';
part 'entry_added.dart';
part 'gateway_heartbeat.dart';
part 'gateway_hello.dart';
part 'phase_changed.dart';

/// What the PC tells the hub.
sealed class GatewayEvent
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  GatewayEvent({DateTime? at}) : at = at ?? DateTime.now();

  DateTime at;

  /// Returns a shallow copy of this [GatewayEvent]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  GatewayEvent copyWith({DateTime? at});
}

class _Undefined {}
