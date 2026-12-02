import 'dart:math' as math;

import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_chrome.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_theme.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:flutter/foundation.dart' show listEquals;
import 'package:flutter/widgets.dart' hide Element;
import 'package:markdraw/markdraw.dart' hide TextAlign;

/// The zoom readout in the board's corner. It opens into zoom controls and a
/// minimap of the whole board.
class CanvasZoomBar extends StatefulWidget {
  /// Creates a [CanvasZoomBar].
  const CanvasZoomBar({
    super.key,
    required this.controller,
    required this.canvasSize,
  });

  /// The board's controller. The parent rebuilds this widget when it changes.
  final MarkdrawController controller;

  /// Size of the board on screen.
  final Size canvasSize;

  @override
  State<CanvasZoomBar> createState() => _CanvasZoomBarState();
}

class _CanvasZoomBarState extends State<CanvasZoomBar> {
  bool _open = false;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final t = context.ds;
    final controller = widget.controller;
    final percent = (controller.editorState.viewport.zoom * 100).round();

    final readout = CcTooltip(
      message: l10n.resetZoom,
      placement: CcTooltipPlacement.top,
      child: CcTappable(
        onPressed: controller.resetZoom,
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
      () => controller.zoomToFit(widget.canvasSize),
    );
    final toggle = chip(
      _open ? l10n.documentCanvasMinimapHide : l10n.documentCanvasMinimapShow,
      _open ? AppIcons.chevronLeft : AppIcons.chevronRight,
      () => setState(() => _open = !_open),
    );

    return CanvasChromeSurface(
      recessed: true,
      child: !_open
          ? Row(mainAxisSize: MainAxisSize.min, children: [readout, fit, toggle])
          : Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: AppSpacing.xs,
              children: [
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    chip(
                      l10n.zoomOut,
                      AppIcons.minus,
                      () => controller.zoomOut(widget.canvasSize),
                    ),
                    readout,
                    chip(
                      l10n.zoomIn,
                      AppIcons.plus,
                      () => controller.zoomIn(widget.canvasSize),
                    ),
                    fit,
                    toggle,
                  ],
                ),
                _Minimap(controller: controller, canvasSize: widget.canvasSize),
              ],
            ),
    );
  }
}

/// The whole board drawn small, with the part on screen outlined. Clicking
/// or dragging moves the view there.
class _Minimap extends StatelessWidget {
  const _Minimap({required this.controller, required this.canvasSize});

  static const _size = Size(180, 112);

  final MarkdrawController controller;
  final Size canvasSize;

  Rect get _visible => controller.editorState.viewport.visibleRect(canvasSize);

  /// The scene area the map shows: the board's content with a margin. It
  /// does not follow the view, so panning away never shrinks the content;
  /// an empty board maps the view itself.
  Rect _world() {
    final bounds = controller.editorState.scene.sceneBounds();
    if (bounds == null) {
      return _visible;
    }
    final content = Rect.fromLTRB(
      bounds.left,
      bounds.top,
      bounds.right,
      bounds.bottom,
    );
    return content.inflate(
      math.max(math.max(content.width, content.height) * 0.08, 16),
    );
  }

  /// The view that draws [world] centred in the map.
  static ViewportState _fit(Rect world) {
    final scale = math.min(
      _size.width / math.max(world.width, 1),
      _size.height / math.max(world.height, 1),
    );
    final origin = Offset(
      (_size.width - world.width * scale) / 2,
      (_size.height - world.height * scale) / 2,
    );
    return ViewportState(offset: world.topLeft - origin / scale, zoom: scale);
  }

  /// Centres the board's view on a point of the map. The point is held
  /// inside the map, so a drag that leaves it stops at the content's edge.
  void _centerOn(Offset local, ViewportState fit) {
    final inside = Offset(
      local.dx.clamp(0.0, _size.width),
      local.dy.clamp(0.0, _size.height),
    );
    final scene = inside / fit.zoom + fit.offset;
    final visible = _visible;
    controller.applyResult(
      UpdateViewportResult(
        ViewportState(
          offset: scene - Offset(visible.width / 2, visible.height / 2),
          zoom: controller.editorState.viewport.zoom,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final t = context.ds;
    final dark = canvasIsDark(context);
    final scene = controller.editorState.scene;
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
              color: canvasBoardColor(
                parseColor(controller.canvasBackgroundColor),
                dark: dark,
                themeCanvas: t.canvas,
              ),
              child: CustomPaint(
                size: _size,
                // The board's own painter, so the map shows the drawing
                // itself. It repaints only when the board changes.
                painter: StaticCanvasPainter(
                  scene: dark ? CanvasDarkScene.of(scene) : scene,
                  adapter: controller.adapter,
                  viewport: fit,
                  resolvedImages: controller.resolveImages(),
                ),
                foregroundPainter: _MinimapViewPainter(
                  fit: fit,
                  view: _visible,
                  block: t.textTertiary,
                  fill: t.hoverStrong,
                  edge: t.lineStrong,
                  // Strokes thinner than this on the map are too faint to
                  // read, so each element also gets a block.
                  blocks: fit.zoom < 0.25
                      ? [
                          for (final e in scene.activeElements)
                            Rect.fromPoints(
                              Offset(e.x, e.y),
                              Offset(e.x + e.width, e.y + e.height),
                            ),
                        ]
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

/// The outline of the part of the board on screen, over the map.
class _MinimapViewPainter extends CustomPainter {
  _MinimapViewPainter({
    required this.fit,
    required this.view,
    required this.blocks,
    required this.block,
    required this.fill,
    required this.edge,
  });

  /// Thinnest sliver of the outline left showing at the map's edge.
  static const _sliver = 3.0;

  final ViewportState fit;
  final Rect view;
  final List<Rect> blocks;
  final Color block;
  final Color fill;
  final Color edge;

  @override
  void paint(Canvas canvas, Size size) {
    Rect map(Rect scene) => Rect.fromPoints(
      fit.sceneToScreen(scene.topLeft),
      fit.sceneToScreen(scene.bottomRight),
    );
    final wash = Paint()..color = block.withValues(alpha: 0.25);
    for (final scene in blocks) {
      final rect = map(scene);
      // Keep a small element visible as at least a speck.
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
    final raw = map(view);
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
