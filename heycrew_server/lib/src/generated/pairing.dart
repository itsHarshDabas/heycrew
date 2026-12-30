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

/// A code that the PC shows and the phone types, once.
abstract class Pairing
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  Pairing._({
    this.id,
    required this.code,
    required this.secretHash,
    required this.pcName,
    required this.expiresAt,
  });

  factory Pairing({
    int? id,
    required String code,
    required String secretHash,
    required String pcName,
    required DateTime expiresAt,
  }) = _PairingImpl;

  factory Pairing.fromJson(Map<String, dynamic> jsonSerialization) {
    return Pairing(
      id: jsonSerialization['id'] as int?,
      code: jsonSerialization['code'] as String,
      secretHash: jsonSerialization['secretHash'] as String,
      pcName: jsonSerialization['pcName'] as String,
      expiresAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['expiresAt'],
      ),
    );
  }

  static final t = PairingTable();

  static const db = PairingRepository._();

  @override
  int? id;

  String code;

  String secretHash;

  String pcName;

  DateTime expiresAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [Pairing]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  Pairing copyWith({
    int? id,
    String? code,
    String? secretHash,
    String? pcName,
    DateTime? expiresAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Pairing',
      if (id != null) 'id': id,
      'code': code,
      'secretHash': secretHash,
      'pcName': pcName,
      'expiresAt': expiresAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {};
  }

  static PairingInclude include() {
    return PairingInclude._();
  }

  static PairingIncludeList includeList({
    _is.WhereExpressionBuilder<PairingTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<PairingTable>? orderBy,
    _is.OrderByListBuilder<PairingTable>? orderByList,
    PairingInclude? include,
  }) {
    return PairingIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Pairing.t),
      orderByList: orderByList?.call(Pairing.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _PairingImpl extends Pairing {
  _PairingImpl({
    int? id,
    required String code,
    required String secretHash,
    required String pcName,
    required DateTime expiresAt,
  }) : super._(
         id: id,
         code: code,
         secretHash: secretHash,
         pcName: pcName,
         expiresAt: expiresAt,
       );

  /// Returns a shallow copy of this [Pairing]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  Pairing copyWith({
    Object? id = _Undefined,
    String? code,
    String? secretHash,
    String? pcName,
    DateTime? expiresAt,
  }) {
    return Pairing(
      id: id is int? ? id : this.id,
      code: code ?? this.code,
      secretHash: secretHash ?? this.secretHash,
      pcName: pcName ?? this.pcName,
      expiresAt: expiresAt ?? this.expiresAt,
    );
  }
}

class PairingUpdateTable extends _is.UpdateTable<PairingTable> {
  PairingUpdateTable(super.table);

  _is.ColumnValue<String, String> code(String value) => _is.ColumnValue(
    table.code,
    value,
  );

  _is.ColumnValue<String, String> secretHash(String value) => _is.ColumnValue(
    table.secretHash,
    value,
  );

  _is.ColumnValue<String, String> pcName(String value) => _is.ColumnValue(
    table.pcName,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> expiresAt(DateTime value) =>
      _is.ColumnValue(
        table.expiresAt,
        value,
      );
}

class PairingTable extends _is.Table<int?> {
  PairingTable({super.tableRelation}) : super(tableName: 'pairing') {
    updateTable = PairingUpdateTable(this);
    code = _is.ColumnString(
      'code',
      this,
    );
    secretHash = _is.ColumnString(
      'secretHash',
      this,
    );
    pcName = _is.ColumnString(
      'pcName',
      this,
    );
    expiresAt = _is.ColumnDateTime(
      'expiresAt',
      this,
    );
  }

  late final PairingUpdateTable updateTable;

  late final _is.ColumnString code;

  late final _is.ColumnString secretHash;

  late final _is.ColumnString pcName;

  late final _is.ColumnDateTime expiresAt;

  @override
  List<_is.Column> get columns => [
    id,
    code,
    secretHash,
    pcName,
    expiresAt,
  ];
}

class PairingInclude extends _is.IncludeObject {
  PairingInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => Pairing.t;
}

class PairingIncludeList extends _is.IncludeList {
  PairingIncludeList._({
    _is.WhereExpressionBuilder<PairingTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Pairing.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => Pairing.t;
}

class PairingRepository {
  const PairingRepository._();

  /// Returns a list of [Pairing]s matching the given query parameters.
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
  Future<List<Pairing>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<PairingTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<PairingTable>? orderBy,
    _is.OrderByListBuilder<PairingTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<Pairing>(
      where: where?.call(Pairing.t),
      orderBy: orderBy?.call(Pairing.t),
      orderByList: orderByList?.call(Pairing.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [Pairing]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `Pairing.t`.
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
  _ida.Stream<List<Pairing>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<PairingTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<PairingTable>? orderBy,
    _is.OrderByListBuilder<PairingTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<Pairing>(
      where: where?.call(Pairing.t),
      orderBy: orderBy?.call(Pairing.t),
      orderByList: orderByList?.call(Pairing.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [Pairing] matching the given query parameters.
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
  Future<Pairing?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<PairingTable>? where,
    int? offset,
    _is.OrderByBuilder<PairingTable>? orderBy,
    _is.OrderByListBuilder<PairingTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<Pairing>(
      where: where?.call(Pairing.t),
      orderBy: orderBy?.call(Pairing.t),
      orderByList: orderByList?.call(Pairing.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [Pairing] by its [id] or null if no such row exists.
  Future<Pairing?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<Pairing>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [Pairing]s in the list and returns the inserted rows.
  ///
  /// The returned [Pairing]s will have their `id` fields set.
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
  Future<List<Pairing>> insert(
    _is.DatabaseSession session,
    List<Pairing> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<Pairing>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [Pairing] and returns the inserted row.
  ///
  /// The returned [Pairing] will have its `id` field set.
  Future<Pairing> insertRow(
    _is.DatabaseSession session,
    Pairing row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<Pairing>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [Pairing]s in the list and returns the resulting rows.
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
  /// The returned [Pairing]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Pairing>> upsert(
    _is.DatabaseSession session,
    List<Pairing> rows, {
    required _is.ColumnSelections<PairingTable> conflictColumns,
    _is.ColumnSelections<PairingTable>? updateColumns,
    _is.WhereExpressionBuilder<PairingTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<Pairing>(
      rows,
      conflictColumns: conflictColumns(Pairing.t),
      updateColumns: updateColumns?.call(Pairing.t),
      updateWhere: updateWhere?.call(Pairing.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [Pairing] and returns the resulting row.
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
  /// The returned [Pairing] will have its `id` field set.
  Future<Pairing?> upsertRow(
    _is.DatabaseSession session,
    Pairing row, {
    required _is.ColumnSelections<PairingTable> conflictColumns,
    _is.ColumnSelections<PairingTable>? updateColumns,
    _is.WhereExpressionBuilder<PairingTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<Pairing>(
      row,
      conflictColumns: conflictColumns(Pairing.t),
      updateColumns: updateColumns?.call(Pairing.t),
      updateWhere: updateWhere?.call(Pairing.t),
      transaction: transaction,
    );
  }

  /// Updates all [Pairing]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Pairing>> update(
    _is.DatabaseSession session,
    List<Pairing> rows, {
    _is.ColumnSelections<PairingTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<Pairing>(
      rows,
      columns: columns?.call(Pairing.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [Pairing]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Pairing> updateRow(
    _is.DatabaseSession session,
    Pairing row, {
    _is.ColumnSelections<PairingTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<Pairing>(
      row,
      columns: columns?.call(Pairing.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Pairing] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<Pairing?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<PairingUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<Pairing>(
      id,
      columnValues: columnValues(Pairing.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [Pairing]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Pairing>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<PairingUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<PairingTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<PairingTable>? orderBy,
    _is.OrderByListBuilder<PairingTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<Pairing>(
      columnValues: columnValues(Pairing.t.updateTable),
      where: where(Pairing.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Pairing.t),
      orderByList: orderByList?.call(Pairing.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [Pairing]s in the list and returns the deleted rows.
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
  Future<List<Pairing>> delete(
    _is.DatabaseSession session,
    List<Pairing> rows, {
    _is.OrderByBuilder<PairingTable>? orderBy,
    _is.OrderByListBuilder<PairingTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<Pairing>(
      rows,
      orderBy: orderBy?.call(Pairing.t),
      orderByList: orderByList?.call(Pairing.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [Pairing].
  Future<Pairing> deleteRow(
    _is.DatabaseSession session,
    Pairing row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Pairing>(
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
  Future<List<Pairing>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<PairingTable> where,
    _is.OrderByBuilder<PairingTable>? orderBy,
    _is.OrderByListBuilder<PairingTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<Pairing>(
      where: where(Pairing.t),
      orderBy: orderBy?.call(Pairing.t),
      orderByList: orderByList?.call(Pairing.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<PairingTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<Pairing>(
      where: where?.call(Pairing.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [Pairing] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<PairingTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<Pairing>(
      where: where(Pairing.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
