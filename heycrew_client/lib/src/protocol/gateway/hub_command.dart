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
import '../ask_answer.dart' as _iww4js3l;
import '../protocol.dart' as _iv35mfmj;
part 'answer_ask.dart';
part 'pick_model.dart';
part 'pick_permission.dart';
part 'say_to_lead.dart';
part 'stop_crew.dart';

/// What the hub may ask of a PC. This list is all there is: the gateway knows nothing else.
sealed class HubCommand
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  HubCommand({DateTime? at}) : at = at ?? DateTime.now();

  DateTime at;

  /// Returns a shallow copy of this [HubCommand]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  HubCommand copyWith({DateTime? at});
}
