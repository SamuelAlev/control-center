import 'package:cc_domain/features/pipelines/domain/entities/pipeline_run.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_run_status.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_step_run.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_step_status.dart';

/// One attempt of a pipeline run as its page lists it: an archived one, or
/// the one the run is on.
class PipelineRunAttemptEntry {
  /// Creates a [PipelineRunAttemptEntry].
  const PipelineRunAttemptEntry({
    required this.number,
    required this.status,
    required this.startedAt,
    required this.activeDuration,
    required this.isCurrent,
    this.finishedAt,
    this.errorMessage,
  });

  /// Which attempt this is, 1-based.
  final int number;

  /// The run's status in this attempt. A superseded attempt with a status
  /// that is not terminal never settled ([wasInterrupted]).
  final PipelineRunStatus status;

  /// When the attempt began.
  final DateTime startedAt;

  /// When the attempt settled, or null when it has not or never did.
  final DateTime? finishedAt;

  /// The attempt's own active run time.
  final Duration activeDuration;

  /// The failure the attempt ended with, if any.
  final String? errorMessage;

  /// Whether this is the attempt the run is on.
  final bool isCurrent;

  /// Whether the attempt was replaced before it settled (the server stopped
  /// underneath it).
  bool get wasInterrupted => !isCurrent && !status.isTerminal;
}

/// The attempts of [run] that are on record, oldest first, ending with the
/// one it is on. [now] times a running attempt.
///
/// A run re-opened before attempts were archived has fewer entries than its
/// attempt count: the ones nothing recorded are not invented.
List<PipelineRunAttemptEntry> pipelineRunAttemptEntries(
  PipelineRun run,
  DateTime now,
) {
  final prior = run.priorAttempts;
  final firstNumber = run.attemptCount - prior.length;
  var earlierMs = 0;
  for (final attempt in prior) {
    earlierMs += attempt.activeMs;
  }
  final ownMs = run.activeDurationAt(now).inMilliseconds - earlierMs;
  return [
    for (var i = 0; i < prior.length; i++)
      if (firstNumber + i >= 1)
        PipelineRunAttemptEntry(
          number: firstNumber + i,
          status: prior[i].status,
          startedAt: prior[i].startedAt,
          finishedAt: prior[i].finishedAt,
          activeDuration: Duration(milliseconds: prior[i].activeMs),
          errorMessage: prior[i].errorMessage,
          isCurrent: false,
        ),
    PipelineRunAttemptEntry(
      number: run.attemptCount,
      status: run.status,
      startedAt: run.currentAttemptStartedAt,
      finishedAt: run.finishedAt,
      activeDuration: Duration(milliseconds: ownMs < 0 ? 0 : ownMs),
      errorMessage: run.errorMessage,
      isCurrent: true,
    ),
  ];
}

/// [stepRuns] as attempt [number] of [run] left them, for a superseded
/// attempt that is on record; [stepRuns] unchanged for the current attempt
/// or one that is not.
///
/// Each step shows its last firing that began before the next attempt did: a
/// step that attempt re-fired shows that try, a step that had already
/// finished keeps its result, and a step first reached by a later attempt is
/// left out. A firing that was still open when the attempt was replaced reads
/// as cancelled at that moment. Archived firings carry no output.
List<PipelineStepRun> pipelineStepRunsAsOfAttempt(
  PipelineRun run,
  int number,
  List<PipelineStepRun> stepRuns,
) {
  final entries = pipelineRunAttemptEntries(run, run.currentAttemptStartedAt);
  final at = entries.indexWhere((e) => e.number == number);
  if (at < 0 || entries[at].isCurrent) {
    return stepRuns;
  }
  // When the next attempt began, which is when this one stopped being live.
  final cutoff = entries[at + 1].startedAt;
  final result = <PipelineStepRun>[];
  for (final row in stepRuns) {
    if (row.startedAt.isBefore(cutoff)) {
      result.add(row);
      continue;
    }
    final index = row.priorAttempts.lastIndexWhere(
      (a) => a.startedAt.isBefore(cutoff),
    );
    if (index < 0) {
      continue;
    }
    final firing = row.priorAttempts[index];
    final open = firing.wasInterrupted;
    result.add(
      PipelineStepRun(
        id: row.id,
        pipelineRunId: row.pipelineRunId,
        stepId: row.stepId,
        status: open ? PipelineStepStatus.cancelled : firing.status,
        inputJson: row.inputJson,
        spaceId: row.spaceId,
        errorMessage: firing.errorMessage,
        attemptCount: row.attemptCount,
        priorAttempts: row.priorAttempts.sublist(0, index),
        startedAt: firing.startedAt,
        finishedAt: firing.finishedAt ?? (open ? cutoff : null),
      ),
    );
  }
  return result;
}
