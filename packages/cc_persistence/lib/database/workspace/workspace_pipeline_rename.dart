part of 'workspace_database.dart';

/// The schema 55 rename of "pipeline template" to "pipeline", run by
/// [WorkspaceDatabase.prepareForConverge] before the converger compares the
/// file with the declared schema.
extension _PipelineRename on WorkspaceDatabase {
  /// Gives a file written while a pipeline was called a "pipeline template"
  /// the names the declared schema uses, with every row kept.
  ///
  /// Schema 55 renamed the `pipeline_templates` table to `pipelines` and the
  /// columns that pointed at it. The converger copies rows by table and
  /// column name: without this the table would be dropped with its rows and
  /// each renamed column would start empty. The same word was stored in four
  /// more places, rewritten here: the id key of a run's pinned definition,
  /// the target of a "call pipeline" step, the permissions a custom role
  /// denies, and the op names of the activity log (`user_activity`). The
  /// guard decisions keep the names they were recorded under: that log is
  /// hash-chained and never edited.
  ///
  /// Each step looks at what the file holds first, so running it again (an
  /// import after an upgrade) changes nothing.
  Future<void> _renamePipelineTemplatesToPipelines() async {
    if (await _hasSchemaObject('pipeline_templates') &&
        !await _hasSchemaObject('pipelines')) {
      await customStatement(
        'ALTER TABLE pipeline_templates RENAME TO pipelines',
      );
    }
    const renamedColumns = [
      ('pipeline_runs', 'template_id', 'pipeline_id'),
      ('pipeline_runs', 'template_version', 'pipeline_version'),
      ('pipeline_triggers', 'template_id', 'pipeline_id'),
      (
        'pipeline_run_snapshots',
        'template_snapshot_json',
        'pipeline_snapshot_json',
      ),
      ('orchestrations', 'pipeline_template_id', 'pipeline_id'),
    ];
    for (final (table, from, to) in renamedColumns) {
      if (await _hasColumn(table, from) && !await _hasColumn(table, to)) {
        await customStatement('ALTER TABLE $table RENAME COLUMN $from TO $to');
      }
    }

    // A run's pinned definition names its pipeline under `pipeline_id`.
    if (await _hasColumn('pipeline_run_snapshots', 'pipeline_snapshot_json')) {
      await customStatement(
        'UPDATE pipeline_run_snapshots SET pipeline_snapshot_json = '
        "json_remove(json_set(pipeline_snapshot_json, '\$.pipeline_id', "
        "json_extract(pipeline_snapshot_json, '\$.template_id')), "
        "'\$.template_id') "
        'WHERE CASE WHEN json_valid(pipeline_snapshot_json) '
        "THEN json_type(pipeline_snapshot_json, '\$.template_id') IS NOT NULL "
        'ELSE 0 END',
      );
      await _rewriteStoredJson(
        table: 'pipeline_run_snapshots',
        column: 'pipeline_snapshot_json',
        containing: '"templateId"',
        rewrite: _renameCallPipelineTarget,
      );
    }
    // A "call pipeline" step names its target under `extras.pipelineId`.
    if (await _hasColumn('pipelines', 'nodes_json')) {
      await _rewriteStoredJson(
        table: 'pipelines',
        column: 'nodes_json',
        containing: '"templateId"',
        rewrite: _renameCallPipelineTarget,
      );
    }
    // The ops that edit a pipeline are `pipeline.*`, so the permission a
    // custom role denies is `pipeline:<tier>`. A denial left under the old
    // domain would deny nothing: the member would gain what the role withheld.
    // Running a pipeline was `pipeline:<tier>` already, so the two are one
    // permission from here on: a role that denied only editing now denies
    // running at that tier too, and never the other way round.
    if (await _hasColumn('workspace_roles', 'denied_permissions')) {
      await _rewriteStoredJson(
        table: 'workspace_roles',
        column: 'denied_permissions',
        containing: '"pipeline_template:',
        rewrite: (decoded) => decoded is List
            ? <Object?>{
                for (final permission in decoded)
                  permission is String &&
                          permission.startsWith('pipeline_template:')
                      ? 'pipeline:${permission.substring(18)}'
                      : permission,
              }.toList()
            : decoded,
      );
    }
    // The planner statistics of the table under its old name.
    if (await _hasSchemaObject('sqlite_stat1')) {
      await customStatement(
        "DELETE FROM sqlite_stat1 WHERE tbl = 'pipeline_templates'",
      );
    }
    if (await _hasColumn('user_activity', 'action')) {
      await customStatement(
        "UPDATE user_activity SET action = 'pipeline.' || substr(action, 19) "
        "WHERE action LIKE 'pipeline\\_template.%' ESCAPE '\\'",
      );
      await customStatement(
        "UPDATE user_activity SET target_type = 'pipeline' "
        "WHERE target_type = 'pipeline_template'",
      );
    }
  }

  /// Decodes [column] of every row of [table] whose text holds [containing],
  /// passes it through [rewrite] and stores the result when it changed. A
  /// value that is not JSON is left as it is.
  Future<void> _rewriteStoredJson({
    required String table,
    required String column,
    required String containing,
    required Object? Function(Object? decoded) rewrite,
  }) async {
    final rows = await customSelect(
      'SELECT rowid AS row_id, $column AS value FROM $table '
      'WHERE instr($column, ?) > 0',
      variables: [Variable.withString(containing)],
    ).get();
    for (final row in rows) {
      final stored = row.read<String>('value');
      final Object? decoded;
      try {
        decoded = jsonDecode(stored);
      } on FormatException {
        continue;
      }
      final rewritten = jsonEncode(rewrite(decoded));
      if (rewritten != stored) {
        await customStatement('UPDATE $table SET $column = ? WHERE rowid = ?', [
          rewritten,
          row.read<int>('row_id'),
        ]);
      }
    }
  }
}

/// [json] with `templateId` renamed to `pipelineId` in every step's
/// `extras`, where a "call pipeline" step keeps the pipeline it starts.
Object? _renameCallPipelineTarget(Object? json) {
  if (json is List) {
    return [for (final item in json) _renameCallPipelineTarget(item)];
  }
  if (json is! Map) {
    return json;
  }
  return <String, Object?>{
    for (final MapEntry(:key, :value) in json.entries)
      key as String: key == 'extras' && value is Map
          ? <String, Object?>{
              for (final extra in value.entries)
                if (extra.key == 'templateId' &&
                    !value.containsKey('pipelineId'))
                  'pipelineId': extra.value
                else if (extra.key != 'templateId')
                  extra.key as String: extra.value,
            }
          : _renameCallPipelineTarget(value),
  };
}
