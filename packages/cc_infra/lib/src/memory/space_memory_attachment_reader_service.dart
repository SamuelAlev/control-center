import 'package:cc_domain/core/domain/authz/rebac_engine.dart';
import 'package:cc_domain/core/domain/authz/rebac_ref.dart';
import 'package:cc_domain/core/domain/authz/rebac_repository.dart';
import 'package:cc_domain/core/domain/value_objects/workspace_role.dart';
import 'package:cc_domain/features/documents/domain/repositories/document_repository.dart';
import 'package:cc_domain/features/documents/domain/value_objects/document_kind.dart';
import 'package:cc_domain/features/memory/domain/entities/space_memory.dart';
import 'package:cc_domain/features/memory/domain/ports/space_memory_attachment_reader.dart';
import 'package:cc_domain/features/ticketing/domain/repositories/ticket_repository.dart';

/// [SpaceMemoryAttachmentReader] over the workspace's tickets and documents,
/// with the read checks the person's own ops make: the `view` permission of
/// the ticket or document in the ReBAC engine, as that person.
///
/// A run that acts for nobody reads only a target that is open to every
/// member of the workspace: one whose `view` every member holds by their
/// role (a ticket), or that carries a direct `workspace:<id>#member` grant
/// of a relation that gives `view` (a document shared with the workspace).
/// Anything it would have to infer further (a page that inherits a share
/// from its parent) is left unreadable.
///
/// A document in the trash reads as missing. A board's or a blocks
/// document's body is not excerpted: it is a structure, not text.
class SpaceMemoryAttachmentReaderService
    implements SpaceMemoryAttachmentReader {
  /// Creates the reader.
  SpaceMemoryAttachmentReaderService({
    required this._tickets,
    required this._documents,
    required this._rebac,
    required this._tuples,
  });

  final TicketRepository _tickets;
  final DocumentRepository _documents;
  final RebacEngine _rebac;
  final RebacRepository _tuples;

  @override
  Future<List<SpaceMemoryAttachmentView>> read({
    required String workspaceId,
    required String? actingUserId,
    required List<SpaceMemoryAttachment> attachments,
  }) => Future.wait([
    for (final attachment in attachments)
      _readOne(workspaceId, actingUserId, attachment),
  ]);

  Future<SpaceMemoryAttachmentView> _readOne(
    String workspaceId,
    String? actingUserId,
    SpaceMemoryAttachment attachment,
  ) async {
    switch (attachment.kind) {
      case SpaceMemoryAttachmentKind.ticket:
        final ticket = await _tickets.getById(workspaceId, attachment.refId);
        if (ticket == null || ticket.workspaceId != workspaceId) {
          return SpaceMemoryAttachmentView.missing(attachment);
        }
        if (!await _mayView(
          workspaceId,
          actingUserId,
          RebacObject.ticket(ticket.id),
        )) {
          return SpaceMemoryAttachmentView.notReadable(attachment);
        }
        return SpaceMemoryAttachmentView.readable(
          attachment: attachment,
          title: ticket.title,
          state: ticket.status.toStorageString(),
          excerpt: ticket.description,
        );
      case SpaceMemoryAttachmentKind.document:
        final document = await _documents.getById(
          workspaceId,
          attachment.refId,
        );
        if (document == null ||
            document.workspaceId != workspaceId ||
            document.isDeleted) {
          return SpaceMemoryAttachmentView.missing(attachment);
        }
        if (!await _mayView(
          workspaceId,
          actingUserId,
          RebacObject.document(document.id),
        )) {
          return SpaceMemoryAttachmentView.notReadable(attachment);
        }
        return SpaceMemoryAttachmentView.readable(
          attachment: attachment,
          title: document.title,
          state: document.kind.storageName,
          excerpt: document.kind == DocumentKind.text ? document.content : null,
        );
    }
  }

  /// Whether [userId] may view [object]; for null (a run that acts for
  /// nobody), whether every member of the workspace may.
  Future<bool> _mayView(
    String workspaceId,
    String? userId,
    RebacObject object,
  ) async {
    if (userId != null) {
      return _rebac.check(
        workspaceId,
        RebacSubject.user(userId),
        object,
        'view',
      );
    }
    final rule = _rebac.schema.namespaceOf(object.type)?.permissions['view'];
    if (rule == null || rule.excludedRelations.isNotEmpty) {
      return false;
    }
    final implicit = rule.implicitMinWorkspaceRole;
    if (implicit != null && WorkspaceRole.member.atLeast(implicit)) {
      return true;
    }
    final tuples = await _tuples.tuplesForObject(workspaceId, object);
    return tuples.any(
      (t) =>
          rule.directRelations.contains(t.relation) &&
          t.subject.type == 'workspace' &&
          t.subject.id == workspaceId &&
          t.subject.relation == 'member',
    );
  }
}
