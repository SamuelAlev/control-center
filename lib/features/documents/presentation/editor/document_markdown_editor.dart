import 'dart:async';

import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/documents/presentation/editor/document_autosaver.dart';
import 'package:control_center/features/documents/presentation/editor/document_dictation_button.dart';
import 'package:control_center/features/documents/presentation/editor/document_markdown_io.dart';
import 'package:control_center/features/documents/presentation/editor/document_markdown_panes.dart';
import 'package:control_center/features/documents/presentation/editor/document_save_status.dart';
import 'package:control_center/features/documents/presentation/editor/document_slash_menu.dart';
import 'package:control_center/features/documents/presentation/editor/document_text_controller.dart';
import 'package:control_center/features/documents/providers/document_providers.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/widgets/composer/composer_text_controller.dart';
import 'package:control_center/shared/widgets/media_proxy_scope.dart';
import 'package:flutter/widgets.dart';

export 'package:control_center/features/documents/presentation/editor/document_markdown_io.dart'
    show DocumentImageUploadFn;

/// Live Markdown WYSIWYG editor mirroring the chat composer writing experience:
/// inline Markdown syntax highlighting, auto-wrap, smart paste links, list &
/// checklist continuation, Tab/Shift-Tab indentation, `/` block commands,
/// clipboard & drag-drop image uploads, and Edit / Split / Preview modes.
class DocumentMarkdownEditor extends StatefulWidget {
  /// Creates a [DocumentMarkdownEditor].
  const DocumentMarkdownEditor({
    super.key,
    required this.workspaceId,
    required this.documentId,
    required this.initialContent,
    this.currentRevisionId,
    required this.canEdit,
    required this.onSaveContent,
    this.onUploadImage,
    this.onLocalTextChanged,
    this.mediaProxy,
    this.hintText,
  });

  /// Owning workspace identifier (scopes blob image resolution).
  final String workspaceId;

  /// Current document id.
  final String documentId;

  /// The document's body as the server last sent it. A newer frame replaces
  /// the editor's text unless it holds unsaved edits.
  final String initialContent;

  /// The revision [initialContent] is the body of.
  final String? currentRevisionId;

  /// Whether the caller has ReBAC `edit` permission.
  final bool canEdit;

  /// Persists the Markdown source and returns the document's new head
  /// revision.
  final DocumentBodySaver onSaveContent;

  /// Uploads pasted, dropped, or picked image bytes to the workspace BlobStore.
  final DocumentImageUploadFn? onUploadImage;

  /// Optional callback fired on every local edit.
  final ValueChanged<String>? onLocalTextChanged;

  /// Optional media proxy used to resolve `blob:sha256:...` images in preview.
  final MediaProxyConfig? mediaProxy;

  /// Optional localized editor placeholder override.
  final String? hintText;

  @override
  State<DocumentMarkdownEditor> createState() => DocumentMarkdownEditorState();
}

/// Exposed state so parent detail actions can read the latest body.
class DocumentMarkdownEditorState extends State<DocumentMarkdownEditor> {
  late final ComposerTextController _controller;
  late final DocumentAutosaver _saver;
  late final AppLifecycleListener _lifecycle;
  final FocusNode _focusNode = FocusNode();
  late DocumentEditorViewMode _mode;
  DocumentSlashQuery? _slashQuery;
  List<DocumentBlockItem> _slashItems = const [];
  int _slashIndex = 0;

  /// Current plain Markdown text in the editor.
  String get currentContent => _controller.text;

  @override
  void initState() {
    super.initState();
    _mode = widget.canEdit
        ? DocumentEditorViewMode.edit
        : DocumentEditorViewMode.preview;
    _controller = ComposerTextController(text: widget.initialContent);
    _saver = DocumentAutosaver(
      content: widget.initialContent,
      revisionId: widget.currentRevisionId,
      read: () => _controller.text,
      save: widget.onSaveContent,
      isConflict: isDocumentConflict,
    )..editable = widget.canEdit;
    _saver.addListener(_onSaverChanged);
    _controller.addListener(_onTextOrSelectionChanged);
    // Leaving the app must not cost the last half second of typing.
    _lifecycle = AppLifecycleListener(
      onInactive: () => unawaited(_saver.flush()),
      onHide: () => unawaited(_saver.flush()),
      onPause: () => unawaited(_saver.flush()),
    );
  }

  void _onSaverChanged() {
    if (mounted) {
      setState(() {});
    }
  }

  @override
  void didUpdateWidget(DocumentMarkdownEditor oldWidget) {
    super.didUpdateWidget(oldWidget);
    _saver
      ..save = widget.onSaveContent
      ..editable = widget.canEdit;
    if ((oldWidget.initialContent != widget.initialContent ||
            oldWidget.currentRevisionId != widget.currentRevisionId) &&
        _saver.offerRemote(widget.initialContent, widget.currentRevisionId)) {
      _showRemote(widget.initialContent);
    }
    if (oldWidget.canEdit != widget.canEdit && !widget.canEdit) {
      _mode = DocumentEditorViewMode.preview;
    }
  }

  /// Shows [text] from the server where the person was, not at the start:
  /// someone else's edit must not throw the caret to the top.
  void _showRemote(String text) {
    final selection = _controller.selection;
    _controller.value = TextEditingValue(
      text: text,
      selection: selection.isValid
          ? TextSelection(
              baseOffset: selection.baseOffset.clamp(0, text.length),
              extentOffset: selection.extentOffset.clamp(0, text.length),
            )
          : const TextSelection.collapsed(offset: 0),
    );
  }

  void _loadLatest() {
    _saver.adoptRemote(widget.initialContent, widget.currentRevisionId);
    _showRemote(widget.initialContent);
  }

  @override
  void dispose() {
    _lifecycle.dispose();
    _saver.removeListener(_onSaverChanged);
    // Reads the text now and saves it after any save still in flight, on the
    // revision that save returns.
    unawaited(_saver.close().whenComplete(_saver.dispose));
    _controller.removeListener(_onTextOrSelectionChanged);
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  void _onTextOrSelectionChanged() {
    if (!widget.canEdit) {
      return;
    }
    widget.onLocalTextChanged?.call(_controller.text);
    final query = DocumentSlashQuery.detect(_controller.value);
    final filtered = query == null
        ? const <DocumentBlockItem>[]
        : filterDocumentSlashBlocks(
            query.partial,
            AppLocalizations.of(context),
          );
    if (mounted) {
      setState(() {
        _slashQuery = query;
        _slashItems = filtered;
        if (_slashIndex >= filtered.length) {
          _slashIndex = 0;
        }
      });
    }
    _saver.edited();
  }

  @override
  Widget build(BuildContext context) {
    final t = context.designSystem ?? DesignSystemTokens.light();
    final l10n = AppLocalizations.of(context);
    _controller.tokens = t;
    final status = _saver.status;
    final statusLabel = documentSaveStatusLabel(
      l10n,
      status,
      canEdit: widget.canEdit,
    );

    Widget buildEditor() => DocumentMarkdownEditorPane(
      controller: _controller,
      focusNode: _focusNode,
      canEdit: widget.canEdit,
      slashQuery: _slashQuery,
      slashItems: _slashItems,
      slashIndex: _slashIndex,
      onSlashIndexChanged: (i) => setState(() => _slashIndex = i),
      onSlashClose: () => setState(() {
        _slashQuery = null;
        _slashItems = const [];
      }),
      onSlashSelect: (block) {
        insertDocumentSlashBlock(_controller, _slashQuery!, block);
        setState(() {
          _slashQuery = null;
          _slashItems = const [];
        });
        _focusNode.requestFocus();
      },
      uploadImage: widget.onUploadImage,
      hintText: widget.hintText,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        DocumentMarkdownToolbar(
          mode: _mode,
          onModeChanged: (m) => setState(() => _mode = m),
          onFormat: (id) {
            applyDocumentFormat(_controller, id);
            _focusNode.requestFocus();
          },
          onUploadImage: widget.canEdit && widget.onUploadImage != null
              ? () async {
                  await pickAndUploadDocumentImage(
                    _controller,
                    widget.onUploadImage!,
                    typeLabel: l10n.documentImagesFileType,
                  );
                  if (mounted) {
                    _focusNode.requestFocus();
                  }
                }
              : null,
          saveStatusLabel: statusLabel,
          isSaving: status == DocumentSaveStatus.saving,
          hasError:
              widget.canEdit &&
              (status == DocumentSaveStatus.failed ||
                  status == DocumentSaveStatus.conflict),
          showModeToggle: widget.canEdit,
          dictation: widget.canEdit
              ? DocumentDictationButton(
                  controller: _controller,
                  focusNode: _focusNode,
                )
              : null,
        ),
        if (widget.canEdit && status == DocumentSaveStatus.conflict)
          DocumentConflictBar(
            onKeepMine: () => unawaited(_saver.keepMine()),
            onLoadLatest: _loadLatest,
          ),
        Expanded(
          child: DocumentMarkdownModeBody(
            mode: _mode,
            markdown: _controller.text,
            workspaceId: widget.workspaceId,
            mediaProxy: widget.mediaProxy,
            editor: buildEditor(),
          ),
        ),
      ],
    );
  }
}
