import 'dart:convert';

import 'package:cc_domain/features/pipelines/domain/entities/pipeline_run.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_run_status.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_step_run.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_step_status.dart';
import 'package:cc_domain/features/pipelines/domain/repositories/pipeline_run_history.dart';
import 'package:cc_domain/features/pipelines/domain/repositories/pipeline_run_repository.dart';
import 'package:cc_persistence/database/cross_workspace_queries.dart';
import 'package:cc_persistence/database/daos/pipeline_run_dao.dart';
import 'package:cc_persistence/database/daos/workspace_route_dao.dart';
import 'package:cc_persistence/database/tables/workspace_routes_table.dart';
import 'package:cc_persistence/database/workspace_database_manager.dart';
import 'package:cc_persistence/mappers/pipeline_run_mappers.dart';
import 'package:cc_persistence/src/log/cc_persistence_log.dart';

/// Drift-backed implementation of [PipelineRunRepository].
///
/// Runs live in their workspace's own database file. Most methods are handed
/// the workspace (directly, or on the [PipelineRun] they write), but a run is
/// also reached from places that hold nothing but its id — a deep link, a
/// worker callback, a lifecycle event carrying `pipelineRunId`. Those resolve
/// the owning workspace through the global routing table, which [insertRun]
/// writes and [deleteRun] drops so a route never outlives its run.
class PipelineRunRepositoryImpl
    implements PipelineRunRepository, PipelineRunHistoryStore {
  /// Creates a [PipelineRunRepositoryImpl] over the per-workspace databases
  /// [_dbs], using [_routes] to resolve run ids arriving with no workspace.
  PipelineRunRepositoryImpl(this._dbs, this._routes)
    : _cross = CrossWorkspaceQueries(_dbs);

  final WorkspaceDatabaseManager _dbs;
  final WorkspaceRouteDao _routes;
  final CrossWorkspaceQueries _cross;

  PipelineRunDao _dao(String workspaceId) => _dbs.of(workspaceId).pipelineRunDao;

  /// Recently resolved `runId -> workspaceId` read routes, newest last.
  /// Writes bypass this cache: import can replace a workspace and invalidate
  /// its routes without going through this repository instance.
  final Map<String, String> _routeCache = {};

  /// Cap on [_routeCache]. Bounded because a long-lived server indexing repos
  /// publishes a run per reindex; unbounded, the map would track every run the
  /// process ever touched.
  static const int _routeCacheLimit = 512;

  /// The workspace owning [runId], or null when no route was recorded for it.
  ///
  /// A miss stays a miss: reading every workspace to find the run would turn a
  /// missing route into a slow success and hide it forever.
  Future<String?> _workspaceOf(String runId) async {
    final cached = _routeCache[runId];
    if (cached != null) {
      return cached;
    }
    final resolved = await _routes.resolve(
      WorkspaceRouteKind.pipelineRun,
      runId,
    );
    if (resolved != null) {
      _rememberRoute(runId, resolved);
    }
    return resolved;
  }

  /// Records [runId]'s workspace, evicting the least-recently-used entry once
  /// the cache is full.
  void _rememberRoute(String runId, String workspaceId) {
    // Re-inserting moves the key to the end, which is what makes the map's
    // insertion order double as recency.
    _routeCache
      ..remove(runId)
      ..[runId] = workspaceId;
    while (_routeCache.length > _routeCacheLimit) {
      _routeCache.remove(_routeCache.keys.first);
    }
  }

  /// Resolves [runId] to its [PipelineRunDao], or null for read-only lookups.
  Future<PipelineRunDao?> _daoForRun(String runId) async {
    final workspaceId = await _workspaceOf(runId);
    return workspaceId == null ? null : _dao(workspaceId);
  }

  Future<PipelineRunDao> _daoForMutation(String runId) async {
    // A cached read route can outlive a workspace import (which drops every
    // global route). Mutations must verify the authoritative route, not write
    // to a stale workspace file and report success.
    final workspaceId = await _routes.resolve(
      WorkspaceRouteKind.pipelineRun,
      runId,
    );
    if (workspaceId == null) {
      _routeCache.remove(runId);
      throw StateError('Pipeline run $runId has no workspace route');
    }
    _rememberRoute(runId, workspaceId);
    return _dao(workspaceId);
  }

  @override
  Future<void> insertRun(PipelineRun run) async {
    await _dao(run.workspaceId).insertRun(
      pipelineRunToCompanion(run),
      pipelineSnapshotJson: pipelineRunSnapshotJson(run),
    );
    // Route written after the row, so it never points at a run that does not
    // exist yet.
    await _routes.put(WorkspaceRouteKind.pipelineRun, run.id, run.workspaceId);
    // The engine reads this run several times per step it executes, starting
    // immediately; seeding here means none of those reads has to ask global.db
    // for something this call already knows.
    _rememberRoute(run.id, run.workspaceId);
  }

  /// Writes [run]'s lifecycle columns. `state` and the cost totals on the
  /// passed object are IGNORED — they belong to [updateRunState] and
  /// [incrementCost], whose writers run concurrently with every transition. See
  /// [pipelineRunToUpdateCompanion].
  @override
  Future<void> updateRun(PipelineRun run) async {
    await _dao(run.workspaceId).updateRun(pipelineRunToUpdateCompanion(run));
  }

  @override
  Future<PipelineRun?> getRun(String id) async {
    final dao = await _daoForRun(id);
    final row = await dao?.getRun(id);
    return row != null ? pipelineRunFromRowWithSnapshot(row) : null;
  }

  @override
  Stream<PipelineRun?> watchRun(String id) {
    return Stream.fromFuture(_daoForRun(id)).asyncExpand(
      (dao) => dao == null
          ? Stream.value(null)
          : dao
                .watchRun(id)
                .map(
                  (row) =>
                      row != null ? pipelineRunFromRowWithSnapshot(row) : null,
                ),
    );
  }

  @override
  Future<void> updateRunState(String runId, Map<String, dynamic> state) async {
    final dao = await _daoForMutation(runId);
    await dao.updateRunState(runId, jsonEncode(state));
  }

  @override
  Future<void> incrementCost(String runId, int micros, int tokens) async {
    final dao = await _daoForMutation(runId);
    // One statement, never read-then-write: a fan-out's agents all complete at
    // once and two rollups reading the same pre-increment total would each
    // write it back plus their own share, losing one. See
    // [PipelineRunDao.incrementRunCost].
    await dao.incrementRunCost(runId, micros, tokens);
  }

  /// CROSS-WORKSPACE BY DESIGN: the startup pipeline-resume reconciler needs
  /// every in-flight run on the install to re-attach or fail it, before any
  /// workspace has been chosen. Workspace surfaces use [watchForWorkspace].
  ///
  /// Rows decode inside each workspace's guard, one at a time: a row that
  /// cannot be decoded (malformed JSON, a status this build does not know) is
  /// skipped and logged, and a workspace whose read fails is logged and
  /// skipped. Neither stops recovery of the other runs.
  @override
  Future<List<PipelineRun>> nonTerminalRuns() async {
    final perWorkspace = await _cross.fanOut(
      (db) async => [
        for (final row in await db.pipelineRunDao.nonTerminalRuns())
          ?_decodeForRecovery(row),
      ],
      onError: (workspaceId, error) => CcPersistenceLog.warning(
        'nonTerminalRuns: workspace $workspaceId skipped: '
        '${error.runtimeType}',
      ),
      backgroundWriter: 'pipeline recovery',
    );
    return [for (final runs in perWorkspace) ...runs];
  }

  /// [row] as a run, or null (logged) when it cannot be decoded.
  PipelineRun? _decodeForRecovery(PipelineRunWithSnapshot row) {
    try {
      return pipelineRunFromRowWithSnapshot(row);
    } on Object catch (e) {
      CcPersistenceLog.warning(
        'nonTerminalRuns: run ${row.run.id} in workspace ${row.run.workspaceId} '
        'skipped, it cannot be decoded: ${e.runtimeType}',
      );
      return null;
    }
  }

  @override
  Future<PipelineRun?> activeForDedupKey({
    required String pipelineId,
    required String workspaceId,
    required String dedupKey,
  }) async {
    final row = await _dao(
      workspaceId,
    ).findActiveByDedupKey(pipelineId, workspaceId, dedupKey);
    return row != null ? pipelineRunFromRowWithSnapshot(row) : null;
  }

  @override
  Future<int> activeRunCountForPipeline({
    required String workspaceId,
    required String pipelineId,
  }) => _dao(workspaceId).countActiveForPipeline(workspaceId, pipelineId);

  @override
  Future<PipelineRun?> nextQueuedRunForPipeline({
    required String workspaceId,
    required String pipelineId,
  }) async {
    final row = await _dao(
      workspaceId,
    ).findOldestQueuedForPipeline(workspaceId, pipelineId);
    return row != null ? pipelineRunFromRowWithSnapshot(row) : null;
  }

  /// CROSS-WORKSPACE BY DESIGN: the operator's all-workspace pipeline view.
  /// Every workspace-scoped surface uses [watchForWorkspace] instead.
  ///
  /// List rows, bounded: the newest [PipelineRunDao.listLimit] runs of each
  /// workspace, merged and trimmed back to that many, with only the scope
  /// keys of `state` and no pipeline snapshot (see
  /// [PipelineRunDao.listStateKeys]).
  @override
  Stream<List<PipelineRun>> watchAll() {
    return _cross
        .mergeStreams(
          (db) => db.pipelineRunDao.watchAll(),
          limit: PipelineRunDao.listLimit,
          // Concatenation does not preserve the per-workspace ordering, so the
          // merged list is re-sorted into one newest-first sequence.
          //
          // `startedAt` has one-second resolution, so runs created together tie
          // — and rowid, the tiebreak inside a workspace file, means nothing
          // ACROSS files. Falling back to the id keeps this view from
          // reshuffling identically-stamped rows on every emission; it is a
          // stable order, not a queue order. Queue position is read off
          // [watchForWorkspace], which orders within one file and can.
          sort: (a, b) {
            final byTime = b.startedAt.compareTo(a.startedAt);
            return byTime != 0 ? byTime : b.id.compareTo(a.id);
          },
        )
        .map((rows) => [for (final row in rows) pipelineRunFromRow(row)]);
  }

  /// List rows, bounded to the newest [PipelineRunDao.listLimit]: only the
  /// scope keys of `state` and no pipeline snapshot. [getRun] / [watchRun]
  /// carry the whole run.
  @override
  Stream<List<PipelineRun>> watchForWorkspace(String workspaceId) {
    return _dao(workspaceId)
        .watchForWorkspace(workspaceId)
        .map((rows) => [for (final row in rows) pipelineRunFromRow(row)]);
  }

  @override
  Stream<List<PipelineRunScopeCount>> watchScopeCounts(String workspaceId) {
    const keys = PipelineRunDao.listStateKeys;
    Map<String, Object?> scope(List<String?> values) => {
      for (final (i, key) in keys.indexed) key: ?values[i],
    };
    return _dao(workspaceId).watchScopeCounts(workspaceId).map((rows) {
      final counts = <PipelineRunScopeCount>[];
      for (final row in rows) {
        final PipelineRunStatus status;
        try {
          status = PipelineRunStatus.fromString(row.status);
        } on FormatException {
          continue; // A status this build does not know is not listed either.
        }
        counts.add(
          PipelineRunScopeCount(
            status: status,
            triggerScope: scope(row.trigger),
            stateScope: scope(row.state),
            count: row.count,
          ),
        );
      }
      return counts;
    });
  }

  @override
  Future<PipelineRunPage> olderRuns(
    String workspaceId, {
    String? beforeRunId,
    String? cursor,
    Set<PipelineRunStatus> statuses = const {},
    required int limit,
  }) async {
    final dao = _dao(workspaceId);
    final from = cursor != null
        ? _parseCursor(cursor)
        : beforeRunId != null
        ? await dao.listPositionOf(workspaceId, beforeRunId)
        : null;
    if (from == null) {
      return PipelineRunPage.empty;
    }
    final rows = await dao.olderRuns(
      workspaceId,
      beforeStartedAt: from.startedAt,
      beforeRowId: from.rowId,
      statuses: [for (final s in statuses) s.toStorageString()],
      limit: limit,
    );
    final runs = <PipelineRun>[];
    for (final row in rows) {
      try {
        runs.add(pipelineRunFromRow(row.run));
      } on FormatException catch (e) {
        CcPersistenceLog.warning(
          'olderRuns: run ${row.run.id} skipped, it cannot be decoded: '
          '${e.runtimeType}',
        );
      }
    }
    return PipelineRunPage(
      runs: runs,
      // A full page may have more behind it; a short one is the end.
      nextCursor: rows.length < limit
          ? null
          : '${rows.last.startedAt}:${rows.last.rowId}',
    );
  }

  /// A [PipelineRunPage.nextCursor] back to its list position; null when it
  /// is not one of ours.
  static ({int startedAt, int rowId})? _parseCursor(String cursor) {
    final parts = cursor.split(':');
    if (parts.length != 2) {
      return null;
    }
    final startedAt = int.tryParse(parts[0]);
    final rowId = int.tryParse(parts[1]);
    return startedAt == null || rowId == null
        ? null
        : (startedAt: startedAt, rowId: rowId);
  }

  @override
  Future<void> deleteRun(String workspaceId, String runId) async {
    final deleted = await _dao(workspaceId).deleteRun(workspaceId, runId);
    // Only drop the route when the row was actually this workspace's, so a
    // cross-workspace delete attempt cannot unroute someone else's run.
    if (deleted > 0) {
      await _routes.remove(WorkspaceRouteKind.pipelineRun, runId);
      _routeCache.remove(runId);
    }
  }

  @override
  Future<void> insertStepRun(PipelineStepRun stepRun) async {
    final dao = await _daoForMutation(stepRun.pipelineRunId);
    await dao.insertStepRun(stepRunToCompanion(stepRun));
  }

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
    await _dao(workspaceId).updateStepRun(
      id: stepRunId,
      status: status?.toStorageString(),
      inputJson: inputJson,
      outputJson: outputJson,
      spaceId: spaceId,
      errorMessage: errorMessage,
      errorStackTrace: errorStackTrace,
      finishedAt: finishedAt,
    );
  }

  @override
  Future<void> restartStepRun(
    String workspaceId,
    String stepRunId, {
    required DateTime startedAt,
  }) async {
    await _dao(workspaceId).restartStepRun(stepRunId, startedAt);
  }

  @override
  Future<void> deleteStepRun(String workspaceId, String stepRunId) async {
    await _dao(workspaceId).deleteStepRun(stepRunId);
  }

  @override
  Future<List<PipelineStepRun>> stepRunsForPipeline(
    String pipelineRunId,
  ) async {
    final dao = await _daoForRun(pipelineRunId);
    final rows = await dao?.stepRunsForPipeline(pipelineRunId);
    return rows == null ? const [] : rows.map(stepRunFromRow).toList();
  }

  @override
  Future<PipelineStepRun?> getStepRunById(
    String workspaceId,
    String stepRunId,
  ) async {
    final row = await _dao(workspaceId).getStepRunById(stepRunId);
    return row != null ? stepRunFromRow(row) : null;
  }

  @override
  Stream<List<PipelineStepRun>> watchStepRunsForPipeline(String pipelineRunId) {
    return Stream.fromFuture(_daoForRun(pipelineRunId)).asyncExpand(
      (dao) => dao == null
          ? Stream.value(const <PipelineStepRun>[])
          : dao
                .watchStepRunsForPipeline(pipelineRunId)
                .map((rows) => rows.map(stepRunFromRow).toList()),
    );
  }
}
