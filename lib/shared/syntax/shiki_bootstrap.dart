// Configure highlighting before use; compile common grammars only after a
// frame has painted, one at a time, from short timers between frames.

import 'dart:async';

import 'package:control_center/shared/syntax/shiki_engine.dart';
import 'package:control_center/shared/syntax/shiki_tokenizers.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/scheduler.dart';
import 'package:shiki_flutter/engine.dart';

bool _warmUpScheduled = false;

const List<String> _kWarmLanguages = [
  'dart',
  'javascript',
  'typescript',
  'json',
  'yaml',
  'shellscript',
];

/// Delay before each grammar compile, and before re-checking a busy scheduler.
const Duration shikiWarmUpGap = Duration(milliseconds: 50);

/// Longest one grammar waits for a quiet scheduler before compiling anyway.
///
/// Some screens never go quiet (the setup screen's shader background ticks for
/// as long as it is shown), and a warm-up that waited for them would never
/// run.
const Duration shikiWarmUpPatience = Duration(seconds: 2);

/// Configures shiki and schedules a warm-up that compiles each common grammar
/// on the UI isolate (see [CcShikiTokenizer.compile]).
/// Repeated bootstrap calls do not queue another warm-up. On-demand tokenizer
/// initialization remains authoritative if code appears before its grammar is
/// warmed.
void initializeShikiHighlighting() {
  ShikiHighlighter.config = ShikiHighlighter.config.copyWith(
    // The platform's engine for both slots; shiki reads only the one that
    // matches the platform it runs on.
    ioEngine: ccShikiEngine,
    webEngine: ccShikiEngine,
    // Web: use the prebuilt tokenize Web Worker (web/shiki_tokenize_worker.js,
    // installed by tool/gen_workers.sh). Falls back to inline transparently
    // when the asset is missing or CSP-blocked.
    asyncWeb: true,
  );
  if (_warmUpScheduled) {
    return;
  }
  _warmUpScheduled = true;
  SchedulerBinding.instance.addPostFrameCallback((_) {
    unawaited(
      warmShikiLanguages(
        _kWarmLanguages,
        compile: CcShikiTokenizer.instance.compile,
      ),
    );
  });
}

/// Compiles [languages] one at a time, each from a timer of [shikiWarmUpGap]
/// and preferably while the scheduler is quiet (no frame scheduled or in
/// progress, no animation ticking); a scheduler that stays busy for
/// [shikiWarmUpPatience] no longer holds a grammar back.
///
/// Not [SchedulerBinding.scheduleTask]: an idle-priority task queued while an
/// animation runs makes the scheduler re-arm a zero-delay timer on every
/// event-loop turn until the animation ends. Linux runs the UI isolate on the
/// GTK thread, where that loop outranks GTK's redraw: on the setup screen,
/// whose background never stops animating, the window was never painted and
/// the app started with no visible UI.
@visibleForTesting
Future<void> warmShikiLanguages(
  Iterable<String> languages, {
  required bool Function(String language) compile,
  SchedulerBinding? binding,
}) async {
  final scheduler = binding ?? SchedulerBinding.instance;
  for (final language in languages) {
    var waited = Duration.zero;
    do {
      await Future<void>.delayed(shikiWarmUpGap);
      waited += shikiWarmUpGap;
    } while (waited < shikiWarmUpPatience && _isBusy(scheduler));
    try {
      compile(language);
    } on Object catch (error, stack) {
      FlutterError.reportError(
        FlutterErrorDetails(
          exception: error,
          stack: stack,
          library: 'syntax highlighting',
          context: ErrorDescription('while warming the $language grammar'),
        ),
      );
    }
  }
}

bool _isBusy(SchedulerBinding scheduler) =>
    scheduler.transientCallbackCount > 0 ||
    scheduler.hasScheduledFrame ||
    scheduler.schedulerPhase != SchedulerPhase.idle;
