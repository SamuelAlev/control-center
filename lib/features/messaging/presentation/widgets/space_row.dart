import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/messaging/presentation/widgets/space_row_adornments.dart';
import 'package:control_center/features/messaging/presentation/widgets/space_row_layout.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:flutter/widgets.dart';

export 'package:control_center/features/messaging/presentation/widgets/space_row_adornments.dart'
    show AttentionDot;
export 'package:control_center/features/messaging/presentation/widgets/space_row_layout.dart'
    show
        kConversationLabelFontSize,
        kConversationRowExtent,
        kSpaceRowSignalSize,
        kSpaceSidebarCardInset,
        kSpaceSidebarPad,
        kSpaceSidebarMarkSlot,
        kSpaceSidebarMarkGap;

/// A space navigation row with [CcSidebarItem]'s selection fill, hover wash
/// and padding. It can't be a [CcSidebarItem] because that widget's icon-only
/// API hosts no [leading] widget. Implements [CcFluidHoverTarget] so a
/// [CcSidebarGroup] of space rows shares the travelling hover wash.
class SpaceRow extends StatefulWidget implements CcFluidHoverTarget {
  /// Creates a [SpaceRow].
  const SpaceRow({
    super.key,
    this.leading,
    this.signal,
    required this.label,
    this.labelScrambling = false,
    required this.selected,
    this.markSlot = kSpaceSidebarMarkSlot,
    this.markGap = kSpaceSidebarMarkGap,
    this.labelFontSize = 14,
    this.extent = kCcSidebarItemExtent,
    this.onPress,
    this.muted = false,
    this.quietSelection = false,
    this.indent = 0,
    this.cardInset = EdgeInsets.zero,
    this.subtitle,
    this.trailingLabel,
    this.count,
    this.menuItems,
    this.menuSemanticLabel,
    this.menuRevealed = false,
    this.hoverCard,
  });

  /// An icon column before the title (the tray's link rows). Null leaves
  /// no column, so the title starts at the row's inset.
  final Widget? leading;

  /// The running spinner or attention dot in front of a space's or
  /// conversation's title. Null shows nothing and leaves the title in place.
  final Widget? signal;

  /// The space display name.
  final String label;

  /// Whether [label] is still being worked out (a conversation title a model
  /// is generating): its letters churn until this clears.
  final bool labelScrambling;

  /// Whether this is the route's selected space.
  final bool selected;

  /// Width of the [leading] column.
  final double markSlot;

  /// Space between the leading column and the title.
  final double markGap;

  /// Primary-line size.
  final double labelFontSize;

  /// Single-line row height.
  final double extent;

  /// Whether this is a muted agent-DM row.
  final bool muted;

  /// Selected, but the parent paints the surface, so this row stays unfilled.
  final bool quietSelection;

  /// Extra start inset, so a nested row's mark lines up with a parent title.
  final double indent;

  /// Vertical air painted by this row's own fill. The sidebar card's inset
  /// lives here so a press recolors that air together with the title, instead
  /// of leaving a band of the panel color above and below.
  final EdgeInsets cardInset;

  /// Second line under [label], in the caption style: a space's pull
  /// requests in the sidebar.
  final Widget? subtitle;

  /// Short trailing caption, such as a relative time on an activity row.
  final String? trailingLabel;

  /// Optional conversation count chip. Null hides it.
  final int? count;

  /// Hover-revealed overflow actions. Null hides the trigger.
  final List<CcMenuItem>? menuItems;

  /// Accessible name for [menuItems]' icon-only trigger.
  final String? menuSemanticLabel;

  /// Tap handler. Null when a parent surface owns the press, so this row
  /// paints content only and does not take its own hover, focus or cursor.
  final VoidCallback? onPress;

  /// Shows the overflow trigger even when this row is not itself hovered.
  /// The enclosing card sets this while the pointer is on the card.
  final bool menuRevealed;

  /// The row's hover card (see [SpaceRowLayout.hoverCard]).
  final Widget? hoverCard;

  @override
  bool get fluidHoverEnabled => true;

  @override
  State<SpaceRow> createState() => _SpaceRowState();
}

class _SpaceRowState extends State<SpaceRow> {
  bool _contextMenuOpen = false;

  bool get _filled => widget.selected && !widget.quietSelection;

  bool _overflowRevealed(Set<WidgetState> states) {
    if (states.contains(WidgetState.hovered)) {
      return true;
    }
    return states.contains(WidgetState.focused) &&
        FocusModality.instance.isKeyboard;
  }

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
    return t.hover.withValues(alpha: 0);
  }

  void _openContextMenu(BuildContext context, Offset position) {
    final items = widget.menuItems;
    if (items == null || items.isEmpty) {
      return;
    }
    setState(() => _contextMenuOpen = true);
    showCcMenuAt(
      context: context,
      position: position,
      items: items,
      onDismissed: () {
        if (mounted) {
          setState(() => _contextMenuOpen = false);
        }
      },
    );
  }

  /// What [SpaceRow.signal] says, carried by the row's own node: the spinner
  /// and dot are hidden from semantics where they are painted (SpaceRowLabel),
  /// so the spinner's generic "loading" and live region never reach the row.
  String? _signalValue(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return switch (widget.signal) {
      CcSpinner() || SpaceLeadingIcon(running: true) => l10n.agentResponding,
      AttentionDot() || SpaceLeadingIcon() => l10n.inboxNeedsYourAttention,
      _ => null,
    };
  }

  @override
  Widget build(BuildContext context) {
    final t = context.designSystem ?? DesignSystemTokens.light();
    final fg = _filled
        ? t.accentOn
        : (widget.muted ? t.textTertiary : t.textSecondary);
    // At 0.72 the caption fell to 3.9:1 on the brand fill.
    final caption = _filled
        ? t.accentOn.withValues(alpha: 0.9)
        : t.textTertiary;
    final transitioning = CcSidebarScope.transitioningOf(context) ?? false;
    final hasMenu =
        widget.menuItems != null &&
        widget.menuItems!.isNotEmpty &&
        widget.menuSemanticLabel != null &&
        !transitioning;

    Widget painted(Set<WidgetState> states) {
      final hoverColor = _contextMenuOpen && !_filled
          ? t.hover
          : (widget.onPress == null
                ? t.hover.withValues(alpha: 0)
                : _hoverFill(
                    t,
                    states,
                    fluidActive:
                        CcFluidHover.controlsTappable(context) &&
                        CcFluidHover.isItemActive(context),
                  ));
      return TweenAnimationBuilder<Color?>(
        // Selecting snaps with the fill (see [SpaceRowLayout]); the row being
        // left fades back over CcMotion.fast.
        duration: _filled ? Duration.zero : CcMotion.fast,
        curve: CcMotion.standard,
        tween: ColorTween(end: fg),
        builder: (context, animatedFg, _) {
          return SpaceRowLayout(
            tokens: t,
            leading: widget.leading,
            signal: widget.signal,
            label: widget.label,
            labelScrambling: widget.labelScrambling,
            contentColor: animatedFg ?? fg,
            caption: caption,
            filled: _filled,
            indent: widget.indent,
            cardInset: widget.cardInset,
            transitioning: transitioning,
            titleNamesRow: widget.onPress != null,
            hasMenu: hasMenu,
            showMenu:
                hasMenu && (widget.menuRevealed || _overflowRevealed(states)),
            markSlot: widget.markSlot,
            markGap: widget.markGap,
            labelFontSize: widget.labelFontSize,
            extent: widget.extent,
            hoverColor: hoverColor,
            subtitle: widget.subtitle,
            trailingLabel: widget.trailingLabel,
            count: widget.count,
            menuItems: widget.menuItems,
            menuSemanticLabel: widget.menuSemanticLabel,
            hoverCard: widget.hoverCard,
          );
        },
      );
    }

    final signalValue = _signalValue(context);
    final press = widget.onPress;
    final Widget row;
    if (press == null) {
      // The surface that owns the press takes the label; the signal's state
      // merges up into it the same way.
      row = signalValue == null
          ? painted(const {})
          : Semantics(value: signalValue, child: painted(const {}));
    } else {
      row = CcTappable(
        onPressed: press,
        borderRadius: AppRadii.brSm,
        semanticLabel: widget.label,
        semanticValue: signalValue,
        semanticSelected: widget.selected ? true : null,
        focusRingColor: _filled ? t.accentOn : null,
        builder: (context, states) => painted(states),
      );
    }
    if (!hasMenu) {
      return row;
    }
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      excludeFromSemantics: true,
      onSecondaryTapDown: (details) =>
          _openContextMenu(context, details.globalPosition),
      child: row,
    );
  }
}

/// Signal for a conversation row: a spinner while an agent is working, the
/// attention dot when it has unseen messages or a question waiting on the
/// user, and null (nothing) otherwise.
Widget? conversationActivityMark({
  required bool running,
  required bool attention,
}) {
  if (running) {
    return const CcSpinner(size: kSpaceRowSignalSize, strokeWidth: 1.5);
  }
  if (attention) {
    return const AttentionDot(selected: false);
  }
  return null;
}
