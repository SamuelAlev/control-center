import 'dart:async';

import 'package:cc_domain/features/pr_review/domain/entities/pr_reminder.dart';
import 'package:cc_domain/features/pr_review/domain/services/reminder_time_parser.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/pr_review/presentation/widgets/pr_menu/pr_reminder_vocabulary.dart';
import 'package:control_center/features/pr_review/providers/pr_reminder_provider.dart';
import 'package:control_center/features/pr_review/providers/pr_review_providers.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

/// When a reminder fires, in the viewer's zone and locale: the time alone
/// today, with the weekday and date otherwise.
String reminderTimeLabel(BuildContext context, DateTime at, {DateTime? now}) {
  final locale = Localizations.localeOf(context).toString();
  final local = at.toLocal();
  final today = (now ?? DateTime.now()).toLocal();
  final sameDay =
      local.year == today.year &&
      local.month == today.month &&
      local.day == today.day;
  final time = DateFormat.jm(locale).format(local);
  return sameDay ? time : '${DateFormat.MMMEd(locale).format(local)} $time';
}

/// The pull request menu's Remind me panel: a field that reads "4 pm" or
/// "in 2 days", the presets with the time each resolves to, and the pending
/// reminder with its cancel. Setting one closes the menu; the server keeps
/// it and notifies only this person when it comes due.
class PrRemindPanel extends ConsumerStatefulWidget {
  /// Creates a [PrRemindPanel].
  const PrRemindPanel({
    super.key,
    required this.prRef,
    required this.prTitle,
    required this.close,
    this.clock = DateTime.now,
  });

  /// The pull request.
  final PrRef prRef;

  /// Its title, carried in the notification.
  final String prTitle;

  /// Closes the whole menu.
  final VoidCallback close;

  /// The wall clock the field and presets resolve against.
  final DateTime Function() clock;

  @override
  ConsumerState<PrRemindPanel> createState() => _PrRemindPanelState();
}

class _PrRemindPanelState extends ConsumerState<PrRemindPanel> {
  final TextEditingController _text = TextEditingController();
  final FocusNode _field = FocusNode(debugLabel: 'PrRemindPanel.field');

  @override
  void dispose() {
    _text.dispose();
    _field.dispose();
    super.dispose();
  }

  void _remind(DateTime at) {
    final l10n = AppLocalizations.of(context);
    final toaster = CcToastScope.maybeOf(context);
    final label = reminderTimeLabel(context, at, now: widget.clock());
    final notifier = ref.read(prReminderProvider(widget.prRef).notifier);
    widget.close();
    unawaited(
      notifier
          .remind(at, prTitle: widget.prTitle)
          .then(
            (_) => toaster?.show(
              l10n.prReminderSetFor(label),
              variant: CcToastVariant.success,
            ),
            onError: (Object e) => toaster?.show(
              l10n.prReminderFailed('$e'),
              variant: CcToastVariant.danger,
            ),
          ),
    );
  }

  void _cancel() {
    final l10n = AppLocalizations.of(context);
    final toaster = CcToastScope.maybeOf(context);
    final notifier = ref.read(prReminderProvider(widget.prRef).notifier);
    widget.close();
    unawaited(
      notifier.cancel().then(
        (_) => toaster?.show(l10n.prReminderCancelled),
        onError: (Object e) => toaster?.show(
          l10n.prReminderFailed('$e'),
          variant: CcToastVariant.danger,
        ),
      ),
    );
  }

  /// The words the field reads in the app's language.
  ReminderVocabulary get _vocabulary => reminderVocabularyOf(
    AppLocalizations.of(context),
    Localizations.localeOf(context).toString(),
  );

  void _submit(String text) {
    final at = parseReminderTime(text, widget.clock(), vocabulary: _vocabulary);
    if (at != null) {
      _remind(at);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final t = context.designSystem ?? DesignSystemTokens.light();
    final now = widget.clock();
    final pending = ref.watch(prReminderProvider(widget.prRef)).value;
    final typed = _text.text.trim();
    final parsed = typed.isEmpty
        ? null
        : parseReminderTime(typed, now, vocabulary: _vocabulary);

    CcMenuPanelRow preset(ReminderPreset p, String label) {
      final at = reminderPresetTime(p, now);
      return CcMenuPanelRow(
        item: CcMenuItem(
          label: label,
          trailing: reminderTimeLabel(context, at, now: now),
          onSelected: () => _remind(at),
        ),
      );
    }

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        CcPanelSearchField(
          controller: _text,
          focusNode: _field,
          hintText: l10n.prReminderFieldHint(
            l10n.prReminderExampleClock,
            l10n.prReminderExampleDays,
            l10n.prReminderExampleWeeks,
          ),
          onChanged: (_) => setState(() {}),
          onSubmitted: _submit,
        ),
        SizedBox(height: 1, child: ColoredBox(color: t.borderSecondary)),
        const SizedBox(height: AppSpacing.xs),
        if (typed.isNotEmpty)
          if (parsed != null)
            CcMenuPanelRow(
              item: CcMenuItem(
                label: l10n.prReminderAt(
                  reminderTimeLabel(context, parsed, now: now),
                ),
                icon: AppIcons.clock,
                onSelected: () => _remind(parsed),
              ),
            )
          else
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.md,
                vertical: AppSpacing.sm,
              ),
              child: Text(
                l10n.prReminderUnparsed(
                  l10n.prReminderExampleClock,
                  l10n.prReminderExampleDays,
                ),
                style: CcTypography.bodySm.copyWith(color: t.textTertiary),
              ),
            )
        else ...[
          preset(ReminderPreset.inAnHour, l10n.prReminderInAnHour),
          preset(ReminderPreset.inThreeHours, l10n.prReminderInThreeHours),
          preset(ReminderPreset.tomorrowMorning, l10n.prReminderTomorrow),
          preset(ReminderPreset.nextWeek, l10n.prReminderNextWeek),
          preset(ReminderPreset.nextMonth, l10n.prReminderNextMonth),
        ],
        if (pending != null)
          _Pending(reminder: pending, now: now, onCancel: _cancel),
        const SizedBox(height: AppSpacing.xs),
      ],
    );
  }
}

/// The reminder already set, and the row that cancels it.
class _Pending extends StatelessWidget {
  const _Pending({
    required this.reminder,
    required this.now,
    required this.onCancel,
  });

  final PrReminder reminder;

  /// The panel's clock, so "today" means the same day everywhere in it.
  final DateTime now;
  final VoidCallback onCancel;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final t = context.designSystem ?? DesignSystemTokens.light();
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const CcMenuPanelSeparator.divider(),
        Padding(
          padding: const EdgeInsetsDirectional.fromSTEB(
            AppSpacing.md,
            AppSpacing.xs,
            AppSpacing.md,
            AppSpacing.xxs,
          ),
          child: Text(
            l10n.prReminderSetFor(
              reminderTimeLabel(context, reminder.remindAt, now: now),
            ),
            style: CcTypography.bodySm.copyWith(color: t.textSecondary),
          ),
        ),
        CcMenuPanelRow(
          item: CcMenuItem(
            label: l10n.prReminderCancel,
            icon: AppIcons.x,
            destructive: true,
            onSelected: onCancel,
          ),
        ),
      ],
    );
  }
}
