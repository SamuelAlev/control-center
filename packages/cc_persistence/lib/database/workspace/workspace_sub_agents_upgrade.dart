part of 'workspace_database.dart';

/// The schema 61 change from agent handles to child conversations, run by
/// [WorkspaceDatabase.prepareForConverge] after every earlier step, before
/// the converger rebuilds the tables to the declared shape.
///
/// One agent runs per conversation now: a sub-agent is a child conversation,
/// a wake and a run name their conversation and a `RunRole`, and the
/// orchestration engine, Plan Studio and its playbooks are gone. In order:
///
/// 1. the runs an orchestration started, and every run of a pipeline step 2
///    deletes, are cancelled (no cap moves: every capped run was an
///    orchestration's own);
/// 2. the pipelines the orchestration engine materialized (a node body
///    `orchestration.*`) and their triggers are deleted; their runs stay as
///    history;
/// 3. an orchestration proposal message becomes a system row that says so,
///    in place, so the parent chain stays whole;
/// 4. a draft plan is superseded;
/// 5. the sub-agent roster is dropped, not converted: a roster agent never
///    had a conversation of its own, and its turns stay in the parent's feed
///    as stored. Its wakes and wake rules are ended, the root's pending wakes
///    it caused (messages, replies, reports) are cancelled, its bus messages
///    go, and a checker wake keeps its role;
/// 6. a checker run keeps its role, and the never-written `advisor` cost
///    role reads as `main`;
/// 7. a pull request reply queued for a run (`pending_pr_replies` keyed by
///    `run_log_id`) is dropped, with a warning naming the count: a reply
///    now waits on a wake, and no wake stands for a run the upgrade ends;
/// 8. the dropped tables go, children before parents;
/// 9. every child's title is keyed again (`title_key`,
///    `AgentBusLimits.titleKey`), roots carry none: a file written by an
///    earlier build of this schema has none or keys of an older rule. Two
///    siblings whose titles become one key keep the older child's title;
///    the newer gets " 2" (" 3", …) on its title and key.
///
/// Every step checks the file first and runs in its own transaction, so a
/// second run (an import after an upgrade) changes nothing and a failed step
/// leaves the ones before it done and itself undone. The copy taken before
/// the upgrade (`pre_upgrade/`) keeps everything removed here.
extension _SubAgentsUpgrade on WorkspaceDatabase {
  /// The node bodies only the orchestration engine wrote.
  static const _orchestrationBodies = [
    'orchestration.markPhase',
    'orchestration.awaitApproval',
    'orchestration.persistDeliverable',
  ];

  /// `agent_wakes.state_reason` of a wake this upgrade cancels.
  static const subAgentsReworkedReason = 'sub_agents_reworked';

  Future<void> _makeSubAgentsConversations() async {
    await transaction(_cancelOrchestrationRuns);
    await transaction(_markOrchestrationProposalsRemoved);
    await transaction(_supersedeDraftPlans);
    await transaction(_dropTheSubAgentRoster);
    await transaction(_keepCheckerRuns);
    await transaction(_dropQueuedPrReplies);
    await _dropRemovedTables();
    await transaction(_keyChildTitles);
  }

  /// Steps 1 and 2: one transaction, so a run is never left running on a
  /// deleted pipeline.
  Future<void> _cancelOrchestrationRuns() async {
    if (!await _hasSchemaObject('pipeline_runs')) {
      return;
    }
    final deletedPipelines = await _hasSchemaObject('pipelines')
        ? (await customSelect(
            'SELECT id FROM pipelines WHERE '
            '${[for (final _ in _orchestrationBodies) "instr(nodes_json, ?) > 0"].join(' OR ')}',
            variables: [
              for (final body in _orchestrationBodies)
                Variable.withString('"$body"'),
            ],
          ).get()).map((r) => r.read<String>('id')).toList()
        : const <String>[];
    final hasOrchestrations =
        await _hasSchemaObject('orchestrations') &&
        await _hasColumn('orchestrations', 'pipeline_run_id');
    if (!hasOrchestrations && deletedPipelines.isEmpty) {
      return;
    }
    final pipelineMarks = List.filled(deletedPipelines.length, '?').join(', ');
    final cancelled = await customUpdate(
      "UPDATE pipeline_runs SET status = 'cancelled', "
      "error_message = 'orchestration removed', "
      "finished_at = CAST(strftime('%s', 'now') AS INTEGER), "
      'state_json = CASE WHEN json_valid(state_json) '
      "THEN json_remove(state_json, '\$.__hold__') ELSE state_json END "
      "WHERE status NOT IN ('completed', 'failed', 'cancelled') AND ("
      '${hasOrchestrations ? 'id IN (SELECT pipeline_run_id FROM orchestrations '
                'WHERE pipeline_run_id IS NOT NULL)' : '0'}'
      '${deletedPipelines.isEmpty ? '' : ' OR pipeline_id IN ($pipelineMarks)'})',
      variables: [for (final id in deletedPipelines) Variable.withString(id)],
      updates: {pipelineRunsTable},
      updateKind: UpdateKind.update,
    );
    if (deletedPipelines.isNotEmpty) {
      if (await _hasSchemaObject('pipeline_triggers')) {
        await customStatement(
          'DELETE FROM pipeline_triggers WHERE pipeline_id IN ($pipelineMarks)',
          deletedPipelines,
        );
      }
      await customStatement(
        'DELETE FROM pipelines WHERE id IN ($pipelineMarks)',
        deletedPipelines,
      );
    }
    if (cancelled > 0 || deletedPipelines.isNotEmpty) {
      onWarn?.call(
        'SchemaConverge',
        '$databaseLabel: cancelled $cancelled orchestration run(s) and '
            'removed ${deletedPipelines.length} orchestration pipeline(s)',
      );
    }
  }

  /// Step 3. Orchestration and hire proposals stay in place as system rows
  /// that say what they were: dropped, they would cut every branch through
  /// them (their children's parent is nulled).
  Future<void> _markOrchestrationProposalsRemoved() async {
    if (!await _hasColumn('conversation_messages', 'message_type')) {
      return;
    }
    for (final (type, kind) in const [
      ('orchestration_proposal', 'orchestration_removed'),
      ('hire_proposal', 'hire_removed'),
    ]) {
      await customStatement(
        "UPDATE conversation_messages SET message_type = 'system', "
        'list_metadata = json_set(CASE WHEN json_valid(list_metadata) '
        "THEN list_metadata ELSE '{}' END, '\$.kind', ?) "
        'WHERE message_type = ?',
        [kind, type],
      );
    }
  }

  /// Step 4.
  Future<void> _supersedeDraftPlans() async {
    if (!await _hasSchemaObject('plan_documents')) {
      return;
    }
    await customStatement(
      "UPDATE plan_documents SET status = 'superseded' WHERE status = 'draft'",
    );
  }

  /// Step 5. Guarded by the handle columns: a file without them has no
  /// roster.
  Future<void> _dropTheSubAgentRoster() async {
    if (await _hasColumn('agent_wakes', 'target_handle')) {
      if (!await _hasColumn('agent_wakes', 'run_role')) {
        await customStatement(
          "ALTER TABLE agent_wakes ADD COLUMN run_role TEXT NOT NULL DEFAULT 'agent'",
        );
      }
      await customStatement(
        "UPDATE agent_wakes SET run_role = 'checker' "
        "WHERE target_handle = 'checker'",
      );
      final cancelled = await customUpdate(
        "UPDATE agent_wakes SET state = 'cancelled', state_reason = ?, "
        "settled_at = CAST(strftime('%s', 'now') AS INTEGER) "
        "WHERE state IN ('pending', 'held', 'claimed') AND ("
        "target_handle NOT IN ('main', 'checker') "
        "OR reason IN ('peer_message', 'peer_reply', 'child_completed'))",
        variables: [Variable.withString(subAgentsReworkedReason)],
        updates: {agentWakesTable},
        updateKind: UpdateKind.update,
      );
      // A chain named handles; no conversation id can be read from one.
      await customStatement("UPDATE agent_wakes SET chain = '[]'");
      if (cancelled > 0) {
        onWarn?.call(
          'SchemaConverge',
          '$databaseLabel: cancelled $cancelled pending sub-agent wake(s) '
              '(sub-agents are child conversations now)',
        );
      }
    }
    if (await _hasColumn('wake_rules', 'target_handle')) {
      await customStatement(
        "UPDATE wake_rules SET status = 'ended', end_reason = 'cancelled', "
        "updated_at = CAST(strftime('%s', 'now') AS INTEGER) "
        "WHERE target_handle <> 'main' AND status <> 'ended'",
      );
    }
    if (await _hasColumn('agent_messages', 'from_handle')) {
      // Handle pairs cannot be expressed as conversation pairs.
      await customStatement('DROP TABLE agent_messages');
    }
  }

  /// Step 6.
  Future<void> _keepCheckerRuns() async {
    if (!await _hasColumn('agent_run_logs', 'handle')) {
      return;
    }
    if (!await _hasColumn('agent_run_logs', 'run_role')) {
      await customStatement(
        "ALTER TABLE agent_run_logs ADD COLUMN run_role TEXT NOT NULL DEFAULT 'agent'",
      );
    }
    await customStatement(
      "UPDATE agent_run_logs SET run_role = 'checker' WHERE handle = 'checker'",
    );
    await customStatement(
      "UPDATE agent_run_logs SET agent_role = 'main' "
      "WHERE agent_role = 'advisor'",
    );
  }

  /// Step 7.
  Future<void> _dropQueuedPrReplies() async {
    if (!await _hasColumn('pending_pr_replies', 'run_log_id')) {
      return;
    }
    final dropped = await customSelect(
      'SELECT count(*) AS n FROM pending_pr_replies',
    ).getSingle();
    await customStatement('DELETE FROM pending_pr_replies');
    final n = dropped.read<int>('n');
    if (n > 0) {
      onWarn?.call(
        'SchemaConverge',
        '$databaseLabel: dropped $n queued pull request repl'
            '${n == 1 ? 'y' : 'ies'} of runs the upgrade ended',
      );
    }
  }

  /// Step 8. Children before parents, so no drop trips a foreign key.
  Future<void> _dropRemovedTables() async {
    for (final table in const [
      'plan_divergences',
      'orchestration_revisions',
      'orchestrations',
      'playbooks',
      'conversation_agents',
    ]) {
      if (await _hasSchemaObject(table)) {
        await transaction(() => customStatement('DROP TABLE $table'));
      }
    }
  }

  /// Step 9.
  Future<void> _keyChildTitles() async {
    if (!await _hasColumn('conversations', 'parent_conversation_id')) {
      return;
    }
    if (!await _hasColumn('conversations', 'title_key')) {
      await customStatement(
        'ALTER TABLE conversations ADD COLUMN title_key TEXT',
      );
    }
    await customStatement(
      'UPDATE conversations SET title_key = NULL '
      'WHERE parent_conversation_id IS NULL AND title_key IS NOT NULL',
    );
    // Each child's id first, so no update below meets a key another child
    // still holds under the unique index of a file that has one.
    await customStatement(
      'UPDATE conversations SET title_key = id '
      'WHERE parent_conversation_id IS NOT NULL',
    );
    final children = await customSelect(
      'SELECT id, parent_conversation_id AS parent, title '
      'FROM conversations WHERE parent_conversation_id IS NOT NULL '
      'ORDER BY parent_conversation_id, created_at, id',
    ).get();
    final taken = <String, Set<String>>{};
    for (final row in children) {
      final keys = taken.putIfAbsent(row.read<String>('parent'), () => {});
      var title = row.read<String>('title');
      var key = AgentBusLimits.titleKey(title);
      if (key.isEmpty) {
        title = 'Child conversation';
        key = AgentBusLimits.titleKey(title);
      }
      final base = title;
      for (var n = 2; !keys.add(key); n++) {
        title = '$base $n';
        key = AgentBusLimits.titleKey(title);
      }
      await customStatement(
        'UPDATE conversations SET title = ?, title_key = ? WHERE id = ?',
        [title, key, row.read<String>('id')],
      );
    }
  }
}
