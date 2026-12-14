import 'package:cc_domain/features/pr_review/domain/entities/check_run.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pr_review_submission.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pull_request.dart';
import 'package:cc_domain/features/pr_review/domain/usecases/evaluate_pr_merge_readiness.dart';
import 'package:control_center/l10n/app_localizations.dart';

/// The approving reviewers among [reviews].
Iterable<String> approvedReviewerLogins(List<PrReviewSubmission> reviews) => [
  for (final r in reviews)
    if (r.state == PrReviewSubmissionState.approved && r.author?.login != null)
      r.author!.login,
];

/// [checks] collapsed to the rolled-up status the shared heuristic takes.
/// Failing wins over pending — one red required check blocks regardless of
/// what else is still running.
PrChecksStatus _checksStatusOf(List<CheckRun> checks) {
  if (checks.any((c) => c.isFailing)) {
    return PrChecksStatus.failing;
  }
  if (checks.any((c) => c.status != CheckRunStatus.completed)) {
    return PrChecksStatus.pending;
  }
  return checks.isEmpty ? PrChecksStatus.none : PrChecksStatus.passing;
}

/// Whether merging [pr] now is ready, pending or would override the forge.
///
/// Computed by [evaluatePrMergeReadiness] — the same function the server's
/// open-PR poller uses to decide whether to raise a "ready to merge"
/// notification, so the two cannot disagree. Every merge entry point (the
/// rail's button, the title bar's menu) labels itself from this.
PrMergeReadiness prMergeReadiness({
  required PullRequest pr,
  required List<CheckRun> checks,
  required List<PrReviewSubmission> reviews,
}) => evaluatePrMergeReadiness(
  isDraft: pr.isDraft,
  mergeableState: pr.mergeableState,
  reviewDecision: pr.reviewDecision,
  checksStatus: _checksStatusOf(checks),
  requestedReviewerLogins: pr.requestedReviewers.map((r) => r.login),
  requestedTeamSlugs: pr.requestedTeamSlugs,
  approvedLogins: approvedReviewerLogins(reviews),
).readiness;

/// The merge action's label: "Resolve conflicts" (or "Merge conflicts" where
/// the forge resolves them itself) when the branch conflicts, "Bypass and
/// merge" when merging would override the forge's rules, else "Merge".
String prMergeActionLabel(
  AppLocalizations l10n, {
  required bool conflicts,
  required bool canFixConflicts,
  required PrMergeReadiness readiness,
}) => conflicts
    ? (canFixConflicts ? l10n.resolveConflicts : l10n.mergeConflictsButton)
    : readiness == PrMergeReadiness.blocked
    ? l10n.bypassAndMerge
    : l10n.merge;
