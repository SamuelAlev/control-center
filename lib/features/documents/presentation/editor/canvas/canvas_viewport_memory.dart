import 'dart:async';

import 'package:cc_domain/features/documents/domain/value_objects/canvas_viewport.dart';
import 'package:flutter/widgets.dart';
import 'package:markdraw/markdraw.dart' hide TextAlign;

/// Puts a board back where its reader left it, and reports where they are
/// looking a moment after they stop moving and again when they leave.
///
/// A remembered position is the middle of the view, which only the board's
/// size turns into a pan offset: nothing happens before [layout] has seen
/// one.
class CanvasViewportMemory {
  /// Creates a [CanvasViewportMemory] listening to [controller].
  CanvasViewportMemory({
    required this.controller,
    required this.initial,
    required this.onChanged,
  }) {
    controller.addListener(_onControllerChanged);
  }

  /// The board's controller, owned by the caller.
  final MarkdrawController controller;

  /// Where the reader last looked, restored on the first [layout].
  final CanvasViewport? initial;

  /// Receives the position to remember.
  final ValueChanged<CanvasViewport> onChanged;

  static const _settle = Duration(milliseconds: 1500);

  Timer? _debounce;
  Size? _size;

  // The view as last reported (or as first shown), so that opening a board
  // and resizing its window are not taken for moving around it.
  ViewportState? _reported;

  /// Records the board's size, and on the first one restores [initial].
  ///
  /// Call it while building the board's parent, before the board's own
  /// widgets exist: nothing is listening to the controller yet.
  void layout(Size size) {
    if (size.isEmpty || !size.isFinite) {
      return;
    }
    final first = _size == null;
    _size = size;
    if (!first) {
      return;
    }
    final saved = initial;
    if (saved != null) {
      final config = controller.config;
      final zoom = saved.zoom.clamp(config.minZoom, config.maxZoom);
      controller.applyResult(
        UpdateViewportResult(
          ViewportState(
            offset: Offset(
              saved.centerX - size.width / (2 * zoom),
              saved.centerY - size.height / (2 * zoom),
            ),
            zoom: zoom,
          ),
        ),
      );
    }
    _reported = controller.editorState.viewport;
  }

  void _onControllerChanged() {
    final reported = _reported;
    if (reported == null) {
      return;
    }
    final viewport = controller.editorState.viewport;
    _debounce?.cancel();
    _debounce =
        viewport.offset == reported.offset && viewport.zoom == reported.zoom
        // Back where it was (or never moved): nothing left to remember.
        ? null
        : Timer(_settle, flush);
  }

  /// Reports the current view now, if it moved since it was last reported.
  void flush() {
    final pending = _debounce != null;
    _debounce?.cancel();
    _debounce = null;
    final size = _size;
    if (!pending || size == null) {
      return;
    }
    final viewport = controller.editorState.viewport;
    _reported = viewport;
    final position = CanvasViewport.tryCreate(
      centerX: viewport.offset.dx + size.width / (2 * viewport.zoom),
      centerY: viewport.offset.dy + size.height / (2 * viewport.zoom),
      zoom: viewport.zoom,
    );
    if (position != null) {
      onChanged(position);
    }
  }

  /// Reports a pending move and stops listening. Call before the controller
  /// is disposed.
  void dispose() {
    flush();
    controller.removeListener(_onControllerChanged);
  }
}
