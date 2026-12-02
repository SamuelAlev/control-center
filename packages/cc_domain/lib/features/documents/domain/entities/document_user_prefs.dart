import 'package:cc_domain/features/documents/domain/value_objects/canvas_viewport.dart';

/// Per-user personal state on a `Document` (pinned, favorited, last viewed,
/// last canvas position).
class DocumentUserPrefs {
  /// Creates a [DocumentUserPrefs].
  const DocumentUserPrefs({
    required this.documentId,
    required this.workspaceId,
    required this.userId,
    this.pinned = false,
    this.favorited = false,
    this.lastViewedAt,
    this.canvasViewport,
  });

  /// Target document id.
  final String documentId;

  /// Owning workspace.
  final String workspaceId;

  /// Human user id.
  final String userId;

  /// Whether this document is pinned to the top of the Documents hub.
  final bool pinned;

  /// Whether this document is starred by [userId].
  final bool favorited;

  /// Last time [userId] opened this document.
  final DateTime? lastViewedAt;

  /// Where [userId] last looked on this canvas. Null for a text document
  /// and for a canvas they have not moved around yet.
  final CanvasViewport? canvasViewport;

  /// Returns a copy with selected fields replaced.
  DocumentUserPrefs copyWith({
    bool? pinned,
    bool? favorited,
    DateTime? lastViewedAt,
    CanvasViewport? canvasViewport,
  }) => DocumentUserPrefs(
    documentId: documentId,
    workspaceId: workspaceId,
    userId: userId,
    pinned: pinned ?? this.pinned,
    favorited: favorited ?? this.favorited,
    lastViewedAt: lastViewedAt ?? this.lastViewedAt,
    canvasViewport: canvasViewport ?? this.canvasViewport,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is DocumentUserPrefs &&
          runtimeType == other.runtimeType &&
          documentId == other.documentId &&
          workspaceId == other.workspaceId &&
          userId == other.userId &&
          pinned == other.pinned &&
          favorited == other.favorited &&
          lastViewedAt == other.lastViewedAt &&
          canvasViewport == other.canvasViewport;

  @override
  int get hashCode => Object.hash(
    documentId,
    workspaceId,
    userId,
    pinned,
    favorited,
    lastViewedAt,
    canvasViewport,
  );
}
