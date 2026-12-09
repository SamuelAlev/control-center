import 'package:cc_domain/features/mcp/domain/ports/workspace_mcp_server_control.dart';
import 'package:control_center/core/infrastructure/speech/voice_model_control.dart';
import 'package:control_center/di/demo_providers.dart';
import 'package:control_center/features/identity/providers/identity_providers.dart';
import 'package:control_center/features/mcp/providers/workspace_mcp_servers_provider.dart';
import 'package:control_center/features/pipelines/providers/pipeline_providers.dart';
import 'package:control_center/features/settings/presentation/widgets/skills_settings.dart';
import 'package:control_center/features/settings/providers/claude_account_providers.dart';
import 'package:control_center/features/settings/providers/governance_providers.dart';
import 'package:control_center/features/settings/providers/harness_providers_providers.dart';
import 'package:control_center/features/settings/providers/server_connection_provider.dart';
import 'package:control_center/features/settings/providers/skill_source_providers.dart';
import 'package:control_center/features/settings/settings_search.dart';
import 'package:control_center/features/workspaces/providers/workspace_providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// The names the pages settings owns show from their data, for the sidebar
/// search. Each source watches what its page watches, behind the same gates,
/// so the search never finds a name the page would not show the reader.
const List<SettingsSearchSource> settingsOwnSearchSources = [
  SettingsSearchSource(pageId: 'server.connection', names: _serverNames),
  SettingsSearchSource(pageId: 'server.providers', names: _providerNames),
  SettingsSearchSource(pageId: 'server.mcp', names: _mcpServerNames),
  SettingsSearchSource(pageId: 'server.voice', names: _voiceModelNames),
  SettingsSearchSource(pageId: 'server.people', names: _peopleNames),
  SettingsSearchSource(
    pageId: 'server.maintenance',
    sectionId: 'backup',
    names: _workspaceNames,
  ),
  SettingsSearchSource(pageId: 'workspace.members', names: _memberNames),
  SettingsSearchSource(pageId: 'workspace.skills', names: _skillNames),
  SettingsSearchSource(pageId: 'workspace.pipelines', names: _templateNames),
];

// The servers this client has paired with, by the name each row shows and
// the host of the address under it. The fingerprint is not a name.
Iterable<String> _serverNames(Ref ref) sync* {
  for (final entry in ref.watch(serverListProvider).entries) {
    yield entry.name;
    final host = entry.descriptor.paths.firstOrNull?.rpcUri?.host ?? '';
    if (host.isNotEmpty) {
      yield host;
    }
  }
}

// The providers and the label of each credential (an account or a key's
// name). The masked key tail is never one.
Iterable<String> _providerNames(Ref ref) sync* {
  final providers = ref.watch(harnessProvidersProvider).value ?? const [];
  for (final provider in providers) {
    yield provider.displayName;
    for (final credential in provider.credentials) {
      if (credential.label case final label?) {
        yield label;
      }
    }
  }
  final views = ref.watch(claudeAccountsProvider).value ?? const [];
  for (final view in views) {
    yield view.account.label;
  }
}

// The workspace's servers only reach admins; the reader's own always do.
Iterable<String> _mcpServerNames(Ref ref) sync* {
  final workspaceId = ref.watch(activeWorkspaceIdProvider);
  if (workspaceId == null || ref.watch(isDemoServerProvider)) {
    return;
  }
  final isAdmin = ref.watch(myWorkspaceRoleProvider(workspaceId))?.isAdmin;
  for (final scope in McpServerScope.values) {
    if (scope == McpServerScope.workspace && isAdmin != true) {
      continue;
    }
    final servers = ref.watch(
      workspaceMcpServersProvider((workspaceId: workspaceId, scope: scope)),
    );
    final entries = servers.value ?? const [];
    for (final entry in entries) {
      yield entry.definition.name;
    }
  }
}

// The speech models this server offers, by their full names.
Iterable<String> _voiceModelNames(Ref ref) sync* {
  final catalog = ref.watch(voiceModelCatalogProvider).value;
  final models = catalog?.models ?? const [];
  for (final model in models) {
    yield model.displayName;
  }
}

// Only the server owner sees the people page's list. Addresses are not
// names, so a person is found by name or handle.
Iterable<String> _peopleNames(Ref ref) sync* {
  if (!ref.watch(isServerOwnerProvider)) {
    return;
  }
  final users = ref.watch(usersByIdProvider).value ?? const {};
  for (final user in users.values) {
    yield user.displayName;
    if (user.handle.isNotEmpty) {
      yield '@${user.handle}';
    }
  }
}

// The workspaces the scheduled backups card lists.
Iterable<String> _workspaceNames(Ref ref) sync* {
  final workspaces = ref.watch(workspacesProvider).value ?? const [];
  for (final workspace in workspaces) {
    yield workspace.name;
  }
}

// The active workspace's members, by the name and handle the roster shows,
// and the custom roles an admin picks from. Invites are addresses, not
// names.
Iterable<String> _memberNames(Ref ref) sync* {
  final workspaceId = ref.watch(activeWorkspaceIdProvider);
  if (workspaceId == null) {
    return;
  }
  final users = ref.watch(usersByIdProvider).value ?? const {};
  final members =
      ref.watch(workspaceMembersProvider(workspaceId)).value ?? const [];
  for (final member in members) {
    final user = users[member.userId];
    if (user == null) {
      continue;
    }
    yield user.displayName;
    if (user.handle.isNotEmpty) {
      yield '@${user.handle}';
    }
  }
  if (ref.watch(myWorkspaceRoleProvider(workspaceId))?.isAdmin ?? false) {
    final roles = ref.watch(workspaceCustomRolesProvider).value ?? const [];
    for (final role in roles) {
      yield role.name;
    }
  }
}

// The active workspace's skills and the repositories it takes skills from.
Iterable<String> _skillNames(Ref ref) sync* {
  final workspaceId = ref.watch(activeWorkspaceIdProvider);
  if (workspaceId == null) {
    return;
  }
  final skills = ref.watch(skillListProvider(workspaceId)).value ?? const [];
  for (final skill in skills) {
    yield skill.name;
  }
  final sources =
      ref.watch(skillSourcesProvider(workspaceId)).value ?? const [];
  for (final source in sources) {
    yield source.fullName;
  }
}

// The active workspace's pipeline templates.
Iterable<String> _templateNames(Ref ref) sync* {
  final workspaceId = ref.watch(activeWorkspaceIdProvider);
  if (workspaceId == null) {
    return;
  }
  final templates =
      ref.watch(pipelineTemplatesProvider(workspaceId)).value ?? const [];
  for (final template in templates) {
    yield template.name;
  }
}
