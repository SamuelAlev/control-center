import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_board.dart';
import 'package:flutter/widgets.dart';

/// Edge length of a canvas control: 32px with a pointer, 44px for touch.
double canvasControlSize({required bool compact}) => compact ? 44 : 32;

/// The square, hairline-bordered surface every piece of canvas chrome sits
/// on. Chrome floats over the board, so it lifts with the soft shadow rather
/// than the dialog float.
class CanvasChromeSurface extends StatelessWidget {
  /// Creates a [CanvasChromeSurface].
  const CanvasChromeSurface({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(AppSpacing.xs),
    this.recessed = false,
  });

  /// The controls on the surface.
  final Widget child;

  /// Inset between the border and [child].
  final EdgeInsetsGeometry padding;

  /// A secondary strip: warm-neutral fill and no shadow, so it reads as
  /// attached to the surface beside it.
  final bool recessed;

  @override
  Widget build(BuildContext context) {
    final t = context.ds;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: recessed ? t.surface : t.panel,
        border: Border.all(color: t.borderSecondary),
        boxShadow: recessed ? null : CcElevation.raised,
      ),
      child: Padding(
        padding: padding,
        child: DefaultTextStyle(
          style: CcFonts.ui(
            family: context.ccTheme?.fontFamily,
            textStyle: CcTypography.bodySm.copyWith(
              color: t.textPrimary,
              decoration: TextDecoration.none,
            ),
          ),
          child: child,
        ),
      ),
    );
  }
}

/// How a selected [CanvasChip] is filled.
enum CanvasChipEmphasis {
  /// Ink fill: the one active tool.
  solid,

  /// Neutral wash: a chosen toggle in a bar.
  wash,

  /// One option in a labelled row of the style panel: it rests on a wash,
  /// so the row reads as a set, and takes the accent tint when chosen.
  option,
}

/// A square icon control on canvas chrome: a tool, an action or one option
/// in a row of style options.
class CanvasChip extends StatelessWidget {
  /// Creates a [CanvasChip]. Give it an [icon] or a [glyph].
  const CanvasChip({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.glyph,
    this.selected,
    this.emphasis = CanvasChipEmphasis.wash,
    this.shortcut,
    this.size = 32,
    this.tooltipPlacement = CcTooltipPlacement.bottom,
  }) : assert(icon != null || glyph != null, 'CanvasChip needs a visual');

  /// The control's name: its tooltip and accessible name.
  final String label;

  /// Runs the control. Null disables it.
  final VoidCallback? onPressed;

  /// Icon-font glyph.
  final IconData? icon;

  /// A drawn visual, painted in the colour the chip's state calls for.
  final Widget Function(Color color)? glyph;

  /// Whether this option is the chosen one. Null for a plain action.
  final bool? selected;

  /// Fill used when [selected].
  final CanvasChipEmphasis emphasis;

  /// Keyboard shortcut shown beside the name in the tooltip.
  final String? shortcut;

  /// Edge length.
  final double size;

  /// Side of the chip the tooltip opens on.
  final CcTooltipPlacement tooltipPlacement;

  @override
  Widget build(BuildContext context) {
    final t = context.ds;
    final primary = CcButtonTokens.primary(t);
    final isSelected = selected ?? false;
    final solid = isSelected && emphasis == CanvasChipEmphasis.solid;
    final shortcut = this.shortcut;
    return CcTooltip(
      message: shortcut == null ? label : '$label · $shortcut',
      placement: tooltipPlacement,
      child: CcTappable(
        onPressed: onPressed,
        semanticLabel: label,
        semanticSelected: selected,
        focusRingColor: solid ? primary.fg : t.focusRing,
        builder: (context, states) {
          final disabled = states.contains(WidgetState.disabled);
          final hovered = states.contains(WidgetState.hovered);
          final pressed = states.contains(WidgetState.pressed);
          final option = emphasis == CanvasChipEmphasis.option;
          final Color fill;
          if (solid) {
            fill = primary.bg;
          } else if (option) {
            fill = isSelected
                ? t.accentSoft
                : pressed || hovered
                ? t.hoverStrong
                : t.hover;
          } else if (pressed || isSelected) {
            fill = t.hoverStrong;
          } else if (hovered) {
            fill = t.hover;
          } else {
            fill = t.hover.withValues(alpha: 0);
          }
          final color = disabled
              ? t.textDisabled
              : solid
              ? primary.fg
              : option && isSelected
              ? t.accentText
              : option || isSelected || hovered || pressed
              ? t.textPrimary
              : t.textSecondary;
          return AnimatedContainer(
            // The solid fill is opaque and the washes are near-clear white,
            // so a tween between them passes through a pale half-opaque
            // grey. A new key swaps the solid fill in and out without one.
            key: ValueKey(solid),
            duration: CcMotion.reduced(context)
                ? CcMotion.instant
                : CcMotion.fast,
            width: size,
            height: size,
            alignment: Alignment.center,
            color: fill,
            child: glyph?.call(color) ?? Icon(icon, size: 18, color: color),
          );
        },
      ),
    );
  }
}

/// A short vertical hairline between groups of controls in a bar.
class CanvasBarDivider extends StatelessWidget {
  /// Creates a [CanvasBarDivider].
  const CanvasBarDivider({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xs),
      child: SizedBox(
        width: 1,
        height: 20,
        child: ColoredBox(color: context.ds.borderSecondary),
      ),
    );
  }
}

/// Keeps the board's keyboard where it was while a popover of the chrome is
/// open, and gives it back when the popover closes.
///
/// A popover takes the focus. Text being typed on the board would take that
/// as "done typing", so the board is told to hold on; when the popover
/// closes, the text field (or the board itself) has the keyboard again.
class CanvasOverlayFocus {
  /// Creates the focus keeper for a popover over [canvas].
  CanvasOverlayFocus(this.canvas) {
    // Registered before the popover adds its own listener, so the hold is in
    // place before focus moves.
    overlay.addListener(_onChanged);
  }

  /// The board.
  final CanvasBoard canvas;

  /// The popover's controller.
  final CcOverlayController overlay = CcOverlayController();

  bool _open = false;
  bool _wasTyping = false;

  void _onChanged() {
    if (overlay.isOpen == _open) {
      return;
    }
    _open = overlay.isOpen;
    if (_open) {
      _wasTyping = canvas.editing != null;
      if (_wasTyping) {
        canvas.holdTextCommit = true;
      }
    } else if (_wasTyping && canvas.editing != null) {
      canvas
        ..textFocusNode.requestFocus()
        ..holdTextCommit = false;
    } else {
      canvas
        ..holdTextCommit = false
        ..keyboardFocusNode.requestFocus();
    }
  }

  /// Releases the popover's controller.
  void dispose() {
    overlay
      ..removeListener(_onChanged)
      ..dispose();
  }
}
