import 'dart:async';

import 'package:cc_domain/features/documents/domain/value_objects/canvas_viewport.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_editor_view.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_viewport_memory.dart';
import 'package:control_center/features/documents/presentation/editor/document_autosaver.dart';
import 'package:control_center/features/documents/presentation/editor/document_canvas_contract.dart';
import 'package:control_center/features/documents/presentation/editor/document_canvas_io.dart';
import 'package:control_center/features/documents/presentation/editor/document_markdown_io.dart'
    show DocumentImageUploadFn;
import 'package:control_center/features/documents/presentation/editor/document_save_status.dart';
import 'package:control_center/features/documents/providers/document_providers.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:flutter/widgets.dart';
import 'package:markdraw/markdraw.dart' hide TextAlign;

/// Excalidraw-compatible collaborative whiteboard powered by `markdraw`.
///
/// Auto-saves `.markdraw` source on scene changes and uploads debounced full-
/// board PNG previews so `@<canvas>` conversation mentions deliver real
/// screenshots to vision-capable agents (and fall back to `.markdraw` text
/// otherwise).
class DocumentCanvasEditor extends StatefulWidget {
  /// Creates a [DocumentCanvasEditor].
  const DocumentCanvasEditor({
    super.key,
    required this.documentId,
    required this.title,
    required this.content,
    required this.currentRevisionId,
    required this.previewRevisionId,
    required this.canEdit,
    required this.onSaveContent,
    this.onUploadPreviewBytes,
    this.onPreviewReady,
    this.initialViewport,
    this.onViewportChanged,
  });

  /// Document identifier.
  final String documentId;
  /// Document title used as default filename when exporting.
  final String title;
  /// The `.markdraw` source as the server last sent it. A newer frame
  /// replaces the board unless it holds unsaved edits.
  final String content;
  /// The revision [content] is the body of.
  final String? currentRevisionId;
  /// The revision the stored PNG preview was rendered from, if any.
  final String? previewRevisionId;
  /// Whether the caller has ReBAC `edit` permission.
  final bool canEdit;
  /// Persists the `.markdraw` source and returns the document's new head
  /// revision.
  final DocumentBodySaver onSaveContent;
  /// Uploads full-board PNG snapshot bytes to workspace BlobStore.
  final DocumentImageUploadFn? onUploadPreviewBytes;
  /// Registers the uploaded preview blob ref with its source revision id.
  final Future<void> Function(String blobRef, String revisionId)? onPreviewReady;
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

/// Exposed state so the header overflow menu can trigger PNG/SVG/Markdraw export.
class DocumentCanvasEditorState extends State<DocumentCanvasEditor>
    implements DocumentCanvasHandle {
  late final MarkdrawController _controller;
  late final DocumentAutosaver _saver;
  late final AppLifecycleListener _lifecycle;
  late final CanvasViewportMemory _viewport;
  Timer? _previewDebounce;
  String? _previewedRevisionId;
  // The board serialized, until the scene changes again: the saver asks for
  // it on every build and every stroke.
  String? _serialized;

  /// Latest serialized `.markdraw` source.
  @override
  String get currentSerialized => _serialized ??= _controller.serializeScene();

  /// Exports `.markdraw` source file for user download.
  @override
  Future<void> exportMarkdraw() => exportCanvasMarkdraw(_controller, widget.title);

  /// Exports full-board PNG snapshot for user download.
  @override
  Future<void> exportPng() => exportCanvasPng(_controller, widget.title);

  /// Exports full-board SVG graphic for user download.
  @override
  Future<void> exportSvg() => exportCanvasSvg(_controller, widget.title);

  /// Exports the board as a one-page PDF.
  @override
  Future<void> exportPdf() => exportCanvasPdf(_controller, widget.title);

  @override
  void initState() {
    super.initState();
    // A board is stored light whatever the theme; the surface recolours it.
    _controller = MarkdrawController();
    _loadScene(widget.content);
    _previewedRevisionId = widget.previewRevisionId;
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
    if (!widget.canEdit && !_controller.viewMode) {
      _controller.toggleViewMode();
    }
    void leaving() {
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
      controller: _controller,
      initial: widget.initialViewport,
      onChanged: (position) => widget.onViewportChanged?.call(position),
    );
  }

  void _onSaverChanged() {
    if (mounted) {
      setState(() {});
    }
  }

  /// Shows [raw] on the board. An empty or unreadable body is an empty
  /// board, never what the board held before.
  void _loadScene(String raw) {
    _serialized = null;
    if (raw.trim().isNotEmpty) {
      try {
        _controller.loadFromContent(raw, '${widget.title}.markdraw');
        return;
      } on Object {
        // Malformed or legacy content: an empty board, below.
      }
    }
    _controller.loadScene(Scene());
  }

  @override
  void didUpdateWidget(DocumentCanvasEditor oldWidget) {
    super.didUpdateWidget(oldWidget);
    _saver
      ..save = widget.onSaveContent
      ..editable = widget.canEdit;
    if (widget.previewRevisionId != oldWidget.previewRevisionId &&
        widget.previewRevisionId != null) {
      _previewedRevisionId = widget.previewRevisionId;
    }
    if ((oldWidget.content != widget.content ||
            oldWidget.currentRevisionId != widget.currentRevisionId) &&
        _saver.offerRemote(widget.content, widget.currentRevisionId)) {
      _loadScene(widget.content);
      _saver.rebase(currentSerialized);
    }
    if (oldWidget.canEdit != widget.canEdit) {
      final wantReadOnly = !widget.canEdit;
      if (_controller.viewMode != wantReadOnly) {
        _controller.toggleViewMode();
      }
    }
  }

  void _loadLatest() {
    _loadScene(widget.content);
    _saver.adoptRemote(
      widget.content,
      widget.currentRevisionId,
      baseline: currentSerialized,
    );
  }

  @override
  void dispose() {
    _lifecycle.dispose();
    _previewDebounce?.cancel();
    _viewport.dispose();
    _saver.removeListener(_onSaverChanged);
    // Whether the head will be left without its picture: the save that
    // makes it is still to come, or its picture was still being waited for.
    final unpictured =
        widget.canEdit &&
        (_saver.isDirty ||
            _saver.status == DocumentSaveStatus.saving ||
            _saver.revisionId != _previewedRevisionId);
    // Serializes the board now and saves it after any save still in flight.
    final saved = _saver.close();
    unawaited(
      leaveCanvasWithPreview(
        controller: _controller,
        saved: saved,
        headRevisionId: () => _saver.isDirty ? null : _saver.revisionId,
        uploadPreviewBytes: unpictured ? widget.onUploadPreviewBytes : null,
        onPreviewReady: widget.onPreviewReady,
      ).whenComplete(_saver.dispose),
    );
    super.dispose();
  }

  void _onSceneChanged(Scene _) {
    _serialized = null;
    if (!widget.canEdit) {
      return;
    }
    _saver.edited();
  }

  /// Renders the board as the PNG that stands in for [revisionId] where a
  /// canvas is mentioned. Only for a revision that has none yet, and only
  /// while the board still is that revision: a picture of newer strokes
  /// filed under an older revision would be a wrong picture.
  void _schedulePreviewCapture(String? revisionId) {
    final upload = widget.onUploadPreviewBytes;
    final ready = widget.onPreviewReady;
    if (!widget.canEdit ||
        revisionId == null ||
        revisionId.isEmpty ||
        revisionId == _previewedRevisionId ||
        upload == null ||
        ready == null) {
      return;
    }
    bool current() =>
        mounted && _saver.revisionId == revisionId && !_saver.isDirty;
    _previewDebounce?.cancel();
    _previewDebounce = Timer(const Duration(milliseconds: 1100), () async {
      if (!current()) {
        return;
      }
      try {
        final ok = await captureAndUploadCanvasPreview(
          controller: _controller,
          revisionId: revisionId,
          uploadPreviewBytes: upload,
          onPreviewReady: ready,
          stillCurrent: current,
        );
        if (ok) {
          _previewedRevisionId = revisionId;
        }
      } on Object {
        // A preview is a convenience. The next save tries again, and the
        // server refuses one filed under a revision that is no longer head.
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final status = _saver.status;
    void importImage() {
      final box = context.findRenderObject() as RenderBox?;
      unawaited(
        importCanvasImages(
          _controller,
          box?.size ?? const Size(900, 600),
          typeLabel: l10n.documentImagesFileType,
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (widget.canEdit && status == DocumentSaveStatus.conflict)
          DocumentConflictBar(
            onKeepMine: () => unawaited(_saver.keepMine()),
            onLoadLatest: _loadLatest,
          ),
        Expanded(
          child: ClipRect(
            child: CanvasImageDropTarget(
              controller: _controller,
              enabled: widget.canEdit,
              child: Directionality(
                // RTL carve-out: 2D whiteboard canvas coordinates are physical LTR.
                textDirection: TextDirection.ltr,
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    _viewport.layout(constraints.biggest);
                    return CanvasEditorView(
                      controller: _controller,
                      canEdit: widget.canEdit,
                      onSave: () => unawaited(_saver.flush()),
                      onExportPng: () => unawaited(exportPng()),
                      onImportImage: importImage,
                      onSceneChanged: _onSceneChanged,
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
