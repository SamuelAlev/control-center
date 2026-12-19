import 'dart:math' as math;

import 'package:cc_domain/features/documents/domain/canvas/canvas_document.dart';
import 'package:cc_domain/features/documents/domain/canvas/canvas_edge.dart';
import 'package:cc_domain/features/documents/domain/canvas/canvas_edge_geometry.dart';
import 'package:cc_domain/features/documents/domain/canvas/canvas_geometry.dart';
import 'package:cc_domain/features/documents/domain/canvas/canvas_node.dart';
import 'package:cc_domain/features/documents/domain/canvas/canvas_shape_geometry.dart';
import 'package:cc_domain/features/documents/domain/canvas/canvas_style.dart';

/// How firmly a point lands on something.
enum CanvasHitStrength {
  /// On what is actually drawn: an outline, a line, a fill, text, a
  /// picture, a label.
  drawn,

  /// Inside the box of something already selected, away from what is drawn.
  /// It can be dragged from there, but something drawn underneath wins.
  selectedBox,

  /// Inside an outline with nothing in it. A click there may still mean the
  /// shape; a drag from there does not.
  hollow,
}

/// What a point on the board landed on.
class CanvasHit {
  /// Creates a [CanvasHit].
  const CanvasHit({
    required this.id,
    required this.isEdge,
    required this.strength,
  });

  /// The node or edge.
  final String id;

  /// Whether [id] names an edge.
  final bool isEdge;

  /// How firmly the point landed.
  final CanvasHitStrength strength;

  @override
  String toString() => 'CanvasHit($id, edge: $isEdge, $strength)';
}

/// Size of a piece of label text, for hit-testing and placing it.
typedef CanvasLabelMeasure =
    ({double width, double height}) Function(String text, double fontSize);

/// A label's size guessed from its length, for when nothing can measure it.
({double width, double height}) estimateCanvasLabel(
  String text,
  double fontSize,
) => (width: text.length * fontSize * 0.56 + 12, height: fontSize * 1.5 + 4);

/// Font size of a group's label, in board pixels.
const double canvasGroupLabelFontSize = 14;

/// Clear space between a group's label and its frame.
const double canvasGroupLabelGap = 4;

/// Where the label of [group] sits: just above its top-left corner. Also
/// the strip a label can be added in when the group has none.
CanvasRect groupLabelRect(
  CanvasGroupNode group, {
  CanvasLabelMeasure measure = estimateCanvasLabel,
}) {
  final label = group.label;
  final size = measure(
    label == null || label.isEmpty ? ' ' : label,
    canvasGroupLabelFontSize,
  );
  return CanvasRect(
    group.rect.left,
    group.rect.top - size.height - canvasGroupLabelGap,
    size.width,
    size.height,
  );
}

/// The box an edge's label covers, centred on the middle of its path.
CanvasRect? edgeLabelRect(
  CanvasEdge edge,
  CanvasEdgePath path, {
  CanvasLabelMeasure measure = estimateCanvasLabel,
}) {
  if (!edge.hasLabel) {
    return null;
  }
  final size = measure(edge.label!, edge.style.fontSize);
  final mid = path.midpoint;
  return CanvasRect(
    mid.x - size.width / 2,
    mid.y - size.height / 2,
    size.width,
    size.height,
  );
}

/// Finds what is under a point, or inside a box, on a board.
///
/// The rules, in the order they decide:
///
/// 1. What is drawn on top is tried first. Shapes, text, pictures and pen
///    strokes are above edges, and edges are above groups, whatever their
///    order in the file: that is also how the board paints them.
/// 2. An outline with nothing inside it is hit on the outline only. A shape
///    with a fill, text, a picture or a link is hit anywhere inside. A group
///    is hit on its frame and its label, never inside, so what it holds can
///    always be reached.
/// 3. Something already selected can be grabbed anywhere in its box, but
///    only when nothing drawn lies under the point: a shape inside a selected
///    outline is still the one that gets picked.
/// 4. When nothing at all is hit, the smallest empty outline around the
///    point is reported as [CanvasHitStrength.hollow], for the caller to
///    select on a click and ignore on a drag.
/// 5. A locked node or edge is never hit unless the caller asks for
///    locked ones too.
class CanvasHitTester {
  /// Creates a tester for [document] as it shows at [zoom].
  CanvasHitTester({
    required this.document,
    this.zoom = 1,
    this.selected = const {},
    this.slop = 6,
    this.measure = estimateCanvasLabel,
    Map<String, CanvasEdgePath?>? edgePaths,
  }) : _edgePaths = edgePaths ?? {};

  /// The board.
  final CanvasDocument document;

  /// Screen pixels per board pixel.
  final double zoom;

  /// What is selected now (rule 3).
  final Set<String> selected;

  /// How far off a line, in screen pixels, still counts as on it.
  final double slop;

  /// Measures label text.
  final CanvasLabelMeasure measure;

  final Map<String, CanvasEdgePath?> _edgePaths;

  /// The path of [edge], worked out once.
  CanvasEdgePath? pathOf(CanvasEdge edge) =>
      _edgePaths.putIfAbsent(edge.id, () => resolveEdgePath(edge, document));

  /// How far from a line of [strokeWidth], in board pixels, still hits it.
  double toleranceFor(double strokeWidth) =>
      slop / math.max(zoom, 1e-6) + strokeWidth / 2;

  /// What is at [p], or null for bare board.
  CanvasHit? hitAt(CanvasPoint p, {bool includeLocked = false}) {
    CanvasHit? selectedBox;
    CanvasHit? hollow;
    var hollowArea = double.infinity;

    void consider(String id, {required double area, required bool isEdge}) {
      if (area < hollowArea) {
        hollowArea = area;
        hollow = CanvasHit(
          id: id,
          isEdge: isEdge,
          strength: CanvasHitStrength.hollow,
        );
      }
    }

    CanvasHit drawn(String id, {bool isEdge = false}) =>
        CanvasHit(id: id, isEdge: isEdge, strength: CanvasHitStrength.drawn);

    // Shapes, text, pictures and strokes, topmost first.
    for (final node in document.nodes.reversed) {
      if (node is CanvasGroupNode || (node.locked && !includeLocked)) {
        continue;
      }
      final tolerance = toleranceFor(node.style.strokeWidth);
      if (!node.rect.inflate(tolerance).contains(p)) {
        continue;
      }
      final isSelected = selected.contains(node.id);
      if (node is CanvasStrokeNode) {
        final points = node.absolutePoints;
        if (distanceToPolyline(p, points) <= tolerance ||
            (node.style.isFilled && polygonContains(points, p))) {
          return drawn(node.id);
        }
        if (isSelected && node.rect.contains(p)) {
          selectedBox ??= CanvasHit(
            id: node.id,
            isEdge: false,
            strength: CanvasHitStrength.selectedBox,
          );
        }
        continue;
      }
      final shape = outlineShapeOf(node);
      final bare =
          node is CanvasTextNode && node.style.shape == CanvasShape.none;
      final inside = shapeContains(shape, node.rect, p);
      if (inside && isSolid(node)) {
        return drawn(node.id);
      }
      if (!bare && distanceToOutline(shape, node.rect, p) <= tolerance) {
        return drawn(node.id);
      }
      if (isSelected && node.rect.contains(p)) {
        selectedBox ??= CanvasHit(
          id: node.id,
          isEdge: false,
          strength: CanvasHitStrength.selectedBox,
        );
      } else if (inside) {
        consider(node.id, area: node.rect.area, isEdge: false);
      }
    }

    // Edges.
    for (final edge in document.edges.reversed) {
      if (edge.locked && !includeLocked) {
        continue;
      }
      final path = pathOf(edge);
      if (path == null) {
        continue;
      }
      final tolerance = toleranceFor(edge.style.strokeWidth);
      final label = edgeLabelRect(edge, path, measure: measure);
      if (label != null && label.contains(p)) {
        return drawn(edge.id, isEdge: true);
      }
      if (path.bounds.inflate(tolerance).contains(p) &&
          path.distanceTo(p) <= tolerance) {
        return drawn(edge.id, isEdge: true);
      }
    }

    // Groups: the frame and the label only.
    for (final node in document.nodes.reversed) {
      if (node is! CanvasGroupNode || (node.locked && !includeLocked)) {
        continue;
      }
      final tolerance = toleranceFor(node.style.strokeWidth);
      final onLabel =
          node.label != null &&
          groupLabelRect(node, measure: measure).contains(p);
      if (onLabel ||
          (node.rect.inflate(tolerance).contains(p) &&
              distanceToOutline(CanvasShape.rectangle, node.rect, p) <=
                  tolerance)) {
        return drawn(node.id);
      }
      if (node.rect.contains(p)) {
        consider(node.id, area: node.rect.area, isEdge: false);
      }
    }
    return selectedBox ?? hollow;
  }

  /// Whether [node] is hit anywhere inside its outline: it has something in
  /// it. A group never is.
  static bool isSolid(CanvasNode node) => switch (node) {
    CanvasTextNode(:final text, :final style) =>
      style.isFilled ||
          style.shape == CanvasShape.none ||
          text.trim().isNotEmpty,
    CanvasFileNode() || CanvasLinkNode() => true,
    CanvasGroupNode() || CanvasStrokeNode() => false,
  };

  /// The nodes and edges lying wholly inside [box], for a selection box.
  /// Locked ones are left out.
  Set<String> within(CanvasRect box) => {
    for (final node in document.nodes)
      if (!node.locked && box.containsRect(node.rect)) node.id,
    for (final edge in document.edges)
      if (!edge.locked)
        if (pathOf(edge) case final path? when box.containsRect(path.bounds))
          edge.id,
  };

  /// Everything the straight sweep from [a] to [b] passes over, for the
  /// eraser. A hollow shape counts only where its outline is crossed.
  Set<String> crossedBy(CanvasPoint a, CanvasPoint b) {
    final step = math.max(slop / math.max(zoom, 1e-6), 0.5);
    final steps = math.max(1, (a.distanceTo(b) / step).ceil());
    final ids = <String>{};
    for (var i = 0; i <= steps; i++) {
      final hit = hitAt(a.lerp(b, i / steps));
      if (hit != null && hit.strength == CanvasHitStrength.drawn) {
        ids.add(hit.id);
      }
    }
    return ids;
  }
}
