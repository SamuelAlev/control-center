import 'package:cc_domain/core/domain/authz/rebac_engine.dart';
import 'package:cc_domain/core/domain/ports/agent_question_port.dart';
import 'package:cc_domain/core/domain/ports/embedding_port.dart';
import 'package:cc_domain/core/domain/ports/media_render_port.dart';
import 'package:cc_domain/core/domain/ports/schema_validator_port.dart';
import 'package:cc_domain/core/domain/repositories/agent_run_log_repository.dart';
import 'package:cc_domain/core/domain/repositories/agent_run_output_port.dart';
import 'package:cc_domain/core/domain/repositories/repo_repository.dart';
import 'package:cc_domain/features/code_graph/domain/ports/code_graph_repo_gate.dart';
import 'package:cc_domain/features/code_graph/domain/ports/code_graph_tree_port.dart';
import 'package:cc_domain/features/code_graph/domain/repositories/code_graph_repository.dart';
import 'package:cc_domain/features/documents/domain/services/document_service.dart';
import 'package:cc_domain/features/governance/domain/services/agent_presence_service.dart';
import 'package:cc_domain/features/governance/domain/services/approval_workflow_service.dart';
import 'package:cc_domain/features/governance/domain/services/goal_progress_service.dart';
import 'package:cc_domain/features/governance/domain/services/heartbeat_monitor_service.dart';
import 'package:cc_domain/features/governance/domain/services/org_chart_service.dart';
import 'package:cc_domain/features/governance/domain/services/work_product_service.dart';
import 'package:cc_domain/features/mcp/domain/services/mcp_tool_registry.dart';
import 'package:cc_domain/features/mcp/domain/services/mode_tool_guard.dart';
import 'package:cc_domain/features/memory/domain/repositories/agent_working_memory_repository.dart';
import 'package:cc_domain/features/memory/domain/repositories/memory_access_grant_repository.dart';
import 'package:cc_domain/features/memory/domain/repositories/memory_conflict_repository.dart';
import 'package:cc_domain/features/memory/domain/repositories/memory_domain_repository.dart';
import 'package:cc_domain/features/memory/domain/repositories/memory_fact_repository.dart';
import 'package:cc_domain/features/memory/domain/repositories/memory_policy_repository.dart';
import 'package:cc_domain/features/memory/domain/repositories/working_memory_item_repository.dart';
import 'package:cc_domain/features/memory/domain/services/memory_consolidation_service.dart';
import 'package:cc_domain/features/memory/domain/services/memory_repo_scope_resolver.dart';
import 'package:cc_domain/features/memory/domain/usecases/extract_memory_use_case.dart';
import 'package:cc_domain/features/memory/domain/usecases/harmonize_memory_use_case.dart';
import 'package:cc_domain/features/memory/domain/usecases/promote_facts_to_policy_use_case.dart';
import 'package:cc_domain/features/memory/domain/usecases/record_memory_fact_use_case.dart';
import 'package:cc_domain/features/memory/domain/usecases/resolve_or_create_domain_use_case.dart';
import 'package:cc_domain/features/memory/domain/usecases/supersede_fact_use_case.dart';
import 'package:cc_domain/features/memory/domain/usecases/supersede_policy_use_case.dart';
import 'package:cc_domain/features/messaging/domain/ports/space_notes_port.dart';
import 'package:cc_domain/features/messaging/domain/repositories/messaging_repository.dart';
import 'package:cc_domain/features/newsfeed/domain/repositories/newsfeed_repository.dart';
import 'package:cc_domain/features/pipelines/domain/repositories/pipeline_trigger_repository.dart';
import 'package:cc_domain/features/pipelines/domain/services/pipeline_validator.dart';
import 'package:cc_domain/features/ticketing/domain/repositories/ticket_repository.dart';
import 'package:cc_domain/features/todos/domain/repositories/todo_repository.dart';
import 'package:cc_mcp/cc_mcp.dart';
import 'package:cc_mcp_client/cc_mcp_client.dart';
import 'package:cc_persistence/cc_persistence.dart';
import 'package:cc_persistence/database/daos/space_extras_dao.dart';
import 'package:cc_persistence/repositories/team_activity_repository_impl.dart';
import 'package:cc_server_core/src/authz/server_rebac_membership.dart';
import 'package:uuid/uuid.dart';

/// Builds the MCP tool registry for headless `cc_server` (same tools as in-process dispatch).
///
/// Wiring is explicit; the ratchet test fails on unwired `McpTool` classes.
McpToolRegistry buildServerMcpRegistry({
  // The two halves of the schema: `globalDb` for the workspace registry and the
  // pre-auth route index, `workspaceDbs` for everything workspace-scoped (each
  // repository resolves `of(workspaceId)` per call).
  required GlobalDatabase globalDb,
  required WorkspaceDatabaseManager workspaceDbs,
  // The runtime's one trigger repository: it resolves webhook tokens through
  // the server's secrets store, which a second instance must not duplicate.
  required PipelineTriggerRepository pipelineTriggerRepository,
  // The repositories whose checkouts the server serves (`GuardedRepoRepository`):
  // `list_repos` hands agents a `local_path`, so a repository whose stored path
  // is refused is never listed.
  required RepoRepository servedRepos,
  required NewsfeedRepository newsfeedRepository,
  // The newsfeed is per-user; MCP tools have no session user, so agents
  // ride the SERVER OWNER's feed list.
  required String newsfeedOwnerUserId,
  required TicketRepository ticketRepository,
  required MessagingRepository messagingRepository,
  // Which review spaces an agent run may not read (its requester's PR
  // visibility); `list_spaces` and `get_messages` withhold them.
  required HiddenSpacesForCaller hiddenSpacesForCaller,
  // The in-process waiter behind `ask_user`. Claude and Pi only see MCP
  // tools, so without this registration a prompt that says "call ask_user"
  // is a tool the catalogue does not contain — the run says so and guesses.
  // Same instance the harness tool and `messaging.updateMessage` share.
  required AgentQuestionPort agentQuestions,
  required MediaRenderPort mediaRenderer,
  // Per-conversation todo lists — the [TodoWriteTool]'s persistence backend.
  required TodoRepository todoRepository,
  // Pipeline structured-output contract: [SubmitOutputTool] resolves the
  // calling agent's active run and writes its `outputJson` through
  // [agentRunOutputs].
  required AgentRunLogRepository agentRunLogRepository,
  required AgentRunOutputPort agentRunOutputs,
  // Memory cluster (read + write). These repos + use cases must be
  // constructed in [runCcServer] and passed here — the DAOs alone aren't
  // enough (the use cases enforce access grants + deduplication logic).
  required MemoryFactRepository memoryFactRepository,
  required MemoryPolicyRepository memoryPolicyRepository,
  required MemoryDomainRepository memoryDomainRepository,
  required MemoryAccessGrantRepository memoryAccessGrantRepository,
  required AgentWorkingMemoryRepository agentWorkingMemoryRepository,
  required ResolveOrCreateDomainUseCase resolveDomainUseCase,
  required PromoteFactsToPolicyUseCase promoteFactsUseCase,
  required SupersedeFactUseCase supersedeFactUseCase,
  required SupersedePolicyUseCase supersedePolicyUseCase,
  // PRD 04 memory intelligence: shared writer (conflict-aware) + the hot tier /
  // consolidation / harmonization / conflict surfaces.
  required RecordMemoryFactUseCase recordFactUseCase,
  required MemoryConflictRepository memoryConflictRepository,
  required WorkingMemoryItemRepository workingMemoryItemRepository,
  required ExtractMemoryUseCase extractMemoryUseCase,
  required MemoryConsolidationService consolidationService,
  required HarmonizeMemoryUseCase harmonizeMemoryUseCase,
  // Code graph (semantic search over indexed repo symbols).
  CodeGraphRepository? codeGraphRepository,
  // Verifies indexed paths against the caller's working copy (degradable — the
  // code-graph tools serve unverified results when absent, exactly as before).
  CodeGraphTreePort? codeGraphTree,
  // Which repositories' code graphs may be read: linked and served
  // (`servedCodeGraphRepos`). A refused repository's index is kept but
  // neither searched nor listed.
  required CodeGraphRepoGate codeGraphRepos,
  // Embedding service (degradable — keyword-only search when absent).
  EmbeddingPort? embeddingService,
  // Schema validator for the pipeline output contract (degradable — when null
  // a schema-bearing payload is accepted unvalidated rather than enforced).
  SchemaValidatorPort? schemaValidator,
  // Per-conversation mode guard. Passed so the discovery tools
  // (`search_tool_bm25`, `list_my_tools`) can report which tools are callable
  // in the caller's conversation mode. Null → the tools report everything as
  // callable. The dispatcher enforces the same guard independently.
  ModeToolGuard? modeGuard,
  DocumentService? documentService,
  DocumentPreviewImageLoader? loadDocumentPreviewImage,
  // Code mode's `repl`, built by the runtime because it is bound to the
  // dispatcher this registry is handed to. Null on a public demo, and on a
  // server that cannot reach this point with a runner (the boot preflight
  // refuses to start without one); the dispatcher lists and admits it only
  // for an attested run, while the runner passes its self-test.
  required ReplMcpTool? replTool,
}) {
  final workspaceRepository = DaoWorkspaceRepository(
    globalDb.workspaceRegistryDao,
    workspaceDbs,
  );
  final agentRepository = DaoAgentRepository(workspaceDbs);
  final repoRepository = DaoRepoRepository(workspaceDbs);
  // Resolves the memory tools' optional `repo` argument (an id, an
  // `owner/name`, or a scope slug) to one canonical repo slug. Reads through
  // the same workspace-scoped repo repository, so naming a repo the workspace
  // does not have is an error rather than a silent workspace-wide write.
  final memoryRepoScope = MemoryRepoScopeResolver(repoRepository);

  // ── Governance (PRD 09) ── repositories + services over the per-workspace
  // databases.
  final goalRepository = DaoGoalRepository(workspaceDbs);
  final approvalRepository = DaoApprovalRepository(workspaceDbs);
  final workProductRepository = DaoWorkProductRepository(workspaceDbs);
  final runtimeStateRepository = DaoAgentRuntimeStateRepository(workspaceDbs);
  final runtimeProfileRepository = DaoRuntimeProfileRepository(workspaceDbs);
  final goalProgressService = GoalProgressService(repository: goalRepository);
  final approvalWorkflowService = ApprovalWorkflowService(
    repository: approvalRepository,
  );
  final workProductService = WorkProductService(
    repository: workProductRepository,
  );
  final resolvedDocumentService =
      documentService ??
      DocumentService(
        repository: DaoDocumentRepository(workspaceDbs),
        rebacRepository: DaoRebacRepository(workspaceDbs),
        rebac: RebacEngine(
          repository: DaoRebacRepository(workspaceDbs),
          membership: ServerRebacMembershipLookup(
            members: DaoWorkspaceMembershipRepository(workspaceDbs),
            agents: agentRepository,
            teams: TeamRepositoryImpl(workspaceDbs),
          ),
        ),
      );
  final heartbeatMonitorService = HeartbeatMonitorService(
    repository: runtimeStateRepository,
  );
  final orgChartService = OrgChartService(agentRepository: agentRepository);
  final agentPresenceService = AgentPresenceService(
    agentRepository: agentRepository,
    runtimeStateRepository: runtimeStateRepository,
    runLogRepository: agentRunLogRepository,
    ticketRepository: ticketRepository,
  );

  // ── Teams + pipeline triggers (PRD 10) ──
  final teamActivityRepository = TeamActivityRepositoryImpl(workspaceDbs);
  final pipelineTemplateRepository = PipelineTemplateRepositoryImpl(
    workspaceDbs,
    validator: PipelineValidator(schemaValidator: schemaValidator),
  );

  final registry = McpToolRegistry([
    RenderMediaTool(renderer: mediaRenderer),
    // Newsfeed (per-user; RSS fetched + persisted server-side; agents ride
    // the server owner's feeds).
    ListFeedsTool(repository: newsfeedRepository, userId: newsfeedOwnerUserId),
    ListArticlesTool(
      repository: newsfeedRepository,
      userId: newsfeedOwnerUserId,
    ),
    GetArticleTool(repository: newsfeedRepository, userId: newsfeedOwnerUserId),
    SetArticleReadTool(
      repository: newsfeedRepository,
      userId: newsfeedOwnerUserId,
    ),
    SetArticleSavedTool(
      repository: newsfeedRepository,
      userId: newsfeedOwnerUserId,
    ),
    RefreshFeedsTool(
      repository: newsfeedRepository,
      userId: newsfeedOwnerUserId,
    ),
    // Tickets (read).
    GetTicketTool(repository: ticketRepository),
    ListTicketsTool(repository: ticketRepository),
    // ── Teams + pipeline triggers (PRD 10) ──
    RecordTeamActivityTool(
      ticketRepository: ticketRepository,
      activityRepository: teamActivityRepository,
    ),
    PreviewTriggerTool(
      triggerRepository: pipelineTriggerRepository,
      templateRepository: pipelineTemplateRepository,
    ),
    // Ticket WRITE tools (create/update/assign/comment/close/link/…) are typed
    // MCP tools registered post-construction in `cc_server_runtime` — they need
    // the workflow + link + messaging services, which are built after this
    // DB-only registry.
    // Messaging (read + write). The write tool registers as `send_message`.
    ListSpacesTool(
      repository: messagingRepository,
      hiddenSpaces: hiddenSpacesForCaller,
    ),
    GetSpaceMessagesTool(
      repository: messagingRepository,
      hiddenSpaces: hiddenSpacesForCaller,
    ),
    SendSpaceMessageTool(repository: messagingRepository),
    // Same name as the harness built-in. External clients address it as
    // `mcp__control-center__ask_user`; the harness registry registers its own
    // copy first, so this one does not double up on that surface.
    AskUserTool(port: agentQuestions),
    // Space notes (PRD 16 §11): the shared handoff doc agents read/write.
    GetSpaceNotesTool(
      notesPort: _DaoSpaceNotesPort(workspaceDbs),
      messagingRepository: messagingRepository,
      hiddenSpaces: hiddenSpacesForCaller,
    ),
    UpdateSpaceNotesTool(
      notesPort: _DaoSpaceNotesPort(workspaceDbs),
      messagingRepository: messagingRepository,
      hiddenSpaces: hiddenSpacesForCaller,
    ),
    TodoWriteTool(
      todoRepository: todoRepository,
      conversationRepository: DaoConversationRepository(workspaceDbs),
    ),
    // Workspaces / agents / repos.
    ListWorkspacesTool(repository: workspaceRepository),
    ListAgentsTool(repository: agentRepository),
    // Conversation-aware: agent callers get their conversation's isolated
    // CoW worktree paths, never the original checkouts.
    ListReposTool(
      repoRepository: servedRepos,
      isolatedRepoRepository: DaoIsolatedRepoRepository(workspaceDbs),
    ),
    // ── Memory (read + write) ──
    ListMemoryDomainsTool(
      domainRepository: memoryDomainRepository,
      factRepository: memoryFactRepository,
      policyRepository: memoryPolicyRepository,
      repoScope: memoryRepoScope,
    ),
    SearchMemoryTool(
      factRepository: memoryFactRepository,
      policyRepository: memoryPolicyRepository,
      repoScope: memoryRepoScope,
      embeddingService: embeddingService,
    ),
    ProposeFactTool(recordFact: recordFactUseCase, repoScope: memoryRepoScope),
    ProposePolicyTool(
      useCase: promoteFactsUseCase,
      resolveDomainUseCase: resolveDomainUseCase,
      repoScope: memoryRepoScope,
    ),
    ListPoliciesTool(
      repository: memoryPolicyRepository,
      repoScope: memoryRepoScope,
    ),
    SupersedeFactTool(useCase: supersedeFactUseCase),
    SupersedePolicyTool(useCase: supersedePolicyUseCase),
    RecordObservationTool(repository: agentWorkingMemoryRepository),
    GetMyNotesTool(repository: agentWorkingMemoryRepository),
    UpdateMyNotesTool(repository: agentWorkingMemoryRepository),
    // ── Memory intelligence (PRD 04) ──
    RememberTool(
      workingMemory: workingMemoryItemRepository,
      extractMemory: extractMemoryUseCase,
    ),
    ConsolidateMemoryTool(service: consolidationService),
    HarmonizeMemoryTool(useCase: harmonizeMemoryUseCase),
    ListMemoryConflictsTool(repository: memoryConflictRepository),
    // ── Pipeline structured output ──
    // submit_output writes the run's `outputJson`, which the pipeline step
    // resume listener harvests to advance an agent-dispatching step. Without
    // it, a schema-bearing step fails harvest ('no structured output payload')
    // and a schemaless one falls back to the agent's last chat message.
    SubmitOutputTool(
      runLogRepository: agentRunLogRepository,
      runOutputs: agentRunOutputs,
      schemaValidator: schemaValidator,
    ),
    // ── Governance (PRD 09) ──
    CreateGoalTool(service: goalProgressService),
    ListGoalsTool(repository: goalRepository),
    UpdateGoalProgressTool(service: goalProgressService),
    CreateApprovalTool(service: approvalWorkflowService),
    ListApprovalsTool(repository: approvalRepository),
    DecideApprovalTool(service: approvalWorkflowService),
    CommentApprovalTool(service: approvalWorkflowService),
    // The hard plan-exit gate: opens (and, once approved, consumes) a
    // `plan_exit` approval, flipping the conversation out of plan mode.
    ExitPlanModeTool(
      runLogRepository: agentRunLogRepository,
      approvalWorkflow: approvalWorkflowService,
      approvalRepository: approvalRepository,
      conversationRepository: DaoConversationRepository(workspaceDbs),
    ),
    AgentHeartbeatTool(service: heartbeatMonitorService),
    ListRuntimeHealthTool(repository: runtimeStateRepository),
    ListAgentPresenceTool(service: agentPresenceService),
    GetOrgChartTool(service: orgChartService),
    CreateWorkProductTool(service: workProductService),
    SaveWorkProductRevisionTool(service: workProductService),
    ListWorkProductsTool(repository: workProductRepository),
    GetWorkProductTool(repository: workProductRepository),
    // ── Artifacts: typed block documents, publishable in EVERY mode ──
    // Same storage as the work products above (`content` holds the
    // `blocks@1` JSON envelope, so revision history + restore come free), plus
    // the two things a work product lacked: a typed `artifact` space message
    // so the document is visible from the room it was authored in and a
    // block schema the client renders natively instead of as prose.
    PublishArtifactTool(
      runLogRepository: agentRunLogRepository,
      workProducts: workProductService,
      messaging: messagingRepository,
    ),
    ReviseArtifactTool(
      runLogRepository: agentRunLogRepository,
      workProducts: workProductService,
      repository: workProductRepository,
    ),
    ListArtifactsTool(repository: workProductRepository),
    GetArtifactTool(repository: workProductRepository),
    ListDocumentsTool(service: resolvedDocumentService),
    ReadDocumentTool(
      service: resolvedDocumentService,
      loadPreviewImage: loadDocumentPreviewImage,
    ),
    CreateDocumentTool(
      service: resolvedDocumentService,
      runLogRepository: agentRunLogRepository,
    ),
    EditDocumentTool(service: resolvedDocumentService),
    DeleteDocumentTool(service: resolvedDocumentService),
    CreateRuntimeProfileTool(repository: runtimeProfileRepository),
    ListRuntimeProfilesTool(repository: runtimeProfileRepository),
    // ── Code mode ──
    ?replTool,
    // ── Code graph (semantic code search) ──
    if (codeGraphRepository != null) ...[
      SearchCodeTool(
        repository: codeGraphRepository,
        repoGate: codeGraphRepos,
        embeddingService: embeddingService,
        tree: codeGraphTree,
      ),
      CodeSymbolTool(
        repository: codeGraphRepository,
        repoGate: codeGraphRepos,
        tree: codeGraphTree,
      ),
      CodeCallersTool(
        repository: codeGraphRepository,
        repoGate: codeGraphRepos,
        tree: codeGraphTree,
      ),
      CodeCalleesTool(
        repository: codeGraphRepository,
        repoGate: codeGraphRepos,
        tree: codeGraphTree,
      ),
      CodeImpactTool(
        repository: codeGraphRepository,
        repoGate: codeGraphRepos,
        tree: codeGraphTree,
      ),
    ],
  ]);

  // The discovery tools list `repl` only while this server runs scripts.
  final ReplAvailableFn? replAvailable = replTool == null
      ? null
      : () => replTool.executions.availability.isAvailable;
  // Discovery aids over the (large, fully listed) catalogue. Both take the
  // mode guard so they can tell the agent which tools are callable *right now*
  // in its conversation mode — the fix for "search says it exists, the call
  // then fails". `search_tool_bm25` finds by intent; `list_my_tools` is the
  // authoritative "what can I call" view.
  registry
    ..register(
      SearchToolBm25(
        catalog: registry,
        modeGuard: modeGuard,
        replAvailable: replAvailable,
      ),
    )
    ..register(
      ListMyToolsTool(
        catalog: registry,
        modeGuard: modeGuard,
        replAvailable: replAvailable,
      ),
    );
  return registry;
}

/// DAO-backed [SpaceNotesPort] — adapts [SpaceExtrasDao] to the domain
/// port so MCP tools can read/write the shared space notes doc without
/// reaching into cc_persistence.
class _DaoSpaceNotesPort implements SpaceNotesPort {
  _DaoSpaceNotesPort(this._dbs);
  final WorkspaceDatabaseManager _dbs;

  SpaceExtrasDao _dao(String workspaceId) =>
      _dbs.of(workspaceId).spaceExtrasDao;

  @override
  Future<({String contentMarkdown, String updatedBy, DateTime updatedAt})?>
  getNote(String workspaceId, String spaceId) async {
    final row = await _dao(workspaceId).noteForSpace(workspaceId, spaceId);
    if (row == null) {
      return null;
    }
    return (
      contentMarkdown: row.contentMarkdown,
      updatedBy: row.updatedByPrincipal,
      updatedAt: row.updatedAt,
    );
  }

  @override
  Future<({String contentMarkdown, String updatedBy, DateTime updatedAt})>
  upsertNote({
    required String workspaceId,
    required String spaceId,
    required String contentMarkdown,
    required String updatedBy,
  }) async {
    final row = await _dao(workspaceId).upsertNote(
      id: _uuid.v4(),
      workspaceId: workspaceId,
      spaceId: spaceId,
      contentMarkdown: contentMarkdown,
      updatedByPrincipal: updatedBy,
    );
    return (
      contentMarkdown: row.contentMarkdown,
      updatedBy: row.updatedByPrincipal,
      updatedAt: row.updatedAt,
    );
  }

  static const _uuid = Uuid();
}
