import 'dart:math' as math;
import 'dart:ui';

import 'package:cc_domain/features/documents/domain/canvas/canvas_geometry.dart';
import 'package:flutter/foundation.dart' show immutable;

// RTL carve-out: a board is a physical surface. Everything in this folder
// that places or measures on it works in its own left-to-right pixels.

/// A board point as the screen's kind of point.
extension CanvasPointOffset on CanvasPoint {
  /// This point as an [Offset].
  Offset get offset => Offset(x, y);
}

/// A screen point as the board's kind of point.
extension OffsetCanvasPoint on Offset {
  /// This offset as a [CanvasPoint].
  CanvasPoint get point => CanvasPoint(dx, dy);
}

/// A board box as the screen's kind of box.
extension CanvasRectRect on CanvasRect {
  /// This box as a [Rect].
  Rect get rect => Rect.fromLTWH(x, y, width, height);
}

/// Where a board is looked at from: the board point in the top-left corner
/// of the screen, and how many screen pixels one board pixel takes.
@immutable
class CanvasView {
  /// Creates a [CanvasView].
  const CanvasView({this.origin = CanvasPoint.zero, this.zoom = 1});

  /// The furthest out a board can be zoomed.
  static const double minZoom = 0.1;

  /// The furthest in.
  static const double maxZoom = 8;

  /// The board point shown in the top-left corner.
  final CanvasPoint origin;

  /// Screen pixels per board pixel.
  final double zoom;

  /// Where the board point [p] is on screen.
  Offset toScreen(CanvasPoint p) =>
      Offset((p.x - origin.x) * zoom, (p.y - origin.y) * zoom);

  /// The board point under the screen point [s].
  CanvasPoint toBoard(Offset s) =>
      CanvasPoint(s.dx / zoom + origin.x, s.dy / zoom + origin.y);

  /// Where the board box [r] is on screen.
  Rect rectToScreen(CanvasRect r) =>
      Rect.fromPoints(toScreen(r.topLeft), toScreen(r.bottomRight));

  /// The part of the board a screen of [size] shows.
  CanvasRect visible(Size size) =>
      CanvasRect(origin.x, origin.y, size.width / zoom, size.height / zoom);

  /// This view dragged by [delta] screen pixels.
  CanvasView pan(Offset delta) => CanvasView(
    origin: CanvasPoint(origin.x - delta.dx / zoom, origin.y - delta.dy / zoom),
    zoom: zoom,
  );

  /// This view zoomed by [factor], keeping the board point under [focal]
  /// where it is.
  CanvasView zoomBy(
    double factor,
    Offset focal, {
    double min = minZoom,
    double max = maxZoom,
  }) => zoomTo((zoom * factor).clamp(min, max), focal);

  /// This view at zoom [next], keeping the board point under [focal] where
  /// it is.
  CanvasView zoomTo(double next, Offset focal) {
    final anchor = toBoard(focal);
    return CanvasView(
      origin: CanvasPoint(
        anchor.x - focal.dx / next,
        anchor.y - focal.dy / next,
      ),
      zoom: next,
    );
  }

  /// This view moved so [p] is in the middle of a screen of [size].
  CanvasView centredOn(CanvasPoint p, Size size) => CanvasView(
    origin: CanvasPoint(
      p.x - size.width / (2 * zoom),
      p.y - size.height / (2 * zoom),
    ),
    zoom: zoom,
  );

  /// The view that shows all of [bounds] in a screen of [size] with
  /// [padding] around it, zoomed in no further than [most]. Null bounds give
  /// the default view.
  static CanvasView fit(
    CanvasRect? bounds,
    Size size, {
    double padding = 48,
    double most = 1,
    double least = minZoom,
  }) {
    if (bounds == null || size.isEmpty) {
      return const CanvasView();
    }
    final room = Size(
      math.max(size.width - 2 * padding, 1),
      math.max(size.height - 2 * padding, 1),
    );
    final zoom = math
        .min(
          room.width / math.max(bounds.width, 1),
          room.height / math.max(bounds.height, 1),
        )
        .clamp(least, most);
    return CanvasView(zoom: zoom).centredOn(bounds.center, size);
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CanvasView && origin == other.origin && zoom == other.zoom;

  @override
  int get hashCode => Object.hash(origin, zoom);
}
