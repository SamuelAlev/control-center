import 'package:cc_domain/features/documents/domain/canvas/canvas_style.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_board.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_chrome.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_option_icons.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_style_subject.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:flutter/widgets.dart';

/// One setting of the style panel: its name, and under it what sets it.
class CanvasStyleSection extends StatelessWidget {
  /// Creates a [CanvasStyleSection].
  const CanvasStyleSection({
    super.key,
    required this.label,
    required this.child,
  });

  /// What the controls set.
  final String label;

  /// The controls.
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      container: true,
      label: label,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: AppSpacing.xs,
        children: [
          ExcludeSemantics(
            child: Text(
              label,
              style: CcTypography.caption.copyWith(
                color: context.ds.textSecondary,
              ),
            ),
          ),
          child,
        ],
      ),
    );
  }
}

/// A row of style options, wrapping when the panel is narrower than it.
class CanvasOptionRow extends StatelessWidget {
  /// Creates a [CanvasOptionRow].
  const CanvasOptionRow({super.key, required this.children});

  /// The options.
  final List<Widget> children;

  @override
  Widget build(BuildContext context) => Wrap(
    spacing: AppSpacing.xs,
    runSpacing: AppSpacing.xs,
    children: children,
  );
}

/// One option whose face is a small drawing of what it sets.
class CanvasPaintedOption extends StatelessWidget {
  /// Creates a [CanvasPaintedOption].
  const CanvasPaintedOption({
    super.key,
    required this.label,
    required this.selected,
    required this.onPressed,
    required this.painter,
  });

  /// The option's accessible name and tooltip.
  final String label;

  /// Whether this is the current value.
  final bool selected;

  /// Picks the option.
  final VoidCallback onPressed;

  /// Builds the drawing, in the ink the option's state calls for.
  final CustomPainter Function(Color color) painter;

  @override
  Widget build(BuildContext context) {
    return CanvasChip(
      label: label,
      selected: selected,
      emphasis: CanvasChipEmphasis.option,
      onPressed: onPressed,
      tooltipPlacement: CcTooltipPlacement.start,
      glyph: (color) =>
          CustomPaint(size: const Size.square(20), painter: painter(color)),
    );
  }
}

/// The line settings of the style panel: width and pattern, and the corners
/// of a box.
class CanvasShapeStyleRows extends StatelessWidget {
  /// Creates a [CanvasShapeStyleRows].
  const CanvasShapeStyleRows({
    super.key,
    required this.board,
    required this.subject,
  });

  /// The board the rows apply changes to.
  final CanvasBoard board;

  /// What is being styled.
  final CanvasStyleSubject subject;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    // Stored width, and the width its icon is drawn at.
    final widths = [
      (1.0, 1.0, l10n.documentCanvasWidthThin),
      (2.0, 2.0, l10n.documentCanvasWidthMedium),
      (4.0, 3.5, l10n.documentCanvasWidthBold),
      (6.0, 5.0, l10n.documentCanvasWidthExtraBold),
    ];
    final patterns = [
      (CanvasStrokeStyle.solid, l10n.documentCanvasSolid),
      (CanvasStrokeStyle.dashed, l10n.documentCanvasStrokeDashed),
      (CanvasStrokeStyle.dotted, l10n.documentCanvasStrokeDotted),
    ];
    final corners = [
      (CanvasCorners.sharp, l10n.documentCanvasSharp),
      (CanvasCorners.round, l10n.documentCanvasRound),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: AppSpacing.md,
      children: [
        CanvasStyleSection(
          label: l10n.documentCanvasStrokeWidth,
          child: CanvasOptionRow(
            children: [
              for (final (width, drawn, label) in widths)
                CanvasPaintedOption(
                  label: label,
                  selected: subject.strokeWidth == width,
                  onPressed: () =>
                      board.applyStyle(CanvasStyleChange(strokeWidth: width)),
                  painter: (color) =>
                      CanvasLineIcon(color: color, width: drawn),
                ),
            ],
          ),
        ),
        CanvasStyleSection(
          label: l10n.documentCanvasStrokeStyle,
          child: CanvasOptionRow(
            children: [
              for (final (pattern, label) in patterns)
                CanvasPaintedOption(
                  label: label,
                  selected: subject.strokeStyle == pattern,
                  onPressed: () =>
                      board.applyStyle(CanvasStyleChange(strokeStyle: pattern)),
                  painter: (color) =>
                      CanvasLineIcon(color: color, pattern: pattern),
                ),
            ],
          ),
        ),
        if (subject.hasCorners)
          CanvasStyleSection(
            label: l10n.documentCanvasEdges,
            child: CanvasOptionRow(
              children: [
                for (final (value, label) in corners)
                  CanvasPaintedOption(
                    label: label,
                    selected: subject.corners == value,
                    onPressed: () =>
                        board.applyStyle(CanvasStyleChange(corners: value)),
                    painter: (color) =>
                        CanvasCornersIcon(color: color, corners: value),
                  ),
              ],
            ),
          ),
      ],
    );
  }
}
