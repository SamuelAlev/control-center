import 'package:cc_domain/core/domain/authz/rebac_engine.dart';
import 'package:cc_domain/core/domain/authz/rebac_ref.dart';
import 'package:cc_domain/core/domain/authz/rebac_repository.dart';
import 'package:cc_domain/core/domain/authz/rebac_tuple.dart';
import 'package:cc_domain/core/domain/repositories/agent_repository.dart';
import 'package:cc_domain/core/domain/repositories/workspace_membership_repository.dart';
import 'package:cc_persistence/cc_persistence.dart';
import 'package:cc_server_core/src/authz/server_rebac_membership.dart';

import 'test_database.dart';

/// The engine the server runs, over a real tuple store, for a catalog test.
///
/// Membership is answered by the test's own `members` and `agents`, as the
/// server answers it from its repositories: whoever they do not know holds
/// nothing. Grants are the tuples in [tuples]; seed what the fixture needs
/// (an open space's `workspace#member` editor, a meeting's, an agent's).
final class RebacFixture {
  RebacFixture._(this.global, this.dbs, this.tuples, this.engine);

  /// Builds the fixture with workspaces [workspaceIds] registered.
  static Future<RebacFixture> open({
    required WorkspaceMembershipRepository members,
    required AgentRepository agents,
    List<String> workspaceIds = const ['ws-1'],
    GlobalDatabase? global,
    WorkspaceDatabaseManager? dbs,
  }) async {
    final g = global ?? createTestGlobalDatabase();
    final d = dbs ?? createTestWorkspaceDatabases(global: g);
    for (final ws in workspaceIds) {
      await seedTestWorkspace(g, d, ws);
    }
    final tuples = DaoRebacRepository(d);
    return RebacFixture._(
      g,
      d,
      tuples,
      RebacEngine(
        repository: tuples,
        membership: ServerRebacMembershipLookup(
          members: members,
          agents: agents,
        ),
      ),
    );
  }

  /// The server-wide database.
  final GlobalDatabase global;

  /// The workspace databases the tuples live in.
  final WorkspaceDatabaseManager dbs;

  /// The tuple store.
  final RebacRepository tuples;

  /// The engine over [tuples].
  final RebacEngine engine;

  /// Grants [relation] on [object] in [workspaceId] to every member of it.
  Future<void> openToWorkspace(
    String workspaceId,
    RebacObject object,
    String relation,
  ) => tuples.writeTuple(
    RebacTuple(
      workspaceId: workspaceId,
      object: object,
      relation: relation,
      subject: RebacSubject.workspaceMembers(workspaceId),
      createdAt: DateTime.utc(2026),
    ),
  );

  /// Opens space [spaceId] to every member of [workspaceId], as a space
  /// created through the messaging repository is (`editor` for
  /// `workspace#member`).
  Future<void> openSpace(String workspaceId, String spaceId) =>
      openToWorkspace(workspaceId, RebacObject.space(spaceId), 'editor');

  /// Closes the databases.
  Future<void> close() async {
    await dbs.closeAll();
    await global.close();
  }
}
