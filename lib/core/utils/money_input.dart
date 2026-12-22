import 'package:cc_domain/core/domain/value_objects/money.dart';
import 'package:cc_ui/cc_ui.dart' show ccParseDecimalUnits;
import 'package:intl/intl.dart';

/// Reads an amount of dollars a person typed in [locale] into micro-dollars
/// (1 USD = 1,000,000): digits of any script and the locale's decimal and
/// group separators count, up to six decimals. Exact, never rounded; null
/// when the text is not an amount.
int? parseDollarMicros(String raw, {required String locale}) {
  final symbols = NumberFormat.decimalPattern(locale).symbols;
  return ccParseDecimalUnits(
    raw,
    decimalSeparator: symbols.DECIMAL_SEP,
    groupSeparator: symbols.GROUP_SEP,
  );
}

/// [micros] as the text of a dollars field in [locale]: the amount as
/// stored, with every decimal it has and none it lacks. A cap of 2.5 dollars
/// reads 2.5, never 3. [parseDollarMicros] reads it back to [micros].
String dollarFieldText(int micros, {required String locale}) {
  final format = NumberFormat.decimalPattern(locale)
    ..minimumFractionDigits = 0
    ..maximumFractionDigits = 6;
  return format.format(micros / microsPerDollar);
}
