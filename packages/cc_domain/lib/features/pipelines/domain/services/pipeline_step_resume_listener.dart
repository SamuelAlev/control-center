import 'dart:async';

import 'package:cc_domain/core/domain/events/agent_events.dart';
import 'package:cc_domain/core/domain/events/domain_event_bus.dart';
import 'package:cc_domain/core/domain/repositories/agent_run_log_repository.dart';
import 'package:cc_domain/core/logging/cc_domain_log.dart';
import 'package:cc_domain/features/dispatch/domain/value_objects/run_end_reason.dart';
import 'package:cc_domain/features/pipelines/domain/services/pipeline_engine.dart';

/// Asks the engine to resume a suspended pipeline step whenever one of its
/// agent runs settles. Replaces the ticket-based `TicketResumeListener`:
/// the work surface is now a hidden conversation and the output contract lives
/// on the `AgentRunLog`, so step completion keys off runs, not tickets.
///
/// Listens to [AgentRunSettled] (published after the run's terminal write),
/// resolves the finished run's pipeline coupling and calls
/// [PipelineEngine.resumeStep], which harvests the step's `outputJson` and
/// advances it once no run of the step's current attempt still works.
class PipelineStepResumeListener {
  /// Creates a [PipelineStepResumeListener].
  PipelineStepResumeListener({
    required this._eventBus,
    required AgentRunLogRepository runLogRepository,
    required this._engine,
  }) : _runLogs = runLogRepository;

  final DomainEventBus _eventBus;
  final AgentRunLogRepository _runLogs;
  final PipelineEngine _engine;

  StreamSubscription<AgentRunSettled>? _sub;

  /// Start listening for settled agent runs.
  void start() {
    _sub = _eventBus.on<AgentRunSettled>().listen(_onCompleted);
  }

  /// Stop listening.
  void dispose() {
    _sub?.cancel();
  }

  Future<void> _onCompleted(AgentRunSettled event) async {
    // The server went away under the run (a shutdown, or the reaper at the
    // next boot): not the step's outcome. The step stays `running`, and boot
    // recovery (`resumeAll`) fires it again as a new attempt.
    if (event.endReason == RunEndReason.serverStopped) {
      return;
    }
    final runId = event.runId;
    final workspaceId = event.workspaceId;
    try {
      final run = await _runLogs.getById(workspaceId, runId);
      if (run == null) {
        return;
      }
      final pipelineRunId = run.pipelineRunId;
      final stepId = run.pipelineStepId;
      // Only pipeline-dispatched runs drive step resume.
      if (pipelineRunId == null || stepId == null) {
        return;
      }
      // Whether the step may settle is the engine's to judge, under the
      // step's lock: not while a run of its current attempt still works
      // (`PipelineEngine.resumeStep`). The event is published after this
      // run's terminal write, so the engine reads it as settled; each
      // settlement asks, so the last run of the attempt resumes the step.
      await _engine.resumeStep(pipelineRunId: pipelineRunId, stepId: stepId);
    } on Object catch (e, st) {
      CcDomainLog.error(
        'PipelineStepResumeListener: Failed to resume step',
        e,
        st,
      );
    }
  }
}
