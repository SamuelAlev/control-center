import 'package:cc_domain/core/domain/authz/rebac_tuple.dart';
import 'package:cc_domain/features/documents/domain/entities/document.dart';
import 'package:cc_domain/features/documents/domain/entities/document_access.dart';
import 'package:cc_domain/features/documents/domain/entities/document_revision.dart';
import 'package:cc_domain/features/documents/domain/entities/document_user_prefs.dart';

/// Wire serialization for [Document].
Map<String, dynamic> documentToWire(Document d, {bool includeContent = true}) => {
  'id': d.id,
  'workspace_id': d.workspaceId,
  'parent_id': d.parentId,
  'kind': d.kind.storageName,
  'title': d.title,
  'icon': d.icon?.toJson(),
  if (includeContent) 'content': d.content,
  'current_revision_id': d.currentRevisionId,
  'preview_blob_ref': d.previewBlobRef,
  'preview_revision_id': d.previewRevisionId,
  'created_by_type': d.createdByType,
  'created_by_id': d.createdById,
  'updated_by_type': d.updatedByType,
  'updated_by_id': d.updatedById,
  'origin_space_id': d.originSpaceId,
  'origin_conversation_id': d.originConversationId,
  'origin_ticket_id': d.originTicketId,
  'artifact_subtype': d.artifactSubtype,
  'deleted_at': d.deletedAt?.toUtc().toIso8601String(),
  'deleted_by_id': d.deletedById,
  'created_at': d.createdAt.toUtc().toIso8601String(),
  'updated_at': d.updatedAt.toUtc().toIso8601String(),
};

/// Wire serialization for [DocumentRevision]. The log carries no bodies
/// ([includeContent] false): a client reads the one it shows.
Map<String, dynamic> documentRevisionToWire(
  DocumentRevision r, {
  required bool includeContent,
}) => {
  'id': r.id,
  'document_id': r.documentId,
  'workspace_id': r.workspaceId,
  'revision_number': r.revisionNumber,
  'title': r.title,
  if (includeContent) 'content': r.content,
  'base_revision_id': r.baseRevisionId,
  'author_type': r.authorType,
  'author_id': r.authorId,
  'summary': r.summary,
  'created_at': r.createdAt.toUtc().toIso8601String(),
};

/// Wire serialization for [DocumentUserPrefs].
Map<String, dynamic> documentUserPrefsToWire(DocumentUserPrefs p) => {
  'document_id': p.documentId,
  'workspace_id': p.workspaceId,
  'user_id': p.userId,
  'pinned': p.pinned,
  'favorited': p.favorited,
  'last_viewed_at': p.lastViewedAt?.toUtc().toIso8601String(),
  if (p.canvasViewport != null) 'canvas_viewport': p.canvasViewport!.toJson(),
};

/// Wire serialization for [DocumentCapabilities].
Map<String, dynamic> documentCapabilitiesToWire(DocumentCapabilities c) => {
  'can_view': c.canView,
  'can_edit': c.canEdit,
  'can_share': c.canShare,
  'can_delete': c.canDelete,
};

/// Wire serialization for [DocumentSummary].
Map<String, dynamic> documentSummaryToWire(
  DocumentSummary s, {
  bool includeContent = false,
}) => {
  'document': documentToWire(s.document, includeContent: includeContent),
  'capabilities': documentCapabilitiesToWire(s.capabilities),
  if (s.prefs != null) 'prefs': documentUserPrefsToWire(s.prefs!),
  'child_count': s.childCount,
  'is_shared': s.isShared,
  'is_workspace_shared': s.isWorkspaceShared,
  if (s.excerpt.isNotEmpty) 'excerpt': s.excerpt,
};

/// Wire serialization for [RebacTuple].
Map<String, dynamic> rebacTupleToWire(RebacTuple t) => {
  'workspace_id': t.workspaceId,
  'object': t.object.toJson(),
  'relation': t.relation,
  'subject': t.subject.toJson(),
  'granted_by': t.grantedBy,
  'created_at': t.createdAt.toUtc().toIso8601String(),
};

/// Wire serialization for [RebacGrantView].
Map<String, dynamic> rebacGrantViewToWire(RebacGrantView g) => {
  'tuple': rebacTupleToWire(g.tuple),
  'inherited': g.inherited,
  if (g.sourceObject != null) 'source_object': g.sourceObject!.toJson(),
  if (g.sourceTitle != null) 'source_title': g.sourceTitle,
  if (g.sourceObject?.type == 'document')
    'source_document_id': g.sourceObject!.id,
  if (g.sourceObject?.type == 'document' && g.sourceTitle != null)
    'source_document_title': g.sourceTitle,
};

/// Wire serialization for [DocumentGrantView].
Map<String, dynamic> documentGrantViewToWire(DocumentGrantView g) => {
  'tuple': rebacTupleToWire(g.tuple),
  'inherited': g.inherited,
  if (g.sourceDocumentId != null) 'source_document_id': g.sourceDocumentId,
  if (g.sourceDocumentTitle != null)
    'source_document_title': g.sourceDocumentTitle,
};
