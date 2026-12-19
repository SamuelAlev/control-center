import 'dart:math' as math;

import 'package:cc_domain/features/documents/domain/canvas/canvas_geometry.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_board.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_chrome.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_scene_painter.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_view.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:flutter/foundation.dart' show listEquals;
import 'package:flutter/widgets.dart';

/// The canvas zoom control: the current zoom, and a way back to seeing the
/// whole drawing.
///
/// Collapsed it is three squares: the readout (which resets to 100%), zoom
/// to fit, and a toggle. Expanded it gains the zoom buttons and a minimap
/// below them. It opens to the right and upward, so the readout never moves.
class CanvasZoomBar extends StatefulWidget {
  /// Creates a [CanvasZoomBar].
  const CanvasZoomBar({super.key, required this.board});

  /// The board. The parent rebuilds this widget when it changes.
  final CanvasBoard board;

  @override
  State<CanvasZoomBar> createState() => _CanvasZoomBarState();
}

class _CanvasZoomBarState extends State<CanvasZoomBar> {
  bool _open = false;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final t = context.ds;
    final board = widget.board;
    final percent = (board.view.zoom * 100).round();

    final readout = CcTooltip(
      message: l10n.resetZoom,
      placement: CcTooltipPlacement.top,
      child: CcTappable(
        onPressed: board.resetZoom,
        semanticLabel: l10n.resetZoom,
        semanticValue: '$percent%',
        builder: (context, states) => Container(
          height: 32,
          constraints: const BoxConstraints(minWidth: 52),
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm),
          alignment: Alignment.center,
          color: states.contains(WidgetState.hovered)
              ? t.hover
              : t.hover.withValues(alpha: 0),
          child: Text(
            '$percent%',
            style: CcFonts.numeric(
              textStyle: CcTypography.numeric.copyWith(color: t.textPrimary),
            ),
          ),
        ),
      ),
    );

    CanvasChip chip(String label, IconData icon, VoidCallback onPressed) =>
        CanvasChip(
          label: label,
          icon: icon,
          tooltipPlacement: CcTooltipPlacement.top,
          onPressed: onPressed,
        );
    final fit = chip(
      l10n.documentZoomToFit,
      AppIcons.maximize2,
      board.zoomToFit,
    );
    final toggle = chip(
      _open ? l10n.documentCanvasMinimapHide : l10n.documentCanvasMinimapShow,
      _open ? AppIcons.chevronLeft : AppIcons.chevronRight,
      () => setState(() => _open = !_open),
    );

    return CanvasChromeSurface(
      recessed: true,
      child: !_open
          ? Row(
              mainAxisSize: MainAxisSize.min,
              children: [readout, fit, toggle],
            )
          : Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: AppSpacing.xs,
              children: [
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    chip(l10n.zoomOut, AppIcons.minus, board.zoomOut),
                    readout,
                    chip(l10n.zoomIn, AppIcons.plus, board.zoomIn),
                    fit,
                    toggle,
                  ],
                ),
                _Minimap(board: board),
              ],
            ),
    );
  }
}

/// The whole board at a glance, with the part on screen marked. Clicking or
/// dragging on it moves the view there.
class _Minimap extends StatelessWidget {
  const _Minimap({required this.board});

  static const _size = Size(180, 112);

  final CanvasBoard board;

  CanvasRect get _visible => board.view.visible(board.size);

  /// The part of the board the map shows: the drawing with a margin, so the
  /// drawing fills the map. An empty board shows the view itself.
  CanvasRect _world() {
    final content = board.document.bounds;
    if (content == null) {
      return _visible;
    }
    return content.inflate(
      math.max(math.max(content.width, content.height) * 0.08, 16),
    );
  }

  /// The view that fits [world] into the map, centred.
  static CanvasView _fit(CanvasRect world) =>
      CanvasView.fit(world, _size, padding: 0, most: 64, least: 0.0001);

  void _centerOn(Offset local, CanvasView fit) {
    final inside = Offset(
      local.dx.clamp(0.0, _size.width),
      local.dy.clamp(0.0, _size.height),
    );
    board.view = board.view.centredOn(fit.toBoard(inside), board.size);
  }

  @override
  Widget build(BuildContext context) {
    final t = context.ds;
    final fit = _fit(_world());
    return Semantics(
      label: AppLocalizations.of(context).documentCanvasMinimap,
      image: true,
      child: MouseRegion(
        cursor: SystemMouseCursors.move,
        child: Listener(
          behavior: HitTestBehavior.opaque,
          onPointerDown: (e) => _centerOn(e.localPosition, fit),
          onPointerMove: (e) => _centerOn(e.localPosition, fit),
          child: ClipRect(
            child: ColoredBox(
              color: board.theme.board,
              child: CustomPaint(
                size: _size,
                // The board's own painting, so the map shows the drawing
                // itself.
                painter: _MinimapScenePainter(board, fit),
                foregroundPainter: _MinimapViewPainter(
                  fit: fit,
                  view: _visible,
                  block: t.textTertiary,
                  fill: t.hoverStrong,
                  edge: t.lineStrong,
                  // Strokes thinner than this on the map are too faint to
                  // read, so each node also gets a block.
                  blocks: fit.zoom < 0.25
                      ? [for (final node in board.document.nodes) node.rect]
                      : const [],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _MinimapScenePainter extends CustomPainter {
  _MinimapScenePainter(this.board, this.fit) : super(repaint: board);

  final CanvasBoard board;
  final CanvasView fit;

  @override
  void paint(Canvas canvas, Size size) {
    canvas
      ..save()
      ..scale(fit.zoom)
      ..translate(-fit.origin.x, -fit.origin.y);
    paintCanvasScene(
      canvas,
      CanvasScene(
        document: board.document,
        theme: board.theme,
        layouts: board.layouts,
        pathOf: board.pathOf,
        images: board.images,
      ),
    );
    canvas.restore();
  }

  @override
  bool shouldRepaint(_MinimapScenePainter oldDelegate) => true;
}

/// Marks each node and the part of the board on screen.
class _MinimapViewPainter extends CustomPainter {
  _MinimapViewPainter({
    required this.fit,
    required this.view,
    required this.blocks,
    required this.block,
    required this.fill,
    required this.edge,
  });

  /// Thickness of the mark left for a view that is entirely off the map.
  static const _sliver = 3.0;

  final CanvasView fit;
  final CanvasRect view;
  final List<CanvasRect> blocks;
  final Color block;
  final Color fill;
  final Color edge;

  @override
  void paint(Canvas canvas, Size size) {
    final wash = Paint()..color = block.withValues(alpha: 0.25);
    for (final box in blocks) {
      final rect = fit.rectToScreen(box);
      // Keep a small node visible as at least a speck.
      canvas.drawRect(
        Rect.fromLTWH(
          rect.left,
          rect.top,
          math.max(rect.width, 1.5),
          math.max(rect.height, 1.5),
        ),
        wash,
      );
    }
    // A view panned off the content stays on the map as a sliver at the
    // nearest edge.
    final raw = fit.rectToScreen(view);
    final frame = Rect.fromLTRB(
      raw.left.clamp(0.0, size.width - _sliver),
      raw.top.clamp(0.0, size.height - _sliver),
      raw.right.clamp(_sliver, size.width),
      raw.bottom.clamp(_sliver, size.height),
    );
    canvas
      ..drawRect(frame, Paint()..color = fill)
      ..drawRect(
        frame.deflate(0.5),
        Paint()
          ..color = edge
          ..style = PaintingStyle.stroke,
      );
  }

  @override
  bool shouldRepaint(_MinimapViewPainter old) =>
      fit != old.fit ||
      view != old.view ||
      block != old.block ||
      fill != old.fill ||
      edge != old.edge ||
      !listEquals(blocks, old.blocks);
}
