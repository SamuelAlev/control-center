import 'package:cc_domain/cc_domain.dart'
    show DocumentsNeedOwnerException, NotFoundException, ValidationException;
import 'package:cc_domain/core/domain/authz/rebac_engine.dart';
import 'package:cc_domain/core/domain/authz/rebac_ref.dart';
import 'package:cc_domain/core/domain/entities/workspace_member.dart';
import 'package:cc_domain/core/domain/events/domain_event_bus.dart';
import 'package:cc_domain/core/domain/value_objects/workspace_role.dart';
import 'package:cc_domain/features/documents/domain/services/document_service.dart';
import 'package:cc_domain/features/documents/domain/value_objects/document_permission.dart';
import 'package:cc_persistence/cc_persistence.dart';
import 'package:cc_server_core/src/authz/server_rebac_membership.dart';
import 'package:cc_server_core/src/documents/document_owner_handover.dart';
import 'package:test/test.dart';

import '../helpers/test_database.dart';

/// What happens to a member's documents when they leave the workspace.
void main() {
  late GlobalDatabase global;
  late WorkspaceDatabaseManager dbs;
  late DaoWorkspaceMembershipRepository members;
  late DaoRebacRepository tuples;
  late RebacEngine rebac;
  late DocumentService service;
  late DomainEventBus eventBus;

  final alice = RebacSubject.user('alice');
  final bob = RebacSubject.user('bob');
  final carol = RebacSubject.user('carol');

  Future<void> join(String userId, WorkspaceRole role) => members.upsert(
    WorkspaceMember(
      id: 'm-$userId',
      workspaceId: 'ws1',
      userId: userId,
      role: role,
      joinedAt: DateTime.now().toUtc(),
    ),
  );

  setUp(() async {
    global = createTestGlobalDatabase();
    dbs = createTestWorkspaceDatabases(global: global);
    await seedTestWorkspace(global, dbs, 'ws1');
    members = DaoWorkspaceMembershipRepository(dbs);
    await join('alice', WorkspaceRole.owner);
    await join('bob', WorkspaceRole.member);
    await join('carol', WorkspaceRole.member);
    tuples = DaoRebacRepository(dbs);
    rebac = RebacEngine(
      repository: tuples,
      membership: ServerRebacMembershipLookup(
        members: members,
        agents: DaoAgentRepository(dbs),
        teams: TeamRepositoryImpl(dbs),
      ),
    );
    eventBus = DomainEventBus();
    service = DocumentService(
      repository: DaoDocumentRepository(dbs),
      rebacRepository: tuples,
      rebac: rebac,
      events: eventBus,
    );
  });

  tearDown(() async {
    await dbs.closeAll();
    await global.close();
  });

  Future<String> create(RebacSubject actor, String title) async =>
      (await service.create(workspaceId: 'ws1', actor: actor, title: title)).id;

  Future<List<String>> soleOf(String userId) async => [
    for (final d in await service.listSolelyOwnedBy(
      workspaceId: 'ws1',
      userId: userId,
    ))
      d.title,
  ]..sort();

  Future<bool> can(
    RebacSubject who,
    String documentId,
    DocumentPermission permission,
  ) => rebac.checkDocument('ws1', who, documentId, permission);

  group('the documents only a member owns', () {
    test('are theirs alone, shared or not, in the trash or not', () async {
      await create(bob, 'private');
      final shared = await create(bob, 'shared');
      await service.grant(
        workspaceId: 'ws1',
        actor: bob,
        documentId: shared,
        relation: DocumentRelation.editor,
        subject: carol,
      );
      final trashed = await create(bob, 'trashed');
      await service.delete(workspaceId: 'ws1', actor: bob, documentId: trashed);
      await create(carol, "carol's");

      expect(await soleOf('bob'), ['private', 'shared', 'trashed']);
    });

    test('leave out a document with another owner who stays', () async {
      final coOwned = await create(bob, 'co-owned');
      await service.grant(
        workspaceId: 'ws1',
        actor: bob,
        documentId: coOwned,
        relation: DocumentRelation.owner,
        subject: carol,
      );
      expect(await soleOf('bob'), isEmpty);
      // A co-owner who is no longer a member cannot act on it either.
      await members.remove('ws1', 'carol');
      expect(await soleOf('bob'), ['co-owned']);
    });
  });

  group('handing over what a leaving member alone owns', () {
    test('is refused while a document would be left without an owner, and '
        'changes nothing', () async {
      final doc = await create(bob, 'private');
      await expectLater(
        service.handOverSolelyOwned(
          workspaceId: 'ws1',
          fromUserId: 'bob',
          toUserId: null,
          grantedBy: alice.canonical,
        ),
        throwsA(
          isA<DocumentsNeedOwnerException>()
              .having((e) => e.count, 'count', 1)
              .having((e) => e.code, 'code', 'documents_need_owner'),
        ),
      );
      expect(await can(bob, doc, DocumentPermission.share), isTrue);
    });

    test('hands their documents to the named member, who was not able to '
        'open them before', () async {
      final doc = await create(bob, 'private');
      expect(await can(carol, doc, DocumentPermission.view), isFalse);

      final handed = await service.handOverSolelyOwned(
        workspaceId: 'ws1',
        fromUserId: 'bob',
        toUserId: 'carol',
        grantedBy: alice.canonical,
      );

      expect(handed, 1);
      expect(await can(carol, doc, DocumentPermission.share), isTrue);
      expect(await can(carol, doc, DocumentPermission.delete), isTrue);
      expect(await soleOf('bob'), isEmpty);
    });

    test('makes an editor of the document its owner, not both', () async {
      final doc = await create(bob, 'shared');
      await service.grant(
        workspaceId: 'ws1',
        actor: bob,
        documentId: doc,
        relation: DocumentRelation.editor,
        subject: carol,
      );
      await service.handOverSolelyOwned(
        workspaceId: 'ws1',
        fromUserId: 'bob',
        toUserId: 'carol',
        grantedBy: alice.canonical,
      );
      final held = [
        for (final t in await tuples.tuplesForObject(
          'ws1',
          RebacObject.document(doc),
        ))
          if (t.subject == carol) t.relation,
      ];
      expect(held, ['owner']);
    });

    test('names nobody when nothing is theirs alone', () async {
      final theirs = await create(bob, 'co-owned');
      await service.grant(
        workspaceId: 'ws1',
        actor: bob,
        documentId: theirs,
        relation: DocumentRelation.owner,
        subject: carol,
      );
      final handed = await service.handOverSolelyOwned(
        workspaceId: 'ws1',
        fromUserId: 'bob',
        toUserId: null,
        grantedBy: alice.canonical,
      );
      expect(handed, 0);
    });

    test('and their removal leaves them no grant to come back to', () async {
      final theirs = await create(bob, 'private');
      final carols = await create(carol, "carol's");
      await service.grant(
        workspaceId: 'ws1',
        actor: carol,
        documentId: carols,
        relation: DocumentRelation.editor,
        subject: bob,
      );
      await service.handOverSolelyOwned(
        workspaceId: 'ws1',
        fromUserId: 'bob',
        toUserId: 'carol',
        grantedBy: alice.canonical,
      );
      await members.remove('ws1', 'bob');
      await join('bob', WorkspaceRole.member);

      expect(await can(bob, theirs, DocumentPermission.view), isFalse);
      expect(await can(bob, carols, DocumentPermission.view), isFalse);
      expect(await can(carol, theirs, DocumentPermission.share), isTrue);
    });

    test('refuses a new owner who is not a member, or is the person '
        'leaving', () async {
      await create(bob, 'private');
      for (final heir in const ['stranger', 'bob']) {
        await expectLater(
          service.handOverSolelyOwned(
            workspaceId: 'ws1',
            fromUserId: 'bob',
            toUserId: heir,
            grantedBy: alice.canonical,
          ),
          throwsA(isA<ValidationException>()),
          reason: heir,
        );
      }
      expect(await soleOf('bob'), ['private']);
    });
  });

  group('a removal nobody was asked about', () {
    test('gives the documents to the workspace owner first', () async {
      final doc = await create(bob, 'private');

      final handed = await handDocumentsToWorkspaceOwner(
        documents: service,
        members: members,
        workspaceId: 'ws1',
        userId: 'bob',
      );
      await members.remove('ws1', 'bob');

      expect(handed, 1);
      expect(await can(alice, doc, DocumentPermission.share), isTrue);
      expect(
        (await tuples.tuplesForObject(
          'ws1',
          RebacObject.document(doc),
        )).single.grantedBy,
        kDocumentHandoverByServer,
      );
    });

    test('goes on when the documents cannot be handed over', () async {
      await create(bob, 'private');
      // No owner to take them: the removal is not held up.
      await members.remove('ws1', 'alice');
      expect(
        await handDocumentsToWorkspaceOwner(
          documents: service,
          members: members,
          workspaceId: 'ws1',
          userId: 'bob',
        ),
        0,
      );
    });
  });

  test('a revision is read through its own document only', () async {
    final doc = await service.create(
      workspaceId: 'ws1',
      actor: bob,
      title: 'one',
      content: 'body',
    );
    final other = await create(carol, 'two');
    final revision = await service.getRevision(
      workspaceId: 'ws1',
      actor: bob,
      documentId: doc.id,
      revisionId: doc.currentRevisionId!,
    );
    expect(revision.content, 'body');
    // Carol cannot read Bob's revision by naming a document she can open.
    await expectLater(
      service.getRevision(
        workspaceId: 'ws1',
        actor: carol,
        documentId: other,
        revisionId: doc.currentRevisionId!,
      ),
      throwsA(isA<NotFoundException>()),
    );
    await expectLater(
      service.getRevision(
        workspaceId: 'ws1',
        actor: carol,
        documentId: doc.id,
        revisionId: doc.currentRevisionId!,
      ),
      throwsA(isA<NotFoundException>()),
    );
  });
}
