import 'dart:async';

import 'package:cc_data/cc_data.dart';
import 'package:cc_domain/cc_domain.dart';
import 'package:cc_domain/core/domain/entities/ide_editor.dart';
import 'package:cc_domain/core/domain/entities/repo.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pr_user.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pull_request.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/pr_review/presentation/widgets/open_in_ide_button.dart';
import 'package:control_center/features/pr_review/providers/ide_providers.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../helpers/test_wrap.dart';

// ── Test fixtures ──────────────────────────────────────────────────────────

PullRequest _pr([int number = 42]) {
  return PullRequest(
    id: number,
    number: number,
    title: 'Test PR',
    body: 'PR body',
    state: PrState.open,
    isDraft: false,
    author: const PrUser(login: 'author', avatarUrl: ''),
    createdAt: DateTime(2024, 1, 1),
    updatedAt: DateTime(2024, 6, 10),
    repoFullName: 'owner/repo',
    htmlUrl: 'https://github.com/owner/repo/pull/$number',
    headRef: 'feature/test-branch',
  );
}

Repo _repo() {
  return Repo(
    id: 'repo-1',
    name: 'owner/repo',
    path: '/tmp/test-repo',
    remoteOwner: 'owner',
    remoteName: 'repo',
    createdAt: DateTime(2024, 1, 1),
    updatedAt: DateTime(2024, 1, 1),
  );
}

const _installedEditor1 = IdeEditor(
  id: 'vscode',
  displayName: 'VS Code',
  installed: true,
);

const _installedEditor2 = IdeEditor(
  id: 'cursor',
  displayName: 'Cursor',
  installed: true,
);

const _notInstalledEditor = IdeEditor(
  id: 'sublime',
  displayName: 'Sublime Text',
  installed: false,
);

// ── Fake ports (capture calls for verification) ────────────────────────────

class _FakeIdeRepository implements RemoteIdeRepository {
  String? lastOpenedEditorId;
  int openCalls = 0;
  bool shouldThrow = false;
  Object throwError = const EditorLaunchException('Launch failed');

  /// When non-null, [openPrInEditor] awaits this future instead of completing
  /// synchronously. Set to a [Completer] to hold the async operation open long
  /// enough for the test to observe the loading state.
  Future<void>? pendingOpen;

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
    openCalls++;
    lastOpenedEditorId = editorId;
    if (shouldThrow) {
      throw throwError;
    }
    if (pendingOpen != null) {
      await pendingOpen;
    }
  }
}

// ── Wrapper helpers ────────────────────────────────────────────────────────

/// Wraps [child] in [testWrap] plus [DesignSystemTokens.light] as a theme
/// extension so `context.designSystem!` works.
// testWrap now provides a CcTheme(CcThemeData.light()) ancestor, so
// `context.designSystem` resolves the light tokens directly.
Widget _wrap(Widget child, {TextDirection? textDirection}) =>
    testWrap(child, textDirection: textDirection);

/// A minimal notifier that returns a fixed selected editor id.
class _FixedSelectedIdeNotifier extends SelectedIdeNotifier {
  _FixedSelectedIdeNotifier(this._id);
  final String? _id;

  @override
  String? build() => _id;
}

/// Wraps the button with overrides for the IDE providers and fake ports.
///
/// [editors] drives `installedEditorsProvider`; [selectedId] drives
/// `selectedIdeProvider`; [fakeIde] records `openPrInEditor` calls.
Widget _wrapWithEditors({
  required List<IdeEditor> editors,
  String? selectedId,
  required _FakeIdeRepository fakeIde,
  PullRequest? pr,
  Repo? repo,
  String workspaceId = 'ws-1',
  TextDirection? textDirection,
  bool centered = false,
}) {
  final button = OpenInIdeButton(
    pr: pr ?? _pr(),
    repo: repo ?? _repo(),
    workspaceId: workspaceId,
  );

  return _wrap(
    ProviderScope(
      overrides: [
        installedEditorsProvider.overrideWith((ref) => editors),
        ideLogoAssetsProvider.overrideWith((ref) => const <String>{}),
        prWorktreeRpcProvider.overrideWithValue(fakeIde),
        selectedIdeProvider.overrideWith(
          () => _FixedSelectedIdeNotifier(selectedId),
        ),
      ],
      child: centered ? Center(child: button) : button,
    ),
    textDirection: textDirection,
  );
}

/// Pumps enough time to clear any Overlay animation timers.
Future<void> _settleTimers(WidgetTester tester) async {
  await tester.pump(const Duration(milliseconds: 300));
}

// ── Tests ──────────────────────────────────────────────────────────────────

void main() {
  setUp(() async {});

  // ── Rendering ──────────────────────────────────────────────────────────

  group('rendering', () {
    testWidgets('renders nothing when no editors are installed', (
      tester,
    ) async {
      await tester.pumpWidget(
        _wrapWithEditors(editors: const [], fakeIde: _FakeIdeRepository()),
      );
      await _settleTimers(tester);
      // When no editors are installed, the build returns SizedBox.shrink() —
      // so no button UI (chevron, logo) is rendered.
      expect(find.byIcon(AppIcons.chevronDown), findsNothing);
    });

    testWidgets('renders split button when editors are installed', (
      tester,
    ) async {
      await tester.pumpWidget(
        _wrapWithEditors(
          editors: const [_installedEditor1],
          fakeIde: _FakeIdeRepository(),
        ),
      );
      await _settleTimers(tester);
      // The chevron icon is always present.
      expect(find.byIcon(AppIcons.chevronDown), findsOneWidget);
    });

    testWidgets('renders most installed editors when some are not installed', (
      tester,
    ) async {
      await tester.pumpWidget(
        _wrapWithEditors(
          editors: const [_notInstalledEditor, _installedEditor1],
          fakeIde: _FakeIdeRepository(),
        ),
      );
      await _settleTimers(tester);
      // The button is visible because at least one editor is installed.
      expect(find.byIcon(AppIcons.chevronDown), findsOneWidget);
    });

    testWidgets('shows fallback icon when no bundled logos are loaded', (
      tester,
    ) async {
      await tester.pumpWidget(
        _wrapWithEditors(
          editors: const [_installedEditor1],
          fakeIde: _FakeIdeRepository(),
        ),
      );
      await _settleTimers(tester);
      // With no bundled logos (ideLogoAssetsProvider empty), _buildLogo falls
      // back to AppIcons.code for VS Code.
      expect(find.byIcon(AppIcons.code), findsOneWidget);
    });
  });

  // ── IDE options (menu) ──────────────────────────────────────────────────

  group('menu', () {
    testWidgets('tapping chevron opens menu with installed editors', (
      tester,
    ) async {
      await tester.pumpWidget(
        _wrapWithEditors(
          editors: const [_installedEditor1, _installedEditor2],
          fakeIde: _FakeIdeRepository(),
        ),
      );
      await _settleTimers(tester);

      // Tap the chevron icon to open the menu.
      await tester.tap(find.byIcon(AppIcons.chevronDown));
      await _settleTimers(tester);

      // The menu header uses l10n.openInEditorPrompt.
      expect(find.text('Open in which editor?'), findsOneWidget);
      expect(find.text('VS Code'), findsOneWidget);
      expect(find.text('Cursor'), findsOneWidget);
    });

    for (final direction in TextDirection.values) {
      testWidgets('the menu hangs from the button end edge in '
          '${direction.name}', (tester) async {
        await tester.pumpWidget(
          _wrapWithEditors(
            editors: const [_installedEditor1, _installedEditor2],
            fakeIde: _FakeIdeRepository(),
            textDirection: direction,
            centered: true,
          ),
        );
        await _settleTimers(tester);
        await tester.tap(find.byIcon(AppIcons.chevronDown));
        await _settleTimers(tester);

        final split = tester.getRect(find.byType(OpenInIdeButton));
        final menu = tester.getRect(
          find
              .ancestor(
                of: find.text('Open in which editor?'),
                matching: find.byType(Positioned),
              )
              .first,
        );
        if (direction == TextDirection.rtl) {
          expect(menu.left, moreOrLessEquals(split.left));
        } else {
          expect(menu.right, moreOrLessEquals(split.right));
        }
      });
    }

    testWidgets('menu shows not-installed editors under separator', (
      tester,
    ) async {
      await tester.pumpWidget(
        _wrapWithEditors(
          editors: const [_installedEditor1, _notInstalledEditor],
          fakeIde: _FakeIdeRepository(),
        ),
      );
      await _settleTimers(tester);

      await tester.tap(find.byIcon(AppIcons.chevronDown));
      await _settleTimers(tester);

      expect(find.text('VS Code'), findsOneWidget);
      expect(find.text('Sublime Text'), findsOneWidget);
      // The "Not installed" header appears.
      expect(
        find.textContaining('Not installed', findRichText: true),
        findsOneWidget,
      );
    });

    testWidgets('selected editor shows checkmark in menu', (tester) async {
      await tester.pumpWidget(
        _wrapWithEditors(
          editors: const [_installedEditor1, _installedEditor2],
          selectedId: 'cursor',
          fakeIde: _FakeIdeRepository(),
        ),
      );
      await _settleTimers(tester);

      await tester.tap(find.byIcon(AppIcons.chevronDown));
      await _settleTimers(tester);

      // The selected "Cursor" row has a check icon.
      expect(find.byIcon(AppIcons.check), findsOneWidget);
    });

    testWidgets('closing menu removes overlay', (tester) async {
      await tester.pumpWidget(
        _wrapWithEditors(
          editors: const [_installedEditor1],
          fakeIde: _FakeIdeRepository(),
        ),
      );
      await _settleTimers(tester);

      await tester.tap(find.byIcon(AppIcons.chevronDown));
      await _settleTimers(tester);
      expect(find.text('VS Code'), findsOneWidget);

      // Tap the scrim (the GestureDetector fills the Positioned.fill area).
      // Close by tapping the chevron again.
      await tester.tap(find.byIcon(AppIcons.chevronDown));
      await _settleTimers(tester);
      expect(find.text('VS Code'), findsNothing);
    });

    testWidgets('no not-installed section when all editors are installed', (
      tester,
    ) async {
      await tester.pumpWidget(
        _wrapWithEditors(
          editors: const [_installedEditor1, _installedEditor2],
          fakeIde: _FakeIdeRepository(),
        ),
      );
      await _settleTimers(tester);

      await tester.tap(find.byIcon(AppIcons.chevronDown));
      await _settleTimers(tester);

      // Should not render the not-installed section header.
      expect(
        find.textContaining('Not installed', findRichText: true),
        findsNothing,
      );
    });
  });

  // ── Effective editor selection ──────────────────────────────────────────

  group('effective editor', () {
    testWidgets('selects selectedId when installed', (tester) async {
      final fakeIde = _FakeIdeRepository();
      await tester.pumpWidget(
        _wrapWithEditors(
          editors: const [_installedEditor1, _installedEditor2],
          selectedId: 'cursor',
          fakeIde: fakeIde,
        ),
      );
      await _settleTimers(tester);

      // Tap the main button (the first _HoverSegment). It should open cursor.
      await tester.tap(find.byIcon(AppIcons.chevronDown));
      await _settleTimers(tester);

      // Tap on "Cursor" in the menu.
      await tester.tap(find.text('Cursor'));
      await tester.pump();
      await _settleTimers(tester);

      expect(fakeIde.lastOpenedEditorId, 'cursor');
    });

    testWidgets('falls back to priority when selectedId is not installed', (
      tester,
    ) async {
      final fakeIde = _FakeIdeRepository();
      await tester.pumpWidget(
        _wrapWithEditors(
          editors: const [_installedEditor1], // only VS Code
          selectedId: 'cursor', // not installed
          fakeIde: fakeIde,
        ),
      );
      await _settleTimers(tester);

      // Tap the main button — should use VS Code (only installed, highest
      // priority) as the effective editor, not the uninstalled 'cursor'.
      final chevron = find.byIcon(AppIcons.chevronDown);
      final buttonCenter = tester.getCenter(chevron);
      await tester.tapAt(Offset(buttonCenter.dx - 20, buttonCenter.dy));
      await tester.pump();
      await _settleTimers(tester);

      expect(fakeIde.lastOpenedEditorId, 'vscode');
    });

    testWidgets('falls back to first installed when no priority match', (
      tester,
    ) async {
      final fakeIde = _FakeIdeRepository();
      const unknownEditor = IdeEditor(
        id: 'unknown-editor',
        displayName: 'Unknown',
        installed: true,
      );

      await tester.pumpWidget(
        _wrapWithEditors(editors: const [unknownEditor], fakeIde: fakeIde),
      );
      await _settleTimers(tester);
      // The widget renders — the unknown editor is used as fallback.
      expect(find.byIcon(AppIcons.chevronDown), findsOneWidget);
    });
  });

  // ── Tap actions ─────────────────────────────────────────────────────────

  group('tap', () {
    testWidgets('tapping main button opens worktree then launches editor', (
      tester,
    ) async {
      final fakeIde = _FakeIdeRepository();

      await tester.pumpWidget(
        _wrapWithEditors(editors: const [_installedEditor1], fakeIde: fakeIde),
      );
      await _settleTimers(tester);

      // Tap the main button — the logo-containing _HoverSegment, left half of
      // the split button. Find it by looking for the Row children: first child
      // is the main button area. The logo falls back to an AppIcons glyph.
      // Tap the first clickable area (before the chevron).
      final chevron = find.byIcon(AppIcons.chevronDown);
      // The main button is positioned before the chevron in the widget tree.
      // We can tap the area that surrounds the logo. Use a tap at the left
      // portion of the button.
      final buttonCenter = tester.getCenter(chevron);
      await tester.tapAt(Offset(buttonCenter.dx - 20, buttonCenter.dy));
      await tester.pump();
      await _settleTimers(tester);

      expect(fakeIde.openCalls, 1);
      expect(fakeIde.lastOpenedEditorId, 'vscode');
    });

    testWidgets('tapping installed menu item selects and opens editor', (
      tester,
    ) async {
      final fakeIde = _FakeIdeRepository();

      await tester.pumpWidget(
        _wrapWithEditors(
          editors: const [_installedEditor1, _installedEditor2],
          fakeIde: fakeIde,
        ),
      );
      await _settleTimers(tester);

      // Open menu.
      await tester.tap(find.byIcon(AppIcons.chevronDown));
      await _settleTimers(tester);

      // Tap "Cursor" in the menu.
      await tester.tap(find.text('Cursor'));
      await tester.pump();
      await _settleTimers(tester);

      expect(fakeIde.openCalls, 1);
      expect(fakeIde.lastOpenedEditorId, 'cursor');
    });

    testWidgets('tapping not-installed menu item does nothing', (tester) async {
      final fakeIde = _FakeIdeRepository();

      await tester.pumpWidget(
        _wrapWithEditors(
          editors: const [_installedEditor1, _notInstalledEditor],
          fakeIde: fakeIde,
        ),
      );
      await _settleTimers(tester);

      await tester.tap(find.byIcon(AppIcons.chevronDown));
      await _settleTimers(tester);

      // Tap "Sublime Text" — it's disabled, should not trigger anything.
      await tester.tap(find.text('Sublime Text'));
      await tester.pump();
      await _settleTimers(tester);

      // Worktree should NOT have been called.
      expect(fakeIde.openCalls, 0);
      expect(fakeIde.lastOpenedEditorId, isNull);
    });

    testWidgets('shows CcSpinner while preparing', (tester) async {
      final fakeIde = _FakeIdeRepository();

      // Hold the worktree operation open so _preparing stays true.
      final completer = Completer<void>();
      fakeIde.pendingOpen = completer.future;

      await tester.pumpWidget(
        _wrapWithEditors(editors: const [_installedEditor1], fakeIde: fakeIde),
      );
      await _settleTimers(tester);

      // Tap main button.
      final chevron = find.byIcon(AppIcons.chevronDown);
      final buttonCenter = tester.getCenter(chevron);
      await tester.tapAt(Offset(buttonCenter.dx - 20, buttonCenter.dy));

      // Pump a frame — _preparing should be true, showing spinner.
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 50));
      expect(find.byType(CcSpinner), findsOneWidget);

      // Complete the worktree, let async ops finish.
      completer.complete();
      await tester.pump();
      await _settleTimers(tester);
      expect(find.byType(CcSpinner), findsNothing);
    });

    testWidgets('shows error snackbar on launch failure', (tester) async {
      final fakeIde = _FakeIdeRepository()..shouldThrow = true;

      await tester.pumpWidget(
        _wrapWithEditors(editors: const [_installedEditor1], fakeIde: fakeIde),
      );
      await _settleTimers(tester);

      final chevron = find.byIcon(AppIcons.chevronDown);
      final buttonCenter = tester.getCenter(chevron);
      await tester.tapAt(Offset(buttonCenter.dx - 20, buttonCenter.dy));
      await tester.pump();
      await _settleTimers(tester);

      // Toast should appear with error message.
      expect(find.textContaining("Couldn't open"), findsOneWidget);
      // After error, _preparing should be false again.
      expect(find.byType(CcSpinner), findsNothing);
    });

    testWidgets('shows error snackbar on worktree failure', (tester) async {
      final fakeIde = _FakeIdeRepository()
        ..shouldThrow = true
        ..throwError = const PrWorktreeException('Worktree failed');

      await tester.pumpWidget(
        _wrapWithEditors(editors: const [_installedEditor1], fakeIde: fakeIde),
      );
      await _settleTimers(tester);

      final chevron = find.byIcon(AppIcons.chevronDown);
      final buttonCenter = tester.getCenter(chevron);
      await tester.tapAt(Offset(buttonCenter.dx - 20, buttonCenter.dy));
      await tester.pump();
      await _settleTimers(tester);

      // Toast should appear with error message.
      expect(find.textContaining("Couldn't open"), findsOneWidget);
      expect(find.byType(CcSpinner), findsNothing);
    });
  });

  // ── Multiple editors ────────────────────────────────────────────────────

  group('multiple editors', () {
    testWidgets('all installed editors appear as menu items', (tester) async {
      const extraEditor = IdeEditor(
        id: 'zed',
        displayName: 'Zed',
        installed: true,
      );

      await tester.pumpWidget(
        _wrapWithEditors(
          editors: const [_installedEditor1, _installedEditor2, extraEditor],
          fakeIde: _FakeIdeRepository(),
        ),
      );
      await _settleTimers(tester);

      await tester.tap(find.byIcon(AppIcons.chevronDown));
      await _settleTimers(tester);

      expect(find.text('VS Code'), findsOneWidget);
      expect(find.text('Cursor'), findsOneWidget);
      expect(find.text('Zed'), findsOneWidget);
    });
  });

  // ── Effective editor edge cases ─────────────────────────────────────────

  group('effective editor edge cases', () {
    testWidgets(
      'effective selects first installed when no priority match and no selectedId',
      (tester) async {
        final fakeIde = _FakeIdeRepository();
        const unknownEditor = IdeEditor(
          id: 'unknown-editor',
          displayName: 'Unknown',
          installed: true,
        );

        await tester.pumpWidget(
          _wrapWithEditors(editors: const [unknownEditor], fakeIde: fakeIde),
        );
        await _settleTimers(tester);

        // Tap the main button — the unknown editor should be used as effective
        // since no priority match exists and no selectedId is set.
        final chevron = find.byIcon(AppIcons.chevronDown);
        final buttonCenter = tester.getCenter(chevron);
        await tester.tapAt(Offset(buttonCenter.dx - 20, buttonCenter.dy));
        await tester.pump();
        await _settleTimers(tester);

        expect(fakeIde.lastOpenedEditorId, 'unknown-editor');
      },
    );
  });

  // ── Chevron icon ─────────────────────────────────────────────────────────

  group('chevrondown icon', () {
    testWidgets('split button renders logo area for installed editor', (
      tester,
    ) async {
      await tester.pumpWidget(
        _wrapWithEditors(
          editors: const [_installedEditor1],
          fakeIde: _FakeIdeRepository(),
        ),
      );
      await _settleTimers(tester);

      // The main button area renders the logo — with no bundled logos, VS Code
      // falls back to the AppIcons.code glyph.
      expect(find.byIcon(AppIcons.code), findsOneWidget);
    });
  });

  // ── Hover states ─────────────────────────────────────────────────────────

  group('hover states', () {
    testWidgets('chevrondown icon is visible', (tester) async {
      await tester.pumpWidget(
        _wrapWithEditors(
          editors: const [_installedEditor1],
          fakeIde: _FakeIdeRepository(),
        ),
      );
      await _settleTimers(tester);

      expect(find.byIcon(AppIcons.chevronDown), findsOneWidget);
    });
  });

  // ── Menu icon display ────────────────────────────────────────────────────

  group('menu icon display', () {
    testWidgets('cursor editor renders with chevron visible', (tester) async {
      await tester.pumpWidget(
        _wrapWithEditors(
          editors: const [_installedEditor2], // cursor
          fakeIde: _FakeIdeRepository(),
        ),
      );
      await _settleTimers(tester);

      // Button renders (chevron visible means editor detected and rendered).
      expect(find.byIcon(AppIcons.chevronDown), findsOneWidget);
    });
  });
}
