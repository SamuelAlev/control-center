import 'package:cc_domain/core/domain/entities/message.dart';
import 'package:cc_domain/core/domain/value_objects/run_role.dart';

/// The metadata key of an agent turn that names the role of the run that
/// posted it (`run_role`: `agent` or `checker`); absent reads as `agent`.
const String runRoleMetadataKey = 'run_role';

/// One agent turn as the retry rule sees it: which role of the
/// conversation's runs took it and how it ended.
typedef RetryTurn = ({String id, RunRole role, Object? metadata});

/// Which failed agent turns can be retried.
///
/// A conversation has one agent (a child conversation included: retry there
/// is the conversation's own retry). A turn can be retried when it ended in
/// an error, has not been retried yet and is still the newest turn of its
/// role in the conversation: the agent's newest turn, or the checker's.
/// Any newer turn of that role replaces it: the retry itself, a reply to a
/// later message, a run that is still working. The retry tells the agent
/// its previous attempt failed, which is only true of the newest one, so an
/// older failure is history and has nothing left to retry.
///
/// The server enforces the rule (`AgentTurnRetrier`). The clients apply the
/// same one to the messages they show, so Retry is offered only where the
/// server would accept it.
class AgentTurnRetryPolicy {
  /// Creates the policy.
  const AgentTurnRetryPolicy();

  /// Whether a turn with this [metadata] failed and has not been retried.
  bool awaitsRetry(Object? metadata) =>
      metadata is Map &&
      metadata['error'] == true &&
      metadata['retried'] != true;

  /// Ids of the turns that can be retried, given the agent [turns] of ONE
  /// conversation, oldest first.
  ///
  /// The newest messages of a conversation are enough: a turn is judged
  /// against the turns after it, never the ones before.
  Set<String> retryable(Iterable<RetryTurn> turns) {
    final newestByRole = <RunRole, RetryTurn>{};
    for (final turn in turns) {
      newestByRole[turn.role] = turn;
    }
    return {
      for (final turn in newestByRole.values)
        if (awaitsRetry(turn.metadata)) turn.id,
    };
  }

  /// The role of the run that posted [message] ([runRoleMetadataKey]).
  static RunRole roleOf(Message message) =>
      RunRole.fromWire(message.metadata?[runRoleMetadataKey] as String?);

  /// [retryable] over the messages of one conversation, oldest first.
  Set<String> retryableIn(Iterable<Message> conversation) => retryable([
    for (final message in conversation)
      if (message.isAgentTurn)
        (id: message.id, role: roleOf(message), metadata: message.metadata),
  ]);
}
