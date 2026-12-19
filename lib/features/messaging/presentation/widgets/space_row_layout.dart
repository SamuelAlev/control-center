import 'dart:math' as math;

import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/messaging/presentation/widgets/space_flyout.dart';
import 'package:control_center/features/messaging/presentation/widgets/space_row_adornments.dart';
import 'package:control_center/features/messaging/presentation/widgets/space_row_label.dart';
import 'package:flutter/rendering.dart' show OverflowBoxFit;
import 'package:flutter/widgets.dart';

export 'package:control_center/features/messaging/presentation/widgets/space_row_adornments.dart'
    show kSpaceRowSignalSize, kSpaceSidebarTrailingControl;

/// Horizontal inset of a space row.
const double kSpaceSidebarPad = 10;

/// Air above and below a space card's title. The title row keeps both insets
/// whether or not its list is open, so opening does not resize the title
/// block. Kept tight so the space list reads as one list, not separate cards.
const double kSpaceSidebarCardInset = AppSpacing.xs;

/// Icon column of a row that leads with an icon (the tray's link rows).
/// Space and conversation rows have none: their title starts at the inset.
const double kSpaceSidebarMarkSlot = 16;

/// Gap after that icon column.
const double kSpaceSidebarMarkGap = 16;

/// Conversation titles. One step under the space name: [CcTypography.bodySm].
const double kConversationLabelFontSize = 13;

/// Nested conversation row. Shorter than a space so the list stays tight.
const double kConversationRowExtent = 24;

/// Width the overflow trigger occupies, including its leading gap.
const double kSpaceSidebarOverflowSlot = kSpaceSidebarTrailingControl + 4;

/// Air inside a two-line row, so the subtitle shares the title's wash.
const double _kTwoLinePad = AppSpacing.xxs;

/// Title, optional subtitle, and an overflow slot that does not shift text.
class SpaceRowLayout extends StatelessWidget {
  /// Creates a [SpaceRowLayout].
  const SpaceRowLayout({
    super.key,
    required this.tokens,
    this.leading,
    this.signal,
    required this.label,
    this.labelScrambling = false,
    required this.contentColor,
    required this.caption,
    required this.filled,
    required this.indent,
    this.cardInset = EdgeInsets.zero,
    required this.transitioning,
    this.titleNamesRow = false,
    required this.hasMenu,
    required this.showMenu,
    required this.hoverColor,
    this.markSlot = kSpaceSidebarMarkSlot,
    this.markGap = kSpaceSidebarMarkGap,
    this.labelFontSize = 14,
    this.extent = kCcSidebarItemExtent,
    this.subtitle,
    this.trailingLabel,
    this.count,
    this.menuItems,
    this.menuSemanticLabel,
    this.hoverCard,
  });

  /// Tokens for the brand fill and its border.
  final DesignSystemTokens tokens;

  /// An icon column before the title. Null leaves no column.
  final Widget? leading;

  /// The running spinner or attention dot in front of a space's or
  /// conversation's title. Null leaves the title at the inset.
  final Widget? signal;

  /// Primary line.
  final String label;

  /// Whether [label]'s letters churn (see [CcScrambleText]).
  final bool labelScrambling;

  /// Animated foreground colour.
  final Color contentColor;

  /// Colour for the subtitle and the relative time.
  final Color caption;

  /// Whether the brand fill is showing.
  final bool filled;

  /// Extra start inset.
  final double indent;

  /// Vertical air the fill paints, matching the space row card inset.
  final EdgeInsets cardInset;

  /// Sidebar width is animating, so trailing chrome is hidden.
  final bool transitioning;

  /// Whether the row's node is already named by [label] (see
  /// [SpaceRowLabel.titleNamesRow]).
  final bool titleNamesRow;

  /// Whether a slot is reserved for the overflow trigger.
  final bool hasMenu;

  /// Whether the trigger is painted in that slot.
  final bool showMenu;

  /// Width of the leading column.
  final double markSlot;

  /// Space between the leading column and the title.
  final double markGap;

  /// Primary-line size. Space titles stay at 14; conversations step down.
  final double labelFontSize;

  /// Single-line height. Spaces use the sidebar item extent.
  final double extent;

  /// Hover wash, already resolved against the fluid-hover group.
  final Color hoverColor;

  /// Second line under the title.
  final Widget? subtitle;

  /// Short trailing caption.
  final String? trailingLabel;

  /// Optional count chip. Null hides it.
  final int? count;

  /// Overflow actions. Null hides the trigger.
  final List<CcMenuItem>? menuItems;

  /// Accessible name for the overflow trigger.
  final String? menuSemanticLabel;

  /// What the row's flyout shows on a hover dwell (see
  /// [SpaceFlyoutTarget]), in place of the title's own tooltip.
  final Widget? hoverCard;

  bool get _twoLine => subtitle != null;

  @override
  Widget build(BuildContext context) {
    final t = tokens;
    // Fixed columns. The rail is narrower than these mid-animation.
    final leading = this.leading;
    final minRowWidth =
        (leading == null ? 0.0 : markSlot + markGap) +
        (hasMenu ? kSpaceSidebarOverflowSlot : 0);
    // Selecting snaps — the pressed row reads as current on the next frame —
    // while the row being left and hover keep the CcMotion.fast fade. The
    // hover wash under an opaque fill is invisible, so it snaps along.
    final fade = CcMotion.resolve(context, CcMotion.fast);
    final selection = filled ? Duration.zero : fade;
    final row = AnimatedContainer(
      duration: selection,
      curve: CcMotion.standard,
      height: _twoLine ? null : extent + cardInset.vertical,
      decoration: BoxDecoration(color: hoverColor, borderRadius: AppRadii.brSm),
      foregroundDecoration: BoxDecoration(
        border: Border.all(
          color: filled ? t.accent : t.accent.withValues(alpha: 0),
          width: 1,
        ),
        borderRadius: AppRadii.brSm,
      ),
      child: Stack(
        // Expand so a one-line title centers in the fixed height.
        fit: _twoLine ? StackFit.loose : StackFit.expand,
        children: [
          Positioned.fill(
            child: IgnorePointer(
              child: AnimatedOpacity(
                opacity: filled ? 1 : 0,
                duration: selection,
                curve: CcMotion.standard,
                child: ColoredBox(color: t.bgBrandSolid),
              ),
            ),
          ),
          Padding(
            padding: EdgeInsetsDirectional.only(
              start: kSpaceSidebarPad + indent,
              end: transitioning ? 0 : kSpaceSidebarPad,
              top: (_twoLine ? _kTwoLinePad : 0) + cardInset.top,
              bottom: (_twoLine ? _kTwoLinePad : 0) + cardInset.bottom,
            ),
            // While the sidebar width animates the rail drops below the fixed
            // columns. Lay out at their width and let the hidden title spill
            // past the end instead of overflowing the row.
            child: LayoutBuilder(
              builder: (context, constraints) => OverflowBox(
                alignment: AlignmentDirectional.centerStart,
                fit: OverflowBoxFit.deferToChild,
                maxWidth: math.max(constraints.maxWidth, minRowWidth),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    if (leading != null) ...[
                      SizedBox(
                        width: markSlot,
                        height: markSlot,
                        child: Center(
                          child: IconTheme.merge(
                            data: IconThemeData(
                              color: contentColor,
                              size: markSlot,
                            ),
                            child: leading,
                          ),
                        ),
                      ),
                      SizedBox(width: markGap),
                    ],
                    Expanded(
                      child: AnimatedOpacity(
                        opacity: transitioning ? 0 : 1,
                        duration: CcMotion.fast,
                        curve: CcMotion.standard,
                        child: SpaceRowLabel(
                          label: label,
                          labelScrambling: labelScrambling,
                          labelFontSize: labelFontSize,
                          contentColor: contentColor,
                          caption: caption,
                          filled: filled,
                          transitioning: transitioning,
                          titleNamesRow: titleNamesRow,
                          signal: signal,
                          subtitle: subtitle,
                          trailingLabel: trailingLabel,
                          count: count,
                          titleTooltip: hoverCard == null,
                        ),
                      ),
                    ),
                    if (hasMenu)
                      const SizedBox(width: kSpaceSidebarOverflowSlot),
                  ],
                ),
              ),
            ),
          ),
          if (hasMenu)
            PositionedDirectional(
              // Inset is fill; the trigger stays on the title block.
              top: cardInset.top,
              bottom: cardInset.bottom,
              end: kSpaceSidebarPad,
              child: Center(
                // Reads the enclosing card's reveal here, at the trigger, so
                // the card's hover rebuilds this and not the row.
                child: Builder(
                  builder: (context) => SpaceRowOverflowMenu(
                    items: menuItems!,
                    semanticLabel: menuSemanticLabel!,
                    color: contentColor,
                    revealed: showMenu || SpaceMenuReveal.of(context),
                    selected: filled,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
    final card = hoverCard;
    return card == null ? row : SpaceFlyoutTarget(card: card, child: row);
  }
}
