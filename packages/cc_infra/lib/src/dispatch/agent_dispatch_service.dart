import 'dart:async';
import 'dart:io';

import 'package:cc_domain/core/domain/entities/agent_run_log.dart';
import 'package:cc_domain/core/domain/events/domain_event_bus.dart';
import 'package:cc_domain/core/domain/events/task_lifecycle_events.dart';
import 'package:cc_domain/core/domain/ports/repo_workspace_provisioner_port.dart';
import 'package:cc_domain/core/domain/ports/run_credential_gate_port.dart';
import 'package:cc_domain/core/domain/ports/workspace_filesystem_port.dart';
import 'package:cc_domain/core/domain/repositories/agent_run_log_repository.dart';
import 'package:cc_domain/core/domain/services/run_liveness_classifier.dart';
import 'package:cc_domain/core/domain/value_objects/agent_run_role.dart';
import 'package:cc_domain/core/domain/value_objects/output_contract_mode.dart';
import 'package:cc_domain/core/domain/value_objects/run_actor.dart';
import 'package:cc_domain/core/domain/value_objects/run_cost.dart';
import 'package:cc_domain/core/domain/value_objects/run_role.dart';
import 'package:cc_domain/core/domain/value_objects/wake_context.dart';
import 'package:cc_domain/features/dispatch/domain/entities/agent_process_event.dart';
import 'package:cc_domain/features/dispatch/domain/isolation/path_lock_manager.dart';
import 'package:cc_domain/features/dispatch/domain/modes/read_only_run_profile.dart';
import 'package:cc_domain/features/dispatch/domain/ports/agent_dispatch_port.dart';
import 'package:cc_domain/features/dispatch/domain/services/run_settlement.dart';
import 'package:cc_domain/features/dispatch/domain/services/wake_frame.dart'
    show nonCommandTurnInput;
import 'package:cc_domain/features/dispatch/domain/usecases/dispatch_agent_use_case.dart';
import 'package:cc_domain/features/dispatch/domain/value_objects/run_end_reason.dart';
import 'package:cc_domain/features/dispatch/domain/value_objects/wake_rule_limits.dart'
    show wakeRunIsQuiet;
import 'package:cc_domain/features/documents/domain/value_objects/mentioned_document_context.dart';
import 'package:cc_domain/features/memory/domain/ports/space_memory_port.dart';
import 'package:cc_domain/features/observability/domain/doom_loop_detector.dart';
import 'package:cc_domain/features/observability/domain/run_stage.dart';
import 'package:cc_domain/features/observability/domain/run_verification.dart';
import 'package:cc_domain/features/sandboxing/domain/host_execution_posture.dart'
    show ReadOnlyRunUnavailableException;
import 'package:cc_domain/features/settings/domain/entities/adapter.dart';
import 'package:cc_infra/src/dispatch/claude_refusal_message.dart';
import 'package:cc_infra/src/dispatch/dispatch_session.dart'
    show kRunArchivedSummary, kRunStoppedByUserSummary;
import 'package:cc_infra/src/dispatch/limit_park_service.dart';
import 'package:cc_infra/src/dispatch/person_run_held_wakes.dart';
import 'package:cc_infra/src/dispatch/run_skills.dart';
import 'package:cc_infra/src/log/cc_infra_log.dart';
import 'package:path/path.dart' as p;
import 'package:uuid/uuid.dart';

/// Result of a successful agent dispatch.
class AgentDispatchResult {
  /// Creates a dispatch result.
  AgentDispatchResult({
    required this.stream,
    required this.dispatchId,
    required this.runLog,
    required this.actor,
    required this.workingDirectory,
    this.quiet = false,
  });

  /// Stream of events emitted by the agent process.
  final Stream<AgentProcessEvent> stream;

  /// Unique identifier for this dispatch.
  final String dispatchId;

  /// Run log tracking the agent's execution.
  final AgentRunLog runLog;

  /// Who runs: the conversation's agent and its run settings.
  final RunActor actor;

  /// The directory the run works in (its overlay in the space).
  final String workingDirectory;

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
    this._filesystemPort,
    this._skillMayLink,
    this._pathLock,
    this._eventBus,
    this.adapterLaunchOverrides,
    this.resolveClaudeConfigDir,
    this.resolveHarnessRotation,
    this.onHarnessCredentialExhausted,
    this.credentialGate,
    this.limitParks,
    required this._spaceMemory,
  });

  final AgentDispatchPort _agentDispatch;
  final DispatchAgentUseCase _dispatchUseCase;
  final AgentRunLogRepository? _runLogRepo;

  /// The workspace's directories: where a run's overlay lives when the space
  /// checks out nothing, and the workspace skills its selection links into
  /// the overlay. Null (a test host) runs in a temporary directory and offers
  /// no workspace skills.
  final WorkspaceFilesystemPort? _filesystemPort;

  /// The skills quarantine: a workspace skill it refuses is neither linked
  /// into a run's overlay nor listed in its prompt. Null: none is refused.
  final SkillLinkGate? _skillMayLink;

  /// Resolver for per-adapter argv + env overrides (YOLO flags, API keys).
  ///
  /// Wired by the server from the INSTALL-wide settings store: argv is handed
  /// to a process on this host and env overrides are host credentials, so they
  /// bound what any agent on this machine may do regardless of which workspace
  /// asked. Null leaves both empty.
  final Future<({List<String> args, Map<String, String> env})> Function(
    String adapterId,
  )?
  adapterLaunchOverrides;

  /// Resolves the Claude Code account dir for a run (`CLAUDE_CONFIG_DIR`), or
  /// null when the CLI should use its own credential. Server-scoped (dir is
  /// on this host). Takes the conversation so the composer's
  /// per-conversation pick applies on every entry point; an explicit
  /// `accountId` wins. Account pools are the workspace's.
  /// `workingDirectory` is required for workspace-trust (per config dir) so
  /// project `permissions.allow` is not silently dropped.
  final Future<ClaudeAccountPlan?> Function({
    String? workspaceId,
    String? conversationId,
    String? accountId,
    String? workingDirectory,
  })?
  resolveClaudeConfigDir;

  /// Orders a harness provider's stored credentials for one run: the
  /// workspace's account pool. See `DispatchSession.onResolveHarnessRotation`.
  final Future<AccountPoolOrder> Function({
    required String workspaceId,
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

  /// The wakes a person's stop held, which their next message's run of the
  /// conversation's agent delivers ([PersonRunHeldWakes]; the wake queue, set once it
  /// exists). Null takes none.
  PersonRunHeldWakes? heldWakes;

  /// Provisions/reuses the space's working root with isolated repo worktrees
  /// and the run's overlay in it. Optional: when null, the overlay is a plain
  /// directory in the space.
  final RepoWorkspaceProvisionerPort? _repoProvisioner;

  /// Serializes dispatches that share a working directory: a run requesting a
  /// path already owned by another in-flight run is parked until it frees,
  /// surfacing as a `waiting_local_directory` task state. Null disables the
  /// feature (dispatches never park on a path).
  final PathLockManager? _pathLock;

  /// The memory of each run's space, rendered into its prompt as the person
  /// the run acts for may see it.
  final SpaceMemoryPromptPort _spaceMemory;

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

  /// The memory of [actor]'s space as [requestedByUserId] (null: nobody)
  /// may see it, or null without a memory. A failed read logs and leaves the
  /// section out: the run still starts.
  Future<String?> _spaceMemorySection(
    RunActor actor,
    String? requestedByUserId,
  ) async {
    try {
      return await _spaceMemory.promptSectionFor(
        workspaceId: actor.workspaceId,
        conversationId: actor.conversationId,
        actingUserId: requestedByUserId,
      );
    } on Object catch (error) {
      CcInfraLog.warning(
        'AgentDispatchService: space memory of conversation '
        '${actor.conversationId} left out: $error',
      );
      return null;
    }
  }

  /// Maps a live run log id to the dispatch id of its in-flight process, so a
  /// specific run can be stopped without cross-killing other concurrent
  /// dispatches. Entries are added on [dispatch] and removed when the run
  /// completes, fails, or is stopped.
  final Map<String, String> _runToDispatch = {};

  final _uuid = const Uuid();

  /// Dispatches [actor] (one agent of one conversation, on its run settings)
  /// to process [prompt], returning a stream of events and metadata.
  ///
  /// [requestedByUserId] is the human on whose behalf the run executes; it is
  /// threaded to the dispatch port so the run's git commits carry an honest
  /// co-author trailer and per-user credentials apply. Null is a run nobody
  /// asked for.
  ///
  /// [freshHistory] starts the run with no history from before it (no
  /// conversation window in the prompt, no resumed transcript or native
  /// session); `actor.readOnly` runs it with the review mode's capabilities.
  /// See `AgentDispatchPort.start`.
  ///
  /// [role], [parentRunId] and [spawnToolCallId] place a child run (a child
  /// conversation's, or a lane's own subagent) under the run that started it.
  /// Throws `RunSettingsUnavailableException` when the actor's lane is not
  /// one this server has, or its model or effort is not a plain value.
  Future<AgentDispatchResult> dispatch({
    required RunActor actor,
    required String prompt,
    required bool freshHistory,
    required WakeContext wakeContext,
    String? spaceId,
    String? ticketId,
    String? pipelineRunId,
    String? pipelineStepId,
    String? requestedByUserId,
    Map<String, dynamic>? expectedOutputSchema,
    OutputContractMode outputContractMode = OutputContractMode.strict,
    AgentRunRole role = AgentRunRole.main,
    String? parentRunId,
    String? spawnToolCallId,
    int? costCapMicros,
    String? claudeAccountId,
    List<String> promptImageRefs = const [],
    List<MentionedDocumentContext> mentionedDocuments = const [],
  }) async {
    final readOnly = actor.readOnly;
    final workspaceId = actor.workspaceId;
    final conversationId = actor.conversationId;
    // A person's message to the conversation's agent first takes what their
    // stop held there, so this run reads it in its wake-data envelope; a
    // refusal holds it again.
    final held = heldWakes;
    final person = requestedByUserId;
    final taking =
        held == null ||
            actor.role != RunRole.agent ||
            wakeContext.wakeReason != WakeReason.userMessage ||
            wakeContext.hasWakes ||
            person == null ||
            person.isEmpty
        ? null
        : await held.takeForPersonRun(
            workspaceId,
            conversationId,
            userId: person,
          );
    if (taking != null) {
      try {
        final result = await dispatch(
          actor: actor,
          prompt: prompt,
          freshHistory: freshHistory,
          wakeContext: taking,
          spaceId: spaceId,
          ticketId: ticketId,
          pipelineRunId: pipelineRunId,
          pipelineStepId: pipelineStepId,
          requestedByUserId: requestedByUserId,
          expectedOutputSchema: expectedOutputSchema,
          outputContractMode: outputContractMode,
          role: role,
          parentRunId: parentRunId,
          spawnToolCallId: spawnToolCallId,
          costCapMicros: costCapMicros,
          claudeAccountId: claudeAccountId,
          promptImageRefs: promptImageRefs,
          mentionedDocuments: mentionedDocuments,
        );
        await held!.takenBy(workspaceId, taking, runId: result.runLog.id);
        return result;
      } on Object {
        await held!.notTaken(workspaceId, taking);
        rethrow;
      }
    }
    // A read-only run needs the sandbox: refused here, before any run row,
    // preparation or credential wait, so its wake is skipped with the kind
    // and no failed run is left behind (the session checks again).
    if (readOnly && !_agentDispatch.readOnlyRunsAvailable) {
      throw const ReadOnlyRunUnavailableException();
    }
    final startedAt = DateTime.now();
    final preparationClock = Stopwatch()..start();
    // Only a signed-in person's message can act as a command. Any other
    // run's text that opens with a slash is fenced, so no backend (a
    // resumed Claude session gets the bare text) reads it as one.
    final commandsAllowed = wakeContext.allowsCommands(
      requestedByUserId: requestedByUserId,
    );
    final adapter = DispatchAgentUseCase.adapterFor(actor);
    final skills = RunSkills(_filesystemPort, mayLink: _skillMayLink);
    final offered = await skills.workspaceSkillsFor(actor);
    final prepared = await _dispatchUseCase.execute(
      actor: actor,
      prompt: commandsAllowed ? prompt : nonCommandTurnInput(prompt),
      freshHistory: freshHistory,
      spaceId: spaceId,
      spaceMemory: await _spaceMemorySection(actor, requestedByUserId),
      wakeContext: wakeContext,
      // The built-in harness lists the skills in its own system prompt, with
      // the path to read; every other lane gets the index in the prompt.
      skills: adapter.transport == AdapterTransport.harness
          ? const []
          : [for (final skill in offered) skill.promptSkill],
    );
    // A read-only run only where its backend holds it to reading: refused
    // here, still before any run row, on one that cannot (ACP).
    if (readOnly &&
        !ReadOnlyRunProfile.enforcedOn(prepared.adapter.transport)) {
      throw const ReadOnlyRunUnavailableException.backend();
    }
    final contextReadyMs = preparationClock.elapsedMilliseconds;

    // The run's overlay in the space: its conversation's and role's own
    // directory next to the space's shared worktrees, which every
    // conversation of the space works in. A failed preparation refuses the
    // dispatch.
    final resolvedWorkingDirectory = await _resolveWorkingDirectory(
      workspaceId: workspaceId,
      spaceId: spaceId,
      conversationId: conversationId,
      runRole: actor.role,
      ticketId: ticketId,
    );

    // Stopped while we were waiting for the clone. Refuse LOUDLY rather than
    // starting the agent somewhere else: the caller asked for a run in a
    // workspace that no longer exists. Thrown before the run log is written,
    // so nothing terminal is left behind either.
    if (_spaceProvisioningStopped(workspaceId, spaceId)) {
      throw StateError(
        'Dispatch refused: preparation of space $spaceId was stopped',
      );
    }
    // The workspace skills the actor's selection offers, linked into the
    // overlay's `.agents/skills` (read-only through the skills mount). The
    // overlay is this conversation's and role's alone.
    await skills.linkInto(resolvedWorkingDirectory, offered);
    final skillsDir = await skills.workspaceSkillsDir(workspaceId);

    final runLogId = _uuid.v4();

    // Which Claude Code account this run signs in as. Resolved for EVERY
    // adapter, not only `claude-code`: an ACP agent that shells out to `claude`
    // needs the same directory readable and writable, and the dispatch session
    // ignores the value when nothing uses it.
    //
    // Resolved (and, when it refuses, gated) BEFORE the path lock on purpose. A
    // run parked on a credential can sit there for minutes, and holding the
    // working directory's lease for that whole time would park every other
    // dispatch into the same overlay behind a run that has not started.
    final claudePlan = await _resolveClaudeAccounts(
      workspaceId: workspaceId,
      conversationId: conversationId,
      accountId: claudeAccountId,
      spaceId: spaceId,
      runLogId: runLogId,
      parks: limitParks?.call(),
      parkRun: () => LimitParkRun(
        workspaceId: workspaceId,
        spaceId: spaceId,
        conversationId: conversationId,
        runRole: actor.role,
        runId: runLogId,
        requestedByUserId: requestedByUserId,
        wakeReason: wakeContext.wakeReason,
        // A person's run is theirs whatever held wakes it took: a restart
        // keeps its park (the taken wakes go back to the queue).
        wakeIds: wakeContext.takesHeld ? const [] : wakeContext.wakeIds,
        adapter: actor.settings.adapterId,
        modelId: actor.settings.modelId,
      ),
    );

    // Park this run when another in-flight run owns the same working directory:
    // the path lock serializes same-path dispatches and surfaces the wait as a
    // `waiting_local_directory` task state. Released when the run's event stream
    // ends. The overlay is one conversation's and role's, so the lock only
    // queues a second run of one role in one conversation; the tree's other
    // conversations, and the conversation's checker, run alongside it.
    PathLockHandle? pathLockHandle;
    final pathLock = _pathLock;
    if (pathLock != null) {
      pathLockHandle = await pathLock.acquire(
        '$resolvedWorkingDirectory#$conversationId#${actor.role.wire}',
        runLogId,
        onWait: (holder) => _eventBus?.publish(
          TaskWaitingLocalDirectory(
            taskId: runLogId,
            seq: 0,
            lockedPath: resolvedWorkingDirectory,
            holderTaskId: holder,
            workspaceId: workspaceId,
            conversationId: conversationId,
            occurredAt: DateTime.now(),
          ),
        ),
      );
    }

    // Everything from here to the hand-off runs under the lock, so a throw in
    // between must give it back: the release is wired to the event stream's
    // `done`, and a dispatch that failed BEFORE there was a stream would
    // otherwise leave the path held by a run that no longer exists.
    try {
      // Resolve per-adapter argv + env overrides (YOLO flags, API keys) from the
      // app-layer resolver when wired; otherwise both stay empty.
      final overrides = adapterLaunchOverrides == null
          ? const (args: <String>[], env: <String, String>{})
          : await adapterLaunchOverrides!(actor.settings.adapterId);
      final runLog = AgentRunLog(
        id: runLogId,
        runRole: actor.role,
        workspaceId: workspaceId,
        conversationId: conversationId,
        spaceId: spaceId,
        ticketId: ticketId,
        startedAt: startedAt,
        status: RunStatus.pending,
        adapter: actor.settings.adapterId,
        modelId: actor.settings.modelId,
        effort: actor.settings.effort ?? 'default',
        taskFamily: prepared.mode.name,
        pipelineRunId: pipelineRunId,
        pipelineStepId: pipelineStepId,
        expectedOutputSchema: expectedOutputSchema,
        outputContractMode: outputContractMode,
        role: role,
        parentRunId: parentRunId,
        spawnToolCallId: spawnToolCallId,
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
        actor: actor,
        freshHistory: freshHistory,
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
        // The workspace skills the overlay's links point into, mounted
        // read-only beside the writable overlay.
        skillsDir: skillsDir,
        spaceId: spaceId,
        runLogId: runLogId,
        ticketId: ticketId,
        requestedByUserId: requestedByUserId,
        wakeContext: wakeContext,
        mode: prepared.mode,
        // Blob references for images the human attached to the triggering
        // message; the dispatch session resolves them per workspace.
        imagePaths: promptImageRefs.isEmpty ? null : promptImageRefs,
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

      // Per-dispatch repeating-tool-call guard (PRD 06 #3). Detects the agent
      // calling the same tool with identical args N times in a row and flags the
      // run as looping so it surfaces in observability.
      final doomLoop = DoomLoopDetector();
      // Latch so the looping-liveness DB write fires exactly once per
      // dispatch, not on every subsequent identical tool call once the streak
      // is past threshold.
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
        // Tap the event stream for the doom-loop guard. The transformer
        // preserves cancellation and the source stream kind. Preparation
        // timings precede even an immediate startup error.
        stream: _withLockRelease(
          handle.events.transform(
            StreamTransformer<
              AgentProcessEvent,
              AgentProcessEvent
            >.fromHandlers(
              handleData: (event, sink) {
                emitPreparationTimings(sink);
                if (!loopMarked) {
                  final loopingTool = _recordDoomLoop(doomLoop, event);
                  if (loopingTool != null) {
                    loopMarked = true;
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
        actor: actor,
        workingDirectory: resolvedWorkingDirectory,
        quiet:
            !wakeContext.takesHeld &&
            wakeRunIsQuiet([for (final w in wakeContext.wakes) w.reason]),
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

  /// Resolves Claude Code accounts, parking instead of failing when none can
  /// serve. Re-resolves from scratch after each unblock (stale dir must not
  /// resume). Re-parks if the fresh plan still refuses; registry deadline
  /// bounds the wait. Non-usable exits return the refusal for the session.
  Future<ClaudeAccountPlan?> _resolveClaudeAccounts({
    required String workspaceId,
    required String conversationId,
    required String? accountId,
    required String? spaceId,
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

  /// The run's overlay: `<spaceRoot>/agents/<conversationOverlayDirName>`
  /// (its conversation and role), next to the space's shared worktrees
  /// (`../../repos`) when the space checks any out. What a run is handed
  /// there (`AGENTS.md`, its skill links) is never another run's to rewrite.
  /// Throws when the space's preparation failed.
  Future<String> _resolveWorkingDirectory({
    required String workspaceId,
    required String? spaceId,
    required String conversationId,
    required RunRole runRole,
    required String? ticketId,
  }) async {
    final overlayName = conversationOverlayDirName(
      conversationId,
      role: runRole,
    );
    final provisioner = _repoProvisioner;
    if (provisioner != null && spaceId != null && spaceId.isNotEmpty) {
      final workspace = await provisioner.ensureSpaceWorkspace(
        SpaceWorkspaceRequest(
          workspaceId: workspaceId,
          spaceId: spaceId,
          conversationId: conversationId,
          runRole: runRole,
          ticketId: ticketId,
        ),
      );
      switch (workspace) {
        case SpaceWorkspaceReady(:final path):
          return path;
        case SpaceWorkspaceUnavailable(
          reason: SpaceWorkspaceUnavailableReason.noRepos ||
              SpaceWorkspaceUnavailableReason.cancelled,
        ):
          // Nothing to isolate (or stopped: the caller refuses the run):
          // the overlay is a plain directory in the space.
          break;
        // Running somewhere else instead would do the work against none of
        // the space's repos, and nobody would know.
        case SpaceWorkspaceUnavailable(
          reason: SpaceWorkspaceUnavailableReason.failed,
          :final message,
        ):
          throw StateError(
            'Dispatch refused: space $spaceId could not be prepared: $message',
          );
      }
    }
    final fs = _filesystemPort;
    final String root;
    if (fs == null) {
      root = p.join(Directory.systemTemp.path, 'cc-runs', workspaceId);
    } else if (spaceId != null && spaceId.isNotEmpty) {
      root = await fs.ensureSpaceDir(workspaceId, spaceId);
    } else {
      root = p.join(await fs.workspaceDir(workspaceId), 'runs');
    }
    final dir = p.join(root, kAgentOverlaysDirName, overlayName);
    await Directory(dir).create(recursive: true);
    return dir;
  }

  /// Marks [runLog] completed (idempotent) and forgets its dispatch mapping.
  ///
  /// The workspace comes from [AgentRunLog.workspaceId] — the run owns it. A run
  /// log with no workspace was never persisted (the repository rejects it), so
  /// there is no row to complete and only the dispatch mapping is updated.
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
      existing.parentRunId,
      cost?.costMicros ?? 0,
    );
  }

  /// Merges [incoming] stage timings onto [existing], keeping the EARLIEST
  /// observation per stage.
  ///
  /// Merge rather than replace: the row may already carry timings recorded by
  /// an earlier write (a mid-run flush), and the
  /// earliest boundary is the one that means "time to first".
  static RunLatencyProfile _mergeLatency(
    RunLatencyProfile existing,
    RunLatencyProfile? incoming,
  ) => incoming == null ? existing : existing.mergeAll(incoming.timings.values);

  /// Stamps [cost] with the run's wall-clock duration when nothing upstream
  /// measured one.
  ///
  /// A run's duration can otherwise only come from `UsageEvent.durationMs`,
  /// and the built-in harness emits usage without it. Left alone, every run
  /// persists `durationMs: null` and its activity header reads "—". Measured
  /// here, at the one place that already knows both ends of the run, so it
  /// holds for every adapter.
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

  /// Rolls a child run's final reported spend into the run that started it
  /// ([parentRunId]). The database increment is atomic across dispatch
  /// services and processes, and the parent always shares the child's
  /// workspace: a child run lives in its parent's tree.
  Future<void> _propagateCostToParent(
    String workspaceId,
    String? parentRunId,
    int amountMicros,
  ) async {
    if (amountMicros <= 0 || parentRunId == null || parentRunId.isEmpty) {
      return;
    }
    await _runLogRepo?.addChildCostMicros(
      workspaceId,
      parentRunId,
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
  Future<void> stopRun(String workspaceId, String runLogId) =>
      _stop(workspaceId, runLogId, RunEndReason.stoppedByUser);

  /// Stops the run [runLogId] as [stopRun] does, because its conversation's
  /// tree was archived: it settles as [RunEndReason.archived], which holds
  /// nothing for a person afterwards.
  Future<void> stopRunArchived(String workspaceId, String runLogId) =>
      _stop(workspaceId, runLogId, RunEndReason.archived);

  Future<void> _stop(
    String workspaceId,
    String runLogId,
    RunEndReason endReason,
  ) async {
    final dispatchId = _runToDispatch.remove(runLogId);
    if (dispatchId != null) {
      await _agentDispatch.stopDispatch(dispatchId, endReason: endReason);
    }
    final existing = await _runLogRepo?.getById(workspaceId, runLogId);
    if (existing != null && existing.completedAt == null) {
      await _settlement?.settle(
        existing.copyWith(
          completedAt: DateTime.now(),
          status: RunStatus.error,
          summary: endReason == RunEndReason.archived
              ? kRunArchivedSummary
              : kRunStoppedByUserSummary,
        ),
        endReason: endReason,
        writeCost: false,
      );
    }
  }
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
