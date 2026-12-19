import 'dart:developer' as developer;

import 'package:control_center/core/constants/app_log_level.dart';
import 'package:flutter/foundation.dart';

/// Static, app-wide logger.
/// Level is set once at startup from the persisted `AppLogPreferences` (passed into [init]
/// by the composition root) and can be changed at runtime via [init].
/// Web-safe: this logger holds only an in-memory level and depends on no storage/native
/// code, so the shared domain services that log through it compile in the web build.
/// The desktop loads the persisted level and calls [init]; the web build keeps the default.
class AppLog {
  AppLog._();

  static AppLogLevel _level = kDebugMode ? AppLogLevel.debug : AppLogLevel.none;

  /// Current effective log level.
  static AppLogLevel get level => _level;

  /// A second destination for every emitted line, or null. The desktop's
  /// debug build points it at a file, so a line can be read without the
  /// terminal `flutter run` was started from.
  static void Function(String line)? mirror;

  /// Re-initialise the effective log level. Called once at app startup
  /// from the Riverpod provider and again whenever the user changes it
  /// in General Settings.
  static void init(AppLogLevel level) {
    _level = level;
  }

  /// Returns `true` when [messageLevel] is loud enough to be emitted. The
  /// [mirror] takes everything down to debug whatever the chosen level: the
  /// level is a saved preference that starts at none, and a file nobody
  /// asked to fill would otherwise stay empty exactly when it is needed.
  static bool _shouldLog(AppLogLevel messageLevel) {
    if (mirror != null && messageLevel.index <= AppLogLevel.debug.index) {
      return true;
    }
    return _toConsole(messageLevel);
  }

  static bool _toConsole(AppLogLevel messageLevel) {
    if (_level == AppLogLevel.none) {
      return false;
    }
    return messageLevel.index <= _level.index;
  }

  /// Log an error with an optional exception and stack trace.
  static void e(String tag, String message, [Object? error, StackTrace? st]) {
    if (!_shouldLog(AppLogLevel.error)) {
      return;
    }
    _emit(AppLogLevel.error, 'E', tag, message, error: error, stackTrace: st);
  }

  /// Log a warning.
  static void w(String tag, String message) {
    if (!_shouldLog(AppLogLevel.warning)) {
      return;
    }
    _emit(AppLogLevel.warning, 'W', tag, message);
  }

  /// Log general information.
  static void i(String tag, String message) {
    if (!_shouldLog(AppLogLevel.info)) {
      return;
    }
    _emit(AppLogLevel.info, 'I', tag, message);
  }

  /// Log debug details.
  static void d(String tag, String message) {
    if (!_shouldLog(AppLogLevel.debug)) {
      return;
    }
    _emit(AppLogLevel.debug, 'D', tag, message);
  }

  /// Log verbose / noisy diagnostics.
  static void v(String tag, String message) {
    if (!_shouldLog(AppLogLevel.verbose)) {
      return;
    }
    _emit(AppLogLevel.verbose, 'V', tag, message);
  }

  static void _emit(
    AppLogLevel level,
    String severity,
    String tag,
    String message, {
    Object? error,
    StackTrace? stackTrace,
  }) {
    final buffer = StringBuffer();
    buffer.write('[$severity]');
    buffer.write('[$tag] ');
    buffer.write(message);
    if (error != null) {
      buffer.write(' | $error');
    }
    if (stackTrace != null) {
      buffer.write('\n$stackTrace');
    }

    final line = buffer.toString();
    mirror?.call(line);
    if (!_toConsole(level)) {
      return;
    }

    // Structured sink: shows up in the DevTools "Logging" view.
    developer.log(line, name: tag, error: error, stackTrace: stackTrace);

    // Console sink: developer.log does NOT print to the `flutter run` /
    // terminal stdout, so mirror to debugPrint when a level is active. This is
    // already gated by the per-method _shouldLog check that calls _emit.
    debugPrint(line);
  }
}
