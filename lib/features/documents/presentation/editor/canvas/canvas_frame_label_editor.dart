import 'package:cc_ui/cc_ui.dart';
import 'package:flutter/widgets.dart' hide Element;
import 'package:markdraw/markdraw.dart' hide TextAlign;

/// Inline field over a frame's label, in place on the board.
class CanvasFrameLabelEditor extends StatefulWidget {
  /// Creates a [CanvasFrameLabelEditor].
  const CanvasFrameLabelEditor({super.key, required this.controller});

  /// The board's controller, whose frame label is being edited.
  final MarkdrawController controller;

  @override
  State<CanvasFrameLabelEditor> createState() => _CanvasFrameLabelEditorState();
}

class _CanvasFrameLabelEditorState extends State<CanvasFrameLabelEditor> {
  late final TextEditingController _text;
  final _focus = FocusNode();
  bool _committed = false;

  FrameElement? get _frame {
    final id = widget.controller.editingFrameLabelId;
    if (id == null) {
      return null;
    }
    final element = widget.controller.editorState.scene.getElementById(id);
    return element is FrameElement ? element : null;
  }

  @override
  void initState() {
    super.initState();
    final label = _frame?.label ?? '';
    _text = TextEditingController(text: label)
      ..selection = TextSelection(baseOffset: 0, extentOffset: label.length);
    _focus
      ..addListener(_onFocusChanged)
      ..requestFocus();
  }

  @override
  void dispose() {
    _focus.removeListener(_onFocusChanged);
    _text.dispose();
    _focus.dispose();
    super.dispose();
  }

  void _onFocusChanged() {
    if (!_focus.hasFocus) {
      _commit();
    }
  }

  void _commit() {
    if (_committed) {
      return;
    }
    _committed = true;
    widget.controller.commitFrameLabel(_text.text);
  }

  @override
  Widget build(BuildContext context) {
    final frame = _frame;
    if (frame == null) {
      return const SizedBox.shrink();
    }
    final t = context.ds;
    final viewport = widget.controller.editorState.viewport;
    // Matches the size the label is painted at.
    final fontSize = 14.0 * viewport.zoom;
    final origin = viewport.sceneToScreen(Offset(frame.x, frame.y - 4));
    return Positioned(
      left: origin.dx,
      top: origin.dy - fontSize - 8,
      width: (frame.width * viewport.zoom).clamp(80.0, 400.0),
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: t.panel,
          border: Border.all(color: t.focusRing, width: 2),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xs),
          child: EditableText(
            controller: _text,
            focusNode: _focus,
            style: CcFonts.ui(
              family: context.ccTheme?.fontFamily,
              textStyle: TextStyle(fontSize: fontSize, color: t.textPrimary),
            ),
            cursorColor: t.accent,
            backgroundCursorColor: t.textDisabled,
            selectionColor: t.accentSoft,
            onSubmitted: (_) => _commit(),
          ),
        ),
      ),
    );
  }
}
