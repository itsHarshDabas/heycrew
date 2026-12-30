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
import 'package:heycrew_server/src/generated/pc.dart' as _ixf69jvv;
import 'package:serverpod/protocol.dart' as _isp;
import 'package:serverpod/serverpod.dart' as _is;
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart'
    as _iacs;
import 'package:serverpod_auth_idp_server/serverpod_auth_idp_server.dart'
    as _iais;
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
import 'pairing.dart' as _iuznffjc;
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
export 'pairing.dart';
export 'pc.dart';
export 'plan_step.dart';

class Protocol extends _is.DatabaseSerializationManager
    implements _is.DatabaseProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._().._registerHostProtocols();

  @override
  _is.ProtocolDeserialization get deserializationMetadata =>
      _is.ProtocolDeserialization.cached(
        this,
        types: const [
          _is.getType<_ivemlpuu.Ask>,
          _is.getType<_io5kinzi.AskAnswer>,
          _is.getType<_ifj4t2lv.AskKind>,
          _is.getType<_iqqdc614.CrewMember>,
          _is.getType<_iah789t8.CrewPhase>,
          _is.getType<_ix1l7jfn.CrewTask>,
          _is.getType<_iih3flop.CrewUpdate>,
          _is.getType<_iuhzk89o.Entry>,
          _is.getType<_iv7v344g.EntryKind>,
          _is.getType<_iptdqe6e.AnswerAsk>,
          _is.getType<_inlmkbxw.AskClosed>,
          _is.getType<_inlmkbxw.AskOpened>,
          _is.getType<_inlmkbxw.CrewChanged>,
          _is.getType<_inlmkbxw.EntryAdded>,
          _is.getType<_inlmkbxw.GatewayHeartbeat>,
          _is.getType<_inlmkbxw.GatewayHello>,
          _is.getType<_inlmkbxw.PhaseChanged>,
          _is.getType<_iptdqe6e.PickModel>,
          _is.getType<_iptdqe6e.PickPermission>,
          _is.getType<_iptdqe6e.SayToLead>,
          _is.getType<_iptdqe6e.StopCrew>,
          _is.getType<_ikpgk3dm.HubProblem>,
          _is.getType<_i73x2wfb.ModelChoice>,
          _is.getType<_i0qzp4md.NotPaired>,
          _is.getType<_iuznffjc.Pairing>,
          _is.getType<_iuz8rjhe.Pc>,
          _is.getType<_iyjgmpcd.PlanStep>,
          _is.getType<_ivemlpuu.Ask?>,
          _is.getType<_io5kinzi.AskAnswer?>,
          _is.getType<_ifj4t2lv.AskKind?>,
          _is.getType<_iqqdc614.CrewMember?>,
          _is.getType<_iah789t8.CrewPhase?>,
          _is.getType<_ix1l7jfn.CrewTask?>,
          _is.getType<_iih3flop.CrewUpdate?>,
          _is.getType<_iuhzk89o.Entry?>,
          _is.getType<_iv7v344g.EntryKind?>,
          _is.getType<_iptdqe6e.AnswerAsk?>,
          _is.getType<_inlmkbxw.AskClosed?>,
          _is.getType<_inlmkbxw.AskOpened?>,
          _is.getType<_inlmkbxw.CrewChanged?>,
          _is.getType<_inlmkbxw.EntryAdded?>,
          _is.getType<_inlmkbxw.GatewayHeartbeat?>,
          _is.getType<_inlmkbxw.GatewayHello?>,
          _is.getType<_inlmkbxw.PhaseChanged?>,
          _is.getType<_iptdqe6e.PickModel?>,
          _is.getType<_iptdqe6e.PickPermission?>,
          _is.getType<_iptdqe6e.SayToLead?>,
          _is.getType<_iptdqe6e.StopCrew?>,
          _is.getType<_ikpgk3dm.HubProblem?>,
          _is.getType<_i73x2wfb.ModelChoice?>,
          _is.getType<_i0qzp4md.NotPaired?>,
          _is.getType<_iuznffjc.Pairing?>,
          _is.getType<_iuz8rjhe.Pc?>,
          _is.getType<_iyjgmpcd.PlanStep?>,
          _is.getType<List<_iyjgmpcd.PlanStep>>,
          _is.getType<List<_i73x2wfb.ModelChoice>>,
          _is.getType<List<String>>,
          _is.getType<List<_ix1l7jfn.CrewTask>>,
          _is.getType<List<_iuhzk89o.Entry>>,
          _is.getType<List<_ivemlpuu.Ask>>,
          _is.getType<List<_iqqdc614.CrewMember>>,
          _is.getType<List<_ixf69jvv.Pc>>,
        ],
        modules: const [
          _iais.Protocol.new,
          _iacs.Protocol.new,
          _isp.Protocol.new,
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
          'Pairing',
          'Pc',
          'PlanStep',
        ],
      );

  static List<_isp.TableDefinition> get targetTableDefinitions => [
    ..._ownTableDefinitions,
    ..._iais.Protocol().getOwnTableDefinitions(),
    ..._iacs.Protocol().getOwnTableDefinitions(),
    ..._isp.Protocol.targetTableDefinitions,
  ];

  static List<_isp.TableDefinition> get _ownTableDefinitions => [
    _isp.TableDefinition(
      name: 'ask',
      dartName: 'Ask',
      schema: 'public',
      module: 'heycrew',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'random_v7',
        ),
        _isp.ColumnDefinition(
          name: 'pcId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'taskId',
          columnType: _isp.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _isp.ColumnDefinition(
          name: 'key',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'at',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
        _isp.ColumnDefinition(
          name: 'expiresAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'kind',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:AskKind',
        ),
        _isp.ColumnDefinition(
          name: 'role',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'title',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'what',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
          columnDefault: '\'\'',
        ),
        _isp.ColumnDefinition(
          name: 'cut',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _isp.ColumnDefinition(
          name: 'steps',
          columnType: _isp.ColumnType.json,
          isNullable: false,
          dartType: 'List<protocol:PlanStep>',
        ),
        _isp.ColumnDefinition(
          name: 'folder',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
          columnDefault: '\'\'',
        ),
        _isp.ColumnDefinition(
          name: 'answer',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'protocol:AskAnswer?',
        ),
        _isp.ColumnDefinition(
          name: 'answeredAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'onPc',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'ask_fk_0',
          columns: ['pcId'],
          referenceTable: 'pc',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'ask_pc_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'pcId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'at',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'ask_key_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'pcId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'key',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'crew_task',
      dartName: 'CrewTask',
      schema: 'public',
      module: 'heycrew',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'random_v7',
        ),
        _isp.ColumnDefinition(
          name: 'pcId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'title',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'startedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
        _isp.ColumnDefinition(
          name: 'endedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'done',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'crew_task_fk_0',
          columns: ['pcId'],
          referenceTable: 'pc',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'crew_task_pc_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'pcId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'startedAt',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'entry',
      dartName: 'Entry',
      schema: 'public',
      module: 'heycrew',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'random_v7',
        ),
        _isp.ColumnDefinition(
          name: 'pcId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'taskId',
          columnType: _isp.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _isp.ColumnDefinition(
          name: 'at',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
        _isp.ColumnDefinition(
          name: 'kind',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:EntryKind',
        ),
        _isp.ColumnDefinition(
          name: 'role',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
          columnDefault: '\'\'',
        ),
        _isp.ColumnDefinition(
          name: 'toRole',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'text',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'entry_fk_0',
          columns: ['pcId'],
          referenceTable: 'pc',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'entry_pc_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'pcId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'at',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'pairing',
      dartName: 'Pairing',
      schema: 'public',
      module: 'heycrew',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'code',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'secretHash',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'pcName',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'expiresAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'pairing__code__unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'code',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'pairing__secretHash__unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'secretHash',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'pc',
      dartName: 'Pc',
      schema: 'public',
      module: 'heycrew',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'random_v7',
        ),
        _isp.ColumnDefinition(
          name: 'ownerId',
          columnType: _isp.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _isp.ColumnDefinition(
          name: 'secretHash',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'name',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'demo',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _isp.ColumnDefinition(
          name: 'online',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _isp.ColumnDefinition(
          name: 'lastSeen',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
        _isp.ColumnDefinition(
          name: 'phase',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:CrewPhase',
        ),
        _isp.ColumnDefinition(
          name: 'role',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'line',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
          columnDefault: '\'\'',
        ),
        _isp.ColumnDefinition(
          name: 'crew',
          columnType: _isp.ColumnType.json,
          isNullable: false,
          dartType: 'List<protocol:CrewMember>',
        ),
        _isp.ColumnDefinition(
          name: 'taskId',
          columnType: _isp.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'pc_owner_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'ownerId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'pc_secret_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'secretHash',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
  ];

  static String? getClassNameFromObjectJson(dynamic data) =>
      _is.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    final rawDataClassName = _is.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _is.DeserializationClassNameNotFoundException catch (_) {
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
    if (t == _iuznffjc.Pairing) {
      return _iuznffjc.Pairing.fromJson(data) as T;
    }
    if (t == _iuz8rjhe.Pc) {
      return _iuz8rjhe.Pc.fromJson(data) as T;
    }
    if (t == _iyjgmpcd.PlanStep) {
      return _iyjgmpcd.PlanStep.fromJson(data) as T;
    }
    if (t == _is.getType<_ivemlpuu.Ask?>()) {
      return (data != null ? _ivemlpuu.Ask.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_io5kinzi.AskAnswer?>()) {
      return (data != null ? _io5kinzi.AskAnswer.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ifj4t2lv.AskKind?>()) {
      return (data != null ? _ifj4t2lv.AskKind.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iqqdc614.CrewMember?>()) {
      return (data != null ? _iqqdc614.CrewMember.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iah789t8.CrewPhase?>()) {
      return (data != null ? _iah789t8.CrewPhase.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ix1l7jfn.CrewTask?>()) {
      return (data != null ? _ix1l7jfn.CrewTask.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iih3flop.CrewUpdate?>()) {
      return (data != null ? _iih3flop.CrewUpdate.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iuhzk89o.Entry?>()) {
      return (data != null ? _iuhzk89o.Entry.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iv7v344g.EntryKind?>()) {
      return (data != null ? _iv7v344g.EntryKind.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iptdqe6e.AnswerAsk?>()) {
      return (data != null ? _iptdqe6e.AnswerAsk.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_inlmkbxw.AskClosed?>()) {
      return (data != null ? _inlmkbxw.AskClosed.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_inlmkbxw.AskOpened?>()) {
      return (data != null ? _inlmkbxw.AskOpened.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_inlmkbxw.CrewChanged?>()) {
      return (data != null ? _inlmkbxw.CrewChanged.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_inlmkbxw.EntryAdded?>()) {
      return (data != null ? _inlmkbxw.EntryAdded.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_inlmkbxw.GatewayHeartbeat?>()) {
      return (data != null ? _inlmkbxw.GatewayHeartbeat.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_inlmkbxw.GatewayHello?>()) {
      return (data != null ? _inlmkbxw.GatewayHello.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_inlmkbxw.PhaseChanged?>()) {
      return (data != null ? _inlmkbxw.PhaseChanged.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iptdqe6e.PickModel?>()) {
      return (data != null ? _iptdqe6e.PickModel.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iptdqe6e.PickPermission?>()) {
      return (data != null ? _iptdqe6e.PickPermission.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iptdqe6e.SayToLead?>()) {
      return (data != null ? _iptdqe6e.SayToLead.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iptdqe6e.StopCrew?>()) {
      return (data != null ? _iptdqe6e.StopCrew.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ikpgk3dm.HubProblem?>()) {
      return (data != null ? _ikpgk3dm.HubProblem.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i73x2wfb.ModelChoice?>()) {
      return (data != null ? _i73x2wfb.ModelChoice.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i0qzp4md.NotPaired?>()) {
      return (data != null ? _i0qzp4md.NotPaired.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iuznffjc.Pairing?>()) {
      return (data != null ? _iuznffjc.Pairing.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iuz8rjhe.Pc?>()) {
      return (data != null ? _iuz8rjhe.Pc.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iyjgmpcd.PlanStep?>()) {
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
    if (t == List<_ixf69jvv.Pc>) {
      return (data as List).map((e) => deserialize<_ixf69jvv.Pc>(e)).toList()
          as T;
    }
    final modules = deserializationMetadata.modulesForDeserialization(
      t,
      className: rawDataClassName,
    );
    for (final module in modules) {
      try {
        return module.deserialize<T>(data, t);
      } on _is.DeserializationTypeNotFoundException catch (_) {}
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
      _iuznffjc.Pairing => 'Pairing',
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
      case _iuznffjc.Pairing():
        return 'Pairing';
      case _iuz8rjhe.Pc():
        return 'Pc';
      case _iyjgmpcd.PlanStep():
        return 'PlanStep';
    }
    className = _iais.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_idp.$className';
    }
    className = _iacs.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_core.$className';
    }
    className = _isp.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.') ? className : 'serverpod.$className';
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
    if (dataClassName == 'Pairing') {
      return deserialize<_iuznffjc.Pairing>(data['data']);
    }
    if (dataClassName == 'Pc') {
      return deserialize<_iuz8rjhe.Pc>(data['data']);
    }
    if (dataClassName == 'PlanStep') {
      return deserialize<_iyjgmpcd.PlanStep>(data['data']);
    }
    if (dataClassName.startsWith('serverpod_auth_idp.')) {
      return _iais.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(19),
      });
    }
    if (dataClassName.startsWith('serverpod_auth_core.')) {
      return _iacs.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(20),
      });
    }
    if (dataClassName.startsWith('serverpod.')) {
      return _isp.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(10),
      });
    }
    return super.deserializeByClassName(data);
  }

  void _registerHostProtocols() {
    _iais.Protocol().registerHostProtocol('heycrew', this);
    _iacs.Protocol().registerHostProtocol('heycrew', this);
  }

  @override
  _is.Table? getTableForType(Type t) {
    {
      var table = _iais.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    {
      var table = _iacs.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    {
      var table = _isp.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    switch (t) {
      case _ivemlpuu.Ask:
        return _ivemlpuu.Ask.t;
      case _ix1l7jfn.CrewTask:
        return _ix1l7jfn.CrewTask.t;
      case _iuhzk89o.Entry:
        return _iuhzk89o.Entry.t;
      case _iuznffjc.Pairing:
        return _iuznffjc.Pairing.t;
      case _iuz8rjhe.Pc:
        return _iuz8rjhe.Pc.t;
    }
    return null;
  }

  @override
  List<_isp.TableDefinition> getTargetTableDefinitions() =>
      targetTableDefinitions;

  @override
  List<_isp.TableDefinition> getOwnTableDefinitions() => _ownTableDefinitions;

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
      return _iais.Protocol().mapRecordToJson(record);
    } catch (_) {}
    try {
      return _iacs.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
