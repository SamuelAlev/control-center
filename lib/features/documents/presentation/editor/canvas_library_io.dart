import 'package:control_center/features/documents/presentation/editor/canvas/canvas_revision_preview.dart';
import 'package:control_center/features/documents/presentation/editor/document_canvas_contract.dart';
import 'package:control_center/features/documents/presentation/editor/document_canvas_editor.dart';

// The native variant of the Canvas library seam (see `canvas_library.dart`):
// nothing is deferred, because under the Flutter engine outside the web a
// deferred `loadLibrary()` never completes.

/// Always true: native builds link the Canvas code in.
bool get canvasLibraryLoaded => true;

/// Nothing to fetch.
Future<void> loadCanvasLibrary() => Future<void>.value();

/// The Canvas editor constructor.
DocumentCanvasEditorBuilder get canvasEditorBuilder =>
    DocumentCanvasEditor.new;

/// The revision preview constructor.
CanvasRevisionPreviewBuilder get canvasRevisionPreviewBuilder =>
    CanvasRevisionPreview.new;
