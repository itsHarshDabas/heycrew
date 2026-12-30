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
import 'ask.dart' as _ivemlpuu;
import 'crew_task.dart' as _ix1l7jfn;
import 'entry.dart' as _iuhzk89o;
import 'pc.dart' as _iuz8rjhe;

/// What the phone gets: first everything (`snapshot`), then only what changed.
abstract class CrewUpdate
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  CrewUpdate._({
    bool? snapshot,
    this.pc,
    required this.tasks,
    required this.entries,
    required this.asks,
  }) : snapshot = snapshot ?? false;

  factory CrewUpdate({
    bool? snapshot,
    _iuz8rjhe.Pc? pc,
    required List<_ix1l7jfn.CrewTask> tasks,
    required List<_iuhzk89o.Entry> entries,
    required List<_ivemlpuu.Ask> asks,
  }) = _CrewUpdateImpl;

  factory CrewUpdate.fromJson(Map<String, dynamic> jsonSerialization) {
    return CrewUpdate(
      snapshot: jsonSerialization['snapshot'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['snapshot']),
      pc: jsonSerialization['pc'] == null
          ? null
          : _inc4h5bs.Protocol().deserialize<_iuz8rjhe.Pc>(
              jsonSerialization['pc'],
            ),
      tasks: _inc4h5bs.Protocol().deserialize<List<_ix1l7jfn.CrewTask>>(
        jsonSerialization['tasks'],
      ),
      entries: _inc4h5bs.Protocol().deserialize<List<_iuhzk89o.Entry>>(
        jsonSerialization['entries'],
      ),
      asks: _inc4h5bs.Protocol().deserialize<List<_ivemlpuu.Ask>>(
        jsonSerialization['asks'],
      ),
    );
  }

  bool snapshot;

  _iuz8rjhe.Pc? pc;

  List<_ix1l7jfn.CrewTask> tasks;

  List<_iuhzk89o.Entry> entries;

  List<_ivemlpuu.Ask> asks;

  /// Returns a shallow copy of this [CrewUpdate]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  CrewUpdate copyWith({
    bool? snapshot,
    _iuz8rjhe.Pc? pc = const _UndefinedCrewUpdate$pc(),
    List<_ix1l7jfn.CrewTask>? tasks,
    List<_iuhzk89o.Entry>? entries,
    List<_ivemlpuu.Ask>? asks,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CrewUpdate',
      'snapshot': snapshot,
      if (pc != null) 'pc': pc?.toJson(),
      'tasks': tasks.toJson(valueToJson: (v) => v.toJson()),
      'entries': entries.toJson(valueToJson: (v) => v.toJson()),
      'asks': asks.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CrewUpdate',
      'snapshot': snapshot,
      if (pc != null) 'pc': pc?.toJsonForProtocol(),
      'tasks': tasks.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'entries': entries.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'asks': asks.toJson(valueToJson: (v) => v.toJsonForProtocol()),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _UndefinedCrewUpdate$pc extends _isc.UndefinedSentinel
    implements _iuz8rjhe.Pc {
  const _UndefinedCrewUpdate$pc();
}

class _CrewUpdateImpl extends CrewUpdate {
  _CrewUpdateImpl({
    bool? snapshot,
    _iuz8rjhe.Pc? pc,
    required List<_ix1l7jfn.CrewTask> tasks,
    required List<_iuhzk89o.Entry> entries,
    required List<_ivemlpuu.Ask> asks,
  }) : super._(
         snapshot: snapshot,
         pc: pc,
         tasks: tasks,
         entries: entries,
         asks: asks,
       );

  /// Returns a shallow copy of this [CrewUpdate]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  CrewUpdate copyWith({
    bool? snapshot,
    _iuz8rjhe.Pc? pc = const _UndefinedCrewUpdate$pc(),
    List<_ix1l7jfn.CrewTask>? tasks,
    List<_iuhzk89o.Entry>? entries,
    List<_ivemlpuu.Ask>? asks,
  }) {
    return CrewUpdate(
      snapshot: snapshot ?? this.snapshot,
      pc: pc is _isc.UndefinedSentinel ? this.pc?.copyWith() : pc,
      tasks: tasks ?? this.tasks.map((e0) => e0.copyWith()).toList(),
      entries: entries ?? this.entries.map((e0) => e0.copyWith()).toList(),
      asks: asks ?? this.asks.map((e0) => e0.copyWith()).toList(),
    );
  }
}
