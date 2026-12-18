// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pipeline_dao.dart';

// ignore_for_file: type=lint
mixin _$PipelineDaoMixin on DatabaseAccessor<WorkspaceDatabase> {
  $PipelinesTableTable get pipelinesTable => attachedDatabase.pipelinesTable;
  PipelineDaoManager get managers => PipelineDaoManager(this);
}

class PipelineDaoManager {
  final _$PipelineDaoMixin _db;
  PipelineDaoManager(this._db);
  $$PipelinesTableTableTableManager get pipelinesTable =>
      $$PipelinesTableTableTableManager(
        _db.attachedDatabase,
        _db.pipelinesTable,
      );
}
