import 'package:control_center/features/settings/settings_search.dart';
import 'package:control_center/l10n/app_localizations.dart';

/// What the settings search finds on the memory page.
const List<SettingsSearchEntry> memorySettingsSearchEntries = [
  SettingsSearchEntry(pageId: 'workspace.memory', title: _factsLabel),
  SettingsSearchEntry(pageId: 'workspace.memory', title: _policiesLabel),
  SettingsSearchEntry(pageId: 'workspace.memory', title: _improvementsLabel),
  SettingsSearchEntry(pageId: 'workspace.memory', title: _graphLabel),
];

// Tear-offs, so the search entries stay `const`.
String _factsLabel(AppLocalizations l) => l.memoryTabFacts;
String _policiesLabel(AppLocalizations l) => l.memoryTabPolicies;
String _improvementsLabel(AppLocalizations l) => l.improvementsTitle;
String _graphLabel(AppLocalizations l) => l.memoryTabGraph;
