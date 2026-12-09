import 'dart:async';

import 'package:cc_rpc/cc_rpc.dart';
import 'package:control_center/core/providers/rpc_client_provider.dart';
import 'package:control_center/features/messaging/providers/repo_directory_listing_provider.dart';
import 'package:control_center/features/messaging/providers/repo_file_search_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

/// A channel whose `repo/call`s stay pending until the test answers them, so
/// a page can be held in flight while the provider is rebuilt or disposed.
class _GatedRpcChannel implements RemoteRpcChannelPort {
  final _incoming = StreamController<Map<String, dynamic>>.broadcast();
  final _state = StreamController<RemoteChannelState>.broadcast();

  /// Pending calls, oldest first: the frame id and the call's args.
  final List<({Object? id, Map<String, dynamic> args})> pending = [];

  @override
  Stream<Map<String, dynamic>> get incoming => _incoming.stream;

  @override
  Stream<RemoteChannelState> get state => _state.stream;

  @override
  bool get isOpen => true;

  @override
  Future<void> send(Map<String, dynamic> frame) async {
    if (frame['method'] != 'repo/call') {
      return;
    }
    final params = (frame['params'] as Map).cast<String, dynamic>();
    pending.add((
      id: frame['id'],
      args: (params['args'] as Map?)?.cast<String, dynamic>() ?? const {},
    ));
  }

  /// Answers the pending call at [index] with [data].
  void answer(int index, Map<String, dynamic> data) {
    final call = pending.removeAt(index);
    _incoming.add({
      'jsonrpc': '2.0',
      'id': call.id,
      'result': {'data': data},
    });
  }

  @override
  Future<void> close() async {
    await _incoming.close();
    await _state.close();
  }
}

Map<String, dynamic> _listing(List<String> paths, {required bool hasMore}) => {
  'entries': [
    for (final p in paths) {'relativePath': p, 'isDirectory': false},
  ],
  'has_more': hasMore,
};

Map<String, dynamic> _hits(List<String> paths, {required bool hasMore}) => {
  'hits': [
    for (final p in paths)
      {'relativePath': p, 'rootPath': '/repo', 'score': 1, 'repoId': 'r1'},
  ],
  'has_more': hasMore,
};

/// Lets the client deliver answered frames and the provider settle.
Future<void> _settle() => Future<void>.delayed(Duration.zero);

void main() {
  late _GatedRpcChannel channel;
  late RemoteRpcClient client;
  late ProviderContainer container;

  setUp(() {
    channel = _GatedRpcChannel();
    client = RemoteRpcClient(channel)..start();
    container = ProviderContainer(
      overrides: [rpcClientProvider.overrideWithValue(client)],
      retry: (_, _) => null,
    );
  });

  tearDown(() async {
    container.dispose();
    await channel.close();
  });

  group('RepoDirectoryListingNotifier.loadMore', () {
    const args = (workspaceId: 'ws', repoId: 'r1', path: '', spaceId: 'c1');

    test('a page from before a rebuild does not land on the fresh '
        'listing', () async {
      final provider = repoDirectoryListingProvider(args);
      final sub = container.listen(provider, (_, _) {});
      addTearDown(sub.close);
      await _settle();
      channel.answer(0, _listing(['a.dart'], hasMore: true));
      await container.read(provider.future);

      // A page is in flight when the listing is rebuilt (a checkout, a
      // revalidate, switching to another conversation's worktree and back).
      final paging = container.read(provider.notifier).loadMore();
      await _settle();
      container.invalidate(provider);
      await _settle();
      expect(channel.pending, hasLength(2));

      // The rebuild's first page lands, then the stale page.
      channel.answer(1, _listing(['x.dart'], hasMore: false));
      await container.read(provider.future);
      channel.answer(0, _listing(['b.dart'], hasMore: false));
      await paging;
      await _settle();

      final state = container.read(provider).requireValue;
      expect(state.entries.map((e) => e.relativePath), ['x.dart']);
      expect(state.hasMore, isFalse);
    });
  });

  group('RepoFileSearchNotifier.loadMore', () {
    const args = (workspaceId: 'ws', query: 'needle', spaceId: 'c1');

    test('a page landing after the query is dropped completes '
        'quietly', () async {
      final provider = repoFileSearchProvider(args);
      final sub = container.listen(provider, (_, _) {});
      await _settle();
      channel.answer(0, _hits(['a.dart'], hasMore: true));
      await container.read(provider.future);

      final paging = container.read(provider.notifier).loadMore();
      await _settle();
      // Typing a new query drops this one: the autoDispose provider goes.
      sub.close();
      await _settle();
      expect(container.exists(provider), isFalse);

      channel.answer(0, _hits(['b.dart'], hasMore: false));
      await expectLater(paging, completes);
    });

    test('a page from before a rebuild does not land on the fresh '
        'results', () async {
      final provider = repoFileSearchProvider(args);
      final sub = container.listen(provider, (_, _) {});
      addTearDown(sub.close);
      await _settle();
      channel.answer(0, _hits(['a.dart'], hasMore: true));
      await container.read(provider.future);

      final paging = container.read(provider.notifier).loadMore();
      await _settle();
      container.invalidate(provider);
      await _settle();
      expect(channel.pending, hasLength(2));

      channel.answer(1, _hits(['x.dart'], hasMore: false));
      await container.read(provider.future);
      channel.answer(0, _hits(['b.dart'], hasMore: false));
      await paging;
      await _settle();

      final state = container.read(provider).requireValue;
      expect(state.hits.map((h) => h.hit.relativePath), ['x.dart']);
      expect(state.hasMore, isFalse);
    });
  });
}
