// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'run_transcript_dao.dart';

// ignore_for_file: type=lint
mixin _$RunTranscriptDaoMixin on DatabaseAccessor<WorkspaceDatabase> {
  $PipelineRunsTableTable get pipelineRunsTable =>
      attachedDatabase.pipelineRunsTable;
  $SpacesTableTable get spacesTable => attachedDatabase.spacesTable;
  $ConversationsTableTable get conversationsTable =>
      attachedDatabase.conversationsTable;
  $ProjectsTableTable get projectsTable => attachedDatabase.projectsTable;
  $TicketsTableTable get ticketsTable => attachedDatabase.ticketsTable;
  $AgentRunLogsTableTable get agentRunLogsTable =>
      attachedDatabase.agentRunLogsTable;
  $ConversationMessagesTableTable get conversationMessagesTable =>
      attachedDatabase.conversationMessagesTable;
  $TranscriptsTableTable get transcriptsTable =>
      attachedDatabase.transcriptsTable;
  $TranscriptSegmentsTableTable get transcriptSegmentsTable =>
      attachedDatabase.transcriptSegmentsTable;
  RunTranscriptDaoManager get managers => RunTranscriptDaoManager(this);
}

class RunTranscriptDaoManager {
  final _$RunTranscriptDaoMixin _db;
  RunTranscriptDaoManager(this._db);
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
  $$AgentRunLogsTableTableTableManager get agentRunLogsTable =>
      $$AgentRunLogsTableTableTableManager(
        _db.attachedDatabase,
        _db.agentRunLogsTable,
      );
  $$ConversationMessagesTableTableTableManager get conversationMessagesTable =>
      $$ConversationMessagesTableTableTableManager(
        _db.attachedDatabase,
        _db.conversationMessagesTable,
      );
  $$TranscriptsTableTableTableManager get transcriptsTable =>
      $$TranscriptsTableTableTableManager(
        _db.attachedDatabase,
        _db.transcriptsTable,
      );
  $$TranscriptSegmentsTableTableTableManager get transcriptSegmentsTable =>
      $$TranscriptSegmentsTableTableTableManager(
        _db.attachedDatabase,
        _db.transcriptSegmentsTable,
      );
}
