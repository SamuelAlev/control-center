import 'package:control_center/core/constants/app_constants.dart';
import 'package:control_center/core/storage/native_key_value_backend.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:nativeapi_flutter/nativeapi_flutter.dart' show Preferences;
import 'package:sentry_flutter/sentry_flutter.dart';

/// Sentry DSN for use-ctrl/control-center-app.
const String _sentryDsn =
    'https://b0c35d16e275dc80c9bb05052f1dda03@o4512268058165248.ingest.de.sentry.io/4512268061507664';

/// Whether crash reporting is active this run (release build + user opted in).
///
/// The native multi-window root is a `ViewCollection`, which has no single
/// [View] ancestor for [SentryWidget] to instrument — so the widget wrapping
/// moved down into `PrimaryWindow`, which reads this flag to decide whether to
/// wrap its content. `SentryFlutter.init` (zone + error handlers) still runs
/// app-wide regardless.
bool sentryReportingActive = false;

/// Initializes Sentry crash/performance reporting and runs the multi-window
/// [root] via `runWidget`.
///
/// Sentry is only wired up for production (release) builds *and* only when the
/// user has not opted out. Debug and profile builds skip initialization
/// entirely (so local development and profiling never report) and so does a
/// release build where the user disabled diagnostics in onboarding or
/// Settings → Privacy ([errorReportingEnabledKey]). In any skipped case the app
/// is run directly, with no Sentry instrumentation.
Future<void> runAppWithSentry(Widget Function() root) async {
  sentryReportingActive = kReleaseMode && _errorReportingEnabled();
  if (!sentryReportingActive) {
    runWidget(root());
    return;
  }

  await SentryFlutter.init((options) {
    options.dsn = _sentryDsn;
    // Adds request headers and IP for users, for more info visit:
    // https://docs.sentry.io/platforms/dart/guides/flutter/data-management/data-collected/
    options.sendDefaultPii = true;
    // Sample performance diagnostics without sampling away crash reports.
    options.tracesSampleRate = 0.1;
    // APFS atomic session writes (`SentryFileManager.storeCurrentSession`) and
    // macOS `cfprefsd` KVO lock contention can transiently stall past mobile's
    // 2s default without representing a real UI hang.
    options.appHangTimeoutInterval = const Duration(seconds: 5);
    options.replay.sessionSampleRate = 0.01;
    options.replay.onErrorSampleRate = 0.1;
    // Error replay still buffers before an error; lower sampling alone does
    // not eliminate that capture cost. Low quality reduces capture/encode work.
    options.replay.quality = SentryReplayQuality.low;
  }, appRunner: () => runWidget(root()));
}

/// Reads the user's error-reporting opt-out from app preferences.
///
/// Defaults to `true` (enabled) when the preference is unset or unreadable, so
/// a transient storage failure never silently disables crash reporting. Only an
/// explicit `false` (the bool encoding the storage facade writes) disables it.
bool _errorReportingEnabled() {
  // Same scoped suite as [NativeKeyValueBackend] — this runs before the
  // provider container exists, so it dials the store directly.
  final prefs = Preferences.createWithScope(appPreferencesScope);
  if (prefs == null) {
    return true;
  }
  try {
    return prefs.get(errorReportingEnabledKey, 'true') != 'false';
  } on Object catch (_) {
    return true;
  } finally {
    prefs.dispose();
  }
}
