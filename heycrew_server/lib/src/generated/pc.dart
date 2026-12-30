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
import 'dart:async' as _ida;
import 'package:heycrew_server/src/generated/protocol.dart' as _iobsigif;
import 'package:serverpod/serverpod.dart' as _is;
import 'crew_member.dart' as _iqqdc614;
import 'crew_phase.dart' as _iah789t8;

/// A paired PC with its crew. The gateway on that PC owns everything below `online`.
abstract class Pc
    implements _is.TableRow<_is.UuidValue?>, _is.ProtocolSerialization {
  Pc._({
    this.id,
    required this.ownerId,
    this.secretHash,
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
    _is.UuidValue? id,
    required _is.UuidValue? ownerId,
    String? secretHash,
    required String name,
    bool? demo,
    bool? online,
    DateTime? lastSeen,
    required _iah789t8.CrewPhase phase,
    String? role,
    String? line,
    required List<_iqqdc614.CrewMember> crew,
    _is.UuidValue? taskId,
    DateTime? createdAt,
  }) = _PcImpl;

  factory Pc.fromJson(Map<String, dynamic> jsonSerialization) {
    return Pc(
      id: jsonSerialization['id'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      ownerId: jsonSerialization['ownerId'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(jsonSerialization['ownerId']),
      secretHash: jsonSerialization['secretHash'] as String?,
      name: jsonSerialization['name'] as String,
      demo: jsonSerialization['demo'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['demo']),
      online: jsonSerialization['online'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['online']),
      lastSeen: jsonSerialization['lastSeen'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['lastSeen']),
      phase: _iah789t8.CrewPhase.fromJson(
        (jsonSerialization['phase'] as String),
      ),
      role: jsonSerialization['role'] as String?,
      line: jsonSerialization['line'] as String?,
      crew: _iobsigif.Protocol().deserialize<List<_iqqdc614.CrewMember>>(
        jsonSerialization['crew'],
      ),
      taskId: jsonSerialization['taskId'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(jsonSerialization['taskId']),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  static final t = PcTable();

  static const db = PcRepository._();

  @override
  _is.UuidValue? id;

  _is.UuidValue? ownerId;

  /// SHA-256 of the gateway's secret. A demo PC has none.
  String? secretHash;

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

  _is.UuidValue? taskId;

  DateTime createdAt;

  @override
  _is.Table<_is.UuidValue?> get table => t;

  /// Returns a shallow copy of this [Pc]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  Pc copyWith({
    _is.UuidValue? id = const _is.$UndefinedUuidValue(),
    _is.UuidValue? ownerId = const _is.$UndefinedUuidValue(),
    String? secretHash,
    String? name,
    bool? demo,
    bool? online,
    DateTime? lastSeen,
    _iah789t8.CrewPhase? phase,
    String? role,
    String? line,
    List<_iqqdc614.CrewMember>? crew,
    _is.UuidValue? taskId = const _is.$UndefinedUuidValue(),
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Pc',
      if (id != null) 'id': id?.toJson(),
      if (ownerId != null) 'ownerId': ownerId?.toJson(),
      if (secretHash != null) 'secretHash': secretHash,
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

  static PcInclude include() {
    return PcInclude._();
  }

  static PcIncludeList includeList({
    _is.WhereExpressionBuilder<PcTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<PcTable>? orderBy,
    _is.OrderByListBuilder<PcTable>? orderByList,
    PcInclude? include,
  }) {
    return PcIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Pc.t),
      orderByList: orderByList?.call(Pc.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _PcImpl extends Pc {
  _PcImpl({
    _is.UuidValue? id,
    required _is.UuidValue? ownerId,
    String? secretHash,
    required String name,
    bool? demo,
    bool? online,
    DateTime? lastSeen,
    required _iah789t8.CrewPhase phase,
    String? role,
    String? line,
    required List<_iqqdc614.CrewMember> crew,
    _is.UuidValue? taskId,
    DateTime? createdAt,
  }) : super._(
         id: id,
         ownerId: ownerId,
         secretHash: secretHash,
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
  @_is.useResult
  @override
  Pc copyWith({
    _is.UuidValue? id = const _is.$UndefinedUuidValue(),
    _is.UuidValue? ownerId = const _is.$UndefinedUuidValue(),
    Object? secretHash = _Undefined,
    String? name,
    bool? demo,
    bool? online,
    DateTime? lastSeen,
    _iah789t8.CrewPhase? phase,
    Object? role = _Undefined,
    String? line,
    List<_iqqdc614.CrewMember>? crew,
    _is.UuidValue? taskId = const _is.$UndefinedUuidValue(),
    DateTime? createdAt,
  }) {
    return Pc(
      id: id is _is.UndefinedSentinel ? this.id : id,
      ownerId: ownerId is _is.UndefinedSentinel ? this.ownerId : ownerId,
      secretHash: secretHash is String? ? secretHash : this.secretHash,
      name: name ?? this.name,
      demo: demo ?? this.demo,
      online: online ?? this.online,
      lastSeen: lastSeen ?? this.lastSeen,
      phase: phase ?? this.phase,
      role: role is String? ? role : this.role,
      line: line ?? this.line,
      crew: crew ?? this.crew.map((e0) => e0.copyWith()).toList(),
      taskId: taskId is _is.UndefinedSentinel ? this.taskId : taskId,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class PcUpdateTable extends _is.UpdateTable<PcTable> {
  PcUpdateTable(super.table);

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> ownerId(_is.UuidValue? value) =>
      _is.ColumnValue(
        table.ownerId,
        value,
      );

  _is.ColumnValue<String, String> secretHash(String? value) => _is.ColumnValue(
    table.secretHash,
    value,
  );

  _is.ColumnValue<String, String> name(String value) => _is.ColumnValue(
    table.name,
    value,
  );

  _is.ColumnValue<bool, bool> demo(bool value) => _is.ColumnValue(
    table.demo,
    value,
  );

  _is.ColumnValue<bool, bool> online(bool value) => _is.ColumnValue(
    table.online,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> lastSeen(DateTime value) =>
      _is.ColumnValue(
        table.lastSeen,
        value,
      );

  _is.ColumnValue<_iah789t8.CrewPhase, _iah789t8.CrewPhase> phase(
    _iah789t8.CrewPhase value,
  ) => _is.ColumnValue(
    table.phase,
    value,
  );

  _is.ColumnValue<String, String> role(String? value) => _is.ColumnValue(
    table.role,
    value,
  );

  _is.ColumnValue<String, String> line(String value) => _is.ColumnValue(
    table.line,
    value,
  );

  _is.ColumnValue<List<_iqqdc614.CrewMember>, List<_iqqdc614.CrewMember>> crew(
    List<_iqqdc614.CrewMember> value,
  ) => _is.ColumnValue(
    table.crew,
    value,
  );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> taskId(_is.UuidValue? value) =>
      _is.ColumnValue(
        table.taskId,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class PcTable extends _is.Table<_is.UuidValue?> {
  PcTable({super.tableRelation}) : super(tableName: 'pc') {
    updateTable = PcUpdateTable(this);
    ownerId = _is.ColumnUuid(
      'ownerId',
      this,
    );
    secretHash = _is.ColumnString(
      'secretHash',
      this,
    );
    name = _is.ColumnString(
      'name',
      this,
    );
    demo = _is.ColumnBool(
      'demo',
      this,
      hasDefault: true,
    );
    online = _is.ColumnBool(
      'online',
      this,
      hasDefault: true,
    );
    lastSeen = _is.ColumnDateTime(
      'lastSeen',
      this,
      hasDefault: true,
    );
    phase = _is.ColumnEnum(
      'phase',
      this,
      _is.EnumSerialization.byName,
    );
    role = _is.ColumnString(
      'role',
      this,
    );
    line = _is.ColumnString(
      'line',
      this,
      hasDefault: true,
    );
    crew = _is.ColumnSerializable<List<_iqqdc614.CrewMember>>(
      'crew',
      this,
    );
    taskId = _is.ColumnUuid(
      'taskId',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
  }

  late final PcUpdateTable updateTable;

  late final _is.ColumnUuid ownerId;

  /// SHA-256 of the gateway's secret. A demo PC has none.
  late final _is.ColumnString secretHash;

  late final _is.ColumnString name;

  late final _is.ColumnBool demo;

  late final _is.ColumnBool online;

  late final _is.ColumnDateTime lastSeen;

  late final _is.ColumnEnum<_iah789t8.CrewPhase> phase;

  /// Whose turn it is.
  late final _is.ColumnString role;

  /// What that crew member does right now.
  late final _is.ColumnString line;

  late final _is.ColumnSerializable<List<_iqqdc614.CrewMember>> crew;

  late final _is.ColumnUuid taskId;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    ownerId,
    secretHash,
    name,
    demo,
    online,
    lastSeen,
    phase,
    role,
    line,
    crew,
    taskId,
    createdAt,
  ];
}

class PcInclude extends _is.IncludeObject {
  PcInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<_is.UuidValue?> get table => Pc.t;
}

class PcIncludeList extends _is.IncludeList {
  PcIncludeList._({
    _is.WhereExpressionBuilder<PcTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Pc.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<_is.UuidValue?> get table => Pc.t;
}

class PcRepository {
  const PcRepository._();

  /// Returns a list of [Pc]s matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// ```dart
  /// var persons = await Persons.db.find(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// );
  /// ```
  Future<List<Pc>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<PcTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<PcTable>? orderBy,
    _is.OrderByListBuilder<PcTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<Pc>(
      where: where?.call(Pc.t),
      orderBy: orderBy?.call(Pc.t),
      orderByList: orderByList?.call(Pc.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [Pc]s matching the given query parameters every time the
  /// source tables are modified.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// Use [throttle] to specify the minimum interval between queries. It can
  /// also be set to `null`, in which case the stream will only be throttled
  /// when its subscription is paused.
  ///
  /// Source tables are collected from the queried table, [where], [orderBy],
  /// [orderByList], and the [include] graph. [alsoTriggerOnTables] is added
  /// to that set. Pass [Table] instances such as `Pc.t`.
  ///
  /// Raw [Expression] SQL is not inspected. Tables referenced only in raw
  /// SQL must be passed via [alsoTriggerOnTables].
  ///
  /// The stream always reads committed state and never joins an ambient
  /// [Transaction]. Emissions for a write fire after that write commits.
  ///
  /// Currently only supported on SQLite. Calling this method on PostgreSQL
  /// throws an [UnsupportedError].
  ///
  /// ```dart
  /// var subscription = Persons.db.watch(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// ).listen((persons) {
  ///   // Handle the latest matching rows.
  /// });
  /// ```
  _ida.Stream<List<Pc>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<PcTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<PcTable>? orderBy,
    _is.OrderByListBuilder<PcTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<Pc>(
      where: where?.call(Pc.t),
      orderBy: orderBy?.call(Pc.t),
      orderByList: orderByList?.call(Pc.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [Pc] matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// [offset] defines how many items to skip, after which the next one will be picked.
  ///
  /// ```dart
  /// var youngestPerson = await Persons.db.findFirstRow(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.age,
  /// );
  /// ```
  Future<Pc?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<PcTable>? where,
    int? offset,
    _is.OrderByBuilder<PcTable>? orderBy,
    _is.OrderByListBuilder<PcTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<Pc>(
      where: where?.call(Pc.t),
      orderBy: orderBy?.call(Pc.t),
      orderByList: orderByList?.call(Pc.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [Pc] by its [id] or null if no such row exists.
  Future<Pc?> findById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<Pc>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [Pc]s in the list and returns the inserted rows.
  ///
  /// The returned [Pc]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  ///
  /// If [noReturn] is set to `true`, the inserted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Pc>> insert(
    _is.DatabaseSession session,
    List<Pc> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<Pc>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [Pc] and returns the inserted row.
  ///
  /// The returned [Pc] will have its `id` field set.
  Future<Pc> insertRow(
    _is.DatabaseSession session,
    Pc row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<Pc>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [Pc]s in the list and returns the resulting rows.
  ///
  /// If a row conflicts on the given [conflictColumns], the existing row is
  /// updated with the new values. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies to rows matching the
  /// given expression. Conflicting rows that don't match are skipped and not
  /// returned, so the resulting list may be shorter than [rows].
  ///
  /// The returned [Pc]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Pc>> upsert(
    _is.DatabaseSession session,
    List<Pc> rows, {
    required _is.ColumnSelections<PcTable> conflictColumns,
    _is.ColumnSelections<PcTable>? updateColumns,
    _is.WhereExpressionBuilder<PcTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<Pc>(
      rows,
      conflictColumns: conflictColumns(Pc.t),
      updateColumns: updateColumns?.call(Pc.t),
      updateWhere: updateWhere?.call(Pc.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [Pc] and returns the resulting row.
  ///
  /// If the row conflicts on the given [conflictColumns], the existing row is
  /// updated. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies when the existing
  /// row matches the expression. Returns `null` if no row was affected — for
  /// example when [updateWhere] does not match the conflicting row.
  ///
  /// The returned [Pc] will have its `id` field set.
  Future<Pc?> upsertRow(
    _is.DatabaseSession session,
    Pc row, {
    required _is.ColumnSelections<PcTable> conflictColumns,
    _is.ColumnSelections<PcTable>? updateColumns,
    _is.WhereExpressionBuilder<PcTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<Pc>(
      row,
      conflictColumns: conflictColumns(Pc.t),
      updateColumns: updateColumns?.call(Pc.t),
      updateWhere: updateWhere?.call(Pc.t),
      transaction: transaction,
    );
  }

  /// Updates all [Pc]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Pc>> update(
    _is.DatabaseSession session,
    List<Pc> rows, {
    _is.ColumnSelections<PcTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<Pc>(
      rows,
      columns: columns?.call(Pc.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [Pc]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Pc> updateRow(
    _is.DatabaseSession session,
    Pc row, {
    _is.ColumnSelections<PcTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<Pc>(
      row,
      columns: columns?.call(Pc.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Pc] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<Pc?> updateById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    required _is.ColumnValueListBuilder<PcUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<Pc>(
      id,
      columnValues: columnValues(Pc.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [Pc]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Pc>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<PcUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<PcTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<PcTable>? orderBy,
    _is.OrderByListBuilder<PcTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<Pc>(
      columnValues: columnValues(Pc.t.updateTable),
      where: where(Pc.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Pc.t),
      orderByList: orderByList?.call(Pc.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [Pc]s in the list and returns the deleted rows.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Pc>> delete(
    _is.DatabaseSession session,
    List<Pc> rows, {
    _is.OrderByBuilder<PcTable>? orderBy,
    _is.OrderByListBuilder<PcTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<Pc>(
      rows,
      orderBy: orderBy?.call(Pc.t),
      orderByList: orderByList?.call(Pc.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [Pc].
  Future<Pc> deleteRow(
    _is.DatabaseSession session,
    Pc row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Pc>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Pc>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<PcTable> where,
    _is.OrderByBuilder<PcTable>? orderBy,
    _is.OrderByListBuilder<PcTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<Pc>(
      where: where(Pc.t),
      orderBy: orderBy?.call(Pc.t),
      orderByList: orderByList?.call(Pc.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<PcTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<Pc>(
      where: where?.call(Pc.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [Pc] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<PcTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<Pc>(
      where: where(Pc.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
