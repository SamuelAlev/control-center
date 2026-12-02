// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'repo_dao.dart';

// ignore_for_file: type=lint
mixin _$RepoDaoMixin on DatabaseAccessor<WorkspaceDatabase> {
  $ReposTableTable get reposTable => attachedDatabase.reposTable;
  $RebacTuplesTableTable get rebacTuplesTable =>
      attachedDatabase.rebacTuplesTable;
  RepoDaoManager get managers => RepoDaoManager(this);
}

class RepoDaoManager {
  final _$RepoDaoMixin _db;
  RepoDaoManager(this._db);
  $$ReposTableTableTableManager get reposTable =>
      $$ReposTableTableTableManager(_db.attachedDatabase, _db.reposTable);
  $$RebacTuplesTableTableTableManager get rebacTuplesTable =>
      $$RebacTuplesTableTableTableManager(
        _db.attachedDatabase,
        _db.rebacTuplesTable,
      );
}
