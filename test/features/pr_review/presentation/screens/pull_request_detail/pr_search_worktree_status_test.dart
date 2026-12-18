import 'dart:async';

import 'package:cc_domain/features/messaging/domain/entities/space.dart';
import 'package:cc_domain/features/messaging/domain/value_objects/space_provisioning_status.dart';
import 'package:control_center/core/providers/rpc_client_provider.dart';
import 'package:control_center/features/messaging/presentation/ide/editor/conversation_pane.dart'
    show SpaceProvisioningBanner;
import 'package:control_center/features/messaging/providers/messaging_providers.dart';
import 'package:control_center/features/pr_review/presentation/screens/pull_request_detail/pr_search_worktree_status.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../../../helpers/active_workspace.dart';
import '../../../../../helpers/fake_rpc_client.dart';
import '../../../../../helpers/test_wrap.dart';

const _ws = kTestWorkspaceId;
const _spaceId = 'pr-space-412';

Space _space(SpaceProvisioningStatus status) => Space(
  id: _spaceId,
  name: 'Review: PR #412',
  workspaceId: _ws,
  createdAt: DateTime.utc(2026),
  updatedAt: DateTime.utc(2026),
  provisioningStatus: status,
);

/// "Search in files" is held back until the PR space's worktree exists: a
/// space `pr.ensureSpace` just created has none, and the server answers a
/// search there with no hits.
void main() {
  late StreamController<List<Space>> spaces;

  tearDown(() => unawaited(spaces.close()));

  Future<void> pump(WidgetTester tester) async {
    spaces = StreamController<List<Space>>();
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          activeWorkspaceIdOverride(),
          rpcClientProvider.overrideWithValue(FakeRpcHost().client()),
          workspaceSpacesProvider.overrideWith((ref, _) => spaces.stream),
        ],
        child: testWrap(
          Consumer(
            builder: (context, ref, _) =>
                prSearchWorktreeStatus(
                  ref,
                  workspaceId: _ws,
                  spaceId: _spaceId,
                ) ??
                const Text('searchable'),
          ),
        ),
      ),
    );
    await tester.pump();
  }

  // The spinner never settles, so step a few frames instead.
  Future<void> frames(WidgetTester tester) async {
    for (var i = 0; i < 5; i++) {
      await tester.pump();
    }
  }

  testWidgets('waits for a space whose row has not arrived', (tester) async {
    await pump(tester);

    expect(find.text('Preparing workspace…'), findsOneWidget);
    expect(find.text('searchable'), findsNothing);
  });

  testWidgets('shows the provisioning strip while the checkout runs, then '
      'lets the search through', (tester) async {
    await pump(tester);
    spaces.add([_space(SpaceProvisioningStatus.provisioning)]);
    await frames(tester);

    expect(find.byType(SpaceProvisioningBanner), findsOneWidget);
    expect(find.text('searchable'), findsNothing);

    spaces.add([_space(SpaceProvisioningStatus.ready)]);
    await frames(tester);

    expect(find.text('searchable'), findsOneWidget);
  });

  testWidgets('a failed checkout keeps the search closed', (tester) async {
    await pump(tester);
    spaces.add([_space(SpaceProvisioningStatus.failed)]);
    await frames(tester);

    expect(find.byType(SpaceProvisioningBanner), findsOneWidget);
    expect(find.text('searchable'), findsNothing);
  });
}
