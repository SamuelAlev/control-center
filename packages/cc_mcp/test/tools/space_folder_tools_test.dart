import 'dart:convert';

import 'package:cc_domain/cc_domain.dart' show AuthException;
import 'package:cc_domain/core/domain/repositories/user_preferences_repository.dart';
import 'package:cc_domain/features/mcp/domain/ports/mcp_tool_port.dart';
import 'package:cc_domain/features/mcp/domain/value_objects/mcp_call_scope.dart';
import 'package:cc_domain/features/messaging/domain/entities/space.dart';
import 'package:cc_domain/features/messaging/domain/entities/space_folder.dart';
import 'package:cc_domain/features/messaging/domain/ports/space_folder_directory.dart';
import 'package:cc_domain/features/messaging/domain/repositories/messaging_repository.dart';
import 'package:cc_domain/features/messaging/domain/value_objects/space_sidebar_arrangement.dart';
import 'package:cc_mcp/src/tools/space_folder_tools.dart';
import 'package:test/test.dart';

const _ws = 'ws1';
const _person = 'ann';
final _at = DateTime.utc(2026, 12);

class _Messaging implements MessagingRepository {
  final List<Space> spaces = [];

  @override
  Stream<List<Space>> watchSpacesByWorkspace(String workspaceId) =>
      Stream.value(spaces.where((s) => s.workspaceId == workspaceId).toList());

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _Prefs implements UserPreferencesRepository {
  final Map<String, String> values = {};

  @override
  Future<String?> get(String userId, String key) async => values['$userId/$key'];

  @override
  Future<void> set(String userId, String key, String? value) async {
    if (value == null) {
      values.remove('$userId/$key');
    } else {
      values['$userId/$key'] = value;
    }
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

/// Records what the tools ask for; refuses the folder ids in [refused].
class _Directory implements SpaceFolderDirectory {
  final List<SpaceFolderView> views = [];
  final List<String> calls = [];
  final Set<String> refused = {};
  final List<bool> keepAudience = [];
  var _next = 0;

  SpaceFolder _folder(String id, String name) => SpaceFolder(
    id: id,
    workspaceId: _ws,
    name: name,
    createdByUserId: _person,
    createdAt: _at,
    updatedAt: _at,
  );

  void seed(String id, String name, List<String> spaceIds) => views.add(
    SpaceFolderView(
      folder: _folder(id, name),
      spaceIds: spaceIds,
      canEdit: true,
      canShare: true,
      canDelete: true,
      shared: false,
    ),
  );

  @override
  Future<List<SpaceFolderView>> list(String workspaceId, String userId) async {
    calls.add('list $userId');
    return views;
  }

  @override
  Stream<List<SpaceFolderView>> watch(String workspaceId, String userId) =>
      Stream.value(views);

  @override
  Future<SpaceFolder> create(
    String workspaceId,
    String userId, {
    required String name,
    required SpaceFolderIcon? icon,
    required SpaceFolderColor color,
  }) async {
    final id = 'new-${++_next}';
    calls.add('create $userId $name ${icon?.value} ${color.name}');
    return _folder(id, name);
  }

  @override
  Future<SpaceFolder> update(
    String workspaceId,
    String userId,
    String folderId, {
    required String name,
    required SpaceFolderIcon? icon,
    required SpaceFolderColor color,
  }) async {
    calls.add('update $folderId $name ${icon?.value} ${color.name}');
    return _folder(folderId, name);
  }

  @override
  Future<void> delete(String workspaceId, String userId, String folderId) async {
    if (refused.contains(folderId)) {
      throw const AuthException('You cannot change this folder');
    }
    calls.add('delete $folderId');
  }

  @override
  Future<void> moveSpace(
    String workspaceId,
    String userId,
    String spaceId,
    String? folderId, {
    required bool keepAudience,
  }) async {
    this.keepAudience.add(keepAudience);
    if (refused.contains(folderId)) {
      throw const AuthException('You cannot change this folder');
    }
    calls.add('move $spaceId -> $folderId');
  }
}

String _text(CallResult result) => result.content.first.text;

void main() {
  late _Directory directory;
  late _Messaging messaging;
  late _Prefs prefs;
  late Set<String?> people;
  late Set<String> hidden;
  late ListSpaceFoldersTool listTool;
  late OrganizeSpaceFoldersTool organizeTool;

  Space space(String id, String name) => Space(
    id: id,
    name: name,
    workspaceId: _ws,
    createdAt: _at,
    updatedAt: _at,
  );

  Map<String, dynamic> args([Map<String, dynamic> more = const {}]) => {
    'workspace_id': _ws,
    McpCallScope.callerConversationKey: 'conv-1',
    ...more,
  };

  Map<String, dynamic> body(CallResult result) =>
      jsonDecode(_text(result)) as Map<String, dynamic>;

  setUp(() {
    directory = _Directory();
    messaging = _Messaging();
    prefs = _Prefs();
    people = {_person};
    hidden = {};
    Future<Set<String?>> runPeople({
      required String workspaceId,
      required String? callerConversationId,
    }) async => callerConversationId == 'conv-1' ? people : const {};
    listTool = ListSpaceFoldersTool(
      folders: directory,
      messaging: messaging,
      preferences: prefs,
      hiddenSpaces:
          ({required workspaceId, required callerConversationId}) async =>
              hidden,
      runPeople: runPeople,
    );
    organizeTool = OrganizeSpaceFoldersTool(
      folders: directory,
      preferences: prefs,
      runPeople: runPeople,
    );
  });

  group('who the tools act for', () {
    test('a run nobody started is refused by both', () async {
      people = {null};
      for (final result in [
        await listTool.run(args()),
        await organizeTool.run(
          args({
            'operations': [
              {'op': 'create_folder', 'name': 'X'},
            ],
          }),
        ),
      ]) {
        expect(result.isError, isTrue);
        expect(_text(result), noSidebarPersonRefusal);
      }
      expect(directory.calls, isEmpty);
    });

    test('a conversation shared by two people is refused', () async {
      people = {_person, 'bob'};
      expect((await listTool.run(args())).isError, isTrue);
    });

    test('a caller that is no known run is refused', () async {
      final result = await organizeTool.run({
        'workspace_id': _ws,
        'arrangement': {'sort': 'manual'},
      });
      expect(result.isError, isTrue);
      expect(prefs.values, isEmpty);
    });

    test('both need an attested run', () {
      expect(listTool.requiresRunGrant, isTrue);
      expect(organizeTool.requiresRunGrant, isTrue);
      expect(organizeTool.isMutating, isTrue);
    });
  });

  group('list_space_folders', () {
    test('lists folders in the person order, then unfiled spaces', () async {
      messaging.spaces.addAll([
        space('s1', 'Catalog list'),
        space('s2', 'Layout jump'),
        space('s3', 'Loose'),
        space('s4', 'Withheld'),
      ]);
      hidden = {'s4'};
      directory
        ..seed('f1', 'Brand', ['s1'])
        ..seed('f2', 'Access', ['s2', 'gone']);
      prefs.values['$_person/${SpaceSidebarArrangement.preferenceKey(_ws)}'] =
          SpaceSidebarArrangement(
            sort: SpaceSidebarSort.manual,
            pinnedFolderIds: {'f2'},
          ).encode();

      final result = body(await listTool.run(args()));
      final folders = (result['folders'] as List).cast<Map<String, dynamic>>();
      expect([for (final f in folders) f['id']], ['f2', 'f1']);
      expect(folders.first['pinned'], isTrue);
      expect(
        [for (final s in folders.first['spaces'] as List) (s as Map)['id']],
        ['s2'],
      );
      expect(
        [for (final s in result['unfiled_spaces'] as List) (s as Map)['id']],
        ['s3'],
      );
      expect(result['sort'], 'manual');
      expect(directory.calls, ['list $_person']);
    });
  });

  group('organize_space_folders', () {
    test('applies in order and files into a folder made in the call', () async {
      final result = await organizeTool.run(
        args({
          'operations': [
            {
              'op': 'create_folder',
              'ref': 'brand',
              'name': 'Brand',
              'icon': {'kind': 'glyph', 'value': 'rocket'},
              // Any colour, not only a named one.
              'color': '#3366CC',
            },
            {'op': 'move_space', 'space_id': 's1', 'folder_ref': 'brand'},
            {'op': 'move_space', 'space_id': 's2', 'folder_id': null},
            {'op': 'delete_folder', 'folder_id': 'old'},
          ],
        }),
      );
      expect(result.isError, isFalse);
      expect(directory.calls, [
        'create $_person Brand rocket #3366cc',
        'move s1 -> new-1',
        'move s2 -> null',
        'delete old',
      ]);
      // Never the move a person would have to make.
      expect(directory.keepAudience, [true, true]);
      expect((body(result)['applied'] as List).length, 4);
    });

    test('stops at the first refusal and says what was applied', () async {
      directory.refused.add('locked');
      final result = await organizeTool.run(
        args({
          'operations': [
            {'op': 'move_space', 'space_id': 's1', 'folder_id': 'ok'},
            {'op': 'move_space', 'space_id': 's2', 'folder_id': 'locked'},
            {'op': 'move_space', 'space_id': 's3', 'folder_id': 'ok'},
          ],
          'arrangement': {'sort': 'manual'},
        }),
      );
      expect(result.isError, isTrue);
      final report = body(result);
      expect((report['applied'] as List).length, 1);
      expect(report['not_applied'], 2);
      expect(report['refused'], startsWith('Operation 2:'));
      expect(directory.calls, ['move s1 -> ok']);
      expect(prefs.values, isEmpty);
    });

    test('update keeps what it does not name and can remove the icon', () async {
      directory.views.add(
        SpaceFolderView(
          folder: SpaceFolder(
            id: 'f1',
            workspaceId: _ws,
            name: 'Brand',
            icon: SpaceFolderIcon(
              kind: SpaceFolderIconKind.emoji,
              value: '🎨',
            ),
            color: SpaceFolderColor.pink,
            createdByUserId: _person,
            createdAt: _at,
            updatedAt: _at,
          ),
          spaceIds: const [],
          canEdit: true,
          canShare: true,
          canDelete: true,
          shared: false,
        ),
      );
      await organizeTool.run(
        args({
          'operations': [
            {'op': 'update_folder', 'folder_id': 'f1', 'name': 'Brand system'},
            {'op': 'update_folder', 'folder_id': 'f1', 'icon': null},
          ],
        }),
      );
      expect(
        directory.calls.where((c) => c.startsWith('update')),
        ['update f1 Brand system 🎨 pink', 'update f1 Brand null pink'],
      );
    });

    test('a malformed operation is refused before anything after it', () async {
      final result = await organizeTool.run(
        args({
          'operations': [
            {'op': 'create_folder', 'name': 'A', 'color': 'chartreuse'},
            {'op': 'create_folder', 'name': 'B'},
          ],
        }),
      );
      expect(result.isError, isTrue);
      expect(directory.calls, isEmpty);
      expect(
        (await organizeTool.run(args())).isError,
        isTrue,
        reason: 'nothing to do',
      );
    });

    test('arrangement replaces only the named parts, for this person', () async {
      final key = '$_person/${SpaceSidebarArrangement.preferenceKey(_ws)}';
      prefs.values[key] = SpaceSidebarArrangement(
        folderOrder: const ['f1', 'f2'],
        manualOrder: const {
          'f1': ['s1'],
        },
      ).encode();
      final result = await organizeTool.run(
        args({
          'arrangement': {
            'sort': 'createdAt',
            'pinned_folder_ids': ['f2'],
            'space_order': {
              '': ['s9', 's8'],
            },
          },
        }),
      );
      expect(result.isError, isFalse);
      final saved = SpaceSidebarArrangement.decode(prefs.values[key]);
      expect(saved.sort, SpaceSidebarSort.createdAt);
      expect(saved.folderOrder, ['f1', 'f2']);
      expect(saved.pinnedFolderIds, {'f2'});
      expect(saved.manualOrder, {
        'f1': ['s1'],
        '': ['s9', 's8'],
      });
      expect(prefs.values.keys, [key]);
    });
  });
}
