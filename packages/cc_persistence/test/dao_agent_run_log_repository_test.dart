import 'package:cc_domain/core/domain/entities/agent_run_log.dart';
import 'package:cc_domain/core/domain/value_objects/retry_meta.dart';
import 'package:cc_domain/core/domain/value_objects/run_cost.dart';
import 'package:cc_domain/core/domain/value_objects/run_role.dart';
import 'package:cc_domain/features/dispatch/domain/value_objects/run_end_reason.dart';
import 'package:cc_domain/features/observability/domain/run_stage.dart';
import 'package:cc_domain/features/observability/domain/run_verification.dart';
import 'package:cc_persistence/cc_persistence.dart';
import 'package:test/test.dart';

import 'helpers/seed_parents.dart';
import 'helpers/test_database.dart';

/// Minimal domain entity for tests.  Only set fields that matter for the
/// scenario under test.
AgentRunLog _makeLog({
  String id = 'log-1',
  RunRole runRole = RunRole.agent,
  String? workspaceId = 'ws-1',
  String? conversationId,
  String? ticketId,
  String? spaceId,
  DateTime? startedAt,
  DateTime? completedAt,
  RunStatus status = RunStatus.completed,
  String? summary,
  String? adapter,
  int? pid,
  String? logPath,
  RunCost? cost,
  RunLiveness? liveness,
  RunErrorFamily? errorFamily,
  DateTime? lastOutputAt,
  String? contextSnapshotJson,
  RetryMeta? retry,
  int childCostMicros = 0,
  String? parentRunId,
  String? effort,
  String? taskFamily,
  String? nativeSessionId,
  bool resumedNativeSession = false,
  RunVerification? verification,
  RunLatencyProfile? latency,
}) {
  return AgentRunLog(
    id: id,
    runRole: runRole,
    workspaceId: workspaceId,
    conversationId: conversationId,
    ticketId: ticketId,
    spaceId: spaceId,
    startedAt: startedAt ?? DateTime(2025, 6, 1),
    completedAt: completedAt,
    status: status,
    summary: summary,
    adapter: adapter,
    pid: pid,
    logPath: logPath,
    cost: cost ?? RunCost.zero,
    liveness: liveness,
    errorFamily: errorFamily,
    lastOutputAt: lastOutputAt,
    contextSnapshotJson: contextSnapshotJson,
    retry: retry ?? const RetryMeta(),
    childCostMicros: childCostMicros,
    parentRunId: parentRunId,
    effort: effort,
    taskFamily: taskFamily,
    nativeSessionId: nativeSessionId,
    resumedNativeSession: resumedNativeSession,
    verification: verification,
    latency: latency,
  );
}

void main() {
  late GlobalDatabase global;
  late WorkspaceDatabaseManager dbs;
  late DaoAgentRunLogRepository repo;

  setUp(() async {
    global = createTestGlobalDatabase();
    dbs = createTestWorkspaceDatabases(global: global);
    // `watchAll`/`watchRecent` merge one stream per REGISTERED workspace, so
    // both workspaces this file writes to have to be in the registry — a
    // workspace database is not discovered by having been handed out.
    await seedTestWorkspace(global, dbs, 'ws-1');
    await seedTestWorkspace(global, dbs, 'ws-2');
    repo = DaoAgentRunLogRepository(dbs);
    // The conversations, spaces and tickets the logs below point at.
    for (final ws in ['ws-1', 'ws-2']) {
      final db = dbs.of(ws);
      await seedParents(
        db,
        spaces: ['ch-1', 'ws-1', 'ws-2'],
        conversations: ['conv-1', 'conv-2'],
        tickets: ['t-1', 't-2', 'ticket-1'],
      );
    }
  });

  tearDown(() async {
    await dbs.closeAll();
    await global.close();
  });

  // ── getById ─────────────────────────────────────────────────────────────

  group('getById', () {
    test('returns null for nonexistent id', () async {
      expect(await repo.getById('ws-1', 'nope'), isNull);
    });

    test('returns the log after upsert', () async {
      final log = _makeLog();
      await repo.upsert(log);

      final fetched = await repo.getById('ws-1', 'log-1');
      expect(fetched, isNotNull);
      expect(fetched!.id, 'log-1');
      expect(fetched.runRole, RunRole.agent);
      expect(fetched.status, RunStatus.completed);
    });

    test('round-trips all fields including nullable ones', () async {
      final log = AgentRunLog(
        id: 'full-1',
        workspaceId: 'ws-1',
        conversationId: 'conv-1',
        ticketId: 'ticket-1',
        spaceId: 'ch-1',
        startedAt: DateTime(2025, 1, 2, 3, 4, 5),
        completedAt: DateTime(2025, 1, 3),
        status: RunStatus.error,
        summary: 'All done',
        adapter: 'openai',
        pid: 12345,
        logPath: '/tmp/run.log',
        cost: const RunCost(inputTokens: 100, outputTokens: 50, costMicros: 15),
        liveness: RunLiveness.failed,
        errorFamily: RunErrorFamily.transientUpstream,
        lastOutputAt: DateTime(2025, 1, 2, 12),
        contextSnapshotJson: '{"key": "val"}',
        retry: const RetryMeta(parentRunId: 'parent-1', attempt: 3),
      );
      await seedRunLog(dbs.of('ws-1'), 'parent-1');
      await repo.upsert(log);

      final fetched = await repo.getById('ws-1', 'full-1');
      expect(fetched, isNotNull);
      expect(fetched, log);
    });
  });

  // ── upsert / CRUD ───────────────────────────────────────────────────────

  group('upsert', () {
    test('inserts a new log', () async {
      await repo.upsert(_makeLog());

      final fetched = await repo.getById('ws-1', 'log-1');
      expect(fetched, isNotNull);
    });

    test('updates an existing log with the same id', () async {
      await repo.upsert(_makeLog(status: RunStatus.pending));

      await repo.upsert(_makeLog(status: RunStatus.completed));

      final fetched = await repo.getById('ws-1', 'log-1');
      expect(fetched!.status, RunStatus.completed);
    });

    test('nullable fields survive re-upsert with absent values', () async {
      // drift.Value.absentIfNull(null) means "don't touch this column" on
      // conflict-update, so clearing nullable fields on the entity and
      // re-upserting will NOT null them in the DB — the previous value
      // survives.  This test documents that behaviour.
      final withFields = _makeLog(
        id: 'clear-1',
        summary: 'original',
        logPath: '/tmp/run.log',
        liveness: RunLiveness.alive,
      );
      await repo.upsert(withFields);

      // Re-upsert the same id without those fields.
      final cleared = withFields.copyWith(
        removeSummary: true,
        removeLogPath: true,
        removeLiveness: true,
      );
      await repo.upsert(cleared);

      final fetched = await repo.getById('ws-1', 'clear-1');
      // Fields are NOT cleared — Value.absentIfNull omits them from the
      // UPDATE, so the original values remain.
      expect(fetched!.summary, 'original');
      expect(fetched.logPath, '/tmp/run.log');
      expect(fetched.liveness, RunLiveness.alive);
    });

    /// The workspace id is the only field beyond the identity ones that is now
    /// mandatory on write — it is what picks the database file. Everything else
    /// may be omitted.
    test('handles run with minimal fields', () async {
      final minimal = AgentRunLog(
        id: 'minimal-1',
        workspaceId: 'ws-1',
        startedAt: DateTime(2025),
        status: RunStatus.pending,
      );
      await repo.upsert(minimal);

      final fetched = await repo.getById('ws-1', 'minimal-1');
      expect(fetched, isNotNull);
      expect(fetched!.conversationId, isNull);
      expect(fetched.cost.inputTokens, 0);
      expect(fetched.retry.attempt, 0);
    });
  });

  // ── activeRunFor / spentMicrosSince ──────────────────────────────────

  group('activeRunFor', () {
    test('is null when the role has no unfinished run', () async {
      await repo.upsert(
        _makeLog(conversationId: 'conv-1', completedAt: DateTime(2025, 6, 2)),
      );
      expect(
        await repo.activeRunFor(workspaceId: 'ws-1', conversationId: 'conv-1'),
        isNull,
      );
    });

    test('returns the unfinished run of that role only', () async {
      await repo.upsert(
        _makeLog(
          id: 'main-run',
          conversationId: 'conv-1',
          status: RunStatus.running,
        ),
      );
      await repo.upsert(
        _makeLog(
          id: 'checker-run',
          runRole: RunRole.checker,
          conversationId: 'conv-1',
          status: RunStatus.running,
        ),
      );
      await repo.upsert(
        _makeLog(
          id: 'other-conv',
          conversationId: 'conv-2',
          status: RunStatus.running,
        ),
      );

      final checker = await repo.activeRunFor(
        workspaceId: 'ws-1',
        conversationId: 'conv-1',
        role: RunRole.checker,
      );
      expect(checker?.id, 'checker-run');
      expect(checker?.runRole, RunRole.checker);
      expect(
        (await repo.activeRunFor(
          workspaceId: 'ws-1',
          conversationId: 'conv-1',
        ))?.id,
        'main-run',
      );
      expect(
        await repo.activeRunFor(
          workspaceId: 'ws-2',
          conversationId: 'conv-1',
          role: RunRole.checker,
        ),
        isNull,
      );
    });
  });

  group('runDigests', () {
    test('per conversation with a run: whether an agent run is open and its '
        'newest agent run, in one read, within the workspace', () async {
      await seedParents(dbs.of('ws-1'), conversations: ['conv-3']);
      await repo.upsert(
        _makeLog(
          id: 'old',
          conversationId: 'conv-1',
          startedAt: DateTime(2025, 6, 1),
          completedAt: DateTime(2025, 6, 1, 1),
        ),
      );
      await repo.upsert(
        _makeLog(
          id: 'new',
          conversationId: 'conv-1',
          startedAt: DateTime(2025, 6, 2),
          completedAt: DateTime(2025, 6, 2, 1),
          summary: 'the newest',
        ),
      );
      // A checker run is newer, and open: neither the newest agent run nor
      // an open agent run.
      await repo.upsert(
        _makeLog(
          id: 'check',
          runRole: RunRole.checker,
          conversationId: 'conv-1',
          startedAt: DateTime(2025, 6, 3),
          status: RunStatus.running,
        ),
      );
      await repo.upsert(
        _makeLog(
          id: 'live',
          conversationId: 'conv-2',
          status: RunStatus.running,
        ),
      );
      // Only a checker ran in conv-3.
      await repo.upsert(
        _makeLog(
          id: 'only-check',
          runRole: RunRole.checker,
          conversationId: 'conv-3',
          completedAt: DateTime(2025, 6, 1, 1),
        ),
      );
      await repo.upsert(
        _makeLog(
          id: 'elsewhere',
          workspaceId: 'ws-2',
          conversationId: 'conv-1',
          startedAt: DateTime(2025, 7, 1),
        ),
      );

      final digests = await repo.runDigests('ws-1', [
        'conv-1',
        'conv-2',
        'conv-3',
        'never-ran',
      ]);
      expect(digests.keys, unorderedEquals(['conv-1', 'conv-2', 'conv-3']));
      expect(digests['conv-1']!.openAgentRun, isFalse);
      expect(digests['conv-1']!.newestAgentRun?.id, 'new');
      expect(digests['conv-1']!.newestAgentRun?.summary, 'the newest');
      expect(digests['conv-2']!.openAgentRun, isTrue);
      expect(digests['conv-2']!.newestAgentRun?.id, 'live');
      expect(digests['conv-3']!.openAgentRun, isFalse);
      expect(digests['conv-3']!.newestAgentRun, isNull);
      expect(await repo.runDigests('ws-1', const []), isEmpty);
    });
  });

  group('spentMicrosSince', () {
    test('sums the cost of the workspace runs started since', () async {
      await repo.upsert(
        _makeLog(
          id: 'before',
          startedAt: DateTime.utc(2025, 1, 1),
          cost: const RunCost(costMicros: 5),
        ),
      );
      await repo.upsert(
        _makeLog(
          id: 'after-1',
          startedAt: DateTime.utc(2025, 3, 1),
          cost: const RunCost(costMicros: 7),
        ),
      );
      await repo.upsert(
        _makeLog(
          id: 'after-2',
          startedAt: DateTime.utc(2025, 3, 2),
          cost: const RunCost(costMicros: 11),
        ),
      );
      await repo.upsert(
        _makeLog(
          id: 'other-ws',
          workspaceId: 'ws-2',
          startedAt: DateTime.utc(2025, 3, 2),
          cost: const RunCost(costMicros: 13),
        ),
      );

      expect(await repo.spentMicrosSince('ws-1', DateTime.utc(2025, 2)), 18);
      expect(await repo.spentMicrosSince('ws-2', DateTime.utc(2025, 2)), 13);
    });
  });

  // ── unfinished runs, tickets and history pages ─────────────────────────

  group('nonTerminal', () {
    test('reads unfinished runs from every registered workspace', () async {
      await repo.upsert(_makeLog(id: 'ws1-running', status: RunStatus.running));
      await repo.upsert(_makeLog(id: 'ws1-done'));
      await repo.upsert(_makeLog(id: 'ws1-error', status: RunStatus.error));
      await repo.upsert(
        _makeLog(
          id: 'ws2-pending',
          workspaceId: 'ws-2',
          status: RunStatus.pending,
          startedAt: DateTime(2025, 12),
        ),
      );

      final runs = await repo.nonTerminal();
      expect(runs.map((r) => r.id), ['ws2-pending', 'ws1-running']);
    });

    test('the workspace watch sees only its own unfinished runs', () async {
      await repo.upsert(_makeLog(id: 'ws1-running', status: RunStatus.running));
      await repo.upsert(_makeLog(id: 'ws1-done'));
      await repo.upsert(
        _makeLog(
          id: 'ws2-running',
          workspaceId: 'ws-2',
          status: RunStatus.running,
        ),
      );

      final active = await repo.watchNonTerminalForWorkspace('ws-1').first;
      expect(active.map((r) => r.id), ['ws1-running']);
    });
  });

  group('latestForTicket', () {
    test('returns the newest run of the ticket in that workspace', () async {
      await repo.upsert(
        _makeLog(id: 'older', ticketId: 't-1', startedAt: DateTime(2025, 1)),
      );
      await repo.upsert(
        _makeLog(id: 'newer', ticketId: 't-1', startedAt: DateTime(2025, 6)),
      );
      await repo.upsert(
        _makeLog(id: 'other', ticketId: 't-2', startedAt: DateTime(2025, 9)),
      );

      expect((await repo.latestForTicket('ws-1', 't-1'))?.id, 'newer');
      expect(await repo.latestForTicket('ws-1', 'missing'), isNull);
    });
  });

  group('page', () {
    test('pages history newest-first, ties broken by id', () async {
      final second = DateTime(2025, 6);
      for (final id in ['run-a', 'run-c', 'run-b']) {
        await repo.upsert(_makeLog(id: id, startedAt: second));
      }
      await repo.upsert(_makeLog(id: 'run-old', startedAt: DateTime(2025)));

      final first = await repo.page('ws-1', limit: 2);
      expect(first.map((r) => r.id), ['run-c', 'run-b']);
      final next = await repo.page('ws-1', limit: 2, before: first.last);
      expect(next.map((r) => r.id), ['run-a', 'run-old']);
      expect(await repo.page('ws-1', limit: 2, before: next.last), isEmpty);
    });
  });

  group('watchRecent', () {
    /// CROSS-WORKSPACE BY DESIGN: the bounded recent-runs read merges a
    /// stream per REGISTERED workspace and re-sorts newest-first, because
    /// concatenating per-workspace lists would leave them interleaved.
    test('merges every registered workspace, newest first', () async {
      await repo.upsert(
        _makeLog(id: 'ws1-middle', startedAt: DateTime(2025, 6)),
      );
      await repo.upsert(
        _makeLog(
          id: 'ws2-newest',
          workspaceId: 'ws-2',
          startedAt: DateTime(2025, 12),
        ),
      );
      await repo.upsert(
        _makeLog(
          id: 'ws2-oldest',
          workspaceId: 'ws-2',
          startedAt: DateTime(2025),
        ),
      );

      final recent = await repo.watchRecent(2).first;
      expect(recent.map((l) => l.id), ['ws2-newest', 'ws1-middle']);

      // ...while the workspace-scoped read sees only its own file.
      expect((await repo.page('ws-2', limit: 10)).map((l) => l.id), [
        'ws2-newest',
        'ws2-oldest',
      ]);
    });
  });

  // ── watchActiveByConversation ───────────────────────────────────────────

  group('watchActiveByConversation', () {
    test('emits empty list when no active logs match', () async {
      final logs = await repo.watchActiveByConversation('ws-1', 'conv-1').first;
      expect(logs, isEmpty);
    });

    test(
      'emits only active logs for matching workspace + conversation',
      () async {
        // Completed log – should be excluded.
        await repo.upsert(
          _makeLog(
            id: 'completed-1',
            conversationId: 'conv-1',
            workspaceId: 'ws-1',
            status: RunStatus.completed,
            completedAt: DateTime(2025),
          ),
        );
        // Active (pending) log for the right workspace/conversation.
        await repo.upsert(
          _makeLog(
            id: 'active-1',
            conversationId: 'conv-1',
            workspaceId: 'ws-1',
            status: RunStatus.running,
            completedAt: null,
          ),
        );

        final logs = await repo
            .watchActiveByConversation('ws-1', 'conv-1')
            .first;
        expect(logs.length, 1);
        expect(logs.single.id, 'active-1');
      },
    );

    test('excludes logs with different workspaceId', () async {
      await repo.upsert(
        _makeLog(
          id: 'ws1-log',
          conversationId: 'conv-1',
          workspaceId: 'ws-1',
          completedAt: null,
          status: RunStatus.running,
        ),
      );
      await repo.upsert(
        _makeLog(
          id: 'ws2-log',
          conversationId: 'conv-1',
          workspaceId: 'ws-2',
          completedAt: null,
          status: RunStatus.running,
        ),
      );

      final logs = await repo.watchActiveByConversation('ws-1', 'conv-1').first;
      expect(logs.length, 1);
      expect(logs.single.id, 'ws1-log');
    });

    test('excludes logs with different conversationId', () async {
      await repo.upsert(
        _makeLog(
          id: 'conv1-log',
          conversationId: 'conv-1',
          workspaceId: 'ws-1',
          completedAt: null,
          status: RunStatus.running,
        ),
      );
      await repo.upsert(
        _makeLog(
          id: 'conv2-log',
          conversationId: 'conv-2',
          workspaceId: 'ws-1',
          completedAt: null,
          status: RunStatus.running,
        ),
      );

      final logs = await repo.watchActiveByConversation('ws-1', 'conv-1').first;
      expect(logs.length, 1);
      expect(logs.single.id, 'conv1-log');
    });

    test('excludes logs where completedAt is not null', () async {
      await repo.upsert(
        _makeLog(
          id: 'done',
          conversationId: 'conv-1',
          workspaceId: 'ws-1',
          completedAt: DateTime(2025),
          status: RunStatus.completed,
        ),
      );
      await repo.upsert(
        _makeLog(
          id: 'active',
          conversationId: 'conv-1',
          workspaceId: 'ws-1',
          completedAt: null,
          status: RunStatus.running,
        ),
      );

      final logs = await repo.watchActiveByConversation('ws-1', 'conv-1').first;
      expect(logs.length, 1);
      expect(logs.single.id, 'active');
    });

    test('live stream emits when a new active log is inserted', () async {
      final stream = repo.watchActiveByConversation('ws-1', 'conv-1');

      // First emission: empty.
      final first = await stream.first;
      expect(first, isEmpty);

      // Insert an active log.
      await repo.upsert(
        _makeLog(
          id: 'live-1',
          conversationId: 'conv-1',
          workspaceId: 'ws-1',
          completedAt: null,
          status: RunStatus.running,
        ),
      );

      // Stream should emit again with the new log.
      // Since the first() call consumed the first empty emission, the next
      // emission will be the updated list.
      final after = await repo
          .watchActiveByConversation('ws-1', 'conv-1')
          .first;
      expect(after.length, 1);
      expect(after.single.id, 'live-1');
    });

    test('live stream emits when an active log becomes completed', () async {
      // Insert an active log.
      await repo.upsert(
        _makeLog(
          id: 'to-complete',
          conversationId: 'conv-1',
          workspaceId: 'ws-1',
          completedAt: null,
          status: RunStatus.running,
        ),
      );

      // Mark it as completed.
      await repo.upsert(
        _makeLog(
          id: 'to-complete',
          conversationId: 'conv-1',
          workspaceId: 'ws-1',
          completedAt: DateTime(2025),
          status: RunStatus.completed,
        ),
      );

      // It should no longer appear in the active stream.
      final logs = await repo.watchActiveByConversation('ws-1', 'conv-1').first;
      expect(logs, isEmpty);
    });
  });

  // ── edge cases ───────────────────────────────────────────────────────────

  group('edge cases', () {
    test('getById is case-sensitive', () async {
      await repo.upsert(_makeLog(id: 'Log-1'));
      expect(await repo.getById('ws-1', 'log-1'), isNull);
      expect(await repo.getById('ws-1', 'Log-1'), isNotNull);
    });

    test('multiple upserts of same id preserve latest values', () async {
      await repo.upsert(
        _makeLog(id: 'multi', status: RunStatus.pending, summary: 'first'),
      );
      await repo.upsert(
        _makeLog(id: 'multi', status: RunStatus.completed, summary: 'second'),
      );
      await repo.upsert(
        _makeLog(id: 'multi', status: RunStatus.error, summary: 'third'),
      );

      final fetched = await repo.getById('ws-1', 'multi');
      expect(fetched!.status, RunStatus.error);
      expect(fetched.summary, 'third');
    });

    test(
      'watchActiveByConversation with completedAt: null but completed status',
      () async {
        // completedAt: null + status: completed is unusual but possible
        // during a race. The DAO filter is on completedAt IS NULL, not
        // status, so it WILL include this log.
        await repo.upsert(
          _makeLog(
            id: 'null-completed',
            conversationId: 'conv-1',
            workspaceId: 'ws-1',
            completedAt: null,
            status: RunStatus.completed,
          ),
        );

        final logs = await repo
            .watchActiveByConversation('ws-1', 'conv-1')
            .first;
        expect(logs.length, 1);
        expect(logs.single.id, 'null-completed');
      },
    );

    /// Was "a null workspaceId does not trigger an FK issue" — when every
    /// workspace shared one database a workspace-less run log was merely odd.
    /// Now the workspace id is what SELECTS the database file, so a run with no
    /// workspace has nowhere to be written and the repository rejects it loudly
    /// rather than guessing a workspace or silently dropping the row.
    ///
    /// Note the `() =>`: `upsert` is not `async`, so the guard throws
    /// SYNCHRONOUSLY rather than completing the returned future with an error.
    test('upsert rejects a run log with no workspace', () async {
      expect(
        () => repo.upsert(_makeLog(id: 'no-ws', workspaceId: null)),
        throwsA(isA<ArgumentError>()),
      );
      expect(
        () => repo.upsert(_makeLog(id: 'empty-ws', workspaceId: '')),
        throwsA(isA<ArgumentError>()),
      );

      expect(await repo.getById('ws-1', 'no-ws'), isNull);
    });

    test(
      'upsert with non-null nullable fields round-trips correctly',
      () async {
        await repo.upsert(
          _makeLog(
            id: 'nullable-test',
            summary: 'summary text',
            adapter: 'anthropic',
            pid: 99999,
            logPath: '/logs/test.log',
            liveness: RunLiveness.stalled,
            errorFamily: RunErrorFamily.budgetExceeded,
            lastOutputAt: DateTime(2025, 6, 2),
            contextSnapshotJson: '{}',
          ),
        );

        final fetched = await repo.getById('ws-1', 'nullable-test');
        expect(fetched!.summary, 'summary text');
        expect(fetched.adapter, 'anthropic');
        expect(fetched.pid, 99999);
        expect(fetched.logPath, '/logs/test.log');
        expect(fetched.liveness, RunLiveness.stalled);
        expect(fetched.errorFamily, RunErrorFamily.budgetExceeded);
        expect(fetched.lastOutputAt, DateTime(2025, 6, 2));
        expect(fetched.contextSnapshotJson, '{}');
      },
    );

    test('run status values round-trip correctly', () async {
      for (final status in RunStatus.values) {
        final id = 'status-${status.name}';
        await repo.upsert(_makeLog(id: id, status: status));
        final fetched = await repo.getById('ws-1', id);
        expect(fetched!.status, status, reason: 'status $status');
      }
    });

    test('retry meta round-trips correctly', () async {
      final log = _makeLog(
        id: 'retry-test',
        retry: const RetryMeta(parentRunId: 'parent-run', attempt: 5),
      );
      await seedRunLog(dbs.of('ws-1'), 'parent-run');
      await repo.upsert(log);

      final fetched = await repo.getById('ws-1', 'retry-test');
      expect(fetched!.retry.parentRunId, 'parent-run');
      expect(fetched.retry.attempt, 5);
    });

    test('cost with zero values round-trips correctly', () async {
      final log = _makeLog(id: 'zero-cost', cost: RunCost.zero);
      await repo.upsert(log);

      final fetched = await repo.getById('ws-1', 'zero-cost');
      expect(fetched!.cost.inputTokens, 0);
      expect(fetched.cost.outputTokens, 0);
      expect(fetched.cost.costMicros, 0);
    });

    test('cost with non-zero values round-trips', () async {
      final log = _makeLog(
        id: 'nonzero-cost',
        cost: const RunCost(
          inputTokens: 1000,
          outputTokens: 500,
          costMicros: 75,
        ),
      );
      await repo.upsert(log);

      final fetched = await repo.getById('ws-1', 'nonzero-cost');
      expect(fetched!.cost.inputTokens, 1000);
      expect(fetched.cost.outputTokens, 500);
      expect(fetched.cost.costMicros, 75);
    });
  });

  // ── exact cost, latency and verification telemetry ──────────────────────

  group('accounting telemetry round-trip', () {
    test('exact micro-USD cost and its basis survive a write/read', () async {
      final log = _makeLog(
        id: 'exact-cost',
        cost: const RunCost(
          inputTokens: 10,
          costMicros: 4321,
          costBasis: CostBasis.subscription,
        ),
      );
      await repo.upsert(log);

      final fetched = await repo.getById('ws-1', 'exact-cost');
      // A sub-cent cost comes back exactly.
      expect(fetched!.cost.costMicros, 4321);
      expect(fetched.cost.costBasis, CostBasis.subscription);
    });

    test('a cost of unknown provenance reads as estimated', () async {
      final log = _makeLog(
        id: 'unknown-basis',
        cost: const RunCost(inputTokens: 5, costMicros: 120000),
      );
      await repo.upsert(log);

      final fetched = await repo.getById('ws-1', 'unknown-basis');
      // Unknown provenance must NOT be read as provider-reported/billed.
      expect(fetched!.cost.costBasis, CostBasis.estimated);
      expect(fetched.cost.costMicros, 120000);
    });

    test('child cost micros, effort and task family round-trip', () async {
      final log = _makeLog(
        id: 'hierarchy',
        childCostMicros: 50000,
        effort: 'high',
        taskFamily: 'refactor',
        parentRunId: 'parent-1',
      );
      await seedRunLog(dbs.of('ws-1'), 'parent-1');
      await repo.upsert(log);

      final fetched = await repo.getById('ws-1', 'hierarchy');
      expect(fetched!.childCostMicros, 50000);
      expect(fetched.effort, 'high');
      expect(fetched.taskFamily, 'refactor');
      // Inclusive total = own exact cost + the propagated rollup.
      expect(fetched.totalCostMicrosWithChildren, 50000);
    });

    test('stage latency profile round-trips exactly', () async {
      final log = _makeLog(
        id: 'latency',
        latency: const RunLatencyProfile({
          RunStage.submitted: RunStageTiming(
            stage: RunStage.submitted,
            offsetMs: 0,
            source: RunTimingSource.harness,
          ),
          RunStage.requestSent: RunStageTiming(
            stage: RunStage.requestSent,
            offsetMs: 300,
            source: RunTimingSource.transport,
            requestId: 'request-1:2',
          ),
          RunStage.firstResponseByte: RunStageTiming(
            stage: RunStage.firstResponseByte,
            offsetMs: 520,
            source: RunTimingSource.transport,
            requestId: 'request-1:2',
          ),
          RunStage.firstUsefulText: RunStageTiming(
            stage: RunStage.firstUsefulText,
            offsetMs: 1500,
            source: RunTimingSource.adapter,
            durationMs: 980,
            provider: 'anthropic',
            modelId: 'claude-opus-4-8',
          ),
        }),
      );
      await repo.upsert(log);

      final fetched = await repo.getById('ws-1', 'latency');
      expect(fetched!.latency.offsetMs(RunStage.firstUsefulText), 1500);
      expect(fetched.latency.durationMs(RunStage.firstUsefulText), 980);
      // The transport-observed byte is what makes a TTFB claim legitimate; it
      // has to survive storage or the claim cannot be re-derived on replay.
      expect(fetched.latency.transportTtfbMs, 220);
      expect(fetched.latency.timeToFirstUsefulWorkMs, 1500);
      expect(
        fetched.latency.timings[RunStage.firstUsefulText]!.provider,
        'anthropic',
      );
    });

    test('a run with no timings stores and reads back as unknown', () async {
      await repo.upsert(_makeLog(id: 'no-timings'));

      final fetched = await repo.getById('ws-1', 'no-timings');
      // Unknown, NOT zero: an empty profile carries no observations at all.
      expect(fetched!.latency.isEmpty, isTrue);
      expect(fetched.latency.offsetMs(RunStage.submitted), isNull);
    });

    test('verification is stored separately from run status', () async {
      await repo.upsert(
        _makeLog(
          id: 'verified',
          status: RunStatus.completed,
          verification: RunVerification(
            status: VerificationStatus.passed,
            verifier: 'behavioral-check',
            verifiedAt: DateTime.utc(2026, 10, 11, 12, 30),
            notes: 'tests green',
          ),
        ),
      );
      await repo.upsert(
        _makeLog(id: 'unverified', status: RunStatus.completed),
      );

      final verified = await repo.getById('ws-1', 'verified');
      expect(verified!.verification.status, VerificationStatus.passed);
      expect(verified.verification.verifier, 'behavioral-check');
      expect(verified.verification.notes, 'tests green');
      expect(verified.isVerifiedSuccess, isTrue);

      final unchecked = await repo.getById('ws-1', 'unverified');
      // A completed run that nothing checked is NOT a verified success.
      expect(unchecked!.verification.status, VerificationStatus.unverified);
      expect(unchecked.isVerifiedSuccess, isFalse);
      expect(unchecked.isCompleted, isTrue);
    });

    test('native session lineage round-trips as data', () async {
      await repo.upsert(
        _makeLog(
          id: 'resumed',
          nativeSessionId: 'sess-abc',
          resumedNativeSession: true,
        ),
      );
      await repo.upsert(_makeLog(id: 'fresh'));

      final resumed = await repo.getById('ws-1', 'resumed');
      expect(resumed!.nativeSessionId, 'sess-abc');
      expect(resumed.resumedNativeSession, isTrue);

      // A run with no native session must not read back as "resumed".
      final fresh = await repo.getById('ws-1', 'fresh');
      expect(fresh!.nativeSessionId, isNull);
      expect(fresh.resumedNativeSession, isFalse);
    });

    test('a failed verification on a completed run is preserved', () async {
      await repo.upsert(
        _makeLog(
          id: 'rejected',
          verification: const RunVerification(
            status: VerificationStatus.failed,
            verifier: 'behavioral-check',
          ),
        ),
      );

      final fetched = await repo.getById('ws-1', 'rejected');
      expect(fetched!.verification.status, VerificationStatus.failed);
      expect(fetched.isCompleted, isTrue);
      expect(fetched.isVerifiedSuccess, isFalse);
    });
  });

  group('atomic cost writes', () {
    test('concurrent siblings accumulate sub-cent spend exactly', () async {
      await repo.upsert(_makeLog(status: RunStatus.running));
      await Future.wait([
        for (var i = 0; i < 40; i++)
          repo.addChildCostMicros('ws-1', 'log-1', 375),
      ]);
      final row = (await repo.getById('ws-1', 'log-1'))!;
      expect(row.childCostMicros, 15000);
      expect(row.status, RunStatus.running);
    });

    test(
      'own cost update preserves rollup, terminal state and metadata',
      () async {
        final original = _makeLog(
          status: RunStatus.completed,
          completedAt: DateTime.utc(2025, 6, 2),
          summary: 'answer',
          logPath: '/runs/log.ndjson',
          childCostMicros: 15001,
          nativeSessionId: 'thread-1',
        );
        await repo.upsert(original);
        await repo.updateCost(
          'ws-1',
          'log-1',
          const RunCost(
            inputTokens: 45,
            outputTokens: 9,
            costMicros: 25125,
            durationMs: 321,
          ),
        );
        final row = (await repo.getById('ws-1', 'log-1'))!;
        expect(row.cost.inputTokens, 45);
        expect(row.cost.costMicros, 25125);
        expect(row.cost.durationMs, 321);
        expect(row.childCostMicros, 15001);
        expect(row.status, RunStatus.completed);
        expect(row.completedAt?.toUtc(), original.completedAt);
        expect(row.summary, 'answer');
        expect(row.logPath, '/runs/log.ndjson');
        expect(row.nativeSessionId, 'thread-1');
      },
    );

    test('terminal write racing child increments never loses rollup', () async {
      final original = _makeLog(
        status: RunStatus.running,
        summary: 'in flight',
      );
      await repo.upsert(original);
      final terminal = original.copyWith(
        status: RunStatus.completed,
        completedAt: DateTime.utc(2025, 6, 2),
        summary: 'done',
        cost: const RunCost(inputTokens: 4, costMicros: 123),
      );
      await Future.wait([
        repo.completeIfActive(terminal).then((_) {}),
        for (var i = 0; i < 32; i++)
          repo.addChildCostMicros('ws-1', 'log-1', 777),
      ]);
      final row = (await repo.getById('ws-1', 'log-1'))!;
      expect(row.childCostMicros, 24864);
      expect(row.status, RunStatus.completed);
      expect(row.summary, 'done');
      expect(row.cost.inputTokens, 4);
      expect(await repo.completeIfActive(terminal), isFalse);
    });

    test(
      'runtime metadata writes never replace own or descendant spend',
      () async {
        await repo.upsert(
          _makeLog(status: RunStatus.pending, summary: 'initial'),
        );
        await Future.wait([
          repo
              .updateRuntime('ws-1', 'log-1', pid: 76, markRunning: true)
              .then((_) {}),
          repo
              .updateRuntime(
                'ws-1',
                'log-1',
                logPath: '/runs/log.ndjson',
                contextSnapshotJson: '{"tools":["read"]}',
                lastOutputAt: DateTime.utc(2025, 6, 1, 2),
                modelId: 'model-a',
                effort: 'high',
                taskFamily: 'repair',
              )
              .then((_) {}),
          repo.updateCost(
            'ws-1',
            'log-1',
            const RunCost(inputTokens: 34, costMicros: 1350),
          ),
          for (var i = 0; i < 12; i++)
            repo.addChildCostMicros('ws-1', 'log-1', 750),
        ]);
        final row = (await repo.getById('ws-1', 'log-1'))!;
        expect(row.status, RunStatus.running);
        expect(row.pid, 76);
        expect(row.logPath, '/runs/log.ndjson');
        expect(row.contextSnapshotJson, '{"tools":["read"]}');
        expect(row.lastOutputAt?.toUtc(), DateTime.utc(2025, 6, 1, 2));
        expect(row.modelId, 'model-a');
        expect(row.effort, 'high');
        expect(row.taskFamily, 'repair');
        expect(row.summary, 'initial');
        expect(row.cost.inputTokens, 34);
        expect(row.cost.costMicros, 1350);
        expect(row.childCostMicros, 9000);
      },
    );

    test(
      'runtime start cannot revive terminal or already started runs',
      () async {
        final original = _makeLog(status: RunStatus.pending);
        await repo.upsert(original);
        expect(
          await repo.updateRuntime('ws-1', 'log-1', markRunning: true),
          true,
        );
        expect(
          await repo.updateRuntime('ws-1', 'log-1', markRunning: true, pid: 20),
          true,
        );
        expect((await repo.getById('ws-1', 'log-1'))!.pid, 20);
        await repo.completeIfActive(
          original.copyWith(
            status: RunStatus.completed,
            completedAt: DateTime.utc(2025, 6, 2),
          ),
        );
        expect(
          await repo.updateRuntime('ws-1', 'log-1', markRunning: true),
          false,
        );
        expect(
          await repo.updateRuntime(
            'ws-1',
            'log-1',
            markRunning: true,
            logPath: '/runs/late.ndjson',
            lastOutputAt: DateTime.utc(2025, 6, 2, 1),
            summary: 'terminal diagnosis',
          ),
          true,
        );
        final completed = (await repo.getById('ws-1', 'log-1'))!;
        expect(completed.status, RunStatus.completed);
        expect(completed.summary, 'terminal diagnosis');
        expect(completed.logPath, '/runs/late.ndjson');
        expect(completed.lastOutputAt?.toUtc(), DateTime.utc(2025, 6, 2, 1));
      },
    );

    test(
      'workspace scope and absent rows are harmless, invalid id fails',
      () async {
        await repo.upsert(_makeLog(status: RunStatus.running));
        await repo.addChildCostMicros('ws-2', 'log-1', 15000);
        await repo.updateCost('ws-2', 'log-1', const RunCost(inputTokens: 10));
        expect(
          await repo.completeIfActive(
            _makeLog(
              workspaceId: 'ws-2',
              status: RunStatus.completed,
              completedAt: DateTime.utc(2025, 6, 2),
            ),
          ),
          isFalse,
        );
        expect(
          await repo.updateRuntime('ws-2', 'log-1', summary: 'foreign'),
          false,
        );
        expect((await repo.getById('ws-1', 'log-1'))!.childCostMicros, 0);
        expect(
          (await repo.getById('ws-1', 'log-1'))!.status,
          RunStatus.running,
        );
        await repo.addChildCostMicros('ws-1', 'absent', 1);
        await repo.updateCost('ws-1', 'absent', RunCost.zero);
        expect(await repo.updateRuntime('ws-1', 'absent', pid: 30), false);
        await expectLater(
          repo.updateCost('../escape', 'log-1', RunCost.zero),
          throwsArgumentError,
        );
        await expectLater(
          repo.addChildCostMicros('../escape', 'log-1', 1),
          throwsArgumentError,
        );
        await expectLater(
          repo.updateRuntime('../escape', 'log-1', summary: 'invalid'),
          throwsArgumentError,
        );
        await expectLater(
          repo.completeIfActive(
            _makeLog(workspaceId: null, status: RunStatus.completed),
          ),
          throwsArgumentError,
        );
      },
    );
  });

  // ── end reason and wake ids ─────────────────────────────────────────────

  group('end reason and wake ids', () {
    test('the requester is recorded and survives a write without it', () async {
      await repo.upsert(
        _makeLog(
          id: 'asked',
          status: RunStatus.running,
        ).copyWith(requestedByUserId: 'user-1'),
      );
      expect(
        (await repo.getById('ws-1', 'asked'))!.requestedByUserId,
        'user-1',
      );

      // A later write built without it never turns the run into a bot run.
      await repo.upsert(_makeLog(id: 'asked', status: RunStatus.running));
      await repo.completeIfActive(
        _makeLog(
          id: 'asked',
          status: RunStatus.completed,
          completedAt: DateTime(2025, 6, 1, 1),
        ),
      );
      final fetched = await repo.getById('ws-1', 'asked');
      expect(fetched!.requestedByUserId, 'user-1');
      expect(fetched.status, RunStatus.completed);

      await repo.upsert(_makeLog(id: 'bot'));
      expect((await repo.getById('ws-1', 'bot'))!.requestedByUserId, isNull);
    });

    test('a run started by wakes keeps their ids, in order', () async {
      await repo.upsert(
        _makeLog(
          id: 'woken',
          status: RunStatus.running,
        ).copyWith(wakeIds: ['wake-b', 'wake-a']),
      );

      final fetched = await repo.getById('ws-1', 'woken');
      expect(fetched!.wakeIds, ['wake-b', 'wake-a']);
      expect(fetched.endReason, isNull);
      // A list read carries them too: they live on the run-log row.
      final listed = await repo.page('ws-1', limit: 10);
      expect(listed.single.wakeIds, ['wake-b', 'wake-a']);
    });

    test('a run nothing woke stores an empty array', () async {
      await repo.upsert(_makeLog(id: 'plain'));

      final raw = await dbs
          .of('ws-1')
          .customSelect(
            "SELECT wake_ids FROM agent_run_logs WHERE id = 'plain'",
          )
          .getSingle();
      expect(raw.read<String>('wake_ids'), '[]');
      expect((await repo.getById('ws-1', 'plain'))!.wakeIds, isEmpty);
    });

    test('a later write without wake ids keeps the ones recorded', () async {
      await repo.upsert(
        _makeLog(
          id: 'kept',
          status: RunStatus.running,
        ).copyWith(wakeIds: ['wake-1']),
      );
      await repo.upsert(_makeLog(id: 'kept', status: RunStatus.running));

      expect((await repo.getById('ws-1', 'kept'))!.wakeIds, ['wake-1']);
    });

    test('the terminal write records the end reason', () async {
      await repo.upsert(
        _makeLog(
          id: 'ending',
          status: RunStatus.running,
        ).copyWith(wakeIds: ['wake-1']),
      );

      final settled = await repo.completeIfActive(
        _makeLog(
          id: 'ending',
          status: RunStatus.error,
          completedAt: DateTime(2025, 6, 1, 1),
        ).copyWith(endReason: RunEndReason.usageLimit),
      );

      expect(settled, isTrue);
      final fetched = await repo.getById('ws-1', 'ending');
      expect(fetched!.endReason, RunEndReason.usageLimit);
      expect(fetched.wakeIds, ['wake-1']);
    });

    test('a terminal write without a reason keeps one an earlier write '
        'recorded', () async {
      await repo.upsert(
        _makeLog(
          id: 'stopped',
          status: RunStatus.running,
        ).copyWith(endReason: RunEndReason.stoppedByUser),
      );

      await repo.completeIfActive(
        _makeLog(
          id: 'stopped',
          status: RunStatus.error,
          completedAt: DateTime(2025, 6, 1, 1),
        ),
      );

      expect(
        (await repo.getById('ws-1', 'stopped'))!.endReason,
        RunEndReason.stoppedByUser,
      );
    });

    test('every end reason round-trips', () async {
      for (final reason in RunEndReason.values) {
        final id = 'reason-${reason.name}';
        await repo.upsert(_makeLog(id: id).copyWith(endReason: reason));
        expect((await repo.getById('ws-1', id))!.endReason, reason);
      }
    });

    test('the stored-value checks refuse an unknown reason and a wake list '
        'that is not an array', () async {
      await repo.upsert(_makeLog(id: 'checked'));
      final db = dbs.of('ws-1');

      await expectLater(
        db.customStatement(
          "UPDATE agent_run_logs SET end_reason = 'gave_up' "
          "WHERE id = 'checked'",
        ),
        throwsA(anything),
      );
      await expectLater(
        db.customStatement(
          "UPDATE agent_run_logs SET wake_ids = '{}' WHERE id = 'checked'",
        ),
        throwsA(anything),
      );
      await expectLater(
        db.customStatement(
          "UPDATE agent_run_logs SET wake_ids = 'not json' "
          "WHERE id = 'checked'",
        ),
        throwsA(anything),
      );
    });

    test('a malformed element of a stored wake list is dropped, not '
        'fatal', () async {
      await repo.upsert(_makeLog(id: 'odd'));
      await dbs
          .of('ws-1')
          .customStatement(
            "UPDATE agent_run_logs SET wake_ids = '[\"w1\", 7, \"\", null]' "
            "WHERE id = 'odd'",
          );

      expect((await repo.getById('ws-1', 'odd'))!.wakeIds, ['w1']);
    });
  });

  // ── run status helpers on entity ────────────────────────────────────────

  group('AgentRunLog computed properties', () {
    test('isRunning', () {
      expect(_makeLog(status: RunStatus.running).isRunning, isTrue);
      expect(_makeLog(status: RunStatus.pending).isRunning, isFalse);
      expect(_makeLog(status: RunStatus.completed).isRunning, isFalse);
    });

    test('isActive', () {
      expect(_makeLog(status: RunStatus.pending).isActive, isTrue);
      expect(_makeLog(status: RunStatus.running).isActive, isTrue);
      expect(_makeLog(status: RunStatus.completed).isActive, isFalse);
      expect(_makeLog(status: RunStatus.error).isActive, isFalse);
    });

    test('isCompleted', () {
      expect(_makeLog(status: RunStatus.completed).isCompleted, isTrue);
      expect(_makeLog(status: RunStatus.running).isCompleted, isFalse);
    });

    test('isError', () {
      expect(_makeLog(status: RunStatus.error).isError, isTrue);
      expect(_makeLog(status: RunStatus.completed).isError, isFalse);
    });
  });
}
