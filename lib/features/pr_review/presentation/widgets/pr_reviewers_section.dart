import 'package:cc_domain/features/pr_review/domain/entities/pr_review_submission.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pr_reviewer.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pr_user.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pull_request.dart';
import 'package:cc_domain/features/pr_review/domain/providers/forge_capabilities.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/core/providers/analytics_providers.dart';
import 'package:control_center/features/pr_review/presentation/notifiers/pr_edit_notifier.dart';
import 'package:control_center/features/pr_review/presentation/widgets/pr_detail_skeleton.dart';
import 'package:control_center/features/pr_review/presentation/widgets/pr_quick_approve_button.dart';
import 'package:control_center/features/pr_review/presentation/widgets/pr_rail_tree.dart';
import 'package:control_center/features/pr_review/presentation/widgets/pr_reviewer_row.dart';
import 'package:control_center/features/pr_review/presentation/widgets/pr_reviewers_tree.dart';
import 'package:control_center/features/pr_review/presentation/widgets/pr_sign_in_notice.dart';
import 'package:control_center/features/pr_review/presentation/widgets/reviewer_picker_flyout.dart';
import 'package:control_center/features/pr_review/providers/pr_filter_providers.dart';
import 'package:control_center/features/pr_review/providers/pr_inline_comments_provider.dart';
import 'package:control_center/features/pr_review/providers/pr_review_providers.dart';
import 'package:control_center/features/pr_review/providers/review_submission.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:control_center/shared/widgets/collapsible_sidebar_section.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// The PR rail's Reviewers section: the reviewer picker in its header, then
/// the reviewers as a "People" / "Agents" tree. The viewer's own row carries
/// a quick Approve while an approval from them is still possible.
class PrReviewersSection extends ConsumerWidget {
  /// Creates a [PrReviewersSection].
  const PrReviewersSection({
    super.key,
    required this.pr,
    required this.prRef,
    required this.canEdit,
    required this.optimisticMyState,
  });

  /// The pull request.
  final PullRequest pr;

  /// The PR's identity key (repo coords + number) for PR-keyed providers.
  final PrRef prRef;

  /// Whether the viewer may edit reviewers (picker, re-request, remove).
  final bool canEdit;

  /// The viewer's just-submitted (optimistic) verdict, if any.
  final PrReviewSubmissionState? optimisticMyState;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    // "No reviewers assigned" is a claim about the PR; while the request is
    // still in flight the honest rendering is a skeleton.
    final reviewersAsync = ref.watch(prReviewersProvider(prRef));
    final reviewersPending =
        !reviewersAsync.hasValue && !reviewersAsync.hasError;
    final reviewers = reviewersAsync.hasError
        ? const <PrReviewer>[]
        : (reviewersAsync.value ?? const <PrReviewer>[]);
    // Watched, not read: the viewer login resolves asynchronously, and
    // `_applyOptimistic` silently no-ops while it is empty — a `read` would
    // pin that empty value and drop the just-submitted verdict off the rail.
    final login = ref.watch(currentUserLoginForPrProvider(prRef));
    final displayReviewers = _sortByReviewState(
      _applyOptimistic(reviewers, login),
    );
    final editState = canEdit ? ref.watch(prEditProvider(prRef)) : null;
    final canReRequestReview =
        canEdit &&
        pr.state == PrState.open &&
        ref.watch(prSupportsProvider((prRef, ForgeCapability.reRequestReview)));
    final viewer = login.toLowerCase();
    final author = pr.author?.login.toLowerCase() ?? '';
    // The review overlay's own gate: an open, ready PR someone else wrote,
    // a known viewer, and a repository to submit through.
    final viewerCanApprove =
        viewer.isNotEmpty &&
        pr.isOpen &&
        !pr.isDraft &&
        viewer != author &&
        ref.watch(prRepositoryProvider(prRef)) != null;
    final organization = prRef.repoFullName.split('/').first;

    Widget rowFor(PrReviewer r) {
      final isViewer =
          r is PrUserReviewer &&
          !r.isBot &&
          r.user.login.toLowerCase() == viewer;
      return PrReviewerRow(
        key: ValueKey(r.identity),
        reviewer: r,
        organization: organization,
        pending: editState?.pendingReviewers.contains(r.identity) ?? false,
        onReRequest: _canReRequest(r, canReRequestReview)
            ? () => _reRequestReviewer(ref, context, r)
            : null,
        onRemove: (canEdit && !r.isCodeOwner)
            ? () => _removeReviewer(ref, context, r)
            : null,
        quickAction:
            viewerCanApprove &&
                isViewer &&
                r.state != PrReviewSubmissionState.approved
            ? PrQuickApproveButton(onPressed: () => _approve(ref, context))
            : null,
      );
    }

    return CollapsibleSidebarSection(
      icon: AppIcons.users,
      label: l10n.reviewers,
      bodyGap: displayReviewers.isEmpty
          ? PrRailTree.sectionGap
          : PrRailTree.sectionGap - 4,
      count: displayReviewers.isEmpty ? null : '${displayReviewers.length}',
      trailing: ReviewerPickerHeader(
        prRef: prRef,
        // A code owner the draft has yet to request is not a reviewer the
        // picker could untick: there is no request to remove.
        current: [
          for (final r in displayReviewers)
            if (!r.awaitsReady) r,
        ],
        enabled: canEdit,
        compact: true,
      ),
      child: Padding(
        // Tree rows carry their own 4px inset inside the hover wash, so the
        // avatars still land on the other sections' 12px content edge; and
        // their 28px lines centre the content, which already supplies the
        // 4px the other sections pad above and below.
        padding: displayReviewers.isEmpty
            ? const EdgeInsetsDirectional.fromSTEB(
                12,
                4,
                12,
                0,
              )
            : const EdgeInsetsDirectional.fromSTEB(
                8,
                0,
                8,
                0,
              ),
        child: displayReviewers.isEmpty
            ? (reviewersPending
                  ? const PrSidebarSectionSkeleton()
                  : Text(
                      l10n.noReviewersAssigned,
                      style: CcTypography.caption.copyWith(
                        color:
                            (context.designSystem ?? DesignSystemTokens.light())
                                .textTertiary,
                      ),
                    ))
            : PrReviewersTree(reviewers: displayReviewers, rowBuilder: rowFor),
      ),
    );
  }

  /// Submits the viewer's approval from their own row, the way the review
  /// overlay's Approve does: optimistic verdict first, rolled back when the
  /// submit fails or sends nothing. Comments the viewer queued in the diff
  /// ride along as part of the one review, as GitHub's own submit does.
  Future<void> _approve(WidgetRef ref, BuildContext context) async {
    final toaster = CcToastScope.maybeOf(context);
    final l10n = AppLocalizations.of(context);
    final optimistic = ref.read(prOptimisticReviewStateProvider.notifier);
    final comments = ref.read(
      prInlineCommentsControllerProvider(prRef).notifier,
    );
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

  bool _canReRequest(PrReviewer r, bool canReRequestReview) {
    if (!canReRequestReview || r.state == PrReviewSubmissionState.pending) {
      return false;
    }
    if (r is PrUserReviewer &&
        pr.author != null &&
        pr.author!.login.isNotEmpty &&
        r.user.login.toLowerCase() == pr.author!.login.toLowerCase()) {
      return false;
    }
    return true;
  }

  Future<void> _reRequestReviewer(
    WidgetRef ref,
    BuildContext context,
    PrReviewer r,
  ) async {
    final notifier = ref.read(prEditProvider(prRef).notifier);
    final error = switch (r) {
      PrUserReviewer() => await notifier.requestReviewer(
        userLogin: r.user.login,
      ),
      PrTeamReviewer() => await notifier.requestReviewer(teamSlug: r.slug),
    };
    if (error != null && context.mounted) {
      CcToastScope.maybeOf(context)?.show(
        AppLocalizations.of(context).failedToUpdateReviewers(error),
        variant: CcToastVariant.danger,
      );
    }
  }

  Future<void> _removeReviewer(
    WidgetRef ref,
    BuildContext context,
    PrReviewer r,
  ) async {
    final notifier = ref.read(prEditProvider(prRef).notifier);
    final error = switch (r) {
      PrUserReviewer() => await notifier.removeReviewer(
        userLogin: r.user.login,
      ),
      PrTeamReviewer() => await notifier.removeReviewer(teamSlug: r.slug),
    };
    if (error != null && context.mounted) {
      CcToastScope.maybeOf(context)?.show(
        AppLocalizations.of(context).failedToUpdateReviewers(error),
        variant: CcToastVariant.danger,
      );
    }
  }

  /// Overlays the viewer's just-submitted (optimistic) review state onto the
  /// resolved reviewer list so the rail reflects the action before the server
  /// round-trip lands.
  List<PrReviewer> _applyOptimistic(List<PrReviewer> reviewers, String login) {
    final state = optimisticMyState;
    if (state == null || login.isEmpty) {
      return reviewers;
    }
    final idx = reviewers.indexWhere(
      (r) =>
          r is PrUserReviewer &&
          r.user.login.toLowerCase() == login.toLowerCase(),
    );
    final updated = [...reviewers];
    if (idx >= 0) {
      updated[idx] = (updated[idx] as PrUserReviewer).withState(state);
    } else {
      updated.add(
        PrUserReviewer(
          user: PrUser(login: login, avatarUrl: ''),
          // The viewer submitting a review from this app is a person.
          isBot: false,
          isCodeOwner: false,
          awaitsReady: false,
          state: state,
        ),
      );
    }
    return updated;
  }

  /// Orders reviewers so approvals surface first, then change requests, then
  /// everyone else (commented/pending). Order within each group is preserved.
  List<PrReviewer> _sortByReviewState(List<PrReviewer> reviewers) {
    int rank(PrReviewSubmissionState state) => switch (state) {
      PrReviewSubmissionState.approved => 0,
      PrReviewSubmissionState.changesRequested => 1,
      _ => 2,
    };
    final indexed = [
      for (var i = 0; i < reviewers.length; i++) (i, reviewers[i]),
    ];
    indexed.sort((a, b) {
      final byRank = rank(a.$2.state).compareTo(rank(b.$2.state));
      return byRank != 0 ? byRank : a.$1.compareTo(b.$1);
    });
    return [for (final entry in indexed) entry.$2];
  }
}
