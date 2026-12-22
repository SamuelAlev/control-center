import 'package:cc_domain/cc_domain.dart' show RunSettingsMissingException;
import 'package:cc_domain/core/domain/value_objects/run_settings.dart';
import 'package:cc_domain/features/settings/domain/entities/run_model_option.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/core/providers/storage_providers.dart';
import 'package:control_center/features/identity/providers/identity_providers.dart';
import 'package:control_center/features/messaging/presentation/widgets/composer/conversation_run_settings_chip.dart';
import 'package:control_center/features/messaging/providers/conversation_run_settings_provider.dart';
import 'package:control_center/features/settings/providers/workspace_settings_providers.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/providers/run_model_options_provider.dart';
import 'package:control_center/shared/utils/failure_message.dart';
import 'package:control_center/shared/widgets/run_settings/run_settings_choice.dart';
import 'package:control_center/shared/widgets/run_settings/run_settings_dialog.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Whether [error] refuses the run settings a call carried or found: none
/// anywhere (`run_settings_missing`) or a model the workspace cannot run
/// (`run_settings_unavailable`). A model pick answers both.
bool isRunSettingsRefusal(Object? error) => switch (refusalKindOf(error)) {
  RunSettingsMissingException.kind || runSettingsUnavailableKind => true,
  _ => false,
};

/// Shows [error] in words, by its `data.kind` ([failureMessage]).
void showRunFailure(BuildContext context, Object error) {
  CcToastScope.maybeOf(context)?.show(
    failureMessage(AppLocalizations.of(context), error),
    variant: CcToastVariant.danger,
  );
}

/// The way forward after the server refused run settings ([error]): reads
/// the workspace's models again and forgets a remembered pick they no
/// longer have, then
///
/// - when no model can run at all, says so (the owner is taken to the
///   providers in Settings, anyone else is told to ask the owner) and
///   resolves to null;
/// - otherwise says why it was refused, opens the model picker and resolves
///   to the choice, which is remembered as the person's last pick. Null when
///   the picker was dismissed.
///
/// Any other error is said in words and resolves to null.
Future<RunSettingsChoice?> recoverFromRunSettingsRefusal({
  required BuildContext context,
  required WidgetRef ref,
  required String workspaceId,
  required Object error,
}) async {
  if (!isRunSettingsRefusal(error)) {
    showRunFailure(context, error);
    return null;
  }
  refreshRunModels(ref, workspaceId);
  await runnableLastRunSettingsPick(ref, workspaceId);
  final _Listing listing;
  try {
    listing = await readRunModelListing(ref, workspaceId);
  } on Object {
    // The list is unreadable: the picker shows that, with a retry.
    if (context.mounted) {
      return _pick(context, ref, workspaceId, error, null);
    }
    return null;
  }
  if (!context.mounted) {
    return null;
  }
  if (listing.models.isEmpty && listing.failedLanes.isEmpty) {
    final l10n = AppLocalizations.of(context);
    CcToastScope.maybeOf(context)?.show(
      ref.read(isServerOwnerProvider)
          ? l10n.composerProviderNoticeOwner
          : l10n.composerProviderNoticeMember,
      variant: CcToastVariant.danger,
    );
    openProviderSignIn(context: context, ref: ref, workspaceId: workspaceId);
    return null;
  }
  return _pick(context, ref, workspaceId, error, listing);
}

/// `runModels.list`'s answer (`RunModelListing`), as
/// [readRunModelListing] gives it.
typedef _Listing = ({
  List<RunModelOption> models,
  Map<String, String> failedLanes,
});

/// The picker after a refusal. Whether it offers the workspace default is
/// judged on [listing], the list just read (null: it could not be read):
/// the provider behind it is not watched out here, so reading it again
/// could find a fresh, empty load.
Future<RunSettingsChoice?> _pick(
  BuildContext context,
  WidgetRef ref,
  String workspaceId,
  Object error,
  _Listing? listing,
) async {
  // "No model is set" is what the picker itself asks; a model the workspace
  // cannot run any more is said first.
  if (refusalKindOf(error) == runSettingsUnavailableKind) {
    showRunFailure(context, error);
  }
  final fallback = ref
      .read(workspaceDefaultRunSettingsProvider(workspaceId))
      .asData
      ?.value;
  final choice = await showRunSettingsDialog(
    context: context,
    workspaceId: workspaceId,
    current: null,
    fallback: fallback,
    offerDefault:
        fallback != null &&
        workspaceDefaultOffered(
          listing,
          fallback,
          refused: refusesWorkspaceDefaultRunSettings(error),
        ),
  );
  if (choice is RunSettingsPicked) {
    await rememberRunSettingsPick(
      ref.read(appPreferencesProvider),
      workspaceId,
      choice.settings,
    );
    ref.invalidate(conversationRunSettingsProvider);
  }
  return choice;
}

/// Runs [attempt] on [settings]. When the server refuses the run settings,
/// the person is offered the way forward ([recoverFromRunSettingsRefusal])
/// and [attempt] runs once more on what they picked (null: the workspace
/// default). Resolves to [attempt]'s result, or null when it did not go
/// through; every failure has been said in words by then.
Future<T?> attemptWithRunSettings<T extends Object>({
  required BuildContext context,
  required WidgetRef ref,
  required String workspaceId,
  required RunSettings? settings,
  required Future<T> Function(RunSettings? settings) attempt,
}) async {
  try {
    return await attempt(settings);
  } on Object catch (e) {
    if (!context.mounted) {
      return null;
    }
    final choice = await recoverFromRunSettingsRefusal(
      context: context,
      ref: ref,
      workspaceId: workspaceId,
      error: e,
    );
    if (choice == null || !context.mounted) {
      return null;
    }
    try {
      return await attempt(switch (choice) {
        RunSettingsPicked(:final settings) => settings,
        RunSettingsUseDefault() => null,
      });
    } on Object catch (e) {
      if (context.mounted) {
        showRunFailure(context, e);
      }
      return null;
    }
  }
}

/// The way forward after a send in the conversation [key] was refused for
/// its run settings ([isRunSettingsRefusal]): a model the workspace cannot
/// run any more is said in words (and forgotten when it was the person's
/// remembered pick), then the conversation's model picker opens
/// ([openConversationRunSettings], which takes the server owner to the
/// providers when nothing can run). Resolves to true when a model was
/// picked and saved, so the send can go again.
Future<bool> pickAfterConversationRefusal({
  required BuildContext context,
  required WidgetRef ref,
  required ConversationRunSettingsKey key,
  required Object error,
}) async {
  if (refusalKindOf(error) == runSettingsUnavailableKind) {
    refreshRunModels(ref, key.workspaceId);
    await runnableLastRunSettingsPick(ref, key.workspaceId);
    if (!context.mounted) {
      return false;
    }
    showRunFailure(context, error);
  }
  return context.mounted &&
      await openConversationRunSettings(
        context: context,
        ref: ref,
        key: key,
        defaultRefused: refusesWorkspaceDefaultRunSettings(error),
      );
}
