/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

part of 'hub_command.dart';

abstract class PickModel extends _iv35mfmj.HubCommand
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  PickModel._({
    super.at,
    required this.role,
    required this.model,
  });

  factory PickModel({
    DateTime? at,
    required String role,
    required String model,
  }) = _PickModelImpl;

  factory PickModel.fromJson(Map<String, dynamic> jsonSerialization) {
    return PickModel(
      at: jsonSerialization['at'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['at']),
      role: jsonSerialization['role'] as String,
      model: jsonSerialization['model'] as String,
    );
  }

  String role;

  String model;

  /// Returns a shallow copy of this [PickModel]
  /// with some or all fields replaced by the given arguments.
  @override
  @_isc.useResult
  PickModel copyWith({
    DateTime? at,
    String? role,
    String? model,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'PickModel',
      'at': at.toJson(),
      'role': role,
      'model': model,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'PickModel',
      'at': at.toJson(),
      'role': role,
      'model': model,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _PickModelImpl extends PickModel {
  _PickModelImpl({
    DateTime? at,
    required String role,
    required String model,
  }) : super._(
         at: at,
         role: role,
         model: model,
       );

  /// Returns a shallow copy of this [PickModel]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  PickModel copyWith({
    DateTime? at,
    String? role,
    String? model,
  }) {
    return PickModel(
      at: at ?? this.at,
      role: role ?? this.role,
      model: model ?? this.model,
    );
  }
}
