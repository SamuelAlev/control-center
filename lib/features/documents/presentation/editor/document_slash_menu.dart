import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/documents/presentation/editor/document_text_controller.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:flutter/widgets.dart';

/// Compact slash-command block menu anchored inside the Markdown editor.
class DocumentSlashMenu extends StatelessWidget {
  /// Creates a [DocumentSlashMenu].
  const DocumentSlashMenu({
    super.key,
    required this.items,
    required this.highlightedIndex,
    required this.onSelect,
  });

  /// Filtered block options matching the current `/` query.
  final List<DocumentBlockItem> items;

  /// Index currently highlighted by keyboard navigation.
  final int highlightedIndex;

  /// Invoked when the user clicks a block item.
  final ValueChanged<DocumentBlockItem> onSelect;

  @override
  Widget build(BuildContext context) {
    if (items.isEmpty) {
      return const SizedBox.shrink();
    }
    final t = context.designSystem ?? DesignSystemTokens.light();
    final l10n = AppLocalizations.of(context);
    return Container(
      constraints: const BoxConstraints(maxWidth: 280, maxHeight: 240),
      decoration: BoxDecoration(
        color: t.panel,
        border: Border.all(color: t.borderSecondary),
        boxShadow: CcElevation.floating,
      ),
      child: ListView.builder(
        shrinkWrap: true,
        padding: const EdgeInsets.symmetric(vertical: AppSpacing.xs),
        itemCount: items.length,
        itemBuilder: (context, index) {
          final item = items[index];
          final active = index == highlightedIndex;
          return CcTappable(
            onPressed: () => onSelect(item),
            // The editor keeps focus: its keys drive the highlighted row.
            canRequestFocus: false,
            semanticSelected: active,
            builder: (context, states) => Container(
              color: active || states.contains(WidgetState.hovered)
                  ? t.hoverStrong
                  : t.panel,
              padding: const EdgeInsetsDirectional.symmetric(
                horizontal: AppSpacing.md,
                vertical: AppSpacing.xs + 2,
              ),
              child: Row(
                children: [
                  Icon(
                    item.icon,
                    size: 14,
                    color: active ? t.accent : t.textSecondary,
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  Expanded(
                    child: Text(
                      documentBlockLabel(l10n, item.id),
                      style: CcTypography.bodySm.copyWith(
                        color: t.textPrimary,
                        fontWeight: active ? FontWeight.w500 : FontWeight.w400,
                      ),
                    ),
                  ),
                  Text(
                    item.hint,
                    style: CcFonts.code(
                      textStyle: CcTypography.caption.copyWith(
                        color: t.textTertiary,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

/// View mode selector for the Markdown document editor.
enum DocumentEditorViewMode {
  /// Live WYSIWYG markdown input only.
  edit,

  /// Side-by-side editor and rendered Markdown preview.
  split,

  /// Rendered Markdown preview only.
  preview,
}

/// Formatting toolbar rendered at the top of the Markdown document editor.
class DocumentMarkdownToolbar extends StatelessWidget {
  /// Creates a [DocumentMarkdownToolbar].
  const DocumentMarkdownToolbar({
    super.key,
    required this.mode,
    required this.onModeChanged,
    required this.onFormat,
    required this.onUploadImage,
    required this.saveStatusLabel,
    required this.isSaving,
    this.hasError = false,
    required this.showModeToggle,
    this.dictation,
  });

  /// Active editor mode (`edit`, `split`, `preview`).
  final DocumentEditorViewMode mode;

  /// Callback when switching editor modes.
  final ValueChanged<DocumentEditorViewMode> onModeChanged;

  /// Callback for inline/block formatting actions (`bold`, `h1`, etc.).
  final ValueChanged<String> onFormat;

  /// Optional image upload trigger from file picker.
  final VoidCallback? onUploadImage;

  /// Localized autosave status string; null shows nothing.
  final String? saveStatusLabel;

  /// Whether a save request is currently in flight.
  final bool isSaving;

  /// Whether the last save failed or conflicted.
  final bool hasError;

  /// Whether Edit/Split/Preview switcher is interactive (false when read-only).
  final bool showModeToggle;

  /// The editor's microphone button, kept clear of the scrolling format
  /// group so it never slides out of reach. Null where nothing can be typed.
  final Widget? dictation;

  @override
  Widget build(BuildContext context) {
    final t = context.designSystem ?? DesignSystemTokens.light();
    final l10n = AppLocalizations.of(context);
    return Container(
      padding: const EdgeInsetsDirectional.symmetric(
        horizontal: AppSpacing.sm,
        vertical: AppSpacing.xs,
      ),
      decoration: BoxDecoration(
        color: t.surface,
        border: Border(bottom: BorderSide(color: t.borderSecondary)),
      ),
      child: Row(
        children: [
          if (showModeToggle && mode != DocumentEditorViewMode.preview)
            Expanded(
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _btn(AppIcons.bold, l10n.documentFormatBold, 'bold'),
                    _btn(AppIcons.italic, l10n.documentFormatItalic, 'italic'),
                    _btn(AppIcons.code, l10n.documentFormatCode, 'code'),
                    _btn(AppIcons.heading, l10n.documentFormatHeading, 'h2'),
                    _sep(t),
                    _btn(
                      AppIcons.list,
                      l10n.documentFormatBulletList,
                      'bullet',
                    ),
                    _btn(
                      AppIcons.listTodo,
                      l10n.documentFormatNumberedList,
                      'numbered',
                    ),
                    _btn(
                      AppIcons.listChecks,
                      l10n.documentFormatChecklist,
                      'checklist',
                    ),
                    _btn(AppIcons.quote, l10n.documentFormatQuote, 'quote'),
                    _sep(t),
                    _btn(
                      AppIcons.fileCode,
                      l10n.documentFormatCodeBlock,
                      'codeBlock',
                    ),
                    _btn(AppIcons.columns3, l10n.documentFormatTable, 'table'),
                    _btn(AppIcons.link, l10n.documentFormatLink, 'link'),
                    _btn(AppIcons.minus, l10n.documentFormatDivider, 'divider'),
                    if (onUploadImage != null)
                      CcIconButton(
                        icon: AppIcons.image,
                        size: CcButtonSize.sm,
                        tooltip: l10n.documentInsertImage,
                        onPressed: onUploadImage,
                      ),
                  ],
                ),
              ),
            )
          else
            const Spacer(),
          // The status reads before the controls, so the record button sits
          // against the mode toggle and never between a label and its row.
          if (saveStatusLabel case final label?)
            Text(
              label,
              style: CcTypography.caption.copyWith(
                color: hasError
                    ? t.danger
                    : (isSaving ? t.accent : t.textTertiary),
              ),
            ),
          if (mode != DocumentEditorViewMode.preview && dictation != null) ...[
            if (saveStatusLabel != null) const SizedBox(width: AppSpacing.sm),
            dictation!,
          ],
          if (showModeToggle) ...[
            const SizedBox(width: AppSpacing.sm),
            CcSegmentedToggle<DocumentEditorViewMode>(
              size: CcSegmentedToggleSize.sm,
              value: mode,
              onChanged: onModeChanged,
              segments: [
                CcSegment(
                  value: DocumentEditorViewMode.edit,
                  label: l10n.documentEditorEdit,
                  icon: AppIcons.pencil,
                  iconOnly: true,
                ),
                CcSegment(
                  value: DocumentEditorViewMode.split,
                  label: l10n.documentEditorSplit,
                  icon: AppIcons.columns,
                  iconOnly: true,
                ),
                CcSegment(
                  value: DocumentEditorViewMode.preview,
                  label: l10n.documentEditorPreview,
                  icon: AppIcons.eye,
                  iconOnly: true,
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }

  Widget _btn(IconData icon, String tip, String actionId) => CcIconButton(
    icon: icon,
    size: CcButtonSize.sm,
    tooltip: tip,
    onPressed: () => onFormat(actionId),
  );

  Widget _sep(DesignSystemTokens t) => Container(
    width: 1,
    height: 16,
    margin: const EdgeInsets.symmetric(horizontal: AppSpacing.xs),
    color: t.borderSecondary,
  );
}
