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
import 'entry_kind.dart' as _iv7v344g;

/// One line of the chat. Lines are only added, so together with `Ask` they are the log.
abstract class Entry
    implements _is.TableRow<_is.UuidValue?>, _is.ProtocolSerialization {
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
    _is.UuidValue? id,
    required _is.UuidValue pcId,
    _is.UuidValue? taskId,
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
          : _is.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      pcId: _is.UuidValueJsonExtension.fromJson(jsonSerialization['pcId']),
      taskId: jsonSerialization['taskId'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(jsonSerialization['taskId']),
      at: jsonSerialization['at'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['at']),
      kind: _iv7v344g.EntryKind.fromJson((jsonSerialization['kind'] as String)),
      role: jsonSerialization['role'] as String?,
      toRole: jsonSerialization['toRole'] as String?,
      text: jsonSerialization['text'] as String,
    );
  }

  static final t = EntryTable();

  static const db = EntryRepository._();

  @override
  _is.UuidValue? id;

  _is.UuidValue pcId;

  _is.UuidValue? taskId;

  DateTime at;

  _iv7v344g.EntryKind kind;

  /// Who, like "lead". Empty for you.
  String role;

  /// To whom, for a message between crew members.
  String? toRole;

  String text;

  @override
  _is.Table<_is.UuidValue?> get table => t;

  /// Returns a shallow copy of this [Entry]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  Entry copyWith({
    _is.UuidValue? id = const _is.$UndefinedUuidValue(),
    _is.UuidValue? pcId,
    _is.UuidValue? taskId = const _is.$UndefinedUuidValue(),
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

  static EntryInclude include() {
    return EntryInclude._();
  }

  static EntryIncludeList includeList({
    _is.WhereExpressionBuilder<EntryTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<EntryTable>? orderBy,
    _is.OrderByListBuilder<EntryTable>? orderByList,
    EntryInclude? include,
  }) {
    return EntryIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Entry.t),
      orderByList: orderByList?.call(Entry.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _EntryImpl extends Entry {
  _EntryImpl({
    _is.UuidValue? id,
    required _is.UuidValue pcId,
    _is.UuidValue? taskId,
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
  @_is.useResult
  @override
  Entry copyWith({
    _is.UuidValue? id = const _is.$UndefinedUuidValue(),
    _is.UuidValue? pcId,
    _is.UuidValue? taskId = const _is.$UndefinedUuidValue(),
    DateTime? at,
    _iv7v344g.EntryKind? kind,
    String? role,
    Object? toRole = _Undefined,
    String? text,
  }) {
    return Entry(
      id: id is _is.UndefinedSentinel ? this.id : id,
      pcId: pcId ?? this.pcId,
      taskId: taskId is _is.UndefinedSentinel ? this.taskId : taskId,
      at: at ?? this.at,
      kind: kind ?? this.kind,
      role: role ?? this.role,
      toRole: toRole is String? ? toRole : this.toRole,
      text: text ?? this.text,
    );
  }
}

class EntryUpdateTable extends _is.UpdateTable<EntryTable> {
  EntryUpdateTable(super.table);

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> pcId(_is.UuidValue value) =>
      _is.ColumnValue(
        table.pcId,
        value,
      );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> taskId(_is.UuidValue? value) =>
      _is.ColumnValue(
        table.taskId,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> at(DateTime value) => _is.ColumnValue(
    table.at,
    value,
  );

  _is.ColumnValue<_iv7v344g.EntryKind, _iv7v344g.EntryKind> kind(
    _iv7v344g.EntryKind value,
  ) => _is.ColumnValue(
    table.kind,
    value,
  );

  _is.ColumnValue<String, String> role(String value) => _is.ColumnValue(
    table.role,
    value,
  );

  _is.ColumnValue<String, String> toRole(String? value) => _is.ColumnValue(
    table.toRole,
    value,
  );

  _is.ColumnValue<String, String> text(String value) => _is.ColumnValue(
    table.text,
    value,
  );
}

class EntryTable extends _is.Table<_is.UuidValue?> {
  EntryTable({super.tableRelation}) : super(tableName: 'entry') {
    updateTable = EntryUpdateTable(this);
    pcId = _is.ColumnUuid(
      'pcId',
      this,
    );
    taskId = _is.ColumnUuid(
      'taskId',
      this,
    );
    at = _is.ColumnDateTime(
      'at',
      this,
      hasDefault: true,
    );
    kind = _is.ColumnEnum(
      'kind',
      this,
      _is.EnumSerialization.byName,
    );
    role = _is.ColumnString(
      'role',
      this,
      hasDefault: true,
    );
    toRole = _is.ColumnString(
      'toRole',
      this,
    );
    text = _is.ColumnString(
      'text',
      this,
    );
  }

  late final EntryUpdateTable updateTable;

  late final _is.ColumnUuid pcId;

  late final _is.ColumnUuid taskId;

  late final _is.ColumnDateTime at;

  late final _is.ColumnEnum<_iv7v344g.EntryKind> kind;

  /// Who, like "lead". Empty for you.
  late final _is.ColumnString role;

  /// To whom, for a message between crew members.
  late final _is.ColumnString toRole;

  late final _is.ColumnString text;

  @override
  List<_is.Column> get columns => [
    id,
    pcId,
    taskId,
    at,
    kind,
    role,
    toRole,
    text,
  ];
}

class EntryInclude extends _is.IncludeObject {
  EntryInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<_is.UuidValue?> get table => Entry.t;
}

class EntryIncludeList extends _is.IncludeList {
  EntryIncludeList._({
    _is.WhereExpressionBuilder<EntryTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Entry.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<_is.UuidValue?> get table => Entry.t;
}

class EntryRepository {
  const EntryRepository._();

  /// Returns a list of [Entry]s matching the given query parameters.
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
  Future<List<Entry>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<EntryTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<EntryTable>? orderBy,
    _is.OrderByListBuilder<EntryTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<Entry>(
      where: where?.call(Entry.t),
      orderBy: orderBy?.call(Entry.t),
      orderByList: orderByList?.call(Entry.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [Entry]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `Entry.t`.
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
  _ida.Stream<List<Entry>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<EntryTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<EntryTable>? orderBy,
    _is.OrderByListBuilder<EntryTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<Entry>(
      where: where?.call(Entry.t),
      orderBy: orderBy?.call(Entry.t),
      orderByList: orderByList?.call(Entry.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [Entry] matching the given query parameters.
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
  Future<Entry?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<EntryTable>? where,
    int? offset,
    _is.OrderByBuilder<EntryTable>? orderBy,
    _is.OrderByListBuilder<EntryTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<Entry>(
      where: where?.call(Entry.t),
      orderBy: orderBy?.call(Entry.t),
      orderByList: orderByList?.call(Entry.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [Entry] by its [id] or null if no such row exists.
  Future<Entry?> findById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<Entry>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [Entry]s in the list and returns the inserted rows.
  ///
  /// The returned [Entry]s will have their `id` fields set.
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
  Future<List<Entry>> insert(
    _is.DatabaseSession session,
    List<Entry> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<Entry>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [Entry] and returns the inserted row.
  ///
  /// The returned [Entry] will have its `id` field set.
  Future<Entry> insertRow(
    _is.DatabaseSession session,
    Entry row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<Entry>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [Entry]s in the list and returns the resulting rows.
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
  /// The returned [Entry]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Entry>> upsert(
    _is.DatabaseSession session,
    List<Entry> rows, {
    required _is.ColumnSelections<EntryTable> conflictColumns,
    _is.ColumnSelections<EntryTable>? updateColumns,
    _is.WhereExpressionBuilder<EntryTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<Entry>(
      rows,
      conflictColumns: conflictColumns(Entry.t),
      updateColumns: updateColumns?.call(Entry.t),
      updateWhere: updateWhere?.call(Entry.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [Entry] and returns the resulting row.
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
  /// The returned [Entry] will have its `id` field set.
  Future<Entry?> upsertRow(
    _is.DatabaseSession session,
    Entry row, {
    required _is.ColumnSelections<EntryTable> conflictColumns,
    _is.ColumnSelections<EntryTable>? updateColumns,
    _is.WhereExpressionBuilder<EntryTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<Entry>(
      row,
      conflictColumns: conflictColumns(Entry.t),
      updateColumns: updateColumns?.call(Entry.t),
      updateWhere: updateWhere?.call(Entry.t),
      transaction: transaction,
    );
  }

  /// Updates all [Entry]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Entry>> update(
    _is.DatabaseSession session,
    List<Entry> rows, {
    _is.ColumnSelections<EntryTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<Entry>(
      rows,
      columns: columns?.call(Entry.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [Entry]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Entry> updateRow(
    _is.DatabaseSession session,
    Entry row, {
    _is.ColumnSelections<EntryTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<Entry>(
      row,
      columns: columns?.call(Entry.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Entry] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<Entry?> updateById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    required _is.ColumnValueListBuilder<EntryUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<Entry>(
      id,
      columnValues: columnValues(Entry.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [Entry]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Entry>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<EntryUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<EntryTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<EntryTable>? orderBy,
    _is.OrderByListBuilder<EntryTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<Entry>(
      columnValues: columnValues(Entry.t.updateTable),
      where: where(Entry.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Entry.t),
      orderByList: orderByList?.call(Entry.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [Entry]s in the list and returns the deleted rows.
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
  Future<List<Entry>> delete(
    _is.DatabaseSession session,
    List<Entry> rows, {
    _is.OrderByBuilder<EntryTable>? orderBy,
    _is.OrderByListBuilder<EntryTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<Entry>(
      rows,
      orderBy: orderBy?.call(Entry.t),
      orderByList: orderByList?.call(Entry.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [Entry].
  Future<Entry> deleteRow(
    _is.DatabaseSession session,
    Entry row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Entry>(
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
  Future<List<Entry>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<EntryTable> where,
    _is.OrderByBuilder<EntryTable>? orderBy,
    _is.OrderByListBuilder<EntryTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<Entry>(
      where: where(Entry.t),
      orderBy: orderBy?.call(Entry.t),
      orderByList: orderByList?.call(Entry.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<EntryTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<Entry>(
      where: where?.call(Entry.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [Entry] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<EntryTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<Entry>(
      where: where(Entry.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
