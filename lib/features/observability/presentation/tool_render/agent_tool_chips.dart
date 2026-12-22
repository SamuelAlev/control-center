import 'package:cc_domain/core/domain/value_objects/transcript_segment.dart';
import 'package:cc_domain/features/messaging/domain/entities/conversation.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/messaging/presentation/ide/messaging_ide_tabs.dart';
import 'package:control_center/features/messaging/providers/messaging_providers.dart';
import 'package:control_center/features/observability/presentation/tool_render/run_activity_opener_scope.dart';
import 'package:control_center/features/observability/presentation/tool_render/tool_render_parts.dart';
import 'package:control_center/features/observability/presentation/widgets/obs_widgets.dart';
import 'package:control_center/features/observability/providers/run_activity_providers.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/editor/editor_tab_opener.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// The chip naming a spawned agent: a button into the run that records this
/// call as its `spawnToolCallId`, or the plain chip when none does.
class SubAgentChip extends ConsumerWidget {
  /// Creates the chip of [segment], labelled [label].
  const SubAgentChip({super.key, required this.segment, required this.label});

  /// The tool call that started the agent.
  final ToolSegment segment;

  /// The chip's text.
  final String label;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final chip = ToolChip(label: label, tone: ObsTone.brand);
    final scope = RunActivityOpenerScope.maybeOf(context);
    if (scope == null || segment.toolCallId.isEmpty) {
      return chip;
    }
    final runId = ref.watch(
      runIdForSpawnToolCallProvider((
        workspaceId: scope.workspaceId,
        spaceId: scope.spaceId,
        runId: segment.toolCallId,
      )),
    );
    if (runId == null) {
      return chip;
    }
    final l10n = AppLocalizations.of(context);
    return CcTooltip(
      message: l10n.openAgentActivity,
      child: CcTappable(
        onPressed: () => scope.openRun(runId: runId, label: label),
        semanticLabel: l10n.openAgentActivity,
        builder: (context, _) => chip,
      ),
    );
  }
}

/// The chip naming a child conversation `spawn_agent` started: a button into
/// its tab where an editor layout can open one, else the plain chip.
///
/// The child is found by its title among the children of the transcript's
/// conversation (titles are unique among siblings); `spawn_agent` returns no
/// conversation id.
class ChildConversationChip extends ConsumerWidget {
  /// Creates the chip of the child titled [label].
  const ChildConversationChip({super.key, required this.label});

  /// The child's title.
  final String label;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final chip = ToolChip(label: label, tone: ObsTone.brand);
    final opener = EditorTabOpenerScope.maybeOf(context);
    final scope = RunActivityOpenerScope.maybeOf(context);
    if (opener == null || scope == null || label.isEmpty) {
      return chip;
    }
    final parentId = scope.conversationId;
    final matches = [
      for (final c
          in ref.watch(spaceConversationsProvider(scope.spaceId)).value ??
              const <Conversation>[])
        if (c.isChild &&
            c.title == label &&
            (parentId == null
                ? c.spawnDepth == 1
                : c.parentConversationId == parentId))
          c,
    ];
    if (matches.length != 1) {
      return chip;
    }
    final child = matches.single;
    final l10n = AppLocalizations.of(context);
    return CcTooltip(
      message: l10n.agentMessageOpenConversation(label),
      child: CcTappable(
        onPressed: () => opener.open(
          MessagingIdeTabs.chat(
            scope.spaceId,
            conversationId: child.id,
            title: label,
          ),
        ),
        semanticLabel: l10n.agentMessageOpenConversation(label),
        builder: (context, _) => chip,
      ),
    );
  }
}
