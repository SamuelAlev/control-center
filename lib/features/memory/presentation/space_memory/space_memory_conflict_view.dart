import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/documents/presentation/editor/document_markdown_panes.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:flutter/widgets.dart';

/// What the panel shows when a save met a newer version: what is saved now
/// beside the person's draft, both on the documents' Markdown surface, and the
/// two ways out (load the saved version, or save the draft over it).
class SpaceMemoryConflictView extends StatelessWidget {
  /// Creates a [SpaceMemoryConflictView].
  const SpaceMemoryConflictView({
    super.key,
    required this.workspaceId,
    required this.savedText,
    required this.savedBy,
    required this.draft,
    required this.saving,
    required this.onReload,
    required this.onOverwrite,
  });

  /// Workspace of the space (image resolution in the previews).
  final String workspaceId;

  /// The memory's text as the server holds it now.
  final String savedText;

  /// Who saved that text, when known.
  final String? savedBy;

  /// The person's unsaved text.
  final String draft;

  /// Whether the overwrite is on its way.
  final bool saving;

  /// Drops the draft and continues from the saved version.
  final VoidCallback onReload;

  /// Saves the draft on top of the saved version.
  final VoidCallback onOverwrite;

  /// From this width on the two versions sit side by side.
  static const double _besideWidth = 560;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsetsDirectional.all(AppSpacing.sm),
          child: CcAlert(
            title: l10n.spaceMemoryConflictTitle,
            description: Text(l10n.spaceMemoryConflictBody),
            variant: CcAlertVariant.warning,
            action: Wrap(
              spacing: AppSpacing.sm,
              runSpacing: AppSpacing.sm,
              children: [
                CcButton(
                  onPressed: saving ? null : onReload,
                  variant: CcButtonVariant.secondary,
                  size: CcButtonSize.sm,
                  child: Text(l10n.spaceMemoryConflictReload),
                ),
                CcButton(
                  onPressed: saving ? null : onOverwrite,
                  loading: saving,
                  size: CcButtonSize.sm,
                  child: Text(l10n.spaceMemoryConflictOverwrite),
                ),
              ],
            ),
          ),
        ),
        Expanded(
          child: LayoutBuilder(
            builder: (context, constraints) {
              final beside = constraints.maxWidth >= _besideWidth;
              return Flex(
                direction: beside ? Axis.horizontal : Axis.vertical,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Expanded(
                    child: _Version(
                      heading: l10n.spaceMemoryConflictLatest,
                      byline: savedBy,
                      text: savedText,
                      workspaceId: workspaceId,
                    ),
                  ),
                  Expanded(
                    child: _Version(
                      heading: l10n.spaceMemoryConflictDraft,
                      text: draft,
                      workspaceId: workspaceId,
                      leadingEdge: true,
                      beside: beside,
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ],
    );
  }
}

/// One of the two versions: a heading and its rendered text.
class _Version extends StatelessWidget {
  const _Version({
    required this.heading,
    required this.text,
    required this.workspaceId,
    this.byline,
    this.leadingEdge = false,
    this.beside = false,
  });

  final String heading;
  final String? byline;
  final String text;
  final String workspaceId;

  /// Whether a hairline separates this version from the one before it.
  final bool leadingEdge;

  /// Whether the versions sit side by side (the hairline is vertical).
  final bool beside;

  @override
  Widget build(BuildContext context) {
    final t = context.designSystem ?? DesignSystemTokens.light();
    final hairline = BorderSide(color: t.borderSecondary);
    return DecoratedBox(
      decoration: BoxDecoration(
        border: !leadingEdge
            ? null
            : beside
            ? BorderDirectional(start: hairline)
            : Border(top: hairline),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            color: t.rail,
            padding: const EdgeInsetsDirectional.symmetric(
              horizontal: AppSpacing.md,
              vertical: AppSpacing.xs,
            ),
            child: Text.rich(
              TextSpan(
                text: heading,
                style: CcTypography.label.copyWith(color: t.textPrimary),
                children: [
                  if (byline != null)
                    TextSpan(
                      text: ' · $byline',
                      style: CcTypography.caption.copyWith(
                        color: t.textSecondary,
                      ),
                    ),
                ],
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          Expanded(
            child: DocumentMarkdownPreviewPane(
              markdown: text,
              workspaceId: workspaceId,
            ),
          ),
        ],
      ),
    );
  }
}
