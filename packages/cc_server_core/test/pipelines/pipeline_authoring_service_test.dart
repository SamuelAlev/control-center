import 'package:cc_domain/cc_domain.dart'
    show AuthException, NotFoundException, ValidationException;
import 'package:cc_domain/core/domain/entities/agent_run_log.dart';
import 'package:cc_domain/core/domain/repositories/agent_run_log_repository.dart';
import 'package:cc_domain/core/domain/value_objects/gated_role.dart';
import 'package:cc_domain/core/domain/value_objects/workspace_role.dart';
import 'package:cc_domain/features/pipelines/domain/builtin/builtin_pipeline_seeds.dart'
    show BuiltInBodyKeys;
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_definition.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_run.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_run_status.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_step_definition.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_trigger.dart';
import 'package:cc_domain/features/pipelines/domain/entities/step_kind.dart';
import 'package:cc_domain/features/pipelines/domain/ports/pipeline_authoring_port.dart';
import 'package:cc_domain/features/pipelines/domain/repositories/pipeline_repository.dart';
import 'package:cc_domain/features/pipelines/domain/repositories/pipeline_run_repository.dart';
import 'package:cc_domain/features/pipelines/domain/repositories/pipeline_trigger_repository.dart';
import 'package:cc_server_core/src/pipelines/pipeline_authoring_service.dart';
import 'package:test/test.dart';

final _t = DateTime.utc(2026);

PipelineDefinition _pipeline(
  String id,
  List<String> bodies, {
  String workspaceId = 'ws-1',
  bool enabled = true,
}) => PipelineDefinition(
  pipelineId: id,
  workspaceId: workspaceId,
  name: 'Pipeline $id',
  isEnabled: enabled,
  steps: [
    PipelineStepDefinition(
      id: 'trigger',
      kind: StepKind.trigger,
      bodyKey: BuiltInBodyKeys.trigger,
    ),
    for (final (i, body) in bodies.indexed)
      PipelineStepDefinition(id: 's$i', kind: StepKind.listen, bodyKey: body),
  ],
);

PipelineTrigger _trigger({
  String id = 't1',
  String pipelineId = 'inert',
  String eventType = 'TicketAssigned',
  bool enabled = true,
  String workspaceId = 'ws-1',
}) => PipelineTrigger(
  id: id,
  eventType: eventType,
  pipelineId: pipelineId,
  workspaceId: workspaceId,
  enabled: enabled,
);

/// The member, admin and viewer of ws-1; nobody else is a member.
const _roles = {
  'member': WorkspaceRole.member,
  'admin': WorkspaceRole.admin,
  'viewer': WorkspaceRole.viewer,
};

void main() {
  late _Pipelines pipelines;
  late _Triggers triggers;
  late _Runs runs;
  late _RunLogs runLogs;
  late PipelineAuthoringService service;

  setUp(() {
    pipelines = _Pipelines({
      'inert': _pipeline('inert', [BuiltInBodyKeys.humanGate]),
      'agent': _pipeline('agent', [BuiltInBodyKeys.promptAgent]),
      'shell': _pipeline('shell', [BuiltInBodyKeys.bashScript]),
      'foreign': _pipeline('foreign', const [], workspaceId: 'ws-2'),
    });
    triggers = _Triggers();
    runs = _Runs();
    runLogs = _RunLogs();
    service = PipelineAuthoringService(
      pipelines: pipelines,
      triggers: triggers,
      runs: runs,
      runLogs: runLogs,
      roleOf: (workspaceId, userId) async =>
          workspaceId == 'ws-1' ? _roles[userId] : null,
      mintToken: () => 'minted',
    );
  });

  group('membership, read at the call for an agent tool', () {
    test('a non-member reads nothing', () async {
      await expectLater(
        service.listPipelines(workspaceId: 'ws-1', userId: 'stranger'),
        throwsA(isA<AuthException>()),
      );
    });

    test('a viewer reads but saves nothing', () async {
      final entries = await service.listPipelines(
        workspaceId: 'ws-1',
        userId: 'viewer',
      );
      expect(entries.map((e) => e.pipeline.pipelineId), [
        'inert',
        'agent',
        'shell',
      ]);
      await expectLater(
        service.savePipeline(
          workspaceId: 'ws-1',
          userId: 'viewer',
          definition: _pipeline('new', [BuiltInBodyKeys.humanGate]),
        ),
        throwsA(isA<AuthException>()),
      );
      expect(pipelines.rows.containsKey('new'), isFalse);
    });

    test('a pipeline of another workspace reads as missing', () async {
      await expectLater(
        service.getPipeline(
          workspaceId: 'ws-1',
          userId: 'member',
          pipelineId: 'foreign',
        ),
        throwsA(isA<NotFoundException>()),
      );
    });
  });

  group('a tool save goes through the guard a person save does', () {
    test('a member may not save a shell pipeline', () async {
      await expectLater(
        service.savePipeline(
          workspaceId: 'ws-1',
          userId: 'member',
          definition: _pipeline('new', [BuiltInBodyKeys.bashScript]),
        ),
        throwsA(isA<AuthException>()),
      );
      expect(pipelines.rows.containsKey('new'), isFalse);
    });

    test(
      'a member may not add an agent step behind an armed trigger',
      () async {
        triggers.rows.add(_trigger());
        await expectLater(
          service.savePipeline(
            workspaceId: 'ws-1',
            userId: 'member',
            definition: _pipeline('inert', [
              BuiltInBodyKeys.humanGate,
              BuiltInBodyKeys.promptAgent,
            ]),
          ),
          throwsA(isA<AuthException>()),
        );
      },
    );

    test('a save returns the step diff and joins the armers', () async {
      triggers.rows.add(_trigger());
      final diff = await service.savePipeline(
        workspaceId: 'ws-1',
        userId: 'admin',
        definition: _pipeline('inert', [
          BuiltInBodyKeys.humanGate,
          BuiltInBodyKeys.promptAgent,
        ]),
      );
      expect(diff.created, isFalse);
      expect(diff.added.map((c) => c.stepId), ['s1']);
      expect(diff.removed, isEmpty);
      expect(triggers.rows.single.armedByUserIds, contains('admin'));
    });

    test('a definition of another workspace is never written', () async {
      await expectLater(
        service.savePipeline(
          workspaceId: 'ws-1',
          userId: 'admin',
          definition: _pipeline('x', const [], workspaceId: 'ws-2'),
        ),
        throwsA(anything),
      );
      expect(pipelines.rows.containsKey('x'), isFalse);
    });

    test('the demo refuses shell steps even for an admin', () async {
      final demo = PipelineAuthoringService(
        pipelines: pipelines,
        triggers: triggers,
        runs: runs,
        runLogs: runLogs,
        roleOf: (_, _) async => WorkspaceRole.admin,
        rejectBashNodes: true,
      );
      await expectLater(
        demo.savePipeline(
          workspaceId: 'ws-1',
          userId: 'admin',
          definition: _pipeline('new', [BuiltInBodyKeys.bashScript]),
        ),
        throwsA(isA<ValidationException>()),
      );
    });

    test('a dry run reports the refusal and writes nothing', () async {
      final report = await service.validatePipeline(
        workspaceId: 'ws-1',
        userId: 'member',
        definition: _pipeline('new', [BuiltInBodyKeys.bashScript]),
      );
      expect(report.ok, isFalse);
      expect(report.errors.first.message, contains('admin'));
      expect(report.diff.created, isTrue);
      expect(pipelines.rows.containsKey('new'), isFalse);
    });

    test('the op path uses the role the dispatcher resolved', () async {
      // A person's own call: the gated role, never a second lookup.
      await service.savePipeline(
        workspaceId: 'ws-1',
        userId: 'stranger',
        definition: _pipeline('new', [BuiltInBodyKeys.humanGate]),
        gated: const GatedRole(WorkspaceRole.member),
      );
      expect(pipelines.rows.containsKey('new'), isTrue);
    });
  });

  group('triggers', () {
    test('a member may not arm a trigger of an agent pipeline', () async {
      triggers.rows.add(_trigger(pipelineId: 'agent', enabled: false));
      await expectLater(
        service.setTriggerArmed(
          workspaceId: 'ws-1',
          userId: 'member',
          triggerId: 't1',
          armed: true,
        ),
        throwsA(isA<AuthException>()),
      );
      expect(triggers.rows.single.enabled, isFalse);
    });

    test('an admin arms it and is recorded as having armed it', () async {
      triggers.rows.add(_trigger(pipelineId: 'agent', enabled: false));
      final view = await service.setTriggerArmed(
        workspaceId: 'ws-1',
        userId: 'admin',
        triggerId: 't1',
        armed: true,
      );
      expect(view.armed, isTrue);
      expect(triggers.rows.single.armedByUserIds, {'admin'});
    });

    test(
      "a built-in's triggers are switched, never added or removed",
      () async {
        pipelines.rows['inert'] = pipelines.rows['inert']!.copyWith(
          isBuiltIn: true,
        );
        await expectLater(
          service.writeTrigger(
            workspaceId: 'ws-1',
            userId: 'admin',
            trigger: _trigger(),
            isNew: true,
          ),
          throwsA(isA<ValidationException>()),
        );
        expect(triggers.rows, isEmpty);

        triggers.rows.add(_trigger());
        await expectLater(
          service.deleteTrigger(
            workspaceId: 'ws-1',
            userId: 'admin',
            triggerId: 't1',
          ),
          throwsA(isA<ValidationException>()),
        );
        await service.setTriggerArmed(
          workspaceId: 'ws-1',
          userId: 'admin',
          triggerId: 't1',
          armed: false,
        );
        expect(triggers.rows.single.enabled, isFalse);
      },
    );

    test('a trigger an agent saves is stored disarmed', () async {
      final view = await service.saveTrigger(
        workspaceId: 'ws-1',
        userId: 'admin',
        trigger: _trigger(),
        isNew: true,
        disarmed: true,
      );
      expect(view.enabled, isFalse);
      expect(view.armed, isFalse);
      expect(triggers.rows.single.enabled, isFalse);
      expect(triggers.rows.single.armedByUserIds, isEmpty);
    });

    test(
      'a changed armed trigger is disarmed when an agent saves it',
      () async {
        triggers.rows.add(_trigger());
        await service.saveTrigger(
          workspaceId: 'ws-1',
          userId: 'member',
          trigger: _trigger(),
          isNew: false,
          disarmed: true,
        );
        expect(triggers.rows.single.enabled, isFalse);
      },
    );

    test('a second trigger for the same event is refused', () async {
      triggers.rows.add(_trigger());
      await expectLater(
        service.saveTrigger(
          workspaceId: 'ws-1',
          userId: 'admin',
          trigger: _trigger(id: 't2'),
          isNew: true,
        ),
        throwsA(isA<ValidationException>()),
      );
      expect(triggers.rows.single.id, 't1');
    });

    test('a webhook token is minted and never in the view', () async {
      final view = await service.saveTrigger(
        workspaceId: 'ws-1',
        userId: 'member',
        trigger: _trigger(eventType: PipelineTrigger.webhookEventType),
        isNew: true,
        disarmed: true,
      );
      expect(triggers.rows.single.webhookToken, 'minted');
      expect(view.hasWebhookToken, isTrue);
    });

    test('a trigger of another workspace reads as missing', () async {
      triggers.rows.add(_trigger(id: 'tx', workspaceId: 'ws-2'));
      await expectLater(
        service.deleteTrigger(
          workspaceId: 'ws-1',
          userId: 'admin',
          triggerId: 'tx',
        ),
        throwsA(isA<NotFoundException>()),
      );
      expect(triggers.rows, hasLength(1));
    });
  });

  group('a pipeline does not change itself', () {
    setUp(() {
      runs.rows['pr-1'] = PipelineRun(
        id: 'pr-1',
        pipelineId: 'inert',
        workspaceId: 'ws-1',
        status: PipelineRunStatus.running,
        startedAt: _t,
      );
      runLogs.rows['log-1'] = AgentRunLog(
        id: 'log-1',
        agentId: 'agent-1',
        workspaceId: 'ws-1',
        startedAt: _t,
        status: RunStatus.running,
        pipelineRunId: 'pr-1',
      );
    });

    Matcher selfModifying() => throwsA(
      isA<AuthException>().having(
        (e) => e.code,
        'code',
        kSelfModifyingAutomationKind,
      ),
    );

    test('its own run may not edit, enable or arm it', () async {
      await expectLater(
        service.savePipeline(
          workspaceId: 'ws-1',
          userId: 'admin',
          definition: _pipeline('inert', [BuiltInBodyKeys.humanGate]),
          callerRunLogId: 'log-1',
        ),
        selfModifying(),
      );
      pipelines.rows['inert'] = _pipeline('inert', [
        BuiltInBodyKeys.humanGate,
      ], enabled: false);
      await expectLater(
        service.setPipelineEnabled(
          workspaceId: 'ws-1',
          userId: 'admin',
          pipelineId: 'inert',
          enabled: true,
          callerRunLogId: 'log-1',
        ),
        selfModifying(),
      );
      triggers.rows.add(_trigger(enabled: false));
      await expectLater(
        service.setTriggerArmed(
          workspaceId: 'ws-1',
          userId: 'admin',
          triggerId: 't1',
          armed: true,
          callerRunLogId: 'log-1',
        ),
        selfModifying(),
      );
    });

    test('it may still disable itself and edit another pipeline', () async {
      expect(
        await service.setPipelineEnabled(
          workspaceId: 'ws-1',
          userId: 'admin',
          pipelineId: 'inert',
          enabled: false,
          callerRunLogId: 'log-1',
        ),
        isTrue,
      );
      await service.savePipeline(
        workspaceId: 'ws-1',
        userId: 'admin',
        definition: _pipeline('agent', [BuiltInBodyKeys.humanGate]),
        callerRunLogId: 'log-1',
      );
    });
  });

  group('deleting a pipeline', () {
    test('is refused for a built-in, which can only be switched off', () async {
      pipelines.rows['inert'] = pipelines.rows['inert']!.copyWith(
        isBuiltIn: true,
      );
      await expectLater(
        service.deletePipeline(
          workspaceId: 'ws-1',
          userId: 'admin',
          pipelineId: 'inert',
        ),
        throwsA(isA<ValidationException>()),
      );
      expect(pipelines.rows.containsKey('inert'), isTrue);
    });

    test('is refused while a run of it is in progress', () async {
      runs.active = 1;
      await expectLater(
        service.deletePipeline(
          workspaceId: 'ws-1',
          userId: 'admin',
          pipelineId: 'inert',
        ),
        throwsA(isA<ValidationException>()),
      );
      expect(pipelines.rows.containsKey('inert'), isTrue);
    });

    test('counts its triggers and runs for the card', () async {
      triggers.rows.add(_trigger());
      runs.rows['r1'] = PipelineRun(
        id: 'r1',
        pipelineId: 'inert',
        workspaceId: 'ws-1',
        status: PipelineRunStatus.completed,
        startedAt: _t,
      );
      final impact = await service.pipelineDeletionImpact(
        workspaceId: 'ws-1',
        userId: 'admin',
        pipelineId: 'inert',
      );
      expect(impact.name, 'Pipeline inert');
      expect(impact.triggers, 1);
      expect(impact.armedTriggers, 1);
      expect(impact.runs, 1);
      expect(impact.activeRuns, 0);
    });
  });
}

class _Pipelines implements PipelineRepository {
  _Pipelines(this.rows);
  final Map<String, PipelineDefinition> rows;

  @override
  Future<PipelineDefinition?> getById(
    String workspaceId,
    String pipelineId,
  ) async {
    final row = rows[pipelineId];
    return row?.workspaceId == workspaceId ? row : null;
  }

  @override
  Future<List<PipelineDefinition>> forWorkspace(String workspaceId) async => [
    for (final row in rows.values)
      if (row.workspaceId == workspaceId) row,
  ];

  @override
  Future<void> upsert(PipelineDefinition definition) async =>
      rows[definition.pipelineId] = definition;

  @override
  Future<int> deleteById(String workspaceId, String pipelineId) async =>
      rows[pipelineId]?.workspaceId == workspaceId &&
          rows.remove(pipelineId) != null
      ? 1
      : 0;

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _Triggers implements PipelineTriggerRepository {
  final List<PipelineTrigger> rows = [];

  @override
  Future<List<PipelineTrigger>> forWorkspace(String workspaceId) async =>
      rows.where((t) => t.workspaceId == workspaceId).toList();

  @override
  Future<PipelineTrigger?> getById(String workspaceId, String id) async =>
      rows.where((t) => t.id == id).firstOrNull;

  @override
  Future<void> insert(PipelineTrigger trigger) async => rows.add(trigger);

  @override
  Future<void> update(PipelineTrigger trigger) async {
    rows[rows.indexWhere((t) => t.id == trigger.id)] = trigger;
  }

  @override
  Future<void> deleteById(String workspaceId, String id) async =>
      rows.removeWhere((t) => t.id == id && t.workspaceId == workspaceId);

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _Runs implements PipelineRunRepository {
  final rows = <String, PipelineRun>{};
  int active = 0;

  @override
  Future<PipelineRun?> getRun(String id) async => rows[id];

  @override
  Stream<List<PipelineRun>> watchForWorkspace(String workspaceId) =>
      Stream.value([
        for (final r in rows.values)
          if (r.workspaceId == workspaceId) r,
      ]);

  @override
  Future<int> activeRunCountForPipeline({
    required String workspaceId,
    required String pipelineId,
  }) async => active;

  @override
  Future<PipelineRun?> nextQueuedRunForPipeline({
    required String workspaceId,
    required String pipelineId,
  }) async => null;

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _RunLogs implements AgentRunLogRepository {
  final rows = <String, AgentRunLog>{};

  @override
  Future<AgentRunLog?> getById(String workspaceId, String id) async =>
      rows[id]?.workspaceId == workspaceId ? rows[id] : null;

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}
