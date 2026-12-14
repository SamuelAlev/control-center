/// The system's "Swipe between pages" trackpad setting.
///
/// macOS lets people turn the two-finger page swipe off (System Settings →
/// Trackpad → More Gestures); the app's own swipe follows it. The runner
/// answers on the app channel (`swipeBetweenPagesEnabled` in
/// macos/Runner/AppDelegate.swift). Other desktops have no such setting and
/// always allow the swipe.
///
/// The answer is cached because a gesture is decided synchronously:
/// [refreshSwipeBetweenPagesSetting] runs when the page mounts and at the
/// start of every trackpad gesture, so a change made while the app runs
/// applies from the swipe after it.
library;

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

const MethodChannel _channel = MethodChannel('com.controlcenter/app');

bool _allowed = true;

/// Whether the system lets a two-finger scroll swipe between pages, as of the
/// last [refreshSwipeBetweenPagesSetting].
bool systemAllowsSwipeBetweenPages() => _allowed;

/// Asks the system again. A runner that does not answer allows the swipe.
Future<void> refreshSwipeBetweenPagesSetting() async {
  if (kIsWeb || defaultTargetPlatform != TargetPlatform.macOS) {
    return;
  }
  try {
    _allowed =
        await _channel.invokeMethod<bool>('swipeBetweenPagesEnabled') ?? true;
  } on MissingPluginException {
    _allowed = true;
  } on PlatformException {
    _allowed = true;
  }
}
