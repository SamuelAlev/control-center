import 'dart:async';

import 'package:cc_data/cc_data.dart' show SpaceEnvironmentsFrame;
import 'package:control_center/di/demo_providers.dart';
import 'package:control_center/di/providers.dart';
import 'package:control_center/features/environments/providers/environment_providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'environment_test_support.dart';

class _IdleFeedRepository extends FakeEnvironmentRepository {
  bool cancelled = false;
  // Closed by the test's tear-down.
  // ignore: close_sinks
  late final feed = StreamController<SpaceEnvironmentsFrame>(
    onCancel: () => cancelled = true,
  );

  @override
  Stream<SpaceEnvironmentsFrame> watch(String workspaceId, String spaceId) =>
      feed.stream;
}

void main() {
  test('leaving a space releases its idle environment watch', () async {
    final repository = _IdleFeedRepository();
    final container = ProviderContainer(
      overrides: [
        environmentRepositoryProvider.overrideWithValue(repository),
        isDemoServerProvider.overrideWithValue(false),
      ],
    );
    addTearDown(container.dispose);
    addTearDown(repository.feed.close);
    const key = (workspaceId: kWorkspace, spaceId: kSpace);

    final listener = container.listen(
      spaceEnvironmentsFeedProvider(key),
      (_, _) {},
    );
    repository.feed.add((environments: const [], canOperate: true));
    await pumpEventQueue();
    expect(listener.read().value?.canOperate, isTrue);

    // The environment says nothing more. The server subscription must go
    // with the last listener, not with an event that never comes.
    listener.close();
    await pumpEventQueue();
    expect(repository.cancelled, isTrue);
  });
}
