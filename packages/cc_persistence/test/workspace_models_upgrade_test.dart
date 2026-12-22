import 'dart:convert';
import 'dart:io';

import 'package:cc_domain/core/domain/value_objects/run_settings.dart';
import 'package:cc_domain/core/domain/value_objects/workspace_run_settings.dart';
import 'package:cc_persistence/cc_persistence.dart';
import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:sqlite3/sqlite3.dart' as sqlite3;
import 'package:test/test.dart';

import 'helpers/schema_fixture.dart';

/// The schema 57 upgrade: a 56 file, whose agents carried the model, the
/// prompt and the grants, converges to run settings on conversations,
/// pipelines, checkers and evals, and keeps its runs, wakes and goals.
///
/// `workspace_v56` is the declared schema of 56, replayed from the schema
/// dump that build recorded. A file a build between 56 and the current
/// schema left behind (57 or 58, before the space memory tables) converges
/// too, and the steps that read the file's version leave it alone.
void main() {
  late Directory tmp;
  late File file;
  late Directory snapshots;

  setUp(() {
    driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
    tmp = Directory.systemTemp.createTempSync('cc_ws_models');
    sqlite3.sqlite3.tempDirectory = tmp.path;
    file = File('${tmp.path}/workspace.db');
    snapshots = Directory('${tmp.path}/pre_upgrade');
  });

  tearDown(() => tmp.deleteSync(recursive: true));

  final warnings = <String>[];
  setUp(warnings.clear);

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

  Future<Map<String, Object?>> row(WorkspaceDatabase db, String sql) async =>
      (await db.customSelect(sql).getSingle()).data;

  // Agents: a ceo with a model, a writer with a model and a prompt, and an
  // agent with neither. Space s1 has the writer as a participant; s2 has no
  // agent. Conversation c-ceo was started by the ceo, c-writer by a person in
  // s1, c-plain by a person in s2.
  void seed56(sqlite3.Database db) {
    db
      ..execute(
        'PRAGMA application_id = ${WorkspaceDatabase.fileApplicationId}',
      )
      ..execute(
        'INSERT INTO workspace_meta (id, workspace_id, install_id, '
        "created_with_schema_version) VALUES (0, 'ws', 'install-1', 50)",
      )
      ..execute(
        'INSERT INTO agents (id, name, title, agent_md_path, workspace_id, '
        'skills, persona, system_prompt, adapter_id, model_id, effort, role, '
        'created_at) VALUES '
        "('a-writer', 'Writer', 'Docs', '/w.md', 'ws', 'docs, style', "
        "'Warm and brief.', 'You write the docs.', 'codex', 'gpt-5', NULL, "
        "'general', 100), "
        "('a-ceo', 'Boss', 'CEO', '/c.md', 'ws', '', NULL, NULL, 'claude', "
        "'opus', 'high', 'ceo', 200), "
        "('a-bare', 'Bare', 'Bare', '/b.md', 'ws', '', NULL, '  ', NULL, "
        'NULL, NULL, NULL, 300)',
      )
      ..execute(
        'INSERT INTO spaces (id, name, workspace_id) VALUES '
        "('s1', 'Docs', 'ws'), ('s2', 'Ops', 'ws')",
      )
      ..execute(
        'INSERT INTO conversations (id, workspace_id, space_id, '
        'created_by_principal_id) VALUES '
        "('c-ceo', 'ws', 's1', 'a-ceo'), "
        "('c-writer', 'ws', 's1', 'u-1'), "
        "('c-plain', 'ws', 's2', 'u-1')",
      )
      ..execute(
        'INSERT INTO rebac_tuples (workspace_id, object_type, object_id, '
        'relation, subject_type, subject_id) VALUES '
        "('ws', 'space', 's1', 'participant', 'agent', 'a-writer'), "
        "('ws', 'space', 's1', 'owner', 'user', 'u-1'), "
        "('ws', 'agent', 'a-ceo', 'owner', 'user', 'u-1'), "
        "('ws', 'team', 't-1', 'member', 'agent', 'a-ceo')",
      )
      ..execute(
        'INSERT INTO pipelines (id, workspace_id, name, nodes_json) VALUES '
        "('p1', 'ws', 'Review', ?)",
        [
          jsonEncode([
            {
              'id': 'review',
              'kind': 'conversation.promptAgent',
              'config': {
                'prompt': 'Review the diff.',
                'agentId': 'a-writer',
                'dispatchMode': 'direct',
              },
            },
            {
              'id': 'bare',
              'kind': 'conversation.promptAgent',
              'config': {'prompt': 'Tidy up.', 'agentId': 'a-bare'},
            },
            {
              'id': 'gone',
              'kind': 'conversation.promptAgent',
              'config': {'prompt': 'Ask.', 'agentId': 'a-deleted'},
            },
            {
              'id': 'notify',
              'kind': 'notify.send',
              'config': {'message': 'Done.'},
            },
          ]),
        ],
      )
      ..execute(
        'INSERT INTO pipeline_runs (id, pipeline_id, workspace_id) VALUES '
        "('pr-1', 'p1', 'ws')",
      )
      ..execute(
        'INSERT INTO pipeline_run_snapshots (run_id, pipeline_snapshot_json) '
        "VALUES ('pr-1', ?)",
        [
          jsonEncode({
            'pipeline_id': 'p1',
            'steps': [
              {
                'id': 'review',
                'kind': 'conversation.promptAgent',
                'config': {'agentId': 'a-ceo', 'teamId': 't-1'},
              },
            ],
          }),
        ],
      )
      ..execute(
        'INSERT INTO space_checkers (space_id, agent_id, updated_at) VALUES '
        "('s1', 'a-ceo', 1), ('s2', 'a-bare', 1)",
      )
      ..execute(
        'INSERT INTO space_autonomy (id, workspace_id, space_id, agent_id, '
        'autonomy_level) VALUES '
        "('au-1', 'ws', 's1', 'a-ceo', 'actFreely'), "
        "('au-2', 'ws', 's1', 'a-writer', 'actWithApproval')",
      )
      ..execute(
        'INSERT INTO agent_goal_runs (id, workspace_id, space_id, '
        'conversation_id, agent_id, user_text, checker_agent_id, '
        'verification) VALUES '
        "('g1', 'ws', 's1', 'c-ceo', 'a-ceo', 'ship it', 'a-ceo', "
        '\'{"verdict": "pass", "reviewerAgentId": "a-writer"}\')',
      )
      ..execute(
        'INSERT INTO goals (id, workspace_id, title, level, owner_agent_id) '
        "VALUES ('og-team', 'ws', 'Docs done', 'team', 'a-writer'), "
        "('og-co', 'ws', 'Grow', 'company', NULL)",
      )
      ..execute(
        'INSERT INTO wake_rules (id, workspace_id, space_id, conversation_id, '
        'agent_id, trigger_kind, trigger_at, note, cost_cap_micros, '
        'expires_at, origin, created_at, updated_at) VALUES '
        "('wr-1', 'ws', 's1', 'c-writer', 'a-writer', 'at', 5000, 'check', "
        "100, 9000, 'agent', 1000, 1000)",
      )
      ..execute(
        'INSERT INTO code_mode_store (conversation_id, agent_id, key, '
        'value_json, updated_at) VALUES '
        "('c-ceo', 'a-ceo', 'k', '\"old\"', 1), "
        "('c-ceo', 'a-writer', 'k', '\"new\"', 2), "
        "('c-ceo', 'a-ceo', 'other', '1', 1)",
      )
      ..execute(
        'INSERT INTO agent_run_logs (id, agent_id, workspace_id, '
        'conversation_id, started_at, status, agent_role) VALUES '
        "('run-1', 'a-ceo', 'ws', 'c-ceo', 1000, 'completed', 'main')",
      )
      ..execute(
        'INSERT INTO session_recordings (id, workspace_id, run_log_id, '
        "config_hash) VALUES ('rec-1', 'ws', 'run-1', 'h1')",
      )
      ..execute(
        'INSERT INTO golden_sessions (id, workspace_id, agent_id, '
        'recording_id) VALUES '
        "('gs-ceo', 'ws', 'a-ceo', 'rec-1'), ('gs-bare', 'ws', 'a-bare', "
        "'rec-1')",
      )
      ..execute(
        'INSERT INTO agent_wakes (id, workspace_id, space_id, '
        'conversation_id, agent_id, reason, payload, dedup_key, not_before, '
        'chain) VALUES '
        "('wk-peer', 'ws', 's1', 'c-ceo', 'a-ceo', 'peer_message', 'hi', "
        "'d1', 0, '[\"a-writer\"]'), "
        "('wk-user', 'ws', 's1', 'c-writer', 'a-writer', 'user_message', "
        "'hello', 'd2', 0, '[]')",
      )
      ..execute(
        'INSERT INTO budget_policy (id, workspace_id, scope_type, scope_id, '
        'monthly_budget_micros) VALUES '
        "('b-co', 'ws', 'company', 'ws', 5000000), "
        "('b-agent', 'ws', 'agent', 'a-ceo', 1000000)",
      )
      ..execute(
        'INSERT INTO budget_incidents (id, workspace_id, policy_id, '
        'scope_type, scope_id, reason) VALUES '
        "('bi-co', 'ws', 'b-co', 'company', 'ws', 'over'), "
        "('bi-agent', 'ws', 'b-agent', 'agent', 'a-ceo', 'over')",
      )
      ..execute(
        'INSERT INTO action_policies (id, workspace_id, scope_type, scope_id, '
        'action_class, decision) VALUES '
        "('ap-ws', 'ws', 'workspace', '', 'gitPush', 'prompt'), "
        "('ap-agent', 'ws', 'agent', 'a-ceo', 'gitPush', 'allow')",
      )
      ..execute(
        'INSERT INTO tickets (id, workspace_id, title, assigned_agent_id, '
        'assignee_type) VALUES '
        "('t-user', 'ws', 'Mine', 'u-1', 'user'), "
        "('t-agent', 'ws', 'Theirs', 'a-ceo', 'agent')",
      );
  }

  /// What every converge of the seeded 56 file must leave, whether it ran
  /// on open (an upgrade) or on an import of the old file.
  Future<void> expectBackfills(WorkspaceDatabase db) async {
    expect(await db.schemaDifferences(), isEmpty);
    expect(await column(db, 'PRAGMA foreign_key_check'), isEmpty);

    // Each conversation runs on the model of the agent that answered in it.
    final conversations = {
      for (final r
          in await db
              .customSelect(
                'SELECT id, adapter_id, model_id, effort FROM conversations',
              )
              .get())
        r.read<String>('id'): [
          r.readNullable<String>('adapter_id'),
          r.readNullable<String>('model_id'),
          r.readNullable<String>('effort'),
        ],
    };
    expect(conversations, {
      'c-ceo': ['claude', 'opus', 'high'],
      'c-writer': ['codex', 'gpt-5', null],
      'c-plain': [null, null, null],
    });

    // The workspace default is the ceo's model.
    expect(
      await column(
        db,
        'SELECT value FROM workspace_settings '
        "WHERE key = '$defaultRunSettingsSettingKey'",
      ),
      [
        encodeRunSettingsSetting(
          RunSettings(adapterId: 'claude', modelId: 'opus', effort: 'high'),
        ),
      ],
    );

    // The pipeline node carries the writer inline.
    final nodes =
        jsonDecode(
              (await column(
                    db,
                    "SELECT nodes_json FROM pipelines WHERE id = 'p1'",
                  )).single!
                  as String,
            )
            as List<Object?>;
    final review = (nodes.first! as Map<String, Object?>)['config']!;
    expect(review, {
      'prompt': 'Review the diff.',
      'agent': {
        'prompt': 'You write the docs.\n\nWarm and brief.',
        'skills': ['docs', 'style'],
        'adapterId': 'codex',
        'modelId': 'gpt-5',
        'label': 'Writer',
      },
    });
    expect((nodes.last! as Map<String, Object?>)['config'], {
      'message': 'Done.',
    });

    // The checker of s1 runs on the ceo's model; s2's had no model.
    expect(
      await row(
        db,
        'SELECT space_id, adapter_id, model_id, effort FROM space_checkers',
      ),
      {
        'space_id': 's1',
        'adapter_id': 'claude',
        'model_id': 'opus',
        'effort': 'high',
      },
    );

    // One dial per space: the least autonomous.
    expect(
      await row(db, 'SELECT space_id, autonomy_level FROM space_autonomy'),
      {'space_id': 's1', 'autonomy_level': 'actWithApproval'},
    );

    // The goal, its checker's model and the run survive.
    expect(
      await row(
        db,
        'SELECT conversation_id, checker_adapter_id, checker_model_id, '
        "checker_effort FROM agent_goal_runs WHERE id = 'g1'",
      ),
      {
        'conversation_id': 'c-ceo',
        'checker_adapter_id': 'claude',
        'checker_model_id': 'opus',
        'checker_effort': 'high',
      },
    );
    expect(
      await row(
        db,
        'SELECT run_role, conversation_id, agent_role, status '
        "FROM agent_run_logs WHERE id = 'run-1'",
      ),
      {
        'run_role': 'agent',
        'conversation_id': 'c-ceo',
        'agent_role': 'main',
        'status': 'completed',
      },
    );

    // Wakes wake the conversation's agent; the agent-to-agent one is
    // cancelled.
    final wakes = {
      for (final r
          in await db
              .customSelect(
                'SELECT id, run_role, state, state_reason, chain '
                'FROM agent_wakes',
              )
              .get())
        r.read<String>('id'): [
          r.read<String>('run_role'),
          r.read<String>('state'),
          r.readNullable<String>('state_reason'),
          r.read<String>('chain'),
        ],
    };
    expect(wakes, {
      'wk-peer': ['agent', 'cancelled', 'agents_removed', '[]'],
      'wk-user': ['agent', 'pending', null, '[]'],
    });

    // The company budget is the workspace's; the agent's is gone.
    expect(
      await row(
        db,
        'SELECT id, scope_type, scope_id, monthly_budget_micros '
        'FROM budget_policy',
      ),
      {
        'id': 'b-co',
        'scope_type': 'workspace',
        'scope_id': 'ws',
        'monthly_budget_micros': 5000000,
      },
    );
    expect(await column(db, 'SELECT id FROM action_policies'), ['ap-ws']);
    expect(
      await column(
        db,
        'SELECT object_type || \':\' || subject_type FROM rebac_tuples '
        "WHERE object_type IN ('space', 'agent', 'team') "
        'ORDER BY object_type, subject_type',
      ),
      ['space:user'],
    );

    // A ticket keeps its person; an agent assignee is not one.
    expect(
      {
        for (final r
            in await db
                .customSelect('SELECT id, assigned_user_id FROM tickets')
                .get())
          r.read<String>('id'): r.readNullable<String>('assigned_user_id'),
      },
      {'t-user': 'u-1', 't-agent': null},
    );

    // A node of an agent without anything to carry keeps only its name, and
    // a node of an agent that no longer existed keeps nothing.
    expect((nodes[1]! as Map<String, Object?>)['config'], {
      'prompt': 'Tidy up.',
      'agent': {'label': 'Bare'},
    });
    expect((nodes[2]! as Map<String, Object?>)['config'], {'prompt': 'Ask.'});

    // The pinned definition of a run carries the agent inline too.
    final snapshot =
        jsonDecode(
              (await column(
                    db,
                    'SELECT pipeline_snapshot_json FROM pipeline_run_snapshots',
                  )).single!
                  as String,
            )
            as Map<String, Object?>;
    expect(
      ((snapshot['steps']! as List<Object?>).single!
          as Map<String, Object?>)['config'],
      {
        'agent': {
          'adapterId': 'claude',
          'modelId': 'opus',
          'effort': 'high',
          'label': 'Boss',
        },
      },
    );

    // The verdict names its reviewer by model.
    expect(
      jsonDecode(
        (await column(
              db,
              "SELECT verification FROM agent_goal_runs WHERE id = 'g1'",
            )).single!
            as String,
      ),
      {
        'verdict': 'pass',
        'reviewer': RunSettings(adapterId: 'codex', modelId: 'gpt-5').toJson(),
      },
    );

    // Goals of a team or an agent are objectives.
    expect(await column(db, 'SELECT level FROM goals ORDER BY id'), [
      'company',
      'objective',
    ]);

    // The wake rule wakes its conversation's agent.
    expect(await row(db, 'SELECT conversation_id, status FROM wake_rules'), {
      'conversation_id': 'c-writer',
      'status': 'active',
    });

    // The code mode store keeps the newest value of each key.
    expect(
      {
        for (final r
            in await db
                .customSelect('SELECT key, value_json FROM code_mode_store')
                .get())
          r.read<String>('key'): r.read<String>('value_json'),
      },
      {'k': '"new"', 'other': '1'},
    );

    // The golden session runs on its agent's model.
    expect(
      await row(db, 'SELECT id, adapter_id, model_id FROM golden_sessions'),
      {'id': 'gs-ceo', 'adapter_id': 'claude', 'model_id': 'opus'},
    );

    // The company's incident is the workspace's; the agent's is gone.
    expect(
      await row(db, 'SELECT id, scope_type, scope_id FROM budget_incidents'),
      {'id': 'bi-co', 'scope_type': 'workspace', 'scope_id': 'ws'},
    );
  }

  test('converges a 56 file to the fresh schema with every backfill', () async {
    SchemaFixture.load('workspace_v56').writeTo(file.path, seed: seed56);

    final db = open();

    expect(
      (await row(db, 'PRAGMA user_version'))['user_version'],
      WorkspaceDatabase.currentSchemaVersion,
    );
    final report = db.lastConvergeReport!;
    expect(report.droppedTables, containsAll(['agents', 'teams', 'peer_asks']));
    // What an install loses: the golden session of an agent without a
    // model, and nothing else.
    expect(report.droppedRows, {'golden_sessions': 1});
    // The checker whose agent had no model is removed, and says so.
    expect(
      warnings.where((w) => w.contains('the checker of space s2')),
      hasLength(1),
    );
    await expectBackfills(db);
  });

  test('a space dial counts the agents seated without one at the default: '
      'actFreely survives only where every agent that ran had it', () async {
    SchemaFixture.load('workspace_v56').writeTo(
      file.path,
      seed: (db) {
        seed56(db);
        db
          ..execute(
            'INSERT INTO spaces (id, name, workspace_id) VALUES '
            "('s3', 'Mixed', 'ws'), ('s4', 'Free', 'ws'), "
            "('s5', 'Unseated', 'ws')",
          )
          ..execute(
            'INSERT INTO rebac_tuples (workspace_id, object_type, object_id, '
            'relation, subject_type, subject_id) VALUES '
            "('ws', 'space', 's3', 'participant', 'agent', 'a-writer'), "
            "('ws', 'space', 's3', 'participant', 'agent', 'a-bare'), "
            "('ws', 'space', 's4', 'participant', 'agent', 'a-ceo')",
          )
          ..execute(
            'INSERT INTO space_autonomy (id, workspace_id, space_id, '
            'agent_id, autonomy_level) VALUES '
            "('au-3', 'ws', 's3', 'a-bare', 'actFreely'), "
            "('au-4', 'ws', 's4', 'a-ceo', 'actFreely'), "
            "('au-5', 'ws', 's5', 'a-bare', 'actFreely')",
          );
      },
    );

    final db = open();
    final dials = {
      for (final r
          in await db
              .customSelect(
                'SELECT space_id, autonomy_level FROM space_autonomy '
                "WHERE space_id IN ('s3', 's4', 's5')",
              )
              .get())
        r.read<String>('space_id'): r.read<String>('autonomy_level'),
    };

    expect(dials, {
      // The writer sat in s3 without a dial: it ran at the default.
      's3': 'actWithApproval',
      // The ceo, s4's only agent, had actFreely.
      's4': 'actFreely',
      // No agent sat in s5: its responder ran at the default.
      's5': 'actWithApproval',
    });
  });

  test('a crash part way through a step leaves the step undone, and the '
      'next open does it whole', () async {
    SchemaFixture.load('workspace_v56').writeTo(
      file.path,
      seed: (db) {
        seed56(db);
        // The server dies after the first conversation got its model.
        db.execute(
          'CREATE TRIGGER crash BEFORE UPDATE OF adapter_id ON conversations '
          "WHEN NEW.id = 'c-writer' BEGIN SELECT RAISE(ABORT, 'crash'); END",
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
    sqlite3.sqlite3.open(file.path)
      ..execute('DROP TRIGGER crash')
      ..close();

    final db = open();
    expect(
      (await row(db, 'PRAGMA user_version'))['user_version'],
      WorkspaceDatabase.currentSchemaVersion,
    );
    await expectBackfills(db);
  });

  test('a built-in pipeline whose agents ran on other models than the '
      'workspace default is kept as a workspace copy with them', () async {
    String nodesNaming(String agentId) => jsonEncode([
      {
        'id': 'work',
        'kind': 'conversation.promptAgent',
        'config': {'prompt': 'Do it.', 'agentId': agentId},
      },
    ]);
    SchemaFixture.load('workspace_v56').writeTo(
      file.path,
      seed: (db) {
        seed56(db);
        db
          ..execute(
            'INSERT INTO pipelines (id, workspace_id, name, nodes_json, '
            'is_built_in, is_enabled) VALUES '
            "('feature_dev', 'ws', 'Feature', ?, 1, 1), "
            "('pr_review', 'ws', 'Review', ?, 1, 1), "
            "('docs_sync', 'ws', 'Docs', ?, 1, 1)",
            [
              nodesNaming('a-writer'),
              nodesNaming('a-writer'),
              nodesNaming('a-ceo'),
            ],
          )
          ..execute(
            'INSERT INTO pipeline_triggers (id, event_type, pipeline_id, '
            'workspace_id, enabled, webhook_token_ref) VALUES '
            "('tr-feature', 'ticket.created', 'feature_dev', 'ws', 1, NULL), "
            "('tr-review', 'pr.opened', 'pr_review', 'ws', 1, 'tok-1')",
          );
      },
    );

    final db = open();
    final pipelines = {
      for (final r
          in await db
              .customSelect(
                'SELECT id, name, is_built_in, is_enabled, nodes_json '
                'FROM pipelines ORDER BY id',
              )
              .get())
        r.read<String>('id'): r.data,
    };
    // The writer ran on another model than the ceo's default: a copy keeps
    // it. The docs pipeline ran on the default and needs none.
    expect(
      pipelines.keys,
      containsAll(['feature_dev-own-models', 'pr_review-own-models']),
    );
    expect(pipelines.keys, isNot(contains('docs_sync-own-models')));
    final copy = pipelines['feature_dev-own-models']!;
    expect(copy['name'], 'Feature (own models)');
    expect(copy['is_built_in'], 0);
    expect(copy['is_enabled'], 1);
    final agent =
        (((jsonDecode(copy['nodes_json']! as String) as List<Object?>).single!
                    as Map<String, Object?>)['config']!
                as Map<String, Object?>)['agent']!
            as Map<String, Object?>;
    expect([agent['adapterId'], agent['modelId']], ['codex', 'gpt-5']);
    // The built-in that can be switched off hands the copy its place.
    expect(pipelines['feature_dev']!['is_enabled'], 0);
    final triggers = {
      for (final r
          in await db
              .customSelect(
                'SELECT id, pipeline_id, enabled, webhook_token_ref '
                'FROM pipeline_triggers ORDER BY id',
              )
              .get())
        r.read<String>('id'): [
          r.read<String>('pipeline_id'),
          r.read<int>('enabled'),
          r.readNullable<String>('webhook_token_ref'),
        ],
    };
    expect(triggers['tr-feature'], ['feature_dev-own-models', 1, null]);
    final ledger =
        jsonDecode(
              (await column(
                    db,
                    'SELECT value FROM workspace_settings '
                    "WHERE key = 'pipelines.seeded_builtin_triggers'",
                  )).single!
                  as String,
            )
            as List<Object?>;
    expect(ledger, contains('feature_dev|ticket.created'));
    // The always-on one keeps running; its copy waits switched off.
    expect(pipelines['pr_review']!['is_enabled'], 1);
    expect(pipelines['pr_review-own-models']!['is_enabled'], 0);
    expect(triggers['tr-review'], ['pr_review', 1, 'tok-1']);
    expect(triggers['pr_review-own-models:tr-review'], [
      'pr_review-own-models',
      0,
      null,
    ]);

    // Converging again changes nothing.
    final report = await db.convergeSchema();
    expect(report.droppedRows, isEmpty);
    expect(
      await column(
        db,
        "SELECT id FROM pipelines WHERE id LIKE '%own-models%' ORDER BY id",
      ),
      ['feature_dev-own-models', 'pr_review-own-models'],
    );
  });

  test(
    'a file from before the pipeline rename (54, a skipped release) has '
    'its agents moved into the pipelines and the built-in copies made',
    () async {
      String nodesNaming(String agentId) => jsonEncode([
        {
          'id': 'work',
          'kind': 'conversation.promptAgent',
          'config': {'prompt': 'Do it.', 'agentId': agentId},
        },
      ]);
      SchemaFixture.load('workspace_v54').writeTo(
        file.path,
        seed: (db) {
          db
            ..execute(
              'PRAGMA application_id = ${WorkspaceDatabase.fileApplicationId}',
            )
            ..execute(
              'INSERT INTO workspace_meta (id, workspace_id, install_id, '
              "created_with_schema_version) VALUES (0, 'ws', 'install-1', 50)",
            )
            ..execute(
              'INSERT INTO agents (id, name, title, agent_md_path, '
              'workspace_id, skills, system_prompt, adapter_id, model_id, '
              'role, created_at) VALUES '
              "('a-writer', 'Writer', 'Docs', '/w.md', 'ws', 'docs', "
              "'You write the docs.', 'codex', 'gpt-5', 'general', 100), "
              "('a-ceo', 'Boss', 'CEO', '/c.md', 'ws', '', NULL, 'claude', "
              "'opus', 'ceo', 200)",
            )
            ..execute(
              'INSERT INTO pipeline_templates (id, workspace_id, name, '
              'nodes_json, is_built_in, is_enabled) VALUES '
              "('p1', 'ws', 'Mine', ?, 0, 1), "
              "('feature_dev', 'ws', 'Feature', ?, 1, 1), "
              "('pr_review', 'ws', 'Review', ?, 1, 1)",
              [
                nodesNaming('a-writer'),
                nodesNaming('a-writer'),
                nodesNaming('a-writer'),
              ],
            )
            ..execute(
              'INSERT INTO pipeline_triggers (id, event_type, template_id, '
              'workspace_id, enabled) VALUES '
              "('tr-feature', 'ticket.created', 'feature_dev', 'ws', 1), "
              "('tr-review', 'pr.opened', 'pr_review', 'ws', 1)",
            )
            ..execute(
              'INSERT INTO pipeline_runs (id, template_id, workspace_id) '
              "VALUES ('pr-1', 'p1', 'ws')",
            )
            ..execute(
              'INSERT INTO pipeline_run_snapshots (run_id, '
              "template_snapshot_json) VALUES ('pr-1', ?)",
              [
                jsonEncode({
                  'template_id': 'p1',
                  'steps': jsonDecode(nodesNaming('a-writer')),
                }),
              ],
            );
        },
      );

      final db = open();
      Map<String, Object?> agentOf(String nodesJson) =>
          (((jsonDecode(nodesJson) as List<Object?>).single!
                      as Map<String, Object?>)['config']!
                  as Map<String, Object?>)['agent']!
              as Map<String, Object?>;
      final mine = agentOf(
        (await column(
              db,
              "SELECT nodes_json FROM pipelines WHERE id = 'p1'",
            )).single!
            as String,
      );
      expect(
        [mine['adapterId'], mine['modelId'], mine['prompt']],
        ['codex', 'gpt-5', contains('You write the docs.')],
      );
      final snapshot =
          jsonDecode(
                (await column(
                      db,
                      'SELECT pipeline_snapshot_json FROM pipeline_run_snapshots',
                    )).single!
                    as String,
              )
              as Map<String, Object?>;
      expect(snapshot['pipeline_id'], 'p1');
      expect(agentOf(jsonEncode(snapshot['steps']))['modelId'], 'gpt-5');
      expect(
        await column(
          db,
          "SELECT id FROM pipelines WHERE id LIKE '%own-models' ORDER BY id",
        ),
        ['feature_dev-own-models', 'pr_review-own-models'],
      );
      expect(
        await column(
          db,
          "SELECT pipeline_id || ':' || enabled FROM pipeline_triggers "
          'ORDER BY id',
        ),
        ['pr_review-own-models:0', 'feature_dev-own-models:1', 'pr_review:1'],
      );
    },
  );

  test(
    'agents with no pipeline table to carry them stop the upgrade',
    () async {
      SchemaFixture.load('workspace_v56').writeTo(
        file.path,
        seed: (db) {
          seed56(db);
          db
            ..execute('PRAGMA foreign_keys = OFF')
            ..execute('DROP TABLE pipeline_run_snapshots')
            ..execute('DROP TABLE pipeline_triggers')
            ..execute('DROP TABLE pipeline_step_runs')
            ..execute('DROP TABLE pipeline_runs')
            ..execute('DROP TABLE pipelines');
        },
      );
      final db = open();
      await expectLater(
        db.customSelect('SELECT 1').get(),
        throwsA(predicate((e) => '$e'.contains('no pipelines table'))),
      );
    },
  );

  test('a 56 file converged outside an upgrade (import) gets the same '
      'backfills', () async {
    SchemaFixture.load('workspace_v56').writeTo(file.path, seed: seed56);
    sqlite3.sqlite3.open(file.path)
      ..execute(
        'PRAGMA user_version = ${WorkspaceDatabase.currentSchemaVersion}',
      )
      ..close();

    final db = open();
    await db.customSelect('SELECT 1').get();
    expect(db.lastConvergeReport, isNull);

    final report = await db.convergeSchema();

    expect(report.droppedRows, {'golden_sessions': 1});
    expect((await db.readAgentPromptsToConvert()).prompts.map((p) => p.id), [
      'a-writer',
    ]);
    // The import reopens the file it adopted, which puts back the triggers.
    await db.close();
    await expectBackfills(open());
  });

  test('keeps the prompts aside until the server discards them', () async {
    SchemaFixture.load('workspace_v56').writeTo(file.path, seed: seed56);

    final db = open();
    await db.customSelect('SELECT 1').get();

    final kept = await db.readAgentPromptsToConvert();
    expect(kept.prompts.map((p) => p.id), ['a-writer']);
    expect(kept.token, await db.storedAgentPromptsToken());
    expect(kept.token, isNotEmpty);
    final writer = kept.prompts.single;
    expect(writer.name, 'Writer');
    expect(writer.title, 'Docs');
    expect(writer.persona, 'Warm and brief.');
    expect(writer.systemPrompt, 'You write the docs.');
    expect(writer.skills, ['docs', 'style']);
    expect(writer.settings, RunSettings(adapterId: 'codex', modelId: 'gpt-5'));
    expect(File('${snapshots.path}/agent_prompts.json').existsSync(), isTrue);

    await db.discardAgentPromptsToConvert(token: kept.token);
    expect((await db.readAgentPromptsToConvert()).prompts, isEmpty);
    expect(await db.storedAgentPromptsToken(), isNull);
    expect(File('${snapshots.path}/agent_prompts.json').existsSync(), isFalse);
  });

  test('the copy taken before the upgrade still holds the agents', () async {
    SchemaFixture.load('workspace_v56').writeTo(file.path, seed: seed56);

    final db = open();
    await db.customSelect('SELECT 1').get();

    final copy = snapshots
        .listSync()
        .whereType<File>()
        .where((f) => f.path.endsWith('.db'))
        .single;
    final raw = sqlite3.sqlite3.open(copy.path);
    addTearDown(raw.close);
    expect(
      raw.select('SELECT id FROM agents ORDER BY id').map((r) => r['id']),
      ['a-bare', 'a-ceo', 'a-writer'],
    );
  });

  test('a second converge (an import after the upgrade) changes '
      'nothing', () async {
    SchemaFixture.load('workspace_v56').writeTo(file.path, seed: seed56);

    final db = open();
    await db.customSelect('SELECT 1').get();
    Future<List<Object?>> state() async => [
      ...await column(
        db,
        'SELECT id || adapter_id || model_id FROM conversations '
        'WHERE adapter_id IS NOT NULL ORDER BY id',
      ),
      ...await column(db, 'SELECT nodes_json FROM pipelines'),
      ...await column(db, 'SELECT state FROM agent_wakes ORDER BY id'),
    ];
    final before = await state();

    final report = await db.convergeSchema();

    expect(report.droppedRows, isEmpty);
    expect(report.droppedTables, isEmpty);
    expect(await state(), before);
  });

  test('a 58 file without the space memory tables converges to the current '
      'schema and keeps its rows', () async {
    SchemaFixture.load('workspace_v56').writeTo(file.path, seed: seed56);
    final first = open();
    await first.customSelect('SELECT 1').get();
    await first.close();

    // What a build of schema 58 left: everything but the space memory, and
    // a JSON Canvas board, which only a file older than 56 loses.
    sqlite3.sqlite3.open(file.path)
      ..execute('DROP TABLE space_memory_attachments')
      ..execute('DROP TABLE space_memories')
      ..execute(
        'INSERT INTO documents (id, workspace_id, kind, title, '
        'created_by_type, created_by_id, updated_by_type, updated_by_id) '
        "VALUES ('board-1', 'ws', 'canvas', 'Board', 'user', 'u1', 'user', "
        "'u1')",
      )
      ..execute('PRAGMA user_version = 58')
      ..close();
    warnings.clear();

    final db = open();
    expect(
      (await row(db, 'PRAGMA user_version'))['user_version'],
      WorkspaceDatabase.currentSchemaVersion,
    );
    expect(WorkspaceDatabase.currentSchemaVersion, greaterThan(58));
    final report = db.lastConvergeReport!;
    expect(report.droppedTables, isEmpty);
    expect(report.droppedRows, isEmpty);
    expect(
      await column(
        db,
        "SELECT name FROM sqlite_master WHERE type = 'table' AND name IN "
        "('space_memories', 'space_memory_attachments') ORDER BY name",
      ),
      ['space_memories', 'space_memory_attachments'],
    );
    expect(await column(db, 'SELECT id FROM documents'), ['board-1']);
    await expectBackfills(db);
  });
}
