import 'package:cc_domain/features/pr_review/domain/entities/pr_label.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pr_review_submission.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pr_reviewer.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pr_user.dart';
import 'package:cc_domain/features/pr_review/domain/repositories/pr_review_repository.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/pr_review/presentation/notifiers/pr_edit_notifier.dart';
import 'package:control_center/features/pr_review/presentation/widgets/pr_menu/pr_menu_edit_panels.dart';
import 'package:control_center/features/pr_review/presentation/widgets/pr_menu/pr_menu_reviewers_panel.dart';
import 'package:control_center/features/pr_review/providers/pr_filter_providers.dart';
import 'package:control_center/features/pr_review/providers/pr_review_providers.dart';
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

/// Records what each checklist saves instead of calling the forge.
class _Edit extends PrEditNotifier {
  _Edit() : super(_prRef);

  final calls = <String>[];

  @override
  PrEditState build() => const PrEditState();

  @override
  Future<String?> applyLabelChanges({
    List<String> add = const [],
    List<String> remove = const [],
  }) async {
    calls.add('labels +$add -$remove');
    return null;
  }

  @override
  Future<String?> applyAssigneeChanges({
    List<String> add = const [],
    List<String> remove = const [],
  }) async {
    calls.add('assignees +$add -$remove');
    return null;
  }

  @override
  Future<String?> applyReviewerChanges({
    List<String> addUsers = const [],
    List<String> addTeams = const [],
    List<String> removeUsers = const [],
    List<String> removeTeams = const [],
  }) async {
    calls.add(
      'reviewers +$addUsers +teams$addTeams -$removeUsers -teams$removeTeams',
    );
    return null;
  }
}

PrUser _u(String login) => PrUser(login: login, avatarUrl: '');

PrUserReviewer _reviewer(String login, {bool codeOwner = false}) =>
    PrUserReviewer(
      user: _u(login),
      isBot: false,
      isCodeOwner: codeOwner,
      awaitsReady: false,
      state: PrReviewSubmissionState.pending,
    );

const _labels = [
  PrLabel(name: 'bug', color: 'd73a4a'),
  PrLabel(name: 'enhancement', color: 'a2eeef'),
  PrLabel(name: 'ui', color: '7057ff'),
];

Future<_Edit> _pump(WidgetTester tester, Widget panel) async {
  final edit = _Edit();
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        prEditProvider(_prRef).overrideWith(() => edit),
        prReviewRepositoryProvider.overrideWith(
          (ref) => const EmptyPrReviewRepository(),
        ),
        repoLabelsProvider(_prRef).overrideWith((ref) async => _labels),
        assignableUsersProvider.overrideWith(
          (ref) async => [_u('ana'), _u('ben'), _u('chen')],
        ),
        requestableReviewersProvider.overrideWith(
          (ref) async => [
            PrReviewerCandidate.user(_u('ana')),
            PrReviewerCandidate.user(_u('chen')),
            const PrReviewerCandidate(
              kind: ReviewerKind.team,
              key: 'frontend',
              label: 'Frontend',
            ),
          ],
        ),
        suggestedReviewersProvider(_prRef).overrideWith((ref) async => []),
        currentUserLoginProvider.overrideWithValue('viewer'),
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
              body: Align(
                alignment: AlignmentDirectional.topStart,
                child: SizedBox(width: 280, child: panel),
              ),
            ),
          ),
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
  return edit;
}

/// Closes the panel: the checklist saves as it goes away.
Future<void> _close(WidgetTester tester) async {
  await tester.pumpWidget(const SizedBox());
  await tester.pump();
}

void main() {
  group('labels', () {
    testWidgets('ticks and unticks save as one change on close', (
      tester,
    ) async {
      final edit = await _pump(
        tester,
        const PrMenuLabelsPanel(
          prRef: _prRef,
          current: [PrLabel(name: 'ui')],
        ),
      );
      await tester.tap(find.text('bug'));
      await tester.tap(find.text('ui'));
      await tester.pump();
      await _close(tester);
      expect(edit.calls, ['labels +[bug] -[ui]']);
    });

    testWidgets('closing untouched saves nothing', (tester) async {
      final edit = await _pump(
        tester,
        const PrMenuLabelsPanel(
          prRef: _prRef,
          current: [PrLabel(name: 'ui')],
        ),
      );
      await _close(tester);
      expect(edit.calls, isEmpty);
    });
  });

  testWidgets('a list that refreshes while the panel is open is not read as '
      'an untick', (tester) async {
    final current = ValueNotifier<List<PrUser>>(const []);
    addTearDown(current.dispose);
    final edit = await _pump(
      tester,
      ValueListenableBuilder(
        valueListenable: current,
        builder: (context, value, _) =>
            PrMenuAssigneesPanel(prRef: _prRef, current: value),
      ),
    );
    // The pull request's assignees arrive after the panel opened.
    current.value = [_u('ana')];
    await tester.pump();
    await _close(tester);
    expect(edit.calls, isEmpty);
  });

  testWidgets('assignees save added and removed logins', (tester) async {
    final edit = await _pump(
      tester,
      PrMenuAssigneesPanel(prRef: _prRef, current: [_u('ana')]),
    );
    await tester.tap(find.text('ana'));
    await tester.tap(find.text('chen'));
    await tester.pump();
    await _close(tester);
    expect(edit.calls, ['assignees +[chen] -[ana]']);
  });

  group('reviewers', () {
    testWidgets('people and teams save separately; a code owner stays', (
      tester,
    ) async {
      final edit = await _pump(
        tester,
        PrMenuReviewersPanel(
          prRef: _prRef,
          current: [_reviewer('ana'), _reviewer('ben', codeOwner: true)],
        ),
      );
      await tester.tap(find.text('ana'));
      await tester.tap(find.text('Frontend'));
      // Locked: the forge requested the code owner.
      await tester.tap(find.text('ben'), warnIfMissed: false);
      await tester.pump();
      await _close(tester);
      expect(edit.calls, ['reviewers +[] +teams[frontend] -[ana] -teams[]']);
    });

    testWidgets('closing untouched saves nothing', (tester) async {
      final edit = await _pump(
        tester,
        PrMenuReviewersPanel(
          prRef: _prRef,
          current: [_reviewer('ana'), _reviewer('ben', codeOwner: true)],
        ),
      );
      await _close(tester);
      expect(edit.calls, isEmpty);
    });
  });
}
