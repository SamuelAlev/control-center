import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_chrome.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:flutter/widgets.dart' hide Element;
import 'package:markdraw/markdraw.dart' hide TextAlign;

/// A named row of style options. The name is spoken, not drawn: the options
/// draw what they do.
class CanvasOptionRow extends StatelessWidget {
  /// Creates a [CanvasOptionRow].
  const CanvasOptionRow({
    super.key,
    required this.label,
    required this.children,
  });

  /// The property the row sets.
  final String label;

  /// The options.
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      container: true,
      label: label,
      child: Wrap(
        spacing: AppSpacing.xxs,
        runSpacing: AppSpacing.xxs,
        children: children,
      ),
    );
  }
}

/// One drawn option in a [CanvasOptionRow].
class CanvasPaintedOption extends StatelessWidget {
  /// Creates a [CanvasPaintedOption].
  const CanvasPaintedOption({
    super.key,
    required this.label,
    required this.selected,
    required this.onPressed,
    required this.painter,
  });

  /// The option's name.
  final String label;

  /// Whether it is the current value.
  final bool selected;

  /// Applies the option.
  final VoidCallback onPressed;

  /// Draws the option in the given colour.
  final CustomPainter Function(Color color) painter;

  @override
  Widget build(BuildContext context) {
    return CanvasChip(
      label: label,
      selected: selected,
      onPressed: onPressed,
      tooltipPlacement: CcTooltipPlacement.start,
      glyph: (color) =>
          CustomPaint(size: const Size.square(20), painter: painter(color)),
    );
  }
}

/// Fill, stroke width, stroke style, sloppiness and corner rows.
class CanvasShapeStyleRows extends StatelessWidget {
  /// Creates the rows for [style].
  const CanvasShapeStyleRows({
    super.key,
    required this.controller,
    required this.style,
  });

  /// The board's controller.
  final MarkdrawController controller;

  /// The style of the selection, or of the tool about to draw.
  final ElementStyle style;

  void _apply(ElementStyle change) => controller.applyStyleChange(change);

  void _round() {
    final selected = controller.selectedElements;
    if (selected.isEmpty) {
      _apply(
        const ElementStyle(
          roundness: Roundness.adaptive(value: 0),
          hasRoundness: true,
        ),
      );
      return;
    }
    controller
      ..pushHistory()
      ..applyResult(
        CompoundResult([
          for (final e in selected)
            UpdateElementResult(
              e.copyWith(
                roundness: e is DiamondElement || e is LineElement
                    ? const Roundness.proportional(value: 0)
                    : const Roundness.adaptive(value: 0),
              ),
            ),
        ]),
      );
  }

  void _breakPolygon() {
    final selected = controller.selectedElements;
    if (selected.isEmpty) {
      return;
    }
    controller
      ..pushHistory()
      ..applyResult(
        PropertyPanelState.applyStyle(
          selected,
          const ElementStyle(canBreakPolygon: true),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    const fills = ['solid', 'hachure', 'cross-hatch', 'zigzag'];
    final fillLabels = [
      l10n.documentCanvasSolid,
      l10n.documentCanvasFillHachure,
      l10n.documentCanvasFillCrossHatch,
      l10n.documentCanvasFillZigzag,
    ];
    // Stored width, and the width its icon is drawn at.
    const widths = [(1.0, 1.0), (2.0, 2.0), (4.0, 3.5), (6.0, 5.0)];
    final widthLabels = [
      l10n.documentCanvasWidthThin,
      l10n.documentCanvasWidthMedium,
      l10n.documentCanvasWidthBold,
      l10n.documentCanvasWidthExtraBold,
    ];
    const strokes = ['solid', 'dashed', 'dotted'];
    final strokeLabels = [
      l10n.documentCanvasSolid,
      l10n.documentCanvasStrokeDashed,
      l10n.documentCanvasStrokeDotted,
    ];
    const roughness = [0.0, 1.0, 3.0];
    final roughnessLabels = [
      l10n.documentCanvasSloppinessArchitect,
      l10n.documentCanvasSloppinessArtist,
      l10n.documentCanvasSloppinessCartoonist,
    ];
    final round = style.roundness != null;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: AppSpacing.xs,
      children: [
        CanvasOptionRow(
          label: l10n.documentCanvasFill,
          children: [
            for (final (i, fill) in FillStyle.values.indexed)
              CanvasPaintedOption(
                label: fillLabels[i],
                selected: style.fillStyle == fill,
                onPressed: () => _apply(ElementStyle(fillStyle: fill)),
                painter: (color) => FillStyleIcon(fills[i], color: color),
              ),
          ],
        ),
        CanvasOptionRow(
          label: l10n.documentCanvasStrokeWidth,
          children: [
            for (final (i, (width, drawn)) in widths.indexed)
              CanvasPaintedOption(
                label: widthLabels[i],
                selected: style.strokeWidth == width,
                onPressed: () => _apply(ElementStyle(strokeWidth: width)),
                painter: (color) => StrokeWidthIcon(drawn, color: color),
              ),
          ],
        ),
        CanvasOptionRow(
          label: l10n.documentCanvasStrokeStyle,
          children: [
            for (final (i, stroke) in StrokeStyle.values.indexed)
              CanvasPaintedOption(
                label: strokeLabels[i],
                selected: style.strokeStyle == stroke,
                onPressed: () => _apply(ElementStyle(strokeStyle: stroke)),
                painter: (color) => StrokeStyleIcon(strokes[i], color: color),
              ),
          ],
        ),
        CanvasOptionRow(
          label: l10n.documentCanvasSloppiness,
          children: [
            for (final (i, value) in roughness.indexed)
              CanvasPaintedOption(
                label: roughnessLabels[i],
                selected: style.roughness == value,
                onPressed: () => _apply(ElementStyle(roughness: value)),
                painter: (color) => RoughnessIcon(value, color: color),
              ),
          ],
        ),
        if (style.hasRoundness || style.canBreakPolygon)
          CanvasOptionRow(
            label: l10n.documentCanvasEdges,
            children: [
              if (style.hasRoundness) ...[
                CanvasPaintedOption(
                  label: l10n.documentCanvasSharp,
                  selected: !round,
                  onPressed: () =>
                      _apply(const ElementStyle(hasRoundness: true)),
                  painter: (color) => RoundnessIcon(false, color: color),
                ),
                CanvasPaintedOption(
                  label: l10n.documentCanvasRound,
                  selected: round,
                  onPressed: _round,
                  painter: (color) => RoundnessIcon(true, color: color),
                ),
              ],
              if (style.canBreakPolygon)
                CanvasChip(
                  label: l10n.documentCanvasBreakPolygon,
                  icon: AppIcons.polygon,
                  tooltipPlacement: CcTooltipPlacement.start,
                  onPressed: _breakPolygon,
                ),
            ],
          ),
      ],
    );
  }
}
