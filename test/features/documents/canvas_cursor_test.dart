import 'dart:math' as math;

import 'package:cc_domain/features/documents/domain/canvas/canvas_transform.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_cursor.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('each resize handle shows the way it drags', () {
    final cursors = {
      for (final handle in CanvasHandle.values)
        (handle.dx, handle.dy): canvasHandleCursor(handle),
    };
    expect(cursors[(-1, 0)], SystemMouseCursors.resizeLeftRight);
    expect(cursors[(1, 0)], SystemMouseCursors.resizeLeftRight);
    expect(cursors[(0, -1)], SystemMouseCursors.resizeUpDown);
    expect(cursors[(0, 1)], SystemMouseCursors.resizeUpDown);
    expect(cursors[(-1, -1)], SystemMouseCursors.resizeUpLeftDownRight);
    expect(cursors[(1, 1)], SystemMouseCursors.resizeUpLeftDownRight);
    expect(cursors[(1, -1)], SystemMouseCursors.resizeUpRightDownLeft);
    expect(cursors[(-1, 1)], SystemMouseCursors.resizeUpRightDownLeft);
    expect(cursors, hasLength(8));
  });

  test('macOS has no diagonal cursors, so the board paints the arrow', () {
    debugDefaultTargetPlatformOverride = TargetPlatform.macOS;
    addTearDown(() => debugDefaultTargetPlatformOverride = null);
    expect(canvasPaintsResizeCursor, isTrue);
    for (final handle in CanvasHandle.values) {
      expect(canvasHandleCursor(handle), SystemMouseCursors.none);
    }
  });

  test('the painted arrow lies along the way the handle drags', () {
    CanvasHandle at(int dx, int dy) =>
        CanvasHandle.values.firstWhere((h) => h.dx == dx && h.dy == dy);
    expect(canvasHandleAxis(at(1, 0)), 0);
    expect(canvasHandleAxis(at(1, 1)), closeTo(math.pi / 4, 1e-9));
    expect(canvasHandleAxis(at(0, 1)), closeTo(math.pi / 2, 1e-9));
    expect(canvasHandleAxis(at(-1, -1)), closeTo(-3 * math.pi / 4, 1e-9));
  });
}
