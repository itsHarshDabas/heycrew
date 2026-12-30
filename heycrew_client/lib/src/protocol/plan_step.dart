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
import 'package:serverpod_client/serverpod_client.dart' as _isc;

abstract class PlanStep
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  PlanStep._({
    required this.text,
    required this.role,
  });

  factory PlanStep({
    required String text,
    required String role,
  }) = _PlanStepImpl;

  factory PlanStep.fromJson(Map<String, dynamic> jsonSerialization) {
    return PlanStep(
      text: jsonSerialization['text'] as String,
      role: jsonSerialization['role'] as String,
    );
  }

  String text;

  /// The crew member who does it, like "lead".
  String role;

  /// Returns a shallow copy of this [PlanStep]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  PlanStep copyWith({
    String? text,
    String? role,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'PlanStep',
      'text': text,
      'role': role,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'PlanStep',
      'text': text,
      'role': role,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _PlanStepImpl extends PlanStep {
  _PlanStepImpl({
    required String text,
    required String role,
  }) : super._(
         text: text,
         role: role,
       );

  /// Returns a shallow copy of this [PlanStep]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  PlanStep copyWith({
    String? text,
    String? role,
  }) {
    return PlanStep(
      text: text ?? this.text,
      role: role ?? this.role,
    );
  }
}
