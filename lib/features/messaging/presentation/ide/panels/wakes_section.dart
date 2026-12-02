import 'package:control_center/features/messaging/presentation/widgets/work/conversation_wake_strip.dart';
import 'package:control_center/features/messaging/providers/conversation_work_providers.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:control_center/shared/widgets/collapsible_sidebar_section.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// The conversation's waiting wakes and held steering messages, rendered in
/// the IDE General sidebar alongside Goals and Peer asks. Hidden when nothing
/// waits.
class WakesSection extends ConsumerWidget {
  /// Creates a [WakesSection].
  const WakesSection({
    super.key,
    required this.workspaceId,
    required this.spaceId,
    required this.conversationId,
  });

  /// The active workspace.
  final String workspaceId;

  /// The space [conversationId] belongs to.
  final String spaceId;

  /// The conversation whose waiting wakes are shown.
  final String conversationId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final wakes =
        ref
            .watch(
              conversationWakesProvider((
                workspaceId: workspaceId,
                conversationId: conversationId,
              )),
            )
            .asData
            ?.value ??
        const [];
    final held = ref.watch(
      heldSteeringProvider((spaceId: spaceId, conversationId: conversationId)),
    );
    final total = wakes.length + held.length;
    if (total == 0) {
      return const SizedBox.shrink();
    }
    return CollapsibleSidebarSection(
      icon: AppIcons.clock,
      label: l10n.generalSectionWakes,
      count: '$total',
      child: ConversationWakeStrip(
        spaceId: spaceId,
        conversationId: conversationId,
        showHeader: false,
      ),
    );
  }
}
