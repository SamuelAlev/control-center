part of 'settings_search_index.dart';

/// The Workspace pages settings owns, the cards settings itself contributes
/// to Integrations, and Pipelines, a page whose feature lists nothing of its
/// own. Every other Workspace page is a feature's body and listed there.
const List<SettingsSearchEntry> _workspaceEntries = [
  // Workspace → Profile & identity.
  SettingsSearchEntry(
    pageId: 'workspace.profile',
    title: _profileCard,
    detail: _profileCardDetail,
  ),
  SettingsSearchEntry(pageId: 'workspace.profile', title: _displayName),
  SettingsSearchEntry(pageId: 'workspace.profile', title: _email),
  SettingsSearchEntry(pageId: 'workspace.profile', title: _gitAuthorName),
  SettingsSearchEntry(pageId: 'workspace.profile', title: _gitAuthorEmail),
  // Workspace → General.
  SettingsSearchEntry(
    pageId: 'workspace.general',
    title: _workspacePolicy,
    detail: _workspacePolicyDetail,
  ),
  SettingsSearchEntry(
    pageId: 'workspace.general',
    title: _reviewLevel,
    detail: _reviewLevelDetail,
  ),
  SettingsSearchEntry(
    pageId: 'workspace.general',
    title: _secretPaths,
    detail: _secretPathsDetail,
  ),
  SettingsSearchEntry(
    pageId: 'workspace.general',
    title: _reviewFanOut,
    detail: _reviewFanOutDetail,
  ),
  SettingsSearchEntry(
    pageId: 'workspace.general',
    title: _workspaceCoauthorCredit,
    detail: _workspaceCoauthorCreditDetail,
  ),
  SettingsSearchEntry(
    pageId: 'workspace.general',
    title: _branchTemplate,
    detail: _branchTemplateDetail,
  ),
  // Workspace → Integrations: the cards settings contributes.
  SettingsSearchEntry(pageId: 'workspace.integrations', title: _syncHealth),
  SettingsSearchEntry(pageId: 'workspace.integrations', title: _gifs),
  SettingsSearchEntry.named(pageId: 'workspace.integrations', name: 'Google'),
  SettingsSearchEntry.named(pageId: 'workspace.integrations', name: 'Klipy'),
  // Workspace → Members.
  SettingsSearchEntry(pageId: 'workspace.members', title: _inviteMember),
  SettingsSearchEntry(pageId: 'workspace.members', title: _memberRoster),
  SettingsSearchEntry(pageId: 'workspace.members', title: _repoAccess),
  SettingsSearchEntry(pageId: 'workspace.members', title: _transferOwnership),
  SettingsSearchEntry(pageId: 'workspace.members', title: _roleAdmin),
  SettingsSearchEntry(pageId: 'workspace.members', title: _roleViewer),
  SettingsSearchEntry(pageId: 'workspace.members', title: _roleGuest),
  // Workspace → Models.
  SettingsSearchEntry(
    pageId: 'workspace.models',
    title: _defaultModel,
    detail: _defaultModelDetail,
  ),
  SettingsSearchEntry(
    pageId: 'workspace.models',
    title: _smallTaskModel,
    detail: _smallTaskModelDetail,
  ),
  SettingsSearchEntry(
    pageId: 'workspace.models',
    title: _monthlyBudget,
    detail: _monthlyBudgetDetail,
  ),
  SettingsSearchEntry(
    pageId: 'workspace.models',
    title: _budgetHardStop,
    detail: _budgetHardStopDetail,
  ),
  // Workspace → Skills.
  SettingsSearchEntry(pageId: 'workspace.skills', title: _skillSources),
  SettingsSearchEntry(pageId: 'workspace.skills', title: _addSkillRepository),
  // Workspace → Agent permissions.
  SettingsSearchEntry(
    pageId: 'workspace.permissions',
    title: _editingRulesFor,
    detail: _editingRulesForDetail,
  ),
  SettingsSearchEntry(
    pageId: 'workspace.permissions',
    title: _policyTemplates,
    detail: _policyTemplatesDetail,
  ),
  SettingsSearchEntry(pageId: 'workspace.permissions', title: _copyPolicy),
  SettingsSearchEntry(pageId: 'workspace.permissions', title: _pastePolicy),
  SettingsSearchEntry(
    pageId: 'workspace.permissions',
    title: _whatIf,
    detail: _whatIfDetail,
  ),
  SettingsSearchEntry(
    pageId: 'workspace.permissions',
    title: _auditTrail,
    detail: _auditTrailDetail,
  ),
  SettingsSearchEntry(pageId: 'workspace.permissions', title: _verifyChain),
  // Workspace → Pipelines.
  SettingsSearchEntry(pageId: 'workspace.pipelines', title: _newPipeline),
];

String _gitAuthorName(AppLocalizations l) => l.gitAuthorNameLabel;
String _gitAuthorEmail(AppLocalizations l) => l.gitAuthorEmailLabel;

String _workspacePolicy(AppLocalizations l) => l.settingsWorkspacePolicyLabel;
String _reviewLevel(AppLocalizations l) => l.settingsReviewLevelLabel;
String _secretPaths(AppLocalizations l) => l.settingsSecretGlobsLabel;
String _reviewFanOut(AppLocalizations l) => l.settingsReviewConcurrencyLabel;
String _workspaceCoauthorCredit(AppLocalizations l) =>
    l.settingsWorkspaceCoauthorCreditTitle;
String _branchTemplate(AppLocalizations l) => l.branchTemplate;

String _syncHealth(AppLocalizations l) => l.syncHealthTitle;
String _gifs(AppLocalizations l) => l.workspaceGifsTitle;

String _inviteMember(AppLocalizations l) => l.inviteMember;
String _memberRoster(AppLocalizations l) => l.memberRosterLabel;
String _repoAccess(AppLocalizations l) => l.memberRepoAccessAction;
String _transferOwnership(AppLocalizations l) => l.transferOwnershipAction;
String _roleAdmin(AppLocalizations l) => l.roleAdmin;
String _roleViewer(AppLocalizations l) => l.roleViewer;
String _roleGuest(AppLocalizations l) => l.roleGuest;

String _defaultModel(AppLocalizations l) => l.settingsModelsDefaultTitle;
String _defaultModelDetail(AppLocalizations l) =>
    l.settingsModelsDefaultDescription;
String _smallTaskModel(AppLocalizations l) => l.settingsModelsSmallTaskTitle;
String _smallTaskModelDetail(AppLocalizations l) =>
    l.settingsModelsSmallTaskDescription;
String _monthlyBudget(AppLocalizations l) => l.workspaceBudgetTitle;
String _monthlyBudgetDetail(AppLocalizations l) => l.workspaceBudgetDescription;
String _budgetHardStop(AppLocalizations l) => l.workspaceBudgetHardStopTitle;
String _budgetHardStopDetail(AppLocalizations l) =>
    l.workspaceBudgetHardStopDescription;
String _skillSources(AppLocalizations l) => l.skillsSourcesTab;
String _addSkillRepository(AppLocalizations l) => l.skillSourceAddTitle;

String _policyTemplates(AppLocalizations l) => l.policyTemplatesLabel;
String _copyPolicy(AppLocalizations l) => l.policyExport;
String _pastePolicy(AppLocalizations l) => l.policyImport;
String _whatIf(AppLocalizations l) => l.guardrailWhatIf;
String _auditTrail(AppLocalizations l) => l.auditTrailLabel;
String _verifyChain(AppLocalizations l) => l.auditVerifyChain;

String _newPipeline(AppLocalizations l) => l.pipelinesNew;

// The sentence each row prints under its label.
String _workspacePolicyDetail(AppLocalizations l) =>
    l.settingsWorkspacePolicyDescription;
String _reviewLevelDetail(AppLocalizations l) => l.settingsReviewLevelHelp;
String _secretPathsDetail(AppLocalizations l) => l.settingsSecretGlobsHelp;
String _reviewFanOutDetail(AppLocalizations l) =>
    l.settingsReviewConcurrencyHelp;
String _workspaceCoauthorCreditDetail(AppLocalizations l) =>
    l.settingsWorkspaceCoauthorCreditDescription;
String _branchTemplateDetail(AppLocalizations l) => l.branchTemplateDescription;
String _policyTemplatesDetail(AppLocalizations l) =>
    l.policyTemplatesDescription;
String _whatIfDetail(AppLocalizations l) => l.guardrailWhatIfDescription;
String _auditTrailDetail(AppLocalizations l) => l.auditTrailDescription;
String _profileCard(AppLocalizations l) => l.profileSectionLabel;
String _profileCardDetail(AppLocalizations l) => l.profileOverlayHint;
String _editingRulesFor(AppLocalizations l) => l.guardrailScopeFieldLabel;
String _editingRulesForDetail(AppLocalizations l) =>
    l.guardrailScopeFieldDescription;
