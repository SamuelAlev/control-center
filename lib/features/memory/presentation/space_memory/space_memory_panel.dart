import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/memory/presentation/space_memory/space_memory_content.dart';
import 'package:control_center/features/memory/providers/space_memory_providers.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:control_center/shared/utils/failure_message.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// The Memory tab of a space: what every run in the space reads before it
/// starts, and the tickets and documents attached to it.
class SpaceMemoryPanel extends ConsumerWidget {
  /// Creates a [SpaceMemoryPanel] for [spaceId]; null shows the hint to pick
  /// a conversation.
  const SpaceMemoryPanel({
    super.key,
    required this.workspaceId,
    required this.spaceId,
  });

  /// Workspace of the space.
  final String workspaceId;

  /// The space whose memory is shown.
  final String? spaceId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final space = spaceId;
    if (space == null) {
      return CcEmptyState(
        icon: AppIcons.brain,
        size: CcEmptyStateSize.sm,
        message: l10n.selectConversation,
      );
    }
    final key = (workspaceId: workspaceId, spaceId: space);
    final memory = ref.watch(spaceMemoryProvider(key));
    return switch (memory) {
      AsyncValue(:final value?) => SpaceMemoryContent(
        key: ValueKey(key),
        memoryRef: key,
        snapshot: value,
      ),
      AsyncValue(:final error?) => CcEmptyState(
        icon: AppIcons.alertTriangle,
        size: CcEmptyStateSize.sm,
        message: failureMessage(l10n, error),
      ),
      _ => const Center(child: CcSpinner()),
    };
  }
}
