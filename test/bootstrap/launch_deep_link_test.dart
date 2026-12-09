import 'package:control_center/bootstrap/launch_deep_link.dart';
import 'package:flutter_test/flutter_test.dart';

/// The Windows and Linux runners hand a cold-start `control-center://` URL to
/// Dart as a program argument (`dart_entrypoint_arguments` → `main`). It must
/// reach the first session exactly once: every later session (a server
/// switch re-wires the platform handlers) must not replay it.
void main() {
  tearDown(takeLaunchDeepLink);

  test('the launch URL among the program arguments is handed over once', () {
    captureLaunchDeepLink([
      '--launched-at-login',
      'control-center://pair?d=abc',
      'control-center://later',
    ]);

    expect(takeLaunchDeepLink(), 'control-center://pair?d=abc');
    expect(takeLaunchDeepLink(), isNull);
  });

  test('arguments without a control-center URL leave nothing to take', () {
    captureLaunchDeepLink(['--launched-at-login', 'https://example.com']);

    expect(takeLaunchDeepLink(), isNull);
  });
}
