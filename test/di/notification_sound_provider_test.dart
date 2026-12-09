import 'package:cc_domain/core/domain/notifications/notification_sound.dart';
import 'package:control_center/di/providers.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

/// The notification sound service holds a native libmpv player. Each server
/// switch disposes the session's provider container, so the service must be
/// disposed with it, and a disposed service must never build a new player.
void main() {
  test('disposing the session container retires the sound service', () async {
    final container = ProviderContainer();
    final service = container.read(notificationSoundServiceProvider);
    container.dispose();

    // Every attempt to build a player is logged when it fails (no libmpv in a
    // test), so a disposed service that still tried to play would print here.
    final printed = <String>[];
    final original = debugPrint;
    debugPrint = (message, {wrapWidth}) => printed.add(message ?? '');
    try {
      await service.play(NotificationSound.ping);
    } finally {
      debugPrint = original;
    }

    expect(printed, isEmpty);
  });
}
