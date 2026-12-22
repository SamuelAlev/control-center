part of 'messaging_service.dart';

/// A step's named stream, found again by its title.
extension _MessagingStreamReuse on MessagingService {
  /// The open root of [spaceId] titled [title] (trimmed, any case), set to
  /// the caller's [mode], [runSettings], [instructions] and [skills], or
  /// null when there is none.
  ///
  /// Matches only ACTIVE roots: an archived thread was closed deliberately,
  /// and reopening it by writing into it would be a stranger decision than
  /// opening a fresh one; a child conversation is its parent's, never a
  /// step's stream.
  Future<String?> _reusedStream(
    ConversationRepository repo, {
    required String workspaceId,
    required String spaceId,
    required String title,
    required Mode mode,
    required RunSettings? runSettings,
    required String? instructions,
    required List<String>? skills,
  }) async {
    final wanted = title.trim().toLowerCase();
    final siblings = await repo.listForSpace(
      workspaceId: workspaceId,
      spaceId: spaceId,
      rootsOnly: true,
    );
    for (final c in siblings) {
      if (c.isArchived ||
          c.isThread ||
          c.title.trim().toLowerCase() != wanted) {
        continue;
      }
      // The caller's mode, model, instructions and skills, not what an
      // earlier attempt (or a person since) left on the row: a rerun of a
      // read-only step must not find its stream writable, and a step whose
      // agent changed runs as the agent it names now.
      if (c.mode != mode) {
        await repo.setMode(
          workspaceId: workspaceId,
          conversationId: c.id,
          mode: mode,
        );
      }
      if (c.runSettings != runSettings) {
        await repo.setRunSettings(
          workspaceId: workspaceId,
          conversationId: c.id,
          runSettings: runSettings,
        );
      }
      if (c.instructions != instructions || !_sameSkills(c.skills, skills)) {
        await repo.setAgentDefinition(
          workspaceId: workspaceId,
          conversationId: c.id,
          instructions: instructions,
          skills: skills,
        );
      }
      return c.id;
    }
    return null;
  }
}

bool _sameSkills(List<String>? a, List<String>? b) {
  if (a == null || b == null) {
    return a == b;
  }
  return a.length == b.length &&
      [for (var i = 0; i < a.length; i++) a[i] == b[i]].every((same) => same);
}
