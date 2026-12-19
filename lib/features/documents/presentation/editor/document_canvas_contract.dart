import 'package:cc_domain/features/documents/domain/value_objects/canvas_viewport.dart';
import 'package:control_center/features/documents/presentation/editor/document_autosaver.dart';
import 'package:control_center/features/documents/presentation/editor/document_canvas_upload_transport.dart';
import 'package:control_center/features/documents/presentation/editor/document_markdown_io.dart'
    show DocumentImageUploadFn;
import 'package:flutter/widgets.dart';

/// What the document page asks of a mounted board, without naming the board's
/// own types.
///
/// The Canvas editor and everything it pulls in is a deferred library on
/// web, so nothing outside it may import those files: one eager import puts
/// the whole editor back into `main.dart.js`.
/// `test/features/documents/canvas_deferred_boundary_test.dart` holds that.
abstract interface class DocumentCanvasHandle {
  /// The board as JSON Canvas, as it stands.
  String get currentSerialized;

  /// Exports the board as a `.canvas` file.
  Future<void> exportCanvas();

  /// Exports a full-board PNG for download.
  Future<void> exportPng();

  /// Exports a full-board SVG for download.
  Future<void> exportSvg();

  /// Exports the board as a one-page PDF.
  Future<void> exportPdf();
}

/// Builds the Canvas editor. Mirrors the `DocumentCanvasEditor` constructor,
/// whose state is a [DocumentCanvasHandle].
typedef DocumentCanvasEditorBuilder =
    Widget Function({
      Key? key,
      required String workspaceId,
      required String documentId,
      required String title,
      required String content,
      required String? currentRevisionId,
      required String? previewRevisionId,
      required bool canEdit,
      required DocumentBodySaver onSaveContent,
      DocumentImageUploadFn? onUploadBlob,
      CanvasUploadTransport? uploads,
      Future<void> Function(String blobRef, String revisionId)? onPreviewReady,
      CanvasViewport? initialViewport,
      ValueChanged<CanvasViewport>? onViewportChanged,
    });

/// Builds the read-only picture of a board revision. Mirrors the
/// `CanvasRevisionPreview` constructor.
typedef CanvasRevisionPreviewBuilder =
    Widget Function({
      Key? key,
      required String workspaceId,
      required String source,
      required String semanticLabel,
    });
