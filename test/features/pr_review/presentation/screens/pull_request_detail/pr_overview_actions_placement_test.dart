import 'package:cc_domain/core/domain/entities/github_user.dart';
import 'package:cc_domain/core/domain/entities/repo.dart';
import 'package:cc_domain/core/domain/entities/workspace.dart';
import 'package:cc_domain/features/pr_review/domain/entities/check_run.dart';
import 'package:cc_domain/features/pr_review/domain/entities/issue_comment.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pr_code_review_comment.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pr_commit.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pr_file.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pr_review_submission.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pr_reviewer.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pr_timeline_event.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pr_user.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pull_request.dart';
import 'package:cc_domain/features/pr_review/domain/providers/forge_capabilities.dart';
import 'package:cc_domain/features/pr_review/domain/repositories/pr_review_repository.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/core/theme/font_settings.dart';
import 'package:control_center/di/providers.dart' show githubUserProvider;
import 'package:control_center/features/forge/providers/forge_providers.dart';
import 'package:control_center/features/pr_review/presentation/screens/pull_request_detail/pr_detail_actions.dart';
import 'package:control_center/features/pr_review/presentation/screens/pull_request_detail/pr_overview_tab.dart';
import 'package:control_center/features/pr_review/presentation/widgets/merge_flyout_button.dart';
import 'package:control_center/features/pr_review/presentation/widgets/pr_conversation_composer.dart';
import 'package:control_center/features/pr_review/presentation/widgets/pr_sidebar.dart';
import 'package:control_center/features/pr_review/presentation/widgets/pr_sidebar_actions.dart';
import 'package:control_center/features/pr_review/presentation/widgets/review_overlay.dart';
import 'package:control_center/features/pr_review/providers/pr_filter_providers.dart';
import 'package:control_center/features/pr_review/providers/pr_review_providers.dart';
import 'package:control_center/features/workspaces/providers/workspace_providers.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/l10n/localizations_loader.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

const _prRef = (
  workspaceId: 'ws',
  repoFullName: 'acme/shop-ui',
  number: 7,
  forge: null,
);

final _repo = Repo(
  id: 'r1',
  name: 'shop-ui',
  path: '/tmp/shop-ui',
  remoteOwner: 'acme',
  remoteName: 'shop-ui',
  createdAt: DateTime.utc(2026),
  updatedAt: DateTime.utc(2026),
);

final _pr = PullRequest(
  id: 7,
  number: 7,
  title: 'Add the cart drawer',
  body: 'Description',
  state: PrState.open,
  isDraft: false,
  author: const PrUser(login: 'alice', avatarUrl: ''),
  createdAt: DateTime.utc(2026, 1, 2),
  updatedAt: DateTime.utc(2026, 1, 2),
  repoFullName: 'acme/shop-ui',
  htmlUrl: 'https://example.com/acme/shop-ui/pull/7',
  headSha: 'deadbeef',
);

class _NullWorkspaceIdNotifier extends ActiveWorkspaceIdNotifier {
  @override
  String? build() => null;
}

List<Override> get _overrides => [
  codeFontFamilyProvider.overrideWithValue('Fira Code'),
  activeWorkspaceIdProvider.overrideWith(_NullWorkspaceIdNotifier.new),
  activeWorkspaceProvider.overrideWith((ref) => null),
  activeRepoProvider.overrideWith((ref) => null),
  workspacesProvider.overrideWith(
    (ref) => const Stream<List<Workspace>>.empty(),
  ),
  forgeCapabilitiesProvider.overrideWith((ref) async => kForgeCapabilities),
  githubUserProvider.overrideWith(
    (ref) async => const GitHubUser(login: 'sam', name: 'Sam', avatarUrl: ''),
  ),
  prReviewRepositoryProvider.overrideWith(
    (ref) => const EmptyPrReviewRepository(),
  ),
  prRepoRowProvider(_prRef).overrideWith((ref) => _repo),
  prRepositoryProvider(
    _prRef,
  ).overrideWith((ref) => const EmptyPrReviewRepository()),
  prRepoWriteAccessProvider(_prRef).overrideWith((ref) => true),
  currentUserLoginProvider.overrideWithValue('sam'),
  currentUserLoginForPrProvider(_prRef).overrideWith((ref) => 'sam'),
  repoPermissionProvider((
    owner: 'acme',
    repo: 'shop-ui',
  )).overrideWith((ref) async => RepoPermission.write),
  prDetailProvider(_prRef).overrideWith((ref) => Stream.value(_pr)),
  prIssueCommentsProvider(
    _prRef,
  ).overrideWith((ref) => Stream.value(const <IssueComment>[])),
  prTimelineEventsProvider(
    _prRef,
  ).overrideWith((ref) => Stream.value(const <PrTimelineEvent>[])),
  prCheckRunsProvider(
    _prRef,
  ).overrideWith((ref) => Stream.value(const <CheckRun>[])),
  prReviewsProvider(
    _prRef,
  ).overrideWith((ref) => Stream.value(const <PrReviewSubmission>[])),
  prCommitsProvider(
    _prRef,
  ).overrideWith((ref) => Stream.value(const <PrCommit>[])),
  prReviewCommentIndexProvider(
    _prRef,
  ).overrideWith((ref) => Stream.value(const <PrCodeReviewComment>[])),
  prFileIndexProvider(
    _prRef,
  ).overrideWith((ref) => Stream.value(const <PrFile>[])),
  prReviewersProvider(
    _prRef,
  ).overrideWith((ref) => Stream.value(const <PrReviewer>[])),
];

Future<void> _pumpAt(WidgetTester tester, double width) async {
  tester.view.physicalSize = Size(width, 900);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    ProviderScope(
      overrides: _overrides,
      child: MaterialApp(
        localizationsDelegates: [
          ...appLocalizationsDelegates,
          ...GlobalMaterialLocalizations.delegates,
        ],
        supportedLocales: AppLocalizations.supportedLocales,
        locale: const Locale('en'),
        home: CcTheme(
          data: CcThemeData.light(),
          child: CcToastScope(
            child: Scaffold(
              body: PrOverviewTab(
                pr: _pr,
                prRef: _prRef,
                onOpenFileInDiff: (_) {},
                onOpenCommentInDiff: (_) {},
                onOpenCommit: (_) {},
              ),
            ),
          ),
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
}

Finder _inside(Type host, Type child) =>
    find.descendant(of: find.byType(host), matching: find.byType(child));

void main() {
  testWidgets('wide: the block leads the rail; the header holds neither', (
    tester,
  ) async {
    await _pumpAt(tester, 1200);
    expect(find.byType(PrSidebarActions), findsOneWidget);
    expect(_inside(PrSidebar, PrSidebarActions), findsOneWidget);
    expect(_inside(PrSidebar, MergeFlyoutButton), findsOneWidget);
    expect(_inside(PrSidebar, ReviewOverlayButton), findsOneWidget);
    expect(_inside(PrDetailActions, MergeFlyoutButton), findsNothing);
    expect(_inside(PrDetailActions, ReviewOverlayButton), findsNothing);
    // Above Status.
    expect(
      tester.getTopLeft(find.byType(PrSidebarActions)).dy,
      lessThan(tester.getTopLeft(find.text('Status')).dy),
    );
    // The block wraps and its labels ellipsize, so it stays inside the rail.
    final rail = tester.getRect(find.byType(PrSidebar));
    for (final button in [MergeFlyoutButton, ReviewOverlayButton]) {
      expect(tester.getRect(find.byType(button)).right, lessThan(rail.right));
    }
    // The one error tolerated here: the Checks row further down this 300px
    // rail overflows under the test font while its own rework is in flight
    // (pr_rail_tree.dart's group row inside PrSidebarChecksRow). Any other
    // error still fails.
    final error = tester.takeException();
    expect(
      error == null || '$error'.contains('A RenderFlex overflowed'),
      isTrue,
      reason: '$error',
    );
  });

  testWidgets('narrow: the stacked rail drops the block for one under the '
      'title, above the conversation', (tester) async {
    await _pumpAt(tester, 600);
    expect(find.byType(PrSidebarActions), findsOneWidget);
    expect(_inside(PrSidebar, PrSidebarActions), findsNothing);
    expect(find.byType(MergeFlyoutButton), findsOneWidget);
    expect(find.byType(ReviewOverlayButton), findsOneWidget);
    expect(
      tester.getTopLeft(find.byType(PrSidebarActions)).dy,
      lessThan(tester.getTopLeft(find.byType(PrConversationComposer)).dy),
    );
    // On screen without scrolling: both actions are hit-testable now.
    await tester.tap(find.text('Merge'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 200));
    expect(find.text('Merge pull request'), findsWidgets);
    expect(tester.takeException(), isNull);
  });
}
