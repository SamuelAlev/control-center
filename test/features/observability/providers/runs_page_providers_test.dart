import 'package:cc_data/cc_data.dart' show RpcAgentRunLogRepository;
import 'package:cc_domain/core/domain/entities/agent_run_log.dart';
import 'package:cc_domain/core/domain/value_objects/run_role.dart';
import 'package:cc_domain/features/dispatch/domain/value_objects/run_end_reason.dart';
import 'package:control_center/di/providers.dart' show agentRunLogPagerProvider;
import 'package:control_center/features/observability/providers/runs_page_providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

AgentRunLog _run(
  String id, {
  RunRole runRole = RunRole.agent,
  int minute = 0,
  RunStatus status = RunStatus.completed,
  RunEndReason? endReason,
  String? modelId,
}) => AgentRunLog(
  id: id,
  runRole: runRole,
  workspaceId: 'ws-1',
  conversationId: 'conv-1',
  startedAt: DateTime.utc(2026, 1, 1, 0, minute),
  status: status,
  endReason: endReason,
  adapter: 'claude',
  modelId: modelId,
);

/// One `agent_run_log.page` call as the pager received it.
typedef _PageCall = ({
  String workspaceId,
  int? limit,
  String? spaceId,
  String? conversationId,
  String? childOf,
  RunRole? runRole,
  String? adapterId,
  String? modelId,
  RunStatus? status,
  RunEndReason? endReason,
  String? parentRunId,
  String? beforeRunId,
});

/// Answers each page call with the next queued answer.
class FakePager implements RpcAgentRunLogRepository {
  final calls = <_PageCall>[];
  final answers = <Object>[];

  @override
  Future<List<AgentRunLog>> page({
    required String workspaceId,
    int? limit,
    String? spaceId,
    String? conversationId,
    String? childOf,
    RunRole? runRole,
    String? adapterId,
    String? modelId,
    RunStatus? status,
    RunEndReason? endReason,
    String? parentRunId,
    String? beforeRunId,
  }) async {
    calls.add((
      workspaceId: workspaceId,
      limit: limit,
      spaceId: spaceId,
      conversationId: conversationId,
      childOf: childOf,
      runRole: runRole,
      adapterId: adapterId,
      modelId: modelId,
      status: status,
      endReason: endReason,
      parentRunId: parentRunId,
      beforeRunId: beforeRunId,
    ));
    final answer = answers.removeAt(0);
    if (answer is List<AgentRunLog>) {
      return answer;
    }
    throw answer;
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

List<AgentRunLog> _page(int from, int count) => [
  for (var i = from; i < from + count; i++) _run('r$i', minute: 59 - i % 60),
];

void main() {
  group('runsFilterOf / runsLocationOf', () {
    test('a filtered location round-trips', () {
      const filter = RunsFilter(
        workspaceId: 'ws-1',
        conversationId: 'conv-1',
        model: 'claude/opus',
        status: RunStatus.error,
        endReason: RunEndReason.silence,
      );
      final uri = Uri.parse(runsLocationOf(filter));
      expect(uri.path, '/workspaces/ws-1/observability/runs');
      expect(runsFilterOf('ws-1', uri), filter);
    });

    test('an unknown status or end reason is dropped', () {
      final uri = Uri.parse('/x?status=nope&ended=nope&role=checker');
      expect(
        runsFilterOf('ws-1', uri),
        const RunsFilter(workspaceId: 'ws-1', role: RunRole.checker),
      );
    });

    test('the scope keeps only the space and conversation', () {
      const filter = RunsFilter(
        workspaceId: 'ws-1',
        spaceId: 's-1',
        status: RunStatus.error,
      );
      expect(
        filter.scope,
        const RunsFilter(workspaceId: 'ws-1', spaceId: 's-1'),
      );
    });

    test('copyWith clears a field given as null', () {
      const filter = RunsFilter(workspaceId: 'ws-1', role: RunRole.checker);
      expect(filter.copyWith({'role': null}).role, isNull);
      expect(filter.copyWith({'model': 'm'}).role, RunRole.checker);
    });
  });

  group('paging', () {
    late FakePager pager;
    late ProviderContainer container;

    ProviderContainer make({List<AgentRunLog> live = const []}) {
      final c = ProviderContainer(
        overrides: [
          agentRunLogPagerProvider.overrideWithValue(pager),
          for (final scope in const [
            RunsFilter(workspaceId: 'ws-1'),
            RunsFilter(workspaceId: 'ws-1', conversationId: 'conv-1'),
            RunsFilter(workspaceId: 'ws-1', spaceId: 's-1'),
            RunsFilter(
              workspaceId: 'ws-1',
              spaceId: 's-1',
              conversationId: 'conv-1',
            ),
          ])
            runsScopeProvider(scope).overrideWithValue(AsyncData(live)),
        ],
      );
      addTearDown(c.dispose);
      return c;
    }

    setUp(() => pager = FakePager());

    test('the filter becomes the request', () async {
      pager.answers.add(<AgentRunLog>[]);
      container = make();
      const filter = RunsFilter(
        workspaceId: 'ws-1',
        spaceId: 's-1',
        conversationId: 'conv-1',
        role: RunRole.checker,
        model: 'openrouter/anthropic/claude',
        status: RunStatus.error,
        endReason: RunEndReason.silence,
      );
      final sub = container.listen(runsListProvider(filter), (_, _) {});
      addTearDown(sub.close);
      await container.read(runsPagesProvider(filter).future);
      final call = pager.calls.single;
      expect(call.workspaceId, 'ws-1');
      expect(call.limit, kRunsPageSize);
      expect(call.spaceId, 's-1');
      expect(call.conversationId, 'conv-1');
      expect(call.runRole, RunRole.checker);
      expect(call.adapterId, 'openrouter');
      expect(call.modelId, 'anthropic/claude');
      expect(call.status, RunStatus.error);
      expect(call.endReason, RunEndReason.silence);
      expect(call.beforeRunId, isNull);
      expect(
        container.read(runsListProvider(filter)).requireValue.done,
        isTrue,
      );
    });

    test('pages with the last run as the cursor until a short page', () async {
      const filter = RunsFilter(workspaceId: 'ws-1');
      pager.answers
        ..add(_page(0, kRunsPageSize))
        ..add(_page(kRunsPageSize, 10));
      container = make();
      final sub = container.listen(runsListProvider(filter), (_, _) {});
      addTearDown(sub.close);
      await container.read(runsPagesProvider(filter).future);
      var view = container.read(runsListProvider(filter)).requireValue;
      expect(view.runs, hasLength(kRunsPageSize));
      expect(view.done, isFalse);

      final notifier = container.read(runsPagesProvider(filter).notifier);
      // A second tap while the page is on its way does nothing.
      await Future.wait([notifier.loadMore(), notifier.loadMore()]);
      expect(pager.calls, hasLength(2));
      expect(pager.calls.last.beforeRunId, 'r${kRunsPageSize - 1}');
      view = container.read(runsListProvider(filter)).requireValue;
      expect(view.runs, hasLength(kRunsPageSize + 10));
      expect(view.done, isTrue);

      await notifier.loadMore();
      expect(pager.calls, hasLength(2));
    });

    test('a failed page keeps the runs and can be fetched again', () async {
      const filter = RunsFilter(workspaceId: 'ws-1');
      pager.answers
        ..add(_page(0, kRunsPageSize))
        ..add(StateError('offline'))
        ..add(_page(kRunsPageSize, 1));
      container = make();
      final sub = container.listen(runsListProvider(filter), (_, _) {});
      addTearDown(sub.close);
      await container.read(runsPagesProvider(filter).future);
      final notifier = container.read(runsPagesProvider(filter).notifier);

      await notifier.loadMore();
      var view = container.read(runsListProvider(filter)).requireValue;
      expect(view.moreError, isA<StateError>());
      expect(view.runs, hasLength(kRunsPageSize));

      await notifier.loadMore();
      view = container.read(runsListProvider(filter)).requireValue;
      expect(view.moreError, isNull);
      expect(view.runs, hasLength(kRunsPageSize + 1));
    });

    test('a failed first page is an error', () async {
      const filter = RunsFilter(workspaceId: 'ws-1');
      pager.answers.add(StateError('offline'));
      container = make();
      final sub = container.listen(runsListProvider(filter), (_, _) {});
      addTearDown(sub.close);
      await expectLater(
        container.read(runsPagesProvider(filter).future),
        throwsStateError,
      );
      expect(container.read(runsListProvider(filter)).hasError, isTrue);
    });

    test('live runs lay over the pages, de-duplicated by id', () async {
      const filter = RunsFilter(workspaceId: 'ws-1');
      final fetched = [
        _run('new', minute: 30, status: RunStatus.running),
        _run('mid', minute: 20),
        _run('old', minute: 10),
      ];
      final live = [
        // A run that started while the page was open.
        _run('newest', minute: 40, status: RunStatus.running),
        // The live copy of a fetched run wins.
        _run('new', minute: 30),
        // Older than the last run fetched: it waits for its page.
        _run('older', minute: 5),
      ];
      expect(
        mergeLiveRuns(
          filter,
          RunsPages(runs: fetched, done: false),
          live,
        ).map((r) => (r.id, r.status)),
        [
          ('newest', RunStatus.running),
          ('new', RunStatus.completed),
          ('mid', RunStatus.completed),
          ('old', RunStatus.completed),
        ],
      );
      // Once every page is in, every live run belongs.
      expect(
        mergeLiveRuns(
          filter,
          RunsPages(runs: fetched, done: true),
          live,
        ).map((r) => r.id),
        ['newest', 'new', 'mid', 'old', 'older'],
      );
    });

    test('a live run that stops passing the filter leaves the list', () {
      const filter = RunsFilter(workspaceId: 'ws-1', status: RunStatus.running);
      final fetched = [
        _run('a', minute: 30, status: RunStatus.running),
        _run('b', minute: 20, status: RunStatus.running),
      ];
      expect(
        mergeLiveRuns(filter, RunsPages(runs: fetched, done: true), [
          _run('a', minute: 30),
          _run('c', minute: 25, status: RunStatus.running),
          _run('d', minute: 26),
        ]).map((r) => r.id),
        ['c', 'b'],
      );
    });

    test(
      'the model menu offers the models in view and the current choice',
      () async {
        const filter = RunsFilter(
          workspaceId: 'ws-1',
          conversationId: 'conv-1',
          model: 'claude/opus',
        );
        const nothingShown = RunsFilter(
          workspaceId: 'ws-1',
          conversationId: 'conv-1',
        );
        pager.answers
          ..add([_run('b', modelId: 'opus')])
          ..add(<AgentRunLog>[]);
        container = make(live: [_run('a', minute: 1)]);
        for (final f in [filter, nothingShown]) {
          final sub = container.listen(runsFilterValuesProvider(f), (_, _) {});
          addTearDown(sub.close);
          await container.read(runsPagesProvider(f).future);
        }
        final values = container.read(runsFilterValuesProvider(filter));
        expect(values.models, ['claude', 'claude/opus']);
      },
    );

    test('the children of a conversation are asked of the server', () async {
      pager.answers.add(<AgentRunLog>[]);
      container = make();
      const filter = RunsFilter(workspaceId: 'ws-1', childOf: 'root-1');
      final sub = container.listen(runsListProvider(filter), (_, _) {});
      addTearDown(sub.close);
      await container.read(runsPagesProvider(filter).future);
      expect(pager.calls.single.childOf, 'root-1');
      expect(pager.calls.single.conversationId, isNull);
    });

    test("a run's children come from the server by parent", () async {
      // Outside a conversation: no live window to lay over the children.
      final parent = AgentRunLog(
        id: 'p',
        workspaceId: 'ws-1',
        startedAt: DateTime.utc(2026),
        status: RunStatus.completed,
      );
      pager.answers.add([_run('c2', minute: 3), _run('c1', minute: 2)]);
      container = make();
      final sub = container.listen(runChildrenProvider(parent), (_, _) {});
      addTearDown(sub.close);
      for (var i = 0; i < 5; i++) {
        await Future<void>.delayed(Duration.zero);
      }
      expect(pager.calls.single.parentRunId, 'p');
      expect(pager.calls.single.limit, kRunChildrenLimit);
      expect(container.read(runChildrenProvider(parent)).map((r) => r.id), [
        'c1',
        'c2',
      ]);
    });
  });
}
