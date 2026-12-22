import 'package:cc_domain/features/memory/domain/entities/space_memory.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/documents/presentation/editor/document_markdown_panes.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:control_center/shared/utils/relative_time.dart';
import 'package:control_center/shared/widgets/app_timestamp.dart';
import 'package:flutter/widgets.dart';

/// The reading state of a space memory: who saved it last and when, the text
/// on the documents' Markdown surface (or an empty state that says what the
/// memory is for), and the attachments below.
class SpaceMemoryReading extends StatelessWidget {
  /// Creates a [SpaceMemoryReading].
  const SpaceMemoryReading({
    super.key,
    required this.workspaceId,
    required this.memory,
    required this.writer,
    required this.canEdit,
    required this.onEdit,
    required this.attachments,
  });

  /// Workspace of the space (image resolution in the text).
  final String workspaceId;

  /// The memory as the server holds it.
  final SpaceMemory memory;

  /// Who saved it last, as the panel names them; null when nobody did.
  final String? writer;

  /// Whether the person may change it.
  final bool canEdit;

  /// Opens the editor.
  final VoidCallback onEdit;

  /// The attachment section.
  final Widget attachments;

  /// The attachments take at most this share of the panel's height.
  static const double _attachmentsShare = 0.45;

  @override
  Widget build(BuildContext context) {
    final t = context.designSystem ?? DesignSystemTokens.light();
    final empty = memory.content.trim().isEmpty;
    return LayoutBuilder(
      builder: (context, constraints) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (!empty || !canEdit)
            _Header(
              memory: memory,
              writer: writer,
              canEdit: canEdit,
              onEdit: onEdit,
            ),
          Expanded(
            child: empty
                ? _Empty(canEdit: canEdit, onWrite: onEdit)
                : DocumentMarkdownPreviewPane(
                    markdown: memory.content,
                    workspaceId: workspaceId,
                  ),
          ),
          DecoratedBox(
            decoration: BoxDecoration(
              border: Border(top: BorderSide(color: t.borderSecondary)),
            ),
            child: ConstrainedBox(
              constraints: BoxConstraints(
                maxHeight: constraints.maxHeight.isFinite
                    ? constraints.maxHeight * _attachmentsShare
                    : double.infinity,
              ),
              child: SingleChildScrollView(child: attachments),
            ),
          ),
        ],
      ),
    );
  }
}

/// The last save (who and when) and Edit; read-only people see the last save
/// and why there is no Edit.
class _Header extends StatelessWidget {
  const _Header({
    required this.memory,
    required this.writer,
    required this.canEdit,
    required this.onEdit,
  });

  final SpaceMemory memory;
  final String? writer;
  final bool canEdit;
  final VoidCallback onEdit;

  @override
  Widget build(BuildContext context) {
    final t = context.designSystem ?? DesignSystemTokens.light();
    final l10n = AppLocalizations.of(context);
    final caption = CcTypography.caption.copyWith(color: t.textTertiary);
    final updatedAt = memory.updatedAt;
    return Container(
      constraints: const BoxConstraints(minHeight: 36),
      padding: const EdgeInsetsDirectional.fromSTEB(
        AppSpacing.md,
        AppSpacing.xxs,
        AppSpacing.xs,
        AppSpacing.xxs,
      ),
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: t.borderSecondary)),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                if (writer != null && updatedAt != null)
                  AppTimestamp(
                    dateTime: updatedAt,
                    child: Text(
                      l10n.spaceMemoryUpdatedBy(
                        writer!,
                        formatRelativeTime(context, updatedAt),
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: caption,
                    ),
                  ),
                if (!canEdit)
                  Row(
                    children: [
                      Icon(AppIcons.lock, size: 12, color: t.textTertiary),
                      const SizedBox(width: AppSpacing.xs),
                      Expanded(
                        child: Text(l10n.spaceMemoryReadOnly, style: caption),
                      ),
                    ],
                  ),
              ],
            ),
          ),
          if (canEdit)
            CcButton(
              onPressed: onEdit,
              variant: CcButtonVariant.ghost,
              size: CcButtonSize.sm,
              icon: AppIcons.pencil,
              child: Text(l10n.spaceMemoryEdit),
            ),
        ],
      ),
    );
  }
}

/// What the memory is for, and (for people who may) the way to start it.
class _Empty extends StatelessWidget {
  const _Empty({required this.canEdit, required this.onWrite});

  final bool canEdit;
  final VoidCallback onWrite;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsetsDirectional.all(AppSpacing.lg),
        child: CcEmptyState(
          icon: AppIcons.brain,
          size: CcEmptyStateSize.sm,
          message: l10n.spaceMemoryEmptyTitle,
          description: canEdit
              ? l10n.spaceMemoryEmptyBody
              : l10n.spaceMemoryEmptyReadOnly,
          action: canEdit
              ? CcButton(
                  onPressed: onWrite,
                  size: CcButtonSize.sm,
                  icon: AppIcons.pencil,
                  child: Text(l10n.spaceMemoryWrite),
                )
              : null,
        ),
      ),
    );
  }
}
