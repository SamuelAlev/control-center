import 'dart:math' as math;

import 'package:cc_domain/features/documents/domain/canvas/canvas_document.dart';
import 'package:cc_domain/features/documents/domain/canvas/canvas_edge.dart';
import 'package:cc_domain/features/documents/domain/canvas/canvas_geometry.dart';
import 'package:cc_domain/features/documents/domain/canvas/canvas_node.dart';
import 'package:cc_domain/features/documents/domain/canvas/canvas_shape_geometry.dart';
import 'package:cc_domain/features/documents/domain/canvas/canvas_style.dart';

/// Clear space left between an attached end and the node it points at.
const double canvasEdgeGap = 4;

/// How far an elbow edge runs straight out of a node before it may turn.
const double _elbowStub = 20;

/// How many straight pieces stand in for a curve when measuring it.
const int _curveSegments = 28;

/// The path an edge takes across the board, worked out from its ends and
/// the nodes they are attached to.
class CanvasEdgePath {
  /// Creates a path. [points] are the two ends of a straight edge, the
  /// corners of an elbow edge, or the four control points of a curve.
  CanvasEdgePath({required this.kind, required List<CanvasPoint> points})
    : points = List.unmodifiable(points);

  /// How [points] are to be read.
  final CanvasEdgePathKind kind;

  /// See the constructor.
  final List<CanvasPoint> points;

  /// Where the edge starts.
  CanvasPoint get start => points.first;

  /// Where the edge ends.
  CanvasPoint get end => points.last;

  /// The path as straight pieces: exact for straight and elbow edges, a
  /// close approximation of a curve.
  late final List<CanvasPoint> polyline = kind == CanvasEdgePathKind.curved
      ? [
          for (var i = 0; i <= _curveSegments; i++)
            _cubic(points, i / _curveSegments),
        ]
      : points;

  /// Total length of the path.
  late final double length = () {
    var sum = 0.0;
    for (var i = 0; i < polyline.length - 1; i++) {
      sum += polyline[i].distanceTo(polyline[i + 1]);
    }
    return sum;
  }();

  /// The smallest box holding the path.
  late final CanvasRect bounds =
      CanvasRect.enclosing(polyline) ?? const CanvasRect(0, 0, 0, 0);

  /// The point [fraction] of the way along the path (0 the start, 1 the end).
  CanvasPoint pointAt(double fraction) {
    if (length < 1e-9) {
      return start;
    }
    var remaining = length * fraction.clamp(0.0, 1.0);
    for (var i = 0; i < polyline.length - 1; i++) {
      final piece = polyline[i].distanceTo(polyline[i + 1]);
      if (remaining <= piece && piece > 1e-9) {
        return polyline[i].lerp(polyline[i + 1], remaining / piece);
      }
      remaining -= piece;
    }
    return end;
  }

  /// The middle of the path, where a label sits.
  CanvasPoint get midpoint => pointAt(0.5);

  /// The direction the path is travelling as it arrives at [end].
  CanvasPoint get endDirection => _direction(polyline.reversed);

  /// The direction pointing out of the path at [start], away from the rest
  /// of it.
  CanvasPoint get startDirection => _direction(polyline);

  /// The unit vector from the second distinct point of [from] to the first.
  static CanvasPoint _direction(Iterable<CanvasPoint> from) {
    final tip = from.first;
    for (final p in from.skip(1)) {
      if (p.distanceTo(tip) > 1e-6) {
        return (tip - p).normalized;
      }
    }
    return const CanvasPoint(1, 0);
  }

  /// Shortest distance from [p] to the path.
  double distanceTo(CanvasPoint p) => distanceToPolyline(p, polyline);

  static CanvasPoint _cubic(List<CanvasPoint> c, double t) {
    final u = 1 - t;
    final a = u * u * u;
    final b = 3 * u * u * t;
    final d = 3 * u * t * t;
    final e = t * t * t;
    return CanvasPoint(
      a * c[0].x + b * c[1].x + d * c[2].x + e * c[3].x,
      a * c[0].y + b * c[1].y + d * c[2].y + e * c[3].y,
    );
  }
}

/// One end of an edge, resolved against the board.
class _ResolvedEnd {
  _ResolvedEnd.free(this.reference) : node = null, side = null;
  _ResolvedEnd.attached(CanvasNode this.node, this.side)
    : reference = node.rect.center;

  /// The node the end is on, or null for a loose end.
  final CanvasNode? node;

  /// The side asked for, or null to pick the one facing the other end.
  final CanvasSide? side;

  /// The point the other end aims at when it has to pick a direction.
  final CanvasPoint reference;
}

/// The path [edge] takes on [document], or null when it is attached to a
/// node that is not there.
CanvasEdgePath? resolveEdgePath(CanvasEdge edge, CanvasDocument document) {
  final from = _resolveEnd(edge.from, document);
  final to = _resolveEnd(edge.to, document);
  if (from == null || to == null) {
    return null;
  }
  switch (edge.style.path) {
    case CanvasEdgePathKind.straight:
      return CanvasEdgePath(
        kind: CanvasEdgePathKind.straight,
        points: _straight(from, to),
      );
    case CanvasEdgePathKind.curved:
      final a = _sidedEnd(from, to.reference);
      final b = _sidedEnd(to, from.reference);
      if (a.normal == null && b.normal == null) {
        // Nothing to curve away from: two loose ends make a straight line.
        return CanvasEdgePath(
          kind: CanvasEdgePathKind.straight,
          points: [a.point, b.point],
        );
      }
      final reach = _curveReach(a.point.distanceTo(b.point));
      return CanvasEdgePath(
        kind: CanvasEdgePathKind.curved,
        points: [
          a.point,
          a.normal == null ? a.point : a.point + a.normal! * reach,
          b.normal == null ? b.point : b.point + b.normal! * reach,
          b.point,
        ],
      );
    case CanvasEdgePathKind.elbow:
      final a = _sidedEnd(from, to.reference);
      final b = _sidedEnd(to, from.reference);
      return CanvasEdgePath(
        kind: CanvasEdgePathKind.elbow,
        points: _elbow(a, b, from.node?.rect, to.node?.rect),
      );
  }
}

_ResolvedEnd? _resolveEnd(CanvasEdgeEnd end, CanvasDocument document) {
  switch (end) {
    case CanvasFreeEnd(:final point):
      return _ResolvedEnd.free(point);
    case CanvasAttachedEnd(:final nodeId, :final side):
      final node = document.node(nodeId);
      return node == null ? null : _ResolvedEnd.attached(node, side);
  }
}

/// A straight edge: an end with a side leaves from the middle of it, and an
/// end without one aims at the other end and stops at the node's outline.
List<CanvasPoint> _straight(_ResolvedEnd from, _ResolvedEnd to) {
  CanvasPoint? fixed(_ResolvedEnd end) {
    final node = end.node;
    if (node == null) {
      return end.reference;
    }
    final side = end.side;
    return side == null ? null : sideMidpoint(node.rect, side);
  }

  final fromFixed = fixed(from);
  final toFixed = fixed(to);
  CanvasPoint clipped(_ResolvedEnd end, CanvasPoint toward) =>
      outlineExit(outlineShapeOf(end.node!), end.node!.rect, toward);
  final a = fromFixed ?? clipped(from, toFixed ?? to.reference);
  final b = toFixed ?? clipped(to, fromFixed ?? from.reference);
  // Step back from each node along the line, unless the ends are too close
  // for there to be a line left.
  final span = a.distanceTo(b);
  final direction = (b - a).normalized;
  final gapA = from.node == null ? 0.0 : canvasEdgeGap;
  final gapB = to.node == null ? 0.0 : canvasEdgeGap;
  if (span <= gapA + gapB + 1) {
    return [a, b];
  }
  return [a + direction * gapA, b - direction * gapB];
}

/// Where a curved or elbow edge leaves a node, and in which direction.
class _SidedEnd {
  const _SidedEnd(this.point, this.normal);

  final CanvasPoint point;

  /// Pointing out of the node, or null for a loose end.
  final CanvasPoint? normal;
}

_SidedEnd _sidedEnd(_ResolvedEnd end, CanvasPoint other) {
  final node = end.node;
  if (node == null) {
    return _SidedEnd(end.reference, null);
  }
  final side = end.side ?? sideFacing(node.rect, other);
  final normal = sideNormal(side);
  return _SidedEnd(
    sideMidpoint(node.rect, side) + normal * canvasEdgeGap,
    normal,
  );
}

/// How far a curve's control points stand off its ends.
double _curveReach(double span) => (span * 0.4).clamp(24.0, 160.0);

/// An elbow route from [a] to [b]: out along each end's side, then the
/// candidate with the fewest turns that neither doubles back on itself nor
/// cuts through either node.
List<CanvasPoint> _elbow(
  _SidedEnd a,
  _SidedEnd b,
  CanvasRect? fromRect,
  CanvasRect? toRect,
) {
  final aOut = a.normal == null ? a.point : a.point + a.normal! * _elbowStub;
  final bOut = b.normal == null ? b.point : b.point + b.normal! * _elbowStub;
  final midX = (aOut.x + bOut.x) / 2;
  final midY = (aOut.y + bOut.y) / 2;
  final candidates = <List<CanvasPoint>>[
    [CanvasPoint(bOut.x, aOut.y)],
    [CanvasPoint(aOut.x, bOut.y)],
    [CanvasPoint(midX, aOut.y), CanvasPoint(midX, bOut.y)],
    [CanvasPoint(aOut.x, midY), CanvasPoint(bOut.x, midY)],
  ];
  List<CanvasPoint>? best;
  var bestCost = double.infinity;
  for (final middle in candidates) {
    final route = _tidy([a.point, aOut, ...middle, bOut, b.point]);
    final cost = _routeCost(route, fromRect, toRect);
    if (cost < bestCost) {
      bestCost = cost;
      best = route;
    }
  }
  return best!;
}

/// [route] without repeated points and without points in the middle of a
/// straight run.
List<CanvasPoint> _tidy(List<CanvasPoint> route) {
  final distinct = <CanvasPoint>[];
  for (final p in route) {
    if (distinct.isEmpty || distinct.last.distanceTo(p) > 1e-6) {
      distinct.add(p);
    }
  }
  if (distinct.length < 3) {
    return distinct.length == 1 ? [distinct.first, distinct.first] : distinct;
  }
  final out = <CanvasPoint>[distinct.first];
  for (var i = 1; i < distinct.length - 1; i++) {
    final before = (distinct[i] - out.last).normalized;
    final after = (distinct[i + 1] - distinct[i]).normalized;
    final sameWay = (before.x * after.x + before.y * after.y) > 1 - 1e-9;
    if (!sameWay) {
      out.add(distinct[i]);
    }
  }
  out.add(distinct.last);
  return out;
}

double _routeCost(
  List<CanvasPoint> route,
  CanvasRect? fromRect,
  CanvasRect? toRect,
) {
  var cost = 0.0;
  for (var i = 0; i < route.length - 1; i++) {
    final a = route[i];
    final b = route[i + 1];
    cost += a.distanceTo(b) * 0.01;
    if (i > 0) {
      cost += 10;
      final previous = (a - route[i - 1]).normalized;
      final next = (b - a).normalized;
      if (previous.x * next.x + previous.y * next.y < -1 + 1e-9) {
        // Doubling straight back along the piece just drawn.
        cost += 1000;
      }
    }
    for (final rect in [fromRect, toRect]) {
      if (rect != null && _cutsThrough(a, b, rect)) {
        cost += 200;
      }
    }
  }
  return cost;
}

/// Whether the segment [a]–[b] passes through the inside of [rect], not
/// merely along or up to its edge.
bool _cutsThrough(CanvasPoint a, CanvasPoint b, CanvasRect rect) {
  final inner = rect.inflate(
    -math.min(1.0, math.min(rect.width, rect.height) / 4),
  );
  if (inner.width <= 0 || inner.height <= 0) {
    return false;
  }
  return segmentTouchesRect(a, b, inner);
}
