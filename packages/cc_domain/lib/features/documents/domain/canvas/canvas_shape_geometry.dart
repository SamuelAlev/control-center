import 'dart:math' as math;

import 'package:cc_domain/features/documents/domain/canvas/canvas_geometry.dart';
import 'package:cc_domain/features/documents/domain/canvas/canvas_node.dart';
import 'package:cc_domain/features/documents/domain/canvas/canvas_style.dart';

/// How many straight pieces stand in for an ellipse when measuring it.
const int _ellipseSegments = 72;

/// The outline [node] is drawn with. Everything but a text node is a box.
CanvasShape outlineShapeOf(CanvasNode node) => switch (node) {
  CanvasTextNode(:final style) =>
    style.shape == CanvasShape.none ? CanvasShape.rectangle : style.shape,
  _ => CanvasShape.rectangle,
};

/// The closed outline of [shape] fitted to [rect], as a polygon. An ellipse
/// is approximated closely enough for hit-testing and for clipping an edge.
List<CanvasPoint> outlinePolygon(CanvasShape shape, CanvasRect rect) {
  final c = rect.center;
  switch (shape) {
    case CanvasShape.rectangle || CanvasShape.none:
      return [rect.topLeft, rect.topRight, rect.bottomRight, rect.bottomLeft];
    case CanvasShape.diamond:
      return [
        CanvasPoint(c.x, rect.top),
        CanvasPoint(rect.right, c.y),
        CanvasPoint(c.x, rect.bottom),
        CanvasPoint(rect.left, c.y),
      ];
    case CanvasShape.ellipse:
      final rx = rect.width / 2;
      final ry = rect.height / 2;
      return [
        for (var i = 0; i < _ellipseSegments; i++)
          CanvasPoint(
            c.x + rx * math.cos(2 * math.pi * i / _ellipseSegments),
            c.y + ry * math.sin(2 * math.pi * i / _ellipseSegments),
          ),
      ];
  }
}

/// Whether [p] is inside [shape] fitted to [rect], its outline included.
bool shapeContains(CanvasShape shape, CanvasRect rect, CanvasPoint p) {
  if (!rect.contains(p)) {
    return false;
  }
  final c = rect.center;
  switch (shape) {
    case CanvasShape.rectangle || CanvasShape.none:
      return true;
    case CanvasShape.diamond:
      final hw = rect.width / 2;
      final hh = rect.height / 2;
      if (hw < 1e-9 || hh < 1e-9) {
        return true;
      }
      return (p.x - c.x).abs() / hw + (p.y - c.y).abs() / hh <= 1;
    case CanvasShape.ellipse:
      final rx = rect.width / 2;
      final ry = rect.height / 2;
      if (rx < 1e-9 || ry < 1e-9) {
        return true;
      }
      final nx = (p.x - c.x) / rx;
      final ny = (p.y - c.y) / ry;
      return nx * nx + ny * ny <= 1;
  }
}

/// Shortest distance from [p] to the outline of [shape] fitted to [rect].
double distanceToOutline(CanvasShape shape, CanvasRect rect, CanvasPoint p) {
  final polygon = outlinePolygon(shape, rect);
  var best = double.infinity;
  for (var i = 0; i < polygon.length; i++) {
    best = math.min(
      best,
      distanceToSegment(p, polygon[i], polygon[(i + 1) % polygon.length]),
    );
  }
  return best;
}

/// The middle of [side] of [rect]. An ellipse and a diamond both touch their
/// box exactly there, so the point is on the outline whatever the shape.
CanvasPoint sideMidpoint(CanvasRect rect, CanvasSide side) => switch (side) {
  CanvasSide.top => CanvasPoint(rect.center.x, rect.top),
  CanvasSide.right => CanvasPoint(rect.right, rect.center.y),
  CanvasSide.bottom => CanvasPoint(rect.center.x, rect.bottom),
  CanvasSide.left => CanvasPoint(rect.left, rect.center.y),
};

/// The direction pointing straight out of [side].
CanvasPoint sideNormal(CanvasSide side) => switch (side) {
  CanvasSide.top => const CanvasPoint(0, -1),
  CanvasSide.right => const CanvasPoint(1, 0),
  CanvasSide.bottom => const CanvasPoint(0, 1),
  CanvasSide.left => const CanvasPoint(-1, 0),
};

/// The side of [rect] that faces [toward]: the one a straight line from the
/// box's middle leaves through.
CanvasSide sideFacing(CanvasRect rect, CanvasPoint toward) {
  final c = rect.center;
  final dx = toward.x - c.x;
  final dy = toward.y - c.y;
  // Compared in the box's own proportions, so a wide box still offers its
  // top and bottom to something above or below it.
  final w = math.max(rect.width, 1.0);
  final h = math.max(rect.height, 1.0);
  if (dx.abs() * h >= dy.abs() * w) {
    return dx >= 0 ? CanvasSide.right : CanvasSide.left;
  }
  return dy >= 0 ? CanvasSide.bottom : CanvasSide.top;
}

/// The side of [rect] whose middle is nearest to [p].
CanvasSide nearestSide(CanvasRect rect, CanvasPoint p) {
  var best = CanvasSide.top;
  var bestDistance = double.infinity;
  for (final side in CanvasSide.values) {
    final d = sideMidpoint(rect, side).distanceTo(p);
    if (d < bestDistance) {
      bestDistance = d;
      best = side;
    }
  }
  return best;
}

/// Where the straight line from the middle of [rect] to [toward] leaves the
/// outline of [shape]. The middle itself when [toward] is inside the shape
/// or the box has no size.
CanvasPoint outlineExit(
  CanvasShape shape,
  CanvasRect rect,
  CanvasPoint toward,
) {
  final c = rect.center;
  if (rect.width < 1e-9 || rect.height < 1e-9) {
    return c;
  }
  if (shapeContains(shape, rect, toward)) {
    return c;
  }
  final polygon = outlinePolygon(shape, rect);
  CanvasPoint? best;
  var bestDistance = -1.0;
  for (var i = 0; i < polygon.length; i++) {
    final hit = segmentIntersection(
      c,
      toward,
      polygon[i],
      polygon[(i + 1) % polygon.length],
    );
    if (hit != null) {
      final d = hit.distanceTo(c);
      if (d > bestDistance) {
        bestDistance = d;
        best = hit;
      }
    }
  }
  return best ?? c;
}
