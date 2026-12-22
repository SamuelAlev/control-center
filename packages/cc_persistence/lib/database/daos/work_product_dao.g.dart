// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'work_product_dao.dart';

// ignore_for_file: type=lint
mixin _$WorkProductDaoMixin on DatabaseAccessor<WorkspaceDatabase> {
  $ProjectsTableTable get projectsTable => attachedDatabase.projectsTable;
  $PipelineRunsTableTable get pipelineRunsTable =>
      attachedDatabase.pipelineRunsTable;
  $SpacesTableTable get spacesTable => attachedDatabase.spacesTable;
  $ConversationsTableTable get conversationsTable =>
      attachedDatabase.conversationsTable;
  $TicketsTableTable get ticketsTable => attachedDatabase.ticketsTable;
  $WorkProductRevisionsTableTable get workProductRevisionsTable =>
      attachedDatabase.workProductRevisionsTable;
  $WorkProductsTableTable get workProductsTable =>
      attachedDatabase.workProductsTable;
  WorkProductDaoManager get managers => WorkProductDaoManager(this);
}

class WorkProductDaoManager {
  final _$WorkProductDaoMixin _db;
  WorkProductDaoManager(this._db);
  $$ProjectsTableTableTableManager get projectsTable =>
      $$ProjectsTableTableTableManager(_db.attachedDatabase, _db.projectsTable);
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
  $$TicketsTableTableTableManager get ticketsTable =>
      $$TicketsTableTableTableManager(_db.attachedDatabase, _db.ticketsTable);
  $$WorkProductRevisionsTableTableTableManager get workProductRevisionsTable =>
      $$WorkProductRevisionsTableTableTableManager(
        _db.attachedDatabase,
        _db.workProductRevisionsTable,
      );
  $$WorkProductsTableTableTableManager get workProductsTable =>
      $$WorkProductsTableTableTableManager(
        _db.attachedDatabase,
        _db.workProductsTable,
      );
}
