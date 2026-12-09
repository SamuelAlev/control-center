import 'dart:async';

import 'package:cc_domain/cc_domain.dart'
    show AuthException, NotFoundException, ValidationException;
import 'package:cc_domain/core/domain/authz/rebac_engine.dart';
import 'package:cc_domain/core/domain/authz/rebac_ref.dart';
import 'package:cc_domain/core/domain/authz/rebac_schema.dart';
import 'package:cc_domain/core/domain/authz/rebac_tuple.dart';
import 'package:cc_domain/core/domain/entities/workspace_member.dart';
import 'package:cc_domain/core/domain/value_objects/workspace_role.dart';
import 'package:cc_domain/features/messaging/domain/entities/space_folder.dart';
import 'package:cc_persistence/cc_persistence.dart';
import 'package:cc_persistence/repositories/dao_space_folder_repository.dart';
import 'package:cc_server_core/src/authz/server_rebac_membership.dart';
import 'package:cc_server_core/src/catalog/pr_data_gate.dart';
import 'package:cc_server_core/src/catalog/space_folder_service.dart';
import 'package:cc_server_core/src/catalog/space_repo_access.dart';
import 'package:test/test.dart';

import '../helpers/test_database.dart';

/// Sidebar folder rules over real workspace persistence, the real engine and
/// the real space read gate.
void main() {
  const ws = 'ws1';
  const otherWs = 'ws2';
  const owner = 'owner-u';
  const ann = 'member-a';
  const bob = 'member-b';

  late GlobalDatabase global;
  late WorkspaceDatabaseManager dbs;
  late DaoRebacRepository tuples;
  late DaoMessagingRepository messaging;
  late RebacEngine engine;
  late SpaceRepoAccess spaceAccess;
  late PrDataGate gate;
  late SpaceFolderService folders;

  setUp(() async {
    global = createTestGlobalDatabase();
    dbs = createTestWorkspaceDatabases(global: global);
    await seedTestWorkspace(global, dbs, ws);
    await seedTestWorkspace(global, dbs, otherWs);
    tuples = DaoRebacRepository(dbs);
    final members = DaoWorkspaceMembershipRepository(dbs);
    final agents = DaoAgentRepository(dbs);
    messaging = DaoMessagingRepository(dbs);
    final now = DateTime.utc(2026, 12);
    for (final (workspaceId, userId, role) in [
      (ws, owner, WorkspaceRole.owner),
      (ws, ann, WorkspaceRole.member),
      (ws, bob, WorkspaceRole.member),
      (otherWs, bob, WorkspaceRole.member),
    ]) {
      await members.upsert(
        WorkspaceMember(
          id: 'm-$workspaceId-$userId',
          workspaceId: workspaceId,
          userId: userId,
          role: role,
          joinedAt: now,
        ),
      );
    }
    engine = RebacEngine(
      repository: tuples,
      membership: ServerRebacMembershipLookup(members: members, agents: agents),
    );
    spaceAccess = SpaceRepoAccess(
      dbs: dbs,
      messaging: messaging,
      workspaces: DaoWorkspaceRepository(global.workspaceRegistryDao, dbs),
      members: members,
      forgeRead:
          ({required workspaceId, required userId, required repoId}) async {},
      rebac: engine,
    );
    gate = PrDataGate(
      reviewSpaces: DaoReviewSpaceRepository(dbs),
      resolve: (workspaceId, userId, {timeout}) =>
          throw StateError('no review space in this test'),
      watch: (workspaceId, userId) => const Stream.empty(),
      spaceRead: spaceAccess,
      rebacChanges: tuples.watchChanges,
    );
    folders = SpaceFolderService(
      folders: DaoSpaceFolderRepository(dbs),
      rebac: tuples,
      engine: engine,
      messaging: messaging,
      isMember: (workspaceId, userId) async =>
          await members.getMember(workspaceId, userId) != null,
      hiddenSpaces: gate.hiddenSpaces,
      watchHiddenSpaces: gate.watchHiddenSpaces,
      requireSpace: gate.requireSpace,
    );
  });

  tearDown(() async {
    await dbs.closeAll();
    await global.close();
  });

  Future<String> openSpace(String name, {String by = ann}) async =>
      (await messaging.createSpace(ws, name, const [], createdByUserId: by)).id;

  /// A space only [by] holds: the workspace seat every new space gets is
  /// removed, as `messaging.createSpace` does for a private one.
  Future<String> privateSpace(String name, {String by = ann}) async {
    final id = await openSpace(name, by: by);
    await tuples.deleteTuple(
      ws,
      RebacObject.space(id),
      'editor',
      RebacSubject.workspaceMembers(ws),
    );
    return id;
  }

  Future<SpaceFolder> folder(String name, {String by = ann}) => folders.create(
    ws,
    by,
    name: name,
    icon: null,
    color: SpaceFolderColor.neutral,
  );

  Future<void> grant(String folderId, String relation, RebacSubject subject) =>
      tuples.writeTuple(
        RebacTuple(
          workspaceId: ws,
          object: RebacObject.spaceFolder(folderId),
          relation: relation,
          subject: subject,
          createdAt: DateTime.utc(2026, 12),
        ),
      );

  Future<bool> can(String userId, String spaceId, String permission) async {
    try {
      await spaceAccess.requirePermission(ws, userId, spaceId, permission);
      return true;
    } on AuthException {
      return false;
    }
  }

  Future<List<String>> names(String userId) async => [
    for (final view in await folders.list(ws, userId)) view.folder.name,
  ];

  group('visibility', () {
    test('a new folder is seen by its creator only', () async {
      await folder('Refactors');
      expect(await names(ann), ['Refactors']);
      expect(await names(bob), isEmpty);
      // An admin can hand it over or remove it, but does not read it.
      expect(await names(owner), isEmpty);
    });

    test('a shared folder appears with what the person may do', () async {
      final f = await folder('Refactors');
      await grant(f.id, 'viewer', RebacSubject.user(bob));
      final view = (await folders.list(ws, bob)).single;
      expect(view.canEdit, isFalse);
      expect(view.canShare, isFalse);
      expect(view.canDelete, isFalse);
      expect(view.shared, isTrue);
      final mine = (await folders.list(ws, ann)).single;
      expect(mine.canEdit, isTrue);
      expect(mine.canShare, isTrue);
      expect(mine.canDelete, isTrue);
    });

    test('someone outside the workspace is refused', () async {
      await folder('Refactors');
      await expectLater(() => folders.list(ws, 'stranger'), throwsA(isA<AuthException>()));
      await expectLater(
        () => folders.create(
          ws,
          'stranger',
          name: 'Mine',
          icon: null,
          color: SpaceFolderColor.neutral,
        ),
        throwsA(isA<AuthException>()),
      );
    });

    test('a folder of another workspace is not reachable by id', () async {
      final f = await folder('Refactors');
      await expectLater(
        () => folders.update(
          otherWs,
          bob,
          f.id,
          name: 'Taken',
          icon: null,
          color: SpaceFolderColor.neutral,
        ),
        throwsA(isA<AuthException>()),
      );
      await expectLater(
        () => folders.delete(otherWs, bob, f.id),
        throwsA(isA<AuthException>()),
      );
      expect(await names(ann), ['Refactors']);
    });
  });

  group('inheritance', () {
    test('a folder viewer reads the private space inside, and cannot post', () async {
      final space = await privateSpace('Secret plan');
      final f = await folder('Plans');
      await folders.moveSpace(ws, ann, space, f.id, keepAudience: false);
      expect(await can(bob, space, 'view'), isFalse);

      await grant(f.id, 'viewer', RebacSubject.user(bob));
      expect(await can(bob, space, 'view'), isTrue);
      expect(await can(bob, space, 'post'), isFalse);
      expect(await can(bob, space, 'share'), isFalse);
      expect(await can(bob, space, 'delete'), isFalse);
      expect((await folders.list(ws, bob)).single.spaceIds, [space]);
      expect(await gate.hiddenSpaces(ws, bob), isNot(contains(space)));
    });

    test('a folder editor posts in the spaces inside', () async {
      final space = await privateSpace('Secret plan');
      final f = await folder('Plans');
      await folders.moveSpace(ws, ann, space, f.id, keepAudience: false);
      await grant(f.id, 'editor', RebacSubject.user(bob));
      expect(await can(bob, space, 'post'), isTrue);
      expect(await can(bob, space, 'share'), isFalse);
    });

    test('revoking the folder grant ends the access', () async {
      final space = await privateSpace('Secret plan');
      final f = await folder('Plans');
      await folders.moveSpace(ws, ann, space, f.id, keepAudience: false);
      await grant(f.id, 'viewer', RebacSubject.user(bob));
      expect(await can(bob, space, 'view'), isTrue);

      await tuples.deleteTuple(
        ws,
        RebacObject.spaceFolder(f.id),
        'viewer',
        RebacSubject.user(bob),
      );
      expect(await can(bob, space, 'view'), isFalse);
      expect(await names(bob), isEmpty);
    });

    test('moving the space out ends the access', () async {
      final space = await privateSpace('Secret plan');
      final f = await folder('Plans');
      await folders.moveSpace(ws, ann, space, f.id, keepAudience: false);
      await grant(f.id, 'editor', RebacSubject.user(bob));
      await folders.moveSpace(ws, ann, space, null, keepAudience: false);
      expect(await can(bob, space, 'view'), isFalse);
      expect(await gate.hiddenSpaces(ws, bob), contains(space));
    });

    test('deleting the folder ends the access and keeps the space', () async {
      final space = await privateSpace('Secret plan');
      final f = await folder('Plans');
      await folders.moveSpace(ws, ann, space, f.id, keepAudience: false);
      await grant(f.id, 'editor', RebacSubject.user(bob));

      await folders.delete(ws, ann, f.id);
      expect(await messaging.spaceExists(ws, space), isTrue);
      expect(await can(bob, space, 'view'), isFalse);
      expect(await can(ann, space, 'view'), isTrue);
      expect(await folders.folderOf(ws, space), isNull);
      expect(
        await tuples.tuplesForObject(ws, RebacObject.spaceFolder(f.id)),
        isEmpty,
      );
    });

    test('a live hidden-space watch follows a revoke', () async {
      final space = await privateSpace('Secret plan');
      final f = await folder('Plans');
      await folders.moveSpace(ws, ann, space, f.id, keepAudience: false);
      await grant(f.id, 'viewer', RebacSubject.user(bob));

      final seen = <bool>[];
      final sub = gate
          .watchHiddenSpaces(ws, bob)
          .listen((hidden) => seen.add(hidden.contains(space)));
      addTearDown(sub.cancel);
      await pumpUntil(() => seen.isNotEmpty);
      expect(seen.last, isFalse);

      await folders.delete(ws, ann, f.id);
      await pumpUntil(() => seen.last);
      expect(seen.last, isTrue);
    });

    test('a folder cannot be shared with a team or an agent', () {
      for (final subject in [
        RebacSubject.teamMembers('t1'),
        RebacSubject.agent('a1'),
      ]) {
        expect(
          () => RebacSchema.standard.validateGrantSubject(
            ws,
            'space_folder',
            'viewer',
            subject,
          ),
          throwsA(isA<ValidationException>()),
        );
      }
      RebacSchema.standard.validateGrantSubject(
        ws,
        'space_folder',
        'viewer',
        RebacSubject.workspaceMembers(ws),
      );
    });
  });

  group('filing', () {
    test('needs edit on the target folder', () async {
      final space = await openSpace('Standup');
      final f = await folder('Mine');
      await grant(f.id, 'viewer', RebacSubject.user(bob));
      await expectLater(
        () => folders.moveSpace(ws, bob, space, f.id, keepAudience: false),
        throwsA(
          isA<AuthException>().having(
            (e) => e.code,
            'code',
            SpaceFolderRefusals.denied,
          ),
        ),
      );
      // A folder the person cannot see answers the same.
      final hidden = await folder('Hidden', by: owner);
      await expectLater(
        () => folders.moveSpace(ws, bob, space, hidden.id, keepAudience: false),
        throwsA(
          isA<AuthException>().having(
            (e) => e.code,
            'code',
            SpaceFolderRefusals.denied,
          ),
        ),
      );
    });

    test('an open space is filed by any member with a folder', () async {
      final space = await openSpace('Standup', by: ann);
      final f = await folder('Bob things', by: bob);
      await folders.moveSpace(ws, bob, space, f.id, keepAudience: false);
      expect((await folders.list(ws, bob)).single.spaceIds, [space]);
    });

    test('a filed space leaves only by the folder editor or the space sharer', () async {
      final space = await openSpace('Standup', by: owner);
      final annFolder = await folder('Ann things');
      await folders.moveSpace(ws, ann, space, annFolder.id, keepAudience: false);
      final bobFolder = await folder('Bob things', by: bob);
      await expectLater(
        () => folders.moveSpace(ws, bob, space, bobFolder.id, keepAudience: false),
        throwsA(
          isA<AuthException>().having(
            (e) => e.code,
            'code',
            SpaceFolderRefusals.locked,
          ),
        ),
      );
      expect(await folders.folderOf(ws, space), annFolder.id);
      // The space's owner may always take it out.
      await folders.moveSpace(ws, owner, space, null, keepAudience: false);
      expect(await folders.folderOf(ws, space), isNull);
    });

    test('a private space is filed only by someone who can share it', () async {
      final space = await privateSpace('Secret plan', by: ann);
      await tuples.writeTuple(
        RebacTuple(
          workspaceId: ws,
          object: RebacObject.space(space),
          relation: 'viewer',
          subject: RebacSubject.user(bob),
          createdAt: DateTime.utc(2026, 12),
        ),
      );
      final bobFolder = await folder('Bob things', by: bob);
      await grant(bobFolder.id, 'viewer', RebacSubject.workspaceMembers(ws));
      await expectLater(
        () => folders.moveSpace(ws, bob, space, bobFolder.id, keepAudience: false),
        throwsA(
          isA<AuthException>().having(
            (e) => e.code,
            'code',
            SpaceFolderRefusals.needsShare,
          ),
        ),
      );
      expect(await can(owner, space, 'view'), isFalse);
    });

    test('an agent never makes a move that changes who reads a space', () async {
      final space = await privateSpace('Secret plan', by: ann);
      final f = await folder('Plans');
      await expectLater(
        () => folders.moveSpace(ws, ann, space, f.id, keepAudience: true),
        throwsA(
          isA<AuthException>().having(
            (e) => e.code,
            'code',
            SpaceFolderRefusals.needsPerson,
          ),
        ),
      );
      final open = await openSpace('Standup');
      await folders.moveSpace(ws, ann, open, f.id, keepAudience: true);
      expect(await folders.folderOf(ws, open), f.id);
    });

    test('a space the person cannot read is refused', () async {
      final space = await privateSpace('Secret plan', by: ann);
      final f = await folder('Bob things', by: bob);
      await expectLater(
        () => folders.moveSpace(ws, bob, space, f.id, keepAudience: false),
        throwsA(isA<AuthException>()),
      );
      await expectLater(
        () => folders.moveSpace(ws, bob, 'no-such-space', f.id, keepAudience: false),
        throwsA(isA<NotFoundException>()),
      );
    });

    test('a list leaves out the filed spaces a person cannot read', () async {
      final shown = await openSpace('Standup');
      final f = await folder('Plans');
      await folders.moveSpace(ws, ann, shown, f.id, keepAudience: false);
      await grant(f.id, 'viewer', RebacSubject.user(bob));
      // A tuple naming a deleted space is not listed either.
      final gone = await openSpace('Gone');
      await folders.moveSpace(ws, ann, gone, f.id, keepAudience: false);
      await messaging.deleteSpace(ws, gone);
      expect((await folders.list(ws, bob)).single.spaceIds, [shown]);
    });
  });

  group('changing a folder', () {
    test('a viewer cannot rename or delete; an editor renames', () async {
      final f = await folder('Plans');
      await grant(f.id, 'viewer', RebacSubject.user(bob));
      Future<void> rename(String userId) => folders.update(
        ws,
        userId,
        f.id,
        name: 'Renamed',
        icon: SpaceFolderIcon(kind: SpaceFolderIconKind.glyph, value: 'rocket'),
        // A picked colour, kept as it was stored.
        color: SpaceFolderColor.custom(0x3366CC),
      );
      await expectLater(() => rename(bob), throwsA(isA<AuthException>()));
      await expectLater(() => folders.delete(ws, bob, f.id), throwsA(isA<AuthException>()));

      await tuples.replaceForObjectAndSubject(
        ws,
        RebacObject.spaceFolder(f.id),
        RebacSubject.user(bob),
        clearRelations: const ['owner', 'editor', 'viewer'],
        newRelation: 'editor',
      );
      await rename(bob);
      final view = (await folders.list(ws, ann)).single;
      expect(view.folder.name, 'Renamed');
      expect(view.folder.icon?.value, 'rocket');
      expect(view.folder.color.name, '#3366cc');
      await expectLater(() => folders.delete(ws, bob, f.id), throwsA(isA<AuthException>()));
    });

    test('an admin deletes a folder they cannot read', () async {
      final f = await folder('Plans');
      await folders.delete(ws, owner, f.id);
      expect(await names(ann), isEmpty);
    });

    test('a blank or oversized name is a validation refusal', () async {
      await expectLater(
        () => folder('   '),
        throwsA(isA<ValidationException>()),
      );
      await expectLater(
        () => folder('x' * (SpaceFolder.maxNameLength + 1)),
        throwsA(isA<ValidationException>()),
      );
    });
  });

  test('the watch re-emits when a folder is shared', () async {
    final f = await folder('Plans');
    final seen = <List<String>>[];
    final sub = folders
        .watch(ws, bob)
        .listen((views) => seen.add([for (final v in views) v.folder.name]));
    addTearDown(sub.cancel);
    await pumpUntil(() => seen.isNotEmpty);
    expect(seen.last, isEmpty);

    await grant(f.id, 'viewer', RebacSubject.user(bob));
    await pumpUntil(() => seen.last.isNotEmpty);
    expect(seen.last, ['Plans']);
  });
}

/// Waits for [done], yielding to the event loop, for at most five seconds.
Future<void> pumpUntil(bool Function() done) async {
  final deadline = DateTime.now().add(const Duration(seconds: 5));
  while (!done()) {
    if (DateTime.now().isAfter(deadline)) {
      fail('condition not reached');
    }
    await Future<void>.delayed(const Duration(milliseconds: 10));
  }
}
