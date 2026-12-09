import 'package:cc_domain/core/domain/entities/repo.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/core/providers/storage_providers.dart';
import 'package:control_center/di/demo_providers.dart';
import 'package:control_center/features/identity/providers/identity_providers.dart';
import 'package:control_center/features/repos/presentation/settings/repos_settings_view.dart';
import 'package:control_center/features/repos/providers/repo_providers.dart';
import 'package:control_center/features/settings/presentation/widgets/kit/settings_hover_reveal.dart';
import 'package:control_center/features/workspaces/providers/workspace_providers.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/l10n/localizations_loader.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:control_center/shared/widgets/github_user_avatar.dart';
import 'package:control_center/shared/widgets/workspace_avatar.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

class _TestActiveWorkspaceNotifier extends ActiveWorkspaceIdNotifier {
  _TestActiveWorkspaceNotifier(this._id);
  final String? _id;
  @override
  String? build() => _id;
}

Widget _wrap(Widget child) {
  return CcTheme(
    data: CcThemeData.light(),
    child: MaterialApp(
      localizationsDelegates: appLocalizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: Scaffold(body: child),
    ),
  );
}

late AppPreferences prefs;
void main() {
  setUp(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    prefs = AppPreferences.inMemory();
  });

  testWidgets('renders no workspace state', (tester) async {
    tester.view.physicalSize = const Size(800, 600);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          activeWorkspaceIdProvider.overrideWith(
            () => _TestActiveWorkspaceNotifier(null),
          ),
          appPreferencesProvider.overrideWithValue(prefs),
        ],
        child: _wrap(const ReposSettingsView()),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 200));

    expect(find.text('No active workspace'), findsOneWidget);
  });

  testWidgets('renders loading state', (tester) async {
    tester.view.physicalSize = const Size(800, 600);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          activeWorkspaceIdProvider.overrideWith(
            () => _TestActiveWorkspaceNotifier('ws-test'),
          ),
          reposForWorkspaceProvider(
            'ws-test',
          ).overrideWith((ref) => const Stream<List<Repo>>.empty()),
          appPreferencesProvider.overrideWithValue(prefs),
          // Adding browses the server's folders: the owner's right.
          canUseHostProvider.overrideWithValue(true),
        ],
        child: _wrap(const ReposSettingsView()),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 200));

    expect(find.text('Repositories'), findsOneWidget);
    expect(find.text('Add repository'), findsOneWidget);
  });

  testWidgets('renders empty state', (tester) async {
    tester.view.physicalSize = const Size(800, 600);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          activeWorkspaceIdProvider.overrideWith(
            () => _TestActiveWorkspaceNotifier('ws-test'),
          ),
          reposForWorkspaceProvider(
            'ws-test',
          ).overrideWith((ref) => Stream.value(const [])),
          appPreferencesProvider.overrideWithValue(prefs),
        ],
        child: _wrap(const ReposSettingsView()),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 200));

    expect(find.textContaining('No repositories'), findsOneWidget);
  });

  testWidgets('renders repos list', (tester) async {
    tester.view.physicalSize = const Size(800, 600);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });

    final repo = Repo(
      id: 'repo-1',
      name: 'my-repo',
      path: '/home/user/my-repo',
      remoteOwner: '',
      remoteName: '',
      createdAt: DateTime(2024),
      updatedAt: DateTime(2024),
    );

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          activeWorkspaceIdProvider.overrideWith(
            () => _TestActiveWorkspaceNotifier('ws-test'),
          ),
          reposForWorkspaceProvider(
            'ws-test',
          ).overrideWith((ref) => Stream.value([repo])),
          appPreferencesProvider.overrideWithValue(prefs),
        ],
        child: _wrap(const ReposSettingsView()),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 200));

    expect(find.text('my-repo'), findsOneWidget);
    expect(find.textContaining('/home/user/my-repo'), findsOneWidget);
  });

  testWidgets('renders multiple repos', (tester) async {
    tester.view.physicalSize = const Size(800, 600);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });

    final repos = [
      Repo(
        id: 'repo-1',
        name: 'alpha',
        path: '/alpha',
        remoteOwner: '',
        remoteName: '',
        createdAt: DateTime(2024),
        updatedAt: DateTime(2024),
      ),
      Repo(
        id: 'repo-2',
        name: 'beta',
        path: '/beta',
        remoteOwner: '',
        remoteName: '',
        createdAt: DateTime(2024),
        updatedAt: DateTime(2024),
      ),
    ];

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          activeWorkspaceIdProvider.overrideWith(
            () => _TestActiveWorkspaceNotifier('ws-test'),
          ),
          reposForWorkspaceProvider(
            'ws-test',
          ).overrideWith((ref) => Stream.value(repos)),
          appPreferencesProvider.overrideWithValue(prefs),
        ],
        child: _wrap(const ReposSettingsView()),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 200));

    expect(find.text('alpha'), findsOneWidget);
    expect(find.text('beta'), findsOneWidget);
  });

  testWidgets('shows error state on failed load', (tester) async {
    tester.view.physicalSize = const Size(800, 600);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          activeWorkspaceIdProvider.overrideWith(
            () => _TestActiveWorkspaceNotifier('ws-test'),
          ),
          reposForWorkspaceProvider('ws-test').overrideWith(
            (ref) => Stream<List<Repo>>.fromFuture(
              Future.error(Exception('Load failed')),
            ),
          ),
          appPreferencesProvider.overrideWithValue(prefs),
        ],
        child: _wrap(const ReposSettingsView()),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 200));

    // The _ReposList widget uses reposAsync.when() with error handler.
    // Verify the page still renders its header (build didn't crash).
    expect(find.text('Repositories'), findsOneWidget);
  });

  testWidgets('renders remove button on repo card', (tester) async {
    tester.view.physicalSize = const Size(800, 600);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });

    final repo = Repo(
      id: 'repo-1',
      name: 'test-repo',
      path: '/tmp/test-repo',
      remoteOwner: '',
      remoteName: '',
      createdAt: DateTime(2024),
      updatedAt: DateTime(2024),
    );

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          activeWorkspaceIdProvider.overrideWith(
            () => _TestActiveWorkspaceNotifier('ws-test'),
          ),
          reposForWorkspaceProvider(
            'ws-test',
          ).overrideWith((ref) => Stream.value([repo])),
          appPreferencesProvider.overrideWithValue(prefs),
        ],
        child: _wrap(const ReposSettingsView()),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 200));

    expect(find.byIcon(AppIcons.trash2), findsOneWidget);
    expect(find.byIcon(AppIcons.boxes), findsNothing);
  });

  group('repo row', () {
    final repo = Repo(
      id: 'repo-1',
      name: 'test-repo',
      path: '/tmp/test-repo',
      remoteOwner: '',
      remoteName: '',
      createdAt: DateTime(2024),
      updatedAt: DateTime(2024),
    );

    Future<void> pumpRow(WidgetTester tester, {bool demo = false}) async {
      tester.view.physicalSize = const Size(800, 600);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            isDemoServerProvider.overrideWithValue(demo),
            activeWorkspaceIdProvider.overrideWith(
              () => _TestActiveWorkspaceNotifier('ws-test'),
            ),
            reposForWorkspaceProvider(
              'ws-test',
            ).overrideWith((ref) => Stream.value([repo])),
            appPreferencesProvider.overrideWithValue(prefs),
          ],
          child: _wrap(const ReposSettingsView()),
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 200));
    }

    double opacityOf(WidgetTester tester, IconData icon) => tester
        .widget<AnimatedOpacity>(
          find
              .ancestor(
                of: find.byIcon(icon),
                matching: find.byType(AnimatedOpacity),
              )
              .first,
        )
        .opacity;

    testWidgets('clicking the row opens the link dialog', (tester) async {
      await pumpRow(tester);

      await tester.tap(find.text('test-repo'));
      await tester.pumpAndSettle();

      expect(find.text('GitHub link'), findsOneWidget);
    });

    testWidgets('clicking the drag handle does not open the dialog', (
      tester,
    ) async {
      await pumpRow(tester);

      await tester.tap(find.byIcon(AppIcons.gripVertical));
      await tester.pumpAndSettle();

      expect(find.text('GitHub link'), findsNothing);
    });

    testWidgets('a demo row stays closed with its actions in view', (
      tester,
    ) async {
      debugDefaultTargetPlatformOverride = TargetPlatform.macOS;
      addTearDown(() => debugDefaultTargetPlatformOverride = null);
      await pumpRow(tester, demo: true);

      await tester.tap(find.text('test-repo'));
      await tester.pumpAndSettle();

      expect(find.text('GitHub link'), findsNothing);
      expect(opacityOf(tester, AppIcons.trash2), 1);
      debugDefaultTargetPlatformOverride = null;
    });

    testWidgets('all three actions are square', (tester) async {
      await pumpRow(tester);

      for (final icon in [
        AppIcons.scanSearch,
        AppIcons.link,
        AppIcons.trash2,
      ]) {
        final button = find.ancestor(
          of: find.byIcon(icon),
          matching: find.byType(CcIconButton),
        );
        expect(tester.getSize(button), const Size(32, 32));
      }
    });

    testWidgets('actions wait for hover and every one names itself', (
      tester,
    ) async {
      debugDefaultTargetPlatformOverride = TargetPlatform.macOS;
      addTearDown(() {
        debugDefaultTargetPlatformOverride = null;
        SettingsHoverReveal.debugForgetMouse();
      });
      await pumpRow(tester);

      const actions = {
        'Index code': AppIcons.scanSearch,
        'GitHub link': AppIcons.link,
        'Remove': AppIcons.trash2,
      };
      for (final icon in actions.values) {
        expect(opacityOf(tester, icon), 0);
      }

      final mouse = await tester.createGesture(kind: PointerDeviceKind.mouse);
      await mouse.addPointer(location: Offset.zero);
      addTearDown(mouse.removePointer);
      await mouse.moveTo(tester.getCenter(find.text('test-repo')));
      await tester.pumpAndSettle();
      for (final icon in actions.values) {
        expect(opacityOf(tester, icon), 1);
      }

      for (final MapEntry(key: label, value: icon) in actions.entries) {
        await mouse.moveTo(tester.getCenter(find.byIcon(icon)));
        await tester.pump(const Duration(milliseconds: 600));
        await tester.pump();
        expect(find.text(label), findsOneWidget);
        await mouse.moveTo(tester.getCenter(find.text('test-repo')));
        await tester.pumpAndSettle();
      }
      debugDefaultTargetPlatformOverride = null;
    });
  });

  testWidgets('renders repo with github remote avatar', (tester) async {
    tester.view.physicalSize = const Size(800, 600);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });

    final repo = Repo(
      id: 'repo-gh',
      name: 'gh-repo',
      path: '/tmp/gh-repo',
      remoteOwner: 'octocat',
      remoteName: 'hello-world',
      createdAt: DateTime(2024),
      updatedAt: DateTime(2024),
    );

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          activeWorkspaceIdProvider.overrideWith(
            () => _TestActiveWorkspaceNotifier('ws-test'),
          ),
          reposForWorkspaceProvider(
            'ws-test',
          ).overrideWith((ref) => Stream.value([repo])),
          appPreferencesProvider.overrideWithValue(prefs),
        ],
        child: _wrap(const ReposSettingsView()),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 200));

    expect(find.text('gh-repo'), findsOneWidget);
    expect(find.byType(GitHubUserAvatar), findsOneWidget);
    expect(find.byType(WorkspaceAvatar), findsNothing);
  });

  testWidgets('demo repos show the workspace logo, not a GitHub owner photo', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(800, 600);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });

    final repo = Repo(
      id: 'repo-helix',
      name: 'helix/evalkit',
      path: '/tmp/demo2/evalkit',
      remoteOwner: 'helix',
      remoteName: 'evalkit',
      createdAt: DateTime(2024),
      updatedAt: DateTime(2024),
    );

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          isDemoServerProvider.overrideWithValue(true),
          activeWorkspaceDisplayProvider.overrideWithValue((
            name: 'Helix',
            workspaceId: 'ws-test',
            hasLogo: true,
          )),
          activeWorkspaceIdProvider.overrideWith(
            () => _TestActiveWorkspaceNotifier('ws-test'),
          ),
          reposForWorkspaceProvider(
            'ws-test',
          ).overrideWith((ref) => Stream.value([repo])),
          appPreferencesProvider.overrideWithValue(prefs),
        ],
        child: _wrap(const ReposSettingsView()),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 200));

    expect(find.byType(WorkspaceAvatar), findsOneWidget);
    expect(find.byType(GitHubUserAvatar), findsNothing);
  });

  testWidgets('renders repo with branch and path', (tester) async {
    tester.view.physicalSize = const Size(800, 600);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });

    final repo = Repo(
      id: 'repo-bp',
      name: 'branch-repo',
      path: '/home/dev/project',
      remoteOwner: '',
      remoteName: '',
      createdAt: DateTime(2024),
      updatedAt: DateTime(2024),
    );

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          activeWorkspaceIdProvider.overrideWith(
            () => _TestActiveWorkspaceNotifier('ws-test'),
          ),
          reposForWorkspaceProvider(
            'ws-test',
          ).overrideWith((ref) => Stream.value([repo])),
          appPreferencesProvider.overrideWithValue(prefs),
        ],
        child: _wrap(const ReposSettingsView()),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 200));

    expect(find.text('branch-repo'), findsOneWidget);
    expect(find.textContaining('/home/dev/project'), findsOneWidget);
  });

  testWidgets('no workspace state shows correct message', (tester) async {
    tester.view.physicalSize = const Size(800, 600);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          activeWorkspaceIdProvider.overrideWith(
            () => _TestActiveWorkspaceNotifier(null),
          ),
          appPreferencesProvider.overrideWithValue(prefs),
        ],
        child: _wrap(const ReposSettingsView()),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 200));

    expect(find.textContaining('Create or select a workspace'), findsOneWidget);
  });

  testWidgets('renders Repositories header', (tester) async {
    tester.view.physicalSize = const Size(800, 600);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          activeWorkspaceIdProvider.overrideWith(
            () => _TestActiveWorkspaceNotifier('ws-test'),
          ),
          reposForWorkspaceProvider(
            'ws-test',
          ).overrideWith((ref) => Stream.value([])),
          appPreferencesProvider.overrideWithValue(prefs),
        ],
        child: _wrap(const ReposSettingsView()),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 200));

    expect(find.text('Repositories'), findsOneWidget);
  });

  testWidgets('renders empty state add button', (tester) async {
    tester.view.physicalSize = const Size(800, 600);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          activeWorkspaceIdProvider.overrideWith(
            () => _TestActiveWorkspaceNotifier('ws-test'),
          ),
          reposForWorkspaceProvider(
            'ws-test',
          ).overrideWith((ref) => Stream.value([])),
          appPreferencesProvider.overrideWithValue(prefs),
          canUseHostProvider.overrideWithValue(true),
        ],
        child: _wrap(const ReposSettingsView()),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 200));

    expect(find.text('Add repository'), findsAtLeast(1));
  });

  testWidgets('someone who is not the server owner sees add disabled', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(800, 600);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          activeWorkspaceIdProvider.overrideWith(
            () => _TestActiveWorkspaceNotifier('ws-test'),
          ),
          reposForWorkspaceProvider(
            'ws-test',
          ).overrideWith((ref) => Stream.value([])),
          appPreferencesProvider.overrideWithValue(prefs),
          canUseHostProvider.overrideWithValue(false),
        ],
        child: _wrap(const ReposSettingsView()),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 200));

    // The header button stays, disabled, its tooltip naming who can add.
    final add = find.ancestor(
      of: find.text('Add repository'),
      matching: find.byType(CcButton),
    );
    expect(add, findsOneWidget);
    expect(tester.widget<CcButton>(add).onPressed, isNull);
    expect(
      tester
          .widget<CcTooltip>(
            find.ancestor(of: add, matching: find.byType(CcTooltip)).first,
          )
          .message,
      'Only the server owner can do this',
    );
    expect(
      find.text(
        "The server owner adds repositories from the server's folders.",
      ),
      findsOneWidget,
    );
  });

  testWidgets('renders repo with empty branch falls back to path', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(800, 600);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });

    final repo = Repo(
      id: 'repo-nobranch',
      name: 'no-branch-repo',
      path: '/opt/project',
      remoteOwner: '',
      remoteName: '',
      createdAt: DateTime(2024),
      updatedAt: DateTime(2024),
    );

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          activeWorkspaceIdProvider.overrideWith(
            () => _TestActiveWorkspaceNotifier('ws-test'),
          ),
          reposForWorkspaceProvider(
            'ws-test',
          ).overrideWith((ref) => Stream.value([repo])),
          appPreferencesProvider.overrideWithValue(prefs),
        ],
        child: _wrap(const ReposSettingsView()),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 200));

    expect(find.text('no-branch-repo'), findsOneWidget);
    expect(find.text('/opt/project'), findsOneWidget);
  });
}
