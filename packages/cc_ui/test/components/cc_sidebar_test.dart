import 'package:cc_ui/cc_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import '../cc_test_app.dart';

void main() {
  testWidgets('renders header, items and footer', (tester) async {
    await tester.pumpWidget(
      ccTestApp(
        const CcSidebar(
          header: Text('Workspace'),
          footer: Text('Account'),
          children: [
            CcSidebarItem(icon: CcIcons.house, label: 'Dashboard'),
            CcSidebarItem(icon: CcIcons.bot, label: 'Agents'),
          ],
        ),
      ),
    );

    expect(find.text('Workspace'), findsOneWidget);
    expect(find.text('Dashboard'), findsOneWidget);
    expect(find.text('Account'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('draws a trailing borderPrimary hairline against the content', (
    tester,
  ) async {
    await tester.pumpWidget(
      ccTestApp(
        const CcSidebar(
          children: [CcSidebarItem(icon: CcIcons.house, label: 'Dashboard')],
        ),
      ),
    );

    // The sidebar's own surface container is the AnimatedContainer ANCESTOR
    // of the body ListView — items run their own AnimatedContainers below it.
    final container = tester.widget<AnimatedContainer>(
      find.ancestor(
        of: find.byType(ListView),
        matching: find.byType(AnimatedContainer),
      ),
    );
    final decoration = container.decoration! as BoxDecoration;
    // Directional: the hairline sits on the END side so it faces the content
    // in both text directions.
    final border = decoration.border! as BorderDirectional;
    expect(border.end.color, CcThemeData.light().tokens.borderPrimary);
    expect(border.end.width, 1);
    expect(border.top.style, BorderStyle.none);
    expect(border.bottom.style, BorderStyle.none);
    expect(border.start.style, BorderStyle.none);
  });

  testWidgets('selected item is a solid brand fill with bold accentOn ink', (
    tester,
  ) async {
    await tester.pumpWidget(
      ccTestApp(
        CcSidebar(
          children: [
            CcSidebarItem(
              icon: CcIcons.house,
              label: 'Dashboard',
              selected: true,
              onPressed: () {},
            ),
          ],
        ),
      ),
    );

    final t = DesignSystemTokens.light();
    // The selected row is a SOLID brand fill — the design system's selected
    // state — with no chip, hairline or indicator bar. `bgBrandSolid`, not the
    // raw `accent` signal: white clears 4.5:1 on it in both brightnesses.
    // The fill is an opacity overlay (not Color.lerped onto the hover wash),
    // so it lands on a ColoredBox rather than the row's AnimatedContainer.
    final selected = tester
        .widgetList<ColoredBox>(find.byType(ColoredBox))
        .where((c) => c.color == t.bgBrandSolid);
    expect(selected, isNotEmpty);
    // … and its content rides that fill in `accentOn` ink at BOLD weight.
    final style = tester.widget<Text>(find.text('Dashboard')).style;
    expect(style?.color, t.accentOn);
    expect(style?.fontWeight, FontWeight.w700);
    // The brand focus ring would vanish against the brand fill, so on the
    // selected row it recolors to `accentOn` rather than offsetting away.
    final tappable = tester.widget<CcTappable>(find.byType(CcTappable));
    expect(tappable.focusRingColor, t.accentOn);
    expect(tappable.focusRingOffset, 0);
  });

  testWidgets('collapsed sidebar hides labels', (tester) async {
    await tester.pumpWidget(
      ccTestApp(
        const CcSidebar(
          collapsed: true,
          children: [
            CcSidebarItem(icon: CcIcons.house, label: 'Dashboard'),
            CcSidebarItem(icon: CcIcons.bot, label: 'Agents'),
          ],
        ),
      ),
    );

    expect(find.text('Dashboard'), findsNothing);
    expect(find.text('Agents'), findsNothing);
    expect(find.byIcon(CcIcons.house), findsOneWidget);
  });

  testWidgets('CcSidebarScope exposes the collapsed flag', (tester) async {
    await tester.pumpWidget(
      ccTestApp(
        const CcSidebar(
          collapsed: true,
          children: [CcSidebarItem(icon: CcIcons.house, label: 'Dashboard')],
        ),
      ),
    );
    // CcSidebarScope.collapsedOf reads the inherited collapsed flag.
    final read = CcSidebarScope.collapsedOf(
      tester.element(find.byIcon(CcIcons.house)),
    );
    expect(read, isTrue);
  });

  testWidgets(
    'toggling collapsed rebuilds dependent items (updateShouldNotify)',
    (tester) async {
      var collapsed = false;
      late void Function(void Function()) mutate;
      await tester.pumpWidget(
        ccTestApp(
          StatefulBuilder(
            builder: (context, setState) {
              mutate = setState;
              return CcSidebar(
                collapsed: collapsed,
                children: const [
                  CcSidebarItem(icon: CcIcons.house, label: 'Dashboard'),
                ],
              );
            },
          ),
        ),
      );
      // Expanded shows the label.
      expect(find.text('Dashboard'), findsOneWidget);

      // Flip to collapsed — the scope's updateShouldNotify fires and the item
      // rebuilds into rail mode (label hidden).
      mutate(() => collapsed = true);
      await tester.pumpAndSettle();
      expect(find.text('Dashboard'), findsNothing);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'collapsing defers the scope flip until the width animation settles',
    (tester) async {
      var collapsed = false;
      late void Function(void Function()) mutate;
      await tester.pumpWidget(
        ccTestApp(
          StatefulBuilder(
            builder: (context, setState) {
              mutate = setState;
              return CcSidebar(
                collapsed: collapsed,
                children: const [
                  CcSidebarItem(icon: CcIcons.house, label: 'Dashboard'),
                ],
              );
            },
          ),
        ),
      );

      // Start collapsing: the width begins animating, but the scope keeps the
      // expanded geometry — the item is still a full-width row (label laid
      // out, fading) and the scope reports transitioning.
      mutate(() => collapsed = true);
      await tester.pump();
      // The label is still laid out (fading via AnimatedOpacity).
      expect(find.text('Dashboard'), findsOneWidget);
      expect(
        CcSidebarScope.collapsedOf(tester.element(find.byIcon(CcIcons.house))),
        isFalse,
      );
      expect(
        CcSidebarScope.transitioningOf(
          tester.element(find.byIcon(CcIcons.house)),
        ),
        isTrue,
      );

      // After the animation the scope lands on the rail: label gone.
      await tester.pumpAndSettle();
      expect(find.text('Dashboard'), findsNothing);
      expect(
        CcSidebarScope.transitioningOf(
          tester.element(find.byIcon(CcIcons.house)),
        ),
        isFalse,
      );
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets('expanding flips the scope up front', (tester) async {
    var collapsed = true;
    late void Function(void Function()) mutate;
    await tester.pumpWidget(
      ccTestApp(
        StatefulBuilder(
          builder: (context, setState) {
            mutate = setState;
            return CcSidebar(
              collapsed: collapsed,
              children: const [
                CcSidebarItem(icon: CcIcons.house, label: 'Dashboard'),
              ],
            );
          },
        ),
      ),
    );
    expect(find.text('Dashboard'), findsNothing);

    // Start expanding: rows flip to the expanded geometry immediately (their
    // icon already sits at the rail square's x, so nothing moves) while the
    // width animates out.
    mutate(() => collapsed = false);
    await tester.pump();
    expect(
      CcSidebarScope.collapsedOf(tester.element(find.byIcon(CcIcons.house))),
      isFalse,
    );
    expect(
      CcSidebarScope.transitioningOf(
        tester.element(find.byIcon(CcIcons.house)),
      ),
      isTrue,
    );

    await tester.pumpAndSettle();
    expect(find.text('Dashboard'), findsOneWidget);
    expect(
      CcSidebarScope.transitioningOf(
        tester.element(find.byIcon(CcIcons.house)),
      ),
      isFalse,
    );
    expect(tester.takeException(), isNull);
  });

  testWidgets('the list heading stays put, even when the pinned nav scrolls', (
    tester,
  ) async {
    await tester.pumpWidget(
      ccTestApp(
        SizedBox(
          // Too short for the pinned nav, so that block scrolls on its own.
          height: 300,
          child: CcSidebar(
            pinnedChildren: [
              for (var i = 0; i < 20; i++)
                CcSidebarItem(icon: CcIcons.house, label: 'Nav $i'),
            ],
            childrenHeader: const Text('Spaces'),
            children: [
              for (var i = 0; i < 40; i++)
                CcSidebarItem(icon: CcIcons.bot, label: 'Space $i'),
            ],
          ),
        ),
      ),
    );

    final headingTop = tester.getTopLeft(find.text('Spaces')).dy;
    final navTop = tester.getTopLeft(find.text('Nav 0')).dy;
    await tester.drag(find.text('Space 1'), const Offset(0, -200));
    await tester.drag(find.text('Nav 1'), const Offset(0, -100));
    await tester.pump();

    // Both scrolling regions moved; the heading between them did not.
    expect(find.text('Space 0'), findsNothing);
    expect(tester.getTopLeft(find.text('Nav 0')).dy, lessThan(navTop));
    expect(tester.getTopLeft(find.text('Spaces')).dy, headingTop);
    expect(tester.takeException(), isNull);
  });

  testWidgets('pinned children hold their place while the body scrolls', (
    tester,
  ) async {
    await tester.pumpWidget(
      ccTestApp(
        SizedBox(
          height: 400,
          child: CcSidebar(
            pinnedChildren: const [
              CcSidebarItem(icon: CcIcons.house, label: 'Dashboard'),
            ],
            children: [
              for (var i = 0; i < 40; i++)
                CcSidebarItem(icon: CcIcons.bot, label: 'Space $i'),
            ],
          ),
        ),
      ),
    );

    final pinnedTop = tester.getTopLeft(find.text('Dashboard')).dy;
    await tester.drag(find.text('Space 1'), const Offset(0, -200));
    await tester.pump();

    // The body moved; the pinned row did not.
    expect(find.text('Space 0'), findsNothing);
    expect(tester.getTopLeft(find.text('Dashboard')).dy, pinnedTop);
    expect(tester.takeException(), isNull);
  });

  testWidgets('a body too short for the pinned block does not overflow', (
    tester,
  ) async {
    await tester.pumpWidget(
      ccTestApp(
        SizedBox(
          height: 120,
          child: CcSidebar(
            pinnedChildren: [
              for (var i = 0; i < 20; i++)
                CcSidebarItem(icon: CcIcons.house, label: 'Nav $i'),
            ],
            children: const [CcSidebarItem(icon: CcIcons.bot, label: 'Space')],
          ),
        ),
      ),
    );

    // The pinned block is capped at 60% of the body, so the scrolling list
    // keeps a usable slice instead of being squeezed into a negative size.
    expect(find.text('Space'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('Tab finishes the sidebar before the page beside it', (
    tester,
  ) async {
    final first = FocusNode(debugLabel: 'first');
    final second = FocusNode(debugLabel: 'second');
    final page = FocusNode(debugLabel: 'page');
    addTearDown(first.dispose);
    addTearDown(second.dispose);
    addTearDown(page.dispose);
    await tester.pumpWidget(
      ccTestApp(
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CcSidebar(
              children: [
                Focus(focusNode: first, child: const SizedBox(height: 32)),
                // Far down the sidebar, below the page's control.
                const SizedBox(height: 200),
                Focus(focusNode: second, child: const SizedBox(height: 32)),
              ],
            ),
            // Level with the sidebar's first row: reading order alone would
            // visit it before the sidebar's second.
            Focus(
              focusNode: page,
              child: const SizedBox(width: 40, height: 40),
            ),
          ],
        ),
      ),
    );
    first.requestFocus();
    await tester.pump();
    await tester.sendKeyEvent(LogicalKeyboardKey.tab);
    await tester.pump();
    expect(second.hasPrimaryFocus, isTrue);
    await tester.sendKeyEvent(LogicalKeyboardKey.tab);
    await tester.pump();
    expect(page.hasPrimaryFocus, isTrue);
  });
}
