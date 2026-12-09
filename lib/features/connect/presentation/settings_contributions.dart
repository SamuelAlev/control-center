import 'package:control_center/features/connect/presentation/settings/connect_section.dart';
import 'package:control_center/features/connect/presentation/settings/workspace_connect_section.dart';
import 'package:control_center/features/settings/settings_extensions.dart';
import 'package:control_center/features/settings/settings_search.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:flutter/widgets.dart';

/// What `connect` puts into settings: the server's Control Center Connect
/// card on Server → Single sign-on, above this server's own provider apps
/// (Connect decides which lanes need an own app at all), and the workspace's
/// own Connect choice at the top of Workspace → Integrations, where it
/// decides whose apps every provider card below uses.
const List<SettingsSectionContribution> connectSettingsSections = [
  SettingsSectionContribution(
    id: 'connect.connect',
    slot: SettingsSlot.serverSignIn,
    order: 10,
    builder: _buildConnect,
    visible: watchConnectSectionApplies,
  ),
  SettingsSectionContribution(
    id: 'connect.workspace',
    slot: SettingsSlot.workspaceIntegrations,
    order: 10,
    builder: _buildWorkspaceConnect,
    visible: watchWorkspaceConnectApplies,
  ),
];

/// What the settings search finds of the Connect cards: the server's on
/// Single sign-on, the workspace's on Integrations.
const List<SettingsSearchEntry> connectSettingsSearchEntries = [
  SettingsSearchEntry(
    pageId: 'server.sso',
    title: _connectLabel,
    detail: _serverConnectDetail,
  ),
  SettingsSearchEntry(pageId: 'server.sso', title: _rotateKeyLabel),
  SettingsSearchEntry(
    pageId: 'workspace.integrations',
    title: _connectLabel,
    detail: _workspaceConnectDetail,
  ),
  SettingsSearchEntry(
    pageId: 'workspace.integrations',
    title: _signInAppsLabel,
  ),
  SettingsSearchEntry(
    pageId: 'workspace.integrations',
    title: _lanesLabel,
    detail: _lanesLabelDetail,
  ),
  SettingsSearchEntry(
    pageId: 'server.sso',
    title: _serverLanesLabel,
    detail: _serverLanesLabelDetail,
  ),
  SettingsSearchEntry(
    pageId: 'server.sso',
    title: _serverInstallIdLabel,
    detail: _serverInstallIdLabelDetail,
  ),
  SettingsSearchEntry(
    pageId: 'workspace.integrations',
    title: _ownAppsLabel,
    detail: _ownAppsLabelDetail,
  ),
  SettingsSearchEntry(
    pageId: 'workspace.integrations',
    title: _customServerLabel,
    detail: _customServerLabelDetail,
  ),
  SettingsSearchEntry(
    pageId: 'workspace.integrations',
    title: _installIdLabel,
    detail: _installIdLabelDetail,
  ),
];

Widget _buildConnect(BuildContext context) => const ConnectSection();

Widget _buildWorkspaceConnect(BuildContext context) =>
    const WorkspaceConnectSection();

// Tear-offs, so the search entries stay `const`.
String _connectLabel(AppLocalizations l) => l.connectTitle;
String _rotateKeyLabel(AppLocalizations l) => l.connectRotateKey;
String _signInAppsLabel(AppLocalizations l) => l.connectFactMode;
String _lanesLabel(AppLocalizations l) => l.connectLanesTitle;

// The sentence each row prints under its label.
String _serverConnectDetail(AppLocalizations l) => l.connectDescription;
String _workspaceConnectDetail(AppLocalizations l) =>
    l.workspaceConnectDescription;
String _lanesLabelDetail(AppLocalizations l) =>
    l.workspaceConnectLanesDescription;
String _serverLanesLabel(AppLocalizations l) => l.connectLanesTitle;
String _serverLanesLabelDetail(AppLocalizations l) => l.connectLanesDescription;
String _serverInstallIdLabel(AppLocalizations l) => l.connectInstallId;
String _serverInstallIdLabelDetail(AppLocalizations l) =>
    l.connectInstallIdHint;
String _ownAppsLabel(AppLocalizations l) => l.connectModeOwn;
String _ownAppsLabelDetail(AppLocalizations l) => l.workspaceConnectOwnHint;
String _customServerLabel(AppLocalizations l) => l.connectModeCustom;
String _customServerLabelDetail(AppLocalizations l) => l.connectModeCustomHint;
String _installIdLabel(AppLocalizations l) => l.connectInstallId;
String _installIdLabelDetail(AppLocalizations l) => l.connectInstallIdHint;
