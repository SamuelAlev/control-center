import 'package:cc_domain/features/documents/domain/value_objects/document_icon.dart';
import 'package:cc_domain/features/documents/domain/value_objects/document_kind.dart';

/// A workspace-scoped collaborative document (`text` Markdown, `canvas`
/// `.markdraw` diagram, or `blocks` reserved for Artifacts unification).
class Document {
  /// Creates a [Document].
  Document({
    required this.id,
    required this.workspaceId,
    this.parentId,
    this.kind = DocumentKind.text,
    required this.title,
    this.icon,
    this.content = '',
    this.currentRevisionId,
    this.previewBlobRef,
    this.previewRevisionId,
    required this.createdByType,
    required this.createdById,
    required this.updatedByType,
    required this.updatedById,
    this.originSpaceId,
    this.originConversationId,
    this.originTicketId,
    this.artifactSubtype,
    this.deletedAt,
    this.deletedById,
    required this.createdAt,
    required this.updatedAt,
  }) {
    if (id.trim().isEmpty) {
      throw ArgumentError.value(id, 'id', 'Must not be empty');
    }
    if (workspaceId.trim().isEmpty) {
      throw ArgumentError.value(workspaceId, 'workspaceId', 'Must not be empty');
    }
    if (title.trim().isEmpty) {
      throw ArgumentError.value(title, 'title', 'Document title must not be empty');
    }
  }

  /// Unique document identifier.
  final String id;

  /// Owning workspace.
  final String workspaceId;

  /// Optional parent document id for hierarchical sub-pages.
  final String? parentId;

  /// Document editor / storage kind.
  final DocumentKind kind;

  /// Display title.
  final String title;

  /// Optional custom icon or emoji badge.
  final DocumentIcon? icon;

  /// Head document body (Markdown, `.markdraw`, or `blocks@1` envelope).
  final String content;

  /// Current head revision id (optimistic-concurrency token).
  final String? currentRevisionId;

  /// `blob:sha256:...` PNG snapshot for canvas previews & vision `@mention`.
  final String? previewBlobRef;

  /// Revision id that [previewBlobRef] was rendered from.
  final String? previewRevisionId;

  /// `'user'`, `'agent'`, or `'system'`.
  final String createdByType;

  /// Creator principal id.
  final String createdById;

  /// `'user'`, `'agent'`, or `'system'`.
  final String updatedByType;

  /// Last editor principal id.
  final String updatedById;

  /// Phase-0 Artifacts migration hook: space where an artifact originated.
  final String? originSpaceId;

  /// Phase-0 Artifacts migration hook: conversation where an artifact originated.
  final String? originConversationId;

  /// Phase-0 Artifacts migration hook: ticket an artifact belongs to.
  final String? originTicketId;

  /// Phase-0 Artifacts migration hook: `plan | document | diff | report | note`.
  final String? artifactSubtype;

  /// Soft-delete timestamp (non-null when in Recently Deleted).
  final DateTime? deletedAt;

  /// Principal id that soft-deleted this document.
  final String? deletedById;

  /// When created.
  final DateTime createdAt;

  /// When last updated.
  final DateTime updatedAt;

  /// Whether this document is currently in the trash.
  bool get isDeleted => deletedAt != null;

  /// Whether [previewBlobRef] exists and matches [currentRevisionId].
  bool get hasFreshPreview =>
      previewBlobRef != null &&
      previewBlobRef!.isNotEmpty &&
      previewRevisionId != null &&
      currentRevisionId != null &&
      previewRevisionId == currentRevisionId;

  /// Returns a copy with selected fields replaced.
  Document copyWith({
    String? id,
    String? workspaceId,
    String? parentId,
    bool clearParentId = false,
    DocumentKind? kind,
    String? title,
    DocumentIcon? icon,
    bool clearIcon = false,
    String? content,
    String? currentRevisionId,
    bool clearCurrentRevisionId = false,
    String? previewBlobRef,
    bool clearPreviewBlobRef = false,
    String? previewRevisionId,
    bool clearPreviewRevisionId = false,
    String? createdByType,
    String? createdById,
    String? updatedByType,
    String? updatedById,
    String? originSpaceId,
    String? originConversationId,
    String? originTicketId,
    String? artifactSubtype,
    DateTime? deletedAt,
    bool clearDeletedAt = false,
    String? deletedById,
    bool clearDeletedById = false,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Document(
      id: id ?? this.id,
      workspaceId: workspaceId ?? this.workspaceId,
      parentId: clearParentId ? null : (parentId ?? this.parentId),
      kind: kind ?? this.kind,
      title: title ?? this.title,
      icon: clearIcon ? null : (icon ?? this.icon),
      content: content ?? this.content,
      currentRevisionId: clearCurrentRevisionId
          ? null
          : (currentRevisionId ?? this.currentRevisionId),
      previewBlobRef: clearPreviewBlobRef
          ? null
          : (previewBlobRef ?? this.previewBlobRef),
      previewRevisionId: clearPreviewRevisionId
          ? null
          : (previewRevisionId ?? this.previewRevisionId),
      createdByType: createdByType ?? this.createdByType,
      createdById: createdById ?? this.createdById,
      updatedByType: updatedByType ?? this.updatedByType,
      updatedById: updatedById ?? this.updatedById,
      originSpaceId: originSpaceId ?? this.originSpaceId,
      originConversationId: originConversationId ?? this.originConversationId,
      originTicketId: originTicketId ?? this.originTicketId,
      artifactSubtype: artifactSubtype ?? this.artifactSubtype,
      deletedAt: clearDeletedAt ? null : (deletedAt ?? this.deletedAt),
      deletedById: clearDeletedById ? null : (deletedById ?? this.deletedById),
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Document &&
          runtimeType == other.runtimeType &&
          id == other.id &&
          workspaceId == other.workspaceId &&
          parentId == other.parentId &&
          kind == other.kind &&
          title == other.title &&
          icon == other.icon &&
          content == other.content &&
          currentRevisionId == other.currentRevisionId &&
          previewBlobRef == other.previewBlobRef &&
          previewRevisionId == other.previewRevisionId &&
          createdByType == other.createdByType &&
          createdById == other.createdById &&
          updatedByType == other.updatedByType &&
          updatedById == other.updatedById &&
          originSpaceId == other.originSpaceId &&
          originConversationId == other.originConversationId &&
          originTicketId == other.originTicketId &&
          artifactSubtype == other.artifactSubtype &&
          deletedAt == other.deletedAt &&
          deletedById == other.deletedById &&
          createdAt == other.createdAt &&
          updatedAt == other.updatedAt;

  @override
  int get hashCode => Object.hashAll([
    id,
    workspaceId,
    parentId,
    kind,
    title,
    icon,
    content,
    currentRevisionId,
    previewBlobRef,
    previewRevisionId,
    createdByType,
    createdById,
    updatedByType,
    updatedById,
    originSpaceId,
    originConversationId,
    originTicketId,
    artifactSubtype,
    deletedAt,
    deletedById,
    createdAt,
    updatedAt,
  ]);
}
