import 'package:cc_domain/features/pr_review/domain/value_objects/review_level.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/pr_review/presentation/widgets/pr_menu/pr_copy_payloads.dart';
import 'package:control_center/features/pr_review/presentation/widgets/pr_menu/pr_menu_model.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:flutter/widgets.dart';

/// The pull request menu's rows, in five groups: open and remind; copy;
/// people, labels and review; state and merge; close.
List<CcMenuItem> buildPrMenuItems(
  AppLocalizations l10n,
  PrMenuGates g,
  PrMenuActions a,
) {
  final pr = g.pr;
  final groups = <List<CcMenuItem>>[
    [
      CcMenuItem(
        label: l10n.openOnForge(g.forge.displayName),
        icon: AppIcons.externalLink,
        onSelected: a.openOnForge,
      ),
      if (g.editors.isNotEmpty)
        CcMenuItem.submenu(
          label: l10n.prMenuOpenIn,
          icon: AppIcons.code,
          children: [
            CcMenuItem(
              label: l10n.commentCopyPrompt,
              icon: AppIcons.sparkles,
              onSelected: () => a.copy(a.reviewPrompt),
            ),
            CcMenuItem.section(l10n.prMenuEditors),
            for (final e in g.editors)
              CcMenuItem(
                label: e.displayName,
                leading: (color) => a.editorLogo(e, color),
                onSelected: () => a.openInEditor(e),
              ),
          ],
        ),
      if (g.canRemind)
        CcMenuItem.panel(
          label: l10n.prMenuRemindMe,
          icon: AppIcons.clock,
          panelWidth: 320,
          trailingChild: g.reminderLabel == null
              ? null
              : _TrailingNote(g.reminderLabel!),
          panel: a.remindPanel,
        ),
    ],
    [
      CcMenuItem.submenu(
        label: l10n.copy,
        icon: AppIcons.copy,
        children: [
          CcMenuItem(
            label: l10n.prMenuCopyPrompt,
            onSelected: () => a.copy(a.reviewPrompt),
          ),
          CcMenuItem(
            label: l10n.prMenuCopyNumber,
            onSelected: () => a.copy(prNumberText(pr)),
          ),
          CcMenuItem(
            label: l10n.prMenuCopyAppLink,
            onSelected: () => a.copy(a.appLink),
          ),
          CcMenuItem(
            label: l10n.prMenuCopyTitleLink,
            onSelected: () => a.copy(a.titleLink),
          ),
          if (pr.headRef.isNotEmpty)
            CcMenuItem(
              label: l10n.prMenuCopyBranch,
              onSelected: () => a.copy(pr.headRef),
            ),
          if (g.checkoutCommand != null)
            CcMenuItem(
              label: l10n.prMenuCopyCheckout,
              onSelected: () => a.copy(g.checkoutCommand!),
            ),
          if (pr.htmlUrl.isNotEmpty) ...[
            const CcMenuItem.divider(),
            CcMenuItem(
              label: l10n.prMenuCopyForgeUrl(g.forge.displayName),
              onSelected: () => a.copy(pr.htmlUrl),
            ),
          ],
        ],
      ),
    ],
    [
      if (g.canEdit)
        CcMenuItem.panel(
          label: l10n.assignees,
          icon: AppIcons.userCheck,
          panel: a.assigneesPanel,
        ),
      if (g.canEditLabels)
        CcMenuItem.panel(
          label: l10n.labels,
          icon: AppIcons.tag,
          panel: a.labelsPanel,
        ),
      if (g.canEditReviewers)
        CcMenuItem.panel(
          label: l10n.reviewers,
          icon: AppIcons.users,
          panelWidth: 300,
          panel: a.reviewersPanel,
        ),
      if (g.canQuickApprove)
        CcMenuItem(
          label: l10n.quickApprovePullRequest,
          icon: AppIcons.check,
          onSelected: a.quickApprove,
        ),
      // A review is a pre-merge action. Every level starts one; the check
      // marks the level the workspace runs by default.
      if (pr.isOpen)
        CcMenuItem.submenu(
          label: l10n.askAi,
          icon: AppIcons.sparkles,
          leading: g.aiLoading ? (_) => const CcSpinner(size: 16) : null,
          enabled: !g.aiLoading,
          children: [
            for (final level in ReviewLevel.values)
              CcMenuItem(
                label: switch (level) {
                  ReviewLevel.light => l10n.reviewLevelLight,
                  ReviewLevel.balanced => l10n.reviewLevelBalanced,
                  ReviewLevel.thorough => l10n.reviewLevelThorough,
                },
                selected: level == g.reviewLevel,
                onSelected: () => a.askAi(level),
              ),
          ],
        ),
    ],
    [
      if (g.canToggleDraft && pr.isOpen)
        CcMenuItem(
          label: pr.isDraft ? l10n.markReadyForReview : l10n.convertToDraft,
          icon: pr.isDraft
              ? AppIcons.gitPullRequest
              : AppIcons.gitPullRequestDraft,
          onSelected: a.toggleDraft,
        ),
      if (g.mergeLabel != null)
        CcMenuItem(
          label: g.mergeLabel!,
          icon: AppIcons.gitMerge,
          onSelected: a.merge,
        ),
    ],
    [
      if (g.canClose && pr.isOpen)
        CcMenuItem(
          label: l10n.closePullRequest,
          icon: AppIcons.x,
          destructive: true,
          onSelected: a.close,
        ),
    ],
  ];
  final items = <CcMenuItem>[];
  for (final rows in groups) {
    if (rows.isEmpty) {
      continue;
    }
    if (items.isNotEmpty) {
      items.add(const CcMenuItem.divider());
    }
    items.addAll(rows);
  }
  return items;
}

/// The pending reminder's time on the Remind me row.
class _TrailingNote extends StatelessWidget {
  const _TrailingNote(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    final t = context.designSystem ?? DesignSystemTokens.light();
    return Text(
      text,
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: CcTypography.caption.copyWith(color: t.textTertiary),
    );
  }
}
