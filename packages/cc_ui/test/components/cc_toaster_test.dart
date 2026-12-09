import 'package:cc_ui/cc_ui.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

import '../cc_test_app.dart';

void main() {
  testWidgets('CcToastScope.show inserts a toast into the overlay', (
    tester,
  ) async {
    late CcToastHandle toaster;

    await tester.pumpWidget(
      ccTestApp(
        CcToastScope(
          child: Builder(
            builder: (context) {
              toaster = CcToastScope.of(context);
              return const SizedBox.expand();
            },
          ),
        ),
      ),
    );

    toaster.show('Workspace created', variant: CcToastVariant.success);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 200));

    expect(find.text('Workspace created'), findsOneWidget);
  });

  testWidgets('CcToast auto-dismisses after its duration', (tester) async {
    late CcToastHandle toaster;

    await tester.pumpWidget(
      ccTestApp(
        CcToastScope(
          duration: const Duration(milliseconds: 500),
          child: Builder(
            builder: (context) {
              toaster = CcToastScope.of(context);
              return const SizedBox.expand();
            },
          ),
        ),
      ),
    );

    toaster.show('Saved');
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 200));
    expect(find.text('Saved'), findsOneWidget);

    // Past the lifetime + exit animation.
    await tester.pump(const Duration(milliseconds: 500));
    await tester.pump(const Duration(milliseconds: 300));
    await tester.pumpAndSettle();

    expect(find.text('Saved'), findsNothing);
  });

  testWidgets('the scope tears down cleanly with toasts gone and live', (
    tester,
  ) async {
    late CcToastHandle toaster;
    await tester.pumpWidget(
      ccTestApp(
        CcToastScope(
          child: Builder(
            builder: (context) {
              toaster = CcToastScope.of(context);
              return const SizedBox.expand();
            },
          ),
        ),
      ),
    );

    final baseline = debugLiveToastDismissControllers;
    final dismiss = toaster.show('Gone', duration: const Duration(minutes: 1));
    toaster.show('Live', duration: const Duration(minutes: 1));
    await tester.pumpAndSettle();
    expect(debugLiveToastDismissControllers, baseline + 2);

    // Removing a toast disposes its controller once its widget is gone.
    dismiss();
    await tester.pumpAndSettle();
    expect(find.text('Gone'), findsNothing);
    expect(find.text('Live'), findsOneWidget);
    expect(debugLiveToastDismissControllers, baseline + 1);

    // The scope disposes the live toast's controller while its widget is
    // still mounted; the widget then lets go of it without an error.
    await tester.pumpWidget(const SizedBox());
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    expect(debugLiveToastDismissControllers, baseline);
  });

  for (final autoDismiss in [true, false]) {
    testWidgets(
      'toast dismissed ${autoDismiss ? 'by timeout' : 'by handle'} before '
      'its first frame does not reappear',
      (tester) async {
        late CcToastHandle toaster;

        await tester.pumpWidget(
          ccTestApp(
            CcToastScope(
              duration: const Duration(milliseconds: 500),
              child: Builder(
                builder: (context) {
                  toaster = CcToastScope.of(context);
                  return const SizedBox.expand();
                },
              ),
            ),
          ),
        );

        final dismiss = toaster.show('Queued outcome');
        if (autoDismiss) {
          // Timers still run while the app cannot render the queued overlay.
          await tester.pump(const Duration(seconds: 1));
        } else {
          dismiss();
        }
        await tester.pumpAndSettle();
        expect(find.text('Queued outcome'), findsNothing);

        // Removing the expired entry must leave the host usable.
        toaster.show('Next outcome', duration: const Duration(minutes: 1));
        await tester.pumpAndSettle();
        expect(find.text('Next outcome'), findsOneWidget);
        await tester.tap(find.bySemanticsLabel('Dismiss'));
        await tester.pumpAndSettle();
        expect(find.text('Next outcome'), findsNothing);
      },
    );
  }

  testWidgets('CcToast renders an optional semibold title above the message', (
    tester,
  ) async {
    late CcToastHandle toaster;

    await tester.pumpWidget(
      ccTestApp(
        CcToastScope(
          child: Builder(
            builder: (context) {
              toaster = CcToastScope.of(context);
              return const SizedBox.expand();
            },
          ),
        ),
      ),
    );

    toaster.show(
      'The build step exited with code 1',
      title: 'Pipeline failed',
      variant: CcToastVariant.danger,
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 200));

    expect(find.text('Pipeline failed'), findsOneWidget);
    expect(find.text('The build step exited with code 1'), findsOneWidget);

    final title = tester.widget<Text>(find.text('Pipeline failed'));
    expect(title.style?.fontWeight, FontWeight.w600);
  });

  testWidgets('CcToast dismisses via its close control', (tester) async {
    late CcToastHandle toaster;

    await tester.pumpWidget(
      ccTestApp(
        CcToastScope(
          duration: const Duration(minutes: 1),
          child: Builder(
            builder: (context) {
              toaster = CcToastScope.of(context);
              return const SizedBox.expand();
            },
          ),
        ),
      ),
    );

    toaster.show('Copied timestamp');
    // Mount, first ticker tick, then past the 160ms entry animation.
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 16));
    await tester.pump(const Duration(milliseconds: 250));
    expect(find.text('Copied timestamp'), findsOneWidget);

    await tester.tap(find.bySemanticsLabel('Dismiss'));
    await tester.pump(const Duration(milliseconds: 300));
    await tester.pumpAndSettle();

    expect(find.text('Copied timestamp'), findsNothing);
  });

  group('swipe', () {
    late CcToastHandle toaster;

    Future<void> pumpToast(WidgetTester tester, Duration duration) async {
      await tester.pumpWidget(
        ccTestApp(
          CcToastScope(
            duration: duration,
            child: Builder(
              builder: (context) {
                toaster = CcToastScope.of(context);
                return const SizedBox.expand();
              },
            ),
          ),
        ),
      );
      toaster.show('Copied timestamp');
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 16));
      await tester.pump(const Duration(milliseconds: 250));
    }

    testWidgets('a sideways swipe dismisses the toast', (tester) async {
      await pumpToast(tester, const Duration(minutes: 1));

      await tester.drag(find.text('Copied timestamp'), const Offset(220, 0));
      await tester.pumpAndSettle();

      expect(find.text('Copied timestamp'), findsNothing);
    });

    testWidgets('a short swipe leaves the toast in place', (tester) async {
      await pumpToast(tester, const Duration(minutes: 1));
      final rest = tester.getTopLeft(find.text('Copied timestamp'));

      await tester.drag(find.text('Copied timestamp'), const Offset(40, 0));
      await tester.pumpAndSettle();

      expect(tester.getTopLeft(find.text('Copied timestamp')), rest);
    });

    testWidgets('a toast held mid-swipe does not time out', (tester) async {
      await pumpToast(tester, const Duration(seconds: 1));

      final gesture = await tester.startGesture(
        tester.getCenter(find.text('Copied timestamp')),
      );
      await gesture.moveBy(const Offset(30, 0));
      await gesture.moveBy(const Offset(10, 0));
      await tester.pump(const Duration(seconds: 3));
      expect(find.text('Copied timestamp'), findsOneWidget);

      // Let go short of the threshold: it settles and the countdown restarts.
      await gesture.up();
      await tester.pump(const Duration(milliseconds: 1500));
      await tester.pumpAndSettle();
      expect(find.text('Copied timestamp'), findsNothing);
    });
  });

  testWidgets('concurrent toasts stack instead of overlapping', (tester) async {
    late CcToastHandle toaster;

    await tester.pumpWidget(
      ccTestApp(
        CcToastScope(
          duration: const Duration(minutes: 1),
          child: Builder(
            builder: (context) {
              toaster = CcToastScope.of(context);
              return const SizedBox.expand();
            },
          ),
        ),
      ),
    );

    toaster.show('First toast');
    toaster.show('Second toast');
    // Mount, first ticker tick, then past the 160ms entry animation.
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 16));
    await tester.pump(const Duration(milliseconds: 250));

    expect(find.text('First toast'), findsOneWidget);
    expect(find.text('Second toast'), findsOneWidget);

    // Bottom-anchored: the newest toast sits nearest the edge (below).
    final first = tester.getTopLeft(find.text('First toast'));
    final second = tester.getTopLeft(find.text('Second toast'));
    expect(second.dy, greaterThan(first.dy));
  });

  testWidgets('hover pauses the auto-dismiss countdown', (tester) async {
    late CcToastHandle toaster;

    await tester.pumpWidget(
      ccTestApp(
        CcToastScope(
          duration: const Duration(milliseconds: 500),
          child: Builder(
            builder: (context) {
              toaster = CcToastScope.of(context);
              return const SizedBox.expand();
            },
          ),
        ),
      ),
    );

    toaster.show('Reading this');
    // Mount, first ticker tick, then past the 160ms entry animation —
    // keeping total elapsed time under the 500ms dwell.
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 16));
    await tester.pump(const Duration(milliseconds: 200));

    final gesture = await tester.createGesture(kind: PointerDeviceKind.mouse);
    await gesture.addPointer(
      location: tester.getCenter(find.text('Reading this')),
    );
    addTearDown(gesture.removePointer);
    await tester.pump();

    // Well past the dwell time — still visible while hovered.
    await tester.pump(const Duration(seconds: 2));
    expect(find.text('Reading this'), findsOneWidget);

    // Leaving re-arms a full dwell, after which it dismisses.
    await gesture.moveTo(Offset.zero);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 600));
    await tester.pump(const Duration(milliseconds: 300));
    await tester.pumpAndSettle();
    expect(find.text('Reading this'), findsNothing);
  });

  testWidgets('toast text overrides an ambient fallback text style '
      '(root-overlay underline regression)', (tester) async {
    late CcToastHandle toaster;

    // Simulate the root overlay: the only ambient DefaultTextStyle is a loud
    // fallback (like WidgetsApp's 48px red double-yellow-underline style).
    await tester.pumpWidget(
      CcTheme(
        data: CcThemeData.light(),
        child: Directionality(
          textDirection: TextDirection.ltr,
          child: MediaQuery(
            data: const MediaQueryData(),
            child: DefaultTextStyle(
              style: const TextStyle(
                fontSize: 48,
                color: Color(0xFFFF0000),
                decoration: TextDecoration.underline,
              ),
              child: Overlay(
                initialEntries: [
                  OverlayEntry(
                    builder: (_) => CcToastScope(
                      child: Builder(
                        builder: (context) {
                          toaster = CcToastScope.of(context);
                          return const SizedBox.expand();
                        },
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );

    toaster.show('Copied timestamp');
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 200));

    final richText = tester.widget<RichText>(
      find.byWidgetPredicate(
        (w) => w is RichText && w.text.toPlainText() == 'Copied timestamp',
      ),
    );
    expect(richText.text.style?.decoration, TextDecoration.none);
    expect(richText.text.style?.fontSize, 13);
  });

  group('CcToastObstruction', () {
    const barKey = Key('save-bar');

    Widget pane({required bool withBar}) => Column(
      children: [
        const Expanded(child: SizedBox.expand()),
        if (withBar)
          const CcToastObstruction(
            child: SizedBox(key: barKey, height: 56, width: double.infinity),
          ),
      ],
    );

    Future<CcToastHandle> pumpPane(
      WidgetTester tester, {
      required ValueNotifier<bool> withBar,
    }) async {
      late CcToastHandle toaster;
      await tester.pumpWidget(
        ccTestApp(
          CcToastScope(
            duration: const Duration(minutes: 1),
            child: ValueListenableBuilder<bool>(
              valueListenable: withBar,
              builder: (context, value, _) {
                toaster = CcToastScope.of(context);
                return pane(withBar: value);
              },
            ),
          ),
        ),
      );
      return toaster;
    }

    Future<void> settle(WidgetTester tester) async {
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 16));
      await tester.pump(const Duration(milliseconds: 250));
      // The obstruction reports after paint; its relayout lands next frame.
      await tester.pump();
    }

    Rect toastCard(WidgetTester tester, String message) => tester.getRect(
      find
          .ancestor(of: find.text(message), matching: find.byType(DecoratedBox))
          .first,
    );

    testWidgets('lifts the stack clear of a pinned bar', (tester) async {
      final withBar = ValueNotifier(true);
      addTearDown(withBar.dispose);
      final toaster = await pumpPane(tester, withBar: withBar);

      toaster.show('Agent updated.');
      toaster.show('Agent updated again.');
      await settle(tester);

      final bar = tester.getRect(find.byKey(barKey));
      final newest = toastCard(tester, 'Agent updated again.');
      expect(newest.bottom, lessThanOrEqualTo(bar.top));
      expect(newest.overlaps(bar), isFalse);
      expect(toastCard(tester, 'Agent updated.').overlaps(bar), isFalse);
    });

    testWidgets('returns to the corner once the bar is gone', (tester) async {
      final withBar = ValueNotifier(true);
      addTearDown(withBar.dispose);
      final toaster = await pumpPane(tester, withBar: withBar);

      toaster.show('Saved');
      await settle(tester);
      final lifted = toastCard(tester, 'Saved');

      withBar.value = false;
      await settle(tester);
      final resting = toastCard(tester, 'Saved');

      final screen = tester.getRect(find.byType(CcToastScope));
      expect(resting.bottom, greaterThan(lifted.bottom));
      expect(resting.bottom, closeTo(screen.bottom - AppSpacing.lg, 0.5));
    });

    testWidgets('leaves toasts alone when nothing is in the way', (
      tester,
    ) async {
      final withBar = ValueNotifier(false);
      addTearDown(withBar.dispose);
      final toaster = await pumpPane(tester, withBar: withBar);

      toaster.show('Saved');
      await settle(tester);

      final screen = tester.getRect(find.byType(CcToastScope));
      final card = toastCard(tester, 'Saved');
      expect(card.bottom, closeTo(screen.bottom - AppSpacing.lg, 0.5));
      expect(card.right, closeTo(screen.right - AppSpacing.lg, 0.5));
    });
  });

  testWidgets('CcToastScope.maybeOf returns null with no scope ancestor', (
    tester,
  ) async {
    CcToastHandle? handle;

    await tester.pumpWidget(
      ccTestApp(
        Builder(
          builder: (context) {
            handle = CcToastScope.maybeOf(context);
            return const SizedBox.expand();
          },
        ),
      ),
    );

    expect(handle, isNull);
  });

  group('keyboard and screen reader', () {
    late CcToastHandle toaster;
    late FocusNode pageButton;
    setUp(() => pageButton = FocusNode(debugLabel: 'page button'));
    tearDown(() => pageButton.dispose());

    // The app's shape: the scope above a Navigator, so the stack sits in the
    // root overlay outside the page route's focus scope.
    Widget host({Duration duration = const Duration(milliseconds: 500)}) =>
        ccTestApp(
          CcToastScope(
            duration: duration,
            child: Navigator(
              onGenerateRoute: (settings) => PageRouteBuilder<void>(
                pageBuilder: (context, _, _) {
                  toaster = CcToastScope.of(context);
                  return Center(
                    child: CcTappable(
                      focusNode: pageButton,
                      onPressed: () {},
                      builder: (context, states) => const Text('Save'),
                    ),
                  );
                },
              ),
            ),
          ),
        );

    Future<void> showToast(WidgetTester tester, String message) async {
      toaster.show(message);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 16));
      await tester.pump(const Duration(milliseconds: 200));
    }

    FocusNode closeOf(WidgetTester tester, String message) => Focus.of(
      tester.element(
        find.descendant(
          of: find.ancestor(of: find.text(message), matching: find.byType(Row)),
          matching: find.byIcon(CcIcons.x),
        ),
      ),
    );

    testWidgets('F6 jumps to the newest toast; Escape goes back', (
      tester,
    ) async {
      await tester.pumpWidget(host());
      pageButton.requestFocus();
      await tester.pump();
      await showToast(tester, 'Saved');

      await tester.sendKeyEvent(LogicalKeyboardKey.f6);
      await tester.pump();
      expect(closeOf(tester, 'Saved').hasPrimaryFocus, isTrue);

      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await tester.pump();
      expect(pageButton.hasPrimaryFocus, isTrue);
      expect(find.text('Saved'), findsOneWidget);
      await tester.pumpAndSettle(const Duration(seconds: 1));
    });

    testWidgets('Tab passes through the stack and back to the page', (
      tester,
    ) async {
      await tester.pumpWidget(host(duration: const Duration(seconds: 30)));
      pageButton.requestFocus();
      await tester.pump();
      await showToast(tester, 'Saved');
      await tester.sendKeyEvent(LogicalKeyboardKey.tab);
      await tester.pump();
      expect(closeOf(tester, 'Saved').hasPrimaryFocus, isTrue);
      await tester.sendKeyEvent(LogicalKeyboardKey.tab);
      await tester.pump();
      expect(pageButton.hasPrimaryFocus, isTrue);
    });

    testWidgets('focus in a toast holds its countdown; closing returns focus', (
      tester,
    ) async {
      await tester.pumpWidget(host());
      pageButton.requestFocus();
      await tester.pump();
      await showToast(tester, 'Read me');
      await tester.sendKeyEvent(LogicalKeyboardKey.f6);
      await tester.pump();

      // Well past the dwell: still up while focused.
      await tester.pump(const Duration(seconds: 2));
      expect(find.text('Read me'), findsOneWidget);

      // Closing it with the keyboard takes focus back to the page.
      await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      await tester.pumpAndSettle();
      expect(find.text('Read me'), findsNothing);
      expect(pageButton.hasPrimaryFocus, isTrue);
    });

    testWidgets('closing one of two focused toasts moves to the other', (
      tester,
    ) async {
      await tester.pumpWidget(host(duration: const Duration(seconds: 30)));
      pageButton.requestFocus();
      await tester.pump();
      await showToast(tester, 'First');
      await showToast(tester, 'Second');
      await tester.sendKeyEvent(LogicalKeyboardKey.f6);
      await tester.pump();
      expect(closeOf(tester, 'Second').hasPrimaryFocus, isTrue);
      await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      await tester.pumpAndSettle();
      expect(find.text('Second'), findsNothing);
      expect(closeOf(tester, 'First').hasPrimaryFocus, isTrue);
      await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      await tester.pumpAndSettle();
      expect(pageButton.hasPrimaryFocus, isTrue);
    });

    testWidgets('one name per toast, a named close, a named region', (
      tester,
    ) async {
      final semantics = tester.ensureSemantics();
      await tester.pumpWidget(host(duration: const Duration(seconds: 30)));
      toaster.show('The build exited', title: 'Pipeline failed');
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 16));
      await tester.pump(const Duration(milliseconds: 300));
      expect(
        find.semantics.byLabel('Pipeline failed. The build exited'),
        findsOne,
      );
      expect(find.semantics.byLabel('Pipeline failed'), findsNothing);
      expect(find.semantics.byLabel('The build exited'), findsNothing);
      expect(find.semantics.byLabel('Dismiss'), findsOne);
      expect(find.semantics.byLabel('Notifications'), findsOne);
      final toast = tester.getSemantics(find.text('Pipeline failed'));
      expect(toast.flagsCollection.isLiveRegion, isTrue);
      semantics.dispose();
    });
  });
}
