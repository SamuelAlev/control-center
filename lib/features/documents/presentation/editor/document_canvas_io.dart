import 'dart:typed_data';

import 'package:control_center/features/documents/presentation/editor/document_canvas_pdf.dart';
import 'package:control_center/features/documents/presentation/editor/document_markdown_io.dart'
    show DocumentImageUploadFn, documentFileSlug;
import 'package:control_center/shared/widgets/attachments/local_media.dart';
import 'package:control_center/shared/widgets/composer/attachments/composer_drop_target.dart';
import 'package:file_selector/file_selector.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/widgets.dart';
import 'package:markdraw/markdraw.dart';

/// Exports the `.markdraw` source of [controller] for user download.
Future<void> exportCanvasMarkdraw(
  MarkdrawController controller,
  String title,
) async {
  final text = controller.serializeScene();
  final fileName = '${documentFileSlug(title, fallback: 'canvas')}.markdraw';
  if (kIsWeb) {
    downloadFile(fileName, text);
    return;
  }
  final loc = await getSaveLocation(suggestedName: fileName);
  if (loc != null) {
    await writeStringToFile(loc.path, text);
  }
}

/// Exports a full-board 2x PNG snapshot of [controller] for user download.
Future<void> exportCanvasPng(
  MarkdrawController controller,
  String title,
) async {
  final bytes = await controller.exportPng(scale: 2, selectedOnly: false);
  if (bytes == null || bytes.isEmpty) {
    return;
  }
  final fileName = '${documentFileSlug(title, fallback: 'canvas')}.png';
  if (kIsWeb) {
    downloadBytes(fileName, bytes, mimeType: 'image/png');
    return;
  }
  final loc = await getSaveLocation(suggestedName: fileName);
  if (loc != null) {
    await writeBytesToFile(loc.path, bytes);
  }
}

/// Exports the full board as a one-page PDF sized to the drawing.
Future<void> exportCanvasPdf(
  MarkdrawController controller,
  String title,
) async {
  final png = await controller.exportPng(scale: 2, selectedOnly: false);
  if (png == null || png.isEmpty) {
    return;
  }
  final bytes = await canvasPngToPdf(png, scale: 2);
  final fileName = '${documentFileSlug(title, fallback: 'canvas')}.pdf';
  if (kIsWeb) {
    downloadBytes(fileName, bytes, mimeType: 'application/pdf');
    return;
  }
  final loc = await getSaveLocation(suggestedName: fileName);
  if (loc != null) {
    await writeBytesToFile(loc.path, bytes);
  }
}

/// Exports a full-board SVG graphic of [controller] for user download.
Future<void> exportCanvasSvg(
  MarkdrawController controller,
  String title,
) async {
  final svg = controller.exportSvg(selectedOnly: false);
  if (svg.isEmpty) {
    return;
  }
  final fileName = '${documentFileSlug(title, fallback: 'canvas')}.svg';
  if (kIsWeb) {
    downloadFile(fileName, svg);
    return;
  }
  final loc = await getSaveLocation(suggestedName: fileName);
  if (loc != null) {
    await writeStringToFile(loc.path, svg);
  }
}

/// Imports image files onto [controller] centered in [viewportSize].
Future<void> importCanvasImages(
  MarkdrawController controller,
  Size viewportSize, {
  required String typeLabel,
}) async {
  final files = await openFiles(
    acceptedTypeGroups: [
      XTypeGroup(
        label: typeLabel,
        extensions: const ['png', 'jpg', 'jpeg', 'webp'],
      ),
    ],
  );
  for (final f in files) {
    final bytes = await f.readAsBytes();
    await controller.importImage(bytes, f.name, viewportSize);
  }
}

/// The pictures a board takes, by media type, with the extension markdraw
/// reads the type back from. The same set the picker offers.
const Map<String, String> _canvasImageExtensions = {
  'image/png': 'png',
  'image/jpeg': 'jpg',
  'image/webp': 'webp',
};

/// Places the pictures of [drop] on [controller] where they were let go, or
/// in the middle of [viewportSize] when the drop names no spot. Anything that
/// is not a picture the board can show is left out.
Future<void> importDroppedCanvasImages(
  MarkdrawController controller,
  ComposerDrop drop,
  Size viewportSize,
) async {
  var at = drop.position ?? viewportSize.center(Offset.zero);
  for (final attachment in drop.attachments) {
    final extension = _canvasImageExtensions[attachment.mimeType];
    if (extension == null) {
      continue;
    }
    final path = attachment.path;
    final bytes =
        attachment.bytes ??
        (path == null
            ? null
            : await readLocalBytes(path, maxBytes: kMaxDroppedImageBytes));
    if (bytes == null || bytes.isEmpty) {
      continue;
    }
    try {
      // The controller centres a picture in the size it is handed, so a size
      // twice the drop point puts the picture's centre on that point.
      await controller.importImage(
        bytes is Uint8List ? bytes : Uint8List.fromList(bytes),
        'dropped.$extension',
        Size(at.dx * 2, at.dy * 2),
      );
    } on Object {
      // Named as a picture, not decodable as one.
      continue;
    }
    // Several pictures let go together fan out instead of hiding each other.
    at += const Offset(24, 24);
  }
}

/// Takes pictures dragged onto the board from the OS.
///
/// Wraps the board's own box and nothing else, so a drop's position is
/// already in the board's screen coordinates.
class CanvasImageDropTarget extends StatelessWidget {
  /// Creates a [CanvasImageDropTarget].
  const CanvasImageDropTarget({
    super.key,
    required this.controller,
    required this.enabled,
    required this.child,
  });

  /// The board the pictures land on.
  final MarkdrawController controller;

  /// Whether the board takes drops: false for a reader.
  final bool enabled;

  /// The board.
  final Widget child;

  @override
  Widget build(BuildContext context) => ComposerDropTarget(
    enabled: enabled,
    onDrop: (drop) => importDroppedCanvasImages(
      controller,
      drop,
      context.size ?? const Size(900, 600),
    ),
    child: child,
  );
}

/// Renders a full-board PNG preview and registers its `blobRef` against
/// [revisionId]. [stillCurrent] is asked again after the render and after the
/// upload: a picture that took long enough for the board to move on is
/// dropped instead of being filed under the revision it no longer shows.
Future<bool> captureAndUploadCanvasPreview({
  required MarkdrawController controller,
  required String revisionId,
  required DocumentImageUploadFn uploadPreviewBytes,
  required Future<void> Function(String blobRef, String revisionId)
  onPreviewReady,
  required bool Function() stillCurrent,
}) async {
  final bytes = await controller.exportPng(scale: 2, selectedOnly: false);
  if (bytes == null || bytes.isEmpty || !stillCurrent()) {
    return false;
  }
  final blobRef = await uploadPreviewBytes(
    bytes,
    'canvas-preview.png',
    'image/png',
  );
  if (blobRef == null || !stillCurrent()) {
    return false;
  }
  await onPreviewReady(blobRef, revisionId);
  return true;
}

/// Ends a board's [controller] as its editor closes, leaving the head
/// revision with its picture.
///
/// A save clears the stored picture, and the editor only takes a new one a
/// moment after the save lands. Someone who draws and leaves at once would
/// leave a board with no picture until it is opened again. So the board is
/// rendered here, before the controller goes, and filed once [saved] (the
/// editor's last save) has landed, under what [headRevisionId] then answers:
/// null when that save failed, and nothing is filed.
///
/// A null [uploadPreviewBytes] or [onPreviewReady] only disposes.
Future<void> leaveCanvasWithPreview({
  required MarkdrawController controller,
  required Future<void> saved,
  required String? Function() headRevisionId,
  required DocumentImageUploadFn? uploadPreviewBytes,
  required Future<void> Function(String blobRef, String revisionId)?
  onPreviewReady,
}) async {
  Uint8List? bytes;
  try {
    if (uploadPreviewBytes != null && onPreviewReady != null) {
      bytes = await controller.exportPng(scale: 2, selectedOnly: false);
    }
  } on Object {
    // A picture is a convenience; the save below is not.
  } finally {
    controller.dispose();
  }
  await saved;
  final revisionId = headRevisionId();
  if (bytes == null || bytes.isEmpty || revisionId == null) {
    return;
  }
  try {
    final blobRef = await uploadPreviewBytes!(
      bytes,
      'canvas-preview.png',
      'image/png',
    );
    if (blobRef != null) {
      await onPreviewReady!(blobRef, revisionId);
    }
  } on Object {
    // The server refuses a picture of a revision that is no longer head.
  }
}
