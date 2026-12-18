import 'package:cc_domain/features/pipelines/domain/builtin/builtin_pipeline_seeds.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_definition.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_input.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_node_config.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_run_status.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_step_definition.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_step_status.dart';
import 'package:cc_domain/features/pipelines/domain/entities/step_kind.dart';
import 'package:cc_domain/features/pipelines/domain/entities/step_trigger.dart';
import 'package:cc_server_core/src/demo/demo_world.dart';

/// Demo-only pipeline id. Not a product built-in: the seeder upserts it after
/// the built-in prune, and [kDemoPipelineIds] keeps the prune from
/// deleting it on the next pass.
const String kDemoReleaseChecksPipelineId = 'release_checks';

/// Shell steps and a file gate, so a demo run has something other than agent
/// prompts to open: the script that ran, and the transcript it printed.
///
/// Fictional. Nothing here executes — pipeline execution is refused on the
/// demo host. The graph exists so the run page has nodes whose input and
/// output are worth reading.
PipelineDefinition demoReleaseChecksPipeline(String workspaceId) {
  const fetchId = 'fetch';
  const testsId = 'run_tests';
  const analyzeId = 'analyze';
  const gateId = 'budget_gate';
  const diffId = 'diff_budget';
  const noteId = 'note_missing';
  const terminalId = 'checks\$terminal';

  const fetchScript =
      'set -euo pipefail\n'
      'cd "{{repo_local_path}}"\n'
      'git fetch --quiet origin\n'
      'git switch --detach origin/main\n'
      'pwd';
  const testScript =
      'set -euo pipefail\n'
      'cd "{{repo_local_path}}"\n'
      'python -m pytest -q --tb=line';
  const analyzeScript =
      'set -euo pipefail\n'
      'cd "{{repo_local_path}}"\n'
      'python -m compileall -q .\n'
      'echo "compileall: ok"';
  const diffScript =
      'set -euo pipefail\n'
      'cd "{{repo_local_path}}"\n'
      'git diff origin/main -- evalkit/budget.py';
  const noteScript =
      'set -euo pipefail\n'
      'cd "{{repo_local_path}}"\n'
      'echo "evalkit/budget.py is not in this checkout"';

  return PipelineDefinition(
    pipelineId: kDemoReleaseChecksPipelineId,
    workspaceId: workspaceId,
    name: 'Release checks',
    description:
        'Agentless cut checks. Fetches the checkout, runs the suite and a '
        'compile in parallel, then branches on whether evalkit/budget.py is '
        'present.',
    inputs: [
      PipelineInput(
        key: 'repo_local_path',
        label: 'Checkout',
        required: true,
        placeholder: '/workspace/helix/evalkit',
        helpText: 'Working copy the shell steps cd into.',
      ),
    ],
    steps: [
      PipelineStepDefinition(
        id: 'trigger',
        kind: StepKind.trigger,
        bodyKey: BuiltInBodyKeys.trigger,
        config: const PipelineNodeConfig(label: 'Trigger'),
        x: 0,
        y: 120,
      ),
      PipelineStepDefinition(
        id: fetchId,
        kind: StepKind.listen,
        bodyKey: BuiltInBodyKeys.bashScript,
        triggers: const [
          StepTrigger(sourceStepIds: ['trigger']),
        ],
        config: const PipelineNodeConfig(
          label: 'Fetch suite',
          inputKeys: ['repo_local_path'],
          outputKey: 'repo_local_path',
          timeoutMs: 120000,
          script: fetchScript,
        ),
        x: 280,
        y: 120,
      ),
      PipelineStepDefinition(
        id: testsId,
        kind: StepKind.listen,
        bodyKey: BuiltInBodyKeys.bashScript,
        triggers: const [
          StepTrigger(sourceStepIds: [fetchId]),
        ],
        config: const PipelineNodeConfig(
          label: 'Run eval suite',
          inputKeys: ['repo_local_path'],
          outputKey: 'test_log',
          timeoutMs: 600000,
          script: testScript,
        ),
        x: 560,
        y: 0,
      ),
      PipelineStepDefinition(
        id: analyzeId,
        kind: StepKind.listen,
        bodyKey: BuiltInBodyKeys.bashScript,
        triggers: const [
          StepTrigger(sourceStepIds: [fetchId]),
        ],
        config: const PipelineNodeConfig(
          label: 'Compile checkout',
          inputKeys: ['repo_local_path'],
          outputKey: 'analyze_log',
          timeoutMs: 180000,
          script: analyzeScript,
        ),
        x: 560,
        y: 240,
      ),
      PipelineStepDefinition(
        id: gateId,
        kind: StepKind.router,
        bodyKey: BuiltInBodyKeys.condition,
        triggers: const [
          StepTrigger(sourceStepIds: [testsId]),
        ],
        config: const PipelineNodeConfig(
          label: 'Budget file present?',
          inputKeys: ['repo_local_path'],
          extras: {
            'predicate': {
              'type': 'fileExists',
              'paths': ['evalkit/budget.py'],
              'baseKey': 'repo_local_path',
            },
          },
        ),
        x: 840,
        y: 0,
      ),
      PipelineStepDefinition(
        id: diffId,
        kind: StepKind.listen,
        bodyKey: BuiltInBodyKeys.bashScript,
        triggers: const [
          StepTrigger(sourceStepIds: [gateId], routeKey: 'true'),
        ],
        config: const PipelineNodeConfig(
          label: 'Diff budget fixtures',
          inputKeys: ['repo_local_path'],
          outputKey: 'budget_diff',
          timeoutMs: 60000,
          script: diffScript,
        ),
        x: 1120,
        y: 0,
      ),
      PipelineStepDefinition(
        id: noteId,
        kind: StepKind.listen,
        bodyKey: BuiltInBodyKeys.bashScript,
        triggers: const [
          StepTrigger(sourceStepIds: [gateId], routeKey: 'false'),
        ],
        config: const PipelineNodeConfig(
          label: 'Note missing budget file',
          inputKeys: ['repo_local_path'],
          outputKey: 'missing_note',
          timeoutMs: 30000,
          script: noteScript,
        ),
        x: 1120,
        y: 160,
      ),
      PipelineStepDefinition(
        id: terminalId,
        kind: StepKind.terminal,
        bodyKey: '_terminal_checks',
        triggers: const [
          StepTrigger(sourceStepIds: [diffId, noteId, analyzeId]),
        ],
      ),
    ],
  );
}

/// Finished (and failed) pipeline runs for one demo workspace.
///
/// A failed run's failing step has to be a visible work node. The canvas and
/// the waterfall both drop [StepKind.terminal], so a failure recorded only on
/// that sentinel leaves every node green and the detail panel empty.
List<DemoPipelineRunFixture> demoPipelineRuns() {
  return [
    _prReview88(),
    _prReview380(),
    _ticketHx129Failed(),
    _ticketHx131(),
    _releaseChecksPassed(),
    _releaseChecksFailed(),
    _releaseChecksNoBudgetFile(),
  ];
}

/// One seeded run. [steps] are the rows the run page reads; terminal sentinels
/// are omitted because the run view never draws them.
class DemoPipelineRunFixture {
  /// Creates a seeded run.
  const DemoPipelineRunFixture({
    required this.runId,
    required this.pipelineId,
    required this.startedAgo,
    required this.status,
    required this.costMicros,
    required this.tokens,
    required this.steps,
    this.error,
    this.triggerEventType,
    this.triggerPayload,
    this.state = const <String, dynamic>{},
  });

  /// Stable suffix. The seeder prefixes the workspace id — run ids are routed
  /// globally, and a bare id collides across the visitor pool.
  final String runId;

  /// Pipeline this run is an instance of.
  final String pipelineId;

  /// How long before seed time the run started.
  final Duration startedAgo;

  /// Terminal status. Demo runs are history, not work the engine should resume.
  final PipelineRunStatus status;

  /// Run-level error, shown on the meta strip. Set on failures.
  final String? error;

  /// What started the run (`PullRequestPublished`, `manual`, …).
  final String? triggerEventType;

  /// Trigger payload. Also the bag step inputs quote.
  final Map<String, dynamic>? triggerPayload;

  /// Pipeline state after the run, so `{{placeholders}}` in node labels resolve.
  final Map<String, dynamic> state;

  /// Aggregated cost, in micro-dollars.
  final int costMicros;

  /// Aggregated token count.
  final int tokens;

  /// Step rows, in no particular order.
  final List<DemoPipelineStepFixture> steps;
}

/// One seeded step row.
class DemoPipelineStepFixture {
  /// Creates a seeded step row.
  const DemoPipelineStepFixture({
    required this.stepId,
    required this.status,
    required this.startSec,
    this.durationSec = 0,
    this.input,
    this.output,
    this.error,
  });

  /// Step id on the pipeline. Must be a node the canvas actually draws.
  final String stepId;

  /// Status the node and the waterfall paint.
  final PipelineStepStatus status;

  /// Seconds after the run start when this step began.
  final int startSec;

  /// Wall-clock seconds. Zero for a step that was skipped without running.
  final int durationSec;

  /// What the step was given. Bash rows include the rendered script.
  final Map<String, dynamic>? input;

  /// What the step produced. Bash rows include the interleaved transcript
  /// under `output`, which is the shape the shell body streams.
  final Map<String, dynamic>? output;

  /// Failure reason. Required when [status] is [PipelineStepStatus.failed].
  final String? error;
}

DemoPipelineRunFixture _prReview88() {
  const payload = <String, dynamic>{
    'repo_full_name': 'helix/retriever',
    'pr_number': 88,
    'pr_title': 'Hybrid BM25 + embedding retrieval',
    'head_ref': 'priya/hybrid-retrieval',
    'review_level': 'balanced',
  };
  return DemoPipelineRunFixture(
    runId: 'demo-pipeline-run-2',
    pipelineId: 'pr_review',
    startedAgo: const Duration(hours: 26),
    status: PipelineRunStatus.completed,
    costMicros: 90000,
    tokens: 22100,
    triggerEventType: 'PullRequestPublished',
    triggerPayload: payload,
    state: payload,
    steps: [
      _trigger(payload),
      _space(
        stepId: 'setup',
        startSec: 1,
        durationSec: 9,
        outputKey: 'review_space_id',
        space: 'retriever-review',
        extra: {'pr_number': 88, 'repo_full_name': 'helix/retriever'},
      ),
      _indexBranch(
        startSec: 10,
        durationSec: 6,
        space: 'retriever-review',
        filesIndexed: 9,
        filesSkipped: 212,
        symbols: 64,
        edges: 171,
      ),
      _prepareContext(
        startSec: 16,
        durationSec: 4,
        prNumber: 88,
        level: 'balanced',
        contextPack:
            '4 changed files in retriever/. Callers of hybrid.search: '
            'api/query.py, eval/recall.py.',
      ),
      _review(
        stepId: 'engineer_review',
        startSec: 20,
        durationSec: 40,
        pr: '#88 — Hybrid BM25 + embedding retrieval',
        findings:
            'The fusion weights are hardcoded in retriever/hybrid.py. A '
            'zero-hit BM25 query still pays for the embedding call. Fine '
            'for the cut, worth a flag.',
      ),
      _review(
        stepId: 'qa_review',
        startSec: 20,
        durationSec: 33,
        pr: '#88 — Hybrid BM25 + embedding retrieval',
        findings:
            'The empty-index case is tested. The tie-break between equal '
            'BM25 scores is not, so two runs can order the same page '
            'differently.',
      ),
      _review(
        stepId: 'architect_review',
        startSec: 20,
        durationSec: 36,
        pr: '#88 — Hybrid BM25 + embedding retrieval',
        findings:
            'The embedding client is constructed inside the query path. '
            'Move it next to the other clients so a test can substitute it '
            'without patching the module.',
      ),
      _skippedLevel('security_review', startSec: 20),
      _skippedLevel('perf_review', startSec: 20),
      _coverage(
        startSec: 60,
        level: 'balanced',
        brief:
            '## What the first review found (kept; do not file again)\n'
            '- [major] Fusion weights are hardcoded. '
            '(`lib/search/fusion.dart:41`)\n'
            '- [minor] The BM25 tie-break has no test. '
            '(`lib/search/bm25.dart:88`)\n'
            '- [minor] The embedding client is built in the query path. '
            '(`lib/search/query.dart:12`)',
      ),
      _skippedPass(
        'gap_review',
        startSec: 61,
        outputKey: kGapReviewOutputKey,
        reason: kGapReviewSkippedReason,
      ),
      _collectFindings(
        startSec: 61,
        ledger:
            '- id `demo-f1` · `lib/search/fusion.dart:41` · major · 80%\n'
            '  Fusion weights are hardcoded.\n'
            '- id `demo-f2` · `lib/search/bm25.dart:88` · minor · 70%\n'
            '  The BM25 tie-break has no test.\n'
            '- id `demo-f3` · `lib/search/query.dart:12` · minor · 75%\n'
            '  The embedding client is built in the query path.',
      ),
      _review(
        stepId: 'verify_findings',
        startSec: 62,
        durationSec: 14,
        pr: '#88',
        outputKey: 'verification_summary',
        findings:
            'Confirmed: hardcoded fusion weights, untested BM25 tie-break, '
            'embedding client built in the query path. Dismissed: none.',
      ),
      _collectDismissed(startSec: 76),
      _skippedPass(
        'recheck_dismissed',
        startSec: 77,
        outputKey: 'recheck_summary',
        reason: kRecheckSkippedReason,
      ),
      _review(
        stepId: 'consolidate',
        startSec: 77,
        durationSec: 22,
        pr: '#88',
        outputKey: 'consolidated_findings',
        findings:
            'PR #88 fuses BM25 with embeddings. No blocking findings. The '
            'fusion weights and the tie-break are the two nits.',
      ),
      const DemoPipelineStepFixture(
        stepId: 'finalize',
        status: PipelineStepStatus.completed,
        startSec: 100,
        durationSec: 5,
        input: {
          'bodyKey': BuiltInBodyKeys.prReviewFinalize,
          'inputs': {'pr_number': 88, 'review_level': 'balanced'},
        },
        output: {'review_verdict': 'approve', 'blocking': 0, 'nits': 2},
      ),
      _notifyReview(
        startSec: 105,
        prNumber: 88,
        prTitle: 'Hybrid BM25 + embedding retrieval',
      ),
    ],
  );
}

DemoPipelineRunFixture _prReview380() {
  const payload = <String, dynamic>{
    'repo_full_name': kDemoRepoFullName,
    'pr_number': 380,
    'pr_title': 'Pin the eval budget window to a fake clock',
    'head_ref': 'maya/budget-clock',
    'review_level': 'light',
  };
  return DemoPipelineRunFixture(
    runId: 'demo-pipeline-run-3',
    pipelineId: 'pr_review',
    startedAgo: const Duration(days: 5),
    status: PipelineRunStatus.completed,
    costMicros: 40000,
    tokens: 8600,
    triggerEventType: 'PullRequestPublished',
    triggerPayload: payload,
    state: payload,
    steps: [
      _trigger(payload),
      _space(
        stepId: 'setup',
        startSec: 1,
        durationSec: 8,
        outputKey: 'review_space_id',
        space: 'eval-review',
        extra: {'pr_number': 380},
      ),
      _indexBranch(
        startSec: 9,
        durationSec: 5,
        space: 'eval-review',
        filesIndexed: 3,
        filesSkipped: 148,
        symbols: 17,
        edges: 42,
      ),
      _prepareContext(
        startSec: 14,
        durationSec: 3,
        prNumber: 380,
        level: 'light',
        contextPack:
            '2 changed files in evalkit/. Callers of budget.window: '
            'evalkit/runner.py.',
      ),
      _review(
        stepId: 'engineer_review',
        startSec: 17,
        durationSec: 28,
        pr: '#380 — Pin the eval budget window to a fake clock',
        findings:
            'The window test takes a clock instead of datetime.now(). The '
            'HX-131 midnight case is in the diff and fails without the '
            'injection. Looks right.',
      ),
      _skippedLevel('qa_review', startSec: 17, level: 'light'),
      _skippedLevel('architect_review', startSec: 17, level: 'light'),
      _skippedLevel('security_review', startSec: 17, level: 'light'),
      _skippedLevel('perf_review', startSec: 17, level: 'light'),
      _coverage(
        startSec: 45,
        level: 'light',
        brief:
            '## What the first review found\n'
            'Nothing. No finding was filed.\n\n'
            '## Changed files with no finding\n'
            'A reviewer opened these and filed nothing on them. That is not '
            'the same as checked and found clean.\n'
            '- `evalkit/budget.py`\n'
            '- `tests/test_budget_window.py`',
      ),
      // Nothing was filed, so the gap review is the second, independent
      // review a clean verdict needs.
      _review(
        stepId: 'gap_review',
        startSec: 46,
        durationSec: 11,
        pr: '#380 — Pin the eval budget window to a fake clock',
        outputKey: kGapReviewOutputKey,
        findings:
            'Read both changed files again without the first review. The '
            'runner passes the real clock and the test passes a fake one. '
            'Nothing to file.',
      ),
      _collectFindings(startSec: 58, ledger: '(no open findings)'),
      _review(
        stepId: 'verify_findings',
        startSec: 59,
        durationSec: 9,
        pr: '#380',
        outputKey: 'verification_summary',
        findings:
            'Nothing was filed against #380, so there was nothing to '
            'confirm or dismiss.',
      ),
      _collectDismissed(startSec: 68),
      _skippedPass(
        'recheck_dismissed',
        startSec: 69,
        outputKey: 'recheck_summary',
        reason: kRecheckSkippedReason,
      ),
      _review(
        stepId: 'consolidate',
        startSec: 70,
        durationSec: 12,
        pr: '#380',
        outputKey: 'consolidated_findings',
        findings:
            'Light pass on #380. The clock is injected and the midnight '
            'case is covered. Nothing else ran at this level.',
      ),
      const DemoPipelineStepFixture(
        stepId: 'finalize',
        status: PipelineStepStatus.completed,
        startSec: 83,
        durationSec: 4,
        input: {
          'bodyKey': BuiltInBodyKeys.prReviewFinalize,
          'inputs': {'pr_number': 380, 'review_level': 'light'},
        },
        output: {'review_verdict': 'approve', 'blocking': 0, 'nits': 0},
      ),
      _notifyReview(
        startSec: 87,
        prNumber: 380,
        prTitle: 'Pin the eval budget window to a fake clock',
      ),
    ],
  );
}

/// The run the pipelines page opens when someone asks why a job failed.
///
/// `open_pr` is the coder's step that pushes the branch and opens the draft PR
/// with `open_pull_request`. It is a real node. The run came from a ticket
/// assignment nobody requested, so the Connect bot refused the push.
/// Downstream `comment` is skipped. The parallel self-review still finished.
DemoPipelineRunFixture _ticketHx129Failed() {
  const ticket = 'HX-129';
  const path = '/workspace/helix/evalkit';
  const payload = <String, dynamic>{
    'repo_full_name': kDemoRepoFullName,
    'repo_local_path': path,
    'ticket_id': ticket,
    'ticket_title': 'Scheduled eval-score exports for research',
    'ticket_body':
        'Save a schedule against the week\'s eval runs and deliver it to '
        'research. A silent email failure needs a visible failure state.',
  };
  const pushError =
      'pr_number: git push was refused: On Control Center Connect the GitHub '
      'App never pushes, creates a branch or opens a pull request on its own; '
      'that needs a person who asked for it.';
  return DemoPipelineRunFixture(
    runId: 'demo-pipeline-run-1',
    pipelineId: 'ticket_to_pr',
    startedAgo: const Duration(hours: 49),
    status: PipelineRunStatus.failed,
    error: pushError,
    costMicros: 70000,
    tokens: 16400,
    triggerEventType: 'TicketAssigned',
    triggerPayload: payload,
    state: {...payload, 'pipeline_space_id': 'implement-hx-129'},
    steps: [
      _trigger(payload),
      _space(
        stepId: 'space',
        startSec: 1,
        durationSec: 14,
        outputKey: 'pipeline_space_id',
        space: 'implement-hx-129',
        extra: {'ticket_id': ticket, 'repo_local_path': path},
      ),
      _bash(
        stepId: 'setup_branch',
        startSec: 16,
        durationSec: 8,
        script:
            'set -euo pipefail\n'
            'cd "$path"\n'
            'TICKET="$ticket"\n'
            'git fetch --quiet origin || true\n'
            'git switch -c "agent/\$TICKET" 2>/dev/null || '
            'git switch "agent/\$TICKET"\n'
            'echo "on \$(git rev-parse --abbrev-ref HEAD)"',
        inputs: {'repo_local_path': path, 'ticket_id': ticket},
        stdout: 'on agent/HX-129',
        stderr: "Switched to a new branch 'agent/HX-129'",
      ),
      _review(
        stepId: 'implement',
        startSec: 26,
        durationSec: 95,
        pr: 'HX-129',
        outputKey: 'implement_summary',
        findings:
            'Added evalkit/export.py: a weekly schedule, a delivery log, and '
            'a failed state when the handoff returns non-zero. Committed on '
            'agent/HX-129 as a1c4e90. Tests for the silent-failure path are '
            'in test_export.py.',
      ),
      ..._noOpenPr(ticket: ticket, startSec: 121),
      _openPr(
        ticket: ticket,
        startSec: 122,
        durationSec: 4,
        transcript:
            '\$ git push -u origin agent/HX-129\n'
            'remote: On Control Center Connect the GitHub App only reads and '
            'comments. Pushing, creating a branch or opening a pull request '
            'needs a person who asked for it.\n'
            'error: failed to push some refs to helix/evalkit',
        error: pushError,
      ),
      _review(
        stepId: 'self_review',
        startSec: 122,
        durationSec: 40,
        pr: 'HX-129',
        outputKey: 'consolidated_findings',
        findings:
            'The delivery log records the non-zero handoff, which is what '
            'the ticket asked for. The schedule is stored next to the run '
            'group but never read back on the failure path — the failed '
            'state is visible, the retry is not.',
      ),
      _skippedBecause(
        'comment',
        startSec: 126,
        reason:
            'Skipped because Open draft PR failed: nobody requested the run, '
            'so there is no PR to comment on.',
      ),
    ],
  );
}

DemoPipelineRunFixture _ticketHx131() {
  const ticket = 'HX-131';
  const path = '/workspace/helix/evalkit';
  const payload = <String, dynamic>{
    'repo_full_name': kDemoRepoFullName,
    'repo_local_path': path,
    'ticket_id': ticket,
    'ticket_title': 'Budget window test is flaky across the UTC-day boundary',
  };
  return DemoPipelineRunFixture(
    runId: 'demo-pipeline-run-4',
    pipelineId: 'ticket_to_pr',
    startedAgo: const Duration(days: 6),
    status: PipelineRunStatus.completed,
    costMicros: 110000,
    tokens: 24800,
    triggerEventType: 'TicketAssigned',
    triggerPayload: payload,
    state: {
      ...payload,
      'pipeline_space_id': 'implement-hx-131',
      'pr_number': '380',
    },
    steps: [
      _trigger(payload),
      _space(
        stepId: 'space',
        startSec: 1,
        durationSec: 12,
        outputKey: 'pipeline_space_id',
        space: 'implement-hx-131',
        extra: {'ticket_id': ticket, 'repo_local_path': path},
      ),
      _bash(
        stepId: 'setup_branch',
        startSec: 14,
        durationSec: 6,
        script:
            'set -euo pipefail\n'
            'cd "$path"\n'
            'git switch -c "agent/$ticket" 2>/dev/null || '
            'git switch "agent/$ticket"\n'
            'echo "on agent/$ticket"',
        inputs: {'repo_local_path': path, 'ticket_id': ticket},
        stdout: 'on agent/HX-131',
        stderr: "Switched to a new branch 'agent/HX-131'",
      ),
      _review(
        stepId: 'implement',
        startSec: 22,
        durationSec: 80,
        pr: 'HX-131',
        outputKey: 'implement_summary',
        findings:
            'Injected a clock into the budget window. The midnight test '
            'pins 00:00:04 before the boundary and expects both records. '
            'Committed on agent/HX-131.',
      ),
      ..._noOpenPr(ticket: ticket, startSec: 103),
      _openPr(
        ticket: ticket,
        startSec: 104,
        durationSec: 9,
        transcript:
            '\$ git push -u origin agent/HX-131\n'
            "branch 'agent/HX-131' set up to track 'origin/agent/HX-131'.\n"
            'open_pull_request: opened draft #380 '
            'https://example.invalid/helix/evalkit/pull/380',
        prNumber: '380',
      ),
      _review(
        stepId: 'self_review',
        startSec: 104,
        durationSec: 28,
        pr: 'HX-131',
        outputKey: 'consolidated_findings',
        findings:
            'The test no longer calls datetime.now(). One nit: the clock '
            'default still falls back to the wall clock in production, '
            'which is what we want, and the test covers the override.',
      ),
      const DemoPipelineStepFixture(
        stepId: 'comment',
        status: PipelineStepStatus.completed,
        startSec: 136,
        durationSec: 4,
        input: {
          'bodyKey': BuiltInBodyKeys.prReviewComment,
          'inputs': {
            'pr_number': '380',
            'repo_full_name': kDemoRepoFullName,
            'consolidated_findings':
                'Clock is injected; midnight case is covered.',
          },
        },
        output: {
          'comment_url':
              'https://example.invalid/helix/evalkit/pull/380#issuecomment-1',
          'posted': true,
        },
      ),
    ],
  );
}

DemoPipelineRunFixture _releaseChecksPassed() {
  const path = '/workspace/helix/evalkit';
  const payload = <String, dynamic>{
    'repo_full_name': kDemoRepoFullName,
    'repo_local_path': path,
  };
  return DemoPipelineRunFixture(
    runId: 'demo-pipeline-run-5',
    pipelineId: kDemoReleaseChecksPipelineId,
    startedAgo: const Duration(hours: 3),
    status: PipelineRunStatus.completed,
    costMicros: 0,
    tokens: 0,
    triggerEventType: 'manual',
    triggerPayload: payload,
    state: {...payload, 'test_log': '42 passed in 18.42s'},
    steps: [
      _trigger(payload),
      _bash(
        stepId: 'fetch',
        startSec: 1,
        durationSec: 7,
        outputKey: 'repo_local_path',
        script: _fetchScript(path),
        inputs: {'repo_local_path': path},
        stdout: path,
        stderr:
            'From https://example.invalid/helix/evalkit\n'
            ' * branch            main       -> FETCH_HEAD\n'
            'HEAD is now at 1a7de90c Pin grader clock',
      ),
      _bash(
        stepId: 'run_tests',
        startSec: 9,
        durationSec: 36,
        outputKey: 'test_log',
        script: _pytestScript(path),
        inputs: {'repo_local_path': path},
        stdout: _pytestPass,
      ),
      _bash(
        stepId: 'analyze',
        startSec: 9,
        durationSec: 11,
        outputKey: 'analyze_log',
        script: _compileScript(path),
        inputs: {'repo_local_path': path},
        stdout: 'compileall: ok\nListing evalkit ...\nListing evalkit/test ...',
      ),
      _gate(startSec: 46, exists: true, path: path),
      _bash(
        stepId: 'diff_budget',
        startSec: 48,
        durationSec: 3,
        outputKey: 'budget_diff',
        script:
            'set -euo pipefail\n'
            'cd "$path"\n'
            'git diff origin/main -- evalkit/budget.py',
        inputs: {'repo_local_path': path},
        stdout:
            'diff --git a/evalkit/budget.py b/evalkit/budget.py\n'
            '--- a/evalkit/budget.py\n'
            '+++ b/evalkit/budget.py\n'
            '@@ -40,6 +40,9 @@ def remaining(run_id):\n'
            '+def remaining_for_group(group_id):\n'
            '+    return _ledger.for_group(group_id)\n',
      ),
      _skippedBecause(
        'note_missing',
        startSec: 48,
        reason:
            'Router took the other branch: evalkit/budget.py is in the '
            'checkout.',
      ),
    ],
  );
}

DemoPipelineRunFixture _releaseChecksFailed() {
  const path = '/workspace/helix/evalkit';
  const payload = <String, dynamic>{
    'repo_full_name': kDemoRepoFullName,
    'repo_local_path': path,
  };
  const testError =
      'bash exited 1: FAILED evalkit/test_budget.py::'
      'test_window_across_utc_midnight';
  return DemoPipelineRunFixture(
    runId: 'demo-pipeline-run-6',
    pipelineId: kDemoReleaseChecksPipelineId,
    startedAgo: const Duration(hours: 18),
    status: PipelineRunStatus.failed,
    error: testError,
    costMicros: 0,
    tokens: 0,
    triggerEventType: 'manual',
    triggerPayload: payload,
    state: payload,
    steps: [
      _trigger(payload),
      _bash(
        stepId: 'fetch',
        startSec: 1,
        durationSec: 6,
        outputKey: 'repo_local_path',
        script: _fetchScript(path),
        inputs: {'repo_local_path': path},
        stdout: path,
        stderr:
            'From https://example.invalid/helix/evalkit\n'
            ' * branch            main       -> FETCH_HEAD',
      ),
      _bash(
        stepId: 'run_tests',
        startSec: 8,
        durationSec: 22,
        outputKey: 'test_log',
        script: _pytestScript(path),
        inputs: {'repo_local_path': path},
        stdout: _pytestFail,
        stderr:
            'FAILED evalkit/test_budget.py::test_window_across_utc_midnight',
        exitCode: 1,
        error: testError,
      ),
      _bash(
        stepId: 'analyze',
        startSec: 8,
        durationSec: 9,
        outputKey: 'analyze_log',
        script: _compileScript(path),
        inputs: {'repo_local_path': path},
        stdout: 'compileall: ok',
      ),
      _skippedBecause(
        'budget_gate',
        startSec: 30,
        reason: 'Skipped because Run eval suite failed.',
      ),
      _skippedBecause(
        'diff_budget',
        startSec: 30,
        reason: 'Skipped because Run eval suite failed.',
      ),
      _skippedBecause(
        'note_missing',
        startSec: 30,
        reason: 'Skipped because Run eval suite failed.',
      ),
    ],
  );
}

DemoPipelineRunFixture _releaseChecksNoBudgetFile() {
  const path = '/workspace/helix/finetune';
  const payload = <String, dynamic>{
    'repo_full_name': 'helix/finetune',
    'repo_local_path': path,
  };
  return DemoPipelineRunFixture(
    runId: 'demo-pipeline-run-7',
    pipelineId: kDemoReleaseChecksPipelineId,
    startedAgo: const Duration(days: 8),
    status: PipelineRunStatus.completed,
    costMicros: 0,
    tokens: 0,
    triggerEventType: 'manual',
    triggerPayload: payload,
    state: payload,
    steps: [
      _trigger(payload),
      _bash(
        stepId: 'fetch',
        startSec: 1,
        durationSec: 5,
        outputKey: 'repo_local_path',
        script: _fetchScript(path),
        inputs: {'repo_local_path': path},
        stdout: path,
        stderr:
            'From https://example.invalid/helix/finetune\n'
            'HEAD is now at 9c21ab40 QLoRA sampler',
      ),
      _bash(
        stepId: 'run_tests',
        startSec: 7,
        durationSec: 18,
        outputKey: 'test_log',
        script: _pytestScript(path),
        inputs: {'repo_local_path': path},
        stdout:
            'train/test_sampler.py::test_peak_vram PASSED\n'
            '6 passed in 4.10s',
      ),
      _bash(
        stepId: 'analyze',
        startSec: 7,
        durationSec: 8,
        outputKey: 'analyze_log',
        script: _compileScript(path),
        inputs: {'repo_local_path': path},
        stdout: 'compileall: ok\nListing train ...',
      ),
      _gate(startSec: 26, exists: false, path: path),
      _skippedBecause(
        'diff_budget',
        startSec: 28,
        reason:
            'Router took the other branch: evalkit/budget.py is not in '
            'helix/finetune.',
      ),
      _bash(
        stepId: 'note_missing',
        startSec: 28,
        durationSec: 1,
        outputKey: 'missing_note',
        script:
            'set -euo pipefail\n'
            'cd "$path"\n'
            'echo "evalkit/budget.py is not in this checkout"',
        inputs: {'repo_local_path': path},
        stdout: 'evalkit/budget.py is not in this checkout',
      ),
    ],
  );
}

DemoPipelineStepFixture _trigger(Map<String, dynamic> payload) {
  return DemoPipelineStepFixture(
    stepId: 'trigger',
    status: PipelineStepStatus.completed,
    startSec: 0,
    durationSec: 1,
    input: {'bodyKey': BuiltInBodyKeys.trigger, 'triggerPayload': payload},
    output: {'accepted': true},
  );
}

DemoPipelineStepFixture _space({
  required String stepId,
  required int startSec,
  required int durationSec,
  required String outputKey,
  required String space,
  Map<String, dynamic> extra = const {},
}) {
  return DemoPipelineStepFixture(
    stepId: stepId,
    status: PipelineStepStatus.completed,
    startSec: startSec,
    durationSec: durationSec,
    input: {
      'bodyKey': BuiltInBodyKeys.createSpace,
      'outputKey': outputKey,
      'inputs': extra,
    },
    output: {outputKey: space, ...extra},
  );
}

/// The PR review's `index_branch` step: the review space's checkout indexed
/// for the reviewers' code search.
DemoPipelineStepFixture _indexBranch({
  required int startSec,
  required int durationSec,
  required String space,
  required int filesIndexed,
  required int filesSkipped,
  required int symbols,
  required int edges,
}) {
  return DemoPipelineStepFixture(
    stepId: 'index_branch',
    status: PipelineStepStatus.completed,
    startSec: startSec,
    durationSec: durationSec,
    input: {
      'bodyKey': BuiltInBodyKeys.indexCode,
      'outputKey': 'index_summary',
      'inputs': {'review_space_id': space},
    },
    output: {
      'index_summary': {
        'filesIndexed': filesIndexed,
        'filesSkipped': filesSkipped,
        'symbols': symbols,
        'edges': edges,
        'removedFiles': 0,
      },
    },
  );
}

/// The PR review's `prepare_context` step: what the reviewers are handed
/// before they start.
DemoPipelineStepFixture _prepareContext({
  required int startSec,
  required int durationSec,
  required int prNumber,
  required String level,
  required String contextPack,
}) {
  return DemoPipelineStepFixture(
    stepId: 'prepare_context',
    status: PipelineStepStatus.completed,
    startSec: startSec,
    durationSec: durationSec,
    input: {
      'bodyKey': BuiltInBodyKeys.prReviewPrepareContext,
      'outputKey': 'review_context_pack',
      'inputs': {'pr_number': prNumber, 'review_level': level},
    },
    output: {'review_context_pack': contextPack},
  );
}

/// The PR review's closing `notify` step.
DemoPipelineStepFixture _collectFindings({
  required int startSec,
  required String ledger,
}) {
  return DemoPipelineStepFixture(
    stepId: 'collect_findings',
    status: PipelineStepStatus.completed,
    startSec: startSec,
    durationSec: 1,
    input: {
      'bodyKey': BuiltInBodyKeys.prReviewCollectFindings,
      'outputKey': 'open_findings_ledger',
    },
    output: {'open_findings_ledger': ledger},
  );
}

/// The PR review's `review_coverage` join: what the first reviewers read and
/// filed, turned into the gap review's brief.
DemoPipelineStepFixture _coverage({
  required int startSec,
  required String level,
  required String brief,
}) {
  return DemoPipelineStepFixture(
    stepId: 'review_coverage',
    status: PipelineStepStatus.completed,
    startSec: startSec,
    durationSec: 1,
    input: {
      'bodyKey': BuiltInBodyKeys.prReviewCoverage,
      'outputKey': kGapReviewBriefStateKey,
      'inputs': {'review_level': level},
    },
    output: {kGapReviewBriefStateKey: brief},
  );
}

/// The PR review's `collect_dismissed` step on a pass where the lead
/// dismissed no critical or major finding.
DemoPipelineStepFixture _collectDismissed({required int startSec}) {
  return DemoPipelineStepFixture(
    stepId: 'collect_dismissed',
    status: PipelineStepStatus.completed,
    startSec: startSec,
    durationSec: 1,
    input: {
      'bodyKey': BuiltInBodyKeys.prReviewCollectDismissed,
      'outputKey': kDismissedFindingsLedgerStateKey,
    },
    output: {
      kDismissedFindingsLedgerStateKey: '(no dismissed findings to check)',
    },
  );
}

/// A gated agent pass (the gap review, the second check) the review did not
/// need.
DemoPipelineStepFixture _skippedPass(
  String stepId, {
  required int startSec,
  required String outputKey,
  required String reason,
}) {
  return DemoPipelineStepFixture(
    stepId: stepId,
    status: PipelineStepStatus.skipped,
    startSec: startSec,
    input: {'bodyKey': BuiltInBodyKeys.promptAgent, 'outputKey': outputKey},
    output: {'skipReason': reason, outputKey: '(not needed for this review)'},
  );
}

DemoPipelineStepFixture _notifyReview({
  required int startSec,
  required int prNumber,
  required String prTitle,
}) {
  return DemoPipelineStepFixture(
    stepId: 'notify',
    status: PipelineStepStatus.completed,
    startSec: startSec,
    durationSec: 1,
    input: {
      'bodyKey': BuiltInBodyKeys.notify,
      'outputKey': 'review_notification',
      'inputs': {'pr_number': prNumber, 'pr_title': prTitle},
    },
    output: {
      'notified': true,
      'title': 'Review ready for PR #$prNumber',
      'body': prTitle,
    },
  );
}

DemoPipelineStepFixture _review({
  required String stepId,
  required int startSec,
  required int durationSec,
  required String pr,
  required String findings,
  String? outputKey,
}) {
  final key = outputKey ?? '${stepId}_findings';
  return DemoPipelineStepFixture(
    stepId: stepId,
    status: PipelineStepStatus.completed,
    startSec: startSec,
    durationSec: durationSec,
    input: {
      'bodyKey': BuiltInBodyKeys.promptAgent,
      'outputKey': key,
      'prompt': 'Review $pr. File findings with path:line references.',
      'inputs': {'pr': pr},
    },
    output: {key: findings},
  );
}

/// The `ticket_to_pr` look for an open pull request, finding none, and the
/// gate that therefore lets `open_pr` run.
List<DemoPipelineStepFixture> _noOpenPr({
  required String ticket,
  required int startSec,
}) => [
  _bash(
    stepId: 'find_pr',
    startSec: startSec,
    durationSec: 1,
    outputKey: 'pr_number',
    script:
        'set -euo pipefail\n'
        'gh pr list --repo "$kDemoRepoFullName" --head "agent/$ticket" '
        "--state open --json number --jq '.[0].number // empty' || true",
    inputs: {'repo_full_name': kDemoRepoFullName, 'ticket_id': ticket},
    stdout: '',
    stderr: 'no pull requests match your search in $kDemoRepoFullName',
  ),
  DemoPipelineStepFixture(
    stepId: 'if_no_pr',
    status: PipelineStepStatus.completed,
    startSec: startSec + 1,
    input: const {
      'bodyKey': BuiltInBodyKeys.condition,
      'inputs': {'pr_number': ''},
      'predicate': {'type': 'comparison', 'left': 'pr_number', 'op': 'empty'},
    },
    output: const {'route': 'true', '__route__if_no_pr': 'true'},
  ),
];

/// The `ticket_to_pr` coder step that pushes `agent/<ticket>` through the run
/// gateway and opens the draft PR with `open_pull_request`.
DemoPipelineStepFixture _openPr({
  required String ticket,
  required int startSec,
  required int durationSec,
  required String transcript,
  String? prNumber,
  String? error,
}) {
  return DemoPipelineStepFixture(
    stepId: 'open_pr',
    status: error == null
        ? PipelineStepStatus.completed
        : PipelineStepStatus.failed,
    startSec: startSec,
    durationSec: durationSec,
    error: error,
    input: {
      'bodyKey': BuiltInBodyKeys.promptAgent,
      'outputKey': 'pr_number',
      'prompt':
          'Push agent/$ticket and open a draft pull request with '
          'open_pull_request. Reply with ONLY the pull request number.',
      'inputs': {'ticket_id': ticket},
    },
    output: {'output': transcript, 'pr_number': ?prNumber},
  );
}

DemoPipelineStepFixture _skippedLevel(
  String stepId, {
  required int startSec,
  String level = 'balanced',
}) {
  final key = '${stepId}_findings';
  return DemoPipelineStepFixture(
    stepId: stepId,
    status: PipelineStepStatus.skipped,
    startSec: startSec,
    input: {
      'bodyKey': BuiltInBodyKeys.promptAgent,
      'outputKey': key,
      'inputs': {'review_level': level},
    },
    output: {
      'skipReason': 'Not run at review level $level.',
      key: '(not run at this review level)',
    },
  );
}

DemoPipelineStepFixture _skippedBecause(
  String stepId, {
  required int startSec,
  required String reason,
}) {
  return DemoPipelineStepFixture(
    stepId: stepId,
    status: PipelineStepStatus.skipped,
    startSec: startSec,
    output: {'skipReason': reason},
  );
}

DemoPipelineStepFixture _gate({
  required int startSec,
  required bool exists,
  required String path,
}) {
  final route = exists ? 'true' : 'false';
  return DemoPipelineStepFixture(
    stepId: 'budget_gate',
    status: PipelineStepStatus.completed,
    startSec: startSec,
    durationSec: 1,
    input: {
      'bodyKey': BuiltInBodyKeys.condition,
      'inputs': {'repo_local_path': path},
      'predicate': {
        'type': 'fileExists',
        'paths': ['evalkit/budget.py'],
        'baseKey': 'repo_local_path',
      },
    },
    output: {
      'route': route,
      '__route__budget_gate': route,
      'detail': exists
          ? '$path/evalkit/budget.py exists'
          : '$path/evalkit/budget.py does not exist',
    },
  );
}

DemoPipelineStepFixture _bash({
  required String stepId,
  required int startSec,
  required int durationSec,
  required String script,
  required String stdout,
  String? outputKey,
  Map<String, dynamic> inputs = const {},
  String? stderr,
  int exitCode = 0,
  String? error,
}) {
  final failed = exitCode != 0;
  final transcript = StringBuffer(stdout.trimRight());
  if (stderr != null && stderr.trim().isNotEmpty) {
    for (final line in stderr.trimRight().split('\n')) {
      transcript.writeln();
      transcript.write('[stderr] $line');
    }
  }
  return DemoPipelineStepFixture(
    stepId: stepId,
    status: failed ? PipelineStepStatus.failed : PipelineStepStatus.completed,
    startSec: startSec,
    durationSec: durationSec,
    error: error,
    input: {
      'bodyKey': BuiltInBodyKeys.bashScript,
      'outputKey': ?outputKey,
      'script': script,
      if (inputs.isNotEmpty) 'inputs': inputs,
    },
    output: {
      'stepId': stepId,
      'runDir': '/tmp/cc-pipeline/demo/$stepId',
      'exitCode': exitCode,
      'output': transcript.toString(),
      if (!failed && outputKey != null) outputKey: stdout.trimRight(),
    },
  );
}

String _fetchScript(String path) =>
    'set -euo pipefail\n'
    'cd "$path"\n'
    'git fetch --quiet origin\n'
    'git switch --detach origin/main\n'
    'pwd';

String _pytestScript(String path) =>
    'set -euo pipefail\n'
    'cd "$path"\n'
    'python -m pytest -q --tb=line';

String _compileScript(String path) =>
    'set -euo pipefail\n'
    'cd "$path"\n'
    'python -m compileall -q .\n'
    'echo "compileall: ok"';

const String _pytestPass =
    'evalkit/test_budget.py::test_shared_run_group_ledger PASSED\n'
    'evalkit/test_budget.py::test_window_across_utc_midnight PASSED\n'
    'evalkit/test_export.py::test_schedule_persists PASSED\n'
    '42 passed in 18.42s';

const String _pytestFail =
    '============================= test session starts ==============================\n'
    'platform linux -- Python 3.12.4, pytest-8.3.2\n'
    'rootdir: /workspace/helix/evalkit\n'
    'collected 42 items\n'
    '\n'
    'evalkit/test_budget.py::test_shared_run_group_ledger PASSED\n'
    'evalkit/test_budget.py::test_window_across_utc_midnight FAILED\n'
    'evalkit/test_export.py::test_schedule_persists PASSED\n'
    '\n'
    '=================================== FAILURES ===================================\n'
    '____________________ test_window_across_utc_midnight _________________________\n'
    'E   AssertionError: expected 2 records in the window, got 1\n'
    'E   The first record landed 00:00:04 before the fake clock\'s UTC day.\n'
    '=========================== short test summary info ============================\n'
    'FAILED evalkit/test_budget.py::test_window_across_utc_midnight\n'
    '1 failed, 41 passed in 18.42s';
