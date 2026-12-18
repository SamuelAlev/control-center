import 'package:cc_domain/features/pipelines/domain/entities/pipeline_run.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_run_attempt.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_run_status.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_step_attempt.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_step_run.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_step_status.dart';
import 'package:cc_domain/features/pipelines/domain/services/pipeline_run_attempts.dart';
import 'package:test/test.dart';

void main() {
  final t0 = DateTime.utc(2026, 12, 14, 10);
  DateTime at(int minutes) => t0.add(Duration(minutes: minutes));

  // Attempt 1 failed after 5 active minutes, attempt 2 was interrupted after
  // 3 more, attempt 3 is running.
  PipelineRun run() => PipelineRun(
    id: 'run-1',
    pipelineId: 'pr_review',
    workspaceId: 'ws-1',
    status: PipelineRunStatus.running,
    startedAt: at(0),
    attemptStartedAt: at(40),
    attemptCount: 3,
    activeMs: const Duration(minutes: 8).inMilliseconds,
    lastResumedAt: at(40),
    priorAttempts: [
      PipelineRunAttempt(
        status: PipelineRunStatus.failed,
        startedAt: at(0),
        finishedAt: at(5),
        activeMs: const Duration(minutes: 5).inMilliseconds,
        errorMessage: 'review failed',
      ),
      PipelineRunAttempt(
        status: PipelineRunStatus.running,
        startedAt: at(20),
        activeMs: const Duration(minutes: 3).inMilliseconds,
      ),
    ],
  );

  PipelineStepRun step(
    String id,
    PipelineStepStatus status,
    int startedAt, {
    int? finishedAt,
    List<PipelineStepAttempt> prior = const [],
  }) => PipelineStepRun(
    id: 'sr-$id',
    pipelineRunId: 'run-1',
    stepId: id,
    status: status,
    outputJson: '{"ok":true}',
    startedAt: at(startedAt),
    finishedAt: finishedAt == null ? null : at(finishedAt),
    priorAttempts: prior,
  );

  group('pipelineRunAttemptEntries', () {
    test('lists the archived attempts, then the one the run is on', () {
      final entries = pipelineRunAttemptEntries(run(), at(42));

      expect(entries.map((e) => e.number), [1, 2, 3]);
      expect(entries[0].status, PipelineRunStatus.failed);
      expect(entries[0].activeDuration, const Duration(minutes: 5));
      expect(entries[0].errorMessage, 'review failed');
      expect(entries[0].wasInterrupted, isFalse);
      expect(entries[1].wasInterrupted, isTrue);
      expect(entries[2].isCurrent, isTrue);
      expect(entries[2].startedAt, at(40));
      expect(
        entries[2].activeDuration,
        const Duration(minutes: 2),
        reason: 'the current attempt reports its own time, not the run total',
      );
    });

    test('a run with no archive lists only the attempt it is on', () {
      final upgraded = PipelineRun(
        id: 'run-2',
        pipelineId: 'pr_review',
        workspaceId: 'ws-1',
        status: PipelineRunStatus.completed,
        startedAt: at(0),
        attemptStartedAt: at(30),
        attemptCount: 4,
        activeMs: 1000,
      );

      final entries = pipelineRunAttemptEntries(upgraded, at(60));

      expect(entries.single.number, 4);
      expect(entries.single.isCurrent, isTrue);
    });

    test('archivedAttempt keeps only the time the attempt added', () {
      final archived = run()
          .copyWith(
            status: PipelineRunStatus.failed,
            finishedAt: at(45),
            errorMessage: 'boom',
            activeMs: const Duration(minutes: 12).inMilliseconds,
            lastResumedAt: null,
          )
          .archivedAttempt();

      expect(archived.status, PipelineRunStatus.failed);
      expect(archived.startedAt, at(40));
      expect(archived.finishedAt, at(45));
      expect(archived.activeMs, const Duration(minutes: 4).inMilliseconds);
      expect(archived.errorMessage, 'boom');
      expect(PipelineRunAttempt.fromJson(archived.toJson()), archived);
    });
  });

  group('pipelineStepRunsAsOfAttempt', () {
    final steps = [
      // Finished in attempt 1 and never re-fired.
      step('prepare', PipelineStepStatus.completed, 0, finishedAt: 1),
      // Failed in attempt 1, interrupted in attempt 2, running in attempt 3.
      step(
        'review',
        PipelineStepStatus.running,
        41,
        prior: [
          PipelineStepAttempt(
            status: PipelineStepStatus.failed,
            startedAt: at(1),
            finishedAt: at(5),
            errorMessage: 'review failed',
          ),
          PipelineStepAttempt(
            status: PipelineStepStatus.running,
            startedAt: at(21),
          ),
        ],
      ),
      // First reached by attempt 3.
      step('publish', PipelineStepStatus.pending, 42),
    ];

    test('the current attempt is the rows as they are', () {
      expect(pipelineStepRunsAsOfAttempt(run(), 3, steps), same(steps));
    });

    test('an attempt nothing recorded is the rows as they are', () {
      expect(pipelineStepRunsAsOfAttempt(run(), 9, steps), same(steps));
    });

    test('a superseded attempt shows each step as that attempt left it', () {
      final first = pipelineStepRunsAsOfAttempt(run(), 1, steps);

      expect(first.map((s) => s.stepId), ['prepare', 'review']);
      expect(first[0], same(steps[0]));
      expect(first[1].id, 'sr-review');
      expect(first[1].status, PipelineStepStatus.failed);
      expect(first[1].startedAt, at(1));
      expect(first[1].finishedAt, at(5));
      expect(first[1].errorMessage, 'review failed');
      expect(first[1].priorAttempts, isEmpty);
      expect(first[1].outputJson, isNull);
    });

    test('a firing left open reads as cancelled when it was replaced', () {
      final second = pipelineStepRunsAsOfAttempt(run(), 2, steps);

      expect(second.map((s) => s.stepId), ['prepare', 'review']);
      expect(second[1].status, PipelineStepStatus.cancelled);
      expect(second[1].startedAt, at(21));
      expect(second[1].finishedAt, at(40));
      expect(second[1].priorAttempts, hasLength(1));
    });
  });
}
