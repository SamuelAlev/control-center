import 'package:cc_domain/core/domain/value_objects/run_role.dart';
import 'package:cc_domain/core/domain/value_objects/run_settings.dart';
import 'package:cc_domain/features/agents/domain/value_objects/agent_live_state.dart';
import 'package:cc_domain/features/messaging/domain/entities/conversation.dart';
import 'package:cc_domain/features/messaging/domain/value_objects/sub_agent_state.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/messaging/presentation/ide/panels/agent_roster_actions.dart';
import 'package:control_center/features/messaging/presentation/ide/panels/agent_roster_row.dart';
import 'package:control_center/features/messaging/presentation/ide/panels/agent_run_target.dart';
import 'package:control_center/features/messaging/presentation/widgets/child_wait_visual.dart';
import 'package:control_center/features/messaging/providers/child_wait_provider.dart';
import 'package:control_center/features/messaging/providers/conversation_run_settings_provider.dart';
import 'package:control_center/features/messaging/providers/conversation_run_tree_provider.dart';
import 'package:control_center/features/messaging/providers/conversation_tree.dart';
import 'package:control_center/features/messaging/providers/paused_runs_provider.dart';
import 'package:control_center/features/messaging/providers/space_unread_providers.dart';
import 'package:control_center/features/observability/presentation/widgets/agent_status.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:control_center/shared/providers/run_model_options_provider.dart';
import 'package:control_center/shared/widgets/collapsible_sidebar_section.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart' hide TextDirection;

/// The AGENTS section of the messaging IDE's General panel: who works in the
/// focused conversation. Its own agent first (its live run, the lane's own
/// subagent runs nested beneath it, then a checker while one works), then its
/// child conversations, oldest first, each with its state, model and effort,
/// task, an unread mark and a stop action. A child opens in its own tab.
class AgentsSection extends ConsumerWidget {
  /// Creates an [AgentsSection].
  const AgentsSection({
    super.key,
    required this.spaceId,
    required this.conversationId,
    required this.workspaceId,
    required this.onOpenAgentRun,
  });

  /// The space the conversation belongs to.
  final String spaceId;

  /// The conversation whose agents are listed.
  final String conversationId;

  /// The active workspace.
  final String workspaceId;

  /// Opens (or focuses) a run — see [AgentRunTarget].
  final ValueChanged<AgentRunTarget> onOpenAgentRun;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final t = context.ds;
    final key = (workspaceId: workspaceId, conversationId: conversationId);
    final place = (spaceId: spaceId, conversationId: conversationId);
    final tree =
        ref.watch(conversationRunTreeProvider(key)).asData?.value ??
        const <RunTreeNode>[];
    final own = tree.where((n) => n.runRole == RunRole.agent).firstOrNull;
    final checks = tree.where((n) => n.runRole == RunRole.checker);
    final conversation = ref.watch(spaceConversationProvider(place));
    final children = ref.watch(childConversationsProvider(place));
    final options = ref
        .watch(runModelOptionsProvider(workspaceId))
        .asData
        ?.value;
    final ownSettings = ref
        .watch(
          conversationRunSettingsProvider((
            workspaceId: workspaceId,
            spaceId: spaceId,
            conversationId: conversationId,
          )),
        )
        .effective;
    final pausedRunIds = ref.watch(pausedRunsProvider);
    final actions = AgentRosterActions(
      ref: ref,
      context: context,
      workspaceId: workspaceId,
      conversationId: conversationId,
      onOpenAgentRun: onOpenAgentRun,
    );

    String? modelLine(RunSettings? settings) {
      if (settings == null) {
        return null;
      }
      final labels = runSettingsLabels(settings, options);
      return labels.effort == null
          ? labels.model
          : '${labels.model} · ${labels.effort}';
    }

    final rows = <Widget>[];

    void addNested(RunTreeNode node, int depth, {String? label}) {
      final title = label ?? _nestedLabel(context, l10n, node);
      rows.add(
        AgentRosterRow(
          visual: AgentStatusVisual.resolve(node.status, t, l10n),
          title: title,
          depth: depth,
          onTap: () => actions.openActivity(node.runId, title),
        ),
      );
      for (final child in node.children) {
        addNested(child, depth + 1);
      }
    }

    final ownTitle = conversation?.title ?? l10n.focusConversation;
    rows.add(
      AgentRosterRow(
        visual: AgentStatusVisual.resolve(
          own?.status ?? AgentLiveState.neverRun,
          t,
          l10n,
        ),
        title: ownTitle,
        depth: 0,
        emphasized: true,
        model: modelLine(ownSettings),
        action: actions.rowActions(actions.pauseAction(own, pausedRunIds)),
        onTap: actions.focusConversation,
        onMenu: (position) =>
            actions.showMenu(position, label: ownTitle, runId: own?.runId),
      ),
    );
    for (final child in own?.children ?? const <RunTreeNode>[]) {
      addNested(child, 1);
    }
    for (final check in checks) {
      addNested(check, 1, label: l10n.checkerLabel);
    }

    var working = 0;
    for (final child in children) {
      final state = child.subAgentState ?? SubAgentState.idle;
      if (state == SubAgentState.running) {
        working++;
      }
      rows.add(
        _ChildRow(
          child: child,
          actions: actions,
          model: modelLine(child.runSettings),
        ),
      );
    }

    return CollapsibleSidebarSection(
      icon: AppIcons.sparkles,
      label: l10n.generalSectionAgents,
      count: children.isEmpty ? null : '$working/${children.length}',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: rows,
      ),
    );
  }

  /// A nested run's label: its own summary, else when it started (and which
  /// retry it is). Never a raw id.
  static String _nestedLabel(
    BuildContext context,
    AppLocalizations l10n,
    RunTreeNode node,
  ) {
    if (node.label.isNotEmpty) {
      return node.label;
    }
    final startedAt = node.startedAt;
    final time = startedAt == null
        ? ''
        : DateFormat.Hm(
            Localizations.localeOf(context).toString(),
          ).format(startedAt.toLocal());
    return node.retryAttempt > 0
        ? l10n.agentRunRetryLabel(node.retryAttempt, time)
        : l10n.agentRunStarting(time);
  }
}

/// One child conversation in the Agents section: opens it in its own tab;
/// stops its run while it works.
class _ChildRow extends ConsumerWidget {
  const _ChildRow({
    required this.child,
    required this.actions,
    required this.model,
  });

  final Conversation child;
  final AgentRosterActions actions;
  final String? model;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = child.subAgentState;
    // Held or waiting rather than idle while its agent's wake waits.
    final visual = childStatusVisual(
      state ?? SubAgentState.idle,
      switch (child.workspaceId) {
        // The conversation carries its workspace; a wait is read from there.
        final String workspaceId => ref.watch(
          childWaitProvider((
            workspaceId: workspaceId,
            conversationId: child.id,
          )),
        ),
        null => null,
      },
      context.ds,
      AppLocalizations.of(context),
    );
    final unread = ref.watch(
      conversationUnreadProvider((
        spaceId: child.spaceId,
        conversationId: child.id,
      )),
    );
    final live =
        state == SubAgentState.running || state == SubAgentState.queued;
    return AgentRosterRow(
      visual: visual,
      title: child.title,
      depth: 1,
      model: model,
      task: child.task,
      unread: unread,
      action: actions.rowActions(
        live ? actions.stopAction(child) : null,
        logsOf: child.id,
      ),
      onTap: () => actions.openChild(child),
      onMenu: (position) =>
          actions.showMenu(position, label: child.title, logsOf: child.id),
    );
  }
}
