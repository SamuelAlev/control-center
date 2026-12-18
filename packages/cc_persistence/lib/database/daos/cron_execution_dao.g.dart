// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cron_execution_dao.dart';

// ignore_for_file: type=lint
mixin _$CronExecutionDaoMixin on DatabaseAccessor<WorkspaceDatabase> {
  $PipelinesTableTable get pipelinesTable => attachedDatabase.pipelinesTable;
  $PipelineTriggersTableTable get pipelineTriggersTable =>
      attachedDatabase.pipelineTriggersTable;
  $CronExecutionsTableTable get cronExecutionsTable =>
      attachedDatabase.cronExecutionsTable;
  CronExecutionDaoManager get managers => CronExecutionDaoManager(this);
}

class CronExecutionDaoManager {
  final _$CronExecutionDaoMixin _db;
  CronExecutionDaoManager(this._db);
  $$PipelinesTableTableTableManager get pipelinesTable =>
      $$PipelinesTableTableTableManager(
        _db.attachedDatabase,
        _db.pipelinesTable,
      );
  $$PipelineTriggersTableTableTableManager get pipelineTriggersTable =>
      $$PipelineTriggersTableTableTableManager(
        _db.attachedDatabase,
        _db.pipelineTriggersTable,
      );
  $$CronExecutionsTableTableTableManager get cronExecutionsTable =>
      $$CronExecutionsTableTableTableManager(
        _db.attachedDatabase,
        _db.cronExecutionsTable,
      );
}
