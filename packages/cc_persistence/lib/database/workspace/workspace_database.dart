import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:cc_domain/core/domain/value_objects/run_settings.dart';
import 'package:cc_domain/core/domain/value_objects/workspace_run_settings.dart';
import 'package:cc_domain/features/messaging/domain/services/agent_bus_limits.dart';
import 'package:cc_domain/features/pipelines/domain/builtin/builtin_pipeline_ids.dart'
    show kAlwaysOnPipelineIds;
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_agent_spec.dart';

import 'package:cc_persistence/database/daos/action_policy_dao.dart';
import 'package:cc_persistence/database/daos/activity_log_dao.dart';
import 'package:cc_persistence/database/daos/agent_goal_run_dao.dart';
import 'package:cc_persistence/database/daos/agent_message_dao.dart';
import 'package:cc_persistence/database/daos/agent_run_log_dao.dart';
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
import 'package:cc_persistence/database/daos/pipeline_dao.dart';
import 'package:cc_persistence/database/daos/pipeline_run_dao.dart';
import 'package:cc_persistence/database/daos/pipeline_trigger_dao.dart';
import 'package:cc_persistence/database/daos/plan_document_dao.dart';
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
import 'package:cc_persistence/database/daos/space_memory_dao.dart';
import 'package:cc_persistence/database/daos/space_repo_dao.dart';
import 'package:cc_persistence/database/daos/space_stack_dao.dart';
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
import 'package:cc_persistence/database/tables/agent_messages_table.dart';
import 'package:cc_persistence/database/tables/agent_run_logs.dart';
import 'package:cc_persistence/database/tables/agent_run_payloads_table.dart';
import 'package:cc_persistence/database/tables/agent_working_memory.dart';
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
import 'package:cc_persistence/database/tables/pipeline_run_snapshots_table.dart';
import 'package:cc_persistence/database/tables/pipeline_runs_table.dart';
import 'package:cc_persistence/database/tables/pipeline_step_runs_table.dart';
import 'package:cc_persistence/database/tables/pipeline_triggers_table.dart';
import 'package:cc_persistence/database/tables/pipelines_table.dart';
import 'package:cc_persistence/database/tables/plan_documents_table.dart';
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
import 'package:cc_persistence/database/tables/space_memory_tables.dart';
import 'package:cc_persistence/database/tables/space_notes_table.dart';
import 'package:cc_persistence/database/tables/space_repos.dart';
import 'package:cc_persistence/database/tables/space_stack_entries.dart';
import 'package:cc_persistence/database/tables/space_state_tables.dart';
import 'package:cc_persistence/database/tables/spaces.dart';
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
import 'package:cc_persistence/database/utils/durable_files.dart';
import 'package:cc_persistence/database/utils/storage_errors.dart';
import 'package:cc_persistence/database/workspace/agent_prompt_to_convert.dart';
import 'package:cc_persistence/src/vector_extension.dart';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';

part 'workspace_database.g.dart';
part 'workspace_canvas_format.dart';
part 'workspace_models_upgrade.dart';
part 'workspace_pipeline_rename.dart';
part 'workspace_rebac_upgrade.dart';
part 'workspace_sub_agents_upgrade.dart';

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
    PlanDocumentsTable,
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
    McpServersTable,
    CodeExecutionsTable,
    CodeExecutionPayloadsTable,
    CodeExecutionCallsTable,
    CodeModeStoreTable,
    AgentWakesTable,
    WakeRulesTable,
    AgentMessagesTable,
    ImprovementProposalsTable,
    DocumentsTable,
    DocumentRevisionsTable,
    DocumentUserPrefsTable,
    RebacTuplesTable,
    PrRemindersTable,
    SpaceMemoriesTable,
    SpaceMemoryAttachmentsTable,
  ],
  daos: [
    WorkspaceSettingDao,
    RepoDao,
    SpaceRepoDao,
    AgentRunLogDao,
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
    IsolatedRepoDao,
    SpaceStackDao,
    MeetingDao,
    CalendarDao,
    VoiceProfileDao,
    PlanDocumentDao,
    ReviewStudioDao,
    SpaceExtrasDao,
    ProviderPolicyDao,
    GoalDao,
    BudgetDao,
    ApprovalDao,
    ApprovalRoutingPolicyDao,
    WorkProductDao,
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
    AgentMessageDao,
    ImprovementProposalDao,
    DocumentDao,
    RebacDao,
    PrReminderDao,
    SpaceMemoryDao,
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
  static const int currentSchemaVersion = 62;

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

  /// Settles the goal rows the declared schema has no place for, before the
  /// converger drops `kind` and builds the one-active-goal-per-conversation
  /// index.
  ///
  /// First, while the `kind` column still exists, every active or paused
  /// `/loop` row is cancelled with [loopEndedByUpgradeSummary]: a loop is
  /// rebuilt as a wake rule, and once the column is gone the row would read
  /// as an ordinary goal. Then every active goal but each conversation's
  /// newest (by `created_at`, then `id`) is cancelled: the converger keeps
  /// one row per duplicate key by deleting the others, which would throw a
  /// goal away; cancelling keeps every row and the index builds over one
  /// active goal per conversation. A file with neither is left untouched.
  ///
  /// The permissions move to tuples before the agent records go, because the
  /// move from agents reads which agents sat in a space from the tuples. The
  /// pipeline tables get their schema 55 names before that move too: a file
  /// from before 55 (an install that skips a release) has its agents moved
  /// into `pipelines` as one from 55 or 56 does.
  @override
  Future<void> prepareForConverge() async {
    await _settleGoalRunsForConverge();
    await _migratePermissionsToRebac();
    await _renamePipelineTemplatesToPipelines();
    await _replaceAgentsWithRunSettings();
    await _giveReviewDraftsTheirOwner();
    await _removeBoardsOfTheFormerFormat();
    await _makeSubAgentsConversations();
  }

  /// What [readAgentPromptsToConvert] returns for a database without an
  /// [upgradeSnapshotDirectory] (in memory, tests).
  AgentPromptsToConvert? _agentPromptsInMemory;

  /// The `workspace_settings` key under which a database stores the token of
  /// the prompts file that belongs to it.
  static const agentPromptsTokenKey = 'agent_prompts.token';

  static const AgentPromptsToConvert _noAgentPrompts = (
    token: '',
    prompts: <AgentPromptToConvert>[],
  );

  /// A new token for [writeAgentPromptsFile] (128 random bits, hex).
  static String newAgentPromptsToken() {
    final random = Random.secure();
    return [
      for (var i = 0; i < 16; i++)
        random.nextInt(256).toRadixString(16).padLeft(2, '0'),
    ].join();
  }

  File? get _agentPromptsFile {
    final directory = upgradeSnapshotDirectory;
    return directory == null
        ? null
        : File(
            '$directory${Platform.pathSeparator}'
            '${_ModelsUpgrade.agentPromptsFileName}',
          );
  }

  /// The token of the prompts file this database owns, null when it owns
  /// none.
  Future<String?> storedAgentPromptsToken() async {
    final rows = await customSelect(
      'SELECT value FROM workspace_settings WHERE workspace_id = ? AND key = ?',
      variables: [
        Variable.withString(workspaceId),
        Variable.withString(agentPromptsTokenKey),
      ],
    ).get();
    return rows.isEmpty ? null : rows.first.read<String>('value');
  }

  /// Records [token] as the token of the prompts file this database owns.
  Future<void> storeAgentPromptsToken(String token) => customStatement(
    'INSERT INTO workspace_settings (workspace_id, key, value) '
    'VALUES (?, ?, ?) ON CONFLICT (key, workspace_id) '
    'DO UPDATE SET value = excluded.value',
    [workspaceId, agentPromptsTokenKey, token],
  );

  /// The prompts of the agent records the upgrade to schema 57 removed,
  /// for the server to turn into workspace skills once, at boot after the
  /// upgrade; empty when there are none (or they were already converted).
  ///
  /// Kept in [upgradeSnapshotDirectory] beside the pre-upgrade copies (in
  /// memory when there is none) until [discardAgentPromptsToConvert]. The
  /// file counts only when it carries the token this database stores
  /// ([storedAgentPromptsToken]): a file without one, or with another (a
  /// restore that wrote its prompts and then failed to swap its file in),
  /// is stray, and is deleted. An entry that cannot be read is skipped.
  /// Reading changes nothing else, so a second read returns the same.
  Future<AgentPromptsToConvert> readAgentPromptsToConvert() async {
    final live = await storedAgentPromptsToken();
    final file = _agentPromptsFile;
    if (file == null) {
      final kept = _agentPromptsInMemory;
      if (kept == null) {
        return _noAgentPrompts;
      }
      if (kept.token != live) {
        _agentPromptsInMemory = null;
        return _noAgentPrompts;
      }
      return kept;
    }
    // A restore that never swapped (a crash between its write and the swap)
    // left this database's own file aside: it is the live one again. One
    // whose database was swapped out belongs to the replaced file.
    final aside = File('${file.path}$agentPromptsAsideSuffix');
    if (aside.existsSync()) {
      final asideToken = (await _readPromptsFile(aside))?['token'];
      if (asideToken is String && asideToken.isNotEmpty && asideToken == live) {
        await aside.rename(file.path);
      } else {
        await _deleteIfPresent(aside);
      }
    }
    if (!file.existsSync()) {
      return _noAgentPrompts;
    }
    final decoded = await _readPromptsFile(file);
    final token = decoded?['token'];
    final agents = decoded?['agents'];
    if (token is! String || token.isEmpty || token != live) {
      onWarn?.call(
        'SchemaConverge',
        '$databaseLabel: dropped an agent prompts file that belongs to '
            'another database file',
      );
      await _deleteIfPresent(file);
      return _noAgentPrompts;
    }
    return (
      token: token,
      prompts: [
        if (agents is List)
          for (final entry in agents) ?AgentPromptToConvert.tryFromJson(entry),
      ],
    );
  }

  static Future<Map<String, Object?>?> _readPromptsFile(File file) async {
    try {
      final decoded = jsonDecode(await file.readAsString());
      return decoded is Map<String, Object?> ? decoded : null;
    } on FormatException {
      return null;
    } on FileSystemException {
      return null;
    }
  }

  static Future<void> _deleteIfPresent(File file) async {
    try {
      await file.delete();
    } on PathNotFoundException {
      // Already gone.
    }
  }

  /// Keeps [prompts] for [readAgentPromptsToConvert], bound to [token], as
  /// the upgrade does: for a restored file the upgrade converged on another
  /// connection. Stores [token] in this database too.
  Future<void> keepAgentPromptsToConvert(
    List<AgentPromptToConvert> prompts, {
    required String token,
  }) async {
    await storeAgentPromptsToken(token);
    await _writeAgentPrompts(prompts, token);
  }

  /// The suffix of the name a live prompts file is kept under while a
  /// restore swaps another database in ([setAgentPromptsAside]).
  static const agentPromptsAsideSuffix = '.before-restore';

  /// Keeps the prompts file in [directory] aside before a restore writes its
  /// own: [putAgentPromptsBack] returns it when the swap fails, and
  /// [readAgentPromptsToConvert] does when the server stopped before the
  /// swap. A no-op when there is none.
  static void setAgentPromptsAside(String directory) {
    final file = File(
      '$directory${Platform.pathSeparator}'
      '${_ModelsUpgrade.agentPromptsFileName}',
    );
    if (file.existsSync()) {
      file.renameSync('${file.path}$agentPromptsAsideSuffix');
    }
  }

  /// After a restore's swap: [swapped] drops the file kept aside (it
  /// belonged to the replaced database); otherwise it goes back over the
  /// restore's, or the restore's is removed when nothing was kept.
  static void putAgentPromptsBack(String directory, {required bool swapped}) {
    final file = File(
      '$directory${Platform.pathSeparator}'
      '${_ModelsUpgrade.agentPromptsFileName}',
    );
    final aside = File('${file.path}$agentPromptsAsideSuffix');
    if (swapped) {
      if (aside.existsSync()) {
        aside.deleteSync();
      }
    } else if (aside.existsSync()) {
      aside.renameSync(file.path);
    } else if (file.existsSync()) {
      file.deleteSync();
    }
    syncDirectory(directory);
  }

  /// Writes [prompts] to the prompts file in [directory] (a workspace's
  /// [upgradeSnapshotDirectory]) with [token], replacing any there, so the
  /// file a reader finds is the old one or the new one, never a part: the
  /// text goes to a temporary file first, flushed, and is renamed over the
  /// old one, and the directory is synced so the rename outlasts a power
  /// loss.
  ///
  /// The file counts only beside the database that stores [token]. A
  /// restore writes it before it swaps the converged file (which stores the
  /// token) in, so a crash between the swap and the reopen cannot lose them;
  /// it keeps the live file aside first ([setAgentPromptsAside]), so a
  /// failed swap gives the live database its own back.
  static Future<void> writeAgentPromptsFile(
    String directory,
    List<AgentPromptToConvert> prompts, {
    required String token,
  }) async {
    if (token.isEmpty) {
      throw ArgumentError.value(token, 'token', 'must not be empty');
    }
    final dir = Directory(directory)..createSync(recursive: true);
    final path =
        '${dir.path}${Platform.pathSeparator}'
        '${_ModelsUpgrade.agentPromptsFileName}';
    final temporary = File('$path.tmp');
    await temporary.writeAsString(
      jsonEncode({
        'version': 1,
        'token': token,
        'agents': [for (final prompt in prompts) prompt.toJson()],
      }),
      flush: true,
    );
    await temporary.rename(path);
    syncDirectory(dir.path);
  }

  /// Forgets the prompts [readAgentPromptsToConvert] returned with [token],
  /// once the server has converted them: deletes the file only while it
  /// still carries [token] (a newer one is left alone) and clears the
  /// database's token when it is [token]. A no-op when there are none.
  Future<void> discardAgentPromptsToConvert({required String token}) async {
    if (_agentPromptsInMemory?.token == token) {
      _agentPromptsInMemory = null;
    }
    final file = _agentPromptsFile;
    if (file != null && file.existsSync()) {
      final decoded = await _readPromptsFile(file);
      if (decoded?['token'] == token) {
        await _deleteIfPresent(file);
      }
    }
    await customStatement(
      'DELETE FROM workspace_settings '
      'WHERE workspace_id = ? AND key = ? AND value = ?',
      [workspaceId, agentPromptsTokenKey, token],
    );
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
      'WHERE newer.conversation_id = agent_goal_runs.conversation_id '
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
            "their conversation's newest (one active goal per conversation)",
      );
    }
  }

  Future<bool> _hasColumn(String table, String column) async =>
      (await customSelect(
        'SELECT 1 FROM pragma_table_info(?) WHERE name = ?',
        variables: [Variable.withString(table), Variable.withString(column)],
      ).get()).isNotEmpty;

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
