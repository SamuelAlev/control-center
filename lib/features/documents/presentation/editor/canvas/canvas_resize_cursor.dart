import 'package:flutter/widgets.dart';

/// The two-headed resize arrow the board paints where the platform has no
/// cursor for the direction: black with a white edge, like the system's.
class CanvasResizeCursorPainter extends CustomPainter {
  /// Creates a [CanvasResizeCursorPainter].
  const CanvasResizeCursorPainter({required this.axis});

  /// The side of the square the arrow is painted in.
  static const double extent = 24;

  /// The arrow's direction, in radians clockwise from pointing right.
  final double axis;

  @override
  void paint(Canvas canvas, Size size) {
    const tip = 9.0;
    const neck = 4.0;
    const head = 4.5;
    const shaft = 1.25;
    final arrow = Path()
      ..moveTo(-tip, 0)
      ..lineTo(-neck, -head)
      ..lineTo(-neck, -shaft)
      ..lineTo(neck, -shaft)
      ..lineTo(neck, -head)
      ..lineTo(tip, 0)
      ..lineTo(neck, head)
      ..lineTo(neck, shaft)
      ..lineTo(-neck, shaft)
      ..lineTo(-neck, head)
      ..close();
    canvas
      ..translate(size.width / 2, size.height / 2)
      ..rotate(axis)
      ..drawPath(
        arrow,
        Paint()
          ..color = const Color(0xFFFFFFFF)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2.5
          ..strokeJoin = StrokeJoin.round,
      )
      ..drawPath(arrow, Paint()..color = const Color(0xFF000000));
  }

  @override
  bool shouldRepaint(CanvasResizeCursorPainter oldDelegate) =>
      oldDelegate.axis != axis;
}
