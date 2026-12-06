import 'dart:async';

import 'package:control_center/shared/syntax/shiki_bootstrap.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('compiles each grammar from its own timer when idle', (
    tester,
  ) async {
    final compiled = <String>[];
    unawaited(
      warmShikiLanguages(
        const ['dart', 'json'],
        compile: (language) {
          compiled.add(language);
          return true;
        },
      ),
    );

    expect(compiled, isEmpty);
    await tester.pump(shikiWarmUpGap);
    expect(compiled, ['dart']);
    await tester.pump(shikiWarmUpGap);
    expect(compiled, ['dart', 'json']);
  });

  testWidgets(
    'a never-ending animation delays the warm-up without spinning or '
    'starving it',
    (tester) async {
      // The setup screen's shader background: a ticker that never stops.
      final ticker = Ticker((_) {})..start();
      addTearDown(ticker.dispose);
      final compiled = <String>[];
      unawaited(
        warmShikiLanguages(
          const ['dart', 'json'],
          compile: (language) {
            compiled.add(language);
            return true;
          },
        ),
      );

      // Regression: an idle `scheduleTask` here re-armed a zero-delay timer
      // forever, so this pump never returned (and the Linux window never
      // painted).
      await tester.pump(shikiWarmUpGap);
      expect(compiled, isEmpty);

      await tester.pump(shikiWarmUpPatience);
      expect(compiled, ['dart']);
      await tester.pump(shikiWarmUpPatience);
      expect(compiled, ['dart', 'json']);
    },
  );

  testWidgets('a grammar that fails to compile does not stop the rest', (
    tester,
  ) async {
    final compiled = <String>[];
    unawaited(
      warmShikiLanguages(
        const ['dart', 'json'],
        compile: (language) {
          if (language == 'dart') {
            throw StateError('broken grammar');
          }
          compiled.add(language);
          return true;
        },
      ),
    );

    await tester.pump(shikiWarmUpGap);
    expect(tester.takeException(), isStateError);
    await tester.pump(shikiWarmUpGap);
    expect(compiled, ['json']);
  });
}
