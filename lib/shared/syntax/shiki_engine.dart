// The regex engine every shiki highlighter in the app is built with.
//
// - Native (io): the Oniguruma C library through dart:ffi. A compiled grammar
//   is a compact native structure, freed when its scanner is collected.
// - Web: shiki's embedded engine, the one its prebuilt tokenize worker runs.
//
// Pass [ccShikiEngine] to every `ShikiHighlighter(...)`: a worker isolate has
// its own `ShikiHighlighter.config`, so a highlighter built there without an
// explicit engine would fall back to the pure-Dart one.
//
// FLUTTER-FREE ON PURPOSE (compiled into the PR-diff worker).

export 'shiki_engine_io.dart'
    if (dart.library.js_interop) 'shiki_engine_web.dart';
