// Uses Flutter's experimental windowing API (unlocked via the `windowing`
// feature flag). Confined to the window wrapper; the UI below is ordinary.
// ignore_for_file: invalid_use_of_internal_member, implementation_imports

import 'dart:async';

import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/app/native_window_handle.dart';
import 'package:control_center/app/window_chrome.dart';
import 'package:control_center/core/providers/locale_provider.dart';
import 'package:control_center/core/theme/cc_strings_l10n.dart';
import 'package:control_center/core/theme/font_settings.dart';
import 'package:control_center/core/utils/app_log.dart';
import 'package:control_center/features/desktop_app/presentation/dictation/global_dictation_bar.dart';
import 'package:control_center/l10n/app_locales.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/l10n/localizations_loader.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/src/widgets/_window.dart' show Window, WindowController;
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// The floating window of a "dictate anywhere" session: a sibling window in
/// the main isolate, shown by `AppWindows` while the session's controller
/// says so. Like the other floating bars it never takes the keyboard, which
/// is what leaves the caret in the app the words are meant for.
class GlobalDictationWindow extends ConsumerStatefulWidget {
  /// Creates the [GlobalDictationWindow].
  const GlobalDictationWindow({super.key});

  @override
  ConsumerState<GlobalDictationWindow> createState() =>
      _GlobalDictationWindowState();
}

class _GlobalDictationWindowState extends ConsumerState<GlobalDictationWindow> {
  final WindowController _controller = WindowController(
    size: globalDictationSize,
    constraints: BoxConstraints.tight(globalDictationSize),
    title: globalDictationWindowTitle,
  );

  /// Keeps the bar painting while the app has no other window on screen.
  Timer? _frames;

  @override
  void initState() {
    super.initState();
    // Now, not on the first frame: the shortcut also arrives while the main
    // window is hidden or covered, when frames are off and a first frame may
    // never come. Never focused: the caret belongs to the app in front.
    showNativeWindowNow(_controller, focus: false);
    _logWindow('shown');
    WidgetsBinding.instance.addPostFrameCallback((_) => _logWindow('painted'));
    // With frames off nothing asks for the next one, and the clock and the
    // waveform would stand still on the first.
    _frames = Timer.periodic(const Duration(milliseconds: 33), (_) {
      final binding = SchedulerBinding.instance;
      if (!binding.framesEnabled) {
        binding.scheduleForcedFrame();
      }
    });
  }

  /// Where the native window stands, for a bar that fails to appear.
  void _logWindow(String moment) {
    final window = nativeWindowOf(_controller);
    if (window == null) {
      AppLog.w('GlobalDictation', 'window $moment: no native window');
      return;
    }
    try {
      final bounds = window.bounds;
      AppLog.i(
        'GlobalDictation',
        'window $moment: visible=${window.isVisible} '
            'at ${bounds.x.round()},${bounds.y.round()} '
            '${bounds.width.round()}x${bounds.height.round()} '
            'frames=${SchedulerBinding.instance.framesEnabled}',
      );
    } on Object catch (error) {
      AppLog.w('GlobalDictation', 'window $moment: $error');
    } finally {
      window.dispose();
    }
  }

  @override
  void dispose() {
    _frames?.cancel();
    WidgetsBinding.instance.addPostFrameCallback((_) => _controller.destroy());
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final locale = ref.watch(localeProvider);
    final fontFamily = ref.watch(
      fontSettingsProvider.select((f) => f.appFontSelection.family),
    );
    return Window(
      controller: _controller,
      child: WidgetsApp(
        debugShowCheckedModeBanner: false,
        color: const Color(0xFF000000),
        title: globalDictationWindowTitle,
        locale: locale,
        supportedLocales: kSupportedAppLocales,
        localeResolutionCallback: resolveAppLocale,
        localizationsDelegates: appLocalizationsDelegates,
        pageRouteBuilder: <T>(settings, builder) => PageRouteBuilder<T>(
          settings: settings,
          pageBuilder: (context, _, _) => builder(context),
        ),
        // This sibling window must ignore the engine's shared platform route
        // (the main window's deep link), so always render the bar.
        onGenerateInitialRoutes: (_) => [
          PageRouteBuilder<void>(
            settings: const RouteSettings(name: '/'),
            pageBuilder: (context, _, _) => const GlobalDictationBar(),
          ),
        ],
        onGenerateRoute: (settings) => PageRouteBuilder<void>(
          settings: settings,
          pageBuilder: (context, _, _) => const GlobalDictationBar(),
        ),
        // The bar floats over arbitrary desktop content and commits to the
        // dark surface, whatever the app's own theme is.
        builder: (context, child) => CcTheme(
          data: CcThemeData.dark(
            fontFamily: fontFamily,
            strings: ccStringsFor(AppLocalizations.of(context)),
          ),
          child: child ?? const SizedBox.shrink(),
        ),
      ),
    );
  }
}
