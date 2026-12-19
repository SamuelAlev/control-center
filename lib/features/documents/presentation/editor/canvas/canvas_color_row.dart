import 'package:cc_domain/features/documents/domain/canvas/canvas_style.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_board.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_chrome.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_option_icons.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_palette.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_theme.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:flutter/widgets.dart';

/// One colour swatch. A null [color] is "no colour": the board's ink for an
/// outline, no fill for a background.
class _Swatch extends StatelessWidget {
  const _Swatch({
    required this.color,
    required this.selected,
    required this.ink,
    this.onPressed,
    this.size = 24,
  });

  final CanvasColor? color;
  final bool selected;

  /// Whether no colour means the board's ink (an outline) and is shown as
  /// that ink, or means nothing at all (a fill) and is shown struck out.
  final bool ink;

  /// Picks the colour. Null for a swatch that only shows a colour.
  final VoidCallback? onPressed;
  final double size;

  @override
  Widget build(BuildContext context) {
    final t = context.ds;
    final color = this.color;
    final none = color == null && !ink;
    final face = SizedBox.square(
      dimension: size,
      child: DecoratedBox(
        // The chosen colour sits inside a ring with a gap, so the ring reads
        // against any hue, including its own.
        decoration: BoxDecoration(
          border: Border.all(
            color: selected ? t.accent : t.accent.withValues(alpha: 0),
            width: 1.5,
          ),
        ),
        child: Padding(
          padding: EdgeInsets.all(selected ? 2 : 0),
          child: DecoratedBox(
            decoration: BoxDecoration(
              border: Border.all(color: t.borderPrimary),
            ),
            position: DecorationPosition.foreground,
            child: none
                ? CustomPaint(
                    painter: CanvasNoFillIcon(
                      light: t.panel,
                      dark: t.hoverStrong,
                    ),
                  )
                : ColoredBox(color: canvasSwatchColor(context, color)),
          ),
        ),
      ),
    );
    final onPressed = this.onPressed;
    if (onPressed == null) {
      return face;
    }
    final l10n = AppLocalizations.of(context);
    return CcTappable(
      onPressed: onPressed,
      semanticLabel: color == null
          ? (ink
                ? l10n.documentCanvasStrokeColor
                : l10n.documentCanvasColorTransparent)
          : color.value,
      semanticSelected: selected,
      builder: (context, _) => face,
    );
  }
}

/// One colour setting of the style panel: the quick picks, then a square
/// showing the colour that is set, which opens the full palette and a hex
/// field.
class CanvasColorRow extends StatefulWidget {
  /// Creates a [CanvasColorRow].
  const CanvasColorRow({
    super.key,
    required this.board,
    required this.label,
    required this.selected,
    required this.known,
    required this.quickPicks,
    required this.onSelect,
    this.presets = false,
  });

  /// The board, for handing the keyboard back when the palette closes.
  final CanvasBoard board;

  /// What the colour sets, for assistive technology.
  final String label;

  /// The current colour; null is "no colour" when [known].
  final CanvasColor? selected;

  /// Whether the selection agrees on a colour.
  final bool known;

  /// The colours offered without opening the palette. A null one is "no
  /// colour".
  final List<CanvasColor?> quickPicks;

  /// Whether no colour is the board's ink, and the palette offers the six
  /// colours other JSON Canvas apps know by number.
  final bool presets;

  /// Applies a colour, or none.
  final ValueChanged<CanvasColor?> onSelect;

  @override
  State<CanvasColorRow> createState() => _CanvasColorRowState();
}

class _CanvasColorRowState extends State<CanvasColorRow> {
  late final CanvasOverlayFocus _palette = CanvasOverlayFocus(widget.board);
  final _hex = TextEditingController();

  @override
  void initState() {
    super.initState();
    _palette.overlay.addListener(_onPaletteChanged);
  }

  @override
  void dispose() {
    _palette.overlay.removeListener(_onPaletteChanged);
    _palette.dispose();
    _hex.dispose();
    super.dispose();
  }

  void _onPaletteChanged() {
    if (_palette.overlay.isOpen) {
      _hex.text = widget.selected?.hex ?? '';
    }
  }

  void _pick(CanvasColor? color) {
    _palette.overlay.hide();
    widget.onSelect(color);
  }

  bool _is(CanvasColor? color) => widget.known && widget.selected == color;

  Widget _buildPalette(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(AppSpacing.sm),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: AppSpacing.sm,
        children: [
          if (widget.presets)
            Row(
              mainAxisSize: MainAxisSize.min,
              spacing: AppSpacing.xxs,
              children: [
                for (var preset = 1; preset <= 6; preset++)
                  _Swatch(
                    color: CanvasColor.preset(preset),
                    selected: _is(CanvasColor.preset(preset)),
                    ink: widget.presets,
                    onPressed: () => _pick(CanvasColor.preset(preset)),
                  ),
              ],
            ),
          // One column per hue, light to dark.
          Row(
            mainAxisSize: MainAxisSize.min,
            spacing: AppSpacing.xxs,
            children: [
              for (final hue in canvasPaletteHues)
                Column(
                  mainAxisSize: MainAxisSize.min,
                  spacing: AppSpacing.xxs,
                  children: [
                    for (final shade in hue)
                      _Swatch(
                        color: CanvasColor.hex(shade),
                        selected: _is(CanvasColor.hex(shade)),
                        ink: widget.presets,
                        onPressed: () => _pick(CanvasColor.hex(shade)),
                      ),
                  ],
                ),
            ],
          ),
          Row(
            mainAxisSize: MainAxisSize.min,
            spacing: AppSpacing.sm,
            children: [
              _Swatch(
                color: null,
                selected: _is(null),
                ink: widget.presets,
                size: 32,
                onPressed: () => _pick(null),
              ),
              SizedBox(
                width: 120,
                child: CcTextField(
                  controller: _hex,
                  size: CcTextFieldSize.sm,
                  hintText: '#rrggbb',
                  textStyle: CcFonts.code(textStyle: CcTypography.bodySm),
                  onSubmitted: (value) {
                    final text = value.trim();
                    final color = CanvasColor.tryParse(
                      text.startsWith('#') ? text : '#$text',
                    );
                    if (color != null) {
                      _pick(color);
                    }
                  },
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (final (i, color) in widget.quickPicks.indexed) ...[
          if (i > 0) const SizedBox(width: AppSpacing.xs),
          _Swatch(
            color: color,
            selected: _is(color),
            ink: widget.presets,
            onPressed: () => widget.onSelect(color),
          ),
        ],
        const CanvasBarDivider(),
        // What is set, whichever colour that is; it opens the palette.
        CcTooltip(
          message: widget.label,
          placement: CcTooltipPlacement.start,
          child: CcPopover(
            controller: _palette.overlay,
            semanticLabel: widget.label,
            targetAnchor: AlignmentDirectional.bottomEnd,
            followerAnchor: AlignmentDirectional.topEnd,
            overlayBuilder: (context, _) => _buildPalette(context),
            target: widget.known
                ? _Swatch(
                    color: widget.selected,
                    selected: false,
                    ink: widget.presets,
                    size: 28,
                  )
                : const _MoreColors(),
          ),
        ),
      ],
    );
  }
}

/// The square that opens the full palette when the selection does not agree
/// on a colour.
class _MoreColors extends StatelessWidget {
  const _MoreColors();

  @override
  Widget build(BuildContext context) {
    final t = context.ds;
    return SizedBox.square(
      dimension: 28,
      child: DecoratedBox(
        decoration: BoxDecoration(border: Border.all(color: t.borderPrimary)),
        child: Icon(CcIcons.plus, size: 14, color: t.textSecondary),
      ),
    );
  }
}
