import 'package:cc_domain/cc_domain.dart';
import 'package:cc_domain/core/domain/events/domain_event_bus.dart';
import 'package:cc_domain/core/domain/events/identity_events.dart';
import 'package:cc_domain/core/domain/repositories/workspace_membership_repository.dart';
import 'package:cc_domain/core/domain/value_objects/workspace_role.dart';
import 'package:cc_domain/features/documents/domain/services/document_service.dart';
import 'package:cc_host/cc_host.dart';

/// Builds the ops that take a member out of a workspace.
///
/// [documents] is null on a server without the documents feature: there is
/// then nothing of theirs to hand over.
List<RepoOp> buildMemberRemovalOps({
  required WorkspaceMembershipRepository members,
  required DocumentService? documents,
  required DomainEventBus? eventBus,
}) => [
  // What removing a member would leave behind: how many documents only
  // they own (`members.remove` then needs `document_owner_id`). A count,
  // never the documents: an admin does not read a private document.
  RepoOp(
    name: 'members.removalImpact',
    kind: RepoOpKind.read,
    requiredArgs: ['user_id'],
    minRole: WorkspaceRole.admin,
    handler: (ctx) async {
      final owned = await documents?.listSolelyOwnedBy(
        workspaceId: ctx.workspaceId!,
        userId: ctx.args['user_id'] as String,
      );
      return {'documents': owned?.length ?? 0};
    },
  ),
  // Remove a member (their repo grants go with them). Admin-gated; the
  // owner cannot be removed. Denial of further access is immediate: the
  // role gate re-resolves membership on every op.
  //
  // The documents only they own go to `document_owner_id` (a member), and
  // the removal is refused (`documents_need_owner`) when there are some
  // and nobody is named: no admin can open, share or delete a private
  // document, so it would be lost with its owner.
  RepoOp(
    name: 'members.remove',
    kind: RepoOpKind.mutate,
    requiredArgs: ['user_id'],
    minRole: WorkspaceRole.admin,
    handler: (ctx) async {
      final workspaceId = ctx.workspaceId!;
      final targetUserId = ctx.args['user_id'] as String;
      final documentOwnerId = ctx.args['document_owner_id'];
      if (documentOwnerId != null &&
          (documentOwnerId is! String || documentOwnerId.isEmpty)) {
        throw const ValidationException(
          'document_owner_id must be a member id',
        );
      }
      final target = await members.getMember(workspaceId, targetUserId);
      if (target == null) {
        throw const NotFoundException('Member not found');
      }
      if (target.role == WorkspaceRole.owner) {
        throw const AuthException('The workspace owner cannot be removed');
      }
      // Same peer-admin protection as `members.setRole`: removing a
      // fellow admin is governance, not housekeeping.
      if (target.role == WorkspaceRole.admin &&
          ctx.role != WorkspaceRole.owner) {
        throw const AuthException(
          'Removing an admin requires the workspace owner',
        );
      }
      // Before the membership goes, and their grants with it: a refusal
      // here leaves the member in place with everything they own.
      await documents?.handOverSolelyOwned(
        workspaceId: workspaceId,
        fromUserId: targetUserId,
        toUserId: documentOwnerId as String?,
        grantedBy: RebacSubject.user(ctx.userId).canonical,
      );
      await members.remove(workspaceId, targetUserId);
      eventBus?.publish(
        WorkspaceMemberRemoved(
          workspaceId: workspaceId,
          userId: targetUserId,
          occurredAt: DateTime.now(),
        ),
      );
      return {'ok': true};
    },
  ),
];
