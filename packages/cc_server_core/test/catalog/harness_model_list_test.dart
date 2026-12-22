import 'dart:async';

import 'package:cc_harness/provider.dart';
import 'package:cc_harness_runtime/cc_harness_runtime.dart'
    show HarnessProviderFactory;
import 'package:cc_server_core/src/catalog/harness_model_list.dart';
import 'package:test/test.dart';

void main() {
  late _Store inner;
  late ObservedProviderCredentialStore store;
  late CachedHarnessModels models;

  setUp(() {
    inner = _Store();
    store = ObservedProviderCredentialStore(inner);
    models = CachedHarnessModels(
      credentials: store,
      factory: const HarnessProviderFactory(),
    );
  });

  test('a listing is remembered until the credentials change', () async {
    await models.listing();
    final asked = inner.reads;
    expect(asked, greaterThan(0));
    await models.listing();
    expect(inner.reads, asked, reason: 'remembered');

    await store.save(_credential);
    await models.listing();
    expect(inner.reads, 2 * asked, reason: 'a save drops it');

    await store.remove('openai');
    await models.listing();
    expect(inner.reads, 3 * asked, reason: 'a removal drops it');
  });

  test('a failed save still drops the listing', () async {
    await models.listing();
    final asked = inner.reads;
    inner.failWrites = true;
    await expectLater(store.save(_credential), throwsStateError);
    await models.listing();
    expect(inner.reads, 2 * asked);
  });

  test('fresh asks every provider again', () async {
    await models.listing();
    final asked = inner.reads;
    await models.listing(fresh: true);
    expect(inner.reads, 2 * asked);
  });

  test('a listing under way when the credentials change is neither joined '
      'nor remembered', () async {
    var now = DateTime.utc(2026);
    models = CachedHarnessModels(
      credentials: store,
      factory: const HarnessProviderFactory(),
      clock: () => now,
    );
    final gate = Completer<void>();
    inner.gate = gate.future;
    final stale = models.listing();
    await Future<void>.delayed(Duration.zero);
    await store.save(_credential);
    inner.gate = null;
    final fresh = models.listing();
    expect(identical(stale, fresh), isFalse);
    await fresh;
    // The stale listing ends later; had it stored, its time would keep the
    // listing past the fresh one's minute.
    now = now.add(const Duration(seconds: 50));
    gate.complete();
    await stale;
    now = now.add(const Duration(seconds: 20));
    final before = inner.reads;
    await models.listing();
    expect(inner.reads, greaterThan(before));
  });

  test('custom providers are listed from the wrapped store', () async {
    expect(await store.customProviders(), isEmpty);
    inner.custom.add(_credential);
    expect(await store.customProviders(), [_credential]);
  });
}

const _credential = ProviderCredential(
  providerId: 'openai',
  method: HarnessAuthMethod.apiKey,
  apiKey: 'sk-test',
);

/// No credential for any provider; counts reads, can hold them at [gate].
class _Store implements ProviderCredentialStore, CustomProviderLister {
  int reads = 0;
  bool failWrites = false;
  Future<void>? gate;
  final List<ProviderCredential> custom = [];

  @override
  Future<ProviderCredential?> activeCredential(String providerId) async {
    reads++;
    final wait = gate;
    if (wait != null) {
      await wait;
    }
    return null;
  }

  @override
  Future<List<ProviderCredential>> credentialsFor(String providerId) async =>
      const [];

  @override
  Future<void> save(ProviderCredential credential) async {
    if (failWrites) {
      throw StateError('read-only');
    }
  }

  @override
  Future<void> remove(
    String providerId, {
    String? accountLabel,
    String? credentialId,
  }) async {}

  @override
  Future<List<ProviderCredential>> customProviders() async => custom;
}
