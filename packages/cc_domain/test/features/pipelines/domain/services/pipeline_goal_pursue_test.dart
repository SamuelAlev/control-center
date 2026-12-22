import 'dart:async';

import 'package:cc_domain/core/domain/entities/agent_run_log.dart';
import 'package:cc_domain/core/domain/events/agent_events.dart';
import 'package:cc_domain/core/domain/events/domain_event_bus.dart';
import 'package:cc_domain/core/domain/repositories/agent_run_log_repository.dart';
import 'package:cc_domain/core/domain/value_objects/mode.dart';
import 'package:cc_domain/core/domain/value_objects/run_role.dart';
import 'package:cc_domain/core/domain/value_objects/run_settings.dart';
import 'package:cc_domain/features/dispatch/domain/entities/agent_goal_run.dart';
import 'package:cc_domain/features/dispatch/domain/value_objects/agent_goal_status.dart';
import 'package:cc_domain/features/dispatch/domain/value_objects/goal_contract.dart';
import 'package:cc_domain/features/dispatch/domain/value_objects/run_end_reason.dart';
import 'package:cc_domain/features/messaging/domain/ports/messaging_port.dart';
import 'package:cc_domain/features/pipelines/domain/builtin/builtin_pipeline_seeds.dart'
    show BuiltInBodyKeys;
import 'package:cc_domain/features/pipelines/domain/builtin/goal_pursue_config.dart';
import 'package:cc_domain/features/pipelines/domain/builtin/goal_pursue_step.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_agent_spec.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_definition.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_node_config.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_run.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_run_status.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_step_definition.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_step_run.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_step_status.dart';
import 'package:cc_domain/features/pipelines/domain/entities/step_kind.dart';
import 'package:cc_domain/features/pipelines/domain/entities/step_result.dart';
import 'package:cc_domain/features/pipelines/domain/entities/step_trigger.dart';
import 'package:cc_domain/features/pipelines/domain/ports/goal_pursuit_port.dart';
import 'package:cc_domain/features/pipelines/domain/ports/pipeline_budget_gate.dart';
import 'package:cc_domain/features/pipelines/domain/repositories/pipeline_repository.dart';
import 'package:cc_domain/features/pipelines/domain/repositories/pipeline_run_repository.dart';
import 'package:cc_domain/features/pipelines/domain/services/pipeline_body_registry.dart';
import 'package:cc_domain/features/pipelines/domain/services/pipeline_engine.dart';
import 'package:cc_domain/features/pipelines/domain/services/pipeline_step_resume_listener.dart';
import 'package:cc_domain/features/pipelines/domain/services/pipeline_validator.dart';
import 'package:cc_domain/features/pipelines/domain/services/step_process_registry.dart';
import 'package:test/test.dart';

class _Runs implements PipelineRunRepository {
  final Map<String, PipelineRun> runs = {};
  final Map<String, PipelineStepRun> steps = {};

  @override
  Future<PipelineRun?> getRun(String id) async => runs[id];

  @override
  Future<void> insertRun(PipelineRun run) async => runs[run.id] = run;

  @override
  Future<void> updateRun(PipelineRun run) async => runs[run.id] = run;

  @override
  Future<void> updateRunState(String runId, Map<String, dynamic> state) async {
    final run = runs[runId];
    if (run != null) {
      runs[runId] = run.copyWith(state: state);
    }
  }

  @override
  Future<void> incrementCost(String runId, int micros, int tokens) async {
    final run = runs[runId];
    if (run != null) {
      runs[runId] = run.copyWith(totalCostMicros: run.totalCostMicros + micros);
    }
  }

  @override
  Future<List<PipelineStepRun>> stepRunsForPipeline(String id) async =>
      steps.values.where((s) => s.pipelineRunId == id).toList();

  @override
  Future<void> insertStepRun(PipelineStepRun stepRun) async =>
      steps[stepRun.id] = stepRun;

  @override
  Future<PipelineStepRun?> getStepRunById(String ws, String id) async =>
      steps[id];

  @override
  Future<void> updateStepRun(
    String workspaceId,
    String stepRunId, {
    PipelineStepStatus? status,
    String? inputJson,
    String? outputJson,
    String? spaceId,
    String? errorMessage,
    String? errorStackTrace,
    DateTime? finishedAt,
  }) async {
    final c = steps[stepRunId];
    if (c == null) {
      return;
    }
    steps[stepRunId] = PipelineStepRun(
      id: c.id,
      pipelineRunId: c.pipelineRunId,
      stepId: c.stepId,
      status: status ?? c.status,
      inputJson: inputJson ?? c.inputJson,
      outputJson: outputJson ?? c.outputJson,
      spaceId: spaceId ?? c.spaceId,
      errorMessage: errorMessage ?? c.errorMessage,
      attemptCount: c.attemptCount,
      startedAt: c.startedAt,
      finishedAt: finishedAt ?? c.finishedAt,
    );
  }

  @override
  Future<void> restartStepRun(
    String workspaceId,
    String stepRunId, {
    required DateTime startedAt,
  }) async {
    final c = steps[stepRunId]!;
    steps[stepRunId] = PipelineStepRun(
      id: c.id,
      pipelineRunId: c.pipelineRunId,
      stepId: c.stepId,
      status: PipelineStepStatus.running,
      inputJson: c.inputJson,
      spaceId: c.spaceId,
      attemptCount: c.attemptCount,
      startedAt: startedAt,
    );
  }

  @override
  Future<List<PipelineRun>> nonTerminalRuns() async =>
      runs.values.where((r) => !r.isTerminal).toList();

  @override
  Future<PipelineRun?> activeForDedupKey({
    required String pipelineId,
    required String workspaceId,
    required String dedupKey,
  }) async => null;

  @override
  Future<int> activeRunCountForPipeline({
    required String workspaceId,
    required String pipelineId,
  }) async => 0;

  @override
  Future<PipelineRun?> nextQueuedRunForPipeline({
    required String workspaceId,
    required String pipelineId,
  }) async => null;

  @override
  dynamic noSuchMethod(Invocation invocation) =>
      throw UnsupportedError('${invocation.memberName} not stubbed');
}

class _Pipelines implements PipelineRepository {
  final Map<String, PipelineDefinition> byId = {};

  @override
  Future<PipelineDefinition?> getById(String ws, String id) async =>
      byId['$ws/$id'];

  @override
  dynamic noSuchMethod(Invocation invocation) =>
      throw UnsupportedError('${invocation.memberName} not stubbed');
}

class _RunLogs implements AgentRunLogRepository {
  /// The agent runs of each pipeline step, by `runId/stepId`.
  final Map<String, List<AgentRunLog>> byStep = {};

  @override
  Future<List<AgentRunLog>> forPipelineStep(
    String workspaceId,
    String pipelineRunId,
    String pipelineStepId,
  ) async => [...?byStep['$pipelineRunId/$pipelineStepId']];

  @override
  Future<AgentRunLog?> getById(String workspaceId, String id) async => [
    for (final runs in byStep.values) ...runs,
  ].where((r) => r.id == id).firstOrNull;

  @override
  dynamic noSuchMethod(Invocation invocation) =>
      throw UnsupportedError('${invocation.memberName} not stubbed');
}

class _Messaging implements MessagingPort {
  final List<String> conversations = [];
  final List<
    ({RunSettings? settings, String? instructions, List<String>? skills})
  >
  opened = [];

  @override
  Future<bool> spaceExists(String workspaceId, String spaceId) async =>
      spaceId == 'space-1';

  @override
  Future<String?> createConversation({
    required String workspaceId,
    required String spaceId,
    required String title,
    required Mode mode,
    String? createdByPrincipalId,
    RunSettings? runSettings,
    String? instructions,
    List<String>? skills,
    bool reuseExisting = false,
  }) async {
    conversations.add(title);
    opened.add((
      settings: runSettings,
      instructions: instructions,
      skills: skills,
    ));
    return 'conv-1';
  }

  @override
  dynamic noSuchMethod(Invocation invocation) =>
      throw UnsupportedError('${invocation.memberName} not stubbed');
}

AgentGoalRun _goal(
  AgentGoalStatus status, {
  String? summary,
  String id = 'goal-1',
}) => AgentGoalRun(
  id: id,
  workspaceId: 'ws',
  spaceId: 'space-1',
  conversationId: 'conv-1',
  userText: 'Ship it',
  costCapMicros: 2000000,
  createdAt: DateTime.utc(2026, 11, 19),
  updatedAt: DateTime.utc(2026, 11, 19),
).copyWith(status: status, summary: summary);

class _Pursuits implements GoalPursuitPort {
  final List<Map<String, Object?>> started = [];
  final List<String> attached = [];
  AgentGoalRun? onAttach;

  @override
  Future<AgentGoalRun> startPursuit({
    required String workspaceId,
    required String spaceId,
    required String conversationId,
    required String objective,
    required GoalContract? contract,
    required int costCapMicros,
    required int? maxRuns,
    required DateTime? deadlineAt,
    required String? requestedByUserId,
    required String pipelineRunId,
    required String stepId,
  }) async {
    started.add({
      'workspaceId': workspaceId,
      'spaceId': spaceId,
      'conversationId': conversationId,
      'objective': objective,
      'costCapMicros': costCapMicros,
      'maxRuns': maxRuns,
      'requestedByUserId': requestedByUserId,
      'stepId': stepId,
      'pipelineRunId': pipelineRunId,
    });
    return _goal(AgentGoalStatus.active, id: 'goal-${started.length}');
  }

  @override
  Future<AgentGoalRun?> attach({
    required String workspaceId,
    required String goalId,
    required String pipelineRunId,
    required String stepId,
  }) async {
    attached.add(goalId);
    return onAttach;
  }
}

class _Gate implements PipelineBudgetGate {
  bool atCap = false;
  final List<PipelineBudgetHold> told = [];

  @override
  Future<PipelineBudgetHold?> check(PipelineRun run) async => atCap
      ? PipelineBudgetHold(
          reason: kBudgetCapHoldReason,
          capMicros: 100,
          spentMicros: 120,
          heldAt: DateTime.utc(2026, 11, 19),
        )
      : null;

  @override
  Future<void> onHeld(PipelineRun run, PipelineBudgetHold hold) async =>
      told.add(hold);
}

/// The Agent node the `pursue` step links.
const _builder = PipelineAgentSpec(
  label: 'Builder',
  prompt: 'You build features.',
  skills: ['implementation'],
  adapterId: 'cc-harness',
  modelId: 'm1',
  effort: 'high',
);

PipelineNodeConfig _pursueConfig({Map<String, Object?>? extras}) =>
    PipelineNodeConfig(
      agentRefs: const ['agent_builder'],
      prompt: 'Ship {{feature}}',
      outputKey: 'shipped',
      label: 'Ship',
      extras: extras ?? const {'spaceId': 'space-1', 'budgetMicros': 2000000},
    );

/// trigger → first → after → end, `first` being a `goal.pursue` step
/// unless [firstBody] names another body, and the Agent node it links.
PipelineDefinition _definition({String firstBody = kGoalPursueBodyKey}) =>
    PipelineDefinition(
      pipelineId: 'tpl',
      workspaceId: 'ws',
      name: 'Pursue',
      steps: [
        PipelineStepDefinition(
          id: 'trigger',
          kind: StepKind.trigger,
          bodyKey: 'pipeline.trigger',
        ),
        PipelineStepDefinition(
          id: 'pursue',
          kind: StepKind.listen,
          bodyKey: firstBody,
          triggers: [
            const StepTrigger(sourceStepIds: ['trigger']),
          ],
          config: _pursueConfig(),
        ),
        PipelineStepDefinition(
          id: 'after',
          kind: StepKind.listen,
          bodyKey: 'after',
          triggers: [
            const StepTrigger(sourceStepIds: ['pursue']),
          ],
        ),
        PipelineStepDefinition(
          id: 'end',
          kind: StepKind.terminal,
          bodyKey: '_terminal',
          triggers: [
            const StepTrigger(sourceStepIds: ['after']),
          ],
        ),
        PipelineStepDefinition(
          id: 'agent_builder',
          kind: StepKind.resource,
          bodyKey: BuiltInBodyKeys.agentDefine,
          config: const PipelineNodeConfig(label: 'Builder', agent: _builder),
        ),
      ],
    );

Future<void> _until(bool Function() condition, {String? reason}) async {
  final deadline = DateTime.now().add(const Duration(seconds: 5));
  while (!condition()) {
    if (DateTime.now().isAfter(deadline)) {
      fail(reason ?? 'condition not met');
    }
    await Future<void>.delayed(const Duration(milliseconds: 5));
  }
}

void main() {
  late _Runs runs;
  late _Pipelines pipelines;
  late PipelineBodyRegistry bodies;
  late PipelineEngine engine;
  late _Pursuits pursuits;
  late _Gate gate;
  late int afterRuns;
  late _Messaging messaging;
  late _RunLogs runLogs;
  late DomainEventBus bus;

  setUp(() {
    bus = DomainEventBus();
    runLogs = _RunLogs();
    runs = _Runs();
    pipelines = _Pipelines();
    bodies = PipelineBodyRegistry();
    pursuits = _Pursuits();
    gate = _Gate();
    afterRuns = 0;
    messaging = _Messaging();
    bodies
      ..registerBody('pipeline.trigger', (_) async => StepResult.ok())
      ..registerBody('after', (_) async {
        afterRuns++;
        return StepResult.ok();
      })
      ..registerBody(
        'spend',
        (_) async => StepResult.ok(mutatedState: {'spent': true}),
      );
    registerGoalPursueBody(
      bodies,
      pipelineRepository: pipelines,
      messagingPort: messaging,
      runRepository: runs,
      goals: pursuits,
    );
    engine = PipelineEngine(
      bodies: bodies,
      pipelines: pipelines,
      repository: runs,
      eventBus: bus,
      stepProcessRegistry: StepProcessRegistry(),
      agentRunLogRepository: runLogs,
    )..registerBudgetGate(gate);
  });

  PipelineStepRun? row(String runId, String stepId) => runs.steps.values
      .where((s) => s.pipelineRunId == runId && s.stepId == stepId)
      .firstOrNull;

  Future<PipelineRun> startSuspended() async {
    pipelines.byId['ws/tpl'] = _definition();
    final run = (await engine.start(
      'tpl',
      workspaceId: 'ws',
      triggerPayload: const {'feature': 'search'},
      requestedByUserId: 'user-1',
    ))!;
    await _until(
      () => runs.runs[run.id]!.state.containsKey(goalPursueStateKey('pursue')),
      reason: 'the step records its goal',
    );
    return run;
  }

  group('a resume asked while the step body still works', () {
    late Map<String, dynamic>? stateAfter;

    /// trigger → work (body [workBody], [outputKey]) → next → end.
    Future<PipelineRun> race({String? outputKey}) async {
      stateAfter = null;
      bodies.registerBody('read', (ctx) async {
        stateAfter = {...ctx.state};
        return StepResult.ok();
      });
      pipelines.byId['ws/race'] = PipelineDefinition(
        pipelineId: 'race',
        workspaceId: 'ws',
        name: 'Race',
        steps: [
          PipelineStepDefinition(
            id: 'trigger',
            kind: StepKind.trigger,
            bodyKey: 'pipeline.trigger',
          ),
          PipelineStepDefinition(
            id: 'work',
            kind: StepKind.listen,
            bodyKey: 'dispatch',
            triggers: [
              const StepTrigger(sourceStepIds: ['trigger']),
            ],
            config: PipelineNodeConfig(outputKey: outputKey),
          ),
          PipelineStepDefinition(
            id: 'next',
            kind: StepKind.listen,
            bodyKey: 'read',
            triggers: [
              const StepTrigger(sourceStepIds: ['work']),
            ],
          ),
          PipelineStepDefinition(
            id: 'end',
            kind: StepKind.terminal,
            bodyKey: '_terminal',
            triggers: [
              const StepTrigger(sourceStepIds: ['next']),
            ],
          ),
        ],
      );
      final run = (await engine.start('race', workspaceId: 'ws'))!;
      await _until(() => runs.runs[run.id]!.isTerminal, reason: 'run ends');
      return run;
    }

    test('a run that settled first: the step resumes after the body, its '
        'state merged first, with the outcome the run gave it', () async {
      bodies.registerBody('dispatch', (ctx) async {
        runLogs.byStep['${ctx.pipelineRunId}/work'] = [
          AgentRunLog(
            id: 'run-1',
            workspaceId: 'ws',
            startedAt: DateTime.now().add(const Duration(milliseconds: 1)),
            completedAt: DateTime.now(),
            status: RunStatus.completed,
            outputJson: const {'answer': 42},
          ),
        ];
        // Its settlement lands while the body is still working.
        await engine.resumeStep(
          pipelineRunId: ctx.pipelineRunId,
          stepId: 'work',
        );
        return StepResult.suspendUntilTasksComplete(
          const ['run-1'],
          mutatedState: {'dispatched': true},
        );
      });
      final run = await race(outputKey: 'result');
      expect(runs.runs[run.id]!.status, PipelineRunStatus.completed);
      expect(row(run.id, 'work')!.status, PipelineStepStatus.completed);
      expect(stateAfter?['dispatched'], isTrue);
      expect(stateAfter?['result'], {'answer': 42});
    });

    test('a resume with no agent run behind it (a ticket, an event) is not '
        'lost either', () async {
      bodies.registerBody('dispatch', (ctx) async {
        await engine.resumeStep(
          pipelineRunId: ctx.pipelineRunId,
          stepId: 'work',
        );
        return StepResult.suspendUntilTasksComplete(
          const ['ticket-1'],
          mutatedState: {'dispatched': true},
        );
      });
      final run = await race();
      expect(runs.runs[run.id]!.status, PipelineRunStatus.completed);
      expect(row(run.id, 'work')!.status, PipelineStepStatus.completed);
      expect(stateAfter?['dispatched'], isTrue);
    });
  });

  group('a step settles only once no run of its attempt works', () {
    late PipelineStepResumeListener listener;
    late Map<String, dynamic>? stateAfter;

    setUp(() {
      stateAfter = null;
      listener = PipelineStepResumeListener(
        eventBus: bus,
        runLogRepository: runLogs,
        engine: engine,
      )..start();
      bodies.registerBody('read', (ctx) async {
        stateAfter = {...ctx.state};
        return StepResult.ok();
      });
    });
    tearDown(() => listener.dispose());

    /// trigger → work (body `work`) → next → end, plus trigger → boom (body
    /// `boom`) when [withBoom].
    Future<PipelineRun> start({
      String? outputKey,
      int? timeoutMs,
      StepRetryPolicy? retryPolicy,
      bool withBoom = false,
    }) async {
      pipelines.byId['ws/gate'] = PipelineDefinition(
        pipelineId: 'gate',
        workspaceId: 'ws',
        name: 'Gate',
        steps: [
          PipelineStepDefinition(
            id: 'trigger',
            kind: StepKind.trigger,
            bodyKey: 'pipeline.trigger',
          ),
          PipelineStepDefinition(
            id: 'work',
            kind: StepKind.listen,
            bodyKey: 'work',
            triggers: [
              const StepTrigger(sourceStepIds: ['trigger']),
            ],
            config: PipelineNodeConfig(
              outputKey: outputKey,
              timeoutMs: timeoutMs,
              retryPolicy: retryPolicy,
            ),
          ),
          if (withBoom)
            PipelineStepDefinition(
              id: 'boom',
              kind: StepKind.listen,
              bodyKey: 'boom',
              triggers: [
                const StepTrigger(sourceStepIds: ['trigger']),
              ],
            ),
          PipelineStepDefinition(
            id: 'next',
            kind: StepKind.listen,
            bodyKey: 'read',
            triggers: [
              const StepTrigger(sourceStepIds: ['work']),
            ],
          ),
          PipelineStepDefinition(
            id: 'end',
            kind: StepKind.terminal,
            bodyKey: '_terminal',
            triggers: [
              const StepTrigger(sourceStepIds: ['next']),
            ],
          ),
        ],
      );
      return (await engine.start('gate', workspaceId: 'ws'))!;
    }

    List<AgentRunLog> runsOf(String pipelineRunId) =>
        runLogs.byStep['$pipelineRunId/work'] ??= [];

    /// Records a working agent run [id] of the step, started now.
    void dispatch(String pipelineRunId, String id) => runsOf(pipelineRunId).add(
      AgentRunLog(
        id: id,
        workspaceId: 'ws',
        pipelineRunId: pipelineRunId,
        pipelineStepId: 'work',
        startedAt: DateTime.now(),
        status: RunStatus.running,
      ),
    );

    /// Writes run [id]'s terminal row and then announces it, as
    /// `RunSettlement` does, and gives the listener time to act.
    Future<void> settle(
      String pipelineRunId,
      String id, {
      required RunStatus status,
      Map<String, dynamic>? output,
    }) async {
      final list = runsOf(pipelineRunId);
      final i = list.indexWhere((r) => r.id == id);
      list[i] = list[i].copyWith(
        status: status,
        completedAt: DateTime.now(),
        outputJson: output,
      );
      bus.publish(
        AgentRunSettled(
          role: RunRole.agent,
          workspaceId: 'ws',
          spaceId: null,
          conversationId: null,
          runId: id,
          status: status,
          endReason: status == RunStatus.completed
              ? RunEndReason.completed
              : RunEndReason.stoppedByUser,
          costMicros: 0,
          limitResetsAt: null,
          wakeIds: const [],
          requestedByUserId: null,
          wakeReason: null,
          occurredAt: DateTime.now(),
        ),
      );
      await Future<void>.delayed(const Duration(milliseconds: 30));
    }

    /// The step is still open on its live run: nothing was harvested and
    /// nothing downstream started.
    void expectHeld(PipelineRun run) {
      expect(row(run.id, 'work')!.status, PipelineStepStatus.running);
      expect(runs.runs[run.id]!.status, PipelineRunStatus.running);
      expect(stateAfter, isNull);
    }

    /// Settles the live run with a payload and expects the step to harvest
    /// it and the run to complete.
    Future<void> expectSettlesOn(
      PipelineRun run,
      String liveRunId, {
      String? outputKey,
    }) async {
      await settle(
        run.id,
        liveRunId,
        status: RunStatus.completed,
        output: const {'answer': 42},
      );
      await _until(
        () => runs.runs[run.id]!.status == PipelineRunStatus.completed,
        reason: 'the live run settles the step',
      );
      expect(row(run.id, 'work')!.status, PipelineStepStatus.completed);
      if (outputKey != null) {
        expect(stateAfter?[outputKey], {'answer': 42});
      }
    }

    for (final outputKey in [null, 'result']) {
      final shape = outputKey == null ? 'no output key' : 'an output key';

      test(
        'a node timeout with a retry policy, $shape: the abandoned '
        "attempt's late settlement does not settle the next attempt",
        () async {
          var attempt = 0;
          bodies.registerBody('work', (ctx) async {
            attempt++;
            if (attempt == 1) {
              dispatch(ctx.pipelineRunId, 'run-1');
              // Never returns: the node times out and the loop tries again on
              // the same row.
              return Completer<StepResult>().future;
            }
            // The abandoned body stops its run late, before this attempt has
            // dispatched its own: the resume is held for this body.
            await settle(ctx.pipelineRunId, 'run-1', status: RunStatus.error);
            dispatch(ctx.pipelineRunId, 'run-2');
            return StepResult.suspendUntilTasksComplete(const ['run-2']);
          });
          final run = await start(
            outputKey: outputKey,
            // Bounds only the first attempt, which never returns; the
            // second returns well inside it.
            timeoutMs: 300,
            retryPolicy: const StepRetryPolicy(
              maxAttempts: 2,
              initialDelayMs: 0,
            ),
          );
          await _until(
            () => runsOf(run.id).any((r) => r.id == 'run-2'),
            reason: 'the second attempt dispatches its run',
          );
          // The body has written its suspension and re-asked the held resume.
          await Future<void>.delayed(const Duration(milliseconds: 50));
          expectHeld(run);
          await expectSettlesOn(run, 'run-2', outputKey: outputKey);
        },
      );

      test("a retried run, $shape: a cancelled step's stop that settles "
          'after the retry does not settle its new attempt', () async {
        var workAttempt = 0;
        var boomAttempt = 0;
        bodies
          ..registerBody('work', (ctx) async {
            workAttempt++;
            if (workAttempt == 1) {
              dispatch(ctx.pipelineRunId, 'run-1');
              return StepResult.suspendUntilTasksComplete(const ['run-1']);
            }
            // The first attempt's run, stopped when the run failed, settles
            // only now, before this attempt has dispatched its own.
            await settle(ctx.pipelineRunId, 'run-1', status: RunStatus.error);
            dispatch(ctx.pipelineRunId, 'run-2');
            return StepResult.suspendUntilTasksComplete(const ['run-2']);
          })
          ..registerBody('boom', (ctx) async {
            boomAttempt++;
            if (boomAttempt > 1) {
              return StepResult.ok();
            }
            await _until(() => runsOf(ctx.pipelineRunId).isNotEmpty);
            await Future<void>.delayed(const Duration(milliseconds: 20));
            return StepResult.failed('boom');
          });
        final run = await start(outputKey: outputKey, withBoom: true);
        await _until(
          () => runs.runs[run.id]!.status == PipelineRunStatus.failed,
          reason: 'the sibling fails the run',
        );
        expect(row(run.id, 'work')!.status, PipelineStepStatus.cancelled);
        // The retry restamps the row after the first run started.
        await Future<void>.delayed(const Duration(milliseconds: 5));
        await engine.retry('ws', run.id);
        await _until(
          () => runsOf(run.id).any((r) => r.id == 'run-2'),
          reason: 'the retried step dispatches its run',
        );
        await Future<void>.delayed(const Duration(milliseconds: 50));
        expectHeld(run);
        await expectSettlesOn(run, 'run-2', outputKey: outputKey);
      });
    }

    test('a fan-out settles once every run of the attempt has', () async {
      bodies.registerBody('work', (ctx) async {
        dispatch(ctx.pipelineRunId, 'run-a');
        dispatch(ctx.pipelineRunId, 'run-b');
        return StepResult.suspendUntilTasksComplete(const ['run-a', 'run-b']);
      });
      final run = await start(outputKey: 'result');
      await _until(
        () => row(run.id, 'work')?.status == PipelineStepStatus.running,
      );
      await Future<void>.delayed(const Duration(milliseconds: 30));
      await settle(
        run.id,
        'run-a',
        status: RunStatus.completed,
        output: const {'answer': 1},
      );
      expectHeld(run);
      await expectSettlesOn(run, 'run-b');
      expect(stateAfter?['result'], [
        {'answer': 42},
        {'answer': 1},
      ]);
    });
  });

  group('goal.pursue', () {
    test('starts a goal with the step config and suspends', () async {
      final run = await startSuspended();
      final start = pursuits.started.single;
      expect(start['objective'], 'Ship search');
      expect(start['costCapMicros'], 2000000);
      expect(start['spaceId'], 'space-1');
      expect(start['conversationId'], 'conv-1');
      expect(start['requestedByUserId'], 'user-1');
      // The goal's conversation is opened as the linked Agent node.
      final opened = messaging.opened.single;
      expect(opened.instructions, 'You build features.');
      expect(opened.skills, ['implementation']);
      expect(
        opened.settings,
        RunSettings(adapterId: 'cc-harness', modelId: 'm1', effort: 'high'),
      );
      expect(runs.runs[run.id]!.state[goalPursueStateKey('pursue')], 'goal-1');
      expect(row(run.id, 'pursue')!.status, PipelineStepStatus.running);
      expect(row(run.id, 'after'), isNull);
    });

    test(
      'a completed goal completes the step with summary and verdict',
      () async {
        final run = await startSuspended();
        final settled = await engine.settleSuspendedStep(
          workspaceId: 'ws',
          pipelineRunId: run.id,
          stepId: 'pursue',
          result: (step) => goalPursueSettlement(
            _goal(AgentGoalStatus.completed, summary: 'shipped'),
            step,
          ),
        );
        expect(settled, isTrue);
        await _until(() => runs.runs[run.id]!.isTerminal);
        expect(runs.runs[run.id]!.status, PipelineRunStatus.completed);
        expect(runs.runs[run.id]!.state['shipped'], {
          'summary': 'shipped',
          'verdict': null,
        });
        expect(afterRuns, 1);
      },
    );

    for (final status in [
      AgentGoalStatus.failed,
      AgentGoalStatus.cancelled,
      AgentGoalStatus.budgetExhausted,
    ]) {
      test('a ${status.wire} goal fails the step', () async {
        final run = await startSuspended();
        await engine.settleSuspendedStep(
          workspaceId: 'ws',
          pipelineRunId: run.id,
          stepId: 'pursue',
          result: (_) => goalPursueOutcome(
            _goal(status, summary: 'gave up'),
            stepId: 'pursue',
            outputKey: 'shipped',
          ),
        );
        await _until(() => runs.runs[run.id]!.isTerminal);
        expect(runs.runs[run.id]!.status, PipelineRunStatus.failed);
        expect(row(run.id, 'pursue')!.status, PipelineStepStatus.failed);
        expect(
          row(run.id, 'pursue')!.errorMessage,
          contains('the goal ended ${status.wire}: gave up'),
        );
        expect(afterRuns, 0);
      });
    }

    test('a goal waiting on a person (needsReview) keeps it suspended', () {
      final outcome = goalPursueOutcome(
        _goal(AgentGoalStatus.paused),
        stepId: 'pursue',
        outputKey: 'shipped',
      );
      expect(outcome.isSuspended, isTrue);
      expect(outcome.mutatedState, {goalPursueStateKey('pursue'): 'goal-1'});
    });

    test('settling in another workspace changes nothing', () async {
      final run = await startSuspended();
      final settled = await engine.settleSuspendedStep(
        workspaceId: 'ws-other',
        pipelineRunId: run.id,
        stepId: 'pursue',
        result: (_) => StepResult.ok(),
      );
      expect(settled, isFalse);
      expect(row(run.id, 'pursue')!.status, PipelineStepStatus.running);
    });

    test(
      'after a restart, a goal that finished meanwhile completes the step',
      () async {
        final run = await startSuspended();
        pursuits.onAttach = _goal(AgentGoalStatus.completed, summary: 'done');
        await engine.resumeAll();
        await _until(() => runs.runs[run.id]!.isTerminal);
        expect(pursuits.attached, ['goal-1']);
        expect(pursuits.started, hasLength(1), reason: 'no second goal');
        expect(runs.runs[run.id]!.status, PipelineRunStatus.completed);
      },
    );

    test('after a restart, a goal still running keeps the step waiting, '
        'and its settlement completes it', () async {
      final run = await startSuspended();
      pursuits.onAttach = _goal(AgentGoalStatus.active);
      await engine.resumeAll();
      await _until(() => pursuits.attached.isNotEmpty);
      expect(pursuits.started, hasLength(1));
      expect(runs.runs[run.id]!.isTerminal, isFalse);
      await engine.settleSuspendedStep(
        workspaceId: 'ws',
        pipelineRunId: run.id,
        stepId: 'pursue',
        result: (_) => goalPursueOutcome(
          _goal(AgentGoalStatus.completed, summary: 'ok'),
          stepId: 'pursue',
          outputKey: 'shipped',
        ),
      );
      await _until(() => runs.runs[run.id]!.isTerminal);
      expect(runs.runs[run.id]!.status, PipelineRunStatus.completed);
    });

    for (final status in [
      AgentGoalStatus.failed,
      AgentGoalStatus.cancelled,
      AgentGoalStatus.budgetExhausted,
    ]) {
      test('a retry after the goal ended ${status.wire} starts a second goal '
          'on the same run and step', () async {
        final run = await startSuspended();
        // The run failed around its goal (a sibling failed, the run was
        // cancelled): the server cancelled the goal, and the step failed.
        await engine.settleSuspendedStep(
          workspaceId: 'ws',
          pipelineRunId: run.id,
          stepId: 'pursue',
          result: (_) => goalPursueOutcome(
            _goal(status),
            stepId: 'pursue',
            outputKey: 'shipped',
          ),
        );
        await _until(() => runs.runs[run.id]!.isTerminal);
        pursuits.onAttach = _goal(status);

        await engine.retry('ws', run.id);
        await _until(
          () => pursuits.started.length == 2,
          reason: 'the retry starts a new goal',
        );
        await _until(
          () =>
              runs.runs[run.id]!.state[goalPursueStateKey('pursue')] ==
              'goal-2',
          reason: "the new goal's id replaces the old one",
        );
        expect(pursuits.attached, ['goal-1']);
        final second = pursuits.started.last;
        expect(second['pipelineRunId'], run.id);
        expect(second['stepId'], 'pursue');
        expect(row(run.id, 'pursue')!.status, PipelineStepStatus.running);
        expect(runs.runs[run.id]!.isTerminal, isFalse);
      });
    }

    test('a goal that is gone on re-attach fails the step', () async {
      final run = await startSuspended();
      pursuits.onAttach = null;
      await engine.resumeAll();
      await _until(() => runs.runs[run.id]!.isTerminal);
      expect(
        row(run.id, 'pursue')!.errorMessage,
        contains('the goal this step started is gone'),
      );
    });
  });

  group('configuration', () {
    test('a valid config has no errors and parses', () {
      final config = _pursueConfig(
        extras: const {
          'budgetMicros': 5000000,
          'maxRuns': 10,
          'deadlineHours': 48,
          'contract': {
            'criteria': ['the tests pass'],
          },
        },
      );
      expect(GoalPursueConfig.errorsOf(config), isEmpty);
      final parsed = GoalPursueConfig.parse(config);
      expect(parsed.budgetMicros, 5000000);
      expect(parsed.maxRuns, 10);
      expect(parsed.deadlineHours, 48);
      expect(parsed.contract!.criteria, ['the tests pass']);
    });

    test('names every problem', () {
      final errors = GoalPursueConfig.errorsOf(
        const PipelineNodeConfig(
          extras: {'maxRuns': 0, 'deadlineHours': 'soon', 'contract': 7},
        ),
      );
      expect(errors, hasLength(6));
      expect(errors.join('\n'), contains('prompt'));
      expect(errors.join('\n'), contains('outputKey'));
      expect(errors.join('\n'), contains('extras.budgetMicros'));
      expect(errors.join('\n'), contains('extras.maxRuns'));
      expect(errors.join('\n'), contains('extras.deadlineHours'));
      expect(errors.join('\n'), contains('contract'));
      expect(
        () => GoalPursueConfig.parse(PipelineNodeConfig.empty),
        throwsFormatException,
      );
    });

    test('the validator refuses a bad goal.pursue step at save time', () {
      final def = _definition();
      final broken = PipelineDefinition(
        pipelineId: def.pipelineId,
        workspaceId: def.workspaceId,
        name: def.name,
        steps: [
          for (final s in def.steps)
            s.id == 'pursue'
                ? PipelineStepDefinition(
                    id: s.id,
                    kind: s.kind,
                    bodyKey: s.bodyKey,
                    triggers: s.triggers,
                    config: const PipelineNodeConfig(
                      agentRefs: ['agent_builder'],
                      prompt: 'Ship',
                      outputKey: 'shipped',
                      extras: {'spaceId': 'space-1'},
                    ),
                  )
                : s,
        ],
      );
      const validator = PipelineValidator();
      expect(
        validator
            .validate(def)
            .where(
              (i) =>
                  i.stepId == 'pursue' &&
                  i.severity == PipelineIssueSeverity.error,
            )
            .map((i) => i.message),
        isEmpty,
      );
      expect(
        validator
            .validate(broken)
            .map((i) => i.message)
            .where((m) => m.contains('budgetMicros')),
        isNotEmpty,
      );
    });
  });

  group('the run\'s cost cap', () {
    test(
      'holds the remaining steps, tells once, and resumes when raised',
      () async {
        pipelines.byId['ws/tpl'] = _definition(firstBody: 'spend');
        // A fresh run held from its first dispatch.
        gate.atCap = true;
        final held = (await engine.start('tpl', workspaceId: 'ws'))!;
        await _until(
          () => runs.runs[held.id]!.status == PipelineRunStatus.suspended,
          reason: 'the run is held',
        );
        expect(
          runs.runs[held.id]!.state[kBudgetHoldStateKey],
          containsPair('reason', kBudgetCapHoldReason),
        );
        expect(row(held.id, 'pursue'), isNull, reason: 'nothing dispatched');
        // Asked again (a pursued goal's next segment): still held, told once.
        expect(await engine.holdIfOverBudget('ws', held.id), isTrue);
        expect(gate.told, hasLength(1));
        // Still at the cap: no resume.
        expect(await engine.resumeHeld('ws', held.id), isFalse);
        // Another workspace cannot resume it.
        gate.atCap = false;
        expect(await engine.resumeHeld('ws-other', held.id), isFalse);

        expect(await engine.resumeHeld('ws', held.id), isTrue);
        await _until(() => runs.runs[held.id]!.isTerminal);
        expect(runs.runs[held.id]!.status, PipelineRunStatus.completed);
        expect(
          runs.runs[held.id]!.state.containsKey(kBudgetHoldStateKey),
          isFalse,
        );
        expect(gate.told, hasLength(1));
      },
    );

    test('an Agent node is never run and the run still completes', () async {
      pipelines.byId['ws/tpl'] = _definition(firstBody: 'spend');
      final run = (await engine.start('tpl', workspaceId: 'ws'))!;
      await _until(() => runs.runs[run.id]!.isTerminal);
      expect(runs.runs[run.id]!.status, PipelineRunStatus.completed);
      expect(row(run.id, 'pursue')!.status, PipelineStepStatus.completed);
      expect(afterRuns, 1);
      expect(row(run.id, 'agent_builder'), isNull);
    });

    test('a hold between steps stops the next one', () async {
      bodies.registerBody('spend-then-cap', (_) async {
        gate.atCap = true;
        return StepResult.ok();
      });
      pipelines.byId['ws/tpl'] = _definition(firstBody: 'spend-then-cap');
      final run = (await engine.start('tpl', workspaceId: 'ws'))!;
      await _until(
        () => runs.runs[run.id]!.status == PipelineRunStatus.suspended,
      );
      expect(row(run.id, 'pursue')!.status, PipelineStepStatus.completed);
      expect(row(run.id, 'after'), isNull);
      expect(afterRuns, 0);
      expect(gate.told, hasLength(1));
      gate.atCap = false;
      expect(await engine.resumeHeld('ws', run.id), isTrue);
      await _until(() => runs.runs[run.id]!.isTerminal);
      expect(afterRuns, 1);
    });
  });
}
