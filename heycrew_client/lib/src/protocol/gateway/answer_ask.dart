/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

part of 'hub_command.dart';

abstract class AnswerAsk extends _iv35mfmj.HubCommand
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  AnswerAsk._({
    super.at,
    required this.key,
    required this.answer,
    String? text,
  }) : text = text ?? '';

  factory AnswerAsk({
    DateTime? at,
    required String key,
    required _iww4js3l.AskAnswer answer,
    String? text,
  }) = _AnswerAskImpl;

  factory AnswerAsk.fromJson(Map<String, dynamic> jsonSerialization) {
    return AnswerAsk(
      at: jsonSerialization['at'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['at']),
      key: jsonSerialization['key'] as String,
      answer: _iww4js3l.AskAnswer.fromJson(
        (jsonSerialization['answer'] as String),
      ),
      text: jsonSerialization['text'] as String?,
    );
  }

  String key;

  _iww4js3l.AskAnswer answer;

  /// What to do differently, with AskAnswer.change.
  String text;

  /// Returns a shallow copy of this [AnswerAsk]
  /// with some or all fields replaced by the given arguments.
  @override
  @_isc.useResult
  AnswerAsk copyWith({
    DateTime? at,
    String? key,
    _iww4js3l.AskAnswer? answer,
    String? text,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'AnswerAsk',
      'at': at.toJson(),
      'key': key,
      'answer': answer.toJson(),
      'text': text,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'AnswerAsk',
      'at': at.toJson(),
      'key': key,
      'answer': answer.toJson(),
      'text': text,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _AnswerAskImpl extends AnswerAsk {
  _AnswerAskImpl({
    DateTime? at,
    required String key,
    required _iww4js3l.AskAnswer answer,
    String? text,
  }) : super._(
         at: at,
         key: key,
         answer: answer,
         text: text,
       );

  /// Returns a shallow copy of this [AnswerAsk]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  AnswerAsk copyWith({
    DateTime? at,
    String? key,
    _iww4js3l.AskAnswer? answer,
    String? text,
  }) {
    return AnswerAsk(
      at: at ?? this.at,
      key: key ?? this.key,
      answer: answer ?? this.answer,
      text: text ?? this.text,
    );
  }
}
