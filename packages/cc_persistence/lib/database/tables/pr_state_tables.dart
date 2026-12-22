import 'package:cc_persistence/database/tables/checks/column_checks.dart';
import 'package:cc_persistence/database/tables/wake_tables.dart';
import 'package:drift/drift.dart';

/// The reply a pull-request question is owed, written when its wake is
/// queued and consumed when the run that delivered the wake settles. Goes
/// with its wake.
class PendingPrRepliesTable extends Table {
  @override
  String get tableName => 'pending_pr_replies';

  /// The wake whose run will produce the reply.
  TextColumn get wakeId =>
      text().references(AgentWakesTable, #id, onDelete: KeyAction.cascade)();

  /// Where and how to reply, as a JSON object.
  // ignore: recursive_getters
  TextColumn get replyJson => text().check(isJsonObject(replyJson))();

  /// When the wake was queued.
  DateTimeColumn get createdAt => dateTime()();

  @override
  Set<Column> get primaryKey => {wakeId};
}
