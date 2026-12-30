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

abstract class AskOpened extends _iv35mfmj.GatewayEvent
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  AskOpened._({
    super.at,
    required this.key,
    required this.kind,
    required this.role,
    required this.title,
    String? what,
    bool? cut,
    required this.steps,
    String? folder,
    required this.expiresAt,
  }) : what = what ?? '',
       cut = cut ?? false,
       folder = folder ?? '';

  factory AskOpened({
    DateTime? at,
    required String key,
    required _ihmomtfy.AskKind kind,
    required String role,
    required String title,
    String? what,
    bool? cut,
    required List<_i02e50sf.PlanStep> steps,
    String? folder,
    required DateTime expiresAt,
  }) = _AskOpenedImpl;

  factory AskOpened.fromJson(Map<String, dynamic> jsonSerialization) {
    return AskOpened(
      at: jsonSerialization['at'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['at']),
      key: jsonSerialization['key'] as String,
      kind: _ihmomtfy.AskKind.fromJson((jsonSerialization['kind'] as String)),
      role: jsonSerialization['role'] as String,
      title: jsonSerialization['title'] as String,
      what: jsonSerialization['what'] as String?,
      cut: jsonSerialization['cut'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['cut']),
      steps: _inc4h5bs.Protocol().deserialize<List<_i02e50sf.PlanStep>>(
        jsonSerialization['steps'],
      ),
      folder: jsonSerialization['folder'] as String?,
      expiresAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['expiresAt'],
      ),
    );
  }

  String key;

  _ihmomtfy.AskKind kind;

  String role;

  String title;

  String what;

  bool cut;

  List<_i02e50sf.PlanStep> steps;

  String folder;

  DateTime expiresAt;

  /// Returns a shallow copy of this [AskOpened]
  /// with some or all fields replaced by the given arguments.
  @override
  @_isc.useResult
  AskOpened copyWith({
    DateTime? at,
    String? key,
    _ihmomtfy.AskKind? kind,
    String? role,
    String? title,
    String? what,
    bool? cut,
    List<_i02e50sf.PlanStep>? steps,
    String? folder,
    DateTime? expiresAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'AskOpened',
      'at': at.toJson(),
      'key': key,
      'kind': kind.toJson(),
      'role': role,
      'title': title,
      'what': what,
      'cut': cut,
      'steps': steps.toJson(valueToJson: (v) => v.toJson()),
      'folder': folder,
      'expiresAt': expiresAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'AskOpened',
      'at': at.toJson(),
      'key': key,
      'kind': kind.toJson(),
      'role': role,
      'title': title,
      'what': what,
      'cut': cut,
      'steps': steps.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'folder': folder,
      'expiresAt': expiresAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _AskOpenedImpl extends AskOpened {
  _AskOpenedImpl({
    DateTime? at,
    required String key,
    required _ihmomtfy.AskKind kind,
    required String role,
    required String title,
    String? what,
    bool? cut,
    required List<_i02e50sf.PlanStep> steps,
    String? folder,
    required DateTime expiresAt,
  }) : super._(
         at: at,
         key: key,
         kind: kind,
         role: role,
         title: title,
         what: what,
         cut: cut,
         steps: steps,
         folder: folder,
         expiresAt: expiresAt,
       );

  /// Returns a shallow copy of this [AskOpened]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  AskOpened copyWith({
    DateTime? at,
    String? key,
    _ihmomtfy.AskKind? kind,
    String? role,
    String? title,
    String? what,
    bool? cut,
    List<_i02e50sf.PlanStep>? steps,
    String? folder,
    DateTime? expiresAt,
  }) {
    return AskOpened(
      at: at ?? this.at,
      key: key ?? this.key,
      kind: kind ?? this.kind,
      role: role ?? this.role,
      title: title ?? this.title,
      what: what ?? this.what,
      cut: cut ?? this.cut,
      steps: steps ?? this.steps.map((e0) => e0.copyWith()).toList(),
      folder: folder ?? this.folder,
      expiresAt: expiresAt ?? this.expiresAt,
    );
  }
}
