import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:cc_persistence/cc_persistence.dart';
import 'package:cc_persistence/mappers/pipeline_mappers.dart';
import 'package:cc_persistence/mappers/pipeline_run_mappers.dart';
import 'package:cc_persistence/src/vector_extension.dart';
import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:sqlite3/sqlite3.dart' as sqlite3;
import 'package:test/test.dart';

import 'helpers/schema_fixture.dart';

/// What happens to a workspace file that an earlier build wrote.
///
/// There is no ladder of steps to test one by one. A file of any earlier
/// version is converged to the declared schema, so the tests start from the
/// schemas installs really hold (`test/fixtures/schema`) and check the one
/// property that matters: the file ends up exactly as a fresh one, with its
/// rows.
void main() {
  late Directory tmp;
  late File file;

  setUp(() {
    driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
    tmp = Directory.systemTemp.createTempSync('cc_ws_converge');
    sqlite3.sqlite3.tempDirectory = tmp.path;
    file = File('${tmp.path}/workspace.db');
  });

  tearDown(() => tmp.deleteSync(recursive: true));

  final warnings = <String>[];
  setUp(warnings.clear);

  WorkspaceDatabase open({String? snapshots}) {
    final db = WorkspaceDatabase(
      NativeDatabase(file),
      workspaceId: 'ws',
      upgradeSnapshotDirectory: snapshots,
      onWarn: (tag, message) => warnings.add('$tag: $message'),
    );
    addTearDown(db.close);
    return db;
  }

  Future<int> pragma(WorkspaceDatabase db, String name) async =>
      (await db.customSelect('PRAGMA $name').getSingle()).read<int>(name);

  Future<List<Object?>> column(WorkspaceDatabase db, String sql) async => [
    for (final row in await db.customSelect(sql).get()) row.data.values.first,
  ];

  /// The rows a real file would hold, written the way the old build wrote
  /// them (the fixture's own triggers feed its full-text indexes).
  void seed(sqlite3.Database db) {
    db
      ..execute(
        'INSERT INTO workspace_meta (id, workspace_id, install_id, '
        "created_with_schema_version) VALUES (0, 'ws', 'install-1', 1)",
      )
      ..execute(
        'INSERT INTO spaces (id, name, workspace_id) '
        "VALUES ('s1', 'General', 'ws')",
      )
      ..execute(
        'INSERT INTO conversations (id, workspace_id, space_id) '
        "VALUES ('c1', 'ws', 's1')",
      )
      ..execute(
        'INSERT INTO conversation_messages '
        '(id, space_id, conversation_id, sender_id, sender_type, content) '
        "VALUES ('m1', 's1', 'c1', 'u1', 'user', 'the heron landed'), "
        "('m2', 's1', 'c1', 'u1', 'user', 'a second message')",
      )
      ..execute(
        'INSERT INTO memory_facts (id, workspace_id, domain, topic, content) '
        "VALUES ('f1', 'ws', 'ops', 'birds', 'herons fish at dawn')",
      )
      ..execute(
        'INSERT INTO catalog_events '
        '(id, workspace_id, component_id, kind, occurred_at) '
        "VALUES ('e1', 'ws', 'comp', 'deploy', 0)",
      );
  }

  for (final name in [
    'workspace_v29_a',
    'workspace_v29_b',
    'workspace_v29_c',
  ]) {
    test('$name converges to the schema of a fresh file and keeps its '
        'rows', () async {
      SchemaFixture.load(name).writeTo(file.path, seed: seed);

      final db = open();

      expect(await db.schemaDifferences(), isEmpty);
      expect(
        await pragma(db, 'user_version'),
        WorkspaceDatabase.currentSchemaVersion,
      );
      expect(
        await pragma(db, 'application_id'),
        WorkspaceDatabase.fileApplicationId,
      );
      expect(await pragma(db, 'foreign_keys'), 1);
      expect(await column(db, 'PRAGMA foreign_key_check'), isEmpty);

      expect(await column(db, 'SELECT name FROM spaces'), ['General']);
      expect(
        await column(db, 'SELECT id FROM conversation_messages ORDER BY id'),
        ['m1', 'm2'],
      );
      expect(await column(db, 'SELECT install_id FROM workspace_meta'), [
        'install-1',
      ]);

      // The tables no table class declares any more are gone, and the log
      // says so.
      final report = db.lastConvergeReport!;
      expect(report.droppedTables, contains('catalog_events'));
      expect(
        await column(
          db,
          "SELECT name FROM sqlite_master WHERE name LIKE 'catalog_%' "
          "AND type = 'table' AND name != 'catalog_files'",
        ),
        isEmpty,
      );
      expect(
        warnings.single,
        allOf(
          startsWith('SchemaConverge: workspace ws v29 -> v'),
          contains('catalog_events'),
        ),
      );
    });
  }

  test('search still finds what the file held, and keeps following '
      'writes', () async {
    SchemaFixture.load('workspace_v29_a').writeTo(file.path, seed: seed);

    final db = open();

    Future<List<Object?>> messagesMatching(String term) => column(
      db,
      'SELECT m.id FROM conversation_messages_fts f '
      'JOIN conversation_messages m ON m.rowid = f.rowid '
      "WHERE conversation_messages_fts MATCH '$term'",
    );

    expect(await messagesMatching('heron'), ['m1']);
    expect(
      await column(
        db,
        'SELECT m.id FROM memory_facts_fts f '
        'JOIN memory_facts m ON m.rowid = f.rowid '
        "WHERE memory_facts_fts MATCH 'herons'",
      ),
      ['f1'],
    );

    // The sync triggers were dropped with every other trigger and installed
    // again on open: an edit and a delete both reach the index.
    await db.customStatement(
      "UPDATE conversation_messages SET content = 'the egret left' "
      "WHERE id = 'm1'",
    );
    await db.customStatement(
      "DELETE FROM conversation_messages WHERE id = 'm2'",
    );
    expect(await messagesMatching('heron'), isEmpty);
    expect(await messagesMatching('egret'), ['m1']);
    expect(await messagesMatching('second'), isEmpty);
    // An external-content index checks itself against its content table.
    await db.customStatement(
      'INSERT INTO conversation_messages_fts(conversation_messages_fts, rank) '
      "VALUES ('integrity-check', 1)",
    );
  });

  test('a converged file opens again without converging', () async {
    SchemaFixture.load('workspace_v29_a').writeTo(file.path, seed: seed);
    final first = open();
    await first.customSelect('SELECT 1').get();
    expect(first.lastConvergeReport, isNotNull);
    await first.close();
    warnings.clear();

    final second = open();

    expect(await second.schemaDifferences(), isEmpty);
    expect(second.lastConvergeReport, isNull);
    expect(warnings, isEmpty);
  });

  group('from schema 34', () {
    // `workspace_v34` is the declared schema of the build that introduced
    // code mode, read from a fresh file of that build: every install reached
    // 34 by converging to exactly that schema.
    void seed34(sqlite3.Database db) {
      db
        ..execute(
          'PRAGMA application_id = ${WorkspaceDatabase.fileApplicationId}',
        )
        ..execute(
          'INSERT INTO workspace_meta (id, workspace_id, install_id, '
          "created_with_schema_version) VALUES (0, 'ws', 'install-1', 34)",
        )
        ..execute(
          'INSERT INTO agents (id, name, title, agent_md_path, workspace_id, '
          "skills, code_mode) VALUES ('a1', 'Builder', 'Engineer', "
          "'/agents/builder.md', 'ws', 'dart', 'hybrid')",
        )
        ..execute(
          'INSERT INTO workspace_settings (workspace_id, key, value) VALUES '
          "('ws', 'code_mode', 'only'), "
          "('ws', 'code_mode_limits', '{}'), "
          "('ws', 'branch_template', 'feat/{slug}')",
        );
    }

    test('loses the agent override and the code mode setting, and keeps '
        'everything else', () async {
      SchemaFixture.load('workspace_v34').writeTo(file.path, seed: seed34);

      final db = open();

      expect(await db.schemaDifferences(), isEmpty);
      expect(
        await pragma(db, 'user_version'),
        WorkspaceDatabase.currentSchemaVersion,
      );
      expect(await column(db, 'PRAGMA foreign_key_check'), isEmpty);
      expect(
        await column(db, "SELECT name FROM pragma_table_info('agents')"),
        isNot(contains('code_mode')),
      );
      expect(await column(db, 'SELECT name FROM agents'), ['Builder']);
      expect(
        await column(db, 'SELECT key FROM workspace_settings ORDER BY key'),
        ['branch_template', 'code_mode_limits'],
      );
      expect(
        warnings,
        contains(
          'SchemaConverge: workspace ws v34: dropped the retired '
          'setting code_mode',
        ),
      );
      expect(
        await column(
          db,
          "SELECT name FROM pragma_table_info('code_execution_calls') "
          "WHERE name LIKE 'site_%' ORDER BY cid",
        ),
        ['site_line', 'site_column'],
      );
    });

    test('the copy taken before the upgrade still holds both', () async {
      SchemaFixture.load('workspace_v34').writeTo(file.path, seed: seed34);
      final snapshots = Directory('${tmp.path}/pre_upgrade');

      final db = open(snapshots: snapshots.path);
      await db.customSelect('SELECT 1').get();

      final copy = snapshots.listSync().whereType<File>().single;
      final raw = sqlite3.sqlite3.open(copy.path);
      addTearDown(raw.close);
      expect(raw.select('SELECT code_mode FROM agents').single.values, [
        'hybrid',
      ]);
      expect(
        raw
            .select(
              "SELECT value FROM workspace_settings WHERE key = 'code_mode'",
            )
            .single
            .values,
        ['only'],
      );
    });

    test('only an upgrade from before 35 drops the setting', () async {
      final fresh = open();
      await fresh.customStatement(
        'INSERT INTO workspace_settings (workspace_id, key, value) '
        "VALUES ('ws', 'code_mode', 'hybrid')",
      );
      await fresh.close();

      final reopened = open();
      expect(await column(reopened, 'SELECT key FROM workspace_settings'), [
        'code_mode',
      ]);
      expect(reopened.lastConvergeReport, isNull);
    });
  });

  group('from schema 35', () {
    // `workspace_v35` is the declared schema of the build before the long
    // running work tables, read from a fresh file of that build. Agent a1
    // holds three active goals (two created in the same second, so the id
    // breaks the tie), a paused one and a paused loop; agent a2 holds one
    // active goal; agent a3 one active loop; agent a4 an active goal and a
    // newer active loop.
    void seed35(sqlite3.Database db) {
      db
        ..execute(
          'PRAGMA application_id = ${WorkspaceDatabase.fileApplicationId}',
        )
        ..execute(
          'INSERT INTO workspace_meta (id, workspace_id, install_id, '
          "created_with_schema_version) VALUES (0, 'ws', 'install-1', 35)",
        )
        ..execute(
          'INSERT INTO agents (id, name, title, agent_md_path, workspace_id, '
          "skills) VALUES ('a1', 'Builder', 'Engineer', '/a1.md', 'ws', ''), "
          "('a2', 'Checker', 'Reviewer', '/a2.md', 'ws', ''), "
          "('a3', 'Looper', 'Engineer', '/a3.md', 'ws', ''), "
          "('a4', 'Mixed', 'Engineer', '/a4.md', 'ws', '')",
        )
        ..execute(
          "INSERT INTO spaces (id, name, workspace_id) VALUES ('s1', 'G', 'ws')",
        )
        ..execute(
          'INSERT INTO conversations (id, workspace_id, space_id) '
          "VALUES ('c1', 'ws', 's1')",
        )
        ..execute(
          'INSERT INTO agent_goal_runs (id, workspace_id, space_id, '
          'conversation_id, agent_id, user_text, kind, status, created_at, '
          'updated_at) VALUES '
          "('g-old', 'ws', 's1', 'c1', 'a1', 'first', 'goal', 'active', "
          '1000, 1000), '
          "('g-tie-b', 'ws', 's1', 'c1', 'a1', 'third', 'goal', 'active', "
          '2000, 2000), '
          "('g-tie-a', 'ws', 's1', 'c1', 'a1', 'second', 'goal', 'active', "
          '2000, 2000), '
          "('g-paused', 'ws', 's1', 'c1', 'a1', 'paused', 'goal', 'paused', "
          '3000, 3000), '
          "('g-solo', 'ws', 's1', 'c1', 'a2', 'solo', 'goal', 'active', "
          '500, 500), '
          "('l-paused', 'ws', 's1', 'c1', 'a1', 'tidy', 'loop', 'paused', "
          '3500, 3500), '
          "('l-solo', 'ws', 's1', 'c1', 'a3', 'poll', 'loop', 'active', "
          '600, 600), '
          "('g-mixed', 'ws', 's1', 'c1', 'a4', 'ship', 'goal', 'active', "
          '3500, 3500), '
          "('l-mixed', 'ws', 's1', 'c1', 'a4', 'watch', 'loop', 'active', "
          '4000, 4000)',
        )
        ..execute(
          'INSERT INTO tickets (id, workspace_id, title, status) '
          "VALUES ('t1', 'ws', 'Fix it', 'open')",
        );
    }

    Future<Map<String, String>> statuses(WorkspaceDatabase db) async => {
      for (final row
          in await db
              .customSelect('SELECT id, status FROM agent_goal_runs')
              .get())
        row.read<String>('id'): row.read<String>('status'),
    };

    test('ends every running loop, then keeps each agent\'s newest active '
        'goal and cancels the others instead of dropping them', () async {
      SchemaFixture.load('workspace_v35').writeTo(file.path, seed: seed35);

      final db = open();

      expect(await db.schemaDifferences(), isEmpty);
      expect(
        await pragma(db, 'user_version'),
        WorkspaceDatabase.currentSchemaVersion,
      );
      expect(await column(db, 'PRAGMA foreign_key_check'), isEmpty);
      expect(await statuses(db), {
        'g-old': 'cancelled',
        'g-tie-a': 'cancelled',
        'g-tie-b': 'active',
        'g-paused': 'paused',
        'g-solo': 'active',
        'l-paused': 'cancelled',
        'l-solo': 'cancelled',
        // The loop is ended first, so the agent's goal is the one it keeps.
        'g-mixed': 'active',
        'l-mixed': 'cancelled',
      });
      expect(
        await column(
          db,
          "SELECT DISTINCT summary FROM agent_goal_runs WHERE id LIKE 'l-%'",
        ),
        [WorkspaceDatabase.loopEndedByUpgradeSummary],
      );
      expect(
        await column(
          db,
          "SELECT summary FROM agent_goal_runs WHERE id = 'g-old'",
        ),
        [null],
      );
      expect(db.lastConvergeReport!.droppedRows, isEmpty);
      expect(
        warnings,
        allOf(
          contains(
            'SchemaConverge: workspace ws: cancelled 3 running loops (a loop '
            'is now a schedule)',
          ),
          contains(
            'SchemaConverge: workspace ws: cancelled 2 active goals that were '
            "not their agent's newest (one active goal per agent)",
          ),
        ),
      );
      expect(
        await column(
          db,
          "SELECT name FROM pragma_table_info('agent_goal_runs')",
        ),
        allOf(
          isNot(contains('kind')),
          containsAll([
            'hold',
            'contract',
            'last_activity_digest',
            'start_ref',
            'pipeline_run_id',
            'pipeline_step_id',
            'progress_marks',
          ]),
        ),
      );
      expect(
        await column(db, "SELECT name FROM pragma_table_info('wake_rules')"),
        containsAll(['root_rule_id', 'note_edited_by_user_id']),
      );
      expect(
        await column(
          db,
          "SELECT name FROM pragma_index_list('wake_rules') "
          "WHERE name = 'idx_wake_rules_root_rule'",
        ),
        ['idx_wake_rules_root_rule'],
      );
      expect(
        await column(
          db,
          "SELECT name FROM pragma_table_info('agent_run_logs')",
        ),
        containsAll([
          'end_reason',
          'wake_ids',
          'requested_by_user_id',
          'wake_reason',
        ]),
      );
      expect(
        await column(db, "SELECT name FROM pragma_table_info('peer_asks')"),
        containsAll([
          'promised_at',
          'blocked_noticed_at',
          'stall_noticed_run_id',
        ]),
      );
      // The new columns read their defaults on the old rows.
      expect(
        await column(
          db,
          "SELECT unattended FROM agent_goal_runs WHERE id = 'g-solo'",
        ),
        ['wait'],
      );
      expect(
        await column(
          db,
          'SELECT last_activity_digest FROM agent_goal_runs '
          "WHERE id = 'g-solo'",
        ),
        [null],
      );
      // A goal started before its start commits were recorded has none.
      expect(
        await column(
          db,
          "SELECT start_ref FROM agent_goal_runs WHERE id = 'g-solo'",
        ),
        [null],
      );
      // A goal from before is no pipeline step's and has seen no marks.
      expect(
        await column(
          db,
          'SELECT coalesce(pipeline_run_id, pipeline_step_id, progress_marks) '
          'FROM agent_goal_runs '
          "WHERE id = 'g-solo'",
        ),
        [null],
      );
      expect(await column(db, 'SELECT wake_ids FROM agent_run_logs'), isEmpty);
      expect(
        await column(
          db,
          "SELECT delegated_from_conversation_id FROM tickets WHERE id = 't1'",
        ),
        [null],
      );
      for (final table in [
        'agent_wakes',
        'wake_rules',
        'peer_asks',
        'improvement_proposals',
      ]) {
        expect(await column(db, 'SELECT count(*) FROM $table'), [0]);
      }
    });

    test('the index then refuses a second active goal', () async {
      SchemaFixture.load('workspace_v35').writeTo(file.path, seed: seed35);

      final db = open();
      await db.customSelect('SELECT 1').get();

      await expectLater(
        db.customStatement(
          "UPDATE agent_goal_runs SET status = 'active' WHERE id = 'g-old'",
        ),
        throwsA(anything),
      );
    });

    test('the copy taken before the upgrade holds every goal as it '
        'was', () async {
      SchemaFixture.load('workspace_v35').writeTo(file.path, seed: seed35);
      final snapshots = Directory('${tmp.path}/pre_upgrade');

      final db = open(snapshots: snapshots.path);
      await db.customSelect('SELECT 1').get();

      final copy = snapshots.listSync().whereType<File>().single;
      final raw = sqlite3.sqlite3.open(copy.path);
      addTearDown(raw.close);
      expect(
        raw
            .select(
              "SELECT count(*) AS n FROM agent_goal_runs WHERE status = 'active'",
            )
            .single['n'],
        7,
      );
      expect(
        raw
            .select(
              "SELECT count(*) AS n FROM agent_goal_runs WHERE kind = 'loop'",
            )
            .single['n'],
        3,
      );
    });

    test('a file converged outside an upgrade (import) gets the same '
        'fix', () async {
      final db = open();
      await db.customSelect('SELECT 1').get();
      await db.customStatement('DROP INDEX uq_agent_goal_runs_active_agent');
      await db.customStatement(
        'INSERT INTO agents (id, name, title, agent_md_path, workspace_id, '
        "skills) VALUES ('a1', 'Builder', 'Engineer', '/a1.md', 'ws', '')",
      );
      await db.customStatement(
        "INSERT INTO spaces (id, name, workspace_id) VALUES ('s1', 'G', 'ws')",
      );
      await db.customStatement(
        'INSERT INTO conversations (id, workspace_id, space_id) '
        "VALUES ('c1', 'ws', 's1')",
      );
      await db.customStatement(
        'INSERT INTO agent_goal_runs (id, workspace_id, space_id, '
        'conversation_id, agent_id, user_text, created_at, updated_at) VALUES '
        "('g1', 'ws', 's1', 'c1', 'a1', 'one', 10, 10), "
        "('g2', 'ws', 's1', 'c1', 'a1', 'two', 20, 20)",
      );

      final report = await db.convergeSchema();

      expect(report.droppedRows, isEmpty);
      expect(await statuses(db), {'g1': 'cancelled', 'g2': 'active'});
      expect(
        await column(
          db,
          'SELECT name FROM sqlite_master WHERE name = '
          "'uq_agent_goal_runs_active_agent'",
        ),
        ['uq_agent_goal_runs_active_agent'],
      );
    });

    test('a file without duplicates is left untouched', () async {
      final db = open();
      await db.customSelect('SELECT 1').get();
      await db.convergeSchema();
      expect(warnings.where((w) => w.contains('cancelled')), isEmpty);
    });
  });

  group('from schema 37', () {
    // `workspace_v37` is the declared schema of 37, read from a fresh file
    // of that build: 38 changed only `improvement_proposals.campaign_state`,
    // whose check gained `staging`.
    void seed37(sqlite3.Database db) {
      db
        ..execute(
          'PRAGMA application_id = ${WorkspaceDatabase.fileApplicationId}',
        )
        ..execute(
          'INSERT INTO workspace_meta (id, workspace_id, install_id, '
          "created_with_schema_version) VALUES (0, 'ws', 'install-1', 37)",
        )
        ..execute(
          'INSERT INTO agents (id, name, title, agent_md_path, workspace_id, '
          "skills) VALUES ('a1', 'Builder', 'Engineer', '/a1.md', 'ws', '')",
        )
        ..execute(
          "INSERT INTO spaces (id, name, workspace_id) VALUES ('s1', 'G', 'ws')",
        )
        ..execute(
          'INSERT INTO conversations (id, workspace_id, space_id) '
          "VALUES ('c1', 'ws', 's1')",
        )
        ..execute(
          'INSERT INTO skill_eval_campaigns (id, workspace_id, skill_key, '
          "status, created_at, payload_json) VALUES ('camp-1', 'ws', 'lint', "
          "'running', 900, '{}')",
        )
        ..execute(
          'INSERT INTO improvement_proposals (id, workspace_id, agent_id, '
          'space_id, conversation_id, kind, scope, scope_ref_id, operation, '
          'target_ref, change, evidence, expected, status, before_text, '
          'after_text, applied_ref, candidate_revision_id, campaign_id, '
          'campaign_state, decided_by_user_id, decided_at, created_at, '
          'expires_at) VALUES '
          "('p-run', 'ws', 'a1', 's1', 'c1', 'skill_edit', 'workspace', "
          "'lint', 'replace', 'Run the linter.', 'Run the linter with "
          "--fix.', '{\"runs\": [\"r1\"]}', 'Fewer lint loops.', 'proposed', "
          "NULL, NULL, NULL, 'rev-abc', 'camp-1', 'running', NULL, NULL, "
          '1000, 2593000), '
          "('p-done', 'ws', 'a1', 's1', 'c1', 'memory_fact', 'agent', NULL, "
          "'add', NULL, 'Run make gen first.', '{}', 'Green builds.', "
          "'accepted', NULL, 'Run make gen first.', 'memory_fact:refine-p', "
          "NULL, NULL, 'none', 'user-1', 2000, 1500, 2593500)",
        );
    }

    List<Map<String, Object?>> rows(String path) {
      final raw = sqlite3.sqlite3.open(path);
      try {
        return [
          for (final row in raw.select(
            'SELECT * FROM improvement_proposals ORDER BY id',
          ))
            Map.of(row),
        ];
      } finally {
        raw.close();
      }
    }

    test('converges to the fresh schema, keeps every proposal as it was, '
        'and then takes a staging claim', () async {
      SchemaFixture.load('workspace_v37').writeTo(file.path, seed: seed37);
      final before = rows(file.path);
      expect(before, hasLength(2));
      // The 37 check refuses the new state.
      final raw = sqlite3.sqlite3.open(file.path);
      expect(
        () => raw.execute(
          "UPDATE improvement_proposals SET campaign_state = 'staging' "
          "WHERE id = 'p-done'",
        ),
        throwsA(isA<sqlite3.SqliteException>()),
      );
      raw.close();

      final db = open();
      expect(await db.schemaDifferences(), isEmpty);
      expect(
        await pragma(db, 'user_version'),
        WorkspaceDatabase.currentSchemaVersion,
      );
      expect(await column(db, 'PRAGMA foreign_key_check'), isEmpty);
      await db.close();
      expect(rows(file.path), before);

      final again = open();
      await again.customStatement(
        "UPDATE improvement_proposals SET campaign_state = 'staging' "
        "WHERE id = 'p-run'",
      );
      expect(
        await column(
          again,
          "SELECT campaign_state FROM improvement_proposals WHERE id = 'p-run'",
        ),
        ['staging'],
      );
    });
  });

  group('from schema 39', () {
    // `workspace_v39` is the declared schema of 39, read from a fresh file
    // of that build: 40 adds `agent_run_logs.started_by_run_id`.
    void seed39(sqlite3.Database db) {
      db
        ..execute(
          'PRAGMA application_id = ${WorkspaceDatabase.fileApplicationId}',
        )
        ..execute(
          'INSERT INTO workspace_meta (id, workspace_id, install_id, '
          "created_with_schema_version) VALUES (0, 'ws', 'install-1', 39)",
        )
        ..execute(
          'INSERT INTO agents (id, name, title, agent_md_path, workspace_id, '
          "skills) VALUES ('a1', 'Builder', 'Engineer', '/a1.md', 'ws', '')",
        )
        ..execute(
          'INSERT INTO agent_run_logs (id, agent_id, workspace_id, '
          'started_at, status, wake_ids, wake_reason) VALUES '
          "('run-1', 'a1', 'ws', 1000, 'completed', '[]', 'assignment'), "
          "('run-2', 'a1', 'ws', 2000, 'running', '[\"wk-1\"]', 'schedule')",
        );
    }

    List<Map<String, Object?>> rows(String path) {
      final raw = sqlite3.sqlite3.open(path);
      try {
        return [
          for (final row in raw.select(
            'SELECT * FROM agent_run_logs ORDER BY id',
          ))
            Map.of(row),
        ];
      } finally {
        raw.close();
      }
    }

    test('converges to the fresh schema, keeps every run as it was with no '
        'starter, and then records one', () async {
      SchemaFixture.load('workspace_v39').writeTo(file.path, seed: seed39);
      final before = rows(file.path);
      expect(before, hasLength(2));
      expect(before.first.containsKey('started_by_run_id'), isFalse);
      final snapshots = Directory('${tmp.path}/pre_upgrade');

      final db = open(snapshots: snapshots.path);
      expect(await db.schemaDifferences(), isEmpty);
      expect(
        await pragma(db, 'user_version'),
        WorkspaceDatabase.currentSchemaVersion,
      );
      expect(await column(db, 'PRAGMA foreign_key_check'), isEmpty);
      await db.close();
      final after = rows(file.path);
      // 48 dropped three counters nothing ever wrote.
      const dropped = ['memory_reads', 'memory_writes', 'code_graph_calls'];
      expect(
        [
          for (final row in after) {...row}..remove('started_by_run_id'),
        ],
        [
          for (final row in before)
            {...row}..removeWhere((k, _) => dropped.contains(k)),
        ],
      );
      expect(after.map((row) => row['started_by_run_id']), [null, null]);
      // The copy taken before the upgrade is the 39 file.
      final copy = snapshots.listSync().whereType<File>().single;
      expect(rows(copy.path), before);

      final again = open();
      await again.customStatement(
        "UPDATE agent_run_logs SET started_by_run_id = 'run-2' "
        "WHERE id = 'run-1'",
      );
      expect(
        await column(
          again,
          "SELECT started_by_run_id FROM agent_run_logs WHERE id = 'run-1'",
        ),
        ['run-2'],
      );
    });
  });

  group('from schema 47', () {
    // `workspace_v47` is the schema of a running install's file. 48 moves the
    // response caches to their own file, removes four tables nothing wrote,
    // and keys a review draft by the member who typed it and by forge.
    void seed47(sqlite3.Database db, {required List<String> members}) {
      db
        ..execute(
          'PRAGMA application_id = ${WorkspaceDatabase.fileApplicationId}',
        )
        ..execute(
          'INSERT INTO workspace_meta (id, workspace_id, install_id, '
          "created_with_schema_version) VALUES (0, 'ws', 'install-1', 47)",
        )
        ..execute(
          'INSERT INTO repos (id, name, path, forge, remote_owner, '
          "remote_name) VALUES ('r1', 'shop-ui', '/r1', 'gitlab', 'Acme', "
          "'shop-ui'), ('r2', 'notes', '/r2', 'local', 'acme', 'notes')",
        )
        ..execute(
          'INSERT INTO review_drafts (id, owner, repo, pr_number, '
          "comment_text, updated_at) VALUES ('acme/shop-ui/7', 'acme', "
          "'shop-ui', 7, 'needs a test', 1700000000), ('acme/api-server/3', "
          "'acme', 'api-server', 3, 'looks right', 1700000100), "
          "('acme/notes/1', 'acme', 'notes', 1, 'local copy', 1700000200)",
        )
        ..execute(
          'INSERT INTO caches (workspace_id, kind, key, payload) VALUES '
          "('ws', 'prDetail', 'acme/shop-ui/7', '{}')",
        )
        ..execute(
          'INSERT INTO calendar_accounts (id, workspace_id, account_email) '
          "VALUES ('acc', 'ws', 'someone@example.com')",
        )
        ..execute(
          'INSERT INTO calendar_events (id, workspace_id, account_id, '
          'external_event_id, calendar_id, title, start_time, end_time) '
          "VALUES ('ev-old', 'ws', 'acc', 'x1', 'primary', 'Kickoff', "
          '1500000000, 1500003600)',
        );
      for (final (index, user) in members.indexed) {
        db.execute(
          'INSERT INTO workspace_members (id, workspace_id, user_id, role) '
          "VALUES ('m$index', 'ws', '$user', 'member')",
        );
      }
    }

    test('converges to the fresh schema; the only member keeps their drafts '
        'under the forge of the linked repository', () async {
      SchemaFixture.load(
        'workspace_v47',
      ).writeTo(file.path, seed: (db) => seed47(db, members: ['u1']));

      final db = open();
      expect(await db.schemaDifferences(), isEmpty);
      expect(
        await pragma(db, 'user_version'),
        WorkspaceDatabase.currentSchemaVersion,
      );
      expect(await column(db, 'PRAGMA foreign_key_check'), isEmpty);
      final drafts = await db
          .customSelect(
            'SELECT user_id, forge, owner, repo, pr_number, comment_text, '
            'updated_at FROM review_drafts ORDER BY pr_number',
          )
          .get();
      expect(
        [for (final row in drafts) row.data.values.toList()],
        [
          // A repository that is only local names no forge to post to.
          ['u1', 'github', 'acme', 'notes', 1, 'local copy', 1700000200],
          // No longer linked: the forge every draft had before forges.
          ['u1', 'github', 'acme', 'api-server', 3, 'looks right', 1700000100],
          // Linked, matched whatever the case of its owner.
          ['u1', 'gitlab', 'acme', 'shop-ui', 7, 'needs a test', 1700000000],
        ],
      );
      expect(
        await db.reviewDao.getDraft(
          userId: 'u1',
          forge: 'gitlab',
          owner: 'acme',
          repo: 'shop-ui',
          prNumber: 7,
        ),
        'needs a test',
      );
      expect(warnings.where((w) => w.contains('review drafts')), isEmpty);
      // The response cache has its own file now, and starts empty.
      expect(
        await column(
          db,
          "SELECT name FROM sqlite_master WHERE name IN ('caches', "
          "'memory_beliefs', 'memory_consolidation_log', 'runtime_profiles', "
          "'ticket_write_ledger')",
        ),
        isEmpty,
      );
      // A calendar entry is kept however long ago it ended.
      expect(await column(db, 'SELECT id FROM calendar_events'), ['ev-old']);
    });

    test('with several members a draft is nobody\'s to hand out: it is '
        'dropped, and the upgrade says so', () async {
      SchemaFixture.load(
        'workspace_v47',
      ).writeTo(file.path, seed: (db) => seed47(db, members: ['u1', 'u2']));
      final snapshots = Directory('${tmp.path}/pre_upgrade');

      final db = open(snapshots: snapshots.path);
      expect(await db.schemaDifferences(), isEmpty);
      expect(await column(db, 'SELECT COUNT(*) FROM review_drafts'), [0]);
      expect(
        warnings.where((w) => w.contains('dropped 3 review drafts')),
        hasLength(1),
      );
      await db.close();
      // The copy taken before the upgrade still holds them.
      final copy = sqlite3.sqlite3.open(
        snapshots.listSync().whereType<File>().single.path,
      );
      addTearDown(copy.close);
      expect(
        copy.select('SELECT COUNT(*) AS n FROM review_drafts').single['n'],
        3,
      );
    });

    test('a workspace nobody has joined keeps no draft either', () async {
      SchemaFixture.load(
        'workspace_v47',
      ).writeTo(file.path, seed: (db) => seed47(db, members: const []));

      final db = open();
      expect(await db.schemaDifferences(), isEmpty);
      expect(await column(db, 'SELECT COUNT(*) FROM review_drafts'), [0]);
    });
  });

  group('from schema 54', () {
    // `workspace_v54` is the schema of a running install's file. 55 calls a
    // pipeline template a pipeline: the `pipeline_templates` table is
    // `pipelines`, and so is every column, stored key, denied permission and
    // audit entry that named a template.
    const snapshot =
        '{"export_schema":1,"template_id":"nightly","workspace_id":"ws",'
        '"name":"Nightly","steps":[{"id":"call","kind":"listen","body_key":'
        '"flow.callPipeline","triggers":[],"config":{"extras":'
        '{"templateId":"release","inputs":{"tag":"{{tag}}"}}}}],"inputs":[],'
        '"is_enabled":true,"version":3}';
    const nodes =
        '[{"stepId":"call","kind":"listen","bodyKey":"flow.callPipeline",'
        '"config":{"label":"Release","extras":{"templateId":"release"}},'
        '"x":10,"y":20},{"stepId":"shell","kind":"terminal","bodyKey":'
        '"bash.script","config":{"script":"echo templateId"},"x":30,"y":40}]';

    void seed54(sqlite3.Database db) {
      db
        ..execute(
          'PRAGMA application_id = ${WorkspaceDatabase.fileApplicationId}',
        )
        ..execute(
          'INSERT INTO workspace_meta (id, workspace_id, install_id, '
          "created_with_schema_version) VALUES (0, 'ws', 'install-1', 54)",
        )
        ..execute(
          'INSERT INTO pipeline_templates (id, workspace_id, name, '
          'nodes_json, is_built_in, max_parallel_runs, version) VALUES '
          "('nightly', 'ws', 'Nightly', ?, 0, 2, 3), "
          "('release', 'ws', 'Release', '[]', 1, NULL, 1)",
          [nodes],
        )
        ..execute(
          'INSERT INTO pipeline_triggers (id, event_type, template_id, '
          'workspace_id, enabled, cron_expression) VALUES '
          "('t1', 'cron', 'nightly', 'ws', 1, '0 3 * * *'), "
          "('t2', 'manual', 'release', 'ws', 0, NULL)",
        )
        ..execute(
          'INSERT INTO pipeline_runs (id, template_id, workspace_id, status, '
          'template_version, dedup_key, started_at) VALUES '
          "('run-1', 'nightly', 'ws', 'completed', 3, NULL, 1000), "
          "('run-2', 'nightly', 'ws', 'running', 3, 'night-2', 2000), "
          "('run-3', 'gone', 'ws', 'failed', 1, NULL, 3000)",
        )
        ..execute(
          'INSERT INTO pipeline_run_snapshots (run_id, '
          "template_snapshot_json) VALUES ('run-1', ?), ('run-3', '{}')",
          [snapshot],
        )
        ..execute(
          'INSERT INTO orchestrations (id, workspace_id, proposal_json, '
          'pipeline_template_id, pipeline_run_id) VALUES '
          "('o1', 'ws', '{}', 'nightly', 'run-1'), "
          "('o2', 'ws', '{}', NULL, NULL)",
        )
        ..execute(
          'INSERT INTO workspace_roles (id, workspace_id, name, base_preset, '
          "denied_permissions) VALUES ('r1', 'ws', 'Operator', 'member', "
          '\'["pipeline_template:write","pipeline:write","tickets:write"]\'), '
          "('r2', 'ws', 'Reader', 'viewer', '[\"tickets:read\"]'), "
          "('r3', 'ws', 'Runner', 'member', "
          "'[\"pipeline_template:write\"]')",
        )
        ..execute(
          'INSERT INTO user_activity (id, workspace_id, user_id, action, '
          'target_type, target_id, created_at) VALUES '
          "('a1', 'ws', 'u1', 'pipeline_template.upsert', "
          "'pipeline_template', 'nightly', 1000), "
          "('a2', 'ws', 'u1', 'pipeline_trigger.update', 'pipeline_trigger', "
          "'t1', 2000), "
          "('a3', 'ws', 'u1', 'pipeline.start', 'pipeline', 'nightly', 3000)",
        );
    }

    Future<List<Map<String, Object?>>> rows(
      WorkspaceDatabase db,
      String sql,
    ) async => [for (final row in await db.customSelect(sql).get()) row.data];

    test('converges to the fresh schema and keeps every pipeline, trigger, '
        'run and plan under the new names', () async {
      SchemaFixture.load('workspace_v54').writeTo(file.path, seed: seed54);
      final snapshots = Directory('${tmp.path}/pre_upgrade');

      final db = open(snapshots: snapshots.path);

      expect(await db.schemaDifferences(), isEmpty);
      expect(
        await pragma(db, 'user_version'),
        WorkspaceDatabase.currentSchemaVersion,
      );
      expect(await column(db, 'PRAGMA foreign_key_check'), isEmpty);
      final report = db.lastConvergeReport!;
      expect(report.droppedTables, isEmpty);
      expect(report.droppedRows, isEmpty);
      expect(
        await column(
          db,
          "SELECT name FROM sqlite_master WHERE name LIKE '%template%'",
        ),
        isEmpty,
      );

      expect(
        await rows(
          db,
          'SELECT id, name, is_built_in, max_parallel_runs, version '
          'FROM pipelines ORDER BY id',
        ),
        [
          {
            'id': 'nightly',
            'name': 'Nightly',
            'is_built_in': 0,
            'max_parallel_runs': 2,
            'version': 3,
          },
          {
            'id': 'release',
            'name': 'Release',
            'is_built_in': 1,
            'max_parallel_runs': null,
            'version': 1,
          },
        ],
      );
      expect(
        await rows(
          db,
          'SELECT id, pipeline_id, enabled, cron_expression '
          'FROM pipeline_triggers ORDER BY id',
        ),
        [
          {
            'id': 't1',
            'pipeline_id': 'nightly',
            'enabled': 1,
            'cron_expression': '0 3 * * *',
          },
          {
            'id': 't2',
            'pipeline_id': 'release',
            'enabled': 0,
            'cron_expression': null,
          },
        ],
      );
      // A run keeps the id of a pipeline that has since been deleted.
      expect(
        await rows(
          db,
          'SELECT id, pipeline_id, pipeline_version, status, dedup_key '
          'FROM pipeline_runs ORDER BY id',
        ),
        [
          {
            'id': 'run-1',
            'pipeline_id': 'nightly',
            'pipeline_version': 3,
            'status': 'completed',
            'dedup_key': null,
          },
          {
            'id': 'run-2',
            'pipeline_id': 'nightly',
            'pipeline_version': 3,
            'status': 'running',
            'dedup_key': 'night-2',
          },
          {
            'id': 'run-3',
            'pipeline_id': 'gone',
            'pipeline_version': 1,
            'status': 'failed',
            'dedup_key': null,
          },
        ],
      );
      expect(
        await rows(
          db,
          'SELECT id, pipeline_id, pipeline_run_id FROM orchestrations '
          'ORDER BY id',
        ),
        [
          {'id': 'o1', 'pipeline_id': 'nightly', 'pipeline_run_id': 'run-1'},
          {'id': 'o2', 'pipeline_id': null, 'pipeline_run_id': null},
        ],
      );

      // The copy taken before the upgrade is the 54 file.
      final copy = sqlite3.sqlite3.open(
        snapshots.listSync().whereType<File>().single.path,
      );
      addTearDown(copy.close);
      expect(
        copy
            .select('SELECT id FROM pipeline_templates ORDER BY id')
            .map((row) => row['id']),
        ['nightly', 'release'],
      );
    });

    test('the stored keys that named a template name a pipeline: a run\'s '
        'pinned definition and the target of a call step', () async {
      SchemaFixture.load('workspace_v54').writeTo(file.path, seed: seed54);

      final db = open();

      final pinned =
          jsonDecode(
                (await column(
                      db,
                      'SELECT pipeline_snapshot_json FROM '
                      "pipeline_run_snapshots WHERE run_id = 'run-1'",
                    )).single!
                    as String,
              )
              as Map<String, Object?>;
      expect(pinned['pipeline_id'], 'nightly');
      expect(pinned.containsKey('template_id'), isFalse);
      expect(pinned['version'], 3);
      expect(((pinned['steps']! as List).single as Map)['config'], {
        'extras': {
          'pipelineId': 'release',
          'inputs': {'tag': '{{tag}}'},
        },
      });
      // A snapshot with no id key is left as it was.
      expect(
        await column(
          db,
          'SELECT pipeline_snapshot_json FROM pipeline_run_snapshots '
          "WHERE run_id = 'run-3'",
        ),
        ['{}'],
      );

      final stored =
          jsonDecode(
                (await column(
                      db,
                      "SELECT nodes_json FROM pipelines WHERE id = 'nightly'",
                    )).single!
                    as String,
              )
              as List<Object?>;
      expect((stored.first! as Map)['config'], {
        'label': 'Release',
        'extras': {'pipelineId': 'release'},
      });
      // Only the key of a step's extras is renamed, never the word in a
      // script.
      expect((stored.last! as Map)['config'], {'script': 'echo templateId'});

      // The domain reads them back.
      final pipeline = await db.pipelineDao.getById('ws', 'nightly');
      expect(pipeline, isNotNull);
      expect(pipelineDefinitionFromRow(pipeline!).steps.first.config.extras, {
        'pipelineId': 'release',
      });
      // A pinned definition that does not decode reads back as none, so
      // only its fields prove the rewrite.
      final run = pipelineRunFromRowWithSnapshot(
        (await db.pipelineRunDao.getRun('run-1'))!,
      );
      expect(run.pipelineId, 'nightly');
      expect(run.pipelineSnapshot?.pipelineId, 'nightly');
      expect(run.pipelineSnapshot?.version, 3);
      expect(
        run.pipelineSnapshot?.steps.single.config.extras['pipelineId'],
        'release',
      );
    });

    test('a custom role keeps denying pipeline edits, and the audit trail '
        'names the ops as they are now called', () async {
      SchemaFixture.load('workspace_v54').writeTo(file.path, seed: seed54);

      final db = open();

      expect(
        await column(
          db,
          'SELECT denied_permissions FROM workspace_roles ORDER BY id',
        ),
        [
          '["pipeline:write","tickets:write"]',
          '["tickets:read"]',
          // Editing and running a pipeline are one permission now: a role
          // that could run pipelines but not edit them can do neither.
          '["pipeline:write"]',
        ],
      );
      expect(
        await rows(
          db,
          'SELECT action, target_type, target_id FROM user_activity '
          'ORDER BY id',
        ),
        [
          {
            'action': 'pipeline.upsert',
            'target_type': 'pipeline',
            'target_id': 'nightly',
          },
          {
            'action': 'pipeline_trigger.update',
            'target_type': 'pipeline_trigger',
            'target_id': 't1',
          },
          {
            'action': 'pipeline.start',
            'target_type': 'pipeline',
            'target_id': 'nightly',
          },
        ],
      );
    });

    test('a file converged outside an upgrade (import) gets the same '
        'renames, and a second converge changes nothing', () async {
      SchemaFixture.load('workspace_v54').writeTo(file.path, seed: seed54);
      sqlite3.sqlite3.open(file.path)
        ..execute(
          'PRAGMA user_version = ${WorkspaceDatabase.currentSchemaVersion}',
        )
        ..close();

      final db = open();
      // The version matches, so opening converged nothing.
      expect(db.lastConvergeReport, isNull);
      await db.customSelect('SELECT 1').get();
      final report = await db.convergeSchema();

      expect(report.droppedTables, isEmpty);
      expect(report.droppedRows, isEmpty);
      expect(await column(db, 'SELECT id FROM pipelines ORDER BY id'), [
        'nightly',
        'release',
      ]);
      expect(
        await column(db, 'SELECT pipeline_id FROM pipeline_runs ORDER BY id'),
        ['nightly', 'nightly', 'gone'],
      );
      final before = await rows(
        db,
        'SELECT (SELECT group_concat(nodes_json) FROM pipelines) AS nodes, '
        '(SELECT group_concat(pipeline_snapshot_json) FROM '
        'pipeline_run_snapshots) AS pinned, '
        '(SELECT group_concat(denied_permissions) FROM workspace_roles) '
        'AS denied, (SELECT group_concat(action) FROM user_activity) AS audit',
      );

      final again = await db.convergeSchema();

      expect(again.droppedTables, isEmpty);
      expect(again.droppedRows, isEmpty);
      expect(
        await rows(
          db,
          'SELECT (SELECT group_concat(nodes_json) FROM pipelines) AS nodes, '
          '(SELECT group_concat(pipeline_snapshot_json) FROM '
          'pipeline_run_snapshots) AS pinned, '
          '(SELECT group_concat(denied_permissions) FROM workspace_roles) '
          'AS denied, (SELECT group_concat(action) FROM user_activity) AS '
          'audit',
        ),
        before,
      );
    });
  });

  group('canvases drawn before JSON Canvas', () {
    // Schema 56 stores a canvas as JSON Canvas. What an earlier build drew
    // is in a format nothing reads, and is removed with all that hangs on it.
    void seedBoards(sqlite3.Database db) {
      String doc(String id, String kind, String content, {String? more}) =>
          "('$id', 'ws', '$kind', '$id', '$content', 'user', 'u1', 'user', "
          "'u1'${more ?? ', NULL, NULL'})";
      db
        ..execute(
          'PRAGMA application_id = ${WorkspaceDatabase.fileApplicationId}',
        )
        ..execute(
          'INSERT INTO workspace_meta (id, workspace_id, install_id, '
          "created_with_schema_version) VALUES (0, 'ws', 'install-1', 54)",
        )
        ..execute(
          'INSERT INTO documents (id, workspace_id, kind, title, content, '
          'created_by_type, created_by_id, updated_by_type, updated_by_id, '
          'parent_id, deleted_at) VALUES '
          '${doc('note', 'text', 'plain heron words')}, '
          '${doc('board', 'canvas', 'rect sketchword at 0,0')}, '
          '${doc('binned', 'canvas', 'ellipse', more: ', NULL, 1700000000')}, '
          '${doc('child', 'text', 'nested page', more: ", 'board', NULL")}',
        )
        ..execute(
          'INSERT INTO document_revisions (id, document_id, workspace_id, '
          'revision_number, title, content, author_type) VALUES '
          "('r-note', 'note', 'ws', 1, 'note', 'plain', 'user'), "
          "('r-board', 'board', 'ws', 1, 'board', 'rect', 'user')",
        )
        ..execute(
          'INSERT INTO document_user_prefs (document_id, workspace_id, '
          "user_id, pinned) VALUES ('note', 'ws', 'u1', 1), "
          "('board', 'ws', 'u1', 1)",
        )
        ..execute(
          'INSERT INTO rebac_tuples (workspace_id, object_type, object_id, '
          'relation, subject_type, subject_id) VALUES '
          "('ws', 'document', 'note', 'owner', 'user', 'u1'), "
          "('ws', 'document', 'board', 'owner', 'user', 'u1'), "
          "('ws', 'document', 'binned', 'owner', 'user', 'u1'), "
          "('ws', 'document', 'child', 'parent', 'document', 'board')",
        );
    }

    const jsonCanvas =
        '{"nodes":[{"id":"a","type":"text","x":0,"y":0,'
        '"width":10,"height":10,"text":"kept"}],"edges":[]}';

    test('are removed with their revisions, preferences and access, the '
        'binned ones too, and everything else is kept', () async {
      SchemaFixture.load('workspace_v54').writeTo(file.path, seed: seedBoards);

      final db = open(snapshots: '${tmp.path}/pre_upgrade');

      expect(await db.schemaDifferences(), isEmpty);
      expect(await column(db, 'PRAGMA foreign_key_check'), isEmpty);
      expect(await column(db, 'SELECT id FROM documents ORDER BY id'), [
        'child',
        'note',
      ]);
      expect(
        await column(db, "SELECT parent_id FROM documents WHERE id = 'child'"),
        [null],
      );
      expect(await column(db, 'SELECT id FROM document_revisions'), ['r-note']);
      expect(await column(db, 'SELECT document_id FROM document_user_prefs'), [
        'note',
      ]);
      expect(
        await column(db, 'SELECT object_id FROM rebac_tuples ORDER BY 1'),
        ['note'],
      );
      // Search finds the page and nothing of the boards.
      expect(
        await column(
          db,
          "SELECT count(*) FROM documents_fts WHERE documents_fts MATCH 'heron'",
        ),
        [1],
      );
      expect(
        await column(
          db,
          'SELECT count(*) FROM documents_fts WHERE documents_fts MATCH '
          "'sketchword'",
        ),
        [0],
      );
      expect(warnings, contains(contains('removed 2 canvas document(s)')));

      // A canvas drawn from here on is JSON Canvas: no later converge
      // touches it.
      await db.customStatement(
        'INSERT INTO documents (id, workspace_id, kind, title, content, '
        'created_by_type, created_by_id, updated_by_type, updated_by_id) '
        "VALUES ('new', 'ws', 'canvas', 'new', ?, 'user', 'u1', 'user', 'u1')",
        [jsonCanvas],
      );
      warnings.clear();
      await db.convergeSchema();
      expect(
        await column(db, "SELECT content FROM documents WHERE id = 'new'"),
        [jsonCanvas],
      );
      expect(warnings.where((w) => w.contains('canvas')), isEmpty);
    });

    test('a file already at the JSON Canvas schema keeps its canvases', () async {
      SchemaFixture.load('workspace_v54').writeTo(
        file.path,
        seed: (db) {
          seedBoards(db);
          db
            ..execute(
              "UPDATE documents SET content = '$jsonCanvas' "
              "WHERE kind = 'canvas'",
            )
            ..execute(
              'PRAGMA user_version = ${WorkspaceDatabase.jsonCanvasSchemaVersion}',
            );
        },
      );

      final db = open();
      await db.convergeSchema();

      expect(
        await column(
          db,
          "SELECT id FROM documents WHERE kind = 'canvas' ORDER BY id",
        ),
        ['binned', 'board'],
      );
      expect(
        await column(db, 'SELECT id FROM document_revisions ORDER BY id'),
        ['r-board', 'r-note'],
      );
      expect(warnings.where((w) => w.contains('canvas')), isEmpty);
    });
  });

  test('a fresh file is at the current version, carries the workspace '
      'application id and matches the declared schema', () async {
    final db = open();

    expect(await db.schemaDifferences(), isEmpty);
    expect(
      await pragma(db, 'user_version'),
      WorkspaceDatabase.currentSchemaVersion,
    );
    expect(
      await pragma(db, 'application_id'),
      WorkspaceDatabase.fileApplicationId,
    );
    expect(db.lastConvergeReport, isNull);
  });

  group('convergeSchema on a file somebody else prepared', () {
    test('removes what the schema does not declare and restores what it '
        'does', () async {
      final db = open();
      await db.customSelect('SELECT 1').get();
      await db.customStatement('CREATE TABLE planted (id TEXT)');
      await db.customStatement(
        'CREATE TRIGGER planted_spy AFTER INSERT ON spaces BEGIN '
        'INSERT INTO planted VALUES (new.id); END',
      );
      await db.customStatement('CREATE VIEW planted_view AS SELECT 1');
      // Any declared index will do: which ones exist is the tables'
      // business, not this test's.
      final declaredIndex =
          (await db
                  .customSelect(
                    "SELECT name FROM sqlite_master WHERE type = 'index' "
                    'AND sql IS NOT NULL ORDER BY name LIMIT 1',
                  )
                  .getSingle())
              .read<String>('name');
      await db.customStatement('DROP INDEX "$declaredIndex"');
      await db.customStatement(
        'ALTER TABLE spaces ADD COLUMN planted_column TEXT',
      );
      expect(await db.schemaDifferences(), isNotEmpty);

      await db.convergeSchema();
      await db.close();

      // The full-text triggers come back when the file opens.
      final reopened = open();
      expect(await reopened.schemaDifferences(), isEmpty);
    });
  });

  group('refusals', () {
    test('a file a newer build wrote is refused and left as it is', () async {
      final current = open();
      await current.customSelect('SELECT 1').get();
      await current.close();
      const newer = WorkspaceDatabase.currentSchemaVersion + 1;
      sqlite3.sqlite3.open(file.path)
        ..execute('ALTER TABLE spaces ADD COLUMN from_the_future TEXT')
        ..execute('PRAGMA user_version = $newer')
        ..close();

      final db = open();

      await expectLater(
        db.customSelect('SELECT 1').get(),
        throwsA(
          isA<DatabaseNewerThanBinaryException>()
              .having((e) => e.fileVersion, 'fileVersion', newer)
              .having(
                (e) => e.binaryVersion,
                'binaryVersion',
                WorkspaceDatabase.currentSchemaVersion,
              )
              .having((e) => e.database, 'database', 'workspace ws'),
        ),
      );
      await db.close();

      final raw = sqlite3.sqlite3.open(file.path);
      addTearDown(raw.close);
      expect(raw.select('PRAGMA user_version').single.values.single, newer);
      expect(
        raw.select('PRAGMA table_info(spaces)').map((r) => r['name']),
        contains('from_the_future'),
      );
    });

    test('a global database put where a workspace belongs is '
        'refused', () async {
      final global = GlobalDatabase.forTesting(NativeDatabase(file));
      await global.customSelect('SELECT 1').get();
      await global.close();

      final db = open();

      await expectLater(
        db.customSelect('SELECT 1').get(),
        throwsA(
          isA<ForeignDatabaseFileException>().having(
            (e) => e.applicationId,
            'applicationId',
            GlobalDatabase.fileApplicationId,
          ),
        ),
      );
    });

    test('an unrelated SQLite file is refused, not emptied', () async {
      sqlite3.sqlite3.open(file.path)
        ..execute('CREATE TABLE recipes (id TEXT PRIMARY KEY)')
        ..execute("INSERT INTO recipes VALUES ('soup')")
        ..execute('PRAGMA user_version = 4')
        ..close();

      final db = open(snapshots: '${tmp.path}/pre_upgrade');

      await expectLater(
        db.customSelect('SELECT 1').get(),
        throwsA(isA<ForeignDatabaseFileException>()),
      );
      await db.close();

      final raw = sqlite3.sqlite3.open(file.path);
      addTearDown(raw.close);
      expect(raw.select('SELECT id FROM recipes').single['id'], 'soup');
      expect(Directory('${tmp.path}/pre_upgrade').existsSync(), isFalse);
    });

    test('a current-version file without the application id is '
        'refused', () async {
      final current = open();
      await current.customSelect('SELECT 1').get();
      await current.close();
      sqlite3.sqlite3.open(file.path)
        ..execute('PRAGMA application_id = 0')
        ..close();

      final db = open();

      await expectLater(
        db.customSelect('SELECT 1').get(),
        throwsA(isA<ForeignDatabaseFileException>()),
      );
    });
  });

  group('the copy taken before an upgrade', () {
    late Directory snapshots;

    setUp(() => snapshots = Directory('${tmp.path}/pre_upgrade'));

    List<File> copies() =>
        snapshots.listSync().whereType<File>().toList()
          ..sort((a, b) => a.path.compareTo(b.path));

    test('holds the file as it was', () async {
      SchemaFixture.load('workspace_v29_a').writeTo(file.path, seed: seed);

      final db = open(snapshots: snapshots.path);
      await db.customSelect('SELECT 1').get();

      final copy = copies().single;
      expect(
        copy.uri.pathSegments.last,
        matches(RegExp(r'^v29\.\d{8}T\d{6}Z\.db$')),
      );
      final raw = sqlite3.sqlite3.open(copy.path);
      addTearDown(raw.close);
      expect(raw.select('PRAGMA user_version').single.values.single, 29);
      // Still the old shape, old tables and all.
      expect(raw.select('SELECT id FROM catalog_events').single['id'], 'e1');
      expect(raw.select('PRAGMA quick_check').single.values.single, 'ok');
    });

    test('is one of the two newest kept', () async {
      snapshots.createSync();
      final old = DateTime.utc(2026);
      for (final (index, name) in [
        'v27.a.db',
        'v28.b.db',
        'v28.c.db',
      ].indexed) {
        File('${snapshots.path}/$name')
          ..writeAsStringSync('old copy')
          ..setLastModifiedSync(old.add(Duration(days: index)));
      }
      SchemaFixture.load('workspace_v29_a').writeTo(file.path, seed: seed);

      final db = open(snapshots: snapshots.path);
      await db.customSelect('SELECT 1').get();

      final names = copies().map((f) => f.uri.pathSegments.last).toList();
      expect(names, hasLength(2));
      expect(names.first, startsWith('v28.c'));
      expect(names.last, startsWith('v29.'));
    });

    test('is not taken when nothing is upgraded', () async {
      final db = open(snapshots: snapshots.path);
      await db.customSelect('SELECT 1').get();

      expect(snapshots.existsSync(), isFalse);
    });
  });

  group('through the server connection', () {
    WorkspaceDatabase openServer() {
      final db = WorkspaceDatabase(
        openWorkspaceDatabase(dataDir: tmp.path, workspaceId: 'ws'),
        workspaceId: 'ws',
        upgradeSnapshotDirectory: workspaceUpgradeSnapshotDir(tmp.path, 'ws'),
      );
      addTearDown(db.close);
      return db;
    }

    Float32List vector(double tilt) => Float32List(384)
      ..[0] = 1
      ..[1] = tilt;

    Future<void> addFact(WorkspaceDatabase db, String id, double tilt) =>
        db.transaction(() async {
          await db.memoryFactDao.upsert(
            MemoryFactsTableCompanion.insert(
              id: id,
              workspaceId: 'ws',
              domain: 'ops',
              topic: id,
              content: 'fact $id',
            ),
          );
          await db.memoryFactDao.putEmbedding(
            id,
            vector(tilt).buffer.asUint8List(),
          );
        });

    test('a new file reclaims freed pages incrementally and journals in '
        'WAL', () async {
      final db = openServer();

      expect(await pragma(db, 'auto_vacuum'), 2);
      expect(await column(db, 'PRAGMA journal_mode'), ['wal']);
      expect(await db.schemaDifferences(), isEmpty);
    });

    test('an upgraded file is switched to incremental reclaim, and search '
        'survives the rewrite', () async {
      final path = workspaceDatabasePath(tmp.path, 'ws');
      Directory(workspaceDirPath(tmp.path, 'ws')).createSync();
      SchemaFixture.load('workspace_v29_a').writeTo(
        path,
        seed: (raw) {
          seed(raw);
          // Rowids that a rewrite would be free to renumber: the full-text
          // index addresses rows by them.
          raw
            ..execute(
              'INSERT INTO conversation_messages (rowid, id, space_id, '
              'conversation_id, sender_id, sender_type, content) '
              "VALUES (9000, 'far', 's1', 'c1', 'u1', 'user', 'kingfisher')",
            )
            ..execute("DELETE FROM conversation_messages WHERE id = 'm2'");
        },
      );

      final db = openServer();

      expect(await pragma(db, 'auto_vacuum'), 2);
      expect(db.fileWasRewritten, isTrue);
      expect(
        await column(
          db,
          'SELECT m.id FROM conversation_messages_fts f '
          'JOIN conversation_messages m ON m.rowid = f.rowid '
          "WHERE conversation_messages_fts MATCH 'kingfisher'",
        ),
        ['far'],
      );
      await db.customStatement(
        'INSERT INTO conversation_messages_fts(conversation_messages_fts, rank) '
        "VALUES ('integrity-check', 1)",
      );
      expect(await db.schemaDifferences(), isEmpty);
    });

    test('vector search works on whichever connection serves the '
        'read', () async {
      final db = openServer();
      await addFact(db, 'near', 0);
      await addFact(db, 'far', 1);

      // Reads rotate over the pool, so a handful of them reaches every
      // reader as well as the writer.
      for (var i = 0; i < 6; i++) {
        final hits = await db.memoryFactDao.searchVector(
          'ws',
          vector(0),
          limit: 1,
        );
        expect(hits.map((fact) => fact.id), ['near']);
      }
    });

    test('vector search works on a file that already existed', () async {
      final first = openServer();
      await addFact(first, 'near', 0);
      await first.close();

      final db = openServer();

      for (var i = 0; i < 6; i++) {
        final hits = await db.memoryFactDao.searchVector(
          'ws',
          vector(0),
          limit: 1,
        );
        expect(hits.map((fact) => fact.id), ['near']);
      }
    });

    test('a read sees the write before it, inside a transaction and '
        'out', () async {
      final db = openServer();

      for (var i = 0; i < 6; i++) {
        await addFact(db, 'fact-$i', 0);
        expect(await db.memoryFactDao.getById('ws', 'fact-$i'), isNotNull);
      }
      await db.transaction(() async {
        await addFact(db, 'in-transaction', 0);
        expect(
          await db.memoryFactDao.getById('ws', 'in-transaction'),
          isNotNull,
        );
      });
    });

    test('snapshotDatabaseFile copies a live file without its '
        'connection', () async {
      final db = openServer();
      await addFact(db, 'kept', 0);
      final copy = '${tmp.path}/copy.db';

      await snapshotDatabaseFile(
        source: workspaceDatabasePath(tmp.path, 'ws'),
        destination: copy,
      );

      final raw = sqlite3.sqlite3.open(copy);
      addTearDown(raw.close);
      expect(raw.select('SELECT id FROM memory_facts').single['id'], 'kept');
      expect(
        raw.select('PRAGMA application_id').single.values.single,
        WorkspaceDatabase.fileApplicationId,
      );
    });

    test('snapshotDatabaseFile copies a file the vector extension has not '
        'opened yet', () async {
      // Every connection of this process loads the extension from here on.
      ensureVectorExtensionRegistered();
      final source = '${tmp.path}/plain.db';
      // A file as a process without the extension leaves it: the
      // extension's own table is not in it.
      sqlite3.sqlite3.open(source)
        ..execute('CREATE TABLE notes (body TEXT)')
        ..execute("INSERT INTO notes VALUES ('kept')")
        ..execute('DROP TABLE IF EXISTS "$vectorExtensionTable"')
        ..close();
      final copy = '${tmp.path}/plain-copy.db';

      await snapshotDatabaseFile(source: source, destination: copy);

      final raw = sqlite3.sqlite3.open(copy);
      addTearDown(raw.close);
      expect(raw.select('SELECT body FROM notes').single['body'], 'kept');
    });

    test('snapshotDatabaseFile does not create a missing source', () async {
      final source = '${tmp.path}/absent.db';

      await expectLater(
        snapshotDatabaseFile(
          source: source,
          destination: '${tmp.path}/absent-copy.db',
        ),
        throwsA(anything),
      );
      expect(File(source).existsSync(), isFalse);
    });
  });

  group('to schema 44 (unified ReBAC migration)', () {
    void seed39ForRebac(sqlite3.Database db) {
      db
        ..execute(
          'PRAGMA application_id = ${WorkspaceDatabase.fileApplicationId}',
        )
        ..execute(
          'INSERT INTO workspace_meta (id, workspace_id, install_id, '
          "created_with_schema_version) VALUES (0, 'ws', 'install-1', 39)",
        )
        ..execute(
          'INSERT INTO workspace_members (id, workspace_id, user_id, role) '
          "VALUES ('wm-1', 'ws', 'u-owner', 'owner')",
        )
        ..execute(
          'INSERT INTO repos (id, name, path) '
          "VALUES ('r-1', 'app', '/repos/app')",
        )
        ..execute(
          'INSERT INTO workspace_member_repo_grants '
          '(id, workspace_id, user_id, repo_id, level) '
          "VALUES ('rg-1', 'ws', 'u-dev', 'r-1', 'write')",
        )
        ..execute(
          'INSERT INTO spaces (id, name, workspace_id) '
          "VALUES ('s-1', 'General', 'ws')",
        )
        ..execute(
          'INSERT INTO conversations (id, workspace_id, space_id) '
          "VALUES ('conv-1', 'ws', 's-1')",
        )
        ..execute(
          'INSERT INTO agents (id, name, title, agent_md_path, workspace_id, '
          'skills, visibility) VALUES '
          "('a-priv', 'Secret', 'Sec', '/a1.md', 'ws', '', 'private'), "
          "('a-ws', 'Shared', 'Dev', '/a2.md', 'ws', '', 'workspace')",
        )
        ..execute(
          'INSERT INTO space_participants '
          '(id, space_id, principal_id, participant_type, role) '
          "VALUES ('sp-1', 's-1', 'a-ws', 'agent', 'member'), "
          "('sp-2', 's-1', 'u-owner', 'user', 'owner')",
        )
        ..execute(
          'INSERT INTO teams (id, workspace_id, name, leader_id) '
          "VALUES ('t-1', 'ws', 'Core', 'a-priv')",
        )
        ..execute(
          'INSERT INTO team_members (team_id, agent_id, role) '
          "VALUES ('t-1', 'a-ws', 'member')",
        )
        ..execute(
          'INSERT INTO tickets (id, workspace_id, title) '
          "VALUES ('tk-1', 'ws', 'Fix auth')",
        )
        ..execute(
          'INSERT INTO ticket_collaborators '
          '(id, ticket_id, principal_id, collaborator_type, role) '
          "VALUES ('tc-1', 'tk-1', 'a-ws', 'agent', 'reviewer')",
        )
        ..execute(
          'INSERT INTO memory_access_grants '
          '(workspace_id, agent_role, memory_domain, permission) '
          "VALUES ('ws', 'coder', 'infra', 'write'), "
          "('ws', 'qa', 'secrets', 'none')",
        )
        ..execute(
          'INSERT INTO mcp_servers '
          '(id, name, transport, created_at, updated_at) '
          "VALUES ('mcp-1', 'linear', 'http', 1000, 1000)",
        )
        ..execute(
          'INSERT INTO meetings (id, workspace_id, title) '
          "VALUES ('mt-1', 'ws', 'Standup')",
        )
        ..execute(
          'INSERT INTO calendar_accounts '
          '(id, workspace_id, user_id, account_email) '
          "VALUES ('ca-1', 'ws', 'u-owner', 'o@example.com')",
        );
    }

    test('migrates all legacy tables/columns into rebac_tuples, drops them, '
        'and fires cascade triggers on delete', () async {
      SchemaFixture.load(
        'workspace_v39',
      ).writeTo(file.path, seed: seed39ForRebac);

      final db = open();
      await db.customSelect('SELECT 1').get();

      expect(await db.schemaDifferences(), isEmpty);
      expect(
        await pragma(db, 'user_version'),
        WorkspaceDatabase.currentSchemaVersion,
      );

      for (final dropped in [
        'workspace_member_repo_grants',
        'space_participants',
        'team_members',
        'ticket_collaborators',
        'memory_access_grants',
      ]) {
        expect(
          await column(
            db,
            "SELECT name FROM sqlite_master WHERE type = 'table' AND name = '$dropped'",
          ),
          isEmpty,
        );
      }
      expect(
        await column(db, "SELECT name FROM pragma_table_info('agents')"),
        isNot(contains('visibility')),
      );

      final tuples = await db.select(db.rebacTuplesTable).get();
      bool hasTuple(
        String objectType,
        String objectId,
        String relation,
        String subjectType,
        String subjectId, [
        String subjectRelation = '',
      ]) => tuples.any(
        (t) =>
            t.objectType == objectType &&
            t.objectId == objectId &&
            t.relation == relation &&
            t.subjectType == subjectType &&
            t.subjectId == subjectId &&
            t.subjectRelation == subjectRelation,
      );

      expect(hasTuple('repo', 'r-1', 'write', 'user', 'u-dev'), isTrue);
      expect(hasTuple('space', 's-1', 'participant', 'agent', 'a-ws'), isTrue);
      expect(hasTuple('space', 's-1', 'owner', 'user', 'u-owner'), isTrue);
      expect(
        hasTuple('space', 's-1', 'editor', 'workspace', 'ws', 'member'),
        isTrue,
      );
      expect(
        hasTuple('conversation', 'conv-1', 'space', 'space', 's-1'),
        isTrue,
      );
      expect(hasTuple('team', 't-1', 'member', 'agent', 'a-ws'), isTrue);
      expect(hasTuple('team', 't-1', 'leader', 'agent', 'a-priv'), isTrue);
      expect(hasTuple('ticket', 'tk-1', 'reviewer', 'agent', 'a-ws'), isTrue);
      expect(
        hasTuple(
          'memory_domain',
          'infra',
          'writer',
          'agent_role',
          'coder',
          'member',
        ),
        isTrue,
      );
      expect(
        hasTuple(
          'memory_domain',
          'secrets',
          'denied',
          'agent_role',
          'qa',
          'member',
        ),
        isTrue,
      );
      expect(hasTuple('agent', 'a-priv', 'owner', 'user', 'u-owner'), isTrue);
      expect(
        hasTuple('agent', 'a-ws', 'runner', 'workspace', 'ws', 'member'),
        isTrue,
      );
      expect(
        hasTuple('mcp_server', 'mcp-1', 'owner', 'workspace', 'ws', 'admin'),
        isTrue,
      );
      expect(
        hasTuple('mcp_server', 'mcp-1', 'caller', 'workspace', 'ws', 'member'),
        isTrue,
      );
      expect(
        hasTuple('meeting', 'mt-1', 'editor', 'workspace', 'ws', 'member'),
        isTrue,
      );
      expect(
        hasTuple('calendar_account', 'ca-1', 'owner', 'user', 'u-owner'),
        isTrue,
      );

      // Cascade delete triggers clean up both object and subject tuples.
      await db.customStatement("DELETE FROM teams WHERE id = 't-1'");
      expect(
        await column(
          db,
          "SELECT object_id FROM rebac_tuples WHERE object_type = 'team' AND object_id = 't-1'",
        ),
        isEmpty,
      );

      await db.customStatement("DELETE FROM repos WHERE id = 'r-1'");
      expect(
        await column(
          db,
          "SELECT object_id FROM rebac_tuples WHERE object_type = 'repo' AND object_id = 'r-1'",
        ),
        isEmpty,
      );

      await db.customStatement("DELETE FROM spaces WHERE id = 's-1'");
      expect(
        await column(
          db,
          "SELECT object_id FROM rebac_tuples WHERE object_type = 'space' AND object_id = 's-1'",
        ),
        isEmpty,
      );
      expect(
        await column(
          db,
          "SELECT object_id FROM rebac_tuples WHERE object_type = 'conversation' AND object_id = 'conv-1'",
        ),
        isEmpty,
      );
    });
  });
}
