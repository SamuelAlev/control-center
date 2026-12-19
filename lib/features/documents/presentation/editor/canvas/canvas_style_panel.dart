import 'package:cc_domain/features/documents/domain/canvas/canvas_document.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_board.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_board_commands.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_chrome.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_color_row.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_palette.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_style_line_rows.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_style_shape_rows.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_style_subject.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_style_text_rows.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';

/// Whether [board] has something the style panel can style.
bool canvasHasStyleSubject(CanvasBoard board) =>
    board.hasSelection || board.isCreationTool;

/// The canvas style panel: one named section per setting that applies to
/// what is selected (or to the tool about to draw).
///
/// Colour comes first, then how the line is drawn, then text, opacity and
/// the stacking order. Its width is fixed so every row lines up, and it
/// scrolls when a short window cannot hold all the sections.
class CanvasStylePanel extends StatelessWidget {
  /// Creates a [CanvasStylePanel].
  const CanvasStylePanel({super.key, required this.board});

  /// The board whose selection this panel styles.
  final CanvasBoard board;

  /// Width of the panel's content: five 32px options and the gaps between.
  static const double contentWidth = 5 * 32 + 4 * AppSpacing.xs;

  @override
  Widget build(BuildContext context) {
    final subject = CanvasStyleSubject.of(board);
    if (subject == null) {
      return const SizedBox.shrink();
    }
    final l10n = AppLocalizations.of(context);
    final t = context.ds;
    final typing = board.editing != null;
    final ends = NumberFormat.decimalPattern(
      Localizations.localeOf(context).toLanguageTag(),
    );
    final caption = CcFonts.numeric(
      textStyle: CcTypography.caption.copyWith(color: t.textTertiary),
    );

    final sections = <Widget>[
      if (!subject.fillOnly)
        CanvasStyleSection(
          label: l10n.documentCanvasStrokeColor,
          child: CanvasColorRow(
            board: board,
            label: l10n.documentCanvasStrokeColor,
            selected: subject.color,
            known: subject.colorKnown,
            quickPicks: canvasStrokeQuickPicks,
            presets: true,
            onSelect: (color) => board.applyStyle(
              color == null
                  ? const CanvasStyleChange(clearColor: true)
                  : CanvasStyleChange(color: color),
            ),
          ),
        ),
      if (subject.hasFill && !typing)
        CanvasStyleSection(
          label: l10n.documentCanvasBackgroundColor,
          child: CanvasColorRow(
            board: board,
            label: l10n.documentCanvasBackgroundColor,
            selected: subject.background,
            known: subject.backgroundKnown,
            quickPicks: canvasBackgroundQuickPicks,
            onSelect: (color) => board.applyStyle(
              color == null
                  ? const CanvasStyleChange(clearBackground: true)
                  : CanvasStyleChange(background: color),
            ),
          ),
        ),
      if (subject.hasStrokes && !typing)
        CanvasShapeStyleRows(board: board, subject: subject),
      if (subject.hasEdges && !typing)
        CanvasEdgeStyleRows(board: board, subject: subject),
      if (subject.hasText) CanvasTextStyleRows(board: board, subject: subject),
      if (!subject.fillOnly)
        CanvasStyleSection(
          label: l10n.documentCanvasOpacity,
          child: Column(
            children: [
              // Mid-typing the slider may not take focus: the board keeps text
              // the moment its field loses it.
              ExcludeFocus(
                excluding: typing,
                child: CcSlider(
                  value: subject.opacity ?? 1,
                  divisions: 20,
                  showSteps: false,
                  showValue: false,
                  semanticLabel: l10n.documentCanvasOpacity,
                  onChanged: (v) =>
                      board.applyStyle(CanvasStyleChange(opacity: v)),
                ),
              ),
              ExcludeSemantics(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(ends.format(0), style: caption),
                    Text(ends.format(100), style: caption),
                  ],
                ),
              ),
            ],
          ),
        ),
      if (subject.hasNodes && !typing)
        CanvasStyleSection(
          label: l10n.documentCanvasOrder,
          child: CanvasOptionRow(
            children: [
              for (final (label, icon, order) in [
                (
                  l10n.documentCanvasSendToBack,
                  AppIcons.arrowLineDown,
                  CanvasReorder.toBack,
                ),
                (
                  l10n.documentCanvasSendBackward,
                  AppIcons.arrowDown,
                  CanvasReorder.backward,
                ),
                (
                  l10n.documentCanvasBringForward,
                  AppIcons.arrowUp,
                  CanvasReorder.forward,
                ),
                (
                  l10n.documentCanvasBringToFront,
                  AppIcons.arrowLineUp,
                  CanvasReorder.toFront,
                ),
              ])
                CanvasChip(
                  label: label,
                  icon: icon,
                  emphasis: CanvasChipEmphasis.option,
                  tooltipPlacement: CcTooltipPlacement.start,
                  onPressed: () => board.reorder(order),
                ),
            ],
          ),
        ),
    ];

    return CanvasChromeSurface(
      padding: EdgeInsets.zero,
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: SizedBox(
          width: contentWidth,
          // A locked element shows its style and takes no changes.
          child: IgnorePointer(
            ignoring: subject.locked,
            child: Opacity(
              opacity: subject.locked ? 0.4 : 1,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: AppSpacing.md,
                children: sections,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
