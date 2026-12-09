/// @docImport 'package:control_center/shared/widgets/foreground_ticker_gate.dart';
library;

import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

/// Whether one of this app's main windows is actually on screen, as macOS
/// reports it per window (`WindowOcclusionBridge` in the runner).
///
/// [ForegroundTickerGate] reads it to tell the two things
/// [AppLifecycleState.inactive] covers apart: the window sitting beside the app
/// the operator moved to (keep animating, it is being watched) and the window
/// buried under it (stop, nothing can be presented). The lifecycle state cannot
/// make that call: it is derived from the whole app's occlusion, and a floating
/// HUD keeps the app "visible" while the main window is covered.
///
/// False until the platform says otherwise, and always false off macOS, so an
/// unanswered or missing native side leaves the gate muting on `inactive`.
class MainWindowOcclusion with WidgetsBindingObserver {
  /// Creates a tracker over a method channel (tests); the app uses [instance].
  MainWindowOcclusion({
    this._channel = const MethodChannel('com.controlcenter/window_occlusion'),
  });

  /// The process-wide tracker the desktop bootstrap installs.
  static final MainWindowOcclusion instance = MainWindowOcclusion();

  final MethodChannel _channel;
  final ValueNotifier<bool> _visible = ValueNotifier<bool>(false);
  bool _installed = false;

  /// Whether a main window is on screen right now.
  ValueListenable<bool> get visible => _visible;

  /// Starts listening to the platform. Idempotent; a no-op off macOS.
  void install() {
    if (_installed || defaultTargetPlatform != TargetPlatform.macOS) {
      return;
    }
    _installed = true;
    _channel.setMethodCallHandler((call) async {
      if (call.method == 'mainWindowVisibleChanged') {
        _visible.value = call.arguments == true;
      }
    });
    WidgetsBinding.instance.addObserver(this);
    unawaited(_refresh());
  }

  /// Stops listening (tests; the app never tears this down).
  @visibleForTesting
  void dispose() {
    if (_installed) {
      _channel.setMethodCallHandler(null);
      WidgetsBinding.instance.removeObserver(this);
      _installed = false;
    }
    _visible.value = false;
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    // Ask again whenever the answer starts to matter. The platform's pushes
    // can miss a window that was still untitled (so not yet recognizably a
    // main window) when its occlusion last changed.
    unawaited(_refresh());
  }

  Future<void> _refresh() async {
    try {
      final visible = await _channel.invokeMethod<bool>('mainWindowVisible');
      if (_installed) {
        _visible.value = visible ?? false;
      }
    } on MissingPluginException {
      // A native build without the bridge (a hot restart does not recompile
      // Swift): stay false, which is the muted behavior.
    } on PlatformException {
      // Same: unknown means not provably on screen.
    }
  }
}
