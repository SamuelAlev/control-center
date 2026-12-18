import 'package:cc_domain/core/domain/entities/workspace.dart';
import 'package:cc_domain/features/pr_review/domain/entities/issue_comment.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pr_code_review_comment.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pr_commit.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pr_file.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pr_label.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pr_review_submission.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pr_timeline_event.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pr_user.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pull_request.dart';
import 'package:cc_domain/features/pr_review/domain/entities/reaction_group.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/core/theme/font_settings.dart';
import 'package:control_center/features/pr_review/presentation/widgets/pr_activity_timeline.dart';
import 'package:control_center/features/pr_review/providers/pr_review_providers.dart';
import 'package:control_center/features/workspaces/providers/workspace_providers.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/l10n/localizations_loader.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:control_center/shared/widgets/github_user_mention.dart';
import 'package:control_center/shared/widgets/markdown/markdown_image.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

final _t0 = DateTime(2024, 6, 15, 12);

PullRequest _pr() => PullRequest(
  id: 7,
  number: 7,
  title: 'Add new feature',
  body: 'Body',
  state: PrState.open,
  isDraft: false,
  author: const PrUser(login: 'alice', avatarUrl: ''),
  createdAt: _t0,
  updatedAt: _t0,
  repoFullName: 'owner/repo',
  htmlUrl: 'https://github.com/owner/repo/pull/7',
  commitsCount: 2,
);

/// The PR identity the timeline (and its keyed provider overrides) uses.
const _prRef = (
  workspaceId: 'ws',
  repoFullName: 'owner/repo',
  number: 7,
  forge: null,
);

class _NullWorkspaceIdNotifier extends ActiveWorkspaceIdNotifier {
  @override
  String? build() => null;
}

Widget _wrap(
  Widget child, {
  List<PrCodeReviewComment>? comments,
  List<PrReviewSubmission>? reviews,
  List<IssueComment>? issueComments,
  List<PrCommit>? commits,
  List<PrTimelineEvent>? events,
}) {
  return ProviderScope(
    overrides: [
      prReviewCommentIndexProvider(_prRef).overrideWith(
        (ref) => Stream.value(
          comments ??
              [
                PrCodeReviewComment(
                  id: 100,
                  body: 'inline note',
                  user: const PrUser(login: 'krishna', avatarUrl: ''),
                  path: 'lib/b.dart',
                  position: 1,
                  line: 1,
                  createdAt: _t0.add(const Duration(hours: 4)),
                  reviewId: 1,
                ),
                // A reply, submitted with a LATER review: it belongs to the
                // conversation above, not to a timeline entry of its own.
                PrCodeReviewComment(
                  id: 101,
                  body: 'good catch',
                  user: const PrUser(login: 'alexandra', avatarUrl: ''),
                  path: 'lib/b.dart',
                  position: 1,
                  line: 1,
                  inReplyToId: 100,
                  createdAt: _t0.add(const Duration(hours: 5)),
                  reviewId: 9,
                ),
                // OUTDATED: no anchor line, so the diff cannot place it at all
                // and the timeline is the only place it can be read.
                PrCodeReviewComment(
                  id: 102,
                  body: 'this code is gone now',
                  user: const PrUser(login: 'krishna', avatarUrl: ''),
                  path: 'lib/gone.dart',
                  position: null,
                  diffHunk: '@@ -1,2 +1,2 @@\n-old line\n+new line',
                  createdAt: _t0.add(const Duration(hours: 4)),
                  reviewId: 1,
                ),
                // Resolved conversations start collapsed; preview only.
                PrCodeReviewComment(
                  id: 103,
                  body: 'already settled',
                  user: const PrUser(login: 'krishna', avatarUrl: ''),
                  path: 'lib/done.dart',
                  position: 1,
                  line: 4,
                  isResolved: true,
                  createdAt: _t0.add(const Duration(hours: 4)),
                  reviewId: 1,
                ),
              ],
        ),
      ),
      prFileIndexProvider(_prRef).overrideWith(
        (ref) => Stream.value([
          PrFile(
            filename: 'lib/a.dart',
            status: PrFileStatus.modified,
            additions: 1,
            deletions: 0,
            patch: '',
          ),
          PrFile(
            filename: 'lib/b.dart',
            status: PrFileStatus.modified,
            additions: 1,
            deletions: 0,
            patch: '',
          ),
          PrFile(
            filename: 'lib/done.dart',
            status: PrFileStatus.modified,
            additions: 1,
            deletions: 0,
            patch: '',
          ),
        ]),
      ),
      codeFontFamilyProvider.overrideWithValue('Fira Code'),
      activeWorkspaceIdProvider.overrideWith(_NullWorkspaceIdNotifier.new),
      activeWorkspaceProvider.overrideWith((ref) => null),
      activeRepoProvider.overrideWith((ref) => null),
      workspacesProvider.overrideWith(
        (ref) => const Stream<List<Workspace>>.empty(),
      ),
      prReviewsProvider(_prRef).overrideWith(
        (ref) => Stream.value(
          reviews ??
              [
                PrReviewSubmission(
                  id: 1,
                  state: PrReviewSubmissionState.approved,
                  author: const PrUser(login: 'krishna', avatarUrl: ''),
                  body: 'looks good!',
                  submittedAt: _t0.add(const Duration(hours: 4)),
                  // A reaction joined in from GraphQL: the review summary is a
                  // comment card on GitHub and carries reactions like one.
                  reactions: const [
                    ReactionGroup(
                      content: '+1',
                      emoji: '👍',
                      count: 2,
                      userReacted: false,
                      usernames: ['matias', 'sam'],
                    ),
                  ],
                ),
                PrReviewSubmission(
                  id: 2,
                  state: PrReviewSubmissionState.approved,
                  author: const PrUser(login: 'matias', avatarUrl: ''),
                  body: '',
                  submittedAt: _t0.add(const Duration(hours: 16)),
                ),
                // A review that ONLY replied to an earlier conversation: it
                // starts no thread of its own, so without the reply reference
                // its entry is a bare "reviewed" row with the words nowhere
                // in sight.
                PrReviewSubmission(
                  id: 9,
                  state: PrReviewSubmissionState.commented,
                  author: const PrUser(login: 'alexandra', avatarUrl: ''),
                  body: '',
                  submittedAt: _t0.add(const Duration(hours: 5)),
                ),
              ],
        ),
      ),
      prIssueCommentsProvider(_prRef).overrideWith(
        (ref) => Stream.value(
          issueComments ??
              [
                IssueComment(
                  id: 22,
                  body:
                      '## Quality Gate failed\n\n- 77.2% coverage on new code',
                  user: const PrUser(
                    login: 'sonarqubecloud[bot]',
                    avatarUrl: '',
                  ),
                  createdAt: _t0.add(const Duration(hours: 2)),
                ),
              ],
        ),
      ),
      prCommitsProvider(_prRef).overrideWith(
        (ref) => Stream.value(
          commits ??
              [
                PrCommit(
                  sha: '845facb1234',
                  message: 'refactor: introduce overrides in sidebar',
                  author: const PrUser(login: 'red', avatarUrl: ''),
                  date: _t0.add(const Duration(hours: 1)),
                ),
                // A contiguous same-author run — compacted to a
                // "pushed 2 commits" accordion.
                PrCommit(
                  sha: 'e07bcc41234',
                  message: 'upd',
                  author: const PrUser(login: 'sam', avatarUrl: ''),
                  date: _t0.add(const Duration(hours: 1, minutes: 10)),
                ),
                PrCommit(
                  sha: 'f797b6c1234',
                  message: 'upd',
                  author: const PrUser(login: 'sam', avatarUrl: ''),
                  date: _t0.add(const Duration(hours: 1, minutes: 20)),
                ),
              ],
        ),
      ),
      prTimelineEventsProvider(_prRef).overrideWith(
        (ref) => Stream.value(
          events ??
              [
                PrTimelineEvent(
                  kind: PrTimelineEventKind.reviewRequested,
                  actor: const PrUser(login: 'alice', avatarUrl: ''),
                  reviewerName: 'krishna',
                  createdAt: _t0.add(const Duration(minutes: 5)),
                ),
                PrTimelineEvent(
                  kind: PrTimelineEventKind.reviewRequested,
                  actor: const PrUser(login: 'alice', avatarUrl: ''),
                  reviewerName: 'Brand Fundamentals',
                  reviewerIsTeam: true,
                  createdAt: _t0.add(const Duration(minutes: 5, seconds: 10)),
                ),
                PrTimelineEvent(
                  kind: PrTimelineEventKind.reviewRequestRemoved,
                  actor: const PrUser(login: 'alice', avatarUrl: ''),
                  reviewerName: 'krishna',
                  createdAt: _t0.add(const Duration(minutes: 5, seconds: 20)),
                ),
                PrTimelineEvent(
                  kind: PrTimelineEventKind.reviewRequested,
                  actor: const PrUser(login: 'alice', avatarUrl: ''),
                  reviewerName: 'matias',
                  createdAt: _t0.add(const Duration(minutes: 5, seconds: 30)),
                ),
                PrTimelineEvent(
                  kind: PrTimelineEventKind.labeled,
                  actor: const PrUser(login: 'renovate[bot]', avatarUrl: ''),
                  label: const PrLabel(
                    name: 'dependencies',
                    color: '0366d6',
                    description: 'Pull requests that update a dependency file',
                  ),
                  createdAt: _t0.add(const Duration(minutes: 8)),
                ),
              ],
        ),
      ),
    ],
    child: MaterialApp(
      localizationsDelegates: [
        ...appLocalizationsDelegates,
        ...GlobalMaterialLocalizations.delegates,
      ],
      supportedLocales: AppLocalizations.supportedLocales,
      locale: const Locale('en'),
      home: CcTheme(
        data: CcThemeData.light(),
        child: Scaffold(body: child),
      ),
    ),
  );
}

Finder _richTextContaining(String substring) {
  return find.byWidgetPredicate((w) {
    if (w is! RichText) {
      return false;
    }
    final plain = w.text.toPlainText().replaceAll('\uFFFC', '');
    return plain.contains(substring);
  });
}

void main() {
  group('PrActivityTimeline', () {
    testWidgets(
      // Regression: the tiles once used IntrinsicHeight, whose dry layout
      // blows up on the LayoutBuilder inside markdown comment cards
      // ("_RenderLayoutBuilder does not support dry layout").
      'renders event rows and markdown comment cards inside a scroll view '
      'without layout exceptions',
      (tester) async {
        tester.view.physicalSize = const Size(800, 4000);
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);
        final controller = ScrollController();
        addTearDown(controller.dispose);
        final diffReveals = <int>[];
        await tester.pumpWidget(
          _wrap(
            CustomScrollView(
              controller: controller,
              scrollCacheExtent: const ScrollCacheExtent.pixels(8000),
              slivers: [
                PrActivityTimeline(
                  pr: _pr(),
                  prRef: _prRef,
                  onOpenCommentInDiff: diffReveals.add,
                ),
              ],
            ),
          ),
        );
        await tester.pumpAndSettle(const Duration(seconds: 5));

        expect(tester.takeException(), isNull);
        expect(find.text('Activity'), findsOneWidget);
        expect(find.byType(GitHubUserMention), findsWidgets);
        // Opened event with commit count. The author is a mention chip
        // (WidgetSpan), so the RichText's remaining copy is the verb phrase.
        expect(find.text('alice'), findsWidgets);
        expect(
          _richTextContaining('opened this pull request with 2 commits'),
          findsOneWidget,
        );
        // Grouped review request/remove burst (same actor, mixed actions).
        expect(_richTextContaining('requested review from'), findsOneWidget);
        expect(find.text('Brand Fundamentals'), findsOneWidget);
        expect(find.text('krishna'), findsWidgets);
        expect(
          _richTextContaining('and removed the review request for'),
          findsOneWidget,
        );
        expect(_richTextContaining('added the'), findsOneWidget);
        expect(find.text('dependencies'), findsOneWidget);
        expect(find.byType(CcColorTag), findsOneWidget);
        // Single commit stays a plain row: sha + message title.
        expect(find.text('red'), findsOneWidget);
        expect(_richTextContaining('committed 845facb'), findsOneWidget);
        // A contiguous same-author run compacts to an accordion, collapsed by
        // default; tapping it reveals the individual commits.
        final group = _richTextContaining('pushed 2 commits');
        expect(group, findsOneWidget);
        expect(find.text('sam'), findsOneWidget);
        expect(_richTextContaining('e07bcc4'), findsNothing);
        await tester.tap(group);
        await tester.pump();
        expect(_richTextContaining('e07bcc4 upd'), findsOneWidget);
        expect(_richTextContaining('f797b6c upd'), findsOneWidget);
        await tester.tap(_richTextContaining('pushed 2 commits'));
        await tester.pump();
        expect(_richTextContaining('e07bcc4'), findsNothing);
        // Verdict-only review renders as a compact sentence.
        expect(find.text('matias'), findsWidgets);
        expect(_richTextContaining('approved these changes'), findsOneWidget);
        // Review with a summary renders as a card with the verdict chip.
        expect(find.text('Approved'), findsOneWidget);
        expect(_richTextContaining('looks good!'), findsOneWidget);
        // ...and with its reaction bar: the 👍 left on the summary renders
        // (only the review carries reactions in this fixture, so one chip),
        // next to the add-reaction pill every comment card has.
        // The chip's label is the reaction and its count together.
        expect(find.text('👍 2'), findsOneWidget);
        // Unresolved conversations start open so the text and replies are
        // readable without a click.
        // A review with a summary has no count line above its conversations.
        expect(find.textContaining('code comment'), findsNothing);
        expect(find.text('lib/b.dart'), findsOneWidget);
        expect(find.text('inline note'), findsWidgets);
        expect(find.text('krishna'), findsWidgets);
        expect(_richTextContaining('inline note'), findsWidgets);
        expect(_richTextContaining('good catch'), findsWidgets);
        expect(find.text('1 reply'), findsOneWidget);
        expect(find.text('lib/gone.dart'), findsOneWidget);
        expect(find.text('Outdated'), findsOneWidget);
        expect(find.text('this code is gone now'), findsWidgets);
        expect(_richTextContaining('this code is gone now'), findsWidgets);
        expect(_richTextContaining('old line'), findsWidgets);
        expect(_richTextContaining('new line'), findsWidgets);
        expect(find.text('-old line'), findsNothing);
        expect(find.text('@@ -1,2 +1,2 @@'), findsNothing);
        // Resolved conversations start collapsed: preview only, no reply box.
        expect(find.text('lib/done.dart'), findsOneWidget);
        expect(find.text('already settled'), findsWidgets);
        expect(find.text('Resolved'), findsOneWidget);
        // The review that only REPLIED gets its own reference card, showing
        // what was said and pointing back at the conversation it answers.
        expect(find.text('In reply to lib/b.dart'), findsOneWidget);
        // The jump to the diff sits on the conversation's file header and
        // reveals the conversation itself, by its root comment.
        final jump = find.byIcon(AppIcons.arrowRight);
        // Live file + the resolved conversation that still has a line.
        expect(jump, findsNWidgets(2));
        await tester.ensureVisible(jump.first);
        await tester.tap(jump.first);
        expect(diffReveals, [100]);
        // Bot comment: the name without `[bot]`, a "Bot" badge (the
        // renovate label event's chip carries one too) and the body.
        expect(find.text('Bot'), findsWidgets);
        expect(find.text('sonarqubecloud'), findsOneWidget);
        expect(find.textContaining('[bot]'), findsNothing);
        expect(_richTextContaining('Quality Gate failed'), findsOneWidget);

        // Following the reference opens the conversation it answers, even
        // though that thread lives under a DIFFERENT timeline entry — and the
        // conversation may have been collapsed (a resolved one arrives that
        // way), so it has to be reopened rather than merely scrolled to.
        final backLink = find.text('In reply to lib/b.dart');
        await tester.ensureVisible(backLink);
        await tester.tap(backLink);
        await tester.pumpAndSettle();
        expect(_richTextContaining('inline note'), findsWidgets);

        // The scrollable's extent must be the content's real height — the
        // broken dry layout used to inflate it wildly.
        expect(
          controller.position.maxScrollExtent,
          lessThan(2000),
          reason: 'scroll extent should match the rendered content',
        );

        await tester.pumpWidget(Container());
        await tester.pump(const Duration(milliseconds: 100));
      },
    );

    testWidgets(
      'a conversation whose file left the diff reads as outdated, with no '
      'jump to the diff',
      (tester) async {
        tester.view.physicalSize = const Size(800, 4000);
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);
        final reveals = <int>[];
        await tester.pumpWidget(
          _wrap(
            CustomScrollView(
              scrollCacheExtent: const ScrollCacheExtent.pixels(8000),
              slivers: [
                PrActivityTimeline(
                  pr: _pr(),
                  prRef: _prRef,
                  onOpenCommentInDiff: reveals.add,
                ),
              ],
            ),
            // The forge still reports line 52, but the change was reverted:
            // lib/reverted.dart is not among the changed files any more.
            comments: [
              PrCodeReviewComment(
                id: 200,
                body: 'still in the diff',
                user: const PrUser(login: 'krishna', avatarUrl: ''),
                path: 'lib/b.dart',
                position: 1,
                line: 1,
                createdAt: _t0.add(const Duration(hours: 4)),
                reviewId: 1,
              ),
              PrCodeReviewComment(
                id: 201,
                body: 'about code that was reverted',
                user: const PrUser(login: 'krishna', avatarUrl: ''),
                path: 'lib/reverted.dart',
                position: 52,
                line: 52,
                createdAt: _t0.add(const Duration(hours: 4)),
                reviewId: 1,
              ),
            ],
          ),
        );
        await tester.pumpAndSettle(const Duration(seconds: 5));

        expect(find.text('lib/reverted.dart'), findsOneWidget);
        expect(find.text('Outdated'), findsOneWidget);
        final jump = find.byIcon(AppIcons.arrowRight);
        expect(jump, findsOneWidget);
        await tester.tap(jump);
        expect(reveals, [200]);
      },
    );

    testWidgets('tapping a commit opens the diff for that commit only', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(800, 4000);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      final opened = <String>[];
      await tester.pumpWidget(
        _wrap(
          CustomScrollView(
            scrollCacheExtent: const ScrollCacheExtent.pixels(8000),
            slivers: [
              PrActivityTimeline(
                pr: _pr(),
                prRef: _prRef,
                onOpenCommit: opened.add,
              ),
            ],
          ),
        ),
      );
      await tester.pumpAndSettle(const Duration(seconds: 5));

      await tester.tap(_richTextContaining('845facb'));
      expect(opened, ['845facb1234']);

      // A compacted run stays a toggle. Expanding it reveals each commit as
      // its own diff link.
      await tester.tap(_richTextContaining('pushed 2 commits'));
      await tester.pump();
      // Let the commit list finish growing open before tapping into it.
      await tester.pump(CcMotion.moderate);
      await tester.tap(_richTextContaining('e07bcc4'));
      expect(opened, ['845facb1234', 'e07bcc41234']);
    });

    testWidgets('a bodiless review counts its one comment in its sentence', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(800, 2000);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(
        _wrap(
          CustomScrollView(
            slivers: [PrActivityTimeline(pr: _pr(), prRef: _prRef)],
          ),
          comments: [
            PrCodeReviewComment(
              id: 300,
              body: 'rename this',
              user: const PrUser(login: 'krishna', avatarUrl: ''),
              path: 'lib/a.dart',
              position: 1,
              line: 1,
              createdAt: _t0,
              reviewId: 1,
            ),
          ],
          reviews: [
            PrReviewSubmission(
              id: 1,
              state: PrReviewSubmissionState.changesRequested,
              author: const PrUser(login: 'krishna', avatarUrl: ''),
              body: '',
              submittedAt: _t0,
            ),
          ],
          issueComments: const [],
          commits: const [],
          events: const [],
        ),
      );
      await tester.pumpAndSettle(const Duration(seconds: 5));

      expect(
        _richTextContaining('requested changes and left 1 comment'),
        findsOneWidget,
      );
      expect(_richTextContaining('left 1 comments'), findsNothing);
      expect(find.textContaining('code comment'), findsNothing);
    });

    testWidgets('timeline rail is continuous through conversation cards', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(800, 4000);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      await tester.pumpWidget(
        _wrap(
          CustomScrollView(
            scrollCacheExtent: const ScrollCacheExtent.pixels(8000),
            slivers: [PrActivityTimeline(pr: _pr(), prRef: _prRef)],
          ),
        ),
      );
      await tester.pumpAndSettle(const Duration(seconds: 5));

      final connectors = tester
          .widgetList<PositionedDirectional>(
            find.byKey(const ValueKey<String>('timeline-connector')),
          )
          .toList();
      expect(connectors, isNotEmpty);
      // Event bubbles skip the 24px disc; conversation / reply rows
      // must start at 0 or the rail cuts above every card.
      expect(connectors.any((p) => p.top == 0), isTrue);
      expect(connectors.any((p) => p.top == 24), isTrue);
    });

    testWidgets(
      'only on-screen conversations build, even when they start open',
      (tester) async {
        tester.view.physicalSize = const Size(800, 400);
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        final comments = [
          for (var i = 0; i < 20; i++)
            PrCodeReviewComment(
              id: 200 + i,
              body: 'thread-body-$i',
              user: const PrUser(login: 'krishna', avatarUrl: ''),
              path: 'lib/f$i.dart',
              position: 1,
              line: 1,
              createdAt: _t0.add(Duration(minutes: i)),
              reviewId: 1,
            ),
        ];

        final controller = ScrollController();
        addTearDown(controller.dispose);
        await tester.pumpWidget(
          _wrap(
            CustomScrollView(
              controller: controller,
              scrollCacheExtent: const ScrollCacheExtent.pixels(0),
              slivers: [PrActivityTimeline(pr: _pr(), prRef: _prRef)],
            ),
            comments: comments,
            reviews: [
              PrReviewSubmission(
                id: 1,
                state: PrReviewSubmissionState.commented,
                author: const PrUser(login: 'krishna', avatarUrl: ''),
                body: '',
                submittedAt: _t0,
              ),
            ],
            issueComments: const [],
            commits: const [],
            events: const [],
          ),
        );
        await tester.pumpAndSettle(const Duration(seconds: 5));

        expect(_richTextContaining('thread-body-0'), findsOneWidget);
        // The review's sentence counts the conversations it started.
        expect(
          _richTextContaining('reviewed and left 20 comments'),
          findsOneWidget,
        );
        // Precalculation may have measured later threads; the invariant is
        // that scrolling them into view does not resize the thumb.

        // The list used to extrapolate extent from the visible average, so
        // the thumb shrank and grew as short rows and tall cards swapped.
        final before = controller.position.maxScrollExtent;
        await tester.drag(find.byType(CustomScrollView), const Offset(0, -240));
        await tester.pump();
        expect(
          controller.position.maxScrollExtent,
          closeTo(before, 8),
          reason: 'scroll extent must not jump when newly built rows appear',
        );
      },
    );

    testWidgets(
      'scroll extent stays stable when short events give way to tall cards',
      (tester) async {
        tester.view.physicalSize = const Size(800, 400);
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        // Unique authors so commits stay one row each (same-author runs
        // compact to a single accordion).
        final commits = [
          for (var i = 0; i < 24; i++)
            PrCommit(
              sha: 'c${i.toString().padLeft(8, '0')}',
              message: 'commit $i',
              author: PrUser(login: 'dev$i', avatarUrl: ''),
              date: _t0.add(Duration(minutes: i)),
            ),
        ];
        final issueComments = [
          for (var i = 0; i < 6; i++)
            IssueComment(
              id: 300 + i,
              body: '${'paragraph $i. ' * 40}\n\n${'more text. ' * 40}',
              user: const PrUser(login: 'sonarqubecloud[bot]', avatarUrl: ''),
              createdAt: _t0.add(Duration(hours: 2, minutes: i)),
            ),
        ];

        final controller = ScrollController();
        addTearDown(controller.dispose);
        await tester.pumpWidget(
          _wrap(
            CustomScrollView(
              controller: controller,
              scrollCacheExtent: const ScrollCacheExtent.pixels(0),
              slivers: [PrActivityTimeline(pr: _pr(), prRef: _prRef)],
            ),
            comments: const [],
            reviews: const [],
            issueComments: issueComments,
            commits: commits,
            events: const [],
          ),
        );
        await tester.pumpAndSettle(const Duration(seconds: 5));

        final before = controller.position.maxScrollExtent;
        expect(before, greaterThan(400));

        await tester.drag(find.byType(CustomScrollView), const Offset(0, -900));
        await tester.pump();
        await tester.drag(find.byType(CustomScrollView), const Offset(0, -900));
        await tester.pump();

        expect(
          controller.position.maxScrollExtent,
          closeTo(before, 8),
          reason: 'mixed short/tall rows must not resize the Overview thumb',
        );
      },
    );

    testWidgets(
      "a comment's private attachment loads by the pre-signed URL in its HTML",
      (tester) async {
        // A private repository's `user-attachments` URL resolves only against
        // a browser session. The comment's `body_html` carries the fetchable
        // form; without it the image stayed an "Open in browser" card while
        // the same file in the PR description loaded.
        const uuid = 'afc1ffe4-536f-444f-bc06-58aa9cd6bb6a';
        // Expired on purpose (`{"exp":1}`): the image then holds its box and
        // asks for a refresh, so the test opens no socket.
        const signed =
            'https://private-user-images.githubusercontent.com/8978270/'
            '746651354-$uuid.png?jwt=eyJhbGciOiJIUzI1NiJ9.eyJleHAiOjF9.sig';
        await tester.pumpWidget(
          _wrap(
            CustomScrollView(
              slivers: [PrActivityTimeline(pr: _pr(), prRef: _prRef)],
            ),
            comments: const [],
            reviews: const [],
            issueComments: [
              IssueComment(
                id: 500,
                body:
                    'this keeps happening\n\n<img width="471" height="271" '
                    'alt="image" src="https://github.com/user-attachments/'
                    'assets/$uuid" />',
                bodyHtml:
                    '<p dir="auto">this keeps happening</p>'
                    '<a href="$signed"><img width="471" height="271" '
                    'alt="image" src="$signed"></a>',
                user: const PrUser(login: 'jcosta33', avatarUrl: ''),
                createdAt: _t0.add(const Duration(hours: 2)),
              ),
            ],
            commits: const [],
            events: const [],
          ),
        );
        await tester.pump();
        await tester.pump();

        final image = tester.widget<MarkdownImage>(find.byType(MarkdownImage));
        expect(image.uri.toString(), signed);
        expect(image.onAttachmentLoadFailed, isNotNull);

        // Let the credential grace timer run out before teardown.
        await tester.pump(const Duration(seconds: 9));
      },
    );

    testWidgets('renders backtick runs in a commit subject as inline code', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(800, 600);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      final commits = [
        PrCommit(
          sha: '368dda11234',
          message: 'refactor: remove `clipboard` dependency',
          author: const PrUser(login: 'SamuelAlev', avatarUrl: ''),
          date: _t0,
        ),
      ];

      await tester.pumpWidget(
        _wrap(
          CustomScrollView(
            slivers: [
              PrActivityTimeline(
                pr: _pr(),
                prRef: _prRef,
                onOpenCommit: (_) {},
              ),
            ],
          ),
          comments: const [],
          reviews: const [],
          issueComments: const [],
          commits: commits,
          events: const [],
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('clipboard'), findsOneWidget);
      expect(find.textContaining('`'), findsNothing);
      final chip = tester.widget<Container>(
        find
            .ancestor(
              of: find.text('clipboard'),
              matching: find.byType(Container),
            )
            .first,
      );
      expect(chip.decoration, isA<BoxDecoration>());
    });
  });
}
