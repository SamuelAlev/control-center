// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'space_memory_dao.dart';

// ignore_for_file: type=lint
mixin _$SpaceMemoryDaoMixin on DatabaseAccessor<WorkspaceDatabase> {
  $PipelineRunsTableTable get pipelineRunsTable =>
      attachedDatabase.pipelineRunsTable;
  $SpacesTableTable get spacesTable => attachedDatabase.spacesTable;
  $SpaceMemoriesTableTable get spaceMemoriesTable =>
      attachedDatabase.spaceMemoriesTable;
  $ProjectsTableTable get projectsTable => attachedDatabase.projectsTable;
  $ConversationsTableTable get conversationsTable =>
      attachedDatabase.conversationsTable;
  $TicketsTableTable get ticketsTable => attachedDatabase.ticketsTable;
  $DocumentsTableTable get documentsTable => attachedDatabase.documentsTable;
  $SpaceMemoryAttachmentsTableTable get spaceMemoryAttachmentsTable =>
      attachedDatabase.spaceMemoryAttachmentsTable;
  SpaceMemoryDaoManager get managers => SpaceMemoryDaoManager(this);
}

class SpaceMemoryDaoManager {
  final _$SpaceMemoryDaoMixin _db;
  SpaceMemoryDaoManager(this._db);
  $$PipelineRunsTableTableTableManager get pipelineRunsTable =>
      $$PipelineRunsTableTableTableManager(
        _db.attachedDatabase,
        _db.pipelineRunsTable,
      );
  $$SpacesTableTableTableManager get spacesTable =>
      $$SpacesTableTableTableManager(_db.attachedDatabase, _db.spacesTable);
  $$SpaceMemoriesTableTableTableManager get spaceMemoriesTable =>
      $$SpaceMemoriesTableTableTableManager(
        _db.attachedDatabase,
        _db.spaceMemoriesTable,
      );
  $$ProjectsTableTableTableManager get projectsTable =>
      $$ProjectsTableTableTableManager(_db.attachedDatabase, _db.projectsTable);
  $$ConversationsTableTableTableManager get conversationsTable =>
      $$ConversationsTableTableTableManager(
        _db.attachedDatabase,
        _db.conversationsTable,
      );
  $$TicketsTableTableTableManager get ticketsTable =>
      $$TicketsTableTableTableManager(_db.attachedDatabase, _db.ticketsTable);
  $$DocumentsTableTableTableManager get documentsTable =>
      $$DocumentsTableTableTableManager(
        _db.attachedDatabase,
        _db.documentsTable,
      );
  $$SpaceMemoryAttachmentsTableTableTableManager
  get spaceMemoryAttachmentsTable =>
      $$SpaceMemoryAttachmentsTableTableTableManager(
        _db.attachedDatabase,
        _db.spaceMemoryAttachmentsTable,
      );
}
