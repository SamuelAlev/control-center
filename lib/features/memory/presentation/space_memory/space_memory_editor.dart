import 'package:cc_domain/features/memory/domain/entities/space_memory.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/documents/presentation/editor/document_markdown_panes.dart';
import 'package:control_center/features/documents/presentation/editor/document_slash_menu.dart';
import 'package:control_center/features/documents/presentation/editor/document_text_controller.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:control_center/shared/widgets/composer/composer_text_controller.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

/// The edit state of a space memory: the documents' Markdown surface
/// (formatting toolbar, `/` blocks, Edit / Split / Preview) over a draft,
/// with the length against [SpaceMemoryLimits.maxContentChars] and an
/// explicit Save. Nothing is saved until the person saves.
class SpaceMemoryEditor extends StatefulWidget {
  /// Creates a [SpaceMemoryEditor] seeded with [initialText].
  const SpaceMemoryEditor({
    super.key,
    required this.workspaceId,
    required this.initialText,
    required this.saving,
    required this.onSave,
    required this.onCancel,
  });

  /// Workspace the memory's space belongs to (image resolution in preview).
  final String workspaceId;

  /// The text the draft starts from.
  final String initialText;

  /// Whether a save of this draft is on its way.
  final bool saving;

  /// Saves the draft.
  final ValueChanged<String> onSave;

  /// Leaves the editor with the draft as it is at that moment; the caller
  /// decides whether it may be dropped.
  final ValueChanged<String> onCancel;

  @override
  State<SpaceMemoryEditor> createState() => _SpaceMemoryEditorState();
}

class _SpaceMemoryEditorState extends State<SpaceMemoryEditor> {
  late final ComposerTextController _controller =
      ComposerTextController.markdownOnly(text: widget.initialText);
  final FocusNode _focusNode = FocusNode();
  DocumentEditorViewMode _mode = DocumentEditorViewMode.edit;
  DocumentSlashQuery? _slashQuery;
  List<DocumentBlockItem> _slashItems = const [];
  int _slashIndex = 0;

  @override
  void initState() {
    super.initState();
    _controller.addListener(_onChanged);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        _focusNode.requestFocus();
      }
    });
  }

  @override
  void dispose() {
    _controller.removeListener(_onChanged);
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  void _onChanged() {
    final query = DocumentSlashQuery.detect(_controller.value);
    setState(() {
      _slashQuery = query;
      _slashItems = query == null
          ? const []
          : filterDocumentSlashBlocks(
              query.partial,
              AppLocalizations.of(context),
            );
      if (_slashIndex >= _slashItems.length) {
        _slashIndex = 0;
      }
    });
  }

  void _closeSlash() => setState(() {
    _slashQuery = null;
    _slashItems = const [];
  });

  bool get _canSave =>
      !widget.saving &&
      _controller.text != widget.initialText &&
      _controller.text.length <= SpaceMemoryLimits.maxContentChars;

  /// Escape closes the `/` menu first; with no menu open and no save on its
  /// way it leaves the editor like Cancel.
  void _escape() {
    if (_slashQuery != null) {
      _closeSlash();
    } else if (!widget.saving) {
      widget.onCancel(_controller.text);
    }
  }

  void _save() {
    if (_canSave) {
      widget.onSave(_controller.text);
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = context.designSystem ?? DesignSystemTokens.light();
    final l10n = AppLocalizations.of(context);
    _controller.tokens = t;
    final editor = DocumentMarkdownEditorPane(
      controller: _controller,
      focusNode: _focusNode,
      canEdit: !widget.saving,
      slashQuery: _slashQuery,
      slashItems: _slashItems,
      slashIndex: _slashIndex,
      onSlashIndexChanged: (i) => setState(() => _slashIndex = i),
      onSlashClose: _closeSlash,
      onSlashSelect: (block) {
        insertDocumentSlashBlock(_controller, _slashQuery!, block);
        _closeSlash();
        _focusNode.requestFocus();
      },
      hintText: l10n.spaceMemoryEditorHint,
    );
    return CallbackShortcuts(
      bindings: {
        const SingleActivator(LogicalKeyboardKey.escape): _escape,
        const SingleActivator(LogicalKeyboardKey.keyS, meta: true): _save,
        const SingleActivator(LogicalKeyboardKey.keyS, control: true): _save,
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          DocumentMarkdownToolbar(
            mode: _mode,
            onModeChanged: (m) => setState(() => _mode = m),
            onFormat: (id) {
              applyDocumentFormat(_controller, id);
              _focusNode.requestFocus();
            },
            onUploadImage: null,
            saveStatusLabel: null,
            isSaving: widget.saving,
            showModeToggle: true,
          ),
          Expanded(
            child: DocumentMarkdownModeBody(
              mode: _mode,
              markdown: _controller.text,
              workspaceId: widget.workspaceId,
              mediaProxy: null,
              editor: editor,
            ),
          ),
          _EditorFooter(
            length: _controller.text.length,
            saving: widget.saving,
            canSave: _canSave,
            onSave: _save,
            onCancel: () => widget.onCancel(_controller.text),
          ),
        ],
      ),
    );
  }
}

/// The draft's length against the limit, and Cancel / Save.
class _EditorFooter extends StatelessWidget {
  const _EditorFooter({
    required this.length,
    required this.saving,
    required this.canSave,
    required this.onSave,
    required this.onCancel,
  });

  final int length;
  final bool saving;
  final bool canSave;
  final VoidCallback onSave;
  final VoidCallback onCancel;

  /// From this share of the limit on the count is shown as a warning.
  static const double _nearLimit = 0.9;

  @override
  Widget build(BuildContext context) {
    final t = context.designSystem ?? DesignSystemTokens.light();
    final l10n = AppLocalizations.of(context);
    const limit = SpaceMemoryLimits.maxContentChars;
    final over = length - limit;
    final near = length >= limit * _nearLimit;
    final color = over > 0
        ? t.textErrorPrimary
        : (near ? t.textWarningPrimary : t.textTertiary);
    return Container(
      padding: const EdgeInsetsDirectional.all(AppSpacing.sm),
      decoration: BoxDecoration(
        border: Border(top: BorderSide(color: t.borderSecondary)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          if (over > 0)
            Padding(
              padding: const EdgeInsetsDirectional.only(bottom: AppSpacing.xs),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsetsDirectional.only(top: 2),
                    child: Icon(AppIcons.alertTriangle, size: 13, color: color),
                  ),
                  const SizedBox(width: AppSpacing.xs),
                  Expanded(
                    child: Text(
                      l10n.spaceMemoryTooLong(over),
                      style: CcTypography.caption.copyWith(color: color),
                    ),
                  ),
                ],
              ),
            ),
          Row(
            children: [
              Expanded(
                child: Text(
                  l10n.spaceMemoryCharacterCount(length, limit),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: CcFonts.numeric(
                    textStyle: CcTypography.caption.copyWith(color: color),
                  ),
                ),
              ),
              CcButton(
                onPressed: saving ? null : onCancel,
                variant: CcButtonVariant.secondary,
                size: CcButtonSize.sm,
                child: Text(l10n.cancel),
              ),
              const SizedBox(width: AppSpacing.sm),
              CcButton(
                onPressed: canSave ? onSave : null,
                loading: saving,
                size: CcButtonSize.sm,
                child: Text(l10n.save),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
