import 'dart:convert';

import 'package:cc_data/cc_data.dart';
import 'package:cc_domain/core/domain/value_objects/run_settings.dart';
import 'package:cc_domain/features/settings/domain/entities/run_model_option.dart';
import 'package:cc_remote/conversation_feed.dart';
import 'package:cc_remote/providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// What a person chose in the run settings sheet.
sealed class RunSettingsPick {
  const RunSettingsPick();
}

/// A model (and effort) of its own.
final class RunSettingsPicked extends RunSettingsPick {
  const RunSettingsPicked(this.settings);

  final RunSettings settings;
}

/// No model of its own: the fallback the sheet named applies.
final class RunSettingsFallback extends RunSettingsPick {
  const RunSettingsFallback();
}

/// What `runModels.list` answered for [workspaceId]'s runs: the models,
/// lane by lane, as the server lists them for this person, and the lanes
/// whose list could not be read. Empty while another workspace is active.
///
/// The one fetch of the list: [refreshPhoneRunModels] reads it again, fresh
/// from the server ([phoneRunModelsFreshReadsProvider]); any other read takes
/// the server's cached answer.
final phoneRunModelListingProvider = FutureProvider.autoDispose
    .family<RunModelListing, String>((ref, workspaceId) async {
      final active = await ref.watch(activeWorkspaceIdProvider.future);
      final client = await ref.watch(rpcClientProvider.future);
      if (active != workspaceId) {
        return (
          models: const <RunModelOption>[],
          failedLanes: const <String, String>{},
        );
      }
      return ref
          .read(phoneRunModelsFreshReadsProvider)
          .read(RpcRunModelsRepository(client), workspaceId);
    });

/// The app's requests for a fresh model list ([RunModelsFreshReads]), kept
/// for the app's life so a list read after the request still asks anew.
final phoneRunModelsFreshReadsProvider = Provider<RunModelsFreshReads>(
  (ref) => RunModelsFreshReads(),
);

/// Reads the active workspace's model list again, fresh from the server
/// (only the active workspace's list is ever read): after a provider was
/// connected or removed, for a person who asks, and when the app comes back
/// to the foreground with an incomplete answer
/// ([refreshIncompletePhoneRunModels]).
void refreshPhoneRunModels(WidgetRef ref) {
  final active = ref.read(activeWorkspaceIdProvider).value;
  if (active != null) {
    ref.read(phoneRunModelsFreshReadsProvider).ask(active);
  }
  ref.invalidate(phoneRunModelListingProvider);
}

/// [refreshPhoneRunModels] when [workspaceId]'s last answer was incomplete:
/// a lane's list failed, no model was listed, or the list could not be read.
/// A complete answer is kept (the server drops its caches itself when a
/// provider changes), and so is a fresh read already on its way.
void refreshIncompletePhoneRunModels(WidgetRef ref, String workspaceId) {
  final last = ref.read(phoneRunModelListingProvider(workspaceId));
  final incomplete = switch (last) {
    AsyncValue(hasError: true) => true,
    AsyncValue(:final value?) =>
      value.failedLanes.isNotEmpty || value.models.isEmpty,
    _ => false,
  };
  if (incomplete && !ref.read(phoneRunModelsFreshReadsProvider).forcing) {
    refreshPhoneRunModels(ref);
  }
}

/// The models runs of [workspaceId] can use ([phoneRunModelListingProvider]).
/// An error ([RunModelListFailedException]) when none is listed because a
/// lane's list failed: whether a model can run is then unknown, which is not
/// "none can".
final phoneRunModelsProvider = FutureProvider.autoDispose
    .family<List<RunModelOption>, String>(
      (ref, workspaceId) async => modelsOf(
        await ref.watch(phoneRunModelListingProvider(workspaceId).future),
      ),
    );

/// [settings] when the workspace can still run them as far as its model list
/// tells ([listingMayRun]), else null. A list that cannot be read keeps
/// them: the server answers for them then.
Future<RunSettings?> phoneRunnableRunSettings(
  WidgetRef ref,
  String workspaceId,
  RunSettings? settings,
) async {
  if (settings == null) return null;
  final held = ref.listenManual(
    phoneRunModelListingProvider(workspaceId).future,
    (_, _) {},
  );
  try {
    return listingMayRun(await held.read(), settings) ? settings : null;
  } on Object {
    return settings;
  } finally {
    held.close();
  }
}

/// Whether [listing] leaves [settings] runnable: false only when the list
/// was read in full (their lane did not fail) and does not have them, so
/// every op that carries them would refuse them (`run_settings_unavailable`).
bool listingMayRun(RunModelListing listing, RunSettings settings) =>
    listing.failedLanes.containsKey(settings.adapterId) ||
    listing.models.any((o) => o.matches(settings));

/// The workspace default run settings of [workspaceId], live; null when the
/// workspace has none.
final phoneWorkspaceDefaultRunSettingsProvider = StreamProvider.autoDispose
    .family<RunSettings?, String>((ref, workspaceId) {
      final client = ref.watch(rpcClientProvider).value;
      if (client == null ||
          ref.watch(activeWorkspaceIdProvider).value != workspaceId) {
        return const Stream.empty();
      }
      return RemoteWorkspaceSettingsRepository(
        client,
      ).watchDefaultRunSettings(workspaceId);
    });

/// The run settings a conversation is set to (`conversation.getById`), for
/// screens that know the conversation but not its space; null when it has
/// none, is gone, or another workspace is active.
final phoneConversationOwnRunSettingsProvider = FutureProvider.autoDispose
    .family<RunSettings?, ({String workspaceId, String conversationId})>((
      ref,
      key,
    ) async {
      final active = await ref.watch(activeWorkspaceIdProvider.future);
      final client = await ref.watch(rpcClientProvider.future);
      if (active != key.workspaceId) return null;
      final conversation = await RpcConversationRepository(client).getById(
        workspaceId: key.workspaceId,
        conversationId: key.conversationId,
      );
      return conversation?.runSettings;
    });

/// The listed option of [settings] (lane and model), or null.
RunModelOption? runModelOptionOf(
  List<RunModelOption> options,
  RunSettings settings,
) => options.where((o) => o.matches(settings)).firstOrNull;

/// `Model · effort` as a person reads it: the model's display name when the
/// lane lists it (else its id) and the effort level's label (else its id).
String runSettingsLabel(RunSettings settings, List<RunModelOption>? options) {
  final option = options == null ? null : runModelOptionOf(options, settings);
  final effort = settings.effort;
  final level = effort == null
      ? null
      : option?.effortLevels.where((l) => l.id == effort).firstOrNull?.label ??
            effort;
  final name = option?.name ?? settings.modelId;
  return level == null ? name : '$name · $level';
}

/// What a conversation's next `main` run starts on, and where that comes
/// from.
class PhoneConversationRunSettings {
  const PhoneConversationRunSettings({
    required this.own,
    required this.lastPick,
    required this.workspaceDefault,
    required this.options,
    this.loaded = true,
  });

  /// The conversation's own settings, or null.
  final RunSettings? own;

  /// The person's last pick in this workspace, offered to a conversation
  /// without settings of its own and written to it on the next send. Null
  /// when there is none or the lanes no longer list that model.
  final RunSettings? lastPick;

  /// The workspace default, or null.
  final RunSettings? workspaceDefault;

  /// The listed models, or null while they load.
  final List<RunModelOption>? options;

  /// Whether the conversation and the workspace default have both been
  /// read; until then a missing [effective] proves nothing.
  final bool loaded;

  /// What the next send writes to the conversation first, or null.
  RunSettings? get pending => own == null ? lastPick : null;

  /// What the next run uses; null when nothing is set anywhere (a send then
  /// asks for a model).
  RunSettings? get effective => own ?? lastPick ?? workspaceDefault;

  /// Whether [effective] is the workspace default.
  bool get usesWorkspaceDefault =>
      own == null && lastPick == null && workspaceDefault != null;
}

/// The preference key of the person's last pick in [workspaceId].
String lastRunSettingsPickKey(String workspaceId) =>
    'run_settings.last_pick.$workspaceId';

/// The person's last pick in [workspaceId], or null.
RunSettings? readLastRunSettingsPick(
  SharedPreferences prefs,
  String workspaceId,
) {
  final raw = prefs.getString(lastRunSettingsPickKey(workspaceId));
  if (raw == null) return null;
  try {
    final decoded = jsonDecode(raw);
    return decoded is Map<String, dynamic>
        ? RunSettings.tryFromJson(decoded)
        : null;
  } on FormatException {
    return null;
  }
}

/// The run settings of one conversation: its own (from the space's live
/// conversation list), the person's last pick and the workspace default.
final phoneConversationRunSettingsProvider = NotifierProvider.autoDispose
    .family<
      PhoneConversationRunSettingsNotifier,
      PhoneConversationRunSettings,
      RemoteConversationKey
    >(PhoneConversationRunSettingsNotifier.new);

/// Reads the three sources of [phoneConversationRunSettingsProvider] and
/// writes the person's choice (`conversation.setRunSettings`).
class PhoneConversationRunSettingsNotifier
    extends Notifier<PhoneConversationRunSettings> {
  PhoneConversationRunSettingsNotifier(this._key);

  final RemoteConversationKey _key;

  @override
  PhoneConversationRunSettings build() {
    final conversations = ref.watch(remoteConversationsProvider(_key.spaceId));
    final fallback = ref.watch(
      phoneWorkspaceDefaultRunSettingsProvider(_key.workspaceId),
    );
    final own = conversations.value
        ?.where((c) => c.id == _key.conversationId)
        .firstOrNull
        ?.runSettings;
    final options = ref.watch(phoneRunModelsProvider(_key.workspaceId)).value;
    final stored = readLastRunSettingsPick(
      ref.watch(sharedPrefsProvider),
      _key.workspaceId,
    );
    // A pick the lanes no longer list would be refused on every send; it is
    // kept while the list loads or its lane's list failed ([listingMayRun]).
    final listing = ref
        .watch(phoneRunModelListingProvider(_key.workspaceId))
        .value;
    final lastPick =
        stored != null && (listing == null || listingMayRun(listing, stored))
        ? stored
        : null;
    return PhoneConversationRunSettings(
      own: own,
      lastPick: lastPick,
      workspaceDefault: fallback.value,
      options: options,
      loaded: conversations.hasValue && fallback.hasValue,
    );
  }

  Future<void> _write(RunSettings? settings) async {
    final client = await ref.read(rpcClientProvider.future);
    await RpcConversationRepository(client).setRunSettings(
      workspaceId: _key.workspaceId,
      conversationId: _key.conversationId,
      runSettings: settings,
    );
    // The space's live conversation list carries the write back to the chip.
  }

  /// Applies [pick]: a model of its own is written to the conversation and
  /// remembered as the last pick; the fallback clears both, so new
  /// conversations follow the workspace default too.
  Future<void> choose(RunSettingsPick pick) async {
    final settings = switch (pick) {
      RunSettingsPicked(:final settings) => settings,
      RunSettingsFallback() => null,
    };
    await _write(settings);
    final prefs = ref.read(sharedPrefsProvider);
    final key = lastRunSettingsPickKey(_key.workspaceId);
    if (settings == null) {
      await prefs.remove(key);
    } else {
      await prefs.setString(key, jsonEncode(settings.toJson()));
    }
    ref.invalidateSelf();
  }

  /// Writes the pending last pick to the conversation before a send, so the
  /// run starts on what the chip showed. No-op when there is nothing pending.
  /// A pick the model list, once read, no longer has is forgotten instead of
  /// sent (it would be refused), and the send goes on without it.
  Future<void> commitPending() async {
    final pending = state.pending;
    if (pending == null) return;
    bool mayRun;
    try {
      mayRun = listingMayRun(
        await ref.read(phoneRunModelListingProvider(_key.workspaceId).future),
        pending,
      );
    } on Object {
      mayRun = true;
    }
    if (mayRun) {
      await _write(pending);
      return;
    }
    await ref
        .read(sharedPrefsProvider)
        .remove(lastRunSettingsPickKey(_key.workspaceId));
    ref.invalidateSelf();
  }
}
