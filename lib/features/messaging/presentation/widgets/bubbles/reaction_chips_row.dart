import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/core/providers/rpc_client_provider.dart';
import 'package:control_center/features/messaging/providers/space_reactions_provider.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Aggregated reaction chips ("👍 2") below a message (PRD 16 §15). Reads the
/// single space-wide [messageReactionsProvider] (no per-message
/// subscription); tapping a chip toggles that emoji for the current user.
class ReactionChipsRow extends ConsumerWidget {
  /// Creates a [ReactionChipsRow].
  const ReactionChipsRow({
    super.key,
    required this.spaceId,
    required this.messageId,
    this.alignEnd = false,
  });

  /// The owning space.
  final String spaceId;

  /// The message these chips summarize.
  final String messageId;

  /// Whether to right-align the chips (matches the bubble's side).
  final bool alignEnd;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final chips = ref.watch(
      messageReactionsProvider((spaceId: spaceId, messageId: messageId)),
    );
    if (chips.isEmpty) {
      return const SizedBox.shrink();
    }
    return Padding(
      padding: const EdgeInsets.only(top: 4),
      child: Wrap(
        alignment: alignEnd ? WrapAlignment.end : WrapAlignment.start,
        spacing: 4,
        runSpacing: 4,
        children: [
          for (final chip in chips)
            _ReactionChip(spaceId: spaceId, messageId: messageId, chip: chip),
        ],
      ),
    );
  }
}

class _ReactionChip extends ConsumerWidget {
  const _ReactionChip({
    required this.spaceId,
    required this.messageId,
    required this.chip,
  });

  final String spaceId;
  final String messageId;
  final ReactionChip chip;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);

    return CcChip(
      label: '${chip.emoji} ${chip.count}',
      selected: chip.mine,
      onPressed: () => toggleSpaceReaction(
        ref.read(rpcClientProvider),
        spaceId: spaceId,
        messageId: messageId,
        emoji: chip.emoji,
      ),
      semanticLabel: l10n.reactionToggleTooltip(chip.emoji),
    );
  }
}
