import 'package:cc_domain/core/domain/entities/run_transcript.dart';
import 'package:cc_domain/core/domain/repositories/run_transcript_repository.dart';
import 'package:cc_domain/core/domain/value_objects/transcript_segment.dart';
import 'package:cc_domain/features/messaging/domain/repositories/messaging_repository.dart';

/// One run's recorded activity for replay, from whichever store holds it.
///
/// * Subagent runs: `RunTranscriptRecorder` → a run-owned transcript by
///   child run id (no message of their own).
/// * Top-level runs: turn is a space message (`messageId == runLog.id`)
///   that owns the transcript; read back as `metadata['segments']`.
///
/// Live: `ActiveStreamRegistry` covers both (shared id). Returns the run's
/// own transcript when present (`complete` drives crash normalization),
/// else message-backed segments.
Future<({List<TranscriptSegment> segments, RunTranscript? row})> loadRunReplay(
  String workspaceId,
  String runId, {
  required RunTranscriptRepository? transcripts,
  required MessagingRepository messaging,
  required Future<bool> Function(String workspaceId, String spaceId)
  spaceInWorkspace,
}) async {
  final row = await transcripts?.getForRun(workspaceId, runId);
  if (row != null) {
    return (segments: row.segments, row: row);
  }
  final message = await messaging.getMessageById(workspaceId, runId);
  // Keyed by id alone, so the owning space is the isolation check — the
  // same rule `messaging.getMessageById` applies.
  if (message == null ||
      !await spaceInWorkspace(workspaceId, message.spaceId)) {
    return (segments: const <TranscriptSegment>[], row: null);
  }
  return (segments: decodeTranscript(message.metadata?['segments']), row: null);
}
