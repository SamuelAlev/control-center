// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'rebac_dao.dart';

// ignore_for_file: type=lint
mixin _$RebacDaoMixin on DatabaseAccessor<WorkspaceDatabase> {
  $RebacTuplesTableTable get rebacTuplesTable =>
      attachedDatabase.rebacTuplesTable;
  RebacDaoManager get managers => RebacDaoManager(this);
}

class RebacDaoManager {
  final _$RebacDaoMixin _db;
  RebacDaoManager(this._db);
  $$RebacTuplesTableTableTableManager get rebacTuplesTable =>
      $$RebacTuplesTableTableTableManager(
        _db.attachedDatabase,
        _db.rebacTuplesTable,
      );
}
