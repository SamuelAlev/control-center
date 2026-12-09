import 'dart:async';

import 'package:cc_domain/core/domain/entities/agent.dart';
import 'package:cc_domain/core/domain/value_objects/principal.dart';
import 'package:cc_domain/features/ticketing/domain/entities/ticket.dart';
import 'package:cc_domain/features/ticketing/domain/entities/ticket_priority.dart';
import 'package:cc_domain/features/ticketing/domain/entities/ticket_status.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/agents/providers/agent_providers.dart';
import 'package:control_center/features/identity/providers/identity_providers.dart';
import 'package:control_center/features/ticketing/presentation/ticket_view_mode.dart';
import 'package:control_center/features/ticketing/presentation/widgets/new_ticket_dialog.dart';
import 'package:control_center/features/ticketing/presentation/widgets/ticket_context_menu.dart';
import 'package:control_center/features/ticketing/presentation/widgets/ticket_context_menu_keys.dart';
import 'package:control_center/features/ticketing/presentation/widgets/ticket_detail_panel.dart';
import 'package:control_center/features/ticketing/presentation/widgets/ticket_property_pickers.dart';
import 'package:control_center/features/ticketing/presentation/widgets/ticket_visuals.dart';
import 'package:control_center/features/ticketing/providers/ticket_patch_provider.dart';
import 'package:control_center/features/ticketing/providers/ticketing_providers.dart';
import 'package:control_center/features/workspaces/providers/workspace_providers.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/router/routes.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:control_center/shared/utils/failure_message.dart';
import 'package:control_center/shared/widgets/app_card.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

/// Statuses offered by the bulk-action status picker (terminal-reopening and
/// `none` are excluded; illegal transitions per-ticket are simply skipped).
const _bulkStatuses = [
  TicketStatus.backlog,
  TicketStatus.open,
  TicketStatus.inProgress,
  TicketStatus.blocked,
  TicketStatus.inReview,
  TicketStatus.done,
  TicketStatus.cancelled,
];

/// The tickets screen — a Linear-style grouped list (default) or a kanban
/// board, switchable via a persisted view toggle. The header exposes a "New
/// ticket" action beside the view toggle.
class TicketsScreen extends ConsumerWidget {
  /// Creates a [TicketsScreen].
  const TicketsScreen({super.key, this.selectedTicketId});

  /// The ticket opened in the detail panel (sourced from the route), or null
  /// when nothing is selected.
  final String? selectedTicketId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final t = context.designSystem ?? DesignSystemTokens.light();
    final workspaceId = ref.watch(activeWorkspaceIdProvider);

    if (workspaceId == null) {
      return _EmptyState(message: l10n.noTicketsYet);
    }

    final boardAsync = ref.watch(ticketBoardProvider(workspaceId));
    final viewMode = ref.watch(ticketViewModeProvider);
    final agents =
        ref.watch(workspaceAgentsProvider(workspaceId)).asData?.value ??
        const <Agent>[];
    final agentNames = {for (final a in agents) a.id: a.name};

    return ColoredBox(
      color: t.canvas,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _Header(
            count:
                boardAsync.asData?.value.values.fold<int>(
                  0,
                  (s, l) => s + l.length,
                ) ??
                0,
            viewMode: viewMode,
            onViewMode: (m) {
              ref.read(ticketViewModeProvider.notifier).setMode(m);
              ref.read(ticketSelectionProvider.notifier).clear();
            },
            workspaceId: workspaceId,
          ),
          Container(height: 1, color: t.borderSecondary),
          Expanded(
            // The bulk-action bar floats over the whole frame (list + detail),
            // pinned to the bottom-centre — not just over the list pane.
            child: Stack(
              children: [
                Positioned.fill(
                  child: boardAsync.when(
                    loading: () => const Center(child: CcSpinner()),
                    error: (e, _) =>
                        _EmptyState(message: failureMessage(l10n, e)),
                    data: (board) {
                      final empty = board.values.every((c) => c.isEmpty);
                      if (empty) {
                        return _EmptyState(message: l10n.noTicketsYet);
                      }
                      if (viewMode == TicketViewMode.board) {
                        return _BoardView(
                          board: board,
                          agentNames: agentNames,
                          workspaceId: workspaceId,
                          onOpen: (id) {
                            ref
                                .read(ticketViewModeProvider.notifier)
                                .setMode(TicketViewMode.list);
                            context.go(
                              ticketDetailRoute(
                                context.currentWorkspaceId!,
                                id,
                              ),
                            );
                          },
                        );
                      }
                      final master = _MasterList(
                        board: board,
                        agentNames: agentNames,
                        selectedTicketId: selectedTicketId,
                        workspaceId: workspaceId,
                      );
                      return LayoutBuilder(
                        builder: (context, constraints) {
                          final total = constraints.maxWidth;
                          final detail = TicketDetailPanel(
                            key: ValueKey(selectedTicketId),
                            ticketId: selectedTicketId,
                            workspaceId: workspaceId,
                          );
                          // Too narrow to split: show the detail when a ticket
                          // is open, otherwise the master list.
                          if (total < 760) {
                            return selectedTicketId != null ? detail : master;
                          }
                          final masterW = (total * 0.30).clamp(240.0, 360.0);
                          return CcResizable(
                            axis: Axis.horizontal,
                            dividerColor: t.borderPrimary,
                            regions: [
                              CcResizableRegion(
                                initialExtent: masterW,
                                minExtent: 240,
                                builder: (context) => master,
                              ),
                              CcResizableRegion(
                                initialExtent: total - masterW,
                                minExtent: 360,
                                builder: (context) => detail,
                              ),
                            ],
                          );
                        },
                      );
                    },
                  ),
                ),
                Positioned(
                  left: 0,
                  right: 0,
                  bottom: 24,
                  child: Center(
                    child: _BulkActionBar(workspaceId: workspaceId),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({
    required this.count,
    required this.viewMode,
    required this.onViewMode,
    required this.workspaceId,
  });

  final int count;
  final TicketViewMode viewMode;
  final ValueChanged<TicketViewMode> onViewMode;
  final String workspaceId;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final t = context.designSystem ?? DesignSystemTokens.light();
    return Padding(
      padding: const EdgeInsetsDirectional.fromSTEB(20, 16, 16, 14),
      child: Row(
        children: [
          Text(
            l10n.ticketsTitle,
            style: TextStyle(
              fontSize: 18,
              height: 1.3,
              fontWeight: FontWeight.w600,
              color: t.textPrimary,
            ),
          ),
          const SizedBox(width: 10),
          CcBadge(label: '$count'),
          const Spacer(),
          _ViewToggle(mode: viewMode, onChanged: onViewMode),
          const SizedBox(width: AppSpacing.sm),
          CcButton(
            icon: AppIcons.plus,
            onPressed: () =>
                showNewTicketDialog(context, workspaceId: workspaceId),
            child: Text(l10n.newTicket),
          ),
        ],
      ),
    );
  }
}

/// A small two-segment control to switch between list and board views.
class _ViewToggle extends StatelessWidget {
  const _ViewToggle({required this.mode, required this.onChanged});

  final TicketViewMode mode;
  final ValueChanged<TicketViewMode> onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final t = context.designSystem ?? DesignSystemTokens.light();
    Widget segment(TicketViewMode m, IconData icon, String tooltip) {
      final selected = m == mode;
      return CcTooltip(
        message: tooltip,
        child: CcTappable(
          onPressed: () => onChanged(m),
          semanticLabel: tooltip,
          builder: (context, states) => Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(
              color: selected ? t.bgPrimary : Colors.transparent,
              borderRadius: AppRadii.brSm,
              boxShadow: selected ? AppShadows.soft : null,
            ),
            child: Icon(
              icon,
              size: 16,
              color: selected ? t.fgSecondary : t.fgQuaternary,
            ),
          ),
        ),
      );
    }

    return Container(
      padding: const EdgeInsets.all(2),
      decoration: BoxDecoration(
        color: t.bgSecondary,
        borderRadius: AppRadii.brLg,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          segment(TicketViewMode.list, AppIcons.list, l10n.ticketViewList),
          const SizedBox(width: 2),
          segment(
            TicketViewMode.board,
            AppIcons.columns3,
            l10n.ticketViewBoard,
          ),
        ],
      ),
    );
  }
}


/// The left (master) pane: the status-grouped ticket list. The currently open
/// ticket is highlighted. The bulk-action bar floats over the whole frame (see
/// [TicketsScreen.build]), not just this pane.
class _MasterList extends StatelessWidget {
  const _MasterList({
    required this.board,
    required this.agentNames,
    required this.selectedTicketId,
    required this.workspaceId,
  });

  final Map<TicketStatus, List<Ticket>> board;
  final Map<String, String> agentNames;
  final String? selectedTicketId;
  final String workspaceId;

  @override
  Widget build(BuildContext context) {
    return _TicketListView(
      board: board,
      agentNames: agentNames,
      selectedTicketId: selectedTicketId,
      workspaceId: workspaceId,
    );
  }
}


class _TicketListView extends StatelessWidget {
  const _TicketListView({
    required this.board,
    required this.agentNames,
    required this.selectedTicketId,
    required this.workspaceId,
  });

  final Map<TicketStatus, List<Ticket>> board;
  final Map<String, String> agentNames;
  final String? selectedTicketId;
  final String workspaceId;

  @override
  Widget build(BuildContext context) {
    final groups = [
      for (final column in ticketBoardColumns)
        if ((board[column] ?? const []).isNotEmpty)
          (column, board[column] ?? const <Ticket>[]),
    ];
    // FLATTENED: one item per header AND one per ticket, so the list
    // virtualizes per ROW.
    //
    // Building one item per GROUP meant the group's whole `Column` of rows was
    // constructed and laid out the moment the group entered the cache area —
    // the "done" column folds failed and cancelled, so a workspace with 2,000
    // closed tickets built 2,000 rows to show a handful.
    final items = <_BoardItem>[
      for (final (status, tickets) in groups) ...[
        _BoardHeader(status, tickets.length),
        for (final ticket in tickets) _BoardRow(ticket),
      ],
    ];
    return ListView.builder(
      // Bottom padding leaves room for the floating bulk-action bar.
      padding: const EdgeInsets.only(bottom: 96),
      itemCount: items.length,
      itemBuilder: (context, i) {
        final item = items[i];
        return switch (item) {
          _BoardHeader(:final status, :final count) => _TicketGroupHeader(
            status: status,
            count: count,
          ),
          // Keyed by ticket id: without it, reordering (a status change moves
          // a ticket between groups) reuses one row's State for a DIFFERENT
          // ticket, because the default key is the index.
          _BoardRow(:final ticket) => _TicketListRow(
            key: ValueKey(ticket.id),
            ticket: ticket,
            assigneeName: _assigneeName(
              AppLocalizations.of(context),
              ticket,
              agentNames,
            ),
            isOpen: ticket.id == selectedTicketId,
            workspaceId: workspaceId,
          ),
        };
      },
    );
  }

  String? _assigneeName(
    AppLocalizations l10n,
    Ticket ticket,
    Map<String, String> agentNames,
  ) {
    final id = ticket.assignedAgentId;
    if (id == null) {
      return null;
    }
    if (ticket.isAssignedToUser) {
      return l10n.messageAuthorYou;
    }
    return agentNames[id] ?? id;
  }
}

/// One row of the flattened board list: a status header or a ticket.
sealed class _BoardItem {
  const _BoardItem();
}

final class _BoardHeader extends _BoardItem {
  const _BoardHeader(this.status, this.count);

  final TicketStatus status;
  final int count;
}

final class _BoardRow extends _BoardItem {
  const _BoardRow(this.ticket);

  final Ticket ticket;
}

class _TicketGroupHeader extends StatelessWidget {
  const _TicketGroupHeader({required this.status, required this.count});

  final TicketStatus status;
  final int count;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final t = context.designSystem ?? DesignSystemTokens.light();
    // An airy section header — no filled band, generous space above — so
    // the grouped list reads calm and breathable rather than as stacked gray strips.
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 8),
      child: Row(
        children: [
          TicketStatusDot(status: status, animate: true),
          const SizedBox(width: 10),
          Text(
            ticketStatusLabel(l10n, status),
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: t.textSecondary,
            ),
          ),
          const SizedBox(width: 8),
          Text(
            '$count',
            style: TextStyle(fontSize: 12, color: t.textQuaternary),
          ),
        ],
      ),
    );
  }
}

class _TicketListRow extends ConsumerStatefulWidget {
  const _TicketListRow({
    required this.ticket,
    required this.workspaceId,
    super.key,
    this.assigneeName,
    this.isOpen = false,
  });

  final Ticket ticket;
  final String workspaceId;
  final String? assigneeName;

  /// Whether this row's ticket is the one open in the detail panel.
  final bool isOpen;

  @override
  ConsumerState<_TicketListRow> createState() => _TicketListRowState();
}

class _TicketListRowState extends ConsumerState<_TicketListRow> {
  @override
  Widget build(BuildContext context) {
    final t = context.designSystem ?? DesignSystemTokens.light();
    final ticket = widget.ticket;
    final selected = ref.watch(
      ticketSelectionProvider.select((s) => s.contains(ticket.id)),
    );
    final anySelected = ref.watch(
      ticketSelectionProvider.select((s) => s.isNotEmpty),
    );
    final date = MaterialLocalizations.of(
      context,
    ).formatShortMonthDay(ticket.updatedAt);

    final row = CcTappable(
      onPressed: () =>
          context.go(ticketDetailRoute(widget.workspaceId, ticket.id)),
      builder: (context, states) {
        final hovered = states.contains(WidgetState.hovered);
        final showCheckbox = hovered || selected || anySelected;
        final bg = selected
            ? t.bgBrandPrimary.withValues(alpha: 0.5)
            : widget.isOpen
            ? t.bgSecondary
            : (hovered ? t.bgPrimaryHover : t.bgPrimary);

        return GestureDetector(
          behavior: HitTestBehavior.opaque,
          onSecondaryTapDown: (details) => showTicketContextMenu(
            context: context,
            ref: ref,
            position: details.globalPosition,
            ticket: ticket,
            workspaceId: widget.workspaceId,
          ),
          child: Container(
            decoration: BoxDecoration(
              color: bg,
              border: Border(
                bottom: BorderSide(color: t.borderSecondary, width: 0.5),
              ),
            ),
            padding: const EdgeInsetsDirectional.fromSTEB(14, 11, 20, 11),
            child: Row(
              children: [
                SizedBox(
                  width: 24,
                  // Centre so the tappable gets loose constraints — otherwise
                  // the 24px-wide cell forces the 18px checkbox into a wide
                  // rectangle.
                  child: showCheckbox
                      ? Center(
                          child: _RowCheckbox(
                            checked: selected,
                            title: ticket.title,
                            onTap: () => ref
                                .read(ticketSelectionProvider.notifier)
                                .toggle(ticket.id),
                          ),
                        )
                      : null,
                ),
                const SizedBox(width: 10),
                TicketPriorityIndicator(
                  priority: ticket.priority,
                  showLabel: false,
                ),
                const SizedBox(width: 14),
                TicketStatusDot(status: ticket.status, animate: true),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    ticket.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 13.5,
                      height: 1.3,
                      fontWeight: FontWeight.w500,
                      color: t.textPrimary,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Text(
                  date,
                  style: TextStyle(fontSize: 12, color: t.textQuaternary),
                ),
                const SizedBox(width: 12),
                TicketAssigneeAvatar(name: widget.assigneeName, size: 22),
              ],
            ),
          ),
        );
      },
    );
    return TicketContextMenuKeys(
      ticket: ticket,
      workspaceId: widget.workspaceId,
      child: row,
    );
  }
}

/// A small square checkbox used at the left of a list row. Toggling it selects
/// the ticket for a bulk action without navigating to the ticket.
class _RowCheckbox extends StatelessWidget {
  const _RowCheckbox({
    required this.checked,
    required this.title,
    required this.onTap,
  });

  final bool checked;

  /// The ticket's title, which names the box for a screen reader.
  final String title;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final t = context.designSystem ?? DesignSystemTokens.light();
    return CcTappable(
      onPressed: onTap,
      semanticLabel: AppLocalizations.of(context).selectItemNamed(title),
      semanticChecked: checked,
      builder: (context, states) => Container(
        width: 18,
        height: 18,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: checked ? t.fgBrandPrimary : Colors.transparent,
          borderRadius: AppRadii.brSm,
          border: Border.all(
            color: checked ? t.fgBrandPrimary : t.borderPrimary,
            width: 1.5,
          ),
        ),
        child: checked
            ? Icon(AppIcons.check, size: 12, color: t.fgWhite)
            : null,
      ),
    );
  }
}


/// A floating bar pinned to the bottom-center of the list view while one or
/// more tickets are selected. Offers status / priority / delete across the
/// whole selection, plus a clear-selection control.
class _BulkActionBar extends ConsumerWidget {
  const _BulkActionBar({required this.workspaceId});

  final String workspaceId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selection = ref.watch(ticketSelectionProvider);
    if (selection.isEmpty) {
      return const SizedBox.shrink();
    }
    final l10n = AppLocalizations.of(context);
    final t = context.designSystem ?? DesignSystemTokens.light();
    // Lazy: the write-path service (and its RPC client) is only resolved when
    // the operator actually taps a bulk action, so the bar renders without a
    // connected server (e.g. in widget tests / offline).
    late final workflow = ref.read(ticketWorkflowServiceProvider);
    final ids = selection.toList();
    final agents =
        ref.watch(workspaceAgentsProvider(workspaceId)).asData?.value ??
        const <Agent>[];
    // The selected tickets (for label union math) + the workspace's label
    // universe (existing labels are what a bulk pick offers).
    final allTickets =
        ref.watch(workspaceTicketsProvider(workspaceId)).asData?.value ??
        const <Ticket>[];
    final selectedTickets = allTickets
        .where((tk) => selection.contains(tk.id))
        .toList();
    final labelUniverse = <String>{
      for (final tk in allTickets) ...tk.labels,
    }.toList()..sort();

    return Container(
      decoration: BoxDecoration(
        color: t.bgPrimary,
        borderRadius: AppRadii.brLg,
        border: Border.all(color: t.borderSecondary),
        boxShadow: AppShadows.golden,
      ),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 6),
            child: Text(
              l10n.selectedCount(selection.length),
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: t.textSecondary,
              ),
            ),
          ),
          _BarDivider(color: t.borderSecondary),
          TicketPropertyPicker(
            trigger: (context, toggle) => TicketTriggerChip(
              bordered: true,
              onTap: toggle,
              child: _BarChipLabel(
                icon: AppIcons.circleDashed,
                label: l10n.status,
              ),
            ),
            menu: (context, toggle) => Padding(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  for (final s in _bulkStatuses)
                    CcTile(
                      leading: TicketStatusDot(status: s),
                      title: ticketStatusLabel(l10n, s),
                      onTap: () {
                        unawaited(
                          runTicketWrite(
                            () => Future.wait([
                              for (final id in ids)
                                workflow.transitionStatus(
                                  id,
                                  s,
                                  workspaceId: workspaceId,
                                  force: true,
                                ),
                            ]),
                          ),
                        );
                        toggle();
                      },
                    ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 6),
          TicketPropertyPicker(
            trigger: (context, toggle) => TicketTriggerChip(
              bordered: true,
              onTap: toggle,
              child: _BarChipLabel(
                icon: AppIcons.signalHigh,
                label: l10n.priority,
              ),
            ),
            menu: (context, toggle) => Padding(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  for (final p in TicketPriority.values)
                    CcTile(
                      leading: TicketPriorityIndicator(
                        priority: p,
                        showLabel: false,
                      ),
                      title: ticketPriorityLabel(l10n, p),
                      onTap: () {
                        for (final id in ids) {
                          patchTicketFields(
                            ref,
                            workspaceId: workspaceId,
                            ticketId: id,
                            fields: {'priority': p.toStorageInt()},
                          );
                        }
                        toggle();
                      },
                    ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 6),
          TicketPropertyPicker(
            trigger: (context, toggle) => TicketTriggerChip(
              bordered: true,
              onTap: toggle,
              child: _BarChipLabel(icon: AppIcons.user, label: l10n.assignee),
            ),
            menu: (context, toggle) => Padding(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  CcTile(
                    leading: const TicketAssigneeAvatar(name: null, size: 18),
                    title: l10n.unassigned,
                    onTap: () {
                      unawaited(
                        runTicketWrite(
                          () => Future.wait([
                            for (final id in ids)
                              workflow.assign(id, workspaceId: workspaceId),
                          ]),
                        ),
                      );
                      toggle();
                    },
                  ),
                  CcTile(
                    leading: TicketAssigneeAvatar(
                      name: l10n.messageAuthorYou,
                      size: 18,
                    ),
                    title: l10n.messageAuthorYou,
                    onTap: () {
                      final me = ref.read(currentUserIdProvider);
                      if (me == null) {
                        return;
                      }
                      unawaited(
                        runTicketWrite(
                          () => Future.wait([
                            for (final id in ids)
                              workflow.assign(
                                id,
                                workspaceId: workspaceId,
                                assigneeId: me,
                                assigneeType: PrincipalType.user,
                              ),
                          ]),
                        ),
                      );
                      toggle();
                    },
                  ),
                  for (final a in agents)
                    CcTile(
                      leading: TicketAssigneeAvatar(name: a.name, size: 18),
                      title: a.name,
                      onTap: () {
                        unawaited(
                          runTicketWrite(
                            () => Future.wait([
                              for (final id in ids)
                                workflow.assign(
                                  id,
                                  workspaceId: workspaceId,
                                  assigneeId: a.id,
                                ),
                            ]),
                          ),
                        );
                        toggle();
                      },
                    ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 6),
          TicketPropertyPicker(
            trigger: (context, toggle) => TicketTriggerChip(
              bordered: true,
              onTap: toggle,
              child: _BarChipLabel(icon: AppIcons.tag, label: l10n.labels),
            ),
            menu: (context, toggle) => Padding(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  if (labelUniverse.isEmpty)
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),
                      child: Text(
                        l10n.noLabelsYet,
                        style: TextStyle(fontSize: 12, color: t.textTertiary),
                      ),
                    )
                  else
                    for (final label in labelUniverse)
                      CcTile(
                        leading: Icon(
                          AppIcons.tag,
                          size: 14,
                          color: t.fgQuaternary,
                        ),
                        title: label,
                        // Adds the label to every selected ticket that lacks it
                        // (union — never wipes labels the tickets already carry).
                        onTap: () {
                          for (final tk in selectedTickets) {
                            if (!tk.labels.contains(label)) {
                              patchTicketFields(
                                ref,
                                workspaceId: workspaceId,
                                ticketId: tk.id,
                                fields: {
                                  'labels': [...tk.labels, label],
                                },
                              );
                            }
                          }
                          toggle();
                        },
                      ),
                  if (selectedTickets.any((tk) => tk.labels.isNotEmpty)) ...[
                    const CcDivider(),
                    CcTile(
                      leading: Icon(
                        AppIcons.x,
                        size: 14,
                        color: t.fgQuaternary,
                      ),
                      title: l10n.clearLabels,
                      onTap: () {
                        for (final id in ids) {
                          patchTicketFields(
                            ref,
                            workspaceId: workspaceId,
                            ticketId: id,
                            fields: const {'labels': <String>[]},
                          );
                        }
                        toggle();
                      },
                    ),
                  ],
                ],
              ),
            ),
          ),
          const SizedBox(width: 6),
          CcButton(
            variant: CcButtonVariant.destructive,
            onPressed: () => _confirmDelete(context, ref, ids),
            icon: AppIcons.trash2,
            child: Text(l10n.delete),
          ),
          _BarDivider(color: t.borderSecondary),
          CcTooltip(
            message: l10n.clearSelection,
            child: CcTappable(
              onPressed: () =>
                  ref.read(ticketSelectionProvider.notifier).clear(),
              semanticLabel: l10n.clearSelection,
              builder: (context, states) => Padding(
                padding: const EdgeInsets.all(6),
                child: Icon(AppIcons.x, size: 16, color: t.fgTertiary),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _confirmDelete(
    BuildContext context,
    WidgetRef ref,
    List<String> ids,
  ) async {
    final l10n = AppLocalizations.of(context);
    final confirmed = await showCcDialog<bool>(
      context: context,
      builder: (ctx) => CcDialog(
        title: l10n.bulkDeleteTitle,
        content: Text(l10n.bulkDeleteMessage(ids.length)),
        actions: [
          CcButton(
            onPressed: () => Navigator.pop(ctx, false),
            variant: CcButtonVariant.secondary,
            child: Text(l10n.cancel),
          ),
          CcButton(
            onPressed: () => Navigator.pop(ctx, true),
            variant: CcButtonVariant.destructive,
            child: Text(l10n.delete),
          ),
        ],
      ),
    );
    if (confirmed != true) {
      return;
    }
    final workflow = ref.read(ticketWorkflowServiceProvider);
    final selection = ref.read(ticketSelectionProvider.notifier);
    // Every ticket is tried; a refusal surfaces once for the whole action.
    await runTicketWrite(() async {
      (Object, StackTrace)? failure;
      for (final id in ids) {
        try {
          await workflow.deleteTicket(id, workspaceId: workspaceId);
        } on Object catch (e, st) {
          failure ??= (e, st);
        }
      }
      if (failure case (final error, final stackTrace)) {
        Error.throwWithStackTrace(error, stackTrace);
      }
    });
    selection.clear();
  }
}

class _BarChipLabel extends StatelessWidget {
  const _BarChipLabel({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    final t = context.designSystem ?? DesignSystemTokens.light();
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 14, color: t.fgTertiary),
        const SizedBox(width: 6),
        Text(
          label,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w500,
            color: t.textSecondary,
          ),
        ),
      ],
    );
  }
}

class _BarDivider extends StatelessWidget {
  const _BarDivider({required this.color});

  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 1,
      height: 22,
      margin: const EdgeInsets.symmetric(horizontal: 8),
      color: color,
    );
  }
}


class _BoardView extends StatelessWidget {
  const _BoardView({
    required this.board,
    required this.agentNames,
    required this.onOpen,
    required this.workspaceId,
  });

  final Map<TicketStatus, List<Ticket>> board;
  final Map<String, String> agentNames;
  final ValueChanged<String> onOpen;
  final String workspaceId;

  @override
  Widget build(BuildContext context) {
    return ListView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.fromLTRB(12, 12, 12, 16),
      children: [
        for (final column in ticketBoardColumns)
          _BoardColumn(
            status: column,
            tickets: board[column] ?? const [],
            agentNames: agentNames,
            onOpen: onOpen,
            workspaceId: workspaceId,
          ),
      ],
    );
  }
}

class _BoardColumn extends StatelessWidget {
  const _BoardColumn({
    required this.status,
    required this.tickets,
    required this.agentNames,
    required this.onOpen,
    required this.workspaceId,
  });

  final TicketStatus status;
  final List<Ticket> tickets;
  final Map<String, String> agentNames;
  final ValueChanged<String> onOpen;
  final String workspaceId;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final t = context.designSystem ?? DesignSystemTokens.light();
    return Container(
      width: 300,
      margin: const EdgeInsets.symmetric(horizontal: 6),
      decoration: BoxDecoration(
        color: ticketColumnTint(t, status),
        borderRadius: AppRadii.brLg,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 12, 14, 8),
            child: Row(
              children: [
                TicketStatusDot(status: status, animate: true),
                const SizedBox(width: 8),
                Text(
                  ticketStatusLabel(l10n, status),
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: t.textSecondary,
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  '${tickets.length}',
                  style: TextStyle(fontSize: 12, color: t.textQuaternary),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.fromLTRB(8, 0, 8, 10),
              itemCount: tickets.length,
              itemBuilder: (context, i) => Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: _TicketCard(
                  ticket: tickets[i],
                  assigneeName: agentNames[tickets[i].assignedAgentId],
                  onOpen: onOpen,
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

class _TicketCard extends ConsumerWidget {
  const _TicketCard({
    required this.ticket,
    required this.onOpen,
    required this.workspaceId,
    this.assigneeName,
  });

  final Ticket ticket;
  final String? assigneeName;
  final ValueChanged<String> onOpen;
  final String workspaceId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.designSystem ?? DesignSystemTokens.light();
    final isUser = ticket.isAssignedToUser;
    final card = GestureDetector(
      behavior: HitTestBehavior.opaque,
      onSecondaryTapDown: (details) => showTicketContextMenu(
        context: context,
        ref: ref,
        position: details.globalPosition,
        ticket: ticket,
        workspaceId: workspaceId,
      ),
      child: AppCard(
        raw: true,
        onTap: () => onOpen(ticket.id),
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              ticket.title,
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 13.5,
                height: 1.4,
                fontWeight: FontWeight.w500,
                color: t.textPrimary,
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                TicketPriorityIndicator(priority: ticket.priority),
                const Spacer(),
                if (assigneeName != null || isUser)
                  TicketAssigneeAvatar(
                    name: isUser
                        ? AppLocalizations.of(context).messageAuthorYou
                        : assigneeName,
                  ),
              ],
            ),
          ],
        ),
      ),
    );
    return TicketContextMenuKeys(
      ticket: ticket,
      workspaceId: workspaceId,
      child: card,
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    final t = context.designSystem ?? DesignSystemTokens.light();
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(AppIcons.ticket, size: 40, color: t.fgQuaternary),
          const SizedBox(height: 12),
          Text(message, style: TextStyle(color: t.textTertiary)),
        ],
      ),
    );
  }
}
