import 'dart:async';

import 'package:cc_domain/features/documents/domain/canvas/canvas_codec.dart';
import 'package:cc_domain/features/documents/domain/value_objects/canvas_viewport.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_blob_images.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_board.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_editor_view.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_viewport_memory.dart';
import 'package:control_center/features/documents/presentation/editor/document_autosaver.dart';
import 'package:control_center/features/documents/presentation/editor/document_canvas_contract.dart';
import 'package:control_center/features/documents/presentation/editor/document_canvas_io.dart';
import 'package:control_center/features/documents/presentation/editor/document_canvas_media.dart';
import 'package:control_center/features/documents/presentation/editor/document_canvas_preview.dart';
import 'package:control_center/features/documents/presentation/editor/document_canvas_upload_transport.dart';
import 'package:control_center/features/documents/presentation/editor/document_markdown_io.dart'
    show DocumentImageUploadFn;
import 'package:control_center/features/documents/presentation/editor/document_save_status.dart';
import 'package:control_center/features/documents/providers/document_providers.dart';
import 'package:flutter/widgets.dart';

/// The whiteboard: a board stored as JSON Canvas (`.canvas`).
///
/// Saves the board as it changes, and uploads a full-board PNG of each saved
/// revision so a canvas mentioned in a conversation reaches an agent that
/// can see as a picture (and as its JSON Canvas text otherwise).
class DocumentCanvasEditor extends StatefulWidget {
  /// Creates a [DocumentCanvasEditor].
  const DocumentCanvasEditor({
    super.key,
    required this.workspaceId,
    required this.documentId,
    required this.title,
    required this.content,
    required this.currentRevisionId,
    required this.previewRevisionId,
    required this.canEdit,
    required this.onSaveContent,
    this.onUploadBlob,
    this.uploads,
    this.onPreviewReady,
    this.initialViewport,
    this.onViewportChanged,
  });

  /// The workspace whose blobs the board's pictures are.
  final String workspaceId;

  /// Document identifier.
  final String documentId;

  /// Document title used as default filename when exporting.
  final String title;

  /// The JSON Canvas body as the server last sent it. A newer frame replaces
  /// the board unless it holds unsaved edits.
  final String content;

  /// The revision [content] is the body of.
  final String? currentRevisionId;

  /// The revision the stored PNG preview was rendered from, if any.
  final String? previewRevisionId;

  /// Whether the caller has ReBAC `edit` permission.
  final bool canEdit;

  /// Persists the body and returns the document's new head revision.
  final DocumentBodySaver onSaveContent;

  /// Stores bytes in the workspace BlobStore: a picture placed on the board,
  /// and the board's own PNG preview.
  final DocumentImageUploadFn? onUploadBlob;

  /// How a file dropped on the board is sent: listed while it is on its
  /// way, where it can be held, tried again or given up.
  final CanvasUploadTransport? uploads;

  /// Registers the uploaded preview blob ref with its source revision id.
  final Future<void> Function(String blobRef, String revisionId)?
  onPreviewReady;

  /// Where the caller last looked on this board, restored once when the
  /// board first lays out. Later values are ignored: the board is theirs to
  /// move from then on.
  final CanvasViewport? initialViewport;

  /// Remembers where the caller is looking, a moment after they stop moving
  /// and again when they leave.
  final ValueChanged<CanvasViewport>? onViewportChanged;

  @override
  State<DocumentCanvasEditor> createState() => DocumentCanvasEditorState();
}

/// Exposed state so the header overflow menu can trigger the exports.
class DocumentCanvasEditorState extends State<DocumentCanvasEditor>
    implements DocumentCanvasHandle {
  final CanvasBoard _board = CanvasBoard();
  late final DocumentAutosaver _saver;
  late final AppLifecycleListener _lifecycle;
  late final CanvasViewportMemory _viewport;
  late final CanvasPreviewCapture _preview = CanvasPreviewCapture(
    board: _board,
    previewedRevisionId: widget.previewRevisionId,
    isCurrent: (revisionId) =>
        mounted && _saver.revisionId == revisionId && !_saver.isDirty,
  );
  // The board serialized, until it changes again: the saver asks for it on
  // every build and every stroke.
  String? _serialized;

  @override
  String get currentSerialized =>
      _serialized ??= CanvasCodec.encode(_board.document);
  @override
  Future<void> exportCanvas() => exportCanvasFile(_board, widget.title);
  @override
  Future<void> exportPng() => exportCanvasPng(_board, widget.title);
  @override
  Future<void> exportSvg() => exportCanvasSvg(_board, widget.title);
  @override
  Future<void> exportPdf() => exportCanvasPdf(_board, widget.title);

  @override
  void initState() {
    super.initState();
    _load(widget.content);
    _board
      ..readOnly = !widget.canEdit
      ..onDocumentChanged = _onBoardChanged;
    _saver = DocumentAutosaver(
      content: widget.content,
      revisionId: widget.currentRevisionId,
      // The board writes a body back in its own form. Opening a document is
      // not an edit, so that form is what "saved" means here.
      baseline: currentSerialized,
      read: () => currentSerialized,
      save: widget.onSaveContent,
      isConflict: isDocumentConflict,
      debounce: const Duration(milliseconds: 700),
      onSaved: (revisionId, _) => _schedulePreviewCapture(revisionId),
    )..editable = widget.canEdit;
    _saver.addListener(_onSaverChanged);
    void leaving() {
      // Text still being typed is part of what is saved.
      _board.commitPending();
      unawaited(_saver.flush());
      _viewport.flush();
    }

    _lifecycle = AppLifecycleListener(
      onInactive: leaving,
      onHide: leaving,
      onPause: leaving,
    );
    _schedulePreviewCapture(widget.currentRevisionId);
    _viewport = CanvasViewportMemory(
      board: _board,
      initial: widget.initialViewport,
      onChanged: (position) => widget.onViewportChanged?.call(position),
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    bindCanvasMedia(context, widget.workspaceId, _board.images);
  }

  void _onSaverChanged() {
    if (mounted) {
      setState(() {});
    }
  }

  /// Shows [raw] on the board. An empty or unreadable body is an empty
  /// board, never what the board held before.
  void _load(String raw) {
    _serialized = null;
    _board.load(CanvasCodec.parse(raw).document);
  }

  @override
  void didUpdateWidget(DocumentCanvasEditor oldWidget) {
    super.didUpdateWidget(oldWidget);
    _saver
      ..save = widget.onSaveContent
      ..editable = widget.canEdit;
    _board.readOnly = !widget.canEdit;
    if (widget.previewRevisionId != oldWidget.previewRevisionId &&
        widget.previewRevisionId != null) {
      _preview.previewedRevisionId = widget.previewRevisionId;
    }
    if ((oldWidget.content != widget.content ||
            oldWidget.currentRevisionId != widget.currentRevisionId) &&
        _saver.offerRemote(widget.content, widget.currentRevisionId)) {
      _load(widget.content);
      _saver.rebase(currentSerialized);
    }
  }

  void _loadLatest() {
    _load(widget.content);
    _saver.adoptRemote(
      widget.content,
      widget.currentRevisionId,
      baseline: currentSerialized,
    );
  }

  @override
  void dispose() {
    _lifecycle.dispose();
    _preview.cancel();
    _viewport.dispose();
    _saver.removeListener(_onSaverChanged);
    _board
      ..commitPending()
      ..onDocumentChanged = null;
    _serialized = null;
    // Whether the head will be left without its picture: the save that
    // makes it is still to come, or its picture was still being waited for.
    final unpictured =
        widget.canEdit &&
        (_saver.isDirty ||
            _saver.status == DocumentSaveStatus.saving ||
            _saver.revisionId != _preview.previewedRevisionId);
    // Serializes the board now and saves it after any save still in flight.
    final saved = _saver.close();
    unawaited(
      leaveCanvasWithPreview(
        board: _board,
        saved: saved,
        headRevisionId: () => _saver.isDirty ? null : _saver.revisionId,
        uploadPreviewBytes: unpictured ? widget.onUploadBlob : null,
        onPreviewReady: widget.onPreviewReady,
      ).whenComplete(_saver.dispose),
    );
    super.dispose();
  }

  void _onBoardChanged() {
    _serialized = null;
    if (widget.canEdit) {
      _saver.edited();
    }
  }

  /// Takes the picture of [revisionId] once the board has settled on it.
  void _schedulePreviewCapture(String? revisionId) => _preview.schedule(
    revisionId,
    upload: widget.canEdit ? widget.onUploadBlob : null,
    ready: widget.onPreviewReady,
  );

  @override
  Widget build(BuildContext context) {
    final upload = widget.canEdit ? widget.onUploadBlob : null;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (widget.canEdit && _saver.status == DocumentSaveStatus.conflict)
          DocumentConflictBar(
            onKeepMine: () => unawaited(_saver.keepMine()),
            onLoadLatest: _loadLatest,
          ),
        Expanded(
          child: ClipRect(
            child: CanvasFileDropTarget(
              board: _board,
              upload: upload,
              transport: widget.uploads,
              builder: (context, uploads, importImages) => Directionality(
                // RTL carve-out: 2D whiteboard canvas coordinates are physical LTR.
                textDirection: TextDirection.ltr,
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    _board.size = constraints.biggest;
                    _viewport.layout(constraints.biggest);
                    return CanvasEditorView(
                      board: _board,
                      canEdit: widget.canEdit,
                      onSave: () => unawaited(_saver.flush()),
                      onExportPng: () => unawaited(exportPng()),
                      onImportImage: importImages,
                      uploads: uploads,
                    );
                  },
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
