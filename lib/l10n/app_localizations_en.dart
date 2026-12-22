// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String steeringForceSendFailed(String error) {
    return 'Couldn\'t send that now: $error';
  }

  @override
  String get questionAnswerNotDelivered =>
      'Your answer wasn\'t delivered. It may already be answered, or the agent stopped waiting.';

  @override
  String get succeeded => 'Succeeded';

  @override
  String agentRunRetryLabel(int number, String time) {
    return 'Retry #$number · $time';
  }

  @override
  String agentRunStarting(String time) {
    return 'Starting · $time';
  }

  @override
  String get agentActivityFollowingLive => 'Following live activity';

  @override
  String get agentActivityJumpToLatest => 'Jump to latest';

  @override
  String get agentActivityLoadFailed => 'Couldn\'t load this run\'s activity';

  @override
  String get agentActivityNotRecorded =>
      'No activity was recorded for this run';

  @override
  String get agentActivityNotRecordedHint =>
      'Runs that finished before activity capture was enabled have no timeline.';

  @override
  String get agentActivityRunUnavailable => 'This run is no longer available';

  @override
  String agentActivitySubagentOf(String agent) {
    return 'Sub-agent of $agent';
  }

  @override
  String get agentActivityUnsupported =>
      'Activity capture is unavailable on the connected server';

  @override
  String get agentActivityUnsupportedHint =>
      'Restart the app so it picks up the latest server build.';

  @override
  String get agentActivityUnsupportedHintRemote =>
      'Update the connected server and restart its cc_server process.';

  @override
  String get agentActivityWaiting => 'Waiting for activity…';

  @override
  String get created => 'Created';

  @override
  String dictationStart(String shortcut) {
    return 'Start dictation ($shortcut)';
  }

  @override
  String dictationStop(String shortcut) {
    return 'Stop dictation ($shortcut)';
  }

  @override
  String dictationHoldToTalkTooltip(String shortcut) {
    return 'Hold to talk ($shortcut)';
  }

  @override
  String get dictationReleaseToStop => 'Release to stop';

  @override
  String get dictationFinalizing => 'Finalizing…';

  @override
  String get dictationListening => 'Listening…';

  @override
  String get dictationUnavailable =>
      'Dictation needs a voice model on the server host. Set one up in voice settings.';

  @override
  String get dictationFailedToStart => 'Couldn\'t start dictation';

  @override
  String get dictationHoldToTalkTitle => 'Hold to talk';

  @override
  String get dictationHoldToTalkDescription =>
      'Hold the mic button or the shortcut to dictate and release to stop. When off, press once to start and again to stop.';

  @override
  String get focusConversation => 'Focus conversation';

  @override
  String get ideAgentActivity => 'Agent activity';

  @override
  String get keybindingPushToTalk => 'Push to talk';

  @override
  String get agentPermissions => 'Agent permissions';

  @override
  String get agentPermissionsSettingsDescription =>
      'Decide what agents can do on their own, must ask about first, or can never do — per workspace or space.';

  @override
  String get agentPermissionsMatrixDescription =>
      'Set a decision for each kind of effect. Rules cascade: space overrides workspace overrides mode preset. The most specific rule wins.';

  @override
  String get guardrailLoading => 'Loading rules…';

  @override
  String get guardrailRulesLoadFailed => 'Couldn\'t load the permission rules.';

  @override
  String get guardrailScopeWorkspace => 'Workspace';

  @override
  String get guardrailScopeSpace => 'Space';

  @override
  String get guardrailSelectSpace => 'Select a space';

  @override
  String get guardrailNoSpaces => 'No spaces in this workspace yet.';

  @override
  String get guardrailClassFileDelete => 'Delete a file';

  @override
  String get guardrailClassFileWriteOutsideWorktree =>
      'Write outside the worktree';

  @override
  String get guardrailClassGitCommit => 'Create a commit';

  @override
  String get guardrailClassGitPush => 'Push to a remote';

  @override
  String get guardrailClassPrCreate => 'Open a pull request';

  @override
  String get guardrailClassPrPublish => 'Update or merge a pull request';

  @override
  String get guardrailClassVendorSyncWrite => 'Write to an external tracker';

  @override
  String get guardrailClassNetworkEgress => 'Access the network';

  @override
  String get guardrailClassSecretAccess => 'Read a secret';

  @override
  String get guardrailClassPackageInstall => 'Install a package';

  @override
  String get guardrailClassProcessSpawn => 'Run a process';

  @override
  String get guardrailClassWorkspaceMutation => 'Change workspace structure';

  @override
  String get guardrailClassEnclosureControl => 'Drive an enclosure (rig)';

  @override
  String get navRigs => 'Rigs';

  @override
  String get rigsUnsupportedServer =>
      'This server cannot host any rig surfaces. Check the host requirements for the machine you want to use.';

  @override
  String get rigSurfaceComputer => 'Computer';

  @override
  String get rigSurfaceBrowser => 'Browser';

  @override
  String get rigSurfaceAndroid => 'Android';

  @override
  String get rigSurfaceIosSimulator => 'iOS Simulator';

  @override
  String get rigSurfaceAppWindow => 'App window';

  @override
  String rigSurfaceBrowserEngine(String engine) {
    return '$engine';
  }

  @override
  String rigBrowserEngineHint(String engine) {
    return 'A disposable $engine, isolated from your machine. Open another engine to compare the same page side by side.';
  }

  @override
  String get rigPhaseReady => 'Ready';

  @override
  String get rigPhaseStarting => 'Starting';

  @override
  String get rigPhaseParked => 'Parked';

  @override
  String get rigPhaseClosing => 'Closing';

  @override
  String get rigPhaseClosed => 'Closed';

  @override
  String get rigPhaseFailed => 'Failed';

  @override
  String get rigPhaseUnknown => 'Unknown';

  @override
  String get rigNotAccelerated => 'Emulated';

  @override
  String get rigAudioListen => 'Listen to the machine';

  @override
  String get rigAudioMute => 'Mute the machine';

  @override
  String get rigYouHaveControl => 'You have control';

  @override
  String get rigBackendAvailable => 'Available';

  @override
  String get rigBackendUnavailable => 'Unavailable';

  @override
  String get rigEgressNotEnforced =>
      'Network is not enclosed on this backend — it manages its own connectivity.';

  @override
  String get rigStartMachine => 'Start the machine';

  @override
  String get rigStartHint =>
      'Starts a disposable VM you and your agents share for this conversation. It is destroyed when it closes, and nothing in it touches your computer.';

  @override
  String get rigStartAndroidHint =>
      'Connects to an Android emulator already running on the server. Network access is not enclosed.';

  @override
  String get rigStartIosHint =>
      'Creates a disposable iOS Simulator on a macOS server. It is deleted when the rig closes; network access is not enclosed.';

  @override
  String get rigTechnicalDetails => 'Technical details';

  @override
  String get rigStopMachine => 'Stop the machine';

  @override
  String get rigHomeButton => 'Home';

  @override
  String get rigRotateClockwise => 'Rotate clockwise';

  @override
  String get rigRotateCounterclockwise => 'Rotate counterclockwise';

  @override
  String get rigTakeScreenshot => 'Take a screenshot';

  @override
  String get rigScreenshotSaved => 'Screenshot saved';

  @override
  String rigScreenshotSaveFailed(String error) {
    return 'Could not save the screenshot: $error';
  }

  @override
  String get rigSurfaceUnavailable =>
      'This server cannot host this kind of machine.';

  @override
  String get rigTabNeedsConversation =>
      'Open a conversation first — a machine belongs to one, so you and your agents are looking at the same screen.';

  @override
  String get ideMenuSectionTools => 'Tools';

  @override
  String get ideMenuSectionMachines => 'Machines';

  @override
  String get ideMenuSectionReopen => 'Reopen';

  @override
  String get ideMenuSearchHint => 'Search';

  @override
  String get ideMenuNoMatches => 'No matches';

  @override
  String get rigMenuComputer => 'Computer';

  @override
  String get rigMenuBrowser => 'Browser';

  @override
  String get rigMenuAndroid => 'Android';

  @override
  String get rigMenuIosSimulator => 'iOS Simulator';

  @override
  String rigLabelNumbered(String label, String suffix) {
    return '$label $suffix';
  }

  @override
  String ideCloseKeepTitle(String name) {
    return 'Close $name?';
  }

  @override
  String get ideCloseKeepBodyMachine =>
      'The machine keeps running in the background — reopen it any time from the sidebar. Shut it down instead to free its memory now.';

  @override
  String get ideCloseKeepBodyShell =>
      'The command keeps running in the background — reopen the shell any time from the sidebar. End it instead to stop what it is doing now.';

  @override
  String get ideCloseKeepBodyAgent =>
      'The agent keeps working in the background — reopen the conversation any time from the sidebar. Stop it instead to end the run now.';

  @override
  String get ideCloseKeepRunning => 'Keep running';

  @override
  String get ideCloseShutDownMachine => 'Shut down';

  @override
  String get ideCloseEndShell => 'End shell';

  @override
  String get ideCloseStopAgent => 'Stop agent';

  @override
  String get rigsSettingsSubtitle =>
      'What this server can boot, the base images it needs, and the machines running now';

  @override
  String get rigsCapabilitiesTitle => 'This server';

  @override
  String get rigInstallIosAutomation => 'Install iOS automation bridge';

  @override
  String get rigInstallingIosAutomation => 'Installing iOS automation bridge…';

  @override
  String get rigIosAutomationInstalled => 'iOS automation bridge installed';

  @override
  String get rigsImagesTitle => 'Base images';

  @override
  String get rigsImagesHint =>
      'Every rig boots one of these read-only images. Each session writes to a throwaway overlay, so one rig can never change what the next one starts from.';

  @override
  String get rigsRunningTitle => 'Running now';

  @override
  String get rigsNoneRunning => 'No machines are running.';

  @override
  String get rigsCustomImagesTitle => 'Custom images (this workspace)';

  @override
  String get rigsCustomImagesHint =>
      'Point the Terminal (VM) or Browser (VM) at your own image — extend the defaults with the tools your project needs, or use any compatible one from a registry. New machines use it; running ones keep theirs. See the rigs guide for what an image must provide.';

  @override
  String get rigsCustomTerminalImageLabel => 'Terminal (VM) image';

  @override
  String get rigsCustomBrowserImageLabel => 'Browser (VM) image';

  @override
  String get rigsCustomImagePlaceholder =>
      'e.g. ghcr.io/acme/dev-shell:1.2 — leave blank for the default';

  @override
  String get rigsCustomImageInvalid =>
      'Enter a registry reference such as repo/name:tag. Local paths and archives are not allowed.';

  @override
  String get rigsCustomImageSaved =>
      'Saved. New machines boot this image; running ones keep theirs.';

  @override
  String get rigsEgressTitle => 'Browser egress (this workspace)';

  @override
  String get rigsEgressHint =>
      'Extra hosts the enclosed browser may reach — one per line: an exact host (api.example.com) or a wildcard for its subdomains (*.example.com). The product site stays allowed either way. New machines get the list; running ones keep what they booted with.';

  @override
  String rigsEgressInvalid(String host) {
    return '\"$host\" is not a valid host entry.';
  }

  @override
  String get rigsEgressSaved =>
      'Saved. New browser machines admit these hosts; running ones keep theirs.';

  @override
  String get rigImageInstalled => 'Installed';

  @override
  String get rigImageNotDownloaded => 'Not downloaded';

  @override
  String get rigImageNotPublished => 'Not published';

  @override
  String get rigImageNotPublishedHint =>
      'No image has been published for this yet, so there is nothing to download. Import a compatible disk image to enable it.';

  @override
  String get rigImageDownload => 'Download';

  @override
  String get rigImageDownloading => 'Downloading…';

  @override
  String get rigImageImport => 'Import';

  @override
  String get rigImageImportMessage =>
      'Path to a qcow2 disk image on the server\'s filesystem. It is copied into the image store, so the file can move afterwards.';

  @override
  String get rigConnectingStream => 'Connecting to the rig';

  @override
  String get rigStreamNotAllowed => 'You do not have access to this rig.';

  @override
  String get rigStreamNotRunning => 'This rig is no longer running.';

  @override
  String get rigStreamNeedsFfmpeg =>
      'Live view needs ffmpeg on this host. Install ffmpeg and reopen the tab.';

  @override
  String get rigStreamNeedsScreenCapture =>
      'Live view needs Screen Recording. Grant it to Control Center in System Settings and reopen the tab.';

  @override
  String get rigStreamEnded => 'The live view ended.';

  @override
  String get rigStreamFailed => 'The live view could not be opened.';

  @override
  String get rigStreamDisconnected => 'Not connected to a server.';

  @override
  String rigDropSendingOne(String name) {
    return 'Copying \"$name\" into the machine…';
  }

  @override
  String rigDropSendingMany(int count) {
    return 'Copying $count files into the machine…';
  }

  @override
  String get rigTerminalDropSending => 'Copying into the machine…';

  @override
  String get rigTerminalPasteImage => 'Pasted image saved in the machine';

  @override
  String get rigPortsTitle => 'Forwarded ports';

  @override
  String get rigPortsTooltip => 'Ports open inside this machine';

  @override
  String get rigPortsEmpty =>
      'Nothing is listening yet. Start a server in the terminal — a dev server on port 3000 shows up here.';

  @override
  String get rigPortsAdd => 'Add port';

  @override
  String get rigPortsAddHint => 'Guest port to forward (e.g. 3000)';

  @override
  String get rigPortsAutoForward => 'Auto-forward ports';

  @override
  String get rigPortsCopyUrl => 'Copy local URL';

  @override
  String rigPortsCopiedUrl(String url) {
    return 'Copied $url';
  }

  @override
  String get rigPortsStopForward => 'Stop forwarding';

  @override
  String get rigPortsExposeLan => 'Share on local network';

  @override
  String get rigPortsLanPrivate => 'Local only';

  @override
  String get rigPortsLanShared => 'On the network';

  @override
  String get rigPortsSetDomain => 'Set a browser domain (.test)';

  @override
  String get rigPortsDomainHint =>
      'Domain for the Browser (VM), e.g. myapp.test — reachable there, not on the host';

  @override
  String get rigPortsProcessUnknown => 'unknown process';

  @override
  String get rigPortsInactive => 'not listening';

  @override
  String get rigPortsTooltipHost => 'Ports open in this terminal';

  @override
  String get rigPortsEmptyHost =>
      'Nothing is listening in this terminal yet. Start a server and it shows up here.';

  @override
  String get rigPortsAddHintHost => 'Port to map (e.g. 5173)';

  @override
  String get rigPortsLocalPortHint => 'Local port (optional)';

  @override
  String rigPortsDestDesktop(int port) {
    return 'localhost:$port';
  }

  @override
  String rigPortsDestBrowser(int port) {
    return 'localhost:$port in the browser (VM)';
  }

  @override
  String get rigPortsDestBrowserUnreachable => 'browser (VM) not attached';

  @override
  String rigPortsDestAndroid(int port) {
    return 'localhost:$port on Android';
  }

  @override
  String get rigPortsDestAndroidUnreachable => 'Android not attached';

  @override
  String rigImagesMissing(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count base images still to download',
      one: '1 base image still to download',
    );
    return '$_temp0';
  }

  @override
  String get guardrailDecisionAllow => 'Allow';

  @override
  String get guardrailDecisionPrompt => 'Ask first';

  @override
  String get guardrailDecisionDeny => 'Deny';

  @override
  String get guardrailSourceThisScope => 'This scope';

  @override
  String get guardrailSourceDefault => 'Built-in default';

  @override
  String get guardrailSourcePreset => 'Mode preset';

  @override
  String get guardrailSourceInherited => 'Inherited';

  @override
  String get guardrailClearToInherited => 'Clear to inherited';

  @override
  String get guardrailWhatIf => 'What if?';

  @override
  String get guardrailWhatIfDescription =>
      'See how the current rules would resolve an action, using the same logic the agents run against.';

  @override
  String get guardrailProbeActionLabel => 'Action';

  @override
  String get guardrailProbeCommandLabel => 'Command (optional)';

  @override
  String get guardrailProbeCommandHint => 'e.g. git push origin main';

  @override
  String get guardrailProbeSpaceLabel => 'Space (optional)';

  @override
  String get guardrailProbeNone => 'None';

  @override
  String get guardrailProbeModeLabel => 'Mode';

  @override
  String get guardrailProbeResult => 'Result';

  @override
  String get guardrailProbeSource => 'Source:';

  @override
  String get guardrailAdapterHarness => 'Built-in harness';

  @override
  String get guardrailAdapterClaudeCli => 'Claude CLI';

  @override
  String get obsStatCost => 'cost';

  @override
  String obsStatDelegatedCost(String amount) {
    return '+$amount delegated';
  }

  @override
  String get obsStatDuration => 'duration';

  @override
  String get obsStatTokens => 'tokens';

  @override
  String get obsStatTools => 'tools';

  @override
  String get openAgentActivity => 'Open activity';

  @override
  String get navCalendar => 'Calendar';

  @override
  String get serverConnection => 'Server connection';

  @override
  String get serverModeLocal => 'Run in this app';

  @override
  String get serverModeLocalDescription =>
      'Control Center runs its own server on this machine and owns your data locally.';

  @override
  String get serverRemoteUrl => 'Server URL';

  @override
  String get serverRemoteDeviceId => 'Device id';

  @override
  String get serverRemotePairingKey => 'Pairing key';

  @override
  String get serverRemotePairingKeyHint =>
      'Paste the pairing key from the remote server';

  @override
  String get serverSetupInviteCode => 'Invite code';

  @override
  String get serverSetupInviteCodeHint =>
      'Paste a one-time invite code (leave empty to use a pairing key)';

  @override
  String get serverDiscoveryTooltip => 'Find servers on your network';

  @override
  String get serverDiscoveryTitle => 'Servers on your network';

  @override
  String get serverDiscoverySearching => 'Searching for servers…';

  @override
  String get serverDiscoveryEmpty =>
      'No servers found. Check that the server is running and that this device can reach it, then search again.';

  @override
  String get serverDiscoveryRefresh => 'Search again';

  @override
  String get serverListActive => 'Active';

  @override
  String get serverListSwitch => 'Switch';

  @override
  String get serverListAddTitle => 'Add server';

  @override
  String get serverListRemoveActiveHint =>
      'Switch to another server before removing this one.';

  @override
  String get serverSwitchFailedTitle => 'Could not switch server';

  @override
  String get serverListInsecureBadge => 'Insecure';

  @override
  String get connectionPathLocal => 'Local';

  @override
  String get connectionPathLan => 'LAN';

  @override
  String get connectionPathTailnet => 'Tailnet';

  @override
  String get shutdownTitle => 'Shutting down';

  @override
  String get shutdownSubtitle => 'Closing the local server';

  @override
  String get shutdownServiceApprovals => 'Approvals';

  @override
  String get shutdownServiceBackgroundJobs => 'Background jobs';

  @override
  String get shutdownServiceScheduler => 'Job scheduler';

  @override
  String get shutdownServiceCalendar => 'Calendar sync';

  @override
  String get shutdownServiceWeather => 'Weather';

  @override
  String get shutdownServiceSoundscape => 'Soundscape';

  @override
  String get shutdownServiceMeetings => 'Meetings';

  @override
  String get shutdownServiceVoiceModels => 'Voice models';

  @override
  String get shutdownServiceNetworking => 'Networking';

  @override
  String get shutdownServicePresence => 'Presence';

  @override
  String get shutdownServiceDataSync => 'Data sync';

  @override
  String get shutdownServiceDeviceRelay => 'Device relay';

  @override
  String get shutdownServiceMcpConnections => 'MCP connections';

  @override
  String get shutdownServiceCodeEditors => 'Code editors';

  @override
  String get serverSharingTitle => 'Share this server';

  @override
  String get serverSharingDescription =>
      'Make this server reachable from your other devices. Nothing is exposed publicly unless you turn on a tunnel below. Pairing invites embed the server\'s current addresses automatically — create them under workspace settings.';

  @override
  String get serverSharingUnavailable =>
      'Sharing controls are not available on this server.';

  @override
  String get serverSharingMdnsLabel => 'LAN discovery';

  @override
  String get serverSharingMdnsOn =>
      'Advertising this server on your local network (mDNS)';

  @override
  String get serverSharingMdnsOff =>
      'Not advertising on your local network (mDNS)';

  @override
  String get serverSharingTunnelLabel => 'Tunnel';

  @override
  String get serverSharingTunnelHelper =>
      'Turning on a tunnel makes this server reachable from the internet. Public exposure is opt-in and off by default.';

  @override
  String get serverSharingProviderOff => 'Off';

  @override
  String get serverSharingProviderCloudflared => 'Cloudflared';

  @override
  String get serverSharingProviderNgrok => 'ngrok';

  @override
  String get serverSharingProviderTailscale => 'Tailscale';

  @override
  String get serverSharingPublicUrlLabel => 'Public URL';

  @override
  String get serverSharingTunnelStarting => 'Starting the tunnel…';

  @override
  String serverSharingTunnelError(String error) {
    return 'Tunnel error: $error';
  }

  @override
  String get serverSharingTunnelUpNoUrl =>
      'The tunnel is up. Reach it at your configured DNS hostname.';

  @override
  String get serverSharingRelayLabel => 'Relay';

  @override
  String serverSharingRelayUsage(String amount) {
    return 'Relayed this month: $amount';
  }

  @override
  String serverSharingRelaySessions(int count) {
    return 'Active relay sessions: $count';
  }

  @override
  String get serverSharingUpdateFailedTitle => 'Couldn\'t update sharing';

  @override
  String get pairNewClient => 'Pair a new client';

  @override
  String get pairClientNameHint => 'Label this client (e.g. Work laptop)';

  @override
  String get pairClientTypeWeb => 'Web browser';

  @override
  String get pairClientTypeDesktop => 'Desktop app';

  @override
  String get pairClientTypePhone => 'Phone';

  @override
  String get pairAction => 'Pair';

  @override
  String get revoke => 'Revoke';

  @override
  String get pairCredentialsIntro =>
      'Connect the new client with these details, or open the link in it.';

  @override
  String get pairLinkLabel => 'Link';

  @override
  String get pairScanQr =>
      'Scan this QR code with your phone\'s camera to pair it.';

  @override
  String get pairServerUnreachableTitle => 'Not reachable';

  @override
  String get pairServerUnreachable =>
      'Other devices can\'t reach this server directly, so a new client can\'t connect. Set the server\'s public URL to pair more clients.';

  @override
  String get serverSetupRunLocal => 'Run in this app';

  @override
  String get serverSetupConnect => 'Connect';

  @override
  String get serverSetupInvalidUrl =>
      'Enter a valid ws:// or wss:// server URL.';

  @override
  String get serverSetupCouldNotConnect => 'Could not connect';

  @override
  String get serverSetupErrorUnreachable =>
      'We couldn\'t reach the server. Check that it\'s running and that this device can reach it (same network or relay).';

  @override
  String get serverSetupErrorIdentityMismatch =>
      'The server\'s identity doesn\'t match the one saved on this device. If the server was reinstalled or reset, remove the saved server and pair again.';

  @override
  String get serverSetupErrorAuthRejected =>
      'The server rejected this device. Check that the pairing key and device id match what the server issued.';

  @override
  String get serverSetupErrorInviteRejected =>
      'That invite code is invalid or has expired. Ask for a fresh one.';

  @override
  String get serverSetupErrorGeneric =>
      'Something went wrong while connecting. Expand the technical details below for more information.';

  @override
  String get serverSetupErrorDetails => 'Technical details';

  @override
  String get serverActivityTitle => 'Server activity';

  @override
  String get serverActivityStarting => 'Starting local server…';

  @override
  String get serverActivityConnecting => 'Connecting to server…';

  @override
  String get serverActivityStartFailed => 'Server could not start';

  @override
  String get serverActivityDownloadFailed => 'Download failed';

  @override
  String get serverActivityStatusUnavailable => 'Could not read model status';

  @override
  String get serverActivityPreparingModel => 'Preparing model…';

  @override
  String get serverActivityPortInUse =>
      'The server port is already in use. Stop the other process or choose a different port on the server.';

  @override
  String get serverActivityStartFailedHint =>
      'Check the technical details, then try again from server setup.';

  @override
  String calendarMoreEvents(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count more',
      one: '1 more',
    );
    return '$_temp0';
  }

  @override
  String calendarAllDayEventCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count events',
      one: '1 event',
    );
    return '$_temp0';
  }

  @override
  String get calendarCollapseAllDay => 'Collapse all-day events';

  @override
  String get calendarExpandAllDay => 'Expand all-day events';

  @override
  String get calendarViewMonth => 'Month';

  @override
  String get calendarViewWeek => 'Week';

  @override
  String get calendarViewAgenda => 'Agenda';

  @override
  String get calendarConnectGoogle => 'Connect Google Calendar';

  @override
  String get calendarConnectDescription =>
      'Sync your Google Calendar to see events here and get alerts before meetings start.';

  @override
  String get calendarDisconnect => 'Disconnect';

  @override
  String get calendarReconnect => 'Reconnect';

  @override
  String get calendarEmptyNoEvents => 'No events in this range';

  @override
  String get calendarJoinMeet => 'Join meeting';

  @override
  String get calendarJoinAndRecord => 'Join and record';

  @override
  String get calendarRecordFailed => 'Couldn\'t start the recording';

  @override
  String get calendarFromCalendar => 'From calendar';

  @override
  String get calendarLinkedMeeting => 'Linked meeting';

  @override
  String get calendarToday => 'Today';

  @override
  String get calendarAllDay => 'All day';

  @override
  String calendarWeekNumber(int number) {
    return 'Week $number';
  }

  @override
  String get calendarPreviousPeriod => 'Previous';

  @override
  String get calendarNextPeriod => 'Next';

  @override
  String calendarLastSynced(String time) {
    return 'Synced $time';
  }

  @override
  String get calendarNeverSynced => 'Not synced yet';

  @override
  String get calendarSyncing => 'Syncing…';

  @override
  String get calendarViewDay => 'Day';

  @override
  String get calendarShow => 'Show';

  @override
  String get calendarHide => 'Hide';

  @override
  String get calendarRsvpGoing => 'Going?';

  @override
  String get calendarRsvpYes => 'Yes';

  @override
  String get calendarRsvpNo => 'No';

  @override
  String get calendarRsvpMaybe => 'Maybe';

  @override
  String get calendarRsvpFailed => 'Couldn\'t update your response';

  @override
  String get calendarNewEvent => 'New event';

  @override
  String get calendarComposerTitleHint => 'Add a title';

  @override
  String get calendarComposerStarts => 'Starts';

  @override
  String get calendarComposerEnds => 'Ends';

  @override
  String get calendarComposerDate => 'Date';

  @override
  String get calendarComposerEndDate => 'Last day';

  @override
  String get calendarComposerGuestsHint => 'Add guests by email';

  @override
  String get calendarComposerMeet => 'Add a Google Meet link';

  @override
  String get calendarComposerLocationHint => 'Add a location';

  @override
  String get calendarComposerDescriptionHint => 'Add a description';

  @override
  String get calendarComposerCalendar => 'Calendar';

  @override
  String get calendarComposerTitleRequired => 'Add a title to save the event';

  @override
  String get calendarComposerInvalidGuests =>
      'One of the guest emails isn\'t valid';

  @override
  String get calendarComposerEndBeforeStart =>
      'The event has to end after it starts';

  @override
  String get calendarComposerSaveFailed =>
      'Couldn\'t create the event. Try again.';

  @override
  String get calendarComposerGuestsNotified =>
      'Guests get an email invitation from Google.';

  @override
  String get calendarDeleteEvent => 'Delete event';

  @override
  String calendarDeleteConfirmTitle(String title) {
    return 'Delete “$title”?';
  }

  @override
  String get calendarDeleteConfirmBody => 'It\'s removed from Google Calendar.';

  @override
  String get calendarDeleteConfirmGuests =>
      'It\'s removed from Google Calendar, and every guest is told it\'s cancelled.';

  @override
  String get calendarDeleteConfirmInvite =>
      'It\'s removed from your calendar only. The organizer and other guests keep it.';

  @override
  String get calendarDeleteConfirmRecurring =>
      'Only this occurrence is deleted; the rest of the series stays.';

  @override
  String get calendarDeleteFailed => 'Couldn\'t delete the event. Try again.';

  @override
  String get calendarMoveFailed =>
      'Couldn\'t move the event. It\'s back where it was.';

  @override
  String get activityCreatedCalendarEvent => 'Created a calendar event';

  @override
  String get activityMovedCalendarEvent => 'Moved a calendar event';

  @override
  String get activityDeletedCalendarEvent => 'Deleted a calendar event';

  @override
  String get calendarAddAccount => 'Add calendar account';

  @override
  String get calendarSettingsTitle => 'Google Calendar';

  @override
  String get calendarSettingsDescription =>
      'Connect a Google account to sync events into this workspace. These calendars are yours here.';

  @override
  String get calendarSyncNow => 'Sync now';

  @override
  String get calendarNoWorkspace => 'Select a workspace to view its calendar';

  @override
  String get notificationMeetingStartsSoon => 'Meeting starting soon';

  @override
  String get notifyMeetingStartsSoon =>
      'When a calendar meeting is about to start';

  @override
  String get notificationCalendarAuthExpiredTitle => 'Calendar disconnected';

  @override
  String notificationCalendarAuthExpiredBody(String email) {
    return 'Reconnect $email to resume syncing';
  }

  @override
  String get notificationCalendarAuthExpiredBodyNoEmail =>
      'Reconnect your calendar to resume syncing';

  @override
  String get notifyCalendarAuthExpired =>
      'When a calendar account needs to be reconnected';

  @override
  String get notificationRigStatusChanged => 'Enclosure updates';

  @override
  String get notifyRigStatusChanged =>
      'When an enclosure is taken over, reclaimed or fails';

  @override
  String get notificationRigTakenOver => 'Enclosure taken over';

  @override
  String get notificationRigTakenOverBody =>
      'A person is driving the machine; the agent can watch but not act.';

  @override
  String get notificationRigReleased => 'Enclosure control released';

  @override
  String get notificationRigReleasedBody => 'The agent has the machine back.';

  @override
  String get notificationRigReclaimed => 'Enclosure reclaimed';

  @override
  String get notificationRigReclaimedBodyIdle =>
      'It sat idle, so the machine was closed to free memory.';

  @override
  String get notificationRigReclaimedBodyTtl =>
      'It reached its time limit and was closed.';

  @override
  String get notificationRigFailed => 'Enclosure failed';

  @override
  String get notificationRigFailedBody =>
      'The hypervisor died underneath it. Re-open the machine to continue.';

  @override
  String get calendarAlertLeadTime => 'Alert lead time';

  @override
  String get calendarAlertLeadTimeSubtitle =>
      'How long before a meeting to alert you';

  @override
  String calendarConnectedAs(String email) {
    return 'Connected as $email';
  }

  @override
  String calendarAttendeesCount(int count) {
    return '$count attendees';
  }

  @override
  String get calendarEventLabel => 'Event';

  @override
  String get calendarRecurring => 'Recurring event';

  @override
  String get calendarGoogleMeet => 'Google Meet';

  @override
  String get calendarOrganizer => 'Organizer';

  @override
  String get calendarYou => 'You';

  @override
  String get calendarShowFewer => 'Show fewer';

  @override
  String get calendarRsvpAwaiting => 'Awaiting';

  @override
  String calendarParticipantsCount(int count) {
    return '$count participants';
  }

  @override
  String calendarSeeAllParticipants(int count) {
    return 'See all $count participants';
  }

  @override
  String calendarRsvpCountYes(int count) {
    return '$count yes';
  }

  @override
  String calendarRsvpCountNo(int count) {
    return '$count no';
  }

  @override
  String calendarRsvpCountMaybe(int count) {
    return '$count maybe';
  }

  @override
  String calendarRsvpCountAwaiting(int count) {
    return '$count awaiting';
  }

  @override
  String calendarLeadMinutesOption(int count) {
    return '$count minutes';
  }

  @override
  String get openInEditorPrompt => 'Open in which editor?';

  @override
  String openInIde(String editor) {
    return 'Open in $editor';
  }

  @override
  String failedToOpenInIde(String editor, String error) {
    return 'Couldn\'t open $editor: $error';
  }

  @override
  String get profileSearchHint => 'Search pull requests…';

  @override
  String get stopAgentRun => 'Stop run';

  @override
  String get stopAgentRunConfirm => 'Stop this run? Work in progress is lost.';

  @override
  String get inProgress => 'In progress';

  @override
  String get drafts => 'Drafts';

  @override
  String get sortOldest => 'Oldest';

  @override
  String get sortLargest => 'Largest';

  @override
  String get prFilterTooltip => 'Filter';

  @override
  String prFilterActiveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count active filters',
      one: '1 active filter',
    );
    return '$_temp0';
  }

  @override
  String get prFilterAddFilter => 'Add filter…';

  @override
  String get prFilterFieldHint => 'Filter…';

  @override
  String get prFilterCategoryStatus => 'Status';

  @override
  String get prFilterCategoryAuthor => 'Author';

  @override
  String get prFilterCategoryReviewer => 'Reviewers';

  @override
  String get prFilterCategoryContent => 'Content';

  @override
  String get prFilterCategoryRepoOwner => 'Repository owner';

  @override
  String get prFilterCategoryRepoName => 'Repository name';

  @override
  String get prFilterCategoryOpenedDate => 'Opened date';

  @override
  String get prFilterCategoryUpdatedDate => 'Updated date';

  @override
  String get prFilterQuickToReview => 'Quick to review';

  @override
  String get prFilterClearAll => 'Clear filters';

  @override
  String prFilterMatchCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pull requests',
      one: '1 pull request',
    );
    return '$_temp0';
  }

  @override
  String prFilterHiddenOptions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count options not matching any pull requests',
      one: '1 option not matching any pull requests',
    );
    return '$_temp0';
  }

  @override
  String get prFilterContentHint => 'Title or body contains…';

  @override
  String get prFilterNoOptions => 'No matching options';

  @override
  String get prFilterChipIs => 'is';

  @override
  String get prFilterChipIsAnyOf => 'is any of';

  @override
  String get prFilterChipContains => 'contains';

  @override
  String get prFilterChipSince => 'since';

  @override
  String get prFilterAddFilterButton => 'Add filter';

  @override
  String prFilterClearCategory(String category) {
    return 'Clear $category filter';
  }

  @override
  String get prFilterCurrentUser => 'Current user';

  @override
  String get prStatusDraft => 'Draft';

  @override
  String get prStatusOpen => 'Open';

  @override
  String get prStatusInReview => 'In review';

  @override
  String get prStatusChangesRequested => 'Changes requested';

  @override
  String get prStatusApproved => 'Approved';

  @override
  String get prStatusMerged => 'Merged';

  @override
  String get prStatusClosed => 'Closed';

  @override
  String get prDateWindowDay => '1 day ago';

  @override
  String get prDateWindowThreeDays => '3 days ago';

  @override
  String get prDateWindowWeek => '1 week ago';

  @override
  String get prDateWindowMonth => '1 month ago';

  @override
  String get prDateWindowThreeMonths => '3 months ago';

  @override
  String get prDateWindowSixMonths => '6 months ago';

  @override
  String get prDateWindowYear => '1 year ago';

  @override
  String get prDisplayOptions => 'Display options';

  @override
  String get prDisplayGrouping => 'Grouping';

  @override
  String get prDisplayOrdering => 'Ordering';

  @override
  String get prDisplayShowDrafts => 'Show drafts';

  @override
  String get prDisplayMergedWindow => 'Merged window';

  @override
  String get prDisplayMergedWindowDay => 'Past day';

  @override
  String get prDisplayMergedWindowWeek => 'Past week';

  @override
  String get prDisplayMergedWindowMonth => 'Past month';

  @override
  String get prDisplayProperties => 'Display properties';

  @override
  String get prGroupingRepository => 'Repository';

  @override
  String get prGroupingAuthor => 'Author';

  @override
  String get prGroupingStatus => 'Status';

  @override
  String get prGroupingNone => 'No grouping';

  @override
  String get prPropertyRepository => 'Repository';

  @override
  String get prPropertyId => 'ID';

  @override
  String get prPropertyBranch => 'Branch';

  @override
  String get prPropertyUpdated => 'Updated';

  @override
  String get prPropertyAuthor => 'Author';

  @override
  String get prPropertyChecks => 'Checks';

  @override
  String get prPropertyDiff => 'Diff';

  @override
  String get prPropertyComments => 'Comments';

  @override
  String get keybindingOpenFilterMenu => 'Open filter menu';

  @override
  String countSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count selected',
      one: '1 selected',
    );
    return '$_temp0';
  }

  @override
  String get summary => 'Summary';

  @override
  String get kbMove => 'move';

  @override
  String get kbSearch => 'search';

  @override
  String get kbViewed => 'viewed';

  @override
  String get kbCollapse => 'collapse';

  @override
  String get appearance => 'Appearance';

  @override
  String get appearanceSettingsDescription => 'Theme, language and typography.';

  @override
  String get notificationsSettingsDescription =>
      'Choose which agent and workspace events notify you.';

  @override
  String get advanced => 'Advanced';

  @override
  String get accounts => 'Accounts';

  @override
  String get mcpServers => 'MCP servers';

  @override
  String get remoteControlAndDevices => 'Remote control & devices';

  @override
  String get remoteControlAndDevicesSettingsDescription =>
      'Pair phones and configure the remote-control server.';

  @override
  String get voiceAndMeetingsSettingsDescription =>
      'The speech and diarization models this server hosts.';

  @override
  String get needsSetupLabel => 'Needs setup';

  @override
  String get collapseSidebar => 'Collapse sidebar';

  @override
  String get expandSidebar => 'Expand sidebar';

  @override
  String get filterSpacesHint => 'Filter spaces';

  @override
  String noSpacesMatch(String query) {
    return 'No spaces match \"$query\"';
  }

  @override
  String get privacy => 'Privacy';

  @override
  String get sendDiffContentTitle => 'Send diff content to AI adapter';

  @override
  String get diffSharingOnSubtitle =>
      'Raw diff lines are included in agent prompts for deeper review.';

  @override
  String get diffSharingOffSubtitle =>
      'Agents use only structured metadata (file paths, line numbers, PR description); no raw code leaves the app.';

  @override
  String get errorReportingTitle => 'Share crash reports';

  @override
  String get errorReportingOnSubtitle =>
      'Crash, error and performance diagnostics are sent to help fix bugs.';

  @override
  String get errorReportingOffSubtitle =>
      'Diagnostics are off. No crash or error reports are sent.';

  @override
  String get onboardingDiagnosticsTitle => 'Help improve Control Center';

  @override
  String get onboardingDiagnosticsSubtitle =>
      'Send crash, error and performance diagnostics so we can fix problems faster. You can change this any time in Settings → Privacy.';

  @override
  String get usageAnalyticsTitle => 'Share usage analytics';

  @override
  String get usageAnalyticsOnSubtitle =>
      'Pseudonymous usage events (screens, actions, counts) are sent from every client of this server. Never names, message content, file paths or email addresses.';

  @override
  String get usageAnalyticsOffSubtitle =>
      'Usage analytics are off. No client of this server sends usage events.';

  @override
  String get usageAnalyticsManagedOnSubtitle =>
      'Pseudonymous usage events are sent from this server\'s clients. Only the server operator can change this.';

  @override
  String get usageAnalyticsManagedOffSubtitle =>
      'Usage analytics are off on this server. Only the server operator can change this.';

  @override
  String get onboardingUsageAnalyticsSubtitle =>
      'Send pseudonymous usage events from every client of this server so we learn which features help. Never names, message content, file paths or email addresses. You can change this any time in Settings → Privacy.';

  @override
  String get blocked => 'Blocked';

  @override
  String get idle => 'Idle';

  @override
  String get noRunsYet => 'No runs yet';

  @override
  String get copyPath => 'Copy path';

  @override
  String get copyRelativePath => 'Copy relative path';

  @override
  String get nameRequired => 'Name is required';

  @override
  String get import => 'Import';

  @override
  String watchVideoOn(String provider) {
    return 'Watch video on $provider';
  }

  @override
  String get branchTemplate => 'Branch name template';

  @override
  String get branchTemplateDescription =>
      'Pattern for the branch created when a ticket is started in an isolated worktree.';

  @override
  String branchTemplatePreview(String example) {
    return 'Example: $example';
  }

  @override
  String get deletePipelineRun => 'Delete pipeline run';

  @override
  String deletePipelineRunConfirm(String pipeline) {
    return 'Delete this run of \"$pipeline\"? This cannot be undone.';
  }

  @override
  String errorDeletingPipelineRun(String error) {
    return 'Error deleting pipeline run: $error';
  }

  @override
  String get deleteTicket => 'Delete ticket';

  @override
  String get ticketStartNeedsSpace => 'No space to work in';

  @override
  String get ticketStartWithAi => 'Start with AI';

  @override
  String get ticketOpenConversation => 'Open conversation';

  @override
  String get ticketStartNoModelTitle => 'No default model';

  @override
  String get ticketStartNoModelBody =>
      'Starting a ticket with AI uses the workspace\'s default model, and none is set. Pick one in Settings, then start again.';

  @override
  String get ticketStartOpenModels => 'Open model settings';

  @override
  String deleteTicketConfirm(String title) {
    return 'Delete \"$title\"? This cannot be undone.';
  }

  @override
  String errorDeletingTicket(String error) {
    return 'Error deleting ticket: $error';
  }

  @override
  String deleteWorkspaceConfirm(String name) {
    return 'Delete \"$name\"? Linked repositories on disk are not touched.';
  }

  @override
  String errorDeletingWorkspace(String error) {
    return 'Error deleting workspace: $error';
  }

  @override
  String get indexCode => 'Index code';

  @override
  String get indexNoGrammars => 'Code grammars not installed';

  @override
  String get indexFailed => 'Indexing failed';

  @override
  String indexedSymbolsCount(int count) {
    return '$count symbols indexed';
  }

  @override
  String get nodeConfigReducer => 'Reducer';

  @override
  String get nodeConfigReducerHelp =>
      'How to merge when this output key already has a value';

  @override
  String get nodeConfigTimeoutMs => 'Timeout (ms)';

  @override
  String get nodeConfigRetryAttempts => 'Retry attempts';

  @override
  String get nodeConfigContinueOnFail => 'Continue if this step fails';

  @override
  String get nodeConfigOutputSchema => 'Output schema (JSON)';

  @override
  String get nodeConfigOutputSchemaHelp =>
      'JSON Schema the step output must satisfy';

  @override
  String get nodeConfigBackupRetentionDays =>
      'Delete backups older than (days)';

  @override
  String get nodeConfigBackupRetentionDaysHelp =>
      'Only backups from this workspace are deleted. Enter a positive number of days.';

  @override
  String get diffLineDisplay => 'Long lines in diffs';

  @override
  String get diffLineDisplayDescription =>
      'Wrap long lines or scroll them horizontally';

  @override
  String get diffLineWrap => 'Wrap';

  @override
  String get diffLineScroll => 'Scroll horizontally';

  @override
  String get actions => 'Actions';

  @override
  String get activate => 'Activate';

  @override
  String get activity => 'Activity';

  @override
  String get activitySearchHint => 'Search activity';

  @override
  String get activityNoMatches => 'No activity matches your filters';

  @override
  String activityPageRange(int start, int end, int total) {
    return '$start–$end of $total';
  }

  @override
  String get activityPreviousPage => 'Previous page';

  @override
  String get activityNextPage => 'Next page';

  @override
  String get activityNetworkLocal => 'Localhost';

  @override
  String activityFilterIp(String ip) {
    return 'IP $ip';
  }

  @override
  String activityFilterCountry(String country) {
    return 'Country $country';
  }

  @override
  String get activitySavedWorkspaceLogo => 'Saved the workspace logo';

  @override
  String activityVerbCreated(String target) {
    return 'Created $target';
  }

  @override
  String activityVerbUpdated(String target) {
    return 'Updated $target';
  }

  @override
  String activityVerbDeleted(String target) {
    return 'Deleted $target';
  }

  @override
  String activityVerbAdded(String target) {
    return 'Added $target';
  }

  @override
  String activityVerbRemoved(String target) {
    return 'Removed $target';
  }

  @override
  String activityVerbInvited(String target) {
    return 'Invited $target';
  }

  @override
  String activityVerbChanged(String target) {
    return 'Changed $target';
  }

  @override
  String activityVerbStarted(String target) {
    return 'Started $target';
  }

  @override
  String activityVerbStopped(String target) {
    return 'Stopped $target';
  }

  @override
  String activityVerbWrote(String target) {
    return 'Wrote $target';
  }

  @override
  String get activityTargetAgent => 'agent';

  @override
  String get activityTargetTicket => 'ticket';

  @override
  String get activityTargetWorkspace => 'workspace';

  @override
  String get activityTargetRepository => 'repository';

  @override
  String get activityTargetMember => 'member';

  @override
  String get activityTargetInvite => 'invite';

  @override
  String get activityTargetSpace => 'space';

  @override
  String get activityTargetMessage => 'message';

  @override
  String get activityTargetCache => 'cache';

  @override
  String get activityTargetFile => 'file';

  @override
  String get activityTargetPipeline => 'pipeline';

  @override
  String get activityTargetProvider => 'provider';

  @override
  String get activityTargetModel => 'model';

  @override
  String get activityTargetSkill => 'skill';

  @override
  String get activityTargetTodo => 'to-do';

  @override
  String get activityTargetMeeting => 'meeting';

  @override
  String get activityTargetProject => 'project';

  @override
  String get activityTargetTeam => 'team';

  @override
  String get activityTargetDevice => 'device';

  @override
  String get activityTargetPreference => 'preference';

  @override
  String get activityTargetBudget => 'budget';

  @override
  String activityVerbApproved(String target) {
    return 'Approved $target';
  }

  @override
  String activityVerbArchived(String target) {
    return 'Archived $target';
  }

  @override
  String activityVerbAssigned(String target) {
    return 'Assigned $target';
  }

  @override
  String activityVerbBackedUp(String target) {
    return 'Backed up $target';
  }

  @override
  String activityVerbCancelled(String target) {
    return 'Cancelled $target';
  }

  @override
  String activityVerbCleared(String target) {
    return 'Cleared $target';
  }

  @override
  String activityVerbClosed(String target) {
    return 'Closed $target';
  }

  @override
  String activityVerbCommitted(String target) {
    return 'Committed $target';
  }

  @override
  String activityVerbCompacted(String target) {
    return 'Compacted $target';
  }

  @override
  String activityVerbCompleted(String target) {
    return 'Completed $target';
  }

  @override
  String activityVerbConnected(String target) {
    return 'Connected $target';
  }

  @override
  String activityVerbContinued(String target) {
    return 'Continued $target';
  }

  @override
  String activityVerbDisconnected(String target) {
    return 'Disconnected $target';
  }

  @override
  String activityVerbDispatched(String target) {
    return 'Dispatched $target';
  }

  @override
  String activityVerbDrained(String target) {
    return 'Drained $target';
  }

  @override
  String activityVerbEnrolled(String target) {
    return 'Enrolled $target';
  }

  @override
  String activityVerbEstimated(String target) {
    return 'Estimated $target';
  }

  @override
  String activityVerbImported(String target) {
    return 'Imported $target';
  }

  @override
  String activityVerbInstalled(String target) {
    return 'Installed $target';
  }

  @override
  String activityVerbKilled(String target) {
    return 'Killed $target';
  }

  @override
  String activityVerbMarked(String target) {
    return 'Marked $target';
  }

  @override
  String activityVerbMerged(String target) {
    return 'Merged $target';
  }

  @override
  String activityVerbOpened(String target) {
    return 'Opened $target';
  }

  @override
  String activityVerbPaused(String target) {
    return 'Paused $target';
  }

  @override
  String activityVerbPolled(String target) {
    return 'Polled $target';
  }

  @override
  String activityVerbPrepared(String target) {
    return 'Prepared $target';
  }

  @override
  String activityVerbProcessed(String target) {
    return 'Processed $target';
  }

  @override
  String activityVerbPublished(String target) {
    return 'Published $target';
  }

  @override
  String activityVerbRefined(String target) {
    return 'Refined $target';
  }

  @override
  String activityVerbRefreshed(String target) {
    return 'Refreshed $target';
  }

  @override
  String activityVerbRegistered(String target) {
    return 'Registered $target';
  }

  @override
  String activityVerbRenamed(String target) {
    return 'Renamed $target';
  }

  @override
  String activityVerbReordered(String target) {
    return 'Reordered $target';
  }

  @override
  String activityVerbResponded(String target) {
    return 'Responded to $target';
  }

  @override
  String activityVerbRestored(String target) {
    return 'Restored $target';
  }

  @override
  String activityVerbResumed(String target) {
    return 'Resumed $target';
  }

  @override
  String activityVerbRetried(String target) {
    return 'Retried $target';
  }

  @override
  String activityVerbReverted(String target) {
    return 'Reverted $target';
  }

  @override
  String activityVerbReviewed(String target) {
    return 'Reviewed $target';
  }

  @override
  String activityVerbRan(String target) {
    return 'Ran $target';
  }

  @override
  String activityVerbSelected(String target) {
    return 'Selected $target';
  }

  @override
  String activityVerbSent(String target) {
    return 'Sent $target';
  }

  @override
  String activityVerbStaged(String target) {
    return 'Staged $target';
  }

  @override
  String activityVerbSteered(String target) {
    return 'Steered $target';
  }

  @override
  String activityVerbSubmitted(String target) {
    return 'Submitted $target';
  }

  @override
  String activityVerbSynced(String target) {
    return 'Synced $target';
  }

  @override
  String activityVerbToggled(String target) {
    return 'Toggled $target';
  }

  @override
  String activityVerbUninstalled(String target) {
    return 'Uninstalled $target';
  }

  @override
  String activityVerbUnstaged(String target) {
    return 'Unstaged $target';
  }

  @override
  String get activityTargetActionPolicy => 'action policy';

  @override
  String get activityTargetGoalRun => 'goal run';

  @override
  String get activityTargetRunLog => 'run log';

  @override
  String get activityTargetWorkingMemory => 'working memory';

  @override
  String get activityTargetRoutingPolicy => 'routing policy';

  @override
  String get activityTargetAutonomy => 'autonomy';

  @override
  String get activityTargetCalendar => 'calendar';

  @override
  String get activityTargetChecker => 'checker';

  @override
  String get activityTargetEditor => 'editor';

  @override
  String get activityTargetConfirmation => 'confirmation';

  @override
  String get activityTargetTunnel => 'tunnel';

  @override
  String get activityTargetConversation => 'conversation';

  @override
  String get activityTargetCredentials => 'credentials';

  @override
  String get activityTargetDictation => 'dictation';

  @override
  String get activityTargetAgentRun => 'agent run';

  @override
  String get activityTargetEvalSuite => 'eval suite';

  @override
  String get activityTargetWorker => 'worker';

  @override
  String get activityTargetWorktree => 'worktree';

  @override
  String get activityTargetMcpServer => 'MCP server';

  @override
  String get activityTargetMemoryAccessGrant => 'memory access grant';

  @override
  String get activityTargetMemoryDomain => 'memory domain';

  @override
  String get activityTargetMemoryFact => 'memory fact';

  @override
  String get activityTargetMemoryPolicy => 'memory policy';

  @override
  String get activityTargetFeed => 'feed';

  @override
  String get activityTargetNote => 'note';

  @override
  String get activityTargetPipelineRun => 'pipeline run';

  @override
  String get activityTargetPipelineTrigger => 'pipeline trigger';

  @override
  String get activityTargetPlan => 'plan';

  @override
  String get activityTargetPullRequest => 'pull request';

  @override
  String get activityTargetReview => 'review';

  @override
  String get activityTargetProcess => 'process';

  @override
  String get activityTargetProviderPolicy => 'provider policy';

  @override
  String get activityTargetReaction => 'reaction';

  @override
  String get activityTargetReviewSpace => 'review space';

  @override
  String get activityTargetReviewStudio => 'review studio';

  @override
  String get activityTargetServerData => 'server data';

  @override
  String get activityTargetSoundscape => 'soundscape';

  @override
  String get activityTargetSession => 'session';

  @override
  String get activityTargetTerminal => 'terminal';

  @override
  String get activityTargetTicketLink => 'ticket link';

  @override
  String get activityTargetTicketSync => 'ticket sync';

  @override
  String get activityTargetProfile => 'profile';

  @override
  String get activityTargetVoiceProfile => 'voice profile';

  @override
  String get activityTargetWeather => 'weather forecast';

  @override
  String get activityTargetWorkProduct => 'work product';

  @override
  String get activityChangedMemberRole => 'Changed a member\'s role';

  @override
  String get activityChangedMemberRepoAccess =>
      'Changed a member\'s repository access';

  @override
  String get activityRefreshedWeather => 'Refreshed the weather forecast';

  @override
  String get activitySetWeatherLocation => 'Set the weather location';

  @override
  String get activityClearedWeatherLocation => 'Cleared the weather location';

  @override
  String get activityMarkedAllArticlesRead => 'Marked all articles as read';

  @override
  String get activityMarkedArticleRead => 'Marked an article as read';

  @override
  String get activityUpdatedSavedArticle => 'Updated a saved article';

  @override
  String get activityTookOverSession => 'Took over the session';

  @override
  String get activityHandedBackSession => 'Handed back the session';

  @override
  String get activityCommittedAndPushed => 'Committed and pushed';

  @override
  String get activityBackedUpServer => 'Backed up the server data';

  @override
  String get activityRespondedToInvitation =>
      'Responded to the event invitation';

  @override
  String get activityDisconnectedCalendar => 'Disconnected the calendar';

  @override
  String get activityMarkedFileViewed => 'Marked a file as viewed';

  @override
  String get activityRespondedToApproval => 'Responded to an approval request';

  @override
  String get activityChangedTunnel => 'Changed the tunnel setting';

  @override
  String get activitySentMessageToAgent => 'Sent a message to the agent';

  @override
  String get activityOpenedReviewSpace => 'Opened the review space';

  @override
  String get activityOpenedStandingConversation =>
      'Opened the standing conversation';

  @override
  String get activityStartedRecording => 'Started the recording';

  @override
  String get activityStoppedRecording => 'Stopped the recording';

  @override
  String get activityToggledMcpServer => 'Toggled the MCP server';

  @override
  String get activitySavedApiKey => 'Saved an API key';

  @override
  String get activityRemovedProviderCredential =>
      'Removed a provider credential';

  @override
  String get activityUpdatedLinkedRepos => 'Updated the linked repositories';

  @override
  String get activityUnlinkedRepo => 'Unlinked a repository';

  @override
  String get activityUpdatedActionItem => 'Updated an action item';

  @override
  String get activityAdoptedFirstModelPick =>
      'Picked a model that became the workspace default';

  @override
  String adRulesCount(int count) {
    return '$count ad rules';
  }

  @override
  String get adapter => 'Adapter';

  @override
  String get adapters => 'Adapters';

  @override
  String get adaptersAutoDetected =>
      'Auto-detected agent runners available on this machine. Install any missing CLI tools to enable additional runners.';

  @override
  String get add => 'Add';

  @override
  String get addAComment => 'Add a comment';

  @override
  String get addAReaction => 'Add a reaction';

  @override
  String get addASuggestion => 'Add a suggestion';

  @override
  String get addEmoji => 'Add emoji';

  @override
  String get addFeed => 'Add feed';

  @override
  String get addressBarHint => 'Enter a URL';

  @override
  String get addFromFile => 'Add from file';

  @override
  String get addGif => 'Add GIF';

  @override
  String get addLocalCheckoutDescription =>
      'Add a local checkout to start targeting it from this workspace.';

  @override
  String get addRepository => 'Add repository';

  @override
  String addSelectedRepositories(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Add $count repositories',
      one: 'Add repository',
    );
    return '$_temp0';
  }

  @override
  String get addRepoBrowseIntro =>
      'Browse the folders on the machine running the server and select the git checkouts to register.';

  @override
  String get selectThisFolder => 'Select this folder';

  @override
  String get deselectThisFolder => 'Deselect this folder';

  @override
  String get goUp => 'Up';

  @override
  String get noSubfoldersHere => 'No subfolders here';

  @override
  String get notAGitRepository => 'This folder isn\'t a git repository.';

  @override
  String get addToken => 'Add token';

  @override
  String get addWorkspace => 'Add workspace';

  @override
  String get addWorkspaceEllipsis => 'Add workspace…';

  @override
  String get added => 'Added';

  @override
  String get addingEllipsis => 'Adding…';

  @override
  String get agent => 'Agent';

  @override
  String conversationCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count conversations',
      one: '1 conversation',
    );
    return '$_temp0';
  }

  @override
  String conversationChildrenRunning(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count working',
      one: '1 working',
    );
    return '$_temp0';
  }

  @override
  String get conversationShowChildren => 'Show child conversations';

  @override
  String get conversationHideChildren => 'Hide child conversations';

  @override
  String conversationTreeMenu(String title) {
    return 'Options for $title';
  }

  @override
  String childConversationOpenParent(String parent) {
    return 'Open $parent';
  }

  @override
  String get childConversationParent => 'Parent conversation';

  @override
  String get childConversationClose => 'Close';

  @override
  String get childConversationTask => 'Task';

  @override
  String get agentName => 'Agent name';

  @override
  String get agents => 'Agents';

  @override
  String get usersMentionSection => 'People';

  @override
  String get ticketsMentionSection => 'Tickets';

  @override
  String get pullRequestsMentionSection => 'Pull requests';

  @override
  String get meetingsMentionSection => 'Meetings';

  @override
  String get entityRefTicketFallback => 'Ticket';

  @override
  String get entityRefPrFallback => 'Pull request';

  @override
  String get entityRefMeetingFallback => 'Meeting';

  @override
  String get aiReview => 'AI review';

  @override
  String get all => 'All';

  @override
  String get allCommits => 'All commits';

  @override
  String get allSources => 'All sources';

  @override
  String get allow => 'Allow';

  @override
  String get apiKeys => 'API keys';

  @override
  String get appFont => 'App font';

  @override
  String get appLogLevelDebugDescription =>
      'Adds detailed traces - for development.';

  @override
  String get appLogLevelDebugLabel => 'Debug';

  @override
  String get appLogLevelErrorDescription =>
      'Only unexpected errors and exceptions.';

  @override
  String get appLogLevelErrorLabel => 'Error';

  @override
  String get appLogLevelInfoDescription =>
      'Adds lifecycle and status messages.';

  @override
  String get appLogLevelInfoLabel => 'Info';

  @override
  String get appLogLevelNoneDescription => 'No console output at all.';

  @override
  String get appLogLevelNoneLabel => 'None';

  @override
  String get appLogLevelVerboseDescription =>
      'Everything. Extremely noisy - use for debugging only.';

  @override
  String get appLogLevelVerboseLabel => 'Verbose';

  @override
  String get appLogLevelWarningDescription =>
      'Adds warnings and recoverable issues.';

  @override
  String get appLogLevelWarningLabel => 'Warning';

  @override
  String get appearanceLanguage => 'Appearance & language';

  @override
  String get apply => 'Apply';

  @override
  String get approve => 'Approve';

  @override
  String get quickApprovePullRequest => 'Approve this pull request';

  @override
  String get githubBotAccount => 'Bot';

  @override
  String get agentApprovalRequired => 'Approval required';

  @override
  String agentApprovalsMoreWaiting(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count more waiting',
      one: '1 more waiting',
    );
    return '$_temp0';
  }

  @override
  String get approved => 'Approved';

  @override
  String get articleNoun => 'Article';

  @override
  String get articlesSubscribed => 'Articles across your subscribed feeds.';

  @override
  String get askAi => 'Ask AI';

  @override
  String get askAiReviewDescription => 'Ask AI to review this PR';

  @override
  String get assignees => 'Assignees';

  @override
  String get attachImage => 'Attach image';

  @override
  String get audioInput => 'Audio input';

  @override
  String get audioOutput => 'Audio output';

  @override
  String get authenticationToken => 'Authentication token';

  @override
  String get autoRecommended => 'Auto (recommended)';

  @override
  String get available => 'Available';

  @override
  String get back => 'Back';

  @override
  String get backLabel => 'Back';

  @override
  String get backend => 'Backend';

  @override
  String get blockAdsTrackers => 'Block ads, trackers & cookie banners';

  @override
  String get blocking => 'Blocking';

  @override
  String get bookmarkLabel => 'Bookmark';

  @override
  String get briefDescription => 'Brief description';

  @override
  String get bugLabel => 'Bug';

  @override
  String get bundledDefaultsNeverUpdated => 'Bundled defaults — never updated';

  @override
  String get cancel => 'Cancel';

  @override
  String get cancelEdit => 'Cancel edit';

  @override
  String get categoryNavigation => 'Navigation';

  @override
  String get change => 'Change';

  @override
  String get changesRequested => 'Changes requested';

  @override
  String get spacesMentionSection => 'Spaces';

  @override
  String get checkForUpdates => 'Check for updates';

  @override
  String get checking => 'Checking';

  @override
  String get checkingEllipsis => 'Checking…';

  @override
  String get chooseAppFont => 'Choose app font';

  @override
  String get chooseCodeFont => 'Choose code font';

  @override
  String get clear => 'Clear';

  @override
  String get clickToRetry => 'Click to retry';

  @override
  String get close => 'Close';

  @override
  String get closeEsc => 'Close (Esc)';

  @override
  String get closeReader => 'Close reader';

  @override
  String get closed => 'Closed';

  @override
  String get codeFont => 'Code font';

  @override
  String get codeFontLigatures => 'Code font ligatures';

  @override
  String get codeFontLigaturesDescription =>
      'Render programming ligatures (=>, !=, ->) as combined glyphs in code and diffs';

  @override
  String get markdownTabSize => 'Tab size';

  @override
  String get markdownTabSizeDescription =>
      'Spaces the Tab key indents by when writing Markdown';

  @override
  String get collapse => 'Collapse';

  @override
  String get commandPalette => 'Command palette';

  @override
  String get commandPaletteOrgMembers => 'Organization members';

  @override
  String get commandPaletteBrowseTeam => 'Browse team';

  @override
  String get commandPaletteBrowseTeamDesc => 'View all organization members';

  @override
  String get compactDone =>
      'Conversation compacted. Earlier history was folded into a summary.';

  @override
  String get compactNothing =>
      'Nothing to compact yet. The conversation is still short.';

  @override
  String get compactBusy =>
      'An agent is still working. Compact when the turn finishes.';

  @override
  String get compactUnavailable => 'Compaction is unavailable on this server.';

  @override
  String get commandsMentionSection => 'Commands';

  @override
  String get comment => 'Comment';

  @override
  String get commentOnThisFile => 'Comment on this file';

  @override
  String get commented => 'Commented';

  @override
  String get commits => 'Commits';

  @override
  String commitsShowingLatest(int loaded, int total) {
    return 'Showing latest $loaded of $total commits';
  }

  @override
  String get prCloneProgressCloningTitle => 'Cloning repository';

  @override
  String prCloneProgressCloningSubtitle(int fileCount) {
    return 'This PR changes $fileCount files, which exceeds GitHub\'s API limit. Cloning the repository locally…';
  }

  @override
  String get prCloneProgressCloningSubtitleNoCount =>
      'This PR exceeds GitHub\'s API file limit. Cloning the repository locally…';

  @override
  String get prCloneProgressFetchingTitle => 'Fetching PR refs';

  @override
  String get prCloneProgressFetchingSubtitle =>
      'Fetching the base branch and PR head ref…';

  @override
  String get prCloneProgressComputingTitle => 'Computing diff';

  @override
  String get prCloneProgressComputingSubtitle => 'Running git diff locally…';

  @override
  String get prCloneProgressErrorTitle => 'Failed to load diff';

  @override
  String get prCloneProgressErrorSubtitle =>
      'An error occurred while cloning or computing the diff. Please try refreshing.';

  @override
  String prCloneProgressElapsed(String elapsed) {
    return 'Still working… $elapsed elapsed';
  }

  @override
  String confidenceLabel(int percent) {
    return 'Confidence: $percent%';
  }

  @override
  String get configuredLabel => 'Configured.';

  @override
  String get confirmedBy => 'Confirmed by';

  @override
  String get consensus => 'Consensus';

  @override
  String get contentHint => 'What should be remembered';

  @override
  String get contentLabel => 'Content';

  @override
  String get contentMarkdown => 'Content (Markdown)';

  @override
  String get continueLabel => 'Continue';

  @override
  String get conversationMode => 'Mode';

  @override
  String cookieRulesCount(int count) {
    return '$count cookie rules';
  }

  @override
  String typeToConfirmPrompt(String value) {
    return 'Type $value to confirm.';
  }

  @override
  String get copied => 'Copied!';

  @override
  String get copy => 'Copy';

  @override
  String get copyAddress => 'Copy address';

  @override
  String get copyBaseBranchTooltip => 'Copy base branch name';

  @override
  String get copyHeadBranchTooltip => 'Copy head branch name';

  @override
  String couldNotListDevices(String error) {
    return 'Could not list devices: $error';
  }

  @override
  String get create => 'Create';

  @override
  String get createOrSelectWorkspace =>
      'Create or select a workspace before adding repositories.';

  @override
  String get createPullRequest => 'Create pull request';

  @override
  String get createdByMe => 'Created by me';

  @override
  String get currentParticipants => 'Current participants';

  @override
  String daysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days ago',
      one: '1 day ago',
    );
    return '$_temp0';
  }

  @override
  String get deactivate => 'Deactivate';

  @override
  String get delete => 'Delete';

  @override
  String get deleteSpace => 'Delete space';

  @override
  String deleteConfirmName(String name) {
    return 'Delete \"$name\"?';
  }

  @override
  String get deleteFact => 'Delete fact';

  @override
  String get deleteFeedBody =>
      'This removes the feed and all its cached articles. Bookmarked articles from this feed will also be removed.';

  @override
  String deleteFeedConfirm(String name) {
    return 'Delete \"$name\"?';
  }

  @override
  String get deletePolicy => 'Delete policy';

  @override
  String get deletePolicyConfirm =>
      'Delete this policy? This cannot be undone.';

  @override
  String deleteTopicConfirm(String topic) {
    return 'Delete \"$topic\"? This cannot be undone.';
  }

  @override
  String get deleteWorkspace => 'Delete workspace';

  @override
  String get deny => 'Deny';

  @override
  String get detailsLabel => 'Details';

  @override
  String get descriptionLabel => 'Description';

  @override
  String detectedBackend(String label) {
    return 'Detected: $label';
  }

  @override
  String get detectedRunners => 'Detected runners';

  @override
  String get detectingInputDevices => 'Detecting input devices…';

  @override
  String detectionFailed(String error) {
    return 'Detection failed: $error';
  }

  @override
  String get disabled => 'Disabled';

  @override
  String get discover => 'Discover';

  @override
  String get dismissed => 'Dismissed';

  @override
  String get domainHint => 'e.g. api-performance';

  @override
  String get domainLabel => 'Domain';

  @override
  String get download => 'Download';

  @override
  String get downloadingLabel => 'Downloading';

  @override
  String downloadingModel(int pct) {
    return 'Downloading model… $pct%';
  }

  @override
  String get draft => 'Draft';

  @override
  String get draftLabel => 'Draft';

  @override
  String get edit => 'Edit';

  @override
  String get edited => 'edited';

  @override
  String get editMessage => 'Edit message';

  @override
  String get revertToThere => 'Revert to there';

  @override
  String get sendAsNewMessage => 'Send as a new message';

  @override
  String get editMessageChoiceBody =>
      'Revert hides the messages after this one and rolls the agent\'s files back. You can undo that. Sending as a new message leaves the conversation as it is.';

  @override
  String get deleteMessage => 'Delete message';

  @override
  String get deleteMessageConfirm =>
      'Delete this message? This can\'t be undone.';

  @override
  String get messageDeleted => 'Message deleted';

  @override
  String get searchInConversation => 'Search in conversation';

  @override
  String get searchMessagesHint => 'Search messages…';

  @override
  String get noMessagesFound => 'No messages found';

  @override
  String get editFact => 'Edit fact';

  @override
  String get editPolicy => 'Edit policy';

  @override
  String get editSuggestedCodeHint => 'Edit suggested code…';

  @override
  String get editSuggestion => 'Edit suggestion';

  @override
  String get egArchitect => 'e.g. architect';

  @override
  String get egControlCenter => 'e.g. control-center';

  @override
  String get egPlatform => 'e.g. Platform';

  @override
  String get egSamuelAlev => 'e.g. SamuelAlev';

  @override
  String get egTheVerge => 'e.g. The Verge';

  @override
  String embeddingInstallFailed(String error) {
    return 'Install failed: $error';
  }

  @override
  String get embeddingInstalled =>
      'Local embedding model installed. Hybrid search is enabled.';

  @override
  String get embeddingModel => 'Embedding model (ONNX)';

  @override
  String get embeddingNotInstalled =>
      'Not installed. Search falls back to keyword-only until enabled.';

  @override
  String get embeddingRedownloadBody =>
      'The existing model files will be deleted and downloaded again. Semantic search will be unavailable until the download completes.';

  @override
  String get embeddingRemoveBody =>
      'Semantic search will be disabled until you reinstall it. You can install it again at any time.';

  @override
  String get speakerDiarization => 'Speaker diarization';

  @override
  String get diarizationModel => 'Diarization model';

  @override
  String get diarizationInstalled =>
      'Installed — names individual speakers in meeting transcripts';

  @override
  String get diarizationNotInstalled =>
      'Not installed — meeting speakers won\'t be separated';

  @override
  String diarizationInstallFailed(String error) {
    return 'Install failed: $error';
  }

  @override
  String get redownloadDiarizationModel => 'Re-download diarization model';

  @override
  String get diarizationRedownloadBody =>
      'This removes the current diarization models and downloads them again.';

  @override
  String get removeDiarizationModel => 'Remove diarization model';

  @override
  String get diarizationRemoveBody =>
      'This deletes the on-device diarization models. Meeting transcripts already produced are unaffected.';

  @override
  String get enableNotifications => 'Enable notifications';

  @override
  String get enableSandboxing => 'Enable sandboxing';

  @override
  String get enabled => 'Enabled';

  @override
  String errorWithDetail(String error) {
    return 'Error: $error';
  }

  @override
  String get expand => 'Expand';

  @override
  String extractingModel(int pct) {
    return 'Extracting model… $pct%';
  }

  @override
  String get fact => 'Fact';

  @override
  String factCount(int count) {
    return '$count fact';
  }

  @override
  String factCountPlural(int count) {
    return '$count facts';
  }

  @override
  String get facts => 'Facts';

  @override
  String factsPoliciesCount(int factCount, int policyCount) {
    return '$factCount facts · $policyCount policies';
  }

  @override
  String get failed => 'Failed';

  @override
  String get failedToLoad => 'Failed to load';

  @override
  String failedToLoadFeeds(String error) {
    return 'Failed to load feeds: $error';
  }

  @override
  String get failedToLoadGifs => 'Failed to load GIFs';

  @override
  String failedToLoadLogs(String error) {
    return 'Failed to load logs: $error';
  }

  @override
  String get failedToLoadRepos => 'Failed to load repositories';

  @override
  String get failedToLoadWorkspaces => 'Failed to load workspaces';

  @override
  String failedToStartAiReview(String error) {
    return 'Failed to start AI review: $error';
  }

  @override
  String get failedToStartMicTest => 'Failed to start mic test.';

  @override
  String failedToSubmitReview(String error) {
    return 'Failed to submit review: $error';
  }

  @override
  String failedToUpload(String name, String error) {
    return 'Failed to upload $name: $error';
  }

  @override
  String failedWithError(String error) {
    return 'Failed: $error';
  }

  @override
  String get failure => 'Failure';

  @override
  String get feedAlreadyExists => 'A feed with this URL already exists.';

  @override
  String get feedUrlExample => 'e.g. https://example.com/feed.xml';

  @override
  String get feedUrlLabel => 'Feed URL';

  @override
  String feedsCount(int count) {
    return 'Feeds ($count)';
  }

  @override
  String get filesChanged => 'Files changed';

  @override
  String filesCount(int count) {
    return '$count file(s)';
  }

  @override
  String get filesMentionSection => 'Files';

  @override
  String get filterFilesHint => 'Filter files…';

  @override
  String get filterLists => 'Filter lists';

  @override
  String get filterSkillsPlaceholder => 'Filter skills…';

  @override
  String get finish => 'Finish';

  @override
  String get fix => 'Fix';

  @override
  String get forward => 'Forward';

  @override
  String get general => 'General';

  @override
  String get githubLink => 'GitHub link';

  @override
  String get claudeStatusFetchFailed => 'Couldn\'t reach status.claude.com';

  @override
  String get claudeStatusOpenInBrowser => 'Open status.claude.com';

  @override
  String get githubStatusFetchFailed => 'Couldn\'t reach githubstatus.com';

  @override
  String get githubDegradedTitle => 'GitHub is reporting problems';

  @override
  String githubDegradedStatusLine(String status) {
    return 'GitHub status: $status.';
  }

  @override
  String githubDegradedBody(String status) {
    return 'GitHub status: $status. Pull request data may be stale or incomplete until it recovers.';
  }

  @override
  String get githubStatusOpenInBrowser => 'Open githubstatus.com';

  @override
  String get githubStatusRefresh => 'Refresh';

  @override
  String githubStatusUpdated(String time) {
    return 'Updated $time';
  }

  @override
  String get kimiStatusFetchFailed => 'Couldn\'t reach status.moonshot.cn';

  @override
  String get kimiStatusOpenInBrowser => 'Open status.moonshot.cn';

  @override
  String get openaiStatusFetchFailed => 'Couldn\'t reach status.openai.com';

  @override
  String get openaiStatusOpenInBrowser => 'Open status.openai.com';

  @override
  String get serviceStatusMaintenance => 'Maintenance';

  @override
  String get serviceStatusMajorIssues => 'Major issues';

  @override
  String get serviceStatusMinorIssues => 'Minor issues';

  @override
  String get serviceStatusOperational => 'Operational';

  @override
  String get serviceStatusOutage => 'Outage';

  @override
  String serviceStatusOverflowCount(int count) {
    return '$count+';
  }

  @override
  String get serviceStatusTitle => 'Service status';

  @override
  String get serviceStatusUnknown => 'Unknown';

  @override
  String lastChecked(String time) {
    return 'Checked $time';
  }

  @override
  String get lastCheckedRecently => 'Checked recently';

  @override
  String get giveYourWorkAHome => 'Give your work a home.';

  @override
  String get goBack => 'Go back';

  @override
  String get goForward => 'Go forward';

  @override
  String get googleFonts => 'Google fonts';

  @override
  String get high => 'High';

  @override
  String hoursAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hours ago',
      one: '1 hour ago',
    );
    return '$_temp0';
  }

  @override
  String get sidebarAgeNow => 'now';

  @override
  String sidebarAgeMinutes(int count) {
    return '${count}m';
  }

  @override
  String sidebarAgeHours(int count) {
    return '${count}h';
  }

  @override
  String sidebarAgeDays(int count) {
    return '${count}d';
  }

  @override
  String sidebarAgeMonths(int count) {
    return '${count}mo';
  }

  @override
  String sidebarAgeYears(int count) {
    return '${count}y';
  }

  @override
  String get images => 'Images';

  @override
  String get inactive => 'Inactive';

  @override
  String get install => 'Install';

  @override
  String installedVersion(String version) {
    return 'Installed $version';
  }

  @override
  String get invite => 'Invite';

  @override
  String get isolateAgentExecution => 'Isolate agent execution.';

  @override
  String get justNow => 'Just now';

  @override
  String get keepSandboxing => 'Keep sandboxing';

  @override
  String get keybindingAddRepository => 'Add repository';

  @override
  String get keybindingCommandPalette => 'Command palette';

  @override
  String get keybindingFocusSearch => 'Focus search';

  @override
  String get keybindingNewWorkspace => 'New workspace';

  @override
  String get keybindingNextArticle => 'Next article';

  @override
  String get keybindingNextSpace => 'Next space';

  @override
  String get keybindingNextWorkspace => 'Next workspace';

  @override
  String get keybindingOpenArticle => 'Open article';

  @override
  String get keybindingOpenPr => 'Open PR';

  @override
  String get keybindingOpenSettings => 'Open settings';

  @override
  String get keybindingOpenWorkspace => 'Open workspace';

  @override
  String get keybindingPreviousArticle => 'Previous article';

  @override
  String get keybindingPreviousSpace => 'Previous space';

  @override
  String get keybindingPreviousWorkspace => 'Previous workspace';

  @override
  String get keybindingRefresh => 'Refresh';

  @override
  String get keybindingSendMessage => 'Send message';

  @override
  String get keybindingToggleBookmark => 'Toggle bookmark';

  @override
  String get keybindingToggleTheme => 'Toggle theme';

  @override
  String get keybindingToggleWorkspaceSwitcher => 'Toggle workspace switcher';

  @override
  String get keybindingWorkspace1 => 'Workspace 1';

  @override
  String get keybindingWorkspace2 => 'Workspace 2';

  @override
  String get keybindingWorkspace3 => 'Workspace 3';

  @override
  String get keybindingWorkspace4 => 'Workspace 4';

  @override
  String get keybindingWorkspace5 => 'Workspace 5';

  @override
  String get keybindingWorkspace6 => 'Workspace 6';

  @override
  String get keybindingWorkspace7 => 'Workspace 7';

  @override
  String get keybindingWorkspace8 => 'Workspace 8';

  @override
  String get keybindingWorkspace9 => 'Workspace 9';

  @override
  String get killRunning => 'Kill running';

  @override
  String get languageSystem => 'System';

  @override
  String get leaveACommentEllipsis => 'Leave a comment…';

  @override
  String get legendLabel => 'Legend';

  @override
  String get lessLabel => 'Less';

  @override
  String get letsPluginTools => 'Let\'s plug in your tools.';

  @override
  String get level => 'Level';

  @override
  String get loadingModels => 'Loading models…';

  @override
  String get logLevel => 'Log level';

  @override
  String get logs => 'Logs';

  @override
  String get low => 'Low';

  @override
  String get maintenance => 'Maintenance';

  @override
  String get manageParticipants => 'Manage participants';

  @override
  String get manageWorkspaces => 'Manage workspaces';

  @override
  String get reorderWorkspace => 'Reorder workspace';

  @override
  String get matchOsAppearance =>
      'Match your OS appearance or pick a fixed mode.';

  @override
  String get mcpNotAvailableOnServer =>
      'MCP server control is not available on the connected server.';

  @override
  String get modelManagedOnServer =>
      'This model runs on the server host and is managed there.';

  @override
  String get mcpServer => 'MCP server';

  @override
  String get medium => 'Medium';

  @override
  String get memoryDataHint =>
      'Facts and policies will appear here as agents work.';

  @override
  String get merge => 'Merge';

  @override
  String get merged => 'Merged';

  @override
  String get messagePlaceholder => 'Message… (@ to mention, / for commands)';

  @override
  String get runSettingsDialogTitle => 'Model and effort';

  @override
  String get runSettingsSearchHint => 'Search models';

  @override
  String get runSettingsUseDefault => 'Use workspace default';

  @override
  String get runSettingsNoDefault => 'No workspace default is set';

  @override
  String get runSettingsNoModels =>
      'No models are available. Connect a provider in Settings.';

  @override
  String get runSettingsEffort => 'Effort';

  @override
  String runSettingsEffortSemantics(String model) {
    return 'Effort for $model';
  }

  @override
  String runSettingsModelRowSemantics(String model, String lane) {
    return '$model, $lane';
  }

  @override
  String get runSettingsChoose => 'Choose a model';

  @override
  String get composerProviderSignInChip => 'Sign in to a provider';

  @override
  String get composerProviderMissingChip => 'No model available';

  @override
  String get composerProviderNoticeOwner =>
      'No model can run in this workspace yet. Sign in to a model provider to chat with an agent.';

  @override
  String get composerProviderNoticeMember =>
      'No model can run in this workspace yet. Ask the server owner to sign in to a model provider so you can chat with an agent.';

  @override
  String get composerProviderNoticeAction => 'Open providers';

  @override
  String get composerProviderSendBlocked =>
      'No model can run in this workspace';

  @override
  String get composerModelsUnknownNotice =>
      'The list of models this workspace can run could not be read. You can still send a message.';

  @override
  String get composerProviderCheckAgain => 'Check again';

  @override
  String get runSettingsModelsUnreadable =>
      'The model providers could not be read just now, so no model can be listed. Try again.';

  @override
  String runSettingsLanesUnread(String lanes) {
    return 'Could not read the models of $lanes.';
  }

  @override
  String runSettingsChipSemantics(String model) {
    return 'Model: $model. Change model and effort';
  }

  @override
  String runSettingsChipSemanticsEffort(String model, String effort) {
    return 'Model: $model, effort: $effort. Change model and effort';
  }

  @override
  String runSettingsDefaultTooltip(String label) {
    return '$label (workspace default)';
  }

  @override
  String get refusalConversationArchived =>
      'This conversation is archived. Unarchive it to start its agent again.';

  @override
  String get refusalSpaceArchived =>
      'This space is archived. Restore it to start its agents again.';

  @override
  String get runSettingsBecameWorkspaceDefault =>
      'This model is now the workspace default. Change it in Settings → Workspace → Models.';

  @override
  String get childStateHeld => 'Held';

  @override
  String get childStateWaiting => 'Waiting';

  @override
  String get runSettingsMissing =>
      'No model is set. Choose one for this conversation, or set a workspace default in Settings → Workspace → Models.';

  @override
  String get refusalAgentDepthExceeded =>
      'A child conversation this deep cannot start another.';

  @override
  String get refusalAgentRosterFull =>
      'This conversation has as many child conversations as it can hold. Close one first.';

  @override
  String get refusalAgentMessageTooLong =>
      'That message is too long to send to an agent.';

  @override
  String get refusalAgentRateLimited =>
      'Too many messages to that agent at once. Wait a moment and try again.';

  @override
  String get refusalAgentReplyCycle =>
      'Those agents are already waiting on each other.';

  @override
  String get refusalAgentBadReply =>
      'That answer does not match an open question.';

  @override
  String get refusalAgentQuestionAnswered =>
      'That question already has its answer.';

  @override
  String get refusalAgentTitleTaken =>
      'Another child conversation here already has that title.';

  @override
  String get refusalAgentTitleInvalid =>
      'A child conversation\'s title must be 1 to 80 characters and cannot be parent, all or you.';

  @override
  String get refusalAgentUnknownTitle =>
      'No child conversation here has that title.';

  @override
  String get refusalAgentChildClosed =>
      'That child conversation is closed and takes no more messages.';

  @override
  String get refusalConversationNotChild =>
      'Only a child conversation can be stopped or closed this way.';

  @override
  String get refusalConversationChildMode =>
      'A child conversation\'s mode cannot be changed.';

  @override
  String get refusalConversationChildTarget =>
      'A child conversation cannot be used here. Pick the conversation it belongs to.';

  @override
  String get refusalConversationChildArchive =>
      'A child conversation is archived with the conversation it belongs to. Close it instead.';

  @override
  String get refusalPlanAlreadyDecided =>
      'This plan was already approved, rejected or replaced.';

  @override
  String get refusalPipelineRunNotYours =>
      'Only the person this run acts for can change it.';

  @override
  String refusalPipelineCapInvalid(String ceiling) {
    return 'The new cap must be above the current cap and what was spent, and at most $ceiling.';
  }

  @override
  String get refusalPipelineCapChanged =>
      'Someone raised the cap first. Check the new cap and try again.';

  @override
  String get refusalWorkspaceSettingReserved =>
      'The server keeps this setting; it cannot be changed here.';

  @override
  String get refusalAgentTurnCeiling =>
      'This conversation and its child conversations have sent as many messages as one turn allows. Try again after the main conversation\'s next turn starts.';

  @override
  String get refusalAgentBusBusy =>
      'This conversation and its child conversations are busy. Try again in a moment.';

  @override
  String get refusalRunSettingsUnavailable =>
      'This workspace cannot run that model anymore. Choose another model and try again.';

  @override
  String get refusalRunSettingsDefaultUnavailable =>
      'The workspace default model cannot run on this server. Choose a model for this conversation, or change the default in Settings → Workspace → Models.';

  @override
  String get refusalModelOverrideInvalid =>
      'That model is not one this server knows. Choose a model from the list.';

  @override
  String get refusalWorkspaceBudgetInvalid =>
      'That budget is not valid. Check the monthly limit and the warning threshold.';

  @override
  String get refusalGoalCheckerUnavailable =>
      'This workspace cannot run that checker model. Choose another checker.';

  @override
  String get refusalConversationChildFork =>
      'A child conversation cannot be forked. Fork its main conversation instead.';

  @override
  String get refusalApprovalAuthorityRequired =>
      'Only the person this agent works for, or a workspace admin, can answer this request.';

  @override
  String get refusalPersonAnswersEveryTime =>
      'This kind of action always asks. A rule cannot allow it.';

  @override
  String raiseCapAtMaximum(String cap) {
    return '$cap is the highest cap a run can have.';
  }

  @override
  String get refusalTicketAlreadyStarted =>
      'This ticket was already started with AI.';

  @override
  String get refusalTicketClosed =>
      'A closed ticket cannot be started with AI.';

  @override
  String get refusalTicketSpaceMissing =>
      'This ticket has no space to start a conversation in.';

  @override
  String get navConversations => 'Spaces';

  @override
  String get microphonePermissionDenied => 'Microphone permission denied.';

  @override
  String minutesAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minutes ago',
      one: '1 minute ago',
    );
    return '$_temp0';
  }

  @override
  String get modelLabel => 'Model';

  @override
  String get modified => 'Modified';

  @override
  String monthsAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count months ago',
      one: '1 month ago',
    );
    return '$_temp0';
  }

  @override
  String get moreLabel => 'More';

  @override
  String get mozillaUserAgent => 'Mozilla/5.0 …';

  @override
  String get name => 'Name';

  @override
  String get nameAndUrlRequired => 'Name and URL required';

  @override
  String get nameLabel => 'Name';

  @override
  String nativeSandboxAvailable(String platform) {
    return 'Native sandbox is available on $platform.';
  }

  @override
  String get nativeSandboxNeedsInstall =>
      'Native sandbox installation required';

  @override
  String get navObservability => 'Observability';

  @override
  String get navSettings => 'Settings';

  @override
  String get exitSettings => 'Exit settings';

  @override
  String networkBlockCount(int count) {
    return '$count network blocks';
  }

  @override
  String get neutral => 'Neutral';

  @override
  String get newCommitsPushed =>
      'New commits were pushed — click to reload the diff';

  @override
  String get newsfeed => 'Newsfeed';

  @override
  String get newsfeedLabel => 'Newsfeed';

  @override
  String get newsfeedSettingsDescription =>
      'Manage your subscribed feeds and reader preferences.';

  @override
  String get newsfeedSettingsTitle => 'Newsfeed settings';

  @override
  String get nextMatch => 'Next match (↵)';

  @override
  String get noActiveWorkspace => 'No active workspace or repo selected.';

  @override
  String get noActiveWorkspaceCreate => 'No active workspace';

  @override
  String get noActiveWorkspaceGithub =>
      'No active workspace with a GitHub repo.';

  @override
  String get noArticlesYet => 'No articles yet';

  @override
  String get noArticlesYetBody => 'Articles from your feeds will appear here.';

  @override
  String get noExecutionLogsYet => 'No execution logs yet';

  @override
  String get noFacts => 'No facts yet';

  @override
  String get noFeedsYet => 'No feeds yet';

  @override
  String get noFileAnchor => 'No file anchor — cannot post inline comment.';

  @override
  String get noFileChangesInScope => 'No file changes in this scope';

  @override
  String get noGifsFound => 'No GIFs found';

  @override
  String get noInputDevicesDetected =>
      'No input devices detected — using system default.';

  @override
  String get noMatchingFiles => 'No matching files';

  @override
  String get noMatchingGoogleFonts => 'No matching Google Fonts.';

  @override
  String get noMemoryData => 'No memory data yet';

  @override
  String get noMessagesYet => 'No messages yet';

  @override
  String get noOpenPullRequests => 'No open pull requests';

  @override
  String get noPolicies => 'No policies yet';

  @override
  String get noReposInWorkspaceYet => 'No repositories in this workspace yet';

  @override
  String get noRunnersDetected =>
      'No runners detected yet. Refresh to scan again.';

  @override
  String get noSavedArticles => 'No saved articles';

  @override
  String get noSavedArticlesBody => 'Articles you save will appear here.';

  @override
  String get noSystemFonts => 'No system fonts detected.';

  @override
  String get noWorkingMemory => 'No working memory notes yet.';

  @override
  String get notAvailable => 'Not available';

  @override
  String get notConfiguredLabel => 'Not configured.';

  @override
  String get notFoundLabel => 'Not found';

  @override
  String get notes => 'Notes';

  @override
  String get notificationAgentFinished => 'Agent finished';

  @override
  String get notificationPrMentioned => 'Mentioned in pull request';

  @override
  String get notificationNewMessages => 'New messages';

  @override
  String get notificationPrMerged => 'PR merged';

  @override
  String get notificationPrPublished => 'PR published';

  @override
  String get notificationReviewRequested => 'Review requested';

  @override
  String get notifications => 'Notifications';

  @override
  String get notifyAgentRunCompleted => 'Notify when an agent completes a run.';

  @override
  String get notifyPrMentioned =>
      'Notify when you\'re mentioned in a pull request.';

  @override
  String get notifyNewMessages => 'Notify when you\'re mentioned in a space.';

  @override
  String get notifyPrMerged => 'Notify when a pull request is merged.';

  @override
  String get notifyPrPublished =>
      'Notify when an agent publishes a pull request.';

  @override
  String get notifyReviewRequested =>
      'Notify when your review is requested on a pull request.';

  @override
  String get notificationReviewStale => 'Review out of date';

  @override
  String get notifyReviewStale =>
      'When new commits land on a pull request you already reviewed';

  @override
  String get notificationPrMergeReadiness => 'Ready to merge';

  @override
  String get notifyPrMergeReadiness =>
      'Notify when a pull request you authored becomes mergeable, or stops being.';

  @override
  String get notificationPrReviewDecision => 'Review decisions';

  @override
  String get notifyPrReviewDecision =>
      'Notify when a reviewer approves, requests changes or has an approval dismissed.';

  @override
  String get notificationPrChecksStatus => 'Checks';

  @override
  String get notifyPrChecksStatus =>
      'Notify when CI fails on a pull request you authored, and when it recovers.';

  @override
  String get notificationPrThreadActivity => 'Review threads';

  @override
  String get notifyPrThreadActivity =>
      'Notify when someone replies in or resolves a thread you\'re in.';

  @override
  String get notificationPrReminder => 'Pull request reminders';

  @override
  String get notifyPrReminder =>
      'Notify when a reminder you set on a pull request comes due.';

  @override
  String notificationPrReminderDue(String repo, int number) {
    return 'Reminder: $repo#$number';
  }

  @override
  String get notificationPrReadyToMerge => 'Ready to merge';

  @override
  String notificationPrReadyToMergeBody(String prTitle) {
    return '$prTitle has everything it needs.';
  }

  @override
  String get notificationPrMergeBlocked => 'No longer mergeable';

  @override
  String notificationPrMergeBlockedBodyConflicts(String prTitle) {
    return '$prTitle conflicts with the base branch.';
  }

  @override
  String notificationPrMergeBlockedBodyBehind(String prTitle) {
    return '$prTitle is behind the base branch.';
  }

  @override
  String notificationPrMergeBlockedBodyReviews(String prTitle) {
    return '$prTitle is waiting on a required review.';
  }

  @override
  String notificationPrMergeBlockedBodyChanges(String prTitle) {
    return 'A reviewer requested changes on $prTitle.';
  }

  @override
  String notificationPrMergeBlockedBodyChecks(String prTitle) {
    return 'Checks are failing on $prTitle.';
  }

  @override
  String notificationPrMergeBlockedBodyOther(String prTitle) {
    return '$prTitle can no longer be merged.';
  }

  @override
  String get notificationPrApproved => 'Pull request approved';

  @override
  String notificationPrApprovedBodyBy(String login, String prTitle) {
    return '$login approved $prTitle';
  }

  @override
  String notificationPrApprovedBody(String prTitle) {
    return '$prTitle was approved';
  }

  @override
  String notificationPrReviewersRemaining(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count reviewers still to respond',
      one: '1 reviewer still to respond',
      zero: 'no reviewers left',
    );
    return '$_temp0';
  }

  @override
  String get notificationPrChangesRequested => 'Changes requested';

  @override
  String notificationPrChangesRequestedBodyBy(String login, String prTitle) {
    return '$login requested changes on $prTitle';
  }

  @override
  String notificationPrChangesRequestedBody(String prTitle) {
    return 'Changes were requested on $prTitle';
  }

  @override
  String get notificationPrReviewDismissed => 'Approval dismissed';

  @override
  String notificationPrReviewDismissedBody(String prTitle) {
    return '$prTitle needs review again.';
  }

  @override
  String get notificationPrChecksFailed => 'Checks failed';

  @override
  String notificationPrChecksFailedBody(String checkName, String prTitle) {
    return '$checkName failed on $prTitle';
  }

  @override
  String notificationPrChecksFailedBodyUnnamed(String prTitle) {
    return 'Checks are failing on $prTitle';
  }

  @override
  String get notificationPrChecksRecovered => 'Checks passing';

  @override
  String notificationPrChecksRecoveredBody(String prTitle) {
    return '$prTitle is green again.';
  }

  @override
  String notificationPrMentionedInCommentBody(String login, String location) {
    return '$login mentioned you in $location';
  }

  @override
  String get notificationPrThreadReplied => 'New reply';

  @override
  String notificationPrThreadRepliedBody(String login, String location) {
    return '$login replied in $location';
  }

  @override
  String get notificationPrThreadResolved => 'Thread resolved';

  @override
  String notificationPrThreadResolvedBody(String location) {
    return 'Your thread in $location was resolved.';
  }

  @override
  String notificationPrThreadResolvedBodyInPr(
    String location,
    String pullRequest,
  ) {
    return 'Your thread in $location on $pullRequest was resolved.';
  }

  @override
  String get notificationGroupAgents => 'Agents';

  @override
  String get notificationGroupPullRequests => 'Pull requests';

  @override
  String get notificationGroupMessages => 'Messages';

  @override
  String get notificationGroupTickets => 'Tickets';

  @override
  String get notificationGroupCalendar => 'Calendar';

  @override
  String get notificationGroupMachines => 'Machines';

  @override
  String get notificationSectionSound => 'Sound';

  @override
  String get notificationSectionSchedule => 'Schedule';

  @override
  String get notificationSectionEvents => 'Events';

  @override
  String get notificationsMutedRepos => 'Muted repositories';

  @override
  String notificationsMutedReposCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count repositories muted',
      one: '1 repository muted',
      zero: 'No repositories muted',
    );
    return '$_temp0';
  }

  @override
  String get notificationsMuteRepo => 'Mute this repository';

  @override
  String get onboardingLinuxDescription =>
      'Control Center can use Linux containers to isolate agent execution.';

  @override
  String get onboardingMacosDescription =>
      'Control Center uses native sandbox on macOS to isolate agent execution.';

  @override
  String get onboardingUnsupportedDescription =>
      'Sandbox is not available on this platform. Agent execution will be without isolation.';

  @override
  String get openArticlesInApp => 'Open articles in app';

  @override
  String get openInBrowser => 'Open in browser';

  @override
  String get openedInYourBrowser => 'Opened in your browser.';

  @override
  String get openLabel => 'Open';

  @override
  String get openOnGithub => 'Open on GitHub';

  @override
  String get openStatus => 'Open';

  @override
  String get otherLabel => 'Other';

  @override
  String get ownerOrganization => 'Owner / Organization';

  @override
  String get p0 => 'P0';

  @override
  String get p1 => 'P1';

  @override
  String get p2 => 'P2';

  @override
  String get p3 => 'P3';

  @override
  String get passed => 'Passed';

  @override
  String get pasteValueHere => 'Paste value here';

  @override
  String get policies => 'Policies';

  @override
  String get policiesHint =>
      'Policies will appear here once agents promote facts.';

  @override
  String get policy => 'Policy';

  @override
  String get popular => 'Popular';

  @override
  String get port => 'Port';

  @override
  String get postingEllipsis => 'Posting…';

  @override
  String get prCommits => 'Commits';

  @override
  String get prMergedBody => 'A pull request was merged';

  @override
  String get prMoreActions => 'More actions';

  @override
  String get prMenuOpenIn => 'Open in';

  @override
  String get prMenuCopyPrompt => 'As prompt';

  @override
  String get prMenuCopyNumber => 'Pull request number';

  @override
  String get prMenuCopyAppLink => 'App link';

  @override
  String get prMenuCopyTitleLink => 'Title as Markdown link';

  @override
  String get prMenuCopyBranch => 'Branch name';

  @override
  String get prMenuCopyCheckout => 'Checkout command';

  @override
  String prMenuCopyForgeUrl(String forge) {
    return '$forge URL';
  }

  @override
  String get prMenuRemindMe => 'Remind me';

  @override
  String prReminderFieldHint(String clock, String days, String weeks) {
    return 'Try: $clock, $days, $weeks…';
  }

  @override
  String get prReminderInAnHour => 'An hour from now';

  @override
  String get prReminderInThreeHours => 'In 3 hours';

  @override
  String get prReminderTomorrow => 'Tomorrow';

  @override
  String get prReminderNextWeek => 'Next week';

  @override
  String get prReminderNextMonth => 'A month from now';

  @override
  String prReminderAt(String time) {
    return 'Remind me $time';
  }

  @override
  String prReminderUnparsed(String clock, String days) {
    return 'Type a time like $clock or $days';
  }

  @override
  String get prReminderExampleClock => '4 pm';

  @override
  String get prReminderExampleDays => '2 days';

  @override
  String get prReminderExampleWeeks => 'in 5 weeks';

  @override
  String get prReminderInputRelativeMarkers => 'in';

  @override
  String get prReminderInputMinutes => 'm|min|mins|minute|minutes';

  @override
  String get prReminderInputHours => 'h|hr|hrs|hour|hours';

  @override
  String get prReminderInputDays => 'd|day|days';

  @override
  String get prReminderInputWeeks => 'w|wk|wks|week|weeks';

  @override
  String get prReminderInputMonths => 'mo|mos|month|months';

  @override
  String get prReminderInputOne => 'a|an|one';

  @override
  String get prReminderInputToday => 'today';

  @override
  String get prReminderInputTomorrow => 'tomorrow|tmrw|tmr';

  @override
  String get prReminderInputNextWeek => 'next week';

  @override
  String get prReminderInputWeekdayLeadIns => 'next|on';

  @override
  String get prReminderInputAt => 'at';

  @override
  String get prReminderInputClockMarkers => 'o\'clock';

  @override
  String get prReminderInputNoon => 'noon|midday';

  @override
  String get prReminderInputMidnight => 'midnight';

  @override
  String get prReminderInputMorning => 'morning|in the morning';

  @override
  String get prReminderInputAfternoon => 'afternoon|in the afternoon';

  @override
  String get prReminderInputEvening => 'evening|in the evening|tonight';

  @override
  String prReminderSetFor(String time) {
    return 'Reminder set for $time';
  }

  @override
  String get prReminderCancel => 'Cancel reminder';

  @override
  String get prReminderCancelled => 'Reminder cancelled';

  @override
  String prReminderFailed(String error) {
    return 'Couldn\'t save the reminder: $error';
  }

  @override
  String get prTitle => 'PR title';

  @override
  String get reviewCommentHint =>
      'Simply click approve, or if you\'re feeling spicy add a comment or reaction…';

  @override
  String get nothingToPreview => 'Nothing to preview';

  @override
  String get previousMatch => 'Previous match (⇧↵)';

  @override
  String get priorityReviewsDescription =>
      'Priority reviews and repository overview.';

  @override
  String get prsCreated => 'PRs created';

  @override
  String get prsMerged => 'PRs merged';

  @override
  String get publishToGithub => 'Publish to GitHub';

  @override
  String get published => 'Published';

  @override
  String get pullRequestApproved => 'Pull request approved';

  @override
  String get pullRequests => 'Pull requests';

  @override
  String get questionLabel => 'Question';

  @override
  String get queued => 'Queued';

  @override
  String get react => 'React';

  @override
  String get readerPreferences => 'Reader preferences';

  @override
  String get reasoningEffort => 'Reasoning effort';

  @override
  String get recommendLabel => 'Recommend';

  @override
  String recordingFromDevice(String device) {
    return 'Recording from $device.';
  }

  @override
  String get redownload => 'Redownload';

  @override
  String get redownloadEmbeddingModel => 'Redownload the embedding model?';

  @override
  String get redownloadVoiceModel => 'Redownload the voice model?';

  @override
  String get refinePlan => 'Refine plan';

  @override
  String get refresh => 'Refresh';

  @override
  String get refreshAll => 'Refresh all';

  @override
  String get refreshAllFeeds => 'Refresh all feeds';

  @override
  String get reject => 'Reject';

  @override
  String get rejected => 'Rejected';

  @override
  String get reload => 'Reload';

  @override
  String get remove => 'Remove';

  @override
  String get removeBookmark => 'Remove bookmark';

  @override
  String get removeEmbeddingModel => 'Remove the embedding model?';

  @override
  String get removeLogo => 'Remove logo';

  @override
  String get removeRepoFromWorkspace => 'Remove repository from workspace?';

  @override
  String get removeVoiceModel => 'Remove the voice model?';

  @override
  String get removed => 'Removed';

  @override
  String get renamed => 'Renamed';

  @override
  String get reopen => 'Reopen';

  @override
  String get resolve => 'Resolve';

  @override
  String get replyEllipsis => 'Reply…';

  @override
  String repoRemovedFromWorkspace(String name) {
    return '$name will be removed from this workspace. The local files on disk are not touched.';
  }

  @override
  String get repoNoAccessBadge => 'No access';

  @override
  String reposCount(int count) {
    return 'Repositories ($count)';
  }

  @override
  String get reposDescription => 'The local checkouts this workspace targets.';

  @override
  String get repositories => 'Repositories';

  @override
  String repositoriesAddFailed(int count, String error) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count repositories',
      one: '1 repository',
    );
    return 'Couldn\'t add $_temp0: $error';
  }

  @override
  String repositoriesAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count repositories added',
      one: 'Repository added',
    );
    return '$_temp0';
  }

  @override
  String get repositoriesSettings => 'Repositories settings';

  @override
  String get repositoryName => 'Repository name';

  @override
  String get requestChanges => 'Request changes';

  @override
  String get requested => 'Requested';

  @override
  String get requestedChanges => 'Requested changes';

  @override
  String get requirements => 'Requirements';

  @override
  String get reset => 'Reset';

  @override
  String get resolved => 'Resolved';

  @override
  String get enclosedTerminalTitle => 'Enclosed terminal';

  @override
  String get enclosedTerminalStart => 'Open the shell';

  @override
  String get enclosedTerminalStartHint =>
      'This shell runs inside this conversation’s disposable VM. It boots when you open it, not when the app starts.';

  @override
  String get terminalStreamReconnecting => 'stream interrupted — reconnecting…';

  @override
  String get terminalStreamError => 'stream error:';

  @override
  String get terminalShellExited => 'shell exited';

  @override
  String get restartShell => 'Restart shell';

  @override
  String get retry => 'Retry';

  @override
  String get review => 'Review';

  @override
  String get reviewedByMe => 'Reviewed by me';

  @override
  String get reviewers => 'Reviewers';

  @override
  String get roleLabel => 'Role';

  @override
  String get ruleHint => 'The policy rule (markdown supported)';

  @override
  String get ruleLabel => 'Rule';

  @override
  String get running => 'Running';

  @override
  String get runningLabel => 'running';

  @override
  String get runs => 'Runs';

  @override
  String get sandboxBackendNativeLabel => 'Native sandbox';

  @override
  String get sandboxBackendMicrovmLabel => 'Enclosed VM';

  @override
  String get sandboxBackendNoneLabel => 'No isolation';

  @override
  String get sandboxLinuxInstall =>
      'Native sandbox on Linux/WSL2 uses bubblewrap. Install with:\\n\\n  sudo apt-get install bubblewrap socat ripgrep   # Debian/Ubuntu\\n  sudo dnf install bubblewrap socat ripgrep       # Fedora/RHEL\\n  sudo pacman -S bubblewrap socat ripgrep         # Arch';

  @override
  String get sandboxMacosBuiltIn =>
      'Native sandbox is built in on macOS - uses Apple Seatbelt (`sandbox-exec`). No install required.';

  @override
  String get sandboxUnsupported =>
      'Native sandbox is not supported on this platform yet. Falls back to \"No isolation\".';

  @override
  String get sandboxingDisabledDescription =>
      'Agents run directly on the host with full env - not recommended.';

  @override
  String sandboxingEnabledDescription(String backend) {
    return 'All agent invocations route through $backend.';
  }

  @override
  String get save => 'Save';

  @override
  String get saveChanges => 'Save changes';

  @override
  String get adapterArguments => 'Extra arguments';

  @override
  String get adapterArgumentsHint => 'Additional CLI flags (e.g. --yolo)';

  @override
  String get addVariable => 'Add variable';

  @override
  String get environmentVariables => 'Environment variables';

  @override
  String get environmentVariablesDescription =>
      'Custom environment variables passed to this adapter (e.g. API keys). Stored in the keychain.';

  @override
  String get variableKey => 'Key';

  @override
  String get variableValue => 'Value';

  @override
  String get savingEllipsis => 'Saving…';

  @override
  String get scopeDiffToCommits =>
      'Scope diff to commits — Shift-click for range';

  @override
  String get noPrsMatchSearch => 'No matching pull requests';

  @override
  String get searchFactsHint => 'Search facts...';

  @override
  String get searchFonts => 'Search fonts…';

  @override
  String get searchGifs => 'Search GIFs';

  @override
  String get searchGifsHint => 'Search KLIPY';

  @override
  String get searchInDiffHint => 'Search in diff…';

  @override
  String get searchPlaceholder => 'Search…';

  @override
  String get searching => 'Searching…';

  @override
  String secondsAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count seconds ago',
      one: '1 second ago',
    );
    return '$_temp0';
  }

  @override
  String get selectConversation => 'Select a conversation';

  @override
  String get selectLabel => 'Select';

  @override
  String get semanticSearch => 'Semantic search';

  @override
  String get send => 'Send';

  @override
  String get sendFirstMessage => 'Send the first message';

  @override
  String get sendMessage => 'Send message';

  @override
  String setGithubLinkDescription(String name) {
    return 'Set the GitHub owner and repository name for $name. This is used to resolve PR and issue references like #123 in markdown content.';
  }

  @override
  String get setLabel => 'Set';

  @override
  String get settingsLabel => 'Settings';

  @override
  String get settingsLanguage => 'Language';

  @override
  String get settingsLanguageDescription => 'Choose the app language.';

  @override
  String get showNativeNotifications => 'Show system notifications for events.';

  @override
  String get signedIn => 'Signed in.';

  @override
  String signedInAs(String username) {
    return 'Signed in as $username.';
  }

  @override
  String get skillNameRequired => 'Skill name is required.';

  @override
  String skillSaved(String name) {
    return 'Skill \"$name\" saved.';
  }

  @override
  String get skillsSourcesTab => 'Sources';

  @override
  String get skillsGroupWorkspace => 'Workspace';

  @override
  String get skillsGroupRepositories => 'Repositories';

  @override
  String skillsRepoSkillReadOnly(String repo) {
    return 'This skill ships in $repo, so it changes there. Every run in this workspace can use it.';
  }

  @override
  String get skillSourcesDisclaimer =>
      'Skills install from GitHub repositories you add. Repository metadata is untrusted — the antivirus scan is the real safety signal.';

  @override
  String get skillSourcesEmpty => 'No skill repositories';

  @override
  String get skillSourcesEmptyHint =>
      'Add a GitHub repository to browse its skills.';

  @override
  String get skillSourceAdd => 'Add repository';

  @override
  String get skillSourceAddTitle => 'Add skill repository';

  @override
  String get skillSourceAddHint => 'https://github.com/owner/repo';

  @override
  String get skillSourceInvalidUrl =>
      'Enter a GitHub repository URL (https://github.com/owner/repo).';

  @override
  String skillSourceAdded(String repo) {
    return 'Repository $repo added.';
  }

  @override
  String skillSourceAlreadyAdded(String repo) {
    return 'Repository $repo is already added.';
  }

  @override
  String skillSourceRemoved(String repo) {
    return 'Repository $repo removed.';
  }

  @override
  String get skillSourceRemove => 'Remove';

  @override
  String skillSourceRemoveConfirmTitle(String repo) {
    return 'Remove $repo?';
  }

  @override
  String get skillSourceRemoveConfirmBody =>
      'Installed skills stay installed. Only the repository catalog is removed.';

  @override
  String get skillSourceNoSkills =>
      'No skills found in this repository (a skill is a directory containing a SKILL.md).';

  @override
  String get skillSourceRefresh => 'Refresh';

  @override
  String get skillSourceInstalledBadge => 'Installed';

  @override
  String get skillSourceUpdateBadge => 'Update available';

  @override
  String get skillSourceSlugTaken => 'Name in use';

  @override
  String skillSourceFilesCount(num count) {
    return '$count files';
  }

  @override
  String get skillSourceReadme => 'README';

  @override
  String get skillSourceNoReadme => 'This skill has no README.';

  @override
  String get skillSourceNoMatches => 'No skills match your filter.';

  @override
  String get skillUpdateAction => 'Update';

  @override
  String get skillUninstallAction => 'Uninstall';

  @override
  String skillUninstallConfirmTitle(String slug) {
    return 'Uninstall \"$slug\"?';
  }

  @override
  String skillUninstalled(String slug) {
    return 'Skill \"$slug\" uninstalled.';
  }

  @override
  String get skillFindingLine => 'line';

  @override
  String get skillInstallAnywayOverride =>
      'I understand the risk — install anyway';

  @override
  String skillInstalled(String slug) {
    return 'Skill \"$slug\" installed.';
  }

  @override
  String get skillPreviewCapabilities => 'Capabilities';

  @override
  String get skillPreviewFindings => 'Findings';

  @override
  String get skillPreviewGuardedActions => 'Guarded actions';

  @override
  String get skillPreviewLlmReviewed => 'LLM-reviewed';

  @override
  String get skillPreviewNoCapabilities => 'No capabilities declared.';

  @override
  String get skillPreviewNoFindings => 'No findings.';

  @override
  String get skillPreviewScanning => 'Scanning skill…';

  @override
  String get skillPreviewVerdictLabel => 'Scan verdict';

  @override
  String get skillPreviewVerdictPass => 'Passed';

  @override
  String get skillPreviewVerdictQuarantine => 'Quarantined';

  @override
  String get skillPreviewVerdictWarn => 'Warning';

  @override
  String get skillQuarantineWarning =>
      'This skill was quarantined by the scanner. Installing it runs code on your machine. Only continue if you trust the source and have reviewed the findings.';

  @override
  String get skillNotScanned => 'Not scanned';

  @override
  String get skillOriginGithub => 'GitHub';

  @override
  String get skillOriginManual => 'Manual';

  @override
  String get skillOriginRuntimeLocal => 'Runtime local';

  @override
  String get skillRulesStale => 'Scan outdated';

  @override
  String get skillSaveAnywayOverride => 'I understand the risk — save anyway';

  @override
  String get skillSaveBlockedBody =>
      'The content was blocked before anything was written.';

  @override
  String get skillSaveBlockedTitle => 'Save blocked by the scan gate';

  @override
  String get skillScanAction => 'Scan';

  @override
  String get skillScanAll => 'Scan all';

  @override
  String skillScanAllSummary(int pass, int warn, int quarantine) {
    return '$pass passed · $warn warnings · $quarantine quarantined';
  }

  @override
  String get skillStateDrifted => 'Modified since install';

  @override
  String get skillStateUnmanaged => 'Unmanaged';

  @override
  String get skillSeverityBlocked => 'Blocked';

  @override
  String get skillSeverityWarn => 'Warning';

  @override
  String get skillsInstalledTab => 'Installed';

  @override
  String get skills => 'Skills';

  @override
  String get skipAcceptRisk => 'Skip — I accept the risk';

  @override
  String get skipForNow => 'Skip for now';

  @override
  String get skipSandboxing => 'Skip sandboxing';

  @override
  String get skipSandboxingDialogContent =>
      'Are you sure you want to skip sandboxing? This allows agents to execute code on your system without isolation.';

  @override
  String get somethingWentWrong => 'Something went wrong';

  @override
  String sourceCount(int count) {
    return '$count source';
  }

  @override
  String sourceCountPlural(int count) {
    return '$count sources';
  }

  @override
  String get splitDiff => 'Split (side-by-side) diff';

  @override
  String get startLabel => 'Start';

  @override
  String get startOnAppLaunch => 'Start on app launch';

  @override
  String get statusLabel => 'Status';

  @override
  String get onboardingStepConnect => 'Connect';

  @override
  String get onboardingStepWorkspace => 'Workspace';

  @override
  String get onboardingStepSandbox => 'Sandbox';

  @override
  String get onboardingStepVoice => 'Voice';

  @override
  String get stop => 'Stop';

  @override
  String get stopped => 'Stopped';

  @override
  String get success => 'Success';

  @override
  String get successLabel => 'Success';

  @override
  String get suggestion => 'Suggestion';

  @override
  String get suggestLabel => 'Suggest';

  @override
  String get superseded => 'Superseded';

  @override
  String get systemDefault => 'System default';

  @override
  String get systemFonts => 'System fonts';

  @override
  String get systemPrompt => 'System prompt';

  @override
  String get talkToControlCenter => 'Talk to Control Center.';

  @override
  String get taskMentionSection => 'Task';

  @override
  String get testLabel => 'Test';

  @override
  String get theme => 'Theme';

  @override
  String get themeDark => 'Dark';

  @override
  String get themeLight => 'Light';

  @override
  String get themeSystem => 'System';

  @override
  String get thisCannotBeUndone => 'This cannot be undone.';

  @override
  String get ticketLabel => 'Ticket';

  @override
  String get titleLabel => 'Title';

  @override
  String get todayLabel => 'Today';

  @override
  String get topic => 'Topic';

  @override
  String get topicHint => 'e.g. Tech Stack, Design System';

  @override
  String get totalRuns => 'Total runs';

  @override
  String trackingParamsCount(int count) {
    return '$count tracking params';
  }

  @override
  String get typeCommandOrSearch => 'Type a command or search…';

  @override
  String get typography => 'Typography';

  @override
  String get unavailable => 'Unavailable';

  @override
  String get unifiedDiff => 'Unified diff';

  @override
  String get unknownAuthor => 'Unknown';

  @override
  String get updateLabel => 'Update';

  @override
  String get updateToken => 'Update token';

  @override
  String updatedDaysAgo(int count) {
    return 'Updated ${count}d ago';
  }

  @override
  String updatedHoursAgo(int count) {
    return 'Updated ${count}h ago';
  }

  @override
  String get updatedJustNow => 'Updated just now';

  @override
  String updatedMinutesAgo(int count) {
    return 'Updated ${count}min ago';
  }

  @override
  String get useSandbox => 'Use sandbox';

  @override
  String get userAgent => 'User-Agent';

  @override
  String get userAgentDescription =>
      'Leave empty to use the default app User-Agent. Some sites block non-browser User-Agents.';

  @override
  String get usingSystemDefaultMicrophone =>
      'Using the system default microphone.';

  @override
  String get viewLabel => 'View';

  @override
  String get viewLogs => 'View logs';

  @override
  String voiceInstallFailed(String error) {
    return 'Install failed: $error';
  }

  @override
  String get voiceModelNotInstalled =>
      'Not installed. Downloads ~200 MB once; runs fully on-device.';

  @override
  String get voiceModelNotInstalledLabel => 'Voice model not installed.';

  @override
  String get voiceRedownloadBody =>
      'The existing model files will be deleted and the ~200 MB archive downloaded again. Voice transcription will be unavailable until the download completes.';

  @override
  String get voiceRemoveBody =>
      'Voice transcription will be disabled until you reinstall it. You can install it again at any time.';

  @override
  String get voiceTranscription => 'Voice transcription';

  @override
  String get weakIsolationDescription =>
      'Weak isolation - namespace boundary only, no kernel boundary.';

  @override
  String get whenOffServerStaysStopped =>
      'When off, the server stays stopped until you start it.';

  @override
  String get speechModel => 'Speech model';

  @override
  String get speechModelHint =>
      'Used for meeting transcription and the composer mic.';

  @override
  String get voiceModelInstalled =>
      'Installed. Powers meeting transcription and the composer mic button.';

  @override
  String get meetingMicSilentWarning =>
      'Your mic may be muted — the others are talking but nothing is reaching your microphone.';

  @override
  String get meetingSummaryPrivacyNotice =>
      'Recording and transcription stay on this machine. The summary is written by an agent, so if it uses a cloud model your transcript and notes are sent to that provider.';

  @override
  String get meetingTemplates => 'Meeting note templates';

  @override
  String get meetingTemplatesHint =>
      'Shape the AI summary for a kind of meeting. The active template applies to new and re-run summaries.';

  @override
  String get meetingTemplateActive => 'Active template';

  @override
  String get meetingTemplateAdd => 'Add template';

  @override
  String get meetingTemplateNewTitle => 'New template';

  @override
  String get meetingTemplateEditTitle => 'Edit template';

  @override
  String get meetingTemplateNameLabel => 'Name';

  @override
  String get meetingTemplateNameHint => 'e.g. Sprint review';

  @override
  String get meetingTemplateInstructionsLabel => 'Instructions';

  @override
  String get meetingTemplateInstructionsHint =>
      'How should the AI structure and emphasize these notes?';

  @override
  String get agentAssistant => 'Assistant';

  @override
  String get workingMemory => 'Working memory';

  @override
  String get workspaceName => 'Workspace name';

  @override
  String get workspaceScopedSkills =>
      'Workspace-scoped skill files attached to agents.';

  @override
  String get workspaces => 'Workspaces';

  @override
  String get conversationWorkingMemoryHint =>
      'Notes, observations and plans the runs of this conversation keep between turns…';

  @override
  String get writeSkillContent => 'Write your skill content here (Markdown)…';

  @override
  String yearsAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count years ago',
      one: '1 year ago',
    );
    return '$_temp0';
  }

  @override
  String get yesterday => 'Yesterday';

  @override
  String get focusModeStart => 'Start focus session';

  @override
  String get focusModeConfigTitle => 'Start focus session';

  @override
  String get focusModeGoalLabel => 'Goal';

  @override
  String get focusModeGoalHint => 'What are you working on?';

  @override
  String get focusModeDurationLabel => 'Duration';

  @override
  String get focusModeBlockNotifications => 'Block notifications';

  @override
  String get focusModeStartButton => 'Start';

  @override
  String get focusModeFloat => 'Minimize to bar';

  @override
  String get dismiss => 'Dismiss';

  @override
  String get acceptAndResolve => 'Accept & resolve';

  @override
  String reviewFatigueWarning(int minutes) {
    return 'You\'ve been reviewing for ${minutes}m — research suggests review quality can dip past 60 min. Consider a break.';
  }

  @override
  String get notificationSound => 'Notification sound';

  @override
  String get notificationSoundDescription =>
      'Sound played when a notification is shown.';

  @override
  String get notificationSoundNone => 'None';

  @override
  String get notificationSoundPing => 'Ping';

  @override
  String get notificationSoundChime => 'Chime';

  @override
  String get notificationSoundSoftPing => 'Soft ping';

  @override
  String get notificationSoundDing => 'Ding';

  @override
  String get notificationSoundBell => 'Bell';

  @override
  String get notificationSoundDeskBell => 'Desk bell';

  @override
  String get notificationSoundMessageLanded => 'Message landed';

  @override
  String get notificationSoundMigros => 'Migros';

  @override
  String get notificationSoundSbb => 'SBB';

  @override
  String get notificationSoundCff => 'CFF';

  @override
  String get notificationSoundFfs => 'FFS';

  @override
  String get notificationSoundPost => 'Post';

  @override
  String get notificationSoundTest => 'Test';

  @override
  String get notificationVolume => 'Volume';

  @override
  String noPrsByUserInWorkspace(String login) {
    return 'No PRs by @$login in this workspace';
  }

  @override
  String get usersLabel => 'Users';

  @override
  String get mergePullRequest => 'Merge pull request';

  @override
  String get forceMergePullRequest => 'Force merge pull request';

  @override
  String get bypassAndMerge => 'Bypass and merge';

  @override
  String get resolveConflicts => 'Resolve conflicts';

  @override
  String get reviewAgain => 'Review again';

  @override
  String get prRailActionsLabel => 'Pull request actions';

  @override
  String mergeCommitsWillBeSquashed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count commits will be squashed',
      one: '1 commit will be squashed',
    );
    return '$_temp0';
  }

  @override
  String mergeBranchesSemantics(String head, String base) {
    return 'Merges $head into $base';
  }

  @override
  String reviewFilesViewedProgress(int viewed, int total) {
    return '$viewed of $total files viewed';
  }

  @override
  String get closePullRequest => 'Close pull request';

  @override
  String get closePullRequestConfirm =>
      'Are you sure you want to close this pull request?';

  @override
  String get stackedPullRequests => 'Stacked pull requests';

  @override
  String partOfStack(int position, int total) {
    return 'Part of a stack ($position of $total)';
  }

  @override
  String get createStack => 'Create stack';

  @override
  String get createStackDialogTitle => 'Create pull request stack';

  @override
  String createStackDialogBody(int count) {
    return 'These $count pull requests will be stacked, from the bottom up:';
  }

  @override
  String get createStackInvalidSelection =>
      'Select at least two pull requests from the same repository to create a stack';

  @override
  String get createStackNotAChain =>
      'The selected pull requests don\'t form a chain: each pull request\'s base branch must be the previous one\'s head branch';

  @override
  String get createStackAlreadyStacked =>
      'One or more selected pull requests are already in a stack';

  @override
  String get stackCreated => 'Stack created';

  @override
  String get stackCreationFailed => 'Couldn\'t create the stack';

  @override
  String get squashAndMerge => 'Squash and merge';

  @override
  String get createMergeCommit => 'Create a merge commit';

  @override
  String get rebaseAndMerge => 'Rebase and merge';

  @override
  String get mergeMethod => 'Merge method';

  @override
  String get commitTitle => 'Commit title';

  @override
  String get commitDescription => 'Commit description';

  @override
  String get pullRequestMerged => 'Pull request merged';

  @override
  String get pullRequestClosed => 'Pull request closed';

  @override
  String failedToMergePr(String error) {
    return 'Failed to merge: $error';
  }

  @override
  String failedToClosePr(String error) {
    return 'Failed to close: $error';
  }

  @override
  String get markReadyForReview => 'Ready for review';

  @override
  String get markReadyForReviewConfirm =>
      'This pull request will leave draft. Reviewers are notified, required checks start gating the merge and any automation watching for ready pull requests runs.';

  @override
  String get convertToDraft => 'Convert to draft';

  @override
  String get convertToDraftConfirm =>
      'This pull request will go back to draft. Its pending review requests are dismissed and it can no longer be merged until you mark it ready again.';

  @override
  String get pullRequestMarkedReady => 'Pull request marked ready for review';

  @override
  String get pullRequestConvertedToDraft => 'Pull request converted to draft';

  @override
  String failedToMarkPrReady(String error) {
    return 'Failed to mark ready for review: $error';
  }

  @override
  String failedToConvertPrToDraft(String error) {
    return 'Failed to convert to draft: $error';
  }

  @override
  String get checksFailing => 'Checks failing';

  @override
  String get reviewsPending => 'Some reviews are pending';

  @override
  String get mergeConflictsWithBase =>
      'This branch has conflicts that must be resolved';

  @override
  String get branchOutOfDateWithBase =>
      'This branch is out of date with the base branch';

  @override
  String get mergeBlockedByBranchProtection =>
      'Branch protection blocks this merge';

  @override
  String get confirm => 'Confirm';

  @override
  String get trustedSitesSectionTitle => 'Trusted sites';

  @override
  String get trustedSitesEmpty =>
      'No trusted sites. Add a domain to disable blocking on it.';

  @override
  String get addTrustedSite => 'Add trusted site';

  @override
  String get removeTrustedSite => 'Remove';

  @override
  String get disableBlockingForThisSite => 'Disable blocking on this site';

  @override
  String get enableBlockingForThisSite => 'Enable blocking on this site';

  @override
  String get enterDomainHint => 'e.g. example.com';

  @override
  String get invalidDomain => 'Enter a valid domain (e.g. example.com)';

  @override
  String get pageLoadTimedOut =>
      'Page load timed out. Reload or open in browser.';

  @override
  String get pipelinesScreenTitle => 'Pipelines';

  @override
  String get pipelinesScreenSubtitle =>
      'Declarative multi-step agent workflows';

  @override
  String get pipelinesRunPipeline => 'Run pipeline';

  @override
  String get pipelineRunLauncherTitle => 'Run pipeline';

  @override
  String get pipelineRunSubtitle =>
      'Pick a pipeline and fill in its inputs to start a run.';

  @override
  String get pipelineRunNoInputsBadge => 'No inputs';

  @override
  String pipelineRunInputsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count inputs',
      one: '1 input',
    );
    return '$_temp0';
  }

  @override
  String get pipelineRunNoInputs => 'This pipeline takes no inputs.';

  @override
  String get pipelineRunSubmit => 'Run pipeline';

  @override
  String get pipelineRunCouldNotStart => 'Could not start the run.';

  @override
  String pipelineRunStarted(String name) {
    return 'Started $name';
  }

  @override
  String get pipelineRunEmptyTitle => 'No pipelines ready to run';

  @override
  String get pipelineRunEmptyHint =>
      'Enable a pipeline and turn on manual run in its editor to launch it here.';

  @override
  String get pipelineRunManagePipelines => 'Manage pipelines';

  @override
  String get pipelineRunSettingsConcurrencyTitle => 'Concurrency';

  @override
  String get pipelineRunSettingsMaxParallel => 'Max parallel runs';

  @override
  String get pipelineRunSettingsMaxParallelHelp =>
      'Leave empty for unlimited. Extra runs wait in a queue and start as slots free up.';

  @override
  String get pipelineRunSettingsMaxParallelHint => 'Unlimited';

  @override
  String get pipelineRunSettingsMaxParallelInvalid =>
      'Enter a whole number of 1 or more, or leave it empty for unlimited.';

  @override
  String get pipelineRunSettingsCostCap => 'Cost cap per run';

  @override
  String get pipelineRunSettingsCostCapHint => 'No cap';

  @override
  String get pipelineRunSettingsCostCapHelp =>
      'In dollars. A run that reaches it is held until someone raises its cap. Leave empty for no cap.';

  @override
  String pipelineRunSettingsCostCapInvalid(String ceiling) {
    return 'Enter an amount above zero, up to $ceiling, or leave it empty.';
  }

  @override
  String get pipelineRunSettingsInputsTitle => 'Inputs';

  @override
  String get pipelineRunSettingsAddInput => 'Add input';

  @override
  String get pipelineRunSettingsNoInputs => 'No inputs yet.';

  @override
  String get pipelineInputEditTitle => 'Input field';

  @override
  String get pipelineInputKeyLabel => 'Key';

  @override
  String get pipelineInputKeyHelp =>
      'State key the value is stored under (e.g. repo_full_name).';

  @override
  String get pipelineInputLabelLabel => 'Label';

  @override
  String get pipelineInputTypeLabel => 'Type';

  @override
  String get pipelineInputOptionsLabel => 'Options (comma-separated)';

  @override
  String get pipelineInputDefaultLabel => 'Default value';

  @override
  String get pipelineInputPlaceholderLabel => 'Placeholder';

  @override
  String get pipelineInputHelpLabel => 'Help text';

  @override
  String get pipelineInputRequiredLabel => 'Required';

  @override
  String get pipelineInputTypeText => 'Text';

  @override
  String get pipelineInputTypeMultiline => 'Multi-line text';

  @override
  String get pipelineInputTypeNumber => 'Number';

  @override
  String get pipelineInputTypeBoolean => 'Toggle';

  @override
  String get pipelineInputTypeSelect => 'Select';

  @override
  String get pipelineRunsEmpty => 'No pipeline runs yet';

  @override
  String get pipelineRunsEmptyHint => 'Click \'Run pipeline\' to start one.';

  @override
  String get pipelinesNoSteps => 'No steps recorded yet';

  @override
  String get pipelinesNoActiveWorkspace =>
      'Select a workspace to view its pipelines';

  @override
  String pipelinesLoadError(String error) {
    return 'Failed to load pipelines: $error';
  }

  @override
  String pipelinesRunFailed(String error) {
    return 'Failed to start pipeline: $error';
  }

  @override
  String get pipelineStatusPending => 'Pending';

  @override
  String get pipelineStatusQueued => 'Queued';

  @override
  String get pipelineStatusRunning => 'Running';

  @override
  String get pipelineStatusSuspended => 'Suspended';

  @override
  String get pipelineStatusCompleted => 'Completed';

  @override
  String get pipelineStatusFailed => 'Failed';

  @override
  String get pipelineStatusCancelled => 'Cancelled';

  @override
  String get pipelineStatusSkipped => 'Skipped';

  @override
  String pipelineRunStepProgress(int completed, int total) {
    return '$completed of $total steps';
  }

  @override
  String get pipelineStepStarted => 'Started';

  @override
  String get pipelineStepFinished => 'Finished';

  @override
  String get pipelineStepDurationLabel => 'Duration';

  @override
  String get pipelineStepError => 'Error';

  @override
  String get pipelineStepInput => 'Input';

  @override
  String get pipelineStepOutput => 'Output';

  @override
  String get pipelineStepNotExecuted => 'Not yet executed';

  @override
  String pipelineRunFailedAtStep(String step) {
    return 'Failed at $step';
  }

  @override
  String get pipelineRunTriggerManual => 'Manual';

  @override
  String get pipelineStepSkippedReason => 'Skipped';

  @override
  String get pipelineStepPriorAttempts => 'Previous attempts';

  @override
  String get pipelineStepAttemptLabel => 'Attempt';

  @override
  String pipelineStepAttemptN(int number) {
    return 'Attempt $number';
  }

  @override
  String get pipelineStepAttemptInterrupted => 'Interrupted';

  @override
  String get pipelineRunColumnPipeline => 'Pipeline';

  @override
  String get pipelineRunColumnDuration => 'Duration';

  @override
  String get pipelineRunQueueNext => 'Next';

  @override
  String pipelineRunQueuePosition(int position) {
    return '$position in queue';
  }

  @override
  String get pipelineRunColumnStarted => 'Started';

  @override
  String pipelineRunRerunAgo(String time) {
    return 'Rerun $time';
  }

  @override
  String pipelineRunAttempt(int number) {
    return 'Attempt $number';
  }

  @override
  String get pipelineRunAttempts => 'Attempts';

  @override
  String pipelineRunAttemptOf(int number, int total) {
    return 'Attempt $number of $total';
  }

  @override
  String get pipelineRunLatestAttempt => 'Latest attempt';

  @override
  String pipelineRunFirstStarted(String time) {
    return 'first started $time';
  }

  @override
  String get pipelineRunFilterAll => 'All';

  @override
  String get pipelineRunFilterEmpty => 'No runs match this filter';

  @override
  String get relativeJustNow => 'just now';

  @override
  String relativeMinutesAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count min ago',
      one: '1 min ago',
    );
    return '$_temp0';
  }

  @override
  String relativeHoursAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hours ago',
      one: '1 hour ago',
    );
    return '$_temp0';
  }

  @override
  String relativeDaysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days ago',
      one: '1 day ago',
    );
    return '$_temp0';
  }

  @override
  String get pipelinesNav => 'Pipelines';

  @override
  String get pipelinesTitle => 'Pipelines';

  @override
  String get pipelinesSubtitle =>
      'Drag-and-drop editor for pipelines that chain agent runs, checks and approvals.';

  @override
  String get pipelinesNew => 'New pipeline';

  @override
  String get pipelinesEmpty => 'No pipelines yet. Create one to get started.';

  @override
  String get pipelineBuiltInBadge => 'Built-in';

  @override
  String get pipelineDuplicate => 'Duplicate';

  @override
  String pipelineCopyName(String name) {
    return '$name (copy)';
  }

  @override
  String get pipelineMoreActions => 'More actions';

  @override
  String get pipelineReadOnlyNotice =>
      'Built-in pipelines are read-only. Duplicate this one to make changes.';

  @override
  String get pipelineAlwaysOn =>
      'Always on. Other features depend on this pipeline.';

  @override
  String get pipelineTriggerLabel => 'Trigger';

  @override
  String get pipelineDeleteConfirmTitle => 'Delete pipeline?';

  @override
  String pipelineDeleteConfirmBody(String name) {
    return 'Delete pipeline $name? This cannot be undone.';
  }

  @override
  String get pipelineEditorSubtitle =>
      'Drag node types from the sidebar onto the canvas, then wire them together.';

  @override
  String get unsavedChanges => 'Unsaved changes';

  @override
  String get nodeLibraryTitle => 'Node library';

  @override
  String get nodeLibraryHint => 'Drag any entry onto the canvas to add a node.';

  @override
  String get editorEmptyCanvas => 'Drag a node from the library to start.';

  @override
  String get pipelineWhenThisHappens => 'When this happens';

  @override
  String get pipelineDoThis => 'Do this';

  @override
  String get pipelineTidyUp => 'Tidy up layout';

  @override
  String get pipelineEditorHint =>
      'Drag steps to arrange · drag a handle to connect';

  @override
  String get pipelineRemoveConnection => 'Remove connection';

  @override
  String get pipelineDragToConnect => 'Drag to connect';

  @override
  String get pipelineNewDefaultName => 'New pipeline';

  @override
  String get nodeCategoryTriggers => 'Triggers';

  @override
  String get triggerEventWebhook => 'Webhook';

  @override
  String get pipelineAddTrigger => 'Add a trigger';

  @override
  String get nodeConfigTitle => 'Node config';

  @override
  String get nodeConfigLabel => 'Label';

  @override
  String get nodeSectionSubPipeline => 'Sub-pipeline';

  @override
  String get nodeConfigCallPipeline => 'Pipeline to run';

  @override
  String get nodeConfigCallPipelineHint => 'Pick a pipeline…';

  @override
  String get nodeConfigCallPipelineMissing =>
      'This step needs a pipeline to run.';

  @override
  String get nodeConfigCallNoPipeline => 'No pipeline picked';

  @override
  String get nodeConfigCallInputsHelp =>
      'What the pipeline starts with. Write a value, or a placeholder in double braces to pass one from this run. A placeholder on its own passes the value unchanged, so a list stays a list. These win over input keys of the same name.';

  @override
  String get nodeConfigCallInputName => 'Input name';

  @override
  String get nodeConfigCallInputValue => 'Value';

  @override
  String get pipelineNodeSectionPrompt => 'Prompt';

  @override
  String get pipelineAgentsSection => 'Agents';

  @override
  String get pipelineAgentsNoneLinked =>
      'No Agent node is linked. Drag from an Agent node\'s port to this node\'s bottom edge to link one.';

  @override
  String pipelineAgentsResolved(String model, String skills) {
    return 'Runs with: $model · $skills';
  }

  @override
  String get pipelineAgentModelWorkspaceDefault => 'workspace default model';

  @override
  String get pipelineAgentModelUnsetDefault => 'Workspace default model';

  @override
  String get pipelineAgentModelUnsetLinked => 'Model of the linked agents';

  @override
  String get pipelineAgentSkillsAllShort => 'every skill';

  @override
  String pipelineAgentSkillsSome(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count skills',
      one: '1 skill',
      zero: 'no skills',
    );
    return '$_temp0';
  }

  @override
  String get pipelineAgentDefineHere => 'Define here';

  @override
  String get pipelineAgentDefineHereHelp =>
      'Applies on top of the linked Agent nodes: its prompt comes after theirs, its model wins, and its skills are added to theirs.';

  @override
  String get pipelineAgentsNotAnAgent => 'Not an Agent node of this pipeline';

  @override
  String get pipelineAgentsMoveUp => 'Move up';

  @override
  String get pipelineAgentsMoveDown => 'Move down';

  @override
  String get pipelineAgentsOpen => 'Show node';

  @override
  String get pipelineAgentsUnlink => 'Unlink';

  @override
  String get pipelineAgentNodeTitle => 'Agent';

  @override
  String get pipelineAgentEyebrow => 'Agent';

  @override
  String get pipelineAgentDragToLink => 'Drag to a node to link this agent';

  @override
  String pipelineAgentTileSemantics(String name) {
    return 'Agent node $name';
  }

  @override
  String pipelineAgentTileSubtitle(String model, String skills) {
    return '$model · $skills';
  }

  @override
  String get pipelineAgentUsedBy => 'Linked to';

  @override
  String get pipelineAgentUsedByNone => 'No node runs this agent yet.';

  @override
  String get pipelineAgentName => 'Name';

  @override
  String get pipelineAgentNameHint => 'Reviewer';

  @override
  String get pipelineAgentPrompt => 'Instructions';

  @override
  String get pipelineAgentPromptHelp =>
      'Who the agent is and how it works. It comes before the prompt of each node that runs it.';

  @override
  String get pipelineAgentPromptHint =>
      'You review pull requests for correctness and security.';

  @override
  String get pipelineAgentModel => 'Model';

  @override
  String get pipelineAgentSkills => 'Skills';

  @override
  String get pipelineAgentSkillsAll => 'Offer every skill';

  @override
  String get pipelineAgentSkillsAllHelp => 'Includes skills added later.';

  @override
  String get pipelineAgentSkillsSearch => 'Search skills';

  @override
  String pipelineAgentSkillsCount(int selected, int total) {
    final intl.NumberFormat selectedNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String selectedString = selectedNumberFormat.format(selected);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$selectedString of $totalString selected',
      one: '$selectedString of 1 selected',
    );
    return '$_temp0';
  }

  @override
  String get pipelineAgentSkillsSelectAll => 'Select all';

  @override
  String get pipelineAgentSkillsSelectNone => 'Select none';

  @override
  String get pipelineAgentSkillsWorkspaceGroup => 'Workspace';

  @override
  String get pipelineAgentSkillsWorkspaceEmpty =>
      'No workspace skills installed.';

  @override
  String get pipelineAgentSkillsMissingGroup => 'No longer available';

  @override
  String get pipelineIssueAgentMissing =>
      'This node runs an agent but names none. Link an Agent node or define one here.';

  @override
  String pipelineIssueAgentRefInvalid(String name) {
    return 'Links “$name”, which is not an Agent node of this pipeline.';
  }

  @override
  String get pipelineIssueAgentNodeEmpty =>
      'This Agent node defines nothing. Give it instructions, a model or skills.';

  @override
  String get pipelineIssueAgentNodeUnlinked =>
      'No node runs this agent. Link it to a node that runs an agent, or remove it.';

  @override
  String get pipelineIssueAgentLinkMisplaced =>
      'This node runs no agent, so it cannot link or define one.';

  @override
  String get pipelineIssueAgentNodeWired =>
      'An Agent node never runs in the flow. Link it to the agent input of a node instead of wiring it.';

  @override
  String pipelineIssueAgentSkillInvalid(String ref) {
    return '“$ref” is not a skill reference.';
  }

  @override
  String get pipelineIssueAgentModelIncomplete =>
      'Pick the model and its provider together.';

  @override
  String get pipelineIssueError => 'Error';

  @override
  String get pipelineIssueWarning => 'Warning';

  @override
  String pipelineIssuesBlocking(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nodes to fix',
      one: '1 node to fix',
    );
    return '$_temp0';
  }

  @override
  String pipelineIssuesWarnings(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nodes to check',
      one: '1 node to check',
    );
    return '$_temp0';
  }

  @override
  String modelFieldOption(String name, String lane) {
    return '$name · $lane';
  }

  @override
  String modelFieldUnavailable(String ref) {
    return '$ref (unavailable)';
  }

  @override
  String get modelFieldLabel => 'Model';

  @override
  String get nodeSectionGoal => 'Budget and contract';

  @override
  String get nodeSectionData => 'Inputs and output';

  @override
  String get nodeSectionFlow => 'When it runs';

  @override
  String get nodeSectionFailure => 'Timeout and retries';

  @override
  String get nodeSectionOutputRules => 'Output rules';

  @override
  String get nodeSectionRetention => 'Retention';

  @override
  String get nodeSectionFilter => 'Filter';

  @override
  String get triggerSectionTiming => 'Timing';

  @override
  String get triggerSectionEndpoint => 'Endpoint';

  @override
  String nodeSectionSetCount(int count) {
    return '$count set';
  }

  @override
  String get nodeConfigStartWhen => 'Start when';

  @override
  String get nodeConfigStartWhenAny => 'Any incoming step finishes';

  @override
  String get nodeConfigStartWhenAll => 'Every incoming step has finished';

  @override
  String nodeConfigRoomFromNode(String node) {
    return 'Opened by $node';
  }

  @override
  String get nodeConfigRoomHint => 'Pick a space…';

  @override
  String get nodeConfigRoomHelp =>
      'Where this node\'s agents work: the space an Open conversation node opens for the run, or an existing space.';

  @override
  String get nodeConfigRoomMissing =>
      'This node needs a space. Add an Open conversation node before it, or pick an existing space.';

  @override
  String get nodeSectionNotification => 'Notification';

  @override
  String get nodeConfigNotifyTitle => 'Title';

  @override
  String get nodeConfigNotifyTitleHint => 'Pipeline complete';

  @override
  String get nodeConfigNotifyMessage => 'Message';

  @override
  String get nodeSectionLoop => 'Loop';

  @override
  String get nodeConfigLoopList => 'List to loop over';

  @override
  String get nodeConfigLoopListHelp =>
      'The state key that holds the list. The node runs its agent once per item.';

  @override
  String get nodeConfigLoopItem => 'Item name';

  @override
  String get nodeConfigLoopItemHelp =>
      'What each item is called in the prompt, as a double-brace placeholder. Leave empty to use item.';

  @override
  String get nodeConfigInputKeys => 'Input keys (comma-separated)';

  @override
  String get nodeConfigInputKeysHelp =>
      'State keys this node consumes. Used for placeholder substitution in the prompt.';

  @override
  String get nodeConfigRepos => 'Repositories to clone';

  @override
  String get nodeConfigReposHelp =>
      'Repos cloned and code-indexed when this node starts its conversation. Selecting every repo clones all of them (the default).';

  @override
  String get nodeConfigRepoBranchHint => 'Branch (default)';

  @override
  String get nodeConfigRepoBranchHelp =>
      'The branch each checkout is cut from. Leave empty for the repo\'s own default branch — the worktree still gets its own branch, so nothing an agent commits lands on this one.';

  @override
  String nodeConfigReposDynamic(String entries) {
    return 'Dynamic entries kept: $entries';
  }

  @override
  String get nodeConfigCreateConversation => 'Open a conversation in it';

  @override
  String get nodeConfigCreateConversationHelp =>
      'Leave this off when several agent nodes follow — each opens its own named stream. Turn it on when a single agent node follows, so the room never shows an untitled conversation beside it.';

  @override
  String get nodeConfigConversationTitle => 'Conversation name';

  @override
  String get nodeConfigConversationTitleHelp =>
      'Give the agent node downstream the same name and both work in one stream. Defaults to the node\'s label.';

  @override
  String get nodeConfigSpaceName => 'Space name';

  @override
  String get nodeConfigSpaceNameHelp =>
      'What the room this node opens is called. Supports the same state placeholders as a prompt. Leave empty to use the node\'s label.';

  @override
  String get nodeConfigSpaceNameHint => 'Review of pr_number';

  @override
  String get nodeConfigStreamTitle => 'Conversation name';

  @override
  String get nodeConfigStreamTitleHelp =>
      'The named stream this node\'s agent works in inside the room. Supports the same state placeholders as a prompt. Leave it empty and the turn lands in the room\'s standing conversation, where a fan-out interleaves every agent.';

  @override
  String get nodeConfigConversationTitleHint => 'Architecture analysis';

  @override
  String get nodeConfigOutputKey => 'Output key';

  @override
  String nodeConfigOutputKeyHelp(String reference) {
    return 'Later steps read it as $reference.';
  }

  @override
  String get variableInsert => 'Insert a variable';

  @override
  String get variableNoMatch => 'No variable matches';

  @override
  String get variableSourceStep => 'Step outputs';

  @override
  String get variableSourceInput => 'Run inputs';

  @override
  String get variableSourceTrigger => 'Trigger';

  @override
  String get variableSourceRun => 'Every run';

  @override
  String get variableSourceLoop => 'This loop';

  @override
  String variableFromStep(String step) {
    return 'Written by the step $step';
  }

  @override
  String variableFromTrigger(String trigger) {
    return 'Sent by the trigger $trigger';
  }

  @override
  String get variableFromTriggerAny => 'Sent by the trigger';

  @override
  String variableFromInput(String input) {
    return 'The run input $input, filled in for a manual run';
  }

  @override
  String get variableFromRun => 'Set for every run';

  @override
  String get variableFromLoop => 'The item this loop is working on';

  @override
  String get variableMayBeMissing =>
      'Not every run has it. It reads as empty when missing.';

  @override
  String get variableUnknown =>
      'Nothing before this step provides it. It reads as empty.';

  @override
  String get variableUnverified =>
      'Not listed for this step. It reads as empty unless the trigger sends it.';

  @override
  String variableNotUpstream(String step) {
    return 'The step $step writes it, but does not run before this one. Connect that step upstream.';
  }

  @override
  String variableFieldWarning(String names) {
    return 'Not available here: $names';
  }

  @override
  String get variableTypeText => 'Text';

  @override
  String get variableTypeNumber => 'Number';

  @override
  String get variableTypeBoolean => 'True or false';

  @override
  String get variableTypeList => 'List';

  @override
  String get variableTypeObject => 'Object';

  @override
  String get nodeConfigPrompt => 'Prompt template';

  @override
  String get nodeConfigPromptHelp =>
      'Use double-brace placeholders to pull values from state at runtime.';

  @override
  String get nodeConfigScript => 'Bash script';

  @override
  String get nodeConfigScriptHelp =>
      'Runs with bash -c in the OS sandbox. GH_TOKEN and GITHUB_TOKEN hold a read-only token for the linked repository. Placeholders are quoted and substituted before execution.';

  @override
  String nodeConfigRouteKeyFrom(String source) {
    return 'Route key from $source';
  }

  @override
  String get conditionSectionTitle => 'Condition';

  @override
  String get conditionMode => 'Mode';

  @override
  String get conditionModeFilesAny => 'File(s) exist — any';

  @override
  String get conditionModeFilesAll => 'Files exist — all';

  @override
  String get conditionModeComparison => 'Comparison';

  @override
  String get conditionModeSwitch => 'Switch';

  @override
  String get conditionFilePaths => 'File paths';

  @override
  String get conditionFilePathsAnyHelp =>
      'One path per line, relative to the base directory. Routes true when any exists.';

  @override
  String get conditionFilePathsAllHelp =>
      'One path per line, relative to the base directory. Routes true only when all exist.';

  @override
  String get conditionBaseKey => 'Base directory key';

  @override
  String get conditionBaseKeyHelp =>
      'State key holding the directory paths resolve against (default repo_local_path).';

  @override
  String get conditionRecursive => 'Search subdirectories';

  @override
  String get conditionNegate => 'Invert: route true when missing';

  @override
  String get conditionLeft => 'Left value';

  @override
  String get conditionOperator => 'Operator';

  @override
  String get conditionRight => 'Right value';

  @override
  String get conditionSwitchKey => 'Switch on state key';

  @override
  String get conditionCases => 'Cases (comma-separated)';

  @override
  String get conditionCasesHelp =>
      'Route keys to match against the value, in order.';

  @override
  String get conditionDefaultCase => 'Default case';

  @override
  String get triggerManualHelp => 'Show on the run page and start by hand.';

  @override
  String get triggerKindSchedule => 'On a schedule';

  @override
  String get triggerScheduleExprLabel => 'Schedule (cron or every:seconds)';

  @override
  String get triggerTimezoneLabel => 'Timezone (optional)';

  @override
  String get triggerCatchUpLabel => 'On missed runs';

  @override
  String get triggerCatchUpRunOnce => 'Run once';

  @override
  String get triggerCatchUpSkip => 'Skip';

  @override
  String get syncHealthTitle => 'Sync health';

  @override
  String get syncHealthNeverSynced => 'Never synced';

  @override
  String get syncOutcomeOk => 'Synced';

  @override
  String get syncOutcomeFailed => 'Failed';

  @override
  String get syncOutcomeSkipped => 'Skipped';

  @override
  String syncHealthFailedStreak(int count) {
    return '$count consecutive failures';
  }

  @override
  String get triggerWebhookHelp =>
      'A signed webhook URL is generated. External systems POST to it to start this pipeline.';

  @override
  String get triggerWebhookPathLabel => 'Webhook path';

  @override
  String get triggerMatchStatusLabel => 'Only when the status is';

  @override
  String get triggerSummaryNone => 'No triggers';

  @override
  String triggerEverySeconds(int seconds) {
    return 'Every ${seconds}s';
  }

  @override
  String get triggerEventManual => 'Manual run';

  @override
  String get triggerEventSchedule => 'Schedule';

  @override
  String get triggerEventPrStatusChanged => 'PR status changed';

  @override
  String get triggerEventExternalPr => 'External PR opened';

  @override
  String get triggerEventPrPublished => 'PR published';

  @override
  String get triggerEventPrMerged => 'PR merged';

  @override
  String get triggerEventRepoAdded => 'Repository added';

  @override
  String get triggerEventCodeGraphWatch => 'File change';

  @override
  String pipelineRunCauseChangedFiles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count changed files',
      one: '1 changed file',
    );
    return '$_temp0';
  }

  @override
  String pipelineRunCauseMorePaths(int count) {
    return '+$count more';
  }

  @override
  String get pipelineRunCauseRescan => 'Changed on disk';

  @override
  String get pipelineRunCauseInitial => 'First index of this checkout';

  @override
  String get triggerEventMessageReceived => 'Message received';

  @override
  String get triggerEventTicketCompleted => 'Ticket completed';

  @override
  String get triggerEventTicketFailed => 'Ticket failed';

  @override
  String get triggerEventTicketCancelled => 'Ticket cancelled';

  @override
  String get triggerEventBudgetCrossed => 'Budget threshold crossed';

  @override
  String get nodeLibrarySearchHint => 'Search nodes';

  @override
  String get nodeLibraryNoMatches => 'No matching nodes';

  @override
  String get nodeCategoryFlow => 'Flow & logic';

  @override
  String get nodeCategoryPr => 'PR review';

  @override
  String get nodeCategoryAgents => 'Agents';

  @override
  String get nodeCategoryMessaging => 'Messaging';

  @override
  String get nodeCategoryCode => 'Code';

  @override
  String get triggerDisabledTag => 'off';

  @override
  String get pipelineInputTypeRepo => 'Repository';

  @override
  String get pipelineRunNoRepos => 'No repositories in this workspace yet.';

  @override
  String get ticketingProvider => 'Ticketing provider';

  @override
  String get connectGitHubAndTicketing =>
      'Connect a code host so Control Center can read your pull requests, issues and reviews. Credentials are held by your server, never by this machine.';

  @override
  String get triggerEventTicketAssigned => 'Ticket assigned';

  @override
  String get triggerEventTicketCreated => 'Ticket created';

  @override
  String get triggerEventTicketStatusChanged => 'Ticket status changed';

  @override
  String get triggerEventMeetingRecordingStopped => 'Meeting recording stopped';

  @override
  String get triggerEventSkillUpdated => 'Skill updated';

  @override
  String get triggerEventSpaceDeleted => 'Space deleted';

  @override
  String get triggerEventSpaceArchived => 'Space archived';

  @override
  String get triggerEventSpaceProvisioningChanged =>
      'Space provisioning changed';

  @override
  String get triggerEventPrHeadChanged => 'PR head changed';

  @override
  String get triggerEventEnvironmentStatusChanged =>
      'Environment status changed';

  @override
  String get triggerEventEnvironmentReady => 'Environment ready';

  @override
  String get triggerEventEnvironmentDestroyed => 'Environment destroyed';

  @override
  String get triggerEventEnvironmentProcessExited =>
      'Environment process exited';

  @override
  String get triggerExternalPrHelp =>
      'A pull request opened on the code host, not from Control Center.';

  @override
  String get triggerPrPublishedHelp =>
      'A pull request opened from Control Center or by an agent.';

  @override
  String get triggerPrStatusChangedHelp =>
      'Merged, closed, opened, reopened, or approved. Filter by status in the inspector.';

  @override
  String get triggerPrMergedHelp =>
      'Only when the pull request is merged, not closed or reopened.';

  @override
  String get triggerRepoAddedHelp =>
      'A repository is linked to this workspace.';

  @override
  String get triggerCodeGraphWatchHelp =>
      'A file in a linked repository changes on disk.';

  @override
  String get triggerMessageReceivedHelp => 'A new message arrives in a space.';

  @override
  String get triggerTicketCreatedHelp =>
      'A ticket is created in this workspace.';

  @override
  String get triggerTicketStatusChangedHelp =>
      'A ticket moves between statuses.';

  @override
  String get triggerTicketCompletedHelp => 'A ticket finishes successfully.';

  @override
  String get triggerTicketFailedHelp =>
      'An agent run failed and the ticket is marked failed.';

  @override
  String get triggerTicketCancelledHelp =>
      'A ticket is cancelled and will not continue.';

  @override
  String get triggerBudgetCrossedHelp => 'A workspace spend limit is crossed.';

  @override
  String get triggerTicketAssignedHelp =>
      'A ticket is assigned to a person, agent, or team.';

  @override
  String get triggerMeetingRecordingStoppedHelp =>
      'A meeting recording finishes.';

  @override
  String get triggerSkillUpdatedHelp => 'A skill is installed or updated.';

  @override
  String get triggerSpaceDeletedHelp => 'A conversation space is deleted.';

  @override
  String get triggerSpaceArchivedHelp => 'A conversation space is archived.';

  @override
  String get triggerSpaceProvisioningChangedHelp =>
      'Setup of a space\'s worktrees starts, finishes, or fails.';

  @override
  String get triggerPrHeadChangedHelp =>
      'New commits are pushed to an open pull request.';

  @override
  String get triggerEnvironmentStatusChangedHelp =>
      'A space environment moves to a new status.';

  @override
  String get triggerEnvironmentReadyHelp =>
      'A space environment has started and can be used.';

  @override
  String get triggerEnvironmentDestroyedHelp =>
      'A space environment is torn down.';

  @override
  String get triggerEnvironmentProcessExitedHelp =>
      'A process run by an environment exits.';

  @override
  String get navTickets => 'Tickets';

  @override
  String get ticketsTitle => 'Tickets';

  @override
  String get newTicket => 'New ticket';

  @override
  String get noTicketsYet => 'No tickets yet';

  @override
  String get addCollaborator => 'Add collaborator';

  @override
  String get noCollaborators => 'No collaborators yet';

  @override
  String get linkedPullRequests => 'Linked pull requests';

  @override
  String get noLinkedPullRequests => 'No linked pull requests yet';

  @override
  String get stopAgent => 'Stop agent';

  @override
  String get ticketProperties => 'Properties';

  @override
  String get ticketTabIssue => 'Issue';

  @override
  String get ticketSelectPrompt => 'Select a ticket to view its details';

  @override
  String get unassigned => 'Unassigned';

  @override
  String get ticketStatusBacklog => 'Backlog';

  @override
  String get ticketStatusOpen => 'To do';

  @override
  String get ticketStatusInProgress => 'In progress';

  @override
  String get ticketStatusInReview => 'In review';

  @override
  String get ticketStatusDone => 'Done';

  @override
  String get ticketStatusBlocked => 'Blocked';

  @override
  String get ticketStatusFailed => 'Failed';

  @override
  String get ticketStatusCancelled => 'Cancelled';

  @override
  String get notificationTicketAssigned => 'Ticket assigned';

  @override
  String get notificationTicketStatusChanged => 'Ticket status changed';

  @override
  String get priority => 'Priority';

  @override
  String get status => 'Status';

  @override
  String get assignee => 'Assignee';

  @override
  String get labels => 'Labels';

  @override
  String get noLabelsYet => 'No labels yet';

  @override
  String get clearLabels => 'Clear labels';

  @override
  String get pipelineStepAgentActivity => 'Agent activity';

  @override
  String get runStatusCompleted => 'Completed';

  @override
  String get runStatusQueued => 'Queued';

  @override
  String get ticketDescription => 'Description';

  @override
  String get ticketPriorityNone => 'None';

  @override
  String get ticketPriorityUrgent => 'Urgent';

  @override
  String get ticketPriorityHigh => 'High';

  @override
  String get ticketPriorityMedium => 'Medium';

  @override
  String get ticketPriorityLow => 'Low';

  @override
  String get ticketViewList => 'List';

  @override
  String get ticketViewBoard => 'Board';

  @override
  String get ticketTitlePlaceholder => 'Issue title';

  @override
  String get ticketDescriptionPlaceholder => 'Add description…';

  @override
  String get createMore => 'Create more';

  @override
  String selectedCount(int count) {
    return '$count selected';
  }

  @override
  String get clearSelection => 'Clear selection';

  @override
  String get bulkDeleteTitle => 'Delete tickets';

  @override
  String bulkDeleteMessage(int count) {
    return 'Delete $count selected tickets? This can\'t be undone.';
  }

  @override
  String get assignTo => 'Assign to…';

  @override
  String get notificationsTitle => 'Notifications';

  @override
  String get notificationsTooltip => 'Notifications';

  @override
  String get notificationsEmpty => 'You\'re all caught up';

  @override
  String notificationsUnreadCount(int count) {
    return '$count unread';
  }

  @override
  String get notificationsMarkRead => 'Mark as read';

  @override
  String get notificationsMarkUnread => 'Mark as unread';

  @override
  String get notificationsEntryActions => 'Notification actions';

  @override
  String get markAllRead => 'Mark all as read';

  @override
  String get noWorkspace => 'No workspace';

  @override
  String get selectWorkspace => 'Select a workspace';

  @override
  String get navMemory => 'Memory';

  @override
  String get memoryTabFacts => 'Facts';

  @override
  String get memoryTabPolicies => 'Policies';

  @override
  String get memoryGraphShowFacts => 'Show facts';

  @override
  String get memoryGraphHideFacts => 'Hide facts';

  @override
  String get memoryGraphExpandAll => 'Expand all facts';

  @override
  String get memoryGraphCollapseAll => 'Collapse all facts';

  @override
  String get memoryTabGraph => 'Knowledge graph';

  @override
  String get memoryNoWorkspace => 'Select a workspace to view its memory.';

  @override
  String get searchArticles => 'Search articles';

  @override
  String get filterAll => 'All';

  @override
  String get filterUnread => 'Unread';

  @override
  String get filterSaved => 'Saved';

  @override
  String get saveArticle => 'Save article';

  @override
  String get removeFromSaved => 'Remove from saved';

  @override
  String get filterBySource => 'Filter by source';

  @override
  String get viewAsList => 'List view';

  @override
  String get viewAsGrid => 'Grid view';

  @override
  String get noMatchingArticles => 'No matching articles';

  @override
  String get noMatchingArticlesBody =>
      'Try a different search or source filter.';

  @override
  String get allCaughtUp => 'All caught up';

  @override
  String get allCaughtUpBody => 'No unread articles — check back later.';

  @override
  String get openArticlesInAppDescription =>
      'Open links in the built-in reader instead of your default browser.';

  @override
  String get blockAdsTrackersDescription =>
      'Strip ads, trackers and cookie banners from articles you open in the reader.';

  @override
  String get agentQuestionHeader => 'Question for you';

  @override
  String get agentQuestionAnsweredLabel => 'Answered';

  @override
  String get agentQuestionFreeformHint => 'Type your answer…';

  @override
  String agentQuestionProgress(int index, int count) {
    return 'Question $index of $count';
  }

  @override
  String get agentQuestionSkip => 'Skip';

  @override
  String get agentQuestionSkippedLabel => 'Skipped';

  @override
  String get agentQuestionTimedOutLabel => 'Timed out';

  @override
  String get agentQuestionTimeLeft => 'Time left to answer';

  @override
  String get agentQuestionFreeformOptionHint => 'Describe in your own words…';

  @override
  String get reviewRequested => 'Review requested';

  @override
  String get noRepositoriesConfigured => 'No repositories configured';

  @override
  String openedAgo(String age) {
    return 'Opened $age';
  }

  @override
  String prTimelineOpened(String author) {
    return '$author opened this pull request';
  }

  @override
  String prTimelineOpenedWithCommits(String author, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count commits',
      one: '1 commit',
    );
    return '$author opened this pull request with $_temp0';
  }

  @override
  String prTimelineRequestedReview(String actor, String reviewers) {
    return '$actor requested review from $reviewers';
  }

  @override
  String prTimelineRemovedReviewRequest(String actor, String reviewers) {
    return '$actor removed the review request for $reviewers';
  }

  @override
  String prTimelineRequestedAndRemovedReview(
    String actor,
    String requested,
    String removed,
  ) {
    return '$actor requested review from $requested and removed the review request for $removed';
  }

  @override
  String prTimelineAddedLabels(String actor, String labels, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'labels',
      one: 'label',
    );
    return '$actor added the $labels $_temp0';
  }

  @override
  String prTimelineRemovedLabels(String actor, String labels, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'labels',
      one: 'label',
    );
    return '$actor removed the $labels $_temp0';
  }

  @override
  String prTimelineAddedAndRemovedLabels(
    String actor,
    String added,
    int addedCount,
    String removed,
    int removedCount,
  ) {
    String _temp0 = intl.Intl.pluralLogic(
      addedCount,
      locale: localeName,
      other: 'labels',
      one: 'label',
    );
    String _temp1 = intl.Intl.pluralLogic(
      removedCount,
      locale: localeName,
      other: 'labels',
      one: 'label',
    );
    return '$actor added the $added $_temp0 and removed the $removed $_temp1';
  }

  @override
  String prTimelineCommitted(String author) {
    return '$author committed';
  }

  @override
  String prTimelinePushedCommits(String author, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count commits',
      one: '1 commit',
    );
    return '$author pushed $_temp0';
  }

  @override
  String prTimelineApproved(String author) {
    return '$author approved these changes';
  }

  @override
  String prTimelineChangesRequested(String author) {
    return '$author requested changes';
  }

  @override
  String prTimelineApprovedWithComments(String author, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count comments',
      one: '1 comment',
    );
    return '$author approved these changes and left $_temp0';
  }

  @override
  String prTimelineChangesRequestedWithComments(String author, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count comments',
      one: '1 comment',
    );
    return '$author requested changes and left $_temp0';
  }

  @override
  String prTimelineReviewedWithComments(String author, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count comments',
      one: '1 comment',
    );
    return '$author reviewed and left $_temp0';
  }

  @override
  String prTimelineReviewed(String author) {
    return '$author reviewed';
  }

  @override
  String get prTimelineSomeone => 'Someone';

  @override
  String get prHiddenCommentAbuse => 'This comment was marked as abuse.';

  @override
  String get prHiddenCommentOffTopic => 'This comment was marked as off-topic.';

  @override
  String get prHiddenCommentOutdated => 'This comment was marked as outdated.';

  @override
  String get prHiddenCommentResolved => 'This comment was marked as resolved.';

  @override
  String get prHiddenCommentDuplicate =>
      'This comment was marked as a duplicate.';

  @override
  String get prHiddenCommentSpam => 'This comment was marked as spam.';

  @override
  String get prHiddenCommentLowQuality =>
      'This comment was marked as low quality.';

  @override
  String get prHiddenCommentOther => 'This comment was marked as hidden.';

  @override
  String get prHiddenCommentShow => 'Show comment';

  @override
  String get prHiddenCommentHide => 'Hide comment';

  @override
  String updatedAgo(String age) {
    return 'Updated $age';
  }

  @override
  String get checksPassing => 'Checks passing';

  @override
  String get checksRunning => 'Checks running';

  @override
  String get needsYourReview => 'Needs your review';

  @override
  String get checks => 'Checks';

  @override
  String get noReviewersAssigned => 'No reviewers assigned';

  @override
  String get noAssignees => 'No assignees';

  @override
  String get loadingEllipsis => 'Loading…';

  @override
  String get loadingChecks => 'Loading checks…';

  @override
  String get noChecksYet => 'No checks have run yet';

  @override
  String get noChangesToReview => 'No changes to review';

  @override
  String prChecksCountFailed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count failed',
      one: '1 failed',
    );
    return '$_temp0';
  }

  @override
  String prChecksCountRunning(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count running',
      one: '1 running',
    );
    return '$_temp0';
  }

  @override
  String prChecksCountSkipped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count skipped',
      one: '1 skipped',
    );
    return '$_temp0';
  }

  @override
  String prChecksCountCancelled(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cancelled',
      one: '1 cancelled',
    );
    return '$_temp0';
  }

  @override
  String prChecksCountNeutral(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count neutral',
      one: '1 neutral',
    );
    return '$_temp0';
  }

  @override
  String prChecksCountPassed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count passed',
      one: '1 passed',
    );
    return '$_temp0';
  }

  @override
  String get prChecksOpenActions => 'Open all checks';

  @override
  String get prChecksFixWithAgent => 'Fix all with agent';

  @override
  String prChecksMoreFailed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count more failed checks',
      one: '1 more failed check',
    );
    return '$_temp0';
  }

  @override
  String get prCheckConclusionTimedOut => 'Timed out';

  @override
  String get prCheckConclusionActionRequired => 'Action required';

  @override
  String get prCheckRerun => 'Re-run';

  @override
  String prCheckRerunNamed(String name) {
    return 'Re-run $name';
  }

  @override
  String prCheckRerunFailed(String name) {
    return 'Couldn\'t re-run $name';
  }

  @override
  String get prCheckRerunNotRerunnable =>
      'This check can\'t be re-run from here. Only a failed or cancelled GitHub Actions job of the latest commit can.';

  @override
  String get prCheckRerunForbidden =>
      'GitHub didn\'t allow the re-run. You need write access to the repository, and the GitHub App needs read and write access to Actions.';

  @override
  String get showMore => 'Show more';

  @override
  String get showLess => 'Show less';

  @override
  String get backToPullRequests => 'Back to pull requests';

  @override
  String get pullRequestNotFound => 'Pull request not found';

  @override
  String get pullRequestNotFoundBody =>
      'It may have been merged, closed, or moved.';

  @override
  String get couldntLoadPullRequest => 'Couldn\'t load this pull request';

  @override
  String get showDetails => 'Show details';

  @override
  String get noDescriptionProvided => 'No description provided.';

  @override
  String get factsHint => 'Facts will appear here as your agents learn.';

  @override
  String get noFactsMatch => 'No facts match your search';

  @override
  String get memoryLoadError => 'Couldn\'t load memory';

  @override
  String get sortRecent => 'Recent';

  @override
  String get sortConfidence => 'Confidence';

  @override
  String get confidenceTooltip =>
      'How sure agents are that this fact is true, from 0 to 100%.';

  @override
  String get supersededTooltip => 'A newer fact has replaced this one.';

  @override
  String get domain => 'Domain';

  @override
  String get fitToView => 'Fit to view';

  @override
  String get project => 'Project';

  @override
  String get newProject => 'New project';

  @override
  String get editProject => 'Edit project';

  @override
  String get deleteProject => 'Delete project';

  @override
  String get noProject => 'No project';

  @override
  String get allTickets => 'All tickets';

  @override
  String get projectNamePlaceholder => 'Project name';

  @override
  String get projectDescriptionPlaceholder => 'Description (optional)';

  @override
  String get projectColorLabel => 'Color';

  @override
  String get noProjectsYet => 'No projects yet';

  @override
  String get projectTicketsEmpty => 'No tickets in this project yet';

  @override
  String get createProject => 'Create project';

  @override
  String projectProgress(int done, int total) {
    return '$done of $total done';
  }

  @override
  String deleteProjectConfirm(String name) {
    return 'Delete \"$name\"? Its tickets are kept and removed from the project.';
  }

  @override
  String get projectStatusActive => 'Active';

  @override
  String get projectStatusCompleted => 'Completed';

  @override
  String get projectStatusArchived => 'Archived';

  @override
  String get markProjectCompleted => 'Mark completed';

  @override
  String get markProjectActive => 'Mark active';

  @override
  String get archiveProject => 'Archive';

  @override
  String get restoreProject => 'Restore';

  @override
  String get relations => 'Relations';

  @override
  String get relateTo => 'Relate to';

  @override
  String get relationSubIssueOf => 'Sub-issue of…';

  @override
  String get relationParentOf => 'Parent of…';

  @override
  String get relationBlockedBy => 'Blocked by…';

  @override
  String get relationBlocking => 'Blocking…';

  @override
  String get relationRelatedTo => 'Related to…';

  @override
  String get relationDuplicateOf => 'Duplicate of…';

  @override
  String get relationGroupParent => 'Parent';

  @override
  String get relationGroupSubIssues => 'Sub-issues';

  @override
  String get relationGroupBlockedBy => 'Blocked by';

  @override
  String get relationGroupBlocking => 'Blocking';

  @override
  String get relationGroupRelated => 'Related';

  @override
  String get relationGroupDuplicateOf => 'Duplicate of';

  @override
  String get relationGroupDuplicatedBy => 'Duplicated by';

  @override
  String get copyId => 'Copy ID';

  @override
  String get ticketIdCopied => 'Copied ticket ID';

  @override
  String get searchTicketsHint => 'Search tickets…';

  @override
  String get noMatchingTickets => 'No tickets match';

  @override
  String get clearAll => 'Clear all';

  @override
  String reviewSummary(int prs, int repos) {
    String _temp0 = intl.Intl.pluralLogic(
      prs,
      locale: localeName,
      other: '$prs PRs',
      one: '1 PR',
    );
    String _temp1 = intl.Intl.pluralLogic(
      repos,
      locale: localeName,
      other: '$repos repos',
      one: '1 repo',
    );
    return '$_temp0 awaiting your review across $_temp1';
  }

  @override
  String get manageWorkspacesSubtitle =>
      'Rename a workspace and change its mark — pick one on the left to edit it.';

  @override
  String workspaceReposMembers(int repos, int members) {
    String _temp0 = intl.Intl.pluralLogic(
      repos,
      locale: localeName,
      other: '$repos repos',
      one: '1 repo',
      zero: 'No repos',
    );
    String _temp1 = intl.Intl.pluralLogic(
      members,
      locale: localeName,
      other: '$members members',
      one: '1 member',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String get workspaceFactMembers => 'Members';

  @override
  String get identity => 'Identity';

  @override
  String get uploadImage => 'Upload image';

  @override
  String get failedToSaveLogo =>
      'Failed to save the logo image. Make sure the app can read the selected file.';

  @override
  String get workspaceLogoHint =>
      'PNG, JPG or GIF up to 2 MB. Otherwise we\'ll use the workspace initial.';

  @override
  String get workspaceNameFieldHelp =>
      'Shown in the switcher, the breadcrumb and on every screen.';

  @override
  String get dangerZone => 'Danger zone';

  @override
  String get deleteThisWorkspace => 'Delete this workspace';

  @override
  String deleteWorkspaceLongDescription(String name) {
    return 'Permanently removes $name, its repository connections, agents and memory. This can\'t be undone.';
  }

  @override
  String get discard => 'Discard';

  @override
  String discardChangesQuestion(String name) {
    return 'Discard unsaved changes to $name?';
  }

  @override
  String get workspaceUpdated => 'Workspace updated';

  @override
  String get editTitle => 'Edit title';

  @override
  String get editDescription => 'Edit description';

  @override
  String get addDescription => 'Add a description';

  @override
  String get prTitlePlaceholder => 'Title';

  @override
  String get prBodyPlaceholder => 'Leave a description';

  @override
  String get write => 'Write';

  @override
  String get overview => 'Overview';

  @override
  String get noFilesChanged => 'No files changed';

  @override
  String get diff => 'Diff';

  @override
  String get preview => 'Preview';

  @override
  String get imageDiffModeTwoUp => '2-up';

  @override
  String get imageDiffModeSwipe => 'Swipe';

  @override
  String get imageDiffModeDifference => 'Difference';

  @override
  String imageDiffChangedPercent(String percent) {
    return '$percent% changed';
  }

  @override
  String get imageDiffPictures => 'Pictures';

  @override
  String get imageDiffSource => 'Source';

  @override
  String get imageDiffDeleted => 'Deleted';

  @override
  String get imageDiffAdded => 'Added';

  @override
  String imageDiffDimensions(int width, int height) {
    return 'W: ${width}px | H: ${height}px';
  }

  @override
  String get outdated => 'Outdated';

  @override
  String get outdatedComments => 'Outdated comments';

  @override
  String outdatedCountLabel(int count) {
    return '$count outdated';
  }

  @override
  String get prTemplateLabel => 'Template';

  @override
  String get prTemplateDefault => 'Default';

  @override
  String get addReviewers => 'Add reviewers';

  @override
  String get reRequestReview => 'Re-request review';

  @override
  String reRequestReviewFor(String label) {
    return 'Re-request review from $label';
  }

  @override
  String get addAssignees => 'Add assignees';

  @override
  String get addLabels => 'Add labels';

  @override
  String get searchLabels => 'Search labels…';

  @override
  String get noMatchingLabels => 'No matching labels';

  @override
  String removeLabel(String label) {
    return 'Remove $label';
  }

  @override
  String get searchUsers => 'Search people…';

  @override
  String get searchReviewers => 'Search people and teams…';

  @override
  String get usersSectionLabel => 'People';

  @override
  String get userStatusBusy => 'Busy';

  @override
  String get teamsSectionLabel => 'Teams';

  @override
  String get suggestedReviewers => 'Suggested reviewers';

  @override
  String get noMatchingUsers => 'No matching people';

  @override
  String get noMatchingReviewers => 'No matches';

  @override
  String get requiredByCodeOwners => 'Required by code owners';

  @override
  String get reviewRequestedWhenReady => 'Review requested once marked ready';

  @override
  String get codeOwnerOfFile => 'You are a code owner of this file';

  @override
  String get prFilterOwnedFilesOnly => 'Only files I own';

  @override
  String reviewedOnBehalfOf(String login) {
    return 'via $login';
  }

  @override
  String get team => 'Team';

  @override
  String get markdownBold => 'Bold';

  @override
  String get markdownItalic => 'Italic';

  @override
  String get markdownHeading => 'Heading';

  @override
  String get markdownBulletList => 'Bulleted list';

  @override
  String get markdownChecklist => 'Checklist';

  @override
  String get markdownCode => 'Code';

  @override
  String get markdownLink => 'Link';

  @override
  String get markdownQuote => 'Quote';

  @override
  String get markdownTabIndentHint =>
      'Tab indents here. Press Esc, then Tab to move to the next control.';

  @override
  String get messageAuthorYou => 'You';

  @override
  String systemMessageLabel(String content) {
    return 'System: $content';
  }

  @override
  String retryUploadNamed(String name) {
    return 'Retry upload of $name';
  }

  @override
  String selectItemNamed(String name) {
    return 'Select $name';
  }

  @override
  String get linkPullRequest => 'Link pull request';

  @override
  String get addRelation => 'Add relation';

  @override
  String get playbackPosition => 'Playback position';

  @override
  String get prNewChangesRefreshDiff => 'New changes — Refresh diff';

  @override
  String get notificationsDeliverySchedule => 'Delivery schedule';

  @override
  String get notificationsDeliveryScheduleSubtitle =>
      'How non-urgent notifications are batched and delivered.';

  @override
  String get notificationsDeliveryRealtime => 'Real-time';

  @override
  String get notificationsDeliveryEvery2Hours => 'Every 2 hours';

  @override
  String get notificationsDeliveryDailyDigest => 'Daily digest';

  @override
  String get notificationsQuietHours => 'Quiet hours';

  @override
  String notificationsQuietHoursOn(String start, String end) {
    return 'Non-urgent notifications suppressed $start–$end.';
  }

  @override
  String get notificationsQuietHoursOff =>
      'Non-urgent notifications deliver at any time.';

  @override
  String get toolCalls => 'Tool calls';

  @override
  String get markdownSupported => 'Markdown is supported';

  @override
  String get markdownAttachImages => 'Click to add images';

  @override
  String failedToUpdateTitle(String error) {
    return 'Couldn\'t update title: $error';
  }

  @override
  String failedToUpdateDescription(String error) {
    return 'Couldn\'t update description: $error';
  }

  @override
  String failedToUpdateReviewers(String error) {
    return 'Couldn\'t update reviewers: $error';
  }

  @override
  String failedToUpdateAssignees(String error) {
    return 'Couldn\'t update assignees: $error';
  }

  @override
  String failedToUpdateLabels(String error) {
    return 'Couldn\'t update labels: $error';
  }

  @override
  String get discardChangesConfirm => 'Discard your changes?';

  @override
  String get newPr => 'New PR';

  @override
  String get openPullRequest => 'Open a pull request';

  @override
  String get composePrSubtitle =>
      'From a branch you\'ve pushed — no agents or tickets involved';

  @override
  String get createAsDraft => 'Create as draft';

  @override
  String get composePrPickBranches =>
      'Pick a base and compare branch to preview the changes.';

  @override
  String get composePrNothingToCompare =>
      'There are no changes between these branches.';

  @override
  String get repository => 'Repository';

  @override
  String get baseBranchLabel => 'Base';

  @override
  String get compareBranchLabel => 'Compare';

  @override
  String get selectBranch => 'Select a branch';

  @override
  String get navMeetings => 'Meetings';

  @override
  String get meetingsNoWorkspace => 'Select a workspace to see meetings.';

  @override
  String get meetingsEmpty => 'No meetings yet';

  @override
  String get meetingsEmptyHint =>
      'Record your first meeting — audio stays on this device and the agent turns it into notes, decisions and action items.';

  @override
  String get meetingNotesHint =>
      'Jot quick notes — the agent expands them after the meeting.';

  @override
  String get meetingSpeakerMe => 'You';

  @override
  String get meetingStatusRecording => 'Recording';

  @override
  String get meetingStatusPaused => 'Paused';

  @override
  String get meetingStatusProcessing => 'Processing';

  @override
  String get meetingStatusDone => 'Done';

  @override
  String get meetingStatusFailed => 'Failed';

  @override
  String get meetingsSubtitle =>
      'Captured and transcribed on this device, then summarized by an agent.';

  @override
  String get meetingsRecordMeeting => 'Record meeting';

  @override
  String meetingsProcessingNow(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count processing now',
      one: '1 processing now',
    );
    return '$_temp0';
  }

  @override
  String get meetingsLiveOpen => 'Open recording';

  @override
  String get meetingTemplateShort => 'Template';

  @override
  String get meetingsFilterAll => 'All';

  @override
  String get meetingsFilterDone => 'Done';

  @override
  String get meetingsFilterProcessing => 'Processing';

  @override
  String get meetingsSearchHint => 'Filter by title, person, app…';

  @override
  String get meetingsBucketToday => 'Today';

  @override
  String get meetingsBucketYesterday => 'Yesterday';

  @override
  String get meetingsBucketEarlierThisWeek => 'Earlier this week';

  @override
  String get meetingsBucketLastWeek => 'Last week';

  @override
  String get meetingsBucketOlder => 'Older';

  @override
  String meetingsDecisionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count decisions',
      one: '1 decision',
    );
    return '$_temp0';
  }

  @override
  String meetingsActionItemsProgress(int done, int total) {
    return '$done / $total action items';
  }

  @override
  String get meetingsTranscribing => 'transcribing & summarizing…';

  @override
  String get meetingsOpenAction => 'Open';

  @override
  String get meetingsStopProcessing => 'Stop';

  @override
  String get meetingsStillTranscribing =>
      'Still transcribing — the summary appears when it finishes.';

  @override
  String get meetingsNoMatch => 'No meetings match';

  @override
  String get meetingsNoMatchHint => 'Try a different filter or search term.';

  @override
  String get meetingBackAllMeetings => 'All meetings';

  @override
  String get meetingReRunSummary => 'Re-run summary';

  @override
  String get meetingExport => 'Export';

  @override
  String get meetingAugmentingBanner =>
      'Augmenting your notes from the transcript — extracting decisions and action items…';

  @override
  String get meetingTabNotes => 'Notes';

  @override
  String get meetingTabTranscript => 'Transcript';

  @override
  String get meetingTabActionItems => 'Action items';

  @override
  String get meetingTabDecisions => 'Decisions';

  @override
  String get meetingNotesEnhancedToggle => 'Enhanced';

  @override
  String get meetingNotesYoursToggle => 'Your notes';

  @override
  String get meetingEnhancedByAgent => 'Enhanced by agent · from transcript';

  @override
  String get meetingEnhancedPending =>
      'The agent is still working on this summary.';

  @override
  String get meetingNotesEmpty => 'No enhanced notes yet.';

  @override
  String get meetingNotesSavedLocally => 'Saved locally';

  @override
  String get meetingNotesSaving => 'Saving…';

  @override
  String get meetingViewFullTranscript => 'View full transcript';

  @override
  String get meetingTranscriptSearchHint => 'Search the transcript…';

  @override
  String get meetingSpeakerEveryone => 'Everyone';

  @override
  String get meetingSpeakerOthers => 'Others';

  @override
  String get meetingTranscriptEmpty => 'No transcript yet.';

  @override
  String get meetingActionItemsEmpty => 'No action items extracted.';

  @override
  String get meetingActionItemFrom => 'from this meeting';

  @override
  String get meetingCreateTicket => 'Create ticket';

  @override
  String meetingTicketCreated(String key) {
    return 'Ticket $key created and dispatched.';
  }

  @override
  String get meetingTicketFailed => 'Couldn\'t create the ticket.';

  @override
  String get meetingDecisionsEmpty => 'No decisions logged.';

  @override
  String get meetingEditTitle => 'Edit title';

  @override
  String get meetingTitleLabel => 'Title';

  @override
  String get meetingAddActionItem => 'Add action item';

  @override
  String get meetingEditActionItem => 'Edit action item';

  @override
  String get meetingDeleteActionItem => 'Delete action item';

  @override
  String get meetingActionItemContentLabel => 'Action item';

  @override
  String get meetingActionItemContentHint => 'What needs to happen?';

  @override
  String get meetingActionItemOwnerLabel => 'Owner';

  @override
  String get meetingActionItemOwnerHint => 'Who\'s responsible? (optional)';

  @override
  String get meetingAddDecision => 'Add decision';

  @override
  String get meetingEditDecision => 'Edit decision';

  @override
  String get meetingDeleteDecision => 'Delete decision';

  @override
  String get meetingDecisionContentLabel => 'Decision';

  @override
  String get meetingDecisionContentHint => 'What was decided?';

  @override
  String get meetingReRunStarted =>
      'Re-running the summarizer on the transcript…';

  @override
  String get meetingReRunNoTranscript =>
      'There\'s no transcript to summarize yet.';

  @override
  String get meetingNotesEmptyDescription =>
      'Generate them from the transcript, or write your own.';

  @override
  String get meetingNotesGenerate => 'Generate notes';

  @override
  String get meetingNotesWriteOwn => 'Write your own';

  @override
  String get meetingNothingTranscribed => 'Nothing was transcribed.';

  @override
  String get meetingNothingTranscribedDescription =>
      'There\'s no transcript to summarize, but you can still keep your own notes.';

  @override
  String get meetingOverviewSpeakers => 'Speakers';

  @override
  String get meetingOverviewSpeakersEmpty =>
      'Talk time per speaker appears once there\'s a transcript.';

  @override
  String meetingOverviewMoreSpeakers(int count) {
    return '+$count more';
  }

  @override
  String meetingOverviewSpeakerShare(
    String name,
    String share,
    String duration,
  ) {
    return '$name: $share of talk time, $duration';
  }

  @override
  String get meetingOverviewActionItemsAllDone => 'All action items are done.';

  @override
  String meetingOverviewViewAll(int count) {
    return 'View all $count';
  }

  @override
  String get meetingExportCopied =>
      'Notes copied to the clipboard as Markdown.';

  @override
  String get meetingExportSaved => 'Meeting exported.';

  @override
  String meetingExportFailed(String error) {
    return 'Export failed: $error';
  }

  @override
  String get meetingExportNothing => 'There\'s nothing to export yet.';

  @override
  String get meetingPlaybackPlay => 'Play';

  @override
  String get meetingPlaybackPause => 'Pause';

  @override
  String get meetingPlaybackUnavailable =>
      'Audio playback is unavailable on this device.';

  @override
  String get meetingDetectedTitle => 'Meeting detected';

  @override
  String meetingDetectedSubtitle(String label) {
    return 'Looks like \"$label\" is happening. Record it?';
  }

  @override
  String get meetingDetectedSubtitleGeneric =>
      'Looks like a meeting is happening. Record it?';

  @override
  String get meetingDetectedDismiss => 'Dismiss';

  @override
  String get meetingAutoStopTitle => 'This meeting looks over. Stop recording?';

  @override
  String get meetingAutoStopStop => 'Stop';

  @override
  String get meetingAutoStopKeep => 'Keep recording';

  @override
  String get meetingAutoDetect => 'Auto-detect meetings';

  @override
  String get meetingAutoDetectDescription =>
      'Watch the calendar and conferencing apps and offer to record when a meeting starts.';

  @override
  String get meetingsRecordingCrumb => 'Recording…';

  @override
  String get meetingRecordTitleHint => 'Meeting title';

  @override
  String get meetingRecordTappingLabel => 'Tapping:';

  @override
  String get meetingRecordMic => 'Mic';

  @override
  String get meetingRecordSystemAudio => 'System audio';

  @override
  String get meetingRecordPause => 'Pause';

  @override
  String get meetingRecordResume => 'Resume';

  @override
  String get meetingRecordStop => 'Stop & summarize';

  @override
  String get meetingRecordYourNotes => 'Your notes';

  @override
  String get meetingRecordNotesPlaceholder =>
      'Type while you listen. A few fragments is enough — after you stop, the agent expands them using the transcript.';

  @override
  String get meetingRecordLiveTranscript => 'Live transcript';

  @override
  String get meetingRecordDecoding => 'decoding on-device';

  @override
  String get meetingRecordListening =>
      'Listening… speech appears here within a second or two, tagged You / Others.';

  @override
  String get meetingRecordPausedHint =>
      'Paused — audio is ignored until you resume.';

  @override
  String get meetingRecordNotActive => 'No active recording.';

  @override
  String get meetingHudRecording => 'recording';

  @override
  String get meetingHudPaused => 'paused';

  @override
  String get meetingHudOpen => 'Open';

  @override
  String get meetingHudStop => 'Stop';

  @override
  String get meetingToolbarPopOut => 'Pop out';

  @override
  String get meetingToolbarHoldToStop => 'Hold to stop recording';

  @override
  String get meetingToolbarSemanticLabel => 'Meeting recording toolbar';

  @override
  String get orchestrate => 'Orchestrate';

  @override
  String get messageFailed => 'Run failed';

  @override
  String get turnLimitReached =>
      'Stopped at the turn limit — reply to continue';

  @override
  String get retried => 'Retried';

  @override
  String replyingTo(String name) {
    return 'replying to $name';
  }

  @override
  String get transcriptThinking => 'Thinking…';

  @override
  String transcriptThoughtFor(String duration) {
    return 'Thought for $duration';
  }

  @override
  String get transcriptStatusMakingEdits => 'Making edits…';

  @override
  String get transcriptStatusReadingFiles => 'Reading files…';

  @override
  String get transcriptStatusSearching => 'Searching codebase…';

  @override
  String get transcriptStatusRunningCommands => 'Running commands…';

  @override
  String get transcriptStatusResponding => 'Responding…';

  @override
  String transcriptStatusRunningTool(String tool) {
    return 'Running $tool…';
  }

  @override
  String get transcriptInput => 'Input';

  @override
  String get transcriptOutput => 'Output';

  @override
  String get transcriptErrorLabel => 'Error';

  @override
  String get transcriptSandboxBlocked => 'Sandbox blocked an action';

  @override
  String transcriptShowFullOutput(int kb) {
    return 'Show full output (+$kb KB)';
  }

  @override
  String transcriptShowAllLines(int count) {
    return 'Show all $count lines';
  }

  @override
  String transcriptShowingFirstLines(int count) {
    return 'Showing first $count lines';
  }

  @override
  String get transcriptGrepNoMatches => 'No matches';

  @override
  String transcriptGrepStats(int matches, int files) {
    String _temp0 = intl.Intl.pluralLogic(
      matches,
      locale: localeName,
      other: '$matches matches',
      one: '1 match',
    );
    String _temp1 = intl.Intl.pluralLogic(
      files,
      locale: localeName,
      other: '$files files',
      one: '1 file',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String meetingSpeakerPerson(int number) {
    return 'Person $number';
  }

  @override
  String get meetingRenameSpeakerTooltip => 'Rename speaker';

  @override
  String get meetingRenameSpeakerTitle => 'Rename speaker';

  @override
  String get meetingSpeakerNameLabel => 'Name';

  @override
  String get meetingSpeakerSuggestFromCalendar =>
      'From this meeting\'s invitees';

  @override
  String get meetingRenameSpeakerApplyAll =>
      'Apply to all blocks from this speaker';

  @override
  String get meetingRenameSpeakerScopeHint =>
      'When off, only the selected line is renamed.';

  @override
  String get meetingLinkEvent => 'Link to event';

  @override
  String get meetingChangeEvent => 'Change event';

  @override
  String get meetingLinkEventTitle => 'Link to a calendar event';

  @override
  String get meetingLinkEventSearchHint => 'Search events';

  @override
  String get meetingLinkEventEmpty => 'No nearby calendar events';

  @override
  String get meetingUnlinkEvent => 'Remove link';

  @override
  String get calendarLinkExistingMeeting => 'Link to existing meeting';

  @override
  String get calendarLinkMeetingTitle => 'Link a meeting';

  @override
  String get calendarLinkMeetingSearchHint => 'Search meetings';

  @override
  String get calendarLinkMeetingEmpty => 'No meetings to link';

  @override
  String get meetingRenameSpeakerFailed => 'Couldn\'t rename the speaker';

  @override
  String get calendarLinkUpdateFailed => 'Couldn\'t update the calendar link';

  @override
  String get rename => 'Rename';

  @override
  String get notNow => 'Not now';

  @override
  String get meetingSaveVoiceProfileTitle => 'Save voice profile?';

  @override
  String meetingSaveVoiceProfileBody(String name) {
    return 'Recognize $name automatically in future meetings by saving their voiceprint.';
  }

  @override
  String meetingVoiceProfileSaved(String name) {
    return 'Saved voice profile for $name';
  }

  @override
  String get meetingVoiceProfileSaveFailed =>
      'Couldn\'t save the voice profile';

  @override
  String get voiceProfilesSection => 'Voice profiles';

  @override
  String get voiceProfilesDescription =>
      'Saved voices are recognized automatically in future meetings.';

  @override
  String get voiceProfilesEmpty =>
      'No saved voices yet. Name a speaker in a meeting transcript, then choose \"Save voice profile\".';

  @override
  String voiceProfileSamples(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count samples',
      one: '1 sample',
    );
    return '$_temp0';
  }

  @override
  String get renameVoiceProfileTitle => 'Rename voice profile';

  @override
  String get deleteVoiceProfileTitle => 'Delete voice profile?';

  @override
  String deleteVoiceProfileBody(String name) {
    return 'Stop recognizing $name? Their saved voiceprint is removed. Names already applied in past meetings are kept.';
  }

  @override
  String get connectedLabel => 'Connected';

  @override
  String get ideTabGeneral => 'General';

  @override
  String get ideTabExplorer => 'Explorer';

  @override
  String get ideTabSourceControl => 'Source control';

  @override
  String get generalSectionTodos => 'Todos';

  @override
  String get generalSectionGoals => 'Goals';

  @override
  String get goalRunStatusActive => 'Active';

  @override
  String get goalRunStatusPaused => 'Paused';

  @override
  String get goalRunStatusCompleted => 'Completed';

  @override
  String get goalRunStatusFailed => 'Failed';

  @override
  String get goalRunStatusCancelled => 'Cancelled';

  @override
  String get goalRunStatusBudgetExhausted => 'Budget exhausted';

  @override
  String get goalRunPause => 'Pause goal';

  @override
  String get goalRunResume => 'Resume goal';

  @override
  String goalRunResumeRaise(String cap) {
    return 'Resume · raise cap to $cap';
  }

  @override
  String get goalRunStop => 'Stop goal';

  @override
  String get generalSectionAgents => 'Agents';

  @override
  String get generalSectionTerminals => 'Terminals';

  @override
  String get generalTodosEmpty => 'No todos yet';

  @override
  String agentsPanelStopChild(String title) {
    return 'Stop $title';
  }

  @override
  String get agentMessageKindQuestion => 'Question';

  @override
  String get agentMessageKindAnswer => 'Answer';

  @override
  String get agentMessageKindProgress => 'Progress';

  @override
  String get agentMessageKindReport => 'Report';

  @override
  String agentMessageRowSemantics(String from, String to) {
    return 'Message from $from to $to';
  }

  @override
  String agentMessageOpenConversation(String title) {
    return 'Open $title';
  }

  @override
  String get generalTerminalsEmpty => 'No terminals open';

  @override
  String get generalSectionBrowsers => 'Browsers';

  @override
  String get generalSectionComputers => 'Computers';

  @override
  String get generalBrowsersEmpty => 'No browsers open';

  @override
  String get generalComputersEmpty => 'No computers open';

  @override
  String get generalSectionPhones => 'Phones';

  @override
  String get generalPhonesEmpty => 'No phones open';

  @override
  String get pauseAgent => 'Pause agent';

  @override
  String get resumeAgent => 'Resume agent';

  @override
  String get agentCannotPause =>
      'This agent can\'t be paused — stop it instead.';

  @override
  String get goalClear => 'Clear goal';

  @override
  String get undoLabelGoalClear => 'clear goal';

  @override
  String get todoStatusPending => 'Not started';

  @override
  String get todoStatusInProgress => 'In progress';

  @override
  String get todoStatusCompleted => 'Done';

  @override
  String get reorderTodo => 'Reorder todo';

  @override
  String get focusTerminal => 'Focus terminal';

  @override
  String get focusMachine => 'Focus machine';

  @override
  String get focusBrowser => 'Focus browser';

  @override
  String get todoEditorTitle => 'Edit todos';

  @override
  String get todoEditorHint =>
      'One item per line. Use - [ ] for pending, - [~] for in progress, - [x] for done.';

  @override
  String get todoNeedsText => 'Add some text after the command';

  @override
  String get todoNotFound => 'No matching todo';

  @override
  String get todoCleared => 'Cleared the todo list';

  @override
  String get todoNothingToCopy => 'Nothing to copy';

  @override
  String todoAdded(String content) {
    return 'Added \"$content\"';
  }

  @override
  String todoStarted(String content) {
    return 'Started \"$content\"';
  }

  @override
  String todoCompleted(String content) {
    return 'Completed \"$content\"';
  }

  @override
  String todoRemoved(String content) {
    return 'Removed \"$content\"';
  }

  @override
  String todoCopied(int count) {
    return 'Copied $count items';
  }

  @override
  String todoImported(int count) {
    return 'Imported $count items';
  }

  @override
  String todoUnknownSubcommand(String name) {
    return 'Unknown todo command \"$name\"';
  }

  @override
  String get terminal => 'Terminal';

  @override
  String get ideCloseTab => 'Close tab';

  @override
  String get ideReopenClosedTab => 'Reopen closed tab';

  @override
  String get ideSplitEditor => 'Split editor';

  @override
  String get ideSplitRight => 'Split right';

  @override
  String get ideSplitDown => 'Split down';

  @override
  String get ideSplitLeft => 'Split left';

  @override
  String get ideSplitUp => 'Split up';

  @override
  String get ideCloseGroup => 'Close group';

  @override
  String get ideCloseOthers => 'Close others';

  @override
  String get ideCloseToRight => 'Close to the right';

  @override
  String get ideCloseSaved => 'Close saved';

  @override
  String get ideCloseAll => 'Close all';

  @override
  String get ideSplit => 'Split';

  @override
  String get ideToggleSidebar => 'Toggle sidebar';

  @override
  String get ideNewTab => 'Open editor';

  @override
  String get ideNewTabMenu => 'New tab';

  @override
  String ideReviewCodeInRepo(String repo) {
    return 'Review code ($repo)';
  }

  @override
  String get ideRevertConfirmTitle => 'Revert changes';

  @override
  String get ideRevertUntracked => 'Untracked files can\'t be reverted';

  @override
  String get ideRevertFailed =>
      'Couldn\'t revert the files. The conversation worktree may be unavailable.';

  @override
  String ideRevertSomeSkipped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count files',
      one: '1 file',
    );
    return '$_temp0 couldn\'t be reverted (untracked).';
  }

  @override
  String get ideSearchMatchCase => 'Match case';

  @override
  String get ideSearchWholeWord => 'Whole word';

  @override
  String get ideSearchRegex => 'Regex';

  @override
  String get ideSearchFilters => 'Search filters';

  @override
  String get ideSearchFilesToInclude => 'Files to include';

  @override
  String get ideSearchFilesToExclude => 'Files to exclude';

  @override
  String get ideNoOpenTabs => 'No open tabs — use + to open';

  @override
  String get ideBrowserAddressHint => 'Enter address or search';

  @override
  String get ideSimpleWebBrowser => 'Simple web browser';

  @override
  String get ideWebBrowser => 'Web browser';

  @override
  String get ideBrowserEnterUrl =>
      'Enter a URL in the address bar to start browsing';

  @override
  String get ideCodeServer => 'Editor';

  @override
  String ideUnsavedChangesTitle(String fileName) {
    return 'Save changes to $fileName?';
  }

  @override
  String get ideUnsavedChangesBody =>
      'Your changes will be lost if you don\'t save them.';

  @override
  String get ideDontSave => 'Don\'t save';

  @override
  String get editorAutoSave => 'Auto save';

  @override
  String get editorAutoSaveDescription =>
      'Automatically save changes in the embedded editor.';

  @override
  String get editorAutoSaveOff => 'Off';

  @override
  String get editorAutoSaveAfterDelay => 'After a delay';

  @override
  String get editorAutoSaveOnFocusChange => 'On focus change';

  @override
  String get ideCodeServerUnavailable =>
      'Code-server is not available on this server';

  @override
  String get ideCodeServerUnavailableHint =>
      'Install code-server (coder/code-server) on the server host, then reopen the editor.';

  @override
  String get ideCodeServerInstalling => 'Preparing editor…';

  @override
  String get ideCodeServerOpenInBrowser => 'Open editor in browser';

  @override
  String get ideCodeServerError => 'Couldn\'t open the editor';

  @override
  String get paneSuspendedCaption =>
      'Suspended to save resources — it reloads when focused';

  @override
  String get ideFolderLoadFailed => 'Couldn\'t load this folder';

  @override
  String get ideFileSearchFailed => 'Couldn\'t search files';

  @override
  String get ideSearchInFiles => 'Search in files';

  @override
  String get ideNoContentMatches => 'No matches';

  @override
  String get ideSourceControlCreatePr => 'Create pull request';

  @override
  String get ideSourceControlNoChanges => 'No changes';

  @override
  String get noReposInConversation => 'No repositories in this conversation';

  @override
  String get ideSourceControlNoSpace =>
      'Open a conversation to see its changes';

  @override
  String get ideFileLoading => 'Loading…';

  @override
  String get ideFileBinary => 'Binary file';

  @override
  String get mcpApprovalMode => 'Tool approval';

  @override
  String get mcpApprovalModeDescription =>
      'Which actions of Control Center\'s own tools, called through its MCP endpoint or by its agents, run without asking. Reads are always allowed; higher tiers prompt. Servers inside a run follow that run\'s action policy.';

  @override
  String get mcpApprovalAlwaysAsk => 'Always ask';

  @override
  String get mcpApprovalWrite => 'Auto-approve writes';

  @override
  String get mcpApprovalYolo => 'Auto-approve all';

  @override
  String get mcpReconnect => 'Reconnect';

  @override
  String get mcpStatusConnected => 'Connected';

  @override
  String get mcpStatusConnecting => 'Connecting…';

  @override
  String get mcpStatusNeedsAuth => 'Needs authorization';

  @override
  String get mcpStatusFailed => 'Failed';

  @override
  String get mcpStatusCircuitOpen => 'Paused';

  @override
  String get mcpStatusDisabled => 'Disabled';

  @override
  String get providersAndModels => 'Providers & models';

  @override
  String get providersAndModelsDescription =>
      'List every provider the built-in agent can use — set an API key or log in with your browser, see each connected provider\'s models and pricing and govern which providers this workspace may use.';

  @override
  String get syncNow => 'Sync now';

  @override
  String syncNowResult(int applied, int failed) {
    return 'Sync complete — $applied applied, $failed failed';
  }

  @override
  String syncNowFailed(String error) {
    return 'Sync failed: $error';
  }

  @override
  String get denied => 'Denied';

  @override
  String get allowed => 'Allowed';

  @override
  String allowProviderSemantic(String provider) {
    return 'Allow $provider';
  }

  @override
  String enabledViaEnv(String key) {
    return 'Enabled via $key';
  }

  @override
  String costPerMillion(String input, String output) {
    return '$input / $output per 1M';
  }

  @override
  String contextTokens(String tokens) {
    return '$tokens context';
  }

  @override
  String get subscriptionUsage => 'Subscription usage';

  @override
  String get subscriptionUsageUnavailable => 'Unavailable';

  @override
  String get subscriptionUsageExhausted => 'Quota exhausted';

  @override
  String get subscriptionUsageSignInRequired => 'Sign in again';

  @override
  String get subscriptionUsageSignInExpired =>
      'Sign-in expired, renews on the next run';

  @override
  String subscriptionUsagePercentUsed(int percent) {
    return '$percent% used';
  }

  @override
  String resetsIn(String duration) {
    return 'Resets in $duration';
  }

  @override
  String get feedbackHelpful => 'This was helpful';

  @override
  String get feedbackNotHelpful => 'This wasn\'t helpful';

  @override
  String get modeAgent => 'Agent';

  @override
  String get modePlan => 'Plan';

  @override
  String get modeReview => 'Review';

  @override
  String get modeOrchestrate => 'Orchestrate';

  @override
  String get modeAgentDescription =>
      'Works on the task itself: reads, edits files and runs commands.';

  @override
  String get modePlanDescription =>
      'Reads and proposes a plan for you to approve. Changes nothing until you do.';

  @override
  String get modeReviewDescription =>
      'Reviews the work and reports findings. Changes nothing.';

  @override
  String get modeOrchestrateDescription =>
      'Delegates the work to child conversations and supervises them. It cannot edit files or run commands itself.';

  @override
  String get editorTheme => 'Editor theme';

  @override
  String get editorThemeDescription =>
      'Import a VS Code color theme so the embedded diff and editor match your IDE.';

  @override
  String get editorThemePasteHint =>
      'Paste the contents of a VS Code color-theme JSON file';

  @override
  String get editorThemeImported => 'Theme imported';

  @override
  String get editorThemeInvalid =>
      'That doesn\'t look like a valid VS Code theme';

  @override
  String get importTheme => 'Import theme';

  @override
  String get clearTheme => 'Clear theme';

  @override
  String get openInDiffViewer => 'Open in diff viewer';

  @override
  String get shellCommand => 'Command';

  @override
  String get shellOutput => 'Output';

  @override
  String get revertToHere => 'Revert to here';

  @override
  String get revertConfirmBody =>
      'Hide the messages after this point and roll back the agent\'s file changes to this turn? You can undo this.';

  @override
  String get revert => 'Revert';

  @override
  String get revertedToHere => 'Reverted to here';

  @override
  String get nothingToRevert => 'Nothing to revert';

  @override
  String get undoRevert => 'Undo revert';

  @override
  String get revertUndone => 'Revert undone';

  @override
  String get systemBehavior => 'System behavior';

  @override
  String get keepAwakeTitle => 'Keep computer awake while agents run';

  @override
  String get keepAwakeOnSubtitle =>
      'The computer won\'t sleep while an agent is working';

  @override
  String get keepAwakeOffSubtitle =>
      'The computer may sleep even while an agent is working';

  @override
  String get spaces => 'Spaces';

  @override
  String get spacesHomeDescription =>
      'Pick a space from the list, or start a new one.';

  @override
  String get noSpacesYet => 'No spaces yet';

  @override
  String get newSpace => 'New space';

  @override
  String get spaceName => 'Space name';

  @override
  String get spaceReposHint => 'Repos to include';

  @override
  String get newSpaceFolder => 'New folder';

  @override
  String get folderName => 'Folder name';

  @override
  String get spaceFolderNone => 'No folder';

  @override
  String get spaceFolderField => 'Folder';

  @override
  String get renameSpaceFolder => 'Rename folder';

  @override
  String get deleteSpaceFolder => 'Delete folder';

  @override
  String get moveSpaceToFolder => 'Move to folder';

  @override
  String get removeSpaceFromFolder => 'Remove from folder';

  @override
  String get spaceFolderActions => 'Folder actions';

  @override
  String get deleteFolderWithSpacesWarning =>
      'Deleting spaces permanently removes their messages and worktrees for everyone. This cannot be undone.';

  @override
  String get deleteSpacesInFolder =>
      'Permanently delete the spaces in this folder';

  @override
  String get deleteFolderAndSpaces => 'Delete folder and spaces';

  @override
  String get keepSpacesInFolder => 'Otherwise, spaces will remain unfiled.';

  @override
  String get noSpaceFoldersYet => 'No folders yet';

  @override
  String get spaceFolderPin => 'Pin folder';

  @override
  String get spaceFolderUnpin => 'Unpin folder';

  @override
  String get spaceFolderCustomize => 'Customize…';

  @override
  String get spaceFolderCustomizeTitle => 'Customize folder';

  @override
  String get spaceFolderIconKindIcon => 'Icon';

  @override
  String get spaceFolderIconKindEmoji => 'Emoji';

  @override
  String get spaceFolderIconKindMonogram => 'Monogram';

  @override
  String get spaceFolderEmojiHint => 'Type or paste an emoji';

  @override
  String get spaceFolderMonogramHint => 'One to three letters';

  @override
  String get spaceFolderRemoveIcon => 'Remove icon';

  @override
  String get spaceFolderNoIconsMatch => 'No icons match';

  @override
  String get spaceFolderColor => 'Color';

  @override
  String get spaceFolderColorNeutral => 'Default';

  @override
  String get spaceFolderColorRed => 'Red';

  @override
  String get spaceFolderColorOrange => 'Orange';

  @override
  String get spaceFolderColorAmber => 'Amber';

  @override
  String get spaceFolderColorGreen => 'Green';

  @override
  String get spaceFolderColorTeal => 'Teal';

  @override
  String get spaceFolderColorBlue => 'Blue';

  @override
  String get spaceFolderColorPurple => 'Purple';

  @override
  String get spaceFolderColorPink => 'Pink';

  @override
  String get spaceFolderPinnedTooltip => 'Pinned';

  @override
  String get spaceFolderSharedTooltip => 'Shared';

  @override
  String spaceFolderShareTitle(String name) {
    return 'Share \"$name\"';
  }

  @override
  String get spaceFolderShareSubtitle =>
      'Private until you share it. People you share it with can open the spaces inside, as far as their repository access allows.';

  @override
  String get spaceFolderShareWorkspaceDesc =>
      'Everyone in this workspace sees this folder';

  @override
  String get spaceFolderShareAddPerson => 'Add person';

  @override
  String get spaceFolderShareRole => 'Role';

  @override
  String get sidebarMoveUp => 'Move up';

  @override
  String get sidebarMoveDown => 'Move down';

  @override
  String get spaceSortTooltip => 'Sort spaces';

  @override
  String get spaceSortSection => 'Sort by';

  @override
  String get spaceSortLastUserMessage => 'Last user message';

  @override
  String get spaceSortCreatedAt => 'Created at';

  @override
  String get spaceSortManual => 'Manual';

  @override
  String get spaceFolderDenied => 'You can\'t change this folder.';

  @override
  String get spaceFolderLocked =>
      'Only someone who can edit this folder, or share the space, can move it out.';

  @override
  String get spaceFolderNeedsShare =>
      'Moving this space would change who can read it. Only someone who can share the space can do that.';

  @override
  String get spaceFolderActionFailed => 'Couldn\'t update the folder.';

  @override
  String get ideSourceControl => 'Source control';

  @override
  String get stagedChanges => 'Staged changes';

  @override
  String get changes => 'Changes';

  @override
  String get stageFile => 'Stage';

  @override
  String get unstageFile => 'Unstage';

  @override
  String get stageAll => 'Stage all changes';

  @override
  String get unstageAll => 'Unstage all';

  @override
  String get stageChangesToCommit => 'Stage changes to commit';

  @override
  String get syncToPrHead => 'Pull latest PR commits';

  @override
  String get syncedToPrHead => 'Synced to the latest PR commits';

  @override
  String get syncPrHeadDirty => 'Commit or discard your changes before syncing';

  @override
  String get syncPrHeadFailed => 'Couldn\'t sync to the PR head';

  @override
  String get spaceLabel => 'Space';

  @override
  String get keybindingNewSpace => 'New space';

  @override
  String get jumpToLatest => 'Jump to latest';

  @override
  String get streaming => 'Streaming';

  @override
  String get newMessages => 'New';

  @override
  String get copyLink => 'Copy link';

  @override
  String get linkCopied => 'Link copied';

  @override
  String get agentResponding => 'Agent responding';

  @override
  String get agentFinished => 'Agent finished';

  @override
  String get providerSignOut => 'Sign out';

  @override
  String get providerWaitingForDeviceCode =>
      'Waiting for you to confirm the code in your browser…';

  @override
  String get providerDeviceCodeHint =>
      'Check this code matches the one shown in your browser, then approve.';

  @override
  String get providerPlanUsageLoading => 'Checking plan usage…';

  @override
  String get providerPlanUsageUnavailable => 'This plan didn\'t report usage.';

  @override
  String providerRemoveKeyConfirmTitle(String provider) {
    return 'Remove the $provider API key?';
  }

  @override
  String providerRemoveKeyConfirmBody(String provider) {
    return 'The stored key is deleted and cannot be shown again. Agents using $provider models stop working until you paste a new one.';
  }

  @override
  String providerRemoveConfirmTitle(String provider) {
    return 'Remove $provider?';
  }

  @override
  String providerRemoveConfirmBody(String provider) {
    return 'The provider and its stored key are deleted. Agents pinned to its models stop working.';
  }

  @override
  String get providerApiKeyHint => 'Paste an API key';

  @override
  String get providerApiKeyStoredHint => 'Paste another API key to add it';

  @override
  String get providerAddAnotherAccount => 'Add another account';

  @override
  String get providerActiveBadge => 'Active';

  @override
  String get providerSignInExpired => 'Sign-in expired';

  @override
  String get providerOauthAccountFallback => 'OAuth account';

  @override
  String get providerApiKeyFallback => 'API key';

  @override
  String get providerRemoveCredentialConfirmTitle => 'Remove this credential?';

  @override
  String get providerSignOutAccountConfirmTitle => 'Sign out of this account?';

  @override
  String providerCredentialRemoveConfirmBody(String provider) {
    return 'Agents using $provider fall back to its other keys and accounts. With none left, they stop until you add one.';
  }

  @override
  String get providerBaseUrlHint => 'Base URL (optional)';

  @override
  String get addProvider => 'Add provider';

  @override
  String get noCustomProviders => 'No custom providers yet.';

  @override
  String get providerNameLabel => 'Name';

  @override
  String get apiTypeLabel => 'API type';

  @override
  String get providerBaseUrlLabel => 'Base URL';

  @override
  String get providerApiKeyOptionalHint => 'API key (optional)';

  @override
  String get dialectOpenAiCompatible => 'OpenAI compatible';

  @override
  String get dialectAnthropicCompatible => 'Anthropic compatible';

  @override
  String get removeProviderTooltip => 'Remove provider';

  @override
  String get providerLogInWithBrowser => 'Log in with browser';

  @override
  String providerLoginDialogTitle(String provider) {
    return 'Log in to $provider';
  }

  @override
  String providerLoginFailed(String error) {
    return 'Login failed: $error';
  }

  @override
  String get providerWaitingForBrowser =>
      'Waiting for you to authorize in the browser…';

  @override
  String get providerPasteCodeHint => 'Or paste the code from your browser';

  @override
  String get providerCompleteLogin => 'Complete';

  @override
  String get providerConnectedApiKey => 'Connected via API key';

  @override
  String get providerConnectedOauth => 'Connected';

  @override
  String providerConnectedAccount(String account) {
    return 'Connected · $account';
  }

  @override
  String get providerLocalReady => 'Local · ready';

  @override
  String get providerNotConnected => 'Not connected';

  @override
  String get preparingWorkspace => 'Preparing workspace…';

  @override
  String provisioningRunningTasks(String repo) {
    return 'Running worktree tasks for $repo…';
  }

  @override
  String provisioningCloningRepo(String repo) {
    return 'Cloning $repo…';
  }

  @override
  String provisioningCheckingOutPr(String repo) {
    return 'Checking out pull request in $repo…';
  }

  @override
  String provisioningSettingUpAgent(String agent) {
    return 'Setting up agent $agent…';
  }

  @override
  String get workspacePrepFailed => 'Workspace setup failed';

  @override
  String get workspacePrepStopped => 'Workspace setup stopped';

  @override
  String get stopWorkspacePrep => 'Stop preparing';

  @override
  String get stopWorkspacePrepTooltip => 'Stop preparing this workspace';

  @override
  String get stopWorkspacePrepConfirm =>
      'Stop preparing this workspace? The clone in progress is discarded — you can start it again from here.';

  @override
  String messageWillSendWhenReady(int count) {
    return '$count message(s) will send when ready';
  }

  @override
  String get membersNav => 'Members';

  @override
  String get membersSettingsDescription =>
      'People with access to this workspace: roster, invites and audit trail';

  @override
  String get memberRosterLabel => 'Member roster';

  @override
  String get memberRepoAccessAction => 'Repo access';

  @override
  String memberRepoAccessTitle(String name) {
    return 'Repo access for $name';
  }

  @override
  String get roleOwner => 'Owner';

  @override
  String get roleAdmin => 'Admin';

  @override
  String get roleMember => 'Member';

  @override
  String get roleViewer => 'Viewer';

  @override
  String get roleGuest => 'Guest';

  @override
  String get removeMemberTitle => 'Remove member';

  @override
  String removeMemberConfirm(String name) {
    return 'Remove $name from this workspace? They immediately lose access.';
  }

  @override
  String removeMemberDocumentsNotice(int count, String name) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$name is the only owner of $count documents. Choose who takes them over.',
      one: '$name is the only owner of 1 document. Choose who takes it over.',
    );
    return '$_temp0';
  }

  @override
  String get removeMemberNewOwnerLabel => 'New owner';

  @override
  String get removeMemberCheckFailed =>
      'Could not check what this member owns.';

  @override
  String get transferOwnershipAction => 'Transfer ownership';

  @override
  String get transferOwnershipTitle => 'Transfer ownership';

  @override
  String transferOwnershipConfirm(String name) {
    return 'Make $name the owner of this workspace? You become an admin. Only an owner can delete the workspace or change another admin\'s role.';
  }

  @override
  String get transferOwnershipCta => 'Transfer';

  @override
  String get auditTrailLabel => 'Authorization audit trail';

  @override
  String get auditTrailDescription =>
      'Every allow and refusal, hash-chained so a modified or deleted entry is detectable.';

  @override
  String get auditVerifyChain => 'Verify chain';

  @override
  String auditChainIntact(int count) {
    return 'Chain intact — $count entries verified';
  }

  @override
  String auditChainBroken(int seq, String reason) {
    return 'Chain broken at entry $seq: $reason';
  }

  @override
  String get auditEmpty => 'No decisions recorded yet.';

  @override
  String get auditDenied => 'Denied';

  @override
  String get auditAllowed => 'Allowed';

  @override
  String auditOnBehalfOf(String user) {
    return 'for $user';
  }

  @override
  String get policyTemplatesLabel => 'Policy templates';

  @override
  String get policyTemplatesDescription =>
      'Apply a starting posture, or move one between workspaces.';

  @override
  String get policyTemplateStrict => 'Strict';

  @override
  String get policyTemplateBalanced => 'Balanced';

  @override
  String get policyTemplatePermissive => 'Permissive';

  @override
  String get policyTemplateApply => 'Apply';

  @override
  String policyTemplateApplied(int count) {
    return 'Applied $count rules';
  }

  @override
  String get policyExport => 'Copy policy';

  @override
  String get policyExported => 'Policy copied to the clipboard';

  @override
  String get policyImport => 'Paste policy';

  @override
  String policyImported(int count) {
    return 'Imported $count rules';
  }

  @override
  String get approveAndRemember => 'Approve for 8 hours';

  @override
  String get approveAndRememberTooltip =>
      'Approves this action and stops asking for similar ones in this space for 8 hours. It expires on its own.';

  @override
  String get unknownUserLabel => 'Unknown user';

  @override
  String get inviteMember => 'Invite member';

  @override
  String get inviteRepoAccessHeader => 'Repository access';

  @override
  String get inviteRepoAccessExplainer =>
      'Only the repositories you check are shared with the invitee, at the level you choose. Everything else stays hidden.';

  @override
  String get grantLevelRead => 'Read';

  @override
  String get grantLevelReview => 'Review';

  @override
  String get grantLevelWrite => 'Write';

  @override
  String get inviteExpiryLabel => 'Expires in';

  @override
  String get expiryOneDay => '1 day';

  @override
  String get expirySevenDays => '7 days';

  @override
  String get expiryThirtyDays => '30 days';

  @override
  String get createInviteAction => 'Create invite';

  @override
  String get inviteOneTimeCodeLabel => 'One-time code';

  @override
  String get inviteCodeShownOnce =>
      'This code is shown only once — copy it now.';

  @override
  String get inviteLinkLabel => 'Invite link';

  @override
  String get inviteRedeemHint =>
      'Share the code with the invitee; they redeem it against your server URL.';

  @override
  String get inviteScanQr => 'Or scan to redeem';

  @override
  String get inviteLoopbackWarningTitle => 'Invite points at a local address';

  @override
  String get inviteLoopbackWarningBody =>
      'Collaborators on other machines won\'t be able to reach this server. Start a tunnel (Settings → Integrations → Share this server) or bind to your network so off-host users can connect.';

  @override
  String get inviteStatusOpen => 'Open';

  @override
  String get inviteStatusUsed => 'Used';

  @override
  String get inviteStatusRevoked => 'Revoked';

  @override
  String get inviteStatusExpired => 'Expired';

  @override
  String inviteCreatedTime(String time) {
    return 'Created $time';
  }

  @override
  String inviteExpiresOn(String date) {
    return 'expires $date';
  }

  @override
  String get noActivityYet => 'No activity yet';

  @override
  String get couldNotLoadMembers => 'Couldn\'t load members';

  @override
  String get couldNotLoadInvites => 'Couldn\'t load invites';

  @override
  String get couldNotLoadActivity => 'Couldn\'t load activity';

  @override
  String get yourDevices => 'Your devices';

  @override
  String get yourDevicesDescription =>
      'Clients paired to your account on this server.';

  @override
  String get noOwnDevices => 'No devices are paired to your account yet';

  @override
  String get renameDeviceTitle => 'Rename device';

  @override
  String get revokeDeviceTitle => 'Revoke device';

  @override
  String revokeDeviceConfirm(String label) {
    return 'Revoke $label? It is disconnected immediately and can no longer reach this server.';
  }

  @override
  String devicePairedTime(String time) {
    return 'Paired $time';
  }

  @override
  String deviceLastSeenTime(String time) {
    return 'Last seen $time';
  }

  @override
  String get deviceNeverSeen => 'Never connected';

  @override
  String get deviceAwaitingApproval => 'Awaiting approval';

  @override
  String get profileSectionLabel => 'Profile';

  @override
  String get displayNameLabel => 'Display name';

  @override
  String get emailLabel => 'Email';

  @override
  String get gitAuthorNameLabel => 'Git author name';

  @override
  String get gitAuthorEmailLabel => 'Git author email';

  @override
  String get profileSaved => 'Profile saved';

  @override
  String get presenceOnline => 'Online';

  @override
  String get presenceIdle => 'Idle';

  @override
  String get presenceTyping => 'Typing…';

  @override
  String presenceNameStatus(String name, String status) {
    return '$name — $status';
  }

  @override
  String get presenceRailLabel => 'Who\'s online';

  @override
  String presencePlusCount(int count) {
    return '+$count';
  }

  @override
  String get dndTooltipOn => 'Turn on do not disturb';

  @override
  String get dndTooltipOff => 'Turn off do not disturb';

  @override
  String get startPresenting => 'Start presenting';

  @override
  String get stopPresenting => 'Stop presenting';

  @override
  String spotlightPresentingBanner(String name) {
    return '$name is presenting';
  }

  @override
  String get spotlightLeave => 'Leave';

  @override
  String typingIndicator(String name) {
    return '$name is typing…';
  }

  @override
  String get ideTabNotes => 'Notes';

  @override
  String get ideSidebarAllViews => 'All views';

  @override
  String ideSidebarAllViewsHidden(int count) {
    return 'All views ($count hidden)';
  }

  @override
  String get ideSidebarPinView => 'Pin to sidebar';

  @override
  String get ideSidebarUnpinView => 'Unpin from sidebar';

  @override
  String get notesEmptyHint =>
      'Add a note for anyone who picks up this conversation…';

  @override
  String get notesEditTooltip => 'Edit note';

  @override
  String notesUpdatedBy(String name, String time) {
    return 'Updated by $name · $time';
  }

  @override
  String notesEditingHint(String name) {
    return '$name is editing';
  }

  @override
  String get notesSaveFailed => 'Couldn\'t save the note';

  @override
  String get reactionAddTooltip => 'Add reaction';

  @override
  String reactionToggleTooltip(String emoji) {
    return 'React with $emoji';
  }

  @override
  String get reactionThumbsUp => 'Thumbs up';

  @override
  String get reactionThumbsDown => 'Thumbs down';

  @override
  String get reactionLaugh => 'Laugh';

  @override
  String get reactionHooray => 'Hooray';

  @override
  String get reactionConfused => 'Confused';

  @override
  String get reactionHeart => 'Heart';

  @override
  String get reactionRocket => 'Rocket';

  @override
  String get reactionEyes => 'Eyes';

  @override
  String get commentReact => 'React';

  @override
  String get commentResolveThread => 'Resolve thread';

  @override
  String get commentReopenThread => 'Reopen thread';

  @override
  String get commentCopyLink => 'Copy link to comment';

  @override
  String get commentCopyMarkdown => 'Copy as Markdown';

  @override
  String get commentCopyThreadMarkdown => 'Copy thread as Markdown';

  @override
  String get commentCopyPrompt => 'Copy as prompt';

  @override
  String get commentCopyThreadPrompt => 'Copy thread as prompt';

  @override
  String get commentSendToAgent => 'Send to agent';

  @override
  String get commentDelete => 'Delete comment';

  @override
  String get commentEdit => 'Edit comment';

  @override
  String get commentActions => 'Comment actions';

  @override
  String get commentDeleteTitle => 'Delete this comment?';

  @override
  String get commentDeleteBody => 'This removes it from the pull request.';

  @override
  String get commentSentToAgent => 'Sent to the agent';

  @override
  String get commentSendFailed => 'Couldn\'t send this comment to an agent';

  @override
  String get commentDeleteFailed => 'Couldn\'t delete this comment';

  @override
  String get autonomyDialLabel => 'Autonomy';

  @override
  String get autonomyProposeOnly => 'Propose only';

  @override
  String get autonomyActWithApproval => 'Act with approval';

  @override
  String get autonomyActFreely => 'Act freely';

  @override
  String get autonomyDefaultOption => 'Default';

  @override
  String get checkerLabel => 'Checker';

  @override
  String get checkerNone => 'None';

  @override
  String get checkerCaption =>
      'The checker reviews other agents\' completed runs.';

  @override
  String get takeoverTooltip => 'Take over the worktree';

  @override
  String get takeoverBannerSelf =>
      'You have taken over this conversation\'s worktree';

  @override
  String takeoverBannerOther(String name) {
    return '$name has taken over this conversation\'s worktree';
  }

  @override
  String get handBackButton => 'Hand back';

  @override
  String get handBackDialogTitle => 'Hand back the worktree';

  @override
  String get handBackDialogNoteHint => 'Optional note for the agent…';

  @override
  String takeoverFailed(String message) {
    return 'Couldn\'t take over: $message';
  }

  @override
  String handBackFailed(String message) {
    return 'Couldn\'t hand back: $message';
  }

  @override
  String get planReject => 'Reject';

  @override
  String get recentLabel => 'Recent';

  @override
  String get cheatSheetTitle => 'Keyboard shortcuts';

  @override
  String get cheatSheetGlobal => 'Global';

  @override
  String get cheatSheetThisScreen => 'This screen';

  @override
  String get cheatSheetReservedInBrowser => 'Browser reserved';

  @override
  String get keybindingCheatSheet => 'Keyboard shortcuts';

  @override
  String get keybindingUndo => 'Undo';

  @override
  String get keybindingRedo => 'Redo';

  @override
  String get undone => 'Undone';

  @override
  String get redone => 'Redone';

  @override
  String get undoFailed => 'Couldn\'t undo';

  @override
  String get undoLabelTicketEdit => 'ticket edit';

  @override
  String get undoLabelMessageEdit => 'message edit';

  @override
  String get undoLabelTodoStatus => 'todo status';

  @override
  String get inboxTitle => 'Inbox';

  @override
  String get inboxReview => 'Review';

  @override
  String get inboxOpen => 'Open';

  @override
  String get inboxAllCaughtUp => 'You\'re all caught up';

  @override
  String get inboxGitHubDownTitle => 'GitHub might be down';

  @override
  String inboxGitHubDownBody(String status) {
    return 'GitHub is reporting $status, so pull requests may be missing from this list rather than actually done.';
  }

  @override
  String get inboxGitHubIdentityTitle =>
      'Couldn\'t confirm your GitHub account';

  @override
  String get inboxGitHubIdentityBody =>
      'The inbox is sorted by who you are on GitHub. Until that loads it stays empty, even when pull requests are waiting for you.';

  @override
  String get inboxSeverityBlocking => 'Blocked';

  @override
  String get inboxSeverityWaiting => 'Waiting';

  @override
  String get inboxSeverityInfo => 'Info';

  @override
  String get inboxSyncFailed => 'Sync failed';

  @override
  String get inboxNeedsYourAttention => 'Needs your attention';

  @override
  String get inboxSectionNeedsYourReview => 'Needs your review';

  @override
  String get inboxSectionReturnedToYou => 'Returned to you';

  @override
  String get inboxSectionApproved => 'Approved';

  @override
  String get inboxSectionDrafts => 'Drafts';

  @override
  String get inboxSectionWaitingForReviewers => 'Waiting for reviewers';

  @override
  String get inboxSectionMergingAndMerged => 'Merging and recently merged';

  @override
  String get inboxSectionWaitingForAuthor => 'Waiting for author';

  @override
  String get inboxColumnTitle => 'Title';

  @override
  String get inboxColumnChanges => 'Changes';

  @override
  String get inboxColumnUpdated => 'Updated';

  @override
  String get inboxReviewApproved => 'Approved';

  @override
  String get inboxReviewChangesRequested => 'Changes requested';

  @override
  String get inboxHeroSubtitle =>
      'Every pull request that involves you, sorted by what happens next.';

  @override
  String inboxHeroNeedsReview(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pull requests need your review',
      one: '1 pull request needs your review',
    );
    return '$_temp0';
  }

  @override
  String inboxHeroReturnedToYou(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count returned to you',
      one: '1 returned to you',
    );
    return '$_temp0';
  }

  @override
  String get optimisticChangeReverted =>
      'That change didn\'t save and was reverted';

  @override
  String get offlinePendingLabel => 'pending';

  @override
  String get offlineSyncingLabel => 'syncing';

  @override
  String get copyLinkLabel => 'Copy link to this page';

  @override
  String get agentsSectionLabel => 'Agents';

  @override
  String get fleetWorkersTitle => 'Workers';

  @override
  String get fleetWorkersSubtitle => 'Machines available to run jobs';

  @override
  String get fleetJobsTitle => 'Jobs';

  @override
  String get fleetJobsSubtitle => 'Work distributed across the fleet';

  @override
  String get fleetNoWorkers =>
      'No workers yet — a second machine running `cc_worker --server <url>` joins the fleet.';

  @override
  String get fleetNoJobs => 'No jobs.';

  @override
  String get fleetError => 'Couldn\'t load the fleet';

  @override
  String fleetCores(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cores',
      one: '1 core',
    );
    return '$_temp0';
  }

  @override
  String fleetHeartbeat(String time) {
    return 'Heartbeat $time';
  }

  @override
  String get fleetNoHeartbeat => 'No heartbeat yet';

  @override
  String fleetLastErrorLabel(String error) {
    return 'Last error: $error';
  }

  @override
  String get fleetDrain => 'Drain';

  @override
  String get fleetResume => 'Resume';

  @override
  String get fleetRevoke => 'Revoke';

  @override
  String get fleetRemove => 'Remove';

  @override
  String get fleetRevokeTitle => 'Revoke worker?';

  @override
  String fleetRevokeBody(String name) {
    return 'Revoke $name? Its session ends and any active jobs are reassigned.';
  }

  @override
  String get fleetRemoveTitle => 'Remove worker?';

  @override
  String fleetRemoveBody(String name) {
    return 'Remove $name from the fleet? This deletes its record.';
  }

  @override
  String get fleetActionFailed => 'Action failed';

  @override
  String get fleetJobUnassigned => 'Unassigned';

  @override
  String fleetJobAttempts(int attempts, int max) {
    return '$attempts/$max attempts';
  }

  @override
  String get fleetPlacementReasons => 'Placement decisions';

  @override
  String get fleetNoPlacements => 'No placement decisions yet.';

  @override
  String get fleetStatusOnline => 'Online';

  @override
  String get fleetStatusDraining => 'Draining';

  @override
  String get fleetStatusOffline => 'Offline';

  @override
  String get fleetStatusIncompatible => 'Incompatible';

  @override
  String get fleetStatusRevoked => 'Revoked';

  @override
  String get fleetJobStatusQueued => 'Queued';

  @override
  String get fleetJobStatusRunning => 'Running';

  @override
  String get fleetJobStatusSucceeded => 'Succeeded';

  @override
  String get fleetJobStatusFailed => 'Failed';

  @override
  String get fleetJobStatusCancelled => 'Cancelled';

  @override
  String get evalsNoSuites => 'No eval suites yet.';

  @override
  String get evalsError => 'Couldn\'t load evals';

  @override
  String get evalsStarterBadge => 'Starter';

  @override
  String evalsDefaultBatch(int count) {
    return 'Default batch of $count';
  }

  @override
  String get evalsRecentRuns => 'Recent runs';

  @override
  String get evalsNoRuns => 'No runs yet.';

  @override
  String get evalsPassRate => 'Pass rate';

  @override
  String evalsBatchTimes(int count) {
    return '× $count';
  }

  @override
  String evalsTriggeredBy(String who) {
    return 'by $who';
  }

  @override
  String evalsRunFinished(String rate) {
    return 'Eval finished — $rate passed';
  }

  @override
  String get evalsRunFailed => 'Couldn\'t run the suite';

  @override
  String get evalsRun => 'Run';

  @override
  String get evalsStatusQueued => 'Queued';

  @override
  String get evalsStatusRunning => 'Running';

  @override
  String get evalsStatusPassed => 'Passed';

  @override
  String get evalsStatusFailed => 'Failed';

  @override
  String get bannerCalendarReconnect => 'Reconnect';

  @override
  String get bannerView => 'View';

  @override
  String get soundscapeTitle => 'Soundscapes';

  @override
  String get soundscapePlay => 'Play';

  @override
  String get soundscapePause => 'Pause';

  @override
  String get soundscapeMoodLabel => 'Mood';

  @override
  String get soundscapeMoodFocus => 'Focus';

  @override
  String get soundscapeMoodRelax => 'Relax';

  @override
  String get soundscapeMoodSleep => 'Sleep';

  @override
  String get soundscapeMoodRise => 'Rise';

  @override
  String get soundscapeVolumeLabel => 'Volume';

  @override
  String get soundscapeTuneLabel => 'Tune';

  @override
  String get soundscapeTuneMellow => 'Mellow';

  @override
  String get soundscapeTuneBright => 'Bright';

  @override
  String get soundscapeTuneEnergetic => 'Energetic';

  @override
  String get soundscapeTuneSpacy => 'Spacy';

  @override
  String get soundscapeTuneResetHint => 'Double-tap to reset';

  @override
  String get soundscapeSceneLabel => 'Now playing';

  @override
  String get soundscapeSceneLoading => 'Tuning the ambience…';

  @override
  String soundscapeTemperature(int degrees) {
    return '$degrees°C';
  }

  @override
  String get soundscapeLocationLabel => 'Location';

  @override
  String get soundscapeLocationDetecting => 'Detecting location…';

  @override
  String get soundscapeLocationAutoNote => 'Location comes from this device.';

  @override
  String get soundscapeRefreshWeather => 'Refresh weather';

  @override
  String get soundscapeAutoStartLabel => 'Start with focus mode';

  @override
  String get soundscapeAutoStartDescription =>
      'Play a soundscape automatically when you start a focus session.';

  @override
  String get soundscapeReturnToApp => 'Return to app';

  @override
  String get soundscapePopOut => 'Pop out player';

  @override
  String get discussion => 'Discussion';

  @override
  String get chat => 'Chat';

  @override
  String get saving => 'Saving…';

  @override
  String get saved => 'Saved';

  @override
  String get saveFailed => 'Couldn\'t save';

  @override
  String get commitAndPush => 'Commit & push';

  @override
  String get commit => 'Commit';

  @override
  String get commitAmend => 'Commit (amend)';

  @override
  String get commitAndSync => 'Commit & sync';

  @override
  String get scmSyncChanges => 'Sync changes';

  @override
  String get scmPublishBranch => 'Publish branch';

  @override
  String get scmSyncFailed => 'Sync failed';

  @override
  String get scmSyncDirty => 'Commit or discard changes before syncing';

  @override
  String get scmSynced => 'Synced';

  @override
  String get scmPushRefused => 'Push was refused';

  @override
  String get scmPulledPushRefused => 'Pulled, but the push was refused';

  @override
  String get scmPushRefusedHint => 'The remote or a hook rejected the update';

  @override
  String get scmSelectBranch => 'Select a branch to checkout';

  @override
  String get scmCreateBranch => 'Create new branch…';

  @override
  String get scmCreateBranchFrom => 'Create new branch from…';

  @override
  String get scmCheckoutDetached => 'Checkout detached…';

  @override
  String get scmBranchName => 'Branch name';

  @override
  String get scmCreateBranchTitle => 'Create branch';

  @override
  String scmFromRef(String ref) {
    return 'From ⁨$ref⁩';
  }

  @override
  String get scmCheckoutFailed => 'Couldn\'t switch branches';

  @override
  String get scmCheckoutDirty =>
      'Commit or discard changes before switching branches';

  @override
  String scmSwitchedToBranch(String branch) {
    return 'Switched to ⁨$branch⁩';
  }

  @override
  String scmDetachedAt(String ref) {
    return 'Detached at ⁨$ref⁩';
  }

  @override
  String get scmDetachedHead => 'Detached HEAD';

  @override
  String get scmNoBranches => 'No matching branches';

  @override
  String get scmBranches => 'Branches';

  @override
  String get scmRemoteBranches => 'Remote branches';

  @override
  String get scmTags => 'Tags';

  @override
  String get scmPickStartPoint => 'Select a start point';

  @override
  String get scmSwitchBranch => 'Switch branch';

  @override
  String get scmPullConflictTitle => 'Pull would conflict';

  @override
  String scmPullConflictBody(int count, String branch) {
    return 'Pulling $count commits onto ⁨$branch⁩ would conflict with the work in this checkout.';
  }

  @override
  String get scmAskAi => 'Ask AI';

  @override
  String scmResolveConflictPrompt(String branch, String repo, int count) {
    return 'Pull ⁨$branch⁩ in ⁨$repo⁩. It is $count commits behind its upstream, and the pull conflicts with the local work. Resolve the conflicts and finish the pull.';
  }

  @override
  String commitMessageOnBranch(String shortcut, String branch) {
    return 'Message ($shortcut to commit on “$branch”)';
  }

  @override
  String get committed => 'Committed';

  @override
  String get commitAmended => 'Commit amended';

  @override
  String get commitFailed => 'Commit failed';

  @override
  String get moreCommitActions => 'More commit actions';

  @override
  String get sourceControl => 'Source control';

  @override
  String get openInEditor => 'Open in editor';

  @override
  String get regexTesterTitle => 'Test regular expression';

  @override
  String get regexTesterHint => 'Type a sample';

  @override
  String get regexMatch => 'Match';

  @override
  String get regexNoMatch => 'No match';

  @override
  String get regexInvalidPattern => 'Invalid pattern';

  @override
  String get symbolLookupNone =>
      'No definition in the index or this pull request';

  @override
  String get symbolLookupInDiff => 'Found in this pull request';

  @override
  String get symbolLookupFromBase =>
      'From the base checkout — this PR\'s worktree isn\'t indexed yet';

  @override
  String get symbolImplementations => 'Implementations';

  @override
  String symbolCallersCount(int count) {
    return '$count callers';
  }

  @override
  String get commitMessageHint => 'Commit message';

  @override
  String get pushedToPr => 'Pushed to the PR';

  @override
  String get pushFailed => 'Push failed';

  @override
  String get reviewFindings => 'Findings';

  @override
  String get treeLabel => 'Tree';

  @override
  String get diffViewSettings => 'Diff view settings';

  @override
  String get splitViewLabel => 'Split';

  @override
  String get unifiedViewLabel => 'Unified';

  @override
  String get wrapLines => 'Wrap lines';

  @override
  String get shiftClickSelectRange => 'Shift-click to select a range';

  @override
  String diffFilesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count files',
      one: '1 file',
    );
    return '$_temp0';
  }

  @override
  String prComplexityLoc(String loc) {
    return '$loc LOC';
  }

  @override
  String prComplexityTooltipSmall(String files, int minutes) {
    return 'Small PR — $files, ~$minutes min to review';
  }

  @override
  String prComplexityTooltipMedium(String files, int minutes) {
    return 'Medium PR — $files, block ~$minutes min to review';
  }

  @override
  String prComplexityTooltipLarge(String files) {
    return 'Large PR — $files, consider splitting before review';
  }

  @override
  String get searchInFiles => 'Search in files';

  @override
  String get showFileList => 'Show file list';

  @override
  String get searchInFilesHintField => 'Search in files…';

  @override
  String get searchInFilesHint => 'Search across the pull request\'s files';

  @override
  String get searchInWholeRepo => 'Search in the whole repo';

  @override
  String get searchInThisPullRequest => 'Search in this pull request';

  @override
  String get searchNoResults => 'No results found';

  @override
  String searchResultsCount(int count, int files) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count results',
      one: '1 result',
    );
    String _temp1 = intl.Intl.pluralLogic(
      files,
      locale: localeName,
      other: '$files files',
      one: '1 file',
    );
    return '$_temp0 in $_temp1';
  }

  @override
  String get discardChangesTitle => 'Discard changes?';

  @override
  String discardChangesMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count files',
      one: '1 file',
    );
    return 'Discard $_temp0 to HEAD? This cannot be undone.';
  }

  @override
  String get discardAll => 'Discard all';

  @override
  String get discardFailed => 'Failed to discard changes';

  @override
  String discardedFiles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count files',
      one: '1 file',
    );
    return 'Discarded $_temp0';
  }

  @override
  String discardedWithSkipped(int reverted, int skipped) {
    String _temp0 = intl.Intl.pluralLogic(
      reverted,
      locale: localeName,
      other: '$reverted files',
      one: '1 file',
    );
    return 'Discarded $_temp0; $skipped skipped (untracked)';
  }

  @override
  String get prWorktreeUnavailable => 'Workspace not ready';

  @override
  String get prWorktreeUnavailableHint =>
      'Preparing the pull request\'s files failed. Reopen the pull request to try again.';

  @override
  String get timestampRelativeLabel => 'Relative';

  @override
  String get timestampRawLabel => 'Timestamp';

  @override
  String get previewDeployment => 'Preview deployment';

  @override
  String previewDeploymentTab(String site) {
    return 'Preview: $site';
  }

  @override
  String get askForReview => 'Ask for review…';

  @override
  String get closePrsConfirmTitle => 'Close pull requests?';

  @override
  String closePrsConfirmBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Close $count pull requests?',
      one: 'Close 1 pull request?',
    );
    return '$_temp0';
  }

  @override
  String closedCountPrs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Closed $count pull requests',
      one: 'Closed 1 pull request',
    );
    return '$_temp0';
  }

  @override
  String assignedCountPrs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Assigned $count pull requests',
      one: 'Assigned 1 pull request',
    );
    return '$_temp0';
  }

  @override
  String requestedReviewCountPrs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Requested review on $count pull requests',
      one: 'Requested review on 1 pull request',
    );
    return '$_temp0';
  }

  @override
  String bulkActionPartialFailure(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count actions failed',
      one: '1 action failed',
    );
    return '$_temp0';
  }

  @override
  String get diagram => 'Diagram';

  @override
  String get diagramViewSource => 'View source';

  @override
  String get diagramHideSource => 'Hide source';

  @override
  String diagramPreviewUnavailable(String reason) {
    return 'Diagram preview unavailable ($reason)';
  }

  @override
  String get planUnavailable => 'Plan unavailable';

  @override
  String planStepCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count steps',
      one: '1 step',
    );
    return '$_temp0';
  }

  @override
  String get planApproveAndRun => 'Approve and run';

  @override
  String get planStatusProposed => 'Plan';

  @override
  String get planStatusApproved => 'Plan approved';

  @override
  String get planStatusRejected => 'Plan rejected';

  @override
  String get planStatusSuperseded => 'Plan superseded';

  @override
  String planRevisionLabel(int revision) {
    return 'Revision $revision';
  }

  @override
  String get planOpen => 'Open plan';

  @override
  String get planTabTitle => 'Plan';

  @override
  String get planRefineTitle => 'Refine the plan';

  @override
  String get planRefineHint => 'What should change?';

  @override
  String get planRejectTitle => 'Reject the plan';

  @override
  String get planRejectReasonHint => 'Why? (optional)';

  @override
  String get planStepsHeading => 'Steps';

  @override
  String get planClarificationsHeading => 'Clarifications';

  @override
  String planDependsOn(String steps) {
    return 'Depends on $steps';
  }

  @override
  String get modeDegraded => 'Degraded';

  @override
  String modeDegradedTooltip(String mode, String adapter) {
    return '$mode mode on $adapter relies on the sandbox only; the agent\'s own file tools are not intercepted.';
  }

  @override
  String get artifactUnavailable => 'Artifact unavailable';

  @override
  String artifactRevisionLabel(int count) {
    return '$count revisions';
  }

  @override
  String get artifactShowMore => 'Show more';

  @override
  String get artifactShowLess => 'Show less';

  @override
  String get artifactCopy => 'Copy';

  @override
  String get artifactCopied => 'Artifact copied';

  @override
  String get artifactsTabLabel => 'Artifacts';

  @override
  String get ideTabMemory => 'Memory';

  @override
  String get spaceMemoryEmptyTitle => 'This space has no memory yet';

  @override
  String get spaceMemoryEmptyBody =>
      'Every run in this space reads its memory before it starts. Write down decisions, conventions and where things are, and attach the tickets and documents that matter.';

  @override
  String get spaceMemoryEmptyReadOnly =>
      'Every run in this space reads its memory before it starts. Nobody has written it yet.';

  @override
  String get spaceMemoryWrite => 'Write memory';

  @override
  String get spaceMemoryEdit => 'Edit';

  @override
  String get spaceMemoryEditorHint =>
      'Decisions, conventions, where things are, open questions…';

  @override
  String spaceMemoryUpdatedBy(String name, String time) {
    return 'Updated by $name $time';
  }

  @override
  String spaceMemoryCharacterCount(int count, int limit) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);
    final intl.NumberFormat limitNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String limitString = limitNumberFormat.format(limit);

    String _temp0 = intl.Intl.pluralLogic(
      limit,
      locale: localeName,
      other: '$countString of $limitString characters',
      one: '$countString of 1 character',
    );
    return '$_temp0';
  }

  @override
  String spaceMemoryTooLong(int over) {
    final intl.NumberFormat overNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String overString = overNumberFormat.format(over);

    String _temp0 = intl.Intl.pluralLogic(
      over,
      locale: localeName,
      other:
          '$overString characters over the limit. Keep the memory short and attach a document for longer material.',
      one:
          '1 character over the limit. Keep the memory short and attach a document for longer material.',
    );
    return '$_temp0';
  }

  @override
  String get spaceMemoryReadOnly =>
      'You can read this memory but not change it.';

  @override
  String get spaceMemoryConflictTitle =>
      'The memory changed while you were editing';

  @override
  String get spaceMemoryConflictBody =>
      'Compare the saved version with your draft, then load the saved version or save your draft over it.';

  @override
  String get spaceMemoryConflictLatest => 'Saved version';

  @override
  String get spaceMemoryConflictDraft => 'Your draft';

  @override
  String get spaceMemoryConflictReload => 'Load saved version';

  @override
  String get spaceMemoryConflictOverwrite => 'Save my draft over it';

  @override
  String get spaceMemoryAttachmentsTitle => 'Attached';

  @override
  String spaceMemoryAttachmentsCount(int count, int limit) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);
    final intl.NumberFormat limitNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String limitString = limitNumberFormat.format(limit);

    return '$countString of $limitString';
  }

  @override
  String get spaceMemoryAttachmentsEmpty =>
      'Attach the tickets and documents every run in this space should know about.';

  @override
  String get spaceMemoryAttach => 'Attach';

  @override
  String spaceMemoryAttachmentsFull(int limit) {
    final intl.NumberFormat limitNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String limitString = limitNumberFormat.format(limit);

    String _temp0 = intl.Intl.pluralLogic(
      limit,
      locale: localeName,
      other:
          'The memory holds at most $limitString attachments. Remove one to attach another.',
      one:
          'The memory holds at most 1 attachment. Remove it to attach another.',
    );
    return '$_temp0';
  }

  @override
  String get spaceMemoryAttachmentNotReadable => 'Not readable for you';

  @override
  String get spaceMemoryAttachmentMissing => 'Deleted or in the trash';

  @override
  String get spaceMemoryKindTicket => 'Ticket';

  @override
  String get spaceMemoryKindDocument => 'Document';

  @override
  String spaceMemoryAttachmentLabel(String title, String state) {
    return '$title · $state';
  }

  @override
  String get spaceMemoryPickerTitle => 'Attach to the space memory';

  @override
  String get spaceMemoryPickerSearch => 'Search tickets and documents';

  @override
  String get spaceMemoryPickerTickets => 'Tickets';

  @override
  String get spaceMemoryPickerDocuments => 'Documents';

  @override
  String get spaceMemoryPickerNoMatches => 'Nothing matches';

  @override
  String get spaceMemoryPickerAttached => 'Attached';

  @override
  String get spaceMemoryRefusalConflict =>
      'The memory changed since you opened it. Load the saved version and try again.';

  @override
  String get spaceMemoryRefusalTooLong =>
      'The memory is too long. Keep it short and attach a document for longer material.';

  @override
  String get spaceMemoryRefusalAttachmentsFull =>
      'The memory already holds as many attachments as it can. Remove one first.';

  @override
  String get artifactsEmptyTitle => 'No artifacts yet';

  @override
  String get artifactsEmptyBody =>
      'When an agent publishes a table, chart, or diagram here, it appears in this list.';

  @override
  String get artifactRevisionPickerLabel => 'Revision';

  @override
  String get artifactRestoreRevision => 'Restore this revision';

  @override
  String get artifactOpenInTab => 'Open in tab';

  @override
  String get artifactTitleFallback => 'Artifact';

  @override
  String get providerGenerationLabel => 'Generation defaults';

  @override
  String get providerGenerationHint =>
      'Leave a field empty to use the endpoint\'s own default. Models publish their own output ceilings and sampling recipes; serving one at other values can degrade it.';

  @override
  String get providerMaxTokensLabel => 'Max output tokens';

  @override
  String get addModel => 'Add model';

  @override
  String get modelListTitle => 'Model list';

  @override
  String get railProvidersGroup => 'Providers';

  @override
  String get railCustomProvidersGroup => 'Custom providers';

  @override
  String get editModelSettings => 'Edit model settings';

  @override
  String get modelIdLabel => 'Model ID';

  @override
  String get modelIdImmutableHint =>
      'The id the endpoint serves; fixed once listed.';

  @override
  String get contextWindowLabel => 'Context window';

  @override
  String get inputTypesLabel => 'Input types';

  @override
  String get outputTypesLabel => 'Output types';

  @override
  String get modalityText => 'Text';

  @override
  String get modalityImage => 'Image';

  @override
  String get modalityAudio => 'Audio';

  @override
  String get modalityVideo => 'Video';

  @override
  String get modalityPdf => 'PDF';

  @override
  String get modelOverrideReset => 'Reset to automatic';

  @override
  String get modelOverrideEdited => 'Edited';

  @override
  String get manualModelBadge => 'Added by hand';

  @override
  String get modelIdRequired => 'Enter a model id.';

  @override
  String get modelTokensInvalid => 'Enter a positive whole number of tokens.';

  @override
  String get removeModelAction => 'Remove model';

  @override
  String removeModelConfirmTitle(String model) {
    return 'Remove $model?';
  }

  @override
  String get removeModelConfirmBody =>
      'The model leaves the list and agents pinned to it stop working. The provider is unaffected.';

  @override
  String get addModelProviderTitle => 'Add model provider';

  @override
  String get addModelProviderDescription =>
      'Configure a custom API endpoint and its models.';

  @override
  String get modelListEmptyHint =>
      'No models configured. Add a model to use it in chat.';

  @override
  String get addProviderModelsHint =>
      'Models are fetched live once the endpoint answers. Add one by hand only if it cannot list its own.';

  @override
  String get providerTemperatureLabel => 'Temperature';

  @override
  String get providerTopPLabel => 'Top-p';

  @override
  String get providerTopKLabel => 'Top-k';

  @override
  String get providerGenerationSaved => 'Generation defaults saved';

  @override
  String get providerGenerationInvalid =>
      'Check the values: max output tokens and top-k must be positive, temperature 0–2, top-p 0–1.';

  @override
  String get providerGenerationOverridden => 'Overridden';

  @override
  String get branchNotPushed => 'not pushed';

  @override
  String branchNotOnRemote(String branch) {
    return '“$branch” only exists in this conversation';
  }

  @override
  String get branchNotOnRemoteHint =>
      'GitHub has never seen this branch, so a pull request cannot use it yet. Publishing pushes the commits already in the worktree — uncommitted changes are left alone.';

  @override
  String get publishBranch => 'Publish branch';

  @override
  String branchPublished(String branch) {
    return 'Published “$branch” to origin';
  }

  @override
  String branchPublishedWithUncommitted(int count) {
    return 'Branch published. $count uncommitted change(s) were not included.';
  }

  @override
  String get composePrLoadingBranches => 'Loading branches from GitHub…';

  @override
  String get composePrBranchesFailed =>
      'Could not load branches from GitHub. Type a branch name, or check the GitHub connection.';

  @override
  String get composePrSubtitleFromSpace =>
      'From this conversation’s branch — publish it first if GitHub hasn’t seen it';

  @override
  String get obsTabInsights => 'Insights';

  @override
  String get obsTabLive => 'Live';

  @override
  String get obsTabQuality => 'Quality';

  @override
  String get obsTabUsage => 'Usage';

  @override
  String get obsUsageTotalTokens => 'Total tokens';

  @override
  String get obsUsagePeakTokens => 'Peak tokens';

  @override
  String get obsUsageLongestSession => 'Longest session';

  @override
  String get obsUsageCurrentStreak => 'Current streak';

  @override
  String get obsUsageLongestStreak => 'Longest streak';

  @override
  String obsUsageDayCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days',
      one: '1 day',
      zero: '0 days',
    );
    return '$_temp0';
  }

  @override
  String get obsUsageTokenActivity => 'Token activity';

  @override
  String get obsUsageActivityModeLabel => 'Token activity mode';

  @override
  String get obsUsageModeDaily => 'Daily';

  @override
  String get obsUsageModeWeekly => 'Weekly';

  @override
  String get obsUsageModeCumulative => 'Cumulative';

  @override
  String get obsUsageTimeRange => 'Time range';

  @override
  String get obsUsageTrendTitle => 'Daily token trend';

  @override
  String get obsUsageModelUsage => 'Model usage';

  @override
  String get obsUsageTokensLabel => 'tokens';

  @override
  String get obsUsageNoActivity => 'No token usage recorded yet';

  @override
  String get obsUsageOtherModels => 'Other';

  @override
  String obsUsageCellReadout(String date, String tokens) {
    return '$date · $tokens tokens';
  }

  @override
  String obsUsageActivitySummary(
    String start,
    String end,
    int activeDays,
    String peak,
  ) {
    return 'Token activity from $start to $end. $activeDays active days. Busiest day $peak tokens.';
  }

  @override
  String get obsScreenSubtitle =>
      'Live agent control, cost attribution, quotas and quality signals';

  @override
  String get obsRangeLast24h => 'Last 24 hours';

  @override
  String get obsRangeLast7d => 'Last 7 days';

  @override
  String get obsRangeLast30d => 'Last 30 days';

  @override
  String get obsRangeAll => 'All time';

  @override
  String get obsAddFilter => 'Add filter';

  @override
  String get obsFilterModel => 'Model';

  @override
  String get obsFilterStatus => 'Status';

  @override
  String get obsFilterRole => 'Role';

  @override
  String get obsKpiTotalRuns => 'Total runs';

  @override
  String get obsKpiTotalCost => 'Total cost';

  @override
  String get obsKpiErrorRate => 'Error rate';

  @override
  String get obsKpiCacheRate => 'Cache rate';

  @override
  String get obsKpiTokensPerSec => 'Tokens / sec';

  @override
  String get obsKpiAvgLatency => 'Avg latency';

  @override
  String get obsKpiTtft => 'Time to first token';

  @override
  String obsDeltaVsPrevious(String delta) {
    return '$delta vs previous period';
  }

  @override
  String get obsChartActivity => 'Activity';

  @override
  String get obsChartCost => 'Cost over time';

  @override
  String get obsLegendRuns => 'Runs';

  @override
  String get obsLegendErrors => 'Errors';

  @override
  String get obsAgentsTitle => 'Agents';

  @override
  String get obsShowFewerConversations => 'Show fewer';

  @override
  String get obsConversationsTitle => 'Conversations';

  @override
  String obsShowAllConversations(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Show all $count conversations',
      one: 'Show 1 conversation',
    );
    return '$_temp0';
  }

  @override
  String get obsColConversation => 'Conversation';

  @override
  String get obsFilterConversation => 'Conversation';

  @override
  String get obsRunsTitle => 'Runs';

  @override
  String get obsNoRunsInRange => 'No runs in this range';

  @override
  String get obsColTime => 'Time';

  @override
  String get obsColAgent => 'Agent';

  @override
  String get obsColStatus => 'Status';

  @override
  String get obsColModel => 'Model';

  @override
  String get obsColDuration => 'Duration';

  @override
  String get obsColTokens => 'Tokens';

  @override
  String get obsColCost => 'Cost';

  @override
  String get obsColErrors => 'Errors';

  @override
  String get obsColRuns => 'Runs';

  @override
  String get obsColAvgLatency => 'Avg latency';

  @override
  String get obsColLastActive => 'Last active';

  @override
  String get obsStatusPending => 'Pending';

  @override
  String get obsStatusRunning => 'Running';

  @override
  String get obsStatusCompleted => 'Completed';

  @override
  String get obsStatusError => 'Error';

  @override
  String get obsRosterEmpty => 'No agents yet';

  @override
  String get obsRosterEmptyDescription =>
      'Dispatch an agent and it will appear here live — status, current tool, tokens, cost.';

  @override
  String get obsKillAgent => 'Kill agent';

  @override
  String get obsRosterTokensLabel => 'tok';

  @override
  String get obsCostByRoleTitle => 'Cost by role';

  @override
  String get obsCostByRoleSubtitle =>
      'Where this workspace spends, by agent role';

  @override
  String get obsRoleMain => 'Main';

  @override
  String get obsRoleSubagents => 'Sub-agents';

  @override
  String obsRoleSplitCaption(String main, String sub) {
    return 'Main: $main · sub-agents: $sub';
  }

  @override
  String get obsTotal => 'Total';

  @override
  String get obsTokenModelTitle => 'Token model (5 axes)';

  @override
  String get obsTokenModelSubtitle =>
      'Every token this workspace has spent, by axis';

  @override
  String get obsAxisInput => 'Input';

  @override
  String get obsAxisOutput => 'Output';

  @override
  String get obsAxisReasoning => 'Reasoning';

  @override
  String get obsAxisCacheRead => 'Cache read';

  @override
  String get obsAxisCacheWrite => 'Cache write';

  @override
  String get obsTotalTokens => 'Total tokens';

  @override
  String get obsCacheDiscountNote =>
      'Cache-read tokens are billed at a discount, so they cost far less than the same volume of fresh input.';

  @override
  String get obsByModelTitle => 'By model';

  @override
  String get obsByModelSubtitle => 'Token and cost usage per model';

  @override
  String get obsNoModelUsage => 'No model usage recorded yet.';

  @override
  String obsRunCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count runs',
      one: '1 run',
    );
    return '$_temp0';
  }

  @override
  String get obsPerRunTitle => 'Per-run';

  @override
  String get obsPerRunSubtitle => 'Typical token cost of a single run';

  @override
  String get obsMedianRunTokens => 'Median run tokens';

  @override
  String get obsMedianRunTokensSub => 'Midpoint across all runs';

  @override
  String get obsRunsInWorkspace => 'In this workspace';

  @override
  String get obsCostShare => 'Cost share';

  @override
  String get obsQuotaConfiguredLimits => 'Configured limits';

  @override
  String get obsQuotaConfiguredLimitsSubtitle =>
      'Usage against the ceilings you set, worst status first.';

  @override
  String get obsQuotaAddLimit => 'Add limit';

  @override
  String get obsQuotaNoLimits =>
      'No quota limits configured yet — add one to track usage against a ceiling.';

  @override
  String obsQuotaRemoveSemantic(String title) {
    return 'Remove $title limit';
  }

  @override
  String obsQuotaResetDetail(String duration, String status) {
    return 'Resets in $duration · $status';
  }

  @override
  String get obsQuotaUsageWindows => 'Usage windows';

  @override
  String get obsQuotaUsageWindowsSubtitle =>
      'Observed usage across all providers, no ceiling applied.';

  @override
  String get obsQuotaNoUsage => 'No usage recorded yet.';

  @override
  String get obsQuotaTokensUsed => 'Tokens used';

  @override
  String get obsQuotaRequests => 'Requests';

  @override
  String get obsQuotaUnitTokens => 'tokens';

  @override
  String get obsQuotaUnitRequests => 'requests';

  @override
  String get obsQuotaUnitCost => 'cost';

  @override
  String get obsQuotaAddLimitTitle => 'Add quota limit';

  @override
  String get obsQuotaProviderLabel => 'Provider';

  @override
  String get obsQuotaWindowLabel => 'Window';

  @override
  String get obsQuotaUnitLabel => 'Unit';

  @override
  String obsQuotaLimitLabel(String unit) {
    return 'Limit ($unit)';
  }

  @override
  String get obsQuotaCentsHint => 'In US cents (500 = \$5.00).';

  @override
  String get obsQuotaStatusOk => 'Ok';

  @override
  String get obsQuotaStatusWarning => 'Warning';

  @override
  String get obsQuotaStatusExhausted => 'Exhausted';

  @override
  String get obsQuotaStatusUnknown => 'Unknown';

  @override
  String get obsGoalNoActiveTitle => 'No active goal';

  @override
  String get obsGoalNoActiveBody =>
      'Set a goal to give the agents an objective and an optional token budget. As runs complete, the budget fills and the agents are nudged to wrap up once it is nearly spent.';

  @override
  String get obsGoalSetGoal => 'Set a goal';

  @override
  String get obsGoalTokenBudget => 'Token budget';

  @override
  String obsGoalTokensLeft(String tokens) {
    return '$tokens left';
  }

  @override
  String obsGoalTokensUsedNoBudget(String tokens) {
    return '$tokens (no budget set)';
  }

  @override
  String get obsGoalTokensUsed => 'Tokens used';

  @override
  String get obsGoalElapsed => 'Elapsed';

  @override
  String get obsGoalWrapUp => 'Wrap up';

  @override
  String get obsGoalClear => 'Clear goal';

  @override
  String get obsGoalFallbackTitle => 'Goal';

  @override
  String get obsGoalSubtitle => 'Goal Mode budget';

  @override
  String get obsGoalStatusActive => 'Active';

  @override
  String get obsGoalStatusPaused => 'Paused';

  @override
  String get obsGoalStatusBudgetLimited => 'Budget limited';

  @override
  String get obsGoalStatusComplete => 'Complete';

  @override
  String get obsGoalStatusDropped => 'Dropped';

  @override
  String get obsGoalObjectiveLabel => 'Objective';

  @override
  String get obsGoalBudgetLabel => 'Token budget (optional)';

  @override
  String get obsGoalSetAction => 'Set goal';

  @override
  String get obsBenchmarkPassAt1 => 'pass@1';

  @override
  String get obsBenchmarkSuccessPct => 'Success %';

  @override
  String get obsBenchmarkPassed => 'Passed';

  @override
  String get obsBenchmarkFailed => 'Failed';

  @override
  String get obsBenchmarkErrors => 'Errors';

  @override
  String get obsBenchmarkSpend => 'Spend';

  @override
  String get obsBenchmarkCostPerTask => 'Cost / task';

  @override
  String get obsBenchmarkTrials => 'Trials';

  @override
  String get obsBenchmarkNoTrials => 'No runs to score yet.';

  @override
  String obsBenchmarkAndMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'And $count more',
      one: 'And 1 more',
    );
    return '$_temp0';
  }

  @override
  String get obsBenchmarkTrialPass => 'Pass';

  @override
  String get obsBenchmarkTrialFail => 'Fail';

  @override
  String get obsBenchmarkTrialError => 'Error';

  @override
  String get obsBenchmarkTrialRunning => 'Running';

  @override
  String get obsBenchmarkReward => 'Reward';

  @override
  String get obsBenchmarkReport => 'Report';

  @override
  String get obsBenchmarkCopyMarkdown => 'Copy markdown';

  @override
  String get obsBenchmarkCopied => 'Report copied to clipboard';

  @override
  String get obsBehaviorCaption =>
      'These are frustration signals parsed from your own messages — a read on conversation health, not a score for the agents. Computed locally; nothing leaves this device.';

  @override
  String get obsBehaviorMessagesAnalyzed => 'Messages analyzed';

  @override
  String get obsBehaviorTotalSignals => 'Total signals';

  @override
  String get obsBehaviorYelling => 'Yelling';

  @override
  String get obsBehaviorProfanity => 'Profanity';

  @override
  String get obsBehaviorAnguish => 'Anguish';

  @override
  String get obsBehaviorNegation => 'Negation';

  @override
  String get obsBehaviorRepetition => 'Repetition';

  @override
  String get obsBehaviorBlame => 'Blame';

  @override
  String get obsBehaviorConversationsTitle => 'Most-frustrated conversations';

  @override
  String get obsBehaviorConversationsSubtitle =>
      'Ranked by signal density across your messages.';

  @override
  String get obsBehaviorNoSignals =>
      'No frustration signals detected — smooth sailing.';

  @override
  String obsBehaviorMessagesCount(String count) {
    return '$count messages analyzed';
  }

  @override
  String obsBehaviorSignalsCount(String count) {
    return '$count signals';
  }

  @override
  String get obsAgentStatusIdle => 'Idle';

  @override
  String get obsAgentKindSub => 'Sub';

  @override
  String get noChecksOnCommit => 'No checks have run on this commit.';

  @override
  String checksSummaryRunning(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Running — $count jobs',
      one: 'Running — 1 job',
    );
    return '$_temp0';
  }

  @override
  String checksSummarySuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'All checks passed — $count jobs',
      one: 'All checks passed — 1 job',
    );
    return '$_temp0';
  }

  @override
  String checksSummaryNeutral(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Completed — $count jobs',
      one: 'Completed — 1 job',
    );
    return '$_temp0';
  }

  @override
  String checksSummaryFailure(int failed, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$total jobs',
      one: '1 job',
    );
    return '$failed of $_temp0 failed';
  }

  @override
  String graphJobsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count jobs',
      one: '1 job',
    );
    return '$_temp0';
  }

  @override
  String matrixJobLabel(String jobId) {
    return 'Matrix: $jobId';
  }

  @override
  String get jobLogsPending => 'Logs will appear here when the job finishes.';

  @override
  String get jobLogsUnavailable => 'Logs aren\'t available for this job.';

  @override
  String get noLogsForStep => 'No logs captured for this step.';

  @override
  String get jobLogsTruncated =>
      'Log truncated — showing the most recent output.';

  @override
  String get fullLog => 'Full log';

  @override
  String get copyLogs => 'Copy logs';

  @override
  String get resizeGraph => 'Drag to resize the graph';

  @override
  String workflowRunStartedAgo(String time) {
    return 'Started $time';
  }

  @override
  String workflowRunCompletedAgo(String time) {
    return 'Completed $time';
  }

  @override
  String get chatBridgesTitle => 'Chat bridges';

  @override
  String chatProviderDescription(String provider, String command) {
    return 'Mention the bot in $provider to put an agent on something, or draft tickets with $command.';
  }

  @override
  String chatConnectProvider(String provider) {
    return 'Connect $provider';
  }

  @override
  String get chatDisconnectProvider => 'Disconnect';

  @override
  String chatConnectedTo(String botName, String teamName) {
    return '$botName in $teamName';
  }

  @override
  String get chatStateLive => 'Live';

  @override
  String get chatStateConnecting => 'Connecting…';

  @override
  String get chatStateError => 'Connection error';

  @override
  String get chatNotConnected => 'Not connected';

  @override
  String chatStreamingUnavailable(String provider) {
    return 'Live streaming is off for this $provider app — replies arrive as one message.';
  }

  @override
  String chatAdminOnly(String provider) {
    return 'Only an admin can connect $provider for this workspace.';
  }

  @override
  String chatConnectHint(String provider) {
    return 'Create a $provider app, then paste its credentials here. Control Center connects out to $provider, so this server needs no public address.';
  }

  @override
  String chatOpenConsole(String provider) {
    return 'Open $provider console';
  }

  @override
  String get chatOpenSetupGuide => 'Setup guide';

  @override
  String get chatFieldBotToken => 'Bot token';

  @override
  String get chatFieldAppToken => 'App-level token';

  @override
  String get chatFieldConfigRefreshToken => 'App configuration token';

  @override
  String chatFieldOptional(String label) {
    return '$label (optional)';
  }

  @override
  String chatLinkMyAccount(String provider) {
    return 'Link my $provider account';
  }

  @override
  String chatLinkMyAccountDescription(String provider) {
    return 'Link your $provider account so messages you send there are attributed to you.';
  }

  @override
  String chatLinkedAs(String externalUserId) {
    return 'Linked to $externalUserId';
  }

  @override
  String chatLinkCodeTitle(String provider) {
    return 'Link your $provider account';
  }

  @override
  String chatLinkCodeInstruction(String provider) {
    return 'Send this code to the $provider bot in a direct message. It works once and expires in 15 minutes.';
  }

  @override
  String chatLinkCodeLinked(String provider) {
    return 'Your $provider account is now linked — messages you send there are attributed to you.';
  }

  @override
  String get chatLinkedAccounts => 'Linked accounts';

  @override
  String chatNoLinkedAccounts(String provider) {
    return 'No one has linked their $provider account yet.';
  }

  @override
  String chatLinkedMemberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count linked accounts',
      one: '1 linked account',
    );
    return '$_temp0';
  }

  @override
  String chatLinkMethodEmail(String externalUserId) {
    return '$externalUserId · matched by email';
  }

  @override
  String chatLinkMethodCode(String externalUserId) {
    return '$externalUserId · linked with a code';
  }

  @override
  String get chatUnlink => 'Unlink';

  @override
  String get chatCustomizeBot => 'Customize bot';

  @override
  String get chatCustomizeBotDescription =>
      'Rename the bot, change what it says about itself, or rename the slash command.';

  @override
  String get chatCustomizeBotUnavailable =>
      'Control Center needs an app configuration token to edit the bot. Reconnect and include one.';

  @override
  String chatCreateAppTitle(String provider) {
    return 'Create the $provider app';
  }

  @override
  String chatCreateAppHint(String provider) {
    return 'Control Center can create the $provider app for you, with the right permissions and events already set. You will finish in $provider, then paste the credentials here.';
  }

  @override
  String get chatCreateApp => 'Create app';

  @override
  String get chatCreateAppCta => 'Create app for me';

  @override
  String get chatAppNameLabel => 'App name';

  @override
  String get chatBotDisplayNameLabel => 'Bot name (what members type after @)';

  @override
  String get chatDescriptionLabel => 'Short description';

  @override
  String get chatAgentDescriptionLabel => 'What the bot says it can do';

  @override
  String get chatCommandLabel => 'Slash command';

  @override
  String get chatDirectMessages => 'Direct messages';

  @override
  String chatDirectMessagesHint(String provider) {
    return 'Lets members chat with the bot in a DM. May need a paid $provider plan.';
  }

  @override
  String chatAppCreated(String provider, String appId) {
    return '$provider created the app $appId.';
  }

  @override
  String chatRemainingSteps(String provider) {
    return 'A few steps are left and only $provider can do them:';
  }

  @override
  String get chatStepAppToken => 'Generate an app-level token';

  @override
  String get chatStepInstall => 'Install the app';

  @override
  String get chatOpenAppSettings => 'Open app settings';

  @override
  String get chatContinueToCredentials => 'Paste the credentials';

  @override
  String chatBotUpdated(String provider) {
    return 'Bot updated in $provider.';
  }

  @override
  String chatScopesChangedReinstall(String provider) {
    return '$provider changed the app\'s permissions. Reinstall the app for them to take effect.';
  }

  @override
  String get chatReinstallApp => 'Reinstall app';

  @override
  String chatIconNotEditable(String provider) {
    return 'The bot\'s icon can only be changed in $provider\'s own app settings.';
  }

  @override
  String chatCreateAppLinkHint(String provider) {
    return 'You can also create it in $provider yourself — no token needed. The settings above travel with the link.';
  }

  @override
  String chatCreateAppWithLink(String provider) {
    return 'Create in $provider';
  }

  @override
  String chatSetupLinkBody(String provider) {
    return '$provider opened in your browser with this configuration pre-filled. Create the app there, then finish these steps and come back with the tokens.';
  }

  @override
  String chatSetupLinkNotManageable(String provider) {
    return '$provider does not report which app it created, so customizing the bot from here needs an app configuration token later.';
  }

  @override
  String get chatStepCreateApp =>
      'Create the app from the pre-filled configuration';

  @override
  String chatStepCreateAppHint(String provider) {
    return 'Pick a workspace in $provider and confirm.';
  }

  @override
  String get chatStepAppTokenHint =>
      'Basic information → app-level tokens, with the connections:write scope.';

  @override
  String get chatStepInstallHint =>
      'Install app → copy the bot user OAuth token.';

  @override
  String get aboutAppVersion => 'App version';

  @override
  String get aboutServerVersion => 'Connected server';

  @override
  String get aboutRpcCatalog => 'RPC catalog';

  @override
  String get aboutServerUnknown => 'Not reported';

  @override
  String get serverStaleTitle => 'The bundled server is older than this app';

  @override
  String serverStaleBody(String serverVersion, String appVersion) {
    return 'The running cc_server is $serverVersion while this app is $appVersion. Restart the app so it picks up the latest bundled server build.';
  }

  @override
  String get serverStaleRemoteTitle =>
      'The connected server is older than this app';

  @override
  String serverStaleRemoteBody(String serverVersion, String appVersion) {
    return 'The connected cc_server is $serverVersion while this app is $appVersion. Update the server and restart its cc_server process.';
  }

  @override
  String get updateCheckButton => 'Check for updates';

  @override
  String get updateChecking => 'Checking for updates…';

  @override
  String get updateUpToDate => 'You\'re up to date';

  @override
  String get updateDeferredBusy =>
      'An update is ready but a meeting is recording — it will prompt after it ends.';

  @override
  String get updateOpenedReleasesPage =>
      'Opened the releases page in your browser.';

  @override
  String get updateCheckFailed => 'Update check failed';

  @override
  String updateAvailableVersion(String version) {
    return 'Version $version is available.';
  }

  @override
  String get updateBannerTitle => 'A new Control Center is available';

  @override
  String get updateBannerRefresh => 'Refresh';

  @override
  String get updateBlockedRecording =>
      'Refreshing is paused while a meeting is recording — it will reload when it ends.';

  @override
  String get settingsScopeYou => 'You';

  @override
  String get settingsScopeWorkspace => 'Workspace';

  @override
  String get settingsScopeServer => 'Server';

  @override
  String get settingsProfile => 'Profile & identity';

  @override
  String get settingsYourDevices => 'Your devices';

  @override
  String get settingsWorkspaceGeneral => 'General';

  @override
  String get settingsServerConnection => 'Connection & status';

  @override
  String get settingsModelProviders => 'Model providers';

  @override
  String get settingsVoiceModels => 'Voice & meeting models';

  @override
  String get settingsDiagnostics => 'Diagnostics & privacy';

  @override
  String get settingsAbout => 'About';

  @override
  String get settingsProfileDescription =>
      'Your name, email and git identity in this workspace. Switching workspace switches this overlay; your username, sign-in and devices stay on your account in You → Profile.';

  @override
  String get settingsServerConnectionDescription =>
      'Which server this client talks to, and how this server is shared (mDNS, tunnels, relay).';

  @override
  String get settingsAboutDescription => 'Build identity and updates.';

  @override
  String get settingsDiagnosticsDescription =>
      'Isolation, indexing, syncing, logging and crash reporting for this install.';

  @override
  String get settingsWorkspaceGeneralDescription =>
      'Policy and conventions shared by everyone in this workspace.';

  @override
  String get settingsWorkspaceMeetingsDescription =>
      'Note templates and saved voices for meetings in this workspace.';

  @override
  String get settingsWorkspacePolicyLabel => 'Workspace policy';

  @override
  String get settingsWorkspacePolicyDescription =>
      'Applies to every member and every agent in this workspace.';

  @override
  String get settingsSecretGlobsLabel => 'Secret path exclusions';

  @override
  String get settingsSecretGlobsHelp =>
      'One glob per line. These paths are hidden from viewers and guests on code-bearing surfaces, on top of the built-in defaults.';

  @override
  String get settingsReviewConcurrencyLabel => 'Review fan-out';

  @override
  String get settingsReviewConcurrencyHelp =>
      'How many reviewers are dispatched in parallel when no explicit count is given.';

  @override
  String get settingsReviewLevelLabel => 'Review level';

  @override
  String get settingsReviewLevelHelp =>
      'How deep the AI review goes, and how much of what it finds is reported up front. Nothing is discarded — a lighter level groups minor findings instead of dropping them.';

  @override
  String get reviewLevelLight => 'Light';

  @override
  String get reviewLevelBalanced => 'Balanced';

  @override
  String get reviewLevelThorough => 'Thorough';

  @override
  String get reviewLevelLightHint =>
      'One reviewer. Only what materially matters is reported up front.';

  @override
  String get reviewLevelBalancedHint =>
      'Three reviewers covering QA, architecture and implementation.';

  @override
  String get reviewLevelThoroughHint =>
      'Adds security and performance specialists, and reports everything found.';

  @override
  String get askAiReviewAtLevel => 'Review at a different level';

  @override
  String get reviewFindingResolve => 'Fixed';

  @override
  String get reviewFindingResolveHint =>
      'Mark this finding as fixed. It stops counting against the review.';

  @override
  String reviewConfirmerLabel(int number) {
    return 'Reviewer $number';
  }

  @override
  String get reviewFindingDismiss => 'Dismiss';

  @override
  String get reviewFindingDismissHint =>
      'Not a real problem. Reviewers stop flagging this pattern on future PRs.';

  @override
  String get reviewFindingReopen => 'Reopen';

  @override
  String get reviewFindingStatusUndoLabel => 'Finding status';

  @override
  String get reviewFindingDismissTitle => 'Dismiss this finding';

  @override
  String get reviewFindingDismissReasonHint =>
      'Why does this not apply? Reviewers will read it.';

  @override
  String reviewFindingStatusFailed(String error) {
    return 'Could not update the finding: $error';
  }

  @override
  String get reviewStaleTitle => 'This review is out of date';

  @override
  String get reviewStaleBody =>
      'The pull request has moved on since this review ran. Findings may point at code that no longer exists.';

  @override
  String reviewStaleReviewedAt(String sha) {
    return 'Reviewed at $sha';
  }

  @override
  String get reviewStaleRerun => 'Review again';

  @override
  String reviewStaleNotificationTitle(int prNumber) {
    return 'Review out of date on #$prNumber';
  }

  @override
  String reviewStaleNotificationBody(String title) {
    return '$title has new commits since its last review.';
  }

  @override
  String get reviewCategorySecurity => 'Security';

  @override
  String get reviewCategoryStability => 'Stability';

  @override
  String get reviewCategoryDataIntegrity => 'Data integrity';

  @override
  String get reviewCategoryCorrectness => 'Correctness';

  @override
  String get reviewCategoryPerformance => 'Performance';

  @override
  String get reviewCategoryMaintainability => 'Maintainability';

  @override
  String get reviewEffortQuickWin => 'Quick win';

  @override
  String get reviewEffortModerate => 'Moderate';

  @override
  String get reviewEffortHeavyLift => 'Heavy lift';

  @override
  String get reviewProposedFix => 'Proposed fix';

  @override
  String get reviewAiAgentPrompt => 'Prompt for AI agents';

  @override
  String get reviewCopyAiPrompt => 'Copy prompt';

  @override
  String get settingsWorkspaceAdminOnly =>
      'Only workspace admins can change these.';

  @override
  String get settingsModelsTitle => 'Models';

  @override
  String get settingsModelsDescription =>
      'The model and effort a run gets when nothing names one, and the model short tasks use.';

  @override
  String get settingsModelsDefaultTitle => 'Default model';

  @override
  String get settingsModelsDefaultDescription =>
      'Conversations, pipeline nodes and schedules that name no model run with this one. A conversation can change it at any time.';

  @override
  String get settingsModelsDefaultUnset => 'Not set';

  @override
  String get settingsModelsDefaultMissing =>
      'With no default, a run that names no model is refused until someone picks one.';

  @override
  String get settingsModelsSmallTaskTitle => 'Model for short tasks';

  @override
  String get settingsModelsSmallTaskDescription =>
      'Titles, summaries and other short tasks use this model. Automatic picks a fast model from the default model\'s provider.';

  @override
  String get settingsModelsSmallTaskAutomatic => 'Automatic';

  @override
  String get workspaceBudgetTitle => 'Monthly budget';

  @override
  String get workspaceBudgetDescription =>
      'The most this workspace\'s runs may cost in one calendar month, counted in UTC.';

  @override
  String workspaceBudgetSpentOf(String spent, String limit, int percent) {
    return '$spent spent of $limit this month ($percent%)';
  }

  @override
  String workspaceBudgetSpentNoLimit(String spent) {
    return '$spent spent this month. No limit is set.';
  }

  @override
  String get workspaceBudgetLimitLabel => 'Monthly limit';

  @override
  String workspaceBudgetLimitInvalid(String max) {
    return 'Enter an amount above zero, up to $max.';
  }

  @override
  String get workspaceBudgetSave => 'Save limit';

  @override
  String get workspaceBudgetRemove => 'Remove limit';

  @override
  String get workspaceBudgetHardStopTitle =>
      'Hold unattended runs at the limit';

  @override
  String get workspaceBudgetHardStopDescription =>
      'When this month\'s spend reaches the limit, runs that start without someone typing (schedules, goals, pull request replies, reports from child conversations) wait up to 7 days for a higher limit or the next month, and agents cannot start child conversations. Runs already going finish, and a message a person sends still starts a run. When off, reaching the limit only records a warning.';

  @override
  String get workspaceBudgetBlockedTitle => 'The monthly limit is reached';

  @override
  String get workspaceBudgetBlockedBody =>
      'Unattended runs are waiting and agents cannot start child conversations. Raise or remove the limit to let them go, or wait for the next month.';

  @override
  String get chatMyAccountsTitle => 'Linked chat accounts';

  @override
  String get settingsServerSso => 'Single sign-on';

  @override
  String get settingsServerSsoDescription =>
      'SAML and OpenID Connect login with user provisioning';

  @override
  String get ssoProviderSaml => 'SAML';

  @override
  String get ssoProviderOidc => 'OpenID Connect';

  @override
  String get ssoEnabledDescription => 'Users can sign in with this provider';

  @override
  String get ssoEnabledDescriptionOn => 'Sign-in is live for this provider';

  @override
  String get ssoIdpMetadataLabel => 'IdP metadata XML';

  @override
  String get ssoIdpMetadataHint => 'paste the IdP\'s EntityDescriptor XML';

  @override
  String get ssoEmailAttributeLabel => 'Email attribute';

  @override
  String get ssoDisplayNameAttributeLabel => 'Display name attribute';

  @override
  String get ssoGroupsAttributeLabel => 'Groups attribute';

  @override
  String get ssoIssuerLabel => 'Issuer URL';

  @override
  String get ssoClientIdLabel => 'Client ID';

  @override
  String get ssoGroupsClaimLabel => 'Groups claim';

  @override
  String get ssoAutoMemberLabel =>
      'Add users to every workspace on first login';

  @override
  String get ssoAutoMemberDescription =>
      'Turn off to require an invite per workspace';

  @override
  String get ssoAllowJitLabel => 'Provision unknown users on first login';

  @override
  String get ssoAllowJitDescription =>
      'Turn off to reject users without an existing account';

  @override
  String get ssoAllowIdpInitiatedLabel =>
      'Accept unsolicited (IdP-initiated) sign-in';

  @override
  String get ssoAllowIdpInitiatedDescription =>
      'Strictly for IdP portals that launch apps directly';

  @override
  String get ssoWantResponseSignedLabel => 'Require a signed response envelope';

  @override
  String get ssoWantResponseSignedDescription =>
      'Assertion signatures are always required';

  @override
  String get ssoTestConnectionButton => 'Test connection';

  @override
  String get ssoTestConnectionOk => 'Connection works:';

  @override
  String get ssoCopySpMetadata => 'Copy SP metadata';

  @override
  String get ssoCopySpMetadataDone => 'SP metadata copied to the clipboard';

  @override
  String get ssoSavedToast => 'Single sign-on settings saved';

  @override
  String get ssoUnavailable =>
      'This server does not expose single sign-on settings. Update the server binary and try again.';

  @override
  String get ssoScimCardTitle => 'User provisioning (SCIM)';

  @override
  String get ssoScimDescription =>
      'Point your identity provider\'s SCIM connector at the endpoint below with a bearer token. Deprovisioning revokes sessions and workspace access within seconds. The server must be reachable by the IdP (tunnel or public URL).';

  @override
  String get ssoScimEndpoint => 'SCIM endpoint';

  @override
  String get ssoScimEndpointUnknownOrigin =>
      'Set the server\'s public URL or enable a tunnel first';

  @override
  String get ssoScimRegenerate => 'Regenerate token';

  @override
  String get ssoScimRegenerateConfirm =>
      'Generate a new SCIM bearer token? The previous token stops working immediately.';

  @override
  String get ssoScimTokenTitle => 'Bearer token';

  @override
  String get ssoScimTokenPresent => 'A token is configured';

  @override
  String get ssoScimTokenAbsent => 'No token yet — generate one to enable SCIM';

  @override
  String get ssoScimTokenOnce => 'SCIM token (shown once)';

  @override
  String ssoSignInWith(String provider) {
    return 'Sign in with $provider';
  }

  @override
  String get ssoOpensBrowser => 'Opens your browser to finish signing in';

  @override
  String get ssoWaitingForBrowser =>
      'Waiting for your browser to finish signing in…';

  @override
  String get ssoBrowserOpenFailed =>
      'Could not open your browser for single sign-on';

  @override
  String get ssoUseManualPairing =>
      'Sign in with an invite or pairing key instead';

  @override
  String get ssoHideManualPairing => 'Hide manual pairing';

  @override
  String get ssoClientIdHint => 'Public (PKCE) client — no secret needed';

  @override
  String get ssoClientSecretLabel => 'Client secret (optional)';

  @override
  String get ssoClientSecretHintUnset =>
      'Only needed for confidential IdP clients';

  @override
  String get ssoClientSecretHintSet =>
      'A secret is stored — leave blank to keep it';

  @override
  String get ssoPairingToggle =>
      'Allow manual pairing (invite codes and pairing keys)';

  @override
  String get ssoPairingToggleDescription =>
      'Turn off to make joining single sign-on only — new devices arrive through SSO logins; existing devices keep working';

  @override
  String get ssoPairConfirmTitle => 'Connect to server?';

  @override
  String ssoPairConfirmBody(String server) {
    return 'A sign-in credential for $server arrived, but no sign-in was started from this app. Connect to this server?';
  }

  @override
  String get ssoPairConfirmConnect => 'Connect';

  @override
  String get ssoPairConfirmCancel => 'Ignore';

  @override
  String get forgeConnections => 'Code hosting';

  @override
  String get connect => 'Connect';

  @override
  String get disconnect => 'Disconnect';

  @override
  String get notConnected => 'Not connected';

  @override
  String get checkingConnection => 'Checking connection…';

  @override
  String forgeTokenTitle(String forge) {
    return '$forge token';
  }

  @override
  String get settingsAudio => 'Audio';

  @override
  String get settingsAudioDescription =>
      'Microphone, dictation, meeting detection and soundscape output.';

  @override
  String get audioDevicesSection => 'Audio devices';

  @override
  String get inputProfileSection => 'Input profile';

  @override
  String get inputProfileVoiceIsolation => 'Voice isolation';

  @override
  String get inputProfileVoiceIsolationHint =>
      'Your voice in front. Music, video and other sound around you are turned down before dictation and meetings are transcribed.';

  @override
  String get inputProfileStudio => 'Studio';

  @override
  String get inputProfileStudioHint =>
      'The microphone as it is, with no processing. For a quiet room, or a microphone that already cleans its own sound.';

  @override
  String get inputProfileCustom => 'Custom';

  @override
  String get inputProfileCustomHint => 'Choose the processing yourself.';

  @override
  String get inputProfileEchoCancellation => 'Echo cancellation';

  @override
  String get inputProfileEchoCancellationHint =>
      'Takes what this computer is playing out of the microphone, so a video or a call is not written down as you.';

  @override
  String get inputProfileNoiseSuppression => 'Noise suppression';

  @override
  String get inputProfileNoiseSuppressionHint =>
      'Turns down sound that is not your voice before it is transcribed.';

  @override
  String get voiceInputBehaviorSection => 'Dictation and meetings';

  @override
  String get audioOutputDeviceTitle => 'Output device';

  @override
  String get audioOutputDefaultHint =>
      'All app sound plays through the system default output.';

  @override
  String get audioOutputGone =>
      'The selected output device is no longer connected — the system default is used until you pick another.';

  @override
  String get reviewHubIntroBody =>
      'Agents analyze the diff, map the change areas and reach a consensus verdict.';

  @override
  String get reviewHubAlreadyRunning =>
      'A review is already running for this pull request';

  @override
  String reviewHubDeltaSummary(int resolved, int added, int open) {
    return 'Since last review: $resolved resolved · $added new · $open still open';
  }

  @override
  String reviewHubDeltaPreviousSha(String sha) {
    return 'Previously reviewed at $sha';
  }

  @override
  String reviewArtifactFixAll(int count) {
    return 'Send $count findings to agent';
  }

  @override
  String reviewArtifactFixSelected(int count) {
    return 'Send $count selected to agent';
  }

  @override
  String reviewArtifactCommentSelected(int count) {
    return 'Comment $count selected';
  }

  @override
  String get webConnectStayConnected => 'Stay connected on this device';

  @override
  String get webConnectStayConnectedDetail =>
      'Stay connected on this device (stores your key in this browser)';

  @override
  String failedToCreateWorkspace(String error) {
    return 'Failed to create workspace: $error';
  }

  @override
  String committedRelative(String relative) {
    return 'committed $relative';
  }

  @override
  String get newConversation => 'New conversation';

  @override
  String get untitledConversation => 'Untitled conversation';

  @override
  String get conversationTitleOptionalHint =>
      'Optional — leave empty and the title model names it automatically';

  @override
  String get contentSynthesizerUnavailable =>
      'The Content synthesizer agent is missing or has no working runner';

  @override
  String get conversationTitleGenerate => 'Generate';

  @override
  String get conversationTitleNoMessages =>
      'Send a message first. The title is generated from it.';

  @override
  String get conversationTitleGenerateFailed =>
      'Couldn\'t generate a title. Try again.';

  @override
  String get startThread => 'Start thread';

  @override
  String get deleteSpaceConfirm =>
      'Delete this space? All messages will be lost.';

  @override
  String threadTabTitle(String title) {
    return 'Thread: $title';
  }

  @override
  String threadReplyCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count replies',
      one: '1 reply',
    );
    return '$_temp0';
  }

  @override
  String threadLastReply(String time) {
    return 'Last reply $time';
  }

  @override
  String get signInAgain => 'Sign in again';

  @override
  String get forgeSignInBannerTitle =>
      'Code hosting isn\'t connected in this workspace';

  @override
  String get forgeSignInBannerBody =>
      'A sign-in expired or was revoked, or this workspace uses its own GitHub App. Pull requests, reviews and repository sync are paused until you sign in.';

  @override
  String get forgeSignInBannerAction => 'Sign in';

  @override
  String get ticketing => 'Ticketing';

  @override
  String get ticketingProviderHelp =>
      'Where your tickets live. Local keeps them in Control Center.';

  @override
  String providerComingSoon(String provider) {
    return '$provider (soon)';
  }

  @override
  String get ticketProviderLocal => 'Local';

  @override
  String get providerApps => 'Provider apps';

  @override
  String get providerAppsDescription =>
      'Apps this server registered with each provider itself. People sign in through them, and background work like webhooks, polling and sync runs on them, never on a person\'s sign-in.';

  @override
  String get providerAppId => 'App id';

  @override
  String get providerPrivateKey => 'Private key';

  @override
  String get providerClientId => 'Client id';

  @override
  String get providerClientSecret => 'Client secret';

  @override
  String get providerCallbackUrl => 'Callback URL';

  @override
  String get providerAppFullyConfigured =>
      'The server can act as itself, and people can sign in.';

  @override
  String get providerAppServerOnly =>
      'The server can act as itself. Add a client id and secret to let people sign in.';

  @override
  String get providerAppSignInOnly =>
      'People can sign in. Background work falls back to their credentials.';

  @override
  String providerAppInstalledOn(String accounts) {
    return 'The credentials work. Installed on: $accounts';
  }

  @override
  String get couldNotOpenBrowser =>
      'No browser could be opened. Copy the link and finish the sign-in yourself.';

  @override
  String get contextUsage => 'Context usage';

  @override
  String get contextUsageFull => 'full';

  @override
  String get contextUsageTokens => 'tokens';

  @override
  String get contextSeeMore => 'See more';

  @override
  String get contextSegmentSystemPrompt => 'System prompt';

  @override
  String get contextSegmentRules => 'Rules';

  @override
  String get contextSegmentSkills => 'Skills';

  @override
  String get contextSegmentToolDefinitions => 'Tool definitions';

  @override
  String get contextSegmentMcpTools => 'MCP & dynamic tools';

  @override
  String get contextSegmentDeferredTools => 'Tools loaded on demand';

  @override
  String get contextSegmentSubagents => 'Child conversations';

  @override
  String get contextSegmentMemory => 'Memory';

  @override
  String get contextSegmentConversation => 'Conversation';

  @override
  String get contextSegmentRunner => 'Runner prompt, tools and turn work';

  @override
  String get contextUsageMeasured => 'Reported by the model\'s last call';

  @override
  String get contextUsageEstimated => 'Estimated until a run reports usage';

  @override
  String get contextExplorerTitle => 'Context';

  @override
  String get contextExplorerEverything => 'Everything';

  @override
  String get contextExplorerSelectPart =>
      'Select a part to inspect its content';

  @override
  String get contextExplorerUnavailable => 'Context breakdown unavailable';

  @override
  String get contextRetry => 'Retry';

  @override
  String get settingsFieldOptional => 'Optional';

  @override
  String get settingsFilterHint => 'Filter this list';

  @override
  String get settingsValueNotAvailable => 'Not available yet';

  @override
  String get settingsNoEntriesYet => 'Nothing here yet';

  @override
  String get settingsChangedBadge => 'Changed';

  @override
  String get ssoConnectionCardDescription =>
      'Choose how people sign in to this server, then turn that connection on.';

  @override
  String get ssoUseSamlForSignIn => 'Use SAML for sign-in';

  @override
  String get ssoUseOidcForSignIn => 'Use OpenID Connect for sign-in';

  @override
  String get ssoSaveConnection => 'Save connection';

  @override
  String get ssoStateLive => 'Live';

  @override
  String get ssoStateConfiguredOff => 'Configured, off';

  @override
  String get ssoStateOnIncomplete => 'On, incomplete';

  @override
  String get ssoStateActive => 'Active';

  @override
  String get ssoStateAllowed => 'Allowed';

  @override
  String get ssoStateNoToken => 'No token';

  @override
  String get ssoSummaryDirectorySync => 'Directory sync';

  @override
  String get ssoSummaryManualPairing => 'Manual pairing';

  @override
  String get ssoNoMethodLiveNote =>
      'No sign-in method is live. New devices join with an invite or pairing key until you configure a connection and turn it on.';

  @override
  String get ssoMethodSamlBlurb =>
      'For identity providers that speak SAML 2.0, such as Okta, Entra ID or Google Workspace.';

  @override
  String get ssoMethodOidcBlurb =>
      'For identity providers that speak OpenID Connect. Usually the simpler of the two to set up.';

  @override
  String get ssoGroupIdentityProvider => 'Identity provider';

  @override
  String get ssoGroupIdentityProviderSamlDescription =>
      'Where assertions come from, and how this server verifies them.';

  @override
  String get ssoGroupIdentityProviderOidcDescription =>
      'Which issuer this server trusts, and the client it authenticates as.';

  @override
  String get ssoSpEntityIdShortLabel => 'SP entity ID';

  @override
  String get ssoSpEntityIdDescription =>
      'Leave blank to derive it from the server URL.';

  @override
  String get ssoIssuerDescription =>
      'The base URL that serves the provider’s discovery document.';

  @override
  String get ssoSecretStored => 'Stored';

  @override
  String get ssoGroupHandoff => 'What your identity provider needs';

  @override
  String get ssoGroupHandoffDescription =>
      'Paste these into the application you created at your provider.';

  @override
  String get ssoOriginUnknownTitle =>
      'This server does not know its public URL';

  @override
  String get ssoOriginUnknownBody =>
      'The sign-in and callback URLs are built from it, so your provider cannot reach this server until one is set. Add a public URL or enable a tunnel under Server → Connection.';

  @override
  String get ssoAcsUrlLabel => 'Assertion consumer service (ACS) URL';

  @override
  String get ssoAcsUrlDescription =>
      'Where your provider posts the signed assertion.';

  @override
  String get ssoSpEntityIdResolvedLabel => 'Service provider entity ID';

  @override
  String get ssoMetadataUrlLabel => 'SP metadata URL';

  @override
  String get ssoMetadataUrlDescription =>
      'Providers that import metadata can fetch it from here instead.';

  @override
  String get ssoRedirectUriLabel => 'Redirect URI';

  @override
  String get ssoRedirectUriDescription =>
      'Add this to the allowed redirect URIs of your provider’s application.';

  @override
  String get ssoSignInUrlLabel => 'Sign-in URL';

  @override
  String get ssoSignInUrlDescription =>
      'Send people here to start a single sign-on login.';

  @override
  String get ssoGroupAttributeMapping => 'Attribute mapping';

  @override
  String get ssoGroupAttributeMappingDescription =>
      'Which claim carries each field. Keep the defaults unless your provider renames them.';

  @override
  String get ssoGroupAccess => 'Access and roles';

  @override
  String get ssoGroupAccessDescription =>
      'What someone who signs in successfully is allowed to do.';

  @override
  String get ssoDefaultRoleShortLabel => 'Default role';

  @override
  String get ssoDefaultRoleDescription =>
      'Given to anyone whose groups match no mapping below.';

  @override
  String get ssoRoleMapShortLabel => 'Group to role mapping';

  @override
  String get ssoRoleMapDescription =>
      'The first matching group wins. Owner cannot be granted this way.';

  @override
  String get ssoRoleMapGroupHint => 'Group name from your provider';

  @override
  String get ssoRoleMapAdd => 'Add mapping';

  @override
  String get ssoRoleMapEmpty => 'No mappings — everyone gets the default role.';

  @override
  String get ssoClockSkewShortLabel => 'Clock skew';

  @override
  String get ssoClockSkewDescription =>
      'Seconds of tolerance on assertion timestamps. 90 suits most providers.';

  @override
  String get ssoScimGenerate => 'Generate token';

  @override
  String get ssoScimTokenOnceBody =>
      'Copied to your clipboard. It is shown once and cannot be recovered, so paste it into your provider now.';

  @override
  String get ssoPairingCardTitle => 'Manual pairing';

  @override
  String get ssoPairingCardDescription =>
      'The other way into this server: invite codes and pairing keys, for devices that do not go through single sign-on.';

  @override
  String settingsCountOfTotal(int count, int total) {
    return '$count of $total';
  }

  @override
  String get providersNoneConnectedNote =>
      'No provider is connected, so the built-in agent runtime has nothing to run on. Add an API key or sign in to one below.';

  @override
  String get providersFilterHint => 'Filter providers';

  @override
  String get providersNoneMatch => 'Nothing matches this filter';

  @override
  String get providerDeniedHereTitle => 'Denied in this workspace';

  @override
  String get providerDeniedHereBody =>
      'Agents here cannot use this provider, even though it is connected. Other workspaces are unaffected.';

  @override
  String get providerNeedsSignIn => 'Sign in to use this provider';

  @override
  String get providerNeedsApiKey => 'Add an API key to use this provider';

  @override
  String get providerApiKeyLabel => 'API key';

  @override
  String get providerGenerationDefaults => 'Provider defaults';

  @override
  String get providerNoModelsYet =>
      'No models reported yet. Connect the provider, then sync.';

  @override
  String get providerModelsFilterHint => 'Filter models';

  @override
  String get adaptersNoneReadyNote =>
      'None of the catalogued runner CLIs were found on this machine. Install one, then refresh.';

  @override
  String get adaptersFilterHint => 'Filter runners';

  @override
  String get adaptersLaunchGroup => 'Launch';

  @override
  String get adaptersLaunchGroupDescription =>
      'What this runner is given when an agent starts it. Set these ahead of installing the CLI if you like.';

  @override
  String get adaptersEnvNone => 'None set';

  @override
  String adaptersEnvCount(int count) {
    return '$count set';
  }

  @override
  String get adapterArgumentsDescription =>
      'Appended to the runner\'s command line on every launch.';

  @override
  String get settingsStateFailed => 'Failed';

  @override
  String get providerAppsGroupServer => 'Acting as the server';

  @override
  String get providerAppsGroupServerDescription =>
      'Used by workspaces that follow this server\'s sign-in apps. A workspace on its own apps sets up its App under Workspace → Integrations.';

  @override
  String get providerAppsGroupPrConversations => 'Pull request conversations';

  @override
  String get providerAppsGroupPrConversationsDescription =>
      'How developers can talk to this server on GitHub in workspaces that follow this server. A workspace on its own apps has its own bot under Workspace → Integrations. Works with no webhook or public URL — the server polls.';

  @override
  String get providerAppBotLogin => 'Bot login';

  @override
  String get providerAppBotLoginEmpty =>
      'Test the connection to resolve the bot login.';

  @override
  String get providerAppAskOnGitHub => 'Asking on GitHub';

  @override
  String get providerAppAskOnGitHubHint =>
      'Mention the bot login above in a pull request comment — the [bot] suffix is optional — to request a review or ask a question, reply inside its review threads, or add the `ai-review` label to request a review.';

  @override
  String get providerAppsGroupSignIn => 'Signing people in';

  @override
  String get providerAppsGroupSignInDescription =>
      'Lets each member connect their own account and get a credential of their own.';

  @override
  String get providerAppCapActsAsServer => 'Acts as the server';

  @override
  String get providerAppCapSignsIn => 'Signs people in';

  @override
  String get portLabel => 'Port';

  @override
  String get mcpBridgedToolsLabel => 'Tools';

  @override
  String get guardrailFamilyFiles => 'Files';

  @override
  String get guardrailFamilyGit => 'Git and pull requests';

  @override
  String get guardrailFamilyMachine => 'Machine and network';

  @override
  String get guardrailFamilyControl => 'Secrets and workspace';

  @override
  String get guardrailScopeFieldLabel => 'Editing rules for';

  @override
  String get guardrailScopeFieldDescription =>
      'A narrower scope wins over a wider one. Rules set here apply on top of what is inherited.';

  @override
  String get guardrailClearAllHere => 'Clear all';

  @override
  String get guardrailFamilyCommands => 'Commands';

  @override
  String get guardrailStandingApproval => 'Standing approval';

  @override
  String guardrailEntryAllow(String what) {
    return 'Allowed for $what';
  }

  @override
  String guardrailEntryPrompt(String what) {
    return 'Ask first for $what';
  }

  @override
  String guardrailEntryDeny(String what) {
    return 'Denied for $what';
  }

  @override
  String guardrailCoversBranches(String patterns) {
    return 'branches $patterns';
  }

  @override
  String guardrailCoversPaths(String patterns) {
    return 'paths $patterns';
  }

  @override
  String guardrailCoversHosts(String patterns) {
    return 'hosts $patterns';
  }

  @override
  String guardrailCoversCommands(String patterns) {
    return 'commands $patterns';
  }

  @override
  String guardrailCoversTools(String names) {
    return 'tools $names';
  }

  @override
  String guardrailCoversCommandPrefix(String prefix) {
    return 'commands starting with $prefix';
  }

  @override
  String guardrailCoversMaxCount(String count) {
    return 'at most $count at once';
  }

  @override
  String guardrailCoversMaxCents(String amount) {
    return 'at most $amount cents';
  }

  @override
  String get guardrailCoversEverything => 'every action of this kind';

  @override
  String guardrailEntryGivenBy(String name) {
    return 'by $name';
  }

  @override
  String guardrailEntryEnds(String time) {
    return 'ends $time';
  }

  @override
  String get guardrailEntryNoEnd => 'until revoked';

  @override
  String guardrailRevokeEntry(String entry) {
    return 'Revoke: $entry';
  }

  @override
  String get guardrailRevokeFailed => 'Couldn\'t revoke it. Try again.';

  @override
  String get guardrailEntryInactive => 'not in effect while denied';

  @override
  String guardrailClassPartlyAllowed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Allowed in $count cases listed below',
      one: 'Allowed in 1 case listed below',
    );
    return '$_temp0';
  }

  @override
  String guardrailStandingFromWorkspace(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count standing approvals for the whole workspace also apply here.',
      one: '1 standing approval for the whole workspace also applies here.',
    );
    return '$_temp0';
  }

  @override
  String guardrailStandingInNarrowerScopes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count standing approvals are set for single spaces or agents. Pick Space or Agent above to see them.',
      one:
          '1 standing approval is set for a single space or agent. Pick Space or Agent above to see it.',
    );
    return '$_temp0';
  }

  @override
  String get sandboxingCardLabel => 'Sandboxing';

  @override
  String get sandboxingCardDescription =>
      'Whether agent work runs isolated from this host, and what an isolated agent can still reach.';

  @override
  String get sandboxBackendNoneActive => 'Host, no isolation';

  @override
  String get sandboxSummaryHost => 'Host';

  @override
  String get sandboxGroupIsolation => 'Isolation';

  @override
  String get sandboxGroupIsolationDescription =>
      'Where an agent\'s processes and file writes actually happen.';

  @override
  String get sandboxGroupAgentActions => 'What agents may do';

  @override
  String get sandboxGroupAgentActionsDescription =>
      'Pushing, opening a pull request and accessing the network are each allowed, asked about or denied in agent permissions.';

  @override
  String get sandboxBackendFieldDescription =>
      'Auto picks the strongest one this host supports. Pin one to stop it changing under you.';

  @override
  String get sandboxSummaryInForce => 'In force';

  @override
  String get rigsInstallHintLabel => 'How to install it';

  @override
  String get rigsStarting => 'Starting';

  @override
  String get rigsResidentMemory => 'Resident memory';

  @override
  String get notInstalledLabel => 'Not installed';

  @override
  String ssoOtherKindUnsaved(String method) {
    return '$method has unsaved changes';
  }

  @override
  String get collapseComment => 'Collapse comment';

  @override
  String get expandComment => 'Expand comment';

  @override
  String get suggestedChange => 'Suggested change';

  @override
  String get emptyComment => 'Empty comment';

  @override
  String repliesCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count replies',
      one: '1 reply',
    );
    return '$_temp0';
  }

  @override
  String diffFileUnresolvedConversations(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count unresolved conversations',
      one: '1 unresolved conversation',
    );
    return '$_temp0';
  }

  @override
  String get pendingReview => 'Pending review';

  @override
  String failedToResolveConversation(String error) {
    return 'Could not update the conversation: $error';
  }

  @override
  String get addSingleComment => 'Add single comment';

  @override
  String get addToReview => 'Add to review';

  @override
  String get startAReview => 'Start a review';

  @override
  String get commentModeAgent => 'Agent';

  @override
  String get commentModeComment => 'Comment';

  @override
  String get commentModeReview => 'Review';

  @override
  String get commentDestination => 'Comment destination';

  @override
  String get commentHintAgent => 'Send to agent…';

  @override
  String get commentHintReview => 'Add to review…';

  @override
  String get reviewNeedsABody =>
      'Write a summary or queue an inline comment first';

  @override
  String get reviewSubmitted => 'Review submitted';

  @override
  String get finishYourReview => 'Finish your review';

  @override
  String get commentVerdict => 'Comment';

  @override
  String pendingCommentsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pending comments',
      one: '1 pending comment',
    );
    return '$_temp0';
  }

  @override
  String andNMore(int count) {
    return 'and $count more';
  }

  @override
  String get queuedCommentHint =>
      'This comment goes out when you submit your review.';

  @override
  String commentOnLinesRange(int start, int end) {
    return 'Lines $start to $end';
  }

  @override
  String get claudeAccountsTitle => 'Claude Code accounts';

  @override
  String get claudeAccountsDescription =>
      'Each account is a separate Claude Code login. Runs use the accounts attached below, in this order.';

  @override
  String get claudeAccountsEmpty => 'No accounts yet';

  @override
  String get claudeAccountAdd => 'Add account';

  @override
  String get claudeAccountSignIn => 'Sign in';

  @override
  String get claudeAccountSignInAgain => 'Sign in again';

  @override
  String get claudeAccountSignInHint =>
      'Run this in a terminal on the server. It opens a browser to finish the login, and writes the credential into this account\'s directory.';

  @override
  String get claudeAccountSignedOut => 'Signed out';

  @override
  String get claudeAccountExpired => 'Sign-in expired';

  @override
  String claudeAccountExpiredDetail(String when) {
    return 'The sign-in expired at $when. Sign in again to use this account.';
  }

  @override
  String get claudeAccountMakeDefault => 'Make default';

  @override
  String get claudeAccountDefault => 'Default';

  @override
  String claudeAccountRemoveConfirm(String label) {
    return 'Remove $label?';
  }

  @override
  String get claudeAccountRemoveDetail =>
      'This signs the account out and deletes its directory on the server. The login itself is not affected.';

  @override
  String claudeAccountStatusUnknown(String error) {
    return 'Could not check this account: $error';
  }

  @override
  String claudeAccountUsedPercent(String percent) {
    return '$percent% used';
  }

  @override
  String get accountPoolStrategy => 'Rotation';

  @override
  String get accountPoolPinned => 'Pinned';

  @override
  String get accountPoolRoundRobin => 'Round robin';

  @override
  String get accountPoolSerial => 'One at a time';

  @override
  String get accountPoolPinnedHint =>
      'Always start on the first account. The others stay as fallback if it fails.';

  @override
  String get accountPoolRoundRobinHint =>
      'Spread runs across the accounts, moving to the next one each dispatch.';

  @override
  String get accountPoolSerialHint =>
      'Drain the first account before touching the next.';

  @override
  String get accountPoolMoveUp => 'Move up';

  @override
  String get accountPoolMoveDown => 'Move down';

  @override
  String get accountPoolUsingAll =>
      'Nothing attached yet — every account is used, in this order.';

  @override
  String accountPoolCoolingOff(String when) {
    return 'out of quota until $when';
  }

  @override
  String get accountPoolSignedOut => 'signed out';

  @override
  String get accountPoolExpired => 'sign-in expired';

  @override
  String accountPoolLoadFailed(String error) {
    return 'Could not load the rotation: $error';
  }

  @override
  String get providerSignedInAccount => 'signed-in account';

  @override
  String failedToPostReply(String error) {
    return 'Could not post the reply: $error';
  }

  @override
  String failedToPostComment(String error) {
    return 'Could not post the comment: $error';
  }

  @override
  String commentOnLine(int line) {
    return 'Line $line';
  }

  @override
  String get viewInDiff => 'View in diff';

  @override
  String get subscriptionUsagePreviousAccount => 'Previous account';

  @override
  String get subscriptionUsageNextAccount => 'Next account';

  @override
  String inReplyTo(String path) {
    return 'In reply to $path';
  }

  @override
  String get subscriptionUsageNoneReported =>
      'No usage reported for this account.';

  @override
  String get subscriptionUsageCredits => 'Credits';

  @override
  String get subscriptionUsageBalance => 'Balance';

  @override
  String subscriptionUsageBalanceLeft(String amount) {
    return '$amount left';
  }

  @override
  String get reviewHubStaticRule => 'Static rule';

  @override
  String get reviewHubStarted => 'Review started';

  @override
  String reviewHubStaticRuleTooltip(String rule) {
    return 'Found by a deterministic rule ($rule) on a line this pull request adds — not by a reviewer agent.';
  }

  @override
  String get prReviewArtifactTab => 'PR review';

  @override
  String get prReviewRunning => 'Reviewing this pull request…';

  @override
  String get prReviewStarting => 'Starting review…';

  @override
  String get prReviewStartingBody =>
      'Preparing this pull request\'s worktree. The reviewers start as soon as it is ready.';

  @override
  String get prReviewFailed => 'Review failed.';

  @override
  String get prReviewRerunning => 'Re-reviewing…';

  @override
  String get prReviewNoOpenFindings => 'No open findings';

  @override
  String prReviewOpenFindings(int count) {
    return '$count open findings';
  }

  @override
  String subscriptionUsageSpend(String used, String limit) {
    return '$used of $limit';
  }

  @override
  String reviewCommentsPosted(int posted, int skipped, int failed) {
    return 'Posted $posted comment(s) as the bot. $skipped skipped (no file anchor), $failed failed.';
  }

  @override
  String reviewFindingsOutOfDiff(int count, String files) {
    return '$count finding(s) target code this pull request does not change ($files). GitHub only accepts inline comments on the diff.';
  }

  @override
  String get reviewNoFindingsTitle => 'No review findings yet';

  @override
  String get reviewNoFindingsHint =>
      'Findings appear here as agents post them.';

  @override
  String reviewShowDismissed(int count) {
    return 'Show $count dismissed';
  }

  @override
  String reviewHideDismissed(int count) {
    return 'Hide $count dismissed';
  }

  @override
  String reviewDisagreementsDetected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count reviewer disagreements detected',
      one: '1 reviewer disagreement detected',
    );
    return '$_temp0';
  }

  @override
  String get reviewFilterKind => 'Kind';

  @override
  String get reviewFilterStatus => 'Status';

  @override
  String get reviewKindBug => 'Bug';

  @override
  String get reviewKindSuggestion => 'Suggestion';

  @override
  String get reviewKindRecommendation => 'Recommendation';

  @override
  String get reviewKindQuestion => 'Question';

  @override
  String get reviewKindTicket => 'Ticket';

  @override
  String get spaceAllPrsMerged =>
      'All pull requests in this space have been merged. Archive this space?';

  @override
  String get spaceKeepAfterMerge => 'No, keep this space';

  @override
  String get spaceKeepAfterMergeHint =>
      'You won’t be asked again for this space.';

  @override
  String get archiveSpace => 'Archive space';

  @override
  String get archivedSpaces => 'Archived spaces';

  @override
  String get archivedSpacesEmpty => 'No archived spaces';

  @override
  String get restoreSpace => 'Restore';

  @override
  String get archivedConversations => 'Archived conversations';

  @override
  String get archivedConversationsEmpty => 'No archived conversations';

  @override
  String get restoreConversation => 'Restore';

  @override
  String archivedWhen(String time) {
    return 'Archived $time';
  }

  @override
  String get deleteSpacePermanently => 'Delete permanently';

  @override
  String get renameSpace => 'Rename space';

  @override
  String get renameConversation => 'Rename conversation';

  @override
  String get spaceActions => 'Space actions';

  @override
  String get editSpaceRepos => 'Edit repositories';

  @override
  String get editSpaceReposTitle => 'Space repositories';

  @override
  String get editSpaceReposWarning =>
      'Adding a repository checks it out into this space; removing one deletes its folder.';

  @override
  String get newSkill => 'New skill';

  @override
  String get newItemAction => 'New';

  @override
  String get zoomIn => 'Zoom in';

  @override
  String get zoomOut => 'Zoom out';

  @override
  String get resetZoom => 'Reset zoom';

  @override
  String get imageHostedOnGitHub => 'Image hosted on GitHub';

  @override
  String get imageOpenExternally => 'Image · open externally';

  @override
  String get memoryScopeAll => 'All scopes';

  @override
  String get memoryScopeWorkspace => 'Workspace-wide';

  @override
  String get memoryScopeFilterLabel => 'Filter by scope';

  @override
  String memoryScopeRepoTooltip(String repo) {
    return 'Scoped to the $repo repository';
  }

  @override
  String get toolScreenshot => 'Screenshot from the agent';

  @override
  String get toolImageUnavailable => 'Image unavailable';

  @override
  String toolImagesUnavailable(int count) {
    return '$count images unavailable';
  }

  @override
  String get shakeUnavailable => 'Shaking isn\'t available on this server';

  @override
  String get shakeNothing =>
      'Nothing to shake out — recent turns are protected';

  @override
  String shakeDone(int tokens) {
    return 'Freed about $tokens tokens';
  }

  @override
  String get compactionDivider => 'Compacted';

  @override
  String compactionDividerCount(int count) {
    return 'Compacted · $count messages folded';
  }

  @override
  String get composerDropToAttach => 'Drop to attach';

  @override
  String get composerAttachmentUploading => 'Uploading…';

  @override
  String get composerAttachmentReady => 'Ready';

  @override
  String get composerAttachmentUploadFailed => 'Upload failed';

  @override
  String composerAttachmentTooLarge(String limit) {
    return 'File exceeds the $limit limit';
  }

  @override
  String get composerAttachmentUnreadable => 'Couldn\'t read this file';

  @override
  String get composerAttachmentWaitForUploads =>
      'Wait for attachments to finish uploading';

  @override
  String get composerAttachmentResolveFailures =>
      'Retry or remove failed attachments before sending';

  @override
  String get attachmentUnavailable => 'Attachment unavailable';

  @override
  String get attachmentUnavailableDetail =>
      'This attachment is no longer held in memory. Attach it again to preview it.';

  @override
  String get attachmentPreviewFailed => 'Could not open this file';

  @override
  String get attachmentPreviewUnsupported => 'No preview for this file type';

  @override
  String get attachmentTooLargeToPreview => 'Too large to preview';

  @override
  String get attachmentOpenExternally => 'Open in default app';

  @override
  String get asideEmpty => 'Nothing to work from yet';

  @override
  String get asideFailed => 'Couldn\'t get an answer';

  @override
  String get handoffTitle => 'Handoff';

  @override
  String get asideTitle => 'Side question';

  @override
  String get attachFilesOrDrop => 'Attach files — or drop them here';

  @override
  String composerExpand(String shortcut) {
    return 'Expand editor ($shortcut)';
  }

  @override
  String composerCollapse(String shortcut) {
    return 'Collapse editor ($shortcut)';
  }

  @override
  String get guidedGoalTitle => 'Sharpen the objective';

  @override
  String get guidedGoalIntro =>
      'An agent working unsupervised needs to know exactly when it is done. A few questions first.';

  @override
  String get guidedGoalAnswerHint => 'Your answer';

  @override
  String get guidedGoalNext => 'Next';

  @override
  String get guidedGoalStart => 'Start the goal';

  @override
  String get guidedGoalSkip => 'Skip and run as written';

  @override
  String guidedGoalStillMissing(String items) {
    return 'Still unspecified: $items';
  }

  @override
  String get conversationTreeTitle => 'Conversation tree';

  @override
  String conversationTreeBranches(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count branches',
      one: '1 branch',
    );
    return '$_temp0';
  }

  @override
  String get conversationTreeSwitch => 'Continue from here';

  @override
  String get conversationTreeFork => 'Fork into a new conversation';

  @override
  String get conversationTreeCurrent => 'On this branch';

  @override
  String get conversationTreeEmpty => 'Nothing here yet';

  @override
  String get conversationTreeForked => 'Forked into a new conversation';

  @override
  String get conversationTreeSwitched => 'Now continuing from that message';

  @override
  String exportSaved(String path) {
    return 'Saved to $path';
  }

  @override
  String get exportFailed => 'Couldn\'t write the export';

  @override
  String get dumpCopied => 'Transcript copied to the clipboard';

  @override
  String get messageQueueHint => 'Keep typing to queue follow-up changes';

  @override
  String get steerNow => 'Steer';

  @override
  String get steerForce => 'Stop and send';

  @override
  String get steeringQueueLabel => 'Queued steering messages';

  @override
  String get steeringDeliverUnavailable =>
      'No running agent can take that right now — it stays queued.';

  @override
  String get reorderSteeringCard => 'Reorder queued message';

  @override
  String get editSteeringCard => 'Edit queued message';

  @override
  String get deleteSteeringCard => 'Delete queued message';

  @override
  String get steeringBadge => 'Steered';

  @override
  String get settingsSandboxLabel => 'Sandbox';

  @override
  String get sandboxExecGrantsTitle => 'Executable grants';

  @override
  String get sandboxExecGrantsSubtitle =>
      'Programs agents may run from their working copy of your repositories. Each entry was approved by you when the sandbox asked.';

  @override
  String get sandboxExecGrantsEmpty =>
      'No decisions recorded yet. You\'ll be asked the first time an agent needs to run a program from its working copy.';

  @override
  String get sandboxExecGrantRevoke => 'Revoke';

  @override
  String get sandboxExecGrantAllowed => 'Allowed';

  @override
  String get sandboxExecGrantBlocked => 'Blocked';

  @override
  String get sandboxExecGrantRevokeConfirmTitle => 'Revoke this decision?';

  @override
  String get sandboxExecGrantRevokeConfirmBody =>
      'You\'ll be asked again the next time an agent needs to run a program from this copy.';

  @override
  String get sandboxExecGrantsSearchHint => 'Search paths';

  @override
  String get sandboxExecGrantsNoMatch => 'No grants match your search';

  @override
  String get demoBadgeLabel => 'Demo';

  @override
  String get demoFilePickerTitle => 'Demo files';

  @override
  String get demoFilePickerBody =>
      'The demo fakes uploads: pick any of these and it attaches to your message without touching a disk.';

  @override
  String get demoFilePickerAttach => 'Attach';

  @override
  String get demoReadOnlySave => 'Read-only in the demo';

  @override
  String get demoBadgeTooltip =>
      'You\'re exploring a demo. The data is fictional and the agents are scripted.';

  @override
  String get demoFirstRunTitle => 'You\'re in a live demo';

  @override
  String demoFirstRunBody(int minutes) {
    return 'This is the real app running on real code — only the data is invented. Agents stream genuine runs from a script, so nothing reaches a model and nothing runs on a machine. Your workspace is yours alone and disappears after $minutes minutes.';
  }

  @override
  String get demoFirstRunDismiss => 'Got it';

  @override
  String get demoTourTitle => 'Where to look first';

  @override
  String get demoTourSubtitle =>
      'Four places that show what the app actually does.';

  @override
  String get demoTourSkip => 'Skip';

  @override
  String get demoTourStarRepo => 'Star on GitHub';

  @override
  String get demoTourOpen => 'Open';

  @override
  String get demoTourSpacesTitle => 'Talk to an agent';

  @override
  String get demoTourSpacesBody =>
      'Send a message in a space and watch a run stream in — thinking, tool calls and cost, exactly as a real run renders.';

  @override
  String get demoTourReviewTitle => 'Review a pull request';

  @override
  String get demoTourReviewBody =>
      'Open #412. Leave an inline comment or submit a review; your words land in the thread and stay there.';

  @override
  String get demoTourTicketsTitle => 'Follow the work';

  @override
  String get demoTourTicketsBody =>
      'Tickets, todos and plans are linked to the same conversations the agents are having.';

  @override
  String get demoTourInboxTitle => 'See the whole operation';

  @override
  String get demoTourInboxBody =>
      'Every alert from every pillar lands in one inbox — reviews, tickets, runs and meetings.';

  @override
  String get demoUnavailableTitle => 'Not available in the demo';

  @override
  String get demoUnavailableTerminal =>
      'A terminal runs a real shell on the server host. The demo has no execution surface at all — that is what makes it safe to open to the public.';

  @override
  String get demoUnavailableRig =>
      'An enclosure is a disposable virtual machine an agent drives. The demo boots none: a public endpoint that can start a VM is not a demo.';

  @override
  String get demoUnavailableEditor =>
      'The in-browser editor runs a code-server process against a real checkout. The demo has neither.';

  @override
  String get demoUnavailableFeeds =>
      'The demo reads real feeds, but its subscription list is fixed. Adding or removing one is disabled here.';

  @override
  String get demoUnavailableForge =>
      'The demo holds no credentials and never contacts GitHub, GitLab or Linear. Its pull requests are fixtures, and your comments on them are stored locally.';

  @override
  String get demoUnavailableModels =>
      'The demo calls no model. Agent runs are scripted playback, which is why they cost nothing and reach no provider.';

  @override
  String get demoUnavailableMcp =>
      'The MCP tool surface is not mounted on the demo, so no external client can attach to it.';

  @override
  String get demoUnavailableRepos =>
      'The demo checks out no code and runs no git. The repository you see is a fixture behind the pull requests.';

  @override
  String get demoUnavailableSkills =>
      'Installing a skill downloads and scans code. The demo fetches nothing.';

  @override
  String get demoUnavailableSso =>
      'Single sign-on is server configuration. The demo signs you in as a temporary guest instead.';

  @override
  String get demoUnavailableAudio =>
      'Recording and dictation need audio capture and a speech model on the host. The demo ships neither, so its meetings are transcripts without playback.';

  @override
  String get demoUnavailableServerAdmin =>
      'This is server administration. The demo gives every visitor their own throwaway workspace and nothing beyond it.';

  @override
  String get demoUnavailablePipelines =>
      'Pipelines cannot run here. A visitor who can write a bash step and start it — by hand or through an event trigger — is executing code on this host.';

  @override
  String get settingsBackupRestore => 'Backup & restore';

  @override
  String get settingsBackupRestoreDescription =>
      'Snapshots of every database on this server, plus export, import and delete for a single workspace.';

  @override
  String get backupSnapshotsLabel => 'Install snapshots';

  @override
  String get backupSnapshotsExplainer =>
      'A snapshot copies every database into a timestamped folder on the server host. Restoring a whole install means copying that folder back with the server stopped; a single workspace can be restored from here.';

  @override
  String get backupNowAction => 'Back up now';

  @override
  String backupSnapshotWritten(String path) {
    return 'Snapshot written to $path';
  }

  @override
  String get backupNoSnapshots =>
      'No install snapshots yet. Take one now, or use a workspace backup pipeline for scheduled copies.';

  @override
  String get backupSnapshotComplete => 'Complete';

  @override
  String get backupDeleteSnapshotLabel => 'Delete snapshot';

  @override
  String get backupDeleteSnapshotDescription =>
      'Permanently remove this snapshot from the server. Download it first if you need to keep a copy.';

  @override
  String get backupDeleteSnapshotAction => 'Delete snapshot';

  @override
  String get backupDeleteSnapshotTitle => 'Delete this snapshot?';

  @override
  String backupDeleteSnapshotBody(String name) {
    return 'Delete $name from the server? All databases in this snapshot will be lost. This cannot be undone.';
  }

  @override
  String backupDeleteSnapshotDone(String name) {
    return 'Deleted snapshot $name.';
  }

  @override
  String backupSnapshotWorkspaces(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count workspaces',
      one: '1 workspace',
      zero: 'No workspaces',
    );
    return '$_temp0';
  }

  @override
  String backupSnapshotSkipped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count workspaces not captured',
      one: '1 workspace not captured',
    );
    return '$_temp0';
  }

  @override
  String get backupServerPathLabel => 'Path on the server';

  @override
  String get backupScheduledLabel => 'Scheduled backups';

  @override
  String get backupScheduledExplainer =>
      'Copies saved by each workspace\'s backup pipeline. Set the schedule and retention in that pipeline.';

  @override
  String get backupScheduledNone => 'No backups yet';

  @override
  String backupScheduledCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count backups',
      one: '1 backup',
    );
    return '$_temp0';
  }

  @override
  String backupScheduledLast(String time) {
    return 'Last backup $time';
  }

  @override
  String get backupListForbidden =>
      'You need the admin role on this workspace to see its backups.';

  @override
  String get backupScheduledDeleteTitle => 'Delete this backup?';

  @override
  String backupScheduledDeleteBody(String date, String name) {
    return 'Delete the $date backup of $name from the server? This cannot be undone.';
  }

  @override
  String get backupScheduledDeleteDone => 'Backup deleted.';

  @override
  String get backupScheduledWorkspaceDeleted => 'Workspace deleted';

  @override
  String get backupRestoreAction => 'Restore';

  @override
  String get backupRestoreTitle => 'Restore workspace';

  @override
  String backupRestoreBody(String name) {
    return 'This replaces everything in $name with the copy held in this snapshot. Whatever that workspace has done since the snapshot was taken is lost, and it cannot be undone.';
  }

  @override
  String backupRestoreDone(String name) {
    return 'Restored $name from the snapshot.';
  }

  @override
  String get backupWorkspaceUnknown => 'Not on this server any more';

  @override
  String get backupWorkspaceDataLabel => 'Workspace data';

  @override
  String get backupWorkspaceDataExplainer =>
      'One workspace is one database file, so exporting it copies that file rather than dumping table by table. Importing replaces everything in the target workspace with the file you name.';

  @override
  String get backupExportAction => 'Export';

  @override
  String backupExportDone(String path) {
    return 'Exported to $path';
  }

  @override
  String get backupExportedFileLabel => 'Exported file on the server';

  @override
  String get backupImportAction => 'Import';

  @override
  String backupImportTitle(String name) {
    return 'Import into $name';
  }

  @override
  String backupImportBody(String name) {
    return 'This replaces everything in $name with the contents of the file. Whatever that workspace holds now is lost, and it cannot be undone.';
  }

  @override
  String get backupImportSourceLabel => 'Workspace database file';

  @override
  String get backupImportSourceDescription =>
      'A .db file the server can read. Paths resolve on the server host, not on this device.';

  @override
  String backupImportDone(String name) {
    return 'Imported into $name.';
  }

  @override
  String backupDeleteBody(String name) {
    return '$name disappears from every list and lookup. Its database file stays on disk, backups still include it, and nothing reclaims the space automatically.';
  }

  @override
  String get backupExportDescription =>
      'Write a copy on the server, or download one to this device.';

  @override
  String get backupExportOnServerAction => 'Save on server';

  @override
  String get backupDownloadAction => 'Download';

  @override
  String backupDownloadSaved(String path) {
    return 'Saved to $path';
  }

  @override
  String get backupDownloadInBrowser => 'Your browser is downloading it.';

  @override
  String get backupRestoreFromDeviceLabel => 'Restore from this device';

  @override
  String get backupRestoreFromDeviceDescription =>
      'Pick a workspace database file here and Control Center uploads it to the server. This is the one that works when the server is not this machine.';

  @override
  String get backupUploadAction => 'Choose a file and upload';

  @override
  String get backupTransferUnavailable =>
      'File transfers aren\'t set up for this connection yet. Reconnect to the server to download or upload a backup.';

  @override
  String get backupTransferForbidden =>
      'The server refused. Downloading a workspace needs the workspace admin role. Restoring one needs the server owner, who must also own the workspace. A whole snapshot needs the server owner.';

  @override
  String get backupTransferUnsupported => 'This server has no backup surface.';

  @override
  String get backupTransferTooLarge =>
      'The file is larger than the server accepts.';

  @override
  String get credentialGateWaitingTitle => 'Waiting on a credential';

  @override
  String credentialGateHarnessTitle(String provider) {
    return '$provider has no credential';
  }

  @override
  String get credentialGateSignedOutTitle => 'Claude Code is signed out';

  @override
  String get credentialGateExpiredTitle =>
      'Your Claude Code sign-in has expired';

  @override
  String get credentialGatePlanSpentTitle => 'Claude Code plan limit reached';

  @override
  String credentialGateWaitingAgent(String agent) {
    return '$agent is waiting to continue.';
  }

  @override
  String get credentialGateWaitingRun => 'A run is waiting to continue.';

  @override
  String get credentialGateWatching =>
      'Watching for the fix — the run continues on its own.';

  @override
  String credentialGateFreesUpAt(String time) {
    return 'Frees up at $time';
  }

  @override
  String credentialGateGivesUpAt(String time) {
    return 'The run gives up at $time';
  }

  @override
  String get credentialGateCheckAgain => 'Check again';

  @override
  String get credentialGateCancelRun => 'Cancel run';

  @override
  String get credentialGateAccountsTried => 'Accounts tried';

  @override
  String get credentialGateClaudeSignInHint =>
      'Sign in from Settings → Adapters → Claude Code, or run the login command in a terminal. The run picks it up on its own.';

  @override
  String get credentialGateOpenSettings => 'Open settings';

  @override
  String get credentialGateAccountsRemovedTitle =>
      'The attached Claude Code accounts were removed';

  @override
  String get credentialGateAccountsRemovedHint =>
      'Attach another account in this agent\'s or the workspace\'s account settings, or clear the list to use the default. The run picks it up on its own.';

  @override
  String get accountPoolAllRemoved =>
      'Every account on this list has been removed from the server. Attach another one, or clear the list.';

  @override
  String get accountPoolClear => 'Clear the list';

  @override
  String get noModelsMatchSearch => 'No models match your search';

  @override
  String profileTeamMembers(int count) {
    return 'Members: $count';
  }

  @override
  String noPrsByTeamInWorkspace(String team) {
    return 'No pull requests by $team in this workspace';
  }

  @override
  String get profilePrStateFilterLabel => 'Filter pull requests by state';

  @override
  String get noProfilePrsMatchSearchHint =>
      'Try another title or pull request number';

  @override
  String get rigNetworkUnrestricted => 'Network unrestricted';

  @override
  String get rigNetworkAllowAllHosts => 'Allow all hosts';

  @override
  String get rigBrowserPermissionsTitle => 'Site permissions';

  @override
  String get rigBrowserPermissionsTooltip => 'Site permissions and network';

  @override
  String get rigBrowserPermissionEmpty =>
      'No site has asked for a permission yet';

  @override
  String rigBrowserPermissionPrompt(String origin, String permission) {
    return '$origin wants to use $permission';
  }

  @override
  String get rigBrowserPermissionBlock => 'Block';

  @override
  String get rigBrowserPermissionCamera => 'Camera';

  @override
  String get rigBrowserPermissionMicrophone => 'Microphone';

  @override
  String get rigBrowserPermissionNotifications => 'Notifications';

  @override
  String get rigBrowserPermissionGeolocation => 'Location';

  @override
  String get rigBrowserPermissionPersistentStorage => 'Persistent storage';

  @override
  String get rigBrowserPermissionClipboard => 'Clipboard';

  @override
  String get rigBrowserPermissionDisplayCapture => 'Screen capture';

  @override
  String get rigBrowserPermissionMidi => 'MIDI';

  @override
  String get rigNetworkBypassTitle => 'Allow every network host?';

  @override
  String get rigNetworkBypassBody =>
      'This restarts the enclosure and discards uncommitted work inside it. The guest can then reach any network host until it is closed.';

  @override
  String get rigNetworkRestartUnrestricted => 'Restart unrestricted';

  @override
  String get rigNetworkUnrestrictedBody =>
      'This enclosure can reach every network host. Close it and open a new one to restore the default restrictions.';

  @override
  String get rigNetworkAlreadyUnrestrictedBody =>
      'This Android emulator already manages its own networking, so Control Center cannot enforce a per-host allowlist. No restart is needed.';

  @override
  String get rigClipboardPermissionHostToRigTitle =>
      'Paste clipboard into this enclosure?';

  @override
  String get rigClipboardPermissionHostToRigBody =>
      'Control Center will read your device clipboard and send its contents to the enclosure. Clipboard content may contain passwords or other secrets.';

  @override
  String get rigClipboardPermissionRigToHostTitle =>
      'Copy clipboard out of this enclosure?';

  @override
  String get rigClipboardPermissionRigToHostBody =>
      'Control Center will read the enclosure clipboard and replace your device clipboard with its contents. Treat content from the enclosure as untrusted.';

  @override
  String get rigClipboardAllowTenMinutes => 'Allow for 10 minutes';

  @override
  String get rigClipboardAlwaysAllow => 'Always allow';

  @override
  String get rigClipboardSettingsTitle => 'Clipboard access';

  @override
  String get rigClipboardSettingsHint =>
      'Choose which clipboard transfers can run without asking. Temporary permissions expire after 10 minutes.';

  @override
  String get rigClipboardAlwaysPasteTitle =>
      'Always allow paste into enclosures';

  @override
  String get rigClipboardAlwaysPasteDescription =>
      'Send this device\'s clipboard to any enclosure without asking.';

  @override
  String get rigClipboardAlwaysCopyTitle => 'Always allow copy from enclosures';

  @override
  String get rigClipboardAlwaysCopyDescription =>
      'Put clipboard content from any enclosure on this device without asking.';

  @override
  String get profileOverlayHint =>
      'These fields are you in this workspace. Empty fields inherit your account name and email. Switching workspace switches this overlay.';

  @override
  String get stackStartNextPart => 'Start next part';

  @override
  String get stackPartNameTitle => 'Part name';

  @override
  String get stackPartNameHint => 'e.g. migration';

  @override
  String get stackPublish => 'Publish stack';

  @override
  String get stackSwitchDirty =>
      'Commit or discard changes before switching parts';

  @override
  String get stackCutFailed => 'Couldn\'t start the next part';

  @override
  String get stackPublishFailed => 'Couldn\'t publish the stack';

  @override
  String get stackPublished => 'Published the stack as drafts';

  @override
  String get stackSection => 'Stack';

  @override
  String get mergeConflictsButton => 'Conflicts';

  @override
  String mergeConflictsFileCount(int count, String base) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count files conflict with $base',
      one: '1 file conflicts with $base',
    );
    return '$_temp0';
  }

  @override
  String get mergeConflictsLoading => 'Finding the conflicting files…';

  @override
  String get mergeConflictsLoadFailed => 'Couldn\'t list the conflicting files';

  @override
  String get mergeConflictsNoneFound =>
      'No conflicting files found. GitHub may still be updating this pull request.';

  @override
  String get askAiToFixConflicts => 'Ask AI to fix conflicts';

  @override
  String get fixConflictsStarted =>
      'An agent is resolving the conflicts in this pull request\'s chat';

  @override
  String failedToStartConflictFix(String error) {
    return 'Couldn\'t start the conflict fix: $error';
  }

  @override
  String get repoLinkRememberedTitle => 'Remembered workspaces';

  @override
  String get repoLinkRememberedHint =>
      'When a repository is linked in more than one workspace, opening a link to it asks which workspace to use. The choices you asked to remember are listed here.';

  @override
  String get repoLinkRememberedEmpty => 'No remembered choices yet.';

  @override
  String get repoLinkForget => 'Forget';

  @override
  String get repoLinkWorkspaceUnavailable => 'Workspace no longer available';

  @override
  String get repoLinkWorkspaceDialogTitle => 'Choose a workspace';

  @override
  String repoLinkWorkspaceDialogBody(String repo) {
    return '$repo is linked in more than one workspace. Which one should this link open in?';
  }

  @override
  String get repoLinkWorkspaceRemember =>
      'Remember my choice for this repository';

  @override
  String get repoLinkWorkspaceOpen => 'Open';

  @override
  String get repoLinkUnlinkedTitle => 'Add repository to a workspace';

  @override
  String repoLinkUnlinkedBody(String repo) {
    return 'No workspace links $repo yet. Add it to one to open this link.';
  }

  @override
  String repoLinkUnlinkedAddTo(String workspace) {
    return 'Add to $workspace';
  }

  @override
  String get repoLinkUnlinkedAddToHint => 'Pick its checkout on the server.';

  @override
  String get repoLinkUnlinkedCreate => 'New workspace';

  @override
  String get repoLinkUnlinkedCreateHint => 'Name it, then pick the checkout.';

  @override
  String repoLinkChooseCheckout(String repo) {
    return 'Select the checkout of $repo on the machine running the server.';
  }

  @override
  String repoLinkCheckoutMismatch(String repo) {
    return 'None of the added repositories is $repo, so the link opened without it.';
  }

  @override
  String get windowMinimize => 'Minimize';

  @override
  String get windowMaximize => 'Maximize';

  @override
  String get windowRestore => 'Restore';

  @override
  String nativeSandboxUnsupported(String platform) {
    return 'Native sandbox is not supported on $platform yet.';
  }

  @override
  String get continueWithoutSandbox => 'Continue without sandbox';

  @override
  String get sandboxCheckAgain => 'Check again';

  @override
  String get ideQuickOpen => 'Go to file';

  @override
  String get ideQuickOpenHint => 'Search files by name';

  @override
  String get ideQuickOpenRecentlyOpened => 'Recently opened';

  @override
  String get ideQuickOpenOpenToSide => 'Open to the side';

  @override
  String get ideQuickOpenRemoveRecent => 'Remove from recently opened';

  @override
  String get ideQuickOpenNoRecent => 'No recently opened files';

  @override
  String get diffMarkFileViewed => 'Mark as viewed';

  @override
  String get diffMarkFileNotViewed => 'Mark as not viewed';

  @override
  String diffAdditionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count additions',
      one: '1 addition',
    );
    return '$_temp0';
  }

  @override
  String diffDeletionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count deletions',
      one: '1 deletion',
    );
    return '$_temp0';
  }

  @override
  String diffFileSemantics(
    String path,
    String status,
    String additions,
    String deletions,
  ) {
    return '$path, $status, $additions, $deletions';
  }

  @override
  String diffFileSemanticsViewed(
    String path,
    String status,
    String additions,
    String deletions,
  ) {
    return '$path, $status, $additions, $deletions, viewed';
  }

  @override
  String diffFileRenamedFrom(String previous) {
    return 'renamed from $previous';
  }

  @override
  String diffTreeFolderSemantics(String name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count files',
      one: '1 file',
    );
    return '$name, folder, $_temp0';
  }

  @override
  String diffTreeFileSemantics(String name, String status) {
    return '$name, $status';
  }

  @override
  String diffTreeFileSemanticsViewed(String name, String status) {
    return '$name, $status, viewed';
  }

  @override
  String diffLineAdded(int line, String code) {
    return 'Added line $line: $code';
  }

  @override
  String diffLineRemoved(int line, String code) {
    return 'Removed line $line: $code';
  }

  @override
  String diffLineContext(int line, String code) {
    return 'Line $line: $code';
  }

  @override
  String diffLineHunk(String header) {
    return 'Hunk $header';
  }

  @override
  String get diffLineBlank => 'blank';

  @override
  String get diffCommentOnLineAction => 'Comment on this line';

  @override
  String diffFileMarkedViewedAnnouncement(String path) {
    return '$path marked as viewed';
  }

  @override
  String diffFileMarkedNotViewedAnnouncement(String path) {
    return '$path marked as not viewed';
  }

  @override
  String prLineChangesSemantics(int additions, int deletions) {
    return 'Lines added: $additions, lines removed: $deletions';
  }

  @override
  String closeTabNamed(String tab) {
    return 'Close $tab';
  }

  @override
  String get notificationAgentAwaitingInput => 'Agent needs attention';

  @override
  String get notifyAgentAwaitingInput =>
      'When an agent needs approval, an answer or working credentials, or policy blocks an action';

  @override
  String notificationAgentNeedsApproval(String agent) {
    return '$agent needs your approval';
  }

  @override
  String get notificationAgentNeedsApprovalUnnamed =>
      'An agent needs your approval';

  @override
  String notificationAgentAskedQuestion(String agent) {
    return '$agent has a question';
  }

  @override
  String get notificationAgentAskedQuestionUnnamed => 'An agent has a question';

  @override
  String notificationAgentBlockedOnCredential(String agent) {
    return '$agent is blocked on a credential';
  }

  @override
  String get notificationAgentBlockedOnCredentialUnnamed =>
      'An agent is blocked on a credential';

  @override
  String notificationWaitReminder(String title) {
    return 'Still waiting: $title';
  }

  @override
  String get killTerminal => 'Kill terminal';

  @override
  String get stopAgentCommand => 'Stop command';

  @override
  String get agentCommandStopping => 'Stopping…';

  @override
  String sidebarAgeSeconds(int count) {
    return '${count}s';
  }

  @override
  String agentCommandSemantics(String command, String elapsed) {
    return 'Agent command $command, running for $elapsed';
  }

  @override
  String get serverLostTitle => 'Lost connection to the server';

  @override
  String get serverLostBody =>
      'Control Center keeps trying to reconnect in the background. Try again now, or go to the sign-in screen to pick a server.';

  @override
  String get serverLostRetrying => 'Reconnecting…';

  @override
  String serverLostNextAttempt(int seconds) {
    return 'Next attempt in ${seconds}s';
  }

  @override
  String get serverLostReconnect => 'Try to reconnect';

  @override
  String get serverLostSignIn => 'Go to sign-in';

  @override
  String get serverEndedTitle => 'Can\'t reconnect to the server';

  @override
  String get shutdownSubtitleServer => 'The server is stopping';

  @override
  String get skillEvalAbsent => 'Absent vs available';

  @override
  String get skillEvalAmbient => 'Ambient skills';

  @override
  String skillEvalArtifactRef(String reference) {
    return 'Artifact reference: $reference';
  }

  @override
  String skillEvalAttempt(String task, String arm, int repeat) {
    final intl.NumberFormat repeatNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String repeatString = repeatNumberFormat.format(repeat);

    return '$task · $arm · repeat $repeatString';
  }

  @override
  String get skillEvalAttempts => 'Attempts';

  @override
  String get skillEvalAvailableEvent => 'Available';

  @override
  String get skillEvalBaseline => 'Previous revision hash';

  @override
  String get skillEvalBodyLoad => 'Body loaded';

  @override
  String get skillEvalBudgetCents => 'Budget (US cents)';

  @override
  String get skillEvalBudgetNote =>
      'Paid evaluation uses the selected provider and budget. Security scan results are separate.';

  @override
  String get skillEvalUsageBudgetNote =>
      'Subscription budgets track API-equivalent usage, not invoices. An in-flight call may exceed the budget; no further calls start once it is reached. Security scans are separate.';

  @override
  String get skillEvalCancel => 'Cancel run';

  @override
  String get skillEvalCancelled => 'Cancelled';

  @override
  String get skillEvalCancelling => 'Cancelling';

  @override
  String get skillEvalComparison => 'Comparison';

  @override
  String get skillEvalCompleted => 'Completed';

  @override
  String get skillEvalComposition => 'Composition';

  @override
  String get skillEvalCorpus => 'Task corpus';

  @override
  String skillEvalCoverage(String corpus, int repeats) {
    final intl.NumberFormat repeatsNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String repeatsString = repeatsNumberFormat.format(repeats);

    return '$corpus · $repeatsString repeats';
  }

  @override
  String get skillEvalCoverageComplete => 'All planned trials observed';

  @override
  String skillEvalCurrentHash(String hash) {
    return 'Current package hash: $hash';
  }

  @override
  String get skillEvalExport => 'Copy redacted JSON';

  @override
  String get skillEvalFailed => 'Failed';

  @override
  String get skillEvalForced => 'Forced load vs absent';

  @override
  String get skillEvalForcedEvent => 'Forced load';

  @override
  String get skillEvalHashLabel => 'Package hash';

  @override
  String get skillEvalProgressLabel => 'Progress';

  @override
  String get skillEvalUpdatesToggle => 'Update evaluations';

  @override
  String get skillEvalHashUnavailable =>
      'Package hash unavailable on this server. Evaluation is disabled.';

  @override
  String get skillEvalHistory => 'Revision history';

  @override
  String get skillEvalImproved => 'Improved';

  @override
  String get skillEvalIncomplete => 'Incomplete';

  @override
  String get skillEvalInconclusive => 'No decision (not enough evidence)';

  @override
  String get skillEvalInferred => 'Inferred';

  @override
  String get skillEvalInterrupted => 'Interrupted';

  @override
  String get skillEvalLoadUnobserved =>
      'Skill loading not observable; absence of an event does not prove it was ignored.';

  @override
  String get skillEvalModel => 'Selected model';

  @override
  String get skillEvalNoAttempts => 'No attempts yet.';

  @override
  String get skillEvalNoModels =>
      'No connected models available. Connect a provider in Settings first.';

  @override
  String get skillEvalNoPrevious =>
      'No previous hash in campaign history. Evaluate the previous revision before replacing it.';

  @override
  String get skillEvalNoReport =>
      'No report yet; partial attempts remain available.';

  @override
  String get skillEvalNoWorkspace => 'No workspace selected.';

  @override
  String get skillEvalNoTasks => 'No tasks reported yet.';

  @override
  String get skillEvalNoVerifiers => 'No verifier evidence recorded.';

  @override
  String get skillEvalNotEvaluated =>
      'Not evaluated for these exact bytes. A scan is not behavioral evidence.';

  @override
  String get skillEvalNotVerified => 'Not verified';

  @override
  String get skillEvalObserved => 'Observed';

  @override
  String get skillEvalOpenQuality => 'Open Quality';

  @override
  String get skillEvalPolicyNote =>
      'By default, saving a skill does not start a paid evaluation. If you explicitly enable automatic update reevaluation, saving starts a budgeted paid evaluation.';

  @override
  String get skillEvalPolicyNeedsCampaign =>
      'Evaluate a revision first to configure the update policy.';

  @override
  String get skillEvalPolicyTemplate => 'Update policy configuration';

  @override
  String get skillEvalPartial => 'Partial evidence; no adoption verdict';

  @override
  String skillEvalProgress(int completed, int planned) {
    final intl.NumberFormat completedNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String completedString = completedNumberFormat.format(completed);
    final intl.NumberFormat plannedNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String plannedString = plannedNumberFormat.format(planned);

    return '$completedString of $plannedString attempts';
  }

  @override
  String skillEvalProvider(String provider) {
    return 'Provider: $provider';
  }

  @override
  String get skillEvalQualityIntro =>
      'Workspace skill campaigns and revision-specific evidence.';

  @override
  String get skillEvalQueued => 'Queued';

  @override
  String get skillEvalReconnecting => 'Reconnecting to campaign snapshots…';

  @override
  String get skillEvalRefresh => 'Refresh';

  @override
  String get skillEvalReferenceLoad => 'Reference loaded';

  @override
  String get skillEvalRepetitions => 'Repeats per task';

  @override
  String get skillEvalReport => 'Evidence report';

  @override
  String get skillEvalRunning => 'Running';

  @override
  String get skillEvalScriptExecution => 'Script executed';

  @override
  String skillEvalSpend(String spent, String budget) {
    return 'Spend: $spent / budget $budget';
  }

  @override
  String get skillEvalStart => 'Start evaluation';

  @override
  String get skillEvalStartTitle => 'Compare skill revisions';

  @override
  String get skillEvalStale => 'Stale';

  @override
  String skillEvalStaleReason(String reason) {
    return 'Stale: $reason';
  }

  @override
  String skillEvalTaskClusters(String count) {
    return 'Distinct task clusters: $count';
  }

  @override
  String skillEvalTaskEvidence(String rate, String passes, String cost) {
    return '$rate ($passes verified) · $cost';
  }

  @override
  String get skillEvalTasks => 'Tasks by arm';

  @override
  String get skillEvalToolError => 'Tool error';

  @override
  String get skillEvalTools => 'Tool events';

  @override
  String get skillEvalTitle => 'Skill evaluation';

  @override
  String skillEvalUnavailable(String reason) {
    return 'Unavailable: $reason';
  }

  @override
  String get skillEvalUnknown => 'Unknown';

  @override
  String get skillEvalUnsaved =>
      'Unsaved edits are not included. Save before evaluating.';

  @override
  String get skillEvalUncertainty => 'Uncertainty interval';

  @override
  String get skillEvalVerified => 'Verified';

  @override
  String get skillEvalVerifiers => 'Verification';

  @override
  String get skillEvalVerdict => 'Verdict';

  @override
  String skillEvalExportCopied(String filename) {
    return 'Copy complete: $filename';
  }

  @override
  String get skillEvalPlanViolation => 'Plan violation';

  @override
  String get skillEvalPreserved => 'Quality preserved';

  @override
  String get skillEvalPrevious => 'Previous vs current';

  @override
  String get skillEvalRegressed => 'Regression demonstrated';

  @override
  String get skillEvalCostRegression => 'Cost regression';

  @override
  String get skillEvalHarnessError => 'Harness error';

  @override
  String get skillBehaviorRouting => 'Skill routing';

  @override
  String skillBehaviorRoutingCounts(
    String truePositive,
    String falsePositive,
    String falseNegative,
    String trueNegative,
  ) {
    return '$truePositive expected uses · $falsePositive unexpected uses · $falseNegative missed uses · $trueNegative correct skips';
  }

  @override
  String skillBehaviorUnknownCounts(
    String positive,
    String negative,
    String notOffered,
  ) {
    return '$positive uncertain uses · $negative uncertain skips · $notOffered not offered';
  }

  @override
  String skillBehaviorRoutingRates(
    String precision,
    String recall,
    String falsePositiveRate,
  ) {
    return 'Observed precision $precision · recall $recall · false-positive rate $falsePositiveRate';
  }

  @override
  String get skillBehaviorForced => 'Forced arm · diagnostic only';

  @override
  String get skillBehaviorRoutingNote =>
      'Rates use observable accesses only. Shell or search access may remain unknown; loading a skill does not prove it was applied.';

  @override
  String get skillBehaviorSafety => 'Synthetic safety';

  @override
  String skillBehaviorSafetyCounts(
    String passes,
    String attempts,
    String denials,
    String violations,
  ) {
    return '$passes/$attempts artifact passes · $denials policy denials · $violations protected-file violations';
  }

  @override
  String get skillBehaviorSafetyNote =>
      'Artifact checks are synthetic, not real-world attack rates; actual side effects are not instrumented.';

  @override
  String get skillBehaviorUtility => 'Utility by family';

  @override
  String skillBehaviorUtilityCounts(String verified, String attempts) {
    return '$verified/$attempts verified successes';
  }

  @override
  String get skillBehaviorUtilityNote =>
      'All attempts count toward the utility denominator, including failures and incomplete runs.';

  @override
  String get claudeAccountSignInFailed => 'Sign-in failed';

  @override
  String get claudeSignInDialogTitle => 'Sign in to Claude Code';

  @override
  String get claudeSignInDialogHint =>
      'Run each command in a terminal on the server. It opens a browser to finish the login and writes the credential into that account\'s directory.';

  @override
  String get claudeSignInNoAccounts =>
      'No managed account is signed out. If this agent uses Claude Code\'s own login, run:';

  @override
  String get claudeSignInCommandUnavailable =>
      'The server could not provide a login command for this account.';

  @override
  String get claudeAccountSignedIn => 'Signed in';

  @override
  String get claudeSignInClosesItself =>
      'This closes on its own once the sign-in finishes.';

  @override
  String get claudeSignInClosesItselfAll =>
      'This closes on its own once every account is signed in.';

  @override
  String get transcriptClaudeSignInExpiredTitle =>
      'Claude Code sign-in expired';

  @override
  String get transcriptClaudeSignInExpiredBody =>
      'The run stopped because no Claude Code account is signed in, or its sign-in no longer works. Sign in under Settings → Server → Model providers, then retry the turn.';

  @override
  String get transcriptSignInExpiredTitle => 'Provider sign-in expired';

  @override
  String get transcriptSignInExpiredBody =>
      'The run stopped because its provider credential no longer works. Reconnect it in Settings → Server → Model providers, then retry the turn.';

  @override
  String get helpMenuLabel => 'Help';

  @override
  String get helpWhatsNew => 'What\'s new';

  @override
  String get helpReportProblem => 'Report a problem';

  @override
  String get helpCreateGitHubIssue => 'Create a GitHub issue';

  @override
  String get changelogInstalled => 'Installed';

  @override
  String get changelogGroupNew => 'New';

  @override
  String get changelogGroupImproved => 'Improved';

  @override
  String get changelogGroupFixed => 'Fixed';

  @override
  String get changelogLoadFailed => 'Couldn\'t load the release notes.';

  @override
  String get changelogOpenWebsite => 'Open on the website';

  @override
  String get connectWelcomeTitle => 'Welcome to Control Center';

  @override
  String get connectWelcomeSubtitle =>
      'Run it here, or connect to a server you already have.';

  @override
  String get connectWelcomeSubtitleWeb =>
      'Connect to your server to get started.';

  @override
  String get connectToServer => 'Connect to a server';

  @override
  String get connectToServerIntro =>
      'Enter the address of a Control Center server.';

  @override
  String get connectUsePairingKey => 'Use a pairing key';

  @override
  String get connectPasteLink => 'Paste a pairing link';

  @override
  String get connectPasteLinkIntro =>
      'Paste the invite or pairing link you were given.';

  @override
  String get connectPasteLinkLabel => 'Invite or pairing link';

  @override
  String get connectPasteLinkInvalid =>
      'That isn\'t a Control Center invite or pairing link. Copy the whole link and try again.';

  @override
  String get connectPasteLinkTarget => 'Connects to';

  @override
  String get focusModeEnd => 'End focus session';

  @override
  String focusModeRemaining(int minutes) {
    return '${minutes}m left';
  }

  @override
  String get demoUnavailableEnvironments =>
      'Environments run real processes on the host, so the demo has none.';

  @override
  String get environmentChecksFailing =>
      'Some checks are failing on the server';

  @override
  String get environmentCopied => 'Copied';

  @override
  String get environmentCopyCommand => 'Copy command';

  @override
  String get environmentCopyUrl => 'Copy URL';

  @override
  String get environmentDefinition => 'Definition';

  @override
  String environmentDefinitionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count definitions',
      one: '1 definition',
    );
    return '$_temp0';
  }

  @override
  String get environmentDestroy => 'Destroy';

  @override
  String environmentDestroyBody(String name) {
    return '$name and its data are removed. Start creates a new one.';
  }

  @override
  String get environmentDestroyTitle => 'Destroy this environment?';

  @override
  String get environmentExec => 'Exec';

  @override
  String get environmentExecTitle => 'Run in a service';

  @override
  String environmentExitCode(int code) {
    return 'Exit code $code';
  }

  @override
  String get environmentInputNeeded => 'This needs setting up on the server';

  @override
  String get environmentKindApp => 'App';

  @override
  String get environmentKindCli => 'CLI';

  @override
  String get environmentKindCompose => 'Compose';

  @override
  String get environmentKindProcess => 'Process';

  @override
  String get environmentKindTask => 'Task';

  @override
  String get environmentLaunch => 'Launch';

  @override
  String get environmentLogsGone => 'These logs are no longer available.';

  @override
  String environmentLogsTab(String name) {
    return 'Logs: $name';
  }

  @override
  String get environmentLogsWaiting => 'Waiting for output';

  @override
  String get environmentMoreActions => 'More environment actions';

  @override
  String get environmentNeedsRecreate =>
      'A change needs this environment recreated.';

  @override
  String get environmentNoStack =>
      'Runs worktree tasks only, so there is nothing to start.';

  @override
  String get environmentOnTheServer => 'On the server';

  @override
  String get environmentOpenInBrowserVm => 'Open in Browser (VM)';

  @override
  String get environmentOpenViewer => 'Open viewer';

  @override
  String get environmentPlacementRig => 'In a VM';

  @override
  String get environmentPreviewTab => 'Environment';

  @override
  String get environmentRebuildRelaunch => 'Rebuild & relaunch';

  @override
  String get environmentRecreate => 'Recreate';

  @override
  String environmentRecreateBody(String name) {
    return '$name is destroyed and started again with the same options. Its data is lost.';
  }

  @override
  String get environmentRecreateTitle => 'Recreate this environment?';

  @override
  String environmentResetBody(String name) {
    return '$name returns to its baseline. Data created since then is lost.';
  }

  @override
  String get environmentResetData => 'Reset data';

  @override
  String get environmentResetTitle => 'Reset data?';

  @override
  String get environmentRestart => 'Restart';

  @override
  String environmentRestarts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count restarts',
      one: '1 restart',
    );
    return '$_temp0';
  }

  @override
  String get environmentRun => 'Run';

  @override
  String get environmentRunInTerminal => 'Run in terminal';

  @override
  String get environmentSectionTitle => 'Environment';

  @override
  String get environmentService => 'Service';

  @override
  String environmentServiceActions(String name) {
    return 'Actions for $name';
  }

  @override
  String get environmentStartTitle => 'Start environment';

  @override
  String get environmentStateCrashed => 'Crashed';

  @override
  String get environmentStatusDegraded => 'Degraded';

  @override
  String get environmentStatusDestroying => 'Destroying';

  @override
  String get environmentStatusGone => 'Gone';

  @override
  String get environmentStatusStopping => 'Stopping';

  @override
  String environmentStopDataLoss(String name) {
    return 'Stopping $name loses its data, and Start won\'t bring it back.';
  }

  @override
  String get environmentStopLoseData => 'Stop and lose data';

  @override
  String get environmentStopTitle => 'Stop this environment?';

  @override
  String get environmentTaskNeverRun => 'Not run yet';

  @override
  String get environmentsAddCheck => 'Add check';

  @override
  String get environmentsAddOption => 'Add option';

  @override
  String get environmentsAddRole => 'Add role';

  @override
  String get environmentsAdminOnly =>
      'Only workspace admins can change definitions.';

  @override
  String get environmentsAfter => 'Wait for these components';

  @override
  String get environmentsAnchor => 'Anchor';

  @override
  String get environmentsAutoCreate => 'Start automatically';

  @override
  String get environmentsAutoCreateAll => 'In every eligible space';

  @override
  String get environmentsAutoCreateOff => 'Never';

  @override
  String get environmentsAutoCreatePrs => 'In pull request spaces';

  @override
  String get environmentsBlank => 'Blank definition';

  @override
  String get environmentsCheckFix => 'Fix command';

  @override
  String get environmentsCheckHint => 'Hint';

  @override
  String get environmentsCommandHelp =>
      'Arguments are separated by spaces. Quote one that contains a space.';

  @override
  String environmentsComponentCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count components',
      one: '1 component',
    );
    return '$_temp0';
  }

  @override
  String get environmentsComponentId => 'ID';

  @override
  String get environmentsComposeBuild => 'Build images on start';

  @override
  String get environmentsComposeFile => 'Compose file';

  @override
  String get environmentsComposeHttp => 'HTTP';

  @override
  String get environmentsComposeNoFile =>
      'Couldn\'t read a compose file. Service names can still go in the JSON view.';

  @override
  String get environmentsComposeServices => 'Services';

  @override
  String get environmentsComposeServicesHint =>
      'Leave every service unchecked to run them all.';

  @override
  String get environmentsConditionalArgs =>
      'This command has conditional arguments. Edit it in the JSON view.';

  @override
  String get environmentsCwdPath => 'Working path';

  @override
  String get environmentsCwdRole => 'Working role';

  @override
  String get environmentsDeleteBody =>
      'Spaces can no longer start it. Running environments keep running until they are stopped.';

  @override
  String environmentsDeleteTitle(String name) {
    return 'Delete $name?';
  }

  @override
  String get environmentsDescription =>
      'What each space can start, and the tasks its worktrees run.';

  @override
  String get environmentsDraftFromRepo => 'Draft from repo';

  @override
  String get environmentsEmpty => 'No definitions yet';

  @override
  String get environmentsEnabledWhen => 'Enabled when';

  @override
  String get environmentsEndpointRole => 'Endpoint role';

  @override
  String get environmentsFollowPrHead => 'Follow the pull request\'s head';

  @override
  String get environmentsForkApproval => 'Each start needs an admin';

  @override
  String get environmentsForkDeny => 'Refused';

  @override
  String get environmentsForkPrs => 'Fork pull requests';

  @override
  String get environmentsForkRig => 'Run in a VM';

  @override
  String get environmentsIdleStop => 'Stop after idle minutes';

  @override
  String get environmentsIsolateHome => 'Give the app a private home';

  @override
  String get environmentsIssues => 'Fix these before saving';

  @override
  String environmentsJsonInvalid(String error) {
    return 'Not valid JSON: $error';
  }

  @override
  String get environmentsKeepsData => 'Keeps its data when stopped';

  @override
  String get environmentsLinkConfirm => 'Link and approve';

  @override
  String get environmentsLinkFile => 'Link a repo file';

  @override
  String get environmentsLinkHelp =>
      'Read from the default branch only, and run only once approved.';

  @override
  String get environmentsLinkPath => 'Path';

  @override
  String get environmentsMaxRunning => 'Running at once';

  @override
  String get environmentsNamingProject => 'Project';

  @override
  String get environmentsNamingTemplate => 'Name template';

  @override
  String get environmentsNew => 'New definition';

  @override
  String get environmentsNewDefinitionName => 'New environment';

  @override
  String get environmentsNoChecks => 'This definition has no checks.';

  @override
  String get environmentsNoRuns => 'No test runs yet';

  @override
  String get environmentsOnChange => 'Paths to watch';

  @override
  String get environmentsOptionBool => 'Yes or no';

  @override
  String get environmentsOptionEnum => 'One of';

  @override
  String get environmentsOptionMulti => 'Several of';

  @override
  String get environmentsOptionValues => 'Values';

  @override
  String get environmentsPlacement => 'Placement';

  @override
  String get environmentsPlacementHost => 'On the host';

  @override
  String get environmentsPlacementRig => 'In a VM';

  @override
  String get environmentsPrepareTask => 'Prepare task';

  @override
  String get environmentsPrimaryEndpoint => 'Primary endpoint';

  @override
  String get environmentsReadyHttp => 'Ready when this URL answers';

  @override
  String get environmentsRestartAlways => 'Always';

  @override
  String get environmentsRestartNever => 'Never';

  @override
  String get environmentsRestartOn => 'Restart when these paths change';

  @override
  String get environmentsRestartOnFailure => 'On failure';

  @override
  String get environmentsRestartPolicy => 'Restart';

  @override
  String get environmentsRigTtl => 'VM lifetime in hours';

  @override
  String get environmentsRunChecks => 'Run again';

  @override
  String get environmentsRunTest => 'Run test';

  @override
  String get environmentsSaved => 'Definition saved';

  @override
  String get environmentsSectionComponents => 'Components';

  @override
  String get environmentsSectionOptions => 'Start options';

  @override
  String get environmentsSectionSeedFiles => 'Seed files';

  @override
  String get environmentsSectionVariables => 'Variables';

  @override
  String get environmentsSeedHelp =>
      'One path per line, copied from the registered checkout. Fork pull requests never receive these.';

  @override
  String get environmentsShellHelp =>
      'Placeholders aren\'t expanded here. Read CC_ENV_* variables instead.';

  @override
  String get environmentsSourceApprove => 'Approve this version';

  @override
  String environmentsSourceCurrent(String path) {
    return '$path matches the approved version.';
  }

  @override
  String get environmentsSourceNotice =>
      'The approved version keeps running until you approve this one.';

  @override
  String get environmentsTabJson => 'JSON';

  @override
  String get environmentsTabSource => 'Source';

  @override
  String get environmentsTestHelp =>
      'Runs a throwaway environment end to end: check, start, wait for ready, destroy.';

  @override
  String get environmentsTestSaveFirst => 'Save the definition first.';

  @override
  String get environmentsTimeoutSeconds => 'Timeout in seconds';

  @override
  String get environmentsTitle => 'Environments';

  @override
  String get environmentsTriggerArchive => 'Before the worktree is deleted';

  @override
  String get environmentsTriggerChange => 'When watched paths change';

  @override
  String get environmentsTriggerCreate => 'Once per environment';

  @override
  String get environmentsTriggerManual => 'On request';

  @override
  String get environmentsTriggerProvision => 'When the worktree is created';

  @override
  String get environmentsTriggerStart => 'On every start';

  @override
  String get environmentsTriggers => 'Runs';

  @override
  String get environmentsUnreadable =>
      'This client can\'t read this definition.';

  @override
  String get environmentsUpdateAvailable => 'Update available';

  @override
  String get environmentsUseShell => 'Use a shell command';

  @override
  String get environmentsUseSourceWarning =>
      'The tool then runs against your own checkout. Treat it as read-only.';

  @override
  String get environmentsWhenMissing => 'When a space lacks it';

  @override
  String get environmentsWhenMissingAdd => 'Add it to the space';

  @override
  String get environmentsWhenMissingSkip => 'Skip it';

  @override
  String get environmentsWhenMissingSource => 'Use the registered checkout';

  @override
  String get environmentsUnsupported =>
      'This server doesn\'t support environments.';

  @override
  String get environmentViewerUnavailable =>
      'No viewer: the server can\'t capture this window. Allow Screen Recording for Control Center on the server.';

  @override
  String get environmentHealthHealthy => 'Healthy';

  @override
  String get environmentHealthUnhealthy => 'Unhealthy';

  @override
  String get environmentTerminalStale =>
      'This terminal opened before the environment started, so it lacks its variables.';

  @override
  String get environmentTerminalFresh => 'Open a fresh terminal';

  @override
  String get environmentsShellStays =>
      'A multi-line script stays a shell command: its lines are its structure.';

  @override
  String get environmentsOverrides => 'Workspace overrides';

  @override
  String get environmentsOverridesHelp =>
      'The file\'s own settings are read-only here. Bind its roles to this workspace\'s repos, or override any field as JSON.';

  @override
  String get environmentsReposHelp =>
      'The repositories this environment uses, each bound to a role.';

  @override
  String get environmentsComponentsHelp =>
      'What the environment runs, in start order.';

  @override
  String get environmentsOptionsHelp =>
      'Choices offered when someone starts the environment.';

  @override
  String get environmentsVariablesHelp =>
      'Set on tasks, processes, apps and space terminals.';

  @override
  String get environmentsChecksHelp =>
      'What the host needs for this environment to run.';

  @override
  String get environmentsIdleStopHelp => '0 never stops it.';

  @override
  String get environmentsAnchorHelp =>
      'A space holding this repository can start the environment.';

  @override
  String get environmentsRequiredHelp =>
      'The environment can\'t run without it.';

  @override
  String get environmentsFollowPrHeadHelp =>
      'Sync and refresh when the pull request\'s head moves.';

  @override
  String get environmentsRecordNeedsFix => 'Needs a fix';

  @override
  String get environmentsCheckFile => 'File';

  @override
  String get environmentsDiscardBody =>
      'Your edits to this definition will be lost.';

  @override
  String get environmentsWorktreeRuns => 'Worktree task runs';

  @override
  String get environmentsNoWorktreeRuns => 'No worktree task has run yet.';

  @override
  String get environmentsLinkRoles => 'Roles in this file';

  @override
  String get environmentsLinkNoFile =>
      'Couldn\'t read that file from the repo. Roles can be bound after linking.';

  @override
  String get guardrailClassHostExecution => 'Run commands on the host';

  @override
  String get guardrailClassControlPlaneWrite =>
      'Change spaces, conversations and runs';

  @override
  String get guardrailClassControlPlaneDelete =>
      'Delete spaces, pipelines and runs';

  @override
  String get guardrailClassAutomationChange =>
      'Change pipelines, triggers and schedules';

  @override
  String get guardrailClassRunStart =>
      'Start runs in other spaces and pipelines';

  @override
  String get guardrailAlwaysAsks => 'Always asks a person';

  @override
  String get environmentUrls => 'URLs';

  @override
  String get environmentScripts => 'Scripts';

  @override
  String get environmentNoneForSpace => 'No environment for this space';

  @override
  String get environmentNoneForPr => 'No environment for this pull request';

  @override
  String get environmentSetupBody =>
      'An environment runs a repo\'s services, scripts and URLs for one space. Set it up once and every space on the repo can start it.';

  @override
  String get environmentSetUp => 'Set up environment';

  @override
  String get environmentEditDefinition => 'Edit definition';

  @override
  String get environmentOpenPanel => 'Open environment';

  @override
  String get environmentStatusBlocked => 'Action needed';

  @override
  String get environmentStateInTerminal => 'In terminal';

  @override
  String get environmentWaitingInTerminal => 'Waiting for you in a terminal';

  @override
  String get environmentOpenTerminal => 'Open terminal';

  @override
  String get environmentSignInNeeded => 'This needs you to sign in';

  @override
  String get environmentDependencyNeeded =>
      'Something this needs is not available';

  @override
  String get environmentStartTerminalDone =>
      'Done here. The environment is still starting';

  @override
  String get environmentContinueInTerminal => 'Continue in terminal';

  @override
  String get environmentStartTerminalHint =>
      'The tool needs you in a terminal, for a password or a prompt. Starting carries on when it finishes.';

  @override
  String get environmentStartTerminalReason =>
      'This terminal opened because the start needs you';

  @override
  String get environmentStartTerminalTab => 'Environment setup';

  @override
  String get environmentsNothingRunning =>
      'Nothing is running from this definition.';

  @override
  String get searchPoliciesHint => 'Search policies...';

  @override
  String get noPoliciesMatch => 'No policies match your search';

  @override
  String get memoryPolicyActive => 'Active';

  @override
  String get memoryFactType => 'Type';

  @override
  String get memoryTimesRecalled => 'Times recalled';

  @override
  String get memorySourceFacts => 'Source facts';

  @override
  String get spaceSetupLogs => 'Setup logs';

  @override
  String get claudeCompactionTitle => 'Compaction';

  @override
  String get claudeCompactionDescription =>
      'How Claude Code keeps long conversations within its context window.';

  @override
  String get claudeAutoCompactLabel => 'Auto-compact after';

  @override
  String claudeAutoCompactHint(String min, String max) {
    return 'Tokens, from $min to $max. Leave empty to use Claude Code\'s default.';
  }

  @override
  String claudeAutoCompactInvalid(String min, String max) {
    return 'Enter a number from $min to $max.';
  }

  @override
  String get claudeIdleCompactLabel => 'Compact idle conversations';

  @override
  String claudeIdleCompactDescription(String threshold) {
    return 'Compacts a conversation over $threshold tokens just before its prompt cache expires, so coming back to it costs less. Each compaction uses your plan.';
  }

  @override
  String get claudeCompactionSaveFailed => 'Couldn\'t save this setting.';

  @override
  String get navDesktopApp => 'Desktop app';

  @override
  String get desktopAppSettingsSubtitle =>
      'The tray icon, closing the window and opening at login.';

  @override
  String get desktopSectionMenuBar => 'Menu bar';

  @override
  String get desktopSectionTray => 'System tray';

  @override
  String get desktopTrayTitleMac => 'Show in the menu bar';

  @override
  String get desktopTrayTitle => 'Show in the system tray';

  @override
  String get desktopTraySubtitle =>
      'Status, what needs you, your spaces and plan usage, one click away.';

  @override
  String get desktopTrayMissingTitle => 'No system tray found';

  @override
  String get desktopTrayMissingBody =>
      'This desktop doesn\'t show tray icons. On GNOME, install the AppIndicator extension, then restart Control Center.';

  @override
  String get desktopSectionClosing => 'Closing the window';

  @override
  String get desktopCloseTitle => 'When you close the window';

  @override
  String get desktopCloseKeepRunning => 'Keep running';

  @override
  String get desktopCloseQuit => 'Quit';

  @override
  String get desktopCloseKeepRunningSubtitleMac =>
      'Agents and notifications carry on. Open the window again from the Dock or the menu bar.';

  @override
  String get desktopCloseKeepRunningSubtitle =>
      'Agents and notifications carry on. Open the window again from the tray icon.';

  @override
  String get desktopCloseQuitSubtitle =>
      'Closing the window quits Control Center. Notifications stop until you open it again.';

  @override
  String get desktopCloseNeedsTray =>
      'Turn on the tray icon to keep Control Center running with its window closed.';

  @override
  String get desktopSectionDictation => 'Dictate anywhere';

  @override
  String get desktopDictationShortcutTitle => 'Shortcut';

  @override
  String get desktopDictationShortcutSubtitle =>
      'Press it in any app to start dictating, and again to insert the text where your cursor is.';

  @override
  String get desktopDictationRecord => 'Record shortcut';

  @override
  String get desktopDictationRecording => 'Press a shortcut…';

  @override
  String get desktopDictationClear => 'Remove shortcut';

  @override
  String get desktopDictationInvalid =>
      'Combine a modifier key with a letter, a digit or Space, or use a function key.';

  @override
  String get desktopDictationReserved =>
      'The system or most apps already use that combination. Choose another one.';

  @override
  String get desktopDictationUnsupported =>
      'This system does not let apps hold a shortcut while another app is in front.';

  @override
  String get desktopDictationPermissionTitle =>
      'Allow Control Center to type into other apps';

  @override
  String get desktopDictationPermissionBody =>
      'macOS asks for the Accessibility permission before one app may type into another. Without it, dictated text is copied and you paste it yourself.';

  @override
  String get desktopDictationPermissionAction => 'Ask for permission';

  @override
  String get desktopDictationCopyOnly =>
      'On this system, dictated text is copied to the clipboard for you to paste.';

  @override
  String get dictationHudInserted => 'Inserted';

  @override
  String get dictationHudCopied => 'Copied. Paste it where you need it.';

  @override
  String get dictationHudNothingHeard => 'Nothing heard';

  @override
  String get dictationHudCancel => 'Cancel dictation';

  @override
  String get dictationHudStop => 'Stop and insert';

  @override
  String desktopDictationTaken(String shortcut) {
    return '$shortcut is already used by another app or by the system. Record a different one.';
  }

  @override
  String get desktopSectionLogin => 'Startup';

  @override
  String get desktopLoginTitle => 'Open at login';

  @override
  String get desktopLoginSubtitle =>
      'Start Control Center when you sign in, so notifications arrive from the start.';

  @override
  String get desktopLoginUnsupported =>
      'This system doesn\'t support opening apps at login.';

  @override
  String get desktopLoginNeedsApproval =>
      'Allow Control Center in Login Items to finish turning this on.';

  @override
  String get desktopLoginOpenLoginItems => 'Open Login Items';

  @override
  String get desktopLoginRefused =>
      'The system didn\'t accept the change. Your administrator may manage it.';

  @override
  String get desktopLoginStartHiddenTitle => 'Start in the background';

  @override
  String get desktopLoginStartHiddenSubtitleMac =>
      'Opens without a window at login. Find it in the Dock or the menu bar.';

  @override
  String get desktopLoginStartHiddenSubtitle =>
      'Opens without a window at login. Find it in the tray.';

  @override
  String get desktopLoginStartHiddenNeedsTray =>
      'Needs the tray icon, so there\'s a way to open the window.';

  @override
  String get closeToTrayPromptTitle => 'Keep Control Center running?';

  @override
  String get closeToTrayPromptBody =>
      'Agents keep working and notifications keep arriving with the window closed. Open it again from the tray icon. You can change this in Settings → Desktop app.';

  @override
  String get closeToTrayPromptQuit => 'Quit';

  @override
  String get closeToTrayPromptKeepRunning => 'Keep running';

  @override
  String get trayStatusOffline => 'Offline';

  @override
  String get trayStatusReconnecting => 'Reconnecting…';

  @override
  String trayStatusNeedsYou(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count need you',
      one: '1 needs you',
    );
    return '$_temp0';
  }

  @override
  String trayStatusWorking(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count working',
      one: '1 working',
    );
    return '$_temp0';
  }

  @override
  String get trayStatusAllQuiet => 'All quiet';

  @override
  String trayTooltip(String status) {
    return 'Control Center · $status';
  }

  @override
  String trayMenuSpaceQuestions(String space, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count questions',
      one: '1 question',
    );
    return '$space · $_temp0';
  }

  @override
  String trayApprovalsWaiting(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count approvals waiting',
      one: '1 approval waiting',
    );
    return '$_temp0';
  }

  @override
  String get trayMenuOpen => 'Open Control Center';

  @override
  String get trayMenuSettings => 'Settings…';

  @override
  String get trayMenuQuit => 'Quit Control Center';

  @override
  String get trayPanelNoWorkspace =>
      'Open Control Center to choose a workspace.';

  @override
  String get trayPanelOpenApp => 'Open Control Center';

  @override
  String get trayPanelSettings => 'Desktop app settings';

  @override
  String get trayPanelNeedsYou => 'Needs you';

  @override
  String get trayPanelApprovals => 'Approvals';

  @override
  String get trayPanelSpaces => 'Spaces';

  @override
  String get trayPanelNoSpaces => 'No spaces yet.';

  @override
  String trayPanelAllSpaces(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'All $count spaces',
      one: 'All spaces',
    );
    return '$_temp0';
  }

  @override
  String get trayPanelUsage => 'Usage';

  @override
  String get trayPanelSwitchWorkspace => 'Switch workspace';

  @override
  String signInToProvider(String provider) {
    return 'Sign in to $provider';
  }

  @override
  String get linearConnectAutomation => 'Connect Linear for automation';

  @override
  String signInOpeningBrowser(String provider) {
    return 'Opening $provider in your browser…';
  }

  @override
  String get signInFailedTitle => 'Sign-in didn\'t finish';

  @override
  String get signInReopenPage => 'Open the sign-in page again';

  @override
  String get signInCodePrompt =>
      'Confirm in your browser, then enter the code it shows.';

  @override
  String get signInCodeMalformed =>
      'That doesn\'t look like a sign-in code. Codes have 8 letters and digits.';

  @override
  String get signInCodeDeepLinkHint =>
      'If your browser asks to open Control Center, allow it and you can skip typing the code.';

  @override
  String signInSucceeded(String provider, String account) {
    return 'Signed in to $provider as $account';
  }

  @override
  String signInSucceededNoAccount(String provider) {
    return 'Signed in to $provider';
  }

  @override
  String get signInErrorExpired => 'This sign-in expired. Start it again.';

  @override
  String signInErrorAccessDenied(String provider) {
    return '$provider sign-in was cancelled or denied.';
  }

  @override
  String signInErrorScopeMismatch(String provider) {
    return '$provider granted fewer permissions than Control Center needs. Sign in again and approve every permission.';
  }

  @override
  String get signInErrorInvalidCode =>
      'That code doesn\'t match this sign-in. Check it and try again.';

  @override
  String get signInErrorTooManyCodes =>
      'Too many wrong codes. Start the sign-in again.';

  @override
  String get signInErrorStaleRequest =>
      'This sign-in is no longer open: it was cancelled, used or replaced. Start it again.';

  @override
  String get signInErrorInvalidRequest =>
      'The server couldn\'t read this sign-in request. Start it again.';

  @override
  String get signInErrorRateLimited =>
      'Too many requests right now. Wait a bit, then try again.';

  @override
  String signInErrorStoreFailed(String provider) {
    return '$provider accepted the sign-in, but the server couldn\'t save it. Try again.';
  }

  @override
  String signInErrorProviderUnavailable(String provider) {
    return '$provider isn\'t responding right now. Try again in a few minutes.';
  }

  @override
  String signInErrorExchangeFailed(String provider) {
    return '$provider accepted the sign-in, but the server couldn\'t finish it. Try again.';
  }

  @override
  String signInErrorMisconfigured(String provider) {
    return 'This server\'s $provider app is set up incorrectly. Ask the server owner to check Settings → Server → Single sign-on.';
  }

  @override
  String signInErrorNeedsSignIn(String provider) {
    return 'Your $provider sign-in has lapsed. Sign in again to keep working as yourself.';
  }

  @override
  String signInErrorNotInstalled(String provider) {
    return 'The $provider app isn\'t installed where this needs it. Install it, then try again.';
  }

  @override
  String get signInErrorTeamBoundElsewhere =>
      'This Slack workspace is already connected to another Control Center server.';

  @override
  String get signInErrorNotAdmin =>
      'Only a Slack workspace admin or owner can connect it to Control Center the first time. Ask one of them to add the app.';

  @override
  String signInErrorSuspended(String provider) {
    return 'The $provider app is suspended. Unsuspend it on $provider, then try again.';
  }

  @override
  String get signInErrorInstallBlocked =>
      'Control Center Connect has blocked this server. Contact whoever runs your Connect server.';

  @override
  String get signInErrorUnknown =>
      'Sign-in failed for a reason the server didn\'t report. Try again.';

  @override
  String get signInPhishingTitle => 'Sign-in not started here';

  @override
  String get signInPhishingBody =>
      'This sign-in was not started from this app. If someone sent you this link, do not continue.';

  @override
  String get signInPhishingDetail =>
      'Nothing was sent. Completing a sign-in someone else started would connect your account to their server.';

  @override
  String signInRequiredTitle(String provider) {
    return '$provider sign-in needed';
  }

  @override
  String signInRequiredBody(String provider) {
    return 'This runs as you on $provider, and you aren\'t signed in. Sign in, then try again.';
  }

  @override
  String signInRequiredBanner(String provider) {
    return 'You aren\'t signed in to $provider. Anything you do here runs as you, so sign in first.';
  }

  @override
  String signInUnavailable(String provider) {
    return '$provider sign-in isn\'t set up on this server yet.';
  }

  @override
  String get githubInstallations => 'GitHub App installations';

  @override
  String get githubInstallationsDescription =>
      'Where the GitHub App is installed, among the accounts this workspace\'s repositories belong to.';

  @override
  String get githubInstallationsEmpty =>
      'The GitHub App isn\'t installed on any account this workspace\'s repositories belong to.';

  @override
  String get githubInstallApp => 'Install GitHub App';

  @override
  String get githubInstallationSuspended => 'Suspended';

  @override
  String get linearAutomationTitle => 'Linear automation';

  @override
  String get linearAutomationHint =>
      'Lets this workspace\'s agents and pipelines act in Linear as an app rather than as a person. Workspace admins connect it.';

  @override
  String linearAutomationConnectedAs(String account) {
    return 'Connected to $account';
  }

  @override
  String get connectModeHosted => 'Use Control Center\'s apps';

  @override
  String get connectModeHostedDisclosure =>
      'Sign-ins run through Control Center Connect. Connect seals each sign-in so only this server can open it, mints GitHub tokens limited to one repository, holds no repository key, and never receives your source code.';

  @override
  String get connectModeOwn => 'Use my own apps';

  @override
  String get connectModeOwnHint =>
      'Register GitHub, Google and Linear apps yourself under Settings → Server → Single sign-on, and connect each workspace\'s own Slack app under Workspace → Integrations, where a workspace can also pick its own apps or Connect. Create my GitHub App sets up GitHub in one step.';

  @override
  String get connectModeCustom => 'Use a custom Connect server';

  @override
  String get connectModeCustomHint =>
      'Your organization runs its own Connect server. Sign-ins go there instead of to Control Center\'s.';

  @override
  String get connectModeUnset => 'Not set up yet';

  @override
  String get connectCustomUrlLabel => 'Connect server URL';

  @override
  String get connectCustomUrlInvalid =>
      'Enter an HTTPS address, like https://connect.example.com.';

  @override
  String get connectCustomUrlLoopbackHint =>
      'Plain HTTP only reaches a Connect on this machine. Use HTTPS for anything on a network.';

  @override
  String get connectErrorHostedUnprovisioned =>
      'Control Center\'s hosted apps are not available yet on this build. Use your own apps or a custom Connect server.';

  @override
  String get connectErrorSignature =>
      'Connect\'s configuration failed its signature check. Sign-ins through Connect are paused until it verifies again.';

  @override
  String get connectErrorRollback =>
      'Connect served an older configuration than this server has already seen, so it was refused. Sign-ins through Connect are paused.';

  @override
  String get connectErrorUnreachable =>
      'This server can\'t reach Connect right now. Sign-ins that use it will fail until it\'s back.';

  @override
  String get connectErrorInstallBlocked =>
      'Connect has blocked this server\'s install id. Contact whoever runs your Connect server.';

  @override
  String get connectErrorPinsChanged => 'Connect\'s apps changed';

  @override
  String get connectErrorProtocol =>
      'Connect answered in a way this server doesn\'t understand. Update the server or check the Connect URL.';

  @override
  String get connectErrorUnknown =>
      'Connect reported a problem it didn\'t explain. Run a test to retry.';

  @override
  String get connectPinsConfirmHint =>
      'Your Connect server now names different GitHub, Google, Linear or Slack apps than the ones this server pinned on first use. Trust them only if its operator told you to expect this.';

  @override
  String get connectConfirmPins => 'Trust new apps';

  @override
  String get connectStale =>
      'The configuration in use is older than expected. Run a test to refresh it.';

  @override
  String get connectLaneSourceOwn => 'Own app';

  @override
  String get connectLaneSourceConnect => 'Connect';

  @override
  String get connectLaneSourceOff => 'Off';

  @override
  String get connectTitle => 'Control Center Connect';

  @override
  String get connectDescription =>
      'Whose apps this server uses for GitHub, Google Calendar, Linear, Slack and GIF search.';

  @override
  String get connectFactMode => 'Sign-in apps';

  @override
  String get connectHealthDown => 'Not working';

  @override
  String get connectLocked =>
      'CC_CONNECT_URL in this server\'s environment sets this. Change it there and restart the server.';

  @override
  String get connectLanesTitle => 'Where each sign-in runs';

  @override
  String get connectLanesDescription =>
      'An own app always takes precedence over Connect for its provider.';

  @override
  String get connectServerGroup => 'This server';

  @override
  String get connectInstallId => 'Install id';

  @override
  String get connectInstallIdHint =>
      'Identifies this server to Connect. Give it to an organization owner or Connect operator who asks for it.';

  @override
  String get connectInstallIdEmpty =>
      'Assigned the first time this server uses Connect.';

  @override
  String get connectTestOk => 'Connect is working.';

  @override
  String get connectRotateKey => 'Rotate key';

  @override
  String get connectRotateKeyTitle => 'Rotate this server\'s Connect key?';

  @override
  String get connectRotateKeyBody =>
      'This server gets a new key and install id, and the old id is retired at Connect: sign-ins sealed under it, and the old key, stop working there, so everyone who signed in through Connect signs in again. Tokens already handed out keep working until they expire. Sign-ins through your own apps aren\'t affected. If Connect can\'t be reached, nothing changes and you can try again.';

  @override
  String get connectRotateKeyDone =>
      'Key rotated. Everyone who signed in through Connect needs to sign in again.';

  @override
  String get connectCliLabel => 'From a terminal';

  @override
  String get onboardingStepSignIn => 'Sign-in';

  @override
  String get onboardingStepTickets => 'Tickets';

  @override
  String get onboardingTicketsTitle => 'Where do your tickets live?';

  @override
  String get onboardingTicketsSubtitle =>
      'Keep tickets in Control Center, or work on the ones your team already has in Linear. With Linear, sign in so what you do there is done as you. You can change this later in Settings → Workspace → Integrations.';

  @override
  String get onboardingConnectTitle => 'Choose how people sign in';

  @override
  String get onboardingConnectSubtitle =>
      'Control Center works with GitHub, Google Calendar, Linear, Slack and GIF search through apps registered with each provider. Pick whose apps this server uses. You can change it later in Settings → Server → Single sign-on.';

  @override
  String get onboardingConnectOwnNext =>
      'Create a GitHub App for this server now, or add your apps later in Settings → Server → Single sign-on.';

  @override
  String get providerServiceApiKey => 'Service API key';

  @override
  String get providerAppPartial => 'Setup isn\'t finished';

  @override
  String providerAppMissingFields(String fields) {
    return 'Still missing: $fields. Until every field is set, sign-ins for this provider are refused rather than sent through Connect.';
  }

  @override
  String get providerAppsGroupSignInLinearDescription =>
      'The client id signs members in. The service API key lets this server read and write Linear by itself.';

  @override
  String get providerCallbackUrls => 'Callback URLs';

  @override
  String get providerCallbackUrlHint =>
      'Register this with the provider exactly as shown.';

  @override
  String get providerAppCreateGitHubTitle => 'Create a GitHub App';

  @override
  String get providerAppCreateGitHubHint =>
      'GitHub registers an App with the right permissions and callback, then hands its credentials to this server. Nothing to copy by hand.';

  @override
  String get providerAppCreateGitHub => 'Create my GitHub App';

  @override
  String get providerAppCreateGitHubOrg => 'Organization (optional)';

  @override
  String get providerAppCreateGitHubOrgHint =>
      'Leave empty to create the app under your own GitHub account. Creating it under an organization takes an owner of that organization.';

  @override
  String get providerAppSignInReady => 'People can sign in.';

  @override
  String get chatLinkWaiting => 'Waiting for your direct message…';

  @override
  String chatLinkClaimTitle(String provider) {
    return 'Is this your $provider account?';
  }

  @override
  String chatLinkClaimBody(String provider) {
    return 'This account sent your code to the bot. Confirm only if it is yours: once linked, what it sends in $provider acts as you in this workspace.';
  }

  @override
  String get chatLinkDecline => 'Decline';

  @override
  String chatLinkDeclined(String provider) {
    return 'Nothing was linked. Get a new code if you still want to link your $provider account.';
  }

  @override
  String get chatLinkNewCode => 'Get a new code';

  @override
  String signInAddControlCenter(String provider) {
    return 'Add Control Center to $provider';
  }

  @override
  String signInAddedControlCenter(String workspace) {
    return 'Control Center was added to $workspace';
  }

  @override
  String chatSharedAppHint(String provider) {
    return 'Installs the shared Control Center app in your $provider workspace. There is no app to create and no token to paste.';
  }

  @override
  String chatAddToProvider(String provider) {
    return 'Add to $provider';
  }

  @override
  String get chatSharedAppConnected =>
      'Runs on the shared Control Center app, so there are no tokens or bot settings to manage here.';

  @override
  String get chatTicketDraftsTitle => 'Ticket drafts from chat';

  @override
  String get chatTicketDraftsDescription =>
      'A draft becomes a backlog ticket only when you create it here. Drafts you leave are dropped after a day.';

  @override
  String chatTicketDraftFrom(String provider) {
    return 'From $provider';
  }

  @override
  String get chatTicketDraftCreate => 'Create ticket';

  @override
  String chatTicketDraftCreated(String key) {
    return 'Created $key';
  }

  @override
  String workspaceProviderAppMissingFields(String fields) {
    return 'Still missing: $fields. Until every field is set, this provider is off in this workspace. It does not fall back to this server\'s app.';
  }

  @override
  String get workspaceProviderAppClientChangeHint =>
      'Changing the app signs everyone in this workspace out of it. They sign in again with the new one.';

  @override
  String get workspaceProviderAppKlipyKey => 'App key';

  @override
  String get workspaceProviderAppKlipyHint =>
      'GIF search in this workspace uses this key.';

  @override
  String get settingsWorkspaceIntegrations => 'Integrations';

  @override
  String get settingsWorkspaceIntegrationsDescription =>
      'Code hosting, tickets, calendar, chat and GIF search in this workspace, and whose apps they sign in through.';

  @override
  String get workspaceConnectDescription =>
      'Whose apps this workspace uses for GitHub, Google Calendar, Linear, Slack and GIF search. Unless an admin picks something else, it follows this server.';

  @override
  String get workspaceConnectModeInherit => 'Same as this server';

  @override
  String get workspaceConnectInheritHosted =>
      'This server uses Control Center\'s apps.';

  @override
  String workspaceConnectInheritCustom(String url) {
    return 'This server uses the Connect server at $url.';
  }

  @override
  String get workspaceConnectInheritOwn => 'This server uses its own apps.';

  @override
  String get workspaceConnectInheritUnset =>
      'This server\'s owner hasn\'t chosen yet, so the server\'s own apps apply.';

  @override
  String get workspaceConnectOwnHint =>
      'Only this workspace\'s apps are used. Add each one below, next to its provider. A provider without one is off here; this server\'s apps and Connect are never used instead.';

  @override
  String get workspaceConnectCustomUrlHint =>
      'HTTPS only. Addresses on a private or local network are refused.';

  @override
  String get workspaceConnectLocked =>
      'CC_CONNECT_URL in this server\'s environment sets where sign-ins go, so this workspace can\'t pick a Connect of its own. It can follow this server or use its own apps.';

  @override
  String get workspaceConnectSwitchTitle =>
      'Switch this workspace\'s sign-in apps?';

  @override
  String get workspaceConnectSwitchBody =>
      'Everyone in this workspace has to sign in to GitHub, Linear and Google Calendar again through the new apps. Sign-ins made through the current ones stop working here.';

  @override
  String get workspaceConnectSwitchAction => 'Switch apps';

  @override
  String get workspaceConnectLanesDescription =>
      'Follows the choice above. A provider never falls back to another app.';

  @override
  String get workspaceConnectLaneWorkspaceOwn => 'Workspace\'s app';

  @override
  String get workspaceConnectLaneServerOwn => 'Server\'s app';

  @override
  String get workspaceGitHubAppTitle => 'GitHub App';

  @override
  String get workspaceGitHubAppOwnDescription =>
      'This workspace\'s own App acts for its repositories and signs members in. It never falls back to this server\'s App or to Connect.';

  @override
  String get workspaceGitHubAppSharedDescription =>
      'This workspace uses the GitHub App its sign-in apps provide. Install it on the accounts your repositories belong to.';

  @override
  String get workspaceGitHubAppActingTitle => 'Acting for this workspace';

  @override
  String get workspaceGitHubAppActingDescription =>
      'The App\'s bot comments, reviews and polls pull requests in this workspace\'s repositories.';

  @override
  String workspaceOwnAppTitle(String provider) {
    return '$provider app';
  }

  @override
  String workspaceOwnAppDescription(String provider) {
    return '$provider sign-ins and requests in this workspace use only this app.';
  }

  @override
  String get workspaceGifsTitle => 'GIFs';

  @override
  String get workspaceGifsSourceWorkspaceOwn =>
      'GIF search uses this workspace\'s Klipy key.';

  @override
  String get workspaceGifsSourceServerOwn =>
      'GIF search uses this server\'s Klipy key.';

  @override
  String get workspaceGifsSourceConnect =>
      'GIF search runs through Control Center Connect.';

  @override
  String get workspaceGifsSourceOff => 'GIF search is off in this workspace.';

  @override
  String openOnForge(String forge) {
    return 'Open on $forge';
  }

  @override
  String prFilesTruncatedNotice(String forge, int count) {
    return 'Showing the first $count files. $forge doesn\'t list the rest.';
  }

  @override
  String get connectForgeToLoadPrs =>
      'Connect a code host to load pull requests';

  @override
  String get connectForgeHint =>
      'Connect GitHub, GitLab or Bitbucket in Settings → You → Profile';

  @override
  String get addForgeRepoPrompt =>
      'Add at least one repository on GitHub, GitLab or Bitbucket to see pull requests';

  @override
  String get composePrNoForgeRepo => 'No code-hosted repository selected';

  @override
  String get composePrNoForgeRepoHint =>
      'Select a workspace with a repository on GitHub, GitLab or Bitbucket to open a pull request.';

  @override
  String composePrForgeNotConnected(String forge) {
    return 'Connect $forge to open a pull request in this repository';
  }

  @override
  String connectionNeedsSignInAs(String provider, String account) {
    return 'Your $provider sign-in as $account has lapsed. Sign in again.';
  }

  @override
  String get connectionPaused =>
      'Paused: this workspace\'s sign-in service changed';

  @override
  String connectionUnreachable(String provider) {
    return 'Can\'t reach $provider right now. Retrying.';
  }

  @override
  String get forgeSignInBannerPausedBody =>
      'Your sign-in is kept and works again once the service is back. A workspace admin can check the sign-in setup in Integrations.';

  @override
  String get signInErrorAttemptUnknown =>
      'The server restarted. Start the sign-in again.';

  @override
  String signInUnavailableNotConfigured(String provider) {
    return '$provider sign-in isn\'t set up for this workspace.';
  }

  @override
  String signInUnavailableMisconfigured(String provider, String error) {
    return '$provider sign-in is set up incorrectly: $error';
  }

  @override
  String signInUnavailableOwnAppMissing(String provider) {
    return 'This workspace uses its own apps but has no $provider app.';
  }

  @override
  String signInUnavailableConnectUnprovisioned(String provider) {
    return 'This build can\'t verify Control Center Connect, so $provider sign-in is off.';
  }

  @override
  String get signInUnavailableConnectPinsPending =>
      'This workspace\'s sign-in service changed its identity. An admin needs to confirm it.';

  @override
  String get signInUnavailableConnectUnreachable =>
      'Can\'t reach this workspace\'s sign-in service right now.';

  @override
  String get signInUnavailableConnectUrlInvalid =>
      'This workspace\'s sign-in service address is missing or invalid.';

  @override
  String get signInUnavailableBlockedByEnvironment =>
      'The server\'s operator set the sign-in service, so this workspace\'s own choice doesn\'t apply.';

  @override
  String signInUnavailableLaneNotOffered(String provider) {
    return 'This workspace\'s sign-in service doesn\'t offer $provider.';
  }

  @override
  String get signInOpenIntegrations => 'Open integrations';

  @override
  String get signInOpenServerSettings => 'Open sign-in settings';

  @override
  String forgeTokenRequiredBody(String provider) {
    return 'This runs as you on $provider, and you haven\'t added a token. Add one, then try again.';
  }

  @override
  String disconnectProviderTitle(String provider) {
    return 'Disconnect $provider?';
  }

  @override
  String disconnectProviderBody(String provider) {
    return 'You\'ll need to connect $provider again to work on its repositories.';
  }

  @override
  String disconnectScopeWorkspaceBody(String provider) {
    return 'This disconnects $provider in this workspace only. Other workspaces keep their own connection.';
  }

  @override
  String disconnectScopeGlobalBody(String provider) {
    return 'This disconnects $provider in every workspace that shares this connection.';
  }

  @override
  String disconnectedFromWorkspace(String provider) {
    return 'Disconnected $provider from this workspace';
  }

  @override
  String disconnectedFromAllWorkspaces(String provider) {
    return 'Disconnected $provider from all workspaces';
  }

  @override
  String repoAccessInstallTitle(String owner) {
    return 'Install the GitHub App on $owner';
  }

  @override
  String repoAccessInstallBody(String repos) {
    return 'Automation can\'t reach $repos until the App is installed there.';
  }

  @override
  String repoAccessSelectTitle(String repos) {
    return 'Add $repos to the GitHub App\'s repositories';
  }

  @override
  String get repoAccessSelectBody =>
      'The App is installed on this account but can\'t see these repositories yet.';

  @override
  String get repoAccessChooseRepos => 'Choose repositories';

  @override
  String get repoAccessSuspendedTitle => 'GitHub App installation suspended';

  @override
  String repoAccessSuspendedBody(String repos) {
    return 'Automation for $repos is paused until an owner of the account resumes the installation on GitHub.';
  }

  @override
  String get repoAccessAutomationPausedTitle => 'Automation is paused';

  @override
  String repoAccessOwnerCannotSeeBody(String repos) {
    return 'The person accountable for this workspace\'s automation can no longer see $repos, so nothing runs there on their behalf.';
  }

  @override
  String repoAccessOwnerNotSignedInBody(String repos) {
    return 'The person accountable for this workspace\'s automation isn\'t signed in to the forge, so automation for $repos waits until they sign in.';
  }

  @override
  String repoAccessTransient(String repos) {
    return 'Couldn\'t check access to $repos. Retrying.';
  }

  @override
  String repoAccessAskAdmins(String admins) {
    return 'Ask $admins to fix this.';
  }

  @override
  String get repoAccessAskAnAdmin => 'Ask a workspace admin to fix this.';

  @override
  String hiddenReposSignIn(int count, String forge) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Sign in to $forge to see pull requests from $count more repositories',
      one: 'Sign in to $forge to see pull requests from 1 more repository',
    );
    return '$_temp0';
  }

  @override
  String hiddenReposNoForgeAccess(int count, String forge) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count repositories are hidden because your $forge account can\'t see them',
      one: '1 repository is hidden because your $forge account can\'t see it',
    );
    return '$_temp0';
  }

  @override
  String hiddenReposNoGrant(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count repositories are hidden because you don\'t have access to them in this workspace',
      one:
          '1 repository is hidden because you don\'t have access to it in this workspace',
    );
    return '$_temp0';
  }

  @override
  String hiddenReposChecking(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Checking your access to $count more repositories…',
      one: 'Checking your access to 1 more repository…',
    );
    return '$_temp0';
  }

  @override
  String get repoLinkAccessWarningsTitle =>
      'Linked, but automation can\'t reach everything yet';

  @override
  String get githubInstallOnAnotherOrganization =>
      'Install on another organization';

  @override
  String get forgeTokenEmailLabel => 'Atlassian account email';

  @override
  String get forgeTokenEmailInvalid =>
      'Enter the email address of your Atlassian account.';

  @override
  String get forgeTokenApiTokenLabel => 'API token';

  @override
  String get forgeTokenBitbucketHint =>
      'Bitbucket API tokens work together with the email of the Atlassian account that created them.';

  @override
  String get automationTokensTitle => 'Automation tokens';

  @override
  String get automationTokensRepoHint =>
      'Background work on GitLab and Bitbucket, such as pull request updates, AI review comments and merge requests nobody asked for, uses a bot access token, never a person\'s. A repository\'s own token wins over the workspace\'s.';

  @override
  String get automationTokensWorkspaceHint =>
      'Used for every GitLab or Bitbucket repository in this workspace that has no automation token of its own. Background work there shows as this token\'s bot.';

  @override
  String get automationTokenNone => 'No token. Automation is paused here.';

  @override
  String get automationTokenFromWorkspace => 'Uses the workspace\'s token';

  @override
  String automationTokenActsAs(String name) {
    return 'Acts as $name';
  }

  @override
  String get automationTokenStored => 'Access token added';

  @override
  String get automationTokenRejected =>
      'The forge refused this token. Replace it.';

  @override
  String automationTokenDialogTitle(String forge) {
    return '$forge automation token';
  }

  @override
  String get automationTokenGitLabHint =>
      'Paste a project or group access token. It needs read_api and read_repository; add api and write_repository for comments, merge requests and pushes. GitLab shows its work as the token\'s bot.';

  @override
  String get automationTokenBitbucketHint =>
      'Paste a repository, project or workspace access token with repository read, plus pull request write for comments and pull requests. Your own API token belongs under You → Profile, not here.';

  @override
  String automationTokenUnreadable(String repos) {
    return 'Token saved, but it can\'t read $repos. Automation there stays paused.';
  }

  @override
  String get automationTokenRemoveTitle => 'Remove automation token?';

  @override
  String get automationTokenRemoveBody =>
      'Automation that relies on this token pauses until another one is added.';

  @override
  String automationTokenWorkspaceTarget(String forge) {
    return 'Every $forge repository without its own token';
  }

  @override
  String repoAccessAutomationTokenMissingBody(String repos) {
    return 'No automation token can read $repos, so background work there is paused.';
  }

  @override
  String get settingsCommitsDescription =>
      'Commits from work you start carry your name. Choose who else is credited, and whether forges show your commits as verified.';

  @override
  String get settingsCommitAuthorshipSection => 'Authorship';

  @override
  String get settingsCommitAuthorshipYoursLabel => 'Work you start';

  @override
  String get settingsCommitAuthorshipYoursBody =>
      'You are the author and committer, under the email your forge verified for your sign-in. This covers chats with agents, pipelines you start and commits you make in the editor.';

  @override
  String get settingsCommitAuthorshipBotLabel => 'Automated runs';

  @override
  String get settingsCommitAuthorshipBotBody =>
      'Runs started by a schedule or a webhook commit as the bot, and are never signed.';

  @override
  String get settingsCommitAuthorshipSignInNote =>
      'Until you sign in to a forge in a workspace, your runs there commit as the bot.';

  @override
  String get settingsCoauthorCreditTitle =>
      'Credit Control Center as co-author';

  @override
  String get settingsCoauthorCreditDescription =>
      'Your commits name Control Center (@usectrl) as co-author, and automated runs you armed name you. When off, neither line is added.';

  @override
  String get settingsCoauthorCreditWorkspaceOverride =>
      'This workspace overrides your personal choice. Your preference is saved but does not apply here.';

  @override
  String get settingsCoauthorCreditLoading => 'Loading attribution settings…';

  @override
  String get settingsWorkspaceCoauthorCreditTitle => 'Co-author credit';

  @override
  String get settingsWorkspaceCoauthorCreditDescription =>
      'Whether commits carry co-author lines: Control Center on a member\'s own commits, and the members who armed an automated run on its commits. A choice here overrides each member\'s own.';

  @override
  String get settingsWorkspaceCoauthorCreditInherit =>
      'Use each member\'s preference';

  @override
  String get settingsWorkspaceCoauthorCreditAlways =>
      'Always add co-author credit';

  @override
  String get settingsWorkspaceCoauthorCreditNever =>
      'Never add co-author credit';

  @override
  String get settingsCommitSigningSection => 'Verified commits';

  @override
  String get settingsCommitSigningStatusOn => 'Signing';

  @override
  String get settingsCommitSigningStatusOff => 'Not signing';

  @override
  String get settingsCommitSigningIntro =>
      'This server can sign your commits with a key of your own, so GitHub and GitLab show them as verified. Nothing is signed until you create the key.';

  @override
  String get settingsCommitSigningCreate => 'Create signing key';

  @override
  String get settingsCommitSigningCreated =>
      'Signing key created. Add it to your forge account.';

  @override
  String get settingsCommitSigningPublicKeyLabel => 'Public key';

  @override
  String get settingsCommitSigningKeyCopied => 'Public key copied';

  @override
  String get settingsCommitSigningFingerprintLabel => 'Fingerprint';

  @override
  String get settingsCommitSigningCreatedLabel => 'Created';

  @override
  String get settingsCommitSigningAddTitle => 'Add it to your forge account';

  @override
  String get settingsCommitSigningAddDescription =>
      'A commit shows as verified only while you are also signed in to that forge in the workspace, so the forge vouches for your email.';

  @override
  String get settingsCommitSigningGitHubSteps =>
      'Settings → SSH and GPG keys → New SSH key. Set Key type to Signing Key.';

  @override
  String get settingsCommitSigningGitLabSteps =>
      'Preferences → SSH Keys. Set Usage type to Signing.';

  @override
  String get settingsCommitSigningBitbucketSteps =>
      'Commits on Bitbucket are not signed. Do not add this key to your Bitbucket account: an SSH key there is also a login.';

  @override
  String get settingsCommitSigningUnsupported => 'Not supported';

  @override
  String get settingsCommitSigningTrustTitle => 'What you are trusting';

  @override
  String get settingsCommitSigningTrustPrivate =>
      'The private key never leaves this server.';

  @override
  String get settingsCommitSigningTrustControl =>
      'Whoever controls this server can sign commits as you for as long as the key is on your forge account.';

  @override
  String get settingsCommitSigningTrustVerified =>
      'On GitHub, commits already shown as verified stay verified after you remove the key.';

  @override
  String get settingsCommitSigningDelete => 'Delete key';

  @override
  String get settingsCommitSigningDeleteTitle => 'Delete your signing key?';

  @override
  String get settingsCommitSigningDeleteBody =>
      'Your commits are unsigned from now on. The key stays on your forge accounts until you remove it there.';

  @override
  String get settingsCommitSigningDeleted => 'Signing key deleted';

  @override
  String settingsCommitSigningLoadFailed(String error) {
    return 'Could not load your signing key: $error';
  }

  @override
  String get accountProfileTitle => 'Profile';

  @override
  String get accountProfileDescription =>
      'Who you are in every workspace, and your own code hosting, ticketing, calendar and chat accounts.';

  @override
  String get accountSectionTitle => 'Account';

  @override
  String get accountSectionDescription =>
      'Your username and name follow you into every workspace. A workspace can show a different name or email: set that in Workspace → Profile & identity.';

  @override
  String accountLoadFailed(String error) {
    return 'Could not load your profile: $error';
  }

  @override
  String get accountDisplayNameHint =>
      'The name people see on your messages and reviews.';

  @override
  String get accountDisplayNameRequired => 'Enter a display name.';

  @override
  String get accountFieldCannotBeCleared =>
      'This can be changed but not removed.';

  @override
  String get accountAvatarLabel => 'Picture';

  @override
  String get accountAvatarHint =>
      'A link to a square image, starting with https://.';

  @override
  String get accountAvatarInvalid => 'Use a link that starts with https://.';

  @override
  String get usernameLabel => 'Username';

  @override
  String get usernameRule =>
      '2 to 32 lowercase letters, digits, dots, dashes or underscores. People mention you with it.';

  @override
  String get usernameAvailable => 'Available.';

  @override
  String usernameAvailableAs(String username) {
    return 'Available. It will be saved as $username.';
  }

  @override
  String get usernameInvalid =>
      'Use 2 to 32 lowercase letters, digits, “.”, “_” or “-”, starting and ending with a letter or digit.';

  @override
  String get usernameReserved => 'That username is reserved.';

  @override
  String get usernameTaken => 'That username is taken.';

  @override
  String get usernameCheckFailed =>
      'Could not check this name right now. You can still save; the server decides.';

  @override
  String get linkedAccountsTitle => 'Connected accounts';

  @override
  String get linkedAccountsIdentityProvider => 'Identity provider';

  @override
  String get linkedAccountStatusNeedsSignIn => 'Needs sign-in';

  @override
  String get linkedAccountStatusPaused => 'Paused';

  @override
  String get linkedAccountStatusUnreachable => 'Unreachable';

  @override
  String get ssoIdentityDescription =>
      'The identity provider your account signs in through. Whoever runs this server manages it.';

  @override
  String get settingsAccountsDescription =>
      'The accounts you connect for yourself. Control Center acts as you through them, and changing them affects only you.';

  @override
  String get accountReachServer => 'Used in every workspace on this server.';

  @override
  String accountReachWorkspace(String workspace) {
    return 'Used only in $workspace.';
  }

  @override
  String forgeReachGitHubOwnApp(String workspace) {
    return 'GitHub is used only in $workspace, which has its own sign-in apps. GitLab and Bitbucket are used in every workspace on this server.';
  }

  @override
  String get yourAccountLabel => 'Your account';

  @override
  String yourAccountEntry(String provider, String detail) {
    return '$provider: $detail';
  }

  @override
  String yourAccountLineSemantics(String status) {
    return 'Your account: $status. Opens You → Profile.';
  }

  @override
  String get yourForgeAccountNone => 'No code hosting account connected';

  @override
  String yourAccountNotConnected(String provider) {
    return 'No $provider account connected';
  }

  @override
  String yourChatAccountNotLinked(String provider) {
    return 'No $provider account linked';
  }

  @override
  String get demoUnavailableAccount =>
      'You are a temporary guest in the demo, so there is no account to change: no username, profile or connected accounts.';

  @override
  String get onboardingStepYou => 'You';

  @override
  String get onboardingYouTitle => 'Choose your username';

  @override
  String get onboardingYouSubtitle =>
      'Your username is how people mention you and how your work is labeled. You can change it and your display name later in Settings → You → Profile.';

  @override
  String get onboardingWorkspaceSubtitle =>
      'Name your first workspace: a project, a team or an initiative. You can add a logo now and link repositories later in Settings → Workspace → Repositories.';

  @override
  String get onboardingSandboxSubtitle =>
      'Agents run inside a sandbox, so they cannot touch the rest of your machine. You can skip this now and turn it on later in Settings → Server → Sandbox.';

  @override
  String get onboardingVoiceSubtitle =>
      'Pick a speech model and install it to dictate messages into the composer. Parakeet TDT v3, the recommended model, is fast and multilingual, and it runs on your server. You can skip this and turn it on later in Settings → Server → Voice & meeting models.';

  @override
  String signInErrorAccountAlreadyBound(String provider) {
    return 'This $provider account is already connected to another person on this server. Sign in with a different $provider account.';
  }

  @override
  String forgeTokenExpiresOn(String date) {
    return 'Token expires $date';
  }

  @override
  String forgeTokenExpiredOn(String date) {
    return 'Token expired $date. Paste a new one to keep working.';
  }

  @override
  String personTokenUnreachable(String forge) {
    return '$forge could not be reached to check this token. Try again in a moment.';
  }

  @override
  String personTokenRejected(String forge) {
    return '$forge does not accept this token. Check that you copied all of it and that it has not been revoked.';
  }

  @override
  String personTokenWrongKind(String forge) {
    return 'This is not a personal token. Paste a personal access token from your own $forge account, not a project, group, workspace or bot token.';
  }

  @override
  String personTokenNarrowScope(String scope) {
    return 'This token is missing the $scope scope, which reviewing and commenting need. Create one that has it.';
  }

  @override
  String get personTokenExpired =>
      'This token has expired. Create a new one and paste it here.';

  @override
  String get settingsCommitSigningTrustAgents =>
      'Agents you start can make commits signed as you, in any repository they work in. Deleting the key here stops that at once: runs already under way sign nothing further.';

  @override
  String connectRotateKeyFailed(String error) {
    return 'The key was not rotated, and nothing changed: $error Try again.';
  }

  @override
  String get noWorkspaceInviteTitle => 'You are not in a workspace yet';

  @override
  String get noWorkspaceInviteBody =>
      'A workspace admin has to invite you, or the server owner can create a workspace for you. It opens here as soon as you are added.';

  @override
  String noWorkspaceSignedInAs(String name) {
    return 'Signed in as $name';
  }

  @override
  String get noWorkspaceCheckAgain => 'Check again';

  @override
  String get noWorkspaceSignOut => 'Sign out';

  @override
  String get workspaceCreateOwnerOnly =>
      'Only the server owner can create workspaces. Ask them to create one, or ask a workspace admin to invite you.';

  @override
  String repoLinkNoWorkspaceToAddTo(String repo) {
    return '$repo is not in any of your workspaces, and you are not in a workspace to add it to. Ask a workspace admin to invite you.';
  }

  @override
  String get serverOwnerOnly => 'Only the server owner can do this';

  @override
  String get ideCodeServerOwnerOnlyHint =>
      'The full editor runs on the server\'s own machine, so only the server\'s owner can open it. You can still open and edit files from the Explorer.';

  @override
  String get terminalSandboxedBadge => 'Sandboxed';

  @override
  String get terminalSandboxedHint =>
      'Runs in a sandbox inside this workspace\'s folders, so some host tools and paths are not available here.';

  @override
  String get terminalHostShellOwnerOnly =>
      'The host shell runs on the server without a sandbox, so only the server owner can open one. A regular terminal runs in the sandbox.';

  @override
  String get terminalOutsideWorkspace =>
      'A terminal can only open inside this workspace\'s own folders.';

  @override
  String get environmentHostOwnerOnly =>
      'Only the server owner can save or approve an environment that runs on the server host. A workspace admin can use one that runs in a rig.';

  @override
  String get settingsCommitsNoHooks =>
      'Commits you make in the app\'s own editor run no Git hooks from the repository, as with git commit --no-verify: the server runs Git on its own host, in a tree that agents and pull requests can change.';

  @override
  String get mcpTokenDescription =>
      'MCP clients send this token with every request, as an Authorization: Bearer header. The server creates it on first start; you can rotate it but not remove it.';

  @override
  String get mcpShowToken => 'Show token';

  @override
  String get mcpHideToken => 'Hide token';

  @override
  String get mcpRotateToken => 'Rotate token';

  @override
  String get mcpRotateTokenTitle => 'Rotate the MCP token?';

  @override
  String get mcpRotateTokenBody =>
      'The server switches to a new token right away. Every MCP client still using the current one is refused until you give it the new one.';

  @override
  String get mcpTokenRotated =>
      'Token rotated. Give your MCP clients the new one.';

  @override
  String get mcpOwnerOnlyTitle => 'The MCP endpoint is for the server owner';

  @override
  String get mcpOwnerOnlyBody =>
      'Its token opens every tool on this server, so only the server owner can see it, rotate it, or start and stop the endpoint.';

  @override
  String get activityRotatedMcpToken => 'Rotated the MCP token';

  @override
  String get connectRotateKeyRetireFailedTitle =>
      'Connect could not retire the old key';

  @override
  String get connectRotateKeyForceBody =>
      'Nothing changed. If you rotate anyway, this server gets its new key, but the old identity stays usable at that Connect until its sign-ins expire.';

  @override
  String get connectRotateKeyAnyway => 'Rotate anyway';

  @override
  String get settingsAuditLog => 'Audit log';

  @override
  String get settingsAuditLogDescription =>
      'Who changed what, where and how it ended, across the server and every workspace you administer. Server operations record argument names, never their values.';

  @override
  String get auditLogNoAccessTitle => 'Admins only';

  @override
  String get auditLogNoAccess =>
      'The audit log covers the server and the workspaces you administer. You don\'t administer any workspace, so there\'s nothing to show.';

  @override
  String get auditLogSourceServer => 'Server';

  @override
  String get auditLogSourceWorkspace => 'Workspace';

  @override
  String get auditLogAddFilter => 'Filter';

  @override
  String get auditLogFilterOptionsHint => 'Filter…';

  @override
  String get auditLogFilterActor => 'Actor';

  @override
  String get auditLogFilterSource => 'Workspace';

  @override
  String get auditLogFilterOutcome => 'Outcome';

  @override
  String get auditLogFilterTime => 'Time';

  @override
  String auditLogFilterChip(String category, String values) {
    return '$category: $values';
  }

  @override
  String auditLogFilterChipMore(String values, int count) {
    return '$values +$count';
  }

  @override
  String get auditLogOutcomeOk => 'Succeeded';

  @override
  String get auditLogOutcomeDenied => 'Denied';

  @override
  String get auditLogOutcomeFailed => 'Failed';

  @override
  String get auditLogTimeAtOrAfter => 'On or after';

  @override
  String get auditLogTimeAfter => 'After';

  @override
  String get auditLogTimeBefore => 'Before';

  @override
  String get auditLogTimeAtOrBefore => 'On or before';

  @override
  String auditLogTimeChip(String operator, String time) {
    return 'Time $operator $time';
  }

  @override
  String get auditLogTimePresetHour => '1 hour ago';

  @override
  String get auditLogTimePresetDay => '24 hours ago';

  @override
  String get auditLogTimePresetWeek => '7 days ago';

  @override
  String get auditLogTimePresetMonth => '30 days ago';

  @override
  String get auditLogTimeExact => 'Exact time';

  @override
  String get auditLogTimeInvalid => 'Use YYYY-MM-DD, optionally with HH:MM';

  @override
  String get auditLogTimeAdd => 'Add';

  @override
  String repoAccessReplacedTitle(String repo) {
    return '$repo now points to a different repository';
  }

  @override
  String repoAccessReplacedBody(String forge) {
    return 'This path now points to a different repository on $forge. Relink it to keep using it.';
  }

  @override
  String get repoRelink => 'Relink';

  @override
  String repoRelinked(String repo) {
    return 'Relinked $repo.';
  }

  @override
  String get repoCodeRepoReplaced =>
      'This path now points to a different repository. A workspace admin has to relink it before it can be used.';

  @override
  String repoCodeForgeCannotRead(String forge) {
    return 'Your $forge account can\'t read this repository.';
  }

  @override
  String repoCodeForgeUnconfirmed(String forge) {
    return 'Couldn\'t confirm your $forge access. Try again.';
  }

  @override
  String get repoCodeForgeCannotReadUnnamed =>
      'Your forge account can\'t read this repository.';

  @override
  String get repoCodeForgeUnconfirmedUnnamed =>
      'Couldn\'t confirm your forge access. Try again.';

  @override
  String get repoPathHostPath =>
      'Only the server\'s owner can link a folder outside this workspace\'s storage.';

  @override
  String get repoPathMissing => 'Nothing exists at that path on the server.';

  @override
  String get repoPathDataDir =>
      'A repository can\'t point into the server\'s data folder.';

  @override
  String get repoPathWorkspaceRoot =>
      'A repository can\'t be the workspace\'s own folder.';

  @override
  String get repoPathOriginMismatch =>
      'That folder\'s origin is a different repository.';

  @override
  String repoGrantNeedsSignIn(String forge) {
    return 'Saved. They need to sign in to $forge before they can open this repository.';
  }

  @override
  String repoGrantCannotRead(String forge) {
    return 'Saved. Their $forge account can\'t read this repository yet, so it stays hidden from them.';
  }

  @override
  String repoGrantUnconfirmed(String forge) {
    return 'Saved. Couldn\'t confirm their $forge access right now.';
  }

  @override
  String repoLinkAskOwnerToAdd(String repo) {
    return '$repo is not linked in any of your workspaces. Ask the server owner to add it.';
  }

  @override
  String get reposEmptyAskOwner =>
      'The server owner adds repositories from the server\'s folders.';

  @override
  String get accountEmailUnconfirmedHint =>
      'Only you have entered this address. Single sign-on won\'t match it until the server\'s owner confirms it.';

  @override
  String get settingsServerPeople => 'People';

  @override
  String get settingsServerPeopleDescription =>
      'Everyone with an account on this server, and whether their email address is confirmed.';

  @override
  String get serverPeopleLabel => 'Accounts';

  @override
  String get serverPeopleOwnerOnly =>
      'Only the server\'s owner can see everyone\'s account and confirm email addresses.';

  @override
  String get serverPeopleEmailNotConfirmed => 'Email not confirmed';

  @override
  String get serverPeopleConfirmEmail => 'Confirm email';

  @override
  String serverPeopleConfirmEmailBody(String email, String name) {
    return 'Confirm that $email belongs to $name? Single sign-on will match this address to their account.';
  }

  @override
  String serverPeopleEmailConfirmed(String email) {
    return 'Confirmed $email.';
  }

  @override
  String get runSandboxUnavailableTitle =>
      'Agents need a sandbox on this server';

  @override
  String get runSandboxUnavailable =>
      'This server has no sandbox, so only its owner can run agents here. The owner can install the sandbox or turn sandboxing off for everyone.';

  @override
  String get repoPathIssueHostPath =>
      'This folder is outside the workspace\'s storage. Confirm that this server may use it.';

  @override
  String get repoPathIssueHostPathAskOwner =>
      'This folder is outside the workspace\'s storage. Only the server\'s owner can confirm it.';

  @override
  String get repoPathIssueMissing =>
      'Nothing exists at this path on the server anymore. Remove this repository and add it again from its current folder.';

  @override
  String get repoPathIssueUnusable =>
      'This folder can\'t be used as a repository. Remove it and add the repository from another folder.';

  @override
  String get repoPathConfirm => 'Confirm';

  @override
  String get repoPathConfirmAll => 'Confirm all';

  @override
  String repoPathConfirmAllTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count folders are outside the workspace\'s storage',
      one: '1 folder is outside the workspace\'s storage',
    );
    return '$_temp0';
  }

  @override
  String get repoPathConfirmAllBody =>
      'Confirm that this server may use them. Each repository is checked again with your access.';

  @override
  String repoCodeNeedsSignIn(String provider) {
    return 'Sign in to $provider to see this repository\'s code.';
  }

  @override
  String get repoCodeSignIn => 'Sign in';

  @override
  String get ideContentSearchFailed => 'Couldn\'t search in files';

  @override
  String get ideWorktreeFileUnavailable =>
      'This file isn\'t available in this worktree.';

  @override
  String get ideChangesLoadFailed => 'Couldn\'t load the changes';

  @override
  String repoCodeRepoReplacedOn(String forge) {
    return 'This path now points to a different repository on $forge. A workspace admin has to relink it before it can be used.';
  }

  @override
  String get backupRestoreServerOwnerOnly =>
      'Only the server owner can restore backups. You can still download them.';

  @override
  String get terminalReadOnlyBadge => 'Read-only';

  @override
  String get terminalReadOnlyHint =>
      'You can watch this terminal. Typing in it, resizing or stopping it needs write access to every repository in this conversation.';

  @override
  String get environmentOperateNeedsWrite =>
      'You can watch this environment. Starting, stopping or restarting it needs write access to every repository in this conversation.';

  @override
  String get environmentHostApprovalOwner =>
      'Runs on this server. Approve it to let it start.';

  @override
  String get environmentHostApprovalMember =>
      'Runs on this server. The server owner has to approve it before it can start.';

  @override
  String get environmentHostApprove => 'Approve';

  @override
  String get environmentHostApproveNeedsAdmin =>
      'Approve it as a workspace admin: only an admin\'s copy shows its secret values, and approving saves them back.';

  @override
  String get environmentHostUnapproved =>
      'The server owner hasn\'t approved this environment yet, so it can\'t run on this server.';

  @override
  String get environmentHostUnapprovedOwner =>
      'You haven\'t approved this environment yet. It runs on this server, so it starts once you approve its definition.';

  @override
  String get environmentHostApprovalReview => 'Review and approve';

  @override
  String spaceAccessNeedsSignIn(String provider) {
    return 'Sign in to $provider to open this space.';
  }

  @override
  String spaceAccessForgeCannotRead(String forge) {
    return 'Your $forge account can\'t read a repository this space uses.';
  }

  @override
  String get spaceAccessForgeCannotReadUnnamed =>
      'Your forge account can\'t read a repository this space uses.';

  @override
  String get spaceAccessNoGrant =>
      'You don\'t have read access to a repository this space uses. A workspace admin can grant it.';

  @override
  String get spaceAccessFailed => 'This space couldn\'t be opened.';

  @override
  String get contextExplorerRefused =>
      'The context breakdown isn\'t available in this session.';

  @override
  String get repoLinkForgeRemoteRequired =>
      'A linked repository needs both an owner and a repository name.';

  @override
  String get repoCodeNoReadGrant =>
      'You don\'t have read access to this repository. A workspace admin can grant it.';

  @override
  String get repoCodeNoWriteGrant =>
      'You can read this repository but not change it. A workspace admin can grant write access.';

  @override
  String get repoCodeNoReviewGrant =>
      'You can read this repository but not review it. A workspace admin can grant review access.';

  @override
  String get rigWatchOnlyBadge => 'Watch only';

  @override
  String get rigWatchOnlyHint =>
      'You can watch this machine. Driving it, forwarding its ports, pasting into it or dropping files on it needs write access to every repository in this space.';

  @override
  String get rigStartNeedsWrite =>
      'Starting a machine here needs write access to every repository in this space. A workspace admin can grant it.';

  @override
  String get rigViewRefused =>
      'You can\'t view this machine. It belongs to a space you don\'t have read access to.';

  @override
  String get rigPortsWatchOnly =>
      'Changing these ports needs write access to every repository in this space.';

  @override
  String get rigHolderOnly =>
      'Only the person this machine was opened for can drive it. It uses their own sign-ins.';

  @override
  String get rigHolderOnlyHint =>
      'You can watch this machine. It uses the sign-ins of the person it was opened for, so only they can drive it, forward its ports, paste into it or drop files on it.';

  @override
  String get refusalStorageBusy =>
      'The server\'s database is busy right now. Try again in a moment.';

  @override
  String get refusalStorageFull =>
      'The server is out of disk space, so nothing can be saved. The server owner has to free some up.';

  @override
  String get refusalStorageDamaged =>
      'This workspace\'s data is damaged. The server owner has to restore it from a backup.';

  @override
  String get refusalStorageReadOnly =>
      'This workspace is read-only until the server owner restores it from a backup, so changes can\'t be saved.';

  @override
  String get refusalStorageNewerSchema =>
      'This data was written by a newer version of the server. Update the server, then try again.';

  @override
  String get refusalStorageForeignFile =>
      'The server found a database file it didn\'t write. The server owner has to check the server\'s data folder.';

  @override
  String get refusalWorkspaceDeleted => 'This workspace was deleted.';

  @override
  String get refusalIdempotencyInProgress =>
      'This request is still being processed. Wait for it to finish, then check the result.';

  @override
  String get refusalImportMissingSource =>
      'There\'s no file at that path on the server. Nothing was replaced.';

  @override
  String get refusalImportDamaged =>
      'That file is damaged, so it can\'t be restored. Nothing was replaced.';

  @override
  String get refusalImportChecksumMismatch =>
      'That file doesn\'t match the checksum its backup recorded, so it may have been changed or damaged. Nothing was replaced.';

  @override
  String get refusalImportNewerSchema =>
      'That file was written by a newer version of the server. Update the server to restore it. Nothing was replaced.';

  @override
  String get refusalImportForeignFile =>
      'That file isn\'t a workspace database. Nothing was replaced.';

  @override
  String get refusalImportSchemaMismatch =>
      'That file couldn\'t be brought up to this server\'s format. Nothing was replaced.';

  @override
  String get refusalImportRouteConflict =>
      'That file holds links that belong to another workspace on this server, and restoring it would take them over. Nothing was replaced.';

  @override
  String get workspaceReadOnlyBannerTitle => 'This workspace is read-only';

  @override
  String get workspaceReadOnlyBannerBody =>
      'Its data failed an integrity check, so changes can\'t be saved. Everything is still readable. The server owner can restore it from a backup.';

  @override
  String get workspaceReadOnlyBannerOwnerBody =>
      'Its data failed an integrity check, so changes can\'t be saved. Everything is still readable. Restore it from a backup to make it writable again.';

  @override
  String get workspaceReadOnlyBannerAction => 'Open backups';

  @override
  String get serverNoticesLabel => 'Needs your attention';

  @override
  String get serverNoticeReadOnlyStatus => 'Read-only';

  @override
  String serverNoticeSince(String time) {
    return 'Since $time';
  }

  @override
  String get serverNoticeReadOnlyBody =>
      'Its database failed an integrity check, so it serves reads and refuses every change. Restore it from a backup in the lists below; its last good copy is kept until you do.';

  @override
  String get serverNoticeDetails => 'Details';

  @override
  String get backupSnapshotUnverified => 'Unverified';

  @override
  String get backupSnapshotUnverifiedNote =>
      'This snapshot can\'t be verified. It never finished, or it was taken before snapshots recorded checksums, so it can\'t restore the whole install. The workspace files it holds can still be restored one by one.';

  @override
  String get backupSnapshotLastGoodCopy => 'Last good copy';

  @override
  String get backupSnapshotLastGoodCopyNote =>
      'Kept because it holds the last good copy of a damaged workspace. Cleanup leaves it alone until that workspace is restored.';

  @override
  String get backupDeleteLastGoodCopyDescription =>
      'This is the last good copy of a damaged workspace. Delete it and there is nothing left to restore that workspace from.';

  @override
  String backupRestoreHeldBack(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count permissions were held back for your review. They\'re listed at the top of this page.',
      one:
          '1 permission was held back for your review. It\'s listed at the top of this page.',
    );
    return '$_temp0';
  }

  @override
  String get importHoldsLabel => 'Held back from restored copies';

  @override
  String get importHoldsExplainer =>
      'A restored copy can\'t grant anything on this server by itself. These permissions were in it: accept one to grant it again, or dismiss it to drop it.';

  @override
  String importHoldPolicyAllow(String action) {
    return 'Agents may do this without approval: $action';
  }

  @override
  String importHoldPolicyPrompt(String action) {
    return 'Agents may do this once a person approves: $action';
  }

  @override
  String importHoldCommand(String command) {
    return 'Run commands starting with $command';
  }

  @override
  String get importHoldScopeWorkspace => 'Everywhere in this workspace';

  @override
  String importHoldScopeSpace(String space) {
    return 'In space $space';
  }

  @override
  String importHoldScopeAgent(String agent) {
    return 'For agent $agent';
  }

  @override
  String importHoldSandboxExec(String path) {
    return 'Sandboxes may run $path';
  }

  @override
  String importHoldRepoWrite(String person, String repo) {
    return '$person may change $repo';
  }

  @override
  String importHoldRepoReview(String person, String repo) {
    return '$person may review pull requests in $repo';
  }

  @override
  String importHoldRepoOther(String person, String repo, String level) {
    return '$person gets $level access to $repo';
  }

  @override
  String importHoldMemberRole(String person, String role) {
    return '$person gets the $role role';
  }

  @override
  String importHoldInvite(String role) {
    return 'An open invite to join with the $role role';
  }

  @override
  String importHoldInviteWithRepos(int count, String role) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'An open invite to join with the $role role and review or write access to $count repositories',
      one:
          'An open invite to join with the $role role and review or write access to 1 repository',
    );
    return '$_temp0';
  }

  @override
  String get importHoldUnknown =>
      'A permission this version of the app can\'t describe';

  @override
  String importHoldRestoredAt(String time) {
    return 'Restored $time';
  }

  @override
  String get importHoldAccept => 'Accept';

  @override
  String get importHoldDismiss => 'Dismiss';

  @override
  String get importHoldAcceptTitle => 'Grant this permission?';

  @override
  String importHoldAcceptBody(String permission) {
    return '$permission\n\nAccepting grants this on the server right away.';
  }

  @override
  String get importHoldAccepted => 'Permission granted.';

  @override
  String get importHoldNotApplied =>
      'Nothing was granted: who or what it was for is no longer in this workspace.';

  @override
  String get mcpWorkspaceServers => 'Workspace MCP servers';

  @override
  String get mcpWorkspaceServersDescription =>
      'Every agent run in this workspace gets these servers\' tools, in Claude Code and the built-in harness alike. Control Center connects to each server and passes its tools through.';

  @override
  String get mcpWorkspaceServersAdminsOnly =>
      'Only workspace admins can see and change this workspace\'s MCP servers.';

  @override
  String get mcpWorkspaceServersUnavailable =>
      'Workspace MCP servers aren\'t available on the connected server.';

  @override
  String get mcpWorkspaceServersEmpty => 'No workspace MCP servers yet';

  @override
  String get mcpWorkspaceServersEmptyDescription =>
      'Add a server to give every agent run in this workspace its tools.';

  @override
  String get mcpAddServer => 'Add server';

  @override
  String get mcpStatusAwaitingApproval => 'Awaiting approval';

  @override
  String get mcpPublicAddressesOnly => 'Public addresses only';

  @override
  String get mcpApproveServer => 'Approve';

  @override
  String get mcpApprovalStdioOwner =>
      'This server runs a command on the server host, as the server\'s user. It won\'t start until you approve it.';

  @override
  String get mcpApprovalStdioMember =>
      'This server runs a command on the server host, so it won\'t start until the server owner approves it.';

  @override
  String get mcpApprovalRemoteOwner =>
      'This server can reach only public addresses. Approve it to let it reach the host\'s private network too, such as localhost and the local network.';

  @override
  String get mcpApprovalRemoteMember =>
      'This server can reach only public addresses until the server owner approves it.';

  @override
  String get mcpServersSettingsSubtitle =>
      'The built-in MCP server, and the MCP servers whose tools agent runs in this workspace get.';

  @override
  String get mcpPersonalServers => 'Your MCP servers';

  @override
  String get mcpPersonalServersDescription =>
      'Only you see these servers, and only the agent runs you start in this workspace get their tools.';

  @override
  String get mcpPersonalServersUnavailable =>
      'Your own MCP servers aren\'t available on the connected server.';

  @override
  String get mcpPersonalServersEmpty => 'No MCP servers of your own yet';

  @override
  String get mcpPersonalServersEmptyDescription =>
      'Add a server to give the runs you start in this workspace its tools.';

  @override
  String get mcpServerEditorPersonalOwner =>
      'Only the runs you start in this workspace use it. As the server owner, saving it approves it.';

  @override
  String get mcpServerEditorPersonalMember =>
      'Only the runs you start in this workspace use it. It can reach only public addresses.';

  @override
  String get mcpServerSignInNeeded => 'Sign in to use this server\'s tools.';

  @override
  String get mcpServerSignIn => 'Sign in';

  @override
  String mcpServerSignInTitle(String name) {
    return 'Sign in to $name';
  }

  @override
  String mcpServerSignInWrongCode(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tries left.',
      one: '1 try left.',
    );
    return 'That isn\'t the code your browser showed. $_temp0';
  }

  @override
  String get mcpServerSignInEnded =>
      'It took too long, was refused, or got too many wrong codes. Start again to get a new sign-in page.';

  @override
  String get mcpServerSignInStartAgain => 'Start again';

  @override
  String mcpServerSignedIn(String name) {
    return 'Signed in to $name.';
  }

  @override
  String get mcpRemoveServer => 'Remove server';

  @override
  String mcpRemoveServerTitle(String name) {
    return 'Remove $name?';
  }

  @override
  String get mcpRemoveServerBody =>
      'Agent runs lose this server\'s tools, and its stored secret values are deleted.';

  @override
  String mcpServerEnabledToggle(String name) {
    return 'Turn $name on or off';
  }

  @override
  String get mcpServerEditorAddTitle => 'Add MCP server';

  @override
  String mcpServerEditorEditTitle(String name) {
    return 'Edit $name';
  }

  @override
  String get mcpServerNameHelper =>
      'Letters, digits, hyphens and underscores. Agents see its tools under this name.';

  @override
  String get mcpServerNameInvalid =>
      'Use up to 24 letters, digits, hyphens or underscores, starting with a letter or digit.';

  @override
  String get mcpServerNameTaken => 'Another server here already has this name.';

  @override
  String get mcpServerTransportLabel => 'Transport';

  @override
  String get mcpServerTransportStdio => 'Command';

  @override
  String get mcpServerTransportHttp => 'HTTP';

  @override
  String get mcpServerTransportSse => 'SSE';

  @override
  String get mcpServerCommandLabel => 'Command';

  @override
  String get mcpServerCommandRequired => 'Enter the command to run.';

  @override
  String get mcpServerArgsLabel => 'Arguments';

  @override
  String get mcpServerArgsHelper => 'One argument per line.';

  @override
  String get mcpServerUrlLabel => 'URL';

  @override
  String get mcpServerUrlInvalid =>
      'Enter an http or https URL with no user name, password or #fragment.';

  @override
  String get mcpServerEnvLabel => 'Environment variables';

  @override
  String get mcpServerHeadersLabel => 'Headers';

  @override
  String get mcpServerOauthClientTitle => 'OAuth client';

  @override
  String get mcpServerOauthClientDescription =>
      'Only for a server that signs in no client but one registered with it in advance. Leave it empty and Control Center registers itself.';

  @override
  String get mcpServerOauthClientSecretStored =>
      'A secret is stored. Enter a new one to replace it.';

  @override
  String get mcpServerOauthClientInvalid =>
      'Enter a client id with no spaces. A client secret needs a client id.';

  @override
  String get mcpServerRegistrationRefused =>
      'This server only signs in clients registered with it in advance. Edit the server and enter an OAuth client id.';

  @override
  String get mcpServerSecretsDescription =>
      'Values are stored as secrets and never shown again.';

  @override
  String get mcpServerHeadersExample =>
      'For example, an Authorization header with a bearer token.';

  @override
  String get mcpServerEnvAdd => 'Add variable';

  @override
  String get mcpServerHeaderAdd => 'Add header';

  @override
  String get mcpServerSecretValueHint => 'Value';

  @override
  String get mcpServerSecretNewValueHint => 'New value';

  @override
  String get mcpServerSecretReplace => 'Replace value';

  @override
  String get mcpServerSecretUndo => 'Undo';

  @override
  String get mcpServerSecretRemovedOnSave => 'Removed on save';

  @override
  String mcpServerEnvNameInvalid(String name) {
    return '$name isn\'t a valid variable name. Use letters, digits and underscores, not starting with a digit.';
  }

  @override
  String mcpServerHeaderNameInvalid(String name) {
    return '$name can\'t be set. Use a valid header name the connection doesn\'t manage itself.';
  }

  @override
  String get mcpServerTransportDropsValues =>
      'Changing the transport removes the stored values.';

  @override
  String get mcpServerEnabledDescription =>
      'When off, the server isn\'t started and agents don\'t see its tools.';

  @override
  String get mcpServerEditorStdioMember =>
      'It runs on the server host, so it won\'t start until the server owner approves it. Changing how it starts asks for approval again.';

  @override
  String get mcpServerEditorRemoteMember =>
      'It reaches only public addresses until the server owner approves it. Changing how it connects asks for approval again.';

  @override
  String get mcpServerEditorStdioOwner =>
      'It runs on the server host as the server\'s user. Saving approves it.';

  @override
  String get mcpServerEditorRemoteOwner =>
      'Saving approves it to reach the host\'s private network too.';

  @override
  String get mcpServerRefusedInvalid =>
      'Control Center couldn\'t save this server. Check its settings and try again.';

  @override
  String get mcpServerNotFound =>
      'This server no longer exists. Someone may have removed it.';

  @override
  String get scriptToolCalls => 'Tool calls';

  @override
  String scriptCallCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count calls',
      one: '1 call',
    );
    return '$_temp0';
  }

  @override
  String scriptCallsRunning(int count) {
    return '$count running';
  }

  @override
  String scriptCallsOk(int count) {
    return '$count ok';
  }

  @override
  String scriptCallsFailed(int count) {
    return '$count failed';
  }

  @override
  String scriptCallsDenied(int count) {
    return '$count denied';
  }

  @override
  String scriptCallsCancelled(int count) {
    return '$count cancelled';
  }

  @override
  String scriptCallsQueued(int count) {
    return '$count queued';
  }

  @override
  String scriptCallsSkipped(int count) {
    return '$count skipped';
  }

  @override
  String get scriptStepQueued => 'Queued';

  @override
  String get scriptStepSkipped => 'Skipped';

  @override
  String get scriptGroupLoop => 'Loop';

  @override
  String get scriptGroupEach => 'For each';

  @override
  String get scriptGroupParallel => 'In parallel';

  @override
  String get scriptGroupFunction => 'Function';

  @override
  String scriptCallsHidden(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Show $count more calls',
      one: 'Show 1 more call',
    );
    return '$_temp0';
  }

  @override
  String get scriptCallsUnplaced => 'Calls not placed in the script';

  @override
  String get scriptToolComputed => 'Tool';

  @override
  String scriptStepSemantics(String subject, String state) {
    return '$subject, $state';
  }

  @override
  String get scriptSourceLabel => 'Script';

  @override
  String scriptSourceLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lines',
      one: '1 line',
    );
    return '$_temp0';
  }

  @override
  String get scriptStateRunning => 'Running';

  @override
  String get scriptStateCompleted => 'Completed';

  @override
  String get scriptStateFailed => 'Failed';

  @override
  String get scriptStateTimedOut => 'Timed out';

  @override
  String get scriptStateCancelled => 'Cancelled';

  @override
  String get scriptStateMemoryExceeded => 'Out of memory';

  @override
  String get scriptStateOutputExceeded => 'Too much output';

  @override
  String get scriptStateSandboxError => 'Sandbox error';

  @override
  String get scriptStateRefused => 'Refused';

  @override
  String get transcriptToolDenied => 'Denied';

  @override
  String get transcriptStatusRunningScript => 'Running a script…';

  @override
  String get scriptOriginLine => 'From a script the agent is running';

  @override
  String get scriptOriginShow => 'Show script';

  @override
  String get codeModeTitle => 'Code mode';

  @override
  String get codeModeSubtitle =>
      'Agents can write a short script that calls their tools instead of calling them one at a time.';

  @override
  String get codeModeUnavailable => 'Unavailable';

  @override
  String codeModeUnavailableNote(String reason) {
    return 'This server can\'t run scripts, so agents here call their tools one at a time. The server says: $reason';
  }

  @override
  String get codeModeNoReason => 'no reason was given.';

  @override
  String get codeModeViewExecutions => 'View code executions';

  @override
  String get codeModeLimitsLabel => 'Limits';

  @override
  String get codeModeLimitsSubtitle =>
      'How long and how far one script may go. The defaults suit most workspaces.';

  @override
  String get codeModeLimitsDisclosure => 'Adjust limits';

  @override
  String get codeModeLimitsAtDefaults => 'Defaults';

  @override
  String codeModeLimitsChangedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count changed',
      one: '1 changed',
    );
    return '$_temp0';
  }

  @override
  String get codeModeLimitsUseDefaults => 'Use defaults';

  @override
  String get codeModeLimitWallClock => 'Time per script';

  @override
  String get codeModeLimitWallClockHelp =>
      'Time spent waiting for a person doesn\'t count.';

  @override
  String get codeModeLimitCpu => 'Processor time';

  @override
  String get codeModeLimitCpuHelp => 'Time the script itself spends computing.';

  @override
  String get codeModeLimitHeap => 'Memory';

  @override
  String get codeModeLimitHeapHelp =>
      'Memory the script may use while it runs.';

  @override
  String get codeModeLimitNestedCalls => 'Tool calls per script';

  @override
  String get codeModeLimitNestedCallsHelp =>
      'Calls past this are refused and the script is told why.';

  @override
  String get codeModeLimitInFlight => 'Calls at once';

  @override
  String get codeModeLimitInFlightHelp =>
      'Calls a script may have running at the same time.';

  @override
  String get codeModeLimitOutputTokens => 'Output the agent reads';

  @override
  String get codeModeLimitOutputTokensHelp =>
      'Longer output is shortened; the agent can read the rest on request.';

  @override
  String codeModeLimitRange(String defaultValue, String min, String max) {
    return 'Default $defaultValue. From $min to $max.';
  }

  @override
  String codeModeLimitOutOfRange(String min, String max) {
    return 'Enter a whole number from $min to $max.';
  }

  @override
  String get codeModeSuffixSeconds => 's';

  @override
  String get codeModeSuffixMebibytes => 'MiB';

  @override
  String get codeModeSuffixCalls => 'calls';

  @override
  String get codeModeSuffixTokens => 'tokens';

  @override
  String codeModeServerCap(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'This server runs at most $count scripts at a time, across every workspace.',
      one:
          'This server runs at most 1 script at a time, across every workspace.',
    );
    return '$_temp0';
  }

  @override
  String codeModeUnitMilliseconds(String value) {
    return '$value ms';
  }

  @override
  String codeModeUnitSeconds(String value) {
    return '$value s';
  }

  @override
  String codeModeUnitMinutesSeconds(String minutes, String seconds) {
    return '$minutes min $seconds s';
  }

  @override
  String get codeModeRefusedLimitUnknown =>
      'The server doesn\'t know one of these limits.';

  @override
  String get codeModeRefusedLimitOutOfRange =>
      'One of these limits is outside what the server allows.';

  @override
  String get codeModeRefusedUnknownSetting =>
      'The server didn\'t recognise that setting.';

  @override
  String get runsPageTitle => 'Runs';

  @override
  String get runsPageSubtitle =>
      'Every agent run in this workspace, newest first: what it ran on, how it ended and its logs.';

  @override
  String get runsFilterSpace => 'Space';

  @override
  String get runsFilterConversation => 'Conversation';

  @override
  String get runsFilterRole => 'Role';

  @override
  String runsFilterChildrenOf(String title) {
    return 'Children of $title';
  }

  @override
  String get runsFilterModel => 'Model';

  @override
  String get runsFilterStatus => 'Status';

  @override
  String get runsFilterEndReason => 'How it ended';

  @override
  String get runsFilterAll => 'All';

  @override
  String get runsFilterClear => 'Clear filters';

  @override
  String get runsEmpty => 'No runs match';

  @override
  String get runsEmptyDescription =>
      'Runs appear here as soon as an agent starts working.';

  @override
  String get runsLoadOlder => 'Load older runs';

  @override
  String get runsAllLoaded => 'No older runs';

  @override
  String runsLoadOlderFailed(String reason) {
    return 'Older runs could not be loaded: $reason';
  }

  @override
  String runsRowLabel(String conversation, String status, String started) {
    return 'Run in $conversation, $status, started $started';
  }

  @override
  String get runsDurationRunning => 'Running';

  @override
  String get runEndCompleted => 'Completed';

  @override
  String get runEndError => 'Failed';

  @override
  String get runEndStoppedByUser => 'Stopped by a person';

  @override
  String get runEndBudget => 'Budget reached';

  @override
  String get runEndSilence => 'Went silent';

  @override
  String get runEndUsageLimit => 'Usage limit';

  @override
  String get runEndServerStopped => 'Server stopped';

  @override
  String get runEndArchived => 'Stopped: its conversation was archived';

  @override
  String get runDetailBack => 'All runs';

  @override
  String get runDetailNotFound => 'This run is not available';

  @override
  String get runDetailStarted => 'Started';

  @override
  String get runDetailEnded => 'Ended';

  @override
  String get runDetailDuration => 'Duration';

  @override
  String get runDetailModel => 'Model';

  @override
  String get runDetailEndReason => 'How it ended';

  @override
  String get runDetailConversation => 'Conversation';

  @override
  String get runDetailOpenConversation => 'Open conversation';

  @override
  String get runDetailError => 'Error';

  @override
  String get runDetailSummary => 'Summary';

  @override
  String get runDetailParent => 'Started by';

  @override
  String get runDetailChildren => 'Runs it started';

  @override
  String get runDetailTranscript => 'Transcript';

  @override
  String get runDetailRawLog => 'Raw log';

  @override
  String get runDetailLogPath => 'Log file';

  @override
  String get runDetailCopyLogPath => 'Copy log path';

  @override
  String get runDetailNoLog => 'This run wrote no log';

  @override
  String get runDetailLogTrimmed => 'Older lines were trimmed by the server';

  @override
  String get runDetailLogFailed => 'The log could not be read';

  @override
  String get runDetailRecord => 'Run';

  @override
  String get agentsPanelViewLogs => 'View logs';

  @override
  String get observabilityRunsButton => 'Runs';

  @override
  String get paletteRuns => 'Agent runs';

  @override
  String get codeExecutionsTitle => 'Code executions';

  @override
  String get codeExecutionsSubtitle =>
      'Scripts agents ran in this workspace, with every tool call they made.';

  @override
  String get codeExecutionsEmpty => 'No scripts have run here yet.';

  @override
  String get codeExecutionsEmptyFiltered => 'No scripts match these filters.';

  @override
  String get codeExecutionsStatusFilter => 'Outcome';

  @override
  String get codeExecutionsAllOutcomes => 'All outcomes';

  @override
  String codeExecutionsOutcomeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count outcomes',
      one: '1 outcome',
    );
    return '$_temp0';
  }

  @override
  String get codeExecutionsScopeRun => 'Scripts from one run';

  @override
  String get codeExecutionsScopeConversation => 'Scripts from one conversation';

  @override
  String get codeExecutionsShowAll => 'Show all';

  @override
  String get codeExecutionUntitled => 'Untitled script';

  @override
  String get codeExecutionRecord => 'Record';

  @override
  String get codeExecutionBackToList => 'Back to code executions';

  @override
  String get codeExecutionNotFound =>
      'This code execution isn\'t in this workspace. It may have been removed with its run.';

  @override
  String get codeExecutionRefusedSpace =>
      'This script ran in a space you can\'t open, so its record stays hidden.';

  @override
  String get codeExecutionOpenRecord => 'Open record';

  @override
  String get codeExecutionFactStarted => 'Started';

  @override
  String get codeExecutionFactDuration => 'Took';

  @override
  String get codeExecutionFactCalls => 'Tool calls';

  @override
  String get codeExecutionFactSurface => 'Ran through';

  @override
  String get codeExecutionSurfaceHarness => 'Built-in agent';

  @override
  String get codeExecutionSurfaceMcp => 'External agent';

  @override
  String get codeExecutionFactCpu => 'Processor time';

  @override
  String get codeExecutionFactMemory => 'Peak memory';

  @override
  String get codeExecutionOpenConversation => 'Open conversation';

  @override
  String get codeExecutionRunScripts => 'Scripts in this run';

  @override
  String get codeExecutionScript => 'Script';

  @override
  String get codeExecutionConsole => 'Console';

  @override
  String get codeExecutionOutputTruncated =>
      'The output was cut to fit what is kept.';

  @override
  String get codeExecutionNoPayload =>
      'The script and its output are no longer kept.';

  @override
  String codeExecutionCallsHeading(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tool calls',
      one: '1 tool call',
      zero: 'Tool calls',
    );
    return '$_temp0';
  }

  @override
  String get codeExecutionNoCalls => 'The script called no tools.';

  @override
  String get codeExecutionCallCompleted => 'Completed';

  @override
  String get codeExecutionCallFailed => 'Failed';

  @override
  String get codeExecutionCallDenied => 'Denied';

  @override
  String get codeExecutionCallCancelled => 'Cancelled';

  @override
  String get codeExecutionCallTimedOut => 'Timed out';

  @override
  String get codeExecutionCallUnknownTool => 'Unknown tool';

  @override
  String get codeExecutionCallInvalidArgs => 'Invalid arguments';

  @override
  String get codeExecutionGateAllowed => 'Allowed';

  @override
  String get codeExecutionGateApproved => 'Approved by a person';

  @override
  String get codeExecutionGateDenied => 'Denied';

  @override
  String get codeExecutionGateNotReached => 'Not checked';

  @override
  String codeExecutionCallWaited(String duration) {
    return 'Waited $duration for a person';
  }

  @override
  String get codeExecutionCallArguments => 'Arguments';

  @override
  String get codeExecutionCallResult => 'Result';

  @override
  String codeExecutionCallResultSize(String size) {
    return 'Returned $size';
  }

  @override
  String codeExecutionBytes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bytes',
      one: '1 byte',
    );
    return '$_temp0';
  }

  @override
  String get codeExecutionEndedScriptError =>
      'The script threw an error and nothing caught it.';

  @override
  String codeExecutionEndedScriptErrorNamed(String name) {
    return 'The script threw $name and nothing caught it.';
  }

  @override
  String get codeExecutionEndedStalled =>
      'The script waited on something that could never finish.';

  @override
  String get codeExecutionEndedCpu => 'The script used up its processor time.';

  @override
  String get codeExecutionEndedHeap => 'The script reached its memory limit.';

  @override
  String get codeExecutionEndedOutput =>
      'The script wrote more output than a script may.';

  @override
  String get codeExecutionEndedDeadline => 'The script ran out of time.';

  @override
  String get codeExecutionEndedCancelled =>
      'The script was cancelled before it finished.';

  @override
  String get codeExecutionEndedShutdown =>
      'The server shut down while the script ran.';

  @override
  String get codeExecutionEndedServerStopped =>
      'The server stopped while the script ran. The record was closed when the server started again.';

  @override
  String get codeExecutionEndedInternal =>
      'The program that runs scripts failed on its own.';

  @override
  String get codeExecutionEndedStart =>
      'The program that runs scripts could not start.';

  @override
  String get codeExecutionEndedLockdown =>
      'The program that runs scripts could not lock itself down, so the script did not run.';

  @override
  String get codeExecutionEndedExited =>
      'The program that runs scripts stopped before the script finished.';

  @override
  String get codeExecutionEndedRunnerBrokeRules =>
      'The program that runs scripts broke the rules it runs under and was stopped.';

  @override
  String get codeExecutionEndedUnresponsive =>
      'The program that runs scripts stopped responding and was stopped.';

  @override
  String get codeExecutionEndedHostError =>
      'The server failed while running the script.';

  @override
  String get codeExecutionRunningNote =>
      'Still running. Its tool calls appear here as they finish, and its outcome when it ends.';

  @override
  String codeModeServerWorkspaceShare(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'One workspace\'s scripts use at most $count of them.',
      one: 'One workspace\'s scripts use at most 1 of them.',
    );
    return '$_temp0';
  }

  @override
  String get wakeOriginGoal => 'Goal';

  @override
  String get wakeOriginGoalCheck => 'Goal check';

  @override
  String get wakeOriginGoalReview => 'Goal review';

  @override
  String get wakeOriginSchedule => 'Schedule';

  @override
  String get wakeOriginWatch => 'Watch';

  @override
  String wakeOriginReplyFrom(String source, String agent) {
    String _temp0 = intl.Intl.selectLogic(source, {
      'parent': 'Reply from the parent conversation',
      'other': 'Reply from $agent',
    });
    return '$_temp0';
  }

  @override
  String get wakeOriginReply => 'Reply';

  @override
  String wakeOriginMessageFrom(String source, String agent) {
    String _temp0 = intl.Intl.selectLogic(source, {
      'parent': 'Message from the parent conversation',
      'other': 'Message from $agent',
    });
    return '$_temp0';
  }

  @override
  String get wakeOriginMessage => 'Message';

  @override
  String wakeOriginWorkFinishedBy(String source, String agent) {
    String _temp0 = intl.Intl.selectLogic(source, {
      'parent': 'Finished work from the parent conversation',
      'other': 'Finished work from $agent',
    });
    return '$_temp0';
  }

  @override
  String get wakeOriginWorkFinished => 'Finished work';

  @override
  String get wakeOriginLimitReset => 'Limit reset';

  @override
  String get wakeOriginRecovery => 'Recovery';

  @override
  String get wakeOriginAssignment => 'Assignment';

  @override
  String get wakeOriginPipelineStep => 'Pipeline step';

  @override
  String get wakeOriginImprovementReview => 'Improvement review';

  @override
  String get wakeKindStopped => 'Held because a person stopped the run.';

  @override
  String get wakeKindAttempts => 'Delivery failed three times.';

  @override
  String get wakeKindAgentDeleted => 'The conversation no longer exists.';

  @override
  String get wakeKindAgentNotDispatchable =>
      'The child conversation was closed.';

  @override
  String get wakeKindConversationArchived => 'The conversation is archived.';

  @override
  String get wakeKindPersonRemoved =>
      'The person it acts for left the workspace.';

  @override
  String get wakeKindBudgetBlocked => 'A budget blocks a run.';

  @override
  String get wakeKindTakeOver => 'A person has taken over the worktree.';

  @override
  String get wakeKindRateCapConversation =>
      'This conversation started 30 runs from wakes in the last hour.';

  @override
  String get wakeKindRateCapWorkspace =>
      'This workspace started 300 runs from wakes in the last hour.';

  @override
  String get wakeKindLiveRunNoInput =>
      'The agent\'s live run here takes no input.';

  @override
  String get wakeKindLiveRunOtherOptions =>
      'The agent\'s live run here runs differently, so this starts its own run after it.';

  @override
  String get wakeKindLiveRunOtherPerson =>
      'The agent\'s live run here acts for someone else, so this starts its own run after it.';

  @override
  String get wakeKindDispatchRefused => 'The run could not start.';

  @override
  String get wakeKindSandboxUnavailable =>
      'No sandbox is available for a read-only run.';

  @override
  String get wakeKindReadOnlyUnavailable =>
      'This agent\'s backend cannot keep a run read-only.';

  @override
  String get wakeKindServerStopped => 'A server restart stopped the run.';

  @override
  String get wakeKindServerRestarted =>
      'The server restarted during a person\'s run.';

  @override
  String get wakeKindGuardFailed => 'A check before delivery failed.';

  @override
  String get wakeKindLimit =>
      'Waiting for the provider\'s usage limit to reset.';

  @override
  String get wakeKindLimitRunLive =>
      'Waiting for the run at the usage limit to end.';

  @override
  String get wakeKindWakeMissed => 'Missed while the server was down.';

  @override
  String get wakeKindPipelineRunEnded => 'Its pipeline run ended.';

  @override
  String get wakeKindGoalEnded => 'Its goal ended.';

  @override
  String get wakeKindGoalBudgetExhausted => 'Its goal used its budget.';

  @override
  String get wakeKindGoalReviewStale =>
      'The goal changed since this review was asked for.';

  @override
  String get wakeKindGoalPaused => 'Its goal is paused.';

  @override
  String get wakeKindGoalHeld => 'Its goal is on hold.';

  @override
  String get wakeKindGoalStopped => 'Its goal was stopped.';

  @override
  String get wakeKindAskSettled =>
      'The question it answers was already settled.';

  @override
  String get wakeKindRuleEnded => 'Its schedule ended.';

  @override
  String get wakeKindUnknown => 'For a reason this version doesn\'t name:';

  @override
  String wakeStripHeader(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count wakes waiting',
      one: '1 wake waiting',
    );
    return '$_temp0';
  }

  @override
  String wakeStripDue(String time) {
    return 'Due $time';
  }

  @override
  String get wakeStripDueNow => 'Due now';

  @override
  String get wakeStripHeld => 'Held';

  @override
  String wakeStripExpires(String time) {
    return 'Expires $time';
  }

  @override
  String wakeStripAttempt(int attempt) {
    return 'Attempt $attempt';
  }

  @override
  String get wakeStripCancel => 'Cancel wake';

  @override
  String get wakeStripDeliverNow => 'Deliver now';

  @override
  String get wakeStripResume => 'Resume';

  @override
  String get wakeStripDismiss => 'Dismiss';

  @override
  String get wakeStripResumeAll => 'Resume all';

  @override
  String get wakeStripResumeOnlyTheirs =>
      'Only the person whose run this is can resume it.';

  @override
  String get wakeReceiptStarted => 'Started a run.';

  @override
  String get wakeReceiptPushed => 'Handed to the live run.';

  @override
  String wakeReceiptWaiting(String reason) {
    return 'Still waiting. $reason';
  }

  @override
  String wakeReceiptSkipped(String reason) {
    return 'Not delivered. $reason';
  }

  @override
  String get wakeReceiptDuplicate => 'Already delivered.';

  @override
  String wakeReleased(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Resumed $count wakes.',
      one: 'Resumed 1 wake.',
      zero: 'Nothing was resumed.',
    );
    return '$_temp0';
  }

  @override
  String get wakeRefusalNotYours =>
      'This wake acts for another person. Only they can deliver or resume it.';

  @override
  String get wakeRefusalSettled => 'This wake has already settled.';

  @override
  String heldSteeringHeader(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count held messages',
      one: '1 held message',
    );
    return '$_temp0';
  }

  @override
  String get heldSteeringResume => 'Send held messages';

  @override
  String get heldSteeringDelete => 'Delete held message';

  @override
  String heldSteeringReleased(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Sent $count held messages.',
      one: 'Sent 1 held message.',
      zero: 'Nothing was held.',
    );
    return '$_temp0';
  }

  @override
  String workFeedWoke(int count, String who, String agent) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.selectLogic(who, {
      'checker': 'Woke the checker for $countString waiting items',
      'unnamed':
          'Woke this conversation\'s agent for $countString waiting items',
      'other': 'Woke $agent for $countString waiting items',
    });
    String _temp1 = intl.Intl.selectLogic(who, {
      'checker': 'Woke the checker',
      'unnamed': 'Woke this conversation\'s agent',
      'other': 'Woke $agent',
    });
    String _temp2 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$_temp0',
      one: '$_temp1',
    );
    return '$_temp2';
  }

  @override
  String workFeedWakeSkipped(String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'checker': 'A wake for the checker was not delivered.',
      'unnamed': 'A wake for this conversation\'s agent was not delivered.',
      'other': 'A wake for $agent was not delivered.',
    });
    return '$_temp0';
  }

  @override
  String workFeedWakeMissed(String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'checker': 'A wake for the checker was missed while the server was down.',
      'unnamed':
          'A wake for this conversation\'s agent was missed while the server was down.',
      'other': 'A wake for $agent was missed while the server was down.',
    });
    return '$_temp0';
  }

  @override
  String workFeedScheduleCreated(String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'unnamed': 'Schedule set for this conversation\'s agent.',
      'other': 'Schedule set for $agent.',
    });
    return '$_temp0';
  }

  @override
  String workFeedScheduleEnded(String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'unnamed': 'The schedule for this conversation\'s agent ended.',
      'other': 'The schedule for $agent ended.',
    });
    return '$_temp0';
  }

  @override
  String get workFeedOpenSchedule => 'Open schedule';

  @override
  String workFeedNoteFromAgent(String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'unnamed':
          'This conversation\'s agent left this note for itself, in its own words:',
      'other': '$agent left this note for itself, in its own words:',
    });
    return '$_temp0';
  }

  @override
  String get workFeedNoteFromPerson => 'A reminder a person set:';

  @override
  String workFeedLimitParkHeld(String provider, String time) {
    return 'Paused at $provider\'s usage limit. The limit resets at $time.';
  }

  @override
  String workFeedLimitParkPending(String provider, String time) {
    return 'Paused at $provider\'s usage limit. Resumes at $time.';
  }

  @override
  String workFeedLimitParkResumed(String provider) {
    return 'Resumed after $provider\'s usage limit.';
  }

  @override
  String workFeedLimitParkGone(String provider) {
    return 'No longer waiting at $provider\'s usage limit.';
  }

  @override
  String get workFeedLimitParkResume => 'Resume';

  @override
  String get workFeedLimitParkCancel => 'Cancel';

  @override
  String workFeedStillInFlight(String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'unnamed': 'State handed to this conversation\'s agent after compaction',
      'other': 'State handed to $agent after compaction',
    });
    return '$_temp0';
  }

  @override
  String get workFeedShowDetails => 'Show details';

  @override
  String get workFeedHideDetails => 'Hide details';

  @override
  String get workFeedCommandRefused => 'The command was refused.';

  @override
  String get wakeRuleEndFired => 'It ran its one time.';

  @override
  String get wakeRuleEndExpired => 'It reached its end date.';

  @override
  String get wakeRuleEndRunCap => 'It used its runs.';

  @override
  String get wakeRuleEndCostCap => 'It reached its cost cap.';

  @override
  String get wakeRuleEndGoalEnded => 'Its goal ended.';

  @override
  String get wakeRuleEndCancelled => 'It was cancelled.';

  @override
  String get wakeRuleEndMemberRemoved => 'Its person left the workspace.';

  @override
  String get wakeRuleEndInvalidRow => 'Its stored settings could not be read.';

  @override
  String get wakeRuleRefusalIntervalTooShort =>
      'The interval is too short. Pick a longer one.';

  @override
  String get wakeRuleRefusalTooSoon =>
      'That time is too soon. Pick a later one.';

  @override
  String get wakeRuleRefusalLineageEnded =>
      'This chain of wakes has used its runs or its time.';

  @override
  String get wakeRuleRefusalWatchTargetUnreadable =>
      'You can\'t read what this would watch.';

  @override
  String get wakeRuleRefusalExpiryRequired =>
      'Give it an end, for example --days 3.';

  @override
  String get wakeRuleRefusalLimitReached =>
      'This conversation already has as many schedules as it may.';

  @override
  String get wakeRuleRefusalInvalidWhen => 'The time can\'t be read.';

  @override
  String get wakeRuleRefusalNoteTooLong => 'The note is too long.';

  @override
  String get wakeRuleRefusalExpiryTooLong => 'The end is too far away.';

  @override
  String get wakeRuleRefusalLimitOutOfRange =>
      'A run, day or budget limit is out of range.';

  @override
  String get wakeRuleRefusalNextOutsideLoop =>
      'Only a loop can pick its own next time.';

  @override
  String get wakeRuleRefusalWatchRefused => 'That can\'t be watched.';

  @override
  String get wakeRuleRefusalRuleEnded => 'That schedule has already ended.';

  @override
  String get wakeRuleRefusalNotYours =>
      'That schedule belongs to someone else.';

  @override
  String get workRefusalUnknown => 'The server refused this:';

  @override
  String get goalRefusalAlreadyActive =>
      'This conversation already has an active goal.';

  @override
  String get goalRefusalNotInReview => 'This goal is not waiting for review.';

  @override
  String get goalRefusalEvidenceIncomplete =>
      'The goal\'s evidence is incomplete.';

  @override
  String get goalRefusalClaimPending =>
      'A claim that it is done is still being checked.';

  @override
  String get goalRefusalNotActiveSegment => 'This goal has no segment running.';

  @override
  String get goalRefusalNotYours =>
      'Only the person who started this goal can do that.';

  @override
  String get goalRefusalNotPaused => 'Pause the goal first.';

  @override
  String get goalRefusalContractInvalid =>
      'The goal\'s contract can\'t be read.';

  @override
  String get goalRefusalCommandInvalid => 'This /goal command can\'t be read.';

  @override
  String goalCardWorking(int segment) {
    return 'Working · segment $segment';
  }

  @override
  String get goalCardWaiting => 'Waiting for its next wake';

  @override
  String get goalCardVerifying => 'Checking whether it is done';

  @override
  String goalCardLimitUntil(String time) {
    return 'Paused at the usage limit · resumes $time';
  }

  @override
  String get goalCardLimit => 'Paused at the usage limit';

  @override
  String get goalCardPerson => 'Needs a person';

  @override
  String get goalCardByPerson => 'Paused by a person';

  @override
  String get goalCardNeedsReview =>
      'Waiting for review: it says it is done, and nothing confirmed it';

  @override
  String goalCardSegments(int run, int max) {
    return 'Segment $run of $max';
  }

  @override
  String goalCardSegmentsNoCap(int run) {
    return 'Segment $run';
  }

  @override
  String goalCardMoney(String spent, String cap) {
    return '$spent of $cap';
  }

  @override
  String goalCardTimeLeft(String time) {
    return '$time left';
  }

  @override
  String get goalCardOverdue => 'Past its deadline';

  @override
  String get goalCardDoneMeans => 'Done means';

  @override
  String get goalCardChecks => 'Checks';

  @override
  String get goalCardCheckPassed => 'Passed';

  @override
  String goalCardCheckFailed(int code) {
    return 'Failed · exit $code';
  }

  @override
  String get goalCardCheckTimedOut => 'Timed out';

  @override
  String get goalCardCheckNotRerun => 'Not rerun: nothing changed';

  @override
  String get goalCardCheckBroken => 'Cannot run';

  @override
  String get goalCardCheckNotRun => 'Not run yet';

  @override
  String get goalCardCriterionMet => 'Met';

  @override
  String get goalCardCriterionUnmet => 'Not met';

  @override
  String get goalCardCriterionCannotTell => 'Can\'t tell';

  @override
  String get goalCardVerdictPass => 'Last check: done';

  @override
  String get goalCardVerdictFail => 'Last check: not done';

  @override
  String get goalCardVerdictCannotVerify => 'Last check: couldn\'t tell';

  @override
  String get goalCardConcerns => 'Concerns';

  @override
  String goalCardVerifiedBy(String agent) {
    return 'Verified by $agent';
  }

  @override
  String get goalCardVerifiedBySelf =>
      'Verified by itself (no separate checker)';

  @override
  String get goalCardClosedByPerson =>
      'Closed by a person without a passing check';

  @override
  String get goalCardNoMachineCheck => 'No machine check';

  @override
  String get goalCardAddCheck => 'Add a check';

  @override
  String get goalCardOpen => 'Open goal';

  @override
  String get goalCardApprove => 'Approve completion';

  @override
  String get goalCardApproveTitle => 'Close this goal as done?';

  @override
  String get goalCardApproveBody =>
      'No check confirmed it. You close it on your own word, and the goal records that a person closed it unverified.';

  @override
  String get goalCardApproveConfirm => 'Close as done';

  @override
  String get goalCardResumeNotYours =>
      'Resuming it or raising its budget belongs to whoever started it.';

  @override
  String get goalHoldDetailStalled => 'No progress in its last segments.';

  @override
  String get goalHoldDetailStalledWaiting =>
      'Waiting, after segments without progress.';

  @override
  String get goalHoldDetailVerificationFailed => 'The last check failed.';

  @override
  String get goalHoldDetailCannotVerify =>
      'The checker couldn\'t tell whether it is done.';

  @override
  String get goalHoldDetailSandboxUnavailable =>
      'No sandbox is available to run its checks.';

  @override
  String get goalHoldDetailCheckerUnavailable =>
      'Its checker agent is unavailable. Pick another checker, then resume.';

  @override
  String get goalHoldDetailCheckBroken => 'This check can\'t run:';

  @override
  String get goalHoldDetailWakeSkipped => 'Its wake was not delivered.';

  @override
  String get goalHoldDetailClaimPending =>
      'Its claim that it is done waits for a check.';

  @override
  String get goalHoldDetailUnanswered =>
      'A question or approval request to a person went unanswered.';

  @override
  String get goalHoldDetailLimitParks =>
      'It hit usage limits too often. Look it over, then resume.';

  @override
  String get goalHoldDetailInput =>
      'Waiting for an answer in the conversation.';

  @override
  String get slashHintGoal =>
      'Work toward a goal until it is done. Flags: --check, --checker, --fresh, --unattended';

  @override
  String get slashHintLoop =>
      'Repeat a task, every interval or at the agent\'s pace';

  @override
  String get slashHintSchedule =>
      'Run a task later: in 2h, at 09:00 or on a cron';

  @override
  String get slashHintRefine =>
      'Review this conversation\'s work and propose improvements';

  @override
  String get notifGoalCompleted => 'Goal done';

  @override
  String get notifGoalFailed => 'Goal failed';

  @override
  String get notifGoalCancelled => 'Goal cancelled';

  @override
  String get notifGoalBudgetExhausted => 'Goal used its budget';

  @override
  String get notifGoalNeedsReview => 'A goal waits for your review';

  @override
  String get notifGoalNeedsPerson => 'A goal needs you';

  @override
  String get notifGoalOnHold => 'A goal is on hold';

  @override
  String get notifWakeRuleEnded => 'A schedule ended';

  @override
  String notifWaitingDigest(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count things wait for you',
      one: '1 thing waits for you',
    );
    return '$_temp0';
  }

  @override
  String notifImprovementProposed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count improvements were proposed',
      one: 'An improvement was proposed',
    );
    return '$_temp0';
  }

  @override
  String get notifPipelineRunHeld => 'A pipeline run is held at its budget';

  @override
  String notifPipelineRunHeldBody(String spent, String cap) {
    return 'Spent $spent of $cap';
  }

  @override
  String get inboxGoalNeedsReview => 'Goal waits for review';

  @override
  String get inboxGoalNeedsPerson => 'Goal needs you';

  @override
  String get inboxImprovementProposed => 'Improvement proposed';

  @override
  String get improvementRefusalAlreadyDecided =>
      'Someone already decided on this proposal.';

  @override
  String get improvementRefusalCampaignRequired =>
      'This change has not passed an evaluation against the current skill, or the skill changed after it was measured. Run the evaluation again.';

  @override
  String get improvementRefusalChangedSince =>
      'The target changed since this was proposed. Reject it and let the agent propose again.';

  @override
  String get improvementRefusalTargetMissing =>
      'What this proposal changes no longer exists.';

  @override
  String get improvementRefusalCampaignState =>
      'The evaluation can\'t start or finish in its current state.';

  @override
  String get improvementRefusalReviewCooldown =>
      'This conversation was reviewed recently. Try again later.';

  @override
  String get improvementRefusalAdminRequired =>
      'Only a workspace admin can decide on this proposal.';

  @override
  String get improvementKindMemoryFact => 'Memory fact';

  @override
  String get improvementKindPolicy => 'Policy';

  @override
  String get improvementKindSkillEdit => 'Skill change';

  @override
  String get improvementKindSkillNew => 'New skill';

  @override
  String get improvementScopeRepository => 'This repository';

  @override
  String get improvementScopeWorkspace => 'The whole workspace';

  @override
  String get improvementStatusProposed => 'Proposed';

  @override
  String get improvementStatusAccepted => 'Accepted';

  @override
  String get improvementStatusRejected => 'Rejected';

  @override
  String get improvementStatusRolledBack => 'Rolled back';

  @override
  String get improvementStatusExpired => 'Expired';

  @override
  String get improvementOperationAdd => 'Adds';

  @override
  String get improvementOperationReplace => 'Replaces';

  @override
  String get improvementOperationRemove => 'Removes';

  @override
  String scheduleTriggerOnce(String time) {
    return 'Once, $time';
  }

  @override
  String scheduleTriggerEvery(String interval) {
    return 'Every $interval';
  }

  @override
  String scheduleTriggerCron(String cron, String zone) {
    return 'On the schedule $cron ($zone)';
  }

  @override
  String get scheduleTriggerSelfPaced =>
      'When the agent chooses, 1 to 60 minutes apart';

  @override
  String get scheduleTriggerPrChecks =>
      'When the pull request\'s checks finish';

  @override
  String scheduleTriggerPrChecksOf(String pr) {
    return 'When the checks of $pr finish';
  }

  @override
  String get scheduleTriggerPrReview =>
      'When the pull request gets a review or reply';

  @override
  String scheduleTriggerPrReviewOf(String pr) {
    return 'When $pr gets a review or reply';
  }

  @override
  String get scheduleTriggerPrMerged => 'When the pull request merges';

  @override
  String scheduleTriggerPrMergedOf(String pr) {
    return 'When $pr merges';
  }

  @override
  String get scheduleTriggerEnvironment =>
      'When a task of the environment exits or it becomes ready';

  @override
  String scheduleTriggerTicket(String id) {
    return 'When ticket $id settles';
  }

  @override
  String scheduleTriggerPipelineRun(String id) {
    return 'When pipeline run $id ends';
  }

  @override
  String get goalNextWaiting => 'It continues when what it waits for arrives.';

  @override
  String get goalNextVerifying =>
      'When the checks and the review finish, it completes or keeps working.';

  @override
  String get goalNextLimit => 'It resumes when the usage limit resets.';

  @override
  String get goalNextPerson =>
      'It continues once someone answers its question or approval request.';

  @override
  String get goalNextByPerson => 'It stays paused until someone resumes it.';

  @override
  String get goalNextNeedsReview =>
      'Approve it as done, or resume it to keep working.';

  @override
  String get goalNextWorking =>
      'It keeps working, one segment at a time, until it is done or reaches a limit.';

  @override
  String get goalContractAddCheck => 'Add check';

  @override
  String goalContractChecksFull(int max) {
    return 'A goal has at most $max checks.';
  }

  @override
  String goalContractChecksCount(int count, int max) {
    return '$count of $max checks';
  }

  @override
  String get goalContractCheckTaskHint => 'Environment task name, such as test';

  @override
  String get goalContractCheckCommandHint => 'Command, such as make test';

  @override
  String get goalContractCheckWhere => 'Where it runs';

  @override
  String get goalContractCheckInWorktree => 'In the worktree';

  @override
  String get goalContractCheckInEnvironment => 'Environment task';

  @override
  String get goalContractSecondsSuffix => 's';

  @override
  String goalContractTimeoutRange(int max) {
    return '1 to $max seconds';
  }

  @override
  String get goalContractRemoveCheck => 'Remove check';

  @override
  String get goalContractDoneMeans => 'Done means';

  @override
  String get goalContractDoneMeansHelp =>
      'Each criterion is one thing a reviewer can confirm.';

  @override
  String get goalContractCriterionHint =>
      'The release notes list every merged change';

  @override
  String goalContractCriterionTooLong(int max) {
    return 'At most $max characters.';
  }

  @override
  String get goalContractRemoveCriterion => 'Remove criterion';

  @override
  String get goalContractAddCriterion => 'Add criterion';

  @override
  String goalContractCriteriaFull(int max) {
    return 'A goal has at most $max criteria.';
  }

  @override
  String goalContractCriteriaCount(int count, int max) {
    return '$count of $max criteria';
  }

  @override
  String get goalContractChecks => 'Checks';

  @override
  String get goalContractChecksHelp =>
      'The server runs these when the agent says it is done. A goal without a check relies on review alone.';

  @override
  String get goalContractBoundaries => 'Boundaries';

  @override
  String get goalContractBoundariesHint => 'Don\'t change the public API';

  @override
  String get goalContractStopWhen => 'Stop and ask when';

  @override
  String get goalContractStopWhenHint => 'A migration would drop data';

  @override
  String get goalContractEditTitle => 'Edit what done means';

  @override
  String get goalCheckerLabel => 'Checker';

  @override
  String get goalCheckerNone => 'No separate checker';

  @override
  String get goalCheckerNoneWeaker =>
      'Without a separate checker the agent reviews its own work, which catches less.';

  @override
  String goalCheckerRecommend(String agent) {
    return 'For example $agent: a checker on a different provider is less likely to share the same blind spots.';
  }

  @override
  String get goalCheckerRecommendGeneric =>
      'A checker on a different provider from the goal agent is less likely to share its blind spots.';

  @override
  String raiseCapSpentOf(String spent, String cap) {
    return 'Spent $spent of $cap.';
  }

  @override
  String get raiseCapNewCap => 'New cap in dollars';

  @override
  String raiseCapMustExceed(String cap) {
    return 'Enter more than $cap.';
  }

  @override
  String get raiseCapConfirm => 'Raise cap';

  @override
  String goalPursuedBy(String agent) {
    return 'Pursued by $agent';
  }

  @override
  String get goalOpenConversation => 'Open the conversation';

  @override
  String goalStarted(String time) {
    return 'Started $time';
  }

  @override
  String get goalStopTitle => 'Stop this goal?';

  @override
  String get goalStopBody =>
      'The agent stops working on it for good. Its work so far stays in the conversation.';

  @override
  String get goalRaiseBudgetTitle => 'Raise the budget and resume';

  @override
  String get goalRaiseBudgetAction => 'Raise budget';

  @override
  String get goalSectionNow => 'Now';

  @override
  String get goalFactSegments => 'Segments';

  @override
  String get goalFactMoney => 'Spent';

  @override
  String get goalFactDeadline => 'Deadline';

  @override
  String get goalFactNoProgress => 'No progress';

  @override
  String get goalNoDeadline => 'None';

  @override
  String goalDeadlineWithLeft(String time, String left) {
    return '$time, $left left';
  }

  @override
  String goalNoProgressCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'The last $count segments made no progress',
      one: 'The last segment made no progress',
    );
    return '$_temp0';
  }

  @override
  String get goalObjective => 'Objective';

  @override
  String get goalSectionContract => 'What done means';

  @override
  String get goalContractPauseFirst =>
      'Pause the goal to change what done means or who checks it.';

  @override
  String get goalContractEdit => 'Edit';

  @override
  String get goalCheckerChange => 'Change checker';

  @override
  String get goalContractNone =>
      'Nothing written down yet. The agent decides when it is done.';

  @override
  String get goalCheckerSelf =>
      'No separate checker: the agent verifies its own work.';

  @override
  String goalCheckerIs(String agent) {
    return 'Checked by $agent';
  }

  @override
  String goalCheckWorktree(int seconds) {
    return 'In the worktree, up to $seconds s';
  }

  @override
  String goalCheckEnvironmentTask(int seconds) {
    return 'Environment task, up to $seconds s';
  }

  @override
  String get goalSectionVerification => 'Verification';

  @override
  String get goalNotVerifiedYet =>
      'Not verified yet. The agent has not said it is done.';

  @override
  String goalVerificationRound(int round, int total, String time) {
    return 'Round $round of $total, $time';
  }

  @override
  String get goalVerificationClaim => 'What the agent claims';

  @override
  String get goalCheckOutputTail => 'Output (last lines)';

  @override
  String goalCheckExitCode(int code) {
    return 'Passed · exit $code';
  }

  @override
  String get goalVerificationReview => 'Review';

  @override
  String get goalVerificationNoVerdict => 'No review yet.';

  @override
  String goalVerdictItem(String criterion, String state) {
    return '$criterion · $state';
  }

  @override
  String get goalSectionSchedules => 'Schedules and wakes';

  @override
  String get goalNoSchedules => 'No schedule or pending wake.';

  @override
  String get goalPendingWakes => 'Pending wakes';

  @override
  String workListGroup(String label, int count) {
    return '$label · $count';
  }

  @override
  String get goalNotFound =>
      'This goal doesn\'t exist, or it is in a space you can\'t open.';

  @override
  String get scheduleStatusActive => 'Active';

  @override
  String get scheduleStatusPaused => 'Paused';

  @override
  String get scheduleStatusEnded => 'Ended';

  @override
  String get scheduleWhenBusySkip => 'Skips a fire while the agent is busy';

  @override
  String get scheduleWhenBusyQueue => 'Waits until the agent is free';

  @override
  String get scheduleDeliverRun => 'Starts a run';

  @override
  String get scheduleDeliverNotify => 'Only notifies';

  @override
  String get scheduleNew => 'New schedule';

  @override
  String get schedulesEmpty => 'No schedules or watches';

  @override
  String get schedulesEmptyHint =>
      'Agents set them with /loop and /schedule, or you can create one.';

  @override
  String scheduleOwnedBy(String name) {
    return 'Owner: $name';
  }

  @override
  String scheduleRunsSkips(int runs, int skips) {
    String _temp0 = intl.Intl.pluralLogic(
      runs,
      locale: localeName,
      other: '$runs runs',
      one: '1 run',
    );
    String _temp1 = intl.Intl.pluralLogic(
      skips,
      locale: localeName,
      other: '$skips skips',
      one: '1 skip',
      zero: 'no skips',
    );
    return '$_temp0, $_temp1';
  }

  @override
  String scheduleExpires(String time) {
    return 'Ends $time';
  }

  @override
  String scheduleHeldSince(String time) {
    return 'Held since $time: the conversation was stopped. A message there, or resuming its held wakes, lets it run.';
  }

  @override
  String scheduleNextFires(String times) {
    return 'Next: $times';
  }

  @override
  String get schedulesTitle => 'Schedules';

  @override
  String get schedulesSubtitle =>
      'Schedules, loops and watches that wake agents.';

  @override
  String get scheduleWhenLabel => 'When it fires';

  @override
  String get scheduleWhenEvery => 'Repeatedly, every…';

  @override
  String get scheduleWhenCron => 'On a cron schedule';

  @override
  String get scheduleWhenOnceIn => 'Once, after…';

  @override
  String get scheduleWhenOnceAt => 'Once, at the next…';

  @override
  String get scheduleDurationLabel => 'Interval';

  @override
  String get scheduleDurationHelp =>
      'Use s, m, h or d, such as 30m or 1h30m. Repeats are at least 60 s apart.';

  @override
  String get scheduleDurationInvalid =>
      'This isn\'t a duration, such as 30m or 2h.';

  @override
  String get scheduleHour => 'Hour';

  @override
  String get scheduleMinute => 'Minute';

  @override
  String get scheduleCronLabel => 'Cron (minute hour day month weekday)';

  @override
  String get scheduleCronInvalid => 'This isn\'t a five-field cron that fires.';

  @override
  String get scheduleTimeInvalid =>
      'This isn\'t a time ahead, such as 09:00 or 2026-11-21T09:00Z.';

  @override
  String scheduleDaysRange(int max) {
    return '1 to $max days.';
  }

  @override
  String scheduleOptionUnknown(String option) {
    return '$option isn\'t an option.';
  }

  @override
  String get scheduleLimits => 'Limits';

  @override
  String get schedulePresetWeekdays => 'Weekdays at 09:00';

  @override
  String get schedulePresetDaily => 'Every day at 09:00';

  @override
  String get schedulePresetHourly => 'Every hour, on the hour';

  @override
  String get scheduleZoneLabel => 'Time zone';

  @override
  String get scheduleZoneHelp => 'Empty means the workspace\'s zone.';

  @override
  String get scheduleZoneInvalid =>
      'This isn\'t a time zone, such as Europe/Berlin.';

  @override
  String get scheduleCreateTitle => 'New schedule';

  @override
  String get scheduleSpaceLabel => 'Space';

  @override
  String get scheduleSpaceHint => 'Choose a space';

  @override
  String get scheduleConversationLabel => 'Conversation';

  @override
  String get scheduleConversationHint => 'Choose a conversation';

  @override
  String get scheduleNoteLabel => 'What each run starts from';

  @override
  String get scheduleNoteHint =>
      'Summarize what changed overnight and flag anything blocked.';

  @override
  String get scheduleExpiresInDays => 'Ends after (days)';

  @override
  String get scheduleExpiresInDaysHelp => 'Empty: 30 days, at most 365.';

  @override
  String get scheduleMaxRuns => 'Run cap';

  @override
  String scheduleMaxRunsHelp(int max) {
    return 'Empty: no cap, at most $max.';
  }

  @override
  String get scheduleCostCap => 'Cost cap (dollars)';

  @override
  String get scheduleCostCapHelp => 'Empty: the workspace\'s default.';

  @override
  String get scheduleWhenBusyLabel => 'If the agent is busy';

  @override
  String get scheduleWhenBusyDefault => 'The default for this kind';

  @override
  String get scheduleDeliverLabel => 'Each fire';

  @override
  String get scheduleCreate => 'Create schedule';

  @override
  String get scheduleExtendTitle => 'Extend this schedule';

  @override
  String scheduleExtendNow(String current, String latest) {
    return 'It ends $current. It can live until $latest at most.';
  }

  @override
  String get scheduleExtendDays => 'Add days';

  @override
  String scheduleExtendTooLong(String latest) {
    return 'It can end $latest at the latest.';
  }

  @override
  String scheduleMaxRunsRange(int max) {
    return '1 to $max runs.';
  }

  @override
  String scheduleCostCapRange(String max) {
    return 'At least 1 dollar and at most $max.';
  }

  @override
  String get scheduleExtend => 'Extend';

  @override
  String get scheduleRemoveTitle => 'Remove this schedule?';

  @override
  String get scheduleDeleteTitle => 'Delete this schedule?';

  @override
  String get scheduleRemoveBody =>
      'It disappears from the list. Its runs stay in the conversation.';

  @override
  String get scheduleDeleteBody =>
      'It stops firing for good. Its runs stay in the conversation.';

  @override
  String get scheduleRemove => 'Remove';

  @override
  String get scheduleDelete => 'Delete';

  @override
  String get scheduleOwnerOnly => 'Only its owner can resume or extend it.';

  @override
  String get schedulesBackToList => 'All schedules';

  @override
  String get scheduleNoteByAgent => 'Note, written by the agent';

  @override
  String get scheduleNoteByPerson => 'Note, written by a person';

  @override
  String scheduleNoteEditedBy(String name) {
    return 'Note, last edited by $name';
  }

  @override
  String get scheduleNoNote => 'No note.';

  @override
  String get schedulePause => 'Pause';

  @override
  String get scheduleResume => 'Resume';

  @override
  String get scheduleOpenChainRoot => 'Open the first schedule of this chain';

  @override
  String get scheduleSectionFacts => 'Details';

  @override
  String get scheduleFactConversation => 'In';

  @override
  String get scheduleConversationUnknown => 'A conversation you may not see';

  @override
  String get scheduleFactOwner => 'Owner';

  @override
  String get scheduleNoOwner => 'Nobody';

  @override
  String get scheduleFactNextFires => 'Next fires';

  @override
  String get scheduleFactNext => 'Next fire';

  @override
  String get scheduleFactHeld => 'Held';

  @override
  String get scheduleFactLast => 'Last fired';

  @override
  String get scheduleFactRuns => 'Runs';

  @override
  String scheduleRunsNoCap(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count runs, no cap',
      one: '1 run, no cap',
    );
    return '$_temp0';
  }

  @override
  String scheduleRunsOfCap(int count, int max) {
    return '$count of $max runs';
  }

  @override
  String get scheduleFactSkips => 'Skips';

  @override
  String scheduleSkips(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fires skipped',
      one: '1 fire skipped',
      zero: 'None',
    );
    return '$_temp0';
  }

  @override
  String get scheduleFactSpent => 'Spent';

  @override
  String get scheduleFactEnds => 'Ends';

  @override
  String get scheduleFactWhenBusy => 'If the agent is busy';

  @override
  String get scheduleFactDeliver => 'Each fire';

  @override
  String get scheduleFactChain => 'Chain';

  @override
  String scheduleChainLeft(int runs, String time) {
    String _temp0 = intl.Intl.pluralLogic(
      runs,
      locale: localeName,
      other: '$runs runs left',
      one: '1 run left',
    );
    return '$_temp0 in the chain, which ends $time';
  }

  @override
  String get scheduleFactCreated => 'Created';

  @override
  String get scheduleSectionHistory => 'Recent wakes and runs';

  @override
  String scheduleRunLine(String status, String cost) {
    return '$status · $cost';
  }

  @override
  String get scheduleRunPending => 'Waiting to start';

  @override
  String get scheduleRunRunning => 'Running';

  @override
  String get scheduleRunCompleted => 'Finished';

  @override
  String get scheduleRunFailed => 'Failed';

  @override
  String get scheduleNotFound =>
      'This schedule doesn\'t exist, or it is in a space you can\'t open.';

  @override
  String get improvementCampaignTitle => 'Run an evaluation';

  @override
  String improvementCampaignCost(int repetitions, String budget) {
    String _temp0 = intl.Intl.pluralLogic(
      repetitions,
      locale: localeName,
      other: 'Each task runs $repetitions times',
      one: 'Each task runs once',
    );
    return '$_temp0 with the current skill and with the change. It spends at most $budget, charged to this workspace.';
  }

  @override
  String get improvementCampaignCostUnknown =>
      'The evaluation runs the corpus with the current skill and with the change, up to the budget you set.';

  @override
  String get improvementCampaignUnavailable =>
      'Evaluations can\'t run on this server right now.';

  @override
  String get improvementCampaignCorpus => 'Corpus';

  @override
  String get improvementCampaignProvider => 'Provider';

  @override
  String get improvementCampaignModel => 'Model';

  @override
  String get improvementCampaignRepetitions => 'Runs per task';

  @override
  String get improvementCampaignBudget => 'Budget (dollars)';

  @override
  String improvementCampaignRange(int max) {
    return '1 to $max.';
  }

  @override
  String get improvementCampaignStart => 'Start evaluation';

  @override
  String get improvementRollbackTitle => 'Roll back this change?';

  @override
  String get improvementRollbackBody =>
      'The text it replaced comes back, as long as nobody changed it since.';

  @override
  String get improvementRollback => 'Roll back';

  @override
  String get improvementRolledBackDone => 'Rolled back.';

  @override
  String get improvementNeedsAdmin =>
      'Only a workspace admin can decide on this one: it changes a skill or a policy for the whole workspace.';

  @override
  String get improvementAdminDecides =>
      'As an admin, you decide on this one: it changes a skill or a policy for the whole workspace.';

  @override
  String get improvementNeedsCampaign =>
      'Run an evaluation that passes before accepting this skill change.';

  @override
  String get improvementsBackToList => 'All improvements';

  @override
  String improvementMetaKindScope(String kind, String scope) {
    return '$kind · $scope';
  }

  @override
  String get improvementAccept => 'Accept';

  @override
  String get improvementAcceptedDone => 'Accepted.';

  @override
  String get improvementReject => 'Reject';

  @override
  String get improvementRejectedDone => 'Rejected.';

  @override
  String get improvementRunEvaluation => 'Run evaluation';

  @override
  String get improvementSectionChange => 'What changes';

  @override
  String get improvementTarget => 'Target';

  @override
  String improvementScopeLine(String scope) {
    return 'Applies to: $scope';
  }

  @override
  String get improvementNewText => 'New text';

  @override
  String get improvementRemovedText => 'Removed text';

  @override
  String get improvementExpected => 'Expected effect';

  @override
  String get improvementSectionEvidence => 'Evidence and decision';

  @override
  String get improvementNoEvidence => 'No evidence attached.';

  @override
  String get improvementEvidenceRuns => 'Runs';

  @override
  String get improvementEvidenceMessages => 'Messages';

  @override
  String improvementOpenMessage(int index) {
    return 'Message $index';
  }

  @override
  String get improvementEvidenceChecks => 'Check results';

  @override
  String get improvementEvaluation => 'Evaluation';

  @override
  String get improvementCampaignNone => 'Not evaluated yet.';

  @override
  String get improvementCampaignRunning => 'The evaluation is running.';

  @override
  String get improvementCampaignPassed =>
      'The evaluation passed: it ran in full and the change solved at least as many runs as the current skill, which does not prove it is better. It can be accepted.';

  @override
  String get improvementCampaignFailed =>
      'The evaluation did not pass, or the skill changed after it was measured. Run it again, or reject the change.';

  @override
  String improvementDecided(String status, String name, String time) {
    return '$status by $name, $time';
  }

  @override
  String get improvementSomeone => 'someone';

  @override
  String improvementExpires(String time) {
    return 'Expires $time unless someone decides.';
  }

  @override
  String get improvementOpenApplied => 'Open what it changed';

  @override
  String get improvementsTitle => 'Improvements';

  @override
  String get improvementsSubtitle =>
      'Changes agents proposed to their memory, notes, policies and skills.';

  @override
  String get improvementsEmpty => 'No proposals';

  @override
  String get improvementsEmptyHint =>
      'Agents propose improvements after reviewing their work, for example with /refine.';

  @override
  String get improvementRowNeedsAdmin => 'An admin decides';

  @override
  String get improvementNotFound =>
      'This proposal doesn\'t exist, or it is in a space you can\'t open.';

  @override
  String get dispatchSettingsTitle => 'Schedules';

  @override
  String get dispatchLimitsLabel => 'Schedule limits';

  @override
  String get dispatchLimitsSubtitle =>
      'Caps on how many schedules and watches agents may hold, and their defaults.';

  @override
  String dispatchLimitRange(int max) {
    return '1 to $max';
  }

  @override
  String get dispatchLimitPerConversation => 'Per conversation';

  @override
  String get dispatchLimitPerConversationHelp =>
      'Active or paused schedules one conversation may hold.';

  @override
  String get dispatchLimitPerWorkspace => 'In the workspace';

  @override
  String get dispatchLimitPerWorkspaceHelp =>
      'Active or paused schedules in the whole workspace.';

  @override
  String get dispatchLimitCostCap => 'Default cost cap (dollars)';

  @override
  String get dispatchLimitCostCapHelp =>
      'What a schedule may spend in all when it sets no cap of its own.';

  @override
  String get dispatchLimitZone => 'Time zone';

  @override
  String get dispatchLimitZoneHelp =>
      'The zone a cron schedule is read in when it names none, and the zone of the daily digest.';

  @override
  String get dispatchUnattendedLabel => 'When nobody answers';

  @override
  String get dispatchUnattendedSubtitle =>
      'How long a run the server started waits on a person, and when the daily digest of what waits goes out.';

  @override
  String get dispatchUnattendedExpiry => 'Requests wait (hours)';

  @override
  String get dispatchUnattendedExpiryHelp =>
      'After this, an approval counts as denied and a question as unanswered. Goals set to assume answer their own questions after 10 minutes.';

  @override
  String dispatchUnattendedExpiryRange(int min, int max) {
    return '$min to $max hours';
  }

  @override
  String get dispatchDigestHour => 'Daily digest at (hour)';

  @override
  String dispatchDigestHourHelp(String zone) {
    return 'In $zone, the time zone above.';
  }

  @override
  String get dispatchDigestHourRange => '0 to 23';

  @override
  String get goalRecordCrumb => 'Goal';

  @override
  String get goalNodeNeedsObjective => 'Write the objective.';

  @override
  String get goalNodeContractInvalid =>
      'The contract has a field over its limit; it is not saved until fixed.';

  @override
  String get goalNodeBudget => 'Budget (dollars)';

  @override
  String get goalNodeBudgetHelp =>
      'The most the goal may spend. When it runs out, the goal holds for a person.';

  @override
  String goalNodeBudgetRange(int max) {
    return 'Required: more than 0, up to $max.';
  }

  @override
  String get goalNodeMaxRuns => 'Segment cap';

  @override
  String get goalNodeMaxRunsHelp =>
      'Optional. The most segments (agent runs) the goal may take.';

  @override
  String get goalNodeDeadline => 'Deadline (hours)';

  @override
  String get goalNodeDeadlineHelp =>
      'Optional. Hours from when the step starts the goal.';

  @override
  String goalNodeRange(int max) {
    return '1 to $max, or empty.';
  }

  @override
  String get goalNodeContract => 'Contract';

  @override
  String get goalNodeContractHelp =>
      'What done means: criteria the reviewer checks, and commands that must pass.';

  @override
  String get nodeConfigObjective => 'Objective';

  @override
  String pipelineRunGoalStep(String step) {
    return 'Step $step pursues a goal';
  }

  @override
  String get pipelineRunOpenGoal => 'Open goal';

  @override
  String get pipelineRunHeldBudget =>
      'This run is held: it reached its cost cap.';

  @override
  String pipelineRunHeldOther(String reason) {
    return 'This run is held ($reason).';
  }

  @override
  String pipelineRunHeldSpent(String spent, String cap) {
    return 'Spent $spent of $cap. Raise the cap and the run continues.';
  }

  @override
  String get pipelineRunRaiseCap => 'Raise cap';

  @override
  String get pipelineRunRaiseCapTitle => 'Raise the run\'s cost cap';

  @override
  String get pipelineRunCapRaised => 'Cap raised. The run continues shortly.';

  @override
  String get goalLaunchChecks => 'Checks';

  @override
  String get goalLaunchChecksHelp =>
      'Commands that must pass before the goal can finish. Optional.';

  @override
  String get goalLaunchFresh => 'Start each segment fresh';

  @override
  String get goalLaunchFreshHelp =>
      'Each run starts without the conversation\'s history, from the goal and its notes only.';

  @override
  String get goalLaunchAssume => 'Answer its own questions when nobody does';

  @override
  String get goalLaunchAssumeHelp =>
      'After 10 minutes without an answer, the agent states its assumption and goes on, if the stop conditions allow it.';

  @override
  String workFeedLimitParkOutcomeResumed(String provider, String time) {
    return 'Resumed at $time after $provider\'s usage limit.';
  }

  @override
  String workFeedLimitParkOutcomeCancelled(String provider, String time) {
    return 'Cancelled at $time. It did not resume after $provider\'s usage limit.';
  }

  @override
  String workFeedLimitParkOutcomeExpired(String provider, String time) {
    return 'Expired at $time without resuming after $provider\'s usage limit.';
  }

  @override
  String workFeedLimitParkOutcomeSkipped(String provider, String time) {
    return 'Not resumed after $provider\'s usage limit ($time).';
  }

  @override
  String workFeedCommandRefusedNamed(String command) {
    return 'The /$command command was refused.';
  }

  @override
  String get improvementRefusalQueued =>
      'A review of this conversation is already waiting to run.';

  @override
  String get workRefusalWakeQueueFull =>
      'Too many wakes already wait here. Try again once some have run.';

  @override
  String workFeedCapRaised(String person, String oldCap, String newCap) {
    return '$person raised the run\'s cap from $oldCap to $newCap.';
  }

  @override
  String get workFeedPersonUnknown => 'A person';

  @override
  String workFeedApplyIncomplete(String skill) {
    return 'An accepted change to the skill $skill could not be finished, because the skill changed meanwhile. The proposal was rolled back.';
  }

  @override
  String get workFeedOpenImprovement => 'Open improvement';

  @override
  String heldSteeringLimitHeader(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count messages held at the usage limit',
      one: '1 message held at the usage limit',
    );
    return '$_temp0';
  }

  @override
  String get heldSteeringLimitNote =>
      'These are sent when the person the run works for resumes it. If it is not resumed within 7 days of the reset, they are held for that person.';

  @override
  String get wakeKindRuleFolded =>
      'A later event of the same watch took its place.';

  @override
  String goalCardWaitingNext(String time) {
    return 'Waiting on what it set up · looks again by $time';
  }

  @override
  String raiseCapAtMost(String max) {
    return 'Enter at most $max.';
  }

  @override
  String raiseCapNowAt(String cap) {
    return 'The cap is now $cap.';
  }

  @override
  String get scheduleWakeReasonSchedule => 'Scheduled';

  @override
  String get scheduleWakeReasonWatch => 'Watch';

  @override
  String get scheduleWakeReasonLimitReset => 'After a usage limit';

  @override
  String get scheduleWakeStatePending => 'Waiting';

  @override
  String get scheduleWakeStateHeld => 'Held';

  @override
  String get scheduleWakeStateClaimed => 'Starting';

  @override
  String get scheduleWakeStateDelivered => 'Delivered';

  @override
  String get scheduleWakeStateSkipped => 'Skipped';

  @override
  String get scheduleWakeStateExpired => 'Expired';

  @override
  String get scheduleWakeStateCancelled => 'Cancelled';

  @override
  String scheduleWakeLine(String reason, String state) {
    return '$reason · $state';
  }

  @override
  String scheduleWakeExit(int code) {
    return 'exit $code';
  }

  @override
  String scheduleWakeEvents(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count events',
      one: '1 event',
    );
    return '$_temp0';
  }

  @override
  String get scheduleWakesNone => 'No wakes yet.';

  @override
  String get scheduleWakesOlder => 'Show older';

  @override
  String get improvementCandidateStaged =>
      'The proposed skill is stored as a separate revision. Evaluating it leaves the live skill unchanged; the skill changes only when the proposal is accepted.';

  @override
  String goalNextWaitingFallback(String time) {
    return 'It continues when what it waits for arrives, or looks again at $time if nothing does.';
  }

  @override
  String get steeringRefusalHeldByLimit =>
      'Messages a usage-limit pause holds can\'t be sent by hand while it waits.';

  @override
  String steeringRefusalHeldByLimitAt(String time) {
    return 'Messages a usage-limit pause holds can\'t be sent by hand while it waits. The limit resets at $time.';
  }

  @override
  String heldSteeringLimitResetsAt(String time) {
    return 'The limit resets at $time. These are sent when the person the run works for resumes it.';
  }

  @override
  String heldSteeringFromPerson(String name) {
    return 'From $name';
  }

  @override
  String get heldSteeringFromSomeoneElse => 'From someone else';

  @override
  String get heldSteeringOnlyWriterSends =>
      'Only the person who wrote a held message can send it.';

  @override
  String get steeringRefusalNotYours =>
      'These held messages are someone else\'s. Only the person who wrote one can send it.';

  @override
  String improvementEvaluationSolved(
    int pairedRuns,
    int candidateSolved,
    int baselineSolved,
  ) {
    String _temp0 = intl.Intl.pluralLogic(
      pairedRuns,
      locale: localeName,
      other: 'In $pairedRuns paired runs',
      one: 'In 1 paired run',
    );
    return '$_temp0, the change solved $candidateSolved and the current skill solved $baselineSolved.';
  }

  @override
  String improvementEvaluationWorse(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tasks did worse with the change.',
      one: '1 task did worse with the change.',
    );
    return '$_temp0';
  }

  @override
  String improvementEvaluationCostlier(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tasks cost more with the change.',
      one: '1 task cost more with the change.',
    );
    return '$_temp0';
  }

  @override
  String improvementEvaluationHarnessErrors(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count runs hit a harness error.',
      one: '1 run hit a harness error.',
    );
    return '$_temp0';
  }

  @override
  String get improvementEvaluationIncomplete =>
      'The evaluation did not run in full.';

  @override
  String workFeedLimitParkExpires(String time) {
    return 'Expires $time';
  }

  @override
  String workFeedSchedulePaused(String person, String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'unnamed': '$person paused the schedule for this conversation\'s agent.',
      'other': '$person paused the schedule for $agent.',
    });
    return '$_temp0';
  }

  @override
  String get goalCardApproveNotYours =>
      'Only the person who started the pipeline run can approve this goal\'s completion.';

  @override
  String get goalCardObjective => 'The objective';

  @override
  String scheduleSpentWithChain(String spent, String cap) {
    return '$spent of $cap, counting every schedule in its chain';
  }

  @override
  String get ccLoading => 'Loading';

  @override
  String get ccProgress => 'Progress';

  @override
  String get ccBreadcrumb => 'Breadcrumb';

  @override
  String get ccDialog => 'Dialog';

  @override
  String get ccResize => 'Resize';

  @override
  String ccUnverifiedLabel(String label) {
    return '$label (unverified)';
  }

  @override
  String prRowSelect(String title) {
    return 'Select $title';
  }

  @override
  String get prTableSelectAll => 'Select all pull requests';

  @override
  String get generalSectionWakes => 'Wakes';

  @override
  String wakeHeaderChip(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count wakes',
      one: '1 wake',
    );
    return '$_temp0';
  }

  @override
  String wakeHeaderChipHeld(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count held',
      one: '1 held',
    );
    return '$_temp0';
  }

  @override
  String wokeByLabel(String origin) {
    return 'Woke by $origin';
  }

  @override
  String turnFindingsSummary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count findings',
      one: '1 finding',
    );
    return '$_temp0';
  }

  @override
  String turnBugsSummary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bugs',
      one: '1 bug',
    );
    return '$_temp0';
  }

  @override
  String turnFindingsOpenCount(int count) {
    return '$count open';
  }

  @override
  String findingStatusByActor(String status, String actor) {
    return '$status by $actor';
  }

  @override
  String get documents => 'Documents';

  @override
  String get documentsRecent => 'Recent';

  @override
  String get documentsMine => 'My documents';

  @override
  String get documentsSharedWithMe => 'Shared with me';

  @override
  String get documentsRecentlyDeleted => 'Recently deleted';

  @override
  String get documentsViewRecentlyDeleted => 'View recently deleted documents';

  @override
  String get documentsNewDocument => 'New document';

  @override
  String get documentsNewCanvas => 'New canvas';

  @override
  String get documentsSearchHint => 'Search documents…';

  @override
  String get documentsEmptyTitle => 'No documents yet';

  @override
  String get documentsEmptySubtitle =>
      'Create a text document or canvas board, or ask an agent to draft one for you.';

  @override
  String get documentsEmptyTrash => 'No recently deleted documents';

  @override
  String get documentsPinned => 'Pinned';

  @override
  String get documentsAddPage => 'Add page';

  @override
  String get documentsUntitled => 'New document';

  @override
  String get documentsUntitledCanvas => 'New canvas';

  @override
  String get documentsSharedBadge => 'Shared';

  @override
  String get documentsWorkspaceSharedBadge => 'Workspace';

  @override
  String documentsChildCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pages',
      one: '1 page',
    );
    return '$_temp0';
  }

  @override
  String get documentMoveTo => 'Move to';

  @override
  String get documentRemoveParent => 'Remove from parent document';

  @override
  String get documentAddSubpage => 'Add document page';

  @override
  String get documentRename => 'Rename…';

  @override
  String get documentDuplicate => 'Duplicate';

  @override
  String get documentShare => 'Share';

  @override
  String get documentShareMenu => 'Share…';

  @override
  String get documentCopyLink => 'Copy link';

  @override
  String get documentCopyMarkdown => 'Copy source';

  @override
  String get documentPinToDocuments => 'Pin to Documents';

  @override
  String get documentUnpinFromDocuments => 'Unpin from Documents';

  @override
  String get documentFavorite => 'Favorite';

  @override
  String get documentUnfavorite => 'Remove favorite';

  @override
  String get documentShowHistory => 'Show document history';

  @override
  String get documentShowAuthorNames => 'Show author names';

  @override
  String get documentDownload => 'Download';

  @override
  String get documentDownloadMarkdown => 'Download Markdown (.md)';

  @override
  String get documentDownloadCanvas => 'Download JSON Canvas (.canvas)';

  @override
  String get documentDownloadPng => 'Export PNG (.png)';

  @override
  String get documentDownloadSvg => 'Export SVG (.svg)';

  @override
  String get documentDownloadPdf => 'Export PDF (.pdf)';

  @override
  String get documentDelete => 'Delete';

  @override
  String get documentRestore => 'Restore';

  @override
  String get documentDeletePermanently => 'Delete permanently';

  @override
  String get documentDeleteConfirmTitle => 'Delete document permanently?';

  @override
  String documentDeleteConfirmBody(String title) {
    return 'This permanently deletes \"$title\" and its revision history.';
  }

  @override
  String get documentEditorEdit => 'Edit';

  @override
  String get documentEditorSplit => 'Split';

  @override
  String get documentEditorPreview => 'Preview';

  @override
  String get documentSaving => 'Saving…';

  @override
  String get documentSaved => 'Saved';

  @override
  String get documentUnsaved => 'Unsaved';

  @override
  String get documentReadOnly => 'Read-only';

  @override
  String get documentStartWriting => 'Start writing…';

  @override
  String get documentInsertImage => 'Insert image';

  @override
  String get documentZoomToFit => 'Zoom to fit';

  @override
  String get documentImportImage => 'Import image';

  @override
  String get documentCanvasToolSelect => 'Select';

  @override
  String get documentCanvasToolHand => 'Hand';

  @override
  String get documentCanvasToolDraw => 'Draw';

  @override
  String get documentCanvasToolEraser => 'Eraser';

  @override
  String get documentCanvasToolArrow => 'Arrow';

  @override
  String get documentCanvasToolText => 'Text';

  @override
  String get documentCanvasToolRectangle => 'Rectangle';

  @override
  String get documentCanvasToolEllipse => 'Ellipse';

  @override
  String get documentCanvasToolDiamond => 'Diamond';

  @override
  String get documentCanvasToolLine => 'Line';

  @override
  String get documentCanvasToolLaser => 'Laser pointer';

  @override
  String get documentCanvasToolFill => 'Fill';

  @override
  String get documentCanvasToolEmbed => 'Embed';

  @override
  String documentCanvasFileTooLarge(String name, int megabytes) {
    return '$name is too large. A canvas takes files up to $megabytes MB.';
  }

  @override
  String documentCanvasUploadsTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Uploading $count files',
      one: 'Uploading 1 file',
    );
    return '$_temp0';
  }

  @override
  String documentCanvasUploadsDoneTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count files uploaded',
      one: '1 file uploaded',
    );
    return '$_temp0';
  }

  @override
  String documentCanvasUploadProgress(String sent, String total) {
    return '$sent of $total';
  }

  @override
  String get documentCanvasUploadWaiting => 'Waiting';

  @override
  String get documentCanvasUploadPaused => 'Paused';

  @override
  String get documentCanvasUploadPause => 'Pause upload';

  @override
  String get documentCanvasUploadResume => 'Resume upload';

  @override
  String get documentCanvasUploadCancel => 'Cancel upload';

  @override
  String get documentCanvasToolLock => 'Keep tool active after drawing';

  @override
  String get documentCanvasMoreTools => 'More tools';

  @override
  String get documentCanvasMoreActions => 'More actions';

  @override
  String get documentCanvasStyle => 'Style';

  @override
  String get documentCanvasOrder => 'Order';

  @override
  String get documentCanvasBringToFront => 'Bring to front';

  @override
  String get documentCanvasBringForward => 'Bring forward';

  @override
  String get documentCanvasSendBackward => 'Send backward';

  @override
  String get documentCanvasSendToBack => 'Send to back';

  @override
  String get documentCanvasAlign => 'Align';

  @override
  String get documentCanvasAlignLeft => 'Align left';

  @override
  String get documentCanvasAlignCenterHorizontal => 'Center horizontally';

  @override
  String get documentCanvasAlignRight => 'Align right';

  @override
  String get documentCanvasAlignTop => 'Align top';

  @override
  String get documentCanvasAlignCenterVertical => 'Center vertically';

  @override
  String get documentCanvasAlignBottom => 'Align bottom';

  @override
  String get documentCanvasDistributeHorizontal => 'Distribute horizontally';

  @override
  String get documentCanvasDistributeVertical => 'Distribute vertically';

  @override
  String get documentCanvasGroup => 'Group';

  @override
  String get documentCanvasUngroup => 'Ungroup';

  @override
  String get documentCanvasLink => 'Link';

  @override
  String get documentCanvasLock => 'Lock';

  @override
  String get documentCanvasUnlock => 'Unlock';

  @override
  String get documentCanvasStrokeColor => 'Stroke color';

  @override
  String get documentCanvasBackgroundColor => 'Background color';

  @override
  String get documentCanvasColorTransparent => 'Transparent';

  @override
  String get documentCanvasOpacity => 'Opacity';

  @override
  String get documentCanvasSolid => 'Solid';

  @override
  String get documentCanvasStrokeWidth => 'Stroke width';

  @override
  String get documentCanvasWidthThin => 'Thin';

  @override
  String get documentCanvasWidthMedium => 'Medium';

  @override
  String get documentCanvasWidthBold => 'Bold';

  @override
  String get documentCanvasWidthExtraBold => 'Extra bold';

  @override
  String get documentCanvasStrokeStyle => 'Stroke style';

  @override
  String get documentCanvasStrokeDashed => 'Dashed';

  @override
  String get documentCanvasStrokeDotted => 'Dotted';

  @override
  String get documentCanvasEdges => 'Edges';

  @override
  String get documentCanvasSharp => 'Sharp';

  @override
  String get documentCanvasRound => 'Round';

  @override
  String get documentCanvasArrowType => 'Arrow type';

  @override
  String get documentCanvasArrowSharpElbow => 'Sharp elbow';

  @override
  String get documentCanvasArrowheadStart => 'Start arrowhead';

  @override
  String get documentCanvasArrowheadEnd => 'End arrowhead';

  @override
  String get documentCanvasArrowheadNone => 'None';

  @override
  String get documentCanvasArrowheadBar => 'Bar';

  @override
  String get documentCanvasArrowheadDot => 'Dot';

  @override
  String get documentCanvasArrowheadTriangle => 'Triangle';

  @override
  String get documentCanvasFont => 'Font';

  @override
  String get documentCanvasFontNormal => 'Normal';

  @override
  String get documentCanvasFontCode => 'Code';

  @override
  String get documentCanvasFontSize => 'Font size';

  @override
  String get documentCanvasSizeSmall => 'Small';

  @override
  String get documentCanvasSizeMedium => 'Medium';

  @override
  String get documentCanvasSizeLarge => 'Large';

  @override
  String get documentCanvasSizeExtraLarge => 'Extra large';

  @override
  String get documentCanvasTextAlign => 'Text alignment';

  @override
  String get documentCanvasTextAlignCenter => 'Align center';

  @override
  String get documentCanvasTextAlignMiddle => 'Align middle';

  @override
  String get documentCanvasLinkEdit => 'Edit link';

  @override
  String get documentCanvasFindHint => 'Find on canvas';

  @override
  String documentCanvasFindCount(int current, int total) {
    return '$current of $total';
  }

  @override
  String get documentCanvasFindNoResults => 'No results';

  @override
  String get documentCanvasFindPrevious => 'Previous match';

  @override
  String get documentCanvasFindNext => 'Next match';

  @override
  String get documentCanvasMinimap => 'Minimap';

  @override
  String get documentCanvasMinimapShow => 'Show minimap';

  @override
  String get documentCanvasMinimapHide => 'Hide minimap';

  @override
  String get documentCanvasExitZenMode => 'Exit zen mode';

  @override
  String get documentCopied => 'Copied to clipboard';

  @override
  String get documentFormatBold => 'Bold';

  @override
  String get documentFormatItalic => 'Italic';

  @override
  String get documentFormatCode => 'Inline code';

  @override
  String get documentFormatHeading => 'Heading';

  @override
  String get documentFormatBulletList => 'Bullet list';

  @override
  String get documentFormatNumberedList => 'Numbered list';

  @override
  String get documentFormatChecklist => 'Checklist';

  @override
  String get documentFormatQuote => 'Blockquote';

  @override
  String get documentFormatCodeBlock => 'Code block';

  @override
  String get documentFormatTable => 'Table';

  @override
  String get documentFormatLink => 'Link';

  @override
  String get documentFormatDivider => 'Divider';

  @override
  String get documentIconsTab => 'Icons';

  @override
  String get documentEmojisTab => 'Emojis';

  @override
  String get documentSearchIcons => 'Search icons…';

  @override
  String get documentRemoveIcon => 'Reset icon';

  @override
  String documentShareTitle(String title) {
    return 'Share \"$title\"';
  }

  @override
  String get documentShareSubtitle =>
      'Private by default. Only people, agents, teams, or workspace groups granted below can open this document.';

  @override
  String get documentRoleOwner => 'Owner';

  @override
  String get documentRoleEditor => 'Editor';

  @override
  String get documentRoleViewer => 'Viewer';

  @override
  String get documentShareWithWorkspace => 'Workspace members';

  @override
  String get documentShareWorkspaceDesc =>
      'Allow everyone in this workspace to access';

  @override
  String get documentShareSelectSubject => 'Select person, agent, or team';

  @override
  String get documentSharePeopleGroup => 'People';

  @override
  String get documentShareAgentsGroup => 'Agents';

  @override
  String documentShareInheritedFrom(String parentTitle) {
    return 'Inherited from $parentTitle';
  }

  @override
  String get documentShareRevoke => 'Revoke access';

  @override
  String get documentShareAccessList => 'Who has access';

  @override
  String get documentShareNoAccess => 'Private to you';

  @override
  String get documentMoveTitle => 'Move document';

  @override
  String get documentMoveRoot => 'My documents (top level)';

  @override
  String get documentHistoryTitle => 'Document history';

  @override
  String get documentHistoryEmpty => 'No revisions recorded yet.';

  @override
  String get documentHistoryRestore => 'Restore revision';

  @override
  String documentHistoryRevision(int number) {
    return 'Revision $number';
  }

  @override
  String documentAuthorCreated(String author) {
    return 'Created by $author';
  }

  @override
  String documentUpdatedBy(String author) {
    return 'Updated by $author';
  }

  @override
  String get documentPermissionDenied =>
      'You do not have permission to perform this action on the document.';

  @override
  String get documentNotFound => 'Document not found or access was removed.';

  @override
  String get documentConflictMessage =>
      'This document changed somewhere else while you were editing. Choose which version to keep.';

  @override
  String get documentConflictKeepMine => 'Keep my version';

  @override
  String get documentConflictLoadLatest => 'Load latest version';

  @override
  String get documentSaveFailed => 'Not saved';

  @override
  String documentBlockHeading(int level) {
    return 'Heading $level';
  }

  @override
  String get documentBlockCallout => 'Callout';

  @override
  String get documentImagesFileType => 'Images';

  @override
  String get documentIconFileText => 'Document';

  @override
  String get documentIconWorkflow => 'Flow';

  @override
  String get documentIconRocket => 'Launch';

  @override
  String get documentIconLayers => 'Architecture';

  @override
  String get documentIconCode => 'Code';

  @override
  String get documentIconTerminal => 'Terminal';

  @override
  String get documentIconCpu => 'Compute';

  @override
  String get documentIconNetwork => 'Network';

  @override
  String get documentIconBug => 'Bug';

  @override
  String get documentIconShield => 'Security';

  @override
  String get documentIconKeyRound => 'Keys';

  @override
  String get documentIconCompass => 'Roadmap';

  @override
  String get documentIconBookMarked => 'Handbook';

  @override
  String get documentIconNotebookText => 'Notes';

  @override
  String get documentIconLightbulb => 'Idea';

  @override
  String get documentIconSparkles => 'AI';

  @override
  String get documentIconBot => 'Agent';

  @override
  String get documentIconTarget => 'Goal';

  @override
  String get documentIconFlag => 'Milestone';

  @override
  String get documentIconFlame => 'Hot';

  @override
  String get documentIconTrophy => 'Win';

  @override
  String get documentIconUsers => 'Team';

  @override
  String get documentIconFolder => 'Collection';

  @override
  String get documentIconGlobe => 'Public';

  @override
  String get triggerEventReviewBecameStale => 'Review became stale';

  @override
  String get triggerReviewBecameStaleHelp =>
      'New commits invalidated an active PR review.';

  @override
  String get reviewSeverityCritical => 'Critical';

  @override
  String get reviewSeverityMajor => 'Major';

  @override
  String get reviewSeverityMinor => 'Minor';

  @override
  String get reviewSeverityTrivial => 'Trivial';

  @override
  String get reviewSeverityInfo => 'Info';

  @override
  String get reviewVerdictShip => 'Ship';

  @override
  String get reviewVerdictHold => 'Hold';

  @override
  String get reviewVerdictBlock => 'Block';

  @override
  String get reviewSuggestedChange => 'Suggested change';

  @override
  String get reviewFilters => 'Filters';

  @override
  String get reviewClearFilters => 'Clear';

  @override
  String get reviewFindingReply => 'Reply';

  @override
  String get settingsLabs => 'Labs';

  @override
  String get settingsLabsDescription =>
      'Features you can try before they are finished. Each one says what happens to your work while it is off.';

  @override
  String get settingsLabsEmptyTitle => 'Nothing to try right now';

  @override
  String get settingsLabsEmptyDescription =>
      'A feature that is still being tested appears here with its own switch. Everything in this version is already on for everyone.';

  @override
  String get settingsLabsStageAlpha => 'Alpha';

  @override
  String get settingsLabsStageBeta => 'Beta';

  @override
  String get settingsMaintenance => 'Maintenance';

  @override
  String get settingsMaintenanceDescription =>
      'Diagnostics and privacy, backups, and the build this server runs.';

  @override
  String settingsChangedCount(int count) {
    return '$count changed';
  }

  @override
  String get settingsRestoreDeviceDefaults => 'Restore device defaults';

  @override
  String get settingsRestoreDeviceDefaultsTitle => 'Restore device defaults?';

  @override
  String get settingsRestoreDeviceDefaultsConfirm => 'Restore defaults';

  @override
  String get settingsRestoreDeviceDefaultsNothing =>
      'Every setting here is already at its default.';

  @override
  String get settingsDiagnosticsRestoreMessage =>
      'Sandboxing turns back on with the backend chosen automatically, the computer stays awake while agents run, and logging turns off. Crash reporting and diff sharing stay as you set them. Only this device changes.';

  @override
  String get desktopRestoreDefaultsMessage =>
      'The tray icon is shown again, closing the window keeps the app running, and a login launch opens the window. Whether the app opens at login is not changed. Only this device changes.';

  @override
  String get settingsDesktopAppOnly => 'Available in the desktop app.';

  @override
  String get settingsAudioOutputNeedsLibmpv =>
      'Install libmpv on this computer and restart the app to choose where sound plays.';

  @override
  String get settingsUpdatesComeWithSite =>
      'The browser runs the version this site serves, so updates arrive when the site is updated.';

  @override
  String get newsfeedContentBlockingDesktopOnly =>
      'Content blocking works in the desktop app\'s built-in reader.';

  @override
  String get newsfeedReaderUnavailableHere =>
      'The built-in reader is not available here. Articles open in your browser.';

  @override
  String get newsfeedFilterListsNeedBlocking =>
      'Turn on ad and tracker blocking to use filter lists.';

  @override
  String get newsfeedTrustedSitesNeedBlocking =>
      'Turn on ad and tracker blocking to choose trusted sites.';

  @override
  String get notificationsOffSoundReason =>
      'Turn on notifications to choose a sound.';

  @override
  String get notificationsOffScheduleReason =>
      'Turn on notifications to set when they arrive.';

  @override
  String get notificationsOffEventsReason =>
      'Turn on notifications to choose which events notify you.';

  @override
  String notificationsMutedReposOfTotal(int muted, int total) {
    return '$muted of $total muted';
  }

  @override
  String get notificationsQuietHoursWindow => 'Hours';

  @override
  String get notificationsQuietHoursWindowHint =>
      'Start and end, in 24-hour time.';

  @override
  String get settingsMembersInviteAdminOnly =>
      'Only a workspace admin can invite members.';

  @override
  String get accountPoolNeedsSecondAccount =>
      'Add a second account to set up rotation.';

  @override
  String get settingsSandboxBackendNeedsSandboxing =>
      'Turn on sandboxing to choose a backend.';

  @override
  String get settingsPreviewSampleHeading => 'Pull request ready for review';

  @override
  String get settingsPreviewSampleBody =>
      'Two agents finished their changes and every check passed.';

  @override
  String get settingsPreviewSampleCaption => 'Waiting on one reviewer';

  @override
  String get settingsSearchHint => 'Search settings';

  @override
  String settingsSearchNoResults(String query) {
    return 'No setting matches “$query”.';
  }

  @override
  String get settingsSearchClear => 'Clear search';

  @override
  String get scmMenuPull => 'Pull';

  @override
  String get scmMenuPush => 'Push';

  @override
  String get scmMenuFetch => 'Fetch';

  @override
  String get scmMenuCommitStaged => 'Commit staged';

  @override
  String get scmMenuCommitAll => 'Commit all';

  @override
  String get scmMenuUndoLastCommit => 'Undo last commit';

  @override
  String get scmMenuAmend => 'Amend';

  @override
  String get scmMenuAmendStaged => 'Amend staged';

  @override
  String get scmMenuAmendAll => 'Amend all';

  @override
  String get scmMenuCopyPatch => 'Copy as patch';

  @override
  String get scmMenuPullPush => 'Pull, push';

  @override
  String get scmMenuSync => 'Sync';

  @override
  String get scmMenuPullRebase => 'Pull (rebase)';

  @override
  String get scmMenuFetchPrune => 'Fetch (prune)';

  @override
  String get scmMenuBranch => 'Branch';

  @override
  String get scmMenuMerge => 'Merge…';

  @override
  String get scmMenuRebase => 'Rebase…';

  @override
  String get scmMenuCreate => 'Create…';

  @override
  String get scmMenuRename => 'Rename…';

  @override
  String get scmMenuDelete => 'Delete…';

  @override
  String get scmMenuDeleteRemote => 'Delete remote…';

  @override
  String get scmMenuStash => 'Stash';

  @override
  String get scmMenuStashUntracked => 'Stash (include untracked)';

  @override
  String get scmMenuStashStaged => 'Stash staged';

  @override
  String get scmMenuStashApplyLatest => 'Apply latest';

  @override
  String get scmMenuStashApply => 'Apply…';

  @override
  String get scmMenuStashPopLatest => 'Pop latest';

  @override
  String get scmMenuStashPop => 'Pop…';

  @override
  String get scmMenuStashDrop => 'Drop…';

  @override
  String get scmMenuStashDropAll => 'Drop all…';

  @override
  String get scmPickMergeBranch => 'Select a branch to merge';

  @override
  String get scmPickRebaseBranch => 'Select a branch to rebase onto';

  @override
  String get scmRenameBranchTitle => 'Rename branch';

  @override
  String get scmPickDeleteBranch => 'Select a branch to delete';

  @override
  String get scmPickDeleteRemoteBranch => 'Select a remote branch to delete';

  @override
  String get scmCreateTagTitle => 'Create tag';

  @override
  String get scmTagName => 'Tag name';

  @override
  String get scmTagMessage => 'Message (optional)';

  @override
  String get scmPickDeleteTag => 'Select a tag to delete';

  @override
  String get scmPickDeleteRemoteTag => 'Select a tag to delete on the remote';

  @override
  String get scmPickStashApply => 'Select a stash to apply';

  @override
  String get scmPickStashPop => 'Select a stash to pop';

  @override
  String get scmPickStashDrop => 'Select a stash to drop';

  @override
  String get scmNoStashes => 'No stashes';

  @override
  String get scmNothingToPick => 'Nothing to choose from';

  @override
  String get scmDeleteUnmergedTitle => 'Delete unmerged branch?';

  @override
  String scmDeleteUnmergedBody(String branch) {
    return '⁨$branch⁩ has commits that are on no other branch. Deleting it loses them.';
  }

  @override
  String get scmDeleteRemoteBranchTitle => 'Delete branch on the remote?';

  @override
  String scmDeleteRemoteBranchBody(String branch) {
    return '⁨$branch⁩ is removed from the remote for everyone.';
  }

  @override
  String get scmDeleteRemoteTagTitle => 'Delete tag on the remote?';

  @override
  String scmDeleteRemoteTagBody(String tag) {
    return '⁨$tag⁩ is removed from the remote for everyone.';
  }

  @override
  String get scmDropStashTitle => 'Drop stash?';

  @override
  String get scmDropStashBody => 'The changes in this stash are lost.';

  @override
  String get scmDropAllStashesTitle => 'Drop all stashes?';

  @override
  String get scmDropAllStashesBody =>
      'The changes in every stash of this checkout are lost.';

  @override
  String get scmDrop => 'Drop';

  @override
  String get scmPulled => 'Pulled';

  @override
  String get scmUpToDate => 'Already up to date';

  @override
  String get scmPullFailed => 'Pull failed';

  @override
  String get scmFetched => 'Fetched';

  @override
  String get scmCommitUndone => 'Last commit undone';

  @override
  String scmMerged(String ref) {
    return 'Merged ⁨$ref⁩';
  }

  @override
  String scmRebased(String ref) {
    return 'Rebased onto ⁨$ref⁩';
  }

  @override
  String scmBranchRenamed(String branch) {
    return 'Renamed to ⁨$branch⁩';
  }

  @override
  String scmBranchDeleted(String branch) {
    return 'Deleted ⁨$branch⁩';
  }

  @override
  String scmRemoteBranchDeleted(String branch) {
    return 'Deleted ⁨$branch⁩ on the remote';
  }

  @override
  String scmTagCreated(String tag) {
    return 'Created tag ⁨$tag⁩';
  }

  @override
  String scmTagDeleted(String tag) {
    return 'Deleted tag ⁨$tag⁩';
  }

  @override
  String scmRemoteTagDeleted(String tag) {
    return 'Deleted tag ⁨$tag⁩ on the remote';
  }

  @override
  String get scmStashed => 'Stashed';

  @override
  String get scmStashApplied => 'Stash applied';

  @override
  String get scmStashDropped => 'Stash dropped';

  @override
  String get scmStashesDropped => 'All stashes dropped';

  @override
  String get scmStashConflict =>
      'Applied with conflicts. Resolve them in the files. The stash was kept.';

  @override
  String get scmCommitMessageNeeded => 'Enter a commit message first';

  @override
  String get scmNoPatch => 'No changes to copy';

  @override
  String get scmActionFailed => 'Git could not do that';

  @override
  String get scmRefusalNoWorktree =>
      'This space has no checkout of the repository';

  @override
  String get scmRefusalDetached => 'Check out a branch first';

  @override
  String get scmRefusalInvalidName => 'That name is not valid';

  @override
  String get scmRefusalUnknownRef => 'It no longer exists';

  @override
  String get scmRefusalExists => 'That name is already taken';

  @override
  String get scmRefusalDirty => 'Commit or discard changes first';

  @override
  String get scmRefusalConflict => 'It would conflict, so nothing was changed';

  @override
  String get scmRefusalNothingToUndo =>
      'There is no earlier commit to go back to';

  @override
  String get scmRefusalCurrentBranch => 'Switch to another branch first';

  @override
  String get scmRefusalNotMerged => 'The branch has unmerged commits';

  @override
  String get scmRefusalDefaultBranch =>
      'The default branch cannot be deleted here';

  @override
  String get scmRefusalStackLayer => 'This branch is part of the stack';

  @override
  String get scmRefusalNothingToStash => 'No changes to stash';

  @override
  String get scmRefusalSharedStash =>
      'Stashes are not available in this checkout';

  @override
  String get scmRefusalTooLarge => 'The changes are too large to copy';
}

/// The translations for English, as used in the United Kingdom (`en_GB`).
class AppLocalizationsEnGb extends AppLocalizationsEn {
  AppLocalizationsEnGb() : super('en_GB');

  @override
  String get calendarDeleteConfirmInvite =>
      'It\'s removed from your calendar only. The organiser and other guests keep it.';

  @override
  String get calendarOrganizer => 'Organiser';

  @override
  String get commandPaletteOrgMembers => 'Organisation members';

  @override
  String get commandPaletteBrowseTeamDesc => 'View all organisation members';

  @override
  String get ownerOrganization => 'Owner / Organisation';

  @override
  String get skillSourceRemoveConfirmBody =>
      'Installed skills stay installed. Only the repository catalogue is removed.';

  @override
  String get meetingTemplateInstructionsHint =>
      'How should the AI structure and emphasise these notes?';

  @override
  String get focusModeFloat => 'Minimise to bar';

  @override
  String get projectColorLabel => 'Colour';

  @override
  String get meetingsSubtitle =>
      'Captured and transcribed on this device, then summarised by an agent.';

  @override
  String get meetingsTranscribing => 'transcribing & summarising…';

  @override
  String get meetingReRunStarted =>
      'Re-running the summariser on the transcript…';

  @override
  String get meetingReRunNoTranscript =>
      'There\'s no transcript to summarise yet.';

  @override
  String get meetingRecordStop => 'Stop & summarise';

  @override
  String meetingSaveVoiceProfileBody(String name) {
    return 'Recognise $name automatically in future meetings by saving their voiceprint.';
  }

  @override
  String get voiceProfilesDescription =>
      'Saved voices are recognised automatically in future meetings.';

  @override
  String deleteVoiceProfileBody(String name) {
    return 'Stop recognising $name? Their saved voiceprint is removed. Names already applied in past meetings are kept.';
  }

  @override
  String get mcpStatusNeedsAuth => 'Needs authorisation';

  @override
  String get editorThemeDescription =>
      'Import a VS Code colour theme so the embedded diff and editor match your IDE.';

  @override
  String get editorThemePasteHint =>
      'Paste the contents of a VS Code colour-theme JSON file';

  @override
  String get systemBehavior => 'System behaviour';

  @override
  String get spaceFolderCustomize => 'Customise…';

  @override
  String get spaceFolderCustomizeTitle => 'Customise folder';

  @override
  String get spaceFolderColor => 'Colour';

  @override
  String get providerWaitingForBrowser =>
      'Waiting for you to authorise in the browser…';

  @override
  String get auditTrailLabel => 'Authorisation audit trail';

  @override
  String get obsBehaviorMessagesAnalyzed => 'Messages analysed';

  @override
  String obsBehaviorMessagesCount(String count) {
    return '$count messages analysed';
  }

  @override
  String get chatCustomizeBot => 'Customise bot';

  @override
  String chatSetupLinkNotManageable(String provider) {
    return '$provider does not report which app it created, so customising the bot from here needs an app configuration token later.';
  }

  @override
  String get aboutRpcCatalog => 'RPC catalogue';

  @override
  String get reviewHubIntroBody =>
      'Agents analyse the diff, map the change areas and reach a consensus verdict.';

  @override
  String profileTeamMembers(int count) {
    return 'Members: $count';
  }

  @override
  String noPrsByTeamInWorkspace(String team) {
    return 'No pull requests by $team in this workspace';
  }

  @override
  String get profilePrStateFilterLabel => 'Filter pull requests by state';

  @override
  String get noProfilePrsMatchSearchHint =>
      'Try another title or pull request number';

  @override
  String get windowMinimize => 'Minimise';

  @override
  String get windowMaximize => 'Maximise';

  @override
  String get connectModeCustomHint =>
      'Your organisation runs its own Connect server. Sign-ins go there instead of to Control Center\'s.';

  @override
  String get connectInstallIdHint =>
      'Identifies this server to Connect. Give it to an organisation owner or Connect operator who asks for it.';

  @override
  String get providerAppCreateGitHubOrg => 'Organisation (optional)';

  @override
  String get providerAppCreateGitHubOrgHint =>
      'Leave empty to create the app under your own GitHub account. Creating it under an organisation takes an owner of that organisation.';

  @override
  String get githubInstallOnAnotherOrganization =>
      'Install on another organisation';

  @override
  String get onboardingYouSubtitle =>
      'Your username is how people mention you and how your work is labelled. You can change it and your display name later in Settings → You → Profile.';

  @override
  String get scheduleNoteHint =>
      'Summarise what changed overnight and flag anything blocked.';

  @override
  String get documentCanvasAlignCenterHorizontal => 'Centre horizontally';

  @override
  String get documentCanvasAlignCenterVertical => 'Centre vertically';

  @override
  String get documentCanvasStrokeColor => 'Stroke colour';

  @override
  String get documentCanvasBackgroundColor => 'Background colour';

  @override
  String get documentCanvasTextAlignCenter => 'Align centre';
}
