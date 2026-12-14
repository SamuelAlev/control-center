import 'package:cc_domain/features/pr_review/domain/entities/pr_reviewer.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/pr_review/presentation/widgets/pr_reviewer_badges.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/widgets/github_user_avatar.dart';
import 'package:control_center/shared/widgets/github_user_hover_target.dart';
import 'package:flutter/widgets.dart';

/// The members who reviewed on a team's behalf, one line each, hung off the
/// team row by a branch line. Shown when more than one member reviewed; a
/// single member stays merged into the team row.
class PrTeamMemberReviews extends StatelessWidget {
  /// Creates a [PrTeamMemberReviews].
  const PrTeamMemberReviews({
    super.key,
    required this.reviews,
    required this.indent,
  });

  /// The members' reviews, in display order.
  final List<PrTeamMemberReview> reviews;

  /// Inline-start offset of the branch line, so it drops from the centre of
  /// the team's avatar.
  final double indent;

  @override
  Widget build(BuildContext context) {
    final t = context.designSystem ?? DesignSystemTokens.light();
    final l10n = AppLocalizations.of(context);
    return Padding(
      padding: EdgeInsetsDirectional.only(start: indent),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (var i = 0; i < reviews.length; i++)
            _MemberLine(
              review: reviews[i],
              isLast: i == reviews.length - 1,
              // Border tokens all but vanish on the dark panel; the agents
              // tree settled on this softened foreground for its guide.
              branchColor: t.fgDisabled.withValues(alpha: 0.7),
              textColor: t.textPrimary,
              semanticLabel: [
                reviews[i].user.login,
                PrReviewerStateDot.labelFor(reviews[i].state, l10n),
              ].join(', '),
            ),
        ],
      ),
    );
  }
}

class _MemberLine extends StatelessWidget {
  const _MemberLine({
    required this.review,
    required this.isLast,
    required this.branchColor,
    required this.textColor,
    required this.semanticLabel,
  });

  static const double _height = 26;
  static const double _branchWidth = 18;

  final PrTeamMemberReview review;
  final bool isLast;
  final Color branchColor;
  final Color textColor;
  final String semanticLabel;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: _height,
      child: Row(
        children: [
          CustomPaint(
            size: const Size(_branchWidth, _height),
            painter: _BranchPainter(
              color: branchColor,
              isLast: isLast,
              textDirection: Directionality.of(context),
            ),
          ),
          // Lands the member avatar on the team name's start edge.
          const SizedBox(width: 2),
          Expanded(
            child: GitHubUserHoverTarget(
              login: review.user.login,
              avatarUrl: review.user.avatarUrl,
              avatarSize: 16,
              child: Semantics(
                container: true,
                label: semanticLabel,
                child: ExcludeSemantics(
                  child: Row(
                    children: [
                      GitHubUserAvatar(
                        login: review.user.login,
                        avatarUrl: review.user.avatarUrl,
                        size: 16,
                        showHoverCard: false,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          review.user.login,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: CcTypography.caption.copyWith(
                            color: textColor,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          SizedBox(
            width: 22,
            height: 22,
            child: Center(
              child: ExcludeSemantics(
                child: PrReviewerStateDot(state: review.state),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Draws one member's branch: the trunk coming down from the team row, a
/// rounded elbow into this line, and — unless this is the last member — the
/// trunk carrying on to the next one.
class _BranchPainter extends CustomPainter {
  const _BranchPainter({
    required this.color,
    required this.isLast,
    required this.textDirection,
  });

  static const double _radius = 6;

  final Color color;
  final bool isLast;
  final TextDirection textDirection;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;
    final rtl = textDirection == TextDirection.rtl;
    // Painter coordinates are physical; the trunk sits on the inline-start
    // edge, so its x is mirrored by hand.
    double x(double fromStart) => rtl ? size.width - fromStart : fromStart;
    final midY = size.height / 2;
    final path = Path()
      ..moveTo(x(0.5), 0)
      ..lineTo(x(0.5), midY - _radius)
      ..quadraticBezierTo(x(0.5), midY, x(0.5 + _radius), midY)
      ..lineTo(x(size.width), midY);
    if (!isLast) {
      path
        ..moveTo(x(0.5), midY - _radius)
        ..lineTo(x(0.5), size.height);
    }
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(_BranchPainter oldDelegate) =>
      color != oldDelegate.color ||
      isLast != oldDelegate.isLast ||
      textDirection != oldDelegate.textDirection;
}
