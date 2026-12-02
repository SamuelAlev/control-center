import 'dart:math' as math;

import 'package:flutter/foundation.dart'
    show TargetPlatform, defaultTargetPlatform, kIsWeb;
import 'package:flutter/widgets.dart' show MouseCursor, SystemMouseCursors;
import 'package:markdraw/markdraw.dart'
    show HandleType, InteractionMode, MarkdrawController, Point, ToolType;

/// The selection handle under the pointer, or null when there is none to
/// grab: the same test the select tool runs when the button goes down.
HandleType? canvasHandleUnderPointer(MarkdrawController controller) {
  final mouse = controller.mousePosition;
  if (mouse == null ||
      controller.viewMode ||
      controller.editorState.activeToolType != ToolType.select) {
    return null;
  }
  final overlay = controller.buildSelectionOverlay();
  if (overlay == null || overlay.isLocked || !overlay.showBoundingBox) {
    return null;
  }
  // Handles are laid out unrotated, so the pointer is turned back to them.
  final scene = controller.toScene(mouse);
  final center = overlay.bounds.center;
  final cos = math.cos(-overlay.angle);
  final sin = math.sin(-overlay.angle);
  final dx = scene.x - center.x;
  final dy = scene.y - center.y;
  final local = Point(
    center.x + dx * cos - dy * sin,
    center.y + dx * sin + dy * cos,
  );
  final radius = controller.interactionMode == InteractionMode.touch
      ? 22.0
      : 8.0;
  for (final handle in overlay.handles) {
    if (handle.position.distanceTo(local) <= radius) {
      return handle.type;
    }
  }
  return null;
}

/// Whether the board paints the resize arrows itself. Flutter's macOS
/// engine has no diagonal resize cursors and shows the plain arrow for them,
/// so there all eight handles get a painted arrow, turned exactly with the
/// selection.
bool get canvasPaintsResizeCursor =>
    !kIsWeb && defaultTargetPlatform == TargetPlatform.macOS;

/// The way [handle] drags on a selection turned by [angle]: radians
/// clockwise from pointing right.
double canvasHandleAxis(HandleType handle, double angle) {
  final eighths = switch (handle) {
    HandleType.middleRight || HandleType.rotation => 0,
    HandleType.bottomRight => 1,
    HandleType.bottomCenter => 2,
    HandleType.bottomLeft => 3,
    HandleType.middleLeft => 4,
    HandleType.topLeft => 5,
    HandleType.topCenter => 6,
    HandleType.topRight => 7,
  };
  return eighths * (math.pi / 4) + angle;
}

/// The cursor for [handle] on a selection turned by [angle] radians: the
/// resize arrows follow the way the handle actually drags.
MouseCursor canvasHandleCursor(
  HandleType handle,
  double angle, {
  required bool pressed,
}) {
  if (handle == HandleType.rotation) {
    // No system cursor says "rotate"; the handle is held and turned.
    return pressed ? SystemMouseCursors.grabbing : SystemMouseCursors.grab;
  }
  if (canvasPaintsResizeCursor) {
    return SystemMouseCursors.none;
  }
  return switch ((canvasHandleAxis(handle, angle) / (math.pi / 4)).round() %
      4) {
    0 => SystemMouseCursors.resizeLeftRight,
    1 => SystemMouseCursors.resizeUpLeftDownRight,
    2 => SystemMouseCursors.resizeUpDown,
    _ => SystemMouseCursors.resizeUpRightDownLeft,
  };
}

/// The selection handle the pointer is on or holding, when the board's
/// cursor is a handle's at all.
HandleType? _handleInPlay(
  MarkdrawController controller, {
  required bool panning,
  required bool pressed,
  required HandleType? heldHandle,
}) {
  if (panning || controller.editorState.activeToolType == ToolType.hand) {
    return null;
  }
  return pressed ? heldHandle : canvasHandleUnderPointer(controller);
}

/// The board's cursor: grabbing while the view is dragged, the hand tool's
/// open and closed hand, a selection handle's own cursor, else the tool's.
MouseCursor canvasCursor(
  MarkdrawController controller, {
  required bool panning,
  required bool pressed,
  required HandleType? heldHandle,
}) {
  if (panning) {
    return SystemMouseCursors.grabbing;
  }
  if (controller.editorState.activeToolType == ToolType.hand) {
    return pressed ? SystemMouseCursors.grabbing : SystemMouseCursors.grab;
  }
  final handle = _handleInPlay(
    controller,
    panning: panning,
    pressed: pressed,
    heldHandle: heldHandle,
  );
  if (handle == null) {
    return controller.cursorForTool;
  }
  return canvasHandleCursor(
    handle,
    controller.buildSelectionOverlay()?.angle ?? 0,
    pressed: pressed,
  );
}

/// The axis of the resize arrow the board paints at the pointer, in radians
/// clockwise from pointing right, or null when a system cursor shows.
double? canvasPaintedResizeAxis(
  MarkdrawController controller, {
  required bool panning,
  required bool pressed,
  required HandleType? heldHandle,
}) {
  if (!canvasPaintsResizeCursor) {
    return null;
  }
  final handle = _handleInPlay(
    controller,
    panning: panning,
    pressed: pressed,
    heldHandle: heldHandle,
  );
  if (handle == null || handle == HandleType.rotation) {
    return null;
  }
  return canvasHandleAxis(
    handle,
    controller.buildSelectionOverlay()?.angle ?? 0,
  );
}
