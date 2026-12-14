import 'package:drift/drift.dart';

/// A person's pending reminders about pull requests.
///
/// One row per person and pull request (`idx_pr_reminders_person_pr`): setting
/// a reminder again replaces it. A row is deleted when its reminder fires or is
/// cancelled, so every row is pending. The server's reminder sweep reads due
/// rows by `remind_at` (`idx_pr_reminders_due`) with no lower bound, which is
/// what catches up reminders that came due while the server was down.
@TableIndex(
  name: 'idx_pr_reminders_person_pr',
  columns: {#userId, #forge, #repoFullName, #prNumber},
  unique: true,
)
@TableIndex(name: 'idx_pr_reminders_due', columns: {#remindAt})
class PrRemindersTable extends Table {
  /// Unique identifier.
  TextColumn get id => text()();

  /// Owning workspace.
  TextColumn get workspaceId => text()();

  /// The person who set the reminder: the only one it notifies.
  TextColumn get userId => text()();

  /// The pull request's forge (`ForgeHost.wire`).
  TextColumn get forge => text()();

  /// The repository, `owner/name`.
  TextColumn get repoFullName => text()();

  /// The pull request number.
  IntColumn get prNumber => integer()();

  /// The pull request's title when the reminder was set.
  TextColumn get prTitle => text().withDefault(const Constant(''))();

  /// When the reminder fires (UTC).
  DateTimeColumn get remindAt => dateTime()();

  /// When it was set (UTC).
  DateTimeColumn get createdAt => dateTime()();

  @override
  String get tableName => 'pr_reminders';

  @override
  Set<Column> get primaryKey => {id};
}
