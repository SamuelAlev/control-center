import 'dart:async';

import 'package:cc_domain/core/domain/entities/agent.dart';
import 'package:cc_domain/core/domain/entities/agent_run_log.dart';
import 'package:cc_domain/core/domain/events/domain_event_bus.dart';
import 'package:cc_domain/core/domain/events/task_lifecycle_events.dart';
import 'package:cc_domain/core/domain/ports/repo_workspace_provisioner_port.dart';
import 'package:cc_domain/core/domain/ports/run_credential_gate_port.dart';
import 'package:cc_domain/core/domain/ports/workspace_filesystem_port.dart';
import 'package:cc_domain/core/domain/repositories/agent_run_log_repository.dart';
import 'package:cc_domain/core/domain/services/run_liveness_classifier.dart';
import 'package:cc_domain/core/domain/services/slugify.dart';
import 'package:cc_domain/core/domain/value_objects/agent_run_role.dart';
import 'package:cc_domain/core/domain/value_objects/output_contract_mode.dart';
import 'package:cc_domain/core/domain/value_objects/run_cost.dart';
import 'package:cc_domain/core/domain/value_objects/wake_context.dart';
import 'package:cc_domain/features/dispatch/domain/entities/agent_process_event.dart';
import 'package:cc_domain/features/dispatch/domain/isolation/path_lock_manager.dart';
import 'package:cc_domain/features/dispatch/domain/modes/read_only_run_profile.dart';
import 'package:cc_domain/features/dispatch/domain/ports/agent_dispatch_port.dart';
import 'package:cc_domain/features/dispatch/domain/registry/agent_ref.dart';
import 'package:cc_domain/features/dispatch/domain/registry/agent_registry.dart';
import 'package:cc_domain/features/dispatch/domain/services/run_settlement.dart';
import 'package:cc_domain/features/dispatch/domain/services/wake_frame.dart'
    show nonCommandTurnInput;
import 'package:cc_domain/features/dispatch/domain/usecases/build_agent_prompt_use_case.dart';
import 'package:cc_domain/features/dispatch/domain/usecases/dispatch_agent_use_case.dart';
import 'package:cc_domain/features/dispatch/domain/value_objects/mention_context.dart';
import 'package:cc_domain/features/dispatch/domain/value_objects/run_end_reason.dart';
import 'package:cc_domain/features/dispatch/domain/value_objects/wake_rule_limits.dart'
    show wakeRunIsQuiet;
import 'package:cc_domain/features/documents/domain/value_objects/mentioned_document_context.dart';
import 'package:cc_domain/features/observability/domain/doom_loop_detector.dart';
import 'package:cc_domain/features/observability/domain/run_stage.dart';
import 'package:cc_domain/features/observability/domain/run_verification.dart';
import 'package:cc_domain/features/sandboxing/domain/host_execution_posture.dart'
    show ReadOnlyRunUnavailableException;
import 'package:cc_infra/cc_infra.dart'
    show WorkspaceFilesystemService, HireAgentUseCase;
import 'package:cc_infra/src/dispatch/claude_refusal_message.dart';
import 'package:cc_infra/src/dispatch/dispatch_session.dart'
    show kRunStoppedByUserSummary;
import 'package:cc_infra/src/dispatch/limit_park_service.dart';
import 'package:cc_infra/src/log/cc_infra_log.dart';
import 'package:uuid/uuid.dart';

/// Result of a successful agent dispatch.
class AgentDispatchResult {
  /// Creates a dispatch result.
  AgentDispatchResult({
    required this.stream,
    required this.dispatchId,
    required this.runLog,
    this.agent,
    this.quiet = false,
  });

  /// Stream of events emitted by the agent process.
  final Stream<AgentProcessEvent> stream;

  /// Unique identifier for this dispatch.
  final String dispatchId;

  /// Run log tracking the agent's execution.
  final AgentRunLog runLog;

  /// The agent that was dispatched, if resolved.
  final Agent? agent;

  /// Whether only schedule and watch wakes started the run: its closing
  /// message notifies no one unless the run fails or mentions them.
  final bool quiet;
}

/// Orchestrates agent dispatch: prompt building, workspace provisioning and process spawning.
class AgentDispatchService {
  /// Creates an agent dispatch service.
  AgentDispatchService({
    required this._agentDispatch,
    required this._dispatchUseCase,
    this._runLogRepo,
    this._repoProvisioner,
    this._registry,
    this._filesystemPort,
    this._pathLock,
    this._eventBus,
    this.adapterLaunchOverrides,
    this.resolveClaudeConfigDir,
    this.resolveHarnessRotation,
    this.onHarnessCredentialExhausted,
    this.credentialGate,
    this.limitParks,
  });

  final AgentDispatchPort _agentDispatch;
  final DispatchAgentUseCase _dispatchUseCase;
  final AgentRunLogRepository? _runLogRepo;

  /// Optional filesystem port used to heal the dispatched agent's global skill
  /// links (`syncAgentSkillLinks`) before provisioning, so the per-agent
  /// overlay's `.agents` symlink resolves the current skill set. Null skips the
  /// heal (skills are expected to already be synced from hire/update).
  final WorkspaceFilesystemPort? _filesystemPort;

  /// Process-global registry that tracks every live agent and its work-aware
  /// activity. Optional: when null, dispatch behaves exactly as before (the
  /// roster is simply not populated). Injected with the process-global instance
  /// at the composition root.
  final AgentRegistry? _registry;

  /// Resolver for per-adapter argv + env overrides (YOLO flags, API keys).
  ///
  /// Wired by the server from the INSTALL-wide settings store: argv is handed
  /// to a process on this host and env overrides are host credentials, so they
  /// bound what any agent on this machine may do regardless of which workspace
  /// asked. Null leaves both empty.
  ///
  /// This went unwired for a long time — the only production construction site
  /// omitted it — which meant per-adapter args and env edited in settings had
  /// no effect on how agents launched. Keep it wired.
  final Future<({List<String> args, Map<String, String> env})> Function(
    String adapterId,
  )?
  adapterLaunchOverrides;

  /// Resolves the Claude Code account dir for a run (`CLAUDE_CONFIG_DIR`), or
  /// null when the CLI should use its own credential. Server-scoped (dir is
  /// on this host). Takes conversation so the composer's per-conversation pick
  /// applies on every entry point; explicit `accountId` wins.
  /// `workingDirectory` is required for workspace-trust (per config dir) so
  /// project `permissions.allow` is not silently dropped.
  final Future<ClaudeAccountPlan?> Function({
    String? workspaceId,
    String? conversationId,
    String? agentId,
    String? accountId,
    String? workingDirectory,
  })?
  resolveClaudeConfigDir;

  /// Orders a harness provider's stored credentials for one run — the harness
  /// half of account pools. See `DispatchSession.onResolveHarnessRotation`.
  final Future<AccountPoolOrder> Function({
    String? workspaceId,
    String? agentId,
    required String providerId,
    required List<String> credentialIds,
  })?
  resolveHarnessRotation;

  /// Records a harness credential that ran out of quota.
  final Future<void> Function({
    required String providerId,
    required String credentialId,
  })?
  onHarnessCredentialExhausted;

  /// Parks a run when the Claude Code account cannot serve it (signed out,
  /// past repair, or out of plan headroom) until a human fixes the credential.
  ///
  /// Lives here (not in the session): sandbox writables are built from resolved
  /// account dirs before spawn — parking inside the session and resuming on a
  /// different account would deny its own dirs. Harness credential gate stays
  /// in-session (in-process, no profile). Null = pre-gate fail-in-session.
  final RunCredentialGatePort? credentialGate;

  /// The durable record of a [credentialGate] park (`LimitParkService`, read
  /// when a park begins): a person's run whose accounts are all spent until
  /// a known reset gets the `limitReset` wake a restart keeps, and does not
  /// start when the queue resumed it first. Null keeps the park in memory.
  final LimitParkService? Function()? limitParks;

  /// Provisions/reuses the per-conversation working root with isolated repo
  /// worktrees and returns it as the agent's working directory. Optional —
  /// when null, the passed [dispatch] working directory is used unchanged.
  final RepoWorkspaceProvisionerPort? _repoProvisioner;

  /// Serializes dispatches that share a working directory: a run requesting a
  /// path already owned by another in-flight run is parked until it frees,
  /// surfacing as a `waiting_local_directory` task state. Null disables the
  /// feature (dispatches never park on a path).
  final PathLockManager? _pathLock;

  /// Event bus used to publish the `waiting_local_directory` task state when a
  /// dispatch parks on a held path, and `AgentRunSettled` when this service
  /// ends a run. Null skips both signals.
  final DomainEventBus? _eventBus;

  /// Ends a run: the terminal write and its `AgentRunSettled`, through the
  /// one chokepoint every terminal writer shares. Null without a run-log
  /// store (nothing to write).
  RunSettlement? get _settlement {
    final repo = _runLogRepo;
    return repo == null
        ? null
        : RunSettlement(runLogs: repo, eventBus: _eventBus);
  }

  /// Maps a live run log id to the dispatch id of its in-flight process, so a
  /// specific run can be stopped without cross-killing other concurrent
  /// dispatches. Entries are added on [dispatch] and removed when the run
  /// completes, fails, or is stopped.
  final Map<String, String> _runToDispatch = {};

  final _uuid = const Uuid();

  /// Dispatches an agent to process a prompt, returning a stream of events and metadata.
  ///
  /// [workspaceId] owns the run: it scopes the run log, the conversation
  /// worktree and the live-agent roster entry. A run cannot be recorded without
  /// it, so it is required rather than resolved.
  ///
  /// [requestedByUserId] is the human on whose behalf the run executes; it is
  /// threaded to the dispatch port so the run's git commits carry an honest
  /// co-author trailer and per-user credentials apply. Null attributes the run
  /// to the server owner.
  ///
  /// [freshHistory] starts the run with no history from before it (no
  /// conversation window in the prompt, no resumed transcript or native
  /// session); [readOnly] runs it with the review mode's capabilities. See
  /// `AgentDispatchPort.start`.
  Future<AgentDispatchResult> dispatch({
    required String agentId,
    required String prompt,
    required String workingDirectory,
    required String workspaceId,
    required bool freshHistory,
    required bool readOnly,
    String? adapterId,
    String? conversationId,
    String? spaceId,
    String? ticketId,
    String? pipelineRunId,
    String? pipelineStepId,
    String? requestedByUserId,
    Map<String, dynamic>? expectedOutputSchema,
    OutputContractMode outputContractMode = OutputContractMode.strict,
    required WakeContext wakeContext,
    MentionContext? mentionContext,
    AgentRunRole role = AgentRunRole.main,
    String? parentAgentId,
    int? costCapMicros,
    String? claudeAccountId,
    List<String> promptImageRefs = const [],
    List<MentionedDocumentContext> mentionedDocuments = const [],
    String? modelOverride,
  }) async {
    // A read-only run needs the sandbox: refused here, before any run row,
    // preparation or credential wait, so its wake is skipped with the kind
    // and no failed run is left behind (the session checks again).
    if (readOnly && !_agentDispatch.readOnlyRunsAvailable) {
      throw const ReadOnlyRunUnavailableException();
    }
    final startedAt = DateTime.now();
    final preparationClock = Stopwatch()..start();
    // Prepare the dispatch (resolve agent + build prompt) FIRST so we can derive
    // the per-agent slug and heal its skills before provisioning the
    // conversation overlay cwd. `workingDirectory` here is the agent's global
    // dir (the fallback / symlink-target source); the resolved cwd is computed
    // below and threaded into the actual process spawn.
    // Only a signed-in person's message can act as a command. Any other
    // run's text that opens with a slash is fenced, so no backend (a
    // resumed Claude session gets the bare text) reads it as one.
    final commandsAllowed = wakeContext.allowsCommands(
      requestedByUserId: requestedByUserId,
    );
    final prepared = await _dispatchUseCase.execute(
      workspaceId: workspaceId,
      agentId: agentId,
      prompt: commandsAllowed ? prompt : nonCommandTurnInput(prompt),
      freshHistory: freshHistory,
      spaceId: spaceId,
      conversationId: conversationId,
      adapterId: adapterId,
      wakeContext: wakeContext,
      mentionContext: mentionContext,
    );
    // A read-only run only where its backend holds it to reading: refused
    // here, still before any run row, on one that cannot (ACP).
    if (readOnly && !ReadOnlyRunProfile.enforcedOn(prepared.transport)) {
      throw const ReadOnlyRunUnavailableException.backend();
    }
    final contextReadyMs = preparationClock.elapsedMilliseconds;

    final agent = prepared.agent;
    final agentSlug = agentSlugFor(agent, agentId);

    // Heal the global agent dir's skill links so the per-agent overlay's
    // `.agents` symlink resolves the current skill set. Best-effort: a failure
    // is logged and never blocks dispatch (skills are normally synced at
    // hire/update time).
    final fs = _filesystemPort;
    if (fs != null && agent != null && workspaceId.isNotEmpty) {
      try {
        await fs.syncAgentSkillLinks(
          workspaceId,
          agentSlug,
          agent.skills.toList(),
        );
      } catch (e, st) {
        CcInfraLog.warning(
          'AgentDispatchService: skill heal failed for $agentSlug: $e\n$st',
        );
      }
    }

    // Resolve the per-agent overlay cwd (AGENTS.md + .agents + repos symlinks)
    // with isolated CoW worktrees. Reuses any worktree pre-provisioned for a
    // ticket; [workingDirectory] (the agent dir) when there is nothing to
    // isolate. A failed preparation refuses the dispatch.
    final resolvedWorkingDirectory = await _resolveWorkingDirectory(
      workspaceId: workspaceId,
      // The SPACE owns the copy-on-write worktree (its conversations share
      // it), and a conversation id can no longer stand in for it — a run with
      // no space simply falls back to the agent's own directory.
      spaceId: spaceId,
      // The conversation keys the overlay, though: it holds the run's
      // `.mcp.json` and repo-skill projection, so each conversation gets its
      // own and two of them run the same agent side by side.
      conversationId: conversationId,
      ticketId: ticketId,
      agentSlug: agentSlug,
      agentConfigDir: workingDirectory,
      fallback: workingDirectory,
    );

    // Stopped while we were waiting for the clone. Refuse LOUDLY rather than
    // starting the agent in the fallback directory: the caller asked for a run
    // in a workspace that no longer exists, and silently running it somewhere
    // else is the failure this guard exists to prevent. Thrown before the run
    // log is written, so nothing terminal is left behind either.
    if (_spaceProvisioningStopped(workspaceId, spaceId)) {
      throw StateError(
        'Dispatch refused: preparation of space $spaceId was stopped',
      );
    }

    final runLogId = _uuid.v4();

    // Which Claude Code account this run signs in as. Resolved for EVERY
    // adapter, not only `claude-code`: an ACP agent that shells out to `claude`
    // needs the same directory readable and writable, and the dispatch session
    // ignores the value when nothing uses it.
    //
    // Resolved (and, when it refuses, gated) BEFORE the path lock on purpose. A
    // run parked on a credential can sit there for minutes, and holding the
    // working directory's lease for that whole time would park every other
    // dispatch into the same worktree behind a run that has not started.
    final claudePlan = await _resolveClaudeAccounts(
      workspaceId: workspaceId,
      conversationId: prepared.effectiveConversationId,
      agentId: agentId,
      accountId: claudeAccountId,
      spaceId: spaceId,
      agentName: prepared.agent?.name,
      runLogId: runLogId,
      parks: limitParks?.call(),
      // Built only for a park: a dispatch with no workspace or run id has
      // nothing a park could resume.
      parkRun: () => workspaceId.isEmpty || runLogId.isEmpty
          ? null
          : LimitParkRun(
              workspaceId: workspaceId,
              spaceId: spaceId,
              conversationId: prepared.effectiveConversationId,
              agentId: agentId,
              runId: runLogId,
              requestedByUserId: requestedByUserId,
              wakeReason: wakeContext.wakeReason,
              wakeIds: wakeContext.wakeIds,
              adapter: prepared.resolvedAdapterId,
              modelId: modelOverride ?? prepared.agent?.modelId,
            ),
    );

    // Park this run when another in-flight run owns the same working directory:
    // the path lock serializes same-path dispatches and surfaces the wait as a
    // `waiting_local_directory` task state. Released when the run's event stream
    // ends. No-op (acquires instantly) when the feature is off or the path is
    // free. The overlay is per agent AND conversation, so this only queues a
    // second run of one agent in one conversation; other conversations in the
    // space run alongside it.
    PathLockHandle? pathLockHandle;
    final pathLock = _pathLock;
    if (pathLock != null) {
      pathLockHandle = await pathLock.acquire(
        resolvedWorkingDirectory,
        runLogId,
        onWait: (holder) => _eventBus?.publish(
          TaskWaitingLocalDirectory(
            taskId: runLogId,
            seq: 0,
            lockedPath: resolvedWorkingDirectory,
            holderTaskId: holder,
            workspaceId: workspaceId,
            agentId: agentId,
            occurredAt: DateTime.now(),
          ),
        ),
      );
    }

    // Everything from here to the hand-off runs under the lock, so a throw in
    // between must give it back. Without this the lease leaked: the release is
    // wired to the event stream's `done`, and a dispatch that failed BEFORE
    // there was a stream (the account plan, the process spawn) left the path
    // held by a run that no longer existed. Every later dispatch into that same
    // working directory then parked forever — no process, no run log, and a
    // pipeline step suspended on a task that was never created. That is a wedge
    // only a server restart clears, and it is silent.
    try {
      // Resolve per-adapter argv + env overrides (YOLO flags, API keys) from the
      // app-layer resolver when wired; otherwise both stay empty.
      final overrides =
          prepared.resolvedAdapterId == null || adapterLaunchOverrides == null
          ? const (args: <String>[], env: <String, String>{})
          : await adapterLaunchOverrides!(prepared.resolvedAdapterId!);
      final runLog = AgentRunLog(
        id: runLogId,
        agentId: agentId,
        workspaceId: workspaceId,
        conversationId: prepared.effectiveConversationId,
        // The space the run belongs to. It used to be left null and read back
        // as `spaceId ?? conversationId`, which only worked while the two ids
        // were the same value.
        spaceId: spaceId,
        ticketId: ticketId,
        startedAt: startedAt,
        status: RunStatus.pending,
        adapter: prepared.resolvedAdapterId,
        modelId: modelOverride ?? prepared.agent?.modelId,
        effort: prepared.agent?.effort ?? 'default',
        taskFamily: prepared.mode.name,
        pipelineRunId: pipelineRunId,
        pipelineStepId: pipelineStepId,
        expectedOutputSchema: expectedOutputSchema,
        outputContractMode: outputContractMode,
        role: role,
        // Who the run is for, on the row itself, so it survives a restart:
        // the settlement of a run reaped at boot, killed, or closed by
        // `completeIfActive` names it from here. Null for a server run.
        requestedByUserId: (requestedByUserId?.isEmpty ?? true)
            ? null
            : requestedByUserId,
        // The wakes this run delivers: the wake queue finds a run by them
        // after a restart, and the settlement names them.
        wakeIds: wakeContext.wakeIds,
        // Why it started, for the same reader: a person's run that drained
        // wakes still gets its recovery after a server stop.
        wakeReason: wakeContext.wakeReason,
        // The run whose tool call started this one by a direct dispatch:
        // the wake rules keep it in that run's chain of wakes.
        startedByRunId: wakeContext.startedByRunId,
      );
      await _runLogRepo?.upsert(runLog);
      final handle = _agentDispatch.start(
        cliName: prepared.cliName,
        prompt: prepared.effectivePrompt,
        // The structured prompt, so a native-resumed runner can build the
        // delta it sends instead of the full prompt. A runner with no matching
        // stored session falls back to `prompt`, so this can never lose
        // context.
        promptParts: mentionedDocuments.isEmpty
            ? prepared.promptParts
            : prepared.promptParts.withMentionedDocuments(mentionedDocuments),
        // The run's own start, the SAME instant the run log persists as
        // `startedAt`, so stage timings from an adapter that launches later
        // still measure from the run's beginning.
        runStartedAt: startedAt,
        // The person's message verbatim, so built-in slash commands are
        // recognized (the layered prompt starts with `<context>`, never a
        // slash). Only a signed-in person's message is one: a peer's text, a
        // wake's payload or a rule's note is data and never reaches the
        // command parser on any lane (null here).
        userText: commandsAllowed ? prepared.rawUserText : null,
        workingDirectory: resolvedWorkingDirectory,
        // The agent's global config dir (AGENTS.md + .agents source) is mounted
        // read-only alongside the writable cwd so the overlay symlinks resolve.
        agentConfigDir: workingDirectory,
        // A retry-with-a-different-model overrides the agent's configured
        // one for this run only; the agent record is untouched.
        modelId: modelOverride ?? prepared.agent?.modelId,
        agentId: agentId,
        agentName: prepared.agent?.name,
        workspaceId: workspaceId,
        conversationId: prepared.effectiveConversationId,
        spaceId: spaceId,
        runLogId: runLogId,
        ticketId: ticketId,
        requestedByUserId: requestedByUserId,
        wakeContext: wakeContext,
        mode: prepared.mode,
        freshHistory: freshHistory,
        readOnly: readOnly,
        // Blob references for images the human attached to the triggering
        // message; the dispatch session resolves them per workspace.
        imagePaths: promptImageRefs.isEmpty ? null : promptImageRefs,
        silenceTimeoutMinutes: prepared.agent?.silenceTimeoutMinutes,
        effortLevel: prepared.agent?.effort,
        contextWindowTokens: prepared.agent?.contextSize,
        adapterArgsOverride: overrides.args,
        adapterEnvOverride: overrides.env,
        claudeConfigDir: claudePlan?.accounts.firstOrNull?.configDir,
        claudeAccounts: claudePlan?.accounts ?? const [],
        onClaudeAccountExhausted: claudePlan?.onExhausted,
        onClaudeAccountAuthFailed: claudePlan?.onAuthFailed,
        // Carried rather than thrown. A throw here happens BEFORE the run log
        // exists, so the operator would get an exception and an empty
        // conversation; routed through the session it reaches them as a failed
        // turn with a reason, and only on the transport it actually applies to.
        claudeAccountsSpent: claudePlan?.refusal,
        onResolveHarnessRotation: resolveHarnessRotation,
        onHarnessCredentialExhausted: onHarnessCredentialExhausted,
        costCapMicros: costCapMicros,
      );

      _runToDispatch[runLogId] = handle.dispatchId;

      // Track the agent in the process-global registry so the work-aware roster
      // can show who is alive and what they are doing. Only workspace-scoped
      // dispatches join the roster (workspace is the isolation boundary); a
      // workspace-less one-shot run is not part of any workspace's roster.
      final trackedRegistry = (_registry != null && workspaceId.isNotEmpty)
          ? _registry
          : null;
      if (trackedRegistry != null) {
        trackedRegistry.register(
          RegisterAgentInput(
            id: agentId,
            displayName: prepared.agent?.name ?? agentId,
            workspaceId: workspaceId,
            conversationId: prepared.effectiveConversationId,
            dispatchId: handle.dispatchId,
            // Mirror the run's role into the live roster so the Agent Hub shows
            // main vs sub vs advisor. Names align across the two enums.
            kind: AgentKind.values.byName(role.name),
            parentId: parentAgentId,
          ),
        );
      }

      // Per-dispatch repeating-tool-call guard (PRD 06 #3). Detects the agent
      // calling the same tool with identical args N times in a row and flags the
      // run as looping so it surfaces in observability (and, with the harness,
      // can be steered/aborted before it burns unbounded tokens).
      final doomLoop = DoomLoopDetector();
      // Latch so the loop side effects (roster notice + the looping-liveness DB
      // write) fire exactly once per dispatch, not on every subsequent identical
      // tool call once the streak is past threshold.
      var loopMarked = false;
      var timingsEmitted = false;
      void emitPreparationTimings(EventSink<AgentProcessEvent> sink) {
        if (timingsEmitted) {
          return;
        }
        timingsEmitted = true;
        sink.add(
          StageTimingEvent(
            stage: RunStage.submitted,
            offsetMs: 0,
            source: RunTimingSource.harness,
          ),
        );
        sink.add(
          StageTimingEvent(
            stage: RunStage.contextReady,
            offsetMs: contextReadyMs,
            source: RunTimingSource.harness,
          ),
        );
      }

      return AgentDispatchResult(
        // Tap the event stream to keep the roster live: tool calls become the
        // agent's current activity and the terminal DoneEvent flips it to idle.
        // The transformer preserves cancellation and the source stream kind.
        // Preparation timings precede even an immediate startup error.
        stream: _withLockRelease(
          handle.events.transform(
            StreamTransformer<
              AgentProcessEvent,
              AgentProcessEvent
            >.fromHandlers(
              handleData: (event, sink) {
                emitPreparationTimings(sink);
                if (trackedRegistry != null) {
                  _updateRegistryFromEvent(trackedRegistry, agentId, event);
                }
                if (!loopMarked) {
                  final loopingTool = _recordDoomLoop(doomLoop, event);
                  if (loopingTool != null) {
                    loopMarked = true;
                    trackedRegistry?.setActivity(
                      agentId,
                      'doom loop: $loopingTool',
                    );
                    unawaited(_markLooping(workspaceId, runLogId));
                  }
                }
                sink.add(event);
              },
              handleError: (error, stack, sink) {
                emitPreparationTimings(sink);
                sink.addError(error, stack);
              },
              handleDone: (sink) {
                emitPreparationTimings(sink);
                sink.close();
              },
            ),
          ),
          pathLockHandle,
        ),
        dispatchId: handle.dispatchId,
        runLog: runLog,
        agent: prepared.agent,
        quiet: wakeRunIsQuiet([for (final w in wakeContext.wakes) w.reason]),
      );
    } on Object catch (error) {
      pathLockHandle?.release();
      try {
        final row = await _runLogRepo?.getById(workspaceId, runLogId);
        if (row != null) {
          await _settlement?.settle(
            row.copyWith(
              completedAt: DateTime.now(),
              status: RunStatus.error,
              summary: 'Dispatch startup failed: $error',
            ),
            endReason: RunEndReason.error,
            writeCost: false,
          );
        }
      } on Object catch (writeError) {
        CcInfraLog.warning(
          'Failed to persist dispatch startup error: $writeError',
        );
      }
      rethrow;
    }
  }

  /// Releases [handle] (the working-directory path lock) when [source] ends,
  /// so the next dispatch parked on the same path can proceed.
  ///
  /// "Ends" means done, error-then-done, OR the listener cancelling — and the
  /// last one is why this is a controller rather than a
  /// `StreamTransformer.fromHandlers`. That transformer has no cancel handler,
  /// so a run that was stopped, interrupted, or whose consumer went away closed
  /// its subscription without ever reaching `handleDone`: the path stayed held
  /// by a run that no longer existed, and every later dispatch into that
  /// working directory parked forever. Nothing surfaces that — no process, no
  /// run log, a pipeline step suspended on a task that was never created — and
  /// only a server restart clears it.
  ///
  /// [PathLockHandle.release] is idempotent, so releasing on whichever of the
  /// three arrives first is safe.
  Stream<AgentProcessEvent> _withLockRelease(
    Stream<AgentProcessEvent> source,
    PathLockHandle? handle,
  ) {
    if (handle == null) {
      return source;
    }
    late final StreamController<AgentProcessEvent> controller;
    StreamSubscription<AgentProcessEvent>? sub;
    controller = StreamController<AgentProcessEvent>(
      onListen: () {
        sub = source.listen(
          controller.add,
          onError: controller.addError,
          onDone: () {
            handle.release();
            controller.close();
          },
        );
      },
      onPause: () => sub?.pause(),
      onResume: () => sub?.resume(),
      onCancel: () {
        handle.release();
        return sub?.cancel();
      },
    );
    return controller.stream;
  }

  /// Feeds a tool call to [doomLoop] and returns the tool name when this call
  /// crosses into a detected repeating-call loop, or null otherwise (including
  /// for non-tool events). The caller latches so the response fires once.
  ///
  /// Only calls the model made count. A script's calls (`parentToolCallId`
  /// set) repeat by design, a loop over files calling `read` each time, and
  /// the model's own repetition is already visible in its `repl` calls.
  String? _recordDoomLoop(DoomLoopDetector doomLoop, AgentProcessEvent event) {
    if (event is! ToolCallEvent || event.parentToolCallId != null) {
      return null;
    }
    final decision = doomLoop.record(
      ToolCallSignature.from(event.toolName, event.inputs),
    );
    return decision == DoomLoopDecision.detected ? event.toolName : null;
  }

  /// Marks [runLogId] as looping (idempotent — only the first transition writes).
  Future<void> _markLooping(String workspaceId, String runLogId) async {
    await _runLogRepo?.updateRuntime(
      workspaceId,
      runLogId,
      liveness: RunLiveness.looping,
    );
  }

  /// Reflects a single dispatch event into the registry: a tool call sets the
  /// agent's current activity (normalized by the registry) and the terminal
  /// [DoneEvent] marks the agent idle. Other events are roster-irrelevant.
  void _updateRegistryFromEvent(
    AgentRegistry registry,
    String agentId,
    AgentProcessEvent event,
  ) {
    switch (event) {
      case ToolCallEvent(:final toolName):
        if (toolName.isNotEmpty) {
          registry.setActivity(agentId, toolName);
        }
      case DoneEvent():
        registry.setStatus(agentId, AgentStatus.idle);
      default:
        break;
    }
  }

  /// Resolves Claude Code accounts, parking instead of failing when none can
  /// serve. Re-resolves from scratch after each unblock (stale dir must not
  /// resume). Re-parks if the fresh plan still refuses; registry deadline
  /// bounds the wait. Non-usable exits return the refusal for the session.
  Future<ClaudeAccountPlan?> _resolveClaudeAccounts({
    required String workspaceId,
    required String? conversationId,
    required String? agentId,
    required String? accountId,
    required String? spaceId,
    required String? agentName,
    required String runLogId,
    required LimitParkService? parks,
    required LimitParkRun? Function() parkRun,
  }) async {
    final resolve = resolveClaudeConfigDir;
    if (resolve == null) {
      return null;
    }
    Future<ClaudeAccountPlan?> resolveOnce() => resolve(
      workspaceId: workspaceId,
      conversationId: conversationId,
      agentId: agentId,
      accountId: accountId,
    );

    var plan = await resolveOnce();
    final gate = credentialGate;
    if (gate == null) {
      return plan;
    }
    while (plan?.refusal != null) {
      final refusal = plan!.refusal!;
      // A person's run a restart would lose gets its durable wake first.
      final run = parks == null ? null : parkRun();
      final ticket = run == null
          ? null
          : await parks!.credentialParked(
              run,
              resetsAt: refusal.reason == RunCredentialReason.planSpent
                  ? refusal.earliestReset
                  : null,
            );
      final outcome = await gate.awaitCredentials(
        RunCredentialBlockRequest(
          lane: RunCredentialLane.claudeCode,
          reason: refusal.reason,
          detail: claudeRefusalDetail(refusal),
          runLogId: runLogId,
          accountIds: refusal.accountIds,
          availableAt: refusal.earliestReset,
          workspaceId: workspaceId,
          spaceId: spaceId,
          conversationId: conversationId,
          agentId: agentId,
          agentName: agentName,
        ),
        // Re-resolving IS the probe: it re-reads the registry, re-mirrors each
        // credential from the keychain and re-reads plan headroom, which is the
        // only way to observe a `claude auth login` that happened in a terminal
        // the server never saw.
        recheck: () async => (await resolveOnce())?.refusal == null,
      );
      final resolved = outcome == RunCredentialOutcome.resolved;
      // Whichever resumes first cancels the other: a wake the queue already
      // took is a run that goes on, so this dispatch must not start one.
      if (ticket != null &&
          !await parks!.credentialParkEnded(ticket, outcome: outcome) &&
          resolved) {
        throw LimitParkSupersededException(runLogId);
      }
      if (!resolved) {
        return plan;
      }
      plan = await resolveOnce();
    }
    return plan;
  }

  /// Whether the space this dispatch is for had its workspace preparation
  /// STOPPED (the pipeline run that owned it was cancelled, or a human pressed
  /// stop in the space).
  ///
  /// Checked after the working directory resolves, because that is where a
  /// dispatch waits out a clone: a cancelled provision returns the agent's own
  /// global dir as its fallback, and starting the agent there would run the
  /// work somebody just stopped, against the wrong tree.
  bool _spaceProvisioningStopped(String workspaceId, String? spaceId) {
    final provisioner = _repoProvisioner;
    if (provisioner == null ||
        workspaceId.isEmpty ||
        spaceId == null ||
        spaceId.isEmpty) {
      return false;
    }
    return provisioner.isSpaceProvisioningCancelled(workspaceId, spaceId);
  }

  /// Resolves the agent's working directory to the per-agent overlay in the
  /// SPACE's root (sharing the space's isolated repo worktrees), or returns
  /// [fallback] (the agent dir) when no provisioner is wired, there is no
  /// space+workspace context, or the space checks out no repo. Throws when
  /// the space's preparation failed.
  ///
  /// [agentSlug] and [conversationId] key the overlay
  /// (`agents/<agentOverlayDirName>/`); [agentConfigDir] is the
  /// agent's global dir — the symlink-target source for the overlay's AGENTS.md
  /// + `.agents`.
  Future<String> _resolveWorkingDirectory({
    required String workspaceId,
    required String? spaceId,
    required String? conversationId,
    required String? ticketId,
    required String agentSlug,
    String? agentConfigDir,
    required String fallback,
  }) async {
    final provisioner = _repoProvisioner;
    if (provisioner == null ||
        workspaceId.isEmpty ||
        spaceId == null ||
        spaceId.isEmpty) {
      return fallback;
    }
    final workspace = await provisioner.ensureSpaceWorkspace(
      SpaceWorkspaceRequest(
        workspaceId: workspaceId,
        spaceId: spaceId,
        agentSlug: agentSlug,
        conversationId: conversationId,
        agentConfigDir: agentConfigDir,
        ticketId: ticketId,
      ),
    );
    return switch (workspace) {
      SpaceWorkspaceReady(:final path) => path,
      // Nothing to isolate: the agent works in its own directory.
      SpaceWorkspaceUnavailable(
        reason: SpaceWorkspaceUnavailableReason.noRepos,
      ) =>
        fallback,
      // The caller refuses the run ([_spaceProvisioningStopped]).
      SpaceWorkspaceUnavailable(
        reason: SpaceWorkspaceUnavailableReason.cancelled,
      ) =>
        fallback,
      // Running the agent in its global directory instead would do the work
      // against none of the space's repos, and nobody would know.
      SpaceWorkspaceUnavailable(
        reason: SpaceWorkspaceUnavailableReason.failed,
        :final message,
      ) =>
        throw StateError(
          'Dispatch refused: space $spaceId could not be prepared: $message',
        ),
    };
  }

  /// Marks [runLog] completed (idempotent) and forgets its dispatch mapping.
  ///
  /// The workspace comes from [AgentRunLog.workspaceId] — the run owns it. A run
  /// log with no workspace was never persisted (the repository rejects it), so
  /// there is no row to complete and only the roster is updated.
  ///
  /// [latency] carries the run's observed stage timings (submitted →
  /// firstModelDelta → firstUsefulText), and [verification] the independent
  /// verdict on its output. Both are persisted here because this is the one
  /// place that stamps a run terminal: a timing that never reaches this call is
  /// a timing no reader will ever see, and "completed" without a verifier is not
  /// the same fact as "completed and verified".
  ///
  /// [nativeSessionId] / [resumedNativeSession] record which adapter session the
  /// run used and whether it was resumed — stored as data so a resume-vs-fresh
  /// comparison can group on it.
  ///
  /// [endReason] is why the run ended (`completed` for a plain finish,
  /// `budget` when it stopped at its cost cap), written in the same terminal
  /// write; the write that ends the run publishes `AgentRunSettled`.
  Future<void> completeRun(
    AgentRunLog runLog,
    String? summary, {
    required RunEndReason endReason,
    RunCost? cost,
    RunLatencyProfile? latency,
    RunVerification? verification,
    String? nativeSessionId,
    bool resumedNativeSession = false,
  }) async {
    _runToDispatch.remove(runLog.id);
    // The run is over: the agent stays in the roster but goes idle. Idempotent
    // with the DoneEvent tap (setStatus no-ops when already idle).
    _registry?.setStatus(runLog.agentId, AgentStatus.idle);
    final workspaceId = runLog.workspaceId;
    if (workspaceId == null || workspaceId.isEmpty) {
      return;
    }
    final existing = await _runLogRepo?.getById(workspaceId, runLog.id);
    if (existing == null || existing.completedAt != null) {
      return;
    }
    // Read current observability state to classify the finished run. The
    // terminal write below is conditional and column-scoped: this snapshot is
    // NEVER upserted, so a concurrent descendant cost increment survives.
    // A run already marked `silentRun` ended without its declared deliverable,
    // and that summary is the honest one — do not overwrite it with the model's
    // last chatter. `liveness`/`errorFamily` survive automatically (copyWith
    // preserves what it does not name).
    final unmetDeliverable = existing.errorFamily == RunErrorFamily.silentRun;
    final completedAt = DateTime.now();
    final completed = existing.copyWith(
      completedAt: completedAt,
      status: RunStatus.completed,
      summary: unmetDeliverable ? existing.summary : summary,
      cost: _timed(cost ?? existing.cost, existing.startedAt, completedAt),
      latency: _mergeLatency(existing.latency, latency),
      verification: verification ?? existing.verification,
      nativeSessionId: nativeSessionId ?? existing.nativeSessionId,
      resumedNativeSession:
          resumedNativeSession || existing.resumedNativeSession,
    );
    // Classify the FINISHED row. [RunLivenessClassifier] reads `status` and
    // `summary`, so it has to run after both are set — and it has to run at
    // all: it had no production call site, so `liveness_class` only ever held
    // what some other write happened to leave there, and every completed run
    // read back as `empty` however much it produced.
    //
    // A contract-unmet run keeps the verdict `_markContractUnmet` already
    // recorded, for the same reason it keeps its summary: that one was decided
    // against the deliverable, which the classifier cannot see.
    final stamped = await _settlement?.settle(
      unmetDeliverable
          ? completed
          : completed.copyWith(
              liveness: const RunLivenessClassifier().classify(completed),
            ),
      endReason: endReason,
      writeCost: cost != null,
    );
    if (stamped != true) {
      return;
    }
    await _propagateCostToParent(
      workspaceId,
      runLog.agentId,
      cost?.costMicros ?? 0,
    );
  }

  /// Merges [incoming] stage timings onto [existing], keeping the EARLIEST
  /// observation per stage.
  ///
  /// Merge rather than replace: the row may already carry timings recorded by
  /// an earlier write (a subagent's own recorder, a mid-run flush), and the
  /// earliest boundary is the one that means "time to first".
  static RunLatencyProfile _mergeLatency(
    RunLatencyProfile existing,
    RunLatencyProfile? incoming,
  ) => incoming == null ? existing : existing.mergeAll(incoming.timings.values);

  /// Stamps [cost] with the run's wall-clock duration when nothing upstream
  /// measured one.
  ///
  /// A subagent times itself (`DispatchSession._spawnSubagent` — it has no
  /// process for the reaper to time), but a TOP-LEVEL run's duration can only
  /// come from `UsageEvent.durationMs` and the built-in harness emits usage
  /// without it. Left alone, every main run persists `durationMs: null` and its
  /// activity header reads "—". Measured here, at the one place that already
  /// knows both ends of the run, so it holds for every adapter.
  RunCost? _timed(RunCost? cost, DateTime startedAt, DateTime completedAt) {
    final elapsed = completedAt.difference(startedAt).inMilliseconds;
    if (cost == null) {
      return RunCost(durationMs: elapsed);
    }
    // A real per-turn measurement is more precise than wall clock — keep it.
    if (cost.durationMs != null && cost.durationMs != 0) {
      return cost;
    }
    return RunCost(
      inputTokens: cost.inputTokens,
      outputTokens: cost.outputTokens,
      thoughtTokens: cost.thoughtTokens,
      cachedReadTokens: cost.cachedReadTokens,
      cachedWriteTokens: cost.cachedWriteTokens,
      // The figure and its provenance travel together: dropping the basis here
      // relabelled a provider-reported or subscription cost as an estimate.
      costMicros: cost.costMicros,
      costBasis: cost.costBasis,
      durationMs: elapsed,
      timeToFirstTokenMs: cost.timeToFirstTokenMs,
    );
  }

  /// Rolls a dispatched child's final reported spend into its spawning
  /// parent's active run. Internal task children complete by a separate path.
  /// The database increment is atomic across dispatch services and processes.
  ///
  /// The parent run is looked up inside [workspaceId] — the child's own
  /// workspace. A spawning parent always shares it: a subagent cannot cross the
  /// isolation boundary.
  Future<void> _propagateCostToParent(
    String workspaceId,
    String agentId,
    int amountMicros,
  ) async {
    if (amountMicros <= 0) {
      return;
    }
    final parentId = _registry?.get(agentId)?.parentId;
    if (parentId == null) {
      return;
    }
    final parentRun = await _runLogRepo?.activeRunForAgent(
      workspaceId,
      parentId,
    );
    if (parentRun == null) {
      return;
    }
    await _runLogRepo?.addChildCostMicros(
      workspaceId,
      parentRun.id,
      amountMicros,
    );
  }

  /// Marks [runLog] failed (idempotent) and forgets its dispatch mapping.
  /// [errorCode] is the failure's machine-readable code, when it has one.
  ///
  /// [endReason] is why the run ended (`error`, or what the session decided:
  /// `usageLimit` with the provider's [limitResetsAt], `silence`, a stop),
  /// written in the same terminal write; the write that ends the run
  /// publishes `AgentRunSettled`.
  ///
  /// [cost] is what the run spent, as its usage reports stated it: a failed
  /// run is billed like a completed one, so the settlement (a goal's spend,
  /// a budget) counts it. Null keeps the cost the row already holds.
  ///
  /// Workspace-sourced from [AgentRunLog.workspaceId], like [completeRun].
  Future<void> failRun(
    AgentRunLog runLog,
    String error, {
    required RunEndReason endReason,
    required RunCost? cost,
    String? errorCode,
    DateTime? limitResetsAt,
  }) async {
    _runToDispatch.remove(runLog.id);
    // The run ended (in error): the agent goes idle but stays registered so it
    // can be re-dispatched. A hard kill maps to `aborted`, not here.
    _registry?.setStatus(runLog.agentId, AgentStatus.idle);
    final workspaceId = runLog.workspaceId;
    if (workspaceId == null || workspaceId.isEmpty) {
      return;
    }
    final existing = await _runLogRepo?.getById(workspaceId, runLog.id);
    if (existing != null && existing.completedAt == null) {
      // Fail from the freshly-read row (preserves any propagated childCostMicros
      // and other server-side fields), not the stale dispatch-time object.
      final completedAt = DateTime.now();
      final failed = existing.copyWith(
        completedAt: completedAt,
        status: RunStatus.error,
        summary: error,
        errorCode: errorCode,
        // A run that died after 20 minutes is a different diagnosis from one
        // that died on the first turn, so a failure gets timed too.
        cost: _timed(cost ?? existing.cost, existing.startedAt, completedAt),
      );
      // Classified for the same reason as the completed path — and it is worth
      // more here, because this is where the classifier separates a process we
      // lost (`dead`) from one that reported it was blocked (`blocked`) from an
      // ordinary failure.
      await _settlement?.settle(
        failed.copyWith(
          liveness: const RunLivenessClassifier().classify(failed),
        ),
        endReason: endReason,
        writeCost: cost != null,
        limitResetsAt: limitResetsAt,
      );
    }
  }

  /// Delivers a mid-run steering [message] to the in-flight dispatch backing
  /// [runLogId] (built-in harness only). Returns true when a live run received
  /// it; false when the run has no active dispatch (finished, or an external-CLI
  /// transport with no steering space). [source]: see
  /// [AgentDispatchPort.steerDispatch]; null only for a person's own words.
  Future<bool> steerRun(
    String runLogId,
    String message, {
    required String? source,
    bool followUp = false,
  }) async {
    final dispatchId = _runToDispatch[runLogId];
    if (dispatchId == null) {
      return false;
    }
    return _agentDispatch.steerDispatch(
      dispatchId,
      message,
      source: source,
      followUp: followUp,
    );
  }

  /// Pauses the run's built-in harness loop at its next clean turn boundary
  /// (take-over, PRD 16 §8). Returns true when a pausable run accepted it.
  Future<bool> pauseRun(String runLogId) async {
    final dispatchId = _runToDispatch[runLogId];
    if (dispatchId == null) {
      return false;
    }
    return _agentDispatch.pauseDispatch(dispatchId);
  }

  /// Releases a paused run (hand-back). Returns true when a live dispatch
  /// received it.
  Future<bool> resumeRun(String runLogId) async {
    final dispatchId = _runToDispatch[runLogId];
    if (dispatchId == null) {
      return false;
    }
    return _agentDispatch.resumeDispatch(dispatchId);
  }

  /// Stops the in-flight process backing the run identified by [runLogId] within
  /// [workspaceId].
  ///
  /// Terminates only that dispatch (other concurrent runs are unaffected) and
  /// closes the run log if the terminate path did not already stamp it. Safe to
  /// call for an already-finished run — it becomes a no-op. A run id belonging
  /// to another workspace resolves to no row, so the close is skipped.
  ///
  /// Either way the run settles as [RunEndReason.stoppedByUser]: the session's
  /// terminate stamps that reason itself, and this close writes it when the
  /// session had nothing to stamp.
  Future<void> stopRun(String workspaceId, String runLogId) async {
    final dispatchId = _runToDispatch.remove(runLogId);
    if (dispatchId != null) {
      await _agentDispatch.stopDispatch(dispatchId);
    }
    final existing = await _runLogRepo?.getById(workspaceId, runLogId);
    if (existing != null && existing.completedAt == null) {
      // The run was stopped: the agent goes idle (still registered and
      // re-dispatchable). The id comes from the run log so the registry stays
      // in sync even when only the run id is known.
      _registry?.setStatus(existing.agentId, AgentStatus.idle);
      await _settlement?.settle(
        existing.copyWith(
          completedAt: DateTime.now(),
          status: RunStatus.error,
          summary: kRunStoppedByUserSummary,
        ),
        endReason: RunEndReason.stoppedByUser,
        writeCost: false,
      );
    }
  }
}

/// Derives the per-agent slug used to key the conversation overlay cwd. The
/// slug mirrors [WorkspaceFilesystemService.agentDir] / [HireAgentUseCase]:
/// `slugify(agent.name)`; falls back to the agent id (or `oneshot`) when no
/// agent was resolved.
///
/// Top-level and public so the context-inspection path resolves the SAME
/// overlay key a dispatch would — a second slug rule would point the explorer
/// at a directory the run never reads.
String agentSlugFor(Agent? agent, String agentId) {
  if (agent != null && agent.name.isNotEmpty) {
    final slug = slugify(agent.name);
    if (slug.isNotEmpty) {
      return slug;
    }
  }
  return agentId.isNotEmpty ? agentId : 'oneshot';
}

/// The Claude Code accounts one dispatch may use, plus how to report a limit.
///
/// Built by the server (which owns the account directories) and handed to the
/// dispatch port, so the dispatch layer never has to know where credentials
/// live — only which ones this run may try, in order.
class ClaudeAccountPlan {
  /// Creates a [ClaudeAccountPlan].
  const ClaudeAccountPlan({
    required this.accounts,
    this.onExhausted,
    this.onAuthFailed,
    this.refusal,
  });

  /// The accounts to try, best first. The first is the one the run starts on.
  final List<({String accountId, String configDir})> accounts;

  /// Records an observed plan limit so later dispatches skip that account.
  final Future<void> Function({required String accountId, DateTime? resetsAt})?
  onExhausted;

  /// Records an observed authentication failure (an expired OAuth token, a
  /// directory that is no longer signed in) so later dispatches skip that
  /// account until a human signs it back in.
  final Future<void> Function({required String accountId, String? reason})?
  onAuthFailed;

  /// Set instead of [accounts] when every attached account is spent.
  final AccountPoolRefusal? refusal;
}
