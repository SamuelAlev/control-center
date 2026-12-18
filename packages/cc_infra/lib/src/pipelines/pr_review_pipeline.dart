import 'package:cc_domain/core/domain/value_objects/forge_host.dart';
import 'package:cc_domain/core/logging/cc_domain_log.dart';
import 'package:cc_domain/features/governance/domain/services/artifact_announcement.dart';
import 'package:cc_domain/features/pipelines/domain/builtin/builtin_pipeline_seeds.dart';
import 'package:cc_domain/features/pipelines/domain/entities/step_result.dart';
import 'package:cc_domain/features/pipelines/domain/ports/pipeline_engine_port.dart'
    show kPipelineRequestedByKey;
import 'package:cc_domain/features/pipelines/domain/services/pipeline_body_registry.dart';
import 'package:cc_domain/features/pipelines/domain/services/pipeline_context.dart';
import 'package:cc_domain/features/pr_review/domain/services/finding_thread_replies.dart'
    show kNoReviewFindingReplies, kReviewFindingRepliesStateKey;
import 'package:cc_domain/features/pr_review/domain/services/mention_matcher.dart'
    show neutralizeMentions;
import 'package:cc_domain/features/pr_review/domain/services/review_coverage.dart';
import 'package:cc_domain/features/pr_review/domain/services/review_routing_policy.dart';
import 'package:cc_domain/features/pr_review/domain/services/review_walkthrough_parser.dart';
import 'package:cc_domain/features/pr_review/domain/value_objects/review_level.dart';
import 'package:cc_infra/cc_infra.dart';
import 'package:cc_infra/src/pipelines/pr_comment_message.dart';

/// Server-side context preparation closure backing `prReview.prepareContext`.
typedef PrepareReviewContextFn =
    Future<Map<String, dynamic>> Function({
      required String workspaceId,
      required String spaceId,
      required String repoFullName,
      required int prNumber,
      String? prExternalId,
      String? headSha,
      ReviewLevel level,
      bool forceFullReview,
      String? actingUserId,
    });

/// Registers the PR-review-specific step bodies.
///
/// [finalizeReview] backs `prReview.finalize`, the last step: it turns the
/// review nodes the reviewers filed into a verdict + `review_summary` and moves
/// the association to `awaiting_approval`. Without it a pipeline review left
/// findings scattered as messages, the PR's review tab had no verdict to show
/// and the Publish button had nothing to publish.
///
/// [githubPrClientFor] resolves the client `prReview.comment` posts on: a
/// one-repository token for the repo's owner, bounded by the person who
/// started the run (the run's requester) or else the workspace's accountable
/// human.
void registerPrReviewBodies(
  PipelineBodyRegistry registry, {
  required GitHubPrClient Function(
    String workspaceId,
    String owner, {
    String? actingUserId,
  })
  githubPrClientFor,
  Future<Map<String, dynamic>> Function({
    required String workspaceId,
    required String spaceId,
    String? editorialNote,
    ReviewLevel level,
    String? headSha,
    List<String> incompletePasses,
    Map<String, dynamic>? coverage,
  })?
  finalizeReview,
  PrepareReviewContextFn? prepareReviewContext,
  Future<String> Function({
    required String workspaceId,
    required String spaceId,
  })?
  openFindingsLedger,
  Future<ReviewCoverage> Function({
    required String workspaceId,
    required String spaceId,
    required List<String> changedFiles,
    required DateTime? since,
  })?
  reviewCoverage,
  Future<({String text, int count})> Function({
    required String workspaceId,
    required String spaceId,
    required DateTime? since,
  })?
  dismissedFindingsLedger,
}) {
  registry.registerBody(BuiltInBodyKeys.prReviewCoverage, (ctx) async {
    final level = _resolveLevel(ctx);
    Map<String, dynamic> skipped(String brief, {required bool run}) => {
      kGapReviewBriefStateKey: brief,
      kGapReviewLevelStateKey: run ? kReviewPassRun : kReviewPassSkip,
      kGapReviewReasonStateKey:
          (run ? GapReviewReason.thorough : GapReviewReason.none).wireName,
    };
    final spaceId = ctx.optional<String>('review_space_id')?.trim() ?? '';
    final compute = reviewCoverage;
    if (ctx.dryRun || compute == null || spaceId.isEmpty) {
      return StepResult.ok(
        mutatedState: skipped('(coverage is not read here)', run: false),
      );
    }
    try {
      final coverage = await compute(
        workspaceId: ctx.workspaceId,
        spaceId: spaceId,
        changedFiles: [
          if (ctx.state[kReviewChangedFilesStateKey] case final List<dynamic> l)
            for (final f in l)
              if (f is String) f,
        ],
        since: _passStartedAt(ctx),
      );
      final reason = coverage.gapReviewReason(level);
      return StepResult.ok(
        mutatedState: {
          kGapReviewBriefStateKey: coverage.renderGapBrief(),
          kGapReviewLevelStateKey: reason == GapReviewReason.none
              ? kReviewPassSkip
              : kReviewPassRun,
          kGapReviewReasonStateKey: reason.wireName,
          kReviewCoverageStateKey: coverage.toJson(),
        },
      );
    } on Object catch (e) {
      // Coverage is an aid to the review, not a condition of it. Without it
      // the gap review runs only where the level always asks for one.
      CcDomainLog.warning('prReviewCoverage failed for $spaceId: $e');
      return StepResult.ok(
        mutatedState: skipped(
          "(the first review's coverage could not be read; review the whole "
          'change)',
          run: level == ReviewLevel.thorough,
        ),
      );
    }
  });

  registry.registerBody(BuiltInBodyKeys.prReviewCollectDismissed, (ctx) async {
    Map<String, dynamic> none() => {
      kDismissedFindingsLedgerStateKey: '(no dismissed findings to check)',
      kRecheckReviewLevelStateKey: kReviewPassSkip,
    };
    final spaceId = ctx.optional<String>('review_space_id')?.trim() ?? '';
    final ledger = dismissedFindingsLedger;
    if (ctx.dryRun || ledger == null || spaceId.isEmpty) {
      return StepResult.ok(mutatedState: none());
    }
    try {
      final dismissed = await ledger(
        workspaceId: ctx.workspaceId,
        spaceId: spaceId,
        since: _passStartedAt(ctx),
      );
      if (dismissed.count == 0) {
        return StepResult.ok(mutatedState: none());
      }
      return StepResult.ok(
        mutatedState: {
          kDismissedFindingsLedgerStateKey: dismissed.text,
          kRecheckReviewLevelStateKey: kReviewPassRun,
        },
      );
    } on Object catch (e) {
      // The first check's decisions stand when they cannot be listed.
      CcDomainLog.warning('prReviewCollectDismissed failed for $spaceId: $e');
      return StepResult.ok(mutatedState: none());
    }
  });

  registry.registerBody(BuiltInBodyKeys.prReviewCollectFindings, (ctx) async {
    const none = '(no open findings)';
    final spaceId = ctx.optional<String>('review_space_id')?.trim() ?? '';
    final ledger = openFindingsLedger;
    if (ctx.dryRun || ledger == null || spaceId.isEmpty) {
      return StepResult.ok(mutatedState: {'open_findings_ledger': none});
    }
    try {
      final text = await ledger(workspaceId: ctx.workspaceId, spaceId: spaceId);
      return StepResult.ok(
        mutatedState: {
          'open_findings_ledger': text.trim().isEmpty ? none : text,
        },
      );
    } on Object catch (e) {
      // Failing here would lose the whole review to a listing. Without the
      // list the verifier has nothing to check, and says so.
      CcDomainLog.warning('prReviewCollectFindings failed for $spaceId: $e');
      return StepResult.ok(
        mutatedState: {
          'open_findings_ledger':
              '(the findings could not be listed; verify nothing)',
        },
      );
    }
  });

  registry.registerBody(BuiltInBodyKeys.prReviewPrepareContext, (ctx) async {
    final level = _resolveLevel(ctx);
    final defaults = <String, dynamic>{
      ...computeReviewRouting(level: level, changedFiles: const []).toState(),
      'review_scope_brief': '',
      'review_context_pack': '',
      kReviewChangeIntentStateKey: kReviewChangeIntentUnknown,
      kReviewChangedFilesStateKey: const <String>[],
      kReviewFindingRepliesStateKey: kNoReviewFindingReplies,
      kReviewPassStartedAtStateKey: DateTime.now().toUtc().toIso8601String(),
    };
    if (ctx.dryRun || prepareReviewContext == null) {
      return StepResult.ok(mutatedState: defaults);
    }
    final spaceId = ctx.optional<String>('review_space_id')?.trim() ?? '';
    final target = _verifiedTarget(ctx.triggerPayload);
    final repoFullName = target != null
        ? '${target.owner}/${target.name}'
        : (_prose(ctx, 'repo_full_name') ?? '');
    final prNumber = target?.number ?? 0;
    if (spaceId.isEmpty || repoFullName.isEmpty || prNumber <= 0) {
      return StepResult.ok(mutatedState: defaults);
    }
    final requester = switch (ctx.triggerPayload?[kPipelineRequestedByKey]) {
      final String id when id.isNotEmpty => id,
      _ => null,
    };
    final forceFull =
        ctx.triggerPayload?['force_full_review'] == true ||
        ctx.state['force_full_review'] == true;
    try {
      final prepared = await prepareReviewContext(
        workspaceId: ctx.workspaceId,
        spaceId: spaceId,
        repoFullName: repoFullName,
        prNumber: prNumber,
        prExternalId: _prose(ctx, 'pr_external_id'),
        headSha: _prose(ctx, 'head_sha'),
        level: level,
        forceFullReview: forceFull,
        actingUserId: requester,
      );
      return StepResult.ok(mutatedState: {...defaults, ...prepared});
    } on Object catch (e, st) {
      CcDomainLog.warning(
        'prReviewPrepareContext degraded gracefully for $repoFullName#$prNumber: $e',
      );
      CcDomainLog.error('prReviewPrepareContext trace', e, st);
      return StepResult.ok(mutatedState: defaults);
    }
  });

  registry.registerBody(BuiltInBodyKeys.prReviewFinalize, (ctx) async {
    final finalize = finalizeReview;
    if (finalize == null) {
      return StepResult.failed(
        'prReviewFinalize: no review finalizer is wired on this host',
      );
    }
    final spaceId = ctx.optional<String>('review_space_id')?.trim() ?? '';
    if (spaceId.isEmpty) {
      return StepResult.failed(
        'prReviewFinalize: no review_space_id in state — the review space '
        'step must run before this one',
      );
    }
    try {
      final result = await finalize(
        workspaceId: ctx.workspaceId,
        spaceId: spaceId,
        editorialNote: _walkthroughProse(ctx),
        level: _resolveLevel(ctx),
        // Which commit this review actually read. Carried from the trigger so
        // a later push can be recognised as making the review stale.
        headSha: _prose(ctx, 'head_sha'),
        // A specialist that started and did not finish leaves its marker in
        // state. Its area was not reviewed, which is not the same as clean.
        incompletePasses: [
          for (final pass in kReviewSpecialistOutputKeys.entries)
            if (ctx.state[pass.value] == kReviewerFailedOutput) pass.key,
          // The first reviewers filed nothing and the second review, the one
          // that would have agreed or disagreed, did not finish. One empty
          // review is not a clean change.
          if (ctx.state[kGapReviewOutputKey] == kReviewerFailedOutput &&
              ctx.state[kGapReviewReasonStateKey] ==
                  GapReviewReason.empty.wireName)
            kReviewSecondPass,
        ],
        coverage: switch (ctx.state[kReviewCoverageStateKey]) {
          final Map<dynamic, dynamic> m => m.cast<String, dynamic>(),
          _ => null,
        },
      );
      return StepResult.ok(mutatedState: {'review_verdict': result});
    } on Object catch (e) {
      return StepResult.failed('prReviewFinalize: $e');
    }
  });

  registry.registerBody(BuiltInBodyKeys.prReviewComment, (ctx) async {
    // Which pull request: the run's own, from its trigger payload (the
    // event, the webhook or the person who started it), never from state a
    // step can rewrite mid-run.
    final target = _verifiedTarget(ctx.triggerPayload);
    if (target == null) {
      return StepResult.failed(
        'prReviewComment: the run names no pull request (repo_full_name as '
        'owner/name and a positive pr_number in its trigger)',
      );
    }
    final (:owner, :name, :number) = target;
    // A step that sets a `message` posts that text (its `{{key}}`
    // placeholders rendered against the run, values escaped); otherwise it
    // posts the consolidated findings. This is how a built-in greets a
    // contributor or reports a gate decision without a shell step: the
    // sandbox and pipeline shell tokens only read. Mentions the bot's text
    // carries are inert either way.
    final message = ctx.step?.config.extras[kPrCommentMessageKey];
    final String? findings;
    if (message is String && message.trim().isNotEmpty) {
      final rendered = renderPrCommentMessage(
        message,
        state: ctx.renderState,
        trigger: ctx.triggerPayload,
        forge: ForgeHost.github,
        owner: owner,
        name: name,
        number: number,
      );
      final error = rendered.error;
      if (error != null) {
        return StepResult.failed(
          'prReviewComment: step "${ctx.stepId}" message: $error',
        );
      }
      final text = rendered.text ?? '';
      findings = text.isEmpty ? null : text;
    } else {
      final prose = _prose(ctx, 'consolidated_findings');
      findings = prose == null ? null : neutralizeMentions(prose);
    }
    if (findings == null) {
      return StepResult.failed('No consolidated findings to post.');
    }
    // Dry run: name what would be posted and touch nothing on the forge.
    if (ctx.dryRun) {
      return StepResult.terminal(mutatedState: {'comment_dry_run': findings});
    }

    // Only the engine writes the requester; a payload cannot name one.
    final requester = switch (ctx.triggerPayload?[kPipelineRequestedByKey]) {
      final String id when id.isNotEmpty => id,
      _ => null,
    };
    final review =
        await githubPrClientFor(
          ctx.workspaceId,
          owner,
          actingUserId: requester,
        ).submitReview(
          owner,
          name,
          prNumber: number,
          event: 'COMMENT',
          body: findings,
        );

    return StepResult.terminal(
      mutatedState: {
        'comment_review_id': review.id,
        'commented_at': DateTime.now().toIso8601String(),
      },
    );
  });
}

/// The pull request a run's [trigger] payload names: `repo_full_name` as a
/// plain GitHub `owner/name` and a positive `pr_number` (an int, or its
/// digits), or null when it names none.
({String owner, String name, int number})? _verifiedTarget(
  Map<String, dynamic>? trigger,
) {
  final fullName = trigger?['repo_full_name'];
  final rawNumber = trigger?['pr_number'];
  final number = rawNumber is int
      ? rawNumber
      : int.tryParse('${rawNumber ?? ''}'.trim());
  if (fullName is! String || number == null || number <= 0) {
    return null;
  }
  // A GitHub owner is letters, digits and `-`; a name adds `_` and `.` but is
  // never `.` or `..` (which would walk the API path).
  final match = RegExp(
    r'^([A-Za-z0-9-]+)/([A-Za-z0-9_.-]+)$',
  ).firstMatch(fullName.trim());
  if (match == null || match[2] == '.' || match[2] == '..') {
    return null;
  }
  return (owner: match[1]!, name: match[2]!, number: number);
}

/// When this pass started, or null when the run carries no start (a
/// definition that never ran `prReview.prepareContext`).
DateTime? _passStartedAt(PipelineContext ctx) =>
    switch (ctx.state[kReviewPassStartedAtStateKey]) {
      final String s => DateTime.tryParse(s),
      _ => null,
    };

/// The review level this run is executing at.
///
/// Reads state first, then the trigger payload, then falls back to the default.
/// An unrecognized value falls back too rather than failing the step: the level
/// changes how much of a review is reported, and refusing to review at all
/// because a stored string was misspelled is the worse failure.
ReviewLevel _resolveLevel(PipelineContext ctx) {
  final raw =
      ctx.state[kReviewLevelStateKey] ??
      ctx.triggerPayload?[kReviewLevelStateKey];
  return ReviewLevel.fromWire(raw is String ? raw : null) ??
      ReviewLevel.defaultLevel;
}

/// The consolidated walkthrough, or null when the lead reviewer left none in
/// its reply. A reviewer that publishes its report as an artifact answers
/// with the announcement line alone, and that line is not a walkthrough: as
/// the editorial note it becomes the review's headline, in the app and on the
/// pull request.
String? _walkthroughProse(PipelineContext ctx) {
  final prose = _prose(ctx, 'consolidated_findings');
  if (prose == null || isArtifactAnnouncement(prose)) {
    return null;
  }
  // The reply is the whole turn; the note is the walkthrough inside it.
  final body = reviewWalkthroughBody(prose);
  return body.isEmpty ? null : body;
}

/// Reads [key] from pipeline state as human-readable prose: the trimmed string
/// when there is one, null for anything else.
///
/// Deliberately NOT `ctx.optional<String>`, which THROWS on a type mismatch.
/// The consolidated report is prose an agent produced, so its type is only as
/// reliable as that agent's last turn — and it is the least important part of
/// the close-out. A run whose consolidation harvested an empty list failed
/// finalize outright with `Bad state: "consolidated_findings" not String (got
/// List)`, so 52 filed review findings never became a verdict and the PR's
/// review tab stayed empty. A missing note must cost the note, not the verdict.
String? _prose(PipelineContext ctx, String key) {
  final raw = ctx.state[key] ?? ctx.triggerPayload?[key];
  if (raw is! String) {
    return null;
  }
  final trimmed = raw.trim();
  return trimmed.isEmpty ? null : trimmed;
}
