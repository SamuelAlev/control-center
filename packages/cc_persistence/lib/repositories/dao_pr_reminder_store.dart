import 'package:cc_domain/core/domain/value_objects/forge_host.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pr_reminder.dart';
import 'package:cc_domain/features/pr_review/domain/repositories/pr_reminder_repository.dart';
import 'package:cc_persistence/database/daos/pr_reminder_dao.dart';
import 'package:cc_persistence/database/workspace/workspace_database.dart';
import 'package:cc_persistence/database/workspace_database_manager.dart';
import 'package:drift/drift.dart';

/// Drift-backed [PrReminderStore]: each workspace's reminders live in that
/// workspace's own database, resolved per call.
class DaoPrReminderStore implements PrReminderStore {
  /// Creates a [DaoPrReminderStore] over the per-workspace databases.
  DaoPrReminderStore(this._dbs);

  final WorkspaceDatabaseManager _dbs;

  PrReminderDao _dao(String workspaceId) => _dbs.of(workspaceId).prReminderDao;

  PrReminder _toDomain(PrRemindersTableData row) => PrReminder(
    id: row.id,
    workspaceId: row.workspaceId,
    userId: row.userId,
    forge: ForgeHost.fromWire(row.forge),
    repoFullName: row.repoFullName,
    prNumber: row.prNumber,
    prTitle: row.prTitle,
    remindAt: row.remindAt,
    createdAt: row.createdAt,
  );

  @override
  Future<PrReminder?> find({
    required String workspaceId,
    required String userId,
    required ForgeHost forge,
    required String repoFullName,
    required int prNumber,
  }) async {
    final row = await _dao(workspaceId).find(
      workspaceId: workspaceId,
      userId: userId,
      forge: forge.wire,
      repoFullName: repoFullName,
      prNumber: prNumber,
    );
    return row == null ? null : _toDomain(row);
  }

  @override
  Future<PrReminder> upsert(PrReminder reminder) async {
    await _dao(reminder.workspaceId).upsert(
      PrRemindersTableCompanion.insert(
        id: reminder.id,
        workspaceId: reminder.workspaceId,
        userId: reminder.userId,
        forge: reminder.forge.wire,
        repoFullName: reminder.repoFullName,
        prNumber: reminder.prNumber,
        prTitle: Value(reminder.prTitle),
        remindAt: reminder.remindAt,
        createdAt: reminder.createdAt,
      ),
    );
    return reminder;
  }

  @override
  Future<bool> delete({
    required String workspaceId,
    required String userId,
    required ForgeHost forge,
    required String repoFullName,
    required int prNumber,
  }) async =>
      await _dao(workspaceId).deleteFor(
        workspaceId: workspaceId,
        userId: userId,
        forge: forge.wire,
        repoFullName: repoFullName,
        prNumber: prNumber,
      ) >
      0;

  @override
  Future<List<PrReminder>> due(String workspaceId, DateTime now) async => [
    for (final row in await _dao(workspaceId).due(workspaceId, now))
      _toDomain(row),
  ];

  @override
  Future<bool> remove(PrReminder reminder) async =>
      await _dao(
        reminder.workspaceId,
      ).deleteFired(reminder.id, reminder.remindAt) >
      0;
}
