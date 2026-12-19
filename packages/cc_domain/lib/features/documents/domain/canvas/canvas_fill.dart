import 'dart:math' as math;

import 'package:cc_domain/features/documents/domain/canvas/canvas_document.dart';
import 'package:cc_domain/features/documents/domain/canvas/canvas_geometry.dart';
import 'package:cc_domain/features/documents/domain/canvas/canvas_node.dart';
import 'package:cc_domain/features/documents/domain/canvas/canvas_shape_geometry.dart';
import 'package:cc_domain/features/documents/domain/canvas/canvas_style.dart';

/// Whether a pen stroke comes back to where it started closely enough to
/// hold a fill: the gap between its ends is small beside its length.
bool strokeEncloses(CanvasStrokeNode stroke) {
  final points = stroke.points;
  if (points.length < 3) {
    return false;
  }
  var length = 0.0;
  for (var i = 1; i < points.length; i++) {
    length += points[i - 1].distanceTo(points[i]);
  }
  return points.first.distanceTo(points.last) <= math.max(12, length * 0.2);
}

/// Whether [node] takes a fill at all, and [p] is inside what would be
/// filled.
bool _holds(CanvasNode node, CanvasPoint p) => switch (node) {
  CanvasTextNode(:final style) =>
    style.shape != CanvasShape.none && shapeContains(style.shape, node.rect, p),
  CanvasStrokeNode() =>
    node.rect.contains(p) &&
        strokeEncloses(node) &&
        polygonContains(node.absolutePoints, p),
  CanvasGroupNode() => node.rect.contains(p),
  CanvasFileNode() || CanvasLinkNode() => false,
};

/// What sits over the board at [p] and cannot be seen through: nothing
/// under it can be the thing a click there fills.
bool _covers(CanvasNode node, CanvasPoint p) => switch (node) {
  CanvasFileNode() || CanvasLinkNode() => node.rect.contains(p),
  CanvasTextNode() ||
  CanvasStrokeNode() ||
  CanvasGroupNode() => node.style.isFilled && _holds(node, p),
};

/// The node a paint bucket tipped at [p] fills, or null when there is
/// nothing there to fill.
///
/// It is the region the eye sees under the pointer: of the shapes, closed
/// pen strokes and groups that hold [p], the smallest one that nothing
/// opaque hides. An unfilled outline hides nothing, so a small box inside a
/// large empty one is found whichever was drawn first; a filled shape, a
/// picture or a card hides whatever lies under it. Bare text is seen
/// through, and a locked node is never filled. The area of the box decides
/// "smallest".
String? canvasFillTargetAt(CanvasDocument document, CanvasPoint p) {
  CanvasNode? best;

  /// Whether the search goes on beneath [node].
  bool visit(CanvasNode node) {
    if (!node.rect.contains(p)) {
      return true;
    }
    if (!node.locked &&
        _holds(node, p) &&
        (best == null || node.rect.area < best!.rect.area)) {
      best = node;
    }
    return !_covers(node, p);
  }

  // The order things are painted in, from the top: nodes, then groups.
  for (final group in const [false, true]) {
    for (final node in document.nodes.reversed) {
      if ((node is CanvasGroupNode) == group && !visit(node)) {
        return best?.id;
      }
    }
  }
  return best?.id;
}
