import 'dart:async';

import 'package:cc_domain/features/pipelines/domain/entities/pipeline_definition.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_run.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_run_status.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_step_definition.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_step_run.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_step_status.dart';
import 'package:cc_domain/features/pipelines/domain/entities/step_kind.dart';
import 'package:cc_persistence/cc_persistence.dart';
import 'package:test/test.dart';

import 'helpers/seed_parents.dart';
import 'helpers/test_database.dart';

PipelineRun _makeRun({
  String id = 'run-1',
  String pipelineId = 'tpl-1',
  String workspaceId = 'ws-1',
  PipelineRunStatus status = PipelineRunStatus.pending,
  Map<String, dynamic>? state,
  String? dedupKey,
  DateTime? startedAt,
  DateTime? finishedAt,
  String? errorMessage,
  String? errorStackTrace,
  int totalCostMicros = 0,
  int totalTokens = 0,
  bool dryRun = false,
  bool isProjection = false,
  String? triggerEventType,
}) {
  return PipelineRun(
    id: id,
    pipelineId: pipelineId,
    workspaceId: workspaceId,
    status: status,
    state: state,
    dedupKey: dedupKey,
    triggerEventType: triggerEventType,
    startedAt: startedAt ?? DateTime(2025, 6, 1),
    finishedAt: finishedAt,
    errorMessage: errorMessage,
    errorStackTrace: errorStackTrace,
    totalCostMicros: totalCostMicros,
    totalTokens: totalTokens,
    dryRun: dryRun,
    isProjection: isProjection,
  );
}

PipelineStepRun _makeStepRun({
  String id = 'step-1',
  String pipelineRunId = 'run-1',
  String stepId = 'step-def-1',
  PipelineStepStatus status = PipelineStepStatus.pending,
  String? inputJson,
  String? outputJson,
  String? errorMessage,
  int attemptCount = 0,
  DateTime? startedAt,
  DateTime? finishedAt,
}) {
  return PipelineStepRun(
    id: id,
    pipelineRunId: pipelineRunId,
    stepId: stepId,
    status: status,
    inputJson: inputJson,
    outputJson: outputJson,
    errorMessage: errorMessage,
    attemptCount: attemptCount,
    startedAt: startedAt ?? DateTime(2025, 6, 1),
    finishedAt: finishedAt,
  );
}

/// Counts how often a run id is resolved against `global.db`, so the route
/// cache can be pinned by behaviour rather than by inspecting a private field.
class _CountingRouteDao extends WorkspaceRouteDao {
  _CountingRouteDao(super.db);

  int resolves = 0;

  @override
  Future<String?> resolve(WorkspaceRouteKind kind, String keyHash) {
    resolves++;
    return super.resolve(kind, keyHash);
  }
}

void main() {
  late GlobalDatabase global;
  late WorkspaceDatabaseManager dbs;
  late PipelineRunRepositoryImpl repo;
  late _CountingRouteDao routes;

  setUp(() async {
    global = createTestGlobalDatabase();
    dbs = createTestWorkspaceDatabases(global: global);
    for (final ws in ['ws', 'ws-1', 'ws-2']) {
      await seedTestWorkspace(global, dbs, ws);
    }
    // The route DAO is global: a run id must resolve to its workspace before
    // any workspace file is opened (deep links, worker callbacks).
    routes = _CountingRouteDao(global);
    repo = PipelineRunRepositoryImpl(dbs, routes);
    await seedSpace(dbs.of('ws-1'), 'space-9');
  });

  tearDown(() async {
    await dbs.closeAll();
    await global.close();
  });

  // ── CRUD: PipelineRun ──────────────────────────────────────────────

  group('PipelineRun CRUD', () {
    test('the pinned graph round-trips and survives updates', () async {
      final graph = PipelineDefinition(
        pipelineId: 'tpl-1',
        workspaceId: 'ws-1',
        name: 'Pinned',
        version: 4,
        steps: [
          PipelineStepDefinition(
            id: 'trigger',
            kind: StepKind.trigger,
            bodyKey: 'pipeline.trigger',
          ),
        ],
      );
      final run = PipelineRun(
        id: 'run-1',
        pipelineId: 'tpl-1',
        workspaceId: 'ws-1',
        status: PipelineRunStatus.running,
        startedAt: DateTime(2025, 6, 1),
        pipelineVersion: 4,
        pipelineSnapshot: graph,
      );
      await repo.insertRun(run);
      expect((await repo.getRun('run-1'))!.pipelineSnapshot, graph);

      // An update from a run object that lost its snapshot must not erase it.
      final bare = PipelineRun(
        id: 'run-1',
        pipelineId: 'tpl-1',
        workspaceId: 'ws-1',
        status: PipelineRunStatus.completed,
        startedAt: DateTime(2025, 6, 1),
      );
      await repo.updateRun(bare);
      final after = await repo.getRun('run-1');
      expect(after!.status, PipelineRunStatus.completed);
      expect(after.pipelineSnapshot, graph);
    });

    test('insertRun and getRun round-trip', () async {
      final run = _makeRun(
        state: {'key': 'value'},
        dedupKey: 'dedup-1',
        errorMessage: 'err',
        errorStackTrace: 'stack',
        totalCostMicros: 500,
        totalTokens: 1000,
      );
      await repo.insertRun(run);

      final fetched = await repo.getRun('run-1');
      expect(fetched, isNotNull);
      expect(fetched!.id, 'run-1');
      expect(fetched.pipelineId, 'tpl-1');
      expect(fetched.workspaceId, 'ws-1');
      expect(fetched.status, PipelineRunStatus.pending);
      expect(fetched.state, {'key': 'value'});
      expect(fetched.dedupKey, 'dedup-1');
      expect(fetched.errorMessage, 'err');
      expect(fetched.errorStackTrace, 'stack');
      expect(fetched.totalCostMicros, 500);
      expect(fetched.totalTokens, 1000);
    });

    test('getRun returns null for nonexistent id', () async {
      final fetched = await repo.getRun('nonexistent');
      expect(fetched, isNull);
    });

    test('missing route refuses all id-only mutations', () async {
      await repo.insertRun(_makeRun());
      await routes.remove(WorkspaceRouteKind.pipelineRun, 'run-1');
      // The original repository cached this run at insertion; even a cached
      // route must not mask deletion from the authoritative global index.
      final caller = repo;
      await expectLater(
        caller.updateRunState('run-1', {'lost': true}),
        throwsStateError,
      );
      await expectLater(caller.incrementCost('run-1', 4, 10), throwsStateError);
      await expectLater(caller.insertStepRun(_makeStepRun()), throwsStateError);
      expect(
        (await dbs.of('ws-1').pipelineRunDao.getRun('run-1'))!
            .run
            .totalCostMicros,
        0,
      );
      expect(
        await dbs.of('ws-1').pipelineRunDao.stepRunsForPipeline('run-1'),
        isEmpty,
      );
    });

    test(
      'a rerun records its attempt without losing the original start',
      () async {
        final run = _makeRun(startedAt: DateTime(2025, 6, 1, 9));
        await repo.insertRun(run);
        expect(
          (await repo.getRun('run-1'))!.attemptStartedAt,
          isNull,
          reason: 'a run on its first attempt has nothing to disambiguate',
        );

        final rerunAt = DateTime(2025, 6, 1, 17, 45);
        await repo.updateRun(
          run.copyWith(
            status: PipelineRunStatus.running,
            attemptStartedAt: rerunAt,
          ),
        );

        final fetched = await repo.getRun('run-1');
        expect(fetched!.startedAt, DateTime(2025, 6, 1, 9));
        expect(fetched.attemptStartedAt, rerunAt);
        expect(fetched.currentAttemptStartedAt, rerunAt);
        expect(fetched.wasRestarted, isTrue);
      },
    );

    test('updateRun changes the lifecycle fields', () async {
      final run = _makeRun(status: PipelineRunStatus.pending);
      await repo.insertRun(run);

      await repo.updateRun(
        run.copyWith(
          status: PipelineRunStatus.running,
          errorMessage: 'new error',
        ),
      );

      final fetched = await repo.getRun('run-1');
      expect(fetched!.status, PipelineRunStatus.running);
      expect(fetched.errorMessage, 'new error');
    });

    // A terminal transition is built from a snapshot the caller read some
    // awaits ago, and the state merges and cost rollups that land in between
    // are NOT its to speak for. A whole-row write reverts them: a run completes
    // with the cost of its last agent missing, and a fan-out branch's output
    // vanishes because a sibling failed.
    test('updateRun leaves state and cost to their own writers', () async {
      await repo.insertRun(
        _makeRun(state: {'from': 'insert'}, totalCostMicros: 7, totalTokens: 3),
      );
      final stale = (await repo.getRun('run-1'))!;

      // Both land after `stale` was read, exactly as they do in a live run.
      await repo.updateRunState('run-1', {'from': 'a parallel branch'});
      await repo.incrementCost('run-1', 40, 400);

      await repo.updateRun(
        stale.copyWith(
          status: PipelineRunStatus.completed,
          finishedAt: DateTime(2025, 6, 2),
        ),
      );

      final fetched = (await repo.getRun('run-1'))!;
      expect(fetched.status, PipelineRunStatus.completed);
      expect(fetched.state, {'from': 'a parallel branch'});
      expect(fetched.totalCostMicros, 47);
      expect(fetched.totalTokens, 403);
    });

    // A run's workspace never changes, so re-asking global.db for it on every
    // id-only read is pure overhead — and the engine performs six to ten of
    // them per step, against a server with ONE shared database connection.
    test('an id-only read resolves the run\'s workspace once', () async {
      await repo.insertRun(_makeRun());
      final afterInsert = routes.resolves;

      for (var i = 0; i < 5; i++) {
        await repo.getRun('run-1');
        await repo.stepRunsForPipeline('run-1');
      }

      expect(
        routes.resolves,
        afterInsert,
        reason:
            'insertRun already knows the workspace; nothing after it should '
            'have to look the route up again.',
      );
    });

    test('a run with no route is not remembered as missing', () async {
      // The route is written just after the run row. A reader that raced the
      // insert must not remember "this run does not exist" for the life of the
      // process.
      expect(await repo.getRun('run-later'), isNull);

      await repo.insertRun(_makeRun(id: 'run-later'));

      expect((await repo.getRun('run-later'))?.id, 'run-later');
    });

    test('a deleted run drops its cached route', () async {
      await repo.insertRun(_makeRun(workspaceId: 'ws-1'));
      await repo.deleteRun('ws-1', 'run-1');

      expect(await repo.getRun('run-1'), isNull);
    });

    test('incrementCost composes across interleaved callers', () async {
      await repo.insertRun(_makeRun(totalCostMicros: 0, totalTokens: 0));

      // Every agent of a fan-out completes at once: each rollup must add to the
      // row as it stands, not to the total it read before the others wrote.
      await Future.wait([
        for (var i = 0; i < 8; i++) repo.incrementCost('run-1', 5, 50),
      ]);

      final fetched = (await repo.getRun('run-1'))!;
      expect(fetched.totalCostMicros, 40);
      expect(fetched.totalTokens, 400);
    });

    test('deleteRun removes the run', () async {
      await repo.insertRun(_makeRun(id: 'r1', workspaceId: 'ws-1'));
      await repo.insertRun(_makeRun(id: 'r2', workspaceId: 'ws-1'));

      await repo.deleteRun('ws-1', 'r1');

      expect(await repo.getRun('r1'), isNull);
      expect(await repo.getRun('r2'), isNotNull);
    });
  });

  // ── Workspace Scoping ──────────────────────────────────────────────

  group('workspace scoping', () {
    test('watchForWorkspace only emits runs in the given workspace', () async {
      await repo.insertRun(
        _makeRun(id: 'ws1-r1', workspaceId: 'ws-1', pipelineId: 't1'),
      );
      await repo.insertRun(
        _makeRun(id: 'ws1-r2', workspaceId: 'ws-1', pipelineId: 't2'),
      );
      await repo.insertRun(
        _makeRun(id: 'ws2-r1', workspaceId: 'ws-2', pipelineId: 't3'),
      );

      final stream = repo.watchForWorkspace('ws-1');
      final events = await stream.first;

      expect(events.length, 2);
      expect(events.map((r) => r.id), containsAll(['ws1-r1', 'ws1-r2']));
    });

    test('list rows carry only the gate keys of state and no graph', () async {
      final graph = PipelineDefinition(
        pipelineId: 'tpl-1',
        workspaceId: 'ws-1',
        name: 'Pinned',
        version: 1,
        steps: [
          PipelineStepDefinition(
            id: 'trigger',
            kind: StepKind.trigger,
            bodyKey: 'pipeline.trigger',
          ),
        ],
      );
      final state = {
        'repo_full_name': 'acme/app',
        'space_id': 'space-1',
        'repo_id': null,
        'step_outputs': {'trigger': 'x' * 2000},
      };
      await repo.insertRun(
        PipelineRun(
          id: 'run-1',
          pipelineId: 'tpl-1',
          workspaceId: 'ws-1',
          status: PipelineRunStatus.running,
          startedAt: DateTime(2025, 6, 1),
          state: state,
          pipelineSnapshot: graph,
        ),
      );

      for (final listed in [
        (await repo.watchForWorkspace('ws-1').first).single,
        (await repo.watchAll().first).single,
      ]) {
        expect(listed.state, {
          'repo_full_name': 'acme/app',
          'space_id': 'space-1',
        });
        expect(listed.pipelineSnapshot, isNull);
      }
      // The detail read still carries the whole run.
      final full = (await repo.getRun('run-1'))!;
      expect(full.state, state);
      expect(full.pipelineSnapshot, graph);
    });

    test(
      'deleteRun scoped to workspaceId does not delete from other workspace',
      () async {
        await repo.insertRun(_makeRun(id: 'r1', workspaceId: 'ws-1'));
        await repo.insertRun(_makeRun(id: 'r2', workspaceId: 'ws-2'));

        // Try to delete r2 with ws-1 scope — should be a no-op.
        await repo.deleteRun('ws-1', 'r2');

        expect(
          await repo.getRun('r2'),
          isNotNull,
          reason: 'r2 belongs to ws-2, ws-1 scoped delete must not touch it',
        );
      },
    );
  });

  // ── Run Status Transitions ─────────────────────────────────────────

  group('run status transitions', () {
    test('nonTerminalRuns returns only pending, running, suspended', () async {
      await repo.insertRun(
        _makeRun(id: 'r1', status: PipelineRunStatus.pending),
      );
      await repo.insertRun(
        _makeRun(id: 'r2', status: PipelineRunStatus.running),
      );
      await repo.insertRun(
        _makeRun(id: 'r3', status: PipelineRunStatus.suspended),
      );
      await repo.insertRun(
        _makeRun(id: 'r4', status: PipelineRunStatus.completed),
      );
      await repo.insertRun(
        _makeRun(id: 'r5', status: PipelineRunStatus.failed),
      );
      await repo.insertRun(
        _makeRun(id: 'r6', status: PipelineRunStatus.cancelled),
      );

      final nonTerminal = await repo.nonTerminalRuns();
      final ids = nonTerminal.map((r) => r.id).toList();
      expect(ids, containsAll(['r1', 'r2', 'r3']));
      expect(ids, isNot(contains('r4')));
      expect(ids, isNot(contains('r5')));
      expect(ids, isNot(contains('r6')));
    });

    test('a run state that is not a JSON object is refused at write', () async {
      await repo.insertRun(
        _makeRun(id: 'bad', status: PipelineRunStatus.running),
      );
      await repo.insertRun(
        _makeRun(id: 'ok-1', status: PipelineRunStatus.running),
      );

      // The schema keeps every stored run decodable, so a scan of
      // non-terminal runs never meets a row it has to skip.
      await expectLater(
        dbs
            .of('ws-1')
            .customStatement(
              "UPDATE pipeline_runs SET state_json = '{not json' "
              "WHERE id = 'bad'",
            ),
        throwsA(anything),
      );

      final ids = (await repo.nonTerminalRuns()).map((r) => r.id).toSet();
      expect(ids, containsAll(['bad', 'ok-1']));
    });

    test('watchRun emits updated run after status change', () async {
      await repo.insertRun(
        _makeRun(id: 'run-1', status: PipelineRunStatus.pending),
      );

      final stream = repo.watchRun('run-1');
      final c = Completer<PipelineRun?>();
      late StreamSubscription<PipelineRun?> sub;
      sub = stream.listen((run) {
        if (run?.status == PipelineRunStatus.running && !c.isCompleted) {
          c.complete(run);
        }
      });

      // Give the stream a tick to deliver the initial value.
      await Future<void>.delayed(const Duration(milliseconds: 50));

      final updated = (await repo.getRun(
        'run-1',
      ))!.copyWith(status: PipelineRunStatus.running);
      await repo.updateRun(updated);

      final emitted = await c.future.timeout(
        const Duration(seconds: 2),
        onTimeout: () => null,
      );
      await sub.cancel();

      expect(emitted, isNotNull);
      expect(emitted!.status, PipelineRunStatus.running);
    });

    test('updateRunState updates the JSON state', () async {
      await repo.insertRun(_makeRun(id: 'run-1', state: {'initial': true}));

      await repo.updateRunState('run-1', {
        'key': 'new-value',
        'nested': [1, 2],
      });

      final fetched = await repo.getRun('run-1');
      expect(fetched!.state, {
        'key': 'new-value',
        'nested': [1, 2],
      });
    });

    test('incrementCost adds micros and tokens', () async {
      await repo.insertRun(
        _makeRun(id: 'run-1', totalCostMicros: 100, totalTokens: 50),
      );

      await repo.incrementCost('run-1', 25, 10);

      final fetched = await repo.getRun('run-1');
      expect(fetched!.totalCostMicros, 125);
      expect(fetched.totalTokens, 60);
    });

    test('many sub-cent runs add up in the pipeline total', () async {
      await repo.insertRun(_makeRun(id: 'run-1'));

      // Each run costs 0.3 cents: a cents total would stay at zero.
      await Future.wait([
        for (var i = 0; i < 50; i++) repo.incrementCost('run-1', 3000, 1),
      ]);

      final fetched = await repo.getRun('run-1');
      expect(fetched!.totalCostMicros, 150000);
      expect(fetched.totalTokens, 50);
    });
  });

  // ── Step Runs CRUD ─────────────────────────────────────────────────

  group('step runs', () {
    test('insertStepRun and getStepRunById round-trip', () async {
      await repo.insertRun(_makeRun(id: 'run-1'));
      final step = _makeStepRun(
        id: 'step-1',
        pipelineRunId: 'run-1',
        stepId: 'fetch_context',
        status: PipelineStepStatus.running,
        inputJson: '{"in": 1}',
        attemptCount: 2,
      );
      await repo.insertStepRun(step);

      final fetched = await repo.getStepRunById('ws-1', 'step-1');
      expect(fetched, isNotNull);
      expect(fetched!.id, 'step-1');
      expect(fetched.pipelineRunId, 'run-1');
      expect(fetched.stepId, 'fetch_context');
      expect(fetched.status, PipelineStepStatus.running);
      expect(fetched.inputJson, '{"in": 1}');
      // attemptCount is not persisted by stepRunToCompanion; reads back as 0.
      expect(fetched.attemptCount, 0);
    });

    test('getStepRunById returns null for nonexistent', () async {
      expect(await repo.getStepRunById('ws-1', 'nonexistent'), isNull);
    });

    test('stepRunsForPipeline returns steps for a run', () async {
      await repo.insertRun(_makeRun(id: 'run-1'));
      await repo.insertRun(_makeRun(id: 'run-2'));
      await repo.insertStepRun(
        _makeStepRun(id: 's1', pipelineRunId: 'run-1', stepId: 'a'),
      );
      await repo.insertStepRun(
        _makeStepRun(id: 's2', pipelineRunId: 'run-1', stepId: 'b'),
      );
      await repo.insertStepRun(
        _makeStepRun(id: 's3', pipelineRunId: 'run-2', stepId: 'c'),
      );

      final stepsForRun1 = await repo.stepRunsForPipeline('run-1');
      expect(stepsForRun1.length, 2);
      expect(stepsForRun1.map((s) => s.id), containsAll(['s1', 's2']));
    });

    test('deleteStepRun removes a single step', () async {
      await repo.insertRun(_makeRun(id: 'run-1'));
      await repo.insertStepRun(_makeStepRun(id: 's1', pipelineRunId: 'run-1'));
      await repo.insertStepRun(_makeStepRun(id: 's2', pipelineRunId: 'run-1'));

      await repo.deleteStepRun('ws-1', 's1');

      expect(await repo.getStepRunById('ws-1', 's1'), isNull);
      expect(await repo.getStepRunById('ws-1', 's2'), isNotNull);
    });

    test('deleting a pipeline run cascades step runs', () async {
      await repo.insertRun(_makeRun(id: 'run-1', workspaceId: 'ws-1'));
      await repo.insertStepRun(_makeStepRun(id: 's1', pipelineRunId: 'run-1'));
      await repo.insertStepRun(_makeStepRun(id: 's2', pipelineRunId: 'run-1'));

      // Both steps exist before cascading delete.
      expect(await repo.getStepRunById('ws-1', 's1'), isNotNull);
      expect(await repo.getStepRunById('ws-1', 's2'), isNotNull);

      await repo.deleteRun('ws-1', 'run-1');

      expect(
        await repo.getStepRunById('ws-1', 's1'),
        isNull,
        reason: 'cascade should delete step runs',
      );
      expect(
        await repo.getStepRunById('ws-1', 's2'),
        isNull,
        reason: 'cascade should delete step runs',
      );
    });

    test('updateStepRun updates status and optional fields', () async {
      await repo.insertRun(_makeRun(id: 'run-1'));
      await repo.insertStepRun(
        _makeStepRun(
          id: 'step-1',
          pipelineRunId: 'run-1',
          status: PipelineStepStatus.pending,
        ),
      );

      final finished = DateTime(2025, 6, 2);
      await repo.updateStepRun(
        'ws-1',
        'step-1',
        status: PipelineStepStatus.failed,
        outputJson: '{"out": 42}',
        errorMessage: 'something broke',
        errorStackTrace: 'at foo.dart:42',
        finishedAt: finished,
      );
      final fetched = await repo.getStepRunById('ws-1', 'step-1');
      expect(fetched!.status, PipelineStepStatus.failed);
      expect(fetched.outputJson, '{"out": 42}');
      expect(fetched.errorMessage, 'something broke');
      expect(fetched.finishedAt, finished);
    });

    test('updateStepRun partial update only changes provided fields', () async {
      await repo.insertRun(_makeRun(id: 'run-1'));
      await repo.insertStepRun(
        _makeStepRun(
          id: 'step-1',
          pipelineRunId: 'run-1',
          status: PipelineStepStatus.pending,
        ),
      );

      // Set output and error via a full updateStepRun first (insertStepRun
      // doesn't persist outputJson/errorMessage via stepRunToCompanion).
      await repo.updateStepRun(
        'ws-1',
        'step-1',
        outputJson: '{"original": true}',
        errorMessage: 'original error',
      );

      // Now only update status — other fields should remain.
      await repo.updateStepRun(
        'ws-1',
        'step-1',
        status: PipelineStepStatus.running,
      );

      final fetched = await repo.getStepRunById('ws-1', 'step-1');
      expect(fetched!.status, PipelineStepStatus.running);
      expect(fetched.outputJson, '{"original": true}');
      expect(fetched.errorMessage, 'original error');
    });

    test(
      'restartStepRun re-opens the row and clears the last attempt',
      () async {
        await repo.insertRun(_makeRun(id: 'run-1'));
        await repo.insertStepRun(
          _makeStepRun(
            id: 'step-1',
            pipelineRunId: 'run-1',
            status: PipelineStepStatus.running,
          ),
        );
        await repo.updateStepRun(
          'ws-1',
          'step-1',
          status: PipelineStepStatus.failed,
          outputJson: '{"partial": true}',
          spaceId: 'space-9',
          errorMessage: 'boom',
          errorStackTrace: 'at foo.dart:1',
          finishedAt: DateTime(2025, 6, 2),
        );

        final restartedAt = DateTime(2025, 6, 3, 10, 30);
        await repo.restartStepRun('ws-1', 'step-1', startedAt: restartedAt);

        final fetched = await repo.getStepRunById('ws-1', 'step-1');
        expect(fetched!.status, PipelineStepStatus.running);
        expect(
          fetched.startedAt,
          restartedAt,
          reason: 'the step must report the attempt now in flight',
        );
        expect(fetched.finishedAt, isNull);
        expect(fetched.errorMessage, isNull);
        expect(fetched.outputJson, isNull);
        expect(
          fetched.spaceId,
          'space-9',
          reason: 'the next attempt continues in the room this one opened',
        );
      },
    );

    test('restartStepRun archives the superseded attempt', () async {
      // The Retry button re-opens the same row; the failure it is retrying
      // must survive on the row, or a flake has no trail to follow.
      await repo.insertRun(_makeRun(id: 'run-1'));
      await repo.insertStepRun(
        _makeStepRun(
          id: 'step-1',
          pipelineRunId: 'run-1',
          status: PipelineStepStatus.running,
          startedAt: DateTime(2025, 6, 1, 9),
        ),
      );
      await repo.updateStepRun(
        'ws-1',
        'step-1',
        status: PipelineStepStatus.failed,
        errorMessage: 'boom',
        errorStackTrace: 'at foo.dart:1',
        finishedAt: DateTime(2025, 6, 1, 9, 4),
      );

      await repo.restartStepRun(
        'ws-1',
        'step-1',
        startedAt: DateTime(2025, 6, 1, 10),
      );

      final fetched = await repo.getStepRunById('ws-1', 'step-1');
      expect(fetched!.priorAttempts, hasLength(1));
      final archived = fetched.priorAttempts.single;
      expect(archived.status, PipelineStepStatus.failed);
      expect(archived.startedAt, DateTime(2025, 6, 1, 9));
      expect(archived.finishedAt, DateTime(2025, 6, 1, 9, 4));
      expect(archived.errorMessage, 'boom');
      expect(archived.errorStackTrace, 'at foo.dart:1');
    });

    test('restartStepRun accumulates attempts across retries', () async {
      await repo.insertRun(_makeRun(id: 'run-1'));
      await repo.insertStepRun(
        _makeStepRun(
          id: 'step-1',
          pipelineRunId: 'run-1',
          status: PipelineStepStatus.running,
          startedAt: DateTime(2025, 6, 1, 9),
        ),
      );

      for (var i = 0; i < 2; i++) {
        await repo.updateStepRun(
          'ws-1',
          'step-1',
          status: PipelineStepStatus.failed,
          errorMessage: 'failure #$i',
          finishedAt: DateTime(2025, 6, 1, 10, i),
        );
        await repo.restartStepRun(
          'ws-1',
          'step-1',
          startedAt: DateTime(2025, 6, 1, 11, i),
        );
      }

      final fetched = await repo.getStepRunById('ws-1', 'step-1');
      expect(fetched!.priorAttempts, hasLength(2));
      expect(fetched.priorAttempts.map((a) => a.errorMessage).toList(), [
        'failure #0',
        'failure #1',
      ], reason: 'oldest first, so attempt numbers stay stable across retries');
    });

    test(
      'restartStepRun archives an interrupted attempt as unsettled',
      () async {
        // Crash-resume re-fires a step whose row still reads `running`: the
        // archived try keeps that open state (no finishedAt) so the UI can call
        // it interrupted rather than inventing an outcome.
        await repo.insertRun(_makeRun(id: 'run-1'));
        await repo.insertStepRun(
          _makeStepRun(
            id: 'step-1',
            pipelineRunId: 'run-1',
            status: PipelineStepStatus.running,
            startedAt: DateTime(2025, 6, 1, 9),
          ),
        );

        await repo.restartStepRun(
          'ws-1',
          'step-1',
          startedAt: DateTime(2025, 6, 1, 10),
        );

        final fetched = await repo.getStepRunById('ws-1', 'step-1');
        expect(fetched!.priorAttempts, hasLength(1));
        expect(fetched.priorAttempts.single.status, PipelineStepStatus.running);
        expect(fetched.priorAttempts.single.finishedAt, isNull);
        expect(fetched.priorAttempts.single.wasInterrupted, isTrue);
      },
    );

    test(
      'restartStepRun archives nothing for a row that never fired',
      () async {
        // A `pending` row re-fired by a resume has no attempt to remember —
        // archiving it would invent a try that only ever waited in queue.
        await repo.insertRun(_makeRun(id: 'run-1'));
        await repo.insertStepRun(
          _makeStepRun(
            id: 'step-1',
            pipelineRunId: 'run-1',
            status: PipelineStepStatus.pending,
          ),
        );

        await repo.restartStepRun(
          'ws-1',
          'step-1',
          startedAt: DateTime(2025, 6, 1, 10),
        );

        final fetched = await repo.getStepRunById('ws-1', 'step-1');
        expect(fetched!.priorAttempts, isEmpty);
      },
    );

    test(
      'restartStepRun caps the archive, dropping the oldest tries',
      () async {
        await repo.insertRun(_makeRun(id: 'run-1'));
        await repo.insertStepRun(
          _makeStepRun(
            id: 'step-1',
            pipelineRunId: 'run-1',
            status: PipelineStepStatus.running,
            startedAt: DateTime(2025, 6, 1, 9),
          ),
        );

        for (var i = 0; i < 21; i++) {
          await repo.updateStepRun(
            'ws-1',
            'step-1',
            status: PipelineStepStatus.failed,
            errorMessage: 'failure #$i',
            finishedAt: DateTime(2025, 6, 1, 10, i),
          );
          await repo.restartStepRun(
            'ws-1',
            'step-1',
            startedAt: DateTime(2025, 6, 1, 11, i),
          );
        }

        final fetched = await repo.getStepRunById('ws-1', 'step-1');
        expect(fetched!.priorAttempts, hasLength(20));
        expect(
          fetched.priorAttempts.first.errorMessage,
          'failure #1',
          reason: 'a flake retried forever must not grow the row without limit',
        );
        expect(fetched.priorAttempts.last.errorMessage, 'failure #20');
      },
    );

    test('watchStepRunsForPipeline emits step runs', () async {
      await repo.insertRun(_makeRun(id: 'run-1'));
      await repo.insertStepRun(_makeStepRun(id: 's1', pipelineRunId: 'run-1'));

      final events = await repo.watchStepRunsForPipeline('run-1').first;
      expect(events.length, 1);
      expect(events.first.id, 's1');
    });
  });

  // ── Edge Cases ─────────────────────────────────────────────────────

  group('edge cases', () {
    test('watchAll emits all runs sorted by startedAt desc', () async {
      final early = DateTime(2025, 1, 1);
      final late = DateTime(2025, 6, 1);
      await repo.insertRun(
        _makeRun(id: 'r1', startedAt: early, pipelineId: 'a'),
      );
      await repo.insertRun(
        _makeRun(id: 'r2', startedAt: late, pipelineId: 'b'),
      );

      final runs = await repo.watchAll().first;
      expect(runs.length, 2);
      expect(runs.first.id, 'r2'); // most recent first
    });

    test('activeForDedupKey finds active non-terminal run', () async {
      await repo.insertRun(
        _makeRun(
          id: 'active-run',
          pipelineId: 'tpl',
          workspaceId: 'ws',
          dedupKey: 'key-1',
          status: PipelineRunStatus.running,
        ),
      );

      final found = await repo.activeForDedupKey(
        pipelineId: 'tpl',
        workspaceId: 'ws',
        dedupKey: 'key-1',
      );
      expect(found, isNotNull);
      expect(found!.id, 'active-run');
    });

    test('activeForDedupKey ignores completed runs', () async {
      await repo.insertRun(
        _makeRun(
          id: 'done-run',
          pipelineId: 'tpl',
          workspaceId: 'ws',
          dedupKey: 'key-1',
          status: PipelineRunStatus.completed,
        ),
      );

      final found = await repo.activeForDedupKey(
        pipelineId: 'tpl',
        workspaceId: 'ws',
        dedupKey: 'key-1',
      );
      expect(found, isNull, reason: 'completed runs should not match dedupKey');
    });

    test('activeForDedupKey returns null on mismatch', () async {
      await repo.insertRun(
        _makeRun(
          id: 'r1',
          pipelineId: 'tpl',
          workspaceId: 'ws',
          dedupKey: 'key-1',
          status: PipelineRunStatus.running,
        ),
      );

      final found = await repo.activeForDedupKey(
        pipelineId: 'different-tpl',
        workspaceId: 'ws',
        dedupKey: 'key-1',
      );
      expect(found, isNull);
    });

    test('a queued run still blocks a duplicate dedup key', () async {
      // A queued run has not finished — treating it as gone would let the same
      // trigger queue a second copy of work already waiting.
      await repo.insertRun(
        _makeRun(
          id: 'queued-run',
          pipelineId: 'tpl',
          workspaceId: 'ws',
          dedupKey: 'key-1',
          status: PipelineRunStatus.queued,
        ),
      );

      final found = await repo.activeForDedupKey(
        pipelineId: 'tpl',
        workspaceId: 'ws',
        dedupKey: 'key-1',
      );
      expect(found, isNotNull);
      expect(found!.id, 'queued-run');
    });

    test('nonTerminalRuns includes queued runs', () async {
      await repo.insertRun(_makeRun(id: 'q', status: PipelineRunStatus.queued));
      await repo.insertRun(
        _makeRun(id: 'done', status: PipelineRunStatus.completed),
      );

      final rows = await repo.nonTerminalRuns();
      expect(rows.map((r) => r.id), ['q']);
    });

    group('run concurrency accounting', () {
      test('counts only the runs holding a slot', () async {
        for (final (id, status) in <(String, PipelineRunStatus)>[
          ('pending', PipelineRunStatus.pending),
          ('running', PipelineRunStatus.running),
          ('suspended', PipelineRunStatus.suspended),
          ('queued', PipelineRunStatus.queued),
          ('completed', PipelineRunStatus.completed),
          ('failed', PipelineRunStatus.failed),
          ('cancelled', PipelineRunStatus.cancelled),
        ]) {
          await repo.insertRun(
            _makeRun(
              id: id,
              pipelineId: 'tpl',
              workspaceId: 'ws',
              status: status,
            ),
          );
        }

        expect(
          await repo.activeRunCountForPipeline(
            workspaceId: 'ws',
            pipelineId: 'tpl',
          ),
          3,
          reason: 'pending + running + suspended; queued waits for a slot',
        );
      });

      test('scopes the count to one pipeline and one workspace', () async {
        await repo.insertRun(
          _makeRun(
            id: 'mine',
            pipelineId: 'tpl',
            workspaceId: 'ws',
            status: PipelineRunStatus.running,
          ),
        );
        await repo.insertRun(
          _makeRun(
            id: 'other-pipeline',
            pipelineId: 'other',
            workspaceId: 'ws',
            status: PipelineRunStatus.running,
          ),
        );
        await repo.insertRun(
          _makeRun(
            id: 'other-workspace',
            pipelineId: 'tpl',
            workspaceId: 'ws-2',
            status: PipelineRunStatus.running,
          ),
        );

        expect(
          await repo.activeRunCountForPipeline(
            workspaceId: 'ws',
            pipelineId: 'tpl',
          ),
          1,
        );
      });

      test('excludes projection rows, whatever their trigger marker', () async {
        await repo.insertRun(
          _makeRun(
            id: 'engine-run',
            pipelineId: 'tpl',
            workspaceId: 'ws',
            status: PipelineRunStatus.running,
          ),
        );
        // An engine run that happens to carry a projection marker still holds
        // its slot: the flag decides, not the string.
        await repo.insertRun(
          _makeRun(
            id: 'engine-run-with-marker',
            pipelineId: 'tpl',
            workspaceId: 'ws',
            status: PipelineRunStatus.running,
            triggerEventType: 'CodeGraphWatch',
          ),
        );
        await repo.insertRun(
          _makeRun(
            id: 'projection',
            pipelineId: 'tpl',
            workspaceId: 'ws',
            status: PipelineRunStatus.running,
            triggerEventType: 'CodeGraphWatch',
            isProjection: true,
          ),
        );

        expect(
          await repo.activeRunCountForPipeline(
            workspaceId: 'ws',
            pipelineId: 'tpl',
          ),
          2,
        );
      });

      test('an update cannot flip the projection flag', () async {
        final run = _makeRun(
          id: 'projection',
          pipelineId: 'tpl',
          workspaceId: 'ws',
          status: PipelineRunStatus.running,
          isProjection: true,
        );
        await repo.insertRun(run);
        await repo.updateRun(
          PipelineRun(
            id: run.id,
            pipelineId: run.pipelineId,
            workspaceId: run.workspaceId,
            status: PipelineRunStatus.cancelled,
            startedAt: run.startedAt,
          ),
        );
        expect((await repo.getRun('projection'))!.isProjection, isTrue);
      });

      test('nextQueuedRunForPipeline returns the oldest waiting run', () async {
        await repo.insertRun(
          _makeRun(
            id: 'newer',
            pipelineId: 'tpl',
            workspaceId: 'ws',
            status: PipelineRunStatus.queued,
            startedAt: DateTime(2025, 6, 2),
          ),
        );
        await repo.insertRun(
          _makeRun(
            id: 'older',
            pipelineId: 'tpl',
            workspaceId: 'ws',
            status: PipelineRunStatus.queued,
            startedAt: DateTime(2025, 6, 1),
          ),
        );
        await repo.insertRun(
          _makeRun(
            id: 'running',
            pipelineId: 'tpl',
            workspaceId: 'ws',
            status: PipelineRunStatus.running,
            startedAt: DateTime(2025, 5, 1),
          ),
        );

        final next = await repo.nextQueuedRunForPipeline(
          workspaceId: 'ws',
          pipelineId: 'tpl',
        );
        expect(next!.id, 'older');
      });

      // `startedAt` is stored as a unix timestamp in SECONDS, so a burst of
      // runs created together — adding six repos at once fires six `index_code`
      // runs — all carry the same value and cannot be ordered by it. The queue
      // still has to drain in the order the runs arrived.
      test('drains a same-second burst in insert order', () async {
        final stamp = DateTime(2025, 6, 1, 12, 30, 45);
        final added = ['repo-a', 'repo-b', 'repo-c', 'repo-d', 'repo-e'];
        for (final id in added) {
          await repo.insertRun(
            _makeRun(
              id: id,
              pipelineId: 'index_code',
              workspaceId: 'ws',
              status: PipelineRunStatus.queued,
              startedAt: stamp,
            ),
          );
        }

        // Admit them one at a time, exactly as `_admitNext` does at each
        // terminal transition.
        final drained = <String>[];
        while (true) {
          final next = await repo.nextQueuedRunForPipeline(
            workspaceId: 'ws',
            pipelineId: 'index_code',
          );
          if (next == null) {
            break;
          }
          drained.add(next.id);
          await repo.updateRun(
            next.copyWith(status: PipelineRunStatus.completed),
          );
        }

        expect(drained, added);
      });

      test('same-second burst lists newest first, next-to-run last', () async {
        final stamp = DateTime(2025, 6, 1, 12, 30, 45);
        final added = ['repo-a', 'repo-b', 'repo-c'];
        for (final id in added) {
          await repo.insertRun(
            _makeRun(
              id: id,
              pipelineId: 'index_code',
              workspaceId: 'ws',
              status: PipelineRunStatus.queued,
              startedAt: stamp,
            ),
          );
        }

        // The runs table reads queue position off this ordering: within a
        // pipeline's queued rows the LAST one listed is the next admitted.
        final listed = await repo.watchForWorkspace('ws').first;
        expect(listed.map((r) => r.id), added.reversed);
      });

      test('nextQueuedRunForPipeline is null when nothing waits', () async {
        await repo.insertRun(
          _makeRun(
            id: 'running',
            pipelineId: 'tpl',
            workspaceId: 'ws',
            status: PipelineRunStatus.running,
          ),
        );
        expect(
          await repo.nextQueuedRunForPipeline(
            workspaceId: 'ws',
            pipelineId: 'tpl',
          ),
          isNull,
        );
      });
    });

    test('empty workspace emits empty watchForWorkspace', () async {
      final runs = await repo.watchForWorkspace('empty-ws').first;
      expect(runs, isEmpty);
    });

    test('insertRun with null dedupKey handled correctly', () async {
      await repo.insertRun(_makeRun(id: 'r1', dedupKey: null));
      final fetched = await repo.getRun('r1');
      expect(fetched!.dedupKey, isNull);
    });

    test('insertStepRun with finishedAt set survives round-trip', () async {
      await repo.insertRun(_makeRun(id: 'run-1'));
      final finished = DateTime(2025, 6, 10);
      final step = _makeStepRun(
        id: 'step-1',
        pipelineRunId: 'run-1',
        status: PipelineStepStatus.skipped,
        finishedAt: finished,
      );
      await repo.insertStepRun(step);

      final fetched = await repo.getStepRunById('ws-1', 'step-1');
      expect(fetched!.finishedAt, finished);
      expect(fetched.status, PipelineStepStatus.skipped);
    });
  });

  // ── History below the live list ─────────────────────────────────────

  group('run history', () {
    // Twelve runs: three per second, so every page boundary below falls
    // inside a second and only the insert order can break the tie.
    Future<List<String>> seedHistory() async {
      final ids = <String>[];
      for (var i = 0; i < 12; i++) {
        final id = 'h-${i.toString().padLeft(2, '0')}';
        ids.add(id);
        await repo.insertRun(
          _makeRun(
            id: id,
            workspaceId: 'ws',
            status: i.isEven
                ? PipelineRunStatus.completed
                : PipelineRunStatus.failed,
            startedAt: DateTime(2025, 6, 1, 12, 0, i ~/ 3),
          ),
        );
      }
      return ids.reversed.toList(); // Newest first, as the list reads.
    }

    test('pages walk the whole history once, in list order', () async {
      final newestFirst = await seedHistory();
      final seen = <String>[];
      var page = await repo.olderRuns(
        'ws',
        beforeRunId: newestFirst.first,
        limit: 4,
      );
      seen.addAll(page.runs.map((r) => r.id));
      while (page.nextCursor != null) {
        page = await repo.olderRuns('ws', cursor: page.nextCursor, limit: 4);
        seen.addAll(page.runs.map((r) => r.id));
      }
      expect(seen, newestFirst.skip(1));
    });

    test('a status filter pages only that status', () async {
      final newestFirst = await seedHistory();
      final page = await repo.olderRuns(
        'ws',
        beforeRunId: newestFirst.first,
        statuses: {PipelineRunStatus.failed},
        limit: 100,
      );
      expect(page.runs.map((r) => r.status).toSet(), {
        PipelineRunStatus.failed,
      });
      // h-11 is the cursor itself; the five failed runs below it remain.
      expect(page.runs, hasLength(5));
      expect(page.nextCursor, isNull);
    });

    test('a cursor run of another workspace opens nothing', () async {
      await seedHistory();
      await repo.insertRun(_makeRun(id: 'other', workspaceId: 'ws-2'));
      final page = await repo.olderRuns('ws', beforeRunId: 'other', limit: 10);
      expect(page.runs, isEmpty);
      expect(page.nextCursor, isNull);
      expect(
        (await repo.olderRuns('ws', cursor: 'junk', limit: 10)).runs,
        isEmpty,
      );
    });

    test('counts every run by status and scope, per workspace', () async {
      await seedHistory();
      await repo.insertRun(_makeRun(id: 'elsewhere', workspaceId: 'ws-2'));
      await repo.insertRun(
        PipelineRun(
          id: 'scoped',
          pipelineId: 'tpl-1',
          workspaceId: 'ws',
          status: PipelineRunStatus.failed,
          state: const {'space_id': 'space-1', 'repo_id': 7, 'noise': 'x'},
          triggerPayload: const {'repo_full_name': 'acme/widgets'},
          startedAt: DateTime(2025, 6, 2),
        ),
      );

      final groups = await repo.watchScopeCounts('ws').first;
      int count(PipelineRunStatus status, {bool scoped = false}) => groups
          .where(
            (g) =>
                g.status == status &&
                (g.triggerScope.isNotEmpty || g.stateScope.isNotEmpty) ==
                    scoped,
          )
          .fold(0, (sum, g) => sum + g.count);

      expect(count(PipelineRunStatus.completed), 6);
      expect(count(PipelineRunStatus.failed), 6);
      expect(count(PipelineRunStatus.failed, scoped: true), 1);
      final scoped = groups.singleWhere((g) => g.stateScope.isNotEmpty);
      // Only text scope keys: a number names no repository.
      expect(scoped.stateScope, {'space_id': 'space-1'});
      expect(scoped.triggerScope, {'repo_full_name': 'acme/widgets'});
    });

    test('a write is counted, folded into the next recount', () async {
      final seen = <int>[];
      final sub = dbs
          .of('ws')
          .pipelineRunDao
          .watchScopeCounts('ws', interval: const Duration(milliseconds: 20))
          .listen((rows) => seen.add(rows.fold(0, (sum, r) => sum + r.count)));
      addTearDown(sub.cancel);
      await pumpEventQueue();
      for (final id in ['a', 'b', 'c']) {
        await repo.insertRun(_makeRun(id: id, workspaceId: 'ws'));
      }
      await Future<void>.delayed(const Duration(milliseconds: 120));
      expect(seen.first, 0);
      expect(seen.last, 3);
      expect(seen.length, lessThan(5));
    });
  });
}
