import 'package:cc_domain/features/memory/domain/entities/space_memory.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/memory/presentation/space_memory/space_memory_labels.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:flutter/widgets.dart';

/// The tickets and documents attached to a space memory, as chips: the kind's
/// glyph, the title and a ticket's status, or why the person cannot open it.
/// A readable chip opens its target; with [canEdit] each chip can be removed
/// and Attach opens the picker until [SpaceMemoryLimits.maxAttachments].
class SpaceMemoryAttachments extends StatelessWidget {
  /// Creates a [SpaceMemoryAttachments].
  const SpaceMemoryAttachments({
    super.key,
    required this.attachments,
    required this.canEdit,
    required this.onAttach,
    required this.onOpen,
    required this.onRemove,
  });

  /// The attachments as the person sees them, in the memory's order.
  final List<SpaceMemoryAttachmentView> attachments;

  /// Whether the person may attach and remove.
  final bool canEdit;

  /// Opens the picker.
  final VoidCallback onAttach;

  /// Opens a readable attachment's ticket or document.
  final ValueChanged<SpaceMemoryAttachmentView> onOpen;

  /// Removes an attachment.
  final ValueChanged<SpaceMemoryAttachmentView> onRemove;

  @override
  Widget build(BuildContext context) {
    final t = context.designSystem ?? DesignSystemTokens.light();
    final l10n = AppLocalizations.of(context);
    const limit = SpaceMemoryLimits.maxAttachments;
    final full = attachments.length >= limit;
    final attach = CcButton(
      onPressed: full ? null : onAttach,
      variant: CcButtonVariant.ghost,
      size: CcButtonSize.sm,
      icon: AppIcons.plus,
      child: Text(l10n.spaceMemoryAttach),
    );
    return Padding(
      padding: const EdgeInsetsDirectional.fromSTEB(
        AppSpacing.md,
        AppSpacing.sm,
        AppSpacing.sm,
        AppSpacing.md,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Text(
                l10n.spaceMemoryAttachmentsTitle,
                style: CcTypography.label.copyWith(color: t.textPrimary),
              ),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: Text(
                  l10n.spaceMemoryAttachmentsCount(attachments.length, limit),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: CcFonts.numeric(
                    textStyle: CcTypography.caption.copyWith(
                      color: t.textSecondary,
                    ),
                  ),
                ),
              ),
              if (canEdit) attach,
            ],
          ),
          if (canEdit && full)
            Padding(
              padding: const EdgeInsetsDirectional.only(top: AppSpacing.xxs),
              child: Text(
                l10n.spaceMemoryAttachmentsFull(limit),
                style: CcTypography.caption.copyWith(
                  color: t.textWarningPrimary,
                ),
              ),
            ),
          const SizedBox(height: AppSpacing.xs),
          if (attachments.isEmpty)
            Text(
              l10n.spaceMemoryAttachmentsEmpty,
              style: CcTypography.caption.copyWith(color: t.textSecondary),
            )
          else
            Wrap(
              spacing: AppSpacing.xs,
              runSpacing: AppSpacing.xs,
              children: [
                for (final view in attachments)
                  _AttachmentChip(
                    view: view,
                    onOpen: view.isReadable ? () => onOpen(view) : null,
                    onRemove: canEdit ? () => onRemove(view) : null,
                  ),
              ],
            ),
        ],
      ),
    );
  }
}

class _AttachmentChip extends StatelessWidget {
  const _AttachmentChip({
    required this.view,
    required this.onOpen,
    required this.onRemove,
  });

  final SpaceMemoryAttachmentView view;
  final VoidCallback? onOpen;
  final VoidCallback? onRemove;

  @override
  Widget build(BuildContext context) {
    final text = spaceMemoryAttachmentText(AppLocalizations.of(context), view);
    final unavailable = !view.isReadable;
    return CcChip(
      key: ValueKey(
        'space-memory-attachment-${view.attachment.kind.wire}-'
        '${view.attachment.refId}',
      ),
      label: text,
      leadingIcon: switch (view.availability) {
        SpaceMemoryAttachmentAvailability.notReadable => AppIcons.lock,
        SpaceMemoryAttachmentAvailability.missing => AppIcons.alertTriangle,
        SpaceMemoryAttachmentAvailability.readable => spaceMemoryAttachmentIcon(
          view,
        ),
      },
      onPressed: onOpen,
      onDeleted: onRemove,
      semanticLabel: unavailable ? text : null,
    );
  }
}
