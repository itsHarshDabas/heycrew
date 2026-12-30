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
import 'package:serverpod_client/serverpod_client.dart' as _isc;

abstract class ModelChoice
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ModelChoice._({
    required this.id,
    required this.name,
    String? about,
  }) : about = about ?? '';

  factory ModelChoice({
    required String id,
    required String name,
    String? about,
  }) = _ModelChoiceImpl;

  factory ModelChoice.fromJson(Map<String, dynamic> jsonSerialization) {
    return ModelChoice(
      id: jsonSerialization['id'] as String,
      name: jsonSerialization['name'] as String,
      about: jsonSerialization['about'] as String?,
    );
  }

  String id;

  String name;

  String about;

  /// Returns a shallow copy of this [ModelChoice]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ModelChoice copyWith({
    String? id,
    String? name,
    String? about,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ModelChoice',
      'id': id,
      'name': name,
      'about': about,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ModelChoice',
      'id': id,
      'name': name,
      'about': about,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _ModelChoiceImpl extends ModelChoice {
  _ModelChoiceImpl({
    required String id,
    required String name,
    String? about,
  }) : super._(
         id: id,
         name: name,
         about: about,
       );

  /// Returns a shallow copy of this [ModelChoice]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ModelChoice copyWith({
    String? id,
    String? name,
    String? about,
  }) {
    return ModelChoice(
      id: id ?? this.id,
      name: name ?? this.name,
      about: about ?? this.about,
    );
  }
}
