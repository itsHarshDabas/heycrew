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

abstract class SayToLead extends _iv35mfmj.HubCommand
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  SayToLead._({
    super.at,
    required this.text,
  });

  factory SayToLead({
    DateTime? at,
    required String text,
  }) = _SayToLeadImpl;

  factory SayToLead.fromJson(Map<String, dynamic> jsonSerialization) {
    return SayToLead(
      at: jsonSerialization['at'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['at']),
      text: jsonSerialization['text'] as String,
    );
  }

  String text;

  /// Returns a shallow copy of this [SayToLead]
  /// with some or all fields replaced by the given arguments.
  @override
  @_isc.useResult
  SayToLead copyWith({
    DateTime? at,
    String? text,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'SayToLead',
      'at': at.toJson(),
      'text': text,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'SayToLead',
      'at': at.toJson(),
      'text': text,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _SayToLeadImpl extends SayToLead {
  _SayToLeadImpl({
    DateTime? at,
    required String text,
  }) : super._(
         at: at,
         text: text,
       );

  /// Returns a shallow copy of this [SayToLead]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  SayToLead copyWith({
    DateTime? at,
    String? text,
  }) {
    return SayToLead(
      at: at ?? this.at,
      text: text ?? this.text,
    );
  }
}
