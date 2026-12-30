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

abstract class CrewChanged extends _iv35mfmj.GatewayEvent
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  CrewChanged._({
    super.at,
    required this.crew,
  });

  factory CrewChanged({
    DateTime? at,
    required List<_i415jxpl.CrewMember> crew,
  }) = _CrewChangedImpl;

  factory CrewChanged.fromJson(Map<String, dynamic> jsonSerialization) {
    return CrewChanged(
      at: jsonSerialization['at'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['at']),
      crew: _inc4h5bs.Protocol().deserialize<List<_i415jxpl.CrewMember>>(
        jsonSerialization['crew'],
      ),
    );
  }

  List<_i415jxpl.CrewMember> crew;

  /// Returns a shallow copy of this [CrewChanged]
  /// with some or all fields replaced by the given arguments.
  @override
  @_isc.useResult
  CrewChanged copyWith({
    DateTime? at,
    List<_i415jxpl.CrewMember>? crew,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CrewChanged',
      'at': at.toJson(),
      'crew': crew.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CrewChanged',
      'at': at.toJson(),
      'crew': crew.toJson(valueToJson: (v) => v.toJsonForProtocol()),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _CrewChangedImpl extends CrewChanged {
  _CrewChangedImpl({
    DateTime? at,
    required List<_i415jxpl.CrewMember> crew,
  }) : super._(
         at: at,
         crew: crew,
       );

  /// Returns a shallow copy of this [CrewChanged]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  CrewChanged copyWith({
    DateTime? at,
    List<_i415jxpl.CrewMember>? crew,
  }) {
    return CrewChanged(
      at: at ?? this.at,
      crew: crew ?? this.crew.map((e0) => e0.copyWith()).toList(),
    );
  }
}
