import 'package:cc_domain/core/domain/events/pr_events.dart'
    show ExternalPrDetected;
import 'package:cc_domain/features/meetings/domain/services/meeting_outcome.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_definition.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_input.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_node_config.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_step_definition.dart';
import 'package:cc_domain/features/pipelines/domain/entities/step_kind.dart';
import 'package:cc_domain/features/pipelines/domain/entities/step_trigger.dart';
import 'package:cc_domain/features/pr_review/domain/prompts/review_briefs.dart';
import 'package:cc_domain/features/pr_review/domain/services/finding_thread_replies.dart'
    show kReviewFindingRepliesStateKey;
import 'package:cc_domain/features/pr_review/domain/value_objects/review_level.dart'
    show kReviewLevelStateKey;
import 'package:cc_domain/features/teams/domain/entities/team.dart' show Team;

part 'index_code_pipeline_seed.dart';
part 'meeting_summary_pipeline_seed.dart';
part 'pr_review_pipeline_seed.dart';

/// Body-key constants for built-in nodes.
class BuiltInBodyKeys {
  /// No-op body for a [StepKind.trigger] start node. It does no work — it
  /// completes immediately so the engine fans out to that start's listeners.
  /// What actually *starts* the run (manual / event / schedule) is tracked
  /// as `PipelineTrigger` rows, one per trigger graph node.
  static const String trigger = 'pipeline.trigger';

  /// Generic agentless bash-script node. Substitutes `{{key}}` placeholders
  /// in `config.script`, runs the result with `bash -c`, captures stdout,
  /// and writes it to `outputKey`. Used by the seeded "Clone PR branch"
  /// step so we don't burn agent tokens on plain git operations.
  static const String bashScript = 'pipeline.bashScript';

  /// Generic prompt-and-dispatch node. Used by reviewers, consolidation,
  /// and any user-authored "custom" node.
  static const String promptAgent = 'conversation.promptAgent';

  /// Opens the ONE visible conversation a run's agent steps share, up front,
  /// and writes its id to [kPipelineSpaceStateKey]. Every agent-bearing
  /// built-in starts with it: without it each agent step minted its own HIDDEN
  /// room, so a fan-out cloned the same repo once per branch and none of the
  /// resulting conversations appeared in the sidebar. The node states its
  /// scope — exactly which repos the room checks out, exactly which agents it
  /// opens with. See `registerCreateSpaceBody`.
  static const String createSpace = 'messaging.createSpace';

  /// Posts a comment on the PR from the server, as a review with the
  /// `COMMENT` event: the step's [kPrCommentMessageKey] template when it sets
  /// one, otherwise the consolidated findings. It is the only way a pipeline
  /// writes to a pull request — shell steps and agent sandboxes hold read-only
  /// forge tokens.
  static const String prReviewComment = 'prReview.comment';

  /// Deterministically finalizes the review: gathers every `review_node` in
  /// the review space, classifies peer consensus, computes the verdict and
  /// posts the `review_summary` the PR's review tab renders — moving the
  /// association to `awaiting_approval` so the human can publish.
  ///
  /// A STEP rather than an instruction in the consolidating agent's prompt:
  /// the verdict is what decides whether a change ships, and a prompt is a
  /// request, not a guarantee. Publishing to GitHub is deliberately NOT part
  /// of it — that stays the human's press. See `registerPrReviewBodies`.
  static const String prReviewFinalize = 'prReview.finalize';

  /// Prepares the PR review context before specialist reviewers fan out:
  /// computes cohorts & deterministic axes, loads `REVIEW.md` + path-scoped
  /// guidelines, resolves incremental diff scope vs prior snapshots, builds a
  /// compact context pack, runs deterministic static diff rules, and computes
  /// path-aware specialist routing levels. See `registerPrReviewBodies`.
  static const String prReviewPrepareContext = 'prReview.prepareContext';

  /// Lists every open finding in the review space, with its id, once the
  /// reviewers are done: what the verifier checks. A step, because the
  /// findings are filed in each reviewer's own stream and no tool a
  /// review-mode agent holds reads across them; a verifier told to "read the
  /// findings" saw one stream at best and passed the rest unread. See
  /// `registerPrReviewBodies`.
  static const String prReviewCollectFindings = 'prReview.collectFindings';

  /// Reads what each reviewer opened and filed once the first reviewers are
  /// done, and briefs the gap review: what was found, which changed files no
  /// reviewer read and which have no finding. Also decides whether the gap
  /// review runs ([kGapReviewLevelStateKey]). A step, because a reviewer
  /// cannot see another reviewer's stream. See `registerPrReviewBodies`.
  static const String prReviewCoverage = 'prReview.coverage';

  /// Lists the critical and major findings an agent dismissed in this pass,
  /// for the second check, and decides whether it runs
  /// ([kRecheckReviewLevelStateKey]). See `registerPrReviewBodies`.
  static const String prReviewCollectDismissed = 'prReview.collectDismissed';

  /// The named conversation the `pr_review` pipeline's consolidate step runs
  /// in — one stream beside each reviewer's, holding the walkthrough artifact
  /// and the finalizer's `review_summary`. Shared with `finalizeReviewFn`
  /// (cc_server_core), which resolves the stream by this title to post the
  /// summary where the report lives rather than minting a standing
  /// conversation the space would otherwise never have.
  static const String reviewConsolidateConversationTitle =
      'Consolidate findings';

  /// Posts a message to a messaging space via MessagingPort.
  static const String messagingPostSpace = 'messaging.postSpace';

  /// Emits an explicit user-facing notification when the step finishes.
  static const String notify = 'pipeline.notify';

  /// Conditional / switch routing node. Evaluates a comparison or a switch on
  /// a state key and returns a router key (`StepResult.route`). Edges out of
  /// the node carry a `routeKey` that must match.
  static const String condition = 'pipeline.condition';

  /// Dispatches a whole [Team] (all members in parallel, or via a leader)
  /// instead of a single agent, suspending until the members' tasks finish.
  static const String teamDispatch = 'team.dispatch';

  /// Human / agent approval gate. Suspends until an approver completes the
  /// approval task (via the `approve_step` / `reject_step` MCP tools).
  static const String humanGate = 'human.gate';

  /// Removes stale isolated worktrees. With a `ticket_id` or PR
  /// (`repo_full_name` + `pr_number`) in the trigger payload it tears down that
  /// unit; on a manual run or the scheduled sweep it reaps every orphaned
  /// worktree in the workspace. See `registerCleanupReposBody`.
  static const String cleanupRepos = 'repos.cleanup';

  /// Takes a consistent snapshot of the current workspace database.
  static const String backupWorkspace = 'backup.workspace';

  /// Removes old snapshots of the current workspace only.
  static const String deleteOldBackups = 'backup.deleteOlderThan';

  /// Map / fan-out: runs an agent task per item in a state collection.
  static const String forEach = 'flow.forEach';

  /// Runs another pipeline as a nested sub-step.
  static const String callFlow = 'flow.callPipeline';

  /// Background code indexer (tree-sitter → code graph). Walks a repo, extracts
  /// symbols + edges and ingests them. Triggered by `RepoAdded`.
  static const String indexCode = 'code.index';

  /// Skills antivirus analysis (PRD 23 §2/§6): re-scans installed skills'
  /// on-disk bytes and enforces quarantines. Triggered by `SkillUpdated`
  /// (gated writes + the skills dir watcher) and manually.
  static const String skillAnalysis = 'skills.analyze';

  /// Deterministic meeting-summary persist bodies. They read the agent step's
  /// structured `meetingOutcome` payload and write each part to its own table —
  /// so action items / decisions are reliable rows, never scraped from the notes
  /// markdown. See `registerMeetingBodies`.
  static const String meetingSaveNotes = 'meeting.saveNotes';

  /// Writes the meeting's action items from the agent's structured output.
  static const String meetingAddActionItems = 'meeting.addActionItems';

  /// Writes the meeting's decisions from the agent's structured output.
  static const String meetingAddDecisions = 'meeting.addDecisions';

  /// Offline speaker diarization. Reads the meeting's retained audio, clusters
  /// it into individual speakers (`Person 1`, `Person 2`, …), relabels the
  /// transcript segments and rewrites the `transcript` state so the downstream
  /// summarize step sees per-speaker context. Also emits the raw speaker spans
  /// (`diarizationSpans`) for the parallel [meetingUpdateTranscript] step.
  /// No-op (passes the transcript through unchanged) when no audio was retained
  /// or the models aren't installed. See `registerMeetingBodies`.
  static const String meetingDiarize = 'meeting.diarize';

  /// Reads what a meeting's recording left behind and writes it to state for
  /// the gates of `meeting_summary` to route on: `meeting_has_audio`,
  /// `meeting_can_diarize` and `meeting_voice_profiles`. Changes nothing.
  static const String meetingInspect = 'meeting.inspect';

  /// Cross-meeting speaker recognition: matches each diarized speaker's
  /// WeSpeaker embedding against the workspace's saved voice profiles and
  /// auto-applies a confidently-matched profile's name (a weaker match is left
  /// for the rename UI to suggest). Runs between [meetingDiarize] and the
  /// summarize fan-out so auto-applied names appear in the summary transcript.
  /// No-op when there are no profiles / no embeddings. See
  /// `registerMeetingBodies`.
  static const String meetingIdentifySpeakers = 'meeting.identifySpeakers';

  /// Re-separates the meeting's transcript from the diarization result, in
  /// PARALLEL with the summarize step: it applies the `Person N` labels and
  /// merges the choppy per-window fragments into coherent per-speaker turns,
  /// then persists the cleaned transcript. Reads `diarizationSpans` (produced by
  /// [meetingDiarize]); a no-op when diarization produced nothing. See
  /// `registerMeetingBodies`.
  static const String meetingUpdateTranscript = 'meeting.updateTranscript';

  /// Assembles the meeting's mixed playback track (`mixed.wav`) from the
  /// retained per-channel WAVs during processing, so audio playback is ready the
  /// moment the meeting opens instead of being mixed lazily on the UI thread.
  /// No-op when no audio was retained. See `registerMeetingBodies`.
  static const String meetingAssemblePlayback = 'meeting.assemblePlayback';

  /// Orchestration join: at the end of the work DAG, writes failure sentinels
  /// for any sub-ticket that produced no output and flips the orchestration to
  /// `synthesizing`. Keeps downstream `{{out_<key>}}` placeholders resolvable.
  static const String orchestrationMarkPhase = 'orchestration.markPhase';

  /// Orchestration deliverable persist: writes the synthesis output to the
  /// parent ticket, completes it, posts the deliverable and marks the
  /// orchestration `completed`.
  static const String orchestrationPersistDeliverable =
      'orchestration.persistDeliverable';

  /// Orchestration partial-approval gate (PRD 17 §4): completes immediately
  /// when the step's node key is in the orchestration's approved set, else
  /// suspends until a later approval resumes it. Exempt from the suspended
  /// liveness backstop — waiting days for an explicit approval is its job.
  static const String orchestrationAwaitApproval =
      'orchestration.awaitApproval';
}

/// The `extras` key of a [BuiltInBodyKeys.prReviewComment] step holding the
/// comment to post; `{{key}}` values render escaped (raw: the run's PR, a
/// valid `author`, `consolidated_findings`). Without it: the findings.
const String kPrCommentMessageKey = 'message';

/// Agent IDs the built-in `pr_review` pipeline references. These are the
/// UUIDs of the workspace's seeded specialist agents (qa / architect /
/// engineer / librarian).
class BuiltInAgentIds {
  /// Creates a [BuiltInAgentIds].
  const BuiltInAgentIds({
    required this.qa,
    required this.architect,
    required this.engineer,
    required this.librarian,
    required this.ceo,
    String? coder,
  }) : coder = coder ?? engineer;

  /// QA reviewer agent id.
  final String qa;

  /// Architecture reviewer agent id.
  final String architect;

  /// Engineer agent id (used as the consolidator).
  final String engineer;

  /// Librarian agent id.
  final String librarian;

  /// CEO agent id (used as the consolidator).
  final String ceo;

  /// Coder agent id used by `ticket_to_pr` / `ci_autofix` to write code.
  /// Defaults to [engineer] when not separately seeded.
  final String coder;
}

/// Identifiers of the `index_code` pipeline, named once because three surfaces
/// outside the pipeline itself address it: the repo index button starts it, the
/// progress reader looks for its `index` node's snapshot and the code-graph
/// watcher publishes its background reindexes as runs of it.
class IndexCodePipeline {
  /// The pipeline id (`pipeline_runs.pipeline_id`).
  static const String id = 'index_code';

  /// The mandatory entry node every pipeline gets from `_triggerFirst`.
  static const String triggerStepId = 'trigger';

  /// The node that runs the indexer.
  static const String indexStepId = 'index';

  /// The run input that asks for the architecture analysis after the index.
  ///
  /// Only the first index of a repository (its `RepoAdded` run) says yes on its
  /// own; a re-index from the repo row, a manual run that leaves the toggle
  /// off and every watcher reindex index the code and stop.
  static const String analyzeInputKey = 'analyze_architecture';

  /// The router that reads [analyzeInputKey] and gates the analysis branch.
  /// Present only in the librarian-bearing form of the pipeline.
  static const String analyzeGateStepId = 'if_analyze';

  /// The branch [analyzeGateStepId] takes when the analysis is not asked for.
  static const String analyzeGateSkipRoute = 'false';

  /// `triggerEventType` of a run published by the code-graph watcher rather
  /// than started by the engine.
  ///
  /// Not a `DomainEvent` type name (the watcher is driven by filesystem events,
  /// which never reach the bus) — it is a marker and the startup reconciler
  /// keys off it to close out rows left behind by a crash instead of letting the
  /// engine try to resume work it never owned.
  static const String watchTriggerEventType = 'CodeGraphWatch';
}

/// The dedup key a MANUAL run of [pipelineId] with [inputs] starts with, or
/// null when manual runs of it don't dedupe.
///
/// Pipelines whose event trigger dedupes by a resource id use the same key for
/// a manual launch, so a person clicking "run" can't race the event-triggered
/// run for the same resource. Today that is `index_code`, deduped by repo
/// (its `RepoAdded` trigger's dedup key is the repo id).
String? pipelineManualRunDedupKey(
  String pipelineId,
  Map<String, dynamic> inputs,
) => switch (pipelineId) {
  IndexCodePipeline.id => switch (inputs['repo_id']) {
    final String repoId when repoId.isNotEmpty => repoId,
    _ => null,
  },
  _ => null,
};

/// Identifiers of the `skill_analysis` pipeline (the skills antivirus as a
/// pipeline). Named once because three surfaces outside the pipeline itself
/// address it: the seeder, the projection reporter and the boot reconciler.
class SkillAnalysisPipeline {
  /// The pipeline id (`pipeline_runs.pipeline_id`).
  static const String id = 'skill_analysis';

  /// The mandatory entry node every pipeline gets from `_triggerFirst`.
  static const String triggerStepId = 'trigger';

  /// The node that runs the analysis body.
  static const String scanStepId = 'scan';

  /// `triggerEventType` markers for runs published by the projection reporter
  /// (the settings UI's synchronous scan ops) rather than started by the
  /// engine. Like [IndexCodePipeline.watchTriggerEventType], these are
  /// markers, not `DomainEvent` type names. The reporter's rows also carry
  /// `PipelineRun.isProjection`, which is what keeps them out of the
  /// pipeline's `maxParallelRuns` accounting and what its boot reaper checks.
  static const String manualProjectionTriggerEventType = 'SkillAnalysisManual';
  static const String updateProjectionTriggerEventType = 'SkillAnalysisUpdate';
}

// Shared input field builders for the built-in manual-run pipelines. These are
// seed defaults (data layer, no BuildContext) so the English labels/help are
// hardcoded — same convention as the built-in agent/prompt copy in this file.

PipelineInput _repoFullNameInput() => PipelineInput(
  key: 'repo_full_name',
  label: 'Repository',
  type: PipelineInputType.repo,
  required: true,
  helpText: 'Pick a repository in this workspace.',
);

PipelineInput _prNumberInput() => PipelineInput(
  key: 'pr_number',
  label: 'PR number',
  type: PipelineInputType.number,
  required: true,
  placeholder: '123',
);

/// The state key the [BuiltInBodyKeys.createSpace] node writes and every agent
/// step downstream names as its room.
///
/// Deliberately NOT `spaceId`: `pr_digest` takes an operator-chosen `spaceId`
/// as a manual-run input (the room the digest is posted to), and a run's own
/// working conversation is a different thing.
const String kPipelineSpaceStateKey = 'pipeline_space_id';

/// The state key the [BuiltInBodyKeys.createSpace] node writes when — and only
/// when — it was asked to open a conversation as well as a room
/// (`extras['createConversation']`).
///
/// A space and a conversation are two different things: the space owns the
/// checkout, the roster and the provisioning, and its conversations are flat
/// streams inside it. The node opens the room by default and leaves the streams
/// to the steps that actually write into them, so nothing is minted for a run
/// whose agents each open their own.
const String kPipelineConversationStateKey = 'pipeline_conversation_id';

/// The state key the [BuiltInBodyKeys.createSpace] node writes its mode under
/// (`Mode.name`): the mode the streams this run opens in its room work under,
/// unless the step that opens one states its own (`extras['mode']`).
const String kPipelineSpaceModeStateKey = 'pipeline_space_mode';

/// The id of the space node every agent-bearing built-in opens with.
const String _spaceStepId = 'space';

/// Entry node that opens the run's one space (+ checkout).
///
/// [repoIds] exact scope (`[]` = none). [agentIds] always-on roster.
/// [pr] → PR room at head. [awaitReady] → `repoLocalPath`. [after] (and the
/// router branch [afterRouteKey]) when the room opens behind a gate. [conversationTitle] → first stream /
/// [kPipelineConversationStateKey]. [spaceName] names the room (not [label]);
/// omit on `pr: true`.
PipelineStepDefinition _spaceStep({
  required String label,
  required List<String> agentIds,
  String? spaceName,
  List<String> repoIds = const [],
  String? mode,
  bool pr = false,
  bool awaitReady = false,
  String? conversationTitle,
  List<String> after = const [],
  String? afterRouteKey,
  double x = 0,
  double y = 0,
}) {
  return PipelineStepDefinition(
    id: _spaceStepId,
    kind: StepKind.listen,
    bodyKey: BuiltInBodyKeys.createSpace,
    triggers: after.isEmpty
        ? const []
        : [
            StepTrigger(
              sourceStepIds: List.unmodifiable(after),
              routeKey: afterRouteKey,
            ),
          ],
    config: PipelineNodeConfig(
      label: label,
      repoIds: repoIds,
      outputKey: kPipelineSpaceStateKey,
      extras: {
        // Deduped: `BuiltInAgentIds.coder` falls back to the engineer when no
        // dedicated coder is seeded, so a pipeline naming both would otherwise
        // store the same id twice.
        'agentIds': agentIds.toSet().toList(),
        if (spaceName case final String name) 'spaceName': name,
        if (mode case final String value) 'mode': value,
        if (pr) 'pr': true,
        if (awaitReady) 'awaitReady': true,
        if (conversationTitle case final String title) ...{
          'createConversation': true,
          'conversationTitle': title,
        },
      },
    ),
    x: x,
    y: y,
  );
}

/// The `extras` an agent step carries to work in the run's shared room under
/// its own named stream, instead of minting a hidden conversation of its own.
///
/// A step that names the room must also name its stream: without a title it
/// writes into the space's standing conversation, and a fan-out of steps would
/// then interleave every agent's turn into one thread.
Map<String, dynamic> _inRunSpace(String conversationTitle) => {
  'spaceId': '{{$kPipelineSpaceStateKey}}',
  'conversationTitle': conversationTitle,
};

/// An "if" node: a router that takes its `true` branch when [predicate]
/// holds and its `false` branch otherwise.
///
/// What a pipeline uses instead of telling an agent "if there is nothing to
/// do, say so": the branch that has no work is SKIPPED, costs nothing and
/// reads as skipped in the run. A terminal behind a gated branch lists the
/// gate itself among its sources, so a run that takes the other branch still
/// ends.
PipelineStepDefinition _ifStep({
  required String id,
  required String label,
  required Map<String, dynamic> predicate,
  required List<String> after,
  String? afterRouteKey,
  List<String> inputKeys = const [],
  double x = 0,
  double y = 0,
}) {
  return PipelineStepDefinition(
    id: id,
    kind: StepKind.router,
    bodyKey: BuiltInBodyKeys.condition,
    triggers: after.isEmpty
        ? const []
        : [
            StepTrigger(
              sourceStepIds: List.unmodifiable(after),
              routeKey: afterRouteKey,
            ),
          ],
    config: PipelineNodeConfig(
      label: label,
      inputKeys: inputKeys,
      extras: {'predicate': predicate},
    ),
    x: x,
    y: y,
  );
}

/// A comparison leaf for [_ifStep]: `state[key] <op> right`.
Map<String, dynamic> _when(String key, String op, [Object? right]) => {
  'type': 'comparison',
  'left': key,
  'op': op,
  'right': ?right,
};

/// Rewires [step] to fire from the space node — used on each pipeline's former
/// entry step, so the space (and its clone) is opened before anything else runs.
PipelineStepDefinition _afterSpace(PipelineStepDefinition step) {
  return PipelineStepDefinition(
    id: step.id,
    kind: step.kind,
    bodyKey: step.bodyKey,
    triggers: const [
      StepTrigger(sourceStepIds: [_spaceStepId]),
    ],
    waitForStepIds: step.waitForStepIds,
    config: step.config,
    x: step.x,
    y: step.y,
  );
}

/// Seeds for the workspace identified by [workspaceId]. Returns one
/// [PipelineDefinition] per built-in pipeline, each rewritten so it begins
/// with the mandatory [StepKind.trigger] entry node (see [_triggerFirst]).
List<PipelineDefinition> builtInPipelineSeeds({
  required String workspaceId,
  required BuiltInAgentIds agentIds,
}) {
  return [
    _prReviewSeed(workspaceId: workspaceId, agentIds: agentIds),
    _externalPrWelcomeSeed(workspaceId: workspaceId),
    _repoCleanupSeed(workspaceId: workspaceId),
    _crossReviewSeed(workspaceId: workspaceId, agentIds: agentIds),
    _ticketToPrSeed(workspaceId: workspaceId, agentIds: agentIds),
    _prTriageSeed(workspaceId: workspaceId, agentIds: agentIds),
    _preMergeGateSeed(workspaceId: workspaceId, agentIds: agentIds),
    _releaseNotesSeed(workspaceId: workspaceId, agentIds: agentIds),
    _depAuditSeed(workspaceId: workspaceId, agentIds: agentIds),
    _prDigestSeed(workspaceId: workspaceId, agentIds: agentIds),
    _indexCodeSeed(
      workspaceId: workspaceId,
      librarianAgentId: agentIds.librarian,
    ),
    _meetingSummarySeed(workspaceId: workspaceId, agentIds: agentIds),
  ].map(_triggerFirst).toList();
}

/// Weekly, agentless workspace snapshot and retention. The dependency edge is
/// intentional: an unsuccessful snapshot must never remove an older recovery
/// point.
PipelineDefinition workspaceBackupPipeline(String workspaceId) =>
    _triggerFirst(_workspaceBackupSeed(workspaceId: workspaceId));

PipelineDefinition _workspaceBackupSeed({required String workspaceId}) {
  const backupId = 'backup';
  const deleteId = 'delete_old_backups';
  return PipelineDefinition(
    pipelineId: 'workspace_backup',
    workspaceId: workspaceId,
    name: 'Workspace backup',
    description:
        'Backs up this workspace every week and removes only its backups '
        'older than the configured retention period.',
    isBuiltIn: true,
    maxParallelRuns: 1,
    steps: [
      PipelineStepDefinition(
        id: backupId,
        kind: StepKind.listen,
        bodyKey: BuiltInBodyKeys.backupWorkspace,
        config: const PipelineNodeConfig(
          label: 'Back up workspace',
          outputKey: 'backup_path',
          extras: {'idempotent': false},
        ),
        x: 0,
        y: 0,
      ),
      PipelineStepDefinition(
        id: deleteId,
        kind: StepKind.listen,
        bodyKey: BuiltInBodyKeys.deleteOldBackups,
        triggers: [
          const StepTrigger(sourceStepIds: [backupId]),
        ],
        config: const PipelineNodeConfig(
          label: 'Delete backups older than',
          outputKey: 'deleted_backups',
          extras: {'retentionDays': 30, 'idempotent': false},
        ),
        x: 280,
        y: 0,
      ),
      PipelineStepDefinition(
        id: 'delete_old_backups_terminal',
        kind: StepKind.terminal,
        bodyKey: '_terminal_delete_old_backups',
        triggers: [
          const StepTrigger(sourceStepIds: [deleteId]),
        ],
      ),
    ],
  );
}

/// Rewrites [def] so it begins with the mandatory [StepKind.trigger] entry
/// node. The seed's own entry work-node — the first non-terminal step authored
/// with no inbound edges — is rewired to fire from the trigger and the trigger
/// node is prepended just to its left. What actually *starts* a run (manual /
/// event / schedule) is tracked separately as `PipelineTrigger` rows, seeded
/// alongside the pipeline.
PipelineDefinition _triggerFirst(PipelineDefinition def) {
  const triggerId = 'trigger';
  final entry = def.steps.firstWhere(
    (s) => s.kind != StepKind.terminal && s.triggers.isEmpty,
  );
  final triggerNode = PipelineStepDefinition(
    id: triggerId,
    kind: StepKind.trigger,
    bodyKey: BuiltInBodyKeys.trigger,
    config: const PipelineNodeConfig(label: 'Trigger'),
    x: (entry.x ?? 0) - 280,
    y: entry.y ?? 0,
  );
  final rewired = def.steps.map((s) {
    if (s.id != entry.id) {
      return s;
    }
    return PipelineStepDefinition(
      id: s.id,
      kind: s.kind,
      bodyKey: s.bodyKey,
      triggers: const [
        StepTrigger(sourceStepIds: [triggerId]),
      ],
      waitForStepIds: s.waitForStepIds,
      config: s.config,
      x: s.x,
      y: s.y,
    );
  });
  return def.copyWith(steps: List.unmodifiable([triggerNode, ...rewired]));
}

// Tier 0 — External PR welcome bot

/// Triggered by [ExternalPrDetected]. Greets the external contributor with
/// a boilerplate welcome comment and a link to contributing docs.
///
/// The server posts it (`prReview.comment` with a message): a shell step's
/// forge token only reads, so `gh pr comment` from a script cannot.
PipelineDefinition _externalPrWelcomeSeed({required String workspaceId}) {
  const greetId = 'greet';
  final steps = <PipelineStepDefinition>[
    PipelineStepDefinition(
      id: greetId,
      kind: StepKind.listen,
      bodyKey: BuiltInBodyKeys.prReviewComment,
      config: const PipelineNodeConfig(
        label: 'Post welcome comment',
        inputKeys: [
          'repo_full_name',
          'repo_owner',
          'repo_name',
          'pr_number',
          'author',
        ],
        extras: {
          kPrCommentMessageKey:
              '👋 Thanks for the PR, @{{author}}! A reviewer will take a look '
              'shortly. In the meantime, please check our [contributing '
              'guide](https://github.com/{{repo_owner}}/{{repo_name}}/blob/'
              'main/CONTRIBUTING.md).',
        },
      ),
      x: 0,
      y: 0,
    ),
    PipelineStepDefinition(
      id: '$greetId\$terminal',
      kind: StepKind.terminal,
      bodyKey: '_terminal_$greetId',
      triggers: const [
        StepTrigger(sourceStepIds: [greetId]),
      ],
    ),
  ];

  return PipelineDefinition(
    pipelineId: 'external_pr_welcome',
    workspaceId: workspaceId,
    name: 'External PR welcome',
    description:
        'Greets external contributors with a welcome comment linking to '
        'contributing docs. Fires automatically on ExternalPrDetected.',
    isBuiltIn: true,
    isEnabled: false,
    steps: List.unmodifiable(steps),
  );
}

// Tier 0 / Tier 1 — Stale worktree cleanup

/// Removes stale isolated worktrees via the deterministic `repos.cleanup`
/// body. The body picks its mode from the trigger payload: a `space_id` (a
/// deleted space) tears down that space, while a manual run or the daily
/// schedule sweeps the workspace. Finished tickets and PRs are released
/// in-process by `WorktreeGcListener`, not by a run of this pipeline.
///
/// The sweep reclaims three things, not just the first: worktrees whose
/// directory has vanished, worktrees whose SPACE no longer exists (deleting a
/// conversation fires `SpaceDeleted` → release, but an event missed while the
/// server was down leaves an intact worktree nothing would ever reclaim) and
/// orphan conversation FOLDERS — the per-agent overlays and their token-bearing
/// `.mcp.json` — left behind by a deleted space.
///
/// Keeps the `pr_merged_cleanup` pipelineId so existing workspaces' trigger
/// rows are preserved on re-seed; only the display name/behaviour broadened.
PipelineDefinition _repoCleanupSeed({required String workspaceId}) {
  const cleanupId = 'cleanup';
  final steps = <PipelineStepDefinition>[
    PipelineStepDefinition(
      id: cleanupId,
      kind: StepKind.listen,
      bodyKey: BuiltInBodyKeys.cleanupRepos,
      config: const PipelineNodeConfig(
        label: 'Remove stale repositories',
        outputKey: 'cleanup_result',
        // Destructive and non-reversible: never auto-re-run on crash resume.
        extras: {'idempotent': false},
      ),
      x: 0,
      y: 0,
    ),
    PipelineStepDefinition(
      id: '$cleanupId\$terminal',
      kind: StepKind.terminal,
      bodyKey: '_terminal_$cleanupId',
      triggers: const [
        StepTrigger(sourceStepIds: [cleanupId]),
      ],
    ),
  ];

  return PipelineDefinition(
    pipelineId: 'pr_merged_cleanup',
    workspaceId: workspaceId,
    name: 'Stale worktree cleanup',
    description:
        'Removes stale isolated worktrees. Fires when a space is deleted '
        '(cleans up that space), or on a manual run / daily schedule — the '
        'sweep reclaims worktrees and folders belonging to deleted '
        'conversations, including ones whose cleanup event was missed while '
        'the server was down.',
    isBuiltIn: true,
    steps: List.unmodifiable(steps),
  );
}

// Tier 0 — Cross-reviewer second opinion (manual run)

/// Manual-run pipeline. Same fan-out/join pattern as PR review but with
/// a different specialist mix: security, performance, accessibility.
/// Takes a PR number as state input. Reuses promptAgent for reviewers
/// and prReview.comment for the final post.
PipelineDefinition _crossReviewSeed({
  required String workspaceId,
  required BuiltInAgentIds agentIds,
}) {
  const securityId = 'security_review';
  const perfId = 'perf_review';
  const a11yId = 'a11y_review';
  const consolidateId = 'consolidate';
  const commentId = 'comment';

  PipelineStepDefinition specialist({
    required String stepId,
    required String agentId,
    required String label,
    required String prompt,
    required double y,
  }) {
    return PipelineStepDefinition(
      id: stepId,
      kind: StepKind.listen,
      bodyKey: BuiltInBodyKeys.promptAgent,
      triggers: const [
        StepTrigger(sourceStepIds: [_spaceStepId]),
      ],
      config: PipelineNodeConfig(
        agentId: agentId,
        inputKeys: const [
          'repo_local_path',
          'pr_title',
          'pr_number',
          'repo_full_name',
        ],
        // Every specialist works in the run's ONE room, each in its own named
        // stream: the PR checkout belongs to the space, so a three-way fan-out
        // materializes it once instead of three times.
        extras: _inRunSpace(label),
        outputKey: '${stepId}_findings',
        label: label,
        prompt: prompt,
      ),
      x: 280,
      y: y,
    );
  }

  final steps = <PipelineStepDefinition>[
    // The PR's room owns a copy-on-write copy of the linked checkout, scrubbed
    // and switched to the PR head. `awaitReady` publishes that worktree as
    // `repoLocalPath`, which is the key every prompt below reads.
    _spaceStep(
      label: 'Cross-review #{{pr_number}}',
      agentIds: [
        agentIds.architect,
        agentIds.engineer,
        agentIds.librarian,
        agentIds.ceo,
      ],
      pr: true,
      awaitReady: true,
      x: 0,
      y: 120,
    ),
    specialist(
      stepId: securityId,
      agentId: agentIds.architect,
      label: 'Security review',
      prompt:
          'You are a security reviewer. The PR branch is checked out at '
          '`{{repo_local_path}}`. PR #{{pr_number}} — {{pr_title}}.\n\n'
          'Focus on:\n'
          '- injection vectors (shell, SQL, path traversal)\n'
          '- credential exposure or hardcoded secrets\n'
          '- dependency changes (check pubspec.lock / Cargo.lock / '
          'package-lock.json)\n'
          '- input validation gaps\n\n'
          'Return findings as a bulleted list with `path:line` references.',
      y: 0,
    ),
    specialist(
      stepId: perfId,
      agentId: agentIds.engineer,
      label: 'Performance review',
      prompt:
          'You are a performance reviewer. The PR branch is checked out at '
          '`{{repo_local_path}}`. PR #{{pr_number}} — {{pr_title}}.\n\n'
          'Focus on:\n'
          '- unnecessary allocations in hot paths\n'
          '- synchronous I/O on the UI thread\n'
          '- missing caching or memoization opportunities\n'
          '- N+1 database queries\n'
          '- large widget rebuilds without const constructors\n\n'
          'Return findings as a bulleted list with `path:line` references.',
      y: 120,
    ),
    specialist(
      stepId: a11yId,
      agentId: agentIds.librarian,
      label: 'Accessibility review',
      prompt:
          'You are an accessibility reviewer. The PR branch is checked out '
          'at `{{repo_local_path}}`. PR #{{pr_number}} — {{pr_title}}.\n\n'
          'Focus on:\n'
          '- missing Semantics widgets\n'
          '- insufficient color contrast\n'
          '- touch target sizes under 48px\n'
          '- images without alt text or labels\n'
          '- keyboard navigation gaps\n\n'
          'Return findings as a bulleted list with `path:line` references.',
      y: 240,
    ),
    PipelineStepDefinition(
      id: consolidateId,
      kind: StepKind.join,
      bodyKey: BuiltInBodyKeys.promptAgent,
      triggers: const [
        StepTrigger(sourceStepIds: [securityId, perfId, a11yId]),
      ],
      waitForStepIds: const [securityId, perfId, a11yId],
      config: PipelineNodeConfig(
        agentId: agentIds.ceo,
        inputKeys: const [
          'security_review_findings',
          'perf_review_findings',
          'a11y_review_findings',
          'pr_title',
          'pr_number',
        ],
        extras: _inRunSpace('Consolidate findings'),
        outputKey: 'consolidated_findings',
        label: 'Consolidate findings',
        prompt:
            'You are the lead reviewer. Consolidate the specialist findings '
            'into a single well-structured report for PR #{{pr_number}} — '
            '{{pr_title}}.\n\n'
            '## Security\n{{security_review_findings}}\n\n'
            '## Performance\n{{perf_review_findings}}\n\n'
            '## Accessibility\n{{a11y_review_findings}}\n\n'
            'Merge findings that point to the same defect or adjacent lines in '
            'the same file into ONE entry — keep the highest severity and '
            'combine distinct context rather than listing the same issue '
            'twice. Group by file, order by severity. Output a '
            'GitHub-flavoured Markdown comment body.',
      ),
      x: 560,
      y: 120,
    ),
    PipelineStepDefinition(
      id: commentId,
      kind: StepKind.listen,
      bodyKey: BuiltInBodyKeys.prReviewComment,
      triggers: const [
        StepTrigger(sourceStepIds: [consolidateId]),
      ],
      config: const PipelineNodeConfig(
        inputKeys: ['consolidated_findings', 'pr_number', 'repo_full_name'],
        label: 'Post PR comment',
      ),
      x: 840,
      y: 120,
    ),
    PipelineStepDefinition(
      id: '$commentId\$terminal',
      kind: StepKind.terminal,
      bodyKey: '_terminal_$commentId',
      triggers: const [
        StepTrigger(sourceStepIds: [commentId]),
      ],
    ),
  ];

  return PipelineDefinition(
    pipelineId: 'cross_review',
    workspaceId: workspaceId,
    name: 'Cross-review (security / perf / a11y)',
    description:
        'Manual-run alternative to PR review with a security, performance, '
        'and accessibility focus. Takes repo_full_name + pr_number as input.',
    isBuiltIn: true,
    isEnabled: false,
    inputs: [_repoFullNameInput(), _prNumberInput(), _prTitleInput()],
    steps: List.unmodifiable(steps),
  );
}

// Tier 1 — Ticket → draft PR (the core "turn a work item into code" flow)

/// Clones the repo on a fresh branch, has a coder agent implement the ticket,
/// push it and open a draft PR (`open_pull_request`), runs a self-review in
/// parallel and posts the review as a PR comment from the server. Trigger
/// payload: repoFullName, ticketId, ticketTitle, ticketBody.
PipelineDefinition _ticketToPrSeed({
  required String workspaceId,
  required BuiltInAgentIds agentIds,
}) {
  const setupId = 'setup_branch';
  const implementId = 'implement';
  const findPrId = 'find_pr';
  const gateId = 'if_no_pr';
  const openPrId = 'open_pr';
  const reviewId = 'self_review';
  const commentId = 'comment';

  final steps = <PipelineStepDefinition>[
    // The coder's room owns a copy-on-write copy of the linked checkout, which
    // `awaitReady` publishes as `repoLocalPath` — no second full copy of the
    // repository downloaded per run beside the worktree the agent is already
    // going to work in.
    _spaceStep(
      label: 'Create space for ticket {{ticket_id}}',
      spaceName: 'Implement {{ticket_id}} · {{ticket_title}}',
      agentIds: [agentIds.coder, agentIds.engineer],
      repoIds: const ['{{repo_id}}'],
      awaitReady: true,
      y: 120,
    ),
    PipelineStepDefinition(
      id: setupId,
      kind: StepKind.listen,
      bodyKey: BuiltInBodyKeys.bashScript,
      triggers: const [
        StepTrigger(sourceStepIds: [_spaceStepId]),
      ],
      config: const PipelineNodeConfig(
        label: 'Fetch + switch branch',
        inputKeys: ['repo_local_path', 'ticket_id'],
        timeoutMs: 180000,
        // `git switch -c` fails if the branch already exists (a re-run, a
        // crash-resume), so fall back to switching onto it rather than failing
        // the step on work that is already done.
        script:
            'set -euo pipefail\n'
            'cd "{{repo_local_path}}"\n'
            'TICKET="{{ticket_id}}"\n'
            'git fetch --quiet origin || true\n'
            'git switch -c "agent/\$TICKET" 2>/dev/null '
            '|| git switch "agent/\$TICKET"\n'
            'echo "on \$(git rev-parse --abbrev-ref HEAD)"',
      ),
      x: 280,
      y: 120,
    ),
    PipelineStepDefinition(
      id: implementId,
      kind: StepKind.listen,
      bodyKey: BuiltInBodyKeys.promptAgent,
      triggers: const [
        StepTrigger(sourceStepIds: [setupId]),
      ],
      config: PipelineNodeConfig(
        agentId: agentIds.coder,
        label: 'Implement ticket',
        inputKeys: const [
          'repo_local_path',
          'ticket_id',
          'ticket_title',
          'ticket_body',
        ],
        // The room the `space` step opened holds the ticket's repo and both
        // agents; this node only names its own stream inside it.
        extras: _inRunSpace('Implement ticket'),
        outputKey: 'implement_summary',
        timeoutMs: 1800000,
        prompt:
            'You are a senior engineer. A working clone of the repo is at '
            '`{{repo_local_path}}` on branch `agent/{{ticket_id}}`.\n\n'
            'Implement this ticket:\n'
            '# {{ticket_title}}\n{{ticket_body}}\n\n'
            'Make the change, follow the repo conventions, run any obvious '
            'checks, then `git add -A && git commit` and push the branch: '
            '`git push -u origin agent/{{ticket_id}}`. Reply with a short '
            'summary of what you changed.',
      ),
      x: 560,
      y: 120,
    ),
    // A re-run of a ticket finds its pull request already open. Looking for
    // it is a step and the decision is a gate, so the second run pushes to
    // the same pull request instead of trusting an agent not to open another.
    PipelineStepDefinition(
      id: findPrId,
      kind: StepKind.listen,
      bodyKey: BuiltInBodyKeys.bashScript,
      triggers: const [
        StepTrigger(sourceStepIds: [implementId]),
      ],
      config: const PipelineNodeConfig(
        label: 'Look for an open pull request',
        inputKeys: ['repo_full_name', 'ticket_id'],
        // The same key `open_pr` writes: whichever of the two has the number
        // is the one the self-review is posted on.
        outputKey: 'pr_number',
        timeoutMs: 120000,
        script:
            'set -euo pipefail\n'
            'gh pr list --repo "{{repo_full_name}}" '
            '--head "agent/{{ticket_id}}" --state open --json number '
            "--jq '.[0].number // empty' 2>/dev/null || true",
      ),
      x: 840,
      y: 0,
    ),
    _ifStep(
      id: gateId,
      label: 'If no pull request is open yet',
      predicate: _when('pr_number', 'empty'),
      after: const [findPrId],
      inputKeys: const ['pr_number'],
      x: 1120,
    ),
    PipelineStepDefinition(
      id: openPrId,
      kind: StepKind.listen,
      bodyKey: BuiltInBodyKeys.promptAgent,
      triggers: const [
        StepTrigger(sourceStepIds: [gateId], routeKey: 'true'),
      ],
      // An agent step, not a shell script: a pipeline shell step's forge token
      // only reads. The agent's `git push` goes through the run gateway and
      // `open_pull_request` opens the PR on the server, on the requester's own
      // token. Both meet the workspace's push / open-PR rules.
      config: PipelineNodeConfig(
        agentId: agentIds.coder,
        label: 'Open draft PR',
        inputKeys: const ['repo_local_path', 'ticket_id', 'ticket_title'],
        extras: _inRunSpace('Open draft PR'),
        outputKey: 'pr_number',
        timeoutMs: 600000,
        prompt:
            'The change for ticket {{ticket_id}} ("{{ticket_title}}") is '
            'committed and pushed from `{{repo_local_path}}` on branch '
            '`agent/{{ticket_id}}`.\n\n'
            'Open a draft pull request with the `open_pull_request` tool: '
            'head `agent/{{ticket_id}}`, base the repository\'s default '
            'branch, title "{{ticket_title}}", body "Automated draft PR for '
            'ticket {{ticket_id}}.", draft true. Do not use `gh pr create`; it '
            'cannot open pull requests from the sandbox.\n\n'
            'Reply with ONLY the pull request number, digits only.',
      ),
      x: 1400,
      y: 0,
    ),
    PipelineStepDefinition(
      id: reviewId,
      kind: StepKind.listen,
      bodyKey: BuiltInBodyKeys.promptAgent,
      triggers: const [
        StepTrigger(sourceStepIds: [implementId]),
      ],
      config: PipelineNodeConfig(
        agentId: agentIds.engineer,
        label: 'Self review',
        inputKeys: const ['repo_local_path', 'ticket_title'],
        extras: _inRunSpace('Self review'),
        outputKey: 'consolidated_findings',
        timeoutMs: 900000,
        prompt:
            'You are a reviewer. The change for "{{ticket_title}}" is '
            'committed in the clone at `{{repo_local_path}}` on branch '
            '`agent/...`. Review the diff (`git diff main...HEAD`).\n\n'
            'Return a concise GitHub-flavoured Markdown review: correctness, '
            'missing tests and risks, with `path:line` references.',
      ),
      x: 840,
      y: 240,
    ),
    PipelineStepDefinition(
      id: commentId,
      kind: StepKind.join,
      bodyKey: BuiltInBodyKeys.prReviewComment,
      triggers: const [
        StepTrigger(sourceStepIds: [openPrId, reviewId]),
      ],
      waitForStepIds: const [openPrId, reviewId],
      config: const PipelineNodeConfig(
        label: 'Post self-review',
        inputKeys: ['consolidated_findings', 'pr_number', 'repo_full_name'],
      ),
      x: 1680,
      y: 120,
    ),
    PipelineStepDefinition(
      id: '$commentId\$terminal',
      kind: StepKind.terminal,
      bodyKey: '_terminal_$commentId',
      triggers: const [
        StepTrigger(sourceStepIds: [commentId]),
      ],
    ),
  ];

  return PipelineDefinition(
    pipelineId: 'ticket_to_pr',
    workspaceId: workspaceId,
    name: 'Ticket → draft PR',
    description:
        'Clones a fresh branch, has a coder agent implement the ticket and '
        'push it, opens a draft PR (open_pull_request) unless one is already '
        'open, self-reviews and posts the review. Provide repo_full_name, ticket_id, ticket_title, '
        'ticket_body.',
    isBuiltIn: true,
    isEnabled: false,
    inputs: [
      _repoFullNameInput(),
      PipelineInput(
        key: 'ticket_id',
        label: 'Ticket ID',
        required: true,
        placeholder: 'ENG-123',
        helpText: 'Used for the branch name (agent/<ticket_id>).',
      ),
      PipelineInput(key: 'ticket_title', label: 'Ticket title', required: true),
      PipelineInput(
        key: 'ticket_body',
        label: 'Ticket description',
        type: PipelineInputType.multiline,
        helpText: 'What the agent should implement.',
      ),
    ],
    steps: List.unmodifiable(steps),
  );
}

// Tier 1 — PR triage (router): classify, then route to a tailored reviewer

/// Classifies an incoming PR and routes to a tailored review depending on the
/// class, saving agent tokens on trivial PRs. Demonstrates the router.
PipelineDefinition _prTriageSeed({
  required String workspaceId,
  required BuiltInAgentIds agentIds,
}) {
  const classifyId = 'classify';
  const switchId = 'route';

  PipelineStepDefinition branchReview({
    required String stepId,
    required String routeKey,
    required String agentId,
    required String label,
    required String prompt,
    required double y,
  }) {
    return PipelineStepDefinition(
      id: stepId,
      kind: StepKind.listen,
      bodyKey: BuiltInBodyKeys.promptAgent,
      triggers: [
        StepTrigger(sourceStepIds: const [switchId], routeKey: routeKey),
      ],
      config: PipelineNodeConfig(
        agentId: agentId,
        label: label,
        inputKeys: const ['repo_local_path', 'pr_title', 'pr_number'],
        // The chosen branch's reviewer joins the run's room when it is
        // dispatched — which is why the space node seeds only the classifier,
        // the one agent every path runs.
        extras: _inRunSpace(label),
        outputKey: 'consolidated_findings',
        timeoutMs: 900000,
        prompt: prompt,
      ),
      x: 840,
      y: y,
    );
  }

  PipelineStepDefinition branchComment({
    required String stepId,
    required String sourceId,
    required double y,
  }) {
    return PipelineStepDefinition(
      id: stepId,
      kind: StepKind.listen,
      bodyKey: BuiltInBodyKeys.prReviewComment,
      triggers: [
        StepTrigger(sourceStepIds: [sourceId]),
      ],
      config: const PipelineNodeConfig(
        label: 'Post comment',
        inputKeys: ['consolidated_findings', 'pr_number', 'repo_full_name'],
      ),
      x: 1120,
      y: y,
    );
  }

  final steps = <PipelineStepDefinition>[
    // The PR's room, checked out at the PR head as a copy-on-write copy of the
    // linked checkout. See `_spaceStep`.
    _spaceStep(
      label: 'PR triage #{{pr_number}}',
      agentIds: [agentIds.qa],
      pr: true,
      awaitReady: true,
      x: 0,
      y: 120,
    ),
    PipelineStepDefinition(
      id: classifyId,
      kind: StepKind.listen,
      bodyKey: BuiltInBodyKeys.promptAgent,
      triggers: const [
        StepTrigger(sourceStepIds: [_spaceStepId]),
      ],
      config: PipelineNodeConfig(
        agentId: agentIds.qa,
        label: 'Classify PR',
        inputKeys: const ['repo_local_path', 'pr_title', 'pr_number'],
        extras: _inRunSpace('Classify PR'),
        outputKey: 'pr_class',
        timeoutMs: 300000,
        prompt:
            'The PR branch is checked out at `{{repo_local_path}}` '
            '(PR #{{pr_number}} — {{pr_title}}). Inspect the diff '
            '(`git diff main...HEAD --stat`).\n\n'
            'Classify the PR. Reply with EXACTLY ONE word:\n'
            '- `docs` if it only touches documentation / comments\n'
            '- `security` if it touches auth, crypto, dependencies, or '
            'network/credential handling\n'
            '- `standard` otherwise.',
      ),
      x: 280,
      y: 120,
    ),
    PipelineStepDefinition(
      id: switchId,
      kind: StepKind.router,
      bodyKey: BuiltInBodyKeys.condition,
      triggers: const [
        StepTrigger(sourceStepIds: [classifyId]),
      ],
      config: const PipelineNodeConfig(
        label: 'Route by class',
        inputKeys: ['pr_class'],
        extras: {
          'switchKey': 'pr_class',
          'cases': ['docs', 'security', 'standard'],
          'default': 'standard',
        },
      ),
      x: 560,
      y: 120,
    ),
    branchReview(
      stepId: 'docs_review',
      routeKey: 'docs',
      agentId: agentIds.librarian,
      label: 'Docs check',
      prompt:
          'Docs-only PR at `{{repo_local_path}}` (#{{pr_number}} — '
          '{{pr_title}}). Quickly check clarity, broken links and accuracy. '
          'Return a short GitHub-flavoured Markdown comment.',
      y: 0,
    ),
    branchReview(
      stepId: 'security_review',
      routeKey: 'security',
      agentId: agentIds.architect,
      label: 'Security review',
      prompt:
          'Security-sensitive PR at `{{repo_local_path}}` (#{{pr_number}} — '
          '{{pr_title}}). Focus on injection, secrets, dependency changes and '
          'input validation. Return findings as Markdown with `path:line`.',
      y: 120,
    ),
    branchReview(
      stepId: 'standard_review',
      routeKey: 'standard',
      agentId: agentIds.engineer,
      label: 'Standard review',
      prompt:
          'PR at `{{repo_local_path}}` (#{{pr_number}} — {{pr_title}}). '
          'Review correctness, tests and code quality. Return findings as '
          'Markdown with `path:line`.',
      y: 240,
    ),
    branchComment(stepId: 'docs_comment', sourceId: 'docs_review', y: 0),
    branchComment(
      stepId: 'security_comment',
      sourceId: 'security_review',
      y: 120,
    ),
    branchComment(
      stepId: 'standard_comment',
      sourceId: 'standard_review',
      y: 240,
    ),
    PipelineStepDefinition(
      id: 'triage\$terminal',
      kind: StepKind.terminal,
      bodyKey: '_terminal_triage',
      // ONE trigger listing every branch, not one trigger per branch: a
      // terminal is reached when its sources are all terminal (completed OR
      // skipped) and at least one genuinely completed, so the router's two
      // unchosen branches — which are skipped — still let the run finish.
      // This is also the only form persistence can represent (edges are
      // regrouped by target on load), so authoring it here keeps the seed
      // value-identical to the row a re-seed reads back.
      triggers: const [
        StepTrigger(
          sourceStepIds: [
            'docs_comment',
            'security_comment',
            'standard_comment',
          ],
        ),
      ],
    ),
  ];

  return PipelineDefinition(
    pipelineId: 'pr_triage',
    workspaceId: workspaceId,
    name: 'PR triage (router)',
    description:
        'Classifies a PR (docs / security / standard) and routes to a tailored '
        'review, saving tokens on trivial PRs. Provide repo_full_name + pr_number.',
    isBuiltIn: true,
    isEnabled: false,
    inputs: [_repoFullNameInput(), _prNumberInput(), _prTitleInput()],
    steps: List.unmodifiable(steps),
  );
}

// Tier 1 — Pre-merge approval gate (human-in-the-loop + router)

/// Reviews a PR, then pauses for a lead/CEO approval. Approve via the
/// `approve_step` MCP tool, reject via `reject_step`; either way the server
/// posts the decision on the PR (`prReview.comment`).
///
/// It never merges. No pipeline step merges as the bot: merging stays a
/// person's action on the PR page, so an approval marks the PR ready for them.
PipelineDefinition _preMergeGateSeed({
  required String workspaceId,
  required BuiltInAgentIds agentIds,
}) {
  const reviewId = 'review';
  const gateId = 'gate';
  const routeId = 'route';
  const readyId = 'notify_ready';
  const rejectId = 'notify_changes';

  final steps = <PipelineStepDefinition>[
    // The PR's room, checked out at the PR head as a copy-on-write copy of the
    // linked checkout. See `_spaceStep`.
    _spaceStep(
      label: 'Pre-merge gate #{{pr_number}}',
      agentIds: [agentIds.engineer, agentIds.ceo],
      pr: true,
      awaitReady: true,
      x: 0,
      y: 60,
    ),
    PipelineStepDefinition(
      id: reviewId,
      kind: StepKind.listen,
      bodyKey: BuiltInBodyKeys.promptAgent,
      triggers: const [
        StepTrigger(sourceStepIds: [_spaceStepId]),
      ],
      config: PipelineNodeConfig(
        agentId: agentIds.engineer,
        label: 'Review',
        inputKeys: const ['repo_local_path', 'pr_title', 'pr_number'],
        extras: _inRunSpace('Review'),
        outputKey: 'consolidated_findings',
        timeoutMs: 900000,
        prompt:
            'Review PR #{{pr_number}} — {{pr_title}} at `{{repo_local_path}}`. '
            'Summarize correctness and risk as Markdown.',
      ),
      x: 280,
      y: 60,
    ),
    PipelineStepDefinition(
      id: gateId,
      kind: StepKind.listen,
      bodyKey: BuiltInBodyKeys.humanGate,
      triggers: const [
        StepTrigger(sourceStepIds: [reviewId]),
      ],
      config: PipelineNodeConfig(
        agentId: agentIds.ceo,
        label: 'Approval gate',
        inputKeys: const ['consolidated_findings', 'pr_number'],
        extras: _inRunSpace('Approval gate'),
        outputKey: 'approval_decision',
        prompt:
            'Review findings for PR #{{pr_number}} before merge:\n\n'
            '{{consolidated_findings}}\n\n'
            'Approve to mark it ready for a person to merge, or reject to '
            'request changes.',
      ),
      x: 560,
      y: 60,
    ),
    PipelineStepDefinition(
      id: routeId,
      kind: StepKind.router,
      bodyKey: BuiltInBodyKeys.condition,
      triggers: const [
        StepTrigger(sourceStepIds: [gateId]),
      ],
      config: const PipelineNodeConfig(
        label: 'Approved?',
        inputKeys: ['approval_decision'],
        extras: {
          'switchKey': 'approval_decision',
          'cases': ['approved', 'rejected'],
          'default': 'rejected',
        },
      ),
      x: 840,
      y: 60,
    ),
    PipelineStepDefinition(
      id: readyId,
      kind: StepKind.listen,
      bodyKey: BuiltInBodyKeys.prReviewComment,
      triggers: const [
        StepTrigger(sourceStepIds: [routeId], routeKey: 'approved'),
      ],
      config: const PipelineNodeConfig(
        label: 'Mark ready to merge',
        inputKeys: ['repo_full_name', 'pr_number', 'consolidated_findings'],
        extras: {
          kPrCommentMessageKey:
              'Approved at the pre-merge gate. This pull request is ready for '
              'a maintainer to merge.\n\n{{consolidated_findings}}',
        },
      ),
      x: 1120,
      y: 0,
    ),
    PipelineStepDefinition(
      id: rejectId,
      kind: StepKind.listen,
      bodyKey: BuiltInBodyKeys.prReviewComment,
      triggers: const [
        StepTrigger(sourceStepIds: [routeId], routeKey: 'rejected'),
      ],
      config: const PipelineNodeConfig(
        label: 'Request changes',
        inputKeys: ['repo_full_name', 'pr_number', 'consolidated_findings'],
        extras: {
          kPrCommentMessageKey:
              'Changes requested by the pre-merge gate.\n\n'
              '{{consolidated_findings}}',
        },
      ),
      x: 1120,
      y: 120,
    ),
    PipelineStepDefinition(
      id: 'gate\$terminal',
      kind: StepKind.terminal,
      bodyKey: '_terminal_gate',
      // One trigger listing both branches — see `triage$terminal`.
      triggers: const [
        StepTrigger(sourceStepIds: [readyId, rejectId]),
      ],
    ),
  ];

  return PipelineDefinition(
    pipelineId: 'pre_merge_gate',
    workspaceId: workspaceId,
    name: 'Pre-merge approval gate',
    description:
        'Reviews a PR then pauses for lead approval, and comments the '
        'decision on the PR: ready for a person to merge, or changes '
        'requested. It never merges. Approve via approve_step, reject via '
        'reject_step. Provide repo_full_name + pr_number.',
    isBuiltIn: true,
    isEnabled: false,
    inputs: [_repoFullNameInput(), _prNumberInput(), _prTitleInput()],
    steps: List.unmodifiable(steps),
  );
}

// Tier 2 — Release notes compiler (on PrMerged)

/// Collects the merged commit range and drafts a categorized changelog entry.
PipelineDefinition _releaseNotesSeed({
  required String workspaceId,
  required BuiltInAgentIds agentIds,
}) {
  const collectId = 'collect';
  const draftId = 'draft';

  final steps = <PipelineStepDefinition>[
    PipelineStepDefinition(
      id: collectId,
      kind: StepKind.listen,
      bodyKey: BuiltInBodyKeys.bashScript,
      config: const PipelineNodeConfig(
        label: 'Collect commits',
        inputKeys: ['repo_full_name', 'pr_number'],
        outputKey: 'commit_log',
        timeoutMs: 120000,
        // A pull request that cannot be read fails the step. It used to
        // print "(commit log unavailable)" and the drafter wrote release
        // notes about that sentence.
        script:
            'set -euo pipefail\n'
            'REPO="{{repo_full_name}}"\n'
            'PR="{{pr_number}}"\n'
            'gh pr view "\$PR" --repo "\$REPO" '
            '--json title,commits '
            "--jq '.title, (.commits[].messageHeadline)'",
      ),
      x: 0,
      y: 0,
    ),
    // The room opens after the commits are in hand: a run that could not
    // read them mints no conversation. No repo — the drafter reshapes the
    // commit log `collect` gathered.
    _spaceStep(
      label: 'Create space for release notes #{{pr_number}}',
      spaceName: 'Release notes · PR #{{pr_number}}',
      agentIds: [agentIds.librarian],
      after: const [collectId],
      x: 280,
    ),
    PipelineStepDefinition(
      id: draftId,
      kind: StepKind.listen,
      bodyKey: BuiltInBodyKeys.promptAgent,
      triggers: const [
        StepTrigger(sourceStepIds: [_spaceStepId]),
      ],
      config: PipelineNodeConfig(
        agentId: agentIds.librarian,
        label: 'Draft release notes',
        inputKeys: const ['commit_log'],
        extras: _inRunSpace('Draft release notes'),
        outputKey: 'release_notes',
        timeoutMs: 300000,
        prompt:
            'Given these merged commits:\n\n{{commit_log}}\n\n'
            'Draft a changelog entry grouped into Features / Fixes / Chores '
            '(conventional-commit aware). Output GitHub-flavoured Markdown.',
      ),
      x: 560,
      y: 0,
    ),
    PipelineStepDefinition(
      id: '$draftId\$terminal',
      kind: StepKind.terminal,
      bodyKey: '_terminal_$draftId',
      triggers: const [
        StepTrigger(sourceStepIds: [draftId]),
      ],
    ),
  ];

  return PipelineDefinition(
    pipelineId: 'release_notes',
    workspaceId: workspaceId,
    name: 'Release notes',
    description:
        'On a merged PR, collects the commit range and drafts a categorized '
        'changelog entry. Triggered on PrMerged. Provide repo_full_name + pr_number.',
    isBuiltIn: true,
    isEnabled: false,
    inputs: [_repoFullNameInput(), _prNumberInput()],
    steps: List.unmodifiable(steps),
  );
}

// Tier 2 — Dependency / CVE audit (static fan-out)

/// Clones the repo, then — per ecosystem — checks whether its manifest exists
/// before dispatching an auditor agent. A `fileExists` router gates each
/// language so we never burn agent tokens auditing a manifest the repo doesn't
/// have. The surviving branches converge on a consolidation join; skipped
/// branches don't stall it.
PipelineDefinition _depAuditSeed({
  required String workspaceId,
  required BuiltInAgentIds agentIds,
}) {
  const consolidateId = 'consolidate';

  // A `fileExists` router that routes "true" when any of [manifests] is present
  // in the room's checkout, gating the matching auditor.
  PipelineStepDefinition checkNode({
    required String id,
    required String label,
    required List<String> manifests,
    required double y,
  }) {
    return PipelineStepDefinition(
      id: id,
      kind: StepKind.router,
      bodyKey: BuiltInBodyKeys.condition,
      triggers: const [
        StepTrigger(sourceStepIds: [_spaceStepId]),
      ],
      config: PipelineNodeConfig(
        label: label,
        inputKeys: const ['repo_local_path'],
        extras: {
          'predicate': {
            'type': 'fileExists',
            'paths': manifests,
            'baseKey': 'repo_local_path',
          },
        },
      ),
      x: 280,
      y: y,
    );
  }

  // The auditor agent for an ecosystem — only reached on the router's "true"
  // edge, so its prompt no longer needs an "if absent, reply n/a" escape hatch.
  PipelineStepDefinition auditNode({
    required String id,
    required String checkId,
    required String label,
    required String manifest,
    required double y,
  }) {
    return PipelineStepDefinition(
      id: id,
      kind: StepKind.listen,
      bodyKey: BuiltInBodyKeys.promptAgent,
      triggers: [
        StepTrigger(sourceStepIds: [checkId], routeKey: 'true'),
      ],
      config: PipelineNodeConfig(
        agentId: agentIds.architect,
        label: label,
        inputKeys: const ['repo_local_path'],
        // Up to five auditors run off the same clone. Each keeps its own
        // stream in the run's one room rather than minting a room — and a
        // checkout — of its own.
        extras: _inRunSpace(label),
        outputKey: '${id}_findings',
        timeoutMs: 900000,
        prompt:
            'The repo is cloned at `{{repo_local_path}}`. Audit the '
            '`$manifest` dependency manifest(s) for known-vulnerable or '
            'outdated dependencies. Return findings grouped by severity with '
            'package + version.',
      ),
      x: 560,
      y: y,
    );
  }

  final steps = <PipelineStepDefinition>[
    // The room's worktree is a copy-on-write copy of the linked checkout, and
    // `awaitReady` publishes its path as `repoLocalPath` — which is what the
    // manifest routers probe and the auditors read.
    _spaceStep(
      label: 'Create space for {{repo_name}} dependency audit',
      spaceName: 'Dependency audit · {{repo_name}}',
      agentIds: [agentIds.architect, agentIds.ceo],
      repoIds: const ['{{repo_id}}'],
      awaitReady: true,
      x: 0,
      y: 220,
    ),
    checkNode(
      id: 'check_dart',
      label: 'Dart manifest?',
      manifests: const ['pubspec.yaml', 'pubspec.lock'],
      y: 0,
    ),
    auditNode(
      id: 'audit_dart',
      checkId: 'check_dart',
      label: 'Dart deps',
      manifest: 'pubspec.lock',
      y: 0,
    ),
    checkNode(
      id: 'check_rust',
      label: 'Rust manifest?',
      manifests: const ['Cargo.toml', 'Cargo.lock'],
      y: 110,
    ),
    auditNode(
      id: 'audit_rust',
      checkId: 'check_rust',
      label: 'Rust deps',
      manifest: 'Cargo.lock',
      y: 110,
    ),
    checkNode(
      id: 'check_npm',
      label: 'npm manifest?',
      manifests: const ['package-lock.json'],
      y: 220,
    ),
    auditNode(
      id: 'audit_npm',
      checkId: 'check_npm',
      label: 'npm deps',
      manifest: 'package-lock.json',
      y: 220,
    ),
    checkNode(
      id: 'check_pnpm',
      label: 'pnpm manifest?',
      manifests: const ['pnpm-lock.yaml'],
      y: 330,
    ),
    auditNode(
      id: 'audit_pnpm',
      checkId: 'check_pnpm',
      label: 'pnpm deps',
      manifest: 'pnpm-lock.yaml',
      y: 330,
    ),
    checkNode(
      id: 'check_yarn',
      label: 'yarn manifest?',
      manifests: const ['yarn.lock'],
      y: 440,
    ),
    auditNode(
      id: 'audit_yarn',
      checkId: 'check_yarn',
      label: 'yarn deps',
      manifest: 'yarn.lock',
      y: 440,
    ),
    PipelineStepDefinition(
      id: consolidateId,
      kind: StepKind.join,
      bodyKey: BuiltInBodyKeys.promptAgent,
      triggers: const [
        StepTrigger(
          sourceStepIds: [
            'audit_dart',
            'audit_rust',
            'audit_npm',
            'audit_pnpm',
            'audit_yarn',
          ],
        ),
      ],
      waitForStepIds: const [
        'audit_dart',
        'audit_rust',
        'audit_npm',
        'audit_pnpm',
        'audit_yarn',
      ],
      config: PipelineNodeConfig(
        agentId: agentIds.ceo,
        label: 'Consolidate audit',
        inputKeys: const [
          'audit_dart_findings',
          'audit_rust_findings',
          'audit_npm_findings',
          'audit_pnpm_findings',
          'audit_yarn_findings',
        ],
        extras: _inRunSpace('Consolidate audit'),
        outputKey: 'consolidated_findings',
        timeoutMs: 600000,
        prompt:
            'Consolidate the dependency-audit findings into one report, '
            'grouped by severity. Ecosystems whose manifest was absent were '
            'skipped and will be blank — omit them:\n\n'
            '## Dart\n{{audit_dart_findings}}\n\n'
            '## Rust\n{{audit_rust_findings}}\n\n'
            '## npm\n{{audit_npm_findings}}\n\n'
            '## pnpm\n{{audit_pnpm_findings}}\n\n'
            '## yarn\n{{audit_yarn_findings}}',
      ),
      x: 840,
      y: 220,
    ),
    PipelineStepDefinition(
      id: '$consolidateId\$terminal',
      kind: StepKind.terminal,
      bodyKey: '_terminal_$consolidateId',
      triggers: const [
        StepTrigger(sourceStepIds: [consolidateId]),
      ],
    ),
  ];

  return PipelineDefinition(
    pipelineId: 'dep_audit',
    workspaceId: workspaceId,
    name: 'Dependency / CVE audit',
    description:
        'Clones the repo, then checks for each ecosystem\'s manifest before '
        'auditing it — Dart / Rust / npm / pnpm / yarn run only when present, '
        'then consolidate. Provide repo_full_name.',
    isBuiltIn: true,
    isEnabled: false,
    inputs: [_repoFullNameInput()],
    steps: List.unmodifiable(steps),
  );
}

// Tier 1 — PR digest to a messaging space (scheduled / on-merge)

/// Gathers open + recently-merged PRs and posts a stand-up digest to a space.
/// Provide repoFullName + spaceId (the latter via trigger payload / state).
PipelineDefinition _prDigestSeed({
  required String workspaceId,
  required BuiltInAgentIds agentIds,
}) {
  const gatherId = 'gather';
  const gateId = 'if_prs';
  const summarizeId = 'summarize';
  const postId = 'post';

  final steps = <PipelineStepDefinition>[
    PipelineStepDefinition(
      id: gatherId,
      kind: StepKind.listen,
      bodyKey: BuiltInBodyKeys.bashScript,
      config: const PipelineNodeConfig(
        label: 'Gather PRs',
        inputKeys: ['repo_full_name'],
        outputKey: 'pr_json',
        timeoutMs: 120000,
        // Prints `[]` when nothing is open, which the gate below reads as
        // "no digest today". A list that cannot be READ fails the step: a
        // broken token must not look like a quiet day.
        script:
            'set -euo pipefail\n'
            'gh pr list --repo "{{repo_full_name}}" --state open '
            '--json number,title,author,updatedAt,isDraft '
            '--limit 50',
      ),
      x: 0,
      y: 0,
    ),
    _ifStep(
      id: gateId,
      label: 'If pull requests are open',
      predicate: _when('pr_json', 'notEmpty'),
      after: const [gatherId],
      inputKeys: const ['pr_json'],
      x: 280,
    ),
    // The room opens behind the gate: a day with nothing open posts nothing
    // and mints no conversation. No repo — the digest reshapes JSON
    // `gh pr list` already returned.
    _spaceStep(
      label: 'Create space for {{repo_name}} PR digest',
      spaceName: 'PR digest · {{repo_name}}',
      agentIds: [agentIds.librarian],
      after: const [gateId],
      afterRouteKey: 'true',
      x: 560,
    ),
    PipelineStepDefinition(
      id: summarizeId,
      kind: StepKind.listen,
      bodyKey: BuiltInBodyKeys.promptAgent,
      triggers: const [
        StepTrigger(sourceStepIds: [_spaceStepId]),
      ],
      config: PipelineNodeConfig(
        agentId: agentIds.librarian,
        label: 'Summarize digest',
        inputKeys: const ['pr_json'],
        extras: _inRunSpace('Summarize digest'),
        outputKey: 'content',
        timeoutMs: 300000,
        prompt:
            'Turn this open-PR JSON into a concise Markdown stand-up '
            'digest — group into "Awaiting review", "Drafts" and "Stale '
            '(>3 days)". Be brief.\n\n{{pr_json}}',
      ),
      x: 840,
      y: 0,
    ),
    PipelineStepDefinition(
      id: postId,
      kind: StepKind.listen,
      bodyKey: BuiltInBodyKeys.messagingPostSpace,
      triggers: const [
        StepTrigger(sourceStepIds: [summarizeId]),
      ],
      config: const PipelineNodeConfig(
        label: 'Post digest',
        inputKeys: ['space_id', 'content'],
        outputKey: 'posted_space_id',
      ),
      x: 1120,
      y: 0,
    ),
    PipelineStepDefinition(
      id: 'digest\$terminal',
      kind: StepKind.terminal,
      bodyKey: '_terminal_digest',
      // The gate AND the post: see `_ifStep`.
      triggers: const [
        StepTrigger(sourceStepIds: [gateId, postId]),
      ],
    ),
  ];

  return PipelineDefinition(
    pipelineId: 'pr_digest',
    workspaceId: workspaceId,
    name: 'PR digest',
    description:
        'Gathers open PRs and, when any are open, posts a stand-up digest to '
        'a space. Pair with a '
        'scheduled trigger. Provide repo_full_name + space_id.',
    isBuiltIn: true,
    isEnabled: false,
    inputs: [
      _repoFullNameInput(),
      PipelineInput(
        key: 'space_id',
        label: 'Space ID',
        required: true,
        helpText: 'Messaging space the digest is posted to.',
      ),
    ],
    steps: List.unmodifiable(steps),
  );
}

/// Background code indexing, triggered by `RepoAdded`. A single self-contained
/// step walks the repo, extracts symbols/edges with tree-sitter (in worker
/// isolates) and ingests them into the code graph. Enabled by default; the
/// step no-ops gracefully when the tree-sitter natives aren't installed.
/// The agentless built-in code-indexing pipeline for [workspaceId]. Exposed so
/// it can be ensured independently of the agent-based pipelines (e.g. a startup
/// re-seed for workspaces created before the pipeline existed).
PipelineDefinition indexCodePipeline(String workspaceId) =>
    _triggerFirst(_indexCodeSeed(workspaceId: workspaceId));

/// The `skill_analysis` builtin (the skills antivirus as a pipeline): one
/// agentless scan step over the workspace's installed skills. Agentless, so
/// like `index_code` it is always ensured — even for workspaces whose
/// specialist agents aren't available.
PipelineDefinition skillAnalysisPipeline(String workspaceId) => _triggerFirst(
  PipelineDefinition(
    pipelineId: SkillAnalysisPipeline.id,
    workspaceId: workspaceId,
    name: 'Skill analysis',
    description:
        'Re-scans installed skills with the antivirus (static rules + '
        'capability manifest) and enforces quarantines. Runs when a skill is '
        'installed, updated, edited, or changed on disk — disable this '
        'pipeline to stop the automatic runs.',
    isBuiltIn: true,
    inputs: [
      PipelineInput(
        key: 'skill_slug',
        label: 'Skill (optional)',
        helpText: 'Leave empty to scan every installed skill.',
      ),
    ],
    steps: List.unmodifiable([
      PipelineStepDefinition(
        id: SkillAnalysisPipeline.scanStepId,
        kind: StepKind.listen,
        bodyKey: BuiltInBodyKeys.skillAnalysis,
        config: const PipelineNodeConfig(
          label: 'Scan installed skills',
          inputKeys: ['workspace_id', 'skill_slug'],
          outputKey: 'skill_scan_summary',
          timeoutMs: 600000,
        ),
        x: 0,
        y: 0,
      ),
      // Without this sentinel `planDownstream` can never report
      // `terminalReached`, so the run sits at "Running" forever after its scan
      // step completes — and its dedup key then blocks every later run for the
      // same skill. Every seed needs one; `builtin_pipeline_seeds_test.dart`
      // pins that.
      PipelineStepDefinition(
        id: '${SkillAnalysisPipeline.scanStepId}\$terminal',
        kind: StepKind.terminal,
        bodyKey: '_terminal_${SkillAnalysisPipeline.scanStepId}',
        triggers: const [
          StepTrigger(sourceStepIds: [SkillAnalysisPipeline.scanStepId]),
        ],
      ),
    ]),
  ),
);
