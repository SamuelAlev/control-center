import 'package:control_center/features/dispatch/presentation/settings/dispatch_settings_view.dart';
import 'package:control_center/features/dispatch/providers/long_work_providers.dart';
import 'package:control_center/features/messaging/providers/conversation_work_providers.dart';
import 'package:control_center/features/settings/settings_extensions.dart';
import 'package:control_center/features/settings/settings_search.dart';
import 'package:control_center/features/workspaces/providers/workspace_providers.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

/// What `dispatch` puts into settings: the workspace's Schedules page (its
/// schedules and watches, one schedule's page, the limits on them, and what
/// happens to requests nobody answers).
const List<SettingsBody> dispatchSettingsBodies = [
  SettingsBody(navItemId: 'workspace.schedules', builder: _buildSchedules),
];

/// What the settings search finds on the schedules page.
const List<SettingsSearchEntry> dispatchSettingsSearchEntries = [
  SettingsSearchEntry(pageId: 'workspace.schedules', title: _newScheduleLabel),
  SettingsSearchEntry(
    pageId: 'workspace.schedules',
    title: _unattendedLabel,
    detail: _unattendedLabelDetail,
  ),
  SettingsSearchEntry(
    pageId: 'workspace.schedules',
    title: _requestsWaitLabel,
    detail: _requestsWaitLabelDetail,
  ),
  SettingsSearchEntry(pageId: 'workspace.schedules', title: _digestHourLabel),
  SettingsSearchEntry(
    pageId: 'workspace.schedules',
    title: _limitsLabel,
    detail: _limitsLabelDetail,
  ),
  SettingsSearchEntry(
    pageId: 'workspace.schedules',
    title: _timeZoneLabel,
    detail: _timeZoneLabelDetail,
  ),
];

/// What each schedule row names: the agent it wakes and the conversation it
/// wakes it in. A schedule has no name of its own, and its trigger sentence
/// is written for the reader's language, which a source cannot do.
const List<SettingsSearchSource> dispatchSettingsSearchSources = [
  SettingsSearchSource(pageId: 'workspace.schedules', names: _scheduleNames),
];

Iterable<String> _scheduleNames(Ref ref) sync* {
  final workspaceId = ref.watch(activeWorkspaceIdProvider);
  if (workspaceId == null || workspaceId.isEmpty) {
    return;
  }
  final rules =
      ref.watch(workspaceWakeRulesProvider(workspaceId)).value ?? const [];
  for (final rule in rules) {
    if (ref.watch(
          workAgentNameProvider((
            workspaceId: rule.workspaceId,
            agentId: rule.agentId,
          )),
        )
        case final agent?) {
      yield agent;
    }
    if (ref.watch(
          workConversationLabelProvider((
            workspaceId: rule.workspaceId,
            spaceId: rule.spaceId,
            conversationId: rule.conversationId,
          )),
        )
        case final conversation?) {
      yield conversation;
    }
  }
}

Widget _buildSchedules(BuildContext context) => DispatchSettingsView(
  ruleId: GoRouterState.of(context).pathParameters['recordId'],
);

// Tear-offs, so the search entries stay `const`.
String _newScheduleLabel(AppLocalizations l) => l.scheduleCreateTitle;
String _unattendedLabel(AppLocalizations l) => l.dispatchUnattendedLabel;
String _requestsWaitLabel(AppLocalizations l) => l.dispatchUnattendedExpiry;
String _digestHourLabel(AppLocalizations l) => l.dispatchDigestHour;
String _limitsLabel(AppLocalizations l) => l.dispatchLimitsLabel;

// The sentence each row prints under its label.
String _unattendedLabelDetail(AppLocalizations l) =>
    l.dispatchUnattendedSubtitle;
String _requestsWaitLabelDetail(AppLocalizations l) =>
    l.dispatchUnattendedExpiryHelp;
String _limitsLabelDetail(AppLocalizations l) => l.dispatchLimitsSubtitle;
String _timeZoneLabel(AppLocalizations l) => l.dispatchLimitZone;
String _timeZoneLabelDetail(AppLocalizations l) => l.dispatchLimitZoneHelp;
