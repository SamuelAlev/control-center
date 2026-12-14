import 'package:cc_domain/core/domain/entities/repo.dart';
import 'package:cc_domain/core/domain/notifications/notification_category.dart';
import 'package:cc_domain/core/domain/notifications/notification_sound.dart';
import 'package:cc_domain/core/domain/ports/notification_preferences_port.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/di/notification_providers.dart';
import 'package:control_center/di/providers.dart';
import 'package:control_center/features/repos/providers/repo_providers.dart';
import 'package:control_center/features/settings/presentation/widgets/kit/settings_kit.dart';
import 'package:control_center/features/settings/presentation/widgets/sections/general/settings_shared.dart';
import 'package:control_center/features/workspaces/providers/workspace_providers.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:control_center/shared/widgets/section_card.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

part 'notifications_muted_repos.dart';
part 'notifications_quiet_hours.dart';
part 'notifications_sound_row.dart';

final _globalEnabledFutureProvider = FutureProvider<bool>((ref) {
  return ref.watch(notificationPreferencesProvider).isGlobalEnabled();
});

final _categoryEnabledFutureProvider =
    FutureProvider.family<bool, NotificationCategory>((ref, cat) {
      return ref.watch(notificationPreferencesProvider).isCategoryEnabled(cat);
    });

final _batchPolicyProvider = FutureProvider<BatchDeliveryPolicy>((ref) {
  return ref.watch(notificationPreferencesProvider).getBatchDeliveryPolicy();
});
final _soundProvider = FutureProvider<NotificationSound>((ref) {
  return ref.watch(notificationPreferencesProvider).getNotificationSound();
});
final _volumeProvider = FutureProvider<double>((ref) {
  return ref.watch(notificationPreferencesProvider).getVolume();
});

final _quietHoursProvider = FutureProvider<QuietHoursConfig>((ref) {
  return ref.watch(notificationPreferencesProvider).getQuietHours();
});

final _calendarLeadProvider = FutureProvider<int>((ref) {
  return ref
      .watch(notificationPreferencesProvider)
      .getCalendarAlertLeadMinutes();
});

/// Settings cards for notification preferences: the master switch, then sound,
/// schedule and the per-event toggles.
///
/// The cards below the switch stay in view while it is off, inert under a
/// line saying to turn notifications on, so the reader can see what they
/// would be setting.
class NotificationsSection extends ConsumerWidget {
  /// Creates a [NotificationsSection].
  const NotificationsSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final globalEnabled = ref.watch(_globalEnabledFutureProvider);
    final isOn = globalEnabled.asData?.value ?? true;

    final l10n = AppLocalizations.of(context);
    // The master switch stays on top because it gates every card below it.
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      spacing: 16,
      children: [
        SectionCard(
          label: l10n.notifications,
          child: SettingsRow(
            icon: AppIcons.bell,
            title: l10n.enableNotifications,
            subtitle: l10n.showNativeNotifications,
            trailing: CcSwitch(
              value: isOn,
              semanticLabel: l10n.enableNotifications,
              onChanged: (v) async {
                final prefs = ref.read(notificationPreferencesProvider);
                await prefs.setGlobalEnabled(enabled: v);
                if (!context.mounted) {
                  return;
                }
                ref.invalidate(_globalEnabledFutureProvider);
              },
            ),
          ),
        ),
        SectionCard(
          label: l10n.notificationSectionSound,
          child: SettingsUnavailable(
            reason: isOn ? null : l10n.notificationsOffSoundReason,
            child: const _SoundRow(),
          ),
        ),
        SectionCard(
          label: l10n.notificationSectionSchedule,
          child: SettingsUnavailable(
            reason: isOn ? null : l10n.notificationsOffScheduleReason,
            child: const Column(
              spacing: 8,
              children: [
                _BatchPolicyRow(),
                _QuietHoursRow(),
                _CalendarAlertLeadRow(),
              ],
            ),
          ),
        ),
        SectionCard(
          label: l10n.notificationSectionEvents,
          child: SettingsUnavailable(
            reason: isOn ? null : l10n.notificationsOffEventsReason,
            child: Column(
              children: [
                for (final group in NotificationCategoryGroup.values) ...[
                  if (group != NotificationCategoryGroup.values.first)
                    const SizedBox(height: 16),
                  _GroupHeader(group: group),
                  for (final cat in NotificationCategory.values.where(
                    (c) => c.group == group,
                  )) ...[
                    const SizedBox(height: 8),
                    _CategoryRow(category: cat),
                  ],
                  if (group == NotificationCategoryGroup.pullRequests) ...[
                    const SizedBox(height: 8),
                    const _MutedReposRow(),
                  ],
                ],
              ],
            ),
          ),
        ),
      ],
    );
  }
}

/// A group heading in the category list.
class _GroupHeader extends StatelessWidget {
  const _GroupHeader({required this.group});

  final NotificationCategoryGroup group;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final tokens = context.designSystem;
    final label = switch (group) {
      NotificationCategoryGroup.agents => l10n.notificationGroupAgents,
      NotificationCategoryGroup.pullRequests =>
        l10n.notificationGroupPullRequests,
      NotificationCategoryGroup.messages => l10n.notificationGroupMessages,
      NotificationCategoryGroup.tickets => l10n.notificationGroupTickets,
      NotificationCategoryGroup.calendar => l10n.notificationGroupCalendar,
      NotificationCategoryGroup.machines => l10n.notificationGroupMachines,
    };
    return Align(
      alignment: AlignmentDirectional.centerStart,
      child: Text(
        label,
        style: CcTypography.caption.copyWith(
          color: tokens?.textTertiary,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

class _CategoryRow extends ConsumerWidget {
  const _CategoryRow({required this.category});

  final NotificationCategory category;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final enabled = ref.watch(_categoryEnabledFutureProvider(category));
    final isOn = enabled.asData?.value ?? true;

    final title = _title(context);

    return SettingsRow(
      icon: _icon,
      title: title,
      subtitle: _subtitle(context),
      trailing: CcSwitch(
        value: isOn,
        semanticLabel: title,
        onChanged: (v) async {
          final prefs = ref.read(notificationPreferencesProvider);
          await prefs.setCategoryEnabled(category, enabled: v);
          ref
            ..invalidate(_categoryEnabledFutureProvider(category))
            ..invalidate(disabledNotificationCategoriesProvider);
        },
      ),
    );
  }

  IconData get _icon => switch (category) {
    NotificationCategory.agentRunCompleted => AppIcons.bot,
    NotificationCategory.agentAwaitingInput => AppIcons.messageCircleQuestion,
    NotificationCategory.pullRequestPublished => AppIcons.gitPullRequest,
    NotificationCategory.prMerged => AppIcons.gitMerge,
    NotificationCategory.newMessage => AppIcons.messageSquare,
    NotificationCategory.prMentioned => AppIcons.gitPullRequestArrow,
    NotificationCategory.reviewRequested => AppIcons.gitPullRequestArrow,
    NotificationCategory.reviewStale => AppIcons.gitCommitHorizontal,
    NotificationCategory.prMergeReadiness => AppIcons.gitMerge,
    NotificationCategory.prReviewDecision => AppIcons.checkCheck,
    NotificationCategory.prChecksStatus => AppIcons.circleX,
    NotificationCategory.prThreadActivity => AppIcons.messageSquare,
    NotificationCategory.prReminder => AppIcons.clock,
    NotificationCategory.ticketAssigned => AppIcons.ticket,
    NotificationCategory.ticketStatusChanged => AppIcons.refreshCw,
    NotificationCategory.meetingStartsSoon => AppIcons.calendarClock,
    NotificationCategory.calendarAuthExpired => AppIcons.calendarX,
    NotificationCategory.rigStatusChanged => AppIcons.monitor,
  };

  String _title(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return switch (category) {
      NotificationCategory.agentRunCompleted => l10n.notificationAgentFinished,
      NotificationCategory.agentAwaitingInput =>
        l10n.notificationAgentAwaitingInput,
      NotificationCategory.pullRequestPublished => l10n.notificationPrPublished,
      NotificationCategory.prMerged => l10n.notificationPrMerged,
      NotificationCategory.newMessage => l10n.notificationNewMessages,
      NotificationCategory.prMentioned => l10n.notificationPrMentioned,
      NotificationCategory.reviewRequested => l10n.notificationReviewRequested,
      NotificationCategory.reviewStale => l10n.notificationReviewStale,
      NotificationCategory.prMergeReadiness =>
        l10n.notificationPrMergeReadiness,
      NotificationCategory.prReviewDecision =>
        l10n.notificationPrReviewDecision,
      NotificationCategory.prChecksStatus => l10n.notificationPrChecksStatus,
      NotificationCategory.prThreadActivity =>
        l10n.notificationPrThreadActivity,
      NotificationCategory.prReminder => l10n.notificationPrReminder,
      NotificationCategory.ticketAssigned => l10n.notificationTicketAssigned,
      NotificationCategory.ticketStatusChanged =>
        l10n.notificationTicketStatusChanged,
      NotificationCategory.meetingStartsSoon =>
        l10n.notificationMeetingStartsSoon,
      NotificationCategory.calendarAuthExpired =>
        l10n.notificationCalendarAuthExpiredTitle,
      NotificationCategory.rigStatusChanged =>
        l10n.notificationRigStatusChanged,
    };
  }

  String _subtitle(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return switch (category) {
      NotificationCategory.agentRunCompleted => l10n.notifyAgentRunCompleted,
      NotificationCategory.agentAwaitingInput => l10n.notifyAgentAwaitingInput,
      NotificationCategory.pullRequestPublished => l10n.notifyPrPublished,
      NotificationCategory.prMerged => l10n.notifyPrMerged,
      NotificationCategory.newMessage => l10n.notifyNewMessages,
      NotificationCategory.prMentioned => l10n.notifyPrMentioned,
      NotificationCategory.reviewRequested => l10n.notifyReviewRequested,
      NotificationCategory.reviewStale => l10n.notifyReviewStale,
      NotificationCategory.prMergeReadiness => l10n.notifyPrMergeReadiness,
      NotificationCategory.prReviewDecision => l10n.notifyPrReviewDecision,
      NotificationCategory.prChecksStatus => l10n.notifyPrChecksStatus,
      NotificationCategory.prThreadActivity => l10n.notifyPrThreadActivity,
      NotificationCategory.prReminder => l10n.notifyPrReminder,
      NotificationCategory.ticketAssigned => l10n.notificationTicketAssigned,
      NotificationCategory.ticketStatusChanged =>
        l10n.notificationTicketStatusChanged,
      NotificationCategory.meetingStartsSoon => l10n.notifyMeetingStartsSoon,
      NotificationCategory.calendarAuthExpired =>
        l10n.notifyCalendarAuthExpired,
      NotificationCategory.rigStatusChanged => l10n.notifyRigStatusChanged,
    };
  }
}

class _BatchPolicyRow extends ConsumerWidget {
  const _BatchPolicyRow();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final policy =
        ref.watch(_batchPolicyProvider).asData?.value ??
        BatchDeliveryPolicy.digest2h;
    final l10n = AppLocalizations.of(context);

    return SettingsRow(
      icon: AppIcons.clock,
      title: l10n.notificationsDeliverySchedule,
      subtitle: l10n.notificationsDeliveryScheduleSubtitle,
      trailing: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 200),
        child: CcSelect<BatchDeliveryPolicy>(
          semanticLabel: l10n.notificationsDeliverySchedule,
          options: [
            CcSelectOption(
              value: BatchDeliveryPolicy.realtime,
              label: l10n.notificationsDeliveryRealtime,
            ),
            CcSelectOption(
              value: BatchDeliveryPolicy.digest2h,
              label: l10n.notificationsDeliveryEvery2Hours,
            ),
            CcSelectOption(
              value: BatchDeliveryPolicy.digestDaily,
              label: l10n.notificationsDeliveryDailyDigest,
            ),
          ],
          value: policy,
          onChanged: (v) async {
            await ref
                .read(notificationPreferencesProvider)
                .setBatchDeliveryPolicy(v);
            if (!context.mounted) {
              return;
            }
            ref.invalidate(_batchPolicyProvider);
          },
        ),
      ),
    );
  }
}

class _CalendarAlertLeadRow extends ConsumerWidget {
  const _CalendarAlertLeadRow();

  static const _options = [5, 10, 15, 30];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final lead = ref.watch(_calendarLeadProvider).asData?.value ?? 5;

    return SettingsRow(
      icon: AppIcons.calendarClock,
      title: l10n.calendarAlertLeadTime,
      subtitle: l10n.calendarAlertLeadTimeSubtitle,
      trailing: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 160),
        child: CcSelect<int>(
          semanticLabel: l10n.calendarAlertLeadTime,
          options: [
            for (final m in _options)
              CcSelectOption(
                value: m,
                label: l10n.calendarLeadMinutesOption(m),
              ),
          ],
          value: _options.contains(lead) ? lead : 5,
          onChanged: (v) async {
            await ref
                .read(notificationPreferencesProvider)
                .setCalendarAlertLeadMinutes(v);
            if (!context.mounted) {
              return;
            }
            ref.invalidate(_calendarLeadProvider);
          },
        ),
      ),
    );
  }
}
