import 'package:cc_domain/features/documents/domain/canvas/canvas_geometry.dart';
import 'package:cc_domain/features/documents/domain/canvas/canvas_style.dart';
import 'package:collection/collection.dart';

/// Where one end of an edge sits: on a node, or loose on the board.
sealed class CanvasEdgeEnd {
  const CanvasEdgeEnd();
}

/// An end attached to a node. It follows the node wherever it goes.
final class CanvasAttachedEnd extends CanvasEdgeEnd {
  /// Creates a [CanvasAttachedEnd].
  const CanvasAttachedEnd(this.nodeId, {this.side});

  /// The node the end is attached to.
  final String nodeId;

  /// The side of the node it leaves from, or null to leave from whichever
  /// side faces the other end.
  final CanvasSide? side;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CanvasAttachedEnd &&
          nodeId == other.nodeId &&
          side == other.side;

  @override
  int get hashCode => Object.hash(nodeId, side);

  @override
  String toString() => 'CanvasAttachedEnd($nodeId, $side)';
}

/// An end attached to nothing: a point on the board.
///
/// JSON Canvas wants a node at both ends of an edge, so a loose end is
/// written as an empty zero-size node; see `canvas_codec.dart`.
final class CanvasFreeEnd extends CanvasEdgeEnd {
  /// Creates a [CanvasFreeEnd].
  const CanvasFreeEnd(this.point);

  /// Where the end is.
  final CanvasPoint point;

  @override
  bool operator ==(Object other) =>
      identical(this, other) || other is CanvasFreeEnd && point == other.point;

  @override
  int get hashCode => point.hashCode;

  @override
  String toString() => 'CanvasFreeEnd($point)';
}

/// A line or an arrow between two ends: a JSON Canvas edge.
class CanvasEdge {
  /// Creates a [CanvasEdge].
  CanvasEdge({
    required this.id,
    required this.from,
    required this.to,
    this.fromHead = CanvasArrowhead.none,
    this.toHead = CanvasArrowhead.arrow,
    this.color,
    this.label,
    this.style = CanvasEdgeStyle.plain,
    this.locked = false,
    Map<String, Object?> extra = const {},
  }) : extra = Map.unmodifiable(extra) {
    if (id.isEmpty) {
      throw ArgumentError.value(id, 'id', 'Must not be empty');
    }
  }

  /// Unique within the board.
  final String id;

  /// Where the edge starts.
  final CanvasEdgeEnd from;

  /// Where the edge ends.
  final CanvasEdgeEnd to;

  /// What is drawn at the start. JSON Canvas defaults this to none.
  final CanvasArrowhead fromHead;

  /// What is drawn at the end. JSON Canvas defaults this to an arrow.
  final CanvasArrowhead toHead;

  /// The edge's colour, or null for the board's default ink.
  final CanvasColor? color;

  /// Text shown at the middle of the edge.
  final String? label;

  /// How the edge is drawn beyond its ends.
  final CanvasEdgeStyle style;

  /// Whether the edge refuses to be selected, moved or erased.
  final bool locked;

  /// Attributes this application does not know, kept for the next writer.
  final Map<String, Object?> extra;

  /// Whether either end is attached to [nodeId].
  bool touches(String nodeId) =>
      (from is CanvasAttachedEnd &&
          (from as CanvasAttachedEnd).nodeId == nodeId) ||
      (to is CanvasAttachedEnd && (to as CanvasAttachedEnd).nodeId == nodeId);

  /// Whether the edge has a label that shows.
  bool get hasLabel => label != null && label!.trim().isNotEmpty;

  /// A copy with the given fields replaced. [clearColor] and [clearLabel]
  /// remove theirs.
  CanvasEdge copyWith({
    String? id,
    CanvasEdgeEnd? from,
    CanvasEdgeEnd? to,
    CanvasArrowhead? fromHead,
    CanvasArrowhead? toHead,
    CanvasColor? color,
    bool clearColor = false,
    String? label,
    bool clearLabel = false,
    CanvasEdgeStyle? style,
    bool? locked,
  }) => CanvasEdge(
    id: id ?? this.id,
    from: from ?? this.from,
    to: to ?? this.to,
    fromHead: fromHead ?? this.fromHead,
    toHead: toHead ?? this.toHead,
    color: clearColor ? null : (color ?? this.color),
    label: clearLabel ? null : (label ?? this.label),
    style: style ?? this.style,
    locked: locked ?? this.locked,
    extra: extra,
  );

  /// A copy whose loose ends are moved by ([dx], [dy]). Attached ends follow
  /// their nodes and are left alone.
  CanvasEdge translateFreeEnds(double dx, double dy) {
    CanvasEdgeEnd moved(CanvasEdgeEnd end) => switch (end) {
      CanvasFreeEnd(:final point) => CanvasFreeEnd(point.translate(dx, dy)),
      CanvasAttachedEnd() => end,
    };
    return copyWith(from: moved(from), to: moved(to));
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CanvasEdge &&
          id == other.id &&
          from == other.from &&
          to == other.to &&
          fromHead == other.fromHead &&
          toHead == other.toHead &&
          color == other.color &&
          label == other.label &&
          style == other.style &&
          locked == other.locked &&
          const DeepCollectionEquality().equals(extra, other.extra);

  @override
  int get hashCode => Object.hash(
    id,
    from,
    to,
    fromHead,
    toHead,
    color,
    label,
    style,
    locked,
    const DeepCollectionEquality().hash(extra),
  );
}
