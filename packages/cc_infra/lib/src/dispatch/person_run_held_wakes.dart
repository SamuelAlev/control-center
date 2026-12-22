import 'package:cc_domain/core/domain/value_objects/wake_context.dart';

/// What a person's next message takes from the wake queue: the wakes their
/// stop held in the conversation they write in (`WakeQueueService`
/// implements it, the agent dispatch calls it for a person's run of any
/// conversation, a child included).
///
/// A take runs before the run reads its context, so the conversation's
/// held agent wakes are delivered by that run, in its wake-data envelope; a
/// schedule's held fire goes back to the queue as a run of its own. Each
/// child conversation's held wakes stay held until a person writes in that
/// child or resumes them. The person takes only what is theirs to release:
/// their own wakes and the bot's.
abstract interface class PersonRunHeldWakes {
  /// Takes the stop-held agent wakes of [conversationId] that [userId]
  /// may release: claimed, oldest first, and returned as the person's
  /// context ([WakeContext.personMessageTaking]); a schedule's fire is
  /// released instead. Null when there was none to take.
  Future<WakeContext?> takeForPersonRun(
    String workspaceId,
    String conversationId, {
    required String userId,
  });

  /// The run [runId] started with [taken]: its wakes are delivered to it.
  Future<void> takenBy(
    String workspaceId,
    WakeContext taken, {
    required String runId,
  });

  /// The run did not start: the wakes of [taken] are held again, as the
  /// stop left them.
  Future<void> notTaken(String workspaceId, WakeContext taken);
}
