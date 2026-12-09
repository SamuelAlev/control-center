part of 'settings_search_index.dart';

/// The Server pages settings owns. Rigs and Sandbox are their features'
/// bodies, and Connect's card on Single sign-on is the connect feature's.
const List<SettingsSearchEntry> _serverEntries = [
  // Server → Connection & status.
  SettingsSearchEntry(pageId: 'server.connection', title: _serverConnection),
  SettingsSearchEntry(
    pageId: 'server.connection',
    title: _runInThisApp,
    detail: _runInThisAppDetail,
  ),
  SettingsSearchEntry(pageId: 'server.connection', title: _addServer),
  SettingsSearchEntry(
    pageId: 'server.connection',
    title: _shareThisServer,
    detail: _shareThisServerDetail,
  ),
  SettingsSearchEntry(
    pageId: 'server.connection',
    title: _lanDiscovery,
    detail: _lanDiscoveryDetail,
  ),
  SettingsSearchEntry(
    pageId: 'server.connection',
    title: _tunnel,
    detail: _tunnelDetail,
  ),
  SettingsSearchEntry(pageId: 'server.connection', title: _cloudflared),
  SettingsSearchEntry(pageId: 'server.connection', title: _ngrok),
  SettingsSearchEntry(pageId: 'server.connection', title: _tailscale),
  SettingsSearchEntry(pageId: 'server.connection', title: _relay),
  SettingsSearchEntry(pageId: 'server.connection', title: _publicUrl),
  // Server → Single sign-on, with the provider apps card settings adds.
  SettingsSearchEntry(pageId: 'server.sso', title: _saml),
  SettingsSearchEntry(pageId: 'server.sso', title: _openIdConnect),
  SettingsSearchEntry.named(pageId: 'server.sso', name: 'OIDC'),
  SettingsSearchEntry(pageId: 'server.sso', title: _scim, detail: _scimDetail),
  SettingsSearchEntry(pageId: 'server.sso', title: _scimEndpoint),
  SettingsSearchEntry(pageId: 'server.sso', title: _directorySync),
  SettingsSearchEntry(
    pageId: 'server.sso',
    title: _manualPairing,
    detail: _manualPairingDetail,
  ),
  SettingsSearchEntry(
    pageId: 'server.sso',
    title: _ssoIdentityProvider,
    detail: _ssoIdentityProviderDetail,
  ),
  SettingsSearchEntry(
    pageId: 'server.sso',
    title: _idpMetadata,
    detail: _idpMetadataDetail,
  ),
  SettingsSearchEntry(
    pageId: 'server.sso',
    title: _attributeMapping,
    detail: _attributeMappingDetail,
  ),
  SettingsSearchEntry(
    pageId: 'server.sso',
    title: _groupRoleMapping,
    detail: _groupRoleMappingDetail,
  ),
  SettingsSearchEntry(
    pageId: 'server.sso',
    title: _defaultRole,
    detail: _defaultRoleDetail,
  ),
  SettingsSearchEntry(
    pageId: 'server.sso',
    title: _provisionOnLogin,
    detail: _provisionOnLoginDetail,
  ),
  SettingsSearchEntry(pageId: 'server.sso', title: _testConnection),
  SettingsSearchEntry(pageId: 'server.sso', title: _copySpMetadata),
  SettingsSearchEntry(
    pageId: 'server.sso',
    title: _accessAndRoles,
    detail: _accessAndRolesDetail,
  ),
  SettingsSearchEntry(
    pageId: 'server.sso',
    title: _addToEveryWorkspace,
    detail: _addToEveryWorkspaceDetail,
  ),
  SettingsSearchEntry(
    pageId: 'server.sso',
    title: _clockSkew,
    detail: _clockSkewDetail,
  ),
  SettingsSearchEntry(
    pageId: 'server.sso',
    title: _idpInitiated,
    detail: _idpInitiatedDetail,
  ),
  SettingsSearchEntry(
    pageId: 'server.sso',
    title: _signedResponse,
    detail: _signedResponseDetail,
  ),
  SettingsSearchEntry(
    pageId: 'server.sso',
    title: _whatIdpNeeds,
    detail: _whatIdpNeedsDetail,
  ),
  SettingsSearchEntry(
    pageId: 'server.sso',
    title: _acsUrl,
    detail: _acsUrlDetail,
  ),
  SettingsSearchEntry(
    pageId: 'server.sso',
    title: _spMetadataUrl,
    detail: _spMetadataUrlDetail,
  ),
  SettingsSearchEntry(
    pageId: 'server.sso',
    title: _redirectUri,
    detail: _redirectUriDetail,
  ),
  SettingsSearchEntry(
    pageId: 'server.sso',
    title: _signInUrl,
    detail: _signInUrlDetail,
  ),
  SettingsSearchEntry(
    pageId: 'server.sso',
    title: _allowManualPairing,
    detail: _allowManualPairingDetail,
  ),
  SettingsSearchEntry(
    pageId: 'server.sso',
    title: _spEntityId,
    detail: _spEntityIdDetail,
  ),
  SettingsSearchEntry(
    pageId: 'server.sso',
    title: _issuerUrl,
    detail: _issuerUrlDetail,
  ),
  SettingsSearchEntry(
    pageId: 'server.sso',
    title: _clientId,
    detail: _clientIdDetail,
  ),
  SettingsSearchEntry(
    pageId: 'server.sso',
    title: _actingAsServer,
    detail: _actingAsServerDetail,
  ),
  SettingsSearchEntry(
    pageId: 'server.sso',
    title: _signingPeopleIn,
    detail: _signingPeopleInDetail,
  ),
  SettingsSearchEntry(
    pageId: 'server.sso',
    title: _prConversations,
    detail: _prConversationsDetail,
  ),
  SettingsSearchEntry(
    pageId: 'server.sso',
    title: _askingOnGitHub,
    detail: _askingOnGitHubDetail,
  ),
  SettingsSearchEntry(
    pageId: 'server.sso',
    title: _providerApps,
    detail: _providerAppsDetail,
  ),
  SettingsSearchEntry(
    pageId: 'server.sso',
    title: _createGitHubApp,
    detail: _createGitHubAppDetail,
  ),
  // Server → Model providers. The provider and runner names are in
  // `_providerNameEntries`, read from their catalogs.
  SettingsSearchEntry(
    pageId: 'server.providers',
    title: _providersAndModels,
    detail: _providersAndModelsDetail,
  ),
  SettingsSearchEntry(pageId: 'server.providers', title: _addProvider),
  SettingsSearchEntry(pageId: 'server.providers', title: _customProviders),
  SettingsSearchEntry(pageId: 'server.providers', title: _openAiCompatible),
  SettingsSearchEntry(pageId: 'server.providers', title: _anthropicCompatible),
  SettingsSearchEntry(pageId: 'server.providers', title: _modelList),
  SettingsSearchEntry(pageId: 'server.providers', title: _addModel),
  SettingsSearchEntry(pageId: 'server.providers', title: _generationDefaults),
  SettingsSearchEntry(pageId: 'server.providers', title: _apiKey),
  SettingsSearchEntry(pageId: 'server.providers', title: _baseUrl),
  SettingsSearchEntry(pageId: 'server.providers', title: _adapters),
  SettingsSearchEntry(pageId: 'server.providers', title: _detectedRunners),
  SettingsSearchEntry(
    pageId: 'server.providers',
    title: _environmentVariables,
    detail: _environmentVariablesDetail,
  ),
  SettingsSearchEntry(
    pageId: 'server.providers',
    title: _extraArguments,
    detail: _extraArgumentsDetail,
  ),
  SettingsSearchEntry(
    pageId: 'server.providers',
    title: _compaction,
    detail: _compactionDetail,
  ),
  SettingsSearchEntry(pageId: 'server.providers', title: _autoCompact),
  SettingsSearchEntry(pageId: 'server.providers', title: _idleCompact),
  SettingsSearchEntry(pageId: 'server.providers', title: _accountRotation),
  SettingsSearchEntry(
    pageId: 'server.providers',
    title: _claudeAccounts,
    detail: _claudeAccountsDetail,
  ),
  SettingsSearchEntry(
    pageId: 'server.providers',
    title: _launch,
    detail: _launchDetail,
  ),
  SettingsSearchEntry(pageId: 'server.providers', title: _adapterEnforces),
  // Server → MCP servers.
  SettingsSearchEntry(
    pageId: 'server.mcp',
    title: _workspaceMcpServers,
    detail: _workspaceMcpServersDetail,
  ),
  SettingsSearchEntry(
    pageId: 'server.mcp',
    title: _yourMcpServers,
    detail: _yourMcpServersDetail,
  ),
  SettingsSearchEntry(pageId: 'server.mcp', title: _mcpAddServer),
  SettingsSearchEntry(
    pageId: 'server.mcp',
    title: _startOnAppLaunch,
    detail: _startOnAppLaunchDetail,
  ),
  SettingsSearchEntry(
    pageId: 'server.mcp',
    title: _authenticationToken,
    detail: _authenticationTokenDetail,
  ),
  SettingsSearchEntry(pageId: 'server.mcp', title: _rotateToken),
  SettingsSearchEntry(
    pageId: 'server.mcp',
    title: _toolApproval,
    detail: _toolApprovalDetail,
  ),
  // Server → Voice & meeting models. The model names are the families the
  // server's speech catalogs ship (`VoiceModelInfo.all`,
  // `DiarizationModelInfo`), which live in cc_infra, out of the client's
  // reach; `settings_search_test.dart` fails when a model there has no name
  // here.
  SettingsSearchEntry(pageId: 'server.voice', title: _voiceTranscription),
  SettingsSearchEntry(
    pageId: 'server.voice',
    title: _speechModel,
    detail: _speechModelDetail,
  ),
  SettingsSearchEntry(pageId: 'server.voice', title: _speakerDiarization),
  SettingsSearchEntry(pageId: 'server.voice', title: _diarizationModel),
  SettingsSearchEntry.named(pageId: 'server.voice', name: 'Parakeet'),
  SettingsSearchEntry.named(pageId: 'server.voice', name: 'Whisper'),
  SettingsSearchEntry.named(pageId: 'server.voice', name: 'pyannote'),
  SettingsSearchEntry.named(pageId: 'server.voice', name: 'WeSpeaker'),
  // Server → People.
  SettingsSearchEntry(pageId: 'server.people', title: _peopleAccounts),
  SettingsSearchEntry(pageId: 'server.people', title: _confirmEmail),
  // Server → Audit log.
  SettingsSearchEntry(pageId: 'server.audit', title: _activity),
  SettingsSearchEntry(pageId: 'server.audit', title: _actor),
  SettingsSearchEntry(pageId: 'server.audit', title: _outcome),
  // Server → Maintenance → Diagnostics & privacy.
  ..._diagnosticsEntries,
  // Server → Maintenance → Backup & restore.
  SettingsSearchEntry(
    pageId: 'server.maintenance',
    sectionId: 'backup',
    title: _backUpNow,
  ),
  SettingsSearchEntry(
    pageId: 'server.maintenance',
    sectionId: 'backup',
    title: _installSnapshots,
    detail: _installSnapshotsDetail,
  ),
  SettingsSearchEntry(
    pageId: 'server.maintenance',
    sectionId: 'backup',
    title: _scheduledBackups,
    detail: _scheduledBackupsDetail,
  ),
  SettingsSearchEntry(
    pageId: 'server.maintenance',
    sectionId: 'backup',
    title: _workspaceData,
    detail: _workspaceDataDetail,
  ),
  SettingsSearchEntry(
    pageId: 'server.maintenance',
    sectionId: 'backup',
    title: _restoreFromDevice,
    detail: _restoreFromDeviceDetail,
  ),
  SettingsSearchEntry(
    pageId: 'server.maintenance',
    sectionId: 'backup',
    title: _importHolds,
    detail: _importHoldsDetail,
  ),
  SettingsSearchEntry(
    pageId: 'server.maintenance',
    sectionId: 'backup',
    title: _exportWorkspace,
    detail: _exportWorkspaceDetail,
  ),
  SettingsSearchEntry(
    pageId: 'server.maintenance',
    sectionId: 'backup',
    title: _importSource,
    detail: _importSourceDetail,
  ),
  SettingsSearchEntry(
    pageId: 'server.maintenance',
    sectionId: 'backup',
    title: _deleteWorkspace,
  ),
  // Server → Maintenance → About.
  SettingsSearchEntry(
    pageId: 'server.maintenance',
    sectionId: 'about',
    title: _appVersion,
  ),
  SettingsSearchEntry(
    pageId: 'server.maintenance',
    sectionId: 'about',
    title: _connectedServer,
  ),
  SettingsSearchEntry(
    pageId: 'server.maintenance',
    sectionId: 'about',
    title: _rpcCatalog,
  ),
  SettingsSearchEntry(
    pageId: 'server.maintenance',
    sectionId: 'about',
    title: _checkForUpdates,
  ),
];

/// Diagnostics & privacy: isolation, the on-device search model, the host's
/// behaviour and what it reports. The sandbox backends are picked here (the
/// Sandbox page holds the executable grants), and the install line names the
/// OS primitive each uses; the embedding model is the server's
/// `EmbeddingModelInfo`, named by its family.
const List<SettingsSearchEntry> _diagnosticsEntries = [
  SettingsSearchEntry(
    pageId: 'server.maintenance',
    sectionId: 'diagnostics',
    title: _sandboxing,
    detail: _sandboxingDetail,
  ),
  SettingsSearchEntry(
    pageId: 'server.maintenance',
    sectionId: 'diagnostics',
    title: _enableSandboxing,
  ),
  SettingsSearchEntry(
    pageId: 'server.maintenance',
    sectionId: 'diagnostics',
    title: _isolation,
    detail: _isolationDetail,
  ),
  SettingsSearchEntry(
    pageId: 'server.maintenance',
    sectionId: 'diagnostics',
    title: _enclosedVm,
  ),
  SettingsSearchEntry(
    pageId: 'server.maintenance',
    sectionId: 'diagnostics',
    title: _nativeSandbox,
  ),
  SettingsSearchEntry(
    pageId: 'server.maintenance',
    sectionId: 'diagnostics',
    title: _noIsolation,
  ),
  SettingsSearchEntry.named(
    pageId: 'server.maintenance',
    sectionId: 'diagnostics',
    name: 'Seatbelt',
  ),
  SettingsSearchEntry.named(
    pageId: 'server.maintenance',
    sectionId: 'diagnostics',
    name: 'bubblewrap',
  ),
  SettingsSearchEntry(
    pageId: 'server.maintenance',
    sectionId: 'diagnostics',
    title: _semanticSearch,
  ),
  SettingsSearchEntry(
    pageId: 'server.maintenance',
    sectionId: 'diagnostics',
    title: _embeddingModel,
  ),
  SettingsSearchEntry.named(
    pageId: 'server.maintenance',
    sectionId: 'diagnostics',
    name: 'MiniLM',
  ),
  SettingsSearchEntry(
    pageId: 'server.maintenance',
    sectionId: 'diagnostics',
    title: _systemBehavior,
  ),
  SettingsSearchEntry(
    pageId: 'server.maintenance',
    sectionId: 'diagnostics',
    title: _keepAwake,
    detail: _keepAwakeDetail,
  ),
  SettingsSearchEntry(
    pageId: 'server.maintenance',
    sectionId: 'diagnostics',
    title: _logLevel,
  ),
  SettingsSearchEntry(
    pageId: 'server.maintenance',
    sectionId: 'diagnostics',
    title: _privacy,
  ),
  SettingsSearchEntry(
    pageId: 'server.maintenance',
    sectionId: 'diagnostics',
    title: _sendDiffContent,
    detail: _sendDiffContentDetail,
  ),
  SettingsSearchEntry(
    pageId: 'server.maintenance',
    sectionId: 'diagnostics',
    title: _crashReports,
    detail: _crashReportsDetail,
  ),
  SettingsSearchEntry(
    pageId: 'server.maintenance',
    sectionId: 'diagnostics',
    title: _usageAnalytics,
    detail: _usageAnalyticsDetail,
  ),
  SettingsSearchEntry(
    pageId: 'server.maintenance',
    sectionId: 'diagnostics',
    title: _sandboxBackend,
    detail: _sandboxBackendDetail,
  ),
  SettingsSearchEntry(
    pageId: 'server.maintenance',
    sectionId: 'diagnostics',
    title: _agentActions,
    detail: _agentActionsDetail,
  ),
];

String _serverConnection(AppLocalizations l) => l.serverConnection;
String _runInThisApp(AppLocalizations l) => l.serverModeLocal;
String _addServer(AppLocalizations l) => l.serverListAddTitle;
String _shareThisServer(AppLocalizations l) => l.serverSharingTitle;
String _lanDiscovery(AppLocalizations l) => l.serverSharingMdnsLabel;
String _tunnel(AppLocalizations l) => l.serverSharingTunnelLabel;
String _cloudflared(AppLocalizations l) => l.serverSharingProviderCloudflared;
String _ngrok(AppLocalizations l) => l.serverSharingProviderNgrok;
String _tailscale(AppLocalizations l) => l.serverSharingProviderTailscale;
String _relay(AppLocalizations l) => l.serverSharingRelayLabel;
String _publicUrl(AppLocalizations l) => l.serverSharingPublicUrlLabel;

String _saml(AppLocalizations l) => l.ssoProviderSaml;
String _openIdConnect(AppLocalizations l) => l.ssoProviderOidc;
String _scim(AppLocalizations l) => l.ssoScimCardTitle;
String _scimEndpoint(AppLocalizations l) => l.ssoScimEndpoint;
String _directorySync(AppLocalizations l) => l.ssoSummaryDirectorySync;
String _manualPairing(AppLocalizations l) => l.ssoPairingCardTitle;
String _ssoIdentityProvider(AppLocalizations l) => l.ssoGroupIdentityProvider;
String _idpMetadata(AppLocalizations l) => l.ssoIdpMetadataLabel;
String _attributeMapping(AppLocalizations l) => l.ssoGroupAttributeMapping;
String _groupRoleMapping(AppLocalizations l) => l.ssoRoleMapShortLabel;
String _defaultRole(AppLocalizations l) => l.ssoDefaultRoleShortLabel;
String _provisionOnLogin(AppLocalizations l) => l.ssoAllowJitLabel;
String _testConnection(AppLocalizations l) => l.ssoTestConnectionButton;
String _copySpMetadata(AppLocalizations l) => l.ssoCopySpMetadata;
String _providerApps(AppLocalizations l) => l.providerApps;
String _createGitHubApp(AppLocalizations l) => l.providerAppCreateGitHubTitle;

String _providersAndModels(AppLocalizations l) => l.providersAndModels;
String _addProvider(AppLocalizations l) => l.addProvider;
String _customProviders(AppLocalizations l) => l.railCustomProvidersGroup;
String _openAiCompatible(AppLocalizations l) => l.dialectOpenAiCompatible;
String _anthropicCompatible(AppLocalizations l) => l.dialectAnthropicCompatible;
String _modelList(AppLocalizations l) => l.modelListTitle;
String _addModel(AppLocalizations l) => l.addModel;
String _generationDefaults(AppLocalizations l) => l.providerGenerationLabel;
String _apiKey(AppLocalizations l) => l.providerApiKeyLabel;
String _baseUrl(AppLocalizations l) => l.providerBaseUrlLabel;
String _adapters(AppLocalizations l) => l.adapters;
String _detectedRunners(AppLocalizations l) => l.detectedRunners;
String _environmentVariables(AppLocalizations l) => l.environmentVariables;
String _extraArguments(AppLocalizations l) => l.adapterArguments;
String _compaction(AppLocalizations l) => l.claudeCompactionTitle;
String _autoCompact(AppLocalizations l) => l.claudeAutoCompactLabel;
String _idleCompact(AppLocalizations l) => l.claudeIdleCompactLabel;
String _accountRotation(AppLocalizations l) => l.accountPoolStrategy;
String _adapterEnforces(AppLocalizations l) => l.adapterEnforcementTitle;

String _workspaceMcpServers(AppLocalizations l) => l.mcpWorkspaceServers;
String _yourMcpServers(AppLocalizations l) => l.mcpPersonalServers;
String _mcpAddServer(AppLocalizations l) => l.mcpAddServer;
String _startOnAppLaunch(AppLocalizations l) => l.startOnAppLaunch;
String _authenticationToken(AppLocalizations l) => l.authenticationToken;
String _rotateToken(AppLocalizations l) => l.mcpRotateToken;
String _toolApproval(AppLocalizations l) => l.mcpApprovalMode;

String _voiceTranscription(AppLocalizations l) => l.voiceTranscription;
String _speechModel(AppLocalizations l) => l.speechModel;
String _speakerDiarization(AppLocalizations l) => l.speakerDiarization;
String _diarizationModel(AppLocalizations l) => l.diarizationModel;

String _peopleAccounts(AppLocalizations l) => l.serverPeopleLabel;
String _confirmEmail(AppLocalizations l) => l.serverPeopleConfirmEmail;

String _activity(AppLocalizations l) => l.activity;
String _actor(AppLocalizations l) => l.auditLogFilterActor;
String _outcome(AppLocalizations l) => l.auditLogFilterOutcome;

String _sandboxing(AppLocalizations l) => l.sandboxingCardLabel;
String _enableSandboxing(AppLocalizations l) => l.enableSandboxing;
String _isolation(AppLocalizations l) => l.sandboxGroupIsolation;
String _enclosedVm(AppLocalizations l) => l.sandboxBackendMicrovmLabel;
String _nativeSandbox(AppLocalizations l) => l.sandboxBackendNativeLabel;
String _noIsolation(AppLocalizations l) => l.sandboxBackendNoneLabel;
String _semanticSearch(AppLocalizations l) => l.semanticSearch;
String _embeddingModel(AppLocalizations l) => l.embeddingModel;
String _systemBehavior(AppLocalizations l) => l.systemBehavior;
String _keepAwake(AppLocalizations l) => l.keepAwakeTitle;
String _logLevel(AppLocalizations l) => l.logLevel;
String _privacy(AppLocalizations l) => l.privacy;
String _sendDiffContent(AppLocalizations l) => l.sendDiffContentTitle;
String _crashReports(AppLocalizations l) => l.errorReportingTitle;
String _usageAnalytics(AppLocalizations l) => l.usageAnalyticsTitle;

String _backUpNow(AppLocalizations l) => l.backupNowAction;
String _installSnapshots(AppLocalizations l) => l.backupSnapshotsLabel;
String _scheduledBackups(AppLocalizations l) => l.backupScheduledLabel;
String _workspaceData(AppLocalizations l) => l.backupWorkspaceDataLabel;
String _restoreFromDevice(AppLocalizations l) => l.backupRestoreFromDeviceLabel;
String _deleteWorkspace(AppLocalizations l) => l.deleteWorkspace;

String _appVersion(AppLocalizations l) => l.aboutAppVersion;
String _connectedServer(AppLocalizations l) => l.aboutServerVersion;
String _rpcCatalog(AppLocalizations l) => l.aboutRpcCatalog;
String _checkForUpdates(AppLocalizations l) => l.updateCheckButton;

// The sentence each row prints under its label.
String _runInThisAppDetail(AppLocalizations l) => l.serverModeLocalDescription;
String _shareThisServerDetail(AppLocalizations l) => l.serverSharingDescription;
String _lanDiscoveryDetail(AppLocalizations l) =>
    '${l.serverSharingMdnsOn} ${l.serverSharingMdnsOff}';
String _tunnelDetail(AppLocalizations l) => l.serverSharingTunnelHelper;
String _scimDetail(AppLocalizations l) => l.ssoScimDescription;
String _manualPairingDetail(AppLocalizations l) => l.ssoPairingCardDescription;
String _ssoIdentityProviderDetail(AppLocalizations l) =>
    '${l.ssoGroupIdentityProviderSamlDescription} ${l.ssoGroupIdentityProviderOidcDescription}';
String _idpMetadataDetail(AppLocalizations l) => l.ssoIdpMetadataHint;
String _attributeMappingDetail(AppLocalizations l) =>
    l.ssoGroupAttributeMappingDescription;
String _groupRoleMappingDetail(AppLocalizations l) => l.ssoRoleMapDescription;
String _defaultRoleDetail(AppLocalizations l) => l.ssoDefaultRoleDescription;
String _provisionOnLoginDetail(AppLocalizations l) => l.ssoAllowJitDescription;
String _providerAppsDetail(AppLocalizations l) => l.providerAppsDescription;
String _createGitHubAppDetail(AppLocalizations l) =>
    l.providerAppCreateGitHubHint;
String _providersAndModelsDetail(AppLocalizations l) =>
    l.providersAndModelsDescription;
String _environmentVariablesDetail(AppLocalizations l) =>
    l.environmentVariablesDescription;
String _extraArgumentsDetail(AppLocalizations l) =>
    l.adapterArgumentsDescription;
String _compactionDetail(AppLocalizations l) => l.claudeCompactionDescription;
String _workspaceMcpServersDetail(AppLocalizations l) =>
    l.mcpWorkspaceServersDescription;
String _yourMcpServersDetail(AppLocalizations l) =>
    l.mcpPersonalServersDescription;
String _startOnAppLaunchDetail(AppLocalizations l) =>
    l.whenOffServerStaysStopped;
String _authenticationTokenDetail(AppLocalizations l) => l.mcpTokenDescription;
String _toolApprovalDetail(AppLocalizations l) => l.mcpApprovalModeDescription;
String _speechModelDetail(AppLocalizations l) => l.speechModelHint;
String _sandboxingDetail(AppLocalizations l) => l.sandboxingCardDescription;
String _isolationDetail(AppLocalizations l) =>
    l.sandboxGroupIsolationDescription;
String _keepAwakeDetail(AppLocalizations l) =>
    '${l.keepAwakeOnSubtitle} ${l.keepAwakeOffSubtitle}';
String _sendDiffContentDetail(AppLocalizations l) =>
    '${l.diffSharingOnSubtitle} ${l.diffSharingOffSubtitle}';
String _crashReportsDetail(AppLocalizations l) =>
    '${l.errorReportingOnSubtitle} ${l.errorReportingOffSubtitle}';
String _usageAnalyticsDetail(AppLocalizations l) =>
    '${l.usageAnalyticsOnSubtitle} ${l.usageAnalyticsOffSubtitle}';
String _installSnapshotsDetail(AppLocalizations l) =>
    l.backupSnapshotsExplainer;
String _scheduledBackupsDetail(AppLocalizations l) =>
    l.backupScheduledExplainer;
String _workspaceDataDetail(AppLocalizations l) =>
    l.backupWorkspaceDataExplainer;
String _restoreFromDeviceDetail(AppLocalizations l) =>
    l.backupRestoreFromDeviceDescription;
String _accessAndRoles(AppLocalizations l) => l.ssoGroupAccess;
String _accessAndRolesDetail(AppLocalizations l) => l.ssoGroupAccessDescription;
String _addToEveryWorkspace(AppLocalizations l) => l.ssoAutoMemberLabel;
String _addToEveryWorkspaceDetail(AppLocalizations l) =>
    l.ssoAutoMemberDescription;
String _clockSkew(AppLocalizations l) => l.ssoClockSkewShortLabel;
String _clockSkewDetail(AppLocalizations l) => l.ssoClockSkewDescription;
String _idpInitiated(AppLocalizations l) => l.ssoAllowIdpInitiatedLabel;
String _idpInitiatedDetail(AppLocalizations l) =>
    l.ssoAllowIdpInitiatedDescription;
String _signedResponse(AppLocalizations l) => l.ssoWantResponseSignedLabel;
String _signedResponseDetail(AppLocalizations l) =>
    l.ssoWantResponseSignedDescription;
String _whatIdpNeeds(AppLocalizations l) => l.ssoGroupHandoff;
String _whatIdpNeedsDetail(AppLocalizations l) => l.ssoGroupHandoffDescription;
String _acsUrl(AppLocalizations l) => l.ssoAcsUrlLabel;
String _acsUrlDetail(AppLocalizations l) => l.ssoAcsUrlDescription;
String _spMetadataUrl(AppLocalizations l) => l.ssoMetadataUrlLabel;
String _spMetadataUrlDetail(AppLocalizations l) => l.ssoMetadataUrlDescription;
String _redirectUri(AppLocalizations l) => l.ssoRedirectUriLabel;
String _redirectUriDetail(AppLocalizations l) => l.ssoRedirectUriDescription;
String _signInUrl(AppLocalizations l) => l.ssoSignInUrlLabel;
String _signInUrlDetail(AppLocalizations l) => l.ssoSignInUrlDescription;
String _allowManualPairing(AppLocalizations l) => l.ssoPairingToggle;
String _allowManualPairingDetail(AppLocalizations l) =>
    l.ssoPairingToggleDescription;
String _spEntityId(AppLocalizations l) => l.ssoSpEntityIdShortLabel;
String _spEntityIdDetail(AppLocalizations l) => l.ssoSpEntityIdDescription;
String _issuerUrl(AppLocalizations l) => l.ssoIssuerLabel;
String _issuerUrlDetail(AppLocalizations l) => l.ssoIssuerDescription;
String _clientId(AppLocalizations l) => l.ssoClientIdLabel;
String _clientIdDetail(AppLocalizations l) => l.ssoClientIdHint;
String _actingAsServer(AppLocalizations l) => l.providerAppsGroupServer;
String _actingAsServerDetail(AppLocalizations l) =>
    l.providerAppsGroupServerDescription;
String _signingPeopleIn(AppLocalizations l) => l.providerAppsGroupSignIn;
String _signingPeopleInDetail(AppLocalizations l) =>
    l.providerAppsGroupSignInDescription;
String _prConversations(AppLocalizations l) =>
    l.providerAppsGroupPrConversations;
String _prConversationsDetail(AppLocalizations l) =>
    l.providerAppsGroupPrConversationsDescription;
String _askingOnGitHub(AppLocalizations l) => l.providerAppAskOnGitHub;
String _askingOnGitHubDetail(AppLocalizations l) =>
    l.providerAppAskOnGitHubHint;
String _claudeAccounts(AppLocalizations l) => l.accounts;
String _claudeAccountsDetail(AppLocalizations l) => l.claudeAccountsDescription;
String _launch(AppLocalizations l) => l.adaptersLaunchGroup;
String _launchDetail(AppLocalizations l) => l.adaptersLaunchGroupDescription;
String _exportWorkspace(AppLocalizations l) => l.backupExportAction;
String _exportWorkspaceDetail(AppLocalizations l) => l.backupExportDescription;
String _importSource(AppLocalizations l) => l.backupImportSourceLabel;
String _importSourceDetail(AppLocalizations l) =>
    l.backupImportSourceDescription;
String _sandboxBackend(AppLocalizations l) => l.backend;
String _sandboxBackendDetail(AppLocalizations l) =>
    l.sandboxBackendFieldDescription;
String _agentActions(AppLocalizations l) => l.sandboxGroupAgentActions;
String _agentActionsDetail(AppLocalizations l) =>
    l.sandboxGroupAgentActionsDescription;
String _importHolds(AppLocalizations l) => l.importHoldsLabel;
String _importHoldsDetail(AppLocalizations l) => l.importHoldsExplainer;
