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
import 'package:serverpod/serverpod.dart' as _is;

/// One idea, from your message to the result.
abstract class CrewTask
    implements _is.TableRow<_is.UuidValue?>, _is.ProtocolSerialization {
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
    _is.UuidValue? id,
    required _is.UuidValue pcId,
    required String title,
    DateTime? startedAt,
    DateTime? endedAt,
    bool? done,
  }) = _CrewTaskImpl;

  factory CrewTask.fromJson(Map<String, dynamic> jsonSerialization) {
    return CrewTask(
      id: jsonSerialization['id'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      pcId: _is.UuidValueJsonExtension.fromJson(jsonSerialization['pcId']),
      title: jsonSerialization['title'] as String,
      startedAt: jsonSerialization['startedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['startedAt']),
      endedAt: jsonSerialization['endedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['endedAt']),
      done: jsonSerialization['done'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['done']),
    );
  }

  static final t = CrewTaskTable();

  static const db = CrewTaskRepository._();

  @override
  _is.UuidValue? id;

  _is.UuidValue pcId;

  String title;

  DateTime startedAt;

  DateTime? endedAt;

  /// Finished, rather than stopped.
  bool done;

  @override
  _is.Table<_is.UuidValue?> get table => t;

  /// Returns a shallow copy of this [CrewTask]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  CrewTask copyWith({
    _is.UuidValue? id = const _is.$UndefinedUuidValue(),
    _is.UuidValue? pcId,
    String? title,
    DateTime? startedAt,
    DateTime? endedAt = const _is.$UndefinedDateTime(),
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

  static CrewTaskInclude include() {
    return CrewTaskInclude._();
  }

  static CrewTaskIncludeList includeList({
    _is.WhereExpressionBuilder<CrewTaskTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CrewTaskTable>? orderBy,
    _is.OrderByListBuilder<CrewTaskTable>? orderByList,
    CrewTaskInclude? include,
  }) {
    return CrewTaskIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CrewTask.t),
      orderByList: orderByList?.call(CrewTask.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _CrewTaskImpl extends CrewTask {
  _CrewTaskImpl({
    _is.UuidValue? id,
    required _is.UuidValue pcId,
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
  @_is.useResult
  @override
  CrewTask copyWith({
    _is.UuidValue? id = const _is.$UndefinedUuidValue(),
    _is.UuidValue? pcId,
    String? title,
    DateTime? startedAt,
    DateTime? endedAt = const _is.$UndefinedDateTime(),
    bool? done,
  }) {
    return CrewTask(
      id: id is _is.UndefinedSentinel ? this.id : id,
      pcId: pcId ?? this.pcId,
      title: title ?? this.title,
      startedAt: startedAt ?? this.startedAt,
      endedAt: endedAt is _is.UndefinedSentinel ? this.endedAt : endedAt,
      done: done ?? this.done,
    );
  }
}

class CrewTaskUpdateTable extends _is.UpdateTable<CrewTaskTable> {
  CrewTaskUpdateTable(super.table);

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> pcId(_is.UuidValue value) =>
      _is.ColumnValue(
        table.pcId,
        value,
      );

  _is.ColumnValue<String, String> title(String value) => _is.ColumnValue(
    table.title,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> startedAt(DateTime value) =>
      _is.ColumnValue(
        table.startedAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> endedAt(DateTime? value) =>
      _is.ColumnValue(
        table.endedAt,
        value,
      );

  _is.ColumnValue<bool, bool> done(bool value) => _is.ColumnValue(
    table.done,
    value,
  );
}

class CrewTaskTable extends _is.Table<_is.UuidValue?> {
  CrewTaskTable({super.tableRelation}) : super(tableName: 'crew_task') {
    updateTable = CrewTaskUpdateTable(this);
    pcId = _is.ColumnUuid(
      'pcId',
      this,
    );
    title = _is.ColumnString(
      'title',
      this,
    );
    startedAt = _is.ColumnDateTime(
      'startedAt',
      this,
      hasDefault: true,
    );
    endedAt = _is.ColumnDateTime(
      'endedAt',
      this,
    );
    done = _is.ColumnBool(
      'done',
      this,
      hasDefault: true,
    );
  }

  late final CrewTaskUpdateTable updateTable;

  late final _is.ColumnUuid pcId;

  late final _is.ColumnString title;

  late final _is.ColumnDateTime startedAt;

  late final _is.ColumnDateTime endedAt;

  /// Finished, rather than stopped.
  late final _is.ColumnBool done;

  @override
  List<_is.Column> get columns => [
    id,
    pcId,
    title,
    startedAt,
    endedAt,
    done,
  ];
}

class CrewTaskInclude extends _is.IncludeObject {
  CrewTaskInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<_is.UuidValue?> get table => CrewTask.t;
}

class CrewTaskIncludeList extends _is.IncludeList {
  CrewTaskIncludeList._({
    _is.WhereExpressionBuilder<CrewTaskTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(CrewTask.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<_is.UuidValue?> get table => CrewTask.t;
}

class CrewTaskRepository {
  const CrewTaskRepository._();

  /// Returns a list of [CrewTask]s matching the given query parameters.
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
  Future<List<CrewTask>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CrewTaskTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CrewTaskTable>? orderBy,
    _is.OrderByListBuilder<CrewTaskTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<CrewTask>(
      where: where?.call(CrewTask.t),
      orderBy: orderBy?.call(CrewTask.t),
      orderByList: orderByList?.call(CrewTask.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [CrewTask]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `CrewTask.t`.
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
  _ida.Stream<List<CrewTask>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CrewTaskTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CrewTaskTable>? orderBy,
    _is.OrderByListBuilder<CrewTaskTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<CrewTask>(
      where: where?.call(CrewTask.t),
      orderBy: orderBy?.call(CrewTask.t),
      orderByList: orderByList?.call(CrewTask.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [CrewTask] matching the given query parameters.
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
  Future<CrewTask?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CrewTaskTable>? where,
    int? offset,
    _is.OrderByBuilder<CrewTaskTable>? orderBy,
    _is.OrderByListBuilder<CrewTaskTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<CrewTask>(
      where: where?.call(CrewTask.t),
      orderBy: orderBy?.call(CrewTask.t),
      orderByList: orderByList?.call(CrewTask.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [CrewTask] by its [id] or null if no such row exists.
  Future<CrewTask?> findById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<CrewTask>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [CrewTask]s in the list and returns the inserted rows.
  ///
  /// The returned [CrewTask]s will have their `id` fields set.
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
  Future<List<CrewTask>> insert(
    _is.DatabaseSession session,
    List<CrewTask> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<CrewTask>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [CrewTask] and returns the inserted row.
  ///
  /// The returned [CrewTask] will have its `id` field set.
  Future<CrewTask> insertRow(
    _is.DatabaseSession session,
    CrewTask row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<CrewTask>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [CrewTask]s in the list and returns the resulting rows.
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
  /// The returned [CrewTask]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CrewTask>> upsert(
    _is.DatabaseSession session,
    List<CrewTask> rows, {
    required _is.ColumnSelections<CrewTaskTable> conflictColumns,
    _is.ColumnSelections<CrewTaskTable>? updateColumns,
    _is.WhereExpressionBuilder<CrewTaskTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<CrewTask>(
      rows,
      conflictColumns: conflictColumns(CrewTask.t),
      updateColumns: updateColumns?.call(CrewTask.t),
      updateWhere: updateWhere?.call(CrewTask.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [CrewTask] and returns the resulting row.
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
  /// The returned [CrewTask] will have its `id` field set.
  Future<CrewTask?> upsertRow(
    _is.DatabaseSession session,
    CrewTask row, {
    required _is.ColumnSelections<CrewTaskTable> conflictColumns,
    _is.ColumnSelections<CrewTaskTable>? updateColumns,
    _is.WhereExpressionBuilder<CrewTaskTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<CrewTask>(
      row,
      conflictColumns: conflictColumns(CrewTask.t),
      updateColumns: updateColumns?.call(CrewTask.t),
      updateWhere: updateWhere?.call(CrewTask.t),
      transaction: transaction,
    );
  }

  /// Updates all [CrewTask]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CrewTask>> update(
    _is.DatabaseSession session,
    List<CrewTask> rows, {
    _is.ColumnSelections<CrewTaskTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<CrewTask>(
      rows,
      columns: columns?.call(CrewTask.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [CrewTask]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<CrewTask> updateRow(
    _is.DatabaseSession session,
    CrewTask row, {
    _is.ColumnSelections<CrewTaskTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<CrewTask>(
      row,
      columns: columns?.call(CrewTask.t),
      transaction: transaction,
    );
  }

  /// Updates a single [CrewTask] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<CrewTask?> updateById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    required _is.ColumnValueListBuilder<CrewTaskUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<CrewTask>(
      id,
      columnValues: columnValues(CrewTask.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [CrewTask]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CrewTask>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<CrewTaskUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<CrewTaskTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CrewTaskTable>? orderBy,
    _is.OrderByListBuilder<CrewTaskTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<CrewTask>(
      columnValues: columnValues(CrewTask.t.updateTable),
      where: where(CrewTask.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CrewTask.t),
      orderByList: orderByList?.call(CrewTask.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [CrewTask]s in the list and returns the deleted rows.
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
  Future<List<CrewTask>> delete(
    _is.DatabaseSession session,
    List<CrewTask> rows, {
    _is.OrderByBuilder<CrewTaskTable>? orderBy,
    _is.OrderByListBuilder<CrewTaskTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<CrewTask>(
      rows,
      orderBy: orderBy?.call(CrewTask.t),
      orderByList: orderByList?.call(CrewTask.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [CrewTask].
  Future<CrewTask> deleteRow(
    _is.DatabaseSession session,
    CrewTask row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<CrewTask>(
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
  Future<List<CrewTask>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<CrewTaskTable> where,
    _is.OrderByBuilder<CrewTaskTable>? orderBy,
    _is.OrderByListBuilder<CrewTaskTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<CrewTask>(
      where: where(CrewTask.t),
      orderBy: orderBy?.call(CrewTask.t),
      orderByList: orderByList?.call(CrewTask.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CrewTaskTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<CrewTask>(
      where: where?.call(CrewTask.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [CrewTask] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<CrewTaskTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<CrewTask>(
      where: where(CrewTask.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
