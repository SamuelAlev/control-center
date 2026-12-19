import 'dart:async';
import 'dart:convert' show utf8;
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:cc_domain/features/documents/domain/canvas/canvas_codec.dart';
import 'package:cc_domain/features/documents/domain/canvas/canvas_geometry.dart';
import 'package:cc_domain/features/documents/domain/canvas/canvas_node.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_blob_images.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_board.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_export.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_tool.dart';
import 'package:control_center/features/documents/presentation/editor/document_canvas_pdf.dart';
import 'package:control_center/features/documents/presentation/editor/document_markdown_io.dart'
    show DocumentImageUploadFn, documentFileSlug;
import 'package:file_selector/file_selector.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/widgets.dart';

Future<void> _saveBytes(
  String title,
  String extension,
  String mimeType,
  Uint8List bytes,
) async {
  final name = '${documentFileSlug(title, fallback: 'canvas')}.$extension';
  final file = XFile.fromData(bytes, name: name, mimeType: mimeType);
  if (kIsWeb) {
    // The browser saves it as a download, under the file's own name.
    await file.saveTo(name);
    return;
  }
  final loc = await getSaveLocation(suggestedName: name);
  if (loc != null) {
    await file.saveTo(loc.path);
  }
}

Future<void> _saveText(
  String title,
  String extension,
  String mimeType,
  String text,
) => _saveBytes(title, extension, mimeType, utf8.encode(text));

/// Exports [board] as a JSON Canvas (`.canvas`) file for user download.
Future<void> exportCanvasFile(CanvasBoard board, String title) => _saveText(
  title,
  'canvas',
  'application/json',
  CanvasCodec.encode(board.document),
);

/// Exports a full-board 2x PNG snapshot of [board] for user download.
Future<void> exportCanvasPng(CanvasBoard board, String title) async {
  final png = await canvasToPng(board);
  if (png != null) {
    await _saveBytes(title, 'png', 'image/png', png.bytes);
  }
}

/// Exports the full board as a one-page PDF sized to the drawing.
Future<void> exportCanvasPdf(CanvasBoard board, String title) async {
  final png = await canvasToPng(board);
  if (png == null) {
    return;
  }
  final bytes = await canvasPngToPdf(png.bytes, scale: png.scale);
  await _saveBytes(title, 'pdf', 'application/pdf', bytes);
}

/// Exports a full-board SVG graphic of [board] for user download.
Future<void> exportCanvasSvg(CanvasBoard board, String title) async {
  final svg = await canvasToSvg(board);
  if (svg.isNotEmpty) {
    await _saveText(title, 'svg', 'image/svg+xml', svg);
  }
}

/// The pictures a board takes, by media type. The same set the picker
/// offers.
const Map<String, String> canvasImageTypes = {
  'png': 'image/png',
  'jpg': 'image/jpeg',
  'jpeg': 'image/jpeg',
  'webp': 'image/webp',
};

/// The longest side a picture is first shown at, in board pixels.
const double _placedSide = 480;

/// Puts [node], a file that has just been stored, on [board].
///
/// A file can arrive long after it was dropped, while its owner is doing
/// something else. So it waits for a drag in progress to end (whose own
/// steps would otherwise write over it), and it takes neither the tool in
/// hand nor a selection: it is selected only when nothing else is and the
/// arrow is in hand.
Future<void> putCanvasFile(CanvasBoard board, CanvasNode node) async {
  if (board.inGesture) {
    final idle = Completer<void>();
    void check() {
      if (!board.inGesture) {
        board.removeListener(check);
        idle.complete();
      }
    }

    board.addListener(check);
    await idle.future;
  }
  if (board.readOnly) {
    return;
  }
  final select =
      board.tool == CanvasToolKind.select &&
      board.selection.isEmpty &&
      board.editing == null;
  board.apply(board.document.putNode(node), select: select ? {node.id} : null);
}

/// Puts the picture in [bytes] on [board], centred on [at]: stores it as a
/// workspace blob through [upload] and adds a file node that names the
/// blob. False when the bytes are no picture or the upload was refused.
/// [onHandedOver] is told once the picture has been given to [upload] (or
/// turned away): the moment the next file of a drop can follow it in line.
Future<bool> placeCanvasImage(
  CanvasBoard board,
  Uint8List bytes, {
  required String name,
  required String mimeType,
  required DocumentImageUploadFn upload,
  required CanvasPoint at,
  void Function()? onHandedOver,
}) async {
  final ui.Image image;
  try {
    final codec = await ui.instantiateImageCodec(bytes);
    image = (await codec.getNextFrame()).image;
    codec.dispose();
  } on Object {
    // Named as a picture, not decodable as one.
    onHandedOver?.call();
    return false;
  }
  final stored = upload(bytes, name, mimeType);
  onHandedOver?.call();
  final ref = await stored;
  if (ref == null || !isCanvasBlobRef(ref) || board.readOnly) {
    image.dispose();
    return false;
  }
  final longest = image.width > image.height ? image.width : image.height;
  final scale = longest > _placedSide ? _placedSide / longest : 1.0;
  final width = image.width * scale;
  final height = image.height * scale;
  final node = CanvasFileNode(
    id: board.newId(),
    rect: CanvasRect(
      at.x - width / 2,
      at.y - height / 2,
      width,
      height,
    ).rounded,
    file: ref,
    mime: mimeType,
  );
  // Shown from the bytes at hand, without a trip to the server and back.
  board.images.put(ref, image);
  await putCanvasFile(board, node);
  return true;
}

/// Picks image files and places them on [board], in the middle of the view.
Future<void> importCanvasImages(
  CanvasBoard board, {
  required String typeLabel,
  required DocumentImageUploadFn upload,
}) async {
  final files = await openFiles(
    acceptedTypeGroups: [
      XTypeGroup(label: typeLabel, extensions: canvasImageTypes.keys.toList()),
    ],
  );
  var at = board.view.toBoard(board.size.center(Offset.zero));
  for (final f in files) {
    final type = canvasImageTypes[f.name.split('.').last.toLowerCase()];
    if (type == null) {
      continue;
    }
    final placed = await placeCanvasImage(
      board,
      await f.readAsBytes(),
      name: f.name,
      mimeType: type,
      upload: upload,
      at: at,
    );
    if (placed) {
      // Several pictures picked together fan out instead of hiding each
      // other.
      at = CanvasPoint(at.x + 24, at.y + 24);
    }
  }
}
