/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member
// ignore_for_file: dead_code, unnecessary_type_check

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:heycrew_client/src/protocol/pc.dart' as _isrv4o0g;
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _iacc;
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart'
    as _iaic;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'ask.dart' as _ivemlpuu;
import 'ask_answer.dart' as _io5kinzi;
import 'ask_kind.dart' as _ifj4t2lv;
import 'crew_member.dart' as _iqqdc614;
import 'crew_phase.dart' as _iah789t8;
import 'crew_task.dart' as _ix1l7jfn;
import 'crew_update.dart' as _iih3flop;
import 'entry.dart' as _iuhzk89o;
import 'entry_kind.dart' as _iv7v344g;
import 'gateway/gateway_event.dart' as _inlmkbxw;
import 'gateway/hub_command.dart' as _iptdqe6e;
import 'hub_problem.dart' as _ikpgk3dm;
import 'model_choice.dart' as _i73x2wfb;
import 'not_paired.dart' as _i0qzp4md;
import 'pc.dart' as _iuz8rjhe;
import 'plan_step.dart' as _iyjgmpcd;
export 'ask.dart';
export 'ask_answer.dart';
export 'ask_kind.dart';
export 'crew_member.dart';
export 'crew_phase.dart';
export 'crew_task.dart';
export 'crew_update.dart';
export 'entry.dart';
export 'entry_kind.dart';
export 'gateway/gateway_event.dart';
export 'gateway/hub_command.dart';
export 'hub_problem.dart';
export 'model_choice.dart';
export 'not_paired.dart';
export 'pc.dart';
export 'plan_step.dart';
export 'client.dart';

class Protocol extends _isc.SerializationManager
    implements _isc.ProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._().._registerHostProtocols();

  @override
  _isc.ProtocolDeserialization get deserializationMetadata =>
      _isc.ProtocolDeserialization.cached(
        this,
        types: const [
          _isc.getType<_ivemlpuu.Ask>,
          _isc.getType<_io5kinzi.AskAnswer>,
          _isc.getType<_ifj4t2lv.AskKind>,
          _isc.getType<_iqqdc614.CrewMember>,
          _isc.getType<_iah789t8.CrewPhase>,
          _isc.getType<_ix1l7jfn.CrewTask>,
          _isc.getType<_iih3flop.CrewUpdate>,
          _isc.getType<_iuhzk89o.Entry>,
          _isc.getType<_iv7v344g.EntryKind>,
          _isc.getType<_iptdqe6e.AnswerAsk>,
          _isc.getType<_inlmkbxw.AskClosed>,
          _isc.getType<_inlmkbxw.AskOpened>,
          _isc.getType<_inlmkbxw.CrewChanged>,
          _isc.getType<_inlmkbxw.EntryAdded>,
          _isc.getType<_inlmkbxw.GatewayHeartbeat>,
          _isc.getType<_inlmkbxw.GatewayHello>,
          _isc.getType<_inlmkbxw.PhaseChanged>,
          _isc.getType<_iptdqe6e.PickModel>,
          _isc.getType<_iptdqe6e.PickPermission>,
          _isc.getType<_iptdqe6e.SayToLead>,
          _isc.getType<_iptdqe6e.StopCrew>,
          _isc.getType<_ikpgk3dm.HubProblem>,
          _isc.getType<_i73x2wfb.ModelChoice>,
          _isc.getType<_i0qzp4md.NotPaired>,
          _isc.getType<_iuz8rjhe.Pc>,
          _isc.getType<_iyjgmpcd.PlanStep>,
          _isc.getType<_ivemlpuu.Ask?>,
          _isc.getType<_io5kinzi.AskAnswer?>,
          _isc.getType<_ifj4t2lv.AskKind?>,
          _isc.getType<_iqqdc614.CrewMember?>,
          _isc.getType<_iah789t8.CrewPhase?>,
          _isc.getType<_ix1l7jfn.CrewTask?>,
          _isc.getType<_iih3flop.CrewUpdate?>,
          _isc.getType<_iuhzk89o.Entry?>,
          _isc.getType<_iv7v344g.EntryKind?>,
          _isc.getType<_iptdqe6e.AnswerAsk?>,
          _isc.getType<_inlmkbxw.AskClosed?>,
          _isc.getType<_inlmkbxw.AskOpened?>,
          _isc.getType<_inlmkbxw.CrewChanged?>,
          _isc.getType<_inlmkbxw.EntryAdded?>,
          _isc.getType<_inlmkbxw.GatewayHeartbeat?>,
          _isc.getType<_inlmkbxw.GatewayHello?>,
          _isc.getType<_inlmkbxw.PhaseChanged?>,
          _isc.getType<_iptdqe6e.PickModel?>,
          _isc.getType<_iptdqe6e.PickPermission?>,
          _isc.getType<_iptdqe6e.SayToLead?>,
          _isc.getType<_iptdqe6e.StopCrew?>,
          _isc.getType<_ikpgk3dm.HubProblem?>,
          _isc.getType<_i73x2wfb.ModelChoice?>,
          _isc.getType<_i0qzp4md.NotPaired?>,
          _isc.getType<_iuz8rjhe.Pc?>,
          _isc.getType<_iyjgmpcd.PlanStep?>,
          _isc.getType<List<_iyjgmpcd.PlanStep>>,
          _isc.getType<List<_i73x2wfb.ModelChoice>>,
          _isc.getType<List<String>>,
          _isc.getType<List<_ix1l7jfn.CrewTask>>,
          _isc.getType<List<_iuhzk89o.Entry>>,
          _isc.getType<List<_ivemlpuu.Ask>>,
          _isc.getType<List<_iqqdc614.CrewMember>>,
          _isc.getType<List<_isrv4o0g.Pc>>,
        ],
        modules: const [
          _iaic.Protocol.new,
          _iacc.Protocol.new,
        ],
        classNames: const [
          'Ask',
          'AskAnswer',
          'AskKind',
          'CrewMember',
          'CrewPhase',
          'CrewTask',
          'CrewUpdate',
          'Entry',
          'EntryKind',
          'AnswerAsk',
          'AskClosed',
          'AskOpened',
          'CrewChanged',
          'EntryAdded',
          'GatewayHeartbeat',
          'GatewayHello',
          'PhaseChanged',
          'PickModel',
          'PickPermission',
          'SayToLead',
          'StopCrew',
          'HubProblem',
          'ModelChoice',
          'NotPaired',
          'Pc',
          'PlanStep',
        ],
      );

  static String? getClassNameFromObjectJson(dynamic data) =>
      _isc.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    final rawDataClassName = _isc.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _isc.DeserializationClassNameNotFoundException catch (_) {
        // If the className is not recognized (e.g., older client receiving
        // data with a new subtype), fall back to deserializing without the
        // className, using the expected type T.
      }
    }

    if (t == _ivemlpuu.Ask) {
      return _ivemlpuu.Ask.fromJson(data) as T;
    }
    if (t == _io5kinzi.AskAnswer) {
      return _io5kinzi.AskAnswer.fromJson(data) as T;
    }
    if (t == _ifj4t2lv.AskKind) {
      return _ifj4t2lv.AskKind.fromJson(data) as T;
    }
    if (t == _iqqdc614.CrewMember) {
      return _iqqdc614.CrewMember.fromJson(data) as T;
    }
    if (t == _iah789t8.CrewPhase) {
      return _iah789t8.CrewPhase.fromJson(data) as T;
    }
    if (t == _ix1l7jfn.CrewTask) {
      return _ix1l7jfn.CrewTask.fromJson(data) as T;
    }
    if (t == _iih3flop.CrewUpdate) {
      return _iih3flop.CrewUpdate.fromJson(data) as T;
    }
    if (t == _iuhzk89o.Entry) {
      return _iuhzk89o.Entry.fromJson(data) as T;
    }
    if (t == _iv7v344g.EntryKind) {
      return _iv7v344g.EntryKind.fromJson(data) as T;
    }
    if (t == _iptdqe6e.AnswerAsk) {
      return _iptdqe6e.AnswerAsk.fromJson(data) as T;
    }
    if (t == _inlmkbxw.AskClosed) {
      return _inlmkbxw.AskClosed.fromJson(data) as T;
    }
    if (t == _inlmkbxw.AskOpened) {
      return _inlmkbxw.AskOpened.fromJson(data) as T;
    }
    if (t == _inlmkbxw.CrewChanged) {
      return _inlmkbxw.CrewChanged.fromJson(data) as T;
    }
    if (t == _inlmkbxw.EntryAdded) {
      return _inlmkbxw.EntryAdded.fromJson(data) as T;
    }
    if (t == _inlmkbxw.GatewayHeartbeat) {
      return _inlmkbxw.GatewayHeartbeat.fromJson(data) as T;
    }
    if (t == _inlmkbxw.GatewayHello) {
      return _inlmkbxw.GatewayHello.fromJson(data) as T;
    }
    if (t == _inlmkbxw.PhaseChanged) {
      return _inlmkbxw.PhaseChanged.fromJson(data) as T;
    }
    if (t == _iptdqe6e.PickModel) {
      return _iptdqe6e.PickModel.fromJson(data) as T;
    }
    if (t == _iptdqe6e.PickPermission) {
      return _iptdqe6e.PickPermission.fromJson(data) as T;
    }
    if (t == _iptdqe6e.SayToLead) {
      return _iptdqe6e.SayToLead.fromJson(data) as T;
    }
    if (t == _iptdqe6e.StopCrew) {
      return _iptdqe6e.StopCrew.fromJson(data) as T;
    }
    if (t == _ikpgk3dm.HubProblem) {
      return _ikpgk3dm.HubProblem.fromJson(data) as T;
    }
    if (t == _i73x2wfb.ModelChoice) {
      return _i73x2wfb.ModelChoice.fromJson(data) as T;
    }
    if (t == _i0qzp4md.NotPaired) {
      return _i0qzp4md.NotPaired.fromJson(data) as T;
    }
    if (t == _iuz8rjhe.Pc) {
      return _iuz8rjhe.Pc.fromJson(data) as T;
    }
    if (t == _iyjgmpcd.PlanStep) {
      return _iyjgmpcd.PlanStep.fromJson(data) as T;
    }
    if (t == _isc.getType<_ivemlpuu.Ask?>()) {
      return (data != null ? _ivemlpuu.Ask.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_io5kinzi.AskAnswer?>()) {
      return (data != null ? _io5kinzi.AskAnswer.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ifj4t2lv.AskKind?>()) {
      return (data != null ? _ifj4t2lv.AskKind.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iqqdc614.CrewMember?>()) {
      return (data != null ? _iqqdc614.CrewMember.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iah789t8.CrewPhase?>()) {
      return (data != null ? _iah789t8.CrewPhase.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ix1l7jfn.CrewTask?>()) {
      return (data != null ? _ix1l7jfn.CrewTask.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iih3flop.CrewUpdate?>()) {
      return (data != null ? _iih3flop.CrewUpdate.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iuhzk89o.Entry?>()) {
      return (data != null ? _iuhzk89o.Entry.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iv7v344g.EntryKind?>()) {
      return (data != null ? _iv7v344g.EntryKind.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iptdqe6e.AnswerAsk?>()) {
      return (data != null ? _iptdqe6e.AnswerAsk.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_inlmkbxw.AskClosed?>()) {
      return (data != null ? _inlmkbxw.AskClosed.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_inlmkbxw.AskOpened?>()) {
      return (data != null ? _inlmkbxw.AskOpened.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_inlmkbxw.CrewChanged?>()) {
      return (data != null ? _inlmkbxw.CrewChanged.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_inlmkbxw.EntryAdded?>()) {
      return (data != null ? _inlmkbxw.EntryAdded.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_inlmkbxw.GatewayHeartbeat?>()) {
      return (data != null ? _inlmkbxw.GatewayHeartbeat.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_inlmkbxw.GatewayHello?>()) {
      return (data != null ? _inlmkbxw.GatewayHello.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_inlmkbxw.PhaseChanged?>()) {
      return (data != null ? _inlmkbxw.PhaseChanged.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iptdqe6e.PickModel?>()) {
      return (data != null ? _iptdqe6e.PickModel.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iptdqe6e.PickPermission?>()) {
      return (data != null ? _iptdqe6e.PickPermission.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iptdqe6e.SayToLead?>()) {
      return (data != null ? _iptdqe6e.SayToLead.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iptdqe6e.StopCrew?>()) {
      return (data != null ? _iptdqe6e.StopCrew.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ikpgk3dm.HubProblem?>()) {
      return (data != null ? _ikpgk3dm.HubProblem.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i73x2wfb.ModelChoice?>()) {
      return (data != null ? _i73x2wfb.ModelChoice.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i0qzp4md.NotPaired?>()) {
      return (data != null ? _i0qzp4md.NotPaired.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iuz8rjhe.Pc?>()) {
      return (data != null ? _iuz8rjhe.Pc.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iyjgmpcd.PlanStep?>()) {
      return (data != null ? _iyjgmpcd.PlanStep.fromJson(data) : null) as T;
    }
    if (t == List<_iyjgmpcd.PlanStep>) {
      return (data as List)
              .map((e) => deserialize<_iyjgmpcd.PlanStep>(e))
              .toList()
          as T;
    }
    if (t == List<_i73x2wfb.ModelChoice>) {
      return (data as List)
              .map((e) => deserialize<_i73x2wfb.ModelChoice>(e))
              .toList()
          as T;
    }
    if (t == List<String>) {
      return (data as List).map((e) => deserialize<String>(e)).toList() as T;
    }
    if (t == List<_ix1l7jfn.CrewTask>) {
      return (data as List)
              .map((e) => deserialize<_ix1l7jfn.CrewTask>(e))
              .toList()
          as T;
    }
    if (t == List<_iuhzk89o.Entry>) {
      return (data as List).map((e) => deserialize<_iuhzk89o.Entry>(e)).toList()
          as T;
    }
    if (t == List<_ivemlpuu.Ask>) {
      return (data as List).map((e) => deserialize<_ivemlpuu.Ask>(e)).toList()
          as T;
    }
    if (t == List<_iqqdc614.CrewMember>) {
      return (data as List)
              .map((e) => deserialize<_iqqdc614.CrewMember>(e))
              .toList()
          as T;
    }
    if (t == List<_isrv4o0g.Pc>) {
      return (data as List).map((e) => deserialize<_isrv4o0g.Pc>(e)).toList()
          as T;
    }
    final modules = deserializationMetadata.modulesForDeserialization(
      t,
      className: rawDataClassName,
    );
    for (final module in modules) {
      try {
        return module.deserialize<T>(data, t);
      } on _isc.DeserializationTypeNotFoundException catch (_) {}
    }

    return super.deserialize<T>(data, t);
  }

  static String? getClassNameForType(Type type) {
    return switch (type) {
      _ivemlpuu.Ask => 'Ask',
      _io5kinzi.AskAnswer => 'AskAnswer',
      _ifj4t2lv.AskKind => 'AskKind',
      _iqqdc614.CrewMember => 'CrewMember',
      _iah789t8.CrewPhase => 'CrewPhase',
      _ix1l7jfn.CrewTask => 'CrewTask',
      _iih3flop.CrewUpdate => 'CrewUpdate',
      _iuhzk89o.Entry => 'Entry',
      _iv7v344g.EntryKind => 'EntryKind',
      _iptdqe6e.AnswerAsk => 'AnswerAsk',
      _inlmkbxw.AskClosed => 'AskClosed',
      _inlmkbxw.AskOpened => 'AskOpened',
      _inlmkbxw.CrewChanged => 'CrewChanged',
      _inlmkbxw.EntryAdded => 'EntryAdded',
      _inlmkbxw.GatewayHeartbeat => 'GatewayHeartbeat',
      _inlmkbxw.GatewayHello => 'GatewayHello',
      _inlmkbxw.PhaseChanged => 'PhaseChanged',
      _iptdqe6e.PickModel => 'PickModel',
      _iptdqe6e.PickPermission => 'PickPermission',
      _iptdqe6e.SayToLead => 'SayToLead',
      _iptdqe6e.StopCrew => 'StopCrew',
      _ikpgk3dm.HubProblem => 'HubProblem',
      _i73x2wfb.ModelChoice => 'ModelChoice',
      _i0qzp4md.NotPaired => 'NotPaired',
      _iuz8rjhe.Pc => 'Pc',
      _iyjgmpcd.PlanStep => 'PlanStep',
      _ => null,
    };
  }

  @override
  String? getClassNameForObject(Object? data) {
    String? className = super.getClassNameForObject(data);
    if (className != null) return className;

    if (data is Map<String, dynamic> && data['__className__'] is String) {
      return (data['__className__'] as String).replaceFirst('heycrew.', '');
    }

    switch (data) {
      case _ivemlpuu.Ask():
        return 'Ask';
      case _io5kinzi.AskAnswer():
        return 'AskAnswer';
      case _ifj4t2lv.AskKind():
        return 'AskKind';
      case _iqqdc614.CrewMember():
        return 'CrewMember';
      case _iah789t8.CrewPhase():
        return 'CrewPhase';
      case _ix1l7jfn.CrewTask():
        return 'CrewTask';
      case _iih3flop.CrewUpdate():
        return 'CrewUpdate';
      case _iuhzk89o.Entry():
        return 'Entry';
      case _iv7v344g.EntryKind():
        return 'EntryKind';
      case _iptdqe6e.AnswerAsk():
        return 'AnswerAsk';
      case _inlmkbxw.AskClosed():
        return 'AskClosed';
      case _inlmkbxw.AskOpened():
        return 'AskOpened';
      case _inlmkbxw.CrewChanged():
        return 'CrewChanged';
      case _inlmkbxw.EntryAdded():
        return 'EntryAdded';
      case _inlmkbxw.GatewayHeartbeat():
        return 'GatewayHeartbeat';
      case _inlmkbxw.GatewayHello():
        return 'GatewayHello';
      case _inlmkbxw.PhaseChanged():
        return 'PhaseChanged';
      case _iptdqe6e.PickModel():
        return 'PickModel';
      case _iptdqe6e.PickPermission():
        return 'PickPermission';
      case _iptdqe6e.SayToLead():
        return 'SayToLead';
      case _iptdqe6e.StopCrew():
        return 'StopCrew';
      case _ikpgk3dm.HubProblem():
        return 'HubProblem';
      case _i73x2wfb.ModelChoice():
        return 'ModelChoice';
      case _i0qzp4md.NotPaired():
        return 'NotPaired';
      case _iuz8rjhe.Pc():
        return 'Pc';
      case _iyjgmpcd.PlanStep():
        return 'PlanStep';
    }
    className = _iaic.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_idp.$className';
    }
    className = _iacc.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_core.$className';
    }
    return null;
  }

  @override
  dynamic deserializeByClassName(Map<String, dynamic> data) {
    var dataClassName = data['className'];
    if (dataClassName is! String) {
      return super.deserializeByClassName(data);
    }
    if (dataClassName == 'Ask') {
      return deserialize<_ivemlpuu.Ask>(data['data']);
    }
    if (dataClassName == 'AskAnswer') {
      return deserialize<_io5kinzi.AskAnswer>(data['data']);
    }
    if (dataClassName == 'AskKind') {
      return deserialize<_ifj4t2lv.AskKind>(data['data']);
    }
    if (dataClassName == 'CrewMember') {
      return deserialize<_iqqdc614.CrewMember>(data['data']);
    }
    if (dataClassName == 'CrewPhase') {
      return deserialize<_iah789t8.CrewPhase>(data['data']);
    }
    if (dataClassName == 'CrewTask') {
      return deserialize<_ix1l7jfn.CrewTask>(data['data']);
    }
    if (dataClassName == 'CrewUpdate') {
      return deserialize<_iih3flop.CrewUpdate>(data['data']);
    }
    if (dataClassName == 'Entry') {
      return deserialize<_iuhzk89o.Entry>(data['data']);
    }
    if (dataClassName == 'EntryKind') {
      return deserialize<_iv7v344g.EntryKind>(data['data']);
    }
    if (dataClassName == 'AnswerAsk') {
      return deserialize<_iptdqe6e.AnswerAsk>(data['data']);
    }
    if (dataClassName == 'AskClosed') {
      return deserialize<_inlmkbxw.AskClosed>(data['data']);
    }
    if (dataClassName == 'AskOpened') {
      return deserialize<_inlmkbxw.AskOpened>(data['data']);
    }
    if (dataClassName == 'CrewChanged') {
      return deserialize<_inlmkbxw.CrewChanged>(data['data']);
    }
    if (dataClassName == 'EntryAdded') {
      return deserialize<_inlmkbxw.EntryAdded>(data['data']);
    }
    if (dataClassName == 'GatewayHeartbeat') {
      return deserialize<_inlmkbxw.GatewayHeartbeat>(data['data']);
    }
    if (dataClassName == 'GatewayHello') {
      return deserialize<_inlmkbxw.GatewayHello>(data['data']);
    }
    if (dataClassName == 'PhaseChanged') {
      return deserialize<_inlmkbxw.PhaseChanged>(data['data']);
    }
    if (dataClassName == 'PickModel') {
      return deserialize<_iptdqe6e.PickModel>(data['data']);
    }
    if (dataClassName == 'PickPermission') {
      return deserialize<_iptdqe6e.PickPermission>(data['data']);
    }
    if (dataClassName == 'SayToLead') {
      return deserialize<_iptdqe6e.SayToLead>(data['data']);
    }
    if (dataClassName == 'StopCrew') {
      return deserialize<_iptdqe6e.StopCrew>(data['data']);
    }
    if (dataClassName == 'HubProblem') {
      return deserialize<_ikpgk3dm.HubProblem>(data['data']);
    }
    if (dataClassName == 'ModelChoice') {
      return deserialize<_i73x2wfb.ModelChoice>(data['data']);
    }
    if (dataClassName == 'NotPaired') {
      return deserialize<_i0qzp4md.NotPaired>(data['data']);
    }
    if (dataClassName == 'Pc') {
      return deserialize<_iuz8rjhe.Pc>(data['data']);
    }
    if (dataClassName == 'PlanStep') {
      return deserialize<_iyjgmpcd.PlanStep>(data['data']);
    }
    if (dataClassName.startsWith('serverpod_auth_idp.')) {
      return _iaic.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(19),
      });
    }
    if (dataClassName.startsWith('serverpod_auth_core.')) {
      return _iacc.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(20),
      });
    }
    return super.deserializeByClassName(data);
  }

  void _registerHostProtocols() {
    _iaic.Protocol().registerHostProtocol('heycrew', this);
    _iacc.Protocol().registerHostProtocol('heycrew', this);
  }

  @override
  String getModuleName() => 'heycrew';

  /// Maps any `Record`s known to this [Protocol] to their JSON representation
  ///
  /// Throws in case the record type is not known.
  ///
  /// This method will return `null` (only) for `null` inputs.
  Map<String, dynamic>? mapRecordToJson(Record? record) {
    if (record == null) {
      return null;
    }
    try {
      return _iaic.Protocol().mapRecordToJson(record);
    } catch (_) {}
    try {
      return _iacc.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
