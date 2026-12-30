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
import 'ask_answer.dart' as _io5kinzi;
import 'ask_kind.dart' as _ifj4t2lv;
import 'plan_step.dart' as _iyjgmpcd;

/// A question that only you can answer: a plan or a command.
abstract class Ask
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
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
    _isc.UuidValue? id,
    required _isc.UuidValue pcId,
    _isc.UuidValue? taskId,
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
          : _isc.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      pcId: _isc.UuidValueJsonExtension.fromJson(jsonSerialization['pcId']),
      taskId: jsonSerialization['taskId'] == null
          ? null
          : _isc.UuidValueJsonExtension.fromJson(jsonSerialization['taskId']),
      key: jsonSerialization['key'] as String,
      at: jsonSerialization['at'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['at']),
      expiresAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['expiresAt'],
      ),
      kind: _ifj4t2lv.AskKind.fromJson((jsonSerialization['kind'] as String)),
      role: jsonSerialization['role'] as String,
      title: jsonSerialization['title'] as String,
      what: jsonSerialization['what'] as String?,
      cut: jsonSerialization['cut'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['cut']),
      steps: _inc4h5bs.Protocol().deserialize<List<_iyjgmpcd.PlanStep>>(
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
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['answeredAt'],
            ),
      onPc: jsonSerialization['onPc'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['onPc']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  _isc.UuidValue? id;

  _isc.UuidValue pcId;

  _isc.UuidValue? taskId;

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

  /// Returns a shallow copy of this [Ask]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Ask copyWith({
    _isc.UuidValue? id = const _isc.$UndefinedUuidValue(),
    _isc.UuidValue? pcId,
    _isc.UuidValue? taskId = const _isc.$UndefinedUuidValue(),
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
    DateTime? answeredAt = const _isc.$UndefinedDateTime(),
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

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _AskImpl extends Ask {
  _AskImpl({
    _isc.UuidValue? id,
    required _isc.UuidValue pcId,
    _isc.UuidValue? taskId,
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
  @_isc.useResult
  @override
  Ask copyWith({
    _isc.UuidValue? id = const _isc.$UndefinedUuidValue(),
    _isc.UuidValue? pcId,
    _isc.UuidValue? taskId = const _isc.$UndefinedUuidValue(),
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
    DateTime? answeredAt = const _isc.$UndefinedDateTime(),
    bool? onPc,
  }) {
    return Ask(
      id: id is _isc.UndefinedSentinel ? this.id : id,
      pcId: pcId ?? this.pcId,
      taskId: taskId is _isc.UndefinedSentinel ? this.taskId : taskId,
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
      answeredAt: answeredAt is _isc.UndefinedSentinel
          ? this.answeredAt
          : answeredAt,
      onPc: onPc ?? this.onPc,
    );
  }
}
