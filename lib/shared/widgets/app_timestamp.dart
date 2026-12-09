import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/utils/relative_time.dart';
import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';

/// The absolute-timestamp format used by the hover card and the semantics
/// label, in [context]'s locale.
///
/// Memoised: constructing a `DateFormat` builds an ICU pattern and pulls locale
/// data, and this runs on every build of every timestamp — of which a list
/// surface renders one per row. Keyed by locale rather than built once for the
/// process, because the language can change at runtime and a process-wide
/// `final` kept the first language's month names until a restart.
DateFormat _absoluteFormatOf(BuildContext context) {
  final locale =
      Localizations.maybeLocaleOf(context)?.toLanguageTag() ??
      Intl.getCurrentLocale();
  final memo = _absoluteFormatMemo;
  if (memo != null && memo.locale == locale) {
    return memo.format;
  }
  final format = DateFormat('d MMM y HH:mm:ss', locale);
  _absoluteFormatMemo = (locale: locale, format: format);
  return format;
}

({String locale, DateFormat format})? _absoluteFormatMemo;

/// Wraps any date/time display with the shared accessibility hover tooltip.
/// A relative label like "1m ago" is convenient but ambiguous — it hides the absolute
/// instant, the viewer's timezone and the machine-readable value.
class AppTimestamp extends StatelessWidget {
  /// Wraps [child] (the visible date display) with the tooltip for [dateTime].
  const AppTimestamp({super.key, required this.dateTime, required this.child})
    : _style = null,
      _relative = false;

  /// Renders the relative label for [dateTime] as the visible display, with the
  /// tooltip attached. [_style] styles the label text.
  const AppTimestamp.relative(this.dateTime, {super.key, this._style})
    : _relative = true,
      child = null;

  /// The instant this timestamp represents.
  final DateTime dateTime;

  /// The visible display. Null when [AppTimestamp.relative] renders its own.
  final Widget? child;

  final TextStyle? _style;
  final bool _relative;

  @override
  Widget build(BuildContext context) {
    final display = _relative
        ? Text(formatRelativeTime(context, dateTime), style: _style)
        : child!;

    return CcTooltip(
      // A longer dwell than the default so casually sweeping the cursor across a
      // timestamp doesn't flash the card; keyboard focus still reveals it at
      // once (see CcTooltip).
      showDelay: const Duration(seconds: 1),
      maxWidth: 360,
      tip: AppTimestampDetails(dateTime: dateTime),
      // Announce the absolute, unambiguous time to assistive tech regardless
      // of hover — the relative label alone is not. Not a Tab stop: a list
      // shows one per row, and the label already carries the instant.
      child: Semantics(
        label: _absoluteLabel(dateTime, _absoluteFormatOf(context)),
        child: display,
      ),
    );
  }
}

/// The absolute label shown in the tooltip's first row and to screen readers,
/// e.g. `GMT+2  17 Jul 2026 19:40:05`.
String _absoluteLabel(DateTime dt, DateFormat format) {
  final local = dt.toLocal();
  return '${_gmtLabel(local)}  ${format.format(local)}';
}

/// The local UTC offset as a `GMT±H[:MM]` label — the zone the time renders in.
String _gmtLabel(DateTime local) {
  final offset = local.timeZoneOffset;
  final sign = offset.isNegative ? '-' : '+';
  final hours = offset.inHours.abs();
  final minutes = offset.inMinutes.abs() % 60;
  return minutes == 0
      ? 'GMT$sign$hours'
      : 'GMT$sign$hours:${minutes.toString().padLeft(2, '0')}';
}

/// The three-row detail body (absolute, relative, raw ISO) rendered inside the
/// (dark) tooltip panel.
///
/// Public so other freshness surfaces can reuse the exact same card inside
/// their own [CcTooltip] `tip` (e.g. `RefreshControl`'s refresh-button hover);
/// use [AppTimestamp] itself whenever the trigger is only a date display.
class AppTimestampDetails extends StatelessWidget {
  /// Creates the detail rows for [dateTime].
  const AppTimestampDetails({super.key, required this.dateTime});

  /// The instant the rows describe.
  final DateTime dateTime;

  @override
  Widget build(BuildContext context) {
    final t = context.designSystem ?? DesignSystemTokens.light();
    final l10n = AppLocalizations.of(context);
    final local = dateTime.toLocal();
    final iso = dateTime.toUtc().toIso8601String();
    // The tooltip panel is dark in both themes; label = dimmed white,
    // value = solid white.
    final labelColor = t.textWhite.withValues(alpha: 0.65);
    final valueColor = t.textWhite;

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _row(
          label: _gmtLabel(local),
          value: _absoluteFormatOf(context).format(local),
          labelColor: labelColor,
          valueColor: valueColor,
        ),
        const SizedBox(height: AppSpacing.xs),
        _row(
          label: l10n.timestampRelativeLabel,
          value: formatRelativeTime(context, dateTime),
          labelColor: labelColor,
          valueColor: valueColor,
        ),
        const SizedBox(height: AppSpacing.xs),
        _row(
          label: l10n.timestampRawLabel,
          value: iso,
          labelColor: labelColor,
          valueColor: valueColor,
        ),
      ],
    );
  }

  Widget _row({
    required String label,
    required String value,
    required Color labelColor,
    required Color valueColor,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.baseline,
      textBaseline: TextBaseline.alphabetic,
      children: [
        SizedBox(
          width: 84,
          child: Text(
            label,
            textAlign: TextAlign.end,
            style: CcTypography.caption.copyWith(color: labelColor),
          ),
        ),
        const SizedBox(width: AppSpacing.sm),
        Flexible(
          child: Text(
            value,
            style: CcTypography.bodySm.copyWith(color: valueColor),
          ),
        ),
      ],
    );
  }
}
