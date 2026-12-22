import 'package:cc_data/cc_data.dart';
import 'package:cc_domain/cc_domain.dart';
import 'package:cc_domain/core/domain/value_objects/mode.dart';
import 'package:cc_domain/core/domain/value_objects/run_settings.dart';
import 'package:cc_domain/features/messaging/domain/entities/conversation.dart';
import 'package:cc_remote/l10n/app_localizations.dart';
import 'package:cc_remote/operation_scope.dart';
import 'package:cc_remote/providers.dart';
import 'package:cc_remote/run_settings_providers.dart';
import 'package:cc_remote/work_kind_text.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

Future<void> openRemoteThread(
  BuildContext context,
  WidgetRef ref,
  MessageDto message,
) async {
  final workspace = ref.read(activeWorkspaceIdProvider).value;
  final client = ref.read(rpcClientProvider).value;
  final space = message.spaceId;
  final l = AppLocalizations.of(context);
  if (workspace == null || client == null || space == null || space.isEmpty) {
    throw StateError(l.requestUnavailable);
  }
  final repo = RpcConversationRepository(client);
  final conversations = await repo.listForSpace(
    workspaceId: workspace,
    spaceId: space,
  );
  if (!context.mounted ||
      ref.read(activeWorkspaceIdProvider).value != workspace) {
    return;
  }
  final existing = conversations
      .where((c) => c.anchorMessageId == message.id)
      .firstOrNull;
  final title = message.content.trim();
  final parent = conversations
      .where((c) => c.id == message.conversationId)
      .firstOrNull;
  // A thread works under the conversation it hangs off, on its model while
  // the workspace can still run it; otherwise on the workspace default.
  final settings = existing == null
      ? await phoneRunnableRunSettings(ref, workspace, parent?.runSettings)
      : null;
  Future<Conversation> create(RunSettings? settings) => repo.create(
    workspaceId: workspace,
    spaceId: space,
    title: title.isEmpty ? l.thread : title.characters.take(80).toString(),
    mode: parent?.mode ?? Mode.chat,
    runSettings: settings,
    instructions: null,
    skills: null,
    anchorMessageId: message.id,
  );
  Conversation conversation;
  try {
    conversation = existing ?? await create(settings);
  } catch (error) {
    // The parent's model went away between the list and the create: the
    // thread starts on the workspace default instead.
    if (settings == null ||
        refusalKindOf(error) != 'run_settings_unavailable') {
      rethrow;
    }
    conversation = await create(null);
  }
  if (context.mounted &&
      ref.read(activeWorkspaceIdProvider).value == workspace) {
    await context.push(
      remoteSpaceLocation(
        workspaceId: workspace,
        spaceId: space,
        conversationId: conversation.id,
      ),
    );
  }
}
