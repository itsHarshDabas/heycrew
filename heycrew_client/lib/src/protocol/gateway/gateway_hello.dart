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

/// First thing after connecting. Questions that aren't in `openAsks` are over.
abstract class GatewayHello extends _iv35mfmj.GatewayEvent
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  GatewayHello._({
    super.at,
    required this.pcName,
    required this.crew,
    required this.phase,
    this.role,
    required this.line,
    required this.openAsks,
  });

  factory GatewayHello({
    DateTime? at,
    required String pcName,
    required List<_i415jxpl.CrewMember> crew,
    required _i7q5axmp.CrewPhase phase,
    String? role,
    required String line,
    required List<String> openAsks,
  }) = _GatewayHelloImpl;

  factory GatewayHello.fromJson(Map<String, dynamic> jsonSerialization) {
    return GatewayHello(
      at: jsonSerialization['at'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['at']),
      pcName: jsonSerialization['pcName'] as String,
      crew: _inc4h5bs.Protocol().deserialize<List<_i415jxpl.CrewMember>>(
        jsonSerialization['crew'],
      ),
      phase: _i7q5axmp.CrewPhase.fromJson(
        (jsonSerialization['phase'] as String),
      ),
      role: jsonSerialization['role'] as String?,
      line: jsonSerialization['line'] as String,
      openAsks: _inc4h5bs.Protocol().deserialize<List<String>>(
        jsonSerialization['openAsks'],
      ),
    );
  }

  String pcName;

  List<_i415jxpl.CrewMember> crew;

  _i7q5axmp.CrewPhase phase;

  String? role;

  String line;

  List<String> openAsks;

  /// Returns a shallow copy of this [GatewayHello]
  /// with some or all fields replaced by the given arguments.
  @override
  @_isc.useResult
  GatewayHello copyWith({
    DateTime? at,
    String? pcName,
    List<_i415jxpl.CrewMember>? crew,
    _i7q5axmp.CrewPhase? phase,
    String? role,
    String? line,
    List<String>? openAsks,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'GatewayHello',
      'at': at.toJson(),
      'pcName': pcName,
      'crew': crew.toJson(valueToJson: (v) => v.toJson()),
      'phase': phase.toJson(),
      if (role != null) 'role': role,
      'line': line,
      'openAsks': openAsks.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'GatewayHello',
      'at': at.toJson(),
      'pcName': pcName,
      'crew': crew.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'phase': phase.toJson(),
      if (role != null) 'role': role,
      'line': line,
      'openAsks': openAsks.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _GatewayHelloImpl extends GatewayHello {
  _GatewayHelloImpl({
    DateTime? at,
    required String pcName,
    required List<_i415jxpl.CrewMember> crew,
    required _i7q5axmp.CrewPhase phase,
    String? role,
    required String line,
    required List<String> openAsks,
  }) : super._(
         at: at,
         pcName: pcName,
         crew: crew,
         phase: phase,
         role: role,
         line: line,
         openAsks: openAsks,
       );

  /// Returns a shallow copy of this [GatewayHello]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  GatewayHello copyWith({
    DateTime? at,
    String? pcName,
    List<_i415jxpl.CrewMember>? crew,
    _i7q5axmp.CrewPhase? phase,
    Object? role = _Undefined,
    String? line,
    List<String>? openAsks,
  }) {
    return GatewayHello(
      at: at ?? this.at,
      pcName: pcName ?? this.pcName,
      crew: crew ?? this.crew.map((e0) => e0.copyWith()).toList(),
      phase: phase ?? this.phase,
      role: role is String? ? role : this.role,
      line: line ?? this.line,
      openAsks: openAsks ?? this.openAsks.map((e0) => e0).toList(),
    );
  }
}
