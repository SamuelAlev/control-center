import 'package:cc_domain/core/domain/entities/ide_editor.dart';
import 'package:cc_domain/core/domain/entities/repo.dart';
import 'package:cc_domain/core/domain/value_objects/mode.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/di/providers.dart';
import 'package:control_center/features/messaging/presentation/ide/editor/messaging_tab_kinds.dart';
import 'package:control_center/features/messaging/presentation/widgets/composer/conversation_run_settings_chip.dart';
import 'package:control_center/features/messaging/presentation/widgets/composer/run_settings_recovery.dart';
import 'package:control_center/features/messaging/providers/conversation_run_settings_provider.dart';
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
///
/// It starts on the person's last pick while the workspace can still run it
/// (a pick it cannot is forgotten), else on the workspace default. A refused
/// model is said in words and answered with the model picker, for the
/// conversation and again for its first message; the person lands in the new
/// conversation once it exists, even when the message could not start.
Future<void> askAiToResolveScmConflict(
  ConsumerState state,
  ScmConflictTarget target,
  int behind,
) async {
  final l10n = AppLocalizations.of(state.context);
  final ref = state.ref;
  final workspaceId = target.workspaceId;
  final pick = await runnableLastRunSettingsPick(ref, workspaceId);
  if (!state.mounted) {
    return;
  }
  final created = await attemptWithRunSettings(
    context: state.context,
    ref: ref,
    workspaceId: workspaceId,
    settings: pick,
    attempt: (settings) => ref.read(conversationCreateProvider)(
      workspaceId: workspaceId,
      spaceId: target.spaceId,
      title: '',
      // Resolving a conflict edits the worktree.
      mode: Mode.chat,
      runSettings: settings,
    ),
  );
  if (created == null || !state.mounted) {
    return;
  }
  if (created.workspaceDefaultSet) {
    announceWorkspaceDefault(state.context);
  }
  final conv = created.conversation;
  await attemptWithRunSettings(
    context: state.context,
    ref: ref,
    workspaceId: workspaceId,
    // The conversation has its settings (or the default) already; a model
    // picked after a refusal is written to it before the message goes again.
    settings: null,
    attempt: (settings) async {
      if (settings != null &&
          await ref.read(conversationRunSettingsWriteProvider)(
            workspaceId: workspaceId,
            conversationId: conv.id,
            runSettings: settings,
          ) &&
          state.mounted) {
        announceWorkspaceDefault(state.context);
      }
      await ref
          .read(messagingServiceProvider)
          .sendAndDispatch(
            workspaceId,
            target.spaceId,
            l10n.scmResolveConflictPrompt(
              target.branch,
              target.repo.fullName,
              behind,
            ),
            conversationId: conv.id,
          );
      return true;
    },
  );
  if (!state.mounted) {
    return;
  }
  GoRouter.of(state.context).go(
    spaceRoute(
      workspaceId,
      target.spaceId,
      tab: MessagingTabKinds.chatTabKey(conv.id),
    ),
  );
}
