import 'package:cc_ui/cc_ui.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  int? en(String raw) =>
      ccParseDecimalUnits(raw, decimalSeparator: '.', groupSeparator: ',');

  test('reads ASCII amounts exactly, in micro-units', () {
    expect(en('25'), 25000000);
    expect(en(' 2.5 '), 2500000);
    expect(en('1,000'), 1000000000);
    expect(en('0.000001'), 1);
    expect(en('.5'), 500000);
  });

  test('reads Persian, Arabic-Indic, Devanagari and full-width digits', () {
    expect(en('۲۵'), 25000000); // Persian
    expect(en('٢٥'), 25000000); // Arabic-Indic
    expect(en('२५'), 25000000); // Devanagari
    expect(en('２５'), 25000000); // full width
    expect(en('۱۰۰۰٫۵'), 1000500000); // Arabic decimal separator
    expect(en('۱٬۰۰۰'), 1000000000); // Arabic thousands separator
  });

  test("follows the locale's separators", () {
    int? de(String raw) =>
        ccParseDecimalUnits(raw, decimalSeparator: ',', groupSeparator: '.');
    expect(de('1.000,25'), 1000250000);
    expect(de('2,5'), 2500000);
    int? fr(String raw) => ccParseDecimalUnits(
      raw,
      decimalSeparator: ',',
      groupSeparator: ' ',
    );
    expect(fr('1 000,5'), 1000500000);
    expect(fr('1 000'), 1000000000);
  });

  test('refuses what is not an amount, never rounding', () {
    for (final raw in ['', ' ', '-5', '+5', '1.2.3', '5\$', 'abc', ',', '.']) {
      expect(en(raw), isNull, reason: raw);
    }
    expect(en('0.0000001'), isNull);
    expect(en('1234567890123'), isNull);
    expect(
      ccParseDecimalUnits(
        '2.555',
        decimalSeparator: '.',
        groupSeparator: ',',
        fractionDigits: 2,
      ),
      isNull,
    );
  });

  test('maps a digit of any script to its value', () {
    expect(ccDigitValue('7'.runes.single), 7);
    expect(ccDigitValue('۷'.runes.single), 7);
    expect(ccDigitValue('x'.runes.single), isNull);
  });
}
