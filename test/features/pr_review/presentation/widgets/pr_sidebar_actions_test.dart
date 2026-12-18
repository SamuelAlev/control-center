import 'dart:async';

import 'package:cc_domain/core/domain/entities/repo.dart';
import 'package:cc_domain/features/pr_review/domain/entities/check_run.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pr_file.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pr_review_submission.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pr_user.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pull_request.dart';
import 'package:cc_domain/features/pr_review/domain/providers/forge_capabilities.dart';
import 'package:cc_domain/features/pr_review/domain/repositories/pr_review_repository.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/core/theme/font_settings.dart';
import 'package:control_center/features/forge/providers/forge_providers.dart';
import 'package:control_center/features/pr_review/presentation/widgets/merge_flyout_button.dart';
import 'package:control_center/features/pr_review/presentation/widgets/pr_detail_skeleton.dart';
import 'package:control_center/features/pr_review/presentation/widgets/pr_draft_actions.dart';
import 'package:control_center/features/pr_review/presentation/widgets/pr_sidebar_actions.dart';
import 'package:control_center/features/pr_review/presentation/widgets/review_overlay.dart';
import 'package:control_center/features/pr_review/providers/pr_filter_providers.dart';
import 'package:control_center/features/pr_review/providers/pr_review_providers.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../helpers/test_wrap.dart';

const _prRef = (
  workspaceId: 'ws',
  repoFullName: 'acme/shop-ui',
  number: 12,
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

PullRequest _pr({
  PrState state = PrState.open,
  bool isDraft = false,
  String author = 'alice',
  PrMergeableState mergeableState = PrMergeableState.clean,
}) => PullRequest(
  id: 12,
  number: 12,
  title: 'Add the cart drawer',
  body: '',
  state: state,
  isDraft: isDraft,
  author: PrUser(login: author, avatarUrl: ''),
  createdAt: DateTime.utc(2026),
  updatedAt: DateTime.utc(2026),
  repoFullName: 'acme/shop-ui',
  htmlUrl: 'https://example.com/acme/shop-ui/pull/12',
  headSha: 'deadbeef',
  baseRef: 'main',
  headRef: 'feat/cart-drawer',
  mergeableState: mergeableState,
);

PrReviewSubmission _review(PrReviewSubmissionState state, String login) =>
    PrReviewSubmission(
      state: state,
      author: PrUser(login: login, avatarUrl: ''),
      body: '',
    );

List<Override> _overrides({
  String viewer = 'sam',
  RepoPermission permission = RepoPermission.write,
  Future<RepoPermission>? permissionAnswer,
  List<PrReviewSubmission> reviews = const [],
  List<CheckRun> checks = const [],
  List<PrFile>? files,
  bool canFixConflicts = false,
}) => [
  codeFontFamilyProvider.overrideWithValue('Fira Code'),
  forgeCapabilitiesProvider.overrideWith((ref) async => kForgeCapabilities),
  prRepoRowProvider(_prRef).overrideWith((ref) => _repo),
  prRepositoryProvider(
    _prRef,
  ).overrideWith((ref) => const EmptyPrReviewRepository()),
  currentUserLoginProvider.overrideWithValue(viewer),
  currentUserLoginForPrProvider(_prRef).overrideWithValue(viewer),
  repoPermissionProvider((owner: 'acme', repo: 'shop-ui')).overrideWith(
    (ref) async => await (permissionAnswer ?? Future.value(permission)),
  ),
  prCheckRunsProvider(_prRef).overrideWith((ref) => Stream.value(checks)),
  prReviewsProvider(_prRef).overrideWith((ref) => Stream.value(reviews)),
  if (files != null)
    prFileIndexProvider(_prRef).overrideWith((ref) => Stream.value(files)),
  prSupportsProvider((
    _prRef,
    ForgeCapability.mergeConflictResolution,
  )).overrideWithValue(canFixConflicts),
];

/// Pumps the block alone in a rail-wide column.
Future<void> _pump(
  WidgetTester tester,
  PullRequest pr, {
  List<Override> overrides = const [],
  double width = 300,
  TextDirection? textDirection,
}) async {
  tester.view.physicalSize = const Size(1200, 900);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    testWrap(
      ProviderScope(
        overrides: overrides,
        child: Align(
          alignment: AlignmentDirectional.topEnd,
          child: SizedBox(
            width: width,
            child: PrSidebarActions(pr: pr, prRef: _prRef),
          ),
        ),
      ),
      textDirection: textDirection,
    ),
  );
  // Let the permission future and the streams answer.
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 200));
}

/// The label of the review trigger.
String? _reviewLabel(WidgetTester tester) => _label(
  tester,
  find.descendant(
    of: find.byType(ReviewOverlayButton),
    matching: find.byType(CcButton),
  ),
);

/// The label of the merge trigger.
String? _mergeLabel(WidgetTester tester) => _label(
  tester,
  find.descendant(
    of: find.byType(MergeFlyoutButton),
    matching: find.byType(CcButton),
  ),
);

String? _label(WidgetTester tester, Finder button) =>
    (tester.widget<CcButton>(button.first).child as Text).data;

void main() {
  group('who sees what', () {
    testWidgets('the merge slot is held until the permission answers', (
      tester,
    ) async {
      final permission = Completer<RepoPermission>();
      await _pump(
        tester,
        _pr(),
        overrides: _overrides(permissionAnswer: permission.future),
      );
      // No merge action yet, but its row is taken: review does not move
      // when it arrives.
      expect(find.byType(MergeFlyoutButton), findsNothing);
      expect(find.byType(PrSkeletonBar), findsOneWidget);
      final review = tester.getRect(find.byType(ReviewOverlayButton));

      permission.complete(RepoPermission.write);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 200));
      expect(_mergeLabel(tester), 'Merge');
      expect(find.byType(PrSkeletonBar), findsNothing);
      expect(tester.getRect(find.byType(ReviewOverlayButton)), review);
    });

    testWidgets('a viewer who cannot write keeps no merge slot', (
      tester,
    ) async {
      await _pump(
        tester,
        _pr(),
        overrides: _overrides(permission: RepoPermission.read),
      );
      expect(find.byType(MergeFlyoutButton), findsNothing);
      expect(find.byType(PrSkeletonBar), findsNothing);
    });

    testWidgets('an open PR shows review then merge to a writer', (
      tester,
    ) async {
      await _pump(tester, _pr(), overrides: _overrides());
      expect(_mergeLabel(tester), 'Merge');
      expect(_reviewLabel(tester), 'Review');
      // In the rail the actions stack as full-width rows; review leads.
      final mergeRect = tester.getRect(find.byType(MergeFlyoutButton));
      final reviewRect = tester.getRect(find.byType(ReviewOverlayButton));
      expect(reviewRect.top, lessThan(mergeRect.top));
      expect(mergeRect.left, reviewRect.left);
      expect(mergeRect.width, reviewRect.width);
      // Mergeable and not yet reviewed: both actions are filled.
      final merge = tester.widget<CcButton>(
        find.descendant(
          of: find.byType(MergeFlyoutButton),
          matching: find.byType(CcButton),
        ),
      );
      final review = tester.widget<CcButton>(
        find.descendant(
          of: find.byType(ReviewOverlayButton),
          matching: find.byType(CcButton),
        ),
      );
      expect(merge.variant, CcButtonVariant.primary);
      expect(review.variant, CcButtonVariant.primary);
      expect(find.bySemanticsLabel('Pull request actions'), findsOneWidget);
    });

    testWidgets('under the title the actions sit in a row, review first', (
      tester,
    ) async {
      // Wider than any rail: the page-wide slot under the title.
      await _pump(tester, _pr(), overrides: _overrides(), width: 600);
      final merge = tester.getRect(find.byType(MergeFlyoutButton));
      final review = tester.getRect(find.byType(ReviewOverlayButton));
      expect(merge.top, review.top);
      expect(review.left, lessThan(merge.left));
    });

    testWidgets('a read-only viewer gets review only', (tester) async {
      await _pump(
        tester,
        _pr(),
        overrides: _overrides(permission: RepoPermission.read),
      );
      expect(find.byType(MergeFlyoutButton), findsNothing);
      expect(_reviewLabel(tester), 'Review');
    });

    testWidgets('the author with write access gets merge only', (tester) async {
      await _pump(tester, _pr(author: 'sam'), overrides: _overrides());
      expect(find.byType(ReviewOverlayButton), findsNothing);
      expect(_mergeLabel(tester), 'Merge');
      // Their own mergeable pull request: merge is the filled action.
      expect(
        tester.widget<CcButton>(find.byType(CcButton)).variant,
        CcButtonVariant.primary,
      );
    });

    testWidgets('the author without write access gets nothing, no gap', (
      tester,
    ) async {
      await _pump(
        tester,
        _pr(author: 'sam'),
        overrides: _overrides(permission: RepoPermission.read),
      );
      expect(find.byType(CcButton), findsNothing);
      expect(tester.getSize(find.byType(PrSidebarActions)).height, 0);
    });

    for (final state in [PrState.merged, PrState.closed]) {
      testWidgets('a ${state.name} PR renders nothing', (tester) async {
        await _pump(tester, _pr(state: state), overrides: _overrides());
        expect(find.byType(CcButton), findsNothing);
        expect(tester.getSize(find.byType(PrSidebarActions)).height, 0);
      });
    }

    testWidgets('a draft its author can publish offers Ready for review', (
      tester,
    ) async {
      await _pump(
        tester,
        _pr(isDraft: true, author: 'sam'),
        overrides: _overrides(),
      );
      expect(find.byType(MarkReadyForReviewButton), findsOneWidget);
      expect(find.byType(ReviewOverlayButton), findsNothing);
      // A draft cannot be merged.
      expect(find.byType(MergeFlyoutButton), findsNothing);
    });

    testWidgets('a draft a reader cannot publish still offers review', (
      tester,
    ) async {
      await _pump(
        tester,
        _pr(isDraft: true),
        overrides: _overrides(permission: RepoPermission.read),
      );
      expect(find.byType(MarkReadyForReviewButton), findsNothing);
      expect(_reviewLabel(tester), 'Review');
    });

    testWidgets('a viewer not signed in still reaches the composer', (
      tester,
    ) async {
      await _pump(
        tester,
        _pr(),
        overrides: _overrides(viewer: '', permission: RepoPermission.read),
      );
      expect(_reviewLabel(tester), 'Review');
    });
  });

  group('labels follow the state', () {
    testWidgets('rules not met turn merge into a danger bypass', (
      tester,
    ) async {
      await _pump(
        tester,
        _pr(mergeableState: PrMergeableState.blocked),
        overrides: _overrides(),
      );
      expect(_mergeLabel(tester), 'Bypass and merge');
      final merge = tester.widget<CcButton>(
        find.descendant(
          of: find.byType(MergeFlyoutButton),
          matching: find.byType(CcButton),
        ),
      );
      expect(merge.variant, CcButtonVariant.destructive);
    });

    testWidgets('conflicts the forge can fix read Resolve conflicts', (
      tester,
    ) async {
      await _pump(
        tester,
        _pr(mergeableState: PrMergeableState.dirty),
        overrides: _overrides(canFixConflicts: true),
      );
      expect(_mergeLabel(tester), 'Resolve conflicts');
    });

    final verdicts = {
      PrReviewSubmissionState.approved: 'Approved',
      PrReviewSubmissionState.changesRequested: 'Requested changes',
      PrReviewSubmissionState.commented: 'Review again',
    };
    for (final MapEntry(key: state, value: label) in verdicts.entries) {
      testWidgets('the viewer\'s ${state.name} verdict reads "$label"', (
        tester,
      ) async {
        await _pump(
          tester,
          _pr(),
          overrides: _overrides(
            permission: RepoPermission.read,
            reviews: [
              _review(PrReviewSubmissionState.approved, 'bob'),
              _review(state, 'sam'),
            ],
          ),
        );
        expect(_reviewLabel(tester), label);
        // Quiet in the rail: the label and glyph carry the verdict.
        expect(
          tester
              .widget<CcButton>(
                find.descendant(
                  of: find.byType(ReviewOverlayButton),
                  matching: find.byType(CcButton),
                ),
              )
              .variant,
          CcButtonVariant.secondary,
        );
      });
    }
  });

  group('layout and access', () {
    testWidgets('long labels wrap at the rail\'s narrowest without overflow', (
      tester,
    ) async {
      await _pump(
        tester,
        _pr(mergeableState: PrMergeableState.blocked),
        overrides: _overrides(
          reviews: [_review(PrReviewSubmissionState.changesRequested, 'sam')],
        ),
        // The rail's 240px minimum, less its 12px insets.
        width: 216,
      );
      expect(tester.takeException(), isNull);
      expect(_mergeLabel(tester), 'Bypass and merge');
      expect(_reviewLabel(tester), 'Requested changes');
      // Two lines rather than a squeeze.
      expect(
        tester.getTopLeft(find.byType(MergeFlyoutButton)).dy,
        greaterThan(tester.getTopLeft(find.byType(ReviewOverlayButton)).dy),
      );
    });

    testWidgets('RTL mirrors the row and opens both flyouts on screen', (
      tester,
    ) async {
      // Under the title, review leads from the right under RTL.
      await _pump(
        tester,
        _pr(),
        overrides: _overrides(),
        width: 600,
        textDirection: TextDirection.rtl,
      );
      expect(
        tester.getTopRight(find.byType(ReviewOverlayButton)).dx,
        greaterThan(tester.getTopRight(find.byType(MergeFlyoutButton)).dx),
      );

      // In the rail the stacked rows start their labels on the right.
      await _pump(
        tester,
        _pr(),
        overrides: _overrides(),
        textDirection: TextDirection.rtl,
      );
      final mergeRow = tester.getRect(find.byType(MergeFlyoutButton));
      expect(
        tester.getRect(find.text('Merge')).center.dx,
        greaterThan(mergeRow.center.dx),
      );

      await tester.tap(find.text('Merge'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 200));
      expect(tester.takeException(), isNull);
      final form = find.text('Merge pull request').first;
      expect(form, findsOneWidget);
      final formRect = tester.getRect(form);
      expect(formRect.left, greaterThanOrEqualTo(0));
      expect(formRect.right, lessThanOrEqualTo(1200));
      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await tester.pump(const Duration(milliseconds: 200));

      await tester.tap(find.text('Review'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 200));
      expect(tester.takeException(), isNull);
      final heading = tester.getRect(find.text('Finish your review'));
      expect(heading.left, greaterThanOrEqualTo(0));
      expect(heading.right, lessThanOrEqualTo(1200));
    });

    testWidgets('Tab reaches review then merge', (tester) async {
      await _pump(tester, _pr(), overrides: _overrides());
      await tester.sendKeyEvent(LogicalKeyboardKey.tab);
      await tester.pump();
      bool focusedIn(Finder host) {
        final focused = FocusManager.instance.primaryFocus?.context;
        return focused != null &&
            find
                .ancestor(
                  of: find.byElementPredicate((e) => e == focused),
                  matching: host,
                )
                .evaluate()
                .isNotEmpty;
      }

      expect(focusedIn(find.byType(ReviewOverlayButton)), isTrue);
      await tester.sendKeyEvent(LogicalKeyboardKey.tab);
      await tester.pump();
      expect(focusedIn(find.byType(MergeFlyoutButton)), isTrue);
    });

    testWidgets('the review panel says how many files are viewed', (
      tester,
    ) async {
      PrFile file(String name, {bool viewed = false}) => PrFile(
        filename: name,
        status: PrFileStatus.modified,
        additions: 1,
        deletions: 0,
        patch: '',
        viewerViewedState: viewed
            ? PrFileViewedState.viewed
            : PrFileViewedState.unviewed,
      );
      await _pump(
        tester,
        _pr(),
        overrides: _overrides(
          permission: RepoPermission.read,
          files: [
            file('lib/cart.dart', viewed: true),
            file('lib/drawer.dart'),
            file('test/cart_test.dart'),
          ],
        ),
      );
      await tester.tap(find.text('Review'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 200));
      expect(find.text('1 of 3 files viewed'), findsOneWidget);
    });
  });
}
