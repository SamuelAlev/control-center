import 'package:cc_domain/core/domain/entities/github_user.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pr_reviewer.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/pr_review/presentation/widgets/pr_rail_tree.dart';
import 'package:control_center/features/pr_review/presentation/widgets/pr_reviewer_badges.dart';
import 'package:control_center/features/pr_review/presentation/widgets/pr_team_member_reviews.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/router/routes.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:control_center/shared/providers/github_user_profile_provider.dart';
import 'package:control_center/shared/widgets/github_login_label.dart';
import 'package:control_center/shared/widgets/github_team_hover_target.dart';
import 'package:control_center/shared/widgets/github_user_hover_target.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

/// A reviewer row in the rail's reviewer tree. Renders an individual person or
/// bot, a pending team, a team merged with the one member who reviewed on its
/// behalf, or — when several members reviewed — the team with one line per
/// member beneath it.
///
/// On hover or keyboard focus, trailing actions replace the resting status
/// glyph: [onReRequest] (for reviewers who have already submitted a review) and
/// [onRemove] (for removable reviewers). [quickAction] (the viewer's own quick
/// Approve) stays visible before them.
class PrReviewerRow extends ConsumerWidget {
  /// Creates a [PrReviewerRow].
  const PrReviewerRow({
    super.key,
    required this.reviewer,
    required this.pending,
    required this.organization,
    this.onReRequest,
    this.onRemove,
    this.quickAction,
  });

  /// Avatar extent in a reviewer row.
  static const double avatarSize = 20;

  /// The reviewer rendered by this row.
  final PrReviewer reviewer;

  /// Whether a mutation (re-request or remove) is currently in flight.
  final bool pending;

  /// Repository owner/organization, used for team profile navigation and hover.
  final String organization;

  /// Called when the user clicks "Re-request review", or null when unavailable.
  final VoidCallback? onReRequest;

  /// Called when the user removes this reviewer, or null when unavailable.
  final VoidCallback? onRemove;

  /// An always-visible action before the trailing slot, or null.
  final Widget? quickAction;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final r = reviewer;
    final l10n = AppLocalizations.of(context);
    final t = context.designSystem ?? DesignSystemTokens.light();
    final memberReviews = r is PrTeamReviewer
        ? r.reviews
        : const <PrTeamMemberReview>[];
    // One member stays merged into the team row; several get their own lines.
    final reviewedBy = memberReviews.length == 1
        ? memberReviews.single.user
        : null;
    // A bot reads as its App's name and a "Bot" badge, never `slug[bot]`.
    // The App is asked for once per session; its slug holds the place (and
    // stays when the App cannot be read), ellipsized in the same line box,
    // so the swap moves nothing.
    final isBot =
        r is PrUserReviewer && githubAccountIsBot(r.user.login, isBot: r.isBot);
    final appName = r is PrUserReviewer && isBot
        ? ref
              .watch(githubUserProfileProvider(githubBotLogin(r.user.login)))
              .value
              ?.name
              .trim()
        : null;
    final name = switch (r) {
      PrUserReviewer() when appName != null && appName.isNotEmpty => appName,
      PrUserReviewer() => githubAccountName(r.user.login, isBot: r.isBot),
      PrTeamReviewer() => r.name,
    };
    final badge = isBot ? l10n.githubBotAccount : null;
    final semanticLabel = [
      CcBadgedText.semanticsLabel(name, badge),
      if (r.awaitsReady)
        l10n.reviewRequestedWhenReady
      else
        PrReviewerStateDot.labelFor(r.state, l10n),
      if (reviewedBy != null)
        l10n.reviewedOnBehalfOf(githubAccountName(reviewedBy.login)),
      if (r.isCodeOwner) l10n.requiredByCodeOwners,
    ].join(', ');
    final shieldExtent = r.isCodeOwner ? 20.0 : 0.0;

    final info = ExcludeSemantics(
      child: Row(
        children: [
          if (r.isCodeOwner) ...[
            CcTooltip(
              message: l10n.requiredByCodeOwners,
              child: Icon(AppIcons.shield, size: 14, color: t.fgBrandPrimary),
            ),
            const SizedBox(width: 6),
          ],
          PrReviewerAvatar(reviewer: r),
          const SizedBox(width: 8),
          Expanded(
            child: CcBadgedText(
              name,
              badge: badge,
              style: CcTypography.caption.copyWith(color: t.textPrimary),
            ),
          ),
        ],
      ),
    );

    // Keep the user/team hover target scoped to the identity portion so its
    // hover card does not obscure the trailing "Re-request review" tooltip,
    // and so team rows do not nest CcTappable inside CcTappable.
    final Widget identity = switch (r) {
      PrUserReviewer() => GitHubUserHoverTarget(
        login: r.user.login,
        isBot: r.isBot,
        avatarUrl: r.user.avatarUrl,
        child: Semantics(container: true, label: semanticLabel, child: info),
      ),
      PrTeamReviewer() => GitHubTeamHoverTarget(
        organization: organization,
        slug: r.slug,
        child: CcTappable(
          onPressed: () => context.go(
            teamProfileRoute(context.currentWorkspaceId!, organization, r.slug),
          ),
          semanticLabel: semanticLabel,
          borderRadius: AppRadii.brSm,
          builder: (_, _) => info,
        ),
      ),
    };

    final Widget? below = switch (memberReviews.length) {
      0 => null,
      1 => Padding(
        // Under the name, past the shield and the avatar as it is laid out:
        // the member badge makes this row's avatar wider than a plain one.
        padding: EdgeInsetsDirectional.only(
          start: shieldExtent + PrReviewerAvatar.extentOf(r) + 8,
          bottom: 4,
        ),
        child: ExcludeSemantics(
          child: Text(
            l10n.reviewedOnBehalfOf(githubAccountName(reviewedBy!.login)),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: CcTypography.caption.copyWith(color: t.textTertiary),
          ),
        ),
      ),
      _ => PrTeamMemberReviews(
        reviews: memberReviews,
        // Under the centre of the team avatar, past the code-owner shield.
        indent: shieldExtent + avatarSize / 2,
      ),
    };

    final Widget? action = pending || (onReRequest == null && onRemove == null)
        ? null
        : Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (onReRequest != null)
                CcTooltip(
                  message: l10n.reRequestReview,
                  child: _RowActionButton(
                    icon: AppIcons.repeat,
                    semanticLabel: l10n.reRequestReviewFor(name),
                    restingColor: t.fgTertiary,
                    activeColor: t.fgPrimary,
                    activeBackground: t.hoverStrong,
                    onPressed: onReRequest!,
                  ),
                ),
              if (onReRequest != null && onRemove != null)
                const SizedBox(width: 4),
              if (onRemove != null)
                _RowActionButton(
                  icon: AppIcons.x,
                  semanticLabel: l10n.removeLabel(name),
                  restingColor: t.fgQuaternary,
                  activeColor: t.fgErrorPrimary,
                  activeBackground: t.dangerSoft,
                  onPressed: onRemove!,
                ),
            ],
          );

    return PrRailTreeRow(
      accessory: quickAction,
      trailing: SizedBox(
        width: 22,
        height: 22,
        child: Center(
          child: pending
              ? const CcSpinner(size: 14)
              : ExcludeSemantics(
                  child: r.awaitsReady
                      // Not asked yet: the draft requests this code owner
                      // once it is marked ready.
                      ? CcTooltip(
                          message: l10n.reviewRequestedWhenReady,
                          child: Icon(
                            AppIcons.moon,
                            size: 14,
                            color: t.textTertiary,
                          ),
                        )
                      : PrReviewerStateDot(state: r.state),
                ),
        ),
      ),
      action: action,
      below: below,
      child: identity,
    );
  }
}

class _RowActionButton extends StatelessWidget {
  const _RowActionButton({
    required this.icon,
    required this.semanticLabel,
    required this.restingColor,
    required this.activeColor,
    required this.activeBackground,
    required this.onPressed,
  });

  final IconData icon;
  final String semanticLabel;
  final Color restingColor;
  final Color activeColor;
  final Color activeBackground;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return CcTappable(
      onPressed: onPressed,
      semanticLabel: semanticLabel,
      borderRadius: AppRadii.brSm,
      builder: (context, states) {
        final active =
            states.contains(WidgetState.hovered) ||
            states.contains(WidgetState.pressed);
        return Container(
          width: 22,
          height: 22,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: active ? activeBackground : const Color(0x00000000),
            borderRadius: AppRadii.brSm,
          ),
          child: Icon(
            icon,
            size: 14,
            color: active ? activeColor : restingColor,
          ),
        );
      },
    );
  }
}
