import 'package:cc_domain/core/domain/authz/rebac_engine.dart';
import 'package:cc_domain/core/domain/authz/rebac_ref.dart';
import 'package:cc_domain/core/domain/repositories/agent_repository.dart';
import 'package:cc_domain/core/domain/repositories/workspace_membership_repository.dart';
import 'package:cc_domain/core/domain/value_objects/workspace_role.dart';
import 'package:cc_domain/features/teams/domain/repositories/team_repository.dart';

/// Server-side [RebacMembershipLookup] backed by [WorkspaceMembershipRepository]
/// and [AgentRepository].
class ServerRebacMembershipLookup implements RebacMembershipLookup {
  /// Creates a [ServerRebacMembershipLookup].
  ServerRebacMembershipLookup({
    required this._members,
    required this._agents,
    TeamRepository? teams,
  });

  final WorkspaceMembershipRepository _members;
  final AgentRepository _agents;

  @override
  Future<WorkspaceRole?> workspaceRole(
    String workspaceId,
    RebacSubject principal,
  ) async {
    if (principal.type == 'user') {
      return (await _members.getMember(workspaceId, principal.id))?.role;
    }
    if (principal.type == 'agent') {
      return (await _agents.getById(workspaceId, principal.id)) != null
          ? WorkspaceRole.member
          : null;
    }
    return null;
  }

  @override
  Future<String?> agentRole(String workspaceId, String agentId) async =>
      (await _agents.getById(workspaceId, agentId))?.role?.name;
}
