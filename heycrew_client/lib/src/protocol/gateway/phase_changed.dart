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

abstract class PhaseChanged extends _iv35mfmj.GatewayEvent
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  PhaseChanged._({
    super.at,
    required this.phase,
    this.role,
    required this.line,
  });

  factory PhaseChanged({
    DateTime? at,
    required _i7q5axmp.CrewPhase phase,
    String? role,
    required String line,
  }) = _PhaseChangedImpl;

  factory PhaseChanged.fromJson(Map<String, dynamic> jsonSerialization) {
    return PhaseChanged(
      at: jsonSerialization['at'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['at']),
      phase: _i7q5axmp.CrewPhase.fromJson(
        (jsonSerialization['phase'] as String),
      ),
      role: jsonSerialization['role'] as String?,
      line: jsonSerialization['line'] as String,
    );
  }

  _i7q5axmp.CrewPhase phase;

  String? role;

  String line;

  /// Returns a shallow copy of this [PhaseChanged]
  /// with some or all fields replaced by the given arguments.
  @override
  @_isc.useResult
  PhaseChanged copyWith({
    DateTime? at,
    _i7q5axmp.CrewPhase? phase,
    String? role,
    String? line,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'PhaseChanged',
      'at': at.toJson(),
      'phase': phase.toJson(),
      if (role != null) 'role': role,
      'line': line,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'PhaseChanged',
      'at': at.toJson(),
      'phase': phase.toJson(),
      if (role != null) 'role': role,
      'line': line,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _PhaseChangedImpl extends PhaseChanged {
  _PhaseChangedImpl({
    DateTime? at,
    required _i7q5axmp.CrewPhase phase,
    String? role,
    required String line,
  }) : super._(
         at: at,
         phase: phase,
         role: role,
         line: line,
       );

  /// Returns a shallow copy of this [PhaseChanged]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  PhaseChanged copyWith({
    DateTime? at,
    _i7q5axmp.CrewPhase? phase,
    Object? role = _Undefined,
    String? line,
  }) {
    return PhaseChanged(
      at: at ?? this.at,
      phase: phase ?? this.phase,
      role: role is String? ? role : this.role,
      line: line ?? this.line,
    );
  }
}
