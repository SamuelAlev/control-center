import 'package:cc_domain/core/domain/entities/repo.dart';
import 'package:cc_domain/core/domain/value_objects/forge_host.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pr_review_submission.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pr_reviewer.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pr_user.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pull_request.dart';
import 'package:cc_domain/features/pr_review/domain/providers/forge_capabilities.dart';
import 'package:cc_domain/features/pr_review/domain/repositories/pr_review_repository.dart';
import 'package:cc_domain/features/pr_review/domain/value_objects/pending_review_comment.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/forge/providers/forge_providers.dart';
import 'package:control_center/features/pr_review/presentation/widgets/pr_reviewers_section.dart';
import 'package:control_center/features/pr_review/presentation/widgets/pr_reviewers_tree.dart';
import 'package:control_center/features/pr_review/providers/pr_filter_providers.dart';
import 'package:control_center/features/pr_review/providers/pr_review_providers.dart';
import 'package:control_center/features/workspaces/providers/workspace_providers.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/l10n/localizations_loader.dart';
import 'package:control_center/shared/widgets/github_user_hover_target.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

const _prRef = (
  workspaceId: 'ws',
  repoFullName: 'owner/repo',
  number: 42,
  forge: null,
);

final _repoRow = Repo(
  id: 'repo-1',
  name: 'repo',
  path: '/tmp/repo',
  remoteOwner: 'owner',
  remoteName: 'repo',
  createdAt: DateTime.utc(2026),
  updatedAt: DateTime.utc(2026),
  forge: ForgeHost.github,
);

PullRequest _pr({
  PrState state = PrState.open,
  bool isDraft = false,
  String author = 'author',
}) => PullRequest(
  id: 42,
  number: 42,
  title: 'Test PR',
  body: '',
  state: state,
  isDraft: isDraft,
  author: PrUser(login: author, avatarUrl: ''),
  createdAt: DateTime(2024),
  updatedAt: DateTime(2024),
  repoFullName: 'owner/repo',
  htmlUrl: '',
);

PrUserReviewer _person(
  String login, [
  PrReviewSubmissionState state = PrReviewSubmissionState.pending,
]) => PrUserReviewer(
  user: PrUser(login: login, avatarUrl: ''),
  isBot: false,
  isCodeOwner: false,
  awaitsReady: false,
  state: state,
);

PrUserReviewer _bot(
  String login, [
  PrReviewSubmissionState state = PrReviewSubmissionState.commented,
]) => PrUserReviewer(
  user: PrUser(login: login, avatarUrl: ''),
  isBot: true,
  isCodeOwner: false,
  awaitsReady: false,
  state: state,
);

class _RecordingRepo extends EmptyPrReviewRepository {
  final events = <String>[];
  Object? failWith;

  @override
  Future<void> submitReview({
    required int prNumber,
    required String event,
    String? body,
    List<PendingReviewComment> comments = const [],
  }) async {
    if (failWith != null) {
      throw failWith!;
    }
    events.add(event);
  }
}

ProviderContainer _container({
  required List<PrReviewer> reviewers,
  required PullRequest pr,
  String viewer = 'me',
  PrReviewRepository? repo = const EmptyPrReviewRepository(),
}) {
  final container = ProviderContainer(
    overrides: [
      currentUserLoginProvider.overrideWith((ref) => viewer),
      currentUserLoginForPrProvider(_prRef).overrideWith((ref) => viewer),
      activeWorkspaceProvider.overrideWith((ref) => null),
      activeRepoProvider.overrideWith((ref) => null),
      prReviewRepositoryProvider.overrideWith(
        (ref) => const EmptyPrReviewRepository(),
      ),
      prRepoRowProvider(_prRef).overrideWith((ref) => _repoRow),
      prRepositoryProvider(_prRef).overrideWith((ref) => repo),
      forgeCapabilitiesProvider.overrideWith((ref) async => kForgeCapabilities),
      prDetailProvider(_prRef).overrideWith((ref) => Stream.value(pr)),
      prReviewersProvider(
        _prRef,
      ).overrideWith((ref) => Stream<List<PrReviewer>>.value(reviewers)),
    ],
  );
  addTearDown(container.dispose);
  return container;
}

/// The section as the rail mounts it: it rebuilds with the optimistic verdict
/// the way the overview tab feeds it to the sidebar.
Widget _app(
  ProviderContainer container,
  PullRequest pr, {
  TextDirection direction = TextDirection.ltr,
}) {
  return UncontrolledProviderScope(
    container: container,
    child: MaterialApp(
      localizationsDelegates: [
        ...appLocalizationsDelegates,
        ...GlobalMaterialLocalizations.delegates,
      ],
      supportedLocales: AppLocalizations.supportedLocales,
      locale: const Locale('en'),
      home: Directionality(
        textDirection: direction,
        child: CcTheme(
          data: CcThemeData.light(),
          child: CcToastScope(
            child: Scaffold(
              body: SizedBox(
                width: 320,
                child: Consumer(
                  builder: (context, ref, _) => PrReviewersSection(
                    pr: pr,
                    prRef: _prRef,
                    canEdit: false,
                    optimisticMyState: ref.watch(
                      prOptimisticReviewStateProvider.select((m) => m[_prRef]),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    ),
  );
}

Future<void> _pump(
  WidgetTester tester,
  ProviderContainer container,
  PullRequest pr, {
  TextDirection direction = TextDirection.ltr,
}) async {
  // A fresh tree per container: a scope does not swap its container.
  await tester.pumpWidget(const SizedBox.shrink());
  await tester.pumpWidget(_app(container, pr, direction: direction));
  await tester.pumpAndSettle(const Duration(seconds: 1));
}

void main() {
  group('rollUpReviewStates', () {
    test('a change request outweighs everything', () {
      expect(
        rollUpReviewStates(const [
          PrReviewSubmissionState.approved,
          PrReviewSubmissionState.pending,
          PrReviewSubmissionState.changesRequested,
        ]),
        PrReviewSubmissionState.changesRequested,
      );
    });

    test('is never approved while someone is still pending', () {
      expect(
        rollUpReviewStates(const [
          PrReviewSubmissionState.approved,
          PrReviewSubmissionState.pending,
        ]),
        PrReviewSubmissionState.pending,
      );
    });

    test('approved once nobody is waiting and one approved', () {
      expect(
        rollUpReviewStates(const [
          PrReviewSubmissionState.approved,
          PrReviewSubmissionState.commented,
        ]),
        PrReviewSubmissionState.approved,
      );
      expect(
        rollUpReviewStates(const [PrReviewSubmissionState.commented]),
        PrReviewSubmissionState.commented,
      );
    });
  });

  group('grouping', () {
    testWidgets('splits people and teams from agents', (tester) async {
      final pr = _pr();
      final container = _container(
        pr: pr,
        reviewers: [
          _person('alice', PrReviewSubmissionState.approved),
          _bot('review-helper'),
          const PrTeamReviewer(
            name: 'Platform',
            slug: 'platform',
            isCodeOwner: false,
            awaitsReady: false,
            state: PrReviewSubmissionState.pending,
          ),
        ],
      );
      await _pump(tester, container, pr);

      final peopleY = tester.getTopLeft(find.text('People')).dy;
      final agentsY = tester.getTopLeft(find.text('Agents')).dy;
      double y(String text) => tester.getTopLeft(find.text(text)).dy;
      expect(y('alice'), greaterThan(peopleY));
      expect(y('Platform'), greaterThan(peopleY));
      expect(y('alice'), lessThan(agentsY));
      expect(y('Platform'), lessThan(agentsY));
      expect(y('review-helper'), greaterThan(agentsY));
      // The section count is still every reviewer.
      expect(find.text('3'), findsOneWidget);
    });

    testWidgets('leaves out a group with no members', (tester) async {
      final pr = _pr();
      var container = _container(pr: pr, reviewers: [_person('alice')]);
      await _pump(tester, container, pr);
      expect(find.text('People'), findsOneWidget);
      expect(find.text('Agents'), findsNothing);

      container = _container(pr: pr, reviewers: [_bot('review-helper')]);
      await _pump(tester, container, pr);
      expect(find.text('People'), findsNothing);
      expect(find.text('Agents'), findsOneWidget);
    });

    testWidgets('the group circle says the group verdict', (tester) async {
      final pr = _pr();
      final container = _container(
        pr: pr,
        reviewers: [
          _person('alice', PrReviewSubmissionState.approved),
          _person('bob'),
          _bot('review-helper', PrReviewSubmissionState.approved),
        ],
      );
      final handle = tester.ensureSemantics();
      await _pump(tester, container, pr);
      expect(find.bySemanticsLabel('People, Review requested'), findsOneWidget);
      expect(find.bySemanticsLabel('Agents, Approved'), findsOneWidget);
      handle.dispose();
    });

    testWidgets('a bot row hands the hover card the bot fact and avatar', (
      tester,
    ) async {
      final pr = _pr();
      final container = _container(
        pr: pr,
        reviewers: [
          _person('alice'),
          const PrUserReviewer(
            user: PrUser(login: 'review-helper', avatarUrl: 'https://a/1'),
            isBot: true,
            isCodeOwner: false,
            awaitsReady: false,
            state: PrReviewSubmissionState.commented,
          ),
        ],
      );
      await _pump(tester, container, pr);
      GitHubUserHoverTarget targetOf(String text) =>
          tester.widget<GitHubUserHoverTarget>(
            find.ancestor(
              of: find.text(text),
              matching: find.byType(GitHubUserHoverTarget),
            ),
          );
      expect(targetOf('review-helper').isBot, isTrue);
      expect(targetOf('review-helper').avatarUrl, 'https://a/1');
      expect(targetOf('alice').isBot, isFalse);
    });

    testWidgets('mirrors under RTL: child rows line up under the label', (
      tester,
    ) async {
      final pr = _pr();
      for (final direction in TextDirection.values) {
        final container = _container(pr: pr, reviewers: [_person('alice')]);
        await _pump(tester, container, pr, direction: direction);
        final label = tester.getRect(find.text('People'));
        // The avatar starts the child row's content.
        final avatar = tester.getRect(
          find
              .ancestor(of: find.text('alice'), matching: find.byType(Row))
              .first,
        );
        if (direction == TextDirection.ltr) {
          expect(avatar.left, closeTo(label.left, 0.5));
        } else {
          expect(avatar.right, closeTo(label.right, 0.5));
        }
      }
    });
  });

  group('quick approve', () {
    final cases =
        <
          ({
            String reason,
            PullRequest pr,
            List<PrReviewer> reviewers,
            String viewer,
            bool hasRepo,
            bool visible,
          })
        >[
          (
            reason: 'own pending row on an open PR',
            pr: _pr(),
            reviewers: [_person('me'), _person('alice')],
            viewer: 'me',
            hasRepo: true,
            visible: true,
          ),
          (
            reason: 'viewer login differs only in case',
            pr: _pr(),
            reviewers: [_person('Me', PrReviewSubmissionState.commented)],
            viewer: 'me',
            hasRepo: true,
            visible: true,
          ),
          (
            reason: 'already approved',
            pr: _pr(),
            reviewers: [_person('me', PrReviewSubmissionState.approved)],
            viewer: 'me',
            hasRepo: true,
            visible: false,
          ),
          (
            reason: 'viewer is the author',
            pr: _pr(author: 'me'),
            reviewers: [_person('me')],
            viewer: 'me',
            hasRepo: true,
            visible: false,
          ),
          (
            reason: 'PR closed',
            pr: _pr(state: PrState.closed),
            reviewers: [_person('me')],
            viewer: 'me',
            hasRepo: true,
            visible: false,
          ),
          (
            reason: 'PR merged',
            pr: _pr(state: PrState.merged),
            reviewers: [_person('me')],
            viewer: 'me',
            hasRepo: true,
            visible: false,
          ),
          (
            reason: 'draft',
            pr: _pr(isDraft: true),
            reviewers: [_person('me')],
            viewer: 'me',
            hasRepo: true,
            visible: false,
          ),
          (
            reason: 'no repository to submit through',
            pr: _pr(),
            reviewers: [_person('me')],
            viewer: 'me',
            hasRepo: false,
            visible: false,
          ),
          (
            reason: 'viewer unknown',
            pr: _pr(),
            reviewers: [_person('me')],
            viewer: '',
            hasRepo: true,
            visible: false,
          ),
          (
            reason: 'viewer is not a reviewer',
            pr: _pr(),
            reviewers: [_person('alice')],
            viewer: 'me',
            hasRepo: true,
            visible: false,
          ),
        ];
    for (final c in cases) {
      testWidgets('${c.visible ? 'shows' : 'hides'} Approve: ${c.reason}', (
        tester,
      ) async {
        final container = _container(
          pr: c.pr,
          reviewers: c.reviewers,
          viewer: c.viewer,
          repo: c.hasRepo ? const EmptyPrReviewRepository() : null,
        );
        await _pump(tester, container, c.pr);
        expect(
          find.text('Approve'),
          c.visible ? findsOneWidget : findsNothing,
          reason: c.reason,
        );
      });
    }

    testWidgets('sits on the viewer row only and is a labelled button', (
      tester,
    ) async {
      final pr = _pr();
      final container = _container(
        pr: pr,
        reviewers: [_person('alice'), _person('me')],
      );
      final handle = tester.ensureSemantics();
      await _pump(tester, container, pr);

      final approve = tester.getRect(find.text('Approve'));
      final me = tester.getRect(find.text('me'));
      expect(approve.center.dy, closeTo(me.center.dy, 1));
      final button = find.bySemanticsLabel('Approve this pull request');
      expect(
        tester.getSemantics(button),
        isSemantics(
          label: 'Approve this pull request',
          isButton: true,
          isFocusable: true,
          hasTapAction: true,
        ),
      );
      handle.dispose();
    });

    testWidgets('tapping submits an approval and flips the row', (
      tester,
    ) async {
      final pr = _pr();
      final repo = _RecordingRepo();
      final container = _container(
        pr: pr,
        reviewers: [_person('me')],
        repo: repo,
      );
      await _pump(tester, container, pr);

      await tester.tap(find.text('Approve'));
      await tester.pumpAndSettle(const Duration(seconds: 1));

      expect(repo.events, ['APPROVE']);
      expect(
        container.read(prOptimisticReviewStateProvider)[_prRef],
        PrReviewSubmissionState.approved,
      );
      expect(find.text('Approve'), findsNothing);
      expect(find.text('Pull request approved'), findsOneWidget);
    });

    testWidgets('a failed submit rolls the verdict back and says so', (
      tester,
    ) async {
      final pr = _pr();
      final repo = _RecordingRepo()..failWith = Exception('boom');
      final container = _container(
        pr: pr,
        reviewers: [_person('me')],
        repo: repo,
      );
      await _pump(tester, container, pr);

      await tester.tap(find.text('Approve'));
      await tester.pumpAndSettle(const Duration(seconds: 1));

      expect(container.read(prOptimisticReviewStateProvider)[_prRef], isNull);
      expect(find.textContaining('Failed to submit review'), findsOneWidget);
      expect(find.text('Approve'), findsOneWidget);
    });
  });
}
