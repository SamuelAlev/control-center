import 'dart:async';

import 'package:cc_data/cc_data.dart' show EnvironmentLogLine;
import 'package:control_center/di/providers.dart';
import 'package:control_center/features/environments/providers/environment_providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'environment_test_support.dart';

void main() {
  test('a replayed tail is not shown twice', () async {
    final repository = FakeEnvironmentRepository()
      ..logLines = const [
        (line: 'one', seq: 1),
        (line: 'two', seq: 2),
        // A reconnect replays from the tail.
        (line: 'two', seq: 2),
        (line: 'three', seq: 3),
        (line: 'unnumbered', seq: null),
      ];
    final container = ProviderContainer(
      overrides: [environmentRepositoryProvider.overrideWithValue(repository)],
    );
    addTearDown(container.dispose);
    const key = (workspaceId: kWorkspace, spaceId: kSpace, target: 'stack');
    final subscription = container.listen(
      environmentLogLinesProvider(key),
      (_, _) {},
    );
    addTearDown(subscription.close);
    for (var i = 0; i < 10; i++) {
      await Future<void>.delayed(Duration.zero);
    }
    expect(subscription.read().value, ['one', 'two', 'three', 'unnumbered']);
    expect(repository.calls, ['watchLogs:stack']);
  });

  test('a burst of lines is shown once, capped, not once per line', () async {
    const total = kEnvironmentLogLines + 1000;
    final repository = FakeEnvironmentRepository()
      ..logLines = [for (var i = 1; i <= total; i++) (line: 'l$i', seq: i)];
    final container = ProviderContainer(
      overrides: [environmentRepositoryProvider.overrideWithValue(repository)],
    );
    addTearDown(container.dispose);
    const key = (workspaceId: kWorkspace, spaceId: kSpace, target: 'stack');
    var emissions = 0;
    final subscription = container.listen(
      environmentLogLinesProvider(key),
      (_, _) => emissions++,
    );
    addTearDown(subscription.close);
    for (var i = 0; i < 20; i++) {
      await Future<void>.delayed(Duration.zero);
    }
    final lines = subscription.read().value!;
    expect(lines, hasLength(kEnvironmentLogLines));
    expect(lines.first, 'l${total - kEnvironmentLogLines + 1}');
    expect(lines.last, 'l$total');
    expect(emissions, lessThan(50));
  });

  test('a hidden tab holds the server back and catches up in one go', () async {
    final upstream = StreamController<EnvironmentLogLine>();
    addTearDown(upstream.close);
    final repository = _LiveLogRepository(upstream.stream);
    final container = ProviderContainer(
      overrides: [environmentRepositoryProvider.overrideWithValue(repository)],
    );
    addTearDown(container.dispose);
    const key = (workspaceId: kWorkspace, spaceId: kSpace, target: 'stack');
    var emissions = 0;
    final subscription = container.listen(
      environmentLogLinesProvider(key),
      (_, _) => emissions++,
    );
    addTearDown(subscription.close);
    await Future<void>.delayed(Duration.zero);

    subscription.pause();
    for (var i = 1; i <= 100; i++) {
      upstream.add((line: 'l$i', seq: i));
      await Future<void>.delayed(Duration.zero);
    }
    expect(upstream.isPaused, isTrue);

    emissions = 0;
    subscription.resume();
    for (var i = 0; i < 10; i++) {
      await Future<void>.delayed(Duration.zero);
    }
    expect(upstream.isPaused, isFalse);
    expect(emissions, lessThanOrEqualTo(2));
    expect(subscription.read().value?.last, 'l100');
  });
}

/// Streams log lines from [_lines] as they are pushed, like a live tail.
class _LiveLogRepository extends FakeEnvironmentRepository {
  _LiveLogRepository(this._lines);

  final Stream<EnvironmentLogLine> _lines;

  @override
  Stream<EnvironmentLogLine> watchLogs(
    String workspaceId,
    String spaceId, {
    required String target,
    int? tail,
  }) => _lines;
}
