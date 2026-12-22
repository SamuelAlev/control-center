import 'package:cc_persistence/cc_persistence.dart';
import 'package:test/test.dart';

import 'helpers/seed_parents.dart';
import 'helpers/test_database.dart';

/// Covers [AgentRunLogDao]: the run-log read/watch paths the repository test
/// does not exercise at the DAO layer.
void main() {
  late WorkspaceDatabase db;

  setUp(() async {
    db = createTestDatabase();
    // Parents the run logs below name.
    await seedParents(
      db,
      tickets: ['t-1', 't-2'],
      conversations: ['conv-1'],
      pipelineRuns: ['run-1'],
    );
  });

  tearDown(() async {
    await db.close();
  });

  Future<void> log({
    required String id,
    required String ws,
    String runRole = 'agent',
    String? conversationId,
    String? pipelineRunId,
    String? pipelineStepId,
    DateTime? startedAt,
    DateTime? completedAt,
    String status = 'running',
  }) => db.agentRunLogDao.upsertLog(
    AgentRunLogsTableCompanion.insert(
      id: id,
      runRole: Value(runRole),
      workspaceId: ws,
      conversationId: conversationId == null
          ? const Value.absent()
          : Value(conversationId),
      pipelineRunId: pipelineRunId == null
          ? const Value.absent()
          : Value(pipelineRunId),
      pipelineStepId: pipelineStepId == null
          ? const Value.absent()
          : Value(pipelineStepId),
      startedAt: startedAt == null ? const Value.absent() : Value(startedAt),
      completedAt: completedAt == null
          ? const Value.absent()
          : Value(completedAt),
      status: Value(status),
    ),
  );

  group('AgentRunLogDao', () {
    test('logsForPipelineRun is workspace-scoped', () async {
      await log(id: 'log-1', ws: 'w-1', pipelineRunId: 'run-1');
      await log(id: 'log-2', ws: 'w-2', pipelineRunId: 'run-1');
      final rows = await db.agentRunLogDao.logsForPipelineRun('w-1', 'run-1');
      expect(rows, hasLength(1));
    });

    test('logsForPipelineStep filters by step', () async {
      await log(
        id: 'log-1',
        ws: 'w-1',
        pipelineRunId: 'run-1',
        pipelineStepId: 'step-1',
      );
      await log(
        id: 'log-2',
        ws: 'w-1',
        pipelineRunId: 'run-1',
        pipelineStepId: 'step-2',
      );
      final rows = await db.agentRunLogDao.logsForPipelineStep(
        'w-1',
        'run-1',
        'step-1',
      );
      expect(rows, hasLength(1));
      expect(rows.first.log.id, 'log-1');
    });

    test('logsPage is scoped, newest-first and pages by keyset', () async {
      final at = DateTime.utc(2025, 1, 1, 0, 1);
      // Three runs started in the same second: only the id orders them.
      await log(id: 'log-a', ws: 'w-1', startedAt: at);
      await log(id: 'log-c', ws: 'w-1', startedAt: at);
      await log(id: 'log-b', ws: 'w-1', startedAt: at);
      await log(id: 'log-old', ws: 'w-1', startedAt: DateTime.utc(2025));
      await log(id: 'log-other', ws: 'w-2', startedAt: at);

      final first = await db.agentRunLogDao.logsPage('w-1', limit: 2);
      expect(first.map((r) => r.id), ['log-c', 'log-b']);

      final second = await db.agentRunLogDao.logsPage(
        'w-1',
        limit: 2,
        beforeStartedAt: first.last.startedAt,
        beforeId: first.last.id,
      );
      expect(second.map((r) => r.id), ['log-a', 'log-old']);

      final rest = await db.agentRunLogDao.logsPage(
        'w-1',
        limit: 2,
        beforeStartedAt: second.last.startedAt,
        beforeId: second.last.id,
      );
      expect(rest, isEmpty);
    });

    test('nonTerminalLogs reads only pending and running runs', () async {
      await log(id: 'log-run', ws: 'w-1');
      await log(id: 'log-pend', ws: 'w-2', status: 'pending');
      await log(
        id: 'log-done',
        ws: 'w-1',
        status: 'completed',
        completedAt: DateTime.utc(2025),
      );
      await log(id: 'log-fail', ws: 'w-1', status: 'error');

      final rows = await db.agentRunLogDao.nonTerminalLogs();
      expect(rows.map((r) => r.id).toSet(), {'log-run', 'log-pend'});
      expect(await db.agentRunLogDao.nonTerminalLogs(limit: 1), hasLength(1));

      final active = await db.agentRunLogDao.watchNonTerminalLogs('w-1').first;
      expect(active.map((r) => r.id), ['log-run']);
    });

    test('latestLogForTicket returns the newest run of that ticket', () async {
      Future<void> ticketLog(String id, String ws, String ticket, int minute) =>
          db.agentRunLogDao.upsertLog(
            AgentRunLogsTableCompanion.insert(
              id: id,
              workspaceId: ws,
              ticketId: Value(ticket),
              startedAt: Value(DateTime.utc(2025, 1, 1, 0, minute)),
            ),
          );
      await ticketLog('log-1', 'w-1', 't-1', 1);
      await ticketLog('log-2', 'w-1', 't-1', 2);
      await ticketLog('log-3', 'w-1', 't-2', 3);
      await ticketLog('log-4', 'w-2', 't-1', 4);

      expect(
        (await db.agentRunLogDao.latestLogForTicket('w-1', 't-1'))?.log.id,
        'log-2',
      );
      expect(await db.agentRunLogDao.latestLogForTicket('w-1', 't-9'), isNull);
    });

    test(
      'watchActiveLogsByConversation returns only active (completedAt null)',
      () async {
        await log(id: 'log-1', ws: 'w-1', conversationId: 'conv-1');
        await log(
          id: 'log-2',
          ws: 'w-1',
          conversationId: 'conv-1',
          completedAt: DateTime.utc(2025, 1, 1),
          status: 'completed',
        );
        final rows = await db.agentRunLogDao
            .watchActiveLogsByConversation('w-1', 'conv-1')
            .first;
        expect(rows, hasLength(1));
        expect(rows.first.id, 'log-1');
      },
    );

    test('watchLogsByConversation emits active + completed', () async {
      await log(id: 'log-1', ws: 'w-1', conversationId: 'conv-1');
      await log(
        id: 'log-2',
        ws: 'w-1',
        conversationId: 'conv-1',
        completedAt: DateTime.utc(2025, 1, 1),
      );
      final rows = await db.agentRunLogDao
          .watchLogsByConversation('w-1', 'conv-1')
          .first;
      expect(rows, hasLength(2));
      // oldest started first
      expect(rows.first.id, 'log-1');
    });

    test('getLogById', () async {
      await log(id: 'log-1', ws: 'w-1');
      expect(await db.agentRunLogDao.getLogById('missing'), isNull);
      expect((await db.agentRunLogDao.getLogById('log-1'))?.log.id, 'log-1');
    });

    test('getActiveLogFor returns the newest unfinished run of the role in '
        'the conversation', () async {
      await log(
        id: 'log-old',
        ws: 'w-1',
        conversationId: 'conv-1',
        startedAt: DateTime.utc(2025, 1, 1),
        completedAt: DateTime.utc(2025, 1, 2),
      );
      await log(
        id: 'log-active',
        ws: 'w-1',
        conversationId: 'conv-1',
        startedAt: DateTime.utc(2025, 1, 3),
      );
      await log(
        id: 'log-checker',
        ws: 'w-1',
        runRole: 'checker',
        conversationId: 'conv-1',
        startedAt: DateTime.utc(2025, 1, 4),
      );
      expect(
        (await db.agentRunLogDao.getActiveLogFor('conv-1', 'agent'))?.log.id,
        'log-active',
      );
      expect(
        (await db.agentRunLogDao.getActiveLogFor('conv-1', 'checker'))?.log.id,
        'log-checker',
      );
      expect(
        await db.agentRunLogDao.getActiveLogFor('conv-2', 'agent'),
        isNull,
      );
    });

    test('spentMicrosSince sums the own cost of runs started since', () async {
      Future<void> costed(String id, String ws, DateTime at, int micros) =>
          db.agentRunLogDao.upsertLog(
            AgentRunLogsTableCompanion.insert(
              id: id,
              workspaceId: ws,
              startedAt: Value(at),
              costMicros: Value(micros),
              childCostMicros: Value(micros * 10),
            ),
          );
      await costed('old', 'w-1', DateTime.utc(2025, 1, 1), 5);
      await costed('new-1', 'w-1', DateTime.utc(2025, 2, 1), 7);
      await costed('new-2', 'w-1', DateTime.utc(2025, 2, 2), 11);
      await costed('other', 'w-2', DateTime.utc(2025, 2, 2), 13);
      final since = DateTime.utc(2025, 2).millisecondsSinceEpoch ~/ 1000;
      expect(await db.agentRunLogDao.spentMicrosSince('w-1', since), 18);
      expect(await db.agentRunLogDao.spentMicrosSince('w-3', since), 0);
    });
  });
}
