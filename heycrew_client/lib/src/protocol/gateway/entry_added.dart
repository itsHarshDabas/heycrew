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

abstract class EntryAdded extends _iv35mfmj.GatewayEvent
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  EntryAdded._({
    super.at,
    required this.kind,
    required this.role,
    this.toRole,
    required this.text,
  });

  factory EntryAdded({
    DateTime? at,
    required _i59teq0g.EntryKind kind,
    required String role,
    String? toRole,
    required String text,
  }) = _EntryAddedImpl;

  factory EntryAdded.fromJson(Map<String, dynamic> jsonSerialization) {
    return EntryAdded(
      at: jsonSerialization['at'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['at']),
      kind: _i59teq0g.EntryKind.fromJson((jsonSerialization['kind'] as String)),
      role: jsonSerialization['role'] as String,
      toRole: jsonSerialization['toRole'] as String?,
      text: jsonSerialization['text'] as String,
    );
  }

  _i59teq0g.EntryKind kind;

  String role;

  String? toRole;

  String text;

  /// Returns a shallow copy of this [EntryAdded]
  /// with some or all fields replaced by the given arguments.
  @override
  @_isc.useResult
  EntryAdded copyWith({
    DateTime? at,
    _i59teq0g.EntryKind? kind,
    String? role,
    String? toRole,
    String? text,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'EntryAdded',
      'at': at.toJson(),
      'kind': kind.toJson(),
      'role': role,
      if (toRole != null) 'toRole': toRole,
      'text': text,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'EntryAdded',
      'at': at.toJson(),
      'kind': kind.toJson(),
      'role': role,
      if (toRole != null) 'toRole': toRole,
      'text': text,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _EntryAddedImpl extends EntryAdded {
  _EntryAddedImpl({
    DateTime? at,
    required _i59teq0g.EntryKind kind,
    required String role,
    String? toRole,
    required String text,
  }) : super._(
         at: at,
         kind: kind,
         role: role,
         toRole: toRole,
         text: text,
       );

  /// Returns a shallow copy of this [EntryAdded]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  EntryAdded copyWith({
    DateTime? at,
    _i59teq0g.EntryKind? kind,
    String? role,
    Object? toRole = _Undefined,
    String? text,
  }) {
    return EntryAdded(
      at: at ?? this.at,
      kind: kind ?? this.kind,
      role: role ?? this.role,
      toRole: toRole is String? ? toRole : this.toRole,
      text: text ?? this.text,
    );
  }
}
