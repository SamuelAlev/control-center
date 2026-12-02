import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/documents/presentation/editor/document_markdown_io.dart';
import 'package:control_center/features/documents/presentation/editor/document_slash_menu.dart';
import 'package:control_center/features/documents/presentation/editor/document_text_controller.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/widgets/composer/attachments/composer_drop_target.dart';
import 'package:control_center/shared/widgets/composer/composer_text_controller.dart';
import 'package:control_center/shared/widgets/markdown/auto_wrap_selection_formatter.dart';
import 'package:control_center/shared/widgets/markdown/markdown_indentation.dart';
import 'package:control_center/shared/widgets/markdown/paste_link_formatter.dart';
import 'package:control_center/shared/widgets/markdown/styled_markdown_body.dart';
import 'package:control_center/shared/widgets/media_proxy_scope.dart';
import 'package:flutter/widgets.dart';

/// Editor and Markdown preview panes for `DocumentMarkdownEditor`.
class DocumentMarkdownEditorPane extends StatelessWidget {
  /// Creates a [DocumentMarkdownEditorPane].
  const DocumentMarkdownEditorPane({
    super.key,
    required this.controller,
    required this.focusNode,
    required this.canEdit,
    required this.slashQuery,
    required this.slashItems,
    required this.slashIndex,
    required this.onSlashIndexChanged,
    required this.onSlashClose,
    required this.onSlashSelect,
    this.uploadImage,
    this.hintText,
  });

  /// Live syntax-highlighting composer controller.
  final ComposerTextController controller;

  /// Focus node attached to the editor field.
  final FocusNode focusNode;

  /// Whether the caller has ReBAC `edit` permission.
  final bool canEdit;

  /// Active `/` slash query at the caret, if any.
  final DocumentSlashQuery? slashQuery;

  /// Filtered slash-menu block items.
  final List<DocumentBlockItem> slashItems;

  /// Currently highlighted slash-menu row index.
  final int slashIndex;

  /// Moves keyboard selection inside the slash menu.
  final ValueChanged<int> onSlashIndexChanged;

  /// Dismisses the slash menu popup.
  final VoidCallback onSlashClose;

  /// Inserts the chosen slash-menu block snippet.
  final ValueChanged<DocumentBlockItem> onSlashSelect;

  /// Uploads pasted or dropped image bytes to the workspace BlobStore.
  final DocumentImageUploadFn? uploadImage;

  /// Optional placeholder text.
  final String? hintText;

  @override
  Widget build(BuildContext context) {
    final t = context.designSystem ?? DesignSystemTokens.light();
    final l10n = AppLocalizations.of(context);
    final field = Focus(
      canRequestFocus: false,
      skipTraversal: true,
      onKeyEvent: (_, e) => handleDocumentMarkdownKey(
        event: e,
        canEdit: canEdit,
        controller: controller,
        slashQuery: slashQuery,
        slashItems: slashItems,
        slashIndex: slashIndex,
        onSlashIndexChanged: onSlashIndexChanged,
        onSlashClose: onSlashClose,
        uploader: uploadImage,
      ),
      child: MarkdownIndentKeys(
        controller: controller,
        child: CcTextField(
          controller: controller,
          focusNode: focusNode,
          chromeless: true,
          expands: true,
          minLines: null,
          maxLines: null,
          hintText: hintText ?? l10n.documentStartWriting,
          textStyle: CcTypography.body.copyWith(
            color: t.textPrimary,
            height: 1.6,
          ),
          inputFormatters: const [
            PasteLinkFormatter(),
            AutoWrapSelectionFormatter(),
            DocumentListContinuationFormatter(),
          ],
        ),
      ),
    );
    final wrapped = uploadImage != null && canEdit
        ? ComposerDropTarget(
            enabled: true,
            onDrop: (drop) =>
                handleDocumentMarkdownDrop(drop, controller, uploadImage),
            child: field,
          )
        : field;
    return Stack(
      children: [
        Positioned.fill(
          child: Padding(
            padding: const EdgeInsetsDirectional.symmetric(
              horizontal: AppSpacing.xl,
              vertical: AppSpacing.md,
            ),
            child: wrapped,
          ),
        ),
        if (slashQuery != null && slashItems.isNotEmpty)
          PositionedDirectional(
            start: AppSpacing.xl,
            top: AppSpacing.md + 32,
            child: DocumentSlashMenu(
              items: slashItems,
              highlightedIndex: slashIndex,
              onSelect: onSlashSelect,
            ),
          ),
      ],
    );
  }
}

/// Live Markdown preview pane for `DocumentMarkdownEditor`.
class DocumentMarkdownPreviewPane extends StatelessWidget {
  /// Creates a [DocumentMarkdownPreviewPane].
  const DocumentMarkdownPreviewPane({
    super.key,
    required this.markdown,
    required this.workspaceId,
    this.mediaProxy,
  });

  /// Raw Markdown source to render.
  final String markdown;

  /// Workspace id used when resolving `blob:` image URLs.
  final String workspaceId;

  /// Optional media proxy for authenticated blob image URLs.
  final MediaProxyConfig? mediaProxy;

  @override
  Widget build(BuildContext context) {
    final resolved = resolveBlobImageMarkdown(
      markdown,
      workspaceId,
      mediaProxy,
    );
    return SingleChildScrollView(
      padding: const EdgeInsetsDirectional.symmetric(
        horizontal: AppSpacing.xl,
        vertical: AppSpacing.lg,
      ),
      child: StyledMarkdownBody(data: resolved),
    );
  }
}

/// Switches between Edit, Split, and Preview layouts for the Markdown editor.
class DocumentMarkdownModeBody extends StatelessWidget {
  /// Creates a [DocumentMarkdownModeBody].
  const DocumentMarkdownModeBody({
    super.key,
    required this.mode,
    required this.markdown,
    required this.workspaceId,
    required this.mediaProxy,
    required this.editor,
  });

  /// Active view mode.
  final DocumentEditorViewMode mode;

  /// Current Markdown text.
  final String markdown;

  /// Workspace id for blob image resolution.
  final String workspaceId;

  /// Optional media proxy config.
  final MediaProxyConfig? mediaProxy;

  /// Interactive editor widget.
  final Widget editor;

  @override
  Widget build(BuildContext context) {
    final t = context.designSystem ?? DesignSystemTokens.light();
    final preview = DocumentMarkdownPreviewPane(
      markdown: markdown,
      workspaceId: workspaceId,
      mediaProxy: mediaProxy,
    );
    return switch (mode) {
      DocumentEditorViewMode.edit => editor,
      DocumentEditorViewMode.preview => preview,
      DocumentEditorViewMode.split => LayoutBuilder(
        builder: (context, constraints) {
          // Side by side while each half can hold a line of text; stacked on
          // a narrow page. One Flex either way, so turning does not rebuild
          // the editor from nothing.
          final stacked = constraints.maxWidth < _splitBesideWidth;
          return Flex(
            direction: stacked ? Axis.vertical : Axis.horizontal,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(child: editor),
              Container(
                width: stacked ? null : 1,
                height: stacked ? 1 : null,
                color: t.borderSecondary,
              ),
              Expanded(child: preview),
            ],
          );
        },
      ),
    };
  }

  /// The pane width from which Split shows its halves side by side.
  static const double _splitBesideWidth = 640;
}
