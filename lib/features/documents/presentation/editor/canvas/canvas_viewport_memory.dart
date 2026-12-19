import 'dart:async';

import 'package:cc_domain/features/documents/domain/canvas/canvas_geometry.dart';
import 'package:cc_domain/features/documents/domain/value_objects/canvas_viewport.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_board.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_view.dart';
import 'package:flutter/widgets.dart';

/// Remembers where one member was looking on a board.
///
/// The board is opened where it was left, and reported again once the view
/// has been still for a moment, so panning does not write on every frame.
///
/// The view is kept by its centre, which is the same place on the board
/// whatever the size of the window, and turned back into a corner once the
/// board has been laid out.
class CanvasViewportMemory {
  /// Creates the memory for one board.
  CanvasViewportMemory({
    required this.board,
    required this.initial,
    required this.onChanged,
  }) {
    board.addListener(_onBoardChanged);
  }

  /// The board whose view is remembered.
  final CanvasBoard board;

  /// Where the member last left the board, or null for the default view.
  final CanvasViewport? initial;

  /// Called with the view once it has settled somewhere new.
  final ValueChanged<CanvasViewport> onChanged;

  static const _settle = Duration(milliseconds: 1500);

  Timer? _debounce;
  Size? _size;

  // The view as last reported (or as first shown), so that opening a board
  // and resizing its window are not taken for moving around it.
  CanvasView? _reported;

  /// Tells the memory how large the board is drawn. The first size restores
  /// the remembered view; later ones only keep the centre up to date.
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
      final zoom = saved.zoom.clamp(CanvasView.minZoom, CanvasView.maxZoom);
      board.view = CanvasView(
        zoom: zoom,
      ).centredOn(CanvasPoint(saved.centerX, saved.centerY), size);
    }
    _reported = board.view;
  }

  void _onBoardChanged() {
    final reported = _reported;
    if (reported == null) {
      return;
    }
    _debounce?.cancel();
    _debounce = board.view == reported
        // Back where it was (or never moved): nothing left to remember.
        ? null
        : Timer(_settle, flush);
  }

  /// Reports the view now if it has moved, instead of waiting for it to
  /// settle. Used when the app is put away.
  void flush() {
    final pending = _debounce != null;
    _debounce?.cancel();
    _debounce = null;
    final size = _size;
    if (!pending || size == null) {
      return;
    }
    final view = board.view;
    _reported = view;
    final centre = view.toBoard(size.center(Offset.zero));
    final position = CanvasViewport.tryCreate(
      centerX: centre.x,
      centerY: centre.y,
      zoom: view.zoom,
    );
    if (position != null) {
      onChanged(position);
    }
  }

  /// Reports a pending view and stops listening.
  void dispose() {
    flush();
    board.removeListener(_onBoardChanged);
  }
}
