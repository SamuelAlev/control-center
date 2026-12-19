import 'package:control_center/features/documents/presentation/editor/canvas/canvas_revision_preview.dart'
    deferred as preview;
import 'package:control_center/features/documents/presentation/editor/document_canvas_contract.dart';
import 'package:control_center/features/documents/presentation/editor/document_canvas_editor.dart'
    deferred as editor;

// The web variant of the Canvas library seam: the editor and the revision
// preview are deferred, so their code is fetched the first time a board is
// opened and stays out of `main.dart.js`. Native builds use
// `canvas_library_io.dart` (a deferred `loadLibrary()` never completes under
// the Flutter engine outside the web).

Future<void>? _loading;
bool _loaded = false;

/// Whether the builders below may be called.
bool get canvasLibraryLoaded => _loaded;

/// Fetches the Canvas code. A failed fetch is forgotten, so calling again
/// tries again.
Future<void> loadCanvasLibrary() {
  if (_loaded) {
    return Future<void>.value();
  }
  return _loading ??=
      Future.wait<void>([editor.loadLibrary(), preview.loadLibrary()])
          .then<void>((_) {
            _loaded = true;
          })
          .whenComplete(() {
            _loading = null;
          });
}

/// The Canvas editor constructor. Only after [loadCanvasLibrary] completed.
///
/// Spelled out, not torn off: a constructor reached through a deferred prefix
/// has no tear-off.
DocumentCanvasEditorBuilder get canvasEditorBuilder =>
    ({
      key,
      required workspaceId,
      required documentId,
      required title,
      required content,
      required currentRevisionId,
      required previewRevisionId,
      required canEdit,
      required onSaveContent,
      onUploadBlob,
      uploads,
      onPreviewReady,
      initialViewport,
      onViewportChanged,
    }) => editor.DocumentCanvasEditor(
      key: key,
      workspaceId: workspaceId,
      documentId: documentId,
      title: title,
      content: content,
      currentRevisionId: currentRevisionId,
      previewRevisionId: previewRevisionId,
      canEdit: canEdit,
      onSaveContent: onSaveContent,
      onUploadBlob: onUploadBlob,
      uploads: uploads,
      onPreviewReady: onPreviewReady,
      initialViewport: initialViewport,
      onViewportChanged: onViewportChanged,
    );

/// The revision preview constructor. Only after [loadCanvasLibrary] completed.
CanvasRevisionPreviewBuilder get canvasRevisionPreviewBuilder =>
    ({key, required workspaceId, required source, required semanticLabel}) =>
        preview.CanvasRevisionPreview(
          key: key,
          workspaceId: workspaceId,
          source: source,
          semanticLabel: semanticLabel,
        );
