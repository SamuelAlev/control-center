import 'dart:async';

import 'package:cc_data/cc_data.dart';
import 'package:cc_domain/cc_domain.dart';
import 'package:cc_domain/core/domain/entities/ide_editor.dart';
import 'package:cc_domain/core/domain/entities/repo.dart';
import 'package:cc_domain/core/domain/entities/workspace.dart';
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
import 'package:control_center/features/pr_review/providers/ide_providers.dart';
import 'package:control_center/features/pr_review/providers/pr_filter_providers.dart';
import 'package:control_center/features/pr_review/providers/pr_review_providers.dart';
import 'package:control_center/features/pr_review/providers/pr_review_run_providers.dart';
import 'package:control_center/features/settings/providers/workspace_settings_providers.dart';
import 'package:control_center/features/workspaces/providers/workspace_providers.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/l10n/localizations_loader.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

const _prRef = (
  workspaceId: 'ws-1',
  repoFullName: 'acme/shop-ui',
  number: 42,
  forge: null,
);

PullRequest _pr() => PullRequest(
  id: 1,
  number: 42,
  title: 'Add the cart drawer',
  body: '',
  state: PrState.open,
  isDraft: false,
  // The viewer wrote it: close and draft are theirs, approve is not.
  author: const PrUser(login: 'tester', avatarUrl: ''),
  createdAt: DateTime(2025),
  updatedAt: DateTime(2025),
  repoFullName: 'acme/shop-ui',
  htmlUrl: 'https://example.com/acme/shop-ui/pull/42',
  headRef: 'feat/cart-drawer',
);

Repo _repo() => Repo(
  id: 'repo-1',
  name: 'shop-ui',
  path: '/tmp/shop-ui',
  remoteOwner: 'acme',
  remoteName: 'shop-ui',
  createdAt: DateTime(2025),
  updatedAt: DateTime(2025),
);

/// A starter whose call never answers: the real one does not either until the
/// PR's worktree has finished provisioning.
class _HangingStarter extends PrReviewStarter {
  final Completer<Map<String, dynamic>> completer = Completer();
  int starts = 0;
  ReviewLevel? level;

  @override
  Set<PrReviewKey> build() => const {};

  @override
  Future<Map<String, dynamic>> start({
    required PullRequest pr,
    ReviewLevel? level,
  }) {
    starts++;
    this.level = level;
    return completer.future;
  }
}

class _FakeIde implements RemoteIdeRepository {
  final opened = <String>[];
  Object? error;

  @override
  Future<List<IdeEditor>> detectEditors() async => const [];

  @override
  Future<void> openSpaceWorktree({
    required String workspaceId,
    required String spaceId,
    required String repoId,
    required String editorId,
  }) async {}

  @override
  Future<void> openPrInEditor({
    required String repoFullName,
    required int prNumber,
    required String prExternalId,
    required String editorId,
    String? repoId,
    String title = '',
  }) async {
    opened.add('$editorId:$repoFullName#$prNumber:$repoId');
    if (error != null) {
      throw error!;
    }
  }
}

class _SelectedIde extends SelectedIdeNotifier {
  _SelectedIde(this.initial);
  final String? initial;
  final picked = <String?>[];

  @override
  String? build() => initial;

  @override
  Future<void> set(String? id) async {
    picked.add(id);
    state = id;
  }
}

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

/// Counts merges: the menu's Merge row must only open the flyout.
class _CountingMerges extends EmptyPrReviewRepository {
  _CountingMerges();

  int merges = 0;

  @override
  Future<PrMergeOutcome> mergePullRequest({
    required int prNumber,
    required String mergeMethod,
    String? commitTitle,
    String? commitMessage,
    String? idempotencyKey,
  }) {
    merges++;
    return Completer<PrMergeOutcome>().future;
  }
}

Future<void> _pump(
  WidgetTester tester, {
  _HangingStarter? starter,
  _FakeIde? ide,
  _SelectedIde? selected,
  List<IdeEditor> editors = const [],
  RepoPermission permission = RepoPermission.read,
  VoidCallback? onAskAi,
  PrReviewRepository? prRepository,
}) async {
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        isDemoServerProvider.overrideWithValue(false),
        if (starter != null)
          prReviewStarterProvider.overrideWith(() => starter),
        prReviewRepositoryProvider.overrideWith(
          (ref) => const EmptyPrReviewRepository(),
        ),
        prDetailProvider(_prRef).overrideWith((ref) => Stream.value(_pr())),
        if (prRepository != null)
          prRepositoryProvider(_prRef).overrideWith((ref) => prRepository),
        prCheckRunsProvider(_prRef).overrideWith((ref) => Stream.value([])),
        prReviewsProvider(_prRef).overrideWith((ref) => Stream.value([])),
        prRepoRowProvider(_prRef).overrideWith((ref) => _repo()),
        prCanEditProvider(_prRef).overrideWith((ref) => false),
        currentUserLoginProvider.overrideWithValue('tester'),
        currentUserLoginForPrProvider(_prRef).overrideWithValue('tester'),
        repoPermissionProvider((
          owner: 'acme',
          repo: 'shop-ui',
        )).overrideWith((ref) async => permission),
        installedEditorsProvider.overrideWith((ref) async => editors),
        ideLogoAssetsProvider.overrideWith((ref) async => const <String>{}),
        if (ide != null) prWorktreeRpcProvider.overrideWithValue(ide),
        selectedIdeProvider.overrideWith(() => selected ?? _SelectedIde(null)),
        workspaceReviewLevelProvider.overrideWithValue(ReviewLevel.balanced),
        prReminderRepositoryProvider.overrideWithValue(_NoReminders()),
        activeWorkspaceProvider.overrideWithValue(
          Workspace(
            id: 'ws-1',
            name: 'Workspace',
            createdAt: DateTime(2025),
            updatedAt: DateTime(2025),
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
          child: CcToastScope(
            child: Scaffold(
              body: Center(
                child: PrTitleBarMenu(prRef: _prRef, onAskAi: onAskAi ?? () {}),
              ),
            ),
          ),
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
}

Future<void> _open(WidgetTester tester) async {
  await tester.tap(_moreActions);
  await tester.pumpAndSettle();
}

/// The menu's "…" button (a CcIconButton draws its own tooltip, so
/// `find.byTooltip` cannot see it).
final _moreActions = find.byWidgetPredicate(
  (w) => w is CcIconButton && w.tooltip == 'More actions',
);

void main() {
  testWidgets('the author with read access gets close and draft, not '
      'approve or merge', (tester) async {
    await _pump(tester);
    await _open(tester);
    expect(find.text('Open on GitHub'), findsOneWidget);
    expect(find.text('Convert to draft'), findsOneWidget);
    expect(find.text('Close pull request'), findsOneWidget);
    expect(find.text('Approve this pull request'), findsNothing);
    expect(find.text('Merge'), findsNothing);
    // No editor on the host, no Open in.
    expect(find.text('Open in'), findsNothing);
  });

  testWidgets('Merge opens the merge flyout and merges nothing', (
    tester,
  ) async {
    final repo = _CountingMerges();
    await _pump(tester, permission: RepoPermission.write, prRepository: repo);
    await _open(tester);
    await tester.tap(find.text('Merge'));
    await tester.pumpAndSettle();
    expect(find.text('Close pull request'), findsNothing);
    expect(find.text('Merge pull request'), findsAtLeastNWidgets(1));
    expect(repo.merges, 0);
  });

  testWidgets('Ask AI opens the review tab on the press, not when the start '
      'call answers', (tester) async {
    final starter = _HangingStarter();
    var opened = 0;
    await _pump(tester, starter: starter, onAskAi: () => opened++);
    await _open(tester);

    // Ask AI does not start anything by itself: it opens the three levels.
    await tester.tap(find.text('Ask AI'));
    await tester.pumpAndSettle();
    expect(starter.starts, 0);
    expect(find.text('Light'), findsOneWidget);

    await tester.tap(find.text('Thorough'));
    await tester.pump();
    expect(starter.starts, 1);
    expect(starter.level, ReviewLevel.thorough);
    expect(
      opened,
      1,
      reason:
          'the tab must open on the press: the start call does not answer '
          'until the PR worktree is provisioned',
    );

    starter.completer.complete({'status': 'started'});
    await tester.pumpAndSettle();
    expect(opened, 1, reason: 'the answer must not re-focus the tab');
  });

  group('open in', () {
    const vscode = IdeEditor(
      id: 'vscode',
      displayName: 'VS Code',
      installed: true,
    );
    const cursor = IdeEditor(
      id: 'cursor',
      displayName: 'Cursor',
      installed: true,
    );
    const sublime = IdeEditor(
      id: 'sublime',
      displayName: 'Sublime Text',
      installed: false,
    );

    testWidgets('lists installed editors, the remembered one first, and '
        'opens the pick on the host', (tester) async {
      final ide = _FakeIde();
      final selected = _SelectedIde('vscode');
      await _pump(
        tester,
        ide: ide,
        selected: selected,
        editors: const [cursor, sublime, vscode],
      );
      await _open(tester);
      await tester.tap(find.text('Open in'));
      await tester.pumpAndSettle();

      expect(find.text('Copy as prompt'), findsOneWidget);
      expect(find.text('Sublime Text'), findsNothing);
      expect(
        tester.getTopLeft(find.text('VS Code')).dy,
        lessThan(tester.getTopLeft(find.text('Cursor')).dy),
      );

      await tester.tap(find.text('Cursor'));
      await tester.pumpAndSettle();
      expect(ide.opened, ['cursor:acme/shop-ui#42:repo-1']);
      expect(selected.picked, ['cursor']);
      expect(find.text('Cursor'), findsNothing, reason: 'the menu closed');
    });

    testWidgets('a launch failure toasts', (tester) async {
      final ide = _FakeIde()
        ..error = const EditorLaunchException('Launch failed');
      await _pump(tester, ide: ide, editors: const [vscode]);
      await _open(tester);
      await tester.tap(find.text('Open in'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('VS Code'));
      await tester.pumpAndSettle();
      expect(find.textContaining("Couldn't open VS Code"), findsOneWidget);
    });
  });
}
