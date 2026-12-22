import 'package:cc_domain/features/ticketing/domain/entities/project.dart';
import 'package:cc_domain/features/ticketing/domain/entities/ticket.dart';
import 'package:cc_domain/features/ticketing/domain/entities/ticket_status.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/identity/providers/identity_providers.dart';
import 'package:control_center/features/ticketing/presentation/widgets/new_project_dialog.dart';
import 'package:control_center/features/ticketing/presentation/widgets/new_ticket_dialog.dart';
import 'package:control_center/features/ticketing/presentation/widgets/project_visuals.dart';
import 'package:control_center/features/ticketing/presentation/widgets/ticket_context_menu.dart';
import 'package:control_center/features/ticketing/presentation/widgets/ticket_context_menu_keys.dart';
import 'package:control_center/features/ticketing/presentation/widgets/ticket_visuals.dart';
import 'package:control_center/features/ticketing/providers/ticket_assignee_providers.dart';
import 'package:control_center/features/ticketing/providers/ticket_patch_provider.dart';
import 'package:control_center/features/ticketing/providers/ticketing_providers.dart';
import 'package:control_center/features/workspaces/providers/workspace_providers.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/router/routes.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

/// The dedicated landing for a single project: its name, status, description,
/// progress and tickets grouped by status. Reached from the sidebar accordion
/// or by opening a project. Out-of-workspace / missing projects fall back to an
/// empty state.
class ProjectOverviewScreen extends ConsumerWidget {
  /// Creates a [ProjectOverviewScreen].
  const ProjectOverviewScreen({super.key, required this.projectId});

  /// The project being shown.
  final String projectId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final t = context.designSystem ?? DesignSystemTokens.light();
    final workspaceId = ref.watch(activeWorkspaceIdProvider);

    if (workspaceId == null) {
      return _Empty(message: l10n.noProjectsYet);
    }

    final project = ref.watch(
      projectByIdProvider((workspaceId: workspaceId, projectId: projectId)),
    );
    if (project == null) {
      return _Empty(message: l10n.noProjectsYet);
    }

    final tickets =
        (ref.watch(workspaceTicketsProvider(workspaceId)).asData?.value ??
                const <Ticket>[])
            .where((t) => t.projectId == projectId)
            .toList();
    // The current person reads as "You", everyone else by name.
    final me = ref.watch(currentUserIdProvider);
    final assigneeNames = {
      ...ref.watch(ticketAssigneeNamesProvider(workspaceId)),
      ?me: l10n.messageAuthorYou,
    };

    final board = <TicketStatus, List<Ticket>>{
      for (final c in ticketBoardColumns) c: <Ticket>[],
    };
    for (final ticket in tickets) {
      board[ticketBoardColumnFor(ticket.status)]!.add(ticket);
    }
    final doneCount = tickets.where((t) => t.status.isTerminal).length;

    return ColoredBox(
      color: t.canvas,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _Header(
            project: project,
            workspaceId: workspaceId,
            ticketCount: tickets.length,
            doneCount: doneCount,
          ),
          Container(height: 1, color: t.borderSecondary),
          Expanded(
            child: tickets.isEmpty
                ? _Empty(message: l10n.projectTicketsEmpty)
                : ListView(
                    padding: const EdgeInsets.only(bottom: 24),
                    children: [
                      for (final column in ticketBoardColumns)
                        if ((board[column] ?? const []).isNotEmpty)
                          _StatusGroup(
                            status: column,
                            tickets: board[column]!,
                            assigneeNames: assigneeNames,
                            workspaceId: workspaceId,
                          ),
                    ],
                  ),
          ),
        ],
      ),
    );
  }
}

class _Header extends ConsumerWidget {
  const _Header({
    required this.project,
    required this.workspaceId,
    required this.ticketCount,
    required this.doneCount,
  });

  final Project project;
  final String workspaceId;
  final int ticketCount;
  final int doneCount;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final t = context.designSystem ?? DesignSystemTokens.light();
    final progress = ticketCount == 0 ? 0.0 : doneCount / ticketCount;

    return Padding(
      padding: const EdgeInsetsDirectional.fromSTEB(24, 20, 16, 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              ProjectGlyph(color: project.color, size: 26),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  project.name,
                  style: TextStyle(
                    fontSize: 20,
                    height: 1.25,
                    fontWeight: FontWeight.w600,
                    color: t.textPrimary,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              _ProjectStatusBadge(status: project.status),
              const SizedBox(width: 8),
              CcButton(
                onPressed: () async {
                  final id = await showNewTicketDialog(
                    context,
                    workspaceId: context.currentWorkspaceId!,
                  );
                  if (id != null) {
                    final workflow = ref.read(ticketWorkflowServiceProvider);
                    await runTicketWrite(
                      () => workflow.setProject(
                        id,
                        project.id,
                        workspaceId: workspaceId,
                      ),
                    );
                  }
                },
                icon: AppIcons.plus,
                child: Text(l10n.newTicket),
              ),
              const SizedBox(width: 6),
              _ProjectMenu(project: project, workspaceId: workspaceId),
            ],
          ),
          if (project.description != null &&
              project.description!.isNotEmpty) ...[
            const SizedBox(height: 12),
            ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 720),
              child: Text(
                project.description!,
                style: TextStyle(
                  fontSize: 14,
                  height: 1.5,
                  color: t.textSecondary,
                ),
              ),
            ),
          ],
          const SizedBox(height: 16),
          Row(
            children: [
              SizedBox(
                width: 200,
                child: CcProgressBar(
                  value: progress,
                  height: 6,
                  color: t.fgSuccessPrimary,
                  trackColor: t.bgSecondary,
                ),
              ),
              const SizedBox(width: 12),
              Text(
                l10n.projectProgress(doneCount, ticketCount),
                style: TextStyle(fontSize: 12, color: t.textTertiary),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ProjectStatusBadge extends StatelessWidget {
  const _ProjectStatusBadge({required this.status});

  final ProjectStatus status;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final variant = switch (status) {
      ProjectStatus.active => CcBadgeVariant.brand,
      ProjectStatus.completed => CcBadgeVariant.success,
      ProjectStatus.archived => CcBadgeVariant.neutral,
    };
    return CcBadge(label: projectStatusLabel(l10n, status), variant: variant);
  }
}

class _ProjectMenu extends ConsumerStatefulWidget {
  const _ProjectMenu({required this.project, required this.workspaceId});

  final Project project;
  final String workspaceId;

  @override
  ConsumerState<_ProjectMenu> createState() => _ProjectMenuState();
}

class _ProjectMenuState extends ConsumerState<_ProjectMenu> {
  final CcOverlayController _controller = CcOverlayController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final t = context.designSystem ?? DesignSystemTokens.light();
    final card = CcCardTokens.panel(t);
    final service = ref.read(projectServiceProvider);
    final project = widget.project;
    final isArchived = project.status == ProjectStatus.archived;
    final isCompleted = project.status == ProjectStatus.completed;

    return CcPopover(
      controller: _controller,
      toggleOnTargetTap: false,
      target: CcTappable(
        onPressed: _controller.toggle,
        semanticLabel: l10n.actions,
        borderRadius: AppRadii.brSm,
        builder: (context, states) => DecoratedBox(
          decoration: BoxDecoration(
            color: states.contains(WidgetState.pressed)
                ? t.hoverStrong
                : states.contains(WidgetState.hovered) || _controller.isOpen
                ? t.hover
                : t.hover.withValues(alpha: 0),
            borderRadius: AppRadii.brSm,
          ),
          child: Padding(
            padding: const EdgeInsets.all(8),
            child: CcIcon(AppIcons.ellipsis, size: 18, color: t.fgTertiary),
          ),
        ),
      ),
      overlayBuilder: (context, _) => ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 240),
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
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  CcTile(
                    leadingIcon: AppIcons.squarePen,
                    title: l10n.editProject,
                    onTap: () {
                      _controller.hide();
                      showProjectDialog(
                        context,
                        existing: project,
                        workspaceId: context.currentWorkspaceId!,
                      );
                    },
                  ),
                  CcTile(
                    leadingIcon: AppIcons.circleCheck,
                    title: isCompleted
                        ? l10n.markProjectActive
                        : l10n.markProjectCompleted,
                    onTap: () {
                      service.update(
                        project.id,
                        workspaceId: widget.workspaceId,
                        status: isCompleted
                            ? ProjectStatus.active
                            : ProjectStatus.completed,
                      );
                      _controller.hide();
                    },
                  ),
                  CcTile(
                    leadingIcon: isArchived
                        ? AppIcons.archiveRestore
                        : AppIcons.archive,
                    title: isArchived
                        ? l10n.restoreProject
                        : l10n.archiveProject,
                    onTap: () {
                      if (isArchived) {
                        service.update(
                          project.id,
                          workspaceId: widget.workspaceId,
                          status: ProjectStatus.active,
                        );
                      } else {
                        service.archive(
                          project.id,
                          workspaceId: widget.workspaceId,
                        );
                      }
                      _controller.hide();
                    },
                  ),
                  const CcDivider(),
                  CcTile(
                    leading: Icon(
                      AppIcons.trash2,
                      size: 18,
                      color: t.fgErrorPrimary,
                    ),
                    title: Text(
                      l10n.deleteProject,
                      style: TextStyle(
                        fontSize: 14,
                        height: 1.4,
                        color: t.fgErrorPrimary,
                      ),
                    ),
                    onTap: () {
                      _controller.hide();
                      _confirmDelete(context, ref, project, widget.workspaceId);
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

Future<void> _confirmDelete(
  BuildContext context,
  WidgetRef ref,
  Project project,
  String workspaceId,
) async {
  final l10n = AppLocalizations.of(context);
  final confirmed = await showCcDialog<bool>(
    context: context,
    builder: (ctx) => CcDialog(
      title: l10n.deleteProject,
      content: Text(l10n.deleteProjectConfirm(project.name)),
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
  await ref
      .read(projectServiceProvider)
      .delete(project.id, workspaceId: workspaceId);
  if (context.mounted) {
    context.go(ticketsRoute(context.currentWorkspaceId!));
  }
}

class _StatusGroup extends StatelessWidget {
  const _StatusGroup({
    required this.status,
    required this.tickets,
    required this.assigneeNames,
    required this.workspaceId,
  });

  final TicketStatus status;
  final List<Ticket> tickets;
  final Map<String, String> assigneeNames;
  final String workspaceId;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final t = context.designSystem ?? DesignSystemTokens.light();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          color: t.bgSecondary.withValues(alpha: 0.5),
          padding: const EdgeInsets.fromLTRB(24, 8, 24, 8),
          child: Row(
            children: [
              TicketStatusDot(status: status),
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
        for (final ticket in tickets)
          _ProjectTicketRow(
            ticket: ticket,
            assigneeName: _assigneeName(ticket),
            workspaceId: workspaceId,
          ),
      ],
    );
  }

  String? _assigneeName(Ticket ticket) => switch (ticket.assignedUserId) {
    final id? => assigneeNames[id] ?? id,
    null => null,
  };
}

class _ProjectTicketRow extends ConsumerWidget {
  const _ProjectTicketRow({
    required this.ticket,
    required this.assigneeName,
    required this.workspaceId,
  });

  final Ticket ticket;
  final String? assigneeName;
  final String workspaceId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.designSystem ?? DesignSystemTokens.light();
    final row = CcTappable(
      onPressed: () =>
          context.go(ticketDetailRoute(context.currentWorkspaceId!, ticket.id)),
      builder: (context, states) {
        final hovered = states.contains(WidgetState.hovered);
        return GestureDetector(
          behavior: HitTestBehavior.opaque,
          onSecondaryTapDown: (details) => showTicketContextMenu(
            context: context,
            ref: ref,
            position: details.globalPosition,
            ticket: ticket,
            workspaceId: workspaceId,
          ),
          child: Container(
            decoration: BoxDecoration(
              color: hovered ? t.bgPrimaryHover : t.bgPrimary,
              border: Border(
                bottom: BorderSide(color: t.borderSecondary, width: 0.5),
              ),
            ),
            padding: const EdgeInsetsDirectional.fromSTEB(24, 10, 20, 10),
            child: Row(
              children: [
                TicketPriorityIndicator(
                  priority: ticket.priority,
                  showLabel: false,
                ),
                const SizedBox(width: 14),
                TicketStatusDot(status: ticket.status),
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
                TicketAssigneeAvatar(name: assigneeName, size: 22),
              ],
            ),
          ),
        );
      },
    );
    return TicketContextMenuKeys(
      ticket: ticket,
      workspaceId: workspaceId,
      child: row,
    );
  }
}

class _Empty extends StatelessWidget {
  const _Empty({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    final t = context.designSystem ?? DesignSystemTokens.light();
    return ColoredBox(
      color: t.bgPrimary,
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(AppIcons.box, size: 40, color: t.fgQuaternary),
            const SizedBox(height: 12),
            Text(message, style: TextStyle(color: t.textTertiary)),
          ],
        ),
      ),
    );
  }
}
