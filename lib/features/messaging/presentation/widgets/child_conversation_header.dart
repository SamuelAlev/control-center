import 'package:cc_domain/features/messaging/domain/entities/conversation.dart';
import 'package:cc_domain/features/messaging/domain/value_objects/sub_agent_state.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/di/providers.dart';
import 'package:control_center/features/messaging/presentation/ide/messaging_ide_tabs.dart';
import 'package:control_center/features/messaging/presentation/utils/conversation_display_name.dart';
import 'package:control_center/features/messaging/presentation/widgets/child_wait_visual.dart';
import 'package:control_center/features/messaging/providers/child_wait_provider.dart';
import 'package:control_center/features/messaging/providers/conversation_tree.dart';
import 'package:control_center/features/observability/presentation/widgets/agent_status.dart';
import 'package:control_center/features/workspaces/providers/workspace_providers.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/editor/editor_tab_opener.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:control_center/shared/utils/failure_message.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// What a child conversation's tab shows under its header: where it sits
/// (the parent's title and `›`, which opens the parent), its state, Close
/// while it can still run, and the task its parent gave it, pinned above the
/// feed. Renders nothing for a root conversation.
class ChildConversationHeader extends ConsumerWidget {
  /// Creates the header of [conversation].
  const ChildConversationHeader({super.key, required this.conversation});

  /// The conversation the tab shows. Null while it loads.
  final Conversation? conversation;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final child = conversation;
    final parentId = child?.parentConversationId;
    if (child == null || parentId == null) {
      return const SizedBox.shrink();
    }
    final t = context.ds;
    final l10n = AppLocalizations.of(context);
    final parent = ref.watch(
      spaceConversationProvider((
        spaceId: child.spaceId,
        conversationId: parentId,
      )),
    );
    final state = child.subAgentState ?? SubAgentState.idle;
    final wait = switch (child.workspaceId) {
      // The conversation carries its workspace; a wait is read from there.
      final String workspaceId => ref.watch(
        childWaitProvider((workspaceId: workspaceId, conversationId: child.id)),
      ),
      null => null,
    };
    final visual = childStatusVisual(state, wait, t, l10n);
    final waitText = state == SubAgentState.idle
        ? childWaitSentence(l10n, wait)
        : null;
    final opener = EditorTabOpenerScope.maybeOf(context);
    final parentTitle = parent == null
        ? l10n.childConversationParent
        : conversationDisplayName(parent, l10n);
    final caption = CcTypography.caption.copyWith(color: t.textSecondary);
    final task = child.task?.trim() ?? '';

    return Padding(
      padding: const EdgeInsetsDirectional.fromSTEB(
        AppSpacing.lg,
        AppSpacing.xs,
        AppSpacing.lg,
        AppSpacing.sm,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Flexible(
                child: CcTappable(
                  onPressed: opener == null
                      ? null
                      : () => opener.open(
                          MessagingIdeTabs.chat(
                            child.spaceId,
                            conversationId: parentId,
                            title: parent?.title ?? '',
                          ),
                        ),
                  semanticLabel: l10n.childConversationOpenParent(parentTitle),
                  borderRadius: AppRadii.brSm,
                  builder: (context, states) => Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Flexible(
                        child: Text(
                          parentTitle,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: caption.copyWith(
                            decoration: states.contains(WidgetState.hovered)
                                ? TextDecoration.underline
                                : TextDecoration.none,
                          ),
                        ),
                      ),
                      const SizedBox(width: AppSpacing.xxs),
                      // The chevron mirrors: it points from the parent to
                      // the child in either reading direction.
                      Icon(
                        AppIcons.chevronRight,
                        size: 12,
                        color: t.textTertiary,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              AgentStatusDot(visual: visual),
              const SizedBox(width: AppSpacing.xs),
              Text(visual.label, style: caption),
              const Spacer(),
              if (state != SubAgentState.stopped)
                CcButton(
                  variant: CcButtonVariant.ghost,
                  size: CcButtonSize.sm,
                  onPressed: () => _close(context, ref, child),
                  child: Text(l10n.childConversationClose),
                ),
            ],
          ),
          if (waitText != null) ...[
            const SizedBox(height: AppSpacing.xxs),
            Text(waitText, style: caption),
          ],
          if (task.isNotEmpty) ...[
            const SizedBox(height: AppSpacing.xs),
            ChildConversationTask(task: task),
          ],
        ],
      ),
    );
  }

  Future<void> _close(
    BuildContext context,
    WidgetRef ref,
    Conversation child,
  ) async {
    final workspaceId = ref.read(activeWorkspaceIdProvider);
    if (workspaceId == null) {
      return;
    }
    try {
      await ref
          .read(childConversationActionsProvider)
          .close(workspaceId: workspaceId, conversationId: child.id);
    } on Object catch (error) {
      if (context.mounted) {
        CcToastScope.maybeOf(context)?.show(
          failureMessage(AppLocalizations.of(context), error),
          variant: CcToastVariant.danger,
        );
      }
    }
  }
}

/// The task a child conversation was started with, pinned above its feed:
/// plain text (it is the parent agent's words, never markdown), folded to a
/// few lines until opened.
class ChildConversationTask extends StatefulWidget {
  /// Creates the pinned [task].
  const ChildConversationTask({super.key, required this.task});

  /// The task text.
  final String task;

  /// Lines the task shows while folded.
  static const int foldedLines = 3;

  @override
  State<ChildConversationTask> createState() => _ChildConversationTaskState();
}

class _ChildConversationTaskState extends State<ChildConversationTask> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    final t = context.ds;
    final l10n = AppLocalizations.of(context);
    // Counted in lines of text, which over-offers the toggle for one very
    // long line; cheaper than a layout pass, and it never hides text.
    final long =
        '\n'.allMatches(widget.task).length >=
            ChildConversationTask.foldedLines ||
        widget.task.length > 240;
    final folded = long && !_expanded;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: t.bgSecondary,
        borderRadius: AppRadii.brSm,
        border: Border.all(color: t.borderSecondary),
      ),
      child: Padding(
        padding: const EdgeInsetsDirectional.symmetric(
          horizontal: AppSpacing.md,
          vertical: AppSpacing.sm,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              l10n.childConversationTask,
              style: CcTypography.caption.copyWith(
                color: t.textTertiary,
                fontWeight: CcTypography.semiboldWeight,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              widget.task,
              maxLines: folded ? ChildConversationTask.foldedLines : null,
              overflow: folded ? TextOverflow.fade : null,
              style: CcTypography.bodySm.copyWith(color: t.textPrimary),
            ),
            if (long)
              Padding(
                padding: const EdgeInsetsDirectional.only(top: 2),
                child: CcButton(
                  variant: CcButtonVariant.ghost,
                  size: CcButtonSize.sm,
                  onPressed: () => setState(() => _expanded = !_expanded),
                  child: Text(_expanded ? l10n.showLess : l10n.showMore),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
