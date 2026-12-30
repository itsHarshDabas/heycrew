/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

part of 'gateway_event.dart';

/// Sent every 20 seconds, so that the hub notices a PC that vanished.
abstract class GatewayHeartbeat extends _iv35mfmj.GatewayEvent
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  GatewayHeartbeat._({super.at});

  factory GatewayHeartbeat({DateTime? at}) = _GatewayHeartbeatImpl;

  factory GatewayHeartbeat.fromJson(Map<String, dynamic> jsonSerialization) {
    return GatewayHeartbeat(
      at: jsonSerialization['at'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['at']),
    );
  }

  /// Returns a shallow copy of this [GatewayHeartbeat]
  /// with some or all fields replaced by the given arguments.
  @override
  @_isc.useResult
  GatewayHeartbeat copyWith({DateTime? at});
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'GatewayHeartbeat',
      'at': at.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'GatewayHeartbeat',
      'at': at.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _GatewayHeartbeatImpl extends GatewayHeartbeat {
  _GatewayHeartbeatImpl({DateTime? at}) : super._(at: at);

  /// Returns a shallow copy of this [GatewayHeartbeat]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  GatewayHeartbeat copyWith({DateTime? at}) {
    return GatewayHeartbeat(at: at ?? this.at);
  }
}
