part of 'workspace_database.dart';

/// The schema 56 change of what a canvas document holds, run by
/// [WorkspaceDatabase.prepareForConverge] before the converger compares the
/// file with the declared schema.
extension _CanvasFormat on WorkspaceDatabase {
  /// Removes the boards an earlier build drew.
  ///
  /// Before schema [WorkspaceDatabase.jsonCanvasSchemaVersion] a canvas document was stored in
  /// a format nothing reads any more: such a board would open empty and be
  /// saved over. Every one is removed, the ones in the trash too, with its
  /// revisions, its members' preferences and its access tuples; a page that
  /// was nested under one moves to the top level. The copy taken before the
  /// upgrade (`pre_upgrade/`) still holds them.
  ///
  /// The file's own version decides, not the rows: from
  /// [WorkspaceDatabase.jsonCanvasSchemaVersion] on a canvas is JSON Canvas and is kept.
  Future<void> _removeBoardsOfTheFormerFormat() async {
    final fileVersion = (await customSelect(
      'PRAGMA user_version',
    ).getSingle()).read<int>('user_version');
    if (fileVersion >= WorkspaceDatabase.jsonCanvasSchemaVersion ||
        !await _hasSchemaObject('documents') ||
        !await _hasColumn('documents', 'kind')) {
      return;
    }
    const boards = "SELECT id FROM documents WHERE kind = 'canvas'";
    // Spelled out, not left to the delete rules and triggers: whether a
    // foreign key or a trigger acts here depends on what the file had.
    for (final part in const ['document_revisions', 'document_user_prefs']) {
      if (await _hasSchemaObject(part)) {
        await customStatement(
          'DELETE FROM $part WHERE document_id IN ($boards)',
        );
      }
    }
    if (await _hasSchemaObject('rebac_tuples')) {
      await customStatement(
        'DELETE FROM rebac_tuples WHERE '
        "(object_type = 'document' AND object_id IN ($boards)) OR "
        "(subject_type = 'document' AND subject_id IN ($boards))",
      );
    }
    if (await _hasColumn('documents', 'parent_id')) {
      await customStatement(
        'UPDATE documents SET parent_id = NULL WHERE parent_id IN ($boards)',
      );
    }
    final removed = await customUpdate(
      "DELETE FROM documents WHERE kind = 'canvas'",
      updates: {documentsTable},
      updateKind: UpdateKind.delete,
    );
    if (removed > 0) {
      onWarn?.call(
        'SchemaConverge',
        '$databaseLabel: removed $removed canvas document(s) drawn before '
            'canvases were JSON Canvas.',
      );
    }
  }
}
