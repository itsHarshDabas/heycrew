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

/// One idea, from your message to the result.
abstract class CrewTask
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  CrewTask._({
    this.id,
    required this.pcId,
    required this.title,
    DateTime? startedAt,
    this.endedAt,
    bool? done,
  }) : startedAt = startedAt ?? DateTime.now(),
       done = done ?? false;

  factory CrewTask({
    _isc.UuidValue? id,
    required _isc.UuidValue pcId,
    required String title,
    DateTime? startedAt,
    DateTime? endedAt,
    bool? done,
  }) = _CrewTaskImpl;

  factory CrewTask.fromJson(Map<String, dynamic> jsonSerialization) {
    return CrewTask(
      id: jsonSerialization['id'] == null
          ? null
          : _isc.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      pcId: _isc.UuidValueJsonExtension.fromJson(jsonSerialization['pcId']),
      title: jsonSerialization['title'] as String,
      startedAt: jsonSerialization['startedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['startedAt']),
      endedAt: jsonSerialization['endedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['endedAt']),
      done: jsonSerialization['done'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['done']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  _isc.UuidValue? id;

  _isc.UuidValue pcId;

  String title;

  DateTime startedAt;

  DateTime? endedAt;

  /// Finished, rather than stopped.
  bool done;

  /// Returns a shallow copy of this [CrewTask]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  CrewTask copyWith({
    _isc.UuidValue? id = const _isc.$UndefinedUuidValue(),
    _isc.UuidValue? pcId,
    String? title,
    DateTime? startedAt,
    DateTime? endedAt = const _isc.$UndefinedDateTime(),
    bool? done,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CrewTask',
      if (id != null) 'id': id?.toJson(),
      'pcId': pcId.toJson(),
      'title': title,
      'startedAt': startedAt.toJson(),
      if (endedAt != null) 'endedAt': endedAt?.toJson(),
      'done': done,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CrewTask',
      if (id != null) 'id': id?.toJson(),
      'pcId': pcId.toJson(),
      'title': title,
      'startedAt': startedAt.toJson(),
      if (endedAt != null) 'endedAt': endedAt?.toJson(),
      'done': done,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _CrewTaskImpl extends CrewTask {
  _CrewTaskImpl({
    _isc.UuidValue? id,
    required _isc.UuidValue pcId,
    required String title,
    DateTime? startedAt,
    DateTime? endedAt,
    bool? done,
  }) : super._(
         id: id,
         pcId: pcId,
         title: title,
         startedAt: startedAt,
         endedAt: endedAt,
         done: done,
       );

  /// Returns a shallow copy of this [CrewTask]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  CrewTask copyWith({
    _isc.UuidValue? id = const _isc.$UndefinedUuidValue(),
    _isc.UuidValue? pcId,
    String? title,
    DateTime? startedAt,
    DateTime? endedAt = const _isc.$UndefinedDateTime(),
    bool? done,
  }) {
    return CrewTask(
      id: id is _isc.UndefinedSentinel ? this.id : id,
      pcId: pcId ?? this.pcId,
      title: title ?? this.title,
      startedAt: startedAt ?? this.startedAt,
      endedAt: endedAt is _isc.UndefinedSentinel ? this.endedAt : endedAt,
      done: done ?? this.done,
    );
  }
}
