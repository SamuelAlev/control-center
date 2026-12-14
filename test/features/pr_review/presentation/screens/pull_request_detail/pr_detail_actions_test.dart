import 'package:cc_domain/core/domain/entities/ide_editor.dart';
import 'package:cc_domain/core/domain/entities/repo.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pr_user.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pull_request.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/pr_review/presentation/screens/pull_request_detail/pr_detail_actions.dart';
import 'package:control_center/features/pr_review/presentation/widgets/merge_flyout_button.dart';
import 'package:control_center/features/pr_review/presentation/widgets/pr_draft_actions.dart';
import 'package:control_center/features/pr_review/presentation/widgets/review_overlay.dart';
import 'package:control_center/features/pr_review/providers/ide_providers.dart';
import 'package:control_center/features/pr_review/providers/pr_filter_providers.dart';
import 'package:control_center/features/pr_review/providers/pr_review_providers.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/l10n/localizations_loader.dart';
import 'package:control_center/shared/widgets/refresh_control.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

Repo _repo() => Repo(
  id: 'repo-1',
  name: 'repo',
  path: '/tmp/repo',
  remoteOwner: 'test',
  remoteName: 'repo',
  createdAt: DateTime(2025),
  updatedAt: DateTime(2025),
);

/// The PR identity PrDetailActions is keyed by in this suite.
const _prRef = (
  workspaceId: 'ws-1',
  repoFullName: 'test/repo',
  number: 42,
  forge: null,
);

/// The menu's "…" button (a CcIconButton draws its own tooltip, so
/// `find.byTooltip` cannot see it).
final _moreActions = find.byWidgetPredicate(
  (w) => w is CcIconButton && w.tooltip == 'More actions',
);

void main() {
  testWidgets('the header is the refresh control alone: actions moved to the '
      'rail and the title bar menu', (tester) async {
    // A reviewer with write access on someone else's open PR, with an editor
    // on the host: the header used to carry Review, Merge, an Open-in split
    // button and a "…" menu here.
    final pr = PullRequest(
      id: 1,
      number: 42,
      title: 'Test PR',
      body: '',
      state: PrState.open,
      isDraft: false,
      author: const PrUser(login: 'someone-else', avatarUrl: ''),
      createdAt: DateTime(2025),
      updatedAt: DateTime(2025),
      repoFullName: 'test/repo',
      htmlUrl: 'https://example.com',
      mergeableState: PrMergeableState.clean,
    );
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          prRepoRowProvider(_prRef).overrideWith((ref) => _repo()),
          prDetailProvider(_prRef).overrideWith((ref) => Stream.value(pr)),
          currentUserLoginProvider.overrideWithValue('tester'),
          currentUserLoginForPrProvider(_prRef).overrideWithValue('tester'),
          repoPermissionProvider((
            owner: 'test',
            repo: 'repo',
          )).overrideWith((ref) async => RepoPermission.write),
          installedEditorsProvider.overrideWith(
            (ref) async => const [
              IdeEditor(id: 'vscode', displayName: 'VS Code', installed: true),
            ],
          ),
        ],
        child: MaterialApp(
          localizationsDelegates: appLocalizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: CcTheme(
            data: CcThemeData.light(),
            child: const CcToastScope(
              child: Scaffold(
                body: Center(child: PrDetailActions(prRef: _prRef)),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.byType(RefreshControl), findsOneWidget);
    expect(find.byType(ReviewOverlayButton), findsNothing);
    expect(find.byType(MergeFlyoutButton), findsNothing);
    expect(find.byType(MarkReadyForReviewButton), findsNothing);
    expect(find.text('Review'), findsNothing);
    expect(find.text('Merge'), findsNothing);
    expect(_moreActions, findsNothing);
    expect(find.byType(CcMenu), findsNothing);
    expect(find.text('VS Code'), findsNothing);
  });
}
