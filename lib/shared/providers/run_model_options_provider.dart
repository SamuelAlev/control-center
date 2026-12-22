import 'package:cc_data/cc_data.dart'
    show
        RunModelListFailedException,
        RunModelListing,
        RunModelsFreshReads,
        modelsOf;
import 'package:cc_domain/core/domain/value_objects/run_settings.dart';
import 'package:cc_domain/features/settings/domain/entities/run_model_option.dart';
import 'package:collection/collection.dart';
import 'package:control_center/di/providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// What `runModels.list` answered for a workspace's runs: the models, lane
/// by lane, as the server lists them for the caller, and the lanes whose list
/// could not be read.
///
/// The one fetch of the list: anything that changes what can run (a provider
/// connected or removed, a Claude account signed in or out) reads it again
/// through [refreshRunModels], and every reader below follows. Such a read
/// of the workspace the person is in asks the server to read its lanes anew
/// ([runModelsFreshReadsProvider]); any other read takes the server's cached
/// answer.
final runModelListingProvider = FutureProvider.autoDispose
    .family<RunModelListing, String>(
      (ref, workspaceId) => ref
          .read(runModelsFreshReadsProvider)
          .read(ref.watch(runModelsRepositoryProvider), workspaceId),
    );

/// The app's requests for a fresh model list ([RunModelsFreshReads]): kept
/// for the app's life, so a list read long after the request (Settings is
/// on screen while the composer is not) still asks the server anew.
final runModelsFreshReadsProvider = Provider<RunModelsFreshReads>(
  (ref) => RunModelsFreshReads(),
);

/// The models a workspace's runs can start on, lane by lane
/// ([runModelListingProvider]). An error when none is listed because a
/// lane's list failed ([RunModelListFailedException]): then nobody can tell
/// whether a model can run, which is not the same as "none can".
final runModelOptionsProvider = FutureProvider.autoDispose
    .family<List<RunModelOption>, String>(
      (ref, workspaceId) async => modelsOf(
        await ref.watch(runModelListingProvider(workspaceId).future),
      ),
    );

/// Reads the model lists again: [workspaceId]'s (the workspace the person is
/// in) fresh from the server, every other one's from the caches that read
/// refreshed ([RunModelsFreshReads]). After something changed what can run
/// (a provider, a Claude account), for a person who asks, and when the app
/// comes back to the foreground with an incomplete answer
/// ([refreshIncompleteRunModels]). A null [workspaceId] forces no read.
void refreshRunModels(WidgetRef ref, String? workspaceId) {
  if (workspaceId != null) {
    ref.read(runModelsFreshReadsProvider).ask(workspaceId);
  }
  ref.invalidate(runModelListingProvider);
}

/// [refreshRunModels] from a provider.
void refreshRunModelsFrom(Ref ref, String? workspaceId) {
  if (workspaceId != null) {
    ref.read(runModelsFreshReadsProvider).ask(workspaceId);
  }
  ref.invalidate(runModelListingProvider);
}

/// [refreshRunModels] when [workspaceId]'s last answer was incomplete: a
/// lane's list failed, no model was listed, or the list could not be read.
/// A complete answer is kept (the server drops its caches itself when a
/// provider changes), and so is a fresh read already on its way.
void refreshIncompleteRunModels(WidgetRef ref, String workspaceId) {
  final last = ref.read(runModelListingProvider(workspaceId));
  final incomplete = switch (last) {
    AsyncValue(hasError: true) => true,
    AsyncValue(:final value?) =>
      value.failedLanes.isNotEmpty || value.models.isEmpty,
    _ => false,
  };
  if (incomplete && !ref.read(runModelsFreshReadsProvider).forcing) {
    refreshRunModels(ref, workspaceId);
  }
}

/// [runModelListingProvider] of [workspaceId], held while it is read: from
/// an action whose screen may not be watching the list (it is auto-disposed
/// once nothing does).
Future<RunModelListing> readRunModelListing(
  WidgetRef ref,
  String workspaceId,
) async {
  final held = ref.listenManual(
    runModelListingProvider(workspaceId).future,
    (_, _) {},
  );
  try {
    return await held.read();
  } finally {
    held.close();
  }
}

/// Whether [listing] leaves [settings] runnable: false only when the list
/// was read in full (their lane did not fail) and does not have them. A
/// pick that is false here is refused (`run_settings_unavailable`) by every
/// op that carries it, so it is dropped before it is sent.
bool listingMayRun(RunModelListing listing, RunSettings settings) =>
    listing.failedLanes.containsKey(settings.adapterId) ||
    listing.models.any((o) => o.matches(settings));

/// Whether a model picker offers [fallback], the workspace default, as a
/// choice: not when the server just refused it ([refused]: choosing it
/// would be refused again), nor when [listing], the model list read in
/// full, does not have it. A null [listing] (not read) cannot tell.
bool workspaceDefaultOffered(
  RunModelListing? listing,
  RunSettings? fallback, {
  required bool refused,
}) =>
    !refused &&
    (fallback == null || listing == null || listingMayRun(listing, fallback));

/// [settings] when the workspace can still run them as far as its model list
/// tells ([listingMayRun]), else null. A list that cannot be read keeps
/// them: the server answers for them then.
Future<RunSettings?> runnableRunSettings(
  WidgetRef ref,
  String workspaceId,
  RunSettings? settings,
) async {
  if (settings == null) {
    return null;
  }
  try {
    final listing = await readRunModelListing(ref, workspaceId);
    return listingMayRun(listing, settings) ? settings : null;
  } on Object {
    return settings;
  }
}

/// The listed model [settings] names, or null when the lane does not list it
/// (any more).
RunModelOption? runModelOptionFor(
  List<RunModelOption> options,
  RunSettings settings,
) => options.firstWhereOrNull((o) => o.matches(settings));

/// What a chip or row shows for [settings]: the model's display name and the
/// label of its effort, each falling back to the raw id when the model is not
/// listed.
({String model, String? effort}) runSettingsLabels(
  RunSettings settings,
  List<RunModelOption>? options,
) {
  final option = options == null ? null : runModelOptionFor(options, settings);
  final effort = settings.effort;
  return (
    model: option?.name ?? settings.modelId,
    effort: effort == null
        ? null
        : option?.effortLevels.firstWhereOrNull((l) => l.id == effort)?.label ??
              effort,
  );
}

/// [settings] as one line, `model · effort` (or just the model when it has
/// no effort), or null when there are no settings.
String? runSettingsLine(RunSettings? settings, List<RunModelOption>? options) {
  if (settings == null) {
    return null;
  }
  final labels = runSettingsLabels(settings, options);
  final effort = labels.effort;
  return effort == null ? labels.model : '${labels.model} · $effort';
}
