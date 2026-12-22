import 'package:cc_domain/core/domain/entities/agent_run_log.dart';
import 'package:control_center/di/providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Identifies a conversation within a workspace, for conversation-scoped run
/// queries. A record (value equality) so it works as a provider family key.
typedef ConversationRunsKey = ({String workspaceId, String conversationId});

/// Identifies a space within a workspace, for space-scoped run queries.
typedef SpaceRunsKey = ({String workspaceId, String spaceId});

/// Watches the active (not-yet-completed) run logs for a conversation: its
/// agent's and a checker's. Empty when nothing is working in it.
final conversationActiveRunsProvider = StreamProvider.autoDispose
    .family<List<AgentRunLog>, ConversationRunsKey>((ref, key) {
      return ref
          .watch(agentRunLogRepositoryProvider)
          .watchActiveByConversation(key.workspaceId, key.conversationId);
    });

/// Watches the active run logs of a whole SPACE — every conversation in it,
/// threads included. Empty when nothing is working anywhere in the space.
///
/// The space-level signal (the sidebar's running dot). The composer wants the
/// narrower [conversationActiveRunsProvider]: stopping a run from a thread
/// must not stop somebody else's turn in the parent stream.
final spaceActiveRunsProvider = StreamProvider.autoDispose
    .family<List<AgentRunLog>, SpaceRunsKey>((ref, key) {
      return ref
          .watch(agentRunLogRepositoryProvider)
          .watchActiveBySpace(key.workspaceId, key.spaceId);
    });
