import 'dart:convert';

import 'package:cc_domain/core/domain/value_objects/run_settings.dart';
import 'package:cc_domain/features/settings/domain/entities/run_model_option.dart';
import 'package:control_center/core/providers/storage_providers.dart';
import 'package:control_center/di/providers.dart';
import 'package:control_center/features/messaging/providers/messaging_providers.dart';
import 'package:control_center/features/settings/providers/workspace_settings_providers.dart';
import 'package:control_center/shared/providers/run_model_options_provider.dart';
import 'package:control_center/shared/widgets/run_settings/run_settings_choice.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Identifies one conversation for its run settings.
typedef ConversationRunSettingsKey = ({
  String workspaceId,
  String spaceId,
  String conversationId,
});

/// What a conversation's next `main` run starts on, and where that comes
/// from.
class ConversationRunSettings {
  /// Creates a [ConversationRunSettings].
  const ConversationRunSettings({
    required this.own,
    required this.lastPick,
    required this.workspaceDefault,
    required this.options,
  });

  /// The conversation's own settings, or null.
  final RunSettings? own;

  /// The person's last pick in this workspace, offered to a conversation that
  /// has no settings of its own and written to it on the next send. Null when
  /// there is none, or when the lane no longer lists that model.
  final RunSettings? lastPick;

  /// The workspace default, or null.
  final RunSettings? workspaceDefault;

  /// The listed models, or null while they load.
  final List<RunModelOption>? options;

  /// The settings the next send writes to the conversation before it goes,
  /// or null when there is nothing to write.
  RunSettings? get pending => own == null ? lastPick : null;

  /// What the next run uses: its own, else the person's last pick, else the
  /// workspace default. Null when none of them exists (sending then asks for
  /// a model instead).
  RunSettings? get effective => own ?? lastPick ?? workspaceDefault;

  /// Whether [effective] is the workspace default.
  bool get usesWorkspaceDefault =>
      own == null && lastPick == null && workspaceDefault != null;
}

/// The preference key of the person's last pick in [workspaceId].
String lastRunSettingsPickKey(String workspaceId) =>
    'run_settings.last_pick.$workspaceId';

/// The person's last pick in [workspaceId] from the app preferences.
RunSettings? readLastRunSettingsPick(AppPreferences prefs, String workspaceId) {
  final raw = prefs.getString(lastRunSettingsPickKey(workspaceId));
  if (raw == null) {
    return null;
  }
  try {
    final decoded = jsonDecode(raw);
    return decoded is Map<String, dynamic>
        ? RunSettings.tryFromJson(decoded)
        : null;
  } on FormatException {
    return null;
  }
}

/// Remembers [settings] as the person's last pick in [workspaceId], or
/// forgets the pick when [settings] is null.
Future<void> rememberRunSettingsPick(
  AppPreferences prefs,
  String workspaceId,
  RunSettings? settings,
) async {
  final key = lastRunSettingsPickKey(workspaceId);
  if (settings == null) {
    await prefs.remove(key);
  } else {
    await prefs.setString(key, jsonEncode(settings.toJson()));
  }
}

/// The person's last pick in [workspaceId] when the workspace can still run
/// it ([runnableRunSettings]). A pick the model list no longer has would be
/// refused by every op that carries it (`run_settings_unavailable`), so it is
/// forgotten here and never sent.
Future<RunSettings?> runnableLastRunSettingsPick(
  WidgetRef ref,
  String workspaceId,
) async {
  final prefs = ref.read(appPreferencesProvider);
  final stored = readLastRunSettingsPick(prefs, workspaceId);
  final runnable = await runnableRunSettings(ref, workspaceId, stored);
  if (stored != null && runnable == null) {
    await rememberRunSettingsPick(prefs, workspaceId, null);
    ref.invalidate(conversationRunSettingsProvider);
  }
  return runnable;
}

/// The run settings of one conversation, live: its own (from the space's
/// conversation list), the person's last pick, and the workspace default.
final conversationRunSettingsProvider =
    NotifierProvider.family<
      ConversationRunSettingsNotifier,
      ConversationRunSettings,
      ConversationRunSettingsKey
    >(ConversationRunSettingsNotifier.new);

/// Notifier behind [conversationRunSettingsProvider]: reads the three
/// sources and writes the person's choice.
class ConversationRunSettingsNotifier
    extends Notifier<ConversationRunSettings> {
  /// Creates the notifier for [_key].
  ConversationRunSettingsNotifier(this._key);

  final ConversationRunSettingsKey _key;

  @override
  ConversationRunSettings build() {
    final own = ref
        .watch(spaceConversationsProvider(_key.spaceId))
        .asData
        ?.value
        .where((c) => c.id == _key.conversationId)
        .firstOrNull
        ?.runSettings;
    final options = ref
        .watch(runModelOptionsProvider(_key.workspaceId))
        .asData
        ?.value;
    final stored = readLastRunSettingsPick(
      ref.watch(appPreferencesProvider),
      _key.workspaceId,
    );
    // A pick whose model the lanes no longer list would be refused on every
    // send; it is offered only while the list still has it, or cannot say
    // (loading, or its lane's list failed: [listingMayRun]).
    final listing = ref
        .watch(runModelListingProvider(_key.workspaceId))
        .asData
        ?.value;
    final lastPick =
        stored != null && (listing == null || listingMayRun(listing, stored))
        ? stored
        : null;
    return ConversationRunSettings(
      own: own,
      lastPick: lastPick,
      workspaceDefault: ref
          .watch(workspaceDefaultRunSettingsProvider(_key.workspaceId))
          .asData
          ?.value,
      options: options,
    );
  }

  /// Applies the person's [choice]: a model of its own is written to the
  /// conversation and remembered as the last pick; the workspace default
  /// clears both, so the next new conversation follows the default too.
  /// Resolves to true when the pick also became the workspace's default
  /// (the first model picked in a workspace with none).
  Future<bool> choose(RunSettingsChoice choice) async {
    final settings = switch (choice) {
      RunSettingsPicked(:final settings) => settings,
      RunSettingsUseDefault() => null,
    };
    final becameDefault = await _write(settings);
    await rememberRunSettingsPick(
      ref.read(appPreferencesProvider),
      _key.workspaceId,
      settings,
    );
    ref.invalidateSelf();
    return becameDefault;
  }

  /// Writes the pending last pick to the conversation before a send, so the
  /// run starts on what the chip showed. No-op when the conversation has
  /// settings of its own or there is no pick. A pick the model list, once
  /// read, no longer has is forgotten instead of sent (it would be refused),
  /// and the send goes on without it. Resolves to true when the pick also
  /// became the workspace's default.
  Future<bool> commitPending() async {
    final pending = state.pending;
    if (pending == null) {
      return false;
    }
    if (!await _mayRun(pending)) {
      await rememberRunSettingsPick(
        ref.read(appPreferencesProvider),
        _key.workspaceId,
        null,
      );
      ref.invalidateSelf();
      return false;
    }
    return _write(pending);
  }

  /// [listingMayRun] of [settings] on the workspace's list, waiting for it
  /// when it still loads; true when it cannot be read.
  Future<bool> _mayRun(RunSettings settings) async {
    try {
      final listing = await ref.read(
        runModelListingProvider(_key.workspaceId).future,
      );
      return listingMayRun(listing, settings);
    } on Object {
      return true;
    }
  }

  /// Writes [settings] to the conversation. When the server made them the
  /// workspace's default too, the default is read again so every chip shows
  /// it.
  Future<bool> _write(RunSettings? settings) async {
    final becameDefault = await ref.read(conversationRunSettingsWriteProvider)(
      workspaceId: _key.workspaceId,
      conversationId: _key.conversationId,
      runSettings: settings,
    );
    if (becameDefault) {
      ref.invalidate(workspaceDefaultRunSettingsProvider(_key.workspaceId));
    }
    return becameDefault;
  }
}
