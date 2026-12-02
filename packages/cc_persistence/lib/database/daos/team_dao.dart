import 'package:cc_persistence/database/tables/rebac_tuples_table.dart';
import 'package:cc_persistence/database/tables/teams_table.dart';
import 'package:cc_persistence/database/workspace/workspace_database.dart';
import 'package:drift/drift.dart';

part 'team_dao.g.dart';

@DriftAccessor(tables: [TeamsTable, RebacTuplesTable])
/// Data access for teams and their ReBAC-backed members (`object_type='team'`).
class TeamDao extends DatabaseAccessor<WorkspaceDatabase> with _$TeamDaoMixin {
  /// Creates a [TeamDao].
  TeamDao(super.db);

  static const _memberRelations = ['leader', 'member'];

  // ── Teams ──────────────────────────────────────────────────────

  /// Inserts a new team row (and seeds `leader` ReBAC tuple when `leaderId` is
  /// present).
  Future<void> insertTeam(TeamsTableCompanion team) => transaction(() async {
    await into(teamsTable).insert(team);
    final leaderId = team.leaderId.present ? team.leaderId.value : null;
    if (leaderId != null && leaderId.isNotEmpty) {
      await _setLeaderTuple(
        workspaceId: team.workspaceId.value,
        teamId: team.id.value,
        leaderId: leaderId,
      );
    }
  });

  /// Replaces a team row (and updates the team's `leader` ReBAC tuple).
  Future<void> updateTeam(TeamsTableCompanion team) => transaction(() async {
    await update(teamsTable).replace(team);
    final leaderId = team.leaderId.present ? team.leaderId.value : null;
    await _setLeaderTuple(
      workspaceId: team.workspaceId.value,
      teamId: team.id.value,
      leaderId: leaderId,
    );
  });

  /// Deletes a team by id and clears its ReBAC tuples.
  Future<void> deleteTeam(String id) => transaction(() async {
    await (delete(rebacTuplesTable)..where(
          (t) =>
              (t.objectType.equals('team') & t.objectId.equals(id)) |
              (t.subjectType.equals('team') & t.subjectId.equals(id)),
        ))
        .go();
    await (delete(teamsTable)..where((t) => t.id.equals(id))).go();
  });

  /// Reads a team by id.
  Future<TeamsTableData?> getTeam(String id) =>
      (select(teamsTable)..where((t) => t.id.equals(id))).getSingleOrNull();

  /// Reads all teams in a workspace.
  Future<List<TeamsTableData>> teamsForWorkspace(String workspaceId) => (select(
    teamsTable,
  )..where((t) => t.workspaceId.equals(workspaceId))).get();

  /// Watches teams in a workspace.
  Stream<List<TeamsTableData>> watchTeamsForWorkspace(String workspaceId) =>
      (select(
        teamsTable,
      )..where((t) => t.workspaceId.equals(workspaceId))).watch();

  // ── Members (ReBAC-backed) ─────────────────────────────────────

  /// Adds an agent (or user) to a team, ignoring duplicates for the same
  /// `(teamId, subjectId)`.
  Future<void> addMember(RebacTuplesTableCompanion member) =>
      transaction(() async {
        final existing =
            await (select(rebacTuplesTable)
                  ..where(
                    (t) =>
                        t.workspaceId.equals(member.workspaceId.value) &
                        t.objectType.equals('team') &
                        t.objectId.equals(member.objectId.value) &
                        t.subjectType.equals(member.subjectType.value) &
                        t.subjectId.equals(member.subjectId.value) &
                        t.subjectRelation.equals('') &
                        t.relation.isIn(_memberRelations),
                  )
                  ..limit(1))
                .getSingleOrNull();
        if (existing != null) {
          return;
        }
        await into(rebacTuplesTable).insert(
          member,
          mode: InsertMode.insertOrIgnore,
        );
      });

  /// Removes a principal from a team.
  Future<void> removeMember(String teamId, String agentId) =>
      (delete(rebacTuplesTable)..where(
            (t) =>
                t.objectType.equals('team') &
                t.objectId.equals(teamId) &
                t.subjectType.equals('agent') &
                t.subjectId.equals(agentId) &
                t.subjectRelation.equals('') &
                t.relation.isIn(_memberRelations),
          ))
          .go();

  /// Reads members of a team.
  Future<List<RebacTuplesTableData>> membersOf(String teamId) =>
      (select(rebacTuplesTable)
            ..where(
              (t) =>
                  t.objectType.equals('team') &
                  t.objectId.equals(teamId) &
                  // The roster is agents. A person on the team's tuples is
                  // its manager, never someone to dispatch to.
                  t.subjectType.equals('agent') &
                  t.subjectRelation.equals('') &
                  t.relation.isIn(_memberRelations),
            )
            ..orderBy([
              (t) => OrderingTerm.asc(t.createdAt),
              (t) => OrderingTerm.asc(t.subjectId),
            ]))
          .get();

  /// Watches members of a team.
  Stream<List<RebacTuplesTableData>> watchMembersOf(String teamId) =>
      (select(rebacTuplesTable)
            ..where(
              (t) =>
                  t.objectType.equals('team') &
                  t.objectId.equals(teamId) &
                  // The roster is agents. A person on the team's tuples is
                  // its manager, never someone to dispatch to.
                  t.subjectType.equals('agent') &
                  t.subjectRelation.equals('') &
                  t.relation.isIn(_memberRelations),
            )
            ..orderBy([
              (t) => OrderingTerm.asc(t.createdAt),
              (t) => OrderingTerm.asc(t.subjectId),
            ]))
          .watch();

  /// Makes agent [leaderId] the team's one leader. The agent who led before
  /// stays on the team as a member, and the new leader's member seat becomes
  /// the leader seat (one seat per agent). Touches the agent roster only.
  Future<void> _setLeaderTuple({
    required String workspaceId,
    required String teamId,
    required String? leaderId,
  }) async {
    Expression<bool> seat($RebacTuplesTableTable t) =>
        t.workspaceId.equals(workspaceId) &
        t.objectType.equals('team') &
        t.objectId.equals(teamId) &
        t.subjectType.equals('agent') &
        t.subjectRelation.equals('');
    final leaders = await (select(
      rebacTuplesTable,
    )..where((t) => seat(t) & t.relation.equals('leader'))).get();
    for (final previous in leaders) {
      if (previous.subjectId == leaderId) {
        continue;
      }
      await (delete(rebacTuplesTable)..where(
            (t) =>
                seat(t) &
                t.relation.equals('leader') &
                t.subjectId.equals(previous.subjectId),
          ))
          .go();
      await into(rebacTuplesTable).insert(
        RebacTuplesTableCompanion.insert(
          workspaceId: workspaceId,
          objectType: 'team',
          objectId: teamId,
          relation: 'member',
          subjectType: 'agent',
          subjectId: previous.subjectId,
          subjectRelation: const Value(''),
          createdAt: Value(previous.createdAt),
        ),
        mode: InsertMode.insertOrIgnore,
      );
    }
    if (leaderId != null && leaderId.isNotEmpty) {
      await (delete(rebacTuplesTable)..where(
            (t) =>
                seat(t) &
                t.relation.equals('member') &
                t.subjectId.equals(leaderId),
          ))
          .go();
      await into(rebacTuplesTable).insert(
        RebacTuplesTableCompanion.insert(
          workspaceId: workspaceId,
          objectType: 'team',
          objectId: teamId,
          relation: 'leader',
          subjectType: 'agent',
          subjectId: leaderId,
          subjectRelation: const Value(''),
        ),
        mode: InsertMode.insertOrIgnore,
      );
    }
  }
}
