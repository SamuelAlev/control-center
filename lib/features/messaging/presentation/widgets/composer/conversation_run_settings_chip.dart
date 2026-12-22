import 'dart:async';

import 'package:cc_harness/slash_command.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/identity/providers/identity_providers.dart';
import 'package:control_center/features/messaging/providers/conversation_run_settings_provider.dart';
import 'package:control_center/features/messaging/providers/run_provider_readiness.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/router/routes.dart';
import 'package:control_center/shared/providers/run_model_options_provider.dart';
import 'package:control_center/shared/utils/failure_message.dart';
import 'package:control_center/shared/widgets/run_settings/run_settings_chip.dart';
import 'package:control_center/shared/widgets/run_settings/run_settings_dialog.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

/// Opens the run settings dialog for the conversation [key] and applies the
/// choice. Resolves to true when something was chosen and saved.
///
/// When no model can run in the workspace there is nothing to choose, so the
/// empty picker never opens: the server owner is taken to the providers in
/// Settings to sign in to one ([openProviderSignIn]).
///
/// The workspace default is offered unless the server just refused it
/// ([defaultRefused]) or the model list, read in full, does not have it:
/// choosing it would only be refused again.
Future<bool> openConversationRunSettings({
  required BuildContext context,
  required WidgetRef ref,
  required ConversationRunSettingsKey key,
  required bool defaultRefused,
}) async {
  if (ref.read(runProvidersMissingProvider(key.workspaceId))) {
    openProviderSignIn(
      context: context,
      ref: ref,
      workspaceId: key.workspaceId,
    );
    return false;
  }
  final provider = conversationRunSettingsProvider(key);
  final settings = ref.read(provider);
  final fallback = settings.workspaceDefault;
  final choice = await showRunSettingsDialog(
    context: context,
    workspaceId: key.workspaceId,
    current: settings.own ?? settings.lastPick,
    fallback: fallback,
    offerDefault: workspaceDefaultOffered(
      // Watched for as long as the conversation's settings are (read just
      // above, never disposed), so this is the list, not a fresh loading.
      ref.read(runModelListingProvider(key.workspaceId)).value,
      fallback,
      refused: defaultRefused,
    ),
  );
  if (choice == null) {
    return false;
  }
  try {
    final becameDefault = await ref.read(provider.notifier).choose(choice);
    if (becameDefault && context.mounted) {
      announceWorkspaceDefault(context);
    }
  } on Object catch (e) {
    if (context.mounted) {
      CcToastScope.maybeOf(context)?.show(
        failureMessage(AppLocalizations.of(context), e),
        variant: CcToastVariant.danger,
      );
    }
    return false;
  }
  return true;
}

/// Says that the model just picked is now the workspace's default (the
/// first pick in a workspace with none) and where to change it.
void announceWorkspaceDefault(BuildContext context) {
  CcToastScope.maybeOf(context)?.show(
    AppLocalizations.of(context).runSettingsBecameWorkspaceDefault,
    variant: CcToastVariant.success,
  );
}

/// Where a person with no connected provider signs in to one: the server
/// owner goes to the providers in Settings (Server → Model providers). Only
/// the owner may connect one, so anyone else is not sent to a page that
/// would refuse them; their tap reads the models again instead, in case the
/// owner has connected one since.
///
/// Connecting or removing a provider there reads the model list again,
/// fresh from the server ([refreshRunModels]), so the composer follows.
void openProviderSignIn({
  required BuildContext context,
  required WidgetRef ref,
  required String workspaceId,
}) {
  if (!ref.read(isServerOwnerProvider)) {
    refreshRunModels(ref, workspaceId);
    return;
  }
  GoRouter.of(context).go(
    settingsSectionRoute(
      settingsAdaptersRoute(workspaceId),
      settingsProvidersSection,
    ),
  );
}

/// Whether a send of [text] can start a run in the conversation [key]. With
/// no model set anywhere, the run settings dialog opens instead and the
/// caller keeps the draft. Slash commands pass: the composer answers its own
/// and the rest are the server's to answer.
bool runSettingsReadyForSend({
  required BuildContext context,
  required WidgetRef ref,
  required ConversationRunSettingsKey key,
  required String text,
}) {
  if (parseSlashCommand(text.trim()).isCommand ||
      ref.read(conversationRunSettingsProvider(key)).effective != null) {
    return true;
  }
  unawaited(
    openConversationRunSettings(
      context: context,
      ref: ref,
      key: key,
      defaultRefused: false,
    ),
  );
  return false;
}

/// The composer's model chip for one conversation: what its next run uses,
/// opening the run settings dialog on tap.
class ConversationRunSettingsChip extends ConsumerWidget {
  /// Creates a [ConversationRunSettingsChip].
  const ConversationRunSettingsChip({super.key, required this.settingsKey});

  /// The conversation.
  final ConversationRunSettingsKey settingsKey;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(conversationRunSettingsProvider(settingsKey));
    final l10n = AppLocalizations.of(context);
    final noProvider = ref.watch(
      runProvidersMissingProvider(settingsKey.workspaceId),
    );
    return RunSettingsChip(
      settings: settings.effective,
      options: settings.options,
      isDefault: settings.usesWorkspaceDefault,
      blockedLabel: !noProvider
          ? null
          : ref.watch(isServerOwnerProvider)
          ? l10n.composerProviderSignInChip
          : l10n.composerProviderMissingChip,
      onPressed: () => openConversationRunSettings(
        context: context,
        ref: ref,
        key: settingsKey,
        defaultRefused: false,
      ),
    );
  }
}
