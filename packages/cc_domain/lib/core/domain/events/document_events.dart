import 'package:cc_domain/core/domain/events/domain_event_bus.dart';

/// Fired when a workspace document is created, updated, moved, deleted, or restored.
class DocumentChanged implements DomainEvent {
  /// Creates a [DocumentChanged].
  const DocumentChanged({
    required this.workspaceId,
    required this.documentId,
    this.deleted = false,
    required this.occurredAt,
  });

  /// Owning workspace.
  final String workspaceId;

  /// Changed document id.
  final String documentId;

  /// True when the change soft-deleted or purged the document.
  final bool deleted;

  @override
  final DateTime occurredAt;
}

/// Fired when stored files leave a document's body: a save of a board that
/// no longer names them (a picture, video or PDF node deleted from it), or
/// a document of any kind deleted for good.
///
/// It says only that this body let go of them. Whether anything else still
/// holds a file, and when its bytes go, is decided by whoever listens.
class DocumentFilesDropped implements DomainEvent {
  /// Creates a [DocumentFilesDropped].
  const DocumentFilesDropped({
    required this.workspaceId,
    required this.documentId,
    required this.refs,
    required this.occurredAt,
  });

  /// Owning workspace.
  final String workspaceId;

  /// The document that let go of them.
  final String documentId;

  /// The `blob:sha256:…` references that left its body.
  final Set<String> refs;

  @override
  final DateTime occurredAt;
}

/// Fired when a ReBAC relation tuple is granted, revoked, or reparented.
class RebacTupleChanged implements DomainEvent {
  /// Creates a [RebacTupleChanged].
  const RebacTupleChanged({
    required this.workspaceId,
    required this.objectType,
    required this.objectId,
    required this.occurredAt,
  });

  /// Owning workspace.
  final String workspaceId;

  /// Target object namespace (e.g. `'document'`).
  final String objectType;

  /// Target object id.
  final String objectId;

  @override
  final DateTime occurredAt;
}
