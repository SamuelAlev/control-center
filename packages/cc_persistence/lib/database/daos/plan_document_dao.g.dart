// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'plan_document_dao.dart';

// ignore_for_file: type=lint
mixin _$PlanDocumentDaoMixin on DatabaseAccessor<WorkspaceDatabase> {
  $PipelineRunsTableTable get pipelineRunsTable =>
      attachedDatabase.pipelineRunsTable;
  $SpacesTableTable get spacesTable => attachedDatabase.spacesTable;
  $ConversationsTableTable get conversationsTable =>
      attachedDatabase.conversationsTable;
  $PlanDocumentsTableTable get planDocumentsTable =>
      attachedDatabase.planDocumentsTable;
  PlanDocumentDaoManager get managers => PlanDocumentDaoManager(this);
}

class PlanDocumentDaoManager {
  final _$PlanDocumentDaoMixin _db;
  PlanDocumentDaoManager(this._db);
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
  $$PlanDocumentsTableTableTableManager get planDocumentsTable =>
      $$PlanDocumentsTableTableTableManager(
        _db.attachedDatabase,
        _db.planDocumentsTable,
      );
}
