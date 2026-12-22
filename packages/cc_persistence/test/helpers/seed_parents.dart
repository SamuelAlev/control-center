import 'package:cc_persistence/cc_persistence.dart';

// Parent rows for tests of the run, ticket, pipeline and governance tables,
// whose foreign keys are enforced.
//
// Each helper inserts the smallest valid row with `INSERT OR IGNORE`, so a
// test can seed a parent it may already have created. The rows carry the
// database's own workspace id.

/// Seeds space [id].
Future<void> seedSpace(WorkspaceDatabase db, String id) => db.customStatement(
  'INSERT OR IGNORE INTO spaces (id, name, workspace_id) VALUES (?, ?, ?)',
  [id, 'Space $id', db.workspaceId],
);

/// Seeds conversation [id] in space [spaceId] (seeded too), or in a space
/// of the same id when none is named.
Future<void> seedConversation(
  WorkspaceDatabase db,
  String id, {
  String? spaceId,
}) async {
  final space = spaceId ?? id;
  await seedSpace(db, space);
  await db.customStatement(
    'INSERT OR IGNORE INTO conversations (id, space_id, workspace_id) '
    'VALUES (?, ?, ?)',
    [id, space, db.workspaceId],
  );
}

/// Seeds ticket [id].
Future<void> seedTicket(WorkspaceDatabase db, String id) => db.customStatement(
  'INSERT OR IGNORE INTO tickets (id, workspace_id, title) VALUES (?, ?, ?)',
  [id, db.workspaceId, 'Ticket $id'],
);

/// Seeds project [id].
Future<void> seedProject(WorkspaceDatabase db, String id) => db.customStatement(
  'INSERT OR IGNORE INTO projects (id, workspace_id, name) '
  'VALUES (?, ?, ?)',
  [id, db.workspaceId, 'Project $id'],
);

/// Seeds pipeline [id].
Future<void> seedPipeline(WorkspaceDatabase db, String id) =>
    db.customStatement(
      'INSERT OR IGNORE INTO pipelines (id, workspace_id, name) '
      'VALUES (?, ?, ?)',
      [id, db.workspaceId, 'Pipeline $id'],
    );

/// Seeds pipeline trigger [id] of pipeline [pipelineId] (seeded too). The
/// event type is the id, so several triggers of one pipeline stay distinct.
Future<void> seedPipelineTrigger(
  WorkspaceDatabase db,
  String id, {
  String pipelineId = 'pipeline',
}) async {
  await seedPipeline(db, pipelineId);
  await db.customStatement(
    'INSERT OR IGNORE INTO pipeline_triggers '
    '(id, event_type, pipeline_id, workspace_id) VALUES (?, ?, ?, ?)',
    [id, id, pipelineId, db.workspaceId],
  );
}

/// Seeds pipeline run [id] of [pipelineId] (a run keeps no key to its
/// pipeline, so the pipeline is not seeded).
Future<void> seedPipelineRun(
  WorkspaceDatabase db,
  String id, {
  String pipelineId = 'pipeline',
}) => db.customStatement(
  'INSERT OR IGNORE INTO pipeline_runs (id, pipeline_id, workspace_id) '
  'VALUES (?, ?, ?)',
  [id, pipelineId, db.workspaceId],
);

/// Seeds run log [id], a run of the conversation's agent.
Future<void> seedRunLog(WorkspaceDatabase db, String id) => db.customStatement(
  'INSERT OR IGNORE INTO agent_run_logs (id, workspace_id) VALUES (?, ?)',
  [id, db.workspaceId],
);

/// Seeds a pending wake [id] for conversation [conversationId] (seeded too).
Future<void> seedWake(
  WorkspaceDatabase db,
  String id, {
  String conversationId = 'c-wake',
}) async {
  await seedConversation(db, conversationId);
  await db.customStatement(
    'INSERT OR IGNORE INTO agent_wakes (id, workspace_id, space_id, '
    'conversation_id, reason, payload, dedup_key, not_before, state, '
    "created_at) VALUES (?, ?, ?, ?, 'watch', 'hi', ?, 0, 'pending', 0)",
    [id, db.workspaceId, conversationId, conversationId, 'dk-$id'],
  );
}

/// Seeds a finished run log [id] with [status] (a terminal `RunStatus`
/// name) and [completedAt], the two columns the retention sweep selects on.
Future<void> seedFinishedRunLog(
  WorkspaceDatabase db,
  String id, {
  required DateTime completedAt,
  String status = 'completed',
}) {
  final seconds = completedAt.millisecondsSinceEpoch ~/ 1000;
  return db.customStatement(
    'INSERT OR IGNORE INTO agent_run_logs '
    '(id, workspace_id, status, started_at, completed_at) '
    'VALUES (?, ?, ?, ?, ?)',
    [id, db.workspaceId, status, seconds, seconds],
  );
}

/// Seeds cron execution [id] of trigger [triggerId] (seeded too, with its
/// pipeline), planned and recorded at [at].
Future<void> seedCronExecution(
  WorkspaceDatabase db,
  String id, {
  required DateTime at,
  String triggerId = 'trigger',
  String status = 'fired',
}) async {
  await seedPipelineTrigger(db, triggerId);
  final seconds = at.millisecondsSinceEpoch ~/ 1000;
  await db.customStatement(
    'INSERT OR IGNORE INTO cron_executions '
    '(id, workspace_id, trigger_id, planned_at, status, created_at) '
    'VALUES (?, ?, ?, ?, ?, ?)',
    [id, db.workspaceId, triggerId, seconds, status, seconds],
  );
}

/// Seeds eval suite [id] (suite names are unique in a file, so the name is
/// the id).
Future<void> seedEvalSuite(WorkspaceDatabase db, String id) =>
    db.customStatement(
      'INSERT OR IGNORE INTO eval_suites (id, workspace_id, name) '
      'VALUES (?, ?, ?)',
      [id, db.workspaceId, id],
    );

/// Seeds session recording [id] of run log [runLogId] (seeded too).
Future<void> seedSessionRecording(
  WorkspaceDatabase db,
  String id, {
  String runLogId = 'run',
}) async {
  await seedRunLog(db, runLogId);
  await db.customStatement(
    'INSERT OR IGNORE INTO session_recordings '
    "(id, workspace_id, run_log_id, config_hash) VALUES (?, ?, ?, 'hash')",
    [id, db.workspaceId, runLogId],
  );
}

/// Seeds budget policy [id], the workspace's budget.
Future<void> seedBudgetPolicy(WorkspaceDatabase db, String id) =>
    db.customStatement(
      'INSERT OR IGNORE INTO budget_policy '
      "(id, workspace_id, scope_type, scope_id) VALUES (?, ?, 'workspace', ?)",
      [id, db.workspaceId, db.workspaceId],
    );

/// Seeds every listed parent, by kind, for tests that write a child
/// with several references at once.
Future<void> seedParents(
  WorkspaceDatabase db, {
  Iterable<String> spaces = const [],
  Iterable<String> conversations = const [],
  Iterable<String> tickets = const [],
  Iterable<String> projects = const [],
  Iterable<String> pipelines = const [],
  Iterable<String> pipelineRuns = const [],
  Iterable<String> runLogs = const [],
}) async {
  for (final id in spaces) {
    await seedSpace(db, id);
  }
  for (final id in conversations) {
    await seedConversation(db, id);
  }
  for (final id in tickets) {
    await seedTicket(db, id);
  }
  for (final id in projects) {
    await seedProject(db, id);
  }
  for (final id in pipelines) {
    await seedPipeline(db, id);
  }
  for (final id in pipelineRuns) {
    await seedPipelineRun(db, id);
  }
  for (final id in runLogs) {
    await seedRunLog(db, id);
  }
}
