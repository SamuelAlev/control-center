import 'package:cc_domain/core/domain/value_objects/forge_host.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pr_reminder.dart';
import 'package:cc_domain/features/pr_review/domain/services/reminder_time_parser.dart';
import 'package:test/test.dart';

void main() {
  // A Wednesday afternoon.
  final now = DateTime(2026, 12, 16, 15, 20, 42);

  DateTime? parse(String text, [DateTime? at]) => parseReminderTime(
    text,
    at ?? now,
    vocabulary: ReminderVocabulary.english,
  );

  group('relative durations', () {
    test('minutes and hours count from the current minute', () {
      expect(parse('30 min'), DateTime(2026, 12, 16, 15, 50));
      expect(parse('in 45 minutes'), DateTime(2026, 12, 16, 16, 5));
      expect(parse('3h'), DateTime(2026, 12, 16, 18, 20));
      expect(parse('an hour'), DateTime(2026, 12, 16, 16, 20));
      expect(parse('in two hours'), DateTime(2026, 12, 16, 17, 20));
      expect(parse('half an hour'), DateTime(2026, 12, 16, 15, 50));
    });

    test('days and weeks keep the time of day', () {
      expect(parse('2 days'), DateTime(2026, 12, 18, 15, 20));
      expect(parse('in 5 weeks'), DateTime(2027, 1, 20, 15, 20));
      expect(parse('1d'), DateTime(2026, 12, 17, 15, 20));
    });

    test('months clamp to the end of a shorter month', () {
      final endOfJanuary = DateTime(2027, 1, 31, 10);
      expect(parse('1 month', endOfJanuary), DateTime(2027, 2, 28, 10));
      expect(parse('in 2 months'), DateTime(2027, 2, 16, 15, 20));
      expect(parse('11 months', endOfJanuary), DateTime(2027, 12, 31, 10));
      expect(parse('13 months', endOfJanuary), isNull);
    });

    test('a count of zero or too far ahead is refused', () {
      expect(parse('0 days'), isNull);
      expect(parse('in 60 weeks'), isNull);
    });
  });

  group('times of day', () {
    test('a time still ahead today is today', () {
      expect(parse('4 pm'), DateTime(2026, 12, 16, 16));
      expect(parse('4:30pm'), DateTime(2026, 12, 16, 16, 30));
      expect(parse('at 17:45'), DateTime(2026, 12, 16, 17, 45));
      expect(parse('evening'), DateTime(2026, 12, 16, 18));
    });

    test('a time that has passed today is tomorrow', () {
      final afterFour = DateTime(2026, 12, 16, 16, 30);
      expect(parse('4 pm', afterFour), DateTime(2026, 12, 17, 16));
      expect(
        parse('4 pm', DateTime(2026, 12, 16, 16)),
        DateTime(2026, 12, 17, 16),
      );
      expect(parse('9am'), DateTime(2026, 12, 17, 9));
      expect(parse('noon'), DateTime(2026, 12, 17, 12));
    });

    test('12 am is midnight and 12 pm is noon', () {
      expect(parse('12am'), DateTime(2026, 12, 17));
      expect(parse('12 pm'), DateTime(2026, 12, 17, 12));
    });

    test('impossible clock times are refused', () {
      expect(parse('13 pm'), isNull);
      expect(parse('25:00'), isNull);
      expect(parse('4:75'), isNull);
    });

    test('today with a passed time is refused, not moved', () {
      expect(parse('today 9am'), isNull);
      expect(parse('today at 6pm'), DateTime(2026, 12, 16, 18));
      expect(parse('today'), isNull);
    });
  });

  group('days', () {
    test('tomorrow is the morning unless a time is given', () {
      expect(parse('tomorrow'), DateTime(2026, 12, 17, 9));
      expect(parse('tomorrow at 4pm'), DateTime(2026, 12, 17, 16));
      expect(parse('Tomorrow 10:15.'), DateTime(2026, 12, 17, 10, 15));
    });

    test('a weekday is its next occurrence after today', () {
      expect(parse('friday'), DateTime(2026, 12, 18, 9));
      expect(parse('mon 2pm'), DateTime(2026, 12, 21, 14));
      expect(parse('next monday'), DateTime(2026, 12, 21, 9));
      expect(parse('on wed'), DateTime(2026, 12, 23, 9));
    });

    test('a weekday named on that weekday is a week away', () {
      final monday = DateTime(2026, 12, 21, 8);
      expect(parse('monday', monday), DateTime(2026, 12, 28, 9));
      expect(parse('next week', monday), DateTime(2026, 12, 28, 9));
    });

    test('next week is the coming Monday morning', () {
      expect(parse('next week'), DateTime(2026, 12, 21, 9));
      expect(parse('next week 11am'), DateTime(2026, 12, 21, 11));
    });

    test('a day crossing a year end', () {
      final newYearsEve = DateTime(2026, 12, 31, 20);
      expect(parse('tomorrow', newYearsEve), DateTime(2027, 1, 1, 9));
      expect(parse('3 days', newYearsEve), DateTime(2027, 1, 3, 20));
    });
  });

  test('nonsense is not a time', () {
    for (final text in [
      '',
      '   ',
      'soon',
      'next',
      'on',
      'lunch',
      '4 parsecs',
    ]) {
      expect(parse(text), isNull, reason: text);
    }
  });

  group('other languages', () {
    ReminderVocabulary vocabulary(
      Map<ReminderWordList, String> lists, {
      List<String> monday = const [],
      List<String> friday = const [],
      List<String> am = const [],
      List<String> pm = const [],
    }) => ReminderVocabulary.fromDelimited(
      list: (key) => lists[key] ?? '-',
      weekdays: [monday, [], [], [], friday, [], []],
      am: am,
      pm: pm,
    );

    DateTime? read(String text, ReminderVocabulary words) =>
        parseReminderTime(text, now, vocabulary: words);

    final german = vocabulary(
      {
        ReminderWordList.relativeMarkers: 'in',
        ReminderWordList.days: 'tag|tage|tagen',
        ReminderWordList.weeks: 'woche|wochen',
        ReminderWordList.months: 'monat|monate|monaten',
        ReminderWordList.one: 'ein|einem|einer',
        ReminderWordList.tomorrow: 'morgen',
        ReminderWordList.morning: 'morgen|morgens',
        ReminderWordList.at: 'um',
        ReminderWordList.clockMarkers: 'uhr',
      },
      friday: ['freitag', 'fr.'],
    );

    test('units are read by meaning, not by their first letter', () {
      final spanish = vocabulary({
        ReminderWordList.relativeMarkers: 'en|dentro de',
        ReminderWordList.months: 'mes|meses',
        ReminderWordList.days: 'día|días|dia|dias',
      });
      expect(read('2 meses', spanish), DateTime(2027, 2, 16, 15, 20));
      expect(read('dentro de 3 días', spanish), DateTime(2026, 12, 19, 15, 20));
      final french = vocabulary({ReminderWordList.days: 'jour|jours|j'});
      expect(read('2 jours', french), DateTime(2026, 12, 18, 15, 20));
    });

    test('inflected forms, lead-ins and hour words', () {
      expect(read('in 2 Tagen', german), DateTime(2026, 12, 18, 15, 20));
      expect(read('in einer Woche', german), DateTime(2026, 12, 23, 15, 20));
      expect(read('16 Uhr', german), DateTime(2026, 12, 16, 16));
      expect(read('um 16:30', german), DateTime(2026, 12, 16, 16, 30));
      expect(read('Freitag um 10 Uhr', german), DateTime(2026, 12, 18, 10));
      expect(read('fr.', german), DateTime(2026, 12, 18, 9));
    });

    test('a word that is both tomorrow and morning is the day first', () {
      expect(read('morgen', german), DateTime(2026, 12, 17, 9));
      expect(read('morgen 16 Uhr', german), DateTime(2026, 12, 17, 16));
      expect(read('16:00 morgen', german), DateTime(2026, 12, 17, 16));
    });

    test('a marker after the duration', () {
      final turkish = vocabulary({
        ReminderWordList.relativeMarkers: 'sonra',
        ReminderWordList.days: 'gün',
        ReminderWordList.weeks: 'hafta',
      });
      expect(read('2 gün sonra', turkish), DateTime(2026, 12, 18, 15, 20));
      expect(read('5 hafta', turkish), DateTime(2027, 1, 20, 15, 20));
    });

    test('scripts without spaces, and a day period before the hour', () {
      final japanese = vocabulary(
        {
          ReminderWordList.relativeMarkers: '後',
          ReminderWordList.days: '日',
          ReminderWordList.weeks: '週間|週',
          ReminderWordList.tomorrow: '明日',
          ReminderWordList.clockMarkers: '時',
        },
        am: ['午前'],
        pm: ['午後'],
      );
      expect(read('2日後', japanese), DateTime(2026, 12, 18, 15, 20));
      expect(read('5週間後', japanese), DateTime(2027, 1, 20, 15, 20));
      expect(read('午後4時', japanese), DateTime(2026, 12, 16, 16));
      expect(read('明日16時', japanese), DateTime(2026, 12, 17, 16));
      expect(read('明日　午前１０時', japanese), DateTime(2026, 12, 17, 10));
    });

    test('digits of other scripts and spelled-out day periods', () {
      final arabic = vocabulary(
        {
          ReminderWordList.relativeMarkers: 'بعد',
          ReminderWordList.days: 'يوم|أيام|ايام',
        },
        am: ['ص'],
        pm: ['م'],
      );
      expect(read('بعد ٣ أيام', arabic), DateTime(2026, 12, 19, 15, 20));
      expect(read('٤ م', arabic), DateTime(2026, 12, 16, 16));
      final spanish = vocabulary({}, am: ['a.\u00a0m.'], pm: ['p.\u00a0m.']);
      expect(read('4 p. m.', spanish), DateTime(2026, 12, 16, 16));
      expect(read('4 pm', spanish), DateTime(2026, 12, 16, 16));
    });

    test('English is read beside every language', () {
      expect(read('2 days', german), DateTime(2026, 12, 18, 15, 20));
      expect(read('tomorrow at 4pm', german), DateTime(2026, 12, 17, 16));
    });

    test('a word that only starts with a known one is not read', () {
      expect(read('2 tagebuch', german), isNull);
      expect(read('uhr', german), isNull);
    });
  });

  group('presets', () {
    DateTime preset(ReminderPreset p, [DateTime? at]) =>
        reminderPresetTime(p, at ?? now);

    test('resolve against the wall clock', () {
      expect(preset(ReminderPreset.inAnHour), DateTime(2026, 12, 16, 16, 20));
      expect(
        preset(ReminderPreset.inThreeHours),
        DateTime(2026, 12, 16, 18, 20),
      );
      expect(preset(ReminderPreset.tomorrowMorning), DateTime(2026, 12, 17, 9));
      expect(preset(ReminderPreset.nextWeek), DateTime(2026, 12, 21, 9));
      expect(preset(ReminderPreset.nextMonth), DateTime(2027, 1, 16, 9));
    });

    test('next week on a Monday is the following Monday', () {
      expect(
        preset(ReminderPreset.nextWeek, DateTime(2026, 12, 21, 7)),
        DateTime(2026, 12, 28, 9),
      );
    });

    test('next month from the 31st clamps', () {
      expect(
        preset(ReminderPreset.nextMonth, DateTime(2027, 3, 31, 12)),
        DateTime(2027, 4, 30, 9),
      );
    });
  });

  group('PrReminder', () {
    PrReminder reminder({
      String repo = 'acme/shop-ui',
      int number = 7,
      String user = 'u1',
    }) => PrReminder(
      id: 'r1',
      workspaceId: 'ws1',
      userId: user,
      forge: ForgeHost.github,
      repoFullName: repo,
      prNumber: number,
      prTitle: 'Add a cart',
      remindAt: DateTime.utc(2027),
      createdAt: DateTime.utc(2026),
    );

    test('validates its identity', () {
      expect(() => reminder(repo: 'shop-ui'), throwsArgumentError);
      expect(() => reminder(repo: 'acme/'), throwsArgumentError);
      expect(() => reminder(number: 0), throwsArgumentError);
      expect(() => reminder(user: ''), throwsArgumentError);
      expect(
        reminder(repo: 'group/sub/project').repoFullName,
        'group/sub/project',
      );
    });

    test('has value equality', () {
      expect(reminder(), reminder());
      expect(reminder().hashCode, reminder().hashCode);
      expect(reminder(number: 8), isNot(reminder()));
    });
  });
}
