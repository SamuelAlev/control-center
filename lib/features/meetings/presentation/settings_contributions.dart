import 'package:control_center/features/meetings/presentation/settings/meetings_settings_view.dart';
import 'package:control_center/features/meetings/providers/meeting_providers.dart';
import 'package:control_center/features/meetings/providers/meeting_template_providers.dart';
import 'package:control_center/features/settings/settings_extensions.dart';
import 'package:control_center/features/settings/settings_search.dart';
import 'package:control_center/features/workspaces/providers/workspace_providers.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// What `meetings` puts into settings: the workspace page for note templates
/// and saved voice profiles.
const List<SettingsBody> meetingsSettingsBodies = [
  SettingsBody(navItemId: 'workspace.meetings', builder: _buildMeetings),
];

/// What the settings search finds on the meetings page.
const List<SettingsSearchEntry> meetingsSettingsSearchEntries = [
  SettingsSearchEntry(pageId: 'workspace.meetings', title: _templatesLabel),
  SettingsSearchEntry(pageId: 'workspace.meetings', title: _addTemplateLabel),
  SettingsSearchEntry(
    pageId: 'workspace.meetings',
    title: _activeTemplateLabel,
    detail: _activeTemplateLabelDetail,
  ),
  SettingsSearchEntry(
    pageId: 'workspace.meetings',
    title: _voiceProfilesLabel,
    detail: _voiceProfilesLabelDetail,
  ),
];

/// The active workspace's note templates and the speakers it has voice
/// profiles for, by the names the page lists.
const List<SettingsSearchSource> meetingsSettingsSearchSources = [
  SettingsSearchSource(pageId: 'workspace.meetings', names: _templateNames),
  SettingsSearchSource(pageId: 'workspace.meetings', names: _profileNames),
];

Iterable<String> _templateNames(Ref ref) =>
    ref.watch(meetingTemplatesProvider).map((template) => template.name);

Iterable<String> _profileNames(Ref ref) sync* {
  final workspaceId = ref.watch(activeWorkspaceIdProvider);
  if (workspaceId == null) {
    return;
  }
  final profiles =
      ref.watch(voiceProfilesProvider(workspaceId)).value ?? const [];
  for (final profile in profiles) {
    yield profile.displayName;
  }
}

Widget _buildMeetings(BuildContext context) => const MeetingsSettingsView();

// Tear-offs, so the search entries stay `const`.
String _templatesLabel(AppLocalizations l) => l.meetingTemplates;
String _addTemplateLabel(AppLocalizations l) => l.meetingTemplateAdd;
String _activeTemplateLabel(AppLocalizations l) => l.meetingTemplateActive;
String _voiceProfilesLabel(AppLocalizations l) => l.voiceProfilesSection;

// The sentence each row prints under its label.
String _activeTemplateLabelDetail(AppLocalizations l) => l.meetingTemplatesHint;
String _voiceProfilesLabelDetail(AppLocalizations l) =>
    l.voiceProfilesDescription;
