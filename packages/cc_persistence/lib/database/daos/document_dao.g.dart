// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'document_dao.dart';

// ignore_for_file: type=lint
mixin _$DocumentDaoMixin on DatabaseAccessor<WorkspaceDatabase> {
  $DocumentsTableTable get documentsTable => attachedDatabase.documentsTable;
  $DocumentRevisionsTableTable get documentRevisionsTable =>
      attachedDatabase.documentRevisionsTable;
  $DocumentUserPrefsTableTable get documentUserPrefsTable =>
      attachedDatabase.documentUserPrefsTable;
  DocumentDaoManager get managers => DocumentDaoManager(this);
}

class DocumentDaoManager {
  final _$DocumentDaoMixin _db;
  DocumentDaoManager(this._db);
  $$DocumentsTableTableTableManager get documentsTable =>
      $$DocumentsTableTableTableManager(
        _db.attachedDatabase,
        _db.documentsTable,
      );
  $$DocumentRevisionsTableTableTableManager get documentRevisionsTable =>
      $$DocumentRevisionsTableTableTableManager(
        _db.attachedDatabase,
        _db.documentRevisionsTable,
      );
  $$DocumentUserPrefsTableTableTableManager get documentUserPrefsTable =>
      $$DocumentUserPrefsTableTableTableManager(
        _db.attachedDatabase,
        _db.documentUserPrefsTable,
      );
}
