import 'package:cc_domain/core/domain/authz/rebac_engine.dart';
import 'package:cc_domain/core/domain/authz/rebac_ref.dart';
import 'package:cc_domain/core/domain/authz/rebac_repository.dart';
import 'package:cc_domain/features/mcp/domain/repositories/mcp_server_definition_repository.dart';
import 'package:cc_domain/features/mcp/domain/services/mcp_tool_registry.dart'
    show McpServerGrant;

/// Which configured MCP servers a run may call, from the servers' grants.
///
/// A server is used on someone's behalf: a run a person started acts for
/// them, so it gets the servers that person holds `call` on
/// (`mcp_server#call`: an `owner` or `caller` tuple that reaches them,
/// directly, through a team or through `workspace#member`). A run nobody
/// started (a schedule, a webhook, a pipeline) acts for nobody, so it gets
/// only the workspace's servers open to every member: those whose `caller`
/// or `owner` tuple names `workspace:<id>#member`. A member's own servers go
/// only to a run that member started ([forRun]'s `personalUserId`).
class McpServerRunAccess {
  /// Creates the resolver.
  McpServerRunAccess({
    required this._servers,
    required this._rebac,
    required this._tuples,
  });

  final WorkspaceMcpServerRepository _servers;
  final RebacEngine _rebac;
  final RebacRepository _tuples;

  static const String _type = 'mcp_server';

  /// The servers a run in [workspaceId] that [requestedByUserId] started (or
  /// nobody, when null) may call. [personalUserId] is the member whose own
  /// servers the run is handed, or null for none.
  Future<McpServerGrant> forRun({
    required String? workspaceId,
    required String? requestedByUserId,
    required String? personalUserId,
  }) async {
    if (workspaceId == null || workspaceId.isEmpty) {
      return McpServerGrant.none;
    }
    final definitions = await _servers.list(workspaceId);
    if (definitions.isEmpty) {
      return McpServerGrant.none;
    }
    final Set<String> callable;
    if (requestedByUserId != null && requestedByUserId.isNotEmpty) {
      callable = await _rebac.listAccessibleIds(
        workspaceId,
        RebacSubject.user(requestedByUserId),
        _type,
        'call',
        candidateIds: [for (final d in definitions) d.id],
      );
    } else {
      callable = await _openToWorkspace(workspaceId);
    }
    return McpServerGrant(
      workspace: {
        for (final d in definitions)
          if (!d.isPersonal && callable.contains(d.id)) d.name,
      },
      personal: {
        for (final d in definitions)
          if (personalUserId != null &&
              d.userId == personalUserId &&
              callable.contains(d.id))
            d.name,
      },
    );
  }

  /// The servers of [workspaceId] every member may call.
  Future<Set<String>> _openToWorkspace(String workspaceId) async {
    final everyone = RebacSubject.workspaceMembers(workspaceId);
    final rule = _rebac.schema.namespaceOf(_type)!.permissions['call']!;
    return {
      for (final t in await _tuples.tuplesForObjectType(workspaceId, _type))
        if (rule.directRelations.contains(t.relation) && t.subject == everyone)
          t.object.id,
    };
  }
}
