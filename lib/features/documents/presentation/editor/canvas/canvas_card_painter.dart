import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:cc_domain/features/documents/domain/canvas/canvas_geometry.dart';
import 'package:cc_domain/features/documents/domain/canvas/canvas_node.dart';
import 'package:cc_domain/features/documents/domain/canvas/canvas_style.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_board_media.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_scene_painter.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_text_layout.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_view.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:flutter/widgets.dart';

/// Paints a file node: a picture as itself; a video, a PDF or any other
/// file as a card with its name.
///
/// Only a picture is fetched to be painted, and only a workspace blob ever
/// is: a file value that is a path or an address stays a name on a card.
void paintCanvasFile(
  Canvas canvas,
  CanvasFileNode node,
  CanvasScene scene,
  double alpha,
) {
  final kind = node.kind;
  if (node.isBlob && kind == CanvasMediaKind.image) {
    if (_paintPicture(canvas, node, scene.images?.of(node.file), alpha)) {
      return;
    }
  }
  final live =
      node.isBlob &&
      (kind == CanvasMediaKind.video || kind == CanvasMediaKind.pdf);
  _paintCard(
    canvas,
    node,
    scene,
    alpha,
    title: node.displayName,
    detail: live ? null : node.subpath ?? node.mime,
    mark: !live
        ? null
        : kind == CanvasMediaKind.video
        ? AppIcons.play
        : AppIcons.fileText,
  );
  if (live && kind == CanvasMediaKind.pdf) {
    _paintPdfPage(canvas, node, scene, alpha);
  }
}

/// Paints the page a PDF node is turned to over the card's content area: a
/// picture the server rendered at about the size it is shown, so the PDF
/// itself is never fetched to draw the board.
void _paintPdfPage(
  Canvas canvas,
  CanvasFileNode node,
  CanvasScene scene,
  double alpha,
) {
  final images = scene.images;
  final area = canvasLiveContentRect(node.rect).rect;
  if (images == null || area.isEmpty) {
    return;
  }
  // The scale the board is drawn at, doubled for a dense screen: what is
  // shown small is asked for small.
  final zoom = canvas.getTransform()[0].abs();
  final onScreen = area.longestSide * zoom * 2;
  if (onScreen < 64) {
    return;
  }
  final page = images.pageOf(node.file, images.pageShown(node.id), onScreen);
  if (page == null) {
    return;
  }
  final fitted = applyBoxFit(
    BoxFit.contain,
    Size(page.width.toDouble(), page.height.toDouble()),
    area.size,
  );
  canvas
    ..drawRect(area, Paint()..color = scene.theme.card.withValues(alpha: alpha))
    ..drawImageRect(
      page,
      Offset.zero & fitted.source,
      Alignment.center.inscribe(fitted.destination, area),
      Paint()
        ..filterQuality = FilterQuality.medium
        ..color = Color.fromRGBO(0, 0, 0, alpha),
    );
}

/// Paints a link node: a card naming the address. An embedded address is
/// the same card with a header band, over which an open board lays the
/// page, the player or the viewer; one that is a picture is painted as the
/// picture, fetched through the media proxy.
void paintCanvasLink(
  Canvas canvas,
  CanvasLinkNode node,
  CanvasScene scene,
  double alpha,
) {
  final uri = node.webUri;
  final embedded = node.embed && uri != null;
  final media = embedded ? node.mediaKind : null;
  if (embedded && media == CanvasMediaKind.image) {
    if (_paintPicture(canvas, node, scene.images?.of(node.url), alpha)) {
      return;
    }
  }
  final host = uri?.host ?? Uri.tryParse(node.url)?.host ?? '';
  _paintCard(
    canvas,
    node,
    scene,
    alpha,
    title: host.isEmpty ? node.url : host,
    detail: host.isEmpty || embedded ? null : node.url,
    mark: !embedded
        ? null
        : switch (media) {
            CanvasMediaKind.video => AppIcons.play,
            CanvasMediaKind.pdf => AppIcons.fileText,
            _ => AppIcons.globe,
          },
  );
}

/// Draws [image] over the whole of [node]. False when there is none yet.
bool _paintPicture(
  Canvas canvas,
  CanvasNode node,
  ui.Image? image,
  double alpha,
) {
  if (image == null) {
    return false;
  }
  canvas.drawImageRect(
    image,
    Rect.fromLTWH(0, 0, image.width.toDouble(), image.height.toDouble()),
    node.rect.rect,
    Paint()
      ..filterQuality = FilterQuality.medium
      ..color = Color.fromRGBO(0, 0, 0, alpha),
  );
  return true;
}

void _paintCard(
  Canvas canvas,
  CanvasNode node,
  CanvasScene scene,
  double alpha, {
  required String title,
  String? detail,
  IconData? mark,
}) {
  final theme = scene.theme;
  final frame = node.rect.rect;
  final line = theme.color(node.color, fallback: const Color(0xFFA7AFB7));
  canvas
    ..drawRect(frame, Paint()..color = theme.card.withValues(alpha: alpha))
    ..drawRect(
      frame,
      Paint()
        ..color = line.withValues(alpha: alpha)
        ..style = PaintingStyle.stroke
        ..strokeWidth = node.style.strokeWidth,
    );
  final content = mark == null ? null : canvasLiveContentRect(node.rect);
  if (content != null && content.height > 0) {
    // The header band: the board's own, whatever is laid over the rest.
    canvas.drawLine(
      Offset(frame.left, content.top),
      Offset(frame.right, content.top),
      Paint()
        ..color = line.withValues(alpha: 0.5 * alpha)
        ..strokeWidth = 1,
    );
  }
  final inner = canvasTextBox(CanvasShape.rectangle, node.rect);
  final box = content == null
      ? inner
      : CanvasRect(
          inner.x,
          node.rect.y + 7,
          inner.width,
          math.max(0, canvasLiveHeader - 10),
        );
  if (box.width < 24 || box.height < 12) {
    return;
  }
  canvas
    ..save()
    ..clipRect(box.rect);
  var top = box.top;
  if (title.isNotEmpty) {
    final painter = scene.layouts.layout(
      title,
      theme
          .textStyle(
            CanvasFont.normal,
            content == null
                ? node.style.fontSize
                : math.min(node.style.fontSize, 15),
            theme.ink.withValues(alpha: alpha),
          )
          .copyWith(fontWeight: FontWeight.w600),
      maxWidth: box.width,
      markdown: false,
      maxLines: 1,
    )..paint(canvas, Offset(box.left, top));
    top += painter.height + 2;
  }
  if (detail != null && detail.isNotEmpty) {
    scene.layouts
        .layout(
          detail,
          theme.textStyle(
            CanvasFont.code,
            node.style.fontSize * 0.75,
            theme.muted.withValues(alpha: alpha),
          ),
          maxWidth: box.width,
          markdown: false,
          // An address is one line, cut where the card ends.
          maxLines: 1,
        )
        .paint(canvas, Offset(box.left, top));
  }
  canvas.restore();
  if (content != null &&
      math.min(content.width, content.height) >= _markRadius * 2 + 12) {
    _paintMark(canvas, content.rect.center, mark!, scene, alpha);
  }
}

const double _markRadius = 20;

/// The round mark in the middle of a card that shows a page, a video or a
/// PDF: what is seen while the real thing is not laid over it (a small or
/// far-off card, a past revision, an exported picture).
void _paintMark(
  Canvas canvas,
  Offset centre,
  IconData icon,
  CanvasScene scene,
  double alpha,
) {
  final theme = scene.theme;
  canvas.drawCircle(
    centre,
    _markRadius,
    Paint()..color = theme.ink.withValues(alpha: 0.86 * alpha),
  );
  final glyph = scene.layouts.layout(
    String.fromCharCode(icon.codePoint),
    TextStyle(
      fontFamily: icon.fontFamily,
      package: icon.fontPackage,
      fontSize: 18,
      height: 1,
      color: theme.card.withValues(alpha: alpha),
    ),
    markdown: false,
  );
  glyph.paint(canvas, centre - Offset(glyph.width / 2, glyph.height / 2));
}
