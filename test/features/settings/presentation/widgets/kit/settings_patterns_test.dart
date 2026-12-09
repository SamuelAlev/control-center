import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/settings/presentation/widgets/kit/settings_kit.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../../../helpers/test_wrap.dart';

/// The three shapes every settings card shares: rare rows closed behind
/// Advanced, a setting that cannot be used shown with its reason, and rows
/// that hang under the switch they depend on.
void main() {
  Future<void> pump(
    WidgetTester tester,
    Widget child, {
    TextDirection textDirection = TextDirection.ltr,
  }) async {
    tester.view
      ..physicalSize = const Size(900, 900)
      ..devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      testWrap(
        SingleChildScrollView(child: child),
        textDirection: textDirection,
      ),
    );
    await tester.pumpAndSettle();
  }

  group('SettingsAdvanced', () {
    Widget advanced({required int changed, bool reveal = false}) =>
        SettingsAdvanced(
          changed: changed,
          reveal: reveal,
          children: const [Text('rare row')],
        );

    testWidgets('is closed until asked for, and opens on its header', (
      tester,
    ) async {
      await pump(tester, advanced(changed: 0));
      expect(find.text('Advanced'), findsOneWidget);
      expect(find.text('rare row').hitTestable(), findsNothing);
      expect(find.text('Changed'), findsNothing);

      await tester.tap(find.text('Advanced'));
      await tester.pumpAndSettle();
      expect(find.text('rare row').hitTestable(), findsOneWidget);
    });

    testWidgets('never hides a value that is not the default', (tester) async {
      await pump(tester, advanced(changed: 1));
      expect(find.text('Changed'), findsOneWidget);

      await pump(tester, advanced(changed: 3));
      expect(find.text('3 changed'), findsOneWidget);
    });

    testWidgets('is held open for a row that needs attention', (tester) async {
      await pump(tester, advanced(changed: 0, reveal: true));
      expect(find.text('rare row').hitTestable(), findsOneWidget);
    });
  });

  group('SettingsUnavailable', () {
    testWidgets('shows the setting, inert, with the reason', (tester) async {
      var taps = 0;
      await pump(
        tester,
        SettingsUnavailable(
          reason: 'Turn on notifications to choose a sound.',
          child: CcButton(onPressed: () => taps++, child: const Text('Test')),
        ),
      );
      expect(find.text('Test'), findsOneWidget);
      expect(
        find.text('Turn on notifications to choose a sound.'),
        findsOneWidget,
      );
      await tester.tap(find.text('Test'), warnIfMissed: false);
      expect(taps, 0);
      // Nothing inside takes keyboard focus either.
      await tester.sendKeyEvent(LogicalKeyboardKey.tab);
      await tester.pump();
      expect(
        FocusManager.instance.primaryFocus?.context
            ?.findAncestorWidgetOfExactType<SettingsUnavailable>(),
        isNull,
      );
    });

    testWidgets('passes the setting through when it can be used', (
      tester,
    ) async {
      var taps = 0;
      await pump(
        tester,
        SettingsUnavailable(
          reason: null,
          child: CcButton(onPressed: () => taps++, child: const Text('Test')),
        ),
      );
      await tester.tap(find.text('Test'));
      expect(taps, 1);
      expect(find.byType(SettingsReason), findsNothing);
    });
  });

  group('SettingsToggle', () {
    testWidgets('a reason disables the switch whatever its handler', (
      tester,
    ) async {
      var changes = 0;
      await pump(
        tester,
        SettingsToggle(
          title: 'Block ads',
          value: true,
          disabledReason: 'Available in the desktop app.',
          onChanged: (_) => changes++,
        ),
      );
      expect(find.text('Available in the desktop app.'), findsOneWidget);
      await tester.tap(find.byType(CcSwitch), warnIfMissed: false);
      await tester.tap(find.text('Block ads'), warnIfMissed: false);
      expect(changes, 0);
    });
  });

  group('SettingsDependents', () {
    testWidgets('hangs its rows under the parent, on the reading side', (
      tester,
    ) async {
      Widget tree() => const Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text('parent'),
          SettingsDependents(children: [Text('child one'), Text('child two')]),
        ],
      );
      await pump(tester, tree());
      final parent = tester.getTopLeft(find.text('parent')).dx;
      expect(tester.getTopLeft(find.text('child one')).dx, greaterThan(parent));
      expect(
        tester.getTopLeft(find.text('child two')).dx,
        tester.getTopLeft(find.text('child one')).dx,
      );

      await pump(tester, tree(), textDirection: TextDirection.rtl);
      final parentEnd = tester.getTopRight(find.text('parent')).dx;
      expect(
        tester.getTopRight(find.text('child one')).dx,
        lessThan(parentEnd),
      );
    });
  });

  group('SettingsRestoreDefaultsButton', () {
    testWidgets('asks first, then restores', (tester) async {
      var restored = 0;
      await pump(
        tester,
        SettingsRestoreDefaultsButton(
          modified: true,
          message: 'The tray icon is shown again.',
          onRestore: () async => restored++,
        ),
      );
      await tester.tap(find.text('Restore device defaults'));
      await tester.pumpAndSettle();
      expect(find.text('The tray icon is shown again.'), findsOneWidget);
      expect(restored, 0);

      await tester.tap(find.text('Cancel'));
      await tester.pumpAndSettle();
      expect(restored, 0);

      await tester.tap(find.text('Restore device defaults'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Restore defaults'));
      await tester.pumpAndSettle();
      expect(restored, 1);
    });

    testWidgets('has nothing to do while every value is the default', (
      tester,
    ) async {
      var restored = 0;
      await pump(
        tester,
        SettingsRestoreDefaultsButton(
          modified: false,
          message: 'unused',
          onRestore: () async => restored++,
        ),
      );
      await tester.tap(
        find.text('Restore device defaults'),
        warnIfMissed: false,
      );
      await tester.pumpAndSettle();
      expect(find.text('Restore device defaults?'), findsNothing);
      expect(restored, 0);
    });
  });
}
