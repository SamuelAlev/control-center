import 'package:cc_domain/core/domain/events/pr_events.dart'
    show ExternalPrDetected;
import 'package:cc_domain/features/meetings/domain/services/meeting_outcome.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_definition.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_input.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_node_config.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_step_definition.dart';
import 'package:cc_domain/features/pipelines/domain/entities/step_kind.dart';
import 'package:cc_domain/features/pipelines/domain/entities/step_trigger.dart';
import 'package:cc_domain/features/pr_review/domain/value_objects/review_level.dart'
    show kReviewLevelStateKey;
import 'package:cc_domain/features/teams/domain/entities/team.dart' show Team;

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

  /// Runs another pipeline template as a nested sub-step.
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

/// Agent IDs the built-in `pr_review` template references. These are the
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

/// Identifiers of the `index_code` template, named once because three surfaces
/// outside the template itself address it: the repo index button starts it, the
/// progress reader looks for its `index` node's snapshot and the code-graph
/// watcher publishes its background reindexes as runs of it.
class IndexCodeTemplate {
  /// The template id (`pipeline_runs.template_id`).
  static const String id = 'index_code';

  /// The mandatory entry node every template gets from `_triggerFirst`.
  static const String triggerStepId = 'trigger';

  /// The node that runs the indexer.
  static const String indexStepId = 'index';

  /// `triggerEventType` of a run published by the code-graph watcher rather
  /// than started by the engine.
  ///
  /// Not a `DomainEvent` type name (the watcher is driven by filesystem events,
  /// which never reach the bus) — it is a marker and the startup reconciler
  /// keys off it to close out rows left behind by a crash instead of letting the
  /// engine try to resume work it never owned.
  static const String watchTriggerEventType = 'CodeGraphWatch';
}

/// The dedup key a MANUAL run of [templateId] with [inputs] starts with, or
/// null when manual runs of it don't dedupe.
///
/// Templates whose event trigger dedupes by a resource id use the same key for
/// a manual launch, so a person clicking "run" can't race the event-triggered
/// run for the same resource. Today that is `index_code`, deduped by repo
/// (its `RepoAdded` trigger's dedup key is the repo id).
String? pipelineManualRunDedupKey(
  String templateId,
  Map<String, dynamic> inputs,
) => switch (templateId) {
  IndexCodeTemplate.id => switch (inputs['repo_id']) {
    final String repoId when repoId.isNotEmpty => repoId,
    _ => null,
  },
  _ => null,
};

/// Identifiers of the `skill_analysis` template (the skills antivirus as a
/// pipeline). Named once because three surfaces outside the template itself
/// address it: the seeder, the projection reporter and the boot reconciler.
class SkillAnalysisTemplate {
  /// The template id (`pipeline_runs.template_id`).
  static const String id = 'skill_analysis';

  /// The mandatory entry node every template gets from `_triggerFirst`.
  static const String triggerStepId = 'trigger';

  /// The node that runs the analysis body.
  static const String scanStepId = 'scan';

  /// `triggerEventType` markers for runs published by the projection reporter
  /// (the settings UI's synchronous scan ops) rather than started by the
  /// engine. Like [IndexCodeTemplate.watchTriggerEventType], these are
  /// markers, not `DomainEvent` type names. The reporter's rows also carry
  /// `PipelineRun.isProjection`, which is what keeps them out of the
  /// template's `maxParallelRuns` accounting and what its boot reaper checks.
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
/// [pr] → PR room at head. [awaitReady] → `repoLocalPath`. [after] for
/// `index_code` only. [conversationTitle] → first stream /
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
  double x = 0,
  double y = 0,
}) {
  return PipelineStepDefinition(
    id: _spaceStepId,
    kind: StepKind.listen,
    bodyKey: BuiltInBodyKeys.createSpace,
    triggers: after.isEmpty
        ? const []
        : [StepTrigger(sourceStepIds: List.unmodifiable(after))],
    config: PipelineNodeConfig(
      label: label,
      repoIds: repoIds,
      outputKey: kPipelineSpaceStateKey,
      extras: {
        // Deduped: `BuiltInAgentIds.coder` falls back to the engineer when no
        // dedicated coder is seeded, so a template naming both would otherwise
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

/// Rewires [step] to fire from the space node — used on each template's former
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
/// [PipelineDefinition] per built-in template, each rewritten so it begins
/// with the mandatory [StepKind.trigger] entry node (see [_triggerFirst]).
List<PipelineDefinition> builtInTemplateSeeds({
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
PipelineDefinition workspaceBackupTemplate(String workspaceId) =>
    _triggerFirst(_workspaceBackupSeed(workspaceId: workspaceId));

PipelineDefinition _workspaceBackupSeed({required String workspaceId}) {
  const backupId = 'backup';
  const deleteId = 'delete_old_backups';
  return PipelineDefinition(
    templateId: 'workspace_backup',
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
/// alongside the template.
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

/// What an optional specialist's output key holds when its run failed. The
/// specialists are extras on top of the core review: one of them dying (a
/// provider refusal, a crashed harness) must not take the reviewers beside it
/// down, so they continue on failure and leave this behind instead. The
/// finalize step reads it too: an area whose specialist did not finish is
/// held, not reported clean.
const String kReviewerFailedOutput =
    '(this reviewer failed before it finished)';

/// The state key each optional specialist of the `pr_review` pipeline leaves
/// its output (or [kReviewerFailedOutput]) under, by the name of the pass.
const Map<String, String> kReviewSpecialistOutputKeys = {
  'security': 'security_review_findings',
  'performance': 'perf_review_findings',
};

/// Where a conversation's checkouts live, as told to an agent.
///
/// Every agent in a space runs from its own overlay directory, whose `repos`
/// symlink points at the space's shared worktrees — so this path is literally
/// true for every reviewer and needs no per-run substitution. A review space
/// holds exactly ONE repo (the one under review, at the PR head), so the
/// singular reads honestly.
const String _worktreeHint = 'repos/ under your working directory';

/// The half of a reviewer's brief that is the same for every specialism: how
/// to read the change, what to check before flagging, and how to FILE what it
/// finds.
///
/// Filing is the load-bearing part. A finding recorded with `add_review_node`
/// becomes a review node on the PR — which is what the review tab renders, what
/// the verdict is computed from, and what "publish to GitHub" turns into an
/// inline comment. A reviewer that only returns prose produces a pipeline run
/// that looks successful and a review surface that is empty, which is exactly
/// what the bulleted-list-only brief used to do.
const String _reviewerFilingBrief =
    '\n\nRead the change in the checked-out worktree with `read` / `bash` '
    '(`git diff`, `git show`).\n'
    'Before you flag anything:\n'
    '- use `search_code`, `code_impact` and `code_callers` on the indexed '
    'branch to gauge a changed symbol\'s cross-file blast radius and callers, '
    'so severity reflects reach rather than line count.\n'
    '- use `search_memory` (domain `review-suppressions`) to avoid '
    're-flagging a pattern the team has already dismissed.\n\n'
    'Record EVERY finding with `add_review_node`, always with `file_path` + '
    '`line_number` (that is what lets it post as an inline GitHub comment) and '
    'a `confidence` in `[0, 1]`.\n\n'
    'Classify each finding on three axes:\n'
    '- `category`: `security`, `stability`, `data_integrity`, `correctness`, '
    '`performance` or `maintainability` — what the finding is about.\n'
    '- `severity`: `critical` (failures, breaches, data loss), `major` '
    '(significant functional or performance impact), `minor` (should be fixed, '
    'not critical), `trivial` (polish) or `info` (context, no action). '
    'Severity sets the P0–P3 priority, so keep it honest: an inflated severity '
    'is what makes a review stop being read.\n'
    '- `effort`: `quick_win`, `moderate` or `heavy_lift` — roughly what acting '
    'on it costs. This is what lets a reader triage.\n\n'
    'Write the finding body in this shape, and KEEP IT SHORT:\n'
    '- FIRST LINE: a bold, imperative one-sentence title naming the fix — '
    '`**Await the future before closing the transaction.**`, not "There may be '
    'an issue with the transaction". End it with a period.\n'
    '- THEN TWO SENTENCES, around 45 words, in this exact shape: open with the '
    'CONDITION that triggers the defect ("When the provider returns a null '
    'expiry…", "If the list is empty…"), say what breaks and why, then name '
    'the fix — naming the actual symbol or API to change. That is the whole '
    'body. Three sentences is the ceiling, not the target.\n'
    '- A reviewer reads this in the margin of a diff, not as a report. If you '
    'cannot make the point in three sentences, you have either bundled two '
    'findings into one (file them separately) or you are explaining something '
    'the code already shows.\n'
    '- No headings, no bullet lists, no "why this matters" section. Prose.\n'
    '- Do not flag what the compiler, analyzer or linter already reports. A '
    'review that repeats `dart analyze` costs attention and buys nothing.\n'
    '- Do NOT paste evidence into the body: no shell transcripts, no `grep` '
    'output, no tables of inputs, no line-by-line derivations, no quoting the '
    'diff back. You may cite ONE adjacent call site that already does it '
    'correctly, as a bare `path:line` — that is the most persuasive evidence '
    'there is and it costs a clause. Everything else you found belongs in '
    '`fix_diff`, which is collapsed, or nowhere.\n'
    '- Write about the CODE, never about the review. No praise, no preamble, '
    'no restating the diff, no describing your own reasoning, scope, '
    'confidence or what you did and did not check. A reader wants the defect, '
    'not a note on how you arrived at it. One issue per finding.\n\n'
    'Pass `rationale` on every call, written before `content`: two or three '
    'sentences on what the code does, what you checked and why that makes it '
    'a defect. It is kept with the finding as its supporting note, so a '
    'finding that turns out wrong can be traced to the claim it rested '
    'on.\n\n'
    'Set `confidence` honestly. It is GATED: below the level\'s floor a '
    'finding is grouped away rather than shown, so inflating it buys nothing, '
    'and a careful score is what keeps the review worth reading. Critical and '
    'major findings are reported whatever their confidence.\n\n'
    'When the fix is small and you are certain, pass `fix_suggestion`: the '
    'exact replacement lines for the anchored range, no diff markers — it '
    'becomes a one-click committable suggestion, so it must be right in '
    'isolation and cover exactly the lines you anchored. '
    'When you can name the fix concretely but it is bigger than that, pass '
    '`fix_diff`: a minimal unified diff of just the changed lines. When the '
    'fix is mechanical, also pass '
    '`ai_prompt`: one paragraph instructing a coding agent to make it, naming '
    'the file and the line range. Omit both rather than guessing — a wrong '
    'patch costs more than no patch.\n\n'
    'Prefer no findings to weak findings. A finding you cannot anchor to a '
    'changed line, or that restates a linter, is noise.\n\n'
    'Then return a short bulleted summary of what you filed — the summary is '
    'for the human reading the run, the review nodes are the review.'
    '{{review_level_reporting_brief}}';

PipelineDefinition _prReviewSeed({
  required String workspaceId,
  required BuiltInAgentIds agentIds,
}) {
  const setupId = 'setup';
  const indexBranchId = 'index_branch';
  const prepareContextId = 'prepare_context';
  const qaId = 'qa_review';
  const archId = 'architect_review';
  const engId = 'engineer_review';
  const securityId = 'security_review';
  const perfId = 'perf_review';
  const verifyId = 'verify_findings';
  const consolidateId = 'consolidate';
  const finalizeId = 'finalize';
  const notifyId = 'notify';

  // What a reviewer's output key holds when its level gate kept it from
  // running. The consolidation prompt interpolates every reviewer's key, and an
  // unresolved placeholder fails its step — so a gated-off reviewer has to
  // leave something behind, and it should read as an explicit absence rather
  // than an empty section the lead reviewer might narrate as "no issues".
  const notRunAtThisLevel = '(not run at this review level)';

  const reviewerFailed = kReviewerFailedOutput;
  const collectId = 'collect_findings';

  PipelineStepDefinition reviewer({
    required String stepId,
    required String agentId,
    required String label,
    required String prompt,
    required double x,
    required double y,
    String? gateKey,
    List<Object?>? levels,
    bool optional = false,
  }) {
    return PipelineStepDefinition(
      id: stepId,
      kind: StepKind.listen,
      bodyKey: BuiltInBodyKeys.promptAgent,
      triggers: const [
        StepTrigger(sourceStepIds: [prepareContextId]),
      ],
      config: PipelineNodeConfig(
        agentId: agentId,
        inputKeys: const [
          'review_space_id',
          'review_scope_brief',
          'review_context_pack',
          'pr_title',
          'pr_body',
          'head_ref',
          'repo_full_name',
          'pr_number',
        ],
        // Every reviewer works in the PR's ONE hidden space (ensured by
        // [setupId]), each in its own named stream. The space is linked to the
        // pull request, so its single checkout is the repo under review at the
        // PR head — which is why these nodes carry no `repoIds`: the repo scope
        // is the space's, not the step's.
        extras: {
          'spaceId': '{{review_space_id}}',
          'conversationTitle': label,
          if (levels != null)
            'runWhen': {
              'key': gateKey ?? kReviewLevelStateKey,
              'in': levels,
              'skippedOutput': notRunAtThisLevel,
            },
          if (optional) 'failedOutput': reviewerFailed,
        },
        continueOnFail: optional,
        outputKey: '${stepId}_findings',
        label: label,
        prompt:
            '$prompt\n\n'
            '{{review_scope_brief}}\n\n'
            '{{review_context_pack}}'
            '$_reviewerFilingBrief',
      ),
      x: x,
      y: y,
    );
  }

  final steps = <PipelineStepDefinition>[
    PipelineStepDefinition(
      id: setupId,
      kind: StepKind.listen,
      bodyKey: BuiltInBodyKeys.createSpace,
      config: const PipelineNodeConfig(
        label: 'Prepare review space',
        inputKeys: [
          'repo_full_name',
          'pr_number',
          'pr_external_id',
          'pr_title',
        ],
        outputKey: 'review_space_id',
        // `pr: true` resolves the pull request's OWN hidden room so its single
        // worktree is the repo under review at the PR head.
        extras: {'pr': true, 'hidden': true},
      ),
      x: 0,
      y: 120,
    ),
    PipelineStepDefinition(
      id: indexBranchId,
      kind: StepKind.listen,
      bodyKey: BuiltInBodyKeys.indexCode,
      triggers: const [
        StepTrigger(sourceStepIds: [setupId]),
      ],
      config: const PipelineNodeConfig(
        label: 'Index PR branch',
        inputKeys: ['review_space_id', 'repo_id'],
        outputKey: 'index_summary',
        extras: {'spaceId': '{{review_space_id}}', 'bestEffort': true},
      ),
      x: 260,
      y: 120,
    ),
    PipelineStepDefinition(
      id: prepareContextId,
      kind: StepKind.listen,
      bodyKey: BuiltInBodyKeys.prReviewPrepareContext,
      triggers: const [
        StepTrigger(sourceStepIds: [indexBranchId]),
      ],
      config: const PipelineNodeConfig(
        label: 'Prepare review context',
        inputKeys: [
          'review_space_id',
          'repo_full_name',
          'pr_number',
          'pr_external_id',
          'head_sha',
          kReviewLevelStateKey,
        ],
        outputKey: 'review_context_pack',
      ),
      x: 520,
      y: 120,
    ),
    // The engineer reviewer is ungated: it is the one pass every level runs,
    // so a light review is still a review rather than an empty space.
    reviewer(
      stepId: engId,
      agentId: agentIds.engineer,
      label: 'Engineer review',
      prompt:
          'You are the engineer reviewer. PR #{{pr_number}} — {{pr_title}} is '
          'checked out at the PR head in `$_worktreeHint`.\n\n'
          'Focus on implementation details, correctness and obvious bugs.',
      x: 780,
      y: 120,
    ),
    reviewer(
      stepId: qaId,
      agentId: agentIds.qa,
      label: 'QA review',
      gateKey: 'qa_review_level',
      levels: const ['balanced', 'thorough', null],
      prompt:
          'You are a QA reviewer. PR #{{pr_number}} — {{pr_title}} is checked '
          'out at the PR head in `$_worktreeHint`.\n\n'
          'Focus on:\n'
          '- whether the change is covered by tests, missing edge-case '
          'tests and brittle assertions.\n'
          '- regression risk in adjacent code paths.',
      x: 780,
      y: 0,
    ),
    reviewer(
      stepId: archId,
      agentId: agentIds.architect,
      label: 'Architect review',
      gateKey: 'architect_review_level',
      levels: const ['balanced', 'thorough', null],
      prompt:
          'You are an architecture reviewer. PR #{{pr_number}} — {{pr_title}} '
          'is checked out at the PR head in `$_worktreeHint`.\n\n'
          'Focus on code quality, layering boundaries, dead/duplicated '
          'code and missed reuse opportunities. Call out anything that '
          'violates existing patterns in the repo.',
      x: 780,
      y: 240,
    ),
    // Specialists: active at `thorough` OR auto-elevated on `balanced` by
    // `prepare_context` when changed paths touch security/performance hotspots.
    reviewer(
      stepId: securityId,
      agentId: agentIds.architect,
      label: 'Security review',
      gateKey: 'security_review_level',
      levels: const ['thorough'],
      optional: true,
      prompt:
          'You are a security reviewer. PR #{{pr_number}} — {{pr_title}} is '
          'checked out at the PR head in `$_worktreeHint`.\n\n'
          'Focus on:\n'
          '- injection vectors (shell, SQL, path traversal)\n'
          '- credential exposure, hardcoded secrets and anything that widens '
          'what a token can reach\n'
          '- authorization gaps: an operation that takes an id without '
          'proving the caller owns it\n'
          '- dependency changes (pubspec.lock, Cargo.lock, package-lock.json)\n'
          '- input validation gaps on anything crossing a trust boundary.',
      x: 780,
      y: 360,
    ),
    reviewer(
      stepId: perfId,
      agentId: agentIds.engineer,
      label: 'Performance review',
      gateKey: 'perf_review_level',
      levels: const ['thorough'],
      optional: true,
      prompt:
          'You are a performance reviewer. PR #{{pr_number}} — {{pr_title}} is '
          'checked out at the PR head in `$_worktreeHint`.\n\n'
          'Focus on:\n'
          '- work on a hot path that does not need to be there\n'
          '- synchronous or blocking I/O on a latency-sensitive path\n'
          '- N+1 queries and unbounded reads\n'
          '- allocations or rebuilds proportional to something that grows\n'
          '- missing caching where the same result is recomputed per call.\n\n'
          'Quantify when you can: "per row" and "once per request" are '
          'different findings, and the number is what makes the severity '
          'defensible.',
      x: 780,
      y: 480,
    ),
    PipelineStepDefinition(
      id: collectId,
      kind: StepKind.join,
      bodyKey: BuiltInBodyKeys.prReviewCollectFindings,
      triggers: const [
        StepTrigger(sourceStepIds: [qaId, archId, engId, securityId, perfId]),
      ],
      waitForStepIds: const [qaId, archId, engId, securityId, perfId],
      config: const PipelineNodeConfig(
        label: 'Collect findings',
        inputKeys: ['review_space_id'],
        outputKey: 'open_findings_ledger',
      ),
      x: 1040,
      y: 120,
    ),
    // The verifier is the lead: the one agent in this pipeline that filed no
    // finding, so it never grades its own work.
    PipelineStepDefinition(
      id: verifyId,
      kind: StepKind.listen,
      bodyKey: BuiltInBodyKeys.promptAgent,
      triggers: const [
        StepTrigger(sourceStepIds: [collectId]),
      ],
      config: PipelineNodeConfig(
        agentId: agentIds.ceo,
        inputKeys: const [
          'open_findings_ledger',
          'review_space_id',
          'pr_title',
          'pr_number',
        ],
        extras: const {
          'spaceId': '{{review_space_id}}',
          'conversationTitle': 'Verify findings',
        },
        outputKey: 'verification_summary',
        label: 'Verify findings',
        prompt:
            'You are the review verifier for PR #{{pr_number}} — '
            '{{pr_title}}, checked out at the PR head in `$_worktreeHint`. '
            'Your job is to take out what is wrong before a person reads '
            'it. A review is only as trusted as its worst finding.\n\n'
            '## Open findings\n{{open_findings_ledger}}\n\n'
            'For EACH finding listed, open the cited file at the cited lines '
            'and check the claim against the code and its callers (`read`, '
            '`bash` for `git diff`, `search_code`, `code_callers`). Do not '
            'judge a finding from its wording. Then do exactly one of:\n'
            '- `dismiss_review_node` when it does not hold: the file or line '
            'does not exist, the code does not do what the finding says, a '
            'guard or test already covers it, the defect was already there '
            'on a line this PR does not touch and the change neither causes '
            'nor worsens it, a compiler or linter already reports it, or its '
            '`fix_suggestion` / `fix_diff` would not work. Give a `reason` '
            'that says what the code actually does.\n'
            '- `resolve_review_node` when it is marked as carried over from '
            'an earlier pass and the code at the PR head no longer has the '
            'defect. Give a `note` naming what changed.\n'
            '- `confirm_review_node` when you checked and it holds.\n\n'
            'Pass the finding\'s `id` from the list as `node_message_id`, and '
            '`space_id` `{{review_space_id}}`. Leave no listed finding '
            'without one of the three. When you cannot tell, confirm nothing '
            'and dismiss nothing for that finding, and say so in your '
            'summary.\n\n'
            'Do NOT file new findings and do NOT call `finalize_review`. '
            'Return a brief bulleted summary: how many you confirmed, how '
            'many you dismissed and why, how many you found fixed.',
      ),
      x: 1300,
      y: 120,
    ),
    PipelineStepDefinition(
      id: consolidateId,
      kind: StepKind.listen,
      bodyKey: BuiltInBodyKeys.promptAgent,
      triggers: const [
        StepTrigger(sourceStepIds: [verifyId]),
      ],
      config: PipelineNodeConfig(
        agentId: agentIds.ceo,
        inputKeys: const [
          'qa_review_findings',
          'architect_review_findings',
          'engineer_review_findings',
          'security_review_findings',
          'perf_review_findings',
          'verification_summary',
          'review_space_id',
          'pr_title',
          'pr_number',
        ],
        extras: const {
          'spaceId': '{{review_space_id}}',
          'conversationTitle':
              BuiltInBodyKeys.reviewConsolidateConversationTitle,
        },
        outputKey: 'consolidated_findings',
        label: 'Consolidate findings',
        prompt:
            'You are the lead reviewer. Write the walkthrough for PR '
            '#{{pr_number}} — {{pr_title}} from the specialist findings below.\n\n'
            '## Verification\n{{verification_summary}}\n\n'
            '## QA\n{{qa_review_findings}}\n\n'
            '## Architecture\n{{architect_review_findings}}\n\n'
            '## Engineering\n{{engineer_review_findings}}\n\n'
            '## Security\n{{security_review_findings}}\n\n'
            '## Performance\n{{perf_review_findings}}\n\n'
            'A section reading "$notRunAtThisLevel" means that reviewer did '
            'not run at the level this review was requested at. Say nothing '
            'about it — it is not a finding, and it is not a clean bill of '
            'health for that area either.\n\n'
            'A section reading "$reviewerFailed" means that specialist '
            'started and did not finish. Say so in one line under the risks '
            '(for example "the performance pass did not complete"), and do '
            'not treat the area as reviewed.\n\n'
            'Write the walkthrough as prose a reviewer would actually read '
            'first:\n'
            '- A one-line headline: what this PR does, in plain language.\n'
            '- A short narrative per area of the change — what moved, and why '
            'it matters. Group by concern, not by file: twelve localization '
            'files that all gained the same key are ONE line, not twelve.\n'
            '- Several specialists reviewed the same diff in parallel with '
            'overlapping remits. When two or more sections flag the same '
            'issue or concern, merge them into ONE point in the narrative '
            'and risks — never repeat the same concern under multiple '
            'headings or bullets.\n'
            '- Cross-cutting risks worth flagging above the per-finding '
            'detail, if any.\n'
            '- When the change alters how components talk to each other '
            '(a new call path, an async flow, an event sequence), include ONE '
            '```mermaid `sequenceDiagram` showing it. Skip the diagram when '
            'the change is local — a diagram of a rename teaches nothing.\n\n'
            'Do NOT call `add_review_node` and do NOT re-list the individual '
            'findings or restate their severities. Each specialist has already '
            'filed its findings as review nodes and duplicates are merged at '
            'finalization — filing them again here creates duplicate findings, '
            'and the verdict, counts and finding table are computed from the '
            'filed nodes so a hand-written second copy drifts.\n\n'
            'Then PUBLISH the walkthrough as an artifact with '
            '`publish_artifact`, titled `Review: PR #{{pr_number}}`, '
            "`artifact_type` `report`. That artifact IS the review's output — "
            "it is what the pull request's review tab renders and what a human "
            'reads, so a report that only exists in your reply reaches '
            'nobody. Use markdown blocks for the prose and a code block for '
            'any snippet worth quoting.\n\n'
            'Finally, return the same walkthrough as GitHub-flavoured '
            'Markdown — it becomes the editorial note on the verdict.',
      ),
      x: 1560,
      y: 120,
    ),
    // Deterministic close-out: the reviewers' `review_node` findings become a
    // verdict + `review_summary`, and the association moves to
    // `awaiting_approval` (or auto-publishes when enabled on the workspace).
    PipelineStepDefinition(
      id: finalizeId,
      kind: StepKind.listen,
      bodyKey: BuiltInBodyKeys.prReviewFinalize,
      triggers: const [
        StepTrigger(sourceStepIds: [consolidateId]),
      ],
      config: const PipelineNodeConfig(
        label: 'Finalize review',
        inputKeys: ['review_space_id', 'consolidated_findings'],
        outputKey: 'review_verdict',
      ),
      x: 1820,
      y: 120,
    ),
    PipelineStepDefinition(
      id: notifyId,
      kind: StepKind.listen,
      bodyKey: BuiltInBodyKeys.notify,
      triggers: const [
        StepTrigger(sourceStepIds: [finalizeId]),
      ],
      config: const PipelineNodeConfig(
        label: 'Notify review complete',
        inputKeys: [
          'pr_number',
          'pr_title',
          'repo_full_name',
          'review_verdict',
        ],
        outputKey: 'review_notification',
        extras: {
          'title': 'Review ready for PR #{{pr_number}}',
          'body': '{{pr_title}}',
          'prTab': 'pr.reviewArtifact',
        },
      ),
      x: 2080,
      y: 120,
    ),
    PipelineStepDefinition(
      id: '$notifyId\$terminal',
      kind: StepKind.terminal,
      bodyKey: '_terminal_$notifyId',
      triggers: const [
        StepTrigger(sourceStepIds: [notifyId]),
      ],
    ),
  ];

  return PipelineDefinition(
    templateId: 'pr_review',
    workspaceId: workspaceId,
    name: 'PR review',
    description:
        "Opens the pull request's hidden review space (worktree checked out at "
        'the PR head), indexes the branch for semantic search, prepares review '
        'context, runs specialist reviewers, verifies findings, and consolidates '
        'a walkthrough and verdict.',
    isBuiltIn: true,
    inputs: [_repoFullNameInput(), _prNumberInput()],
    steps: List.unmodifiable(steps),
  );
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
    templateId: 'external_pr_welcome',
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

// Tier 0 / Tier 1 — Stale repository cleanup

/// Removes stale isolated worktrees via the deterministic `repos.cleanup`
/// body. The body picks its mode from the trigger payload: a `ticketId` (ticket
/// done/cancelled) or a PR (merged/closed) tears down that unit, while a manual
/// run or the weekly schedule sweeps the workspace.
///
/// The sweep reclaims three things, not just the first: worktrees whose
/// directory has vanished, worktrees whose SPACE no longer exists (deleting a
/// conversation fires `SpaceDeleted` → release, but an event missed while the
/// server was down leaves an intact worktree nothing would ever reclaim) and
/// orphan conversation FOLDERS — the per-agent overlays and their token-bearing
/// `.mcp.json` — left behind by a deleted space.
///
/// Keeps the `pr_merged_cleanup` templateId so existing workspaces' trigger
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
    templateId: 'pr_merged_cleanup',
    workspaceId: workspaceId,
    name: 'Stale repository cleanup',
    description:
        'Removes stale isolated worktrees. Fires on PR merged/closed and ticket done/cancelled (cleans '
        'up that unit), or on a manual run / weekly schedule — the sweep also '
        'reclaims worktrees and folders belonging to deleted conversations, '
        'including ones whose cleanup event was missed while the server was '
        'down.',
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
          'pr_body',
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
    templateId: 'cross_review',
    workspaceId: workspaceId,
    name: 'Cross-review (security / perf / a11y)',
    description:
        'Manual-run alternative to PR review with a security, performance, '
        'and accessibility focus. Takes repo_full_name + pr_number as input.',
    isBuiltIn: true,
    isEnabled: false,
    inputs: [_repoFullNameInput(), _prNumberInput()],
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
            'checks, then `git add -A && git commit`. Reply with a short '
            'summary of what you changed.',
      ),
      x: 560,
      y: 120,
    ),
    PipelineStepDefinition(
      id: openPrId,
      kind: StepKind.listen,
      bodyKey: BuiltInBodyKeys.promptAgent,
      triggers: const [
        StepTrigger(sourceStepIds: [implementId]),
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
            'committed in `{{repo_local_path}}` on branch '
            '`agent/{{ticket_id}}`.\n\n'
            '1. Push it: `git push -u origin agent/{{ticket_id}}`.\n'
            '2. Open a draft pull request with the `open_pull_request` tool: '
            'head `agent/{{ticket_id}}`, base the repository\'s default '
            'branch, title "{{ticket_title}}", body "Automated draft PR for '
            'ticket {{ticket_id}}.", draft true. Do not use `gh pr create`; it '
            'cannot open pull requests from the sandbox.\n\n'
            'If a pull request from that branch is already open (a re-run), '
            'do not open another one.\n\n'
            'Reply with ONLY the pull request number, digits only.',
      ),
      x: 840,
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
      x: 1120,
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
    templateId: 'ticket_to_pr',
    workspaceId: workspaceId,
    name: 'Ticket → draft PR',
    description:
        'Clones a fresh branch, has a coder agent implement the ticket, push '
        'it and open a draft PR (open_pull_request), self-reviews and posts '
        'the review. Provide repo_full_name, ticket_id, ticket_title, '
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
    templateId: 'pr_triage',
    workspaceId: workspaceId,
    name: 'PR triage (router)',
    description:
        'Classifies a PR (docs / security / standard) and routes to a tailored '
        'review, saving tokens on trivial PRs. Provide repo_full_name + pr_number.',
    isBuiltIn: true,
    isEnabled: false,
    inputs: [_repoFullNameInput(), _prNumberInput()],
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
    templateId: 'pre_merge_gate',
    workspaceId: workspaceId,
    name: 'Pre-merge approval gate',
    description:
        'Reviews a PR then pauses for lead approval, and comments the '
        'decision on the PR: ready for a person to merge, or changes '
        'requested. It never merges. Approve via approve_step, reject via '
        'reject_step. Provide repo_full_name + pr_number.',
    isBuiltIn: true,
    isEnabled: false,
    inputs: [_repoFullNameInput(), _prNumberInput()],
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
    // No repo: the drafter reshapes a commit log the `collect` step already
    // gathered. It used to mint a conversation that checked out every repo in
    // the workspace to write a changelog entry.
    _spaceStep(
      label: 'Create space for release notes #{{pr_number}}',
      spaceName: 'Release notes · PR #{{pr_number}}',
      agentIds: [agentIds.librarian],
    ),
    _afterSpace(
      PipelineStepDefinition(
        id: collectId,
        kind: StepKind.listen,
        bodyKey: BuiltInBodyKeys.bashScript,
        config: const PipelineNodeConfig(
          label: 'Collect commits',
          inputKeys: ['repo_full_name', 'pr_number'],
          outputKey: 'commit_log',
          timeoutMs: 120000,
          script:
              'set -euo pipefail\n'
              'REPO="{{repo_full_name}}"\n'
              'PR="{{pr_number}}"\n'
              'gh pr view "\$PR" --repo "\$REPO" '
              '--json title,commits '
              "--jq '.title, (.commits[].messageHeadline)' 2>/dev/null "
              '|| echo "(commit log unavailable)"',
        ),
        x: 280,
        y: 0,
      ),
    ),
    PipelineStepDefinition(
      id: draftId,
      kind: StepKind.listen,
      bodyKey: BuiltInBodyKeys.promptAgent,
      triggers: const [
        StepTrigger(sourceStepIds: [collectId]),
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
    templateId: 'release_notes',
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

// Meeting summarization — augment-my-notes

/// Augments a meeting's notes from its transcript, then persists
/// deterministically: agent returns one structured payload
/// (`{summary, enhancedNotes, actionItems[], decisions[]}`); three persist
/// steps write each part. Triggered on `MeetingRecordingStopped` and manual
/// re-run; transcript + notes arrive in the trigger payload as `{{...}}`.
/// Flow: `summarize` → parallel `save_notes` / `add_action_items` /
/// `add_decisions` → join. None marks the meeting `done` —
/// `MeetingSummaryReconciler` does on run terminal (success or failure).
/// Agent uses `submit_output` only (no meeting MCP tools); engine harvests
/// `meetingOutcome`.
PipelineDefinition _meetingSummarySeed({
  required String workspaceId,
  required BuiltInAgentIds agentIds,
}) {
  const diarizeId = 'diarize';
  const identifySpeakersId = 'identify_speakers';
  const updateTranscriptId = 'update_transcript';
  const assemblePlaybackId = 'assemble_playback';
  const summarizeId = 'summarize';
  const saveNotesId = 'save_notes';
  const actionItemsId = 'add_action_items';
  const decisionsId = 'add_decisions';
  final steps = <PipelineStepDefinition>[
    // No repo: summarizing a meeting reads a transcript and the user's notes,
    // nothing on disk. Its conversation used to be minted with no repo scope at
    // all, which meant checking out EVERY repo in the workspace to write notes.
    // `chat` mirrors the summarize step's own mode override — the room a step
    // runs in must not silently change the permissions it runs with.
    _spaceStep(
      label: 'Create space for {{title}} summary',
      // Placeholder LAST: a meeting with no title renders it empty, and
      // `renderStepLabel` drops a trailing separator but not a leading one — so
      // this degrades to "Meeting summary", never to "· meeting summary".
      spaceName: 'Meeting summary · {{title}}',
      agentIds: [agentIds.ceo],
      mode: 'chat',
      x: 0,
      y: 120,
    ),
    // Entry step: offline speaker diarization. Relabels the transcript's
    // "them" (or in-person mic) segments into individual speakers and rewrites
    // the `transcript` state the summarize step reads. No-op when no audio was
    // retained / the diarization models aren't installed — the original
    // transcript flows through unchanged.
    _afterSpace(
      PipelineStepDefinition(
        id: diarizeId,
        kind: StepKind.listen,
        bodyKey: BuiltInBodyKeys.meetingDiarize,
        config: const PipelineNodeConfig(
          label: 'Identify speakers',
          inputKeys: ['meeting_id', 'transcript'],
        ),
        x: 280,
        y: 120,
      ),
    ),
    // Cross-meeting recognition: matches each diarized speaker against the
    // workspace's saved voice profiles and auto-applies a confident match's
    // name. Sits between diarize and summarize so the recognized names flow into
    // the summary transcript. Best-effort — a no-op when there are no profiles.
    PipelineStepDefinition(
      id: identifySpeakersId,
      kind: StepKind.listen,
      bodyKey: BuiltInBodyKeys.meetingIdentifySpeakers,
      triggers: const [
        StepTrigger(sourceStepIds: [diarizeId]),
      ],
      config: const PipelineNodeConfig(
        label: 'Match known speakers',
        inputKeys: ['meeting_id', 'transcript'],
      ),
      x: 560,
      y: 120,
    ),
    // Runs in PARALLEL with summarize (both fan out from diarize): re-separates
    // the transcript into clean per-speaker turns from the diarization spans and
    // persists it. Decoupled from summarize so the cleaned transcript lands as
    // soon as it's ready instead of waiting on the (slow) summarizer agent.
    PipelineStepDefinition(
      id: updateTranscriptId,
      kind: StepKind.listen,
      bodyKey: BuiltInBodyKeys.meetingUpdateTranscript,
      triggers: const [
        StepTrigger(sourceStepIds: [diarizeId]),
      ],
      config: const PipelineNodeConfig(
        label: 'Update transcript',
        inputKeys: ['meeting_id', 'diarization_spans'],
      ),
      // Same column as its sibling fan-outs off diarize, stacked above them.
      x: 560,
      y: 0,
    ),
    // Folds the retained per-channel WAVs into mixed.wav for playback. Runs in
    // parallel with summarize (off the diarize fan-out); independent of the
    // agent, so playback is ready as soon as the recording is processed.
    PipelineStepDefinition(
      id: assemblePlaybackId,
      kind: StepKind.listen,
      bodyKey: BuiltInBodyKeys.meetingAssemblePlayback,
      triggers: const [
        StepTrigger(sourceStepIds: [diarizeId]),
      ],
      config: const PipelineNodeConfig(
        label: 'Assemble playback audio',
        inputKeys: ['meeting_id'],
      ),
      x: 560,
      y: -120,
    ),
    PipelineStepDefinition(
      id: summarizeId,
      kind: StepKind.listen,
      bodyKey: BuiltInBodyKeys.promptAgent,
      // Fans out from identify_speakers (not diarize) so any voice-profile names
      // it auto-applied are already in the transcript this step summarizes.
      triggers: const [
        StepTrigger(sourceStepIds: [identifySpeakersId]),
      ],
      config: PipelineNodeConfig(
        agentId: agentIds.ceo,
        label: 'Summarize meeting',
        inputKeys: const [
          'meeting_id',
          'title',
          'user_notes',
          'transcript',
          'workspace_id',
        ],
        outputKey: 'meeting_outcome',
        outputSchema: MeetingOutcome.schema,
        timeoutMs: 1800000,
        // Run as a plain task agent (`chat`), not the promptAgent default of
        // `review`. Review/plan modes map to Claude's `--permission-mode plan`,
        // which is read-only — wrong for a content-generation step. The agent
        // returns its structured result via `submit_output`; there is no
        // ticket. NOTE: the resolver reads `extras['mode']` (see
        // `_resolveMode`), so the key MUST be `mode`, not
        // `conversationMode`, or the override is silently ignored.
        extras: {'mode': 'chat', ..._inRunSpace('Meeting summary')},
        prompt:
            'You are augmenting meeting notes for the meeting titled '
            '"{{title}}".\n\n'
            'Below is the speaker-tagged transcript and the user\'s own rough '
            'live notes. ME = the user running this app. The other participants '
            'appear either as THEM or, when speaker diarization has run, as '
            'distinct labels like "Person 1" / "Person 2" (or names the user '
            'assigned) — treat each distinct label as a different person. Read '
            'both, then produce a faithful, well-structured result. '
            'Expand the user\'s rough notes using the transcript, KEEP every '
            'point the user wrote (never drop their notes) and do NOT '
            'invent facts unsupported by the transcript or the notes.\n\n'
            'Return your result as the `output` argument to the '
            '`submit_output` tool — a single JSON object with these keys '
            '(do NOT wrap it in a "result" key and do NOT call any '
            'other tool):\n'
            '  - "title": a string — a concise 3-7 word title derived from the '
            'content (e.g. "Q3 roadmap planning"). Omit if the transcript is '
            'too thin to title confidently.\n'
            '  - "summary": a string — a 1-3 sentence executive summary. Keep '
            'it clean: do NOT list decisions or action items here.\n'
            '  - "enhancedNotes": a string of clean meeting notes in markdown, '
            'the narrative only — again, no decisions / action-items section.\n'
            '  - "actionItems": an array of objects, one per concrete follow-up '
            'task, each {"text": "<the action>", "owner": "<who owns it, or '
            'omit>"}. Use [] if there are none.\n'
            '  - "decisions": an array of strings, one per decision the group '
            'reached. Use [] if there are none.\n'
            '  - "speakerNames": an object mapping a speaker label that appears '
            'in the transcript (e.g. "Person 1") to that person\'s real name — '
            'but ONLY when the transcript explicitly reveals it (someone says '
            '"Hi, I\'m Dana", "this is Dana", or another speaker addresses them '
            'by name). Never guess from role or context. Omit any speaker whose '
            'name is not explicitly stated and use {} when none are. Do not map '
            '"ME" — that is the user.\n'
            '  - "transcriptCorrections": an optional array of '
            '{"find": "<verbatim ASR phrase>", "replace": "<corrected term>"} '
            'objects fixing ONLY clear speech-recognition errors on technical '
            'terms, acronyms, product/tool names, or proper nouns (e.g. '
            '"Cold Rabbit" -> "CodeRabbit", "M C P" -> "MCP", "Depend about" -> '
            '"Dependabot"). For ambiguous common words (e.g. "Cloud" meant as '
            '"Claude"), include 2-4 surrounding words in "find" so only that '
            'specific phrase changes. Never paraphrase or rewrite grammar. '
            'Use [] when no corrections are needed.\n\n'
            'If template instructions are provided below, follow them for the '
            'structure, emphasis and tone of the notes:\n'
            r'<instructions>{{$trigger.summary_instructions}}</instructions>'
            '\n\n'
            '<user_notes>\n{{user_notes}}\n</user_notes>\n\n'
            '<transcript>\n{{transcript}}\n</transcript>',
      ),
      x: 840,
      y: 120,
    ),
    PipelineStepDefinition(
      id: saveNotesId,
      kind: StepKind.listen,
      bodyKey: BuiltInBodyKeys.meetingSaveNotes,
      triggers: const [
        StepTrigger(sourceStepIds: [summarizeId, updateTranscriptId]),
      ],
      config: const PipelineNodeConfig(
        label: 'Save notes',
        inputKeys: ['meeting_id', 'meeting_outcome'],
      ),
      x: 1120,
      y: 0,
    ),
    PipelineStepDefinition(
      id: actionItemsId,
      kind: StepKind.listen,
      bodyKey: BuiltInBodyKeys.meetingAddActionItems,
      triggers: const [
        StepTrigger(sourceStepIds: [summarizeId]),
      ],
      config: const PipelineNodeConfig(
        label: 'Add action items',
        inputKeys: ['meeting_id', 'meeting_outcome'],
      ),
      x: 1120,
      y: 120,
    ),
    PipelineStepDefinition(
      id: decisionsId,
      kind: StepKind.listen,
      bodyKey: BuiltInBodyKeys.meetingAddDecisions,
      triggers: const [
        StepTrigger(sourceStepIds: [summarizeId]),
      ],
      config: const PipelineNodeConfig(
        label: 'Add decisions',
        inputKeys: ['meeting_id', 'meeting_outcome'],
      ),
      x: 1120,
      y: 240,
    ),
    // Joins the three parallel persist steps AND the parallel transcript-update
    // step: the run completes only once every source has finished (downstream
    // planner requires every sourceStepId to be terminal). The meeting is
    // finalized to `done` by MeetingSummaryReconciler.
    PipelineStepDefinition(
      id: 'meeting\$terminal',
      kind: StepKind.terminal,
      bodyKey: '_terminal_meeting',
      triggers: const [
        StepTrigger(
          sourceStepIds: [
            saveNotesId,
            actionItemsId,
            decisionsId,
            updateTranscriptId,
            assemblePlaybackId,
          ],
        ),
      ],
    ),
  ];

  return PipelineDefinition(
    templateId: 'meeting_summary',
    workspaceId: workspaceId,
    name: 'Meeting summarization',
    description:
        'Augments your live meeting notes from the transcript and persists a '
        'clean summary, the enhanced notes and structured action items + '
        'decisions to their own records. Runs automatically when a recording '
        'stops, or on demand via "Re-run summary".',
    isBuiltIn: true,
    inputs: [
      PipelineInput(key: 'meeting_id', label: 'Meeting ID', required: true),
      PipelineInput(key: 'title', label: 'Meeting title'),
      PipelineInput(
        key: 'user_notes',
        label: 'Your notes',
        type: PipelineInputType.multiline,
      ),
      PipelineInput(
        key: 'transcript',
        label: 'Transcript',
        type: PipelineInputType.multiline,
      ),
    ],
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
    templateId: 'dep_audit',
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
  const summarizeId = 'summarize';
  const postId = 'post';

  final steps = <PipelineStepDefinition>[
    // No repo: the digest reshapes JSON `gh pr list` already returned. On the
    // scheduled trigger there is no `repoId` in the payload either, so the old
    // per-step room fell back to cloning the whole workspace — nightly.
    _spaceStep(
      label: 'Create space for {{repo_name}} PR digest',
      spaceName: 'PR digest · {{repo_name}}',
      agentIds: [agentIds.librarian],
    ),
    _afterSpace(
      PipelineStepDefinition(
        id: gatherId,
        kind: StepKind.listen,
        bodyKey: BuiltInBodyKeys.bashScript,
        config: const PipelineNodeConfig(
          label: 'Gather PRs',
          inputKeys: ['repo_full_name'],
          outputKey: 'pr_json',
          timeoutMs: 120000,
          script:
              'set -euo pipefail\n'
              'gh pr list --repo "{{repo_full_name}}" --state open '
              '--json number,title,author,updatedAt,isDraft '
              '--limit 50 2>/dev/null || echo "[]"',
        ),
        x: 280,
        y: 0,
      ),
    ),
    PipelineStepDefinition(
      id: summarizeId,
      kind: StepKind.listen,
      bodyKey: BuiltInBodyKeys.promptAgent,
      triggers: const [
        StepTrigger(sourceStepIds: [gatherId]),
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
      x: 560,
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
      x: 840,
      y: 0,
    ),
    PipelineStepDefinition(
      id: 'digest\$terminal',
      kind: StepKind.terminal,
      bodyKey: '_terminal_digest',
      triggers: const [
        StepTrigger(sourceStepIds: [postId]),
      ],
    ),
  ];

  return PipelineDefinition(
    templateId: 'pr_digest',
    workspaceId: workspaceId,
    name: 'PR digest',
    description:
        'Gathers open PRs and posts a stand-up digest to a space. Pair with a '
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
/// The agentless built-in code-indexing template for [workspaceId]. Exposed so
/// it can be ensured independently of the agent-based templates (e.g. a startup
/// re-seed for workspaces created before the template existed).
PipelineDefinition indexCodeTemplate(String workspaceId) =>
    _triggerFirst(_indexCodeSeed(workspaceId: workspaceId));

/// The `skill_analysis` builtin (the skills antivirus as a pipeline): one
/// agentless scan step over the workspace's installed skills. Agentless, so
/// like `index_code` it is always ensured — even for workspaces whose
/// specialist agents aren't available.
PipelineDefinition skillAnalysisTemplate(String workspaceId) => _triggerFirst(
  PipelineDefinition(
    templateId: SkillAnalysisTemplate.id,
    workspaceId: workspaceId,
    name: 'Skill analysis',
    description:
        'Re-scans installed skills with the antivirus (static rules + '
        'capability manifest) and enforces quarantines. Runs when a skill is '
        'installed, updated, edited, or changed on disk — disable this '
        'template to stop the automatic runs.',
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
        id: SkillAnalysisTemplate.scanStepId,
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
      // same skill. Every seed needs one; `builtin_template_seeds_test.dart`
      // pins that.
      PipelineStepDefinition(
        id: '${SkillAnalysisTemplate.scanStepId}\$terminal',
        kind: StepKind.terminal,
        bodyKey: '_terminal_${SkillAnalysisTemplate.scanStepId}',
        triggers: const [
          StepTrigger(sourceStepIds: [SkillAnalysisTemplate.scanStepId]),
        ],
      ),
    ]),
  ),
);

/// The one stream `index_code` works in. Named once because the space node
/// opens it and the `analyze` step reuses it BY TITLE — two spellings would
/// leave the room holding two conversations.
const String _analysisConversationTitle = 'Architecture analysis';

PipelineDefinition _indexCodeSeed({
  required String workspaceId,
  String? librarianAgentId,
}) {
  final indexStep = PipelineStepDefinition(
    id: IndexCodeTemplate.indexStepId,
    kind: StepKind.listen,
    bodyKey: BuiltInBodyKeys.indexCode,
    config: const PipelineNodeConfig(
      label: 'Index repository code',
      inputKeys: ['workspace_id', 'repo_id', 'repo_local_path'],
      outputKey: 'index_summary',
      timeoutMs: 1800000,
    ),
    x: 0,
    y: 0,
  );

  final steps = <PipelineStepDefinition>[];

  // When a librarian agent is available, dispatch it to study the freshly
  // indexed code and record durable architecture/feature facts in memory.
  // (The indexing step itself writes no facts — only the code graph.)
  if (librarianAgentId != null) {
    steps.add(indexStep);
    // The room opens off the indexer, not before it: a run only earns a
    // conversation — and the copy-on-write checkout of the indexed repo that
    // comes with it — once there is a graph for the librarian to read.
    //
    // It opens holding the librarian's stream, under the same title the
    // `analyze` step names, which is what keeps the room at ONE conversation.
    // The analysis takes minutes; a room with no stream at all mints an
    // untitled standing one the moment anything reads it (the sidebar, the
    // step-detail panel), and the run then shows two conversations where the
    // work only ever happened in one.
    steps.add(
      _spaceStep(
        label: 'Create space for {{repo_name}} analyse',
        spaceName: 'Architecture analysis · {{repo_name}}',
        agentIds: [librarianAgentId],
        repoIds: const ['{{repo_id}}'],
        conversationTitle: _analysisConversationTitle,
        after: const [IndexCodeTemplate.indexStepId],
        x: 280,
      ),
    );
    steps.add(
      PipelineStepDefinition(
        id: 'analyze',
        kind: StepKind.listen,
        bodyKey: BuiltInBodyKeys.promptAgent,
        triggers: const [
          StepTrigger(sourceStepIds: [_spaceStepId]),
        ],
        config: PipelineNodeConfig(
          agentId: librarianAgentId,
          label: 'Analyze architecture',
          inputKeys: const [
            'workspace_id',
            'repo_id',
            'repo_local_path',
            'index_summary',
          ],
          // The room the `space` step opened owns the checkout — scoped to the
          // repo being indexed — so this node declares no `repoIds` of its own.
          extras: _inRunSpace(_analysisConversationTitle),
          outputKey: 'analysis',
          prompt:
              'The repository (id: {{repo_id}}) was just (re-)indexed into the '
              'code graph for workspace {{workspace_id}}. This pipeline runs on '
              'EVERY index, so your job is to RECONCILE existing workspace '
              'memory with the current state of the code — never to blindly '
              're-state what is already recorded (that accumulates '
              'near-duplicate facts).\n\n'
              '1. Review what is already known: call search_memory (and '
              'list_policies) for workspace {{workspace_id}} to load the '
              'existing architecture/feature facts and policies, with their '
              'ids.\n'
              '2. Study the current code with the code tools (search_code, '
              'code_symbol, code_callers, code_callees, code_impact) — always '
              'pass workspace_id: {{workspace_id}} and repo_id: {{repo_id}} so '
              'you query this workspace\'s graph.\n'
              '3. Reconcile:\n'
              '   • If an existing fact is now OUTDATED or contradicted, record '
              'the corrected fact with propose_fact, then call supersede_fact '
              '(fact_id: <old>, superseding_fact_id: <new>) so the stale one '
              'stops surfacing.\n'
              '   • If several existing facts are DUPLICATES of each other (the '
              'same knowledge worded differently — common after repeated '
              'indexing), keep the single clearest one and supersede the rest '
              'with supersede_fact, pointing each redundant fact at the '
              'keeper\'s id.\n'
              '   • If an existing policy no longer holds, call supersede_policy '
              '(policy_id: <old>); if a corrected rule still applies, '
              'propose_policy the new one.\n'
              '   • If an existing fact/policy is still accurate, LEAVE IT — do '
              'NOT re-propose it.\n'
              '   • Only propose genuinely NEW, durable, high-signal knowledge '
              'not already captured: overall architecture and layering, the '
              'main features and capabilities, key modules and their '
              'responsibilities, important entry points and notable '
              'conventions or patterns.\n\n'
              'Use appropriate domains (e.g. architecture, features) for '
              'workspace {{workspace_id}}. Focus on lasting, high-level '
              'understanding — not file-by-file detail.',
        ),
        x: 560,
        y: 0,
      ),
    );
    steps.add(
      PipelineStepDefinition(
        id: 'analyze\$terminal',
        kind: StepKind.terminal,
        bodyKey: '_terminal_analyze',
        triggers: const [
          StepTrigger(sourceStepIds: ['analyze']),
        ],
      ),
    );
  } else {
    // No agent, so no conversation: the agentless form indexes and stops.
    steps.add(indexStep);
    steps.add(
      PipelineStepDefinition(
        id: 'index\$terminal',
        kind: StepKind.terminal,
        bodyKey: '_terminal_index',
        triggers: const [
          StepTrigger(sourceStepIds: ['index']),
        ],
      ),
    );
  }

  return PipelineDefinition(
    templateId: IndexCodeTemplate.id,
    workspaceId: workspaceId,
    name: 'Index repository code',
    description: librarianAgentId != null
        ? "Parses a repository's source with tree-sitter into a code graph "
              '(symbols + edges) for code search, then dispatches the librarian '
              'to record architecture & feature facts. Triggered when a repo is '
              'added; safe to re-run (incremental).'
        : "Parses a repository's source with tree-sitter into a code graph "
              '(symbols + edges) for code search. Triggered when a repo is '
              'added; safe to re-run (incremental).',
    isBuiltIn: true,
    // Indexing is the one built-in that is CPU-bound end to end (walk + hash,
    // tree-sitter extraction, ONNX embedding, then a batched write against the
    // workspace's single DB connection). Adding a repo to a workspace that
    // already has several fires one run per repo, and running them at once
    // fights over the same cores and the same writer. Capped at one: the extra
    // runs queue and go through back to back, which finishes sooner than N
    // contending and leaves the machine usable meanwhile.
    maxParallelRuns: 1,
    inputs: [
      PipelineInput(
        key: 'repo_id',
        label: 'Repository',
        type: PipelineInputType.repo,
        required: true,
        helpText: 'Pick a repository in this workspace to index.',
      ),
    ],
    steps: List.unmodifiable(steps),
  );
}
