import 'package:cc_domain/features/pr_review/domain/entities/pr_review_submission.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pr_reviewer.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/pr_review/presentation/utils/review_status_palette.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:control_center/shared/widgets/github_team_avatar.dart';
import 'package:control_center/shared/widgets/github_user_avatar.dart';
import 'package:flutter/widgets.dart';

/// Avatar for a [PrReviewer] row: a user avatar, a team logo, or — for a
/// merged team — the team logo with the reviewing member's avatar badged on it.
class PrReviewerAvatar extends StatelessWidget {
  /// Creates a [PrReviewerAvatar].
  const PrReviewerAvatar({super.key, required this.reviewer});

  /// The reviewer whose avatar is rendered.
  final PrReviewer reviewer;

  /// Extent of a user avatar or a team logo.
  static const double glyphSize = 20;

  /// Extent of a team logo with the reviewing member badged on it.
  static const double badgedSize = 24;

  /// How wide [reviewer]'s avatar is laid out, for whatever lines up under
  /// the name beside it.
  static double extentOf(PrReviewer reviewer) =>
      reviewer is PrTeamReviewer && reviewer.reviews.length == 1
      ? badgedSize
      : glyphSize;

  @override
  Widget build(BuildContext context) {
    final r = reviewer;
    if (r is PrUserReviewer) {
      return GitHubUserAvatar(
        login: r.user.login,
        avatarUrl: r.user.avatarUrl,
        size: glyphSize,
        // A bot has no user profile to open.
        showHoverCard: !r.isBot,
      );
    }
    final team = r as PrTeamReviewer;
    final teamGlyph = GitHubTeamAvatar(
      name: team.name,
      avatarUrl: team.avatarUrl,
      size: glyphSize,
    );
    // The badge names the one member who reviewed; several members are listed
    // under the row instead.
    if (team.reviews.length != 1) {
      return teamGlyph;
    }
    final member = team.reviews.single.user;
    return SizedBox(
      width: badgedSize,
      height: badgedSize,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          teamGlyph,
          PositionedDirectional(
            end: -2,
            bottom: -2,
            child: Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color:
                      context.designSystem?.bgPrimary ??
                      DesignSystemTokens.light().bgPrimary,
                  width: 1.5,
                ),
              ),
              child: GitHubUserAvatar(
                login: member.login,
                avatarUrl: member.avatarUrl,
                size: 14,
                showHoverCard: false,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Resting review-verdict glyph for a reviewer row.
class PrReviewerStateDot extends StatelessWidget {
  /// Creates a [PrReviewerStateDot].
  const PrReviewerStateDot({
    super.key,
    required this.state,
    this.showTooltip = true,
  });

  /// The reviewer's current submission state.
  final PrReviewSubmissionState state;

  /// Whether the glyph carries its own tooltip. Off where the surrounding row
  /// already says the state in words (a tree group row's tooltip).
  final bool showTooltip;

  /// The words for [state], used by the glyph's tooltip and the row's
  /// screen-reader label alike.
  static String labelFor(
    PrReviewSubmissionState state,
    AppLocalizations l10n,
  ) => switch (state) {
    PrReviewSubmissionState.approved => l10n.approved,
    PrReviewSubmissionState.changesRequested => l10n.changesRequested,
    PrReviewSubmissionState.commented => l10n.commented,
    PrReviewSubmissionState.pending => l10n.reviewRequested,
  };

  @override
  Widget build(BuildContext context) {
    final muted =
        context.designSystem?.textTertiary ??
        DesignSystemTokens.light().textTertiary;
    final (color, icon) = switch (state) {
      PrReviewSubmissionState.approved => (
        ReviewStatusColors.success,
        AppIcons.checkCircle2,
      ),
      PrReviewSubmissionState.changesRequested => (
        ReviewStatusColors.failure,
        AppIcons.xCircle,
      ),
      PrReviewSubmissionState.commented => (muted, AppIcons.messageCircle),
      PrReviewSubmissionState.pending => (muted, AppIcons.clock),
    };
    final glyph = Icon(icon, size: 14, color: color);
    if (!showTooltip) {
      return glyph;
    }
    return CcTooltip(
      message: labelFor(state, AppLocalizations.of(context)),
      child: glyph,
    );
  }
}
