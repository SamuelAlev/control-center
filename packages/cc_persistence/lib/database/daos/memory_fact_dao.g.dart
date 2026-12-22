// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'memory_fact_dao.dart';

// ignore_for_file: type=lint
mixin _$MemoryFactDaoMixin on DatabaseAccessor<WorkspaceDatabase> {
  $MemoryFactsTableTable get memoryFactsTable =>
      attachedDatabase.memoryFactsTable;
  $MemoryFactEmbeddingsTableTable get memoryFactEmbeddingsTable =>
      attachedDatabase.memoryFactEmbeddingsTable;
  MemoryFactDaoManager get managers => MemoryFactDaoManager(this);
}

class MemoryFactDaoManager {
  final _$MemoryFactDaoMixin _db;
  MemoryFactDaoManager(this._db);
  $$MemoryFactsTableTableTableManager get memoryFactsTable =>
      $$MemoryFactsTableTableTableManager(
        _db.attachedDatabase,
        _db.memoryFactsTable,
      );
  $$MemoryFactEmbeddingsTableTableTableManager get memoryFactEmbeddingsTable =>
      $$MemoryFactEmbeddingsTableTableTableManager(
        _db.attachedDatabase,
        _db.memoryFactEmbeddingsTable,
      );
}
