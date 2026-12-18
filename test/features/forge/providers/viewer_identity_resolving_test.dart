import 'dart:async';

import 'package:cc_domain/core/domain/value_objects/forge_connection.dart';
import 'package:control_center/features/forge/providers/forge_providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

/// Stands in for a dependency of the connection read (the active workspace):
/// changing it reloads the read, as a workspace switch does.
final _dependency = NotifierProvider<_Dependency, int>(_Dependency.new);

class _Dependency extends Notifier<int> {
  @override
  int build() => 0;

  void bump() => state++;
}

void main() {
  /// A container whose connection read answers with whatever [next] holds at
  /// the time of each read.
  ProviderContainer containerReading(
    Future<List<ForgeConnection>> Function() next,
  ) {
    final container = ProviderContainer.test(
      retry: (_, _) => null,
      overrides: [
        forgeConnectionsProvider.overrideWith((ref) {
          ref.watch(_dependency);
          return next();
        }),
      ],
    );
    // Kept alive, as the inbox keeps it while it is on screen.
    container.listen(viewerIdentityResolvingProvider, (_, _) {});
    return container;
  }

  test('the first read is resolving until it answers', () async {
    final pending = Completer<List<ForgeConnection>>();
    final container = containerReading(() => pending.future);

    expect(container.read(viewerIdentityResolvingProvider), isTrue);

    pending.complete(const []);
    await container.read(forgeConnectionsProvider.future);

    expect(container.read(viewerIdentityResolvingProvider), isFalse);
  });

  test('a first read that fails is an answer, not a pending one', () async {
    final container = containerReading(
      () => Future.error(StateError('host unreachable')),
    );

    await expectLater(
      container.read(forgeConnectionsProvider.future),
      throwsStateError,
    );

    expect(container.read(forgeConnectionsProvider).hasError, isTrue);
    expect(container.read(viewerIdentityResolvingProvider), isFalse);
  });

  test('a re-read for another workspace is resolving again', () async {
    var next = Future.value(const <ForgeConnection>[]);
    final container = containerReading(() => next);
    await container.read(forgeConnectionsProvider.future);
    expect(container.read(viewerIdentityResolvingProvider), isFalse);

    final pending = Completer<List<ForgeConnection>>();
    next = pending.future;
    container.read(_dependency.notifier).bump();

    expect(container.read(forgeConnectionsProvider).isReloading, isTrue);
    expect(container.read(viewerIdentityResolvingProvider), isTrue);

    pending.complete(const []);
    await container.read(forgeConnectionsProvider.future);
    expect(container.read(viewerIdentityResolvingProvider), isFalse);
  });

  // The periodic retry of a settled answer must not flicker a spinner over
  // the explanation it is retrying for.
  test('the periodic re-read of a settled answer is not resolving', () async {
    var next = Future.value(const <ForgeConnection>[]);
    final container = containerReading(() => next);
    await container.read(forgeConnectionsProvider.future);

    final pending = Completer<List<ForgeConnection>>();
    next = pending.future;
    container.invalidate(forgeConnectionsProvider);

    expect(container.read(forgeConnectionsProvider).isRefreshing, isTrue);
    expect(container.read(viewerIdentityResolvingProvider), isFalse);

    pending.complete(const []);
    await container.read(forgeConnectionsProvider.future);
  });
}
