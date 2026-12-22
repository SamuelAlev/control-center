import 'package:cc_domain/features/messaging/domain/entities/space_participant.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/identity/providers/identity_providers.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:control_center/shared/utils/avatar_initials.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// One person in the manage-space dialog: initials, display name and handle,
/// and a remove button.
class SpaceParticipantRow extends ConsumerWidget {
  /// Creates a [SpaceParticipantRow].
  const SpaceParticipantRow({
    super.key,
    required this.participant,
    required this.onRemove,
  });

  /// The participant this row shows.
  final SpaceParticipant participant;

  /// Removes the participant from the space.
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.ds;
    final l10n = AppLocalizations.of(context);
    final user = ref.watch(
      usersByIdProvider.select((a) => a.asData?.value[participant.userId]),
    );
    final name = user?.displayName.trim().isNotEmpty ?? false
        ? user!.displayName.trim()
        : l10n.workFeedPersonUnknown;
    final handle = user?.handle ?? '';
    return Padding(
      padding: const EdgeInsetsDirectional.symmetric(vertical: 4),
      child: Row(
        children: [
          CcAvatar(size: 24, initials: avatarInitials(name)),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: CcTypography.body.copyWith(color: t.textPrimary),
                ),
                if (handle.isNotEmpty)
                  Text(
                    '@$handle',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: CcTypography.caption.copyWith(
                      color: t.textTertiary,
                    ),
                  ),
              ],
            ),
          ),
          CcIconButton(
            icon: AppIcons.x,
            tooltip: l10n.remove,
            semanticLabel: '${l10n.remove} $name',
            onPressed: onRemove,
          ),
        ],
      ),
    );
  }
}
