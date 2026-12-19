import 'dart:math' as math;

import 'package:cc_domain/features/documents/domain/canvas/canvas_transform.dart';
import 'package:flutter/foundation.dart'
    show TargetPlatform, defaultTargetPlatform, kIsWeb;
import 'package:flutter/services.dart';

/// Whether the resize cursor is painted by the board. macOS has no system
/// cursor for the two diagonals.
bool get canvasPaintsResizeCursor =>
    !kIsWeb && defaultTargetPlatform == TargetPlatform.macOS;

/// The direction [handle] is pulled in, in radians from "to the right".
double canvasHandleAxis(CanvasHandle handle) =>
    math.atan2(handle.dy.toDouble(), handle.dx.toDouble());

/// The cursor shown over [handle].
MouseCursor canvasHandleCursor(CanvasHandle handle) {
  if (canvasPaintsResizeCursor) {
    return SystemMouseCursors.none;
  }
  if (handle.dy == 0) {
    return SystemMouseCursors.resizeLeftRight;
  }
  if (handle.dx == 0) {
    return SystemMouseCursors.resizeUpDown;
  }
  return handle.dx == handle.dy
      ? SystemMouseCursors.resizeUpLeftDownRight
      : SystemMouseCursors.resizeUpRightDownLeft;
}
