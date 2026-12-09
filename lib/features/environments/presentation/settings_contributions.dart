import 'package:control_center/features/environments/presentation/settings/environments_settings_view.dart';
import 'package:control_center/features/environments/providers/environment_providers.dart';
import 'package:control_center/features/settings/settings_extensions.dart';
import 'package:control_center/features/settings/settings_search.dart';
import 'package:control_center/features/workspaces/providers/workspace_providers.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

/// What `environments` puts into settings: the workspace's definitions.
const List<SettingsBody> environmentsSettingsBodies = [
  SettingsBody(
    navItemId: 'workspace.environments',
    builder: _buildEnvironments,
  ),
];

/// What the settings search finds on the environments page: how a
/// definition starts, and what an open one is made of.
const List<SettingsSearchEntry> environmentsSettingsSearchEntries = [
  SettingsSearchEntry(
    pageId: 'workspace.environments',
    title: _newDefinitionLabel,
  ),
  SettingsSearchEntry(
    pageId: 'workspace.environments',
    title: _draftFromRepoLabel,
  ),
  SettingsSearchEntry(pageId: 'workspace.environments', title: _linkFileLabel),
  SettingsSearchEntry(
    pageId: 'workspace.environments',
    title: _composeFileLabel,
  ),
  SettingsSearchEntry(
    pageId: 'workspace.environments',
    title: _overridesLabel,
    detail: _overridesLabelDetail,
  ),
  SettingsSearchEntry(
    pageId: 'workspace.environments',
    title: _followPrHeadLabel,
    detail: _followPrHeadLabelDetail,
  ),
  SettingsSearchEntry(
    pageId: 'workspace.environments',
    title: _idleStopLabel,
    detail: _idleStopLabelDetail,
  ),
];

/// The active workspace's definitions, by the name the list shows. A demo
/// server lists none.
const List<SettingsSearchSource> environmentsSettingsSearchSources = [
  SettingsSearchSource(
    pageId: 'workspace.environments',
    names: _definitionNames,
  ),
];

Iterable<String> _definitionNames(Ref ref) sync* {
  final workspaceId = ref.watch(activeWorkspaceIdProvider);
  if (workspaceId == null) {
    return;
  }
  final records =
      ref.watch(environmentDefinitionsProvider(workspaceId)).value ?? const [];
  for (final record in records) {
    yield record.name;
  }
}

Widget _buildEnvironments(BuildContext context) => EnvironmentsSettingsView(
  definitionId: GoRouterState.of(context).pathParameters['definitionId'],
);

// Tear-offs, so the search entries stay `const`.
String _newDefinitionLabel(AppLocalizations l) => l.environmentsNew;
String _draftFromRepoLabel(AppLocalizations l) => l.environmentsDraftFromRepo;
String _linkFileLabel(AppLocalizations l) => l.environmentsLinkFile;
String _composeFileLabel(AppLocalizations l) => l.environmentsComposeFile;
String _overridesLabel(AppLocalizations l) => l.environmentsOverrides;

// The sentence each row prints under its label.
String _overridesLabelDetail(AppLocalizations l) => l.environmentsOverridesHelp;
String _followPrHeadLabel(AppLocalizations l) => l.environmentsFollowPrHead;
String _followPrHeadLabelDetail(AppLocalizations l) =>
    l.environmentsFollowPrHeadHelp;
String _idleStopLabel(AppLocalizations l) => l.environmentsIdleStop;
String _idleStopLabelDetail(AppLocalizations l) => l.environmentsIdleStopHelp;
