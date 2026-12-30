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
import 'entry_kind.dart' as _iv7v344g;

/// One line of the chat. Lines are only added, so together with `Ask` they are the log.
abstract class Entry
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Entry._({
    this.id,
    required this.pcId,
    this.taskId,
    DateTime? at,
    required this.kind,
    String? role,
    this.toRole,
    required this.text,
  }) : at = at ?? DateTime.now(),
       role = role ?? '';

  factory Entry({
    _isc.UuidValue? id,
    required _isc.UuidValue pcId,
    _isc.UuidValue? taskId,
    DateTime? at,
    required _iv7v344g.EntryKind kind,
    String? role,
    String? toRole,
    required String text,
  }) = _EntryImpl;

  factory Entry.fromJson(Map<String, dynamic> jsonSerialization) {
    return Entry(
      id: jsonSerialization['id'] == null
          ? null
          : _isc.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      pcId: _isc.UuidValueJsonExtension.fromJson(jsonSerialization['pcId']),
      taskId: jsonSerialization['taskId'] == null
          ? null
          : _isc.UuidValueJsonExtension.fromJson(jsonSerialization['taskId']),
      at: jsonSerialization['at'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['at']),
      kind: _iv7v344g.EntryKind.fromJson((jsonSerialization['kind'] as String)),
      role: jsonSerialization['role'] as String?,
      toRole: jsonSerialization['toRole'] as String?,
      text: jsonSerialization['text'] as String,
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  _isc.UuidValue? id;

  _isc.UuidValue pcId;

  _isc.UuidValue? taskId;

  DateTime at;

  _iv7v344g.EntryKind kind;

  /// Who, like "lead". Empty for you.
  String role;

  /// To whom, for a message between crew members.
  String? toRole;

  String text;

  /// Returns a shallow copy of this [Entry]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Entry copyWith({
    _isc.UuidValue? id = const _isc.$UndefinedUuidValue(),
    _isc.UuidValue? pcId,
    _isc.UuidValue? taskId = const _isc.$UndefinedUuidValue(),
    DateTime? at,
    _iv7v344g.EntryKind? kind,
    String? role,
    String? toRole,
    String? text,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Entry',
      if (id != null) 'id': id?.toJson(),
      'pcId': pcId.toJson(),
      if (taskId != null) 'taskId': taskId?.toJson(),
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
      '__className__': 'Entry',
      if (id != null) 'id': id?.toJson(),
      'pcId': pcId.toJson(),
      if (taskId != null) 'taskId': taskId?.toJson(),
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

class _Undefined {}

class _EntryImpl extends Entry {
  _EntryImpl({
    _isc.UuidValue? id,
    required _isc.UuidValue pcId,
    _isc.UuidValue? taskId,
    DateTime? at,
    required _iv7v344g.EntryKind kind,
    String? role,
    String? toRole,
    required String text,
  }) : super._(
         id: id,
         pcId: pcId,
         taskId: taskId,
         at: at,
         kind: kind,
         role: role,
         toRole: toRole,
         text: text,
       );

  /// Returns a shallow copy of this [Entry]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Entry copyWith({
    _isc.UuidValue? id = const _isc.$UndefinedUuidValue(),
    _isc.UuidValue? pcId,
    _isc.UuidValue? taskId = const _isc.$UndefinedUuidValue(),
    DateTime? at,
    _iv7v344g.EntryKind? kind,
    String? role,
    Object? toRole = _Undefined,
    String? text,
  }) {
    return Entry(
      id: id is _isc.UndefinedSentinel ? this.id : id,
      pcId: pcId ?? this.pcId,
      taskId: taskId is _isc.UndefinedSentinel ? this.taskId : taskId,
      at: at ?? this.at,
      kind: kind ?? this.kind,
      role: role ?? this.role,
      toRole: toRole is String? ? toRole : this.toRole,
      text: text ?? this.text,
    );
  }
}
