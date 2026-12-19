import 'package:control_center/core/desktop/system_dictation_host.dart';
import 'package:control_center/features/desktop_app/presentation/settings/hotkey_recorder.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../helpers/test_wrap.dart';

void main() {
  late List<SystemHotkey?> changes;
  late List<HotkeyRejection?> rejections;

  Future<void> pump(WidgetTester tester, {SystemHotkey? value}) async {
    changes = [];
    rejections = [];
    await tester.pumpWidget(
      testWrap(
        Center(
          child: HotkeyRecorder(
            value: value,
            onChanged: changes.add,
            onRejected: rejections.add,
          ),
        ),
      ),
    );
  }

  tearDown(() => debugDefaultTargetPlatformOverride = null);

  testWidgets('records the combination pressed after the button', (
    tester,
  ) async {
    debugDefaultTargetPlatformOverride = TargetPlatform.macOS;
    await pump(tester);
    await tester.tap(find.text('Record shortcut'));
    await tester.pump();
    expect(find.text('Press a shortcut…'), findsOneWidget);

    await tester.sendKeyDownEvent(LogicalKeyboardKey.controlLeft);
    await tester.sendKeyDownEvent(LogicalKeyboardKey.altLeft);
    await tester.sendKeyEvent(LogicalKeyboardKey.keyD);
    await tester.sendKeyUpEvent(LogicalKeyboardKey.altLeft);
    await tester.sendKeyUpEvent(LogicalKeyboardKey.controlLeft);
    await tester.pump();

    expect(changes.single!.accelerator, 'ctrl+alt+d');
    expect(find.text('Press a shortcut…'), findsNothing);
    debugDefaultTargetPlatformOverride = null;
  });

  testWidgets('off macOS, Control is the primary modifier', (tester) async {
    debugDefaultTargetPlatformOverride = TargetPlatform.linux;
    await pump(tester);
    await tester.tap(find.text('Record shortcut'));
    await tester.pump();
    await tester.sendKeyDownEvent(LogicalKeyboardKey.controlLeft);
    await tester.sendKeyDownEvent(LogicalKeyboardKey.shiftLeft);
    await tester.sendKeyEvent(LogicalKeyboardKey.space);
    await tester.sendKeyUpEvent(LogicalKeyboardKey.shiftLeft);
    await tester.sendKeyUpEvent(LogicalKeyboardKey.controlLeft);
    await tester.pump();
    expect(changes.single!.accelerator, 'cmdorctrl+shift+space');
    debugDefaultTargetPlatformOverride = null;
  });

  testWidgets('a bare letter is refused and it keeps listening', (
    tester,
  ) async {
    await pump(tester);
    await tester.tap(find.text('Record shortcut'));
    await tester.pump();
    await tester.sendKeyEvent(LogicalKeyboardKey.keyD);
    await tester.pump();
    expect(changes, isEmpty);
    expect(rejections.last, HotkeyRejection.invalid);
    expect(find.text('Press a shortcut…'), findsOneWidget);
  });

  testWidgets('a combination every app uses is refused, and the next one '
      'pressed is taken', (tester) async {
    debugDefaultTargetPlatformOverride = TargetPlatform.macOS;
    await pump(tester);
    await tester.tap(find.text('Record shortcut'));
    await tester.pump();
    // Copy.
    await tester.sendKeyDownEvent(LogicalKeyboardKey.metaLeft);
    await tester.sendKeyEvent(LogicalKeyboardKey.keyC);
    await tester.pump();
    expect(changes, isEmpty);
    expect(rejections.last, HotkeyRejection.reserved);
    expect(find.text('Press a shortcut…'), findsOneWidget);

    await tester.sendKeyDownEvent(LogicalKeyboardKey.altLeft);
    await tester.sendKeyEvent(LogicalKeyboardKey.keyD);
    await tester.sendKeyUpEvent(LogicalKeyboardKey.altLeft);
    await tester.sendKeyUpEvent(LogicalKeyboardKey.metaLeft);
    await tester.pump();
    expect(changes.single!.accelerator, 'cmdorctrl+alt+d');
    expect(rejections.last, isNull);
    debugDefaultTargetPlatformOverride = null;
  });

  testWidgets('Escape stops listening and keeps the shortcut', (tester) async {
    debugDefaultTargetPlatformOverride = TargetPlatform.macOS;
    final existing = SystemHotkey.decode('ctrl+alt+d');
    await pump(tester, value: existing);
    await tester.tap(find.text('⌃⌥D'));
    await tester.pump();
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await tester.pump();
    expect(changes, isEmpty);
    expect(find.text('⌃⌥D'), findsOneWidget);
    debugDefaultTargetPlatformOverride = null;
  });

  testWidgets('the remove button clears a recorded shortcut', (tester) async {
    await pump(tester, value: SystemHotkey.decode('ctrl+alt+d'));
    await tester.tap(find.bySemanticsLabel('Remove shortcut'));
    await tester.pump();
    expect(changes, [null]);
  });
}
