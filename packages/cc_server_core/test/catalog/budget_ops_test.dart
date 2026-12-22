import 'dart:async';

import 'package:cc_domain/cc_domain.dart' show RepoOpKind, ValidationException;
import 'package:cc_domain/core/domain/entities/agent_run_log.dart';
import 'package:cc_domain/core/domain/events/agent_events.dart';
import 'package:cc_domain/core/domain/events/domain_event_bus.dart';
import 'package:cc_domain/core/domain/value_objects/run_cost.dart';
import 'package:cc_domain/core/domain/value_objects/run_role.dart';
import 'package:cc_domain/core/domain/value_objects/wake_context.dart';
import 'package:cc_domain/core/domain/value_objects/workspace_role.dart';
import 'package:cc_domain/features/dispatch/domain/entities/wake.dart';
import 'package:cc_domain/features/dispatch/domain/services/wake_admission.dart';
import 'package:cc_domain/features/dispatch/domain/value_objects/run_end_reason.dart';
import 'package:cc_domain/features/dispatch/domain/value_objects/wake_values.dart';
import 'package:cc_domain/features/governance/domain/services/budget_governance_service.dart';
import 'package:cc_host/cc_host.dart';
import 'package:cc_infra/cc_infra.dart' show WakeQueuePorts, WakeQueueService;
import 'package:cc_persistence/cc_persistence.dart';
import 'package:cc_server_core/src/catalog/budget_ops.dart';
import 'package:test/test.dart';

import '../helpers/seed_spaces.dart';
import '../helpers/test_database.dart';

const _ws1 = 'ws-1';
const _ws2 = 'ws-2';

class _NoTimer implements Timer {
  @override
  void cancel() {}

  @override
  bool get isActive => false;

  @override
  int get tick => 0;
}

/// The `budget.*` ops over real workspace databases: the wire shape, the
/// role floors, validation, workspace isolation, the live watch, and the
/// wake queue holding a wake while the limit is spent and delivering it
/// once the limit is raised.
void main() {
  late GlobalDatabase global;
  late WorkspaceDatabaseManager dbs;
  late DaoAgentRunLogRepository runLogs;
  late DomainEventBus bus;
  late BudgetGovernanceService governance;
  late List<RepoOp> ops;
  late List<WatchQuery> watches;
  var now = DateTime.utc(2026, 12, 15, 12);

  setUp(() async {
    now = DateTime.utc(2026, 12, 15, 12);
    global = createTestGlobalDatabase();
    dbs = createTestWorkspaceDatabases(global: global);
    await seedTestWorkspace(global, dbs, _ws1);
    await seedTestWorkspace(global, dbs, _ws2);
    runLogs = DaoAgentRunLogRepository(dbs);
    bus = DomainEventBus();
    governance = BudgetGovernanceService(
      budgetRepository: DaoBudgetPolicyRepository(dbs),
      spendReader: runLogs,
      clock: () => now,
    );
    final pack = buildBudgetOps(governance: governance, eventBus: bus);
    ops = pack.ops;
    watches = pack.watches;
  });

  tearDown(() async {
    bus.dispose();
    await dbs.closeAll();
    await global.close();
  });

  Future<Map<String, Object?>> call(
    String name,
    Map<String, dynamic> args, {
    String ws = _ws1,
  }) async {
    final result = await ops
        .firstWhere((o) => o.name == name)
        .handler(
          RepoOpContext(
            args: args,
            workspaceId: ws,
            deviceId: 'device-1',
            userId: 'user-1',
          ),
        );
    return ((result as Map)['budget'] as Map).cast<String, Object?>();
  }

  Future<void> spend(String ws, String id, int micros) => runLogs.upsert(
    AgentRunLog(
      id: id,
      workspaceId: ws,
      startedAt: now,
      completedAt: now,
      status: RunStatus.completed,
      cost: RunCost(costMicros: micros),
    ),
  );

  test('the pack: a read and a watch for members, a write for admins', () {
    expect(
      [for (final o in ops) o.name],
      ['budget.getForWorkspace', 'budget.setForWorkspace'],
    );
    final get = ops.first;
    final set = ops.last;
    expect(get.kind, RepoOpKind.read);
    expect(get.effectiveMinRole, WorkspaceRole.member);
    expect(set.kind, RepoOpKind.mutate);
    expect(set.effectiveMinRole, WorkspaceRole.admin);
    expect(set.audited, isTrue);
    expect(watches.single.name, 'budget.watchForWorkspace');
    expect(watches.single.minRole, WorkspaceRole.member);
  });

  test('a workspace without a limit reads its spend and no limit', () async {
    await spend(_ws1, 'r1', 1500);
    expect(await call('budget.getForWorkspace', {}), {
      'monthly_micros': null,
      'soft_threshold_percent': 80,
      'hard_stop': true,
      'spent_micros': 1500,
      'month_start': '2026-12-01T00:00:00.000Z',
      'blocked': false,
    });
  });

  test('set, raise and clear the limit', () async {
    await spend(_ws1, 'r1', 3000000);
    final set = await call('budget.setForWorkspace', {
      'monthly_micros': 2000000,
    });
    expect(set['monthly_micros'], 2000000);
    expect(set['blocked'], isTrue);

    final raised = await call('budget.setForWorkspace', {
      'monthly_micros': 5000000,
      'soft_threshold_percent': 50,
    });
    expect(raised['monthly_micros'], 5000000);
    expect(raised['soft_threshold_percent'], 50);
    expect(raised['blocked'], isFalse);

    final cleared = await call('budget.setForWorkspace', {
      'monthly_micros': null,
    });
    expect(cleared['monthly_micros'], isNull);
    expect(await DaoBudgetPolicyRepository(dbs).listPolicies(_ws1), isEmpty);
  });

  test('without the hard stop the limit does not block', () async {
    await spend(_ws1, 'r1', 3000000);
    final set = await call('budget.setForWorkspace', {
      'monthly_micros': 1000000,
      'hard_stop': false,
    });
    expect(set['hard_stop'], isFalse);
    expect(set['blocked'], isFalse);
    expect(await governance.blockFor(_ws1), isNull);
  });

  group('refusals', () {
    for (final (what, args) in [
      ('no monthly_micros', <String, dynamic>{}),
      ('a zero limit', <String, dynamic>{'monthly_micros': 0}),
      ('a negative limit', <String, dynamic>{'monthly_micros': -5}),
      ('a fraction', <String, dynamic>{'monthly_micros': 1.5}),
      ('text', <String, dynamic>{'monthly_micros': '100'}),
      (
        'a limit above the ceiling',
        <String, dynamic>{
          'monthly_micros': BudgetGovernanceService.maxLimitMicros + 1,
        },
      ),
      (
        'a threshold over 100',
        <String, dynamic>{'monthly_micros': 10, 'soft_threshold_percent': 101},
      ),
      (
        'a hard stop that is not a boolean',
        <String, dynamic>{'monthly_micros': 10, 'hard_stop': 'yes'},
      ),
    ]) {
      test(what, () async {
        await expectLater(
          call('budget.setForWorkspace', args),
          throwsA(
            isA<ValidationException>().having(
              (e) => e.code,
              'code',
              workspaceBudgetInvalidKind,
            ),
          ),
        );
        expect(
          await DaoBudgetPolicyRepository(dbs).listPolicies(_ws1),
          isEmpty,
        );
      });
    }
  });

  test('each workspace has its own limit and its own spend', () async {
    await spend(_ws1, 'r1', 100);
    await spend(_ws2, 'r2', 9000000);
    await call('budget.setForWorkspace', {'monthly_micros': 1000000});

    final other = await call('budget.getForWorkspace', {}, ws: _ws2);
    expect(other['monthly_micros'], isNull);
    expect(other['spent_micros'], 9000000);
    expect(await DaoBudgetPolicyRepository(dbs).listPolicies(_ws2), isEmpty);

    final own = await call('budget.getForWorkspace', {});
    expect(own['spent_micros'], 100);
    expect(own['blocked'], isFalse);

    // Clearing in the second workspace leaves the first one's limit.
    await call('budget.setForWorkspace', {'monthly_micros': null}, ws: _ws2);
    expect(
      (await call('budget.getForWorkspace', {}))['monthly_micros'],
      1000000,
    );
  });

  test('the watch sends the budget again when the limit or the spend moves, '
      'and only for its own workspace', () async {
    final frames = <Map<String, Object?>>[];
    final sub = watches.single
        .handler(
          const WatchQueryContext(
            args: {},
            workspaceId: _ws1,
            deviceId: 'device-1',
            userId: 'user-1',
          ),
        )
        .listen(
          (frame) => frames.add(
            ((frame as Map)['budget'] as Map).cast<String, Object?>(),
          ),
        );
    addTearDown(sub.cancel);
    Future<void> settle() async {
      for (var i = 0; i < 50; i++) {
        await Future<void>.delayed(const Duration(milliseconds: 2));
      }
    }

    await settle();
    expect(frames.single['monthly_micros'], isNull);

    await call('budget.setForWorkspace', {'monthly_micros': 1000});
    await settle();
    expect(frames.last['monthly_micros'], 1000);
    final afterSet = frames.length;

    AgentRunSettled settled(String ws, String runId) => AgentRunSettled(
      role: RunRole.agent,
      workspaceId: ws,
      spaceId: null,
      conversationId: null,
      runId: runId,
      status: RunStatus.completed,
      endReason: RunEndReason.completed,
      costMicros: 2000,
      limitResetsAt: null,
      wakeIds: const [],
      requestedByUserId: null,
      wakeReason: null,
      occurredAt: now,
    );

    // Another workspace's run moves nothing here.
    await spend(_ws2, 'r2', 2000);
    bus.publish(settled(_ws2, 'r2'));
    await settle();
    expect(frames, hasLength(afterSet));

    await spend(_ws1, 'r1', 2000);
    bus.publish(settled(_ws1, 'r1'));
    await settle();
    expect(frames.last['spent_micros'], 2000);
    expect(frames.last['blocked'], isTrue);
  });

  group('the wake queue', () {
    late DaoWakeRepository wakes;
    late WakeQueueService queue;
    final dispatched = <String>[];

    Future<void> pump() async {
      for (var i = 0; i < 200; i++) {
        await Future<void>.delayed(Duration.zero);
      }
    }

    setUp(() async {
      dispatched.clear();
      await seedConversation(dbs.of(_ws1), 'conv-1', spaceId: 'sp-1');
      wakes = DaoWakeRepository(dbs, clock: () => now);
      queue = WakeQueueService(
        wakes: wakes,
        runLedger: runLogs,
        eventBus: bus,
        clock: () => now,
        timerFactory: (_, _) => _NoTimer(),
        nonce: () => 'nonce1',
        ports: WakeQueuePorts(
          workspaceActive: (ws) async => ws == _ws1,
          conversationSpace: (ws, conv) async => 'sp-1',
          isChild: (ws, conv) async => false,
          targetRefusal: (ws, conv, role) async => null,
          isMember: (ws, user) async => true,
          takenOver: (ws, space) async => false,
          // What the server wires: the workspace budget's block.
          budgetBlocked: (ws) async => await governance.blockFor(ws) != null,
          liveSessions: (_) => const [],
          hasLiveRun: (ws, conv, handle) async => false,
          dispatch: (run) async {
            final id = 'run-${dispatched.length + 1}';
            dispatched.add(id);
            return id;
          },
          postSystemRow:
              ({
                required String workspaceId,
                required String spaceId,
                required String conversationId,
                required String content,
                required Map<String, Object?> metadata,
              }) async {},
        ),
      );
      await queue.start();
    });

    tearDown(() => queue.stop());

    test('a wake waits while the spend is over the limit and is delivered '
        'once the limit is raised', () async {
      await spend(_ws1, 'r-old', 3000000);
      await call('budget.setForWorkspace', {'monthly_micros': 2000000});

      await queue.enqueue(
        Wake(
          id: 'w1',
          workspaceId: _ws1,
          spaceId: 'sp-1',
          conversationId: 'conv-1',
          reason: WakeReason.schedule,
          payload: 'check the build',
          dedupKey: 'budget-test',
          notBefore: now,
          createdAt: now,
        ),
      );
      // Past the window in which the queue gathers a key's siblings.
      now = now.add(WakeQueueService.quietWindow * 2);
      await queue.tick();
      await pump();

      var wake = (await wakes.getById(_ws1, 'w1'))!;
      expect(wake.state, WakeState.pending);
      expect(wake.stateReason, WakeStateReasons.budgetBlocked);
      expect(dispatched, isEmpty);

      await call('budget.setForWorkspace', {'monthly_micros': 10000000});
      now = now.add(const Duration(minutes: 2));
      await queue.tick();
      await pump();

      wake = (await wakes.getById(_ws1, 'w1'))!;
      expect(wake.state, WakeState.delivered);
      expect(dispatched, ['run-1']);
    });
  });
}
