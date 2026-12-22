import 'package:cc_domain/cc_domain.dart' show UserDto;
import 'package:cc_domain/core/domain/value_objects/principal.dart';
import 'package:cc_domain/features/documents/domain/entities/document_revision.dart';
import 'package:cc_domain/features/documents/domain/value_objects/document_kind.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/documents/presentation/editor/document_canvas_loader.dart';
import 'package:control_center/features/documents/providers/document_providers.dart';
import 'package:control_center/features/identity/providers/identity_providers.dart';
import 'package:control_center/features/messaging/providers/conversation_tree.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:control_center/shared/widgets/markdown/styled_markdown_body.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Slide-over drawer listing immutable revisions with preview and restore.
class DocumentHistoryDrawer extends ConsumerStatefulWidget {
  /// Creates a [DocumentHistoryDrawer].
  const DocumentHistoryDrawer({
    super.key,
    required this.workspaceId,
    required this.documentId,
    required this.headRevisionId,
    required this.kind,
    required this.canEdit,
    required this.onRestoreRevision,
    required this.onClose,
  });

  /// The drawer's width beside the editor. A narrower page gives it less.
  static const double width = 340;

  /// Owning workspace identifier.
  final String workspaceId;

  /// Document identifier whose revision log is shown.
  final String documentId;

  /// The document's head revision: the entry marked as current, and the
  /// signal to read the log again when it moves (someone else saved).
  final String? headRevisionId;

  /// Document editor kind (`text` vs `canvas`).
  final DocumentKind kind;

  /// Whether the caller may restore historical snapshots.
  final bool canEdit;

  /// Restores the selected revision id.
  final ValueChanged<String> onRestoreRevision;

  /// Closes the history drawer.
  final VoidCallback onClose;

  @override
  ConsumerState<DocumentHistoryDrawer> createState() =>
      _DocumentHistoryDrawerState();
}

class _DocumentHistoryDrawerState extends ConsumerState<DocumentHistoryDrawer> {
  String? _selectedId;

  DocumentRef get _doc =>
      (workspaceId: widget.workspaceId, documentId: widget.documentId);

  @override
  void didUpdateWidget(DocumentHistoryDrawer oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.headRevisionId != widget.headRevisionId) {
      // After the frame: this runs while the tree is building, and
      // invalidating there marks the provider scope dirty mid-build.
      final doc = _doc;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          ref.invalidate(documentRevisionsProvider(doc));
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = context.designSystem ?? DesignSystemTokens.light();
    final l10n = AppLocalizations.of(context);
    final revisionsAsync = ref.watch(documentRevisionsProvider(_doc));
    final usersById =
        ref.watch(usersByIdProvider).value ?? const <String, UserDto>{};

    return Container(
      width: DocumentHistoryDrawer.width,
      decoration: BoxDecoration(
        color: t.surface,
        border: BorderDirectional(start: BorderSide(color: t.borderSecondary)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            height: 44,
            padding: const EdgeInsetsDirectional.symmetric(
              horizontal: AppSpacing.md,
            ),
            decoration: BoxDecoration(
              border: Border(bottom: BorderSide(color: t.borderSecondary)),
            ),
            child: Row(
              children: [
                Icon(AppIcons.clock, size: 15, color: t.textSecondary),
                const SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: Text(
                    l10n.documentHistoryTitle,
                    style: CcTypography.bodySm.copyWith(
                      fontWeight: FontWeight.w600,
                      color: t.textPrimary,
                    ),
                  ),
                ),
                CcIconButton(
                  icon: AppIcons.x,
                  size: CcButtonSize.sm,
                  tooltip: l10n.close,
                  onPressed: widget.onClose,
                ),
              ],
            ),
          ),
          Expanded(
            child: revisionsAsync.when(
              loading: () => const Center(child: CcSpinner()),
              error: (e, _) => Center(
                child: Padding(
                  padding: const EdgeInsets.all(AppSpacing.md),
                  child: Text(documentErrorMessage(l10n, e)),
                ),
              ),
              data: (revisions) {
                if (revisions.isEmpty) {
                  return Center(
                    child: Text(
                      l10n.documentHistoryEmpty,
                      style: CcTypography.bodySm.copyWith(
                        color: t.textTertiary,
                      ),
                    ),
                  );
                }
                final selected =
                    revisions.where((r) => r.id == _selectedId).firstOrNull ??
                    revisions.first;
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    ConstrainedBox(
                      constraints: const BoxConstraints(maxHeight: 220),
                      child: ListView.builder(
                        shrinkWrap: true,
                        itemCount: revisions.length,
                        itemBuilder: (context, i) => _revisionRow(
                          t,
                          l10n,
                          rev: revisions[i],
                          author: _authorOf(revisions[i], usersById, l10n),
                          isCurrent: widget.headRevisionId == null
                              ? i == 0
                              : revisions[i].id == widget.headRevisionId,
                          selected: revisions[i].id == selected.id,
                        ),
                      ),
                    ),
                    Container(height: 1, color: t.borderSecondary),
                    Expanded(child: _preview(l10n, selected)),
                    if (widget.canEdit && selected.id != revisions.first.id)
                      Container(
                        padding: const EdgeInsets.all(AppSpacing.sm),
                        decoration: BoxDecoration(
                          border: Border(
                            top: BorderSide(color: t.borderSecondary),
                          ),
                        ),
                        child: CcButton(
                          size: CcButtonSize.sm,
                          variant: CcButtonVariant.primary,
                          onPressed: () =>
                              widget.onRestoreRevision(selected.id),
                          child: Text(l10n.documentHistoryRestore),
                        ),
                      ),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  /// The body of the selected revision: a board as its drawing, a text
  /// document as rendered markdown. The log carries no body, so it is read
  /// when a revision is picked.
  Widget _preview(AppLocalizations l10n, DocumentRevision selected) {
    final body = ref.watch(
      documentRevisionBodyProvider((doc: _doc, revisionId: selected.id)),
    );
    return body.when(
      loading: () => const Center(child: CcSpinner()),
      error: (e, _) => Center(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Text(documentErrorMessage(l10n, e)),
        ),
      ),
      data: (revision) => widget.kind == DocumentKind.canvas
          ? CanvasLibraryGate(
              builder: (context, _, revisionPreview) => revisionPreview(
                workspaceId: _doc.workspaceId,
                source: revision.content,
                semanticLabel: l10n.documentHistoryRevision(
                  selected.revisionNumber,
                ),
              ),
            )
          : SingleChildScrollView(
              padding: const EdgeInsets.all(AppSpacing.md),
              child: StyledMarkdownBody(data: revision.content, compact: true),
            ),
    );
  }

  /// Who wrote [rev], by name: a person's display name, an agent by its
  /// conversation's title, or what kind of author it was when there is no
  /// name.
  String _authorOf(
    DocumentRevision rev,
    Map<String, UserDto> usersById,
    AppLocalizations l10n,
  ) {
    final name = rev.authorType == 'agent'
        ? switch (AgentPrincipal.tryFromId(rev.authorId ?? '')) {
            final agent? =>
              ref
                  .watch(
                    conversationByIdProvider((
                      workspaceId: widget.workspaceId,
                      conversationId: agent.conversationId,
                    )),
                  )
                  .value
                  ?.title,
            null => null,
          }
        : usersById[rev.authorId]?.displayName;
    if (name != null && name.isNotEmpty) {
      return name;
    }
    return rev.authorType == 'agent'
        ? l10n.documentShareAgentsGroup
        : l10n.documentSharePeopleGroup;
  }

  Widget _revisionRow(
    DesignSystemTokens t,
    AppLocalizations l10n, {
    required DocumentRevision rev,
    required String author,
    required bool isCurrent,
    required bool selected,
  }) => CcTappable(
    onPressed: () => setState(() => _selectedId = rev.id),
    semanticSelected: selected,
    builder: (context, states) => Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.sm,
      ),
      decoration: BoxDecoration(
        color: selected
            ? t.hoverStrong
            : states.contains(WidgetState.hovered)
            ? t.hover
            : t.surface,
        border: Border(bottom: BorderSide(color: t.borderSecondary)),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.documentHistoryRevision(rev.revisionNumber),
                  style: CcTypography.bodySm.copyWith(
                    fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
                    color: t.textPrimary,
                  ),
                ),
                Text(
                  rev.summary ?? l10n.documentUpdatedBy(author),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: CcTypography.caption.copyWith(color: t.textTertiary),
                ),
              ],
            ),
          ),
          if (isCurrent)
            CcBadge(label: l10n.documentSaved, variant: CcBadgeVariant.neutral),
        ],
      ),
    ),
  );
}
