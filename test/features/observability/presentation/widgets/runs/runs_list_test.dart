import 'package:cc_data/cc_data.dart' show RpcAgentRunLogRepository;
import 'package:cc_domain/core/domain/entities/agent_run_log.dart';
import 'package:cc_domain/core/domain/value_objects/run_role.dart';
import 'package:cc_domain/features/dispatch/domain/value_objects/run_end_reason.dart';
import 'package:cc_domain/features/messaging/domain/entities/space.dart';
import 'package:control_center/di/providers.dart' show agentRunLogPagerProvider;
import 'package:control_center/features/messaging/providers/messaging_providers.dart';
import 'package:control_center/features/observability/presentation/widgets/runs/agent_run_row.dart';
import 'package:control_center/features/observability/presentation/widgets/runs/runs_list.dart';
import 'package:control_center/features/observability/providers/runs_page_providers.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/l10n/localizations_loader.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../../../helpers/test_wrap.dart';

const _filter = RunsFilter(workspaceId: 'ws-1');

List<AgentRunLog> _runs(int from, int count) => [
  for (var i = from; i < from + count; i++)
    AgentRunLog(
      id: 'run-$i',
      workspaceId: 'ws-1',
      startedAt: DateTime.utc(2026).subtract(Duration(minutes: i)),
      completedAt: DateTime.utc(2026),
      status: RunStatus.completed,
    ),
];

/// Answers page calls in order; records the cursor of each.
class _Pager implements RpcAgentRunLogRepository {
  _Pager(this.answers);

  final List<Object> answers;
  final cursors = <String?>[];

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
    cursors.add(beforeRunId);
    final answer = answers.removeAt(0);
    if (answer is List<AgentRunLog>) {
      return answer;
    }
    throw answer;
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

void main() {
  late AppLocalizations l10n;

  setUpAll(() async {
    l10n = await appLocalizationsDelegate.load(const Locale('en'));
  });

  Future<_Pager> pump(
    WidgetTester tester,
    List<Object> answers, {
    List<AgentRunLog> live = const [],
    TextDirection textDirection = TextDirection.ltr,
  }) async {
    tester.view.physicalSize = const Size(1400, 6000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final pager = _Pager(answers);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          agentRunLogPagerProvider.overrideWithValue(pager),
          runsScopeProvider(_filter).overrideWithValue(AsyncData(live)),
          workspaceSpacesProvider(
            'ws-1',
          ).overrideWith((ref) => Stream.value(const <Space>[])),
        ],
        child: testWrap(
          const RunsList(filter: _filter),
          textDirection: textDirection,
        ),
      ),
    );
    await tester.pump();
    await tester.pump();
    return pager;
  }

  testWidgets('shows a page of runs, then the older ones on request', (
    tester,
  ) async {
    final pager = await pump(tester, [
      _runs(0, kRunsPageSize),
      _runs(kRunsPageSize, 10),
    ]);
    expect(find.byType(AgentRunRow), findsNWidgets(kRunsPageSize));
    expect(find.text(l10n.runsAllLoaded), findsNothing);

    await tester.tap(find.text(l10n.runsLoadOlder));
    await tester.pump();
    await tester.pump();
    expect(pager.cursors, [null, 'run-${kRunsPageSize - 1}']);
    expect(find.byType(AgentRunRow), findsNWidgets(kRunsPageSize + 10));
    expect(find.text(l10n.runsLoadOlder), findsNothing);
    expect(find.text(l10n.runsAllLoaded), findsOneWidget);
  });

  testWidgets('a run that starts while the list is open shows at the top', (
    tester,
  ) async {
    final started = AgentRunLog(
      id: 'run-new',
      workspaceId: 'ws-1',
      startedAt: DateTime.utc(2026, 1, 1, 1),
      status: RunStatus.running,
    );
    await pump(tester, [_runs(0, 3)], live: [started]);
    final rows = tester.widgetList<AgentRunRow>(find.byType(AgentRunRow));
    expect(rows.map((r) => r.log.id), ['run-new', 'run-0', 'run-1', 'run-2']);
  });

  testWidgets('a failed page says so and offers to retry', (tester) async {
    await pump(tester, [
      _runs(0, kRunsPageSize),
      StateError('offline'),
      _runs(kRunsPageSize, 1),
    ]);
    await tester.tap(find.text(l10n.runsLoadOlder));
    await tester.pump();
    await tester.pump();
    expect(find.textContaining('offline'), findsOneWidget);
    expect(find.byType(AgentRunRow), findsNWidgets(kRunsPageSize));

    await tester.tap(find.text(l10n.retry));
    await tester.pump();
    await tester.pump();
    expect(find.byType(AgentRunRow), findsNWidgets(kRunsPageSize + 1));
  });

  testWidgets('a failed first page shows the error', (tester) async {
    await pump(tester, [StateError('offline')]);
    expect(find.textContaining('offline'), findsOneWidget);
    expect(find.byType(AgentRunRow), findsNothing);
  });

  testWidgets('offers the filters', (tester) async {
    await pump(tester, [_runs(0, 2)]);
    // The conversation filter joins once a space is chosen.
    for (final label in [
      l10n.runsFilterSpace,
      l10n.runsFilterRole,
      l10n.runsFilterModel,
      l10n.runsFilterStatus,
      l10n.runsFilterEndReason,
    ]) {
      expect(find.text(label), findsWidgets);
    }
  });

  testWidgets('says so when no run matches', (tester) async {
    await pump(tester, [<AgentRunLog>[]]);
    expect(find.text(l10n.runsEmpty), findsOneWidget);
  });

  testWidgets('lays out right to left', (tester) async {
    await pump(tester, [
      _runs(0, kRunsPageSize),
    ], textDirection: TextDirection.rtl);
    expect(tester.takeException(), isNull);
    expect(find.byType(AgentRunRow), findsNWidgets(kRunsPageSize));
    expect(find.text(l10n.runsLoadOlder), findsOneWidget);
  });
}
