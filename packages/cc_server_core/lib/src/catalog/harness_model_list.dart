import 'package:cc_harness/provider.dart';
import 'package:cc_harness_runtime/cc_harness_runtime.dart'
    show HarnessProviderFactory;
import 'package:cc_infra/cc_infra.dart' show HarnessLaneListing;
import 'package:cc_server_core/src/harness_model_override_cache.dart';

/// Every model of the built-in harness's connected providers (or of
/// [providerId] alone): each provider's own live list, with the stored
/// per-model overrides winning field by field, plus the models registered by
/// hand on a provider that cannot list its own. Ids are qualified
/// (`<providerId>/<modelId>`).
///
/// A provider with no credential contributes nothing; one whose endpoint
/// does not answer contributes only its hand-registered models.
Future<List<HarnessModelInfo>> listHarnessModels({
  required ProviderCredentialStore credentials,
  required HarnessProviderFactory factory,
  ProviderCredentialRefresher? refresher,
  String? providerId,
}) async => [
  for (final id in await _providerIds(credentials, providerId))
    ...(await _providerModels(
      credentials: credentials,
      factory: factory,
      refresher: refresher,
      providerId: id,
    )).models,
];

/// [listHarnessModels] for the runs' model list, which every spawn, goal
/// check and short task asks: remembered for [ttl], and a provider whose
/// endpoint does not answer keeps the models it last listed, so a blip
/// refuses no run that named one of them. A change to the credentials
/// ([ObservedProviderCredentialStore]) drops what is remembered.
class CachedHarnessModels {
  /// Creates the lister. Over an [ObservedProviderCredentialStore], every
  /// change to it [invalidate]s the listing.
  CachedHarnessModels({
    required this._credentials,
    required this._factory,
    this._refresher,
    this.ttl = const Duration(minutes: 1),
    DateTime Function()? clock,
  }) : _clock = clock ?? DateTime.now {
    final credentials = _credentials;
    if (credentials is ObservedProviderCredentialStore) {
      credentials.addListener(invalidate);
    }
  }

  final ProviderCredentialStore _credentials;
  final HarnessProviderFactory _factory;
  final ProviderCredentialRefresher? _refresher;
  final DateTime Function() _clock;

  /// How long one listing is reused.
  final Duration ttl;

  final Map<String, List<HarnessModelInfo>> _lastLive = {};
  HarnessLaneListing? _cached;
  DateTime? _cachedAt;
  Future<HarnessLaneListing>? _inFlight;

  /// Moves on [invalidate]: a listing that started before it stores
  /// nothing and is not joined.
  int _generation = 0;

  /// Every model of the connected providers.
  Future<List<HarnessModelInfo>> call() async => (await listing()).models;

  /// Every model of the connected providers, and whether one of them did
  /// not answer with nothing of it remembered (the runs' model list tells
  /// that from "nothing connected"). [fresh] asks every provider now.
  Future<HarnessLaneListing> listing({bool fresh = false}) {
    if (fresh) {
      invalidate();
    }
    final at = _cachedAt;
    final cached = _cached;
    if (cached != null && at != null && _clock().difference(at) < ttl) {
      return Future.value(cached);
    }
    final generation = _generation;
    final inFlight = _inFlight;
    if (inFlight != null) {
      return inFlight;
    }
    final next = _list(generation);
    _inFlight = next;
    return next.whenComplete(() {
      if (identical(_inFlight, next)) {
        _inFlight = null;
      }
    });
  }

  /// Forgets the remembered listing (a provider connected, removed or
  /// edited); one under way is not joined and stores nothing.
  void invalidate() {
    _generation++;
    _cached = null;
    _cachedAt = null;
    _inFlight = null;
  }

  Future<HarnessLaneListing> _list(int generation) async {
    final out = <HarnessModelInfo>[];
    var unanswered = false;
    for (final id in await _providerIds(_credentials, null)) {
      final listed = await _providerModels(
        credentials: _credentials,
        factory: _factory,
        refresher: _refresher,
        providerId: id,
      );
      if (listed.connected && !listed.live) {
        final remembered = _lastLive[id];
        unanswered = unanswered || remembered == null;
        out.addAll(remembered ?? listed.models);
        continue;
      }
      if (listed.connected) {
        _lastLive[id] = listed.models;
      } else {
        _lastLive.remove(id);
      }
      out.addAll(listed.models);
    }
    final listing = (
      models: List<HarnessModelInfo>.unmodifiable(out),
      unanswered: unanswered,
    );
    if (generation == _generation) {
      _cached = listing;
      _cachedAt = _clock();
    }
    return listing;
  }
}

/// A [ProviderCredentialStore] that tells its listeners after every save
/// and removal ([CachedHarnessModels] drops its listing): connecting,
/// removing or editing a provider, an OAuth sign-in, a custom provider and
/// a model registered by hand all write through here. Custom providers are
/// listed from the store it wraps.
class ObservedProviderCredentialStore
    implements ProviderCredentialStore, CustomProviderLister {
  /// Wraps [_inner].
  ObservedProviderCredentialStore(this._inner);

  final ProviderCredentialStore _inner;
  final List<void Function()> _listeners = [];

  /// Calls [listener] after every change.
  void addListener(void Function() listener) => _listeners.add(listener);

  void _changed() {
    for (final listener in List.of(_listeners)) {
      listener();
    }
  }

  @override
  Future<ProviderCredential?> activeCredential(String providerId) =>
      _inner.activeCredential(providerId);

  @override
  Future<List<ProviderCredential>> credentialsFor(String providerId) =>
      _inner.credentialsFor(providerId);

  @override
  Future<void> save(ProviderCredential credential) async {
    try {
      await _inner.save(credential);
    } finally {
      _changed();
    }
  }

  @override
  Future<void> remove(
    String providerId, {
    String? accountLabel,
    String? credentialId,
  }) async {
    try {
      await _inner.remove(
        providerId,
        accountLabel: accountLabel,
        credentialId: credentialId,
      );
    } finally {
      _changed();
    }
  }

  @override
  Future<List<ProviderCredential>> customProviders() async {
    final inner = _inner;
    return inner is CustomProviderLister
        ? (inner as CustomProviderLister).customProviders()
        : const [];
  }
}

Future<List<String>> _providerIds(
  ProviderCredentialStore credentials,
  String? providerId,
) async => providerId != null
    ? [providerId]
    : [
        ...harnessSupportedProviderIds,
        if (credentials is CustomProviderLister)
          for (final def
              in await (credentials as CustomProviderLister).customProviders())
            def.providerId,
      ];

/// One provider's models: `connected` when it has a credential, `live` when
/// its endpoint answered.
Future<({List<HarnessModelInfo> models, bool connected, bool live})>
_providerModels({
  required ProviderCredentialStore credentials,
  required HarnessProviderFactory factory,
  required ProviderCredentialRefresher? refresher,
  required String providerId,
}) async {
  final id = providerId;
  var cred = await credentials.activeCredential(id);
  if (cred == null) {
    return (models: const <HarnessModelInfo>[], connected: false, live: false);
  }
  if (cred.method == HarnessAuthMethod.oauth && refresher != null) {
    cred = await refresher.refreshIfNeeded(cred);
  }
  final overrides = await HarnessModelOverrideCache.load(credentials, id);
  final models = <HarnessModelInfo>[];
  final reported = <String>{};
  var live = false;
  try {
    final provider = factory.create(
      providerId: id,
      credential: cred,
      // No model info: false keeps the pre-pass plain-string turn.
      supportsImageInput: false,
    );
    for (final m in await provider.listModels()) {
      reported.add(m.id);
      final ov = overrides[m.id];
      models.add(
        HarnessModelInfo(
          id: '$id/${m.id}',
          providerId: id,
          displayName: m.displayName,
          inputCostPerMTokens: m.inputCostPerMTokens,
          outputCostPerMTokens: m.outputCostPerMTokens,
          contextWindow: ov?.contextWindow ?? m.contextWindow,
          maxOutputTokens: ov?.maxOutputTokens,
          inputModalities: ov?.inputModalities ?? const [],
          outputModalities: ov?.outputModalities ?? const [],
          hasOverride: ov != null,
        ),
      );
    }
    live = true;
  } on Object {
    // Endpoint unreachable: this provider contributes no live models until
    // it answers again ("Sync now" retries). Manual models below are still
    // listed: they are the whole point of registering a model by hand on an
    // endpoint that cannot enumerate its own.
  }
  for (final entry in overrides.entries) {
    if (!entry.value.manual || reported.contains(entry.key)) {
      continue;
    }
    final ov = entry.value;
    models.add(
      HarnessModelInfo(
        id: '$id/${entry.key}',
        providerId: id,
        contextWindow: ov.contextWindow,
        maxOutputTokens: ov.maxOutputTokens,
        inputModalities: ov.inputModalities,
        outputModalities: ov.outputModalities,
        hasOverride: true,
        manual: true,
      ),
    );
  }
  return (models: models, connected: true, live: live);
}
