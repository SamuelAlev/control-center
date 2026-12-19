import 'dart:io';

import 'package:control_center/app/tray/launch_context.dart';
import 'package:control_center/core/storage/native_key_value_backend.dart';
import 'package:control_center/core/utils/app_log.dart';
import 'package:flutter/foundation.dart';
import 'package:nativeapi/nativeapi.dart' as na;

/// Takes the one-instance lock for this build, or reports that another
/// process already runs it.
///
/// macOS only. The Windows and Linux runners already refuse a second process
/// before the engine starts and hand it their deep link (`windows/runner/
/// main.cpp`, `linux/runner/my_application.cc`). macOS had nothing: Launch
/// Services reuses a running app for an ordinary open, but `open -n`, the
/// binary started directly and a second copy of the bundle each start a
/// second app, with a second hosted server on the same data.
///
/// The lock is per build ([appPreferencesScope]), so a debug run and the
/// installed app stay side by side.
class SingleInstance {
  /// A gate over the given lock; [SingleInstance.native] is the real one.
  SingleInstance({
    required this.platform,
    required this.requestLock,
    required this.onSecondLaunch,
    required this.revealMainWindow,
  });

  /// The process's own lock, over nativeapi.
  factory SingleInstance.native({required VoidCallback revealMainWindow}) =>
      SingleInstance(
        platform: defaultTargetPlatform,
        requestLock: (arguments) => na.Application.instance
            .requestSingleInstanceLock(appPreferencesScope, arguments),
        onSecondLaunch: (handle) {
          na.Application.instance.addListener((event) {
            if (event is na.ApplicationSecondInstanceEvent) {
              handle(event.arguments);
            }
          });
        },
        revealMainWindow: revealMainWindow,
      );

  /// The platform this process runs on.
  final TargetPlatform platform;

  /// True when this process now holds the lock. On false the arguments were
  /// handed to the process that does.
  final bool Function(List<String> arguments) requestLock;

  /// Calls back with the arguments of every later launch that was refused.
  final void Function(void Function(List<String> arguments) handle)
  onSecondLaunch;

  /// Brings the running app's main window forward.
  final VoidCallback revealMainWindow;

  /// Whether this process is the one that runs. On false the caller exits:
  /// the running app has been told and brings its window forward.
  bool claim(List<String> arguments) {
    if (platform != TargetPlatform.macOS) {
      return true;
    }
    if (!requestLock(arguments)) {
      return false;
    }
    onSecondLaunch(_secondLaunch);
    return true;
  }

  void _secondLaunch(List<String> arguments) {
    // A login launch that finds the app running is not the person asking for
    // the window (the other runners make the same exception).
    if (arguments.contains(launchedAtLoginArgument)) {
      return;
    }
    AppLog.i('main', 'opened again while running: showing the main window');
    revealMainWindow();
  }
}

/// Ends a process that lost the lock, before it builds anything.
Never exitAsSecondInstance() {
  AppLog.i('main', 'already running: handing over to the running app');
  exit(0);
}
