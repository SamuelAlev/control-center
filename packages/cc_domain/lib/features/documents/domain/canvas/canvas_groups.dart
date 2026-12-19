import 'package:cc_domain/features/documents/domain/canvas/canvas_document.dart';
import 'package:cc_domain/features/documents/domain/canvas/canvas_edge.dart';
import 'package:cc_domain/features/documents/domain/canvas/canvas_geometry.dart';
import 'package:cc_domain/features/documents/domain/canvas/canvas_node.dart';

/// Clear space a new group leaves around what it is drawn about.
const double canvasGroupPadding = 20;

/// What moves when a selection is dragged.
class CanvasMoveSet {
  /// Creates a [CanvasMoveSet].
  const CanvasMoveSet({required this.nodeIds, required this.freeEnds});

  /// The nodes that move.
  final Set<String> nodeIds;

  /// For each edge with a loose end that moves: whether its start moves and
  /// whether its end moves.
  final Map<String, ({bool from, bool to})> freeEnds;

  /// Whether nothing would move.
  bool get isEmpty => nodeIds.isEmpty && freeEnds.isEmpty;
}

/// JSON Canvas stores no membership for a group: what lies wholly inside a
/// group's box belongs to it. These work that out.
// ignore: avoid_classes_with_only_static_members
abstract final class CanvasGroups {
  /// The nodes that belong to [group]: every other node wholly inside its
  /// box. Two groups with the very same box do not hold each other.
  static List<CanvasNode> membersOf(
    CanvasDocument document,
    CanvasGroupNode group,
  ) => [
    for (final node in document.nodes)
      if (node.id != group.id &&
          group.rect.containsRect(node.rect) &&
          !(node is CanvasGroupNode && node.rect == group.rect))
        node,
  ];

  /// The smallest group whose box wholly holds [rect], leaving out
  /// [exceptId].
  static CanvasGroupNode? containing(
    CanvasDocument document,
    CanvasRect rect, {
    String? exceptId,
  }) {
    CanvasGroupNode? best;
    for (final node in document.nodes) {
      if (node is CanvasGroupNode &&
          node.id != exceptId &&
          node.rect.containsRect(rect) &&
          node.rect != rect &&
          (best == null || node.rect.area < best.rect.area)) {
        best = node;
      }
    }
    return best;
  }

  /// What moves when the nodes and edges called [ids] are dragged: those
  /// nodes, everything inside any group among them, and the loose ends of
  /// edges that are selected themselves or sit inside such a group. An end
  /// attached to a node needs no moving; it follows its node.
  static CanvasMoveSet moveSet(CanvasDocument document, Set<String> ids) {
    final nodeIds = <String>{};
    final groupBoxes = <CanvasRect>[];
    for (final node in document.nodes) {
      if (!ids.contains(node.id)) {
        continue;
      }
      nodeIds.add(node.id);
      if (node is CanvasGroupNode) {
        groupBoxes.add(node.rect);
        nodeIds.addAll(membersOf(document, node).map((n) => n.id));
      }
    }
    final freeEnds = <String, ({bool from, bool to})>{};
    for (final edge in document.edges) {
      bool moves(CanvasEdgeEnd end) =>
          end is CanvasFreeEnd &&
          (ids.contains(edge.id) ||
              groupBoxes.any((box) => box.contains(end.point)));
      final from = moves(edge.from);
      final to = moves(edge.to);
      if (from || to) {
        freeEnds[edge.id] = (from: from, to: to);
      }
    }
    return CanvasMoveSet(nodeIds: nodeIds, freeEnds: freeEnds);
  }

  /// [document] with everything in [set] moved by ([dx], [dy]).
  static CanvasDocument translate(
    CanvasDocument document,
    CanvasMoveSet set,
    double dx,
    double dy,
  ) {
    if (set.isEmpty || (dx == 0 && dy == 0)) {
      return document;
    }
    return document.putAll(
      nodes: [
        for (final node in document.nodes)
          if (set.nodeIds.contains(node.id)) node.translate(dx, dy),
      ],
      edges: [
        for (final edge in document.edges)
          if (set.freeEnds[edge.id] case final ends?)
            edge.copyWith(
              from: ends.from ? _moved(edge.from, dx, dy) : null,
              to: ends.to ? _moved(edge.to, dx, dy) : null,
            ),
      ],
    );
  }

  static CanvasEdgeEnd _moved(CanvasEdgeEnd end, double dx, double dy) =>
      switch (end) {
        CanvasFreeEnd(:final point) => CanvasFreeEnd(point.translate(dx, dy)),
        CanvasAttachedEnd() => end,
      };

  /// The box a new group takes to hold the nodes called [ids] with room
  /// around them, or null when none of them is a node.
  static CanvasRect? boxAround(CanvasDocument document, Set<String> ids) =>
      CanvasRect.unionAll([
        for (final node in document.nodes)
          if (ids.contains(node.id)) node.rect,
      ])?.inflate(canvasGroupPadding);

  /// The ids of [ids] together with everything inside any group among them:
  /// what deleting, duplicating or locking those groups' contents covers.
  static Set<String> withContents(CanvasDocument document, Set<String> ids) => {
    ...ids,
    for (final node in document.nodes)
      if (node is CanvasGroupNode && ids.contains(node.id))
        for (final member in membersOf(document, node)) member.id,
  };
}
