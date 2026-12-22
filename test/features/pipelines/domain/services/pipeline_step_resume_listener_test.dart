import 'package:cc_domain/core/domain/entities/agent_run_log.dart';
import 'package:cc_domain/core/domain/events/agent_events.dart';
import 'package:cc_domain/core/domain/events/domain_event_bus.dart';
import 'package:cc_domain/core/domain/repositories/agent_run_log_repository.dart';
import 'package:cc_domain/core/domain/value_objects/run_role.dart';
import 'package:cc_domain/features/dispatch/domain/value_objects/run_end_reason.dart';
import 'package:cc_domain/features/pipelines/domain/services/pipeline_engine.dart';
import 'package:cc_domain/features/pipelines/domain/services/pipeline_step_resume_listener.dart';
import 'package:flutter_test/flutter_test.dart';

class _FakeRunLogRepo implements AgentRunLogRepository {
  AgentRunLog? byIdReturn;
  List<AgentRunLog> forStepReturn = const [];

  @override
  Future<AgentRunLog?> getById(String workspaceId, String id) async =>
      byIdReturn;

  @override
  Future<List<AgentRunLog>> forPipelineStep(
    String workspaceId,
    String pipelineRunId,
    String pipelineStepId,
  ) async => forStepReturn;

  @override
  dynamic noSuchMethod(Invocation i) => super.noSuchMethod(i);
}

class _RecordingEngine implements PipelineEngine {
  final List<({String runId, String stepId})> resumes = [];

  @override
  Future<void> resumeStep({
    required String pipelineRunId,
    required String stepId,
  }) async {
    resumes.add((runId: pipelineRunId, stepId: stepId));
  }

  @override
  dynamic noSuchMethod(Invocation i) => super.noSuchMethod(i);
}

AgentRunLog _run({
  RunStatus status = RunStatus.completed,
  String id = 'run-1',
}) => AgentRunLog(
  id: id,
  workspaceId: 'ws-1',
  conversationId: 'chan-1',
  pipelineRunId: 'pr-1',
  pipelineStepId: 'step-1',
  startedAt: DateTime(2026, 1, 1),
  status: status,
);

void main() {
  late DomainEventBus bus;
  late _FakeRunLogRepo runLogs;
  late _RecordingEngine engine;
  late PipelineStepResumeListener listener;

  setUp(() {
    bus = DomainEventBus();
    runLogs = _FakeRunLogRepo();
    engine = _RecordingEngine();
    listener = PipelineStepResumeListener(
      eventBus: bus,
      runLogRepository: runLogs,
      engine: engine,
    )..start();
  });

  tearDown(() => listener.dispose());

  Future<void> complete(
    String runId, {
    String workspaceId = 'ws-1',
    RunEndReason endReason = RunEndReason.completed,
  }) async {
    bus.publish(
      AgentRunSettled(
        role: RunRole.agent,
        workspaceId: workspaceId,
        spaceId: null,
        conversationId: 'chan-1',
        runId: runId,
        status: RunStatus.completed,
        endReason: endReason,
        costMicros: 0,
        limitResetsAt: null,
        wakeIds: const [],
        requestedByUserId: null,
        wakeReason: null,
        occurredAt: DateTime.now(),
      ),
    );
    for (var i = 0; i < 8; i++) {
      await Future.microtask(() {});
    }
  }

  test('run not found → ignored', () async {
    runLogs.byIdReturn = null;
    await complete('run-1');
    expect(engine.resumes, isEmpty);
  });

  test('non-pipeline run → ignored', () async {
    runLogs.byIdReturn = AgentRunLog(
      id: 'run-1',
      workspaceId: 'ws-1',
      conversationId: 'chan-1',
      startedAt: DateTime(2026, 1, 1),
      status: RunStatus.completed,
    );
    await complete('run-1');
    expect(engine.resumes, isEmpty);
  });

  test('a pipeline run settles → asks the engine to resume its step', () async {
    runLogs.byIdReturn = _run();
    await complete('run-1');
    expect(engine.resumes, hasLength(1));
    expect(engine.resumes.single.runId, 'pr-1');
    expect(engine.resumes.single.stepId, 'step-1');
  });

  test(
    "a sibling still working is the engine's to judge → asks anyway",
    () async {
      // Whether the step may settle is decided once, in
      // `PipelineEngine.resumeStep`, for every caller (pipeline_goal_pursue_test
      // covers it); the listener only forwards.
      runLogs.byIdReturn = _run(id: 'run-1');
      runLogs.forStepReturn = [
        _run(id: 'run-1', status: RunStatus.completed),
        _run(id: 'run-2', status: RunStatus.running),
      ];
      await complete('run-1');
      expect(engine.resumes, hasLength(1));
    },
  );

  test("a server stop is not the step's outcome → ignored", () async {
    runLogs.byIdReturn = _run(status: RunStatus.error);
    await complete('run-1', endReason: RunEndReason.serverStopped);
    expect(engine.resumes, isEmpty);
  });
}
