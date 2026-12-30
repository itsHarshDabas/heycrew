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

abstract class PickPermission extends _iv35mfmj.HubCommand
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  PickPermission._({
    super.at,
    required this.role,
    required this.permission,
  });

  factory PickPermission({
    DateTime? at,
    required String role,
    required String permission,
  }) = _PickPermissionImpl;

  factory PickPermission.fromJson(Map<String, dynamic> jsonSerialization) {
    return PickPermission(
      at: jsonSerialization['at'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['at']),
      role: jsonSerialization['role'] as String,
      permission: jsonSerialization['permission'] as String,
    );
  }

  String role;

  String permission;

  /// Returns a shallow copy of this [PickPermission]
  /// with some or all fields replaced by the given arguments.
  @override
  @_isc.useResult
  PickPermission copyWith({
    DateTime? at,
    String? role,
    String? permission,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'PickPermission',
      'at': at.toJson(),
      'role': role,
      'permission': permission,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'PickPermission',
      'at': at.toJson(),
      'role': role,
      'permission': permission,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _PickPermissionImpl extends PickPermission {
  _PickPermissionImpl({
    DateTime? at,
    required String role,
    required String permission,
  }) : super._(
         at: at,
         role: role,
         permission: permission,
       );

  /// Returns a shallow copy of this [PickPermission]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  PickPermission copyWith({
    DateTime? at,
    String? role,
    String? permission,
  }) {
    return PickPermission(
      at: at ?? this.at,
      role: role ?? this.role,
      permission: permission ?? this.permission,
    );
  }
}
