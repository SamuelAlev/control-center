import 'package:control_center/app/single_instance.dart';
import 'package:control_center/app/tray/launch_context.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late List<List<String>> requests;
  late void Function(List<String>)? secondLaunch;
  late int reveals;

  SingleInstance gate(TargetPlatform platform, {bool free = true}) {
    requests = [];
    secondLaunch = null;
    reveals = 0;
    return SingleInstance(
      platform: platform,
      requestLock: (arguments) {
        requests.add(arguments);
        return free;
      },
      onSecondLaunch: (handle) => secondLaunch = handle,
      revealMainWindow: () => reveals++,
    );
  }

  test('the first process on macOS runs and listens for later launches', () {
    final single = gate(TargetPlatform.macOS);

    expect(single.claim(const ['a']), isTrue);
    expect(requests, [
      ['a'],
    ]);
    expect(secondLaunch, isNotNull);
  });

  test('a process that finds the app running does not run', () {
    final single = gate(TargetPlatform.macOS, free: false);

    expect(single.claim(const []), isFalse);
    expect(secondLaunch, isNull);
  });

  test('a refused launch brings the running app\'s window forward', () {
    gate(TargetPlatform.macOS).claim(const []);

    secondLaunch!(const []);

    expect(reveals, 1);
  });

  test('a refused login launch leaves the window where it is', () {
    gate(TargetPlatform.macOS).claim(const []);

    secondLaunch!(const [launchedAtLoginArgument]);

    expect(reveals, 0);
  });

  test('Windows and Linux leave it to their runners', () {
    for (final platform in [TargetPlatform.windows, TargetPlatform.linux]) {
      final single = gate(platform, free: false);

      expect(single.claim(const []), isTrue);
      expect(requests, isEmpty);
      expect(secondLaunch, isNull);
    }
  });
}
