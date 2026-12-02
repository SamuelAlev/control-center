import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/documents/presentation/editor/document_autosaver.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:flutter/widgets.dart';

/// The toolbar's one-word account of where the person's edits are. Null while
/// everything is saved: the resting state says nothing.
String? documentSaveStatusLabel(
  AppLocalizations l10n,
  DocumentSaveStatus status, {
  required bool canEdit,
}) {
  if (!canEdit) {
    return l10n.documentReadOnly;
  }
  return switch (status) {
    DocumentSaveStatus.saved => null,
    DocumentSaveStatus.unsaved => l10n.documentUnsaved,
    DocumentSaveStatus.saving => l10n.documentSaving,
    DocumentSaveStatus.failed => l10n.documentSaveFailed,
    DocumentSaveStatus.conflict => l10n.documentUnsaved,
  };
}

/// Shown while the document changed somewhere else under unsaved edits.
/// Nothing is saved until the person picks which version stays.
class DocumentConflictBar extends StatelessWidget {
  /// Creates a [DocumentConflictBar].
  const DocumentConflictBar({
    super.key,
    required this.onKeepMine,
    required this.onLoadLatest,
  });

  /// Saves the editor's version over the newer one (kept in the history).
  final VoidCallback onKeepMine;

  /// Drops the editor's unsaved edits and shows the newer version.
  final VoidCallback onLoadLatest;

  @override
  Widget build(BuildContext context) {
    final t = context.designSystem ?? DesignSystemTokens.light();
    final l10n = AppLocalizations.of(context);
    return Semantics(
      liveRegion: true,
      container: true,
      child: Container(
        padding: const EdgeInsetsDirectional.symmetric(
          horizontal: AppSpacing.md,
          vertical: AppSpacing.xs,
        ),
        decoration: BoxDecoration(
          color: t.surface,
          border: Border(bottom: BorderSide(color: t.borderSecondary)),
        ),
        child: Row(
          children: [
            Icon(AppIcons.circleAlert, size: 14, color: t.danger),
            const SizedBox(width: AppSpacing.sm),
            Expanded(
              child: Text(
                l10n.documentConflictMessage,
                style: CcTypography.bodySm.copyWith(color: t.textPrimary),
              ),
            ),
            const SizedBox(width: AppSpacing.sm),
            CcButton(
              size: CcButtonSize.sm,
              variant: CcButtonVariant.secondary,
              onPressed: onLoadLatest,
              child: Text(l10n.documentConflictLoadLatest),
            ),
            const SizedBox(width: AppSpacing.xs),
            CcButton(
              size: CcButtonSize.sm,
              variant: CcButtonVariant.primary,
              onPressed: onKeepMine,
              child: Text(l10n.documentConflictKeepMine),
            ),
          ],
        ),
      ),
    );
  }
}
