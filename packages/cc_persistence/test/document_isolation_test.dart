import 'package:cc_domain/cc_domain.dart' show ConcurrencyConflictException;
import 'package:cc_domain/core/domain/authz/rebac_ref.dart';
import 'package:cc_domain/core/domain/authz/rebac_tuple.dart';
import 'package:cc_domain/features/documents/domain/entities/document.dart';
import 'package:cc_domain/features/documents/domain/entities/document_access.dart';
import 'package:cc_domain/features/documents/domain/entities/document_revision.dart';
import 'package:cc_domain/features/documents/domain/entities/document_user_prefs.dart';
import 'package:cc_domain/features/documents/domain/value_objects/document_kind.dart';
import 'package:cc_persistence/cc_persistence.dart';
import 'package:test/test.dart';

import 'helpers/test_database.dart';

void main() {
  late GlobalDatabase global;
  late WorkspaceDatabaseManager dbs;

  setUp(() async {
    global = createTestGlobalDatabase();
    dbs = createTestWorkspaceDatabases(global: global);
    await seedTestWorkspace(global, dbs, 'w1');
    await seedTestWorkspace(global, dbs, 'w2');
  });

  tearDown(() async {
    await dbs.closeAll();
    await global.close();
  });

  group('DocumentDao & RebacDao workspace isolation + FTS5', () {
    test('FTS5 indexes documents on insert/update and isolates by workspace', () async {
      final db1 = dbs.of('w1');
      final db2 = dbs.of('w2');
      final now = DateTime.now().toUtc();
      await db1.documentDao.upsert(
        DocumentsTableCompanion.insert(
          id: 'd1',
          workspaceId: 'w1',
          kind: const Value('text'),
          title: 'Zanzibar Architecture',
          content: const Value('ReBAC tuples and inheritance'),
          createdByType: 'user',
          createdById: 'u1',
          updatedByType: 'user',
          updatedById: 'u1',
          createdAt: Value(now),
          updatedAt: Value(now),
        ),
      );
      await db2.documentDao.upsert(
        DocumentsTableCompanion.insert(
          id: 'd2',
          workspaceId: 'w2',
          kind: const Value('text'),
          title: 'Zanzibar Secret',
          content: const Value('Foreign workspace doc'),
          createdByType: 'user',
          createdById: 'u9',
          updatedByType: 'user',
          updatedById: 'u9',
          createdAt: Value(now),
          updatedAt: Value(now),
        ),
      );

      final hitsW1 = await db1.documentDao.search('w1', 'zanzibar');
      expect(hitsW1.map((d) => d.id), ['d1']);

      final hitsW2 = await db2.documentDao.search('w2', 'zanzibar');
      expect(hitsW2.map((d) => d.id), ['d2']);

      // Update title/content and verify FTS5 update trigger updates the index.
      await db1.documentDao.upsert(
        DocumentsTableCompanion.insert(
          id: 'd1',
          workspaceId: 'w1',
          kind: const Value('text'),
          title: 'Markdraw Canvas Guide',
          content: const Value('Drawing diagrams with markdown'),
          createdByType: 'user',
          createdById: 'u1',
          updatedByType: 'user',
          updatedById: 'u1',
          createdAt: Value(now),
          updatedAt: Value(now),
        ),
      );

      expect(await db1.documentDao.search('w1', 'zanzibar'), isEmpty);
      expect(
        (await db1.documentDao.search('w1', 'markdraw')).map((d) => d.id),
        ['d1'],
      );
    });

    test('duplicate revision number throws ConcurrencyConflictException via repository', () async {
      final repo = DaoDocumentRepository(dbs);
      final now = DateTime.now().toUtc();
      await repo.upsert(
        Document(
          id: 'd1',
          workspaceId: 'w1',
          kind: DocumentKind.text,
          title: 'Doc 1',
          createdByType: 'user',
          createdById: 'u1',
          updatedByType: 'user',
          updatedById: 'u1',
          createdAt: now,
          updatedAt: now,
        ),
      );
      await repo.addRevision(
        DocumentRevision(
          id: 'r1',
          documentId: 'd1',
          workspaceId: 'w1',
          revisionNumber: 1,
          title: 'Doc 1',
          content: 'first',
          authorType: 'user',
          authorId: 'u1',
          createdAt: now,
        ),
      );
      await expectLater(
        repo.addRevision(
          DocumentRevision(
            id: 'r2',
            documentId: 'd1',
            workspaceId: 'w1',
            revisionNumber: 1,
            title: 'Doc 1',
            content: 'race',
            authorType: 'user',
            authorId: 'u1',
            createdAt: now,
          ),
        ),
        throwsA(isA<ConcurrencyConflictException>()),
      );
    });

    test('ReBAC tuple upsert deduplicates and replaceRelation swaps parent atomically', () async {
      final rebacRepo = DaoRebacRepository(dbs);
      final now = DateTime.now().toUtc();

      final tuple = RebacTuple(
        workspaceId: 'w1',
        object: RebacObject.document('d1'),
        relation: 'viewer',
        subject: RebacSubject.user('u2'),
        grantedBy: 'user:u1',
        createdAt: now,
      );
      await rebacRepo.writeTuple(tuple);
      await rebacRepo.writeTuple(tuple);

      final loaded = await rebacRepo.tuplesForObject(
        'w1',
        RebacObject.document('d1'),
      );
      expect(loaded, hasLength(1));
      expect(
        await rebacRepo.tuplesForObject('w2', RebacObject.document('d1')),
        isEmpty,
      );

      await rebacRepo.replaceRelation(
        'w1',
        RebacObject.document('d1'),
        'parent',
        RebacSubject.document('p1'),
      );
      await rebacRepo.replaceRelation(
        'w1',
        RebacObject.document('d1'),
        'parent',
        RebacSubject.document('p2'),
      );
      final afterMove = await rebacRepo.tuplesForObject(
        'w1',
        RebacObject.document('d1'),
      );
      final parents = afterMove.where((t) => t.relation == 'parent').toList();
      expect(parents, hasLength(1));
      expect(parents.single.subject.id, 'p2');
    });

    test('LIKE fallback escapes % and _ wildcards literally', () async {
      final db = dbs.of('w1');
      final now = DateTime.now().toUtc();
      await db.documentDao.upsert(
        DocumentsTableCompanion.insert(
          id: 'd-literal',
          workspaceId: 'w1',
          kind: const Value('text'),
          title: '100% done',
          createdByType: 'user',
          createdById: 'u1',
          updatedByType: 'user',
          updatedById: 'u1',
          createdAt: Value(now),
          updatedAt: Value(now),
        ),
      );
      await db.documentDao.upsert(
        DocumentsTableCompanion.insert(
          id: 'd-plain',
          workspaceId: 'w1',
          kind: const Value('text'),
          title: 'Plain title',
          createdByType: 'user',
          createdById: 'u1',
          updatedByType: 'user',
          updatedById: 'u1',
          createdAt: Value(now),
          updatedAt: Value(now),
        ),
      );

      final pctHits = await db.documentDao.search('w1', '%');
      expect(pctHits.map((d) => d.id), ['d-literal']);

      final underHits = await db.documentDao.search('w1', '_');
      expect(underHits, isEmpty);
    });

    test('a coalesced revision is re-keyed, a failed unit leaves nothing behind, and prefs wake the watch', () async {
      final repo = DaoDocumentRepository(dbs);
      final rebacRepo = DaoRebacRepository(dbs);
      final now = DateTime.now().toUtc();
      Document doc(String id) => Document(
        id: id,
        workspaceId: 'w1',
        kind: DocumentKind.text,
        title: 'Doc $id',
        createdByType: 'user',
        createdById: 'u1',
        updatedByType: 'user',
        updatedById: 'u1',
        createdAt: now,
        updatedAt: now,
      );
      await repo.upsert(doc('d1'));
      await repo.addRevision(
        DocumentRevision(
          id: 'r1',
          documentId: 'd1',
          workspaceId: 'w1',
          revisionNumber: 1,
          title: 'Doc d1',
          content: 'first',
          authorType: 'user',
          authorId: 'u1',
          createdAt: now,
        ),
      );

      await repo.updateRevisionContent(
        'w1',
        'r1',
        title: 'Doc d1',
        content: 'second',
        newId: 'r1-rotated',
      );
      expect(await repo.getRevisionById('w1', 'r1'), isNull);
      final head = await repo.getLatestRevision('w1', 'd1');
      expect(head!.id, 'r1-rotated');
      expect(head.content, 'second');
      expect(head.revisionNumber, 1);

      // The row and its owner tuple commit together or not at all.
      await expectLater(
        repo.transaction('w1', () async {
          await repo.upsert(doc('d2'));
          await rebacRepo.writeTuple(
            RebacTuple(
              workspaceId: 'w1',
              object: RebacObject.document('d2'),
              relation: 'owner',
              subject: RebacSubject.user('u1'),
              createdAt: now,
            ),
          );
          throw StateError('interrupted');
        }),
        throwsStateError,
      );
      expect(await repo.getById('w1', 'd2'), isNull);
      expect(
        await rebacRepo.tuplesForObject('w1', RebacObject.document('d2')),
        isEmpty,
      );

      var emissions = 0;
      final sub = repo.watchWorkspaceChanges('w1').listen((_) => emissions++);
      await pumpEventQueue();
      final before = emissions;
      await repo.upsertUserPrefs(
        const DocumentUserPrefs(
          documentId: 'd1',
          workspaceId: 'w1',
          userId: 'u1',
          favorited: true,
        ),
      );
      await pumpEventQueue();
      expect(emissions, greaterThan(before));
      await sub.cancel();
    });

    test('listByWorkspace carries no body, only the head of a text body', () async {
      final repo = DaoDocumentRepository(dbs);
      final now = DateTime.now().toUtc();
      final longText = 'A' * 6000;
      await repo.upsert(
        Document(
          id: 'doc-long-text',
          workspaceId: 'w1',
          kind: DocumentKind.text,
          title: 'Long Text',
          content: longText,
          createdByType: 'user',
          createdById: 'u1',
          updatedByType: 'user',
          updatedById: 'u1',
          createdAt: now,
          updatedAt: now,
        ),
      );
      await repo.upsert(
        Document(
          id: 'doc-canvas',
          workspaceId: 'w1',
          kind: DocumentKind.canvas,
          title: 'Heavy Canvas',
          content: '{"elements":[1,2,3]}',
          createdByType: 'user',
          createdById: 'u1',
          updatedByType: 'user',
          updatedById: 'u1',
          createdAt: now,
          updatedAt: now,
        ),
      );

      final listed = await repo.listByWorkspace('w1');
      final textItem = listed.firstWhere(
        (h) => h.document.id == 'doc-long-text',
      );
      final canvasItem = listed.firstWhere(
        (h) => h.document.id == 'doc-canvas',
      );
      expect(textItem.document.content, isEmpty);
      expect(textItem.bodyHead, 'A' * kDocumentHeadMaxLength);
      expect(textItem.document.title, 'Long Text');
      expect(canvasItem.document.content, isEmpty);
      expect(canvasItem.bodyHead, isEmpty);

      final fullText = await repo.getById('w1', 'doc-long-text');
      final fullCanvas = await repo.getById('w1', 'doc-canvas');
      expect(fullText!.content, longText);
      expect(fullCanvas!.content, '{"elements":[1,2,3]}');
    });
  });
}
