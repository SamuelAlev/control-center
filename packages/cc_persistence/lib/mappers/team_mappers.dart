import 'package:cc_domain/features/teams/domain/entities/team.dart';
import 'package:cc_domain/features/teams/domain/entities/team_member.dart';
import 'package:cc_persistence/database/workspace/workspace_database.dart';
import 'package:drift/drift.dart' show Value;

/// Converts a [Team] entity to a Drift companion for persistence.
TeamsTableCompanion teamToCompanion(Team t) {
  return TeamsTableCompanion(
    id: Value(t.id),
    workspaceId: Value(t.workspaceId),
    name: Value(t.name),
    description: Value(t.description),
    leaderId: Value(t.leaderId),
    instructions: Value(t.instructions),
    createdAt: Value(t.createdAt),
  );
}

/// Reconstructs a [Team] from a database row.
Team teamFromRow(TeamsTableData row) {
  return Team(
    id: row.id,
    workspaceId: row.workspaceId,
    name: row.name,
    description: row.description,
    leaderId: row.leaderId,
    instructions: row.instructions,
    createdAt: row.createdAt,
  );
}

/// Converts a [TeamMember] entity to a ReBAC tuple companion.
RebacTuplesTableCompanion teamMemberToTupleCompanion(
  String workspaceId,
  TeamMember m, {
  String subjectType = 'agent',
}) {
  return RebacTuplesTableCompanion(
    workspaceId: Value(workspaceId),
    objectType: const Value('team'),
    objectId: Value(m.teamId),
    relation: Value(m.role.toStorageString()),
    subjectType: Value(subjectType),
    subjectId: Value(m.agentId),
    subjectRelation: const Value(''),
  );
}

/// Reconstructs a [TeamMember] from a ReBAC tuple row.
TeamMember teamMemberFromTuple(RebacTuplesTableData row) {
  return TeamMember(
    teamId: row.objectId,
    agentId: row.subjectId,
    role: TeamMemberRole.fromString(row.relation),
  );
}
