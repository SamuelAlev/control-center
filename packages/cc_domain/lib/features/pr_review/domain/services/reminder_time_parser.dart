import 'package:cc_domain/features/pr_review/domain/entities/pr_reminder.dart';

/// The fixed "Remind me" choices, each resolved against the person's own
/// wall clock.
enum ReminderPreset {
  /// An hour from now.
  inAnHour,

  /// Three hours from now.
  inThreeHours,

  /// Tomorrow at 9:00.
  tomorrowMorning,

  /// The coming Monday at 9:00 (a week on, when today is Monday).
  nextWeek,

  /// The same day next month at 9:00 (its last day when it has fewer days).
  nextMonth,
}

/// The hour a day-level reminder lands on when no time is given.
const int reminderMorningHour = 9;

/// When [preset] fires, read against [now] in the person's local time.
///
/// Day-level presets are built from calendar fields, not by adding 24-hour
/// days, so a daylight-saving change does not move them off 9:00.
DateTime reminderPresetTime(ReminderPreset preset, DateTime now) {
  final base = _toMinute(now);
  return switch (preset) {
    ReminderPreset.inAnHour => base.add(const Duration(hours: 1)),
    ReminderPreset.inThreeHours => base.add(const Duration(hours: 3)),
    ReminderPreset.tomorrowMorning => _dayAt(now, 1, reminderMorningHour, 0),
    ReminderPreset.nextWeek => _dayAt(
      now,
      _daysUntil(now, DateTime.monday),
      reminderMorningHour,
      0,
    ),
    ReminderPreset.nextMonth => _addMonths(
      DateTime(now.year, now.month, now.day, reminderMorningHour),
      1,
    ),
  };
}

/// The word lists a language supplies so a typed reminder time can be read
/// in it. Each is the forms a person types, not display text.
enum ReminderWordList {
  /// Words that wrap a duration on either side: "in", "dans", "через", "後".
  relativeMarkers,

  /// Every typed form of "minute", abbreviations and inflections included.
  minutes,

  /// Every typed form of "hour".
  hours,

  /// Every typed form of "day".
  days,

  /// Every typed form of "week".
  weeks,

  /// Every typed form of "month".
  months,

  /// Words that stand for the number one before a unit: "a", "an", "one".
  one,

  /// "today".
  today,

  /// "tomorrow".
  tomorrow,

  /// "next week".
  nextWeek,

  /// Words that may precede a weekday name: "next", "on".
  weekdayLeadIns,

  /// Words that may precede a clock time: "at", "um", "à".
  at,

  /// Words that may follow the hour of a clock time: "o'clock", "Uhr", "時".
  clockMarkers,

  /// 12:00.
  noon,

  /// 0:00.
  midnight,

  /// The morning, [reminderMorningHour]:00.
  morning,

  /// The afternoon, 14:00.
  afternoon,

  /// The evening, 18:00.
  evening,
}

/// What a typed word can mean to the parser.
enum _Kind {
  marker,
  unit,
  number,
  halfHour,
  today,
  tomorrow,
  nextWeek,
  weekdayLead,
  weekday,
  at,
  clockMarker,
  dayPart,
  am,
  pm,
}

typedef _Meaning = (_Kind kind, int value);

const int _unitMinute = 0;
const int _unitHour = 1;
const int _unitDay = 2;
const int _unitWeek = 3;
const int _unitMonth = 4;

/// The words one language uses for typed reminder times.
///
/// [parseReminderTime] reads a text with the vocabulary it is given and with
/// [ReminderVocabulary.english], so English input works in every language.
class ReminderVocabulary {
  /// Builds a vocabulary from typed word forms.
  ///
  /// [weekdays] holds seven lists, Monday first. [numberWords] maps a typed
  /// number word to its value and [halfHour] lists the phrases for thirty
  /// minutes from now.
  ReminderVocabulary({
    required Map<ReminderWordList, List<String>> words,
    required List<List<String>> weekdays,
    required List<String> am,
    required List<String> pm,
    Map<String, int> numberWords = const {},
    List<String> halfHour = const [],
  }) : _meanings = {} {
    if (weekdays.length != 7) {
      throw ArgumentError.value(weekdays.length, 'weekdays', 'needs 7 lists');
    }
    for (final list in ReminderWordList.values) {
      final meaning = _meaningOf(list);
      for (final word in words[list] ?? const <String>[]) {
        _add(word, meaning);
      }
    }
    for (var day = 0; day < 7; day++) {
      for (final name in weekdays[day]) {
        _add(name, (_Kind.weekday, day + 1));
      }
    }
    for (final entry in numberWords.entries) {
      _add(entry.key, (_Kind.number, entry.value));
    }
    for (final phrase in halfHour) {
      _add(phrase, (_Kind.halfHour, 0));
    }
    for (final marker in am) {
      _addMeridiem(marker, (_Kind.am, 0));
    }
    for (final marker in pm) {
      _addMeridiem(marker, (_Kind.pm, 0));
    }
    _seal();
  }

  /// Builds a vocabulary from delimited lists, one string per
  /// [ReminderWordList], its forms separated by `|`. A list that is only `-`
  /// is empty: the language has no such word.
  factory ReminderVocabulary.fromDelimited({
    required String Function(ReminderWordList list) list,
    required List<List<String>> weekdays,
    required List<String> am,
    required List<String> pm,
  }) => ReminderVocabulary(
    words: {
      for (final key in ReminderWordList.values)
        key: [
          for (final word in list(key).split('|'))
            if (word.trim().isNotEmpty && word.trim() != '-') word,
        ],
    },
    weekdays: weekdays,
    am: am,
    pm: pm,
  );

  ReminderVocabulary._merged(ReminderVocabulary a, ReminderVocabulary b)
    : _meanings = {} {
    for (final source in [a, b]) {
      for (final entry in source._meanings.entries) {
        for (final meaning in entry.value) {
          _add(entry.key, meaning);
        }
      }
    }
    _seal();
  }

  /// The English vocabulary, accepted alongside every other.
  static final ReminderVocabulary english = ReminderVocabulary(
    words: const {
      ReminderWordList.relativeMarkers: ['in'],
      ReminderWordList.minutes: ['m', 'min', 'mins', 'minute', 'minutes'],
      ReminderWordList.hours: ['h', 'hr', 'hrs', 'hour', 'hours'],
      ReminderWordList.days: ['d', 'day', 'days'],
      ReminderWordList.weeks: ['w', 'wk', 'wks', 'week', 'weeks'],
      ReminderWordList.months: ['mo', 'mos', 'month', 'months'],
      ReminderWordList.one: ['a', 'an', 'one'],
      ReminderWordList.today: ['today'],
      ReminderWordList.tomorrow: ['tomorrow', 'tmrw', 'tmr'],
      ReminderWordList.nextWeek: ['next week'],
      ReminderWordList.weekdayLeadIns: ['next', 'on'],
      ReminderWordList.at: ['at'],
      ReminderWordList.clockMarkers: ["o'clock"],
      ReminderWordList.noon: ['noon', 'midday'],
      ReminderWordList.midnight: ['midnight'],
      ReminderWordList.morning: ['morning', 'in the morning'],
      ReminderWordList.afternoon: ['afternoon', 'in the afternoon'],
      ReminderWordList.evening: ['evening', 'in the evening', 'tonight'],
    },
    weekdays: const [
      ['monday', 'mon'],
      ['tuesday', 'tue', 'tues'],
      ['wednesday', 'wed'],
      ['thursday', 'thu', 'thur', 'thurs'],
      ['friday', 'fri'],
      ['saturday', 'sat'],
      ['sunday', 'sun'],
    ],
    am: const ['am', 'a', 'a.m'],
    pm: const ['pm', 'p', 'p.m'],
    numberWords: const {
      'two': 2,
      'three': 3,
      'four': 4,
      'five': 5,
      'six': 6,
      'seven': 7,
      'eight': 8,
      'nine': 9,
      'ten': 10,
      'eleven': 11,
      'twelve': 12,
    },
    halfHour: const ['half an hour', 'in half an hour'],
  );

  final Map<String, List<_Meaning>> _meanings;

  /// Every known phrase, longest first, so the reader takes "next week"
  /// before "next".
  late final List<String> _phrases;

  /// This vocabulary with the English one beside it.
  late final ReminderVocabulary _withEnglish = identical(this, english)
      ? this
      : ReminderVocabulary._merged(this, english);

  static _Meaning _meaningOf(ReminderWordList list) => switch (list) {
    ReminderWordList.relativeMarkers => (_Kind.marker, 0),
    ReminderWordList.minutes => (_Kind.unit, _unitMinute),
    ReminderWordList.hours => (_Kind.unit, _unitHour),
    ReminderWordList.days => (_Kind.unit, _unitDay),
    ReminderWordList.weeks => (_Kind.unit, _unitWeek),
    ReminderWordList.months => (_Kind.unit, _unitMonth),
    ReminderWordList.one => (_Kind.number, 1),
    ReminderWordList.today => (_Kind.today, 0),
    ReminderWordList.tomorrow => (_Kind.tomorrow, 0),
    ReminderWordList.nextWeek => (_Kind.nextWeek, 0),
    ReminderWordList.weekdayLeadIns => (_Kind.weekdayLead, 0),
    ReminderWordList.at => (_Kind.at, 0),
    ReminderWordList.clockMarkers => (_Kind.clockMarker, 0),
    ReminderWordList.noon => (_Kind.dayPart, 12),
    ReminderWordList.midnight => (_Kind.dayPart, 0),
    ReminderWordList.morning => (_Kind.dayPart, reminderMorningHour),
    ReminderWordList.afternoon => (_Kind.dayPart, 14),
    ReminderWordList.evening => (_Kind.dayPart, 18),
  };

  void _add(String word, _Meaning meaning) {
    final folded = _fold(word).replaceAll(_trailingPunctuation, '');
    if (folded.isEmpty) {
      return;
    }
    final known = _meanings.putIfAbsent(folded, () => []);
    if (!known.contains(meaning)) {
      known.add(meaning);
    }
  }

  /// A day-period marker as the platform spells it ("a. m.", "PM") and as it
  /// is typed ("am").
  void _addMeridiem(String marker, _Meaning meaning) {
    _add(marker, meaning);
    _add(_fold(marker).replaceAll(RegExp(r'[.\s]'), ''), meaning);
  }

  void _seal() {
    _phrases = _meanings.keys.toList()
      ..sort((a, b) => b.length.compareTo(a.length));
  }
}

/// Reads a typed reminder time ("4 pm", "2 days", "in 5 weeks", "tomorrow",
/// "friday 10:30", "next week") against [now], the person's local time.
///
/// The text is read with [vocabulary], the words of the person's language,
/// and with English beside it. Returns null when the text is not understood,
/// or when it names a time that is not after [now] or further ahead than
/// [maxPrReminderLead]. A bare time of day that has passed today means
/// tomorrow; a weekday means its next occurrence after today, so "monday" on
/// a Monday is a week away.
DateTime? parseReminderTime(
  String input,
  DateTime now, {
  required ReminderVocabulary vocabulary,
}) {
  final text = _fold(input).replaceAll(_trailingPunctuation, '').trim();
  if (text.isEmpty) {
    return null;
  }
  final pieces = _read(text, vocabulary._withEnglish);
  if (pieces == null || pieces.isEmpty) {
    return null;
  }
  final result = _relative(pieces, now) ?? _dayAndTime(pieces, now);
  if (result == null ||
      !result.isAfter(now) ||
      result.isAfter(now.add(maxPrReminderLead))) {
    return null;
  }
  return result;
}

final RegExp _trailingPunctuation = RegExp(r'[.,!،。！、\s]+$');

/// Marks that carry no meaning in typed text: bidi controls and isolates.
final RegExp _invisible = RegExp(
  r'[\u200e\u200f\u202a-\u202e\u2066-\u2069\ufeff]',
);

/// The zero of each digit set a person may type instead of ASCII digits:
/// Arabic-Indic, Persian, Thai and full-width.
const List<int> _digitZeros = [0x0660, 0x06f0, 0x0e50, 0xff10];

/// [text] in the one form both typed input and vocabulary words are compared
/// in: lower case, ASCII digits, single spaces.
String _fold(String text) {
  final buffer = StringBuffer();
  for (final rune in text.replaceAll(_invisible, '').runes) {
    var mapped = rune;
    for (final zero in _digitZeros) {
      if (rune >= zero && rune <= zero + 9) {
        mapped = 0x30 + rune - zero;
      }
    }
    if (mapped == 0xff1a) {
      mapped = 0x3a; // A full-width colon.
    }
    buffer.writeCharCode(mapped);
  }
  return buffer
      .toString()
      .toLowerCase()
      .replaceAll(RegExp(r'[\s\u3000]+'), ' ')
      .trim();
}

/// One read unit of the text: a number, or a known word with what it can
/// mean.
class _Piece {
  const _Piece.number(int this.value, this.minute) : meanings = const [];
  const _Piece.word(this.meanings) : value = null, minute = null;

  /// The number, or null for a word.
  final int? value;

  /// The minutes of a clock number such as "10:30".
  final int? minute;

  final List<_Meaning> meanings;

  bool get isNumber => value != null;

  bool has(_Kind kind) => meanings.any((m) => m.$1 == kind);

  int? valueOf(_Kind kind) {
    for (final meaning in meanings) {
      if (meaning.$1 == kind) {
        return meaning.$2;
      }
    }
    return null;
  }
}

final RegExp _clockNumber = RegExp(r'(\d{1,2})[:.h](\d{2})(?!\d)');
final RegExp _plainNumber = RegExp(r'\d+');
final RegExp _letter = RegExp(r'[\p{L}\p{M}]', unicode: true);

/// Scripts written without spaces between words, where a known word may be
/// followed directly by the next one.
final RegExp _unspaced = RegExp(
  r'[\p{Script=Han}\p{Script=Hiragana}\p{Script=Katakana}'
  r'\p{Script=Hangul}\p{Script=Thai}]',
  unicode: true,
);

/// Splits [text] into numbers and known words, or null when any part of it
/// is neither.
List<_Piece>? _read(String text, ReminderVocabulary vocabulary) {
  final pieces = <_Piece>[];
  var at = 0;
  while (at < text.length) {
    if (text[at] == ' ') {
      at++;
      continue;
    }
    final clock = _clockNumber.matchAsPrefix(text, at);
    if (clock != null) {
      pieces.add(
        _Piece.number(int.parse(clock.group(1)!), int.parse(clock.group(2)!)),
      );
      at = clock.end;
      continue;
    }
    final number = _plainNumber.matchAsPrefix(text, at);
    if (number != null) {
      final value = int.tryParse(number.group(0)!);
      if (value == null) {
        return null;
      }
      pieces.add(_Piece.number(value, null));
      at = number.end;
      continue;
    }
    String? found;
    for (final phrase in vocabulary._phrases) {
      if (text.startsWith(phrase, at) &&
          _endsAWord(text, at + phrase.length, phrase)) {
        found = phrase;
        break;
      }
    }
    if (found == null) {
      return null;
    }
    pieces.add(_Piece.word(vocabulary._meanings[found]!));
    at += found.length;
  }
  return pieces;
}

/// Whether [phrase], ending at [end] in [text], is a whole word there and not
/// the start of a longer one ("mo" in "monday").
bool _endsAWord(String text, int end, String phrase) {
  if (end >= text.length) {
    return true;
  }
  final next = text[end];
  final last = phrase[phrase.length - 1];
  if (!_letter.hasMatch(next) || !_letter.hasMatch(last)) {
    return true;
  }
  return _unspaced.hasMatch(next) || _unspaced.hasMatch(last);
}

/// A duration from now: a count and a unit, with a marker on either side
/// ("in 2 days", "2 gün sonra").
DateTime? _relative(List<_Piece> pieces, DateTime now) {
  if (pieces.length == 1 && pieces.single.has(_Kind.halfHour)) {
    return _toMinute(now).add(const Duration(minutes: 30));
  }
  final last = pieces.length - 1;
  final leading = pieces.first.has(_Kind.marker);
  final trailing = pieces.last.has(_Kind.marker);
  final spans = [
    (0, last),
    if (leading) (1, last),
    if (trailing) (0, last - 1),
    if (leading && trailing) (1, last - 1),
  ];
  for (final (from, to) in spans) {
    if (to - from != 1) {
      continue;
    }
    final counted = pieces[from];
    final count = counted.isNumber && counted.minute == null
        ? counted.value
        : counted.valueOf(_Kind.number);
    final unit = pieces[to].valueOf(_Kind.unit);
    if (count == null || unit == null) {
      continue;
    }
    if (count <= 0 || count > 100000) {
      return null;
    }
    final base = _toMinute(now);
    return switch (unit) {
      _unitMinute => base.add(Duration(minutes: count)),
      _unitHour => base.add(Duration(hours: count)),
      _unitDay => _dayAt(base, count, base.hour, base.minute),
      _unitWeek => _dayAt(base, count * 7, base.hour, base.minute),
      _ => _addMonths(base, count),
    };
  }
  return null;
}

/// A day named in [pieces] from [start]: its offset from today, whether it
/// is today, and how many pieces name it.
(int offset, bool today, int length)? _dayFrom(
  List<_Piece> pieces,
  int start,
  DateTime now,
) {
  if (start >= pieces.length) {
    return null;
  }
  final piece = pieces[start];
  if (piece.has(_Kind.nextWeek)) {
    return (_daysUntil(now, DateTime.monday), false, 1);
  }
  if (piece.has(_Kind.tomorrow)) {
    return (1, false, 1);
  }
  if (piece.has(_Kind.today)) {
    return (0, true, 1);
  }
  final weekday = piece.valueOf(_Kind.weekday);
  if (weekday != null) {
    return (_daysUntil(now, weekday), false, 1);
  }
  if (piece.has(_Kind.weekdayLead) && start + 1 < pieces.length) {
    final named = pieces[start + 1].valueOf(_Kind.weekday);
    if (named != null) {
      return (_daysUntil(now, named), false, 2);
    }
  }
  return null;
}

/// A day, a clock time, or both, in either order ("tomorrow at 4pm",
/// "16:00 morgen").
DateTime? _dayAndTime(List<_Piece> pieces, DateTime now) {
  // The day the time is on: an offset from today, or null for "the next time
  // that clock time comes round".
  int? dayOffset;
  var today = false;
  var rest = pieces;

  final leading = _dayFrom(pieces, 0, now);
  if (leading != null) {
    dayOffset = leading.$1;
    today = leading.$2;
    rest = pieces.sublist(leading.$3);
  } else {
    for (var length = 2; length >= 1; length--) {
      final start = pieces.length - length;
      if (start <= 0) {
        continue;
      }
      final trailing = _dayFrom(pieces, start, now);
      if (trailing != null && trailing.$3 == length) {
        dayOffset = trailing.$1;
        today = trailing.$2;
        rest = pieces.sublist(0, start);
        break;
      }
    }
  }

  if (rest.isNotEmpty && rest.first.has(_Kind.at) && !rest.first.isNumber) {
    final afterAt = rest.sublist(1);
    // "a" is both "at" in Spanish and a day-period marker in English; keep
    // it when dropping it would leave no time to read.
    if (afterAt.isNotEmpty || dayOffset != null) {
      rest = afterAt;
    }
  }
  if (rest.isEmpty) {
    // A day with no time: the morning. "today" alone names no time.
    if (dayOffset == null || today) {
      return null;
    }
    return _dayAt(now, dayOffset, reminderMorningHour, 0);
  }
  final time = _timeOfDay(rest);
  if (time == null) {
    return null;
  }
  final (hour, minute) = time;
  if (dayOffset != null) {
    return _dayAt(now, dayOffset, hour, minute);
  }
  final sameDay = _dayAt(now, 0, hour, minute);
  return sameDay.isAfter(now) ? sameDay : _dayAt(now, 1, hour, minute);
}

/// A time of day: a named part of the day, or one clock number with an
/// optional day-period marker on either side and an optional hour word
/// after it ("4 pm", "下午4点", "16 Uhr").
(int, int)? _timeOfDay(List<_Piece> pieces) {
  if (pieces.length == 1) {
    final part = pieces.single.valueOf(_Kind.dayPart);
    if (part != null) {
      return (part, 0);
    }
  }
  _Piece? clock;
  bool? pm;
  var marked = false;
  for (final piece in pieces) {
    if (piece.isNumber) {
      if (clock != null) {
        return null;
      }
      clock = piece;
    } else if (piece.has(_Kind.am) || piece.has(_Kind.pm)) {
      if (pm != null) {
        return null;
      }
      pm = piece.has(_Kind.pm);
    } else if (piece.has(_Kind.clockMarker)) {
      // The hour word follows the number, once.
      if (clock == null || marked) {
        return null;
      }
      marked = true;
    } else {
      return null;
    }
  }
  if (clock == null) {
    return null;
  }
  var hour = clock.value!;
  final minute = clock.minute ?? 0;
  if (minute > 59) {
    return null;
  }
  if (pm == null) {
    return hour > 23 ? null : (hour, minute);
  }
  if (hour < 1 || hour > 12) {
    return null;
  }
  if (hour == 12) {
    hour = pm ? 12 : 0;
  } else if (pm) {
    hour += 12;
  }
  return (hour, minute);
}

/// Days from [now]'s date to the next [weekday] strictly after today.
int _daysUntil(DateTime now, int weekday) {
  final ahead = (weekday - now.weekday) % 7;
  return ahead == 0 ? 7 : ahead;
}

/// [days] calendar days after [now]'s date, at [hour]:[minute], in [now]'s
/// time zone.
DateTime _dayAt(DateTime now, int days, int hour, int minute) => now.isUtc
    ? DateTime.utc(now.year, now.month, now.day + days, hour, minute)
    : DateTime(now.year, now.month, now.day + days, hour, minute);

/// [months] calendar months after [from], the day clamped to the target
/// month's length (January 31 + 1 month is the end of February).
DateTime _addMonths(DateTime from, int months) {
  final monthIndex = from.month - 1 + months;
  final year = from.year + monthIndex ~/ 12;
  final month = monthIndex % 12 + 1;
  final lastDay = DateTime.utc(year, month + 1, 0).day;
  final day = from.day > lastDay ? lastDay : from.day;
  return from.isUtc
      ? DateTime.utc(year, month, day, from.hour, from.minute)
      : DateTime(year, month, day, from.hour, from.minute);
}

DateTime _toMinute(DateTime t) => t.isUtc
    ? DateTime.utc(t.year, t.month, t.day, t.hour, t.minute)
    : DateTime(t.year, t.month, t.day, t.hour, t.minute);
