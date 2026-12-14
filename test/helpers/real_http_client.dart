import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

/// Lets the calling file's tests talk to a real loopback server.
///
/// The widget test binding replaces every `HttpClient` in the process with one
/// that answers 400, and it stays installed once any widget test has run. Call
/// this first in `main()` so it applies before the file's own `setUp`.
void useRealHttpClient() {
  HttpOverrides? previous;
  setUp(() {
    previous = HttpOverrides.current;
    HttpOverrides.global = null;
  });
  tearDown(() => HttpOverrides.global = previous);
}
