import 'package:cc_persistence/database/tables/pr_reminders_table.dart';
import 'package:cc_persistence/database/workspace/workspace_database.dart';
import 'package:drift/drift.dart';

part 'pr_reminder_dao.g.dart';

/// Data access for people's pull request reminders.
@DriftAccessor(tables: [PrRemindersTable])
class PrReminderDao extends DatabaseAccessor<WorkspaceDatabase>
    with _$PrReminderDaoMixin {
  /// Creates a [PrReminderDao].
  PrReminderDao(super.db);

  Expression<bool> _personPr(
    $PrRemindersTableTable r, {
    required String workspaceId,
    required String userId,
    required String forge,
    required String repoFullName,
    required int prNumber,
  }) =>
      r.workspaceId.equals(workspaceId) &
      r.userId.equals(userId) &
      r.forge.equals(forge) &
      r.repoFullName.equals(repoFullName) &
      r.prNumber.equals(prNumber);

  /// [userId]'s reminder on the pull request, or null.
  Future<PrRemindersTableData?> find({
    required String workspaceId,
    required String userId,
    required String forge,
    required String repoFullName,
    required int prNumber,
  }) =>
      (select(prRemindersTable)..where(
            (r) => _personPr(
              r,
              workspaceId: workspaceId,
              userId: userId,
              forge: forge,
              repoFullName: repoFullName,
              prNumber: prNumber,
            ),
          ))
          .getSingleOrNull();

  /// Writes [row], replacing the same person's reminder on the same pull
  /// request (the unique `idx_pr_reminders_person_pr`).
  Future<void> upsert(PrRemindersTableCompanion row) =>
      into(prRemindersTable).insert(
        row,
        onConflict: DoUpdate(
          (_) => PrRemindersTableCompanion(
            id: row.id,
            prTitle: row.prTitle,
            remindAt: row.remindAt,
            createdAt: row.createdAt,
          ),
          target: [
            prRemindersTable.userId,
            prRemindersTable.forge,
            prRemindersTable.repoFullName,
            prRemindersTable.prNumber,
          ],
        ),
      );

  /// Deletes [userId]'s reminder on the pull request. Returns rows deleted.
  Future<int> deleteFor({
    required String workspaceId,
    required String userId,
    required String forge,
    required String repoFullName,
    required int prNumber,
  }) =>
      (delete(prRemindersTable)..where(
            (r) => _personPr(
              r,
              workspaceId: workspaceId,
              userId: userId,
              forge: forge,
              repoFullName: repoFullName,
              prNumber: prNumber,
            ),
          ))
          .go();

  /// Every reminder in [workspaceId] due at or before [now], oldest first.
  Future<List<PrRemindersTableData>> due(String workspaceId, DateTime now) =>
      (select(prRemindersTable)
            ..where(
              (r) =>
                  r.workspaceId.equals(workspaceId) &
                  r.remindAt.isSmallerOrEqualValue(now.toUtc()),
            )
            ..orderBy([(r) => OrderingTerm.asc(r.remindAt)]))
          .get();

  /// Deletes reminder [id] only while it still fires at [remindAt]: one set
  /// again after it was read keeps its new time. Returns rows deleted.
  Future<int> deleteFired(String id, DateTime remindAt) => (delete(
    prRemindersTable,
  )..where((r) => r.id.equals(id) & r.remindAt.equals(remindAt.toUtc()))).go();
}
