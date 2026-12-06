import 'package:cc_domain/core/domain/entities/repo.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pull_request.dart';
import 'package:control_center/core/providers/rpc_client_provider.dart';
import 'package:control_center/features/environments/providers/environment_pr_providers.dart';
import 'package:control_center/features/pr_review/presentation/screens/pull_request_detail/pr_worktree_head_follow.dart';
import 'package:control_center/features/pr_review/providers/pr_space_provider.dart';
import 'package:control_center/features/repos/providers/repo_providers.dart';
import 'package:control_center/features/workspaces/providers/workspace_providers.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../../../helpers/active_workspace.dart';
import '../../../../../helpers/fake_rpc_client.dart';
import '../../../../../helpers/test_wrap.dart';

PullRequest _pr(String headSha) => PullRequest(
  id: 7,
  number: 7,
  title: 'Rename the template logger',
  body: '',
  state: PrState.open,
  isDraft: false,
  author: null,
  createdAt: DateTime.utc(2026),
  updatedAt: DateTime.utc(2026),
  repoFullName: 'owner/shop-ui',
  htmlUrl: 'https://example.invalid/owner/shop-ui/pull/7',
  externalId: 'PR_7',
  headSha: headSha,
);

final _repo = Repo(
  id: 'repo-1',
  name: 'owner/shop-ui',
  path: '/repos/owner/shop-ui',
  remoteOwner: 'owner',
  remoteName: 'shop-ui',
  createdAt: DateTime(2024),
  updatedAt: DateTime(2024),
);

void main() {
  late List<Map<String, dynamic>> pulls;
  late Map<String, dynamic> answer;

  /// Pumps the follower over a PR at [headSha]; [spaceId] null is a PR nobody
  /// opened a worktree for.
  Future<void> pump(
    WidgetTester tester, {
    required String headSha,
    required bool diffIsCurrent,
    String? spaceId = 'sp-1',
  }) async {
    final host = FakeRpcHost()
      ..onCall = (op, args) {
        expect(op, 'worktree.syncToPrHead');
        pulls.add(args);
        return answer;
      };
    final rpc = host.client();
    addTearDown(rpc.close);
    final pr = _pr(headSha);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          rpcClientProvider.overrideWithValue(rpc),
          activeWorkspaceIdProvider.overrideWith(
            () => TestActiveWorkspaceId('ws-1'),
          ),
          reposForWorkspaceProvider(
            'ws-1',
          ).overrideWith((ref) => Stream.value([_repo])),
          existingPrSpaceIdProvider(
            PrSpaceKey.of(pr),
          ).overrideWith((ref) => Stream.value(spaceId)),
        ],
        child: testWrap(
          PrWorktreeHeadFollow(
            pr: pr,
            diffIsCurrent: diffIsCurrent,
            child: const Text('diff'),
          ),
        ),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
  }

  setUp(() {
    pulls = [];
    answer = {'ok': true, 'synced': true};
  });

  testWidgets('a current diff pulls the worktree to its head, once', (
    tester,
  ) async {
    await pump(tester, headSha: 'sha-1', diffIsCurrent: true);

    expect(pulls, [
      {'workspace_id': 'ws-1', 'space_id': 'sp-1', 'repo_id': 'repo-1'},
    ]);

    // A rebuild on the same head asks for nothing more.
    await pump(tester, headSha: 'sha-1', diffIsCurrent: true);
    expect(pulls, hasLength(1));
  });

  testWidgets('a diff behind a push holds the worktree until it refreshes', (
    tester,
  ) async {
    await pump(tester, headSha: 'sha-1', diffIsCurrent: true);
    expect(pulls, hasLength(1));

    // The push landed: the chip is up, the diff still shows the old commits.
    await pump(tester, headSha: 'sha-2', diffIsCurrent: false);
    expect(pulls, hasLength(1));

    // Refreshed.
    await pump(tester, headSha: 'sha-2', diffIsCurrent: true);
    expect(pulls, hasLength(2));
  });

  testWidgets('a PR without a worktree is left without one', (tester) async {
    await pump(tester, headSha: 'sha-1', diffIsCurrent: true, spaceId: null);

    expect(pulls, isEmpty);
    expect(find.text('diff'), findsOneWidget);
  });

  testWidgets('uncommitted edits keep the tree and say why', (tester) async {
    answer = {'ok': true, 'synced': false, 'dirty': true};
    await pump(tester, headSha: 'sha-1', diffIsCurrent: true);

    expect(pulls, hasLength(1));
    expect(
      find.text('Commit or discard your changes before syncing'),
      findsOneWidget,
    );
    await tester.pump(const Duration(seconds: 10));
  });
}
