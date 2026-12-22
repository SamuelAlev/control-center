// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'isolated_repo_dao.dart';

// ignore_for_file: type=lint
mixin _$IsolatedRepoDaoMixin on DatabaseAccessor<WorkspaceDatabase> {
  $ProjectsTableTable get projectsTable => attachedDatabase.projectsTable;
  $PipelineRunsTableTable get pipelineRunsTable =>
      attachedDatabase.pipelineRunsTable;
  $SpacesTableTable get spacesTable => attachedDatabase.spacesTable;
  $ConversationsTableTable get conversationsTable =>
      attachedDatabase.conversationsTable;
  $TicketsTableTable get ticketsTable => attachedDatabase.ticketsTable;
  $IsolatedReposTableTable get isolatedReposTable =>
      attachedDatabase.isolatedReposTable;
  IsolatedRepoDaoManager get managers => IsolatedRepoDaoManager(this);
}

class IsolatedRepoDaoManager {
  final _$IsolatedRepoDaoMixin _db;
  IsolatedRepoDaoManager(this._db);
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
  $$IsolatedReposTableTableTableManager get isolatedReposTable =>
      $$IsolatedReposTableTableTableManager(
        _db.attachedDatabase,
        _db.isolatedReposTable,
      );
}
