part of 'messaging_service.dart';

/// What a retry of a failed turn runs: the conversation's own actor with
/// the overrides of this run, handed the person's message again.
extension _MessagingRetry on MessagingService {
  /// Starts the retry of a failed turn of [runRole]: the conversation's own
  /// actor, with [modelOverride] (`adapter/model`) and [effortOverride] for
  /// this run only ([RunActorResolver.forRetry]: settings the workspace
  /// cannot run are refused, with or without an override).
  Future<String?> _retryDispatch({
    required String workspaceId,
    required String spaceId,
    required String conversationId,
    required RunRole runRole,
    required String prompt,
    required WakeContext wakeContext,
    String? requestedByUserId,
    String? modelOverride,
    String? effortOverride,
    List<String> promptImageRefs = const [],
    List<MentionedDocumentContext> mentionedDocuments = const [],
  }) async {
    final actors = _actors;
    if (actors == null) {
      return null;
    }
    return dispatchAgentRun(
      workspaceId: workspaceId,
      spaceId: spaceId,
      conversationId: conversationId,
      actor: await actors.forRetry(
        workspaceId,
        conversationId,
        runRole,
        modelOverride: modelOverride,
        effortOverride: effortOverride,
      ),
      prompt: prompt,
      requestedByUserId: requestedByUserId,
      wakeContext: wakeContext,
      promptImageRefs: promptImageRefs,
      mentionedDocuments: mentionedDocuments,
      freshHistory: false,
    );
  }

  /// [message] as the send that first dispatched it handed it to its run
  /// ([dispatchResponderForText]): every `@[file:…]` token given a path the
  /// agent can open, pictures riding the turn as images, and its documents
  /// resolved for [requestedByUserId], the person retrying.
  Future<RetryInput?> _retryInput({
    required String workspaceId,
    required Message message,
    String? requestedByUserId,
  }) async {
    final attachments = MessageAttachment.attachmentsFromMetadata(
      message.metadata,
    );
    final mentionedDocuments = await documentsMentionedIn(
      workspaceId: workspaceId,
      senderUserId: requestedByUserId,
      text: message.content,
      entityRefs: message.entityRefs,
    );
    if (message.content.trim().isEmpty && mentionedDocuments.isEmpty) {
      return null;
    }
    return (
      prompt: await withAttachmentPaths(
        workspaceId: workspaceId,
        spaceId: message.spaceId,
        text: message.content,
        attachments: attachments,
      ),
      promptImageRefs: [
        for (final a in attachments)
          if (a.isImage && a.isUploaded) a.path,
      ],
      mentionedDocuments: mentionedDocuments,
    );
  }
}
