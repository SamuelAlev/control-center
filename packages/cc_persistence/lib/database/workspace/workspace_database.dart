import 'dart:convert';

import 'package:cc_persistence/database/daos/action_policy_dao.dart';
import 'package:cc_persistence/database/daos/activity_log_dao.dart';
import 'package:cc_persistence/database/daos/agent_dao.dart';
import 'package:cc_persistence/database/daos/agent_goal_run_dao.dart';
import 'package:cc_persistence/database/daos/agent_runtime_state_dao.dart';
import 'package:cc_persistence/database/daos/agent_working_memory_dao.dart';
import 'package:cc_persistence/database/daos/approval_dao.dart';
import 'package:cc_persistence/database/daos/approval_routing_policy_dao.dart';
import 'package:cc_persistence/database/daos/budget_dao.dart';
import 'package:cc_persistence/database/daos/calendar_dao.dart';
import 'package:cc_persistence/database/daos/chat_link_dao.dart';
import 'package:cc_persistence/database/daos/code_mode_dao.dart';
import 'package:cc_persistence/database/daos/conversation_dao.dart';
import 'package:cc_persistence/database/daos/conversation_goal_dao.dart';
import 'package:cc_persistence/database/daos/cron_execution_dao.dart';
import 'package:cc_persistence/database/daos/document_dao.dart';
import 'package:cc_persistence/database/daos/environment_dao.dart';
import 'package:cc_persistence/database/daos/episodic_edge_dao.dart';
import 'package:cc_persistence/database/daos/evals_dao.dart';
import 'package:cc_persistence/database/daos/goal_dao.dart';
import 'package:cc_persistence/database/daos/guard_decision_dao.dart';
import 'package:cc_persistence/database/daos/improvement_proposal_dao.dart';
import 'package:cc_persistence/database/daos/isolated_repo_dao.dart';
import 'package:cc_persistence/database/daos/mcp_server_dao.dart';
import 'package:cc_persistence/database/daos/meeting_dao.dart';
import 'package:cc_persistence/database/daos/memory_conflict_dao.dart';
import 'package:cc_persistence/database/daos/memory_domain_dao.dart';
import 'package:cc_persistence/database/daos/memory_fact_dao.dart';
import 'package:cc_persistence/database/daos/memory_policy_dao.dart';
import 'package:cc_persistence/database/daos/messaging_dao.dart';
import 'package:cc_persistence/database/daos/notification_feed_dao.dart';
import 'package:cc_persistence/database/daos/orchestration_dao.dart';
import 'package:cc_persistence/database/daos/peer_ask_dao.dart';
import 'package:cc_persistence/database/daos/pipeline_dao.dart';
import 'package:cc_persistence/database/daos/pipeline_run_dao.dart';
import 'package:cc_persistence/database/daos/pipeline_trigger_dao.dart';
import 'package:cc_persistence/database/daos/plan_studio_dao.dart';
import 'package:cc_persistence/database/daos/pr_reminder_dao.dart';
import 'package:cc_persistence/database/daos/project_dao.dart';
import 'package:cc_persistence/database/daos/provider_policy_dao.dart';
import 'package:cc_persistence/database/daos/pull_request_dao.dart';
import 'package:cc_persistence/database/daos/rebac_dao.dart';
import 'package:cc_persistence/database/daos/repo_dao.dart';
import 'package:cc_persistence/database/daos/review_dao.dart';
import 'package:cc_persistence/database/daos/review_space_dao.dart';
import 'package:cc_persistence/database/daos/review_studio_dao.dart';
import 'package:cc_persistence/database/daos/rig_dao.dart';
import 'package:cc_persistence/database/daos/run_transcript_dao.dart';
import 'package:cc_persistence/database/daos/sandbox_exec_grant_dao.dart';
import 'package:cc_persistence/database/daos/skill_scan_dao.dart';
import 'package:cc_persistence/database/daos/skill_source_dao.dart';
import 'package:cc_persistence/database/daos/space_extras_dao.dart';
import 'package:cc_persistence/database/daos/space_folder_dao.dart';
import 'package:cc_persistence/database/daos/space_repo_dao.dart';
import 'package:cc_persistence/database/daos/space_stack_dao.dart';
import 'package:cc_persistence/database/daos/team_activity_dao.dart';
import 'package:cc_persistence/database/daos/team_dao.dart';
import 'package:cc_persistence/database/daos/ticket_dao.dart';
import 'package:cc_persistence/database/daos/ticket_link_dao.dart';
import 'package:cc_persistence/database/daos/ticket_sync_dao.dart';
import 'package:cc_persistence/database/daos/todo_dao.dart';
import 'package:cc_persistence/database/daos/user_activity_dao.dart';
import 'package:cc_persistence/database/daos/voice_profile_dao.dart';
import 'package:cc_persistence/database/daos/wake_dao.dart';
import 'package:cc_persistence/database/daos/wake_rule_dao.dart';
import 'package:cc_persistence/database/daos/webhook_delivery_dao.dart';
import 'package:cc_persistence/database/daos/work_product_dao.dart';
import 'package:cc_persistence/database/daos/working_memory_item_dao.dart';
import 'package:cc_persistence/database/daos/workspace_invite_dao.dart';
import 'package:cc_persistence/database/daos/workspace_member_dao.dart';
import 'package:cc_persistence/database/daos/workspace_role_dao.dart';
import 'package:cc_persistence/database/daos/workspace_setting_dao.dart';
import 'package:cc_persistence/database/daos/write_ledger_dao.dart';
import 'package:cc_persistence/database/schema/converged_database.dart';
import 'package:cc_persistence/database/schema/schema_converge.dart';
import 'package:cc_persistence/database/tables/action_policies_table.dart';
import 'package:cc_persistence/database/tables/activity_log_table.dart';
import 'package:cc_persistence/database/tables/agent_goal_runs_table.dart';
import 'package:cc_persistence/database/tables/agent_run_logs.dart';
import 'package:cc_persistence/database/tables/agent_run_payloads_table.dart';
import 'package:cc_persistence/database/tables/agent_runtime_state_table.dart';
import 'package:cc_persistence/database/tables/agent_working_memory.dart';
import 'package:cc_persistence/database/tables/agents.dart';
import 'package:cc_persistence/database/tables/approval_comments_table.dart';
import 'package:cc_persistence/database/tables/approval_escalations_table.dart';
import 'package:cc_persistence/database/tables/approval_routing_policies_table.dart';
import 'package:cc_persistence/database/tables/approvals_table.dart';
import 'package:cc_persistence/database/tables/budget_incidents_table.dart';
import 'package:cc_persistence/database/tables/budget_policy_table.dart';
import 'package:cc_persistence/database/tables/calendar_accounts.dart';
import 'package:cc_persistence/database/tables/calendar_events.dart';
import 'package:cc_persistence/database/tables/calendar_sources.dart';
import 'package:cc_persistence/database/tables/catalog_files_table.dart';
import 'package:cc_persistence/database/tables/chat_links_tables.dart';
import 'package:cc_persistence/database/tables/checks/column_checks.dart';
import 'package:cc_persistence/database/tables/checks/stored_values_agents.dart';
import 'package:cc_persistence/database/tables/checks/stored_values_documents.dart';
import 'package:cc_persistence/database/tables/checks/stored_values_platform.dart';
import 'package:cc_persistence/database/tables/checks/stored_values_spaces.dart';
import 'package:cc_persistence/database/tables/code_mode_tables.dart';
import 'package:cc_persistence/database/tables/conversation_activity.dart';
import 'package:cc_persistence/database/tables/conversation_goals_table.dart';
import 'package:cc_persistence/database/tables/conversation_message_embeddings_table.dart';
import 'package:cc_persistence/database/tables/conversation_messages.dart';
import 'package:cc_persistence/database/tables/conversation_reads.dart';
import 'package:cc_persistence/database/tables/conversations.dart';
import 'package:cc_persistence/database/tables/cron_executions_table.dart';
import 'package:cc_persistence/database/tables/document_revisions_table.dart';
import 'package:cc_persistence/database/tables/document_user_prefs_table.dart';
import 'package:cc_persistence/database/tables/documents_table.dart';
import 'package:cc_persistence/database/tables/editor_layouts_table.dart';
import 'package:cc_persistence/database/tables/environment_definitions.dart';
import 'package:cc_persistence/database/tables/environment_runs.dart';
import 'package:cc_persistence/database/tables/episodic_edges.dart';
import 'package:cc_persistence/database/tables/evals_tables.dart';
import 'package:cc_persistence/database/tables/goals_table.dart';
import 'package:cc_persistence/database/tables/guard_decisions_table.dart';
import 'package:cc_persistence/database/tables/imported_authority_holds_table.dart';
import 'package:cc_persistence/database/tables/improvement_proposals_table.dart';
import 'package:cc_persistence/database/tables/isolated_repos.dart';
import 'package:cc_persistence/database/tables/mcp_servers.dart';
import 'package:cc_persistence/database/tables/meeting_action_items.dart';
import 'package:cc_persistence/database/tables/meeting_calendar_links.dart';
import 'package:cc_persistence/database/tables/meeting_decisions.dart';
import 'package:cc_persistence/database/tables/meeting_speakers.dart';
import 'package:cc_persistence/database/tables/meeting_transcript_segments.dart';
import 'package:cc_persistence/database/tables/meetings.dart';
import 'package:cc_persistence/database/tables/memory_conflicts.dart';
import 'package:cc_persistence/database/tables/memory_domains.dart';
import 'package:cc_persistence/database/tables/memory_fact_embeddings.dart';
import 'package:cc_persistence/database/tables/memory_facts.dart';
import 'package:cc_persistence/database/tables/memory_policies.dart';
import 'package:cc_persistence/database/tables/message_reactions_table.dart';
import 'package:cc_persistence/database/tables/notification_feed_table.dart';
import 'package:cc_persistence/database/tables/notification_item_states_table.dart';
import 'package:cc_persistence/database/tables/notification_read_marks_table.dart';
import 'package:cc_persistence/database/tables/orchestrations_table.dart';
import 'package:cc_persistence/database/tables/peer_asks_table.dart';
import 'package:cc_persistence/database/tables/pipeline_run_snapshots_table.dart';
import 'package:cc_persistence/database/tables/pipeline_runs_table.dart';
import 'package:cc_persistence/database/tables/pipeline_step_runs_table.dart';
import 'package:cc_persistence/database/tables/pipeline_triggers_table.dart';
import 'package:cc_persistence/database/tables/pipelines_table.dart';
import 'package:cc_persistence/database/tables/plan_divergences_table.dart';
import 'package:cc_persistence/database/tables/plan_studio_tables.dart';
import 'package:cc_persistence/database/tables/pr_reminders_table.dart';
import 'package:cc_persistence/database/tables/pr_state_tables.dart';
import 'package:cc_persistence/database/tables/projects_table.dart';
import 'package:cc_persistence/database/tables/provider_policies.dart';
import 'package:cc_persistence/database/tables/pull_requests.dart';
import 'package:cc_persistence/database/tables/rebac_tuples_table.dart';
import 'package:cc_persistence/database/tables/repos.dart';
import 'package:cc_persistence/database/tables/review_drafts.dart';
import 'package:cc_persistence/database/tables/review_spaces.dart';
import 'package:cc_persistence/database/tables/review_studio_tables.dart';
import 'package:cc_persistence/database/tables/rigs_tables.dart';
import 'package:cc_persistence/database/tables/run_call_usages_table.dart';
import 'package:cc_persistence/database/tables/sandbox_exec_grants_table.dart';
import 'package:cc_persistence/database/tables/skill_scan_results_table.dart';
import 'package:cc_persistence/database/tables/skill_sources_table.dart';
import 'package:cc_persistence/database/tables/space_autonomy_table.dart';
import 'package:cc_persistence/database/tables/space_environments.dart';
import 'package:cc_persistence/database/tables/space_folders_table.dart';
import 'package:cc_persistence/database/tables/space_notes_table.dart';
import 'package:cc_persistence/database/tables/space_repos.dart';
import 'package:cc_persistence/database/tables/space_stack_entries.dart';
import 'package:cc_persistence/database/tables/space_state_tables.dart';
import 'package:cc_persistence/database/tables/spaces.dart';
import 'package:cc_persistence/database/tables/team_activity_log_table.dart';
import 'package:cc_persistence/database/tables/teams_table.dart';
import 'package:cc_persistence/database/tables/ticket_links_table.dart';
import 'package:cc_persistence/database/tables/ticket_sync_configs_table.dart';
import 'package:cc_persistence/database/tables/ticket_sync_links_table.dart';
import 'package:cc_persistence/database/tables/ticket_sync_log_table.dart';
import 'package:cc_persistence/database/tables/tickets_table.dart';
import 'package:cc_persistence/database/tables/todos_table.dart';
import 'package:cc_persistence/database/tables/transcript_segments_table.dart';
import 'package:cc_persistence/database/tables/transcripts_table.dart';
import 'package:cc_persistence/database/tables/user_activity_table.dart';
import 'package:cc_persistence/database/tables/voice_profiles.dart';
import 'package:cc_persistence/database/tables/wake_tables.dart';
import 'package:cc_persistence/database/tables/webhook_deliveries_table.dart';
import 'package:cc_persistence/database/tables/work_product_revisions_table.dart';
import 'package:cc_persistence/database/tables/work_products_table.dart';
import 'package:cc_persistence/database/tables/working_memory_items.dart';
import 'package:cc_persistence/database/tables/workspace_invites_table.dart';
import 'package:cc_persistence/database/tables/workspace_members_table.dart';
import 'package:cc_persistence/database/tables/workspace_meta_table.dart';
import 'package:cc_persistence/database/tables/workspace_roles_table.dart';
import 'package:cc_persistence/database/tables/workspace_settings_table.dart';
import 'package:cc_persistence/database/tables/write_ledger_table.dart';
import 'package:cc_persistence/database/utils/storage_errors.dart';
import 'package:cc_persistence/src/vector_extension.dart';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';

part 'workspace_database.g.dart';
part 'workspace_canvas_format.dart';
part 'workspace_pipeline_rename.dart';

/// One workspace's DB (`<dataDir>/<workspaceId>/workspace.db`).
///
/// Isolation boundary: this class does not declare global/other-workspace
/// tables, so cross-workspace reads do not compile. `workspaceId` columns are
/// still written (FTS/self-describing). Multi-workspace reads go through
/// `CrossWorkspaceQueries` only. Opens lazily on first touch.
///
/// The code index derived from the workspace's checkouts is not here: it is
/// `CodeIndexDatabase`, in `code_index.db` beside this file.
@DriftDatabase(
  tables: [
    ReposTable,
    AgentsTable,
    AgentRunLogsTable,
    AgentRunPayloadsTable,
    AgentGoalRunsTable,
    PullRequestsTable,
    ReviewDrafts,
    SpacesTable,
    ConversationsTable,
    SpaceReposTable,
    CatalogFilesTable,
    SpaceNotesTable,
    SpaceAutonomyTable,
    MessageReactionsTable,
    ConversationMessagesTable,
    ConversationMessageEmbeddingsTable,
    ConversationActivityTable,
    ConversationReadsTable,
    ReviewSpacesTable,
    ActivityLogTable,
    BudgetPolicyTable,
    AgentWorkingMemoryTable,
    MemoryDomainsTable,
    MemoryFactsTable,
    MemoryFactEmbeddingsTable,
    MemoryPoliciesTable,
    MemoryConflictsTable,
    EpisodicEdgesTable,
    WorkingMemoryItemsTable,
    PipelineRunsTable,
    PipelineRunSnapshotsTable,
    PipelineStepRunsTable,
    PipelinesTable,
    PipelineTriggersTable,
    TicketsTable,
    TicketLinksTable,
    ProjectsTable,
    SpaceFoldersTable,
    TeamsTable,
    IsolatedReposTable,
    SpaceStackEntriesTable,
    MeetingsTable,
    MeetingTranscriptSegmentsTable,
    MeetingActionItemsTable,
    MeetingDecisionsTable,
    MeetingSpeakersTable,
    CalendarAccountsTable,
    CalendarEventsTable,
    CalendarSourcesTable,
    MeetingCalendarLinksTable,
    VoiceProfilesTable,
    OrchestrationsTable,
    OrchestrationRevisionsTable,
    PlanDocumentsTable,
    PlaybooksTable,
    ReviewCohortsTable,
    ApiContractSnapshotsTable,
    VisualDiffSnapshotsTable,
    ReviewAxisResultsTable,
    ReviewDependencyDiffsTable,
    ReviewRunSnapshotsTable,
    ProviderPoliciesTable,
    GoalsTable,
    BudgetIncidentsTable,
    ApprovalsTable,
    ApprovalCommentsTable,
    ApprovalRoutingPoliciesTable,
    WorkProductsTable,
    WorkProductRevisionsTable,
    AgentRuntimeStateTable,
    TeamActivityLogTable,
    WebhookDeliveriesTable,
    CronExecutionsTable,
    TicketSyncConfigsTable,
    TicketSyncLinksTable,
    TicketSyncLogTable,
    WriteLedgerTable,
    TodosTable,
    WorkspaceMembersTable,
    WorkspaceInvitesTable,
    UserActivityTable,
    SessionRecordingsTable,
    GoldenSessionsTable,
    EvalSuitesTable,
    EvalRunsTable,
    AgentConfigVersionsTable,
    SkillEvalCampaignsTable,
    SkillEvalAttemptsTable,
    SkillEvalPoliciesTable,
    SkillScanResultsTable,
    ActionPoliciesTable,
    SandboxExecGrantsTable,
    GuardDecisionsTable,
    WorkspaceRolesTable,
    ConversationGoalsTable,
    TranscriptsTable,
    TranscriptSegmentsTable,
    ChatSpaceLinksTable,
    ChatUserLinksTable,
    WorkspaceMetaTable,
    WorkspaceSettingsTable,
    NotificationFeedTable,
    NotificationReadMarksTable,
    NotificationItemStatesTable,
    RigSessionsTable,
    RigActionLogTable,
    SkillSourcesTable,
    RunCallUsagesTable,
    EnvironmentDefinitionsTable,
    SpaceEnvironmentsTable,
    EnvironmentRunsTable,
    ImportedAuthorityHoldsTable,
    SpaceTakeoversTable,
    SpaceCheckersTable,
    EditorLayoutsTable,
    PendingPrRepliesTable,
    ApprovalEscalationsTable,
    PlanDivergencesTable,
    McpServersTable,
    CodeExecutionsTable,
    CodeExecutionPayloadsTable,
    CodeExecutionCallsTable,
    CodeModeStoreTable,
    AgentWakesTable,
    WakeRulesTable,
    PeerAsksTable,
    ImprovementProposalsTable,
    DocumentsTable,
    DocumentRevisionsTable,
    DocumentUserPrefsTable,
    RebacTuplesTable,
    PrRemindersTable,
  ],
  daos: [
    WorkspaceSettingDao,
    RepoDao,
    SpaceRepoDao,
    AgentDao,
    ActivityLogDao,
    PullRequestDao,
    ReviewDao,
    MessagingDao,
    ConversationDao,
    ReviewSpaceDao,
    AgentWorkingMemoryDao,
    MemoryDomainDao,
    MemoryFactDao,
    MemoryPolicyDao,
    MemoryConflictDao,
    EpisodicEdgeDao,
    WorkingMemoryItemDao,
    PipelineRunDao,
    PipelineDao,
    PipelineTriggerDao,
    TicketDao,
    TicketLinkDao,
    ProjectDao,
    SpaceFolderDao,
    TeamDao,
    IsolatedRepoDao,
    SpaceStackDao,
    MeetingDao,
    CalendarDao,
    VoiceProfileDao,
    OrchestrationDao,
    PlanStudioDao,
    ReviewStudioDao,
    SpaceExtrasDao,
    ProviderPolicyDao,
    GoalDao,
    BudgetDao,
    ApprovalDao,
    ApprovalRoutingPolicyDao,
    WorkProductDao,
    AgentRuntimeStateDao,
    TeamActivityDao,
    WebhookDeliveryDao,
    CronExecutionDao,
    TicketSyncDao,
    WriteLedgerDao,
    TodoDao,
    WorkspaceMemberDao,
    WorkspaceInviteDao,
    UserActivityDao,
    EvalsDao,
    SkillScanDao,
    ActionPolicyDao,
    ConversationGoalDao,
    RunTranscriptDao,
    AgentGoalRunDao,
    ChatLinkDao,
    NotificationFeedDao,
    RigDao,
    SkillSourceDao,
    SandboxExecGrantDao,
    GuardDecisionDao,
    WorkspaceRoleDao,
    EnvironmentDao,
    McpServerDao,
    CodeModeDao,
    WakeDao,
    WakeRuleDao,
    PeerAskDao,
    ImprovementProposalDao,
    DocumentDao,
    RebacDao,
    PrReminderDao,
  ],
)
class WorkspaceDatabase extends _$WorkspaceDatabase with ConvergedDatabase {
  /// Creates the database for the workspace identified by [workspaceId] over a
  /// host-supplied [QueryExecutor].
  ///
  /// The connection is injected so the package stays Flutter-free: the server
  /// passes `openWorkspaceDatabase(dataDir:, workspaceId:)`. Diagnostics route
  /// through the optional [onWarn]/[onError] sinks for the same reason.
  WorkspaceDatabase(
    super.e, {
    required this.workspaceId,
    this.installId = 'unknown',
    this.onWarn,
    this.onError,
    this.skipIntegrityCheck = false,
    this.onIntegrityChecked,
    this.upgradeSnapshotDirectory,
  }) {
    // The extension applies to connections opened after it is registered, and
    // the executor opens on the first statement, so this is early enough.
    ensureVectorExtensionRegistered();
  }

  /// Creates an in-memory workspace database for testing.
  WorkspaceDatabase.forTesting(super.e, {this.workspaceId = 'test-workspace'})
    : installId = 'test-install',
      onWarn = null,
      onError = null,
      skipIntegrityCheck = false,
      onIntegrityChecked = null,
      upgradeSnapshotDirectory = null {
    ensureVectorExtensionRegistered();
  }

  /// Skips the `PRAGMA quick_check` on this open.
  ///
  /// Set by `WorkspaceDatabaseManager` when this process has already checked
  /// this file. The check is a statement about bytes on disk that only this
  /// process writes, so paying 2.8s again on a reopen would re-derive an answer
  /// that cannot have changed — and reopening is now routine, because a
  /// cross-workspace read closes the files it opened.
  final bool skipIntegrityCheck;

  /// Called after a `quick_check` completes, with null when it passed and
  /// SQLite's finding when it failed, so the manager can stop asking for the
  /// check on later opens and can take a damaged workspace out of service.
  final void Function(String? failure)? onIntegrityChecked;

  /// The workspace this database holds.
  ///
  /// Every row in this file belongs to it. Code that needs to stamp a
  /// `workspaceId` column, or to call a DAO method that still takes one, reads
  /// it from here rather than threading a separate parameter that could
  /// disagree with the file it is writing to.
  final String workspaceId;

  /// The `server_meta.install_id` of the server that owns this file, stamped
  /// into [WorkspaceMetaTable] when the file is created.
  ///
  /// It is what lets `workspace.import` tell "this is my own file, re-adopted"
  /// from "this file came from another install" — the latter is allowed, but
  /// logged rather than invisible.
  final String installId;

  /// Warning sink (schema convergence, a slow integrity check). Host-injected.
  @override
  final void Function(String tag, String message)? onWarn;

  /// Error sink (e.g. a failed integrity check). Host-injected.
  final void Function(String tag, String message)? onError;

  @override
  final String? upgradeSnapshotDirectory;

  /// The current workspace schema version, as a const so non-database code
  /// (the server's /healthz build/compat block) can report it without
  /// instantiating a database. Keep in lockstep with [schemaVersion].
  ///
  /// Bump it whenever the declared schema changes (a table class, an index,
  /// a constraint): the version differing is what makes an existing file
  /// converge on its next open. There are no migration steps to write.
  static const int currentSchemaVersion = 56;

  /// The first schema whose canvas documents are JSON Canvas.
  static const int jsonCanvasSchemaVersion = 56;

  /// `PRAGMA application_id` of a workspace database: "CCWS".
  static const int fileApplicationId = 0x43435753;

  @override
  int get schemaVersion => currentSchemaVersion;

  @override
  int get applicationId => fileApplicationId;

  @override
  int get lastUnidentifiedVersion => 29;

  @override
  String get identityTable => 'workspace_meta';

  @override
  String get databaseLabel => 'workspace $workspaceId';

  /// Every row in this file belongs to [workspaceId], so a row that lost or
  /// never had its `workspace_id` gets this one.
  @override
  Map<String, Object> get convergeFills => {'workspace_id': workspaceId};

  static Future<SchemaSnapshot>? _declaredSchema;

  /// The schema a fresh workspace file holds, read once per process from an
  /// in-memory instance.
  static Future<SchemaSnapshot> declaredSchema() =>
      _declaredSchema ??= _readDeclaredSchema();

  static Future<SchemaSnapshot> _readDeclaredSchema() async {
    final db = WorkspaceDatabase(
      NativeDatabase.memory(),
      workspaceId: 'declared-schema',
    );
    try {
      return await SchemaSnapshot.read(db);
    } on Object {
      _declaredSchema = null;
      rethrow;
    } finally {
      await db.close();
    }
  }

  @override
  Future<SchemaSnapshot> loadDeclaredSchema() => declaredSchema();

  /// Writes a consistent, defragmented snapshot of this workspace to [path]
  /// using `VACUUM INTO`, on this database's own connection.
  ///
  /// Safe on a live WAL database (it takes a read transaction and writes a
  /// clean copy). For a file on disk prefer `snapshotDatabaseFile`, which
  /// copies on a connection of its own so nothing queues behind the copy;
  /// this is what an in-memory database has.
  Future<void> backupTo(String path) =>
      customStatement('VACUUM INTO ?', [path]);

  /// Everything a fresh file holds besides the FTS indexes `beforeOpen`
  /// installs: the declared tables with their indexes (partial and
  /// expression indexes included, each declared on its table class) and the
  /// row naming the workspace.
  Future<void> _createDeclaredSchema(Migrator m) async {
    await m.createAll();
    await into(workspaceMetaTable).insert(
      WorkspaceMetaTableCompanion.insert(
        workspaceId: workspaceId,
        installId: installId,
        createdWithSchemaVersion: schemaVersion,
        createdAt: Value(DateTime.now()),
      ),
      mode: InsertMode.insertOrReplace,
    );
  }

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (Migrator m) => createFresh(() => _createDeclaredSchema(m)),
    onUpgrade: (Migrator m, int from, int to) async {
      await upgradeByConverging(from, to);
      await _dropRetiredSettings(from);
      await _resetStaleActivity(from);
      await _stampArchivedConversations(from);
      await _purgeHistoricalAudioActivity(from);
    },
    beforeOpen: (_) async {
      await applyConnectionPragmas();
      await verifyIdentity();
      // The integrity check comes before anything below that writes. A
      // damaged file takes no more writes: every one would be laid on top of
      // the damage and carried into the next snapshot.
      if (await _foundDamaged()) {
        await customStatement('PRAGMA query_only = ON');
        try {
          await _initVectorIndex();
        } on Object catch (error) {
          onError?.call(
            'WorkspaceDatabase',
            'vector index unavailable for damaged workspace $workspaceId: '
                '${error.runtimeType}',
          );
        }
        return;
      }
      // vector_init builds the sqlite_vector extension's PER-CONNECTION,
      // in-memory context — it is NOT persisted in the database file. It must
      // therefore run on EVERY open, not just onCreate: an existing database
      // reopened after a restart otherwise has no context and every
      // vector KNN query fails with "unable to retrieve context".
      // beforeOpen runs after onCreate/onUpgrade, so the tables always exist
      // by now. A failure fails the open: the extension is a required native.
      await _initVectorIndex();
      // FTS5 external-content tables + their sync triggers. Idempotent
      // (everything is IF NOT EXISTS) and installed on every open rather than
      // only in `onCreate`: a trigger lost for any reason (maintenance, a
      // schema convergence, an adopted file) is otherwise never rebuilt and
      // the failure is silent — inserts stop reaching the index and search
      // just returns less and less.
      final createdFts = await _createFts5Tables();
      await _rebuildStaleFtsIndexes(createdFts);
      await _createMessageRevisionTrigger();
      await _createRebacCascadeTriggers();
      await optimize(onOpen: true);
    },
  );

  /// Settings keys nothing reads any more, by the schema version that
  /// retired them.
  ///
  /// Converging keeps every row that fits the declared tables, and a dead
  /// key's row fits: the table holds opaque key/value pairs. So a file from
  /// before a key's version loses its rows once, on the upgrade, after the
  /// pre-upgrade copy has kept them. `code_mode` (35): code mode is always
  /// on, so the workspace's choice of it means nothing.
  static const Map<String, int> _retiredSettingKeys = {'code_mode': 35};

  /// The summary a `/loop` row gets when the upgrade ends it.
  static const String loopEndedByUpgradeSummary =
      'This loop was ended by the upgrade: a loop is now a schedule. '
      'Recreate it with /loop.';

  /// Settles the goal rows schema 36 no longer has a place for, before the
  /// converger drops `kind` and builds the one-active-goal-per-agent index.
  ///
  /// First, while the `kind` column still exists, every active or paused
  /// `/loop` row is cancelled with [loopEndedByUpgradeSummary]: a loop is
  /// rebuilt as a wake rule, and once the column is gone the row would read
  /// as an ordinary goal. Then every active goal but each agent's newest (by
  /// `created_at`, then `id`) is cancelled: the converger keeps one row per
  /// duplicate key by deleting the others, which would throw a goal away;
  /// cancelling keeps every row and the index builds over one active goal
  /// per agent. A file with neither is left untouched.
  @override
  Future<void> prepareForConverge() async {
    await _settleGoalRunsForConverge();
    await _migratePermissionsToRebac();
    await _giveReviewDraftsTheirOwner();
    await _renamePipelineTemplatesToPipelines();
    await _removeBoardsOfTheFormerFormat();
  }

  /// Gives the review drafts of a file that kept one draft per pull request,
  /// whoever typed it, the owner the declared table keys them by.
  ///
  /// Such a draft names nobody. In a workspace with exactly one member it is
  /// that member's; with several it cannot be told whose text it is, and it
  /// is dropped so nobody is handed another member's unsent words. The forge
  /// is the linked repository's, GitHub when the repository is no longer
  /// linked (the only forge that existed when drafts carried none).
  Future<void> _giveReviewDraftsTheirOwner() async {
    if (!await _hasSchemaObject('review_drafts') ||
        await _hasColumn('review_drafts', 'user_id')) {
      return;
    }
    await customStatement('ALTER TABLE review_drafts ADD COLUMN user_id TEXT');
    await customStatement('ALTER TABLE review_drafts ADD COLUMN forge TEXT');
    if (await _hasSchemaObject('workspace_members')) {
      await customStatement(
        'UPDATE review_drafts SET user_id = '
        '(SELECT MIN(user_id) FROM workspace_members) '
        'WHERE (SELECT COUNT(DISTINCT user_id) FROM workspace_members) = 1',
      );
    }
    final dropped = await customUpdate(
      'DELETE FROM review_drafts WHERE user_id IS NULL',
      updates: {reviewDrafts},
      updateKind: UpdateKind.delete,
    );
    final byRepo =
        await _hasSchemaObject('repos') && await _hasColumn('repos', 'forge');
    await customStatement(
      'UPDATE review_drafts SET forge = COALESCE('
      '${byRepo ? '(SELECT r.forge FROM repos r '
                'WHERE r.remote_owner = review_drafts.owner COLLATE NOCASE '
                'AND r.remote_name = review_drafts.repo COLLATE NOCASE '
                "AND r.forge <> 'local' LIMIT 1), " : ''}'
      "'github')",
    );
    if (dropped > 0) {
      onWarn?.call(
        'SchemaConverge',
        '$databaseLabel: dropped $dropped review drafts that could not be '
            'given to one member',
      );
    }
  }

  Future<void> _settleGoalRunsForConverge() async {
    if (!await _hasSchemaObject('agent_goal_runs')) {
      return;
    }
    final hasKind = (await customSelect(
      "SELECT 1 FROM pragma_table_info('agent_goal_runs') WHERE name = 'kind'",
    ).get()).isNotEmpty;
    if (hasKind) {
      final loops = await customUpdate(
        "UPDATE agent_goal_runs SET status = 'cancelled', summary = ?, "
        "updated_at = CAST(strftime('%s', 'now') AS INTEGER) "
        "WHERE kind = 'loop' AND status IN ('active', 'paused')",
        variables: [Variable.withString(loopEndedByUpgradeSummary)],
        updates: {agentGoalRunsTable},
        updateKind: UpdateKind.update,
      );
      if (loops > 0) {
        onWarn?.call(
          'SchemaConverge',
          '$databaseLabel: cancelled $loops running loops (a loop is now a '
              'schedule)',
        );
      }
    }
    final cancelled = await customUpdate(
      "UPDATE agent_goal_runs SET status = 'cancelled', "
      "updated_at = CAST(strftime('%s', 'now') AS INTEGER) "
      "WHERE status = 'active' AND EXISTS ("
      'SELECT 1 FROM agent_goal_runs newer '
      'WHERE newer.agent_id = agent_goal_runs.agent_id '
      "AND newer.status = 'active' "
      'AND (newer.created_at > agent_goal_runs.created_at '
      'OR (newer.created_at = agent_goal_runs.created_at '
      'AND newer.id > agent_goal_runs.id)))',
      updates: {agentGoalRunsTable},
      updateKind: UpdateKind.update,
    );
    if (cancelled > 0) {
      onWarn?.call(
        'SchemaConverge',
        '$databaseLabel: cancelled $cancelled active goals that were not '
            "their agent's newest (one active goal per agent)",
      );
    }
  }

  Future<bool> _hasColumn(String table, String column) async =>
      (await customSelect(
        'SELECT 1 FROM pragma_table_info(?) WHERE name = ?',
        variables: [Variable.withString(table), Variable.withString(column)],
      ).get()).isNotEmpty;

  /// Migrates legacy per-feature permission tables and visibility columns into
  /// `rebac_tuples` before `SchemaConverger` drops them. Idempotent so both
  /// upgrades and imports from pre-v44 files preserve every grant/membership.
  Future<void> _migratePermissionsToRebac() async {
    await customStatement('''
      CREATE TABLE IF NOT EXISTS rebac_tuples (
        workspace_id TEXT NOT NULL,
        object_type TEXT NOT NULL,
        object_id TEXT NOT NULL,
        relation TEXT NOT NULL,
        subject_type TEXT NOT NULL,
        subject_id TEXT NOT NULL,
        subject_relation TEXT NOT NULL DEFAULT '',
        granted_by TEXT NULL,
        created_at INTEGER NOT NULL DEFAULT (CAST(strftime('%s', CURRENT_TIMESTAMP) AS INTEGER)),
        UNIQUE (object_type, object_id, relation, subject_type, subject_id, subject_relation)
      )
    ''');

    // Whether this file predates the tuples (schema 44). The defaults below
    // that are written where "no tuple exists" are for such a file only: on a
    // file that already lives on tuples, no tuple is an answer somebody gave
    // (a revoked grant, an owner who left), and writing the default back
    // would reopen what they closed on every later upgrade or import.
    final fileVersion = (await customSelect(
      'PRAGMA user_version',
    ).getSingle()).read<int>('user_version');
    final predatesTuples = fileVersion < 44;

    if (await _hasSchemaObject('workspace_member_repo_grants')) {
      await customStatement(
        'INSERT OR IGNORE INTO rebac_tuples '
        '(workspace_id, object_type, object_id, relation, '
        'subject_type, subject_id, subject_relation, created_at) '
        "SELECT ?, 'repo', repo_id, level, 'user', user_id, '', updated_at "
        'FROM workspace_member_repo_grants',
        [workspaceId],
      );
    }

    final hasSpaceParticipants = await _hasSchemaObject('space_participants');
    if (hasSpaceParticipants) {
      await customStatement(
        'INSERT OR IGNORE INTO rebac_tuples '
        '(workspace_id, object_type, object_id, relation, '
        'subject_type, subject_id, subject_relation, created_at) '
        "SELECT ?, 'space', space_id, "
        "CASE WHEN role IN ('owner', 'viewer', 'editor') THEN role ELSE 'participant' END, "
        "participant_type, principal_id, '', joined_at "
        'FROM space_participants '
        // A seat nobody cleaned up when its member left gave nothing then
        // and must not become access if that person is invited again.
        "WHERE participant_type <> 'user' "
        '${await _hasSchemaObject('workspace_members') ? 'OR principal_id IN (SELECT user_id FROM workspace_members)' : ''}',
        [workspaceId],
      );
      // The person who opened a space was its first human participant; they
      // own it, so it has someone besides an admin who may share or delete
      // it.
      await customStatement(
        "UPDATE OR IGNORE rebac_tuples SET relation = 'owner' "
        "WHERE object_type = 'space' AND relation = 'participant' "
        "AND subject_type = 'user' AND subject_relation = '' "
        'AND subject_id = (SELECT sp.principal_id FROM space_participants sp '
        'WHERE sp.space_id = rebac_tuples.object_id '
        "AND sp.participant_type = 'user' "
        'ORDER BY sp.joined_at, sp.rowid LIMIT 1) '
        'AND NOT EXISTS (SELECT 1 FROM rebac_tuples o '
        "WHERE o.object_type = 'space' "
        'AND o.object_id = rebac_tuples.object_id '
        "AND o.relation = 'owner')",
      );
    }

    if (predatesTuples && await _hasSchemaObject('spaces')) {
      // Every space of a file from before tuples was open to every member.
      const notExistsCondition =
          "r.object_type = 'space' AND r.object_id = spaces.id AND r.subject_type = 'workspace'";
      await customStatement(
        'INSERT OR IGNORE INTO rebac_tuples '
        '(workspace_id, object_type, object_id, relation, '
        'subject_type, subject_id, subject_relation, created_at) '
        "SELECT ?, 'space', id, 'editor', 'workspace', ?, 'member', created_at "
        'FROM spaces '
        'WHERE NOT EXISTS (SELECT 1 FROM rebac_tuples r WHERE $notExistsCondition)',
        [workspaceId, workspaceId],
      );
    }

    if (await _hasSchemaObject('conversations')) {
      await customStatement(
        'INSERT OR IGNORE INTO rebac_tuples '
        '(workspace_id, object_type, object_id, relation, '
        'subject_type, subject_id, subject_relation, created_at) '
        "SELECT ?, 'conversation', id, 'space', 'space', space_id, '', created_at "
        'FROM conversations',
        [workspaceId],
      );
    }

    if (await _hasSchemaObject('team_members')) {
      await customStatement(
        'INSERT OR IGNORE INTO rebac_tuples '
        '(workspace_id, object_type, object_id, relation, '
        'subject_type, subject_id, subject_relation) '
        "SELECT ?, 'team', team_id, "
        "CASE WHEN role = 'leader' THEN 'leader' ELSE 'member' END, "
        "'agent', agent_id, '' FROM team_members",
        [workspaceId],
      );
    }

    if (predatesTuples &&
        await _hasSchemaObject('teams') &&
        await _hasColumn('teams', 'leader_id')) {
      await customStatement(
        'INSERT OR IGNORE INTO rebac_tuples '
        '(workspace_id, object_type, object_id, relation, '
        'subject_type, subject_id, subject_relation, created_at) '
        "SELECT ?, 'team', id, 'leader', 'agent', leader_id, '', created_at "
        "FROM teams WHERE leader_id IS NOT NULL AND leader_id <> ''",
        [workspaceId],
      );
    }

    if (await _hasSchemaObject('ticket_collaborators')) {
      await customStatement(
        'INSERT OR IGNORE INTO rebac_tuples '
        '(workspace_id, object_type, object_id, relation, '
        'subject_type, subject_id, subject_relation, created_at) '
        "SELECT ?, 'ticket', ticket_id, role, collaborator_type, principal_id, '', joined_at "
        'FROM ticket_collaborators',
        [workspaceId],
      );
    }

    if (await _hasSchemaObject('memory_access_grants')) {
      await customStatement(
        'INSERT OR IGNORE INTO rebac_tuples '
        '(workspace_id, object_type, object_id, relation, '
        'subject_type, subject_id, subject_relation) '
        "SELECT ?, 'memory_domain', memory_domain, "
        "CASE permission WHEN 'write' THEN 'writer' WHEN 'none' THEN 'denied' ELSE 'reader' END, "
        "'agent_role', agent_role, 'member' FROM memory_access_grants",
        [workspaceId],
      );
    }

    if (await _hasSchemaObject('agents') &&
        await _hasColumn('agents', 'visibility')) {
      String? ownerUserId;
      if (await _hasSchemaObject('workspace_members')) {
        final ownerRow = await customSelect(
          "SELECT user_id FROM workspace_members WHERE role = 'owner' LIMIT 1",
        ).getSingleOrNull();
        ownerUserId = ownerRow?.readNullable<String>('user_id');
      }
      if (ownerUserId != null && ownerUserId.isNotEmpty) {
        await customStatement(
          'INSERT OR IGNORE INTO rebac_tuples '
          '(workspace_id, object_type, object_id, relation, '
          'subject_type, subject_id, subject_relation, created_at) '
          "SELECT ?, 'agent', id, 'owner', 'user', ?, '', created_at "
          "FROM agents WHERE visibility = 'private'",
          [workspaceId, ownerUserId],
        );
      } else {
        await customStatement(
          'INSERT OR IGNORE INTO rebac_tuples '
          '(workspace_id, object_type, object_id, relation, '
          'subject_type, subject_id, subject_relation, created_at) '
          "SELECT ?, 'agent', id, 'owner', 'workspace', ?, 'admin', created_at "
          "FROM agents WHERE visibility = 'private'",
          [workspaceId, workspaceId],
        );
      }
      await customStatement(
        'INSERT OR IGNORE INTO rebac_tuples '
        '(workspace_id, object_type, object_id, relation, '
        'subject_type, subject_id, subject_relation, created_at) '
        "SELECT ?, 'agent', id, 'runner', 'workspace', ?, 'member', created_at "
        "FROM agents WHERE visibility <> 'private'",
        [workspaceId, workspaceId],
      );
    }

    if (predatesTuples && await _hasSchemaObject('mcp_servers')) {
      if (await _hasColumn('mcp_servers', 'user_id')) {
        await customStatement(
          'INSERT OR IGNORE INTO rebac_tuples '
          '(workspace_id, object_type, object_id, relation, '
          'subject_type, subject_id, subject_relation, created_at) '
          "SELECT ?, 'mcp_server', id, 'owner', 'workspace', ?, 'admin', created_at "
          "FROM mcp_servers WHERE user_id = '' "
          "AND NOT EXISTS (SELECT 1 FROM rebac_tuples r WHERE r.object_type = 'mcp_server' AND r.object_id = mcp_servers.id)",
          [workspaceId, workspaceId],
        );
        await customStatement(
          'INSERT OR IGNORE INTO rebac_tuples '
          '(workspace_id, object_type, object_id, relation, '
          'subject_type, subject_id, subject_relation, created_at) '
          "SELECT ?, 'mcp_server', id, 'caller', 'workspace', ?, 'member', created_at "
          "FROM mcp_servers WHERE user_id = '' "
          "AND NOT EXISTS (SELECT 1 FROM rebac_tuples r WHERE r.object_type = 'mcp_server' AND r.object_id = mcp_servers.id AND r.relation = 'caller')",
          [workspaceId, workspaceId],
        );
        await customStatement(
          'INSERT OR IGNORE INTO rebac_tuples '
          '(workspace_id, object_type, object_id, relation, '
          'subject_type, subject_id, subject_relation, created_at) '
          "SELECT ?, 'mcp_server', id, 'owner', 'user', user_id, '', created_at "
          "FROM mcp_servers WHERE user_id <> '' "
          "AND NOT EXISTS (SELECT 1 FROM rebac_tuples r WHERE r.object_type = 'mcp_server' AND r.object_id = mcp_servers.id)",
          [workspaceId],
        );
        await customStatement(
          'INSERT OR IGNORE INTO rebac_tuples '
          '(workspace_id, object_type, object_id, relation, '
          'subject_type, subject_id, subject_relation, created_at) '
          "SELECT ?, 'mcp_server', id, 'caller', 'user', user_id, '', created_at "
          "FROM mcp_servers WHERE user_id <> '' "
          "AND NOT EXISTS (SELECT 1 FROM rebac_tuples r WHERE r.object_type = 'mcp_server' AND r.object_id = mcp_servers.id AND r.relation = 'caller')",
          [workspaceId],
        );
      } else {
        await customStatement(
          'INSERT OR IGNORE INTO rebac_tuples '
          '(workspace_id, object_type, object_id, relation, '
          'subject_type, subject_id, subject_relation, created_at) '
          "SELECT ?, 'mcp_server', id, 'owner', 'workspace', ?, 'admin', created_at "
          'FROM mcp_servers '
          "WHERE NOT EXISTS (SELECT 1 FROM rebac_tuples r WHERE r.object_type = 'mcp_server' AND r.object_id = mcp_servers.id)",
          [workspaceId, workspaceId],
        );
        await customStatement(
          'INSERT OR IGNORE INTO rebac_tuples '
          '(workspace_id, object_type, object_id, relation, '
          'subject_type, subject_id, subject_relation, created_at) '
          "SELECT ?, 'mcp_server', id, 'caller', 'workspace', ?, 'member', created_at "
          'FROM mcp_servers '
          "WHERE NOT EXISTS (SELECT 1 FROM rebac_tuples r WHERE r.object_type = 'mcp_server' AND r.object_id = mcp_servers.id AND r.relation = 'caller')",
          [workspaceId, workspaceId],
        );
      }
    }

    if (predatesTuples && await _hasSchemaObject('meetings')) {
      await customStatement(
        'INSERT OR IGNORE INTO rebac_tuples '
        '(workspace_id, object_type, object_id, relation, '
        'subject_type, subject_id, subject_relation, created_at) '
        "SELECT ?, 'meeting', id, 'editor', 'workspace', ?, 'member', created_at "
        'FROM meetings '
        "WHERE NOT EXISTS (SELECT 1 FROM rebac_tuples r WHERE r.object_type = 'meeting' AND r.object_id = meetings.id)",
        [workspaceId, workspaceId],
      );
    }

    if (predatesTuples && await _hasSchemaObject('calendar_accounts')) {
      // An account connected before accounts had owners is the workspace's:
      // its admins manage it (nobody else could disconnect it otherwise).
      await customStatement(
        'INSERT OR IGNORE INTO rebac_tuples '
        '(workspace_id, object_type, object_id, relation, '
        'subject_type, subject_id, subject_relation, created_at) '
        "SELECT ?, 'calendar_account', id, 'owner', 'workspace', ?, 'admin', created_at "
        "FROM calendar_accounts WHERE user_id = '' "
        "AND NOT EXISTS (SELECT 1 FROM rebac_tuples r WHERE r.object_type = 'calendar_account' AND r.object_id = calendar_accounts.id)",
        [workspaceId, workspaceId],
      );
      await customStatement(
        'INSERT OR IGNORE INTO rebac_tuples '
        '(workspace_id, object_type, object_id, relation, '
        'subject_type, subject_id, subject_relation, created_at) '
        "SELECT ?, 'calendar_account', id, 'owner', 'user', user_id, '', created_at "
        "FROM calendar_accounts WHERE user_id <> '' "
        "AND NOT EXISTS (SELECT 1 FROM rebac_tuples r WHERE r.object_type = 'calendar_account' AND r.object_id = calendar_accounts.id)",
        [workspaceId],
      );
    }

    const entityTables = [
      ('repo', 'repos'),
      ('space', 'spaces'),
      ('space_folder', 'space_folders'),
      ('conversation', 'conversations'),
      ('team', 'teams'),
      ('ticket', 'tickets'),
      ('project', 'projects'),
      ('agent', 'agents'),
      ('mcp_server', 'mcp_servers'),
      ('meeting', 'meetings'),
      ('calendar_account', 'calendar_accounts'),
      ('document', 'documents'),
    ];
    for (final (objectType, tableName) in entityTables) {
      if (await _hasSchemaObject(tableName)) {
        await customStatement(
          'DELETE FROM rebac_tuples '
          'WHERE object_type = ? '
          'AND NOT EXISTS (SELECT 1 FROM $tableName t WHERE t.id = rebac_tuples.object_id)',
          [objectType],
        );
      }
    }
  }

  /// Empties `conversation_activity` in a file older than the column a
  /// version added to it. The converger adds the column empty, and a row is
  /// otherwise recomputed only when it is missing, so the old rows would keep
  /// reporting no value. `MessagingDao` refills the table from the messages
  /// before its first read.
  Future<void> _resetStaleActivity(int from) async {
    // 47: `last_user_message_at`.
    if (from < 47) {
      await customUpdate(
        'DELETE FROM conversation_activity',
        updates: {conversationActivityTable},
        updateKind: UpdateKind.delete,
      );
    }
  }

  /// Gives conversations archived before version 50 an archive time. The
  /// converger adds `archived_at` empty; archiving was the last write those
  /// rows took, so their update time is when it happened.
  Future<void> _stampArchivedConversations(int from) async {
    if (from >= 50) {
      return;
    }
    await customUpdate(
      'UPDATE conversations SET archived_at = updated_at '
      "WHERE status = 'archived' AND archived_at IS NULL",
      updates: {conversationsTable},
      updateKind: UpdateKind.update,
    );
  }

  /// Drops historical per-chunk audio ingestion audit rows from `user_activity`
  /// when upgrading from pre-v48 databases (these streaming ops now skip audit).
  Future<void> _purgeHistoricalAudioActivity(int from) async {
    if (from >= 48) {
      return;
    }
    await customUpdate(
      'DELETE FROM user_activity '
      "WHERE action IN ('meeting.ingestAudio', 'dictation.ingestAudio')",
      updates: {userActivityTable},
      updateKind: UpdateKind.delete,
    );
  }

  Future<void> _dropRetiredSettings(int from) async {
    for (final MapEntry(key: key, value: retiredAt)
        in _retiredSettingKeys.entries) {
      if (from >= retiredAt) {
        continue;
      }
      final dropped = await customUpdate(
        'DELETE FROM workspace_settings WHERE key = ?',
        variables: [Variable.withString(key)],
        updates: {workspaceSettingsTable},
        updateKind: UpdateKind.delete,
      );
      if (dropped > 0) {
        onWarn?.call(
          'SchemaConverge',
          '$databaseLabel v$from: dropped the retired setting $key',
        );
      }
    }
  }

  /// Runs the corruption check of this open and reports its outcome through
  /// [onIntegrityChecked]. True when SQLite found the file damaged.
  ///
  /// `quick_check`, NOT `integrity_check`. `integrity_check` verifies every
  /// b-tree page against every index entry, so its cost scales with the whole
  /// database: on a 2.6GB graph-heavy file it took 21s warm (worse cold).
  /// `quick_check` catches the corruption that actually happens (bad page
  /// structure, broken b-trees) while skipping the exhaustive cross-checks:
  /// 2.8s on that same file. It is paid once per file per process, on the
  /// file's first open. For a live workspace that is at boot: the owner
  /// membership pass touches every one of them before the server listens,
  /// side by side, so boot waits for the largest file and not for their sum.
  Future<bool> _foundDamaged() async {
    if (skipIntegrityCheck) {
      return false;
    }
    final startedAt = DateTime.now();
    final status = await _quickCheck();
    final damaged = status != 'ok';
    if (damaged) {
      onError?.call(
        'WorkspaceDatabase',
        'SQLite quick_check failed for workspace $workspaceId: $status',
      );
    }
    onIntegrityChecked?.call(damaged ? status : null);
    final elapsed = DateTime.now().difference(startedAt);
    if (elapsed > const Duration(seconds: 2)) {
      onWarn?.call(
        'WorkspaceDatabase',
        'quick_check took ${elapsed.inMilliseconds}ms for workspace '
            '$workspaceId — this workspace is large enough that opening it '
            'is a visible pause',
      );
    }
    return damaged;
  }

  /// `PRAGMA quick_check`'s finding: `ok`, or what it reported.
  ///
  /// Damage bad enough stops the check itself: SQLite then fails the
  /// statement with "database disk image is malformed" instead of returning
  /// a finding. That is the same verdict, so it is returned as one.
  Future<String> _quickCheck() async {
    try {
      final result = await customSelect('PRAGMA quick_check').get();
      return result.first.read<String>('quick_check');
    } on Object catch (error) {
      if (storageFailureOf(error) != StorageFailure.damaged) {
        rethrow;
      }
      return sqliteCauseOf(error)?.message ??
          'database disk image is malformed';
    }
  }

  /// The FTS5 indexes of this file and the table each one indexes.
  static const Map<String, String> _ftsContentTables = {
    'memory_facts_fts': 'memory_facts',
    'conversation_messages_fts': 'conversation_messages',
    'documents_fts': 'documents',
  };

  Future<bool> _hasSchemaObject(String name) async => (await customSelect(
    'SELECT 1 FROM sqlite_master WHERE name = ?',
    variables: [Variable.withString(name)],
  ).get()).isNotEmpty;

  /// Creates the FTS5 indexes and their sync triggers, and returns the names
  /// of the indexes this call had to create.
  ///
  /// `memory_facts_fts` keeps its `workspace_id` column even though a file
  /// now holds exactly one workspace: the column maps to the content table's
  /// own `workspace_id`, so FTS5 `rebuild` stays valid. The MATCH-level
  /// workspace filter (`toWorkspaceScopedFtsMatch`) is belt-and-braces rather
  /// than the isolation mechanism. The code index lives in its own file
  /// (`CodeIndexDatabase`).
  Future<Set<String>> _createFts5Tables() async {
    final created = <String>{
      for (final name in _ftsContentTables.keys)
        if (!await _hasSchemaObject(name)) name,
    };
    await customStatement('''
      CREATE VIRTUAL TABLE IF NOT EXISTS memory_facts_fts
      USING fts5(topic, content, workspace_id, content=memory_facts, content_rowid=rowid)
    ''');
    await customStatement('''
      CREATE TRIGGER IF NOT EXISTS memory_facts_ai AFTER INSERT ON memory_facts BEGIN
        INSERT INTO memory_facts_fts(rowid, topic, content, workspace_id)
        VALUES (new.rowid, new.topic, new.content, new.workspace_id);
      END
    ''');
    await customStatement('''
      CREATE TRIGGER IF NOT EXISTS memory_facts_ad AFTER DELETE ON memory_facts BEGIN
        INSERT INTO memory_facts_fts(memory_facts_fts, rowid, topic, content, workspace_id)
        VALUES ('delete', old.rowid, old.topic, old.content, old.workspace_id);
      END
    ''');
    await customStatement('''
      CREATE TRIGGER IF NOT EXISTS memory_facts_au AFTER UPDATE ON memory_facts BEGIN
        INSERT INTO memory_facts_fts(memory_facts_fts, rowid, topic, content, workspace_id)
        VALUES ('delete', old.rowid, old.topic, old.content, old.workspace_id);
        INSERT INTO memory_facts_fts(rowid, topic, content, workspace_id)
        VALUES (new.rowid, new.topic, new.content, new.workspace_id);
      END
    ''');
    // In-space message search (§8.4). Scoped by `space_id` — messages have
    // no `workspace_id` column (they belong to a space, which does), so the
    // search RPC validates space ownership and MATCHes with `space_id = ?`.
    await _createSpaceMessagesFts();
    await _createDocumentsFts();
    return created;
  }

  /// Creates the `documents_fts` external-content FTS5 index + sync triggers.
  Future<void> _createDocumentsFts() async {
    await customStatement('''
      CREATE VIRTUAL TABLE IF NOT EXISTS documents_fts
      USING fts5(title, content, workspace_id, content=documents, content_rowid=rowid)
    ''');
    await customStatement('''
      CREATE TRIGGER IF NOT EXISTS documents_ai AFTER INSERT ON documents BEGIN
        INSERT INTO documents_fts(rowid, title, content, workspace_id)
        VALUES (new.rowid, new.title, new.content, new.workspace_id);
      END
    ''');
    await customStatement('''
      CREATE TRIGGER IF NOT EXISTS documents_ad AFTER DELETE ON documents BEGIN
        INSERT INTO documents_fts(documents_fts, rowid, title, content, workspace_id)
        VALUES ('delete', old.rowid, old.title, old.content, old.workspace_id);
      END
    ''');
    await customStatement('''
      CREATE TRIGGER IF NOT EXISTS documents_au
      AFTER UPDATE OF title, content, workspace_id ON documents BEGIN
        INSERT INTO documents_fts(documents_fts, rowid, title, content, workspace_id)
        VALUES ('delete', old.rowid, old.title, old.content, old.workspace_id);
        INSERT INTO documents_fts(rowid, title, content, workspace_id)
        VALUES (new.rowid, new.title, new.content, new.workspace_id);
      END
    ''');
  }

  /// Creates the `conversation_messages_fts` external-content FTS5 index + its
  /// insert/delete/update sync triggers.
  Future<void> _createSpaceMessagesFts() async {
    await customStatement('''
      CREATE VIRTUAL TABLE IF NOT EXISTS conversation_messages_fts
      USING fts5(content, space_id, content=conversation_messages, content_rowid=rowid)
    ''');
    await customStatement('''
      CREATE TRIGGER IF NOT EXISTS conversation_messages_ai AFTER INSERT ON conversation_messages BEGIN
        INSERT INTO conversation_messages_fts(rowid, content, space_id)
        VALUES (new.rowid, new.content, new.space_id);
      END
    ''');
    await customStatement('''
      CREATE TRIGGER IF NOT EXISTS conversation_messages_ad AFTER DELETE ON conversation_messages BEGIN
        INSERT INTO conversation_messages_fts(conversation_messages_fts, rowid, content, space_id)
        VALUES ('delete', old.rowid, old.content, old.space_id);
      END
    ''');
    // `OF content, space_id` — the only two columns this index covers.
    // A streaming turn rewrites its row's meter columns on every flush and
    // its metadata whenever the turn changes state; without the column list
    // each of those ran a delete+insert of UNCHANGED text through FTS5.
    // (Embeddings no longer touch the row at all: they live in
    // `conversation_message_embeddings`.) Any statement that writes either
    // indexed column still fires, so the index cannot drift.
    await customStatement('''
      CREATE TRIGGER IF NOT EXISTS conversation_messages_au
      AFTER UPDATE OF content, space_id ON conversation_messages BEGIN
        INSERT INTO conversation_messages_fts(conversation_messages_fts, rowid, content, space_id)
        VALUES ('delete', old.rowid, old.content, old.space_id);
        INSERT INTO conversation_messages_fts(rowid, content, space_id)
        VALUES (new.rowid, new.content, new.space_id);
      END
    ''');
  }

  /// Installs the trigger that keeps `conversation_messages.revision`: one
  /// more on every `UPDATE` of a row, whatever the statement wrote.
  ///
  /// Installed on every open like the FTS triggers, because schema
  /// convergence drops every trigger. The trigger's own `UPDATE` sets a
  /// revision above the old one, so its `WHEN` stops it from firing itself
  /// (with or without `recursive_triggers`). A statement that writes a stale
  /// revision back gets a bump on top of the stored one, never a step back.
  Future<void> _createMessageRevisionTrigger() => customStatement('''
      CREATE TRIGGER IF NOT EXISTS conversation_messages_revision_au
      AFTER UPDATE ON conversation_messages
      WHEN new.revision <= old.revision BEGIN
        UPDATE conversation_messages SET revision = old.revision + 1
        WHERE rowid = new.rowid;
      END
    ''');

  /// Installs `AFTER DELETE` triggers that purge orphaned ReBAC tuples when
  /// any entity or workspace member row is deleted (via Drift or raw SQL).
  Future<void> _createRebacCascadeTriggers() async {
    await customStatement('''
      CREATE TRIGGER IF NOT EXISTS rebac_repo_ad
      AFTER DELETE ON repos BEGIN
        DELETE FROM rebac_tuples WHERE object_type = 'repo' AND object_id = old.id;
      END
    ''');
    await customStatement('''
      CREATE TRIGGER IF NOT EXISTS rebac_space_ad
      AFTER DELETE ON spaces BEGIN
        DELETE FROM rebac_tuples
        WHERE (object_type = 'space' AND object_id = old.id)
           OR (subject_type = 'space' AND subject_id = old.id);
      END
    ''');
    await customStatement('''
      CREATE TRIGGER IF NOT EXISTS rebac_space_folder_ad
      AFTER DELETE ON space_folders BEGIN
        DELETE FROM rebac_tuples
        WHERE (object_type = 'space_folder' AND object_id = old.id)
           OR (subject_type = 'space_folder' AND subject_id = old.id);
      END
    ''');
    await customStatement('''
      CREATE TRIGGER IF NOT EXISTS rebac_conversation_ad
      AFTER DELETE ON conversations BEGIN
        DELETE FROM rebac_tuples WHERE object_type = 'conversation' AND object_id = old.id;
      END
    ''');
    await customStatement('''
      CREATE TRIGGER IF NOT EXISTS rebac_team_ad
      AFTER DELETE ON teams BEGIN
        DELETE FROM rebac_tuples
        WHERE (object_type = 'team' AND object_id = old.id)
           OR (subject_type = 'team' AND subject_id = old.id);
      END
    ''');
    await customStatement('''
      CREATE TRIGGER IF NOT EXISTS rebac_agent_ad
      AFTER DELETE ON agents BEGIN
        DELETE FROM rebac_tuples
        WHERE (object_type = 'agent' AND object_id = old.id)
           OR (subject_type = 'agent' AND subject_id = old.id);
      END
    ''');
    await customStatement('''
      CREATE TRIGGER IF NOT EXISTS rebac_ticket_ad
      AFTER DELETE ON tickets BEGIN
        DELETE FROM rebac_tuples WHERE object_type = 'ticket' AND object_id = old.id;
      END
    ''');
    await customStatement('''
      CREATE TRIGGER IF NOT EXISTS rebac_project_ad
      AFTER DELETE ON projects BEGIN
        DELETE FROM rebac_tuples
        WHERE (object_type = 'project' AND object_id = old.id)
           OR (subject_type = 'project' AND subject_id = old.id);
      END
    ''');
    await customStatement('''
      CREATE TRIGGER IF NOT EXISTS rebac_document_ad
      AFTER DELETE ON documents BEGIN
        DELETE FROM rebac_tuples
        WHERE (object_type = 'document' AND object_id = old.id)
           OR (subject_type = 'document' AND subject_id = old.id);
      END
    ''');
    await customStatement('''
      CREATE TRIGGER IF NOT EXISTS rebac_meeting_ad
      AFTER DELETE ON meetings BEGIN
        DELETE FROM rebac_tuples WHERE object_type = 'meeting' AND object_id = old.id;
      END
    ''');
    await customStatement('''
      CREATE TRIGGER IF NOT EXISTS rebac_calendar_account_ad
      AFTER DELETE ON calendar_accounts BEGIN
        DELETE FROM rebac_tuples WHERE object_type = 'calendar_account' AND object_id = old.id;
      END
    ''');
    await customStatement('''
      CREATE TRIGGER IF NOT EXISTS rebac_mcp_server_ad
      AFTER DELETE ON mcp_servers BEGIN
        DELETE FROM rebac_tuples WHERE object_type = 'mcp_server' AND object_id = old.id;
      END
    ''');
    await customStatement('''
      CREATE TRIGGER IF NOT EXISTS rebac_workspace_member_ad
      AFTER DELETE ON workspace_members BEGIN
        DELETE FROM rebac_tuples
        WHERE subject_type = 'user' AND subject_id = old.user_id AND subject_relation = '';
      END
    ''');
  }

  /// Rebuilds the FTS indexes whose content may no longer match them.
  ///
  /// An external-content index addresses rows by rowid and is fed by
  /// triggers. It is stale when it was just created over existing rows
  /// ([created]), when the convergence rebuilt its content table (rows that
  /// broke a constraint were left behind without a delete trigger firing), or
  /// when the file was rewritten whole: SQLite does not promise that `VACUUM`
  /// keeps the rowids of a table without an integer primary key.
  Future<void> _rebuildStaleFtsIndexes(Set<String> created) async {
    final rebuilt = lastConvergeReport?.rebuiltTables.toSet() ?? const {};
    for (final MapEntry(key: index, value: content)
        in _ftsContentTables.entries) {
      if (created.contains(index) ||
          fileWasRewritten ||
          rebuilt.contains(content)) {
        await customStatement("INSERT INTO $index($index) VALUES('rebuild')");
      }
    }
  }

  /// Rebuilds every FTS5 index from its content table.
  ///
  /// Needed after anything that changed rows without the triggers seeing it
  /// or that may have renumbered rowids: adopting a file written by
  /// `VACUUM INTO` (a snapshot, an export) is the standing case.
  Future<void> rebuildFtsIndexes() async {
    for (final index in _ftsContentTables.keys) {
      await customStatement("INSERT INTO $index($index) VALUES('rebuild')");
    }
  }

  Future<void> _initVectorIndex() async {
    for (final table in workspaceVectorTables) {
      await customStatement(vectorInitStatement(table));
    }
  }
}
