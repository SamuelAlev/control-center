import 'package:cc_data/src/wire_decode.dart';
import 'package:cc_domain/features/settings/domain/entities/acp_model.dart';
import 'package:cc_domain/features/settings/domain/entities/run_model_option.dart';
import 'package:cc_domain/features/settings/domain/repositories/run_models_repository.dart';
import 'package:cc_rpc/cc_rpc.dart';

/// Decodes one `runModels.list` entry. Throws on an entry the client cannot
/// read (no adapter or model id), which `decodeRows` drops.
RunModelOption runModelOptionFromWire(Map<String, dynamic> w) {
  final levels = [
    for (final raw in (w['effort_levels'] as List?) ?? const [])
      if (raw is Map && raw['id'] is String && (raw['id'] as String).isNotEmpty)
        ThinkingLevel(
          id: raw['id'] as String,
          label: raw['label'] as String? ?? raw['id'] as String,
        ),
  ];
  final fallback = w['default_effort'];
  final modelId = w['model_id'] as String;
  final adapterId = w['adapter_id'] as String;
  return RunModelOption(
    adapterId: adapterId,
    adapterName: w['adapter_name'] as String? ?? adapterId,
    modelId: modelId,
    name: w['name'] as String? ?? modelId,
    effortLevels: levels,
    // A default the model does not list reads as none rather than dropping
    // the model.
    defaultEffort: fallback is String && levels.any((l) => l.id == fallback)
        ? fallback
        : null,
    contextWindow: switch (w['context_window']) {
      final num window when window > 0 => window.toInt(),
      _ => null,
    },
  );
}

/// A [RunModelsRepository] over the `runModels.list` op: the models the
/// composer's model dialog, the Agent node and Settings → Models offer.
///
/// The list is the caller's: the server takes the person from the
/// connection, so a lane that needs their own sign-in lists only when they
/// have one.
class RpcRunModelsRepository implements RunModelsRepository {
  /// Creates an [RpcRunModelsRepository] over [_client].
  RpcRunModelsRepository(this._client);

  final RemoteRpcClient _client;

  /// The listed models, read without bypassing the server's caches; throws
  /// [RunModelListFailedException] when none is listed because a lane's list
  /// could not be read ([listing]).
  @override
  Future<List<RunModelOption>> list({required String workspaceId}) async =>
      modelsOf(await listing(workspaceId: workspaceId, refresh: false));

  /// `runModels.list` in full: the models, and the lanes whose list could not
  /// be read now (`failed_lanes`, `[{adapter_id, adapter_name}]`, kept as
  /// id → name). An empty list with no failed lane means no model can run; a
  /// failed lane makes the answer unknown for that lane.
  ///
  /// [refresh] asks the server to read every lane now instead of answering
  /// from its caches: after something changed what can run (a provider
  /// connected, a CLI installed) or when a person asks to check again.
  /// Ordinary reads pass false.
  ///
  /// Throws [FormatException] when the answer lacks either list.
  Future<RunModelListing> listing({
    required String workspaceId,
    required bool refresh,
  }) async {
    final data = await _client.call('runModels.list', {
      'workspace_id': workspaceId,
      'refresh': refresh,
    });
    final models = data['models'];
    final failed = data['failed_lanes'];
    if (models is! List || failed is! List) {
      throw const FormatException(
        'runModels.list answered without models or failed_lanes',
      );
    }
    return (
      models: decodeRows(
        [
          for (final row in models)
            if (row is Map) row.cast<String, dynamic>(),
        ],
        runModelOptionFromWire,
        what: 'run model',
      ),
      failedLanes: {
        for (final lane in failed)
          if (lane case {'adapter_id': final String id} when id.isNotEmpty)
            id: switch (lane['adapter_name']) {
              final String name when name.isNotEmpty => name,
              _ => id,
            },
      },
    );
  }
}

/// What `runModels.list` answered: the models, lane by lane, and the lanes
/// whose list could not be read (adapter id → display name, the id when the
/// server named none).
typedef RunModelListing = ({
  List<RunModelOption> models,
  Map<String, String> failedLanes,
});

/// [listing]'s models, or [RunModelListFailedException] when it lists none
/// because a lane failed: "no model can run" is said only of a complete
/// empty answer.
List<RunModelOption> modelsOf(RunModelListing listing) {
  if (listing.models.isEmpty && listing.failedLanes.isNotEmpty) {
    throw RunModelListFailedException(listing.failedLanes.keys.toSet());
  }
  return listing.models;
}

/// The model list is empty only because the lanes in [failedLanes] could not
/// be listed: whether anything can run is unknown.
class RunModelListFailedException implements Exception {
  /// Creates a [RunModelListFailedException].
  const RunModelListFailedException(this.failedLanes);

  /// The lanes whose list failed.
  final Set<String> failedLanes;

  @override
  String toString() =>
      'RunModelListFailedException: no model list could be read '
      '(${failedLanes.join(', ')})';
}

/// Whether a client's next `runModels.list` of a workspace asks the server to
/// read the lanes anew (`refresh: true`) rather than take its cached answer.
///
/// A client asks for a fresh list after something changed what can run (a
/// provider connected or removed, a Claude account signed in or out), when
/// a person asks to check again, and when the app comes back to the
/// foreground while the last answer was incomplete ([ask]). Only the
/// workspace the person is in is asked: the server's caches are server-wide,
/// so one forced read refreshes them for every workspace, and one forced
/// read per workspace would only stack probes the server's floor answers
/// from caches the first one has not refreshed yet. Every other workspace's
/// read waits for a forced read in flight and then takes the cached answer
/// it left. The list is often read later than the request (a screen that
/// watches it opens again), so the request is kept until that workspace's
/// read answers it: [pending] says whether a read should bypass the caches,
/// and only a read that went through marks it [served], so a failed read
/// asks again.
class RunModelsFreshReads {
  var _requests = 0;
  final _asked = <String, int>{};
  final _served = <String, int>{};

  /// The forced read on its way, settled either way; null when none is.
  Future<void>? _forced;

  /// Asks [workspaceId]'s next read to bypass the server's caches.
  void ask(String workspaceId) => _asked[workspaceId] = ++_requests;

  /// Whether a forced read is on its way now.
  bool get forcing => _forced != null;

  /// The request a read of [workspaceId] now answers, or null when nothing
  /// was asked since its last fresh read (an ordinary read).
  int? pending(String workspaceId) {
    final asked = _asked[workspaceId];
    return asked != null && (_served[workspaceId] ?? 0) < asked ? asked : null;
  }

  /// Records that a read of [workspaceId] answered [request].
  void served(String workspaceId, int request) {
    if ((_served[workspaceId] ?? 0) < request) {
      _served[workspaceId] = request;
    }
  }

  /// Reads [workspaceId]'s list through [repository], fresh when a request
  /// is [pending]. An ordinary read waits for a forced read in flight first;
  /// while one is asked but not yet started (every listing is read again at
  /// once, in no set order) it gives it a turn to start.
  Future<RunModelListing> read(
    RpcRunModelsRepository repository,
    String workspaceId,
  ) async {
    final request = pending(workspaceId);
    if (request == null) {
      if (_forced == null && _asked.keys.any((w) => pending(w) != null)) {
        await Future<void>.delayed(Duration.zero);
      }
      final forced = _forced;
      if (forced != null) {
        await forced;
      }
      return repository.listing(workspaceId: workspaceId, refresh: false);
    }
    final listing = repository.listing(workspaceId: workspaceId, refresh: true);
    final settled = listing.then<void>((_) {}, onError: (Object _) {});
    _forced = settled;
    try {
      final answer = await listing;
      served(workspaceId, request);
      return answer;
    } finally {
      if (identical(_forced, settled)) {
        _forced = null;
      }
    }
  }
}
