// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'space_folder_dao.dart';

// ignore_for_file: type=lint
mixin _$SpaceFolderDaoMixin on DatabaseAccessor<WorkspaceDatabase> {
  $SpaceFoldersTableTable get spaceFoldersTable =>
      attachedDatabase.spaceFoldersTable;
  $RebacTuplesTableTable get rebacTuplesTable =>
      attachedDatabase.rebacTuplesTable;
  SpaceFolderDaoManager get managers => SpaceFolderDaoManager(this);
}

class SpaceFolderDaoManager {
  final _$SpaceFolderDaoMixin _db;
  SpaceFolderDaoManager(this._db);
  $$SpaceFoldersTableTableTableManager get spaceFoldersTable =>
      $$SpaceFoldersTableTableTableManager(
        _db.attachedDatabase,
        _db.spaceFoldersTable,
      );
  $$RebacTuplesTableTableTableManager get rebacTuplesTable =>
      $$RebacTuplesTableTableTableManager(
        _db.attachedDatabase,
        _db.rebacTuplesTable,
      );
}
