import 'package:cc_domain/features/documents/domain/canvas/canvas_edge.dart';
import 'package:cc_domain/features/documents/domain/canvas/canvas_geometry.dart';
import 'package:cc_domain/features/documents/domain/canvas/canvas_node.dart';
import 'package:collection/collection.dart';

/// A whole board: its nodes, bottom to top, and the edges between them.
///
/// Immutable. Every change returns a new board, which is what makes undo a
/// list of boards.
class CanvasDocument {
  /// Creates a board. Ids must be unique; a second node or edge with an id
  /// already seen is dropped.
  CanvasDocument({
    Iterable<CanvasNode> nodes = const [],
    Iterable<CanvasEdge> edges = const [],
    Map<String, Object?> extra = const {},
  }) : extra = Map.unmodifiable(extra),
       nodes = List.unmodifiable(
         _unique<CanvasNode>(nodes, (CanvasNode n) => n.id),
       ),
       edges = List.unmodifiable(
         _unique<CanvasEdge>(edges, (CanvasEdge e) => e.id),
       );

  /// A board with nothing on it.
  static final CanvasDocument empty = CanvasDocument();

  static List<T> _unique<T>(Iterable<T> items, String Function(T) id) {
    final seen = <String>{};
    return [
      for (final item in items)
        if (seen.add(id(item))) item,
    ];
  }

  /// The nodes, the first drawn beneath all others and the last on top.
  final List<CanvasNode> nodes;

  /// The edges.
  final List<CanvasEdge> edges;

  /// Top-level attributes this application does not know, kept for the next
  /// writer.
  final Map<String, Object?> extra;

  late final Map<String, CanvasNode> _nodesById = {
    for (final node in nodes) node.id: node,
  };

  late final Map<String, CanvasEdge> _edgesById = {
    for (final edge in edges) edge.id: edge,
  };

  /// Whether the board holds nothing.
  bool get isEmpty => nodes.isEmpty && edges.isEmpty;

  /// The node called [id], or null.
  CanvasNode? node(String id) => _nodesById[id];

  /// The edge called [id], or null.
  CanvasEdge? edge(String id) => _edgesById[id];

  /// Whether a node or an edge is called [id].
  bool has(String id) =>
      _nodesById.containsKey(id) || _edgesById.containsKey(id);

  /// The edges with an end attached to [nodeId].
  Iterable<CanvasEdge> edgesOf(String nodeId) =>
      edges.where((e) => e.touches(nodeId));

  /// The smallest box holding every node and every loose edge end, or null
  /// for an empty board.
  CanvasRect? get bounds => CanvasRect.unionAll([
    for (final node in nodes) node.rect,
    for (final edge in edges)
      for (final end in [edge.from, edge.to])
        if (end is CanvasFreeEnd) CanvasRect(end.point.x, end.point.y, 0, 0),
  ]);

  CanvasDocument _with({List<CanvasNode>? nodes, List<CanvasEdge>? edges}) =>
      CanvasDocument(
        nodes: nodes ?? this.nodes,
        edges: edges ?? this.edges,
        extra: extra,
      );

  /// The board with [node] on top, or replacing the node of the same id
  /// where it stands.
  CanvasDocument putNode(CanvasNode node) => putAll(nodes: [node]);

  /// The board with [edge] added, or replacing the edge of the same id.
  CanvasDocument putEdge(CanvasEdge edge) => putAll(edges: [edge]);

  /// The board with every given node and edge added or replaced. A new node
  /// goes on top, in the order given; a replaced one keeps its place.
  CanvasDocument putAll({
    Iterable<CanvasNode> nodes = const [],
    Iterable<CanvasEdge> edges = const [],
  }) {
    final nodeChanges = {for (final n in nodes) n.id: n};
    final edgeChanges = {for (final e in edges) e.id: e};
    if (nodeChanges.isEmpty && edgeChanges.isEmpty) {
      return this;
    }
    return _with(
      nodes: nodeChanges.isEmpty
          ? null
          : [
              for (final n in this.nodes) nodeChanges.remove(n.id) ?? n,
              ...nodeChanges.values,
            ],
      edges: edgeChanges.isEmpty
          ? null
          : [
              for (final e in this.edges) edgeChanges.remove(e.id) ?? e,
              ...edgeChanges.values,
            ],
    );
  }

  /// The board with [node] placed beneath every other node.
  CanvasDocument putNodeAtBottom(CanvasNode node) => _with(
    nodes: [
      node,
      for (final n in nodes)
        if (n.id != node.id) n,
    ],
  );

  /// The board without the nodes and edges called [ids]. An edge left with
  /// an end on a removed node goes with it.
  CanvasDocument remove(Set<String> ids) {
    if (ids.isEmpty) {
      return this;
    }
    final removedNodes = {
      for (final n in nodes)
        if (ids.contains(n.id)) n.id,
    };
    return _with(
      nodes: [
        for (final n in nodes)
          if (!removedNodes.contains(n.id)) n,
      ],
      edges: [
        for (final e in edges)
          if (!ids.contains(e.id) && !removedNodes.any(e.touches)) e,
      ],
    );
  }

  /// The board with the nodes called [ids] moved in the stacking order:
  /// all the way to the top or bottom, or one step past the nearest node
  /// that is not being moved.
  CanvasDocument reorder(Set<String> ids, CanvasReorder move) {
    final picked = [
      for (final n in nodes)
        if (ids.contains(n.id)) n,
    ];
    if (picked.isEmpty || picked.length == nodes.length) {
      return this;
    }
    final rest = [
      for (final n in nodes)
        if (!ids.contains(n.id)) n,
    ];
    switch (move) {
      case CanvasReorder.toFront:
        return _with(nodes: [...rest, ...picked]);
      case CanvasReorder.toBack:
        return _with(nodes: [...picked, ...rest]);
      case CanvasReorder.forward:
        // One past the first unpicked node above the highest picked one.
        final top = nodes.lastIndexWhere((n) => ids.contains(n.id));
        final above = nodes.sublist(top + 1);
        if (above.isEmpty) {
          return this;
        }
        final at = rest.indexOf(above.first) + 1;
        return _with(
          nodes: [...rest.sublist(0, at), ...picked, ...rest.sublist(at)],
        );
      case CanvasReorder.backward:
        final bottom = nodes.indexWhere((n) => ids.contains(n.id));
        if (bottom == 0) {
          return this;
        }
        final at = rest.indexOf(nodes[bottom - 1]);
        return _with(
          nodes: [...rest.sublist(0, at), ...picked, ...rest.sublist(at)],
        );
    }
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CanvasDocument &&
          const ListEquality<CanvasNode>().equals(nodes, other.nodes) &&
          const ListEquality<CanvasEdge>().equals(edges, other.edges) &&
          const DeepCollectionEquality().equals(extra, other.extra);

  @override
  int get hashCode => Object.hash(
    const ListEquality<CanvasNode>().hash(nodes),
    const ListEquality<CanvasEdge>().hash(edges),
    const DeepCollectionEquality().hash(extra),
  );
}

/// A move in the stacking order.
enum CanvasReorder {
  /// Above every other node.
  toFront,

  /// One step up.
  forward,

  /// One step down.
  backward,

  /// Beneath every other node.
  toBack,
}
