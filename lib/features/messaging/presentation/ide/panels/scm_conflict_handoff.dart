import 'package:cc_domain/core/domain/entities/ide_editor.dart';
import 'package:cc_domain/core/domain/entities/repo.dart';
import 'package:cc_domain/core/domain/value_objects/mode.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/di/providers.dart';
import 'package:control_center/features/messaging/presentation/ide/editor/messaging_tab_kinds.dart';
import 'package:control_center/features/messaging/providers/messaging_providers.dart';
import 'package:control_center/features/pr_review/providers/ide_providers.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/router/routes.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

/// The worktree a pull would have conflicted in.
typedef ScmConflictTarget = ({
  String workspaceId,
  String spaceId,
  Repo repo,
  String branch,
});

/// Opens the conflicting worktree in [editor], for a resolution by hand.
Future<void> openScmWorktreeInEditor(
  ConsumerState state,
  ScmConflictTarget target,
  IdeEditor editor,
) async {
  final l10n = AppLocalizations.of(state.context);
  final toast = CcToastScope.maybeOf(state.context);
  try {
    await state.ref
        .read(prWorktreeRpcProvider)
        .openSpaceWorktree(
          workspaceId: target.workspaceId,
          spaceId: target.spaceId,
          repoId: target.repo.id,
          editorId: editor.id,
        );
  } on Exception catch (e) {
    toast?.show(
      l10n.failedToOpenInIde(editor.displayName, '$e'),
      variant: CcToastVariant.danger,
    );
  }
}

/// A new conversation in this space, so the agent edits the same worktree
/// the pull would have conflicted in.
Future<void> askAiToResolveScmConflict(
  ConsumerState state,
  ScmConflictTarget target,
  int behind,
) async {
  final l10n = AppLocalizations.of(state.context);
  final ref = state.ref;
  final conv = await ref
      .read(conversationRepositoryProvider)
      .create(
        workspaceId: target.workspaceId,
        spaceId: target.spaceId,
        title: '',
        // Resolving a conflict edits the worktree.
        mode: Mode.chat,
      );
  await ref
      .read(messagingServiceProvider)
      .sendAndDispatch(
        target.workspaceId,
        target.spaceId,
        l10n.scmResolveConflictPrompt(
          target.branch,
          target.repo.fullName,
          behind,
        ),
        conversationId: conv.id,
      );
  if (!state.mounted) {
    return;
  }
  GoRouter.of(state.context).go(
    spaceRoute(
      target.workspaceId,
      target.spaceId,
      tab: MessagingTabKinds.chatTabKey(conv.id),
    ),
  );
}
