import 'package:control_center/features/sandboxing/presentation/settings/sandbox_settings_view.dart';
import 'package:control_center/features/sandboxing/providers/sandbox_exec_grant_providers.dart';
import 'package:control_center/features/settings/settings_extensions.dart';
import 'package:control_center/features/settings/settings_search.dart';
import 'package:control_center/features/workspaces/providers/workspace_providers.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// What `sandboxing` puts into settings: the executable-grants page — which
/// working copies the operator has allowed agents to run programs from.
const List<SettingsBody> sandboxingSettingsBodies = [
  SettingsBody(navItemId: 'server.sandbox', builder: _buildSandbox),
];

/// What the settings search finds on the sandbox page. The backend picker
/// is on Server → Maintenance, and listed there.
const List<SettingsSearchEntry> sandboxingSettingsSearchEntries = [
  SettingsSearchEntry(
    pageId: 'server.sandbox',
    title: _execGrantsLabel,
    detail: _execGrantsLabelDetail,
  ),
];

/// The working copies the active workspace has a decision for, by the path
/// each row shows: the first page the list loads, unfiltered.
const List<SettingsSearchSource> sandboxingSettingsSearchSources = [
  SettingsSearchSource(pageId: 'server.sandbox', names: _grantPaths),
];

Iterable<String> _grantPaths(Ref ref) sync* {
  final workspaceId = ref.watch(activeWorkspaceIdProvider);
  if (workspaceId == null || workspaceId.isEmpty) {
    return;
  }
  final list = ref
      .watch(sandboxExecGrantsProvider((workspaceId: workspaceId, query: '')))
      .value;
  final grants = list?.grants ?? const [];
  for (final grant in grants) {
    yield grant.path;
  }
}

Widget _buildSandbox(BuildContext context) => const SandboxSettingsView();

// Tear-offs, so the search entries stay `const`.
String _execGrantsLabel(AppLocalizations l) => l.sandboxExecGrantsTitle;

// The sentence each row prints under its label.
String _execGrantsLabelDetail(AppLocalizations l) =>
    l.sandboxExecGrantsSubtitle;
