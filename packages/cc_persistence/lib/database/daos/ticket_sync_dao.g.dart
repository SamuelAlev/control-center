// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ticket_sync_dao.dart';

// ignore_for_file: type=lint
mixin _$TicketSyncDaoMixin on DatabaseAccessor<WorkspaceDatabase> {
  $TicketSyncConfigsTableTable get ticketSyncConfigsTable =>
      attachedDatabase.ticketSyncConfigsTable;
  $TicketSyncLinksTableTable get ticketSyncLinksTable =>
      attachedDatabase.ticketSyncLinksTable;
  $ProjectsTableTable get projectsTable => attachedDatabase.projectsTable;
  $PipelineRunsTableTable get pipelineRunsTable =>
      attachedDatabase.pipelineRunsTable;
  $SpacesTableTable get spacesTable => attachedDatabase.spacesTable;
  $ConversationsTableTable get conversationsTable =>
      attachedDatabase.conversationsTable;
  $TicketsTableTable get ticketsTable => attachedDatabase.ticketsTable;
  $TicketSyncLogTableTable get ticketSyncLogTable =>
      attachedDatabase.ticketSyncLogTable;
  TicketSyncDaoManager get managers => TicketSyncDaoManager(this);
}

class TicketSyncDaoManager {
  final _$TicketSyncDaoMixin _db;
  TicketSyncDaoManager(this._db);
  $$TicketSyncConfigsTableTableTableManager get ticketSyncConfigsTable =>
      $$TicketSyncConfigsTableTableTableManager(
        _db.attachedDatabase,
        _db.ticketSyncConfigsTable,
      );
  $$TicketSyncLinksTableTableTableManager get ticketSyncLinksTable =>
      $$TicketSyncLinksTableTableTableManager(
        _db.attachedDatabase,
        _db.ticketSyncLinksTable,
      );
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
  $$TicketSyncLogTableTableTableManager get ticketSyncLogTable =>
      $$TicketSyncLogTableTableTableManager(
        _db.attachedDatabase,
        _db.ticketSyncLogTable,
      );
}
