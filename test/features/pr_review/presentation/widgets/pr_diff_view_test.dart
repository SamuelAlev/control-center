import 'package:cc_domain/core/domain/entities/workspace.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pr_code_review_comment.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pr_commit.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pr_file.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pr_inline_thread.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pr_user.dart';
import 'package:cc_domain/features/pr_review/domain/repositories/pr_review_repository.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/core/theme/font_settings.dart';
import 'package:control_center/di/providers.dart';
import 'package:control_center/features/pr_review/presentation/utils/diff_isolate_worker.dart';
import 'package:control_center/features/pr_review/presentation/widgets/pr_diff_view.dart';
import 'package:control_center/features/pr_review/presentation/widgets/pr_diff_view/commit_range_selector.dart';
import 'package:control_center/features/pr_review/presentation/widgets/pr_diff_view/pr_diff_toolbar.dart';
import 'package:control_center/features/pr_review/presentation/widgets/pr_diff_view/unified/composer_reveal.dart';
import 'package:control_center/features/pr_review/presentation/widgets/pr_diff_view/unified/unified_diff_view.dart';
import 'package:control_center/features/pr_review/presentation/widgets/pr_diff_view/unified/unified_row_painter.dart';
import 'package:control_center/features/pr_review/presentation/widgets/pr_inline_comments.dart';
import 'package:control_center/features/pr_review/providers/pr_inline_comments_provider.dart';
import 'package:control_center/features/pr_review/providers/pr_review_providers.dart';
import 'package:control_center/features/workspaces/providers/workspace_providers.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/l10n/localizations_loader.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:control_center/shared/syntax/shiki_tokenizers.dart';
import 'package:control_center/shared/widgets/composer/composer_text_controller.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

PrFile _testFile({
  String filename = 'lib/main.dart',
  PrFileStatus status = PrFileStatus.modified,
  String patch = '@@ -1,3 +1,4 @@\n context\n-old\n+new\n end\n',
  int additions = 1,
  int deletions = 1,
}) {
  return PrFile(
    filename: filename,
    status: status,
    additions: additions,
    deletions: deletions,
    patch: patch,
  );
}

PrCommit _testCommit({
  String sha = 'abc1234567890def1234567890abcdef12345678',
  String message = 'Test commit',
}) {
  return PrCommit(
    sha: sha,
    message: message,
    author: const PrUser(login: 'Test Author', avatarUrl: ''),
    date: DateTime(2024, 1, 1),
  );
}

Widget _wrap(Widget child) {
  return ProviderScope(
    overrides: [
      codeFontFamilyProvider.overrideWithValue('Fira Code'),
      activeRepoProvider.overrideWith((ref) => null),
      activeWorkspaceProvider.overrideWith((ref) => null),
      workspacesProvider.overrideWith(
        (ref) => const Stream<List<Workspace>>.empty(),
      ),
      prReviewRepositoryProvider.overrideWith(
        (ref) => const EmptyPrReviewRepository(),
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

Widget _wrapSlivers(Widget sliverChild) {
  return _wrap(CustomScrollView(slivers: [sliverChild]));
}

/// The PR identity the inline-comments controller is keyed by.
const _prRef = (
  workspaceId: 'ws',
  repoFullName: 'owner/repo',
  number: 1,
  forge: null,
);

PrInlineCommentsController _createController() {
  final container = ProviderContainer(
    overrides: [
      activeRepoProvider.overrideWith((ref) => null),
      activeWorkspaceProvider.overrideWith((ref) => null),
      // No RPC server here: keep the viewer identity unresolved so creating
      // a comment does not arm the identity retry timer past teardown.
      githubUserProvider.overrideWith((ref) async => null),
      prReviewRepositoryProvider.overrideWith(
        (ref) => const EmptyPrReviewRepository(),
      ),
      prDetailProvider(_prRef).overrideWith((ref) => Stream.value(null)),
    ],
  );
  addTearDown(container.dispose);
  // Listened to as the pull request's page does: with nothing unsent, the
  // controller lives only as long as something follows it.
  container.listen(prInlineCommentsControllerProvider(_prRef), (_, _) {});
  return container.read(prInlineCommentsControllerProvider(_prRef).notifier);
}

Finder _richTextContaining(String substring) {
  return find.byWidgetPredicate(
    (w) => w is RichText && w.text.toPlainText().contains(substring),
  );
}

void main() {
  // Tokenize on the main isolate: widget tests must not spawn real diff
  // workers (their fallback watchdog Timer would pend at FakeAsync teardown).
  setUpAll(() => DiffWorkerPool.debugForceInline = true);
  tearDownAll(() => DiffWorkerPool.debugForceInline = false);

  group('PrDiffView', () {
    testWidgets('renders empty state when no files', (tester) async {
      await tester.pumpWidget(
        _wrap(
          const CustomScrollView(
            slivers: [PrDiffView(files: [], comments: [])],
          ),
        ),
      );
      await tester.pumpAndSettle(const Duration(seconds: 5));

      expect(find.text('No file changes in this scope'), findsOneWidget);
    });

    testWidgets('renders toolbar with file count and line stats', (
      tester,
    ) async {
      final files = [_testFile()];

      await tester.pumpWidget(
        _wrapSlivers(PrDiffView(files: files, comments: const [])),
      );
      await tester.pump(const Duration(milliseconds: 100));
      await tester.pump(const Duration(milliseconds: 100));

      expect(find.text('1 file'), findsOneWidget);
      expect(
        find.byWidgetPredicate((w) => w is Text && (w.data ?? '') == '+1'),
        findsNWidgets(2),
      );
    });

    testWidgets('renders toolbar with multiple files', (tester) async {
      final files = [
        _testFile(filename: 'lib/a.dart'),
        _testFile(filename: 'lib/b.dart'),
        _testFile(filename: 'lib/c.dart'),
      ];

      await tester.pumpWidget(
        _wrapSlivers(PrDiffView(files: files, comments: const [])),
      );
      await tester.pump(const Duration(milliseconds: 100));
      await tester.pump(const Duration(milliseconds: 100));

      expect(find.text('3 files'), findsOneWidget);
      expect(
        find.byWidgetPredicate((w) => w is Text && (w.data ?? '') == '+3'),
        findsOneWidget,
      );
      expect(_richTextContaining('lib/a.dart'), findsOneWidget);
      expect(_richTextContaining('lib/b.dart'), findsOneWidget);
      expect(_richTextContaining('lib/c.dart'), findsOneWidget);
    });

    testWidgets('renders file headers for each file', (tester) async {
      final files = [
        _testFile(filename: 'lib/main.dart'),
        _testFile(filename: 'lib/utils.dart'),
      ];

      await tester.pumpWidget(
        _wrapSlivers(PrDiffView(files: files, comments: const [])),
      );
      await tester.pump(const Duration(milliseconds: 100));
      await tester.pump(const Duration(milliseconds: 100));

      expect(_richTextContaining('lib/main.dart'), findsOneWidget);
      expect(_richTextContaining('lib/utils.dart'), findsOneWidget);
    });

    testWidgets('renders commit range selector chip', (tester) async {
      final files = [_testFile()];
      final commits = [
        _testCommit(
          sha: 'aaa11111111111111111111111111111111111111',
          message: 'First',
        ),
        _testCommit(
          sha: 'bbb22222222222222222222222222222222222222',
          message: 'Second',
        ),
      ];

      await tester.pumpWidget(
        _wrapSlivers(
          PrDiffView(files: files, comments: const [], commits: commits),
        ),
      );
      await tester.pump(const Duration(milliseconds: 100));

      expect(find.text('All commits'), findsOneWidget);
      expect(find.text('v2'), findsOneWidget);
    });

    testWidgets('renders comment count in toolbar', (tester) async {
      final files = [_testFile()];
      final comments = [
        const PrCodeReviewComment(
          id: 1,
          body: 'LGTM',
          path: 'lib/main.dart',
          user: PrUser(login: 'reviewer', avatarUrl: ''),
          position: 1,
          side: 'RIGHT',
          createdAt: null,
        ),
      ];

      await tester.pumpWidget(
        _wrapSlivers(PrDiffView(files: files, comments: comments)),
      );
      await tester.pump(const Duration(milliseconds: 100));

      expect(
        find.byWidgetPredicate((w) => w is Text && (w.data ?? '') == '1'),
        findsWidgets,
      );
    });

    testWidgets('renders with inline comments controller', (tester) async {
      final files = [_testFile()];
      final controller = _createController();

      controller.create(
        filePath: 'lib/main.dart',
        line: 1,
        side: 'RIGHT',
        kind: PrInlineThreadKind.comment,
        originalCode: 'old',
        suggestedCode: 'old',
        authorBody: 'Nice!',
      );

      await tester.pumpWidget(
        _wrap(
          CustomScrollView(
            slivers: [
              PrDiffView(
                files: files,
                comments: const [],
                inlineCommentsController: controller,
              ),
            ],
          ),
        ),
      );
      await tester.pump(const Duration(milliseconds: 100));

      expect(
        find.byWidgetPredicate((w) => w is Text && (w.data ?? '') == '1'),
        findsWidgets,
      );
    });

    testWidgets('renders commit selector tooltip', (tester) async {
      final files = [_testFile()];
      final commits = [
        _testCommit(
          sha: '1111111111111111111111111111111111111111',
          message: 'A',
        ),
      ];

      await tester.pumpWidget(
        _wrapSlivers(
          PrDiffView(files: files, comments: const [], commits: commits),
        ),
      );
      await tester.pump(const Duration(milliseconds: 100));

      expect(find.byType(CommitRangeSelector), findsOneWidget);
    });

    testWidgets('renders selected commit label', (tester) async {
      final files = [_testFile()];
      final commits = [
        _testCommit(
          sha: '1111111111111111111111111111111111111111',
          message: 'Fix stuff',
        ),
        _testCommit(
          sha: '2222222222222222222222222222222222222222',
          message: 'Add tests',
        ),
      ];

      await tester.pumpWidget(
        _wrapSlivers(
          PrDiffView(
            files: files,
            comments: const [],
            commits: commits,
            selectedCommitShas: const {
              '2222222222222222222222222222222222222222',
            },
          ),
        ),
      );
      await tester.pump(const Duration(milliseconds: 100));

      expect(find.text('Add tests'), findsOneWidget);
    });

    testWidgets('marks file as viewed on toggle tap', (tester) async {
      final files = [
        _testFile(filename: 'lib/a.dart', patch: '@@ -1,1 +1,1 @@\n code\n'),
      ];
      String? toggledPath;
      bool? toggledViewed;

      await tester.pumpWidget(
        _wrapSlivers(
          PrDiffView(
            files: files,
            comments: const [],
            onToggleViewed: ({required String path, required bool viewed}) {
              toggledPath = path;
              toggledViewed = viewed;
            },
          ),
        ),
      );
      final markViewed = find.byIcon(AppIcons.circle);
      expect(markViewed, findsOneWidget);

      await tester.tap(markViewed);
      await tester.pump(const Duration(milliseconds: 100));

      expect(toggledPath, 'lib/a.dart');
      expect(toggledViewed, true);
    });

    testWidgets('renders image diff body for a binary raster', (tester) async {
      final files = [
        _testFile(
          filename: 'image.png',
          patch: '',
          status: PrFileStatus.modified,
          additions: 0,
          deletions: 0,
        ),
      ];

      await tester.pumpWidget(
        _wrapSlivers(PrDiffView(files: files, comments: const [])),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));

      expect(find.text('image.png'), findsOneWidget);
      expect(find.byKey(const Key('image-diff-body')), findsOneWidget);
    });

    testWidgets('SVG with a text patch offers pictures/source toggle', (
      tester,
    ) async {
      final files = [
        _testFile(
          filename: 'icon.svg',
          patch: '@@ -1,1 +1,1 @@\n-<svg/>\n+<svg></svg>\n',
          status: PrFileStatus.modified,
          additions: 1,
          deletions: 1,
        ),
      ];

      await tester.pumpWidget(
        _wrapSlivers(PrDiffView(files: files, comments: const [])),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));

      expect(find.text('Pictures'), findsOneWidget);
      expect(find.text('Source'), findsOneWidget);
      expect(find.byKey(const Key('image-diff-body')), findsOneWidget);

      await tester.tap(find.text('Source'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 100));
      expect(find.byKey(const Key('image-diff-body')), findsNothing);
    });

    testWidgets('file-level comment opens on an image with no code rows', (
      tester,
    ) async {
      final controller = _createController();
      final files = [
        _testFile(
          filename: 'image.png',
          patch: '',
          status: PrFileStatus.modified,
          additions: 0,
          deletions: 0,
        ),
      ];

      await tester.pumpWidget(
        _wrapSlivers(
          PrDiffView(
            files: files,
            comments: const [],
            inlineCommentsController: controller,
            showToolbar: false,
          ),
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));

      await tester.tap(find.byIcon(AppIcons.messageSquarePlus));
      await tester.pump();
      expect(find.byType(PrCommentComposer), findsOneWidget);
    });

    testWidgets('comment composer grows out of the row', (tester) async {
      final controller = _createController();
      await tester.pumpWidget(
        _wrapSlivers(
          PrDiffView(
            files: [_testFile()],
            comments: const [],
            inlineCommentsController: controller,
            showToolbar: false,
          ),
        ),
      );
      await tester.pump();

      final view = tester.state<UnifiedDiffViewState>(
        find.byType(UnifiedDiffView),
      );
      final before = view.debugDocument.totalExtent;

      await tester.tap(find.byIcon(AppIcons.messageSquarePlus));
      await tester.pump();
      // The ticker's first frame is the start anchor (elapsed 0).
      await tester.pump();

      final reveal = find.byType(ComposerReveal);
      expect(reveal, findsOneWidget);
      final collapsed = tester.getSize(reveal).height;
      expect(collapsed, lessThan(8));
      expect(view.debugDocument.totalExtent, closeTo(before, 1));

      await tester.pump(const Duration(milliseconds: 100));
      final mid = tester.getSize(reveal).height;
      expect(mid, greaterThan(collapsed + 12));
      expect(view.debugDocument.totalExtent, closeTo(before + mid, 1));

      await tester.pump(const Duration(milliseconds: 200));
      final open = tester.getSize(reveal).height;
      expect(open, greaterThan(mid));
      expect(view.debugDocument.totalExtent, closeTo(before + open, 1));

      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 80));
      expect(find.byType(ComposerReveal), findsOneWidget);
      expect(tester.getSize(reveal).height, lessThan(open - 8));

      await tester.pump(const Duration(milliseconds: 160));
      expect(find.byType(PrCommentComposer), findsNothing);
      expect(view.debugDocument.totalExtent, closeTo(before, 1));
    });

    testWidgets('reduced motion opens the composer at full height', (
      tester,
    ) async {
      final controller = _createController();
      await tester.pumpWidget(
        _wrap(
          MediaQuery(
            data: const MediaQueryData(disableAnimations: true),
            child: CustomScrollView(
              slivers: [
                PrDiffView(
                  files: [_testFile()],
                  comments: const [],
                  inlineCommentsController: controller,
                  showToolbar: false,
                ),
              ],
            ),
          ),
        ),
      );
      await tester.pump();

      await tester.tap(find.byIcon(AppIcons.messageSquarePlus));
      await tester.pump();

      expect(
        tester.getSize(find.byType(ComposerReveal)).height,
        greaterThan(48),
      );
    });

    testWidgets('renders added and removed status chips', (tester) async {
      final files = [
        _testFile(
          filename: 'new.dart',
          status: PrFileStatus.added,
          patch: '@@ -0,0 +1,1 @@\n+hello\n',
          additions: 1,
          deletions: 0,
        ),
        _testFile(
          filename: 'old.dart',
          status: PrFileStatus.removed,
          patch: '@@ -1,1 +0,0 @@\n-goodbye\n',
          additions: 0,
          deletions: 1,
        ),
      ];

      await tester.pumpWidget(
        _wrapSlivers(PrDiffView(files: files, comments: const [])),
      );
      await tester.pump(const Duration(milliseconds: 300));

      // File headers render additions/deletions stats for each file.
      expect(find.text('+1'), findsNWidgets(2));
      expect(find.text('−1'), findsNWidgets(2));
    });
  });

  group('PrDiffView - search and commit selection', () {
    testWidgets('selectedCommitShas with single commit shows commit title', (
      tester,
    ) async {
      final files = [_testFile()];
      final commits = [
        _testCommit(
          sha: 'aaa11111111111111111111111111111111111111',
          message: 'Fix bug',
        ),
        _testCommit(
          sha: 'bbb22222222222222222222222222222222222222',
          message: 'Add feature',
        ),
      ];

      await tester.pumpWidget(
        _wrapSlivers(
          PrDiffView(
            files: files,
            comments: const [],
            commits: commits,
            selectedCommitShas: const {
              'bbb22222222222222222222222222222222222222',
            },
          ),
        ),
      );
      await tester.pump(const Duration(milliseconds: 100));

      expect(find.text('Add feature'), findsOneWidget);
    });

    testWidgets('selectedCommitShas with multiple commits shows count', (
      tester,
    ) async {
      final files = [_testFile()];
      final commits = [
        _testCommit(
          sha: '1111111111111111111111111111111111111111',
          message: 'A',
        ),
        _testCommit(
          sha: '2222222222222222222222222222222222222222',
          message: 'B',
        ),
        _testCommit(
          sha: '3333333333333333333333333333333333333333',
          message: 'C',
        ),
      ];

      await tester.pumpWidget(
        _wrapSlivers(
          PrDiffView(
            files: files,
            comments: const [],
            commits: commits,
            selectedCommitShas: const {
              '1111111111111111111111111111111111111111',
              '2222222222222222222222222222222222222222',
            },
          ),
        ),
      );
      await tester.pump(const Duration(milliseconds: 100));

      expect(find.text('2 commits'), findsOneWidget);
    });

    testWidgets('commits empty hides commit selector', (tester) async {
      final files = [_testFile()];

      await tester.pumpWidget(
        _wrapSlivers(
          PrDiffView(files: files, comments: const [], commits: const []),
        ),
      );
      await tester.pump(const Duration(milliseconds: 100));

      expect(find.text('All commits'), findsNothing);
      expect(find.byType(CommitRangeSelector), findsNothing);
    });

    testWidgets('deletion line count displayed in toolbar', (tester) async {
      final files = [_testFile(filename: 'a.dart', additions: 5, deletions: 8)];

      await tester.pumpWidget(
        _wrapSlivers(PrDiffView(files: files, comments: const [])),
      );
      await tester.pump(const Duration(milliseconds: 100));
      await tester.pump(const Duration(milliseconds: 100));

      expect(
        find.byWidgetPredicate((w) => w is Text && (w.data ?? '') == '\u22128'),
        findsNWidgets(2),
      );
      expect(
        find.byWidgetPredicate((w) => w is Text && (w.data ?? '') == '+5'),
        findsNWidgets(2),
      );
    });

    testWidgets('renders footer with file and line totals', (tester) async {
      final files = [
        _testFile(filename: 'a.dart', additions: 3, deletions: 1),
        _testFile(filename: 'b.dart', additions: 4, deletions: 2),
      ];

      await tester.pumpWidget(
        _wrapSlivers(PrDiffView(files: files, comments: const [])),
      );
      await tester.pump(const Duration(milliseconds: 100));
      await tester.pump(const Duration(milliseconds: 100));

      expect(find.text('2 files'), findsOneWidget);
    });
  });

  group('PrDiffView - comment inbox integration', () {
    testWidgets('inline comments controller shows comment count chip', (
      tester,
    ) async {
      final files = [_testFile()];
      final controller = _createController();

      controller.create(
        filePath: 'lib/main.dart',
        line: 1,
        side: 'RIGHT',
        kind: PrInlineThreadKind.comment,
        originalCode: 'code',
        suggestedCode: 'code',
        authorBody: 'Check this',
      );

      await tester.pumpWidget(
        _wrap(
          CustomScrollView(
            slivers: [
              PrDiffView(
                files: files,
                comments: const [],
                inlineCommentsController: controller,
              ),
            ],
          ),
        ),
      );
      await tester.pump(const Duration(milliseconds: 100));

      expect(
        find.byWidgetPredicate((w) => w is Text && (w.data ?? '') == '1'),
        findsWidgets,
      );
    });

    testWidgets('renders toolbar with commit selector and inline comments', (
      tester,
    ) async {
      final files = [_testFile()];
      final commits = [
        _testCommit(
          sha: 'aaa11111111111111111111111111111111111111',
          message: 'First',
        ),
      ];
      final controller = _createController();

      await tester.pumpWidget(
        _wrapSlivers(
          PrDiffView(
            files: files,
            comments: const [],
            commits: commits,
            inlineCommentsController: controller,
          ),
        ),
      );
      await tester.pump(const Duration(milliseconds: 100));

      expect(find.text('All commits'), findsOneWidget);
    });
  });

  group('PrDiffView - empty and edge cases', () {
    testWidgets('renders with zero addition files', (tester) async {
      final files = [_testFile(filename: 'z.dart', additions: 0, deletions: 5)];

      await tester.pumpWidget(
        _wrapSlivers(PrDiffView(files: files, comments: const [])),
      );
      await tester.pump(const Duration(milliseconds: 100));
      await tester.pump(const Duration(milliseconds: 100));

      expect(
        find.byWidgetPredicate((w) => w is Text && (w.data ?? '') == '+0'),
        findsNWidgets(2),
      );
    });

    testWidgets('handles commit with empty message', (tester) async {
      final files = [_testFile()];
      final commits = [
        _testCommit(
          sha: 'abc1234567890def1234567890abcdef12345678',
          message: '',
        ),
      ];

      await tester.pumpWidget(
        _wrap(
          CustomScrollView(
            slivers: [
              PrDiffView(files: files, comments: const [], commits: commits),
            ],
          ),
        ),
      );
      await tester.pump(const Duration(milliseconds: 100));

      expect(find.text('All commits'), findsOneWidget);
    });
  });

  group('PrDiffView - external toolbar hosting', () {
    testWidgets('showToolbar: false renders no toolbar', (tester) async {
      final files = [_testFile()];

      await tester.pumpWidget(
        _wrapSlivers(
          PrDiffView(files: files, comments: const [], showToolbar: false),
        ),
      );
      await tester.pump(const Duration(milliseconds: 100));
      await tester.pump(const Duration(milliseconds: 100));

      expect(find.byType(PrDiffToolbar), findsNothing);
      expect(find.text('1 file'), findsNothing);
    });

    testWidgets('external splitView overrides the internal state', (
      tester,
    ) async {
      final files = [_testFile()];

      await tester.pumpWidget(
        _wrapSlivers(
          PrDiffView(
            files: files,
            comments: const [],
            showToolbar: false,
            splitView: true,
          ),
        ),
      );
      await tester.pump(const Duration(milliseconds: 100));
      await tester.pump(const Duration(milliseconds: 100));

      final diff = tester.widget<UnifiedDiffView>(find.byType(UnifiedDiffView));
      expect(diff.splitView, isTrue);
    });
  });

  group('PrDiffToolbar', () {
    testWidgets('renders basic toolbar', (tester) async {
      await tester.pumpWidget(
        _wrap(
          const PrDiffToolbar(
            fileCount: 5,
            additions: 10,
            deletions: 3,
            commentCount: 2,
          ),
        ),
      );
      await tester.pumpAndSettle(const Duration(seconds: 5));

      expect(find.text('5 files'), findsOneWidget);
      expect(
        find.byWidgetPredicate((w) => w is Text && (w.data ?? '') == '+10'),
        findsOneWidget,
      );
    });

    testWidgets('renders toolbar with zero values', (tester) async {
      await tester.pumpWidget(
        _wrap(
          const PrDiffToolbar(
            fileCount: 0,
            additions: 0,
            deletions: 0,
            commentCount: 0,
          ),
        ),
      );
      await tester.pumpAndSettle(const Duration(seconds: 5));

      expect(find.text('0 files'), findsOneWidget);
      expect(
        find.byWidgetPredicate((w) => w is Text && (w.data ?? '') == '+0'),
        findsOneWidget,
      );
    });

    testWidgets('renders toolbar with singular file', (tester) async {
      await tester.pumpWidget(
        _wrap(
          const PrDiffToolbar(
            fileCount: 1,
            additions: 10,
            deletions: 3,
            commentCount: 0,
          ),
        ),
      );
      await tester.pumpAndSettle(const Duration(seconds: 5));

      expect(find.text('1 file'), findsOneWidget);
    });

    testWidgets('renders toolbar with commits', (tester) async {
      final commits = [
        _testCommit(
          sha: 'aaa11111111111111111111111111111111111111',
          message: 'Test',
        ),
      ];

      await tester.pumpWidget(
        _wrap(
          PrDiffToolbar(
            fileCount: 1,
            additions: 1,
            deletions: 0,
            commentCount: 0,
            commits: commits,
          ),
        ),
      );
      await tester.pumpAndSettle(const Duration(seconds: 5));

      expect(find.text('All commits'), findsOneWidget);
    });

    testWidgets('renders toolbar with inline comments controller', (
      tester,
    ) async {
      final controller = _createController();

      controller.create(
        filePath: 'x.dart',
        line: 1,
        side: 'RIGHT',
        kind: PrInlineThreadKind.comment,
        originalCode: 'x',
        suggestedCode: 'x',
        authorBody: 'Body',
      );

      await tester.pumpWidget(
        _wrap(
          PrDiffToolbar(
            fileCount: 1,
            additions: 0,
            deletions: 0,
            commentCount: 1,
            inlineCommentsController: controller,
          ),
        ),
      );
      await tester.pumpAndSettle(const Duration(seconds: 5));

      expect(
        find.byWidgetPredicate((w) => w is Text && (w.data ?? '') == '1'),
        findsWidgets,
      );
    });
  });

  group('PrDiffView - gutter hover stability', () {
    testWidgets(
      'gutter add pill remains visible while the pointer moves over it',
      (tester) async {
        final controller = _createController();
        final scrollController = ScrollController();
        addTearDown(scrollController.dispose);

        await tester.pumpWidget(
          _wrap(
            PrimaryScrollController(
              controller: scrollController,
              child: CustomScrollView(
                controller: scrollController,
                slivers: [
                  PrDiffView(
                    files: [_testFile()],
                    comments: const [],
                    inlineCommentsController: controller,
                  ),
                ],
              ),
            ),
          ),
        );
        await tester.pump(const Duration(milliseconds: 100));

        final pill = find.byKey(const ValueKey('diff-gutter-add-pill'));
        final viewport = tester.getRect(find.byType(CustomScrollView));
        final gesture = await tester.createGesture(
          kind: PointerDeviceKind.mouse,
        );
        addTearDown(gesture.removePointer);
        await gesture.addPointer(location: Offset.zero);
        await tester.pump();

        for (var y = 8.0; y < viewport.height; y += kDiffLineHeight / 2) {
          await gesture.moveTo(Offset(viewport.left + 200, viewport.top + y));
          await tester.pump();
          if (pill.evaluate().isNotEmpty) {
            break;
          }
        }
        expect(pill, findsOneWidget);

        final center = tester.getCenter(pill);
        for (final offset in const [
          Offset.zero,
          Offset(2, 0),
          Offset(-2, 1),
          Offset(1, -2),
        ]) {
          await gesture.moveTo(center + offset);
          await tester.pump();
          expect(
            pill,
            findsOneWidget,
            reason: 'the pill must not invalidate its own row hover',
          );
        }
      },
    );
  });

  group('PrDiffView - scrolling over the gutter add pill', () {
    // The pill is opaque in the root overlay. A trackpad scroll that started
    // over it used to be claimed by its range drag: rows got selected and a
    // composer opened, and the diff did not move.
    Future<(TestGesture, Offset, ScrollController)> hoverPill(
      WidgetTester tester,
    ) async {
      final controller = _createController();
      final scrollController = ScrollController();
      addTearDown(scrollController.dispose);
      final patch = StringBuffer('@@ -0,0 +1,300 @@\n');
      for (var i = 0; i < 300; i++) {
        patch.writeln('+line $i');
      }

      await tester.pumpWidget(
        _wrap(
          PrimaryScrollController(
            controller: scrollController,
            child: CustomScrollView(
              controller: scrollController,
              slivers: [
                PrDiffView(
                  files: [
                    _testFile(patch: patch.toString(), additions: 300),
                  ],
                  comments: const [],
                  inlineCommentsController: controller,
                ),
              ],
            ),
          ),
        ),
      );
      await tester.pump(const Duration(milliseconds: 100));

      final pill = find.byKey(const ValueKey('diff-gutter-add-pill'));
      final viewport = tester.getRect(find.byType(CustomScrollView));
      final gesture = await tester.createGesture(kind: PointerDeviceKind.mouse);
      addTearDown(gesture.removePointer);
      await gesture.addPointer(location: Offset.zero);
      await tester.pump();
      for (var y = 8.0; y < viewport.height; y += kDiffLineHeight / 2) {
        await gesture.moveTo(Offset(viewport.left + 200, viewport.top + y));
        await tester.pump();
        if (pill.evaluate().isNotEmpty) {
          break;
        }
      }
      expect(pill, findsOneWidget);
      final center = tester.getCenter(pill);
      await gesture.moveTo(center);
      await tester.pump();
      expect(scrollController.position.maxScrollExtent, greaterThan(200));
      return (gesture, center, scrollController);
    }

    testWidgets('a trackpad scroll scrolls the diff and selects no rows', (
      tester,
    ) async {
      final (_, center, scrollController) = await hoverPill(tester);

      final trackpad = await tester.createGesture(
        kind: PointerDeviceKind.trackpad,
      );
      await trackpad.panZoomStart(center);
      await tester.pump();
      for (var i = 1; i <= 6; i++) {
        await trackpad.panZoomUpdate(center, pan: Offset(0, -20.0 * i));
        await tester.pump(const Duration(milliseconds: 16));
      }

      expect(scrollController.offset, 120);

      await trackpad.panZoomEnd();
      await tester.pumpAndSettle();

      expect(find.byType(PrCommentComposer), findsNothing);
      expect(scrollController.offset, greaterThanOrEqualTo(120));
    });

    testWidgets('a mouse wheel scrolls the diff', (tester) async {
      final (_, center, scrollController) = await hoverPill(tester);

      await tester.sendEventToBinding(
        PointerScrollEvent(
          position: center,
          kind: PointerDeviceKind.mouse,
          scrollDelta: const Offset(0, 80),
        ),
      );
      await tester.pump();

      expect(scrollController.offset, 80);
    });
  });

  group('PrDiffView - selection cursor', () {
    testWidgets('code text uses the text cursor and the gutter does not', (
      tester,
    ) async {
      await tester.pumpWidget(
        _wrapSlivers(PrDiffView(files: [_testFile()], comments: const [])),
      );
      await tester.pump(const Duration(milliseconds: 100));

      final viewport = tester.getRect(find.byType(CustomScrollView));
      final gesture = await tester.createGesture(kind: PointerDeviceKind.mouse);
      addTearDown(gesture.removePointer);
      await gesture.addPointer(location: Offset.zero);
      await tester.pump();

      MouseCursor? cursor() =>
          RendererBinding.instance.mouseTracker.debugDeviceActiveCursor(1);

      double? codeY;
      for (var y = 8.0; y < viewport.height; y += kDiffLineHeight / 2) {
        await gesture.moveTo(Offset(viewport.left + 200, viewport.top + y));
        await tester.pump();
        if (cursor() == SystemMouseCursors.text) {
          codeY = viewport.top + y;
          break;
        }
      }
      expect(
        codeY,
        isNotNull,
        reason: 'a code row should show the text cursor',
      );

      await gesture.moveTo(Offset(viewport.left + 40, codeY!));
      await tester.pump();
      expect(
        cursor(),
        isNot(SystemMouseCursors.text),
        reason: 'the gutter is not selectable text',
      );
    });
  });

  group('PrDiffView - code suggestions', () {
    testWidgets(
      'creates multiple highlighted suggestion fences from a selected line',
      (tester) async {
        debugDisableShikiAsync = true;
        addTearDown(() => debugDisableShikiAsync = false);

        final controller = _createController();
        final scrollController = ScrollController();
        addTearDown(scrollController.dispose);

        await tester.pumpWidget(
          _wrap(
            PrimaryScrollController(
              controller: scrollController,
              child: CustomScrollView(
                controller: scrollController,
                slivers: [
                  PrDiffView(
                    files: [_testFile()],
                    comments: const [],
                    inlineCommentsController: controller,
                  ),
                ],
              ),
            ),
          ),
        );
        await tester.pump(const Duration(milliseconds: 100));

        final pill = find.byKey(const ValueKey('diff-gutter-add-pill'));
        final viewport = tester.getRect(find.byType(CustomScrollView));
        final mouse = await tester.createGesture(kind: PointerDeviceKind.mouse);
        addTearDown(mouse.removePointer);
        await mouse.addPointer(location: Offset.zero);
        await tester.pump();

        for (var y = 8.0; y < viewport.height; y += kDiffLineHeight / 2) {
          await mouse.moveTo(Offset(viewport.left + 200, viewport.top + y));
          await tester.pump();
          if (pill.evaluate().isNotEmpty) {
            break;
          }
        }
        expect(pill, findsOneWidget);

        await tester.tap(pill);
        await tester.pump();
        expect(find.byType(PrCommentComposer), findsOneWidget);
        await tester.pumpAndSettle();

        final commentField = find.descendant(
          of: find.byType(PrCommentComposer),
          matching: find.byType(CcTextField),
        );
        await tester.enterText(commentField, 'Use the guarded form.');
        final addSuggestion = find.text('Suggestion');
        await tester.ensureVisible(addSuggestion);
        await tester.pump();
        await tester.tap(addSuggestion);
        await tester.pump();

        expect(find.byType(PrCommentComposer), findsOneWidget);
        expect(commentField, findsOneWidget);
        final composerController =
            tester.widget<CcTextField>(commentField).controller
                as ComposerTextController;
        expect(
          composerController.text,
          startsWith('Use the guarded form.\n\n```suggestion\n'),
        );
        expect(composerController.text, endsWith('\n```'));
        expect(
          composerController.selection.textInside(composerController.text),
          isNotEmpty,
          reason: 'the original line inside the fence should be selected',
        );

        void replaceSelectedCode(String replacement) {
          final v = composerController.value;
          final next = v.text.replaceRange(
            v.selection.start,
            v.selection.end,
            replacement,
          );
          composerController.value = TextEditingValue(
            text: next,
            selection: TextSelection.collapsed(
              offset: v.selection.start + replacement.length,
            ),
          );
        }

        replaceSelectedCode('final int answer = guardedCall();');
        await tester.pumpAndSettle();

        final syntaxSpan = composerController.buildTextSpan(
          context: tester.element(commentField),
          style: const TextStyle(),
          withComposing: false,
        );
        final syntaxColors = <Color>{};
        syntaxSpan.visitChildren((span) {
          if (span is TextSpan && span.style?.color != null) {
            syntaxColors.add(span.style!.color!);
          }
          return true;
        });
        expect(
          syntaxColors.length,
          greaterThan(1),
          reason: 'the suggestion fence should use grammar token colors',
        );

        await tester.ensureVisible(addSuggestion);
        await tester.tap(addSuggestion);
        await tester.pump();

        expect(
          composerController.selection.textInside(composerController.text),
          isNotEmpty,
          reason: 'each added block starts with the selected source code',
        );
        replaceSelectedCode('final int answer = fallbackCall();');
        await tester.pump();

        // No PR can take a review here, so the composer offers agent or a
        // single comment and falls back to the comment.
        final submitSuggestion = find.descendant(
          of: find.byType(PrCommentComposer),
          matching: find.byWidgetPredicate(
            (w) => w is CcIconButton && w.tooltip == 'Add single comment',
          ),
        );
        await tester.ensureVisible(submitSuggestion);
        await tester.pump();
        await tester.tap(submitSuggestion);
        await tester.pump();

        final thread = controller.threads.single;
        expect(thread.kind, PrInlineThreadKind.suggestion);
        expect(thread.originalCode, isNotEmpty);
        expect(thread.suggestedCode, 'final int answer = guardedCall();');
        expect(
          thread.entries.single.body,
          'Use the guarded form.\n\n'
          '```suggestion\n'
          'final int answer = guardedCall();\n'
          '```\n\n'
          '```suggestion\n'
          'final int answer = fallbackCall();\n'
          '```',
        );
      },
    );
  });

  group('PrDiffView - open dropdown blocks row hover', () {
    testWidgets(
      // Regression: the review layer lives in the ROOT overlay, above the
      // commit dropdown. The dropdown's barrier must absorb hover so the "+"
      // pill can't surface through (and over) the open panel.
      'gutter add pill does not appear while the commit dropdown is open',
      (tester) async {
        final files = [_testFile()];
        final commits = [
          _testCommit(
            sha: 'aaa11111111111111111111111111111111111111',
            message: 'First',
          ),
        ];
        final controller = _createController();
        final scrollController = ScrollController();
        addTearDown(scrollController.dispose);

        await tester.pumpWidget(
          _wrap(
            PrimaryScrollController(
              controller: scrollController,
              child: CustomScrollView(
                controller: scrollController,
                slivers: [
                  PrDiffView(
                    files: files,
                    comments: const [],
                    commits: commits,
                    inlineCommentsController: controller,
                  ),
                ],
              ),
            ),
          ),
        );
        await tester.pump(const Duration(milliseconds: 100));

        final pill = find.byKey(const ValueKey('diff-gutter-add-pill'));
        final viewport = tester.getRect(find.byType(CustomScrollView));
        final gesture = await tester.createGesture(
          kind: PointerDeviceKind.mouse,
        );
        addTearDown(gesture.removePointer);
        await gesture.addPointer(location: Offset.zero);
        await tester.pump();

        Future<Offset?> hoverUntilPill() async {
          for (var y = 8.0; y < viewport.height; y += kDiffLineHeight / 2) {
            final p = Offset(viewport.left + 200, viewport.top + y);
            await gesture.moveTo(p);
            await tester.pump();
            if (pill.evaluate().isNotEmpty) {
              return p;
            }
          }
          return null;
        }

        // Sanity: hovering a row with the dropdown closed shows the pill.
        final rowPoint = await hoverUntilPill();
        expect(rowPoint, isNotNull);

        // Park the mouse away so the pill retracts, then open the dropdown.
        await gesture.moveTo(Offset(viewport.left + 200, viewport.top - 40));
        await tester.pump();
        await tester.tap(find.text('All commits'));
        await tester.pump(const Duration(milliseconds: 100));

        await gesture.moveTo(rowPoint!);
        await tester.pump();
        expect(
          pill,
          findsNothing,
          reason: 'an open dropdown must absorb row hover under its barrier',
        );
      },
    );
  });

  group('PrDiffView - hidden-tab overlays', () {
    testWidgets(
      // Regression: the review layer lives in the ROOT overlay, so without the
      // TickerMode gate the hover "+" pill kept appearing over OTHER tabs
      // (Overview/Review) wherever the kept-alive diff rows sat underneath.
      'gutter add pill only responds to hover while the tab is visible',
      (tester) async {
        final files = [_testFile()];
        final controller = _createController();
        // The review overlay resolves the diff's scroll position through the
        // PrimaryScrollController, exactly as PrDiffTab installs it.
        final scrollController = ScrollController();
        addTearDown(scrollController.dispose);
        var visible = true;
        late StateSetter setVisibility;

        await tester.pumpWidget(
          _wrap(
            StatefulBuilder(
              builder: (context, setState) {
                setVisibility = setState;
                return TickerMode(
                  enabled: visible,
                  child: PrimaryScrollController(
                    controller: scrollController,
                    child: CustomScrollView(
                      controller: scrollController,
                      slivers: [
                        PrDiffView(
                          files: files,
                          comments: const [],
                          inlineCommentsController: controller,
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        );
        // Let the post-frame overlay insertion land.
        await tester.pump(const Duration(milliseconds: 100));

        final pill = find.byKey(const ValueKey('diff-gutter-add-pill'));
        final viewport = tester.getRect(find.byType(CustomScrollView));
        final gesture = await tester.createGesture(
          kind: PointerDeviceKind.mouse,
        );
        addTearDown(gesture.removePointer);
        await gesture.addPointer(location: Offset.zero);
        await tester.pump();

        // Sweep down the viewport until a diff row hover shows the pill (the
        // file header height above the rows is an implementation detail).
        Future<Offset?> hoverUntilPill() async {
          for (var y = 8.0; y < viewport.height; y += kDiffLineHeight / 2) {
            final p = Offset(viewport.left + 200, viewport.top + y);
            await gesture.moveTo(p);
            await tester.pump();
            if (pill.evaluate().isNotEmpty) {
              return p;
            }
          }
          return null;
        }

        final rowPoint = await hoverUntilPill();
        expect(
          rowPoint,
          isNotNull,
          reason: 'hovering a diff row while visible should show the pill',
        );

        // Hide the tab (what the workbench does for a non-selected tab).
        await gesture.moveTo(Offset(viewport.left + 200, viewport.top - 40));
        await tester.pump();
        setVisibility(() => visible = false);
        await tester.pump();
        // Post-frame visibility sync rebuilds the overlay entries.
        await tester.pump(const Duration(milliseconds: 50));

        await gesture.moveTo(rowPoint!);
        await tester.pump();
        expect(
          pill,
          findsNothing,
          reason: 'a hidden tab must not surface hover affordances',
        );

        // Re-show the tab: hovering works again.
        setVisibility(() => visible = true);
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 50));
        await gesture.moveTo(rowPoint.translate(0, kDiffLineHeight / 4));
        await tester.pump();
        expect(pill, findsOneWidget);
      },
    );
  });
}
