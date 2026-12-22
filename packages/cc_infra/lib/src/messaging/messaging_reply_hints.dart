part of 'messaging_service.dart';

/// The reply facts a person's text is routed by.
extension _MessagingReplyHints on MessagingService {
  /// Previous-message and last-agent facts for [dispatchResponderForText].
  ///
  /// The injected query reads two indexes. Without it, one getMessages
  /// scan answers both facts so the fallback still does not load the
  /// conversation twice.
  Future<DispatchReplyHints> _replyHints({
    required String workspaceId,
    required String spaceId,
    String? conversationId,
  }) async {
    final load = _dispatchReplyHints;
    if (load != null) {
      return load(
        workspaceId: workspaceId,
        spaceId: spaceId,
        conversationId: conversationId,
      );
    }
    final priorMessages = await _repo.getMessages(
      workspaceId,
      spaceId,
      conversationId: conversationId,
    );
    final previous = priorMessages.length >= 2
        ? priorMessages[priorMessages.length - 2]
        : null;
    final lastAgent = priorMessages.reversed
        .where(
          (m) =>
              m.senderType == SenderType.agent &&
              (m.messageType == MessageType.text ||
                  m.messageType == MessageType.agentTurn),
        )
        .firstOrNull;
    return DispatchReplyHints(
      previousIsPendingPlan:
          previous != null &&
          previous.isPlan &&
          previous.planStatus == 'pending',
      lastAgentSenderId: lastAgent?.senderId,
    );
  }
}
