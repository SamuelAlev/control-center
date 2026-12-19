import 'dart:math' as math;

import 'package:cc_ui/src/components/cc_sidebar.dart';
import 'package:cc_ui/src/components/cc_tooltip.dart';
import 'package:cc_ui/src/components/cc_truncated_text.dart';
import 'package:cc_ui/src/foundation/cc_fluid_hover.dart';
import 'package:cc_ui/src/foundation/cc_motion.dart';
import 'package:cc_ui/src/foundation/cc_tappable.dart';
import 'package:cc_ui/src/foundation/cc_typography.dart';
import 'package:cc_ui/src/theme/cc_theme.dart';
import 'package:cc_ui/src/tokens/app_radii.dart';
import 'package:cc_ui/src/tokens/app_spacing.dart';
import 'package:cc_ui/src/tokens/design_system_tokens.dart';
import 'package:flutter/widgets.dart';

/// Navigation row for [CcSidebar]: [icon] + [label], always
/// [kCcSidebarItemExtent] (32px) tall.
///
/// Selected: solid `bgBrandSolid` + `accentOn` bold (not raw `accent` — contrast).
/// Animate selected fill via opacity, not Color.lerp from translucent hover
/// (lerp flashes dark brown at mid-t). [badge] must invert when [selected];
/// callers thread [selected] into the badge.
///
/// [collapsed]: 32×32 centered square; badge keeps full content (not a dot).
/// Collapsed state from nearest [CcSidebarScope], else local [collapsed].
class CcSidebarItem extends StatelessWidget implements CcFluidHoverTarget {
  /// Creates a [CcSidebarItem].
  const CcSidebarItem({
    super.key,
    required this.icon,
    required this.label,
    this.iconBuilder,
    this.selected = false,
    this.onPressed,
    this.badge,
    this.badgeBesideLabel = false,
    this.collapsed = false,
    this.extent = kCcSidebarItemExtent,
    this.semanticExpanded,
  });

  /// The leading nav icon (an [IconData] from the bundled icon font —
  /// declare app glyphs via `tool/gen_icon_seams.py`; see [CcIcons]).
  final IconData icon;

  /// Renders the leading icon instead of the plain [Icon] when set — for an
  /// icon whose content is dynamic (e.g. the calendar destination's
  /// day-of-month). Receives the state-dependent foreground color and the
  /// 18px icon size so the custom art tracks selection/hover exactly like a
  /// font glyph.
  final Widget Function(Color color, double size)? iconBuilder;

  /// The destination label.
  final String label;

  /// Whether this is the current selection.
  final bool selected;

  /// Tap handler. When null the row is non-interactive.
  final VoidCallback? onPressed;

  /// Open or closed, for assistive technology, when the row discloses the
  /// rows under it (a folder). Null for a row that discloses nothing.
  final bool? semanticExpanded;

  /// Optional trailing badge (e.g. a count). Collapses to a dot in rail mode.
  final Widget? badge;

  /// Places the [badge] immediately after the label's text with a
  /// [AppSpacing.sm] gap instead of pinned to the row's trailing edge — for a
  /// badge that reports state (a status dot) rather than a count that reads as
  /// belonging to the whole row. The label relaxes to its intrinsic width, so
  /// a long label still ellipsizes before it can crowd the badge.
  ///
  /// Rail mode is unchanged: with no label the badge keeps its full content
  /// straddling the square's top-right corner either way.
  final bool badgeBesideLabel;

  /// Icon-only rail mode fallback when there is no [CcSidebarScope] ancestor.
  final bool collapsed;

  /// Expanded row height. [kCcSidebarItemExtent] unless the row sits in a
  /// list of taller rows it has to match (a folder among the space cards).
  final double extent;

  static const double _labelSize = 14;
  static const double _labelHeight = 1.4;

  @override
  bool get fluidHoverEnabled => onPressed != null;

  Color _hoverFill(
    DesignSystemTokens t,
    Set<WidgetState> states, {
    required bool fluidActive,
  }) {
    if (states.contains(WidgetState.pressed)) {
      return t.hoverStrong;
    }
    if (states.contains(WidgetState.hovered)) {
      return fluidActive ? t.hover.withValues(alpha: 0) : t.hover;
    }
    // Alpha-0 hover colour (not transparent-black) so AnimatedContainer lerps
    // only alpha on hover↔idle, avoiding a dark-gray flash.
    return t.hover.withValues(alpha: 0);
  }

  Widget _buildBody(
    DesignSystemTokens t,
    Color hoverFill, {
    required bool collapsed,
    required bool transitioning,
    required Duration duration,
    required double rowExtent,
  }) {
    final fg = selected ? t.accentOn : t.textSecondary;
    const iconSize = 18.0;
    // Selecting snaps: the row the user just pressed reads as current on the
    // very next frame instead of fading in over CcMotion.fast behind the
    // click. Deselecting (the row being left) and hover keep their fade.
    // Fill, border and ink all take this one duration, so they stay in
    // lockstep either way — a white label snapped on while the fill is still
    // fading in would read as white-on-wash.
    final selection = selected ? Duration.zero : duration;
    return TweenAnimationBuilder<Color?>(
      duration: selection,
      curve: CcMotion.standard,
      tween: ColorTween(end: fg),
      builder: (context, animatedFg, _) {
        final contentColor = animatedFg ?? fg;
        final leadingIcon =
            iconBuilder?.call(contentColor, iconSize) ??
            Icon(icon, size: iconSize, color: contentColor);

        final Widget content = collapsed
            ? Center(child: leadingIcon)
            : Row(
                children: [
                  leadingIcon,
                  const SizedBox(width: AppSpacing.sm),
                  // The label fades while the sidebar's width animates
                  // (kept in the layout so the row geometry never
                  // changes), which is what makes the toggle read as
                  // labels appearing/disappearing instead of anything
                  // moving.
                  //
                  // Stretched tight either way — the hug of the
                  // beside-label variant happens INSIDE the paragraph, not
                  // through flex: a loose flex label cannot pull a
                  // following sibling along its actual text width (the flex
                  // algorithm seats that sibling at the end of the label's
                  // SLOT, which lands back on the trailing edge).
                  Flexible(
                    fit: FlexFit.tight,
                    child: AnimatedOpacity(
                      opacity: transitioning ? 0 : 1,
                      duration: duration,
                      curve: CcMotion.standard,
                      child: badgeBesideLabel && badge != null && !transitioning
                          // The badge rides the text's own layout as a
                          // trailing WidgetSpan: a short label leaves the
                          // rest of the row empty (the badge hugs the words
                          // with a small gap) and a long label ellipsizes
                          // BEFORE the span instead of overflowing it.
                          ? Text.rich(
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              TextSpan(
                                text: label,
                                style: TextStyle(
                                  fontSize: _labelSize,
                                  height: _labelHeight,
                                  fontWeight: selected
                                      ? FontWeight.w700
                                      : CcTypography.regularWeight,
                                  color: contentColor,
                                ),
                                children: [
                                  WidgetSpan(
                                    alignment: PlaceholderAlignment.middle,
                                    child: Padding(
                                      padding: const EdgeInsetsDirectional.only(
                                        start: AppSpacing.sm,
                                      ),
                                      child: badge!,
                                    ),
                                  ),
                                ],
                              ),
                            )
                          // An ellipsized label shows its full text on
                          // hover/focus.
                          : CcTruncatedText(
                              label,
                              tooltipPlacement: CcTooltipPlacement.end,
                              style: TextStyle(
                                fontSize: _labelSize,
                                height: _labelHeight,
                                // The selected label goes BOLD on the soft
                                // tint — weight plus ink carry the current
                                // destination.
                                fontWeight: selected
                                    ? FontWeight.w700
                                    : CcTypography.regularWeight,
                                color: contentColor,
                              ),
                            ),
                    ),
                  ),
                  // A trailing count badge sits outside the paragraph so it
                  // stays pinned to the row's right edge. Both badge flavors
                  // leave the layout entirely during the width animation: as
                  // the row narrows they would overflow otherwise.
                  if (!badgeBesideLabel && badge != null && !transitioning) ...[
                    const SizedBox(width: AppSpacing.sm),
                    badge!,
                  ],
                ],
              );

        // Hover wash lives on the AnimatedContainer (same-RGB alpha lerp).
        // The selected brand fill is a sibling overlay that fades in via
        // opacity — never Color.lerped into that wash. Padding sits on the
        // content, not the container, so the overlay is full-bleed. The 1px
        // accent border is a foregroundDecoration so it still rims the
        // orange (invisible in light, a brighter edge in dark).
        final Widget container = AnimatedContainer(
          // The selected row's hover wash sits under the opaque brand fill,
          // so snapping it with the selection costs nothing visible.
          duration: selection,
          curve: CcMotion.standard,
          // The expanded row height is fixed at 32px (design rule) unless a
          // list of taller rows asks for [extent]; the 18px icon and label
          // center vertically inside it.
          height: collapsed ? null : rowExtent,
          decoration: BoxDecoration(
            color: hoverFill,
            borderRadius: AppRadii.brSm,
          ),
          foregroundDecoration: BoxDecoration(
            border: Border.all(
              color: selected ? t.accent : t.accent.withValues(alpha: 0),
              width: 1,
            ),
            borderRadius: AppRadii.brSm,
          ),
          child: Stack(
            fit: StackFit.expand,
            children: [
              IgnorePointer(
                child: AnimatedOpacity(
                  opacity: selected ? 1 : 0,
                  duration: selection,
                  curve: CcMotion.standard,
                  child: ColoredBox(color: t.bgBrandSolid),
                ),
              ),
              Padding(
                // 10px left inset: align icon with group-header text and keep
                // icon center at x=27 (matches collapsed 54px rail). Accent
                // border is paint-only (no inset). Trailing inset → 0 while
                // width animates so expanded geometry fits 38px rail content.
                padding: collapsed
                    ? EdgeInsets.zero
                    : EdgeInsetsDirectional.only(
                        start: 10,
                        end: transitioning ? 0 : 10,
                      ),
                child: content,
              ),
            ],
          ),
        );

        if (!collapsed) {
          return container;
        }
        // Rail mode: the button is a fixed 32×32 square centered in the rail
        // content width. The badge — the same [badge] the expanded row shows
        // trailing, count and all, never a bare dot — straddles the square's
        // top-trailing corner like a notification badge.
        return Center(
          child: SizedBox.square(
            dimension: kCcSidebarItemExtent,
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                Positioned.fill(child: container),
                if (badge != null)
                  PositionedDirectional(
                    top: -AppSpacing.xs,
                    end: -AppSpacing.sm,
                    child: badge!,
                  ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final t = context.ds;
    final collapsed = CcSidebarScope.collapsedOf(context) ?? this.collapsed;
    final transitioning = CcSidebarScope.transitioningOf(context) ?? false;
    final duration = CcMotion.resolveFade(context, CcMotion.fast);
    // The row keeps [extent] at the default text size and grows by as much as
    // the label's line does at a larger one, so the label is never cut off.
    const line = _labelSize * _labelHeight;
    final scaledLine =
        MediaQuery.textScalerOf(context).scale(_labelSize) * _labelHeight;
    final rowExtent = math.max(extent, extent - line + scaledLine);

    final Widget result;
    if (onPressed == null) {
      result = _buildBody(
        t,
        t.hover.withValues(alpha: 0),
        collapsed: collapsed,
        transitioning: transitioning,
        duration: duration,
        rowExtent: rowExtent,
      );
    } else {
      result = CcTappable(
        onPressed: onPressed,
        borderRadius: AppRadii.brSm,
        // The expanded row's visible label names it; the rail has none.
        semanticLabel: collapsed ? label : null,
        semanticSelected: selected ? true : null,
        semanticExpanded: semanticExpanded,
        // The brand focus ring would vanish against the selected row's solid
        // brand fill, so on that row the ring is `accentOn` like its ink.
        focusRingColor: selected ? t.accentOn : null,
        builder: (context, states) => _buildBody(
          t,
          _hoverFill(
            t,
            states,
            fluidActive: CcFluidHover.isItemActive(context),
          ),
          collapsed: collapsed,
          transitioning: transitioning,
          duration: duration,
          rowExtent: rowExtent,
        ),
      );
    }

    // In the icon-only rail the label is hidden; surface it on hover/focus so a
    // sighted user can still identify the destination. The tooltip opens to the
    // RIGHT of the rail — the sidebar hugs the window's left edge, so that is
    // the only side with room, and opening below would cover the items under
    // it. A [CcSidebarToolbar] overrides this through the scope.
    if (collapsed) {
      return CcTooltip(
        placement:
            CcSidebarScope.tooltipPlacementOf(context) ??
            CcTooltipPlacement.end,
        message: label,
        child: result,
      );
    }
    return result;
  }
}
