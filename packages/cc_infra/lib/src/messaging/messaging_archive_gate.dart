part of 'messaging_service.dart';

/// Nothing starts in an archived conversation tree or in any conversation of
/// an archived space, whoever asks: a person's message, a retry, a plan, a
/// wake, a pipeline step, the chat bridge.
extension _MessagingArchiveGate on MessagingService {
  /// Throws when a run may not start in [conversation]:
  /// [SpaceArchivedException] when its space is archived (an open tree of
  /// it is being reopened by the space's restore, or raced its archive),
  /// [ConversationArchivedException] when the conversation is. Nothing for
  /// an unknown conversation.
  Future<void> _refuseArchived(
    String workspaceId,
    Conversation? conversation,
  ) async {
    if (conversation == null) {
      return;
    }
    final space = await _repo.getSpaceById(workspaceId, conversation.spaceId);
    if (space?.archivedAt != null) {
      throw const SpaceArchivedException();
    }
    if (conversation.isArchived) {
      throw const ConversationArchivedException();
    }
  }

  /// Throws [SpaceArchivedException] when [spaceId] is archived: no stream
  /// is opened or reused there (a pipeline step fails instead of seeding a
  /// conversation it cannot run).
  Future<void> _refuseArchivedSpace(String workspaceId, String spaceId) async {
    if ((await _repo.getSpaceById(workspaceId, spaceId))?.archivedAt != null) {
      throw const SpaceArchivedException();
    }
  }

  /// Nothing is stored in an archived space or conversation, before
  /// anything is written: [SpaceArchivedException] when [spaceId] is
  /// archived (a message naming no conversation would land in its newest
  /// archived root), [ConversationArchivedException] when the conversation
  /// [conversationId] names is.
  Future<void> _refuseArchivedTarget(
    String workspaceId,
    String spaceId,
    String? conversationId,
  ) async {
    await _refuseArchivedSpace(workspaceId, spaceId);
    if (conversationId != null) {
      await _refuseArchivedId(workspaceId, conversationId);
    }
  }

  /// [_refuseArchived] for [conversationId] ([_storedConversation]).
  Future<void> _refuseArchivedId(
    String workspaceId,
    String conversationId,
  ) async => _refuseArchived(
    workspaceId,
    await _storedConversation(workspaceId, conversationId),
  );

  /// The conversation [conversationId] of [workspaceId] as stored now: from
  /// the conversation store, else as the actor resolver reads it.
  Future<Conversation?> _storedConversation(
    String workspaceId,
    String conversationId,
  ) async {
    final conversations = _conversationRepo;
    return conversations != null
        ? conversations.getById(
            workspaceId: workspaceId,
            conversationId: conversationId,
          )
        : _actors?.conversation(workspaceId, conversationId);
  }

  /// After run [runId] was prepared in [conversation] (as read now): when
  /// the conversation or its space was archived meanwhile, the archive found
  /// no run to stop, so this one is stopped as archived, and the caller is
  /// refused as [_refuseArchived] refuses: no wake counts as delivered to a
  /// run that never worked. Without [refuse] (a pipeline step's run) the
  /// run's settling is its one end, which the step waits on.
  Future<void> _stopIfArchived(
    String workspaceId,
    Conversation? conversation,
    String runId, {
    required bool refuse,
  }) async {
    try {
      await _refuseArchived(workspaceId, conversation);
    } on ConversationArchivedException {
      await _agentDispatchService.stopRunArchived(workspaceId, runId);
      if (refuse) {
        rethrow;
      }
    }
  }
}
