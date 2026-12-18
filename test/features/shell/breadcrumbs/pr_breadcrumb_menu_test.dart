import 'package:cc_domain/core/domain/value_objects/forge_host.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pr_reminder.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pr_user.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pull_request.dart';
import 'package:cc_domain/features/pr_review/domain/repositories/pr_reminder_repository.dart';
import 'package:cc_domain/features/pr_review/domain/repositories/pr_review_repository.dart';
import 'package:cc_domain/features/pr_review/domain/value_objects/review_level.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/di/demo_providers.dart';
import 'package:control_center/di/providers.dart';
import 'package:control_center/features/pr_review/presentation/widgets/pr_menu/pr_title_bar_menu.dart';
import 'package:control_center/features/pr_review/providers/pr_filter_providers.dart';
import 'package:control_center/features/pr_review/providers/pr_review_providers.dart';
import 'package:control_center/features/settings/providers/workspace_settings_providers.dart';
import 'package:control_center/features/shell/presentation/widgets/title_bar_breadcrumb.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/l10n/localizations_loader.dart';
import 'package:control_center/router/app_router.dart';
import 'package:control_center/router/routes.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

PullRequest _pr() => PullRequest(
  id: 7,
  number: 7,
  title: 'Ship the suite',
  body: '',
  state: PrState.open,
  isDraft: false,
  author: const PrUser(login: 'ada', avatarUrl: ''),
  createdAt: DateTime(2024, 6, 15),
  updatedAt: DateTime(2024, 6, 15),
  repoFullName: 'acme/alpha',
  htmlUrl: 'https://example.com/acme/alpha/pull/7',
  headRef: 'feat/suite',
  additions: 14314,
  deletions: 1,
);

class _NoReminders implements PrReminderRepository {
  @override
  Future<PrReminder?> get({
    required String workspaceId,
    required ForgeHost forge,
    required String repoFullName,
    required int prNumber,
  }) async => null;

  @override
  Future<PrReminder> set({
    required String workspaceId,
    required ForgeHost forge,
    required String repoFullName,
    required int prNumber,
    required String prTitle,
    required DateTime remindAt,
  }) => throw UnimplementedError();

  @override
  Future<void> cancel({
    required String workspaceId,
    required ForgeHost forge,
    required String repoFullName,
    required int prNumber,
  }) async {}
}

Future<GoRouter> _pump(
  WidgetTester tester, {
  required String location,
  TextDirection direction = TextDirection.ltr,
  bool demo = false,
}) async {
  final router = GoRouter(
    initialLocation: location,
    routes: [
      GoRoute(
        path: pullRequestsRoute(workspaceIdParam),
        builder: (_, _) => const _Bar(child: Text('list')),
        routes: [
          GoRoute(
            path: ':owner/:repo/:prNumber',
            builder: (_, _) => const _Bar(child: Text('detail')),
          ),
        ],
      ),
    ],
  );
  addTearDown(router.dispose);
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        routerProvider.overrideWithValue(router),
        prReviewRepositoryProvider.overrideWith(
          (ref) => const EmptyPrReviewRepository(),
        ),
        prDetailProvider.overrideWith((ref, pr) => Stream.value(_pr())),
        prRepoRowProvider.overrideWith((ref, pr) => null),
        prCanEditProvider.overrideWith((ref, pr) => false),
        currentUserLoginForPrProvider.overrideWith((ref, pr) => ''),
        workspaceReviewLevelProvider.overrideWithValue(ReviewLevel.balanced),
        isDemoServerProvider.overrideWithValue(demo),
        prReminderRepositoryProvider.overrideWithValue(_NoReminders()),
      ],
      child: MaterialApp.router(
        localizationsDelegates: [
          ...appLocalizationsDelegates,
          ...GlobalMaterialLocalizations.delegates,
        ],
        supportedLocales: AppLocalizations.supportedLocales,
        locale: const Locale('en'),
        builder: (context, child) =>
            Directionality(textDirection: direction, child: child!),
        routerConfig: router,
      ),
    ),
  );
  await tester.pump();
  return router;
}

/// The menu's "…" button (a CcIconButton draws its own tooltip, so
/// `find.byTooltip` cannot see it).
final _menuButton = find.byWidgetPredicate(
  (w) => w is CcIconButton && w.tooltip == 'More actions',
);

void main() {
  testWidgets('the menu button follows the diff count', (tester) async {
    await _pump(
      tester,
      location: pullRequestDetailRoute('ws1', 'acme/alpha', 7),
    );
    expect(find.text('+14314'), findsOneWidget);
    expect(_menuButton, findsOneWidget);
    final count = tester.getRect(find.text('−1'));
    final button = tester.getRect(_menuButton);
    expect(button.left, greaterThanOrEqualTo(count.right));
    expect(button.left - count.right, lessThan(24));
  });

  testWidgets('in RTL the menu button sits on the diff count\'s left', (
    tester,
  ) async {
    await _pump(
      tester,
      location: pullRequestDetailRoute('ws1', 'acme/alpha', 7),
      direction: TextDirection.rtl,
    );
    final count = tester.getRect(find.text('−1'));
    final button = tester.getRect(_menuButton);
    expect(button.right, lessThanOrEqualTo(count.left));
    expect(count.left - button.right, lessThan(24));
  });

  testWidgets('a route without actions shows no menu button', (tester) async {
    await _pump(tester, location: pullRequestsRoute('ws1'));
    expect(find.text('list'), findsOneWidget);
    expect(_menuButton, findsNothing);
  });

  testWidgets('it opens the pull request menu', (tester) async {
    await _pump(
      tester,
      location: pullRequestDetailRoute('ws1', 'acme/alpha', 7),
    );
    await tester.tap(_menuButton);
    await tester.pumpAndSettle();
    expect(find.text('Open on GitHub'), findsOneWidget);
    expect(find.text('Remind me'), findsOneWidget);
    expect(find.text('Copy'), findsOneWidget);
    expect(find.text('Ask AI'), findsOneWidget);
    // No grants resolved: nothing that edits or merges.
    expect(find.text('Assignees'), findsNothing);
    expect(find.text('Close pull request'), findsNothing);

    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await tester.pumpAndSettle();
    expect(find.text('Open on GitHub'), findsNothing);
    expect(
      FocusManager.instance.primaryFocus?.context
          ?.findAncestorWidgetOfExactType<CcIconButton>()
          ?.tooltip,
      'More actions',
    );
  });

  testWidgets('a right-click on the breadcrumb opens the same menu at the '
      'pointer', (tester) async {
    await _pump(
      tester,
      location: pullRequestDetailRoute('ws1', 'acme/alpha', 7),
    );
    final at = tester.getCenter(find.text('Ship the suite'));
    await tester.tapAt(at, buttons: kSecondaryButton);
    await tester.pumpAndSettle();
    expect(find.text('Open on GitHub'), findsOneWidget);
    expect(find.text('Ask AI'), findsOneWidget);
    final first = tester.getRect(find.text('Open on GitHub'));
    expect(first.left, greaterThanOrEqualTo(at.dx));
    expect(first.left - at.dx, lessThan(48));
    expect(first.top, greaterThanOrEqualTo(at.dy));

    // A panel row opens too: the pointer menu is the button's own menu.
    await tester.tap(find.text('Remind me'));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);

    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await tester.pumpAndSettle();
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await tester.pumpAndSettle();
    expect(find.text('Open on GitHub'), findsNothing);

    // The button still hangs it under itself afterwards.
    await tester.tap(_menuButton);
    await tester.pumpAndSettle();
    final button = tester.getRect(_menuButton);
    final row = tester.getRect(find.text('Open on GitHub'));
    expect(row.top, greaterThan(button.bottom));
    expect(row.left, greaterThan(first.left));
  });

  testWidgets('in RTL the right-click menu opens toward the left of the '
      'pointer', (tester) async {
    await _pump(
      tester,
      location: pullRequestDetailRoute('ws1', 'acme/alpha', 7),
      direction: TextDirection.rtl,
    );
    final at = tester.getCenter(find.text('Ship the suite'));
    await tester.tapAt(at, buttons: kSecondaryButton);
    await tester.pumpAndSettle();
    final first = tester.getRect(find.text('Open on GitHub'));
    expect(first.right, lessThanOrEqualTo(at.dx));
    expect(at.dx - first.right, lessThan(48));
  });

  testWidgets('a right-click on a parent crumb opens nothing', (tester) async {
    await _pump(
      tester,
      location: pullRequestDetailRoute('ws1', 'acme/alpha', 7),
    );
    await tester.tap(find.text('acme/alpha'), buttons: kSecondaryButton);
    await tester.pumpAndSettle();
    expect(find.text('Open on GitHub'), findsNothing);
  });

  testWidgets('keys: the forward arrow opens a submenu (mirrored in RTL), '
      'Escape closes one level at a time', (tester) async {
    await _pump(
      tester,
      location: pullRequestDetailRoute('ws1', 'acme/alpha', 7),
      direction: TextDirection.rtl,
    );
    await tester.tap(_menuButton);
    await tester.pumpAndSettle();
    // Open on GitHub, Remind me, then Copy past the divider.
    for (var i = 0; i < 3; i++) {
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    }
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowLeft);
    await tester.pumpAndSettle();
    expect(find.text('Pull request number'), findsOneWidget);

    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await tester.pumpAndSettle();
    expect(find.text('Pull request number'), findsNothing);
    expect(find.text('Open on GitHub'), findsOneWidget);

    // The forward arrow again, then the back arrow (right in RTL) steps out.
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowLeft);
    await tester.pumpAndSettle();
    expect(find.text('Pull request number'), findsOneWidget);
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
    await tester.pumpAndSettle();
    expect(find.text('Pull request number'), findsNothing);

    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await tester.pumpAndSettle();
    expect(find.text('Open on GitHub'), findsNothing);
  });

  testWidgets('Ask AI opens the review tab and drops a comment deep link', (
    tester,
  ) async {
    final router = await _pump(
      tester,
      location:
          '${pullRequestDetailRoute('ws1', 'acme/alpha', 7)}'
          '?forge=gitlab&tab=pr.diff&comment=901',
    );
    tester.widget<PrTitleBarMenu>(find.byType(PrTitleBarMenu)).onAskAi();
    await tester.pump();
    final query = router.state.uri.queryParameters;
    expect(query['tab'], 'pr.reviewArtifact');
    expect(query['forge'], 'gitlab');
    expect(query.containsKey('comment'), isFalse);
    expect(
      router.state.uri.path,
      pullRequestDetailRoute('ws1', 'acme/alpha', 7),
    );
  });

  testWidgets('a demo server has no Remind me', (tester) async {
    await _pump(
      tester,
      location: pullRequestDetailRoute('ws1', 'acme/alpha', 7),
      demo: true,
    );
    await tester.tap(_menuButton);
    await tester.pumpAndSettle();
    expect(find.text('Open on GitHub'), findsOneWidget);
    expect(find.text('Remind me'), findsNothing);
  });
}

class _Bar extends StatelessWidget {
  const _Bar({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return CcTheme(
      data: CcThemeData.light(),
      child: Scaffold(
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [const TitleBarBreadcrumb(), child],
        ),
      ),
    );
  }
}
