import 'dart:async';

import 'package:cc_domain/cc_domain.dart'
    show
        NotFoundException,
        SpaceMemoryConflictException,
        SpaceMemoryRefusedException;
import 'package:cc_domain/features/memory/domain/entities/space_memory.dart';
import 'package:cc_persistence/cc_persistence.dart';
import 'package:test/test.dart';

import 'helpers/seed_parents.dart';
import 'helpers/test_database.dart';

/// A space's memory (`space_memories`) and its attachments
/// (`space_memory_attachments`): revisions, limits, what deleting a space, a
/// ticket or a document does to them, and that each workspace sees only its
/// own.
void main() {
  late GlobalDatabase global;
  late WorkspaceDatabaseManager dbs;
  late DaoSpaceMemoryRepository memories;
  final t0 = DateTime.utc(2026, 12, 1, 9);

  Future<void> seedDocument(WorkspaceDatabase db, String id) =>
      db.customStatement(
        'INSERT OR IGNORE INTO documents (id, workspace_id, title, '
        'created_by_type, created_by_id, updated_by_type, updated_by_id) '
        "VALUES (?, ?, ?, 'user', 'u-1', 'user', 'u-1')",
        [id, db.workspaceId, 'Doc $id'],
      );

  setUp(() async {
    global = createTestGlobalDatabase();
    dbs = createTestWorkspaceDatabases(global: global);
    for (final ws in ['w-1', 'w-2']) {
      await seedTestWorkspace(global, dbs, ws);
      final db = dbs.of(ws);
      await seedSpace(db, 'sp-1');
      await seedSpace(db, 'sp-2');
      await seedTicket(db, 't-1');
      await seedTicket(db, 't-2');
      await seedDocument(db, 'd-1');
    }
    memories = DaoSpaceMemoryRepository(dbs);
  });

  tearDown(() async {
    await dbs.closeAll();
    await global.close();
  });

  SpaceMemoryAttachment attachment(
    SpaceMemoryAttachmentKind kind,
    String refId, {
    String spaceId = 'sp-1',
    DateTime? at,
  }) => SpaceMemoryAttachment(
    spaceId: spaceId,
    kind: kind,
    refId: refId,
    addedBy: 'user:u-1',
    addedAt: at ?? t0,
  );

  Future<SpaceMemory> save(
    String content, {
    required int expected,
    String workspaceId = 'w-1',
    String spaceId = 'sp-1',
  }) => memories.save(
    workspaceId: workspaceId,
    spaceId: spaceId,
    content: content,
    expectedRevision: expected,
    updatedBy: 'user:u-1',
    updatedAt: t0,
  );

  test('a space nobody wrote to has an empty memory at revision 0', () async {
    final memory = await memories.get(workspaceId: 'w-1', spaceId: 'sp-1');
    expect(memory, SpaceMemory.empty(workspaceId: 'w-1', spaceId: 'sp-1'));
  });

  test('each save moves the revision one up', () async {
    final first = await save('One.', expected: 0);
    expect(first.revision, 1);
    expect(first.content, 'One.');
    expect(first.updatedBy, 'user:u-1');
    expect(first.updatedAt, t0);
    final second = await save('Two.', expected: 1);
    expect(second.revision, 2);
    expect(
      (await memories.get(workspaceId: 'w-1', spaceId: 'sp-1')).content,
      'Two.',
    );
  });

  test('a save that names a stale revision is refused', () async {
    await save('One.', expected: 0);
    await save('Two.', expected: 1);
    await expectLater(
      save('Stale.', expected: 1),
      throwsA(
        isA<SpaceMemoryConflictException>()
            .having((e) => e.currentRevision, 'currentRevision', 2)
            .having((e) => e.code, 'code', 'space_memory_conflict'),
      ),
    );
    // A first save when someone saved already is a conflict too.
    await expectLater(
      save('First?', expected: 0),
      throwsA(isA<SpaceMemoryConflictException>()),
    );
    // So is a revision the memory never had.
    await expectLater(
      save('Ahead.', expected: 3, spaceId: 'sp-2'),
      throwsA(
        isA<SpaceMemoryConflictException>().having(
          (e) => e.currentRevision,
          'currentRevision',
          0,
        ),
      ),
    );
    expect(
      (await memories.get(workspaceId: 'w-1', spaceId: 'sp-1')).content,
      'Two.',
    );
  });

  test('a space that is not in the workspace is not found', () async {
    await expectLater(
      save('x', expected: 0, spaceId: 'sp-elsewhere'),
      throwsA(isA<NotFoundException>()),
    );
    await expectLater(
      memories.attach(
        workspaceId: 'w-1',
        attachment: attachment(
          SpaceMemoryAttachmentKind.ticket,
          't-1',
          spaceId: 'sp-elsewhere',
        ),
        maxAttachments: 20,
      ),
      throwsA(isA<NotFoundException>()),
    );
    await expectLater(
      memories.attach(
        workspaceId: 'w-1',
        attachment: attachment(SpaceMemoryAttachmentKind.ticket, 't-nope'),
        maxAttachments: 20,
      ),
      throwsA(isA<NotFoundException>()),
    );
  });

  test('attaches once per target, keeps the first, detaches', () async {
    await memories.attach(
      workspaceId: 'w-1',
      attachment: attachment(SpaceMemoryAttachmentKind.ticket, 't-1'),
      maxAttachments: 20,
    );
    final again = await memories.attach(
      workspaceId: 'w-1',
      attachment: SpaceMemoryAttachment(
        spaceId: 'sp-1',
        kind: SpaceMemoryAttachmentKind.ticket,
        refId: 't-1',
        addedBy: 'user:u-2',
        addedAt: t0.add(const Duration(hours: 1)),
      ),
      maxAttachments: 20,
    );
    expect(again.attachments, [
      attachment(SpaceMemoryAttachmentKind.ticket, 't-1'),
    ]);
    final both = await memories.attach(
      workspaceId: 'w-1',
      attachment: attachment(
        SpaceMemoryAttachmentKind.document,
        'd-1',
        at: t0.add(const Duration(minutes: 1)),
      ),
      maxAttachments: 20,
    );
    expect([for (final a in both.attachments) a.refId], ['t-1', 'd-1']);
    // Attaching changes no revision.
    expect(both.revision, 0);
    final left = await memories.detach(
      workspaceId: 'w-1',
      spaceId: 'sp-1',
      kind: SpaceMemoryAttachmentKind.ticket,
      refId: 't-1',
    );
    expect([for (final a in left.attachments) a.refId], ['d-1']);
  });

  test('refuses an attachment past the limit, not a repeat', () async {
    await memories.attach(
      workspaceId: 'w-1',
      attachment: attachment(SpaceMemoryAttachmentKind.ticket, 't-1'),
      maxAttachments: 1,
    );
    await expectLater(
      memories.attach(
        workspaceId: 'w-1',
        attachment: attachment(SpaceMemoryAttachmentKind.ticket, 't-2'),
        maxAttachments: 1,
      ),
      throwsA(
        isA<SpaceMemoryRefusedException>().having(
          (e) => e.code,
          'code',
          SpaceMemoryRefusedException.attachmentsFullKind,
        ),
      ),
    );
    final repeat = await memories.attach(
      workspaceId: 'w-1',
      attachment: attachment(SpaceMemoryAttachmentKind.ticket, 't-1'),
      maxAttachments: 1,
    );
    expect(repeat.attachments, hasLength(1));
  });

  test('deleting a ticket or a document for good removes its attachment, '
      'the trash keeps it', () async {
    await memories.attach(
      workspaceId: 'w-1',
      attachment: attachment(SpaceMemoryAttachmentKind.ticket, 't-1'),
      maxAttachments: 20,
    );
    await memories.attach(
      workspaceId: 'w-1',
      attachment: attachment(SpaceMemoryAttachmentKind.document, 'd-1'),
      maxAttachments: 20,
    );
    final db = dbs.of('w-1');
    await db.customStatement(
      "UPDATE documents SET deleted_at = 1, deleted_by_id = 'u-1' "
      "WHERE id = 'd-1'",
    );
    expect(
      (await memories.get(workspaceId: 'w-1', spaceId: 'sp-1')).attachments,
      hasLength(2),
    );
    await db.ticketDao.deleteTicket('t-1', 'w-1');
    await db.documentDao.hardDelete('w-1', 'd-1');
    expect(
      (await memories.get(workspaceId: 'w-1', spaceId: 'sp-1')).attachments,
      isEmpty,
    );
  });

  test('deleting a space deletes its memory', () async {
    await save('Keep me.', expected: 0);
    await memories.attach(
      workspaceId: 'w-1',
      attachment: attachment(SpaceMemoryAttachmentKind.ticket, 't-1'),
      maxAttachments: 20,
    );
    await dbs.of('w-1').messagingDao.deleteSpaceCascade('sp-1');
    final rows = await dbs
        .of('w-1')
        .customSelect(
          'SELECT (SELECT count(*) FROM space_memories) + '
          '(SELECT count(*) FROM space_memory_attachments) AS n',
        )
        .getSingle();
    expect(rows.read<int>('n'), 0);
  });

  test('a workspace sees only its own memories', () async {
    await save('Workspace one.', expected: 0);
    await memories.attach(
      workspaceId: 'w-1',
      attachment: attachment(SpaceMemoryAttachmentKind.ticket, 't-1'),
      maxAttachments: 20,
    );
    final other = await memories.get(workspaceId: 'w-2', spaceId: 'sp-1');
    expect(other, SpaceMemory.empty(workspaceId: 'w-2', spaceId: 'sp-1'));
    // The same space id in the other workspace is another memory.
    await save('Workspace two.', expected: 0, workspaceId: 'w-2');
    expect(
      (await memories.get(workspaceId: 'w-1', spaceId: 'sp-1')).content,
      'Workspace one.',
    );
  });

  test('a watch follows the text and the attachments', () async {
    final seen = <SpaceMemory>[];
    final sub = memories
        .watch(workspaceId: 'w-1', spaceId: 'sp-1')
        .listen(seen.add);
    addTearDown(sub.cancel);
    await pumpEventQueue();
    await save('One.', expected: 0);
    await pumpEventQueue();
    await memories.attach(
      workspaceId: 'w-1',
      attachment: attachment(SpaceMemoryAttachmentKind.ticket, 't-1'),
      maxAttachments: 20,
    );
    await pumpEventQueue();
    expect(seen.first.revision, 0);
    expect(seen.last.content, 'One.');
    expect(seen.last.attachments, hasLength(1));
  });
}
