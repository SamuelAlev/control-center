// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'improvement_proposal_dao.dart';

// ignore_for_file: type=lint
mixin _$ImprovementProposalDaoMixin on DatabaseAccessor<WorkspaceDatabase> {
  $PipelineRunsTableTable get pipelineRunsTable =>
      attachedDatabase.pipelineRunsTable;
  $SpacesTableTable get spacesTable => attachedDatabase.spacesTable;
  $ConversationsTableTable get conversationsTable =>
      attachedDatabase.conversationsTable;
  $ProjectsTableTable get projectsTable => attachedDatabase.projectsTable;
  $TicketsTableTable get ticketsTable => attachedDatabase.ticketsTable;
  $AgentRunLogsTableTable get agentRunLogsTable =>
      attachedDatabase.agentRunLogsTable;
  $AgentGoalRunsTableTable get agentGoalRunsTable =>
      attachedDatabase.agentGoalRunsTable;
  $SkillEvalCampaignsTableTable get skillEvalCampaignsTable =>
      attachedDatabase.skillEvalCampaignsTable;
  $ImprovementProposalsTableTable get improvementProposalsTable =>
      attachedDatabase.improvementProposalsTable;
  ImprovementProposalDaoManager get managers =>
      ImprovementProposalDaoManager(this);
}

class ImprovementProposalDaoManager {
  final _$ImprovementProposalDaoMixin _db;
  ImprovementProposalDaoManager(this._db);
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
  $$AgentGoalRunsTableTableTableManager get agentGoalRunsTable =>
      $$AgentGoalRunsTableTableTableManager(
        _db.attachedDatabase,
        _db.agentGoalRunsTable,
      );
  $$SkillEvalCampaignsTableTableTableManager get skillEvalCampaignsTable =>
      $$SkillEvalCampaignsTableTableTableManager(
        _db.attachedDatabase,
        _db.skillEvalCampaignsTable,
      );
  $$ImprovementProposalsTableTableTableManager get improvementProposalsTable =>
      $$ImprovementProposalsTableTableTableManager(
        _db.attachedDatabase,
        _db.improvementProposalsTable,
      );
}
