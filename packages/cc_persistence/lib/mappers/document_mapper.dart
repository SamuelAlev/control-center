import 'package:cc_domain/core/domain/authz/rebac_tuple.dart';
import 'package:cc_domain/features/documents/domain/entities/document.dart';
import 'package:cc_domain/features/documents/domain/entities/document_revision.dart';
import 'package:cc_domain/features/documents/domain/entities/document_user_prefs.dart';
import 'package:cc_domain/features/documents/domain/value_objects/canvas_viewport.dart';
import 'package:cc_domain/features/documents/domain/value_objects/document_icon.dart';
import 'package:cc_domain/features/documents/domain/value_objects/document_kind.dart';
import 'package:cc_persistence/database/workspace/workspace_database.dart';
import 'package:cc_persistence/mappers/rebac_mapper.dart';
import 'package:drift/drift.dart';

/// Maps between [DocumentsTableData] / [DocumentRevisionsTableData] /
/// [DocumentUserPrefsTableData] / [RebacTuplesTableData] and `cc_domain`
/// entities.
class DocumentMapper {
  /// Creates a [DocumentMapper].
  const DocumentMapper();

  /// Converts a database row to a domain [Document].
  Document toDomain(DocumentsTableData row) => Document(
    id: row.id,
    workspaceId: row.workspaceId,
    parentId: row.parentId,
    kind: DocumentKind.fromStorage(row.kind),
    title: row.title,
    icon: (row.iconType != null && row.iconValue != null)
        ? DocumentIcon(
            type: row.iconType!,
            value: row.iconValue!,
            color: row.iconColor,
          )
        : null,
    content: row.content,
    currentRevisionId: row.currentRevisionId,
    previewBlobRef: row.previewBlobRef,
    previewRevisionId: row.previewRevisionId,
    createdByType: row.createdByType,
    createdById: row.createdById,
    updatedByType: row.updatedByType,
    updatedById: row.updatedById,
    originSpaceId: row.originSpaceId,
    originConversationId: row.originConversationId,
    originTicketId: row.originTicketId,
    artifactSubtype: row.artifactSubtype,
    deletedAt: row.deletedAt,
    deletedById: row.deletedById,
    createdAt: row.createdAt,
    updatedAt: row.updatedAt,
  );

  /// Converts a list of database rows to domain [Document]s.
  List<Document> toDomainList(List<DocumentsTableData> rows) =>
      rows.map(toDomain).toList();

  /// Converts a domain [Document] to a Drift companion.
  DocumentsTableCompanion toCompanion(Document doc) => DocumentsTableCompanion(
    id: Value(doc.id),
    workspaceId: Value(doc.workspaceId),
    parentId: Value(doc.parentId),
    kind: Value(doc.kind.storageName),
    title: Value(doc.title),
    iconType: Value(doc.icon?.type),
    iconValue: Value(doc.icon?.value),
    iconColor: Value(doc.icon?.color),
    content: Value(doc.content),
    currentRevisionId: Value(doc.currentRevisionId),
    previewBlobRef: Value(doc.previewBlobRef),
    previewRevisionId: Value(doc.previewRevisionId),
    createdByType: Value(doc.createdByType),
    createdById: Value(doc.createdById),
    updatedByType: Value(doc.updatedByType),
    updatedById: Value(doc.updatedById),
    originSpaceId: Value(doc.originSpaceId),
    originConversationId: Value(doc.originConversationId),
    originTicketId: Value(doc.originTicketId),
    artifactSubtype: Value(doc.artifactSubtype),
    deletedAt: Value(doc.deletedAt),
    deletedById: Value(doc.deletedById),
    createdAt: Value(doc.createdAt),
    updatedAt: Value(doc.updatedAt),
  );

  /// Converts a revision row to a domain [DocumentRevision].
  DocumentRevision revisionToDomain(DocumentRevisionsTableData row) =>
      DocumentRevision(
        id: row.id,
        documentId: row.documentId,
        workspaceId: row.workspaceId,
        revisionNumber: row.revisionNumber,
        title: row.title,
        content: row.content,
        baseRevisionId: row.baseRevisionId,
        authorType: row.authorType,
        authorId: row.authorId,
        summary: row.summary,
        createdAt: row.createdAt,
      );

  /// Converts a list of revision rows to domain [DocumentRevision]s.
  List<DocumentRevision> revisionsToDomain(
    List<DocumentRevisionsTableData> rows,
  ) => rows.map(revisionToDomain).toList();

  /// Converts a domain [DocumentRevision] to a Drift companion.
  DocumentRevisionsTableCompanion revisionToCompanion(
    DocumentRevision rev,
  ) => DocumentRevisionsTableCompanion(
    id: Value(rev.id),
    documentId: Value(rev.documentId),
    workspaceId: Value(rev.workspaceId),
    revisionNumber: Value(rev.revisionNumber),
    title: Value(rev.title),
    content: Value(rev.content),
    baseRevisionId: Value(rev.baseRevisionId),
    authorType: Value(rev.authorType),
    authorId: Value(rev.authorId),
    summary: Value(rev.summary),
    createdAt: Value(rev.createdAt),
  );

  /// Converts a user-prefs row to domain [DocumentUserPrefs].
  DocumentUserPrefs prefsToDomain(DocumentUserPrefsTableData row) =>
      DocumentUserPrefs(
        documentId: row.documentId,
        workspaceId: row.workspaceId,
        userId: row.userId,
        pinned: row.pinned,
        favorited: row.favorited,
        lastViewedAt: row.lastViewedAt,
        canvasViewport: CanvasViewport.tryCreate(
          centerX: row.canvasCenterX,
          centerY: row.canvasCenterY,
          zoom: row.canvasZoom,
        ),
      );

  /// Converts domain [DocumentUserPrefs] to a Drift companion.
  DocumentUserPrefsTableCompanion prefsToCompanion(DocumentUserPrefs prefs) =>
      DocumentUserPrefsTableCompanion(
        documentId: Value(prefs.documentId),
        workspaceId: Value(prefs.workspaceId),
        userId: Value(prefs.userId),
        pinned: Value(prefs.pinned),
        favorited: Value(prefs.favorited),
        lastViewedAt: Value(prefs.lastViewedAt),
        canvasCenterX: Value(prefs.canvasViewport?.centerX),
        canvasCenterY: Value(prefs.canvasViewport?.centerY),
        canvasZoom: Value(prefs.canvasViewport?.zoom),
      );

  static const _rebacMapper = RebacMapper();

  /// Converts a ReBAC tuple row to domain [RebacTuple].
  RebacTuple tupleToDomain(RebacTuplesTableData row) =>
      _rebacMapper.toDomain(row);

  /// Converts a domain [RebacTuple] to a Drift companion.
  RebacTuplesTableCompanion tupleToCompanion(RebacTuple tuple) =>
      _rebacMapper.toCompanion(tuple);
}
