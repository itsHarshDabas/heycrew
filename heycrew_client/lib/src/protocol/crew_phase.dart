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

/// What the crew is doing right now.
enum CrewPhase implements _isc.SerializableModel {
  ready,
  planning,
  building,
  checking,
  done,
  stopped;

  static CrewPhase fromJson(String name) {
    switch (name) {
      case 'ready':
        return CrewPhase.ready;
      case 'planning':
        return CrewPhase.planning;
      case 'building':
        return CrewPhase.building;
      case 'checking':
        return CrewPhase.checking;
      case 'done':
        return CrewPhase.done;
      case 'stopped':
        return CrewPhase.stopped;
      default:
        return CrewPhase.ready;
    }
  }

  @override
  String toJson() => name;

  @override
  String toString() => name;
}
