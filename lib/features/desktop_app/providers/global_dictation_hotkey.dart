import 'dart:async';

import 'package:control_center/core/desktop/system_dictation_host.dart';
import 'package:control_center/core/providers/locale_provider.dart';
import 'package:control_center/core/providers/storage_providers.dart';
import 'package:control_center/core/providers/system_dictation_host_provider.dart';
import 'package:control_center/core/utils/app_log.dart';
import 'package:control_center/features/desktop_app/providers/global_dictation_controller.dart';
import 'package:control_center/l10n/app_locales.dart';
import 'package:control_center/l10n/localizations_loader.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// The system-wide dictation shortcut, in [SystemHotkey.encode] form.
/// Device-local like every desktop preference: a shortcut free on one
/// machine may be taken on another. Absent until the person records one.
const String globalDictationHotkeyKey = 'global_dictation_hotkey';

/// Whether the shortcut is being held for the app.
enum GlobalDictationHotkeyStatus {
  /// No shortcut recorded.
  off,

  /// Asked for; the system (or, on a Wayland desktop, the person in the
  /// desktop's own dialog) has not answered yet.
  pending,

  /// Held: pressing it anywhere starts or ends a dictation.
  active,

  /// The system refused it: another app, or the system, holds it.
  taken,

  /// This platform or build cannot hold a system-wide shortcut.
  unsupported,
}

/// The recorded shortcut and whether the system is holding it.
@immutable
class GlobalDictationHotkeyState {
  /// Creates a [GlobalDictationHotkeyState].
  const GlobalDictationHotkeyState({required this.status, this.hotkey});

  /// The recorded shortcut, held or not.
  final SystemHotkey? hotkey;

  /// Whether the system holds it.
  final GlobalDictationHotkeyStatus status;

  @override
  bool operator ==(Object other) =>
      other is GlobalDictationHotkeyState &&
      other.hotkey == hotkey &&
      other.status == status;

  @override
  int get hashCode => Object.hash(hotkey, status);
}

/// Holds the recorded shortcut for as long as the session lives. Watched by
/// the session's floating-window host, so it is registered whether or not a
/// settings page is open, and while the main window is hidden.
final globalDictationHotkeyProvider =
    NotifierProvider<GlobalDictationHotkeyNotifier, GlobalDictationHotkeyState>(
      GlobalDictationHotkeyNotifier.new,
    );

/// Notifier for [globalDictationHotkeyProvider].
class GlobalDictationHotkeyNotifier
    extends Notifier<GlobalDictationHotkeyState> {
  /// A held key repeats, and an X11 grab delivers every repeat as a press:
  /// without this a long press would start a dictation and end it at once.
  static const Duration _repeatGuard = Duration(milliseconds: 350);

  SystemHotkeyRegistration? _registration;
  final Stopwatch _sincePress = Stopwatch();

  void _onPressed() {
    if (_sincePress.isRunning && _sincePress.elapsed < _repeatGuard) {
      _sincePress
        ..reset()
        ..start();
      return;
    }
    _sincePress
      ..reset()
      ..start();
    AppLog.i('GlobalDictation', 'hotkey press taken');
    ref.read(globalDictationControllerProvider.notifier).toggle();
  }

  @override
  GlobalDictationHotkeyState build() {
    ref.onDispose(_release);
    final stored = ref
        .watch(appPreferencesProvider)
        .getString(globalDictationHotkeyKey);
    return _hold(SystemHotkey.decode(stored));
  }

  void _release() {
    _registration?.dispose();
    _registration = null;
  }

  GlobalDictationHotkeyState _hold(SystemHotkey? hotkey) {
    _release();
    final host = ref.read(systemDictationHostProvider);
    if (!host.hotkeysSupported) {
      AppLog.i('GlobalDictation', 'no system-wide hotkeys on this host');
      return GlobalDictationHotkeyState(
        hotkey: hotkey,
        status: GlobalDictationHotkeyStatus.unsupported,
      );
    }
    if (hotkey == null) {
      return const GlobalDictationHotkeyState(
        status: GlobalDictationHotkeyStatus.off,
      );
    }
    final registration = host.register(
      hotkey,
      _onPressed,
      description: AppLocalizationsLoader.lookupLoaded(
        remapTranslationLocale(
          ref.read(localeProvider) ?? PlatformDispatcher.instance.locale,
        ),
      ).desktopSectionDictation,
    );
    _registration = registration;
    AppLog.i('GlobalDictation', 'asking for hotkey ${hotkey.accelerator}');
    unawaited(
      registration.held.then((held) {
        if (!identical(_registration, registration)) {
          return;
        }
        AppLog.i(
          'GlobalDictation',
          'hotkey ${hotkey.accelerator} ${held ? 'active' : 'refused'}',
        );
        state = GlobalDictationHotkeyState(
          hotkey: hotkey,
          status: held
              ? GlobalDictationHotkeyStatus.active
              : GlobalDictationHotkeyStatus.taken,
        );
      }),
    );
    return GlobalDictationHotkeyState(
      hotkey: hotkey,
      status: GlobalDictationHotkeyStatus.pending,
    );
  }

  /// Records [hotkey] (null removes it) and holds it at once. A shortcut the
  /// system refuses is still stored, so the page can say which one failed.
  Future<void> set(SystemHotkey? hotkey) async {
    final prefs = ref.read(appPreferencesProvider);
    if (hotkey == null) {
      await prefs.remove(globalDictationHotkeyKey);
    } else {
      await prefs.setString(globalDictationHotkeyKey, hotkey.encode());
    }
    state = _hold(hotkey);
  }
}
