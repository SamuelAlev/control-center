import 'package:cc_domain/features/pipelines/domain/entities/pipeline_run_status.dart';

/// One superseded attempt of a pipeline run, archived when the run is
/// re-opened for another go (the Retry button, or a crash-resume that re-fires
/// interrupted steps).
///
/// A re-run keeps the run's row, so without this the previous attempt's
/// outcome — how it ended, when, after how much work — is overwritten by the
/// next one. The current attempt is never in the archive: it is the run
/// itself. Which firing of each step belonged to an attempt follows from the
/// step rows' own archives and the attempt's [startedAt].
class PipelineRunAttempt {
  /// Creates a [PipelineRunAttempt].
  const PipelineRunAttempt({
    required this.status,
    required this.startedAt,
    this.finishedAt,
    this.activeMs = 0,
    this.errorMessage,
  });

  /// Decodes an archived attempt from its JSON map.
  factory PipelineRunAttempt.fromJson(Map<String, dynamic> json) {
    return PipelineRunAttempt(
      status: PipelineRunStatus.fromString(
        json['status'] as String? ?? 'pending',
      ),
      startedAt: json['started_at'] is String
          ? DateTime.parse(json['started_at'] as String)
          : DateTime.fromMillisecondsSinceEpoch(0),
      finishedAt: json['finished_at'] is String
          ? DateTime.parse(json['finished_at'] as String)
          : null,
      activeMs: (json['active_ms'] as num?)?.toInt() ?? 0,
      errorMessage: json['error_message'] as String?,
    );
  }

  /// The status the run was in when the attempt was replaced: `failed` or
  /// `cancelled` for an operator retry, or a still-open status when a
  /// crash-resume re-fired the run's steps — read that case as "interrupted".
  final PipelineRunStatus status;

  /// When the attempt began.
  final DateTime startedAt;

  /// When the attempt settled, or null when it never did (interrupted).
  final DateTime? finishedAt;

  /// The attempt's own active run time in milliseconds: the run's active
  /// total when it was archived, less what earlier attempts had accumulated.
  final int activeMs;

  /// The failure the attempt ended with, if any.
  final String? errorMessage;

  /// Whether the attempt never settled — the server stopped underneath it.
  bool get wasInterrupted => !status.isTerminal;

  /// Serializes to a JSON map (the shape stored in the run's
  /// `attempt_history` column and carried on the wire).
  Map<String, dynamic> toJson() => {
    'status': status.toStorageString(),
    'started_at': startedAt.toIso8601String(),
    if (finishedAt != null) 'finished_at': finishedAt!.toIso8601String(),
    'active_ms': activeMs,
    if (errorMessage != null) 'error_message': errorMessage,
  };

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PipelineRunAttempt &&
          runtimeType == other.runtimeType &&
          status == other.status &&
          startedAt == other.startedAt &&
          finishedAt == other.finishedAt &&
          activeMs == other.activeMs &&
          errorMessage == other.errorMessage;

  @override
  int get hashCode =>
      Object.hash(status, startedAt, finishedAt, activeMs, errorMessage);
}
