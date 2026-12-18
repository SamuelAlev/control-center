import 'package:cc_domain/features/messaging/domain/value_objects/space_provisioning_status.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/messaging/presentation/ide/editor/conversation_pane.dart'
    show SpaceProvisioningBanner;
import 'package:control_center/features/messaging/providers/messaging_providers.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// What "search in files" shows while the PR space's worktree cannot be
/// searched, or null once it is checked out.
///
/// Reads the space's row rather than `spaceProvisioningStatusProvider`, which
/// answers `ready` for a space the stream has not delivered yet. A space
/// `pr.ensureSpace` just created is exactly that: its worktree does not exist,
/// and the server answers a search there with no hits, which read as "No
/// results found" for text the diff shows. Same gate as the ⌘P picker
/// (`PrQuickOpenPanel`).
Widget? prSearchWorktreeStatus(
  WidgetRef ref, {
  required String workspaceId,
  required String spaceId,
}) {
  final space = ref
      .watch(workspaceSpacesProvider(workspaceId))
      .value
      ?.where((s) => s.id == spaceId)
      .firstOrNull;
  if (space == null) {
    return const _PreparingWorktree();
  }
  if (space.provisioningStatus == SpaceProvisioningStatus.ready) {
    return null;
  }
  // Progress step, stop, and retry after a failure.
  return SpaceProvisioningBanner(spaceId: spaceId);
}

/// The status while the space's row has not arrived yet, in the provisioning
/// strip's shape.
class _PreparingWorktree extends StatelessWidget {
  const _PreparingWorktree();

  @override
  Widget build(BuildContext context) {
    final tokens = context.designSystem ?? DesignSystemTokens.light();
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.xs,
      ),
      child: Row(
        children: [
          const CcSpinner(size: 14),
          const SizedBox(width: AppSpacing.xs),
          Expanded(
            child: Text(
              AppLocalizations.of(context).preparingWorkspace,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(color: tokens.textSecondary, fontSize: 13),
            ),
          ),
        ],
      ),
    );
  }
}
