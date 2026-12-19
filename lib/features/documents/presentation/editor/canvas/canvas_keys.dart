import 'package:cc_domain/features/documents/domain/canvas/canvas_document.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_board.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_board_commands.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_board_media.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_board_text.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_tool.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

/// The key that takes each tool in hand.
const Map<CanvasToolKind, String> canvasToolShortcuts = {
  CanvasToolKind.select: 'V',
  CanvasToolKind.hand: 'H',
  CanvasToolKind.pen: 'P',
  CanvasToolKind.eraser: 'E',
  CanvasToolKind.arrow: 'A',
  CanvasToolKind.text: 'T',
  CanvasToolKind.rectangle: 'R',
  CanvasToolKind.ellipse: 'O',
  CanvasToolKind.diamond: 'D',
  CanvasToolKind.line: 'L',
  CanvasToolKind.frame: 'F',
  CanvasToolKind.laser: 'K',
  CanvasToolKind.fill: 'B',
  CanvasToolKind.embed: 'W',
};

final Map<LogicalKeyboardKey, CanvasToolKind> _toolKeys = {
  LogicalKeyboardKey.keyV: CanvasToolKind.select,
  LogicalKeyboardKey.digit1: CanvasToolKind.select,
  LogicalKeyboardKey.keyH: CanvasToolKind.hand,
  LogicalKeyboardKey.keyR: CanvasToolKind.rectangle,
  LogicalKeyboardKey.digit2: CanvasToolKind.rectangle,
  LogicalKeyboardKey.keyD: CanvasToolKind.diamond,
  LogicalKeyboardKey.digit3: CanvasToolKind.diamond,
  LogicalKeyboardKey.keyO: CanvasToolKind.ellipse,
  LogicalKeyboardKey.digit4: CanvasToolKind.ellipse,
  LogicalKeyboardKey.keyA: CanvasToolKind.arrow,
  LogicalKeyboardKey.digit5: CanvasToolKind.arrow,
  LogicalKeyboardKey.keyL: CanvasToolKind.line,
  LogicalKeyboardKey.digit6: CanvasToolKind.line,
  LogicalKeyboardKey.keyP: CanvasToolKind.pen,
  LogicalKeyboardKey.digit7: CanvasToolKind.pen,
  LogicalKeyboardKey.keyT: CanvasToolKind.text,
  LogicalKeyboardKey.digit8: CanvasToolKind.text,
  LogicalKeyboardKey.keyE: CanvasToolKind.eraser,
  LogicalKeyboardKey.digit0: CanvasToolKind.eraser,
  LogicalKeyboardKey.keyF: CanvasToolKind.frame,
  LogicalKeyboardKey.keyK: CanvasToolKind.laser,
  LogicalKeyboardKey.keyB: CanvasToolKind.fill,
  LogicalKeyboardKey.keyW: CanvasToolKind.embed,
};

/// What the board does with a key pressed while it has the keyboard.
///
/// A board that may not be changed still answers the keys that only look:
/// zoom, find, copy and the hand.
KeyEventResult handleCanvasKey(
  CanvasBoard board,
  KeyEvent event, {
  required VoidCallback onSave,
  required VoidCallback onExportPng,
  required VoidCallback onImportImage,
}) {
  if (event is KeyUpEvent) {
    return KeyEventResult.ignored;
  }
  final keys = HardwareKeyboard.instance;
  final ctrl = keys.isControlPressed || keys.isMetaPressed;
  final shift = keys.isShiftPressed;
  final alt = keys.isAltPressed;
  final key = event.logicalKey;
  final once = event is! KeyRepeatEvent;
  final edits = !board.readOnly;

  bool did(VoidCallback action, {bool when = true, bool repeats = false}) {
    if (when && (once || repeats)) {
      action();
    }
    return true;
  }

  final handled = switch (key) {
    _ when ctrl && alt => false,
    LogicalKeyboardKey.keyZ when ctrl => did(
      shift ? board.redo : board.undo,
      when: edits,
      repeats: true,
    ),
    LogicalKeyboardKey.keyY when ctrl => did(
      board.redo,
      when: edits,
      repeats: true,
    ),
    LogicalKeyboardKey.keyA when ctrl => did(board.selectAll, when: edits),
    LogicalKeyboardKey.keyD when ctrl => did(
      board.duplicateSelection,
      when: edits,
    ),
    LogicalKeyboardKey.keyC when ctrl => did(board.copySelection),
    LogicalKeyboardKey.keyX when ctrl => did(board.cutSelection, when: edits),
    LogicalKeyboardKey.keyV when ctrl => did(board.paste, when: edits),
    LogicalKeyboardKey.keyG when ctrl => did(
      shift ? board.ungroup : board.group,
      when: edits,
    ),
    LogicalKeyboardKey.keyF when ctrl => did(board.openFind),
    LogicalKeyboardKey.keyK when ctrl => did(board.openLinkEditor, when: edits),
    LogicalKeyboardKey.keyS when ctrl => did(onSave),
    LogicalKeyboardKey.keyE when ctrl && shift => did(onExportPng),
    LogicalKeyboardKey.keyL when ctrl && shift => did(
      board.toggleLock,
      when: edits,
    ),
    LogicalKeyboardKey.equal ||
    LogicalKeyboardKey.add ||
    LogicalKeyboardKey.numpadAdd when ctrl => did(board.zoomIn, repeats: true),
    LogicalKeyboardKey.minus || LogicalKeyboardKey.numpadSubtract when ctrl =>
      did(board.zoomOut, repeats: true),
    LogicalKeyboardKey.digit0 ||
    LogicalKeyboardKey.numpad0 when ctrl => did(board.resetZoom),
    LogicalKeyboardKey.bracketRight when ctrl => did(
      () =>
          board.reorder(shift ? CanvasReorder.toFront : CanvasReorder.forward),
      when: edits,
      repeats: true,
    ),
    LogicalKeyboardKey.bracketLeft when ctrl => did(
      () =>
          board.reorder(shift ? CanvasReorder.toBack : CanvasReorder.backward),
      when: edits,
      repeats: true,
    ),
    _ when ctrl => false,
    LogicalKeyboardKey.keyZ when alt => did(board.toggleZenMode),
    _ when alt => false,
    LogicalKeyboardKey.escape => did(() {
      board.activeTool.cancel();
      if (board.liveNodeId != null) {
        board.closeLive();
      } else if (board.isFindOpen) {
        board.closeFind();
      } else if (board.hasSelection) {
        board.select(const {});
      } else {
        board.switchTool(CanvasToolKind.select);
      }
    }),
    LogicalKeyboardKey.delete ||
    LogicalKeyboardKey.backspace => did(board.deleteSelection, when: edits),
    LogicalKeyboardKey.enter || LogicalKeyboardKey.numpadEnter => did(() {
      if (board.selection.length == 1) {
        board.editText(board.selection.first);
      }
    }, when: edits),
    LogicalKeyboardKey.arrowLeft ||
    LogicalKeyboardKey.pageUp when board.turnPage(-1) => true,
    LogicalKeyboardKey.arrowRight ||
    LogicalKeyboardKey.pageDown when board.turnPage(1) => true,
    LogicalKeyboardKey.arrowLeft => _arrow(board, -1, 0, shift: shift),
    LogicalKeyboardKey.arrowRight => _arrow(board, 1, 0, shift: shift),
    LogicalKeyboardKey.arrowUp => _arrow(board, 0, -1, shift: shift),
    LogicalKeyboardKey.arrowDown => _arrow(board, 0, 1, shift: shift),
    LogicalKeyboardKey.exclamation => did(board.zoomToFit),
    LogicalKeyboardKey.digit1 when shift => did(board.zoomToFit),
    LogicalKeyboardKey.keyQ => did(board.toggleToolLocked, when: edits),
    LogicalKeyboardKey.digit9 => did(onImportImage, when: edits),
    _ when shift => false,
    _ => switch (_toolKeys[key]) {
      final kind? => did(
        () => board.switchTool(kind),
        when: edits || kind == CanvasToolKind.hand,
      ),
      null => false,
    },
  };
  return handled ? KeyEventResult.handled : KeyEventResult.ignored;
}

bool _arrow(CanvasBoard board, double dx, double dy, {required bool shift}) {
  if (board.hasSelection && !board.readOnly) {
    final step = shift ? 10.0 : 1.0;
    board.nudge(dx * step, dy * step);
  } else {
    // Nothing to move: the keys walk the view instead.
    board.view = board.view.pan(Offset(-dx * 48, -dy * 48));
  }
  return true;
}
