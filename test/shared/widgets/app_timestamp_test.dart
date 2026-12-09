import 'package:control_center/shared/widgets/app_timestamp.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../helpers/test_wrap.dart';

void main() {
  group('AppTimestamp', () {
    testWidgets('renders the relative label as its display', (tester) async {
      final ago = DateTime.now().subtract(const Duration(minutes: 3));
      await tester.pumpWidget(testWrap(AppTimestamp.relative(ago)));

      expect(find.text('3 minutes ago'), findsOneWidget);
    });

    testWidgets('wraps a custom child', (tester) async {
      final dt = DateTime(2026, 7, 17, 19, 40, 5);
      await tester.pumpWidget(
        testWrap(AppTimestamp(dateTime: dt, child: const Text('custom'))),
      );

      expect(find.text('custom'), findsOneWidget);
    });

    testWidgets('exposes the absolute time to screen readers', (tester) async {
      final dt = DateTime(2026, 7, 17, 19, 40, 5);
      await tester.pumpWidget(
        testWrap(AppTimestamp(dateTime: dt, child: const Text('1m ago'))),
      );

      final semantics = tester.getSemantics(find.text('1m ago'));
      expect(semantics.label, contains('17 Jul 2026 19:40:05'));
      expect(semantics.label, contains('GMT'));
    });

    testWidgets('reveals the hover card on pointer enter', (tester) async {
      final dt = DateTime(2026, 7, 17, 19, 40, 5);
      await tester.pumpWidget(
        testWrap(AppTimestamp(dateTime: dt, child: const Text('1m ago'))),
      );

      // No card before hover.
      expect(find.text('Timestamp'), findsNothing);

      final gesture = await tester.createGesture(kind: PointerDeviceKind.mouse);
      await gesture.addPointer(location: Offset.zero);
      addTearDown(gesture.removePointer);
      await gesture.moveTo(tester.getCenter(find.text('1m ago')));
      // Hover-intent dwell: the card must not appear immediately.
      await tester.pump(const Duration(milliseconds: 200));
      expect(find.text('Timestamp'), findsNothing);
      // After the dwell elapses it opens.
      await tester.pump(const Duration(seconds: 1));
      await tester.pumpAndSettle();

      expect(find.text('Relative'), findsOneWidget);
      expect(find.text('Timestamp'), findsOneWidget);
      // The raw ISO value (UTC) is shown.
      expect(find.textContaining(dt.toUtc().toIso8601String()), findsOneWidget);
    });

    testWidgets('is neither a button nor a Tab stop', (tester) async {
      final dt = DateTime(2026, 7, 17, 19, 40, 5);
      final handle = tester.ensureSemantics();

      await tester.pumpWidget(
        testWrap(AppTimestamp(dateTime: dt, child: const Text('1m ago'))),
      );

      final node = tester.getSemantics(find.text('1m ago'));
      expect(node.flagsCollection.isButton, isFalse);

      await tester.sendKeyEvent(LogicalKeyboardKey.tab);
      await tester.pump();

      final focused = FocusManager.instance.primaryFocus?.context;
      expect(
        focused == null ||
            find
                .descendant(
                  of: find.byType(AppTimestamp),
                  matching: find.byElementPredicate((e) => e == focused),
                )
                .evaluate()
                .isEmpty,
        isTrue,
      );
      handle.dispose();
    });

    testWidgets('follows a runtime language switch', (tester) async {
      final dt = DateTime(2026, 7, 17, 19, 40, 5);
      final child = AppTimestamp(dateTime: dt, child: const Text('1m ago'));

      await tester.pumpWidget(testWrap(child));
      expect(
        tester.getSemantics(find.text('1m ago')).label,
        contains('17 Jul 2026'),
      );

      // The format used to be a process-wide final, so the month stayed in
      // whichever language formatted the first timestamp.
      await tester.pumpWidget(testWrap(child, locale: const Locale('fr')));
      await tester.pumpAndSettle();
      final label = tester.getSemantics(find.text('1m ago')).label;
      expect(label, isNot(contains('Jul ')));
      expect(label, contains('juil.'));
    });
  });
}
