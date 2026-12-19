import 'dart:math' as math;

import 'package:cc_ui/cc_ui.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';

/// The glyph of a recording microphone button: one bar per band of the voice
/// being captured, each as tall as that band is loud right now.
///
/// It paints straight from [levels], so the bars move at the microphone's
/// own rate without rebuilding anything around them. A silent or dead
/// microphone shows three resting stubs, which is the point: the meter is the
/// proof that audio is arriving. With motion reduced the bars hold one still
/// shape instead.
class VoiceLevelBars extends StatelessWidget {
  /// Creates a [VoiceLevelBars] over [levels] (each band in 0..1).
  const VoiceLevelBars({
    super.key,
    required this.levels,
    required this.color,
    this.size = 16,
  });

  /// The live band levels, lowest band first.
  final ValueListenable<List<double>> levels;

  /// Bar color.
  final Color color;

  /// Width and height of the glyph box.
  final double size;

  @override
  Widget build(BuildContext context) {
    final still = CcMotion.reduced(context);
    // Decoration: the button's own label says it is recording.
    return ExcludeSemantics(
      child: CustomPaint(
        size: Size.square(size),
        painter: _BarsPainter(levels: levels, color: color, still: still),
      ),
    );
  }
}

class _BarsPainter extends CustomPainter {
  _BarsPainter({
    required this.levels,
    required this.color,
    required this.still,
  }) : super(repaint: still ? null : levels);

  final ValueListenable<List<double>> levels;
  final Color color;
  final bool still;

  // What a voice looks like at rest on the meter, for reduced motion.
  static const List<double> _stillShape = [0.35, 0.7, 0.45];
  static const double _barWidth = 2.5;
  static const double _restHeight = 3;

  @override
  void paint(Canvas canvas, Size size) {
    final values = still ? _stillShape : levels.value;
    final count = values.length;
    if (count == 0) {
      return;
    }
    final paint = Paint()..color = color;
    final gap = count == 1
        ? 0.0
        : math.min(3, (size.width - count * _barWidth) / (count - 1));
    final total = count * _barWidth + (count - 1) * gap;
    // RTL carve-out: a level meter has no reading direction; the low band
    // stays on the left as it does on every audio meter.
    var x = (size.width - total) / 2;
    for (final value in values) {
      final height =
          _restHeight + (size.height - _restHeight) * value.clamp(0.0, 1.0);
      canvas.drawRect(
        Rect.fromLTWH(x, (size.height - height) / 2, _barWidth, height),
        paint,
      );
      x += _barWidth + gap;
    }
  }

  @override
  bool shouldRepaint(_BarsPainter old) =>
      old.levels != levels || old.color != color || old.still != still;
}
