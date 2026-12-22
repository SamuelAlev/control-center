// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'document_dao.dart';

// ignore_for_file: type=lint
mixin _$DocumentDaoMixin on DatabaseAccessor<WorkspaceDatabase> {
  $PipelineRunsTableTable get pipelineRunsTable =>
      attachedDatabase.pipelineRunsTable;
  $SpacesTableTable get spacesTable => attachedDatabase.spacesTable;
  $ConversationsTableTable get conversationsTable =>
      attachedDatabase.conversationsTable;
  $ProjectsTableTable get projectsTable => attachedDatabase.projectsTable;
  $TicketsTableTable get ticketsTable => attachedDatabase.ticketsTable;
  $DocumentsTableTable get documentsTable => attachedDatabase.documentsTable;
  $DocumentRevisionsTableTable get documentRevisionsTable =>
      attachedDatabase.documentRevisionsTable;
  $DocumentUserPrefsTableTable get documentUserPrefsTable =>
      attachedDatabase.documentUserPrefsTable;
  DocumentDaoManager get managers => DocumentDaoManager(this);
}

class DocumentDaoManager {
  final _$DocumentDaoMixin _db;
  DocumentDaoManager(this._db);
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
  $$ProjectsTableTableTableManager get projectsTable =>
      $$ProjectsTableTableTableManager(_db.attachedDatabase, _db.projectsTable);
  $$TicketsTableTableTableManager get ticketsTable =>
      $$TicketsTableTableTableManager(_db.attachedDatabase, _db.ticketsTable);
  $$DocumentsTableTableTableManager get documentsTable =>
      $$DocumentsTableTableTableManager(
        _db.attachedDatabase,
        _db.documentsTable,
      );
  $$DocumentRevisionsTableTableTableManager get documentRevisionsTable =>
      $$DocumentRevisionsTableTableTableManager(
        _db.attachedDatabase,
        _db.documentRevisionsTable,
      );
  $$DocumentUserPrefsTableTableTableManager get documentUserPrefsTable =>
      $$DocumentUserPrefsTableTableTableManager(
        _db.attachedDatabase,
        _db.documentUserPrefsTable,
      );
}
