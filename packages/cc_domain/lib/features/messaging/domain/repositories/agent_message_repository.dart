import 'package:cc_domain/features/messaging/domain/entities/agent_message.dart';

/// The agent bus between conversations of one tree (`agent_messages`).
///
/// Every method takes the `workspaceId` that selects the database. A row
/// names its sender and recipient conversations; reads filter on them, so a
/// message is only ever read through a conversation it belongs to.
abstract interface class AgentMessageRepository {
  /// Records [message] before it is delivered. A second insert of the same id
  /// is a no-op. Throws `WorkspaceMismatchException` when either
  /// conversation is not one of [AgentMessage.workspaceId]'s.
  Future<void> insert(AgentMessage message);

  /// Records the [answer] and closes the question it replies to
  /// (`answered_by`, `answered_at`), in one transaction, conditional on the
  /// question having no answer yet. False, with nothing written, when that
  /// question already had its answer: a question takes one.
  Future<bool> insertAnswer(AgentMessage answer);

  /// The message [id], when it was sent from or to [conversationId]; null
  /// otherwise.
  Future<AgentMessage?> getById({
    required String workspaceId,
    required String conversationId,
    required String id,
  });

  /// Every message sent from or to any of [conversationIds] (one tree),
  /// oldest first; [since] keeps only those recorded after it.
  Future<List<AgentMessage>> listForConversations({
    required String workspaceId,
    required List<String> conversationIds,
    DateTime? since,
  });

  /// Live view of every message sent from or to [conversationId], oldest
  /// first.
  Stream<List<AgentMessage>> watchForConversation({
    required String workspaceId,
    required String conversationId,
  });

  /// Undelivered messages to [toConversationId], oldest first; with
  /// [fromConversationId], only those it sent.
  Future<List<AgentMessage>> undeliveredFor({
    required String workspaceId,
    required String toConversationId,
    String? fromConversationId,
  });

  /// How many messages to [toConversationId] are undelivered; with
  /// [fromConversationId], only those it sent.
  Future<int> unreadCount({
    required String workspaceId,
    required String toConversationId,
    String? fromConversationId,
  });

  /// Marks [ids] delivered at [at]. Already delivered ones keep their time.
  Future<void> markDelivered({
    required String workspaceId,
    required List<String> ids,
    required DateTime at,
  });

  /// How many messages [fromConversationId] sent to [toConversationId] since
  /// [since] (the pair rate limit).
  Future<int> pairCountSince({
    required String workspaceId,
    required String fromConversationId,
    required String toConversationId,
    required DateTime since,
  });

  /// How many messages that count toward the turn ceiling (not reports, not
  /// answers) were sent from any conversation of the tree rooted at
  /// [rootConversationId] since [since] (all of them with no [since]).
  Future<int> countForRootSince({
    required String workspaceId,
    required String rootConversationId,
    DateTime? since,
  });
}
