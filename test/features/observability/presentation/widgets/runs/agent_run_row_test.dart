import 'package:cc_data/cc_data.dart' show RemoteAgentRunLogRepository;
import 'package:cc_domain/cc_domain.dart' show RpcErrorCodes;
import 'package:cc_domain/core/domain/entities/agent_run_log.dart';
import 'package:cc_domain/core/domain/value_objects/run_cost.dart';
import 'package:cc_domain/core/domain/value_objects/run_role.dart';
import 'package:cc_rpc/cc_rpc.dart' show RemoteRpcException;
import 'package:control_center/di/providers.dart';
import 'package:control_center/features/messaging/providers/conversation_tree.dart';
import 'package:control_center/features/observability/presentation/widgets/runs/agent_run_row.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/l10n/localizations_loader.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:control_center/shared/utils/failure_message.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:riverpod/misc.dart' show Override;

import '../../../../../helpers/test_wrap.dart';

AgentRunLog _run({
  RunStatus status = RunStatus.completed,
  RunRole runRole = RunRole.agent,
}) => AgentRunLog(
  id: 'run-1',
  workspaceId: 'ws-1',
  spaceId: 'sp-1',
  conversationId: 'conv-2',
  runRole: runRole,
  startedAt: DateTime(2026),
  completedAt: status == RunStatus.running
      ? null
      : DateTime(2026).add(const Duration(seconds: 90)),
  status: status,
  adapter: 'claude',
  modelId: 'opus',
  effort: 'high',
  pid: 42,
  cost: const RunCost(costMicros: 1250000),
);

void main() {
  late AppLocalizations l10n;

  setUpAll(() async {
    l10n = await appLocalizationsDelegate.load(const Locale('en'));
  });

  Future<void> pump(
    WidgetTester tester,
    AgentRunLog run, {
    VoidCallback? onOpen,
    TextDirection? textDirection,
    List<Override> overrides = const [],
  }) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          // The run's conversation is a child: the row names its path.
          spaceConversationPathsProvider.overrideWith(
            (ref, spaceId) => {'conv-2': 'Release prep › Scout'},
          ),
          ...overrides,
        ],
        child: testWrap(
          AgentRunRow(
            log: run,
            workspaceId: 'ws-1',
            where: 'Design',
            onOpen: onOpen ?? () {},
          ),
          textDirection: textDirection,
        ),
      ),
    );
    await tester.pump();
    await tester.pump();
  }

  testWidgets('shows who ran it, where, the model, duration and cost', (
    tester,
  ) async {
    await pump(tester, _run());
    expect(find.text('Release prep › Scout · Design'), findsOneWidget);
    expect(find.text('claude/opus · high'), findsOneWidget);
    expect(find.text(l10n.obsStatusCompleted), findsOneWidget);
    expect(find.text(r'$1.25'), findsOneWidget);
    expect(find.byIcon(AppIcons.circleStop), findsNothing);
  });

  testWidgets('a checker run is labelled as the checker', (tester) async {
    await pump(tester, _run(runRole: RunRole.checker));
    expect(
      find.text('Release prep › Scout · ${l10n.checkerLabel} · Design'),
      findsOneWidget,
    );
  });

  testWidgets('tapping the row opens the run', (tester) async {
    var opened = 0;
    await pump(tester, _run(), onOpen: () => opened++);
    await tester.tap(find.text('Release prep › Scout · Design'));
    expect(opened, 1);
  });

  testWidgets('lays out right to left', (tester) async {
    await pump(tester, _run(), textDirection: TextDirection.rtl);
    expect(tester.takeException(), isNull);
    final who = tester
        .getTopLeft(find.text('Release prep › Scout · Design'))
        .dx;
    final cost = tester.getTopLeft(find.text(r'$1.25')).dx;
    expect(cost, lessThan(who));
  });

  testWidgets('a refused stop is shown, not dropped', (tester) async {
    final refusal = RemoteRpcException(
      RpcErrorCodes.unauthorized,
      'not yours to stop',
    );
    await pump(
      tester,
      _run(status: RunStatus.running),
      overrides: [
        remoteAgentRunLogOpsProvider.overrideWithValue(_RefusingStop(refusal)),
      ],
    );

    await tester.tap(find.byIcon(AppIcons.circleStop));
    await tester.pump();

    expect(tester.takeException(), isNull);
    expect(find.text(failureMessage(l10n, refusal)), findsOneWidget);
    // Lets the toast time out, so no timer outlives the test.
    await tester.pump(const Duration(seconds: 30));
  });
}

/// Refuses every stop with [refusal].
class _RefusingStop extends Fake implements RemoteAgentRunLogRepository {
  _RefusingStop(this.refusal);

  final RemoteRpcException refusal;

  @override
  Future<void> stop(String workspaceId, String runId) async => throw refusal;
}
