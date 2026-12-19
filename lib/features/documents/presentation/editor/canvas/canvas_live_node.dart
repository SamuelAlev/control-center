import 'package:cc_domain/features/documents/domain/canvas/canvas_node.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_board.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_board_media.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_chrome.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_embed_view.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:control_center/shared/utils/open_url.dart';
import 'package:control_center/shared/widgets/attachments/attachment_preview_pane.dart';
import 'package:control_center/shared/widgets/composer/composer_models.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/widgets.dart';
import 'package:pointer_interceptor/pointer_interceptor.dart';

/// The shield over a page that is not in use.
const canvasLiveShieldKey = ValueKey('canvas-live-shield');

/// How wide the frame of a node in use is.
const double canvasLiveFrameWidth = 1.5;

/// What one node shows, and the shield that keeps the pointer with the
/// board until the node is in use.
///
/// On macOS a webview is a native view under the app's drawing, and the
/// system gives it the mouse and the wheel only where the app has drawn
/// nothing over it: an area the app paints over goes to the app. So a page
/// that is not in use has a shield painted over all of it, and the board
/// gets every click, drag and scroll there; a page in use has nothing
/// painted over it at all, not even an outline around it (one stroked
/// rectangle counts as its whole inside), and its frame is four thin
/// strips. Nothing else may paint over a page in use either: see
/// `CanvasLiveLayer`.
class CanvasLiveNodeView extends StatelessWidget {
  /// Creates a [CanvasLiveNodeView] of [node].
  const CanvasLiveNodeView({
    super.key,
    required this.board,
    required this.node,
    required this.inUse,
  });

  /// The board.
  final CanvasBoard board;

  /// The node shown.
  final CanvasNode node;

  /// Whether it takes the pointer now.
  final bool inUse;

  @override
  Widget build(BuildContext context) {
    final t = context.ds;
    // Until the node is in use nothing here takes the pointer: clicks,
    // drags and the wheel go to the board under it.
    return IgnorePointer(
      ignoring: !inUse,
      child: Stack(
        fit: StackFit.expand,
        children: [
          Opacity(
            opacity: node.style.opacity,
            child: Stack(
              fit: StackFit.expand,
              children: [
                // A PDF the board paints shows through: only its wheel and
                // its frame are here.
                if (canvasPagedPdf(node) == null) ColoredBox(color: t.panel),
                SizedBox.expand(
                  child: _LiveContent(
                    // A new address is a new page, not the old one moved on.
                    key: ValueKey(switch (node) {
                      CanvasLinkNode(:final url) => url,
                      CanvasFileNode(:final file) => file,
                      _ => node.id,
                    }),
                    board: board,
                    node: node,
                  ),
                ),
              ],
            ),
          ),
          if (!inUse) ...[
            // Painted, so that the system leaves the pointer with the app
            // here; a fill with no colour at all is not painted.
            const ColoredBox(
              key: canvasLiveShieldKey,
              color: Color(0x01000000),
              child: SizedBox.expand(),
            ),
            // On the web a frame takes the pointer from the browser itself,
            // whatever the widgets say, so an element is put over it until
            // it is in use. Elsewhere this does nothing.
            PointerInterceptor(child: const SizedBox.expand()),
          ] else
            for (final side in AxisDirection.values)
              Positioned(
                key: ValueKey(('live-frame', side)),
                top: side == AxisDirection.down ? null : 0,
                bottom: side == AxisDirection.up ? null : 0,
                left: side == AxisDirection.right ? null : 0,
                right: side == AxisDirection.left ? null : 0,
                width: axisDirectionToAxis(side) == Axis.horizontal
                    ? canvasLiveFrameWidth
                    : null,
                height: axisDirectionToAxis(side) == Axis.vertical
                    ? canvasLiveFrameWidth
                    : null,
                child: ColoredBox(color: t.accent),
              ),
        ],
      ),
    );
  }
}

class _LiveContent extends StatelessWidget {
  const _LiveContent({super.key, required this.board, required this.node});

  final CanvasBoard board;
  final CanvasNode node;

  @override
  Widget build(BuildContext context) {
    final node = this.node;
    final kind = board.liveKindOf(node);
    if (canvasPagedPdf(node) != null) {
      // The page is the board's own painting; here it is only turned.
      return _PageTurner(board: board);
    }
    if (kind == CanvasLiveKind.page) {
      final page = (node as CanvasLinkNode).webUri!;
      if (canvasEmbedSupported && canvasEmbedAllowed(page)) {
        return CanvasEmbedView(uri: page);
      }
      // No webview on this platform, or an address the board will not
      // frame: the browser can still show it.
      return Center(
        child: CcButton(
          variant: CcButtonVariant.secondary,
          onPressed: () => openExternalUrl(page.toString()),
          child: Text(AppLocalizations.of(context).openInBrowser),
        ),
      );
    }
    final (ref, name, mime) = switch (node) {
      CanvasFileNode() => (node.file, node.displayName, node.mime),
      CanvasLinkNode() => (node.url, node.webUri?.pathSegments.last, null),
      _ => ('', null, null),
    };
    final url = board.liveFileUrl(node);
    if (url == null) {
      // Not something this board may fetch: the card under it stays.
      return const SizedBox.shrink();
    }
    return AttachmentPreviewBody(
      attachment: ComposerAttachment(
        id: ref,
        kind: 'file',
        label: name ?? '',
        mimeType:
            mime ??
            (kind == CanvasLiveKind.pdf ? 'application/pdf' : 'video/mp4'),
        remoteUrl: url,
      ),
    );
  }
}

/// The controls of the node in use, over its header band: the pages of a
/// PDF, and giving the pointer back to the board.
class CanvasLiveBar extends StatelessWidget {
  /// Creates a [CanvasLiveBar] for [node].
  const CanvasLiveBar({super.key, required this.board, required this.node});

  /// The board.
  final CanvasBoard board;

  /// The node in use.
  final CanvasNode node;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final node = this.node;
    final box = board.view.rectToScreen(node.rect);
    final pdf = canvasPagedPdf(node);
    final shown = board.images.pageShown(node.id);
    final count = pdf == null ? null : board.images.pageCount(pdf);
    // RTL carve-out: placed in the board's own left-to-right coordinates,
    // its right edge on the node's.
    return Positioned(
      top: box.top - 34,
      right: board.size.width - box.right,
      child: CanvasChromeSurface(
        padding: const EdgeInsets.all(1),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          // RTL carve-out: a pager reads the way its pages turn.
          textDirection: TextDirection.ltr,
          children: [
            if (pdf != null) ...[
              CanvasChip(
                label: l10n.activityPreviousPage,
                icon: AppIcons.chevronLeft,
                size: 30,
                tooltipPlacement: CcTooltipPlacement.top,
                onPressed: shown > 1 ? () => board.turnPage(-1) : null,
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xs),
                child: Text(
                  count == null ? '$shown' : '$shown / $count',
                  style: TextStyle(
                    color: context.ds.muted,
                    fontFeatures: const [FontFeature.tabularFigures()],
                  ),
                ),
              ),
              CanvasChip(
                label: l10n.activityNextPage,
                icon: AppIcons.chevronRight,
                size: 30,
                tooltipPlacement: CcTooltipPlacement.top,
                onPressed: count == null || shown < count
                    ? () => board.turnPage(1)
                    : null,
              ),
              const CanvasBarDivider(),
            ],
            CanvasChip(
              label: l10n.close,
              icon: AppIcons.x,
              size: 30,
              tooltipPlacement: CcTooltipPlacement.top,
              onPressed: board.closeLive,
            ),
          ],
        ),
      ),
    );
  }
}

/// Turns the pages of the PDF in use with the wheel or a two-finger swipe.
///
/// A wheel sends one event per notch and a trackpad dozens per swipe, so
/// travel is added up and a page turns for each notch's worth of it.
class _PageTurner extends StatefulWidget {
  const _PageTurner({required this.board});

  final CanvasBoard board;

  @override
  State<_PageTurner> createState() => _PageTurnerState();
}

class _PageTurnerState extends State<_PageTurner> {
  static const double _perPage = 120;
  double _travel = 0;

  void _scrolled(double dy) {
    // A change of direction starts over.
    _travel = _travel.sign == dy.sign || _travel == 0 ? _travel + dy : dy;
    while (_travel.abs() >= _perPage) {
      widget.board.turnPage(_travel > 0 ? 1 : -1);
      _travel -= _perPage * _travel.sign;
    }
  }

  @override
  Widget build(BuildContext context) => Listener(
    behavior: HitTestBehavior.opaque,
    onPointerSignal: (signal) {
      if (signal is PointerScrollEvent) {
        GestureBinding.instance.pointerSignalResolver.register(
          signal,
          (_) => _scrolled(signal.scrollDelta.dy),
        );
      }
    },
    // A trackpad on the desktop reports a swipe as a pan: fingers moving
    // up scroll down.
    onPointerPanZoomStart: (_) => _travel = 0,
    onPointerPanZoomUpdate: (pan) => _scrolled(-pan.panDelta.dy),
  );
}
