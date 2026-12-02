import 'package:cc_domain/core/domain/entities/message.dart';
import 'package:cc_domain/features/messaging/domain/services/agent_turn_retry_policy.dart';
import 'package:cc_domain/features/messaging/domain/value_objects/still_in_flight_row.dart';

/// One rendered row in the feed: a message (with optional paired thinking),
/// a day separator, or the unread divider.
sealed class FeedItem {
  const FeedItem();
}

/// A feed row that renders one [Message].
class MessageItem extends FeedItem {
  /// Creates a message row, optionally collapsing a consecutive sender header.
  const MessageItem(
    this.message, {
    this.collapseHeader = false,
    this.inlineMessages = const [],
    this.canRetry = false,
    this.wakeMessage,
    this.reviewFindings = const [],
    this.legacyFindingTraces = const {},
    this.isNewest = false,
  });

  /// Whether this is the newest row of the conversation: nothing comes after
  /// it, so there is nothing to revert to it from.
  final bool isNewest;

  /// The message to render.
  final Message message;

  /// Whether this is a failed agent turn the server would still retry
  /// ([AgentTurnRetryPolicy]): the only row that offers Retry.
  final bool canRetry;

  /// Whether to hide the avatar/name because the previous row is the same sender.
  final bool collapseHeader;

  /// Steering and resolved questions rendered chronologically inside this run.
  final List<Message> inlineMessages;

  /// Delivered wake row paired to this agent turn, shown inline in its header.
  final Message? wakeMessage;

  /// Review findings (`reviewNode`) filed during this agent turn, summarized
  /// in the turn footer instead of stacked full-width in the feed.
  final List<Message> reviewFindings;

  /// Legacy status-trace lines folded onto findings by finding message id.
  final Map<String, String> legacyFindingTraces;
}

/// A feed row that separates messages from different local calendar days.
class DayItem extends FeedItem {
  /// Creates a day-separator row for [day].
  const DayItem(this.day);

  /// Local calendar day this separator marks.
  final DateTime day;
}

/// A feed row marking the unread frontier.
class UnreadItem extends FeedItem {
  /// Creates the unread divider, optionally with a remaining [count].
  const UnreadItem({this.count});

  /// Unread count shown on the divider, when known.
  final int? count;
}

/// Builds feed items from an ascending message list: inserts day separators on
/// local-date changes, marks consecutive same-sender messages (<5 min apart)
/// to collapse their header and inserts a single unread divider before the
/// first agent message past [readFrontier]. The user's own messages are never
/// unread to themselves.
///
/// [readFrontier] is a *witnessed* cutoff, not the raw open-time read cursor:
/// it starts at the cursor and then advances past every arrival the reader
/// demonstrably saw (see `_SpaceMessageFeedState._advanceReadFrontier`).
/// Testing against the frozen cursor instead is what drew "New · 1" above a
/// reply the reader was actively watching — every live arrival is trivially
/// after the moment they arrived. Turns that land while the pane is hidden, or
/// while the reader is reading history below the fold, never advance the
/// frontier and so still get their divider.
///
/// [allowRetry] is false for a stretch of history that does not reach the
/// newest message: the retry rule judges a turn against every turn after it.
/// The same stretch marks none of its rows [MessageItem.isNewest].
List<FeedItem> buildFeedItems(
  List<Message> messages, {
  required bool suppressOldestSeparator,
  DateTime? readFrontier,
  bool allowRetry = true,
}) {
  final out = <FeedItem>[];
  final inlineByRun = _inlineMessagesByRun(messages);
  final annotations = _pairTurnAnnotations(messages);
  // A span reaching the newest message is all the retry rule needs: a turn
  // is judged against the turns after it.
  final retryable = allowRetry
      ? const AgentTurnRetryPolicy().retryableIn(messages)
      : const <String>{};
  final inlineIds = inlineByRun.isEmpty
      ? const <String>{}
      : {
          for (final entries in inlineByRun.values)
            for (final message in entries) message.id,
        };
  DateTime? lastDay;
  Message? prevSender;
  bool dividerInserted = false;
  bool isUnread(Message m) =>
      readFrontier != null &&
      // Agent output and server notices both count; only the reader's own
      // side (human messages) never does.
      m.senderType != SenderType.user &&
      m.createdAt.isAfter(readFrontier);
  final unreadCount = messages.where(isUnread).length;

  for (final display in messages) {
    // Pending questions stay standalone; queued and held steering stay in
    // the strips above the composer. Resolved interactions, paired wakes,
    // paired findings and legacy finding traces belong inside their loaded
    // turn/finding rather than standing as separate rows. A still-in-flight
    // hand-off that a later compaction replaced is history the agent no longer
    // holds.
    if (display.isSteeringQueued ||
        display.isSteeringHeld ||
        inlineIds.contains(display.id) ||
        annotations.pairedIds.contains(display.id) ||
        (display.compacted &&
            display.metadata?[stillInFlightRowKey] is String)) {
      continue;
    }
    final day = DateTime(
      display.createdAt.year,
      display.createdAt.month,
      display.createdAt.day,
    );
    final isFirst = out.isEmpty;
    if (lastDay == null || day != lastDay) {
      if (!(isFirst && suppressOldestSeparator)) {
        out.add(DayItem(day));
      }
      lastDay = day;
      prevSender = null;
    }

    if (!dividerInserted && isUnread(display)) {
      out.add(UnreadItem(count: unreadCount > 0 ? unreadCount : null));
      dividerInserted = true;
    }

    final wake = annotations.wakeByTurnId[display.id];
    final findings = annotations.findingsByTurnId[display.id] ?? const [];
    final traces = <String, String>{
      if (display.isReviewNode &&
          annotations.legacyTraceByFindingId.containsKey(display.id))
        display.id: annotations.legacyTraceByFindingId[display.id]!,
      for (final f in findings)
        if (annotations.legacyTraceByFindingId.containsKey(f.id))
          f.id: annotations.legacyTraceByFindingId[f.id]!,
    };

    final collapse =
        wake == null &&
        prevSender != null &&
        prevSender.senderId == display.senderId &&
        prevSender.senderType == display.senderType &&
        !display.isSystem &&
        !prevSender.isSystem &&
        display.createdAt.difference(prevSender.createdAt).inMinutes.abs() < 5;

    out.add(
      MessageItem(
        display,
        collapseHeader: collapse,
        inlineMessages: inlineByRun[display.id] ?? const [],
        canRetry: retryable.contains(display.id),
        wakeMessage: wake,
        reviewFindings: findings,
        legacyFindingTraces: traces,
      ),
    );
    prevSender = display;
  }
  if (allowRetry && out.isNotEmpty) {
    final last = out.last;
    if (last is MessageItem) {
      out[out.length - 1] = MessageItem(
        last.message,
        collapseHeader: last.collapseHeader,
        inlineMessages: last.inlineMessages,
        canRetry: last.canRetry,
        wakeMessage: last.wakeMessage,
        reviewFindings: last.reviewFindings,
        legacyFindingTraces: last.legacyFindingTraces,
        isNewest: true,
      );
    }
  }
  return out;
}

typedef _TurnAnnotations = ({
  Set<String> pairedIds,
  Map<String, Message> wakeByTurnId,
  Map<String, List<Message>> findingsByTurnId,
  Map<String, String> legacyTraceByFindingId,
});

bool _isLegacyFindingTrace(Message m) {
  if (!m.isSystem) {
    return false;
  }
  final kind = m.metadata?['kind'];
  if (kind != null) {
    return false;
  }
  final c = m.content;
  return c.contains(' marked this finding fixed') ||
      c.contains(' dismissed this finding') ||
      c.contains(' reopened this finding') ||
      c.contains(' confirmed this finding');
}

_TurnAnnotations _pairTurnAnnotations(List<Message> messages) {
  final pairedIds = <String>{};
  final wakeByTurnId = <String, Message>{};
  final findingsByTurnId = <String, List<Message>>{};
  final legacyTraceByFindingId = <String, String>{};

  final turnsById = <String, Message>{
    for (final m in messages)
      if (m.isAgentTurn) m.id: m,
  };
  final pendingWakesByAgent = <(String, String, String), Message>{};
  final latestTurnByAgent = <(String, String, String), Message>{};
  final latestFindingByConv = <(String, String), Message>{};

  for (final m in messages) {
    if (m.isAgentTurn) {
      final agentKey = (m.spaceId, m.conversationId, m.senderId);
      latestTurnByAgent[agentKey] = m;
      final wake = pendingWakesByAgent.remove(agentKey);
      if (wake != null) {
        // Legacy fallback when `wakeRunId` is absent: attach the first
        // pending wake for this agent to this turn.
        wakeByTurnId.putIfAbsent(m.id, () => wake);
        pairedIds.add(wake.id);
      }
      continue;
    }

    if (m.isSystem && m.metadata?['kind'] == 'wake') {
      final runId = m.metadata?['wakeRunId'];
      if (runId is String && runId.isNotEmpty) {
        final turn = turnsById[runId];
        if (turn != null &&
            turn.spaceId == m.spaceId &&
            turn.conversationId == m.conversationId) {
          wakeByTurnId.putIfAbsent(turn.id, () => m);
          pairedIds.add(m.id);
        }
        continue;
      }
      final agentId = m.metadata?['wakeAgentId'];
      if (agentId is String && agentId.isNotEmpty) {
        pendingWakesByAgent.putIfAbsent(
          (m.spaceId, m.conversationId, agentId),
          () => m,
        );
      }
      continue;
    }

    if (m.isReviewNode) {
      latestFindingByConv[(m.spaceId, m.conversationId)] = m;
      final turn =
          latestTurnByAgent[(m.spaceId, m.conversationId, m.senderId)];
      if (turn != null) {
        (findingsByTurnId[turn.id] ??= []).add(m);
        pairedIds.add(m.id);
      }
      continue;
    }

    if (_isLegacyFindingTrace(m)) {
      final finding = latestFindingByConv[(m.spaceId, m.conversationId)];
      final text = m.content.trim();
      if (finding != null && text.isNotEmpty) {
        legacyTraceByFindingId[finding.id] = text;
        pairedIds.add(m.id);
      }
    }
  }

  return (
    pairedIds: pairedIds,
    wakeByTurnId: wakeByTurnId,
    findingsByTurnId: findingsByTurnId,
    legacyTraceByFindingId: legacyTraceByFindingId,
  );
}

Map<String, List<Message>> _inlineMessagesByRun(List<Message> messages) {
  if (!messages.any(
    (m) =>
        (m.isSteeringInjected && m.steerRunId != null) ||
        (m.isUserQuestion && m.isQuestionAnswered),
  )) {
    return const {};
  }
  final byId = {
    for (final message in messages)
      if (message.isAgentTurn) message.id: message,
  };
  final latestRun = <(String, String, String), Message>{};
  final grouped = <String, List<Message>>{};
  for (final message in messages) {
    if (message.isAgentTurn) {
      latestRun[(message.spaceId, message.conversationId, message.senderId)] =
          message;
      continue;
    }
    // Questions carry their asking agent and creation time, not a run ID.
    // The ascending feed identifies that agent's preceding turn without
    // crossing a space/conversation or hiding an unloaded turn's question.
    final Message? run;
    if (message.isSteeringInjected) {
      run = byId[message.steerRunId];
    } else if (message.isUserQuestion && message.isQuestionAnswered) {
      run =
          latestRun[(
            message.spaceId,
            message.conversationId,
            message.senderId,
          )];
    } else {
      continue;
    }
    if (run == null ||
        run.spaceId != message.spaceId ||
        run.conversationId != message.conversationId) {
      continue;
    }
    (grouped[run.id] ??= []).add(message);
  }
  for (final entries in grouped.values) {
    entries.sort((a, b) {
      final order = (a.steerInjectedAt ?? a.createdAt.millisecondsSinceEpoch)
          .compareTo(b.steerInjectedAt ?? b.createdAt.millisecondsSinceEpoch);
      return order != 0 ? order : a.id.compareTo(b.id);
    });
  }
  return grouped;
}
