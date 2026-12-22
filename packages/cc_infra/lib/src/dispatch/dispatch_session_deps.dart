import 'package:cc_domain/core/domain/entities/git_repo_info.dart'
    show ForgeRemote;
import 'package:cc_domain/core/domain/events/domain_event_bus.dart';
import 'package:cc_domain/core/domain/ports/agent_question_port.dart';
import 'package:cc_domain/core/domain/ports/confirmation_port.dart';
import 'package:cc_domain/core/domain/ports/git_repo_inspector_port.dart';
import 'package:cc_domain/core/domain/ports/media_render_port.dart';
import 'package:cc_domain/core/domain/ports/process_control_port.dart';
import 'package:cc_domain/core/domain/ports/run_credential_gate_port.dart';
import 'package:cc_domain/core/domain/ports/sandbox_port.dart';
import 'package:cc_domain/core/domain/repositories/agent_run_log_repository.dart';
import 'package:cc_domain/core/domain/repositories/llm_call_record_repository.dart';
import 'package:cc_domain/core/domain/value_objects/forge_host.dart';
import 'package:cc_domain/core/domain/value_objects/run_role.dart';
import 'package:cc_domain/features/code_mode/domain/ports/code_execution_port.dart';
import 'package:cc_domain/features/code_mode/domain/value_objects/code_mode_limits.dart';
import 'package:cc_domain/features/dispatch/domain/ports/agent_backend.dart';
import 'package:cc_domain/features/dispatch/domain/value_objects/agent_commit_identity.dart';
import 'package:cc_domain/features/environments/domain/ports/environment_port.dart';
import 'package:cc_domain/features/guardrails/domain/services/action_guard_service.dart';
import 'package:cc_domain/features/mcp/domain/services/mcp_tool_registry.dart';
import 'package:cc_domain/features/model_routing/domain/entities/model_info.dart';
import 'package:cc_domain/features/sandboxing/domain/services/sandbox_exec_grant_service.dart';
import 'package:cc_domain/features/settings/domain/entities/claude_session_settings.dart';
import 'package:cc_domain/features/skills/domain/ports/skill_scan_port.dart';
import 'package:cc_domain/features/subscriptions/subscriptions.dart';
import 'package:cc_harness/context.dart' show TokenCalibration, ToolOutputStore;
import 'package:cc_harness/loop.dart';
import 'package:cc_harness/provider.dart';
import 'package:cc_harness/tools.dart' show FileSearchPort;
import 'package:cc_harness_runtime/cc_harness_runtime.dart';
import 'package:cc_infra/src/blobs/blob_store.dart';
import 'package:cc_infra/src/code_mode/run_script_past.dart';
import 'package:cc_infra/src/dap/debug_session.dart';
import 'package:cc_infra/src/dispatch/agent_run_gateway.dart';
import 'package:cc_infra/src/dispatch/claude_idle_compactor.dart';
import 'package:cc_infra/src/dispatch/host_execution_gate.dart';
import 'package:cc_infra/src/dispatch/server_turn_hooks.dart';
import 'package:cc_infra/src/dispatch/still_in_flight_hooks.dart';
import 'package:cc_infra/src/eval/eval_kernel.dart';
import 'package:cc_infra/src/harness/ast_parser_provider.dart';
import 'package:cc_infra/src/harness/cc_natives_file_search_port.dart';
import 'package:cc_infra/src/lsp/lsp_supervisor.dart';
import 'package:cc_infra/src/messaging/run_transcript_recorder.dart';
import 'package:cc_infra/src/sandboxing/claude_mcp_discovery_cache.dart';
import 'package:cc_infra/src/sandboxing/claude_native_session.dart';
import 'package:cc_infra/src/sandboxing/sandbox_manager.dart';
import 'package:cc_infra/src/sandboxing/tool_process_launcher.dart';

/// Holds the environment service until the runtime has built it: dispatch
/// exists long before terminals and rigs do.
class LateEnvironmentPort {
  /// The service, once it exists.
  EnvironmentPort? target;
}

/// Shared dependencies for a `DispatchSession`.
class SandboxDispatchDeps {
  /// Creates [SandboxDispatchDeps].
  SandboxDispatchDeps({
    required this.sandbox,
    required this.hostExecution,
    required this.runLogRepo,
    this.llmCallRecordRepo,
    required this.eventBus,
    required this.backendRegistry,
    this.runTranscriptRecorder,
    this.mcpConfigPathResolver,
    this.mcpServersResolver,
    this.protectedPathsResolver,
    this.writableWorktrees,
    this.spaceRepos,
    this.repoCheckoutOf,
    this.sandboxManager,
    this.confirmationPort,
    this.execGrantService,
    this.agentQuestionPort,
    this.blobStore,
    this.mediaRenderer,
    this.lspSupervisor,
    this.agentHooksRoot,
    this.astParsers,
    this.transcriptStore,
    this.toolOutputStore,
    this.scriptPast,
    this.claudeSessionStore,
    this.claudeMcpDiscoveryCache = ClaudeMcpDiscoveryCachePolicy.disabled,
    this.claudeContextWindowOf,
    this.onClaudeUsageWindows,
    this.claudeSessionSettings,
    this.claudeIdleCompactor,
    this.debugSupervisor,
    this.kernelLauncherFactory,
    this.actionGuard,
    this.agentRunGateway,
    this.environments,
    this.mcpRegistry,
    this.skillScanner,
    this.harnessCredentialStore,
    this.harnessCredentialRefresher,
    this.credentialGate,
    this.syncClaudeCredential,
    this.modelResolver,
    this.harnessProviderFactory = const HarnessProviderFactory(),
    this.agentLoop = const AgentLoopRunner(),
    this.resolveCommitIdentity,
    this.repoInspector,
    this.autonomyResolver,
    this.processControl,
    this.toolDeferralEnabled = true,
    this.codeExecutions,
    this.codeModeLimits,
    FileSearchPort? fileSearch,
    TokenCalibration? tokenCalibration,
  }) : tokenCalibration = tokenCalibration ?? TokenCalibration(),
       fileSearch = fileSearch ?? CcNativesFileSearchPort();

  /// Server code that may keep a main harness run from ending its turn,
  /// asked before the owner's `stop` hook ([ServerTurnHooks]). The server
  /// registers its handlers once at boot.
  final WouldStopHandlers wouldStopHandlers = WouldStopHandlers();

  /// The server's "Still in flight" state for a run's compactions. The
  /// server sets its hooks once at boot.
  final StillInFlightHooks stillInFlight = StillInFlightHooks();

  /// Whether a harness run withholds the schemas of tools it is unlikely to
  /// need until it asks for them (`--tool-deferral`, default on).
  ///
  /// The field kill switch. False makes every admitted tool resident, which is
  /// the pre-deferral behaviour byte for byte — so if a model ever handles the
  /// two-tier surface badly, the fix is a flag rather than a release.
  final bool toolDeferralEnabled;

  /// Runs a `repl` call's script: the server's one execution service.
  ///
  /// A run has `repl` exactly when this is set and its runner passed the
  /// boot self-test ([CodeExecutionPort.availability]). Null means this
  /// host runs no scripts (no runner, or a public demo): no run gets
  /// `repl`.
  final CodeExecutionPort? codeExecutions;

  /// The limits a workspace's scripts run under (its stored overrides over
  /// the built-in defaults, already clamped). Null means
  /// [CodeModeLimits.defaults].
  final Future<CodeModeLimits> Function(String workspaceId)? codeModeLimits;

  /// Empirical token-estimate buckets shared by this host's dispatches.
  final TokenCalibration tokenCalibration;

  /// Fuzzy file search shared by the harness `read` (did-you-mean recovery)
  /// and `file_search` tools. Defaults to the fff-backed adapter; the server
  /// injects its long-lived instance so scan caches are shared.
  final FileSearchPort fileSearch;

  /// OS-level sandbox used to run sandboxed CLI adapters (e.g. Pi).
  /// Resolves the space's autonomy dial (PRD 16 §12): `proposeOnly` |
  /// `actWithApproval` | `actFreely`, or null for the default (act with
  /// approval — the fail-closed gate).
  ///
  /// The workspace is part of the key because the space row lives in that
  /// workspace's database; a space id alone names nothing.
  final Future<String?> Function(String workspaceId, String spaceId)?
  autonomyResolver;

  /// The sandbox port isolating this dispatch session.
  final SandboxPort sandbox;

  /// Admits a run under the server's host execution posture, before anything
  /// of it starts.
  final HostExecutionGate hostExecution;

  /// Kills the agent's OS process on terminate / silence-watchdog expiry.
  ///
  /// Optional: a host that wires none still tears the SANDBOX down (which
  /// takes the child with it on the isolating backends), it just cannot stop a
  /// single pid inside a shared one.
  final ProcessControlPort? processControl;

  /// Optional run-log repository.
  final AgentRunLogRepository? runLogRepo;

  /// Durable physical-request records, including auxiliary and failed calls.
  final LlmCallRecordRepository? llmCallRecordRepo;

  /// Records the activity timeline of a Claude Code subagent (the CLI's own
  /// Task tool): folds its events into transcript segments, streams them live
  /// under its child run id, and throttle-flushes them for replay.
  ///
  /// Null on a host with no dispatch stack / no live registry: that activity
  /// then stays unrecorded and the subagent still runs.
  final RunTranscriptRecorder? runTranscriptRecorder;

  /// Optional domain event bus.
  final DomainEventBus? eventBus;

  /// Resolves the MCP config file path to point the spawned `claude`/Pi/ACP
  /// adapter at the Control Center MCP server (`--mcp-config`), or null when
  /// unavailable. Takes the per-session cwd plus the dispatch identity scope
  /// (workspace / conversation / run role); the derived client config is
  /// written as [agentMcpConfigFile] under the server's data directory, never
  /// in the cwd, and its directory is mounted into this run's sandbox alone.
  /// The MCP HTTP server derives the run's scope from its secret. Injected at the composition root
  /// because the writer is host-specific (cc_server's `ServerMcpControl`),
  /// keeping this package free of `package:control_center`. When null the
  /// adapter runs without `--mcp-config` (the agent sees no `mcp__*` tools).
  /// `runToken` is the run's gateway secret, which is what lets it use tools
  /// that reach the host.
  final Future<String?> Function(
    String cwd, {
    String? workspaceId,
    RunRole? runRole,
    String? conversationId,
    String? spaceId,
    String? runToken,
    String? runLogId,
  })?
  mcpConfigPathResolver;

  /// The same server as [mcpConfigPathResolver], as the `{name: config}` map
  /// `mcp_set_servers` takes, for a CLI that can receive it over stdin. Null
  /// falls back to [mcpConfigPathResolver].
  final Future<Map<String, Object?>?> Function({
    String? workspaceId,
    RunRole? runRole,
    String? conversationId,
    String? spaceId,
    String? runToken,
  })?
  mcpServersResolver;

  /// Resolves host paths that must never be writable inside any sandbox for a
  /// workspace — the ORIGINAL registered repo checkouts (`repos.path`). They
  /// become sandbox deny-write rules in every mode; agents only ever write in
  /// their per-conversation CoW worktrees. Null (or a failed lookup) degrades
  /// to no extra denies. Injected at the composition root (cc_server owns the
  /// repo registry).
  final Future<List<String>> Function(String workspaceId)?
  protectedPathsResolver;

  /// The worktrees of a space that a run acting for `actingUserId` (null: a
  /// run nobody asked for) may change, answered by the server from grants:
  /// those of the repositories its accountable person holds the write grant
  /// on. Every other worktree in the space's `repos/` is read-only for the
  /// run (`ReadOnlyWorktrees`), and a lookup that fails leaves them all
  /// read-only. Null: the host keeps no grants and every worktree is
  /// writable.
  final Future<List<String>> Function(
    String workspaceId,
    String spaceId,
    String? actingUserId,
  )?
  writableWorktrees;

  /// The forge repositories of a space's checkouts, answered by the server
  /// from its own record of them. They are what a run in the space works on:
  /// its commits are attributed for their forge, and on GitHub the agent run
  /// gateway hands the run a read token for them and no other. A checkout's
  /// `origin` is the agent's to rewrite and is never asked. Null: the host
  /// keeps no such record, and a run in a space works on none.
  final Future<List<ForgeRemote>> Function(String workspaceId, String spaceId)?
  spaceRepos;

  /// The checkout directory of the linked repository `repoId` in a space
  /// (under the space's `repos/`), or null when the space has none. A run's
  /// skill selection pins a `repo:<id>:<slug>` skill to that checkout. Null:
  /// a selection's repository skills are offered nowhere.
  final Future<String?> Function(
    String workspaceId,
    String spaceId,
    String repoId,
  )?
  repoCheckoutOf;

  /// Maps CLI names to their execution backend. The session resolves a backend
  /// per dispatch and switches on its transport (acp / claudeCli / harness).
  final BackendRegistry backendRegistry;

  /// The process-wide [SandboxManager] used to wrap the ACP transport through
  /// the OS sandbox. Null when the backend is `none` (opt-out / unsupported) —
  /// ACP then spawns bare but still gets env sanitization + universal command
  /// preflight. The claudeCli transport sandboxes through
  /// [SandboxDispatchDeps.sandbox] directly, not this manager.
  final SandboxManager? sandboxManager;

  /// Optional [ConfirmationPort] for synchronous UAC approval of prompt-tier
  /// commands. When null, prompt decisions proceed with a warning (Phase 3.5
  /// degrades gracefully when no approver is wired).
  final ConfirmationPort? confirmationPort;

  /// Turns the operator's answers into the sandbox's exec-grant roots, and
  /// grants the server's own disposable conversation worktrees without asking
  /// (see [SandboxExecGrantService.approvedRoots]).
  ///
  /// Null leaves the writable-dir exec block fully closed — the behaviour
  /// before grants existed. Apart from those server-created trees, a path is
  /// opened only by an explicit answer, so a host with no approver wired asks
  /// nothing and grants nothing outside them.
  final SandboxExecGrantService? execGrantService;

  /// The host's language-server pool, or null when the host runs without one.
  ///
  /// Shared across runs by design: a language server's cost is its indexing,
  /// so a per-run supervisor would re-index the project on every dispatch.
  final LspSupervisor? lspSupervisor;

  /// The server-owned folder agents' shell hooks are read from
  /// (`agentHooksRoot`), or null: no run gets shell hooks.
  final String? agentHooksRoot;

  /// Shared tree-sitter parser for the structural tools, or null when the
  /// grammars are not staged (the tools are then simply not registered).
  final AstParserProvider? astParsers;

  /// Debug adapters for the `debug` tool, or null when debugging is off.
  final DebugSessionSupervisor? debugSupervisor;

  /// Where an `eval` kernel runs for a conversation — the enclosure when it
  /// has one, the host otherwise. Null turns `eval` off entirely.
  ///
  /// A factory rather than a launcher because the decision is per
  /// conversation and is made when a cell is first run, not when the tool
  /// surface is assembled.
  ///
  /// `hostProcesses` is the run's launcher, for a kernel on the host.
  final Future<KernelLauncher> Function({
    required String workingDirectory,
    required ToolProcessLauncher hostProcesses,
    String? workspaceId,
    String? conversationId,
  })?
  kernelLauncherFactory;

  /// Where a conversation's harness history is persisted, so the next run
  /// continues it for real instead of re-reading a summary of it. Null keeps
  /// the historical behaviour: every run starts from an empty history.
  final HarnessTranscriptStore? transcriptStore;

  /// Authorized full observations referenced by persisted harness transcripts.
  final ToolOutputStore? toolOutputStore;

  /// What a run's scripts read of its past (`history`, `outputs`,
  /// `loadOutput`) and keep (`keep`): the session binds one port to each run.
  /// Null on a server without it: those calls then reject saying so.
  final ScriptPastSources? scriptPast;

  /// Where native Claude Code session ids (and their cumulative-accounting
  /// baselines) are persisted between dispatches.
  ///
  /// This is what lets an ordinary follow-up turn RESUME the same `claude -p`
  /// session — `--resume <id>` with only the new input — instead of spawning a
  /// fresh process and reconstructing continuity in the prompt. Records are
  /// scoped by workspace, conversation, agent, account, working directory and
  /// launch policy, so a resume can never cross any of them.
  ///
  /// Null (the default) keeps the pre-resume behaviour exactly: every run
  /// starts a fresh native session; nothing is read or written.
  final ClaudeNativeSessionStore? claudeSessionStore;

  /// Opt-in policy for Claude Code's own MCP discovery cache
  /// (`MCP_DISCOVERY_CACHE`). [ClaudeMcpDiscoveryCachePolicy.disabled] by
  /// default — the CLI's own behaviour, untouched.
  final ClaudeMcpDiscoveryCachePolicy claudeMcpDiscoveryCache;

  /// The window, in tokens, Claude Code runs a `--model` id with (null id:
  /// its default model), read from the installed CLI. What the context meter
  /// measures against when the agent sets no size of its own. Null (unwired)
  /// or a null answer leaves the window unreported.
  final Future<int?> Function(String? modelId)? claudeContextWindowOf;

  /// Receives the plan windows a running `claude` reports for the account in
  /// `configDir`, so usage stays current without another read.
  final void Function(String configDir, List<SubscriptionWindow> windows)?
  onClaudeUsageWindows;

  /// The server's Claude session settings. Null means the defaults.
  final ClaudeSessionSettings Function()? claudeSessionSettings;

  /// Told when Claude runs start and settle, so an idle session can be
  /// compacted before its prompt cache expires.
  final ClaudeIdleCompactor? claudeIdleCompactor;

  /// Content-addressed storage for images a tool returned (screenshots from
  /// `browser_use` / `computer_use` / `mobile_use` / `ios_use`, rendered output).
  ///
  /// Without it those images reach the MODEL — the harness and both providers
  /// already carry them — and are then dropped on the floor at the transcript
  /// boundary, so the human watching the run sees a tool call that says
  /// "screenshot taken" and no screenshot. Null keeps that old behaviour.
  final BlobStore? blobStore;

  /// Shared renderer for durable previews of images Read cannot display natively.
  final MediaRenderPort? mediaRenderer;

  /// Optional [AgentQuestionPort] backing the `ask_user` tool: the agent asks
  /// a structured question and blocks until a human answers it in the
  /// conversation. Distinct from [confirmationPort], which is a yes/no gate on
  /// an action the agent has already decided to take — this is for a decision
  /// the agent cannot make alone ("which of these three?").
  ///
  /// Null removes the tool from the surface entirely rather than offering one
  /// that can only fail: an agent that asks and is never answered burns its
  /// whole timeout on a question nobody saw.
  final AgentQuestionPort? agentQuestionPort;

  /// The shared PRD 24 action-guardrail service. When set, the built-in harness
  /// loop resolves each tool's declared `HarnessTool.actionClasses` against the
  /// workspace policy before dispatch — the effect net that finally covers the
  /// built-in agent loop (bridged MCP tools call `McpTool.call()` directly, so
  /// the MCP dispatcher's guard never sees them). Null skips the gate; the
  /// autonomy dial + fail-closed approval remain the residual net.
  final ActionGuardService? actionGuard;

  /// Serves GitHub push approvals and Claude's shell action-policy hook.
  /// Conventional push URLs route through it; shell preflight also gates
  /// explicit URLs. Without a reachable gateway, Claude's Bash hook blocks.
  final AgentRunGateway? agentRunGateway;

  /// Environment access for runs in a space that has a definition. A holder,
  /// because dispatch is built long before the environment service.
  final LateEnvironmentPort? environments;

  /// The MCP tool registry, exposing CC's orchestration tools to the built-in
  /// harness loop as first-class tools. Null disables MCP tools in the harness
  /// (only the built-in filesystem tools are available).
  final McpToolRegistry? mcpRegistry;

  /// The skills supply-chain scan gate. Required for a repo's own skills to be
  /// projected into the agent's overlay: those come from a cloned repository
  /// and their frontmatter is autoloaded into a prompt, so they pass the same
  /// verdict an installed skill does. Null disables repo-skill projection
  /// entirely rather than admitting ungated content.
  final SkillScanPort? skillScanner;

  /// Resolves LLM provider credentials for the harness. Null falls back to env
  /// vars / per-adapter env overrides only.
  final ProviderCredentialStore? harnessCredentialStore;

  /// Parks a harness run that has no credential for its provider until someone
  /// connects one, instead of ending the turn.
  ///
  /// Only the harness lane is gated here. The Claude Code lane is gated one
  /// layer up, in `AgentDispatchService`, because its account plan feeds the
  /// sandbox profile and has to be re-resolved before the profile is built.
  ///
  /// Null keeps the pre-gate behaviour: a missing credential fails the run
  /// immediately, with the same message.
  final RunCredentialGatePort? credentialGate;

  /// Re-mirrors a Claude Code account's keychain credential into its directory,
  /// reporting whether the directory ends up holding one.
  ///
  /// Wired only for the gate's sign-in probe, and it is what makes that probe
  /// work AT ALL on macOS: `claude auth login` writes to the Keychain, never to
  /// the account directory, so a run watching only the file would wait out its
  /// whole deadline beside a login that had already succeeded. The mirror is
  /// the bridge, and it is safe to re-run — it refuses to clobber a newer
  /// credential.
  ///
  /// Null (and every non-macOS host, where the CLI writes the file directly)
  /// leaves the probe reading the directory, which is the same answer.
  final Future<bool> Function(String accountId)? syncClaudeCredential;

  /// Refreshes an expiring OAuth credential before a harness run. Null skips
  /// refresh (API-key providers are unaffected).
  final ProviderCredentialRefresher? harnessCredentialRefresher;

  /// Resolves a qualified `provider/model` id to its catalog [ModelInfo], used
  /// by the harness for reasoning-effort clamping, USD cost pricing and
  /// context-window sizing. Null → effort passes unclamped, cost stays 0 and
  /// compaction falls back to a conservative default window.
  final ModelInfo? Function(String qualifiedId)? modelResolver;

  /// Builds the harness [LlmProviderPort] from a provider id + model + key.
  final HarnessProviderFactory harnessProviderFactory;

  /// The harness agent loop implementation.
  final AgentLoop agentLoop;

  /// Resolves a run's commit identity from the member who requested it (null:
  /// nobody did): author, committer and whether the host key may sign.
  /// Independent of agent attribution.
  final Future<AgentCommitIdentity?> Function(
    String? userId, {
    String? workspaceId,
    String? runLogId,
    ForgeHost? forge,
  })?
  resolveCommitIdentity;

  /// Reads the `origin` forge coordinates of the checkout a run outside a
  /// space starts in: the one repository it works on (a run in a space works
  /// on [spaceRepos]). Null, or a cwd that is not a forge checkout, leaves
  /// the run with no repository, and so with no GitHub token at all (there is
  /// no environment or owner fallback).
  ///
  /// The token a run reads GitHub with is deliberately never a member's own:
  /// what the agent does on the forge from its sandbox shows as the App, and
  /// a person's token there could approve as them. Only the pushes the
  /// gateway forwards for a requester, and the pull requests the server opens
  /// for them, ride that person's own one-repository sign-in; they never
  /// enter the sandbox.
  final GitRepoInspectorPort? repoInspector;
}

/// The MCP client config run [runLogId] is pointed at (`--mcp-config`, ACP
/// `mcpConfigPath`): `mcp.json` in a directory of its own under [root], a
/// server-private directory every sandbox hides. Every conversation of a
/// tree works in the same overlay, so the secret never rests there: the
/// run's sandbox is handed its own directory alone, read-only, and no other
/// run can read the token. The run removes the directory when it ends; the
/// server sweeps [root] at boot. Throws [ArgumentError] for a run id that is
/// not one plain path segment.
String agentMcpConfigFile(String root, String runLogId) {
  if (!_runDirName.hasMatch(runLogId)) {
    throw ArgumentError.value(runLogId, 'runLogId', 'not a run id');
  }
  return '$root/$runLogId/mcp.json';
}

final RegExp _runDirName = RegExp(r'^[A-Za-z0-9_-]+$');
