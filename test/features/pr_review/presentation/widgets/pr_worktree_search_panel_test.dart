import 'package:cc_domain/features/pr_review/domain/entities/pr_file.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/core/theme/font_settings.dart';
import 'package:control_center/features/messaging/providers/repo_content_search_provider.dart';
import 'package:control_center/features/pr_review/presentation/widgets/pr_worktree_search_panel.dart';
import 'package:control_center/features/pr_review/providers/pr_worktree_search_provider.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../../helpers/test_wrap.dart';

/// A file whose patch adds [lines] (new line number to text), one hunk each.
PrFile _file(String path, Map<int, String> lines) => PrFile(
  filename: path,
  status: PrFileStatus.modified,
  additions: lines.length,
  deletions: 0,
  patch: [
    for (final entry in lines.entries)
      '@@ -${entry.key},0 +${entry.key},1 @@\n+${entry.value}',
  ].join('\n'),
);

final _inPr = _file('lib/in_pr.dart', {4: 'needle here'});

final _rootFile = _file('lock.yaml', {
  10: 'needle a',
  20: 'needle b',
  30: 'needle c',
});

const _outside = (
  repoId: 'repo',
  relativePath: 'lib/outside.dart',
  lines: [(line: 1, text: 'needle outside')],
);

const _inPrOnServer = (
  repoId: 'repo',
  relativePath: 'lib/in_pr.dart',
  lines: [(line: 4, text: 'needle here')],
);

/// [search] answers the whole-repo scope; the default scope never asks it.
Widget _wrap(
  Widget child, {
  List<FileContentMatch> Function(WorktreeContentSearchArgs args)? search,
  TextDirection? textDirection,
}) {
  return ProviderScope(
    overrides: [
      codeFontFamilyProvider.overrideWithValue('Fira Code'),
      prWorktreeSearchProvider.overrideWith(
        (ref, args) async => search == null
            ? fail('the diff scope asked the server')
            : search(args),
      ),
    ],
    child: testWrap(
      SizedBox(width: 360, height: 640, child: child),
      textDirection: textDirection,
    ),
  );
}

PrWorktreeSearchPanel _panel({
  void Function(String path, {int? line, bool removed})? onOpenResult,
  List<PrFile>? files,
  bool filesLoaded = true,
  Widget? worktreeStatus,
}) {
  return PrWorktreeSearchPanel(
    workspaceId: 'ws',
    spaceId: 'space',
    repoId: 'repo',
    focusToken: 1,
    onShowFileTree: () {},
    onOpenResult: onOpenResult ?? (_, {int? line, bool removed = false}) {},
    prFiles: filesLoaded ? files ?? [_inPr] : null,
    worktreeStatus: worktreeStatus,
  );
}

Future<void> _search(WidgetTester tester, String query) async {
  await tester.enterText(find.byType(CcTextField), query);
  await tester.pump(const Duration(milliseconds: 250));
  await tester.pumpAndSettle();
}

void main() {
  group('PrWorktreeSearchPanel', () {
    testWidgets('searches the diff without the server; the footer expands to '
        'the whole repo', (tester) async {
      var serverCalls = 0;
      await tester.pumpWidget(
        _wrap(
          _panel(),
          search: (args) {
            serverCalls++;
            return const [_outside, _inPrOnServer];
          },
        ),
      );
      await tester.pumpAndSettle();
      await _search(tester, 'needle');

      expect(serverCalls, 0);
      expect(find.text('in_pr.dart'), findsOneWidget);
      expect(find.text('outside.dart'), findsNothing);
      expect(find.text('Search in the whole repo'), findsOneWidget);

      await tester.tap(find.text('Search in the whole repo'));
      await tester.pumpAndSettle();

      expect(serverCalls, 1);
      expect(find.text('in_pr.dart'), findsOneWidget);
      expect(find.text('outside.dart'), findsOneWidget);
      // The pull request's own files lead.
      expect(
        tester.getTopLeft(find.text('in_pr.dart')).dy,
        lessThan(tester.getTopLeft(find.text('outside.dart')).dy),
      );
      expect(find.text('Search in this pull request'), findsOneWidget);
    });

    testWidgets('the diff scope does not wait for the worktree', (
      tester,
    ) async {
      await tester.pumpWidget(
        _wrap(
          _panel(worktreeStatus: const Text('Checking out the pull request')),
        ),
      );
      await tester.pumpAndSettle();
      await _search(tester, 'needle');

      expect(find.text('in_pr.dart'), findsOneWidget);
      expect(find.text('Checking out the pull request'), findsNothing);
    });

    testWidgets('waits for the diff rather than report no results', (
      tester,
    ) async {
      await tester.pumpWidget(_wrap(_panel(filesLoaded: false)));
      await tester.pump();
      await tester.enterText(find.byType(CcTextField), 'needle');
      await tester.pump(const Duration(milliseconds: 250));

      expect(find.text('No results found'), findsNothing);
      expect(find.byType(CcSpinner), findsWidgets);

      await tester.pumpWidget(_wrap(_panel()));
      await tester.pumpAndSettle();

      expect(find.text('in_pr.dart'), findsOneWidget);
    });

    testWidgets('the whole repo is not searched while its worktree is being '
        'checked out, and the typed query runs once it is ready', (
      tester,
    ) async {
      final queries = <String>[];
      List<FileContentMatch> search(WorktreeContentSearchArgs args) {
        queries.add(args.query);
        return const [_outside];
      }

      await tester.pumpWidget(
        _wrap(
          _panel(worktreeStatus: const Text('Checking out the pull request')),
          search: search,
        ),
      );
      await tester.pumpAndSettle();
      await _search(tester, 'needle');
      await tester.tap(find.text('Search in the whole repo'));
      await tester.pumpAndSettle();

      // The server has no tree to grep yet: asking would answer with no hits.
      expect(queries, isEmpty);
      expect(find.text('No results found'), findsNothing);
      expect(find.text('Checking out the pull request'), findsOneWidget);

      await tester.pumpWidget(_wrap(_panel(), search: search));
      await tester.pumpAndSettle();

      expect(queries, ['needle']);
      expect(find.text('Checking out the pull request'), findsNothing);
      expect(find.text('outside.dart'), findsOneWidget);
    });

    testWidgets('a whole-repo search that failed does not read as no results', (
      tester,
    ) async {
      await tester.pumpWidget(
        _wrap(_panel(), search: (args) => throw StateError('boom')),
      );
      await tester.pumpAndSettle();
      await _search(tester, 'needle');
      await tester.tap(find.text('Search in the whole repo'));
      await tester.pumpAndSettle();

      expect(find.text("Couldn't search in files"), findsOneWidget);
      expect(find.text('No results found'), findsNothing);
    });

    testWidgets('tapping a match reports path, line and side', (tester) async {
      final opened = <(String, int?, bool)>[];
      final file = PrFile(
        filename: 'lib/in_pr.dart',
        status: PrFileStatus.modified,
        additions: 1,
        deletions: 1,
        patch: '@@ -7,1 +4,1 @@\n-needle gone\n+needle here',
      );
      await tester.pumpWidget(
        _wrap(
          _panel(
            files: [file],
            onOpenResult: (path, {int? line, bool removed = false}) =>
                opened.add((path, line, removed)),
          ),
        ),
      );
      await tester.pumpAndSettle();
      await _search(tester, 'needle');

      await tester.tap(find.text('4'));
      await tester.tap(find.text('7'));
      await tester.pump();

      expect(opened, [
        ('lib/in_pr.dart', 4, false),
        ('lib/in_pr.dart', 7, true),
      ]);
    });

    testWidgets('file match count pins to the trailing edge in LTR and RTL', (
      tester,
    ) async {
      Future<void> pump(TextDirection direction) async {
        await tester.pumpWidget(
          _wrap(_panel(files: [_rootFile]), textDirection: direction),
        );
        await tester.pumpAndSettle();
        await _search(tester, 'needle');
      }

      await pump(TextDirection.ltr);
      final ltrPanel = tester.getRect(find.byType(PrWorktreeSearchPanel));
      final ltrCount = tester.getRect(find.text('3'));
      // Row end inset (8) + badge horizontal padding (6).
      expect(ltrPanel.right - ltrCount.right, lessThan(20));
      expect(
        ltrCount.left - tester.getTopRight(find.text('lock.yaml')).dx,
        greaterThan(40),
      );

      await pump(TextDirection.rtl);
      final rtlPanel = tester.getRect(find.byType(PrWorktreeSearchPanel));
      final rtlCount = tester.getRect(find.text('3'));
      expect(rtlCount.left - rtlPanel.left, lessThan(20));
      expect(
        tester.getTopLeft(find.text('lock.yaml')).dx - rtlCount.right,
        greaterThan(40),
      );
    });

    testWidgets('a match late in a long line keeps an ellipsis prefix', (
      tester,
    ) async {
      final late = _file('lib/popup.dart', {
        95: 'UNIQUEPREFIX export const getUserPopupConfig = (deps) {}',
      });
      await tester.pumpWidget(_wrap(_panel(files: [late])));
      await tester.pumpAndSettle();
      await _search(tester, '(deps)');

      final plains = tester
          .widgetList<RichText>(find.byType(RichText))
          .map((rich) => rich.text.toPlainText())
          .toList();
      expect(
        plains.any(
          (text) =>
              text.startsWith('…') &&
              text.contains('(deps)') &&
              !text.contains('UNIQUEPREFIX'),
        ),
        isTrue,
      );
    });

    testWidgets('match rows start at the file icon', (tester) async {
      await tester.pumpWidget(_wrap(_panel(files: [_rootFile])));
      await tester.pumpAndSettle();
      await _search(tester, 'needle');

      final icon = tester.getTopLeft(find.byIcon(AppIcons.fileCode));
      final line = tester.getTopRight(find.text('10'));
      final name = tester.getTopLeft(find.text('lock.yaml'));
      // 28px line-number slot starting at the icon, just in front of the name.
      expect(line.dx, closeTo(icon.dx + 28, 2));
      expect(line.dx, lessThan(name.dx + 28));
    });
  });
}
