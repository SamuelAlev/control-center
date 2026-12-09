import 'package:cc_domain/core/domain/entities/agent.dart';
import 'package:cc_domain/core/domain/entities/repo.dart';
import 'package:cc_domain/core/domain/value_objects/mode.dart';
import 'package:cc_domain/features/messaging/domain/entities/space.dart';
import 'package:cc_domain/features/messaging/domain/entities/space_folder.dart';
import 'package:cc_domain/features/messaging/domain/ports/messaging_port.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/core/providers/rpc_client_provider.dart';
import 'package:control_center/core/providers/storage_providers.dart';
import 'package:control_center/features/agents/providers/agent_providers.dart';
import 'package:control_center/features/identity/providers/identity_providers.dart';
import 'package:control_center/features/messaging/presentation/widgets/conversations_sidebar_section.dart';
import 'package:control_center/features/messaging/presentation/widgets/spaces_list_area_menu.dart';
import 'package:control_center/features/messaging/providers/messaging_providers.dart';
import 'package:control_center/features/messaging/providers/space_folder_providers.dart';
import 'package:control_center/features/repos/providers/repo_providers.dart';
import 'package:control_center/features/workspaces/providers/workspace_providers.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/l10n/localizations_loader.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:flutter/gestures.dart' show kSecondaryMouseButton;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../helpers/fake_rpc_client.dart';

class _Ws extends ActiveWorkspaceIdNotifier {
  @override
  String? build() => 'ws-1';
}

class _Messaging implements MessagingPort {
  @override
  Future<Space> createSpace(
    String workspaceId,
    String name,
    List<String> agentIds, {
    Mode mode = Mode.chat,
    String? pipelineRunId,
    String? createdByUserId,
    List<String>? repoIds,
    Map<String, String>? repoBranches,
    bool isHidden = false,
  }) async => Space(
    id: 'space-new',
    name: name,
    workspaceId: workspaceId,
    createdAt: DateTime(2026),
    updatedAt: DateTime(2026),
  );

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

/// The space list under its heading, as the app sidebar stacks them.
class _SpacesSidebar extends StatelessWidget {
  const _SpacesSidebar();

  @override
  Widget build(BuildContext context) => CcSidebar(
    width: 280,
    childrenHeader: const SpacesSidebarHeader(),
    // As the global sidebar hosts it: the list area carries the menu.
    childrenFrame: (_, list) =>
        SpacesListAreaMenu(workspaceId: 'ws-1', child: list),
    children: const [ConversationsSidebarSection()],
  );
}

GoRouter _router() => GoRouter(
  initialLocation: '/workspaces/ws-1/inbox',
  routes: [
    ShellRoute(
      builder: (_, _, child) => Scaffold(
        body: Row(
          children: [
            const _SpacesSidebar(),
            Expanded(child: child),
          ],
        ),
      ),
      routes: [
        GoRoute(
          path: '/workspaces/:workspaceId/inbox',
          builder: (_, _) => const SizedBox(),
        ),
        GoRoute(
          path: '/workspaces/:workspaceId/spaces/:spaceId',
          builder: (_, _) => const SizedBox(),
        ),
      ],
    ),
  ],
);

SpaceFolderView _folder(String id, String name, {bool canEdit = true}) =>
    SpaceFolderView(
      folder: SpaceFolder(
        id: id,
        workspaceId: 'ws-1',
        name: name,
        createdByUserId: 'user-1',
        createdAt: DateTime.utc(2026),
        updatedAt: DateTime.utc(2026),
      ),
      spaceIds: const [],
      canEdit: canEdit,
      canShare: canEdit,
      canDelete: canEdit,
      shared: !canEdit,
    );

/// The sidebar under a fake server holding [folders], with the new space
/// dialog open. Returns the folder ops and preference writes sent.
Future<List<List<Object>>> _pumpSidebar(
  WidgetTester tester, {
  required List<SpaceFolderView> folders,
  Map<String, String> prefs = const {},
  bool openDialog = true,
}) async {
  final calls = <List<Object>>[];
  final host = FakeRpcHost()
    ..onCall = (op, args) {
      // Folder ops and preference writes; the sidebar's own reads are noise.
      if (op == 'prefs.set' || op.contains('Folder')) {
        calls.add([op, args]);
      }
      return const <String, dynamic>{'ok': true};
    };
  addTearDown(host.close);
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        activeWorkspaceIdProvider.overrideWith(_Ws.new),
        rpcClientProvider.overrideWithValue(host.client()),
        messagingServiceProvider.overrideWithValue(_Messaging()),
        ownServerPrefsProvider.overrideWith((ref) => Stream.value(prefs)),
        spaceFolderViewsProvider(
          'ws-1',
        ).overrideWith((ref) => Stream.value(folders)),
        workspaceVisibleSpacesProvider('ws-1').overrideWithValue(const []),
        appPreferencesProvider.overrideWithValue(AppPreferences.inMemory()),
        workspacesProvider.overrideWith((ref) => Stream.value(const [])),
        workspaceAgentsProvider(
          'ws-1',
        ).overrideWith((ref) => Stream.value(const <Agent>[])),
        reposForWorkspaceProvider(
          'ws-1',
        ).overrideWith((ref) => Stream.value(const <Repo>[])),
      ],
      child: CcTheme(
        data: CcThemeData.light(),
        child: MaterialApp.router(
          routerConfig: _router(),
          localizationsDelegates: appLocalizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
        ),
      ),
    ),
  );
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 300));
  if (openDialog) {
    await tester.tap(
      find
          .byWidgetPredicate(
            (w) => w is CcIconButton && w.icon == AppIcons.plus,
          )
          .first,
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
  }
  return calls;
}

Future<void> _rightClick(WidgetTester tester, Offset position) async {
  await tester.tapAt(position, buttons: kSecondaryMouseButton);
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 300));
}

Future<void> _choose(WidgetTester tester, String label) async {
  await tester.tap(find.text(label));
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 300));
  await tester.pump(const Duration(milliseconds: 300));
}

String? _pickedFolder(WidgetTester tester) =>
    tester.widget<CcSelect<String>>(find.byType(CcSelect<String>)).value;

Future<void> _createSpace(WidgetTester tester, String name) async {
  await tester.enterText(
    find.descendant(
      of: find.byType(CcDialog),
      matching: find.byType(EditableText),
    ),
    name,
  );
  await tester.tap(find.text('Create'));
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 300));
  await tester.pump(const Duration(milliseconds: 300));
}

void main() {
  testWidgets('files the new space under the folder chosen last time, then '
      'remembers a different pick', (tester) async {
    final calls = await _pumpSidebar(
      tester,
      folders: [
        _folder('f-1', 'Backend'),
        _folder('f-2', 'Frontend'),
        _folder('f-3', 'Read only', canEdit: false),
      ],
      prefs: {'space_last_folder.ws-1': 'f-1'},
    );

    // Last time's folder is preselected, and only folders this person can
    // file in are offered.
    final select = find.byType(CcSelect<String>);
    final picker = tester.widget<CcSelect<String>>(select);
    expect(picker.value, 'f-1');
    expect(
      [for (final option in picker.options) option.value],
      ['', 'f-1', 'f-2'],
    );

    await tester.tap(select);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    await tester.tap(find.text('Frontend').last);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    await _createSpace(tester, 'Checkout');

    expect(calls, [
      [
        'messaging.moveSpaceToFolder',
        {'workspace_id': 'ws-1', 'space_id': 'space-new', 'folder_id': 'f-2'},
      ],
      [
        'prefs.set',
        {'key': 'space_last_folder.ws-1', 'value': 'f-2'},
      ],
    ]);
  });

  testWidgets('keeping last time\'s folder files the space without rewriting '
      'the default', (tester) async {
    final calls = await _pumpSidebar(
      tester,
      folders: [_folder('f-1', 'Backend')],
      prefs: {'space_last_folder.ws-1': 'f-1'},
    );
    await _createSpace(tester, 'Checkout');
    expect(calls, [
      [
        'messaging.moveSpaceToFolder',
        {'workspace_id': 'ws-1', 'space_id': 'space-new', 'folder_id': 'f-1'},
      ],
    ]);
  });

  testWidgets('without a folder this person can edit there is no folder '
      'choice and nothing is filed', (tester) async {
    final calls = await _pumpSidebar(
      tester,
      folders: [_folder('f-3', 'Read only', canEdit: false)],
    );
    expect(find.byType(CcDialog), findsOneWidget);
    expect(find.byType(CcSelect<String>), findsNothing);
    await _createSpace(tester, 'Checkout');
    expect(calls, isEmpty);
  });

  // Regression: the handler awaited `ref.read(...future)` on providers nothing
  // else watched; Riverpod paused them, so the dialog never opened.
  testWidgets('sidebar + opens the dialog when nothing else watches agents', (
    tester,
  ) async {
    final router = GoRouter(
      initialLocation: '/workspaces/ws-1/inbox',
      routes: [
        ShellRoute(
          builder: (_, _, child) => Scaffold(
            body: Row(
              children: [
                const _SpacesSidebar(),
                Expanded(child: child),
              ],
            ),
          ),
          routes: [
            GoRoute(
              path: '/workspaces/:workspaceId/inbox',
              builder: (_, _) => const SizedBox(),
            ),
          ],
        ),
      ],
    );
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          activeWorkspaceIdProvider.overrideWith(_Ws.new),
          rpcClientProvider.overrideWithValue(
            (FakeRpcHost()..onCall = (op, args) => const <String, dynamic>{})
                .client(),
          ),
          workspaceVisibleSpacesProvider('ws-1').overrideWithValue(const []),
          appPreferencesProvider.overrideWithValue(AppPreferences.inMemory()),
          workspacesProvider.overrideWith((ref) => Stream.value(const [])),
          workspaceAgentsProvider(
            'ws-1',
          ).overrideWith((ref) => Stream.value(const <Agent>[])),
          reposForWorkspaceProvider(
            'ws-1',
          ).overrideWith((ref) => Stream.value(const <Repo>[])),
        ],
        child: CcTheme(
          data: CcThemeData.light(),
          child: MaterialApp.router(
            routerConfig: router,
            localizationsDelegates: appLocalizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
          ),
        ),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    final plus = find.byWidgetPredicate(
      (w) => w is CcIconButton && w.icon == AppIcons.plus,
    );
    expect(plus, findsOneWidget);
    await tester.tap(plus);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.byType(CcDialog), findsOneWidget);
  });

  testWidgets('a folder\'s menu starts a new space in that folder', (
    tester,
  ) async {
    final calls = await _pumpSidebar(
      tester,
      folders: [_folder('f-1', 'Backend'), _folder('f-2', 'Frontend')],
      prefs: {'space_last_folder.ws-1': 'f-1'},
      openDialog: false,
    );
    final l10n = await appLocalizationsDelegate.load(const Locale('en'));

    await _rightClick(tester, tester.getCenter(find.text('Frontend')));
    // The folder's own menu, not the list's.
    expect(find.text(l10n.renameSpaceFolder), findsOneWidget);
    expect(find.text(l10n.newSpaceFolder), findsNothing);
    await _choose(tester, l10n.newSpace);

    // This folder, not the one chosen last time.
    expect(_pickedFolder(tester), 'f-2');
    await _createSpace(tester, 'Checkout');
    expect(calls.first, [
      'messaging.moveSpaceToFolder',
      {'workspace_id': 'ws-1', 'space_id': 'space-new', 'folder_id': 'f-2'},
    ]);
  });

  testWidgets('a folder this person cannot edit offers no new space', (
    tester,
  ) async {
    await _pumpSidebar(
      tester,
      folders: [_folder('f-3', 'Read only', canEdit: false)],
      openDialog: false,
    );
    final l10n = await appLocalizationsDelegate.load(const Locale('en'));

    await _rightClick(tester, tester.getCenter(find.text('Read only')));
    expect(find.text(l10n.spaceFolderPin), findsOneWidget);
    expect(find.text(l10n.newSpace), findsNothing);
  });

  testWidgets('right-click below the last row offers a new folder or a new '
      'space', (tester) async {
    final calls = await _pumpSidebar(
      tester,
      folders: [_folder('f-1', 'Backend')],
      openDialog: false,
    );
    final l10n = await appLocalizationsDelegate.load(const Locale('en'));
    // Far below the one row, in the sidebar's empty space.
    final sidebar = tester.getRect(find.byType(CcSidebar));
    final empty = Offset(sidebar.center.dx, sidebar.bottom - 24);
    expect(
      tester.getRect(find.byType(ConversationsSidebarSection)).contains(empty),
      isFalse,
    );

    await _rightClick(tester, empty);
    expect(find.text(l10n.newSpaceFolder), findsOneWidget);
    expect(find.text(l10n.newSpace), findsOneWidget);
    await _choose(tester, l10n.newSpace);
    expect(find.byType(CcDialog), findsOneWidget);
    expect(_pickedFolder(tester), '');
    await tester.tap(find.text(l10n.cancel));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));

    await _rightClick(tester, empty);
    await _choose(tester, l10n.newSpaceFolder);
    expect(find.byType(CcDialog), findsOneWidget);
    expect(find.text(l10n.spaceFolderIconKindEmoji), findsOneWidget);
    expect(calls, isEmpty);
  });
}
