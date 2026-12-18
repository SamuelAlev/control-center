import 'package:cc_domain/cc_domain.dart'
    show
        AuthException,
        NotFoundException,
        ValidationException,
        WorkspaceMismatchException;
import 'package:cc_domain/core/domain/entities/agent_run_log.dart';
import 'package:cc_domain/core/domain/repositories/agent_run_log_repository.dart';
import 'package:cc_domain/core/domain/value_objects/gated_role.dart';
import 'package:cc_domain/core/domain/value_objects/workspace_role.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_definition.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_input.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_run.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_run_status.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_step_run.dart';
import 'package:cc_domain/features/pipelines/domain/ports/pipeline_authoring_port.dart';
import 'package:cc_domain/features/pipelines/domain/ports/pipeline_engine_port.dart';
import 'package:cc_domain/features/pipelines/domain/repositories/pipeline_repository.dart';
import 'package:cc_domain/features/pipelines/domain/repositories/pipeline_run_repository.dart';
import 'package:cc_server_core/src/catalog/pr_data_gate.dart';
import 'package:cc_server_core/src/pipelines/pipeline_run_control_service.dart';
import 'package:test/test.dart';

final _t = DateTime.utc(2026);

PipelineRun _run(
  String id, {
  String pipelineId = 'release',
  String workspaceId = 'ws-1',
  PipelineRunStatus status = PipelineRunStatus.completed,
}) => PipelineRun(
  id: id,
  pipelineId: pipelineId,
  workspaceId: workspaceId,
  status: status,
  startedAt: _t,
);

void main() {
  late _Runs runs;
  late _Engine engine;
  late _RunLogs runLogs;
  late PipelineRunControlService service;

  setUp(() {
    runs = _Runs()
      ..rows.addAll({
        'done': _run('done'),
        'live': _run('live', status: PipelineRunStatus.running),
        'hidden': _run('hidden'),
        'foreign': _run('foreign', workspaceId: 'ws-2'),
      });
    engine = _Engine();
    runLogs = _RunLogs();
    service = PipelineRunControlService(
      runs: runs,
      runData: _Gate(),
      engine: () => engine,
      pipelines: _Pipelines(),
      runLogs: runLogs,
      roleOf: (workspaceId, userId) async => switch (userId) {
        'member' => WorkspaceRole.member,
        'viewer' => WorkspaceRole.viewer,
        _ => null,
      },
    );
  });

  test('a hidden or foreign run reads as missing to a tool', () async {
    // The two exceptions a tool reads as a missing target.
    for (final id in ['hidden', 'foreign', 'nope']) {
      await expectLater(
        service.runDetail(workspaceId: 'ws-1', userId: 'member', runId: id),
        throwsA(
          anyOf(isA<NotFoundException>(), isA<WorkspaceMismatchException>()),
        ),
        reason: id,
      );
    }
  });

  test("a person's own client keeps the gate's reason", () async {
    await expectLater(
      service.cancel(
        workspaceId: 'ws-1',
        userId: 'member',
        runId: 'hidden',
        gated: const GatedRole(WorkspaceRole.member),
      ),
      throwsA(isA<AuthException>()),
    );
    expect(engine.calls, isEmpty);
  });

  test('reads a run with its steps', () async {
    final detail = await service.runDetail(
      workspaceId: 'ws-1',
      userId: 'viewer',
      runId: 'done',
    );
    expect(detail.run.id, 'done');
    expect(detail.steps, isEmpty);
  });

  test('a viewer drives nothing; a non-member reads nothing', () async {
    await expectLater(
      service.cancel(workspaceId: 'ws-1', userId: 'viewer', runId: 'live'),
      throwsA(isA<AuthException>()),
    );
    await expectLater(
      service.runDetail(workspaceId: 'ws-1', userId: 'stranger', runId: 'done'),
      throwsA(isA<AuthException>()),
    );
    expect(engine.calls, isEmpty);
  });

  test('starts as the person, in the bound workspace', () async {
    final run = await service.start(
      workspaceId: 'ws-1',
      userId: 'member',
      pipelineId: 'release',
      triggerEventType: 'manual',
      triggerPayload: const {'version': '1.2'},
    );
    expect(run?.id, 'started');
    expect(engine.calls, ['start release ws-1 member manual']);
  });

  test('a start by hand without a required input is refused', () async {
    await expectLater(
      service.start(
        workspaceId: 'ws-1',
        userId: 'member',
        pipelineId: 'release',
        triggerEventType: 'manual',
        triggerPayload: const {'notes': 'x'},
      ),
      throwsA(
        isA<ValidationException>().having(
          (e) => e.message,
          'message',
          contains('version'),
        ),
      ),
    );
    expect(engine.calls, isEmpty);
    // An event brings its own payload, not the form's.
    await service.start(
      workspaceId: 'ws-1',
      userId: 'member',
      pipelineId: 'release',
      triggerEventType: 'PrMerged',
    );
    expect(engine.calls, hasLength(1));
  });

  test('a live run is not deleted', () async {
    await expectLater(
      service.deleteRun(workspaceId: 'ws-1', userId: 'member', runId: 'live'),
      throwsA(isA<ValidationException>()),
    );
    await service.deleteRun(
      workspaceId: 'ws-1',
      userId: 'member',
      runId: 'done',
    );
    expect(runs.rows.containsKey('done'), isFalse);
  });

  test('a pipeline does not start or retry itself from its own run', () async {
    runLogs.rows['log-1'] = AgentRunLog(
      id: 'log-1',
      agentId: 'agent-1',
      workspaceId: 'ws-1',
      startedAt: _t,
      status: RunStatus.running,
      pipelineRunId: 'live',
    );
    final selfModifying = throwsA(
      isA<AuthException>().having(
        (e) => e.code,
        'code',
        kSelfModifyingAutomationKind,
      ),
    );
    await expectLater(
      service.start(
        workspaceId: 'ws-1',
        userId: 'member',
        pipelineId: 'release',
        callerRunLogId: 'log-1',
      ),
      selfModifying,
    );
    await expectLater(
      service.retry(
        workspaceId: 'ws-1',
        userId: 'member',
        runId: 'done',
        callerRunLogId: 'log-1',
      ),
      selfModifying,
    );
    expect(engine.calls, isEmpty);
    // Another pipeline is fine.
    await service.start(
      workspaceId: 'ws-1',
      userId: 'member',
      pipelineId: 'other',
      callerRunLogId: 'log-1',
    );
    expect(engine.calls, hasLength(1));
  });
}

/// Hides the run `hidden` from everyone.
class _Gate implements PrDataGate {
  @override
  Future<void> requireRun(
    String workspaceId,
    String userId,
    PipelineRun run,
  ) async {
    if (run.id == 'hidden') {
      throw const AuthException('This pipeline run is about a hidden PR.');
    }
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _Runs implements PipelineRunRepository {
  final rows = <String, PipelineRun>{};

  @override
  Future<PipelineRun?> getRun(String id) async => rows[id];

  @override
  Future<List<PipelineStepRun>> stepRunsForPipeline(String runId) async =>
      const [];

  @override
  Future<void> deleteRun(String workspaceId, String runId) async =>
      rows.remove(runId);

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _Pipelines implements PipelineRepository {
  @override
  Future<PipelineDefinition?> getById(
    String workspaceId,
    String pipelineId,
  ) async => PipelineDefinition(
    pipelineId: pipelineId,
    workspaceId: workspaceId,
    name: pipelineId,
    inputs: [
      if (pipelineId == 'release')
        PipelineInput(key: 'version', required: true),
    ],
    steps: const [],
  );

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _Engine implements PipelineEnginePort {
  final calls = <String>[];

  @override
  Future<PipelineRun?> start(
    String pipelineId, {
    required String workspaceId,
    String? triggerEventType,
    Map<String, dynamic>? triggerPayload,
    String? dedupKey,
    String? parentPipelineRunId,
    String? parentStepId,
    bool dryRun = false,
    String? requestedByUserId,
  }) async {
    calls.add(
      'start $pipelineId $workspaceId $requestedByUserId $triggerEventType',
    );
    return _run('started', pipelineId: pipelineId);
  }

  @override
  Future<void> cancel(String workspaceId, String runId) async =>
      calls.add('cancel $runId');

  @override
  Future<void> retry(String workspaceId, String runId) async =>
      calls.add('retry $runId');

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
