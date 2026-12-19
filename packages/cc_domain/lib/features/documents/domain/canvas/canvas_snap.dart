import 'package:cc_domain/features/documents/domain/canvas/canvas_geometry.dart';

/// A guide shown while something lines up with something else: a straight
/// line across the things that agree.
class CanvasSnapGuide {
  /// Creates a [CanvasSnapGuide] from [from] to [to].
  const CanvasSnapGuide(this.from, this.to);

  /// One end of the guide.
  final CanvasPoint from;

  /// The other end.
  final CanvasPoint to;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CanvasSnapGuide && from == other.from && to == other.to;

  @override
  int get hashCode => Object.hash(from, to);
}

/// How far to nudge a box so it lines up, and the guides to show for it.
class CanvasSnap {
  /// Creates a [CanvasSnap].
  const CanvasSnap({this.dx = 0, this.dy = 0, this.guides = const []});

  /// Nothing lines up.
  static const CanvasSnap none = CanvasSnap();

  /// Nudge across.
  final double dx;

  /// Nudge down.
  final double dy;

  /// The guides to show.
  final List<CanvasSnapGuide> guides;
}

/// Lines [moving] up with [others]: when one of its edges or its middle is
/// within [threshold] of an edge or the middle of another box, the nudge
/// that makes them agree, across and down independently.
CanvasSnap snapToBoxes(
  CanvasRect moving,
  Iterable<CanvasRect> others, {
  required double threshold,
}) {
  double? bestDx;
  double? bestDy;
  CanvasRect? matchX;
  CanvasRect? matchY;
  double? lineX;
  double? lineY;

  final xs = [moving.left, moving.center.x, moving.right];
  final ys = [moving.top, moving.center.y, moving.bottom];
  for (final other in others) {
    for (final target in [other.left, other.center.x, other.right]) {
      for (final x in xs) {
        final d = target - x;
        if (d.abs() <= threshold &&
            (bestDx == null || d.abs() < bestDx.abs())) {
          bestDx = d;
          matchX = other;
          lineX = target;
        }
      }
    }
    for (final target in [other.top, other.center.y, other.bottom]) {
      for (final y in ys) {
        final d = target - y;
        if (d.abs() <= threshold &&
            (bestDy == null || d.abs() < bestDy.abs())) {
          bestDy = d;
          matchY = other;
          lineY = target;
        }
      }
    }
  }
  if (bestDx == null && bestDy == null) {
    return CanvasSnap.none;
  }
  final snapped = moving.translate(bestDx ?? 0, bestDy ?? 0);
  return CanvasSnap(
    dx: bestDx ?? 0,
    dy: bestDy ?? 0,
    guides: [
      if (matchX != null && lineX != null)
        CanvasSnapGuide(
          CanvasPoint(lineX, snapped.union(matchX).top),
          CanvasPoint(lineX, snapped.union(matchX).bottom),
        ),
      if (matchY != null && lineY != null)
        CanvasSnapGuide(
          CanvasPoint(snapped.union(matchY).left, lineY),
          CanvasPoint(snapped.union(matchY).right, lineY),
        ),
    ],
  );
}

/// [value] on the nearest multiple of [grid], or unchanged for no grid.
double snapToGrid(double value, double? grid) =>
    grid == null || grid <= 0 ? value : (value / grid).roundToDouble() * grid;
