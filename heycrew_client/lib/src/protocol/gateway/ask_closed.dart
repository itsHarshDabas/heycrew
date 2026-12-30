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

abstract class AskClosed extends _iv35mfmj.GatewayEvent
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  AskClosed._({
    super.at,
    required this.key,
    required this.answer,
    bool? onPc,
  }) : onPc = onPc ?? false;

  factory AskClosed({
    DateTime? at,
    required String key,
    required _iww4js3l.AskAnswer answer,
    bool? onPc,
  }) = _AskClosedImpl;

  factory AskClosed.fromJson(Map<String, dynamic> jsonSerialization) {
    return AskClosed(
      at: jsonSerialization['at'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['at']),
      key: jsonSerialization['key'] as String,
      answer: _iww4js3l.AskAnswer.fromJson(
        (jsonSerialization['answer'] as String),
      ),
      onPc: jsonSerialization['onPc'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['onPc']),
    );
  }

  String key;

  _iww4js3l.AskAnswer answer;

  bool onPc;

  /// Returns a shallow copy of this [AskClosed]
  /// with some or all fields replaced by the given arguments.
  @override
  @_isc.useResult
  AskClosed copyWith({
    DateTime? at,
    String? key,
    _iww4js3l.AskAnswer? answer,
    bool? onPc,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'AskClosed',
      'at': at.toJson(),
      'key': key,
      'answer': answer.toJson(),
      'onPc': onPc,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'AskClosed',
      'at': at.toJson(),
      'key': key,
      'answer': answer.toJson(),
      'onPc': onPc,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _AskClosedImpl extends AskClosed {
  _AskClosedImpl({
    DateTime? at,
    required String key,
    required _iww4js3l.AskAnswer answer,
    bool? onPc,
  }) : super._(
         at: at,
         key: key,
         answer: answer,
         onPc: onPc,
       );

  /// Returns a shallow copy of this [AskClosed]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  AskClosed copyWith({
    DateTime? at,
    String? key,
    _iww4js3l.AskAnswer? answer,
    bool? onPc,
  }) {
    return AskClosed(
      at: at ?? this.at,
      key: key ?? this.key,
      answer: answer ?? this.answer,
      onPc: onPc ?? this.onPc,
    );
  }
}
