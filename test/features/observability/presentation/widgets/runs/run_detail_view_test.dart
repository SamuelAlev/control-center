import 'package:cc_data/cc_data.dart' show RpcAgentRunLogRepository;
import 'package:cc_domain/core/domain/entities/agent_run_log.dart';
import 'package:cc_domain/core/domain/value_objects/run_role.dart';
import 'package:cc_domain/features/dispatch/domain/value_objects/run_end_reason.dart';
import 'package:cc_domain/features/messaging/domain/entities/space.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/di/providers.dart' show agentRunLogPagerProvider;
import 'package:control_center/features/messaging/providers/conversation_run_tree_provider.dart';
import 'package:control_center/features/messaging/providers/conversation_tree.dart';
import 'package:control_center/features/messaging/providers/messaging_providers.dart';
import 'package:control_center/features/observability/presentation/widgets/runs/agent_run_row.dart';
import 'package:control_center/features/observability/presentation/widgets/runs/run_detail_view.dart';
import 'package:control_center/features/observability/presentation/widgets/runs/run_raw_log.dart';
import 'package:control_center/features/observability/providers/run_activity_providers.dart';
import 'package:control_center/features/observability/providers/runs_page_providers.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/l10n/localizations_loader.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../../../helpers/test_wrap.dart';

const _key = (workspaceId: 'ws-1', runId: 'run-1');

AgentRunLog _run({String? logPath = '/data/logs/run-1.ndjson'}) => AgentRunLog(
  id: 'run-1',
  workspaceId: 'ws-1',
  spaceId: 'sp-1',
  conversationId: 'conv-1',
  parentRunId: 'run-0',
  startedAt: DateTime.utc(2026),
  completedAt: DateTime.utc(2026).add(const Duration(seconds: 90)),
  status: RunStatus.error,
  errorCode: 'rate_limited',
  summary: 'Too many requests',
  endReason: RunEndReason.error,
  adapter: 'claude',
  modelId: 'opus',
  logPath: logPath,
);

AgentRunLog _child() => AgentRunLog(
  id: 'run-2',
  workspaceId: 'ws-1',
  spaceId: 'sp-1',
  conversationId: 'conv-1',
  parentRunId: 'run-1',
  startedAt: DateTime.utc(2026).add(const Duration(seconds: 10)),
  completedAt: DateTime.utc(2026).add(const Duration(seconds: 20)),
  status: RunStatus.completed,
);

/// The server's answer to a page by parent: [_child] under `run-1`.
class _Pager implements RpcAgentRunLogRepository {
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
  }) async => [if (parentRunId == 'run-1') _child()];

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

void main() {
  late AppLocalizations l10n;

  setUpAll(() async {
    l10n = await appLocalizationsDelegate.load(const Locale('en'));
  });

  Future<void> pump(
    WidgetTester tester,
    AgentRunLog? run, {
    TextDirection? textDirection,
  }) async {
    tester.view.physicalSize = const Size(1200, 3000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          runByIdProvider(_key).overrideWith((ref) async => run),
          // The run's conversation is a child: its path names who ran it.
          spaceConversationPathsProvider.overrideWith(
            (ref, spaceId) => {'conv-1': 'Release prep › Scout'},
          ),
          agentRunLogPagerProvider.overrideWithValue(_Pager()),
          conversationRunLogsProvider((
            workspaceId: 'ws-1',
            conversationId: 'conv-1',
          )).overrideWith((ref) => Stream.value([?run])),
          runTranscriptProvider(
            _key,
          ).overrideWith((ref) => const Stream.empty()),
          runRawLogProvider(_key).overrideWith(
            (ref) async => (
              events: [
                {
                  'type': 'event',
                  'eventType': 'error',
                  'ts': '2026-01-01T00:01:30Z',
                  'content': '429 from the provider',
                },
              ],
              truncated: true,
            ),
          ),
          workspaceSpacesProvider(
            'ws-1',
          ).overrideWith((ref) => Stream.value(const <Space>[])),
        ],
        child: testWrap(
          const RunDetailView(
            workspaceId: 'ws-1',
            runId: 'run-1',
            listFilter: RunsFilter(workspaceId: 'ws-1'),
          ),
          textDirection: textDirection,
        ),
      ),
    );
    await tester.pump();
    await tester.pump();
  }

  testWidgets('a failed run shows its error, lineage, log path and raw log', (
    tester,
  ) async {
    await pump(tester, _run());

    // The heading, and the lineage's child run of the same conversation.
    expect(find.text('Release prep › Scout'), findsNWidgets(2));
    // The status badge and the error section both read "Error".
    expect(find.text(l10n.runDetailError), findsNWidgets(2));
    expect(find.byType(CcAlert), findsOneWidget);
    expect(find.text('rate_limited'), findsOneWidget);
    expect(find.text('Too many requests'), findsOneWidget);
    expect(find.text(l10n.runDetailOpenConversation), findsOneWidget);

    // The run that started it, and the one it started.
    expect(find.text(l10n.runDetailParent), findsOneWidget);
    expect(find.text('run-0'), findsOneWidget);
    expect(find.text(l10n.runDetailChildren), findsOneWidget);
    expect(find.byType(AgentRunRow), findsOneWidget);

    expect(find.text('/data/logs/run-1.ndjson'), findsOneWidget);
    expect(find.byType(RunRawLog), findsOneWidget);
    expect(find.text(l10n.runDetailLogTrimmed), findsOneWidget);
    expect(find.textContaining('429 from the provider'), findsOneWidget);
  });

  testWidgets('a run without a log file says so', (tester) async {
    await pump(tester, _run(logPath: null));

    expect(find.text(l10n.runDetailNoLog), findsOneWidget);
    expect(find.byType(RunRawLog), findsNothing);
  });

  testWidgets('an unknown run id is not found, with the way back', (
    tester,
  ) async {
    await pump(tester, null);

    expect(find.text(l10n.runDetailNotFound), findsOneWidget);
    expect(find.text(l10n.runDetailBack), findsOneWidget);
  });

  testWidgets('lays out right to left', (tester) async {
    await pump(tester, _run(), textDirection: TextDirection.rtl);

    expect(find.byType(CcAlert), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
