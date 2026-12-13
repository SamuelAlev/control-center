import 'dart:async';

import 'package:cc_domain/features/pipelines/domain/entities/pipeline_run_status.dart';
import 'package:cc_domain/features/pipelines/domain/repositories/pipeline_run_history.dart';
import 'package:cc_domain/features/pipelines/domain/repositories/pipeline_run_repository.dart';
import 'package:control_center/features/pipelines/providers/pipeline_providers.dart';
import 'package:control_center/features/pipelines/providers/pipeline_run_history_providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

const _ws = 'ws-1';

/// Run number [n]: a higher number is a newer run.
PipelineRun _run(
  int n, {
  PipelineRunStatus status = PipelineRunStatus.completed,
}) => PipelineRun(
  id: 'run-$n',
  templateId: 'skill_analysis',
  workspaceId: _ws,
  status: status,
  startedAt: DateTime(2026).add(Duration(seconds: n)),
);

/// Runs [from] down to [to], newest first, as the list reads.
List<PipelineRun> _runs(int from, int to) => [
  for (var n = from; n >= to; n--) _run(n),
];

/// A workspace whose history is runs 1 to the newest: the live list is fed by
/// hand, the pages are cut from the same numbering.
class _Server implements PipelineRunReader, PipelineRunHistoryReader {
  _Server({this.pageSize = 3});

  final int pageSize;

  // Closed in `_harness` tearDown; close_sinks cannot see that lifecycle.
  // ignore: close_sinks
  final live = StreamController<List<PipelineRun>>();
  // ignore: close_sinks
  final counts = StreamController<Map<PipelineRunStatus, int>>();

  /// Runs the pages serve as still running.
  final running = <int>{};
  final requests = <String>[];
  final latest = <String, PipelineRun?>{};
  bool failing = false;

  @override
  Stream<List<PipelineRun>> watchForWorkspace(String workspaceId) =>
      live.stream;

  @override
  Future<PipelineRun?> getRun(String id) async => latest[id];

  @override
  Stream<Map<PipelineRunStatus, int>> watchStatusCounts(String workspaceId) =>
      counts.stream;

  @override
  Future<PipelineRunPage> olderRuns(
    String workspaceId, {
    String? beforeRunId,
    String? cursor,
    Set<PipelineRunStatus> statuses = const {},
  }) async {
    requests.add(cursor ?? 'before:$beforeRunId');
    if (failing) {
      throw StateError('no such op');
    }
    final below = int.parse((cursor ?? beforeRunId!).split('-').last);
    final runs = [
      for (var n = below - 1; n >= 1 && n >= below - pageSize; n--)
        _run(
          n,
          status: running.contains(n)
              ? PipelineRunStatus.running
              : PipelineRunStatus.completed,
        ),
    ];
    final last = below - pageSize;
    return PipelineRunPage(
      runs: runs,
      nextCursor: last > 1 ? 'cursor-$last' : null,
    );
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

({
  _Server server,
  ProviderContainer container,
  List<String> Function([PipelineRunStatus? status]) ids,
})
_harness(WidgetTester tester, {int pageSize = 3}) {
  final server = _Server(pageSize: pageSize);
  final container = ProviderContainer(
    overrides: [
      pipelineRunRepositoryProvider.overrideWithValue(server),
      pipelineRunHistoryReaderProvider.overrideWithValue(server),
    ],
  );
  // Keep the auto-dispose providers alive for the length of the test.
  container
    ..listen(workspacePipelineRunsProvider(_ws), (_, _) {})
    ..listen(pipelineRunHistoryProvider(_ws), (_, _) {});
  addTearDown(() {
    container.dispose();
    server.live.close();
    server.counts.close();
  });
  return (
    server: server,
    container: container,
    ids: ([status]) => [
      for (final run
          in container.read(
                pipelineRunListProvider((workspaceId: _ws, status: status)),
              ) ??
              const <PipelineRun>[])
        run.id,
    ],
  );
}

void main() {
  group('pipelineRunsSlidOut', () {
    test('new runs push the tail out', () {
      expect(pipelineRunsSlidOut(_runs(5, 3), _runs(7, 5)).map((r) => r.id), [
        'run-4',
        'run-3',
      ]);
    });

    test('a wholly replaced list slid out whole', () {
      expect(pipelineRunsSlidOut(_runs(5, 3), _runs(9, 7)).map((r) => r.id), [
        'run-5',
        'run-4',
        'run-3',
      ]);
    });

    test('a status change, or a deleted run, pushes nothing out', () {
      expect(pipelineRunsSlidOut(_runs(5, 3), _runs(5, 3)), isEmpty);
      expect(pipelineRunsSlidOut(_runs(5, 3), _runs(5, 4)), isEmpty);
      expect(pipelineRunsSlidOut(_runs(5, 3), [_run(5), _run(3)]), isEmpty);
    });
  });

  group('runs list with history', () {
    testWidgets('pages older runs in below the live ones, to the end', (
      tester,
    ) async {
      final h = _harness(tester);
      h.server.live.add(_runs(10, 8));
      await tester.pump();
      final history = h.container.read(
        pipelineRunHistoryProvider(_ws).notifier,
      );
      expect(h.ids(), ['run-10', 'run-9', 'run-8']);

      await history.loadOlder(null);
      expect(h.ids().last, 'run-5');
      await history.loadOlder(null);
      await history.loadOlder(null);
      expect(h.ids(), [for (var n = 10; n >= 1; n--) 'run-$n']);
      expect(h.server.requests, ['before:run-8', 'cursor-5', 'cursor-2']);

      // The end is the end: no further request.
      expect(
        h.container.read(pipelineRunHistoryProvider(_ws)).hasMore(null),
        isFalse,
      );
      await history.loadOlder(null);
      expect(h.server.requests, hasLength(3));
    });

    testWidgets('a new run lands on top and nothing drops out below', (
      tester,
    ) async {
      final h = _harness(tester);
      h.server.live.add(_runs(10, 8));
      await tester.pump();
      await h.container
          .read(pipelineRunHistoryProvider(_ws).notifier)
          .loadOlder(null);

      // Two new runs: the live list is still three rows, so 9 and 8 fall
      // off its end. They stay in the list, between the live rows and the
      // page below.
      h.server.live.add(_runs(12, 10));
      await tester.pump();
      expect(h.ids(), [for (var n = 12; n >= 5; n--) 'run-$n']);
    });

    testWidgets('a run that left the live list in flight is read again', (
      tester,
    ) async {
      final h = _harness(tester);
      h.server.live.add([
        _run(10),
        _run(9),
        _run(8, status: PipelineRunStatus.running),
      ]);
      await tester.pump();
      await h.container
          .read(pipelineRunHistoryProvider(_ws).notifier)
          .loadOlder(null);
      h.server.latest['run-8'] = _run(8);
      h.server.live.add(_runs(11, 9));
      await tester.pump();
      await tester.pump();

      final run8 = h.container
          .read(pipelineRunListProvider((workspaceId: _ws, status: null)))!
          .singleWhere((r) => r.id == 'run-8');
      expect(run8.status, PipelineRunStatus.completed);
    });

    testWidgets('a paged-in run that ends is read again, off the counts', (
      tester,
    ) async {
      final h = _harness(tester);
      h.server
        ..running.add(6)
        ..live.add(_runs(10, 8));
      await tester.pump();
      await h.container
          .read(pipelineRunHistoryProvider(_ws).notifier)
          .loadOlder(null);
      PipelineRunStatus statusOf6() => h.container
          .read(pipelineRunListProvider((workspaceId: _ws, status: null)))!
          .singleWhere((r) => r.id == 'run-6')
          .status;
      expect(statusOf6(), PipelineRunStatus.running);

      // It ends below the live rows: none of them changes, the counts do.
      h.server.latest['run-6'] = _run(6);
      h.server.counts.add({PipelineRunStatus.completed: 10});
      await tester.pump();
      await tester.pump();
      expect(statusOf6(), PipelineRunStatus.completed);
    });

    testWidgets('a status filter pages on its own', (tester) async {
      final h = _harness(tester);
      h.server.live.add([
        _run(10),
        _run(9, status: PipelineRunStatus.failed),
        _run(8),
      ]);
      await tester.pump();
      expect(h.ids(PipelineRunStatus.failed), ['run-9']);
      await h.container
          .read(pipelineRunHistoryProvider(_ws).notifier)
          .loadOlder(PipelineRunStatus.failed);
      // The first page starts below the whole live list, not below the
      // last failed row in it.
      expect(h.server.requests, ['before:run-8']);
      expect(h.ids(), ['run-10', 'run-9', 'run-8']);
    });

    testWidgets('a server without history ends the list where it is', (
      tester,
    ) async {
      final h = _harness(tester);
      h.server
        ..failing = true
        ..live.add(_runs(10, 8));
      await tester.pump();
      final history = h.container.read(
        pipelineRunHistoryProvider(_ws).notifier,
      );
      await history.loadOlder(null);
      await history.loadOlder(null);
      expect(h.ids(), ['run-10', 'run-9', 'run-8']);
      expect(h.server.requests, hasLength(1));
    });
  });
}
