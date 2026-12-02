import 'dart:math' as math;

import 'package:control_center/features/documents/presentation/editor/canvas/canvas_cursor.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:markdraw/markdraw.dart' show HandleType;

void main() {
  MouseCursor at(HandleType handle, [double angle = 0]) =>
      canvasHandleCursor(handle, angle, pressed: false);

  test('each resize handle shows the way it drags', () {
    expect(at(HandleType.middleLeft), SystemMouseCursors.resizeLeftRight);
    expect(at(HandleType.middleRight), SystemMouseCursors.resizeLeftRight);
    expect(at(HandleType.topCenter), SystemMouseCursors.resizeUpDown);
    expect(at(HandleType.bottomCenter), SystemMouseCursors.resizeUpDown);
    expect(at(HandleType.topLeft), SystemMouseCursors.resizeUpLeftDownRight);
    expect(
      at(HandleType.bottomRight),
      SystemMouseCursors.resizeUpLeftDownRight,
    );
    expect(at(HandleType.topRight), SystemMouseCursors.resizeUpRightDownLeft);
    expect(at(HandleType.bottomLeft), SystemMouseCursors.resizeUpRightDownLeft);
  });

  test('a turned selection turns its cursors with it', () {
    expect(
      at(HandleType.middleRight, math.pi / 2),
      SystemMouseCursors.resizeUpDown,
    );
    expect(
      at(HandleType.topLeft, math.pi / 4),
      SystemMouseCursors.resizeUpDown,
    );
    expect(
      at(HandleType.topCenter, -math.pi / 4),
      SystemMouseCursors.resizeUpLeftDownRight,
    );
  });

  test('the rotation handle is a hand that closes on press', () {
    expect(at(HandleType.rotation), SystemMouseCursors.grab);
    expect(
      canvasHandleCursor(HandleType.rotation, 0, pressed: true),
      SystemMouseCursors.grabbing,
    );
  });

  test('macOS has no diagonal cursors, so the board paints the arrow', () {
    debugDefaultTargetPlatformOverride = TargetPlatform.macOS;
    addTearDown(() => debugDefaultTargetPlatformOverride = null);
    expect(canvasPaintsResizeCursor, isTrue);
    expect(at(HandleType.topLeft), SystemMouseCursors.none);
    expect(at(HandleType.middleRight), SystemMouseCursors.none);
    expect(at(HandleType.rotation), SystemMouseCursors.grab);
  });

  test('the painted arrow lies along the way the handle drags', () {
    expect(canvasHandleAxis(HandleType.middleRight, 0), 0);
    expect(
      canvasHandleAxis(HandleType.bottomRight, 0),
      closeTo(math.pi / 4, 1e-9),
    );
    expect(
      canvasHandleAxis(HandleType.topLeft, 0.1),
      closeTo(5 * math.pi / 4 + 0.1, 1e-9),
    );
  });
}
