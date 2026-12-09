import 'package:cc_data/src/repositories/document_wire_codec.dart';
import 'package:cc_data/src/wire_decode.dart';
import 'package:cc_domain/features/documents/domain/entities/document.dart';
import 'package:cc_domain/features/documents/domain/entities/document_access.dart';
import 'package:cc_domain/features/documents/domain/entities/document_revision.dart';
import 'package:cc_domain/features/documents/domain/entities/document_user_prefs.dart';
import 'package:cc_domain/features/documents/domain/repositories/document_client_repository.dart';
import 'package:cc_domain/features/documents/domain/services/document_service.dart'
    show DocumentDetail, DocumentListFilter;
import 'package:cc_domain/features/documents/domain/value_objects/canvas_viewport.dart';
import 'package:cc_domain/features/documents/domain/value_objects/document_icon.dart';
import 'package:cc_domain/features/documents/domain/value_objects/document_kind.dart';
import 'package:cc_rpc/cc_rpc.dart';

export 'package:cc_domain/features/documents/domain/repositories/document_client_repository.dart'
    show DocumentWatchState;

/// Client RPC bridge for workspace documents (`documents.*`).
class RpcDocumentRepository implements DocumentClientRepository {
  /// Creates an [RpcDocumentRepository] over [_client] for workspace [_workspaceId].
  RpcDocumentRepository(this._client, this._workspaceId);

  final RemoteRpcClient _client;

  // Sent with every call. The client would otherwise fill in whichever
  // workspace is on screen at that instant, which is not always the one the
  // caller is asking about (a deep link lands before the switch does).
  final String _workspaceId;

  @override
  /// Creates a new `text` or `canvas` document in the bound workspace.
  Future<Document> create({
    required String title,
    DocumentKind kind = DocumentKind.text,
    String content = '',
    String? parentId,
    DocumentIcon? icon,
    bool shareWithWorkspace = false,
  }) async {
    final data = await _client.call('documents.create', {
      'workspace_id': _workspaceId,
      'title': title,
      'kind': kind.storageName,
      'content': content,
      'parent_id': ?parentId,
      if (icon != null) 'icon': icon.toJson(),
      if (shareWithWorkspace) 'share_with_workspace': true,
    });
    return documentFromWire((data['document'] as Map).cast<String, dynamic>());
  }

  /// Loads a single document + caller capabilities + prefs + visible children.
  @override
  Future<DocumentDetail> getDetail(
    String documentId, {
    bool includeDeleted = false,
  }) async {
    final data = await _client.call('documents.get', {
      'workspace_id': _workspaceId,
      'document_id': documentId,
      if (includeDeleted) 'include_deleted': true,
    });
    return documentDetailFromWire(data);
  }

  /// Lists visible documents matching [filter], [kind], [parentId], [search].
  @override
  Future<List<DocumentSummary>> listSummaries({
    DocumentListFilter filter = DocumentListFilter.recent,
    DocumentKind? kind,
    String? parentId,
    String? search,
    bool includeBlocks = false,
  }) async {
    final data = await _client.call('documents.list', {
      'workspace_id': _workspaceId,
      'filter': filter.name,
      if (kind != null) 'kind': kind.storageName,
      'parent_id': ?parentId,
      'search': ?search,
      if (includeBlocks) 'include_blocks': true,
    });
    return ((data['documents'] as List?) ?? const [])
        .whereType<Map<Object?, Object?>>()
        .map((m) => documentSummaryFromWire(m.cast<String, dynamic>()))
        .toList();
  }

  /// Updates title, content, and/or icon with optional optimistic concurrency.
  @override
  Future<Document> update({
    required String documentId,
    String? title,
    String? content,
    DocumentIcon? icon,
    bool clearIcon = false,
    String? baseRevisionId,
    String? summary,
    bool forceNewRevision = false,
  }) async {
    final data = await _client.call('documents.update', {
      'workspace_id': _workspaceId,
      'document_id': documentId,
      'title': ?title,
      'content': ?content,
      if (icon != null) 'icon': icon.toJson(),
      if (clearIcon) 'clear_icon': true,
      'base_revision_id': ?baseRevisionId,
      'summary': ?summary,
      if (forceNewRevision) 'force_new_revision': true,
    });
    return documentFromWire((data['document'] as Map).cast<String, dynamic>());
  }

  /// Attaches an uploaded workspace PNG blob ref as the fresh preview for
  /// [revisionId] on a `canvas` document.
  @override
  Future<Document> updatePreview({
    required String documentId,
    required String blobRef,
    required String revisionId,
  }) async {
    final data = await _client.call('documents.updatePreview', {
      'workspace_id': _workspaceId,
      'document_id': documentId,
      'blob_ref': blobRef,
      'revision_id': revisionId,
    });
    return documentFromWire((data['document'] as Map).cast<String, dynamic>());
  }

  /// Reparents [documentId] under [parentId] (or promotes to root when null).
  @override
  Future<Document> move({required String documentId, String? parentId}) async {
    final data = await _client.call('documents.move', {
      'workspace_id': _workspaceId,
      'document_id': documentId,
      'parent_id': parentId,
    });
    return documentFromWire((data['document'] as Map).cast<String, dynamic>());
  }

  /// Duplicates [documentId] into a sibling document owned by the caller.
  @override
  Future<Document> duplicate({
    required String documentId,
    String? title,
  }) async {
    final data = await _client.call('documents.duplicate', {
      'workspace_id': _workspaceId,
      'document_id': documentId,
      'title': ?title,
    });
    return documentFromWire((data['document'] as Map).cast<String, dynamic>());
  }

  /// Soft-deletes [documentId] (or permanently removes it when [permanent] is true).
  @override
  Future<void> delete(String documentId, {bool permanent = false}) async {
    await _client.call('documents.delete', {
      'workspace_id': _workspaceId,
      'document_id': documentId,
      if (permanent) 'permanent': true,
    });
  }

  /// Restores a soft-deleted document from Recently Deleted.
  @override
  Future<Document> restore(String documentId) async {
    final data = await _client.call('documents.restore', {
      'workspace_id': _workspaceId,
      'document_id': documentId,
    });
    return documentFromWire((data['document'] as Map).cast<String, dynamic>());
  }

  /// Lists revision history for [documentId], newest first, without bodies.
  @override
  Future<List<DocumentRevision>> revisions(String documentId) async {
    final data = await _client.call('documents.revisions', {
      'workspace_id': _workspaceId,
      'document_id': documentId,
    });
    return ((data['revisions'] as List?) ?? const [])
        .whereType<Map<Object?, Object?>>()
        .map((m) => documentRevisionFromWire(m.cast<String, dynamic>()))
        .toList();
  }

  /// Reads one revision of [documentId] with its body.
  @override
  Future<DocumentRevision> revision({
    required String documentId,
    required String revisionId,
  }) async {
    final data = await _client.call('documents.revision', {
      'workspace_id': _workspaceId,
      'document_id': documentId,
      'revision_id': revisionId,
    });
    return documentRevisionFromWire(
      (data['revision'] as Map).cast<String, dynamic>(),
    );
  }

  /// Restores [documentId] to an earlier revision [revisionId].
  @override
  Future<Document> restoreRevision({
    required String documentId,
    required String revisionId,
  }) async {
    final data = await _client.call('documents.restoreRevision', {
      'workspace_id': _workspaceId,
      'document_id': documentId,
      'revision_id': revisionId,
    });
    return documentFromWire((data['document'] as Map).cast<String, dynamic>());
  }

  /// Updates personal pin/favorite/last-viewed/canvas-position state for
  /// [documentId].
  @override
  Future<DocumentUserPrefs> setPrefs({
    required String documentId,
    bool? pinned,
    bool? favorited,
    bool recordView = false,
    CanvasViewport? canvasViewport,
  }) async {
    final data = await _client.call('documents.setPrefs', {
      'workspace_id': _workspaceId,
      'document_id': documentId,
      'pinned': ?pinned,
      'favorited': ?favorited,
      if (recordView) 'record_view': true,
      'canvas_viewport': ?canvasViewport?.toJson(),
    });
    return documentUserPrefsFromWire(data['prefs'])!;
  }

  /// Subscribes to visible document summaries matching the given query.
  @override
  Stream<List<DocumentSummary>> watchList({
    DocumentListFilter filter = DocumentListFilter.recent,
    DocumentKind? kind,
    String? parentId,
    String? search,
    bool includeBlocks = false,
  }) => _client
      .subscribe('documents.watchList', {
        'workspace_id': _workspaceId,
        'filter': filter.name,
        if (kind != null) 'kind': kind.storageName,
        'parent_id': ?parentId,
        'search': ?search,
        if (includeBlocks) 'include_blocks': true,
      })
      .map(
        (data) => decodeRows(
          [
            for (final m in (data['documents'] as List?) ?? const [])
              if (m is Map) m.cast<String, dynamic>(),
          ],
          documentSummaryFromWire,
          what: 'document',
        ),
      );

  /// Subscribes to one document + capabilities + prefs + visible children.
  @override
  Stream<DocumentWatchState> watchOne(String documentId) => _client
      .subscribe('documents.watchOne', {
        'workspace_id': _workspaceId,
        'document_id': documentId,
      })
      .map((data) {
        if (data['document'] == null) {
          return DocumentWatchState(denied: data['denied'] == true);
        }
        return DocumentWatchState(detail: documentDetailFromWire(data));
      });
}
