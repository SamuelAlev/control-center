import 'package:cc_domain/core/domain/entities/agent_working_memory.dart';

/// Repository for each conversation's working memory (its notes).
abstract class AgentWorkingMemoryRepository {
  /// Watches the working memory of [conversationId].
  Stream<AgentWorkingMemory?> watchByConversation(
    String workspaceId,
    String conversationId,
  );

  /// Fetches the working memory of [conversationId].
  Future<AgentWorkingMemory?> getByConversation(
    String workspaceId,
    String conversationId,
  );

  /// Watches all working memories in a workspace.
  Stream<List<AgentWorkingMemory>> watchByWorkspace(String workspaceId);

  /// Inserts or updates a working memory entry.
  Future<void> upsert(AgentWorkingMemory memory);
}
