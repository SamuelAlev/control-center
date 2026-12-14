import 'package:cc_ui/cc_ui.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

import '../cc_test_app.dart';

void main() {
  group('CcBadge', () {
    testWidgets('renders its label', (tester) async {
      await tester.pumpWidget(ccTestApp(const CcBadge(label: 'Active')));

      expect(find.text('Active'), findsOneWidget);
    });

    testWidgets('renders a leading icon when provided', (tester) async {
      await tester.pumpWidget(
        ccTestApp(
          const CcBadge(
            label: 'Done',
            variant: CcBadgeVariant.success,
            icon: IconData(0x1, fontFamily: 'test'),
          ),
        ),
      );

      expect(find.byType(Icon), findsOneWidget);
      expect(find.text('Done'), findsOneWidget);
    });

    testWidgets('omits the icon when none is given', (tester) async {
      await tester.pumpWidget(
        ccTestApp(
          const CcBadge(label: 'Neutral', variant: CcBadgeVariant.neutral),
        ),
      );

      expect(find.byType(Icon), findsNothing);
    });

    testWidgets('every variant renders its label without throwing', (
      tester,
    ) async {
      for (final v in CcBadgeVariant.values) {
        await tester.pumpWidget(ccTestApp(CcBadge(label: 'v', variant: v)));
        expect(find.text('v'), findsOneWidget);
        expect(tester.takeException(), isNull);
        await tester.pumpWidget(ccTestApp(const SizedBox()));
      }
    });

    testWidgets('renders under a dark theme', (tester) async {
      await tester.pumpWidget(
        ccTestApp(
          theme: CcThemeData(
            tokens: DesignSystemTokens.dark(),
            brightness: CcBrightness.dark,
          ),
          const CcBadge(label: 'Dark', variant: CcBadgeVariant.brand),
        ),
      );
      expect(find.text('Dark'), findsOneWidget);
    });

    testWidgets('long labels truncate instead of wrapping or overflowing', (
      tester,
    ) async {
      await tester.pumpWidget(
        ccTestApp(
          const Center(
            child: SizedBox(
              width: 80,
              child: CcBadge(label: 'An extremely long badge label'),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(tester.takeException(), isNull);
      expect(find.text('An extremely long badge label'), findsWidgets);
    });

    testWidgets('uses square border radius and a 1px hairline border', (
      tester,
    ) async {
      await tester.pumpWidget(
        ccTestApp(
          const CcBadge(label: 'Open', variant: CcBadgeVariant.success),
        ),
      );

      final box = tester.widget<DecoratedBox>(
        find.descendant(
          of: find.byType(CcBadge),
          matching: find.byType(DecoratedBox),
        ),
      );
      final decoration = box.decoration as BoxDecoration;
      expect(decoration.borderRadius, AppRadii.brSm);
      expect(decoration.border, isNotNull);
    });

    testWidgets('renders cleanly under RTL directionality', (tester) async {
      await tester.pumpWidget(
        ccTestApp(
          textDirection: TextDirection.rtl,
          const CcBadge(
            label: 'Done',
            variant: CcBadgeVariant.info,
            icon: IconData(0x1, fontFamily: 'test'),
          ),
        ),
      );

      expect(find.text('Done'), findsOneWidget);
      expect(find.byType(Icon), findsOneWidget);
      expect(tester.takeException(), isNull);
    });

    testWidgets('merged variant uses purple merged tokens in light and dark', (
      tester,
    ) async {
      for (final (tokens, brightness) in [
        (DesignSystemTokens.light(), CcBrightness.light),
        (DesignSystemTokens.dark(), CcBrightness.dark),
      ]) {
        await tester.pumpWidget(
          ccTestApp(
            theme: CcThemeData(tokens: tokens, brightness: brightness),
            const CcBadge(
              label: 'Merged',
              variant: CcBadgeVariant.merged,
              icon: CcIcons.gitMerge,
            ),
          ),
        );

        final box = tester.widget<DecoratedBox>(
          find.descendant(
            of: find.byType(CcBadge),
            matching: find.byType(DecoratedBox),
          ),
        );
        final decoration = box.decoration as BoxDecoration;
        expect(decoration.color, tokens.mergedSoft);
        expect(
          decoration.border,
          Border.all(color: tokens.fgMergedPrimary.withValues(alpha: 0.28)),
        );
        final icon = tester.widget<Icon>(find.byIcon(CcIcons.gitMerge));
        expect(icon.color, tokens.textMergedPrimary);
        final text = tester.widget<Text>(find.text('Merged'));
        expect(text.style?.color, tokens.textMergedPrimary);
      }
    });
  });

  group('CcBadge compact', () {
    testWidgets('fits a 16px caption line', (tester) async {
      await tester.pumpWidget(
        ccTestApp(const Center(child: CcBadge(label: 'Bot', compact: true))),
      );
      expect(tester.getSize(find.byType(CcBadge)).height, lessThanOrEqualTo(16));
    });
  });

  group('CcBadgedText', () {
    Widget badged({double width = 400}) => Align(
      alignment: AlignmentDirectional.topStart,
      child: SizedBox(
        width: width,
        child: const Row(
          children: [
            Flexible(
              child: CcBadgedText('review-helper-for-everything', badge: 'Bot'),
            ),
          ],
        ),
      ),
    );

    testWidgets('shows the text and the badge after it', (tester) async {
      await tester.pumpWidget(ccTestApp(badged()));
      expect(find.text('review-helper-for-everything'), findsOneWidget);
      expect(find.text('Bot'), findsOneWidget);
      final text = tester.getRect(find.text('review-helper-for-everything'));
      final badge = tester.getRect(find.byType(CcBadge));
      expect(badge.left, greaterThan(text.right));
    });

    testWidgets('ellipsizes the text and keeps the badge whole', (
      tester,
    ) async {
      await tester.pumpWidget(ccTestApp(badged(width: 90)));
      expect(tester.takeException(), isNull);
      final badge = tester.getRect(find.byType(CcBadge));
      expect(badge.right, lessThanOrEqualTo(90));
      final compactSize = tester.getSize(find.byType(CcBadge));
      await tester.pumpWidget(ccTestApp(badged()));
      expect(
        compactSize,
        tester.getSize(find.byType(CcBadge)),
        reason: 'the badge never shrinks; only the text gives up width',
      );
      final text = tester.widget<Text>(
        find.text('review-helper-for-everything'),
      );
      expect(text.overflow, TextOverflow.ellipsis);
      expect(text.maxLines, 1);
    });

    testWidgets('mirrors under RTL: the badge sits to the left', (
      tester,
    ) async {
      await tester.pumpWidget(
        ccTestApp(badged(), textDirection: TextDirection.rtl),
      );
      final text = tester.getRect(find.text('review-helper-for-everything'));
      final badge = tester.getRect(find.byType(CcBadge));
      expect(badge.right, lessThan(text.left));
    });

    testWidgets('reads as one node: "text, badge"', (tester) async {
      final semantics = tester.ensureSemantics();
      await tester.pumpWidget(ccTestApp(badged()));
      expect(
        find.bySemanticsLabel('review-helper-for-everything, Bot'),
        findsOneWidget,
      );
      expect(find.bySemanticsLabel('Bot'), findsNothing);
      semantics.dispose();
    });

    testWidgets('without a badge it is plain text', (tester) async {
      await tester.pumpWidget(
        ccTestApp(const CcBadgedText('ada', badge: null)),
      );
      expect(find.text('ada'), findsOneWidget);
      expect(find.byType(CcBadge), findsNothing);
    });

    testWidgets('sizes to its content in an unbounded row', (tester) async {
      await tester.pumpWidget(
        ccTestApp(
          const Row(
            mainAxisSize: MainAxisSize.min,
            children: [CcBadgedText('ada', badge: 'Bot')],
          ),
        ),
      );
      expect(tester.takeException(), isNull);
    });
  });
}
