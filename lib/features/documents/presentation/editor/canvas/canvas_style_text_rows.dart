import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_chrome.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_style_shape_rows.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:flutter/widgets.dart' hide TextAlign;
import 'package:markdraw/markdraw.dart';

/// Font, size and alignment rows.
class CanvasTextStyleRows extends StatelessWidget {
  /// Creates the rows for [style].
  const CanvasTextStyleRows({
    super.key,
    required this.controller,
    required this.style,
    required this.full,
  });

  /// The board's controller.
  final MarkdrawController controller;

  /// The style of the selection, or of the text tool.
  final ElementStyle style;

  /// Whether font and alignment apply, not only size (an arrow's label takes
  /// size alone).
  final bool full;

  void _apply(ElementStyle change) => controller.applyStyleChange(change);

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    // The board's S and G shortcuts have a third for a font list this panel
    // does not have; drop the request so it cannot fire later.
    if (controller.pendingColorPicker == ColorPickerTarget.font) {
      controller.clearPendingColorPicker();
    }
    final category = FontResolver.categoryOf(
      style.fontFamily ?? FontResolver.defaultFontFamily,
    );
    final fonts = [
      (FontCategory.handDrawn, l10n.documentCanvasFontHandDrawn, 'A'),
      (FontCategory.normal, l10n.documentCanvasFontNormal, 'Aa'),
      (FontCategory.code, l10n.documentCanvasFontCode, '{}'),
    ];
    final sizes = [
      (16.0, l10n.documentCanvasSizeSmall, 'S'),
      (20.0, l10n.documentCanvasSizeMedium, 'M'),
      (28.0, l10n.documentCanvasSizeLarge, 'L'),
      (36.0, l10n.documentCanvasSizeExtraLarge, 'XL'),
    ];
    // RTL carve-out: markdraw's TextAlign, where a board's text physically
    // sits; not Flutter's.
    final horizontal = [
      (TextAlign.left, l10n.documentCanvasAlignLeft, AppIcons.textAlignLeft),
      (
        TextAlign.center,
        l10n.documentCanvasTextAlignCenter,
        AppIcons.textAlignCenter,
      ),
      (TextAlign.right, l10n.documentCanvasAlignRight, AppIcons.textAlignRight),
    ];
    final vertical = [
      (VerticalAlign.top, l10n.documentCanvasAlignTop, AppIcons.alignTopSimple),
      (
        VerticalAlign.middle,
        l10n.documentCanvasTextAlignMiddle,
        AppIcons.alignCenterVerticalSimple,
      ),
      (
        VerticalAlign.bottom,
        l10n.documentCanvasAlignBottom,
        AppIcons.alignBottomSimple,
      ),
    ];

    Widget letters(String text, Color color, {TextStyle? base}) =>
        Text(text, style: (base ?? CcTypography.label).copyWith(color: color));

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: AppSpacing.xs,
      children: [
        if (full)
          CanvasOptionRow(
            label: l10n.documentCanvasFont,
            children: [
              for (final (value, label, sample) in fonts)
                CanvasChip(
                  label: label,
                  selected: category == value,
                  tooltipPlacement: CcTooltipPlacement.start,
                  onPressed: () => _apply(
                    ElementStyle(
                      hasText: true,
                      fontFamily: FontResolver.defaultForCategory[value],
                    ),
                  ),
                  // Each sample is set in the family it stands for.
                  glyph: (color) => letters(
                    sample,
                    color,
                    base: switch (value) {
                      FontCategory.handDrawn => FontResolver.resolve(
                        FontResolver.defaultFontFamily,
                        baseStyle: const TextStyle(fontSize: 16),
                      ),
                      FontCategory.normal => null,
                      FontCategory.code => CcFonts.code(
                        textStyle: CcTypography.label,
                      ),
                    },
                  ),
                ),
            ],
          ),
        CanvasOptionRow(
          label: l10n.documentCanvasFontSize,
          children: [
            for (final (value, label, letter) in sizes)
              CanvasChip(
                label: label,
                selected: style.fontSize == value,
                tooltipPlacement: CcTooltipPlacement.start,
                onPressed: () =>
                    _apply(ElementStyle(hasText: true, fontSize: value)),
                glyph: (color) => letters(letter, color),
              ),
          ],
        ),
        if (full) ...[
          CanvasOptionRow(
            label: l10n.documentCanvasTextAlign,
            children: [
              for (final (value, label, icon) in horizontal)
                CanvasChip(
                  label: label,
                  icon: icon,
                  selected: style.textAlign == value,
                  tooltipPlacement: CcTooltipPlacement.start,
                  onPressed: () =>
                      _apply(ElementStyle(hasText: true, textAlign: value)),
                ),
            ],
          ),
          CanvasOptionRow(
            label: l10n.documentCanvasTextAlign,
            children: [
              for (final (value, label, icon) in vertical)
                CanvasChip(
                  label: label,
                  icon: icon,
                  selected: style.verticalAlign == value,
                  tooltipPlacement: CcTooltipPlacement.start,
                  onPressed: () =>
                      _apply(ElementStyle(hasText: true, verticalAlign: value)),
                ),
            ],
          ),
        ],
      ],
    );
  }
}
