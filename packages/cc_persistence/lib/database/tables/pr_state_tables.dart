import 'package:cc_persistence/database/tables/agent_run_logs.dart';
import 'package:cc_persistence/database/tables/checks/column_checks.dart';
import 'package:drift/drift.dart';

/// The reply an agent run owes a pull-request conversation, written when the
/// run is dispatched and consumed when it completes. Goes with its run.
class PendingPrRepliesTable extends Table {
  @override
  String get tableName => 'pending_pr_replies';

  /// The run that will produce the reply.
  TextColumn get runLogId =>
      text().references(AgentRunLogsTable, #id, onDelete: KeyAction.cascade)();

  /// Where and how to reply, as a JSON object.
  // ignore: recursive_getters
  TextColumn get replyJson => text().check(isJsonObject(replyJson))();

  /// When the run was dispatched.
  DateTimeColumn get createdAt => dateTime()();

  @override
  Set<Column> get primaryKey => {runLogId};
}
