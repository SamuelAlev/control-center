import 'dart:async';

import 'package:cc_domain/core/domain/entities/isolated_repo.dart';
import 'package:cc_domain/core/domain/entities/repo.dart';
import 'package:cc_domain/core/domain/value_objects/repo_isolation_backend.dart';
import 'package:cc_domain/features/messaging/domain/value_objects/space_provisioning_status.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pr_file.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pull_request.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/core/providers/rpc_client_provider.dart';
import 'package:control_center/features/messaging/presentation/ide/panels/scm_pull_conflict_dialog.dart';
import 'package:control_center/features/messaging/presentation/ide/panels/scm_pull_requests_section.dart';
import 'package:control_center/features/messaging/presentation/ide/panels/scm_repo_menu.dart';
import 'package:control_center/features/messaging/presentation/ide/panels/source_control_panel.dart';
import 'package:control_center/features/messaging/providers/messaging_providers.dart';
import 'package:control_center/features/messaging/providers/repo_changes_provider.dart';
import 'package:control_center/features/messaging/providers/space_stack_provider.dart';
import 'package:control_center/features/messaging/providers/space_worktrees_provider.dart';
import 'package:control_center/features/pr_review/providers/pr_space_provider.dart';
import 'package:control_center/features/repos/providers/repo_providers.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:control_center/shared/widgets/source_control/scm_commit_box.dart';
import 'package:control_center/shared/widgets/source_control/scm_view.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../../../helpers/active_workspace.dart';
import '../../../../../helpers/fake_rpc_client.dart';
import '../../../../../helpers/test_wrap.dart';

class _CommitHost extends FakeRpcHost {
  late final rpc = client();
}

Repo _repo(String id) => Repo(
  id: id,
  name: id,
  path: '/tmp/$id',
  remoteOwner: 'helix',
  remoteName: id,
  createdAt: DateTime.utc(2026),
  updatedAt: DateTime.utc(2026),
);

IsolatedRepo _worktree(String workspace, String space, String repo) =>
    IsolatedRepo(
      id: '$workspace-$space-$repo',
      workspaceId: workspace,
      spaceId: space,
      repoId: repo,
      path: '/tmp/$workspace/$space/$repo',
      branch: 'feature/$space',
      backend: RepoIsolationBackend.rift,
      sourcePath: '/tmp/$repo',
      createdAt: DateTime.utc(2026),
    );

final _staged = PrFile(
  filename: 'changed.txt',
  status: PrFileStatus.modified,
  additions: 1,
  deletions: 0,
  patch: '',
);

Widget _panel(String workspace, String space) => SourceControlPanel(
  workspaceId: workspace,
  spaceId: space,
  onOpenReview: (_) {},
  onViewSource: (_) {},
  onRevertFiles: (_) {},
);

Widget _app(
  Widget child,
  _CommitHost host, {
  TextDirection textDirection = TextDirection.ltr,
}) => ProviderScope(
  overrides: [
    activeWorkspaceIdOverride(),
    rpcClientProvider.overrideWithValue(host.rpc),
    reposForWorkspaceProvider.overrideWith(
      (ref, workspace) => Stream.value([_repo('alpha'), _repo('beta')]),
    ),
    spaceWorktreesProvider.overrideWith(
      (ref, args) async => [
        _worktree(args.workspaceId, args.spaceId, 'alpha'),
        _worktree(args.workspaceId, args.spaceId, 'beta'),
      ],
    ),
    spaceProvisioningStatusProvider.overrideWith(
      (ref, space) => SpaceProvisioningStatus.ready,
    ),
    spaceBranchPullRequestForRepoProvider.overrideWith((ref, key) => null),
    spacePullRequestsProvider.overrideWith((ref, space) => const []),
    repoChangesGroupedProvider.overrideWith(
      (ref, args) async => (
        staged: [_staged],
        unstaged: <PrFile>[],
        hasUpstream: true,
        ahead: 0,
        behind: 0,
        aheadOfBase: 0,
        branch: null,
      ),
    ),
  ],
  child: testWrap(child, textDirection: textDirection),
);

Future<void> _show(WidgetTester tester, _CommitHost host, Widget child) async {
  await tester.pumpWidget(_app(child, host));
  await tester.pump();
  await tester.pump();
}

String _input(WidgetTester tester, int index) => tester
    .widget<EditableText>(find.byType(EditableText).at(index))
    .controller
    .text;

SpaceStackLayer _layer(int position, {int? prNumber}) => SpaceStackLayer(
  repoId: 'alpha',
  position: position,
  branch: position == 0 ? 'feature/base' : 'feature/space-a',
  baseBranch: position == 0 ? 'main' : 'feature/base',
  label: position == 0 ? 'Base' : 'Next',
  current: position == 1,
  prNumber: prNumber,
);

PullRequest _pr(
  int number, {
  String head = 'feature/space-a',
  String repo = 'helix/alpha',
}) => PullRequest(
  id: number,
  number: number,
  title: 'Part $number',
  body: '',
  state: PrState.open,
  isDraft: true,
  author: null,
  createdAt: null,
  updatedAt: null,
  repoFullName: repo,
  htmlUrl: '',
  headRef: head,
);

Widget _stackApp({
  required List<SpaceStackLayer> layers,
  List<PullRequest> pullRequests = const [],
  PullRequest? currentPr,
  bool complete = true,
  _CommitHost? host,
}) => _app(
  ProviderScope(
    overrides: [
      reposForWorkspaceProvider.overrideWith(
        (ref, workspace) => Stream.value([_repo('alpha')]),
      ),
      spaceStackProvider.overrideWith((ref, space) async => layers),
      spacePullRequestsProvider.overrideWith((ref, space) => pullRequests),
      spaceBranchPullRequestsProvider.overrideWith(
        (ref, space) => Stream.value((matches: const [], complete: complete)),
      ),
      spaceBranchPullRequestForRepoProvider.overrideWith(
        (ref, key) => currentPr,
      ),
      repoChangesGroupedProvider.overrideWith(
        (ref, args) async => (
          staged: <PrFile>[],
          unstaged: <PrFile>[],
          hasUpstream: true,
          ahead: 3,
          behind: 0,
          aheadOfBase: 3,
          branch: null,
        ),
      ),
    ],
    child: _panel('workspace-a', 'space-a'),
  ),
  host ??
      (_CommitHost()
        ..onCall = (op, args) => {
          'ok': true,
          'content': '',
          'files': const <Object?>[],
        }),
);

Finder _creationMenu() => find.descendant(
  of: find.byType(ScmPullRequestsSection),
  matching: find.byType(ScmIconAction),
);

void main() {
  testWidgets(
    'conversation commit input survives panel navigation and isolates worktrees',
    (tester) async {
      tester.view.physicalSize = const Size(1500, 1300);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      final host = _CommitHost()
        ..onCall = (op, args) => {
          'ok': true,
          'content': '',
          'files': const <Object?>[],
        };
      await _show(tester, host, _panel('workspace-a', 'space-a'));
      await tester.enterText(find.byType(EditableText).at(0), 'Alpha draft');
      await tester.enterText(find.byType(EditableText).at(1), 'Beta draft');
      await _show(tester, host, const SizedBox.shrink());
      await _show(tester, host, _panel('workspace-a', 'space-a'));
      expect(_input(tester, 0), 'Alpha draft');
      expect(_input(tester, 1), 'Beta draft');

      await _show(tester, host, _panel('workspace-a', 'space-b'));
      expect(_input(tester, 0), isEmpty);
      expect(_input(tester, 1), isEmpty);
      await _show(tester, host, _panel('workspace-b', 'space-a'));
      expect(_input(tester, 0), isEmpty);
      expect(_input(tester, 1), isEmpty);
      await _show(tester, host, _panel('workspace-a', 'space-a'));
      expect(_input(tester, 0), 'Alpha draft');
      expect(_input(tester, 1), 'Beta draft');
    },
  );

  testWidgets(
    'conversation commit retains failures and clears only successful repo',
    (tester) async {
      tester.view.physicalSize = const Size(1500, 1300);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      var committed = false;
      var pushed = false;
      final calls = <Map<String, dynamic>>[];
      final host = _CommitHost()
        ..onCall = (op, args) {
          if (op == 'worktree.commitAndPush') {
            calls.add(args);
            return {'ok': true, 'committed': committed, 'pushed': pushed};
          }
          return {'ok': true, 'content': '', 'files': const <Object?>[]};
        };
      await _show(tester, host, _panel('workspace-a', 'space-a'));
      await tester.enterText(find.byType(EditableText).at(0), 'Alpha draft');
      await tester.enterText(find.byType(EditableText).at(1), 'Beta draft');
      void submit(ScmCommitAction action) => tester
          .widget<ScmCommitBox>(find.byType(ScmCommitBox).first)
          .onAction(action);

      submit(ScmCommitAction.commit);
      await tester.pump();
      await tester.pump();
      expect(_input(tester, 0), 'Alpha draft');
      committed = true;
      submit(ScmCommitAction.commitAndPush);
      await tester.pump();
      await tester.pump();
      expect(_input(tester, 0), 'Alpha draft');
      pushed = true;
      submit(ScmCommitAction.commit);
      await tester.pump();
      await tester.pump();
      expect(_input(tester, 0), isEmpty);
      expect(_input(tester, 1), 'Beta draft');
      expect(calls.map((c) => c['repo_id']), ['alpha', 'alpha', 'alpha']);
      expect(calls.map((c) => c['space_id']), [
        'space-a',
        'space-a',
        'space-a',
      ]);
    },
  );

  group('repository menu', () {
    Future<void> open(WidgetTester tester, [String? submenu]) async {
      await tester.tap(
        find.descendant(
          of: find.byType(ScmRepoMenu).first,
          matching: find.byWidgetPredicate(
            (w) => w is CcIconButton && w.icon == AppIcons.moreHorizontal,
          ),
        ),
      );
      await tester.pumpAndSettle();
      if (submenu != null) {
        // The menu's row, not the commit box's button of the same name.
        await tester.tap(
          find.byWidgetPredicate(
            (w) =>
                w is Text &&
                w.data == submenu &&
                w.overflow == TextOverflow.ellipsis,
          ),
        );
        await tester.pumpAndSettle();
      }
    }

    void wide(WidgetTester tester) {
      tester.view.physicalSize = const Size(1500, 1300);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
    }

    testWidgets('Commit all stages everything, then commits the message', (
      tester,
    ) async {
      wide(tester);
      final calls = <(String, Map<String, dynamic>)>[];
      final host = _CommitHost()
        ..onCall = (op, args) {
          if (op == 'repos.stage' || op == 'worktree.commitAndPush') {
            calls.add((op, args));
          }
          return {
            'ok': true,
            'committed': true,
            'pushed': true,
            'content': '',
            'files': const <Object?>[],
          };
        };
      await _show(tester, host, _panel('workspace-a', 'space-a'));

      // No message yet: the menu says so and commits nothing.
      await open(tester, 'Commit');
      await tester.tap(find.text('Commit all'));
      await tester.pumpAndSettle();
      expect(find.text('Enter a commit message first'), findsOneWidget);
      expect(calls, isEmpty);

      await tester.enterText(find.byType(EditableText).at(0), 'Ship it');
      await open(tester, 'Commit');
      await tester.tap(find.text('Commit all'));
      await tester.pumpAndSettle();
      expect(calls.map((c) => c.$1), ['repos.stage', 'worktree.commitAndPush']);
      expect(calls.first.$2['paths'], isEmpty);
      expect(calls.first.$2['repo_id'], 'alpha');
      expect(calls.last.$2['message'], 'Ship it');
      expect(_input(tester, 0), isEmpty);

      // Commit staged takes the index as it stands.
      calls.clear();
      await tester.enterText(find.byType(EditableText).at(0), 'Again');
      await open(tester, 'Commit');
      await tester.tap(find.text('Commit staged'));
      await tester.pumpAndSettle();
      expect(calls.map((c) => c.$1), ['worktree.commitAndPush']);
    });

    testWidgets('Pull (rebase) pulls without pushing and says what landed', (
      tester,
    ) async {
      wide(tester);
      final pulls = <Map<String, dynamic>>[];
      var answer = <String, dynamic>{'ok': true, 'pulled': true};
      final host = _CommitHost()
        ..onCall = (op, args) {
          if (op == 'worktree.pull') {
            pulls.add(args);
            return answer;
          }
          return {'ok': true, 'content': '', 'files': const <Object?>[]};
        };
      await _show(tester, host, _panel('workspace-a', 'space-a'));
      await open(tester, 'Pull, push');
      await tester.tap(find.text('Pull (rebase)'));
      await tester.pumpAndSettle();
      expect(pulls.single['rebase'], isTrue);
      expect(pulls.single['repo_id'], 'alpha');
      expect(find.text('Pulled'), findsOneWidget);

      answer = {'ok': false, 'reason': 'dirty', 'dirty': true};
      await open(tester);
      await tester.tap(find.text('Pull'));
      await tester.pumpAndSettle();
      expect(pulls.last['rebase'], isFalse);
      expect(find.text('Commit or discard changes first'), findsOneWidget);
    });

    testWidgets('a pull that would conflict offers the conflict choices', (
      tester,
    ) async {
      wide(tester);
      final host = _CommitHost()
        ..onCall = (op, args) => op == 'worktree.pull'
            ? {'ok': false, 'reason': 'conflict', 'conflict': true}
            : {'ok': true, 'content': '', 'files': const <Object?>[]};
      await _show(tester, host, _panel('workspace-a', 'space-a'));
      await open(tester);
      await tester.tap(find.text('Pull'));
      await tester.pumpAndSettle();
      expect(find.byType(ScmPullConflictDialog), findsOneWidget);
    });

    testWidgets('a long branch name shows in full while the header has room, '
        'and refresh is there without a hover', (tester) async {
      wide(tester);
      final host = _CommitHost()
        ..onCall = (op, args) => {
          'ok': true,
          'content': '',
          'files': const <Object?>[],
        };
      const space = 'workspace-projects-and-a-good-deal-more-to-say';
      await _show(tester, host, _panel('workspace-a', space));
      final name = tester.renderObject<RenderParagraph>(
        find.text('feature/$space').first,
      );
      expect(name.didExceedMaxLines, isFalse);
      expect(name.size.width, greaterThan(160));
      // No pointer is over the header.
      expect(
        find
            .byWidgetPredicate(
              (w) => w is CcIconButton && w.icon == AppIcons.refreshCw,
            )
            .hitTestable(),
        findsNWidgets(2),
      );
    });

    testWidgets('the header holds the menu in a narrow side panel', (
      tester,
    ) async {
      final host = _CommitHost()
        ..onCall = (op, args) => {
          'ok': true,
          'content': '',
          'files': const <Object?>[],
        };
      for (final direction in TextDirection.values) {
        await tester.pumpWidget(
          _app(
            Align(
              alignment: AlignmentDirectional.topStart,
              child: SizedBox(
                width: 260,
                child: _panel(
                  'workspace-a',
                  'a-space-with-a-rather-long-name-for-its-branch',
                ),
              ),
            ),
            host,
            textDirection: direction,
          ),
        );
        await tester.pump();
        await tester.pump();
        expect(tester.takeException(), isNull, reason: '$direction');
        expect(find.byType(ScmRepoMenu), findsNWidgets(2));
        final menu = tester.getRect(find.byType(ScmRepoMenu).first);
        final panel = tester.getRect(find.byType(SourceControlPanel));
        expect(panel.width, 260);
        expect(menu.left, greaterThanOrEqualTo(panel.left));
        expect(menu.right, lessThanOrEqualTo(panel.right));
      }
    });
  });

  testWidgets('the branch chip follows a switch made outside the panel', (
    tester,
  ) async {
    // What the server has recorded; its changes read moves it to the branch
    // on disk before it answers.
    var recorded = 'feature/space-a';
    final host = _CommitHost()
      ..onCall = (op, args) => {
        'ok': true,
        'content': '',
        'files': const <Object?>[],
      };
    await tester.pumpWidget(
      _app(
        ProviderScope(
          overrides: [
            reposForWorkspaceProvider.overrideWith(
              (ref, workspace) => Stream.value([_repo('alpha')]),
            ),
            spaceWorktreesProvider.overrideWith(
              (ref, args) async => [
                _worktree(
                  args.workspaceId,
                  args.spaceId,
                  'alpha',
                ).copyWith(branch: recorded),
              ],
            ),
            spaceStackProvider.overrideWith((ref, space) async => const []),
            repoChangesGroupedProvider.overrideWith((ref, args) async {
              recorded = 'fix/agent';
              return (
                staged: <PrFile>[],
                unstaged: <PrFile>[],
                hasUpstream: true,
                ahead: 0,
                behind: 0,
                aheadOfBase: 0,
                branch: 'fix/agent',
              );
            }),
          ],
          child: _panel('workspace-a', 'space-a'),
        ),
        host,
      ),
    );
    await tester.pump();
    await tester.pump();
    await tester.pump();
    await tester.pump();

    expect(find.text('fix/agent'), findsOneWidget);
    expect(find.text('feature/space-a'), findsNothing);
  });

  testWidgets(
    'linked PRs remain available while worktrees load and when none exist',
    (tester) async {
      final worktrees = Completer<List<IsolatedRepo>>();
      final host = _CommitHost();
      await tester.pumpWidget(
        _app(
          ProviderScope(
            overrides: [
              spaceWorktreesProvider.overrideWith(
                (ref, args) => worktrees.future,
              ),
              spaceStackProvider.overrideWith((ref, space) async => const []),
              spacePullRequestsProvider.overrideWith((ref, space) => [_pr(42)]),
            ],
            child: _panel('workspace-a', 'space-a'),
          ),
          host,
        ),
      );
      await tester.pump();

      expect(find.text('#42'), findsOneWidget);
      expect(find.byType(ScmCommitBox), findsNothing);

      worktrees.complete(const []);
      await tester.pumpAndSettle();

      expect(find.text('#42'), findsOneWidget);
      expect(find.byType(ScmCommitBox), findsNothing);
    },
  );

  group('top-level pull request creation', () {
    testWidgets('recorded PRs prevent publishing before snapshots arrive', (
      tester,
    ) async {
      await tester.pumpWidget(
        _stackApp(
          layers: [_layer(1, prNumber: 11), _layer(0, prNumber: 10)],
          currentPr: _pr(11),
          complete: false,
        ),
      );
      await tester.pumpAndSettle();

      expect(_creationMenu(), findsNothing);
    });

    testWidgets('PRs created outside stack.publish count as published parts', (
      tester,
    ) async {
      await tester.pumpWidget(
        _stackApp(
          layers: [_layer(0), _layer(1)],
          pullRequests: [
            _pr(10, head: 'feature/base'),
            _pr(11),
          ],
          currentPr: _pr(11),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('#10'), findsOneWidget);
      expect(find.text('#11'), findsOneWidget);
      expect(_creationMenu(), findsNothing);
    });

    testWidgets('publishing a partial stack removes its creation action', (
      tester,
    ) async {
      final layers = [_layer(0, prNumber: 10), _layer(1)];
      final calls = <Map<String, dynamic>>[];
      final host = _CommitHost()
        ..onCall = (op, args) {
          if (op == 'stack.publish') {
            calls.add(args);
            layers[1] = _layer(1, prNumber: 11);
          }
          return {'ok': true, 'content': '', 'files': const <Object?>[]};
        };
      await tester.pumpWidget(
        _stackApp(
          layers: layers,
          pullRequests: [_pr(10, head: 'feature/base')],
          currentPr: _pr(10, head: 'feature/base'),
          host: host,
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('#10'), findsOneWidget);
      await tester.tap(_creationMenu());
      await tester.pumpAndSettle();
      await tester.tap(find.text('Publish stack'));
      await tester.pumpAndSettle();

      expect(_creationMenu(), findsNothing);
      expect(calls.single['workspace_id'], 'workspace-a');
      expect(calls.single['space_id'], 'space-a');
      expect(calls.single['repo_id'], 'alpha');
    });

    testWidgets(
      'another repo cannot make an unpublished stack look published',
      (tester) async {
        await tester.pumpWidget(
          _stackApp(
            layers: [_layer(0), _layer(1)],
            pullRequests: [
              _pr(10, head: 'feature/base', repo: 'helix/beta'),
              _pr(11, repo: 'helix/beta'),
            ],
          ),
        );
        await tester.pumpAndSettle();

        await tester.tap(_creationMenu());
        await tester.pumpAndSettle();
        expect(find.text('Publish stack'), findsOneWidget);
        expect(find.text('helix/alpha'), findsWidgets);
        expect(find.text('Create pull request'), findsNothing);
      },
    );

    testWidgets('an incomplete lookup is not evidence of unpublished parts', (
      tester,
    ) async {
      await tester.pumpWidget(
        _stackApp(layers: [_layer(0), _layer(1)], complete: false),
      );
      await tester.pumpAndSettle();

      expect(_creationMenu(), findsNothing);
    });

    testWidgets('an existing branch PR prevents duplicate creation', (
      tester,
    ) async {
      await tester.pumpWidget(
        _stackApp(
          layers: [_layer(1, prNumber: 11)],
          currentPr: _pr(11),
          pullRequests: [_pr(11)],
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('#11'), findsOneWidget);
      expect(_creationMenu(), findsNothing);
    });

    testWidgets('a single unpublished branch offers PR creation at the top', (
      tester,
    ) async {
      await tester.pumpWidget(_stackApp(layers: [_layer(1)]));
      await tester.pumpAndSettle();

      expect(
        tester.getTopLeft(_creationMenu()).dy,
        lessThan(tester.getTopLeft(find.byType(ScmCommitBox)).dy),
      );
      await tester.tap(_creationMenu());
      await tester.pumpAndSettle();
      expect(find.text('Create pull request'), findsOneWidget);
      expect(find.text('Publish stack'), findsNothing);
    });
  });
}
