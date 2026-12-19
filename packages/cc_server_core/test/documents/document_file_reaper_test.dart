import 'dart:io';
import 'dart:typed_data';

import 'package:cc_domain/core/domain/authz/rebac_engine.dart';
import 'package:cc_domain/core/domain/authz/rebac_ref.dart';
import 'package:cc_domain/core/domain/entities/workspace_member.dart';
import 'package:cc_domain/core/domain/events/document_events.dart';
import 'package:cc_domain/core/domain/events/domain_event_bus.dart';
import 'package:cc_domain/core/domain/repositories/file_catalog_repository.dart';
import 'package:cc_domain/core/domain/value_objects/workspace_role.dart';
import 'package:cc_domain/features/documents/domain/entities/document.dart';
import 'package:cc_domain/features/documents/domain/repositories/document_repository.dart';
import 'package:cc_domain/features/documents/domain/services/document_service.dart';
import 'package:cc_domain/features/documents/domain/value_objects/document_kind.dart';
import 'package:cc_infra/cc_infra.dart' show BlobStore, blobHashOf;
import 'package:cc_persistence/cc_persistence.dart';
import 'package:cc_server_core/src/authz/server_rebac_membership.dart';
import 'package:cc_server_core/src/documents/document_file_reaper.dart';
import 'package:drift/drift.dart' show Variable;
import 'package:test/test.dart';

import '../helpers/test_database.dart';

void main() {
  late Directory dir;
  late GlobalDatabase global;
  late WorkspaceDatabaseManager dbs;
  late FileCatalogRepository catalog;
  late DocumentRepository documents;
  late BlobStore blobs;

  setUp(() {
    dir = Directory.systemTemp.createTempSync('reaper');
    global = createTestGlobalDatabase();
    dbs = createTestWorkspaceDatabases(global: global);
    catalog = DaoFileCatalogRepository(dbs);
    documents = DaoDocumentRepository(dbs);
    blobs = BlobStore(workspaceDir: (ws) => '${dir.path}/$ws');
    addTearDown(() async {
      await dbs.closeAll();
      await global.close();
      dir.deleteSync(recursive: true);
    });
  });

  DocumentFileReaper reaper({
    Duration grace = Duration.zero,
    Duration settle = Duration.zero,
  }) => DocumentFileReaper(
    documents: documents,
    catalog: catalog,
    blobs: blobs,
    grace: grace,
    settle: settle,
  );

  /// Uploads [text] as [user] would drop a file, an hour ago.
  Future<({String ref, String fileId})> upload(
    String text, {
    String user = 'alice',
    String ws = 'ws',
    bool justNow = false,
  }) async {
    final stored = await blobs.putUpload(
      ws,
      Uint8List.fromList(text.codeUnits),
      mediaType: 'image/png',
      register: (blob, owned) async {
        final file = await catalog.createUpload(
          workspaceId: ws,
          uploaderUserId: user,
          name: 'pic.png',
          path: blob.ref,
          mediaType: blob.mediaType,
          bytes: blob.bytes,
          ownedBytes: owned,
        );
        return (ref: blob.ref, fileId: file.id);
      },
    );
    if (!justNow) {
      await dbs.of(ws).customStatement(
        'UPDATE catalog_files SET created_at = created_at - 3600 '
        'WHERE id = ?',
        [stored!.fileId],
      );
    }
    return stored!;
  }

  Future<void> body(
    String id,
    String content, {
    String ws = 'ws',
    bool trashed = false,
  }) {
    final now = DateTime.now().toUtc();
    return documents.upsert(
      Document(
        id: id,
        workspaceId: ws,
        kind: DocumentKind.canvas,
        title: 'Board',
        content: content,
        createdByType: 'user',
        createdById: 'alice',
        updatedByType: 'user',
        updatedById: 'alice',
        deletedAt: trashed ? now : null,
        createdAt: now,
        updatedAt: now,
      ),
    );
  }

  bool stored(String ref, {String ws = 'ws'}) =>
      blobs.fileFor(ws, blobHashOf(ref)!) != null;

  Future<String> stateOf(String fileId) async =>
      (await dbs
              .of('ws')
              .customSelect(
                'SELECT state FROM catalog_files WHERE id = ?',
                variables: [Variable<String>(fileId)],
              )
              .getSingle())
          .read<String>('state');

  test('a file no document shows is deleted, bytes and all', () async {
    final file = await upload('one');
    await body('d1', '{"nodes":[],"edges":[]}');
    expect(await reaper().release('ws', file.ref), isTrue);
    expect(stored(file.ref), isFalse);
    expect(await stateOf(file.fileId), 'discarded');
    // Again is nothing.
    expect(await reaper().release('ws', file.ref), isFalse);
  });

  test('a file another document shows, even one in the trash, stays', () async {
    final file = await upload('two');
    await body('d1', '{"nodes":[],"edges":[]}');
    await body(
      'd2',
      '{"nodes":[{"type":"file","file":"${file.ref}"}]}',
      trashed: true,
    );
    expect(await reaper().release('ws', file.ref), isFalse);
    expect(stored(file.ref), isTrue);
    expect(await stateOf(file.fileId), 'draft');
  });

  test('a file that is a board\'s preview picture stays', () async {
    final file = await upload('preview');
    final now = DateTime.now().toUtc();
    await documents.upsert(
      Document(
        id: 'd1',
        workspaceId: 'ws',
        kind: DocumentKind.canvas,
        title: 'Board',
        previewBlobRef: file.ref,
        createdByType: 'user',
        createdById: 'alice',
        updatedByType: 'user',
        updatedById: 'alice',
        createdAt: now,
        updatedAt: now,
      ),
    );
    expect(await reaper().release('ws', file.ref), isFalse);
    expect(stored(file.ref), isTrue);
  });

  test('a file a message holds keeps its bytes', () async {
    final file = await upload('three');
    await catalog.claim('ws', 'alice', [(fileId: file.fileId, path: file.ref)]);
    expect(await reaper().release('ws', file.ref), isFalse);
    expect(stored(file.ref), isTrue);
    expect(await stateOf(file.fileId), 'attached');
  });

  test('an upload too new to have been saved is left alone', () async {
    final file = await upload('four', justNow: true);
    expect(
      await reaper(settle: const Duration(minutes: 10)).release('ws', file.ref),
      isFalse,
    );
    expect(stored(file.ref), isTrue);
    expect(await stateOf(file.fileId), 'draft');
  });

  test('another workspace showing the same bytes does not hold them here, '
      'and loses nothing', () async {
    final here = await upload('five');
    final there = await upload('five', ws: 'other');
    await body('x', '{"nodes":[{"file":"${there.ref}"}]}', ws: 'other');
    expect(here.ref, there.ref);
    expect(await reaper().release('ws', here.ref), isTrue);
    expect(stored(here.ref), isFalse);
    expect(stored(there.ref, ws: 'other'), isTrue);
  });

  test('a save that takes a file out of a body, and a document deleted for '
      'good, say which files were let go of', () async {
    await seedTestWorkspace(global, dbs, 'ws1');
    final members = DaoWorkspaceMembershipRepository(dbs);
    await members.upsert(
      WorkspaceMember(
        id: 'm-alice',
        workspaceId: 'ws1',
        userId: 'alice',
        role: WorkspaceRole.owner,
        joinedAt: DateTime.now().toUtc(),
      ),
    );
    final tuples = DaoRebacRepository(dbs);
    final bus = DomainEventBus();
    addTearDown(bus.dispose);
    final dropped = <Set<String>>[];
    bus.on<DocumentFilesDropped>().listen((e) => dropped.add(e.refs));
    final service = DocumentService(
      repository: documents,
      rebacRepository: tuples,
      rebac: RebacEngine(
        repository: tuples,
        membership: ServerRebacMembershipLookup(
          members: members,
          agents: DaoAgentRepository(dbs),
          teams: TeamRepositoryImpl(dbs),
        ),
      ),
      events: bus,
    );
    final alice = RebacSubject.user('alice');
    final a = 'blob:sha256:${'a' * 64}';
    final b = 'blob:sha256:${'b' * 64}';
    String board(List<String> files) =>
        '{"nodes":[${[for (final (i, f) in files.indexed) '{"id":"n$i","type":"file","file":"$f","x":0,"y":0,"width":10,"height":10}'].join(',')}],"edges":[]}';
    Future<void> turn() => Future<void>.delayed(Duration.zero);

    final doc = await service.create(
      workspaceId: 'ws1',
      actor: alice,
      title: 'Board',
      kind: DocumentKind.canvas,
      content: board([a, b]),
    );
    Future<void> save(String content) => service.update(
      workspaceId: 'ws1',
      actor: alice,
      documentId: doc.id,
      content: content,
    );

    // Renamed, or a node moved: nothing was let go of.
    await service.update(
      workspaceId: 'ws1',
      actor: alice,
      documentId: doc.id,
      title: 'Renamed',
    );
    await save(board([b, a]));
    await turn();
    expect(dropped, isEmpty);

    // One of two nodes that show the same file is deleted: it is still shown.
    await save(board([a, b, b]));
    await save(board([a, b]));
    await turn();
    expect(dropped, isEmpty);

    await save(board([a]));
    await turn();
    expect(dropped, [
      {b},
    ]);

    // A picture taken out of a text stays with the text's history.
    final text = await service.create(
      workspaceId: 'ws1',
      actor: alice,
      title: 'Notes',
      content: '![]($a)',
    );
    await service.update(
      workspaceId: 'ws1',
      actor: alice,
      documentId: text.id,
      content: 'no picture',
    );
    await turn();
    expect(dropped, hasLength(1));

    // In the trash it still holds its file; deleted for good it does not.
    await service.delete(workspaceId: 'ws1', actor: alice, documentId: doc.id);
    await turn();
    expect(dropped, hasLength(1));
    await service.delete(
      workspaceId: 'ws1',
      actor: alice,
      documentId: doc.id,
      permanent: true,
    );
    await turn();
    expect(dropped.last, {a});
  });

  test('a dropped file waits: put back in time it stays, otherwise it '
      'goes', () async {
    final bus = DomainEventBus();
    addTearDown(bus.dispose);
    final kept = await upload('six');
    final gone = await upload('seven');
    await body('d1', '{"nodes":[]}');
    final r = reaper(grace: const Duration(milliseconds: 150))..listen(bus);
    addTearDown(r.dispose);
    bus.publish(
      DocumentFilesDropped(
        workspaceId: 'ws',
        documentId: 'd1',
        refs: {kept.ref, gone.ref},
        occurredAt: DateTime.now(),
      ),
    );
    await Future<void>.delayed(Duration.zero);
    expect(r.waiting, 2);
    expect(stored(gone.ref), isTrue, reason: 'not at once');
    // The delete is undone and saved.
    await body('d1', '{"nodes":[{"file":"${kept.ref}"}]}');
    await Future<void>.delayed(const Duration(milliseconds: 400));
    expect(r.waiting, 0);
    expect(stored(kept.ref), isTrue);
    expect(stored(gone.ref), isFalse);
  });
}
