import 'package:cc_domain/features/documents/domain/canvas/canvas_style.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_board.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_chrome.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_style_shape_rows.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_style_subject.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:flutter/widgets.dart';

/// The text rows of the style panel: font, size and alignment.
///
/// An edge's label takes a size only. Text nodes get the font and both
/// alignments too.
class CanvasTextStyleRows extends StatelessWidget {
  /// Creates a [CanvasTextStyleRows].
  const CanvasTextStyleRows({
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
    final fonts = [
      (CanvasFont.normal, l10n.documentCanvasFontNormal, 'Aa'),
      (CanvasFont.code, l10n.documentCanvasFontCode, '{}'),
    ];
    final sizes = [
      (16.0, l10n.documentCanvasSizeSmall, 'S'),
      (20.0, l10n.documentCanvasSizeMedium, 'M'),
      (28.0, l10n.documentCanvasSizeLarge, 'L'),
      (36.0, l10n.documentCanvasSizeExtraLarge, 'XL'),
    ];
    // RTL carve-out: where a board's text physically sits.
    final horizontal = [
      (
        CanvasTextAlign.left,
        l10n.documentCanvasAlignLeft,
        AppIcons.textAlignLeft,
      ),
      (
        CanvasTextAlign.center,
        l10n.documentCanvasTextAlignCenter,
        AppIcons.textAlignCenter,
      ),
      (
        CanvasTextAlign.right,
        l10n.documentCanvasAlignRight,
        AppIcons.textAlignRight,
      ),
    ];
    final vertical = [
      (
        CanvasVerticalAlign.top,
        l10n.documentCanvasAlignTop,
        AppIcons.alignTopSimple,
      ),
      (
        CanvasVerticalAlign.middle,
        l10n.documentCanvasTextAlignMiddle,
        AppIcons.alignCenterVerticalSimple,
      ),
      (
        CanvasVerticalAlign.bottom,
        l10n.documentCanvasAlignBottom,
        AppIcons.alignBottomSimple,
      ),
    ];

    Widget letters(String text, Color color, {TextStyle? base}) =>
        Text(text, style: (base ?? CcTypography.label).copyWith(color: color));

    CanvasChip option({
      required String label,
      required bool selected,
      required CanvasStyleChange change,
      IconData? icon,
      Widget Function(Color color)? glyph,
    }) => CanvasChip(
      label: label,
      icon: icon,
      glyph: glyph,
      selected: selected,
      emphasis: CanvasChipEmphasis.option,
      tooltipPlacement: CcTooltipPlacement.start,
      onPressed: () => board.applyStyle(change),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: AppSpacing.md,
      children: [
        if (subject.fullText)
          CanvasStyleSection(
            label: l10n.documentCanvasFont,
            child: CanvasOptionRow(
              children: [
                for (final (value, label, sample) in fonts)
                  option(
                    label: label,
                    selected: subject.font == value,
                    change: CanvasStyleChange(font: value),
                    // Each sample is set in the family it stands for.
                    glyph: (color) => letters(
                      sample,
                      color,
                      base: value == CanvasFont.code
                          ? CcFonts.code(textStyle: CcTypography.label)
                          : null,
                    ),
                  ),
              ],
            ),
          ),
        CanvasStyleSection(
          label: l10n.documentCanvasFontSize,
          child: CanvasOptionRow(
            children: [
              for (final (value, label, letter) in sizes)
                option(
                  label: label,
                  selected: subject.fontSize == value,
                  change: CanvasStyleChange(fontSize: value),
                  glyph: (color) => letters(letter, color),
                ),
            ],
          ),
        ),
        if (subject.fullText)
          CanvasStyleSection(
            label: l10n.documentCanvasTextAlign,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: AppSpacing.xs,
              children: [
                CanvasOptionRow(
                  children: [
                    for (final (value, label, icon) in horizontal)
                      option(
                        label: label,
                        icon: icon,
                        selected: subject.textAlign == value,
                        change: CanvasStyleChange(textAlign: value),
                      ),
                  ],
                ),
                CanvasOptionRow(
                  children: [
                    for (final (value, label, icon) in vertical)
                      option(
                        label: label,
                        icon: icon,
                        selected: subject.verticalAlign == value,
                        change: CanvasStyleChange(verticalAlign: value),
                      ),
                  ],
                ),
              ],
            ),
          ),
      ],
    );
  }
}
