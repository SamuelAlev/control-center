import 'package:cc_domain/cc_domain.dart'
    show
        NotFoundException,
        PipelineCapRefusedException,
        RepoOpKind,
        ValidationException,
        WorkspaceMismatchException;
import 'package:cc_domain/core/domain/value_objects/repo_grant_level.dart';
import 'package:cc_domain/core/domain/value_objects/workspace_role.dart';
import 'package:cc_domain/features/messaging/domain/repositories/messaging_repository.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_run.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_run_status.dart';
import 'package:cc_domain/features/pipelines/domain/ports/pipeline_budget_gate.dart';
import 'package:cc_domain/features/pipelines/domain/ports/pipeline_engine_port.dart'
    show kPipelineRequestedByKey;
import 'package:cc_domain/features/pipelines/domain/repositories/pipeline_run_repository.dart';
import 'package:cc_host/cc_host.dart' show RepoOp, RepoOpContext;
import 'package:cc_persistence/cc_persistence.dart';
import 'package:cc_server_core/src/catalog/catalog_wire.dart'
    show pipelineFromWire, pipelineRunToWire, pipelineToWire;
import 'package:cc_server_core/src/catalog/pipeline_run_cap_ops.dart';
import 'package:cc_server_core/src/rpc_exception_mapper.dart';
import 'package:cc_server_core/src/runtime/pipeline_run_cap_store.dart';
import 'package:test/test.dart';

import '../helpers/test_database.dart';

const _ws = 'ws-1';
const _usd = 1000000;
final _t0 = DateTime.utc(2026, 12, 21, 9);

/// One run whose cap, spend and requester a test sets; [getRun] builds the
/// entity from them, so a raise through [_Caps] is what the op reads back.
class _Runs implements PipelineRunRepository {
  String workspaceId = _ws;
  String? requester = 'ada';
  int? cap = 5 * _usd;
  int spent = 5 * _usd;
  bool held = true;
  String? spaceId = 'space-1';
  bool exists = true;

  PipelineRun get run => PipelineRun(
    id: 'run-1',
    pipelineId: 'pipe-1',
    workspaceId: workspaceId,
    status: held ? PipelineRunStatus.suspended : PipelineRunStatus.running,
    triggerPayload: {
      kPipelineRequestedByKey: ?requester,
      'space_id': ?spaceId,
      'repo_id': 'repo-run',
    },
    startedAt: _t0,
    totalCostMicros: spent,
    maxCostMicros: cap,
    state: {if (held) kBudgetHoldStateKey: const <String, Object?>{}},
  );

  @override
  Future<PipelineRun?> getRun(String id) async =>
      exists && id == 'run-1' ? run : null;

  @override
  dynamic noSuchMethod(Invocation invocation) =>
      throw UnsupportedError('${invocation.memberName}');
}

/// The conditional write: moves the cap only from the value it was read at.
class _Caps implements PipelineRunCapStore {
  _Caps(this.runs);

  final _Runs runs;
  final List<(int, int)> writes = [];

  @override
  Future<bool> raiseCap(
    String workspaceId,
    String pipelineRunId, {
    required int fromMicros,
    required int toMicros,
  }) async {
    if (workspaceId != runs.workspaceId || runs.cap != fromMicros) {
      return false;
    }
    runs.cap = toMicros;
    writes.add((fromMicros, toMicros));
    return true;
  }
}

class _Messages implements MessagingRepository {
  final List<({String spaceId, String type, Map<String, dynamic>? metadata})>
  sent = [];

  @override
  Future<String> sendMessage({
    required String workspaceId,
    required String spaceId,
    required String content,
    required String senderId,
    required String senderType,
    String? conversationId,
    String messageType = 'text',
    Map<String, dynamic>? metadata,
    String? id,
  }) async {
    sent.add((spaceId: spaceId, type: messageType, metadata: metadata));
    return 'm-${sent.length}';
  }

  @override
  dynamic noSuchMethod(Invocation invocation) =>
      throw UnsupportedError('${invocation.memberName}');
}

void main() {
  late _Runs runs;
  late _Caps caps;
  late _Messages messages;
  late List<String> resumed;
  late Set<String> noRun;
  late Set<String> noSpace;
  late List<RepoOp> ops;

  setUp(() {
    runs = _Runs();
    caps = _Caps(runs);
    messages = _Messages();
    resumed = [];
    noRun = {};
    noSpace = {};
    ops = buildPipelineRunCapOps(
      runs: runs,
      caps: caps,
      messages: messages,
      resumeHeld: (ws, runId) async {
        resumed.add(runId);
        return true;
      },
      requireRun: (ws, userId, run) async {
        if (noRun.contains(userId)) {
          throw NotFoundException('No pipeline run ${run.id}');
        }
      },
      requireSpace: (ws, userId, spaceId) async {
        if (noSpace.contains(userId)) {
          throw const ValidationException(
            'No access to this space',
            code: 'space_access_denied',
          );
        }
      },
      reposExposedBy: (ws, spaceId) async => ['repo-$spaceId'],
    );
  });

  RepoOp op() => ops.single;

  RepoOpContext ctx({
    Object? from = 5 * _usd,
    Object? to = 8 * _usd,
    String user = 'ada',
    WorkspaceRole role = WorkspaceRole.member,
  }) => RepoOpContext(
    args: {'pipeline_run_id': 'run-1', 'from_micros': from, 'to_micros': to},
    workspaceId: _ws,
    deviceId: 'device-1',
    userId: user,
    role: role,
  );

  Matcher refused(String kind) => throwsA(
    isA<PipelineCapRefusedException>().having((e) => e.code, 'kind', kind),
  );

  test('the pack is raiseCap alone: a mutation for members, with the write '
      "grant on the space's repositories and the run's", () async {
    expect([for (final o in ops) o.name], ['pipeline_run.raiseCap']);
    final raise = op();
    expect(raise.kind, RepoOpKind.mutate);
    expect(raise.minRole, WorkspaceRole.member);
    expect(raise.repoAccess, RepoGrantLevel.write);
    expect(raise.requiredArgs, ['pipeline_run_id', 'from_micros', 'to_micros']);
    expect(await raise.repoAccessVia!(ctx()), ['repo-space-1', 'repo-run']);
  });

  test("the run's requester raises it: the write, a resume, a system row "
      'and the run on the wire', () async {
    final result = await op().handler(ctx());
    expect(caps.writes, [(5 * _usd, 8 * _usd)]);
    expect(resumed, ['run-1']);
    final row = messages.sent.single;
    expect(row.spaceId, 'space-1');
    expect(row.type, 'system');
    expect(row.metadata, {
      'kind': kPipelineCapRaisedRow,
      'pipeline_run_id': 'run-1',
      'old_micros': 5 * _usd,
      'new_micros': 8 * _usd,
      'user_id': 'ada',
    });
    final wire = (result as Map)['pipeline_run'] as Map;
    expect(wire['id'], 'run-1');
    expect(wire['can_raise_cap'], isTrue);
  });

  test('a run with no space posts no row', () async {
    runs.spaceId = null;
    await op().handler(ctx());
    expect(caps.writes, hasLength(1));
    expect(messages.sent, isEmpty);
  });

  group('who may raise it', () {
    test('another member is refused', () async {
      await expectLater(
        op().handler(ctx(user: 'bob')),
        refused(PipelineCapRefusedException.notYoursKind),
      );
      expect(caps.writes, isEmpty);
    });

    test("an admin is refused on a person's run, also once that person "
        'left: the refusal says to cancel it instead', () async {
      await expectLater(
        op().handler(ctx(user: 'root', role: WorkspaceRole.admin)),
        throwsA(
          isA<PipelineCapRefusedException>()
              .having(
                (e) => e.code,
                'kind',
                PipelineCapRefusedException.notYoursKind,
              )
              .having((e) => e.message, 'message', contains('cancel it')),
        ),
      );
      expect(caps.writes, isEmpty);
    });

    test("an admin raises a bot's run; a member does not", () async {
      runs.requester = null;
      await expectLater(
        op().handler(ctx(user: 'bob')),
        refused(PipelineCapRefusedException.notYoursKind),
      );
      await op().handler(ctx(user: 'root', role: WorkspaceRole.admin));
      expect(caps.writes, hasLength(1));
    });

    test('a person who may not see the run, or its space, is refused before '
        'anything is written', () async {
      noRun.add('ada');
      await expectLater(op().handler(ctx()), throwsA(isA<NotFoundException>()));
      noRun.clear();
      noSpace.add('ada');
      await expectLater(
        op().handler(ctx()),
        throwsA(
          isA<ValidationException>().having(
            (e) => e.code,
            'kind',
            'space_access_denied',
          ),
        ),
      );
      await expectLater(op().repoAccessVia!(ctx()), throwsA(anything));
      expect(caps.writes, isEmpty);
    });

    test('a run of another workspace is refused; a missing run is not '
        'found', () async {
      runs.workspaceId = 'ws-2';
      await expectLater(
        op().handler(ctx()),
        throwsA(isA<WorkspaceMismatchException>()),
      );
      runs.exists = false;
      await expectLater(op().handler(ctx()), throwsA(isA<NotFoundException>()));
      expect(caps.writes, isEmpty);
    });
  });

  group('what it may be raised to', () {
    for (final (label, value) in [
      ('lower', 4 * _usd),
      ('equal', 5 * _usd),
      ('not an integer', 6.5 * _usd + 0.5),
      ('a string', '6000000'),
      ('null', null),
      ('zero', 0),
      ('over the ceiling', kPipelineCapMaxMicros + 1),
    ]) {
      test('$label is refused', () async {
        await expectLater(
          op().handler(ctx(to: value)),
          refused(PipelineCapRefusedException.invalidKind),
        );
        expect(caps.writes, isEmpty);
        expect(messages.sent, isEmpty);
      });
    }

    test('below what was spent is refused', () async {
      runs.spent = 9 * _usd;
      await expectLater(
        op().handler(ctx()),
        refused(PipelineCapRefusedException.invalidKind),
      );
    });

    test('the ceiling itself is allowed', () async {
      await op().handler(ctx(to: kPipelineCapMaxMicros));
      expect(runs.cap, kPipelineCapMaxMicros);
    });

    test('a run without a cap has none to raise', () async {
      runs.cap = null;
      await expectLater(
        op().handler(ctx()),
        refused(PipelineCapRefusedException.invalidKind),
      );
    });

    test('a stale from_micros is refused with the stored cap', () async {
      runs.cap = 6 * _usd;
      await expectLater(
        op().handler(ctx()),
        throwsA(
          isA<PipelineCapRefusedException>()
              .having(
                (e) => e.code,
                'kind',
                PipelineCapRefusedException.changedKind,
              )
              .having((e) => e.currentMicros, 'current', 6 * _usd),
        ),
      );
      expect(caps.writes, isEmpty);
    });
  });

  test('two raises from the same cap: one wins, the other is refused with '
      'the fresh value on the wire', () async {
    final results = await Future.wait([
      op()
          .handler(ctx(to: 7 * _usd))
          .then<Object>((v) => v, onError: (Object e) => e),
      op()
          .handler(ctx(to: 9 * _usd))
          .then<Object>((v) => v, onError: (Object e) => e),
    ]);
    final lost = results.whereType<PipelineCapRefusedException>().single;
    expect(lost.code, PipelineCapRefusedException.changedKind);
    expect(lost.currentMicros, runs.cap);
    expect(caps.writes, hasLength(1));
    expect(messages.sent, hasLength(1));
    expect(mapAppExceptionToRpc(lost)!.data, {
      'kind': PipelineCapRefusedException.changedKind,
      'max_cost_micros': runs.cap,
    });
  });

  group('can_raise_cap', () {
    test('per viewer: the requester; an admin only on a bot run', () {
      for (final (requester, userId, isAdmin, expected) in [
        ('ada', 'ada', false, true),
        ('ada', 'root', true, false),
        (null, 'root', true, true),
        (null, 'bob', false, false),
      ]) {
        expect(
          canRaisePipelineCap(
            requester: requester,
            userId: userId,
            isAdmin: isAdmin,
          ),
          expected,
          reason: '$requester/$userId',
        );
      }
    });

    test('a held run carries it on the wire; a run that is not held does '
        'not', () {
      expect(pipelineRunToWireFor(ctx(), runs.run)['can_raise_cap'], isTrue);
      expect(
        pipelineRunToWireFor(ctx(user: 'bob'), runs.run)['can_raise_cap'],
        isFalse,
      );
      runs.held = false;
      expect(
        pipelineRunToWireFor(ctx(), runs.run),
        isNot(contains('can_raise_cap')),
      );
    });

    test('a watch frame gets it per frame, asking the role only for a held '
        'bot run, once per workspace', () async {
      final asked = <String>[];
      Future<bool> isAdminIn(String ws) async {
        asked.add(ws);
        return true;
      }

      Map<String, dynamic> wire(PipelineRun run) => {
        'workspace_id': run.workspaceId,
        'state': run.state,
        'trigger_payload': ?run.triggerPayload,
      };
      final person = await withCanRaiseCap(
        {'run': wire(runs.run)},
        userId: 'root',
        isAdminIn: isAdminIn,
      );
      expect((person['run'] as Map)['can_raise_cap'], isFalse);
      expect(asked, isEmpty);
      runs.requester = null;
      final bot = wire(runs.run);
      runs.held = false;
      final going = wire(runs.run);
      final list = await withCanRaiseCap(
        {
          'runs': [bot, bot, going],
        },
        userId: 'root',
        isAdminIn: isAdminIn,
      );
      final rows = (list['runs'] as List).cast<Map<String, dynamic>>();
      expect(rows[0]['can_raise_cap'], isTrue);
      expect(rows[1]['can_raise_cap'], isTrue);
      expect(rows[2], isNot(contains('can_raise_cap')));
      expect(asked, [_ws]);
    });
  });

  test('a pipeline carries its cap over the wire both ways, and a run shows '
      'its own', () {
    final saved = pipelineFromWire({
      'pipeline_id': 'pipe-1',
      'workspace_id': _ws,
      'name': 'Nightly',
      'max_cost_micros': 7 * _usd,
    });
    expect(saved.maxCostMicros, 7 * _usd);
    expect(pipelineToWire(saved)['max_cost_micros'], 7 * _usd);
    expect(
      pipelineToWire(
        pipelineFromWire({
          'pipeline_id': 'p',
          'workspace_id': _ws,
          'name': 'P',
        }),
      ),
      isNot(contains('max_cost_micros')),
    );
    final run = PipelineRun(
      id: 'run-1',
      pipelineId: 'pipe-1',
      workspaceId: _ws,
      status: PipelineRunStatus.running,
      startedAt: _t0,
      maxCostMicros: 7 * _usd,
    );
    expect(pipelineRunToWire(run)['max_cost_micros'], 7 * _usd);
  });

  group('on the real database', () {
    late GlobalDatabase global;
    late WorkspaceDatabaseManager dbs;
    late PipelineRunRepositoryImpl stored;
    late RepoOp raise;

    setUp(() async {
      global = createTestGlobalDatabase();
      dbs = createTestWorkspaceDatabases(global: global);
      for (final ws in [_ws, 'ws-2']) {
        await seedTestWorkspace(global, dbs, ws);
        // The run's pipeline row is not this test's.
        await dbs.of(ws).customStatement('PRAGMA foreign_keys = OFF');
      }
      stored = PipelineRunRepositoryImpl(dbs, global.workspaceRouteDao);
      for (final ws in [_ws, 'ws-2']) {
        await stored.insertRun(
          PipelineRun(
            id: 'run-$ws',
            pipelineId: 'pipe-1',
            workspaceId: ws,
            status: PipelineRunStatus.suspended,
            triggerPayload: const {kPipelineRequestedByKey: 'ada'},
            startedAt: _t0,
            maxCostMicros: 5 * _usd,
            state: const {kBudgetHoldStateKey: <String, Object?>{}},
          ),
        );
      }
      raise = buildPipelineRunCapOps(
        runs: stored,
        caps: WorkspacePipelineRunCapStore(dbs),
        messages: _Messages(),
        resumeHeld: (ws, runId) async => true,
        requireRun: (ws, userId, run) async {},
        requireSpace: (ws, userId, spaceId) async {},
        reposExposedBy: (ws, spaceId) async => const [],
      ).single;
    });

    tearDown(() async {
      await dbs.closeAll();
      await global.close();
    });

    RepoOpContext raiseCtx(String runId, int from, int to) => RepoOpContext(
      args: {'pipeline_run_id': runId, 'from_micros': from, 'to_micros': to},
      workspaceId: _ws,
      deviceId: 'device-1',
      userId: 'ada',
      role: WorkspaceRole.member,
    );

    test('a raise is stored and read back with the run', () async {
      final out = await raise.handler(raiseCtx('run-$_ws', 5 * _usd, 8 * _usd));
      expect(
        ((out as Map)['pipeline_run'] as Map)['max_cost_micros'],
        8 * _usd,
      );
      expect((await stored.getRun('run-$_ws'))!.maxCostMicros, 8 * _usd);
    });

    test('a stale from_micros is refused with the stored cap', () async {
      await raise.handler(raiseCtx('run-$_ws', 5 * _usd, 8 * _usd));
      await expectLater(
        raise.handler(raiseCtx('run-$_ws', 5 * _usd, 9 * _usd)),
        throwsA(
          isA<PipelineCapRefusedException>()
              .having(
                (e) => e.code,
                'kind',
                PipelineCapRefusedException.changedKind,
              )
              .having((e) => e.currentMicros, 'current', 8 * _usd),
        ),
      );
      expect((await stored.getRun('run-$_ws'))!.maxCostMicros, 8 * _usd);
    });

    test("another workspace's run is not raised from here", () async {
      await expectLater(
        raise.handler(raiseCtx('run-ws-2', 5 * _usd, 8 * _usd)),
        throwsA(isA<WorkspaceMismatchException>()),
      );
      final store = WorkspacePipelineRunCapStore(dbs);
      expect(
        await store.raiseCap(
          _ws,
          'run-ws-2',
          fromMicros: 5 * _usd,
          toMicros: 8 * _usd,
        ),
        isFalse,
      );
      expect((await stored.getRun('run-ws-2'))!.maxCostMicros, 5 * _usd);
    });
  });
}
