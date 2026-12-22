// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'agent_message_dao.dart';

// ignore_for_file: type=lint
mixin _$AgentMessageDaoMixin on DatabaseAccessor<WorkspaceDatabase> {
  $PipelineRunsTableTable get pipelineRunsTable =>
      attachedDatabase.pipelineRunsTable;
  $SpacesTableTable get spacesTable => attachedDatabase.spacesTable;
  $ConversationsTableTable get conversationsTable =>
      attachedDatabase.conversationsTable;
  $AgentMessagesTableTable get agentMessagesTable =>
      attachedDatabase.agentMessagesTable;
  AgentMessageDaoManager get managers => AgentMessageDaoManager(this);
}

class AgentMessageDaoManager {
  final _$AgentMessageDaoMixin _db;
  AgentMessageDaoManager(this._db);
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
  $$AgentMessagesTableTableTableManager get agentMessagesTable =>
      $$AgentMessagesTableTableTableManager(
        _db.attachedDatabase,
        _db.agentMessagesTable,
      );
}
