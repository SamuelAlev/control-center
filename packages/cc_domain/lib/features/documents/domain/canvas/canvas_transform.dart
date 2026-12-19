import 'dart:math' as math;

import 'package:cc_domain/features/documents/domain/canvas/canvas_document.dart';
import 'package:cc_domain/features/documents/domain/canvas/canvas_edge.dart';
import 'package:cc_domain/features/documents/domain/canvas/canvas_geometry.dart';

/// One of the eight places a selection box can be pulled from.
enum CanvasHandle {
  /// Top-left corner.
  topLeft(-1, -1),

  /// Middle of the top edge.
  top(0, -1),

  /// Top-right corner.
  topRight(1, -1),

  /// Middle of the right edge.
  right(1, 0),

  /// Bottom-right corner.
  bottomRight(1, 1),

  /// Middle of the bottom edge.
  bottom(0, 1),

  /// Bottom-left corner.
  bottomLeft(-1, 1),

  /// Middle of the left edge.
  left(-1, 0);

  const CanvasHandle(this.dx, this.dy);

  /// -1 when the handle is on the left edge, 1 on the right, 0 on neither.
  final int dx;

  /// -1 when the handle is on the top edge, 1 on the bottom, 0 on neither.
  final int dy;

  /// Whether the handle moves two edges at once.
  bool get isCorner => dx != 0 && dy != 0;

  /// Where the handle sits on [rect].
  CanvasPoint on(CanvasRect rect) => CanvasPoint(
    rect.center.x + dx * rect.width / 2,
    rect.center.y + dy * rect.height / 2,
  );
}

/// The smallest a box may be dragged down to, in board pixels.
const double canvasMinSize = 4;

/// [start] with [handle] pulled by [delta].
///
/// The opposite edge or corner stays where it is, unless [fromCenter] is
/// set, in which case the middle stays and both sides move. [keepAspect]
/// holds the box's proportions. A box never gets smaller than [minSize] and
/// never turns inside out: the pulled edge stops at the one facing it.
CanvasRect resizeRect(
  CanvasRect start,
  CanvasHandle handle,
  CanvasPoint delta, {
  bool keepAspect = false,
  bool fromCenter = false,
  double minSize = canvasMinSize,
}) {
  final factor = fromCenter ? 2.0 : 1.0;
  var width = start.width + handle.dx * delta.x * factor;
  var height = start.height + handle.dy * delta.y * factor;

  if (keepAspect && start.width > 1e-9 && start.height > 1e-9) {
    final ratio = start.width / start.height;
    if (handle.isCorner) {
      // Follow whichever way the pointer has gone further, in proportion.
      final byWidth = width / start.width;
      final byHeight = height / start.height;
      if (byWidth.abs() >= byHeight.abs()) {
        height = width / ratio;
      } else {
        width = height * ratio;
      }
    } else if (handle.dx != 0) {
      height = width / ratio;
    } else {
      width = height * ratio;
    }
  }

  width = math.max(width, minSize);
  height = math.max(height, minSize);
  if (keepAspect && start.width > 1e-9 && start.height > 1e-9) {
    final ratio = start.width / start.height;
    if (width / height > ratio) {
      height = width / ratio;
    } else {
      width = height * ratio;
    }
  }

  if (fromCenter) {
    final c = start.center;
    return CanvasRect(c.x - width / 2, c.y - height / 2, width, height);
  }
  // An edge the handle does not pull keeps its middle when the other
  // dimension is carried along by the aspect ratio.
  final double x;
  if (handle.dx < 0) {
    x = start.right - width;
  } else if (handle.dx > 0) {
    x = start.left;
  } else {
    x = start.center.x - width / 2;
  }
  final double y;
  if (handle.dy < 0) {
    y = start.bottom - height;
  } else if (handle.dy > 0) {
    y = start.top;
  } else {
    y = start.center.y - height / 2;
  }
  return CanvasRect(x, y, width, height);
}

/// [p], which sits somewhere in or around [from], carried to the same
/// relative place in [to].
CanvasPoint mapPoint(CanvasPoint p, CanvasRect from, CanvasRect to) {
  final sx = from.width < 1e-9 ? 1.0 : to.width / from.width;
  final sy = from.height < 1e-9 ? 1.0 : to.height / from.height;
  return CanvasPoint(
    to.left + (p.x - from.left) * sx,
    to.top + (p.y - from.top) * sy,
  );
}

/// [rect] carried from its place in [from] to the same relative place in
/// [to], scaled with it.
CanvasRect mapRect(CanvasRect rect, CanvasRect from, CanvasRect to) =>
    CanvasRect.fromPoints(
      mapPoint(rect.topLeft, from, to),
      mapPoint(rect.bottomRight, from, to),
    );

/// [document] with the nodes called [nodeIds], and the loose ends of the
/// edges called [edgeIds], scaled from the box [from] to the box [to]: what
/// pulling a handle of a selection of several things does.
CanvasDocument resizeSelection(
  CanvasDocument document, {
  required Set<String> nodeIds,
  required Set<String> edgeIds,
  required CanvasRect from,
  required CanvasRect to,
}) {
  CanvasEdgeEnd scaled(CanvasEdgeEnd end) => switch (end) {
    CanvasFreeEnd(:final point) => CanvasFreeEnd(mapPoint(point, from, to)),
    CanvasAttachedEnd() => end,
  };
  return document.putAll(
    nodes: [
      for (final node in document.nodes)
        if (nodeIds.contains(node.id))
          node.resizeTo(mapRect(node.rect, from, to)),
    ],
    edges: [
      for (final edge in document.edges)
        if (edgeIds.contains(edge.id))
          edge.copyWith(from: scaled(edge.from), to: scaled(edge.to)),
    ],
  );
}

/// [point] pulled onto the nearest of the directions spaced [step] radians
/// apart around [origin], keeping its distance: what holding Shift does to a
/// line being drawn.
CanvasPoint snapAngle(
  CanvasPoint origin,
  CanvasPoint point, {
  double step = math.pi / 12,
}) {
  final offset = point - origin;
  final length = offset.length;
  if (length < 1e-9) {
    return point;
  }
  final angle = (math.atan2(offset.y, offset.x) / step).round() * step;
  return CanvasPoint(
    origin.x + length * math.cos(angle),
    origin.y + length * math.sin(angle),
  );
}

/// The box drawn by dragging from [origin] to [current]: [square] makes the
/// sides equal, and [fromCenter] grows it both ways about [origin].
CanvasRect dragBox(
  CanvasPoint origin,
  CanvasPoint current, {
  bool square = false,
  bool fromCenter = false,
}) {
  var dx = current.x - origin.x;
  var dy = current.y - origin.y;
  if (square) {
    final side = math.max(dx.abs(), dy.abs());
    dx = dx < 0 ? -side : side;
    dy = dy < 0 ? -side : side;
  }
  if (fromCenter) {
    return CanvasRect(
      origin.x - dx.abs(),
      origin.y - dy.abs(),
      dx.abs() * 2,
      dy.abs() * 2,
    );
  }
  return CanvasRect.fromPoints(
    origin,
    CanvasPoint(origin.x + dx, origin.y + dy),
  );
}
