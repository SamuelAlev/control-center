import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/pr_review/presentation/widgets/hover_focus_reveal.dart';
import 'package:control_center/shared/widgets/collapsible_sidebar_section.dart';
import 'package:flutter/widgets.dart';

/// Shared geometry of the PR rail tree, so group rows, child rows and the
/// connector agree on where the trunk runs and where each line's centre sits.
// ignore: avoid_classes_with_only_static_members
abstract final class PrRailTree {
  /// Height of one tree line. A group row is exactly this tall; a child row's
  /// first line sits in a band of this height, so the elbow meets its centre.
  static const double lineHeight = 28;

  /// Space under a rail section's body, before the next section's header.
  /// Tree rows subtract their own 4px inset from it.
  static const double sectionGap = CollapsibleSidebarSection.sectionGap;

  /// Inline padding inside every row, inside the hover wash.
  static const double rowPadding = 4;

  /// Width of the group row's leading slot (the status circle).
  static const double leadingExtent = 16;

  /// Gap between the leading slot and the label.
  static const double leadingGap = 8;

  /// Width of the connector gutter before each child row. Puts a child's
  /// content start on the group label's start edge.
  static const double gutter = rowPadding + leadingExtent / 2 + 12;

  /// Inline-start offset of the trunk, under the centre of the group's leading
  /// slot.
  static const double trunkOffset = rowPadding + leadingExtent / 2;

  /// Corner radius of the elbow into a child line.
  static const double elbowRadius = 6;

  /// Corner of the row hover wash. Square, per DESIGN.md: controls and rows
  /// carry zero radius.
  static const BorderRadius washRadius = AppRadii.brSm;

  /// The connector stroke: border tokens all but vanish on the dark panel, so
  /// the guide uses a softened foreground (as the team member branch does).
  static Color connectorColor(DesignSystemTokens t) =>
      t.fgDisabled.withValues(alpha: 0.7);
}

/// A tree group in the PR rail: a group row ([leading] status circle, [label],
/// optional [trailing]) followed by its [children], each hung off the group by
/// a connector. Earlier children get a continuing trunk with an elbow, the last
/// child a rounded elbow that ends the trunk.
///
/// Children should be [PrRailTreeRow]s (or anything whose first line sits in a
/// [PrRailTree.lineHeight] band) so the elbow lands on the line's centre.
class PrRailTreeGroup extends StatelessWidget {
  /// Creates a [PrRailTreeGroup].
  const PrRailTreeGroup({
    super.key,
    required this.leading,
    required this.label,
    this.trailing,
    this.children = const [],
    this.onPressed,
    this.tooltip,
    this.semanticLabel,
    this.action,
  });

  /// The group's status glyph, centred in a [PrRailTree.leadingExtent] slot.
  final Widget leading;

  /// The group's name. Plain [Text] picks up the caption style.
  final Widget label;

  /// Optional content at the row's end (a count, an action).
  final Widget? trailing;

  /// The group's child rows.
  final List<Widget> children;

  /// Makes the group row pressable (with a hover wash) when non-null.
  final VoidCallback? onPressed;

  /// Tooltip over the group row (e.g. the rolled-up status in words).
  final String? tooltip;

  /// Accessible label for the pressable group row, replacing what its content
  /// would read out (wrap [label] in [ExcludeSemantics] when setting it).
  final String? semanticLabel;

  /// An always-visible action at the row's end, laid out BESIDE the pressable
  /// row rather than inside it, so it is its own button with its own tooltip
  /// instead of a button nested in the row's.
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    final t = context.designSystem ?? DesignSystemTokens.light();
    Widget content(bool active) => Container(
      height: PrRailTree.lineHeight,
      padding: const EdgeInsetsDirectional.symmetric(
        horizontal: PrRailTree.rowPadding,
      ),
      decoration: BoxDecoration(
        color: active ? t.hover : const Color(0x00000000),
        borderRadius: PrRailTree.washRadius,
      ),
      child: Row(
        children: [
          SizedBox(
            width: PrRailTree.leadingExtent,
            child: Center(child: leading),
          ),
          const SizedBox(width: PrRailTree.leadingGap),
          Expanded(
            child: DefaultTextStyle.merge(
              style: CcTypography.caption.copyWith(color: t.textSecondary),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              child: label,
            ),
          ),
          // Flexible: in a rail too narrow for the label and the trailing
          // content, the trailing content gives way instead of overflowing.
          if (trailing != null) ...[
            const SizedBox(width: 8),
            Flexible(child: trailing!),
          ],
        ],
      ),
    );

    Widget row = onPressed == null
        ? content(false)
        : CcTappable(
            onPressed: onPressed,
            semanticLabel: semanticLabel,
            borderRadius: PrRailTree.washRadius,
            builder: (_, states) => content(
              states.contains(WidgetState.hovered) ||
                  states.contains(WidgetState.pressed),
            ),
          );
    if (tooltip != null) {
      row = CcTooltip(message: tooltip, child: row);
    }
    if (action != null) {
      row = Row(
        children: [
          Expanded(child: row),
          const SizedBox(width: 4),
          action!,
        ],
      );
    }
    if (children.isEmpty) {
      return row;
    }
    final color = PrRailTree.connectorColor(t);
    final direction = Directionality.of(context);
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        CustomPaint(
          painter: _StubPainter(color: color, textDirection: direction),
          child: row,
        ),
        for (var i = 0; i < children.length; i++)
          CustomPaint(
            painter: _ElbowPainter(
              color: color,
              isLast: i == children.length - 1,
              textDirection: direction,
            ),
            child: Padding(
              padding: const EdgeInsetsDirectional.only(
                start: PrRailTree.gutter,
              ),
              child: children[i],
            ),
          ),
      ],
    );
  }
}

/// A child row of a [PrRailTreeGroup]: [child] content with a hover wash, an
/// optional always-visible [accessory], and a trailing slot where [action]
/// (revealed on hover or keyboard focus) replaces the resting [trailing].
///
/// [action] stays mounted, focusable and in the semantics tree while hidden,
/// so Tab reaches it and reveals it.
class PrRailTreeRow extends StatelessWidget {
  /// Creates a [PrRailTreeRow].
  const PrRailTreeRow({
    super.key,
    required this.child,
    this.accessory,
    this.trailing,
    this.action,
    this.below,
    this.onPressed,
    this.semanticLabel,
  });

  /// The row's main content (avatar and name), laid out in the first line's
  /// [PrRailTree.lineHeight] band.
  final Widget child;

  /// Always-visible content before the trailing slot (a quick action, a count).
  final Widget? accessory;

  /// Resting trailing content (a status glyph). Hidden while [action] shows.
  final Widget? trailing;

  /// Hover- or focus-revealed trailing action(s).
  final Widget? action;

  /// Content under the first line, inside the wash (a sub-line, sub-rows).
  final Widget? below;

  /// Makes [child] pressable when non-null.
  final VoidCallback? onPressed;

  /// Accessible label for the pressable [child].
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final t = context.designSystem ?? DesignSystemTokens.light();
    return HoverFocusReveal(
      builder: (context, revealed) {
        Widget main = child;
        if (onPressed != null) {
          main = CcTappable(
            onPressed: onPressed,
            semanticLabel: semanticLabel,
            borderRadius: PrRailTree.washRadius,
            builder: (_, _) => child,
          );
        }
        final slot = _TrailingSlot(
          revealed: revealed,
          trailing: trailing,
          action: action,
        );
        return Container(
          constraints: const BoxConstraints(minHeight: PrRailTree.lineHeight),
          padding: const EdgeInsetsDirectional.symmetric(
            horizontal: PrRailTree.rowPadding,
          ),
          decoration: BoxDecoration(
            color: revealed ? t.hover : const Color(0x00000000),
            borderRadius: PrRailTree.washRadius,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(
                height: PrRailTree.lineHeight,
                child: Row(
                  children: [
                    Expanded(child: main),
                    if (accessory != null) ...[
                      const SizedBox(width: 6),
                      accessory!,
                    ],
                    if (trailing != null || action != null) ...[
                      const SizedBox(width: 4),
                      slot,
                    ],
                  ],
                ),
              ),
              ?below,
            ],
          ),
        );
      },
    );
  }
}

class _TrailingSlot extends StatelessWidget {
  const _TrailingSlot({
    required this.revealed,
    required this.trailing,
    required this.action,
  });

  final bool revealed;
  final Widget? trailing;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    if (action == null) {
      return trailing!;
    }
    if (trailing == null) {
      return HoverFocusReveal.fade(revealed: revealed, child: action!);
    }
    return Stack(
      alignment: AlignmentDirectional.centerEnd,
      children: [
        HoverFocusReveal.fade(revealed: !revealed, child: trailing!),
        HoverFocusReveal.fade(revealed: revealed, child: action!),
      ],
    );
  }
}

/// The trunk's start under the group's status circle: a short stub from just
/// below the circle to the bottom of the group row.
class _StubPainter extends CustomPainter {
  const _StubPainter({required this.color, required this.textDirection});

  final Color color;
  final TextDirection textDirection;

  @override
  void paint(Canvas canvas, Size size) {
    // Physical painter coordinates: the trunk sits on the inline-start side,
    // so its x is mirrored by hand under RTL.
    const fromStart = PrRailTree.trunkOffset + 0.5;
    final x = textDirection == TextDirection.rtl
        ? size.width - fromStart
        : fromStart;
    final top = size.height / 2 + PrRailTree.leadingExtent / 2 + 2;
    if (top >= size.height) {
      return;
    }
    canvas.drawLine(
      Offset(x, top),
      Offset(x, size.height),
      Paint()
        ..color = color
        ..strokeWidth = 1,
    );
  }

  @override
  bool shouldRepaint(_StubPainter old) =>
      color != old.color || textDirection != old.textDirection;
}

/// One child's connector in the gutter: the trunk from above, a rounded elbow
/// into the child's first line, and (unless [isLast]) the trunk carrying on.
class _ElbowPainter extends CustomPainter {
  const _ElbowPainter({
    required this.color,
    required this.isLast,
    required this.textDirection,
  });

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
    // Physical painter coordinates, mirrored by hand under RTL.
    double x(double fromStart) => rtl ? size.width - fromStart : fromStart;
    const trunk = PrRailTree.trunkOffset + 0.5;
    const r = PrRailTree.elbowRadius;
    const midY = PrRailTree.lineHeight / 2;
    final path = Path()
      ..moveTo(x(trunk), 0)
      ..lineTo(x(trunk), midY - r)
      ..quadraticBezierTo(x(trunk), midY, x(trunk + r), midY)
      ..lineTo(x(PrRailTree.gutter), midY);
    if (!isLast) {
      path
        ..moveTo(x(trunk), midY - r)
        ..lineTo(x(trunk), size.height);
    }
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(_ElbowPainter old) =>
      color != old.color ||
      isLast != old.isLast ||
      textDirection != old.textDirection;
}
