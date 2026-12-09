import 'package:cc_domain/core/domain/value_objects/forge_host.dart';
import 'package:control_center/di/demo_providers.dart';
import 'package:control_center/features/forge/presentation/widgets/forge_account_status_line.dart';
import 'package:control_center/features/forge/presentation/widgets/forge_connections_card.dart';
import 'package:control_center/features/forge/presentation/widgets/workspace_automation_tokens_card.dart';
import 'package:control_center/features/forge/presentation/widgets/workspace_github_app_card.dart';
import 'package:control_center/features/forge/providers/forge_providers.dart';
import 'package:control_center/features/forge/providers/workspace_github_providers.dart';
import 'package:control_center/features/settings/settings_extensions.dart';
import 'package:control_center/features/settings/settings_search.dart';
import 'package:control_center/features/workspaces/providers/workspace_providers.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// What `forge` puts into settings.
///
/// On You → Profile, under Connected accounts: the person's own forge accounts
/// (their GitHub sign-in, their GitLab and Bitbucket tokens).
///
/// On Workspace → Integrations, the Code hosting group: a line naming the
/// reader's own forge accounts (linking to the page above), the GitHub App
/// the workspace runs on (where it is installed, and its credentials while
/// the workspace uses its own apps), then the GitLab and Bitbucket
/// automation tokens (admins).
const List<SettingsSectionContribution> forgeSettingsSections = [
  SettingsSectionContribution(
    id: 'forge.connections',
    slot: SettingsSlot.userAccounts,
    order: 20,
    builder: _buildForgeConnections,
  ),
  SettingsSectionContribution(
    id: 'forge.account-status',
    slot: SettingsSlot.workspaceIntegrations,
    order: 20,
    builder: _buildForgeAccountStatus,
    visible: watchForgeAccountStatusApplies,
  ),
  SettingsSectionContribution(
    id: 'forge.github-app',
    slot: SettingsSlot.workspaceIntegrations,
    order: 21,
    builder: _buildWorkspaceGitHubApp,
    visible: watchWorkspaceGitHubAppApplies,
  ),
  SettingsSectionContribution(
    id: 'forge.automation-tokens',
    slot: SettingsSlot.workspaceIntegrations,
    order: 22,
    builder: _buildWorkspaceAutomationTokens,
    visible: watchWorkspaceAutomationTokensApplies,
  ),
];

/// What the settings search finds of the code hosting cards: the person's
/// connections under You → Profile, the workspace's app and tokens on
/// Integrations, and every forge each lists by name.
List<SettingsSearchEntry> get forgeSettingsSearchEntries => [
  const SettingsSearchEntry(
    pageId: 'you.profile',
    sectionId: 'accounts',
    title: _codeHostingLabel,
  ),
  const SettingsSearchEntry(
    pageId: 'workspace.integrations',
    title: _gitHubAppLabel,
    detail: _gitHubAppLabelDetail,
  ),
  const SettingsSearchEntry(
    pageId: 'workspace.integrations',
    title: _installationsLabel,
    detail: _installationsLabelDetail,
  ),
  const SettingsSearchEntry(
    pageId: 'workspace.integrations',
    title: _automationTokensLabel,
    detail: _automationTokensLabelDetail,
  ),
  const SettingsSearchEntry(
    pageId: 'workspace.integrations',
    title: _actingLabel,
    detail: _actingLabelDetail,
  ),
  const SettingsSearchEntry(
    pageId: 'workspace.integrations',
    title: _signInAppLabel,
    detail: _signInAppLabelDetail,
  ),
  for (final forge in ForgeHost.supported) ...[
    SettingsSearchEntry.named(
      pageId: 'you.profile',
      sectionId: 'accounts',
      name: forge.displayName,
    ),
    SettingsSearchEntry.named(
      pageId: 'workspace.integrations',
      name: forge.displayName,
    ),
  ],
];

/// The accounts the code hosting cards name: the person's own on each forge
/// under You → Profile, and the accounts the workspace's GitHub App is
/// installed on, on Integrations.
const List<SettingsSearchSource> forgeSettingsSearchSources = [
  SettingsSearchSource(
    pageId: 'you.profile',
    sectionId: 'accounts',
    names: _connectionNames,
  ),
  SettingsSearchSource(
    pageId: 'workspace.integrations',
    names: _installationNames,
  ),
];

// A demo server has no `forge.*` ops, so the card lists nothing to find.
Iterable<String> _connectionNames(Ref ref) sync* {
  if (ref.watch(isDemoServerProvider)) {
    return;
  }
  final connections = ref.watch(forgeConnectionsProvider).value ?? const [];
  for (final connection in connections) {
    if (connection.username.isNotEmpty) {
      yield connection.username;
    }
  }
}

// The installations show only once the workspace's GitHub status has
// arrived, which members and a demo server never get.
Iterable<String> _installationNames(Ref ref) sync* {
  final workspaceId = ref.watch(activeWorkspaceIdProvider);
  if (workspaceId == null ||
      ref.watch(workspaceGitHubStatusProvider).value == null) {
    return;
  }
  final installations =
      ref.watch(githubInstallationsProvider(workspaceId)).value ?? const [];
  for (final installation in installations) {
    yield installation.accountLogin;
  }
}

Widget _buildForgeConnections(BuildContext context) =>
    const ForgeConnectionsCard();

Widget _buildForgeAccountStatus(BuildContext context) =>
    const ForgeAccountStatusLine();

Widget _buildWorkspaceGitHubApp(BuildContext context) =>
    const WorkspaceGitHubAppCard();

Widget _buildWorkspaceAutomationTokens(BuildContext context) =>
    const WorkspaceAutomationTokensCard();

// Tear-offs, so the search entries stay `const`.
String _codeHostingLabel(AppLocalizations l) => l.forgeConnections;
String _gitHubAppLabel(AppLocalizations l) => l.workspaceGitHubAppTitle;
String _installationsLabel(AppLocalizations l) => l.githubInstallations;
String _automationTokensLabel(AppLocalizations l) => l.automationTokensTitle;
String _actingLabel(AppLocalizations l) => l.workspaceGitHubAppActingTitle;
String _signInAppLabel(AppLocalizations l) => l.providerAppsGroupSignIn;

// The sentence each row prints under its label.
String _gitHubAppLabelDetail(AppLocalizations l) =>
    '${l.workspaceGitHubAppSharedDescription} ${l.workspaceGitHubAppOwnDescription}';
String _installationsLabelDetail(AppLocalizations l) =>
    l.githubInstallationsDescription;
String _automationTokensLabelDetail(AppLocalizations l) =>
    l.automationTokensWorkspaceHint;
String _actingLabelDetail(AppLocalizations l) =>
    l.workspaceGitHubAppActingDescription;
String _signInAppLabelDetail(AppLocalizations l) =>
    l.providerAppsGroupSignInDescription;
