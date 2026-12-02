import 'package:cc_ui/cc_ui.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

import '../cc_test_app.dart';

void main() {
  late int dismissals;
  late List<bool> dragStates;

  Future<void> pumpCard(WidgetTester tester, {CcThemeData? theme}) async {
    dismissals = 0;
    dragStates = [];
    await tester.pumpWidget(
      ccTestApp(
        theme: theme,
        Center(
          child: CcSwipeToDismiss(
            onDismissed: () => dismissals++,
            onDragChanged: dragStates.add,
            child: const SizedBox(
              key: ValueKey('card'),
              width: 300,
              height: 60,
              child: ColoredBox(color: Color(0xFF888888)),
            ),
          ),
        ),
      ),
    );
  }

  final card = find.byKey(const ValueKey('card'));

  testWidgets('a long swipe carries the card away and dismisses once', (
    tester,
  ) async {
    await pumpCard(tester);
    final rest = tester.getTopLeft(card);

    await tester.drag(card, const Offset(200, 0));
    await tester.pumpAndSettle();

    expect(dismissals, 1);
    expect(dragStates, [true, false]);
    // It stays where the swipe left it, so it cannot flash back.
    expect(tester.getTopLeft(card).dx, rest.dx + 300);
  });

  testWidgets('swiping the other way dismisses too', (tester) async {
    await pumpCard(tester);

    await tester.drag(card, const Offset(-200, 0));
    await tester.pumpAndSettle();

    expect(dismissals, 1);
  });

  testWidgets('a short swipe settles back', (tester) async {
    await pumpCard(tester);
    final rest = tester.getTopLeft(card);

    await tester.drag(card, const Offset(50, 0));
    await tester.pumpAndSettle();

    expect(dismissals, 0);
    expect(tester.getTopLeft(card), rest);
  });

  testWidgets('a quick flick dismisses without covering the distance', (
    tester,
  ) async {
    await pumpCard(tester);

    await tester.fling(card, const Offset(60, 0), 1500);
    await tester.pumpAndSettle();

    expect(dismissals, 1);
  });

  testWidgets('the card follows the pointer and fades while held', (
    tester,
  ) async {
    await pumpCard(tester);
    final rest = tester.getTopLeft(card);

    final gesture = await tester.startGesture(tester.getCenter(card));
    await gesture.moveBy(const Offset(30, 0));
    await gesture.moveBy(const Offset(60, 0));
    await tester.pump();

    expect(tester.getTopLeft(card).dx, greaterThan(rest.dx + 50));
    final opacity = tester.widget<Opacity>(
      find.ancestor(of: card, matching: find.byType(Opacity)).first,
    );
    expect(opacity.opacity, lessThan(1));
    expect(dragStates, [true]);

    await gesture.up();
    await tester.pumpAndSettle();
  });

  testWidgets('reduced motion dismisses without the fly-out', (tester) async {
    await pumpCard(tester, theme: CcThemeData.light(reducedMotion: true));

    await tester.drag(card, const Offset(200, 0));
    await tester.pump();

    expect(dismissals, 1);
  });
}
