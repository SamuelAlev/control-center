import 'package:cc_domain/cc_domain.dart' show UndoClass;
import 'package:cc_domain/core/domain/entities/agent_shell_process.dart';
import 'package:cc_domain/features/todos/domain/entities/conversation_goal.dart';
import 'package:cc_domain/features/todos/domain/entities/todo_item.dart';
import 'package:cc_domain/features/todos/domain/value_objects/todo_status.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/core/undo/action_journal.dart';
import 'package:control_center/di/providers.dart';
import 'package:control_center/features/dispatch/providers/long_work_providers.dart';
import 'package:control_center/features/memory/presentation/widgets/conversation_working_memory_section.dart';
import 'package:control_center/features/messaging/presentation/ide/editor/messaging_tab_kinds.dart';
import 'package:control_center/features/messaging/presentation/ide/panels/agent_run_target.dart';
import 'package:control_center/features/messaging/presentation/ide/panels/agents_section.dart';
import 'package:control_center/features/messaging/presentation/ide/panels/goals_section.dart';
import 'package:control_center/features/messaging/presentation/ide/panels/rigs_sections.dart';
import 'package:control_center/features/messaging/presentation/ide/panels/terminals_section.dart';
import 'package:control_center/features/messaging/presentation/ide/panels/todo_status_glyph.dart';
import 'package:control_center/features/messaging/presentation/ide/panels/wakes_section.dart';
import 'package:control_center/features/messaging/providers/messaging_providers.dart';
import 'package:control_center/features/rigs/presentation/rig_tab_surfaces.dart';
import 'package:control_center/features/todos/providers/todo_providers.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:control_center/shared/widgets/collapsible_sidebar_section.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// The "General" IDE-sidebar panel: a session dashboard showing the active
/// conversation's TODOS, AGENTS (its own run and its child conversations),
/// WORKING MEMORY, TERMINALS and MACHINES (browser / computer rigs).
class GeneralPanel extends ConsumerWidget {
  /// Creates a [GeneralPanel].
  const GeneralPanel({
    super.key,
    required this.workspaceId,
    required this.focusedTabKey,
    required this.onOpenAgentRun,
    required this.onOpenAgentShell,
    required this.onFocusTerminal,
    required this.onKillTerminal,
    required this.onFocusRig,
    required this.onFocusBrowserTab,
    required this.onCloseBrowserTab,
  });

  /// The active workspace.
  final String workspaceId;

  /// The focused tab in the live editor layout, not the route's last tab.
  final String? focusedTabKey;

  /// Opens (or focuses) the tapped agent run — see [AgentRunTarget].
  final ValueChanged<AgentRunTarget> onOpenAgentRun;

  /// Opens (or focuses) a running agent command's read-only output.
  final ValueChanged<AgentShellProcess> onOpenAgentShell;

  /// Focuses (or opens) the terminal identified by its session id.
  final ValueChanged<String> onFocusTerminal;

  /// Ends the terminal identified by its session id (a TERMINALS row's
  /// hover trash), closing its tab when it has one.
  final ValueChanged<String> onKillTerminal;

  /// Focuses (or opens) the rig tab for the tapped machine — see
  /// [RigTabTarget].
  final ValueChanged<RigTabTarget> onFocusRig;

  /// Focuses the host web-browser tab a BROWSERS row was tapped for.
  final ValueChanged<String> onFocusBrowserTab;

  /// Closes the host web-browser tab its hover × was pressed on.
  final ValueChanged<String> onCloseBrowserTab;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final spaceId = ref.watch(selectedSpaceIdProvider);
    if (spaceId == null) {
      return CcEmptyState(
        icon: AppIcons.layoutDashboard,
        size: CcEmptyStateSize.sm,
        message: l10n.selectConversation,
      );
    }
    final tabKey = focusedTabKey;
    final goalId = tabKey == null
        ? null
        : MessagingTabKinds.goalIdFromTabKey(tabKey);
    final conversationId = tabKey == MessagingTabKinds.chatSpaceTabKey(spaceId)
        ? ref.watch(standingConversationIdProvider(spaceId)).asData?.value
        : goalId != null
        ? ref
              .watch(
                goalRunViewProvider((workspaceId: workspaceId, id: goalId)),
              )
              .asData
              ?.value
              ?.goal
              .conversationId
        : tabKey == null
        ? null
        : MessagingTabKinds.conversationIdFromChatTabKey(tabKey);
    return ListView(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.xs),
      children: [
        // Durable supervised goals (`/goal` + `/loop`) sit on top: they are
        // the standing orders every run below works toward.
        if (conversationId != null)
          GoalsSection(
            conversationId: conversationId,
            workspaceId: workspaceId,
          ),
        if (conversationId != null)
          WakesSection(
            spaceId: spaceId,
            conversationId: conversationId,
            workspaceId: workspaceId,
          ),
        _TodosSection(
          spaceId: spaceId,
          conversationId: conversationId,
          workspaceId: workspaceId,
        ),
        if (conversationId != null)
          AgentsSection(
            spaceId: spaceId,
            conversationId: conversationId,
            workspaceId: workspaceId,
            onOpenAgentRun: onOpenAgentRun,
          ),
        if (conversationId != null)
          ConversationWorkingMemorySection(
            workspaceId: workspaceId,
            conversationId: conversationId,
          ),
        TerminalsSection(
          spaceId: spaceId,
          workspaceId: workspaceId,
          onFocusTerminal: onFocusTerminal,
          onOpenAgentShell: onOpenAgentShell,
          onKillTerminal: onKillTerminal,
        ),
        // The machines this conversation can drive: browsers first (there can
        // be three, one per engine), then desktops. Rows focus the rig's tab.
        BrowsersSection(
          spaceId: spaceId,
          workspaceId: workspaceId,
          onFocusRig: onFocusRig,
          onFocusBrowserTab: onFocusBrowserTab,
          onCloseBrowserTab: onCloseBrowserTab,
        ),
        ComputersSection(
          spaceId: spaceId,
          workspaceId: workspaceId,
          onFocusRig: onFocusRig,
        ),
        PhonesSection(
          spaceId: spaceId,
          workspaceId: workspaceId,
          onFocusRig: onFocusRig,
        ),
      ],
    );
  }
}

// TODOS

class _TodosSection extends ConsumerWidget {
  const _TodosSection({
    required this.spaceId,
    required this.conversationId,
    required this.workspaceId,
  });

  final String spaceId;
  final String? conversationId;
  final String workspaceId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final conversationId = this.conversationId;
    final todos = conversationId == null
        ? const <TodoItem>[]
        : ref.watch(conversationTodosProvider(conversationId)).asData?.value ??
              const <TodoItem>[];
    final goal = conversationId == null
        ? null
        : ref.watch(conversationGoalProvider(conversationId)).asData?.value;

    final listBody = todos.isEmpty
        ? SidebarEmptyRow(message: l10n.generalTodosEmpty)
        : ReorderableListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            buildDefaultDragHandles: false,
            itemCount: todos.length,
            onReorderItem: (oldIndex, newIndex) {
              final ids = todos.map((t) => t.id).toList();
              final moved = ids.removeAt(oldIndex);
              ids.insert(newIndex, moved);
              if (conversationId != null) {
                ref
                    .read(todoRepositoryProvider)
                    .reorder(workspaceId, conversationId, ids);
              }
            },
            itemBuilder: (context, index) {
              final todo = todos[index];
              return _TodoRow(
                key: ValueKey(todo.id),
                todo: todo,
                index: index,
                onToggle: () {
                  final previous = todo.status;
                  final next = switch (todo.status) {
                    TodoStatus.pending => TodoStatus.inProgress,
                    TodoStatus.inProgress => TodoStatus.completed,
                    TodoStatus.completed => TodoStatus.pending,
                  };
                  final repo = ref.read(todoRepositoryProvider);
                  if (conversationId == null) {
                    return;
                  }
                  repo.updateStatus(workspaceId, conversationId, todo.id, next);
                  // Reversible (PRD 19 §5): ⌘Z restores the prior status.
                  ref
                      .read(actionJournalProvider.notifier)
                      .record(
                        UndoableAction(
                          label: l10n.undoLabelTodoStatus,
                          undoClass: UndoClass.reversible,
                          undo: () => repo.updateStatus(
                            workspaceId,
                            conversationId,
                            todo.id,
                            previous,
                          ),
                          redo: () => repo.updateStatus(
                            workspaceId,
                            conversationId,
                            todo.id,
                            next,
                          ),
                        ),
                      );
                },
              );
            },
          );

    // When a goal is set (`/goal`), the todos render nested
    // beneath a default-open goal accordion; otherwise the flat list sits at the
    // root.
    final body = goal == null
        ? listBody
        : _GoalAccordion(
            title: goal.title,
            onClear: () => _clearGoal(ref, l10n, goal),
            child: listBody,
          );

    return CollapsibleSidebarSection(
      icon: AppIcons.listTodo,
      label: l10n.generalSectionTodos,
      count: todos.isEmpty ? null : '${todos.length}',
      child: body,
    );
  }

  /// Clears the conversation's goal (reversible via ⌘Z — undo re-sets the same
  /// title).
  void _clearGoal(WidgetRef ref, AppLocalizations l10n, ConversationGoal goal) {
    final conversationId = this.conversationId;
    if (conversationId == null) {
      return;
    }
    final repo = ref.read(todoRepositoryProvider);
    repo.clearGoal(workspaceId, conversationId);
    ref
        .read(actionJournalProvider.notifier)
        .record(
          UndoableAction(
            label: l10n.undoLabelGoalClear,
            undoClass: UndoClass.reversible,
            undo: () => repo.setGoal(workspaceId, conversationId, goal.title),
            redo: () => repo.clearGoal(workspaceId, conversationId),
          ),
        );
  }
}

/// A default-open accordion whose header is the conversation's `/goal` and
/// whose body is the todos working toward it.
class _GoalAccordion extends StatefulWidget {
  const _GoalAccordion({
    required this.title,
    required this.onClear,
    required this.child,
  });

  final String title;

  final VoidCallback onClear;
  final Widget child;

  @override
  State<_GoalAccordion> createState() => _GoalAccordionState();
}

class _GoalAccordionState extends State<_GoalAccordion> {
  bool _expanded = true;

  @override
  Widget build(BuildContext context) {
    final t = context.designSystem ?? DesignSystemTokens.light();
    final l10n = AppLocalizations.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        CcTappable(
          onPressed: () => setState(() => _expanded = !_expanded),
          semanticExpanded: _expanded,
          builder: (context, states) => ColoredBox(
            color: states.contains(WidgetState.hovered)
                ? t.hover
                : const Color(0x00000000),
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.sm,
                vertical: 6,
              ),
              child: Row(
                children: [
                  Icon(
                    _expanded ? AppIcons.chevronDown : AppIcons.chevronRight,
                    size: 14,
                    color: t.textTertiary,
                  ),
                  const SizedBox(width: AppSpacing.xs),
                  Icon(AppIcons.target, size: 14, color: t.fgBrandPrimary),
                  const SizedBox(width: AppSpacing.xs),
                  Expanded(
                    child: Text(
                      widget.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: t.textPrimary,
                      ),
                    ),
                  ),
                  CcTooltip(
                    message: l10n.goalClear,
                    child: CcHitTarget(
                      child: CcTappable(
                        onPressed: widget.onClear,
                        semanticLabel: l10n.goalClear,
                        builder: (context, states) => SizedBox(
                          width: 20,
                          height: 20,
                          child: Icon(
                            AppIcons.x,
                            size: 14,
                            color: states.contains(WidgetState.hovered)
                                ? t.textPrimary
                                : t.textTertiary,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        CcCollapsible(
          expanded: _expanded,
          child: Padding(
            padding: const EdgeInsetsDirectional.only(start: AppSpacing.md),
            child: widget.child,
          ),
        ),
      ],
    );
  }
}

class _TodoRow extends StatelessWidget {
  const _TodoRow({
    super.key,
    required this.todo,
    required this.index,
    required this.onToggle,
  });

  final TodoItem todo;
  final int index;
  final VoidCallback onToggle;

  @override
  Widget build(BuildContext context) {
    final t = context.designSystem ?? DesignSystemTokens.light();
    final l10n = AppLocalizations.of(context);
    final completed = todo.status == TodoStatus.completed;
    return CcTappable(
      onPressed: onToggle,
      builder: (context, states) => ColoredBox(
        color: states.contains(WidgetState.hovered)
            ? t.hover
            : const Color(0x00000000),
        child: Padding(
          padding: const EdgeInsetsDirectional.only(
            start: AppSpacing.sm,
            end: AppSpacing.sm,
            top: 5,
            bottom: 5,
          ),
          child: Row(
            children: [
              ReorderableDragStartListener(
                index: index,
                child: Semantics(
                  label: l10n.reorderTodo,
                  child: Icon(
                    AppIcons.gripVertical,
                    size: 14,
                    color: t.textQuaternary,
                  ),
                ),
              ),
              const SizedBox(width: AppSpacing.xs),
              TodoStatusGlyph(status: todo.status),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: Text(
                  todo.content,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 13,
                    color: completed ? t.textTertiary : t.textPrimary,
                    decoration: completed ? TextDecoration.lineThrough : null,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
