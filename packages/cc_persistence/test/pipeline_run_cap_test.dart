import 'package:cc_domain/core/domain/events/domain_event_bus.dart';
import 'package:cc_domain/core/domain/repositories/agent_run_log_repository.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_definition.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_run.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_run_status.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_step_definition.dart';
import 'package:cc_domain/features/pipelines/domain/entities/step_kind.dart';
import 'package:cc_domain/features/pipelines/domain/entities/step_result.dart';
import 'package:cc_domain/features/pipelines/domain/entities/step_trigger.dart';
import 'package:cc_domain/features/pipelines/domain/ports/pipeline_budget_gate.dart';
import 'package:cc_domain/features/pipelines/domain/services/pipeline_body_registry.dart';
import 'package:cc_domain/features/pipelines/domain/services/pipeline_engine.dart';
import 'package:cc_domain/features/pipelines/domain/services/step_process_registry.dart';
import 'package:cc_persistence/cc_persistence.dart';
import 'package:drift/drift.dart' show Variable;
import 'package:test/test.dart';

import 'helpers/test_database.dart';

/// A pipeline's cost cap on the real database (contract §5.2): saved with
/// the pipeline, copied into each run at creation, read back with the run,
/// and moved only by the conditional raise.
void main() {
  late GlobalDatabase global;
  late WorkspaceDatabaseManager dbs;
  late PipelineRepositoryImpl pipelines;
  late PipelineRunRepositoryImpl runs;
  late PipelineEngine engine;
  late _Gate gate;
  late int afterRuns;

  setUp(() async {
    global = createTestGlobalDatabase();
    dbs = createTestWorkspaceDatabases(global: global);
    for (final ws in ['ws-1', 'ws-2']) {
      await seedTestWorkspace(global, dbs, ws);
    }
    pipelines = PipelineRepositoryImpl(dbs);
    runs = PipelineRunRepositoryImpl(dbs, WorkspaceRouteDao(global));
    gate = _Gate(runs);
    afterRuns = 0;
    final bodies = PipelineBodyRegistry()
      ..registerBody('pipeline.trigger', (_) async => StepResult.ok())
      ..registerBody('spend', (context) async {
        // What a dispatched agent's cost rollup does when it finishes.
        await runs.incrementCost(context.pipelineRunId, 3000000, 10);
        return StepResult.ok();
      })
      ..registerBody('after', (_) async {
        afterRuns++;
        return StepResult.ok();
      });
    engine = PipelineEngine(
      bodies: bodies,
      pipelines: pipelines,
      repository: runs,
      eventBus: DomainEventBus(),
      stepProcessRegistry: StepProcessRegistry(),
      agentRunLogRepository: _RunLogs(),
    )..registerBudgetGate(gate);
  });

  tearDown(() async {
    await dbs.closeAll();
    await global.close();
  });

  /// The write `WorkspacePipelineRunCapStore.raiseCap` (cc_server_core)
  /// makes: one conditional update of the cap column.
  Future<bool> raise(
    String workspaceId,
    String runId, {
    required int from,
    required int to,
  }) async {
    final db = dbs.of(workspaceId);
    final changed = await db.customUpdate(
      'UPDATE pipeline_runs SET max_cost_micros = ? '
      'WHERE id = ? AND workspace_id = ? AND max_cost_micros = ?',
      variables: [
        Variable.withInt(to),
        Variable.withString(runId),
        Variable.withString(workspaceId),
        Variable.withInt(from),
      ],
      updates: {db.pipelineRunsTable},
    );
    return changed == 1;
  }

  Future<PipelineRun> until(
    String runId,
    bool Function(PipelineRun run) condition, {
    required String reason,
  }) async {
    final deadline = DateTime.now().add(const Duration(seconds: 5));
    while (true) {
      final run = (await runs.getRun(runId))!;
      if (condition(run)) {
        return run;
      }
      if (DateTime.now().isAfter(deadline)) {
        fail(reason);
      }
      await Future<void>.delayed(const Duration(milliseconds: 5));
    }
  }

  test('a pipeline saved with a cap reads back with it, and a save without '
      'one clears it', () async {
    await pipelines.upsert(_definition('ws-1', cap: 2000000));
    expect((await pipelines.getById('ws-1', 'capped'))!.maxCostMicros, 2000000);
    expect(
      (await pipelines.forWorkspace('ws-1')).single.maxCostMicros,
      2000000,
    );

    await pipelines.upsert(_definition('ws-1'));
    expect((await pipelines.getById('ws-1', 'capped'))!.maxCostMicros, isNull);
  });

  test('a run carries the cap its pipeline had when it started; editing the '
      'pipeline later leaves it', () async {
    await pipelines.upsert(_definition('ws-1', cap: 9000000));
    final run = (await engine.start('capped', workspaceId: 'ws-1'))!;
    expect(run.maxCostMicros, 9000000);
    expect((await runs.getRun(run.id))!.maxCostMicros, 9000000);

    await pipelines.upsert(_definition('ws-1', cap: 1000000));
    final done = await until(
      run.id,
      (r) => r.isTerminal,
      reason: 'the run finishes under its cap',
    );
    expect(done.status, PipelineRunStatus.completed);
    expect(done.maxCostMicros, 9000000);
  });

  test('a run that reaches its cap is held, the raise is compare-and-set, '
      'and the raised run resumes', () async {
    await pipelines.upsert(_definition('ws-1', cap: 2000000));
    final run = (await engine.start('capped', workspaceId: 'ws-1'))!;

    final held = await until(
      run.id,
      (r) => r.status == PipelineRunStatus.suspended,
      reason: 'the run is held at its cap',
    );
    expect(
      held.state[kBudgetHoldStateKey],
      containsPair('cap_micros', 2000000),
    );
    expect(afterRuns, 0);
    expect(await engine.resumeHeld('ws-1', run.id), isFalse);

    // Another workspace's database does not hold the run.
    expect(await raise('ws-2', run.id, from: 2000000, to: 5000000), isFalse);
    expect(await raise('ws-1', run.id, from: 2000000, to: 5000000), isTrue);
    // A second person raising from the cap they saw loses.
    expect(await raise('ws-1', run.id, from: 2000000, to: 8000000), isFalse);
    expect((await runs.getRun(run.id))!.maxCostMicros, 5000000);

    expect(await engine.resumeHeld('ws-1', run.id), isTrue);
    final done = await until(
      run.id,
      (r) => r.isTerminal,
      reason: 'the raised run finishes',
    );
    expect(done.status, PipelineRunStatus.completed);
    expect(afterRuns, 1);
    // The engine's own writes of the run did not put the old cap back.
    expect(done.maxCostMicros, 5000000);
  });

  test('a lifecycle update from a snapshot read before a raise keeps the '
      'raised cap', () async {
    await pipelines.upsert(_definition('ws-1', cap: 2000000));
    final run = (await engine.start('capped', workspaceId: 'ws-1'))!;
    await until(
      run.id,
      (r) => r.status == PipelineRunStatus.suspended,
      reason: 'held',
    );
    final stale = (await runs.getRun(run.id))!;
    await raise('ws-1', run.id, from: 2000000, to: 4000000);

    await runs.updateRun(stale.copyWith(errorMessage: 'note'));

    expect((await runs.getRun(run.id))!.maxCostMicros, 4000000);
  });

  test('caps stay in their workspace', () async {
    await pipelines.upsert(_definition('ws-1', cap: 2000000));
    await pipelines.upsert(_definition('ws-2', cap: 7000000));

    expect((await pipelines.getById('ws-1', 'capped'))!.maxCostMicros, 2000000);
    expect((await pipelines.getById('ws-2', 'capped'))!.maxCostMicros, 7000000);
  });
}

PipelineDefinition _definition(String workspaceId, {int? cap}) =>
    PipelineDefinition(
      pipelineId: 'capped',
      workspaceId: workspaceId,
      name: 'Capped',
      // Built-in: trusted, so the fixture's step bodies skip the editor's
      // validation. The cap is stored the same way.
      isBuiltIn: true,
      maxCostMicros: cap,
      steps: [
        PipelineStepDefinition(
          id: 'trigger',
          kind: StepKind.trigger,
          bodyKey: 'pipeline.trigger',
        ),
        PipelineStepDefinition(
          id: 'spend',
          kind: StepKind.listen,
          bodyKey: 'spend',
          triggers: [
            const StepTrigger(sourceStepIds: ['trigger']),
          ],
        ),
        PipelineStepDefinition(
          id: 'after',
          kind: StepKind.listen,
          bodyKey: 'after',
          triggers: [
            const StepTrigger(sourceStepIds: ['spend']),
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
      ],
    );

/// Holds a run whose persisted spend reached its persisted cap, as the
/// server's `PipelineRunCapGate` does from `pipeline_runs`.
class _Gate implements PipelineBudgetGate {
  _Gate(this._runs);

  final PipelineRunRepositoryImpl _runs;

  @override
  Future<PipelineBudgetHold?> check(PipelineRun run) async {
    final stored = await _runs.getRun(run.id);
    final cap = stored?.maxCostMicros;
    if (stored == null || cap == null || stored.totalCostMicros < cap) {
      return null;
    }
    return PipelineBudgetHold(
      reason: kBudgetCapHoldReason,
      capMicros: cap,
      spentMicros: stored.totalCostMicros,
      heldAt: DateTime.now().toUtc(),
    );
  }

  @override
  Future<void> onHeld(PipelineRun run, PipelineBudgetHold hold) async {}
}

class _RunLogs implements AgentRunLogRepository {
  @override
  dynamic noSuchMethod(Invocation invocation) =>
      throw UnsupportedError('${invocation.memberName} not stubbed');
}
