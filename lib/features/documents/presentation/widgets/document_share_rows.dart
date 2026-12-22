import 'package:cc_domain/cc_domain.dart' show UserDto, WorkspaceMemberDto;
import 'package:cc_domain/core/domain/authz/rebac_ref.dart';
import 'package:cc_domain/features/documents/domain/entities/document_access.dart';
import 'package:cc_domain/features/documents/domain/value_objects/document_permission.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:flutter/widgets.dart';

/// Translates a Zanzibar [DocumentRelation] storage name into localized UI text.
String localizedDocumentRole(AppLocalizations l10n, String rel) =>
    switch (rel) {
      'owner' => l10n.documentRoleOwner,
      'editor' => l10n.documentRoleEditor,
      _ => l10n.documentRoleViewer,
    };

/// Formats a [RebacSubject] into a readable person or workspace name.
String formatRebacSubjectLabel(
  AppLocalizations l10n,
  RebacSubject s, {
  required Map<String, UserDto> usersById,
}) {
  if (s.type == 'workspace') {
    return l10n.documentShareWithWorkspace;
  }
  if (s.type == 'user') {
    final u = usersById[s.id];
    return u != null ? '${u.displayName} (@${u.handle})' : s.id;
  }
  return s.canonical;
}

/// Toggle row for workspace-wide document visibility (`workspace:<id>#member`).
class DocumentWorkspaceShareRow extends StatelessWidget {
  /// Creates a [DocumentWorkspaceShareRow].
  const DocumentWorkspaceShareRow({
    super.key,
    required this.directGrant,
    required this.canShare,
    required this.onToggle,
    required this.onCycleRole,
  });

  /// Existing direct workspace grant, if any.
  final DocumentGrantView? directGrant;

  /// Whether caller holds `owner` permission to change grants.
  final bool canShare;

  /// Enables/disables workspace-wide access.
  final ValueChanged<bool> onToggle;

  /// Cycles between `viewer` and `editor` on the workspace grant.
  final VoidCallback onCycleRole;

  @override
  Widget build(BuildContext context) {
    final t = context.designSystem ?? DesignSystemTokens.light();
    final l10n = AppLocalizations.of(context);
    return Container(
      padding: const EdgeInsets.all(AppSpacing.sm),
      decoration: BoxDecoration(
        color: t.surface,
        border: Border.all(color: t.borderSecondary),
      ),
      child: Row(
        children: [
          Icon(AppIcons.globe, size: 16, color: t.textSecondary),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.documentShareWithWorkspace,
                  style: CcTypography.bodySm.copyWith(
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Text(
                  l10n.documentShareWorkspaceDesc,
                  style: CcTypography.caption.copyWith(color: t.textTertiary),
                ),
              ],
            ),
          ),
          if (directGrant != null && canShare)
            Padding(
              padding: const EdgeInsetsDirectional.only(end: AppSpacing.xs),
              child: CcButton(
                size: CcButtonSize.sm,
                variant: CcButtonVariant.ghost,
                onPressed: onCycleRole,
                child: Text(
                  localizedDocumentRole(l10n, directGrant!.tuple.relation),
                ),
              ),
            ),
          CcSwitch(
            value: directGrant != null,
            onChanged: canShare ? onToggle : null,
          ),
        ],
      ),
    );
  }
}

/// Principal selector + relation dropdown for adding a new Zanzibar grant.
class DocumentAddGrantRow extends StatelessWidget {
  /// Creates a [DocumentAddGrantRow].
  const DocumentAddGrantRow({
    super.key,
    required this.members,
    required this.usersById,
    required this.selectedRelation,
    required this.onRelationChanged,
    required this.onGrant,
  });

  /// Workspace members eligible for `user:<id>` grants.
  final List<WorkspaceMemberDto> members;

  /// Resolved user profiles indexed by user id.
  final Map<String, UserDto> usersById;

  /// Currently chosen relation for new grants.
  final DocumentRelation selectedRelation;

  /// Updates the relation dropdown selection.
  final ValueChanged<DocumentRelation> onRelationChanged;

  /// Issues a grant RPC for the selected principal and relation.
  final Future<void> Function(RebacSubject subject, DocumentRelation relation)
  onGrant;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Row(
      children: [
        Expanded(
          child: CcMenu(
            target: CcButton(
              size: CcButtonSize.sm,
              variant: CcButtonVariant.secondary,
              onPressed: null,
              child: Text(l10n.documentShareSelectSubject),
            ),
            searchable: true,
            items: [
              if (members.isNotEmpty) ...[
                CcMenuItem.section(l10n.documentSharePeopleGroup),
                for (final m in members)
                  CcMenuItem(
                    label: usersById[m.userId]?.displayName ?? m.userId,
                    icon: AppIcons.user,
                    onSelected: () =>
                        onGrant(RebacSubject.user(m.userId), selectedRelation),
                  ),
              ],
            ],
          ),
        ),
        const SizedBox(width: AppSpacing.xs),
        CcMenu(
          target: CcButton(
            size: CcButtonSize.sm,
            variant: CcButtonVariant.line,
            onPressed: null,
            child: Text(
              localizedDocumentRole(l10n, selectedRelation.storageName),
            ),
          ),
          items: [
            CcMenuItem(
              label: l10n.documentRoleViewer,
              selected: selectedRelation == DocumentRelation.viewer,
              onSelected: () => onRelationChanged(DocumentRelation.viewer),
            ),
            CcMenuItem(
              label: l10n.documentRoleEditor,
              selected: selectedRelation == DocumentRelation.editor,
              onSelected: () => onRelationChanged(DocumentRelation.editor),
            ),
            CcMenuItem(
              label: l10n.documentRoleOwner,
              selected: selectedRelation == DocumentRelation.owner,
              onSelected: () => onRelationChanged(DocumentRelation.owner),
            ),
          ],
        ),
      ],
    );
  }
}

/// One direct or inherited grant row inside `DocumentShareDialog`.
class DocumentGrantListRow extends StatelessWidget {
  /// Creates a [DocumentGrantListRow].
  const DocumentGrantListRow({
    super.key,
    required this.grant,
    required this.subjectLabel,
    required this.canRevoke,
    required this.onRevoke,
  });

  /// Grant tuple and optional ancestor provenance.
  final DocumentGrantView grant;

  /// Localized display label for the granted principal.
  final String subjectLabel;

  /// Whether the caller can revoke this grant (false for inherited or sole owner).
  final bool canRevoke;

  /// Revokes this direct grant.
  final VoidCallback onRevoke;

  @override
  Widget build(BuildContext context) {
    final t = context.designSystem ?? DesignSystemTokens.light();
    final l10n = AppLocalizations.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.xs),
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: t.borderSecondary)),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  subjectLabel,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: CcTypography.bodySm,
                ),
                if (grant.inherited && grant.sourceDocumentTitle != null)
                  Text(
                    l10n.documentShareInheritedFrom(grant.sourceDocumentTitle!),
                    style: CcTypography.caption.copyWith(color: t.textTertiary),
                  ),
              ],
            ),
          ),
          Text(
            localizedDocumentRole(l10n, grant.tuple.relation),
            style: CcTypography.caption.copyWith(color: t.textSecondary),
          ),
          if (canRevoke)
            CcIconButton(
              icon: AppIcons.x,
              size: CcButtonSize.sm,
              tooltip: l10n.documentShareRevoke,
              onPressed: onRevoke,
            ),
        ],
      ),
    );
  }
}
