/// The `control-center://` URL the app was launched with.
///
/// The Windows and Linux runners hand a cold-start URL to Dart as a program
/// argument (`dart_entrypoint_arguments` → `main(arguments)`); macOS delivers
/// it over the app channel instead. The bootstrap captures it once and the
/// first session takes it: a later session (every server switch re-wires the
/// platform handlers) finds nothing, so an OAuth or pairing link is never
/// replayed.
library;

String? _pending;

/// Records the first `control-center://` URL among the program [arguments].
void captureLaunchDeepLink(List<String> arguments) {
  _pending = null;
  for (final argument in arguments) {
    if (argument.startsWith('control-center://')) {
      _pending = argument;
      return;
    }
  }
}

/// The launch URL, handed over once; null when there was none or it was
/// already taken.
String? takeLaunchDeepLink() {
  final url = _pending;
  _pending = null;
  return url;
}
