import 'package:cc_ui/cc_ui.dart'
    show CcScrollBehavior, CcTheme, CcThemeData, CcToastScope;
import 'package:control_center/core/keybindings/text_undo_shortcuts.dart';
import 'package:control_center/core/providers/locale_provider.dart';
import 'package:control_center/core/theme/app_theme.dart';
import 'package:control_center/core/theme/cc_strings_l10n.dart';
import 'package:control_center/core/theme/font_settings.dart';
import 'package:control_center/core/theme/legacy_material_bridge.dart';
import 'package:control_center/core/theme/theme_provider.dart';
import 'package:control_center/features/auth/providers/onboarding_providers.dart';
import 'package:control_center/features/focus_mode/providers/focus_mode_providers.dart';
import 'package:control_center/features/identity/providers/identity_providers.dart';
import 'package:control_center/features/meetings/presentation/notifiers/meeting_recorder_controller.dart';
import 'package:control_center/features/messaging/providers/pending_space_sends_provider.dart';
import 'package:control_center/features/presence/providers/follow_providers.dart';
import 'package:control_center/features/presence/providers/presence_providers.dart';
import 'package:control_center/features/shell/presentation/widgets/route_title.dart';
import 'package:control_center/features/shell/presentation/widgets/server_disconnected_overlay.dart';
import 'package:control_center/features/shell/presentation/widgets/server_shutdown_overlay.dart';
import 'package:control_center/features/shell/presentation/widgets/title_bar_workspace_chip.dart';
import 'package:control_center/features/shell/providers/command_palette_providers.dart';
import 'package:control_center/features/shell/providers/shell_route_providers.dart';
import 'package:control_center/features/telemetry/providers/analytics_session_provider.dart';
import 'package:control_center/features/workspaces/presentation/widgets/workspace_media_proxy_scope.dart';
import 'package:control_center/features/workspaces/providers/rpc_client_workspace_sync_provider.dart';
import 'package:control_center/features/workspaces/providers/workspace_providers.dart';
import 'package:control_center/features/workspaces/providers/workspace_url_sync_provider.dart';
import 'package:control_center/l10n/app_locales.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/l10n/localizations_loader.dart';
import 'package:control_center/router/app_router.dart';
import 'package:control_center/router/routes.dart';
import 'package:control_center/shared/widgets/app_shortcuts.dart';
import 'package:control_center/shared/widgets/desktop_update_lifecycle.dart';
import 'package:control_center/shared/widgets/server_activity_overlay.dart';
import 'package:control_center/shared/widgets/window_caption_buttons.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart' hide TextDirection;
import 'package:material_ui/material_ui.dart';

/// Root application widget: the global shortcut layer wrapping
/// `MaterialApp.router`, the design-system theme space and the app-wide toast
/// overlay.
///
/// Web-safe by construction — it depends only on Flutter, Riverpod and app
/// providers, never on the internal windowing library or nativeapi. The desktop
/// multi-window root (`AppWindows`) wraps this in a `Window`; the web
/// bootstrap renders it directly into the single browser view.
class ControlCenterApp extends ConsumerWidget {
  /// Creates the root application widget.
  const ControlCenterApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(routerProvider);
    // Keep the URL → active-workspace sync alive for the app's lifetime so the
    // route's `:workspaceId` stays the source of truth for workspace context.
    ref.watch(workspaceUrlSyncProvider);
    // Keep the active workspace mirrored onto the RPC client so every stateless
    // request carries the right `workspace_id` (the server holds no workspace).
    ref.watch(rpcClientWorkspaceSyncProvider);
    // Records a settled onboarding verdict (the server-side finished flag and
    // the scoped cold-start cache). The gate itself stays a pure derivation.
    ref.watch(onboardingGateEffectsProvider);
    // Two-way per-user preference sync (theme follows the user across
    // desktop/web/phone).
    ref.watch(userPreferencesSyncProvider);
    // Presence lane (PRD 16 §1–§5): mirrors the route onto my own locus,
    // drives follow-mode navigation and auto-navigates to an active
    // spotlight. All three are pure side-effect sinks kept alive for the
    // app's lifetime, mirroring `rpcClientWorkspaceSyncProvider` above.
    ref.watch(presenceLocusSyncProvider);
    ref.watch(followSyncProvider);
    ref.watch(spotlightSyncProvider);
    // Write-through cache of the active workspace's display info, so the
    // title-bar chip renders the right name/logo on a cold start instead of
    // flashing "no workspace". Watched from the ROOT on purpose: it is the one
    // permanent (never ticker-paused) listener on `activeWorkspaceProvider`, so
    // that derived provider always counts as active and Riverpod's scheduler
    // refreshes it at end-of-frame. Without a permanent listener it could go
    // dirty-but-unflushed while every widget listener was paused/unmounted (the
    // splash → inbox hop) and then the first descendant to `watch` it
    // flushed it *during* its own build — marking other subtrees
    // dirty mid-build.
    ref.watch(workspaceDisplayCacheProvider);
    // Sends the messages parked behind a space's provisioning once it is
    // ready. Watched from the root for the same reason: a listener that is
    // never paused, so a parked message sends even when its conversation is
    // not on screen at that moment.
    ref.watch(pendingSpaceSendsFlushProvider);
    // Usage analytics for this session: context (identity, server mode,
    // locale), screen views, foreground/background and connection drops.
    // Sends nothing unless the server's telemetry switch allows it.
    ref.watch(analyticsSessionProvider);
    final themeMode = ref.watch(themeModeProvider);
    final localeOverride = ref.watch(localeProvider);
    final fontSettings = ref.watch(fontSettingsProvider);
    final appFontFamily = fontSettings.appFontSelection.family;

    return DesktopUpdateLifecycle(
      busyProbe: () => ref.read(meetingRecorderControllerProvider).isRecording,
      child: AppShortcuts(
        commandBuilder: buildGlobalCommands,
        readActiveWorkspaceId: () => ref.read(activeWorkspaceIdProvider),
        onToggleWorkspaceSwitcher: () =>
            ref.read(workspaceSwitcherHandleProvider).toggle(),
        onCycleWorkspace: (delta) {
          final workspaces = ref.read(workspacesProvider).value ?? const [];
          if (workspaces.length < 2) {
            return;
          }
          final currentId = ref.read(activeWorkspaceIdProvider);
          final currentIndex = workspaces.indexWhere((w) => w.id == currentId);
          final base = currentIndex < 0 ? 0 : currentIndex;
          var nextIndex = (base + delta) % workspaces.length;
          if (nextIndex < 0) {
            nextIndex += workspaces.length;
          }
          // Switching workspaces is a navigation: the URL drives the active id.
          ref.read(routerProvider).go(inboxRoute(workspaces[nextIndex].id));
        },
        onSelectWorkspaceByIndex: (index) {
          final workspaces = ref.read(workspacesProvider).value ?? const [];
          if (index < 0 || index >= workspaces.length) {
            return;
          }
          ref.read(routerProvider).go(inboxRoute(workspaces[index].id));
        },
        onToggleFocusMode: () {
          ref.read(focusModeProvider.notifier).toggle();
        },
        child: MaterialApp.router(
          title: 'Control Center',
          debugShowCheckedModeBanner: false,
          // Every desktop scrollable gets the design-system scrollbar (angular,
          // token-colored) instead of Material's rounded one. Surfaces needing
          // explicit control wrap their scrollable in [CcScrollbar] themselves.
          scrollBehavior: const CcScrollBehavior(),
          routerConfig: router,
          theme: AppTheme.light(appFontFamily: appFontFamily),
          darkTheme: AppTheme.dark(appFontFamily: appFontFamily),
          themeMode: themeMode,
          locale: localeOverride,
          supportedLocales: kSupportedAppLocales,
          localeResolutionCallback: resolveAppLocale,
          // material_ui's bundle: its Material and Cupertino localizations plus
          // the widgets ones. Third-party widgets still on the framework's
          // deprecated Material library get theirs from [LegacyMaterialBridge].
          localizationsDelegates: const [
            appLocalizationsDelegate,
            ...GlobalMaterialLocalizations.delegates,
          ],
          builder: (context, child) {
            // The one chokepoint for intl: bare DateFormat/NumberFormat calls
            // resolve Intl.defaultLocale, so pin it to the locale the app
            // actually resolved (override or system) instead of threading a
            // locale through every formatting call site. The builder sits below
            // the app's Localizations, after the global delegates have loaded
            // this locale's date symbols.
            Intl.defaultLocale = Localizations.localeOf(
              context,
            ).toLanguageTag();
            final isDark = Theme.of(context).brightness == Brightness.dark;
            final ccStrings = ccStringsFor(AppLocalizations.of(context));
            // CcTheme is the purist token-delivery space (replacing the Material
            // ThemeExtension). It wraps the whole navigator so every route and
            // overlay can resolve `context.designSystem`. CcToastScope hosts the
            // app-wide toast overlay — it needs an Overlay ancestor to insert
            // into and `MaterialApp.builder` sits *above* the router's own
            // overlay, so we provide a root Overlay here for it to mount toasts on
            // top of every route.
            // RouteTitle wraps the whole navigator so the browser-tab title
            // follows the active page (it re-resolves on every navigation) rather
            // than the static `MaterialApp.title` every page would share. It sits
            // inside CcTheme so token lookups in its subtree resolve.
            return installTextUndoShadow(
              // Undo/redo strokes are owned by the [KeybindingDispatcher], which
              // bridges them to the focused field's UndoHistory (see
              // `_bridgeTextUndoRedo` in keybinding_dispatcher.dart). The shadow
              // sits INSIDE WidgetsApp's DefaultTextEditingShortcuts
              // (MaterialApp.builder wraps the router), so it shadows the
              // framework's own undo/redo mapping — see text_undo_shortcuts.dart
              // for why it reports the key handled over real fields.
              WorkspaceMediaProxyScope(
                child: RouteTitle(
                  child: CcTheme(
                    data: isDark
                        ? CcThemeData.dark(
                            fontFamily: appFontFamily,
                            strings: ccStrings,
                          )
                        : CcThemeData.light(
                            fontFamily: appFontFamily,
                            strings: ccStrings,
                          ),
                    // Third-party widgets on the deprecated framework Material
                    // library resolve their own Theme/MaterialLocalizations here.
                    child: LegacyMaterialBridge(
                      child: Stack(
                        children: [
                          Overlay(
                            initialEntries: [
                              OverlayEntry(
                                builder: (context) => CcToastScope(
                                  child: child ?? const SizedBox.shrink(),
                                ),
                              ),
                              OverlayEntry(
                                builder: (context) =>
                                    const _AppServerActivityOverlay(),
                              ),
                              // The app-drawn window controls (desktop windows whose
                              // native ones went with the hidden title bar), above
                              // every route and dialog like a real caption. Only the
                              // buttons hit-test; nothing renders on the web.
                              OverlayEntry(
                                builder: (context) => const Align(
                                  alignment: AlignmentDirectional.topEnd,
                                  child: WindowCaptionButtons(),
                                ),
                              ),
                            ],
                          ),
                          // App-wide shutdown overlay (above every route + toasts),
                          // driven by server-fed progress during a local-server quit.
                          const Positioned.fill(child: ServerShutdownOverlay()),
                          // Takes over once the connection drops (shutdown or
                          // not): retry now or leave for the sign-in screen.
                          const Positioned.fill(
                            child: ServerDisconnectedOverlay(),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class _AppServerActivityOverlay extends ConsumerWidget {
  const _AppServerActivityOverlay();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(routerProvider);
    final onboarding = ref.watch(
      routerPathProvider(
        router,
      ).select((path) => isAtRoute(path, onboardingRoute)),
    );
    return onboarding
        ? const SizedBox.shrink()
        : ServerActivityOverlay(
            canManageModels: ref.watch(isServerOwnerProvider),
          );
  }
}
