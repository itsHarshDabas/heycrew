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
import 'crew_member.dart' as _iqqdc614;
import 'crew_phase.dart' as _iah789t8;

/// A paired PC with its crew. The gateway on that PC owns everything below `online`.
abstract class Pc
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Pc._({
    this.id,
    required this.name,
    bool? demo,
    bool? online,
    DateTime? lastSeen,
    required this.phase,
    this.role,
    String? line,
    required this.crew,
    this.taskId,
    DateTime? createdAt,
  }) : demo = demo ?? false,
       online = online ?? false,
       lastSeen = lastSeen ?? DateTime.now(),
       line = line ?? '',
       createdAt = createdAt ?? DateTime.now();

  factory Pc({
    _isc.UuidValue? id,
    required String name,
    bool? demo,
    bool? online,
    DateTime? lastSeen,
    required _iah789t8.CrewPhase phase,
    String? role,
    String? line,
    required List<_iqqdc614.CrewMember> crew,
    _isc.UuidValue? taskId,
    DateTime? createdAt,
  }) = _PcImpl;

  factory Pc.fromJson(Map<String, dynamic> jsonSerialization) {
    return Pc(
      id: jsonSerialization['id'] == null
          ? null
          : _isc.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      name: jsonSerialization['name'] as String,
      demo: jsonSerialization['demo'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['demo']),
      online: jsonSerialization['online'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['online']),
      lastSeen: jsonSerialization['lastSeen'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['lastSeen']),
      phase: _iah789t8.CrewPhase.fromJson(
        (jsonSerialization['phase'] as String),
      ),
      role: jsonSerialization['role'] as String?,
      line: jsonSerialization['line'] as String?,
      crew: _inc4h5bs.Protocol().deserialize<List<_iqqdc614.CrewMember>>(
        jsonSerialization['crew'],
      ),
      taskId: jsonSerialization['taskId'] == null
          ? null
          : _isc.UuidValueJsonExtension.fromJson(jsonSerialization['taskId']),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  _isc.UuidValue? id;

  String name;

  bool demo;

  bool online;

  DateTime lastSeen;

  _iah789t8.CrewPhase phase;

  /// Whose turn it is.
  String? role;

  /// What that crew member does right now.
  String line;

  List<_iqqdc614.CrewMember> crew;

  _isc.UuidValue? taskId;

  DateTime createdAt;

  /// Returns a shallow copy of this [Pc]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Pc copyWith({
    _isc.UuidValue? id = const _isc.$UndefinedUuidValue(),
    String? name,
    bool? demo,
    bool? online,
    DateTime? lastSeen,
    _iah789t8.CrewPhase? phase,
    String? role,
    String? line,
    List<_iqqdc614.CrewMember>? crew,
    _isc.UuidValue? taskId = const _isc.$UndefinedUuidValue(),
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Pc',
      if (id != null) 'id': id?.toJson(),
      'name': name,
      'demo': demo,
      'online': online,
      'lastSeen': lastSeen.toJson(),
      'phase': phase.toJson(),
      if (role != null) 'role': role,
      'line': line,
      'crew': crew.toJson(valueToJson: (v) => v.toJson()),
      if (taskId != null) 'taskId': taskId?.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Pc',
      if (id != null) 'id': id?.toJson(),
      'name': name,
      'demo': demo,
      'online': online,
      'lastSeen': lastSeen.toJson(),
      'phase': phase.toJson(),
      if (role != null) 'role': role,
      'line': line,
      'crew': crew.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      if (taskId != null) 'taskId': taskId?.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _PcImpl extends Pc {
  _PcImpl({
    _isc.UuidValue? id,
    required String name,
    bool? demo,
    bool? online,
    DateTime? lastSeen,
    required _iah789t8.CrewPhase phase,
    String? role,
    String? line,
    required List<_iqqdc614.CrewMember> crew,
    _isc.UuidValue? taskId,
    DateTime? createdAt,
  }) : super._(
         id: id,
         name: name,
         demo: demo,
         online: online,
         lastSeen: lastSeen,
         phase: phase,
         role: role,
         line: line,
         crew: crew,
         taskId: taskId,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [Pc]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Pc copyWith({
    _isc.UuidValue? id = const _isc.$UndefinedUuidValue(),
    String? name,
    bool? demo,
    bool? online,
    DateTime? lastSeen,
    _iah789t8.CrewPhase? phase,
    Object? role = _Undefined,
    String? line,
    List<_iqqdc614.CrewMember>? crew,
    _isc.UuidValue? taskId = const _isc.$UndefinedUuidValue(),
    DateTime? createdAt,
  }) {
    return Pc(
      id: id is _isc.UndefinedSentinel ? this.id : id,
      name: name ?? this.name,
      demo: demo ?? this.demo,
      online: online ?? this.online,
      lastSeen: lastSeen ?? this.lastSeen,
      phase: phase ?? this.phase,
      role: role is String? ? role : this.role,
      line: line ?? this.line,
      crew: crew ?? this.crew.map((e0) => e0.copyWith()).toList(),
      taskId: taskId is _isc.UndefinedSentinel ? this.taskId : taskId,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
