import 'package:cc_domain/core/domain/entities/agent.dart';
import 'package:control_center/features/memory/presentation/widgets/agent_working_memory_panel.dart';
import 'package:control_center/features/settings/settings_extensions.dart';
import 'package:control_center/features/settings/settings_search.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:flutter/widgets.dart';

/// What `memory` puts into settings: the working-memory panel, as a tab on the
/// agent registry's detail pane.
///
/// The workspace comes off the [Agent] rather than the route — an agent belongs
/// to exactly one workspace and that is what scopes the read, so a panel opened
/// from anywhere addresses the same memory.
const List<AgentSettingsTab> memoryAgentSettingsTabs = [
  AgentSettingsTab(
    id: 'memory.working-memory',
    label: _memoryLabel,
    order: 10,
    builder: _buildWorkingMemory,
  ),
];

/// What the settings search finds on the memory page, and the working
/// memory tab this feature adds to each agent.
const List<SettingsSearchEntry> memorySettingsSearchEntries = [
  SettingsSearchEntry(pageId: 'workspace.memory', title: _factsLabel),
  SettingsSearchEntry(pageId: 'workspace.memory', title: _policiesLabel),
  SettingsSearchEntry(pageId: 'workspace.memory', title: _improvementsLabel),
  SettingsSearchEntry(pageId: 'workspace.memory', title: _graphLabel),
  SettingsSearchEntry(pageId: 'workspace.agents', title: _workingMemoryLabel),
];

Widget _buildWorkingMemory(BuildContext context, Agent agent) =>
    AgentWorkingMemoryPanel(workspaceId: agent.workspaceId, agentId: agent.id);

// Tear-off, so the contribution list stays `const`.
String _memoryLabel(AppLocalizations l) => l.memoryLabel;

// Tear-offs, so the search entries stay `const`.
String _factsLabel(AppLocalizations l) => l.memoryTabFacts;
String _policiesLabel(AppLocalizations l) => l.memoryTabPolicies;
String _improvementsLabel(AppLocalizations l) => l.improvementsTitle;
String _graphLabel(AppLocalizations l) => l.memoryTabGraph;
String _workingMemoryLabel(AppLocalizations l) => l.workingMemory;
