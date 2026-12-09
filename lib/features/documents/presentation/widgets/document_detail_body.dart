import 'dart:async';

import 'package:cc_domain/cc_domain.dart' show UserDto;
import 'package:cc_domain/features/documents/domain/entities/document.dart';
import 'package:cc_domain/features/documents/domain/entities/document_access.dart';
import 'package:cc_domain/features/documents/domain/services/document_service.dart'
    show DocumentDetail;
import 'package:cc_domain/features/documents/domain/value_objects/document_icon.dart';
import 'package:cc_domain/features/documents/domain/value_objects/document_kind.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/documents/presentation/editor/document_canvas_loader.dart';
import 'package:control_center/features/documents/presentation/editor/document_markdown_editor.dart';
import 'package:control_center/features/documents/presentation/widgets/document_detail_actions.dart';
import 'package:control_center/features/documents/presentation/widgets/document_history_drawer.dart';
import 'package:control_center/features/documents/presentation/widgets/document_menu_button.dart';
import 'package:control_center/features/documents/presentation/widgets/document_overflow_menu.dart';
import 'package:control_center/features/documents/presentation/widgets/document_share_dialog.dart';
import 'package:control_center/features/documents/presentation/widgets/document_title_header.dart';
import 'package:control_center/features/documents/providers/document_providers.dart';
import 'package:control_center/features/identity/providers/identity_providers.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/router/routes.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:control_center/shared/widgets/media_proxy_scope.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

/// Inner content workspace rendered by `DocumentDetailScreen` once loaded.
class DocumentDetailBody extends ConsumerStatefulWidget {
  /// Creates a [DocumentDetailBody].
  const DocumentDetailBody({
    super.key,
    required this.workspaceId,
    required this.detail,
    required this.allSummaries,
    required this.mediaProxy,
  });

  /// Owning workspace identifier.
  final String workspaceId;

  /// Loaded document detail bundle.
  final DocumentDetail detail;

  /// Accessible documents used by hierarchy popovers and move dialogs.
  final List<DocumentSummary> allSummaries;

  /// Media proxy configuration for rendering workspace `blob:` images.
  final MediaProxyConfig? mediaProxy;

  @override
  ConsumerState<DocumentDetailBody> createState() => _DocumentDetailBodyState();
}

class _DocumentDetailBodyState extends ConsumerState<DocumentDetailBody> {
  final GlobalKey<DocumentTitleHeaderState> _titleKey = GlobalKey();
  final GlobalKey<DocumentMarkdownEditorState> _mdKey = GlobalKey();
  final GlobalKey _canvasKey = GlobalKey();
  bool _historyOpen = false;

  // Held, not read when used: an editor's last save lands after `ref` is gone.
  late final DocumentActions _actions;

  DocumentDetailActions get _helper =>
      DocumentDetailActions(ref: ref, workspaceId: widget.workspaceId);

  @override
  void initState() {
    super.initState();
    _actions = ref.read(documentActionsProvider(widget.workspaceId));
    // Once per opened document (this State is keyed by it).
    _actions.keepPrefs(documentId: widget.detail.document.id, recordView: true);
  }

  /// The mounted board, or null for a text document and while the Canvas
  /// code is still loading.
  DocumentCanvasHandle? get _canvas => switch (_canvasKey.currentState) {
    final DocumentCanvasHandle handle => handle,
    _ => null,
  };

  String get _body =>
      _mdKey.currentState?.currentContent ??
      _canvas?.currentSerialized ??
      widget.detail.document.content;

  Future<String?> _saveBody(
    String body,
    String? baseRevisionId, {
    required bool newRevision,
  }) async {
    final updated = await _actions.update(
      documentId: widget.detail.document.id,
      content: body,
      baseRevisionId: baseRevisionId,
      forceNewRevision: newRevision,
    );
    return updated.currentRevisionId;
  }

  @override
  Widget build(BuildContext context) {
    final usersById =
        ref.watch(usersByIdProvider).value ?? const <String, UserDto>{};
    final showAuthorNames = ref.watch(documentShowAuthorNamesProvider);
    final actions = _actions;
    final helper = _helper;
    final Document doc = widget.detail.document;
    final caps = widget.detail.capabilities;
    final prefs = widget.detail.prefs;
    final route = documentDetailRoute(widget.workspaceId, doc.id);
    final isCanvas = doc.kind == DocumentKind.canvas;
    void run(Future<void> Function() action) =>
        unawaited(helper.run(context, action));

    void openShare() => showDocumentShareDialog(
      context,
      document: doc,
      canShare: caps.canShare,
      onCopyLink: () => helper.copyText(context, route),
    );
    final l10n = AppLocalizations.of(context);
    // The route trail and the favorite star live in the shell title bar; the
    // document's own actions close the title header's top row.
    final headerActions = <Widget>[
      CcButton(
        size: CcButtonSize.sm,
        variant: CcButtonVariant.secondary,
        icon: AppIcons.users,
        onPressed: openShare,
        child: Text(l10n.documentShare),
      ),
      DocumentMenuButton(
        items: buildDocumentOverflowMenuItems(
          l10n: l10n,
          document: doc,
          capabilities: caps,
          pinned: prefs?.pinned ?? false,
          favorited: prefs?.favorited ?? false,
          showAuthorNames: showAuthorNames,
          onMoveTo: () => helper.moveTo(context, doc, widget.allSummaries),
          onRemoveParent: () =>
              run(() => actions.move(documentId: doc.id, parentId: null)),
          onAddSubpage: () => helper.addSubpage(context, doc),
          onRename: () => _titleKey.currentState?.focusTitle(),
          onDuplicate: () => helper.duplicate(context, doc),
          onOpenShare: openShare,
          onCopyLink: () => helper.copyText(context, route),
          onCopySource: () => helper.copyText(context, _body),
          onTogglePin: () => run(
            () => actions.setPrefs(
              documentId: doc.id,
              pinned: !(prefs?.pinned ?? false),
            ),
          ),
          onToggleFavorite: () => run(
            () => actions.setPrefs(
              documentId: doc.id,
              favorited: !(prefs?.favorited ?? false),
            ),
          ),
          onShowHistory: () => setState(() => _historyOpen = !_historyOpen),
          onToggleAuthorNames: () =>
              ref.read(documentShowAuthorNamesProvider.notifier).toggle(),
          onDownloadMarkdownOrMarkdraw: isCanvas
              ? () => _canvas?.exportMarkdraw()
              : () => helper.downloadText(doc, _body),
          onDownloadPng: isCanvas
              ? () => _canvas?.exportPng()
              : null,
          onDownloadSvg: isCanvas
              ? () => _canvas?.exportSvg()
              : null,
          onDownloadPdf: isCanvas
              ? () => _canvas?.exportPdf()
              : null,
          onDelete: () => helper.deleteDoc(context, doc),
        ),
      ),
    ];

    final page = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        DocumentTitleHeader(
          key: _titleKey,
          document: doc,
          canEdit: caps.canEdit,
          showAuthorNames: showAuthorNames,
          creatorDisplayName:
              usersById[doc.createdById]?.displayName ?? doc.createdById,
          childrenDocs: widget.detail.children,
          actions: headerActions,
          // A rename or a new icon is not an edit of the body and
          // is not held to the body's revision.
          onTitleSubmitted: (title) =>
              run(() => actions.update(documentId: doc.id, title: title)),
          onIconSelected: (DocumentIcon? icon) => run(
            () => actions.update(
              documentId: doc.id,
              icon: icon,
              clearIcon: icon == null,
            ),
          ),
          onAddSubpage: () => helper.addSubpage(context, doc),
          onSelectChild: (id) =>
              context.go(documentDetailRoute(widget.workspaceId, id)),
        ),
        Expanded(
          child: isCanvas
              ? CanvasLibraryGate(
                  builder: (context, canvasEditor, _) => canvasEditor(
                    key: _canvasKey,
                    documentId: doc.id,
                    title: doc.title,
                    content: doc.content,
                    currentRevisionId: doc.currentRevisionId,
                    previewRevisionId: doc.previewRevisionId,
                    canEdit: caps.canEdit,
                    onUploadPreviewBytes: helper.uploadBlob,
                    onPreviewReady: (blobRef, revId) => actions.updatePreview(
                      documentId: doc.id,
                      blobRef: blobRef,
                      revisionId: revId,
                    ),
                    onSaveContent: _saveBody,
                    initialViewport: prefs?.canvasViewport,
                    onViewportChanged: (viewport) => actions.keepPrefs(
                      documentId: doc.id,
                      canvasViewport: viewport,
                    ),
                  ),
                )
              : DocumentMarkdownEditor(
                  key: _mdKey,
                  workspaceId: widget.workspaceId,
                  documentId: doc.id,
                  initialContent: doc.content,
                  currentRevisionId: doc.currentRevisionId,
                  // Only a text document is Markdown to edit. Any
                  // other kind that lands here is shown, never
                  // autosaved over.
                  canEdit: caps.canEdit && doc.kind == DocumentKind.text,
                  mediaProxy: widget.mediaProxy,
                  onUploadImage: helper.uploadBlob,
                  onSaveContent: _saveBody,
                ),
        ),
      ],
    );
    if (!_historyOpen) {
      return page;
    }
    final history = DocumentHistoryDrawer(
      workspaceId: widget.workspaceId,
      documentId: doc.id,
      headRevisionId: doc.currentRevisionId,
      kind: doc.kind,
      canEdit: caps.canEdit,
      onClose: () => setState(() => _historyOpen = false),
      onRestoreRevision: (revId) => run(
        () => actions.restoreRevision(documentId: doc.id, revisionId: revId),
      ),
    );
    return LayoutBuilder(
      builder: (context, constraints) {
        // Beside the editor while both fit; over it on a narrow page, where
        // sharing the row would leave the editor a sliver.
        if (constraints.maxWidth >= _historyBesideWidth) {
          return Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(child: page),
              history,
            ],
          );
        }
        return Stack(
          children: [
            Positioned.fill(child: page),
            PositionedDirectional(
              top: 0,
              bottom: 0,
              end: 0,
              width: constraints.maxWidth < DocumentHistoryDrawer.width
                  ? constraints.maxWidth
                  : DocumentHistoryDrawer.width,
              child: history,
            ),
          ],
        );
      },
    );
  }

  /// The page width from which the history sits beside the editor.
  static const double _historyBesideWidth = 760;
}
