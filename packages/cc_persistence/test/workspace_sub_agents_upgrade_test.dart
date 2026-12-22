import 'dart:io';

import 'package:cc_persistence/cc_persistence.dart';
import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:sqlite3/sqlite3.dart' as sqlite3;
import 'package:test/test.dart';

import 'helpers/schema_fixture.dart';

/// The schema 61 upgrade: one agent per conversation. A 60 file's sub-agent
/// roster, its handle-keyed wakes, wake rules and bus messages, and every
/// file's orchestrations, orchestration pipelines, proposals and draft plans
/// converge to the declared shape (REBUILD_CONTRACT §1.2).
///
/// `workspace_v60` and `workspace_v56` are the declared schemas those builds
/// recorded; 56 has no roster (it came with 57) but has the orchestration
/// engine.
void main() {
  late Directory tmp;
  late File file;
  late Directory snapshots;
  final warnings = <String>[];

  setUp(() {
    driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
    tmp = Directory.systemTemp.createTempSync('cc_ws_sub_agents');
    sqlite3.sqlite3.tempDirectory = tmp.path;
    file = File('${tmp.path}/workspace.db');
    snapshots = Directory('${tmp.path}/pre_upgrade');
    warnings.clear();
  });

  tearDown(() => tmp.deleteSync(recursive: true));

  WorkspaceDatabase open() {
    final db = WorkspaceDatabase(
      NativeDatabase(file),
      workspaceId: 'ws',
      upgradeSnapshotDirectory: snapshots.path,
      onWarn: (tag, message) => warnings.add('$tag: $message'),
    );
    addTearDown(db.close);
    return db;
  }

  Future<List<Object?>> column(WorkspaceDatabase db, String sql) async => [
    for (final row in await db.customSelect(sql).get()) row.data.values.first,
  ];

  Future<Map<String, List<Object?>>> keyed(
    WorkspaceDatabase db,
    String sql,
  ) async => {
    for (final row in await db.customSelect(sql).get())
      row.data.values.first! as String: row.data.values.skip(1).toList(),
  };

  List<Object?> rawColumn(String sql) {
    final db = sqlite3.sqlite3.open(file.path);
    try {
      return [for (final row in db.select(sql)) row.values.first];
    } finally {
      db.close();
    }
  }

  /// What both versions hold: a space, two root conversations, an
  /// orchestration whose pipeline run is held at its cap, a pipeline the
  /// engine materialized (running and finished runs, a trigger), an ordinary
  /// pipeline with a running run, a proposal message and two plans.
  /// A 56 file's plan names the agent that wrote it ([planAgent]).
  void seedCommon(sqlite3.Database db, {String? planAgent}) {
    db
      ..execute(
        'PRAGMA application_id = ${WorkspaceDatabase.fileApplicationId}',
      )
      ..execute(
        'INSERT INTO workspace_meta (id, workspace_id, install_id, '
        "created_with_schema_version) VALUES (0, 'ws', 'install-1', 50)",
      )
      ..execute(
        "INSERT INTO spaces (id, name, workspace_id) VALUES ('s1', 'Docs', "
        "'ws')",
      )
      ..execute(
        'INSERT INTO conversations (id, workspace_id, space_id) VALUES '
        "('c-root', 'ws', 's1'), ('c-other', 'ws', 's1')",
      )
      ..execute(
        'INSERT INTO pipelines (id, workspace_id, name, nodes_json) VALUES '
        "('p-orch', 'ws', 'Orchestration', "
        '\'[{"id":"phase","kind":"orchestration.markPhase","config":{}}]\'), '
        "('p-keep', 'ws', 'Review', "
        '\'[{"id":"notify","kind":"notify.send","config":{}}]\')',
      )
      ..execute(
        'INSERT INTO pipeline_triggers (id, event_type, pipeline_id, '
        "workspace_id) VALUES ('t-orch', 'manual', 'p-orch', 'ws'), "
        "('t-keep', 'manual', 'p-keep', 'ws')",
      )
      ..execute(
        'INSERT INTO pipeline_runs (id, pipeline_id, workspace_id, status, '
        'state_json) VALUES '
        "('pr-orch-live', 'p-orch', 'ws', 'running', '{}'), "
        "('pr-orch-done', 'p-orch', 'ws', 'completed', '{}'), "
        "('pr-held', 'p-keep', 'ws', 'suspended', "
        '\'{"__hold__":{"reason":"orchestration_budget"},"x":1}\'), '
        "('pr-keep', 'p-keep', 'ws', 'running', '{}')",
      )
      ..execute(
        'INSERT INTO orchestrations (id, workspace_id, proposal_json, status, '
        "pipeline_run_id) VALUES ('o1', 'ws', '{}', 'executing', 'pr-held')",
      )
      ..execute(
        'INSERT INTO orchestration_revisions (id, workspace_id, '
        'orchestration_id, revision, proposal_json, authored_by) VALUES '
        "('rev-1', 'ws', 'o1', 1, '{}', 'u-1')",
      )
      ..execute(
        'INSERT INTO plan_divergences (orchestration_id, node_key, reasons, '
        "held, recorded_at) VALUES ('o1', 'n1', '[]', 1, 0)",
      )
      ..execute(
        'INSERT INTO playbooks (id, workspace_id, name, '
        "source_proposal_json) VALUES ('pb-1', 'ws', 'Deploy', '{}')",
      )
      ..execute(
        'INSERT INTO conversation_messages (id, space_id, conversation_id, '
        'sender_id, sender_type, content, message_type, list_metadata) '
        'VALUES '
        "('m-prop', 's1', 'c-root', 'c-root', 'agent', 'A plan', "
        '\'orchestration_proposal\', \'{"orchestrationId":"o1"}\'), '
        "('m-text', 's1', 'c-root', 'u-1', 'user', 'hi', 'text', NULL)",
      )
      ..execute(
        'INSERT INTO plan_documents (id, workspace_id, conversation_id, '
        'plan_json, status${planAgent == null ? '' : ', agent_id'}) VALUES '
        "('pd-draft', 'ws', 'c-root', '{}', 'draft'"
        "${planAgent == null ? '' : ", '$planAgent'"}), "
        "('pd-ok', 'ws', 'c-root', '{}', 'approved'"
        "${planAgent == null ? '' : ", '$planAgent'"})",
      );
  }

  /// The 60 file's roster: a sub-agent `scout` of c-root, its bus, its
  /// wakes and rules, a checker wake and run, and runs of each handle.
  void seed60(sqlite3.Database db) {
    seedCommon(db);
    db
      ..execute(
        'INSERT INTO conversation_agents (conversation_id, handle, '
        'parent_handle, adapter_id, model_id, task, created_at, updated_at) '
        "VALUES ('c-root', 'scout', 'main', 'claude', 'opus', 'look', 0, 0)",
      )
      ..execute(
        'INSERT INTO agent_messages (id, conversation_id, from_handle, '
        "to_handle, kind, body, created_at_ms) VALUES ('am-1', 'c-root', "
        "'main', 'scout', 'message', 'go', 0)",
      )
      ..execute(
        'INSERT INTO agent_wakes (id, workspace_id, space_id, '
        'conversation_id, target_handle, reason, payload, dedup_key, '
        'not_before, state, chain, created_at) VALUES '
        "('wk-scout', 'ws', 's1', 'c-root', 'scout', 'user_message', '', "
        "'d1', 0, 'pending', '[]', 0), "
        "('wk-reply', 'ws', 's1', 'c-root', 'main', 'peer_reply', '', 'd2', "
        "0, 'held', '[\"scout\"]', 0), "
        "('wk-done', 'ws', 's1', 'c-root', 'main', 'child_completed', '', "
        "'d3', 0, 'delivered', '[\"scout\"]', 0), "
        "('wk-check', 'ws', 's1', 'c-root', 'checker', 'user_message', '', "
        "'d4', 0, 'pending', '[]', 0), "
        "('wk-main', 'ws', 's1', 'c-other', 'main', 'schedule', '', 'd5', 0, "
        "'pending', '[]', 0)",
      )
      ..execute(
        'INSERT INTO wake_rules (id, workspace_id, space_id, conversation_id, '
        'target_handle, trigger_kind, trigger_at, note, cost_cap_micros, '
        'expires_at, origin, created_at, updated_at) VALUES '
        "('wr-scout', 'ws', 's1', 'c-root', 'scout', 'at', 5000, 'n', 100, "
        "9000, 'agent', 1000, 1000), "
        "('wr-main', 'ws', 's1', 'c-root', 'main', 'at', 5000, 'n', 100, "
        "9000, 'agent', 1000, 1000)",
      )
      ..execute(
        'INSERT INTO agent_run_logs (id, handle, workspace_id, '
        'conversation_id, started_at, status, agent_role) VALUES '
        "('run-main', 'main', 'ws', 'c-root', 1000, 'completed', 'main'), "
        "('run-scout', 'scout', 'ws', 'c-root', 1001, 'completed', 'sub'), "
        "('run-check', 'checker', 'ws', 'c-root', 1002, 'completed', 'main'), "
        "('run-adv', 'main', 'ws', 'c-root', 1003, 'completed', 'advisor')",
      );
  }

  /// Everything every converge of a seeded file must leave.
  Future<void> expectCommon(WorkspaceDatabase db) async {
    expect(await column(db, 'PRAGMA user_version'), [
      WorkspaceDatabase.currentSchemaVersion,
    ]);
    expect(await db.schemaDifferences(), isEmpty);
    expect(await column(db, 'PRAGMA foreign_key_check'), isEmpty);
    expect(
      await column(
        db,
        "SELECT name FROM sqlite_master WHERE type = 'table' AND name IN "
        "('orchestrations', 'orchestration_revisions', 'plan_divergences', "
        "'playbooks', 'conversation_agents')",
      ),
      isEmpty,
    );
    // The orchestration's held run and the engine pipeline's live run are
    // cancelled, hold and all; history and other pipelines' runs stay.
    expect(
      await keyed(
        db,
        'SELECT id, status, error_message, '
        "json_extract(state_json, '\$.__hold__') FROM pipeline_runs",
      ),
      {
        'pr-orch-live': ['cancelled', 'orchestration removed', null],
        'pr-orch-done': ['completed', null, null],
        'pr-held': ['cancelled', 'orchestration removed', null],
        'pr-keep': ['running', null, null],
      },
    );
    expect(
      await column(
        db,
        "SELECT json_extract(state_json, '\$.x') FROM pipeline_runs "
        "WHERE id = 'pr-held'",
      ),
      [1],
    );
    expect(
      await column(
        db,
        "SELECT finished_at IS NOT NULL FROM pipeline_runs WHERE id = 'pr-held'",
      ),
      [1],
    );
    expect(await column(db, 'SELECT id FROM pipelines'), ['p-keep']);
    expect(await column(db, 'SELECT id FROM pipeline_triggers'), ['t-keep']);
    // The proposal stays in place as a system row that says what it was.
    expect(
      await keyed(
        db,
        'SELECT id, message_type, '
        "json_extract(list_metadata, '\$.kind') FROM conversation_messages "
        "WHERE id IN ('m-prop', 'm-text')",
      ),
      {
        'm-prop': ['system', 'orchestration_removed'],
        'm-text': ['text', null],
      },
    );
    expect(await keyed(db, 'SELECT id, status FROM plan_documents'), {
      'pd-draft': ['superseded'],
      'pd-ok': ['approved'],
    });
    // Every existing conversation is a root.
    expect(
      await column(
        db,
        'SELECT count(*) FROM conversations WHERE parent_conversation_id '
        'IS NOT NULL OR spawn_depth <> 0 OR sub_agent_state IS NOT NULL',
      ),
      [0],
    );
    expect(warnings.where((w) => w.contains('orchestration run')), isNotEmpty);
  }

  group('a 60 file', () {
    test('converges to 61: the roster goes, its wakes and rules end, the '
        'checker keeps its role', () async {
      SchemaFixture.load('workspace_v60').writeTo(file.path, seed: seed60);

      final db = open();
      await expectCommon(db);

      expect(await column(db, 'SELECT count(*) FROM agent_messages'), [0]);
      expect(
        await keyed(
          db,
          'SELECT id, run_role, state, state_reason, chain FROM agent_wakes',
        ),
        {
          'wk-scout': ['agent', 'cancelled', 'sub_agents_reworked', '[]'],
          'wk-reply': ['agent', 'cancelled', 'sub_agents_reworked', '[]'],
          'wk-done': ['agent', 'delivered', null, '[]'],
          'wk-check': ['checker', 'pending', null, '[]'],
          'wk-main': ['agent', 'pending', null, '[]'],
        },
      );
      expect(await keyed(db, 'SELECT id, status, end_reason FROM wake_rules'), {
        'wr-scout': ['ended', 'cancelled'],
        'wr-main': ['active', null],
      });
      // The runs stay, a checker's as the checker's; the advisor cost role
      // nothing wrote reads as main.
      expect(
        await keyed(db, 'SELECT id, run_role, agent_role FROM agent_run_logs'),
        {
          'run-main': ['agent', 'main'],
          'run-scout': ['agent', 'sub'],
          'run-check': ['checker', 'main'],
          'run-adv': ['agent', 'main'],
        },
      );
      expect(warnings.where((w) => w.contains('sub-agent wake')), isNotEmpty);

      // The copy taken before the upgrade keeps the roster.
      final copy = snapshots
          .listSync()
          .whereType<File>()
          .where((f) => f.path.endsWith('.db'))
          .single;
      final raw = sqlite3.sqlite3.open(copy.path);
      addTearDown(raw.close);
      expect(
        raw.select('SELECT handle FROM conversation_agents').single['handle'],
        'scout',
      );
    });

    test('a failed step rolls back alone: the steps before it stay done, and '
        'the next open finishes the rest', () async {
      SchemaFixture.load('workspace_v60').writeTo(
        file.path,
        seed: (db) {
          seed60(db);
          // The server dies in step 4 (draft plans).
          db.execute(
            'CREATE TRIGGER crash BEFORE UPDATE OF status ON plan_documents '
            "BEGIN SELECT RAISE(ABORT, 'crash'); END",
          );
        },
      );
      final crashed = WorkspaceDatabase(
        NativeDatabase(file),
        workspaceId: 'ws',
        upgradeSnapshotDirectory: snapshots.path,
        onWarn: (tag, message) => warnings.add('$tag: $message'),
      );
      await expectLater(
        crashed.customSelect('SELECT 1').get(),
        throwsA(anything),
      );
      await crashed.close();

      // Steps 1 to 3 are done, step 4 is undone, 5 on never ran.
      expect(
        rawColumn("SELECT status FROM pipeline_runs WHERE id = 'pr-held'"),
        ['cancelled'],
      );
      expect(rawColumn('SELECT id FROM pipelines'), ['p-keep']);
      expect(
        rawColumn(
          "SELECT message_type FROM conversation_messages WHERE id = 'm-prop'",
        ),
        ['system'],
      );
      expect(
        rawColumn("SELECT status FROM plan_documents WHERE id = 'pd-draft'"),
        ['draft'],
      );
      expect(rawColumn('SELECT handle FROM conversation_agents'), ['scout']);
      expect(rawColumn("SELECT state FROM agent_wakes WHERE id = 'wk-scout'"), [
        'pending',
      ]);
      expect(rawColumn('PRAGMA user_version'), [60]);

      final fixer = sqlite3.sqlite3.open(file.path)
        ..execute('DROP TRIGGER crash');
      fixer.close();

      warnings.clear();
      final db = open();
      // The steps that ran find nothing left to do; the rest run now.
      expect(await column(db, 'SELECT count(*) FROM agent_messages'), [0]);
      expect(
        await column(db, "SELECT state FROM agent_wakes WHERE id = 'wk-scout'"),
        ['cancelled'],
      );
      expect(
        await column(
          db,
          "SELECT status FROM plan_documents WHERE id = 'pd-draft'",
        ),
        ['superseded'],
      );
      expect(await db.schemaDifferences(), isEmpty);
      expect(await column(db, 'PRAGMA foreign_key_check'), isEmpty);
    });

    test('a second converge (an import after the upgrade) changes '
        'nothing', () async {
      SchemaFixture.load('workspace_v60').writeTo(file.path, seed: seed60);
      final db = open();
      await db.customSelect('SELECT 1').get();
      Future<List<Object?>> state() async => [
        ...await column(db, 'SELECT status FROM pipeline_runs ORDER BY id'),
        ...await column(
          db,
          'SELECT state || run_role || chain FROM agent_wakes ORDER BY id',
        ),
        ...await column(db, 'SELECT status FROM wake_rules ORDER BY id'),
        ...await column(db, 'SELECT run_role FROM agent_run_logs ORDER BY id'),
        ...await column(
          db,
          'SELECT message_type FROM conversation_messages ORDER BY id',
        ),
      ];
      final before = await state();

      final report = await db.convergeSchema();

      expect(report.droppedRows, isEmpty);
      expect(report.droppedTables, isEmpty);
      expect(await state(), before);
    });
  });

  test("a converge keys every child's title by today's rule; siblings that "
      'become one key are told apart', () async {
    final db = open();
    await db.customStatement(
      "INSERT INTO spaces (id, name, workspace_id) VALUES ('s1', 's', 'ws')",
    );
    await db.customStatement(
      'INSERT INTO conversations (id, space_id, workspace_id, title) '
      "VALUES ('root', 's1', 'ws', 'Root')",
    );
    // Keys an earlier rule wrote: case only, nothing invisible or composed.
    for (final (id, title, key, at) in [
      ('c1', 'Scout', 'scout', 1),
      ('c2', 'SCOUT\u200B', 'scout\u200b', 2),
      ('c3', 'Pru\u0308fung', 'pru\u0308fung', 3),
      ('c4', 'Prüfung', 'prüfung', 4),
    ]) {
      await db.customStatement(
        'INSERT INTO conversations (id, space_id, workspace_id, title, '
        'parent_conversation_id, spawn_depth, sub_agent_state, task, '
        "title_key, created_at) VALUES (?, 's1', 'ws', ?, 'root', 1, 'idle', "
        "'Look.', ?, ?)",
        [id, title, key, at],
      );
    }

    await db.convergeSchema();

    expect(
      await keyed(
        db,
        'SELECT id, title, title_key FROM conversations ORDER BY id',
      ),
      {
        'c1': ['Scout', 'scout'],
        'c2': ['SCOUT\u200B 2', 'scout 2'],
        'c3': ['Pru\u0308fung', 'prüfung'],
        'c4': ['Prüfung 2', 'prüfung 2'],
        'root': ['Root', null],
      },
    );
  });

  test('a 56 file loses its orchestrations the same way', () async {
    SchemaFixture.load('workspace_v56').writeTo(
      file.path,
      seed: (db) {
        db.execute(
          'INSERT INTO agents (id, name, title, agent_md_path, workspace_id, '
          'skills, adapter_id, model_id, created_at) VALUES '
          "('a-1', 'Planner', 'Plans', '/p.md', 'ws', '', 'claude', 'opus', 1)",
        );
        seedCommon(db, planAgent: 'a-1');
        // A hire proposal of an older release, with a reply under it.
        db.execute(
          'INSERT INTO conversation_messages (id, space_id, conversation_id, '
          'sender_id, sender_type, content, message_type, '
          'parent_message_id) VALUES '
          "('m-hire', 's1', 'c-root', 'c-root', 'agent', 'Hire a scout', "
          "'hire_proposal', 'm-prop'), "
          "('m-after', 's1', 'c-root', 'u-1', 'user', 'yes', 'text', "
          "'m-hire')",
        );
        // Replies queued for runs (a 56 file keys them by run).
        db
          ..execute(
            'INSERT INTO agent_run_logs (id, agent_id, workspace_id, '
            'conversation_id, started_at, status) VALUES '
            "('run-q', 'a-1', 'ws', 'c-root', 1, 'running')",
          )
          ..execute(
            'INSERT INTO pending_pr_replies (run_log_id, reply_json, '
            "created_at) VALUES ('run-q', '{}', 1000)",
          );
      },
    );

    final db = open();
    await expectCommon(db);
    // The hire proposal stays a record, so the branch through it holds.
    expect(
      await keyed(
        db,
        'SELECT id, message_type, '
        "json_extract(list_metadata, '\$.kind'), parent_message_id "
        "FROM conversation_messages WHERE id IN ('m-hire', 'm-after')",
      ),
      {
        'm-hire': ['system', 'hire_removed', 'm-prop'],
        'm-after': ['text', null, 'm-hire'],
      },
    );
    // A reply queued for a run the upgrade ends is dropped as a decision,
    // and said.
    expect(await column(db, 'SELECT count(*) FROM pending_pr_replies'), [0]);
    expect(
      warnings.where((w) => w.contains('1 queued pull request reply ')),
      hasLength(1),
    );
  });
}
