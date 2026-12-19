import 'dart:math' as math;

/// A point on a board, in board pixels.
class CanvasPoint {
  /// Creates a [CanvasPoint].
  const CanvasPoint(this.x, this.y);

  /// The board's origin.
  static const CanvasPoint zero = CanvasPoint(0, 0);

  /// Distance from the board's left edge of origin.
  final double x;

  /// Distance from the board's top edge of origin.
  final double y;

  /// Whether both coordinates are usable numbers.
  bool get isFinite => x.isFinite && y.isFinite;

  /// This point moved by ([dx], [dy]).
  CanvasPoint translate(double dx, double dy) => CanvasPoint(x + dx, y + dy);

  /// Component-wise sum.
  CanvasPoint operator +(CanvasPoint other) =>
      CanvasPoint(x + other.x, y + other.y);

  /// Component-wise difference.
  CanvasPoint operator -(CanvasPoint other) =>
      CanvasPoint(x - other.x, y - other.y);

  /// This point scaled from the origin.
  CanvasPoint operator *(double factor) => CanvasPoint(x * factor, y * factor);

  /// Length of the vector from the origin to this point.
  double get length => math.sqrt(x * x + y * y);

  /// Straight-line distance to [other].
  double distanceTo(CanvasPoint other) => (this - other).length;

  /// The point [t] of the way from this point to [other].
  CanvasPoint lerp(CanvasPoint other, double t) =>
      CanvasPoint(x + (other.x - x) * t, y + (other.y - y) * t);

  /// This vector at length one, or zero when it has no direction.
  CanvasPoint get normalized {
    final l = length;
    return l < 1e-9 ? zero : CanvasPoint(x / l, y / l);
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CanvasPoint && x == other.x && y == other.y;

  @override
  int get hashCode => Object.hash(x, y);

  @override
  String toString() => 'CanvasPoint($x, $y)';
}

/// An axis-aligned box on a board. Width and height are never negative.
class CanvasRect {
  /// Creates a box from its top-left corner and size.
  const CanvasRect(this.x, this.y, this.width, this.height)
    : assert(width >= 0, 'width must not be negative'),
      assert(height >= 0, 'height must not be negative');

  /// The box between two opposite corners, in any order.
  factory CanvasRect.fromPoints(CanvasPoint a, CanvasPoint b) => CanvasRect(
    math.min(a.x, b.x),
    math.min(a.y, b.y),
    (a.x - b.x).abs(),
    (a.y - b.y).abs(),
  );

  /// The box with the given edges.
  factory CanvasRect.fromLTRB(
    double left,
    double top,
    double right,
    double bottom,
  ) => CanvasRect(left, top, right - left, bottom - top);

  /// The smallest box holding every one of [points], or null for none.
  static CanvasRect? enclosing(Iterable<CanvasPoint> points) {
    CanvasRect? box;
    for (final p in points) {
      final single = CanvasRect(p.x, p.y, 0, 0);
      box = box == null ? single : box.union(single);
    }
    return box;
  }

  /// The smallest box holding every one of [rects], or null for none.
  static CanvasRect? unionAll(Iterable<CanvasRect> rects) {
    CanvasRect? box;
    for (final r in rects) {
      box = box == null ? r : box.union(r);
    }
    return box;
  }

  /// Left edge.
  final double x;

  /// Top edge.
  final double y;

  /// Extent to the right of [x].
  final double width;

  /// Extent below [y].
  final double height;

  /// Left edge.
  double get left => x;

  /// Top edge.
  double get top => y;

  /// Right edge.
  double get right => x + width;

  /// Bottom edge.
  double get bottom => y + height;

  /// The middle of the box.
  CanvasPoint get center => CanvasPoint(x + width / 2, y + height / 2);

  /// Top-left corner.
  CanvasPoint get topLeft => CanvasPoint(left, top);

  /// Top-right corner.
  CanvasPoint get topRight => CanvasPoint(right, top);

  /// Bottom-left corner.
  CanvasPoint get bottomLeft => CanvasPoint(left, bottom);

  /// Bottom-right corner.
  CanvasPoint get bottomRight => CanvasPoint(right, bottom);

  /// Surface covered by the box.
  double get area => width * height;

  /// Whether every number in the box is usable.
  bool get isFinite =>
      x.isFinite && y.isFinite && width.isFinite && height.isFinite;

  /// Whether [p] is in the box or on its edge.
  bool contains(CanvasPoint p) =>
      p.x >= left && p.x <= right && p.y >= top && p.y <= bottom;

  /// Whether [other] lies wholly inside this box (touching edges count).
  bool containsRect(CanvasRect other) =>
      other.left >= left &&
      other.right <= right &&
      other.top >= top &&
      other.bottom <= bottom;

  /// Whether the two boxes share any area or edge.
  bool overlaps(CanvasRect other) =>
      left <= other.right &&
      right >= other.left &&
      top <= other.bottom &&
      bottom >= other.top;

  /// The smallest box holding both.
  CanvasRect union(CanvasRect other) => CanvasRect.fromLTRB(
    math.min(left, other.left),
    math.min(top, other.top),
    math.max(right, other.right),
    math.max(bottom, other.bottom),
  );

  /// The box grown by [delta] on every side (shrunk when negative, never
  /// past its own middle).
  CanvasRect inflate(double delta) {
    final dx = math.max(delta, -width / 2);
    final dy = math.max(delta, -height / 2);
    return CanvasRect(x - dx, y - dy, width + 2 * dx, height + 2 * dy);
  }

  /// The box moved by ([dx], [dy]).
  CanvasRect translate(double dx, double dy) =>
      CanvasRect(x + dx, y + dy, width, height);

  /// The box with every edge on a whole pixel, as the file stores it.
  CanvasRect get rounded {
    final l = x.roundToDouble();
    final t = y.roundToDouble();
    return CanvasRect(
      l,
      t,
      math.max(0, (x + width).roundToDouble() - l),
      math.max(0, (y + height).roundToDouble() - t),
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CanvasRect &&
          x == other.x &&
          y == other.y &&
          width == other.width &&
          height == other.height;

  @override
  int get hashCode => Object.hash(x, y, width, height);

  @override
  String toString() => 'CanvasRect($x, $y, $width, $height)';
}

/// Shortest distance from [p] to the segment [a]–[b].
double distanceToSegment(CanvasPoint p, CanvasPoint a, CanvasPoint b) =>
    p.distanceTo(nearestOnSegment(p, a, b));

/// The point of the segment [a]–[b] closest to [p].
CanvasPoint nearestOnSegment(CanvasPoint p, CanvasPoint a, CanvasPoint b) {
  final dx = b.x - a.x;
  final dy = b.y - a.y;
  final lengthSquared = dx * dx + dy * dy;
  if (lengthSquared < 1e-12) {
    return a;
  }
  final t = (((p.x - a.x) * dx + (p.y - a.y) * dy) / lengthSquared).clamp(
    0.0,
    1.0,
  );
  return CanvasPoint(a.x + dx * t, a.y + dy * t);
}

/// Shortest distance from [p] to the open path through [points].
double distanceToPolyline(CanvasPoint p, List<CanvasPoint> points) {
  if (points.isEmpty) {
    return double.infinity;
  }
  if (points.length == 1) {
    return p.distanceTo(points.first);
  }
  var best = double.infinity;
  for (var i = 0; i < points.length - 1; i++) {
    best = math.min(best, distanceToSegment(p, points[i], points[i + 1]));
  }
  return best;
}

/// Whether [p] is inside the closed polygon through [vertices] (even-odd).
bool polygonContains(List<CanvasPoint> vertices, CanvasPoint p) {
  var inside = false;
  for (var i = 0, j = vertices.length - 1; i < vertices.length; j = i++) {
    final a = vertices[i];
    final b = vertices[j];
    final crosses = (a.y > p.y) != (b.y > p.y);
    if (crosses && p.x < (b.x - a.x) * (p.y - a.y) / (b.y - a.y) + a.x) {
      inside = !inside;
    }
  }
  return inside;
}

/// Where the segments [a]–[b] and [c]–[d] cross, or null when they do not.
CanvasPoint? segmentIntersection(
  CanvasPoint a,
  CanvasPoint b,
  CanvasPoint c,
  CanvasPoint d,
) {
  final r = b - a;
  final s = d - c;
  final denominator = r.x * s.y - r.y * s.x;
  if (denominator.abs() < 1e-12) {
    return null;
  }
  final ac = c - a;
  final t = (ac.x * s.y - ac.y * s.x) / denominator;
  final u = (ac.x * r.y - ac.y * r.x) / denominator;
  if (t < 0 || t > 1 || u < 0 || u > 1) {
    return null;
  }
  return CanvasPoint(a.x + r.x * t, a.y + r.y * t);
}

/// Whether the segment [a]–[b] touches [rect] anywhere.
bool segmentTouchesRect(CanvasPoint a, CanvasPoint b, CanvasRect rect) {
  if (rect.contains(a) || rect.contains(b)) {
    return true;
  }
  final corners = [
    rect.topLeft,
    rect.topRight,
    rect.bottomRight,
    rect.bottomLeft,
  ];
  for (var i = 0; i < 4; i++) {
    if (segmentIntersection(a, b, corners[i], corners[(i + 1) % 4]) != null) {
      return true;
    }
  }
  return false;
}
