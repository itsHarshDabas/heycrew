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

/// Something the person has to know, in words they can read.
abstract class HubProblem
    implements
        _isc.SerializableException,
        _isc.SerializableModel,
        _isc.ProtocolSerialization {
  HubProblem._({required this.message});

  factory HubProblem({required String message}) = _HubProblemImpl;

  factory HubProblem.fromJson(Map<String, dynamic> jsonSerialization) {
    return HubProblem(message: jsonSerialization['message'] as String);
  }

  String message;

  /// Returns a shallow copy of this [HubProblem]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  HubProblem copyWith({String? message});
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'HubProblem',
      'message': message,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'HubProblem',
      'message': message,
    };
  }

  @override
  String toString() {
    return 'HubProblem(message: $message)';
  }
}

class _HubProblemImpl extends HubProblem {
  _HubProblemImpl({required String message}) : super._(message: message);

  /// Returns a shallow copy of this [HubProblem]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  HubProblem copyWith({String? message}) {
    return HubProblem(message: message ?? this.message);
  }
}
