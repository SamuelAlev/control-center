import 'dart:async';

import 'package:cc_domain/core/domain/entities/message.dart';
import 'package:cc_domain/core/domain/entities/review_space_association.dart';
import 'package:cc_domain/core/domain/entities/workspace.dart';
import 'package:cc_domain/features/governance/domain/entities/work_product.dart';
import 'package:cc_domain/features/governance/domain/services/artifact_document_codec.dart';
import 'package:cc_domain/features/governance/domain/value_objects/artifact_block.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pr_user.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pull_request.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/artifacts/presentation/widgets/artifact_detail_view.dart';
import 'package:control_center/features/artifacts/providers/artifact_providers.dart';
import 'package:control_center/features/messaging/providers/messaging_providers.dart';
import 'package:control_center/features/pr_review/presentation/review_artifact/pr_review_artifact_tab.dart';
import 'package:control_center/features/pr_review/presentation/review_artifact/review_findings_filters.dart';
import 'package:control_center/features/pr_review/presentation/widgets/review_accordion_list.dart';
import 'package:control_center/features/pr_review/providers/pr_review_providers.dart';
import 'package:control_center/features/pr_review/providers/pr_review_run_providers.dart';
import 'package:control_center/features/pr_review/providers/review_artifact_providers.dart';
import 'package:control_center/features/pr_review/providers/review_finding_replies_provider.dart';
import 'package:control_center/features/workspaces/providers/workspace_providers.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/l10n/localizations_loader.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../helpers/active_workspace.dart';

const PrRef _prRef = (
  workspaceId: 'ws-1',
  repoFullName: 'test/repo',
  number: 42,
  forge: null,
);

PullRequest _pr() => PullRequest(
  id: 1,
  number: 42,
  title: 'Test PR',
  body: '',
  state: PrState.open,
  isDraft: false,
  author: const PrUser(login: 'tester', avatarUrl: ''),
  createdAt: DateTime(2025),
  updatedAt: DateTime(2025),
  repoFullName: 'test/repo',
  htmlUrl: 'https://example.com',
);

ReviewSpaceAssociation _association() => ReviewSpaceAssociation(
  id: 'assoc-1',
  spaceId: 'space-1',
  workspaceId: 'ws-1',
  prExternalId: 'ext-1',
  prNumber: 42,
  repoFullName: 'test/repo',
  status: ReviewSpaceStatus.awaitingApproval,
  createdAt: DateTime(2025),
  updatedAt: DateTime(2025),
);

WorkProduct _artifact() => WorkProduct(
  id: 'wp-1',
  workspaceId: 'ws-1',
  title: 'Review report',
  createdAt: DateTime(2026),
  updatedAt: DateTime(2026),
);

WorkProductRevision _revision(int number, String text) => WorkProductRevision(
  id: 'rev-$number',
  workProductId: 'wp-1',
  workspaceId: 'ws-1',
  revisionNumber: number,
  content: ArtifactDocument(
    blocks: [ArtifactMarkdownBlock(text: text)],
  ).toEnvelopeJsonString(),
  createdAt: DateTime(2026, 1, number),
);

Message _findingMessage(
  String id, {
  String priority = 'p1',
  String content = 'Finding body',
  DateTime? createdAt,
}) {
  return Message(
    id: id,
    spaceId: 'space-1',
    conversationId: 'space-1',
    senderId: 'agent-1',
    senderType: SenderType.agent,
    content: content,
    messageType: MessageType.reviewNode,
    metadata: {
      'nodeType': 'bug',
      'priority': priority,
      'confidence': 0.9,
      'filePath': 'lib/foo.dart',
      'lineNumber': 42,
    },
    createdAt: createdAt ?? DateTime(2025, 1, 1),
  );
}

List<Message> _findings(int count, {String round = ''}) => [
  for (var i = 0; i < count; i++)
    _findingMessage(
      'msg-$i',
      content: 'Finding $i$round\n\n```dart\nvoid f() {}\n```\n',
      createdAt: DateTime(2025, 1, 1).add(Duration(minutes: i)),
    ),
];

/// A starter reporting one review as already in flight.
class _StartingStarter extends PrReviewStarter {
  @override
  Set<PrReviewKey> build() => const {(repoFullName: 'test/repo', prNumber: 42)};
}

Widget _host(Widget child, {bool rtl = false}) => MaterialApp(
  localizationsDelegates: appLocalizationsDelegates,
  supportedLocales: AppLocalizations.supportedLocales,
  builder: (context, c) => CcTheme(
    data: CcThemeData.light(),
    child: Directionality(
      textDirection: rtl ? TextDirection.rtl : TextDirection.ltr,
      child: c!,
    ),
  ),
  home: CcTheme(
    data: CcThemeData.light(),
    child: Scaffold(body: child),
  ),
);

/// The published-review tab over a live findings stream.
Widget _published(
  Stream<List<Message>> messages, {
  bool rtl = false,
}) => ProviderScope(
  overrides: [
    prReviewAssociationProvider((
      repoFullName: 'test/repo',
      prNumber: 42,
    )).overrideWith((ref) => _association()),
    prReviewRunProvider((
      repoFullName: 'test/repo',
      prNumber: 42,
    )).overrideWith((ref) => null),
    spaceArtifactsProvider(
      'space-1',
    ).overrideWith((ref) => Stream.value([_artifact()])),
    artifactProvider('wp-1').overrideWith((ref) => Stream.value(_artifact())),
    artifactRevisionsProvider(
      'wp-1',
    ).overrideWith((ref) async => [_revision(1, '# Report\n\nBody.')]),
    reviewArtifactFindingsProvider('space-1').overrideWith((ref) => const []),
    spaceWideMessagesProvider.overrideWith((ref, spaceId) => messages),
    // A finding's reply draft is keyed by workspace (a route always carries
    // one in the app).
    activeWorkspaceIdOverride('ws-1'),
    reviewFindingRepliesProvider.overrideWith((ref, pr) => const {}),
    workspacesProvider.overrideWith(
      (ref) => const Stream<List<Workspace>>.empty(),
    ),
  ],
  child: _host(
    PrReviewArtifactTab(pr: _pr(), prRef: _prRef, onFixConversation: (_) {}),
    rtl: rtl,
  ),
);

/// The scroll offset of the findings list's own viewport.
double _findingsOffset(WidgetTester tester) => tester
    .state<ScrollableState>(
      find
          .descendant(
            of: find.byType(ReviewAccordionList),
            matching: find.byType(Scrollable),
          )
          .first,
    )
    .position
    .pixels;

void main() {
  testWidgets('a review whose start is in flight shows the starting state, not '
      'the never-reviewed CTA', (tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          prReviewStarterProvider.overrideWith(_StartingStarter.new),
          prReviewAssociationProvider((
            repoFullName: 'test/repo',
            prNumber: 42,
          )).overrideWith((ref) => null),
          // The run does not exist yet — that is the whole window this state
          // covers: `startPrReview` waits for the PR worktree before it
          // answers, so the press and the run row are seconds to minutes apart.
          prReviewRunProvider((
            repoFullName: 'test/repo',
            prNumber: 42,
          )).overrideWith((ref) => null),
          workspacesProvider.overrideWith(
            (ref) => const Stream<List<Workspace>>.empty(),
          ),
        ],
        child: _host(
          PrReviewArtifactTab(
            pr: _pr(),
            prRef: _prRef,
            onFixConversation: (_) {},
          ),
        ),
      ),
    );
    await tester.pump();

    final l10n = await appLocalizationsDelegate.load(const Locale('en'));
    expect(find.text(l10n.prReviewStarting), findsOneWidget);
    expect(find.text(l10n.askAi), findsNothing);
  });

  testWidgets('until the server has answered what the review published, the '
      'tab waits instead of showing a finished review as one in progress', (
    tester,
  ) async {
    const key = (repoFullName: 'test/repo', prNumber: 42);
    // Never answers: the server is still checking who may see the PR.
    final artifacts = StreamController<List<WorkProduct>>();
    addTearDown(artifacts.close);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          activeWorkspaceIdOverride('ws-1'),
          reviewSpacesForWorkspaceProvider.overrideWith(
            (ref) => Stream.value([_association()]),
          ),
          prReviewRunProvider(key).overrideWith((ref) => null),
          spaceArtifactsProvider(
            'space-1',
          ).overrideWith((ref) => artifacts.stream),
          workspacesProvider.overrideWith(
            (ref) => const Stream<List<Workspace>>.empty(),
          ),
        ],
        child: _host(
          PrReviewArtifactTab(
            pr: _pr(),
            prRef: _prRef,
            onFixConversation: (_) {},
          ),
        ),
      ),
    );
    await tester.pump();

    final l10n = await appLocalizationsDelegate.load(const Locale('en'));
    expect(find.byType(CcSpinner), findsOneWidget);
    expect(find.text(l10n.askAi), findsNothing);

    // An empty answer is an answer: the CTA is right again.
    artifacts.add(const []);
    await tester.pump();
    await tester.pump();
    expect(find.byType(CcSpinner), findsNothing);
    expect(find.text(l10n.askAi), findsOneWidget);
  });

  testWidgets('with no review and no start in flight the tab keeps its CTA', (
    tester,
  ) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          prReviewAssociationProvider((
            repoFullName: 'test/repo',
            prNumber: 42,
          )).overrideWith((ref) => null),
          prReviewRunProvider((
            repoFullName: 'test/repo',
            prNumber: 42,
          )).overrideWith((ref) => null),
          workspacesProvider.overrideWith(
            (ref) => const Stream<List<Workspace>>.empty(),
          ),
        ],
        child: _host(
          PrReviewArtifactTab(
            pr: _pr(),
            prRef: _prRef,
            onFixConversation: (_) {},
          ),
        ),
      ),
    );
    await tester.pump();

    final l10n = await appLocalizationsDelegate.load(const Locale('en'));
    expect(find.text(l10n.askAi), findsOneWidget);
    expect(find.text(l10n.prReviewStarting), findsNothing);
  });

  testWidgets('wide: the report sits at the start, the findings under their '
      'filters at the end, each in its own scroll, clean through streaming '
      'churn', (tester) async {
    // 1400 logical px: past the 960 column breakpoint.
    tester.view.physicalSize = const Size(2800, 1800);
    tester.view.devicePixelRatio = 2;
    addTearDown(tester.view.reset);

    final messages = StreamController<List<Message>>();
    addTearDown(messages.close);

    await tester.pumpWidget(_published(messages.stream));
    await tester.pump();
    await tester.pump();
    expect(tester.takeException(), isNull);

    // The report no longer waits on the findings stream: it has its own
    // column.
    expect(find.text('Review report'), findsOneWidget);

    messages.add(_findings(20));
    await tester.pump();
    await tester.pump();
    await tester.pump();
    expect(tester.takeException(), isNull);

    // Once in the pinned row's headline (the duplicate leading line is stripped
    // from the multi-line markdown body).
    expect(find.textContaining('Finding 0'), findsOneWidget);

    // Two columns: report before the findings, filters heading the findings,
    // and the report outside the findings' viewport.
    final list = find.byType(ReviewAccordionList);
    final report = find.byType(ArtifactDetailView);
    final filters = find.byType(ReviewFindingsFilters);
    expect(filters, findsOneWidget);
    expect(
      tester.getTopRight(report).dx,
      lessThanOrEqualTo(tester.getTopLeft(list).dx),
    );
    expect(tester.getTopLeft(filters).dx, tester.getTopLeft(list).dx);
    expect(
      tester.getBottomLeft(filters).dy,
      lessThanOrEqualTo(tester.getTopLeft(list).dy),
    );
    expect(find.descendant(of: list, matching: report), findsNothing);

    // Scroll the findings: pinned finding headers and their selectable bodies
    // build mid-layout. The report stays where it was.
    final reportTop = tester.getTopLeft(report).dy;
    await tester.drag(list, const Offset(0, -1500));
    await tester.pump();
    await tester.pump();
    expect(tester.takeException(), isNull);
    expect(_findingsOffset(tester), greaterThan(0));
    expect(tester.getTopLeft(report).dy, reportTop);

    // Churn while scrolled — the room re-emits on every write, and the
    // accordion rebuilds without crashing the selection flush.
    for (var round = 0; round < 4; round++) {
      messages.add(_findings(20 + round, round: ' r$round'));
      await tester.pump();
      await tester.pump();
      expect(tester.takeException(), isNull, reason: 'churn round $round');
    }
    expect(find.text('Review report'), findsOneWidget);
  });

  testWidgets('narrow: report, filters and findings stack in one scroll, and '
      'crossing the breakpoint keeps the report mounted', (tester) async {
    // 700 logical px: under the column breakpoint.
    tester.view.physicalSize = const Size(1400, 1800);
    tester.view.devicePixelRatio = 2;
    addTearDown(tester.view.reset);

    final messages = StreamController<List<Message>>();
    addTearDown(messages.close);

    await tester.pumpWidget(_published(messages.stream));
    await tester.pump();
    messages.add(_findings(20));
    await tester.pump();
    await tester.pump();
    await tester.pump();
    expect(tester.takeException(), isNull);

    final list = find.byType(ReviewAccordionList);
    final report = find.byType(ArtifactDetailView);
    final filters = find.byType(ReviewFindingsFilters);
    // Everything lives inside the findings list's single viewport, in reading
    // order: report, then the filters.
    expect(find.descendant(of: list, matching: report), findsOneWidget);
    expect(find.descendant(of: list, matching: filters), findsOneWidget);
    expect(find.byType(CustomScrollView), findsOneWidget);
    expect(
      tester.getBottomLeft(report).dy,
      lessThanOrEqualTo(tester.getTopLeft(filters).dy),
    );
    expect(find.text('Review report'), findsOneWidget);

    await tester.drag(list, const Offset(0, -1500));
    await tester.pump();
    await tester.pump();
    expect(tester.takeException(), isNull);
    expect(_findingsOffset(tester), greaterThan(0));

    // Widen past the breakpoint: the same report element moves to its own
    // column rather than being rebuilt from a loading state.
    tester
        .state<ScrollableState>(
          find.descendant(of: list, matching: find.byType(Scrollable)).first,
        )
        .position
        .jumpTo(0);
    await tester.pump();
    final reportElement = tester.element(report);
    tester.view.physicalSize = const Size(2800, 1800);
    await tester.pump();
    await tester.pump();
    expect(tester.takeException(), isNull);
    expect(tester.element(report), same(reportElement));
    expect(find.descendant(of: list, matching: report), findsNothing);
    expect(find.text('Review report'), findsOneWidget);

    // And back: the same report and the same list stack again.
    final listElement = tester.element(list);
    tester.view.physicalSize = const Size(1400, 1800);
    await tester.pump();
    await tester.pump();
    expect(tester.takeException(), isNull);
    expect(tester.element(report), same(reportElement));
    expect(tester.element(list), same(listElement));
    expect(find.descendant(of: list, matching: report), findsOneWidget);
  });

  testWidgets('wide, RTL: the columns mirror', (tester) async {
    tester.view.physicalSize = const Size(2800, 1800);
    tester.view.devicePixelRatio = 2;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(_published(Stream.value(_findings(3)), rtl: true));
    await tester.pump();
    await tester.pump();
    await tester.pump();
    expect(tester.takeException(), isNull);

    expect(
      tester.getTopLeft(find.byType(ArtifactDetailView)).dx,
      greaterThanOrEqualTo(
        tester.getTopRight(find.byType(ReviewAccordionList)).dx,
      ),
    );
  });

  testWidgets('narrow: a review with no findings still shows its report', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1400, 1800);
    tester.view.devicePixelRatio = 2;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(_published(Stream.value(const <Message>[])));
    await tester.pump();
    await tester.pump();
    await tester.pump();
    expect(tester.takeException(), isNull);

    final l10n = await appLocalizationsDelegate.load(const Locale('en'));
    expect(find.text('Review report'), findsOneWidget);
    expect(find.text(l10n.reviewNoFindingsTitle), findsOneWidget);
  });
}
