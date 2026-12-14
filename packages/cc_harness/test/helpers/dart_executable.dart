import 'dart:io';

/// The `dart` binary, for tests that run a Dart script in a child process.
///
/// `Platform.resolvedExecutable` is `flutter_tester` when the suite is started
/// with `flutter test`. Handed a script, that binary loads it as a test, never
/// exits, and outlives the test that started it.
final String dartExecutable = _resolve();

String _resolve() {
  final running = Platform.resolvedExecutable;
  final name = running.split(Platform.pathSeparator).last;
  if (name == 'dart' || name == 'dart.exe') {
    return running;
  }
  final flutterRoot = Platform.environment['FLUTTER_ROOT'];
  if (flutterRoot != null) {
    final bundled = File(
      [
        flutterRoot,
        'bin',
        'cache',
        'dart-sdk',
        'bin',
        Platform.isWindows ? 'dart.exe' : 'dart',
      ].join(Platform.pathSeparator),
    );
    if (bundled.existsSync()) {
      return bundled.path;
    }
  }
  throw StateError(
    'No dart binary found: $running is not one and FLUTTER_ROOT is not set. '
    'Run this suite with `dart test`.',
  );
}
