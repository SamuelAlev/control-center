import 'package:cc_domain/features/pr_review/domain/services/reminder_time_parser.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:intl/date_symbols.dart';
import 'package:intl/intl.dart';

final Expando<ReminderVocabulary> _cache = Expando('reminderVocabulary');

/// The words the Remind me field reads in the app's language: the typed-input
/// lists its translation carries, with the weekday names and day-period
/// markers the platform already knows for [locale].
ReminderVocabulary reminderVocabularyOf(AppLocalizations l10n, String locale) =>
    _cache[l10n] ??= reminderVocabularyFrom(
      list: (list) => switch (list) {
        ReminderWordList.relativeMarkers => l10n.prReminderInputRelativeMarkers,
        ReminderWordList.minutes => l10n.prReminderInputMinutes,
        ReminderWordList.hours => l10n.prReminderInputHours,
        ReminderWordList.days => l10n.prReminderInputDays,
        ReminderWordList.weeks => l10n.prReminderInputWeeks,
        ReminderWordList.months => l10n.prReminderInputMonths,
        ReminderWordList.one => l10n.prReminderInputOne,
        ReminderWordList.today => l10n.prReminderInputToday,
        ReminderWordList.tomorrow => l10n.prReminderInputTomorrow,
        ReminderWordList.nextWeek => l10n.prReminderInputNextWeek,
        ReminderWordList.weekdayLeadIns => l10n.prReminderInputWeekdayLeadIns,
        ReminderWordList.at => l10n.prReminderInputAt,
        ReminderWordList.clockMarkers => l10n.prReminderInputClockMarkers,
        ReminderWordList.noon => l10n.prReminderInputNoon,
        ReminderWordList.midnight => l10n.prReminderInputMidnight,
        ReminderWordList.morning => l10n.prReminderInputMorning,
        ReminderWordList.afternoon => l10n.prReminderInputAfternoon,
        ReminderWordList.evening => l10n.prReminderInputEvening,
      },
      symbols: DateFormat(null, locale).dateSymbols,
    );

/// A vocabulary from the delimited [list] of each [ReminderWordList] and the
/// date [symbols] of the same language.
ReminderVocabulary reminderVocabularyFrom({
  required String Function(ReminderWordList list) list,
  required DateSymbols symbols,
}) {
  // The symbol lists start on Sunday; the vocabulary starts on Monday.
  List<String> names(int weekday) {
    final index = weekday % 7;
    return [
      symbols.WEEKDAYS[index],
      symbols.STANDALONEWEEKDAYS[index],
      symbols.SHORTWEEKDAYS[index],
      symbols.STANDALONESHORTWEEKDAYS[index],
    ];
  }

  return ReminderVocabulary.fromDelimited(
    list: list,
    weekdays: [for (var day = 1; day <= 7; day++) names(day)],
    am: [symbols.AMPMS[0]],
    pm: [symbols.AMPMS[1]],
  );
}
