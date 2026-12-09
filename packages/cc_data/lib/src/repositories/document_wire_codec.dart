import 'package:cc_domain/core/domain/authz/rebac_ref.dart';
import 'package:cc_domain/core/domain/authz/rebac_tuple.dart';
import 'package:cc_domain/features/documents/domain/entities/document.dart';
import 'package:cc_domain/features/documents/domain/entities/document_access.dart';
import 'package:cc_domain/features/documents/domain/entities/document_revision.dart';
import 'package:cc_domain/features/documents/domain/entities/document_user_prefs.dart';
import 'package:cc_domain/features/documents/domain/services/document_service.dart'
    show DocumentDetail;
import 'package:cc_domain/features/documents/domain/value_objects/canvas_viewport.dart';
import 'package:cc_domain/features/documents/domain/value_objects/document_icon.dart';
import 'package:cc_domain/features/documents/domain/value_objects/document_kind.dart';

/// Client-side wire decoders mirroring `cc_server_core`'s `document_wire.dart`.
Document documentFromWire(Map<String, dynamic> map) {
  final kind = DocumentKind.tryParse(map['kind'] as String?) ?? DocumentKind.text;
  return Document(
    id: map['id'] as String,
    workspaceId: map['workspace_id'] as String,
    parentId: map['parent_id'] as String?,
    kind: kind,
    title: map['title'] as String,
    icon: DocumentIcon.tryFromJson(map['icon']),
    content: (map['content'] as String?) ?? '',
    currentRevisionId: map['current_revision_id'] as String?,
    previewBlobRef: map['preview_blob_ref'] as String?,
    previewRevisionId: map['preview_revision_id'] as String?,
    createdByType: (map['created_by_type'] as String?) ?? 'user',
    createdById: (map['created_by_id'] as String?) ?? '',
    updatedByType: (map['updated_by_type'] as String?) ?? 'user',
    updatedById: (map['updated_by_id'] as String?) ?? '',
    originSpaceId: map['origin_space_id'] as String?,
    originConversationId: map['origin_conversation_id'] as String?,
    originTicketId: map['origin_ticket_id'] as String?,
    artifactSubtype: map['artifact_subtype'] as String?,
    deletedAt: _parseDate(map['deleted_at']),
    deletedById: map['deleted_by_id'] as String?,
    createdAt: _parseDate(map['created_at']) ?? DateTime.now().toUtc(),
    updatedAt: _parseDate(map['updated_at']) ?? DateTime.now().toUtc(),
  );
}

/// Decodes [DocumentCapabilities] from wire JSON.
DocumentCapabilities documentCapabilitiesFromWire(Object? raw) {
  if (raw is! Map) {
    return DocumentCapabilities.none;
  }
  final map = raw.cast<String, dynamic>();
  return DocumentCapabilities(
    canView: map['can_view'] == true,
    canEdit: map['can_edit'] == true,
    canShare: map['can_share'] == true,
    canDelete: map['can_delete'] == true,
  );
}

/// Decodes [DocumentUserPrefs] from wire JSON, or returns `null`.
DocumentUserPrefs? documentUserPrefsFromWire(Object? raw) {
  if (raw is! Map) {
    return null;
  }
  final map = raw.cast<String, dynamic>();
  return DocumentUserPrefs(
    documentId: map['document_id'] as String,
    workspaceId: map['workspace_id'] as String,
    userId: map['user_id'] as String,
    pinned: map['pinned'] == true,
    favorited: map['favorited'] == true,
    lastViewedAt: _parseDate(map['last_viewed_at']),
    canvasViewport: CanvasViewport.tryFromJson(map['canvas_viewport']),
  );
}

/// Decodes a [DocumentSummary] list item from wire JSON.
DocumentSummary documentSummaryFromWire(Map<String, dynamic> map) {
  final docMap = (map['document'] as Map).cast<String, dynamic>();
  return DocumentSummary(
    document: documentFromWire(docMap),
    capabilities: documentCapabilitiesFromWire(map['capabilities']),
    prefs: documentUserPrefsFromWire(map['prefs']),
    childCount: (map['child_count'] as num?)?.toInt() ?? 0,
    isShared: map['is_shared'] == true,
    isWorkspaceShared: map['is_workspace_shared'] == true,
    excerpt: (map['excerpt'] as String?) ?? '',
  );
}

/// Decodes a [DocumentDetail] bundle from wire JSON.
DocumentDetail documentDetailFromWire(Map<String, dynamic> map) => (
  document: documentFromWire((map['document'] as Map).cast<String, dynamic>()),
  capabilities: documentCapabilitiesFromWire(map['capabilities']),
  prefs: documentUserPrefsFromWire(map['prefs']),
  children: ((map['children'] as List?) ?? const [])
      .whereType<Map<Object?, Object?>>()
      .map((c) => documentSummaryFromWire(c.cast<String, dynamic>()))
      .toList(),
);

/// Decodes an immutable [DocumentRevision] from wire JSON.
DocumentRevision documentRevisionFromWire(Map<String, dynamic> map) =>
    DocumentRevision(
      id: map['id'] as String,
      documentId: map['document_id'] as String,
      workspaceId: map['workspace_id'] as String,
      revisionNumber: (map['revision_number'] as num?)?.toInt() ?? 1,
      title: (map['title'] as String?) ?? '',
      content: (map['content'] as String?) ?? '',
      baseRevisionId: map['base_revision_id'] as String?,
      authorType: (map['author_type'] as String?) ?? 'user',
      authorId: map['author_id'] as String?,
      summary: map['summary'] as String?,
      createdAt: _parseDate(map['created_at']) ?? DateTime.now().toUtc(),
    );

/// Decodes a [RebacTuple] from wire JSON.
RebacTuple rebacTupleFromWire(Map<String, dynamic> map) {
  final obj = RebacObject.tryFromJson(map['object']) ?? RebacObject.document('');
  final subject =
      RebacSubject.tryFromJson(map['subject']) ?? RebacSubject.user('');
  return RebacTuple(
    workspaceId: map['workspace_id'] as String,
    object: obj,
    relation: map['relation'] as String,
    subject: subject,
    grantedBy: map['granted_by'] as String?,
    createdAt: _parseDate(map['created_at']) ?? DateTime.now().toUtc(),
  );
}

/// Decodes a [RebacGrantView] entry from wire JSON.
RebacGrantView rebacGrantViewFromWire(Map<String, dynamic> map) {
  final sourceDocId = map['source_document_id'] as String?;
  final sourceObj =
      RebacObject.tryFromJson(map['source_object']) ??
      (sourceDocId == null ? null : RebacObject.document(sourceDocId));
  return RebacGrantView(
    tuple: rebacTupleFromWire((map['tuple'] as Map).cast<String, dynamic>()),
    inherited: map['inherited'] == true,
    sourceObject: sourceObj,
    sourceTitle:
        map['source_title'] as String? ?? map['source_document_title'] as String?,
  );
}

/// Decodes a [DocumentGrantView] entry from wire JSON.
DocumentGrantView documentGrantViewFromWire(Map<String, dynamic> map) {
  final view = rebacGrantViewFromWire(map);
  return DocumentGrantView(
    tuple: view.tuple,
    inherited: view.inherited,
    sourceDocumentId:
        map['source_document_id'] as String? ?? view.sourceObject?.id,
    sourceDocumentTitle:
        map['source_document_title'] as String? ?? view.sourceTitle,
  );
}

DateTime? _parseDate(Object? raw) {
  if (raw is! String || raw.isEmpty) {
    return null;
  }
  return DateTime.tryParse(raw)?.toUtc();
}
