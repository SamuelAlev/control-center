import 'package:cc_data/cc_data.dart' show refusesWorkspaceDefaultRunSettings;
import 'package:cc_remote/app_icons.dart';
import 'package:cc_remote/conversation_drafts.dart';
import 'package:cc_remote/l10n/app_localizations.dart';
import 'package:cc_remote/operation_scope.dart';
import 'package:cc_remote/run_provider_readiness.dart';
import 'package:cc_remote/run_settings_providers.dart';
import 'package:cc_remote/widgets/run_settings/run_settings_sheet.dart';
import 'package:cc_remote/widgets/touch_target.dart';
import 'package:cc_remote/work_kind_text.dart' show isRunSettingsRefusal;
import 'package:cc_ui/cc_ui.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Opens the run settings sheet for the conversation [key] and writes the
/// choice. Resolves to true when something was chosen and saved; a failed
/// write goes to [onError] and resolves to false.
///
/// With no provider connected there is nothing to pick, so the empty sheet
/// never opens: the providers are read again instead, for one connected on
/// the desktop since (the composer's notice says where).
///
/// The workspace default is offered unless the server just refused it
/// ([defaultRefused]) or the model list, read in full, does not have it:
/// choosing it would only be refused again.
Future<bool> openConversationRunSettings({
  required BuildContext context,
  required WidgetRef ref,
  required RemoteConversationKey key,
  required ValueChanged<Object> onError,
  required bool defaultRefused,
}) async {
  if (ref.read(phoneRunModelsReadinessProvider(key.workspaceId)) ==
      PhoneRunModelsReadiness.none) {
    refreshPhoneRunModels(ref);
    return false;
  }
  final l10n = AppLocalizations.of(context);
  final provider = phoneConversationRunSettingsProvider(key);
  final settings = ref.read(provider);
  final fallback = settings.workspaceDefault;
  final listing = ref.read(phoneRunModelListingProvider(key.workspaceId)).value;
  final pick = await showRunSettingsSheet(
    context,
    workspaceId: key.workspaceId,
    current: settings.own ?? settings.lastPick,
    fallbackLabel: l10n.runSettingsWorkspaceDefault,
    fallbackDetail: fallback == null
        ? l10n.runSettingsNoWorkspaceDefault
        : runSettingsLabel(fallback, settings.options),
    offerFallback:
        !defaultRefused &&
        (fallback == null ||
            listing == null ||
            listingMayRun(listing, fallback)),
  );
  if (pick == null || !context.mounted) return false;
  try {
    await ref.read(provider.notifier).choose(pick);
    return true;
  } on Object catch (e) {
    onError(e);
    return false;
  }
}

/// [openConversationRunSettings] from the composer of [draft]: a failed
/// write is shown where a failed send is, and a model saved after the
/// server's [refusal] clears that refusal from the draft, since it no longer
/// holds (another failure shown since stays).
Future<void> pickRunSettingsForDraft({
  required BuildContext context,
  required WidgetRef ref,
  required RemoteConversationKey key,
  required ConversationDraft draft,
  required Object? refusal,
}) async {
  final saved = await openConversationRunSettings(
    context: context,
    ref: ref,
    key: key,
    onError: (error) => draft
      ..error = error
      ..changed(),
    defaultRefused: refusesWorkspaceDefaultRunSettings(refusal),
  );
  if (saved && refusal != null && identical(draft.error, refusal)) {
    draft
      ..error = null
      ..changed();
  }
}

/// The composer's model chip for one conversation: what its next run uses
/// (`Model · effort`), marked when that is the workspace default, and the
/// way to change it. With no model anywhere it asks for one.
class ConversationRunSettingsChip extends ConsumerWidget {
  const ConversationRunSettingsChip({
    super.key,
    required this.settingsKey,
    required this.draft,
    this.enabled = true,
  });

  final RemoteConversationKey settingsKey;

  /// The composer's draft: a failed write of the person's choice shows on
  /// it, and a model saved while it shows a run-settings refusal (a refused
  /// send or retry) clears that refusal ([pickRunSettingsForDraft]).
  final ConversationDraft draft;
  final bool enabled;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final t = context.designSystem ?? DesignSystemTokens.light();
    final settings = ref.watch(
      phoneConversationRunSettingsProvider(settingsKey),
    );
    final noProvider =
        ref.watch(phoneRunModelsReadinessProvider(settingsKey.workspaceId)) ==
        PhoneRunModelsReadiness.none;
    final effective = noProvider ? null : settings.effective;
    final label = noProvider
        ? (ref.watch(remoteIdentityProvider).value?.isServerOwner ?? false)
              ? l10n.runSettingsProviderSignIn
              : l10n.runSettingsProviderMissing
        : effective == null
        ? l10n.runSettingsPickModel
        : runSettingsLabel(effective, settings.options);
    final color = !enabled
        ? t.textDisabled
        : effective == null
        ? t.textWarningPrimary
        : t.textSecondary;
    return CcTappable(
      onPressed: enabled
          ? () => pickRunSettingsForDraft(
              context: context,
              ref: ref,
              key: settingsKey,
              draft: draft,
              refusal: isRunSettingsRefusal(draft.error) ? draft.error : null,
            )
          : null,
      semanticLabel: noProvider || effective == null
          ? label
          : l10n.runSettingsChipSemantics(label),
      builder: (context, _) => ConstrainedBox(
        constraints: const BoxConstraints(minHeight: kMinTouchTarget),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(AppIcons.bot, size: 14, color: color),
            const SizedBox(width: AppSpacing.xs),
            Flexible(
              child: Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: CcTypography.caption.copyWith(color: color),
              ),
            ),
            if (!noProvider && settings.usesWorkspaceDefault) ...[
              const SizedBox(width: AppSpacing.xs),
              Text(
                l10n.runSettingsDefaultMarker,
                style: CcTypography.caption.copyWith(color: t.textTertiary),
              ),
            ],
            const SizedBox(width: AppSpacing.xxs),
            Icon(AppIcons.chevronDown, size: 14, color: color),
          ],
        ),
      ),
    );
  }
}

/// Whether sending may go ahead as far as models go: false only once the
/// server listed none for [workspaceId] with no lane failing, since nothing
/// could answer. Unknown counts as ready; the server refuses what it cannot
/// run.
bool watchRunProvidersReady(WidgetRef ref, String workspaceId) =>
    ref.watch(phoneRunModelsReadinessProvider(workspaceId)) !=
    PhoneRunModelsReadiness.none;

/// [RunProviderNotice] while the model list of [workspaceId] says none can
/// run or could not be read; nothing otherwise. Mounted with the composer
/// whatever the list says, it also reads an incomplete list again when the
/// app comes back to the foreground ([refreshIncompletePhoneRunModels]): a
/// lane that failed (a Claude Code check, a provider down) or a provider
/// connected on the desktop since shows up by itself.
class RunProviderNoticeSlot extends ConsumerStatefulWidget {
  const RunProviderNoticeSlot({super.key, required this.workspaceId});

  final String workspaceId;

  @override
  ConsumerState<RunProviderNoticeSlot> createState() =>
      _RunProviderNoticeSlotState();
}

class _RunProviderNoticeSlotState extends ConsumerState<RunProviderNoticeSlot> {
  late final AppLifecycleListener _resume;

  @override
  void initState() {
    super.initState();
    _resume = AppLifecycleListener(
      onResume: () => refreshIncompletePhoneRunModels(ref, widget.workspaceId),
    );
  }

  @override
  void dispose() {
    _resume.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) =>
      switch (ref.watch(phoneRunModelsReadinessProvider(widget.workspaceId))) {
        final r
            when r == PhoneRunModelsReadiness.none ||
                r == PhoneRunModelsReadiness.unknown =>
          RunProviderNotice(workspaceId: widget.workspaceId, readiness: r),
        _ => const SizedBox.shrink(),
      };
}

/// The line above the composer while the model list says no model can run
/// in the workspace ([PhoneRunModelsReadiness.none]: no agent can answer and
/// sending is off) or could not be read ([PhoneRunModelsReadiness.unknown]:
/// nothing is blocked). With none, the server owner is told where to sign in
/// to a provider (the phone has no providers page) and anyone else to ask
/// the owner. Either way **Try again** reads the list fresh.
class RunProviderNotice extends ConsumerWidget {
  const RunProviderNotice({
    super.key,
    required this.workspaceId,
    required this.readiness,
  });

  final String workspaceId;

  /// [PhoneRunModelsReadiness.none] or [PhoneRunModelsReadiness.unknown].
  final PhoneRunModelsReadiness readiness;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final t = context.designSystem ?? DesignSystemTokens.light();
    final unknown = readiness == PhoneRunModelsReadiness.unknown;
    final owner =
        ref.watch(remoteIdentityProvider).value?.isServerOwner ?? false;
    return Padding(
      padding: const EdgeInsetsDirectional.only(bottom: AppSpacing.xs),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsetsDirectional.only(top: 1),
            child: Icon(
              unknown ? AppIcons.triangleAlert : AppIcons.bot,
              size: 14,
              color: t.textSecondary,
            ),
          ),
          const SizedBox(width: AppSpacing.xs),
          Expanded(
            child: Text(
              unknown
                  ? l10n.composerModelsUnknownNotice
                  : owner
                  ? l10n.composerProviderNoticeOwner
                  : l10n.composerProviderNoticeMember,
              style: CcTypography.caption.copyWith(color: t.textSecondary),
            ),
          ),
          const SizedBox(width: AppSpacing.xs),
          CcButton(
            // A full touch target, as every phone action.
            size: CcButtonSize.lg,
            variant: CcButtonVariant.ghost,
            onPressed: () => refreshPhoneRunModels(ref),
            child: Text(l10n.tryAgain),
          ),
        ],
      ),
    );
  }
}
