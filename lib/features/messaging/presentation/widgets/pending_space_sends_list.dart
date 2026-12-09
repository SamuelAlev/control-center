import 'package:cc_domain/core/domain/value_objects/file_reference.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/messaging/providers/pending_space_sends_provider.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:control_center/shared/utils/failure_message.dart';
import 'package:control_center/shared/widgets/composer/composer.dart'
    show composerHorizontalMargin;
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// The messages one conversation has parked behind its space's provisioning,
/// as cards drawn onto the composer's top edge (the queued steering cards'
/// shape: said, not yet delivered).
///
/// Without it a parked message left no trace but a count in the provisioning
/// strip, under a feed still reading "no messages yet". A card stays after
/// the space is ready only when its send failed; it then says why and offers
/// the retry. Renders nothing when this conversation has nothing parked.
class PendingSpaceSendsList extends ConsumerWidget {
  /// Creates the strip for one conversation.
  const PendingSpaceSendsList({
    super.key,
    required this.spaceId,
    required this.conversationId,
  });

  /// The space whose queue this reads.
  final String spaceId;

  /// The conversation whose parked messages this shows.
  final String conversationId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final parked = [
      for (final item in ref.watch(pendingSpaceSendsProvider(spaceId)))
        if (item.conversationId == conversationId) item,
    ];
    if (parked.isEmpty) {
      return const SizedBox.shrink();
    }
    final l10n = AppLocalizations.of(context);
    final queue = ref.read(pendingSpaceSendsProvider(spaceId).notifier);
    // "Will send when ready" is only true while nothing has failed: a card
    // that outlived a failed send says why itself.
    final waiting = parked.every((item) => item.failure == null);
    return Semantics(
      container: true,
      label: waiting ? l10n.messageWillSendWhenReady(parked.length) : null,
      child: Padding(
        // The composer's own inset, so the cards' sides continue its borders.
        // No bottom gap: that edge belongs to the composer (or to the
        // steering cards stacked under these).
        padding: const EdgeInsetsDirectional.only(
          start: composerHorizontalMargin,
          end: composerHorizontalMargin,
          top: AppSpacing.sm,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: [
            for (final item in parked)
              _PendingSendCard(
                item: item,
                onRetry: queue.flush,
                onRemove: () => queue.remove(item),
              ),
          ],
        ),
      ),
    );
  }
}

class _PendingSendCard extends StatelessWidget {
  const _PendingSendCard({
    required this.item,
    required this.onRetry,
    required this.onRemove,
  });

  final PendingSpaceSend item;
  final VoidCallback onRetry;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    final ds = context.ds;
    final l10n = AppLocalizations.of(context);
    final failure = item.failure;
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.xs,
      ),
      decoration: BoxDecoration(
        color: ds.surface,
        // No bottom border: the next card's top border, or the composer's,
        // closes it, so the strip reads as one edge rather than stacked boxes.
        border: BorderDirectional(
          top: BorderSide(color: ds.borderPrimary),
          start: BorderSide(color: ds.borderPrimary),
          end: BorderSide(color: ds.borderPrimary),
        ),
      ),
      child: Row(
        children: [
          Icon(
            failure == null ? AppIcons.clock : AppIcons.triangleAlert,
            size: 14,
            color: failure == null ? ds.textQuaternary : ds.danger,
          ),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  _displayText(item),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 13,
                    color: ds.textSecondary,
                    decoration: TextDecoration.none,
                  ),
                ),
                if (failure != null)
                  Text(
                    failureMessage(l10n, failure),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 12,
                      // The status-text red: the icon's hue is too light for
                      // text on this surface.
                      color: ds.textErrorPrimary,
                      decoration: TextDecoration.none,
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(width: AppSpacing.sm),
          if (failure != null)
            CcButton(
              variant: CcButtonVariant.secondary,
              size: CcButtonSize.sm,
              onPressed: onRetry,
              child: Text(l10n.retry),
            ),
          CcIconButton(
            variant: CcButtonVariant.destructive,
            icon: AppIcons.trash2,
            size: CcButtonSize.sm,
            tooltip: l10n.remove,
            onPressed: onRemove,
          ),
        ],
      ),
    );
  }

  /// The message as it reads: attachment references by name, and the names
  /// alone for a message that is only attachments.
  static String _displayText(PendingSpaceSend item) {
    final text = expandFileRefs(item.content, (name) => name).trim();
    if (text.isNotEmpty) {
      return text;
    }
    return [for (final a in item.attachments) a.refName ?? a.label].join(', ');
  }
}
