import 'package:cc_persistence/database/tables/agent_working_memory.dart';
import 'package:cc_persistence/database/workspace/workspace_database.dart';
import 'package:drift/drift.dart';

part 'agent_working_memory_dao.g.dart';

@DriftAccessor(tables: [AgentWorkingMemoryTable])
/// Data access for each conversation's working memory.
class AgentWorkingMemoryDao extends DatabaseAccessor<WorkspaceDatabase>
    with _$AgentWorkingMemoryDaoMixin {
  /// Creates an [AgentWorkingMemoryDao].
  AgentWorkingMemoryDao(super.attachedDatabase);

  /// Watches the working memory of [conversationId].
  Stream<AgentWorkingMemoryTableData?> watchByConversation(
    String workspaceId,
    String conversationId,
  ) =>
      (select(agentWorkingMemoryTable)..where(
            (t) =>
                t.workspaceId.equals(workspaceId) &
                t.conversationId.equals(conversationId),
          ))
          .watchSingleOrNull();

  /// Reads the working memory of [conversationId].
  Future<AgentWorkingMemoryTableData?> getByConversation(
    String workspaceId,
    String conversationId,
  ) =>
      (select(agentWorkingMemoryTable)..where(
            (t) =>
                t.workspaceId.equals(workspaceId) &
                t.conversationId.equals(conversationId),
          ))
          .getSingleOrNull();

  /// Watches all working memory entries in a workspace.
  Stream<List<AgentWorkingMemoryTableData>> watchByWorkspace(
    String workspaceId,
  ) => (select(
    agentWorkingMemoryTable,
  )..where((t) => t.workspaceId.equals(workspaceId))).watch();

  /// Inserts or updates the conversation's working memory entry; a
  /// conversation that already has one keeps its row id.
  Future<void> upsert(AgentWorkingMemoryTableCompanion entry) =>
      into(agentWorkingMemoryTable).insert(
        entry,
        onConflict: DoUpdate(
          (_) => entry.copyWith(id: const Value.absent()),
          target: [agentWorkingMemoryTable.conversationId],
        ),
      );
}
