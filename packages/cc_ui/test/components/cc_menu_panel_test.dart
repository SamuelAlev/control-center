import 'dart:ui' show PointerDeviceKind;

import 'package:cc_ui/src/components/cc_menu.dart';
import 'package:cc_ui/src/foundation/cc_tappable.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

import '../cc_test_app.dart';

/// [CcMenuItem.panel]: a flyout holding a custom widget. Focus enters it on a
/// click or key and never on hover; inside it the controls own their keys;
/// Escape (or the arrow pointing back, outside a field) steps out one level
/// and focus returns to the menu.
void main() {
  late List<String> log;
  late TextEditingController field;
  late FocusNode fieldNode;

  setUp(() {
    log = [];
    field = TextEditingController();
    fieldNode = FocusNode(debugLabel: 'panel.field');
  });
  tearDown(() {
    field.dispose();
    fieldNode.dispose();
  });

  Widget panel(BuildContext context, VoidCallback close) => Padding(
    padding: const EdgeInsets.all(8),
    child: Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        EditableText(
          controller: field,
          focusNode: fieldNode,
          style: const TextStyle(fontSize: 14),
          cursorColor: const Color(0xFF000000),
          backgroundCursorColor: const Color(0xFF000000),
        ),
        CcTappable(
          onPressed: () {
            log.add('preset');
            close();
          },
          semanticLabel: 'Preset',
          builder: (context, states) => const Text('Preset'),
        ),
      ],
    ),
  );

  Widget build({TextDirection direction = TextDirection.ltr}) => ccTestApp(
    Directionality(
      textDirection: direction,
      child: Center(
        child: CcMenu(
          target: const Text('Menu'),
          items: [
            CcMenuItem(label: 'Rename', onSelected: () => log.add('rename')),
            CcMenuItem.panel(label: 'Remind me', panel: panel),
            CcMenuItem(label: 'Delete', onSelected: () => log.add('delete')),
          ],
        ),
      ),
    ),
  );

  String? focused() => FocusManager.instance.primaryFocus?.debugLabel;

  Future<void> open(WidgetTester tester) async {
    await tester.tap(find.text('Menu'));
    await tester.pumpAndSettle();
  }

  testWidgets('a click opens the panel with focus on its first control', (
    tester,
  ) async {
    await tester.pumpWidget(build());
    await open(tester);
    await tester.tap(find.text('Remind me'));
    await tester.pumpAndSettle();

    expect(find.text('Preset'), findsOneWidget);
    expect(focused(), 'panel.field');

    // Letters go to the field, not to the menu's typeahead (which would jump
    // to "Delete" on a d).
    await tester.enterText(find.byType(EditableText), 'd');
    await tester.pumpAndSettle();
    expect(field.text, 'd');
    expect(find.text('Preset'), findsOneWidget);
  });

  testWidgets('hover shows the panel without taking focus; Down then moves '
      'focus in', (tester) async {
    await tester.pumpWidget(build());
    await open(tester);
    final mouse = await tester.createGesture(kind: PointerDeviceKind.mouse);
    await mouse.addPointer(location: Offset.zero);
    addTearDown(mouse.removePointer);
    await mouse.moveTo(tester.getCenter(find.text('Remind me')));
    await tester.pumpAndSettle();

    expect(find.text('Preset'), findsOneWidget);
    expect(focused(), 'CcMenu.panel');

    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pumpAndSettle();
    expect(focused(), 'panel.field');
  });

  testWidgets('Escape closes the panel only and returns focus to the menu; a '
      'second Escape closes the menu', (tester) async {
    await tester.pumpWidget(build());
    await open(tester);
    await tester.tap(find.text('Remind me'));
    await tester.pumpAndSettle();
    expect(focused(), 'panel.field');

    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await tester.pumpAndSettle();
    expect(find.text('Preset'), findsNothing);
    expect(find.text('Rename'), findsOneWidget);
    expect(focused(), 'CcMenu.panel');

    // The menu's own keys work again: Down/Up move its highlight and Enter
    // activates, here reopening the panel.
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pumpAndSettle();
    expect(find.text('Preset'), findsOneWidget);

    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await tester.pumpAndSettle();
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await tester.pumpAndSettle();
    expect(find.text('Rename'), findsNothing);
  });

  testWidgets('Down and Up move between the panel controls; Enter activates '
      'the focused one and close() closes the whole menu', (tester) async {
    await tester.pumpWidget(build());
    await open(tester);
    await tester.tap(find.text('Remind me'));
    await tester.pumpAndSettle();

    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pumpAndSettle();
    expect(focused(), isNot('panel.field'));
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
    await tester.pumpAndSettle();
    expect(focused(), 'panel.field');

    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pumpAndSettle();
    expect(log, ['preset']);
    expect(find.text('Rename'), findsNothing);
  });

  // One test per direction: each starts from a fresh tree.
  for (final (direction, forward, back) in [
    (
      TextDirection.ltr,
      LogicalKeyboardKey.arrowRight,
      LogicalKeyboardKey.arrowLeft,
    ),
    (
      TextDirection.rtl,
      LogicalKeyboardKey.arrowLeft,
      LogicalKeyboardKey.arrowRight,
    ),
  ]) {
    testWidgets('the arrow pointing back moves the caret in a field and steps '
        'out elsewhere ($direction)', (tester) async {
      await tester.pumpWidget(build(direction: direction));
      await open(tester);
      // Highlight "Remind me" and open it with the arrow pointing at it.
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
      await tester.sendKeyEvent(forward);
      await tester.pumpAndSettle();
      expect(find.text('Preset'), findsOneWidget, reason: '$direction');
      expect(focused(), 'panel.field', reason: '$direction');

      await tester.sendKeyEvent(back);
      await tester.pumpAndSettle();
      expect(
        find.text('Preset'),
        findsOneWidget,
        reason: '$direction: in a field the arrow moves the caret',
      );

      await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
      await tester.sendKeyEvent(back);
      await tester.pumpAndSettle();
      expect(find.text('Preset'), findsNothing, reason: '$direction');
      expect(focused(), 'CcMenu.panel', reason: '$direction');

      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await tester.pumpAndSettle();
    });
  }

  testWidgets('a sibling hover does not close a panel that holds focus', (
    tester,
  ) async {
    await tester.pumpWidget(build());
    await open(tester);
    await tester.tap(find.text('Remind me'));
    await tester.pumpAndSettle();
    expect(focused(), 'panel.field');

    final mouse = await tester.createGesture(kind: PointerDeviceKind.mouse);
    await mouse.addPointer(location: Offset.zero);
    addTearDown(mouse.removePointer);
    await mouse.moveTo(tester.getCenter(find.text('Delete')));
    await tester.pump(const Duration(seconds: 1));
    await tester.pumpAndSettle();
    expect(find.text('Preset'), findsOneWidget);

    // A click on the sibling still acts on it.
    await tester.tap(find.text('Delete'));
    await tester.pumpAndSettle();
    expect(log, ['delete']);
  });
}
