import 'package:cc_domain/features/documents/domain/canvas/canvas_document.dart';
import 'package:cc_domain/features/documents/domain/canvas/canvas_geometry.dart';
import 'package:cc_domain/features/documents/domain/canvas/canvas_node.dart';
import 'package:cc_domain/features/documents/domain/canvas/canvas_style.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_board.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_palette.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_text_layout.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_tool.dart';
import 'package:flutter/widgets.dart';

/// Typing on the board: starting it, and what a node's box does when its
/// text changes.
extension CanvasBoardText on CanvasBoard {
  TextStyle _styleOf(CanvasNodeStyle style) =>
      theme.textStyle(style.font, style.fontSize, canvasInk);

  /// How wide the text of [node] is with no wrapping.
  double naturalTextWidth(CanvasTextNode node) =>
      layouts.layout(node.text, _styleOf(node.style)).width;

  /// [node] with its box made to suit its text. Bare text hugs it (or, when
  /// [keepWidth] is set, keeps its width and wraps); a shape grows taller
  /// when the text no longer fits and is otherwise left alone.
  CanvasTextNode fitText(CanvasTextNode node, {bool keepWidth = false}) {
    final style = _styleOf(node.style);
    final rect = node.rect;
    if (node.style.shape == CanvasShape.none) {
      final width = keepWidth
          ? rect.width
          : (naturalTextWidth(node).clamp(8.0, canvasBareTextWrap) + 1)
                .ceilToDouble();
      final height = layouts
          .layout(node.text.isEmpty ? ' ' : node.text, style, maxWidth: width)
          .height
          .ceilToDouble();
      return node.withBase(rect: CanvasRect(rect.x, rect.y, width, height));
    }
    final box = canvasTextBox(node.style.shape, rect);
    final needed = canvasHeightForText(
      node.style.shape,
      layouts.layout(node.text, style, maxWidth: box.width).height,
    ).ceilToDouble();
    return needed <= rect.height
        ? node
        : node.withBase(rect: CanvasRect(rect.x, rect.y, rect.width, needed));
  }

  /// Starts typing into the node or edge called [id], whichever of its
  /// texts it has.
  void editText(String id) {
    if (readOnly) {
      return;
    }
    final node = document.node(id);
    if (node is CanvasTextNode && !node.locked) {
      beginEdit(
        id,
        CanvasEditKind.nodeText,
        wasWrapping:
            node.style.shape == CanvasShape.none &&
            node.text.isNotEmpty &&
            naturalTextWidth(node) > node.rect.width + 1.5,
      );
    } else if (node is CanvasGroupNode && !node.locked) {
      beginEdit(id, CanvasEditKind.groupLabel);
    } else if (document.edge(id) case final edge? when !edge.locked) {
      beginEdit(id, CanvasEditKind.edgeLabel);
    }
  }

  /// Places bare text at [at] and starts typing it.
  void createTextAt(CanvasPoint at) {
    final style = nodeDefaults.copyWith(
      shape: CanvasShape.none,
      clearBackground: true,
    );
    final id = newId();
    final lineHeight = style.fontSize * 1.3;
    begin();
    preview(
      document.putNode(
        CanvasTextNode(
          id: id,
          rect: CanvasRect(at.x, at.y - lineHeight / 2, 8, lineHeight),
          color: colorDefault,
          style: style,
        ),
      ),
    );
    beginEdit(id, CanvasEditKind.nodeText);
  }

  /// Ends typing, keeping [text].
  void commitText(String text) {
    finishEdit((document, editing) {
      switch (editing.kind) {
        case CanvasEditKind.nodeText:
          final node = document.node(editing.id);
          if (node is! CanvasTextNode) {
            return document;
          }
          if (text.trim().isEmpty && node.style.shape == CanvasShape.none) {
            return document.remove({node.id});
          }
          return document.putNode(
            fitText(node.withText(text), keepWidth: editing.wasWrapping),
          );
        case CanvasEditKind.groupLabel:
          final node = document.node(editing.id);
          return node is CanvasGroupNode
              ? document.putNode(node.withLabel(text.trim()))
              : document;
        case CanvasEditKind.edgeLabel:
          final edge = document.edge(editing.id);
          if (edge == null) {
            return document;
          }
          final label = text.trim();
          return document.putEdge(
            label.isEmpty
                ? edge.copyWith(clearLabel: true)
                : edge.copyWith(label: label),
          );
      }
    });
    if (tool == CanvasToolKind.text) {
      toolDone();
    }
  }

  /// The text a field over the board starts with.
  String editingText(CanvasDocument document, CanvasEditing editing) =>
      switch (editing.kind) {
        CanvasEditKind.nodeText => switch (document.node(editing.id)) {
          CanvasTextNode(:final text) => text,
          _ => '',
        },
        CanvasEditKind.groupLabel => switch (document.node(editing.id)) {
          CanvasGroupNode(:final label) => label ?? '',
          _ => '',
        },
        CanvasEditKind.edgeLabel => document.edge(editing.id)?.label ?? '',
      };
}
