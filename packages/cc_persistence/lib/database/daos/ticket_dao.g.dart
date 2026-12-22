// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ticket_dao.dart';

// ignore_for_file: type=lint
mixin _$TicketDaoMixin on DatabaseAccessor<WorkspaceDatabase> {
  $ProjectsTableTable get projectsTable => attachedDatabase.projectsTable;
  $PipelineRunsTableTable get pipelineRunsTable =>
      attachedDatabase.pipelineRunsTable;
  $SpacesTableTable get spacesTable => attachedDatabase.spacesTable;
  $ConversationsTableTable get conversationsTable =>
      attachedDatabase.conversationsTable;
  $TicketsTableTable get ticketsTable => attachedDatabase.ticketsTable;
  $RebacTuplesTableTable get rebacTuplesTable =>
      attachedDatabase.rebacTuplesTable;
  TicketDaoManager get managers => TicketDaoManager(this);
}

class TicketDaoManager {
  final _$TicketDaoMixin _db;
  TicketDaoManager(this._db);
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
  $$RebacTuplesTableTableTableManager get rebacTuplesTable =>
      $$RebacTuplesTableTableTableManager(
        _db.attachedDatabase,
        _db.rebacTuplesTable,
      );
}
