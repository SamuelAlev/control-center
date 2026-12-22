part of 'settings_search_index.dart';

/// The You pages settings owns. You → Newsfeed's cards belong to the newsfeed
/// feature, the links card on You → Desktop app to repos, and the connected
/// accounts under You → Profile to the feature behind each card, so those
/// are listed there.
const List<SettingsSearchEntry> _youEntries = [
  // You → Profile, above the connected accounts.
  SettingsSearchEntry(
    pageId: 'you.profile',
    title: _account,
    detail: _accountDetail,
  ),
  SettingsSearchEntry(pageId: 'you.profile', title: _username),
  SettingsSearchEntry(
    pageId: 'you.profile',
    title: _displayName,
    detail: _displayNameDetail,
  ),
  SettingsSearchEntry(pageId: 'you.profile', title: _email),
  SettingsSearchEntry(
    pageId: 'you.profile',
    title: _picture,
    detail: _pictureDetail,
  ),
  SettingsSearchEntry(
    pageId: 'you.profile',
    title: _identityProvider,
    detail: _identityProviderDetail,
  ),
  // You → Appearance.
  SettingsSearchEntry(pageId: 'you.appearance', title: _appearanceLanguage),
  SettingsSearchEntry(
    pageId: 'you.appearance',
    title: _theme,
    detail: _themeDetail,
  ),
  SettingsSearchEntry(
    pageId: 'you.appearance',
    title: _language,
    detail: _languageDetail,
  ),
  SettingsSearchEntry(pageId: 'you.appearance', title: _typography),
  SettingsSearchEntry(pageId: 'you.appearance', title: _appFont),
  SettingsSearchEntry(pageId: 'you.appearance', title: _codeFont),
  SettingsSearchEntry(
    pageId: 'you.appearance',
    title: _codeFontLigatures,
    detail: _codeFontLigaturesDetail,
  ),
  SettingsSearchEntry(
    pageId: 'you.appearance',
    title: _diffLineDisplay,
    detail: _diffLineDisplayDetail,
  ),
  SettingsSearchEntry(
    pageId: 'you.appearance',
    title: _tabSize,
    detail: _tabSizeDetail,
  ),
  SettingsSearchEntry(
    pageId: 'you.appearance',
    title: _editorTheme,
    detail: _editorThemeDetail,
  ),
  SettingsSearchEntry(pageId: 'you.appearance', title: _importTheme),
  SettingsSearchEntry(pageId: 'you.appearance', title: _themeDark),
  SettingsSearchEntry(pageId: 'you.appearance', title: _themeLight),
  SettingsSearchEntry(pageId: 'you.appearance', title: _editor),
  SettingsSearchEntry(
    pageId: 'you.appearance',
    title: _autoSave,
    detail: _autoSaveDetail,
  ),
  // You → Audio.
  SettingsSearchEntry(pageId: 'you.audio', title: _audioDevices),
  SettingsSearchEntry(pageId: 'you.audio', title: _audioInput),
  SettingsSearchEntry(pageId: 'you.audio', title: _outputDevice),
  SettingsSearchEntry(pageId: 'you.audio', title: _inputProfile),
  SettingsSearchEntry(
    pageId: 'you.audio',
    title: _voiceIsolation,
    detail: _voiceIsolationDetail,
  ),
  SettingsSearchEntry(
    pageId: 'you.audio',
    title: _studioProfile,
    detail: _studioProfileDetail,
  ),
  SettingsSearchEntry(
    pageId: 'you.audio',
    title: _customProfile,
    detail: _customProfileDetail,
  ),
  SettingsSearchEntry(
    pageId: 'you.audio',
    title: _echoCancellation,
    detail: _echoCancellationDetail,
  ),
  SettingsSearchEntry(
    pageId: 'you.audio',
    title: _noiseSuppression,
    detail: _noiseSuppressionDetail,
  ),
  SettingsSearchEntry(pageId: 'you.audio', title: _dictationAndMeetings),
  SettingsSearchEntry(
    pageId: 'you.audio',
    title: _holdToTalk,
    detail: _holdToTalkDetail,
  ),
  SettingsSearchEntry(
    pageId: 'you.audio',
    title: _meetingAutoDetect,
    detail: _meetingAutoDetectDetail,
  ),
  // You → Notifications.
  SettingsSearchEntry(
    pageId: 'you.notifications',
    title: _enableNotifications,
    detail: _enableNotificationsDetail,
  ),
  SettingsSearchEntry(
    pageId: 'you.notifications',
    title: _notificationSound,
    detail: _notificationSoundDetail,
  ),
  SettingsSearchEntry(pageId: 'you.notifications', title: _volume),
  SettingsSearchEntry(
    pageId: 'you.notifications',
    title: _deliverySchedule,
    detail: _deliveryScheduleDetail,
  ),
  SettingsSearchEntry(pageId: 'you.notifications', title: _dailyDigest),
  SettingsSearchEntry(pageId: 'you.notifications', title: _quietHours),
  SettingsSearchEntry(
    pageId: 'you.notifications',
    title: _alertLeadTime,
    detail: _alertLeadTimeDetail,
  ),
  SettingsSearchEntry(pageId: 'you.notifications', title: _mutedRepos),
  SettingsSearchEntry(
    pageId: 'you.notifications',
    title: _agentFinished,
    detail: _agentFinishedDetail,
  ),
  SettingsSearchEntry(
    pageId: 'you.notifications',
    title: _agentNeedsAttention,
    detail: _agentNeedsAttentionDetail,
  ),
  SettingsSearchEntry(
    pageId: 'you.notifications',
    title: _prPublished,
    detail: _prPublishedDetail,
  ),
  SettingsSearchEntry(
    pageId: 'you.notifications',
    title: _prMerged,
    detail: _prMergedDetail,
  ),
  SettingsSearchEntry(
    pageId: 'you.notifications',
    title: _newMessages,
    detail: _newMessagesDetail,
  ),
  SettingsSearchEntry(
    pageId: 'you.notifications',
    title: _prMentioned,
    detail: _prMentionedDetail,
  ),
  SettingsSearchEntry(
    pageId: 'you.notifications',
    title: _reviewRequested,
    detail: _reviewRequestedDetail,
  ),
  SettingsSearchEntry(
    pageId: 'you.notifications',
    title: _reviewStale,
    detail: _reviewStaleDetail,
  ),
  SettingsSearchEntry(
    pageId: 'you.notifications',
    title: _readyToMerge,
    detail: _readyToMergeDetail,
  ),
  SettingsSearchEntry(
    pageId: 'you.notifications',
    title: _reviewDecisions,
    detail: _reviewDecisionsDetail,
  ),
  SettingsSearchEntry(
    pageId: 'you.notifications',
    title: _checks,
    detail: _checksDetail,
  ),
  SettingsSearchEntry(
    pageId: 'you.notifications',
    title: _reviewThreads,
    detail: _reviewThreadsDetail,
  ),
  SettingsSearchEntry(pageId: 'you.notifications', title: _ticketAssigned),
  SettingsSearchEntry(pageId: 'you.notifications', title: _ticketStatus),
  SettingsSearchEntry(
    pageId: 'you.notifications',
    title: _meetingStartsSoon,
    detail: _meetingStartsSoonDetail,
  ),
  SettingsSearchEntry(
    pageId: 'you.notifications',
    title: _calendarDisconnected,
    detail: _calendarDisconnectedDetail,
  ),
  SettingsSearchEntry(
    pageId: 'you.notifications',
    title: _enclosureUpdates,
    detail: _enclosureUpdatesDetail,
  ),
  // You → Commits.
  SettingsSearchEntry(pageId: 'you.commits', title: _verifiedCommits),
  SettingsSearchEntry(pageId: 'you.commits', title: _createSigningKey),
  SettingsSearchEntry(
    pageId: 'you.commits',
    title: _addKeyToForge,
    detail: _addKeyToForgeDetail,
  ),
  SettingsSearchEntry(pageId: 'you.commits', title: _authorship),
  SettingsSearchEntry(
    pageId: 'you.commits',
    title: _workYouStart,
    detail: _workYouStartDetail,
  ),
  SettingsSearchEntry(
    pageId: 'you.commits',
    title: _automatedRuns,
    detail: _automatedRunsDetail,
  ),
  SettingsSearchEntry(
    pageId: 'you.commits',
    title: _coauthorCredit,
    detail: _coauthorCreditDetail,
  ),
];

String _account(AppLocalizations l) => l.accountSectionTitle;
String _username(AppLocalizations l) => l.usernameLabel;
String _displayName(AppLocalizations l) => l.displayNameLabel;
String _email(AppLocalizations l) => l.emailLabel;
String _picture(AppLocalizations l) => l.accountAvatarLabel;
String _identityProvider(AppLocalizations l) =>
    l.linkedAccountsIdentityProvider;

String _appearanceLanguage(AppLocalizations l) => l.appearanceLanguage;
String _theme(AppLocalizations l) => l.theme;
String _language(AppLocalizations l) => l.settingsLanguage;
String _typography(AppLocalizations l) => l.typography;
String _appFont(AppLocalizations l) => l.appFont;
String _codeFont(AppLocalizations l) => l.codeFont;
String _codeFontLigatures(AppLocalizations l) => l.codeFontLigatures;
String _diffLineDisplay(AppLocalizations l) => l.diffLineDisplay;
String _tabSize(AppLocalizations l) => l.markdownTabSize;
String _editorTheme(AppLocalizations l) => l.editorTheme;
String _importTheme(AppLocalizations l) => l.importTheme;
String _themeDark(AppLocalizations l) => l.themeDark;
String _themeLight(AppLocalizations l) => l.themeLight;
String _editor(AppLocalizations l) => l.ideCodeServer;
String _autoSave(AppLocalizations l) => l.editorAutoSave;

String _audioDevices(AppLocalizations l) => l.audioDevicesSection;
String _audioInput(AppLocalizations l) => l.audioInput;
String _outputDevice(AppLocalizations l) => l.audioOutputDeviceTitle;
String _dictationAndMeetings(AppLocalizations l) => l.voiceInputBehaviorSection;
String _inputProfile(AppLocalizations l) => l.inputProfileSection;
String _voiceIsolation(AppLocalizations l) => l.inputProfileVoiceIsolation;
String _voiceIsolationDetail(AppLocalizations l) =>
    l.inputProfileVoiceIsolationHint;
String _studioProfile(AppLocalizations l) => l.inputProfileStudio;
String _studioProfileDetail(AppLocalizations l) => l.inputProfileStudioHint;
String _customProfile(AppLocalizations l) => l.inputProfileCustom;
String _customProfileDetail(AppLocalizations l) => l.inputProfileCustomHint;
String _echoCancellation(AppLocalizations l) => l.inputProfileEchoCancellation;
String _echoCancellationDetail(AppLocalizations l) =>
    l.inputProfileEchoCancellationHint;
String _noiseSuppression(AppLocalizations l) => l.inputProfileNoiseSuppression;
String _noiseSuppressionDetail(AppLocalizations l) =>
    l.inputProfileNoiseSuppressionHint;
String _holdToTalk(AppLocalizations l) => l.dictationHoldToTalkTitle;
String _meetingAutoDetect(AppLocalizations l) => l.meetingAutoDetect;

String _enableNotifications(AppLocalizations l) => l.enableNotifications;
String _notificationSound(AppLocalizations l) => l.notificationSound;
String _volume(AppLocalizations l) => l.notificationVolume;
String _deliverySchedule(AppLocalizations l) => l.notificationsDeliverySchedule;
String _dailyDigest(AppLocalizations l) => l.notificationsDeliveryDailyDigest;
String _quietHours(AppLocalizations l) => l.notificationsQuietHours;
String _alertLeadTime(AppLocalizations l) => l.calendarAlertLeadTime;
String _mutedRepos(AppLocalizations l) => l.notificationsMutedRepos;
String _agentFinished(AppLocalizations l) => l.notificationAgentFinished;
String _agentNeedsAttention(AppLocalizations l) =>
    l.notificationAgentAwaitingInput;
String _prPublished(AppLocalizations l) => l.notificationPrPublished;
String _prMerged(AppLocalizations l) => l.notificationPrMerged;
String _newMessages(AppLocalizations l) => l.notificationNewMessages;
String _prMentioned(AppLocalizations l) => l.notificationPrMentioned;
String _reviewRequested(AppLocalizations l) => l.notificationReviewRequested;
String _reviewStale(AppLocalizations l) => l.notificationReviewStale;
String _readyToMerge(AppLocalizations l) => l.notificationPrMergeReadiness;
String _reviewDecisions(AppLocalizations l) => l.notificationPrReviewDecision;
String _checks(AppLocalizations l) => l.notificationPrChecksStatus;
String _reviewThreads(AppLocalizations l) => l.notificationPrThreadActivity;
String _ticketAssigned(AppLocalizations l) => l.notificationTicketAssigned;
String _ticketStatus(AppLocalizations l) => l.notificationTicketStatusChanged;
String _meetingStartsSoon(AppLocalizations l) =>
    l.notificationMeetingStartsSoon;
String _calendarDisconnected(AppLocalizations l) =>
    l.notificationCalendarAuthExpiredTitle;
String _enclosureUpdates(AppLocalizations l) => l.notificationRigStatusChanged;

String _verifiedCommits(AppLocalizations l) => l.settingsCommitSigningSection;
String _createSigningKey(AppLocalizations l) => l.settingsCommitSigningCreate;
String _authorship(AppLocalizations l) => l.settingsCommitAuthorshipSection;
String _coauthorCredit(AppLocalizations l) => l.settingsCoauthorCreditTitle;

// The sentence each row prints under its label.
String _accountDetail(AppLocalizations l) => l.accountSectionDescription;
String _displayNameDetail(AppLocalizations l) => l.accountDisplayNameHint;
String _pictureDetail(AppLocalizations l) => l.accountAvatarHint;
String _identityProviderDetail(AppLocalizations l) => l.ssoIdentityDescription;
String _themeDetail(AppLocalizations l) => l.matchOsAppearance;
String _languageDetail(AppLocalizations l) => l.settingsLanguageDescription;
String _codeFontLigaturesDetail(AppLocalizations l) =>
    l.codeFontLigaturesDescription;
String _diffLineDisplayDetail(AppLocalizations l) =>
    l.diffLineDisplayDescription;
String _tabSizeDetail(AppLocalizations l) => l.markdownTabSizeDescription;
String _editorThemeDetail(AppLocalizations l) => l.editorThemeDescription;
String _autoSaveDetail(AppLocalizations l) => l.editorAutoSaveDescription;
String _holdToTalkDetail(AppLocalizations l) =>
    l.dictationHoldToTalkDescription;
String _meetingAutoDetectDetail(AppLocalizations l) =>
    l.meetingAutoDetectDescription;
String _enableNotificationsDetail(AppLocalizations l) =>
    l.showNativeNotifications;
String _notificationSoundDetail(AppLocalizations l) =>
    l.notificationSoundDescription;
String _deliveryScheduleDetail(AppLocalizations l) =>
    l.notificationsDeliveryScheduleSubtitle;
String _alertLeadTimeDetail(AppLocalizations l) =>
    l.calendarAlertLeadTimeSubtitle;
String _agentFinishedDetail(AppLocalizations l) => l.notifyAgentRunCompleted;
String _agentNeedsAttentionDetail(AppLocalizations l) =>
    l.notifyAgentAwaitingInput;
String _prPublishedDetail(AppLocalizations l) => l.notifyPrPublished;
String _prMergedDetail(AppLocalizations l) => l.notifyPrMerged;
String _newMessagesDetail(AppLocalizations l) => l.notifyNewMessages;
String _prMentionedDetail(AppLocalizations l) => l.notifyPrMentioned;
String _reviewRequestedDetail(AppLocalizations l) => l.notifyReviewRequested;
String _reviewStaleDetail(AppLocalizations l) => l.notifyReviewStale;
String _readyToMergeDetail(AppLocalizations l) => l.notifyPrMergeReadiness;
String _reviewDecisionsDetail(AppLocalizations l) => l.notifyPrReviewDecision;
String _checksDetail(AppLocalizations l) => l.notifyPrChecksStatus;
String _reviewThreadsDetail(AppLocalizations l) => l.notifyPrThreadActivity;
String _meetingStartsSoonDetail(AppLocalizations l) =>
    l.notifyMeetingStartsSoon;
String _calendarDisconnectedDetail(AppLocalizations l) =>
    l.notifyCalendarAuthExpired;
String _enclosureUpdatesDetail(AppLocalizations l) => l.notifyRigStatusChanged;
String _coauthorCreditDetail(AppLocalizations l) =>
    l.settingsCoauthorCreditDescription;
String _addKeyToForge(AppLocalizations l) => l.settingsCommitSigningAddTitle;
String _addKeyToForgeDetail(AppLocalizations l) =>
    l.settingsCommitSigningAddDescription;
String _workYouStart(AppLocalizations l) =>
    l.settingsCommitAuthorshipYoursLabel;
String _workYouStartDetail(AppLocalizations l) =>
    l.settingsCommitAuthorshipYoursBody;
String _automatedRuns(AppLocalizations l) => l.settingsCommitAuthorshipBotLabel;
String _automatedRunsDetail(AppLocalizations l) =>
    l.settingsCommitAuthorshipBotBody;
