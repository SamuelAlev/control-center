import 'dart:async';

import 'package:cc_domain/core/domain/entities/repo.dart';
import 'package:cc_domain/features/pr_review/domain/entities/enriched_pull_request.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pull_request.dart';
import 'package:cc_domain/features/ticketing/domain/entities/ticket.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/pr_review/presentation/widgets/pr_status_badge.dart';
import 'package:control_center/features/pr_review/presentation/widgets/pull_request_list/pr_list_shared.dart';
import 'package:control_center/features/pr_review/providers/pr_list_providers.dart';
import 'package:control_center/features/ticketing/providers/ticket_patch_provider.dart';
import 'package:control_center/features/ticketing/providers/ticketing_providers.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:control_center/shared/widgets/pr_title_text.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// A resolved pull request paired with the repo it belongs to.
typedef _ResolvedPr = ({PullRequest pr, Repo repo});

/// A card listing the pull requests linked to a ticket. Each linked PR is
/// resolved against the workspace's open PRs (so it renders with its title,
/// number and live status and opens the PR on tap); links to PRs that aren't
/// in the open list (merged, closed, or not yet loaded) fall back to showing
/// the raw node id. An add control links further PRs and rows are removable on
/// hover.
///
/// PRs are linked by their GitHub GraphQL node id — the same identifier the
/// `ticket_pr_link` MCP tool uses — so in-app links and agent-made links
/// share one representation.
class TicketLinkedPrsCard extends ConsumerWidget {
  /// Creates a [TicketLinkedPrsCard].
  const TicketLinkedPrsCard({
    super.key,
    required this.ticket,
    required this.workspaceId,
  });

  /// The ticket whose linked PRs are shown.
  final Ticket ticket;

  /// The workspace that owns the ticket.
  final String workspaceId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final t = context.designSystem ?? DesignSystemTokens.light();

    final repos =
        ref.watch(prsByRepoProvider).asData?.value.repos ??
        const <RepoPullRequests>[];
    final byNodeId = <String, _ResolvedPr>{
      for (final rp in repos)
        for (final pr in rp.prs) pr.externalId: (pr: pr, repo: rp.repo),
    };

    return Container(
      decoration: BoxDecoration(
        color: t.bgPrimary,
        borderRadius: AppRadii.brLg,
        border: Border.all(color: t.borderSecondary),
      ),
      padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  l10n.linkedPullRequests,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 0.4,
                    color: t.textTertiary,
                  ),
                ),
              ),
              _AddLinkedPrButton(
                ticket: ticket,
                workspaceId: workspaceId,
                repos: repos,
              ),
            ],
          ),
          if (ticket.linkedPrIds.isEmpty)
            Padding(
              padding: const EdgeInsets.only(top: 10),
              child: Text(
                l10n.noLinkedPullRequests,
                style: TextStyle(fontSize: 13, color: t.textQuaternary),
              ),
            )
          else
            for (final externalId in ticket.linkedPrIds)
              _LinkedPrRow(
                externalId: externalId,
                resolved: byNodeId[externalId],
                onOpen: byNodeId[externalId] == null
                    ? null
                    : () => openPrInRepo(
                        ref,
                        context,
                        byNodeId[externalId]!.repo,
                        byNodeId[externalId]!.pr.number,
                      ),
                onRemove: () => unawaited(
                  runTicketWrite(
                    () => ref
                        .read(ticketWorkflowServiceProvider)
                        .unlinkPullRequest(
                          ticket.id,
                          externalId,
                          workspaceId: workspaceId,
                        ),
                  ),
                ),
              ),
        ],
      ),
    );
  }
}

/// A single linked-PR row: status icon + title (or the raw node id when the PR
/// can't be resolved), tappable to open the PR, with hover-to-remove.
class _LinkedPrRow extends StatelessWidget {
  const _LinkedPrRow({
    required this.externalId,
    required this.resolved,
    required this.onOpen,
    required this.onRemove,
  });

  final String externalId;
  final _ResolvedPr? resolved;
  final VoidCallback? onOpen;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    final t = context.designSystem ?? DesignSystemTokens.light();
    final resolved = this.resolved;
    final status = resolved == null
        ? null
        : prStatusIconData(resolved.pr, context);

    final labelStyle = TextStyle(
      fontSize: resolved == null ? 12 : 13,
      color: resolved == null ? t.textQuaternary : t.textSecondary,
      fontWeight: resolved == null
          ? CcTypography.regularWeight
          : CcTypography.mediumWeight,
    );

    return CcTappable(
      onPressed: onOpen,
      // An unresolved PR cannot be opened, but its remove control must still
      // be reachable, and it only shows while the row has focus or hover.
      focusableWhenDisabled: true,
      builder: (context, states) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 5),
        child: Row(
          children: [
            Icon(
              status?.icon ?? AppIcons.gitPullRequest,
              size: 14,
              color: status?.color ?? t.fgBrandPrimary,
            ),
            const SizedBox(width: 8),
            Expanded(
              child: resolved == null
                  ? Text(
                      externalId,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: labelStyle,
                    )
                  : PrTitleText(
                      resolved.pr.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: labelStyle,
                      leading: [
                        TextSpan(
                          text: '#${resolved.pr.number}  ',
                          style: labelStyle,
                        ),
                      ],
                    ),
            ),
            // Focus on the row includes focus on this button, so tabbing
            // onto it keeps it shown.
            if (states.contains(WidgetState.hovered) ||
                states.contains(WidgetState.focused))
              CcTappable(
                onPressed: onRemove,
                semanticLabel: AppLocalizations.of(
                  context,
                ).removeLabel(resolved?.pr.title ?? externalId),
                builder: (context, states) => Padding(
                  padding: const EdgeInsetsDirectional.only(start: 6),
                  child: Icon(AppIcons.x, size: 14, color: t.fgQuaternary),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

/// The "+" control that opens a popover of the workspace's open PRs, grouped by
/// repo. Tapping a PR toggles its link; already-linked PRs show a check. The
/// popover stays open for multi-select and reflects link changes live.
class _AddLinkedPrButton extends ConsumerStatefulWidget {
  const _AddLinkedPrButton({
    required this.ticket,
    required this.workspaceId,
    required this.repos,
  });

  final Ticket ticket;
  final String workspaceId;
  final List<RepoPullRequests> repos;

  @override
  ConsumerState<_AddLinkedPrButton> createState() => _AddLinkedPrButtonState();
}

class _AddLinkedPrButtonState extends ConsumerState<_AddLinkedPrButton> {
  final CcOverlayController _controller = CcOverlayController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _toggleLink(PullRequest pr) {
    final workflow = ref.read(ticketWorkflowServiceProvider);
    if (widget.ticket.linkedPrIds.contains(pr.externalId)) {
      unawaited(
        runTicketWrite(
          () => workflow.unlinkPullRequest(
            widget.ticket.id,
            pr.externalId,
            workspaceId: widget.workspaceId,
          ),
        ),
      );
    } else {
      unawaited(
        runTicketWrite(
          () => workflow.linkPullRequest(
            widget.ticket.id,
            pr.externalId,
            workspaceId: widget.workspaceId,
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final t = context.designSystem ?? DesignSystemTokens.light();
    final card = CcCardTokens.panel(t);
    final reposWithPrs = widget.repos.where((r) => r.prs.isNotEmpty).toList();

    return CcPopover(
      controller: _controller,
      toggleOnTargetTap: false,
      target: CcTappable(
        onPressed: _controller.toggle,
        semanticLabel: l10n.linkPullRequest,
        builder: (context, states) => Padding(
          padding: const EdgeInsets.all(2),
          child: Icon(AppIcons.plus, size: 16, color: t.fgTertiary),
        ),
      ),
      overlayBuilder: (context, _) => ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 320),
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: card.bg,
            borderRadius: AppRadii.brLg,
            border: Border.all(color: card.border),
            boxShadow: CcElevation.floating,
          ),
          child: ClipRRect(
            borderRadius: AppRadii.brLg,
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: reposWithPrs.isEmpty
                  ? Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),
                      child: Text(
                        l10n.noOpenPullRequests,
                        style: TextStyle(fontSize: 13, color: t.textTertiary),
                      ),
                    )
                  : Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        for (var i = 0; i < reposWithPrs.length; i++) ...[
                          if (i > 0) const CcDivider(),
                          _MenuSectionLabel(
                            label: reposWithPrs[i].repo.fullName,
                          ),
                          for (final pr in reposWithPrs[i].prs)
                            CcTile(
                              leading: Icon(
                                prStatusIconData(pr, context).icon,
                                size: 16,
                                color: prStatusIconData(pr, context).color,
                              ),
                              title: PrTitleText(
                                '#${pr.number}  ${pr.title}',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                              trailing:
                                  widget.ticket.linkedPrIds.contains(
                                    pr.externalId,
                                  )
                                  ? const Icon(AppIcons.check, size: 16)
                                  : null,
                              onTap: () => _toggleLink(pr),
                            ),
                        ],
                      ],
                    ),
            ),
          ),
        ),
      ),
    );
  }
}

/// A small caption-cased header that titles a section of menu rows.
class _MenuSectionLabel extends StatelessWidget {
  const _MenuSectionLabel({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    final t = context.designSystem ?? DesignSystemTokens.light();
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 8, 12, 4),
      child: Text(
        label,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.3,
          color: t.textTertiary,
        ),
      ),
    );
  }
}
