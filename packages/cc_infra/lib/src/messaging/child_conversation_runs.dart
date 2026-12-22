import 'package:cc_domain/features/messaging/domain/entities/conversation.dart';

/// What the person's paths ask of the child conversations of a tree: a
/// person writing in a child, and a run of a child that is starting.
///
/// `SubAgentService` implements it; the messaging service calls it so a
/// child's state follows every run of it, whoever started the run.
abstract interface class ChildConversationRuns {
  /// A person is about to write in [conversation]. A closed child reopens
  /// when its root has room for another open child; otherwise this throws an
  /// `AgentBusRefusedException` (`agent_roster_full`) before anything is
  /// stored. Does nothing for a root or an open child.
  Future<void> beforePersonMessage(Conversation conversation);

  /// A run of the agent of [conversationId] is starting. A child becomes
  /// `running` (a compare-and-set from the states a run may start from).
  /// False when the child was closed meanwhile: the run must be stopped as
  /// soon as it exists. True for a root.
  Future<bool> runStarting(String workspaceId, String conversationId);
}
