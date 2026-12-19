// The windowing widgets (Window / WindowController) live in
// Flutter's experimental, @internal windowing library. They are unlocked at
// runtime by building with `--dart-define=FLUTTER_ENABLED_FEATURE_FLAGS=windowing`
// (see ENABLE the flag in the run/build commands). This is the one place that
// reaches into the internal API; keep it contained here.
// ignore_for_file: invalid_use_of_internal_member, implementation_imports

import 'dart:ui' show AppExitType;

import 'package:control_center/app/main_window_occlusion.dart';
import 'package:control_center/app/native_window_handle.dart';
import 'package:control_center/app/tray/main_window_visibility.dart';
import 'package:control_center/app/window_chrome.dart';
import 'package:control_center/app/window_placement.dart';
import 'package:control_center/core/observability/sentry_bootstrap.dart';
import 'package:control_center/features/desktop_app/presentation/dictation/global_dictation_window.dart';
import 'package:control_center/features/desktop_app/presentation/tray/tray_presenter.dart';
import 'package:control_center/features/desktop_app/providers/global_dictation_controller.dart';
import 'package:control_center/features/desktop_app/providers/global_dictation_hotkey.dart';
import 'package:control_center/features/focus_mode/presentation/screens/focus_pill_window.dart';
import 'package:control_center/features/focus_mode/providers/focus_mode_providers.dart';
import 'package:control_center/features/meetings/presentation/notifiers/meeting_toolbar_controller.dart';
import 'package:control_center/features/meetings/presentation/screens/meeting_toolbar_window.dart';
import 'package:control_center/features/soundscape/presentation/notifiers/soundscape_mini_player_controller.dart';
import 'package:control_center/features/soundscape/presentation/screens/soundscape_mini_player_window.dart';
import 'package:control_center/shared/widgets/foreground_ticker_gate.dart';
import 'package:control_center/shared/widgets/media_proxy_scope.dart';
import 'package:control_center/shared/widgets/window_caption_buttons.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/src/widgets/_window.dart'
    show Window, WindowController, WindowControllerDelegate;
import 'package:flutter/src/widgets/_window_macos.dart'
    show BaseWindowControllerMacOS;
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:nativeapi_flutter/nativeapi_flutter.dart'
    as nativeapi
    show Window;
import 'package:sentry_flutter/sentry_flutter.dart' show SentryWidget;

/// Delegate that quits the whole application when its window is closed, instead of just
/// destroying the window.
/// With Flutter's native windowing the runner is headless — a single `FlutterEngine` with
/// no `MainFlutterWindow` — so the default close behaviour (destroy the window, leave the
/// engine running) leaves a live engine with zero windows.
/// On macOS that engine keeps vsyncing against a surface that no longer exists, spamming
/// "Reported frame time is older than the last one; clamping" forever and the spawned
/// `cc_server` orphans because the app never exits (its
class _QuitOnCloseDelegate extends WindowControllerDelegate {
  @override
  void onWindowCloseRequested(WindowController controller) {
    // `cancelable` so any `onExitRequested` handler (stops the spawned server)
    // runs and can veto; in this app it always approves, so the process exits.
    WidgetsBinding.instance.exitApplication(AppExitType.cancelable);
  }
}

/// The primary window's close: hide to the tray when the operator chose to
/// keep running ([MainWindowVisibility.interceptClose]), quit otherwise.
///
/// Only the primary window gets this. The setup and boot-failure windows keep
/// [_QuitOnCloseDelegate]: there is no session behind them to keep running.
class _PrimaryCloseDelegate extends _QuitOnCloseDelegate {
  @override
  void onWindowCloseRequested(WindowController controller) {
    if (MainWindowVisibility.instance.interceptClose()) {
      return;
    }
    super.onWindowCloseRequested(controller);
  }
}

/// Breaks macOS's first-frame/visibility dependency for a new main window.
///
/// Flutter keeps a regular NSWindow invisible until its first frame presents.
/// A headless launch can report `hidden` before that, preventing the frame
/// that would show it; the will-show visibility guard cannot run yet either.
/// Show only this newly created window, through the existing chrome hook, so
/// AppKit can report its real visibility before the first frame. Never repeat
/// this from build/lifecycle callbacks: Cmd-H and minimize must stay respected.
void _showMainWindowOnCreate(WindowController controller) {
  if (controller is! BaseWindowControllerMacOS) {
    return;
  }
  final window = nativeapi.Window.createWithNativeWindow(
    (controller as BaseWindowControllerMacOS).windowHandle,
  );
  if (window == null) {
    return;
  }
  try {
    window.show();
  } finally {
    window.dispose();
  }
}

/// Root of the application's native multi-window tree.
///
/// The primary native window survives server switches. Only its session
/// content and the floating HUDs remount for [sessionKey], so replacing a
/// provider container never tears down or re-shows the operator's main window.
class AppWindows extends StatelessWidget {
  /// Creates the [AppWindows] root.
  const AppWindows({
    required this.sessionKey,
    required this.app,
    this.mediaProxy,
    super.key,
  });

  /// Identity of the session-owned UI, not the primary native window.
  final Key sessionKey;

  /// The authenticated session's application.
  final Widget app;

  /// Connection-scoped media access for both the main app and its HUDs.
  final MediaProxyConfig? mediaProxy;

  Widget _sessionContent(Widget child) {
    final proxy = mediaProxy;
    return KeyedSubtree(
      key: sessionKey,
      child: proxy == null
          ? child
          : MediaProxyScope(config: proxy, child: child),
    );
  }

  @override
  Widget build(BuildContext context) => ViewCollection(
    views: [
      PrimaryWindow(child: _sessionContent(app)),
      _sessionContent(const _SessionHudWindows()),
    ],
  );
}

/// Session-owned windows share the current container, but not its lifetime
/// with the primary native window.
class _SessionHudWindows extends ConsumerWidget {
  const _SessionHudWindows();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final focusCompact = ref.watch(
      focusModeProvider.select((s) => s.compactMode),
    );
    final toolbarOpen = ref.watch(meetingToolbarControllerProvider);
    final soundscapeOpen = ref.watch(soundscapeMiniPlayerControllerProvider);
    // Watched here so the system-wide shortcut is held for the whole session,
    // settings page open or not.
    ref.watch(globalDictationHotkeyProvider);
    final dictationOpen = ref.watch(
      globalDictationControllerProvider.select((s) => s.visible),
    );
    // The shortcut may arrive while the main window is hidden, when frames
    // are off and the rebuild that adds the window would never run.
    ref.listen(
      globalDictationControllerProvider.select((s) => s.visible),
      (_, _) => _requestFrame(),
    );
    // The presenter owns the tray icon for this session and adds the tray
    // panel to these views while it is open.
    return TrayPresenter(
      views: [
        if (focusCompact) const FocusPillWindow(),
        if (toolbarOpen) const MeetingToolbarWindow(),
        if (soundscapeOpen) const SoundscapeMiniPlayerWindow(),
        if (dictationOpen) const GlobalDictationWindow(),
      ],
    );
  }
}

void _requestFrame() {
  final binding = SchedulerBinding.instance;
  if (binding.framesEnabled) {
    binding.ensureVisualUpdate();
  } else {
    binding.scheduleForcedFrame();
  }
}

/// The main application window. Owns the regular window controller and renders
/// [child] into it (wrapped in [SentryWidget] when crash reporting is active).
class PrimaryWindow extends StatefulWidget {
  /// Creates the [PrimaryWindow].
  const PrimaryWindow({required this.child, super.key});

  /// Session content, which can remount without replacing the native window.
  final Widget child;

  @override
  State<PrimaryWindow> createState() => _PrimaryWindowState();
}

class _PrimaryWindowState extends State<PrimaryWindow> {
  // Closing the main window quits the app (and stops the spawned server)
  // rather than leaving a headless engine running with no windows — unless
  // the operator keeps it running in the tray, which hides the window
  // instead. Held here so the app-drawn close button takes the same path.
  static final WindowControllerDelegate _quitOnClose = _PrimaryCloseDelegate();

  final WindowController _controller = WindowController(
    // Shared with the restore path so the size the window is CREATED at and
    // the size it falls back to when there is nothing saved cannot drift
    // apart. Both are clamped to the display before the window is shown (see
    // `styleWindowOnShow`), so a laptop smaller than this never opens a window
    // taller than its screen.
    size: defaultMainWindowSize,
    constraints: BoxConstraints(
      minWidth: mainWindowMinSize.width,
      minHeight: mainWindowMinSize.height,
    ),
    title: primaryWindowTitle,
    delegate: _quitOnClose,
  );

  late final WindowCaptionActions _caption = _ControllerCaptionActions(
    _controller,
    _quitOnClose,
  );

  nativeapi.Window? _resolveNative() => nativeWindowOf(_controller);

  @override
  void initState() {
    super.initState();
    // Before the first show, so a login launch that starts hidden can keep
    // the window from ever appearing (see the will-show hook).
    MainWindowVisibility.instance.attach(_resolveNative);
    _showMainWindowOnCreate(_controller);
  }

  @override
  void dispose() {
    MainWindowVisibility.instance.detach(_resolveNative);
    // Unmounted mid-frame when the app gives way to the server setup window:
    // defer the native destroy past the frame for the same focus reason as
    // `_ServerSetupWindowState.dispose`. Server switches keep this State.
    final controller = _controller;
    WidgetsBinding.instance.addPostFrameCallback((_) => controller.destroy());
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Mute every ticker in the main window while it cannot be seen: frames
    // scheduled into an unpresentable macOS surface accumulate native GPU
    // memory (the idle 60GB leak). A window that is still on screen beside
    // the app the operator moved to keeps animating. The always-on-top HUD
    // windows stay ungated — they are meant to be watched from another app.
    final Widget app = ForegroundTickerGate(
      onScreenWhileInactive: MainWindowOcclusion.instance.visible,
      child: sentryReportingActive
          ? SentryWidget(child: widget.child)
          : widget.child,
    );
    return Window(
      controller: _controller,
      child: primaryWindowDrawsOwnCaption
          ? WindowCaptionScope(actions: _caption, child: app)
          : app,
    );
  }
}

/// [WindowCaptionActions] over the primary window's own controller, which
/// tracks the platform window's state and notifies on every change to it.
class _ControllerCaptionActions implements WindowCaptionActions {
  _ControllerCaptionActions(this._controller, this._delegate);

  final WindowController _controller;
  final WindowControllerDelegate _delegate;

  @override
  bool get isMaximized => _controller.isMaximized;

  @override
  bool get isActive => _controller.isActivated;

  @override
  void minimize() => _controller.setMinimized(true);

  @override
  void toggleMaximize() => _controller.setMaximized(!_controller.isMaximized);

  // A native close button sends the platform's close request, which the
  // controller hands to its delegate; this goes straight to the delegate.
  @override
  void close() => _delegate.onWindowCloseRequested(_controller);

  @override
  void addListener(VoidCallback listener) => _controller.addListener(listener);

  @override
  void removeListener(VoidCallback listener) =>
      _controller.removeListener(listener);
}

/// Shows the pre-connection boot surface only when no server has been saved.
///
/// A configured launch connects silently and mounts [AppWindows] directly;
/// [runServerSetupWindow] remains available if that connection needs recovery.
/// Only a visible boot surface waits for rasterization: waiting on the
/// configured path would deadlock before its first window can be created.
Future<void> runDesktopBootWindow(
  Widget app, {
  required bool isServerConfigured,
}) async {
  if (isServerConfigured) {
    return;
  }
  runServerSetupWindow(app);
  // A headless framework frame can finish without a native view rendering.
  // Force one past stale `hidden` state before native initialization starts.
  final binding = WidgetsBinding.instance;
  binding.scheduleForcedFrame();
  await binding.waitUntilFirstFrameRasterized;
}

/// Renders [app] in the native startup/setup window before [AppWindows].
/// The first boot frame contains no session data; setup can replace its
/// contents while the authenticated server connection is being established.
///
/// Must go through a [Window], exactly like [PrimaryWindow]: the macOS
/// runner is headless (no `MainFlutterWindow`), so a plain `runApp` into the
/// implicit view paints onto a surface that is never presented and the screen
/// never appears. Once the user resolves the setup, the bootstrap runs
/// `runWidget` again with the main [AppWindows] tree, which replaces this
/// window.
void runServerSetupWindow(Widget app) {
  // The operator is now in front of the app: a login launch that was meant to
  // stay in the tray must not keep the main window hidden after they sign in.
  MainWindowVisibility.instance.cancelStartHidden();
  runWidget(ViewCollection(views: [_ServerSetupWindow(app: app)]));
}

/// Shows [error] if bootstrap fails before or during the startup surface.
///
/// Deliberately dependency-light (no Riverpod, theme, l10n or server): the
/// failed dependency may be exactly what a normal app error view would need.
void runBootFailureWindow(Object error, StackTrace stack) {
  runWidget(
    ViewCollection(
      views: [_BootFailureWindow(error: error, stack: stack)],
    ),
  );
}

class _BootFailureWindow extends StatefulWidget {
  const _BootFailureWindow({required this.error, required this.stack});

  final Object error;
  final StackTrace stack;

  @override
  State<_BootFailureWindow> createState() => _BootFailureWindowState();
}

class _BootFailureWindowState extends State<_BootFailureWindow> {
  final WindowController _controller = WindowController(
    size: const Size(620, 420),
    constraints: const BoxConstraints(minWidth: 420, minHeight: 300),
    title: bootFailureWindowTitle,
    delegate: _QuitOnCloseDelegate(),
  );

  @override
  void initState() {
    super.initState();
    _showMainWindowOnCreate(_controller);
  }

  @override
  void dispose() {
    final controller = _controller;
    WidgetsBinding.instance.addPostFrameCallback((_) => controller.destroy());
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Hardcoded colors, matching the `ErrorWidget.builder` fallback in the
    // bootstrap: a failure this early must not depend on the design tokens or
    // the font settings, which are themselves loaded during boot.
    const background = Color(0xFFFCFBF9);
    const danger = Color(0xFFDC2626);
    const muted = Color(0xFF3D3D3D);
    return Window(
      controller: _controller,
      child: WidgetsApp(
        color: background,
        debugShowCheckedModeBanner: false,
        builder: (context, _) => Container(
          color: background,
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Control Center could not start',
                style: TextStyle(
                  color: danger,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  decoration: TextDecoration.none,
                ),
              ),
              const SizedBox(height: 12),
              Expanded(
                child: SingleChildScrollView(
                  child: Text(
                    '${widget.error}\n\n${widget.stack}',
                    style: const TextStyle(
                      color: muted,
                      fontSize: 12,
                      height: 1.4,
                      decoration: TextDecoration.none,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// The single [Window] hosting the pre-app server-setup [app].
class _ServerSetupWindow extends StatefulWidget {
  const _ServerSetupWindow({required this.app});

  final Widget app;

  @override
  State<_ServerSetupWindow> createState() => _ServerSetupWindowState();
}

class _ServerSetupWindowState extends State<_ServerSetupWindow> {
  final WindowController _controller = WindowController(
    size: serverSetupWindowSize,
    constraints: BoxConstraints(
      minWidth: serverSetupWindowMinSize.width,
      minHeight: serverSetupWindowMinSize.height,
    ),
    title: serverSetupWindowTitle,
    // Closing the pre-app setup window (before any main window exists) quits the
    // app rather than orphaning a headless engine with no windows.
    delegate: _QuitOnCloseDelegate(),
  );

  @override
  void initState() {
    super.initState();
    _showMainWindowOnCreate(_controller);
  }

  @override
  void dispose() {
    // This State is unmounted as the root view swaps from the server-setup
    // window to the main app, so `dispose()` runs while the widget tree is
    // locked (inside the build/finalize phase). Destroying the native window
    // synchronously here makes `WindowController.destroy()` schedule
    // focus teardown that trips "applyFocusChangesIfNeeded() should not be
    // called during the build phase". Defer the destroy to after the frame,
    // when the tree is unlocked and focus can be applied safely.
    final controller = _controller;
    WidgetsBinding.instance.addPostFrameCallback((_) => controller.destroy());
    super.dispose();
  }

  @override
  Widget build(BuildContext context) =>
      Window(controller: _controller, child: widget.app);
}
