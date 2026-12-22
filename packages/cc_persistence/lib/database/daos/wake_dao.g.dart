// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'wake_dao.dart';

// ignore_for_file: type=lint
mixin _$WakeDaoMixin on DatabaseAccessor<WorkspaceDatabase> {
  $PipelineRunsTableTable get pipelineRunsTable =>
      attachedDatabase.pipelineRunsTable;
  $SpacesTableTable get spacesTable => attachedDatabase.spacesTable;
  $ConversationsTableTable get conversationsTable =>
      attachedDatabase.conversationsTable;
  $AgentWakesTableTable get agentWakesTable => attachedDatabase.agentWakesTable;
  WakeDaoManager get managers => WakeDaoManager(this);
}

class WakeDaoManager {
  final _$WakeDaoMixin _db;
  WakeDaoManager(this._db);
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
  $$AgentWakesTableTableTableManager get agentWakesTable =>
      $$AgentWakesTableTableTableManager(
        _db.attachedDatabase,
        _db.agentWakesTable,
      );
}
