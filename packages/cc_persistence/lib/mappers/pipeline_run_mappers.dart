import 'dart:convert';

import 'package:cc_domain/features/pipelines/domain/entities/pipeline_definition.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_run.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_run_attempt.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_run_status.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_step_attempt.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_step_run.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_step_status.dart';
import 'package:cc_persistence/database/daos/pipeline_run_dao.dart';
import 'package:cc_persistence/database/workspace/workspace_database.dart';
import 'package:drift/drift.dart';

/// Converts a domain [PipelineRun] to a Drift companion for insert. The
/// pipeline graph is not part of it: see [pipelineRunSnapshotJson].
PipelineRunsTableCompanion pipelineRunToCompanion(PipelineRun run) {
  return PipelineRunsTableCompanion(
    id: Value(run.id),
    pipelineId: Value(run.pipelineId),
    workspaceId: Value(run.workspaceId),
    status: Value(run.status.toStorageString()),
    stateJson: Value(jsonEncode(run.state)),
    triggerEventType: Value(run.triggerEventType),
    triggerPayloadJson: run.triggerPayload != null
        ? Value(jsonEncode(run.triggerPayload))
        : const Value.absent(),
    dedupKey: Value(run.dedupKey),
    startedAt: Value(run.startedAt),
    attemptStartedAt: Value(run.attemptStartedAt),
    attemptCount: Value(run.attemptCount),
    attemptHistory: Value(
      jsonEncode([for (final a in run.priorAttempts) a.toJson()]),
    ),
    finishedAt: Value(run.finishedAt),
    activeMs: Value(run.activeMs),
    lastResumedAt: Value(run.lastResumedAt),
    errorMessage: Value(run.errorMessage),
    errorStackTrace: Value(run.errorStackTrace),
    parentPipelineRunId: Value(run.parentPipelineRunId),
    parentStepId: Value(run.parentStepId),
    pipelineVersion: Value(run.pipelineVersion),
    totalCostMicros: Value(run.totalCostMicros),
    totalTokens: Value(run.totalTokens),
    dryRun: Value(run.dryRun),
    isProjection: Value(run.isProjection),
    maxCostMicros: Value(run.maxCostMicros),
  );
}

/// The `pipeline_run_snapshots` value for [run]: its pinned graph, encoded,
/// or null when it has none.
String? pipelineRunSnapshotJson(PipelineRun run) {
  final snapshot = run.pipelineSnapshot;
  return snapshot == null ? null : jsonEncode(snapshot.toJson());
}

/// Converts a domain [PipelineRun] to a Drift companion for UPDATE.
///
/// Identical to [pipelineRunToCompanion] except that the columns a caller's
/// snapshot must never speak for are left absent, so an update writes nothing
/// to them:
///
/// * `state_json` — merged by `PipelineRunDao.updateRunState` under the engine's
///   per-run state lock, from branches a terminal transition never saw.
/// * `is_projection` — fixed by the reporter that inserted the row.
/// * `total_cost_micros` / `total_tokens` — accumulated by
///   `PipelineRunDao.incrementRunCost` as each dispatched agent finishes, which is
///   the same instant the run completes.
/// * `max_cost_micros` — copied from the pipeline at insert and raised only by
///   the conditional write of `PipelineRunCapStore.raiseCap`; a snapshot read
///   before a raise would put the old cap back.
///
/// Writing them from an in-memory [PipelineRun] is a lost update: the value
/// being written was read before the other writer's, and the row ends up
/// holding the older one.
PipelineRunsTableCompanion pipelineRunToUpdateCompanion(PipelineRun run) {
  final full = pipelineRunToCompanion(run);
  return full.copyWith(
    stateJson: const Value.absent(),
    isProjection: const Value.absent(),
    totalCostMicros: const Value.absent(),
    totalTokens: const Value.absent(),
    maxCostMicros: const Value.absent(),
  );
}

/// Converts a run read with its snapshot row to a full domain [PipelineRun].
PipelineRun pipelineRunFromRowWithSnapshot(PipelineRunWithSnapshot row) =>
    pipelineRunFromRow(row.run, row.snapshot?.pipelineSnapshotJson);

/// Converts a Drift row to a domain [PipelineRun], with the pinned graph
/// decoded from [pipelineSnapshotJson] when the read joined it. A list row
/// has none, and its [PipelineRun.pipelineSnapshot] is null.
PipelineRun pipelineRunFromRow(
  PipelineRunsTableData row, [
  String? pipelineSnapshotJson,
]) {
  final state = row.stateJson.isNotEmpty
      ? jsonDecode(row.stateJson) as Map<String, dynamic>
      : <String, dynamic>{};
  final triggerPayload = row.triggerPayloadJson != null
      ? jsonDecode(row.triggerPayloadJson!) as Map<String, dynamic>
      : null;

  return PipelineRun(
    id: row.id,
    pipelineId: row.pipelineId,
    workspaceId: row.workspaceId,
    status: PipelineRunStatus.fromString(row.status),
    state: state,
    triggerEventType: row.triggerEventType,
    triggerPayload: triggerPayload,
    dedupKey: row.dedupKey,
    startedAt: row.startedAt,
    attemptStartedAt: row.attemptStartedAt,
    attemptCount: row.attemptCount,
    priorAttempts: _runAttemptHistoryFromJson(row.attemptHistory),
    finishedAt: row.finishedAt,
    activeMs: row.activeMs,
    lastResumedAt: row.lastResumedAt,
    errorMessage: row.errorMessage,
    errorStackTrace: row.errorStackTrace,
    parentPipelineRunId: row.parentPipelineRunId,
    parentStepId: row.parentStepId,
    pipelineVersion: row.pipelineVersion,
    pipelineSnapshot: _snapshotFromJson(pipelineSnapshotJson),
    totalCostMicros: row.totalCostMicros,
    totalTokens: row.totalTokens,
    dryRun: row.dryRun,
    isProjection: row.isProjection,
    maxCostMicros: row.maxCostMicros,
  );
}

/// Decodes `pipeline_snapshot_json`. A malformed one degrades to none, and the
/// engine does not execute a run without one.
PipelineDefinition? _snapshotFromJson(String? json) {
  if (json == null || json.isEmpty) {
    return null;
  }
  try {
    final decoded = jsonDecode(json);
    return decoded is Map<String, dynamic>
        ? PipelineDefinition.fromJson(decoded)
        : null;
  } on Object {
    return null;
  }
}

/// Converts a Drift step run row to a domain [PipelineStepRun].
PipelineStepRun stepRunFromRow(PipelineStepRunsTableData row) {
  return PipelineStepRun(
    id: row.id,
    pipelineRunId: row.pipelineRunId,
    stepId: row.stepId,
    status: PipelineStepStatus.fromString(row.status),
    inputJson: row.inputJson,
    outputJson: row.outputJson,
    spaceId: row.spaceId,
    errorMessage: row.errorMessage,
    attemptCount: row.attemptCount,
    priorAttempts: _attemptHistoryFromJson(row.attemptHistory),
    startedAt: row.startedAt,
    finishedAt: row.finishedAt,
  );
}

/// Decodes a run's `attempt_history` column (a JSON list of attempt maps). A
/// malformed payload degrades to no history rather than breaking the read of
/// the run itself.
List<PipelineRunAttempt> _runAttemptHistoryFromJson(String raw) {
  try {
    final decoded = jsonDecode(raw);
    if (decoded is! List) {
      return const [];
    }
    return [
      for (final e in decoded.whereType<Map<Object?, Object?>>())
        PipelineRunAttempt.fromJson(e.cast<String, dynamic>()),
    ];
  } on Object {
    return const [];
  }
}

/// Decodes the `attempt_history` column (a JSON list of attempt maps). A
/// malformed payload degrades to no history rather than breaking the read of
/// the step run itself.
List<PipelineStepAttempt> _attemptHistoryFromJson(String raw) {
  try {
    final decoded = jsonDecode(raw);
    if (decoded is! List) {
      return const [];
    }
    return [
      for (final e in decoded.whereType<Map<Object?, Object?>>())
        PipelineStepAttempt.fromJson(e.cast<String, dynamic>()),
    ];
  } on Object {
    return const [];
  }
}

/// Converts a domain [PipelineStepRun] to a Drift companion for insert.
PipelineStepRunsTableCompanion stepRunToCompanion(PipelineStepRun stepRun) {
  return PipelineStepRunsTableCompanion(
    id: Value(stepRun.id),
    pipelineRunId: Value(stepRun.pipelineRunId),
    stepId: Value(stepRun.stepId),
    status: Value(stepRun.status.toStorageString()),
    inputJson: Value(stepRun.inputJson),
    // A row inserted already-terminal carries its output with it: the reason
    // a bypassed step was skipped has no later update to arrive in.
    outputJson: Value(stepRun.outputJson),
    spaceId: Value(stepRun.spaceId),
    startedAt: Value(stepRun.startedAt),
    // Round-trip finishedAt so a row inserted already-terminal (e.g. a router
    // branch recorded as `skipped`) doesn't read back as still running.
    finishedAt: Value(stepRun.finishedAt),
  );
}
