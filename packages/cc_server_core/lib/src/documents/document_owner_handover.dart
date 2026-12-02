import 'package:cc_domain/core/domain/repositories/workspace_membership_repository.dart';
import 'package:cc_domain/core/domain/value_objects/workspace_role.dart';
import 'package:cc_domain/features/documents/domain/services/document_service.dart';
import 'package:cc_host/cc_host.dart' show CcHostLog;

/// Who a document is attributed to when the server chose its new owner.
const String kDocumentHandoverByServer = 'server:member_removed';

/// Keeps a member's documents reachable when they are removed with nobody
/// there to name a new owner. Call it before the membership is removed: the
/// member's grants are deleted with it, and what they alone owned would then
/// be a document no one can open, share or delete.
///
/// An admin removing a member is asked (`members.remove` takes the new
/// owner). A removal no person made — SCIM deprovisioning — has nobody to
/// ask: the documents only [userId] owns in [workspaceId] go to the workspace
/// owner, the one person accountable for the workspace. Returns how many
/// documents changed owner.
///
/// Never throws: a deprovisioned person loses access whether or not their
/// documents could be handed over.
Future<int> handDocumentsToWorkspaceOwner({
  required DocumentService documents,
  required WorkspaceMembershipRepository members,
  required String workspaceId,
  required String userId,
}) async {
  try {
    final owner = (await members.getForWorkspace(
      workspaceId,
    )).where((m) => m.role == WorkspaceRole.owner).firstOrNull;
    if (owner == null || owner.userId == userId) {
      CcHostLog.warning(
        'workspace $workspaceId has no owner to take the documents of '
        'removed member $userId',
      );
      return 0;
    }
    return await documents.handOverSolelyOwned(
      workspaceId: workspaceId,
      fromUserId: userId,
      toUserId: owner.userId,
      grantedBy: kDocumentHandoverByServer,
    );
  } on Object catch (e) {
    CcHostLog.warning(
      'documents of removed member $userId in $workspaceId not handed '
      'over: $e',
    );
    return 0;
  }
}
