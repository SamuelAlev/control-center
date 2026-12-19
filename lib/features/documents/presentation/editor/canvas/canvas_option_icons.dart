import 'package:cc_domain/features/documents/domain/canvas/canvas_style.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_edge_painter.dart';
import 'package:flutter/widgets.dart';

// The small drawings on the style panel's options. Each shows what it sets,
// in the 20px box an option gives it.

Paint _line(Color color, double width) => Paint()
  ..color = color
  ..style = PaintingStyle.stroke
  ..strokeWidth = width
  ..strokeCap = StrokeCap.round
  ..strokeJoin = StrokeJoin.round;

/// A line of one width and pattern.
class CanvasLineIcon extends CustomPainter {
  /// Creates a [CanvasLineIcon].
  const CanvasLineIcon({
    required this.color,
    this.width = 2,
    this.pattern = CanvasStrokeStyle.solid,
  });

  /// The ink.
  final Color color;

  /// The width the line is drawn at.
  final double width;

  /// Whole, dashed or dotted.
  final CanvasStrokeStyle pattern;

  @override
  void paint(Canvas canvas, Size size) {
    final y = size.height / 2;
    final path = Path()
      ..moveTo(2, y)
      ..lineTo(size.width - 2, y);
    canvas.drawPath(switch (pattern) {
      CanvasStrokeStyle.solid => path,
      CanvasStrokeStyle.dashed => canvasDashed(path, 4, 3),
      CanvasStrokeStyle.dotted => canvasDashed(path, 0.01, 3.6),
    }, _line(color, width));
  }

  @override
  bool shouldRepaint(CanvasLineIcon old) =>
      old.color != color || old.width != width || old.pattern != pattern;
}

/// A box with one corner drawn in full, round or sharp.
class CanvasCornersIcon extends CustomPainter {
  /// Creates a [CanvasCornersIcon].
  const CanvasCornersIcon({required this.color, required this.corners});

  /// The ink.
  final Color color;

  /// Which corner to show.
  final CanvasCorners corners;

  @override
  void paint(Canvas canvas, Size size) {
    const inset = 3.5;
    final far = size.width - inset;
    final low = size.height - inset;
    // The rest of the box, faintly, so the corner reads as a corner.
    final rest = Path()
      ..moveTo(far, inset + 5)
      ..lineTo(far, low)
      ..lineTo(inset + 5, low);
    canvas.drawPath(
      canvasDashed(rest, 0.01, 3.2),
      _line(color.withValues(alpha: color.a * 0.6), 1.4),
    );
    final corner = Path()..moveTo(inset, low);
    if (corners == CanvasCorners.sharp) {
      corner.lineTo(inset, inset);
    } else {
      corner
        ..lineTo(inset, inset + 6)
        ..quadraticBezierTo(inset, inset, inset + 6, inset);
    }
    corner.lineTo(far, inset);
    canvas.drawPath(corner, _line(color, 1.6));
  }

  @override
  bool shouldRepaint(CanvasCornersIcon old) =>
      old.color != color || old.corners != corners;
}

/// The route an edge takes between two points.
class CanvasPathIcon extends CustomPainter {
  /// Creates a [CanvasPathIcon].
  const CanvasPathIcon({required this.color, required this.kind});

  /// The ink.
  final Color color;

  /// Which route to show.
  final CanvasEdgePathKind kind;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final path = Path()..moveTo(3, h - 4);
    switch (kind) {
      case CanvasEdgePathKind.straight:
        path.lineTo(w - 3, 4);
      case CanvasEdgePathKind.curved:
        path.cubicTo(w * 0.55, h - 4, w * 0.45, 4, w - 3, 4);
      case CanvasEdgePathKind.elbow:
        path
          ..lineTo(w / 2, h - 4)
          ..lineTo(w / 2, 4)
          ..lineTo(w - 3, 4);
    }
    canvas.drawPath(path, _line(color, 1.6));
  }

  @override
  bool shouldRepaint(CanvasPathIcon old) =>
      old.color != color || old.kind != kind;
}

/// One end of an edge.
class CanvasHeadIcon extends CustomPainter {
  /// Creates a [CanvasHeadIcon].
  const CanvasHeadIcon({
    required this.color,
    required this.head,
    required this.isStart,
  });

  /// The ink.
  final Color color;

  /// The end to show.
  final CanvasArrowhead head;

  /// Whether it is the start of the edge, drawn pointing left.
  final bool isStart;

  @override
  void paint(Canvas canvas, Size size) {
    final y = size.height / 2;
    final stroke = _line(color, 1.6);
    final fill = Paint()..color = color;
    canvas.save();
    if (isStart) {
      // Drawn as an end, then mirrored.
      canvas
        ..translate(size.width, 0)
        ..scale(-1, 1);
    }
    final tip = Offset(size.width - 3, y);
    canvas.drawLine(Offset(3, y), tip, stroke);
    const reach = 6.0;
    switch (head) {
      case CanvasArrowhead.none:
        break;
      case CanvasArrowhead.arrow:
        canvas.drawPath(
          Path()
            ..moveTo(tip.dx - reach, y - reach * 0.7)
            ..lineTo(tip.dx, y)
            ..lineTo(tip.dx - reach, y + reach * 0.7),
          stroke,
        );
      case CanvasArrowhead.triangle:
        canvas.drawPath(
          Path()..addPolygon([
            tip,
            Offset(tip.dx - reach, y - reach * 0.7),
            Offset(tip.dx - reach, y + reach * 0.7),
          ], true),
          fill,
        );
      case CanvasArrowhead.dot:
        canvas.drawCircle(Offset(tip.dx - 3, y), 3, fill);
      case CanvasArrowhead.bar:
        canvas.drawLine(
          Offset(tip.dx, y - reach * 0.8),
          Offset(tip.dx, y + reach * 0.8),
          stroke,
        );
      case CanvasArrowhead.diamond:
        canvas.drawPath(
          Path()..addPolygon([
            tip,
            Offset(tip.dx - reach * 0.7, y - reach * 0.6),
            Offset(tip.dx - reach * 1.4, y),
            Offset(tip.dx - reach * 0.7, y + reach * 0.6),
          ], true),
          fill,
        );
    }
    canvas.restore();
  }

  @override
  bool shouldRepaint(CanvasHeadIcon old) =>
      old.color != color || old.head != head || old.isStart != isStart;
}

/// The checkerboard that stands for "no fill".
class CanvasNoFillIcon extends CustomPainter {
  /// Creates a [CanvasNoFillIcon].
  const CanvasNoFillIcon({required this.light, required this.dark});

  /// The lighter squares.
  final Color light;

  /// The darker squares.
  final Color dark;

  @override
  void paint(Canvas canvas, Size size) {
    canvas
      ..save()
      ..clipRect(Offset.zero & size)
      ..drawRect(Offset.zero & size, Paint()..color = light);
    final cell = size.shortestSide / 4;
    final paint = Paint()..color = dark;
    for (var row = 0; row * cell < size.height; row++) {
      for (var col = row.isEven ? 0 : 1; col * cell < size.width; col += 2) {
        canvas.drawRect(
          Rect.fromLTWH(col * cell, row * cell, cell, cell),
          paint,
        );
      }
    }
    canvas.restore();
  }

  @override
  bool shouldRepaint(CanvasNoFillIcon old) =>
      old.light != light || old.dark != dark;
}

/// A tipped paint bucket with a drop falling from it.
class CanvasBucketIcon extends CustomPainter {
  /// Creates a [CanvasBucketIcon].
  const CanvasBucketIcon({required this.color});

  /// The ink.
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final u = size.width / 18;
    Offset at(double x, double y) => Offset(x * u, y * u);
    final line = _line(color, 1.5 * u);
    // The bucket: a square stood on its corner, open at the top.
    final body = Path()
      ..moveTo(at(7.5, 2.5).dx, at(7.5, 2.5).dy)
      ..lineTo(at(14, 9).dx, at(14, 9).dy)
      ..lineTo(at(8.5, 14.5).dx, at(8.5, 14.5).dy)
      ..lineTo(at(2, 8).dx, at(2, 8).dy)
      ..close();
    canvas
      ..drawPath(body, line)
      // The paint in it.
      ..drawLine(at(3.2, 9.2), at(12.8, 9.2), line);
    // The drop.
    final drop = Path()
      ..moveTo(at(15.6, 11).dx, at(15.6, 11).dy)
      ..quadraticBezierTo(
        at(17.6, 14).dx,
        at(17.6, 14).dy,
        at(15.6, 15.6).dx,
        at(15.6, 15.6).dy,
      )
      ..quadraticBezierTo(
        at(13.6, 14).dx,
        at(13.6, 14).dy,
        at(15.6, 11).dx,
        at(15.6, 11).dy,
      );
    canvas.drawPath(drop, Paint()..color = color);
  }

  @override
  bool shouldRepaint(CanvasBucketIcon old) => old.color != color;
}
