import 'dart:convert';

import 'package:cc_domain/features/pipelines/domain/entities/pipeline_run.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_run_attempt.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_run_status.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_step_run.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_step_status.dart';
import 'package:cc_persistence/cc_persistence.dart';
import 'package:cc_persistence/mappers/pipeline_run_mappers.dart';
import 'package:test/test.dart';

void main() {
  group('pipelineRunToCompanion / pipelineRunFromRow', () {
    final now = DateTime(2025, 1, 1);
    final finished = DateTime(2025, 1, 1, 0, 5);

    PipelineRun run0({
      PipelineRunStatus status = PipelineRunStatus.completed,
      Map<String, dynamic>? state,
      Map<String, dynamic>? triggerPayload,
      String? errorMessage,
      String? errorStackTrace,
      String? dedupKey,
      DateTime? finishedAt,
      int totalCostMicros = 0,
      int totalTokens = 0,
      bool dryRun = false,
    }) => PipelineRun(
      id: 'run-1',
      pipelineId: 'tpl',
      workspaceId: 'ws',
      status: status,
      state: state,
      triggerEventType: 'ExternalPrDetected',
      triggerPayload: triggerPayload,
      dedupKey: dedupKey,
      startedAt: now,
      finishedAt: finishedAt,
      errorMessage: errorMessage,
      errorStackTrace: errorStackTrace,
      totalCostMicros: totalCostMicros,
      totalTokens: totalTokens,
      dryRun: dryRun,
    );

    PipelineRunsTableData row0({
      String status = 'completed',
      String stateJson = '{}',
      String? triggerPayloadJson,
      String? errorMessage,
      String? errorStackTrace,
      String? dedupKey,
      DateTime? finishedAt,
      int totalCostMicros = 0,
      int totalTokens = 0,
      bool dryRun = false,
    }) => PipelineRunsTableData(
      id: 'run-1',
      pipelineId: 'tpl',
      workspaceId: 'ws',
      status: status,
      stateJson: stateJson,
      triggerEventType: 'ExternalPrDetected',
      triggerPayloadJson: triggerPayloadJson,
      startedAt: now,
      attemptCount: 1,
      attemptHistory: '[]',
      activeMs: 0,
      finishedAt: finishedAt,
      errorMessage: errorMessage,
      errorStackTrace: errorStackTrace,
      dedupKey: dedupKey,
      parentPipelineRunId: null,
      parentStepId: null,
      pipelineVersion: 1,
      totalCostMicros: totalCostMicros,
      totalTokens: totalTokens,
      dryRun: dryRun,
      isProjection: false,
    );

    test(
      'pipelineRunToCompanion maps all fields',
      timeout: const Timeout.factor(2),
      () {
        final run = run0(
          state: {'a': 1},
          triggerPayload: {'pr': 42},
          dedupKey: 'dk',
          finishedAt: finished,
          errorMessage: 'err',
          errorStackTrace: 'trace',
          totalCostMicros: 100,
          totalTokens: 500,
          dryRun: true,
        );
        final companion = pipelineRunToCompanion(run);

        expect(companion.id.value, 'run-1');
        expect(companion.pipelineId.value, 'tpl');
        expect(companion.workspaceId.value, 'ws');
        expect(companion.status.value, 'completed');
        expect(companion.stateJson.value, '{"a":1}');
        expect(companion.triggerEventType.value, 'ExternalPrDetected');
        expect(companion.triggerPayloadJson.value, '{"pr":42}');
        expect(companion.dedupKey.value, 'dk');
        expect(companion.startedAt.value, now);
        expect(companion.finishedAt.value, finished);
        expect(companion.errorMessage.value, 'err');
        expect(companion.errorStackTrace.value, 'trace');
        expect(companion.totalCostMicros.value, 100);
        expect(companion.totalTokens.value, 500);
        expect(companion.dryRun.value, isTrue);
      },
    );

    test(
      'pipelineRunToCompanion uses absent for null triggerPayload',
      timeout: const Timeout.factor(2),
      () {
        final run = run0(triggerPayload: null);
        final companion = pipelineRunToCompanion(run);
        expect(companion.triggerPayloadJson, const Value<String?>.absent());
      },
    );

    test(
      'pipelineRunFromRow maps all fields',
      timeout: const Timeout.factor(2),
      () {
        final row = row0(
          status: 'failed',
          stateJson: '{"x":2}',
          triggerPayloadJson: '{"k":"v"}',
          errorMessage: 'boom',
          errorStackTrace: 'stack',
          dedupKey: 'dk',
          finishedAt: finished,
          totalCostMicros: 200,
          totalTokens: 1000,
          dryRun: true,
        );
        final run = pipelineRunFromRow(row);

        expect(run.id, 'run-1');
        expect(run.pipelineId, 'tpl');
        expect(run.workspaceId, 'ws');
        expect(run.status, PipelineRunStatus.failed);
        expect(run.state, {'x': 2});
        expect(run.triggerEventType, 'ExternalPrDetected');
        expect(run.triggerPayload, {'k': 'v'});
        expect(run.dedupKey, 'dk');
        expect(run.startedAt, now);
        expect(run.finishedAt, finished);
        expect(run.errorMessage, 'boom');
        expect(run.errorStackTrace, 'stack');
        expect(run.totalCostMicros, 200);
        expect(run.totalTokens, 1000);
        expect(run.dryRun, isTrue);
      },
    );

    test(
      'pipelineRunFromRow handles empty stateJson',
      timeout: const Timeout.factor(2),
      () {
        final row = row0(stateJson: '');
        final run = pipelineRunFromRow(row);
        expect(run.state, isEmpty);
      },
    );

    test(
      'pipelineRunFromRow handles null triggerPayloadJson',
      timeout: const Timeout.factor(2),
      () {
        final row = row0(triggerPayloadJson: null);
        final run = pipelineRunFromRow(row);
        expect(run.triggerPayload, isNull);
      },
    );

    test(
      'round-trip: run to companion reconstructs correctly',
      timeout: const Timeout.factor(2),
      () {
        final original =
            run0(
              state: {'key': 'value'},
              triggerPayload: {'pr_number': 42},
              dedupKey: 'dk',
              finishedAt: finished,
            ).copyWith(
              attemptStartedAt: DateTime(2025, 6, 1, 17),
              attemptCount: 2,
              priorAttempts: [
                PipelineRunAttempt(
                  status: PipelineRunStatus.failed,
                  startedAt: DateTime(2025, 6, 1, 12),
                  finishedAt: DateTime(2025, 6, 1, 12, 5),
                  activeMs: 300000,
                  errorMessage: 'boom',
                ),
              ],
            );
        final companion = pipelineRunToCompanion(original);

        // Reconstruct a row from the companion (simulating what Drift would store)
        final row = PipelineRunsTableData(
          id: companion.id.value,
          pipelineId: companion.pipelineId.value,
          workspaceId: companion.workspaceId.value,
          status: companion.status.value,
          stateJson: companion.stateJson.value,
          triggerEventType: companion.triggerEventType.value,
          triggerPayloadJson: companion.triggerPayloadJson.present
              ? companion.triggerPayloadJson.value
              : null,
          startedAt: companion.startedAt.value,
          attemptStartedAt: companion.attemptStartedAt.value,
          attemptCount: companion.attemptCount.value,
          attemptHistory: companion.attemptHistory.value,
          activeMs: companion.activeMs.value,
          lastResumedAt: companion.lastResumedAt.value,
          finishedAt: companion.finishedAt.value,
          errorMessage: companion.errorMessage.value,
          errorStackTrace: companion.errorStackTrace.value,
          dedupKey: companion.dedupKey.value,
          parentPipelineRunId: companion.parentPipelineRunId.value,
          parentStepId: companion.parentStepId.value,
          pipelineVersion: companion.pipelineVersion.value,
          totalCostMicros: companion.totalCostMicros.value,
          totalTokens: companion.totalTokens.value,
          dryRun: companion.dryRun.value,
          isProjection: companion.isProjection.value,
        );

        final restored = pipelineRunFromRow(row);
        expect(restored.id, original.id);
        expect(restored.pipelineId, original.pipelineId);
        expect(restored.workspaceId, original.workspaceId);
        expect(restored.status, original.status);
        expect(restored.state, original.state);
        expect(restored.triggerPayload, original.triggerPayload);
        // A rerun's attempt stamp has to survive the round-trip, or the run
        // page falls back to the original start and the fix is invisible.
        expect(restored.attemptStartedAt, original.attemptStartedAt);
        expect(restored.attemptCount, original.attemptCount);
        // So does the attempt the rerun replaced: the row moved on from it.
        expect(restored.priorAttempts, original.priorAttempts);
      },
    );
  });

  group('stepRunToCompanion / stepRunFromRow', () {
    final now = DateTime(2025, 1, 1);

    test(
      'stepRunToCompanion maps fields',
      timeout: const Timeout.factor(2),
      () {
        final stepRun = PipelineStepRun(
          id: 'sr-1',
          pipelineRunId: 'pr-1',
          stepId: 'review',
          status: PipelineStepStatus.completed,
          inputJson: '{"a":1}',
          outputJson: '{"b":2}',
          errorMessage: null,
          attemptCount: 2,
          startedAt: now,
          finishedAt: now.add(const Duration(seconds: 5)),
        );
        final companion = stepRunToCompanion(stepRun);

        expect(companion.id.value, 'sr-1');
        expect(companion.pipelineRunId.value, 'pr-1');
        expect(companion.stepId.value, 'review');
        expect(companion.status.value, 'completed');
        expect(companion.inputJson.value, '{"a":1}');
        expect(companion.startedAt.value, now);
      },
    );

    test('stepRunFromRow maps fields', timeout: const Timeout.factor(2), () {
      final row = PipelineStepRunsTableData(
        id: 'sr-1',
        pipelineRunId: 'pr-1',
        stepId: 'review',
        status: 'failed',
        inputJson: '{"a":1}',
        outputJson: null,
        errorMessage: 'boom',
        errorStackTrace: null,
        attemptCount: 3,
        attemptHistory: jsonEncode([
          {
            'status': 'failed',
            'started_at': '2024-12-31T23:00:00.000',
            'finished_at': '2025-01-01T00:00:00.000',
            'error_message': 'earlier boom',
          },
        ]),
        startedAt: now,
        finishedAt: now,
      );
      final stepRun = stepRunFromRow(row);

      expect(stepRun.id, 'sr-1');
      expect(stepRun.pipelineRunId, 'pr-1');
      expect(stepRun.stepId, 'review');
      expect(stepRun.status, PipelineStepStatus.failed);
      expect(stepRun.inputJson, '{"a":1}');
      expect(stepRun.outputJson, isNull);
      expect(stepRun.errorMessage, 'boom');
      expect(stepRun.attemptCount, 3);
      expect(stepRun.priorAttempts, hasLength(1));
      expect(stepRun.priorAttempts.single.status, PipelineStepStatus.failed);
      expect(stepRun.priorAttempts.single.errorMessage, 'earlier boom');
    });

    test(
      'stepRunFromRow treats a malformed attempt archive as empty',
      timeout: const Timeout.factor(2),
      () {
        final row = PipelineStepRunsTableData(
          id: 'sr-1',
          pipelineRunId: 'pr-1',
          stepId: 'review',
          status: 'failed',
          inputJson: null,
          outputJson: null,
          errorMessage: 'boom',
          errorStackTrace: null,
          attemptCount: 0,
          attemptHistory: '{not a list',
          startedAt: now,
          finishedAt: now,
        );
        expect(stepRunFromRow(row).priorAttempts, isEmpty);
      },
    );
  });
}
