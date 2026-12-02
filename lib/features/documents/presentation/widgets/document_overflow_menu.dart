import 'package:cc_domain/features/documents/domain/entities/document.dart';
import 'package:cc_domain/features/documents/domain/entities/document_access.dart';
import 'package:cc_domain/features/documents/domain/value_objects/document_kind.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:flutter/widgets.dart';

/// Builds the full Linear-inspired overflow menu items for the open document's
/// `…` button.
List<CcMenuItem> buildDocumentOverflowMenuItems({
  required AppLocalizations l10n,
  required Document document,
  required DocumentCapabilities capabilities,
  required bool pinned,
  required bool favorited,
  required bool showAuthorNames,
  required VoidCallback onMoveTo,
  required VoidCallback onRemoveParent,
  required VoidCallback onAddSubpage,
  required VoidCallback onRename,
  required VoidCallback onDuplicate,
  required VoidCallback onOpenShare,
  required VoidCallback onCopyLink,
  required VoidCallback onCopySource,
  required VoidCallback onTogglePin,
  required VoidCallback onToggleFavorite,
  required VoidCallback onShowHistory,
  required VoidCallback onToggleAuthorNames,
  required VoidCallback onDownloadMarkdownOrMarkdraw,
  required VoidCallback? onDownloadPng,
  required VoidCallback? onDownloadSvg,
  required VoidCallback? onDownloadPdf,
  required VoidCallback onDelete,
}) => [
  if (capabilities.canShare) ...[
    CcMenuItem(
      label: l10n.documentMoveTo,
      icon: AppIcons.move,
      onSelected: onMoveTo,
    ),
    if (document.parentId != null)
      CcMenuItem(
        label: l10n.documentRemoveParent,
        icon: AppIcons.unlink,
        onSelected: onRemoveParent,
      ),
  ],
  if (capabilities.canEdit) ...[
    CcMenuItem(
      label: l10n.documentAddSubpage,
      icon: AppIcons.filePlus,
      onSelected: onAddSubpage,
    ),
    const CcMenuItem.divider(),
    CcMenuItem(
      label: l10n.documentRename,
      icon: AppIcons.pencil,
      onSelected: onRename,
    ),
  ],
  CcMenuItem(
    label: l10n.documentDuplicate,
    icon: AppIcons.copy,
    onSelected: onDuplicate,
  ),
  CcMenuItem(
    label: l10n.documentShareMenu,
    icon: AppIcons.share2,
    onSelected: onOpenShare,
  ),
  CcMenuItem.submenu(
    label: l10n.documentCopyLink,
    icon: AppIcons.link,
    children: [
      CcMenuItem(
        label: l10n.documentCopyLink,
        icon: AppIcons.link,
        onSelected: onCopyLink,
      ),
      CcMenuItem(
        label: l10n.documentCopyMarkdown,
        icon: AppIcons.code,
        onSelected: onCopySource,
      ),
    ],
  ),
  const CcMenuItem.divider(),
  CcMenuItem(
    label: pinned ? l10n.documentUnpinFromDocuments : l10n.documentPinToDocuments,
    icon: pinned ? AppIcons.pinOff : AppIcons.pin,
    onSelected: onTogglePin,
  ),
  CcMenuItem(
    label: favorited ? l10n.documentUnfavorite : l10n.documentFavorite,
    icon: AppIcons.star,
    onSelected: onToggleFavorite,
  ),
  const CcMenuItem.divider(),
  CcMenuItem(
    label: l10n.documentShowHistory,
    icon: AppIcons.clock,
    onSelected: onShowHistory,
  ),
  CcMenuItem(
    label: l10n.documentShowAuthorNames,
    icon: AppIcons.userCheck,
    selected: showAuthorNames,
    onSelected: onToggleAuthorNames,
  ),
  CcMenuItem.submenu(
    label: l10n.documentDownload,
    icon: AppIcons.download,
    children: [
      CcMenuItem(
        label: document.kind == DocumentKind.canvas
            ? l10n.documentDownloadMarkdraw
            : l10n.documentDownloadMarkdown,
        icon: AppIcons.fileText,
        onSelected: onDownloadMarkdownOrMarkdraw,
      ),
      if (onDownloadPng != null)
        CcMenuItem(
          label: l10n.documentDownloadPng,
          icon: AppIcons.image,
          onSelected: onDownloadPng,
        ),
      if (onDownloadSvg != null)
        CcMenuItem(
          label: l10n.documentDownloadSvg,
          icon: AppIcons.workflow,
          onSelected: onDownloadSvg,
        ),
      if (onDownloadPdf != null)
        CcMenuItem(
          label: l10n.documentDownloadPdf,
          icon: AppIcons.fileText,
          onSelected: onDownloadPdf,
        ),
    ],
  ),
  if (capabilities.canDelete) ...[
    const CcMenuItem.divider(),
    CcMenuItem(
      label: l10n.documentDelete,
      icon: AppIcons.trash2,
      destructive: true,
      onSelected: onDelete,
    ),
  ],
];
