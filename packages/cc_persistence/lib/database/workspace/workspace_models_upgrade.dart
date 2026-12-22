part of 'workspace_database.dart';

/// The schema 57 move from agent records to run settings, run by
/// [WorkspaceDatabase.prepareForConverge] before the converger drops the
/// `agents` table and every column that named an agent.
///
/// Runs while the old columns still exist, in this order:
///
/// 1. each conversation gets the model of the agent that answered in it
///    (the agent named by `created_by_principal_id`, else the space's first
///    agent participant);
/// 2. the workspace default (`default_run_settings`) comes from the `ceo`
///    agent, else the first agent with a model;
/// 3. a pipeline node's `agentId` becomes an inline `agent` block, and a
///    built-in pipeline whose agents ran on other models than the workspace
///    default is kept as a workspace copy with those models (the server
///    puts the built-in back to its seed, which names no model);
/// 4. the agents' prompts are kept aside for the server, which turns them
///    into workspace skills ([WorkspaceDatabase.readAgentPromptsToConvert]);
/// 5. checkers, goal checkers, evals, tickets, autonomy dials, the code mode
///    store and pending wakes are keyed by what replaces the agent;
/// 6. agent, team, agent role and memory domain grants, agent-scoped action
///    policies and agent and team budgets go; agent-scoped improvement
///    proposals become workspace-scoped.
///
/// No `agents` row is ever deleted here: the foreign keys would cascade into
/// the rows being kept. Every step checks the file first, so a second run
/// (an import after an upgrade) changes nothing. A step whose guard is a
/// column it adds adds and fills that column in one transaction, so a crash
/// part way leaves the step undone and the next open runs it whole.
extension _ModelsUpgrade on WorkspaceDatabase {
  /// The name of the file, in [WorkspaceDatabase.upgradeSnapshotDirectory],
  /// that holds the agents' prompts until the server has converted them.
  static const agentPromptsFileName = 'agent_prompts.json';

  Future<void> _replaceAgentsWithRunSettings() async {
    if (await _hasSchemaObject('agents')) {
      final agents = await _readAgentsForUpgrade();
      await _giveConversationsTheirResponderSettings(agents);
      await _setWorkspaceDefaultFromAgents(agents);
      final pipelines = await _pipelineNames();
      await _inlinePipelineAgents(agents, pipelines);
      await _keepBuiltInModelsInCopies(pipelines);
      await _keepAgentPromptsAside(agents);
      await _keyCheckersByModel(agents);
      await _keyEvalsByModel(agents);
    }
    await _keyTicketsByPerson();
    await _collapseAutonomyPerSpace();
    await _keyCodeModeStoreByConversation();
    await _settleWakesOfRemovedAgents();
    await _removeAgentGrantsAndScopes();
  }

  Future<Map<String, _UpgradedAgent>> _readAgentsForUpgrade() async {
    final rows = await customSelect(
      'SELECT id, name, title, persona, system_prompt, skills, adapter_id, '
      'model_id, effort, ${await _hasColumn('agents', 'role') ? 'role' : 'NULL AS role'}, '
      'created_at FROM agents ORDER BY created_at, id',
    ).get();
    return {
      for (final row in rows)
        row.read<String>('id'): _UpgradedAgent(
          id: row.read<String>('id'),
          name: row.read<String>('name'),
          title: row.readNullable<String>('title'),
          persona: row.readNullable<String>('persona'),
          systemPrompt: row.readNullable<String>('system_prompt'),
          skills: [
            for (final ref in (row.readNullable<String>('skills') ?? '').split(
              ',',
            ))
              if (ref.trim().isNotEmpty) ref.trim(),
          ],
          settings: RunSettings.tryOf(
            adapterId: row.readNullable<String>('adapter_id'),
            modelId: row.readNullable<String>('model_id'),
            effort: _nonBlank(row.readNullable<String>('effort')),
          ),
          role: row.readNullable<String>('role'),
          createdAtSeconds: row.readNullable<int>('created_at'),
        ),
    };
  }

  static String? _nonBlank(String? value) =>
      value == null || value.trim().isEmpty ? null : value;

  /// Step 1: the run settings of every conversation, from its responder.
  Future<void> _giveConversationsTheirResponderSettings(
    Map<String, _UpgradedAgent> agents,
  ) async {
    if (!await _hasSchemaObject('conversations') ||
        await _hasColumn('conversations', 'adapter_id')) {
      return;
    }
    await transaction(() async {
      for (final column in [
        'adapter_id',
        'model_id',
        'effort',
        'instructions',
        'skills_json',
      ]) {
        await customStatement(
          'ALTER TABLE conversations ADD COLUMN $column TEXT',
        );
      }
      await _fillConversationSettings(agents);
    });
  }

  /// Fills the run settings columns of every conversation (see step 1).
  Future<void> _fillConversationSettings(
    Map<String, _UpgradedAgent> agents,
  ) async {
    final hasTuples = await _hasSchemaObject('rebac_tuples');
    final rows = await customSelect(
      'SELECT c.id AS id, c.created_by_principal_id AS owner, '
      '${hasTuples ? "(SELECT r.subject_id FROM rebac_tuples r "
                "WHERE r.object_type = 'space' AND r.object_id = c.space_id "
                "AND r.subject_type = 'agent' "
                'ORDER BY r.created_at, r.subject_id LIMIT 1)' : 'NULL'} '
      'AS participant FROM conversations c',
    ).get();
    for (final row in rows) {
      final owner = row.readNullable<String>('owner');
      final ownerId = owner != null && owner.startsWith('agent:')
          ? owner.substring('agent:'.length)
          : owner;
      final responder =
          agents[ownerId] ?? agents[row.readNullable<String>('participant')];
      final settings = responder?.settings;
      if (settings == null) {
        continue;
      }
      await customStatement(
        'UPDATE conversations SET adapter_id = ?, model_id = ?, effort = ? '
        'WHERE id = ?',
        [
          settings.adapterId,
          settings.modelId,
          settings.effort,
          row.read<String>('id'),
        ],
      );
    }
  }

  /// Step 2: the workspace default, unless the workspace already has one.
  Future<void> _setWorkspaceDefaultFromAgents(
    Map<String, _UpgradedAgent> agents,
  ) async {
    if (!await _hasSchemaObject('workspace_settings')) {
      return;
    }
    final existing = await customSelect(
      'SELECT 1 FROM workspace_settings WHERE key = ?',
      variables: [Variable.withString(defaultRunSettingsSettingKey)],
    ).get();
    if (existing.isNotEmpty) {
      return;
    }
    final withModel = [
      for (final agent in agents.values)
        if (agent.settings != null) agent,
    ];
    final chosen =
        withModel.where((a) => a.isCeo).firstOrNull ?? withModel.firstOrNull;
    final settings = chosen?.settings;
    if (settings == null) {
      return;
    }
    await customStatement(
      'INSERT INTO workspace_settings (workspace_id, key, value) '
      'VALUES (?, ?, ?)',
      [
        workspaceId,
        defaultRunSettingsSettingKey,
        encodeRunSettingsSetting(settings),
      ],
    );
  }

  /// The names the file gives the pipeline tables and columns this upgrade
  /// writes: schema 55 renamed them ([_PipelineRename]), which
  /// [WorkspaceDatabase.prepareForConverge] runs first, and either name is
  /// read so the order alone decides nothing.
  ///
  /// Throws [StateError] when the file holds agents and a pipeline table
  /// under neither name, or a pipeline table without the columns the
  /// upgrade rewrites: the steps would otherwise find nothing to convert
  /// and the converger would drop the agents the pipelines name.
  Future<_PipelineNames> _pipelineNames() async {
    final table = await _hasSchemaObject('pipelines')
        ? 'pipelines'
        : await _hasSchemaObject('pipeline_templates')
        ? 'pipeline_templates'
        : null;
    if (table == null) {
      throw StateError(
        '$databaseLabel: the agents cannot be moved into the pipelines: '
        'the file has no pipelines table',
      );
    }
    for (final column in const ['nodes_json', 'is_built_in', 'is_enabled']) {
      if (!await _hasColumn(table, column)) {
        throw StateError(
          '$databaseLabel: the agents cannot be moved into the pipelines: '
          '$table has no $column',
        );
      }
    }
    String? snapshotColumn;
    if (await _hasSchemaObject('pipeline_run_snapshots')) {
      snapshotColumn =
          await _hasColumn('pipeline_run_snapshots', 'pipeline_snapshot_json')
          ? 'pipeline_snapshot_json'
          : await _hasColumn('pipeline_run_snapshots', 'template_snapshot_json')
          ? 'template_snapshot_json'
          : throw StateError(
              '$databaseLabel: the agents cannot be moved into the pinned '
              'pipeline runs: pipeline_run_snapshots has no definition column',
            );
    }
    String? triggerColumn;
    if (await _hasSchemaObject('pipeline_triggers')) {
      triggerColumn = await _hasColumn('pipeline_triggers', 'pipeline_id')
          ? 'pipeline_id'
          : await _hasColumn('pipeline_triggers', 'template_id')
          ? 'template_id'
          : throw StateError(
              '$databaseLabel: the built-in pipelines cannot hand over their '
              'triggers: pipeline_triggers names no pipeline',
            );
    }
    return (
      table: table,
      snapshotColumn: snapshotColumn,
      triggerColumn: triggerColumn,
    );
  }

  /// Step 3: every pipeline node, and every pinned definition of a run, that
  /// names an agent carries the agent inline instead.
  Future<void> _inlinePipelineAgents(
    Map<String, _UpgradedAgent> agents,
    _PipelineNames names,
  ) async {
    Object? rewriteNodes(Object? nodes) => nodes is List
        ? [for (final node in nodes) _inlineNodeAgent(node, agents)]
        : nodes;
    final snapshotColumn = names.snapshotColumn;
    for (final marker in const ['"agentId"', '"teamId"', '"dispatchMode"']) {
      await _rewriteStoredJson(
        table: names.table,
        column: 'nodes_json',
        containing: marker,
        rewrite: rewriteNodes,
      );
      if (snapshotColumn != null) {
        await _rewriteStoredJson(
          table: 'pipeline_run_snapshots',
          column: snapshotColumn,
          containing: marker,
          rewrite: (snapshot) => snapshot is Map
              ? <String, Object?>{
                  for (final MapEntry(:key, :value) in snapshot.entries)
                    key as String: key == 'steps' ? rewriteNodes(value) : value,
                }
              : snapshot,
        );
      }
    }
  }

  static Object? _inlineNodeAgent(
    Object? node,
    Map<String, _UpgradedAgent> agents,
  ) {
    if (node is! Map) {
      return node;
    }
    final config = node['config'];
    if (config is! Map) {
      return node;
    }
    final agent = agents[config['agentId']];
    final rewritten = <String, Object?>{
      for (final MapEntry(:key, :value) in config.entries)
        if (key != 'agentId' && key != 'teamId' && key != 'dispatchMode')
          key as String: value,
    };
    if (agent != null && rewritten['agent'] == null) {
      final settings = agent.settings;
      rewritten['agent'] = PipelineAgentSpec(
        prompt: agent.prompt,
        skills: agent.skills.isEmpty ? null : agent.skills,
        adapterId: settings?.adapterId,
        modelId: settings?.modelId,
        effort: settings?.effort,
        label: agent.name,
      ).toJson();
    }
    return <String, Object?>{
      for (final MapEntry(:key, :value) in node.entries)
        key as String: key == 'config' ? rewritten : value,
    };
  }

  /// The id of the workspace copy that keeps built-in [pipelineId]'s models.
  static String ownModelsCopyIdOf(String pipelineId) =>
      '$pipelineId-own-models';

  /// The seeder's ledger of built-in triggers it created
  /// (`WorkspaceSeeder.seededTriggersSettingKey`): a key there with no row
  /// comes back switched off.
  static const _seededTriggersKey = 'pipelines.seeded_builtin_triggers';

  /// Step 3, for built-ins: each built-in pipeline whose inlined agents name
  /// a model other than the workspace default gets a workspace copy
  /// ([ownModelsCopyIdOf], named after it with "(own models)") holding
  /// those nodes.
  ///
  /// A built-in that can be switched off hands the copy its place: the copy
  /// takes its on/off state and its triggers, the built-in is switched off,
  /// and the seeder's ledger records the moved triggers so they come back on
  /// the built-in switched off. An always-on built-in stays as it is; its
  /// copy starts switched off, with copies of its triggers switched off.
  /// Each built-in is one transaction, and a copy already there is left
  /// alone.
  Future<void> _keepBuiltInModelsInCopies(_PipelineNames names) async {
    if (!await _hasSchemaObject('workspace_settings')) {
      return;
    }
    final table = names.table;
    final triggerColumn = names.triggerColumn;
    final defaults = await customSelect(
      'SELECT value FROM workspace_settings WHERE key = ?',
      variables: [Variable.withString(defaultRunSettingsSettingKey)],
    ).get();
    final fallback = defaults.isEmpty
        ? null
        : decodeRunSettingsSetting(defaults.first.read<String>('value'));
    final builtIns = await customSelect(
      'SELECT id, name, nodes_json, is_enabled FROM $table '
      'WHERE is_built_in = 1 ORDER BY id',
    ).get();
    for (final row in builtIns) {
      final id = row.read<String>('id');
      if (!_namesOtherModel(row.read<String>('nodes_json'), fallback)) {
        continue;
      }
      final copyId = ownModelsCopyIdOf(id);
      final existing = await customSelect(
        'SELECT 1 FROM $table WHERE id = ?',
        variables: [Variable.withString(copyId)],
      ).get();
      if (existing.isNotEmpty) {
        continue;
      }
      final alwaysOn = kAlwaysOnPipelineIds.contains(id);
      await transaction(() async {
        await customStatement(
          'INSERT INTO $table (id, workspace_id, name, description, '
          'nodes_json, edges_json, inputs_json, is_enabled, is_built_in, '
          'max_parallel_runs) SELECT ?, workspace_id, ?, description, '
          'nodes_json, edges_json, inputs_json, ?, 0, max_parallel_runs '
          'FROM $table WHERE id = ?',
          [
            copyId,
            '${row.read<String>('name')} (own models)',
            if (alwaysOn) 0 else row.read<int>('is_enabled'),
            id,
          ],
        );
        if (triggerColumn == null) {
          if (!alwaysOn) {
            await customStatement(
              'UPDATE $table SET is_enabled = 0 WHERE id = ?',
              [id],
            );
          }
          return;
        }
        if (alwaysOn) {
          await _copyTriggersSwitchedOff(
            from: id,
            to: copyId,
            column: triggerColumn,
          );
          return;
        }
        final moved = [
          for (final trigger in await customSelect(
            'SELECT event_type FROM pipeline_triggers '
            'WHERE $triggerColumn = ?',
            variables: [Variable.withString(id)],
          ).get())
            '$id|${trigger.read<String>('event_type')}',
        ];
        await customStatement(
          'UPDATE pipeline_triggers SET $triggerColumn = ? '
          'WHERE $triggerColumn = ?',
          [copyId, id],
        );
        await customStatement('UPDATE $table SET is_enabled = 0 WHERE id = ?', [
          id,
        ]);
        await _addToSeededLedger(moved);
      });
      onWarn?.call(
        'SchemaConverge',
        '$databaseLabel: built-in pipeline $id ran on its agents\' models; '
            'they are kept in the workspace copy $copyId'
            '${alwaysOn ? ' (switched off: $id is always on)' : ''}',
      );
    }
  }

  /// Whether [nodesJson] has a node whose inline agent names a model other
  /// than [fallback] (any model, with no fallback).
  static bool _namesOtherModel(String nodesJson, RunSettings? fallback) {
    final Object? nodes;
    try {
      nodes = jsonDecode(nodesJson);
    } on FormatException {
      return false;
    }
    if (nodes is! List) {
      return false;
    }
    for (final node in nodes) {
      final agent = node is Map && node['config'] is Map
          ? (node['config'] as Map)['agent']
          : null;
      if (agent is! Map) {
        continue;
      }
      final spec = PipelineAgentSpec.fromJson(agent.cast<String, dynamic>());
      final settings = RunSettings.tryOf(
        adapterId: spec.adapterId,
        modelId: spec.modelId,
        effort: spec.effort,
      );
      if (settings != null && settings != fallback) {
        return true;
      }
    }
    return false;
  }

  /// Copies [from]'s triggers onto [to], switched off, with new ids and no
  /// webhook token (a token belongs to one trigger).
  Future<void> _copyTriggersSwitchedOff({
    required String from,
    required String to,
    required String column,
  }) async {
    await customStatement(
      'INSERT INTO pipeline_triggers (id, event_type, $column, '
      'workspace_id, enabled, cron_expression, timezone, event_filters_json, '
      'match_json, catch_up_policy) SELECT ? || id, event_type, ?, '
      'workspace_id, 0, cron_expression, timezone, event_filters_json, '
      'match_json, catch_up_policy FROM pipeline_triggers '
      'WHERE $column = ?',
      ['$to:', to, from],
    );
  }

  /// Adds [keys] to the seeder's ledger of built-in triggers.
  Future<void> _addToSeededLedger(List<String> keys) async {
    if (keys.isEmpty) {
      return;
    }
    final rows = await customSelect(
      'SELECT value FROM workspace_settings WHERE key = ?',
      variables: [Variable.withString(_seededTriggersKey)],
    ).get();
    final ledger = <String>{};
    if (rows.isNotEmpty) {
      try {
        final decoded = jsonDecode(rows.first.read<String>('value'));
        if (decoded is List) {
          ledger.addAll(decoded.whereType<String>());
        }
      } on FormatException {
        // An unreadable ledger is replaced by the moved keys.
      }
    }
    ledger.addAll(keys);
    await customStatement(
      'INSERT INTO workspace_settings (workspace_id, key, value) '
      'VALUES (?, ?, ?) ON CONFLICT (key, workspace_id) '
      'DO UPDATE SET value = excluded.value',
      [workspaceId, _seededTriggersKey, jsonEncode(ledger.toList()..sort())],
    );
  }

  /// Step 4: the agents whose prompt text would otherwise be lost.
  Future<void> _keepAgentPromptsAside(
    Map<String, _UpgradedAgent> agents,
  ) async {
    final kept = [
      for (final agent in agents.values)
        if (agent.prompt != null)
          AgentPromptToConvert(
            id: agent.id,
            name: agent.name,
            title: _nonBlank(agent.title),
            persona: _nonBlank(agent.persona),
            systemPrompt: _nonBlank(agent.systemPrompt),
            skills: agent.skills,
            settings: agent.settings,
            createdAt: agent.createdAtSeconds == null
                ? null
                : DateTime.fromMillisecondsSinceEpoch(
                    agent.createdAtSeconds! * 1000,
                    isUtc: true,
                  ),
          ),
    ];
    if (kept.isEmpty) {
      return;
    }
    // Merged with what an earlier, interrupted run kept, under its token.
    final earlier = await readAgentPromptsToConvert();
    final byId = {
      for (final prompt in earlier.prompts) prompt.id: prompt,
      for (final prompt in kept) prompt.id: prompt,
    };
    final token = earlier.prompts.isEmpty
        ? WorkspaceDatabase.newAgentPromptsToken()
        : earlier.token;
    // The token first: a file written by a run whose step then rolls back
    // names a token this file does not store, and is dropped as stray.
    await storeAgentPromptsToken(token);
    await _writeAgentPrompts(byId.values.toList(), token);
  }

  /// Step 5: the checkers and goal checkers carry the checker's model.
  Future<void> _keyCheckersByModel(Map<String, _UpgradedAgent> agents) async {
    if (await _hasColumn('space_checkers', 'agent_id') &&
        !await _hasColumn('space_checkers', 'adapter_id')) {
      final removed = await transaction(() => _keySpaceCheckersByModel(agents));
      for (final spaceId in removed) {
        onWarn?.call(
          'SchemaConverge',
          '$databaseLabel: the checker of space $spaceId ran on an agent with '
              'no model; it is removed, and the space checks on the '
              "conversation's model",
        );
      }
    }
    if (await _hasColumn('agent_goal_runs', 'checker_agent_id') &&
        !await _hasColumn('agent_goal_runs', 'checker_adapter_id')) {
      await transaction(() => _keyGoalCheckersByModel(agents));
    }
    // The verdict names the reviewer by its model instead of by its agent.
    if (await _hasColumn('agent_goal_runs', 'verification')) {
      await _rewriteStoredJson(
        table: 'agent_goal_runs',
        column: 'verification',
        containing: '"reviewerAgentId"',
        rewrite: (verification) {
          if (verification is! Map) {
            return verification;
          }
          final reviewer = agents[verification['reviewerAgentId']]?.settings
              ?.toJson();
          return <String, Object?>{
            for (final MapEntry(:key, :value) in verification.entries)
              if (key != 'reviewerAgentId') key as String: value,
            if (reviewer != null && verification['reviewer'] == null)
              'reviewer': reviewer,
          };
        },
      );
    }
  }

  /// Adds the model columns to the checkers and fills them; a checker
  /// whose agent had no model is removed.
  /// Returns the spaces whose checker had no model and was removed.
  Future<List<String>> _keySpaceCheckersByModel(
    Map<String, _UpgradedAgent> agents,
  ) async {
    final removed = <String>[];
    for (final column in ['adapter_id', 'model_id', 'effort']) {
      await customStatement(
        'ALTER TABLE space_checkers ADD COLUMN $column TEXT',
      );
    }
    final rows = await customSelect(
      'SELECT space_id, agent_id FROM space_checkers',
    ).get();
    for (final row in rows) {
      final settings = agents[row.read<String>('agent_id')]?.settings;
      if (settings == null) {
        // A checker without a model has nothing to run on.
        await customStatement('DELETE FROM space_checkers WHERE space_id = ?', [
          row.read<String>('space_id'),
        ]);
        removed.add(row.read<String>('space_id'));
        continue;
      }
      await customStatement(
        'UPDATE space_checkers SET adapter_id = ?, model_id = ?, effort = ? '
        'WHERE space_id = ?',
        [
          settings.adapterId,
          settings.modelId,
          settings.effort,
          row.read<String>('space_id'),
        ],
      );
    }
    return removed;
  }

  /// Adds the checker model columns to the goals and fills them.
  Future<void> _keyGoalCheckersByModel(
    Map<String, _UpgradedAgent> agents,
  ) async {
    for (final column in [
      'checker_adapter_id',
      'checker_model_id',
      'checker_effort',
    ]) {
      await customStatement(
        'ALTER TABLE agent_goal_runs ADD COLUMN $column TEXT',
      );
    }
    final rows = await customSelect(
      'SELECT id, checker_agent_id FROM agent_goal_runs '
      'WHERE checker_agent_id IS NOT NULL',
    ).get();
    for (final row in rows) {
      final settings = agents[row.read<String>('checker_agent_id')]?.settings;
      if (settings == null) {
        continue;
      }
      await customStatement(
        'UPDATE agent_goal_runs SET checker_adapter_id = ?, '
        'checker_model_id = ?, checker_effort = ? WHERE id = ?',
        [
          settings.adapterId,
          settings.modelId,
          settings.effort,
          row.read<String>('id'),
        ],
      );
    }
  }

  /// Step 5: golden sessions are kept for the model their agent ran on.
  Future<void> _keyEvalsByModel(Map<String, _UpgradedAgent> agents) async {
    if (!await _hasColumn('golden_sessions', 'agent_id') ||
        await _hasColumn('golden_sessions', 'adapter_id')) {
      return;
    }
    await transaction(() async {
      for (final column in ['adapter_id', 'model_id']) {
        await customStatement(
          'ALTER TABLE golden_sessions ADD COLUMN $column TEXT',
        );
      }
      final rows = await customSelect(
        'SELECT id, agent_id FROM golden_sessions',
      ).get();
      for (final row in rows) {
        final settings = agents[row.read<String>('agent_id')]?.settings;
        if (settings == null) {
          continue;
        }
        await customStatement(
          'UPDATE golden_sessions SET adapter_id = ?, model_id = ? '
          'WHERE id = ?',
          [settings.adapterId, settings.modelId, row.read<String>('id')],
        );
      }
    });
  }

  /// Step 5: a ticket is assigned to a person only.
  Future<void> _keyTicketsByPerson() async {
    if (!await _hasColumn('tickets', 'assigned_agent_id') ||
        await _hasColumn('tickets', 'assigned_user_id')) {
      return;
    }
    final byType = await _hasColumn('tickets', 'assignee_type');
    await transaction(() async {
      await customStatement(
        'ALTER TABLE tickets ADD COLUMN assigned_user_id TEXT',
      );
      if (byType) {
        await customStatement(
          'UPDATE tickets SET assigned_user_id = assigned_agent_id '
          "WHERE assignee_type = 'user'",
        );
      }
    });
  }

  /// Step 5: one autonomy dial per space, the least autonomous of the dials
  /// of every agent that could run in it. An agent seated in the space
  /// without a dial ran at the default (`actWithApproval`), and so did the
  /// responder of a space with no agent seated: either caps an `actFreely`
  /// dial at the default before the dials collapse.
  Future<void> _collapseAutonomyPerSpace() async {
    if (!await _hasColumn('space_autonomy', 'agent_id')) {
      return;
    }
    if (await _hasSchemaObject('rebac_tuples')) {
      const seats =
          'SELECT 1 FROM rebac_tuples seat '
          "WHERE seat.object_type = 'space' "
          'AND seat.object_id = space_autonomy.space_id '
          "AND seat.subject_type = 'agent'";
      await customStatement(
        "UPDATE space_autonomy SET autonomy_level = 'actWithApproval' "
        "WHERE autonomy_level = 'actFreely' AND (NOT EXISTS ($seats) "
        'OR EXISTS ($seats AND NOT EXISTS (SELECT 1 FROM space_autonomy dial '
        'WHERE dial.space_id = seat.object_id '
        'AND dial.agent_id = seat.subject_id)))',
      );
    } else {
      await customStatement(
        "UPDATE space_autonomy SET autonomy_level = 'actWithApproval' "
        "WHERE autonomy_level = 'actFreely'",
      );
    }
    const rank =
        "CASE autonomy_level WHEN 'proposeOnly' THEN 0 "
        "WHEN 'actWithApproval' THEN 1 ELSE 2 END";
    await customStatement(
      'DELETE FROM space_autonomy WHERE EXISTS ('
      'SELECT 1 FROM space_autonomy other '
      'WHERE other.space_id = space_autonomy.space_id '
      'AND other.rowid <> space_autonomy.rowid '
      'AND (${rank.replaceAll('autonomy_level', 'other.autonomy_level')} '
      '< ${rank.replaceAll('autonomy_level', 'space_autonomy.autonomy_level')} '
      'OR (${rank.replaceAll('autonomy_level', 'other.autonomy_level')} '
      '= ${rank.replaceAll('autonomy_level', 'space_autonomy.autonomy_level')} '
      'AND other.id < space_autonomy.id)))',
    );
  }

  /// Step 5: a conversation's code mode store keeps the newest value of
  /// each key its agents wrote.
  Future<void> _keyCodeModeStoreByConversation() async {
    if (!await _hasColumn('code_mode_store', 'agent_id')) {
      return;
    }
    await customStatement(
      'DELETE FROM code_mode_store WHERE EXISTS ('
      'SELECT 1 FROM code_mode_store newer '
      'WHERE newer.conversation_id = code_mode_store.conversation_id '
      'AND newer.key = code_mode_store.key '
      'AND (newer.updated_at > code_mode_store.updated_at '
      'OR (newer.updated_at = code_mode_store.updated_at '
      'AND newer.rowid > code_mode_store.rowid)))',
    );
  }

  /// Step 5: every wake wakes its conversation's agent (schema 61's
  /// `run_role` default). A wake still to deliver an agent-to-agent message
  /// points at a request that no longer exists, so it is cancelled, and
  /// the agent ids of a chain name no conversation.
  Future<void> _settleWakesOfRemovedAgents() async {
    if (!await _hasColumn('agent_wakes', 'agent_id')) {
      return;
    }
    final cancelled = await customUpdate(
      "UPDATE agent_wakes SET state = 'cancelled', "
      "state_reason = 'agents_removed', "
      "settled_at = CAST(strftime('%s', 'now') AS INTEGER) "
      "WHERE state IN ('pending', 'held', 'claimed') "
      "AND reason IN ('peer_message', 'peer_reply')",
      updates: {agentWakesTable},
      updateKind: UpdateKind.update,
    );
    await customStatement("UPDATE agent_wakes SET chain = '[]'");
    if (cancelled > 0) {
      onWarn?.call(
        'SchemaConverge',
        '$databaseLabel: cancelled $cancelled pending agent-to-agent wakes '
            '(agents are replaced by models)',
      );
    }
  }

  /// Step 6: what granted to or scoped by an agent, a team, an agent role or
  /// a memory domain, and the goal levels that named teams and agents.
  Future<void> _removeAgentGrantsAndScopes() async {
    if (await _hasSchemaObject('rebac_tuples')) {
      await customStatement(
        'DELETE FROM rebac_tuples '
        "WHERE object_type IN ('agent', 'team', 'agent_role', 'memory_domain') "
        "OR subject_type IN ('agent', 'team', 'agent_role', 'memory_domain')",
      );
    }
    if (await _hasSchemaObject('action_policies')) {
      await customStatement(
        "DELETE FROM action_policies WHERE scope_type = 'agent'",
      );
    }
    for (final table in const ['budget_policy', 'budget_incidents']) {
      if (!await _hasColumn(table, 'scope_type')) {
        continue;
      }
      // The company budget was the workspace's under another name.
      await customStatement(
        "UPDATE OR IGNORE $table SET scope_type = 'workspace', scope_id = ? "
        "WHERE scope_type = 'company'",
        [workspaceId],
      );
      await customStatement(
        "DELETE FROM $table WHERE scope_type <> 'workspace'",
      );
    }
    if (await _hasColumn('goals', 'level')) {
      // The old check does not know `objective` yet; the converger rebuilds
      // the table with the new one and copies the rows through it.
      await customStatement('PRAGMA ignore_check_constraints = ON');
      try {
        await customStatement(
          "UPDATE goals SET level = 'objective' "
          "WHERE level IN ('team', 'agent')",
        );
      } finally {
        await customStatement('PRAGMA ignore_check_constraints = OFF');
      }
    }
    // A proposal scoped to one agent now applies to the workspace; agent
    // notes have no replacement and fall to the kind check.
    if (await _hasColumn('improvement_proposals', 'scope')) {
      await customStatement(
        "UPDATE improvement_proposals SET scope = 'workspace', "
        "scope_ref_id = NULL WHERE scope = 'agent' AND kind <> 'agent_note'",
      );
    }
  }

  Future<void> _writeAgentPrompts(
    List<AgentPromptToConvert> prompts,
    String token,
  ) async {
    final directory = upgradeSnapshotDirectory;
    if (directory == null) {
      _agentPromptsInMemory = (
        token: token,
        prompts: List.unmodifiable(prompts),
      );
      return;
    }
    await WorkspaceDatabase.writeAgentPromptsFile(
      directory,
      prompts,
      token: token,
    );
  }
}

/// What the upgrade reads of one agent row.
final class _UpgradedAgent {
  const _UpgradedAgent({
    required this.id,
    required this.name,
    required this.title,
    required this.persona,
    required this.systemPrompt,
    required this.skills,
    required this.settings,
    required this.role,
    required this.createdAtSeconds,
  });

  final String id;
  final String name;
  final String? title;
  final String? persona;
  final String? systemPrompt;
  final List<String> skills;
  final RunSettings? settings;
  final String? role;
  final int? createdAtSeconds;

  bool get isCeo => role == 'ceo' || name.trim().toLowerCase() == 'ceo';

  /// The system prompt, then the persona; null when both are blank.
  String? get prompt {
    final parts = [
      for (final part in [systemPrompt, persona])
        if (part != null && part.trim().isNotEmpty) part.trim(),
    ];
    return parts.isEmpty ? null : parts.join('\n\n');
  }
}

/// The pipeline table, and the columns of the pinned run definitions and of
/// the triggers that name a pipeline, as one file calls them (null: the
/// file has no such table).
typedef _PipelineNames = ({
  String table,
  String? snapshotColumn,
  String? triggerColumn,
});
