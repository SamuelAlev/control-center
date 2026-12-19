import 'dart:async';
import 'dart:math' as math;

import 'package:cc_domain/features/documents/domain/canvas/canvas_document.dart';
import 'package:cc_domain/features/documents/domain/canvas/canvas_edge.dart';
import 'package:cc_domain/features/documents/domain/canvas/canvas_geometry.dart';
import 'package:cc_domain/features/documents/domain/canvas/canvas_hit_test.dart';
import 'package:cc_domain/features/documents/domain/canvas/canvas_node.dart';
import 'package:cc_domain/features/documents/domain/canvas/canvas_shape_geometry.dart';
import 'package:cc_domain/features/documents/domain/canvas/canvas_stroke.dart';
import 'package:cc_domain/features/documents/domain/canvas/canvas_style.dart';
import 'package:cc_domain/features/documents/domain/canvas/canvas_transform.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_board.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_board_media.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_board_text.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_media_tools.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_select_tool.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_tool.dart';
import 'package:flutter/services.dart';

/// The tool object for [kind] on [board].
CanvasTool canvasToolFor(CanvasToolKind kind, CanvasBoard board) =>
    switch (kind) {
      CanvasToolKind.select => CanvasSelectTool(board),
      CanvasToolKind.hand => CanvasHandTool(board),
      CanvasToolKind.pen => CanvasPenTool(board),
      CanvasToolKind.eraser => CanvasEraserTool(board),
      CanvasToolKind.arrow => CanvasEdgeTool(board, arrow: true),
      CanvasToolKind.line => CanvasEdgeTool(board, arrow: false),
      CanvasToolKind.text => CanvasTextTool(board),
      CanvasToolKind.rectangle => CanvasShapeTool(board, CanvasShape.rectangle),
      CanvasToolKind.ellipse => CanvasShapeTool(board, CanvasShape.ellipse),
      CanvasToolKind.diamond => CanvasShapeTool(board, CanvasShape.diamond),
      CanvasToolKind.frame => CanvasShapeTool(board, null),
      CanvasToolKind.laser => CanvasLaserTool(board),
      CanvasToolKind.fill => CanvasFillTool(board),
      CanvasToolKind.embed => CanvasEmbedTool(board),
    };

/// How far the pointer travels, in screen pixels, before a press is a drag.
const double canvasDragSlop = 3;

/// What an edge end let go at [at] holds on to: the node there, on the side
/// whose middle the pointer is near, or nothing.
///
/// A node is taken when the pointer is on its outline or anywhere inside
/// it; a group only on its frame, so a large group does not capture every
/// edge drawn within it. [not] is the node at the edge's other end, which
/// an edge cannot also end on.
CanvasEdgeEnd canvasEndAt(CanvasBoard board, CanvasPoint at, {String? not}) {
  final document = board.document;
  final reach = 8 / board.view.zoom;
  CanvasNode? onOutline;
  CanvasNode? around;
  for (final node in document.nodes.reversed) {
    if (node is CanvasStrokeNode || node.id == not) {
      continue;
    }
    final shape = outlineShapeOf(node);
    final near = distanceToOutline(shape, node.rect, at) <= reach;
    if (near) {
      onOutline = node;
      break;
    }
    if (node is! CanvasGroupNode &&
        shapeContains(shape, node.rect, at) &&
        (around == null || node.rect.area < around.rect.area)) {
      around = node;
    }
  }
  final node = onOutline ?? around;
  if (node == null) {
    return CanvasFreeEnd(at);
  }
  CanvasSide? side;
  var nearest = 14 / board.view.zoom;
  for (final candidate in CanvasSide.values) {
    final d = sideMidpoint(node.rect, candidate).distanceTo(at);
    if (d <= nearest) {
      nearest = d;
      side = candidate;
    }
  }
  return CanvasAttachedEnd(node.id, side: side);
}

/// Where [end] is on the board, for constraining the other end against it.
CanvasPoint? canvasEndPoint(CanvasDocument document, CanvasEdgeEnd end) =>
    switch (end) {
      CanvasFreeEnd(:final point) => point,
      CanvasAttachedEnd(:final nodeId) => document.node(nodeId)?.rect.center,
    };

/// Pans the board.
class CanvasHandTool extends CanvasTool {
  /// Creates a [CanvasHandTool].
  CanvasHandTool(super.board);

  Offset? _last;
  double _travelled = 0;

  @override
  MouseCursor get cursor =>
      _last == null ? SystemMouseCursors.grab : SystemMouseCursors.grabbing;

  @override
  void down(CanvasPointer e) {
    _last = e.screen;
    _travelled = 0;
    board.touch();
  }

  @override
  void move(CanvasPointer e) {
    final last = _last;
    if (last != null) {
      _travelled += (e.screen - last).distance;
      board.view = board.view.pan(e.screen - last);
      _last = e.screen;
    }
  }

  @override
  void up(CanvasPointer e) {
    // A click that went nowhere, on a page, a video or a PDF: show it. This
    // is how someone who may only read the board opens one.
    final clicked = _last != null && _travelled < 4;
    cancel();
    if (clicked) {
      final hit = board
          .tester(selected: const {})
          .hitAt(e.board, includeLocked: true);
      final node = hit == null ? null : board.document.node(hit.id);
      if (node != null && board.onLiveContent(node, e.board)) {
        board.showLive(node.id);
      }
    }
  }

  @override
  void cancel() {
    _last = null;
    board.touch();
  }
}

/// Draws a text node's shape, or a group's frame for a null shape.
class CanvasShapeTool extends CanvasTool {
  /// Creates a [CanvasShapeTool].
  CanvasShapeTool(super.board, this.shape);

  /// The outline to draw, or null for a group.
  final CanvasShape? shape;

  CanvasPoint? _origin;
  CanvasDocument? _start;
  String? _id;

  CanvasNode _node(String id, CanvasRect rect) {
    final shape = this.shape;
    if (shape == null) {
      return CanvasGroupNode(id: id, rect: rect, color: board.colorDefault);
    }
    return CanvasTextNode(
      id: id,
      rect: rect,
      color: board.colorDefault,
      // A drawn shape's label sits in its middle; a card's text starts at
      // its top-left, which is the format's own default.
      style: board.nodeDefaults.copyWith(
        shape: shape,
        textAlign: CanvasTextAlign.center,
        verticalAlign: CanvasVerticalAlign.middle,
      ),
    );
  }

  CanvasDocument _put(CanvasDocument document, CanvasNode node) =>
      node is CanvasGroupNode
      ? document.putNodeAtBottom(node)
      : document.putNode(node);

  @override
  void down(CanvasPointer e) {
    _origin = e.board;
    _start = board.document;
    _id = board.newId();
    board.begin();
  }

  @override
  void move(CanvasPointer e) {
    final origin = _origin;
    final start = _start;
    if (origin == null || start == null) {
      return;
    }
    final box = dragBox(origin, e.board, square: e.shift, fromCenter: e.alt);
    board.preview(_put(start, _node(_id!, box)));
  }

  @override
  void up(CanvasPointer e) {
    final origin = _origin;
    final start = _start;
    final id = _id;
    _origin = null;
    _start = null;
    if (origin == null || start == null || id == null) {
      return;
    }
    final drawn = board.document.node(id);
    if (drawn == null ||
        math.max(drawn.rect.width, drawn.rect.height) * board.view.zoom < 6) {
      // A click, not a drag: a shape of a usual size around the click.
      final size = shape == null
          ? const CanvasPoint(320, 200)
          : const CanvasPoint(140, 80);
      board.preview(
        _put(
          start,
          _node(
            id,
            CanvasRect(
              origin.x - size.x / 2,
              origin.y - size.y / 2,
              size.x,
              size.y,
            ),
          ),
        ),
      );
    }
    board
      ..end()
      ..toolDone()
      ..select(board.toolLocked ? const {} : {id});
  }

  @override
  void cancel() {
    _origin = null;
    _start = null;
    board.abort();
  }
}

/// Draws an edge between two places, attaching each end to what it is on.
class CanvasEdgeTool extends CanvasTool {
  /// Creates a [CanvasEdgeTool].
  CanvasEdgeTool(super.board, {required this.arrow});

  /// Whether the edge gets the default arrowheads, or none.
  final bool arrow;

  CanvasDocument? _start;
  CanvasEdgeEnd? _from;
  String? _id;

  @override
  void hover(CanvasPointer e) {
    final end = e.ctrl ? null : canvasEndAt(board, e.board);
    final target = end is CanvasAttachedEnd ? end.nodeId : null;
    if (target != board.bindTargetId) {
      board
        ..bindTargetId = target
        ..touch();
    }
  }

  @override
  void down(CanvasPointer e) {
    _start = board.document;
    _from = e.ctrl ? CanvasFreeEnd(e.board) : canvasEndAt(board, e.board);
    _id = board.newId();
    board.begin();
  }

  @override
  void move(CanvasPointer e) {
    final start = _start;
    final from = _from;
    if (start == null || from == null) {
      return;
    }
    final not = from is CanvasAttachedEnd ? from.nodeId : null;
    var to = e.ctrl
        ? CanvasFreeEnd(e.board)
        : canvasEndAt(board, e.board, not: not);
    if (to is CanvasFreeEnd && e.shift) {
      final origin = canvasEndPoint(start, from);
      if (origin != null) {
        to = CanvasFreeEnd(snapAngle(origin, e.board));
      }
    }
    board
      ..bindTargetId = to is CanvasAttachedEnd ? to.nodeId : null
      ..preview(
        start.putEdge(
          CanvasEdge(
            id: _id!,
            from: from,
            to: to,
            fromHead: arrow ? board.fromHeadDefault : CanvasArrowhead.none,
            toHead: arrow ? board.toHeadDefault : CanvasArrowhead.none,
            color: board.colorDefault,
            style: board.edgeDefaults,
          ),
        ),
      );
  }

  @override
  void up(CanvasPointer e) {
    final id = _id;
    _start = null;
    _from = null;
    board.bindTargetId = null;
    final edge = id == null ? null : board.document.edge(id);
    final path = edge == null ? null : board.pathOf(edge);
    if (edge == null || path == null || path.length * board.view.zoom < 8) {
      // Too short to be meant.
      board.abort();
      return;
    }
    board
      ..end()
      ..toolDone()
      ..select(board.toolLocked ? const {} : {edge.id});
  }

  @override
  void cancel() {
    _start = null;
    _from = null;
    board
      ..bindTargetId = null
      ..abort();
  }
}

/// Draws freehand. The pen stays in hand: one stroke is rarely the last.
class CanvasPenTool extends CanvasTool {
  /// Creates a [CanvasPenTool].
  CanvasPenTool(super.board);

  CanvasDocument? _start;
  String? _id;
  final _points = <CanvasPoint>[];

  CanvasStrokeNode _stroke(List<CanvasPoint> points) =>
      CanvasStrokeNode.through(
        id: _id!,
        absolute: points,
        color: board.colorDefault,
        style: CanvasNodeStyle(
          strokeWidth: board.nodeDefaults.strokeWidth,
          strokeStyle: board.nodeDefaults.strokeStyle,
          opacity: board.nodeDefaults.opacity,
        ),
      );

  @override
  void down(CanvasPointer e) {
    _start = board.document;
    _id = board.newId();
    _points
      ..clear()
      ..add(e.board);
    board
      ..begin()
      ..preview(_start!.putNode(_stroke(_points)));
  }

  @override
  void move(CanvasPointer e) {
    final start = _start;
    if (start == null ||
        _points.last.distanceTo(e.board) * board.view.zoom < 1) {
      return;
    }
    _points.add(e.board);
    board.preview(start.putNode(_stroke(_points)));
  }

  @override
  void up(CanvasPointer e) {
    final start = _start;
    _start = null;
    if (start == null) {
      return;
    }
    // Tighter when zoomed in, where a pixel of hand tremor is less board.
    final kept = simplifyStroke(_points, tolerance: 0.6 / board.view.zoom);
    board
      ..preview(start.putNode(_stroke(kept)))
      ..end();
  }

  @override
  void cancel() {
    _start = null;
    board.abort();
  }
}

/// Places text, or opens the text it is clicked on.
class CanvasTextTool extends CanvasTool {
  /// Creates a [CanvasTextTool].
  CanvasTextTool(super.board);

  @override
  MouseCursor get cursor => SystemMouseCursors.text;

  @override
  void up(CanvasPointer e) {
    if (board.editing != null) {
      board.commitPending();
      return;
    }
    final hit = board.tester(selected: const {}).hitAt(e.board);
    final node = hit == null || hit.isEdge ? null : board.document.node(hit.id);
    if (node is CanvasTextNode && hit!.strength == CanvasHitStrength.drawn) {
      board.editText(node.id);
    } else {
      board.createTextAt(e.board);
    }
  }
}

/// Removes what it is swept across, when it is let go.
class CanvasEraserTool extends CanvasTool {
  /// Creates a [CanvasEraserTool].
  CanvasEraserTool(super.board);

  CanvasPoint? _last;

  @override
  MouseCursor get cursor => SystemMouseCursors.none;

  void _sweep(CanvasPoint from, CanvasPoint to) {
    final tester = board.tester(selected: const {});
    final hit = tester.hitAt(to);
    final found = {
      ...tester.crossedBy(from, to),
      if (hit != null && hit.strength == CanvasHitStrength.drawn) hit.id,
    };
    if (!board.doomed.containsAll(found)) {
      board
        ..doomed = {...board.doomed, ...found}
        ..touch();
    }
  }

  @override
  void down(CanvasPointer e) {
    _last = e.board;
    _sweep(e.board, e.board);
  }

  @override
  void move(CanvasPointer e) {
    final last = _last;
    if (last != null) {
      _sweep(last, e.board);
      _last = e.board;
    }
  }

  @override
  void up(CanvasPointer e) {
    _last = null;
    final doomed = board.doomed;
    board.doomed = const {};
    if (doomed.isEmpty) {
      board.touch();
    } else {
      board.apply(board.document.remove(doomed));
    }
  }

  @override
  void cancel() {
    _last = null;
    board
      ..doomed = const {}
      ..touch();
  }
}

/// Leaves a trail that fades: for pointing at things while presenting.
class CanvasLaserTool extends CanvasTool {
  /// Creates a [CanvasLaserTool].
  CanvasLaserTool(super.board);

  /// How long a point of the trail stays.
  static const life = Duration(milliseconds: 900);

  final _clock = Stopwatch()..start();
  Timer? _fade;
  bool _down = false;

  /// The time trail points are stamped with.
  Duration get now => _clock.elapsed;

  void _tick(Timer _) {
    final cutoff = now - life;
    board.laser.removeWhere((p) => p.$2 < cutoff);
    if (board.laser.isEmpty && !_down) {
      _fade?.cancel();
      _fade = null;
    }
    board.touch();
  }

  @override
  void down(CanvasPointer e) {
    _down = true;
    board.laser.add((e.board, now));
    _fade ??= Timer.periodic(const Duration(milliseconds: 16), _tick);
  }

  @override
  void move(CanvasPointer e) {
    if (_down) {
      board.laser.add((e.board, now));
    }
  }

  @override
  void up(CanvasPointer e) => _down = false;

  @override
  void cancel() => _down = false;

  @override
  void dispose() {
    _fade?.cancel();
    board.laser.clear();
  }
}
