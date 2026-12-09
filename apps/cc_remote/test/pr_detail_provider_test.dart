@TestOn('browser')
library;

import 'package:cc_data/cc_data.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pull_request.dart';
import 'package:cc_domain/features/pr_review/domain/usecases/classify_pr_inbox_use_case.dart';
import 'package:cc_remote/pr_providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

/// Counts the per-PR live subscriptions the detail provider opens.
class _CountingRepository implements RpcPrReviewRepository {
  int watches = 0;

  @override
  Stream<PullRequest?> watchPullRequest(int prNumber) {
    watches++;
    return const Stream.empty();
  }

  @override
  Object? noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

/// Stands in for the workspace's open-PR snapshot stream: each [emit] is a
/// new snapshot, as the server's poller produces them.
class _Snapshots extends Notifier<int> {
  @override
  int build() => 0;

  void emit() => state++;
}

final _snapshotsProvider = NotifierProvider<_Snapshots, int>(_Snapshots.new);

void main() {
  test('new workspace PR snapshots do not re-subscribe an open PR', () async {
    const coords = (repoId: 'repo-1', number: 7);
    final repository = _CountingRepository();
    final container = ProviderContainer(
      overrides: [
        prReviewRepositoryProvider(coords).overrideWithValue(repository),
        flatOpenPrsProvider.overrideWith((ref) {
          ref.watch(_snapshotsProvider);
          // A fresh list per snapshot, as the wire decoder produces: a
          // canonical const list would compare equal and notify no one.
          return AsyncData(List<PrInboxItem>.empty(growable: true));
        }),
      ],
    );
    addTearDown(container.dispose);
    final sub = container.listen(prDetailProvider(coords), (_, _) {});
    addTearDown(sub.close);
    await container.pump();
    expect(repository.watches, 1);

    for (var i = 0; i < 3; i++) {
      container.read(_snapshotsProvider.notifier).emit();
      await container.pump();
    }
    expect(repository.watches, 1);
  });
}
