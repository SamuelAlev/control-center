import 'package:cc_domain/cc_domain.dart' show UserDto, WorkspaceMemberDto;
import 'package:cc_domain/core/domain/authz/rebac_ref.dart';
import 'package:cc_domain/features/documents/domain/entities/document.dart';
import 'package:cc_domain/features/documents/domain/entities/document_access.dart';
import 'package:cc_domain/features/documents/domain/value_objects/document_permission.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/agents/providers/agent_providers.dart';
import 'package:control_center/features/documents/presentation/widgets/document_share_rows.dart';
import 'package:control_center/features/documents/providers/document_providers.dart';
import 'package:control_center/features/identity/providers/identity_providers.dart';
import 'package:control_center/features/teams/providers/team_providers.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Opens the Zanzibar ReBAC Share modal for [document].
Future<void> showDocumentShareDialog(
  BuildContext context, {
  required Document document,
  required bool canShare,
  required VoidCallback onCopyLink,
}) => showCcDialog<void>(
  context: context,
  builder: (_) => DocumentShareDialog(
    document: document,
    canShare: canShare,
    onCopyLink: onCopyLink,
  ),
);

/// Zanzibar ReBAC permissions manager for people, agents, teams, and workspace.
class DocumentShareDialog extends ConsumerStatefulWidget {
  /// Creates a [DocumentShareDialog].
  const DocumentShareDialog({
    super.key,
    required this.document,
    required this.canShare,
    required this.onCopyLink,
  });

  /// Document whose Zanzibar grants are managed.
  final Document document;

  /// Whether the caller holds `owner` permission to add or revoke grants.
  final bool canShare;

  /// Copies the in-app document route link.
  final VoidCallback onCopyLink;

  @override
  ConsumerState<DocumentShareDialog> createState() =>
      _DocumentShareDialogState();
}

class _DocumentShareDialogState extends ConsumerState<DocumentShareDialog> {
  DocumentRelation _newRelation = DocumentRelation.viewer;

  Future<void> _grant(RebacSubject subject, DocumentRelation rel) async {
    final l10n = AppLocalizations.of(context);
    try {
      await ref
          .read(documentActionsProvider(widget.document.workspaceId))
          .grant(documentId: widget.document.id, relation: rel, subject: subject);
    } on Object catch (e) {
      if (mounted) {
        CcToastScope.maybeOf(context)?.show(
          documentErrorMessage(l10n, e),
          variant: CcToastVariant.danger,
        );
      }
    }
  }

  Future<void> _revoke(RebacSubject subject, String relationName) async {
    final l10n = AppLocalizations.of(context);
    final rel = DocumentRelation.tryFromStorage(relationName);
    if (rel == null) {
      return;
    }
    try {
      await ref
          .read(documentActionsProvider(widget.document.workspaceId))
          .revoke(
            documentId: widget.document.id,
            relation: rel,
            subject: subject,
          );
    } on Object catch (e) {
      if (mounted) {
        CcToastScope.maybeOf(context)?.show(
          documentErrorMessage(l10n, e),
          variant: CcToastVariant.danger,
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = context.designSystem ?? DesignSystemTokens.light();
    final l10n = AppLocalizations.of(context);
    final wsId = widget.document.workspaceId;
    final grantsAsync = ref.watch(
      documentGrantsProvider((
        workspaceId: wsId,
        documentId: widget.document.id,
      )),
    );
    final usersById =
        ref.watch(usersByIdProvider).value ?? const <String, UserDto>{};
    final members = ref.watch(workspaceMembersProvider(wsId)).value ??
        const <WorkspaceMemberDto>[];
    final agents = ref.watch(workspaceAgentsProvider(wsId)).value ?? const [];
    final teams = ref.watch(teamsForWorkspaceProvider(wsId)).value ?? const [];

    final grants = grantsAsync.value?.grants ?? const <DocumentGrantView>[];
    final directOwnerCount = grants
        .where((g) => !g.inherited && g.tuple.relation == 'owner')
        .length;
    final wsSubject = RebacSubject.workspaceMembers(wsId);
    final directWsGrant = grants
        .where((g) => !g.inherited && g.tuple.subject == wsSubject)
        .firstOrNull;

    return DefaultTextStyle(
      style: CcTypography.body.copyWith(
        color: t.textPrimary,
        decoration: TextDecoration.none,
      ),
      child: CcDialog(
        title: l10n.documentShareTitle(widget.document.title),
        onClose: () => Navigator.of(context).pop(),
        maxWidth: 520,
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              l10n.documentShareSubtitle,
              style: CcTypography.bodySm.copyWith(color: t.textSecondary),
            ),
            const SizedBox(height: AppSpacing.md),
            DocumentWorkspaceShareRow(
              directGrant: directWsGrant,
              canShare: widget.canShare,
              onToggle: (on) {
                if (on) {
                  _grant(wsSubject, DocumentRelation.viewer);
                } else {
                  _revoke(wsSubject, directWsGrant!.tuple.relation);
                }
              },
              onCycleRole: () {
                final next = directWsGrant?.tuple.relation == 'editor'
                    ? DocumentRelation.viewer
                    : DocumentRelation.editor;
                _grant(wsSubject, next);
              },
            ),
            if (widget.canShare) ...[
              const SizedBox(height: AppSpacing.md),
              DocumentAddGrantRow(
                members: members,
                usersById: usersById,
                agents: agents,
                teams: teams,
                selectedRelation: _newRelation,
                onRelationChanged: (r) => setState(() => _newRelation = r),
                onGrant: _grant,
              ),
            ],
            const SizedBox(height: AppSpacing.md),
            Text(
              l10n.documentShareAccessList,
              style: CcTypography.caption.copyWith(color: t.textTertiary),
            ),
            const SizedBox(height: AppSpacing.xs),
            ConstrainedBox(
              constraints: const BoxConstraints(maxHeight: 200),
              child: grants.isEmpty
                  ? Text(
                      l10n.documentShareNoAccess,
                      style: CcTypography.bodySm.copyWith(color: t.textSecondary),
                    )
                  : ListView.builder(
                      shrinkWrap: true,
                      itemCount: grants.length,
                      itemBuilder: (context, i) {
                        final g = grants[i];
                        final isSoleOwner =
                            !g.inherited &&
                            g.tuple.relation == 'owner' &&
                            directOwnerCount <= 1;
                        return DocumentGrantListRow(
                          grant: g,
                          subjectLabel: formatRebacSubjectLabel(
                            l10n,
                            g.tuple.subject,
                            usersById: usersById,
                            agents: agents,
                            teams: teams,
                          ),
                          canRevoke:
                              widget.canShare && !g.inherited && !isSoleOwner,
                          onRevoke: () => _revoke(
                            g.tuple.subject,
                            g.tuple.relation,
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
        actions: [
          CcButton(
            size: CcButtonSize.sm,
            variant: CcButtonVariant.secondary,
            onPressed: widget.onCopyLink,
            child: Text(l10n.documentCopyLink),
          ),
          CcButton(
            size: CcButtonSize.sm,
            variant: CcButtonVariant.primary,
            onPressed: () => Navigator.of(context).pop(),
            child: Text(l10n.close),
          ),
        ],
      ),
    );
  }
}
