/// Reading an amount a person typed, in any script.
///
/// A keyboard set to Persian, Arabic, Urdu, Hindi, Thai or a full-width
/// layout types its own digits; a field that accepts only ASCII digits takes
/// nothing from it. [ccParseDecimalUnits] maps every decimal digit to its
/// value and reads the separators the caller's locale uses.
library;

/// The first code point (the digit zero) of each block of ten decimal
/// digits Unicode defines in the Basic Multilingual Plane (general category
/// Nd), ASCII included.
const List<int> _digitZeros = [
  0x0030, 0x0660, 0x06F0, 0x07C0, 0x0966, 0x09E6, 0x0A66, 0x0AE6, //
  0x0B66, 0x0BE6, 0x0C66, 0x0CE6, 0x0D66, 0x0DE6, 0x0E50, 0x0ED0,
  0x0F20, 0x1040, 0x1090, 0x17E0, 0x1810, 0x1946, 0x19D0, 0x1A80,
  0x1A90, 0x1B50, 0x1BB0, 0x1C40, 0x1C50, 0xA620, 0xA8D0, 0xA900,
  0xA9D0, 0xA9F0, 0xAA50, 0xABF0, 0xFF10,
];

/// The value of [rune] when it is a decimal digit of any script, else null.
int? ccDigitValue(int rune) {
  for (final zero in _digitZeros) {
    if (rune >= zero && rune < zero + 10) {
      return rune - zero;
    }
  }
  return null;
}

/// Whitespace a locale may group digits with (a space, a no-break space, a
/// narrow no-break space, a thin space).
const Set<int> _spaceGroupSeparators = {0x0020, 0x00A0, 0x202F, 0x2009};

/// Reads [raw] as a non-negative decimal amount and returns it in units of
/// `10^-fractionDigits` (micro-units for six): `"2.5"` with six fraction
/// digits is `2500000`. Exact: nothing is rounded.
///
/// Digits of any script count. [decimalSeparator] and [groupSeparator] are
/// the locale's; the Arabic decimal and thousands separators (U+066B,
/// U+066C) always count as such, and a space-like group separator matches any
/// space-like character. Returns null for empty text, a sign, a second
/// decimal separator, more than [fractionDigits] digits after it, more than
/// [maxIntegerDigits] before it, or any other character.
int? ccParseDecimalUnits(
  String raw, {
  required String decimalSeparator,
  required String groupSeparator,
  int fractionDigits = 6,
  int maxIntegerDigits = 12,
}) {
  final text = raw.trim();
  if (text.isEmpty) {
    return null;
  }
  final decimalRunes = {...decimalSeparator.runes, 0x066B};
  final groupRunes = {
    ...groupSeparator.runes,
    0x066C,
    if (groupSeparator.runes.any(_spaceGroupSeparators.contains))
      ..._spaceGroupSeparators,
  }..removeAll(decimalRunes);
  final whole = StringBuffer();
  final fraction = StringBuffer();
  var inFraction = false;
  for (final rune in text.runes) {
    final digit = ccDigitValue(rune);
    if (digit != null) {
      (inFraction ? fraction : whole).write(digit);
    } else if (decimalRunes.contains(rune) && !inFraction) {
      inFraction = true;
    } else if (groupRunes.contains(rune) && !inFraction) {
      continue;
    } else {
      return null;
    }
  }
  final integer = whole.toString().replaceFirst(RegExp('^0+(?=.)'), '');
  if (integer.isEmpty && fraction.isEmpty) {
    return null;
  }
  if (integer.length > maxIntegerDigits ||
      fraction.length > fractionDigits) {
    return null;
  }
  final digits =
      (integer.isEmpty ? '0' : integer) +
      fraction.toString().padRight(fractionDigits, '0');
  return int.parse(digits);
}
