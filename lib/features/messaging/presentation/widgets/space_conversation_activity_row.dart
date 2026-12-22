import 'package:cc_domain/features/messaging/domain/entities/conversation.dart';
import 'package:cc_domain/features/messaging/domain/value_objects/sub_agent_state.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/messaging/presentation/utils/conversation_display_name.dart';
import 'package:control_center/features/messaging/presentation/widgets/space_route_selection.dart';
import 'package:control_center/features/messaging/presentation/widgets/space_row.dart';
import 'package:control_center/features/messaging/providers/conversation_tree.dart';
import 'package:control_center/features/messaging/providers/messaging_providers.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/router/routes.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:control_center/shared/utils/relative_time.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

/// One 30s clock shared by every conversation row's relative-time caption,
/// instead of a periodic timer per row. Rows select the caption bucket off it
/// (see [_ageBucket]), so a tick rebuilds only the rows whose text changes.
final _captionClockProvider = StreamProvider.autoDispose<int>(
  (ref) => Stream<int>.periodic(const Duration(seconds: 30), (tick) => tick),
);

/// The unit [formatCompactAge] renders [at] in, at that unit's resolution:
/// whole minutes under an hour, whole hours under a day, whole days beyond
/// (months and years are derived from days there). Equal buckets render the
/// same caption.
(int, int) _ageBucket(DateTime at) {
  final diff = DateTime.now().difference(at);
  if (diff.isNegative || diff.inMinutes < 1) {
    return (0, 0);
  }
  if (diff.inHours < 1) {
    return (1, diff.inMinutes);
  }
  if (diff.inDays < 1) {
    return (2, diff.inHours);
  }
  return (3, diff.inDays);
}

/// One conversation of the open space's card: its activity mark, title and
/// how long ago it was active (or how long its run has lasted). A child
/// conversation sits [indent] in under its parent and is dimmed once
/// stopped; a root with children can fold them away ([tree]).
class SpaceConversationActivityRow extends ConsumerWidget {
  /// Creates a [SpaceConversationActivityRow].
  const SpaceConversationActivityRow({
    super.key,
    required this.conversation,
    required this.spaceId,
    this.indent = 0,
    this.tree,
  });

  /// The conversation this row shows.
  final Conversation conversation;

  /// The space the conversation belongs to.
  final String spaceId;

  /// How far the row sits in: one level per parent.
  final double indent;

  /// For a root with child conversations: whether they are folded away, and
  /// how many of them are working. Null for any other row.
  final ({bool folded, int runningChildren})? tree;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Only this conversation's start: a run elsewhere in the space (and the
    // run stream's once-a-second output stamps) leaves this row alone.
    final runningSince = ref.watch(
      spaceRunStartedAtProvider(
        spaceId,
      ).select((started) => started[conversation.id]),
    );
    final state = conversation.subAgentState;
    final running = runningSince != null || state == SubAgentState.running;
    final captionAt = runningSince ?? conversation.updatedAt;
    // Coarse enough to keep a list of conversations cheap, fine enough that
    // a minute or hour boundary shows up while the row is on screen.
    ref.watch(_captionClockProvider.select((_) => _ageBucket(captionAt)));
    final unread = ref.watch(
      conversationUnreadProvider((
        spaceId: spaceId,
        conversationId: conversation.id,
      )),
    );
    final needsInput = ref.watch(
      conversationNeedsInputProvider((
        spaceId: spaceId,
        conversationId: conversation.id,
      )),
    );
    final l10n = AppLocalizations.of(context);
    // No selected fill and no overflow: rename and archive live on the tab.
    // The leading mark is the only status: a spinner while a run is in
    // progress, the attention dot when messages are unseen or a question
    // waits on the user, nothing when idle.
    return SpaceRow(
      labelFontSize: kConversationLabelFontSize,
      extent: kConversationRowExtent,
      // A run paused on a question is still in the run set; the question
      // is what the user has to act on, so the dot wins over the spinner.
      signal: conversationActivityMark(
        running: running && !needsInput,
        attention: unread || needsInput,
      ),
      label: conversationDisplayName(conversation, l10n),
      indent: indent,
      muted: state == SubAgentState.stopped,
      labelScrambling: ref.watch(
        conversationTitleGeneratingProvider((
          spaceId: spaceId,
          conversationId: conversation.id,
        )),
      ),
      trailingLabel: switch (tree) {
        (folded: true, runningChildren: final n) when n > 0 =>
          l10n.conversationChildrenRunning(n),
        _ => formatCompactAge(context, captionAt),
      },
      menuItems: switch (tree) {
        (:final folded, runningChildren: _) => [
          CcMenuItem(
            label: folded
                ? l10n.conversationShowChildren
                : l10n.conversationHideChildren,
            icon: folded ? AppIcons.chevronsUpDown : AppIcons.chevronsDownUp,
            onSelected: () => ref
                .read(collapsedConversationTreesProvider.notifier)
                .toggle(conversation.id),
          ),
        ],
        null => null,
      },
      menuSemanticLabel: tree == null
          ? null
          : l10n.conversationTreeMenu(
              conversationDisplayName(conversation, l10n),
            ),
      selected: false,
      onPress: () {
        final workspaceId = routeWorkspaceIdOf(context);
        if (workspaceId != null) {
          GoRouter.of(context).go(
            spaceRoute(
              workspaceId,
              conversation.spaceId,
              tab: conversationTabKey(conversation.id),
            ),
          );
        }
      },
    );
  }
}
