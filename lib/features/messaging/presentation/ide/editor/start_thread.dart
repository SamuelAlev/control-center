import 'package:cc_domain/core/domain/entities/message.dart';
import 'package:control_center/di/providers.dart';
import 'package:control_center/features/messaging/presentation/ide/editor/thread_title_dialog.dart';
import 'package:control_center/features/messaging/presentation/widgets/composer/conversation_run_settings_chip.dart';
import 'package:control_center/features/messaging/presentation/widgets/composer/run_settings_recovery.dart';
import 'package:control_center/features/messaging/providers/messaging_providers.dart';
import 'package:control_center/features/workspaces/providers/workspace_providers.dart';
import 'package:control_center/shared/providers/run_model_options_provider.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Opens a thread anchored to [anchor] in [spaceId]: asks for its title,
/// creates the conversation and hands its id to [onCreated] (which focuses
/// its tab, as the switcher opens any conversation).
///
/// A thread runs on its parent's model and mode (a review's stays
/// read-only). A parent model the workspace can no longer run is left out,
/// so the thread follows the workspace default; a refusal the server still
/// gives is said in words and answered with the model picker. Every failure
/// is said here: callers drop the future.
Future<void> startThreadFrom({
  required BuildContext context,
  required WidgetRef ref,
  required String spaceId,
  required Message anchor,
  required void Function(String conversationId)? onCreated,
}) async {
  final workspaceId = ref.read(activeWorkspaceIdProvider);
  if (workspaceId == null) {
    return;
  }
  final title = await showThreadTitleDialog(context);
  // Null is a cancel; an EMPTY title is a real choice: the thread starts
  // untitled and the title model names it after its first message.
  if (title == null || !context.mounted) {
    return;
  }
  final parent = ref
      .read(spaceConversationsProvider(spaceId))
      .asData
      ?.value
      .where((c) => c.id == anchor.conversationId)
      .firstOrNull;
  final mode = ref.read(
    conversationModeProvider((
      spaceId: spaceId,
      conversationId: anchor.conversationId,
    )),
  );
  final settings = await runnableRunSettings(
    ref,
    workspaceId,
    parent?.runSettings,
  );
  if (!context.mounted) {
    return;
  }
  final created = await attemptWithRunSettings(
    context: context,
    ref: ref,
    workspaceId: workspaceId,
    settings: settings,
    attempt: (settings) => ref.read(conversationCreateProvider)(
      workspaceId: workspaceId,
      spaceId: spaceId,
      title: title,
      mode: mode,
      runSettings: settings,
      anchorMessageId: anchor.id,
    ),
  );
  if (created == null) {
    return;
  }
  if (created.workspaceDefaultSet && context.mounted) {
    announceWorkspaceDefault(context);
  }
  onCreated?.call(created.conversation.id);
}
