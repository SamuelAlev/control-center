import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_chrome.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_color_row.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_style_line_rows.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_style_shape_rows.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_style_text_rows.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:flutter/widgets.dart' hide Element, TextAlign;
import 'package:markdraw/markdraw.dart';

/// What the style panel edits right now.
class _StyleSubject {
  const _StyleSubject({
    required this.style,
    required this.locked,
    required this.fullText,
    required this.textOnly,
  });

  final ElementStyle style;
  final bool locked;

  /// Font and alignment apply, not only size.
  final bool fullText;

  /// Nothing but text: no fill or stroke shape to style.
  final bool textOnly;

  /// The selection's style, else the style the active drawing tool will use,
  /// else null: nothing to style.
  static _StyleSubject? of(MarkdrawController controller) {
    final elements = controller.selectedElements;
    if (elements.isNotEmpty) {
      final scene = controller.editorState.scene;
      final bound = [for (final e in elements) ?scene.findBoundText(e.id)];
      var style = PropertyPanelState.fromElements(
        elements,
        boundTextElements: bound,
      );
      // While a shape's label is being typed, the stroke row is the text's
      // colour, not the shape's outline.
      if (controller.editingTextElementId != null && bound.length == 1) {
        style = style.copyWith(strokeColor: bound.first.strokeColor);
      }
      return _StyleSubject(
        style: style,
        locked: style.locked ?? false,
        fullText:
            style.hasText &&
            (!style.hasArrowBoundText ||
                style.hasShapeBoundText ||
                elements.whereType<TextElement>().isNotEmpty),
        textOnly: elements.every((e) => e is TextElement),
      );
    }
    if (!controller.isCreationTool) {
      return null;
    }
    final d = controller.defaultStyle;
    final tool = controller.editorState.activeToolType;
    final text = tool == ToolType.text;
    return _StyleSubject(
      style: ElementStyle(
        strokeColor: d.strokeColor,
        backgroundColor: d.backgroundColor,
        strokeWidth: d.strokeWidth,
        strokeStyle: d.strokeStyle,
        fillStyle: d.fillStyle,
        roughness: d.roughness,
        opacity: d.opacity,
        fontSize: d.fontSize,
        fontFamily: d.fontFamily,
        textAlign: d.textAlign,
        verticalAlign: d.verticalAlign,
        startArrowhead: d.startArrowhead,
        endArrowhead: d.endArrowhead,
        arrowType: d.arrowType,
        roundness: d.roundness,
        hasText: text,
        hasLines: tool == ToolType.line || tool == ToolType.arrow,
        hasArrows: tool == ToolType.arrow,
        hasRoundness: tool == ToolType.rectangle || tool == ToolType.diamond,
      ),
      locked: false,
      fullText: text,
      textOnly: text,
    );
  }
}

/// Whether there is anything for the style panel to edit.
bool canvasHasStyleSubject(MarkdrawController controller) =>
    controller.selectedElements.isNotEmpty || controller.isCreationTool;

/// The compact style panel: colour, opacity and the options that apply to
/// the selection, or to the tool about to draw. Options draw what they do;
/// their names are tooltips.
class CanvasStylePanel extends StatelessWidget {
  /// Creates a [CanvasStylePanel].
  const CanvasStylePanel({super.key, required this.controller});

  /// The board's controller. The parent rebuilds this widget when it changes.
  final MarkdrawController controller;

  /// Width of the options column: five 32px options and their gaps.
  static const double contentWidth = 5 * 32 + 4 * AppSpacing.xxs;

  @override
  Widget build(BuildContext context) {
    final subject = _StyleSubject.of(controller);
    if (subject == null) {
      return const SizedBox.shrink();
    }
    final l10n = AppLocalizations.of(context);
    final style = subject.style;
    final editingText = controller.editingTextElementId != null;
    final shape = !subject.textOnly && !editingText;

    final groups = <Widget>[
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: AppSpacing.sm,
        children: [
          CanvasColorRow(
            controller: controller,
            label: l10n.documentCanvasStrokeColor,
            target: ColorPickerTarget.stroke,
            selected: style.strokeColor,
            quickPicks: strokeQuickPicks,
            onSelect: (c) =>
                controller.applyStyleChange(ElementStyle(strokeColor: c)),
          ),
          if (shape)
            CanvasColorRow(
              controller: controller,
              label: l10n.documentCanvasBackgroundColor,
              target: ColorPickerTarget.background,
              selected: style.backgroundColor,
              quickPicks: backgroundQuickPicks,
              onSelect: (c) =>
                  controller.applyStyleChange(ElementStyle(backgroundColor: c)),
            ),
          // Mid-edit the slider may not take focus: the board commits text
          // the moment its editor loses it.
          ExcludeFocus(
            excluding: editingText,
            child: CcSlider(
              value: style.opacity ?? 1,
              divisions: 20,
              showSteps: false,
              showValue: false,
              semanticLabel: l10n.documentCanvasOpacity,
              onChanged: (v) =>
                  controller.applyStyleChange(ElementStyle(opacity: v)),
            ),
          ),
        ],
      ),
      if (shape) CanvasShapeStyleRows(controller: controller, style: style),
      if (style.hasArrows && !editingText)
        CanvasArrowStyleRows(controller: controller, style: style),
      if (style.hasText)
        CanvasTextStyleRows(
          controller: controller,
          style: style,
          full: subject.fullText,
        ),
    ];

    return CanvasChromeSurface(
      padding: EdgeInsets.zero,
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.sm),
        child: SizedBox(
          width: contentWidth,
          // A locked element shows its style and takes no changes.
          child: IgnorePointer(
            ignoring: subject.locked,
            child: Opacity(
              opacity: subject.locked ? 0.4 : 1,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  for (final (i, group) in groups.indexed) ...[
                    if (i > 0)
                      const Padding(
                        padding: EdgeInsets.symmetric(vertical: AppSpacing.sm),
                        child: CcDivider(),
                      ),
                    group,
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
