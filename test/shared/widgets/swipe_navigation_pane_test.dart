import 'dart:ui' as ui;

import 'package:control_center/shared/widgets/mouse_navigation_handler.dart';
import 'package:control_center/shared/widgets/navigation_history_stack.dart';
import 'package:control_center/shared/widgets/swipe_navigation_gesture.dart';
import 'package:control_center/shared/widgets/swipe_navigation_pane.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

const _desktop = TargetPlatformVariant({TargetPlatform.macOS});
const _wideRow = Key('wide-row');
const _excluded = Key('excluded');
const _list = Key('list');

/// `/a`: a tall list. `/b`: a row wider than the pane at the top, plain page
/// below. `/c`: a surface that keeps its own swipes at the top.
Widget _page(String path) => switch (path) {
  '/b' => Column(
    children: [
      SizedBox(
        height: 100,
        child: ListView(
          key: _wideRow,
          scrollDirection: Axis.horizontal,
          children: [
            for (var i = 0; i < 40; i++)
              SizedBox(width: 100, child: Text('$i')),
          ],
        ),
      ),
      const Expanded(child: SizedBox.expand()),
    ],
  ),
  '/c' => Column(
    children: [
      const SwipeNavigationExclusion(
        child: SizedBox(key: _excluded, height: 100, width: 800),
      ),
      // A scrubber: a detector that drags horizontally.
      GestureDetector(
        behavior: HitTestBehavior.opaque,
        onHorizontalDragUpdate: (_) {},
        child: const SizedBox(height: 100, width: 800),
      ),
      const Expanded(child: SizedBox.expand()),
    ],
  ),
  _ => ListView(
    key: _list,
    children: [
      for (var i = 0; i < 100; i++)
        SizedBox(height: 50, child: Text('$path $i')),
    ],
  ),
};

Future<({GoRouter router, ProviderContainer container})> _pump(
  WidgetTester tester, {
  TextDirection direction = TextDirection.ltr,
  bool Function()? systemSetting,
  bool reducedMotion = false,
}) async {
  final container = ProviderContainer();
  addTearDown(container.dispose);
  final router = GoRouter(
    initialLocation: '/a',
    routes: [
      ShellRoute(
        builder: (context, state, child) => Consumer(
          builder: (context, ref, _) => MouseNavigationHandler(
            historyController: ref.read(navigationHistoryProvider.notifier),
            child: SwipeNavigationPane(
              systemSetting: systemSetting ?? () => true,
              child: child,
            ),
          ),
        ),
        routes: [
          for (final path in const ['/a', '/b', '/c'])
            GoRoute(
              path: path,
              pageBuilder: (context, state) =>
                  NoTransitionPage<void>(child: Material(child: _page(path))),
            ),
        ],
      ),
    ],
  );
  addTearDown(router.dispose);
  await tester.pumpWidget(
    UncontrolledProviderScope(
      container: container,
      child: MaterialApp.router(
        routerConfig: router,
        builder: (context, child) => MediaQuery(
          data: MediaQuery.of(
            context,
          ).copyWith(disableAnimations: reducedMotion),
          child: Directionality(textDirection: direction, child: child!),
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
  return (router: router, container: container);
}

/// A two-finger swipe from [from] by [dx], in steps [stepMs] apart.
Future<void> _swipe(
  WidgetTester tester, {
  required double dx,
  Offset from = const Offset(400, 300),
  double dy = 0,
  int stepMs = 40,
  bool release = true,
}) async {
  final gesture = await tester.createGesture(kind: PointerDeviceKind.trackpad);
  var time = Duration.zero;
  await gesture.panZoomStart(from, timeStamp: time);
  const steps = 10;
  for (var i = 1; i <= steps; i++) {
    time += Duration(milliseconds: stepMs);
    await gesture.panZoomUpdate(
      from,
      pan: Offset(dx * i / steps, dy * i / steps),
      timeStamp: time,
    );
    await tester.pump();
  }
  if (release) {
    await gesture.panZoomEnd(timeStamp: time + Duration(milliseconds: stepMs));
    await tester.pumpAndSettle();
  }
}

String _location(GoRouter router) => router.state.uri.toString();

void main() {
  testWidgets('a swipe past the middle steps back, the other way forward', (
    tester,
  ) async {
    final (:router, container: _) = await _pump(tester);
    router.go('/b');
    await tester.pumpAndSettle();

    await _swipe(tester, dx: 500, from: const Offset(400, 400));
    expect(_location(router), '/a');

    await _swipe(tester, dx: -500);
    expect(_location(router), '/b');
  }, variant: _desktop);

  testWidgets('a short slow swipe returns; a flick commits', (tester) async {
    final (:router, container: _) = await _pump(tester);
    router.go('/c');
    await tester.pumpAndSettle();

    await _swipe(tester, dx: 200, stepMs: 100);
    expect(_location(router), '/c');

    await _swipe(tester, dx: 120, stepMs: 4);
    expect(_location(router), '/a');
  }, variant: _desktop);

  testWidgets('the page follows the fingers and input waits for it', (
    tester,
  ) async {
    final (:router, container: _) = await _pump(tester);
    router.go('/c');
    await tester.pumpAndSettle();

    await _swipe(tester, dx: 212, release: false);
    final shift = tester.widget<FractionalTranslation>(
      find.descendant(
        of: find.byType(SwipeNavigationPane),
        matching: find.byType(FractionalTranslation),
      ),
    );
    // 212 of travel, less the first step that recognized it, over an 800
    // pane.
    expect(shift.translation.dx, moreOrLessEquals(0.2385, epsilon: 0.001));
    expect(
      tester
          .widget<IgnorePointer>(
            find
                .descendant(
                  of: find.byType(SwipeNavigationPane),
                  matching: find.byType(IgnorePointer),
                )
                .first,
          )
          .ignoring,
      isTrue,
    );
  }, variant: _desktop);

  testWidgets('with nothing behind, the page gives a little and stays', (
    tester,
  ) async {
    final (:router, container: _) = await _pump(tester);

    await _swipe(tester, dx: 600, release: false);
    final shift = tester.widget<FractionalTranslation>(
      find.descendant(
        of: find.byType(SwipeNavigationPane),
        matching: find.byType(FractionalTranslation),
      ),
    );
    expect(shift.translation.dx, greaterThan(0));
    expect(shift.translation.dx, lessThan(0.13));
    expect(_location(router), '/a');
  }, variant: _desktop);

  testWidgets('a row that can still scroll that way keeps the swipe', (
    tester,
  ) async {
    final (:router, container: _) = await _pump(tester);
    router.go('/b');
    await tester.pumpAndSettle();
    final row = tester.state<ScrollableState>(
      find.descendant(
        of: find.byKey(_wideRow),
        matching: find.byType(Scrollable),
      ),
    );

    // Scrolled in, the row has content to bring back: the swipe is its own.
    row.position.jumpTo(300);
    await tester.pump();
    await _swipe(tester, dx: 500, from: const Offset(400, 50), stepMs: 100);
    expect(_location(router), '/b');
    expect(row.position.pixels, lessThan(300));
  }, variant: _desktop);

  testWidgets('a row at its start lets the swipe through', (tester) async {
    final (:router, container: _) = await _pump(tester);
    router.go('/b');
    await tester.pumpAndSettle();

    await _swipe(tester, dx: 500, from: const Offset(400, 50));
    expect(_location(router), '/a');
  }, variant: _desktop);

  testWidgets('an excluded surface keeps its swipes', (tester) async {
    final (:router, container: _) = await _pump(tester);
    router.go('/c');
    await tester.pumpAndSettle();

    await _swipe(tester, dx: 500, from: const Offset(400, 50));
    expect(_location(router), '/c');

    await _swipe(tester, dx: 500, from: const Offset(400, 150));
    expect(_location(router), '/c', reason: 'a horizontal drag detector');

    await _swipe(tester, dx: 500, from: const Offset(400, 400));
    expect(_location(router), '/a');
  }, variant: _desktop);

  testWidgets('a vertical scroll that drifts sideways never navigates', (
    tester,
  ) async {
    final (:router, container: _) = await _pump(tester);
    router.go('/b');
    await tester.pumpAndSettle();
    router.go('/a');
    await tester.pumpAndSettle();

    await _swipe(tester, dx: 500, dy: -400);
    expect(_location(router), '/a');
    final list = tester.state<ScrollableState>(
      find.descendant(of: find.byKey(_list), matching: find.byType(Scrollable)),
    );
    expect(list.position.pixels, greaterThan(0));
  }, variant: _desktop);

  testWidgets('the direction mirrors under right-to-left', (tester) async {
    final (:router, container: _) = await _pump(
      tester,
      direction: TextDirection.rtl,
    );
    router.go('/c');
    await tester.pumpAndSettle();

    await _swipe(tester, dx: 500, from: const Offset(400, 400));
    expect(_location(router), '/c', reason: 'rightward is Forward here');

    await _swipe(tester, dx: -500, from: const Offset(400, 400));
    expect(_location(router), '/a');

    await _swipe(tester, dx: 500);
    expect(_location(router), '/c');
  }, variant: _desktop);

  testWidgets('the system setting turns the swipe off', (tester) async {
    final (:router, container: _) = await _pump(
      tester,
      systemSetting: () => false,
    );
    router.go('/c');
    await tester.pumpAndSettle();

    await _swipe(tester, dx: 500, from: const Offset(400, 400));
    expect(_location(router), '/c');
  }, variant: _desktop);

  testWidgets('reduced motion steps back without moving the page', (
    tester,
  ) async {
    final (:router, container: _) = await _pump(tester, reducedMotion: true);
    router.go('/c');
    await tester.pumpAndSettle();

    await _swipe(tester, dx: 500, from: const Offset(400, 400), release: false);
    final shift = tester.widget<FractionalTranslation>(
      find.descendant(
        of: find.byType(SwipeNavigationPane),
        matching: find.byType(FractionalTranslation),
      ),
    );
    expect(shift.translation.dx, 0);
  }, variant: _desktop);

  testWidgets('Back returns a page to where it was scrolled', (tester) async {
    final (:router, :container) = await _pump(tester);
    ScrollPosition list() => tester
        .state<ScrollableState>(
          find.descendant(
            of: find.byKey(_list),
            matching: find.byType(Scrollable),
          ),
        )
        .position;
    list().jumpTo(1234);
    await tester.pump();

    router.go('/c');
    await tester.pumpAndSettle();
    container.read(navigationHistoryProvider.notifier).goBack();
    await tester.pumpAndSettle();
    await tester.pump(const Duration(milliseconds: 100));

    expect(_location(router), '/a');
    expect(list().pixels, 1234);
  }, variant: _desktop);

  testWidgets('a page left behind keeps a picture for the swipe', (
    tester,
  ) async {
    final (:router, :container) = await _pump(tester);
    router.go('/c');
    await tester.pumpAndSettle();

    final behind = container
        .read(navigationHistoryProvider.notifier)
        .backTarget;
    expect(behind?.location, '/a');
    expect(behind?.picture, isNotNull);
    expect(behind!.picture!.size, const Size(800, 600));
  }, variant: _desktop);

  testWidgets('phones and the web keep the page as it is', (tester) async {
    await _pump(tester);
    expect(
      find.descendant(
        of: find.byType(SwipeNavigationPane),
        matching: find.byType(FractionalTranslation),
      ),
      findsNothing,
    );
  }, variant: const TargetPlatformVariant({TargetPlatform.iOS}));

  group('NavigationHistoryStack', () {
    Future<NavigationPagePicture> picture(int side) async {
      final recorder = ui.PictureRecorder();
      ui.Canvas(recorder);
      final image = await recorder.endRecording().toImage(side, side);
      return NavigationPagePicture(
        image: image,
        size: Size(side.toDouble(), side.toDouble()),
        appearance: null,
      );
    }

    test('steps back and forward, and a visit forgets forward', () {
      final stack = NavigationHistoryStack()
        ..visit('/a')
        ..visit('/b')
        ..visit('/c');
      expect(stack.stepBack()?.location, '/b');
      expect(stack.forwardTarget?.location, '/c');
      expect(stack.stepForward()?.location, '/c');
      stack
        ..stepBack()
        ..visit('/d');
      expect(stack.canGoForward, isFalse);
      expect(stack.backTarget?.location, '/b');
    });

    test('pictures past the budget are freed, farthest first', () async {
      // Each picture is 10 × 10 × 4 = 400 bytes; two fit.
      final stack = NavigationHistoryStack(pictureBudgetBytes: 900);
      for (final location in ['/a', '/b', '/c', '/d']) {
        stack.visit(location);
        stack.current!.remember(
          NavigationPageMemento(picture: await picture(10)),
        );
      }
      stack.visit('/e');
      expect(stack.stepBack()?.location, '/d');
      expect(stack.backTarget?.picture, isNotNull, reason: '/c is adjacent');
      stack.stepBack();
      expect(stack.backTarget?.location, '/b');
      expect(stack.backTarget?.picture, isNull, reason: 'third from /e');
      stack.dispose();
    });

    test('the adjacent pages keep their pictures whatever they cost', () async {
      final stack = NavigationHistoryStack(pictureBudgetBytes: 100)
        ..visit('/a');
      stack.current!.remember(
        NavigationPageMemento(picture: await picture(10)),
      );
      stack.visit('/b');
      stack.current!.remember(
        NavigationPageMemento(picture: await picture(10)),
      );
      stack.visit('/c');
      expect(stack.backTarget?.location, '/b');
      expect(stack.backTarget?.picture, isNotNull, reason: 'one step back');
      stack.stepBack();
      expect(
        stack.backTarget?.picture,
        isNull,
        reason: '/a was two steps back when the budget ran out',
      );
      stack.dispose();
    });

    test('a picture from another theme is not shown', () async {
      final taken = await picture(10);
      expect(taken.drawnIn(null), isTrue);
      expect(taken.drawnIn('dark'), isFalse);
      taken.image.dispose();
    });
  });
}
