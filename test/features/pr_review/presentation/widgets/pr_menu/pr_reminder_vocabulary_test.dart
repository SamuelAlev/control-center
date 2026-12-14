import 'dart:convert';
import 'dart:io';

import 'package:cc_domain/features/pr_review/domain/services/reminder_time_parser.dart';
import 'package:control_center/features/pr_review/presentation/widgets/pr_menu/pr_reminder_vocabulary.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:intl/intl.dart';

Map<String, String> _strings(String locale) {
  final file = File('lib/l10n/app_$locale.arb');
  return {
    for (final entry in (jsonDecode(file.readAsStringSync()) as Map).entries)
      if (entry.value is String) entry.key as String: entry.value as String,
  };
}

/// The strings a person sees in [locale]: a regional file over its language's
/// file, as gen-l10n resolves them.
Map<String, String> _resolved(String locale) {
  final language = locale.split('_').first;
  return {
    ..._strings('en'),
    if (language != locale) ..._strings(language),
    ..._strings(locale),
  };
}

String _key(ReminderWordList list) =>
    'prReminderInput${list.name[0].toUpperCase()}${list.name.substring(1)}';

void main() {
  // A Wednesday afternoon.
  final now = DateTime(2026, 12, 16, 15, 20, 42);
  final locales = [
    for (final file in Directory('lib/l10n').listSync().whereType<File>())
      if (file.path.endsWith('.arb'))
        file.uri.pathSegments.last
            .replaceFirst('app_', '')
            .replaceFirst('.arb', ''),
  ]..sort();

  setUpAll(initializeDateFormatting);

  test('every language is covered', () {
    expect(locales.length, greaterThan(30));
  });

  for (final locale in locales) {
    group(locale, () {
      late Map<String, String> strings;
      late ReminderVocabulary vocabulary;

      setUp(() {
        strings = _resolved(locale);
        vocabulary = reminderVocabularyFrom(
          list: (list) => strings[_key(list)]!,
          symbols: DateFormat(null, locale).dateSymbols,
        );
      });

      DateTime? read(String text) =>
          parseReminderTime(text, now, vocabulary: vocabulary);

      test('the examples its hint shows are times the field reads', () {
        expect(
          read(strings['prReminderExampleClock']!),
          DateTime(2026, 12, 16, 16),
          reason: strings['prReminderExampleClock'],
        );
        expect(
          read(strings['prReminderExampleDays']!),
          DateTime(2026, 12, 18, 15, 20),
          reason: strings['prReminderExampleDays'],
        );
        expect(
          read(strings['prReminderExampleWeeks']!),
          DateTime(2027, 1, 20, 15, 20),
          reason: strings['prReminderExampleWeeks'],
        );
      });

      test('its own words for a day are read', () {
        final symbols = DateFormat(null, locale).dateSymbols;
        expect(
          read(symbols.STANDALONEWEEKDAYS[DateTime.friday]),
          DateTime(2026, 12, 18, 9),
          reason: symbols.STANDALONEWEEKDAYS[DateTime.friday],
        );
        final tomorrow = strings[_key(ReminderWordList.tomorrow)]!
            .split('|')
            .first;
        expect(read(tomorrow), DateTime(2026, 12, 17, 9), reason: tomorrow);
      });

      test('English is still read', () {
        expect(read('4 pm'), DateTime(2026, 12, 16, 16));
        expect(read('2 days'), DateTime(2026, 12, 18, 15, 20));
        expect(read('in 5 weeks'), DateTime(2027, 1, 20, 15, 20));
        expect(read('tomorrow at 10:30'), DateTime(2026, 12, 17, 10, 30));
      });

      test('no word list is left empty by mistake', () {
        for (final list in ReminderWordList.values) {
          final value = strings[_key(list)]!;
          expect(value.trim(), isNotEmpty, reason: _key(list));
          expect(value, isNot(contains(' |')), reason: _key(list));
          expect(value, isNot(contains('| ')), reason: _key(list));
        }
      });
    });
  }
}
