import 'dart:async';

import 'package:cc_domain/cc_domain.dart' show SpaceArchivedException;
import 'package:cc_domain/features/messaging/domain/entities/space.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/messaging/presentation/widgets/space_header.dart';
import 'package:control_center/features/messaging/providers/messaging_providers.dart';
import 'package:control_center/features/workspaces/providers/workspace_scope.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:control_center/shared/utils/failure_message.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// The chat pane of [space] while its standing conversation is resolved
/// ([standingConversationIdProvider]): the space's header over a spinner,
/// so the pane does not blink out on every open.
///
/// When it cannot be resolved the pane says why instead of spinning on:
/// an archived space that never had a conversation (`space_archived`) offers
/// to restore it, any other failure is said in words with a retry.
class StandingConversationPending extends ConsumerWidget {
  /// Creates the pending pane of [space].
  const StandingConversationPending({
    super.key,
    required this.space,
    required this.onManage,
  });

  /// The space being opened.
  final Space space;

  /// Opens the space's management dialog (the header's action).
  final VoidCallback onManage;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final resolution = ref.watch(standingConversationIdProvider(space.id));
    final error = resolution.isLoading ? null : resolution.error;
    return Column(
      children: [
        SpaceHeader(space: space, onManage: onManage),
        const CcDivider(),
        Expanded(
          child: error == null
              ? const Center(child: CcSpinner())
              : _Unresolved(space: space, error: error),
        ),
      ],
    );
  }
}

class _Unresolved extends ConsumerWidget {
  const _Unresolved({required this.space, required this.error});

  final Space space;
  final Object error;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    void again() => ref.invalidate(standingConversationIdProvider(space.id));
    if (refusalKindOf(error) == SpaceArchivedException.kind) {
      return CcEmptyState(
        icon: AppIcons.archive,
        message: l10n.refusalSpaceArchived,
        action: CcButton(
          variant: CcButtonVariant.secondary,
          icon: AppIcons.archiveRestore,
          onPressed: () => unawaited(_restore(context, ref, again)),
          child: Text(l10n.restoreSpace),
        ),
      );
    }
    return CcEmptyState(
      icon: AppIcons.triangleAlert,
      message: failureMessage(l10n, error),
      action: CcButton(
        variant: CcButtonVariant.secondary,
        onPressed: again,
        child: Text(l10n.retry),
      ),
    );
  }

  /// Restores the space, then resolves its conversation again (the server
  /// mints the first one once the space is open). A refusal is said in
  /// words.
  Future<void> _restore(
    BuildContext context,
    WidgetRef ref,
    VoidCallback again,
  ) async {
    try {
      await ref
          .read(messagingServiceProvider)
          .unarchiveSpace(ref.requireWorkspaceId(), space.id);
      again();
    } on Object catch (e) {
      if (context.mounted) {
        CcToastScope.maybeOf(context)?.show(
          failureMessage(AppLocalizations.of(context), e),
          variant: CcToastVariant.danger,
        );
      }
    }
  }
}
