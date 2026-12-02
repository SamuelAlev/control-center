import 'package:cc_domain/features/documents/domain/entities/document.dart';
import 'package:cc_domain/features/documents/domain/entities/document_access.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/documents/presentation/widgets/document_icon_badge.dart';
import 'package:control_center/features/documents/providers/document_providers.dart'
    show documentErrorMessage;
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:flutter/widgets.dart';

/// Opens a cycle-safe dialog to reparent [document] under another document or
/// move it back to top-level `My documents`.
///
/// The dialog runs [onMove] itself (`null` is the top level): it closes once
/// the move lands and stays open with the refusal when it does not. Completes
/// with whether [document] moved.
Future<bool> showDocumentMoveDialog(
  BuildContext context, {
  required Document document,
  required List<DocumentSummary> allSummaries,
  required Future<void> Function(String? parentId) onMove,
}) async =>
    await showCcDialog<bool>(
      context: context,
      builder: (_) => DocumentMoveDialog(
        document: document,
        allSummaries: allSummaries,
        onMove: onMove,
      ),
    ) ??
    false;

/// The documents [document] may be moved under: every one in [allSummaries]
/// the caller can edit, except [document] itself and its descendants (the
/// server refuses a move into its own subtree, so it is never offered).
List<Document> documentMoveTargets(
  Document document,
  List<DocumentSummary> allSummaries,
) {
  final byId = {for (final s in allSummaries) s.document.id: s.document};
  // A target is inside the subtree when walking up from it reaches the
  // document. The visited set ends the walk on a parent cycle.
  bool insideSubtree(Document candidate) {
    final visited = <String>{};
    String? cursor = candidate.id;
    while (cursor != null && visited.add(cursor)) {
      if (cursor == document.id) {
        return true;
      }
      cursor = byId[cursor]?.parentId;
    }
    return false;
  }

  return [
    for (final s in allSummaries)
      if (s.capabilities.canEdit && !insideSubtree(s.document)) s.document,
  ];
}

/// Destination picker modal for `Move to` / `Set parent document`.
class DocumentMoveDialog extends StatefulWidget {
  /// Creates a [DocumentMoveDialog].
  const DocumentMoveDialog({
    super.key,
    required this.document,
    required this.allSummaries,
    required this.onMove,
  });

  /// Document being reparented.
  final Document document;

  /// Accessible workspace documents considered as parent targets.
  final List<DocumentSummary> allSummaries;

  /// Moves [document] under the picked parent (`null`: the top level).
  final Future<void> Function(String? parentId) onMove;

  @override
  State<DocumentMoveDialog> createState() => _DocumentMoveDialogState();
}

class _DocumentMoveDialogState extends State<DocumentMoveDialog> {
  bool _moving = false;
  String? _error;

  Future<void> _pick(String? parentId) async {
    if (_moving) {
      return;
    }
    if (parentId == widget.document.parentId) {
      Navigator.of(context).pop(false);
      return;
    }
    final l10n = AppLocalizations.of(context);
    setState(() {
      _moving = true;
      _error = null;
    });
    try {
      await widget.onMove(parentId);
    } on Object catch (error) {
      if (mounted) {
        setState(() {
          _moving = false;
          _error = documentErrorMessage(l10n, error);
        });
      }
      return;
    }
    if (mounted) {
      Navigator.of(context).pop(true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = context.designSystem ?? DesignSystemTokens.light();
    final l10n = AppLocalizations.of(context);
    final document = widget.document;
    final candidates = documentMoveTargets(document, widget.allSummaries);
    final error = _error;

    return DefaultTextStyle(
      style: CcTypography.body.copyWith(
        color: t.textPrimary,
        decoration: TextDecoration.none,
      ),
      child: CcDialog(
        title: l10n.documentMoveTitle,
        onClose: () => Navigator.of(context).pop(false),
        maxWidth: 420,
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (error != null) ...[
              CcAlert(title: error, variant: CcAlertVariant.danger),
              const SizedBox(height: AppSpacing.sm),
            ],
            ConstrainedBox(
              constraints: const BoxConstraints(maxHeight: 320),
              child: ListView(
                shrinkWrap: true,
                children: [
                  _row(
                    t,
                    label: l10n.documentMoveRoot,
                    icon: const Icon(AppIcons.folderOpen, size: 15),
                    selected: document.parentId == null,
                    onTap: () => _pick(null),
                  ),
                  for (final c in candidates)
                    _row(
                      t,
                      label: c.title,
                      icon: DocumentIconBadge(
                        icon: c.icon,
                        kind: c.kind,
                        size: 15,
                      ),
                      selected: document.parentId == c.id,
                      onTap: () => _pick(c.id),
                    ),
                ],
              ),
            ),
          ],
        ),
        actions: [
          CcButton(
            size: CcButtonSize.sm,
            variant: CcButtonVariant.secondary,
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(l10n.cancel),
          ),
        ],
      ),
    );
  }

  Widget _row(
    DesignSystemTokens t, {
    required String label,
    required Widget icon,
    required bool selected,
    required VoidCallback onTap,
  }) => CcTappable(
    // Inert while a move is in flight: one pick, one move.
    onPressed: _moving ? null : onTap,
    semanticLabel: label,
    semanticSelected: selected,
    builder: (context, states) => Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.sm,
        vertical: AppSpacing.sm,
      ),
      decoration: BoxDecoration(
        color: selected || states.contains(WidgetState.hovered)
            ? t.hoverStrong
            : t.panel,
        border: Border(bottom: BorderSide(color: t.borderSecondary)),
      ),
      child: Row(
        children: [
          icon,
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: CcTypography.bodySm,
            ),
          ),
          if (selected) Icon(AppIcons.check, size: 14, color: t.accent),
        ],
      ),
    ),
  );
}
