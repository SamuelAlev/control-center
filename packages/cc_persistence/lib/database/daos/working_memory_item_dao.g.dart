// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'working_memory_item_dao.dart';

// ignore_for_file: type=lint
mixin _$WorkingMemoryItemDaoMixin on DatabaseAccessor<WorkspaceDatabase> {
  $PipelineRunsTableTable get pipelineRunsTable =>
      attachedDatabase.pipelineRunsTable;
  $SpacesTableTable get spacesTable => attachedDatabase.spacesTable;
  $ConversationsTableTable get conversationsTable =>
      attachedDatabase.conversationsTable;
  $WorkingMemoryItemsTableTable get workingMemoryItemsTable =>
      attachedDatabase.workingMemoryItemsTable;
  WorkingMemoryItemDaoManager get managers => WorkingMemoryItemDaoManager(this);
}

class WorkingMemoryItemDaoManager {
  final _$WorkingMemoryItemDaoMixin _db;
  WorkingMemoryItemDaoManager(this._db);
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
  $$WorkingMemoryItemsTableTableTableManager get workingMemoryItemsTable =>
      $$WorkingMemoryItemsTableTableTableManager(
        _db.attachedDatabase,
        _db.workingMemoryItemsTable,
      );
}
