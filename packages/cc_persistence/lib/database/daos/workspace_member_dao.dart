import 'package:cc_persistence/database/tables/rebac_tuples_table.dart';
import 'package:cc_persistence/database/tables/workspace_members_table.dart';
import 'package:cc_persistence/database/workspace/workspace_database.dart';
import 'package:drift/drift.dart';

part 'workspace_member_dao.g.dart';

/// Data access object for [WorkspaceMembersTable] and ReBAC-backed per-repo
/// grants in [RebacTuplesTable].
///
/// Membership is the workspace access boundary; every query here is scoped by
/// `workspaceId` or `userId`. There is deliberately no unscoped listing.
@DriftAccessor(tables: [WorkspaceMembersTable, RebacTuplesTable])
class WorkspaceMemberDao extends DatabaseAccessor<WorkspaceDatabase>
    with _$WorkspaceMemberDaoMixin {
  /// Creates a [WorkspaceMemberDao] for the given database.
  WorkspaceMemberDao(super.attachedDatabase);

  static const _repoRelations = ['read', 'review', 'write'];

  /// Members of [workspaceId], oldest first.
  Future<List<WorkspaceMembersTableData>> getForWorkspace(String workspaceId) =>
      (select(workspaceMembersTable)
            ..where((t) => t.workspaceId.equals(workspaceId))
            ..orderBy([(t) => OrderingTerm.asc(t.joinedAt)]))
          .get();

  /// Watches members of [workspaceId], oldest first.
  Stream<List<WorkspaceMembersTableData>> watchForWorkspace(
    String workspaceId,
  ) =>
      (select(workspaceMembersTable)
            ..where((t) => t.workspaceId.equals(workspaceId))
            ..orderBy([(t) => OrderingTerm.asc(t.joinedAt)]))
          .watch();

  /// The membership of [userId] in [workspaceId], or null.
  Future<WorkspaceMembersTableData?> getMember(
    String workspaceId,
    String userId,
  ) =>
      (select(workspaceMembersTable)..where(
            (t) => t.workspaceId.equals(workspaceId) & t.userId.equals(userId),
          ))
          .getSingleOrNull();

  /// All memberships of [userId] across workspaces (drives the picker: a user
  /// sees only workspaces they belong to). Scoped by user, not workspace.
  Future<List<WorkspaceMembersTableData>> getForUser(String userId) => (select(
    workspaceMembersTable,
  )..where((t) => t.userId.equals(userId))).get();

  /// Watches all memberships of [userId] across workspaces.
  Stream<List<WorkspaceMembersTableData>> watchForUser(String userId) =>
      (select(
        workspaceMembersTable,
      )..where((t) => t.userId.equals(userId))).watch();

  /// Inserts or updates the membership of the entry's user: one statement on
  /// the unique user id. An existing membership keeps its id and join date.
  Future<void> upsert(WorkspaceMembersTableCompanion entry) =>
      into(workspaceMembersTable).insert(
        entry,
        onConflict: DoUpdate(
          (_) => entry.copyWith(
            id: const Value.absent(),
            joinedAt: const Value.absent(),
          ),
          target: [workspaceMembersTable.userId],
        ),
      );

  /// Changes [userId]'s role in [workspaceId].
  Future<int> setRole(String workspaceId, String userId, String role) =>
      (update(workspaceMembersTable)..where(
            (t) => t.workspaceId.equals(workspaceId) & t.userId.equals(userId),
          ))
          .write(WorkspaceMembersTableCompanion(role: Value(role)));

  /// Writes this member's profile overlay. [Value.absent] leaves a field
  /// alone; [Value(null)] inherits the global user row again.
  Future<int> updateProfileOverlay(
    String workspaceId,
    String userId, {
    Value<String?> displayName = const Value.absent(),
    Value<String?> email = const Value.absent(),
    Value<String?> gitAuthorName = const Value.absent(),
    Value<String?> gitAuthorEmail = const Value.absent(),
  }) =>
      (update(workspaceMembersTable)..where(
            (t) => t.workspaceId.equals(workspaceId) & t.userId.equals(userId),
          ))
          .write(
            WorkspaceMembersTableCompanion(
              displayName: displayName,
              email: email,
              gitAuthorName: gitAuthorName,
              gitAuthorEmail: gitAuthorEmail,
            ),
          );

  /// Removes [userId] from [workspaceId], along with all their ReBAC tuples.
  Future<void> remove(String workspaceId, String userId) => transaction(() async {
    await (delete(rebacTuplesTable)..where(
          (t) =>
              t.workspaceId.equals(workspaceId) &
              t.subjectType.equals('user') &
              t.subjectId.equals(userId) &
              t.subjectRelation.equals(''),
        ))
        .go();
    await (delete(workspaceMembersTable)..where(
          (t) => t.workspaceId.equals(workspaceId) & t.userId.equals(userId),
        ))
        .go();
  });

  /// Per-repo ReBAC tuples of [userId] in [workspaceId].
  Future<List<RebacTuplesTableData>> getRepoGrants(
    String workspaceId,
    String userId,
  ) =>
      (select(rebacTuplesTable)..where(
            (t) =>
                t.workspaceId.equals(workspaceId) &
                t.objectType.equals('repo') &
                t.subjectType.equals('user') &
                t.subjectId.equals(userId) &
                t.subjectRelation.equals('') &
                t.relation.isIn(_repoRelations),
          ))
          .get();

  /// Watches per-repo ReBAC tuples of [userId] in [workspaceId].
  Stream<List<RebacTuplesTableData>> watchRepoGrants(
    String workspaceId,
    String userId,
  ) =>
      (select(rebacTuplesTable)..where(
            (t) =>
                t.workspaceId.equals(workspaceId) &
                t.objectType.equals('repo') &
                t.subjectType.equals('user') &
                t.subjectId.equals(userId) &
                t.subjectRelation.equals('') &
                t.relation.isIn(_repoRelations),
          ))
          .watch();

  /// Atomically sets [userId]'s repo grant level (`read` | `review` | `write`)
  /// on [repoId] in [workspaceId].
  Future<void> upsertRepoGrant({
    required String workspaceId,
    required String userId,
    required String repoId,
    required String level,
    DateTime? updatedAt,
  }) => transaction(() async {
    await (delete(rebacTuplesTable)..where(
          (t) =>
              t.workspaceId.equals(workspaceId) &
              t.objectType.equals('repo') &
              t.objectId.equals(repoId) &
              t.subjectType.equals('user') &
              t.subjectId.equals(userId) &
              t.subjectRelation.equals('') &
              t.relation.isIn(_repoRelations),
        ))
        .go();
    await into(rebacTuplesTable).insert(
      RebacTuplesTableCompanion.insert(
        workspaceId: workspaceId,
        objectType: 'repo',
        objectId: repoId,
        relation: level,
        subjectType: 'user',
        subjectId: userId,
        subjectRelation: const Value(''),
        createdAt: Value(updatedAt ?? DateTime.now().toUtc()),
      ),
      onConflict: DoUpdate(
        (_) => RebacTuplesTableCompanion(
          createdAt: Value(updatedAt ?? DateTime.now().toUtc()),
        ),
        target: [
          rebacTuplesTable.objectType,
          rebacTuplesTable.objectId,
          rebacTuplesTable.relation,
          rebacTuplesTable.subjectType,
          rebacTuplesTable.subjectId,
          rebacTuplesTable.subjectRelation,
        ],
      ),
    );
  });

  /// Removes [userId]'s grant on [repoId] in [workspaceId].
  Future<int> removeRepoGrant(
    String workspaceId,
    String userId,
    String repoId,
  ) =>
      (delete(rebacTuplesTable)..where(
            (t) =>
                t.workspaceId.equals(workspaceId) &
                t.objectType.equals('repo') &
                t.objectId.equals(repoId) &
                t.subjectType.equals('user') &
                t.subjectId.equals(userId) &
                t.subjectRelation.equals('') &
                t.relation.isIn(_repoRelations),
          ))
          .go();
}
