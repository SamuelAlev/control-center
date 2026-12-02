import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_chrome.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_theme.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:flutter/widgets.dart';
import 'package:markdraw/markdraw.dart'
    show
        ColorPickerButton,
        ColorPickerTarget,
        DiagonalLinePainter,
        MarkdrawController,
        parseColor;

const _transparent = 'transparent';

bool _isHex(String value) {
  final hex = value.startsWith('#') ? value.substring(1) : value;
  return hex.length == 6 && int.tryParse(hex, radix: 16) != null;
}

/// One colour of the board's palette.
class _Swatch extends StatelessWidget {
  const _Swatch({
    required this.color,
    required this.selected,
    this.onPressed,
    this.size = 24,
  });

  final String color;
  final bool selected;

  /// Null inside a popover trigger, which owns the tap.
  final VoidCallback? onPressed;
  final double size;

  @override
  Widget build(BuildContext context) {
    final t = context.ds;
    final transparent = color == _transparent;
    final face = SizedBox.square(
      dimension: size,
      child: DecoratedBox(
        // The chosen colour sits inside an ink ring with a gap, so the ring
        // reads against any hue, including ink itself.
        decoration: BoxDecoration(
          border: Border.all(
            color: selected ? t.fg : t.fg.withValues(alpha: 0),
            width: 2,
          ),
        ),
        child: Padding(
          padding: EdgeInsets.all(selected ? 2 : 0),
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: transparent
                  ? t.panel
                  : canvasSwatchColor(context, parseColor(color)),
              border: Border.all(color: t.lineStrong),
            ),
            child: transparent
                ? CustomPaint(painter: DiagonalLinePainter())
                : null,
          ),
        ),
      ),
    );
    final onPressed = this.onPressed;
    if (onPressed == null) {
      return face;
    }
    return CcTappable(
      onPressed: onPressed,
      semanticLabel: transparent
          ? AppLocalizations.of(context).documentCanvasColorTransparent
          : color,
      semanticSelected: selected,
      builder: (context, _) => face,
    );
  }
}

/// A row of quick colours and a last swatch that opens the full palette.
class CanvasColorRow extends StatefulWidget {
  /// Creates a [CanvasColorRow].
  const CanvasColorRow({
    super.key,
    required this.controller,
    required this.label,
    required this.target,
    required this.selected,
    required this.quickPicks,
    required this.onSelect,
  });

  /// The board's controller.
  final MarkdrawController controller;

  /// What the colour applies to: the row's accessible name.
  final String label;

  /// The keyboard shortcut target that opens this row's palette.
  final ColorPickerTarget target;

  /// The current colour, or null when the selection mixes several.
  final String? selected;

  /// Colours offered directly in the row.
  final List<String> quickPicks;

  /// Applies a colour.
  final ValueChanged<String> onSelect;

  @override
  State<CanvasColorRow> createState() => _CanvasColorRowState();
}

class _CanvasColorRowState extends State<CanvasColorRow> {
  late final CanvasOverlayFocus _palette = CanvasOverlayFocus(
    widget.controller,
  );
  final _hex = TextEditingController();

  @override
  void initState() {
    super.initState();
    _palette.overlay.addListener(_onPaletteChanged);
    _openIfRequested();
  }

  @override
  void didUpdateWidget(CanvasColorRow oldWidget) {
    super.didUpdateWidget(oldWidget);
    _openIfRequested();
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
      final current = widget.selected;
      _hex.text = current == null || current == _transparent ? '' : current;
    }
  }

  /// The board's S and G shortcuts ask for a palette by target.
  void _openIfRequested() {
    if (widget.controller.pendingColorPicker != widget.target) {
      return;
    }
    widget.controller.clearPendingColorPicker();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        _palette.overlay.show();
      }
    });
  }

  void _pick(String color) {
    _palette.overlay.hide();
    widget.onSelect(color);
  }

  Widget _buildPalette(BuildContext context) {
    final current = widget.selected?.toLowerCase();
    const shades = 5;
    return Padding(
      padding: const EdgeInsets.all(AppSpacing.sm),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: AppSpacing.sm,
        children: [
          // One column per hue, light to dark.
          Row(
            mainAxisSize: MainAxisSize.min,
            spacing: AppSpacing.xxs,
            children: [
              for (final hue in ColorPickerButton.paletteColors)
                Column(
                  mainAxisSize: MainAxisSize.min,
                  spacing: AppSpacing.xxs,
                  children: [
                    for (var i = 0; i < shades; i++)
                      _Swatch(
                        color: hue[i],
                        selected: current == hue[i],
                        onPressed: () => _pick(hue[i]),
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
                color: _transparent,
                selected: current == _transparent,
                size: 32,
                onPressed: () => _pick(_transparent),
              ),
              SizedBox(
                width: 120,
                child: CcTextField(
                  controller: _hex,
                  size: CcTextFieldSize.sm,
                  hintText: '#rrggbb',
                  textStyle: CcFonts.code(textStyle: CcTypography.bodySm),
                  onSubmitted: (value) {
                    final hex = value.trim();
                    if (_isHex(hex)) {
                      _pick(hex.startsWith('#') ? hex : '#$hex');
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
    final selected = widget.selected;
    final custom = selected != null && !widget.quickPicks.contains(selected);
    return Semantics(
      container: true,
      label: widget.label,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        spacing: AppSpacing.xs,
        children: [
          for (final color in widget.quickPicks)
            _Swatch(
              color: color,
              selected: selected == color,
              onPressed: () => widget.onSelect(color),
            ),
          CcTooltip(
            message: widget.label,
            placement: CcTooltipPlacement.start,
            child: CcPopover(
              controller: _palette.overlay,
              semanticLabel: widget.label,
              targetAnchor: AlignmentDirectional.bottomEnd,
              followerAnchor: AlignmentDirectional.topEnd,
              overlayBuilder: (context, _) => _buildPalette(context),
              target: custom
                  ? _Swatch(color: selected, selected: true)
                  : const _MoreColors(),
            ),
          ),
        ],
      ),
    );
  }
}

/// The palette trigger while the current colour is one of the quick picks.
class _MoreColors extends StatelessWidget {
  const _MoreColors();

  @override
  Widget build(BuildContext context) {
    final t = context.ds;
    return SizedBox.square(
      dimension: 24,
      child: DecoratedBox(
        decoration: BoxDecoration(border: Border.all(color: t.borderPrimary)),
        child: Icon(CcIcons.plus, size: 14, color: t.textSecondary),
      ),
    );
  }
}
