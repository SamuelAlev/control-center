part of 'messaging_service.dart';

/// A person's feedback on a pending plan: finding the plan it answers,
/// marking it `refining`, and starting the plan's conversation on the
/// feedback.
extension _MessagingPlanRefinement on MessagingService {
  /// The plan row a refinement updates, or a StateError when there is none.
  ///
  /// [conversationId] scopes the lookup to the conversation the feedback was
  /// typed in; null means the space's standing conversation.
  Future<Message> _planToRefine(
    String workspaceId,
    String spaceId, {
    String? conversationId,
  }) async {
    final load = _latestPlanMessage;
    if (load != null) {
      final plan = await load(
        workspaceId: workspaceId,
        spaceId: spaceId,
        conversationId: conversationId,
      );
      if (plan == null) {
        throw StateError('No plan found in space $spaceId');
      }
      return plan;
    }
    final messages = await _repo.getMessages(
      workspaceId,
      spaceId,
      conversationId: conversationId,
    );
    return messages.reversed.firstWhere(
      (m) => m.isPlan && m.planStatus == 'pending',
      orElse: () => messages.reversed.firstWhere(
        (m) => m.isPlan,
        orElse: () => throw StateError('No plan found in space $spaceId'),
      ),
    );
  }

  /// The person's refine action on the plan of [conversationId] (in
  /// [spaceId]): the feedback no message holds yet is stored in that
  /// conversation, then its newest pending plan is refined with it. The send
  /// path, whose message is already stored, goes straight to
  /// [_refinePlanWithFeedback].
  Future<void> _refinePlanFromAction({
    required String workspaceId,
    required String spaceId,
    required String conversationId,
    required String feedback,
    String? senderUserId,
  }) async {
    final pendingPlan = await _planToRefine(
      workspaceId,
      spaceId,
      conversationId: conversationId,
    );
    await reopenForPerson(workspaceId, pendingPlan.conversationId);
    await sendUserMessage(
      workspaceId,
      spaceId,
      feedback,
      senderUserId: senderUserId,
      conversationId: pendingPlan.conversationId,
    );
    await _refinePlanWithFeedback(
      workspaceId: workspaceId,
      spaceId: spaceId,
      conversationId: pendingPlan.conversationId,
      feedback: feedback,
      requestedByUserId: senderUserId,
      plan: pendingPlan,
      mentionedDocuments: await documentsMentionedIn(
        workspaceId: workspaceId,
        senderUserId: senderUserId,
        text: feedback,
      ),
    );
  }

  /// Marks the plan being refined as `refining` and dispatches the
  /// conversation's agent with [feedback]. Stores NOTHING: the feedback's
  /// message must already be in the conversation.
  ///
  /// [feedback] is prompt text — attachment references already expanded to
  /// paths — and [promptImageRefs] ride the turn as images, exactly as a
  /// normal reply's would, as do the [mentionedDocuments] the feedback
  /// names. [plan] skips the lookup when the caller has it.
  Future<void> _refinePlanWithFeedback({
    required String workspaceId,
    required String spaceId,
    required String? conversationId,
    required String feedback,
    required List<MentionedDocumentContext> mentionedDocuments,
    String? requestedByUserId,
    List<String> promptImageRefs = const [],
    Message? plan,
  }) async {
    final pendingPlan =
        plan ??
        await _planToRefine(
          workspaceId,
          spaceId,
          conversationId: conversationId,
        );

    final existingMeta = Map<String, dynamic>.from(pendingPlan.metadata ?? {});
    existingMeta['planStatus'] = 'refining';
    await _repo.updateMessage(
      workspaceId,
      pendingPlan.id,
      content: pendingPlan.content,
      metadata: existingMeta,
    );

    // A person's feedback goes to the agent of the plan's conversation.
    unawaited(
      dispatchOrSay(
        _repo,
        workspaceId,
        spaceId,
        pendingPlan.conversationId,
        dispatchAgentRun(
          workspaceId: workspaceId,
          spaceId: spaceId,
          conversationId: pendingPlan.conversationId,
          prompt:
              'The user provided feedback on your plan: $feedback. '
              'Please refine the plan accordingly and produce an updated plan.',
          requestedByUserId: requestedByUserId,
          wakeContext: const WakeContext.userMessage(),
          promptImageRefs: promptImageRefs,
          mentionedDocuments: mentionedDocuments,
          freshHistory: false,
        ),
      ),
    );
  }
}
