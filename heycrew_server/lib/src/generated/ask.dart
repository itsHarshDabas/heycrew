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
import 'ask_answer.dart' as _io5kinzi;
import 'ask_kind.dart' as _ifj4t2lv;
import 'plan_step.dart' as _iyjgmpcd;

/// A question that only you can answer: a plan or a command.
abstract class Ask
    implements _is.TableRow<_is.UuidValue?>, _is.ProtocolSerialization {
  Ask._({
    this.id,
    required this.pcId,
    this.taskId,
    required this.key,
    DateTime? at,
    required this.expiresAt,
    required this.kind,
    required this.role,
    required this.title,
    String? what,
    bool? cut,
    required this.steps,
    String? folder,
    this.answer,
    this.answeredAt,
    bool? onPc,
  }) : at = at ?? DateTime.now(),
       what = what ?? '',
       cut = cut ?? false,
       folder = folder ?? '',
       onPc = onPc ?? false;

  factory Ask({
    _is.UuidValue? id,
    required _is.UuidValue pcId,
    _is.UuidValue? taskId,
    required String key,
    DateTime? at,
    required DateTime expiresAt,
    required _ifj4t2lv.AskKind kind,
    required String role,
    required String title,
    String? what,
    bool? cut,
    required List<_iyjgmpcd.PlanStep> steps,
    String? folder,
    _io5kinzi.AskAnswer? answer,
    DateTime? answeredAt,
    bool? onPc,
  }) = _AskImpl;

  factory Ask.fromJson(Map<String, dynamic> jsonSerialization) {
    return Ask(
      id: jsonSerialization['id'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      pcId: _is.UuidValueJsonExtension.fromJson(jsonSerialization['pcId']),
      taskId: jsonSerialization['taskId'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(jsonSerialization['taskId']),
      key: jsonSerialization['key'] as String,
      at: jsonSerialization['at'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['at']),
      expiresAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['expiresAt'],
      ),
      kind: _ifj4t2lv.AskKind.fromJson((jsonSerialization['kind'] as String)),
      role: jsonSerialization['role'] as String,
      title: jsonSerialization['title'] as String,
      what: jsonSerialization['what'] as String?,
      cut: jsonSerialization['cut'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['cut']),
      steps: _iobsigif.Protocol().deserialize<List<_iyjgmpcd.PlanStep>>(
        jsonSerialization['steps'],
      ),
      folder: jsonSerialization['folder'] as String?,
      answer: jsonSerialization['answer'] == null
          ? null
          : _io5kinzi.AskAnswer.fromJson(
              (jsonSerialization['answer'] as String),
            ),
      answeredAt: jsonSerialization['answeredAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['answeredAt']),
      onPc: jsonSerialization['onPc'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['onPc']),
    );
  }

  static final t = AskTable();

  static const db = AskRepository._();

  @override
  _is.UuidValue? id;

  _is.UuidValue pcId;

  _is.UuidValue? taskId;

  /// The gateway's own name for it.
  String key;

  DateTime at;

  DateTime expiresAt;

  _ifj4t2lv.AskKind kind;

  String role;

  /// A plan: its name. A command: the command itself.
  String title;

  /// A command: what is asked, when it isn't a plain command ("edit main.dart").
  String what;

  /// There is more of it than HeyAgent tells.
  bool cut;

  List<_iyjgmpcd.PlanStep> steps;

  String folder;

  _io5kinzi.AskAnswer? answer;

  DateTime? answeredAt;

  /// Answered at the PC, by voice or keyboard.
  bool onPc;

  @override
  _is.Table<_is.UuidValue?> get table => t;

  /// Returns a shallow copy of this [Ask]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  Ask copyWith({
    _is.UuidValue? id = const _is.$UndefinedUuidValue(),
    _is.UuidValue? pcId,
    _is.UuidValue? taskId = const _is.$UndefinedUuidValue(),
    String? key,
    DateTime? at,
    DateTime? expiresAt,
    _ifj4t2lv.AskKind? kind,
    String? role,
    String? title,
    String? what,
    bool? cut,
    List<_iyjgmpcd.PlanStep>? steps,
    String? folder,
    _io5kinzi.AskAnswer? answer,
    DateTime? answeredAt = const _is.$UndefinedDateTime(),
    bool? onPc,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Ask',
      if (id != null) 'id': id?.toJson(),
      'pcId': pcId.toJson(),
      if (taskId != null) 'taskId': taskId?.toJson(),
      'key': key,
      'at': at.toJson(),
      'expiresAt': expiresAt.toJson(),
      'kind': kind.toJson(),
      'role': role,
      'title': title,
      'what': what,
      'cut': cut,
      'steps': steps.toJson(valueToJson: (v) => v.toJson()),
      'folder': folder,
      if (answer != null) 'answer': answer?.toJson(),
      if (answeredAt != null) 'answeredAt': answeredAt?.toJson(),
      'onPc': onPc,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Ask',
      if (id != null) 'id': id?.toJson(),
      'pcId': pcId.toJson(),
      if (taskId != null) 'taskId': taskId?.toJson(),
      'key': key,
      'at': at.toJson(),
      'expiresAt': expiresAt.toJson(),
      'kind': kind.toJson(),
      'role': role,
      'title': title,
      'what': what,
      'cut': cut,
      'steps': steps.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'folder': folder,
      if (answer != null) 'answer': answer?.toJson(),
      if (answeredAt != null) 'answeredAt': answeredAt?.toJson(),
      'onPc': onPc,
    };
  }

  static AskInclude include() {
    return AskInclude._();
  }

  static AskIncludeList includeList({
    _is.WhereExpressionBuilder<AskTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<AskTable>? orderBy,
    _is.OrderByListBuilder<AskTable>? orderByList,
    AskInclude? include,
  }) {
    return AskIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Ask.t),
      orderByList: orderByList?.call(Ask.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _AskImpl extends Ask {
  _AskImpl({
    _is.UuidValue? id,
    required _is.UuidValue pcId,
    _is.UuidValue? taskId,
    required String key,
    DateTime? at,
    required DateTime expiresAt,
    required _ifj4t2lv.AskKind kind,
    required String role,
    required String title,
    String? what,
    bool? cut,
    required List<_iyjgmpcd.PlanStep> steps,
    String? folder,
    _io5kinzi.AskAnswer? answer,
    DateTime? answeredAt,
    bool? onPc,
  }) : super._(
         id: id,
         pcId: pcId,
         taskId: taskId,
         key: key,
         at: at,
         expiresAt: expiresAt,
         kind: kind,
         role: role,
         title: title,
         what: what,
         cut: cut,
         steps: steps,
         folder: folder,
         answer: answer,
         answeredAt: answeredAt,
         onPc: onPc,
       );

  /// Returns a shallow copy of this [Ask]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  Ask copyWith({
    _is.UuidValue? id = const _is.$UndefinedUuidValue(),
    _is.UuidValue? pcId,
    _is.UuidValue? taskId = const _is.$UndefinedUuidValue(),
    String? key,
    DateTime? at,
    DateTime? expiresAt,
    _ifj4t2lv.AskKind? kind,
    String? role,
    String? title,
    String? what,
    bool? cut,
    List<_iyjgmpcd.PlanStep>? steps,
    String? folder,
    Object? answer = _Undefined,
    DateTime? answeredAt = const _is.$UndefinedDateTime(),
    bool? onPc,
  }) {
    return Ask(
      id: id is _is.UndefinedSentinel ? this.id : id,
      pcId: pcId ?? this.pcId,
      taskId: taskId is _is.UndefinedSentinel ? this.taskId : taskId,
      key: key ?? this.key,
      at: at ?? this.at,
      expiresAt: expiresAt ?? this.expiresAt,
      kind: kind ?? this.kind,
      role: role ?? this.role,
      title: title ?? this.title,
      what: what ?? this.what,
      cut: cut ?? this.cut,
      steps: steps ?? this.steps.map((e0) => e0.copyWith()).toList(),
      folder: folder ?? this.folder,
      answer: answer is _io5kinzi.AskAnswer? ? answer : this.answer,
      answeredAt: answeredAt is _is.UndefinedSentinel
          ? this.answeredAt
          : answeredAt,
      onPc: onPc ?? this.onPc,
    );
  }
}

class AskUpdateTable extends _is.UpdateTable<AskTable> {
  AskUpdateTable(super.table);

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

  _is.ColumnValue<String, String> key(String value) => _is.ColumnValue(
    table.key,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> at(DateTime value) => _is.ColumnValue(
    table.at,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> expiresAt(DateTime value) =>
      _is.ColumnValue(
        table.expiresAt,
        value,
      );

  _is.ColumnValue<_ifj4t2lv.AskKind, _ifj4t2lv.AskKind> kind(
    _ifj4t2lv.AskKind value,
  ) => _is.ColumnValue(
    table.kind,
    value,
  );

  _is.ColumnValue<String, String> role(String value) => _is.ColumnValue(
    table.role,
    value,
  );

  _is.ColumnValue<String, String> title(String value) => _is.ColumnValue(
    table.title,
    value,
  );

  _is.ColumnValue<String, String> what(String value) => _is.ColumnValue(
    table.what,
    value,
  );

  _is.ColumnValue<bool, bool> cut(bool value) => _is.ColumnValue(
    table.cut,
    value,
  );

  _is.ColumnValue<List<_iyjgmpcd.PlanStep>, List<_iyjgmpcd.PlanStep>> steps(
    List<_iyjgmpcd.PlanStep> value,
  ) => _is.ColumnValue(
    table.steps,
    value,
  );

  _is.ColumnValue<String, String> folder(String value) => _is.ColumnValue(
    table.folder,
    value,
  );

  _is.ColumnValue<_io5kinzi.AskAnswer, _io5kinzi.AskAnswer> answer(
    _io5kinzi.AskAnswer? value,
  ) => _is.ColumnValue(
    table.answer,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> answeredAt(DateTime? value) =>
      _is.ColumnValue(
        table.answeredAt,
        value,
      );

  _is.ColumnValue<bool, bool> onPc(bool value) => _is.ColumnValue(
    table.onPc,
    value,
  );
}

class AskTable extends _is.Table<_is.UuidValue?> {
  AskTable({super.tableRelation}) : super(tableName: 'ask') {
    updateTable = AskUpdateTable(this);
    pcId = _is.ColumnUuid(
      'pcId',
      this,
    );
    taskId = _is.ColumnUuid(
      'taskId',
      this,
    );
    key = _is.ColumnString(
      'key',
      this,
    );
    at = _is.ColumnDateTime(
      'at',
      this,
      hasDefault: true,
    );
    expiresAt = _is.ColumnDateTime(
      'expiresAt',
      this,
    );
    kind = _is.ColumnEnum(
      'kind',
      this,
      _is.EnumSerialization.byName,
    );
    role = _is.ColumnString(
      'role',
      this,
    );
    title = _is.ColumnString(
      'title',
      this,
    );
    what = _is.ColumnString(
      'what',
      this,
      hasDefault: true,
    );
    cut = _is.ColumnBool(
      'cut',
      this,
      hasDefault: true,
    );
    steps = _is.ColumnSerializable<List<_iyjgmpcd.PlanStep>>(
      'steps',
      this,
    );
    folder = _is.ColumnString(
      'folder',
      this,
      hasDefault: true,
    );
    answer = _is.ColumnEnum(
      'answer',
      this,
      _is.EnumSerialization.byName,
    );
    answeredAt = _is.ColumnDateTime(
      'answeredAt',
      this,
    );
    onPc = _is.ColumnBool(
      'onPc',
      this,
      hasDefault: true,
    );
  }

  late final AskUpdateTable updateTable;

  late final _is.ColumnUuid pcId;

  late final _is.ColumnUuid taskId;

  /// The gateway's own name for it.
  late final _is.ColumnString key;

  late final _is.ColumnDateTime at;

  late final _is.ColumnDateTime expiresAt;

  late final _is.ColumnEnum<_ifj4t2lv.AskKind> kind;

  late final _is.ColumnString role;

  /// A plan: its name. A command: the command itself.
  late final _is.ColumnString title;

  /// A command: what is asked, when it isn't a plain command ("edit main.dart").
  late final _is.ColumnString what;

  /// There is more of it than HeyAgent tells.
  late final _is.ColumnBool cut;

  late final _is.ColumnSerializable<List<_iyjgmpcd.PlanStep>> steps;

  late final _is.ColumnString folder;

  late final _is.ColumnEnum<_io5kinzi.AskAnswer> answer;

  late final _is.ColumnDateTime answeredAt;

  /// Answered at the PC, by voice or keyboard.
  late final _is.ColumnBool onPc;

  @override
  List<_is.Column> get columns => [
    id,
    pcId,
    taskId,
    key,
    at,
    expiresAt,
    kind,
    role,
    title,
    what,
    cut,
    steps,
    folder,
    answer,
    answeredAt,
    onPc,
  ];
}

class AskInclude extends _is.IncludeObject {
  AskInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<_is.UuidValue?> get table => Ask.t;
}

class AskIncludeList extends _is.IncludeList {
  AskIncludeList._({
    _is.WhereExpressionBuilder<AskTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Ask.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<_is.UuidValue?> get table => Ask.t;
}

class AskRepository {
  const AskRepository._();

  /// Returns a list of [Ask]s matching the given query parameters.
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
  Future<List<Ask>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<AskTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<AskTable>? orderBy,
    _is.OrderByListBuilder<AskTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<Ask>(
      where: where?.call(Ask.t),
      orderBy: orderBy?.call(Ask.t),
      orderByList: orderByList?.call(Ask.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [Ask]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `Ask.t`.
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
  _ida.Stream<List<Ask>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<AskTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<AskTable>? orderBy,
    _is.OrderByListBuilder<AskTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<Ask>(
      where: where?.call(Ask.t),
      orderBy: orderBy?.call(Ask.t),
      orderByList: orderByList?.call(Ask.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [Ask] matching the given query parameters.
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
  Future<Ask?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<AskTable>? where,
    int? offset,
    _is.OrderByBuilder<AskTable>? orderBy,
    _is.OrderByListBuilder<AskTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<Ask>(
      where: where?.call(Ask.t),
      orderBy: orderBy?.call(Ask.t),
      orderByList: orderByList?.call(Ask.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [Ask] by its [id] or null if no such row exists.
  Future<Ask?> findById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<Ask>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [Ask]s in the list and returns the inserted rows.
  ///
  /// The returned [Ask]s will have their `id` fields set.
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
  Future<List<Ask>> insert(
    _is.DatabaseSession session,
    List<Ask> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<Ask>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [Ask] and returns the inserted row.
  ///
  /// The returned [Ask] will have its `id` field set.
  Future<Ask> insertRow(
    _is.DatabaseSession session,
    Ask row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<Ask>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [Ask]s in the list and returns the resulting rows.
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
  /// The returned [Ask]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Ask>> upsert(
    _is.DatabaseSession session,
    List<Ask> rows, {
    required _is.ColumnSelections<AskTable> conflictColumns,
    _is.ColumnSelections<AskTable>? updateColumns,
    _is.WhereExpressionBuilder<AskTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<Ask>(
      rows,
      conflictColumns: conflictColumns(Ask.t),
      updateColumns: updateColumns?.call(Ask.t),
      updateWhere: updateWhere?.call(Ask.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [Ask] and returns the resulting row.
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
  /// The returned [Ask] will have its `id` field set.
  Future<Ask?> upsertRow(
    _is.DatabaseSession session,
    Ask row, {
    required _is.ColumnSelections<AskTable> conflictColumns,
    _is.ColumnSelections<AskTable>? updateColumns,
    _is.WhereExpressionBuilder<AskTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<Ask>(
      row,
      conflictColumns: conflictColumns(Ask.t),
      updateColumns: updateColumns?.call(Ask.t),
      updateWhere: updateWhere?.call(Ask.t),
      transaction: transaction,
    );
  }

  /// Updates all [Ask]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Ask>> update(
    _is.DatabaseSession session,
    List<Ask> rows, {
    _is.ColumnSelections<AskTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<Ask>(
      rows,
      columns: columns?.call(Ask.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [Ask]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Ask> updateRow(
    _is.DatabaseSession session,
    Ask row, {
    _is.ColumnSelections<AskTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<Ask>(
      row,
      columns: columns?.call(Ask.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Ask] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<Ask?> updateById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    required _is.ColumnValueListBuilder<AskUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<Ask>(
      id,
      columnValues: columnValues(Ask.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [Ask]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Ask>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<AskUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<AskTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<AskTable>? orderBy,
    _is.OrderByListBuilder<AskTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<Ask>(
      columnValues: columnValues(Ask.t.updateTable),
      where: where(Ask.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Ask.t),
      orderByList: orderByList?.call(Ask.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [Ask]s in the list and returns the deleted rows.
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
  Future<List<Ask>> delete(
    _is.DatabaseSession session,
    List<Ask> rows, {
    _is.OrderByBuilder<AskTable>? orderBy,
    _is.OrderByListBuilder<AskTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<Ask>(
      rows,
      orderBy: orderBy?.call(Ask.t),
      orderByList: orderByList?.call(Ask.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [Ask].
  Future<Ask> deleteRow(
    _is.DatabaseSession session,
    Ask row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Ask>(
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
  Future<List<Ask>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<AskTable> where,
    _is.OrderByBuilder<AskTable>? orderBy,
    _is.OrderByListBuilder<AskTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<Ask>(
      where: where(Ask.t),
      orderBy: orderBy?.call(Ask.t),
      orderByList: orderByList?.call(Ask.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<AskTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<Ask>(
      where: where?.call(Ask.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [Ask] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<AskTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<Ask>(
      where: where(Ask.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
