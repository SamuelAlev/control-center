import 'dart:math' as math;

import 'package:cc_domain/features/documents/domain/canvas/canvas_hit_test.dart';
import 'package:cc_domain/features/documents/domain/canvas/canvas_node.dart';
import 'package:cc_domain/features/documents/domain/canvas/canvas_style.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_board.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_board_text.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_edge_painter.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_text_layout.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

/// The field text is typed in, laid over the board where the text will
/// sit: a node's text in its own font and place, a label in a small box.
///
/// Typing ends, and is kept, when the field loses the keyboard, on Escape,
/// and on Enter for a label (Control or Command with Enter for a node's
/// text, where Enter alone starts a new line).
class CanvasTextEditor extends StatefulWidget {
  /// Creates a [CanvasTextEditor]. Key it by what is being typed.
  const CanvasTextEditor({super.key, required this.board});

  /// The board.
  final CanvasBoard board;

  @override
  State<CanvasTextEditor> createState() => _CanvasTextEditorState();
}

class _CanvasTextEditorState extends State<CanvasTextEditor> {
  late final TextEditingController _text;
  bool _done = false;

  CanvasBoard get _board => widget.board;

  @override
  void initState() {
    super.initState();
    final editing = _board.editing!;
    final text = _board.editingText(_board.document, editing);
    _text = TextEditingController(text: text)
      ..selection = editing.kind == CanvasEditKind.nodeText
          ? TextSelection.collapsed(offset: text.length)
          : TextSelection(baseOffset: 0, extentOffset: text.length);
    _board
      ..commitTyped = _commit
      ..textFocusNode.addListener(_onFocusChanged)
      ..textFocusNode.requestFocus();
  }

  @override
  void dispose() {
    _board.textFocusNode.removeListener(_onFocusChanged);
    if (_board.commitTyped == _commit) {
      _board.commitTyped = null;
    }
    _text.dispose();
    super.dispose();
  }

  void _onFocusChanged() {
    if (!_board.textFocusNode.hasFocus && !_board.holdTextCommit) {
      _commit();
    }
  }

  void _commit() {
    if (_done) {
      return;
    }
    _done = true;
    _board.commitText(_text.text);
  }

  // RTL carve-out: a board's text is aligned as the board stores it (left,
  // centre or right in the board's own coordinates), the same for every
  // reader, so the field over it uses the same physical side.
  EditableText _field(
    TextStyle style, {
    TextAlign align = TextAlign.left,
    bool multiline = false,
  }) {
    final t = context.ds;
    return EditableText(
      controller: _text,
      focusNode: _board.textFocusNode,
      style: style,
      textAlign: align,
      maxLines: multiline ? null : 1,
      keyboardType: multiline ? TextInputType.multiline : TextInputType.text,
      cursorColor: t.accent,
      backgroundCursorColor: t.textDisabled,
      selectionColor: t.accentSoft,
      onSubmitted: multiline ? null : (_) => _commit(),
    );
  }

  Widget _keys(Widget child) => CallbackShortcuts(
    bindings: {
      const SingleActivator(LogicalKeyboardKey.escape): _commit,
      const SingleActivator(LogicalKeyboardKey.enter, control: true): _commit,
      const SingleActivator(LogicalKeyboardKey.enter, meta: true): _commit,
    },
    child: child,
  );

  Widget _buildNode(CanvasTextNode node) {
    final board = _board;
    final view = board.view;
    final style = node.style;
    final box = view.rectToScreen(canvasTextBox(style.shape, node.rect));
    final field = _field(
      board.theme.textStyle(
        style.font,
        style.fontSize * view.zoom,
        board.theme.color(node.color),
      ),
      align: canvasTextAlign(style.textAlign),
      multiline: true,
    );
    if (style.shape == CanvasShape.none && !board.editing!.wasWrapping) {
      // Bare text grows with what is typed, up to where it wraps.
      return Positioned(
        left: box.left,
        top: box.top,
        child: ConstrainedBox(
          constraints: BoxConstraints(
            minWidth: math.max(box.width, 4),
            maxWidth: math.max(canvasBareTextWrap * view.zoom, box.width),
          ),
          child: IntrinsicWidth(child: _keys(field)),
        ),
      );
    }
    return Positioned(
      left: box.left,
      top: box.top,
      width: box.width,
      // The field may grow past the shape while typing; the shape grows to
      // hold it once typing ends.
      child: ConstrainedBox(
        constraints: BoxConstraints(minHeight: box.height),
        child: Align(
          alignment: switch (style.verticalAlign) {
            CanvasVerticalAlign.top => Alignment.topCenter,
            CanvasVerticalAlign.middle => Alignment.center,
            CanvasVerticalAlign.bottom => Alignment.bottomCenter,
          },
          child: _keys(field),
        ),
      ),
    );
  }

  Widget _buildLabel(Offset at, double fontSize, {required bool centred}) {
    final t = context.ds;
    final zoom = _board.view.zoom;
    final size = fontSize * zoom;
    final field = DecoratedBox(
      decoration: BoxDecoration(
        color: t.panel,
        border: Border.all(color: t.focusRing, width: 2),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xs),
        child: ConstrainedBox(
          constraints: const BoxConstraints(minWidth: 64, maxWidth: 400),
          child: IntrinsicWidth(
            child: _keys(
              _field(
                canvasLabelStyle(_board.theme, size, t.textPrimary),
                align: centred ? TextAlign.center : TextAlign.left,
              ),
            ),
          ),
        ),
      ),
    );
    return Positioned(
      left: at.dx,
      top: at.dy,
      child: centred
          ? FractionalTranslation(
              translation: const Offset(-0.5, -0.5),
              child: field,
            )
          : field,
    );
  }

  @override
  Widget build(BuildContext context) {
    final board = _board;
    final editing = board.editing;
    if (editing == null) {
      return const SizedBox.shrink();
    }
    final node = board.document.node(editing.id);
    switch (editing.kind) {
      case CanvasEditKind.nodeText:
        return node is CanvasTextNode
            ? _buildNode(node)
            : const SizedBox.shrink();
      case CanvasEditKind.groupLabel:
        if (node is! CanvasGroupNode) {
          return const SizedBox.shrink();
        }
        final box = groupLabelRect(node, measure: board.measure);
        return _buildLabel(
          board.view.toScreen(box.topLeft) - const Offset(4, 2),
          canvasGroupLabelFontSize,
          centred: false,
        );
      case CanvasEditKind.edgeLabel:
        final edge = board.document.edge(editing.id);
        final path = edge == null ? null : board.pathOf(edge);
        if (edge == null || path == null) {
          return const SizedBox.shrink();
        }
        return _buildLabel(
          board.view.toScreen(path.midpoint),
          edge.style.fontSize,
          centred: true,
        );
    }
  }
}
