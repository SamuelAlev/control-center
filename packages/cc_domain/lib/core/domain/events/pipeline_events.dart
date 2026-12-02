import 'package:cc_domain/core/domain/events/domain_event_bus.dart';

/// Fired when a pipeline run completes.
class PipelineRunCompleted implements DomainEvent {
  /// Creates a [PipelineRunCompleted].
  const PipelineRunCompleted({
    required this.workspaceId,
    required this.pipelineRunId,
    required this.templateId,
    required this.occurredAt,
  });

  /// The workspace the run belongs to. Required, never optional: pipeline
  /// runs and step runs live in a per-workspace database file, so a listener
  /// that cannot scope the event cannot route or filter it.
  final String workspaceId;

  /// Pipeline run identifier.
  final String pipelineRunId;

  /// Template that was instantiated.
  final String templateId;

  @override
  final DateTime occurredAt;
}

/// Fired when a pipeline run is cancelled (by the user or the system).
///
/// Distinct from [PipelineRunFailed]: cancellation is a deliberate stop, not an
/// error. Emitted so listeners that finalize work tied to a run (e.g. the
/// meeting-summary reconciler) can release it in-session instead of leaving it
/// stranded until the next startup sweep.
class PipelineRunCancelled implements DomainEvent {
  /// Creates a [PipelineRunCancelled].
  const PipelineRunCancelled({
    required this.workspaceId,
    required this.pipelineRunId,
    required this.templateId,
    required this.occurredAt,
  });

  /// The workspace the run belongs to. Required, never optional: pipeline
  /// runs and step runs live in a per-workspace database file, so a listener
  /// that cannot scope the event cannot route or filter it.
  final String workspaceId;

  /// Pipeline run identifier.
  final String pipelineRunId;

  /// Template that was instantiated.
  final String templateId;

  @override
  final DateTime occurredAt;
}

/// Fired when a pipeline run fails.
class PipelineRunFailed implements DomainEvent {
  /// Creates a [PipelineRunFailed].
  const PipelineRunFailed({
    required this.workspaceId,
    required this.pipelineRunId,
    required this.templateId,
    required this.errorMessage,
    required this.occurredAt,
  });

  /// The workspace the run belongs to. Required, never optional: pipeline
  /// runs and step runs live in a per-workspace database file, so a listener
  /// that cannot scope the event cannot route or filter it.
  final String workspaceId;

  /// Pipeline run identifier.
  final String pipelineRunId;

  /// Template that was instantiated.
  final String templateId;

  /// What went wrong.
  final String errorMessage;

  @override
  final DateTime occurredAt;
}

/// Fired by the `pipeline.notify` step body when a pipeline explicitly
/// requests a user-facing completion or status notification.
class PipelineNotificationRequested implements DomainEvent {
  /// Creates a [PipelineNotificationRequested].
  const PipelineNotificationRequested({
    required this.workspaceId,
    required this.pipelineRunId,
    required this.templateId,
    required this.stepId,
    required this.title,
    required this.body,
    required this.occurredAt,
    this.requestedByUserId,
    this.repoOwner,
    this.repoName,
    this.prNumber,
    this.prTab,
    this.spaceId,
  });

  /// Owning workspace.
  final String workspaceId;

  /// Pipeline run that emitted the notification.
  final String pipelineRunId;

  /// Pipeline template id.
  final String templateId;

  /// Step definition id within [templateId].
  final String stepId;

  /// Rendered headline for the notification.
  final String title;

  /// Rendered secondary body line for the notification.
  final String body;

  /// Optional user id of the requester to target (`for_user_id`).
  final String? requestedByUserId;

  /// Optional pull-request repository owner for PR deep-linking.
  final String? repoOwner;

  /// Optional pull-request repository name for PR deep-linking.
  final String? repoName;

  /// Optional pull-request number for PR deep-linking.
  final int? prNumber;

  /// Optional PR detail tab identifier (`pr.reviewArtifact`, `pr.diff`, ...).
  final String? prTab;

  /// Optional visible space id for space deep-linking when not targeting a PR.
  final String? spaceId;

  @override
  final DateTime occurredAt;
}
