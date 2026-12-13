import 'package:cc_ui/cc_ui.dart';
import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';

/// Label + count row for the inbox, PR-repo and pipeline filter rails.
///
/// Selection is the wash only. Bumping [FontWeight] on the active label
/// makes SkWasm's text painter (variable Manrope + [TextOverflow.ellipsis])
/// report a huge advance, so a name that fits while idle ("ControlCenter/repo-a")
/// paints as "Contro..." with a gap before the count.
class CountRailItem extends StatelessWidget implements CcFluidHoverTarget {
  /// Creates a [CountRailItem].
  const CountRailItem({
    super.key,
    required this.label,
    required this.count,
    required this.selected,
    required this.onPressed,
  });

  /// Left-side label (section name, `owner/repo`, filter, …).
  final String label;

  /// Right-side tabular count.
  final int count;

  /// Whether this row is the current selection.
  final bool selected;

  /// Tap handler.
  final VoidCallback onPressed;

  /// [count] in the reader's locale, compact past a thousand ("9.4K").
  static String _compact(BuildContext context, int count) {
    final locale = Localizations.maybeLocaleOf(context)?.toString();
    return (NumberFormat.compact(
      locale: locale != null && NumberFormat.localeExists(locale)
          ? locale
          : null,
    )..maximumFractionDigits = 1).format(count);
  }

  @override
  bool get fluidHoverEnabled => true;

  @override
  Widget build(BuildContext context) {
    final tokens = context.designSystem ?? DesignSystemTokens.light();

    return Semantics(
      selected: selected,
      child: CcTappable(
        onPressed: onPressed,
        semanticLabel: '$label · $count',
        builder: (context, states) {
          final hovered = states.contains(WidgetState.hovered);
          final fluidActive = CcFluidHover.isItemActive(context);
          // Translucent `hover` / `hoverStrong` as a box fill double-paints
          // glyphs on SkWasm. Pre-blend onto the page canvas so every fill
          // is opaque. Idle is the canvas itself, not alpha-0 of the hover
          // token: Color.lerp of that wash (fg RGB @ 0%) into the selected
          // blend peaks at a dark gray at t≈0.5 — the click flash on the
          // PR repo rail. Pointer hover is painted once by [CcFluidHover]
          // when this row is the nearest target.
          final Color bg;
          if (selected) {
            bg = Color.alphaBlend(tokens.hoverStrong, tokens.canvas);
          } else if (hovered && !fluidActive) {
            bg = Color.alphaBlend(tokens.hover, tokens.canvas);
          } else {
            bg = tokens.canvas;
          }
          return AnimatedContainer(
            duration: CcMotion.resolveFade(context, CcMotion.fast),
            curve: CcMotion.standard,
            width: double.infinity,
            height: kCcSidebarItemExtent,
            color: bg,
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    // Keep the caption's 16px line. Manrope's g/y descend
                    // ~3px below the baseline; `height: 1` shrinks the line
                    // to the 12px em square, and an ellipsized label clips
                    // to that box, so the tails are sliced off.
                    style: CcTypography.caption.copyWith(
                      color: tokens.textPrimary,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                const SizedBox(width: AppSpacing.sm),
                Text(
                  // Compact past a thousand ("9.4K", in the reader's
                  // locale): the rail is narrow and a history count is read
                  // for its size. The exact number stays in the semantic
                  // label.
                  _compact(context, count),
                  // Same line height as the label so the baselines align.
                  style: CcTypography.caption.copyWith(
                    color: count > 0 ? tokens.textSecondary : tokens.idle,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
