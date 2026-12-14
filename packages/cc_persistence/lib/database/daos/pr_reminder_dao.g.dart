// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pr_reminder_dao.dart';

// ignore_for_file: type=lint
mixin _$PrReminderDaoMixin on DatabaseAccessor<WorkspaceDatabase> {
  $PrRemindersTableTable get prRemindersTable =>
      attachedDatabase.prRemindersTable;
  PrReminderDaoManager get managers => PrReminderDaoManager(this);
}

class PrReminderDaoManager {
  final _$PrReminderDaoMixin _db;
  PrReminderDaoManager(this._db);
  $$PrRemindersTableTableTableManager get prRemindersTable =>
      $$PrRemindersTableTableTableManager(
        _db.attachedDatabase,
        _db.prRemindersTable,
      );
}
