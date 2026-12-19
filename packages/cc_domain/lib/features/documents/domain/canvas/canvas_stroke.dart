import 'package:cc_domain/features/documents/domain/canvas/canvas_geometry.dart';

/// [points] with the ones that add nothing to the shape removed: any point
/// closer than [tolerance] to the line between the ones kept either side of
/// it (Ramer–Douglas–Peucker). The ends are always kept.
///
/// A pen reports many more points than a stroke needs. Dropping them keeps
/// the file small and the stroke smooth when it is drawn as a curve.
List<CanvasPoint> simplifyStroke(
  List<CanvasPoint> points, {
  double tolerance = 0.6,
}) {
  if (points.length < 3) {
    return List.of(points);
  }
  final keep = List<bool>.filled(points.length, false);
  keep[0] = true;
  keep[points.length - 1] = true;
  // An explicit stack: a long stroke must not recurse its way off the end
  // of the call stack.
  final spans = <(int, int)>[(0, points.length - 1)];
  while (spans.isNotEmpty) {
    final (first, last) = spans.removeLast();
    var farthest = -1;
    var farthestDistance = tolerance;
    for (var i = first + 1; i < last; i++) {
      final d = distanceToSegment(points[i], points[first], points[last]);
      if (d > farthestDistance) {
        farthestDistance = d;
        farthest = i;
      }
    }
    if (farthest != -1) {
      keep[farthest] = true;
      spans
        ..add((first, farthest))
        ..add((farthest, last));
    }
  }
  return [
    for (var i = 0; i < points.length; i++)
      if (keep[i]) points[i],
  ];
}

/// One piece of a smoothed stroke: a quadratic curve to `end` bending
/// toward `control`.
typedef CanvasStrokeCurve = ({CanvasPoint control, CanvasPoint end});

/// The smooth path through [points]: where it starts, and the curves that
/// follow. Each stored point becomes the control of a curve between the
/// midpoints either side of it, so the path passes near every point and
/// turns no corners.
({CanvasPoint start, List<CanvasStrokeCurve> curves}) smoothStroke(
  List<CanvasPoint> points,
) {
  if (points.isEmpty) {
    return (start: CanvasPoint.zero, curves: const []);
  }
  if (points.length < 3) {
    return (
      start: points.first,
      curves: [(control: points.last, end: points.last)],
    );
  }
  final curves = <CanvasStrokeCurve>[];
  for (var i = 1; i < points.length - 1; i++) {
    curves.add((control: points[i], end: points[i].lerp(points[i + 1], 0.5)));
  }
  curves.add((control: points.last, end: points.last));
  return (start: points.first, curves: curves);
}
