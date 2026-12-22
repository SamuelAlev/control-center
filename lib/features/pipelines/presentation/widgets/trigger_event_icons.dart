import 'package:cc_domain/features/pipelines/domain/entities/pipeline_trigger.dart';
import 'package:cc_domain/features/pipelines/domain/services/event_payload_mapper.dart';
import 'package:control_center/features/pipelines/presentation/widgets/trigger_labels.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:flutter/widgets.dart';

/// Glyph for a trigger [eventType]: start-kind icons, then event-family icons.
IconData iconForTriggerEventType(String eventType) {
  return switch (eventType) {
    PipelineTrigger.manualEventType => AppIcons.play,
    PipelineTrigger.scheduleEventType => AppIcons.clock,
    PipelineTrigger.webhookEventType => AppIcons.plug,
    'PullRequestStatusChanged' => AppIcons.gitPullRequest,
    'PullRequestPublished' => AppIcons.gitPullRequestCreate,
    'PrMerged' => AppIcons.gitMerge,
    'ExternalPrDetected' => AppIcons.gitPullRequestArrow,
    'MessageReceived' => AppIcons.messageSquare,
    'TicketCreated' ||
    'TicketAssigned' ||
    'TicketCompleted' ||
    'TicketFailed' ||
    'TicketCancelled' ||
    'TicketStatusChanged' => AppIcons.ticket,
    'BudgetThresholdCrossed' => AppIcons.dollarSign,
    'RepoAdded' => AppIcons.folderGit2,
    'MeetingRecordingStopped' => AppIcons.mic,
    'SkillUpdated' => AppIcons.sparkles,
    'SpaceDeleted' => AppIcons.trash2,
    'SpaceArchived' => AppIcons.archive,
    'SpaceProvisioningChanged' => AppIcons.loader,
    'PrHeadChanged' => AppIcons.gitCommitHorizontal,
    'ReviewBecameStale' => AppIcons.triangleAlert,
    'EnvironmentStatusChanged' => AppIcons.activity,
    'EnvironmentReady' => AppIcons.circleCheck,
    'EnvironmentDestroyed' => AppIcons.boxes,
    'EnvironmentProcessExited' => AppIcons.terminal,
    _ => AppIcons.zap,
  };
}

/// Sidebar / ghost-picker payload for a start trigger. Dropping one on the
/// canvas inserts a [PipelineTrigger] whose graph node sits at the drop point.
class TriggerPaletteEntry {
  /// Creates a [TriggerPaletteEntry].
  const TriggerPaletteEntry({
    required this.eventType,
    required this.title,
    required this.description,
    required this.icon,
  });

  /// [PipelineTrigger.eventType] written when this entry is added.
  final String eventType;

  /// Localized row title.
  final String title;

  /// Localized one-line help under [title].
  final String description;

  /// Leading glyph (matches the on-canvas tile).
  final IconData icon;
}

bool _isSyntheticTrigger(String eventType) {
  return eventType == PipelineTrigger.manualEventType ||
      eventType == PipelineTrigger.scheduleEventType ||
      eventType == PipelineTrigger.webhookEventType;
}

String _triggerEntryHaystack(TriggerPaletteEntry entry) {
  final split = entry.eventType.replaceAllMapped(
    RegExp(r'([a-z])([A-Z])'),
    (m) => '${m[1]} ${m[2]}',
  );
  final domainTokens = _isSyntheticTrigger(entry.eventType)
      ? ''
      : 'event on event domain';
  return '${entry.title} ${entry.description} ${entry.eventType} $split '
          'on ${entry.title} $domainTokens'
      .toLowerCase();
}

/// Start-trigger palette rows: manual, schedule, webhook, then one row per
/// [EventPayloadMapper.knownEventTypes] so search can hit "merged" or
/// `PrMerged` instead of a generic "On event" card.
List<TriggerPaletteEntry> triggerPaletteEntries(AppLocalizations l10n) {
  return [
    for (final eventType in [
      PipelineTrigger.manualEventType,
      PipelineTrigger.scheduleEventType,
      PipelineTrigger.webhookEventType,
      ...EventPayloadMapper.knownEventTypes,
    ])
      TriggerPaletteEntry(
        eventType: eventType,
        title: triggerEventLabel(l10n, eventType),
        description: triggerEventHelp(l10n, eventType),
        icon: iconForTriggerEventType(eventType),
      ),
  ];
}

/// Case-insensitive filter over title, description, event type, and a
/// PascalCase split of the type name (`pull request` → `PullRequestPublished`).
List<TriggerPaletteEntry> filterTriggerEntries(
  List<TriggerPaletteEntry> entries,
  String query,
) {
  final q = query.trim().toLowerCase();
  if (q.isEmpty) {
    return entries;
  }
  return [
    for (final entry in entries)
      if (_triggerEntryHaystack(entry).contains(q)) entry,
  ];
}
