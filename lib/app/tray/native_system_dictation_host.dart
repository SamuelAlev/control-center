import 'dart:async';
import 'dart:io';

import 'package:control_center/core/desktop/system_dictation_host.dart';
import 'package:control_center/core/utils/app_log.dart';
import 'package:flutter/services.dart';
import 'package:nativeapi/nativeapi.dart' as na;

/// The [SystemDictationHost] of the desktop app.
///
/// The key combination is held through nativeapi's shortcut manager (Carbon
/// hot keys on macOS, `RegisterHotKey` on Windows, an X11 grab or the
/// GlobalShortcuts portal on Linux). Presses are read from its event stream,
/// never from a per-shortcut callback: Windows and Linux raise them on a
/// thread of their own, where an isolate-local callback aborts the process.
///
/// Registration is always the asynchronous kind: under the Wayland portal
/// the desktop asks the person first, and the same call answers at once
/// everywhere else.
///
/// The paste keystroke is the runner's, on the app channel: `CGEvent` on
/// macOS (which needs the Accessibility permission), `SendInput` on Windows,
/// XTEST on X11. A Wayland compositor lets no app type into another, so
/// there the runner uses `wtype` or `ydotool` when the person has one, and
/// the text is only copied otherwise.
class NativeSystemDictationHost implements SystemDictationHost {
  NativeSystemDictationHost._();

  /// The process's host.
  static final NativeSystemDictationHost instance =
      NativeSystemDictationHost._();

  static const MethodChannel _channel = MethodChannel('com.controlcenter/app');

  /// How long the pasted text stays on the clipboard before the earlier
  /// content returns: long enough for the app in front to have read it.
  static const Duration _clipboardHold = Duration(milliseconds: 700);

  static const String _keyPrefix = 'dictate-anywhere-';

  final Map<int, _Registration> _registrations = {};
  int _nextKey = 0;
  bool _listening = false;
  bool? _hotkeysSupported;

  @override
  bool get hotkeysSupported => _hotkeysSupported ??= _probeHotkeys();

  // Asked once: under Wayland the answer is a D-Bus round trip.
  bool _probeHotkeys() {
    try {
      return na.ShortcutManager.instance.isSupported();
    } on Object catch (error) {
      AppLog.w('SystemDictation', 'hotkey support probe failed: $error');
      return false;
    }
  }

  void _ensureListening() {
    if (_listening) {
      return;
    }
    _listening = true;
    const manager = na.ShortcutManager.instance;
    // The native layer outlives this isolate: after a hot restart it still
    // holds the last isolate's combination, under ids nothing here knows.
    // Asking for the same keys again would be refused as already taken, and
    // their presses would arrive for a registration that no longer exists.
    // Nothing else in the app registers a hotkey, so whatever is there is ours.
    final pending = manager.cancelPendingRegistrations(_keyPrefix);
    final stale = manager.unregisterAll();
    if (pending + stale > 0) {
      AppLog.i(
        'SystemDictation',
        'released ${pending + stale} hotkey(s) left by an earlier isolate',
      );
    }
    manager.addListener((event) {
      final registration = _registrations[event.shortcutId];
      if (registration == null) {
        // A press that lands here is a combination the system still holds
        // for a registration this isolate gave up or never made.
        AppLog.w(
          'SystemDictation',
          '${event.runtimeType} for a hotkey nobody listens to '
              '(${event.shortcutId}, ${event.accelerator})',
        );
        return;
      }
      switch (event) {
        case na.ShortcutActivatedEvent():
          AppLog.i('SystemDictation', 'hotkey ${event.accelerator} pressed');
          registration.onPressed();
        case na.ShortcutRegisteredEvent():
          AppLog.i('SystemDictation', 'hotkey ${event.accelerator} held');
          registration.answer(held: true);
        case na.ShortcutRegistrationFailedEvent():
          AppLog.w(
            'SystemDictation',
            'hotkey ${event.accelerator} refused by the system',
          );
          _registrations.remove(event.shortcutId);
          registration.answer(held: false);
        case na.ShortcutUnregisteredEvent() || na.ShortcutReleasedEvent():
          break;
      }
    });
  }

  @override
  SystemHotkeyRegistration register(
    SystemHotkey hotkey,
    VoidCallback onPressed, {
    required String description,
  }) {
    final registration = _Registration(onPressed);
    try {
      _ensureListening();
      final id = na.ShortcutManager.instance.requestRegistration(
        na.ShortcutOptions(
          accelerator: hotkey.accelerator,
          description: description,
          scope: na.ShortcutScope.global,
          enabled: true,
        ),
        '$_keyPrefix${_nextKey++}',
      );
      if (id == 0) {
        AppLog.w(
          'SystemDictation',
          'hotkey ${hotkey.accelerator} refused: taken or not a valid key',
        );
        registration.answer(held: false);
        return registration;
      }
      _registrations[id] = registration;
      registration.release = () {
        _registrations.remove(id);
        // Only a desktop that asks the person first leaves a request open.
        // Everywhere else the keys are held by the time the request returns,
        // before the event that says so: cancelling then finds nothing, and
        // the keys would stay held with nobody listening.
        const manager = na.ShortcutManager.instance;
        if (!manager.cancelRegistration(id)) {
          manager.unregisterWithId(id);
        }
      };
    } on Object catch (error) {
      AppLog.w('SystemDictation', 'hotkey registration failed: $error');
      registration.answer(held: false);
    }
    return registration;
  }

  @override
  Future<SystemPasteAccess> pasteAccess() async {
    if (Platform.isWindows) {
      return SystemPasteAccess.granted;
    }
    try {
      final able = await _channel.invokeMethod<bool>('pasteAccess') ?? false;
      if (able) {
        return SystemPasteAccess.granted;
      }
      // macOS waits on a permission; Linux on a helper that is not there.
      return Platform.isMacOS
          ? SystemPasteAccess.needsPermission
          : SystemPasteAccess.unsupported;
    } on Object {
      return SystemPasteAccess.unsupported;
    }
  }

  @override
  Future<void> requestPasteAccess() async {
    if (!Platform.isMacOS) {
      return;
    }
    try {
      await _channel.invokeMethod<void>('requestPasteAccess');
    } on Object catch (error) {
      AppLog.w('SystemDictation', 'paste permission request failed: $error');
    }
  }

  @override
  Future<SystemPasteOutcome> paste(String text) async {
    if (Platform.isMacOS) {
      // The runner does the whole exchange: only it can put back clipboard
      // content that is not plain text (an image, a file).
      try {
        final pasted = await _channel.invokeMethod<bool>('pasteText', {
          'text': text,
          'restoreAfterMs': _clipboardHold.inMilliseconds,
        });
        return (pasted ?? false)
            ? SystemPasteOutcome.pasted
            : SystemPasteOutcome.copied;
      } on Object catch (error) {
        AppLog.w('SystemDictation', 'paste failed: $error');
        await Clipboard.setData(ClipboardData(text: text));
        return SystemPasteOutcome.copied;
      }
    }
    // The text stays on the clipboard here. Windows drops keys sent to an
    // elevated window, and a Wayland helper can succeed with no window
    // listening; neither says so, and the clipboard is then the only copy.
    await Clipboard.setData(ClipboardData(text: text));
    try {
      final sent = await _channel.invokeMethod<bool>('sendPaste') ?? false;
      return sent ? SystemPasteOutcome.pasted : SystemPasteOutcome.copied;
    } on Object catch (error) {
      AppLog.w('SystemDictation', 'paste keystroke failed: $error');
      return SystemPasteOutcome.copied;
    }
  }
}

class _Registration implements SystemHotkeyRegistration {
  _Registration(this.onPressed);

  final VoidCallback onPressed;
  final Completer<bool> _held = Completer<bool>();

  /// Gives the combination back.
  VoidCallback? release;

  void answer({required bool held}) {
    if (!_held.isCompleted) {
      _held.complete(held);
    }
  }

  @override
  Future<bool> get held => _held.future;

  @override
  void dispose() {
    answer(held: false);
    final release = this.release;
    this.release = null;
    release?.call();
  }
}
