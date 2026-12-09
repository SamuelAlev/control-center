import 'dart:convert';

import 'package:cc_domain/core/domain/authz/rebac_engine.dart';
import 'package:cc_domain/core/domain/authz/rebac_ref.dart';
import 'package:cc_domain/core/domain/entities/user.dart';
import 'package:cc_domain/core/domain/entities/workspace_member.dart';
import 'package:cc_domain/core/domain/value_objects/workspace_role.dart';
import 'package:cc_domain/features/messaging/domain/value_objects/space_sidebar_arrangement.dart';
import 'package:cc_persistence/cc_persistence.dart';
import 'package:cc_persistence/repositories/dao_space_folder_repository.dart';
import 'package:cc_server_core/src/authz/server_rebac_membership.dart';
import 'package:cc_server_core/src/catalog/space_folder_conversion.dart';
import 'package:cc_server_core/src/catalog/space_folder_service.dart';
import 'package:test/test.dart';

import '../helpers/test_database.dart';

/// The one-time pass that turns personal folder preferences into workspace
/// folders.
void main() {
  const ws = 'ws1';
  const ann = 'member-a';
  const bob = 'member-b';

  late GlobalDatabase global;
  late WorkspaceDatabaseManager dbs;
  late DaoRebacRepository tuples;
  late DaoMessagingRepository messaging;
  late SpaceFolderService folders;
  late List<String> log;

  setUp(() async {
    global = createTestGlobalDatabase();
    dbs = createTestWorkspaceDatabases(global: global);
    await seedTestWorkspace(global, dbs, ws);
    tuples = DaoRebacRepository(dbs);
    final members = DaoWorkspaceMembershipRepository(dbs);
    messaging = DaoMessagingRepository(dbs);
    for (final userId in [ann, bob, 'stranger']) {
      await DaoUserRepository(global.userDao).upsert(
        User(
          id: userId,
          handle: userId,
          displayName: userId,
          createdAt: DateTime.utc(2026, 12),
        ),
      );
    }
    for (final userId in [ann, bob]) {
      await members.upsert(
        WorkspaceMember(
          id: 'm-$userId',
          workspaceId: ws,
          userId: userId,
          role: WorkspaceRole.member,
          joinedAt: DateTime.utc(2026, 12),
        ),
      );
    }
    folders = SpaceFolderService(
      folders: DaoSpaceFolderRepository(dbs),
      rebac: tuples,
      engine: RebacEngine(
        repository: tuples,
        membership: ServerRebacMembershipLookup(
          members: members,
          agents: DaoAgentRepository(dbs),
        ),
      ),
      messaging: messaging,
      isMember: (workspaceId, userId) async =>
          await members.getMember(workspaceId, userId) != null,
      hiddenSpaces: (_, _) async => const {},
      watchHiddenSpaces: (_, _) => Stream.value(const {}),
      requireSpace: (_, _, _) async {},
    );
    log = [];
  });

  tearDown(() async {
    await dbs.closeAll();
    await global.close();
  });

  Future<void> convert() => PersonalSpaceFolderConversion(
    global: global,
    folders: folders,
    liveWorkspaceIds: dbs.liveWorkspaceIds,
    log: log.add,
  ).run();

  Future<void> pref(String userId, String workspaceId, Object value) =>
      global.userPreferenceDao.setValue(
        userId,
        'space_folders.$workspaceId',
        value is String ? value : jsonEncode(value),
      );

  Future<String> space(String name, {required String by}) async =>
      (await messaging.createSpace(ws, name, const [], createdByUserId: by)).id;

  test('the order the person kept becomes their arrangement', () async {
    final one = await space('one', by: ann);
    final two = await space('two', by: ann);
    await pref(ann, ws, [
      {
        'id': 'f-z',
        'name': 'Zeta',
        'spaceIds': [two, one],
      },
      {'id': 'f-a', 'name': 'Alpha', 'spaceIds': <String>[]},
    ]);
    await convert();
    final arrangement = SpaceSidebarArrangement.decode(
      await global.userPreferenceDao.getValue(
        ann,
        SpaceSidebarArrangement.preferenceKey(ws),
      ),
    );
    expect(arrangement.folderOrder, ['f-z', 'f-a']);
    expect(arrangement.manualOrder['f-z'], [two, one]);
    expect(arrangement.sort, SpaceSidebarSort.lastUserMessage);
  });

  test('an arrangement the person already has is left alone', () async {
    final key = SpaceSidebarArrangement.preferenceKey(ws);
    final own = SpaceSidebarArrangement(pinnedFolderIds: {'f-a'}).encode();
    await global.userPreferenceDao.setValue(ann, key, own);
    await pref(ann, ws, [
      {'id': 'f-a', 'name': 'Alpha', 'spaceIds': <String>[]},
    ]);
    await convert();
    expect(await global.userPreferenceDao.getValue(ann, key), own);
  });

  test('each folder becomes a private folder its person owns', () async {
    final s1 = await space('One', by: ann);
    final s2 = await space('Two', by: ann);
    await pref(ann, ws, [
      {
        'id': 'f-ann',
        'name': 'Refactors',
        'spaceIds': [s1, s2, 'deleted-space'],
      },
    ]);
    await global.userPreferenceDao.setValue(
      ann,
      'space_last_folder.$ws',
      'f-ann',
    );

    await convert();

    final mine = (await folders.list(ws, ann)).single;
    expect(mine.folder.id, 'f-ann');
    expect(mine.folder.name, 'Refactors');
    expect(mine.spaceIds, unorderedEquals([s1, s2]));
    expect(mine.canDelete, isTrue);
    expect(await folders.list(ws, bob), isEmpty);
    expect(
      await global.userPreferenceDao.getValue(ann, 'space_folders.$ws'),
      isNull,
    );
    // Other preferences are untouched.
    expect(
      await global.userPreferenceDao.getValue(ann, 'space_last_folder.$ws'),
      'f-ann',
    );
    expect(log.single, contains('filed 2 space(s), left 1 unfiled'));
  });

  test(
    'a space two people filed stays with the first, in user order',
    () async {
      final shared = await space('Standup', by: ann);
      await pref(bob, ws, [
        {
          'id': 'f-bob',
          'name': 'Bob',
          'spaceIds': [shared],
        },
      ]);
      await pref(ann, ws, [
        {
          'id': 'f-ann',
          'name': 'Ann',
          'spaceIds': [shared],
        },
      ]);
      await convert();
      expect(await folders.folderOf(ws, shared), 'f-ann');
      expect((await folders.list(ws, bob)).single.spaceIds, isEmpty);
    },
  );

  test('a private space the person cannot share is left unfiled', () async {
    final secret = await space('Secret', by: ann);
    await tuples.deleteTuple(
      ws,
      RebacObject.space(secret),
      'editor',
      RebacSubject.workspaceMembers(ws),
    );
    await pref(bob, ws, [
      {
        'id': 'f-bob',
        'name': 'Bob',
        'spaceIds': [secret],
      },
    ]);
    await convert();
    expect(await folders.folderOf(ws, secret), isNull);
  });

  test(
    'the pass runs once: a preference written later is never read',
    () async {
      await convert();
      expect(
        await global.workspaceRouteDao.meta(
          PersonalSpaceFolderConversion.markerKey,
        ),
        isNotNull,
      );
      await pref(ann, ws, [
        {'id': 'f-late', 'name': 'Late', 'spaceIds': <String>[]},
      ]);
      await convert();
      expect(await folders.list(ws, ann), isEmpty);
    },
  );

  test(
    'unreadable values, strangers and unknown workspaces are dropped',
    () async {
      await pref(ann, ws, 'not json');
      await pref('stranger', ws, [
        {'id': 'f-x', 'name': 'X', 'spaceIds': <String>[]},
      ]);
      await pref(ann, 'gone-workspace', [
        {'id': 'f-y', 'name': 'Y', 'spaceIds': <String>[]},
      ]);
      await convert();
      expect(await folders.list(ws, ann), isEmpty);
      expect(
        await global.userPreferenceDao.getByKeyPrefix('space_folders.'),
        isEmpty,
      );
    },
  );
}
