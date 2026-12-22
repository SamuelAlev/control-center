import 'package:cc_remote/format.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  Future<int? Function(String)> parserIn(
    WidgetTester tester,
    Locale locale,
  ) async {
    late BuildContext context;
    await tester.pumpWidget(
      Localizations(
        locale: locale,
        delegates: const [DefaultWidgetsLocalizations.delegate],
        child: Builder(
          builder: (c) {
            context = c;
            return const SizedBox.shrink();
          },
        ),
      ),
    );
    return (String raw) => parseBudgetMicros(context, raw);
  }

  testWidgets('a budget typed with Persian or Arabic digits is read', (
    tester,
  ) async {
    final fa = await parserIn(tester, const Locale('fa'));
    expect(fa('۲۵'), 25000000);
    expect(fa('۲٫۵'), 2500000);
    expect(fa('25'), 25000000);
    final ar = await parserIn(tester, const Locale('ar'));
    expect(ar('٢٥'), 25000000);
  });

  testWidgets("follows the locale's separators and never rounds", (
    tester,
  ) async {
    final de = await parserIn(tester, const Locale('de'));
    expect(de('1.000,25'), 1000250000);
    expect(de('2,555'), isNull);
    final en = await parserIn(tester, const Locale('en'));
    expect(en('2.50'), 2500000);
    expect(en('0'), isNull);
    expect(en('-3'), isNull);
    expect(en('12345678'), isNull);
  });
}
