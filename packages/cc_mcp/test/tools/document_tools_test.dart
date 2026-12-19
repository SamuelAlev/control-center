import 'dart:convert';

import 'package:cc_domain/core/domain/authz/rebac_engine.dart';
import 'package:cc_domain/core/domain/authz/rebac_ref.dart';
import 'package:cc_domain/core/domain/authz/rebac_repository.dart';
import 'package:cc_domain/core/domain/authz/rebac_tuple.dart';
import 'package:cc_domain/core/domain/entities/agent_run_log.dart';
import 'package:cc_domain/core/domain/repositories/agent_run_log_repository.dart';
import 'package:cc_domain/core/domain/value_objects/workspace_role.dart';
import 'package:cc_domain/features/documents/domain/entities/document.dart';
import 'package:cc_domain/features/documents/domain/entities/document_access.dart';
import 'package:cc_domain/features/documents/domain/entities/document_revision.dart';
import 'package:cc_domain/features/documents/domain/entities/document_user_prefs.dart';
import 'package:cc_domain/features/documents/domain/repositories/document_repository.dart';
import 'package:cc_domain/features/documents/domain/services/document_service.dart';
import 'package:cc_domain/features/documents/domain/value_objects/document_permission.dart';
import 'package:cc_mcp/cc_mcp.dart';
import 'package:test/test.dart';

class _MemDocRepo implements DocumentRepository {
  final Map<String, Document> _docs = {};
  final List<DocumentRevision> _revs = [];
  final Map<String, DocumentUserPrefs> _prefs = {};

  @override
  Future<Document?> getById(
    String workspaceId,
    String id, {
    bool includeDeleted = false,
  }) async {
    final d = _docs['$workspaceId:$id'];
    if (d == null) {
      return null;
    }
    if (!includeDeleted && d.isDeleted) {
      return null;
    }
    return d;
  }

  @override
  Future<List<DocumentHead>> listByWorkspace(
    String workspaceId, {
    bool includeDeleted = false,
    bool onlyDeleted = false,
  }) async => [
    for (final d in _docs.values)
      if (d.workspaceId == workspaceId &&
          (onlyDeleted ? d.isDeleted : includeDeleted || !d.isDeleted))
        DocumentHead.of(d),
  ];

  @override
  Future<List<Document>> listChildren(String workspaceId, String parentId) async =>
      _docs.values
          .where(
            (d) =>
                d.workspaceId == workspaceId &&
                d.parentId == parentId &&
                !d.isDeleted,
          )
          .toList();

  @override
  Future<List<Document>> search(
    String workspaceId,
    String query, {
    int limit = 50,
  }) async {
    final q = query.toLowerCase();
    return _docs.values
        .where(
          (d) =>
              d.workspaceId == workspaceId &&
              !d.isDeleted &&
              (d.title.toLowerCase().contains(q) ||
                  d.content.toLowerCase().contains(q)),
        )
        .take(limit)
        .toList();
  }

  @override
  Future<bool> anyBodyContains(String workspaceId, String text) async =>
      _docs.values.any(
        (d) => d.workspaceId == workspaceId && d.content.contains(text),
      );

  @override
  Future<void> upsert(Document document) async {
    _docs['${document.workspaceId}:${document.id}'] = document;
  }

  @override
  Future<void> hardDelete(String workspaceId, String id) async {
    _docs.remove('$workspaceId:$id');
  }

  @override
  Stream<void> watchWorkspaceChanges(String workspaceId) =>
      const Stream.empty();

  @override
  Future<List<DocumentRevision>> getRevisions(
    String workspaceId,
    String documentId,
  ) async => _revs
      .where((r) => r.workspaceId == workspaceId && r.documentId == documentId)
      .toList()
      .reversed
      .toList();

  @override
  Future<DocumentRevision?> getRevisionById(
    String workspaceId,
    String revisionId,
  ) async => _revs
      .where((r) => r.workspaceId == workspaceId && r.id == revisionId)
      .firstOrNull;

  @override
  Future<void> addRevision(DocumentRevision revision) async {
    _revs.add(revision);
  }

  @override
  Future<T> transaction<T>(String workspaceId, Future<T> Function() action) =>
      action();

  @override
  Future<DocumentRevision?> getLatestRevision(
    String workspaceId,
    String documentId,
  ) async => (await getRevisions(workspaceId, documentId)).firstOrNull;

  @override
  Future<void> updateRevisionContent(
    String workspaceId,
    String revisionId, {
    required String title,
    required String content,
    String? summary,
    String? newId,
  }) async {
    final idx = _revs.indexWhere(
      (r) => r.workspaceId == workspaceId && r.id == revisionId,
    );
    if (idx < 0) {
      return;
    }
    final old = _revs[idx];
    _revs[idx] = DocumentRevision(
      id: newId ?? old.id,
      documentId: old.documentId,
      workspaceId: old.workspaceId,
      revisionNumber: old.revisionNumber,
      title: title,
      content: content,
      baseRevisionId: old.baseRevisionId,
      authorType: old.authorType,
      authorId: old.authorId,
      summary: summary,
      createdAt: old.createdAt,
    );
  }

  @override
  Future<DocumentUserPrefs?> getUserPrefs(
    String workspaceId,
    String documentId,
    String userId,
  ) async => _prefs['$workspaceId:$documentId:$userId'];

  @override
  Future<Map<String, DocumentUserPrefs>> getUserPrefsForWorkspace(
    String workspaceId,
    String userId,
  ) async => {
    for (final p in _prefs.values)
      if (p.workspaceId == workspaceId && p.userId == userId) p.documentId: p,
  };

  @override
  Future<void> upsertUserPrefs(DocumentUserPrefs prefs) async {
    _prefs['${prefs.workspaceId}:${prefs.documentId}:${prefs.userId}'] = prefs;
  }
}

class _MemRebacRepo implements RebacRepository {
  final List<RebacTuple> _tuples = [];

  @override
  Future<List<RebacTuple>> tuplesForObject(
    String workspaceId,
    RebacObject object,
  ) async => _tuples
      .where((t) => t.workspaceId == workspaceId && t.object == object)
      .toList();

  @override
  Future<List<RebacTuple>> tuplesForObjectType(
    String workspaceId,
    String objectType,
  ) async => _tuples
      .where(
        (t) =>
            t.workspaceId == workspaceId && t.object.type == objectType,
      )
      .toList();

  @override
  Future<List<RebacTuple>> tuplesForSubject(
    String workspaceId,
    RebacSubject subject, {
    String? objectType,
  }) async => _tuples
      .where(
        (t) =>
            t.workspaceId == workspaceId &&
            t.subject == subject &&
            (objectType == null || t.object.type == objectType),
      )
      .toList();

  @override
  Future<void> writeTuple(RebacTuple tuple) async {
    _tuples.removeWhere(
      (t) =>
          t.workspaceId == tuple.workspaceId &&
          t.object == tuple.object &&
          t.relation == tuple.relation &&
          t.subject == tuple.subject,
    );
    _tuples.add(tuple);
  }

  @override
  Future<void> deleteTuple(
    String workspaceId,
    RebacObject object,
    String relation,
    RebacSubject subject,
  ) async {
    _tuples.removeWhere(
      (t) =>
          t.workspaceId == workspaceId &&
          t.object == object &&
          t.relation == relation &&
          t.subject == subject,
    );
  }

  @override
  Future<void> replaceRelation(
    String workspaceId,
    RebacObject object,
    String relation,
    RebacSubject? subject, {
    String? grantedBy,
    DateTime? createdAt,
  }) async {
    _tuples.removeWhere(
      (t) =>
          t.workspaceId == workspaceId &&
          t.object == object &&
          t.relation == relation,
    );
    if (subject != null) {
      _tuples.add(
        RebacTuple(
          workspaceId: workspaceId,
          object: object,
          relation: relation,
          subject: subject,
          grantedBy: grantedBy,
          createdAt: createdAt ?? DateTime.now().toUtc(),
        ),
      );
    }
  }

  @override
  Future<void> deleteForObject(String workspaceId, RebacObject object) async {
    _tuples.removeWhere(
      (t) => t.workspaceId == workspaceId && t.object == object,
    );
  }

  @override
  Future<void> deleteForSubject(
    String workspaceId,
    RebacSubject subject,
  ) async {
    _tuples.removeWhere(
      (t) => t.workspaceId == workspaceId && t.subject == subject,
    );
  }

  @override
  Future<void> deleteForObjectAndSubject(
    String workspaceId,
    RebacObject object,
    RebacSubject subject, {
    Iterable<String>? relations,
  }) async {
    final relSet = relations?.toSet();
    _tuples.removeWhere(
      (t) =>
          t.workspaceId == workspaceId &&
          t.object == object &&
          t.subject == subject &&
          (relSet == null || relSet.contains(t.relation)),
    );
  }

  @override
  Future<void> replaceForObjectAndSubject(
    String workspaceId,
    RebacObject object,
    RebacSubject subject, {
    required Iterable<String> clearRelations,
    String? newRelation,
    String? grantedBy,
    DateTime? createdAt,
  }) async {
    await deleteForObjectAndSubject(
      workspaceId,
      object,
      subject,
      relations: clearRelations,
    );
    if (newRelation != null) {
      await writeTuple(
        RebacTuple(
          workspaceId: workspaceId,
          object: object,
          relation: newRelation,
          subject: subject,
          grantedBy: grantedBy,
          createdAt: createdAt ?? DateTime.now().toUtc(),
        ),
      );
    }
  }

  @override
  Stream<List<RebacTuple>> watchTuplesForObject(
    String workspaceId,
    RebacObject object,
  ) => Stream.value(
    _tuples
        .where((t) => t.workspaceId == workspaceId && t.object == object)
        .toList(),
  );

  @override
  Stream<List<RebacTuple>> watchTuplesForObjectType(
    String workspaceId,
    String objectType,
  ) => Stream.value(
    _tuples
        .where(
          (t) => t.workspaceId == workspaceId && t.object.type == objectType,
        )
        .toList(),
  );

  @override
  Stream<List<RebacTuple>> watchTuplesForSubject(
    String workspaceId,
    RebacSubject subject, {
    String? objectType,
  }) => Stream.value(
    _tuples
        .where(
          (t) =>
              t.workspaceId == workspaceId &&
              t.subject == subject &&
              (objectType == null || t.object.type == objectType),
        )
        .toList(),
  );

  @override
  Stream<void> watchChanges(String workspaceId) => const Stream.empty();

  @override
  Future<T> transaction<T>(String workspaceId, Future<T> Function() action) =>
      action();
}

class _TestMembership implements RebacMembershipLookup {
  @override
  Future<WorkspaceRole?> workspaceRole(
    String workspaceId,
    RebacSubject principal,
  ) async {
    if (workspaceId != 'ws1') {
      return null;
    }
    return const {'user:human-1', 'user:human-2', 'agent:a1', 'agent:a2'}.contains(
          principal.canonical,
        )
        ? WorkspaceRole.member
        : null;
  }

  @override
  Future<String?> agentRole(String workspaceId, String agentId) async => null;
}

class _FakeRunLogRepo implements AgentRunLogRepository {
  @override
  Future<List<AgentRunLog>> activeByConversation(
    String workspaceId,
    String conversationId,
  ) async => [
    AgentRunLog(
      id: 'run-$conversationId',
      agentId: 'a1',
      workspaceId: workspaceId,
      conversationId: conversationId,
      spaceId: 's-1',
      status: RunStatus.running,
      startedAt: DateTime.now().toUtc(),
      requestedByUserId: conversationId == 'conv-2' ? 'human-2' : 'human-1',
    ),
  ];

  @override
  Future<AgentRunLog?> activeRunForAgent(
    String workspaceId,
    String agentId,
  ) async => AgentRunLog(
    id: 'run-1',
    agentId: agentId,
    workspaceId: workspaceId,
    spaceId: 's-1',
    status: RunStatus.running,
    startedAt: DateTime.now().toUtc(),
    requestedByUserId: 'human-1',
  );

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

void main() {
  late DocumentService service;
  late ListDocumentsTool listTool;
  late ReadDocumentTool readTool;
  late CreateDocumentTool createTool;
  late EditDocumentTool editTool;
  late DeleteDocumentTool deleteTool;

  setUp(() {
    final docRepo = _MemDocRepo();
    final rebacRepo = _MemRebacRepo();
    service = DocumentService(
      repository: docRepo,
      rebacRepository: rebacRepo,
      rebac: RebacEngine(
        repository: rebacRepo,
        membership: _TestMembership(),
      ),
    );
    listTool = ListDocumentsTool(service: service);
    readTool = ReadDocumentTool(service: service);
    createTool = CreateDocumentTool(
      service: service,
      runLogRepository: _FakeRunLogRepo(),
    );
    editTool = EditDocumentTool(service: service);
    deleteTool = DeleteDocumentTool(service: service);
  });

  test('document MCP tools validate scope, enforce ReBAC, and support full lifecycle', () async {
    expect(createTool.forcedScopeKeys, contains('agent_id'));

    final missingWs = await listTool.run({'agent_id': 'a1'});
    expect(missingWs.isError, isTrue);

    final created = await createTool.run({
      'workspace_id': 'ws1',
      'agent_id': 'a1',
      'title': 'RFC Notes',
      'kind': 'text',
      'content': 'line 1\nline 2',
    });
    expect(created.isError, isFalse);
    final docId = (jsonDecode(created.content.first.text) as Map)['id'] as String;
    final rev1 =
        (jsonDecode(created.content.first.text) as Map)['current_revision_id']
            as String;

    // Requester human-1 gets co-owner automatically
    final humanView = await service.getDetail(
      workspaceId: 'ws1',
      actor: RebacSubject.user('human-1'),
      documentId: docId,
    );
    expect(humanView.capabilities.canEdit, isTrue);

    // Other agent a2 cannot read until granted
    final deniedRead = await readTool.run({
      'workspace_id': 'ws1',
      'agent_id': 'a2',
      'document_id': docId,
    });
    expect(deniedRead.isError, isTrue);

    await service.grant(
      workspaceId: 'ws1',
      actor: RebacSubject.user('human-1'),
      documentId: docId,
      relation: DocumentRelation.viewer,
      subject: RebacSubject.agent('a2'),
    );

    final okRead = await readTool.run({
      'workspace_id': 'ws1',
      'agent_id': 'a2',
      'document_id': docId,
    });
    expect(okRead.isError, isFalse);

    // Viewer a2 cannot edit or delete
    final deniedEdit = await editTool.run({
      'workspace_id': 'ws1',
      'agent_id': 'a2',
      'document_id': docId,
      'base_revision_id': rev1,
      'content': 'x',
    });
    expect(deniedEdit.isError, isTrue);

    final deniedDel = await deleteTool.run({
      'workspace_id': 'ws1',
      'agent_id': 'a2',
      'document_id': docId,
    });
    expect(deniedDel.isError, isTrue);

    // Owner a1 edits and deletes cleanly
    final okEdit = await editTool.run({
      'workspace_id': 'ws1',
      'agent_id': 'a1',
      'document_id': docId,
      'base_revision_id': rev1,
      'old_text': 'line 2',
      'new_text': 'line 2 revised',
    });
    expect(okEdit.isError, isFalse);

    final okDel = await deleteTool.run({
      'workspace_id': 'ws1',
      'agent_id': 'a1',
      'document_id': docId,
    });
    expect(okDel.isError, isFalse);

    // Concurrent conversation_id co-owner scoping picks human-2 for conv-2.
    final conv2Created = await createTool.run({
      'workspace_id': 'ws1',
      'agent_id': 'a1',
      'conversation_id': 'conv-2',
      'title': 'Conv 2 Spec',
    });
    expect(conv2Created.isError, isFalse);
    final conv2DocId = (jsonDecode(conv2Created.content.first.text) as Map)['id'] as String;
    final human2View = await service.getDetail(
      workspaceId: 'ws1',
      actor: RebacSubject.user('human-2'),
      documentId: conv2DocId,
    );
    expect(human2View.capabilities.canDelete, isTrue);
    await expectLater(
      service.getDetail(
        workspaceId: 'ws1',
        actor: RebacSubject.user('human-1'),
        documentId: conv2DocId,
      ),
      throwsA(anything),
    );
  });
}
