import 'dart:async';
import 'dart:typed_data';

import 'package:control_center/features/documents/presentation/editor/canvas/canvas_board.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_export.dart';
import 'package:control_center/features/documents/presentation/editor/document_markdown_io.dart'
    show DocumentImageUploadFn;

/// Takes the picture that stands in for a board's revision where the canvas
/// is mentioned: a moment after a save lands, for a revision that has none.
class CanvasPreviewCapture {
  /// Creates the capture for [board].
  CanvasPreviewCapture({
    required this.board,
    required this.previewedRevisionId,
    required this.isCurrent,
  });

  /// The board.
  final CanvasBoard board;

  /// The revision the stored picture was rendered from, if any.
  String? previewedRevisionId;

  /// Whether the board still is the given revision, with nothing unsaved. A
  /// picture of newer strokes filed under an older revision would be a
  /// wrong picture.
  final bool Function(String revisionId) isCurrent;

  Timer? _debounce;

  /// Renders the board as the PNG for [revisionId], unless that revision
  /// has its picture or either callback is missing.
  void schedule(
    String? revisionId, {
    required DocumentImageUploadFn? upload,
    required Future<void> Function(String blobRef, String revisionId)? ready,
  }) {
    if (revisionId == null ||
        revisionId.isEmpty ||
        revisionId == previewedRevisionId ||
        upload == null ||
        ready == null) {
      return;
    }
    bool current() => isCurrent(revisionId);
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 1100), () async {
      if (!current()) {
        return;
      }
      try {
        final ok = await captureAndUploadCanvasPreview(
          board: board,
          revisionId: revisionId,
          uploadPreviewBytes: upload,
          onPreviewReady: ready,
          stillCurrent: current,
        );
        if (ok) {
          previewedRevisionId = revisionId;
        }
      } on Object {
        // A preview is a convenience. The next save tries again, and the
        // server refuses one filed under a revision that is no longer head.
      }
    });
  }

  /// Drops a capture still waiting.
  void cancel() => _debounce?.cancel();
}

/// Renders a full-board PNG preview and registers its `blobRef` against
/// [revisionId]. [stillCurrent] is asked again after the render and after the
/// upload: a picture that took long enough for the board to move on is
/// dropped instead of being filed under the revision it no longer shows.
Future<bool> captureAndUploadCanvasPreview({
  required CanvasBoard board,
  required String revisionId,
  required DocumentImageUploadFn uploadPreviewBytes,
  required Future<void> Function(String blobRef, String revisionId)
  onPreviewReady,
  required bool Function() stillCurrent,
}) async {
  final png = await canvasToPng(board);
  if (png == null || !stillCurrent()) {
    return false;
  }
  final blobRef = await uploadPreviewBytes(
    png.bytes,
    'canvas-preview.png',
    'image/png',
  );
  if (blobRef == null || !stillCurrent()) {
    return false;
  }
  await onPreviewReady(blobRef, revisionId);
  return true;
}

/// Ends [board] as its editor closes, leaving the head revision with its
/// picture.
///
/// A save clears the stored picture, and the editor only takes a new one a
/// moment after the save lands. Someone who draws and leaves at once would
/// leave a board with no picture until it is opened again. So the board is
/// rendered here, before it goes, and filed once [saved] (the editor's last
/// save) has landed, under what [headRevisionId] then answers: null when
/// that save failed, and nothing is filed.
///
/// A null [uploadPreviewBytes] or [onPreviewReady] only disposes.
Future<void> leaveCanvasWithPreview({
  required CanvasBoard board,
  required Future<void> saved,
  required String? Function() headRevisionId,
  required DocumentImageUploadFn? uploadPreviewBytes,
  required Future<void> Function(String blobRef, String revisionId)?
  onPreviewReady,
}) async {
  Uint8List? bytes;
  try {
    if (uploadPreviewBytes != null && onPreviewReady != null) {
      bytes = (await canvasToPng(board))?.bytes;
    }
  } on Object {
    // A picture is a convenience; the save below is not.
  } finally {
    board.dispose();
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
