import 'package:cc_domain/cc_domain.dart' show RpcErrorCodes;
import 'package:cc_rpc/cc_rpc.dart' show RemoteRpcException;
import 'package:control_center/core/providers/rpc_client_provider.dart';
import 'package:control_center/features/messaging/providers/repo_content_search_provider.dart';
import 'package:control_center/features/pr_review/providers/pr_worktree_follow_provider.dart';
import 'package:control_center/features/pr_review/providers/pr_worktree_search_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../helpers/fake_rpc_client.dart';

const PrWorktreeFollowKey _key = (
  workspaceId: 'ws-1',
  spaceId: 'sp-1',
  repoId: 'repo-1',
);

const WorktreeContentSearchArgs _query = (
  workspaceId: 'ws-1',
  spaceId: 'sp-1',
  repoId: 'repo-1',
  query: 'needle',
  options: ContentSearchOptions(),
  wholeRepo: true,
  pathsKey: '',
);

void main() {
  /// A container whose `worktree.syncToPrHead` is answered by [sync] and whose
  /// searches are counted in [searches].
  ProviderContainer containerFor(
    Map<String, dynamic> Function() sync, {
    List<Map<String, dynamic>>? calls,
    List<String>? searches,
  }) {
    final host = FakeRpcHost()
      ..onCall = (op, args) {
        if (op == 'worktree.searchContent') {
          searches?.add(args['query'] as String);
          return {'hits': const <Object>[]};
        }
        expect(op, 'worktree.syncToPrHead');
        calls?.add(args);
        return sync();
      };
    final rpc = host.client();
    final container = ProviderContainer(
      overrides: [rpcClientProvider.overrideWithValue(rpc)],
    );
    addTearDown(() async {
      container.dispose();
      await rpc.close();
    });
    // Held open, as the diff tab holds it.
    container.listen(prWorktreeFollowProvider(_key), (_, _) {});
    return container;
  }

  test('pulls once per head, on the worktree it was given', () async {
    final calls = <Map<String, dynamic>>[];
    final container = containerFor(
      () => {'ok': true, 'synced': true},
      calls: calls,
    );
    final follower = container.read(prWorktreeFollowProvider(_key).notifier);

    await follower.follow('sha-1');
    await follower.follow('sha-1');
    expect(calls, hasLength(1));
    expect(calls.single, {
      'workspace_id': 'ws-1',
      'space_id': 'sp-1',
      'repo_id': 'repo-1',
    });
    expect(
      container.read(prWorktreeFollowProvider(_key)).outcome,
      PrWorktreeFollowOutcome.current,
    );

    await follower.follow('sha-2');
    expect(calls, hasLength(2));
  });

  test('an unknown head is not pulled', () async {
    final calls = <Map<String, dynamic>>[];
    final container = containerFor(
      () => {'ok': true, 'synced': true},
      calls: calls,
    );
    await container.read(prWorktreeFollowProvider(_key).notifier).follow('');
    expect(calls, isEmpty);
  });

  test('a tree that moved runs open searches again', () async {
    final searches = <String>[];
    var answer = <String, dynamic>{
      'ok': true,
      'synced': false,
      'upToDate': true,
    };
    final container = containerFor(() => answer, searches: searches);
    container.listen(prWorktreeSearchProvider(_query), (_, _) {});
    await container.read(prWorktreeSearchProvider(_query).future);
    expect(searches, ['needle']);
    final follower = container.read(prWorktreeFollowProvider(_key).notifier);

    // Already at the head: the results on screen are the head's.
    await follower.follow('sha-1');
    await container.read(prWorktreeSearchProvider(_query).future);
    expect(searches, ['needle']);
    expect(
      container.read(prWorktreeFollowProvider(_key)).outcome,
      PrWorktreeFollowOutcome.current,
    );

    answer = {'ok': true, 'synced': true};
    await follower.follow('sha-2');
    await container.read(prWorktreeSearchProvider(_query).future);
    expect(searches, ['needle', 'needle']);
  });

  test('uncommitted edits end as dirty', () async {
    final container = containerFor(
      () => {'ok': true, 'synced': false, 'dirty': true},
    );
    await container
        .read(prWorktreeFollowProvider(_key).notifier)
        .follow('sha-1');
    final state = container.read(prWorktreeFollowProvider(_key));
    expect(state.outcome, PrWorktreeFollowOutcome.dirty);
    expect(state.syncing, isFalse);
  });

  test('a refused or failed pull ends as failed and never throws', () async {
    var refuse = true;
    final container = containerFor(() {
      if (refuse) {
        throw RemoteRpcException(
          RpcErrorCodes.unauthorized,
          'Sign in to GitHub to continue.',
          {'kind': 'needs_sign_in', 'lane': 'github'},
        );
      }
      return {'ok': false, 'error': 'no worktree'};
    });
    final follower = container.read(prWorktreeFollowProvider(_key).notifier);

    await follower.follow('sha-1');
    expect(
      container.read(prWorktreeFollowProvider(_key)).outcome,
      PrWorktreeFollowOutcome.failed,
    );

    refuse = false;
    await follower.follow('sha-2');
    expect(
      container.read(prWorktreeFollowProvider(_key)).outcome,
      PrWorktreeFollowOutcome.failed,
    );
  });
}
