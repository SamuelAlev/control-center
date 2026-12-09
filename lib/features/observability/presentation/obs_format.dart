/// Compact formatters for the observability surfaces, mirroring the reference
/// `format.ts` helpers (tokens as k/M, durations as ms/s/m/h). Money goes
/// through `fmtMicros`.
library;

import 'package:cc_domain/features/evals/domain/value_objects/eval_stored_values.dart'
    show EvalRunStatus;
import 'package:cc_ui/cc_ui.dart' show CcStatusTone;
import 'package:control_center/l10n/app_localizations.dart';

/// Formats a token count compactly: `950`, `12.3k`, `1.2M`, `1.2B`.
String fmtTokens(int n) {
  if (n < 1000) {
    return '$n';
  }
  if (n < 1000000) {
    final k = n / 1000.0;
    return '${_trim1(k)}k';
  }
  if (n < 1000000000) {
    final m = n / 1000000.0;
    return '${_trim1(m)}M';
  }
  final b = n / 1000000000.0;
  return '${_trim1(b)}B';
}

/// Formats a count compactly (same scale as [fmtTokens]).
String fmtCount(int n) => fmtTokens(n);

/// Formats a millisecond duration: `847ms`, `12.3s`, `4m05s`, `1h12m`.
String fmtDuration(int ms) {
  if (ms < 1000) {
    return '${ms}ms';
  }
  final seconds = ms / 1000.0;
  // Guard the boundary: _trim1 rounds to one decimal, so a value in
  // [59.95, 60) would render as "60s"; promote those to the minutes branch.
  if (seconds < 59.95) {
    return '${_trim1(seconds)}s';
  }
  final totalSeconds = ms ~/ 1000;
  final minutes = totalSeconds ~/ 60;
  if (minutes < 60) {
    final rem = totalSeconds % 60;
    return '${minutes}m${rem.toString().padLeft(2, '0')}s';
  }
  final hours = minutes ~/ 60;
  final remMin = minutes % 60;
  return '${hours}h${remMin.toString().padLeft(2, '0')}m';
}

/// Formats a [Duration] with [fmtDuration].
String fmtDurationOf(Duration d) => fmtDuration(d.inMilliseconds);

/// Formats a long span at two units of precision: `1d 17h`, `17h 44m`,
/// `44m 12s`, falling back to [fmtDuration] under a minute.
///
/// Separate from [fmtDuration] because that one tops out at hours — a run
/// spanning days would render as `41h44m`, which reads as a typo rather than
/// as "most of two days".
String fmtSpan(int ms) {
  if (ms < 60000) {
    return fmtDuration(ms);
  }
  final totalMinutes = ms ~/ 60000;
  final totalHours = totalMinutes ~/ 60;
  final days = totalHours ~/ 24;
  if (days > 0) {
    return '${days}d ${totalHours % 24}h';
  }
  if (totalHours > 0) {
    return '${totalHours}h ${totalMinutes % 60}m';
  }
  return '${totalMinutes}m ${(ms ~/ 1000) % 60}s';
}

/// Formats a 0..1 fraction as a whole-number percent (`92%`).
String fmtPercent(double fraction) => '${(fraction * 100).round()}%';

/// A short relative-time label: `now`, `42s ago`, `5m ago`, `3h ago`, `2d ago`.
String relTime(DateTime when, {DateTime? now}) {
  final ref = now ?? DateTime.now();
  final diff = ref.difference(when);
  final s = diff.inSeconds;
  if (s < 5) {
    return 'now';
  }
  if (s < 60) {
    return '${s}s ago';
  }
  final m = diff.inMinutes;
  if (m < 60) {
    return '${m}m ago';
  }
  final h = diff.inHours;
  if (h < 24) {
    return '${h}h ago';
  }
  return '${diff.inDays}d ago';
}

String _trim1(double v) {
  // One decimal place, but drop a trailing `.0` so 12.0k renders as 12k.
  final s = v.toStringAsFixed(1);
  return s.endsWith('.0') ? s.substring(0, s.length - 2) : s;
}

/// Formats an hour bucket start as `14:00`.
String fmtHourBucket(DateTime when) =>
    '${when.hour.toString().padLeft(2, '0')}:00';

/// Formats a day bucket start as `month/day` (e.g. `6/29`).
String fmtDayBucket(DateTime when) => '${when.month}/${when.day}';

/// Formats a week bucket (Monday-floored) as its week-start day label
/// (same shape as [fmtDayBucket]).
String fmtWeekBucket(DateTime weekStart) => fmtDayBucket(weekStart);

/// [status] as an [EvalRunStatus]; null for a value this build does not know,
/// which is then shown as sent.
EvalRunStatus? _evalRunStatusOf(String status) =>
    EvalRunStatus.values.where((s) => s.wire == status).firstOrNull;

/// The tone of an eval run's status tag.
CcStatusTone evalRunStatusTone(String status) =>
    switch (_evalRunStatusOf(status)) {
      EvalRunStatus.running => CcStatusTone.info,
      EvalRunStatus.done => CcStatusTone.positive,
      EvalRunStatus.failed => CcStatusTone.negative,
      EvalRunStatus.queued ||
      EvalRunStatus.cancelled ||
      null => CcStatusTone.neutral,
    };

/// The words of an eval run's status tag. A cancelled run has no label of its
/// own and, like an unknown value, is shown as sent.
String evalRunStatusLabel(AppLocalizations l10n, String status) =>
    switch (_evalRunStatusOf(status)) {
      EvalRunStatus.queued => l10n.evalsStatusQueued,
      EvalRunStatus.running => l10n.evalsStatusRunning,
      EvalRunStatus.done => l10n.evalsStatusPassed,
      EvalRunStatus.failed => l10n.evalsStatusFailed,
      EvalRunStatus.cancelled || null => status,
    };
