import 'package:cc_domain/core/domain/authz/rebac_engine.dart';
import 'package:cc_domain/core/domain/authz/rebac_ref.dart';
import 'package:cc_domain/core/domain/repositories/workspace_membership_repository.dart';
import 'package:cc_domain/core/domain/value_objects/workspace_role.dart';

/// Server-side [RebacMembershipLookup] backed by
/// [WorkspaceMembershipRepository]: only people belong to a workspace.
class ServerRebacMembershipLookup implements RebacMembershipLookup {
  /// Creates a [ServerRebacMembershipLookup].
  ServerRebacMembershipLookup({required this._members});

  final WorkspaceMembershipRepository _members;

  @override
  Future<WorkspaceRole?> workspaceRole(
    String workspaceId,
    RebacSubject principal,
  ) async {
    if (principal.type == 'user') {
      return (await _members.getMember(workspaceId, principal.id))?.role;
    }
    return null;
  }
}
