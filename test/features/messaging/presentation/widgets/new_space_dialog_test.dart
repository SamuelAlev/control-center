import 'dart:convert';

import 'package:cc_domain/core/domain/entities/agent.dart';
import 'package:cc_domain/core/domain/entities/repo.dart';
import 'package:cc_domain/core/domain/value_objects/mode.dart';
import 'package:cc_domain/features/messaging/domain/entities/space.dart';
import 'package:cc_domain/features/messaging/domain/ports/messaging_port.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/core/providers/rpc_client_provider.dart';
import 'package:control_center/core/providers/storage_providers.dart';
import 'package:control_center/features/agents/providers/agent_providers.dart';
import 'package:control_center/features/identity/providers/identity_providers.dart';
import 'package:control_center/features/messaging/presentation/widgets/conversations_sidebar_section.dart';
import 'package:control_center/features/messaging/providers/messaging_providers.dart';
import 'package:control_center/features/repos/providers/repo_providers.dart';
import 'package:control_center/features/workspaces/providers/workspace_providers.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/l10n/localizations_loader.dart';
import 'package:control_center/shared/icons/app_icons.dart';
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
  Widget build(BuildContext context) => const Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [SpacesSidebarHeader(), ConversationsSidebarSection()],
  );
}

GoRouter _router() => GoRouter(
  initialLocation: '/workspaces/ws-1/inbox',
  routes: [
    ShellRoute(
      builder: (_, _, child) => Scaffold(
        body: Row(
          children: [
            const SizedBox(width: 280, child: _SpacesSidebar()),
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

void main() {
  testWidgets('files the new space under the folder chosen last time, then '
      'remembers a different pick', (tester) async {
    final folders = jsonEncode([
      {'id': 'f-1', 'name': 'Backend', 'spaceIds': <String>[]},
      {'id': 'f-2', 'name': 'Frontend', 'spaceIds': <String>[]},
    ]);
    final written = <String, String>{};
    final host = FakeRpcHost()
      ..onCall = (op, args) {
        if (op == 'prefs.set') {
          written[args['key'] as String] = args['value'] as String;
        }
        return const <String, dynamic>{'ok': true};
      };
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          activeWorkspaceIdProvider.overrideWith(_Ws.new),
          rpcClientProvider.overrideWithValue(host.client()),
          messagingServiceProvider.overrideWithValue(_Messaging()),
          ownServerPrefsProvider.overrideWith(
            (ref) => Stream.value({
              'space_folders.ws-1': folders,
              'space_last_folder.ws-1': 'f-1',
            }),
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
            routerConfig: _router(),
            localizationsDelegates: appLocalizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
          ),
        ),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    await tester.tap(
      find
          .byWidgetPredicate(
            (w) => w is CcIconButton && w.icon == AppIcons.plus,
          )
          .first,
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));

    // Last time's folder is preselected.
    final select = find.byType(CcSelect<String>);
    expect(tester.widget<CcSelect<String>>(select).value, 'f-1');

    await tester.tap(select);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    await tester.tap(find.text('Frontend').last);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    await tester.enterText(
      find.descendant(
        of: find.byType(CcDialog),
        matching: find.byType(EditableText),
      ),
      'Checkout',
    );
    await tester.tap(find.text('Create'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    await tester.pump(const Duration(milliseconds: 300));

    final saved = (jsonDecode(written['space_folders.ws-1']!) as List)
        .cast<Map<String, dynamic>>();
    expect(saved.last['spaceIds'], ['space-new']);
    expect(saved.first['spaceIds'], isEmpty);
    expect(written['space_last_folder.ws-1'], 'f-2');
    await host.close();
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
                const SizedBox(width: 280, child: _SpacesSidebar()),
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
}
