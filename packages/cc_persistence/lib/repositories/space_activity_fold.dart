import 'package:cc_domain/core/domain/value_objects/feed_position.dart';
import 'package:cc_domain/features/messaging/domain/value_objects/space_activity.dart';

/// Folds per-conversation rows into one [SpaceActivity] per space:
/// space-level maxima/sums plus the conversation → newest agent message
/// map the sidebar uses to place the unread dot.
List<SpaceActivity> foldSpaceActivity(
  List<
    ({
      String spaceId,
      String conversationId,
      DateTime lastMessageAt,
      DateTime? lastUserMessageAt,
      FeedPosition? lastAgentMessage,
      int openQuestionCount,
    })
  >
  rows,
) {
  final bySpace = <String, _SpaceActivityAcc>{};
  for (final row in rows) {
    final acc = bySpace.putIfAbsent(row.spaceId, _SpaceActivityAcc.new);
    acc.openQuestionCount += row.openQuestionCount;
    if (row.openQuestionCount > 0) {
      acc.conversationsNeedingInput.add(row.conversationId);
    }
    final lastAt = acc.lastMessageAt;
    if (lastAt == null || row.lastMessageAt.isAfter(lastAt)) {
      acc.lastMessageAt = row.lastMessageAt;
    }
    final userAt = row.lastUserMessageAt;
    final lastUserAt = acc.lastUserMessageAt;
    if (userAt != null && (lastUserAt == null || userAt.isAfter(lastUserAt))) {
      acc.lastUserMessageAt = userAt;
    }
    final agent = row.lastAgentMessage;
    if (agent != null) {
      acc.lastAgentMessageByConversation[row.conversationId] = agent;
    }
  }
  return [
    for (final e in bySpace.entries)
      SpaceActivity(
        spaceId: e.key,
        lastMessageAt: e.value.lastMessageAt,
        lastUserMessageAt: e.value.lastUserMessageAt,
        lastAgentMessageByConversation: Map.unmodifiable(
          e.value.lastAgentMessageByConversation,
        ),
        openQuestionCount: e.value.openQuestionCount,
        conversationsNeedingInput: Set.unmodifiable(
          e.value.conversationsNeedingInput,
        ),
      ),
  ];
}

/// Mutable fold of one space's per-conversation activity rows.
class _SpaceActivityAcc {
  DateTime? lastMessageAt;
  DateTime? lastUserMessageAt;
  int openQuestionCount = 0;
  final Set<String> conversationsNeedingInput = {};
  final Map<String, FeedPosition> lastAgentMessageByConversation = {};
}
