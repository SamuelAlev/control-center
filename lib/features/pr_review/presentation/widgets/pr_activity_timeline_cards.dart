part of 'pr_activity_timeline.dart';

/// A submitted review with a summary: a comment card carrying the verdict
/// chip in its header; the conversations it started follow it in the feed.
class _ReviewCard extends ConsumerWidget {
  const _ReviewCard({
    required this.entry,
    required this.pr,
    required this.prRef,
  });

  final PrReviewEntry entry;
  final PullRequest pr;
  final PrRef prRef;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final review = entry.review;
    final (chipLabel, chipIcon, chipColor) = switch (review.state) {
      PrReviewSubmissionState.approved => (
        l10n.approved,
        AppIcons.check,
        ReviewStatusColors.success,
      ),
      PrReviewSubmissionState.changesRequested => (
        l10n.changesRequested,
        AppIcons.circleX,
        ReviewStatusColors.failure,
      ),
      _ => (l10n.commented, AppIcons.messageSquare, null),
    };
    return PrHiddenCommentFold(
      prRef: prRef,
      foldKey: 'review-${review.id}',
      reason: review.hiddenReason,
      child: _card(ref, review, chipLabel, chipIcon, chipColor),
    );
  }

  Widget _card(
    WidgetRef ref,
    PrReviewSubmission review,
    String chipLabel,
    IconData chipIcon,
    Color? chipColor,
  ) {
    final reactions = review.reactions;
    return PrCommentActions(
      prRef: prRef,
      body: review.body,
      authorLogin: review.author?.login ?? '',
      onToggleReaction: (content, {required add}) => toggleReaction(
        ref,
        ReactionTarget.review,
        reviewId: review.id,
        pr: prRef,
        content: content,
        add: add,
      ),
      // Clears the verdict chip in the header.
      toolbarTop: 32,
      child: _ActivityCard(
        author: review.author,
        createdAt: review.submittedAt,
        body: review.body,
        bodyHtml: review.bodyHtml,
        prRef: prRef,
        repoFullName: pr.repoFullName,
        chip: _VerdictChip(label: chipLabel, icon: chipIcon, color: chipColor),
        footer: reactions.isEmpty
            ? null
            : ReactionBar(
                reactions: reactions,
                showAdder: false,
                onToggle: (content, {required add}) => toggleReaction(
                  ref,
                  ReactionTarget.review,
                  reviewId: review.id,
                  pr: prRef,
                  content: content,
                  add: add,
                ),
              ),
      ),
    );
  }
}

/// The review-verdict pill: color + icon + label, never color alone.
class _VerdictChip extends StatelessWidget {
  const _VerdictChip({required this.label, required this.icon, this.color});

  final String label;
  final IconData icon;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final t = context.designSystem ?? DesignSystemTokens.light();
    final fg = color ?? t.textSecondary;
    final bg = (color ?? t.fgTertiary).withValues(alpha: 0.12);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: AppRadii.brSm,
        border: Border.all(color: fg.withValues(alpha: 0.28)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          ExcludeSemantics(child: Icon(icon, size: 11, color: fg)),
          const SizedBox(width: 4),
          Text(
            label,
            style: CcTypography.caption.copyWith(
              color: fg,
              fontWeight: FontWeight.w600,
              height: 1.2,
            ),
          ),
        ],
      ),
    );
  }
}
