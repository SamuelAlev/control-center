import 'package:cc_domain/features/pr_review/domain/entities/pr_file.dart';
import 'package:cc_domain/features/pr_review/domain/usecases/code_owners.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/pr_review/presentation/utils/diff_file_tree.dart';
import 'package:control_center/features/pr_review/presentation/widgets/pr_code_owner_shield.dart';
import 'package:control_center/features/pr_review/presentation/widgets/pr_diff_file_tree.dart';
import 'package:control_center/features/pr_review/presentation/widgets/pr_sidebar_filter_controls.dart';
import 'package:control_center/features/pr_review/providers/pr_code_owners_provider.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/l10n/localizations_loader.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

DiffTreeNode _leaf({
  required String name,
  String path = '',
  int additions = 0,
  int deletions = 0,
  int fileIndex = 0,
  PrFileStatus status = PrFileStatus.modified,
}) {
  return DiffTreeNode.file(
    name: name,
    path: path.isEmpty ? name : path,
    additions: additions,
    deletions: deletions,
    fileIndex: fileIndex,
    status: status,
  );
}

DiffTreeNode _dir({
  required String name,
  required List<DiffTreeNode> children,
  String path = '',
  int additions = 0,
  int deletions = 0,
  int fileCount = 0,
}) {
  return DiffTreeNode.dir(
    name: name,
    path: path.isEmpty ? name : path,
    children: children,
    additions: additions,
    deletions: deletions,
    fileCount: fileCount,
  );
}

Widget _wrap(Widget child) {
  return MaterialApp(
    localizationsDelegates: appLocalizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    home: CcTheme(
      data: CcThemeData.light(),
      child: Scaffold(body: child),
    ),
  );
}

void main() {
  group('PrDiffFileTree', () {
    testWidgets('a parent rebuild with the same files neither re-sorts nor '
        're-builds the tree, and keeps folds and rows', (tester) async {
      PrFile file(String name) => PrFile(
        filename: name,
        status: PrFileStatus.modified,
        additions: 1,
        deletions: 0,
        patch: '',
      );
      final files = [
        file('lib/b.dart'),
        file('test/a.dart'),
        file('lib/c.dart'),
      ];
      late StateSetter rebuildParent;
      var parentBuilds = 0;
      await tester.pumpWidget(
        _wrap(
          StatefulBuilder(
            builder: (context, setState) {
              rebuildParent = setState;
              parentBuilds++;
              // What the sidebar does in its own build().
              final sorted = sortFilesByTreeOrder(files);
              return PrDiffFileTree(
                roots: buildDiffFileTree(sorted),
                onSelectFile: (_) {},
              );
            },
          ),
        ),
      );
      await tester.pumpAndSettle(const Duration(seconds: 5));
      await tester.tap(find.text('test'));
      await tester.pumpAndSettle();
      expect(find.text('a.dart'), findsNothing);
      final builds = debugDiffFileTreeBuilds;

      rebuildParent(() {});
      await tester.pumpAndSettle();

      expect(parentBuilds, 2);
      expect(debugDiffFileTreeBuilds, builds);
      expect(find.text('b.dart'), findsOneWidget);
      expect(find.text('c.dart'), findsOneWidget);
      expect(find.text('a.dart'), findsNothing, reason: 'the fold survives');
    });

    testWidgets('renders empty state when no roots', (tester) async {
      await tester.pumpWidget(
        _wrap(PrDiffFileTree(roots: const [], onSelectFile: (_) {})),
      );
      await tester.pumpAndSettle(const Duration(seconds: 5));

      expect(find.text('No matching files'), findsOneWidget);
    });

    testWidgets('renders file leafs', (tester) async {
      final roots = [
        _leaf(
          name: 'main.dart',
          path: 'lib/main.dart',
          additions: 5,
          deletions: 2,
        ),
      ];

      await tester.pumpWidget(
        _wrap(PrDiffFileTree(roots: roots, onSelectFile: (_) {})),
      );
      await tester.pumpAndSettle(const Duration(seconds: 5));

      expect(find.text('main.dart'), findsOneWidget);
    });

    testWidgets('renders directory structure', (tester) async {
      final roots = [
        _dir(
          name: 'lib',
          path: 'lib',
          children: [
            _leaf(
              name: 'main.dart',
              path: 'lib/main.dart',
              additions: 5,
              deletions: 2,
            ),
            _leaf(
              name: 'utils.dart',
              path: 'lib/utils.dart',
              additions: 3,
              deletions: 1,
            ),
          ],
        ),
      ];

      await tester.pumpWidget(
        _wrap(PrDiffFileTree(roots: roots, onSelectFile: (_) {})),
      );
      await tester.pumpAndSettle(const Duration(seconds: 5));

      expect(find.text('lib'), findsOneWidget);
      expect(find.text('main.dart'), findsOneWidget);
      expect(find.text('utils.dart'), findsOneWidget);
    });

    testWidgets('toggles directory open/close', (tester) async {
      final roots = [
        _dir(
          name: 'src',
          path: 'src',
          children: [_leaf(name: 'app.dart', path: 'src/app.dart')],
        ),
      ];

      await tester.pumpWidget(
        _wrap(PrDiffFileTree(roots: roots, onSelectFile: (_) {})),
      );
      await tester.pumpAndSettle(const Duration(seconds: 5));

      expect(find.text('app.dart'), findsOneWidget);

      final chevron = find.byIcon(AppIcons.chevronDown);
      await tester.tap(chevron.first);
      await tester.pumpAndSettle(const Duration(seconds: 5));

      expect(find.text('app.dart'), findsNothing);
    });

    testWidgets('calls onSelectFile when file tapped', (tester) async {
      int? selectedIndex;
      final roots = [
        _leaf(name: 'main.dart', path: 'lib/main.dart', fileIndex: 42),
      ];

      await tester.pumpWidget(
        _wrap(
          PrDiffFileTree(roots: roots, onSelectFile: (i) => selectedIndex = i),
        ),
      );
      await tester.pumpAndSettle(const Duration(seconds: 5));

      await tester.tap(find.text('main.dart'));
      await tester.pumpAndSettle(const Duration(seconds: 5));

      expect(selectedIndex, 42);
    });

    testWidgets('highlights selected file', (tester) async {
      final roots = [
        _leaf(name: 'main.dart', path: 'lib/main.dart', fileIndex: 0),
        _leaf(name: 'utils.dart', path: 'lib/utils.dart', fileIndex: 1),
      ];

      await tester.pumpWidget(
        _wrap(
          PrDiffFileTree(
            roots: roots,
            onSelectFile: (_) {},
            selectedFileIndex: 0,
          ),
        ),
      );
      await tester.pumpAndSettle(const Duration(seconds: 5));

      expect(find.text('main.dart'), findsOneWidget);
      expect(find.text('utils.dart'), findsOneWidget);
    });

    testWidgets('marks only the files the viewer is a code owner of', (
      tester,
    ) async {
      final roots = [
        _leaf(name: 'mine.dart', path: 'lib/mine.dart', fileIndex: 0),
        _leaf(name: 'theirs.dart', path: 'lib/theirs.dart', fileIndex: 1),
      ];

      await tester.pumpWidget(
        _wrap(
          PrCodeOwnershipScope(
            ownership: PrViewerCodeOwnership(
              rules: CodeOwners.parse('/lib/mine.dart @mona'),
              viewerLogin: 'mona',
              viewerTeamsByOrg: const {},
            ),
            child: PrDiffFileTree(roots: roots, onSelectFile: (_) {}),
          ),
        ),
      );
      await tester.pumpAndSettle(const Duration(seconds: 5));

      // The prototype row is never an owned one, so one shield is one row.
      expect(find.byIcon(AppIcons.shield), findsOneWidget);
      expect(
        find.bySemanticsLabel(RegExp('mine.dart.*code owner')),
        findsOneWidget,
      );
      expect(
        find.bySemanticsLabel(RegExp('theirs.dart.*code owner')),
        findsNothing,
      );
    });

    testWidgets('the owned-only toggle narrows the tree to owned files', (
      tester,
    ) async {
      final roots = [
        _leaf(name: 'mine.dart', path: 'lib/mine.dart', fileIndex: 0),
        _leaf(name: 'theirs.dart', path: 'lib/theirs.dart', fileIndex: 1),
      ];

      await tester.pumpWidget(
        _wrap(
          PrCodeOwnershipScope(
            ownership: PrViewerCodeOwnership(
              rules: CodeOwners.parse('/lib/mine.dart @mona'),
              viewerLogin: 'mona',
              viewerTeamsByOrg: const {},
            ),
            child: PrDiffFileTree(roots: roots, onSelectFile: (_) {}),
          ),
        ),
      );
      await tester.pumpAndSettle(const Duration(seconds: 5));

      // No filter applied: the trigger carries no dot.
      expect(find.byKey(PrSuffixIconButton.badgeKey), findsNothing);

      await tester.tap(find.byIcon(AppIcons.slidersHorizontal));
      await tester.pumpAndSettle(const Duration(seconds: 5));
      await tester.tap(find.text('Only files I own'));
      await tester.pumpAndSettle(const Duration(seconds: 5));

      expect(find.text('mine.dart'), findsOneWidget);
      expect(find.text('theirs.dart'), findsNothing);
      expect(find.byKey(PrSuffixIconButton.badgeKey), findsOneWidget);

      await tester.tap(find.byIcon(AppIcons.slidersHorizontal));
      await tester.pumpAndSettle(const Duration(seconds: 5));
      await tester.tap(find.text('Only files I own'));
      await tester.pumpAndSettle(const Duration(seconds: 5));

      expect(find.text('theirs.dart'), findsOneWidget);
      expect(find.byKey(PrSuffixIconButton.badgeKey), findsNothing);
    });

    testWidgets('the filter menu has no owned-only row without code owners', (
      tester,
    ) async {
      final roots = [_leaf(name: 'main.dart', path: 'lib/main.dart')];

      await tester.pumpWidget(
        _wrap(PrDiffFileTree(roots: roots, onSelectFile: (_) {})),
      );
      await tester.pumpAndSettle(const Duration(seconds: 5));

      await tester.tap(find.byIcon(AppIcons.slidersHorizontal));
      await tester.pumpAndSettle(const Duration(seconds: 5));

      expect(find.text('Modified'), findsOneWidget);
      expect(find.text('Only files I own'), findsNothing);
    });

    testWidgets('fades only the name of a viewed file', (tester) async {
      final roots = [
        _leaf(name: 'old.dart', path: 'lib/old.dart'),
        _leaf(name: 'new.dart', path: 'lib/new.dart'),
      ];

      await tester.pumpWidget(
        _wrap(
          PrDiffFileTree(
            roots: roots,
            onSelectFile: (_) {},
            viewedPaths: {'lib/old.dart'},
          ),
        ),
      );
      await tester.pumpAndSettle(const Duration(seconds: 5));

      final tokens = CcThemeData.light().tokens;
      final viewed = tester.widget<Text>(find.text('old.dart')).style!;
      final unviewed = tester.widget<Text>(find.text('new.dart')).style!;
      expect(viewed.color, tokens.textTertiary);
      expect(viewed.decoration, isNull);
      expect(unviewed.color, tokens.textPrimary);
    });

    testWidgets('displays +/- counts on file rows', (tester) async {
      final roots = [
        _leaf(
          name: 'main.dart',
          path: 'lib/main.dart',
          additions: 15,
          deletions: 7,
        ),
      ];

      await tester.pumpWidget(
        _wrap(PrDiffFileTree(roots: roots, onSelectFile: (_) {})),
      );
      await tester.pumpAndSettle(const Duration(seconds: 5));

      // A file row carries its line stat.
      expect(find.text('main.dart'), findsOneWidget);
      expect(find.text('+15 −7', findRichText: true), findsOneWidget);
    });

    testWidgets('a file with open conversations shows their count', (
      tester,
    ) async {
      final roots = [
        _leaf(name: 'a.dart', path: 'lib/a.dart', fileIndex: 0),
        _leaf(name: 'b.dart', path: 'lib/b.dart', fileIndex: 1),
      ];

      await tester.pumpWidget(
        _wrap(
          PrDiffFileTree(
            roots: roots,
            onSelectFile: (_) {},
            unresolvedByPath: const {'lib/b.dart': 3},
          ),
        ),
      );
      await tester.pumpAndSettle(const Duration(seconds: 5));

      expect(find.text('3'), findsOneWidget);
      expect(find.byIcon(AppIcons.messageSquare), findsOneWidget);
      expect(
        find.bySemanticsLabel(RegExp('b.dart.*3 unresolved conversations')),
        findsOneWidget,
      );
    });

    testWidgets('folder shows no count and no +/-', (tester) async {
      final roots = [
        _dir(
          name: 'lib',
          path: 'lib',
          fileCount: 2,
          additions: 8,
          deletions: 3,
          children: [
            _leaf(name: 'a.dart', path: 'lib/a.dart', fileIndex: 0),
            _leaf(name: 'b.dart', path: 'lib/b.dart', fileIndex: 1),
          ],
        ),
      ];

      await tester.pumpWidget(
        _wrap(PrDiffFileTree(roots: roots, onSelectFile: (_) {})),
      );
      await tester.pumpAndSettle(const Duration(seconds: 5));

      // A file count pill read as a comment count, so a folder shows neither
      // that nor the aggregated +/-.
      expect(find.text('2'), findsNothing);
      expect(find.text('+8 −3', findRichText: true), findsNothing);
    });

    testWidgets('search button invokes onOpenSearch', (tester) async {
      var opened = false;
      final roots = [_leaf(name: 'main.dart', path: 'lib/main.dart')];

      await tester.pumpWidget(
        _wrap(
          PrDiffFileTree(
            roots: roots,
            onSelectFile: (_) {},
            onOpenSearch: () => opened = true,
          ),
        ),
      );
      await tester.pumpAndSettle(const Duration(seconds: 5));

      await tester.tap(find.byIcon(AppIcons.search));
      await tester.pumpAndSettle(const Duration(seconds: 5));

      expect(opened, isTrue);
    });

    testWidgets('no search button when onOpenSearch is null', (tester) async {
      final roots = [_leaf(name: 'main.dart', path: 'lib/main.dart')];

      await tester.pumpWidget(
        _wrap(PrDiffFileTree(roots: roots, onSelectFile: (_) {})),
      );
      await tester.pumpAndSettle(const Duration(seconds: 5));

      expect(find.byIcon(AppIcons.search), findsNothing);
    });

    testWidgets('filters files by text', (tester) async {
      final roots = [
        _leaf(name: 'main.dart', path: 'lib/main.dart'),
        _leaf(name: 'utils.dart', path: 'lib/utils.dart'),
      ];

      await tester.pumpWidget(
        _wrap(PrDiffFileTree(roots: roots, onSelectFile: (_) {})),
      );
      await tester.pumpAndSettle(const Duration(seconds: 5));

      final textField = find.byType(EditableText);
      await tester.enterText(textField, 'main');
      await tester.pumpAndSettle(const Duration(seconds: 5));

      expect(find.text('main.dart'), findsOneWidget);
      expect(find.text('utils.dart'), findsNothing);
    });

    testWidgets('filters files by status', (tester) async {
      final roots = [
        _leaf(
          name: 'added.dart',
          path: 'lib/added.dart',
          status: PrFileStatus.added,
        ),
        _leaf(
          name: 'modified.dart',
          path: 'lib/modified.dart',
          status: PrFileStatus.modified,
        ),
        _leaf(
          name: 'removed.dart',
          path: 'lib/removed.dart',
          status: PrFileStatus.removed,
        ),
      ];

      await tester.pumpWidget(
        _wrap(PrDiffFileTree(roots: roots, onSelectFile: (_) {})),
      );
      await tester.pumpAndSettle(const Duration(seconds: 5));

      // The statuses live in the menu behind the field's filter button.
      await tester.tap(find.byIcon(AppIcons.slidersHorizontal));
      await tester.pumpAndSettle(const Duration(seconds: 5));
      await tester.tap(find.text('Added'));
      await tester.pumpAndSettle(const Duration(seconds: 5));

      expect(find.text('added.dart'), findsOneWidget);
      expect(find.text('modified.dart'), findsNothing);
      expect(find.text('removed.dart'), findsNothing);
    });

    testWidgets('the filter button opens the status menu', (tester) async {
      final roots = [_leaf(name: 'test.dart', path: 'test.dart')];

      await tester.pumpWidget(
        _wrap(PrDiffFileTree(roots: roots, onSelectFile: (_) {})),
      );
      await tester.pumpAndSettle(const Duration(seconds: 5));

      // Closed by default (single-line filter bar).
      expect(find.text('Added'), findsNothing);

      await tester.tap(find.byIcon(AppIcons.slidersHorizontal));
      await tester.pumpAndSettle(const Duration(seconds: 5));

      expect(find.text('All'), findsOneWidget);
      expect(find.text('Added'), findsOneWidget);
      expect(find.text('Modified'), findsOneWidget);
      expect(find.text('Removed'), findsOneWidget);
      expect(find.text('Renamed'), findsOneWidget);
    });

    testWidgets('renders with color status accents', (tester) async {
      final roots = [
        _leaf(
          name: 'added.dart',
          path: 'added.dart',
          status: PrFileStatus.added,
          additions: 3,
        ),
        _leaf(
          name: 'removed.dart',
          path: 'removed.dart',
          status: PrFileStatus.removed,
          deletions: 5,
        ),
        _leaf(
          name: 'renamed.dart',
          path: 'renamed.dart',
          status: PrFileStatus.renamed,
          additions: 1,
          deletions: 1,
        ),
      ];

      await tester.pumpWidget(
        _wrap(PrDiffFileTree(roots: roots, onSelectFile: (_) {})),
      );
      await tester.pumpAndSettle(const Duration(seconds: 5));

      expect(find.text('added.dart'), findsOneWidget);
      expect(find.text('removed.dart'), findsOneWidget);
      expect(find.text('renamed.dart'), findsOneWidget);
    });
  });
}
