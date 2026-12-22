part of 'dispatch_session.dart';

/// Which history a run continues: whether the agent changed lanes since its
/// last run, and where the harness keeps and resumes its transcript.
extension _DispatchSessionHistory on DispatchSession {
  /// Reads the agent's last run in the conversation: true when it ran on
  /// another adapter than this run's. A lookup that fails counts as no
  /// change. Rows of another run role, and rows a run records for its own
  /// native children (a parent row of the same role), are not this role's
  /// runs.
  Future<bool> _laneChangedSinceLastRun() async {
    final repo = deps.runLogRepo;
    if (repo == null || freshHistory) {
      return false;
    }
    try {
      final rows = await repo
          .watchByConversation(workspaceId, conversationId)
          .first;
      final byId = {for (final r in rows) r.id: r};
      AgentRunLog? last;
      for (final row in rows) {
        if (row.id == runLogId || row.runRole != runRole) {
          continue;
        }
        final parent = row.parentRunId == null ? null : byId[row.parentRunId];
        if (parent != null && parent.runRole == runRole) {
          continue;
        }
        if (last == null || row.startedAt.isAfter(last.startedAt)) {
          last = row;
        }
      }
      final adapter = last?.adapter;
      return adapter != null &&
          adapter.isNotEmpty &&
          adapter != actor.settings.adapterId;
    } on Object catch (e) {
      CcInfraLog.warning('dispatch $dispatchId: lane lookup failed: $e');
      return false;
    }
  }

  /// Where this run's history is persisted, or null when it is not.
  ///
  /// Keyed by run role as well as conversation: the agent and the checker
  /// of one conversation hold two different histories — they saw different
  /// tool results and were given different instructions, so merging them
  /// would hand each the other's reasoning as its own. Null for a
  /// [freshHistory] run. A run whose lane changed since the role's last run
  /// saves here too, over
  /// the transcript from before the detour, but resumes nothing
  /// ([_resumeTranscriptKey]).
  String? get _transcriptKey {
    if (freshHistory ||
        deps.transcriptStore == null ||
        workspaceId.isEmpty ||
        conversationId.isEmpty) {
      return null;
    }
    return FileHarnessTranscriptStore.keyFor(
      workspaceId: workspaceId,
      conversationId: conversationId,
      runRole: runRole,
    );
  }

  /// Where this run's history is resumed from: [_transcriptKey], but null
  /// for a run whose lane changed since the role's last run. The new lane
  /// starts a fresh native session and gets its history as on a first run;
  /// the transcript there is from before the detour and lacks its work.
  String? get _resumeTranscriptKey => _laneChanged ? null : _transcriptKey;
}
