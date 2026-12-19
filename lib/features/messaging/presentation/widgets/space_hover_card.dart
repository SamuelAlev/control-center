import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/messaging/presentation/widgets/space_pr_card_list.dart';
import 'package:control_center/features/messaging/presentation/widgets/space_row_prs.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:control_center/shared/utils/relative_time.dart';
import 'package:flutter/widgets.dart';

/// Widest a space's hover card grows before a title wraps or cuts off.
const double kSpaceHoverCardWidth = 360;

/// Side of every glyph in the card.
const double kSpaceCardGlyph = 12;

/// What a space row shows on a hover dwell, in the tooltip's ink panel: the
/// whole name, when it last changed, and its pull requests by repository.
/// Reading only: nothing in it takes a press.
class SpaceHoverCard extends StatelessWidget {
  /// Creates a [SpaceHoverCard].
  const SpaceHoverCard({
    super.key,
    required this.name,
    required this.updatedAt,
    required this.prs,
  });

  /// The space's name, shown whole.
  final String name;

  /// When the space last changed.
  final DateTime updatedAt;

  /// The space's pull requests. Empty leaves the list out.
  final SpaceRowPrs prs;

  @override
  Widget build(BuildContext context) {
    final t = context.designSystem ?? DesignSystemTokens.light();
    final l10n = AppLocalizations.of(context);
    final quiet = spaceCardQuietInk(t);
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.xs,
        vertical: AppSpacing.xs,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            name,
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
            style: CcTypography.body.copyWith(
              color: t.textWhite,
              fontWeight: CcTypography.mediumWeight,
            ),
          ),
          const SizedBox(height: AppSpacing.xxs),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(AppIcons.clock3, size: kSpaceCardGlyph, color: quiet),
              const SizedBox(width: AppSpacing.xs),
              Flexible(
                child: Text(
                  l10n.updatedAgo(formatRelativeTime(context, updatedAt)),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(color: quiet),
                ),
              ),
            ],
          ),
          if (!prs.isEmpty) ...[
            Padding(
              padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
              child: SizedBox(
                height: 1,
                width: double.infinity,
                child: ColoredBox(color: t.textWhite.withValues(alpha: 0.14)),
              ),
            ),
            SpacePrCardList(prs: prs),
          ],
        ],
      ),
    );
  }
}
