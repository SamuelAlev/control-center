import 'dart:math' as math;

import 'package:cc_ui/cc_ui.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';

/// The last few seconds of a voice as a scrolling strip of bars: each new
/// reading of [levels] enters at the trailing edge and pushes the rest along.
///
/// It keeps its own short history and paints straight from the listenable, so
/// nothing around it rebuilds at the microphone's rate. With motion reduced it
/// shows one bar per band instead of a moving strip.
class VoiceWaveform extends StatefulWidget {
  /// Creates a [VoiceWaveform] over [levels] (each band in 0..1).
  const VoiceWaveform({
    super.key,
    required this.levels,
    required this.color,
    this.height = 24,
    this.barWidth = 2,
    this.gap = 2,
  });

  /// The live band levels of the microphone.
  final ValueListenable<List<double>> levels;

  /// Bar color.
  final Color color;

  /// Height of the strip; a full-scale bar fills it.
  final double height;

  /// Width of one bar.
  final double barWidth;

  /// Space between bars.
  final double gap;

  @override
  State<VoiceWaveform> createState() => _VoiceWaveformState();
}

class _VoiceWaveformState extends State<VoiceWaveform> {
  /// More than any strip this narrow can show; older readings fall off.
  static const int _capacity = 96;

  final List<double> _history = [];
  final ValueNotifier<int> _tick = ValueNotifier<int>(0);

  @override
  void initState() {
    super.initState();
    widget.levels.addListener(_onLevels);
  }

  @override
  void didUpdateWidget(covariant VoiceWaveform oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!identical(oldWidget.levels, widget.levels)) {
      oldWidget.levels.removeListener(_onLevels);
      widget.levels.addListener(_onLevels);
    }
  }

  @override
  void dispose() {
    widget.levels.removeListener(_onLevels);
    _tick.dispose();
    super.dispose();
  }

  void _onLevels() {
    final bands = widget.levels.value;
    _history.add(bands.isEmpty ? 0 : bands.reduce(math.max));
    if (_history.length > _capacity) {
      _history.removeAt(0);
    }
    _tick.value++;
  }

  @override
  Widget build(BuildContext context) {
    // Decoration: the window's own label says it is listening.
    return ExcludeSemantics(
      child: CustomPaint(
        size: Size(double.infinity, widget.height),
        painter: _WaveformPainter(
          history: _history,
          bands: widget.levels,
          repaint: _tick,
          color: widget.color,
          barWidth: widget.barWidth,
          gap: widget.gap,
          still: CcMotion.reduced(context),
          rtl: Directionality.of(context) == TextDirection.rtl,
        ),
      ),
    );
  }
}

class _WaveformPainter extends CustomPainter {
  _WaveformPainter({
    required this.history,
    required this.bands,
    required Listenable repaint,
    required this.color,
    required this.barWidth,
    required this.gap,
    required this.still,
    required this.rtl,
  }) : super(repaint: repaint);

  final List<double> history;
  final ValueListenable<List<double>> bands;
  final Color color;
  final double barWidth;
  final double gap;
  final bool still;
  final bool rtl;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = color;
    final pitch = barWidth + gap;
    final count = math.max(1, ((size.width + gap) / pitch).floor());
    final readings = still ? bands.value : history;
    for (var i = 0; i < count; i++) {
      // Slot 0 is the newest reading, at the trailing edge.
      final index = still ? i : readings.length - 1 - i;
      final level = index >= 0 && index < readings.length
          ? readings[index].clamp(0.0, 1.0)
          : 0.0;
      if (still && index >= readings.length) {
        break;
      }
      final barHeight = math.max(barWidth, level * size.height);
      final fromTrailing = i * pitch;
      // Painter coordinates are physical: the trailing edge is the right in
      // left-to-right text and the left in right-to-left.
      final x = rtl ? fromTrailing : size.width - barWidth - fromTrailing;
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(x, (size.height - barHeight) / 2, barWidth, barHeight),
          Radius.circular(barWidth / 2),
        ),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(_WaveformPainter oldDelegate) =>
      oldDelegate.color != color ||
      oldDelegate.still != still ||
      oldDelegate.rtl != rtl ||
      oldDelegate.barWidth != barWidth ||
      oldDelegate.gap != gap;
}
