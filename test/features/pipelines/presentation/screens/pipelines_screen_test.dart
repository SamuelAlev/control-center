import 'dart:async';

import 'package:cc_domain/features/pipelines/domain/entities/pipeline_run_status.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_step_definition.dart';
import 'package:cc_domain/features/pipelines/domain/entities/step_kind.dart';
import 'package:cc_domain/features/pipelines/domain/repositories/pipeline_run_history.dart';
import 'package:control_center/features/pipelines/presentation/screens/pipelines_screen.dart';
import 'package:control_center/features/pipelines/presentation/widgets/pipeline_run_filter_rail.dart';
import 'package:control_center/features/pipelines/presentation/widgets/pipeline_run_row.dart';
import 'package:control_center/features/pipelines/presentation/widgets/pipeline_runs_pane.dart';
import 'package:control_center/features/pipelines/providers/pipeline_providers.dart';
import 'package:control_center/features/workspaces/providers/workspace_providers.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../helpers/test_wrap.dart';

const _workspaceId = 'ws-1';

// ── Test doubles ─────────────────────────────────────────────────────────────

/// A test-only [ActiveWorkspaceIdNotifier] that returns a fixed workspace ID.
class _FixedWorkspaceIdNotifier extends ActiveWorkspaceIdNotifier {
  _FixedWorkspaceIdNotifier(this._id);
  final String _id;

  @override
  String? build() => _id;
}

/// Test-only notifier that reports no active workspace.
class _NullWorkspaceIdNotifier extends ActiveWorkspaceIdNotifier {
  @override
  String? build() => null;
}

/// The run history behind the list: [counts] for the rail (null: the server
/// has not answered), [older] the runs below the live ones, served a page at
/// a time.
class _History implements PipelineRunHistoryReader {
  _History({this.counts, this.older = const []});

  static const _pageSize = 40;

  final Map<PipelineRunStatus, int>? counts;
  final List<PipelineRun> older;
  int requests = 0;

  @override
  Stream<Map<PipelineRunStatus, int>> watchStatusCounts(String workspaceId) =>
      counts == null ? const Stream.empty() : Stream.value(counts!);

  @override
  Future<PipelineRunPage> olderRuns(
    String workspaceId, {
    String? beforeRunId,
    String? cursor,
    Set<PipelineRunStatus> statuses = const {},
  }) async {
    requests++;
    final from = cursor == null ? 0 : int.parse(cursor);
    final matching = [
      for (final run in older)
        if (statuses.isEmpty || statuses.contains(run.status)) run,
    ];
    final end = from + _pageSize;
    return PipelineRunPage(
      runs: matching.skip(from).take(_pageSize).toList(),
      nextCursor: end < matching.length ? '$end' : null,
    );
  }
}

// ── Helpers ────────────────────────────────────────────────────────────────

/// A minimal pipeline run for testing.
PipelineRun _run({
  String id = 'run-1',
  String templateId = 'hello',
  PipelineRunStatus status = PipelineRunStatus.completed,
  DateTime? startedAt,
}) {
  return PipelineRun(
    id: id,
    templateId: templateId,
    workspaceId: _workspaceId,
    status: status,
    startedAt: startedAt ?? DateTime(2026, 1, 1),
  );
}

/// A minimal pipeline definition for template name lookup.
PipelineDefinition _template({
  String templateId = 'hello',
  String name = 'Hello Pipeline',
}) {
  return PipelineDefinition(
    templateId: templateId,
    workspaceId: _workspaceId,
    name: name,
    steps: [
      PipelineStepDefinition(
        id: 'trigger',
        kind: StepKind.trigger,
        bodyKey: 'pipeline.trigger',
      ),
    ],
    isEnabled: true,
  );
}

/// Wraps [PipelinesScreen] with provider overrides.
///
/// [runs] drives [workspacePipelineRunsProvider].
/// [templates] drives [pipelineTemplatesProvider].
/// [workspaceId] drives [activeWorkspaceIdProvider]; pass null for no workspace.
Widget _wrap({
  required AsyncValue<List<PipelineRun>> runs,
  AsyncValue<List<PipelineDefinition>> templates = const AsyncValue.data([]),
  String? workspaceId,
  _History? history,
  Stream<List<PipelineRun>>? liveRuns,
}) {
  final workspaceOverride = workspaceId == null
      ? activeWorkspaceIdProvider.overrideWith(_NullWorkspaceIdNotifier.new)
      : activeWorkspaceIdProvider.overrideWith(
          () => _FixedWorkspaceIdNotifier(workspaceId),
        );

  final overrides = [
    pipelineRunHistoryReaderProvider.overrideWithValue(history ?? _History()),
    workspacePipelineRunsProvider(_workspaceId).overrideWith(
      (ref) =>
          liveRuns ??
          runs.when(
            data: Stream.value,
            loading: () => const Stream.empty(),
            error: (e, _) => Stream.error(e),
          ),
    ),
    pipelineTemplatesProvider(_workspaceId).overrideWith(
      (ref) => templates.when(
        data: Stream.value,
        loading: () => const Stream.empty(),
        error: (e, _) => Stream.error(e),
      ),
    ),
    pipelineClockProvider.overrideWith(
      (ref) => Stream.periodic(const Duration(seconds: 1), (i) => i + 1),
    ),
    workspaceOverride,
  ];

  return ProviderScope(
    overrides: overrides,
    child: testWrap(const PipelinesScreen()),
  );
}

/// Taps the rail entry labelled [label]. Scoped to the rail because a status
/// label ("Running" / "Failed") also appears in the rows' status badges.
Future<void> _tapFilter(WidgetTester tester, String label) async {
  await tester.tap(
    find.descendant(
      of: find.byType(PipelineRunFilterRail),
      matching: find.text(label),
    ),
  );
}

/// The count text rendered beside a rail entry.
Finder _railCount(String count) => find.descendant(
  of: find.byType(PipelineRunFilterRail),
  matching: find.text(count),
);

/// The row for the run with [id].
Finder _runRow(String id) => find.byWidgetPredicate(
  (widget) => widget is PipelineRunRow && widget.run.id == id,
);

/// The runs table's scroll position.
ScrollPosition _runsScroll(WidgetTester tester) {
  return tester
      .state<ScrollableState>(
        find.descendant(
          of: find.byType(CustomScrollView),
          matching: find.byType(Scrollable),
        ),
      )
      .position;
}

/// Jumps to the trailing edge until the window stops growing and the edge
/// has actually been laid out. One jump reveals a page; the next jump is what
/// brings that page's tail on screen.
Future<void> _scrollRunsToEnd(WidgetTester tester) async {
  final position = _runsScroll(tester);
  for (var i = 0; i < 6; i++) {
    final extent = position.maxScrollExtent;
    position.jumpTo(extent);
    await tester.pump();
    await tester.pump();
    if ((position.maxScrollExtent - extent).abs() < 1 &&
        (position.maxScrollExtent - position.pixels).abs() < 1) {
      return;
    }
  }
}

// ── Tests ───────────────────────────────────────────────────────────────────

void main() {
  group('PipelinesScreen', () {
    // ── No workspace ──────────────────────────────────────────────────────

    testWidgets('shows no-active-workspace message when workspaceId is null', (
      tester,
    ) async {
      await tester.pumpWidget(_wrap(runs: const AsyncValue.loading()));
      await tester.pumpAndSettle();

      expect(
        find.text('Select a workspace to view its pipelines'),
        findsOneWidget,
      );
    });

    // ── Loading ───────────────────────────────────────────────────────────

    testWidgets('shows page wrapper with title and run button while loading', (
      tester,
    ) async {
      await tester.pumpWidget(
        _wrap(runs: const AsyncValue.loading(), workspaceId: _workspaceId),
      );
      await tester.pumpAndSettle();

      expect(find.text('Pipelines'), findsOneWidget);
      expect(find.text('Run pipeline'), findsOneWidget);
    });

    // ── Empty list ────────────────────────────────────────────────────────

    testWidgets('shows empty state when no runs exist', (tester) async {
      await tester.pumpWidget(
        _wrap(runs: const AsyncValue.data([]), workspaceId: _workspaceId),
      );
      await tester.pumpAndSettle();

      expect(find.text('No pipeline runs yet'), findsOneWidget);
      expect(find.text("Click 'Run pipeline' to start one."), findsOneWidget);
      expect(find.text('Run pipeline'), findsOneWidget);
    });

    // ── Populated list ────────────────────────────────────────────────────

    testWidgets('shows the filter rail with live counts over a table of runs', (
      tester,
    ) async {
      final runs = [_run(id: 'run-1'), _run(id: 'run-2'), _run(id: 'run-3')];
      final templates = [_template(templateId: 'hello', name: 'Hello')];

      await tester.pumpWidget(
        _wrap(
          runs: AsyncValue.data(runs),
          templates: AsyncValue.data(templates),
          workspaceId: _workspaceId,
        ),
      );
      await tester.pumpAndSettle();

      // Rail entries: all / running / failed, always present.
      expect(
        find.descendant(
          of: find.byType(PipelineRunFilterRail),
          matching: find.text('All'),
        ),
        findsOneWidget,
      );
      expect(_railCount('3'), findsOneWidget);
      expect(_railCount('0'), findsNWidgets(2));

      // One row per run, with the friendly pipeline name and column headers.
      expect(find.byType(PipelineRunRow), findsNWidgets(3));
      expect(find.text('Hello'), findsNWidgets(3));
      expect(find.text('Duration'), findsOneWidget);
      expect(find.text('Started'), findsOneWidget);
    });

    // ── Filtering: Running ────────────────────────────────────────────────

    testWidgets('shows only running runs when the running filter is active', (
      tester,
    ) async {
      final runs = [
        _run(id: 'run-1', status: PipelineRunStatus.completed),
        _run(id: 'run-2', status: PipelineRunStatus.running),
        _run(id: 'run-3', status: PipelineRunStatus.running),
        _run(id: 'run-4', status: PipelineRunStatus.failed),
      ];

      await tester.pumpWidget(
        _wrap(
          runs: AsyncValue.data(runs),
          templates: AsyncValue.data([_template()]),
          workspaceId: _workspaceId,
        ),
      );
      await tester.pumpAndSettle();

      await _tapFilter(tester, 'Running');
      await tester.pumpAndSettle();

      expect(find.byType(PipelineRunRow), findsNWidgets(2));
    });

    // ── Filtering: Failed ─────────────────────────────────────────────────

    testWidgets('shows only failed runs when the failed filter is active', (
      tester,
    ) async {
      final runs = [
        _run(id: 'run-1', status: PipelineRunStatus.completed),
        _run(id: 'run-2', status: PipelineRunStatus.running),
        _run(id: 'run-3', status: PipelineRunStatus.failed),
        _run(id: 'run-4', status: PipelineRunStatus.failed),
      ];

      await tester.pumpWidget(
        _wrap(
          runs: AsyncValue.data(runs),
          templates: AsyncValue.data([_template()]),
          workspaceId: _workspaceId,
        ),
      );
      await tester.pumpAndSettle();

      await _tapFilter(tester, 'Failed');
      await tester.pumpAndSettle();

      expect(find.byType(PipelineRunRow), findsNWidgets(2));
    });

    // ── Filtering: empty result ───────────────────────────────────────────

    testWidgets('shows the empty-filter message when no run matches', (
      tester,
    ) async {
      final runs = [
        _run(id: 'run-1', status: PipelineRunStatus.completed),
        _run(id: 'run-2', status: PipelineRunStatus.completed),
      ];

      await tester.pumpWidget(
        _wrap(
          runs: AsyncValue.data(runs),
          templates: AsyncValue.data([_template()]),
          workspaceId: _workspaceId,
        ),
      );
      await tester.pumpAndSettle();

      await _tapFilter(tester, 'Running');
      await tester.pumpAndSettle();

      expect(find.byType(PipelineRunRow), findsNothing);
      expect(find.text('No runs match this filter'), findsOneWidget);
      // The rail never hides an entry — it is the always-complete triage map.
      expect(find.byType(PipelineRunFilterRail), findsOneWidget);
    });

    // ── Filtering: back to all ────────────────────────────────────────────

    testWidgets('switching back to all shows every run again', (tester) async {
      final runs = [
        _run(id: 'run-1', status: PipelineRunStatus.completed),
        _run(id: 'run-2', status: PipelineRunStatus.failed),
      ];

      await tester.pumpWidget(
        _wrap(
          runs: AsyncValue.data(runs),
          templates: AsyncValue.data([_template()]),
          workspaceId: _workspaceId,
        ),
      );
      await tester.pumpAndSettle();

      await _tapFilter(tester, 'Failed');
      await tester.pumpAndSettle();
      expect(find.byType(PipelineRunRow), findsOneWidget);

      await _tapFilter(tester, 'All');
      await tester.pumpAndSettle();
      expect(find.byType(PipelineRunRow), findsNWidgets(2));
    });

    // ── Infinite scroll ───────────────────────────────────────────────────

    testWidgets('paints the first page and reveals the rest at the end', (
      tester,
    ) async {
      final runs = [
        for (var i = 0; i < kPipelineRunsPageSize + 15; i++) _run(id: 'run-$i'),
      ];
      final lastId = runs.last.id;

      await tester.pumpWidget(
        _wrap(
          runs: AsyncValue.data(runs),
          templates: AsyncValue.data([_template()]),
          workspaceId: _workspaceId,
        ),
      );
      await tester.pumpAndSettle();

      // The rail counts every run. The table's first page does not: the tail
      // is absent until the reader reaches the end and the window grows.
      expect(_railCount('${runs.length}'), findsOneWidget);
      expect(_runRow('run-0'), findsOneWidget);
      expect(_runRow(lastId), findsNothing);

      final position = _runsScroll(tester);
      final firstPageExtent = position.maxScrollExtent;
      await _scrollRunsToEnd(tester);
      expect(
        position.maxScrollExtent,
        greaterThan(firstPageExtent + 200),
        reason: 'reaching the end appends the next page',
      );
      expect(_runRow(lastId), findsOneWidget);
    });

    testWidgets('the rail counts the whole history, not the loaded rows', (
      tester,
    ) async {
      await tester.pumpWidget(
        _wrap(
          runs: AsyncValue.data([
            _run(id: 'a'),
            _run(id: 'b', status: PipelineRunStatus.failed),
          ]),
          workspaceId: _workspaceId,
          history: _History(
            counts: {
              PipelineRunStatus.completed: 9382,
              PipelineRunStatus.failed: 2,
            },
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(_railCount('9.4K'), findsOneWidget);
      expect(_railCount('2'), findsOneWidget);
      // The exact number is still there for a screen reader.
      expect(find.bySemanticsLabel(RegExp(r'All.*9384')), findsOneWidget);
    });

    testWidgets('reaching the end loads the older runs, page after page', (
      tester,
    ) async {
      final live = [for (var i = 0; i < 60; i++) _run(id: 'run-$i')];
      final history = _History(
        counts: {PipelineRunStatus.completed: 150},
        older: [for (var i = 60; i < 150; i++) _run(id: 'run-$i')],
      );
      await tester.pumpWidget(
        _wrap(
          runs: AsyncValue.data(live),
          workspaceId: _workspaceId,
          history: history,
        ),
      );
      await tester.pumpAndSettle();
      expect(history.requests, 0, reason: 'nothing is fetched before the end');

      for (var i = 0; i < 12 && _runRow('run-149').evaluate().isEmpty; i++) {
        await _scrollRunsToEnd(tester);
        await tester.pumpAndSettle();
      }
      expect(_runRow('run-149'), findsOneWidget);
      expect(history.requests, 3);

      // The history is exhausted: resting at the end asks for nothing more.
      await _scrollRunsToEnd(tester);
      await tester.pumpAndSettle();
      expect(history.requests, 3);
    });

    testWidgets('a filter with nothing live still finds its older runs', (
      tester,
    ) async {
      final history = _History(
        counts: {PipelineRunStatus.completed: 3, PipelineRunStatus.failed: 1},
        older: [_run(id: 'old-fail', status: PipelineRunStatus.failed)],
      );
      await tester.pumpWidget(
        _wrap(
          runs: AsyncValue.data([for (var i = 0; i < 3; i++) _run(id: 'r$i')]),
          workspaceId: _workspaceId,
          history: history,
        ),
      );
      await tester.pumpAndSettle();
      await _tapFilter(tester, 'Failed');
      await tester.pumpAndSettle();

      expect(_runRow('old-fail'), findsOneWidget);
    });

    testWidgets('a new run appears on top without a reload', (tester) async {
      final live = StreamController<List<PipelineRun>>();
      addTearDown(live.close);
      await tester.pumpWidget(
        _wrap(
          runs: const AsyncValue.loading(),
          liveRuns: live.stream,
          workspaceId: _workspaceId,
        ),
      );
      final first = [
        for (var i = 0; i < 3; i++)
          _run(id: 'run-$i', startedAt: DateTime(2026, 1, 1, 12, 0, 3 - i)),
      ];
      live.add(first);
      await tester.pumpAndSettle();
      expect(_runRow('fresh'), findsNothing);

      live.add([
        _run(id: 'fresh', startedAt: DateTime(2026, 1, 1, 12, 1)),
        ...first,
      ]);
      await tester.pumpAndSettle();

      expect(
        tester.getTopLeft(_runRow('fresh')).dy,
        lessThan(tester.getTopLeft(_runRow('run-0')).dy),
      );
      expect(_railCount('4'), findsOneWidget);
    });

    testWidgets('a filter change returns the window to the first page', (
      tester,
    ) async {
      final runs = [
        for (var i = 0; i < 10; i++)
          _run(id: 'done-$i', status: PipelineRunStatus.completed),
        for (var i = 0; i < kPipelineRunsPageSize + 10; i++)
          _run(id: 'fail-$i', status: PipelineRunStatus.failed),
      ];

      await tester.pumpWidget(
        _wrap(
          runs: AsyncValue.data(runs),
          templates: AsyncValue.data([_template()]),
          workspaceId: _workspaceId,
        ),
      );
      await tester.pumpAndSettle();

      final position = _runsScroll(tester);
      final firstPageExtent = position.maxScrollExtent;
      await _scrollRunsToEnd(tester);
      expect(_runRow('fail-${kPipelineRunsPageSize + 9}'), findsOneWidget);

      await _tapFilter(tester, 'Failed');
      await tester.pumpAndSettle();

      expect(position.pixels, 0);
      expect(_runRow('fail-0'), findsOneWidget);
      // The filtered list is longer than a page, but the window is the first
      // page again: its extent matches the first page, not the drained list.
      expect(position.maxScrollExtent, closeTo(firstPageExtent, 8));
      expect(_railCount('${kPipelineRunsPageSize + 10}'), findsOneWidget);
    });

    // ── Keyboard ──────────────────────────────────────────────────────────

    bool rowFocused(WidgetTester tester, String id) =>
        tester.widget<PipelineRunRow>(_runRow(id)).focused;

    testWidgets('j/k walk the rows on arrival, and again after a click on the '
        'table once focus went elsewhere', (tester) async {
      final runs = [_run(id: 'run-1'), _run(id: 'run-2'), _run(id: 'run-3')];
      await tester.pumpWidget(
        _wrap(
          runs: AsyncValue.data(runs),
          templates: AsyncValue.data([_template()]),
          workspaceId: _workspaceId,
        ),
      );
      await tester.pumpAndSettle();

      await tester.sendKeyEvent(LogicalKeyboardKey.keyJ);
      await tester.pump();
      expect(rowFocused(tester, 'run-1'), isTrue);
      await tester.sendKeyEvent(LogicalKeyboardKey.keyJ);
      await tester.pump();
      expect(rowFocused(tester, 'run-2'), isTrue);

      // A click on the rail moves focus there, out of the table's reach.
      await _tapFilter(tester, 'All');
      await tester.pumpAndSettle();
      await tester.sendKeyEvent(LogicalKeyboardKey.keyJ);
      await tester.pump();
      expect(rowFocused(tester, 'run-2'), isTrue);

      // A click on the table's empty space below the rows gives it back.
      final table = tester.getRect(find.byType(CustomScrollView));
      await tester.tapAt(table.bottomCenter - const Offset(0, 4));
      await tester.pump();
      await tester.sendKeyEvent(LogicalKeyboardKey.keyK);
      await tester.pump();
      expect(rowFocused(tester, 'run-1'), isTrue);
    });

    testWidgets('the table is no Tab stop of its own: Tab goes to a row', (
      tester,
    ) async {
      final runs = [_run(id: 'run-1'), _run(id: 'run-2')];
      await tester.pumpWidget(
        _wrap(
          runs: AsyncValue.data(runs),
          templates: AsyncValue.data([_template()]),
          workspaceId: _workspaceId,
        ),
      );
      await tester.pumpAndSettle();

      // Shift+Tab from the last row lands on the row before it, never on a
      // node spanning the whole table.
      Focus.of(
        tester.element(
          find
              .descendant(of: _runRow('run-2'), matching: find.byType(Text))
              .first,
        ),
      ).requestFocus();
      await tester.pump();
      await tester.sendKeyDownEvent(LogicalKeyboardKey.shiftLeft);
      await tester.sendKeyEvent(LogicalKeyboardKey.tab);
      await tester.sendKeyUpEvent(LogicalKeyboardKey.shiftLeft);
      await tester.pump();
      final focused = FocusManager.instance.primaryFocus!.context!;
      expect(
        focused.findAncestorWidgetOfExactType<PipelineRunRow>()?.run.id,
        'run-1',
      );
    });
  });
}
