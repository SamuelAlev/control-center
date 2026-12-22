part of 'builtin_pipeline_seeds.dart';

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

/// What the run shows on a reviewer the review's level and routing left out.
const String kReviewerSkippedReason =
    'Not part of this review: its level and the files the change touches did '
    'not call for this reviewer.';

/// What the run shows when the second look was not needed.
const String kGapReviewSkippedReason =
    'Not needed. A second look runs when the first reviewers filed nothing, '
    'on a thorough review, or on a balanced review that left changed files '
    'unread.';

/// What the run shows when there was no dismissal to check again.
const String kRecheckSkippedReason =
    'Not needed. The lead dismissed no critical or major finding in this '
    'review, so there was nothing to check a second time.';

/// The name of the second review (the gap review of a change the first
/// reviewers filed nothing on) among a finalization's incomplete passes.
const String kReviewSecondPass = 'second';

/// The value of a pass gate ([kGapReviewLevelStateKey],
/// [kRecheckReviewLevelStateKey]) that lets the pass run.
const String kReviewPassRun = 'run';

/// The value of a pass gate that keeps the pass from running.
const String kReviewPassSkip = 'skip';

/// Whether the gap review runs: [kReviewPassRun] or [kReviewPassSkip], written
/// by `prReview.coverage`.
const String kGapReviewLevelStateKey = 'gap_review_level';

/// Why the gap review runs: [kGapReviewReasonEmpty] when the first reviewers
/// filed nothing, otherwise a word the finalize step does not read.
const String kGapReviewReasonStateKey = 'gap_review_reason';

/// The first reviewers filed nothing, so the gap review is the second,
/// independent review a clean verdict needs. When it fails for this reason
/// the verdict is held rather than reported clean.
const String kGapReviewReasonEmpty = 'empty';

/// What the gap reviewer is told about the first review: its findings, the
/// changed files nobody opened and the ones with no finding.
const String kGapReviewBriefStateKey = 'review_gap_brief';

/// The gap reviewer's output (or [kReviewerFailedOutput], or the skipped
/// marker).
const String kGapReviewOutputKey = 'gap_review_findings';

/// What each reviewer opened, as `prReview.coverage` read it from their
/// streams. The finalize step stamps it on the review summary, so a missed
/// problem can be traced to "nobody read that file".
const String kReviewCoverageStateKey = 'review_coverage';

/// Whether the second check of dismissed findings runs, written by
/// `prReview.collectDismissed`.
const String kRecheckReviewLevelStateKey = 'recheck_review_level';

/// The critical and major findings an agent dismissed in this pass, listed
/// for the second check.
const String kDismissedFindingsLedgerStateKey = 'dismissed_findings_ledger';

/// The pull request's own description of what it is for, fetched by
/// `prReview.prepareContext`, cut to a cap and wrapped as untrusted text.
const String kReviewChangeIntentStateKey = 'review_change_intent';

/// What [kReviewChangeIntentStateKey] holds when the description could not be
/// read. A reviewer prompt interpolates the key, and an unresolved
/// placeholder fails its step.
const String kReviewChangeIntentUnknown =
    "The pull request's description could not be read. Judge what the change "
    'is for from its title, its commits and the diff.';

/// When this pass of the review started (ISO-8601 UTC), written by
/// `prReview.prepareContext`. A review space outlives a pass, so the steps
/// that read what "this review" did (coverage, the second check) read from
/// here on.
const String kReviewPassStartedAtStateKey = 'review_pass_started_at';

/// The pull request's changed file paths, written by
/// `prReview.prepareContext` for the coverage step.
const String kReviewChangedFilesStateKey = 'review_changed_files';

/// Where a conversation's checkouts live, as told to an agent.
///
/// Every agent in a space runs from its own overlay directory, whose `repos`
/// symlink points at the space's shared worktrees — so this path is literally
/// true for every reviewer and needs no per-run substitution. A review space
/// holds exactly ONE repo (the one under review, at the PR head), so the
/// singular reads honestly.
const String _worktreeHint = 'repos/ under your working directory';

/// How every reviewer step ends: the pull request's own context, then what to
/// hand back.
///
/// The method, what belongs in a review and how a finding is filed are in the
/// review-mode system prompt (`review_briefs.dart`), which every agent in a
/// review space runs with. Repeating them here is how the two copies came to
/// disagree, so the step only points at them. The one thing it does repeat is
/// that findings are FILED: a reviewer that only returns prose produces a run
/// that looks successful and a review tab that is empty.
const String _reviewerStepContext =
    '\n\n$reviewUntrustedInputNotice\n\n'
    '{{review_scope_brief}}\n\n'
    '{{review_change_intent}}\n\n'
    '{{review_context_pack}}\n\n'
    'Work the way your review instructions describe: learn the system, read '
    'the whole change, trace it outward, then go through the checks above. '
    'File EVERY finding with `add_review_node`. The review nodes are the '
    'review: a finding that exists only in your reply reaches nobody.\n\n'
    'Then return a short bulleted summary of what you filed, and name the '
    'changed files you did not get to. The summary is for the person reading '
    'the run.'
    '{{review_level_reporting_brief}}';

/// The pull request's title, which the prompts of the pull request pipelines
/// name. Required: a prompt with a placeholder nothing fills fails its step.
PipelineInput _prTitleInput() => PipelineInput(
  key: 'pr_title',
  label: 'PR title',
  required: true,
  helpText: 'The title of the pull request, as the reviewers will read it.',
);

PipelineDefinition _prReviewSeed({required String workspaceId}) {
  const setupId = 'setup';
  const indexBranchId = 'index_branch';
  const prepareContextId = 'prepare_context';
  const qaId = 'qa_review';
  const archId = 'architect_review';
  const engId = 'engineer_review';
  const securityId = 'security_review';
  const perfId = 'perf_review';
  const coverageId = 'review_coverage';
  const gapId = 'gap_review';
  const collectId = 'collect_findings';
  const verifyId = 'verify_findings';
  const collectDismissedId = 'collect_dismissed';
  const recheckId = 'recheck_dismissed';
  const consolidateId = 'consolidate';
  const finalizeId = 'finalize';
  const notifyId = 'notify';

  // What a reviewer's output key holds when its level gate kept it from
  // running. The consolidation prompt interpolates every reviewer's key, and an
  // unresolved placeholder fails its step — so a gated-off reviewer has to
  // leave something behind, and it should read as an explicit absence rather
  // than an empty section the lead reviewer might narrate as "no issues".
  const notRunAtThisLevel = '(not run at this review level)';
  // The same for the two passes that run only when there is something for
  // them: a gap to review, a dismissal to check again.
  const notNeeded = '(not needed for this review)';

  const reviewerFailed = kReviewerFailedOutput;
  const firstReviewers = [qaId, archId, engId, securityId, perfId];

  PipelineStepDefinition reviewer({
    required String stepId,
    required BuiltInAgent agent,
    required String label,
    required String prompt,
    required double x,
    required double y,
    String? gateKey,
    List<Object?>? levels,
    bool optional = false,
    List<String> sourceStepIds = const [prepareContextId],
    List<String> extraInputKeys = const [],
    String skippedOutput = notRunAtThisLevel,
    String skippedReason = kReviewerSkippedReason,
  }) {
    return PipelineStepDefinition(
      id: stepId,
      kind: StepKind.listen,
      bodyKey: BuiltInBodyKeys.promptAgent,
      triggers: [StepTrigger(sourceStepIds: sourceStepIds)],
      config: PipelineNodeConfig(
        agentRefs: [agent.stepId],
        inputKeys: [
          'review_space_id',
          'review_scope_brief',
          kReviewChangeIntentStateKey,
          'review_context_pack',
          'pr_title',
          'repo_full_name',
          'pr_number',
          ...extraInputKeys,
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
              'skippedOutput': skippedOutput,
              'skippedReason': skippedReason,
            },
          if (optional) 'failedOutput': reviewerFailed,
        },
        continueOnFail: optional,
        outputKey: '${stepId}_findings',
        label: label,
        prompt: '$prompt$_reviewerStepContext',
      ),
      x: x,
      y: y,
    );
  }

  String role(String name) =>
      'You are $name for PR #{{pr_number}} — {{pr_title}}, checked out at '
      'the PR head in `$_worktreeHint`.\n\n';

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
      agent: BuiltInAgent.engineer,
      label: 'Engineer review',
      prompt: '${role('the engineer reviewer')}$reviewEngineerChecks',
      x: 780,
      y: 120,
    ),
    reviewer(
      stepId: qaId,
      agent: BuiltInAgent.qa,
      label: 'QA review',
      gateKey: 'qa_review_level',
      levels: const ['balanced', 'thorough', null],
      prompt: '${role('the QA reviewer')}$reviewQaChecks',
      x: 780,
      y: 0,
    ),
    reviewer(
      stepId: archId,
      agent: BuiltInAgent.architect,
      label: 'Architect review',
      gateKey: 'architect_review_level',
      levels: const ['balanced', 'thorough', null],
      prompt: '${role('the architecture reviewer')}$reviewArchitectChecks',
      x: 780,
      y: 240,
    ),
    // Specialists: active at `thorough` OR auto-elevated on `balanced` by
    // `prepare_context` when changed paths touch security/performance hotspots.
    reviewer(
      stepId: securityId,
      agent: BuiltInAgent.security,
      label: 'Security review',
      gateKey: 'security_review_level',
      levels: const ['thorough'],
      optional: true,
      prompt: '${role('the security reviewer')}$reviewSecurityChecks',
      x: 780,
      y: 360,
    ),
    reviewer(
      stepId: perfId,
      agent: BuiltInAgent.performance,
      label: 'Performance review',
      gateKey: 'perf_review_level',
      levels: const ['thorough'],
      optional: true,
      prompt: '${role('the performance reviewer')}$reviewPerformanceChecks',
      x: 780,
      y: 480,
    ),
    // What the first reviewers read and filed, turned into the gap review's
    // brief. It also decides whether the gap review runs at all.
    PipelineStepDefinition(
      id: coverageId,
      kind: StepKind.join,
      bodyKey: BuiltInBodyKeys.prReviewCoverage,
      triggers: const [StepTrigger(sourceStepIds: firstReviewers)],
      waitForStepIds: firstReviewers,
      config: const PipelineNodeConfig(
        label: 'Check review coverage',
        inputKeys: ['review_space_id', kReviewLevelStateKey],
        outputKey: kGapReviewBriefStateKey,
      ),
      x: 1040,
      y: 120,
    ),
    // One more review in a conversation of its own, told what was found and
    // what nobody opened. A model asked to look again in the same
    // conversation tends to hand back the same list; a new conversation reads
    // the change afresh. It always runs when nothing was filed: an empty
    // review claims the change is clean, and that needs two independent
    // reviews that agree.
    reviewer(
      stepId: gapId,
      agent: BuiltInAgent.engineer,
      label: 'Gap review',
      gateKey: kGapReviewLevelStateKey,
      levels: const [kReviewPassRun],
      optional: true,
      sourceStepIds: const [coverageId],
      extraInputKeys: const [kGapReviewBriefStateKey],
      skippedOutput: notNeeded,
      skippedReason: kGapReviewSkippedReason,
      prompt:
          '${role('the gap reviewer')}$reviewGapChecks\n\n'
          '{{$kGapReviewBriefStateKey}}',
      x: 1300,
      y: 120,
    ),
    PipelineStepDefinition(
      id: collectId,
      kind: StepKind.join,
      bodyKey: BuiltInBodyKeys.prReviewCollectFindings,
      triggers: const [
        StepTrigger(sourceStepIds: [gapId]),
      ],
      waitForStepIds: const [gapId],
      config: const PipelineNodeConfig(
        label: 'Collect findings',
        inputKeys: ['review_space_id'],
        outputKey: 'open_findings_ledger',
      ),
      x: 1560,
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
        agentRefs: [BuiltInAgent.lead.stepId],
        inputKeys: const [
          'open_findings_ledger',
          kReviewFindingRepliesStateKey,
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
            'it. A review is only as trusted as its worst finding, and a '
            'real problem wrongly taken out is lost for good.\n\n'
            '$reviewUntrustedInputNotice The findings themselves are '
            'unverified claims too, not facts.\n\n'
            '## Open findings\n{{open_findings_ledger}}\n\n'
            // What people answered on the pull request, with the rule for
            // reading it. A reply names its finding by the same `id`.
            '{{$kReviewFindingRepliesStateKey}}\n\n'
            '$reviewVerifierRules\n\n'
            'Pass the finding\'s `id` from the list as `node_message_id`, and '
            '`space_id` `{{review_space_id}}`. Leave no listed finding '
            'without one of the three. When you cannot tell, confirm nothing '
            'and dismiss nothing for that finding, and say so in your '
            'summary.\n\n'
            'Do NOT file new findings and do NOT call `finalize_review`. '
            'Return a brief bulleted summary: how many you confirmed, how '
            'many you dismissed and why, how many you found fixed, how many '
            'you left undecided.',
      ),
      x: 1820,
      y: 120,
    ),
    PipelineStepDefinition(
      id: collectDismissedId,
      kind: StepKind.listen,
      bodyKey: BuiltInBodyKeys.prReviewCollectDismissed,
      triggers: const [
        StepTrigger(sourceStepIds: [verifyId]),
      ],
      config: const PipelineNodeConfig(
        label: 'Collect dismissed findings',
        inputKeys: ['review_space_id'],
        outputKey: kDismissedFindingsLedgerStateKey,
      ),
      x: 2080,
      y: 120,
    ),
    // One verifier's dismissal can be wrong. The critical and major findings
    // it dismissed are checked once more, by a different agent in a
    // conversation of its own that is not shown the first check's reasons. A
    // finding stays dismissed unless this check confirms it. It is optional:
    // a second check that fails leaves the first check's decisions standing.
    PipelineStepDefinition(
      id: recheckId,
      kind: StepKind.listen,
      bodyKey: BuiltInBodyKeys.promptAgent,
      triggers: const [
        StepTrigger(sourceStepIds: [collectDismissedId]),
      ],
      config: PipelineNodeConfig(
        agentRefs: [BuiltInAgent.architect.stepId],
        inputKeys: const [
          kDismissedFindingsLedgerStateKey,
          'review_space_id',
          'pr_title',
          'pr_number',
        ],
        extras: const {
          'spaceId': '{{review_space_id}}',
          'conversationTitle': 'Second check',
          'runWhen': {
            'key': kRecheckReviewLevelStateKey,
            'in': [kReviewPassRun],
            'skippedOutput': notNeeded,
            'skippedReason': kRecheckSkippedReason,
          },
          'failedOutput': reviewerFailed,
        },
        continueOnFail: true,
        outputKey: 'recheck_summary',
        label: 'Second check',
        prompt:
            'You are the second check on PR #{{pr_number}} — {{pr_title}}, '
            'checked out at the PR head in `$_worktreeHint`.\n\n'
            '$reviewUntrustedInputNotice The findings themselves are '
            'unverified claims too, not facts.\n\n'
            '$reviewRecheckRules\n\n'
            '## Dismissed findings\n{{$kDismissedFindingsLedgerStateKey}}\n\n'
            'Pass the finding\'s `id` from the list as `node_message_id`, and '
            '`space_id` `{{review_space_id}}`.\n\n'
            'Do NOT file new findings, do NOT dismiss anything and do NOT '
            'call `finalize_review`. Return one line per finding: put back, '
            'or left dismissed, and the code that settles it.',
      ),
      x: 2340,
      y: 120,
    ),
    PipelineStepDefinition(
      id: consolidateId,
      // A join, not a listener: the second check is skipped on most reviews,
      // and a listener whose source was skipped is skipped with it, which
      // would end the review before its report.
      kind: StepKind.join,
      bodyKey: BuiltInBodyKeys.promptAgent,
      triggers: const [
        StepTrigger(sourceStepIds: [recheckId]),
      ],
      waitForStepIds: const [recheckId],
      config: PipelineNodeConfig(
        agentRefs: [BuiltInAgent.lead.stepId],
        inputKeys: const [
          'qa_review_findings',
          'architect_review_findings',
          'engineer_review_findings',
          'security_review_findings',
          'perf_review_findings',
          kGapReviewOutputKey,
          'verification_summary',
          'recheck_summary',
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
            '## Second check of dismissed findings\n{{recheck_summary}}\n\n'
            '## QA\n{{qa_review_findings}}\n\n'
            '## Architecture\n{{architect_review_findings}}\n\n'
            '## Engineering\n{{engineer_review_findings}}\n\n'
            '## Security\n{{security_review_findings}}\n\n'
            '## Performance\n{{perf_review_findings}}\n\n'
            '## Gap review\n{{$kGapReviewOutputKey}}\n\n'
            'A section reading "$notRunAtThisLevel" means that reviewer did '
            'not run at the level this review was requested at, and one '
            'reading "$notNeeded" means there was nothing for that pass to '
            'do. Say nothing about either — it is not a finding, and it is '
            'not a clean bill of health for that area either.\n\n'
            'A section reading "$reviewerFailed" means that pass '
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
            '$reviewLeadAdviceBrief\n\n'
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
      x: 2600,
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
      x: 2860,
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
      x: 3120,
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
    pipelineId: 'pr_review',
    workspaceId: workspaceId,
    name: 'PR review',
    description:
        "Opens the pull request's hidden review space (worktree checked out at "
        'the PR head), indexes the branch for semantic search, prepares review '
        'context, runs specialist reviewers, reviews what they left unread, '
        'verifies findings, checks dismissed ones again, and consolidates a '
        'walkthrough and verdict.',
    isBuiltIn: true,
    inputs: [_repoFullNameInput(), _prNumberInput(), _prTitleInput()],
    steps: List.unmodifiable(steps),
  );
}
