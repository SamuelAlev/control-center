import 'dart:math' as math;

import 'package:cc_domain/features/documents/domain/canvas/canvas_edge.dart';
import 'package:cc_domain/features/documents/domain/canvas/canvas_edge_geometry.dart';
import 'package:cc_domain/features/documents/domain/canvas/canvas_geometry.dart';
import 'package:cc_domain/features/documents/domain/canvas/canvas_hit_test.dart';
import 'package:cc_domain/features/documents/domain/canvas/canvas_style.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_scene_theme.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_text_layout.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_view.dart';
import 'package:flutter/widgets.dart';

/// How round the corners of an elbow edge are, in board pixels.
const double _elbowRadius = 8;

/// The line of [path] as something to stroke.
Path canvasEdgeLine(CanvasEdgePath path) {
  final points = path.points;
  final line = Path()..moveTo(points.first.x, points.first.y);
  switch (path.kind) {
    case CanvasEdgePathKind.curved:
      line.cubicTo(
        points[1].x,
        points[1].y,
        points[2].x,
        points[2].y,
        points[3].x,
        points[3].y,
      );
    case CanvasEdgePathKind.straight:
      line.lineTo(points.last.x, points.last.y);
    case CanvasEdgePathKind.elbow:
      for (var i = 1; i < points.length - 1; i++) {
        final corner = points[i];
        final before = points[i - 1];
        final after = points[i + 1];
        // Each corner is cut short on both sides and joined by an arc.
        final r = math.min(
          _elbowRadius,
          math.min(corner.distanceTo(before), corner.distanceTo(after)) / 2,
        );
        final a = corner + (before - corner).normalized * r;
        final b = corner + (after - corner).normalized * r;
        line
          ..lineTo(a.x, a.y)
          ..quadraticBezierTo(corner.x, corner.y, b.x, b.y);
      }
      line.lineTo(points.last.x, points.last.y);
  }
  return line;
}

/// [source] cut into dashes of [on] with gaps of [off].
Path canvasDashed(Path source, double on, double off) {
  final dashed = Path();
  for (final metric in source.computeMetrics()) {
    var at = 0.0;
    while (at < metric.length) {
      dashed.addPath(
        metric.extractPath(at, math.min(at + on, metric.length)),
        Offset.zero,
      );
      at += on + off;
    }
  }
  return dashed;
}

/// [source] as it is stroked in [style] at [width]: whole, dashed or dotted.
Path canvasStrokePattern(Path source, CanvasStrokeStyle style, double width) =>
    switch (style) {
      CanvasStrokeStyle.solid => source,
      CanvasStrokeStyle.dashed => canvasDashed(source, width * 4, width * 3),
      CanvasStrokeStyle.dotted => canvasDashed(source, 0.01, width * 2.2),
    };

/// Paints [edge] along [path].
void paintCanvasEdge(
  Canvas canvas,
  CanvasEdge edge,
  CanvasEdgePath path,
  CanvasSceneTheme theme,
  CanvasTextLayouts layouts, {
  double fade = 1,
  bool hideLabel = false,
}) {
  final style = edge.style;
  final color = theme.color(edge.color).withValues(alpha: style.opacity * fade);
  final width = style.strokeWidth;
  final stroke = Paint()
    ..color = color
    ..style = PaintingStyle.stroke
    ..strokeWidth = width
    ..strokeCap = StrokeCap.round
    ..strokeJoin = StrokeJoin.round;
  canvas.drawPath(
    canvasStrokePattern(canvasEdgeLine(path), style.strokeStyle, width),
    stroke,
  );
  _paintHead(canvas, edge.fromHead, path.start, path.startDirection, stroke);
  _paintHead(canvas, edge.toHead, path.end, path.endDirection, stroke);

  if (hideLabel || !edge.hasLabel) {
    return;
  }
  final box = edgeLabelRect(
    edge,
    path,
    measure: canvasLabelMeasure(theme, layouts),
  );
  if (box == null) {
    return;
  }
  // The label sits on a patch of board so the line does not run through it.
  canvas.drawRect(box.rect, Paint()..color = theme.board);
  final painter = layouts.layout(
    edge.label!,
    canvasLabelStyle(theme, style.fontSize, color),
    markdown: false,
  );
  painter.paint(
    canvas,
    Offset(box.center.x - painter.width / 2, box.center.y - painter.height / 2),
  );
}

/// The style a group's or an edge's label is set in.
TextStyle canvasLabelStyle(
  CanvasSceneTheme theme,
  double fontSize,
  Color color,
) => theme
    .textStyle(CanvasFont.normal, fontSize, color)
    .copyWith(fontWeight: FontWeight.w500);

/// Measures labels as they are painted, with room around them, for placing
/// and hit-testing.
CanvasLabelMeasure canvasLabelMeasure(
  CanvasSceneTheme theme,
  CanvasTextLayouts layouts,
) => (text, fontSize) {
  final size = layouts.measure(
    text,
    canvasLabelStyle(theme, fontSize, theme.ink),
  );
  return (width: size.width + 12, height: size.height + 4);
};

void _paintHead(
  Canvas canvas,
  CanvasArrowhead head,
  CanvasPoint tip,
  CanvasPoint direction,
  Paint stroke,
) {
  if (head == CanvasArrowhead.none) {
    return;
  }
  final size = 8 + stroke.strokeWidth * 2;
  // `direction` points out of the tip; the head is built behind it.
  final back = direction * -1;
  final across = CanvasPoint(-direction.y, direction.x);
  Offset at(double along, double side) =>
      (tip + back * along + across * side).offset;
  final fill = Paint()..color = stroke.color;
  final outline = Paint()
    ..color = stroke.color
    ..style = PaintingStyle.stroke
    ..strokeWidth = stroke.strokeWidth
    ..strokeCap = StrokeCap.round
    ..strokeJoin = StrokeJoin.round;
  switch (head) {
    case CanvasArrowhead.none:
      break;
    case CanvasArrowhead.arrow:
      canvas.drawPath(
        Path()
          ..moveTo(at(size, size * 0.5).dx, at(size, size * 0.5).dy)
          ..lineTo(tip.x, tip.y)
          ..lineTo(at(size, -size * 0.5).dx, at(size, -size * 0.5).dy),
        outline,
      );
    case CanvasArrowhead.triangle:
      canvas.drawPath(
        Path()..addPolygon([
          tip.offset,
          at(size, size * 0.5),
          at(size, -size * 0.5),
        ], true),
        fill,
      );
    case CanvasArrowhead.dot:
      canvas.drawCircle(at(size * 0.4, 0), size * 0.4, fill);
    case CanvasArrowhead.bar:
      canvas.drawLine(at(0, size * 0.6), at(0, -size * 0.6), outline);
    case CanvasArrowhead.diamond:
      canvas.drawPath(
        Path()..addPolygon([
          tip.offset,
          at(size * 0.6, size * 0.4),
          at(size * 1.2, 0),
          at(size * 0.6, -size * 0.4),
        ], true),
        fill,
      );
  }
}
