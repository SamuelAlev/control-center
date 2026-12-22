/// The wakes the agent bus produces: a message from one conversation's agent
/// to another's (a parent and its child), and a child conversation's report
/// to its parent. Plus the small readers they share: the final answer of a
/// run's message and the cut that keeps a payload within a wake.
library;

import 'package:cc_domain/core/domain/entities/message.dart';
import 'package:cc_domain/core/domain/value_objects/transcript_segment.dart';
import 'package:cc_domain/core/domain/value_objects/wake_context.dart';
import 'package:cc_domain/features/dispatch/domain/entities/wake.dart';
import 'package:cc_domain/features/dispatch/domain/services/wake_frame.dart';
import 'package:cc_domain/features/dispatch/domain/value_objects/wake_detail.dart';
import 'package:cc_domain/features/messaging/domain/entities/agent_message.dart';

/// Why a child conversation's run ended without its answer (the `childCompleted`
/// wake's [WakeFields.error]).
abstract final class SubAgentRunErrors {
  /// The run ended with an empty final message.
  static const String noOutput = 'no_output';

  /// The run failed.
  static const String runFailed = 'run_failed';

  /// A person stopped the run.
  static const String stoppedByPerson = 'stopped_by_person';

  /// The run stopped at its budget.
  static const String budget = 'budget';

  /// The run went silent and was stopped.
  static const String silence = 'silence';

  /// The run stopped at the provider's usage limit.
  static const String usageLimit = 'usage_limit';

  /// The run stopped because its tree was archived.
  static const String archived = 'archived';
}

/// The final answer of an agent turn: its last block of text (the text
/// segments after the last tool call, or before it when the turn ended on a
/// tool call), trimmed. A message with no transcript gives its content.
String finalAnswerOf(Message message) {
  final segments = message.transcript;
  if (segments.isEmpty) {
    return message.content.trim();
  }
  final block = <String>[];
  for (var i = segments.length - 1; i >= 0; i--) {
    final segment = segments[i];
    if (segment is TextSegment) {
      block.insert(0, segment.text);
      continue;
    }
    if (block.join().trim().isNotEmpty) {
      break;
    }
    block.clear();
  }
  return block.join().trim();
}

/// Cuts [text] to [max] characters with a note that the rest is in
/// [where].
String cutWithNote(String text, int max, {required String where}) {
  if (text.length <= max) {
    return text;
  }
  final note = '\n…(truncated: the full text is in $where)';
  return '${text.substring(0, max - note.length)}$note';
}

/// The wake that delivers [message] to the agent of its recipient
/// conversation: a `peerReply` for an answer, else a `peerMessage`. The
/// aside lane: a live run of the recipient acting for the same person takes
/// it at its next turn boundary; otherwise a run starts that resumes the
/// recipient's session. [sourceAddress] is how the recipient addresses the
/// sender (`parent`, or the sending child's title). The message's text is
/// the payload, which reaches a model only inside the wake-data envelope.
Wake agentMessageWake({
  required String id,
  required AgentMessage message,
  required String sourceAddress,
  required String spaceId,
  required DateTime now,
  String? sourceRunId,
}) => Wake(
  id: id,
  workspaceId: message.workspaceId,
  spaceId: spaceId,
  conversationId: message.toConversationId,
  reason: message.kind == AgentMessageKind.answer
      ? WakeReason.peerReply
      : WakeReason.peerMessage,
  payload: cutWithNote(
    message.body,
    Wake.maxPayloadLength,
    where: 'this conversation',
  ),
  detail: WakeDetail(
    agentMessageId: message.id,
    sourceAddress: sourceAddress,
    sourceConversationId: message.fromConversationId,
    sourceRunId: sourceRunId,
    fields: {WakeFields.messageKind: message.kind.wire},
  ),
  // A broadcast is one row per recipient: the id names one delivery.
  dedupKey: message.id,
  notBefore: now,
  requestedByUserId: message.requestedByUserId,
  expectsReply: message.kind == AgentMessageKind.question,
  createdAt: now,
);

/// The `childCompleted` wake that tells the agent of [parentConversationId]
/// that its child [childConversationId] (titled [childTitle]) settled:
/// [status] `completed`, `failed` or `stopped`, the final answer (or
/// nothing) as the payload, [error] one of [SubAgentRunErrors] for a
/// failure. The dedup key is the child's run id: one notice per run.
Wake childCompletedWake({
  required String id,
  required String workspaceId,
  required String spaceId,
  required String parentConversationId,
  required String childConversationId,
  required String childTitle,
  required String childRunId,
  required String status,
  required String answer,
  required DateTime now,
  String? reportMessageId,
  String? requestedByUserId,
  String? error,
  String? errorDetail,
}) => Wake(
  id: id,
  workspaceId: workspaceId,
  spaceId: spaceId,
  conversationId: parentConversationId,
  reason: WakeReason.childCompleted,
  payload: cutWithNote(
    answer,
    Wake.maxPayloadLength,
    where: 'this conversation',
  ),
  detail: WakeDetail(
    agentMessageId: reportMessageId,
    sourceAddress: childTitle,
    sourceConversationId: childConversationId,
    sourceRunId: childRunId,
    status: status,
    fields: {
      WakeFields.messageKind: AgentMessageKind.report.wire,
      WakeFields.error: ?error,
      WakeFields.errorDetail: ?errorDetail,
    },
  ),
  dedupKey: childRunId,
  notBefore: now,
  requestedByUserId: requestedByUserId,
  createdAt: now,
);
