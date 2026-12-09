import 'package:cc_domain/features/pr_review/domain/value_objects/diff_overflow_mode.dart';
import 'package:control_center/core/providers/storage_providers.dart';
import 'package:control_center/core/theme/font_settings.dart';
import 'package:control_center/features/pr_review/providers/diff_view_settings_provider.dart';
import 'package:control_center/features/settings/presentation/widgets/kit/settings_kit.dart';
import 'package:control_center/features/settings/presentation/widgets/sections/general/typography_diff_specimen.dart';
import 'package:control_center/features/settings/presentation/widgets/sections/general/typography_font_specimens.dart';
import 'package:control_center/features/settings/presentation/widgets/sections/general/typography_section.dart';
import 'package:control_center/features/settings/presentation/widgets/sections/general/typography_terminal_specimen.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../../../helpers/test_wrap.dart';

Future<ProviderContainer> _pump(
  WidgetTester tester, {
  TextDirection? textDirection,
}) async {
  tester.view.physicalSize = const Size(1100, 1600);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        appPreferencesProvider.overrideWithValue(AppPreferences.inMemory()),
      ],
      child: testWrap(
        const SingleChildScrollView(child: TypographySection()),
        textDirection: textDirection,
      ),
    ),
  );
  await tester.pump();
  return ProviderScope.containerOf(
    tester.element(find.byType(TypographySection)),
  );
}

/// The style of the first span [specimen] sets its code in.
TextStyle _codeStyle(WidgetTester tester, Type specimen) {
  final rich = tester.widget<RichText>(
    find
        .descendant(of: find.byType(specimen), matching: find.byType(RichText))
        .last,
  );
  // The root span carries the ambient default style; the specimen's own
  // style is on the first styled span below it.
  TextStyle? firstStyle(InlineSpan span) {
    if (span.style != null) {
      return span.style;
    }
    for (final child in (span as TextSpan).children ?? const <InlineSpan>[]) {
      final style = firstStyle(child);
      if (style != null) {
        return style;
      }
    }
    return null;
  }

  return firstStyle((rich.text as TextSpan).children!.first)!;
}

void main() {
  testWidgets('the code specimen follows the ligatures toggle', (tester) async {
    await _pump(tester);
    expect(
      _codeStyle(tester, CodeFontSpecimen).fontFeatures,
      contains(const FontFeature.enable('liga')),
    );
    expect(
      _codeStyle(tester, DiffSpecimen).fontFeatures,
      contains(const FontFeature.enable('liga')),
    );

    await tester.tap(
      find.widgetWithText(SettingsToggle, 'Code font ligatures'),
    );
    await tester.pump();

    expect(
      _codeStyle(tester, CodeFontSpecimen).fontFeatures,
      contains(const FontFeature.disable('liga')),
    );
    expect(
      _codeStyle(tester, DiffSpecimen).fontFeatures,
      contains(const FontFeature.disable('liga')),
    );
  });

  testWidgets('the specimens follow the chosen fonts', (tester) async {
    final container = await _pump(tester);
    final notifier = container.read(fontSettingsProvider.notifier);

    await notifier.setAppFont(const FontSelection(family: 'Inter'));
    await notifier.setCodeFont(const FontSelection(family: 'JetBrains Mono'));
    await tester.pump();

    final heading = tester.widget<Text>(
      find.descendant(
        of: find.byType(AppFontSpecimen),
        matching: find.text('Pull request ready for review'),
      ),
    );
    expect(heading.style!.fontFamily, 'Inter');
    expect(_codeStyle(tester, CodeFontSpecimen).fontFamily, 'JetBrains Mono');
    expect(_codeStyle(tester, DiffSpecimen).fontFamily, 'JetBrains Mono');
    expect(_codeStyle(tester, TerminalSpecimen).fontFamily, 'JetBrains Mono');
  });

  testWidgets('the terminal never forms ligatures, like the real one', (
    tester,
  ) async {
    await _pump(tester);
    expect(
      _codeStyle(tester, TerminalSpecimen).fontFeatures,
      contains(const FontFeature.disable('liga')),
    );
  });

  testWidgets('the diff specimen wraps or scrolls its long line', (
    tester,
  ) async {
    final container = await _pump(tester);
    final longLine = find.textContaining('session.ready', findRichText: true);

    expect(find.byKey(const ValueKey('diff-specimen-wrap')), findsOneWidget);
    expect(tester.getSize(longLine).height, greaterThan(18 * 1.5));

    container
        .read(diffOverflowModeProvider.notifier)
        .setMode(DiffOverflowMode.scroll);
    await tester.pump();

    expect(find.byKey(const ValueKey('diff-specimen-scroll')), findsOneWidget);
    expect(tester.getSize(longLine).height, lessThanOrEqualTo(18 + 0.5));
    final scrollable = tester.widget<Scrollable>(
      find.descendant(
        of: find.byType(DiffSpecimen),
        matching: find.byType(Scrollable),
      ),
    );
    expect(scrollable.axisDirection, AxisDirection.right);
  });

  testWidgets('code, diff and terminal stay left to right under RTL', (
    tester,
  ) async {
    await _pump(tester, textDirection: TextDirection.rtl);

    TextDirection directionOf(Finder finder) =>
        Directionality.of(tester.element(finder.first));

    expect(
      directionOf(find.textContaining('pr.checks', findRichText: true)),
      TextDirection.ltr,
    );
    expect(
      directionOf(find.textContaining('session.ready', findRichText: true)),
      TextDirection.ltr,
    );
    expect(
      directionOf(find.textContaining('git status', findRichText: true)),
      TextDirection.ltr,
    );
    // The human sample around them mirrors.
    expect(
      directionOf(find.text('Pull request ready for review')),
      TextDirection.rtl,
    );
  });
}
