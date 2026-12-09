import 'package:control_center/features/agents/presentation/screens/agent_registry_screen.dart';
import 'package:control_center/features/agents/presentation/widgets/org_chart_view.dart';
import 'package:control_center/features/agents/providers/agent_providers.dart';
import 'package:control_center/features/settings/settings_extensions.dart';
import 'package:control_center/features/settings/settings_search.dart';
import 'package:control_center/features/workspaces/providers/workspace_providers.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// What `agents` puts into settings.
///
/// The registry page itself, plus the org chart as one of its views — the same
/// mechanism other features use, so the feature that owns the screen has no
/// privileged path into it and the toolbar renders one uniform list.
const List<SettingsBody> agentsSettingsBodies = [
  SettingsBody(navItemId: 'workspace.agents', builder: _buildRegistry),
];

/// The org chart, offered as an alternate reading of the whole roster.
///
/// It takes the entire body rather than sitting in the detail pane beside the
/// list: a hierarchy is laid out across the full width of its widest
/// generation, so squeezed into a ~600px pane next to a rail it had to scroll
/// sideways to show a five-agent org. It is a view OF the roster, so having
/// the roster next to it was showing the same five agents twice anyway.
const List<AgentRegistryView> agentsRegistryViews = [
  AgentRegistryView(
    id: 'agents.org-chart',
    label: _orgChartLabel,
    icon: AppIcons.network,
    replacesRoster: true,
    builder: _buildOrgChart,
  ),
];

/// What the settings search finds on the agents page: the roster's own
/// controls and the fields that shape an agent.
const List<SettingsSearchEntry> agentsSettingsSearchEntries = [
  SettingsSearchEntry(pageId: 'workspace.agents', title: _newAgentLabel),
  SettingsSearchEntry(pageId: 'workspace.agents', title: _orgChartLabel),
  SettingsSearchEntry(pageId: 'workspace.agents', title: _systemPromptLabel),
  SettingsSearchEntry(pageId: 'workspace.agents', title: _personaLabel),
  SettingsSearchEntry(pageId: 'workspace.agents', title: _reasoningLabel),
];

/// The agents of the active workspace, by the name the roster shows.
const List<SettingsSearchSource> agentsSettingsSearchSources = [
  SettingsSearchSource(pageId: 'workspace.agents', names: _agentNames),
];

Iterable<String> _agentNames(Ref ref) sync* {
  final workspaceId = ref.watch(activeWorkspaceIdProvider);
  if (workspaceId == null) {
    return;
  }
  final agents =
      ref.watch(workspaceAgentsProvider(workspaceId)).value ?? const [];
  for (final agent in agents) {
    yield agent.name;
  }
}

Widget _buildRegistry(BuildContext context) => const AgentRegistryScreen();

// The chart owns its own (two-axis) scrolling — a hierarchy is wider than its
// pane more often than not — so it is handed the pane whole.
Widget _buildOrgChart(BuildContext context, String workspaceId) =>
    OrgChartView(workspaceId: workspaceId);

// Tear-offs, so the contribution lists stay `const`.
String _orgChartLabel(AppLocalizations l) => l.orgChart;
String _newAgentLabel(AppLocalizations l) => l.newAgent;
String _systemPromptLabel(AppLocalizations l) => l.systemPromptLabel;
String _personaLabel(AppLocalizations l) => l.persona;
String _reasoningLabel(AppLocalizations l) => l.reasoningEffort;
