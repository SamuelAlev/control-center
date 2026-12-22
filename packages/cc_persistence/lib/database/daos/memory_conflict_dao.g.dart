// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'memory_conflict_dao.dart';

// ignore_for_file: type=lint
mixin _$MemoryConflictDaoMixin on DatabaseAccessor<WorkspaceDatabase> {
  $MemoryFactsTableTable get memoryFactsTable =>
      attachedDatabase.memoryFactsTable;
  $MemoryConflictsTableTable get memoryConflictsTable =>
      attachedDatabase.memoryConflictsTable;
  MemoryConflictDaoManager get managers => MemoryConflictDaoManager(this);
}

class MemoryConflictDaoManager {
  final _$MemoryConflictDaoMixin _db;
  MemoryConflictDaoManager(this._db);
  $$MemoryFactsTableTableTableManager get memoryFactsTable =>
      $$MemoryFactsTableTableTableManager(
        _db.attachedDatabase,
        _db.memoryFactsTable,
      );
  $$MemoryConflictsTableTableTableManager get memoryConflictsTable =>
      $$MemoryConflictsTableTableTableManager(
        _db.attachedDatabase,
        _db.memoryConflictsTable,
      );
}
