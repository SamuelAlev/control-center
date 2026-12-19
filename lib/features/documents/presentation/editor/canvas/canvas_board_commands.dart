import 'package:cc_domain/features/documents/domain/canvas/canvas_codec.dart';
import 'package:cc_domain/features/documents/domain/canvas/canvas_document.dart';
import 'package:cc_domain/features/documents/domain/canvas/canvas_edge.dart';
import 'package:cc_domain/features/documents/domain/canvas/canvas_geometry.dart';
import 'package:cc_domain/features/documents/domain/canvas/canvas_groups.dart';
import 'package:cc_domain/features/documents/domain/canvas/canvas_node.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_board.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_tool.dart';
import 'package:flutter/services.dart';

/// Where selected things are lined up to.
enum CanvasAlign {
  /// Left edges together.
  left,

  /// Middles on one vertical line.
  centerHorizontal,

  /// Right edges together.
  right,

  /// Top edges together.
  top,

  /// Middles on one horizontal line.
  centerVertical,

  /// Bottom edges together.
  bottom,
}

/// The nodes and edges called [ids] in [document], with what their groups
/// hold, as a board of their own. An end attached to a node that is left
/// behind becomes a loose end where it was.
CanvasDocument canvasExtract(
  CanvasBoard board,
  CanvasDocument document,
  Set<String> ids,
) {
  final all = CanvasGroups.withContents(document, ids);
  final nodes = [
    for (final node in document.nodes)
      if (all.contains(node.id)) node,
  ];
  final kept = {for (final node in nodes) node.id};
  bool inside(CanvasEdgeEnd end) =>
      end is! CanvasAttachedEnd || kept.contains(end.nodeId);
  final edges = <CanvasEdge>[];
  for (final edge in document.edges) {
    final picked = all.contains(edge.id);
    if (!picked && !(inside(edge.from) && inside(edge.to))) {
      continue;
    }
    if (!picked &&
        edge.from is! CanvasAttachedEnd &&
        edge.to is! CanvasAttachedEnd) {
      // A loose line that only happens to be near: not part of this.
      continue;
    }
    final path = board.pathOf(edge);
    edges.add(
      edge.copyWith(
        from: inside(edge.from) || path == null
            ? null
            : CanvasFreeEnd(path.start),
        to: inside(edge.to) || path == null ? null : CanvasFreeEnd(path.end),
      ),
    );
  }
  return CanvasDocument(nodes: nodes, edges: edges);
}

/// [document] with [piece] added to it under fresh ids, moved by ([dx],
/// [dy]), and the ids it was given.
(CanvasDocument, Set<String>) canvasMerge(
  CanvasBoard board,
  CanvasDocument document,
  CanvasDocument piece, {
  double dx = 0,
  double dy = 0,
}) {
  final ids = <String, String>{};
  String fresh(String old) {
    while (true) {
      final id = board.newId();
      if (!document.has(id) && !ids.containsValue(id)) {
        return ids[old] = id;
      }
    }
  }

  final nodes = [
    for (final node in piece.nodes)
      node.withBase(id: fresh(node.id)).translate(dx, dy),
  ];
  CanvasEdgeEnd moved(CanvasEdgeEnd end) => switch (end) {
    CanvasAttachedEnd(:final nodeId, :final side) => CanvasAttachedEnd(
      ids[nodeId] ?? nodeId,
      side: side,
    ),
    CanvasFreeEnd(:final point) => CanvasFreeEnd(point.translate(dx, dy)),
  };
  final edges = [
    for (final edge in piece.edges)
      edge.copyWith(
        id: fresh(edge.id),
        from: moved(edge.from),
        to: moved(edge.to),
      ),
  ];
  var merged = document;
  for (final node in nodes) {
    merged = node is CanvasGroupNode
        ? merged.putNodeAtBottom(node)
        : merged.putNode(node);
  }
  return (merged.putAll(edges: edges), ids.values.toSet());
}

/// [document] with a copy of what [ids] name beside the original, and the
/// ids of the copy.
(CanvasDocument, Set<String>) canvasDuplicate(
  CanvasBoard board,
  CanvasDocument document,
  Set<String> ids, {
  double dx = 0,
  double dy = 0,
}) => canvasMerge(
  board,
  document,
  canvasExtract(board, document, ids),
  dx: dx,
  dy: dy,
);

/// What the actions strip, the menus and the keyboard do to the board.
extension CanvasBoardCommands on CanvasBoard {
  /// The ids of the selection that may be changed: locked things stay.
  Set<String> get _free => {
    for (final node in selectedNodes)
      if (!node.locked) node.id,
    for (final edge in selectedEdges)
      if (!edge.locked) edge.id,
  };

  /// Selects everything that is not locked.
  void selectAll() {
    if (tool != CanvasToolKind.select) {
      switchTool(CanvasToolKind.select);
    }
    select({
      for (final node in document.nodes)
        if (!node.locked) node.id,
      for (final edge in document.edges)
        if (!edge.locked) edge.id,
    });
  }

  /// Removes the selection. A group goes as a frame: what it held stays.
  void deleteSelection() {
    final ids = _free;
    if (ids.isNotEmpty && !readOnly) {
      apply(document.remove(ids), select: const {});
    }
  }

  /// Copies the selection a little down and to the right.
  void duplicateSelection() {
    final ids = _free;
    if (ids.isEmpty || readOnly) {
      return;
    }
    final (next, copies) = canvasDuplicate(this, document, ids, dx: 16, dy: 16);
    apply(next, select: copies);
  }

  /// Moves the selection by ([dx], [dy]).
  void nudge(double dx, double dy) {
    final ids = _free;
    if (ids.isEmpty || readOnly) {
      return;
    }
    apply(
      CanvasGroups.translate(
        document,
        CanvasGroups.moveSet(document, ids),
        dx,
        dy,
      ),
    );
  }

  /// Moves the selected nodes in the stacking order.
  void reorder(CanvasReorder move) {
    if (!readOnly) {
      apply(document.reorder(_free, move));
    }
  }

  /// The selected nodes that move on their own: not the ones a selected
  /// group already carries.
  List<CanvasNode> get _units {
    final nodes = [
      for (final node in selectedNodes)
        if (!node.locked) node,
    ];
    final carried = {
      for (final node in nodes)
        if (node is CanvasGroupNode)
          for (final member in CanvasGroups.membersOf(document, node))
            member.id,
    };
    return [
      for (final node in nodes)
        if (!carried.contains(node.id)) node,
    ];
  }

  CanvasDocument _shift(
    CanvasDocument from,
    CanvasNode unit,
    double dx,
    double dy,
  ) => CanvasGroups.translate(
    from,
    CanvasGroups.moveSet(document, {unit.id}),
    dx,
    dy,
  );

  /// Lines the selected nodes up.
  void align(CanvasAlign to) {
    final units = _units;
    final box = CanvasRect.unionAll([for (final unit in units) unit.rect]);
    if (units.length < 2 || box == null || readOnly) {
      return;
    }
    var next = document;
    for (final unit in units) {
      final r = unit.rect;
      final (dx, dy) = switch (to) {
        CanvasAlign.left => (box.left - r.left, 0.0),
        CanvasAlign.centerHorizontal => (box.center.x - r.center.x, 0.0),
        CanvasAlign.right => (box.right - r.right, 0.0),
        CanvasAlign.top => (0.0, box.top - r.top),
        CanvasAlign.centerVertical => (0.0, box.center.y - r.center.y),
        CanvasAlign.bottom => (0.0, box.bottom - r.bottom),
      };
      next = _shift(next, unit, dx, dy);
    }
    apply(next);
  }

  /// Spaces the selected nodes evenly between the outermost two.
  void distribute({required bool horizontal}) {
    final units = _units;
    if (units.length < 3 || readOnly) {
      return;
    }
    double start(CanvasNode n) => horizontal ? n.rect.left : n.rect.top;
    double extent(CanvasNode n) => horizontal ? n.rect.width : n.rect.height;
    units.sort((a, b) => start(a).compareTo(start(b)));
    final span = start(units.last) + extent(units.last) - start(units.first);
    final gap =
        (span - units.fold(0.0, (sum, n) => sum + extent(n))) /
        (units.length - 1);
    var at = start(units.first);
    var next = document;
    for (final unit in units) {
      final by = at - start(unit);
      next = _shift(next, unit, horizontal ? by : 0, horizontal ? 0 : by);
      at += extent(unit) + gap;
    }
    apply(next);
  }

  /// Whether there is a group to take apart: one is selected, or something
  /// selected is inside one.
  bool get canUngroup => _groupsOfSelection.isNotEmpty;

  Set<String> get _groupsOfSelection => {
    for (final node in selectedNodes)
      if (node is CanvasGroupNode)
        node.id
      else
        ?CanvasGroups.containing(document, node.rect)?.id,
  };

  /// Draws a group around the selection. What a group holds is whatever
  /// lies inside its frame, so this is all grouping takes.
  void group() {
    final ids = _free;
    final box = CanvasRect.unionAll([
      for (final node in selectedNodes)
        if (ids.contains(node.id)) node.rect,
      for (final edge in selectedEdges)
        if (ids.contains(edge.id)) ?pathOf(edge)?.bounds,
    ]);
    if (box == null || ids.length < 2 || readOnly) {
      return;
    }
    final id = newId();
    apply(
      document.putNodeAtBottom(
        CanvasGroupNode(id: id, rect: box.inflate(canvasGroupPadding)),
      ),
      select: {id},
    );
  }

  /// Takes away the frames of the groups the selection is or is in.
  void ungroup() {
    final groups = _groupsOfSelection;
    if (groups.isEmpty || readOnly) {
      return;
    }
    final freed = {
      for (final id in groups)
        if (document.node(id) case final CanvasGroupNode group)
          for (final member in CanvasGroups.membersOf(document, group))
            member.id,
    };
    apply(document.remove(groups), select: freed.difference(groups));
  }

  /// Locks the selection, or unlocks it when all of it is locked.
  void toggleLock() {
    if (!hasSelection || readOnly) {
      return;
    }
    final lock = !selectionLocked;
    apply(
      document.putAll(
        nodes: [for (final node in selectedNodes) node.withBase(locked: lock)],
        edges: [for (final edge in selectedEdges) edge.copyWith(locked: lock)],
      ),
    );
  }

  /// Puts the selection on the clipboard as a JSON Canvas file, which
  /// pastes into this board, another one, or another JSON Canvas app.
  Future<void> copySelection() async {
    if (!hasSelection) {
      return;
    }
    await Clipboard.setData(
      ClipboardData(
        text: CanvasCodec.encode(canvasExtract(this, document, selection)),
      ),
    );
  }

  /// Copies the selection and removes it.
  Future<void> cutSelection() async {
    await copySelection();
    deleteSelection();
  }

  /// Where something new lands: under the pointer when it is over the
  /// board, in the middle of the view otherwise.
  CanvasPoint get dropPoint {
    final pointer = pointerScreen;
    return view.toBoard(
      pointer != null && (Offset.zero & size).contains(pointer)
          ? pointer
          : size.center(Offset.zero),
    );
  }

  /// Pastes what is on the clipboard: a piece of a board, an address as a
  /// link, or anything else as text.
  Future<void> paste() async {
    if (readOnly) {
      return;
    }
    final text = (await Clipboard.getData(Clipboard.kTextPlain))?.text;
    if (text == null || text.trim().isEmpty) {
      return;
    }
    final at = dropPoint;
    final parsed = text.trimLeft().startsWith('{')
        ? CanvasCodec.parse(text)
        : null;
    if (parsed != null && parsed.isCanvas && !parsed.document.isEmpty) {
      final piece = parsed.document;
      final centre = piece.bounds?.center ?? CanvasPoint.zero;
      final (next, ids) = canvasMerge(
        this,
        document,
        piece,
        dx: at.x - centre.x,
        dy: at.y - centre.y,
      );
      switchTool(CanvasToolKind.select);
      apply(next, select: ids);
      return;
    }
    final id = newId();
    final uri = Uri.tryParse(text.trim());
    final CanvasNode node;
    if (uri != null && (uri.isScheme('http') || uri.isScheme('https'))) {
      node = CanvasLinkNode(
        id: id,
        rect: CanvasRect(at.x - 160, at.y - 40, 320, 80),
        url: text.trim(),
      );
    } else {
      node = CanvasTextNode(
        id: id,
        rect: CanvasRect(at.x - 130, at.y - 40, 260, 80),
        text: text.length > 20000 ? text.substring(0, 20000) : text,
      );
    }
    switchTool(CanvasToolKind.select);
    apply(document.putNode(node), select: {id});
  }

  // ── Find ────────────────────────────────────────────────────────────────

  /// Opens the find bar.
  void openFind() {
    isFindOpen = true;
    touch();
  }

  /// Closes the find bar.
  void closeFind() {
    isFindOpen = false;
    findQuery = '';
    findResults = const [];
    findIndex = 0;
    touch();
  }

  /// Looks for [query] in the text of every node and edge.
  void updateFindQuery(String query) {
    final needle = query.trim().toLowerCase();
    if (needle == findQuery) {
      return;
    }
    findQuery = needle;
    findIndex = 0;
    bool holds(String? text) =>
        text != null && text.toLowerCase().contains(needle);
    findResults = needle.isEmpty
        ? const []
        : [
            for (final node in document.nodes)
              if (switch (node) {
                CanvasTextNode(:final text) => holds(text),
                CanvasGroupNode(:final label) => holds(label),
                CanvasLinkNode(:final url) => holds(url),
                CanvasFileNode() || CanvasStrokeNode() => false,
              })
                node.id,
            for (final edge in document.edges)
              if (holds(edge.label)) edge.id,
          ];
    _showFound();
  }

  /// Goes to the next or the previous thing found.
  void findStep({required bool forward}) {
    if (findResults.isEmpty) {
      return;
    }
    findIndex = (findIndex + (forward ? 1 : -1)) % findResults.length;
    _showFound();
  }

  void _showFound() {
    if (findResults.isEmpty) {
      touch();
      return;
    }
    final id = findResults[findIndex.clamp(0, findResults.length - 1)];
    select({id});
    final box = selectionBox;
    if (box != null) {
      reveal(box.inflate(40));
    }
    touch();
  }

  // ── Links ───────────────────────────────────────────────────────────────

  /// The one selected link node, which the link bar shows.
  CanvasLinkNode? get selectedLink {
    final nodes = selectedNodes;
    return selection.length == 1 && nodes.length == 1
        ? switch (nodes.single) {
            final CanvasLinkNode link => link,
            _ => null,
          }
        : null;
  }

  /// Opens the link bar on the selected link, or first makes a link node
  /// to fill in when none is selected.
  void openLinkEditor() {
    if (readOnly) {
      return;
    }
    if (selectedLink == null) {
      final at = dropPoint;
      final id = newId();
      switchTool(CanvasToolKind.select);
      apply(
        document.putNode(
          CanvasLinkNode(
            id: id,
            rect: CanvasRect(at.x - 160, at.y - 40, 320, 80),
            url: 'https://',
          ),
        ),
        select: {id},
      );
    }
    isLinkEditorOpen = true;
    touch();
  }

  /// Closes the link bar.
  void closeLinkEditor() {
    isLinkEditorOpen = false;
    touch();
  }

  /// Points the selected link node at [url].
  void setLink(String url) {
    final link = selectedLink;
    if (link != null && url.trim().isNotEmpty && !link.locked) {
      apply(document.putNode(link.withUrl(url.trim())));
    }
    closeLinkEditor();
  }
}
