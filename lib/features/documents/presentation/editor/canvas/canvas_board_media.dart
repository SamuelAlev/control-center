import 'dart:math' as math;

import 'package:cc_domain/features/documents/domain/canvas/canvas_address.dart';
import 'package:cc_domain/features/documents/domain/canvas/canvas_edge.dart';
import 'package:cc_domain/features/documents/domain/canvas/canvas_fill.dart';
import 'package:cc_domain/features/documents/domain/canvas/canvas_geometry.dart';
import 'package:cc_domain/features/documents/domain/canvas/canvas_node.dart';
import 'package:cc_domain/features/documents/domain/canvas/canvas_style.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_board.dart';
import 'package:flutter/widgets.dart';

/// The height, in board pixels, of the band at the top of a card that shows
/// a page, a video or a PDF. The band is always the board's own: it names
/// the node and is where the node is picked up and moved.
const double canvasLiveHeader = 34;

/// What a node shows where it sits, beyond what the board paints.
enum CanvasLiveKind {
  /// A web page, in a frame.
  page,

  /// A video, in a player.
  video,

  /// A PDF, in a viewer.
  pdf,
}

/// The part of a live node's box its page, player or viewer fills: all of
/// it under the header band, inside the outline.
CanvasRect canvasLiveContentRect(CanvasRect rect) => CanvasRect(
  rect.x + 1,
  rect.y + canvasLiveHeader,
  math.max(0, rect.width - 2),
  math.max(0, rect.height - canvasLiveHeader - 1),
);

/// The PDF [node] shows page by page, painted by the board from pictures
/// the server renders: a PDF the workspace holds. Null for anything else.
String? canvasPagedPdf(CanvasNode node) =>
    node is CanvasFileNode && node.isBlob && node.kind == CanvasMediaKind.pdf
    ? node.file
    : null;

/// Whether [node] takes a fill: an outlined shape, a group, or a pen stroke
/// that closes (or already holds one).
bool canvasTakesFill(CanvasNode node) => switch (node) {
  CanvasTextNode(:final style) => style.shape != CanvasShape.none,
  CanvasGroupNode() => true,
  CanvasStrokeNode() => node.style.isFilled || strokeEncloses(node),
  CanvasFileNode() || CanvasLinkNode() => false,
};

/// The bucket, and the pages, videos and PDFs a board shows where they sit.
///
/// The board paints each of those as a card. On an open board the real
/// thing is laid over the card while it is in view: a video or a PDF from
/// the workspace's own blobs or through the media proxy, a page in a frame
/// that gets nothing of the app. One of them at a time takes the pointer,
/// once it is clicked; until then the board under it still pans and zooms.
extension CanvasBoardMedia on CanvasBoard {
  /// Pours [bucketColor] into what is at [p]. Returns whether anything
  /// changed.
  bool fillAt(CanvasPoint p) {
    if (readOnly) {
      return false;
    }
    final id = canvasFillTargetAt(document, p);
    final node = id == null ? null : document.node(id);
    if (node == null) {
      return false;
    }
    final color = bucketColor;
    if (node.style.background == color) {
      return false;
    }
    apply(
      document.putNode(
        node.withBase(
          style: node.style.copyWith(
            background: color,
            clearBackground: color == null,
          ),
        ),
      ),
    );
    return true;
  }

  /// What [node] shows where it sits, or null when the board's own
  /// painting is all of it. An embedded address that is a picture is
  /// painted, so it is not live either.
  CanvasLiveKind? liveKindOf(CanvasNode node) {
    final media = switch (node) {
      CanvasLinkNode(:final embed) when embed && node.webUri != null =>
        node.mediaKind,
      CanvasLinkNode() => CanvasMediaKind.other,
      CanvasFileNode() => node.isBlob ? node.kind : CanvasMediaKind.other,
      _ => CanvasMediaKind.other,
    };
    return switch (media) {
      null => CanvasLiveKind.page,
      CanvasMediaKind.video => CanvasLiveKind.video,
      CanvasMediaKind.pdf => CanvasLiveKind.pdf,
      CanvasMediaKind.image || CanvasMediaKind.other => null,
    };
  }

  /// Whether what [node] shows live waits for its viewer to click it
  /// instead of loading when the board opens: a PDF (painted by the board,
  /// or, at an address, a whole file to fetch), and a page on this device
  /// or its network, which a board written by someone else must not make
  /// every viewer's device call unasked.
  bool loadsOnlyWhenAsked(CanvasNode node) => switch (liveKindOf(node)) {
    CanvasLiveKind.pdf => true,
    CanvasLiveKind.page =>
      node is CanvasLinkNode && canvasIsLocalAddress(node.webUri!),
    CanvasLiveKind.video || null => false,
  };

  /// The address the video or PDF of [node] is played from, or null when
  /// it is not one this board may fetch (or the board is not connected).
  String? liveFileUrl(CanvasNode node) => switch (node) {
    CanvasFileNode(:final file) => images.fileUrlOf?.call(file),
    CanvasLinkNode(:final url) => images.fileUrlOf?.call(url),
    _ => null,
  };

  /// Whether [node] has something to show live.
  bool canGoLive(CanvasNode node) => liveKindOf(node) != null;

  /// The most nodes shown live at once: each is a webview or a player.
  static const int maxLiveNodes = 8;

  /// The nodes to lay their page, player or viewer over now: those in view
  /// and large enough on screen to be worth one, nearest the middle of the
  /// view first, [maxLiveNodes] at most. The one in use is always among
  /// them.
  List<CanvasNode> get liveNodes {
    if (size.isEmpty) {
      return const [];
    }
    final screen = (Offset.zero & size).inflate(120);
    final middle = size.center(Offset.zero);
    final found = <(double, CanvasNode)>[];
    for (final node in document.nodes) {
      final kind = liveKindOf(node);
      if (kind == null ||
          (node.id != liveNodeId && loadsOnlyWhenAsked(node)) ||
          // A video this board has no address for stays the card it is.
          (kind == CanvasLiveKind.video && liveFileUrl(node) == null)) {
        continue;
      }
      final box = view.rectToScreen(canvasLiveContentRect(node.rect));
      if (node.id == liveNodeId) {
        found.add((-1, node));
      } else if (box.overlaps(screen) && box.width >= 140 && box.height >= 90) {
        found.add(((box.center - middle).distance, node));
      }
    }
    found.sort((a, b) => a.$1.compareTo(b.$1));
    return [for (final (_, node) in found.take(maxLiveNodes)) node];
  }

  /// The [liveNodes] in the order the board lists them. Each comes with
  /// `above`, the nodes listed after it (and before the next of them) that
  /// lie over something laid on the board under them, and `covered`, the
  /// areas laid over so far.
  ///
  /// A page or a player is laid over the board's painting, so what the
  /// board lists after it would be hidden under it. Those nodes are painted
  /// once more in a layer above it, inside `covered` only: a drawing brought
  /// to the front of a page, or drawn across it, is seen there. An edge goes
  /// with the later of the nodes it joins, and a line joined to nothing is
  /// above them all. A PDF the board paints itself hides nothing and covers
  /// no area.
  List<({CanvasNode node, Set<String> above, List<CanvasRect> covered})>
  get liveLayers {
    final shown = {for (final node in liveNodes) node.id};
    if (shown.isEmpty) {
      return const [];
    }
    final layers =
        <({CanvasNode node, Set<String> above, List<CanvasRect> covered})>[];
    var covered = const <CanvasRect>[];
    // Which layer each node is painted in or above: -1 for the board's own.
    final layerOf = <String, int>{};
    for (final node in document.nodes) {
      layerOf[node.id] = layers.length - (shown.contains(node.id) ? 0 : 1);
      if (shown.contains(node.id)) {
        if (canvasPagedPdf(node) == null) {
          covered = [...covered, canvasLiveContentRect(node.rect)];
        }
        layers.add((node: node, above: <String>{}, covered: covered));
      } else if (layers.isNotEmpty && node is! CanvasGroupNode) {
        final box = node.rect.inflate(node.style.strokeWidth + 2);
        if (covered.any(box.overlaps)) {
          layers.last.above.add(node.id);
        }
      }
    }
    for (final edge in document.edges) {
      final ends = [
        for (final end in [edge.from, edge.to])
          if (end is CanvasAttachedEnd) layerOf[end.nodeId] ?? -1,
      ];
      final layer = ends.isEmpty
          ? layers.length - 1
          : ends.reduce((a, b) => a > b ? a : b);
      final path = layer < 0 ? null : pathOf(edge);
      if (path != null &&
          layers[layer].covered.any(
            path.bounds.inflate(edge.style.strokeWidth + 12).overlaps,
          )) {
        layers[layer].above.add(edge.id);
      }
    }
    return layers;
  }

  /// The node whose page, player or viewer takes the pointer now, or null.
  CanvasNode? get liveNode {
    final id = liveNodeId;
    final node = id == null ? null : document.node(id);
    return node != null && canGoLive(node) ? node : null;
  }

  /// Whether the board point [p] is on what [node] shows live, under its
  /// header band.
  bool onLiveContent(CanvasNode node, CanvasPoint p) =>
      canGoLive(node) && canvasLiveContentRect(node.rect).contains(p);

  /// Hands the pointer to the page, player or viewer of the node [id].
  void showLive(String id) {
    final node = document.node(id);
    if (node == null || !canGoLive(node) || liveNodeId == id) {
      return;
    }
    liveNodeId = id;
    hoverId = null;
    final pdf = canvasPagedPdf(node);
    if (pdf != null) {
      images.loadPageCount(pdf);
    }
    touch();
  }

  /// Turns the PDF in use [by] pages. Returns whether there is one.
  bool turnPage(int by) {
    final node = liveNode;
    final pdf = node == null ? null : canvasPagedPdf(node);
    if (node == null || pdf == null) {
      return false;
    }
    images.showPage(node.id, pdf, images.pageShown(node.id) + by);
    return true;
  }

  /// Takes the pointer back for the board.
  void closeLive() {
    if (liveNodeId != null) {
      liveNodeId = null;
      touch();
    }
  }

  /// Shows the selected link as a page on the board, or as a card again.
  void setLinkEmbedded({required bool embed}) {
    final nodes = selectedNodes;
    if (readOnly || nodes.length != 1) {
      return;
    }
    final link = nodes.single;
    if (link is! CanvasLinkNode || link.locked || link.embed == embed) {
      return;
    }
    closeLive();
    // A page needs room a card does not; a card goes back to card size.
    final centre = link.rect.center;
    final size = embed
        ? CanvasPoint(
            link.rect.width < 400 ? 480 : link.rect.width,
            link.rect.height < 240 ? 320 : link.rect.height,
          )
        : const CanvasPoint(320, 80);
    apply(
      document.putNode(
        link
            .withEmbed(embed: embed)
            .withBase(
              rect: CanvasRect(
                centre.x - size.x / 2,
                centre.y - size.y / 2,
                size.x,
                size.y,
              ),
            ),
      ),
    );
  }
}
