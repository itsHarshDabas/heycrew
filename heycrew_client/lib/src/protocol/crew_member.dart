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
import 'model_choice.dart' as _i73x2wfb;

/// One agent on the PC. `role` is its section in HeyAgent's config, like "reviewer".
abstract class CrewMember
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  CrewMember._({
    required this.role,
    required this.label,
    required this.brain,
    String? model,
    String? modelName,
    required this.models,
    required this.permission,
    required this.permissions,
    bool? available,
    String? detail,
  }) : model = model ?? '',
       modelName = modelName ?? '',
       available = available ?? true,
       detail = detail ?? '';

  factory CrewMember({
    required String role,
    required String label,
    required String brain,
    String? model,
    String? modelName,
    required List<_i73x2wfb.ModelChoice> models,
    required String permission,
    required List<String> permissions,
    bool? available,
    String? detail,
  }) = _CrewMemberImpl;

  factory CrewMember.fromJson(Map<String, dynamic> jsonSerialization) {
    return CrewMember(
      role: jsonSerialization['role'] as String,
      label: jsonSerialization['label'] as String,
      brain: jsonSerialization['brain'] as String,
      model: jsonSerialization['model'] as String?,
      modelName: jsonSerialization['modelName'] as String?,
      models: _inc4h5bs.Protocol().deserialize<List<_i73x2wfb.ModelChoice>>(
        jsonSerialization['models'],
      ),
      permission: jsonSerialization['permission'] as String,
      permissions: _inc4h5bs.Protocol().deserialize<List<String>>(
        jsonSerialization['permissions'],
      ),
      available: jsonSerialization['available'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['available']),
      detail: jsonSerialization['detail'] as String?,
    );
  }

  String role;

  String label;

  /// The program behind it, like "Claude".
  String brain;

  String model;

  String modelName;

  List<_i73x2wfb.ModelChoice> models;

  /// "ask" or "read-only": what it may do once you approved a plan.
  String permission;

  /// The ones its program can really keep to.
  List<String> permissions;

  bool available;

  String detail;

  /// Returns a shallow copy of this [CrewMember]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  CrewMember copyWith({
    String? role,
    String? label,
    String? brain,
    String? model,
    String? modelName,
    List<_i73x2wfb.ModelChoice>? models,
    String? permission,
    List<String>? permissions,
    bool? available,
    String? detail,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CrewMember',
      'role': role,
      'label': label,
      'brain': brain,
      'model': model,
      'modelName': modelName,
      'models': models.toJson(valueToJson: (v) => v.toJson()),
      'permission': permission,
      'permissions': permissions.toJson(),
      'available': available,
      'detail': detail,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CrewMember',
      'role': role,
      'label': label,
      'brain': brain,
      'model': model,
      'modelName': modelName,
      'models': models.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'permission': permission,
      'permissions': permissions.toJson(),
      'available': available,
      'detail': detail,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _CrewMemberImpl extends CrewMember {
  _CrewMemberImpl({
    required String role,
    required String label,
    required String brain,
    String? model,
    String? modelName,
    required List<_i73x2wfb.ModelChoice> models,
    required String permission,
    required List<String> permissions,
    bool? available,
    String? detail,
  }) : super._(
         role: role,
         label: label,
         brain: brain,
         model: model,
         modelName: modelName,
         models: models,
         permission: permission,
         permissions: permissions,
         available: available,
         detail: detail,
       );

  /// Returns a shallow copy of this [CrewMember]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  CrewMember copyWith({
    String? role,
    String? label,
    String? brain,
    String? model,
    String? modelName,
    List<_i73x2wfb.ModelChoice>? models,
    String? permission,
    List<String>? permissions,
    bool? available,
    String? detail,
  }) {
    return CrewMember(
      role: role ?? this.role,
      label: label ?? this.label,
      brain: brain ?? this.brain,
      model: model ?? this.model,
      modelName: modelName ?? this.modelName,
      models: models ?? this.models.map((e0) => e0.copyWith()).toList(),
      permission: permission ?? this.permission,
      permissions: permissions ?? this.permissions.map((e0) => e0).toList(),
      available: available ?? this.available,
      detail: detail ?? this.detail,
    );
  }
}
