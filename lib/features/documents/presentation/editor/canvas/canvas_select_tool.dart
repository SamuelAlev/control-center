import 'package:cc_domain/features/documents/domain/canvas/canvas_document.dart';
import 'package:cc_domain/features/documents/domain/canvas/canvas_edge.dart';
import 'package:cc_domain/features/documents/domain/canvas/canvas_geometry.dart';
import 'package:cc_domain/features/documents/domain/canvas/canvas_groups.dart';
import 'package:cc_domain/features/documents/domain/canvas/canvas_hit_test.dart';
import 'package:cc_domain/features/documents/domain/canvas/canvas_node.dart';
import 'package:cc_domain/features/documents/domain/canvas/canvas_snap.dart';
import 'package:cc_domain/features/documents/domain/canvas/canvas_style.dart';
import 'package:cc_domain/features/documents/domain/canvas/canvas_transform.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_board.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_board_commands.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_board_media.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_board_text.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_tool.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_tools.dart';
import 'package:flutter/services.dart';

/// The handles of the selection: where they are, and which one a pointer
/// is on.
extension CanvasBoardHandles on CanvasBoard {
  /// The box whose handles resize the selection, or null when it has none:
  /// nothing resizable is selected, some of it is locked, or text is being
  /// typed.
  CanvasRect? get handleBox {
    if (tool != CanvasToolKind.select || readOnly || editing != null) {
      return null;
    }
    final nodes = selectedNodes;
    final edges = selectedEdges;
    if (nodes.any((n) => n.locked) || edges.any((e) => e.locked)) {
      return null;
    }
    // One edge alone is changed by its ends, not by a box.
    if (nodes.isEmpty && edges.length < 2) {
      return null;
    }
    final box = selectionBox;
    return box == null || (box.width < 0.5 && box.height < 0.5) ? null : box;
  }

  /// The handles shown on [box]: all eight, or only the corners when the
  /// box is too small on screen for the ones between them.
  List<CanvasHandle> handlesOf(CanvasRect box) {
    final onScreen = view.rectToScreen(box);
    return [
      for (final handle in CanvasHandle.values)
        if (handle.isCorner ||
            (handle.dx == 0 ? onScreen.width : onScreen.height) >= 36)
          handle,
    ];
  }

  /// The handle under the screen point [at].
  CanvasHandle? handleAt(Offset at, {bool touch = false}) {
    final box = handleBox;
    if (box == null) {
      return null;
    }
    final reach = touch ? 22.0 : 9.0;
    for (final handle in handlesOf(box)) {
      if ((view.toScreen(handle.on(box)) - at).distance <= reach) {
        return handle;
      }
    }
    return null;
  }

  /// The one selected edge, when its ends can be dragged.
  CanvasEdge? get endsEdge {
    if (tool != CanvasToolKind.select ||
        readOnly ||
        editing != null ||
        selection.length != 1) {
      return null;
    }
    final edge = document.edge(selection.first);
    return edge == null || edge.locked ? null : edge;
  }

  /// Which end of [endsEdge] the screen point [at] is on: true for its
  /// start, false for its end, null for neither.
  bool? edgeEndAt(Offset at, {bool touch = false}) {
    final edge = endsEdge;
    final path = edge == null ? null : pathOf(edge);
    if (path == null) {
      return null;
    }
    final reach = touch ? 22.0 : 10.0;
    if ((view.toScreen(path.end) - at).distance <= reach) {
      return false;
    }
    if ((view.toScreen(path.start) - at).distance <= reach) {
      return true;
    }
    return null;
  }
}

sealed class _Drag {}

class _Move extends _Drag {
  _Move(this.hitId);
  final String hitId;
  CanvasDocument? start;
  CanvasMoveSet? set;
  CanvasRect? box;
  List<CanvasRect> others = const [];
}

class _Marquee extends _Drag {
  _Marquee({required this.base, required this.clickId});
  final Set<String> base;
  final String? clickId;
}

class _Resize extends _Drag {
  _Resize(this.handle, this.box, this.start, this.nodeIds, this.edgeIds);
  final CanvasHandle handle;
  final CanvasRect box;
  final CanvasDocument start;
  final Set<String> nodeIds;
  final Set<String> edgeIds;
}

class _End extends _Drag {
  _End(this.edgeId, this.start, {required this.isFrom});
  final String edgeId;
  final CanvasDocument start;
  final bool isFrom;
}

/// Picks things, moves them, drags out a selection box, resizes by the
/// handles and re-attaches the ends of an edge.
class CanvasSelectTool extends CanvasTool {
  /// Creates a [CanvasSelectTool].
  CanvasSelectTool(super.board);

  _Drag? _drag;
  CanvasPointer? _down;
  bool _moved = false;
  CanvasHandle? _hoverHandle;
  MouseCursor _cursor = SystemMouseCursors.basic;
  (DateTime, Offset)? _lastClick;

  @override
  MouseCursor get cursor => _cursor;

  @override
  CanvasHandle? get handle => switch (_drag) {
    _Resize(:final handle) => handle,
    null => _hoverHandle,
    _ => null,
  };

  @override
  void hover(CanvasPointer e) {
    final handle = board.handleAt(e.screen, touch: e.touch);
    var cursor = SystemMouseCursors.basic;
    String? over;
    if (handle == null) {
      if (board.edgeEndAt(e.screen) != null) {
        cursor = SystemMouseCursors.move;
      } else {
        final hit = board.tester().hitAt(e.board);
        if (hit != null && hit.strength != CanvasHitStrength.hollow) {
          cursor = SystemMouseCursors.move;
        }
        // What a click here would pick: the thing hit, the outline the
        // pointer is inside, or a locked thing (picked to unlock it).
        over =
            hit?.id ?? board.tester().hitAt(e.board, includeLocked: true)?.id;
      }
    }
    board.hoverOver(board.editing == null ? over : null);
    if (handle != _hoverHandle || cursor != _cursor) {
      _hoverHandle = handle;
      _cursor = cursor;
      board.touch();
    }
  }

  @override
  void down(CanvasPointer e) {
    board.hoverId = null;
    _down = e;
    _moved = false;
    final handle = board.handleAt(e.screen, touch: e.touch);
    final box = board.handleBox;
    if (handle != null && box != null) {
      final nodes = board.selectedNodes;
      final single = nodes.length == 1 && board.selectedEdges.isEmpty;
      _drag = _Resize(
        handle,
        box,
        board.document,
        // One group alone is a frame to resize; with other things it is
        // scaled together with what it holds.
        single
            ? {nodes.single.id}
            : CanvasGroups.withContents(board.document, {
                for (final node in nodes) node.id,
              }),
        {for (final edge in board.selectedEdges) edge.id},
      );
      return;
    }
    final isFrom = board.edgeEndAt(e.screen, touch: e.touch);
    if (isFrom != null) {
      _drag = _End(board.endsEdge!.id, board.document, isFrom: isFrom);
      return;
    }
    final hit = board.tester().hitAt(e.board);
    if (hit == null || hit.strength == CanvasHitStrength.hollow) {
      // Nothing to drag here: a press starts a selection box. Let go
      // without moving, it picks the outline it was inside, or a locked
      // thing, which can be picked (to unlock it) but never dragged.
      final clickId =
          hit?.id ?? board.tester().hitAt(e.board, includeLocked: true)?.id;
      _drag = _Marquee(
        base: e.shift ? board.selection : const {},
        clickId: clickId,
      );
      return;
    }
    if (e.shift) {
      final next = {...board.selection};
      if (!next.remove(hit.id)) {
        next.add(hit.id);
      }
      board.select(next);
      _drag = null;
      return;
    }
    if (!board.selection.contains(hit.id)) {
      board.select({hit.id});
    }
    _drag = _Move(hit.id);
  }

  void _startMove(_Move drag, CanvasPointer e) {
    board.begin();
    if (e.alt) {
      // Alt drags a copy away and leaves the original where it is.
      final (copied, ids) = canvasDuplicate(
        board,
        board.document,
        board.selection,
      );
      board.preview(copied, select: ids);
    }
    final start = board.document;
    final set = CanvasGroups.moveSet(start, {
      for (final node in board.selectedNodes)
        if (!node.locked) node.id,
      for (final edge in board.selectedEdges)
        if (!edge.locked) edge.id,
    });
    final visible = board.view.visible(board.size);
    drag
      ..start = start
      ..set = set
      ..box = CanvasRect.unionAll([
        for (final node in start.nodes)
          if (set.nodeIds.contains(node.id)) node.rect,
      ])
      ..others = [
        for (final node in start.nodes)
          if (!set.nodeIds.contains(node.id) && node.rect.overlaps(visible))
            node.rect,
      ].take(200).toList();
  }

  void _move(_Move drag, CanvasPointer e) {
    final start = drag.start;
    final set = drag.set;
    if (start == null || set == null) {
      return;
    }
    var dx = e.board.x - _down!.board.x;
    var dy = e.board.y - _down!.board.y;
    if (e.shift) {
      // Along one axis only.
      if (dx.abs() >= dy.abs()) {
        dy = 0;
      } else {
        dx = 0;
      }
    }
    final box = drag.box;
    var guides = const <CanvasSnapGuide>[];
    if (!e.ctrl && box != null) {
      final snap = snapToBoxes(
        box.translate(dx, dy),
        drag.others,
        threshold: 6 / board.view.zoom,
      );
      dx += snap.dx;
      dy += snap.dy;
      guides = snap.guides;
    }
    board
      ..guides = guides
      ..preview(CanvasGroups.translate(start, set, dx, dy));
  }

  void _resize(_Resize drag, CanvasPointer e) {
    final delta = e.board - _down!.board;
    final start = drag.start;
    if (drag.nodeIds.length == 1 && drag.edgeIds.isEmpty) {
      final node = start.node(drag.nodeIds.single);
      if (node == null) {
        return;
      }
      final bare =
          node is CanvasTextNode && node.style.shape == CanvasShape.none;
      final next = resizeRect(
        node.rect,
        drag.handle,
        delta,
        // A picture keeps its proportions unless Shift lets go of them;
        // everything else is the other way round.
        keepAspect: e.shift != (node is CanvasFileNode),
        fromCenter: e.alt,
        minSize: bare ? 16 : canvasMinSize,
      );
      var resized = node.resizeTo(next);
      if (resized is CanvasTextNode) {
        // Text is never cut by its own box: bare text takes the height its
        // new width wraps to, and a shape stays tall enough for its label.
        final fitted = board.fitText(resized, keepWidth: true);
        resized = drag.handle.dy < 0
            ? fitted.translate(0, next.bottom - fitted.rect.bottom)
            : fitted;
      }
      board.preview(start.putNode(resized));
      return;
    }
    final to = resizeRect(
      drag.box,
      drag.handle,
      delta,
      keepAspect: e.shift,
      fromCenter: e.alt,
      minSize: 8,
    );
    final scaled = resizeSelection(
      start,
      nodeIds: drag.nodeIds,
      edgeIds: drag.edgeIds,
      from: drag.box,
      to: to,
    );
    board.preview(
      scaled.putAll(
        nodes: [
          for (final node in scaled.nodes)
            if (node is CanvasTextNode && drag.nodeIds.contains(node.id))
              board.fitText(node, keepWidth: true),
        ],
      ),
    );
  }

  void _dragEnd(_End drag, CanvasPointer e) {
    final edge = drag.start.edge(drag.edgeId);
    if (edge == null) {
      return;
    }
    final other = drag.isFrom ? edge.to : edge.from;
    var end = e.ctrl
        ? CanvasFreeEnd(e.board)
        : canvasEndAt(
            board,
            e.board,
            not: other is CanvasAttachedEnd ? other.nodeId : null,
          );
    if (end is CanvasFreeEnd && e.shift) {
      final origin = canvasEndPoint(drag.start, other);
      if (origin != null) {
        end = CanvasFreeEnd(snapAngle(origin, e.board));
      }
    }
    board
      ..bindTargetId = end is CanvasAttachedEnd ? end.nodeId : null
      ..preview(
        drag.start.putEdge(
          drag.isFrom ? edge.copyWith(from: end) : edge.copyWith(to: end),
        ),
      );
  }

  @override
  void move(CanvasPointer e) {
    final down = _down;
    final drag = _drag;
    if (down == null || drag == null) {
      return;
    }
    if (!_moved) {
      if ((e.screen - down.screen).distance < canvasDragSlop) {
        return;
      }
      _moved = true;
      switch (drag) {
        case _Move():
          _startMove(drag, e);
        case _Resize() || _End():
          board.begin();
        case _Marquee():
          break;
      }
    }
    switch (drag) {
      case _Move():
        _move(drag, e);
      case _Resize():
        _resize(drag, e);
      case _End():
        _dragEnd(drag, e);
      case _Marquee(:final base):
        final box = CanvasRect.fromPoints(down.board, e.board);
        board
          ..marquee = box
          ..select({...base, ...board.tester().within(box)})
          ..touch();
    }
  }

  @override
  void up(CanvasPointer e) {
    final drag = _drag;
    final moved = _moved;
    _drag = null;
    _down = null;
    _moved = false;
    board
      ..marquee = null
      ..guides = const []
      ..bindTargetId = null;
    if (moved) {
      board
        ..end()
        ..touch();
      return;
    }
    String? clicked;
    var onDrawn = false;
    switch (drag) {
      case _Move(:final hitId):
        clicked = hitId;
        onDrawn = true;
        // A click on one of several selected things narrows to it.
        board.select({hitId});
      case _Marquee(:final base, :final clickId):
        clicked = clickId;
        board.select(clickId == null ? base : {...base, clickId});
      case _Resize() || _End() || null:
        board.touch();
        return;
    }
    final now = DateTime.now();
    final last = _lastClick;
    if (last != null &&
        now.difference(last.$1) < const Duration(milliseconds: 400) &&
        (last.$2 - e.screen).distance < 6) {
      _lastClick = null;
      _doubleClick(e, clicked, onDrawn: onDrawn);
    } else {
      _lastClick = (now, e.screen);
      // A click on a page, a player or a viewer is for it: a drag from the
      // same place moves the node, and its header band only selects it.
      final node = clicked == null ? null : board.document.node(clicked);
      // Only when it is picked alone: the box around several would lie
      // over it.
      if (node != null &&
          board.selection.length == 1 &&
          board.onLiveContent(node, e.board)) {
        _lastClick = null;
        board.showLive(node.id);
      }
    }
    board.touch();
  }

  void _doubleClick(CanvasPointer e, String? id, {required bool onDrawn}) {
    if (board.readOnly) {
      return;
    }
    final node = id == null ? null : board.document.node(id);
    if (id != null && board.document.edge(id) != null) {
      board.editText(id);
    } else if (node is CanvasLinkNode) {
      board.openLinkEditor();
    } else if (node is CanvasTextNode || (node is CanvasGroupNode && onDrawn)) {
      board.editText(node!.id);
    } else if (node == null || node is CanvasGroupNode) {
      // Bare board, or the empty inside of a group: text starts here.
      board.createTextAt(e.board);
    }
  }

  @override
  void cancel() {
    _drag = null;
    _down = null;
    _moved = false;
    board
      ..clearOverlay()
      ..abort()
      ..touch();
  }
}
