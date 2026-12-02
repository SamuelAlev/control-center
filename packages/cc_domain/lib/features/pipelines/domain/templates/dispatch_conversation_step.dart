import 'package:cc_domain/core/domain/value_objects/mode.dart';
import 'package:cc_domain/core/domain/value_objects/output_contract_mode.dart';
import 'package:cc_domain/core/domain/value_objects/wake_context.dart';
import 'package:cc_domain/core/logging/cc_domain_log.dart';
import 'package:cc_domain/features/dispatch/domain/ports/agent_dispatch_port.dart';
import 'package:cc_domain/features/dispatch/domain/prompts/output_contract_prompt.dart';
import 'package:cc_domain/features/messaging/domain/ports/messaging_port.dart';
import 'package:cc_domain/features/pipelines/domain/entities/step_result.dart';
import 'package:cc_domain/features/pipelines/domain/ports/pipeline_engine_port.dart'
    show kPipelineRequestedByKey;
import 'package:cc_domain/features/pipelines/domain/repositories/pipeline_run_repository.dart';
import 'package:cc_domain/features/pipelines/domain/services/pipeline_context.dart';
import 'package:cc_domain/features/pipelines/domain/services/pipeline_step_resume_listener.dart'
    show PipelineStepResumeListener;
import 'package:cc_domain/features/pipelines/domain/services/step_process_registry.dart';
import 'package:cc_domain/features/pipelines/domain/services/template_renderer.dart';
import 'package:cc_domain/features/pipelines/domain/templates/builtin_template_seeds.dart'
    show kPipelineSpaceModeStateKey, kPipelineSpaceStateKey;

/// Shared execution primitive for message-step bodies (promptAgent,
/// teamDispatch, forEach, human.gate). Posts the rendered prompt (+ output-
/// contract footer) into a conversation, dispatches each agent (stamping the
/// contract on the run), and suspends until those runs finish.
/// [PipelineStepResumeListener] advances when every run is terminal; the
/// engine harvests each run's `outputJson`.
/// [spaceId] (`extras['spaceId']`, may be `{{key}}`) runs in that existing
/// room — how plan approval continues the authored conversation. Without it,
/// ad-hoc nodes spin up a hidden conversation.
/// [conversationTitle] (`extras['conversationTitle']`) opens a named stream
/// inside the room instead of the standing one (fan-out reviewers share one
/// checkout with readable threads). That stream works under
/// [stepConversationMode]; [modeName] is the node's own (`extras['mode']`).
/// Repo scope is decided when the room opens, not here.
/// Returns [StepResult.suspendUntilTasksComplete] with run ids, or
/// [StepResult.failed] on misconfiguration.
Future<StepResult> dispatchConversationStep({
  required PipelineContext ctx,
  required MessagingPort messagingPort,
  required AgentDispatchPort agentDispatchPort,
  required StepProcessRegistry stepProcessRegistry,
  required PipelineRunRepository runRepository,
  required List<String> agentIds,
  required String prompt,
  String? label,
  Map<String, dynamic>? outputSchema,
  OutputContractMode outputContractMode = OutputContractMode.strict,
  Map<String, dynamic>? mutatedState,
  String? spaceId,
  String? conversationTitle,
  required String? modeName,
}) async {
  if (agentIds.isEmpty) {
    return StepResult.failed('dispatchConversationStep: no agents to dispatch');
  }

  final workspaceId = ctx.workspaceId;

  // Dry run: don't create a conversation; echo what would have happened.
  if (ctx.dryRun) {
    return StepResult.ok(mutatedState: mutatedState);
  }

  // Kill hook first so a stop covers checkout-wait and mid-dispatch.
  // Stops agents only — the room's provisioning is cancelled by whoever
  // opened it; ending a step must not interrupt siblings' checkout.
  var stopped = false;
  stepProcessRegistry.register(ctx.stepRunId, () async {
    stopped = true;
    for (final agentId in agentIds) {
      try {
        await agentDispatchPort.stopAllForAgent(agentId);
      } on Object catch (e, st) {
        CcDomainLog.error(
          'dispatchConversationStep: stopAllForAgent failed',
          e,
          st,
        );
      }
    }
  });

  // Resolve room (required; never created here), in order: prior step-run
  // space → configured `extras['spaceId']` (literal/`{{placeholder}}`) →
  // run room from `messaging.createSpace`. Creating here would make checkout
  // a side effect of dispatch and fan-out would open one room per branch.
  final nodeRoom = resolveConfiguredSpaceId(spaceId, ctx);
  final priorSpaceId = await priorStepRunSpaceId(runRepository, ctx);
  final runRoom = _runRoomOf(ctx);
  // `spaceExists` guards a stale id — the operator deleted the room after the
  // plan was authored — so a vanished room falls through to the next candidate
  // rather than dispatching against a missing row.
  String? resolved;
  for (final candidate in [priorSpaceId ?? '', nodeRoom, runRoom]) {
    if (candidate.isNotEmpty &&
        await messagingPort.spaceExists(workspaceId, candidate)) {
      resolved = candidate;
      break;
    }
  }
  if (resolved == null) {
    return StepResult.failed(
      'dispatchConversationStep: step "${ctx.stepId}" has no conversation to '
      'work in. Open the run with a `messaging.createSpace` node (its id lands '
      'in `$kPipelineSpaceStateKey`), or point the node at an existing room '
      "with extras['spaceId'].",
    );
  }
  final targetSpaceId = resolved;

  // The dispatched agents must be in the room's roster — they are working in it
  // and the space sidebar is where the operator looks to see who. Idempotent,
  // so an agent already present is untouched; `renameForGroup: false` keeps a
  // worker joining from renaming the operator's conversation after its members.
  for (final agentId in agentIds) {
    try {
      await messagingPort.addAgentToSpace(
        workspaceId,
        targetSpaceId,
        agentId,
        renameForGroup: false,
      );
    } on Object catch (e, st) {
      CcDomainLog.warning(
        'dispatchConversationStep: Failed to add agent $agentId to space '
        '$targetSpaceId: $e\n$st',
      );
    }
  }

  if (stopped) {
    return StepResult.failed(
      'dispatchConversationStep: the step was stopped before dispatch',
    );
  }

  // Every step opens its OWN named stream inside the shared room, falling back
  // to a name derived from the step when the node declares no title. Steps
  // share one room by design; without separate streams a fan-out interleaves
  // every agent's turns into one unreadable thread.
  //
  // The node's room is the exception: a step pointed at a conversation someone
  // authored writes into that conversation, which is the whole point of naming
  // it. Only a title the node states explicitly opens a stream there.
  final ownsNodeRoom = nodeRoom.isNotEmpty && targetSpaceId == nodeRoom;
  final title = (conversationTitle?.trim().isNotEmpty ?? false)
      ? conversationTitle!.trim()
      : (ownsNodeRoom ? '' : (label ?? ctx.stepId));
  String? targetConversationId;
  if (title.isNotEmpty) {
    try {
      targetConversationId = await messagingPort.createConversation(
        workspaceId: workspaceId,
        spaceId: targetSpaceId,
        title: title,
        mode: stepConversationMode(
          modeName: modeName,
          ctx: ctx,
          spaceId: targetSpaceId,
        ),
        // Whose stream this is. A one-agent step owns its conversation, so a
        // human replying in it wakes THAT agent instead of whichever one the
        // space's roster lists first — the roster is space-wide, and a review
        // space holds every reviewer.
        createdByPrincipalId: agentIds.length == 1 ? agentIds.single : null,
        // A step's named stream is identified by its title inside the room: a
        // rerun continues the thread the last attempt wrote in instead of
        // leaving the room holding two "QA review" conversations with no way
        // to tell which one the live agent is in.
        reuseExisting: true,
      );
    } on Object catch (e, st) {
      CcDomainLog.warning(
        'dispatchConversationStep: Failed to open conversation "$title" in '
        'space $targetSpaceId — falling back to its standing stream: $e\n$st',
      );
    }
  }

  // Link the conversation onto the step run so the step-detail UI can open it.
  try {
    await runRepository.updateStepRun(
      ctx.workspaceId,
      ctx.stepRunId,
      spaceId: targetSpaceId,
    );
  } on Object catch (e, st) {
    CcDomainLog.warning(
      'dispatchConversationStep: Failed to link space $targetSpaceId to step run ${ctx.stepRunId}: $e\n$st',
    );
  }

  // 2. Post the rendered prompt + the output-contract footer as the seed
  //    message the agents read.
  final footer = outputSchema != null
      ? renderOutputContract(outputSchema, mode: outputContractMode)
      : '';
  final seed = footer.isEmpty ? prompt : '$prompt\n$footer';
  await messagingPort.sendUserMessage(
    workspaceId,
    targetSpaceId,
    seed,
    conversationId: targetConversationId,
  );

  // 3. Dispatch each agent into the conversation, stamping the contract onto
  //    its run. Collect the run ids — they are the new "tasks" the step waits on.
  final runIds = <String>[];
  for (final agentId in agentIds) {
    // Re-checked per agent: dispatch waits for the space's workspace to be
    // ready, so a stop can land between two agents of the same step.
    if (stopped) {
      break;
    }
    final runId = await messagingPort.dispatchAgent(
      spaceId: targetSpaceId,
      agentId: agentId,
      prompt: seed,
      workspaceId: workspaceId,
      pipelineRunId: ctx.pipelineRunId,
      pipelineStepId: ctx.stepId,
      wakeContext: WakeContext(
        wakeReason: WakeReason.pipelineStep,
        // A step's run is the pipeline's, never an agent's direct dispatch.
        startedByRunId: null,
        pipelineRunId: ctx.pipelineRunId,
      ),
      // The member the run acts for, from the engine-written trigger payload
      // only (never step state, which an agent's output can write).
      requestedByUserId: switch (ctx.triggerPayload?[kPipelineRequestedByKey]) {
        final String id when id.isNotEmpty => id,
        _ => null,
      },
      conversationId: targetConversationId,
      expectedOutputSchema: outputSchema,
      outputContractMode: outputContractMode,
    );
    if (runId != null) {
      runIds.add(runId);
    }
  }

  if (stopped) {
    // Anything that did start before the stop was already killed by the hook;
    // suspending on those runs would wait for turns that will never arrive.
    return StepResult.failed(
      'dispatchConversationStep: the step was stopped during dispatch',
    );
  }

  if (runIds.isEmpty) {
    return StepResult.failed(
      'dispatchConversationStep: no agent runs were dispatched',
    );
  }

  // 4. Suspend until every dispatched run finishes.
  return StepResult.suspendUntilTasksComplete(
    runIds,
    mutatedState: mutatedState,
  );
}

/// The mode of the stream a step opens in [spaceId].
///
/// The node's own [modeName] when it states one. Otherwise, in the run's own
/// room, the mode that room's `messaging.createSpace` node opened it under
/// ([kPipelineSpaceModeStateKey]). Anywhere else (a pull request's space, a
/// room the node names) it is [Mode.review]: a step that must change
/// something says so.
Mode stepConversationMode({
  required String? modeName,
  required PipelineContext ctx,
  required String spaceId,
}) {
  final stated = pipelineModeNamed(modeName);
  if (stated != null) {
    return stated;
  }
  if (spaceId == _runRoomOf(ctx)) {
    final room = ctx.state[kPipelineSpaceModeStateKey];
    final opened = pipelineModeNamed(room is String ? room : null);
    if (opened != null) {
      return opened;
    }
  }
  return Mode.review;
}

/// The mode a pipeline node names (`chat`, `review` or `plan`), or null for
/// none or any other spelling.
Mode? pipelineModeNamed(String? name) => switch (name) {
  'chat' => Mode.chat,
  'review' => Mode.review,
  'plan' => Mode.plan,
  _ => null,
};

/// The room this RUN is working in, or empty when none is open yet.
///
/// Written by a `messaging.createSpace` entry node, and — for the ad-hoc
/// templates that have no such node — by whichever agent step of the run opened
/// a room first. Reading it is what makes a run cost ONE room rather than one
/// per agent step: a room is a checkout, and a step naming no repo scope checks
/// out the whole workspace.
String _runRoomOf(PipelineContext ctx) {
  final value = ctx.state[kPipelineSpaceStateKey];
  return value is String ? value.trim() : '';
}

/// The room a PREVIOUS invocation of this same step run already worked in, or
/// null when this is the step's first pass (or the row cannot be read).
///
/// The engine re-fires a step body on the row it already owns — a crash-resume
/// re-attaching an interrupted step, or a retry re-opening a failed one — and
/// records the room on that row (see the `updateStepRun(spaceId:)` below). Not
/// reading it back is what made a rerun clone a whole second worktree and
/// dispatch its agents into a room the operator was not watching.
///
/// A failure to read is a fallback to the normal resolution, never a failure
/// of the step: the worst case is the behaviour that shipped before this.
///
/// Public because `messaging.createSpace` needs the same answer: the room it
/// created on a previous attempt is the one its retry must hand downstream,
/// or the run mints a second space and clones the repo again.
Future<String?> priorStepRunSpaceId(
  PipelineRunRepository runRepository,
  PipelineContext ctx,
) async {
  try {
    final stepRun = await runRepository.getStepRunById(
      ctx.workspaceId,
      ctx.stepRunId,
    );
    final prior = stepRun?.spaceId?.trim();
    return (prior == null || prior.isEmpty) ? null : prior;
  } on Object catch (e, st) {
    CcDomainLog.warning(
      'dispatchConversationStep: could not read the prior space of step run '
      '${ctx.stepRunId}: $e\n$st',
    );
    return null;
  }
}

/// Resolves a node's configured room (the node config's `extras['spaceId']`)
/// against the pipeline state and trigger payload.
///
/// A literal id passes through untouched — that is what a generated plan node
/// carries. A `{{key}}` reference names the room an EARLIER step of the same
/// run opened, which is how a fan-out shares one space and therefore one
/// checkout. An entry that does not resolve returns empty rather than
/// addressing a room literally named `{{review_space_id}}`; the caller then tries
/// its remaining candidates and fails the step if none resolves.
String resolveConfiguredSpaceId(String? configured, PipelineContext ctx) {
  final raw = configured?.trim() ?? '';
  if (raw.isEmpty || !raw.contains('{{')) {
    return raw;
  }
  const renderer = TemplateRenderer();
  final result = renderer.render(
    raw,
    state: ctx.renderState,
    trigger: ctx.triggerPayload,
  );
  final value = result.text.trim();
  if (!result.isComplete || value.isEmpty) {
    CcDomainLog.warning(
      'dispatchConversationStep: space reference "$raw" did not resolve — '
      'the step will use the run\'s room, or fail if it has none',
    );
    return '';
  }
  return value;
}
