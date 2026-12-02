/// One immutable historical snapshot of a `Document`.
class DocumentRevision {
  /// Creates a [DocumentRevision].
  const DocumentRevision({
    required this.id,
    required this.documentId,
    required this.workspaceId,
    required this.revisionNumber,
    required this.title,
    required this.content,
    this.baseRevisionId,
    required this.authorType,
    this.authorId,
    this.summary,
    required this.createdAt,
  });

  /// Unique revision identifier.
  final String id;

  /// Document this revision belongs to.
  final String documentId;

  /// Owning workspace.
  final String workspaceId;

  /// 1-based monotonic revision number.
  final int revisionNumber;

  /// Document title at this revision.
  final String title;

  /// Full document body at this revision.
  final String content;

  /// Revision id this edit started from (optimistic concurrency).
  final String? baseRevisionId;

  /// Author principal type (`'user'`, `'agent'`, `'system'`).
  final String authorType;

  /// Author principal id, if known.
  final String? authorId;

  /// Optional summary of what changed.
  final String? summary;

  /// When this revision was written.
  final DateTime createdAt;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is DocumentRevision &&
          runtimeType == other.runtimeType &&
          id == other.id &&
          documentId == other.documentId &&
          workspaceId == other.workspaceId &&
          revisionNumber == other.revisionNumber &&
          title == other.title &&
          content == other.content &&
          baseRevisionId == other.baseRevisionId &&
          authorType == other.authorType &&
          authorId == other.authorId &&
          summary == other.summary &&
          createdAt == other.createdAt;

  @override
  int get hashCode => Object.hash(
    id,
    documentId,
    workspaceId,
    revisionNumber,
    title,
    content,
    baseRevisionId,
    authorType,
    authorId,
    summary,
    createdAt,
  );
}
