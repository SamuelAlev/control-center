import 'dart:async';

import 'package:cc_ui/src/components/cc_tooltip.dart';
import 'package:cc_ui/src/foundation/cc_depth_switcher.dart';
import 'package:cc_ui/src/foundation/cc_fluid_hover.dart';
import 'package:cc_ui/src/foundation/cc_motion.dart';
import 'package:cc_ui/src/theme/cc_theme.dart';
import 'package:cc_ui/src/tokens/app_spacing.dart';
import 'package:flutter/widgets.dart';

/// The expanded sidebar width.
const double _kExpandedWidth = 248;

/// The collapsed icon-only rail width. 54px puts the centered 32px item
/// squares on the same x=27 line the expanded rows pin their icon centers
/// to, so toggling the rail never moves an icon.
const double _kCollapsedWidth = 54;

/// The sidebar item extent in both expanded and collapsed modes.
const double kCcSidebarItemExtent = 32;

/// Distance from a [CcSidebarItem]'s leading edge to its 18px icon center:
/// 10px start padding + 9px half-icon. Nested tree rails
/// ([CcSidebarBranch]) pin to this x so they continue the parent icon's
/// spine. The row's 1px accent border is paint-only and is not part of
/// this offset.
const double kCcSidebarItemIconCenter = 19;

/// The share of the body a pinned block may occupy before it starts scrolling
/// itself. The cap only binds on a window too short to hold the pinned nav; it
/// exists so the scrolling body can never be squeezed to nothing (and so a
/// short window degrades instead of overflowing).
const double _kPinnedMaxFraction = 0.6;

/// Propagates the sidebar's [collapsed] state down to descendant
/// [CcSidebarItem]s and [CcSidebarGroup]s via the element tree.
///
/// Items read this with [CcSidebarScope.collapsedOf] so a single `collapsed`
/// flag on [CcSidebar] flips every row into icon-only rail mode without each
/// call site threading the flag manually.
///
/// [transitioning] is true while the sidebar's width is animating between the
/// two modes. It is published separately from [collapsed] so content can keep
/// its expanded geometry while labels and badges are out of the way — that is
/// what makes the toggle blend smoothly.
class CcSidebarScope extends InheritedWidget {
  /// Creates a [CcSidebarScope].
  const CcSidebarScope({
    required this.collapsed,
    this.transitioning = false,
    this.tooltipPlacement = CcTooltipPlacement.end,
    required super.child,
    super.key,
  });

  /// Whether the enclosing sidebar is collapsed to the icon-only rail.
  final bool collapsed;

  /// Whether the sidebar is mid-animation between expanded and collapsed.
  final bool transitioning;

  /// Where an icon-only item's label tooltip opens. The rail opens toward the
  /// content, the only side with room; a horizontal strip opens above, so the
  /// tooltip never covers the item beside it.
  final CcTooltipPlacement tooltipPlacement;

  /// The nearest sidebar's collapsed flag, or null when there is no
  /// [CcSidebarScope] ancestor.
  static bool? collapsedOf(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<CcSidebarScope>()?.collapsed;

  /// The nearest sidebar's transitioning flag, or null when there is no
  /// [CcSidebarScope] ancestor.
  static bool? transitioningOf(BuildContext context) => context
      .dependOnInheritedWidgetOfExactType<CcSidebarScope>()
      ?.transitioning;

  /// The nearest sidebar's tooltip placement, or null when there is no
  /// [CcSidebarScope] ancestor.
  static CcTooltipPlacement? tooltipPlacementOf(BuildContext context) => context
      .dependOnInheritedWidgetOfExactType<CcSidebarScope>()
      ?.tooltipPlacement;

  @override
  bool updateShouldNotify(CcSidebarScope oldWidget) =>
      collapsed != oldWidget.collapsed ||
      transitioning != oldWidget.transitioning ||
      tooltipPlacement != oldWidget.tooltipPlacement;
}

/// Vertical app-shell nav: optional [header], scrolling [children], optional
/// pinned [footer]. [background] defaults to the `sidebar` token.
///
/// [collapsed] animates to a 54px rail ([CcMotion.slow]) and publishes via
/// [CcSidebarScope]. Scope flip is deferred from width animation: collapse keeps
/// expanded geometry until rail width arrives; expand swaps first. Icon centers
/// stay on x=27 in both modes. Trailing 1px `borderPrimary` hairline is inside
/// bounds (no layout shift).
///
/// [depth] drills the sidebar into a sub-navigation (e.g. settings) without
/// swapping the [header]: everything below it — pinned, scrolling and footer —
/// slides through a [CcDepthSwitcher] when the depth changes.
class CcSidebar extends StatefulWidget {
  /// Creates a [CcSidebar].
  const CcSidebar({
    super.key,
    required this.children,
    this.pinnedChildren = const [],
    this.childrenHeader,
    this.childrenFrame,
    this.header,
    this.footer,
    this.headerGap = AppSpacing.md,
    this.footerGap = AppSpacing.md,
    this.width = _kExpandedWidth,
    this.collapsed = false,
    this.depth = 0,
    this.background,
  });

  /// Body content — usually [CcSidebarGroup]s and [CcSidebarItem]s. This is
  /// the scrolling region, and the only one carrying a scrollbar.
  final List<Widget> children;

  /// Content held between the [header] and the scrolling [children], fixed in
  /// place. A sidebar whose body is one long open-ended list (spaces, files,
  /// threads) puts its finite nav here so the scrollbar reports the length of
  /// THAT list rather than of the whole panel — a thumb spanning fixed rows
  /// misstates how much there is to scroll through.
  ///
  /// The block shrink-wraps. On a window too short to hold it, it scrolls on
  /// its own — deliberately without a thumb, so the sidebar still reads as
  /// having exactly one scrolling region — and never takes more than
  /// [_kPinnedMaxFraction] of the body.
  final List<Widget> pinnedChildren;

  /// The heading of the scrolling [children] (a label with its actions), held
  /// directly above them. Unlike [pinnedChildren] it never scrolls, not even on
  /// a short window, so the list's actions stay reachable however far the list
  /// has been scrolled.
  final Widget? childrenHeader;

  /// Wraps the scrolling list of [children], empty space below the last row
  /// included: the place for a handler that belongs to the whole list area,
  /// such as its context menu. Null leaves the list as it is.
  final Widget Function(BuildContext context, Widget list)? childrenFrame;

  /// Optional content pinned above the scrolling body (e.g. a workspace switch).
  final Widget? header;

  /// Optional content pinned to the bottom (e.g. an account row).
  final Widget? footer;

  /// Vertical space between the [header] and the scrolling body. Defaults to
  /// [AppSpacing.md]; app-shell sidebars with a tall header (e.g. one carrying
  /// a window-chrome strip) tighten it so the first group doesn't drift.
  final double headerGap;

  /// Vertical space between the scrolling body and the [footer]. Defaults to
  /// [AppSpacing.md]; a sidebar whose body scrolls to its own edge (and whose
  /// footer opens with its own divider) sets it to zero, so the scrollbar
  /// thumb runs the full height of the list instead of stopping short of a
  /// band of dead air.
  final double footerGap;

  /// The expanded width. Ignored when [collapsed] (the rail is a fixed 54px).
  final double width;

  /// Whether the sidebar is collapsed to the icon-only rail.
  final bool collapsed;

  /// Navigation depth of the content below the [header]. Deeper pages arrive
  /// from the end edge, shallower ones from the start; shallower pages stay
  /// mounted while a deeper one is shown (see [CcDepthSwitcher]). The caller
  /// swaps [pinnedChildren], [children] and [footer] along with it.
  final int depth;

  /// The surface color. Defaults to the `sidebar` token.
  final Color? background;

  @override
  State<CcSidebar> createState() => _CcSidebarState();
}

class _CcSidebarState extends State<CcSidebar> {
  /// The collapsed flag published to descendants. Trails [CcSidebar.collapsed]
  /// when collapsing (so rows hold their expanded geometry while the width
  /// animates) and matches it immediately when expanding.
  late bool _scopeCollapsed = widget.collapsed;

  /// Published while the width animation is in flight.
  bool _transitioning = false;

  Timer? _settleTimer;

  @override
  void didUpdateWidget(covariant CcSidebar oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.collapsed == widget.collapsed) {
      return;
    }
    _settleTimer?.cancel();
    final duration = CcMotion.resolve(context, CcMotion.slow);
    if (duration == Duration.zero) {
      // Reduced motion: no animation, so nothing to blend — flip immediately.
      setState(() {
        _scopeCollapsed = widget.collapsed;
        _transitioning = false;
      });
      return;
    }
    setState(() {
      // Expanding flips the rows in up front (their icon x matches the rail
      // square's); collapsing keeps the expanded geometry until the rail
      // width arrives.
      if (!widget.collapsed) {
        _scopeCollapsed = false;
      }
      _transitioning = true;
    });
    _settleTimer = Timer(duration, () {
      if (!mounted) {
        return;
      }
      setState(() {
        _scopeCollapsed = widget.collapsed;
        _transitioning = false;
      });
    });
  }

  @override
  void dispose() {
    _settleTimer?.cancel();
    super.dispose();
  }

  Widget _fluidCollection(
    List<Widget> source,
    CcFluidHoverLayoutBuilder layoutBuilder,
  ) {
    return CcFluidHover(
      mouseCursor: SystemMouseCursors.click,
      itemCount: source.length,
      isItemBoundary: (index) => source[index] is! CcFluidHoverTarget,
      isItemDisabled: (index) {
        final child = source[index];
        if (child case final CcFluidHoverTarget target) {
          return !target.fluidHoverEnabled;
        }
        return true;
      },
      itemBuilder: (context, index) {
        final child = source[index];
        if (_scopeCollapsed && child is CcFluidHoverTarget) {
          return Align(
            child: SizedBox(width: kCcSidebarItemExtent, child: child),
          );
        }
        return child;
      },
      layoutBuilder: layoutBuilder,
    );
  }

  Widget _framed(BuildContext context, Widget list) =>
      widget.childrenFrame?.call(context, list) ?? list;

  Widget _fluidList(List<Widget> source, EdgeInsets padding) {
    return _fluidCollection(
      source,
      (context, registered) => ListView.builder(
        padding: padding,
        itemCount: registered.length,
        itemBuilder: (context, index) => registered[index],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final t = context.ds;

    // One traversal group: Tab finishes the sidebar before it moves on to the
    // page beside it, instead of interleaving the two by screen position.
    return CcSidebarScope(
      collapsed: _scopeCollapsed,
      transitioning: _transitioning,
      child: FocusTraversalGroup(
        child: AnimatedContainer(
          duration: CcMotion.resolve(context, CcMotion.slow),
          curve: CcMotion.emphasized,
          width: widget.collapsed ? _kCollapsedWidth : widget.width,
          decoration: BoxDecoration(
            color: widget.background ?? t.sidebar,
            // Trailing hairline against the neighbouring pane (content or a
            // second sidebar). Same token as the top bar's bottom hairline, so
            // the app chrome reads as one grid. Directional: the sidebar docks
            // at the start edge, so the hairline sits at its end in RTL too.
            border: BorderDirectional(end: BorderSide(color: t.borderPrimary)),
          ),
          // Horizontal inset lives on the ListView's own padding (and explicit
          // wrappers around header/footer), NOT on this container: the desktop
          // scrollbar inserted by the scroll behavior draws at the viewport
          // edge, so the viewport must span the full sidebar width for the
          // thumb to sit flush against the container side instead of
          // overlapping the items.
          padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
          child: Builder(
            builder: (context) {
              const contentPadding = EdgeInsets.symmetric(
                horizontal: AppSpacing.sm,
              );
              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  if (widget.header != null) ...[
                    Padding(padding: contentPadding, child: widget.header!),
                    SizedBox(height: widget.headerGap),
                  ],
                  Expanded(
                    child: CcDepthSwitcher(
                      depth: widget.depth,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Expanded(
                            child: LayoutBuilder(
                              builder: (context, constraints) => Column(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  if (widget.pinnedChildren.isNotEmpty)
                                    ConstrainedBox(
                                      constraints: BoxConstraints(
                                        maxHeight:
                                            constraints.maxHeight *
                                            _kPinnedMaxFraction,
                                      ),
                                      child: ScrollConfiguration(
                                        behavior: ScrollConfiguration.of(
                                          context,
                                        ).copyWith(scrollbars: false),
                                        child: SingleChildScrollView(
                                          padding: contentPadding,
                                          child: _fluidCollection(
                                            widget.pinnedChildren,
                                            (context, registered) => Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.stretch,
                                              children: registered,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  if (widget.childrenHeader != null)
                                    Padding(
                                      padding: contentPadding,
                                      child: widget.childrenHeader!,
                                    ),
                                  Expanded(
                                    child: _framed(
                                      context,
                                      _fluidList(
                                        widget.children,
                                        contentPadding,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          if (widget.footer != null) ...[
                            SizedBox(height: widget.footerGap),
                            Padding(
                              padding: contentPadding,
                              child: widget.footer!,
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
