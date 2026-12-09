import 'package:cc_domain/features/messaging/domain/entities/space_folder.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/messaging/presentation/widgets/space_folder_glyph.dart';
import 'package:control_center/features/messaging/presentation/widgets/space_folder_icon_picker.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:flutter/widgets.dart';

/// The colour control of the folder dialog: the named presets, then a picker
/// for any other colour (a saturation and brightness field, a hue strip and
/// the hex code, which is also the keyboard's way in).
class SpaceFolderColorPicker extends StatefulWidget {
  /// Creates a [SpaceFolderColorPicker].
  const SpaceFolderColorPicker({
    super.key,
    required this.value,
    required this.onChanged,
  });

  /// The chosen hue.
  final SpaceFolderColor value;

  /// Called with a preset or a picked colour.
  final ValueChanged<SpaceFolderColor> onChanged;

  @override
  State<SpaceFolderColorPicker> createState() => _SpaceFolderColorPickerState();
}

class _SpaceFolderColorPickerState extends State<SpaceFolderColorPicker> {
  final TextEditingController _hex = TextEditingController();

  /// Kept beside the value so the hue survives a trip through grey or black,
  /// where RGB alone forgets it.
  HSVColor? _hsv;

  @override
  void dispose() {
    _hex.dispose();
    super.dispose();
  }

  static int _rgb(Color color) =>
      ((color.r * 255).round() << 16) |
      ((color.g * 255).round() << 8) |
      (color.b * 255).round();

  static String _code(Color color) =>
      '#${_rgb(color).toRadixString(16).padLeft(6, '0').toUpperCase()}';

  void _pick(HSVColor hsv) {
    setState(() => _hsv = hsv);
    final color = hsv.toColor();
    _hex.text = _code(color);
    widget.onChanged(SpaceFolderColor.custom(_rgb(color)));
  }

  void _typed(String text) {
    final parsed = SpaceFolderColor.tryParse(
      text.trim().startsWith('#') ? text.trim() : '#${text.trim()}',
    );
    if (parsed?.rgb case final rgb?) {
      setState(() => _hsv = HSVColor.fromColor(Color(0xFF000000 | rgb)));
      widget.onChanged(parsed!);
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = context.designSystem ?? DesignSystemTokens.light();
    final l10n = AppLocalizations.of(context);
    final shown = spaceFolderColorValue(t, widget.value);
    // Follow a colour set from outside (a preset, the folder's own).
    var hsv = _hsv;
    if (hsv == null || _rgb(hsv.toColor()) != _rgb(shown)) {
      hsv = HSVColor.fromColor(shown);
      _hsv = hsv;
      final code = _code(shown);
      if (_hex.text.toUpperCase() != code &&
          '#${_hex.text.toUpperCase()}' != code) {
        _hex.text = code;
      }
    }
    final current = hsv;
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SpaceFolderColorRow(value: widget.value, onChanged: widget.onChanged),
        const SizedBox(height: AppSpacing.sm),
        // RTL carve-out: a colour field is physical, like a painter's canvas.
        Directionality(
          textDirection: TextDirection.ltr,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _DragArea(
                height: 96,
                semanticLabel: l10n.spaceFolderColor,
                semanticValue: _code(shown),
                painter: _FieldPainter(current, t.borderSecondary, t.bgPrimary),
                onDrag: (at) =>
                    _pick(current.withSaturation(at.dx).withValue(1 - at.dy)),
              ),
              const SizedBox(height: AppSpacing.sm),
              Row(
                children: [
                  Expanded(
                    child: _DragArea(
                      height: 16,
                      semanticLabel: l10n.spaceFolderColor,
                      semanticValue: '${current.hue.round()}°',
                      painter: _HuePainter(
                        current.hue,
                        t.borderSecondary,
                        t.bgPrimary,
                      ),
                      onDrag: (at) =>
                          _pick(current.withHue((at.dx * 360).clamp(0, 359.9))),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  SizedBox(
                    width: 104,
                    child: CcTextField(
                      controller: _hex,
                      size: CcTextFieldSize.sm,
                      hintText: '#RRGGBB',
                      maxLength: 7,
                      onChanged: _typed,
                    ),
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

/// A painted strip or field that reports where it is pressed or dragged, as
/// fractions of its size.
class _DragArea extends StatelessWidget {
  const _DragArea({
    required this.height,
    required this.semanticLabel,
    required this.semanticValue,
    required this.painter,
    required this.onDrag,
  });

  final double height;
  final String semanticLabel;
  final String semanticValue;
  final CustomPainter painter;
  final ValueChanged<Offset> onDrag;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, constraints) {
      final size = Size(constraints.maxWidth, height);
      void report(Offset local) => onDrag(
        Offset(
          (local.dx / size.width).clamp(0.0, 1.0),
          (local.dy / size.height).clamp(0.0, 1.0),
        ),
      );
      return Semantics(
        label: semanticLabel,
        value: semanticValue,
        child: MouseRegion(
          cursor: SystemMouseCursors.precise,
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onPanDown: (details) => report(details.localPosition),
            onPanUpdate: (details) => report(details.localPosition),
            child: CustomPaint(size: size, painter: painter),
          ),
        ),
      );
    },
  );
}

void _thumb(Canvas canvas, Offset at, Color ring, Color gap) {
  canvas
    ..drawCircle(
      at,
      6,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 3
        ..color = ring,
    )
    ..drawCircle(
      at,
      6,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.5
        ..color = gap,
    );
}

/// Saturation across, brightness down, in the current hue.
class _FieldPainter extends CustomPainter {
  const _FieldPainter(this.hsv, this.border, this.ring);

  final HSVColor hsv;
  final Color border;
  final Color ring;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    const clear = Color(0x00000000);
    canvas
      ..drawRect(
        rect,
        Paint()
          ..shader = LinearGradient(
            colors: [
              const Color(0xFFFFFFFF),
              HSVColor.fromAHSV(1, hsv.hue, 1, 1).toColor(),
            ],
          ).createShader(rect),
      )
      ..drawRect(
        rect,
        Paint()
          ..shader = const LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [clear, Color(0xFF000000)],
          ).createShader(rect),
      )
      ..drawRect(
        rect,
        Paint()
          ..style = PaintingStyle.stroke
          ..color = border,
      );
    _thumb(
      canvas,
      Offset(hsv.saturation * size.width, (1 - hsv.value) * size.height),
      const Color(0xFF1F1F1F),
      const Color(0xFFFFFFFF),
    );
  }

  @override
  bool shouldRepaint(_FieldPainter oldDelegate) =>
      oldDelegate.hsv != hsv || oldDelegate.border != border;
}

/// Every hue, left to right.
class _HuePainter extends CustomPainter {
  const _HuePainter(this.hue, this.border, this.ring);

  final double hue;
  final Color border;
  final Color ring;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    canvas
      ..drawRect(
        rect,
        Paint()
          ..shader = LinearGradient(
            colors: [
              for (var h = 0; h <= 360; h += 60)
                HSVColor.fromAHSV(1, h % 360, 1, 1).toColor(),
            ],
          ).createShader(rect),
      )
      ..drawRect(
        rect,
        Paint()
          ..style = PaintingStyle.stroke
          ..color = border,
      );
    _thumb(
      canvas,
      Offset(hue / 360 * size.width, size.height / 2),
      const Color(0xFF1F1F1F),
      const Color(0xFFFFFFFF),
    );
  }

  @override
  bool shouldRepaint(_HuePainter oldDelegate) =>
      oldDelegate.hue != hue || oldDelegate.border != border;
}
