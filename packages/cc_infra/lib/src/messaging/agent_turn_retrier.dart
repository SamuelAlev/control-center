import 'package:cc_domain/cc_domain.dart' show WorkspaceMismatchException;
import 'package:cc_domain/core/domain/entities/message.dart';
import 'package:cc_domain/core/domain/value_objects/run_role.dart';
import 'package:cc_domain/core/domain/value_objects/wake_context.dart';
import 'package:cc_domain/features/dispatch/domain/value_objects/run_end_reason.dart';
import 'package:cc_domain/features/documents/domain/value_objects/mentioned_document_context.dart';
import 'package:cc_domain/features/messaging/domain/repositories/messaging_repository.dart';
import 'package:cc_domain/features/messaging/domain/services/agent_turn_retry_policy.dart';
import 'package:cc_infra/src/log/cc_infra_log.dart';

/// Starts the run that replaces a failed turn of [runRole] in
/// [conversationId] (`MessagingService`). [modelOverride] (`adapter/model`)
/// and [effortOverride] replace the agent's settings for this run only.
/// Returns the new turn's message id, or null when the dispatch was refused.
typedef RetryDispatch =
    Future<String?> Function({
      required String workspaceId,
      required String spaceId,
      required String conversationId,
      required RunRole runRole,
      required String prompt,
      required WakeContext wakeContext,
      String? requestedByUserId,
      String? modelOverride,
      String? effortOverride,
      List<String> promptImageRefs,
      List<MentionedDocumentContext> mentionedDocuments,
    });

/// A person's message as a run is handed it: its text with every attachment
/// given a path the agent can open, its pictures, and the documents it
/// mentions.
typedef RetryInput = ({
  String prompt,
  List<String> promptImageRefs,
  List<MentionedDocumentContext> mentionedDocuments,
});

/// Prepares [message] the way the send that first dispatched it did
/// (`MessagingService.dispatchResponderForText`), with its documents resolved
/// for [requestedByUserId]. Null when it leaves nothing to send.
typedef RetryInputOf =
    Future<RetryInput?> Function({
      required String workspaceId,
      required Message message,
      String? requestedByUserId,
    });

/// Retries failed agent turns.
///
/// [AgentTurnRetryPolicy] says which turn can be retried. This makes it hold
/// however often Retry is pressed, from however many clients: one failed turn
/// starts at most one run, and a turn that cannot be retried starts none.
///
/// Three things carry that, in the order a press meets them:
///
///  1. [_starting] turns a press that arrives while the same turn's retry is
///     still being started into nothing.
///  2. The turn is judged against the conversation as stored now, not as the
///     pressing client last drew it.
///  3. The run it starts is itself a newer turn from the same agent, so the
///     failed turn stops being retryable the moment its retry exists. The
///     `retried` mark written afterwards is what the clients show; nothing
///     here depends on that write landing.
class AgentTurnRetrier {
  /// Creates the retrier over [_repo], starting runs through [_dispatch] and
  /// preparing the message a run answers through [_inputOf].
  AgentTurnRetrier(this._repo, this._dispatch, this._inputOf);

  final MessagingRepository _repo;
  final RetryDispatch _dispatch;
  final RetryInputOf _inputOf;

  /// Turns whose retry is being started, as `(workspaceId, messageId)`. One
  /// server process owns a workspace's database, so this set sees every press.
  final _starting = <(String, String)>{};

  /// Retries [failedMessageId] in [spaceId] for [requestedByUserId].
  ///
  /// Does nothing when the turn is gone or cannot be retried: a repeated press
  /// is expected, and the clients' own view catches up with the stored one.
  /// Throws [WorkspaceMismatchException] when the message is not in
  /// [spaceId].
  Future<void> retry({
    required String workspaceId,
    required String spaceId,
    required String failedMessageId,
    String? modelOverride,
    String? effortOverride,
    String? requestedByUserId,
  }) async {
    final key = (workspaceId, failedMessageId);
    if (!_starting.add(key)) {
      return _ignored(failedMessageId, 'its retry is already starting');
    }
    try {
      final failed = await _repo.getMessageById(workspaceId, failedMessageId);
      if (failed == null) {
        return _ignored(failedMessageId, 'no such message');
      }
      // The caller was cleared for [spaceId], not for wherever this id lives.
      if (failed.spaceId != spaceId) {
        throw const WorkspaceMismatchException(
          'Message belongs to a different space.',
        );
      }
      final tail = await _tail(workspaceId, failed);
      if (!const AgentTurnRetryPolicy()
          .retryableIn(tail.messages)
          .contains(failed.id)) {
        return _ignored(
          failedMessageId,
          "it is not its agent's newest turn, did not fail, or was retried",
        );
      }
      // Dispatched with the SAME context as the turn it replaces, or it is a
      // second-class run. A wrong or absent `workspaceId` hides it from every
      // workspace-scoped surface (composer stop, shimmer, roster, run tree),
      // fails the ownership check on stop/pause/steer (an unstoppable run) and
      // loses the conversation's isolated worktree. No `conversationId` lands
      // it in the standing conversation, not the failed turn's. No
      // `requestedByUserId` makes it nobody's run: bot commits, and nobody's
      // sign-in to push with.
      //
      // The same INPUT too. The turn answered a person's message, so the retry
      // is handed that message again, pictures and documents included: a
      // generic "re-attempt the task" leaves the model to guess the task from
      // the history, without the attachments the first attempt had.
      final asked = await _askedBy(workspaceId, failed, tail);
      final input = asked == null
          ? null
          : await _inputOf(
              workspaceId: workspaceId,
              message: asked,
              requestedByUserId: requestedByUserId,
            );
      final retryId = await _dispatch(
        workspaceId: workspaceId,
        spaceId: spaceId,
        conversationId: failed.conversationId,
        runRole: AgentTurnRetryPolicy.roleOf(failed),
        prompt: _prompt(failed, input?.prompt),
        // A person pressed Retry: the new run is their message's.
        wakeContext: const WakeContext.userMessage(),
        requestedByUserId: requestedByUserId,
        modelOverride: modelOverride,
        effortOverride: effortOverride,
        promptImageRefs: input?.promptImageRefs ?? const [],
        mentionedDocuments: input?.mentionedDocuments ?? const [],
      );
      if (retryId == null) {
        // Refused (a person holds the worktree) and said so in the space.
        // Nothing replaced the turn, so it stays retryable.
        return _ignored(failedMessageId, 'the dispatch was refused');
      }
      // Merged into the row as it is now, not as it was before the dispatch.
      final current = await _repo.getMessageById(workspaceId, failedMessageId);
      await _repo.updateMessage(
        workspaceId,
        failedMessageId,
        metadata: {...?current?.metadata, 'retried': true},
      );
      CcInfraLog.info('Turn $failedMessageId retried as $retryId');
    } finally {
      _starting.remove(key);
    }
  }

  /// What the retry of [failed] is told.
  ///
  /// [asked] is the person's message the turn answered, prepared for a run;
  /// null when the turn answered none (a schedule, a pipeline step, a wake).
  /// A turn a person stopped did not fail: its retry is the message again,
  /// with no claim that an approach went wrong.
  static String _prompt(Message failed, String? asked) {
    final stopped =
        failed.metadata?['endReason'] == RunEndReason.stoppedByUser.wire;
    final failure = (failed.metadata?['errorMessage'] as String?)?.trim();
    final why = failure == null || failure.isEmpty ? '' : ': $failure';
    if (asked == null) {
      return stopped
          ? 'Your previous attempt in this conversation was stopped before '
                'finishing. Review the conversation above and take the task '
                'up again.'
          : 'Your previous attempt in this conversation failed before '
                'finishing$why. Review the conversation above and re-attempt '
                'the task. If the previous approach is what failed, try a '
                'different one rather than repeating it.';
    }
    if (stopped) {
      return asked;
    }
    return '$asked\n\n'
        '(Your previous attempt at this message failed before finishing$why. '
        'If the previous approach is what failed, try a different one rather '
        'than repeating it.)';
  }

  /// The person's message [failed] answered, or null when it answered none.
  ///
  /// Only a run a person's message started has one (`wakeReason`, written
  /// with the failed turn). It is the message right before the turn, past
  /// the same agent's earlier failed attempts at it and the rows that are
  /// not part of the exchange (steering, system notes). Anything else there
  /// means the turn answered something other than a person, and the retry
  /// falls back to the conversation itself.
  Future<Message?> _askedBy(
    String workspaceId,
    Message failed,
    _Tail tail,
  ) async {
    if (failed.metadata?['wakeReason'] != WakeReason.userMessage.wire) {
      return null;
    }
    var messages = tail.messages;
    var cursor = tail.olderCursor;
    var index = messages.indexWhere((m) => m.id == failed.id);
    while (true) {
      for (index -= 1; index >= 0; index--) {
        final m = messages[index];
        final earlierAttempt =
            m.isAgentTurn &&
            m.senderId == failed.senderId &&
            m.metadata?['error'] == true;
        if (earlierAttempt || m.isSteering || m.isSystem) {
          continue;
        }
        return m.isUser && m.messageType == MessageType.text ? m : null;
      }
      if (cursor == null) {
        return null;
      }
      final page = await _repo.getMessagePage(
        workspaceId,
        failed.spaceId,
        failed.conversationId,
        cursor: cursor,
      );
      messages = [...page.messages, ...messages];
      index = page.messages.length;
      cursor = page.nextCursor;
    }
  }

  /// The newest messages of [turn]'s conversation as stored now, oldest
  /// first, for [AgentTurnRetryPolicy] to judge [turn] in.
  ///
  /// Reads newest first and stops at the first page holding a turn from the
  /// same agent: that is either [turn] or the one that replaced it. One page,
  /// unless the conversation moved on without this agent.
  Future<_Tail> _tail(String workspaceId, Message turn) async {
    final tail = <Message>[];
    String? cursor;
    String? older;
    do {
      final page = await _repo.getMessagePage(
        workspaceId,
        turn.spaceId,
        turn.conversationId,
        cursor: cursor,
      );
      tail.insertAll(0, page.messages);
      final reached = page.messages.any(
        (m) => m.isAgentTurn && m.senderId == turn.senderId,
      );
      older = page.nextCursor;
      cursor = reached ? null : page.nextCursor;
    } while (cursor != null);
    return (messages: tail, olderCursor: older);
  }

  void _ignored(String messageId, String why) =>
      CcInfraLog.info('Retry of turn $messageId ignored: $why');
}

/// The newest messages of a conversation, oldest first, and the cursor of the
/// page before them (null when they reach the conversation's start).
typedef _Tail = ({List<Message> messages, String? olderCursor});
