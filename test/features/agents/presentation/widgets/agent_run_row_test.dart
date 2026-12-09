import 'package:cc_data/cc_data.dart' show RemoteAgentRunLogRepository;
import 'package:cc_domain/cc_domain.dart' show RpcErrorCodes;
import 'package:cc_domain/core/domain/entities/agent_run_log.dart';
import 'package:cc_rpc/cc_rpc.dart' show RemoteRpcException;
import 'package:control_center/features/agents/presentation/widgets/agent_run_row.dart';
import 'package:control_center/features/agents/providers/agent_providers.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/l10n/localizations_loader.dart';
import 'package:control_center/shared/utils/failure_message.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../../helpers/test_wrap.dart';

void main() {
  late AppLocalizations l10n;

  setUpAll(() async {
    l10n = await appLocalizationsDelegate.load(const Locale('en'));
  });

  testWidgets('a refused stop is shown, not dropped', (tester) async {
    final refusal = RemoteRpcException(
      RpcErrorCodes.unauthorized,
      'not yours to stop',
    );
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          remoteAgentRunLogOpsProvider.overrideWithValue(
            _RefusingStop(refusal),
          ),
        ],
        child: testWrap(
          AgentRunRow(
            log: AgentRunLog(
              id: 'run-1',
              agentId: 'agent-1',
              startedAt: DateTime(2026),
              status: RunStatus.running,
              pid: 42,
            ),
            workspaceId: 'ws-1',
          ),
        ),
      ),
    );
    await tester.pump();

    await tester.tap(find.text(l10n.stop));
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
