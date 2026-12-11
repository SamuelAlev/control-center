import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/core/keybindings/keybinding_dispatcher.dart';
import 'package:control_center/core/keybindings/keybinding_providers.dart';
import 'package:control_center/di/settings_registry.dart';
import 'package:control_center/features/forge/providers/forge_providers.dart';
import 'package:control_center/features/identity/providers/identity_providers.dart';
import 'package:control_center/features/settings/presentation/widgets/settings_sidebar_nav.dart';
import 'package:control_center/features/settings/presentation/widgets/settings_sidebar_search.dart';
import 'package:control_center/features/settings/settings_extensions.dart';
import 'package:control_center/features/settings/settings_search.dart';
import 'package:control_center/router/routes.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';

import '../../../../helpers/test_wrap.dart';

/// The settings sidebar's search: it finds a page by its name, by a subject
/// on it, or by a row or name on it, and opens the page there.
void main() {
  Future<GoRouter> pump(
    WidgetTester tester, {
    bool owner = true,
    KeybindingDispatcher? dispatcher,
  }) async {
    tester.view
      ..physicalSize = const Size(400, 2400)
      ..devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    Widget page(GoRouterState state) => SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const SettingsSidebarSearch(),
          SettingsSidebarNav(location: state.uri.path, workspaceId: 'ws-1'),
          Text('at ${state.uri}'),
        ],
      ),
    );
    final router = GoRouter(
      initialLocation: settingsAppearanceRoute('ws-1'),
      routes: [
        GoRoute(
          path: '/workspaces/:workspaceId/settings/:scope/:page',
          builder: (_, state) => page(state),
        ),
      ],
    );
    addTearDown(router.dispose);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          isServerOwnerProvider.overrideWithValue(owner),
          isWorkspaceAdminAnywhereProvider.overrideWithValue(owner),
          hasAnyForgeConnectedProvider.overrideWithValue(true),
          if (dispatcher != null)
            keybindingDispatcherProvider.overrideWithValue(dispatcher),
          settingsRegistryProvider.overrideWithValue(
            const SettingsRegistry(
              searchEntries: [
                SettingsSearchEntry.named(
                  pageId: 'server.voice',
                  name: 'Parakeet TDT 0.6B v3',
                ),
                SettingsSearchEntry.named(pageId: 'server.sso', name: 'SAML'),
              ],
            ),
          ),
        ],
        child: testRouterWrap(router),
      ),
    );
    await tester.pumpAndSettle();
    return router;
  }

  Future<void> type(WidgetTester tester, String query) async {
    await tester.tap(find.byType(EditableText));
    await tester.pump();
    await tester.enterText(find.byType(EditableText), query);
    await tester.pumpAndSettle();
  }

  testWidgets('with nothing typed the pages are listed as before', (
    tester,
  ) async {
    await pump(tester);
    expect(find.byType(CcSidebarItem), findsWidgets);
    expect(find.text('Search settings'), findsOneWidget);
  });

  testWidgets('a name that only appears on a page finds that page', (
    tester,
  ) async {
    final router = await pump(tester);
    await type(tester, 'parakeet');

    expect(find.byType(CcSidebarItem), findsNothing);
    expect(find.text('Parakeet TDT 0.6B v3'), findsOneWidget);
    // The row names the scope and the page it is on.
    expect(find.textContaining('Server · '), findsOneWidget);

    await tester.testTextInput.receiveAction(TextInputAction.search);
    await tester.pumpAndSettle();
    expect(
      router.routeInformationProvider.value.uri.toString(),
      settingsVoiceMeetingsRoute('ws-1'),
    );
    // The query is spent: the pages are back.
    expect(find.byType(CcSidebarItem), findsWidgets);
  });

  testWidgets('a subject of a page opens the page at it', (tester) async {
    final router = await pump(tester);
    await type(tester, 'backup');
    expect(find.text('Backup & restore'), findsOneWidget);
    expect(find.text('Server · Maintenance'), findsOneWidget);

    await tester.tap(find.text('Backup & restore'));
    await tester.pumpAndSettle();
    expect(
      router.routeInformationProvider.value.uri.toString(),
      settingsBackupRoute('ws-1'),
    );
  });

  testWidgets('the arrows move the highlight Enter opens', (tester) async {
    final router = await pump(tester);
    await type(tester, 'a');
    final first = router.routeInformationProvider.value.uri.toString();

    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pump();
    await tester.testTextInput.receiveAction(TextInputAction.search);
    await tester.pumpAndSettle();
    final second = router.routeInformationProvider.value.uri.toString();
    expect(second, isNot(first));

    // The same query without the arrow opens a different, first result.
    await type(tester, 'a');
    await tester.testTextInput.receiveAction(TextInputAction.search);
    await tester.pumpAndSettle();
    expect(router.routeInformationProvider.value.uri.toString(), isNot(second));
  });

  testWidgets('moving the caret keeps the highlighted result', (tester) async {
    final router = await pump(tester);
    await type(tester, 'a');
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pump();
    await tester.testTextInput.receiveAction(TextInputAction.search);
    await tester.pumpAndSettle();
    final second = router.routeInformationProvider.value.uri.toString();

    await type(tester, 'a');
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pump();
    // The caret moves; the query does not change.
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowLeft);
    await tester.pump();
    await tester.testTextInput.receiveAction(TextInputAction.search);
    await tester.pumpAndSettle();
    expect(router.routeInformationProvider.value.uri.toString(), second);
  });

  testWidgets('Escape empties the query, then leaves the field', (
    tester,
  ) async {
    await pump(tester);
    await type(tester, 'saml');
    expect(find.text('SAML'), findsWidgets);

    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await tester.pumpAndSettle();
    expect(find.byType(CcSidebarItem), findsWidgets);
    expect(
      tester.widget<EditableText>(find.byType(EditableText)).focusNode.hasFocus,
      isTrue,
    );

    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await tester.pumpAndSettle();
    expect(
      tester.widget<EditableText>(find.byType(EditableText)).focusNode.hasFocus,
      isFalse,
    );
  });

  testWidgets('a page the sidebar does not list is never a result', (
    tester,
  ) async {
    await pump(tester, owner: false);
    await type(tester, 'saml');
    expect(find.text('SAML'), findsNothing);
    expect(find.textContaining('No setting matches'), findsOneWidget);
  });

  testWidgets('the slash key puts the caret in the field, beside J and K', (
    tester,
  ) async {
    // The real registry on the real keyboard handler, with the page's own
    // J/K scope registered next to the sidebar's.
    final dispatcher = KeybindingDispatcher(platform: TargetPlatform.linux);
    addTearDown(dispatcher.dispose);
    var next = 0;
    final pageScope = dispatcher.registerScope({'settings.next': () => next++});
    addTearDown(pageScope.dispose);
    await pump(tester, dispatcher: dispatcher);
    // The shell hands the dispatcher the route without its workspace prefix.
    dispatcher.setRoute('/settings/you/appearance');

    EditableText field() =>
        tester.widget<EditableText>(find.byType(EditableText));
    expect(field().focusNode.hasFocus, isFalse);

    // `?` is the cheat sheet's key, not this one.
    await tester.sendKeyDownEvent(LogicalKeyboardKey.shiftLeft);
    await tester.sendKeyEvent(LogicalKeyboardKey.slash);
    await tester.sendKeyUpEvent(LogicalKeyboardKey.shiftLeft);
    await tester.pumpAndSettle();
    expect(field().focusNode.hasFocus, isFalse);

    await tester.sendKeyEvent(LogicalKeyboardKey.slash);
    await tester.pumpAndSettle();
    expect(field().focusNode.hasFocus, isTrue);
    // The keystroke that focused the field is not typed into it.
    expect(field().controller.text, isEmpty);

    // In the field J is a letter; out of it J moves between pages again.
    await tester.sendKeyEvent(LogicalKeyboardKey.keyJ);
    await tester.pumpAndSettle();
    expect(next, 0);
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await tester.pumpAndSettle();
    expect(field().focusNode.hasFocus, isFalse);
    await tester.sendKeyEvent(LogicalKeyboardKey.keyJ);
    await tester.pumpAndSettle();
    expect(next, 1);
  });
}
