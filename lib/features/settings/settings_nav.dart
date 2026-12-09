import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/router/routes.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/widgets.dart';

/// Who a setting affects — the axis the settings surface is organised around.
///
/// The old grouping was by topic (General / Agents / Workspace / Integrations /
/// System), which made sense for a solo, single-workspace desktop tool. Now
/// that the product is multi-user, multi-workspace and multi-device, the
/// question an operator actually asks is "who does changing this affect?" and
/// nothing in the UI answered it: a value in NSUserDefaults on one laptop and a
/// workspace policy every member reads rendered identically.
enum SettingScope {
  /// Follows the signed-in user to every device they sign in from.
  user,

  /// This machine only. Never leaves it — hardware, filesystem paths, window
  /// geometry, or anything read before the RPC session exists.
  device,

  /// Affects everyone in the current workspace.
  workspace,

  /// Affects every workspace on this server install.
  server,
}

String _environmentDetailRoute(String workspaceId) =>
    settingsEnvironmentRoute(workspaceId, ':definitionId');

String _memoryFactDetailRoute(String workspaceId) =>
    memoryFactRoute(workspaceId, ':factId');

String _memoryPolicyDetailRoute(String workspaceId) =>
    memoryPolicyRoute(workspaceId, ':policyId');

String _memoryImprovementDetailRoute(String workspaceId) =>
    memoryImprovementRoute(workspaceId, ':proposalId');

String _scheduleDetailRoute(String workspaceId) =>
    scheduleRoute(workspaceId, ':recordId');

/// A subject on a settings page that people look for by its own name.
///
/// A page that holds several subjects lists them here, so the command palette
/// can offer each one and a link can open the page at it
/// (`settingsSectionRoute`). The page declares the same ids on its
/// `SettingsSubject`s.
@immutable
class SettingsNavSection {
  /// Creates a [SettingsNavSection].
  const SettingsNavSection({
    required this.id,
    required this.icon,
    required this.label,
  });

  /// The `?section=` value, unique within its page.
  final String id;

  /// Glyph beside the subject's name in the command palette.
  final IconData icon;

  /// Localized name of the subject.
  final String Function(AppLocalizations) label;
}

/// One settings destination.
@immutable
class SettingsNavItem {
  /// Creates a [SettingsNavItem].
  const SettingsNavItem({
    required this.id,
    required this.icon,
    required this.label,
    required this.route,
    this.matchesSubroutes = false,
    this.detailRoutes = const [],
    this.sections = const [],
    this.ownerOnly = false,
    this.workspaceAdminsToo = false,
    this.desktopOnly = false,
  });

  /// Stable identifier, used by tests and to key the route registry.
  final String id;

  /// Leading glyph in the settings sidebar (its whole label in the rail).
  final IconData icon;

  /// Localized display name.
  final String Function(AppLocalizations) label;

  /// Builds the concrete path for a workspace.
  final String Function(String workspaceId) route;

  /// When true the item stays selected on `<route>/…` children (e.g. the
  /// pipeline-template editor).
  final bool matchesSubroutes;

  /// Route patterns of the records this page opens. Each shares the page's
  /// breadcrumbs and tab title.
  final List<String Function(String workspaceId)> detailRoutes;

  /// The page's subjects that are found by their own name. Empty for a page
  /// about one thing.
  final List<SettingsNavSection> sections;

  /// When true the destination is hidden from anyone who is not the recorded
  /// SERVER OWNER (the install's operator).
  ///
  /// The server has always refused these writes — every one of them sits
  /// behind the declared `ServerAuthority.serverOwner` authority — but the
  /// client rendered them for every full client and only surfaced the refusal
  /// as an error after the operator had filled in a form. `identity.me`
  /// carries `is_server_owner` precisely so the UI can tell the truth up
  /// front; before this it was decoded and never read.
  final bool ownerOnly;

  /// With [ownerOnly], also shown to anyone who administers a workspace: a
  /// page that reads per-workspace data an admin owns next to the server's
  /// (the audit log), and narrows itself server-side to what each may read.
  final bool workspaceAdminsToo;

  /// When true the destination exists only in the desktop app: it configures
  /// the native process itself (its tray icon, its window, its login launch),
  /// which a browser tab does not have.
  final bool desktopOnly;

  /// Whether this build offers the destination at all. Every list built from
  /// the nav model filters on this, so a browser never shows, cycles to or
  /// searches for a page it cannot render.
  bool get availableHere => !desktopOnly || !kIsWeb;

  /// Whether a person is offered this destination: everyone, unless it is
  /// [ownerOnly]; then the server owner, and workspace admins when
  /// [workspaceAdminsToo].
  bool shownTo({required bool isServerOwner, required bool isWorkspaceAdmin}) =>
      !ownerOnly || isServerOwner || (workspaceAdminsToo && isWorkspaceAdmin);
}

/// A scope-labelled group of settings destinations.
@immutable
class SettingsNavGroup {
  /// Creates a [SettingsNavGroup].
  const SettingsNavGroup({
    required this.scope,
    required this.label,
    required this.items,
  });

  /// The scope every item in this group shares.
  final SettingScope scope;

  /// Localized group heading — "You" / "Workspace" / "Server". The name is the
  /// statement: it says who a change below affects without further prose.
  final String Function(AppLocalizations) label;

  /// The group's destinations, in display order.
  final List<SettingsNavItem> items;
}

/// The settings information architecture — the single source of truth.
///
/// The settings sidebar, the J/K cycle order, the breadcrumb registry and the
/// route title registry all derive from this list. Before it existed, five files each
/// held their own copy of the nav model and drifted: Memory was in the sidebar
/// but missing from the J/K list, so the shortcut silently skipped it and a
/// doc comment described groups ("Resources", "Automation") that no longer
/// existed.
///
/// `settings_nav_test.dart` pins the groups, their order and the scope each
/// path is filed under.
///
/// Ordering rule: a page has ONE scope. Where a feature genuinely spans scopes
/// it is split and cross-linked rather than filed under its dominant scope with
/// the rest hidden — see the Accounts / Voice / Adapters splits, and a
/// person's connected accounts (You → Profile) beside Integrations
/// (Workspace).
///
/// A subject too small for a page of its own shares one with its neighbours
/// in the same scope and is listed in that page's
/// [SettingsNavItem.sections]: the newsfeed and links on You → General;
/// diagnostics, backups and the build on Server → Maintenance.
///
/// The first item is where Settings opens (`settingsLandingRoute`).
const List<SettingsNavGroup> kSettingsNav = [
  SettingsNavGroup(
    scope: SettingScope.user,
    label: _youLabel,
    items: [
      // Who the person is and the accounts they connect for themself. Every
      // sign-in is stored against the person, never the workspace, so it is
      // part of their profile: the workspace's half of each integration
      // stays on Workspace → Integrations, cross-linked.
      SettingsNavItem(
        id: 'you.profile',
        icon: AppIcons.userRound,
        label: _accountProfileLabel,
        route: settingsAccountProfileRoute,
        sections: [
          SettingsNavSection(
            id: 'accounts',
            icon: AppIcons.keyRound,
            label: _linkedAccountsLabel,
          ),
        ],
      ),
      SettingsNavItem(
        id: 'you.appearance',
        icon: AppIcons.paintbrushVertical,
        label: _appearanceLabel,
        route: settingsAppearanceRoute,
      ),
      SettingsNavItem(
        id: 'you.audio',
        icon: AppIcons.audioWaveform,
        label: _audioSettingsLabel,
        route: settingsAudioRoute,
      ),
      SettingsNavItem(
        id: 'you.notifications',
        icon: AppIcons.bell,
        label: _notificationsLabel,
        route: settingsNotificationsRoute,
      ),
      SettingsNavItem(
        id: 'you.commits',
        icon: AppIcons.gitCommit,
        label: _commitsLabel,
        route: settingsCommitsRoute,
      ),
      SettingsNavItem(
        id: 'you.desktop',
        icon: AppIcons.monitor,
        label: _desktopAppLabel,
        route: settingsDesktopAppRoute,
        desktopOnly: true,
      ),
      SettingsNavItem(
        id: 'you.devices',
        icon: AppIcons.smartphone,
        label: _devicesLabel,
        route: settingsRemoteControlRoute,
      ),
      // What does not belong to a page of its own: the reader's feeds and
      // where links from outside the app open.
      SettingsNavItem(
        id: 'you.general',
        icon: AppIcons.slidersHorizontal,
        label: _userGeneralLabel,
        route: settingsGeneralRoute,
        sections: [
          SettingsNavSection(
            id: 'newsfeed',
            icon: AppIcons.newspaper,
            label: _newsfeedLabel,
          ),
          SettingsNavSection(
            id: 'links',
            icon: AppIcons.link,
            label: _linksLabel,
          ),
        ],
      ),
      // Last: the one page whose contents are expected to come and go.
      SettingsNavItem(
        id: 'you.labs',
        icon: AppIcons.flask,
        label: _labsLabel,
        route: settingsLabsRoute,
      ),
    ],
  ),
  SettingsNavGroup(
    scope: SettingScope.workspace,
    label: _workspaceLabel,
    items: [
      SettingsNavItem(
        id: 'workspace.profile',
        icon: AppIcons.userCheck,
        label: _profileLabel,
        route: settingsProfileRoute,
      ),
      SettingsNavItem(
        id: 'workspace.general',
        icon: AppIcons.slidersHorizontal,
        label: _generalLabel,
        route: settingsWorkspaceGeneralRoute,
      ),
      SettingsNavItem(
        id: 'workspace.integrations',
        icon: AppIcons.cable,
        label: _integrationsLabel,
        route: settingsWorkspaceIntegrationsRoute,
      ),
      SettingsNavItem(
        id: 'workspace.meetings',
        icon: AppIcons.video,
        label: _meetingsLabel,
        route: settingsMeetingsRoute,
      ),
      SettingsNavItem(
        id: 'workspace.members',
        icon: AppIcons.users,
        label: _membersLabel,
        route: settingsMembersRoute,
      ),
      SettingsNavItem(
        id: 'workspace.repositories',
        icon: AppIcons.folderGit2,
        label: _repositoriesLabel,
        route: settingsReposRoute,
      ),
      SettingsNavItem(
        id: 'workspace.environments',
        icon: AppIcons.boxes,
        label: _environmentsLabel,
        route: settingsEnvironmentsRoute,
        matchesSubroutes: true,
        detailRoutes: [_environmentDetailRoute],
      ),
      SettingsNavItem(
        id: 'workspace.agents',
        icon: AppIcons.bot,
        label: _agentsLabel,
        route: settingsAgentsRoute,
      ),
      SettingsNavItem(
        id: 'workspace.skills',
        icon: AppIcons.sparkles,
        label: _skillsLabel,
        route: settingsSkillsRoute,
      ),
      SettingsNavItem(
        id: 'workspace.memory',
        icon: AppIcons.brain,
        label: _memoryLabel,
        route: memoryRoute,
        matchesSubroutes: true,
        detailRoutes: [
          _memoryFactDetailRoute,
          _memoryPolicyDetailRoute,
          _memoryImprovementDetailRoute,
        ],
      ),
      SettingsNavItem(
        id: 'workspace.permissions',
        icon: AppIcons.scale,
        label: _permissionsLabel,
        route: settingsGuardrailsRoute,
      ),
      SettingsNavItem(
        id: 'workspace.code_mode',
        icon: AppIcons.code,
        label: _codeModeLabel,
        route: settingsCodeModeRoute,
      ),
      SettingsNavItem(
        id: 'workspace.schedules',
        icon: AppIcons.clock,
        label: _schedulesLabel,
        route: settingsSchedulesRoute,
        matchesSubroutes: true,
        detailRoutes: [_scheduleDetailRoute],
      ),
      SettingsNavItem(
        id: 'workspace.pipelines',
        icon: AppIcons.workflow,
        label: _pipelinesLabel,
        route: settingsPipelinesRoute,
        matchesSubroutes: true,
      ),
    ],
  ),
  SettingsNavGroup(
    scope: SettingScope.server,
    label: _serverLabel,
    items: [
      SettingsNavItem(
        id: 'server.connection',
        icon: AppIcons.plug,
        label: _connectionLabel,
        route: settingsServerConnectionRoute,
      ),
      SettingsNavItem(
        id: 'server.sso',
        ownerOnly: true,
        icon: AppIcons.shieldCheck,
        label: _ssoLabel,
        route: settingsSsoRoute,
      ),
      SettingsNavItem(
        id: 'server.providers',
        icon: AppIcons.sparkles,
        label: _providersLabel,
        route: settingsAdaptersRoute,
      ),
      SettingsNavItem(
        id: 'server.mcp',
        ownerOnly: true,
        // Workspace admins manage their workspace's MCP servers here.
        workspaceAdminsToo: true,
        icon: AppIcons.puzzle,
        label: _mcpLabel,
        route: settingsMcpRoute,
      ),
      SettingsNavItem(
        id: 'server.voice',
        icon: AppIcons.mic,
        label: _voiceLabel,
        route: settingsVoiceMeetingsRoute,
      ),
      SettingsNavItem(
        id: 'server.rigs',
        icon: AppIcons.monitor,
        label: _rigsLabel,
        route: settingsRigsRoute,
      ),
      SettingsNavItem(
        id: 'server.sandbox',
        icon: AppIcons.shield,
        label: _sandboxLabel,
        route: settingsSandboxRoute,
      ),
      SettingsNavItem(
        id: 'server.people',
        ownerOnly: true,
        icon: AppIcons.users,
        label: _serverPeopleLabel,
        route: settingsServerPeopleRoute,
      ),
      SettingsNavItem(
        id: 'server.audit',
        ownerOnly: true,
        workspaceAdminsToo: true,
        icon: AppIcons.activity,
        label: _serverAuditLabel,
        route: settingsServerAuditRoute,
      ),
      // What keeps the install healthy, last: how it is isolated and what
      // it logs, its backups, and the build it runs.
      SettingsNavItem(
        id: 'server.maintenance',
        icon: AppIcons.wrench,
        label: _maintenanceLabel,
        route: settingsMaintenanceRoute,
        sections: [
          SettingsNavSection(
            id: 'diagnostics',
            icon: AppIcons.shieldCheck,
            label: _diagnosticsLabel,
          ),
          SettingsNavSection(
            id: 'backup',
            icon: AppIcons.archive,
            label: _backupLabel,
          ),
          SettingsNavSection(
            id: 'about',
            icon: AppIcons.info,
            label: _aboutLabel,
          ),
        ],
      ),
    ],
  ),
];

/// Every settings destination, flattened in sidebar order.
///
/// This is what the J/K cycle walks, so it cannot drift from what is displayed.
List<SettingsNavItem> get kSettingsNavItems => [
  for (final group in kSettingsNav) ...group.items,
];

/// The destinations this build offers ([SettingsNavItem.availableHere]), in
/// sidebar order.
List<SettingsNavItem> get kAvailableSettingsNavItems => [
  for (final item in kSettingsNavItems)
    if (item.availableHere) item,
];

/// The destinations the sidebar lists for this person, in its order: what
/// the J/K cycle walks, so the shortcut never lands on a page the sidebar
/// does not offer.
List<SettingsNavItem> settingsNavItemsShownTo({
  required bool isServerOwner,
  required bool isWorkspaceAdmin,
}) => [
  for (final item in kAvailableSettingsNavItems)
    if (item.shownTo(
      isServerOwner: isServerOwner,
      isWorkspaceAdmin: isWorkspaceAdmin,
    ))
      item,
];

// Tear-offs, so the nav model stays a `const` list. A closure would make each
// entry non-const and the whole structure rebuild per frame.
String _youLabel(AppLocalizations l) => l.settingsScopeYou;
String _workspaceLabel(AppLocalizations l) => l.settingsScopeWorkspace;
String _serverLabel(AppLocalizations l) => l.settingsScopeServer;

String _accountProfileLabel(AppLocalizations l) => l.accountProfileTitle;
String _profileLabel(AppLocalizations l) => l.settingsProfile;
String _appearanceLabel(AppLocalizations l) => l.appearance;
String _notificationsLabel(AppLocalizations l) => l.notifications;
String _commitsLabel(AppLocalizations l) => l.commits;
String _audioSettingsLabel(AppLocalizations l) => l.settingsAudio;
String _desktopAppLabel(AppLocalizations l) => l.navDesktopApp;
String _devicesLabel(AppLocalizations l) => l.settingsYourDevices;
String _newsfeedLabel(AppLocalizations l) => l.newsfeedLabel;
String _linksLabel(AppLocalizations l) => l.settingsLinks;
String _linkedAccountsLabel(AppLocalizations l) => l.linkedAccountsTitle;
String _userGeneralLabel(AppLocalizations l) => l.settingsUserGeneral;
String _labsLabel(AppLocalizations l) => l.settingsLabs;

String _generalLabel(AppLocalizations l) => l.settingsWorkspaceGeneral;
String _integrationsLabel(AppLocalizations l) =>
    l.settingsWorkspaceIntegrations;
String _meetingsLabel(AppLocalizations l) => l.navMeetings;
String _membersLabel(AppLocalizations l) => l.membersNav;
String _agentsLabel(AppLocalizations l) => l.agents;
String _repositoriesLabel(AppLocalizations l) => l.repositories;
String _environmentsLabel(AppLocalizations l) => l.environmentsTitle;
String _skillsLabel(AppLocalizations l) => l.skills;
String _memoryLabel(AppLocalizations l) => l.navMemory;
String _permissionsLabel(AppLocalizations l) => l.agentPermissions;
String _codeModeLabel(AppLocalizations l) => l.codeModeTitle;
String _schedulesLabel(AppLocalizations l) => l.dispatchSettingsTitle;
String _pipelinesLabel(AppLocalizations l) => l.pipelineTemplatesNav;

String _connectionLabel(AppLocalizations l) => l.settingsServerConnection;
String _ssoLabel(AppLocalizations l) => l.settingsServerSso;
String _providersLabel(AppLocalizations l) => l.settingsModelProviders;
String _mcpLabel(AppLocalizations l) => l.mcpServers;
String _serverAuditLabel(AppLocalizations l) => l.settingsAuditLog;
String _serverPeopleLabel(AppLocalizations l) => l.settingsServerPeople;
String _voiceLabel(AppLocalizations l) => l.settingsVoiceModels;
String _sandboxLabel(AppLocalizations l) => l.settingsSandboxLabel;

String _rigsLabel(AppLocalizations l) => l.navRigs;
String _maintenanceLabel(AppLocalizations l) => l.settingsMaintenance;
String _diagnosticsLabel(AppLocalizations l) => l.settingsDiagnostics;
String _backupLabel(AppLocalizations l) => l.settingsBackupRestore;
String _aboutLabel(AppLocalizations l) => l.settingsAbout;
