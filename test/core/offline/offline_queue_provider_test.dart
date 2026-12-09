import 'dart:async';

import 'package:control_center/core/offline/offline_mutation_queue.dart';
import 'package:control_center/core/offline/offline_queue_provider.dart';
import 'package:control_center/core/providers/rpc_client_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../helpers/fake_rpc_client.dart';

class _MemStore implements OfflineQueueStore {
  @override
  String? load() => null;
  @override
  Future<void> save(String? json) async {}
}

/// A queue whose flush stays in flight until the test releases it.
class _HeldQueue extends OfflineMutationQueue {
  _HeldQueue(this.release) : super(store: _MemStore(), scope: null);

  final Future<int> release;

  @override
  Future<int> flush(Future<void> Function(QueuedMutation) apply) => release;
}

void main() {
  test('a drain still in flight when the session container is disposed '
      'finishes without touching the disposed notifier', () async {
    final release = Completer<int>();
    final container = ProviderContainer(
      overrides: [
        rpcClientProvider.overrideWithValue(FakeRpcHost().client()),
        offlineMutationQueueProvider.overrideWithValue(
          _HeldQueue(release.future),
        ),
      ],
    );
    container.read(offlineQueueControllerProvider);
    final drain = container
        .read(offlineQueueControllerProvider.notifier)
        .drainNow();

    container.dispose();
    release.complete(0);

    await expectLater(drain, completes);
  });
}
