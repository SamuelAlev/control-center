/// Where one person last looked on a canvas: the scene point at the middle
/// of their view, and the zoom.
///
/// The middle rather than a corner, so the same spot comes back on a window
/// of another size.
class CanvasViewport {
  /// Creates a [CanvasViewport].
  CanvasViewport({
    required this.centerX,
    required this.centerY,
    required this.zoom,
  }) {
    if (!centerX.isFinite) {
      throw ArgumentError.value(centerX, 'centerX', 'Must be finite');
    }
    if (!centerY.isFinite) {
      throw ArgumentError.value(centerY, 'centerY', 'Must be finite');
    }
    if (!zoom.isFinite || zoom <= 0) {
      throw ArgumentError.value(zoom, 'zoom', 'Must be finite and positive');
    }
  }

  /// Scene x at the middle of the view.
  final double centerX;

  /// Scene y at the middle of the view.
  final double centerY;

  /// Zoom factor (1 is actual size).
  final double zoom;

  /// Serializes to JSON.
  Map<String, dynamic> toJson() => {
    'center_x': centerX,
    'center_y': centerY,
    'zoom': zoom,
  };

  /// Parses from JSON, returning null when invalid or absent.
  static CanvasViewport? tryFromJson(Object? raw) {
    if (raw is! Map) {
      return null;
    }
    return tryCreate(
      centerX: raw['center_x'],
      centerY: raw['center_y'],
      zoom: raw['zoom'],
    );
  }

  /// Builds a viewport from loose values, returning null unless all three
  /// are usable numbers.
  static CanvasViewport? tryCreate({
    required Object? centerX,
    required Object? centerY,
    required Object? zoom,
  }) {
    if (centerX is! num || centerY is! num || zoom is! num) {
      return null;
    }
    if (!centerX.isFinite || !centerY.isFinite || !zoom.isFinite || zoom <= 0) {
      return null;
    }
    return CanvasViewport(
      centerX: centerX.toDouble(),
      centerY: centerY.toDouble(),
      zoom: zoom.toDouble(),
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CanvasViewport &&
          runtimeType == other.runtimeType &&
          centerX == other.centerX &&
          centerY == other.centerY &&
          zoom == other.zoom;

  @override
  int get hashCode => Object.hash(centerX, centerY, zoom);
}
