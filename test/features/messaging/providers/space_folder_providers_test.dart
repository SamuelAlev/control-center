import 'dart:async';

import 'package:cc_domain/features/messaging/domain/entities/space.dart';
import 'package:cc_domain/features/messaging/domain/entities/space_folder.dart';
import 'package:cc_domain/features/messaging/domain/value_objects/space_sidebar_arrangement.dart';
import 'package:cc_rpc/cc_rpc.dart';
import 'package:control_center/core/providers/rpc_client_provider.dart';
import 'package:control_center/features/identity/providers/identity_providers.dart';
import 'package:control_center/features/messaging/providers/space_folder_providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../helpers/fake_rpc_client.dart';

const _ws = 'ws-1';
final _sidebarKey = SpaceSidebarArrangement.preferenceKey(_ws);

SpaceFolderView _view(
  String id, {
  List<String> spaceIds = const [],
  bool canEdit = true,
  SpaceFolderIcon? icon,
  SpaceFolderColor color = SpaceFolderColor.neutral,
}) => SpaceFolderView(
  folder: SpaceFolder(
    id: id,
    workspaceId: _ws,
    name: 'Folder $id',
    icon: icon,
    color: color,
    createdByUserId: 'user-1',
    createdAt: DateTime.utc(2026),
    updatedAt: DateTime.utc(2026),
  ),
  spaceIds: spaceIds,
  canEdit: canEdit,
  canShare: canEdit,
  canDelete: canEdit,
  shared: false,
);

Space _space(String id, DateTime createdAt) =>
    Space(id: id, name: id, createdAt: createdAt, updatedAt: createdAt);

/// A container over a fake server: folder ops and preference writes are
/// recorded, and each preference write is echoed back the way the server's
/// `prefs.watchOwn` subscription does.
class _Harness {
  _Harness({Map<String, String>? initialPrefs = const {}}) {
    if (initialPrefs != null) {
      stored.addAll(initialPrefs);
    }
    host.onCall = (op, args) {
      calls.add((op, args));
      if (op == 'prefs.set') {
        if (failingWrites > 0) {
          failingWrites--;
          throw StateError('prefs unavailable');
        }
        final key = args['key'] as String;
        final value = args['value'] as String;
        writes.add((key, value));
        stored[key] = value;
        prefs.add(Map.of(stored));
        return const {'ok': true};
      }
      if (op == 'messaging.createSpaceFolder') {
        return const {'folder_id': 'f-new'};
      }
      return const {'ok': true};
    };
    container = ProviderContainer(
      overrides: [
        rpcClientProvider.overrideWithValue(host.client()),
        ownServerPrefsProvider.overrideWith((ref) async* {
          if (initialPrefs != null) {
            yield initialPrefs;
          }
          yield* prefs.stream;
        }),
      ],
    );
    addTearDown(() async {
      container.dispose();
      await prefs.close();
      await host.close();
    });
  }

  final host = FakeRpcHost();
  final prefs = StreamController<Map<String, String>>.broadcast();
  final stored = <String, String>{};
  final calls = <(String, Map<String, dynamic>)>[];
  final writes = <(String, String)>[];
  late final ProviderContainer container;

  /// How many of the next preference writes the server refuses.
  int failingWrites = 0;

  SpaceFolderActions actions([String workspaceId = _ws]) =>
      container.read(spaceFolderActionsProvider(workspaceId));

  /// The folder ops sent as `[op, args]`, preference writes left out.
  List<List<Object>> get folderCalls => [
    for (final call in calls)
      if (call.$1 != 'prefs.set') [call.$1, call.$2],
  ];

  /// The last arrangement written for [workspaceId].
  SpaceSidebarArrangement lastArrangement([String workspaceId = _ws]) =>
      SpaceSidebarArrangement.decode(
        writes
            .lastWhere(
              (w) => w.$1 == SpaceSidebarArrangement.preferenceKey(workspaceId),
            )
            .$2,
      );

  /// Lets the first preference snapshot land and keeps the arrangement read.
  Future<void> settle() async {
    container.listen(spaceSidebarArrangementProvider(_ws), (_, _) {});
    for (var i = 0; i < 4; i++) {
      await Future<void>.delayed(Duration.zero);
    }
  }
}

void main() {
  group('spaceFoldersProvider', () {
    test('decodes the server folders and orders them by the arrangement: '
        'pinned first, then the person\'s order, then the rest', () async {
      final h = _Harness(
        initialPrefs: {
          _sidebarKey: SpaceSidebarArrangement(
            folderOrder: const ['c', 'gone', 'a'],
            pinnedFolderIds: const {'d'},
          ).encode(),
        },
      );
      final sub = h.container.listen(spaceFoldersProvider(_ws), (_, _) {});
      addTearDown(sub.close);
      await h.settle();
      expect(sub.read(), isEmpty);

      final served = [
        _view('a', spaceIds: const ['s-1']),
        _view(
          'b',
          canEdit: false,
          icon: SpaceFolderIcon(kind: SpaceFolderIconKind.emoji, value: '🚀'),
          color: SpaceFolderColor.teal,
        ),
        _view('c'),
        _view('d'),
      ];
      h.host.emit('messaging.watchSpaceFolders', {
        'folders': [for (final view in served) view.toJson()],
      });
      await h.settle();

      final folders = sub.read();
      expect([for (final f in folders) f.folder.id], ['d', 'c', 'a', 'b']);
      // The wire shape round-trips: grants, glyph and hue survive.
      expect(folders, containsAll(served));
      final b = folders.firstWhere((f) => f.folder.id == 'b');
      expect(b.canEdit, isFalse);
      expect(b.folder.icon?.value, '🚀');
      expect(b.folder.color, SpaceFolderColor.teal);

      // Unpinning moves it back among the rest, in the person's order.
      await h.actions().setPinned('d', pinned: false);
      await h.settle();
      expect([for (final f in sub.read()) f.folder.id], ['c', 'a', 'b', 'd']);
    });
  });

  group('SpaceSidebarLayout', () {
    final s1 = _space('s1', DateTime.utc(2024));
    final s2 = _space('s2', DateTime.utc(2025, 6));
    final s3 = _space('s3', DateTime.utc(2023));
    final lastMessages = {
      's1': DateTime.utc(2026, 3),
      's3': DateTime.utc(2025),
    };

    List<String> ids(List<Space> spaces) => [for (final s in spaces) s.id];

    test('lastUserMessage sorts by the newest person-written message and '
        'falls back to when a space was created', () {
      final layout = SpaceSidebarLayout(
        spaces: [s3, s2, s1],
        folders: const [],
        arrangement: SpaceSidebarArrangement.initial,
        lastUserMessageAt: lastMessages,
      );
      // s1 2026-03 (message), s2 2025-06 (created), s3 2025-01 (message).
      expect(ids(layout.unfiled), ['s1', 's2', 's3']);
    });

    test('createdAt sorts newest space first and ignores messages', () {
      final layout = SpaceSidebarLayout(
        spaces: [s3, s1, s2],
        folders: const [],
        arrangement: SpaceSidebarArrangement(sort: SpaceSidebarSort.createdAt),
        lastUserMessageAt: lastMessages,
      );
      expect(ids(layout.unfiled), ['s2', 's1', 's3']);
    });

    test('manual keeps the hand-made order per group; spaces it does not '
        'name follow in the given order', () {
      final s4 = _space('s4', DateTime.utc(2022));
      final layout = SpaceSidebarLayout(
        spaces: [s1, s2, s3, s4],
        folders: [
          _view('f', spaceIds: const ['s1', 's4']),
        ],
        arrangement: SpaceSidebarArrangement(
          sort: SpaceSidebarSort.manual,
          manualOrder: const {
            'f': ['s4', 's1'],
            SpaceSidebarArrangement.unfiledGroup: ['s3', 'gone'],
          },
        ),
        lastUserMessageAt: const {},
      );
      expect(ids(layout.folders.single.spaces), ['s4', 's1']);
      expect(ids(layout.unfiled), ['s3', 's2']);
      expect(layout.drawnOrder, {
        'f': ['s4', 's1'],
        SpaceSidebarArrangement.unfiledGroup: ['s3', 's2'],
      });
    });

    test('files each visible space once and leaves the rest unfiled', () {
      final layout = SpaceSidebarLayout(
        spaces: [s1, s2, s3],
        folders: [
          // An archived or unreadable space keeps its place, but is not drawn.
          _view('one', spaceIds: const ['s1', 'archived']),
          // A space listed twice is drawn only in the first folder.
          _view('two', spaceIds: const ['s1', 's2']),
          _view('empty'),
        ],
        arrangement: SpaceSidebarArrangement(sort: SpaceSidebarSort.createdAt),
        lastUserMessageAt: const {},
      );
      expect(
        [for (final f in layout.folders) f.folder.folder.id],
        ['one', 'two', 'empty'],
      );
      expect(
        [for (final f in layout.folders) ids(f.spaces)],
        [
          ['s1'],
          ['s2'],
          isEmpty,
        ],
      );
      expect(ids(layout.unfiled), ['s3']);
      final filed = layout.groupOf('s2')!;
      expect(filed.group, 'two');
      expect(filed.ids, ['s2']);
      final unfiled = layout.groupOf('s3')!;
      expect(unfiled.group, SpaceSidebarArrangement.unfiledGroup);
      expect(unfiled.ids, ['s3']);
      expect(layout.groupOf('archived'), isNull);
    });
  });

  group('SpaceFolderActions', () {
    test(
      'create sends the name, glyph, hue and spaces, and returns the id',
      () async {
        final h = _Harness();
        final id = await h.actions().create(
          name: 'Launch',
          icon: SpaceFolderIcon(kind: SpaceFolderIconKind.emoji, value: '🚀'),
          color: SpaceFolderColor.teal,
          spaceIds: const ['s1', 's2'],
        );
        expect(id, 'f-new');
        await h.actions().create(
          name: 'Plain',
          icon: null,
          color: SpaceFolderColor.neutral,
          spaceIds: const [],
        );
        expect(h.folderCalls, [
          [
            'messaging.createSpaceFolder',
            {
              'workspace_id': _ws,
              'name': 'Launch',
              'icon': {'kind': 'emoji', 'value': '🚀'},
              'color': 'teal',
              'space_ids': ['s1', 's2'],
            },
          ],
          [
            'messaging.createSpaceFolder',
            {
              'workspace_id': _ws,
              'name': 'Plain',
              'icon': null,
              'color': 'neutral',
            },
          ],
        ]);
        expect(h.writes, isEmpty);
      },
    );

    test('restyle updates the folder only when something changed', () async {
      final h = _Harness();
      final folder = _view('f-1').folder;
      await h.actions().restyle(
        folder,
        name: folder.name,
        icon: null,
        color: SpaceFolderColor.neutral,
      );
      expect(h.folderCalls, isEmpty);

      await h.actions().restyle(
        folder,
        name: 'Renamed',
        icon: SpaceFolderIcon(kind: SpaceFolderIconKind.glyph, value: 'rocket'),
        color: SpaceFolderColor.blue,
      );
      expect(h.folderCalls, [
        [
          'messaging.updateSpaceFolder',
          {
            'workspace_id': _ws,
            'folder_id': 'f-1',
            'name': 'Renamed',
            'icon': {'kind': 'glyph', 'value': 'rocket'},
            'color': 'blue',
          },
        ],
      ]);
    });

    test('move files a space in a folder and unfiles it with null', () async {
      final h = _Harness();
      await h.actions().move('s1', 'f-1');
      await h.actions().move('s1', null);
      expect(h.folderCalls, [
        [
          'messaging.moveSpaceToFolder',
          {'workspace_id': _ws, 'space_id': 's1', 'folder_id': 'f-1'},
        ],
        [
          'messaging.moveSpaceToFolder',
          {'workspace_id': _ws, 'space_id': 's1', 'folder_id': null},
        ],
      ]);
      expect(h.writes, isEmpty);
    });

    test(
      'rememberLast stores the default folder for the next new space',
      () async {
        final h = _Harness();
        final sub = h.container.listen(lastSpaceFolderProvider(_ws), (_, _) {});
        addTearDown(sub.close);
        await h.settle();
        expect(sub.read(), isNull);

        await h.actions().rememberLast('f-1');
        await h.settle();
        expect(h.writes.last, ('space_last_folder.$_ws', 'f-1'));
        expect(sub.read(), 'f-1');

        await h.actions().rememberLast(null);
        await h.settle();
        expect(h.writes.last, ('space_last_folder.$_ws', ''));
        expect(sub.read(), isNull);
      },
    );

    test('delete removes the folder on the server, then drops it from the '
        'arrangement', () async {
      final h = _Harness(
        initialPrefs: {
          _sidebarKey: SpaceSidebarArrangement(
            sort: SpaceSidebarSort.manual,
            folderOrder: const ['a', 'b'],
            pinnedFolderIds: const {'a', 'b'},
            manualOrder: const {
              'a': ['s1'],
              SpaceSidebarArrangement.unfiledGroup: ['s2'],
            },
          ).encode(),
        },
      );
      await h.settle();
      await h.actions().delete('a');
      expect(
        [for (final c in h.calls) c.$1],
        ['messaging.deleteSpaceFolder', 'prefs.set'],
      );
      expect(h.calls.first.$2, {'workspace_id': _ws, 'folder_id': 'a'});
      expect(
        h.lastArrangement(),
        SpaceSidebarArrangement(
          sort: SpaceSidebarSort.manual,
          folderOrder: const ['b'],
          pinnedFolderIds: const {'b'},
          manualOrder: const {
            SpaceSidebarArrangement.unfiledGroup: ['s2'],
          },
        ),
      );

      // A folder the arrangement never named changes nothing there.
      await h.actions().delete('c');
      expect(
        [for (final c in h.calls) c.$1],
        [
          'messaging.deleteSpaceFolder',
          'prefs.set',
          'messaging.deleteSpaceFolder',
        ],
      );
    });

    test('two quick arrangement writes keep both changes, under the '
        'workspace\'s own key', () async {
      final h = _Harness();
      await h.settle();
      // Both are made before the server echoes the first.
      final pin = h.actions().setPinned('a', pinned: true);
      final sort = h.actions().setSort(
        SpaceSidebarSort.createdAt,
        drawnOrder: const {},
      );
      await Future.wait([pin, sort]);
      await h.settle();
      await h.actions().setPinned('b', pinned: true);

      expect(h.writes.map((w) => w.$1).toSet(), {_sidebarKey});
      expect(h.writes, hasLength(3));
      expect(
        h.lastArrangement(),
        SpaceSidebarArrangement(
          sort: SpaceSidebarSort.createdAt,
          pinnedFolderIds: const {'a', 'b'},
        ),
      );
      expect(
        h.container.read(spaceSidebarArrangementProvider('ws-2')),
        SpaceSidebarArrangement.initial,
      );

      await h.actions('ws-2').setPinned('x', pinned: true);
      expect(h.writes.last.$1, SpaceSidebarArrangement.preferenceKey('ws-2'));
      expect(
        h.lastArrangement('ws-2'),
        SpaceSidebarArrangement(pinnedFolderIds: const {'x'}),
      );
    });

    test('a failed write does not poison the next one', () async {
      final h = _Harness();
      await h.settle();
      h.failingWrites = 1;
      final failed = h.actions().setPinned('a', pinned: true);
      final next = h.actions().setPinned('b', pinned: true);
      await expectLater(failed, throwsA(isA<RemoteRpcException>()));
      await next;
      // The refused change is not carried into the next write.
      expect(h.writes, hasLength(1));
      expect(
        h.lastArrangement(),
        SpaceSidebarArrangement(pinnedFolderIds: const {'b'}),
      );
    });

    test('waits for the stored arrangement before the first write', () async {
      final h = _Harness(initialPrefs: null);
      await h.settle();
      final pin = h.actions().setPinned('b', pinned: true);
      await h.settle();
      expect(h.writes, isEmpty);

      h.prefs.add({
        _sidebarKey: SpaceSidebarArrangement(
          folderOrder: const ['b', 'a'],
          pinnedFolderIds: const {'a'},
        ).encode(),
      });
      await pin;
      expect(
        h.lastArrangement(),
        SpaceSidebarArrangement(
          folderOrder: const ['b', 'a'],
          pinnedFolderIds: const {'a', 'b'},
        ),
      );
    });

    test(
      'switching to manual snapshots the drawn order; other sorts keep it',
      () async {
        final h = _Harness();
        await h.settle();
        const drawn = {
          'f-1': ['s3', 's1'],
          SpaceSidebarArrangement.unfiledGroup: ['s2'],
        };
        await h.actions().setSort(SpaceSidebarSort.manual, drawnOrder: drawn);
        expect(
          h.lastArrangement(),
          SpaceSidebarArrangement(
            sort: SpaceSidebarSort.manual,
            manualOrder: drawn,
          ),
        );

        // Already manual: a later snapshot does not overwrite the hand order.
        await h.settle();
        await h.actions().setSort(
          SpaceSidebarSort.manual,
          drawnOrder: const {
            'f-1': ['s1', 's3'],
          },
        );
        expect(h.writes, hasLength(1));

        await h.settle();
        await h.actions().setSort(
          SpaceSidebarSort.lastUserMessage,
          drawnOrder: const {},
        );
        expect(
          h.lastArrangement(),
          SpaceSidebarArrangement(manualOrder: drawn),
        );
      },
    );

    test('moveFolder swaps neighbours without leaving the pinned or '
        'unpinned part', () async {
      final h = _Harness(
        initialPrefs: {
          _sidebarKey: SpaceSidebarArrangement(
            pinnedFolderIds: const {'p'},
          ).encode(),
        },
      );
      await h.settle();
      const drawn = ['p', 'a', 'b'];
      await h.actions().moveFolder('a', delta: -1, drawn: drawn);
      await h.actions().moveFolder('p', delta: 1, drawn: drawn);
      await h.actions().moveFolder('b', delta: 1, drawn: drawn);
      await h.actions().moveFolder('missing', delta: 1, drawn: drawn);
      expect(h.writes, isEmpty);

      await h.actions().moveFolder('a', delta: 1, drawn: drawn);
      expect(
        h.lastArrangement(),
        SpaceSidebarArrangement(
          folderOrder: const ['p', 'b', 'a'],
          pinnedFolderIds: const {'p'},
        ),
      );
    });

    test('placeFolder drops a folder where another sits, whatever the sort, '
        'and never across the pinned line', () async {
      final h = _Harness(
        initialPrefs: {
          _sidebarKey: SpaceSidebarArrangement(
            sort: SpaceSidebarSort.createdAt,
            pinnedFolderIds: const {'p'},
          ).encode(),
        },
      );
      await h.settle();
      const drawn = ['p', 'a', 'b', 'c'];
      await h.actions().placeFolder('a', onto: 'p', drawn: drawn);
      await h.actions().placeFolder('a', onto: 'a', drawn: drawn);
      await h.actions().placeFolder('missing', onto: 'a', drawn: drawn);
      expect(h.writes, isEmpty);

      // Dragged down it lands after the target; the sort is left alone.
      await h.actions().placeFolder('a', onto: 'c', drawn: drawn);
      expect(
        h.lastArrangement(),
        SpaceSidebarArrangement(
          sort: SpaceSidebarSort.createdAt,
          folderOrder: const ['p', 'b', 'c', 'a'],
          pinnedFolderIds: const {'p'},
        ),
      );
      // Dragged up it lands before the target.
      await h.actions().placeFolder('c', onto: 'a', drawn: drawn);
      expect(h.lastArrangement().folderOrder, ['p', 'c', 'a', 'b']);
    });

    test('moveSpace switches to the manual sort, starting from what is '
        'drawn', () async {
      final h = _Harness();
      await h.settle();
      await h.actions().moveSpace(
        's2',
        delta: -1,
        group: 'f-1',
        drawn: const ['s1', 's2'],
        drawnOrder: const {
          'f-1': ['s1', 's2'],
          SpaceSidebarArrangement.unfiledGroup: ['s3', 's4'],
        },
      );
      expect(
        h.lastArrangement(),
        SpaceSidebarArrangement(
          sort: SpaceSidebarSort.manual,
          manualOrder: const {
            'f-1': ['s2', 's1'],
            SpaceSidebarArrangement.unfiledGroup: ['s3', 's4'],
          },
        ),
      );

      // At the edge of its group nothing moves.
      await h.settle();
      await h.actions().moveSpace(
        's3',
        delta: -1,
        group: SpaceSidebarArrangement.unfiledGroup,
        drawn: const ['s3', 's4'],
        drawnOrder: const {},
      );
      expect(h.writes, hasLength(1));
    });
  });
}
