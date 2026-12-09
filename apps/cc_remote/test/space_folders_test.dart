@TestOn('browser')
library;

import 'package:cc_domain/cc_domain.dart';
import 'package:cc_domain/features/messaging/domain/entities/space_folder.dart';
import 'package:cc_domain/features/messaging/domain/value_objects/space_sidebar_arrangement.dart';
import 'package:cc_remote/providers.dart';
import 'package:cc_remote/space_folders.dart';
import 'package:cc_rpc/cc_rpc.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

Map<String, dynamic> _folder(
  String id, {
  String workspaceId = 'a',
  List<String> spaceIds = const [],
  SpaceFolderIcon? icon,
  SpaceFolderColor color = SpaceFolderColor.neutral,
}) => SpaceFolderView(
  folder: SpaceFolder(
    id: id,
    workspaceId: workspaceId,
    name: 'Folder $id',
    icon: icon,
    color: color,
    createdByUserId: 'me',
    createdAt: DateTime.utc(2026),
    updatedAt: DateTime.utc(2026, 2),
  ),
  spaceIds: spaceIds,
  canEdit: true,
  canShare: false,
  canDelete: true,
  shared: false,
).toJson();

void main() {
  late _FolderHost host;
  late RemoteRpcClient client;
  late ProviderContainer container;

  setUp(() {
    final (server, clientChannel) = InProcessRpcChannel.pair();
    host = _FolderHost(server);
    client = RemoteRpcClient(clientChannel)..start();
    container = ProviderContainer(
      overrides: [
        rpcClientProvider.overrideWith((ref) => Stream.value(client)),
      ],
    );
    // As in the app, where the shell keeps the connection watched: Riverpod
    // pauses an unlistened provider, so a bare read of `.future` never lands.
    container.listen(rpcClientProvider, (_, _) {});
  });

  tearDown(() async {
    container.dispose();
    await client.close();
  });

  List<SpaceFolderView> folders(String workspaceId) =>
      container.read(spaceFoldersProvider(workspaceId));

  List<String> ids(String workspaceId) =>
      folders(workspaceId).map((view) => view.folder.id).toList();

  /// Both folder providers are auto-disposed; keep [workspaceId] mounted.
  void watch(String workspaceId) =>
      container.listen(spaceFoldersProvider(workspaceId), (_, _) {});

  Future<void> until(bool Function() done) async {
    for (var i = 0; i < 300 && !done(); i++) {
      await Future<void>.delayed(const Duration(milliseconds: 1));
    }
    expect(done(), isTrue, reason: 'the expected server state never arrived');
  }

  Future<void> prefsLoaded() async {
    container.listen(ownServerPrefsProvider, (_, _) {});
    await container.read(ownServerPrefsProvider.future);
  }

  test('decodes each workspace stream and keeps workspaces apart', () async {
    host.folders = {
      'a': [
        _folder('f1', spaceIds: ['s1', 's2']),
        {
          ..._folder('f2'),
          'space_ids': ['s3', 42],
        },
        {..._folder('no-date')}..remove('created_at'),
        {..._folder('blank'), 'name': '   '},
        'not a folder',
      ],
      'b': [
        _folder('b1', workspaceId: 'b', spaceIds: ['b-space']),
      ],
    };
    watch('a');
    watch('b');
    await until(() => ids('a').isNotEmpty && ids('b').isNotEmpty);

    expect(host.watchedWorkspaces, unorderedEquals(['a', 'b']));
    expect(ids('a'), ['f1', 'f2']);
    expect(folders('a').first.spaceIds, ['s1', 's2']);
    expect(folders('a').first.canEdit, isTrue);
    expect(folders('a').first.canShare, isFalse);
    expect(folders('a')[1].spaceIds, ['s3']);
    expect(folders('b').single.folder.workspaceId, 'b');
    expect(folders('b').single.spaceIds, ['b-space']);

    // The server's next snapshot replaces the list; the other workspace keeps
    // its own.
    host.pushFolders('a', [
      _folder('f1', spaceIds: ['s2']),
      _folder('f2', spaceIds: ['s3', 's1']),
    ]);
    await until(() => folders('a')[1].spaceIds.length == 2);
    expect(folders('a').first.spaceIds, ['s2']);
    expect(folders('a')[1].spaceIds, ['s3', 's1']);
    expect(folders('b').single.spaceIds, ['b-space']);
    expect(() => folders('a').add(folders('b').single), throwsUnsupportedError);
    expect(() => folders('a').first.spaceIds.add('x'), throwsUnsupportedError);

    host.pushFolders('a', const []);
    await until(() => folders('a').isEmpty);
    expect(ids('b'), ['b1']);
    expect(host.calls, isEmpty);
  });

  test('orders folders by the arrangement of their own workspace', () async {
    host
      ..folders = {
        'a': [_folder('f1'), _folder('f2'), _folder('f3'), _folder('f4')],
        'b': [_folder('b1', workspaceId: 'b'), _folder('b2', workspaceId: 'b')],
      }
      ..prefs = {
        SpaceSidebarArrangement.preferenceKey('a'): SpaceSidebarArrangement(
          // b2 belongs to b: a's arrangement must not reorder b.
          folderOrder: ['b2', 'f3', 'f1'],
          pinnedFolderIds: {'f4'},
        ).encode(),
      };
    await prefsLoaded();
    watch('a');
    watch('b');
    await until(() => ids('a').length == 4 && ids('b').length == 2);

    // Pinned first, then the person's order, then the rest as served.
    expect(ids('a'), ['f4', 'f3', 'f1', 'f2']);
    expect(ids('b'), ['b1', 'b2']);

    host.pushPrefs({
      SpaceSidebarArrangement.preferenceKey('a'): SpaceSidebarArrangement(
        folderOrder: ['f2'],
      ).encode(),
      SpaceSidebarArrangement.preferenceKey('b'): SpaceSidebarArrangement(
        folderOrder: ['b2'],
      ).encode(),
    });
    await until(() => ids('a').first == 'f2' && ids('b').first == 'b2');
    expect(ids('a'), ['f2', 'f1', 'f3', 'f4']);
    expect(ids('b'), ['b2', 'b1']);

    host.pushPrefs({SpaceSidebarArrangement.preferenceKey('a'): '{invalid'});
    await until(() => ids('a').first == 'f1' && ids('b').first == 'b1');
    expect(ids('a'), ['f1', 'f2', 'f3', 'f4']);
    expect(ids('b'), ['b1', 'b2']);
    expect(host.calls, isEmpty);
  });

  test('each action is one call naming its workspace', () async {
    final actions = container.read(spaceFolderActionsProvider('a'));

    expect(await actions.create(name: 'Notes', spaceIds: ['s1', 's2']), 'new');
    expect(host.calls.last.op, 'messaging.createSpaceFolder');
    expect(host.calls.last.args, {
      'workspace_id': 'a',
      'name': 'Notes',
      'icon': null,
      'color': 'neutral',
      'space_ids': ['s1', 's2'],
    });

    await actions.create(name: 'Empty', spaceIds: const []);
    expect(host.calls.last.args, {
      'workspace_id': 'a',
      'name': 'Empty',
      'icon': null,
      'color': 'neutral',
    });

    final styled = SpaceFolder(
      id: 'f1',
      workspaceId: 'a',
      name: 'Old',
      icon: SpaceFolderIcon(kind: SpaceFolderIconKind.glyph, value: 'rocket'),
      color: SpaceFolderColor.blue,
      createdByUserId: 'me',
      createdAt: DateTime.utc(2026),
      updatedAt: DateTime.utc(2026),
    );
    await actions.rename(styled, 'New');
    expect(host.calls.last.op, 'messaging.updateSpaceFolder');
    expect(host.calls.last.args, {
      'workspace_id': 'a',
      'folder_id': 'f1',
      'name': 'New',
      'icon': {'kind': 'glyph', 'value': 'rocket'},
      'color': 'blue',
    });

    await actions.move('s1', 'f2');
    expect(host.calls.last.op, 'messaging.moveSpaceToFolder');
    expect(host.calls.last.args, {
      'workspace_id': 'a',
      'space_id': 's1',
      'folder_id': 'f2',
    });

    await actions.move('s1', null);
    expect(host.calls.last.op, 'messaging.moveSpaceToFolder');
    // Unfiling names the folder explicitly as null rather than leaving it out.
    expect(host.calls.last.args.containsKey('folder_id'), isTrue);
    expect(host.calls.last.args, {
      'workspace_id': 'a',
      'space_id': 's1',
      'folder_id': null,
    });

    await actions.delete('f1');
    expect(host.calls.last.op, 'messaging.deleteSpaceFolder');
    expect(host.calls.last.args, {'workspace_id': 'a', 'folder_id': 'f1'});

    await container.read(spaceFolderActionsProvider('b')).delete('b1');
    expect(host.calls.last.args, {'workspace_id': 'b', 'folder_id': 'b1'});

    expect(host.calls.map((call) => call.op), [
      'messaging.createSpaceFolder',
      'messaging.createSpaceFolder',
      'messaging.updateSpaceFolder',
      'messaging.moveSpaceToFolder',
      'messaging.moveSpaceToFolder',
      'messaging.deleteSpaceFolder',
      'messaging.deleteSpaceFolder',
    ]);
  });

  test('a refused change reaches the caller and changes nothing', () async {
    host.folders = {
      'a': [
        _folder('f1', spaceIds: ['s1']),
      ],
    };
    watch('a');
    await until(() => ids('a').isNotEmpty);
    final actions = container.read(spaceFolderActionsProvider('a'));
    final refused = isA<RemoteRpcException>()
        .having((e) => e.code, 'code', RpcErrorCodes.unauthorized)
        .having((e) => (e.data! as Map)['kind'], 'data.kind', 'forbidden');

    host.refuseNext = true;
    await expectLater(actions.move('s1', null), throwsA(refused));
    host.refuseNext = true;
    await expectLater(
      actions.create(name: 'Denied', spaceIds: const []),
      throwsA(refused),
    );
    expect(folders('a').single.spaceIds, ['s1']);
    expect(ids('a'), ['f1']);

    // Nothing is queued: the next change is one fresh call.
    await actions.move('s1', null);
    expect(host.calls.length, 3);
    expect(folders('a').single.spaceIds, ['s1']);
  });
}

const _folderOps = {
  'messaging.createSpaceFolder',
  'messaging.updateSpaceFolder',
  'messaging.deleteSpaceFolder',
  'messaging.moveSpaceToFolder',
};

/// A server serving own prefs and per-workspace folder subscriptions, and
/// recording every `repo/call`.
class _FolderHost {
  _FolderHost(this.channel) {
    channel.incoming.listen(_onFrame);
  }

  final RemoteRpcChannelPort channel;
  Map<String, String> prefs = {};
  Map<String, List<Object?>> folders = {};
  final List<String> watchedWorkspaces = [];
  final List<({String op, Map<String, dynamic> args})> calls = [];
  bool refuseNext = false;
  final Set<String> _live = {};
  int _revision = 0;

  void pushPrefs(Map<String, String> next) {
    prefs = next;
    _snapshot('prefs', {'prefs': next});
  }

  void pushFolders(String workspaceId, List<Object?> next) {
    folders[workspaceId] = next;
    _snapshot('folders-$workspaceId', {'folders': next});
  }

  void _snapshot(String subscriptionId, Map<String, dynamic> data) {
    if (!_live.contains(subscriptionId)) return;
    channel.send({
      'jsonrpc': '2.0',
      'method': RpcMethods.subSnapshot,
      'params': {
        'subscriptionId': subscriptionId,
        'rev': ++_revision,
        'full': true,
        'data': data,
      },
    });
  }

  void _reply(Object? id, Map<String, dynamic> result) =>
      channel.send({'jsonrpc': '2.0', 'id': id, 'result': result});

  void _onFrame(Map<String, dynamic> frame) {
    final id = frame['id'];
    if (id == null) return;
    final params = (frame['params'] as Map?)?.cast<String, dynamic>() ?? {};
    switch (frame['method']) {
      case 'initialize':
        _reply(id, {'capabilities': <String, dynamic>{}});
      case RpcMethods.subscribe:
        final args = (params['args'] as Map).cast<String, dynamic>();
        switch (params['query']) {
          case 'prefs.watchOwn':
            _live.add('prefs');
            _reply(id, {'subscriptionId': 'prefs', 'rev': 0});
            pushPrefs(prefs);
          case 'messaging.watchSpaceFolders':
            final workspaceId = args['workspace_id'] as String;
            watchedWorkspaces.add(workspaceId);
            _live.add('folders-$workspaceId');
            _reply(id, {'subscriptionId': 'folders-$workspaceId', 'rev': 0});
            pushFolders(workspaceId, folders[workspaceId] ?? const []);
          default:
            throw StateError('Unexpected subscription ${params['query']}');
        }
      case RpcMethods.unsubscribe:
        _live.remove(params['subscriptionId']);
        _reply(id, {'ok': true});
      case RpcMethods.repoCall:
        final op = params['op'] as String;
        if (!_folderOps.contains(op)) throw StateError('Unexpected call $op');
        calls.add((
          op: op,
          args: (params['args'] as Map).cast<String, dynamic>(),
        ));
        if (refuseNext) {
          refuseNext = false;
          channel.send({
            'jsonrpc': '2.0',
            'id': id,
            'error': {
              'code': RpcErrorCodes.unauthorized,
              'message': 'Refused',
              'data': {'kind': 'forbidden'},
            },
          });
          return;
        }
        _reply(id, {
          'op': op,
          'data': op == 'messaging.createSpaceFolder'
              ? {'folder_id': 'new'}
              : <String, dynamic>{},
        });
      default:
        _reply(id, const {});
    }
  }
}
