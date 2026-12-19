import 'package:cc_domain/features/documents/domain/canvas/canvas_geometry.dart';
import 'package:cc_domain/features/documents/domain/canvas/canvas_node.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_board.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_board_media.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_live_band.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_live_node.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_overlay_painter.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_scene_painter.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_view.dart';
import 'package:flutter/widgets.dart';

/// Everything that sits over the board's own painting: the pages, players
/// and viewers of the nodes in view, each under what the board lists after
/// it, and above them all the selection, its handles and the guides.
///
/// A webview or a video cannot be painted between two drawings, so the
/// layers are built the other way round: each live node is laid over the
/// board, and the nodes the board draws after it are painted again over it.
/// Each keeps its place in the tree by its node, so panning does not reload
/// it; one that leaves the view is let go.
class CanvasLiveLayer extends StatelessWidget {
  /// Creates a [CanvasLiveLayer] for [board].
  const CanvasLiveLayer({super.key, required this.board});

  /// The board.
  final CanvasBoard board;

  @override
  Widget build(BuildContext context) {
    final t = context.ds;
    final using = board.liveNode;
    final layers = board.liveLayers;
    return Stack(
      children: [
        for (final (:node, :above, :covered) in layers) ...[
          // RTL carve-out: placed in the board's own left-to-right
          // coordinates.
          Positioned.fromRect(
            key: ValueKey(('live', node.id)),
            rect: board.view.rectToScreen(canvasLiveContentRect(node.rect)),
            child: CanvasLiveNodeView(
              board: board,
              node: node,
              inUse: node.id == using?.id,
            ),
          ),
          // Not over the node in use: whatever is painted over a page takes
          // the pointer from it there (`CanvasLiveNodeView`), and one
          // hollow shape around a page would take all of it. What lies
          // over it steps back while it is used.
          if (above.isNotEmpty && node.id != using?.id)
            Positioned.fill(
              key: ValueKey(('above', node.id)),
              child: IgnorePointer(
                child: CustomPaint(
                  painter: _AbovePainter(board, above, covered),
                ),
              ),
            ),
        ],
        // The selection is over everything, a page included: what is picked
        // must show wherever it lies.
        Positioned.fill(
          child: IgnorePointer(
            child: CustomPaint(
              painter: CanvasOverlayPainter(
                board,
                accent: t.accent,
                muted: t.textTertiary,
                paper: t.panel,
              ),
            ),
          ),
        ),
        for (final (:node, above: _, covered: _) in layers)
          if (node case CanvasLinkNode(:final webUri?))
            CanvasLiveBandButtons(
              key: ValueKey(('band', node.id)),
              board: board,
              node: node,
              address: webUri,
            ),
        if (using != null) CanvasLiveBar(board: board, node: using),
      ],
    );
  }
}

/// Paints the nodes [only] again, above what is laid over the board, and
/// only inside [covered]: outside it the board's own painting shows them
/// already, and a see-through shape painted twice would look denser.
class _AbovePainter extends CustomPainter {
  _AbovePainter(this.board, this.only, this.covered) : super(repaint: board);

  final CanvasBoard board;
  final Set<String> only;
  final List<CanvasRect> covered;

  @override
  void paint(Canvas canvas, Size size) {
    final view = board.view;
    canvas
      ..save()
      ..clipRect(Offset.zero & size)
      ..scale(view.zoom)
      ..translate(-view.origin.x, -view.origin.y)
      ..clipPath(
        covered.fold(Path(), (path, area) => path..addRect(area.rect)),
      );
    paintCanvasScene(
      canvas,
      CanvasScene(
        document: board.document,
        theme: board.theme,
        layouts: board.layouts,
        pathOf: board.pathOf,
        images: board.images,
        editingId: board.editing?.id,
        faded: board.doomed,
        only: only,
      ),
      visible: view.visible(size),
    );
    canvas.restore();
  }

  @override
  bool shouldRepaint(_AbovePainter oldDelegate) => true;
}
