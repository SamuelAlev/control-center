// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'agent_working_memory_dao.dart';

// ignore_for_file: type=lint
mixin _$AgentWorkingMemoryDaoMixin on DatabaseAccessor<WorkspaceDatabase> {
  $PipelineRunsTableTable get pipelineRunsTable =>
      attachedDatabase.pipelineRunsTable;
  $SpacesTableTable get spacesTable => attachedDatabase.spacesTable;
  $ConversationsTableTable get conversationsTable =>
      attachedDatabase.conversationsTable;
  $AgentWorkingMemoryTableTable get agentWorkingMemoryTable =>
      attachedDatabase.agentWorkingMemoryTable;
  AgentWorkingMemoryDaoManager get managers =>
      AgentWorkingMemoryDaoManager(this);
}

class AgentWorkingMemoryDaoManager {
  final _$AgentWorkingMemoryDaoMixin _db;
  AgentWorkingMemoryDaoManager(this._db);
  $$PipelineRunsTableTableTableManager get pipelineRunsTable =>
      $$PipelineRunsTableTableTableManager(
        _db.attachedDatabase,
        _db.pipelineRunsTable,
      );
  $$SpacesTableTableTableManager get spacesTable =>
      $$SpacesTableTableTableManager(_db.attachedDatabase, _db.spacesTable);
  $$ConversationsTableTableTableManager get conversationsTable =>
      $$ConversationsTableTableTableManager(
        _db.attachedDatabase,
        _db.conversationsTable,
      );
  $$AgentWorkingMemoryTableTableTableManager get agentWorkingMemoryTable =>
      $$AgentWorkingMemoryTableTableTableManager(
        _db.attachedDatabase,
        _db.agentWorkingMemoryTable,
      );
}
