import 'package:cc_domain/features/documents/domain/canvas/canvas_edge.dart';
import 'package:cc_domain/features/documents/domain/canvas/canvas_node.dart';
import 'package:cc_domain/features/documents/domain/canvas/canvas_style.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_board.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_board_media.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_board_text.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_tool.dart';
import 'package:flutter/foundation.dart' show immutable;

/// One change the style panel makes. A field left null is left alone.
@immutable
class CanvasStyleChange {
  /// Creates a [CanvasStyleChange].
  const CanvasStyleChange({
    this.color,
    this.clearColor = false,
    this.background,
    this.clearBackground = false,
    this.strokeWidth,
    this.strokeStyle,
    this.corners,
    this.opacity,
    this.fontSize,
    this.font,
    this.textAlign,
    this.verticalAlign,
    this.path,
    this.fromHead,
    this.toHead,
  });

  /// The outline and text colour.
  final CanvasColor? color;

  /// Back to the board's ink.
  final bool clearColor;

  /// The fill.
  final CanvasColor? background;

  /// No fill.
  final bool clearBackground;

  /// Outline or line width.
  final double? strokeWidth;

  /// Whole, dashed or dotted.
  final CanvasStrokeStyle? strokeStyle;

  /// Round or sharp corners.
  final CanvasCorners? corners;

  /// How see-through.
  final double? opacity;

  /// Text size.
  final double? fontSize;

  /// Text font.
  final CanvasFont? font;

  /// Where text sits across.
  final CanvasTextAlign? textAlign;

  /// Where text sits down.
  final CanvasVerticalAlign? verticalAlign;

  /// The route an edge takes.
  final CanvasEdgePathKind? path;

  /// How an edge starts.
  final CanvasArrowhead? fromHead;

  /// How an edge ends.
  final CanvasArrowhead? toHead;
}

/// What the style panel shows: the style the selection shares, or the style
/// the tool in hand will draw with. A value the selection does not agree on
/// is null.
@immutable
class CanvasStyleSubject {
  const CanvasStyleSubject._({
    required this.locked,
    required this.hasFill,
    required this.hasStrokes,
    required this.hasCorners,
    required this.hasEdges,
    required this.hasHeads,
    required this.hasText,
    required this.fullText,
    required this.hasNodes,
    this.fillOnly = false,
    required this.color,
    required this.colorKnown,
    required this.background,
    required this.backgroundKnown,
    required this.strokeWidth,
    required this.strokeStyle,
    required this.corners,
    required this.opacity,
    required this.fontSize,
    required this.font,
    required this.textAlign,
    required this.verticalAlign,
    required this.path,
    required this.fromHead,
    required this.toHead,
  });

  /// Whether all of it is locked: shown, not changeable.
  final bool locked;

  /// Whether a fill applies: there is an outlined shape.
  final bool hasFill;

  /// Whether line width and pattern apply.
  final bool hasStrokes;

  /// Whether corners apply: there is a box.
  final bool hasCorners;

  /// Whether an edge's route applies.
  final bool hasEdges;

  /// Whether an edge's ends apply.
  final bool hasHeads;

  /// Whether text size applies.
  final bool hasText;

  /// Whether font and alignment apply too: there is a text node, not only
  /// an edge's label.
  final bool fullText;

  /// Whether nodes are selected, which can be reordered.
  final bool hasNodes;

  /// Whether the fill colour is all there is to set: the bucket is in hand.
  final bool fillOnly;

  /// The shared colour; null is the board's ink when [colorKnown].
  final CanvasColor? color;

  /// Whether [color] is agreed on.
  final bool colorKnown;

  /// The shared fill; null is no fill when [backgroundKnown].
  final CanvasColor? background;

  /// Whether [background] is agreed on.
  final bool backgroundKnown;

  /// Shared line width.
  final double? strokeWidth;

  /// Shared line pattern.
  final CanvasStrokeStyle? strokeStyle;

  /// Shared corners.
  final CanvasCorners? corners;

  /// Shared opacity.
  final double? opacity;

  /// Shared text size.
  final double? fontSize;

  /// Shared font.
  final CanvasFont? font;

  /// Shared alignment across.
  final CanvasTextAlign? textAlign;

  /// Shared alignment down.
  final CanvasVerticalAlign? verticalAlign;

  /// Shared edge route.
  final CanvasEdgePathKind? path;

  /// Shared edge start.
  final CanvasArrowhead? fromHead;

  /// Shared edge end.
  final CanvasArrowhead? toHead;

  static T? _shared<T>(Iterable<T> values) {
    T? first;
    var any = false;
    for (final value in values) {
      if (!any) {
        first = value;
        any = true;
      } else if (value != first) {
        return null;
      }
    }
    return first;
  }

  static bool _agree<T>(Iterable<T> values) => values.toSet().length <= 1;

  /// What the panel shows for [board], or null when it has nothing to show.
  static CanvasStyleSubject? of(CanvasBoard board) {
    final nodes = board.selectedNodes;
    final edges = board.selectedEdges;
    if (nodes.isEmpty && edges.isEmpty) {
      return board.isCreationTool ? _ofTool(board) : null;
    }
    final texts = nodes.whereType<CanvasTextNode>().toList();
    final shapes = [
      for (final node in texts)
        if (node.style.shape != CanvasShape.none) node,
    ];
    final stroked = [...shapes, ...nodes.whereType<CanvasStrokeNode>()];
    final fillable = nodes.where(canvasTakesFill).toList();
    final colors = [
      for (final node in nodes) node.color,
      for (final edge in edges) edge.color,
    ];
    final backgrounds = [for (final node in fillable) node.style.background];
    // An empty box has no text to style until something is typed in it.
    final editingId = board.editing?.id;
    final worded = texts.any(
      (n) =>
          n.style.shape == CanvasShape.none ||
          n.text.trim().isNotEmpty ||
          n.id == editingId,
    );
    return CanvasStyleSubject._(
      locked: board.selectionLocked,
      hasFill: fillable.isNotEmpty,
      hasStrokes: stroked.isNotEmpty || edges.isNotEmpty,
      hasCorners: shapes.any((n) => n.style.shape == CanvasShape.rectangle),
      hasEdges: edges.isNotEmpty,
      hasHeads: edges.isNotEmpty,
      hasText: worded || edges.any((e) => e.hasLabel || e.id == editingId),
      fullText: worded,
      hasNodes: nodes.isNotEmpty,
      color: _shared<CanvasColor?>(colors),
      colorKnown: _agree(colors),
      background: _shared<CanvasColor?>(backgrounds),
      backgroundKnown: _agree(backgrounds),
      strokeWidth: _shared([
        for (final node in stroked) node.style.strokeWidth,
        for (final edge in edges) edge.style.strokeWidth,
      ]),
      strokeStyle: _shared([
        for (final node in stroked) node.style.strokeStyle,
        for (final edge in edges) edge.style.strokeStyle,
      ]),
      corners: _shared([for (final node in shapes) node.style.corners]),
      opacity: _shared([
        for (final node in nodes) node.style.opacity,
        for (final edge in edges) edge.style.opacity,
      ]),
      fontSize: _shared([
        for (final node in texts) node.style.fontSize,
        for (final edge in edges)
          if (edge.hasLabel) edge.style.fontSize,
      ]),
      font: _shared([for (final node in texts) node.style.font]),
      textAlign: _shared([for (final node in texts) node.style.textAlign]),
      verticalAlign: _shared([
        for (final node in texts) node.style.verticalAlign,
      ]),
      path: _shared([for (final edge in edges) edge.style.path]),
      fromHead: _shared([for (final edge in edges) edge.fromHead]),
      toHead: _shared([for (final edge in edges) edge.toHead]),
    );
  }

  static CanvasStyleSubject _ofTool(CanvasBoard board) {
    final tool = board.tool;
    final node = board.nodeDefaults;
    final edge = board.edgeDefaults;
    final isShape =
        tool == CanvasToolKind.rectangle ||
        tool == CanvasToolKind.ellipse ||
        tool == CanvasToolKind.diamond;
    final isEdge = tool == CanvasToolKind.arrow || tool == CanvasToolKind.line;
    final isText = tool == CanvasToolKind.text;
    final isFill = tool == CanvasToolKind.fill;
    return CanvasStyleSubject._(
      locked: false,
      hasFill: isShape || isFill,
      fillOnly: isFill,
      hasStrokes: isShape || isEdge || tool == CanvasToolKind.pen,
      hasCorners: tool == CanvasToolKind.rectangle,
      hasEdges: isEdge,
      hasHeads: tool == CanvasToolKind.arrow,
      hasText: isText,
      fullText: isText,
      hasNodes: false,
      color: board.colorDefault,
      colorKnown: true,
      background: isFill ? board.bucketColor : node.background,
      backgroundKnown: true,
      strokeWidth: isEdge ? edge.strokeWidth : node.strokeWidth,
      strokeStyle: isEdge ? edge.strokeStyle : node.strokeStyle,
      corners: node.corners,
      opacity: isEdge ? edge.opacity : node.opacity,
      fontSize: node.fontSize,
      font: node.font,
      textAlign: node.textAlign,
      verticalAlign: node.verticalAlign,
      path: edge.path,
      fromHead: board.fromHeadDefault,
      toHead: board.toHeadDefault,
    );
  }
}

/// Changing how things look from the style panel.
extension CanvasBoardStyle on CanvasBoard {
  CanvasNodeStyle _nodeStyle(CanvasNodeStyle style, CanvasStyleChange c) =>
      style.copyWith(
        background: c.background,
        clearBackground: c.clearBackground,
        strokeWidth: c.strokeWidth,
        strokeStyle: c.strokeStyle,
        corners: c.corners,
        opacity: c.opacity,
        fontSize: c.fontSize,
        font: c.font,
        textAlign: c.textAlign,
        verticalAlign: c.verticalAlign,
      );

  CanvasEdgeStyle _edgeStyle(CanvasEdgeStyle style, CanvasStyleChange c) =>
      style.copyWith(
        path: c.path,
        strokeWidth: c.strokeWidth,
        strokeStyle: c.strokeStyle,
        opacity: c.opacity,
        fontSize: c.fontSize,
      );

  /// Makes [change] to everything selected that is not locked, and to what
  /// the next thing drawn looks like.
  void applyStyle(CanvasStyleChange change) {
    if (readOnly) {
      return;
    }
    if (tool == CanvasToolKind.fill) {
      // With the bucket in hand the panel sets what it pours, nothing else.
      if (change.clearBackground) {
        bucketColor = null;
      } else if (change.background != null) {
        bucketColor = change.background;
      }
      touch();
      return;
    }
    if (change.clearColor) {
      colorDefault = null;
    } else if (change.color != null) {
      colorDefault = change.color;
    }
    nodeDefaults = _nodeStyle(nodeDefaults, change);
    edgeDefaults = _edgeStyle(edgeDefaults, change);
    fromHeadDefault = change.fromHead ?? fromHeadDefault;
    toHeadDefault = change.toHead ?? toHeadDefault;

    final resizesText = change.fontSize != null || change.font != null;
    final nodes = <CanvasNode>[];
    for (final node in selectedNodes) {
      if (node.locked) {
        continue;
      }
      // A fill belongs to what can hold one.
      final fills = canvasTakesFill(node);
      final next = node.withBase(
        color: change.color,
        clearColor: change.clearColor,
        style: _nodeStyle(
          node.style,
          fills
              ? change
              : CanvasStyleChange(
                  strokeWidth: change.strokeWidth,
                  strokeStyle: change.strokeStyle,
                  opacity: change.opacity,
                  fontSize: change.fontSize,
                  font: change.font,
                  textAlign: change.textAlign,
                  verticalAlign: change.verticalAlign,
                ),
        ),
      );
      nodes.add(
        resizesText && node is CanvasTextNode && next is CanvasTextNode
            ? fitText(
                next,
                keepWidth:
                    node.style.shape != CanvasShape.none ||
                    naturalTextWidth(node) > node.rect.width + 1.5,
              )
            : next,
      );
    }
    final edges = <CanvasEdge>[
      for (final edge in selectedEdges)
        if (!edge.locked)
          edge.copyWith(
            color: change.color,
            clearColor: change.clearColor,
            style: _edgeStyle(edge.style, change),
            fromHead: change.fromHead,
            toHead: change.toHead,
          ),
    ];
    if (nodes.isEmpty && edges.isEmpty) {
      touch();
      return;
    }
    apply(document.putAll(nodes: nodes, edges: edges));
  }
}
