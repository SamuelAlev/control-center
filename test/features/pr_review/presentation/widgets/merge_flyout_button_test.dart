import 'package:cc_data/cc_data.dart' show RemoteReviewStudioRepository;
import 'package:cc_domain/cc_domain.dart' show RpcErrorCodes;
import 'package:cc_domain/features/pr_review/domain/entities/check_run.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pr_review_submission.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pr_user.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pull_request.dart';
import 'package:cc_domain/features/pr_review/domain/providers/forge_capabilities.dart'
    show ForgeCapability;
import 'package:cc_domain/features/pr_review/domain/repositories/pr_review_repository.dart';
import 'package:cc_rpc/cc_rpc.dart' show RemoteRpcException;
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/pr_review/presentation/widgets/merge_flyout_button.dart';
import 'package:control_center/features/pr_review/providers/pr_merge_conflicts_providers.dart';
import 'package:control_center/features/pr_review/providers/pr_review_providers.dart';
import 'package:control_center/features/pr_review/providers/review_studio_providers.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../helpers/test_wrap.dart';

PullRequest _pr({
  bool isDraft = false,
  PrState state = PrState.open,
  List<PrUser> requestedReviewers = const [],
  PrMergeableState mergeableState = PrMergeableState.unknown,
  PrReviewDecision reviewDecision = PrReviewDecision.none,
}) {
  return PullRequest(
    id: 1,
    number: 42,
    title: 'Test PR',
    body: 'PR body',
    state: state,
    isDraft: isDraft,
    author: const PrUser(login: 'author', avatarUrl: ''),
    createdAt: DateTime(2024, 1, 1),
    updatedAt: DateTime(2024, 6, 10),
    repoFullName: 'owner/repo',
    htmlUrl: 'https://github.com/owner/repo/pull/42',
    requestedReviewers: requestedReviewers,
    mergeableState: mergeableState,
    reviewDecision: reviewDecision,
  );
}

CheckRun _check({
  required String name,
  required CheckRunStatus status,
  required CheckRunConclusion conclusion,
}) {
  return CheckRun(name: name, status: status, conclusion: conclusion);
}

PrReviewSubmission _review({
  required PrReviewSubmissionState state,
  required String login,
}) {
  return PrReviewSubmission(
    state: state,
    author: PrUser(login: login, avatarUrl: ''),
    body: '',
  );
}

/// The PR identity [MergeFlyoutButton] is keyed by in this suite.
const _prRef = (
  workspaceId: 'ws',
  repoFullName: 'owner/repo',
  number: 42,
  forge: null,
);

Widget _wrap(MergeFlyoutButton child) => testWrap(child);

Widget _wrapWith(
  MergeFlyoutButton child, {
  required List<Override> overrides,
}) => testWrap(ProviderScope(overrides: overrides, child: child));

/// Records the conflict fixes the flyout starts.
class _FakeStudio implements RemoteReviewStudioRepository {
  final fixes = <(String, String, String, int)>[];

  @override
  Future<Map<String, dynamic>> fixMergeConflicts({
    required String workspaceId,
    required String owner,
    required String repo,
    required int prNumber,
  }) async {
    fixes.add((workspaceId, owner, repo, prNumber));
    return {'space_id': 's', 'conversation_id': 'c'};
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

/// Answers every merge the way GitHub answers a conflicting branch.
class _RefusingRepo implements PrReviewRepository {
  @override
  Future<PrMergeOutcome> mergePullRequest({
    required int prNumber,
    required String mergeMethod,
    String? commitTitle,
    String? commitMessage,
    String? idempotencyKey,
  }) => Future.error(
    RemoteRpcException(
      RpcErrorCodes.prNotMergeable,
      'Pull Request has merge conflicts',
      {'has_conflicts': true},
    ),
  );

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

/// Pump enough time to clear CcButton animation timers.
Future<void> _settleTimers(WidgetTester tester) async {
  await tester.pump(const Duration(milliseconds: 200));
}

/// Finds the [CcTextField] carrying [hint] regardless of whether the hint is
/// currently visible (it is hidden once the field has text).
Finder _fieldWithHint(String hint) =>
    find.byWidgetPredicate((w) => w is CcTextField && w.hintText == hint);

/// The flyout trigger, whatever its state label: the one small button that
/// carries the merge or conflict glyph (the flyout's own buttons carry none).
final _trigger = find.byWidgetPredicate(
  (w) =>
      w is CcButton &&
      (w.icon == AppIcons.gitMerge || w.icon == AppIcons.alertTriangle),
);

/// The variant of the trigger.
CcButtonVariant _triggerVariant(WidgetTester tester) =>
    tester.widget<CcButton>(_trigger).variant;

/// The label of the trigger.
String? _triggerLabel(WidgetTester tester) =>
    (tester.widget<CcButton>(_trigger).child as Text).data;

/// Opens the flyout and lets its button animations settle.
Future<void> _openFlyout(WidgetTester tester) async {
  await tester.tap(_trigger);
  await tester.pump();
  await _settleTimers(tester);
}

void main() {
  // ── Visibility ──────────────────────────────────────────────────────────

  testWidgets('renders merge button for open non-draft PR', (tester) async {
    await tester.pumpWidget(
      _wrap(
        MergeFlyoutButton(
          pr: _pr(),
          owner: 'owner',
          prRef: _prRef,
          repo: 'repo',
          checks: const [],
          reviews: const [],
        ),
      ),
    );
    expect(find.text('Merge'), findsOneWidget);
  });

  testWidgets('renders nothing when PR is a draft', (tester) async {
    await tester.pumpWidget(
      _wrap(
        MergeFlyoutButton(
          pr: _pr(isDraft: true),
          owner: 'owner',
          prRef: _prRef,
          repo: 'repo',
          checks: const [],
          reviews: const [],
        ),
      ),
    );
    expect(find.text('Merge'), findsNothing);
  });

  testWidgets('renders nothing when PR is closed', (tester) async {
    await tester.pumpWidget(
      _wrap(
        MergeFlyoutButton(
          pr: _pr(state: PrState.closed),
          owner: 'owner',
          prRef: _prRef,
          repo: 'repo',
          checks: const [],
          reviews: const [],
        ),
      ),
    );
    expect(find.text('Merge'), findsNothing);
  });

  testWidgets('renders nothing when PR is merged', (tester) async {
    await tester.pumpWidget(
      _wrap(
        MergeFlyoutButton(
          pr: _pr(state: PrState.merged),
          owner: 'owner',
          prRef: _prRef,
          repo: 'repo',
          checks: const [],
          reviews: const [],
        ),
      ),
    );
    expect(find.text('Merge'), findsNothing);
  });

  // ── Flyout open / close ────────────────────────────────────────────────

  testWidgets('tapping merge button opens flyout', (tester) async {
    await tester.pumpWidget(
      _wrap(
        MergeFlyoutButton(
          pr: _pr(),
          owner: 'owner',
          prRef: _prRef,
          repo: 'repo',
          checks: const [],
          reviews: const [],
        ),
      ),
    );
    await tester.tap(_trigger);
    await tester.pump();
    await _settleTimers(tester);
    // Flyout title appears
    expect(find.text('Merge pull request'), findsAtLeastNWidgets(1));
  });

  testWidgets('tapping merge again closes flyout', (tester) async {
    await tester.pumpWidget(
      _wrap(
        MergeFlyoutButton(
          pr: _pr(),
          owner: 'owner',
          prRef: _prRef,
          repo: 'repo',
          checks: const [],
          reviews: const [],
        ),
      ),
    );
    await tester.tap(_trigger);
    await tester.pump();
    await _settleTimers(tester);
    expect(find.text('Squash and merge'), findsOneWidget);

    await tester.tap(_trigger);
    await tester.pump();
    await _settleTimers(tester);
    expect(find.text('Squash and merge'), findsNothing);
  });

  testWidgets('the flyout holds Tab and hands focus back on Escape', (
    tester,
  ) async {
    await tester.pumpWidget(
      _wrap(
        MergeFlyoutButton(
          pr: _pr(),
          owner: 'owner',
          prRef: _prRef,
          repo: 'repo',
          checks: const [],
          reviews: const [],
        ),
      ),
    );
    final trigger = Focus.of(tester.element(find.text('Merge')));
    await _openFlyout(tester);

    bool inFlyout() {
      final node = FocusManager.instance.primaryFocus;
      return node != null &&
          (node.debugLabel == 'merge-flyout' ||
              node.ancestors.any((a) => a.debugLabel == 'merge-flyout'));
    }

    expect(inFlyout(), isTrue, reason: 'opening moves focus into the form');
    // More presses than the form has controls: Tab wraps inside it instead of
    // walking out to the page behind the barrier.
    for (var i = 0; i < 12; i++) {
      await tester.sendKeyEvent(LogicalKeyboardKey.tab);
      await tester.pump();
      expect(inFlyout(), isTrue, reason: 'Tab press ${i + 1}');
    }

    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await tester.pump();
    await _settleTimers(tester);
    expect(find.text('Squash and merge'), findsNothing);
    expect(FocusManager.instance.primaryFocus, trigger);
  });

  // ── Merge method ───────────────────────────────────────────────────────

  testWidgets('flyout shows the merge method segmented control', (
    tester,
  ) async {
    await tester.pumpWidget(
      _wrap(
        MergeFlyoutButton(
          pr: _pr(),
          owner: 'owner',
          prRef: _prRef,
          repo: 'repo',
          checks: const [],
          reviews: const [],
        ),
      ),
    );
    await tester.tap(_trigger);
    await tester.pump();
    await _settleTimers(tester);
    expect(
      find.byWidgetPredicate((w) => w is CcSegmentedToggle),
      findsOneWidget,
    );
    expect(find.text('Squash and merge'), findsOneWidget);
    expect(find.text('Create a merge commit'), findsOneWidget);
    expect(find.text('Rebase and merge'), findsOneWidget);
  });

  testWidgets('commit fields shown for squash (default)', (tester) async {
    await tester.pumpWidget(
      _wrap(
        MergeFlyoutButton(
          pr: _pr(),
          owner: 'owner',
          prRef: _prRef,
          repo: 'repo',
          checks: const [],
          reviews: const [],
        ),
      ),
    );
    await tester.tap(_trigger);
    await tester.pump();
    await _settleTimers(tester);
    // Assert on the fields themselves, not their hint text: the hint is only
    // rendered while a field is empty (CcTextField drops it from the tree
    // instead of keeping an invisible copy the way Material's decorator did),
    // and the title field is pre-filled from the PR.
    expect(_fieldWithHint('Commit title'), findsOneWidget);
    expect(_fieldWithHint('Commit description'), findsOneWidget);
  });

  testWidgets('commit fields shown for merge commit', (tester) async {
    await tester.pumpWidget(
      _wrap(
        MergeFlyoutButton(
          pr: _pr(),
          owner: 'owner',
          prRef: _prRef,
          repo: 'repo',
          checks: const [],
          reviews: const [],
        ),
      ),
    );
    await tester.tap(_trigger);
    await tester.pump();
    await _settleTimers(tester);
    await tester.tap(find.text('Create a merge commit'));
    await tester.pump();
    await _settleTimers(tester);
    // Assert on the fields themselves, not their hint text: the hint is only
    // rendered while a field is empty (CcTextField drops it from the tree
    // instead of keeping an invisible copy the way Material's decorator did),
    // and the title field is pre-filled from the PR.
    expect(_fieldWithHint('Commit title'), findsOneWidget);
    expect(_fieldWithHint('Commit description'), findsOneWidget);
  });

  testWidgets('commit fields hidden for rebase', (tester) async {
    await tester.pumpWidget(
      _wrap(
        MergeFlyoutButton(
          pr: _pr(),
          owner: 'owner',
          prRef: _prRef,
          repo: 'repo',
          checks: const [],
          reviews: const [],
        ),
      ),
    );
    await tester.tap(_trigger);
    await tester.pump();
    await _settleTimers(tester);
    await tester.tap(find.text('Rebase and merge'));
    await tester.pump();
    await _settleTimers(tester);
    expect(find.text('Commit title'), findsNothing);
    expect(find.text('Commit description'), findsNothing);
  });

  // ── Flyout merge button label ──────────────────────────────────────────

  testWidgets('flyout merge button says Merge pull request when clean', (
    tester,
  ) async {
    await tester.pumpWidget(
      _wrap(
        MergeFlyoutButton(
          pr: _pr(),
          owner: 'owner',
          prRef: _prRef,
          repo: 'repo',
          checks: const [],
          reviews: const [],
        ),
      ),
    );
    await tester.tap(_trigger);
    await tester.pump();
    await _settleTimers(tester);
    // Both flyout title and flyout merge button say "Merge pull request"
    expect(find.text('Merge pull request'), findsNWidgets(2));
    expect(find.text('Force merge pull request'), findsNothing);
  });

  testWidgets('flyout merge button says Force merge when check failing', (
    tester,
  ) async {
    final checks = [
      _check(
        name: 'ci',
        status: CheckRunStatus.completed,
        conclusion: CheckRunConclusion.failure,
      ),
    ];
    await tester.pumpWidget(
      _wrap(
        MergeFlyoutButton(
          pr: _pr(),
          owner: 'owner',
          prRef: _prRef,
          repo: 'repo',
          checks: checks,
          reviews: const [],
        ),
      ),
    );
    await tester.tap(_trigger);
    await tester.pump();
    await _settleTimers(tester);
    expect(find.text('Force merge pull request'), findsOneWidget);
  });

  testWidgets('flyout merge button says Force merge when review pending', (
    tester,
  ) async {
    const reviewer = PrUser(login: 'reviewer', avatarUrl: '');
    await tester.pumpWidget(
      _wrap(
        MergeFlyoutButton(
          pr: _pr(requestedReviewers: [reviewer]),
          owner: 'owner',
          prRef: _prRef,
          repo: 'repo',
          checks: const [],
          reviews: const [],
        ),
      ),
    );
    await tester.tap(_trigger);
    await tester.pump();
    await _settleTimers(tester);
    expect(find.text('Force merge pull request'), findsOneWidget);
  });

  // ── Warnings ───────────────────────────────────────────────────────────

  testWidgets('shows checks failing warning', (tester) async {
    final checks = [
      _check(
        name: 'ci',
        status: CheckRunStatus.completed,
        conclusion: CheckRunConclusion.failure,
      ),
    ];
    await tester.pumpWidget(
      _wrap(
        MergeFlyoutButton(
          pr: _pr(),
          owner: 'owner',
          prRef: _prRef,
          repo: 'repo',
          checks: checks,
          reviews: const [],
        ),
      ),
    );
    await tester.tap(_trigger);
    await tester.pump();
    await _settleTimers(tester);
    expect(find.text('Checks failing'), findsOneWidget);
  });

  testWidgets('shows reviews pending warning', (tester) async {
    const reviewer = PrUser(login: 'reviewer', avatarUrl: '');
    await tester.pumpWidget(
      _wrap(
        MergeFlyoutButton(
          pr: _pr(requestedReviewers: [reviewer]),
          owner: 'owner',
          prRef: _prRef,
          repo: 'repo',
          checks: const [],
          reviews: const [],
        ),
      ),
    );
    await tester.tap(_trigger);
    await tester.pump();
    await _settleTimers(tester);
    expect(find.text('Some reviews are pending'), findsOneWidget);
  });

  testWidgets('shows both warnings when checks fail and reviews pending', (
    tester,
  ) async {
    const reviewer = PrUser(login: 'reviewer', avatarUrl: '');
    final checks = [
      _check(
        name: 'ci',
        status: CheckRunStatus.completed,
        conclusion: CheckRunConclusion.failure,
      ),
    ];
    await tester.pumpWidget(
      _wrap(
        MergeFlyoutButton(
          pr: _pr(requestedReviewers: [reviewer]),
          owner: 'owner',
          prRef: _prRef,
          repo: 'repo',
          checks: checks,
          reviews: const [],
        ),
      ),
    );
    await tester.tap(_trigger);
    await tester.pump();
    await _settleTimers(tester);
    expect(find.text('Checks failing'), findsOneWidget);
    expect(find.text('Some reviews are pending'), findsOneWidget);
  });

  testWidgets('no warnings when all clean', (tester) async {
    const reviewer = PrUser(login: 'reviewer', avatarUrl: '');
    final reviews = [
      _review(state: PrReviewSubmissionState.approved, login: 'reviewer'),
    ];
    await tester.pumpWidget(
      _wrap(
        MergeFlyoutButton(
          pr: _pr(requestedReviewers: [reviewer]),
          owner: 'owner',
          prRef: _prRef,
          repo: 'repo',
          checks: const [],
          reviews: reviews,
        ),
      ),
    );
    await tester.tap(_trigger);
    await tester.pump();
    await _settleTimers(tester);
    expect(find.text('Checks failing'), findsNothing);
    expect(find.text('Some reviews are pending'), findsNothing);
  });

  // ── Icons ──────────────────────────────────────────────────────────────

  testWidgets('merge button has git-merge icon', (tester) async {
    await tester.pumpWidget(
      _wrap(
        MergeFlyoutButton(
          pr: _pr(),
          owner: 'owner',
          prRef: _prRef,
          repo: 'repo',
          checks: const [],
          reviews: const [],
        ),
      ),
    );
    expect(find.byIcon(AppIcons.gitMerge), findsOneWidget);
  });

  testWidgets('warnings show alert-triangle icon', (tester) async {
    final checks = [
      _check(
        name: 'ci',
        status: CheckRunStatus.completed,
        conclusion: CheckRunConclusion.failure,
      ),
    ];
    await tester.pumpWidget(
      _wrap(
        MergeFlyoutButton(
          pr: _pr(),
          owner: 'owner',
          prRef: _prRef,
          repo: 'repo',
          checks: checks,
          reviews: const [],
        ),
      ),
    );
    await tester.tap(_trigger);
    await tester.pump();
    await _settleTimers(tester);
    expect(find.byIcon(AppIcons.alertTriangle), findsOneWidget);
  });

  // ── Merge readiness: the trigger label names the state ─────────────────

  testWidgets(
    'main button says Bypass and merge when blocked by failing check',
    (tester) async {
      final checks = [
        _check(
          name: 'ci',
          status: CheckRunStatus.completed,
          conclusion: CheckRunConclusion.failure,
        ),
      ];
      await tester.pumpWidget(
        _wrap(
          MergeFlyoutButton(
            pr: _pr(),
            owner: 'owner',
            prRef: _prRef,
            repo: 'repo',
            checks: checks,
            reviews: const [],
          ),
        ),
      );
      expect(find.text('Bypass and merge'), findsOneWidget);
      expect(find.text('Merge'), findsNothing);
    },
  );

  testWidgets('main button says Merge when pending checks', (tester) async {
    final checks = [
      _check(
        name: 'ci',
        status: CheckRunStatus.inProgress,
        conclusion: CheckRunConclusion.success,
      ),
    ];
    await tester.pumpWidget(
      _wrap(
        MergeFlyoutButton(
          pr: _pr(),
          owner: 'owner',
          prRef: _prRef,
          repo: 'repo',
          checks: checks,
          reviews: const [],
        ),
      ),
    );
    expect(find.text('Merge'), findsOneWidget);
  });

  // ── Edge: pending check + approved reviews → clean merge ───────────────

  testWidgets('in-progress check with approved reviews is still clean', (
    tester,
  ) async {
    const reviewer = PrUser(login: 'reviewer', avatarUrl: '');
    final reviews = [
      _review(state: PrReviewSubmissionState.approved, login: 'reviewer'),
    ];
    final checks = [
      _check(
        name: 'ci',
        status: CheckRunStatus.inProgress,
        conclusion: CheckRunConclusion.success,
      ),
    ];
    await tester.pumpWidget(
      _wrap(
        MergeFlyoutButton(
          pr: _pr(requestedReviewers: [reviewer]),
          owner: 'owner',
          prRef: _prRef,
          repo: 'repo',
          checks: checks,
          reviews: reviews,
        ),
      ),
    );
    await tester.tap(_trigger);
    await tester.pump();
    await _settleTimers(tester);
    // _allChecksPass uses isSuccess (conclusion check, not status), so in-progress
    // with success conclusion passes. Combined with approved reviews → clean.
    expect(find.text('Force merge pull request'), findsNothing);
  });

  // ── The forge's own mergeability verdict wins ──────────────────────────
  //
  // The local check/review signals cannot tell a REQUIRED check from an
  // optional one, nor see a conflict with the base branch. When GitHub has
  // computed `mergeable_state`, that verdict decides the button's color.

  testWidgets('mergeable PR is primary even with an optional check red', (
    tester,
  ) async {
    const reviewer = PrUser(login: 'reviewer', avatarUrl: '');
    final checks = [
      _check(
        name: 'optional-lint',
        status: CheckRunStatus.completed,
        conclusion: CheckRunConclusion.failure,
      ),
    ];
    await tester.pumpWidget(
      _wrap(
        MergeFlyoutButton(
          pr: _pr(
            requestedReviewers: const [reviewer],
            mergeableState: PrMergeableState.clean,
          ),
          prRef: _prRef,
          owner: 'owner',
          repo: 'repo',
          checks: checks,
          reviews: const [],
        ),
      ),
    );
    expect(_triggerVariant(tester), CcButtonVariant.primary);

    await _openFlyout(tester);
    // Still a plain merge, not an override — GitHub would take it.
    expect(find.text('Force merge pull request'), findsNothing);
    // The red check is still reported; it just doesn't block.
    expect(find.text('Checks failing'), findsOneWidget);
  });

  testWidgets('has_hooks is mergeable → primary', (tester) async {
    await tester.pumpWidget(
      _wrap(
        MergeFlyoutButton(
          pr: _pr(mergeableState: PrMergeableState.hasHooks),
          owner: 'owner',
          prRef: _prRef,
          repo: 'repo',
          checks: const [],
          reviews: const [],
        ),
      ),
    );
    expect(_triggerVariant(tester), CcButtonVariant.primary);
  });

  testWidgets('unstable (non-required check red) is pending, not danger', (
    tester,
  ) async {
    await tester.pumpWidget(
      _wrap(
        MergeFlyoutButton(
          pr: _pr(mergeableState: PrMergeableState.unstable),
          owner: 'owner',
          prRef: _prRef,
          repo: 'repo',
          checks: const [],
          reviews: const [],
        ),
      ),
    );
    expect(_triggerVariant(tester), CcButtonVariant.secondary);

    await _openFlyout(tester);
    expect(find.text('Force merge pull request'), findsNothing);
  });

  testWidgets(
    'a conflict turns the button into Resolve conflicts with the files',
    (tester) async {
      await tester.pumpWidget(
        _wrapWith(
          MergeFlyoutButton(
            pr: _pr(mergeableState: PrMergeableState.dirty),
            owner: 'owner',
            prRef: _prRef,
            repo: 'repo',
            checks: const [],
            reviews: const [],
          ),
          overrides: [
            // GitHub resolves conflicts; the test repo row is not seeded.
            prSupportsProvider((
              _prRef,
              ForgeCapability.mergeConflictResolution,
            )).overrideWithValue(true),
            prMergeConflictsProvider(_prRef).overrideWith(
              (ref) async => const PrMergeConflictList(
                files: ['lib/a.dart', 'lib/b.dart'],
                baseRef: 'main',
              ),
            ),
          ],
        ),
      );
      expect(find.text('Merge'), findsNothing);
      final trigger = tester.widget<CcButton>(
        find.widgetWithText(CcButton, 'Resolve conflicts'),
      );
      expect(trigger.variant, CcButtonVariant.secondary);
      expect(trigger.icon, AppIcons.alertTriangle);

      await tester.tap(_trigger);
      await tester.pump();
      await _settleTimers(tester);

      expect(
        find.text('This branch has conflicts that must be resolved'),
        findsOneWidget,
      );
      expect(find.text('2 files conflict with main'), findsOneWidget);
      expect(find.text('lib/a.dart'), findsOneWidget);
      expect(find.text('lib/b.dart'), findsOneWidget);
      expect(find.text('Ask AI to fix conflicts'), findsOneWidget);
      // GitHub refuses this merge outright; there is nothing to confirm.
      expect(find.text('Merge pull request'), findsNothing);
      expect(find.text('Force merge pull request'), findsNothing);
    },
  );

  testWidgets('asking AI starts the fix for this PR and closes the flyout', (
    tester,
  ) async {
    final studio = _FakeStudio();
    await tester.pumpWidget(
      _wrapWith(
        MergeFlyoutButton(
          pr: _pr(mergeableState: PrMergeableState.dirty),
          owner: 'owner',
          prRef: _prRef,
          repo: 'repo',
          checks: const [],
          reviews: const [],
        ),
        overrides: [
          // GitHub resolves conflicts; the test repo row is not seeded.
          prSupportsProvider((
            _prRef,
            ForgeCapability.mergeConflictResolution,
          )).overrideWithValue(true),
          prMergeConflictsProvider(_prRef).overrideWith(
            (ref) async =>
                const PrMergeConflictList(files: ['a.dart'], baseRef: 'main'),
          ),
          reviewStudioRepositoryProvider.overrideWithValue(studio),
        ],
      ),
    );
    await tester.tap(_trigger);
    await tester.pump();
    await _settleTimers(tester);

    await tester.tap(find.text('Ask AI to fix conflicts'));
    await tester.pump();
    await _settleTimers(tester);

    expect(studio.fixes, [('ws', 'owner', 'repo', 42)]);
    expect(find.text('Ask AI to fix conflicts'), findsNothing);
    expect(
      find.text(
        "An agent is resolving the conflicts in this pull request's chat",
      ),
      findsOneWidget,
    );
    await tester.pump(const Duration(seconds: 10));
  });

  testWidgets('a merge refused for conflicts shows the reason and the files', (
    tester,
  ) async {
    await tester.pumpWidget(
      _wrapWith(
        MergeFlyoutButton(
          pr: _pr(),
          owner: 'owner',
          prRef: _prRef,
          repo: 'repo',
          checks: const [],
          reviews: const [],
        ),
        overrides: [
          // GitHub resolves conflicts; the test repo row is not seeded.
          prSupportsProvider((
            _prRef,
            ForgeCapability.mergeConflictResolution,
          )).overrideWithValue(true),
          prRepositoryProvider(_prRef).overrideWith((ref) => _RefusingRepo()),
          prMergeConflictsProvider(_prRef).overrideWith(
            (ref) async =>
                const PrMergeConflictList(files: ['x.dart'], baseRef: 'main'),
          ),
        ],
      ),
    );
    await _openFlyout(tester);
    await tester.tap(find.widgetWithText(CcButton, 'Merge pull request'));
    await tester.pump();
    await _settleTimers(tester);

    expect(
      find.text('Failed to merge: Pull Request has merge conflicts'),
      findsOneWidget,
    );
    expect(find.text('Resolve conflicts'), findsOneWidget);
    expect(find.text('x.dart'), findsOneWidget);
    expect(find.text('Ask AI to fix conflicts'), findsOneWidget);
    await tester.pump(const Duration(seconds: 10));
  });

  testWidgets('branch protection block offers a bypass and says so', (
    tester,
  ) async {
    await tester.pumpWidget(
      _wrap(
        MergeFlyoutButton(
          pr: _pr(mergeableState: PrMergeableState.blocked),
          owner: 'owner',
          prRef: _prRef,
          repo: 'repo',
          checks: const [],
          reviews: const [],
        ),
      ),
    );
    expect(_triggerVariant(tester), CcButtonVariant.destructive);
    expect(_triggerLabel(tester), 'Bypass and merge');

    await _openFlyout(tester);
    expect(find.text('Branch protection blocks this merge'), findsOneWidget);
  });

  testWidgets('branch behind base offers a bypass and says so', (tester) async {
    await tester.pumpWidget(
      _wrap(
        MergeFlyoutButton(
          pr: _pr(mergeableState: PrMergeableState.behind),
          owner: 'owner',
          prRef: _prRef,
          repo: 'repo',
          checks: const [],
          reviews: const [],
        ),
      ),
    );
    expect(_triggerVariant(tester), CcButtonVariant.destructive);
    expect(_triggerLabel(tester), 'Bypass and merge');

    await _openFlyout(tester);
    expect(
      find.text('This branch is out of date with the base branch'),
      findsOneWidget,
    );
  });

  // ── Fallback while GitHub hasn't computed mergeability ─────────────────

  testWidgets('unknown mergeability falls back to local signals', (
    tester,
  ) async {
    final checks = [
      _check(
        name: 'ci',
        status: CheckRunStatus.completed,
        conclusion: CheckRunConclusion.failure,
      ),
    ];
    await tester.pumpWidget(
      _wrap(
        MergeFlyoutButton(
          pr: _pr(),
          owner: 'owner',
          prRef: _prRef,
          repo: 'repo',
          checks: checks,
          reviews: const [],
        ),
      ),
    );
    expect(_triggerVariant(tester), CcButtonVariant.destructive);
    expect(_triggerLabel(tester), 'Bypass and merge');
  });

  testWidgets('unknown mergeability with everything green is primary', (
    tester,
  ) async {
    await tester.pumpWidget(
      _wrap(
        MergeFlyoutButton(
          pr: _pr(),
          owner: 'owner',
          prRef: _prRef,
          repo: 'repo',
          checks: const [],
          reviews: const [],
        ),
      ),
    );
    expect(_triggerVariant(tester), CcButtonVariant.primary);
  });

  testWidgets('review decision beats the requested-reviewer heuristic', (
    tester,
  ) async {
    const reviewer = PrUser(login: 'reviewer', avatarUrl: '');
    await tester.pumpWidget(
      _wrap(
        MergeFlyoutButton(
          // A reviewer is still on the request list but GitHub has already
          // rolled the decision up to approved (they are not required).
          pr: _pr(
            requestedReviewers: const [reviewer],
            reviewDecision: PrReviewDecision.approved,
          ),
          prRef: _prRef,
          owner: 'owner',
          repo: 'repo',
          checks: const [],
          reviews: const [],
        ),
      ),
    );
    expect(_triggerVariant(tester), CcButtonVariant.primary);

    await _openFlyout(tester);
    expect(find.text('Some reviews are pending'), findsNothing);
  });

  testWidgets('changes requested blocks the fallback path', (tester) async {
    await tester.pumpWidget(
      _wrap(
        MergeFlyoutButton(
          pr: _pr(reviewDecision: PrReviewDecision.changesRequested),
          owner: 'owner',
          prRef: _prRef,
          repo: 'repo',
          checks: const [],
          reviews: const [],
        ),
      ),
    );
    expect(_triggerVariant(tester), CcButtonVariant.destructive);
    expect(_triggerLabel(tester), 'Bypass and merge');
  });

  testWidgets('a conflict without the agent fix keeps the plain label', (
    tester,
  ) async {
    // The repo row is not seeded, so the forge offers no conflict resolution.
    await tester.pumpWidget(
      _wrap(
        MergeFlyoutButton(
          pr: _pr(mergeableState: PrMergeableState.dirty),
          owner: 'owner',
          prRef: _prRef,
          repo: 'repo',
          checks: const [],
          reviews: const [],
        ),
      ),
    );
    expect(_triggerLabel(tester), 'Conflicts');
    expect(find.text('Resolve conflicts'), findsNothing);
  });

  testWidgets('the flyout names the branches and the commits a squash folds', (
    tester,
  ) async {
    final pr = PullRequest(
      id: 1,
      number: 42,
      title: 'Test PR',
      body: '',
      state: PrState.open,
      isDraft: false,
      author: const PrUser(login: 'author', avatarUrl: ''),
      createdAt: DateTime(2024),
      updatedAt: DateTime(2024),
      repoFullName: 'owner/repo',
      htmlUrl: 'https://github.com/owner/repo/pull/42',
      baseRef: 'main',
      headRef: 'feat/linting-baseline',
      commitsCount: 10,
    );
    await tester.pumpWidget(
      _wrap(
        MergeFlyoutButton(
          pr: pr,
          owner: 'owner',
          prRef: _prRef,
          repo: 'repo',
          checks: const [],
          reviews: const [],
        ),
      ),
    );
    await _openFlyout(tester);
    expect(find.text('main ← feat/linting-baseline'), findsOneWidget);
    expect(
      find.bySemanticsLabel('Merges feat/linting-baseline into main'),
      findsOneWidget,
    );
    expect(find.text('10 commits will be squashed'), findsOneWidget);

    // A merge commit keeps the commits; the note is squash's alone.
    await tester.tap(find.text('Create a merge commit'));
    await tester.pump();
    await _settleTimers(tester);
    expect(find.text('10 commits will be squashed'), findsNothing);
    expect(find.text('main ← feat/linting-baseline'), findsOneWidget);
  });

  testWidgets('a commit count the forge has not reported says nothing', (
    tester,
  ) async {
    await tester.pumpWidget(
      _wrap(
        MergeFlyoutButton(
          pr: _pr(),
          owner: 'owner',
          prRef: _prRef,
          repo: 'repo',
          checks: const [],
          reviews: const [],
        ),
      ),
    );
    await _openFlyout(tester);
    expect(find.textContaining('will be squashed'), findsNothing);
  });
}
