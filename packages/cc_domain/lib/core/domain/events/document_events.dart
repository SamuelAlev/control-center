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
