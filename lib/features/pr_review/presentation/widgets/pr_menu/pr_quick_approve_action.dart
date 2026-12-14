import 'package:cc_domain/features/pr_review/domain/entities/pr_review_submission.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pr_reviewer.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pull_request.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/core/providers/analytics_providers.dart';
import 'package:control_center/features/pr_review/presentation/widgets/pr_sign_in_notice.dart';
import 'package:control_center/features/pr_review/providers/pr_filter_providers.dart';
import 'package:control_center/features/pr_review/providers/pr_inline_comments_provider.dart';
import 'package:control_center/features/pr_review/providers/pr_review_providers.dart';
import 'package:control_center/features/pr_review/providers/review_submission.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Whether the viewer can approve [pr] in one step: the review composer's own
/// gate (an open, ready pull request someone else wrote, a known viewer, a
/// repository to submit through) and no approval from them standing already,
/// counting one just submitted.
bool viewerCanQuickApprove(WidgetRef ref, PullRequest pr, PrRef prRef) {
  final viewer = ref.watch(currentUserLoginForPrProvider(prRef)).toLowerCase();
  final author = pr.author?.login.toLowerCase() ?? '';
  if (viewer.isEmpty ||
      !pr.isOpen ||
      pr.isDraft ||
      viewer == author ||
      ref.watch(prRepositoryProvider(prRef)) == null) {
    return false;
  }
  final optimistic = ref.watch(
    prOptimisticReviewStateProvider.select((m) => m[prRef]),
  );
  if (optimistic == PrReviewSubmissionState.approved) {
    return false;
  }
  final reviewers =
      ref.watch(prReviewersProvider(prRef)).value ?? const <PrReviewer>[];
  return !reviewers.any(
    (r) =>
        r is PrUserReviewer &&
        !r.isBot &&
        r.user.login.toLowerCase() == viewer &&
        r.state == PrReviewSubmissionState.approved,
  );
}

/// Submits an approval with no body, the rail's quick Approve: any review
/// comments queued in the pending review go with it. The verdict shows at
/// once and rolls back if the forge refuses.
Future<void> quickApprovePullRequest(
  WidgetRef ref,
  BuildContext context,
  PrRef prRef,
) async {
  final toaster = CcToastScope.maybeOf(context);
  final l10n = AppLocalizations.of(context);
  final optimistic = ref.read(prOptimisticReviewStateProvider.notifier);
  final comments = ref.read(prInlineCommentsControllerProvider(prRef).notifier);
  final queued = comments.pendingReviewThreads.length;
  optimistic.set(prRef, PrReviewSubmissionState.approved);
  try {
    final submitted = await submitPrReview(
      prRef: prRef,
      comments: comments,
      repo: ref.read(prRepositoryProvider(prRef)),
      analytics: ref.read(analyticsProvider),
      event: 'APPROVE',
      body: null,
    );
    if (!submitted) {
      optimistic.set(prRef, null);
      return;
    }
    if (context.mounted) {
      refreshPrAfterReviewSubmit(ref, prRef, postedComments: queued > 0);
    }
    toaster?.show(l10n.pullRequestApproved, variant: CcToastVariant.success);
  } on Object catch (e) {
    optimistic.set(prRef, null);
    if (context.mounted) {
      showPrError(
        context,
        ref,
        e,
        (l) => l.failedToSubmitReview('$e'),
        prRef: prRef,
      );
    }
  }
}
