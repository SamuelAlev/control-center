import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:cc_domain/cc_domain.dart'
    show
        ConcurrencyConflictException,
        DocumentPermissionDeniedException,
        NotFoundException,
        ValidationException;
import 'package:cc_domain/core/domain/authz/rebac_engine.dart';
import 'package:cc_domain/core/domain/authz/rebac_ref.dart';
import 'package:cc_domain/core/domain/entities/agent.dart';
import 'package:cc_domain/core/domain/entities/agent_run_log.dart';
import 'package:cc_domain/core/domain/entities/workspace_member.dart';
import 'package:cc_domain/core/domain/events/domain_event_bus.dart';
import 'package:cc_domain/core/domain/value_objects/agent_skills.dart';
import 'package:cc_domain/core/domain/value_objects/wake_context.dart';
import 'package:cc_domain/core/domain/value_objects/workspace_role.dart';
import 'package:cc_domain/features/documents/domain/services/document_service.dart';
import 'package:cc_domain/features/documents/domain/value_objects/document_icon.dart';
import 'package:cc_domain/features/documents/domain/value_objects/document_permission.dart';
import 'package:cc_domain/features/teams/domain/entities/team.dart';
import 'package:cc_domain/features/teams/domain/entities/team_member.dart';
import 'package:cc_host/cc_host.dart';
import 'package:cc_infra/cc_infra.dart' show BlobStore;
import 'package:cc_mcp/cc_mcp.dart';
import 'package:cc_persistence/cc_persistence.dart';
import 'package:cc_server_core/src/authz/server_rebac_membership.dart';
import 'package:cc_server_core/src/catalog/document_ops.dart';
import 'package:cc_server_core/src/catalog/rebac_ops.dart';
import 'package:test/test.dart';

import '../helpers/test_database.dart';

void main() {
  late GlobalDatabase global;
  late WorkspaceDatabaseManager dbs;
  late Directory tempDir;
  late BlobStore blobStore;
  late DocumentService service;
  late DaoDocumentRepository docRepo;
  late DaoRebacRepository rebacRepo;
  late DaoAgentRunLogRepository runLogs;
  late Map<String, RepoOp> ops;
  late Map<String, WatchQuery> watches;
  late ListDocumentsTool listTool;
  late ReadDocumentTool readTool;
  late CreateDocumentTool createTool;
  late EditDocumentTool editTool;
  late DeleteDocumentTool deleteTool;

  setUp(() async {
    tempDir = await Directory.systemTemp.createTemp('cc_doc_test_');
    global = createTestGlobalDatabase();
    dbs = createTestWorkspaceDatabases(global: global);
    await seedTestWorkspace(global, dbs, 'ws1');
    await seedTestWorkspace(global, dbs, 'ws2');
    final now = DateTime.now().toUtc();
    final membersRepo = DaoWorkspaceMembershipRepository(dbs);
    await membersRepo.upsert(
      WorkspaceMember(
        id: 'm-alice',
        workspaceId: 'ws1',
        userId: 'alice',
        role: WorkspaceRole.owner,
        joinedAt: now,
      ),
    );
    await membersRepo.upsert(
      WorkspaceMember(
        id: 'm-bob',
        workspaceId: 'ws1',
        userId: 'bob',
        role: WorkspaceRole.member,
        joinedAt: now,
      ),
    );
    final agentRepo = DaoAgentRepository(dbs);
    for (final aid in const ['agent-1', 'agent-2', 'agent-team-1']) {
      await agentRepo.upsert(
        Agent(
          id: aid,
          workspaceId: 'ws1',
          name: aid,
          title: aid,
          skills: AgentSkills(const []),
          agentMdPath: '/tmp/$aid/AGENTS.md',
          createdAt: now,
        ),
      );
    }

    blobStore = BlobStore(
      workspaceDir: (ws) => '${tempDir.path}/$ws',
    );
    docRepo = DaoDocumentRepository(dbs);
    rebacRepo = DaoRebacRepository(dbs);
    runLogs = DaoAgentRunLogRepository(dbs);
    final rebac = RebacEngine(
      repository: rebacRepo,
      membership: ServerRebacMembershipLookup(
        members: DaoWorkspaceMembershipRepository(dbs),
        agents: DaoAgentRepository(dbs),
        teams: TeamRepositoryImpl(dbs),
      ),
    );
    final eventBus = DomainEventBus();
    service = DocumentService(
      repository: docRepo,
      rebacRepository: rebacRepo,
      rebac: rebac,
      events: eventBus,
    );

    ops = {
      for (final op in buildDocumentOps(service: service, blobStore: blobStore))
        op.name: op,
      for (final op in buildRebacOps(
        rebac: rebac,
        rebacRepository: rebacRepo,
        documentRepository: docRepo,
        eventBus: eventBus,
      ))
        op.name: op,
    };
    watches = {
      for (final w in buildDocumentWatches(
        service: service,
        documentRepository: docRepo,
        rebacRepository: rebacRepo,
      ))
        w.name: w,
      for (final w in buildRebacWatches(
        rebac: rebac,
        rebacRepository: rebacRepo,
        documentRepository: docRepo,
      ))
        w.name: w,
    };

    listTool = ListDocumentsTool(service: service);
    readTool = ReadDocumentTool(
      service: service,
      loadPreviewImage: (ws, ref) async {
        final bytes = Uint8List.fromList([0x89, 0x50, 0x4E, 0x47]);
        return (base64Data: base64Encode(bytes), mediaType: 'image/png');
      },
    );
    createTool = CreateDocumentTool(
      service: service,
      runLogRepository: runLogs,
    );
    editTool = EditDocumentTool(service: service);
    deleteTool = DeleteDocumentTool(service: service);
  });

  tearDown(() async {
    await dbs.closeAll();
    await global.close();
    if (tempDir.existsSync()) {
      await tempDir.delete(recursive: true);
    }
  });

  Future<Object?> callOp(
    String name,
    String userId,
    Map<String, dynamic> args, {
    String ws = 'ws1',
  }) => ops[name]!.handler(
    RepoOpContext(
      args: {'workspace_id': ws, ...args},
      workspaceId: ws,
      deviceId: 'dev-1',
      userId: userId,
    ),
  );

  group('Documents RPC ops + Zanzibar ReBAC', () {
    test('private by default: creator owns, non-member gets NotFound/hidden', () async {
      final created = await callOp('documents.create', 'alice', {
        'title': 'Private Architecture',
        'kind': 'text',
        'content': '# Hello\nSecret details',
        'icon': DocumentIcon(type: 'emoji', value: '📘', color: '#4F52B2').toJson(),
      }) as Map<String, dynamic>;
      final docMap = created['document'] as Map<String, dynamic>;
      final docId = docMap['id'] as String;
      expect(docMap['title'], 'Private Architecture');
      expect(docMap['kind'], 'text');
      expect(docMap['current_revision_id'], isNotNull);

      final aliceView = await callOp('documents.get', 'alice', {
        'document_id': docId,
      }) as Map<String, dynamic>;
      expect((aliceView['capabilities'] as Map)['can_share'], isTrue);
      expect((aliceView['capabilities'] as Map)['can_delete'], isTrue);

      // Existence hiding for non-granted bob
      await expectLater(
        callOp('documents.get', 'bob', {'document_id': docId}),
        throwsA(isA<NotFoundException>()),
      );

      // Workspace-isolated: ws2 cannot see ws1 document
      await expectLater(
        callOp('documents.get', 'alice', {'document_id': docId}, ws: 'ws2'),
        throwsA(isA<NotFoundException>()),
      );
    });

    test('sharing with user, editor refusal on share, and parent inheritance', () async {
      final parentRes = await callOp('documents.create', 'alice', {
        'title': 'Parent Runbook',
        'kind': 'text',
        'content': 'Root content',
      }) as Map<String, dynamic>;
      final parentId = (parentRes['document'] as Map)['id'] as String;

      final childRes = await callOp('documents.create', 'alice', {
        'title': 'Child Page',
        'kind': 'text',
        'content': 'Sub-page content',
        'parent_id': parentId,
      }) as Map<String, dynamic>;
      final childId = (childRes['document'] as Map)['id'] as String;

      // Grant viewer on parent -> inherits to child
      await callOp('rebac.grant', 'alice', {
        'object_type': 'document',
        'object_id': parentId,
        'relation': 'viewer',
        'subject': 'user:bob',
      });

      final childBob = await callOp('documents.get', 'bob', {
        'document_id': childId,
      }) as Map<String, dynamic>;
      expect((childBob['capabilities'] as Map)['can_view'], isTrue);
      expect((childBob['capabilities'] as Map)['can_edit'], isFalse);

      // Viewer cannot edit or share -> DocumentPermissionDeniedException
      await expectLater(
        callOp('documents.update', 'bob', {
          'document_id': childId,
          'content': 'Hacked',
        }),
        throwsA(isA<DocumentPermissionDeniedException>()),
      );
      await expectLater(
        callOp('rebac.grant', 'bob', {
          'object_type': 'document',
          'object_id': childId,
          'relation': 'viewer',
          'subject': 'user:carol',
        }),
        throwsA(isA<DocumentPermissionDeniedException>()),
      );

      // Upgrade bob to editor on child
      await callOp('rebac.grant', 'alice', {
        'object_type': 'document',
        'object_id': childId,
        'relation': 'editor',
        'subject': 'user:bob',
      });
      final updated = await callOp('documents.update', 'bob', {
        'document_id': childId,
        'content': 'Updated by Bob',
        'force_new_revision': true,
      }) as Map<String, dynamic>;
      expect((updated['document'] as Map)['content'], 'Updated by Bob');

      // Moving parent onto its descendant fails cycle check
      await expectLater(
        callOp('documents.move', 'alice', {
          'document_id': parentId,
          'parent_id': childId,
        }),
        throwsA(isA<ValidationException>()),
      );

      // Cannot revoke last owner
      await expectLater(
        callOp('rebac.revoke', 'alice', {
          'object_type': 'document',
          'object_id': parentId,
          'relation': 'owner',
          'subject': 'user:alice',
        }),
        throwsA(isA<ValidationException>()),
      );
    });

    test('workspace#member and team#member grants + watch revocation', () async {
      final now = DateTime.now().toUtc();
      await DaoWorkspaceMembershipRepository(dbs).upsert(
        WorkspaceMember(
          id: 'm-bob',
          workspaceId: 'ws1',
          userId: 'bob',
          role: WorkspaceRole.member,
          joinedAt: now,
        ),
      );
      final teams = TeamRepositoryImpl(dbs);
      await teams.insertTeam(
        Team(
          id: 't-eng',
          workspaceId: 'ws1',
          name: 'Engineering',
          createdAt: now,
        ),
      );
      await teams.addMember(
        'ws1',
        TeamMember(teamId: 't-eng', agentId: 'agent-team-1'),
      );

      final docRes = await callOp('documents.create', 'alice', {
        'title': 'Team Spec',
        'kind': 'text',
        'content': 'Spec body',
      }) as Map<String, dynamic>;
      final docId = (docRes['document'] as Map)['id'] as String;

      await callOp('rebac.grant', 'alice', {
        'object_type': 'document',
        'object_id': docId,
        'relation': 'viewer',
        'subject': 'team:t-eng#member',
      });
      await callOp('rebac.grant', 'alice', {
        'object_type': 'document',
        'object_id': docId,
        'relation': 'viewer',
        'subject': 'workspace:ws1#member',
      });

      final agentTeamDocs = await service.listSummaries(
        workspaceId: 'ws1',
        actor: RebacSubject.agent('agent-team-1'),
      );
      expect(agentTeamDocs.map((s) => s.document.id), contains(docId));

      final bobList = await callOp('documents.list', 'bob', {
        'filter': 'shared',
      }) as Map<String, dynamic>;
      expect(
        (bobList['documents'] as List)
            .whereType<Map<Object?, Object?>>()
            .map((d) => (d['document'] as Map)['id']),
        contains(docId),
      );

      // Watch emits document first; after revoking access it clears cleanly
      final watchEvents = <Map<String, Object?>>[];
      final sub = watches['documents.watchOne']!
          .handler(
            WatchQueryContext(
              args: {'workspace_id': 'ws1', 'document_id': docId},
              workspaceId: 'ws1',
              deviceId: 'dev-1',
              userId: 'bob',
            ),
          )
          .listen(watchEvents.add);
      await Future<void>.delayed(const Duration(milliseconds: 80));
      await callOp('rebac.revoke', 'alice', {
        'object_type': 'document',
        'object_id': docId,
        'relation': 'viewer',
        'subject': 'workspace:ws1#member',
      });
      await Future<void>.delayed(const Duration(milliseconds: 80));
      await sub.cancel();
      expect(watchEvents.first['document'], isNotNull);
      expect(watchEvents.last['document'], isNull);
    });

    test('canvas updatePreview validates blob exists and marks fresh preview', () async {
      final res = await callOp('documents.create', 'alice', {
        'title': 'System Canvas',
        'kind': 'canvas',
        'content': '{"nodes":[{"id":"a","type":"text","x":0,"y":0,"width":80,"height":40,"text":"Architecture"}],"edges":[]}',
      }) as Map<String, dynamic>;
      final docMap = res['document'] as Map<String, dynamic>;
      final docId = docMap['id'] as String;
      final revId = docMap['current_revision_id'] as String;

      await expectLater(
        callOp('documents.updatePreview', 'alice', {
          'document_id': docId,
          'blob_ref': 'blob:sha256:0000000000000000',
          'revision_id': revId,
        }),
        throwsA(isA<ValidationException>()),
      );

      final stored = await blobStore.putUpload(
        'ws1',
        Uint8List.fromList([0x89, 0x50, 0x4E, 0x47, 0x0D, 0x0A, 0x1A, 0x0A]),
        mediaType: 'image/png',
        register: (blob, _) async => blob,
      );
      final updated = await callOp('documents.updatePreview', 'alice', {
        'document_id': docId,
        'blob_ref': stored!.ref,
        'revision_id': revId,
      }) as Map<String, dynamic>;
      final updatedDoc = updated['document'] as Map<String, dynamic>;
      expect(updatedDoc['preview_blob_ref'], stored.ref);
      expect(updatedDoc['preview_revision_id'], revId);

      // Rejects non-PNG media type and stale revision_id.
      final textBlob = await blobStore.putUpload(
        'ws1',
        Uint8List.fromList(utf8.encode('not a png')),
        mediaType: 'text/plain',
        register: (blob, _) async => blob,
      );
      await expectLater(
        callOp('documents.updatePreview', 'alice', {
          'document_id': docId,
          'blob_ref': textBlob!.ref,
          'revision_id': revId,
        }),
        throwsA(isA<ValidationException>()),
      );
      await expectLater(
        callOp('documents.updatePreview', 'alice', {
          'document_id': docId,
          'blob_ref': stored.ref,
          'revision_id': 'stale-rev-id',
        }),
        throwsA(isA<ConcurrencyConflictException>()),
      );
    });

    test('rebac.grant validates subjects, blocks sole-owner downgrade, and replaces document roles', () async {
      final res = await callOp('documents.create', 'alice', {
        'title': 'Role Swap Spec',
        'kind': 'text',
      }) as Map<String, dynamic>;
      final docId = (res['document'] as Map)['id'] as String;

      await expectLater(
        callOp('rebac.grant', 'alice', {
          'object_type': 'document',
          'object_id': docId,
          'relation': 'viewer',
          'subject': 'workspace:ws2#member',
        }),
        throwsA(isA<ValidationException>()),
      );
      await expectLater(
        callOp('rebac.grant', 'alice', {
          'object_type': 'document',
          'object_id': docId,
          'relation': 'owner',
          'subject': 'workspace:ws1#member',
        }),
        throwsA(isA<ValidationException>()),
      );
      await expectLater(
        callOp('rebac.grant', 'alice', {
          'object_type': 'document',
          'object_id': docId,
          'relation': 'editor',
          'subject': 'user:alice',
        }),
        throwsA(isA<ValidationException>()),
      );

      // Grant bob editor then downgrade to viewer: prior editor tuple must be gone.
      await callOp('rebac.grant', 'alice', {
        'object_type': 'document',
        'object_id': docId,
        'relation': 'editor',
        'subject': 'user:bob',
      });
      await callOp('rebac.grant', 'alice', {
        'object_type': 'document',
        'object_id': docId,
        'relation': 'viewer',
        'subject': 'user:bob',
      });
      final checkRes = await callOp('rebac.check', 'bob', {
        'object_type': 'document',
        'object_id': docId,
        'permission': 'edit',
      }) as Map<String, dynamic>;
      expect(checkRes['allowed'], isFalse);
    });

    test('revisions, restoreRevision, duplicate, soft delete, restore, prefs', () async {
      final c = await callOp('documents.create', 'alice', {
        'title': 'Changelog',
        'kind': 'text',
        'content': 'v1',
      }) as Map<String, dynamic>;
      final docId = (c['document'] as Map)['id'] as String;
      final rev1 = (c['document'] as Map)['current_revision_id'] as String;

      final u2 = await callOp('documents.update', 'alice', {
        'document_id': docId,
        'content': 'v2',
        'base_revision_id': rev1,
        'force_new_revision': true,
      }) as Map<String, dynamic>;
      final rev2 = (u2['document'] as Map)['current_revision_id'] as String;
      expect(rev2, isNot(rev1));

      final revs = await callOp('documents.revisions', 'alice', {
        'document_id': docId,
      }) as Map<String, dynamic>;
      final log = (revs['revisions'] as List).cast<Map<String, dynamic>>();
      expect(log.length, 2);
      // The log names the revisions; a body is read one at a time.
      expect(log.every((r) => !r.containsKey('content')), isTrue);
      final one = await callOp('documents.revision', 'alice', {
        'document_id': docId,
        'revision_id': rev1,
      }) as Map<String, dynamic>;
      expect((one['revision'] as Map)['content'], 'v1');

      final restoredRev = await callOp('documents.restoreRevision', 'alice', {
        'document_id': docId,
        'revision_id': rev1,
      }) as Map<String, dynamic>;
      expect((restoredRev['document'] as Map)['content'], 'v1');

      await callOp('documents.setPrefs', 'alice', {
        'document_id': docId,
        'pinned': true,
        'favorited': true,
      });
      await callOp('documents.delete', 'alice', {'document_id': docId});

      final trash = await callOp('documents.list', 'alice', {
        'filter': 'trash',
      }) as Map<String, dynamic>;
      expect((trash['documents'] as List).length, 1);

      final back = await callOp('documents.restore', 'alice', {
        'document_id': docId,
      }) as Map<String, dynamic>;
      expect((back['document'] as Map)['deleted_at'], isNull);

      final dup = await callOp('documents.duplicate', 'alice', {
        'document_id': docId,
        'title': 'Changelog Copy',
      }) as Map<String, dynamic>;
      expect((dup['document'] as Map)['title'], 'Changelog Copy');
    });

    test('Recent lists the last updated first; opening one does not move it', () async {
      Future<String> create(String title) async {
        final c = await callOp('documents.create', 'alice', {
          'title': title,
          'kind': 'text',
          'content': '',
        }) as Map<String, dynamic>;
        return (c['document'] as Map)['id'] as String;
      }

      Future<List<String>> recent() async {
        final r = await callOp('documents.list', 'alice', {
          'filter': 'recent',
        }) as Map<String, dynamic>;
        return [
          for (final d in (r['documents'] as List).cast<Map<String, dynamic>>())
            (d['document'] as Map)['id'] as String,
        ];
      }

      final older = await create('Older');
      // Stored times are whole seconds.
      await Future<void>.delayed(const Duration(milliseconds: 1100));
      final newer = await create('Newer');
      expect(await recent(), [newer, older]);

      await Future<void>.delayed(const Duration(milliseconds: 1100));
      await callOp('documents.setPrefs', 'alice', {
        'document_id': older,
        'record_view': true,
      });
      expect(await recent(), [newer, older]);

      await callOp('documents.setPrefs', 'alice', {
        'document_id': older,
        'pinned': true,
      });
      expect(await recent(), [older, newer]);
    });

    test('a canvas position is kept per person and survives other prefs', () async {
      final c = await callOp('documents.create', 'alice', {
        'title': 'Board',
        'kind': 'canvas',
        'content': '',
      }) as Map<String, dynamic>;
      final docId = (c['document'] as Map)['id'] as String;
      await callOp('rebac.grant', 'alice', {
        'object_type': 'document',
        'object_id': docId,
        'relation': 'viewer',
        'subject': 'user:bob',
      });

      Future<Object?> viewportOf(String user) async {
        final detail = await callOp('documents.get', user, {
          'document_id': docId,
        }) as Map<String, dynamic>;
        return (detail['prefs'] as Map?)?['canvas_viewport'];
      }

      expect(await viewportOf('alice'), isNull);

      await callOp('documents.setPrefs', 'alice', {
        'document_id': docId,
        'canvas_viewport': {'center_x': 1200.5, 'center_y': -340, 'zoom': 1.5},
      });
      await callOp('documents.setPrefs', 'bob', {
        'document_id': docId,
        'canvas_viewport': {'center_x': 10, 'center_y': 20, 'zoom': 0.5},
      });
      // Another pref written later leaves the position alone.
      await callOp('documents.setPrefs', 'alice', {
        'document_id': docId,
        'favorited': true,
      });

      expect(await viewportOf('alice'), {
        'center_x': 1200.5,
        'center_y': -340.0,
        'zoom': 1.5,
      });
      expect(await viewportOf('bob'), {
        'center_x': 10.0,
        'center_y': 20.0,
        'zoom': 0.5,
      });

      for (final bad in <Object>[
        'here',
        {'center_x': 1, 'center_y': 2},
        {'center_x': 1, 'center_y': 2, 'zoom': 0},
        {'center_x': double.infinity, 'center_y': 2, 'zoom': 1},
      ]) {
        await expectLater(
          callOp('documents.setPrefs', 'alice', {
            'document_id': docId,
            'canvas_viewport': bad,
          }),
          throwsA(isA<ValidationException>()),
        );
      }
      // A stranger has no board to keep a place on.
      await expectLater(
        callOp('documents.setPrefs', 'carol', {
          'document_id': docId,
          'canvas_viewport': {'center_x': 1, 'center_y': 2, 'zoom': 1},
        }),
        throwsA(isA<NotFoundException>()),
      );
    });
  });

  group('Agent MCP Document Tools + ReBAC', () {
    test('create_document co-owns with human requester; edit & delete obey ReBAC', () async {
      final now = DateTime.now().toUtc();
      await runLogs.upsert(
        AgentRunLog(
          id: 'run-1',
          agentId: 'agent-1',
          workspaceId: 'ws1',
          status: RunStatus.running,
          startedAt: now,
          requestedByUserId: 'alice',
          wakeReason: WakeReason.userMessage,
        ),
      );

      final createRes = await createTool.run({
        'workspace_id': 'ws1',
        'agent_id': 'agent-1',
        'title': 'Agent Canvas',
        'kind': 'canvas',
        'content': '{"nodes":[{"id":"a","type":"text","x":0,"y":0,"width":80,"height":40,"text":"box A -> box B"}],"edges":[]}',
      });
      expect(createRes.isError, isFalse);
      final createdJson =
          jsonDecode(createRes.content.first.text) as Map<String, dynamic>;
      final docId = createdJson['id'] as String;
      final rev1 = createdJson['current_revision_id'] as String;

      expect(createdJson.containsKey('canvas_warnings'), isFalse);

      // A canvas holds JSON Canvas: any other body is refused, by name.
      final notCanvas = await createTool.run({
        'workspace_id': 'ws1',
        'agent_id': 'agent-1',
        'title': 'Old Format',
        'kind': 'canvas',
        'content': 'box A -> box B',
      });
      expect(notCanvas.isError, isTrue);
      expect(notCanvas.content.first.text, contains('JSON Canvas'));

      // What the board will leave out is said back to the agent that wrote
      // it; the body is stored as written.
      final lossy = await createTool.run({
        'workspace_id': 'ws1',
        'agent_id': 'agent-1',
        'title': 'Lossy Canvas',
        'kind': 'canvas',
        'content':
            '{"nodes":[{"id":"a","type":"hologram","x":0,"y":0,"width":8,'
            '"height":8}],"edges":[{"id":"e","fromNode":"a","toNode":"gone"}]}',
      });
      expect(lossy.isError, isFalse);
      expect(
        (jsonDecode(lossy.content.first.text) as Map)['canvas_warnings'],
        isNotEmpty,
      );

      // Requester Alice was auto-granted owner!
      final aliceDetail = await service.getDetail(
        workspaceId: 'ws1',
        actor: RebacSubject.user('alice'),
        documentId: docId,
      );
      expect(aliceDetail.capabilities.canDelete, isTrue);

      // Update preview so read_document returns PNG image + text payload
      await service.updatePreview(
        workspaceId: 'ws1',
        actor: RebacSubject.agent('agent-1'),
        documentId: docId,
        blobRef: 'blob:sha256:${'a' * 64}',
        revisionId: rev1,
      );

      final readRes = await readTool.run({
        'workspace_id': 'ws1',
        'agent_id': 'agent-1',
        'document_id': docId,
      });
      expect(readRes.isError, isFalse);
      expect(readRes.content.any((c) => c.type == 'image'), isTrue);

      // Unshared agent-2 cannot list or read or edit
      final listOther = await listTool.run({
        'workspace_id': 'ws1',
        'agent_id': 'agent-2',
      });
      final otherDocs =
          (jsonDecode(listOther.content.first.text) as Map)['documents'] as List;
      expect(otherDocs, isEmpty);

      final readDenied = await readTool.run({
        'workspace_id': 'ws1',
        'agent_id': 'agent-2',
        'document_id': docId,
      });
      expect(readDenied.isError, isTrue);

      // Share read-only (viewer) with agent-2 -> can read, cannot edit
      await service.grant(
        workspaceId: 'ws1',
        actor: RebacSubject.user('alice'),
        documentId: docId,
        relation: DocumentRelation.viewer,
        subject: RebacSubject.agent('agent-2'),
      );
      final editDenied = await editTool.run({
        'workspace_id': 'ws1',
        'agent_id': 'agent-2',
        'document_id': docId,
        'base_revision_id': rev1,
        'content': 'nope',
      });
      expect(editDenied.isError, isTrue);

      // Agent-1 performs surgical edit with concurrency check
      final editRes = await editTool.run({
        'workspace_id': 'ws1',
        'agent_id': 'agent-1',
        'document_id': docId,
        'base_revision_id': rev1,
        'old_text': 'box B',
        'new_text': 'box C',
      });
      expect(editRes.isError, isFalse);
      final editedJson =
          jsonDecode(editRes.content.first.text) as Map<String, dynamic>;
      expect(editedJson['current_revision_id'], isNot(rev1));

      // Stale base_revision_id fails cleanly
      final staleRes = await editTool.run({
        'workspace_id': 'ws1',
        'agent_id': 'agent-1',
        'document_id': docId,
        'base_revision_id': rev1,
        'content': 'stale',
      });
      expect(staleRes.isError, isTrue);

      // Delete works for owner agent-1
      final delRes = await deleteTool.run({
        'workspace_id': 'ws1',
        'agent_id': 'agent-1',
        'document_id': docId,
      });
      expect(delRes.isError, isFalse);
    });
  });
}
