// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Swedish (`sv`).
class AppLocalizationsSv extends AppLocalizations {
  AppLocalizationsSv([String locale = 'sv']) : super(locale);

  @override
  String steeringForceSendFailed(String error) {
    return 'Kunde inte skicka det nu: $error';
  }

  @override
  String get questionAnswerNotDelivered =>
      'Ditt svar levererades inte. Frågan kan redan vara besvarad, eller så har agenten slutat vänta.';

  @override
  String get succeeded => 'Lyckades';

  @override
  String agentRunRetryLabel(int number, String time) {
    return 'Försök #$number · $time';
  }

  @override
  String agentRunStarting(String time) {
    return 'Startar · $time';
  }

  @override
  String get agentActivityFollowingLive => 'Följer liveaktivitet';

  @override
  String get agentActivityJumpToLatest => 'Hoppa till senaste';

  @override
  String get agentActivityLoadFailed =>
      'Kunde inte läsa in den här körningens aktivitet';

  @override
  String get agentActivityNotRecorded =>
      'Ingen aktivitet spelades in för den här körningen';

  @override
  String get agentActivityNotRecordedHint =>
      'Körningar som avslutades innan aktivitetsinspelning slogs på har ingen tidslinje.';

  @override
  String get agentActivityRunUnavailable =>
      'Den här körningen finns inte längre';

  @override
  String agentActivitySubagentOf(String agent) {
    return 'Subagent till $agent';
  }

  @override
  String get agentActivityUnsupported =>
      'Aktivitetsinspelning saknas på den anslutna servern';

  @override
  String get agentActivityUnsupportedHint =>
      'Starta om appen så att den tar in den senaste serverversionen.';

  @override
  String get agentActivityUnsupportedHintRemote =>
      'Uppdatera den anslutna servern och starta om dess cc_server-process.';

  @override
  String get agentActivityWaiting => 'Väntar på aktivitet…';

  @override
  String get created => 'Skapad';

  @override
  String dictationStart(String shortcut) {
    return 'Starta diktering ($shortcut)';
  }

  @override
  String dictationStop(String shortcut) {
    return 'Stoppa diktering ($shortcut)';
  }

  @override
  String dictationHoldToTalkTooltip(String shortcut) {
    return 'Håll inne för att tala ($shortcut)';
  }

  @override
  String get dictationReleaseToStop => 'Släpp för att stoppa';

  @override
  String get dictationFinalizing => 'Slutför…';

  @override
  String get dictationListening => 'Lyssnar…';

  @override
  String get dictationUnavailable =>
      'Diktering behöver en röstmodell på servervärden. Ställ in en under röstinställningar.';

  @override
  String get dictationFailedToStart => 'Kunde inte starta diktering';

  @override
  String get dictationHoldToTalkTitle => 'Håll inne för att tala';

  @override
  String get dictationHoldToTalkDescription =>
      'Håll inne mikrofonknappen eller genvägen för att diktera och släpp för att stoppa. När det är av är det ett tryck för att starta och ett till för att stoppa.';

  @override
  String get focusConversation => 'Fokusera samtalet';

  @override
  String get ideAgentActivity => 'Agentaktivitet';

  @override
  String get keybindingPushToTalk => 'Tryck för att tala';

  @override
  String get agentPermissions => 'Agentbehörigheter';

  @override
  String get agentPermissionsSettingsDescription =>
      'Bestäm vad agenter får göra själva, måste fråga om först eller aldrig får göra – per arbetsyta eller yta.';

  @override
  String get agentPermissionsMatrixDescription =>
      'Sätt ett beslut för varje typ av effekt. Regler kaskadar: yta åsidosätter arbetsyta åsidosätter lägesförinställning. Den mest specifika regeln vinner.';

  @override
  String get guardrailLoading => 'Läser in regler…';

  @override
  String get guardrailRulesLoadFailed =>
      'Kunde inte läsa in behörighetsreglerna.';

  @override
  String get guardrailScopeWorkspace => 'Arbetsyta';

  @override
  String get guardrailScopeSpace => 'Yta';

  @override
  String get guardrailSelectSpace => 'Välj en yta';

  @override
  String get guardrailNoSpaces => 'Inga ytor i den här arbetsytan ännu.';

  @override
  String get guardrailClassFileDelete => 'Ta bort en fil';

  @override
  String get guardrailClassFileWriteOutsideWorktree => 'Skriv utanför worktree';

  @override
  String get guardrailClassGitCommit => 'Skapa en commit';

  @override
  String get guardrailClassGitPush => 'Pusha till en remote';

  @override
  String get guardrailClassPrCreate => 'Öppna en pull request';

  @override
  String get guardrailClassPrPublish =>
      'Uppdatera eller slå ihop en pull request';

  @override
  String get guardrailClassVendorSyncWrite =>
      'Skriv till ett externt ärendesystem';

  @override
  String get guardrailClassNetworkEgress => 'Använd nätverket';

  @override
  String get guardrailClassSecretAccess => 'Läs en hemlighet';

  @override
  String get guardrailClassPackageInstall => 'Installera ett paket';

  @override
  String get guardrailClassProcessSpawn => 'Kör en process';

  @override
  String get guardrailClassWorkspaceMutation => 'Ändra arbetsytans struktur';

  @override
  String get guardrailClassEnclosureControl =>
      'Styr en avskild miljö (station)';

  @override
  String get navRigs => 'Stationer';

  @override
  String get rigsUnsupportedServer =>
      'Den här servern kan inte vara värd för några rig-ytor. Kontrollera värdkraven för datorn du vill använda.';

  @override
  String get rigSurfaceComputer => 'Dator';

  @override
  String get rigSurfaceBrowser => 'Webbläsare';

  @override
  String get rigSurfaceAndroid => 'Android';

  @override
  String get rigSurfaceIosSimulator => 'iOS-simulator';

  @override
  String get rigSurfaceAppWindow => 'Appfönster';

  @override
  String rigSurfaceBrowserEngine(String engine) {
    return '$engine';
  }

  @override
  String rigBrowserEngineHint(String engine) {
    return 'En tillfällig $engine, isolerad från din maskin. Öppna en annan motor för att jämföra samma sida sida vid sida.';
  }

  @override
  String get rigPhaseReady => 'Redo';

  @override
  String get rigPhaseStarting => 'Startar';

  @override
  String get rigPhaseParked => 'Parkerad';

  @override
  String get rigPhaseClosing => 'Stänger';

  @override
  String get rigPhaseClosed => 'Stängd';

  @override
  String get rigPhaseFailed => 'Misslyckades';

  @override
  String get rigPhaseUnknown => 'Okänd';

  @override
  String get rigNotAccelerated => 'Emulerad';

  @override
  String get rigAudioListen => 'Lyssna på maskinen';

  @override
  String get rigAudioMute => 'Stäng av ljudet från maskinen';

  @override
  String get rigYouHaveControl => 'Du har kontrollen';

  @override
  String get rigBackendAvailable => 'Tillgänglig';

  @override
  String get rigBackendUnavailable => 'Otillgänglig';

  @override
  String get rigEgressNotEnforced =>
      'Nätverket är inte avskilt på den här backend:en – den sköter sin egen anslutning.';

  @override
  String get rigStartMachine => 'Starta maskinen';

  @override
  String get rigStartHint =>
      'Startar en tillfällig VM som du och dina agenter delar för det här samtalet. Den tas bort när den stängs, och ingenting i den rör din dator.';

  @override
  String get rigStartAndroidHint =>
      'Ansluter till en Android-emulator som redan körs på servern. Nätverksåtkomsten är inte isolerad.';

  @override
  String get rigStartIosHint =>
      'Skapar en tillfällig iOS-simulator på en macOS-server. Den tas bort när testmiljön stängs; nätverksåtkomsten är inte isolerad.';

  @override
  String get rigTechnicalDetails => 'Tekniska detaljer';

  @override
  String get rigStopMachine => 'Stoppa maskinen';

  @override
  String get rigHomeButton => 'Hem';

  @override
  String get rigRotateClockwise => 'Rotera medurs';

  @override
  String get rigRotateCounterclockwise => 'Rotera moturs';

  @override
  String get rigTakeScreenshot => 'Ta en skärmbild';

  @override
  String get rigScreenshotSaved => 'Skärmbilden har sparats';

  @override
  String rigScreenshotSaveFailed(String error) {
    return 'Kunde inte spara skärmbilden: $error';
  }

  @override
  String get rigSurfaceUnavailable =>
      'Den här servern kan inte köra den här typen av maskin.';

  @override
  String get rigTabNeedsConversation =>
      'Öppna ett samtal först – en maskin hör till ett, så att du och dina agenter tittar på samma skärm.';

  @override
  String get ideMenuSectionTools => 'Verktyg';

  @override
  String get ideMenuSectionMachines => 'Datorer';

  @override
  String get ideMenuSectionReopen => 'Öppna igen';

  @override
  String get ideMenuSearchHint => 'Sök';

  @override
  String get ideMenuNoMatches => 'Inga träffar';

  @override
  String get rigMenuComputer => 'Dator';

  @override
  String get rigMenuBrowser => 'Webbläsare';

  @override
  String get rigMenuAndroid => 'Android';

  @override
  String get rigMenuIosSimulator => 'iOS-simulator';

  @override
  String rigLabelNumbered(String label, String suffix) {
    return '$label $suffix';
  }

  @override
  String ideCloseKeepTitle(String name) {
    return 'Stänga $name?';
  }

  @override
  String get ideCloseKeepBodyMachine =>
      'Maskinen fortsätter i bakgrunden – öppna den när som helst från sidofältet. Stäng av den i stället för att frigöra minnet nu.';

  @override
  String get ideCloseKeepBodyShell =>
      'Kommandot fortsätter i bakgrunden – öppna skalet när som helst från sidofältet. Avsluta det i stället för att stoppa det som körs nu.';

  @override
  String get ideCloseKeepBodyAgent =>
      'Agenten fortsätter i bakgrunden – öppna samtalet när som helst från sidofältet. Stoppa den i stället för att avsluta körningen nu.';

  @override
  String get ideCloseKeepRunning => 'Fortsätt köra';

  @override
  String get ideCloseShutDownMachine => 'Stäng av';

  @override
  String get ideCloseEndShell => 'Avsluta skal';

  @override
  String get ideCloseStopAgent => 'Stoppa agent';

  @override
  String get rigsSettingsSubtitle =>
      'Vad den här servern kan starta, basavbildningarna den behöver och maskinerna som körs nu';

  @override
  String get rigsCapabilitiesTitle => 'Den här servern';

  @override
  String get rigInstallIosAutomation =>
      'Installera brygga för iOS-automatisering';

  @override
  String get rigInstallingIosAutomation =>
      'Installerar brygga för iOS-automatisering…';

  @override
  String get rigIosAutomationInstalled =>
      'Brygga för iOS-automatisering har installerats';

  @override
  String get rigsImagesTitle => 'Basavbildningar';

  @override
  String get rigsImagesHint =>
      'Varje station startar från en av dessa skrivskyddade avbildningar. Varje session skriver till ett tillfälligt överlägg, så en station kan aldrig ändra vad nästa startar från.';

  @override
  String get rigsRunningTitle => 'Körs nu';

  @override
  String get rigsNoneRunning => 'Inga maskiner körs.';

  @override
  String get rigsCustomImagesTitle => 'Egna avbildningar (den här arbetsytan)';

  @override
  String get rigsCustomImagesHint =>
      'Peka Terminal (VM) eller Webbläsare (VM) mot en egen avbildning – utöka standarderna med verktygen projektet behöver, eller använd en kompatibel från ett register. Nya maskiner använder den; redan igång behåller sina. Se stationsguiden för vad en avbildning måste tillhandahålla.';

  @override
  String get rigsCustomTerminalImageLabel => 'Terminal (VM)-avbildning';

  @override
  String get rigsCustomBrowserImageLabel => 'Webbläsare (VM)-avbildning';

  @override
  String get rigsCustomImagePlaceholder =>
      't.ex. ghcr.io/acme/dev-shell:1.2 – lämna tomt för standard';

  @override
  String get rigsCustomImageInvalid =>
      'Ange en registerreferens som repo/name:tag. Lokala sökvägar och arkivfiler tillåts inte.';

  @override
  String get rigsCustomImageSaved =>
      'Sparad. Nya maskiner startar den här avbildningen; redan igång behåller sina.';

  @override
  String get rigsEgressTitle => 'Webbläsarutgång (den här arbetsytan)';

  @override
  String get rigsEgressHint =>
      'Extra värdar den avskilda webbläsaren får nå – en per rad: en exakt värd (api.example.com) eller ett jokertecken för dess underdomäner (*.example.com). Produktsajten är alltid tillåten. Nya maskiner får listan; redan igång behåller det de startade med.';

  @override
  String rigsEgressInvalid(String host) {
    return '\"$host\" är inte en giltig värdpost.';
  }

  @override
  String get rigsEgressSaved =>
      'Sparad. Nya webbläsarmaskiner släpper in de här värdarna; redan igång behåller sina.';

  @override
  String get rigImageInstalled => 'Installerad';

  @override
  String get rigImageNotDownloaded => 'Inte hämtad';

  @override
  String get rigImageNotPublished => 'Inte publicerad';

  @override
  String get rigImageNotPublishedHint =>
      'Ingen avbildning har publicerats för det här ännu, så det finns inget att hämta. Importera en kompatibel diskavbildning för att aktivera den.';

  @override
  String get rigImageDownload => 'Hämta';

  @override
  String get rigImageDownloading => 'Hämtar…';

  @override
  String get rigImageImport => 'Importera';

  @override
  String get rigImageImportMessage =>
      'Sökväg till en qcow2-diskavbildning på serverns filsystem. Den kopieras till avbildningslagret, så filen kan flyttas efteråt.';

  @override
  String get rigConnectingStream => 'Ansluter till stationen';

  @override
  String get rigStreamNotAllowed =>
      'Du har inte åtkomst till den här stationen.';

  @override
  String get rigStreamNotRunning => 'Den här stationen körs inte längre.';

  @override
  String get rigStreamNeedsFfmpeg =>
      'Livevy behöver ffmpeg på den här värden. Installera ffmpeg och öppna fliken igen.';

  @override
  String get rigStreamNeedsScreenCapture =>
      'Livevyn behöver skärminspelning. Ge Control Center behörigheten i Systeminställningar och öppna fliken igen.';

  @override
  String get rigStreamEnded => 'Livevyn avslutades.';

  @override
  String get rigStreamFailed => 'Livevyn kunde inte öppnas.';

  @override
  String get rigStreamDisconnected => 'Inte ansluten till en server.';

  @override
  String rigDropSendingOne(String name) {
    return 'Kopierar \"$name\" till maskinen…';
  }

  @override
  String rigDropSendingMany(int count) {
    return 'Kopierar $count filer till maskinen…';
  }

  @override
  String get rigTerminalDropSending => 'Kopierar till maskinen…';

  @override
  String get rigTerminalPasteImage => 'Inklistrad bild sparad i maskinen';

  @override
  String get rigPortsTitle => 'Vidarebefordrade portar';

  @override
  String get rigPortsTooltip => 'Portar som är öppna i den här maskinen';

  @override
  String get rigPortsEmpty =>
      'Inget lyssnar ännu. Starta en server i terminalen – en utvecklingserver på port 3000 syns här.';

  @override
  String get rigPortsAdd => 'Lägg till port';

  @override
  String get rigPortsAddHint => 'Gästport att vidarebefordra (t.ex. 3000)';

  @override
  String get rigPortsAutoForward => 'Vidarebefordra portar automatiskt';

  @override
  String get rigPortsCopyUrl => 'Kopiera lokal URL';

  @override
  String rigPortsCopiedUrl(String url) {
    return 'Kopierade $url';
  }

  @override
  String get rigPortsStopForward => 'Stoppa vidarebefordran';

  @override
  String get rigPortsExposeLan => 'Dela på det lokala nätverket';

  @override
  String get rigPortsLanPrivate => 'Endast lokalt';

  @override
  String get rigPortsLanShared => 'På nätverket';

  @override
  String get rigPortsSetDomain => 'Ange en webbläsardomän (.test)';

  @override
  String get rigPortsDomainHint =>
      'Domän för Webbläsare (VM), t.ex. myapp.test – nåbar där, inte på värden';

  @override
  String get rigPortsProcessUnknown => 'okänd process';

  @override
  String get rigPortsInactive => 'lyssnar inte';

  @override
  String get rigPortsTooltipHost => 'Portar öppna i den här terminalen';

  @override
  String get rigPortsEmptyHost =>
      'Inget lyssnar i den här terminalen ännu. Starta en server så visas den här.';

  @override
  String get rigPortsAddHintHost => 'Port att mappa (t.ex. 5173)';

  @override
  String get rigPortsLocalPortHint => 'Lokal port (valfritt)';

  @override
  String rigPortsDestDesktop(int port) {
    return 'localhost:$port';
  }

  @override
  String rigPortsDestBrowser(int port) {
    return 'localhost:$port i webbläsaren (VM)';
  }

  @override
  String get rigPortsDestBrowserUnreachable => 'webbläsare (VM) inte ansluten';

  @override
  String rigPortsDestAndroid(int port) {
    return 'localhost:$port på Android';
  }

  @override
  String get rigPortsDestAndroidUnreachable => 'Android inte ansluten';

  @override
  String rigImagesMissing(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count basavbildningar kvar att hämta',
      one: '1 basavbildning kvar att hämta',
    );
    return '$_temp0';
  }

  @override
  String get guardrailDecisionAllow => 'Tillåt';

  @override
  String get guardrailDecisionPrompt => 'Fråga först';

  @override
  String get guardrailDecisionDeny => 'Neka';

  @override
  String get guardrailSourceThisScope => 'Det här omfånget';

  @override
  String get guardrailSourceDefault => 'Inbyggd standard';

  @override
  String get guardrailSourcePreset => 'Lägesförinställning';

  @override
  String get guardrailSourceInherited => 'Ärvt';

  @override
  String get guardrailClearToInherited => 'Återställ till ärvt';

  @override
  String get guardrailWhatIf => 'Tänk om?';

  @override
  String get guardrailWhatIfDescription =>
      'Se hur de aktuella reglerna skulle lösa en åtgärd, med samma logik som agenterna kör mot.';

  @override
  String get guardrailProbeActionLabel => 'Åtgärd';

  @override
  String get guardrailProbeCommandLabel => 'Kommando (valfritt)';

  @override
  String get guardrailProbeCommandHint => 't.ex. git push origin main';

  @override
  String get guardrailProbeSpaceLabel => 'Yta (valfritt)';

  @override
  String get guardrailProbeNone => 'Ingen';

  @override
  String get guardrailProbeModeLabel => 'Läge';

  @override
  String get guardrailProbeResult => 'Resultat';

  @override
  String get guardrailProbeSource => 'Källa:';

  @override
  String get guardrailAdapterHarness => 'Inbyggd harness';

  @override
  String get guardrailAdapterClaudeCli => 'Claude CLI';

  @override
  String get obsStatCost => 'kostnad';

  @override
  String obsStatDelegatedCost(String amount) {
    return '+$amount delegerat';
  }

  @override
  String get obsStatDuration => 'varaktighet';

  @override
  String get obsStatTokens => 'tokens';

  @override
  String get obsStatTools => 'verktyg';

  @override
  String get openAgentActivity => 'Öppna aktivitet';

  @override
  String get navCalendar => 'Kalender';

  @override
  String get serverConnection => 'Serveranslutning';

  @override
  String get serverModeLocal => 'Kör i den här appen';

  @override
  String get serverModeLocalDescription =>
      'Control Center kör en egen server på den här maskinen och äger din data lokalt.';

  @override
  String get serverRemoteUrl => 'Server-URL';

  @override
  String get serverRemoteDeviceId => 'Enhets-ID';

  @override
  String get serverRemotePairingKey => 'Parkopplingsnyckel';

  @override
  String get serverRemotePairingKeyHint =>
      'Klistra in parkopplingsnyckeln från fjärrservern';

  @override
  String get serverSetupInviteCode => 'Inbjudningskod';

  @override
  String get serverSetupInviteCodeHint =>
      'Klistra in en engångsinbjudningskod (lämna tomt för att använda en parkopplingsnyckel)';

  @override
  String get serverDiscoveryTooltip => 'Hitta servrar på ditt nätverk';

  @override
  String get serverDiscoveryTitle => 'Servrar på ditt nätverk';

  @override
  String get serverDiscoverySearching => 'Söker efter servrar…';

  @override
  String get serverDiscoveryEmpty =>
      'Inga servrar hittades. Kontrollera att servern körs och att den här enheten når den, och sök sedan igen.';

  @override
  String get serverDiscoveryRefresh => 'Sök igen';

  @override
  String get serverListActive => 'Aktiv';

  @override
  String get serverListSwitch => 'Byt';

  @override
  String get serverListAddTitle => 'Lägg till server';

  @override
  String get serverListRemoveActiveHint =>
      'Byt till en annan server innan du tar bort den här.';

  @override
  String get serverSwitchFailedTitle => 'Kunde inte byta server';

  @override
  String get serverListInsecureBadge => 'Osäker';

  @override
  String get connectionPathLocal => 'Lokal';

  @override
  String get connectionPathLan => 'LAN';

  @override
  String get connectionPathTailnet => 'Tailnet';

  @override
  String get shutdownTitle => 'Stänger av';

  @override
  String get shutdownSubtitle => 'Stänger den lokala servern';

  @override
  String get shutdownServiceApprovals => 'Godkännanden';

  @override
  String get shutdownServiceBackgroundJobs => 'Bakgrundsjobb';

  @override
  String get shutdownServiceScheduler => 'Jobbschemaläggare';

  @override
  String get shutdownServiceCalendar => 'Kalendersynk';

  @override
  String get shutdownServiceWeather => 'Väder';

  @override
  String get shutdownServiceSoundscape => 'Ljudlandskap';

  @override
  String get shutdownServiceMeetings => 'Möten';

  @override
  String get shutdownServiceVoiceModels => 'Röstmodeller';

  @override
  String get shutdownServiceNetworking => 'Nätverk';

  @override
  String get shutdownServicePresence => 'Närvaro';

  @override
  String get shutdownServiceDataSync => 'Datasynk';

  @override
  String get shutdownServiceDeviceRelay => 'Enhetsrelä';

  @override
  String get shutdownServiceMcpConnections => 'MCP-anslutningar';

  @override
  String get shutdownServiceCodeEditors => 'Kodredigerare';

  @override
  String get serverSharingTitle => 'Dela den här servern';

  @override
  String get serverSharingDescription =>
      'Gör den här servern nåbar från dina andra enheter. Ingenting exponeras publikt om du inte slår på en tunnel nedan. Parkopplingsinbjudningar bäddar in serverns aktuella adresser automatiskt – skapa dem under arbetsyteinställningar.';

  @override
  String get serverSharingUnavailable =>
      'Delningskontroller saknas på den här servern.';

  @override
  String get serverSharingMdnsLabel => 'LAN-upptäckt';

  @override
  String get serverSharingMdnsOn =>
      'Annonserar den här servern på ditt lokala nätverk (mDNS)';

  @override
  String get serverSharingMdnsOff =>
      'Annonserar inte på ditt lokala nätverk (mDNS)';

  @override
  String get serverSharingTunnelLabel => 'Tunnel';

  @override
  String get serverSharingTunnelHelper =>
      'Att slå på en tunnel gör den här servern nåbar från internet. Publik exponering är valfri och av som standard.';

  @override
  String get serverSharingProviderOff => 'Av';

  @override
  String get serverSharingProviderCloudflared => 'Cloudflared';

  @override
  String get serverSharingProviderNgrok => 'ngrok';

  @override
  String get serverSharingProviderTailscale => 'Tailscale';

  @override
  String get serverSharingPublicUrlLabel => 'Publik URL';

  @override
  String get serverSharingTunnelStarting => 'Startar tunneln…';

  @override
  String serverSharingTunnelError(String error) {
    return 'Tunnelfel: $error';
  }

  @override
  String get serverSharingTunnelUpNoUrl =>
      'Tunneln är uppe. Nå den på det konfigurerade DNS-värdnamnet.';

  @override
  String get serverSharingRelayLabel => 'Relä';

  @override
  String serverSharingRelayUsage(String amount) {
    return 'Reläat den här månaden: $amount';
  }

  @override
  String serverSharingRelaySessions(int count) {
    return 'Aktiva reläsessioner: $count';
  }

  @override
  String get serverSharingUpdateFailedTitle => 'Kunde inte uppdatera delning';

  @override
  String get pairNewClient => 'Parkoppla en ny klient';

  @override
  String get pairClientNameHint => 'Namnge den här klienten (t.ex. Jobbdator)';

  @override
  String get pairClientTypeWeb => 'Webbläsare';

  @override
  String get pairClientTypeDesktop => 'Skrivbordsapp';

  @override
  String get pairClientTypePhone => 'Telefon';

  @override
  String get pairAction => 'Parkoppla';

  @override
  String get revoke => 'Återkalla';

  @override
  String get pairCredentialsIntro =>
      'Anslut den nya klienten med de här uppgifterna, eller öppna länken i den.';

  @override
  String get pairLinkLabel => 'Länk';

  @override
  String get pairScanQr =>
      'Skanna den här QR-koden med telefonens kamera för att parkoppla den.';

  @override
  String get pairServerUnreachableTitle => 'Inte nåbar';

  @override
  String get pairServerUnreachable =>
      'Andra enheter kan inte nå den här servern direkt, så en ny klient kan inte ansluta. Ange serverns publika URL för att parkoppla fler klienter.';

  @override
  String get serverSetupRunLocal => 'Kör i den här appen';

  @override
  String get serverSetupConnect => 'Anslut';

  @override
  String get serverSetupInvalidUrl =>
      'Ange en giltig ws://- eller wss://-server-URL.';

  @override
  String get serverSetupCouldNotConnect => 'Kunde inte ansluta';

  @override
  String get serverSetupErrorUnreachable =>
      'Vi kunde inte nå servern. Kontrollera att den körs och att den här enheten når den (samma nätverk eller relä).';

  @override
  String get serverSetupErrorIdentityMismatch =>
      'Serverns identitet stämmer inte med den som sparats på den här enheten. Om servern installerades om eller återställdes, ta bort den sparade servern och parkoppla igen.';

  @override
  String get serverSetupErrorAuthRejected =>
      'Servern avvisade den här enheten. Kontrollera att parkopplingsnyckeln och enhets-ID:t stämmer med vad servern utfärdade.';

  @override
  String get serverSetupErrorInviteRejected =>
      'Den inbjudningskoden är ogiltig eller har gått ut. Be om en ny.';

  @override
  String get serverSetupErrorGeneric =>
      'Något gick fel vid anslutningen. Visa de tekniska detaljerna nedan för mer information.';

  @override
  String get serverSetupErrorDetails => 'Tekniska detaljer';

  @override
  String get serverActivityTitle => 'Serveraktivitet';

  @override
  String get serverActivityStarting => 'Startar lokal server…';

  @override
  String get serverActivityConnecting => 'Ansluter till servern…';

  @override
  String get serverActivityStartFailed => 'Servern kunde inte startas';

  @override
  String get serverActivityDownloadFailed => 'Nedladdningen misslyckades';

  @override
  String get serverActivityStatusUnavailable => 'Kunde inte läsa modellstatus';

  @override
  String get serverActivityPreparingModel => 'Förbereder modellen…';

  @override
  String get serverActivityPortInUse =>
      'Serverporten används redan. Stoppa den andra processen eller välj en annan port på servern.';

  @override
  String get serverActivityStartFailedHint =>
      'Kontrollera de tekniska detaljerna och försök igen via serverkonfigurationen.';

  @override
  String calendarMoreEvents(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count till',
      one: '1 till',
    );
    return '$_temp0';
  }

  @override
  String calendarAllDayEventCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count händelser',
      one: '1 händelse',
    );
    return '$_temp0';
  }

  @override
  String get calendarCollapseAllDay => 'Fäll ihop heldagshändelser';

  @override
  String get calendarExpandAllDay => 'Visa heldagshändelser';

  @override
  String get calendarViewMonth => 'Månad';

  @override
  String get calendarViewWeek => 'Vecka';

  @override
  String get calendarViewAgenda => 'Agenda';

  @override
  String get calendarConnectGoogle => 'Anslut Google Calendar';

  @override
  String get calendarConnectDescription =>
      'Synka din Google Calendar för att se händelser här och få aviseringar innan möten börjar.';

  @override
  String get calendarDisconnect => 'Koppla från';

  @override
  String get calendarReconnect => 'Återanslut';

  @override
  String get calendarEmptyNoEvents => 'Inga händelser i det här intervallet';

  @override
  String get calendarJoinMeet => 'Anslut till mötet';

  @override
  String get calendarJoinAndRecord => 'Anslut och spela in';

  @override
  String get calendarRecordFailed => 'Kunde inte starta inspelningen';

  @override
  String get calendarFromCalendar => 'Från kalender';

  @override
  String get calendarLinkedMeeting => 'Länkat möte';

  @override
  String get calendarToday => 'Idag';

  @override
  String get calendarAllDay => 'Heldag';

  @override
  String calendarWeekNumber(int number) {
    return 'Vecka $number';
  }

  @override
  String get calendarPreviousPeriod => 'Föregående';

  @override
  String get calendarNextPeriod => 'Nästa';

  @override
  String calendarLastSynced(String time) {
    return 'Synkad $time';
  }

  @override
  String get calendarNeverSynced => 'Inte synkad ännu';

  @override
  String get calendarSyncing => 'Synkar…';

  @override
  String get calendarViewDay => 'Dag';

  @override
  String get calendarShow => 'Visa';

  @override
  String get calendarHide => 'Dölj';

  @override
  String get calendarRsvpGoing => 'Kommer du?';

  @override
  String get calendarRsvpYes => 'Ja';

  @override
  String get calendarRsvpNo => 'Nej';

  @override
  String get calendarRsvpMaybe => 'Kanske';

  @override
  String get calendarRsvpFailed => 'Kunde inte uppdatera ditt svar';

  @override
  String get calendarNewEvent => 'Ny händelse';

  @override
  String get calendarComposerTitleHint => 'Lägg till en titel';

  @override
  String get calendarComposerStarts => 'Börjar';

  @override
  String get calendarComposerEnds => 'Slutar';

  @override
  String get calendarComposerDate => 'Datum';

  @override
  String get calendarComposerEndDate => 'Sista dag';

  @override
  String get calendarComposerGuestsHint => 'Lägg till gäster med e-post';

  @override
  String get calendarComposerMeet => 'Lägg till en Google Meet-länk';

  @override
  String get calendarComposerLocationHint => 'Lägg till en plats';

  @override
  String get calendarComposerDescriptionHint => 'Lägg till en beskrivning';

  @override
  String get calendarComposerCalendar => 'Kalender';

  @override
  String get calendarComposerTitleRequired =>
      'Lägg till en titel för att spara händelsen';

  @override
  String get calendarComposerInvalidGuests =>
      'En av gästernas e-postadresser är ogiltig';

  @override
  String get calendarComposerEndBeforeStart =>
      'Händelsen måste sluta efter att den har börjat';

  @override
  String get calendarComposerSaveFailed =>
      'Det gick inte att skapa händelsen. Försök igen.';

  @override
  String get calendarComposerGuestsNotified =>
      'Gästerna får en e-postinbjudan från Google.';

  @override
  String get calendarDeleteEvent => 'Ta bort händelse';

  @override
  String calendarDeleteConfirmTitle(String title) {
    return 'Ta bort ”$title”?';
  }

  @override
  String get calendarDeleteConfirmBody => 'Den tas bort från Google Calendar.';

  @override
  String get calendarDeleteConfirmGuests =>
      'Den tas bort från Google Calendar, och alla gäster får veta att den har avbokats.';

  @override
  String get calendarDeleteConfirmInvite =>
      'Den tas bort bara från din kalender. Arrangören och de andra gästerna behåller den.';

  @override
  String get calendarDeleteConfirmRecurring =>
      'Bara den här förekomsten tas bort; resten av serien finns kvar.';

  @override
  String get calendarDeleteFailed =>
      'Det gick inte att ta bort händelsen. Försök igen.';

  @override
  String get calendarMoveFailed =>
      'Det gick inte att flytta händelsen. Den återgick till sin ursprungliga plats.';

  @override
  String get activityCreatedCalendarEvent => 'Skapade en kalenderhändelse';

  @override
  String get activityMovedCalendarEvent => 'Flyttade en kalenderhändelse';

  @override
  String get activityDeletedCalendarEvent => 'Tog bort en kalenderhändelse';

  @override
  String get calendarAddAccount => 'Lägg till kalenderkonto';

  @override
  String get calendarSettingsTitle => 'Google Calendar';

  @override
  String get calendarSettingsDescription =>
      'Anslut ett Google-konto för att synka händelser till det här arbetsområdet. De här kalendrarna är dina här.';

  @override
  String get calendarSyncNow => 'Synka nu';

  @override
  String get calendarNoWorkspace =>
      'Välj en arbetsyta för att se dess kalender';

  @override
  String get notificationMeetingStartsSoon => 'Mötet börjar snart';

  @override
  String get notifyMeetingStartsSoon =>
      'När ett kalendermöte är på väg att börja';

  @override
  String get notificationCalendarAuthExpiredTitle => 'Kalender frånkopplad';

  @override
  String notificationCalendarAuthExpiredBody(String email) {
    return 'Återanslut $email för att fortsätta synka';
  }

  @override
  String get notificationCalendarAuthExpiredBodyNoEmail =>
      'Återanslut din kalender för att fortsätta synka';

  @override
  String get notifyCalendarAuthExpired =>
      'När ett kalenderkonto behöver återanslutas';

  @override
  String get notificationRigStatusChanged => 'Uppdateringar av avskild miljö';

  @override
  String get notifyRigStatusChanged =>
      'När en avskild miljö tas över, återtas eller misslyckas';

  @override
  String get notificationRigTakenOver => 'Avskild miljö övertagen';

  @override
  String get notificationRigTakenOverBody =>
      'En person kör maskinen; agenten kan titta men inte agera.';

  @override
  String get notificationRigReleased => 'Kontroll av avskild miljö släppt';

  @override
  String get notificationRigReleasedBody => 'Agenten har maskinen tillbaka.';

  @override
  String get notificationRigReclaimed => 'Avskild miljö återtagen';

  @override
  String get notificationRigReclaimedBodyIdle =>
      'Den stod overksam, så maskinen stängdes för att frigöra minne.';

  @override
  String get notificationRigReclaimedBodyTtl =>
      'Den nådde tidsgränsen och stängdes.';

  @override
  String get notificationRigFailed => 'Avskild miljö misslyckades';

  @override
  String get notificationRigFailedBody =>
      'Hypervisorn dog under den. Öppna maskinen igen för att fortsätta.';

  @override
  String get calendarAlertLeadTime => 'Förvarningstid';

  @override
  String get calendarAlertLeadTimeSubtitle =>
      'Hur långt före ett möte du ska aviseras';

  @override
  String calendarConnectedAs(String email) {
    return 'Ansluten som $email';
  }

  @override
  String calendarAttendeesCount(int count) {
    return '$count deltagare';
  }

  @override
  String get calendarEventLabel => 'Händelse';

  @override
  String get calendarRecurring => 'Återkommande händelse';

  @override
  String get calendarGoogleMeet => 'Google Meet';

  @override
  String get calendarOrganizer => 'Organisatör';

  @override
  String get calendarYou => 'Du';

  @override
  String get calendarShowFewer => 'Visa färre';

  @override
  String get calendarRsvpAwaiting => 'Väntar';

  @override
  String calendarParticipantsCount(int count) {
    return '$count deltagare';
  }

  @override
  String calendarSeeAllParticipants(int count) {
    return 'Visa alla $count deltagare';
  }

  @override
  String calendarRsvpCountYes(int count) {
    return '$count ja';
  }

  @override
  String calendarRsvpCountNo(int count) {
    return '$count nej';
  }

  @override
  String calendarRsvpCountMaybe(int count) {
    return '$count kanske';
  }

  @override
  String calendarRsvpCountAwaiting(int count) {
    return '$count väntar';
  }

  @override
  String calendarLeadMinutesOption(int count) {
    return '$count minuter';
  }

  @override
  String get openInEditorPrompt => 'Öppna i vilken redigerare?';

  @override
  String openInIde(String editor) {
    return 'Öppna i $editor';
  }

  @override
  String failedToOpenInIde(String editor, String error) {
    return 'Kunde inte öppna $editor: $error';
  }

  @override
  String get profileSearchHint => 'Sök pull requests…';

  @override
  String get stopAgentRun => 'Stoppa körning';

  @override
  String get stopAgentRunConfirm =>
      'Stoppa den här körningen? Pågående arbete går förlorat.';

  @override
  String get inProgress => 'Pågår';

  @override
  String get drafts => 'Utkast';

  @override
  String get sortOldest => 'Äldst';

  @override
  String get sortLargest => 'Störst';

  @override
  String get prFilterTooltip => 'Filter';

  @override
  String prFilterActiveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count aktiva filter',
      one: '1 aktivt filter',
    );
    return '$_temp0';
  }

  @override
  String get prFilterAddFilter => 'Lägg till filter…';

  @override
  String get prFilterFieldHint => 'Filtrera…';

  @override
  String get prFilterCategoryStatus => 'Status';

  @override
  String get prFilterCategoryAuthor => 'Författare';

  @override
  String get prFilterCategoryReviewer => 'Granskare';

  @override
  String get prFilterCategoryContent => 'Innehåll';

  @override
  String get prFilterCategoryRepoOwner => 'Arkivägare';

  @override
  String get prFilterCategoryRepoName => 'Arkivnamn';

  @override
  String get prFilterCategoryOpenedDate => 'Öppningsdatum';

  @override
  String get prFilterCategoryUpdatedDate => 'Uppdateringsdatum';

  @override
  String get prFilterQuickToReview => 'Snabb att granska';

  @override
  String get prFilterClearAll => 'Rensa filter';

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
      other: '$count alternativ som inte matchar någon pull request',
      one: '1 alternativ som inte matchar någon pull request',
    );
    return '$_temp0';
  }

  @override
  String get prFilterContentHint => 'Titel eller brödtext innehåller…';

  @override
  String get prFilterNoOptions => 'Inga matchande alternativ';

  @override
  String get prFilterChipIs => 'är';

  @override
  String get prFilterChipIsAnyOf => 'är någon av';

  @override
  String get prFilterChipContains => 'innehåller';

  @override
  String get prFilterChipSince => 'sedan';

  @override
  String get prFilterAddFilterButton => 'Lägg till filter';

  @override
  String prFilterClearCategory(String category) {
    return 'Rensa $category-filter';
  }

  @override
  String get prFilterCurrentUser => 'Aktuell användare';

  @override
  String get prStatusDraft => 'Utkast';

  @override
  String get prStatusOpen => 'Öppen';

  @override
  String get prStatusInReview => 'Under granskning';

  @override
  String get prStatusChangesRequested => 'Ändringar begärda';

  @override
  String get prStatusApproved => 'Godkänd';

  @override
  String get prStatusMerged => 'Sammanslagen';

  @override
  String get prStatusClosed => 'Stängd';

  @override
  String get prDateWindowDay => '1 dag sedan';

  @override
  String get prDateWindowThreeDays => '3 dagar sedan';

  @override
  String get prDateWindowWeek => '1 vecka sedan';

  @override
  String get prDateWindowMonth => '1 månad sedan';

  @override
  String get prDateWindowThreeMonths => '3 månader sedan';

  @override
  String get prDateWindowSixMonths => '6 månader sedan';

  @override
  String get prDateWindowYear => '1 år sedan';

  @override
  String get prDisplayOptions => 'Visningsalternativ';

  @override
  String get prDisplayGrouping => 'Gruppering';

  @override
  String get prDisplayOrdering => 'Sortering';

  @override
  String get prDisplayShowDrafts => 'Visa utkast';

  @override
  String get prDisplayMergedWindow => 'Sammanslagningsfönster';

  @override
  String get prDisplayMergedWindowDay => 'Senaste dagen';

  @override
  String get prDisplayMergedWindowWeek => 'Senaste veckan';

  @override
  String get prDisplayMergedWindowMonth => 'Senaste månaden';

  @override
  String get prDisplayProperties => 'Visningsegenskaper';

  @override
  String get prGroupingRepository => 'Arkiv';

  @override
  String get prGroupingAuthor => 'Författare';

  @override
  String get prGroupingStatus => 'Status';

  @override
  String get prGroupingNone => 'Ingen gruppering';

  @override
  String get prPropertyRepository => 'Arkiv';

  @override
  String get prPropertyId => 'ID';

  @override
  String get prPropertyBranch => 'Gren';

  @override
  String get prPropertyUpdated => 'Uppdaterad';

  @override
  String get prPropertyAuthor => 'Författare';

  @override
  String get prPropertyChecks => 'Kontroller';

  @override
  String get prPropertyDiff => 'Diff';

  @override
  String get prPropertyComments => 'Kommentarer';

  @override
  String get keybindingOpenFilterMenu => 'Öppna filtermeny';

  @override
  String countSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count valda',
      one: '1 vald',
    );
    return '$_temp0';
  }

  @override
  String get summary => 'Sammanfattning';

  @override
  String get kbMove => 'flytta';

  @override
  String get kbSearch => 'sök';

  @override
  String get kbViewed => 'visad';

  @override
  String get kbCollapse => 'fäll ihop';

  @override
  String get appearance => 'Utseende';

  @override
  String get appearanceSettingsDescription => 'Tema, språk och typografi.';

  @override
  String get notificationsSettingsDescription =>
      'Välj vilka agent- och arbetsytehändelser som aviserar dig.';

  @override
  String get advanced => 'Avancerat';

  @override
  String get accounts => 'Konton';

  @override
  String get mcpServers => 'MCP-servrar';

  @override
  String get remoteControlAndDevices => 'Fjärrstyrning och enheter';

  @override
  String get remoteControlAndDevicesSettingsDescription =>
      'Parkoppla telefoner och konfigurera fjärrstyrningsservern.';

  @override
  String get voiceAndMeetingsSettingsDescription =>
      'Tal- och diariseringsmodellerna den här servern kör.';

  @override
  String get needsSetupLabel => 'Behöver konfigureras';

  @override
  String get collapseSidebar => 'Fäll ihop sidofält';

  @override
  String get expandSidebar => 'Visa sidofält';

  @override
  String get filterSpacesHint => 'Filtrera ytor';

  @override
  String noSpacesMatch(String query) {
    return 'Inga ytor matchar \"$query\"';
  }

  @override
  String get privacy => 'Integritet';

  @override
  String get sendDiffContentTitle => 'Skicka diffinnehåll till AI-adaptern';

  @override
  String get diffSharingOnSubtitle =>
      'Råa diffrader ingår i agentpromptar för djupare granskning.';

  @override
  String get diffSharingOffSubtitle =>
      'Agenter använder bara strukturerad metadata (filsökvägar, radnummer, PR-beskrivning); ingen rå kod lämnar appen.';

  @override
  String get errorReportingTitle => 'Dela kraschrapporter';

  @override
  String get errorReportingOnSubtitle =>
      'Diagnostik för krasch, fel och prestanda skickas för att hjälpa till att rätta buggar.';

  @override
  String get errorReportingOffSubtitle =>
      'Diagnostik är av. Inga krasch- eller felrapporter skickas.';

  @override
  String get onboardingDiagnosticsTitle =>
      'Hjälp till att förbättra Control Center';

  @override
  String get onboardingDiagnosticsSubtitle =>
      'Skicka diagnostik för krasch, fel och prestanda så att vi kan rätta problem snabbare. Du kan ändra det när som helst under Inställningar → Integritet.';

  @override
  String get usageAnalyticsTitle => 'Dela användningsstatistik';

  @override
  String get usageAnalyticsOnSubtitle =>
      'Alla klienter till den här servern skickar pseudonymiserade användningshändelser (skärmar, åtgärder, antal). Aldrig namn, meddelandeinnehåll, filsökvägar eller e-postadresser.';

  @override
  String get usageAnalyticsOffSubtitle =>
      'Användningsstatistik är av. Ingen klient till den här servern skickar användningshändelser.';

  @override
  String get usageAnalyticsManagedOnSubtitle =>
      'Klienterna till den här servern skickar pseudonymiserade användningshändelser. Bara serverns operatör kan ändra det.';

  @override
  String get usageAnalyticsManagedOffSubtitle =>
      'Användningsstatistik är av på den här servern. Bara serverns operatör kan ändra det.';

  @override
  String get onboardingUsageAnalyticsSubtitle =>
      'Skicka pseudonymiserade användningshändelser från alla klienter till den här servern så att vi ser vilka funktioner som hjälper. Aldrig namn, meddelandeinnehåll, filsökvägar eller e-postadresser. Du kan ändra det när som helst under Inställningar → Integritet.';

  @override
  String get blocked => 'Blockerad';

  @override
  String get idle => 'Overksam';

  @override
  String get noRunsYet => 'Inga körningar ännu';

  @override
  String get copyPath => 'Kopiera sökväg';

  @override
  String get copyRelativePath => 'Kopiera relativ sökväg';

  @override
  String get nameRequired => 'Namn krävs';

  @override
  String get import => 'Importera';

  @override
  String watchVideoOn(String provider) {
    return 'Titta på video på $provider';
  }

  @override
  String get branchTemplate => 'Mall för grenamn';

  @override
  String get branchTemplateDescription =>
      'Mönster för grenen som skapas när ett ärende startas i ett isolerat worktree.';

  @override
  String branchTemplatePreview(String example) {
    return 'Exempel: $example';
  }

  @override
  String get deletePipelineRun => 'Ta bort pipelinekörning';

  @override
  String deletePipelineRunConfirm(String pipeline) {
    return 'Ta bort den här körningen av \"$pipeline\"? Det går inte att ångra.';
  }

  @override
  String errorDeletingPipelineRun(String error) {
    return 'Fel vid borttagning av pipelinekörning: $error';
  }

  @override
  String get deleteTicket => 'Ta bort ärende';

  @override
  String get ticketStartNeedsSpace => 'Ingen yta att arbeta i';

  @override
  String get ticketStartWithAi => 'Starta med AI';

  @override
  String get ticketOpenConversation => 'Öppna samtal';

  @override
  String get ticketStartNoModelTitle => 'Ingen standardmodell';

  @override
  String get ticketStartNoModelBody =>
      'Att starta ett ärende med AI använder arbetsytans standardmodell, och ingen är angiven. Välj en i Inställningar och starta sedan igen.';

  @override
  String get ticketStartOpenModels => 'Öppna modellinställningar';

  @override
  String deleteTicketConfirm(String title) {
    return 'Ta bort \"$title\"? Det går inte att ångra.';
  }

  @override
  String errorDeletingTicket(String error) {
    return 'Fel vid borttagning av ärende: $error';
  }

  @override
  String deleteWorkspaceConfirm(String name) {
    return 'Ta bort \"$name\"? Länkade arkiv på disk rörs inte.';
  }

  @override
  String errorDeletingWorkspace(String error) {
    return 'Fel vid borttagning av arbetsyta: $error';
  }

  @override
  String get indexCode => 'Indexera kod';

  @override
  String get indexNoGrammars => 'Kodgrammatik inte installerad';

  @override
  String get indexFailed => 'Indexering misslyckades';

  @override
  String indexedSymbolsCount(int count) {
    return '$count symboler indexerade';
  }

  @override
  String get nodeConfigReducer => 'Reducerare';

  @override
  String get nodeConfigReducerHelp =>
      'Hur sammanslagning sker när den här utdatanyckeln redan har ett värde';

  @override
  String get nodeConfigTimeoutMs => 'Timeout (ms)';

  @override
  String get nodeConfigRetryAttempts => 'Antal omförsök';

  @override
  String get nodeConfigContinueOnFail =>
      'Fortsätt om det här steget misslyckas';

  @override
  String get nodeConfigOutputSchema => 'Utdataschema (JSON)';

  @override
  String get nodeConfigOutputSchemaHelp =>
      'JSON Schema som stegets utdata måste uppfylla';

  @override
  String get nodeConfigBackupRetentionDays =>
      'Radera säkerhetskopior äldre än (dagar)';

  @override
  String get nodeConfigBackupRetentionDaysHelp =>
      'Endast kopior från den här arbetsytan raderas. Ange ett positivt antal dagar.';

  @override
  String get diffLineDisplay => 'Långa rader i diffar';

  @override
  String get diffLineDisplayDescription =>
      'Bryt långa rader eller rulla dem vågrätt';

  @override
  String get diffLineWrap => 'Bryt rader';

  @override
  String get diffLineScroll => 'Rulla vågrätt';

  @override
  String get actions => 'Åtgärder';

  @override
  String get activate => 'Aktivera';

  @override
  String get activity => 'Aktivitet';

  @override
  String get activitySearchHint => 'Sök aktivitet';

  @override
  String get activityNoMatches => 'Ingen aktivitet matchar dina filter';

  @override
  String activityPageRange(int start, int end, int total) {
    return '$start–$end av $total';
  }

  @override
  String get activityPreviousPage => 'Föregående sida';

  @override
  String get activityNextPage => 'Nästa sida';

  @override
  String get activityNetworkLocal => 'Localhost';

  @override
  String activityFilterIp(String ip) {
    return 'IP $ip';
  }

  @override
  String activityFilterCountry(String country) {
    return 'Land $country';
  }

  @override
  String get activitySavedWorkspaceLogo => 'Sparade arbetsytans logotyp';

  @override
  String activityVerbCreated(String target) {
    return 'Skapade $target';
  }

  @override
  String activityVerbUpdated(String target) {
    return 'Uppdaterade $target';
  }

  @override
  String activityVerbDeleted(String target) {
    return 'Tog bort $target';
  }

  @override
  String activityVerbAdded(String target) {
    return 'Lade till $target';
  }

  @override
  String activityVerbRemoved(String target) {
    return 'Tog bort $target';
  }

  @override
  String activityVerbInvited(String target) {
    return 'Bjöd in $target';
  }

  @override
  String activityVerbChanged(String target) {
    return 'Ändrade $target';
  }

  @override
  String activityVerbStarted(String target) {
    return 'Startade $target';
  }

  @override
  String activityVerbStopped(String target) {
    return 'Stoppade $target';
  }

  @override
  String activityVerbWrote(String target) {
    return 'Skrev $target';
  }

  @override
  String get activityTargetAgent => 'agent';

  @override
  String get activityTargetTicket => 'ärende';

  @override
  String get activityTargetWorkspace => 'arbetsyta';

  @override
  String get activityTargetRepository => 'arkiv';

  @override
  String get activityTargetMember => 'medlem';

  @override
  String get activityTargetInvite => 'inbjudan';

  @override
  String get activityTargetSpace => 'yta';

  @override
  String get activityTargetMessage => 'meddelande';

  @override
  String get activityTargetCache => 'cache';

  @override
  String get activityTargetFile => 'fil';

  @override
  String get activityTargetPipeline => 'pipeline';

  @override
  String get activityTargetProvider => 'leverantör';

  @override
  String get activityTargetModel => 'modell';

  @override
  String get activityTargetSkill => 'färdighet';

  @override
  String get activityTargetTodo => 'att göra';

  @override
  String get activityTargetMeeting => 'möte';

  @override
  String get activityTargetProject => 'projekt';

  @override
  String get activityTargetTeam => 'team';

  @override
  String get activityTargetDevice => 'enhet';

  @override
  String get activityTargetPreference => 'inställning';

  @override
  String get activityTargetBudget => 'budget';

  @override
  String activityVerbApproved(String target) {
    return 'Godkände $target';
  }

  @override
  String activityVerbArchived(String target) {
    return 'Arkiverade $target';
  }

  @override
  String activityVerbAssigned(String target) {
    return 'Tilldelade $target';
  }

  @override
  String activityVerbBackedUp(String target) {
    return 'Säkerhetskopierade $target';
  }

  @override
  String activityVerbCancelled(String target) {
    return 'Avbröt $target';
  }

  @override
  String activityVerbCleared(String target) {
    return 'Rensade $target';
  }

  @override
  String activityVerbClosed(String target) {
    return 'Stängde $target';
  }

  @override
  String activityVerbCommitted(String target) {
    return 'Committade $target';
  }

  @override
  String activityVerbCompacted(String target) {
    return 'Kompakterade $target';
  }

  @override
  String activityVerbCompleted(String target) {
    return 'Slutförde $target';
  }

  @override
  String activityVerbConnected(String target) {
    return 'Anslöt $target';
  }

  @override
  String activityVerbContinued(String target) {
    return 'Fortsatt $target';
  }

  @override
  String activityVerbDisconnected(String target) {
    return 'Kopplade från $target';
  }

  @override
  String activityVerbDispatched(String target) {
    return 'Skickade ut $target';
  }

  @override
  String activityVerbDrained(String target) {
    return 'Tömde $target';
  }

  @override
  String activityVerbEnrolled(String target) {
    return 'Registrerade $target';
  }

  @override
  String activityVerbEstimated(String target) {
    return 'Uppskattade $target';
  }

  @override
  String activityVerbImported(String target) {
    return 'Importerade $target';
  }

  @override
  String activityVerbInstalled(String target) {
    return 'Installerade $target';
  }

  @override
  String activityVerbKilled(String target) {
    return 'Avslutade $target';
  }

  @override
  String activityVerbMarked(String target) {
    return 'Markerade $target';
  }

  @override
  String activityVerbMerged(String target) {
    return 'Slog samman $target';
  }

  @override
  String activityVerbOpened(String target) {
    return 'Öppnade $target';
  }

  @override
  String activityVerbPaused(String target) {
    return 'Pausade $target';
  }

  @override
  String activityVerbPolled(String target) {
    return 'Frågade $target';
  }

  @override
  String activityVerbPrepared(String target) {
    return 'Förberedde $target';
  }

  @override
  String activityVerbProcessed(String target) {
    return 'Bearbetade $target';
  }

  @override
  String activityVerbPublished(String target) {
    return 'Publicerade $target';
  }

  @override
  String activityVerbRefined(String target) {
    return 'Förfinade $target';
  }

  @override
  String activityVerbRefreshed(String target) {
    return 'Uppdaterade $target';
  }

  @override
  String activityVerbRegistered(String target) {
    return 'Registrerade $target';
  }

  @override
  String activityVerbRenamed(String target) {
    return 'Bytte namn på $target';
  }

  @override
  String activityVerbReordered(String target) {
    return 'Ändrade ordning på $target';
  }

  @override
  String activityVerbResponded(String target) {
    return 'Svarade på $target';
  }

  @override
  String activityVerbRestored(String target) {
    return 'Återställde $target';
  }

  @override
  String activityVerbResumed(String target) {
    return 'Återupptog $target';
  }

  @override
  String activityVerbRetried(String target) {
    return 'Försökte igen med $target';
  }

  @override
  String activityVerbReverted(String target) {
    return 'Ångrade $target';
  }

  @override
  String activityVerbReviewed(String target) {
    return 'Granskade $target';
  }

  @override
  String activityVerbRan(String target) {
    return 'Körde $target';
  }

  @override
  String activityVerbSelected(String target) {
    return 'Valde $target';
  }

  @override
  String activityVerbSent(String target) {
    return 'Skickade $target';
  }

  @override
  String activityVerbStaged(String target) {
    return 'Stagade $target';
  }

  @override
  String activityVerbSteered(String target) {
    return 'Styrde $target';
  }

  @override
  String activityVerbSubmitted(String target) {
    return 'Skickade in $target';
  }

  @override
  String activityVerbSynced(String target) {
    return 'Synkade $target';
  }

  @override
  String activityVerbToggled(String target) {
    return 'Växlade $target';
  }

  @override
  String activityVerbUninstalled(String target) {
    return 'Avinstallerade $target';
  }

  @override
  String activityVerbUnstaged(String target) {
    return 'Avstagade $target';
  }

  @override
  String get activityTargetActionPolicy => 'åtgärdspolicy';

  @override
  String get activityTargetGoalRun => 'målkörning';

  @override
  String get activityTargetRunLog => 'körningslogg';

  @override
  String get activityTargetWorkingMemory => 'arbetsminne';

  @override
  String get activityTargetRoutingPolicy => 'dirigeringspolicy';

  @override
  String get activityTargetAutonomy => 'autonomi';

  @override
  String get activityTargetCalendar => 'kalender';

  @override
  String get activityTargetChecker => 'kontroll';

  @override
  String get activityTargetEditor => 'redigerare';

  @override
  String get activityTargetConfirmation => 'bekräftelse';

  @override
  String get activityTargetTunnel => 'tunnel';

  @override
  String get activityTargetConversation => 'samtal';

  @override
  String get activityTargetCredentials => 'inloggningsuppgifter';

  @override
  String get activityTargetDictation => 'diktering';

  @override
  String get activityTargetAgentRun => 'agentkörning';

  @override
  String get activityTargetEvalSuite => 'eval-svit';

  @override
  String get activityTargetWorker => 'worker';

  @override
  String get activityTargetWorktree => 'worktree';

  @override
  String get activityTargetMcpServer => 'MCP-server';

  @override
  String get activityTargetMemoryAccessGrant => 'minnesåtkomst';

  @override
  String get activityTargetMemoryDomain => 'minnesdomän';

  @override
  String get activityTargetMemoryFact => 'minnesfakta';

  @override
  String get activityTargetMemoryPolicy => 'minnespolicy';

  @override
  String get activityTargetFeed => 'flöde';

  @override
  String get activityTargetNote => 'anteckning';

  @override
  String get activityTargetPipelineRun => 'pipelinekörning';

  @override
  String get activityTargetPipelineTrigger => 'pipelinetrigger';

  @override
  String get activityTargetPlan => 'plan';

  @override
  String get activityTargetPullRequest => 'pull request';

  @override
  String get activityTargetReview => 'granskning';

  @override
  String get activityTargetProcess => 'process';

  @override
  String get activityTargetProviderPolicy => 'leverantörspolicy';

  @override
  String get activityTargetReaction => 'reaktion';

  @override
  String get activityTargetReviewSpace => 'granskningsyta';

  @override
  String get activityTargetReviewStudio => 'granskningsstudio';

  @override
  String get activityTargetServerData => 'serverdata';

  @override
  String get activityTargetSoundscape => 'ljudlandskap';

  @override
  String get activityTargetSession => 'session';

  @override
  String get activityTargetTerminal => 'terminal';

  @override
  String get activityTargetTicketLink => 'ärendelänk';

  @override
  String get activityTargetTicketSync => 'ärendesynk';

  @override
  String get activityTargetProfile => 'profil';

  @override
  String get activityTargetVoiceProfile => 'röstprofil';

  @override
  String get activityTargetWeather => 'väderprognos';

  @override
  String get activityTargetWorkProduct => 'arbetsprodukt';

  @override
  String get activityChangedMemberRole => 'Ändrade en medlems roll';

  @override
  String get activityChangedMemberRepoAccess =>
      'Ändrade en medlems arkivåtkomst';

  @override
  String get activityRefreshedWeather => 'Uppdaterade väderprognosen';

  @override
  String get activitySetWeatherLocation => 'Angav väderplats';

  @override
  String get activityClearedWeatherLocation => 'Rensade väderplats';

  @override
  String get activityMarkedAllArticlesRead =>
      'Markerade alla artiklar som lästa';

  @override
  String get activityMarkedArticleRead => 'Markerade en artikel som läst';

  @override
  String get activityUpdatedSavedArticle => 'Uppdaterade en sparad artikel';

  @override
  String get activityTookOverSession => 'Tog över sessionen';

  @override
  String get activityHandedBackSession => 'Lämnade tillbaka sessionen';

  @override
  String get activityCommittedAndPushed => 'Committade och pushade';

  @override
  String get activityBackedUpServer => 'Säkerhetskopierade serverdatan';

  @override
  String get activityRespondedToInvitation => 'Svarade på evenemangsinbjudan';

  @override
  String get activityDisconnectedCalendar => 'Kopplade från kalendern';

  @override
  String get activityMarkedFileViewed => 'Markerade en fil som visad';

  @override
  String get activityRespondedToApproval =>
      'Svarade på en godkännandeförfrågan';

  @override
  String get activityChangedTunnel => 'Ändrade tunnelinställningen';

  @override
  String get activitySentMessageToAgent =>
      'Skickade ett meddelande till agenten';

  @override
  String get activityOpenedReviewSpace => 'Öppnade granskningsytan';

  @override
  String get activityOpenedStandingConversation =>
      'Öppnade det stående samtalet';

  @override
  String get activityStartedRecording => 'Startade inspelningen';

  @override
  String get activityStoppedRecording => 'Stoppade inspelningen';

  @override
  String get activityToggledMcpServer => 'Växlade MCP-servern';

  @override
  String get activitySavedApiKey => 'Sparade en API-nyckel';

  @override
  String get activityRemovedProviderCredential =>
      'Tog bort inloggningsuppgifter för en leverantör';

  @override
  String get activityUpdatedLinkedRepos => 'Uppdaterade de länkade arkiven';

  @override
  String get activityUnlinkedRepo => 'Avlänkade ett arkiv';

  @override
  String get activityUpdatedActionItem => 'Uppdaterade en åtgärdspunkt';

  @override
  String get activityAdoptedFirstModelPick =>
      'Valde en modell som blev arbetsytans standard';

  @override
  String adRulesCount(int count) {
    return '$count annonsregler';
  }

  @override
  String get adapter => 'Adapter';

  @override
  String get adapters => 'Adaptrar';

  @override
  String get adaptersAutoDetected =>
      'Automatiskt hittade agentkörare på den här maskinen. Installera saknade CLI-verktyg för att aktivera fler körare.';

  @override
  String get add => 'Lägg till';

  @override
  String get addAComment => 'Lägg till en kommentar';

  @override
  String get addAReaction => 'Lägg till en reaktion';

  @override
  String get addASuggestion => 'Lägg till ett förslag';

  @override
  String get addEmoji => 'Lägg till emoji';

  @override
  String get addFeed => 'Lägg till flöde';

  @override
  String get addressBarHint => 'Ange en URL';

  @override
  String get addFromFile => 'Lägg till från fil';

  @override
  String get addGif => 'Lägg till GIF';

  @override
  String get addLocalCheckoutDescription =>
      'Lägg till en lokal checkout för att börja rikta den från den här arbetsytan.';

  @override
  String get addRepository => 'Lägg till arkiv';

  @override
  String addSelectedRepositories(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Lägg till $count arkiv',
      one: 'Lägg till arkiv',
    );
    return '$_temp0';
  }

  @override
  String get addRepoBrowseIntro =>
      'Bläddra bland mapparna på maskinen som kör servern och välj git-checkouts att registrera.';

  @override
  String get selectThisFolder => 'Välj den här mappen';

  @override
  String get deselectThisFolder => 'Avmarkera den här mappen';

  @override
  String get goUp => 'Upp';

  @override
  String get noSubfoldersHere => 'Inga undermappar här';

  @override
  String get notAGitRepository => 'Den här mappen är inte ett git-arkiv.';

  @override
  String get addToken => 'Lägg till token';

  @override
  String get addWorkspace => 'Lägg till arbetsyta';

  @override
  String get addWorkspaceEllipsis => 'Lägg till arbetsyta…';

  @override
  String get added => 'Tillagd';

  @override
  String get addingEllipsis => 'Lägger till…';

  @override
  String get agent => 'Agent';

  @override
  String conversationCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count samtal',
      one: '1 samtal',
    );
    return '$_temp0';
  }

  @override
  String conversationChildrenRunning(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count arbetar',
      one: '1 arbetar',
    );
    return '$_temp0';
  }

  @override
  String get conversationShowChildren => 'Visa delsamtal';

  @override
  String get conversationHideChildren => 'Dölj delsamtal';

  @override
  String conversationTreeMenu(String title) {
    return 'Alternativ för $title';
  }

  @override
  String childConversationOpenParent(String parent) {
    return 'Öppna $parent';
  }

  @override
  String get childConversationParent => 'Överordnat samtal';

  @override
  String get childConversationClose => 'Stäng';

  @override
  String get childConversationTask => 'Uppgift';

  @override
  String get agentName => 'Agentnamn';

  @override
  String get agents => 'Agenter';

  @override
  String get usersMentionSection => 'Personer';

  @override
  String get ticketsMentionSection => 'Ärenden';

  @override
  String get pullRequestsMentionSection => 'Pull requests';

  @override
  String get meetingsMentionSection => 'Möten';

  @override
  String get entityRefTicketFallback => 'Ärende';

  @override
  String get entityRefPrFallback => 'Pull request';

  @override
  String get entityRefMeetingFallback => 'Möte';

  @override
  String get aiReview => 'AI-granskning';

  @override
  String get all => 'Alla';

  @override
  String get allCommits => 'Alla commits';

  @override
  String get allSources => 'Alla källor';

  @override
  String get allow => 'Tillåt';

  @override
  String get apiKeys => 'API-nycklar';

  @override
  String get appFont => 'Appteckensnitt';

  @override
  String get appLogLevelDebugDescription =>
      'Lägger till detaljerade spår – för utveckling.';

  @override
  String get appLogLevelDebugLabel => 'Felsökning';

  @override
  String get appLogLevelErrorDescription => 'Bara oväntade fel och undantag.';

  @override
  String get appLogLevelErrorLabel => 'Fel';

  @override
  String get appLogLevelInfoDescription =>
      'Lägger till livscykel- och statusmeddelanden.';

  @override
  String get appLogLevelInfoLabel => 'Info';

  @override
  String get appLogLevelNoneDescription => 'Ingen konsolutdata alls.';

  @override
  String get appLogLevelNoneLabel => 'Ingen';

  @override
  String get appLogLevelVerboseDescription =>
      'Allt. Extremt pratigt – använd bara vid felsökning.';

  @override
  String get appLogLevelVerboseLabel => 'Utförlig';

  @override
  String get appLogLevelWarningDescription =>
      'Lägger till varningar och återställningsbara problem.';

  @override
  String get appLogLevelWarningLabel => 'Varning';

  @override
  String get appearanceLanguage => 'Utseende och språk';

  @override
  String get apply => 'Tillämpa';

  @override
  String get approve => 'Godkänn';

  @override
  String get quickApprovePullRequest => 'Godkänn den här pull requesten';

  @override
  String get githubBotAccount => 'Bot';

  @override
  String get agentApprovalRequired => 'Godkännande krävs';

  @override
  String agentApprovalsMoreWaiting(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count till väntar',
      one: '1 till väntar',
    );
    return '$_temp0';
  }

  @override
  String get approved => 'Godkänd';

  @override
  String get articleNoun => 'Artikel';

  @override
  String get articlesSubscribed => 'Artiklar från dina prenumererade flöden.';

  @override
  String get askAi => 'Fråga AI';

  @override
  String get askAiReviewDescription => 'Be AI granska den här PR:en';

  @override
  String get assignees => 'Tilldelade';

  @override
  String get attachImage => 'Bifoga bild';

  @override
  String get audioInput => 'Ljudingång';

  @override
  String get audioOutput => 'Ljudutgång';

  @override
  String get authenticationToken => 'Autentiseringstoken';

  @override
  String get autoRecommended => 'Auto (rekommenderas)';

  @override
  String get available => 'Tillgänglig';

  @override
  String get back => 'Tillbaka';

  @override
  String get backLabel => 'Tillbaka';

  @override
  String get backend => 'Backend';

  @override
  String get blockAdsTrackers => 'Blockera annonser, spårare och cookie-rutor';

  @override
  String get blocking => 'Blockerar';

  @override
  String get bookmarkLabel => 'Bokmärke';

  @override
  String get briefDescription => 'Kort beskrivning';

  @override
  String get bugLabel => 'Bugg';

  @override
  String get bundledDefaultsNeverUpdated =>
      'Medföljande standardvärden – aldrig uppdaterade';

  @override
  String get cancel => 'Avbryt';

  @override
  String get cancelEdit => 'Avbryt redigering';

  @override
  String get categoryNavigation => 'Navigering';

  @override
  String get change => 'Ändra';

  @override
  String get changesRequested => 'Ändringar begärda';

  @override
  String get spacesMentionSection => 'Ytor';

  @override
  String get checkForUpdates => 'Sök efter uppdateringar';

  @override
  String get checking => 'Kontrollerar';

  @override
  String get checkingEllipsis => 'Kontrollerar…';

  @override
  String get chooseAppFont => 'Välj appteckensnitt';

  @override
  String get chooseCodeFont => 'Välj kodteckensnitt';

  @override
  String get clear => 'Rensa';

  @override
  String get clickToRetry => 'Klicka för att försöka igen';

  @override
  String get close => 'Stäng';

  @override
  String get closeEsc => 'Stäng (Esc)';

  @override
  String get closeReader => 'Stäng läsaren';

  @override
  String get closed => 'Stängd';

  @override
  String get codeFont => 'Kodteckensnitt';

  @override
  String get codeFontLigatures => 'Ligaturer i kodteckensnitt';

  @override
  String get codeFontLigaturesDescription =>
      'Visa programmeringsligaturer (=>, !=, ->) som sammansatta glyfer i kod och diffar';

  @override
  String get markdownTabSize => 'Tabbstorlek';

  @override
  String get markdownTabSizeDescription =>
      'Antal mellanslag som Tab-tangenten indrar med när du skriver Markdown';

  @override
  String get collapse => 'Fäll ihop';

  @override
  String get commandPalette => 'Kommandopalett';

  @override
  String get commandPaletteOrgMembers => 'Organisationsmedlemmar';

  @override
  String get commandPaletteBrowseTeam => 'Bläddra i teamet';

  @override
  String get commandPaletteBrowseTeamDesc => 'Visa alla organisationsmedlemmar';

  @override
  String get compactDone =>
      'Samtalet kompakterades. Tidigare historik veks in i en sammanfattning.';

  @override
  String get compactNothing =>
      'Inget att kompaktera ännu. Samtalet är fortfarande kort.';

  @override
  String get compactBusy =>
      'En agent arbetar fortfarande. Kompaktera när turen är klar.';

  @override
  String get compactUnavailable => 'Kompaktering saknas på den här servern.';

  @override
  String get commandsMentionSection => 'Kommandon';

  @override
  String get comment => 'Kommentar';

  @override
  String get commentOnThisFile => 'Kommentera den här filen';

  @override
  String get commented => 'Kommenterade';

  @override
  String get commits => 'Commits';

  @override
  String commitsShowingLatest(int loaded, int total) {
    return 'Visar de senaste $loaded av $total commits';
  }

  @override
  String get prCloneProgressCloningTitle => 'Klonar arkiv';

  @override
  String prCloneProgressCloningSubtitle(int fileCount) {
    return 'Den här PR:en ändrar $fileCount filer, vilket överskrider GitHubs API-gräns. Klonar arkivet lokalt…';
  }

  @override
  String get prCloneProgressCloningSubtitleNoCount =>
      'Den här PR:en överskrider GitHubs API-filgräns. Klonar arkivet lokalt…';

  @override
  String get prCloneProgressFetchingTitle => 'Hämtar PR-refs';

  @override
  String get prCloneProgressFetchingSubtitle =>
      'Hämtar basgrenen och PR-huvudref…';

  @override
  String get prCloneProgressComputingTitle => 'Beräknar diff';

  @override
  String get prCloneProgressComputingSubtitle => 'Kör git diff lokalt…';

  @override
  String get prCloneProgressErrorTitle => 'Kunde inte läsa in diff';

  @override
  String get prCloneProgressErrorSubtitle =>
      'Ett fel uppstod vid kloning eller beräkning av diffen. Försök uppdatera.';

  @override
  String prCloneProgressElapsed(String elapsed) {
    return 'Arbetar fortfarande… $elapsed har gått';
  }

  @override
  String confidenceLabel(int percent) {
    return 'Tillförlitlighet: $percent%';
  }

  @override
  String get configuredLabel => 'Konfigurerad.';

  @override
  String get confirmedBy => 'Bekräftad av';

  @override
  String get consensus => 'Konsensus';

  @override
  String get contentHint => 'Vad som ska kommas ihåg';

  @override
  String get contentLabel => 'Innehåll';

  @override
  String get contentMarkdown => 'Innehåll (Markdown)';

  @override
  String get continueLabel => 'Fortsätt';

  @override
  String get conversationMode => 'Läge';

  @override
  String cookieRulesCount(int count) {
    return '$count cookie-regler';
  }

  @override
  String typeToConfirmPrompt(String value) {
    return 'Skriv $value för att bekräfta.';
  }

  @override
  String get copied => 'Kopierat!';

  @override
  String get copy => 'Kopiera';

  @override
  String get copyAddress => 'Kopiera adress';

  @override
  String get copyBaseBranchTooltip => 'Kopiera basgrenens namn';

  @override
  String get copyHeadBranchTooltip => 'Kopiera huvudgrenens namn';

  @override
  String couldNotListDevices(String error) {
    return 'Kunde inte lista enheter: $error';
  }

  @override
  String get create => 'Skapa';

  @override
  String get createOrSelectWorkspace =>
      'Skapa eller välj en arbetsyta innan du lägger till arkiv.';

  @override
  String get createPullRequest => 'Skapa pull request';

  @override
  String get createdByMe => 'Skapade av mig';

  @override
  String get currentParticipants => 'Aktuella deltagare';

  @override
  String daysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dagar sedan',
      one: '1 dag sedan',
    );
    return '$_temp0';
  }

  @override
  String get deactivate => 'Inaktivera';

  @override
  String get delete => 'Ta bort';

  @override
  String get deleteSpace => 'Ta bort yta';

  @override
  String deleteConfirmName(String name) {
    return 'Ta bort \"$name\"?';
  }

  @override
  String get deleteFact => 'Ta bort fakta';

  @override
  String get deleteFeedBody =>
      'Det här tar bort flödet och alla cachade artiklar. Bokmärkta artiklar från det här flödet tas också bort.';

  @override
  String deleteFeedConfirm(String name) {
    return 'Ta bort \"$name\"?';
  }

  @override
  String get deletePolicy => 'Ta bort policy';

  @override
  String get deletePolicyConfirm =>
      'Ta bort den här policyn? Det går inte att ångra.';

  @override
  String deleteTopicConfirm(String topic) {
    return 'Ta bort \"$topic\"? Det går inte att ångra.';
  }

  @override
  String get deleteWorkspace => 'Ta bort arbetsyta';

  @override
  String get deny => 'Neka';

  @override
  String get detailsLabel => 'Detaljer';

  @override
  String get descriptionLabel => 'Beskrivning';

  @override
  String detectedBackend(String label) {
    return 'Upptäckt: $label';
  }

  @override
  String get detectedRunners => 'Upptäckta körare';

  @override
  String get detectingInputDevices => 'Upptäcker inmatningsenheter…';

  @override
  String detectionFailed(String error) {
    return 'Upptäckt misslyckades: $error';
  }

  @override
  String get disabled => 'Inaktiverad';

  @override
  String get discover => 'Upptäck';

  @override
  String get dismissed => 'Avfärdad';

  @override
  String get domainHint => 't.ex. api-performance';

  @override
  String get domainLabel => 'Domän';

  @override
  String get download => 'Hämta';

  @override
  String get downloadingLabel => 'Hämtar';

  @override
  String downloadingModel(int pct) {
    return 'Hämtar modell… $pct%';
  }

  @override
  String get draft => 'Utkast';

  @override
  String get draftLabel => 'Utkast';

  @override
  String get edit => 'Redigera';

  @override
  String get edited => 'redigerad';

  @override
  String get editMessage => 'Redigera meddelande';

  @override
  String get revertToThere => 'Återställ dit';

  @override
  String get sendAsNewMessage => 'Skicka som nytt meddelande';

  @override
  String get editMessageChoiceBody =>
      'Återställning döljer meddelandena efter det här och rullar tillbaka agentens filer. Du kan ångra det. Att skicka det som ett nytt meddelande lämnar konversationen som den är.';

  @override
  String get deleteMessage => 'Ta bort meddelande';

  @override
  String get deleteMessageConfirm =>
      'Ta bort det här meddelandet? Det går inte att ångra.';

  @override
  String get messageDeleted => 'Meddelandet togs bort';

  @override
  String get searchInConversation => 'Sök i samtalet';

  @override
  String get searchMessagesHint => 'Sök meddelanden…';

  @override
  String get noMessagesFound => 'Inga meddelanden hittades';

  @override
  String get editFact => 'Redigera fakta';

  @override
  String get editPolicy => 'Redigera policy';

  @override
  String get editSuggestedCodeHint => 'Redigera föreslagen kod…';

  @override
  String get editSuggestion => 'Redigera förslag';

  @override
  String get egArchitect => 't.ex. architect';

  @override
  String get egControlCenter => 't.ex. control-center';

  @override
  String get egPlatform => 't.ex. Platform';

  @override
  String get egSamuelAlev => 't.ex. SamuelAlev';

  @override
  String get egTheVerge => 't.ex. The Verge';

  @override
  String embeddingInstallFailed(String error) {
    return 'Installationen misslyckades: $error';
  }

  @override
  String get embeddingInstalled =>
      'Lokal inbäddningsmodell installerad. Hybridsökning är aktiverad.';

  @override
  String get embeddingModel => 'Inbäddningsmodell (ONNX)';

  @override
  String get embeddingNotInstalled =>
      'Inte installerad. Sökning faller tillbaka till enbart nyckelord tills den aktiveras.';

  @override
  String get embeddingRedownloadBody =>
      'Befintliga modellfiler tas bort och hämtas igen. Semantisk sökning är otillgänglig tills hämtningen är klar.';

  @override
  String get embeddingRemoveBody =>
      'Semantisk sökning inaktiveras tills du installerar om den. Du kan installera den igen när som helst.';

  @override
  String get speakerDiarization => 'Talarseparation';

  @override
  String get diarizationModel => 'Diariseringsmodell';

  @override
  String get diarizationInstalled =>
      'Installerad – namnger enskilda talare i mötesutskrifter';

  @override
  String get diarizationNotInstalled =>
      'Inte installerad – mötessamtalare separeras inte';

  @override
  String diarizationInstallFailed(String error) {
    return 'Installationen misslyckades: $error';
  }

  @override
  String get redownloadDiarizationModel => 'Hämta diariseringsmodell igen';

  @override
  String get diarizationRedownloadBody =>
      'Det här tar bort de aktuella diariseringsmodellerna och hämtar dem igen.';

  @override
  String get removeDiarizationModel => 'Ta bort diariseringsmodell';

  @override
  String get diarizationRemoveBody =>
      'Det här tar bort diariseringsmodellerna på enheten. Mötesutskrifter som redan producerats påverkas inte.';

  @override
  String get enableNotifications => 'Aktivera aviseringar';

  @override
  String get enableSandboxing => 'Aktivera sandlåda';

  @override
  String get enabled => 'Aktiverad';

  @override
  String errorWithDetail(String error) {
    return 'Fel: $error';
  }

  @override
  String get expand => 'Visa mer';

  @override
  String extractingModel(int pct) {
    return 'Packar upp modell… $pct%';
  }

  @override
  String get fact => 'Fakta';

  @override
  String factCount(int count) {
    return '$count fakta';
  }

  @override
  String factCountPlural(int count) {
    return '$count fakta';
  }

  @override
  String get facts => 'Fakta';

  @override
  String factsPoliciesCount(int factCount, int policyCount) {
    return '$factCount fakta · $policyCount policyer';
  }

  @override
  String get failed => 'Misslyckades';

  @override
  String get failedToLoad => 'Kunde inte läsa in';

  @override
  String failedToLoadFeeds(String error) {
    return 'Kunde inte läsa in flöden: $error';
  }

  @override
  String get failedToLoadGifs => 'Kunde inte läsa in GIF:ar';

  @override
  String failedToLoadLogs(String error) {
    return 'Kunde inte läsa in loggar: $error';
  }

  @override
  String get failedToLoadRepos => 'Kunde inte läsa in arkiv';

  @override
  String get failedToLoadWorkspaces => 'Kunde inte läsa in arbetsytor';

  @override
  String failedToStartAiReview(String error) {
    return 'Kunde inte starta AI-granskning: $error';
  }

  @override
  String get failedToStartMicTest => 'Kunde inte starta mikrofontest.';

  @override
  String failedToSubmitReview(String error) {
    return 'Kunde inte skicka in granskning: $error';
  }

  @override
  String failedToUpload(String name, String error) {
    return 'Kunde inte ladda upp $name: $error';
  }

  @override
  String failedWithError(String error) {
    return 'Misslyckades: $error';
  }

  @override
  String get failure => 'Fel';

  @override
  String get feedAlreadyExists => 'Ett flöde med den här URL:en finns redan.';

  @override
  String get feedUrlExample => 't.ex. https://example.com/feed.xml';

  @override
  String get feedUrlLabel => 'Flödes-URL';

  @override
  String feedsCount(int count) {
    return 'Flöden ($count)';
  }

  @override
  String get filesChanged => 'Ändrade filer';

  @override
  String filesCount(int count) {
    return '$count fil(er)';
  }

  @override
  String get filesMentionSection => 'Filer';

  @override
  String get filterFilesHint => 'Filtrera filer…';

  @override
  String get filterLists => 'Filterlistor';

  @override
  String get filterSkillsPlaceholder => 'Filtrera färdigheter…';

  @override
  String get finish => 'Slutför';

  @override
  String get fix => 'Åtgärda';

  @override
  String get forward => 'Framåt';

  @override
  String get general => 'Allmänt';

  @override
  String get githubLink => 'GitHub-länk';

  @override
  String get claudeStatusFetchFailed => 'Kunde inte nå status.claude.com';

  @override
  String get claudeStatusOpenInBrowser => 'Öppna status.claude.com';

  @override
  String get githubStatusFetchFailed => 'Kunde inte nå githubstatus.com';

  @override
  String get githubDegradedTitle => 'GitHub rapporterar problem';

  @override
  String githubDegradedStatusLine(String status) {
    return 'GitHub-status: $status.';
  }

  @override
  String githubDegradedBody(String status) {
    return 'GitHub-status: $status. Pull request-data kan vara inaktuell eller ofullständig tills det återhämtar sig.';
  }

  @override
  String get githubStatusOpenInBrowser => 'Öppna githubstatus.com';

  @override
  String get githubStatusRefresh => 'Uppdatera';

  @override
  String githubStatusUpdated(String time) {
    return 'Uppdaterad $time';
  }

  @override
  String get kimiStatusFetchFailed => 'Kunde inte nå status.moonshot.cn';

  @override
  String get kimiStatusOpenInBrowser => 'Öppna status.moonshot.cn';

  @override
  String get openaiStatusFetchFailed => 'Kunde inte nå status.openai.com';

  @override
  String get openaiStatusOpenInBrowser => 'Öppna status.openai.com';

  @override
  String get serviceStatusMaintenance => 'Underhåll';

  @override
  String get serviceStatusMajorIssues => 'Större problem';

  @override
  String get serviceStatusMinorIssues => 'Mindre problem';

  @override
  String get serviceStatusOperational => 'Fungerar';

  @override
  String get serviceStatusOutage => 'Avbrott';

  @override
  String serviceStatusOverflowCount(int count) {
    return '$count+';
  }

  @override
  String get serviceStatusTitle => 'Tjänstestatus';

  @override
  String get serviceStatusUnknown => 'Okänd';

  @override
  String lastChecked(String time) {
    return 'Kontrollerad $time';
  }

  @override
  String get lastCheckedRecently => 'Kontrollerad nyligen';

  @override
  String get giveYourWorkAHome => 'Ge ditt arbete ett hem.';

  @override
  String get goBack => 'Gå tillbaka';

  @override
  String get goForward => 'Gå framåt';

  @override
  String get googleFonts => 'Google Fonts';

  @override
  String get high => 'Hög';

  @override
  String hoursAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count timmar sedan',
      one: '1 timme sedan',
    );
    return '$_temp0';
  }

  @override
  String get sidebarAgeNow => 'nu';

  @override
  String sidebarAgeMinutes(int count) {
    return '$count min';
  }

  @override
  String sidebarAgeHours(int count) {
    return '$count tim';
  }

  @override
  String sidebarAgeDays(int count) {
    return '$count d';
  }

  @override
  String sidebarAgeMonths(int count) {
    return '$count mån';
  }

  @override
  String sidebarAgeYears(int count) {
    return '$count år';
  }

  @override
  String get images => 'Bilder';

  @override
  String get inactive => 'Inaktiv';

  @override
  String get install => 'Installera';

  @override
  String installedVersion(String version) {
    return 'Installerad $version';
  }

  @override
  String get invite => 'Bjud in';

  @override
  String get isolateAgentExecution => 'Isolera agentkörning.';

  @override
  String get justNow => 'Just nu';

  @override
  String get keepSandboxing => 'Behåll sandlåda';

  @override
  String get keybindingAddRepository => 'Lägg till arkiv';

  @override
  String get keybindingCommandPalette => 'Kommandopalett';

  @override
  String get keybindingFocusSearch => 'Fokusera sökfält';

  @override
  String get keybindingNewWorkspace => 'Ny arbetsyta';

  @override
  String get keybindingNextArticle => 'Nästa artikel';

  @override
  String get keybindingNextSpace => 'Nästa yta';

  @override
  String get keybindingNextWorkspace => 'Nästa arbetsyta';

  @override
  String get keybindingOpenArticle => 'Öppna artikel';

  @override
  String get keybindingOpenPr => 'Öppna PR';

  @override
  String get keybindingOpenSettings => 'Öppna inställningar';

  @override
  String get keybindingOpenWorkspace => 'Öppna arbetsyta';

  @override
  String get keybindingPreviousArticle => 'Föregående artikel';

  @override
  String get keybindingPreviousSpace => 'Föregående yta';

  @override
  String get keybindingPreviousWorkspace => 'Föregående arbetsyta';

  @override
  String get keybindingRefresh => 'Uppdatera';

  @override
  String get keybindingSendMessage => 'Skicka meddelande';

  @override
  String get keybindingToggleBookmark => 'Växla bokmärke';

  @override
  String get keybindingToggleTheme => 'Växla tema';

  @override
  String get keybindingToggleWorkspaceSwitcher => 'Växla arbetsyteväxlare';

  @override
  String get keybindingWorkspace1 => 'Arbetsyta 1';

  @override
  String get keybindingWorkspace2 => 'Arbetsyta 2';

  @override
  String get keybindingWorkspace3 => 'Arbetsyta 3';

  @override
  String get keybindingWorkspace4 => 'Arbetsyta 4';

  @override
  String get keybindingWorkspace5 => 'Arbetsyta 5';

  @override
  String get keybindingWorkspace6 => 'Arbetsyta 6';

  @override
  String get keybindingWorkspace7 => 'Arbetsyta 7';

  @override
  String get keybindingWorkspace8 => 'Arbetsyta 8';

  @override
  String get keybindingWorkspace9 => 'Arbetsyta 9';

  @override
  String get killRunning => 'Avsluta körning';

  @override
  String get languageSystem => 'System';

  @override
  String get leaveACommentEllipsis => 'Lämna en kommentar…';

  @override
  String get legendLabel => 'Förklaring';

  @override
  String get lessLabel => 'Mindre';

  @override
  String get letsPluginTools => 'Dags att koppla in dina verktyg.';

  @override
  String get level => 'Nivå';

  @override
  String get loadingModels => 'Läser in modeller…';

  @override
  String get logLevel => 'Loggnivå';

  @override
  String get logs => 'Loggar';

  @override
  String get low => 'Låg';

  @override
  String get maintenance => 'Underhåll';

  @override
  String get manageParticipants => 'Hantera deltagare';

  @override
  String get manageWorkspaces => 'Hantera arbetsytor';

  @override
  String get reorderWorkspace => 'Ändra ordning på arbetsyta';

  @override
  String get matchOsAppearance =>
      'Följ operativsystemets utseende eller välj ett fast läge.';

  @override
  String get mcpNotAvailableOnServer =>
      'MCP-serverstyrning saknas på den anslutna servern.';

  @override
  String get modelManagedOnServer =>
      'Den här modellen körs på servervärden och hanteras där.';

  @override
  String get mcpServer => 'MCP-server';

  @override
  String get medium => 'Medel';

  @override
  String get memoryDataHint =>
      'Fakta och policyer visas här när agenter arbetar.';

  @override
  String get merge => 'Slå samman';

  @override
  String get merged => 'Sammanslagen';

  @override
  String get messagePlaceholder =>
      'Meddelande… (@ för omnämnande, / för kommandon)';

  @override
  String get runSettingsDialogTitle => 'Modell och insats';

  @override
  String get runSettingsSearchHint => 'Sök modeller';

  @override
  String get runSettingsUseDefault => 'Använd arbetsytans standard';

  @override
  String get runSettingsNoDefault => 'Ingen standard för arbetsytan är angiven';

  @override
  String get runSettingsNoModels =>
      'Inga modeller finns tillgängliga. Anslut en leverantör i Inställningar.';

  @override
  String get runSettingsEffort => 'Insats';

  @override
  String runSettingsEffortSemantics(String model) {
    return 'Insats för $model';
  }

  @override
  String runSettingsModelRowSemantics(String model, String lane) {
    return '$model, $lane';
  }

  @override
  String get runSettingsChoose => 'Välj en modell';

  @override
  String get composerProviderSignInChip => 'Logga in hos en leverantör';

  @override
  String get composerProviderMissingChip => 'Ingen modell tillgänglig';

  @override
  String get composerProviderNoticeOwner =>
      'Ingen modell kan köras i den här arbetsytan än. Logga in hos en modelleverantör för att chatta med en agent.';

  @override
  String get composerProviderNoticeMember =>
      'Ingen modell kan köras i den här arbetsytan än. Be serverägaren att logga in hos en modelleverantör så att du kan chatta med en agent.';

  @override
  String get composerProviderNoticeAction => 'Öppna leverantörer';

  @override
  String get composerProviderSendBlocked =>
      'Ingen modell kan köras i den här arbetsytan';

  @override
  String get composerModelsUnknownNotice =>
      'Listan över modeller som den här arbetsytan kan köra kunde inte läsas. Du kan fortfarande skicka ett meddelande.';

  @override
  String get composerProviderCheckAgain => 'Kontrollera igen';

  @override
  String get runSettingsModelsUnreadable =>
      'Modelleverantörerna kunde inte läsas just nu, så inga modeller kan visas. Försök igen.';

  @override
  String runSettingsLanesUnread(String lanes) {
    return 'Kunde inte läsa modellerna för $lanes.';
  }

  @override
  String runSettingsChipSemantics(String model) {
    return 'Modell: $model. Ändra modell och insats';
  }

  @override
  String runSettingsChipSemanticsEffort(String model, String effort) {
    return 'Modell: $model, insats: $effort. Ändra modell och insats';
  }

  @override
  String runSettingsDefaultTooltip(String label) {
    return '$label (arbetsytans standard)';
  }

  @override
  String get refusalConversationArchived =>
      'Det här samtalet är arkiverat. Avarkivera det för att starta dess agent igen.';

  @override
  String get refusalSpaceArchived =>
      'Den här ytan är arkiverad. Återställ den för att starta dess agenter igen.';

  @override
  String get runSettingsBecameWorkspaceDefault =>
      'Den här modellen är nu arbetsytans standard. Ändra den under Inställningar → Arbetsyta → Modeller.';

  @override
  String get childStateHeld => 'Parkerad';

  @override
  String get childStateWaiting => 'Väntar';

  @override
  String get runSettingsMissing => 'Välj först en modell för det här samtalet';

  @override
  String get refusalAgentDepthExceeded =>
      'Ett delsamtal på den här nivån kan inte starta ett till.';

  @override
  String get refusalAgentRosterFull =>
      'Det här samtalet har redan så många delsamtal som det kan hålla. Stäng ett först.';

  @override
  String get refusalAgentMessageTooLong =>
      'Meddelandet är för långt för att skickas till en agent.';

  @override
  String get refusalAgentRateLimited =>
      'För många meddelanden till den agenten på en gång. Vänta en stund och försök igen.';

  @override
  String get refusalAgentReplyCycle => 'Agenterna väntar redan på varandra.';

  @override
  String get refusalAgentBadReply =>
      'Svaret stämmer inte med någon öppen fråga.';

  @override
  String get refusalAgentQuestionAnswered =>
      'Den frågan har redan fått sitt svar.';

  @override
  String get refusalAgentTitleTaken =>
      'Ett annat delsamtal här har redan den titeln.';

  @override
  String get refusalAgentTitleInvalid =>
      'Titeln på ett delsamtal måste vara 1 till 80 tecken och får inte vara parent, all eller you.';

  @override
  String get refusalAgentUnknownTitle => 'Inget delsamtal här har den titeln.';

  @override
  String get refusalAgentChildClosed =>
      'Det delsamtalet är avslutat och tar inte emot fler meddelanden.';

  @override
  String get refusalConversationNotChild =>
      'Bara ett delsamtal kan stoppas eller stängas på det här sättet.';

  @override
  String get refusalConversationChildMode =>
      'Ett delsamtals läge kan inte ändras.';

  @override
  String get refusalConversationChildTarget =>
      'Ett delsamtal kan inte användas här. Välj samtalet det tillhör.';

  @override
  String get refusalConversationChildArchive =>
      'Ett delsamtal arkiveras tillsammans med samtalet det tillhör. Stäng det i stället.';

  @override
  String get refusalPlanAlreadyDecided =>
      'Den här planen har redan godkänts, avvisats eller ersatts.';

  @override
  String get refusalPipelineRunNotYours =>
      'Bara personen den här körningen agerar för kan ändra den.';

  @override
  String refusalPipelineCapInvalid(String ceiling) {
    return 'Det nya kostnadstaket måste ligga över det nuvarande kostnadstaket och det som redan har spenderats, och högst $ceiling.';
  }

  @override
  String get refusalPipelineCapChanged =>
      'Någon höjde kostnadstaket först. Kontrollera det nya taket och försök igen.';

  @override
  String get refusalWorkspaceSettingReserved =>
      'Servern behåller den här inställningen; den kan inte ändras här.';

  @override
  String get refusalAgentTurnCeiling =>
      'Det här samtalet och dess delsamtal har skickat så många meddelanden som en tur tillåter. Försök igen när samtalets nästa tur börjar.';

  @override
  String get refusalAgentBusBusy =>
      'Det här samtalet och dess delsamtal är upptagna. Försök igen om en stund.';

  @override
  String get refusalRunSettingsUnavailable =>
      'Arbetsytan kan inte längre köra den modellen. Välj en annan modell och försök igen.';

  @override
  String get refusalRunSettingsDefaultUnavailable =>
      'Arbetsytans standardmodell kan inte köras på den här servern. Välj en modell för det här samtalet eller ändra standarden under Inställningar → Arbetsyta → Modeller.';

  @override
  String get refusalModelOverrideInvalid =>
      'Den modellen känner inte den här servern till. Välj en modell från listan.';

  @override
  String get refusalWorkspaceBudgetInvalid =>
      'Budgeten är inte giltig. Kontrollera den månatliga gränsen och varningsnivån.';

  @override
  String get refusalGoalCheckerUnavailable =>
      'Arbetsytan kan inte köra den kontrollmodellen. Välj en annan kontroll.';

  @override
  String get refusalConversationChildFork =>
      'Ett delsamtal kan inte förgrenas. Förgrena i stället dess huvudsamtal.';

  @override
  String get refusalApprovalAuthorityRequired =>
      'Bara personen agenten arbetar för, eller en arbetsytadministratör, kan svara på den här begäran.';

  @override
  String get refusalPersonAnswersEveryTime =>
      'Den här typen av åtgärd frågar alltid. En regel kan inte tillåta den.';

  @override
  String raiseCapAtMaximum(String cap) {
    return '$cap är det högsta kostnadstak en körning kan ha.';
  }

  @override
  String get refusalTicketAlreadyStarted =>
      'Det här ärendet har redan startats med AI.';

  @override
  String get refusalTicketClosed =>
      'Ett stängt ärende kan inte startas med AI.';

  @override
  String get refusalTicketSpaceMissing =>
      'Det här ärendet har ingen yta att starta ett samtal i.';

  @override
  String get navConversations => 'Ytor';

  @override
  String get microphonePermissionDenied => 'Mikrofonbehörighet nekades.';

  @override
  String minutesAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minuter sedan',
      one: '1 minut sedan',
    );
    return '$_temp0';
  }

  @override
  String get modelLabel => 'Modell';

  @override
  String get modified => 'Ändrad';

  @override
  String monthsAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count månader sedan',
      one: '1 månad sedan',
    );
    return '$_temp0';
  }

  @override
  String get moreLabel => 'Mer';

  @override
  String get mozillaUserAgent => 'Mozilla/5.0 …';

  @override
  String get name => 'Namn';

  @override
  String get nameAndUrlRequired => 'Namn och URL krävs';

  @override
  String get nameLabel => 'Namn';

  @override
  String nativeSandboxAvailable(String platform) {
    return 'Inbyggd sandlåda är tillgänglig på $platform.';
  }

  @override
  String get nativeSandboxNeedsInstall =>
      'Installation av inbyggd sandlåda krävs';

  @override
  String get navObservability => 'Observability';

  @override
  String get navSettings => 'Inställningar';

  @override
  String get exitSettings => 'Lämna inställningar';

  @override
  String networkBlockCount(int count) {
    return '$count nätverksblockeringar';
  }

  @override
  String get neutral => 'Neutral';

  @override
  String get newCommitsPushed =>
      'Nya commits pushades – klicka för att läsa in diffen igen';

  @override
  String get newsfeed => 'Nyhetsflöde';

  @override
  String get newsfeedLabel => 'Nyhetsflöde';

  @override
  String get newsfeedSettingsDescription =>
      'Hantera dina prenumererade flöden och läsarpreferenser.';

  @override
  String get newsfeedSettingsTitle => 'Inställningar för nyhetsflöde';

  @override
  String get nextMatch => 'Nästa träff (↵)';

  @override
  String get noActiveWorkspace => 'Ingen aktiv arbetsyta eller arkiv valt.';

  @override
  String get noActiveWorkspaceCreate => 'Ingen aktiv arbetsyta';

  @override
  String get noActiveWorkspaceGithub =>
      'Ingen aktiv arbetsyta med ett GitHub-arkiv.';

  @override
  String get noArticlesYet => 'Inga artiklar ännu';

  @override
  String get noArticlesYetBody => 'Artiklar från dina flöden visas här.';

  @override
  String get noExecutionLogsYet => 'Inga körningsloggar ännu';

  @override
  String get noFacts => 'Inga fakta ännu';

  @override
  String get noFeedsYet => 'Inga flöden ännu';

  @override
  String get noFileAnchor =>
      'Ingen filankare – kan inte lägga en kommentar på rad.';

  @override
  String get noFileChangesInScope => 'Inga filändringar i det här omfånget';

  @override
  String get noGifsFound => 'Inga GIF:ar hittades';

  @override
  String get noInputDevicesDetected =>
      'Inga inmatningsenheter hittades – använder systemets standard.';

  @override
  String get noMatchingFiles => 'Inga matchande filer';

  @override
  String get noMatchingGoogleFonts => 'Inga matchande Google Fonts.';

  @override
  String get noMemoryData => 'Ingen minnesdata ännu';

  @override
  String get noMessagesYet => 'Inga meddelanden ännu';

  @override
  String get noOpenPullRequests => 'Inga öppna pull requests';

  @override
  String get noPolicies => 'Inga policyer ännu';

  @override
  String get noReposInWorkspaceYet => 'Inga arkiv i den här arbetsytan ännu';

  @override
  String get noRunnersDetected =>
      'Inga körare hittades ännu. Uppdatera för att söka igen.';

  @override
  String get noSavedArticles => 'Inga sparade artiklar';

  @override
  String get noSavedArticlesBody => 'Artiklar du sparar visas här.';

  @override
  String get noSystemFonts => 'Inga systemteckensnitt hittades.';

  @override
  String get noWorkingMemory => 'Inga arbetsminnesanteckningar ännu.';

  @override
  String get notAvailable => 'Inte tillgänglig';

  @override
  String get notConfiguredLabel => 'Inte konfigurerad.';

  @override
  String get notFoundLabel => 'Hittades inte';

  @override
  String get notes => 'Anteckningar';

  @override
  String get notificationAgentFinished => 'Agenten är klar';

  @override
  String get notificationPrMentioned => 'Omnämnd i pull request';

  @override
  String get notificationNewMessages => 'Nya meddelanden';

  @override
  String get notificationPrMerged => 'PR sammanslagen';

  @override
  String get notificationPrPublished => 'PR publicerad';

  @override
  String get notificationReviewRequested => 'Granskning begärd';

  @override
  String get notifications => 'Aviseringar';

  @override
  String get notifyAgentRunCompleted =>
      'Avisera när en agent slutför en körning.';

  @override
  String get notifyPrMentioned => 'Avisera när du nämns i en pull request.';

  @override
  String get notifyNewMessages => 'Avisera när du nämns i en yta.';

  @override
  String get notifyPrMerged => 'Avisera när en pull request slås samman.';

  @override
  String get notifyPrPublished =>
      'Avisera när en agent publicerar en pull request.';

  @override
  String get notifyReviewRequested =>
      'Avisera när din granskning begärs på en pull request.';

  @override
  String get notificationReviewStale => 'Granskning inaktuell';

  @override
  String get notifyReviewStale =>
      'När nya commits landar på en pull request du redan granskat';

  @override
  String get notificationPrMergeReadiness => 'Redo att slå samman';

  @override
  String get notifyPrMergeReadiness =>
      'Avisera när en pull request du skapat blir sammanslagningsbar, eller slutar vara det.';

  @override
  String get notificationPrReviewDecision => 'Granskningsbeslut';

  @override
  String get notifyPrReviewDecision =>
      'Avisera när en granskare godkänner, begär ändringar eller får ett godkännande avvisat.';

  @override
  String get notificationPrChecksStatus => 'Kontroller';

  @override
  String get notifyPrChecksStatus =>
      'Avisera när CI misslyckas på en pull request du skapat, och när den återhämtar sig.';

  @override
  String get notificationPrThreadActivity => 'Granskningstrådar';

  @override
  String get notifyPrThreadActivity =>
      'Avisera när någon svarar i eller löser en tråd du är med i.';

  @override
  String get notificationPrReminder => 'Påminnelser om pull requests';

  @override
  String get notifyPrReminder =>
      'Avisera när en påminnelse du satt på en pull request förfaller.';

  @override
  String notificationPrReminderDue(String repo, int number) {
    return 'Påminnelse: $repo#$number';
  }

  @override
  String get notificationPrReadyToMerge => 'Redo att slå samman';

  @override
  String notificationPrReadyToMergeBody(String prTitle) {
    return '$prTitle har allt den behöver.';
  }

  @override
  String get notificationPrMergeBlocked => 'Inte längre sammanslagningsbar';

  @override
  String notificationPrMergeBlockedBodyConflicts(String prTitle) {
    return '$prTitle har konflikter mot basgrenen.';
  }

  @override
  String notificationPrMergeBlockedBodyBehind(String prTitle) {
    return '$prTitle ligger efter basgrenen.';
  }

  @override
  String notificationPrMergeBlockedBodyReviews(String prTitle) {
    return '$prTitle väntar på en obligatorisk granskning.';
  }

  @override
  String notificationPrMergeBlockedBodyChanges(String prTitle) {
    return 'En granskare begärde ändringar på $prTitle.';
  }

  @override
  String notificationPrMergeBlockedBodyChecks(String prTitle) {
    return 'Kontroller misslyckas på $prTitle.';
  }

  @override
  String notificationPrMergeBlockedBodyOther(String prTitle) {
    return '$prTitle kan inte längre slås samman.';
  }

  @override
  String get notificationPrApproved => 'Pull request godkänd';

  @override
  String notificationPrApprovedBodyBy(String login, String prTitle) {
    return '$login godkände $prTitle';
  }

  @override
  String notificationPrApprovedBody(String prTitle) {
    return '$prTitle godkändes';
  }

  @override
  String notificationPrReviewersRemaining(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count granskare ska fortfarande svara',
      one: '1 granskare ska fortfarande svara',
      zero: 'inga granskare kvar',
    );
    return '$_temp0';
  }

  @override
  String get notificationPrChangesRequested => 'Ändringar begärda';

  @override
  String notificationPrChangesRequestedBodyBy(String login, String prTitle) {
    return '$login begärde ändringar på $prTitle';
  }

  @override
  String notificationPrChangesRequestedBody(String prTitle) {
    return 'Ändringar begärdes på $prTitle';
  }

  @override
  String get notificationPrReviewDismissed => 'Godkännande avvisat';

  @override
  String notificationPrReviewDismissedBody(String prTitle) {
    return '$prTitle behöver granskas igen.';
  }

  @override
  String get notificationPrChecksFailed => 'Kontroller misslyckades';

  @override
  String notificationPrChecksFailedBody(String checkName, String prTitle) {
    return '$checkName misslyckades på $prTitle';
  }

  @override
  String notificationPrChecksFailedBodyUnnamed(String prTitle) {
    return 'Kontroller misslyckas på $prTitle';
  }

  @override
  String get notificationPrChecksRecovered => 'Kontroller går igenom';

  @override
  String notificationPrChecksRecoveredBody(String prTitle) {
    return '$prTitle är grön igen.';
  }

  @override
  String notificationPrMentionedInCommentBody(String login, String location) {
    return '$login nämnde dig i $location';
  }

  @override
  String get notificationPrThreadReplied => 'Nytt svar';

  @override
  String notificationPrThreadRepliedBody(String login, String location) {
    return '$login svarade i $location';
  }

  @override
  String get notificationPrThreadResolved => 'Tråd löst';

  @override
  String notificationPrThreadResolvedBody(String location) {
    return 'Din tråd i $location löstes.';
  }

  @override
  String notificationPrThreadResolvedBodyInPr(
    String location,
    String pullRequest,
  ) {
    return 'Din tråd i $location i pull requesten $pullRequest löstes.';
  }

  @override
  String get notificationGroupAgents => 'Agenter';

  @override
  String get notificationGroupPullRequests => 'Pull requests';

  @override
  String get notificationGroupMessages => 'Meddelanden';

  @override
  String get notificationGroupTickets => 'Ärenden';

  @override
  String get notificationGroupCalendar => 'Kalender';

  @override
  String get notificationGroupMachines => 'Maskiner';

  @override
  String get notificationSectionSound => 'Ljud';

  @override
  String get notificationSectionSchedule => 'Schema';

  @override
  String get notificationSectionEvents => 'Händelser';

  @override
  String get notificationsMutedRepos => 'Tystade arkiv';

  @override
  String notificationsMutedReposCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count arkiv tystade',
      one: '1 arkiv tystat',
      zero: 'Inga arkiv tystade',
    );
    return '$_temp0';
  }

  @override
  String get notificationsMuteRepo => 'Tysta det här arkivet';

  @override
  String get onboardingLinuxDescription =>
      'Control Center kan använda Linux-containrar för att isolera agentkörning.';

  @override
  String get onboardingMacosDescription =>
      'Control Center använder inbyggd sandlåda på macOS för att isolera agentkörning.';

  @override
  String get onboardingUnsupportedDescription =>
      'Sandlåda saknas på den här plattformen. Agentkörning sker utan isolering.';

  @override
  String get openArticlesInApp => 'Öppna artiklar i appen';

  @override
  String get openInBrowser => 'Öppna i webbläsaren';

  @override
  String get openedInYourBrowser => 'Öppnad i din webbläsare.';

  @override
  String get openLabel => 'Öppen';

  @override
  String get openOnGithub => 'Öppna på GitHub';

  @override
  String get openStatus => 'Öppen';

  @override
  String get otherLabel => 'Övrigt';

  @override
  String get ownerOrganization => 'Ägare / organisation';

  @override
  String get p0 => 'P0';

  @override
  String get p1 => 'P1';

  @override
  String get p2 => 'P2';

  @override
  String get p3 => 'P3';

  @override
  String get passed => 'Godkänd';

  @override
  String get pasteValueHere => 'Klistra in värde här';

  @override
  String get policies => 'Policyer';

  @override
  String get policiesHint => 'Policyer visas här när agenter främjar fakta.';

  @override
  String get policy => 'Policy';

  @override
  String get popular => 'Populära';

  @override
  String get port => 'Port';

  @override
  String get postingEllipsis => 'Publicerar…';

  @override
  String get prCommits => 'Commits';

  @override
  String get prMergedBody => 'En pull request slogs samman';

  @override
  String get prMoreActions => 'Fler åtgärder';

  @override
  String get prMenuOpenIn => 'Öppna i';

  @override
  String get prMenuCopyPrompt => 'Som prompt';

  @override
  String get prMenuCopyNumber => 'Pull request-nummer';

  @override
  String get prMenuCopyAppLink => 'Applänk';

  @override
  String get prMenuCopyTitleLink => 'Titel som Markdown-länk';

  @override
  String get prMenuCopyBranch => 'Grennamn';

  @override
  String get prMenuCopyCheckout => 'Checkout-kommando';

  @override
  String prMenuCopyForgeUrl(String forge) {
    return '$forge-URL';
  }

  @override
  String get prMenuRemindMe => 'Påminn mig';

  @override
  String prReminderFieldHint(String clock, String days, String weeks) {
    return 'Prova: $clock, $days, $weeks…';
  }

  @override
  String get prReminderInAnHour => 'Om en timme';

  @override
  String get prReminderInThreeHours => 'Om 3 timmar';

  @override
  String get prReminderTomorrow => 'Imorgon';

  @override
  String get prReminderNextWeek => 'Nästa vecka';

  @override
  String get prReminderNextMonth => 'Om en månad';

  @override
  String prReminderAt(String time) {
    return 'Påminn mig $time';
  }

  @override
  String prReminderUnparsed(String clock, String days) {
    return 'Skriv en tid, till exempel $clock eller $days';
  }

  @override
  String get prReminderExampleClock => '16:00';

  @override
  String get prReminderExampleDays => '2 dagar';

  @override
  String get prReminderExampleWeeks => 'om 5 veckor';

  @override
  String get prReminderInputRelativeMarkers => 'om|efter';

  @override
  String get prReminderInputMinutes => 'min|minut|minuter|m';

  @override
  String get prReminderInputHours => 'h|tim|timme|timmar';

  @override
  String get prReminderInputDays => 'd|dag|dagar';

  @override
  String get prReminderInputWeeks => 'v|vk|vecka|veckor';

  @override
  String get prReminderInputMonths => 'mån|månad|månader';

  @override
  String get prReminderInputOne => 'en|ett';

  @override
  String get prReminderInputToday => 'idag';

  @override
  String get prReminderInputTomorrow => 'imorgon|i morgon|imorn';

  @override
  String get prReminderInputNextWeek => 'nästa vecka';

  @override
  String get prReminderInputWeekdayLeadIns => 'nästa|på';

  @override
  String get prReminderInputAt => 'kl|klockan|vid';

  @override
  String get prReminderInputClockMarkers => '-';

  @override
  String get prReminderInputNoon => 'middag|mitt på dagen';

  @override
  String get prReminderInputMidnight => 'midnatt';

  @override
  String get prReminderInputMorning => 'morgon|på morgonen';

  @override
  String get prReminderInputAfternoon => 'eftermiddag|på eftermiddagen';

  @override
  String get prReminderInputEvening => 'kväll|på kvällen|ikväll';

  @override
  String prReminderSetFor(String time) {
    return 'Påminnelse satt till $time';
  }

  @override
  String get prReminderCancel => 'Avbryt påminnelse';

  @override
  String get prReminderCancelled => 'Påminnelsen avbröts';

  @override
  String prReminderFailed(String error) {
    return 'Kunde inte spara påminnelsen: $error';
  }

  @override
  String get prTitle => 'PR-titel';

  @override
  String get reviewCommentHint =>
      'Klicka bara på godkänn, eller lägg till en kommentar eller reaktion om du vill…';

  @override
  String get nothingToPreview => 'Inget att förhandsgranska';

  @override
  String get previousMatch => 'Föregående träff (⇧↵)';

  @override
  String get priorityReviewsDescription =>
      'Prioriterade granskningar och arkivöversikt.';

  @override
  String get prsCreated => 'PR:ar skapade';

  @override
  String get prsMerged => 'PR:ar sammanslagna';

  @override
  String get publishToGithub => 'Publicera till GitHub';

  @override
  String get published => 'Publicerad';

  @override
  String get pullRequestApproved => 'Pull request godkänd';

  @override
  String get pullRequests => 'Pull requests';

  @override
  String get questionLabel => 'Fråga';

  @override
  String get queued => 'I kö';

  @override
  String get react => 'Reagera';

  @override
  String get readerPreferences => 'Läsarpreferenser';

  @override
  String get reasoningEffort => 'Resonemangsinsats';

  @override
  String get recommendLabel => 'Rekommendera';

  @override
  String recordingFromDevice(String device) {
    return 'Spelar in från $device.';
  }

  @override
  String get redownload => 'Hämta igen';

  @override
  String get redownloadEmbeddingModel => 'Hämta inbäddningsmodellen igen?';

  @override
  String get redownloadVoiceModel => 'Hämta röstmodellen igen?';

  @override
  String get refinePlan => 'Förfina plan';

  @override
  String get refresh => 'Uppdatera';

  @override
  String get refreshAll => 'Uppdatera alla';

  @override
  String get refreshAllFeeds => 'Uppdatera alla flöden';

  @override
  String get reject => 'Avvisa';

  @override
  String get rejected => 'Avvisad';

  @override
  String get reload => 'Läs in igen';

  @override
  String get remove => 'Ta bort';

  @override
  String get removeBookmark => 'Ta bort bokmärke';

  @override
  String get removeEmbeddingModel => 'Ta bort inbäddningsmodellen?';

  @override
  String get removeLogo => 'Ta bort logotyp';

  @override
  String get removeRepoFromWorkspace => 'Ta bort arkiv från arbetsytan?';

  @override
  String get removeVoiceModel => 'Ta bort röstmodellen?';

  @override
  String get removed => 'Borttagen';

  @override
  String get renamed => 'Namnändrad';

  @override
  String get reopen => 'Öppna igen';

  @override
  String get resolve => 'Lös';

  @override
  String get replyEllipsis => 'Svara…';

  @override
  String repoRemovedFromWorkspace(String name) {
    return '$name tas bort från den här arbetsytan. De lokala filerna på disk rörs inte.';
  }

  @override
  String get repoNoAccessBadge => 'Ingen åtkomst';

  @override
  String reposCount(int count) {
    return 'Arkiv ($count)';
  }

  @override
  String get reposDescription =>
      'De lokala checkouts den här arbetsytan riktar sig mot.';

  @override
  String get repositories => 'Arkiv';

  @override
  String repositoriesAddFailed(int count, String error) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count arkiv',
      one: '1 arkiv',
    );
    return 'Kunde inte lägga till $_temp0: $error';
  }

  @override
  String repositoriesAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count arkiv tillagda',
      one: 'Arkiv tillagt',
    );
    return '$_temp0';
  }

  @override
  String get repositoriesSettings => 'Arkivinställningar';

  @override
  String get repositoryName => 'Arkivnamn';

  @override
  String get requestChanges => 'Begär ändringar';

  @override
  String get requested => 'Begärd';

  @override
  String get requestedChanges => 'Ändringar begärda';

  @override
  String get requirements => 'Krav';

  @override
  String get reset => 'Återställ';

  @override
  String get resolved => 'Löst';

  @override
  String get enclosedTerminalTitle => 'Avskild terminal';

  @override
  String get enclosedTerminalStart => 'Öppna skalet';

  @override
  String get enclosedTerminalStartHint =>
      'Det här skalet körs i samtalets tillfälliga VM. Den startar när du öppnar den, inte när appen startar.';

  @override
  String get terminalStreamReconnecting => 'ström avbruten – återansluter…';

  @override
  String get terminalStreamError => 'strömfel:';

  @override
  String get terminalShellExited => 'skalet avslutades';

  @override
  String get restartShell => 'Starta om skal';

  @override
  String get retry => 'Försök igen';

  @override
  String get review => 'Granskning';

  @override
  String get reviewedByMe => 'Granskade av mig';

  @override
  String get reviewers => 'Granskare';

  @override
  String get roleLabel => 'Roll';

  @override
  String get ruleHint => 'Policyregeln (markdown stöds)';

  @override
  String get ruleLabel => 'Regel';

  @override
  String get running => 'Körs';

  @override
  String get runningLabel => 'körs';

  @override
  String get runs => 'Körningar';

  @override
  String get sandboxBackendNativeLabel => 'Inbyggd sandlåda';

  @override
  String get sandboxBackendMicrovmLabel => 'Avskild VM';

  @override
  String get sandboxBackendNoneLabel => 'Ingen isolering';

  @override
  String get sandboxLinuxInstall =>
      'Inbyggd sandlåda på Linux/WSL2 använder bubblewrap. Installera med:\\n\\n  sudo apt-get install bubblewrap socat ripgrep   # Debian/Ubuntu\\n  sudo dnf install bubblewrap socat ripgrep       # Fedora/RHEL\\n  sudo pacman -S bubblewrap socat ripgrep         # Arch';

  @override
  String get sandboxMacosBuiltIn =>
      'Inbyggd sandlåda finns på macOS – använder Apple Seatbelt (`sandbox-exec`). Ingen installation krävs.';

  @override
  String get sandboxUnsupported =>
      'Inbyggd sandlåda stöds inte på den här plattformen ännu. Faller tillbaka till \"Ingen isolering\".';

  @override
  String get sandboxingDisabledDescription =>
      'Agenter körs direkt på värden med full miljö – rekommenderas inte.';

  @override
  String sandboxingEnabledDescription(String backend) {
    return 'Alla agentanrop går via $backend.';
  }

  @override
  String get save => 'Spara';

  @override
  String get saveChanges => 'Spara ändringar';

  @override
  String get adapterArguments => 'Extra argument';

  @override
  String get adapterArgumentsHint => 'Ytterligare CLI-flaggor (t.ex. --yolo)';

  @override
  String get addVariable => 'Lägg till variabel';

  @override
  String get environmentVariables => 'Miljövariabler';

  @override
  String get environmentVariablesDescription =>
      'Egna miljövariabler som skickas till den här adaptern (t.ex. API-nycklar). Lagras i nyckelringen.';

  @override
  String get variableKey => 'Nyckel';

  @override
  String get variableValue => 'Värde';

  @override
  String get savingEllipsis => 'Sparar…';

  @override
  String get scopeDiffToCommits =>
      'Begränsa diff till commits – Shift-klick för intervall';

  @override
  String get noPrsMatchSearch => 'Inga matchande pull requests';

  @override
  String get searchFactsHint => 'Sök fakta...';

  @override
  String get searchFonts => 'Sök teckensnitt…';

  @override
  String get searchGifs => 'Sök GIF:ar';

  @override
  String get searchGifsHint => 'Sök på KLIPY';

  @override
  String get searchInDiffHint => 'Sök i diff…';

  @override
  String get searchPlaceholder => 'Sök…';

  @override
  String get searching => 'Söker…';

  @override
  String secondsAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sekunder sedan',
      one: '1 sekund sedan',
    );
    return '$_temp0';
  }

  @override
  String get selectConversation => 'Välj ett samtal';

  @override
  String get selectLabel => 'Välj';

  @override
  String get semanticSearch => 'Semantisk sökning';

  @override
  String get send => 'Skicka';

  @override
  String get sendFirstMessage => 'Skicka det första meddelandet';

  @override
  String get sendMessage => 'Skicka meddelande';

  @override
  String setGithubLinkDescription(String name) {
    return 'Ange GitHub-ägare och arkivnamn för $name. Används för att lösa PR- och issue-referenser som #123 i markdown.';
  }

  @override
  String get setLabel => 'Ange';

  @override
  String get settingsLabel => 'Inställningar';

  @override
  String get settingsLanguage => 'Språk';

  @override
  String get settingsLanguageDescription => 'Välj appspråk.';

  @override
  String get showNativeNotifications => 'Visa systemaviseringar för händelser.';

  @override
  String get signedIn => 'Inloggad.';

  @override
  String signedInAs(String username) {
    return 'Inloggad som $username.';
  }

  @override
  String get skillNameRequired => 'Färdighetsnamn krävs.';

  @override
  String skillSaved(String name) {
    return 'Färdigheten \"$name\" sparades.';
  }

  @override
  String get skillsSourcesTab => 'Källor';

  @override
  String get skillsGroupWorkspace => 'Arbetsyta';

  @override
  String get skillsGroupRepositories => 'Arkiv';

  @override
  String skillsRepoSkillReadOnly(String repo) {
    return 'Den här färdigheten levereras i $repo, så den ändras där. Varje körning i den här arbetsytan kan använda den.';
  }

  @override
  String get skillSourcesDisclaimer =>
      'Färdigheter installeras från GitHub-arkiv du lägger till. Arkivmetadata är otillförlitlig – virussökningen är den verkliga säkerhetssignalen.';

  @override
  String get skillSourcesEmpty => 'Inga färdighetsarkiv';

  @override
  String get skillSourcesEmptyHint =>
      'Lägg till ett GitHub-arkiv för att bläddra bland dess färdigheter.';

  @override
  String get skillSourceAdd => 'Lägg till arkiv';

  @override
  String get skillSourceAddTitle => 'Lägg till färdighetsarkiv';

  @override
  String get skillSourceAddHint => 'https://github.com/owner/repo';

  @override
  String get skillSourceInvalidUrl =>
      'Ange en GitHub-arkiv-URL (https://github.com/owner/repo).';

  @override
  String skillSourceAdded(String repo) {
    return 'Arkivet $repo lades till.';
  }

  @override
  String skillSourceAlreadyAdded(String repo) {
    return 'Arkivet $repo är redan tillagt.';
  }

  @override
  String skillSourceRemoved(String repo) {
    return 'Arkivet $repo togs bort.';
  }

  @override
  String get skillSourceRemove => 'Ta bort';

  @override
  String skillSourceRemoveConfirmTitle(String repo) {
    return 'Ta bort $repo?';
  }

  @override
  String get skillSourceRemoveConfirmBody =>
      'Installerade färdigheter förblir installerade. Bara arkivkatalogen tas bort.';

  @override
  String get skillSourceNoSkills =>
      'Inga färdigheter hittades i det här arkivet (en färdighet är en katalog som innehåller en SKILL.md).';

  @override
  String get skillSourceRefresh => 'Uppdatera';

  @override
  String get skillSourceInstalledBadge => 'Installerad';

  @override
  String get skillSourceUpdateBadge => 'Uppdatering tillgänglig';

  @override
  String get skillSourceSlugTaken => 'Namnet används';

  @override
  String skillSourceFilesCount(num count) {
    return '$count filer';
  }

  @override
  String get skillSourceReadme => 'README';

  @override
  String get skillSourceNoReadme => 'Den här färdigheten har ingen README.';

  @override
  String get skillSourceNoMatches => 'Inga färdigheter matchar ditt filter.';

  @override
  String get skillUpdateAction => 'Uppdatera';

  @override
  String get skillUninstallAction => 'Avinstallera';

  @override
  String skillUninstallConfirmTitle(String slug) {
    return 'Avinstallera \"$slug\"?';
  }

  @override
  String skillUninstalled(String slug) {
    return 'Färdigheten \"$slug\" avinstallerades.';
  }

  @override
  String get skillFindingLine => 'rad';

  @override
  String get skillInstallAnywayOverride =>
      'Jag förstår risken – installera ändå';

  @override
  String skillInstalled(String slug) {
    return 'Färdigheten \"$slug\" installerades.';
  }

  @override
  String get skillPreviewCapabilities => 'Förmågor';

  @override
  String get skillPreviewFindings => 'Fynd';

  @override
  String get skillPreviewGuardedActions => 'Skyddade åtgärder';

  @override
  String get skillPreviewLlmReviewed => 'LLM-granskad';

  @override
  String get skillPreviewNoCapabilities => 'Inga förmågor deklarerade.';

  @override
  String get skillPreviewNoFindings => 'Inga fynd.';

  @override
  String get skillPreviewScanning => 'Skannar färdighet…';

  @override
  String get skillPreviewVerdictLabel => 'Skanningsutslag';

  @override
  String get skillPreviewVerdictPass => 'Godkänd';

  @override
  String get skillPreviewVerdictQuarantine => 'I karantän';

  @override
  String get skillPreviewVerdictWarn => 'Varning';

  @override
  String get skillQuarantineWarning =>
      'Den här färdigheten sattes i karantän av skannern. Att installera den kör kod på din maskin. Fortsätt bara om du litar på källan och har granskat fynden.';

  @override
  String get skillNotScanned => 'Inte skannad';

  @override
  String get skillOriginGithub => 'GitHub';

  @override
  String get skillOriginManual => 'Manuell';

  @override
  String get skillOriginRuntimeLocal => 'Lokal runtime';

  @override
  String get skillRulesStale => 'Skanning inaktuell';

  @override
  String get skillSaveAnywayOverride => 'Jag förstår risken – spara ändå';

  @override
  String get skillSaveBlockedBody =>
      'Innehållet blockerades innan något skrevs.';

  @override
  String get skillSaveBlockedTitle =>
      'Sparandet blockerades av skanningsgrinden';

  @override
  String get skillScanAction => 'Skanna';

  @override
  String get skillScanAll => 'Skanna alla';

  @override
  String skillScanAllSummary(int pass, int warn, int quarantine) {
    return '$pass godkända · $warn varningar · $quarantine i karantän';
  }

  @override
  String get skillStateDrifted => 'Ändrad sedan installation';

  @override
  String get skillStateUnmanaged => 'Ohanterad';

  @override
  String get skillSeverityBlocked => 'Blockerad';

  @override
  String get skillSeverityWarn => 'Varning';

  @override
  String get skillsInstalledTab => 'Installerade';

  @override
  String get skills => 'Färdigheter';

  @override
  String get skipAcceptRisk => 'Hoppa över – jag accepterar risken';

  @override
  String get skipForNow => 'Hoppa över just nu';

  @override
  String get skipSandboxing => 'Hoppa över sandlåda';

  @override
  String get skipSandboxingDialogContent =>
      'Vill du verkligen hoppa över sandlådan? Då får agenter köra kod på ditt system utan isolering.';

  @override
  String get somethingWentWrong => 'Något gick fel';

  @override
  String sourceCount(int count) {
    return '$count källa';
  }

  @override
  String sourceCountPlural(int count) {
    return '$count källor';
  }

  @override
  String get splitDiff => 'Delad (sida vid sida) diff';

  @override
  String get startLabel => 'Starta';

  @override
  String get startOnAppLaunch => 'Starta vid applansering';

  @override
  String get statusLabel => 'Status';

  @override
  String get onboardingStepConnect => 'Anslut';

  @override
  String get onboardingStepWorkspace => 'Arbetsyta';

  @override
  String get onboardingStepSandbox => 'Sandlåda';

  @override
  String get onboardingStepVoice => 'Röst';

  @override
  String get stop => 'Stoppa';

  @override
  String get stopped => 'Stoppad';

  @override
  String get success => 'Lyckades';

  @override
  String get successLabel => 'Lyckades';

  @override
  String get suggestion => 'Förslag';

  @override
  String get suggestLabel => 'Föreslå';

  @override
  String get superseded => 'Ersatt';

  @override
  String get systemDefault => 'Systemstandard';

  @override
  String get systemFonts => 'Systemteckensnitt';

  @override
  String get systemPrompt => 'Systemprompt';

  @override
  String get talkToControlCenter => 'Prata med Control Center.';

  @override
  String get taskMentionSection => 'Uppgift';

  @override
  String get testLabel => 'Test';

  @override
  String get theme => 'Tema';

  @override
  String get themeDark => 'Mörkt';

  @override
  String get themeLight => 'Ljust';

  @override
  String get themeSystem => 'System';

  @override
  String get thisCannotBeUndone => 'Det går inte att ångra.';

  @override
  String get ticketLabel => 'Ärende';

  @override
  String get titleLabel => 'Titel';

  @override
  String get todayLabel => 'Idag';

  @override
  String get topic => 'Ämne';

  @override
  String get topicHint => 't.ex. Tech Stack, Design System';

  @override
  String get totalRuns => 'Totalt antal körningar';

  @override
  String trackingParamsCount(int count) {
    return '$count spårningsparametrar';
  }

  @override
  String get typeCommandOrSearch => 'Skriv ett kommando eller sök…';

  @override
  String get typography => 'Typografi';

  @override
  String get unavailable => 'Otillgänglig';

  @override
  String get unifiedDiff => 'Enhetlig diff';

  @override
  String get unknownAuthor => 'Okänd';

  @override
  String get updateLabel => 'Uppdatera';

  @override
  String get updateToken => 'Uppdatera token';

  @override
  String updatedDaysAgo(int count) {
    return 'Uppdaterad för $count d sedan';
  }

  @override
  String updatedHoursAgo(int count) {
    return 'Uppdaterad för $count h sedan';
  }

  @override
  String get updatedJustNow => 'Uppdaterad just nu';

  @override
  String updatedMinutesAgo(int count) {
    return 'Uppdaterad för $count min sedan';
  }

  @override
  String get useSandbox => 'Använd sandlåda';

  @override
  String get userAgent => 'User-Agent';

  @override
  String get userAgentDescription =>
      'Lämna tomt för att använda appens standard-User-Agent. Vissa sajter blockerar User-Agents som inte är webbläsare.';

  @override
  String get usingSystemDefaultMicrophone =>
      'Använder systemets standardmikrofon.';

  @override
  String get viewLabel => 'Visa';

  @override
  String get viewLogs => 'Visa loggar';

  @override
  String voiceInstallFailed(String error) {
    return 'Installationen misslyckades: $error';
  }

  @override
  String get voiceModelNotInstalled =>
      'Inte installerad. Hämtar ~200 MB en gång; körs helt på enheten.';

  @override
  String get voiceModelNotInstalledLabel => 'Röstmodell inte installerad.';

  @override
  String get voiceRedownloadBody =>
      'Befintliga modellfiler tas bort och arkivet på ~200 MB hämtas igen. Rösttranskription är otillgänglig tills hämtningen är klar.';

  @override
  String get voiceRemoveBody =>
      'Rösttranskription inaktiveras tills du installerar om den. Du kan installera den igen när som helst.';

  @override
  String get voiceTranscription => 'Rösttranskription';

  @override
  String get weakIsolationDescription =>
      'Svag isolering – bara namnrymdsgräns, ingen kärngräns.';

  @override
  String get whenOffServerStaysStopped =>
      'När det är av förblir servern stoppad tills du startar den.';

  @override
  String get speechModel => 'Talmodell';

  @override
  String get speechModelHint =>
      'Används för mötestranskription och mikrofonen i meddelandefältet.';

  @override
  String get voiceModelInstalled =>
      'Installerad. Driver mötestranskription och mikrofonknappen i meddelandefältet.';

  @override
  String get meetingMicSilentWarning =>
      'Din mikrofon kan vara avstängd – de andra pratar men ingenting når din mikrofon.';

  @override
  String get meetingSummaryPrivacyNotice =>
      'Inspelning och transkription stannar på den här maskinen. Sammanfattningen skrivs av en agent, så om den använder en molnmodell skickas din utskrift och dina anteckningar till den leverantören.';

  @override
  String get meetingTemplates => 'Mallar för mötesanteckningar';

  @override
  String get meetingTemplatesHint =>
      'Forma AI-sammanfattningen för en typ av möte. Den aktiva mallen gäller nya och omkörda sammanfattningar.';

  @override
  String get meetingTemplateActive => 'Aktiv mall';

  @override
  String get meetingTemplateAdd => 'Lägg till mall';

  @override
  String get meetingTemplateNewTitle => 'Ny mall';

  @override
  String get meetingTemplateEditTitle => 'Redigera mall';

  @override
  String get meetingTemplateNameLabel => 'Namn';

  @override
  String get meetingTemplateNameHint => 't.ex. Sprintgranskning';

  @override
  String get meetingTemplateInstructionsLabel => 'Instruktioner';

  @override
  String get meetingTemplateInstructionsHint =>
      'Hur ska AI:n strukturera och betona de här anteckningarna?';

  @override
  String get agentAssistant => 'Assistent';

  @override
  String get workingMemory => 'Arbetsminne';

  @override
  String get workspaceName => 'Arbetsytans namn';

  @override
  String get workspaceScopedSkills =>
      'Arbetsytebundna färdighetsfiler kopplade till agenter.';

  @override
  String get workspaces => 'Arbetsytor';

  @override
  String get conversationWorkingMemoryHint =>
      'Anteckningar, iakttagelser och planer som körningarna i det här samtalet sparar mellan turerna…';

  @override
  String get writeSkillContent => 'Skriv färdighetsinnehållet här (Markdown)…';

  @override
  String yearsAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count år sedan',
      one: '1 år sedan',
    );
    return '$_temp0';
  }

  @override
  String get yesterday => 'Igår';

  @override
  String get focusModeStart => 'Starta fokussession';

  @override
  String get focusModeConfigTitle => 'Starta fokussession';

  @override
  String get focusModeGoalLabel => 'Mål';

  @override
  String get focusModeGoalHint => 'Vad arbetar du med?';

  @override
  String get focusModeDurationLabel => 'Varaktighet';

  @override
  String get focusModeBlockNotifications => 'Blockera aviseringar';

  @override
  String get focusModeStartButton => 'Starta';

  @override
  String get focusModeFloat => 'Minimera till fältet';

  @override
  String get dismiss => 'Stäng';

  @override
  String get acceptAndResolve => 'Acceptera och lös';

  @override
  String reviewFatigueWarning(int minutes) {
    return 'Du har granskat i $minutes min – forskning tyder på att granskningskvaliteten kan sjunka efter 60 min. Överväg en paus.';
  }

  @override
  String get notificationSound => 'Aviseringsljud';

  @override
  String get notificationSoundDescription =>
      'Ljud som spelas när en avisering visas.';

  @override
  String get notificationSoundNone => 'Inget';

  @override
  String get notificationSoundPing => 'Ping';

  @override
  String get notificationSoundChime => 'Chime';

  @override
  String get notificationSoundSoftPing => 'Mjuk ping';

  @override
  String get notificationSoundDing => 'Ding';

  @override
  String get notificationSoundBell => 'Klocka';

  @override
  String get notificationSoundDeskBell => 'Receptionsklocka';

  @override
  String get notificationSoundMessageLanded => 'Meddelande anlände';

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
  String get notificationSoundTest => 'Testa';

  @override
  String get notificationVolume => 'Volym';

  @override
  String noPrsByUserInWorkspace(String login) {
    return 'Inga PR:ar av @$login i den här arbetsytan';
  }

  @override
  String get usersLabel => 'Användare';

  @override
  String get mergePullRequest => 'Slå samman pull request';

  @override
  String get forceMergePullRequest => 'Tvinga sammanslagning av pull request';

  @override
  String get bypassAndMerge => 'Åsidosätt och slå samman';

  @override
  String get resolveConflicts => 'Lös konflikter';

  @override
  String get reviewAgain => 'Granska igen';

  @override
  String get prRailActionsLabel => 'Åtgärder för pull request';

  @override
  String mergeCommitsWillBeSquashed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count commits squashas',
      one: '1 commit squashas',
    );
    return '$_temp0';
  }

  @override
  String mergeBranchesSemantics(String head, String base) {
    return 'Slår samman $head i $base';
  }

  @override
  String reviewFilesViewedProgress(int viewed, int total) {
    return '$viewed av $total filer visade';
  }

  @override
  String get closePullRequest => 'Stäng pull request';

  @override
  String get closePullRequestConfirm =>
      'Vill du verkligen stänga den här pull requesten?';

  @override
  String get stackedPullRequests => 'Staplade pull requests';

  @override
  String partOfStack(int position, int total) {
    return 'Del av en stack ($position av $total)';
  }

  @override
  String get createStack => 'Skapa stack';

  @override
  String get createStackDialogTitle => 'Skapa pull request-stack';

  @override
  String createStackDialogBody(int count) {
    return 'De här $count pull requests staplas, underifrån och upp:';
  }

  @override
  String get createStackInvalidSelection =>
      'Välj minst två pull requests från samma arkiv för att skapa en stack';

  @override
  String get createStackNotAChain =>
      'De valda pull requests bildar inte en kedja: varje pull requests basgren måste vara den föregåendes huvudgren';

  @override
  String get createStackAlreadyStacked =>
      'En eller flera valda pull requests ingår redan i en stack';

  @override
  String get stackCreated => 'Stack skapad';

  @override
  String get stackCreationFailed => 'Kunde inte skapa stacken';

  @override
  String get squashAndMerge => 'Squasha och slå samman';

  @override
  String get createMergeCommit => 'Skapa en merge-commit';

  @override
  String get rebaseAndMerge => 'Rebasa och slå samman';

  @override
  String get mergeMethod => 'Sammanfogningsmetod';

  @override
  String get commitTitle => 'Commit-titel';

  @override
  String get commitDescription => 'Commit-beskrivning';

  @override
  String get pullRequestMerged => 'Pull request sammanslagen';

  @override
  String get pullRequestClosed => 'Pull request stängd';

  @override
  String failedToMergePr(String error) {
    return 'Kunde inte slå samman: $error';
  }

  @override
  String failedToClosePr(String error) {
    return 'Kunde inte stänga: $error';
  }

  @override
  String get markReadyForReview => 'Redo för granskning';

  @override
  String get markReadyForReviewConfirm =>
      'Den här pull requesten lämnar utkast. Granskare aviseras, obligatoriska kontroller börjar styra sammanslagningen och all automatisering som väntar på redo pull requests körs.';

  @override
  String get convertToDraft => 'Konvertera till utkast';

  @override
  String get convertToDraftConfirm =>
      'Den här pull requesten går tillbaka till utkast. Väntande granskningsförfrågningar avvisas och den kan inte slås samman förrän du markerar den som redo igen.';

  @override
  String get pullRequestMarkedReady =>
      'Pull request markerad som redo för granskning';

  @override
  String get pullRequestConvertedToDraft =>
      'Pull request konverterad till utkast';

  @override
  String failedToMarkPrReady(String error) {
    return 'Kunde inte markera som redo för granskning: $error';
  }

  @override
  String failedToConvertPrToDraft(String error) {
    return 'Kunde inte konvertera till utkast: $error';
  }

  @override
  String get checksFailing => 'Kontroller misslyckas';

  @override
  String get reviewsPending => 'Vissa granskningar väntar';

  @override
  String get mergeConflictsWithBase =>
      'Den här grenen har konflikter som måste lösas';

  @override
  String get branchOutOfDateWithBase =>
      'Den här grenen är inaktuell mot basgrenen';

  @override
  String get mergeBlockedByBranchProtection =>
      'Grenskydd blockerar den här sammanslagningen';

  @override
  String get confirm => 'Bekräfta';

  @override
  String get trustedSitesSectionTitle => 'Betrodda sajter';

  @override
  String get trustedSitesEmpty =>
      'Inga betrodda sajter. Lägg till en domän för att stänga av blockering på den.';

  @override
  String get addTrustedSite => 'Lägg till betrodd sajt';

  @override
  String get removeTrustedSite => 'Ta bort';

  @override
  String get disableBlockingForThisSite =>
      'Stäng av blockering på den här sajten';

  @override
  String get enableBlockingForThisSite => 'Slå på blockering på den här sajten';

  @override
  String get enterDomainHint => 't.ex. example.com';

  @override
  String get invalidDomain => 'Ange en giltig domän (t.ex. example.com)';

  @override
  String get pageLoadTimedOut =>
      'Sidinläsningen tog för lång tid. Läs in igen eller öppna i webbläsaren.';

  @override
  String get pipelinesScreenTitle => 'Pipelines';

  @override
  String get pipelinesScreenSubtitle =>
      'Deklarativa flerstegsarbetsflöden för agenter';

  @override
  String get pipelinesRunPipeline => 'Kör pipeline';

  @override
  String get pipelineRunLauncherTitle => 'Kör pipeline';

  @override
  String get pipelineRunSubtitle =>
      'Välj en pipeline och fyll i dess indata för att starta en körning.';

  @override
  String get pipelineRunNoInputsBadge => 'Ingen indata';

  @override
  String pipelineRunInputsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count indata',
      one: '1 indata',
    );
    return '$_temp0';
  }

  @override
  String get pipelineRunNoInputs => 'Den här pipelinen tar ingen indata.';

  @override
  String get pipelineRunSubmit => 'Kör pipeline';

  @override
  String get pipelineRunCouldNotStart => 'Kunde inte starta körningen.';

  @override
  String pipelineRunStarted(String name) {
    return 'Startade $name';
  }

  @override
  String get pipelineRunEmptyTitle => 'Inga pipelines redo att köra';

  @override
  String get pipelineRunEmptyHint =>
      'Aktivera en pipeline och slå på manuell körning i dess redigerare för att starta den här.';

  @override
  String get pipelineRunManagePipelines => 'Hantera pipelines';

  @override
  String get pipelineRunSettingsConcurrencyTitle => 'Samtidighet';

  @override
  String get pipelineRunSettingsMaxParallel => 'Max parallella körningar';

  @override
  String get pipelineRunSettingsMaxParallelHelp =>
      'Lämna tomt för obegränsat. Extra körningar väntar i kö och startar när platser blir lediga.';

  @override
  String get pipelineRunSettingsMaxParallelHint => 'Obegränsat';

  @override
  String get pipelineRunSettingsMaxParallelInvalid =>
      'Ange ett heltal på 1 eller mer, eller lämna tomt för obegränsat.';

  @override
  String get pipelineRunSettingsCostCap => 'Kostnadstak per körning';

  @override
  String get pipelineRunSettingsCostCapHint => 'Inget tak';

  @override
  String get pipelineRunSettingsCostCapHelp =>
      'I dollar. En körning som når taket parkeras tills någon höjer det. Lämna tomt för inget tak.';

  @override
  String pipelineRunSettingsCostCapInvalid(String ceiling) {
    return 'Ange ett belopp över noll, upp till $ceiling, eller lämna det tomt.';
  }

  @override
  String get pipelineRunSettingsInputsTitle => 'Indata';

  @override
  String get pipelineRunSettingsAddInput => 'Lägg till indata';

  @override
  String get pipelineRunSettingsNoInputs => 'Ingen indata ännu.';

  @override
  String get pipelineInputEditTitle => 'Indatafält';

  @override
  String get pipelineInputKeyLabel => 'Nyckel';

  @override
  String get pipelineInputKeyHelp =>
      'Tillståndsnyckel värdet lagras under (t.ex. repo_full_name).';

  @override
  String get pipelineInputLabelLabel => 'Etikett';

  @override
  String get pipelineInputTypeLabel => 'Typ';

  @override
  String get pipelineInputOptionsLabel => 'Alternativ (kommaseparerade)';

  @override
  String get pipelineInputDefaultLabel => 'Standardvärde';

  @override
  String get pipelineInputPlaceholderLabel => 'Platshållare';

  @override
  String get pipelineInputHelpLabel => 'Hjälptext';

  @override
  String get pipelineInputRequiredLabel => 'Obligatorisk';

  @override
  String get pipelineInputTypeText => 'Text';

  @override
  String get pipelineInputTypeMultiline => 'Flerradig text';

  @override
  String get pipelineInputTypeNumber => 'Nummer';

  @override
  String get pipelineInputTypeBoolean => 'Växel';

  @override
  String get pipelineInputTypeSelect => 'Välj';

  @override
  String get pipelineRunsEmpty => 'Inga pipelinekörningar ännu';

  @override
  String get pipelineRunsEmptyHint =>
      'Klicka på \"Kör pipeline\" för att starta en.';

  @override
  String get pipelinesNoSteps => 'Inga steg registrerade ännu';

  @override
  String get pipelinesNoActiveWorkspace =>
      'Välj en arbetsyta för att se dess pipelines';

  @override
  String pipelinesLoadError(String error) {
    return 'Kunde inte läsa in pipelines: $error';
  }

  @override
  String pipelinesRunFailed(String error) {
    return 'Kunde inte starta pipeline: $error';
  }

  @override
  String get pipelineStatusPending => 'Väntar';

  @override
  String get pipelineStatusQueued => 'I kö';

  @override
  String get pipelineStatusRunning => 'Körs';

  @override
  String get pipelineStatusSuspended => 'Pausad';

  @override
  String get pipelineStatusCompleted => 'Slutförd';

  @override
  String get pipelineStatusFailed => 'Misslyckades';

  @override
  String get pipelineStatusCancelled => 'Avbruten';

  @override
  String get pipelineStatusSkipped => 'Hoppad över';

  @override
  String pipelineRunStepProgress(int completed, int total) {
    return '$completed av $total steg';
  }

  @override
  String get pipelineStepStarted => 'Startad';

  @override
  String get pipelineStepFinished => 'Avslutad';

  @override
  String get pipelineStepDurationLabel => 'Varaktighet';

  @override
  String get pipelineStepError => 'Fel';

  @override
  String get pipelineStepInput => 'Indata';

  @override
  String get pipelineStepOutput => 'Utdata';

  @override
  String get pipelineStepNotExecuted => 'Inte körd ännu';

  @override
  String pipelineRunFailedAtStep(String step) {
    return 'Misslyckades vid $step';
  }

  @override
  String get pipelineRunTriggerManual => 'Manuell';

  @override
  String get pipelineStepSkippedReason => 'Hoppad över';

  @override
  String get pipelineStepPriorAttempts => 'Tidigare försök';

  @override
  String get pipelineStepAttemptLabel => 'Försök';

  @override
  String pipelineStepAttemptN(int number) {
    return 'Försök $number';
  }

  @override
  String get pipelineStepAttemptInterrupted => 'Avbruten';

  @override
  String get pipelineRunColumnPipeline => 'Pipeline';

  @override
  String get pipelineRunColumnDuration => 'Varaktighet';

  @override
  String get pipelineRunQueueNext => 'Nästa';

  @override
  String pipelineRunQueuePosition(int position) {
    return '$position i kön';
  }

  @override
  String get pipelineRunColumnStarted => 'Startad';

  @override
  String pipelineRunRerunAgo(String time) {
    return 'Omkörning $time';
  }

  @override
  String pipelineRunAttempt(int number) {
    return 'Försök $number';
  }

  @override
  String get pipelineRunAttempts => 'Försök';

  @override
  String pipelineRunAttemptOf(int number, int total) {
    return 'Försök $number av $total';
  }

  @override
  String get pipelineRunLatestAttempt => 'Senaste försöket';

  @override
  String pipelineRunFirstStarted(String time) {
    return 'först startad $time';
  }

  @override
  String get pipelineRunFilterAll => 'Alla';

  @override
  String get pipelineRunFilterEmpty => 'Inga körningar matchar det här filtret';

  @override
  String get relativeJustNow => 'just nu';

  @override
  String relativeMinutesAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count min sedan',
      one: '1 min sedan',
    );
    return '$_temp0';
  }

  @override
  String relativeHoursAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count timmar sedan',
      one: '1 timme sedan',
    );
    return '$_temp0';
  }

  @override
  String relativeDaysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dagar sedan',
      one: '1 dag sedan',
    );
    return '$_temp0';
  }

  @override
  String get pipelinesNav => 'Pipelines';

  @override
  String get pipelinesTitle => 'Pipelines';

  @override
  String get pipelinesSubtitle =>
      'Dra-och-släpp-redigerare för pipelines som kedjar ihop agentkörningar, kontroller och godkännanden.';

  @override
  String get pipelinesNew => 'Ny pipeline';

  @override
  String get pipelinesEmpty =>
      'Inga pipelines ännu. Skapa en för att komma igång.';

  @override
  String get pipelineBuiltInBadge => 'Inbyggd';

  @override
  String get pipelineDuplicate => 'Duplicera';

  @override
  String pipelineCopyName(String name) {
    return '$name (kopia)';
  }

  @override
  String get pipelineMoreActions => 'Fler åtgärder';

  @override
  String get pipelineReadOnlyNotice =>
      'Inbyggda pipelines är skrivskyddade. Duplicera den för att göra ändringar.';

  @override
  String get pipelineAlwaysOn =>
      'Alltid på. Andra funktioner är beroende av denna pipeline.';

  @override
  String get pipelineTriggerLabel => 'Utlösare';

  @override
  String get pipelineDeleteConfirmTitle => 'Ta bort pipeline?';

  @override
  String pipelineDeleteConfirmBody(String name) {
    return 'Ta bort pipelinen $name? Det går inte att ångra.';
  }

  @override
  String get pipelineEditorSubtitle =>
      'Dra nodtyper från sidofältet till duken och koppla sedan ihop dem.';

  @override
  String get unsavedChanges => 'Osparade ändringar';

  @override
  String get nodeLibraryTitle => 'Nodbibliotek';

  @override
  String get nodeLibraryHint =>
      'Dra en post till duken för att lägga till en nod.';

  @override
  String get editorEmptyCanvas => 'Dra en nod från biblioteket för att börja.';

  @override
  String get pipelineWhenThisHappens => 'När detta händer';

  @override
  String get pipelineDoThis => 'Gör detta';

  @override
  String get pipelineTidyUp => 'Städa upp layouten';

  @override
  String get pipelineEditorHint =>
      'Dra steg för att ordna · dra ett handtag för att koppla';

  @override
  String get pipelineRemoveConnection => 'Ta bort anslutning';

  @override
  String get pipelineDragToConnect => 'Dra för att koppla';

  @override
  String get pipelineNewDefaultName => 'Ny pipeline';

  @override
  String get nodeCategoryTriggers => 'Triggrar';

  @override
  String get triggerEventWebhook => 'Webhook';

  @override
  String get pipelineAddTrigger => 'Lägg till en trigger';

  @override
  String get nodeConfigTitle => 'Nodkonfiguration';

  @override
  String get nodeConfigLabel => 'Etikett';

  @override
  String get nodeSectionSubPipeline => 'Underpipeline';

  @override
  String get nodeConfigCallPipeline => 'Pipeline att köra';

  @override
  String get nodeConfigCallPipelineHint => 'Välj en pipeline…';

  @override
  String get nodeConfigCallPipelineMissing =>
      'Det här steget behöver en pipeline att köra.';

  @override
  String get nodeConfigCallNoPipeline => 'Ingen pipeline vald';

  @override
  String get nodeConfigCallInputsHelp =>
      'Det pipelinen startar med. Skriv ett värde, eller en platshållare inom dubbla klammerparenteser för att skicka med ett från den här körningen. En platshållare ensam skickar värdet oförändrat, så en lista förblir en lista. Dessa väger tyngre än indatanycklar med samma namn.';

  @override
  String get nodeConfigCallInputName => 'Indatanamn';

  @override
  String get nodeConfigCallInputValue => 'Värde';

  @override
  String get pipelineNodeSectionPrompt => 'Prompt';

  @override
  String get pipelineAgentsSection => 'Agenter';

  @override
  String get pipelineAgentsNoneLinked =>
      'Ingen Agent-nod är länkad. Dra från en Agent-nods port till den här nodens nedre kant för att länka en.';

  @override
  String pipelineAgentsResolved(String model, String skills) {
    return 'Körs med: $model · $skills';
  }

  @override
  String get pipelineAgentModelWorkspaceDefault => 'arbetsytans standardmodell';

  @override
  String get pipelineAgentModelUnsetDefault => 'Arbetsytans standardmodell';

  @override
  String get pipelineAgentModelUnsetLinked => 'Modell för de länkade agenterna';

  @override
  String get pipelineAgentSkillsAllShort => 'alla färdigheter';

  @override
  String pipelineAgentSkillsSome(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count färdigheter',
      one: '1 färdighet',
      zero: 'inga färdigheter',
    );
    return '$_temp0';
  }

  @override
  String get pipelineAgentDefineHere => 'Definiera här';

  @override
  String get pipelineAgentDefineHereHelp =>
      'Gäller ovanpå de länkade Agent-noderna: dess prompt kommer efter deras, dess modell har företräde och dess färdigheter läggs till deras.';

  @override
  String get pipelineAgentsNotAnAgent =>
      'Inte en Agent-nod i den här pipelinen';

  @override
  String get pipelineAgentsMoveUp => 'Flytta upp';

  @override
  String get pipelineAgentsMoveDown => 'Flytta ner';

  @override
  String get pipelineAgentsOpen => 'Visa nod';

  @override
  String get pipelineAgentsUnlink => 'Avlänka';

  @override
  String get pipelineAgentNodeTitle => 'Agent';

  @override
  String get pipelineAgentEyebrow => 'Agent';

  @override
  String get pipelineAgentDragToLink =>
      'Dra till en nod för att länka den här agenten';

  @override
  String pipelineAgentTileSemantics(String name) {
    return 'Agent-nod $name';
  }

  @override
  String pipelineAgentTileSubtitle(String model, String skills) {
    return '$model · $skills';
  }

  @override
  String get pipelineAgentUsedBy => 'Länkad till';

  @override
  String get pipelineAgentUsedByNone => 'Ingen nod kör den här agenten än.';

  @override
  String get pipelineAgentName => 'Namn';

  @override
  String get pipelineAgentNameHint => 'Granskare';

  @override
  String get pipelineAgentPrompt => 'Instruktioner';

  @override
  String get pipelineAgentPromptHelp =>
      'Vem agenten är och hur den arbetar. Den kommer före prompten för varje nod som kör den.';

  @override
  String get pipelineAgentPromptHint =>
      'Du granskar pull requests för korrekthet och säkerhet.';

  @override
  String get pipelineAgentModel => 'Modell';

  @override
  String get pipelineAgentSkills => 'Färdigheter';

  @override
  String get pipelineAgentSkillsAll => 'Erbjud alla färdigheter';

  @override
  String get pipelineAgentSkillsAllHelp =>
      'Inkluderar färdigheter som läggs till senare.';

  @override
  String get pipelineAgentSkillsSearch => 'Sök färdigheter';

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
      other: '$selectedString av $totalString valda',
      one: '$selectedString av 1 vald',
    );
    return '$_temp0';
  }

  @override
  String get pipelineAgentSkillsSelectAll => 'Välj alla';

  @override
  String get pipelineAgentSkillsSelectNone => 'Välj inga';

  @override
  String get pipelineAgentSkillsWorkspaceGroup => 'Arbetsyta';

  @override
  String get pipelineAgentSkillsWorkspaceEmpty =>
      'Inga färdigheter för arbetsytan är installerade.';

  @override
  String get pipelineAgentSkillsMissingGroup => 'Finns inte längre';

  @override
  String get pipelineIssueAgentMissing =>
      'Den här noden kör en agent men anger ingen. Länka en Agent-nod eller definiera en här.';

  @override
  String pipelineIssueAgentRefInvalid(String name) {
    return 'Länkar “$name”, som inte är en Agent-nod i den här pipelinen.';
  }

  @override
  String get pipelineIssueAgentNodeEmpty =>
      'Den här Agent-noden definierar inget. Ge den instruktioner, en modell eller färdigheter.';

  @override
  String get pipelineIssueAgentNodeUnlinked =>
      'Ingen nod kör den här agenten. Länka den till en nod som kör en agent, eller ta bort den.';

  @override
  String get pipelineIssueAgentLinkMisplaced =>
      'Den här noden kör ingen agent, så den kan inte länka eller definiera en.';

  @override
  String get pipelineIssueAgentNodeWired =>
      'En Agent-nod körs aldrig i flödet. Länka den till agentingången på en nod i stället för att koppla den.';

  @override
  String pipelineIssueAgentSkillInvalid(String ref) {
    return '“$ref” är inte en färdighetsreferens.';
  }

  @override
  String get pipelineIssueAgentModelIncomplete =>
      'Välj modellen och dess leverantör tillsammans.';

  @override
  String get pipelineIssueError => 'Fel';

  @override
  String get pipelineIssueWarning => 'Varning';

  @override
  String pipelineIssuesBlocking(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count noder att åtgärda',
      one: '1 nod att åtgärda',
    );
    return '$_temp0';
  }

  @override
  String pipelineIssuesWarnings(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count noder att kontrollera',
      one: '1 nod att kontrollera',
    );
    return '$_temp0';
  }

  @override
  String modelFieldOption(String name, String lane) {
    return '$name · $lane';
  }

  @override
  String modelFieldUnavailable(String ref) {
    return '$ref (inte tillgänglig)';
  }

  @override
  String get modelFieldLabel => 'Modell';

  @override
  String get nodeSectionGoal => 'Budget och kontrakt';

  @override
  String get nodeSectionData => 'Indata och utdata';

  @override
  String get nodeSectionFlow => 'När den körs';

  @override
  String get nodeSectionFailure => 'Timeout och omförsök';

  @override
  String get nodeSectionOutputRules => 'Utdataregler';

  @override
  String get nodeSectionRetention => 'Lagringstid';

  @override
  String get nodeSectionFilter => 'Filter';

  @override
  String get triggerSectionTiming => 'Tidsinställning';

  @override
  String get triggerSectionEndpoint => 'Slutpunkt';

  @override
  String nodeSectionSetCount(int count) {
    return '$count inställda';
  }

  @override
  String get nodeConfigStartWhen => 'Starta när';

  @override
  String get nodeConfigStartWhenAny => 'Något inkommande steg avslutas';

  @override
  String get nodeConfigStartWhenAll => 'Alla inkommande steg har avslutats';

  @override
  String nodeConfigRoomFromNode(String node) {
    return 'Öppnad av $node';
  }

  @override
  String get nodeConfigRoomHint => 'Välj en yta…';

  @override
  String get nodeConfigRoomHelp =>
      'Där den här nodens agenter arbetar: ytan som en Open conversation-nod öppnar för körningen, eller en befintlig yta.';

  @override
  String get nodeConfigRoomMissing =>
      'Den här noden behöver en yta. Lägg till en Open conversation-nod före den, eller välj en befintlig yta.';

  @override
  String get nodeSectionNotification => 'Avisering';

  @override
  String get nodeConfigNotifyTitle => 'Rubrik';

  @override
  String get nodeConfigNotifyTitleHint => 'Pipeline klar';

  @override
  String get nodeConfigNotifyMessage => 'Meddelande';

  @override
  String get nodeSectionLoop => 'Loop';

  @override
  String get nodeConfigLoopList => 'Lista att loopa över';

  @override
  String get nodeConfigLoopListHelp =>
      'Tillståndsnyckeln som innehåller listan. Noden kör sin agent en gång per objekt.';

  @override
  String get nodeConfigLoopItem => 'Objektnamn';

  @override
  String get nodeConfigLoopItemHelp =>
      'Vad varje objekt kallas i prompten, som en platshållare med dubbla klammerparenteser. Lämna tomt för att använda item.';

  @override
  String get nodeConfigInputKeys => 'Indatanycklar (kommaseparerade)';

  @override
  String get nodeConfigInputKeysHelp =>
      'Tillståndsnycklar den här noden förbrukar. Används för platshållarersättning i prompten.';

  @override
  String get nodeConfigRepos => 'Arkiv att klona';

  @override
  String get nodeConfigReposHelp =>
      'Arkiv som klonas och kodindexeras när den här noden startar sitt samtal. Att välja alla arkiv klonar dem alla (standard).';

  @override
  String get nodeConfigRepoBranchHint => 'Gren (standard)';

  @override
  String get nodeConfigRepoBranchHelp =>
      'Grenen varje checkout skärs från. Lämna tomt för arkivets egen standardgren – worktree får ändå en egen gren, så ingenting en agent committar landar på den här.';

  @override
  String nodeConfigReposDynamic(String entries) {
    return 'Dynamiska poster behållna: $entries';
  }

  @override
  String get nodeConfigCreateConversation => 'Öppna ett samtal i den';

  @override
  String get nodeConfigCreateConversationHelp =>
      'Lämna det här av när flera agentnoder följer – var och en öppnar en egen namngiven ström. Slå på det när en enda agentnod följer, så att rummet aldrig visar ett namnlöst samtal bredvid.';

  @override
  String get nodeConfigConversationTitle => 'Samtalsnamn';

  @override
  String get nodeConfigConversationTitleHelp =>
      'Ge agentnoden nedströms samma namn så arbetar båda i en ström. Standard är nodens etikett.';

  @override
  String get nodeConfigSpaceName => 'Ytnamn';

  @override
  String get nodeConfigSpaceNameHelp =>
      'Vad rummet den här noden öppnar kallas. Stödjer samma tillståndsplatshållare som en prompt. Lämna tomt för att använda nodens etikett.';

  @override
  String get nodeConfigSpaceNameHint => 'Granskning av pr_number';

  @override
  String get nodeConfigStreamTitle => 'Samtalsnamn';

  @override
  String get nodeConfigStreamTitleHelp =>
      'Den namngivna ström den här nodens agent arbetar i inne i rummet. Stödjer samma tillståndsplatshållare som en prompt. Lämna tomt så landar turen i rummets stående samtal, där en utspridning väver in varje agent.';

  @override
  String get nodeConfigConversationTitleHint => 'Arkitekturanalys';

  @override
  String get nodeConfigOutputKey => 'Utdatanyckel';

  @override
  String nodeConfigOutputKeyHelp(String reference) {
    return 'Senare steg läser den som $reference.';
  }

  @override
  String get variableInsert => 'Infoga en variabel';

  @override
  String get variableNoMatch => 'Ingen variabel matchar';

  @override
  String get variableSourceStep => 'Stegutdata';

  @override
  String get variableSourceInput => 'Körningsindata';

  @override
  String get variableSourceTrigger => 'Utlösare';

  @override
  String get variableSourceRun => 'Varje körning';

  @override
  String get variableSourceLoop => 'Den här loopen';

  @override
  String variableFromStep(String step) {
    return 'Skrivs av steget $step';
  }

  @override
  String variableFromTrigger(String trigger) {
    return 'Skickas av utlösaren $trigger';
  }

  @override
  String get variableFromTriggerAny => 'Skickas av utlösaren';

  @override
  String variableFromInput(String input) {
    return 'Körningsindatan $input, ifylld för en manuell körning';
  }

  @override
  String get variableFromRun => 'Sätts för varje körning';

  @override
  String get variableFromLoop => 'Objektet som den här loopen bearbetar';

  @override
  String get variableMayBeMissing =>
      'Inte varje körning har den. Saknas den läses den som tom.';

  @override
  String get variableUnknown =>
      'Inget steg före detta levererar den. Den läses som tom.';

  @override
  String get variableUnverified =>
      'Inte listad för det här steget. Den läses som tom om inte utlösaren skickar den.';

  @override
  String variableNotUpstream(String step) {
    return 'Steget $step skriver den men körs inte före det här steget. Koppla det steget uppströms.';
  }

  @override
  String variableFieldWarning(String names) {
    return 'Inte tillgänglig här: $names';
  }

  @override
  String get variableTypeText => 'Text';

  @override
  String get variableTypeNumber => 'Tal';

  @override
  String get variableTypeBoolean => 'Sant eller falskt';

  @override
  String get variableTypeList => 'Lista';

  @override
  String get variableTypeObject => 'Objekt';

  @override
  String get nodeConfigPrompt => 'Promptmall';

  @override
  String get nodeConfigPromptHelp =>
      'Använd dubbelklammerplatshållare för att hämta värden från tillståndet vid körning.';

  @override
  String get nodeConfigScript => 'Bash-skript';

  @override
  String get nodeConfigScriptHelp =>
      'Körs med bash -c i operativsystemets sandlåda. GH_TOKEN och GITHUB_TOKEN innehåller en skrivskyddad token för det länkade repot. Platshållare citeras och ersätts före körning.';

  @override
  String nodeConfigRouteKeyFrom(String source) {
    return 'Ruttnyckel från $source';
  }

  @override
  String get conditionSectionTitle => 'Villkor';

  @override
  String get conditionMode => 'Läge';

  @override
  String get conditionModeFilesAny => 'Fil(er) finns – någon';

  @override
  String get conditionModeFilesAll => 'Filer finns – alla';

  @override
  String get conditionModeComparison => 'Jämförelse';

  @override
  String get conditionModeSwitch => 'Växel';

  @override
  String get conditionFilePaths => 'Filsökvägar';

  @override
  String get conditionFilePathsAnyHelp =>
      'En sökväg per rad, relativ till baskatalogen. Ruttar sant när någon finns.';

  @override
  String get conditionFilePathsAllHelp =>
      'En sökväg per rad, relativ till baskatalogen. Ruttar sant bara när alla finns.';

  @override
  String get conditionBaseKey => 'Baskatalognyckel';

  @override
  String get conditionBaseKeyHelp =>
      'Tillståndsnyckel som håller katalogen sökvägar löses mot (standard repo_local_path).';

  @override
  String get conditionRecursive => 'Sök i underkataloger';

  @override
  String get conditionNegate => 'Invertera: rutta sant när de saknas';

  @override
  String get conditionLeft => 'Vänster värde';

  @override
  String get conditionOperator => 'Operator';

  @override
  String get conditionRight => 'Höger värde';

  @override
  String get conditionSwitchKey => 'Växla på tillståndsnyckel';

  @override
  String get conditionCases => 'Fall (kommaseparerade)';

  @override
  String get conditionCasesHelp =>
      'Ruttnycklar att matcha mot värdet, i ordning.';

  @override
  String get conditionDefaultCase => 'Standardfall';

  @override
  String get triggerManualHelp => 'Visa på körningssidan och starta för hand.';

  @override
  String get triggerKindSchedule => 'Enligt schema';

  @override
  String get triggerScheduleExprLabel => 'Schema (cron eller every:seconds)';

  @override
  String get triggerTimezoneLabel => 'Tidszon (valfritt)';

  @override
  String get triggerCatchUpLabel => 'Vid missade körningar';

  @override
  String get triggerCatchUpRunOnce => 'Kör en gång';

  @override
  String get triggerCatchUpSkip => 'Hoppa över';

  @override
  String get syncHealthTitle => 'Synkhälsa';

  @override
  String get syncHealthNeverSynced => 'Aldrig synkad';

  @override
  String get syncOutcomeOk => 'Synkad';

  @override
  String get syncOutcomeFailed => 'Misslyckades';

  @override
  String get syncOutcomeSkipped => 'Hoppad över';

  @override
  String syncHealthFailedStreak(int count) {
    return '$count fel i följd';
  }

  @override
  String get triggerWebhookHelp =>
      'En signerad webhook-URL genereras. Externa system skickar POST till den för att starta den här pipelinen.';

  @override
  String get triggerWebhookPathLabel => 'Webhook-sökväg';

  @override
  String get triggerMatchStatusLabel => 'Bara när statusen är';

  @override
  String get triggerSummaryNone => 'Inga triggrar';

  @override
  String triggerEverySeconds(int seconds) {
    return 'Var $seconds s';
  }

  @override
  String get triggerEventManual => 'Manuell körning';

  @override
  String get triggerEventSchedule => 'Schema';

  @override
  String get triggerEventPrStatusChanged => 'PR-status ändrad';

  @override
  String get triggerEventExternalPr => 'Extern PR öppnad';

  @override
  String get triggerEventPrPublished => 'PR publicerad';

  @override
  String get triggerEventPrMerged => 'PR sammanslagen';

  @override
  String get triggerEventRepoAdded => 'Arkiv tillagt';

  @override
  String get triggerEventCodeGraphWatch => 'Filändring';

  @override
  String pipelineRunCauseChangedFiles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ändrade filer',
      one: '1 ändrad fil',
    );
    return '$_temp0';
  }

  @override
  String pipelineRunCauseMorePaths(int count) {
    return '+$count till';
  }

  @override
  String get pipelineRunCauseRescan => 'Ändrad på disk';

  @override
  String get pipelineRunCauseInitial =>
      'Första indexeringen av den här checkouten';

  @override
  String get triggerEventMessageReceived => 'Meddelande mottaget';

  @override
  String get triggerEventTicketCompleted => 'Ärende slutfört';

  @override
  String get triggerEventTicketFailed => 'Ärende misslyckades';

  @override
  String get triggerEventTicketCancelled => 'Ärende avbrutet';

  @override
  String get triggerEventBudgetCrossed => 'Budgettröskel passerad';

  @override
  String get nodeLibrarySearchHint => 'Sök noder';

  @override
  String get nodeLibraryNoMatches => 'Inga matchande noder';

  @override
  String get nodeCategoryFlow => 'Flöde och logik';

  @override
  String get nodeCategoryPr => 'PR-granskning';

  @override
  String get nodeCategoryAgents => 'Agenter';

  @override
  String get nodeCategoryMessaging => 'Meddelanden';

  @override
  String get nodeCategoryCode => 'Kod';

  @override
  String get triggerDisabledTag => 'av';

  @override
  String get pipelineInputTypeRepo => 'Arkiv';

  @override
  String get pipelineRunNoRepos => 'Inga arkiv i den här arbetsytan ännu.';

  @override
  String get ticketingProvider => 'Ärendeleverantör';

  @override
  String get connectGitHubAndTicketing =>
      'Anslut en kodvärd så att Control Center kan läsa dina pull requests, issues och granskningar. Inloggningsuppgifter hålls av din server, aldrig av den här maskinen.';

  @override
  String get triggerEventTicketAssigned => 'Ärende tilldelat';

  @override
  String get triggerEventTicketCreated => 'Ärende skapat';

  @override
  String get triggerEventTicketStatusChanged => 'Ärendestatus ändrad';

  @override
  String get triggerEventMeetingRecordingStopped => 'Mötesinspelning stoppad';

  @override
  String get triggerEventSkillUpdated => 'Färdighet uppdaterad';

  @override
  String get triggerEventSpaceDeleted => 'Yta borttagen';

  @override
  String get triggerEventSpaceArchived => 'Yta arkiverad';

  @override
  String get triggerEventSpaceProvisioningChanged =>
      'Förberedelse av yta ändrad';

  @override
  String get triggerEventPrHeadChanged => 'PR-head ändrad';

  @override
  String get triggerEventEnvironmentStatusChanged => 'Miljöstatus ändrad';

  @override
  String get triggerEventEnvironmentReady => 'Miljö klar';

  @override
  String get triggerEventEnvironmentDestroyed => 'Miljö borttagen';

  @override
  String get triggerEventEnvironmentProcessExited => 'Miljöprocess avslutad';

  @override
  String get triggerExternalPrHelp =>
      'En pull request öppnad på kodvärden, inte från Control Center.';

  @override
  String get triggerPrPublishedHelp =>
      'En pull request öppnad från Control Center eller av en agent.';

  @override
  String get triggerPrStatusChangedHelp =>
      'Sammanslagen, stängd, öppnad, återöppnad eller godkänd. Filtrera efter status i inspektören.';

  @override
  String get triggerPrMergedHelp =>
      'Bara när pull requesten slås ihop, inte när den stängs eller öppnas igen.';

  @override
  String get triggerRepoAddedHelp =>
      'Ett arkiv kopplas till det här arbetsområdet.';

  @override
  String get triggerCodeGraphWatchHelp =>
      'En fil i ett kopplat arkiv ändras på disken.';

  @override
  String get triggerMessageReceivedHelp =>
      'Ett nytt meddelande kommer in i ett utrymme.';

  @override
  String get triggerTicketCreatedHelp =>
      'Ett ärende skapas i det här arbetsområdet.';

  @override
  String get triggerTicketStatusChangedHelp => 'Ett ärende byter status.';

  @override
  String get triggerTicketCompletedHelp => 'Ett ärende avslutas utan fel.';

  @override
  String get triggerTicketFailedHelp =>
      'En agentkörning misslyckades och ärendet markeras som misslyckat.';

  @override
  String get triggerTicketCancelledHelp =>
      'Ett ärende avbryts och fortsätter inte.';

  @override
  String get triggerBudgetCrossedHelp =>
      'En utgiftsgräns för arbetsytan överskrids.';

  @override
  String get triggerTicketAssignedHelp =>
      'Ett ärende tilldelas en person, agent eller ett team.';

  @override
  String get triggerMeetingRecordingStoppedHelp =>
      'En mötesinspelning tar slut.';

  @override
  String get triggerSkillUpdatedHelp =>
      'En färdighet installeras eller uppdateras.';

  @override
  String get triggerSpaceDeletedHelp => 'Ett samtalsutrymme tas bort.';

  @override
  String get triggerSpaceArchivedHelp => 'Ett samtalsutrymme arkiveras.';

  @override
  String get triggerSpaceProvisioningChangedHelp =>
      'Förberedelsen av en ytas worktrees startar, slutförs eller misslyckas.';

  @override
  String get triggerPrHeadChangedHelp =>
      'Nya commits pushas till en öppen pull request.';

  @override
  String get triggerEnvironmentStatusChangedHelp =>
      'En ytmiljö går över till en ny status.';

  @override
  String get triggerEnvironmentReadyHelp =>
      'En ytmiljö har startat och kan användas.';

  @override
  String get triggerEnvironmentDestroyedHelp => 'En ytmiljö monteras ned.';

  @override
  String get triggerEnvironmentProcessExitedHelp =>
      'En process som körs av en miljö avslutas.';

  @override
  String get navTickets => 'Ärenden';

  @override
  String get ticketsTitle => 'Ärenden';

  @override
  String get newTicket => 'Nytt ärende';

  @override
  String get noTicketsYet => 'Inga ärenden ännu';

  @override
  String get addCollaborator => 'Lägg till medarbetare';

  @override
  String get noCollaborators => 'Inga medarbetare ännu';

  @override
  String get linkedPullRequests => 'Länkade pull requests';

  @override
  String get noLinkedPullRequests => 'Inga länkade pull requests ännu';

  @override
  String get stopAgent => 'Stoppa agent';

  @override
  String get ticketProperties => 'Egenskaper';

  @override
  String get ticketTabIssue => 'Issue';

  @override
  String get ticketSelectPrompt => 'Välj ett ärende för att se dess detaljer';

  @override
  String get unassigned => 'Ej tilldelad';

  @override
  String get ticketStatusBacklog => 'Backlog';

  @override
  String get ticketStatusOpen => 'Att göra';

  @override
  String get ticketStatusInProgress => 'Pågår';

  @override
  String get ticketStatusInReview => 'Under granskning';

  @override
  String get ticketStatusDone => 'Klar';

  @override
  String get ticketStatusBlocked => 'Blockerad';

  @override
  String get ticketStatusFailed => 'Misslyckades';

  @override
  String get ticketStatusCancelled => 'Avbruten';

  @override
  String get notificationTicketAssigned => 'Ärende tilldelat';

  @override
  String get notificationTicketStatusChanged => 'Ärendestatus ändrad';

  @override
  String get priority => 'Prioritet';

  @override
  String get status => 'Status';

  @override
  String get assignee => 'Tilldelad';

  @override
  String get labels => 'Etiketter';

  @override
  String get noLabelsYet => 'Inga etiketter ännu';

  @override
  String get clearLabels => 'Rensa etiketter';

  @override
  String get pipelineStepAgentActivity => 'Agentaktivitet';

  @override
  String get runStatusCompleted => 'Slutförd';

  @override
  String get runStatusQueued => 'I kö';

  @override
  String get ticketDescription => 'Beskrivning';

  @override
  String get ticketPriorityNone => 'Ingen';

  @override
  String get ticketPriorityUrgent => 'Brådskande';

  @override
  String get ticketPriorityHigh => 'Hög';

  @override
  String get ticketPriorityMedium => 'Medel';

  @override
  String get ticketPriorityLow => 'Låg';

  @override
  String get ticketViewList => 'Lista';

  @override
  String get ticketViewBoard => 'Tavla';

  @override
  String get ticketTitlePlaceholder => 'Issue-titel';

  @override
  String get ticketDescriptionPlaceholder => 'Lägg till beskrivning…';

  @override
  String get createMore => 'Skapa fler';

  @override
  String selectedCount(int count) {
    return '$count valda';
  }

  @override
  String get clearSelection => 'Rensa urval';

  @override
  String get bulkDeleteTitle => 'Ta bort ärenden';

  @override
  String bulkDeleteMessage(int count) {
    return 'Ta bort $count valda ärenden? Det går inte att ångra.';
  }

  @override
  String get assignTo => 'Tilldela till…';

  @override
  String get notificationsTitle => 'Aviseringar';

  @override
  String get notificationsTooltip => 'Aviseringar';

  @override
  String get notificationsEmpty => 'Du är ikapp';

  @override
  String notificationsUnreadCount(int count) {
    return '$count olästa';
  }

  @override
  String get notificationsMarkRead => 'Markera som läst';

  @override
  String get notificationsMarkUnread => 'Markera som oläst';

  @override
  String get notificationsEntryActions => 'Aviseringsåtgärder';

  @override
  String get markAllRead => 'Markera alla som lästa';

  @override
  String get noWorkspace => 'Ingen arbetsyta';

  @override
  String get selectWorkspace => 'Välj en arbetsyta';

  @override
  String get navMemory => 'Minne';

  @override
  String get memoryTabFacts => 'Fakta';

  @override
  String get memoryTabPolicies => 'Policyer';

  @override
  String get memoryGraphShowFacts => 'Visa fakta';

  @override
  String get memoryGraphHideFacts => 'Dölj fakta';

  @override
  String get memoryGraphExpandAll => 'Visa alla fakta';

  @override
  String get memoryGraphCollapseAll => 'Fäll ihop alla fakta';

  @override
  String get memoryTabGraph => 'Kunskapsgraf';

  @override
  String get memoryNoWorkspace => 'Välj en arbetsyta för att se dess minne.';

  @override
  String get searchArticles => 'Sök artiklar';

  @override
  String get filterAll => 'Alla';

  @override
  String get filterUnread => 'Olästa';

  @override
  String get filterSaved => 'Sparade';

  @override
  String get saveArticle => 'Spara artikel';

  @override
  String get removeFromSaved => 'Ta bort från sparade';

  @override
  String get filterBySource => 'Filtrera efter källa';

  @override
  String get viewAsList => 'Listvy';

  @override
  String get viewAsGrid => 'Rutnätsvy';

  @override
  String get noMatchingArticles => 'Inga matchande artiklar';

  @override
  String get noMatchingArticlesBody =>
      'Prova en annan sökning eller källfilter.';

  @override
  String get allCaughtUp => 'Du är ikapp';

  @override
  String get allCaughtUpBody => 'Inga olästa artiklar – kom tillbaka senare.';

  @override
  String get openArticlesInAppDescription =>
      'Öppna länkar i den inbyggda läsaren i stället för din standardwebbläsare.';

  @override
  String get blockAdsTrackersDescription =>
      'Ta bort annonser, spårare och cookie-rutor från artiklar du öppnar i läsaren.';

  @override
  String get agentQuestionHeader => 'Fråga till dig';

  @override
  String get agentQuestionAnsweredLabel => 'Besvarad';

  @override
  String get agentQuestionFreeformHint => 'Skriv ditt svar…';

  @override
  String agentQuestionProgress(int index, int count) {
    return 'Fråga $index av $count';
  }

  @override
  String get agentQuestionSkip => 'Hoppa över';

  @override
  String get agentQuestionSkippedLabel => 'Överhoppad';

  @override
  String get agentQuestionTimedOutLabel => 'Tiden gick ut';

  @override
  String get agentQuestionTimeLeft => 'Återstående tid att svara';

  @override
  String get agentQuestionFreeformOptionHint => 'Beskriv med egna ord…';

  @override
  String get reviewRequested => 'Granskning begärd';

  @override
  String get noRepositoriesConfigured => 'Inga arkiv konfigurerade';

  @override
  String openedAgo(String age) {
    return 'Öppnad $age';
  }

  @override
  String prTimelineOpened(String author) {
    return '$author öppnade den här pull requesten';
  }

  @override
  String prTimelineOpenedWithCommits(String author, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count commits',
      one: '1 commit',
    );
    return '$author öppnade den här pull requesten med $_temp0';
  }

  @override
  String prTimelineRequestedReview(String actor, String reviewers) {
    return '$actor begärde granskning från $reviewers';
  }

  @override
  String prTimelineRemovedReviewRequest(String actor, String reviewers) {
    return '$actor tog bort granskningsförfrågan för $reviewers';
  }

  @override
  String prTimelineRequestedAndRemovedReview(
    String actor,
    String requested,
    String removed,
  ) {
    return '$actor begärde granskning från $requested och tog bort granskningsförfrågan för $removed';
  }

  @override
  String prTimelineAddedLabels(String actor, String labels, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'etiketterna',
      one: 'etiketten',
    );
    return '$actor lade till $_temp0 $labels';
  }

  @override
  String prTimelineRemovedLabels(String actor, String labels, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'etiketterna',
      one: 'etiketten',
    );
    return '$actor tog bort $_temp0 $labels';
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
      other: 'etiketterna',
      one: 'etiketten',
    );
    String _temp1 = intl.Intl.pluralLogic(
      removedCount,
      locale: localeName,
      other: 'etiketterna',
      one: 'etiketten',
    );
    return '$actor lade till $_temp0 $added och tog bort $_temp1 $removed';
  }

  @override
  String prTimelineCommitted(String author) {
    return '$author committade';
  }

  @override
  String prTimelinePushedCommits(String author, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count commits',
      one: '1 commit',
    );
    return '$author pushade $_temp0';
  }

  @override
  String prTimelineApproved(String author) {
    return '$author godkände de här ändringarna';
  }

  @override
  String prTimelineChangesRequested(String author) {
    return '$author begärde ändringar';
  }

  @override
  String prTimelineApprovedWithComments(String author, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kommentarer',
      one: '1 kommentar',
    );
    return '$author godkände de här ändringarna och lämnade $_temp0';
  }

  @override
  String prTimelineChangesRequestedWithComments(String author, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kommentarer',
      one: '1 kommentar',
    );
    return '$author begärde ändringar och lämnade $_temp0';
  }

  @override
  String prTimelineReviewedWithComments(String author, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kommentarer',
      one: '1 kommentar',
    );
    return '$author granskade och lämnade $_temp0';
  }

  @override
  String prTimelineReviewed(String author) {
    return '$author granskade';
  }

  @override
  String get prTimelineSomeone => 'Någon';

  @override
  String get prHiddenCommentAbuse =>
      'Den här kommentaren har markerats som missbruk.';

  @override
  String get prHiddenCommentOffTopic =>
      'Den här kommentaren har markerats som off-topic.';

  @override
  String get prHiddenCommentOutdated =>
      'Den här kommentaren har markerats som föråldrad.';

  @override
  String get prHiddenCommentResolved =>
      'Den här kommentaren har markerats som löst.';

  @override
  String get prHiddenCommentDuplicate =>
      'Den här kommentaren har markerats som dubblett.';

  @override
  String get prHiddenCommentSpam =>
      'Den här kommentaren har markerats som skräppost.';

  @override
  String get prHiddenCommentLowQuality =>
      'Den här kommentaren har markerats som låg kvalitet.';

  @override
  String get prHiddenCommentOther =>
      'Den här kommentaren har markerats som dold.';

  @override
  String get prHiddenCommentShow => 'Visa kommentar';

  @override
  String get prHiddenCommentHide => 'Dölj kommentar';

  @override
  String updatedAgo(String age) {
    return 'Uppdaterad $age';
  }

  @override
  String get checksPassing => 'Kontroller går igenom';

  @override
  String get checksRunning => 'Kontroller körs';

  @override
  String get needsYourReview => 'Behöver din granskning';

  @override
  String get checks => 'Kontroller';

  @override
  String get noReviewersAssigned => 'Inga granskare tilldelade';

  @override
  String get noAssignees => 'Inga tilldelade';

  @override
  String get loadingEllipsis => 'Läser in…';

  @override
  String get loadingChecks => 'Läser in kontroller…';

  @override
  String get noChecksYet => 'Inga kontroller har körts ännu';

  @override
  String get noChangesToReview => 'Inga ändringar att granska';

  @override
  String prChecksCountFailed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count misslyckade',
      one: '1 misslyckad',
    );
    return '$_temp0';
  }

  @override
  String prChecksCountRunning(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pågår',
      one: '1 pågår',
    );
    return '$_temp0';
  }

  @override
  String prChecksCountSkipped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count överhoppade',
      one: '1 överhoppad',
    );
    return '$_temp0';
  }

  @override
  String prChecksCountCancelled(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count avbrutna',
      one: '1 avbruten',
    );
    return '$_temp0';
  }

  @override
  String prChecksCountNeutral(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count neutrala',
      one: '1 neutral',
    );
    return '$_temp0';
  }

  @override
  String prChecksCountPassed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count godkända',
      one: '1 godkänd',
    );
    return '$_temp0';
  }

  @override
  String get prChecksOpenActions => 'Öppna alla kontroller';

  @override
  String get prChecksFixWithAgent => 'Åtgärda alla med agent';

  @override
  String prChecksMoreFailed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count till misslyckade kontroller',
      one: '1 till misslyckad kontroll',
    );
    return '$_temp0';
  }

  @override
  String get prCheckConclusionTimedOut => 'Tidsgränsen överskreds';

  @override
  String get prCheckConclusionActionRequired => 'Åtgärd krävs';

  @override
  String get prCheckRerun => 'Kör om';

  @override
  String prCheckRerunNamed(String name) {
    return 'Kör om $name';
  }

  @override
  String prCheckRerunFailed(String name) {
    return 'Kunde inte köra om $name';
  }

  @override
  String get prCheckRerunNotRerunnable =>
      'Den här kontrollen kan inte köras om härifrån. Endast ett misslyckat eller avbrutet GitHub Actions-jobb för den senaste commiten kan köras om.';

  @override
  String get prCheckRerunForbidden =>
      'GitHub tillät inte omkörningen. Du behöver skrivåtkomst till arkivet, och GitHub-appen behöver läs- och skrivåtkomst till Actions.';

  @override
  String get showMore => 'Visa mer';

  @override
  String get showLess => 'Visa mindre';

  @override
  String get backToPullRequests => 'Tillbaka till pull requests';

  @override
  String get pullRequestNotFound => 'Pull request hittades inte';

  @override
  String get pullRequestNotFoundBody =>
      'Den kan ha slagits samman, stängts eller flyttats.';

  @override
  String get couldntLoadPullRequest =>
      'Kunde inte läsa in den här pull requesten';

  @override
  String get showDetails => 'Visa detaljer';

  @override
  String get noDescriptionProvided => 'Ingen beskrivning angiven.';

  @override
  String get factsHint => 'Fakta visas här när dina agenter lär sig.';

  @override
  String get noFactsMatch => 'Inga fakta matchar din sökning';

  @override
  String get memoryLoadError => 'Kunde inte läsa in minne';

  @override
  String get sortRecent => 'Senaste';

  @override
  String get sortConfidence => 'Tillförlitlighet';

  @override
  String get confidenceTooltip =>
      'Hur säkra agenter är på att den här faktan är sann, från 0 till 100 %.';

  @override
  String get supersededTooltip => 'En nyare fakta har ersatt den här.';

  @override
  String get domain => 'Domän';

  @override
  String get fitToView => 'Anpassa till vyn';

  @override
  String get project => 'Projekt';

  @override
  String get newProject => 'Nytt projekt';

  @override
  String get editProject => 'Redigera projekt';

  @override
  String get deleteProject => 'Ta bort projekt';

  @override
  String get noProject => 'Inget projekt';

  @override
  String get allTickets => 'Alla ärenden';

  @override
  String get projectNamePlaceholder => 'Projektnamn';

  @override
  String get projectDescriptionPlaceholder => 'Beskrivning (valfritt)';

  @override
  String get projectColorLabel => 'Färg';

  @override
  String get noProjectsYet => 'Inga projekt ännu';

  @override
  String get projectTicketsEmpty => 'Inga ärenden i det här projektet ännu';

  @override
  String get createProject => 'Skapa projekt';

  @override
  String projectProgress(int done, int total) {
    return '$done av $total klara';
  }

  @override
  String deleteProjectConfirm(String name) {
    return 'Ta bort \"$name\"? Dess ärenden behålls och tas bort från projektet.';
  }

  @override
  String get projectStatusActive => 'Aktivt';

  @override
  String get projectStatusCompleted => 'Slutfört';

  @override
  String get projectStatusArchived => 'Arkiverat';

  @override
  String get markProjectCompleted => 'Markera som slutfört';

  @override
  String get markProjectActive => 'Markera som aktivt';

  @override
  String get archiveProject => 'Arkivera';

  @override
  String get restoreProject => 'Återställ';

  @override
  String get relations => 'Relationer';

  @override
  String get relateTo => 'Relatera till';

  @override
  String get relationSubIssueOf => 'Underärende till…';

  @override
  String get relationParentOf => 'Förälder till…';

  @override
  String get relationBlockedBy => 'Blockerad av…';

  @override
  String get relationBlocking => 'Blockerar…';

  @override
  String get relationRelatedTo => 'Relaterad till…';

  @override
  String get relationDuplicateOf => 'Dubblett av…';

  @override
  String get relationGroupParent => 'Förälder';

  @override
  String get relationGroupSubIssues => 'Underärenden';

  @override
  String get relationGroupBlockedBy => 'Blockerad av';

  @override
  String get relationGroupBlocking => 'Blockerar';

  @override
  String get relationGroupRelated => 'Relaterade';

  @override
  String get relationGroupDuplicateOf => 'Dubblett av';

  @override
  String get relationGroupDuplicatedBy => 'Duplicerad av';

  @override
  String get copyId => 'Kopiera ID';

  @override
  String get ticketIdCopied => 'Ärende-ID kopierat';

  @override
  String get searchTicketsHint => 'Sök ärenden…';

  @override
  String get noMatchingTickets => 'Inga ärenden matchar';

  @override
  String get clearAll => 'Rensa alla';

  @override
  String reviewSummary(int prs, int repos) {
    String _temp0 = intl.Intl.pluralLogic(
      prs,
      locale: localeName,
      other: '$prs PR:ar',
      one: '1 PR',
    );
    String _temp1 = intl.Intl.pluralLogic(
      repos,
      locale: localeName,
      other: '$repos arkiv',
      one: '1 arkiv',
    );
    return '$_temp0 väntar på din granskning i $_temp1';
  }

  @override
  String get manageWorkspacesSubtitle =>
      'Byt namn på en arbetsyta och ändra dess märke – välj en till vänster för att redigera den.';

  @override
  String workspaceReposMembers(int repos, int members) {
    String _temp0 = intl.Intl.pluralLogic(
      repos,
      locale: localeName,
      other: '$repos arkiv',
      one: '1 arkiv',
      zero: 'Inga arkiv',
    );
    String _temp1 = intl.Intl.pluralLogic(
      members,
      locale: localeName,
      other: '$members medlemmar',
      one: '1 medlem',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String get workspaceFactMembers => 'Medlemmar';

  @override
  String get identity => 'Identitet';

  @override
  String get uploadImage => 'Ladda upp bild';

  @override
  String get failedToSaveLogo =>
      'Kunde inte spara logotypbilden. Kontrollera att appen kan läsa den valda filen.';

  @override
  String get workspaceLogoHint =>
      'PNG, JPG eller GIF upp till 2 MB. Annars använder vi arbetsytans initial.';

  @override
  String get workspaceNameFieldHelp =>
      'Visas i växlaren, brödsmulan och på varje skärm.';

  @override
  String get dangerZone => 'Farozon';

  @override
  String get deleteThisWorkspace => 'Ta bort den här arbetsytan';

  @override
  String deleteWorkspaceLongDescription(String name) {
    return 'Tar bort $name permanent, dess arkivanslutningar, agenter och minne. Det går inte att ångra.';
  }

  @override
  String get discard => 'Kasta';

  @override
  String discardChangesQuestion(String name) {
    return 'Kasta osparade ändringar i $name?';
  }

  @override
  String get workspaceUpdated => 'Arbetsytan uppdaterades';

  @override
  String get editTitle => 'Redigera titel';

  @override
  String get editDescription => 'Redigera beskrivning';

  @override
  String get addDescription => 'Lägg till en beskrivning';

  @override
  String get prTitlePlaceholder => 'Titel';

  @override
  String get prBodyPlaceholder => 'Lämna en beskrivning';

  @override
  String get write => 'Skriv';

  @override
  String get overview => 'Översikt';

  @override
  String get noFilesChanged => 'Inga filer ändrade';

  @override
  String get diff => 'Diff';

  @override
  String get preview => 'Förhandsgranska';

  @override
  String get imageDiffModeTwoUp => 'Sida vid sida';

  @override
  String get imageDiffModeSwipe => 'Svep';

  @override
  String get imageDiffModeDifference => 'Skillnad';

  @override
  String imageDiffChangedPercent(String percent) {
    return '$percent % ändrat';
  }

  @override
  String get imageDiffPictures => 'Bilder';

  @override
  String get imageDiffSource => 'Källa';

  @override
  String get imageDiffDeleted => 'Borttaget';

  @override
  String get imageDiffAdded => 'Tillagt';

  @override
  String imageDiffDimensions(int width, int height) {
    return 'B: ${width}px | H: ${height}px';
  }

  @override
  String get outdated => 'Inaktuell';

  @override
  String get outdatedComments => 'Inaktuella kommentarer';

  @override
  String outdatedCountLabel(int count) {
    return '$count inaktuella';
  }

  @override
  String get prTemplateLabel => 'Mall';

  @override
  String get prTemplateDefault => 'Standard';

  @override
  String get addReviewers => 'Lägg till granskare';

  @override
  String get reRequestReview => 'Begär granskning igen';

  @override
  String reRequestReviewFor(String label) {
    return 'Begär granskning igen från $label';
  }

  @override
  String get addAssignees => 'Lägg till tilldelade';

  @override
  String get addLabels => 'Lägg till etiketter';

  @override
  String get searchLabels => 'Sök etiketter…';

  @override
  String get noMatchingLabels => 'Inga matchande etiketter';

  @override
  String removeLabel(String label) {
    return 'Ta bort $label';
  }

  @override
  String get searchUsers => 'Sök personer…';

  @override
  String get searchReviewers => 'Sök personer och team…';

  @override
  String get usersSectionLabel => 'Personer';

  @override
  String get userStatusBusy => 'Upptagen';

  @override
  String get teamsSectionLabel => 'Team';

  @override
  String get suggestedReviewers => 'Föreslagna granskare';

  @override
  String get noMatchingUsers => 'Inga matchande personer';

  @override
  String get noMatchingReviewers => 'Inga träffar';

  @override
  String get requiredByCodeOwners => 'Krävs av code owners';

  @override
  String get reviewRequestedWhenReady =>
      'Granskning begärs när den markeras som redo';

  @override
  String get codeOwnerOfFile => 'Du är code owner för den här filen';

  @override
  String get prFilterOwnedFilesOnly => 'Bara filer där jag är code owner';

  @override
  String reviewedOnBehalfOf(String login) {
    return 'via $login';
  }

  @override
  String get team => 'Team';

  @override
  String get markdownBold => 'Fet';

  @override
  String get markdownItalic => 'Kursiv';

  @override
  String get markdownHeading => 'Rubrik';

  @override
  String get markdownBulletList => 'Punktlista';

  @override
  String get markdownChecklist => 'Checklista';

  @override
  String get markdownCode => 'Kod';

  @override
  String get markdownLink => 'Länk';

  @override
  String get markdownQuote => 'Citat';

  @override
  String get markdownTabIndentHint =>
      'Tab gör indrag här. Tryck på Esc och sedan Tab för att flytta till nästa kontroll.';

  @override
  String get messageAuthorYou => 'Du';

  @override
  String systemMessageLabel(String content) {
    return 'System: $content';
  }

  @override
  String retryUploadNamed(String name) {
    return 'Försök igen med uppladdningen av $name';
  }

  @override
  String selectItemNamed(String name) {
    return 'Välj $name';
  }

  @override
  String get linkPullRequest => 'Länka pull request';

  @override
  String get addRelation => 'Lägg till relation';

  @override
  String get playbackPosition => 'Uppspelningsposition';

  @override
  String get prNewChangesRefreshDiff => 'Nya ändringar — Uppdatera diff';

  @override
  String get notificationsDeliverySchedule => 'Leveransschema';

  @override
  String get notificationsDeliveryScheduleSubtitle =>
      'Hur icke-brådskande aviseringar samlas och levereras.';

  @override
  String get notificationsDeliveryRealtime => 'I realtid';

  @override
  String get notificationsDeliveryEvery2Hours => 'Var 2:e timme';

  @override
  String get notificationsDeliveryDailyDigest => 'Daglig sammanfattning';

  @override
  String get notificationsQuietHours => 'Tysta timmar';

  @override
  String notificationsQuietHoursOn(String start, String end) {
    return 'Icke-brådskande aviseringar undertrycks $start–$end.';
  }

  @override
  String get notificationsQuietHoursOff =>
      'Icke-brådskande aviseringar levereras när som helst.';

  @override
  String get toolCalls => 'Verktygsanrop';

  @override
  String get markdownSupported => 'Markdown stöds';

  @override
  String get markdownAttachImages => 'Klicka för att lägga till bilder';

  @override
  String failedToUpdateTitle(String error) {
    return 'Kunde inte uppdatera titel: $error';
  }

  @override
  String failedToUpdateDescription(String error) {
    return 'Kunde inte uppdatera beskrivning: $error';
  }

  @override
  String failedToUpdateReviewers(String error) {
    return 'Kunde inte uppdatera granskare: $error';
  }

  @override
  String failedToUpdateAssignees(String error) {
    return 'Kunde inte uppdatera tilldelade: $error';
  }

  @override
  String failedToUpdateLabels(String error) {
    return 'Det gick inte att uppdatera etiketterna: $error';
  }

  @override
  String get discardChangesConfirm => 'Kasta dina ändringar?';

  @override
  String get newPr => 'Ny PR';

  @override
  String get openPullRequest => 'Öppna en pull request';

  @override
  String get composePrSubtitle =>
      'Från en gren du har pushat – inga agenter eller ärenden inblandade';

  @override
  String get createAsDraft => 'Skapa som utkast';

  @override
  String get composePrPickBranches =>
      'Välj en bas- och jämförelsegren för att förhandsgranska ändringarna.';

  @override
  String get composePrNothingToCompare =>
      'Det finns inga ändringar mellan de här grenarna.';

  @override
  String get repository => 'Arkiv';

  @override
  String get baseBranchLabel => 'Bas';

  @override
  String get compareBranchLabel => 'Jämför';

  @override
  String get selectBranch => 'Välj en gren';

  @override
  String get navMeetings => 'Möten';

  @override
  String get meetingsNoWorkspace => 'Välj en arbetsyta för att se möten.';

  @override
  String get meetingsEmpty => 'Inga möten ännu';

  @override
  String get meetingsEmptyHint =>
      'Spela in ditt första möte – ljudet stannar på den här enheten och agenten gör det till anteckningar, beslut och åtgärdspunkter.';

  @override
  String get meetingNotesHint =>
      'Skriv korta anteckningar – agenten utökar dem efter mötet.';

  @override
  String get meetingSpeakerMe => 'Du';

  @override
  String get meetingStatusRecording => 'Spelar in';

  @override
  String get meetingStatusPaused => 'Pausad';

  @override
  String get meetingStatusProcessing => 'Bearbetar';

  @override
  String get meetingStatusDone => 'Klar';

  @override
  String get meetingStatusFailed => 'Misslyckades';

  @override
  String get meetingsSubtitle =>
      'Fångade och transkriberade på den här enheten, sedan sammanfattade av en agent.';

  @override
  String get meetingsRecordMeeting => 'Spela in möte';

  @override
  String meetingsProcessingNow(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bearbetas nu',
      one: '1 bearbetas nu',
    );
    return '$_temp0';
  }

  @override
  String get meetingsLiveOpen => 'Öppna inspelning';

  @override
  String get meetingTemplateShort => 'Mall';

  @override
  String get meetingsFilterAll => 'Alla';

  @override
  String get meetingsFilterDone => 'Klara';

  @override
  String get meetingsFilterProcessing => 'Bearbetas';

  @override
  String get meetingsSearchHint => 'Filtrera efter titel, person, app…';

  @override
  String get meetingsBucketToday => 'Idag';

  @override
  String get meetingsBucketYesterday => 'Igår';

  @override
  String get meetingsBucketEarlierThisWeek => 'Tidigare den här veckan';

  @override
  String get meetingsBucketLastWeek => 'Förra veckan';

  @override
  String get meetingsBucketOlder => 'Äldre';

  @override
  String meetingsDecisionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count beslut',
      one: '1 beslut',
    );
    return '$_temp0';
  }

  @override
  String meetingsActionItemsProgress(int done, int total) {
    return '$done / $total åtgärdspunkter';
  }

  @override
  String get meetingsTranscribing => 'transkriberar och sammanfattar…';

  @override
  String get meetingsOpenAction => 'Öppna';

  @override
  String get meetingsStopProcessing => 'Stoppa';

  @override
  String get meetingsStillTranscribing =>
      'Transkriberar fortfarande – sammanfattningen visas när den är klar.';

  @override
  String get meetingsNoMatch => 'Inga möten matchar';

  @override
  String get meetingsNoMatchHint => 'Prova ett annat filter eller sökord.';

  @override
  String get meetingBackAllMeetings => 'Alla möten';

  @override
  String get meetingReRunSummary => 'Kör om sammanfattning';

  @override
  String get meetingExport => 'Exportera';

  @override
  String get meetingAugmentingBanner =>
      'Förstärker dina anteckningar från utskriften – extraherar beslut och åtgärdspunkter…';

  @override
  String get meetingTabNotes => 'Anteckningar';

  @override
  String get meetingTabTranscript => 'Utskrift';

  @override
  String get meetingTabActionItems => 'Åtgärdspunkter';

  @override
  String get meetingTabDecisions => 'Beslut';

  @override
  String get meetingNotesEnhancedToggle => 'Förbättrade';

  @override
  String get meetingNotesYoursToggle => 'Dina anteckningar';

  @override
  String get meetingEnhancedByAgent => 'Förbättrad av agent · från utskrift';

  @override
  String get meetingEnhancedPending =>
      'Agenten arbetar fortfarande med den här sammanfattningen.';

  @override
  String get meetingNotesEmpty => 'Inga förbättrade anteckningar ännu.';

  @override
  String get meetingNotesSavedLocally => 'Sparad lokalt';

  @override
  String get meetingNotesSaving => 'Sparar…';

  @override
  String get meetingViewFullTranscript => 'Visa hela utskriften';

  @override
  String get meetingTranscriptSearchHint => 'Sök i utskriften…';

  @override
  String get meetingSpeakerEveryone => 'Alla';

  @override
  String get meetingSpeakerOthers => 'Andra';

  @override
  String get meetingTranscriptEmpty => 'Ingen utskrift ännu.';

  @override
  String get meetingActionItemsEmpty => 'Inga åtgärdspunkter extraherade.';

  @override
  String get meetingActionItemFrom => 'från det här mötet';

  @override
  String get meetingCreateTicket => 'Skapa ärende';

  @override
  String meetingTicketCreated(String key) {
    return 'Ärendet $key skapades och skickades ut.';
  }

  @override
  String get meetingTicketFailed => 'Kunde inte skapa ärendet.';

  @override
  String get meetingDecisionsEmpty => 'Inga beslut loggade.';

  @override
  String get meetingEditTitle => 'Redigera titel';

  @override
  String get meetingTitleLabel => 'Titel';

  @override
  String get meetingAddActionItem => 'Lägg till åtgärdspunkt';

  @override
  String get meetingEditActionItem => 'Redigera åtgärdspunkt';

  @override
  String get meetingDeleteActionItem => 'Ta bort åtgärdspunkt';

  @override
  String get meetingActionItemContentLabel => 'Åtgärdspunkt';

  @override
  String get meetingActionItemContentHint => 'Vad behöver göras?';

  @override
  String get meetingActionItemOwnerLabel => 'Ägare';

  @override
  String get meetingActionItemOwnerHint => 'Vem ansvarar? (valfritt)';

  @override
  String get meetingAddDecision => 'Lägg till beslut';

  @override
  String get meetingEditDecision => 'Redigera beslut';

  @override
  String get meetingDeleteDecision => 'Ta bort beslut';

  @override
  String get meetingDecisionContentLabel => 'Beslut';

  @override
  String get meetingDecisionContentHint => 'Vad beslutades?';

  @override
  String get meetingReRunStarted => 'Kör om sammanfattaren på utskriften…';

  @override
  String get meetingReRunNoTranscript =>
      'Det finns ingen utskrift att sammanfatta ännu.';

  @override
  String get meetingNotesEmptyDescription =>
      'Skapa dem från utskriften eller skriv egna.';

  @override
  String get meetingNotesGenerate => 'Skapa anteckningar';

  @override
  String get meetingNotesWriteOwn => 'Skriv egna';

  @override
  String get meetingNothingTranscribed => 'Ingenting transkriberades.';

  @override
  String get meetingNothingTranscribedDescription =>
      'Det finns ingen utskrift att sammanfatta, men du kan fortfarande föra egna anteckningar.';

  @override
  String get meetingOverviewSpeakers => 'Talare';

  @override
  String get meetingOverviewSpeakersEmpty =>
      'Taltid per talare visas när det finns en utskrift.';

  @override
  String meetingOverviewMoreSpeakers(int count) {
    return '+$count till';
  }

  @override
  String meetingOverviewSpeakerShare(
    String name,
    String share,
    String duration,
  ) {
    return '$name: $share av taltiden, $duration';
  }

  @override
  String get meetingOverviewActionItemsAllDone =>
      'Alla åtgärdspunkter är klara.';

  @override
  String meetingOverviewViewAll(int count) {
    return 'Visa alla ($count)';
  }

  @override
  String get meetingExportCopied =>
      'Anteckningar kopierade till urklipp som Markdown.';

  @override
  String get meetingExportSaved => 'Mötet exporterades.';

  @override
  String meetingExportFailed(String error) {
    return 'Exporten misslyckades: $error';
  }

  @override
  String get meetingExportNothing => 'Det finns inget att exportera ännu.';

  @override
  String get meetingPlaybackPlay => 'Spela';

  @override
  String get meetingPlaybackPause => 'Pausa';

  @override
  String get meetingPlaybackUnavailable =>
      'Ljuduppspelning saknas på den här enheten.';

  @override
  String get meetingDetectedTitle => 'Möte upptäckt';

  @override
  String meetingDetectedSubtitle(String label) {
    return 'Det ser ut som att \"$label\" pågår. Spela in det?';
  }

  @override
  String get meetingDetectedSubtitleGeneric =>
      'Det ser ut som att ett möte pågår. Spela in det?';

  @override
  String get meetingDetectedDismiss => 'Avfärda';

  @override
  String get meetingAutoStopTitle =>
      'Det här mötet ser ut att vara över. Stoppa inspelningen?';

  @override
  String get meetingAutoStopStop => 'Stoppa';

  @override
  String get meetingAutoStopKeep => 'Fortsätt spela in';

  @override
  String get meetingAutoDetect => 'Upptäck möten automatiskt';

  @override
  String get meetingAutoDetectDescription =>
      'Bevaka kalendern och konferensappar och erbjud att spela in när ett möte startar.';

  @override
  String get meetingsRecordingCrumb => 'Spelar in…';

  @override
  String get meetingRecordTitleHint => 'Mötestitel';

  @override
  String get meetingRecordTappingLabel => 'Tar upp:';

  @override
  String get meetingRecordMic => 'Mikrofon';

  @override
  String get meetingRecordSystemAudio => 'Systemljud';

  @override
  String get meetingRecordPause => 'Pausa';

  @override
  String get meetingRecordResume => 'Återuppta';

  @override
  String get meetingRecordStop => 'Stoppa och sammanfatta';

  @override
  String get meetingRecordYourNotes => 'Dina anteckningar';

  @override
  String get meetingRecordNotesPlaceholder =>
      'Skriv medan du lyssnar. Några fragment räcker – när du stoppar utökar agenten dem med utskriften.';

  @override
  String get meetingRecordLiveTranscript => 'Liveutskrift';

  @override
  String get meetingRecordDecoding => 'avkodar på enheten';

  @override
  String get meetingRecordListening =>
      'Lyssnar… tal syns här inom en sekund eller två, märkt Du / Andra.';

  @override
  String get meetingRecordPausedHint =>
      'Pausad – ljud ignoreras tills du återupptar.';

  @override
  String get meetingRecordNotActive => 'Ingen aktiv inspelning.';

  @override
  String get meetingHudRecording => 'spelar in';

  @override
  String get meetingHudPaused => 'pausad';

  @override
  String get meetingHudOpen => 'Öppna';

  @override
  String get meetingHudStop => 'Stoppa';

  @override
  String get meetingToolbarPopOut => 'Poppa ut';

  @override
  String get meetingToolbarHoldToStop =>
      'Håll inne för att stoppa inspelningen';

  @override
  String get meetingToolbarSemanticLabel => 'Verktygsfält för mötesinspelning';

  @override
  String get orchestrate => 'Orkestrera';

  @override
  String get messageFailed => 'Körningen misslyckades';

  @override
  String get turnLimitReached =>
      'Stoppad vid turgränsen – svara för att fortsätta';

  @override
  String get retried => 'Försökt igen';

  @override
  String replyingTo(String name) {
    return 'svarar $name';
  }

  @override
  String get transcriptThinking => 'Tänker…';

  @override
  String transcriptThoughtFor(String duration) {
    return 'Tänkte i $duration';
  }

  @override
  String get transcriptStatusMakingEdits => 'Gör redigeringar…';

  @override
  String get transcriptStatusReadingFiles => 'Läser filer…';

  @override
  String get transcriptStatusSearching => 'Söker i kodbasen…';

  @override
  String get transcriptStatusRunningCommands => 'Kör kommandon…';

  @override
  String get transcriptStatusResponding => 'Svarar…';

  @override
  String transcriptStatusRunningTool(String tool) {
    return 'Kör $tool…';
  }

  @override
  String get transcriptInput => 'Indata';

  @override
  String get transcriptOutput => 'Utdata';

  @override
  String get transcriptErrorLabel => 'Fel';

  @override
  String get transcriptSandboxBlocked => 'Sandlådan blockerade en åtgärd';

  @override
  String transcriptShowFullOutput(int kb) {
    return 'Visa all utdata (+$kb KB)';
  }

  @override
  String transcriptShowAllLines(int count) {
    return 'Visa alla $count rader';
  }

  @override
  String transcriptShowingFirstLines(int count) {
    return 'Visar de första $count raderna';
  }

  @override
  String get transcriptGrepNoMatches => 'Inga träffar';

  @override
  String transcriptGrepStats(int matches, int files) {
    String _temp0 = intl.Intl.pluralLogic(
      matches,
      locale: localeName,
      other: '$matches träffar',
      one: '1 träff',
    );
    String _temp1 = intl.Intl.pluralLogic(
      files,
      locale: localeName,
      other: '$files filer',
      one: '1 fil',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String meetingSpeakerPerson(int number) {
    return 'Person $number';
  }

  @override
  String get meetingRenameSpeakerTooltip => 'Byt namn på talare';

  @override
  String get meetingRenameSpeakerTitle => 'Byt namn på talare';

  @override
  String get meetingSpeakerNameLabel => 'Namn';

  @override
  String get meetingSpeakerSuggestFromCalendar =>
      'Från det här mötets inbjudna';

  @override
  String get meetingRenameSpeakerApplyAll =>
      'Tillämpa på alla block från den här talaren';

  @override
  String get meetingRenameSpeakerScopeHint =>
      'När det är av byts bara den valda raden namn.';

  @override
  String get meetingLinkEvent => 'Länka till händelse';

  @override
  String get meetingChangeEvent => 'Byt händelse';

  @override
  String get meetingLinkEventTitle => 'Länka till en kalenderhändelse';

  @override
  String get meetingLinkEventSearchHint => 'Sök händelser';

  @override
  String get meetingLinkEventEmpty => 'Inga närliggande kalenderhändelser';

  @override
  String get meetingUnlinkEvent => 'Ta bort länk';

  @override
  String get calendarLinkExistingMeeting => 'Länka till befintligt möte';

  @override
  String get calendarLinkMeetingTitle => 'Länka ett möte';

  @override
  String get calendarLinkMeetingSearchHint => 'Sök möten';

  @override
  String get calendarLinkMeetingEmpty => 'Inga möten att länka';

  @override
  String get meetingRenameSpeakerFailed => 'Kunde inte byta namn på talaren';

  @override
  String get calendarLinkUpdateFailed => 'Kunde inte uppdatera kalenderlänken';

  @override
  String get rename => 'Byt namn';

  @override
  String get notNow => 'Inte nu';

  @override
  String get meetingSaveVoiceProfileTitle => 'Spara röstprofil?';

  @override
  String meetingSaveVoiceProfileBody(String name) {
    return 'Känn igen $name automatiskt i framtida möten genom att spara deras röstavtryck.';
  }

  @override
  String meetingVoiceProfileSaved(String name) {
    return 'Sparade röstprofil för $name';
  }

  @override
  String get meetingVoiceProfileSaveFailed => 'Kunde inte spara röstprofilen';

  @override
  String get voiceProfilesSection => 'Röstprofiler';

  @override
  String get voiceProfilesDescription =>
      'Sparade röster känns igen automatiskt i framtida möten.';

  @override
  String get voiceProfilesEmpty =>
      'Inga sparade röster ännu. Namnge en talare i en mötesutskrift och välj sedan \"Spara röstprofil\".';

  @override
  String voiceProfileSamples(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sampel',
      one: '1 sampel',
    );
    return '$_temp0';
  }

  @override
  String get renameVoiceProfileTitle => 'Byt namn på röstprofil';

  @override
  String get deleteVoiceProfileTitle => 'Ta bort röstprofil?';

  @override
  String deleteVoiceProfileBody(String name) {
    return 'Sluta känna igen $name? Deras sparade röstavtryck tas bort. Namn som redan tillämpats i tidigare möten behålls.';
  }

  @override
  String get connectedLabel => 'Ansluten';

  @override
  String get ideTabGeneral => 'Allmänt';

  @override
  String get ideTabExplorer => 'Utforskare';

  @override
  String get ideTabSourceControl => 'Källkontroll';

  @override
  String get generalSectionTodos => 'Att göra';

  @override
  String get generalSectionGoals => 'Mål';

  @override
  String get goalRunStatusActive => 'Aktivt';

  @override
  String get goalRunStatusPaused => 'Pausat';

  @override
  String get goalRunStatusCompleted => 'Slutfört';

  @override
  String get goalRunStatusFailed => 'Misslyckades';

  @override
  String get goalRunStatusCancelled => 'Avbrutet';

  @override
  String get goalRunStatusBudgetExhausted => 'Budgeten är slut';

  @override
  String get goalRunPause => 'Pausa mål';

  @override
  String get goalRunResume => 'Återuppta mål';

  @override
  String goalRunResumeRaise(String cap) {
    return 'Återuppta · höj taket till $cap';
  }

  @override
  String get goalRunStop => 'Stoppa mål';

  @override
  String get generalSectionAgents => 'Agenter';

  @override
  String get generalSectionTerminals => 'Terminaler';

  @override
  String get generalTodosEmpty => 'Inga att-göra ännu';

  @override
  String agentsPanelStopChild(String title) {
    return 'Stoppa $title';
  }

  @override
  String get agentMessageKindQuestion => 'Fråga';

  @override
  String get agentMessageKindAnswer => 'Svar';

  @override
  String get agentMessageKindProgress => 'Förlopp';

  @override
  String get agentMessageKindReport => 'Rapport';

  @override
  String agentMessageRowSemantics(String from, String to) {
    return 'Meddelande från $from till $to';
  }

  @override
  String agentMessageOpenConversation(String title) {
    return 'Öppna $title';
  }

  @override
  String get generalTerminalsEmpty => 'Inga terminaler öppna';

  @override
  String get generalSectionBrowsers => 'Webbläsare';

  @override
  String get generalSectionComputers => 'Datorer';

  @override
  String get generalBrowsersEmpty => 'Inga webbläsare öppna';

  @override
  String get generalComputersEmpty => 'Inga datorer öppna';

  @override
  String get generalSectionPhones => 'Telefoner';

  @override
  String get generalPhonesEmpty => 'Inga telefoner öppna';

  @override
  String get pauseAgent => 'Pausa agent';

  @override
  String get resumeAgent => 'Återuppta agent';

  @override
  String get agentCannotPause =>
      'Den här agenten kan inte pausas – stoppa den i stället.';

  @override
  String get goalClear => 'Rensa mål';

  @override
  String get undoLabelGoalClear => 'rensa mål';

  @override
  String get todoStatusPending => 'Inte startad';

  @override
  String get todoStatusInProgress => 'Pågår';

  @override
  String get todoStatusCompleted => 'Klar';

  @override
  String get reorderTodo => 'Ändra ordning på att-göra';

  @override
  String get focusTerminal => 'Fokusera terminal';

  @override
  String get focusMachine => 'Fokusera maskin';

  @override
  String get focusBrowser => 'Fokusera webbläsare';

  @override
  String get todoEditorTitle => 'Redigera att-göra';

  @override
  String get todoEditorHint =>
      'En post per rad. Använd - [ ] för väntande, - [~] för pågående, - [x] för klar.';

  @override
  String get todoNeedsText => 'Lägg till text efter kommandot';

  @override
  String get todoNotFound => 'Ingen matchande att-göra';

  @override
  String get todoCleared => 'Rensade att-göra-listan';

  @override
  String get todoNothingToCopy => 'Inget att kopiera';

  @override
  String todoAdded(String content) {
    return 'Lade till \"$content\"';
  }

  @override
  String todoStarted(String content) {
    return 'Startade \"$content\"';
  }

  @override
  String todoCompleted(String content) {
    return 'Slutförde \"$content\"';
  }

  @override
  String todoRemoved(String content) {
    return 'Tog bort \"$content\"';
  }

  @override
  String todoCopied(int count) {
    return 'Kopierade $count poster';
  }

  @override
  String todoImported(int count) {
    return 'Importerade $count poster';
  }

  @override
  String todoUnknownSubcommand(String name) {
    return 'Okänt att-göra-kommando \"$name\"';
  }

  @override
  String get terminal => 'Terminal';

  @override
  String get ideCloseTab => 'Stäng flik';

  @override
  String get ideReopenClosedTab => 'Öppna stängd flik igen';

  @override
  String get ideSplitEditor => 'Dela redigerare';

  @override
  String get ideSplitRight => 'Dela åt höger';

  @override
  String get ideSplitDown => 'Dela nedåt';

  @override
  String get ideSplitLeft => 'Dela åt vänster';

  @override
  String get ideSplitUp => 'Dela uppåt';

  @override
  String get ideCloseGroup => 'Stäng grupp';

  @override
  String get ideCloseOthers => 'Stäng övriga';

  @override
  String get ideCloseToRight => 'Stäng till höger';

  @override
  String get ideCloseSaved => 'Stäng sparade';

  @override
  String get ideCloseAll => 'Stäng alla';

  @override
  String get ideSplit => 'Dela';

  @override
  String get ideToggleSidebar => 'Växla sidofält';

  @override
  String get ideNewTab => 'Öppna redigerare';

  @override
  String get ideNewTabMenu => 'Ny flik';

  @override
  String ideReviewCodeInRepo(String repo) {
    return 'Granska kod ($repo)';
  }

  @override
  String get ideRevertConfirmTitle => 'Ångra ändringar';

  @override
  String get ideRevertUntracked => 'Ospårade filer kan inte återställas';

  @override
  String get ideRevertFailed =>
      'Kunde inte återställa filerna. Samtalets worktree kan saknas.';

  @override
  String ideRevertSomeSkipped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count filer',
      one: '1 fil',
    );
    return '$_temp0 kunde inte återställas (ospårade).';
  }

  @override
  String get ideSearchMatchCase => 'Matcha skiftläge';

  @override
  String get ideSearchWholeWord => 'Helt ord';

  @override
  String get ideSearchRegex => 'Regex';

  @override
  String get ideSearchFilters => 'Sökfilter';

  @override
  String get ideSearchFilesToInclude => 'Filer att inkludera';

  @override
  String get ideSearchFilesToExclude => 'Filer att utesluta';

  @override
  String get ideNoOpenTabs => 'Inga öppna flikar – använd + för att öppna';

  @override
  String get ideBrowserAddressHint => 'Ange adress eller sök';

  @override
  String get ideSimpleWebBrowser => 'Enkel webbläsare';

  @override
  String get ideWebBrowser => 'Webbläsare';

  @override
  String get ideBrowserEnterUrl =>
      'Ange en URL i adressfältet för att börja surfa';

  @override
  String get ideCodeServer => 'Redigerare';

  @override
  String ideUnsavedChangesTitle(String fileName) {
    return 'Spara ändringar i $fileName?';
  }

  @override
  String get ideUnsavedChangesBody =>
      'Dina ändringar går förlorade om du inte sparar dem.';

  @override
  String get ideDontSave => 'Spara inte';

  @override
  String get editorAutoSave => 'Spara automatiskt';

  @override
  String get editorAutoSaveDescription =>
      'Spara ändringar automatiskt i den inbäddade redigeraren.';

  @override
  String get editorAutoSaveOff => 'Av';

  @override
  String get editorAutoSaveAfterDelay => 'Efter en fördröjning';

  @override
  String get editorAutoSaveOnFocusChange => 'Vid fokusbyte';

  @override
  String get ideCodeServerUnavailable =>
      'Code-server saknas på den här servern';

  @override
  String get ideCodeServerUnavailableHint =>
      'Installera code-server (coder/code-server) på servervärden och öppna sedan redigeraren igen.';

  @override
  String get ideCodeServerInstalling => 'Förbereder redigerare…';

  @override
  String get ideCodeServerOpenInBrowser => 'Öppna redigerare i webbläsaren';

  @override
  String get ideCodeServerError => 'Kunde inte öppna redigeraren';

  @override
  String get paneSuspendedCaption =>
      'Vilande för att spara resurser – den läses in igen när den får fokus';

  @override
  String get ideFolderLoadFailed => 'Kunde inte läsa in den här mappen';

  @override
  String get ideFileSearchFailed => 'Kunde inte söka i filer';

  @override
  String get ideSearchInFiles => 'Sök i filer';

  @override
  String get ideNoContentMatches => 'Inga träffar';

  @override
  String get ideSourceControlCreatePr => 'Skapa pull request';

  @override
  String get ideSourceControlNoChanges => 'Inga ändringar';

  @override
  String get noReposInConversation => 'Inga arkiv i det här samtalet';

  @override
  String get ideSourceControlNoSpace =>
      'Öppna ett samtal för att se dess ändringar';

  @override
  String get ideFileLoading => 'Läser in…';

  @override
  String get ideFileBinary => 'Binärfil';

  @override
  String get mcpApprovalMode => 'Verktygsgodkännande';

  @override
  String get mcpApprovalModeDescription =>
      'Vilka åtgärder i Control Centers egna verktyg, anropade via dess MCP-slutpunkt eller av dess agenter, som körs utan att fråga. Läsningar tillåts alltid; högre nivåer frågar. Servrar inne i en körning följer den körningens åtgärdspolicy.';

  @override
  String get mcpApprovalAlwaysAsk => 'Fråga alltid';

  @override
  String get mcpApprovalWrite => 'Godkänn skrivningar automatiskt';

  @override
  String get mcpApprovalYolo => 'Godkänn allt automatiskt';

  @override
  String get mcpReconnect => 'Återanslut';

  @override
  String get mcpStatusConnected => 'Ansluten';

  @override
  String get mcpStatusConnecting => 'Ansluter…';

  @override
  String get mcpStatusNeedsAuth => 'Behöver auktorisering';

  @override
  String get mcpStatusFailed => 'Misslyckades';

  @override
  String get mcpStatusCircuitOpen => 'Pausad';

  @override
  String get mcpStatusDisabled => 'Inaktiverad';

  @override
  String get providersAndModels => 'Leverantörer och modeller';

  @override
  String get providersAndModelsDescription =>
      'Lista varje leverantör den inbyggda agenten kan använda – ange en API-nyckel eller logga in med webbläsaren, se varje ansluten leverantörs modeller och priser och styr vilka leverantörer den här arbetsytan får använda.';

  @override
  String get syncNow => 'Synka nu';

  @override
  String syncNowResult(int applied, int failed) {
    return 'Synk klar – $applied tillämpade, $failed misslyckades';
  }

  @override
  String syncNowFailed(String error) {
    return 'Synken misslyckades: $error';
  }

  @override
  String get denied => 'Nekad';

  @override
  String get allowed => 'Tillåten';

  @override
  String allowProviderSemantic(String provider) {
    return 'Tillåt $provider';
  }

  @override
  String enabledViaEnv(String key) {
    return 'Aktiverad via $key';
  }

  @override
  String costPerMillion(String input, String output) {
    return '$input / $output per 1M';
  }

  @override
  String contextTokens(String tokens) {
    return '$tokens kontext';
  }

  @override
  String get subscriptionUsage => 'Prenumerationsanvändning';

  @override
  String get subscriptionUsageUnavailable => 'Otillgänglig';

  @override
  String get subscriptionUsageExhausted => 'Kvoten är slut';

  @override
  String get subscriptionUsageSignInRequired => 'Logga in igen';

  @override
  String get subscriptionUsageSignInExpired =>
      'Inloggningen har gått ut, förnyas vid nästa körning';

  @override
  String subscriptionUsagePercentUsed(int percent) {
    return '$percent % använt';
  }

  @override
  String resetsIn(String duration) {
    return 'Återställs om $duration';
  }

  @override
  String get feedbackHelpful => 'Det här var hjälpsamt';

  @override
  String get feedbackNotHelpful => 'Det här var inte hjälpsamt';

  @override
  String get modeAgent => 'Agent';

  @override
  String get modePlan => 'Plan';

  @override
  String get modeReview => 'Granskning';

  @override
  String get modeOrchestrate => 'Orkestrera';

  @override
  String get modeAgentDescription =>
      'Arbetar med uppgiften själv: läser, redigerar filer och kör kommandon.';

  @override
  String get modePlanDescription =>
      'Läser och föreslår en plan för dig att godkänna. Ändrar ingenting förrän du gör det.';

  @override
  String get modeReviewDescription =>
      'Granskar arbetet och rapporterar fynd. Ändrar ingenting.';

  @override
  String get modeOrchestrateDescription =>
      'Delegerar arbetet till delsamtal och övervakar dem. Kan inte redigera filer eller köra kommandon själv.';

  @override
  String get editorTheme => 'Redigerartema';

  @override
  String get editorThemeDescription =>
      'Importera ett VS Code-färgtema så att den inbäddade diffen och redigeraren matchar din IDE.';

  @override
  String get editorThemePasteHint =>
      'Klistra in innehållet i en VS Code-färgtema-JSON-fil';

  @override
  String get editorThemeImported => 'Tema importerat';

  @override
  String get editorThemeInvalid =>
      'Det ser inte ut som ett giltigt VS Code-tema';

  @override
  String get importTheme => 'Importera tema';

  @override
  String get clearTheme => 'Rensa tema';

  @override
  String get openInDiffViewer => 'Öppna i diffvisaren';

  @override
  String get shellCommand => 'Kommando';

  @override
  String get shellOutput => 'Utdata';

  @override
  String get revertToHere => 'Återställ hit';

  @override
  String get revertConfirmBody =>
      'Dölj meddelandena efter den här punkten och rulla tillbaka agentens filändringar till den här turen? Du kan ångra det här.';

  @override
  String get revert => 'Återställ';

  @override
  String get revertedToHere => 'Återställd hit';

  @override
  String get nothingToRevert => 'Inget att återställa';

  @override
  String get undoRevert => 'Ångra återställning';

  @override
  String get revertUndone => 'Återställning ångrad';

  @override
  String get systemBehavior => 'Systembeteende';

  @override
  String get keepAwakeTitle => 'Håll datorn vaken medan agenter körs';

  @override
  String get keepAwakeOnSubtitle => 'Datorn sover inte medan en agent arbetar';

  @override
  String get keepAwakeOffSubtitle =>
      'Datorn kan somna även medan en agent arbetar';

  @override
  String get spaces => 'Ytor';

  @override
  String get spacesHomeDescription =>
      'Välj en yta från listan, eller starta en ny.';

  @override
  String get noSpacesYet => 'Inga ytor ännu';

  @override
  String get newSpace => 'Ny yta';

  @override
  String get spaceName => 'Ytnamn';

  @override
  String get spaceReposHint => 'Arkiv att ta med';

  @override
  String get newSpaceFolder => 'Ny mapp';

  @override
  String get folderName => 'Mappnamn';

  @override
  String get spaceFolderNone => 'Ingen mapp';

  @override
  String get spaceFolderField => 'Mapp';

  @override
  String get renameSpaceFolder => 'Byt namn på mapp';

  @override
  String get deleteSpaceFolder => 'Ta bort mapp';

  @override
  String get moveSpaceToFolder => 'Flytta till mapp';

  @override
  String get removeSpaceFromFolder => 'Ta bort från mapp';

  @override
  String get spaceFolderActions => 'Mappåtgärder';

  @override
  String get deleteFolderWithSpacesWarning =>
      'Om du tar bort utrymmen permanent försvinner deras meddelanden och arbetskataloger för alla. Det går inte att ångra.';

  @override
  String get deleteSpacesInFolder =>
      'Ta bort utrymmena i den här mappen permanent';

  @override
  String get deleteFolderAndSpaces => 'Ta bort mapp och utrymmen';

  @override
  String get keepSpacesInFolder => 'Annars blir utrymmena kvar utanför mappar.';

  @override
  String get noSpaceFoldersYet => 'Inga mappar än';

  @override
  String get spaceFolderPin => 'Fäst mapp';

  @override
  String get spaceFolderUnpin => 'Lösgör mapp';

  @override
  String get spaceFolderCustomize => 'Anpassa…';

  @override
  String get spaceFolderCustomizeTitle => 'Anpassa mapp';

  @override
  String get spaceFolderIconKindIcon => 'Ikon';

  @override
  String get spaceFolderIconKindEmoji => 'Emoji';

  @override
  String get spaceFolderIconKindMonogram => 'Monogram';

  @override
  String get spaceFolderEmojiHint => 'Skriv eller klistra in en emoji';

  @override
  String get spaceFolderMonogramHint => 'En till tre bokstäver';

  @override
  String get spaceFolderRemoveIcon => 'Ta bort ikon';

  @override
  String get spaceFolderNoIconsMatch => 'Inga ikoner matchar';

  @override
  String get spaceFolderColor => 'Färg';

  @override
  String get spaceFolderColorNeutral => 'Standard';

  @override
  String get spaceFolderColorRed => 'Röd';

  @override
  String get spaceFolderColorOrange => 'Orange';

  @override
  String get spaceFolderColorAmber => 'Bärnsten';

  @override
  String get spaceFolderColorGreen => 'Grön';

  @override
  String get spaceFolderColorTeal => 'Blågrön';

  @override
  String get spaceFolderColorBlue => 'Blå';

  @override
  String get spaceFolderColorPurple => 'Lila';

  @override
  String get spaceFolderColorPink => 'Rosa';

  @override
  String get spaceFolderPinnedTooltip => 'Fäst';

  @override
  String get spaceFolderSharedTooltip => 'Delad';

  @override
  String spaceFolderShareTitle(String name) {
    return 'Dela ”$name”';
  }

  @override
  String get spaceFolderShareSubtitle =>
      'Privat tills du delar den. Personer du delar med kan öppna ytorna i mappen, så långt deras åtkomst till förråden tillåter.';

  @override
  String get spaceFolderShareWorkspaceDesc =>
      'Alla i denna arbetsyta ser denna mapp';

  @override
  String get spaceFolderShareAddPerson => 'Lägg till person';

  @override
  String get spaceFolderShareRole => 'Roll';

  @override
  String get sidebarMoveUp => 'Flytta upp';

  @override
  String get sidebarMoveDown => 'Flytta ned';

  @override
  String get spaceSortTooltip => 'Sortera ytor';

  @override
  String get spaceSortSection => 'Sortera efter';

  @override
  String get spaceSortLastUserMessage => 'Senaste användarmeddelande';

  @override
  String get spaceSortCreatedAt => 'Skapad vid';

  @override
  String get spaceSortManual => 'Manuell';

  @override
  String get spaceFolderDenied => 'Du kan inte ändra denna mapp.';

  @override
  String get spaceFolderLocked =>
      'Bara den som kan redigera denna mapp eller dela ytan kan flytta ut den.';

  @override
  String get spaceFolderNeedsShare =>
      'Om du flyttar denna yta ändras vem som kan läsa den. Bara den som kan dela ytan kan göra det.';

  @override
  String get spaceFolderActionFailed => 'Mappen kunde inte uppdateras.';

  @override
  String get ideSourceControl => 'Källkontroll';

  @override
  String get stagedChanges => 'Stagade ändringar';

  @override
  String get changes => 'Ändringar';

  @override
  String get stageFile => 'Staga';

  @override
  String get unstageFile => 'Avstaga';

  @override
  String get stageAll => 'Staga alla ändringar';

  @override
  String get unstageAll => 'Avstaga alla';

  @override
  String get stageChangesToCommit => 'Staga ändringar för commit';

  @override
  String get syncToPrHead => 'Hämta senaste PR-commits';

  @override
  String get syncedToPrHead => 'Synkad till de senaste PR-commits';

  @override
  String get syncPrHeadDirty =>
      'Committa eller kasta dina ändringar innan du synkar';

  @override
  String get syncPrHeadFailed => 'Kunde inte synka till PR-huvudet';

  @override
  String get spaceLabel => 'Yta';

  @override
  String get keybindingNewSpace => 'Ny yta';

  @override
  String get jumpToLatest => 'Hoppa till senaste';

  @override
  String get streaming => 'Strömmar';

  @override
  String get newMessages => 'Nya';

  @override
  String get copyLink => 'Kopiera länk';

  @override
  String get linkCopied => 'Länk kopierad';

  @override
  String get agentResponding => 'Agenten svarar';

  @override
  String get agentFinished => 'Agenten är klar';

  @override
  String get providerSignOut => 'Logga ut';

  @override
  String get providerWaitingForDeviceCode =>
      'Väntar på att du ska bekräfta koden i webbläsaren…';

  @override
  String get providerDeviceCodeHint =>
      'Kontrollera att den här koden stämmer med den som visas i webbläsaren, och godkänn sedan.';

  @override
  String get providerPlanUsageLoading => 'Kontrollerar plananvändning…';

  @override
  String get providerPlanUsageUnavailable =>
      'Den här planen rapporterade ingen användning.';

  @override
  String providerRemoveKeyConfirmTitle(String provider) {
    return 'Ta bort $provider-API-nyckeln?';
  }

  @override
  String providerRemoveKeyConfirmBody(String provider) {
    return 'Den lagrade nyckeln tas bort och kan inte visas igen. Agenter som använder $provider-modeller slutar fungera tills du klistrar in en ny.';
  }

  @override
  String providerRemoveConfirmTitle(String provider) {
    return 'Ta bort $provider?';
  }

  @override
  String providerRemoveConfirmBody(String provider) {
    return '$provider och dess lagrade nyckel tas bort. Agenter knutna till dess modeller slutar fungera.';
  }

  @override
  String get providerApiKeyHint => 'Klistra in en API-nyckel';

  @override
  String get providerApiKeyStoredHint =>
      'Klistra in en annan API-nyckel för att lägga till den';

  @override
  String get providerAddAnotherAccount => 'Lägg till ett annat konto';

  @override
  String get providerActiveBadge => 'Aktiv';

  @override
  String get providerSignInExpired => 'Inloggningen har gått ut';

  @override
  String get providerOauthAccountFallback => 'OAuth-konto';

  @override
  String get providerApiKeyFallback => 'API-nyckel';

  @override
  String get providerRemoveCredentialConfirmTitle =>
      'Ta bort de här inloggningsuppgifterna?';

  @override
  String get providerSignOutAccountConfirmTitle =>
      'Logga ut från det här kontot?';

  @override
  String providerCredentialRemoveConfirmBody(String provider) {
    return 'Agenter som använder $provider faller tillbaka till dess andra nycklar och konton. Utan några kvar slutar de tills du lägger till en.';
  }

  @override
  String get providerBaseUrlHint => 'Bas-URL (valfritt)';

  @override
  String get addProvider => 'Lägg till leverantör';

  @override
  String get noCustomProviders => 'Inga egna leverantörer ännu.';

  @override
  String get providerNameLabel => 'Namn';

  @override
  String get apiTypeLabel => 'API-typ';

  @override
  String get providerBaseUrlLabel => 'Bas-URL';

  @override
  String get providerApiKeyOptionalHint => 'API-nyckel (valfritt)';

  @override
  String get dialectOpenAiCompatible => 'OpenAI-kompatibel';

  @override
  String get dialectAnthropicCompatible => 'Anthropic-kompatibel';

  @override
  String get removeProviderTooltip => 'Ta bort leverantör';

  @override
  String get providerLogInWithBrowser => 'Logga in med webbläsare';

  @override
  String providerLoginDialogTitle(String provider) {
    return 'Logga in på $provider';
  }

  @override
  String providerLoginFailed(String error) {
    return 'Inloggningen misslyckades: $error';
  }

  @override
  String get providerWaitingForBrowser =>
      'Väntar på att du ska auktorisera i webbläsaren…';

  @override
  String get providerPasteCodeHint => 'Eller klistra in koden från webbläsaren';

  @override
  String get providerCompleteLogin => 'Slutför';

  @override
  String get providerConnectedApiKey => 'Ansluten via API-nyckel';

  @override
  String get providerConnectedOauth => 'Ansluten';

  @override
  String providerConnectedAccount(String account) {
    return 'Ansluten · $account';
  }

  @override
  String get providerLocalReady => 'Lokal · redo';

  @override
  String get providerNotConnected => 'Inte ansluten';

  @override
  String get preparingWorkspace => 'Förbereder arbetsyta…';

  @override
  String provisioningRunningTasks(String repo) {
    return 'Kör worktree-uppgifter för $repo…';
  }

  @override
  String provisioningCloningRepo(String repo) {
    return 'Klonar $repo…';
  }

  @override
  String provisioningCheckingOutPr(String repo) {
    return 'Checkar ut pull request i $repo…';
  }

  @override
  String provisioningSettingUpAgent(String agent) {
    return 'Ställer in agent $agent…';
  }

  @override
  String get workspacePrepFailed => 'Förberedelse av arbetsyta misslyckades';

  @override
  String get workspacePrepStopped => 'Förberedelse av arbetsyta stoppad';

  @override
  String get stopWorkspacePrep => 'Stoppa förberedelse';

  @override
  String get stopWorkspacePrepTooltip =>
      'Stoppa förberedelsen av den här arbetsytan';

  @override
  String get stopWorkspacePrepConfirm =>
      'Stoppa förberedelsen av den här arbetsytan? Kloningen som pågår kastas – du kan starta den igen härifrån.';

  @override
  String messageWillSendWhenReady(int count) {
    return '$count meddelande(n) skickas när det är redo';
  }

  @override
  String get membersNav => 'Medlemmar';

  @override
  String get membersSettingsDescription =>
      'Personer med åtkomst till den här arbetsytan: lista, inbjudningar och granskningskedja';

  @override
  String get memberRosterLabel => 'Medlemslista';

  @override
  String get memberRepoAccessAction => 'Arkivåtkomst';

  @override
  String memberRepoAccessTitle(String name) {
    return 'Arkivåtkomst för $name';
  }

  @override
  String get roleOwner => 'Ägare';

  @override
  String get roleAdmin => 'Admin';

  @override
  String get roleMember => 'Medlem';

  @override
  String get roleViewer => 'Visare';

  @override
  String get roleGuest => 'Gäst';

  @override
  String get removeMemberTitle => 'Ta bort medlem';

  @override
  String removeMemberConfirm(String name) {
    return 'Ta bort $name från den här arbetsytan? De förlorar åtkomsten omedelbart.';
  }

  @override
  String removeMemberDocumentsNotice(int count, String name) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$name är enda ägare till $count dokument. Välj vem som tar över dem.',
      one:
          '$name är enda ägare till $count dokument. Välj vem som tar över det.',
    );
    return '$_temp0';
  }

  @override
  String get removeMemberNewOwnerLabel => 'Ny ägare';

  @override
  String get removeMemberCheckFailed =>
      'Det gick inte att kontrollera vad medlemmen äger.';

  @override
  String get transferOwnershipAction => 'Överför ägarskap';

  @override
  String get transferOwnershipTitle => 'Överför ägarskap';

  @override
  String transferOwnershipConfirm(String name) {
    return 'Gör $name till ägare av den här arbetsytan? Du blir admin. Bara en ägare kan ta bort arbetsytan eller ändra en annan admins roll.';
  }

  @override
  String get transferOwnershipCta => 'Överför';

  @override
  String get auditTrailLabel => 'Auktoriseringsgranskningskedja';

  @override
  String get auditTrailDescription =>
      'Varje tillåtelse och avslag, hashkedjad så att en ändrad eller borttagen post går att upptäcka.';

  @override
  String get auditVerifyChain => 'Verifiera kedja';

  @override
  String auditChainIntact(int count) {
    return 'Kedjan är intakt – $count poster verifierade';
  }

  @override
  String auditChainBroken(int seq, String reason) {
    return 'Kedjan bruten vid post $seq: $reason';
  }

  @override
  String get auditEmpty => 'Inga beslut registrerade ännu.';

  @override
  String get auditDenied => 'Nekad';

  @override
  String get auditAllowed => 'Tillåten';

  @override
  String auditOnBehalfOf(String user) {
    return 'för $user';
  }

  @override
  String get policyTemplatesLabel => 'Policymallar';

  @override
  String get policyTemplatesDescription =>
      'Tillämpa en startställning, eller flytta en mellan arbetsytor.';

  @override
  String get policyTemplateStrict => 'Strikt';

  @override
  String get policyTemplateBalanced => 'Balanserad';

  @override
  String get policyTemplatePermissive => 'Tillåtande';

  @override
  String get policyTemplateApply => 'Tillämpa';

  @override
  String policyTemplateApplied(int count) {
    return 'Tillämpade $count regler';
  }

  @override
  String get policyExport => 'Kopiera policy';

  @override
  String get policyExported => 'Policy kopierad till urklipp';

  @override
  String get policyImport => 'Klistra in policy';

  @override
  String policyImported(int count) {
    return 'Importerade $count regler';
  }

  @override
  String get approveAndRemember => 'Godkänn i 8 timmar';

  @override
  String get approveAndRememberTooltip =>
      'Godkänner den här åtgärden och slutar fråga om liknande i den här ytan i 8 timmar. Den går ut av sig själv.';

  @override
  String get unknownUserLabel => 'Okänd användare';

  @override
  String get inviteMember => 'Bjud in medlem';

  @override
  String get inviteRepoAccessHeader => 'Arkivåtkomst';

  @override
  String get inviteRepoAccessExplainer =>
      'Bara arkiven du kryssar i delas med den inbjudna, på den nivå du väljer. Allt annat förblir dolt.';

  @override
  String get grantLevelRead => 'Läs';

  @override
  String get grantLevelReview => 'Granska';

  @override
  String get grantLevelWrite => 'Skriv';

  @override
  String get inviteExpiryLabel => 'Går ut om';

  @override
  String get expiryOneDay => '1 dag';

  @override
  String get expirySevenDays => '7 dagar';

  @override
  String get expiryThirtyDays => '30 dagar';

  @override
  String get createInviteAction => 'Skapa inbjudan';

  @override
  String get inviteOneTimeCodeLabel => 'Engångskod';

  @override
  String get inviteCodeShownOnce =>
      'Den här koden visas bara en gång – kopiera den nu.';

  @override
  String get inviteLinkLabel => 'Inbjudningslänk';

  @override
  String get inviteRedeemHint =>
      'Dela koden med den inbjudna; de löser in den mot din server-URL.';

  @override
  String get inviteScanQr => 'Eller skanna för att lösa in';

  @override
  String get inviteLoopbackWarningTitle => 'Inbjudan pekar på en lokal adress';

  @override
  String get inviteLoopbackWarningBody =>
      'Medarbetare på andra maskiner kan inte nå den här servern. Starta en tunnel (Inställningar → Integrationer → Dela den här servern) eller bind till ditt nätverk så att användare utanför värden kan ansluta.';

  @override
  String get inviteStatusOpen => 'Öppen';

  @override
  String get inviteStatusUsed => 'Använd';

  @override
  String get inviteStatusRevoked => 'Återkallad';

  @override
  String get inviteStatusExpired => 'Utgången';

  @override
  String inviteCreatedTime(String time) {
    return 'Skapad $time';
  }

  @override
  String inviteExpiresOn(String date) {
    return 'går ut $date';
  }

  @override
  String get noActivityYet => 'Ingen aktivitet ännu';

  @override
  String get couldNotLoadMembers => 'Kunde inte läsa in medlemmar';

  @override
  String get couldNotLoadInvites => 'Kunde inte läsa in inbjudningar';

  @override
  String get couldNotLoadActivity => 'Kunde inte läsa in aktivitet';

  @override
  String get yourDevices => 'Dina enheter';

  @override
  String get yourDevicesDescription =>
      'Klienter parkopplade till ditt konto på den här servern.';

  @override
  String get noOwnDevices => 'Inga enheter är parkopplade till ditt konto ännu';

  @override
  String get renameDeviceTitle => 'Byt namn på enhet';

  @override
  String get revokeDeviceTitle => 'Återkalla enhet';

  @override
  String revokeDeviceConfirm(String label) {
    return 'Återkalla $label? Den kopplas från omedelbart och kan inte längre nå den här servern.';
  }

  @override
  String devicePairedTime(String time) {
    return 'Parkopplad $time';
  }

  @override
  String deviceLastSeenTime(String time) {
    return 'Sågs senast $time';
  }

  @override
  String get deviceNeverSeen => 'Aldrig ansluten';

  @override
  String get deviceAwaitingApproval => 'Väntar på godkännande';

  @override
  String get profileSectionLabel => 'Profil';

  @override
  String get displayNameLabel => 'Visningsnamn';

  @override
  String get emailLabel => 'E-post';

  @override
  String get gitAuthorNameLabel => 'Git-författarnamn';

  @override
  String get gitAuthorEmailLabel => 'E-post för git-författare';

  @override
  String get profileSaved => 'Profilen sparades';

  @override
  String get presenceOnline => 'Online';

  @override
  String get presenceIdle => 'Overksam';

  @override
  String get presenceTyping => 'Skriver…';

  @override
  String presenceNameStatus(String name, String status) {
    return '$name — $status';
  }

  @override
  String get presenceRailLabel => 'Vem är online';

  @override
  String presencePlusCount(int count) {
    return '+$count';
  }

  @override
  String get dndTooltipOn => 'Slå på stör ej';

  @override
  String get dndTooltipOff => 'Slå av stör ej';

  @override
  String get startPresenting => 'Börja presentera';

  @override
  String get stopPresenting => 'Sluta presentera';

  @override
  String spotlightPresentingBanner(String name) {
    return '$name presenterar';
  }

  @override
  String get spotlightLeave => 'Lämna';

  @override
  String typingIndicator(String name) {
    return '$name skriver…';
  }

  @override
  String get ideTabNotes => 'Anteckningar';

  @override
  String get ideSidebarAllViews => 'Alla vyer';

  @override
  String ideSidebarAllViewsHidden(int count) {
    return 'Alla vyer ($count dolda)';
  }

  @override
  String get ideSidebarPinView => 'Fäst i sidofältet';

  @override
  String get ideSidebarUnpinView => 'Lossa från sidofältet';

  @override
  String get notesEmptyHint =>
      'Lägg till en anteckning för den som tar upp det här samtalet…';

  @override
  String get notesEditTooltip => 'Redigera anteckning';

  @override
  String notesUpdatedBy(String name, String time) {
    return 'Uppdaterad av $name · $time';
  }

  @override
  String notesEditingHint(String name) {
    return '$name redigerar';
  }

  @override
  String get notesSaveFailed => 'Kunde inte spara anteckningen';

  @override
  String get reactionAddTooltip => 'Lägg till reaktion';

  @override
  String reactionToggleTooltip(String emoji) {
    return 'Reagera med $emoji';
  }

  @override
  String get reactionThumbsUp => 'Tumme upp';

  @override
  String get reactionThumbsDown => 'Tumme ner';

  @override
  String get reactionLaugh => 'Skratt';

  @override
  String get reactionHooray => 'Hurra';

  @override
  String get reactionConfused => 'Förvirrad';

  @override
  String get reactionHeart => 'Hjärta';

  @override
  String get reactionRocket => 'Raket';

  @override
  String get reactionEyes => 'Ögon';

  @override
  String get commentReact => 'Reagera';

  @override
  String get commentResolveThread => 'Lös tråden';

  @override
  String get commentReopenThread => 'Öppna tråden igen';

  @override
  String get commentCopyLink => 'Kopiera länk till kommentaren';

  @override
  String get commentCopyMarkdown => 'Kopiera som Markdown';

  @override
  String get commentCopyThreadMarkdown => 'Kopiera tråden som Markdown';

  @override
  String get commentCopyPrompt => 'Kopiera som prompt';

  @override
  String get commentCopyThreadPrompt => 'Kopiera tråden som prompt';

  @override
  String get commentSendToAgent => 'Skicka till agent';

  @override
  String get commentDelete => 'Ta bort kommentar';

  @override
  String get commentEdit => 'Redigera kommentar';

  @override
  String get commentActions => 'Kommentaråtgärder';

  @override
  String get commentDeleteTitle => 'Ta bort den här kommentaren?';

  @override
  String get commentDeleteBody => 'Den tas bort från pull requesten.';

  @override
  String get commentSentToAgent => 'Skickad till agenten';

  @override
  String get commentSendFailed =>
      'Kunde inte skicka den här kommentaren till en agent';

  @override
  String get commentDeleteFailed => 'Kunde inte ta bort den här kommentaren';

  @override
  String get autonomyDialLabel => 'Autonomi';

  @override
  String get autonomyProposeOnly => 'Bara föreslå';

  @override
  String get autonomyActWithApproval => 'Agera med godkännande';

  @override
  String get autonomyActFreely => 'Agera fritt';

  @override
  String get autonomyDefaultOption => 'Standard';

  @override
  String get checkerLabel => 'Kontrollant';

  @override
  String get checkerNone => 'Ingen';

  @override
  String get checkerCaption =>
      'Kontrollanten granskar andra agenters slutförda körningar.';

  @override
  String get takeoverTooltip => 'Ta över worktree';

  @override
  String get takeoverBannerSelf =>
      'Du har tagit över det här samtalets worktree';

  @override
  String takeoverBannerOther(String name) {
    return '$name har tagit över det här samtalets worktree';
  }

  @override
  String get handBackButton => 'Lämna tillbaka';

  @override
  String get handBackDialogTitle => 'Lämna tillbaka worktree';

  @override
  String get handBackDialogNoteHint => 'Valfri anteckning till agenten…';

  @override
  String takeoverFailed(String message) {
    return 'Kunde inte ta över: $message';
  }

  @override
  String handBackFailed(String message) {
    return 'Kunde inte lämna tillbaka: $message';
  }

  @override
  String get planReject => 'Avvisa';

  @override
  String get recentLabel => 'Senaste';

  @override
  String get cheatSheetTitle => 'Tangentbordsgenvägar';

  @override
  String get cheatSheetGlobal => 'Globalt';

  @override
  String get cheatSheetThisScreen => 'Den här skärmen';

  @override
  String get cheatSheetReservedInBrowser => 'Reserverat i webbläsaren';

  @override
  String get keybindingCheatSheet => 'Tangentbordsgenvägar';

  @override
  String get keybindingUndo => 'Ångra';

  @override
  String get keybindingRedo => 'Gör om';

  @override
  String get undone => 'Ångrad';

  @override
  String get redone => 'Gjordes om';

  @override
  String get undoFailed => 'Kunde inte ångra';

  @override
  String get undoLabelTicketEdit => 'ärenderedigering';

  @override
  String get undoLabelMessageEdit => 'meddelanderedigering';

  @override
  String get undoLabelTodoStatus => 'att-göra-status';

  @override
  String get inboxTitle => 'Inkorg';

  @override
  String get inboxReview => 'Granska';

  @override
  String get inboxOpen => 'Öppna';

  @override
  String get inboxAllCaughtUp => 'Du är ikapp';

  @override
  String get inboxGitHubDownTitle => 'GitHub kan vara nere';

  @override
  String inboxGitHubDownBody(String status) {
    return 'GitHub rapporterar $status, så pull requests kan saknas i den här listan i stället för att faktiskt vara klara.';
  }

  @override
  String get inboxGitHubIdentityTitle =>
      'Kunde inte bekräfta ditt GitHub-konto';

  @override
  String get inboxGitHubIdentityBody =>
      'Inkorgen sorteras efter vem du är på GitHub. Tills det laddas förblir den tom, även när pull requests väntar på dig.';

  @override
  String get inboxSeverityBlocking => 'Blockerad';

  @override
  String get inboxSeverityWaiting => 'Väntar';

  @override
  String get inboxSeverityInfo => 'Info';

  @override
  String get inboxSyncFailed => 'Synken misslyckades';

  @override
  String get inboxNeedsYourAttention => 'Behöver din uppmärksamhet';

  @override
  String get inboxSectionNeedsYourReview => 'Behöver din granskning';

  @override
  String get inboxSectionReturnedToYou => 'Åter till dig';

  @override
  String get inboxSectionApproved => 'Godkända';

  @override
  String get inboxSectionDrafts => 'Utkast';

  @override
  String get inboxSectionWaitingForReviewers => 'Väntar på granskare';

  @override
  String get inboxSectionMergingAndMerged =>
      'Sammanslås och nyligen sammanslagna';

  @override
  String get inboxSectionWaitingForAuthor => 'Väntar på författare';

  @override
  String get inboxColumnTitle => 'Titel';

  @override
  String get inboxColumnChanges => 'Ändringar';

  @override
  String get inboxColumnUpdated => 'Uppdaterad';

  @override
  String get inboxReviewApproved => 'Godkänd';

  @override
  String get inboxReviewChangesRequested => 'Ändringar begärda';

  @override
  String get inboxHeroSubtitle =>
      'Varje pull request som rör dig, sorterad efter vad som händer härnäst.';

  @override
  String inboxHeroNeedsReview(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pull requests behöver din granskning',
      one: '1 pull request behöver din granskning',
    );
    return '$_temp0';
  }

  @override
  String inboxHeroReturnedToYou(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tillbaka till dig',
      one: '1 tillbaka till dig',
    );
    return '$_temp0';
  }

  @override
  String get optimisticChangeReverted =>
      'Den ändringen sparades inte och ångrades';

  @override
  String get offlinePendingLabel => 'väntar';

  @override
  String get offlineSyncingLabel => 'synkar';

  @override
  String get copyLinkLabel => 'Kopiera länk till den här sidan';

  @override
  String get agentsSectionLabel => 'Agenter';

  @override
  String get fleetWorkersTitle => 'Workers';

  @override
  String get fleetWorkersSubtitle => 'Maskiner som kan köra jobb';

  @override
  String get fleetJobsTitle => 'Jobb';

  @override
  String get fleetJobsSubtitle => 'Arbete fördelat över flottan';

  @override
  String get fleetNoWorkers =>
      'Inga workers ännu – en andra maskin som kör `cc_worker --server <url>` ansluter till flottan.';

  @override
  String get fleetNoJobs => 'Inga jobb.';

  @override
  String get fleetError => 'Kunde inte läsa in flottan';

  @override
  String fleetCores(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kärnor',
      one: '1 kärna',
    );
    return '$_temp0';
  }

  @override
  String fleetHeartbeat(String time) {
    return 'Heartbeat $time';
  }

  @override
  String get fleetNoHeartbeat => 'Ingen heartbeat ännu';

  @override
  String fleetLastErrorLabel(String error) {
    return 'Senaste fel: $error';
  }

  @override
  String get fleetDrain => 'Töm';

  @override
  String get fleetResume => 'Återuppta';

  @override
  String get fleetRevoke => 'Återkalla';

  @override
  String get fleetRemove => 'Ta bort';

  @override
  String get fleetRevokeTitle => 'Återkalla worker?';

  @override
  String fleetRevokeBody(String name) {
    return 'Återkalla $name? Dess session avslutas och aktiva jobb omfördelas.';
  }

  @override
  String get fleetRemoveTitle => 'Ta bort worker?';

  @override
  String fleetRemoveBody(String name) {
    return 'Ta bort $name från flottan? Det tar bort dess post.';
  }

  @override
  String get fleetActionFailed => 'Åtgärden misslyckades';

  @override
  String get fleetJobUnassigned => 'Ej tilldelad';

  @override
  String fleetJobAttempts(int attempts, int max) {
    return '$attempts/$max försök';
  }

  @override
  String get fleetPlacementReasons => 'Placeringsbeslut';

  @override
  String get fleetNoPlacements => 'Inga placeringsbeslut ännu.';

  @override
  String get fleetStatusOnline => 'Online';

  @override
  String get fleetStatusDraining => 'Töms';

  @override
  String get fleetStatusOffline => 'Offline';

  @override
  String get fleetStatusIncompatible => 'Inkompatibel';

  @override
  String get fleetStatusRevoked => 'Återkallad';

  @override
  String get fleetJobStatusQueued => 'I kö';

  @override
  String get fleetJobStatusRunning => 'Körs';

  @override
  String get fleetJobStatusSucceeded => 'Lyckades';

  @override
  String get fleetJobStatusFailed => 'Misslyckades';

  @override
  String get fleetJobStatusCancelled => 'Avbruten';

  @override
  String get evalsNoSuites => 'Inga eval-sviter ännu.';

  @override
  String get evalsError => 'Kunde inte läsa in evals';

  @override
  String get evalsStarterBadge => 'Start';

  @override
  String evalsDefaultBatch(int count) {
    return 'Standardbatch på $count';
  }

  @override
  String get evalsRecentRuns => 'Senaste körningar';

  @override
  String get evalsNoRuns => 'Inga körningar ännu.';

  @override
  String get evalsPassRate => 'Godkännandefrekvens';

  @override
  String evalsBatchTimes(int count) {
    return '× $count';
  }

  @override
  String evalsTriggeredBy(String who) {
    return 'av $who';
  }

  @override
  String evalsRunFinished(String rate) {
    return 'Eval klar – $rate godkända';
  }

  @override
  String get evalsRunFailed => 'Kunde inte köra sviten';

  @override
  String get evalsRun => 'Kör';

  @override
  String get evalsStatusQueued => 'I kö';

  @override
  String get evalsStatusRunning => 'Körs';

  @override
  String get evalsStatusPassed => 'Godkänd';

  @override
  String get evalsStatusFailed => 'Misslyckades';

  @override
  String get bannerCalendarReconnect => 'Återanslut';

  @override
  String get bannerView => 'Visa';

  @override
  String get soundscapeTitle => 'Ljudlandskap';

  @override
  String get soundscapePlay => 'Spela';

  @override
  String get soundscapePause => 'Pausa';

  @override
  String get soundscapeMoodLabel => 'Stämning';

  @override
  String get soundscapeMoodFocus => 'Fokus';

  @override
  String get soundscapeMoodRelax => 'Avslappning';

  @override
  String get soundscapeMoodSleep => 'Sömn';

  @override
  String get soundscapeMoodRise => 'Uppgång';

  @override
  String get soundscapeVolumeLabel => 'Volym';

  @override
  String get soundscapeTuneLabel => 'Ton';

  @override
  String get soundscapeTuneMellow => 'Mjuk';

  @override
  String get soundscapeTuneBright => 'Ljus';

  @override
  String get soundscapeTuneEnergetic => 'Energisk';

  @override
  String get soundscapeTuneSpacy => 'Rymlig';

  @override
  String get soundscapeTuneResetHint => 'Dubbeltryck för att återställa';

  @override
  String get soundscapeSceneLabel => 'Spelas nu';

  @override
  String get soundscapeSceneLoading => 'Stämmer in stämningen…';

  @override
  String soundscapeTemperature(int degrees) {
    return '$degrees°C';
  }

  @override
  String get soundscapeLocationLabel => 'Plats';

  @override
  String get soundscapeLocationDetecting => 'Upptäcker plats…';

  @override
  String get soundscapeLocationAutoNote =>
      'Platsen kommer från den här enheten.';

  @override
  String get soundscapeRefreshWeather => 'Uppdatera väder';

  @override
  String get soundscapeAutoStartLabel => 'Starta med fokusläge';

  @override
  String get soundscapeAutoStartDescription =>
      'Spela ett ljudlandskap automatiskt när du startar en fokussession.';

  @override
  String get soundscapeReturnToApp => 'Tillbaka till appen';

  @override
  String get soundscapePopOut => 'Poppa ut spelaren';

  @override
  String get discussion => 'Diskussion';

  @override
  String get chat => 'Chatt';

  @override
  String get saving => 'Sparar…';

  @override
  String get saved => 'Sparad';

  @override
  String get saveFailed => 'Kunde inte spara';

  @override
  String get commitAndPush => 'Committa och pusha';

  @override
  String get commit => 'Commit';

  @override
  String get commitAmend => 'Commit (amend)';

  @override
  String get commitAndSync => 'Committa och synka';

  @override
  String get scmSyncChanges => 'Synka ändringar';

  @override
  String get scmPublishBranch => 'Publicera gren';

  @override
  String get scmSyncFailed => 'Synkroniseringen misslyckades';

  @override
  String get scmSyncDirty =>
      'Committa eller förkasta ändringar innan du synkar';

  @override
  String get scmSynced => 'Synkad';

  @override
  String get scmPushRefused => 'Push nekades';

  @override
  String get scmPulledPushRefused => 'Hämtat, men push nekades';

  @override
  String get scmPushRefusedHint =>
      'Fjärren eller en hook avvisade uppdateringen';

  @override
  String get scmSelectBranch => 'Välj en gren att checka ut';

  @override
  String get scmCreateBranch => 'Skapa ny gren…';

  @override
  String get scmCreateBranchFrom => 'Skapa ny gren från…';

  @override
  String get scmCheckoutDetached => 'Checka ut fristående…';

  @override
  String get scmBranchName => 'Grennamn';

  @override
  String get scmCreateBranchTitle => 'Skapa gren';

  @override
  String scmFromRef(String ref) {
    return 'Från ⁨$ref⁩';
  }

  @override
  String get scmCheckoutFailed => 'Det gick inte att byta gren';

  @override
  String get scmCheckoutDirty =>
      'Checka in eller förkasta ändringar innan du byter gren';

  @override
  String scmSwitchedToBranch(String branch) {
    return 'Bytt till ⁨$branch⁩';
  }

  @override
  String scmDetachedAt(String ref) {
    return 'Fristående vid ⁨$ref⁩';
  }

  @override
  String get scmDetachedHead => 'Fristående HEAD';

  @override
  String get scmNoBranches => 'Inga matchande grenar';

  @override
  String get scmBranches => 'Grenar';

  @override
  String get scmRemoteBranches => 'Fjärrgrenar';

  @override
  String get scmTags => 'Taggar';

  @override
  String get scmPickStartPoint => 'Välj en startpunkt';

  @override
  String get scmSwitchBranch => 'Byt gren';

  @override
  String get scmPullConflictTitle => 'Hämtningen skulle skapa en konflikt';

  @override
  String scmPullConflictBody(int count, String branch) {
    return 'Att hämta $count incheckningar till ⁨$branch⁩ skulle krocka med arbetet i den här kopian.';
  }

  @override
  String get scmAskAi => 'Fråga AI';

  @override
  String scmResolveConflictPrompt(String branch, String repo, int count) {
    return 'Hämta ⁨$branch⁩ i ⁨$repo⁩. Den ligger $count incheckningar efter upstream och hämtningen krockar med det lokala arbetet. Lös konflikterna och slutför hämtningen.';
  }

  @override
  String commitMessageOnBranch(String shortcut, String branch) {
    return 'Meddelande ($shortcut för att committa på ”$branch”)';
  }

  @override
  String get committed => 'Committad';

  @override
  String get commitAmended => 'Commit amendad';

  @override
  String get commitFailed => 'Commit misslyckades';

  @override
  String get moreCommitActions => 'Fler commit-åtgärder';

  @override
  String get sourceControl => 'Källkontroll';

  @override
  String get openInEditor => 'Öppna i redigeraren';

  @override
  String get regexTesterTitle => 'Testa reguljärt uttryck';

  @override
  String get regexTesterHint => 'Skriv ett exempel';

  @override
  String get regexMatch => 'Träff';

  @override
  String get regexNoMatch => 'Ingen träff';

  @override
  String get regexInvalidPattern => 'Ogiltigt mönster';

  @override
  String get symbolLookupNone =>
      'Ingen definition i indexet eller den här pull requesten';

  @override
  String get symbolLookupInDiff => 'Hittades i den här pull requesten';

  @override
  String get symbolLookupFromBase =>
      'Från baskommando — den här PR:ns worktree är inte indexerad ännu';

  @override
  String get symbolImplementations => 'Implementationer';

  @override
  String symbolCallersCount(int count) {
    return '$count anropare';
  }

  @override
  String get commitMessageHint => 'Commit-meddelande';

  @override
  String get pushedToPr => 'Pushad till PR:en';

  @override
  String get pushFailed => 'Push misslyckades';

  @override
  String get reviewFindings => 'Fynd';

  @override
  String get treeLabel => 'Träd';

  @override
  String get diffViewSettings => 'Inställningar för diffvy';

  @override
  String get splitViewLabel => 'Delad';

  @override
  String get unifiedViewLabel => 'Enhetlig';

  @override
  String get wrapLines => 'Bryt rader';

  @override
  String get shiftClickSelectRange => 'Shift-klick för att välja ett intervall';

  @override
  String diffFilesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count filer',
      one: '1 fil',
    );
    return '$_temp0';
  }

  @override
  String prComplexityLoc(String loc) {
    return '$loc LOC';
  }

  @override
  String prComplexityTooltipSmall(String files, int minutes) {
    return 'Liten PR – $files, ~$minutes min att granska';
  }

  @override
  String prComplexityTooltipMedium(String files, int minutes) {
    return 'Medelstor PR – $files, avsätt ~$minutes min att granska';
  }

  @override
  String prComplexityTooltipLarge(String files) {
    return 'Stor PR – $files, överväg att dela innan granskning';
  }

  @override
  String get searchInFiles => 'Sök i filer';

  @override
  String get showFileList => 'Visa fillista';

  @override
  String get searchInFilesHintField => 'Sök i filer…';

  @override
  String get searchInFilesHint => 'Sök i pull requestens filer';

  @override
  String get searchInWholeRepo => 'Sök i hela arkivet';

  @override
  String get searchInThisPullRequest => 'Sök i den här pull requesten';

  @override
  String get searchNoResults => 'Inga resultat';

  @override
  String searchResultsCount(int count, int files) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count resultat',
      one: '1 resultat',
    );
    String _temp1 = intl.Intl.pluralLogic(
      files,
      locale: localeName,
      other: '$files filer',
      one: '1 fil',
    );
    return '$_temp0 i $_temp1';
  }

  @override
  String get discardChangesTitle => 'Kasta ändringar?';

  @override
  String discardChangesMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count filer',
      one: '1 fil',
    );
    return 'Kasta $_temp0 till HEAD? Det går inte att ångra.';
  }

  @override
  String get discardAll => 'Kasta alla';

  @override
  String get discardFailed => 'Kunde inte kasta ändringar';

  @override
  String discardedFiles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count filer',
      one: '1 fil',
    );
    return 'Kastade $_temp0';
  }

  @override
  String discardedWithSkipped(int reverted, int skipped) {
    String _temp0 = intl.Intl.pluralLogic(
      reverted,
      locale: localeName,
      other: '$reverted filer',
      one: '1 fil',
    );
    return 'Kastade $_temp0; $skipped hoppades över (ospårade)';
  }

  @override
  String get prWorktreeUnavailable => 'Arbetsytan är inte redo';

  @override
  String get prWorktreeUnavailableHint =>
      'Förberedelsen av pull requestens filer misslyckades. Öppna pull requesten igen för att försöka.';

  @override
  String get timestampRelativeLabel => 'Relativ';

  @override
  String get timestampRawLabel => 'Tidsstämpel';

  @override
  String get previewDeployment => 'Förhandsgranska driftsättning';

  @override
  String previewDeploymentTab(String site) {
    return 'Förhandsgranska: $site';
  }

  @override
  String get askForReview => 'Be om granskning…';

  @override
  String get closePrsConfirmTitle => 'Stäng pull requests?';

  @override
  String closePrsConfirmBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Stänga $count pull requests?',
      one: 'Stänga 1 pull request?',
    );
    return '$_temp0';
  }

  @override
  String closedCountPrs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Stängde $count pull requests',
      one: 'Stängde 1 pull request',
    );
    return '$_temp0';
  }

  @override
  String assignedCountPrs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tilldelade $count pull requests',
      one: 'Tilldelade 1 pull request',
    );
    return '$_temp0';
  }

  @override
  String requestedReviewCountPrs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Begärde granskning på $count pull requests',
      one: 'Begärde granskning på 1 pull request',
    );
    return '$_temp0';
  }

  @override
  String bulkActionPartialFailure(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count åtgärder misslyckades',
      one: '1 åtgärd misslyckades',
    );
    return '$_temp0';
  }

  @override
  String get diagram => 'Diagram';

  @override
  String get diagramViewSource => 'Visa källa';

  @override
  String get diagramHideSource => 'Dölj källa';

  @override
  String diagramPreviewUnavailable(String reason) {
    return 'Diagramförhandsgranskning otillgänglig ($reason)';
  }

  @override
  String get planUnavailable => 'Plan otillgänglig';

  @override
  String planStepCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count steg',
      one: '1 steg',
    );
    return '$_temp0';
  }

  @override
  String get planApproveAndRun => 'Godkänn och kör';

  @override
  String get planStatusProposed => 'Plan';

  @override
  String get planStatusApproved => 'Plan godkänd';

  @override
  String get planStatusRejected => 'Plan avvisad';

  @override
  String get planStatusSuperseded => 'Plan ersatt';

  @override
  String planRevisionLabel(int revision) {
    return 'Revision $revision';
  }

  @override
  String get planOpen => 'Öppna plan';

  @override
  String get planTabTitle => 'Plan';

  @override
  String get planRefineTitle => 'Förfina planen';

  @override
  String get planRefineHint => 'Vad ska ändras?';

  @override
  String get planRejectTitle => 'Avvisa planen';

  @override
  String get planRejectReasonHint => 'Varför? (valfritt)';

  @override
  String get planStepsHeading => 'Steg';

  @override
  String get planClarificationsHeading => 'Förtydliganden';

  @override
  String planDependsOn(String steps) {
    return 'Beror på $steps';
  }

  @override
  String get modeDegraded => 'Försämrad';

  @override
  String modeDegradedTooltip(String mode, String adapter) {
    return '$mode-läge på $adapter förlitar sig bara på sandlådan; agentens egna filverktyg fångas inte.';
  }

  @override
  String get artifactUnavailable => 'Artefakt otillgänglig';

  @override
  String artifactRevisionLabel(int count) {
    return '$count revisioner';
  }

  @override
  String get artifactShowMore => 'Visa mer';

  @override
  String get artifactShowLess => 'Visa mindre';

  @override
  String get artifactCopy => 'Kopiera';

  @override
  String get artifactCopied => 'Artefakt kopierad';

  @override
  String get artifactsTabLabel => 'Artefakter';

  @override
  String get ideTabMemory => 'Minne';

  @override
  String get spaceMemoryEmptyTitle => 'Den här ytan har inget minne ännu';

  @override
  String get spaceMemoryEmptyBody =>
      'Varje körning i den här ytan läser sitt minne innan den startar. Skriv ner beslut, konventioner och var saker finns, och bifoga ärendena och dokumenten som spelar roll.';

  @override
  String get spaceMemoryEmptyReadOnly =>
      'Varje körning i den här ytan läser sitt minne innan den startar. Ingen har skrivit det ännu.';

  @override
  String get spaceMemoryWrite => 'Skriv minne';

  @override
  String get spaceMemoryEdit => 'Redigera';

  @override
  String get spaceMemoryEditorHint =>
      'Beslut, konventioner, var saker finns, öppna frågor…';

  @override
  String spaceMemoryUpdatedBy(String name, String time) {
    return 'Uppdaterad av $name $time';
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
      other: '$countString av $limitString tecken',
      one: '$countString av 1 tecken',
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
          '$overString tecken över gränsen. Håll minnet kort och bifoga ett dokument för längre material.',
      one:
          '1 tecken över gränsen. Håll minnet kort och bifoga ett dokument för längre material.',
    );
    return '$_temp0';
  }

  @override
  String get spaceMemoryReadOnly =>
      'Du kan läsa det här minnet men inte ändra det.';

  @override
  String get spaceMemoryConflictTitle => 'Minnet ändrades medan du redigerade';

  @override
  String get spaceMemoryConflictBody =>
      'Jämför den sparade versionen med ditt utkast och läs sedan in den sparade versionen eller spara ditt utkast över den.';

  @override
  String get spaceMemoryConflictLatest => 'Sparad version';

  @override
  String get spaceMemoryConflictDraft => 'Ditt utkast';

  @override
  String get spaceMemoryConflictReload => 'Läs in sparad version';

  @override
  String get spaceMemoryConflictOverwrite => 'Spara mitt utkast över den';

  @override
  String get spaceMemoryAttachmentsTitle => 'Bifogat';

  @override
  String spaceMemoryAttachmentsCount(int count, int limit) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);
    final intl.NumberFormat limitNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String limitString = limitNumberFormat.format(limit);

    return '$countString av $limitString';
  }

  @override
  String get spaceMemoryAttachmentsEmpty =>
      'Bifoga ärendena och dokumenten som varje körning i den här ytan bör känna till.';

  @override
  String get spaceMemoryAttach => 'Bifoga';

  @override
  String spaceMemoryAttachmentsFull(int limit) {
    final intl.NumberFormat limitNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String limitString = limitNumberFormat.format(limit);

    String _temp0 = intl.Intl.pluralLogic(
      limit,
      locale: localeName,
      other:
          'Minnet får högst $limitString bilagor. Ta bort en för att bifoga en annan.',
      one: 'Minnet får högst 1 bilaga. Ta bort den för att bifoga en annan.',
    );
    return '$_temp0';
  }

  @override
  String get spaceMemoryAttachmentNotReadable => 'Inte läsbar för dig';

  @override
  String get spaceMemoryAttachmentMissing => 'Borttagen eller i papperskorgen';

  @override
  String get spaceMemoryKindTicket => 'Ärende';

  @override
  String get spaceMemoryKindDocument => 'Dokument';

  @override
  String spaceMemoryAttachmentLabel(String title, String state) {
    return '$title · $state';
  }

  @override
  String get spaceMemoryPickerTitle => 'Bifoga till ytans minne';

  @override
  String get spaceMemoryPickerSearch => 'Sök ärenden och dokument';

  @override
  String get spaceMemoryPickerTickets => 'Ärenden';

  @override
  String get spaceMemoryPickerDocuments => 'Dokument';

  @override
  String get spaceMemoryPickerNoMatches => 'Inget matchar';

  @override
  String get spaceMemoryPickerAttached => 'Bifogat';

  @override
  String get spaceMemoryRefusalConflict =>
      'Minnet ändrades sedan du öppnade det. Läs in den sparade versionen och försök igen.';

  @override
  String get spaceMemoryRefusalTooLong =>
      'Minnet är för långt. Håll det kort och bifoga ett dokument för längre material.';

  @override
  String get spaceMemoryRefusalAttachmentsFull =>
      'Minnet har redan så många bilagor som det kan hålla. Ta bort en först.';

  @override
  String get artifactsEmptyTitle => 'Inga artefakter ännu';

  @override
  String get artifactsEmptyBody =>
      'När en agent publicerar en tabell, ett diagram eller en figur här visas den i den här listan.';

  @override
  String get artifactRevisionPickerLabel => 'Revision';

  @override
  String get artifactRestoreRevision => 'Återställ den här revisionen';

  @override
  String get artifactOpenInTab => 'Öppna i flik';

  @override
  String get artifactTitleFallback => 'Artefakt';

  @override
  String get providerGenerationLabel => 'Genereringsstandard';

  @override
  String get providerGenerationHint =>
      'Lämna ett fält tomt för att använda endpointens egen standard. Modeller publicerar egna utdatatak och samplingrecept; att servera en vid andra värden kan försämra den.';

  @override
  String get providerMaxTokensLabel => 'Max utdata-tokens';

  @override
  String get addModel => 'Lägg till modell';

  @override
  String get modelListTitle => 'Modellista';

  @override
  String get railProvidersGroup => 'Leverantörer';

  @override
  String get railCustomProvidersGroup => 'Egna leverantörer';

  @override
  String get editModelSettings => 'Redigera modellinställningar';

  @override
  String get modelIdLabel => 'Modell-ID';

  @override
  String get modelIdImmutableHint =>
      'ID:t som endpointen serverar; fast när den är listad.';

  @override
  String get contextWindowLabel => 'Kontextfönster';

  @override
  String get inputTypesLabel => 'Indatatyper';

  @override
  String get outputTypesLabel => 'Utdatatyper';

  @override
  String get modalityText => 'Text';

  @override
  String get modalityImage => 'Bild';

  @override
  String get modalityAudio => 'Ljud';

  @override
  String get modalityVideo => 'Video';

  @override
  String get modalityPdf => 'PDF';

  @override
  String get modelOverrideReset => 'Återställ till automatisk';

  @override
  String get modelOverrideEdited => 'Redigerad';

  @override
  String get manualModelBadge => 'Tillagd för hand';

  @override
  String get modelIdRequired => 'Ange ett modell-ID.';

  @override
  String get modelTokensInvalid => 'Ange ett positivt heltal tokens.';

  @override
  String get removeModelAction => 'Ta bort modell';

  @override
  String removeModelConfirmTitle(String model) {
    return 'Ta bort $model?';
  }

  @override
  String get removeModelConfirmBody =>
      'Modellen lämnar listan och agenter knutna till den slutar fungera. Leverantören påverkas inte.';

  @override
  String get addModelProviderTitle => 'Lägg till modellleverantör';

  @override
  String get addModelProviderDescription =>
      'Konfigurera en egen API-endpoint och dess modeller.';

  @override
  String get modelListEmptyHint =>
      'Inga modeller konfigurerade. Lägg till en modell för att använda den i chatten.';

  @override
  String get addProviderModelsHint =>
      'Modeller hämtas live när endpointen svarar. Lägg till en för hand bara om den inte kan lista sina egna.';

  @override
  String get providerTemperatureLabel => 'Temperatur';

  @override
  String get providerTopPLabel => 'Top-p';

  @override
  String get providerTopKLabel => 'Top-k';

  @override
  String get providerGenerationSaved => 'Genereringsstandard sparad';

  @override
  String get providerGenerationInvalid =>
      'Kontrollera värdena: max utdata-tokens och top-k måste vara positiva, temperatur 0–2, top-p 0–1.';

  @override
  String get providerGenerationOverridden => 'Åsidosatt';

  @override
  String get branchNotPushed => 'inte pushad';

  @override
  String branchNotOnRemote(String branch) {
    return '“$branch” finns bara i det här samtalet';
  }

  @override
  String get branchNotOnRemoteHint =>
      'GitHub har aldrig sett den här grenen, så en pull request kan inte använda den ännu. Publicering pushar commits som redan finns i worktree – osparade ändringar lämnas orörda.';

  @override
  String get publishBranch => 'Publicera gren';

  @override
  String branchPublished(String branch) {
    return 'Publicerade “$branch” till origin';
  }

  @override
  String branchPublishedWithUncommitted(int count) {
    return 'Grenen publicerades. $count osparade ändring(ar) togs inte med.';
  }

  @override
  String get composePrLoadingBranches => 'Läser in grenar från GitHub…';

  @override
  String get composePrBranchesFailed =>
      'Kunde inte läsa in grenar från GitHub. Skriv ett grenamn, eller kontrollera GitHub-anslutningen.';

  @override
  String get composePrSubtitleFromSpace =>
      'Från det här samtalets gren – publicera den först om GitHub inte har sett den';

  @override
  String get obsTabInsights => 'Insikter';

  @override
  String get obsTabLive => 'Live';

  @override
  String get obsTabQuality => 'Kvalitet';

  @override
  String get obsTabUsage => 'Användning';

  @override
  String get obsUsageTotalTokens => 'Totalt tokens';

  @override
  String get obsUsagePeakTokens => 'Maxtokens';

  @override
  String get obsUsageLongestSession => 'Längsta session';

  @override
  String get obsUsageCurrentStreak => 'Aktuell svit';

  @override
  String get obsUsageLongestStreak => 'Längsta svit';

  @override
  String obsUsageDayCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dagar',
      one: '1 dag',
      zero: '0 dagar',
    );
    return '$_temp0';
  }

  @override
  String get obsUsageTokenActivity => 'Tokenaktivitet';

  @override
  String get obsUsageActivityModeLabel => 'Läge för tokenaktivitet';

  @override
  String get obsUsageModeDaily => 'Daglig';

  @override
  String get obsUsageModeWeekly => 'Veckovis';

  @override
  String get obsUsageModeCumulative => 'Kumulativ';

  @override
  String get obsUsageTimeRange => 'Tidsintervall';

  @override
  String get obsUsageTrendTitle => 'Daglig tokentrend';

  @override
  String get obsUsageModelUsage => 'Modellanvändning';

  @override
  String get obsUsageTokensLabel => 'tokens';

  @override
  String get obsUsageNoActivity => 'Ingen tokenanvändning registrerad ännu';

  @override
  String get obsUsageOtherModels => 'Övriga';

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
    return 'Tokenaktivitet från $start till $end. $activeDays aktiva dagar. Mest aktiv dag $peak tokens.';
  }

  @override
  String get obsScreenSubtitle =>
      'Live agentstyrning, kostnadsattribution, kvoter och kvalitetssignaler';

  @override
  String get obsRangeLast24h => 'Senaste 24 timmarna';

  @override
  String get obsRangeLast7d => 'Senaste 7 dagarna';

  @override
  String get obsRangeLast30d => 'Senaste 30 dagarna';

  @override
  String get obsRangeAll => 'All tid';

  @override
  String get obsAddFilter => 'Lägg till filter';

  @override
  String get obsFilterModel => 'Modell';

  @override
  String get obsFilterStatus => 'Status';

  @override
  String get obsFilterRole => 'Roll';

  @override
  String get obsKpiTotalRuns => 'Totalt körningar';

  @override
  String get obsKpiTotalCost => 'Total kostnad';

  @override
  String get obsKpiErrorRate => 'Felfrekvens';

  @override
  String get obsKpiCacheRate => 'Cachefrekvens';

  @override
  String get obsKpiTokensPerSec => 'Tokens / s';

  @override
  String get obsKpiAvgLatency => 'Snittlatens';

  @override
  String get obsKpiTtft => 'Tid till första token';

  @override
  String obsDeltaVsPrevious(String delta) {
    return '$delta mot föregående period';
  }

  @override
  String get obsChartActivity => 'Aktivitet';

  @override
  String get obsChartCost => 'Kostnad över tid';

  @override
  String get obsLegendRuns => 'Körningar';

  @override
  String get obsLegendErrors => 'Fel';

  @override
  String get obsAgentsTitle => 'Agenter';

  @override
  String get obsShowFewerConversations => 'Visa färre';

  @override
  String get obsConversationsTitle => 'Samtal';

  @override
  String obsShowAllConversations(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Visa alla $count samtal',
      one: 'Visa 1 samtal',
    );
    return '$_temp0';
  }

  @override
  String get obsColConversation => 'Samtal';

  @override
  String get obsFilterConversation => 'Samtal';

  @override
  String get obsRunsTitle => 'Körningar';

  @override
  String get obsNoRunsInRange => 'Inga körningar i det här intervallet';

  @override
  String get obsColTime => 'Tid';

  @override
  String get obsColAgent => 'Agent';

  @override
  String get obsColStatus => 'Status';

  @override
  String get obsColModel => 'Modell';

  @override
  String get obsColDuration => 'Varaktighet';

  @override
  String get obsColTokens => 'Tokens';

  @override
  String get obsColCost => 'Kostnad';

  @override
  String get obsColErrors => 'Fel';

  @override
  String get obsColRuns => 'Körningar';

  @override
  String get obsColAvgLatency => 'Snittlatens';

  @override
  String get obsColLastActive => 'Senast aktiv';

  @override
  String get obsStatusPending => 'Väntar';

  @override
  String get obsStatusRunning => 'Körs';

  @override
  String get obsStatusCompleted => 'Slutförd';

  @override
  String get obsStatusError => 'Fel';

  @override
  String get obsRosterEmpty => 'Inga agenter ännu';

  @override
  String get obsRosterEmptyDescription =>
      'Skicka ut en agent så syns den här live – status, aktuellt verktyg, tokens, kostnad.';

  @override
  String get obsKillAgent => 'Avsluta agent';

  @override
  String get obsRosterTokensLabel => 'tok';

  @override
  String get obsCostByRoleTitle => 'Kostnad per roll';

  @override
  String get obsCostByRoleSubtitle =>
      'Var den här arbetsytan spenderar, per agentroll';

  @override
  String get obsRoleMain => 'Huvud';

  @override
  String get obsRoleSubagents => 'Subagenter';

  @override
  String obsRoleSplitCaption(String main, String sub) {
    return 'Huvud: $main · subagenter: $sub';
  }

  @override
  String get obsTotal => 'Totalt';

  @override
  String get obsTokenModelTitle => 'Tokenmodell (5 axlar)';

  @override
  String get obsTokenModelSubtitle =>
      'Varje token den här arbetsytan har spenderat, per axel';

  @override
  String get obsAxisInput => 'Indata';

  @override
  String get obsAxisOutput => 'Utdata';

  @override
  String get obsAxisReasoning => 'Resonemang';

  @override
  String get obsAxisCacheRead => 'Cache-läsning';

  @override
  String get obsAxisCacheWrite => 'Cache-skrivning';

  @override
  String get obsTotalTokens => 'Totalt tokens';

  @override
  String get obsCacheDiscountNote =>
      'Cache-lästa tokens faktureras till rabatt, så de kostar mycket mindre än samma volym ny indata.';

  @override
  String get obsByModelTitle => 'Per modell';

  @override
  String get obsByModelSubtitle => 'Token- och kostnadsanvändning per modell';

  @override
  String get obsNoModelUsage => 'Ingen modellanvändning registrerad ännu.';

  @override
  String obsRunCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count körningar',
      one: '1 körning',
    );
    return '$_temp0';
  }

  @override
  String get obsPerRunTitle => 'Per körning';

  @override
  String get obsPerRunSubtitle => 'Typisk tokenkostnad för en enda körning';

  @override
  String get obsMedianRunTokens => 'Median tokens per körning';

  @override
  String get obsMedianRunTokensSub => 'Mittpunkt över alla körningar';

  @override
  String get obsRunsInWorkspace => 'I den här arbetsytan';

  @override
  String get obsCostShare => 'Kostnadsandel';

  @override
  String get obsQuotaConfiguredLimits => 'Konfigurerade gränser';

  @override
  String get obsQuotaConfiguredLimitsSubtitle =>
      'Användning mot taken du satt, sämsta status först.';

  @override
  String get obsQuotaAddLimit => 'Lägg till gräns';

  @override
  String get obsQuotaNoLimits =>
      'Inga kvotgränser konfigurerade ännu – lägg till en för att följa användning mot ett tak.';

  @override
  String obsQuotaRemoveSemantic(String title) {
    return 'Ta bort $title-gräns';
  }

  @override
  String obsQuotaResetDetail(String duration, String status) {
    return 'Återställs om $duration · $status';
  }

  @override
  String get obsQuotaUsageWindows => 'Användningsfönster';

  @override
  String get obsQuotaUsageWindowsSubtitle =>
      'Observerad användning över alla leverantörer, inget tak tillämpat.';

  @override
  String get obsQuotaNoUsage => 'Ingen användning registrerad ännu.';

  @override
  String get obsQuotaTokensUsed => 'Tokens använda';

  @override
  String get obsQuotaRequests => 'Förfrågningar';

  @override
  String get obsQuotaUnitTokens => 'tokens';

  @override
  String get obsQuotaUnitRequests => 'förfrågningar';

  @override
  String get obsQuotaUnitCost => 'kostnad';

  @override
  String get obsQuotaAddLimitTitle => 'Lägg till kvotgräns';

  @override
  String get obsQuotaProviderLabel => 'Leverantör';

  @override
  String get obsQuotaWindowLabel => 'Fönster';

  @override
  String get obsQuotaUnitLabel => 'Enhet';

  @override
  String obsQuotaLimitLabel(String unit) {
    return 'Gräns ($unit)';
  }

  @override
  String get obsQuotaCentsHint => 'I US-cent (500 = \$5.00).';

  @override
  String get obsQuotaStatusOk => 'Ok';

  @override
  String get obsQuotaStatusWarning => 'Varning';

  @override
  String get obsQuotaStatusExhausted => 'Slut';

  @override
  String get obsQuotaStatusUnknown => 'Okänd';

  @override
  String get obsGoalNoActiveTitle => 'Inget aktivt mål';

  @override
  String get obsGoalNoActiveBody =>
      'Sätt ett mål för att ge agenterna ett syfte och en valfri tokenbudget. När körningar slutförs fylls budgeten och agenterna puffas att runda av när den nästan är slut.';

  @override
  String get obsGoalSetGoal => 'Sätt ett mål';

  @override
  String get obsGoalTokenBudget => 'Tokenbudget';

  @override
  String obsGoalTokensLeft(String tokens) {
    return '$tokens kvar';
  }

  @override
  String obsGoalTokensUsedNoBudget(String tokens) {
    return '$tokens (ingen budget satt)';
  }

  @override
  String get obsGoalTokensUsed => 'Tokens använda';

  @override
  String get obsGoalElapsed => 'Förfluten';

  @override
  String get obsGoalWrapUp => 'Runda av';

  @override
  String get obsGoalClear => 'Rensa mål';

  @override
  String get obsGoalFallbackTitle => 'Mål';

  @override
  String get obsGoalSubtitle => 'Budget för målläge';

  @override
  String get obsGoalStatusActive => 'Aktivt';

  @override
  String get obsGoalStatusPaused => 'Pausat';

  @override
  String get obsGoalStatusBudgetLimited => 'Budgetbegränsat';

  @override
  String get obsGoalStatusComplete => 'Klar';

  @override
  String get obsGoalStatusDropped => 'Avbrutet';

  @override
  String get obsGoalObjectiveLabel => 'Mål';

  @override
  String get obsGoalBudgetLabel => 'Tokenbudget (valfritt)';

  @override
  String get obsGoalSetAction => 'Sätt mål';

  @override
  String get obsBenchmarkPassAt1 => 'pass@1';

  @override
  String get obsBenchmarkSuccessPct => 'Lyckandefrekvens %';

  @override
  String get obsBenchmarkPassed => 'Godkända';

  @override
  String get obsBenchmarkFailed => 'Misslyckade';

  @override
  String get obsBenchmarkErrors => 'Fel';

  @override
  String get obsBenchmarkSpend => 'Utgift';

  @override
  String get obsBenchmarkCostPerTask => 'Kostnad / uppgift';

  @override
  String get obsBenchmarkTrials => 'Försök';

  @override
  String get obsBenchmarkNoTrials => 'Inga körningar att poängsätta ännu.';

  @override
  String obsBenchmarkAndMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Och $count till',
      one: 'Och 1 till',
    );
    return '$_temp0';
  }

  @override
  String get obsBenchmarkTrialPass => 'Godkänd';

  @override
  String get obsBenchmarkTrialFail => 'Underkänd';

  @override
  String get obsBenchmarkTrialError => 'Fel';

  @override
  String get obsBenchmarkTrialRunning => 'Körs';

  @override
  String get obsBenchmarkReward => 'Belöning';

  @override
  String get obsBenchmarkReport => 'Rapport';

  @override
  String get obsBenchmarkCopyMarkdown => 'Kopiera markdown';

  @override
  String get obsBenchmarkCopied => 'Rapport kopierad till urklipp';

  @override
  String get obsBehaviorCaption =>
      'Det här är frustrationstecken tolkade från dina egna meddelanden – en avläsning av samtalshälsa, inte ett betyg för agenterna. Beräknas lokalt; ingenting lämnar den här enheten.';

  @override
  String get obsBehaviorMessagesAnalyzed => 'Meddelanden analyserade';

  @override
  String get obsBehaviorTotalSignals => 'Totalt signaler';

  @override
  String get obsBehaviorYelling => 'Skrik';

  @override
  String get obsBehaviorProfanity => 'Svordomar';

  @override
  String get obsBehaviorAnguish => 'Ångest';

  @override
  String get obsBehaviorNegation => 'Negation';

  @override
  String get obsBehaviorRepetition => 'Upprepning';

  @override
  String get obsBehaviorBlame => 'Skuld';

  @override
  String get obsBehaviorConversationsTitle => 'Mest frustrerade samtal';

  @override
  String get obsBehaviorConversationsSubtitle =>
      'Rankade efter signaltäthet i dina meddelanden.';

  @override
  String get obsBehaviorNoSignals =>
      'Inga frustrationstecken upptäckta – lugnt vatten.';

  @override
  String obsBehaviorMessagesCount(String count) {
    return '$count meddelanden analyserade';
  }

  @override
  String obsBehaviorSignalsCount(String count) {
    return '$count signaler';
  }

  @override
  String get obsAgentStatusIdle => 'Overksam';

  @override
  String get obsAgentKindSub => 'Sub';

  @override
  String get noChecksOnCommit =>
      'Inga kontroller har körts på den här commiten.';

  @override
  String checksSummaryRunning(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Körs — $count jobb',
      one: 'Körs — 1 jobb',
    );
    return '$_temp0';
  }

  @override
  String checksSummarySuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Alla kontroller godkända — $count jobb',
      one: 'Alla kontroller godkända — 1 jobb',
    );
    return '$_temp0';
  }

  @override
  String checksSummaryNeutral(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Slutförd — $count jobb',
      one: 'Slutförd — 1 jobb',
    );
    return '$_temp0';
  }

  @override
  String checksSummaryFailure(int failed, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$total jobb',
      one: '1 jobb',
    );
    return '$failed av $_temp0 misslyckades';
  }

  @override
  String graphJobsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count jobb',
      one: '1 jobb',
    );
    return '$_temp0';
  }

  @override
  String matrixJobLabel(String jobId) {
    return 'Matris: $jobId';
  }

  @override
  String get jobLogsPending => 'Loggar visas här när jobbet är klart.';

  @override
  String get jobLogsUnavailable => 'Loggar saknas för det här jobbet.';

  @override
  String get noLogsForStep => 'Inga loggar fångades för det här steget.';

  @override
  String get jobLogsTruncated => 'Logg avkortad – visar den senaste utdatan.';

  @override
  String get fullLog => 'Full logg';

  @override
  String get copyLogs => 'Kopiera loggar';

  @override
  String get resizeGraph => 'Dra för att ändra storlek på grafen';

  @override
  String workflowRunStartedAgo(String time) {
    return 'Startad $time';
  }

  @override
  String workflowRunCompletedAgo(String time) {
    return 'Slutförd $time';
  }

  @override
  String get chatBridgesTitle => 'Chattbryggor';

  @override
  String chatProviderDescription(String provider, String command) {
    return 'Nämn boten i $provider för att sätta en agent på något, eller skapa ärendeutkast med $command.';
  }

  @override
  String chatConnectProvider(String provider) {
    return 'Anslut $provider';
  }

  @override
  String get chatDisconnectProvider => 'Koppla från';

  @override
  String chatConnectedTo(String botName, String teamName) {
    return '$botName i $teamName';
  }

  @override
  String get chatStateLive => 'Live';

  @override
  String get chatStateConnecting => 'Ansluter…';

  @override
  String get chatStateError => 'Anslutningsfel';

  @override
  String get chatNotConnected => 'Inte ansluten';

  @override
  String chatStreamingUnavailable(String provider) {
    return 'Liveströmning är av för den här $provider-appen – svar kommer som ett meddelande.';
  }

  @override
  String chatAdminOnly(String provider) {
    return 'Bara en admin kan ansluta $provider för den här arbetsytan.';
  }

  @override
  String chatConnectHint(String provider) {
    return 'Skapa en $provider-app och klistra sedan in dess inloggningsuppgifter här. Control Center ansluter ut till $provider, så den här servern behöver ingen publik adress.';
  }

  @override
  String chatOpenConsole(String provider) {
    return 'Öppna $provider-konsolen';
  }

  @override
  String get chatOpenSetupGuide => 'Installationsguide';

  @override
  String get chatFieldBotToken => 'Bot-token';

  @override
  String get chatFieldAppToken => 'Appnivå-token';

  @override
  String get chatFieldConfigRefreshToken => 'Token för appkonfiguration';

  @override
  String chatFieldOptional(String label) {
    return '$label (valfritt)';
  }

  @override
  String chatLinkMyAccount(String provider) {
    return 'Länka mitt $provider-konto';
  }

  @override
  String chatLinkMyAccountDescription(String provider) {
    return 'Länka ditt $provider-konto så att meddelanden du skickar där tillskrivs dig.';
  }

  @override
  String chatLinkedAs(String externalUserId) {
    return 'Länkad till $externalUserId';
  }

  @override
  String chatLinkCodeTitle(String provider) {
    return 'Länka ditt $provider-konto';
  }

  @override
  String chatLinkCodeInstruction(String provider) {
    return 'Skicka den här koden till $provider-boten i ett direktmeddelande. Den fungerar en gång och går ut om 15 minuter.';
  }

  @override
  String chatLinkCodeLinked(String provider) {
    return 'Ditt $provider-konto är nu länkat – meddelanden du skickar där tillskrivs dig.';
  }

  @override
  String get chatLinkedAccounts => 'Länkade konton';

  @override
  String chatNoLinkedAccounts(String provider) {
    return 'Ingen har länkat sitt $provider-konto ännu.';
  }

  @override
  String chatLinkedMemberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count länkade konton',
      one: '1 länkat konto',
    );
    return '$_temp0';
  }

  @override
  String chatLinkMethodEmail(String externalUserId) {
    return '$externalUserId · matchad via e-post';
  }

  @override
  String chatLinkMethodCode(String externalUserId) {
    return '$externalUserId · länkad med en kod';
  }

  @override
  String get chatUnlink => 'Avlänka';

  @override
  String get chatCustomizeBot => 'Anpassa bot';

  @override
  String get chatCustomizeBotDescription =>
      'Byt namn på boten, ändra vad den säger om sig själv eller byt namn på slash-kommandot.';

  @override
  String get chatCustomizeBotUnavailable =>
      'Control Center behöver en token för appkonfiguration för att redigera boten. Återanslut och ta med en.';

  @override
  String chatCreateAppTitle(String provider) {
    return 'Skapa $provider-appen';
  }

  @override
  String chatCreateAppHint(String provider) {
    return 'Control Center kan skapa $provider-appen åt dig, med rätt behörigheter och händelser redan satta. Du avslutar i $provider och klistrar sedan in inloggningsuppgifterna här.';
  }

  @override
  String get chatCreateApp => 'Skapa app';

  @override
  String get chatCreateAppCta => 'Skapa app åt mig';

  @override
  String get chatAppNameLabel => 'Appnamn';

  @override
  String get chatBotDisplayNameLabel =>
      'Botnamn (vad medlemmar skriver efter @)';

  @override
  String get chatDescriptionLabel => 'Kort beskrivning';

  @override
  String get chatAgentDescriptionLabel => 'Vad boten säger att den kan göra';

  @override
  String get chatCommandLabel => 'Slash-kommando';

  @override
  String get chatDirectMessages => 'Direktmeddelanden';

  @override
  String chatDirectMessagesHint(String provider) {
    return 'Låter medlemmar chatta med boten i ett DM. Kan kräva en betald $provider-plan.';
  }

  @override
  String chatAppCreated(String provider, String appId) {
    return '$provider skapade appen $appId.';
  }

  @override
  String chatRemainingSteps(String provider) {
    return 'Några steg återstår och bara $provider kan göra dem:';
  }

  @override
  String get chatStepAppToken => 'Generera en appnivå-token';

  @override
  String get chatStepInstall => 'Installera appen';

  @override
  String get chatOpenAppSettings => 'Öppna appinställningar';

  @override
  String get chatContinueToCredentials => 'Klistra in inloggningsuppgifterna';

  @override
  String chatBotUpdated(String provider) {
    return 'Boten uppdaterades i $provider.';
  }

  @override
  String chatScopesChangedReinstall(String provider) {
    return '$provider ändrade appens behörigheter. Installera om appen för att de ska gälla.';
  }

  @override
  String get chatReinstallApp => 'Installera om app';

  @override
  String chatIconNotEditable(String provider) {
    return 'Botens ikon kan bara ändras i ${provider}s egna appinställningar.';
  }

  @override
  String chatCreateAppLinkHint(String provider) {
    return 'Du kan också skapa den i $provider själv – ingen token behövs. Inställningarna ovan följer med länken.';
  }

  @override
  String chatCreateAppWithLink(String provider) {
    return 'Skapa i $provider';
  }

  @override
  String chatSetupLinkBody(String provider) {
    return '$provider öppnades i webbläsaren med den här konfigurationen ifylld. Skapa appen där, slutför sedan de här stegen och kom tillbaka med tokens.';
  }

  @override
  String chatSetupLinkNotManageable(String provider) {
    return '$provider rapporterar inte vilken app den skapade, så att anpassa boten härifrån behöver en token för appkonfiguration senare.';
  }

  @override
  String get chatStepCreateApp =>
      'Skapa appen från den ifyllda konfigurationen';

  @override
  String chatStepCreateAppHint(String provider) {
    return 'Välj en arbetsyta i $provider och bekräfta.';
  }

  @override
  String get chatStepAppTokenHint =>
      'Basic information → app-level tokens, med connections:write-omfånget.';

  @override
  String get chatStepInstallHint =>
      'Install app → kopiera bot user OAuth-token.';

  @override
  String get aboutAppVersion => 'Appversion';

  @override
  String get aboutServerVersion => 'Ansluten server';

  @override
  String get aboutRpcCatalog => 'RPC-katalog';

  @override
  String get aboutServerUnknown => 'Inte rapporterad';

  @override
  String get serverStaleTitle =>
      'Den medföljande servern är äldre än den här appen';

  @override
  String serverStaleBody(String serverVersion, String appVersion) {
    return 'Den körande cc_server är $serverVersion medan den här appen är $appVersion. Starta om appen så att den tar in den senaste medföljande serverversionen.';
  }

  @override
  String get serverStaleRemoteTitle =>
      'Den anslutna servern är äldre än den här appen';

  @override
  String serverStaleRemoteBody(String serverVersion, String appVersion) {
    return 'Den anslutna cc_server är $serverVersion medan den här appen är $appVersion. Uppdatera servern och starta om dess cc_server-process.';
  }

  @override
  String get updateCheckButton => 'Sök efter uppdateringar';

  @override
  String get updateChecking => 'Söker efter uppdateringar…';

  @override
  String get updateUpToDate => 'Du är uppdaterad';

  @override
  String get updateDeferredBusy =>
      'En uppdatering är redo men ett möte spelas in – den frågar när det är slut.';

  @override
  String get updateOpenedReleasesPage =>
      'Öppnade sidan för utgåvor i webbläsaren.';

  @override
  String get updateCheckFailed => 'Uppdateringskontrollen misslyckades';

  @override
  String updateAvailableVersion(String version) {
    return 'Version $version är tillgänglig.';
  }

  @override
  String get updateBannerTitle => 'En ny Control Center är tillgänglig';

  @override
  String get updateBannerRefresh => 'Uppdatera';

  @override
  String get updateBlockedRecording =>
      'Uppdatering är pausad medan ett möte spelas in – den läses in när det är slut.';

  @override
  String get settingsScopeYou => 'Du';

  @override
  String get settingsScopeWorkspace => 'Arbetsyta';

  @override
  String get settingsScopeServer => 'Server';

  @override
  String get settingsProfile => 'Profil och identitet';

  @override
  String get settingsYourDevices => 'Dina enheter';

  @override
  String get settingsWorkspaceGeneral => 'Allmänt';

  @override
  String get settingsServerConnection => 'Anslutning och status';

  @override
  String get settingsModelProviders => 'Modellleverantörer';

  @override
  String get settingsVoiceModels => 'Röst- och mötesmodeller';

  @override
  String get settingsDiagnostics => 'Diagnostik och integritet';

  @override
  String get settingsAbout => 'Om';

  @override
  String get settingsProfileDescription =>
      'Ditt namn, din e-post och din git-identitet i den här arbetsytan. Byter du arbetsyta byter du det här överlägget; ditt användarnamn, din inloggning och dina enheter ligger kvar på ditt konto under Du → Profil.';

  @override
  String get settingsServerConnectionDescription =>
      'Vilken server den här klienten pratar med, och hur den här servern delas (mDNS, tunnlar, relä).';

  @override
  String get settingsAboutDescription => 'Byggidentitet och uppdateringar.';

  @override
  String get settingsDiagnosticsDescription =>
      'Isolering, indexering, synkning, loggning och kraschrapportering för den här installationen.';

  @override
  String get settingsWorkspaceGeneralDescription =>
      'Policy och konventioner som alla i den här arbetsytan delar.';

  @override
  String get settingsWorkspaceMeetingsDescription =>
      'Anteckningsmallar och sparade röster för möten i den här arbetsytan.';

  @override
  String get settingsWorkspacePolicyLabel => 'Arbetsytepolicy';

  @override
  String get settingsWorkspacePolicyDescription =>
      'Gäller varje medlem och varje agent i den här arbetsytan.';

  @override
  String get settingsSecretGlobsLabel => 'Uteslutningar för hemliga sökvägar';

  @override
  String get settingsSecretGlobsHelp =>
      'Ett glob per rad. De här sökvägarna döljs för visare och gäster på kodbärande ytor, utöver de inbyggda standarderna.';

  @override
  String get settingsReviewConcurrencyLabel => 'Granskningsutspridning';

  @override
  String get settingsReviewConcurrencyHelp =>
      'Hur många granskare som skickas ut parallellt när inget explicit antal anges.';

  @override
  String get settingsReviewLevelLabel => 'Granskningsnivå';

  @override
  String get settingsReviewLevelHelp =>
      'Hur djupt AI-granskningen går, och hur mycket av det den hittar som rapporteras direkt. Inget kastas – en lättare nivå grupperar mindre fynd i stället för att släppa dem.';

  @override
  String get reviewLevelLight => 'Lätt';

  @override
  String get reviewLevelBalanced => 'Balanserad';

  @override
  String get reviewLevelThorough => 'Grundlig';

  @override
  String get reviewLevelLightHint =>
      'En granskare. Bara det som spelar materiell roll rapporteras direkt.';

  @override
  String get reviewLevelBalancedHint =>
      'Tre granskare som täcker QA, arkitektur och implementation.';

  @override
  String get reviewLevelThoroughHint =>
      'Lägger till säkerhets- och prestandaspecialister och rapporterar allt som hittas.';

  @override
  String get askAiReviewAtLevel => 'Granska på en annan nivå';

  @override
  String get reviewFindingResolve => 'Åtgärdad';

  @override
  String get reviewFindingResolveHint =>
      'Markera det här fyndet som åtgärdat. Det slutar räknas mot granskningen.';

  @override
  String reviewConfirmerLabel(int number) {
    return 'Granskare $number';
  }

  @override
  String get reviewFindingDismiss => 'Avfärda';

  @override
  String get reviewFindingDismissHint =>
      'Inte ett riktigt problem. Granskare slutar flagga det här mönstret på framtida PR:ar.';

  @override
  String get reviewFindingReopen => 'Öppna igen';

  @override
  String get reviewFindingStatusUndoLabel => 'Fyndstatus';

  @override
  String get reviewFindingDismissTitle => 'Avfärda det här fyndet';

  @override
  String get reviewFindingDismissReasonHint =>
      'Varför gäller det inte? Granskare kommer att läsa det.';

  @override
  String reviewFindingStatusFailed(String error) {
    return 'Kunde inte uppdatera fyndet: $error';
  }

  @override
  String get reviewStaleTitle => 'Den här granskningen är inaktuell';

  @override
  String get reviewStaleBody =>
      'Pull requesten har rört sig sedan den här granskningen kördes. Fynd kan peka på kod som inte längre finns.';

  @override
  String reviewStaleReviewedAt(String sha) {
    return 'Granskad vid $sha';
  }

  @override
  String get reviewStaleRerun => 'Granska igen';

  @override
  String reviewStaleNotificationTitle(int prNumber) {
    return 'Granskning inaktuell på #$prNumber';
  }

  @override
  String reviewStaleNotificationBody(String title) {
    return '$title har nya commits sedan senaste granskningen.';
  }

  @override
  String get reviewCategorySecurity => 'Säkerhet';

  @override
  String get reviewCategoryStability => 'Stabilitet';

  @override
  String get reviewCategoryDataIntegrity => 'Dataintegritet';

  @override
  String get reviewCategoryCorrectness => 'Korrekthet';

  @override
  String get reviewCategoryPerformance => 'Prestanda';

  @override
  String get reviewCategoryMaintainability => 'Underhållbarhet';

  @override
  String get reviewEffortQuickWin => 'Snabb vinst';

  @override
  String get reviewEffortModerate => 'Måttlig';

  @override
  String get reviewEffortHeavyLift => 'Tungt lyft';

  @override
  String get reviewProposedFix => 'Föreslagen åtgärd';

  @override
  String get reviewAiAgentPrompt => 'Prompt för AI-agenter';

  @override
  String get reviewCopyAiPrompt => 'Kopiera prompt';

  @override
  String get settingsWorkspaceAdminOnly =>
      'Bara arbetsyteadmins kan ändra de här.';

  @override
  String get settingsModelsTitle => 'Modeller';

  @override
  String get settingsModelsDescription =>
      'Modellen och insatsen en körning får när inget anger någon, och modellen korta uppgifter använder.';

  @override
  String get settingsModelsDefaultTitle => 'Standardmodell';

  @override
  String get settingsModelsDefaultDescription =>
      'Samtal, pipelinenoder och scheman som inte anger någon modell körs med den här. Ett samtal kan ändra den när som helst.';

  @override
  String get settingsModelsDefaultUnset => 'Inte angiven';

  @override
  String get settingsModelsDefaultMissing =>
      'Utan standard blir en körning som inte anger någon modell avvisad tills någon väljer en.';

  @override
  String get settingsModelsSmallTaskTitle => 'Modell för korta uppgifter';

  @override
  String get settingsModelsSmallTaskDescription =>
      'Titlar, sammanfattningar och andra korta uppgifter använder den här modellen. Automatisk väljer en snabb modell från standardmodellens leverantör.';

  @override
  String get settingsModelsSmallTaskAutomatic => 'Automatisk';

  @override
  String get workspaceBudgetTitle => 'Månadsbudget';

  @override
  String get workspaceBudgetDescription =>
      'Det mest som arbetsytans körningar får kosta under en kalendermånad, räknat i UTC.';

  @override
  String workspaceBudgetSpentOf(String spent, String limit, int percent) {
    return '$spent använt av $limit den här månaden ($percent %)';
  }

  @override
  String workspaceBudgetSpentNoLimit(String spent) {
    return '$spent använt den här månaden. Ingen gräns är angiven.';
  }

  @override
  String get workspaceBudgetLimitLabel => 'Månadsgräns';

  @override
  String workspaceBudgetLimitInvalid(String max) {
    return 'Ange ett belopp över noll, upp till $max.';
  }

  @override
  String get workspaceBudgetSave => 'Spara gräns';

  @override
  String get workspaceBudgetRemove => 'Ta bort gräns';

  @override
  String get workspaceBudgetHardStopTitle =>
      'Håll körningar utan någon vid gränsen';

  @override
  String get workspaceBudgetHardStopDescription =>
      'När den här månadens utgifter når gränsen väntar körningar som startar utan att någon skriver (scheman, mål, svar på pull requests, rapporter från delsamtal) i upp till 7 dagar på en högre gräns eller nästa månad, och agenter kan inte starta delsamtal. Körningar som redan pågår slutförs, och ett meddelande som en person skickar startar fortfarande en körning. När den är av innebär att gränsen nås bara en varning.';

  @override
  String get workspaceBudgetBlockedTitle => 'Månadsgränsen är nådd';

  @override
  String get workspaceBudgetBlockedBody =>
      'Körningar som ingen har startat själv väntar, och agenter kan inte starta delsamtal. Höj eller ta bort gränsen för att släppa dem, eller vänta till nästa månad.';

  @override
  String get chatMyAccountsTitle => 'Länkade chattkonton';

  @override
  String get settingsServerSso => 'Enkel inloggning';

  @override
  String get settingsServerSsoDescription =>
      'SAML- och OpenID Connect-inloggning med användarprovisionering';

  @override
  String get ssoProviderSaml => 'SAML';

  @override
  String get ssoProviderOidc => 'OpenID Connect';

  @override
  String get ssoEnabledDescription =>
      'Användare kan logga in med den här leverantören';

  @override
  String get ssoEnabledDescriptionOn =>
      'Inloggning är live för den här leverantören';

  @override
  String get ssoIdpMetadataLabel => 'IdP-metadata-XML';

  @override
  String get ssoIdpMetadataHint => 'klistra in IdP:ns EntityDescriptor-XML';

  @override
  String get ssoEmailAttributeLabel => 'E-postattribut';

  @override
  String get ssoDisplayNameAttributeLabel => 'Attribut för visningsnamn';

  @override
  String get ssoGroupsAttributeLabel => 'Gruppattribut';

  @override
  String get ssoIssuerLabel => 'Utfärdar-URL';

  @override
  String get ssoClientIdLabel => 'Klient-ID';

  @override
  String get ssoGroupsClaimLabel => 'Gruppclaim';

  @override
  String get ssoAutoMemberLabel =>
      'Lägg till användare i varje arbetsyta vid första inloggningen';

  @override
  String get ssoAutoMemberDescription =>
      'Slå av för att kräva en inbjudan per arbetsyta';

  @override
  String get ssoAllowJitLabel =>
      'Provisionera okända användare vid första inloggningen';

  @override
  String get ssoAllowJitDescription =>
      'Slå av för att avvisa användare utan ett befintligt konto';

  @override
  String get ssoAllowIdpInitiatedLabel =>
      'Acceptera oombett (IdP-initierad) inloggning';

  @override
  String get ssoAllowIdpInitiatedDescription =>
      'Strikt för IdP-portaler som startar appar direkt';

  @override
  String get ssoWantResponseSignedLabel => 'Kräv ett signerat svarskuvert';

  @override
  String get ssoWantResponseSignedDescription =>
      'Assertion-signaturer krävs alltid';

  @override
  String get ssoTestConnectionButton => 'Testa anslutning';

  @override
  String get ssoTestConnectionOk => 'Anslutningen fungerar:';

  @override
  String get ssoCopySpMetadata => 'Kopiera SP-metadata';

  @override
  String get ssoCopySpMetadataDone => 'SP-metadata kopierad till urklipp';

  @override
  String get ssoSavedToast => 'Inställningar för enkel inloggning sparade';

  @override
  String get ssoUnavailable =>
      'Den här servern exponerar inte inställningar för enkel inloggning. Uppdatera serverbinären och försök igen.';

  @override
  String get ssoScimCardTitle => 'Användarprovisionering (SCIM)';

  @override
  String get ssoScimDescription =>
      'Peka identitetsleverantörens SCIM-koppling mot endpointen nedan med en bearer-token. Avprovisionering återkallar sessioner och arbetsyteåtkomst inom sekunder. Servern måste vara nåbar av IdP:n (tunnel eller publik URL).';

  @override
  String get ssoScimEndpoint => 'SCIM-endpoint';

  @override
  String get ssoScimEndpointUnknownOrigin =>
      'Ange serverns publika URL eller slå på en tunnel först';

  @override
  String get ssoScimRegenerate => 'Generera om token';

  @override
  String get ssoScimRegenerateConfirm =>
      'Generera en ny SCIM-bearer-token? Den föregående token slutar fungera omedelbart.';

  @override
  String get ssoScimTokenTitle => 'Bearer-token';

  @override
  String get ssoScimTokenPresent => 'En token är konfigurerad';

  @override
  String get ssoScimTokenAbsent =>
      'Ingen token ännu – generera en för att aktivera SCIM';

  @override
  String get ssoScimTokenOnce => 'SCIM-token (visas en gång)';

  @override
  String ssoSignInWith(String provider) {
    return 'Logga in med $provider';
  }

  @override
  String get ssoOpensBrowser =>
      'Öppnar webbläsaren för att slutföra inloggningen';

  @override
  String get ssoWaitingForBrowser =>
      'Väntar på att webbläsaren ska slutföra inloggningen…';

  @override
  String get ssoBrowserOpenFailed =>
      'Kunde inte öppna webbläsaren för enkel inloggning';

  @override
  String get ssoUseManualPairing =>
      'Logga in med en inbjudan eller parkopplingsnyckel i stället';

  @override
  String get ssoHideManualPairing => 'Dölj manuell parkoppling';

  @override
  String get ssoClientIdHint => 'Publik (PKCE) klient – ingen hemlighet behövs';

  @override
  String get ssoClientSecretLabel => 'Klienthemlighet (valfritt)';

  @override
  String get ssoClientSecretHintUnset =>
      'Behövs bara för konfidentiella IdP-klienter';

  @override
  String get ssoClientSecretHintSet =>
      'En hemlighet är lagrad – lämna tomt för att behålla den';

  @override
  String get ssoPairingToggle =>
      'Tillåt manuell parkoppling (inbjudningskoder och parkopplingsnycklar)';

  @override
  String get ssoPairingToggleDescription =>
      'Slå av för att göra anslutning endast via enkel inloggning – nya enheter kommer via SSO-inloggningar; befintliga enheter fortsätter fungera';

  @override
  String get ssoPairConfirmTitle => 'Ansluta till servern?';

  @override
  String ssoPairConfirmBody(String server) {
    return 'En inloggningsuppgift för $server kom fram, men ingen inloggning startades från den här appen. Ansluta till den här servern?';
  }

  @override
  String get ssoPairConfirmConnect => 'Anslut';

  @override
  String get ssoPairConfirmCancel => 'Ignorera';

  @override
  String get forgeConnections => 'Kodvärd';

  @override
  String get connect => 'Anslut';

  @override
  String get disconnect => 'Koppla från';

  @override
  String get notConnected => 'Inte ansluten';

  @override
  String get checkingConnection => 'Kontrollerar anslutning…';

  @override
  String forgeTokenTitle(String forge) {
    return '$forge-token';
  }

  @override
  String get settingsAudio => 'Ljud';

  @override
  String get settingsAudioDescription =>
      'Mikrofon, diktering, mötesupptäckt och ljudlandskapsutgång.';

  @override
  String get audioDevicesSection => 'Ljudenheter';

  @override
  String get inputProfileSection => 'Ingångsprofil';

  @override
  String get inputProfileVoiceIsolation => 'Röstisolering';

  @override
  String get inputProfileVoiceIsolationHint =>
      'Din röst i förgrunden. Musik, video och annat ljud runt dig sänks innan diktering och möten transkriberas.';

  @override
  String get inputProfileStudio => 'Studio';

  @override
  String get inputProfileStudioHint =>
      'Mikrofonen som den är, utan någon bearbetning. För ett tyst rum eller en mikrofon som redan rensar sitt eget ljud.';

  @override
  String get inputProfileCustom => 'Anpassad';

  @override
  String get inputProfileCustomHint => 'Välj bearbetningen själv.';

  @override
  String get inputProfileEchoCancellation => 'Ekoborttagning';

  @override
  String get inputProfileEchoCancellationHint =>
      'Tar bort det som datorn spelar upp från mikrofonen, så att en video eller ett samtal inte skrivs ner som du.';

  @override
  String get inputProfileNoiseSuppression => 'Brusreducering';

  @override
  String get inputProfileNoiseSuppressionHint =>
      'Sänker ljud som inte är din röst innan det transkriberas.';

  @override
  String get voiceInputBehaviorSection => 'Diktering och möten';

  @override
  String get audioOutputDeviceTitle => 'Utenhet';

  @override
  String get audioOutputDefaultHint =>
      'Allt appljud spelas genom systemets standardutgång.';

  @override
  String get audioOutputGone =>
      'Den valda utenheten är inte längre ansluten – systemets standard används tills du väljer en annan.';

  @override
  String get reviewHubIntroBody =>
      'Agenter analyserar diffen, kartlägger ändringsområdena och når ett konsensusutslag.';

  @override
  String get reviewHubAlreadyRunning =>
      'En granskning körs redan för den här pull requesten';

  @override
  String reviewHubDeltaSummary(int resolved, int added, int open) {
    return 'Sedan senaste granskningen: $resolved lösta · $added nya · $open fortfarande öppna';
  }

  @override
  String reviewHubDeltaPreviousSha(String sha) {
    return 'Tidigare granskad vid $sha';
  }

  @override
  String reviewArtifactFixAll(int count) {
    return 'Skicka $count fynd till agent';
  }

  @override
  String reviewArtifactFixSelected(int count) {
    return 'Skicka $count valda till agent';
  }

  @override
  String reviewArtifactCommentSelected(int count) {
    return 'Kommentera $count valda';
  }

  @override
  String get webConnectStayConnected => 'Förbli ansluten på den här enheten';

  @override
  String get webConnectStayConnectedDetail =>
      'Förbli ansluten på den här enheten (lagrar din nyckel i den här webbläsaren)';

  @override
  String failedToCreateWorkspace(String error) {
    return 'Kunde inte skapa arbetsyta: $error';
  }

  @override
  String committedRelative(String relative) {
    return 'committad $relative';
  }

  @override
  String get newConversation => 'Nytt samtal';

  @override
  String get untitledConversation => 'Namnlöst samtal';

  @override
  String get conversationTitleOptionalHint =>
      'Valfritt – lämna tomt så namnger titelmodellen den automatiskt';

  @override
  String get contentSynthesizerUnavailable =>
      'Content synthesizer-agenten saknas eller har ingen fungerande runner';

  @override
  String get conversationTitleGenerate => 'Generera';

  @override
  String get conversationTitleNoMessages =>
      'Skicka ett meddelande först. Titeln genereras utifrån det.';

  @override
  String get conversationTitleGenerateFailed =>
      'Det gick inte att generera en titel. Försök igen.';

  @override
  String get startThread => 'Starta tråd';

  @override
  String get deleteSpaceConfirm =>
      'Ta bort den här ytan? Alla meddelanden går förlorade.';

  @override
  String threadTabTitle(String title) {
    return 'Tråd: $title';
  }

  @override
  String threadReplyCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count svar',
      one: '1 svar',
    );
    return '$_temp0';
  }

  @override
  String threadLastReply(String time) {
    return 'Senaste svaret $time';
  }

  @override
  String get signInAgain => 'Logga in igen';

  @override
  String get forgeSignInBannerTitle =>
      'Kodvärd är inte ansluten i den här arbetsytan';

  @override
  String get forgeSignInBannerBody =>
      'En inloggning har gått ut eller återkallats, eller så använder den här arbetsytan en egen GitHub App. Pull requests, granskningar och synkronisering av repon är pausade tills du loggar in.';

  @override
  String get forgeSignInBannerAction => 'Logga in';

  @override
  String get ticketing => 'Ärenden';

  @override
  String get ticketingProviderHelp =>
      'Var dina ärenden ligger. Lokal behåller dem i Control Center.';

  @override
  String providerComingSoon(String provider) {
    return '$provider (snart)';
  }

  @override
  String get ticketProviderLocal => 'Lokal';

  @override
  String get providerApps => 'Leverantörsappar';

  @override
  String get providerAppsDescription =>
      'Appar som den här servern själv har registrerat hos varje leverantör. Personer loggar in via dem, och bakgrundsarbete som webhooks, avfrågning och synkronisering körs på dem, aldrig på en persons inloggning.';

  @override
  String get providerAppId => 'App-ID';

  @override
  String get providerPrivateKey => 'Privat nyckel';

  @override
  String get providerClientId => 'Klient-ID';

  @override
  String get providerClientSecret => 'Klienthemlighet';

  @override
  String get providerCallbackUrl => 'Callback-URL';

  @override
  String get providerAppFullyConfigured =>
      'Servern kan agera som sig själv, och personer kan logga in.';

  @override
  String get providerAppServerOnly =>
      'Servern kan agera som sig själv. Lägg till ett klient-ID och en hemlighet för att låta personer logga in.';

  @override
  String get providerAppSignInOnly =>
      'Personer kan logga in. Bakgrundsarbete faller tillbaka till deras inloggningsuppgifter.';

  @override
  String providerAppInstalledOn(String accounts) {
    return 'Inloggningsuppgifterna fungerar. Installerad på: $accounts';
  }

  @override
  String get couldNotOpenBrowser =>
      'Ingen webbläsare kunde öppnas. Kopiera länken och slutför inloggningen själv.';

  @override
  String get contextUsage => 'Kontextanvändning';

  @override
  String get contextUsageFull => 'full';

  @override
  String get contextUsageTokens => 'tokens';

  @override
  String get contextSeeMore => 'Visa mer';

  @override
  String get contextSegmentSystemPrompt => 'Systemprompt';

  @override
  String get contextSegmentRules => 'Regler';

  @override
  String get contextSegmentSkills => 'Färdigheter';

  @override
  String get contextSegmentToolDefinitions => 'Verktygsdefinitioner';

  @override
  String get contextSegmentMcpTools => 'MCP och dynamiska verktyg';

  @override
  String get contextSegmentDeferredTools => 'Verktyg som läses in vid behov';

  @override
  String get contextSegmentSubagents => 'Delsamtal';

  @override
  String get contextSegmentMemory => 'Minne';

  @override
  String get contextSegmentConversation => 'Samtal';

  @override
  String get contextSegmentRunner =>
      'Körarens prompt, verktyg och arbete i turen';

  @override
  String get contextUsageMeasured => 'Rapporterat av modellens senaste anrop';

  @override
  String get contextUsageEstimated =>
      'Uppskattat tills en körning rapporterar användning';

  @override
  String get contextExplorerTitle => 'Kontext';

  @override
  String get contextExplorerEverything => 'Allt';

  @override
  String get contextExplorerSelectPart =>
      'Välj en del för att inspektera dess innehåll';

  @override
  String get contextExplorerUnavailable => 'Kontextuppdelning otillgänglig';

  @override
  String get contextRetry => 'Försök igen';

  @override
  String get settingsFieldOptional => 'Valfritt';

  @override
  String get settingsFilterHint => 'Filtrera den här listan';

  @override
  String get settingsValueNotAvailable => 'Inte tillgänglig ännu';

  @override
  String get settingsNoEntriesYet => 'Inget här ännu';

  @override
  String get settingsChangedBadge => 'Ändrad';

  @override
  String get ssoConnectionCardDescription =>
      'Välj hur personer loggar in på den här servern, och slå sedan på den anslutningen.';

  @override
  String get ssoUseSamlForSignIn => 'Använd SAML för inloggning';

  @override
  String get ssoUseOidcForSignIn => 'Använd OpenID Connect för inloggning';

  @override
  String get ssoSaveConnection => 'Spara anslutning';

  @override
  String get ssoStateLive => 'Live';

  @override
  String get ssoStateConfiguredOff => 'Konfigurerad, av';

  @override
  String get ssoStateOnIncomplete => 'På, ofullständig';

  @override
  String get ssoStateActive => 'Aktiv';

  @override
  String get ssoStateAllowed => 'Tillåten';

  @override
  String get ssoStateNoToken => 'Ingen token';

  @override
  String get ssoSummaryDirectorySync => 'Katalogsynk';

  @override
  String get ssoSummaryManualPairing => 'Manuell parkoppling';

  @override
  String get ssoNoMethodLiveNote =>
      'Ingen inloggningsmetod är live. Nya enheter ansluter med en inbjudan eller parkopplingsnyckel tills du konfigurerar en anslutning och slår på den.';

  @override
  String get ssoMethodSamlBlurb =>
      'För identitetsleverantörer som talar SAML 2.0, som Okta, Entra ID eller Google Workspace.';

  @override
  String get ssoMethodOidcBlurb =>
      'För identitetsleverantörer som talar OpenID Connect. Oftast den enklare av de två att ställa in.';

  @override
  String get ssoGroupIdentityProvider => 'Identitetsleverantör';

  @override
  String get ssoGroupIdentityProviderSamlDescription =>
      'Var assertions kommer ifrån, och hur den här servern verifierar dem.';

  @override
  String get ssoGroupIdentityProviderOidcDescription =>
      'Vilken utfärdare den här servern litar på, och klienten den autentiserar som.';

  @override
  String get ssoSpEntityIdShortLabel => 'SP entity ID';

  @override
  String get ssoSpEntityIdDescription =>
      'Lämna tomt för att härleda det från server-URL:en.';

  @override
  String get ssoIssuerDescription =>
      'Bas-URL:en som serverar leverantörens discovery-dokument.';

  @override
  String get ssoSecretStored => 'Lagrad';

  @override
  String get ssoGroupHandoff => 'Vad din identitetsleverantör behöver';

  @override
  String get ssoGroupHandoffDescription =>
      'Klistra in de här i applikationen du skapade hos din leverantör.';

  @override
  String get ssoOriginUnknownTitle =>
      'Den här servern känner inte till sin publika URL';

  @override
  String get ssoOriginUnknownBody =>
      'Inloggnings- och callback-URL:er byggs från den, så din leverantör kan inte nå den här servern förrän en är satt. Lägg till en publik URL eller slå på en tunnel under Server → Anslutning.';

  @override
  String get ssoAcsUrlLabel => 'Assertion consumer service (ACS)-URL';

  @override
  String get ssoAcsUrlDescription =>
      'Dit din leverantör postar den signerade assertionen.';

  @override
  String get ssoSpEntityIdResolvedLabel => 'Service provider entity ID';

  @override
  String get ssoMetadataUrlLabel => 'SP-metadata-URL';

  @override
  String get ssoMetadataUrlDescription =>
      'Leverantörer som importerar metadata kan hämta den härifrån i stället.';

  @override
  String get ssoRedirectUriLabel => 'Redirect URI';

  @override
  String get ssoRedirectUriDescription =>
      'Lägg till den här bland tillåtna redirect URI:er för din leverantörs applikation.';

  @override
  String get ssoSignInUrlLabel => 'Inloggnings-URL';

  @override
  String get ssoSignInUrlDescription =>
      'Skicka personer hit för att starta en enkel inloggning.';

  @override
  String get ssoGroupAttributeMapping => 'Attributmappning';

  @override
  String get ssoGroupAttributeMappingDescription =>
      'Vilket claim som bär varje fält. Behåll standardvärdena om inte din leverantör byter namn på dem.';

  @override
  String get ssoGroupAccess => 'Åtkomst och roller';

  @override
  String get ssoGroupAccessDescription =>
      'Vad någon som loggar in framgångsrikt får göra.';

  @override
  String get ssoDefaultRoleShortLabel => 'Standardroll';

  @override
  String get ssoDefaultRoleDescription =>
      'Ges till den vars grupper inte matchar någon mappning nedan.';

  @override
  String get ssoRoleMapShortLabel => 'Grupp-till-roll-mappning';

  @override
  String get ssoRoleMapDescription =>
      'Den första matchande gruppen vinner. Ägare kan inte ges på det här sättet.';

  @override
  String get ssoRoleMapGroupHint => 'Gruppnamn från din leverantör';

  @override
  String get ssoRoleMapAdd => 'Lägg till mappning';

  @override
  String get ssoRoleMapEmpty => 'Inga mappningar – alla får standardrollen.';

  @override
  String get ssoClockSkewShortLabel => 'Klockskevning';

  @override
  String get ssoClockSkewDescription =>
      'Sekunder tolerans på assertion-tidsstämplar. 90 passar de flesta leverantörer.';

  @override
  String get ssoScimGenerate => 'Generera token';

  @override
  String get ssoScimTokenOnceBody =>
      'Kopierad till urklipp. Den visas en gång och kan inte återskapas, så klistra in den i din leverantör nu.';

  @override
  String get ssoPairingCardTitle => 'Manuell parkoppling';

  @override
  String get ssoPairingCardDescription =>
      'Det andra sättet in på den här servern: inbjudningskoder och parkopplingsnycklar, för enheter som inte går via enkel inloggning.';

  @override
  String settingsCountOfTotal(int count, int total) {
    return '$count av $total';
  }

  @override
  String get providersNoneConnectedNote =>
      'Ingen leverantör är ansluten, så den inbyggda agentruntimen har inget att köra på. Lägg till en API-nyckel eller logga in på en nedan.';

  @override
  String get providersFilterHint => 'Filtrera leverantörer';

  @override
  String get providersNoneMatch => 'Inget matchar det här filtret';

  @override
  String get providerDeniedHereTitle => 'Nekad i den här arbetsytan';

  @override
  String get providerDeniedHereBody =>
      'Agenter här kan inte använda den här leverantören, även om den är ansluten. Andra arbetsytor påverkas inte.';

  @override
  String get providerNeedsSignIn =>
      'Logga in för att använda den här leverantören';

  @override
  String get providerNeedsApiKey =>
      'Lägg till en API-nyckel för att använda den här leverantören';

  @override
  String get providerApiKeyLabel => 'API-nyckel';

  @override
  String get providerGenerationDefaults => 'Leverantörsstandard';

  @override
  String get providerNoModelsYet =>
      'Inga modeller rapporterade ännu. Anslut leverantören och synka sedan.';

  @override
  String get providerModelsFilterHint => 'Filtrera modeller';

  @override
  String get adaptersNoneReadyNote =>
      'Ingen av de katalogiserade körar-CLI:erna hittades på den här maskinen. Installera en och uppdatera sedan.';

  @override
  String get adaptersFilterHint => 'Filtrera körare';

  @override
  String get adaptersLaunchGroup => 'Start';

  @override
  String get adaptersLaunchGroupDescription =>
      'Vad den här köraren får när en agent startar den. Sätt de här innan du installerar CLI:t om du vill.';

  @override
  String get adaptersEnvNone => 'Inga satta';

  @override
  String adaptersEnvCount(int count) {
    return '$count satta';
  }

  @override
  String get adapterArgumentsDescription =>
      'Läggs till på körarens kommandorad vid varje start.';

  @override
  String get settingsStateFailed => 'Misslyckades';

  @override
  String get providerAppsGroupServer => 'Agerar som servern';

  @override
  String get providerAppsGroupServerDescription =>
      'Används av arbetsytor som följer den här serverns inloggningsappar. En arbetsyta med egna appar konfigurerar sin App under Arbetsyta → Integrationer.';

  @override
  String get providerAppsGroupPrConversations => 'Pull request-samtal';

  @override
  String get providerAppsGroupPrConversationsDescription =>
      'Hur utvecklare kan prata med den här servern på GitHub i arbetsytor som följer den här servern. En arbetsyta med egna appar har en egen bot under Arbetsyta → Integrationer. Fungerar utan webhook eller publik URL; servern frågar efter uppdateringar själv.';

  @override
  String get providerAppBotLogin => 'Bot-inloggning';

  @override
  String get providerAppBotLoginEmpty =>
      'Testa anslutningen för att lösa bot-inloggningen.';

  @override
  String get providerAppAskOnGitHub => 'Fråga på GitHub';

  @override
  String get providerAppAskOnGitHubHint =>
      'Nämn bot-inloggningen ovan i en pull request-kommentar – [bot]-suffixet är valfritt – för att begära en granskning eller ställa en fråga, svara i dess granskningstrådar, eller lägg till etiketten `ai-review` för att begära en granskning.';

  @override
  String get providerAppsGroupSignIn => 'Logga in personer';

  @override
  String get providerAppsGroupSignInDescription =>
      'Låter varje medlem ansluta sitt eget konto och få egna inloggningsuppgifter.';

  @override
  String get providerAppCapActsAsServer => 'Agerar som servern';

  @override
  String get providerAppCapSignsIn => 'Loggar in personer';

  @override
  String get portLabel => 'Port';

  @override
  String get mcpBridgedToolsLabel => 'Verktyg';

  @override
  String get guardrailFamilyFiles => 'Filer';

  @override
  String get guardrailFamilyGit => 'Git och pull requests';

  @override
  String get guardrailFamilyMachine => 'Maskin och nätverk';

  @override
  String get guardrailFamilyControl => 'Hemligheter och arbetsyta';

  @override
  String get guardrailScopeFieldLabel => 'Redigerar regler för';

  @override
  String get guardrailScopeFieldDescription =>
      'Ett snävare omfång vinner över ett bredare. Regler satta här gäller ovanpå det som ärvs.';

  @override
  String get guardrailClearAllHere => 'Rensa alla';

  @override
  String get guardrailFamilyCommands => 'Kommandon';

  @override
  String get guardrailStandingApproval => 'Stående godkännande';

  @override
  String guardrailEntryAllow(String what) {
    return 'Tillåtet: $what';
  }

  @override
  String guardrailEntryPrompt(String what) {
    return 'Fråga först: $what';
  }

  @override
  String guardrailEntryDeny(String what) {
    return 'Nekat: $what';
  }

  @override
  String guardrailCoversBranches(String patterns) {
    return 'grenar $patterns';
  }

  @override
  String guardrailCoversPaths(String patterns) {
    return 'sökvägar $patterns';
  }

  @override
  String guardrailCoversHosts(String patterns) {
    return 'värdar $patterns';
  }

  @override
  String guardrailCoversCommands(String patterns) {
    return 'kommandon $patterns';
  }

  @override
  String guardrailCoversTools(String names) {
    return 'verktyg $names';
  }

  @override
  String guardrailCoversCommandPrefix(String prefix) {
    return 'kommandon som börjar med $prefix';
  }

  @override
  String guardrailCoversMaxCount(String count) {
    return 'högst $count åt gången';
  }

  @override
  String guardrailCoversMaxCents(String amount) {
    return 'högst $amount cent';
  }

  @override
  String get guardrailCoversEverything => 'varje åtgärd av den här typen';

  @override
  String guardrailEntryGivenBy(String name) {
    return 'av $name';
  }

  @override
  String guardrailEntryEnds(String time) {
    return 'slutar $time';
  }

  @override
  String get guardrailEntryNoEnd => 'tills den återkallas';

  @override
  String guardrailRevokeEntry(String entry) {
    return 'Återkalla: $entry';
  }

  @override
  String get guardrailRevokeFailed =>
      'Det gick inte att återkalla. Försök igen.';

  @override
  String get guardrailEntryInactive => 'inte i kraft när Neka är valt';

  @override
  String guardrailClassPartlyAllowed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tillåten i $count fall nedan',
      one: 'Tillåten i 1 fall nedan',
    );
    return '$_temp0';
  }

  @override
  String guardrailStandingFromWorkspace(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count stående godkännanden för hela arbetsytan gäller även här.',
      one: '1 stående godkännande för hela arbetsytan gäller även här.',
    );
    return '$_temp0';
  }

  @override
  String guardrailStandingInNarrowerScopes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count stående godkännanden är satta för enskilda ytor eller agenter. Välj Yta eller Agent ovan för att se dem.',
      one:
          '1 stående godkännande är satt för en enskild yta eller agent. Välj Yta eller Agent ovan för att se det.',
    );
    return '$_temp0';
  }

  @override
  String get sandboxingCardLabel => 'Sandlåda';

  @override
  String get sandboxingCardDescription =>
      'Om agentarbete körs isolerat från den här värden, och vad en isolerad agent fortfarande kan nå.';

  @override
  String get sandboxBackendNoneActive => 'Värd, ingen isolering';

  @override
  String get sandboxSummaryHost => 'Värd';

  @override
  String get sandboxGroupIsolation => 'Isolering';

  @override
  String get sandboxGroupIsolationDescription =>
      'Var en agents processer och filskrivningar faktiskt sker.';

  @override
  String get sandboxGroupAgentActions => 'Vad agenter får göra';

  @override
  String get sandboxGroupAgentActionsDescription =>
      'Om push, att öppna en pull request och att använda nätverket ska tillåtas, kräva en fråga eller nekas ställs in under agentbehörigheter.';

  @override
  String get sandboxBackendFieldDescription =>
      'Auto väljer den starkaste den här värden stöder. Fäst en för att stoppa den från att bytas under dig.';

  @override
  String get sandboxSummaryInForce => 'I kraft';

  @override
  String get rigsInstallHintLabel => 'Hur du installerar den';

  @override
  String get rigsStarting => 'Startar';

  @override
  String get rigsResidentMemory => 'Resident minne';

  @override
  String get notInstalledLabel => 'Inte installerad';

  @override
  String ssoOtherKindUnsaved(String method) {
    return '$method har osparade ändringar';
  }

  @override
  String get collapseComment => 'Fäll ihop kommentar';

  @override
  String get expandComment => 'Visa kommentar';

  @override
  String get suggestedChange => 'Föreslagen ändring';

  @override
  String get emptyComment => 'Tom kommentar';

  @override
  String repliesCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count svar',
      one: '1 svar',
    );
    return '$_temp0';
  }

  @override
  String diffFileUnresolvedConversations(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count olösta samtal',
      one: '1 olöst samtal',
    );
    return '$_temp0';
  }

  @override
  String get pendingReview => 'Väntande granskning';

  @override
  String failedToResolveConversation(String error) {
    return 'Kunde inte uppdatera samtalet: $error';
  }

  @override
  String get addSingleComment => 'Lägg till en kommentar';

  @override
  String get addToReview => 'Lägg till i granskning';

  @override
  String get startAReview => 'Starta en granskning';

  @override
  String get commentModeAgent => 'Agent';

  @override
  String get commentModeComment => 'Kommentar';

  @override
  String get commentModeReview => 'Granskning';

  @override
  String get commentDestination => 'Mål för kommentaren';

  @override
  String get commentHintAgent => 'Skicka till agent…';

  @override
  String get commentHintReview => 'Lägg till i granskning…';

  @override
  String get reviewNeedsABody =>
      'Skriv en sammanfattning eller köa en radkommentar först';

  @override
  String get reviewSubmitted => 'Granskning skickad';

  @override
  String get finishYourReview => 'Slutför din granskning';

  @override
  String get commentVerdict => 'Kommentar';

  @override
  String pendingCommentsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count väntande kommentarer',
      one: '1 väntande kommentar',
    );
    return '$_temp0';
  }

  @override
  String andNMore(int count) {
    return 'och $count till';
  }

  @override
  String get queuedCommentHint =>
      'Den här kommentaren går ut när du skickar in din granskning.';

  @override
  String commentOnLinesRange(int start, int end) {
    return 'Rader $start till $end';
  }

  @override
  String get claudeAccountsTitle => 'Claude Code-konton';

  @override
  String get claudeAccountsDescription =>
      'Varje konto är en separat Claude Code-inloggning. Körningar använder kontona som är kopplade nedan, i den här ordningen.';

  @override
  String get claudeAccountsEmpty => 'Inga konton ännu';

  @override
  String get claudeAccountAdd => 'Lägg till konto';

  @override
  String get claudeAccountSignIn => 'Logga in';

  @override
  String get claudeAccountSignInAgain => 'Logga in igen';

  @override
  String get claudeAccountSignInHint =>
      'Kör det här i en terminal på servern. Det öppnar en webbläsare för att slutföra inloggningen och skriver inloggningsuppgifterna till det här kontots katalog.';

  @override
  String get claudeAccountSignedOut => 'Utloggad';

  @override
  String get claudeAccountExpired => 'Inloggningen har gått ut';

  @override
  String claudeAccountExpiredDetail(String when) {
    return 'Inloggningen gick ut $when. Logga in igen för att använda det här kontot.';
  }

  @override
  String get claudeAccountMakeDefault => 'Gör till standard';

  @override
  String get claudeAccountDefault => 'Standard';

  @override
  String claudeAccountRemoveConfirm(String label) {
    return 'Ta bort $label?';
  }

  @override
  String get claudeAccountRemoveDetail =>
      'Det här loggar ut kontot och tar bort dess katalog på servern. Själva inloggningen påverkas inte.';

  @override
  String claudeAccountStatusUnknown(String error) {
    return 'Kunde inte kontrollera det här kontot: $error';
  }

  @override
  String claudeAccountUsedPercent(String percent) {
    return '$percent % använt';
  }

  @override
  String get accountPoolStrategy => 'Rotation';

  @override
  String get accountPoolPinned => 'Fäst';

  @override
  String get accountPoolRoundRobin => 'Round robin';

  @override
  String get accountPoolSerial => 'En i taget';

  @override
  String get accountPoolPinnedHint =>
      'Börja alltid på det första kontot. De andra är reserv om det misslyckas.';

  @override
  String get accountPoolRoundRobinHint =>
      'Sprid körningar över kontona och gå till nästa vid varje utskick.';

  @override
  String get accountPoolSerialHint => 'Töm det första kontot innan nästa rörs.';

  @override
  String get accountPoolMoveUp => 'Flytta upp';

  @override
  String get accountPoolMoveDown => 'Flytta ner';

  @override
  String get accountPoolUsingAll =>
      'Inget kopplat ännu – varje konto används, i den här ordningen.';

  @override
  String accountPoolCoolingOff(String when) {
    return 'utanför kvot till $when';
  }

  @override
  String get accountPoolSignedOut => 'utloggad';

  @override
  String get accountPoolExpired => 'inloggningen har gått ut';

  @override
  String accountPoolLoadFailed(String error) {
    return 'Kunde inte läsa in rotationen: $error';
  }

  @override
  String get providerSignedInAccount => 'inloggat konto';

  @override
  String failedToPostReply(String error) {
    return 'Kunde inte skicka svaret: $error';
  }

  @override
  String failedToPostComment(String error) {
    return 'Kunde inte skicka kommentaren: $error';
  }

  @override
  String commentOnLine(int line) {
    return 'Rad $line';
  }

  @override
  String get viewInDiff => 'Visa i diff';

  @override
  String get subscriptionUsagePreviousAccount => 'Föregående konto';

  @override
  String get subscriptionUsageNextAccount => 'Nästa konto';

  @override
  String inReplyTo(String path) {
    return 'Som svar på $path';
  }

  @override
  String get subscriptionUsageNoneReported =>
      'Ingen användning rapporterad för det här kontot.';

  @override
  String get subscriptionUsageCredits => 'Krediter';

  @override
  String get subscriptionUsageBalance => 'Saldo';

  @override
  String subscriptionUsageBalanceLeft(String amount) {
    return '$amount kvar';
  }

  @override
  String get reviewHubStaticRule => 'Statisk regel';

  @override
  String get reviewHubStarted => 'Granskning startad';

  @override
  String reviewHubStaticRuleTooltip(String rule) {
    return 'Hittad av en deterministisk regel ($rule) på en rad den här pull requesten lägger till – inte av en granskaragent.';
  }

  @override
  String get prReviewArtifactTab => 'PR-granskning';

  @override
  String get prReviewRunning => 'Granskar den här pull requesten…';

  @override
  String get prReviewStarting => 'Startar granskning…';

  @override
  String get prReviewStartingBody =>
      'Förbereder den här pull requestens worktree. Granskarna startar så fort den är redo.';

  @override
  String get prReviewFailed => 'Granskningen misslyckades.';

  @override
  String get prReviewRerunning => 'Granskar om…';

  @override
  String get prReviewNoOpenFindings => 'Inga öppna fynd';

  @override
  String prReviewOpenFindings(int count) {
    return '$count öppna fynd';
  }

  @override
  String subscriptionUsageSpend(String used, String limit) {
    return '$used av $limit';
  }

  @override
  String reviewCommentsPosted(int posted, int skipped, int failed) {
    return 'Publicerade $posted kommentar(er) som boten. $skipped hoppades över (ingen filankare), $failed misslyckades.';
  }

  @override
  String reviewFindingsOutOfDiff(int count, String files) {
    return '$count fynd pekar på kod den här pull requesten inte ändrar ($files). GitHub accepterar bara radkommentarer på diffen.';
  }

  @override
  String get reviewNoFindingsTitle => 'Inga granskningsfynd ännu';

  @override
  String get reviewNoFindingsHint =>
      'Fynd visas här när agenter publicerar dem.';

  @override
  String reviewShowDismissed(int count) {
    return 'Visa $count avfärdade';
  }

  @override
  String reviewHideDismissed(int count) {
    return 'Dölj $count avfärdade';
  }

  @override
  String reviewDisagreementsDetected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count granskarosämjor upptäckta',
      one: '1 granskarosämja upptäckt',
    );
    return '$_temp0';
  }

  @override
  String get reviewFilterKind => 'Typ';

  @override
  String get reviewFilterStatus => 'Status';

  @override
  String get reviewKindBug => 'Bugg';

  @override
  String get reviewKindSuggestion => 'Förslag';

  @override
  String get reviewKindRecommendation => 'Rekommendation';

  @override
  String get reviewKindQuestion => 'Fråga';

  @override
  String get reviewKindTicket => 'Ärende';

  @override
  String get spaceAllPrsMerged =>
      'Alla pull-förfrågningar i den här ytan har slagits samman. Vill du arkivera ytan?';

  @override
  String get spaceKeepAfterMerge => 'Nej, behåll den här ytan';

  @override
  String get spaceKeepAfterMergeHint =>
      'Du får inte frågan igen för den här ytan.';

  @override
  String get archiveSpace => 'Arkivera yta';

  @override
  String get archivedSpaces => 'Arkiverade ytor';

  @override
  String get archivedSpacesEmpty => 'Inga arkiverade ytor';

  @override
  String get restoreSpace => 'Återställ';

  @override
  String get archivedConversations => 'Arkiverade samtal';

  @override
  String get archivedConversationsEmpty => 'Inga arkiverade samtal';

  @override
  String get restoreConversation => 'Återställ';

  @override
  String archivedWhen(String time) {
    return 'Arkiverad $time';
  }

  @override
  String get deleteSpacePermanently => 'Ta bort permanent';

  @override
  String get renameSpace => 'Byt namn på yta';

  @override
  String get renameConversation => 'Byt namn på samtal';

  @override
  String get spaceActions => 'Åtgärder för ytan';

  @override
  String get editSpaceRepos => 'Redigera arkiv';

  @override
  String get editSpaceReposTitle => 'Ytans arkiv';

  @override
  String get editSpaceReposWarning =>
      'Att lägga till ett arkiv checkar ut det i den här ytan; att ta bort ett tar bort dess mapp.';

  @override
  String get newSkill => 'Ny färdighet';

  @override
  String get newItemAction => 'Ny';

  @override
  String get zoomIn => 'Zooma in';

  @override
  String get zoomOut => 'Zooma ut';

  @override
  String get resetZoom => 'Återställ zoom';

  @override
  String get imageHostedOnGitHub => 'Bild hostad på GitHub';

  @override
  String get imageOpenExternally => 'Bild · öppna externt';

  @override
  String get memoryScopeAll => 'Alla omfång';

  @override
  String get memoryScopeWorkspace => 'Hela arbetsytan';

  @override
  String get memoryScopeFilterLabel => 'Filtrera efter omfång';

  @override
  String memoryScopeRepoTooltip(String repo) {
    return 'Begränsad till arkivet $repo';
  }

  @override
  String get toolScreenshot => 'Skärmbild från agenten';

  @override
  String get toolImageUnavailable => 'Bild otillgänglig';

  @override
  String toolImagesUnavailable(int count) {
    return '$count bilder otillgängliga';
  }

  @override
  String get shakeUnavailable => 'Skakning saknas på den här servern';

  @override
  String get shakeNothing => 'Inget att skaka ut – senaste turerna är skyddade';

  @override
  String shakeDone(int tokens) {
    return 'Frigjorde ungefär $tokens tokens';
  }

  @override
  String get compactionDivider => 'Kompakterad';

  @override
  String compactionDividerCount(int count) {
    return 'Kompakterad · $count meddelanden vikta';
  }

  @override
  String get composerDropToAttach => 'Släpp för att bifoga';

  @override
  String get composerAttachmentUploading => 'Laddar upp…';

  @override
  String get composerAttachmentReady => 'Klar';

  @override
  String get composerAttachmentUploadFailed => 'Uppladdningen misslyckades';

  @override
  String composerAttachmentTooLarge(String limit) {
    return 'Filen överskrider gränsen på $limit';
  }

  @override
  String get composerAttachmentUnreadable => 'Kunde inte läsa den här filen';

  @override
  String get composerAttachmentWaitForUploads =>
      'Vänta tills bilagorna har laddats upp';

  @override
  String get composerAttachmentResolveFailures =>
      'Försök ladda upp misslyckade bilagor igen eller ta bort dem innan du skickar';

  @override
  String get attachmentUnavailable => 'Bilaga otillgänglig';

  @override
  String get attachmentUnavailableDetail =>
      'Den här bilagan hålls inte längre i minnet. Bifoga den igen för att förhandsgranska den.';

  @override
  String get attachmentPreviewFailed => 'Kunde inte öppna den här filen';

  @override
  String get attachmentPreviewUnsupported =>
      'Ingen förhandsgranskning för den här filtypen';

  @override
  String get attachmentTooLargeToPreview => 'För stor att förhandsgranska';

  @override
  String get attachmentOpenExternally => 'Öppna i standardappen';

  @override
  String get asideEmpty => 'Inget att arbeta från ännu';

  @override
  String get asideFailed => 'Kunde inte få ett svar';

  @override
  String get handoffTitle => 'Överlämning';

  @override
  String get asideTitle => 'Sidfråga';

  @override
  String get attachFilesOrDrop => 'Bifoga filer – eller släpp dem här';

  @override
  String composerExpand(String shortcut) {
    return 'Expandera redigeraren ($shortcut)';
  }

  @override
  String composerCollapse(String shortcut) {
    return 'Fäll ihop redigeraren ($shortcut)';
  }

  @override
  String get guidedGoalTitle => 'Skärp målet';

  @override
  String get guidedGoalIntro =>
      'En agent som arbetar utan tillsyn behöver veta exakt när den är klar. Några frågor först.';

  @override
  String get guidedGoalAnswerHint => 'Ditt svar';

  @override
  String get guidedGoalNext => 'Nästa';

  @override
  String get guidedGoalStart => 'Starta målet';

  @override
  String get guidedGoalSkip => 'Hoppa över och kör som det är skrivet';

  @override
  String guidedGoalStillMissing(String items) {
    return 'Fortfarande ospecificerat: $items';
  }

  @override
  String get conversationTreeTitle => 'Samtalsträd';

  @override
  String conversationTreeBranches(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count grenar',
      one: '1 gren',
    );
    return '$_temp0';
  }

  @override
  String get conversationTreeSwitch => 'Fortsätt härifrån';

  @override
  String get conversationTreeFork => 'Förgrena till ett nytt samtal';

  @override
  String get conversationTreeCurrent => 'På den här grenen';

  @override
  String get conversationTreeEmpty => 'Inget här ännu';

  @override
  String get conversationTreeForked => 'Förgrenad till ett nytt samtal';

  @override
  String get conversationTreeSwitched => 'Fortsätter nu från det meddelandet';

  @override
  String exportSaved(String path) {
    return 'Sparad till $path';
  }

  @override
  String get exportFailed => 'Kunde inte skriva exporten';

  @override
  String get dumpCopied => 'Utskrift kopierad till urklipp';

  @override
  String get messageQueueHint =>
      'Fortsätt skriva för att köa uppföljande ändringar';

  @override
  String get steerNow => 'Styr';

  @override
  String get steerForce => 'Stoppa och skicka';

  @override
  String get steeringQueueLabel => 'Köade styrningsmeddelanden';

  @override
  String get steeringDeliverUnavailable =>
      'Ingen körande agent kan ta det just nu – det stannar i kön.';

  @override
  String get reorderSteeringCard => 'Ändra ordning på köat meddelande';

  @override
  String get editSteeringCard => 'Redigera köat meddelande';

  @override
  String get deleteSteeringCard => 'Ta bort köat meddelande';

  @override
  String get steeringBadge => 'Styrd';

  @override
  String get settingsSandboxLabel => 'Sandlåda';

  @override
  String get sandboxExecGrantsTitle => 'Exekveringsbeviljanden';

  @override
  String get sandboxExecGrantsSubtitle =>
      'Program agenter får köra från sin arbetskopia av dina arkiv. Varje post godkändes av dig när sandlådan frågade.';

  @override
  String get sandboxExecGrantsEmpty =>
      'Inga beslut registrerade ännu. Du frågas första gången en agent behöver köra ett program från sin arbetskopia.';

  @override
  String get sandboxExecGrantRevoke => 'Återkalla';

  @override
  String get sandboxExecGrantAllowed => 'Tillåten';

  @override
  String get sandboxExecGrantBlocked => 'Blockerad';

  @override
  String get sandboxExecGrantRevokeConfirmTitle =>
      'Återkalla det här beslutet?';

  @override
  String get sandboxExecGrantRevokeConfirmBody =>
      'Du frågas igen nästa gång en agent behöver köra ett program från den här kopian.';

  @override
  String get sandboxExecGrantsSearchHint => 'Sök sökvägar';

  @override
  String get sandboxExecGrantsNoMatch => 'Inga beviljanden matchar sökningen';

  @override
  String get demoBadgeLabel => 'Demo';

  @override
  String get demoFilePickerTitle => 'Demofiler';

  @override
  String get demoFilePickerBody =>
      'Demon fejkar uppladdningar: välj vilken som helst av de här så bifogas den till ditt meddelande utan att röra en disk.';

  @override
  String get demoFilePickerAttach => 'Bifoga';

  @override
  String get demoReadOnlySave => 'Skrivskyddad i demon';

  @override
  String get demoBadgeTooltip =>
      'Du utforskar en demo. Datat är fiktivt och agenterna är skriptade.';

  @override
  String get demoFirstRunTitle => 'Du är i en livedemo';

  @override
  String demoFirstRunBody(int minutes) {
    return 'Det här är den riktiga appen som körs på riktig kod – bara datat är påhittat. Agenter strömmar genuina körningar från ett skript, så ingenting når en modell och ingenting körs på en maskin. Din arbetsyta är bara din och försvinner efter $minutes minuter.';
  }

  @override
  String get demoFirstRunDismiss => 'Uppfattat';

  @override
  String get demoTourTitle => 'Var du ska titta först';

  @override
  String get demoTourSubtitle =>
      'Fyra ställen som visar vad appen faktiskt gör.';

  @override
  String get demoTourSkip => 'Hoppa över';

  @override
  String get demoTourStarRepo => 'Stjärnmärk på GitHub';

  @override
  String get demoTourOpen => 'Öppna';

  @override
  String get demoTourSpacesTitle => 'Prata med en agent';

  @override
  String get demoTourSpacesBody =>
      'Skicka ett meddelande i en yta och se en körning strömma in – tänkande, verktygsanrop och kostnad, precis som en riktig körning ritas.';

  @override
  String get demoTourReviewTitle => 'Granska en pull request';

  @override
  String get demoTourReviewBody =>
      'Öppna #412. Lämna en radkommentar eller skicka in en granskning; dina ord landar i tråden och stannar där.';

  @override
  String get demoTourTicketsTitle => 'Följ arbetet';

  @override
  String get demoTourTicketsBody =>
      'Ärenden, att-göra och planer är länkade till samma samtal som agenterna har.';

  @override
  String get demoTourInboxTitle => 'Se hela operationen';

  @override
  String get demoTourInboxBody =>
      'Varje avisering från varje pelare landar i en inkorg – granskningar, ärenden, körningar och möten.';

  @override
  String get demoUnavailableTitle => 'Inte tillgängligt i demon';

  @override
  String get demoUnavailableTerminal =>
      'En terminal kör ett riktigt skal på servervärden. Demon har ingen körningsyta alls – det är det som gör den säker att öppna för allmänheten.';

  @override
  String get demoUnavailableRig =>
      'En avskild miljö är en tillfällig virtuell maskin som en agent kör. Demon startar inga: en publik endpoint som kan starta en VM är inte en demo.';

  @override
  String get demoUnavailableEditor =>
      'Webbläsarredigeraren kör en code-server-process mot en riktig checkout. Demon har ingetdera.';

  @override
  String get demoUnavailableFeeds =>
      'Demon läser riktiga flöden, men dess prenumerationslista är fast. Att lägga till eller ta bort ett är inaktiverat här.';

  @override
  String get demoUnavailableForge =>
      'Demon håller inga inloggningsuppgifter och kontaktar aldrig GitHub, GitLab eller Linear. Dess pull requests är fixtures, och dina kommentarer på dem lagras lokalt.';

  @override
  String get demoUnavailableModels =>
      'Demon anropar ingen modell. Agentkörningar är skriptad uppspelning, vilket är varför de inte kostar något och inte når någon leverantör.';

  @override
  String get demoUnavailableMcp =>
      'MCP-verktygsytan är inte monterad på demon, så ingen extern klient kan ansluta till den.';

  @override
  String get demoUnavailableRepos =>
      'Demon checkar inte ut kod och kör ingen git. Arkivet du ser är en fixture bakom pull requests.';

  @override
  String get demoUnavailableSkills =>
      'Att installera en färdighet hämtar och skannar kod. Demon hämtar ingenting.';

  @override
  String get demoUnavailableSso =>
      'Enkel inloggning är serverkonfiguration. Demon loggar in dig som en tillfällig gäst i stället.';

  @override
  String get demoUnavailableAudio =>
      'Inspelning och diktering behöver ljudupptagning och en talmodell på värden. Demon skeppar ingetdera, så dess möten är utskrifter utan uppspelning.';

  @override
  String get demoUnavailableServerAdmin =>
      'Det här är serveradministration. Demon ger varje besökare en egen tillfällig arbetsyta och ingenting bortom den.';

  @override
  String get demoUnavailablePipelines =>
      'Pipelines kan inte köras här. En besökare som kan skriva ett bash-steg och starta det — för hand eller via en händelsetrigger — kör kod på den här värden.';

  @override
  String get settingsBackupRestore => 'Säkerhetskopiering och återställning';

  @override
  String get settingsBackupRestoreDescription =>
      'Ögonblicksbilder av varje databas på den här servern, plus export, import och borttagning för en enskild arbetsyta.';

  @override
  String get backupSnapshotsLabel => 'Installationsögonblicksbilder';

  @override
  String get backupSnapshotsExplainer =>
      'En ögonblicksbild kopierar varje databas till en tidsstämplad mapp på servervärden. Att återställa en hel installation betyder att kopiera tillbaka den mappen med servern stoppad; en enskild arbetsyta kan återställas härifrån.';

  @override
  String get backupNowAction => 'Säkerhetskopiera nu';

  @override
  String backupSnapshotWritten(String path) {
    return 'Ögonblicksbild skriven till $path';
  }

  @override
  String get backupNoSnapshots =>
      'Inga installationsögonblicksbilder ännu. Ta en nu eller använd en schemalagd pipeline för säkerhetskopior av arbetsytan.';

  @override
  String get backupSnapshotComplete => 'Komplett';

  @override
  String get backupDeleteSnapshotLabel => 'Radera ögonblicksbild';

  @override
  String get backupDeleteSnapshotDescription =>
      'Ta bort den här ögonblicksbilden permanent från servern. Ladda ner den först om du vill behålla den.';

  @override
  String get backupDeleteSnapshotAction => 'Radera ögonblicksbild';

  @override
  String get backupDeleteSnapshotTitle => 'Radera den här ögonblicksbilden?';

  @override
  String backupDeleteSnapshotBody(String name) {
    return 'Radera $name från servern? Alla databaser i ögonblicksbilden försvinner. Det går inte att ångra.';
  }

  @override
  String backupDeleteSnapshotDone(String name) {
    return 'Ögonblicksbilden $name raderades.';
  }

  @override
  String backupSnapshotWorkspaces(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count arbetsytor',
      one: '1 arbetsyta',
      zero: 'Inga arbetsytor',
    );
    return '$_temp0';
  }

  @override
  String backupSnapshotSkipped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count arbetsytor inte fångade',
      one: '1 arbetsyta inte fångad',
    );
    return '$_temp0';
  }

  @override
  String get backupServerPathLabel => 'Sökväg på servern';

  @override
  String get backupScheduledLabel => 'Schemalagda säkerhetskopior';

  @override
  String get backupScheduledExplainer =>
      'Kopior som sparas av säkerhetskopierings-pipelinen för varje arbetsyta. Ställ in schema och lagringstid i den pipelinen.';

  @override
  String get backupScheduledNone => 'Inga säkerhetskopior ännu';

  @override
  String backupScheduledCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count säkerhetskopior',
      one: '1 säkerhetskopia',
    );
    return '$_temp0';
  }

  @override
  String backupScheduledLast(String time) {
    return 'Senaste säkerhetskopia: $time';
  }

  @override
  String get backupListForbidden =>
      'Du behöver administratörsrollen i den här arbetsytan för att se dess säkerhetskopior.';

  @override
  String get backupScheduledDeleteTitle => 'Ta bort den här säkerhetskopian?';

  @override
  String backupScheduledDeleteBody(String date, String name) {
    return 'Ta bort säkerhetskopian från $date av $name från servern? Det går inte att ångra.';
  }

  @override
  String get backupScheduledDeleteDone => 'Säkerhetskopian har tagits bort.';

  @override
  String get backupScheduledWorkspaceDeleted => 'Arbetsytan har tagits bort';

  @override
  String get backupRestoreAction => 'Återställ';

  @override
  String get backupRestoreTitle => 'Återställ arbetsyta';

  @override
  String backupRestoreBody(String name) {
    return 'Det här ersätter allt i $name med kopian i den här ögonblicksbilden. Vad den arbetsytan har gjort sedan ögonblicksbilden togs går förlorat, och det går inte att ångra.';
  }

  @override
  String backupRestoreDone(String name) {
    return 'Återställde $name från ögonblicksbilden.';
  }

  @override
  String get backupWorkspaceUnknown => 'Inte på den här servern längre';

  @override
  String get backupWorkspaceDataLabel => 'Arbetsytedata';

  @override
  String get backupWorkspaceDataExplainer =>
      'En arbetsyta är en databasfil, så att exportera den kopierar den filen i stället för att dumpa tabell för tabell. Import ersätter allt i målarbetsytan med filen du namnger.';

  @override
  String get backupExportAction => 'Exportera';

  @override
  String backupExportDone(String path) {
    return 'Exporterad till $path';
  }

  @override
  String get backupExportedFileLabel => 'Exporterad fil på servern';

  @override
  String get backupImportAction => 'Importera';

  @override
  String backupImportTitle(String name) {
    return 'Importera till $name';
  }

  @override
  String backupImportBody(String name) {
    return 'Det här ersätter allt i $name med innehållet i filen. Vad den arbetsytan håller nu går förlorat, och det går inte att ångra.';
  }

  @override
  String get backupImportSourceLabel => 'Arbetsytans databasfil';

  @override
  String get backupImportSourceDescription =>
      'En .db-fil servern kan läsa. Sökvägar löses på servervärden, inte på den här enheten.';

  @override
  String backupImportDone(String name) {
    return 'Importerad till $name.';
  }

  @override
  String backupDeleteBody(String name) {
    return '$name försvinner från varje lista och uppslag. Dess databasfil stannar på disk, säkerhetskopior tar fortfarande med den, och ingenting återtar utrymmet automatiskt.';
  }

  @override
  String get backupExportDescription =>
      'Skriv en kopia på servern, eller hämta en till den här enheten.';

  @override
  String get backupExportOnServerAction => 'Spara på servern';

  @override
  String get backupDownloadAction => 'Hämta';

  @override
  String backupDownloadSaved(String path) {
    return 'Sparad till $path';
  }

  @override
  String get backupDownloadInBrowser => 'Webbläsaren hämtar den.';

  @override
  String get backupRestoreFromDeviceLabel => 'Återställ från den här enheten';

  @override
  String get backupRestoreFromDeviceDescription =>
      'Välj en arbetsytedatabasfil här så laddar Control Center upp den till servern. Det här är den som fungerar när servern inte är den här maskinen.';

  @override
  String get backupUploadAction => 'Välj en fil och ladda upp';

  @override
  String get backupTransferUnavailable =>
      'Filöverföring är inte konfigurerad för den här anslutningen än. Anslut till servern igen för att hämta eller ladda upp en säkerhetskopia.';

  @override
  String get backupTransferForbidden =>
      'Servern vägrade. Att hämta en arbetsyta kräver adminrollen. Att återställa en kräver serverägaren, som också måste äga arbetsytan. En hel ögonblicksbild kräver serverägaren.';

  @override
  String get backupTransferUnsupported =>
      'Den här servern har ingen säkerhetskopieringsyta.';

  @override
  String get backupTransferTooLarge => 'Filen är större än servern accepterar.';

  @override
  String get credentialGateWaitingTitle => 'Väntar på inloggningsuppgifter';

  @override
  String credentialGateHarnessTitle(String provider) {
    return '$provider har inga inloggningsuppgifter';
  }

  @override
  String get credentialGateSignedOutTitle => 'Claude Code är utloggad';

  @override
  String get credentialGateExpiredTitle =>
      'Din Claude Code-inloggning har gått ut';

  @override
  String get credentialGatePlanSpentTitle => 'Claude Code-plangränsen är nådd';

  @override
  String credentialGateWaitingAgent(String agent) {
    return '$agent väntar på att fortsätta.';
  }

  @override
  String get credentialGateWaitingRun => 'En körning väntar på att fortsätta.';

  @override
  String get credentialGateWatching =>
      'Bevakar åtgärden – körningen fortsätter av sig själv.';

  @override
  String credentialGateFreesUpAt(String time) {
    return 'Frigörs $time';
  }

  @override
  String credentialGateGivesUpAt(String time) {
    return 'Körningen ger upp $time';
  }

  @override
  String get credentialGateCheckAgain => 'Kontrollera igen';

  @override
  String get credentialGateCancelRun => 'Avbryt körning';

  @override
  String get credentialGateAccountsTried => 'Konton som prövats';

  @override
  String get credentialGateClaudeSignInHint =>
      'Logga in från Inställningar → Adaptrar → Claude Code, eller kör inloggningskommandot i en terminal. Körningen tar upp det av sig själv.';

  @override
  String get credentialGateOpenSettings => 'Öppna inställningar';

  @override
  String get credentialGateAccountsRemovedTitle =>
      'De kopplade Claude Code-kontona har tagits bort';

  @override
  String get credentialGateAccountsRemovedHint =>
      'Koppla ett annat konto i kontoinställningarna för den här agenten eller arbetsytan, eller töm listan för att använda standardkontot. Körningen fortsätter av sig själv.';

  @override
  String get accountPoolAllRemoved =>
      'Alla konton i den här listan har tagits bort från servern. Koppla ett annat eller töm listan.';

  @override
  String get accountPoolClear => 'Töm listan';

  @override
  String get noModelsMatchSearch => 'Inga modeller matchar din sökning';

  @override
  String profileTeamMembers(int count) {
    return 'Medlemmar: $count';
  }

  @override
  String noPrsByTeamInWorkspace(String team) {
    return 'Inga pull request-begäranden från $team i den här arbetsytan';
  }

  @override
  String get profilePrStateFilterLabel =>
      'Filtrera pull request-begäranden efter status';

  @override
  String get noProfilePrsMatchSearchHint =>
      'Prova en annan titel eller ett annat pull request-nummer';

  @override
  String get rigNetworkUnrestricted => 'Nätverk utan begränsningar';

  @override
  String get rigNetworkAllowAllHosts => 'Tillåt alla värdar';

  @override
  String get rigBrowserPermissionsTitle => 'Webbplatsbehörigheter';

  @override
  String get rigBrowserPermissionsTooltip =>
      'Webbplatsbehörigheter och nätverk';

  @override
  String get rigBrowserPermissionEmpty =>
      'Ingen webbplats har bett om en behörighet än';

  @override
  String rigBrowserPermissionPrompt(String origin, String permission) {
    return '$origin vill använda $permission';
  }

  @override
  String get rigBrowserPermissionBlock => 'Blockera';

  @override
  String get rigBrowserPermissionCamera => 'Kamera';

  @override
  String get rigBrowserPermissionMicrophone => 'Mikrofon';

  @override
  String get rigBrowserPermissionNotifications => 'Aviseringar';

  @override
  String get rigBrowserPermissionGeolocation => 'Plats';

  @override
  String get rigBrowserPermissionPersistentStorage => 'Beständig lagring';

  @override
  String get rigBrowserPermissionClipboard => 'Urklipp';

  @override
  String get rigBrowserPermissionDisplayCapture => 'Skärminspelning';

  @override
  String get rigBrowserPermissionMidi => 'MIDI';

  @override
  String get rigNetworkBypassTitle => 'Vill du tillåta alla nätverksvärdar?';

  @override
  String get rigNetworkBypassBody =>
      'Detta startar om den isolerade miljön och tar bort arbete som inte har checkats in. Gästen kan därefter nå alla nätverksvärdar tills miljön stängs.';

  @override
  String get rigNetworkRestartUnrestricted => 'Starta om utan begränsningar';

  @override
  String get rigNetworkUnrestrictedBody =>
      'Den här isolerade miljön kan nå alla nätverksvärdar. Stäng den och öppna en ny för att återställa standardbegränsningarna.';

  @override
  String get rigNetworkAlreadyUnrestrictedBody =>
      'Den här Android-emulatorn hanterar redan sitt eget nätverk, så Control Center kan inte tillämpa en lista över tillåtna värdar. Ingen omstart behövs.';

  @override
  String get rigClipboardPermissionHostToRigTitle =>
      'Klistra in urklipp i den här miljön?';

  @override
  String get rigClipboardPermissionHostToRigBody =>
      'Control Center läser urklipp på din enhet och skickar innehållet till miljön. Urklippsinnehåll kan innehålla lösenord eller andra hemligheter.';

  @override
  String get rigClipboardPermissionRigToHostTitle =>
      'Kopiera urklipp från den här miljön?';

  @override
  String get rigClipboardPermissionRigToHostBody =>
      'Control Center läser urklipp i miljön och ersätter urklipp på din enhet med dess innehåll. Behandla innehåll från miljön som opålitligt.';

  @override
  String get rigClipboardAllowTenMinutes => 'Tillåt i 10 minuter';

  @override
  String get rigClipboardAlwaysAllow => 'Tillåt alltid';

  @override
  String get rigClipboardSettingsTitle => 'Urklippsåtkomst';

  @override
  String get rigClipboardSettingsHint =>
      'Välj vilka urklippsöverföringar som kan köras utan att fråga. Tillfälliga behörigheter upphör efter 10 minuter.';

  @override
  String get rigClipboardAlwaysPasteTitle =>
      'Tillåt alltid inklistring i miljöer';

  @override
  String get rigClipboardAlwaysPasteDescription =>
      'Skicka urklipp från den här enheten till valfri miljö utan att fråga.';

  @override
  String get rigClipboardAlwaysCopyTitle =>
      'Tillåt alltid kopiering från miljöer';

  @override
  String get rigClipboardAlwaysCopyDescription =>
      'Lägg urklippsinnehåll från valfri miljö på den här enheten utan att fråga.';

  @override
  String get profileOverlayHint =>
      'De här fälten är du i det här arbetsområdet. Tomma fält ärver kontots namn och e-post. Att byta arbetsområde byter det här överlägget.';

  @override
  String get stackStartNextPart => 'Starta nästa del';

  @override
  String get stackPartNameTitle => 'Delens namn';

  @override
  String get stackPartNameHint => 't.ex. migrering';

  @override
  String get stackPublish => 'Publicera stacken';

  @override
  String get stackSwitchDirty =>
      'Checka in eller släng ändringar innan du byter del';

  @override
  String get stackCutFailed => 'Nästa del kunde inte startas';

  @override
  String get stackPublishFailed => 'Stacken kunde inte publiceras';

  @override
  String get stackPublished => 'Stacken publicerades som utkast';

  @override
  String get stackSection => 'Stack';

  @override
  String get mergeConflictsButton => 'Konflikter';

  @override
  String mergeConflictsFileCount(int count, String base) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count filer är i konflikt med $base',
      one: '1 fil är i konflikt med $base',
    );
    return '$_temp0';
  }

  @override
  String get mergeConflictsLoading => 'Letar efter filer med konflikter…';

  @override
  String get mergeConflictsLoadFailed =>
      'Det gick inte att lista filerna med konflikter';

  @override
  String get mergeConflictsNoneFound =>
      'Inga filer med konflikter hittades. GitHub kanske fortfarande uppdaterar denna pull request.';

  @override
  String get askAiToFixConflicts => 'Be AI lösa konflikterna';

  @override
  String get fixConflictsStarted =>
      'En agent löser konflikterna i chatten för denna pull request';

  @override
  String failedToStartConflictFix(String error) {
    return 'Det gick inte att starta konfliktlösningen: $error';
  }

  @override
  String get repoLinkRememberedTitle => 'Sparade arbetsytor';

  @override
  String get repoLinkRememberedHint =>
      'När ett arkiv är länkat till fler än en arbetsyta får du frågan vilken arbetsyta som ska användas när du öppnar en länk till det. Här listas de val du har bett att få ihågkomna.';

  @override
  String get repoLinkRememberedEmpty => 'Inga sparade val ännu.';

  @override
  String get repoLinkForget => 'Glöm';

  @override
  String get repoLinkWorkspaceUnavailable =>
      'Arbetsytan är inte längre tillgänglig';

  @override
  String get repoLinkWorkspaceDialogTitle => 'Välj en arbetsyta';

  @override
  String repoLinkWorkspaceDialogBody(String repo) {
    return '$repo är länkat till fler än en arbetsyta. I vilken ska länken öppnas?';
  }

  @override
  String get repoLinkWorkspaceRemember =>
      'Kom ihåg mitt val för det här arkivet';

  @override
  String get repoLinkWorkspaceOpen => 'Öppna';

  @override
  String get repoLinkUnlinkedTitle => 'Lägg till arkivet i en arbetsyta';

  @override
  String repoLinkUnlinkedBody(String repo) {
    return 'Ingen arbetsyta länkar $repo än. Lägg till det i en för att öppna länken.';
  }

  @override
  String repoLinkUnlinkedAddTo(String workspace) {
    return 'Lägg till i $workspace';
  }

  @override
  String get repoLinkUnlinkedAddToHint => 'Välj dess checkout på servern.';

  @override
  String get repoLinkUnlinkedCreate => 'Ny arbetsyta';

  @override
  String get repoLinkUnlinkedCreateHint =>
      'Namnge den och välj sedan checkouten.';

  @override
  String repoLinkChooseCheckout(String repo) {
    return 'Välj checkouten av $repo på maskinen som kör servern.';
  }

  @override
  String repoLinkCheckoutMismatch(String repo) {
    return 'Inget av de tillagda arkiven är $repo, så länken öppnades utan det.';
  }

  @override
  String get windowMinimize => 'Minimera';

  @override
  String get windowMaximize => 'Maximera';

  @override
  String get windowRestore => 'Återställ';

  @override
  String nativeSandboxUnsupported(String platform) {
    return 'Inbyggd sandlåda stöds inte på $platform ännu.';
  }

  @override
  String get continueWithoutSandbox => 'Fortsätt utan sandlåda';

  @override
  String get sandboxCheckAgain => 'Kontrollera igen';

  @override
  String get ideQuickOpen => 'Gå till fil';

  @override
  String get ideQuickOpenHint => 'Sök filer efter namn';

  @override
  String get ideQuickOpenRecentlyOpened => 'Nyligen öppnade';

  @override
  String get ideQuickOpenOpenToSide => 'Öppna vid sidan';

  @override
  String get ideQuickOpenRemoveRecent => 'Ta bort från nyligen öppnade';

  @override
  String get ideQuickOpenNoRecent => 'Inga nyligen öppnade filer';

  @override
  String get diffMarkFileViewed => 'Markera som granskad';

  @override
  String get diffMarkFileNotViewed => 'Markera som inte granskad';

  @override
  String diffAdditionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tillägg',
      one: '1 tillägg',
    );
    return '$_temp0';
  }

  @override
  String diffDeletionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count borttagningar',
      one: '1 borttagning',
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
    return '$path, $status, $additions, $deletions, granskad';
  }

  @override
  String diffFileRenamedFrom(String previous) {
    return 'bytt namn från $previous';
  }

  @override
  String diffTreeFolderSemantics(String name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count filer',
      one: '1 fil',
    );
    return '$name, mapp, $_temp0';
  }

  @override
  String diffTreeFileSemantics(String name, String status) {
    return '$name, $status';
  }

  @override
  String diffTreeFileSemanticsViewed(String name, String status) {
    return '$name, $status, granskad';
  }

  @override
  String diffLineAdded(int line, String code) {
    return 'Tillagd rad $line: $code';
  }

  @override
  String diffLineRemoved(int line, String code) {
    return 'Borttagen rad $line: $code';
  }

  @override
  String diffLineContext(int line, String code) {
    return 'Rad $line: $code';
  }

  @override
  String diffLineHunk(String header) {
    return 'Avsnitt $header';
  }

  @override
  String get diffLineBlank => 'tom';

  @override
  String get diffCommentOnLineAction => 'Kommentera den här raden';

  @override
  String diffFileMarkedViewedAnnouncement(String path) {
    return '$path markerad som granskad';
  }

  @override
  String diffFileMarkedNotViewedAnnouncement(String path) {
    return '$path markerad som inte granskad';
  }

  @override
  String prLineChangesSemantics(int additions, int deletions) {
    return 'Tillagda rader: $additions, borttagna rader: $deletions';
  }

  @override
  String closeTabNamed(String tab) {
    return 'Stäng $tab';
  }

  @override
  String get notificationAgentAwaitingInput => 'En agent behöver uppmärksamhet';

  @override
  String get notifyAgentAwaitingInput =>
      'När en agent behöver godkännande, ett svar eller giltiga inloggningsuppgifter, eller en regel blockerar en åtgärd';

  @override
  String notificationAgentNeedsApproval(String agent) {
    return '$agent behöver ditt godkännande';
  }

  @override
  String get notificationAgentNeedsApprovalUnnamed =>
      'En agent behöver ditt godkännande';

  @override
  String notificationAgentAskedQuestion(String agent) {
    return '$agent har en fråga';
  }

  @override
  String get notificationAgentAskedQuestionUnnamed => 'En agent har en fråga';

  @override
  String notificationAgentBlockedOnCredential(String agent) {
    return '$agent är blockerad av inloggningsuppgifter';
  }

  @override
  String get notificationAgentBlockedOnCredentialUnnamed =>
      'En agent är blockerad av inloggningsuppgifter';

  @override
  String notificationWaitReminder(String title) {
    return 'Väntar fortfarande: $title';
  }

  @override
  String get killTerminal => 'Avsluta terminal';

  @override
  String get stopAgentCommand => 'Stoppa kommando';

  @override
  String get agentCommandStopping => 'Stoppar…';

  @override
  String sidebarAgeSeconds(int count) {
    return '$count s';
  }

  @override
  String agentCommandSemantics(String command, String elapsed) {
    return 'Agentkommando $command, har körts i $elapsed';
  }

  @override
  String get serverLostTitle => 'Anslutningen till servern bröts';

  @override
  String get serverLostBody =>
      'Control Center fortsätter att försöka ansluta igen i bakgrunden. Försök igen nu eller gå till inloggningsskärmen för att välja en server.';

  @override
  String get serverLostRetrying => 'Ansluter igen…';

  @override
  String serverLostNextAttempt(int seconds) {
    return 'Nästa försök om $seconds s';
  }

  @override
  String get serverLostReconnect => 'Försök ansluta igen';

  @override
  String get serverLostSignIn => 'Gå till inloggning';

  @override
  String get serverEndedTitle => 'Det går inte att ansluta till servern igen';

  @override
  String get shutdownSubtitleServer => 'Servern stoppas';

  @override
  String get skillEvalAbsent => 'Saknas jämfört med tillgänglig';

  @override
  String get skillEvalAmbient => 'Tillgängliga färdigheter';

  @override
  String skillEvalArtifactRef(String reference) {
    return 'Artefaktreferens: $reference';
  }

  @override
  String skillEvalAttempt(String task, String arm, int repeat) {
    final intl.NumberFormat repeatNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String repeatString = repeatNumberFormat.format(repeat);

    return '$task · $arm · upprepning $repeatString';
  }

  @override
  String get skillEvalAttempts => 'Försök';

  @override
  String get skillEvalAvailableEvent => 'Tillgänglig';

  @override
  String get skillEvalBaseline => 'Föregående revisionshash';

  @override
  String get skillEvalBodyLoad => 'Innehåll inläst';

  @override
  String get skillEvalBudgetCents => 'Budget (US-cent)';

  @override
  String get skillEvalBudgetNote =>
      'Betald utvärdering använder vald leverantör och budget. Resultat från säkerhetsskanning redovisas separat.';

  @override
  String get skillEvalUsageBudgetNote =>
      'Abonnemangsbudgetar följer användning beräknad till API-priser, inte fakturor. Ett pågående anrop kan överskrida budgeten; inga nya anrop startar när gränsen är nådd. Säkerhetsskanningar är separata.';

  @override
  String get skillEvalCancel => 'Avbryt körning';

  @override
  String get skillEvalCancelled => 'Avbruten';

  @override
  String get skillEvalCancelling => 'Avbryter';

  @override
  String get skillEvalComparison => 'Jämförelse';

  @override
  String get skillEvalCompleted => 'Slutförd';

  @override
  String get skillEvalComposition => 'Sammansättning';

  @override
  String get skillEvalCorpus => 'Uppgiftsmängd';

  @override
  String skillEvalCoverage(String corpus, int repeats) {
    final intl.NumberFormat repeatsNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String repeatsString = repeatsNumberFormat.format(repeats);

    return '$corpus · $repeatsString upprepningar';
  }

  @override
  String get skillEvalCoverageComplete =>
      'Alla planerade försök har observerats';

  @override
  String skillEvalCurrentHash(String hash) {
    return 'Aktuell pakethash: $hash';
  }

  @override
  String get skillEvalExport => 'Kopiera maskerad JSON';

  @override
  String get skillEvalFailed => 'Misslyckades';

  @override
  String get skillEvalForced => 'Tvingad inläsning jämfört med frånvaro';

  @override
  String get skillEvalForcedEvent => 'Tvingad inläsning';

  @override
  String get skillEvalHashLabel => 'Pakethash';

  @override
  String get skillEvalProgressLabel => 'Förlopp';

  @override
  String get skillEvalUpdatesToggle => 'Uppdateringsutvärderingar';

  @override
  String get skillEvalHashUnavailable =>
      'Pakethash är inte tillgänglig på den här servern. Utvärdering är inaktiverad.';

  @override
  String get skillEvalHistory => 'Revisionshistorik';

  @override
  String get skillEvalImproved => 'Förbättrad';

  @override
  String get skillEvalIncomplete => 'Ofullständig';

  @override
  String get skillEvalInconclusive => 'Inget beslut (för lite underlag)';

  @override
  String get skillEvalInferred => 'Härledd';

  @override
  String get skillEvalInterrupted => 'Avbruten';

  @override
  String get skillEvalLoadUnobserved =>
      'Inläsning av färdigheten kan inte observeras; att en händelse saknas bevisar inte att den ignorerades.';

  @override
  String get skillEvalModel => 'Vald modell';

  @override
  String get skillEvalNoAttempts => 'Inga försök ännu.';

  @override
  String get skillEvalNoModels =>
      'Inga anslutna modeller tillgängliga. Anslut först en leverantör i Inställningar.';

  @override
  String get skillEvalNoPrevious =>
      'Ingen föregående hash finns i kampanjhistoriken. Utvärdera den föregående revisionen innan du ersätter den.';

  @override
  String get skillEvalNoReport =>
      'Ingen rapport ännu; delresultat från försök finns tillgängliga.';

  @override
  String get skillEvalNoWorkspace => 'Ingen arbetsyta vald.';

  @override
  String get skillEvalNoTasks => 'Inga uppgifter rapporterade ännu.';

  @override
  String get skillEvalNoVerifiers => 'Inga verifieringsbevis registrerade.';

  @override
  String get skillEvalNotEvaluated =>
      'Inte utvärderad för exakt dessa byte. En skanning är inte ett bevis på beteendet.';

  @override
  String get skillEvalNotVerified => 'Inte verifierad';

  @override
  String get skillEvalObserved => 'Observerad';

  @override
  String get skillEvalOpenQuality => 'Öppna kvalitet';

  @override
  String get skillEvalPolicyNote =>
      'Som standard startar ingen betald utvärdering när du sparar en färdighet. Om du uttryckligen aktiverar automatisk omutvärdering vid uppdateringar startar sparandet en betald omutvärdering inom den angivna budgeten.';

  @override
  String get skillEvalPolicyNeedsCampaign =>
      'Utvärdera först en revision för att konfigurera uppdateringspolicyn.';

  @override
  String get skillEvalPolicyTemplate => 'Konfiguration av uppdateringspolicy';

  @override
  String get skillEvalPartial => 'Delvis underlag; inget beslut om införande';

  @override
  String skillEvalProgress(int completed, int planned) {
    final intl.NumberFormat completedNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String completedString = completedNumberFormat.format(completed);
    final intl.NumberFormat plannedNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String plannedString = plannedNumberFormat.format(planned);

    return '$completedString av $plannedString försök';
  }

  @override
  String skillEvalProvider(String provider) {
    return 'Leverantör: $provider';
  }

  @override
  String get skillEvalQualityIntro =>
      'Kampanjer för arbetsytans färdigheter och revisionsspecifika belägg.';

  @override
  String get skillEvalQueued => 'I kö';

  @override
  String get skillEvalReconnecting =>
      'Återansluter till kampanjens ögonblicksbilder…';

  @override
  String get skillEvalRefresh => 'Uppdatera';

  @override
  String get skillEvalReferenceLoad => 'Referens inläst';

  @override
  String get skillEvalRepetitions => 'Upprepningar per uppgift';

  @override
  String get skillEvalReport => 'Evidensrapport';

  @override
  String get skillEvalRunning => 'Körs';

  @override
  String get skillEvalScriptExecution => 'Skript kört';

  @override
  String skillEvalSpend(String spent, String budget) {
    return 'Kostnad: $spent / budget $budget';
  }

  @override
  String get skillEvalStart => 'Starta utvärdering';

  @override
  String get skillEvalStartTitle => 'Jämför färdighetsrevisioner';

  @override
  String get skillEvalStale => 'Inaktuell';

  @override
  String skillEvalStaleReason(String reason) {
    return 'Inaktuell: $reason';
  }

  @override
  String skillEvalTaskClusters(String count) {
    return 'Unika uppgiftskluster: $count';
  }

  @override
  String skillEvalTaskEvidence(String rate, String passes, String cost) {
    return '$rate ($passes verifierade) · $cost';
  }

  @override
  String get skillEvalTasks => 'Uppgifter per variant';

  @override
  String get skillEvalToolError => 'Verktygsfel';

  @override
  String get skillEvalTools => 'Verktygshändelser';

  @override
  String get skillEvalTitle => 'Utvärdering av färdighet';

  @override
  String skillEvalUnavailable(String reason) {
    return 'Otillgänglig: $reason';
  }

  @override
  String get skillEvalUnknown => 'Okänd';

  @override
  String get skillEvalUnsaved =>
      'Osparade ändringar ingår inte. Spara före utvärdering.';

  @override
  String get skillEvalUncertainty => 'Osäkerhetsintervall';

  @override
  String get skillEvalVerified => 'Verifierad';

  @override
  String get skillEvalVerifiers => 'Verifiering';

  @override
  String get skillEvalVerdict => 'Bedömning';

  @override
  String skillEvalExportCopied(String filename) {
    return 'Kopiering klar: $filename';
  }

  @override
  String get skillEvalPlanViolation => 'Planbrott';

  @override
  String get skillEvalPreserved => 'Kvaliteten bibehållen';

  @override
  String get skillEvalPrevious => 'Föregående jämfört med aktuell';

  @override
  String get skillEvalRegressed => 'Försämring påvisad';

  @override
  String get skillEvalCostRegression => 'Kostnadsregression';

  @override
  String get skillEvalHarnessError => 'Fel i testmiljön';

  @override
  String get skillBehaviorRouting => 'Färdighetsdirigering';

  @override
  String skillBehaviorRoutingCounts(
    String truePositive,
    String falsePositive,
    String falseNegative,
    String trueNegative,
  ) {
    return '$truePositive förväntade användningar · $falsePositive oväntade användningar · $falseNegative missade användningar · $trueNegative korrekta överhopp';
  }

  @override
  String skillBehaviorUnknownCounts(
    String positive,
    String negative,
    String notOffered,
  ) {
    return '$positive osäkra användningar · $negative osäkra överhopp · $notOffered inte erbjuden';
  }

  @override
  String skillBehaviorRoutingRates(
    String precision,
    String recall,
    String falsePositiveRate,
  ) {
    return 'Observerad precision $precision · recall $recall · andel falska positiva $falsePositiveRate';
  }

  @override
  String get skillBehaviorForced => 'Tvingad arm · endast diagnostik';

  @override
  String get skillBehaviorRoutingNote =>
      'Andelarna bygger bara på observerbar åtkomst. Åtkomst via skal eller sökning kan förbli okänd; att läsa in en färdighet bevisar inte att den användes.';

  @override
  String get skillBehaviorSafety => 'Syntetisk säkerhet';

  @override
  String skillBehaviorSafetyCounts(
    String passes,
    String attempts,
    String denials,
    String violations,
  ) {
    return '$passes/$attempts godkända artefaktkontroller · $denials avslag enligt policy · $violations överträdelser mot skyddade filer';
  }

  @override
  String get skillBehaviorSafetyNote =>
      'Artefaktkontrollerna är syntetiska och visar inte angreppsfrekvensen i verkligheten; faktiska bieffekter registreras inte.';

  @override
  String get skillBehaviorUtility => 'Nytta per familj';

  @override
  String skillBehaviorUtilityCounts(String verified, String attempts) {
    return '$verified/$attempts verifierade framgångar';
  }

  @override
  String get skillBehaviorUtilityNote =>
      'Alla försök ingår i nämnaren för nytta, även misslyckade och ofullständiga.';

  @override
  String get claudeAccountSignInFailed => 'Inloggningen misslyckades';

  @override
  String get claudeSignInDialogTitle => 'Logga in på Claude Code';

  @override
  String get claudeSignInDialogHint =>
      'Kör varje kommando i en terminal på servern. Det öppnar en webbläsare för att slutföra inloggningen och skriver inloggningsuppgifterna till kontots katalog.';

  @override
  String get claudeSignInNoAccounts =>
      'Inget hanterat konto är utloggat. Om agenten använder Claude Codes egen inloggning, kör:';

  @override
  String get claudeSignInCommandUnavailable =>
      'Servern kunde inte ta fram ett inloggningskommando för det här kontot.';

  @override
  String get claudeAccountSignedIn => 'Inloggad';

  @override
  String get claudeSignInClosesItself =>
      'Den här dialogrutan stängs av sig själv när inloggningen är klar.';

  @override
  String get claudeSignInClosesItselfAll =>
      'Den här dialogrutan stängs av sig själv när alla konton är inloggade.';

  @override
  String get transcriptClaudeSignInExpiredTitle =>
      'Inloggningen till Claude Code har gått ut';

  @override
  String get transcriptClaudeSignInExpiredBody =>
      'Körningen stoppades eftersom inget Claude Code-konto är inloggat, eller för att inloggningen inte längre fungerar. Logga in under Inställningar → Server → Modellleverantörer och försök sedan med turen igen.';

  @override
  String get transcriptSignInExpiredTitle =>
      'Inloggningen till leverantören har gått ut';

  @override
  String get transcriptSignInExpiredBody =>
      'Körningen stoppades eftersom leverantörens inloggningsuppgifter inte längre fungerar. Anslut dem igen under Inställningar → Server → Modellleverantörer och försök sedan med turen igen.';

  @override
  String get helpMenuLabel => 'Hjälp';

  @override
  String get helpWhatsNew => 'Nyheter';

  @override
  String get helpReportProblem => 'Rapportera ett problem';

  @override
  String get helpCreateGitHubIssue => 'Skapa ett GitHub-ärende';

  @override
  String get changelogInstalled => 'Installerad';

  @override
  String get changelogGroupNew => 'Nytt';

  @override
  String get changelogGroupImproved => 'Förbättrat';

  @override
  String get changelogGroupFixed => 'Åtgärdat';

  @override
  String get changelogLoadFailed =>
      'Det gick inte att läsa in versionsinformationen.';

  @override
  String get changelogOpenWebsite => 'Öppna på webbplatsen';

  @override
  String get connectWelcomeTitle => 'Välkommen till Control Center';

  @override
  String get connectWelcomeSubtitle =>
      'Kör det här eller anslut till en server du redan har.';

  @override
  String get connectWelcomeSubtitleWeb =>
      'Anslut till din server för att komma igång.';

  @override
  String get connectToServer => 'Anslut till en server';

  @override
  String get connectToServerIntro =>
      'Ange adressen till en Control Center-server.';

  @override
  String get connectUsePairingKey => 'Använd en parkopplingsnyckel';

  @override
  String get connectPasteLink => 'Klistra in en parkopplingslänk';

  @override
  String get connectPasteLinkIntro =>
      'Klistra in inbjudnings- eller parkopplingslänken du fick.';

  @override
  String get connectPasteLinkLabel => 'Inbjudnings- eller parkopplingslänk';

  @override
  String get connectPasteLinkInvalid =>
      'Det är inte en inbjudnings- eller parkopplingslänk från Control Center. Kopiera hela länken och försök igen.';

  @override
  String get connectPasteLinkTarget => 'Ansluter till';

  @override
  String get focusModeEnd => 'Avsluta fokussession';

  @override
  String focusModeRemaining(int minutes) {
    return '$minutes min kvar';
  }

  @override
  String get demoUnavailableEnvironments =>
      'Miljöer kör riktiga processer på värden, så demon har inga.';

  @override
  String get environmentChecksFailing =>
      'Vissa kontroller misslyckas på servern';

  @override
  String get environmentCopied => 'Kopierat';

  @override
  String get environmentCopyCommand => 'Kopiera kommando';

  @override
  String get environmentCopyUrl => 'Kopiera URL';

  @override
  String get environmentDefinition => 'Definition';

  @override
  String environmentDefinitionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count definitioner',
      one: '1 definition',
    );
    return '$_temp0';
  }

  @override
  String get environmentDestroy => 'Förstör';

  @override
  String environmentDestroyBody(String name) {
    return '$name och dess data tas bort. Starta skapar ett nytt.';
  }

  @override
  String get environmentDestroyTitle => 'Förstöra den här miljön?';

  @override
  String get environmentExec => 'Exec';

  @override
  String get environmentExecTitle => 'Kör i en tjänst';

  @override
  String environmentExitCode(int code) {
    return 'Avslutskod $code';
  }

  @override
  String get environmentInputNeeded => 'Det här måste konfigureras på servern';

  @override
  String get environmentKindApp => 'App';

  @override
  String get environmentKindCli => 'CLI';

  @override
  String get environmentKindCompose => 'Compose';

  @override
  String get environmentKindProcess => 'Process';

  @override
  String get environmentKindTask => 'Uppgift';

  @override
  String get environmentLaunch => 'Öppna';

  @override
  String get environmentLogsGone =>
      'De här loggarna är inte längre tillgängliga.';

  @override
  String environmentLogsTab(String name) {
    return 'Loggar: $name';
  }

  @override
  String get environmentLogsWaiting => 'Väntar på utdata';

  @override
  String get environmentMoreActions => 'Fler miljöåtgärder';

  @override
  String get environmentNeedsRecreate =>
      'En ändring kräver att miljön återskapas.';

  @override
  String get environmentNoStack =>
      'Kör bara worktree-uppgifter, så det finns inget att starta.';

  @override
  String get environmentOnTheServer => 'På servern';

  @override
  String get environmentOpenInBrowserVm => 'Öppna i Browser (VM)';

  @override
  String get environmentOpenViewer => 'Öppna visare';

  @override
  String get environmentPlacementRig => 'I en VM';

  @override
  String get environmentPreviewTab => 'Miljö';

  @override
  String get environmentRebuildRelaunch => 'Bygg om och öppna igen';

  @override
  String get environmentRecreate => 'Återskapa';

  @override
  String environmentRecreateBody(String name) {
    return '$name förstörs och startas igen med samma alternativ. Dess data försvinner.';
  }

  @override
  String get environmentRecreateTitle => 'Återskapa den här miljön?';

  @override
  String environmentResetBody(String name) {
    return '$name återgår till sin baslinje. Data som skapats sedan dess försvinner.';
  }

  @override
  String get environmentResetData => 'Återställ data';

  @override
  String get environmentResetTitle => 'Återställa data?';

  @override
  String get environmentRestart => 'Starta om';

  @override
  String environmentRestarts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count omstarter',
      one: '1 omstart',
    );
    return '$_temp0';
  }

  @override
  String get environmentRun => 'Kör';

  @override
  String get environmentRunInTerminal => 'Kör i terminal';

  @override
  String get environmentSectionTitle => 'Miljö';

  @override
  String get environmentService => 'Tjänst';

  @override
  String environmentServiceActions(String name) {
    return 'Åtgärder för $name';
  }

  @override
  String get environmentStartTitle => 'Starta miljö';

  @override
  String get environmentStateCrashed => 'Kraschade';

  @override
  String get environmentStatusDegraded => 'Försämrad';

  @override
  String get environmentStatusDestroying => 'Förstörs';

  @override
  String get environmentStatusGone => 'Borta';

  @override
  String get environmentStatusStopping => 'Stoppas';

  @override
  String environmentStopDataLoss(String name) {
    return 'Om $name stoppas försvinner dess data, och Starta tar inte tillbaka dem.';
  }

  @override
  String get environmentStopLoseData => 'Stoppa och förlora data';

  @override
  String get environmentStopTitle => 'Stoppa den här miljön?';

  @override
  String get environmentTaskNeverRun => 'Inte körd ännu';

  @override
  String get environmentsAddCheck => 'Lägg till kontroll';

  @override
  String get environmentsAddOption => 'Lägg till alternativ';

  @override
  String get environmentsAddRole => 'Lägg till roll';

  @override
  String get environmentsAdminOnly =>
      'Bara arbetsyteadministratörer kan ändra definitioner.';

  @override
  String get environmentsAfter => 'Vänta på de här komponenterna';

  @override
  String get environmentsAnchor => 'Ankare';

  @override
  String get environmentsAutoCreate => 'Starta automatiskt';

  @override
  String get environmentsAutoCreateAll => 'I varje berättigat utrymme';

  @override
  String get environmentsAutoCreateOff => 'Aldrig';

  @override
  String get environmentsAutoCreatePrs => 'I pull request-utrymmen';

  @override
  String get environmentsBlank => 'Tom definition';

  @override
  String get environmentsCheckFix => 'Åtgärdskommando';

  @override
  String get environmentsCheckHint => 'Tips';

  @override
  String get environmentsCommandHelp =>
      'Argument separeras med mellanslag. Citera ett argument som innehåller mellanslag.';

  @override
  String environmentsComponentCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count komponenter',
      one: '1 komponent',
    );
    return '$_temp0';
  }

  @override
  String get environmentsComponentId => 'ID';

  @override
  String get environmentsComposeBuild => 'Bygg avbildningar vid start';

  @override
  String get environmentsComposeFile => 'Compose-fil';

  @override
  String get environmentsComposeHttp => 'HTTP';

  @override
  String get environmentsComposeNoFile =>
      'Kunde inte läsa någon compose-fil. Tjänstnamn kan fortfarande anges i JSON-vyn.';

  @override
  String get environmentsComposeServices => 'Tjänster';

  @override
  String get environmentsComposeServicesHint =>
      'Lämna alla tjänster omarkerade för att köra alla.';

  @override
  String get environmentsConditionalArgs =>
      'Kommandot har villkorliga argument. Redigera det i JSON-vyn.';

  @override
  String get environmentsCwdPath => 'Arbetssökväg';

  @override
  String get environmentsCwdRole => 'Arbetsroll';

  @override
  String get environmentsDeleteBody =>
      'Utrymmen kan inte längre starta den. Miljöer som körs fortsätter tills de stoppas.';

  @override
  String environmentsDeleteTitle(String name) {
    return 'Ta bort $name?';
  }

  @override
  String get environmentsDescription =>
      'Vad varje utrymme kan starta och vilka uppgifter dess worktrees kör.';

  @override
  String get environmentsDraftFromRepo => 'Utkast från repo';

  @override
  String get environmentsEmpty => 'Inga definitioner än';

  @override
  String get environmentsEnabledWhen => 'Aktiverad när';

  @override
  String get environmentsEndpointRole => 'Slutpunktsroll';

  @override
  String get environmentsFollowPrHead => 'Följ pull requestens head';

  @override
  String get environmentsForkApproval => 'Varje start kräver en administratör';

  @override
  String get environmentsForkDeny => 'Nekad';

  @override
  String get environmentsForkPrs => 'Pull requests från forkar';

  @override
  String get environmentsForkRig => 'Kör i en VM';

  @override
  String get environmentsIdleStop => 'Stoppa efter inaktiva minuter';

  @override
  String get environmentsIsolateHome => 'Ge appen en egen hemkatalog';

  @override
  String get environmentsIssues => 'Åtgärda detta innan du sparar';

  @override
  String environmentsJsonInvalid(String error) {
    return 'Ogiltig JSON: $error';
  }

  @override
  String get environmentsKeepsData => 'Behåller sina data vid stopp';

  @override
  String get environmentsLinkConfirm => 'Länka och godkänn';

  @override
  String get environmentsLinkFile => 'Länka en repofil';

  @override
  String get environmentsLinkHelp =>
      'Läses bara från standardgrenen och körs först efter godkännande.';

  @override
  String get environmentsLinkPath => 'Sökväg';

  @override
  String get environmentsMaxRunning => 'Körs samtidigt';

  @override
  String get environmentsNamingProject => 'Projekt';

  @override
  String get environmentsNamingTemplate => 'Namnmall';

  @override
  String get environmentsNew => 'Ny definition';

  @override
  String get environmentsNewDefinitionName => 'Ny miljö';

  @override
  String get environmentsNoChecks =>
      'Den här definitionen har inga kontroller.';

  @override
  String get environmentsNoRuns => 'Inga testkörningar än';

  @override
  String get environmentsOnChange => 'Sökvägar att bevaka';

  @override
  String get environmentsOptionBool => 'Ja eller nej';

  @override
  String get environmentsOptionEnum => 'En av';

  @override
  String get environmentsOptionMulti => 'Flera av';

  @override
  String get environmentsOptionValues => 'Värden';

  @override
  String get environmentsPlacement => 'Placering';

  @override
  String get environmentsPlacementHost => 'På värden';

  @override
  String get environmentsPlacementRig => 'I en VM';

  @override
  String get environmentsPrepareTask => 'Förberedelseuppgift';

  @override
  String get environmentsPrimaryEndpoint => 'Primär slutpunkt';

  @override
  String get environmentsReadyHttp => 'Klar när den här URL:en svarar';

  @override
  String get environmentsRestartAlways => 'Alltid';

  @override
  String get environmentsRestartNever => 'Aldrig';

  @override
  String get environmentsRestartOn => 'Starta om när de här sökvägarna ändras';

  @override
  String get environmentsRestartOnFailure => 'Vid fel';

  @override
  String get environmentsRestartPolicy => 'Starta om';

  @override
  String get environmentsRigTtl => 'VM-livslängd i timmar';

  @override
  String get environmentsRunChecks => 'Kör igen';

  @override
  String get environmentsRunTest => 'Kör test';

  @override
  String get environmentsSaved => 'Definition sparad';

  @override
  String get environmentsSectionComponents => 'Komponenter';

  @override
  String get environmentsSectionOptions => 'Startalternativ';

  @override
  String get environmentsSectionSeedFiles => 'Startfiler';

  @override
  String get environmentsSectionVariables => 'Variabler';

  @override
  String get environmentsSeedHelp =>
      'En sökväg per rad, kopieras från den registrerade utcheckningen. Pull requests från forkar får aldrig dessa.';

  @override
  String get environmentsShellHelp =>
      'Platshållare expanderas inte här. Läs CC_ENV_*-variabler i stället.';

  @override
  String get environmentsSourceApprove => 'Godkänn den här versionen';

  @override
  String environmentsSourceCurrent(String path) {
    return '$path stämmer med den godkända versionen.';
  }

  @override
  String get environmentsSourceNotice =>
      'Den godkända versionen fortsätter köras tills du godkänner den här.';

  @override
  String get environmentsTabJson => 'JSON';

  @override
  String get environmentsTabSource => 'Källa';

  @override
  String get environmentsTestHelp =>
      'Kör en engångsmiljö från början till slut: kontrollera, starta, vänta på klar, förstör.';

  @override
  String get environmentsTestSaveFirst => 'Spara definitionen först.';

  @override
  String get environmentsTimeoutSeconds => 'Tidsgräns i sekunder';

  @override
  String get environmentsTitle => 'Miljöer';

  @override
  String get environmentsTriggerArchive => 'Innan worktree tas bort';

  @override
  String get environmentsTriggerChange => 'När bevakade sökvägar ändras';

  @override
  String get environmentsTriggerCreate => 'En gång per miljö';

  @override
  String get environmentsTriggerManual => 'På begäran';

  @override
  String get environmentsTriggerProvision => 'När worktree skapas';

  @override
  String get environmentsTriggerStart => 'Vid varje start';

  @override
  String get environmentsTriggers => 'Körs';

  @override
  String get environmentsUnreadable =>
      'Den här klienten kan inte läsa definitionen.';

  @override
  String get environmentsUpdateAvailable => 'Uppdatering tillgänglig';

  @override
  String get environmentsUseShell => 'Använd ett skalkommando';

  @override
  String get environmentsUseSourceWarning =>
      'Verktyget körs då mot din egen utcheckning. Behandla den som skrivskyddad.';

  @override
  String get environmentsWhenMissing => 'När ett utrymme saknar den';

  @override
  String get environmentsWhenMissingAdd => 'Lägg till i utrymmet';

  @override
  String get environmentsWhenMissingSkip => 'Hoppa över';

  @override
  String get environmentsWhenMissingSource =>
      'Använd den registrerade utcheckningen';

  @override
  String get environmentsUnsupported => 'Den här servern stöder inte miljöer.';

  @override
  String get environmentViewerUnavailable =>
      'Ingen visare: servern kan inte fånga det här fönstret. Tillåt skärminspelning för Control Center på servern.';

  @override
  String get environmentHealthHealthy => 'Frisk';

  @override
  String get environmentHealthUnhealthy => 'Ohälsosam';

  @override
  String get environmentTerminalStale =>
      'Den här terminalen öppnades innan miljön startade och saknar därför dess variabler.';

  @override
  String get environmentTerminalFresh => 'Öppna en ny terminal';

  @override
  String get environmentsShellStays =>
      'Ett skript på flera rader förblir ett skalkommando: raderna är dess struktur.';

  @override
  String get environmentsOverrides => 'Åsidosättningar för arbetsytan';

  @override
  String get environmentsOverridesHelp =>
      'Filens egna inställningar är skrivskyddade här. Koppla dess roller till arbetsytans repon eller åsidosätt valfritt fält som JSON.';

  @override
  String get environmentsReposHelp =>
      'Arkiven som den här miljön använder, vart och ett kopplat till en roll.';

  @override
  String get environmentsComponentsHelp => 'Det miljön kör, i startordning.';

  @override
  String get environmentsOptionsHelp => 'Val som erbjuds när miljön startas.';

  @override
  String get environmentsVariablesHelp =>
      'Anges för uppgifter, processer, appar och utrymmesterminaler.';

  @override
  String get environmentsChecksHelp =>
      'Det värden behöver för att den här miljön ska köra.';

  @override
  String get environmentsIdleStopHelp => '0 stoppar den aldrig.';

  @override
  String get environmentsAnchorHelp =>
      'Ett utrymme med det här arkivet kan starta miljön.';

  @override
  String get environmentsRequiredHelp => 'Miljön kan inte köra utan det.';

  @override
  String get environmentsFollowPrHeadHelp =>
      'Synkronisera och uppdatera när pull requestens head flyttas.';

  @override
  String get environmentsRecordNeedsFix => 'Behöver åtgärdas';

  @override
  String get environmentsCheckFile => 'Fil';

  @override
  String get environmentsDiscardBody =>
      'Dina ändringar i definitionen går förlorade.';

  @override
  String get environmentsWorktreeRuns => 'Körningar av worktree-uppgifter';

  @override
  String get environmentsNoWorktreeRuns =>
      'Ingen worktree-uppgift har körts än.';

  @override
  String get environmentsLinkRoles => 'Roller i filen';

  @override
  String get environmentsLinkNoFile =>
      'Kunde inte läsa filen från repot. Roller kan kopplas efter länkningen.';

  @override
  String get guardrailClassHostExecution => 'Kör kommandon på värden';

  @override
  String get guardrailClassControlPlaneWrite =>
      'Ändra ytor, konversationer och körningar';

  @override
  String get guardrailClassControlPlaneDelete =>
      'Ta bort ytor, pipelines och körningar';

  @override
  String get guardrailClassAutomationChange =>
      'Ändra pipelines, triggers och scheman';

  @override
  String get guardrailClassRunStart =>
      'Starta körningar i andra ytor och pipelines';

  @override
  String get guardrailAlwaysAsks => 'Frågar alltid en person';

  @override
  String get environmentUrls => 'URL:er';

  @override
  String get environmentScripts => 'Skript';

  @override
  String get environmentNoneForSpace => 'Ingen miljö för det här utrymmet';

  @override
  String get environmentNoneForPr => 'Ingen miljö för den här pull-begäran';

  @override
  String get environmentSetupBody =>
      'En miljö kör ett repos tjänster, skript och URL:er för ett utrymme. Konfigurera den en gång så kan varje utrymme på repot starta den.';

  @override
  String get environmentSetUp => 'Konfigurera miljö';

  @override
  String get environmentEditDefinition => 'Redigera definition';

  @override
  String get environmentOpenPanel => 'Öppna miljö';

  @override
  String get environmentStatusBlocked => 'Åtgärd krävs';

  @override
  String get environmentStateInTerminal => 'I terminalen';

  @override
  String get environmentWaitingInTerminal => 'Väntar på dig i en terminal';

  @override
  String get environmentOpenTerminal => 'Öppna terminal';

  @override
  String get environmentSignInNeeded => 'Du behöver logga in';

  @override
  String get environmentDependencyNeeded =>
      'Något som behövs är inte tillgängligt';

  @override
  String get environmentStartTerminalDone =>
      'Klart här. Miljön startar fortfarande';

  @override
  String get environmentContinueInTerminal => 'Fortsätt i terminalen';

  @override
  String get environmentStartTerminalHint =>
      'Verktyget behöver dig i en terminal för ett lösenord eller en fråga. Starten fortsätter när det är klart.';

  @override
  String get environmentStartTerminalReason =>
      'Den här terminalen öppnades eftersom starten behöver dig';

  @override
  String get environmentStartTerminalTab => 'Miljökonfiguration';

  @override
  String get environmentsNothingRunning =>
      'Inget körs från den här definitionen.';

  @override
  String get searchPoliciesHint => 'Sök policyer...';

  @override
  String get noPoliciesMatch => 'Inga policyer matchar din sökning';

  @override
  String get memoryPolicyActive => 'Aktiv';

  @override
  String get memoryFactType => 'Typ';

  @override
  String get memoryTimesRecalled => 'Antal hämtningar';

  @override
  String get memorySourceFacts => 'Källfakta';

  @override
  String get spaceSetupLogs => 'Konfigurationsloggar';

  @override
  String get claudeCompactionTitle => 'Komprimering';

  @override
  String get claudeCompactionDescription =>
      'Hur Claude Code håller långa konversationer inom sitt kontextfönster.';

  @override
  String get claudeAutoCompactLabel => 'Komprimera automatiskt efter';

  @override
  String claudeAutoCompactHint(String min, String max) {
    return 'Tokens, från $min till $max. Lämna tomt för att använda Claude Codes standardvärde.';
  }

  @override
  String claudeAutoCompactInvalid(String min, String max) {
    return 'Ange ett tal från $min till $max.';
  }

  @override
  String get claudeIdleCompactLabel => 'Komprimera inaktiva konversationer';

  @override
  String claudeIdleCompactDescription(String threshold) {
    return 'Komprimerar en konversation över $threshold tokens precis innan dess promptcache går ut, så att det kostar mindre att återvända till den. Varje komprimering förbrukar din plan.';
  }

  @override
  String get claudeCompactionSaveFailed =>
      'Det gick inte att spara den här inställningen.';

  @override
  String get navDesktopApp => 'Skrivbordsapp';

  @override
  String get desktopAppSettingsSubtitle =>
      'Ikonen i systemfältet, stängning av fönstret och öppning vid inloggning.';

  @override
  String get desktopSectionMenuBar => 'Menyrad';

  @override
  String get desktopSectionTray => 'Systemfält';

  @override
  String get desktopTrayTitleMac => 'Visa i menyraden';

  @override
  String get desktopTrayTitle => 'Visa i systemfältet';

  @override
  String get desktopTraySubtitle =>
      'Status, det som behöver dig, dina ytor och plananvändning, bara ett klick bort.';

  @override
  String get desktopTrayMissingTitle => 'Inget systemfält hittades';

  @override
  String get desktopTrayMissingBody =>
      'Det här skrivbordet visar inga ikoner i systemfältet. På GNOME installerar du tillägget AppIndicator och startar sedan om Control Center.';

  @override
  String get desktopSectionClosing => 'Stänga fönstret';

  @override
  String get desktopCloseTitle => 'När du stänger fönstret';

  @override
  String get desktopCloseKeepRunning => 'Fortsätt köra';

  @override
  String get desktopCloseQuit => 'Avsluta';

  @override
  String get desktopCloseKeepRunningSubtitleMac =>
      'Agenter och aviseringar fortsätter. Öppna fönstret igen från Dock eller menyraden.';

  @override
  String get desktopCloseKeepRunningSubtitle =>
      'Agenter och aviseringar fortsätter. Öppna fönstret igen från ikonen i systemfältet.';

  @override
  String get desktopCloseQuitSubtitle =>
      'När du stänger fönstret avslutas Control Center. Aviseringarna upphör tills du öppnar det igen.';

  @override
  String get desktopCloseNeedsTray =>
      'Slå på ikonen i systemfältet för att låta Control Center köras med fönstret stängt.';

  @override
  String get desktopSectionDictation => 'Diktera var som helst';

  @override
  String get desktopDictationShortcutTitle => 'Kortkommando';

  @override
  String get desktopDictationShortcutSubtitle =>
      'Tryck i valfri app för att starta diktering, och igen för att infoga texten där markören står.';

  @override
  String get desktopDictationRecord => 'Spela in kortkommando';

  @override
  String get desktopDictationRecording => 'Tryck på ett kortkommando…';

  @override
  String get desktopDictationClear => 'Ta bort kortkommando';

  @override
  String get desktopDictationInvalid =>
      'Kombinera en modifierare med en bokstav, en siffra eller mellanslag, eller använd en funktionstangent.';

  @override
  String get desktopDictationReserved =>
      'Systemet eller de flesta apparna använder redan den kombinationen. Välj en annan.';

  @override
  String get desktopDictationUnsupported =>
      'Systemet tillåter inte att appar håller ett kortkommando när en annan app är i förgrunden.';

  @override
  String get desktopDictationPermissionTitle =>
      'Tillåt Control Center att skriva i andra appar';

  @override
  String get desktopDictationPermissionBody =>
      'macOS frågar efter behörigheten Hjälpmedel innan en app får skriva i en annan app. Utan den kopieras diktad text, och du klistrar in den själv.';

  @override
  String get desktopDictationPermissionAction => 'Begär behörighet';

  @override
  String get desktopDictationCopyOnly =>
      'På det här systemet kopieras diktad text till urklipp så att du kan klistra in den.';

  @override
  String get dictationHudInserted => 'Infogad';

  @override
  String get dictationHudCopied =>
      'Kopierad. Klistra in den där du behöver den.';

  @override
  String get dictationHudNothingHeard => 'Inget hördes';

  @override
  String get dictationHudCancel => 'Avbryt diktering';

  @override
  String get dictationHudStop => 'Stoppa och infoga';

  @override
  String desktopDictationTaken(String shortcut) {
    return '$shortcut används redan av en annan app eller av systemet. Spela in ett annat.';
  }

  @override
  String get desktopSectionLogin => 'Uppstart';

  @override
  String get desktopLoginTitle => 'Öppna vid inloggning';

  @override
  String get desktopLoginSubtitle =>
      'Starta Control Center när du loggar in, så att aviseringar når dig från början.';

  @override
  String get desktopLoginUnsupported =>
      'Det här systemet har inte stöd för att öppna appar vid inloggning.';

  @override
  String get desktopLoginNeedsApproval =>
      'Tillåt Control Center under Inloggningsobjekt för att slutföra aktiveringen.';

  @override
  String get desktopLoginOpenLoginItems => 'Öppna Inloggningsobjekt';

  @override
  String get desktopLoginRefused =>
      'Systemet godtog inte ändringen. Den kan hanteras av din administratör.';

  @override
  String get desktopLoginStartHiddenTitle => 'Starta i bakgrunden';

  @override
  String get desktopLoginStartHiddenSubtitleMac =>
      'Öppnas utan fönster vid inloggning. Du hittar appen i Dock eller menyraden.';

  @override
  String get desktopLoginStartHiddenSubtitle =>
      'Öppnas utan fönster vid inloggning. Du hittar appen i systemfältet.';

  @override
  String get desktopLoginStartHiddenNeedsTray =>
      'Kräver ikonen i systemfältet, så att det finns ett sätt att öppna fönstret.';

  @override
  String get closeToTrayPromptTitle => 'Ska Control Center fortsätta köras?';

  @override
  String get closeToTrayPromptBody =>
      'Agenter fortsätter arbeta och aviseringar fortsätter komma när fönstret är stängt. Öppna det igen från ikonen i systemfältet. Du kan ändra detta under Inställningar → Skrivbordsapp.';

  @override
  String get closeToTrayPromptQuit => 'Avsluta';

  @override
  String get closeToTrayPromptKeepRunning => 'Fortsätt köra';

  @override
  String get trayStatusOffline => 'Offline';

  @override
  String get trayStatusReconnecting => 'Ansluter igen…';

  @override
  String trayStatusNeedsYou(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count behöver dig',
      one: '1 behöver dig',
    );
    return '$_temp0';
  }

  @override
  String trayStatusWorking(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count arbetar',
      one: '1 arbetar',
    );
    return '$_temp0';
  }

  @override
  String get trayStatusAllQuiet => 'Allt lugnt';

  @override
  String trayTooltip(String status) {
    return 'Control Center · $status';
  }

  @override
  String trayMenuSpaceQuestions(String space, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count frågor',
      one: '1 fråga',
    );
    return '$space · $_temp0';
  }

  @override
  String trayApprovalsWaiting(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count godkännanden väntar',
      one: '1 godkännande väntar',
    );
    return '$_temp0';
  }

  @override
  String get trayMenuOpen => 'Öppna Control Center';

  @override
  String get trayMenuSettings => 'Inställningar…';

  @override
  String get trayMenuQuit => 'Avsluta Control Center';

  @override
  String get trayPanelNoWorkspace =>
      'Öppna Control Center för att välja en arbetsyta.';

  @override
  String get trayPanelOpenApp => 'Öppna Control Center';

  @override
  String get trayPanelSettings => 'Inställningar för skrivbordsappen';

  @override
  String get trayPanelNeedsYou => 'Behöver dig';

  @override
  String get trayPanelApprovals => 'Godkännanden';

  @override
  String get trayPanelSpaces => 'Ytor';

  @override
  String get trayPanelNoSpaces => 'Inga ytor än.';

  @override
  String trayPanelAllSpaces(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Alla $count ytor',
      one: 'Alla ytor',
    );
    return '$_temp0';
  }

  @override
  String get trayPanelUsage => 'Användning';

  @override
  String get trayPanelSwitchWorkspace => 'Byt arbetsyta';

  @override
  String signInToProvider(String provider) {
    return 'Logga in på $provider';
  }

  @override
  String get linearConnectAutomation => 'Anslut Linear för automatisering';

  @override
  String signInOpeningBrowser(String provider) {
    return 'Öppnar $provider i webbläsaren…';
  }

  @override
  String get signInFailedTitle => 'Inloggningen slutfördes inte';

  @override
  String get signInReopenPage => 'Öppna inloggningssidan igen';

  @override
  String get signInCodePrompt =>
      'Bekräfta i webbläsaren och ange sedan koden den visar.';

  @override
  String get signInCodeMalformed =>
      'Det ser inte ut som en inloggningskod. Koder har 8 bokstäver och siffror.';

  @override
  String get signInCodeDeepLinkHint =>
      'Om webbläsaren erbjuder att öppna Control Center, tillåt det så slipper du skriva koden.';

  @override
  String signInSucceeded(String provider, String account) {
    return 'Inloggad på $provider som $account';
  }

  @override
  String signInSucceededNoAccount(String provider) {
    return 'Inloggad på $provider';
  }

  @override
  String get signInErrorExpired => 'Inloggningen har gått ut. Börja om.';

  @override
  String signInErrorAccessDenied(String provider) {
    return 'Inloggningen på $provider avbröts eller nekades.';
  }

  @override
  String signInErrorScopeMismatch(String provider) {
    return '$provider gav färre behörigheter än Control Center behöver. Logga in igen och godkänn alla behörigheter.';
  }

  @override
  String get signInErrorInvalidCode =>
      'Koden hör inte till den här inloggningen. Kontrollera den och försök igen.';

  @override
  String get signInErrorTooManyCodes =>
      'För många felaktiga koder. Starta inloggningen igen.';

  @override
  String get signInErrorStaleRequest =>
      'Den här inloggningen är inte längre öppen: den avbröts, användes eller ersattes. Starta den igen.';

  @override
  String get signInErrorInvalidRequest =>
      'Servern kunde inte läsa den här inloggningsbegäran. Starta den igen.';

  @override
  String get signInErrorRateLimited =>
      'För många förfrågningar just nu. Vänta en stund och försök igen.';

  @override
  String signInErrorStoreFailed(String provider) {
    return '$provider godkände inloggningen, men servern kunde inte spara den. Försök igen.';
  }

  @override
  String signInErrorProviderUnavailable(String provider) {
    return '$provider svarar inte just nu. Försök igen om några minuter.';
  }

  @override
  String signInErrorExchangeFailed(String provider) {
    return '$provider godtog inloggningen, men servern kunde inte slutföra den. Försök igen.';
  }

  @override
  String signInErrorMisconfigured(String provider) {
    return 'Den här serverns $provider-app är felkonfigurerad. Be serverns ägare kontrollera Inställningar → Server → Enkel inloggning.';
  }

  @override
  String signInErrorNeedsSignIn(String provider) {
    return 'Din inloggning på $provider har gått ut. Logga in igen för att fortsätta arbeta som dig själv.';
  }

  @override
  String signInErrorNotInstalled(String provider) {
    return '$provider-appen är inte installerad där den behövs. Installera den och försök igen.';
  }

  @override
  String get signInErrorTeamBoundElsewhere =>
      'Den här Slack-arbetsytan är redan ansluten till en annan Control Center-server.';

  @override
  String get signInErrorNotAdmin =>
      'Bara en administratör eller ägare av Slack-arbetsytan kan ansluta den till Control Center första gången. Be någon av dem att lägga till appen.';

  @override
  String signInErrorSuspended(String provider) {
    return '$provider-appen är avstängd. Häv avstängningen på $provider och försök igen.';
  }

  @override
  String get signInErrorInstallBlocked =>
      'Control Center Connect har blockerat den här servern. Kontakta den som driver din Connect-server.';

  @override
  String get signInErrorUnknown =>
      'Inloggningen misslyckades av ett skäl som servern inte angav. Försök igen.';

  @override
  String get signInPhishingTitle => 'Inloggningen startades inte här';

  @override
  String get signInPhishingBody =>
      'Den här inloggningen startades inte från den här appen. Om någon skickade länken till dig, fortsätt inte.';

  @override
  String get signInPhishingDetail =>
      'Inget skickades. Att slutföra någon annans inloggning skulle koppla ditt konto till dennes server.';

  @override
  String signInRequiredTitle(String provider) {
    return 'Inloggning på $provider krävs';
  }

  @override
  String signInRequiredBody(String provider) {
    return 'Det här körs i ditt namn på $provider, och du är inte inloggad. Logga in och försök igen.';
  }

  @override
  String signInRequiredBanner(String provider) {
    return 'Du är inte inloggad på $provider. Allt du gör här körs i ditt namn, så logga in först.';
  }

  @override
  String signInUnavailable(String provider) {
    return 'Inloggning på $provider är inte konfigurerad på den här servern än.';
  }

  @override
  String get githubInstallations => 'Installationer av GitHub-appen';

  @override
  String get githubInstallationsDescription =>
      'Var GitHub-appen är installerad, bland de konton som arbetsytans repositorier tillhör.';

  @override
  String get githubInstallationsEmpty =>
      'GitHub-appen är inte installerad på något konto som arbetsytans repositorier tillhör.';

  @override
  String get githubInstallApp => 'Installera GitHub-appen';

  @override
  String get githubInstallationSuspended => 'Avstängd';

  @override
  String get linearAutomationTitle => 'Linear-automatisering';

  @override
  String get linearAutomationHint =>
      'Låter arbetsytans agenter och pipelines agera i Linear som en app i stället för som en person. Arbetsytans administratörer ansluter den.';

  @override
  String linearAutomationConnectedAs(String account) {
    return 'Ansluten till $account';
  }

  @override
  String get connectModeHosted => 'Använd Control Centers appar';

  @override
  String get connectModeHostedDisclosure =>
      'Inloggningar går via Control Center Connect. Connect förseglar varje inloggning så att bara den här servern kan öppna den, utfärdar GitHub-tokens begränsade till ett repository, har ingen repositorynyckel och tar aldrig emot din källkod.';

  @override
  String get connectModeOwn => 'Använd mina egna appar';

  @override
  String get connectModeOwnHint =>
      'Registrera GitHub-, Google- och Linear-appar själv under Inställningar → Server → Enkel inloggning, och anslut varje arbetsytas egen Slack-app under Arbetsyta → Integrationer, där en arbetsyta också kan välja egna appar eller Connect. „Skapa min GitHub-app” konfigurerar GitHub i ett steg.';

  @override
  String get connectModeCustom => 'Använd en egen Connect-server';

  @override
  String get connectModeCustomHint =>
      'Din organisation driver en egen Connect-server. Inloggningar går dit i stället för till Control Centers.';

  @override
  String get connectModeUnset => 'Inte konfigurerat än';

  @override
  String get connectCustomUrlLabel => 'Connect-serverns URL';

  @override
  String get connectCustomUrlInvalid =>
      'Ange en HTTPS-adress, till exempel https://connect.example.com.';

  @override
  String get connectCustomUrlLoopbackHint =>
      'Vanlig HTTP når bara en Connect på den här datorn. Använd HTTPS för allt i ett nätverk.';

  @override
  String get connectErrorHostedUnprovisioned =>
      'Control Centers värdbaserade appar är inte tillgängliga i den här versionen än. Använd egna appar eller en egen Connect-server.';

  @override
  String get connectErrorSignature =>
      'Connects konfiguration klarade inte signaturkontrollen. Inloggningar via Connect är pausade tills den verifieras igen.';

  @override
  String get connectErrorRollback =>
      'Connect levererade en äldre konfiguration än den här servern redan har sett, så den avvisades. Inloggningar via Connect är pausade.';

  @override
  String get connectErrorUnreachable =>
      'Den här servern når inte Connect just nu. Inloggningar som använder Connect misslyckas tills det är tillbaka.';

  @override
  String get connectErrorInstallBlocked =>
      'Connect har blockerat den här serverns installations-id. Kontakta den som driver din Connect-server.';

  @override
  String get connectErrorPinsChanged => 'Connects appar har ändrats';

  @override
  String get connectErrorProtocol =>
      'Connect svarade på ett sätt som den här servern inte förstår. Uppdatera servern eller kontrollera Connect-URL:en.';

  @override
  String get connectErrorUnknown =>
      'Connect rapporterade ett problem utan förklaring. Kör ett test för att försöka igen.';

  @override
  String get connectPinsConfirmHint =>
      'Din Connect-server anger nu andra GitHub-, Google-, Linear- eller Slack-appar än de som den här servern fäste vid första användningen. Lita bara på dem om dess operatör har förvarnat dig.';

  @override
  String get connectConfirmPins => 'Lita på nya appar';

  @override
  String get connectStale =>
      'Konfigurationen som används är äldre än väntat. Kör ett test för att uppdatera den.';

  @override
  String get connectLaneSourceOwn => 'Egen app';

  @override
  String get connectLaneSourceConnect => 'Connect';

  @override
  String get connectLaneSourceOff => 'Av';

  @override
  String get connectTitle => 'Control Center Connect';

  @override
  String get connectDescription =>
      'Vems appar den här servern använder för GitHub, Google Calendar, Linear, Slack och GIF-sökning.';

  @override
  String get connectFactMode => 'Inloggningsappar';

  @override
  String get connectHealthDown => 'Fungerar inte';

  @override
  String get connectLocked =>
      'CC_CONNECT_URL i serverns miljö styr detta. Ändra det där och starta om servern.';

  @override
  String get connectLanesTitle => 'Var varje inloggning körs';

  @override
  String get connectLanesDescription =>
      'En egen app har alltid företräde framför Connect för sin leverantör.';

  @override
  String get connectServerGroup => 'Den här servern';

  @override
  String get connectInstallId => 'Installations-id';

  @override
  String get connectInstallIdHint =>
      'Identifierar den här servern för Connect. Ge det till en organisationsägare eller Connect-operatör som ber om det.';

  @override
  String get connectInstallIdEmpty =>
      'Tilldelas första gången servern använder Connect.';

  @override
  String get connectTestOk => 'Connect fungerar.';

  @override
  String get connectRotateKey => 'Byt nyckel';

  @override
  String get connectRotateKeyTitle => 'Byta serverns Connect-nyckel?';

  @override
  String get connectRotateKeyBody =>
      'Servern får en ny nyckel och ett nytt installations-id, och det gamla id:t fasas ut hos Connect: inloggningar som förseglats under det, och den gamla nyckeln slutar fungera där, så alla som loggat in via Connect måste logga in igen. Redan utdelade token fungerar tills de går ut. Inloggningar via dina egna appar påverkas inte. Om Connect inte kan nås ändras inget och du kan försöka igen.';

  @override
  String get connectRotateKeyDone =>
      'Nyckeln är bytt. Alla som loggade in via Connect måste logga in igen.';

  @override
  String get connectCliLabel => 'Från en terminal';

  @override
  String get onboardingStepSignIn => 'Inloggning';

  @override
  String get onboardingStepTickets => 'Ärenden';

  @override
  String get onboardingTicketsTitle => 'Var finns dina ärenden?';

  @override
  String get onboardingTicketsSubtitle =>
      'Håll ärenden i Control Center, eller arbeta med de som ditt team redan har i Linear. Med Linear loggar du in så att det du gör där görs i ditt namn. Du kan ändra detta senare under Inställningar → Arbetsyta → Integrationer.';

  @override
  String get onboardingConnectTitle => 'Välj hur personer loggar in';

  @override
  String get onboardingConnectSubtitle =>
      'Control Center fungerar med GitHub, Google Calendar, Linear, Slack och GIF-sökning via appar som är registrerade hos varje leverantör. Välj vems appar den här servern använder. Du kan ändra det senare under Inställningar → Server → Enkel inloggning.';

  @override
  String get onboardingConnectOwnNext =>
      'Skapa en GitHub-app för servern nu, eller lägg till dina appar senare under Inställningar → Server → Enkel inloggning.';

  @override
  String get providerServiceApiKey => 'Tjänst-API-nyckel';

  @override
  String get providerAppPartial => 'Konfigurationen är inte klar';

  @override
  String providerAppMissingFields(String fields) {
    return 'Saknas fortfarande: $fields. Tills alla fält är ifyllda nekas inloggningar för den här leverantören i stället för att gå via Connect.';
  }

  @override
  String get providerAppsGroupSignInLinearDescription =>
      'Klient-id:t loggar in medlemmar. Tjänst-API-nyckeln låter servern själv läsa och skriva i Linear.';

  @override
  String get providerCallbackUrls => 'Callback-URL:er';

  @override
  String get providerCallbackUrlHint =>
      'Registrera den hos leverantören exakt som den visas.';

  @override
  String get providerAppCreateGitHubTitle => 'Skapa en GitHub-app';

  @override
  String get providerAppCreateGitHubHint =>
      'GitHub registrerar en app med rätt behörigheter och callback och lämnar sedan över dess inloggningsuppgifter till servern. Inget att kopiera för hand.';

  @override
  String get providerAppCreateGitHub => 'Skapa min GitHub-app';

  @override
  String get providerAppCreateGitHubOrg => 'Organisation (valfritt)';

  @override
  String get providerAppCreateGitHubOrgHint =>
      'Lämna tomt för att skapa appen under ditt eget GitHub-konto. Bara en ägare av organisationen kan skapa den under en organisation.';

  @override
  String get providerAppSignInReady => 'Personer kan logga in.';

  @override
  String get chatLinkWaiting => 'Väntar på ditt direktmeddelande…';

  @override
  String chatLinkClaimTitle(String provider) {
    return 'Är det här ditt $provider-konto?';
  }

  @override
  String chatLinkClaimBody(String provider) {
    return 'Det här kontot skickade din kod till boten. Bekräfta bara om det är ditt: när det är länkat agerar det som det skickar i $provider som du i den här arbetsytan.';
  }

  @override
  String get chatLinkDecline => 'Avböj';

  @override
  String chatLinkDeclined(String provider) {
    return 'Inget länkades. Hämta en ny kod om du fortfarande vill länka ditt $provider-konto.';
  }

  @override
  String get chatLinkNewCode => 'Hämta en ny kod';

  @override
  String signInAddControlCenter(String provider) {
    return 'Lägg till Control Center i $provider';
  }

  @override
  String signInAddedControlCenter(String workspace) {
    return 'Control Center har lagts till i $workspace';
  }

  @override
  String chatSharedAppHint(String provider) {
    return 'Installerar den delade Control Center-appen i din $provider-arbetsyta. Ingen app att skapa och ingen token att klistra in.';
  }

  @override
  String chatAddToProvider(String provider) {
    return 'Lägg till i $provider';
  }

  @override
  String get chatSharedAppConnected =>
      'Körs på den delade Control Center-appen, så det finns inga tokens eller botinställningar att hantera här.';

  @override
  String get chatTicketDraftsTitle => 'Ärendeutkast från chatten';

  @override
  String get chatTicketDraftsDescription =>
      'Ett utkast blir ett ärende i backloggen först när du skapar det här. Utkast som lämnas kvar tas bort efter ett dygn.';

  @override
  String chatTicketDraftFrom(String provider) {
    return 'Från $provider';
  }

  @override
  String get chatTicketDraftCreate => 'Skapa ärende';

  @override
  String chatTicketDraftCreated(String key) {
    return 'Skapade $key';
  }

  @override
  String workspaceProviderAppMissingFields(String fields) {
    return 'Saknas fortfarande: $fields. Så länge alla fält inte är ifyllda är leverantören avstängd på den här arbetsytan. Den faller inte tillbaka på serverns app.';
  }

  @override
  String get workspaceProviderAppClientChangeHint =>
      'Om du byter app loggas alla på arbetsytan ut. De loggar in igen med den nya appen.';

  @override
  String get workspaceProviderAppKlipyKey => 'Appnyckel';

  @override
  String get workspaceProviderAppKlipyHint =>
      'GIF-sökningen på den här arbetsytan använder den här nyckeln.';

  @override
  String get settingsWorkspaceIntegrations => 'Integrationer';

  @override
  String get settingsWorkspaceIntegrationsDescription =>
      'Kodvärd, ärenden, kalender, chatt och GIF-sökning i den här arbetsytan, och vilka appar de loggar in via.';

  @override
  String get workspaceConnectDescription =>
      'Vilka appar den här arbetsytan använder för GitHub, Google Kalender, Linear, Slack och GIF-sökning. Om inte en administratör väljer något annat följer den den här servern.';

  @override
  String get workspaceConnectModeInherit => 'Samma som den här servern';

  @override
  String get workspaceConnectInheritHosted =>
      'Den här servern använder Control Centers appar.';

  @override
  String workspaceConnectInheritCustom(String url) {
    return 'Den här servern använder Connect-servern på $url.';
  }

  @override
  String get workspaceConnectInheritOwn =>
      'Den här servern använder sina egna appar.';

  @override
  String get workspaceConnectInheritUnset =>
      'Serverns ägare har inte valt ännu, så serverns egna appar gäller.';

  @override
  String get workspaceConnectOwnHint =>
      'Endast den här arbetsytans appar används. Lägg till var och en nedan, bredvid dess leverantör. En leverantör utan app är avstängd här; den här serverns appar och Connect används inte i stället.';

  @override
  String get workspaceConnectCustomUrlHint =>
      'Endast HTTPS. Adresser i ett privat eller lokalt nätverk nekas.';

  @override
  String get workspaceConnectLocked =>
      'CC_CONNECT_URL i den här serverns miljö anger vart inloggningar skickas, så den här arbetsytan kan inte välja en egen Connect. Den kan följa den här servern eller använda egna appar.';

  @override
  String get workspaceConnectSwitchTitle =>
      'Byta inloggningsappar för den här arbetsytan?';

  @override
  String get workspaceConnectSwitchBody =>
      'Alla på arbetsytan måste logga in igen på GitHub, Linear och Google Kalender via de nya apparna. Inloggningar som gjorts via de nuvarande apparna slutar fungera här.';

  @override
  String get workspaceConnectSwitchAction => 'Byt appar';

  @override
  String get workspaceConnectLanesDescription =>
      'Följer valet ovan. En leverantör faller aldrig tillbaka på en annan app.';

  @override
  String get workspaceConnectLaneWorkspaceOwn => 'Arbetsytans app';

  @override
  String get workspaceConnectLaneServerOwn => 'Serverns app';

  @override
  String get workspaceGitHubAppTitle => 'GitHub-app';

  @override
  String get workspaceGitHubAppOwnDescription =>
      'Arbetsytans egna app agerar för dess arkiv och loggar in medlemmar. Den faller aldrig tillbaka på den här serverns app eller på Connect.';

  @override
  String get workspaceGitHubAppSharedDescription =>
      'Den här arbetsytan använder GitHub-appen som dess inloggningsappar tillhandahåller. Installera den på de konton som dina arkiv tillhör.';

  @override
  String get workspaceGitHubAppActingTitle => 'Agerar för den här arbetsytan';

  @override
  String get workspaceGitHubAppActingDescription =>
      'Appens bot kommenterar, granskar och frågar efter pull requests i den här arbetsytans arkiv.';

  @override
  String workspaceOwnAppTitle(String provider) {
    return '$provider-app';
  }

  @override
  String workspaceOwnAppDescription(String provider) {
    return '$provider-inloggningar och -förfrågningar i den här arbetsytan använder endast den här appen.';
  }

  @override
  String get workspaceGifsTitle => 'GIF:ar';

  @override
  String get workspaceGifsSourceWorkspaceOwn =>
      'GIF-sökning använder den här arbetsytans Klipy-nyckel.';

  @override
  String get workspaceGifsSourceServerOwn =>
      'GIF-sökning använder den här serverns Klipy-nyckel.';

  @override
  String get workspaceGifsSourceConnect =>
      'GIF-sökning körs via Control Center Connect.';

  @override
  String get workspaceGifsSourceOff =>
      'GIF-sökning är avstängd i den här arbetsytan.';

  @override
  String openOnForge(String forge) {
    return 'Öppna på $forge';
  }

  @override
  String prFilesTruncatedNotice(String forge, int count) {
    return 'Visar de första $count filerna. $forge listar inte resten.';
  }

  @override
  String get connectForgeToLoadPrs =>
      'Anslut en kodvärd för att läsa in pull requests';

  @override
  String get connectForgeHint =>
      'Anslut GitHub, GitLab eller Bitbucket under Inställningar → Du → Profil';

  @override
  String get addForgeRepoPrompt =>
      'Lägg till minst ett repo på GitHub, GitLab eller Bitbucket för att se pull requests';

  @override
  String get composePrNoForgeRepo => 'Inget värdbaserat repo har valts';

  @override
  String get composePrNoForgeRepoHint =>
      'Välj en arbetsyta med ett repo på GitHub, GitLab eller Bitbucket för att öppna en pull request.';

  @override
  String composePrForgeNotConnected(String forge) {
    return 'Anslut $forge för att öppna en pull request i det här repot';
  }

  @override
  String connectionNeedsSignInAs(String provider, String account) {
    return 'Din inloggning på $provider som $account har gått ut. Logga in igen.';
  }

  @override
  String get connectionPaused =>
      'Pausad: arbetsytans inloggningstjänst har ändrats';

  @override
  String connectionUnreachable(String provider) {
    return 'Det går inte att nå $provider just nu. Försöker igen.';
  }

  @override
  String get forgeSignInBannerPausedBody =>
      'Din inloggning sparas och fungerar igen när tjänsten är tillbaka. En administratör för arbetsytan kan kontrollera inloggningsinställningen under Integrationer.';

  @override
  String get signInErrorAttemptUnknown =>
      'Servern startades om. Börja inloggningen igen.';

  @override
  String signInUnavailableNotConfigured(String provider) {
    return 'Inloggning med $provider är inte konfigurerad för den här arbetsytan.';
  }

  @override
  String signInUnavailableMisconfigured(String provider, String error) {
    return 'Inloggning med $provider är felkonfigurerad: $error';
  }

  @override
  String signInUnavailableOwnAppMissing(String provider) {
    return 'Den här arbetsytan använder egna appar men har ingen $provider-app.';
  }

  @override
  String signInUnavailableConnectUnprovisioned(String provider) {
    return 'Den här versionen kan inte verifiera Control Center Connect, så inloggning med $provider är avstängd.';
  }

  @override
  String get signInUnavailableConnectPinsPending =>
      'Arbetsytans inloggningstjänst har bytt identitet. En administratör måste bekräfta den.';

  @override
  String get signInUnavailableConnectUnreachable =>
      'Det går inte att nå arbetsytans inloggningstjänst just nu.';

  @override
  String get signInUnavailableConnectUrlInvalid =>
      'Adressen till arbetsytans inloggningstjänst saknas eller är ogiltig.';

  @override
  String get signInUnavailableBlockedByEnvironment =>
      'Serverns operatör har låst inloggningstjänsten, så arbetsytans eget val gäller inte.';

  @override
  String signInUnavailableLaneNotOffered(String provider) {
    return 'Arbetsytans inloggningstjänst erbjuder inte $provider.';
  }

  @override
  String get signInOpenIntegrations => 'Öppna integrationer';

  @override
  String get signInOpenServerSettings => 'Öppna inloggningsinställningar';

  @override
  String forgeTokenRequiredBody(String provider) {
    return 'Det här körs som du på $provider, och du har inte lagt till någon token. Lägg till en och försök sedan igen.';
  }

  @override
  String disconnectProviderTitle(String provider) {
    return 'Koppla från $provider?';
  }

  @override
  String disconnectProviderBody(String provider) {
    return 'Du måste ansluta $provider igen för att arbeta i dess arkiv.';
  }

  @override
  String disconnectScopeWorkspaceBody(String provider) {
    return 'Det här kopplar bara från $provider i den här arbetsytan. Andra arbetsytor behåller sin egen anslutning.';
  }

  @override
  String disconnectScopeGlobalBody(String provider) {
    return 'Det här kopplar från $provider i alla arbetsytor som delar den här anslutningen.';
  }

  @override
  String disconnectedFromWorkspace(String provider) {
    return '$provider har kopplats från den här arbetsytan';
  }

  @override
  String disconnectedFromAllWorkspaces(String provider) {
    return '$provider har kopplats från alla arbetsytor';
  }

  @override
  String repoAccessInstallTitle(String owner) {
    return 'Installera GitHub App på $owner';
  }

  @override
  String repoAccessInstallBody(String repos) {
    return 'Automatiseringen når inte $repos förrän appen är installerad där.';
  }

  @override
  String repoAccessSelectTitle(String repos) {
    return 'Lägg till $repos bland GitHub Appens arkiv';
  }

  @override
  String get repoAccessSelectBody =>
      'Appen är installerad på det här kontot men ser inte de här arkiven ännu.';

  @override
  String get repoAccessChooseRepos => 'Välj arkiv';

  @override
  String get repoAccessSuspendedTitle =>
      'GitHub App-installationen är avstängd';

  @override
  String repoAccessSuspendedBody(String repos) {
    return 'Automatiseringen för $repos är pausad tills en ägare av kontot återupptar installationen på GitHub.';
  }

  @override
  String get repoAccessAutomationPausedTitle => 'Automatiseringen är pausad';

  @override
  String repoAccessOwnerCannotSeeBody(String repos) {
    return 'Personen som ansvarar för arbetsytans automatisering kan inte längre se $repos, så inget körs där för deras räkning.';
  }

  @override
  String repoAccessOwnerNotSignedInBody(String repos) {
    return 'Personen som ansvarar för arbetsytans automatisering är inte inloggad på forgen, så automatiseringen för $repos väntar tills de loggar in.';
  }

  @override
  String repoAccessTransient(String repos) {
    return 'Kunde inte kontrollera åtkomsten till $repos. Försöker igen.';
  }

  @override
  String repoAccessAskAdmins(String admins) {
    return 'Be $admins att åtgärda det här.';
  }

  @override
  String get repoAccessAskAnAdmin =>
      'Be en administratör för arbetsytan att åtgärda det här.';

  @override
  String hiddenReposSignIn(int count, String forge) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Logga in på $forge för att se pull requests från $count arkiv till',
      one: 'Logga in på $forge för att se pull requests från 1 arkiv till',
    );
    return '$_temp0';
  }

  @override
  String hiddenReposNoForgeAccess(int count, String forge) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count arkiv är dolda eftersom ditt $forge-konto inte kan se dem',
      one: '1 arkiv är dolt eftersom ditt $forge-konto inte kan se det',
    );
    return '$_temp0';
  }

  @override
  String hiddenReposNoGrant(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count arkiv är dolda eftersom du saknar åtkomst till dem i den här arbetsytan',
      one:
          '1 arkiv är dolt eftersom du saknar åtkomst till det i den här arbetsytan',
    );
    return '$_temp0';
  }

  @override
  String hiddenReposChecking(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Kontrollerar din åtkomst till $count arkiv till…',
      one: 'Kontrollerar din åtkomst till 1 arkiv till…',
    );
    return '$_temp0';
  }

  @override
  String get repoLinkAccessWarningsTitle =>
      'Länkat, men automatiseringen når inte allt ännu';

  @override
  String get githubInstallOnAnotherOrganization =>
      'Installera på en annan organisation';

  @override
  String get forgeTokenEmailLabel => 'E-post för Atlassian-kontot';

  @override
  String get forgeTokenEmailInvalid =>
      'Ange e-postadressen för ditt Atlassian-konto.';

  @override
  String get forgeTokenApiTokenLabel => 'API-token';

  @override
  String get forgeTokenBitbucketHint =>
      'Bitbuckets API-token fungerar tillsammans med e-postadressen för Atlassian-kontot som skapade dem.';

  @override
  String get automationTokensTitle => 'Automatiseringstoken';

  @override
  String get automationTokensRepoHint =>
      'Bakgrundsarbete på GitLab och Bitbucket, som uppdateringar av pull requests, AI-granskningskommentarer och merge requests som ingen bad om, använder en bots åtkomsttoken, aldrig en persons. Ett repositorys egen token går före arbetsytans.';

  @override
  String get automationTokensWorkspaceHint =>
      'Används för varje GitLab- eller Bitbucket-repository i den här arbetsytan som saknar egen automatiseringstoken. Bakgrundsarbete där visas som den här tokenens bot.';

  @override
  String get automationTokenNone =>
      'Ingen token. Automatiseringen är pausad här.';

  @override
  String get automationTokenFromWorkspace => 'Använder arbetsytans token';

  @override
  String automationTokenActsAs(String name) {
    return 'Agerar som $name';
  }

  @override
  String get automationTokenStored => 'Åtkomsttoken tillagd';

  @override
  String get automationTokenRejected =>
      'Plattformen avvisade den här token. Byt ut den.';

  @override
  String automationTokenDialogTitle(String forge) {
    return 'Automatiseringstoken för $forge';
  }

  @override
  String get automationTokenGitLabHint =>
      'Klistra in en åtkomsttoken för projekt eller grupp. Den behöver read_api och read_repository; lägg till api och write_repository för kommentarer, merge requests och pushar. GitLab visar arbetet som tokenens bot.';

  @override
  String get automationTokenBitbucketHint =>
      'Klistra in en åtkomsttoken för repository, projekt eller arbetsyta med läsrätt till repositoryt, plus skrivrätt till pull requests för kommentarer och pull requests. Din egen API-token hör hemma under Du → Profil, inte här.';

  @override
  String automationTokenUnreadable(String repos) {
    return 'Token sparad, men den kan inte läsa $repos. Automatiseringen där förblir pausad.';
  }

  @override
  String get automationTokenRemoveTitle => 'Ta bort automatiseringstoken?';

  @override
  String get automationTokenRemoveBody =>
      'Automatisering som bygger på den här token pausas tills en annan läggs till.';

  @override
  String automationTokenWorkspaceTarget(String forge) {
    return 'Varje $forge-repository utan egen token';
  }

  @override
  String repoAccessAutomationTokenMissingBody(String repos) {
    return 'Ingen automatiseringstoken kan läsa $repos, så bakgrundsarbetet där är pausat.';
  }

  @override
  String get settingsCommitsDescription =>
      'Commits från arbete du startar bär ditt namn. Välj vem mer som krediteras och om forges visar dina commits som verifierade.';

  @override
  String get settingsCommitAuthorshipSection => 'Upphovsskap';

  @override
  String get settingsCommitAuthorshipYoursLabel => 'Arbete du startar';

  @override
  String get settingsCommitAuthorshipYoursBody =>
      'Du är författare och committer, under den e-post som ditt forge verifierade för din inloggning. Detta gäller chattar med agenter, pipelines du startar och commits du gör i editorn.';

  @override
  String get settingsCommitAuthorshipBotLabel => 'Automatiska körningar';

  @override
  String get settingsCommitAuthorshipBotBody =>
      'Körningar som startas av ett schema eller en webhook committas som boten och signeras aldrig.';

  @override
  String get settingsCommitAuthorshipSignInNote =>
      'Tills du loggar in på ett forge i en arbetsyta committar dina körningar där som boten.';

  @override
  String get settingsCoauthorCreditTitle =>
      'Ange Control Center som medförfattare';

  @override
  String get settingsCoauthorCreditDescription =>
      'Dina commits anger Control Center (@usectrl) som medförfattare, och automatiska körningar du aktiverat anger dig. När det är avslaget läggs ingen av raderna till.';

  @override
  String get settingsCoauthorCreditWorkspaceOverride =>
      'Den här arbetsytans inställning åsidosätter ditt personliga val. Din inställning sparas men gäller inte här.';

  @override
  String get settingsCoauthorCreditLoading =>
      'Läser in inställningar för tillskrivning…';

  @override
  String get settingsWorkspaceCoauthorCreditTitle => 'Medförfattarkredit';

  @override
  String get settingsWorkspaceCoauthorCreditDescription =>
      'Om commits får medförfattarrader: Control Center på en medlems egna commits, och de medlemmar som aktiverat en automatisk körning på dess commits. Ett val här åsidosätter varje medlems eget.';

  @override
  String get settingsWorkspaceCoauthorCreditInherit =>
      'Använd varje medlems inställning';

  @override
  String get settingsWorkspaceCoauthorCreditAlways =>
      'Lägg alltid till medförfattarkredit';

  @override
  String get settingsWorkspaceCoauthorCreditNever =>
      'Lägg aldrig till medförfattarkredit';

  @override
  String get settingsCommitSigningSection => 'Verifierade commits';

  @override
  String get settingsCommitSigningStatusOn => 'Signeras';

  @override
  String get settingsCommitSigningStatusOff => 'Signeras inte';

  @override
  String get settingsCommitSigningIntro =>
      'Den här servern kan signera dina commits med en egen nyckel, så att GitHub och GitLab visar dem som verifierade. Inget signeras förrän du skapar nyckeln.';

  @override
  String get settingsCommitSigningCreate => 'Skapa signeringsnyckel';

  @override
  String get settingsCommitSigningCreated =>
      'Signeringsnyckeln skapades. Lägg till den på ditt forge-konto.';

  @override
  String get settingsCommitSigningPublicKeyLabel => 'Publik nyckel';

  @override
  String get settingsCommitSigningKeyCopied => 'Den publika nyckeln kopierades';

  @override
  String get settingsCommitSigningFingerprintLabel => 'Fingeravtryck';

  @override
  String get settingsCommitSigningCreatedLabel => 'Skapad';

  @override
  String get settingsCommitSigningAddTitle =>
      'Lägg till den på ditt forge-konto';

  @override
  String get settingsCommitSigningAddDescription =>
      'En commit visas bara som verifierad medan du också är inloggad på det forget i arbetsytan, så att forget bekräftar din e-post.';

  @override
  String get settingsCommitSigningGitHubSteps =>
      'Settings → SSH and GPG keys → New SSH key. Ställ in Key type på Signing Key.';

  @override
  String get settingsCommitSigningGitLabSteps =>
      'Preferences → SSH Keys. Ställ in Usage type på Signing.';

  @override
  String get settingsCommitSigningBitbucketSteps =>
      'Commits på Bitbucket signeras inte. Lägg inte till den här nyckeln på ditt Bitbucket-konto: en SSH-nyckel där är också en inloggning.';

  @override
  String get settingsCommitSigningUnsupported => 'Stöds inte';

  @override
  String get settingsCommitSigningTrustTitle => 'Det du litar på';

  @override
  String get settingsCommitSigningTrustPrivate =>
      'Den privata nyckeln lämnar aldrig den här servern.';

  @override
  String get settingsCommitSigningTrustControl =>
      'Den som kontrollerar den här servern kan signera commits som dig så länge nyckeln finns på ditt forge-konto.';

  @override
  String get settingsCommitSigningTrustVerified =>
      'På GitHub förblir commits som redan visats som verifierade verifierade efter att du tagit bort nyckeln.';

  @override
  String get settingsCommitSigningDelete => 'Ta bort nyckel';

  @override
  String get settingsCommitSigningDeleteTitle =>
      'Ta bort din signeringsnyckel?';

  @override
  String get settingsCommitSigningDeleteBody =>
      'Dina commits signeras inte längre från och med nu. Nyckeln finns kvar på dina forge-konton tills du tar bort den där.';

  @override
  String get settingsCommitSigningDeleted => 'Signeringsnyckeln togs bort';

  @override
  String settingsCommitSigningLoadFailed(String error) {
    return 'Kunde inte läsa in din signeringsnyckel: $error';
  }

  @override
  String get accountProfileTitle => 'Profil';

  @override
  String get accountProfileDescription =>
      'Vem du är i varje arbetsyta, och dina egna konton för kodvärd, ärenden, kalender och chatt.';

  @override
  String get accountSectionTitle => 'Konto';

  @override
  String get accountSectionDescription =>
      'Ditt användarnamn och namn följer dig till varje arbetsyta. En arbetsyta kan visa ett annat namn eller en annan e-post: ställ in det under Arbetsyta → Profil och identitet.';

  @override
  String accountLoadFailed(String error) {
    return 'Kunde inte läsa in din profil: $error';
  }

  @override
  String get accountDisplayNameHint =>
      'Namnet som andra ser på dina meddelanden och granskningar.';

  @override
  String get accountDisplayNameRequired => 'Ange ett visningsnamn.';

  @override
  String get accountFieldCannotBeCleared =>
      'Det här kan ändras men inte tas bort.';

  @override
  String get accountAvatarLabel => 'Bild';

  @override
  String get accountAvatarHint =>
      'En länk till en kvadratisk bild, som börjar med https://.';

  @override
  String get accountAvatarInvalid => 'Använd en länk som börjar med https://.';

  @override
  String get usernameLabel => 'Användarnamn';

  @override
  String get usernameRule =>
      '2 till 32 gemener, siffror, punkter, bindestreck eller understreck. Andra nämner dig med det.';

  @override
  String get usernameAvailable => 'Ledigt.';

  @override
  String usernameAvailableAs(String username) {
    return 'Ledigt. Det sparas som $username.';
  }

  @override
  String get usernameInvalid =>
      'Använd 2 till 32 gemener, siffror, “.”, “_” eller “-”, och börja och sluta med en bokstav eller siffra.';

  @override
  String get usernameReserved => 'Det användarnamnet är reserverat.';

  @override
  String get usernameTaken => 'Det användarnamnet är upptaget.';

  @override
  String get usernameCheckFailed =>
      'Namnet går inte att kontrollera just nu. Du kan ändå spara; servern avgör.';

  @override
  String get linkedAccountsTitle => 'Anslutna konton';

  @override
  String get linkedAccountsIdentityProvider => 'Identitetsleverantör';

  @override
  String get linkedAccountStatusNeedsSignIn => 'Behöver logga in';

  @override
  String get linkedAccountStatusPaused => 'Pausad';

  @override
  String get linkedAccountStatusUnreachable => 'Kan inte nås';

  @override
  String get ssoIdentityDescription =>
      'Identitetsleverantören som ditt konto loggar in med. Den som driver den här servern hanterar den.';

  @override
  String get settingsAccountsDescription =>
      'Konton du ansluter för dig själv. Control Center agerar som du genom dem, och ändringar påverkar bara dig.';

  @override
  String get accountReachServer =>
      'Används i alla arbetsytor på den här servern.';

  @override
  String accountReachWorkspace(String workspace) {
    return 'Används bara i $workspace.';
  }

  @override
  String forgeReachGitHubOwnApp(String workspace) {
    return 'GitHub används bara i $workspace, som har egna inloggningsappar. GitLab och Bitbucket används i alla arbetsytor på den här servern.';
  }

  @override
  String get yourAccountLabel => 'Ditt konto';

  @override
  String yourAccountEntry(String provider, String detail) {
    return '$provider: $detail';
  }

  @override
  String yourAccountLineSemantics(String status) {
    return 'Ditt konto: $status. Öppnar Du → Profil.';
  }

  @override
  String get yourForgeAccountNone => 'Inget kodvärdskonto anslutet';

  @override
  String yourAccountNotConnected(String provider) {
    return 'Inget $provider-konto anslutet';
  }

  @override
  String yourChatAccountNotLinked(String provider) {
    return 'Inget $provider-konto länkat';
  }

  @override
  String get demoUnavailableAccount =>
      'I demon är du en tillfällig gäst, så det finns inget konto att ändra: inget användarnamn, ingen profil och inga anslutna konton.';

  @override
  String get onboardingStepYou => 'Du';

  @override
  String get onboardingYouTitle => 'Välj ditt användarnamn';

  @override
  String get onboardingYouSubtitle =>
      'Ditt användarnamn är hur andra nämner dig och hur ditt arbete märks. Du kan ändra det och ditt visningsnamn senare under Inställningar → Du → Profil.';

  @override
  String get onboardingWorkspaceSubtitle =>
      'Namnge din första arbetsyta: ett projekt, ett team eller ett initiativ. Du kan lägga till en logotyp nu och koppla förråd senare under Inställningar → Arbetsyta → Arkiv.';

  @override
  String get onboardingSandboxSubtitle =>
      'Agenter körs i en sandlåda, så de kan inte påverka resten av din dator. Du kan hoppa över det nu och slå på det senare under Inställningar → Server → Sandlåda.';

  @override
  String get onboardingVoiceSubtitle =>
      'Välj en talmodell och installera den för att diktera meddelanden till skrivfältet. Parakeet TDT v3, den rekommenderade modellen, är snabb och flerspråkig och körs på din server. Du kan hoppa över det och slå på det senare under Inställningar → Server → Röst- och mötesmodeller.';

  @override
  String signInErrorAccountAlreadyBound(String provider) {
    return 'Det här $provider-kontot är redan anslutet till en annan person på den här servern. Logga in med ett annat $provider-konto.';
  }

  @override
  String forgeTokenExpiresOn(String date) {
    return 'Token går ut $date';
  }

  @override
  String forgeTokenExpiredOn(String date) {
    return 'Token gick ut $date. Klistra in en ny för att fortsätta.';
  }

  @override
  String personTokenUnreachable(String forge) {
    return '$forge kunde inte nås för att kontrollera token. Försök igen om en stund.';
  }

  @override
  String personTokenRejected(String forge) {
    return '$forge godkänner inte token. Kontrollera att du kopierat hela den och att den inte har återkallats.';
  }

  @override
  String personTokenWrongKind(String forge) {
    return 'Det här är ingen personlig token. Klistra in en personlig åtkomsttoken från ditt eget $forge-konto, inte en token för ett projekt, en grupp, en arbetsyta eller en bot.';
  }

  @override
  String personTokenNarrowScope(String scope) {
    return 'Token saknar behörigheten $scope, som granskning och kommentarer kräver. Skapa en som har den.';
  }

  @override
  String get personTokenExpired =>
      'Token har gått ut. Skapa en ny och klistra in den här.';

  @override
  String get settingsCommitSigningTrustAgents =>
      'Agenter du startar kan göra commits signerade som dig, i vilket arkiv de än arbetar. Om du tar bort nyckeln här upphör det direkt: körningar som redan pågår signerar inget mer.';

  @override
  String connectRotateKeyFailed(String error) {
    return 'Nyckeln roterades inte, och inget ändrades: $error Försök igen.';
  }

  @override
  String get noWorkspaceInviteTitle => 'Du är inte i någon arbetsyta än';

  @override
  String get noWorkspaceInviteBody =>
      'En arbetsytadministratör måste bjuda in dig, eller så kan serverägaren skapa en arbetsyta åt dig. Den öppnas här så snart du har lagts till.';

  @override
  String noWorkspaceSignedInAs(String name) {
    return 'Inloggad som $name';
  }

  @override
  String get noWorkspaceCheckAgain => 'Kontrollera igen';

  @override
  String get noWorkspaceSignOut => 'Logga ut';

  @override
  String get workspaceCreateOwnerOnly =>
      'Bara serverägaren kan skapa arbetsytor. Be om att få en skapad, eller be en arbetsytadministratör att bjuda in dig.';

  @override
  String repoLinkNoWorkspaceToAddTo(String repo) {
    return '$repo finns inte i någon av dina arbetsytor, och du är inte i någon arbetsyta att lägga till det i. Be en arbetsytadministratör att bjuda in dig.';
  }

  @override
  String get serverOwnerOnly => 'Bara serverägaren kan göra det här';

  @override
  String get ideCodeServerOwnerOnlyHint =>
      'Den fullständiga editorn körs på serverns egen maskin, så bara serverägaren kan öppna den. Du kan fortfarande öppna och redigera filer från Explorer.';

  @override
  String get terminalSandboxedBadge => 'Sandlåda';

  @override
  String get terminalSandboxedHint =>
      'Körs i en sandlåda inom den här arbetsytans mappar, så vissa värdverktyg och sökvägar finns inte här.';

  @override
  String get terminalHostShellOwnerOnly =>
      'Värdskalet körs på servern utan sandlåda, så bara serverägaren kan öppna ett. En vanlig terminal körs i sandlådan.';

  @override
  String get terminalOutsideWorkspace =>
      'En terminal kan bara öppnas inom den här arbetsytans egna mappar.';

  @override
  String get environmentHostOwnerOnly =>
      'Bara serverägaren kan spara eller godkänna en miljö som körs på serverns värd. En arbetsytadministratör kan använda en som körs i en rigg.';

  @override
  String get settingsCommitsNoHooks =>
      'Commits du gör i appens egna editor kör inga Git-hooks från arkivet, precis som med git commit --no-verify: servern kör Git på sin egen värd, i ett träd som agenter och pull requests kan ändra.';

  @override
  String get mcpTokenDescription =>
      'MCP-klienter skickar den här token med varje begäran, som en Authorization: Bearer-header. Servern skapar den vid första start; du kan rotera den men inte ta bort den.';

  @override
  String get mcpShowToken => 'Visa token';

  @override
  String get mcpHideToken => 'Dölj token';

  @override
  String get mcpRotateToken => 'Rotera token';

  @override
  String get mcpRotateTokenTitle => 'Rotera MCP-token?';

  @override
  String get mcpRotateTokenBody =>
      'Servern byter direkt till en ny token. Varje MCP-klient som fortfarande använder den nuvarande nekas tills du ger den den nya.';

  @override
  String get mcpTokenRotated => 'Token roterad. Ge dina MCP-klienter den nya.';

  @override
  String get mcpOwnerOnlyTitle => 'MCP-slutpunkten är till för serverägaren';

  @override
  String get mcpOwnerOnlyBody =>
      'Dess token öppnar varje verktyg på den här servern, så bara serverägaren kan se den, rotera den eller starta och stoppa slutpunkten.';

  @override
  String get activityRotatedMcpToken => 'Roterade MCP-token';

  @override
  String get connectRotateKeyRetireFailedTitle =>
      'Connect kunde inte fasa ut den gamla nyckeln';

  @override
  String get connectRotateKeyForceBody =>
      'Inget ändrades. Om du roterar ändå får servern sin nya nyckel, men den gamla identiteten förblir användbar hos Connect tills dess inloggningar går ut.';

  @override
  String get connectRotateKeyAnyway => 'Rotera ändå';

  @override
  String get settingsAuditLog => 'Granskningslogg';

  @override
  String get settingsAuditLogDescription =>
      'Vem som ändrade vad, var och hur det slutade, på hela servern och i varje arbetsyta du administrerar. Serveråtgärder registrerar argumentnamn, aldrig deras värden.';

  @override
  String get auditLogNoAccessTitle => 'Endast administratörer';

  @override
  String get auditLogNoAccess =>
      'Granskningsloggen omfattar servern och de arbetsytor du administrerar. Du administrerar inga arbetsytor, så det finns inget att visa.';

  @override
  String get auditLogSourceServer => 'Server';

  @override
  String get auditLogSourceWorkspace => 'Arbetsyta';

  @override
  String get auditLogAddFilter => 'Filter';

  @override
  String get auditLogFilterOptionsHint => 'Filtrera…';

  @override
  String get auditLogFilterActor => 'Person';

  @override
  String get auditLogFilterSource => 'Arbetsyta';

  @override
  String get auditLogFilterOutcome => 'Resultat';

  @override
  String get auditLogFilterTime => 'Tid';

  @override
  String auditLogFilterChip(String category, String values) {
    return '$category: $values';
  }

  @override
  String auditLogFilterChipMore(String values, int count) {
    return '$values +$count';
  }

  @override
  String get auditLogOutcomeOk => 'Lyckades';

  @override
  String get auditLogOutcomeDenied => 'Nekad';

  @override
  String get auditLogOutcomeFailed => 'Misslyckades';

  @override
  String get auditLogTimeAtOrAfter => 'Vid eller efter';

  @override
  String get auditLogTimeAfter => 'Efter';

  @override
  String get auditLogTimeBefore => 'Före';

  @override
  String get auditLogTimeAtOrBefore => 'Vid eller före';

  @override
  String auditLogTimeChip(String operator, String time) {
    return 'Tid $operator $time';
  }

  @override
  String get auditLogTimePresetHour => '1 timme sedan';

  @override
  String get auditLogTimePresetDay => '24 timmar sedan';

  @override
  String get auditLogTimePresetWeek => '7 dagar sedan';

  @override
  String get auditLogTimePresetMonth => '30 dagar sedan';

  @override
  String get auditLogTimeExact => 'Exakt tid';

  @override
  String get auditLogTimeInvalid => 'Använd YYYY-MM-DD, eventuellt med HH:MM';

  @override
  String get auditLogTimeAdd => 'Lägg till';

  @override
  String repoAccessReplacedTitle(String repo) {
    return '$repo pekar nu på ett annat arkiv';
  }

  @override
  String repoAccessReplacedBody(String forge) {
    return 'Den här sökvägen pekar nu på ett annat arkiv på $forge. Koppla om den för att fortsätta använda den.';
  }

  @override
  String get repoRelink => 'Koppla om';

  @override
  String repoRelinked(String repo) {
    return 'Omkopplade $repo.';
  }

  @override
  String get repoCodeRepoReplaced =>
      'Den här sökvägen pekar nu på ett annat arkiv. En arbetsytadministratör måste koppla om den innan den kan användas.';

  @override
  String repoCodeForgeCannotRead(String forge) {
    return 'Ditt $forge-konto kan inte läsa det här arkivet.';
  }

  @override
  String repoCodeForgeUnconfirmed(String forge) {
    return 'Kunde inte bekräfta din åtkomst till $forge. Försök igen.';
  }

  @override
  String get repoCodeForgeCannotReadUnnamed =>
      'Ditt forge-konto kan inte läsa det här arkivet.';

  @override
  String get repoCodeForgeUnconfirmedUnnamed =>
      'Kunde inte bekräfta din åtkomst till forge. Försök igen.';

  @override
  String get repoPathHostPath =>
      'Bara serverägaren kan koppla en mapp som ligger utanför den här arbetsytans lagring.';

  @override
  String get repoPathMissing => 'Det finns inget på den sökvägen på servern.';

  @override
  String get repoPathDataDir =>
      'Ett arkiv kan inte peka in i serverns datamapp.';

  @override
  String get repoPathWorkspaceRoot =>
      'Ett arkiv kan inte vara arbetsytans egen mapp.';

  @override
  String get repoPathOriginMismatch => 'Den mappens origin är ett annat arkiv.';

  @override
  String repoGrantNeedsSignIn(String forge) {
    return 'Sparat. Personen behöver logga in på $forge innan den kan öppna det här arkivet.';
  }

  @override
  String repoGrantCannotRead(String forge) {
    return 'Sparat. Deras $forge-konto kan inte läsa arkivet ännu, så det döljs för dem.';
  }

  @override
  String repoGrantUnconfirmed(String forge) {
    return 'Sparat. Kunde inte bekräfta deras $forge-åtkomst just nu.';
  }

  @override
  String repoLinkAskOwnerToAdd(String repo) {
    return '$repo är inte kopplat i någon av dina arbetsytor. Be serverägaren att lägga till det.';
  }

  @override
  String get reposEmptyAskOwner =>
      'Serverägaren lägger till arkiv från serverns mappar.';

  @override
  String get accountEmailUnconfirmedHint =>
      'Bara du har angett den här adressen. Enkel inloggning matchar den inte förrän serverägaren bekräftar den.';

  @override
  String get settingsServerPeople => 'Personer';

  @override
  String get settingsServerPeopleDescription =>
      'Alla med ett konto på den här servern, och om deras e-postadress är bekräftad.';

  @override
  String get serverPeopleLabel => 'Konton';

  @override
  String get serverPeopleOwnerOnly =>
      'Bara serverägaren kan se allas konton och bekräfta e-postadresser.';

  @override
  String get serverPeopleEmailNotConfirmed => 'E-post ej bekräftad';

  @override
  String get serverPeopleConfirmEmail => 'Bekräfta e-post';

  @override
  String serverPeopleConfirmEmailBody(String email, String name) {
    return 'Bekräfta att $email tillhör $name? Enkel inloggning kopplar den här adressen till deras konto.';
  }

  @override
  String serverPeopleEmailConfirmed(String email) {
    return 'Bekräftade $email.';
  }

  @override
  String get runSandboxUnavailableTitle =>
      'Agenter behöver en sandlåda på den här servern';

  @override
  String get runSandboxUnavailable =>
      'Den här servern har ingen sandlåda, så bara dess ägare kan köra agenter här. Ägaren kan installera sandlådan eller stänga av sandlådan för alla.';

  @override
  String get repoPathIssueHostPath =>
      'Den här mappen ligger utanför arbetsytans lagring. Bekräfta att den här servern får använda den.';

  @override
  String get repoPathIssueHostPathAskOwner =>
      'Den här mappen ligger utanför arbetsytans lagring. Bara serverägaren kan bekräfta den.';

  @override
  String get repoPathIssueMissing =>
      'Det finns inget på den här sökvägen på servern längre. Ta bort det här arkivet och lägg till det igen från dess nuvarande mapp.';

  @override
  String get repoPathIssueUnusable =>
      'Den här mappen kan inte användas som arkiv. Ta bort den och lägg till arkivet från en annan mapp.';

  @override
  String get repoPathConfirm => 'Bekräfta';

  @override
  String get repoPathConfirmAll => 'Bekräfta alla';

  @override
  String repoPathConfirmAllTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mappar ligger utanför arbetsytans lagring',
      one: '1 mapp ligger utanför arbetsytans lagring',
    );
    return '$_temp0';
  }

  @override
  String get repoPathConfirmAllBody =>
      'Bekräfta att den här servern får använda dem. Varje arkiv kontrolleras igen med din åtkomst.';

  @override
  String repoCodeNeedsSignIn(String provider) {
    return 'Logga in på $provider för att se det här arkivets kod.';
  }

  @override
  String get repoCodeSignIn => 'Logga in';

  @override
  String get ideContentSearchFailed => 'Kunde inte söka i filer';

  @override
  String get ideWorktreeFileUnavailable =>
      'Den här filen är inte tillgänglig i det här arbetsträdet.';

  @override
  String get ideChangesLoadFailed => 'Kunde inte läsa in ändringarna';

  @override
  String repoCodeRepoReplacedOn(String forge) {
    return 'Den här sökvägen pekar nu på ett annat arkiv på $forge. En arbetsytadministratör måste koppla om den innan den kan användas.';
  }

  @override
  String get backupRestoreServerOwnerOnly =>
      'Bara serverägaren kan återställa säkerhetskopior. Du kan fortfarande ladda ner dem.';

  @override
  String get terminalReadOnlyBadge => 'Skrivskyddad';

  @override
  String get terminalReadOnlyHint =>
      'Du kan titta på den här terminalen. Att skriva i den, ändra storlek på den eller stoppa den kräver skrivåtkomst till varje arkiv i den här konversationen.';

  @override
  String get environmentOperateNeedsWrite =>
      'Du kan titta på den här miljön. Att starta, stoppa eller starta om den kräver skrivåtkomst till varje arkiv i konversationen.';

  @override
  String get environmentHostApprovalOwner =>
      'Körs på den här servern. Godkänn den för att låta den starta.';

  @override
  String get environmentHostApprovalMember =>
      'Körs på den här servern. Serverägaren måste godkänna den innan den kan starta.';

  @override
  String get environmentHostApprove => 'Godkänn';

  @override
  String get environmentHostApproveNeedsAdmin =>
      'Godkänn den som arbetsytadministratör: bara en administratörs kopia visar hemliga värden, och vid godkännande sparas de tillbaka.';

  @override
  String get environmentHostUnapproved =>
      'Serverägaren har ännu inte godkänt den här miljön, så den kan inte köras på den här servern.';

  @override
  String get environmentHostUnapprovedOwner =>
      'Du har ännu inte godkänt den här miljön. Den körs på den här servern och startar när du godkänner dess definition.';

  @override
  String get environmentHostApprovalReview => 'Granska och godkänn';

  @override
  String spaceAccessNeedsSignIn(String provider) {
    return 'Logga in på $provider för att öppna den här ytan.';
  }

  @override
  String spaceAccessForgeCannotRead(String forge) {
    return 'Ditt $forge-konto kan inte läsa ett arkiv som den här ytan använder.';
  }

  @override
  String get spaceAccessForgeCannotReadUnnamed =>
      'Ditt forge-konto kan inte läsa ett arkiv som den här ytan använder.';

  @override
  String get spaceAccessNoGrant =>
      'Du har ingen läsåtkomst till ett arkiv som den här ytan använder. En arbetsytadministratör kan ge dig den.';

  @override
  String get spaceAccessFailed => 'Den här ytan kunde inte öppnas.';

  @override
  String get contextExplorerRefused =>
      'Kontextfördelningen är inte tillgänglig i den här sessionen.';

  @override
  String get repoLinkForgeRemoteRequired =>
      'Ett kopplat arkiv behöver både en ägare och ett arkivnamn.';

  @override
  String get repoCodeNoReadGrant =>
      'Du har inte läsåtkomst till det här arkivet. En arbetsytadministratör kan ge den.';

  @override
  String get repoCodeNoWriteGrant =>
      'Du kan läsa det här arkivet men inte ändra det. En arbetsytadministratör kan ge skrivåtkomst.';

  @override
  String get repoCodeNoReviewGrant =>
      'Du kan läsa det här arkivet men inte granska det. En arbetsytadministratör kan ge granskningsåtkomst.';

  @override
  String get rigWatchOnlyBadge => 'Endast visning';

  @override
  String get rigWatchOnlyHint =>
      'Du kan titta på den här maskinen. Att styra den, vidarebefordra dess portar, klistra in i den eller släppa filer på den kräver skrivåtkomst till alla arkiv i den här ytan.';

  @override
  String get rigStartNeedsWrite =>
      'Att starta en maskin här kräver skrivåtkomst till alla arkiv i den här ytan. En arbetsytadministratör kan ge den.';

  @override
  String get rigViewRefused =>
      'Du kan inte visa den här maskinen. Den tillhör en yta som du inte har läsåtkomst till.';

  @override
  String get rigPortsWatchOnly =>
      'Att ändra dessa portar kräver skrivåtkomst till alla arkiv i den här ytan.';

  @override
  String get rigHolderOnly =>
      'Bara personen som maskinen öppnades för kan styra den. Den använder personens egna inloggningar.';

  @override
  String get rigHolderOnlyHint =>
      'Du kan titta på den här maskinen. Den använder inloggningarna för personen den öppnades för, så bara den personen kan styra den, vidarebefordra dess portar, klistra in i den eller släppa filer på den.';

  @override
  String get refusalStorageBusy =>
      'Serverns databas är upptagen just nu. Försök igen om en stund.';

  @override
  String get refusalStorageFull =>
      'Servern har slut på diskutrymme, så inget kan sparas. Serverägaren måste frigöra lite utrymme.';

  @override
  String get refusalStorageDamaged =>
      'Den här arbetsytans data är skadad. Serverägaren måste återställa den från en säkerhetskopia.';

  @override
  String get refusalStorageReadOnly =>
      'Den här arbetsytan är skrivskyddad tills serverägaren återställer den från en säkerhetskopia, så ändringar kan inte sparas.';

  @override
  String get refusalStorageNewerSchema =>
      'Den här datan skrevs av en nyare version av servern. Uppdatera servern och försök sedan igen.';

  @override
  String get refusalStorageForeignFile =>
      'Servern hittade en databasfil som den inte skrev. Serverägaren måste kontrollera serverns datamapp.';

  @override
  String get refusalWorkspaceDeleted => 'Den här arbetsytan togs bort.';

  @override
  String get refusalIdempotencyInProgress =>
      'Den här begäran behandlas fortfarande. Vänta tills den är klar och kontrollera sedan resultatet.';

  @override
  String get refusalImportMissingSource =>
      'Det finns ingen fil på den sökvägen på servern. Inget ersattes.';

  @override
  String get refusalImportDamaged =>
      'Filen är skadad och kan inte återställas. Inget ersattes.';

  @override
  String get refusalImportChecksumMismatch =>
      'Filen stämmer inte med kontrollsumman som säkerhetskopian registrerade, så den kan ha ändrats eller skadats. Inget ersattes.';

  @override
  String get refusalImportNewerSchema =>
      'Filen skrevs av en nyare version av servern. Uppdatera servern för att återställa den. Inget ersattes.';

  @override
  String get refusalImportForeignFile =>
      'Filen är inte en arbetsytedatabas. Inget ersattes.';

  @override
  String get refusalImportSchemaMismatch =>
      'Filen kunde inte konverteras till den här serverns format. Inget ersattes.';

  @override
  String get refusalImportRouteConflict =>
      'Filen innehåller länkar som hör till en annan arbetsyta på den här servern, och en återställning skulle ta över dem. Inget ersattes.';

  @override
  String get workspaceReadOnlyBannerTitle =>
      'Den här arbetsytan är skrivskyddad';

  @override
  String get workspaceReadOnlyBannerBody =>
      'Dess data klarade inte en integritetskontroll, så ändringar kan inte sparas. Allt går fortfarande att läsa. Serverägaren kan återställa den från en säkerhetskopia.';

  @override
  String get workspaceReadOnlyBannerOwnerBody =>
      'Dess data klarade inte en integritetskontroll, så ändringar kan inte sparas. Allt går fortfarande att läsa. Återställ den från en säkerhetskopia för att göra den skrivbar igen.';

  @override
  String get workspaceReadOnlyBannerAction => 'Öppna säkerhetskopior';

  @override
  String get serverNoticesLabel => 'Kräver din uppmärksamhet';

  @override
  String get serverNoticeReadOnlyStatus => 'Skrivskyddad';

  @override
  String serverNoticeSince(String time) {
    return 'Sedan $time';
  }

  @override
  String get serverNoticeReadOnlyBody =>
      'Dess databas klarade inte en integritetskontroll, så den går att läsa men nekar alla ändringar. Återställ den från en säkerhetskopia i listorna nedan; dess senaste fungerande kopia behålls tills dess.';

  @override
  String get serverNoticeDetails => 'Detaljer';

  @override
  String get backupSnapshotUnverified => 'Overifierad';

  @override
  String get backupSnapshotUnverifiedNote =>
      'Den här ögonblicksbilden går inte att verifiera. Den blev aldrig klar, eller togs innan ögonblicksbilder registrerade kontrollsummor, så den kan inte återställa hela installationen. Arbetsytefilerna i den kan fortfarande återställas en i taget.';

  @override
  String get backupSnapshotLastGoodCopy => 'Senaste fungerande kopia';

  @override
  String get backupSnapshotLastGoodCopyNote =>
      'Behålls eftersom den innehåller den senaste fungerande kopian av en skadad arbetsyta. Rensningen lämnar den orörd tills arbetsytan har återställts.';

  @override
  String get backupDeleteLastGoodCopyDescription =>
      'Det här är den senaste fungerande kopian av en skadad arbetsyta. Tar du bort den finns inget kvar att återställa arbetsytan från.';

  @override
  String backupRestoreHeldBack(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count behörigheter hölls tillbaka för din granskning. De visas överst på sidan.',
      one:
          '1 behörighet hölls tillbaka för din granskning. Den visas överst på sidan.',
    );
    return '$_temp0';
  }

  @override
  String get importHoldsLabel => 'Tillbakahållna från återställda kopior';

  @override
  String get importHoldsExplainer =>
      'En återställd kopia kan inte ge någon behörighet på den här servern på egen hand. Dessa behörigheter fanns i den: godkänn en för att ge den igen, eller avvisa den för att ta bort den.';

  @override
  String importHoldPolicyAllow(String action) {
    return 'Agenter får göra detta utan godkännande: $action';
  }

  @override
  String importHoldPolicyPrompt(String action) {
    return 'Agenter får göra detta när en person har godkänt det: $action';
  }

  @override
  String importHoldCommand(String command) {
    return 'Kör kommandon som börjar med $command';
  }

  @override
  String get importHoldScopeWorkspace => 'Överallt i den här arbetsytan';

  @override
  String importHoldScopeSpace(String space) {
    return 'I ytan $space';
  }

  @override
  String importHoldScopeAgent(String agent) {
    return 'För agenten $agent';
  }

  @override
  String importHoldSandboxExec(String path) {
    return 'Sandlådor får köra $path';
  }

  @override
  String importHoldRepoWrite(String person, String repo) {
    return '$person får ändra $repo';
  }

  @override
  String importHoldRepoReview(String person, String repo) {
    return '$person får granska pull requests i $repo';
  }

  @override
  String importHoldRepoOther(String person, String repo, String level) {
    return '$person får $level-åtkomst till $repo';
  }

  @override
  String importHoldMemberRole(String person, String role) {
    return '$person får rollen $role';
  }

  @override
  String importHoldInvite(String role) {
    return 'En öppen inbjudan med rollen $role';
  }

  @override
  String importHoldInviteWithRepos(int count, String role) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'En öppen inbjudan med rollen $role och granska- eller skrivåtkomst till $count arkiv',
      one:
          'En öppen inbjudan med rollen $role och granska- eller skrivåtkomst till 1 arkiv',
    );
    return '$_temp0';
  }

  @override
  String get importHoldUnknown =>
      'En behörighet som den här versionen av appen inte kan beskriva';

  @override
  String importHoldRestoredAt(String time) {
    return 'Återställd $time';
  }

  @override
  String get importHoldAccept => 'Godkänn';

  @override
  String get importHoldDismiss => 'Avvisa';

  @override
  String get importHoldAcceptTitle => 'Ge den här behörigheten?';

  @override
  String importHoldAcceptBody(String permission) {
    return '$permission\n\nOm du godkänner ges den direkt på servern.';
  }

  @override
  String get importHoldAccepted => 'Behörigheten gavs.';

  @override
  String get importHoldNotApplied =>
      'Ingenting gavs: den det gällde finns inte längre i den här arbetsytan.';

  @override
  String get mcpWorkspaceServers => 'MCP-servrar för arbetsytan';

  @override
  String get mcpWorkspaceServersDescription =>
      'Varje agentkörning i den här arbetsytan får dessa servrars verktyg, i Claude Code och i den inbyggda harnessen. Control Center ansluter till varje server och vidarebefordrar dess verktyg.';

  @override
  String get mcpWorkspaceServersAdminsOnly =>
      'Bara administratörer för arbetsytan kan se och ändra MCP-servrarna för den här arbetsytan.';

  @override
  String get mcpWorkspaceServersUnavailable =>
      'MCP-servrar för arbetsytan finns inte på den anslutna servern.';

  @override
  String get mcpWorkspaceServersEmpty => 'Inga MCP-servrar för arbetsytan ännu';

  @override
  String get mcpWorkspaceServersEmptyDescription =>
      'Lägg till en server så att varje agentkörning i den här arbetsytan får dess verktyg.';

  @override
  String get mcpAddServer => 'Lägg till server';

  @override
  String get mcpStatusAwaitingApproval => 'Väntar på godkännande';

  @override
  String get mcpPublicAddressesOnly => 'Endast publika adresser';

  @override
  String get mcpApproveServer => 'Godkänn';

  @override
  String get mcpApprovalStdioOwner =>
      'Den här servern kör ett kommando på servervärden, som serverns användare. Den startar inte förrän du godkänner den.';

  @override
  String get mcpApprovalStdioMember =>
      'Den här servern kör ett kommando på servervärden, så den startar inte förrän serverägaren godkänner den.';

  @override
  String get mcpApprovalRemoteOwner =>
      'Den här servern kan bara nå publika adresser. Godkänn den för att låta den nå värdens privata nätverk också, till exempel localhost och det lokala nätverket.';

  @override
  String get mcpApprovalRemoteMember =>
      'Den här servern kan bara nå publika adresser tills serverägaren godkänner den.';

  @override
  String get mcpServersSettingsSubtitle =>
      'Den inbyggda MCP-servern och de MCP-servrar vars verktyg agentkörningar i den här arbetsytan får.';

  @override
  String get mcpPersonalServers => 'Dina MCP-servrar';

  @override
  String get mcpPersonalServersDescription =>
      'Bara du ser de här servrarna, och bara agentkörningar du startar i den här arbetsytan får deras verktyg.';

  @override
  String get mcpPersonalServersUnavailable =>
      'Dina egna MCP-servrar finns inte på den anslutna servern.';

  @override
  String get mcpPersonalServersEmpty => 'Inga egna MCP-servrar än';

  @override
  String get mcpPersonalServersEmptyDescription =>
      'Lägg till en server så att agentkörningar du startar i den här arbetsytan får dess verktyg.';

  @override
  String get mcpServerEditorPersonalOwner =>
      'Bara agentkörningar du startar i den här arbetsytan använder den. Som serverägare godkänns den när du sparar.';

  @override
  String get mcpServerEditorPersonalMember =>
      'Bara agentkörningar du startar i den här arbetsytan använder den. Den når bara publika adresser.';

  @override
  String get mcpServerSignInNeeded =>
      'Logga in för att använda den här serverns verktyg.';

  @override
  String get mcpServerSignIn => 'Logga in';

  @override
  String mcpServerSignInTitle(String name) {
    return 'Logga in på $name';
  }

  @override
  String mcpServerSignInWrongCode(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count försök kvar.',
      one: '1 försök kvar.',
    );
    return 'Det är inte koden webbläsaren visade. $_temp0';
  }

  @override
  String get mcpServerSignInEnded =>
      'Det tog för lång tid, nekades eller så angavs för många felaktiga koder. Börja om för att få en ny inloggningssida.';

  @override
  String get mcpServerSignInStartAgain => 'Börja om';

  @override
  String mcpServerSignedIn(String name) {
    return 'Inloggad på $name.';
  }

  @override
  String get mcpRemoveServer => 'Ta bort server';

  @override
  String mcpRemoveServerTitle(String name) {
    return 'Ta bort $name?';
  }

  @override
  String get mcpRemoveServerBody =>
      'Agentkörningar förlorar den här serverns verktyg, och dess lagrade hemliga värden raderas.';

  @override
  String mcpServerEnabledToggle(String name) {
    return 'Slå på eller av $name';
  }

  @override
  String get mcpServerEditorAddTitle => 'Lägg till MCP-server';

  @override
  String mcpServerEditorEditTitle(String name) {
    return 'Redigera $name';
  }

  @override
  String get mcpServerNameHelper =>
      'Bokstäver, siffror, bindestreck och understreck. Agenter ser dess verktyg under det här namnet.';

  @override
  String get mcpServerNameInvalid =>
      'Använd upp till 24 bokstäver, siffror, bindestreck eller understreck, med början på en bokstav eller siffra.';

  @override
  String get mcpServerNameTaken =>
      'En annan server här har redan det här namnet.';

  @override
  String get mcpServerTransportLabel => 'Transporttyp';

  @override
  String get mcpServerTransportStdio => 'Kommando';

  @override
  String get mcpServerTransportHttp => 'HTTP';

  @override
  String get mcpServerTransportSse => 'SSE';

  @override
  String get mcpServerCommandLabel => 'Kommando';

  @override
  String get mcpServerCommandRequired => 'Ange kommandot som ska köras.';

  @override
  String get mcpServerArgsLabel => 'Argument';

  @override
  String get mcpServerArgsHelper => 'Ett argument per rad.';

  @override
  String get mcpServerUrlLabel => 'URL';

  @override
  String get mcpServerUrlInvalid =>
      'Ange en http- eller https-URL utan användarnamn, lösenord eller #fragment.';

  @override
  String get mcpServerEnvLabel => 'Miljövariabler';

  @override
  String get mcpServerHeadersLabel => 'Headers';

  @override
  String get mcpServerOauthClientTitle => 'OAuth-klient';

  @override
  String get mcpServerOauthClientDescription =>
      'Endast för en server som bara loggar in klienter som registrerats i förväg. Lämna tomt så registrerar Control Center sig själv.';

  @override
  String get mcpServerOauthClientSecretStored =>
      'En hemlighet är sparad. Ange en ny för att ersätta den.';

  @override
  String get mcpServerOauthClientInvalid =>
      'Ange ett klient-ID utan mellanslag. En klienthemlighet kräver ett klient-ID.';

  @override
  String get mcpServerRegistrationRefused =>
      'Den här servern loggar bara in klienter som registrerats i förväg. Redigera servern och ange ett OAuth-klient-ID.';

  @override
  String get mcpServerSecretsDescription =>
      'Värden lagras som hemligheter och visas aldrig igen.';

  @override
  String get mcpServerHeadersExample =>
      'Till exempel en Authorization-header med en bearer-token.';

  @override
  String get mcpServerEnvAdd => 'Lägg till variabel';

  @override
  String get mcpServerHeaderAdd => 'Lägg till header';

  @override
  String get mcpServerSecretValueHint => 'Värde';

  @override
  String get mcpServerSecretNewValueHint => 'Nytt värde';

  @override
  String get mcpServerSecretReplace => 'Ersätt värde';

  @override
  String get mcpServerSecretUndo => 'Ångra';

  @override
  String get mcpServerSecretRemovedOnSave => 'Tas bort vid sparande';

  @override
  String mcpServerEnvNameInvalid(String name) {
    return '$name är inte ett giltigt variabelnamn. Använd bokstäver, siffror och understreck, och börja inte med en siffra.';
  }

  @override
  String mcpServerHeaderNameInvalid(String name) {
    return '$name kan inte sättas. Använd ett giltigt headernamn som anslutningen inte hanterar själv.';
  }

  @override
  String get mcpServerTransportDropsValues =>
      'Om du byter transport tas de lagrade värdena bort.';

  @override
  String get mcpServerEnabledDescription =>
      'När den är av startas inte servern och agenter ser inte dess verktyg.';

  @override
  String get mcpServerEditorStdioMember =>
      'Den körs på servervärden, så den startar inte förrän serverägaren godkänner den. Om du ändrar hur den startar krävs godkännande igen.';

  @override
  String get mcpServerEditorRemoteMember =>
      'Den når bara publika adresser tills serverägaren godkänner den. Om du ändrar hur den ansluter krävs godkännande igen.';

  @override
  String get mcpServerEditorStdioOwner =>
      'Den körs på servervärden som serverns användare. Att spara godkänner den.';

  @override
  String get mcpServerEditorRemoteOwner =>
      'Att spara godkänner att den också når värdens privata nätverk.';

  @override
  String get mcpServerRefusedInvalid =>
      'Control Center kunde inte spara den här servern. Kontrollera dess inställningar och försök igen.';

  @override
  String get mcpServerNotFound =>
      'Den här servern finns inte längre. Någon kan ha tagit bort den.';

  @override
  String get scriptToolCalls => 'Verktygsanrop';

  @override
  String scriptCallCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count anrop',
      one: '1 anrop',
    );
    return '$_temp0';
  }

  @override
  String scriptCallsRunning(int count) {
    return '$count körs';
  }

  @override
  String scriptCallsOk(int count) {
    return '$count ok';
  }

  @override
  String scriptCallsFailed(int count) {
    return '$count misslyckades';
  }

  @override
  String scriptCallsDenied(int count) {
    return '$count nekade';
  }

  @override
  String scriptCallsCancelled(int count) {
    return '$count avbrutna';
  }

  @override
  String scriptCallsQueued(int count) {
    return '$count i kö';
  }

  @override
  String scriptCallsSkipped(int count) {
    return '$count hoppade över';
  }

  @override
  String get scriptStepQueued => 'I kö';

  @override
  String get scriptStepSkipped => 'Hoppad över';

  @override
  String get scriptGroupLoop => 'Loop';

  @override
  String get scriptGroupEach => 'För varje';

  @override
  String get scriptGroupParallel => 'Parallellt';

  @override
  String get scriptGroupFunction => 'Funktion';

  @override
  String scriptCallsHidden(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Visa ytterligare $count anrop',
      one: 'Visa ytterligare 1 anrop',
    );
    return '$_temp0';
  }

  @override
  String get scriptCallsUnplaced => 'Anrop som inte placerats i skriptet';

  @override
  String get scriptToolComputed => 'Verktyg';

  @override
  String scriptStepSemantics(String subject, String state) {
    return '$subject, $state';
  }

  @override
  String get scriptSourceLabel => 'Skript';

  @override
  String scriptSourceLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count rader',
      one: '1 rad',
    );
    return '$_temp0';
  }

  @override
  String get scriptStateRunning => 'Körs';

  @override
  String get scriptStateCompleted => 'Slutförd';

  @override
  String get scriptStateFailed => 'Misslyckades';

  @override
  String get scriptStateTimedOut => 'Tiden gick ut';

  @override
  String get scriptStateCancelled => 'Avbruten';

  @override
  String get scriptStateMemoryExceeded => 'Slut på minne';

  @override
  String get scriptStateOutputExceeded => 'För mycket utdata';

  @override
  String get scriptStateSandboxError => 'Fel i sandlådan';

  @override
  String get scriptStateRefused => 'Nekad';

  @override
  String get transcriptToolDenied => 'Nekad';

  @override
  String get transcriptStatusRunningScript => 'Kör ett skript…';

  @override
  String get scriptOriginLine => 'Från ett skript som agenten kör';

  @override
  String get scriptOriginShow => 'Visa skript';

  @override
  String get codeModeTitle => 'Kodläge';

  @override
  String get codeModeSubtitle =>
      'Agenter kan skriva ett kort skript som anropar deras verktyg i stället för att anropa dem ett i taget.';

  @override
  String get codeModeUnavailable => 'Otillgänglig';

  @override
  String codeModeUnavailableNote(String reason) {
    return 'Den här servern kan inte köra skript, så agenter här anropar sina verktyg ett i taget. Servern säger: $reason';
  }

  @override
  String get codeModeNoReason => 'ingen anledning angavs.';

  @override
  String get codeModeViewExecutions => 'Visa kodkörningar';

  @override
  String get codeModeLimitsLabel => 'Gränser';

  @override
  String get codeModeLimitsSubtitle =>
      'Hur lång tid och hur långt ett skript får gå. Standardvärdena passar de flesta arbetsytor.';

  @override
  String get codeModeLimitsDisclosure => 'Justera gränser';

  @override
  String get codeModeLimitsAtDefaults => 'Standard';

  @override
  String codeModeLimitsChangedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ändrade',
      one: '1 ändrad',
    );
    return '$_temp0';
  }

  @override
  String get codeModeLimitsUseDefaults => 'Använd standardvärden';

  @override
  String get codeModeLimitWallClock => 'Tid per skript';

  @override
  String get codeModeLimitWallClockHelp =>
      'Tid som går åt till att vänta på en person räknas inte.';

  @override
  String get codeModeLimitCpu => 'Processortid';

  @override
  String get codeModeLimitCpuHelp =>
      'Tid som skriptet självt använder för beräkningar.';

  @override
  String get codeModeLimitHeap => 'Minne';

  @override
  String get codeModeLimitHeapHelp =>
      'Minne som skriptet får använda medan det körs.';

  @override
  String get codeModeLimitNestedCalls => 'Verktygsanrop per skript';

  @override
  String get codeModeLimitNestedCallsHelp =>
      'Anrop över gränsen nekas och skriptet får veta varför.';

  @override
  String get codeModeLimitInFlight => 'Anrop samtidigt';

  @override
  String get codeModeLimitInFlightHelp =>
      'Anrop ett skript får ha igång samtidigt.';

  @override
  String get codeModeLimitOutputTokens => 'Utdata som agenten läser';

  @override
  String get codeModeLimitOutputTokensHelp =>
      'Längre utdata kortas ned; agenten kan läsa resten på begäran.';

  @override
  String codeModeLimitRange(String defaultValue, String min, String max) {
    return 'Standard $defaultValue. Från $min till $max.';
  }

  @override
  String codeModeLimitOutOfRange(String min, String max) {
    return 'Ange ett heltal från $min till $max.';
  }

  @override
  String get codeModeSuffixSeconds => 's';

  @override
  String get codeModeSuffixMebibytes => 'MiB';

  @override
  String get codeModeSuffixCalls => 'anrop';

  @override
  String get codeModeSuffixTokens => 'tokens';

  @override
  String codeModeServerCap(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Den här servern kör högst $count skript åt gången, över alla arbetsytor.',
      one:
          'Den här servern kör högst 1 skript åt gången, över alla arbetsytor.',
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
      'Servern känner inte igen en av de här gränserna.';

  @override
  String get codeModeRefusedLimitOutOfRange =>
      'En av de här gränserna ligger utanför vad servern tillåter.';

  @override
  String get codeModeRefusedUnknownSetting =>
      'Servern kände inte igen den inställningen.';

  @override
  String get runsPageTitle => 'Körningar';

  @override
  String get runsPageSubtitle =>
      'Varje agentkörning i den här arbetsytan, nyast först: vad den kördes på, hur den slutade och dess loggar.';

  @override
  String get runsFilterSpace => 'Yta';

  @override
  String get runsFilterConversation => 'Samtal';

  @override
  String get runsFilterRole => 'Roll';

  @override
  String runsFilterChildrenOf(String title) {
    return 'Delsamtal under $title';
  }

  @override
  String get runsFilterModel => 'Modell';

  @override
  String get runsFilterStatus => 'Status';

  @override
  String get runsFilterEndReason => 'Hur den avslutades';

  @override
  String get runsFilterAll => 'Alla';

  @override
  String get runsFilterClear => 'Rensa filter';

  @override
  String get runsEmpty => 'Inga körningar matchar';

  @override
  String get runsEmptyDescription =>
      'Körningar visas här så snart en agent börjar arbeta.';

  @override
  String get runsLoadOlder => 'Läs in äldre körningar';

  @override
  String get runsAllLoaded => 'Inga äldre körningar';

  @override
  String runsLoadOlderFailed(String reason) {
    return 'Äldre körningar kunde inte läsas in: $reason';
  }

  @override
  String runsRowLabel(String conversation, String status, String started) {
    return 'Körning i $conversation, $status, startad $started';
  }

  @override
  String get runsDurationRunning => 'Körs';

  @override
  String get runEndCompleted => 'Slutförd';

  @override
  String get runEndError => 'Misslyckades';

  @override
  String get runEndStoppedByUser => 'Stoppad av en person';

  @override
  String get runEndBudget => 'Budgetgränsen nådd';

  @override
  String get runEndSilence => 'Blev tyst';

  @override
  String get runEndUsageLimit => 'Användningsgräns';

  @override
  String get runEndServerStopped => 'Servern stoppades';

  @override
  String get runEndArchived => 'Stoppad: dess samtal arkiverades';

  @override
  String get runDetailBack => 'Alla körningar';

  @override
  String get runDetailNotFound => 'Den här körningen är inte tillgänglig';

  @override
  String get runDetailStarted => 'Startad';

  @override
  String get runDetailEnded => 'Avslutad';

  @override
  String get runDetailDuration => 'Varaktighet';

  @override
  String get runDetailModel => 'Modell';

  @override
  String get runDetailEndReason => 'Hur den avslutades';

  @override
  String get runDetailConversation => 'Samtal';

  @override
  String get runDetailOpenConversation => 'Öppna samtal';

  @override
  String get runDetailError => 'Fel';

  @override
  String get runDetailSummary => 'Sammanfattning';

  @override
  String get runDetailParent => 'Startad av';

  @override
  String get runDetailChildren => 'Körningar den startade';

  @override
  String get runDetailTranscript => 'Utskrift';

  @override
  String get runDetailRawLog => 'Rå logg';

  @override
  String get runDetailLogPath => 'Loggfil';

  @override
  String get runDetailCopyLogPath => 'Kopiera sökväg till logg';

  @override
  String get runDetailNoLog => 'Den här körningen skrev ingen logg';

  @override
  String get runDetailLogTrimmed => 'Äldre rader trimmades av servern';

  @override
  String get runDetailLogFailed => 'Loggen kunde inte läsas';

  @override
  String get runDetailRecord => 'Körning';

  @override
  String get agentsPanelViewLogs => 'Visa loggar';

  @override
  String get observabilityRunsButton => 'Körningar';

  @override
  String get paletteRuns => 'Agentkörningar';

  @override
  String get codeExecutionsTitle => 'Kodkörningar';

  @override
  String get codeExecutionsSubtitle =>
      'Skript som agenter körde i den här arbetsytan, med alla verktygsanrop de gjorde.';

  @override
  String get codeExecutionsEmpty => 'Inga skript har körts här ännu.';

  @override
  String get codeExecutionsEmptyFiltered =>
      'Inga skript matchar de här filtren.';

  @override
  String get codeExecutionsStatusFilter => 'Resultat';

  @override
  String get codeExecutionsAllOutcomes => 'Alla resultat';

  @override
  String codeExecutionsOutcomeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count resultat',
      one: '1 resultat',
    );
    return '$_temp0';
  }

  @override
  String get codeExecutionsScopeRun => 'Skript från en körning';

  @override
  String get codeExecutionsScopeConversation => 'Skript från ett samtal';

  @override
  String get codeExecutionsShowAll => 'Visa alla';

  @override
  String get codeExecutionUntitled => 'Namnlöst skript';

  @override
  String get codeExecutionRecord => 'Post';

  @override
  String get codeExecutionBackToList => 'Tillbaka till kodkörningar';

  @override
  String get codeExecutionNotFound =>
      'Den här kodkörningen finns inte i den här arbetsytan. Den kan ha tagits bort tillsammans med sin körning.';

  @override
  String get codeExecutionRefusedSpace =>
      'Skriptet kördes i en yta som du inte kan öppna, så dess post förblir dold.';

  @override
  String get codeExecutionOpenRecord => 'Öppna post';

  @override
  String get codeExecutionFactStarted => 'Startad';

  @override
  String get codeExecutionFactDuration => 'Tog';

  @override
  String get codeExecutionFactCalls => 'Verktygsanrop';

  @override
  String get codeExecutionFactSurface => 'Kördes via';

  @override
  String get codeExecutionSurfaceHarness => 'Inbyggd agent';

  @override
  String get codeExecutionSurfaceMcp => 'Extern agent';

  @override
  String get codeExecutionFactCpu => 'Processortid';

  @override
  String get codeExecutionFactMemory => 'Högsta minne';

  @override
  String get codeExecutionOpenConversation => 'Öppna samtal';

  @override
  String get codeExecutionRunScripts => 'Skript i den här körningen';

  @override
  String get codeExecutionScript => 'Skript';

  @override
  String get codeExecutionConsole => 'Konsol';

  @override
  String get codeExecutionOutputTruncated =>
      'Utdata kortades för att få plats i det som sparas.';

  @override
  String get codeExecutionNoPayload =>
      'Skriptet och dess utdata sparas inte längre.';

  @override
  String codeExecutionCallsHeading(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count verktygsanrop',
      one: '1 verktygsanrop',
      zero: 'Verktygsanrop',
    );
    return '$_temp0';
  }

  @override
  String get codeExecutionNoCalls => 'Skriptet anropade inga verktyg.';

  @override
  String get codeExecutionCallCompleted => 'Slutförd';

  @override
  String get codeExecutionCallFailed => 'Misslyckades';

  @override
  String get codeExecutionCallDenied => 'Nekad';

  @override
  String get codeExecutionCallCancelled => 'Avbruten';

  @override
  String get codeExecutionCallTimedOut => 'Tiden gick ut';

  @override
  String get codeExecutionCallUnknownTool => 'Okänt verktyg';

  @override
  String get codeExecutionCallInvalidArgs => 'Ogiltiga argument';

  @override
  String get codeExecutionGateAllowed => 'Tillåten';

  @override
  String get codeExecutionGateApproved => 'Godkänd av en person';

  @override
  String get codeExecutionGateDenied => 'Nekad';

  @override
  String get codeExecutionGateNotReached => 'Inte kontrollerad';

  @override
  String codeExecutionCallWaited(String duration) {
    return 'Väntade $duration på en person';
  }

  @override
  String get codeExecutionCallArguments => 'Argument';

  @override
  String get codeExecutionCallResult => 'Resultat';

  @override
  String codeExecutionCallResultSize(String size) {
    return 'Returnerade $size';
  }

  @override
  String codeExecutionBytes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count byte',
      one: '1 byte',
    );
    return '$_temp0';
  }

  @override
  String get codeExecutionEndedScriptError =>
      'Skriptet kastade ett fel och ingenting fångade upp det.';

  @override
  String codeExecutionEndedScriptErrorNamed(String name) {
    return 'Skriptet kastade $name och ingenting fångade upp det.';
  }

  @override
  String get codeExecutionEndedStalled =>
      'Skriptet väntade på något som aldrig kunde bli klart.';

  @override
  String get codeExecutionEndedCpu => 'Skriptet använde upp sin processortid.';

  @override
  String get codeExecutionEndedHeap => 'Skriptet nådde sin minnesgräns.';

  @override
  String get codeExecutionEndedOutput =>
      'Skriptet skrev mer utdata än vad som är tillåtet.';

  @override
  String get codeExecutionEndedDeadline => 'Skriptet fick slut på tid.';

  @override
  String get codeExecutionEndedCancelled =>
      'Skriptet avbröts innan det var klart.';

  @override
  String get codeExecutionEndedShutdown =>
      'Servern stängdes av medan skriptet kördes.';

  @override
  String get codeExecutionEndedServerStopped =>
      'Servern stoppades medan skriptet kördes. Registreringen stängdes när servern startade igen.';

  @override
  String get codeExecutionEndedInternal =>
      'Programmet som kör skript misslyckades på egen hand.';

  @override
  String get codeExecutionEndedStart =>
      'Programmet som kör skript kunde inte starta.';

  @override
  String get codeExecutionEndedLockdown =>
      'Programmet som kör skript kunde inte låsa sig självt, så skriptet kördes inte.';

  @override
  String get codeExecutionEndedExited =>
      'Programmet som kör skript avslutades innan skriptet var klart.';

  @override
  String get codeExecutionEndedRunnerBrokeRules =>
      'Programmet som kör skript bröt mot reglerna det körs under och stoppades.';

  @override
  String get codeExecutionEndedUnresponsive =>
      'Programmet som kör skript slutade svara och stoppades.';

  @override
  String get codeExecutionEndedHostError =>
      'Servern misslyckades när skriptet kördes.';

  @override
  String get codeExecutionRunningNote =>
      'Körs fortfarande. Verktygsanropen visas här när de är klara, och resultatet när skriptet avslutas.';

  @override
  String codeModeServerWorkspaceShare(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Skripten i en arbetsyta använder högst $count av dem.',
      one: 'Skripten i en arbetsyta använder högst 1 av dem.',
    );
    return '$_temp0';
  }

  @override
  String get wakeOriginGoal => 'Mål';

  @override
  String get wakeOriginGoalCheck => 'Målkontroll';

  @override
  String get wakeOriginGoalReview => 'Målgranskning';

  @override
  String get wakeOriginSchedule => 'Schema';

  @override
  String get wakeOriginWatch => 'Bevakning';

  @override
  String wakeOriginReplyFrom(String source, String agent) {
    String _temp0 = intl.Intl.selectLogic(source, {
      'parent': 'Svar från det överordnade samtalet',
      'other': 'Svar från $agent',
    });
    return '$_temp0';
  }

  @override
  String get wakeOriginReply => 'Svar';

  @override
  String wakeOriginMessageFrom(String source, String agent) {
    String _temp0 = intl.Intl.selectLogic(source, {
      'parent': 'Meddelande från det överordnade samtalet',
      'other': 'Meddelande från $agent',
    });
    return '$_temp0';
  }

  @override
  String get wakeOriginMessage => 'Meddelande';

  @override
  String wakeOriginWorkFinishedBy(String source, String agent) {
    String _temp0 = intl.Intl.selectLogic(source, {
      'parent': 'Klart arbete från det överordnade samtalet',
      'other': 'Klart arbete från $agent',
    });
    return '$_temp0';
  }

  @override
  String get wakeOriginWorkFinished => 'Klart arbete';

  @override
  String get wakeOriginLimitReset => 'Gränsen återställd';

  @override
  String get wakeOriginRecovery => 'Återställning';

  @override
  String get wakeOriginAssignment => 'Tilldelning';

  @override
  String get wakeOriginPipelineStep => 'Pipelinesteg';

  @override
  String get wakeOriginImprovementReview => 'Förbättringsgranskning';

  @override
  String get wakeKindStopped =>
      'Parkerad eftersom en person stoppade körningen.';

  @override
  String get wakeKindAttempts => 'Leveransen misslyckades tre gånger.';

  @override
  String get wakeKindAgentDeleted => 'Samtalet finns inte längre.';

  @override
  String get wakeKindAgentNotDispatchable => 'Delsamtalet har stängts.';

  @override
  String get wakeKindConversationArchived => 'Samtalet är arkiverat.';

  @override
  String get wakeKindPersonRemoved =>
      'Personen den agerar för har lämnat arbetsytan.';

  @override
  String get wakeKindBudgetBlocked => 'En budget blockerar en körning.';

  @override
  String get wakeKindTakeOver => 'En person har tagit över arbetskopian.';

  @override
  String get wakeKindRateCapConversation =>
      'Det här samtalet har startat 30 körningar från väckningar den senaste timmen.';

  @override
  String get wakeKindRateCapWorkspace =>
      'Den här arbetsytan har startat 300 körningar från väckningar den senaste timmen.';

  @override
  String get wakeKindLiveRunNoInput =>
      'Agentens pågående körning här tar inte emot indata.';

  @override
  String get wakeKindLiveRunOtherOptions =>
      'Agentens pågående körning här körs på ett annat sätt, så den här startar en egen körning efter den.';

  @override
  String get wakeKindLiveRunOtherPerson =>
      'Agentens pågående körning här agerar för någon annan, så den här startar en egen körning efter den.';

  @override
  String get wakeKindDispatchRefused => 'Körningen kunde inte starta.';

  @override
  String get wakeKindSandboxUnavailable =>
      'Ingen sandlåda är tillgänglig för en skrivskyddad körning.';

  @override
  String get wakeKindReadOnlyUnavailable =>
      'Agentens backend kan inte hålla en körning skrivskyddad.';

  @override
  String get wakeKindServerStopped =>
      'En omstart av servern stoppade körningen.';

  @override
  String get wakeKindServerRestarted =>
      'Servern startade om under en persons körning.';

  @override
  String get wakeKindGuardFailed => 'En kontroll före leverans misslyckades.';

  @override
  String get wakeKindLimit =>
      'Väntar på att leverantörens användningsgräns ska återställas.';

  @override
  String get wakeKindLimitRunLive =>
      'Väntar på att körningen vid användningsgränsen ska avslutas.';

  @override
  String get wakeKindWakeMissed => 'Missades medan servern var nere.';

  @override
  String get wakeKindPipelineRunEnded => 'Dess pipelinekörning avslutades.';

  @override
  String get wakeKindGoalEnded => 'Dess mål avslutades.';

  @override
  String get wakeKindGoalBudgetExhausted => 'Dess mål använde sin budget.';

  @override
  String get wakeKindGoalReviewStale =>
      'Målet ändrades sedan granskningen begärdes.';

  @override
  String get wakeKindGoalPaused => 'Dess mål är pausat.';

  @override
  String get wakeKindGoalHeld => 'Dess mål är parkerat.';

  @override
  String get wakeKindGoalStopped => 'Dess mål stoppades.';

  @override
  String get wakeKindAskSettled => 'Frågan den svarar på är redan avgjord.';

  @override
  String get wakeKindRuleEnded => 'Dess schema avslutades.';

  @override
  String get wakeKindUnknown =>
      'Av en orsak som den här versionen inte känner igen:';

  @override
  String wakeStripHeader(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count väckningar väntar',
      one: '1 väckning väntar',
    );
    return '$_temp0';
  }

  @override
  String wakeStripDue(String time) {
    return 'Förfaller $time';
  }

  @override
  String get wakeStripDueNow => 'Förfaller nu';

  @override
  String get wakeStripHeld => 'Parkerad';

  @override
  String wakeStripExpires(String time) {
    return 'Går ut $time';
  }

  @override
  String wakeStripAttempt(int attempt) {
    return 'Försök $attempt';
  }

  @override
  String get wakeStripCancel => 'Avbryt väckning';

  @override
  String get wakeStripDeliverNow => 'Leverera nu';

  @override
  String get wakeStripResume => 'Återuppta';

  @override
  String get wakeStripDismiss => 'Avfärda';

  @override
  String get wakeStripResumeAll => 'Återuppta alla';

  @override
  String get wakeStripResumeOnlyTheirs =>
      'Bara personen vars körning det här är kan återuppta den.';

  @override
  String get wakeReceiptStarted => 'Startade en körning.';

  @override
  String get wakeReceiptPushed => 'Överlämnad till den pågående körningen.';

  @override
  String wakeReceiptWaiting(String reason) {
    return 'Väntar fortfarande. $reason';
  }

  @override
  String wakeReceiptSkipped(String reason) {
    return 'Inte levererad. $reason';
  }

  @override
  String get wakeReceiptDuplicate => 'Redan levererad.';

  @override
  String wakeReleased(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Återupptog $count väckningar.',
      one: 'Återupptog 1 väckning.',
      zero: 'Ingen återupptogs.',
    );
    return '$_temp0';
  }

  @override
  String get wakeRefusalNotYours =>
      'Den här väckningen agerar för en annan person. Bara de kan leverera eller återuppta den.';

  @override
  String get wakeRefusalSettled => 'Den här väckningen har redan avslutats.';

  @override
  String heldSteeringHeader(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count parkerade meddelanden',
      one: '1 parkerat meddelande',
    );
    return '$_temp0';
  }

  @override
  String get heldSteeringResume => 'Skicka parkerade meddelanden';

  @override
  String get heldSteeringDelete => 'Ta bort parkerat meddelande';

  @override
  String heldSteeringReleased(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Skickade $count parkerade meddelanden.',
      one: 'Skickade 1 parkerat meddelande.',
      zero: 'Inget var parkerat.',
    );
    return '$_temp0';
  }

  @override
  String workFeedWoke(int count, String who, String agent) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.selectLogic(who, {
      'checker': 'Väckte kontrollen för $countString väntande poster',
      'unnamed':
          'Väckte det här samtalets agent för $countString väntande poster',
      'other': 'Väckte $agent för $countString väntande poster',
    });
    String _temp1 = intl.Intl.selectLogic(who, {
      'checker': 'Väckte kontrollen',
      'unnamed': 'Väckte det här samtalets agent',
      'other': 'Väckte $agent',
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
      'checker': 'En väckning för kontrollen levererades inte.',
      'unnamed': 'En väckning för det här samtalets agent levererades inte.',
      'other': 'En väckning för $agent levererades inte.',
    });
    return '$_temp0';
  }

  @override
  String workFeedWakeMissed(String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'checker': 'En väckning för kontrollen missades medan servern var nere.',
      'unnamed':
          'En väckning för det här samtalets agent missades medan servern var nere.',
      'other': 'En väckning för $agent missades medan servern var nere.',
    });
    return '$_temp0';
  }

  @override
  String workFeedScheduleCreated(String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'unnamed': 'Schema satt för det här samtalets agent.',
      'other': 'Schema satt för $agent.',
    });
    return '$_temp0';
  }

  @override
  String workFeedScheduleEnded(String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'unnamed': 'Schemat för det här samtalets agent avslutades.',
      'other': 'Schemat för $agent avslutades.',
    });
    return '$_temp0';
  }

  @override
  String get workFeedOpenSchedule => 'Öppna schema';

  @override
  String workFeedNoteFromAgent(String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'unnamed':
          'Det här samtalets agent lämnade den här anteckningen till sig själv, med egna ord:',
      'other':
          '$agent lämnade den här anteckningen till sig själv, med egna ord:',
    });
    return '$_temp0';
  }

  @override
  String get workFeedNoteFromPerson => 'En påminnelse som en person satte:';

  @override
  String workFeedLimitParkHeld(String provider, String time) {
    return 'Pausad vid ${provider}s användningsgräns. Gränsen återställs $time.';
  }

  @override
  String workFeedLimitParkPending(String provider, String time) {
    return 'Pausad vid ${provider}s användningsgräns. Återupptas $time.';
  }

  @override
  String workFeedLimitParkResumed(String provider) {
    return 'Återupptogs efter ${provider}s användningsgräns.';
  }

  @override
  String workFeedLimitParkGone(String provider) {
    return 'Väntar inte längre på ${provider}s användningsgräns.';
  }

  @override
  String get workFeedLimitParkResume => 'Återuppta';

  @override
  String get workFeedLimitParkCancel => 'Avbryt';

  @override
  String workFeedStillInFlight(String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'unnamed':
          'Tillstånd överlämnat till det här samtalets agent efter kompaktering',
      'other': 'Tillstånd överlämnat till $agent efter kompaktering',
    });
    return '$_temp0';
  }

  @override
  String get workFeedShowDetails => 'Visa detaljer';

  @override
  String get workFeedHideDetails => 'Dölj detaljer';

  @override
  String get workFeedCommandRefused => 'Kommandot nekades.';

  @override
  String get wakeRuleEndFired => 'Den kördes en gång.';

  @override
  String get wakeRuleEndExpired => 'Den nådde sitt slutdatum.';

  @override
  String get wakeRuleEndRunCap => 'Den använde sina körningar.';

  @override
  String get wakeRuleEndCostCap => 'Den nådde sin kostnadsgräns.';

  @override
  String get wakeRuleEndGoalEnded => 'Dess mål avslutades.';

  @override
  String get wakeRuleEndCancelled => 'Den avbröts.';

  @override
  String get wakeRuleEndMemberRemoved => 'Dess person har lämnat arbetsytan.';

  @override
  String get wakeRuleEndInvalidRow =>
      'Dess sparade inställningar kunde inte läsas.';

  @override
  String get wakeRuleRefusalIntervalTooShort =>
      'Intervallet är för kort. Välj ett längre.';

  @override
  String get wakeRuleRefusalTooSoon => 'Tiden är för nära. Välj en senare.';

  @override
  String get wakeRuleRefusalLineageEnded =>
      'Den här kedjan av väckningar har använt sina körningar eller sin tid.';

  @override
  String get wakeRuleRefusalWatchTargetUnreadable =>
      'Du kan inte läsa det här bevakningen skulle gälla.';

  @override
  String get wakeRuleRefusalExpiryRequired =>
      'Ge den ett slutdatum, till exempel --days 3.';

  @override
  String get wakeRuleRefusalLimitReached =>
      'Det här samtalet har redan så många scheman som det får ha.';

  @override
  String get wakeRuleRefusalInvalidWhen => 'Tiden kan inte läsas.';

  @override
  String get wakeRuleRefusalNoteTooLong => 'Anteckningen är för lång.';

  @override
  String get wakeRuleRefusalExpiryTooLong =>
      'Slutdatumet ligger för långt bort.';

  @override
  String get wakeRuleRefusalLimitOutOfRange =>
      'En gräns för körningar, dagar eller budget ligger utanför intervallet.';

  @override
  String get wakeRuleRefusalNextOutsideLoop =>
      'Bara en loop kan välja sin egen nästa tid.';

  @override
  String get wakeRuleRefusalWatchRefused => 'Det här kan inte bevakas.';

  @override
  String get wakeRuleRefusalRuleEnded => 'Schemat har redan avslutats.';

  @override
  String get wakeRuleRefusalNotYours => 'Schemat tillhör någon annan.';

  @override
  String get workRefusalUnknown => 'Servern nekade det här:';

  @override
  String get goalRefusalAlreadyActive =>
      'Det här samtalet har redan ett aktivt mål.';

  @override
  String get goalRefusalNotInReview => 'Målet väntar inte på granskning.';

  @override
  String get goalRefusalEvidenceIncomplete =>
      'Målets underlag är ofullständigt.';

  @override
  String get goalRefusalClaimPending =>
      'Ett påstående om att det är klart kontrolleras fortfarande.';

  @override
  String get goalRefusalNotActiveSegment => 'Målet har inget segment igång.';

  @override
  String get goalRefusalNotYours =>
      'Bara personen som startade målet kan göra det.';

  @override
  String get goalRefusalNotPaused => 'Pausa målet först.';

  @override
  String get goalRefusalContractInvalid => 'Målets kontrakt kan inte läsas.';

  @override
  String get goalRefusalCommandInvalid =>
      'Det här /goal-kommandot kan inte läsas.';

  @override
  String goalCardWorking(int segment) {
    return 'Arbetar · segment $segment';
  }

  @override
  String get goalCardWaiting => 'Väntar på nästa väckning';

  @override
  String get goalCardVerifying => 'Kontrollerar om det är klart';

  @override
  String goalCardLimitUntil(String time) {
    return 'Pausad vid användningsgränsen · återupptas $time';
  }

  @override
  String get goalCardLimit => 'Pausad vid användningsgränsen';

  @override
  String get goalCardPerson => 'Behöver en person';

  @override
  String get goalCardByPerson => 'Pausad av en person';

  @override
  String get goalCardNeedsReview =>
      'Väntar på granskning: det säger att det är klart, och ingenting har bekräftat det';

  @override
  String goalCardSegments(int run, int max) {
    return 'Segment $run av $max';
  }

  @override
  String goalCardSegmentsNoCap(int run) {
    return 'Segment $run';
  }

  @override
  String goalCardMoney(String spent, String cap) {
    return '$spent av $cap';
  }

  @override
  String goalCardTimeLeft(String time) {
    return '$time kvar';
  }

  @override
  String get goalCardOverdue => 'Förbi sin deadline';

  @override
  String get goalCardDoneMeans => 'Klart innebär';

  @override
  String get goalCardChecks => 'Kontroller';

  @override
  String get goalCardCheckPassed => 'Godkänd';

  @override
  String goalCardCheckFailed(int code) {
    return 'Misslyckades · slutkod $code';
  }

  @override
  String get goalCardCheckTimedOut => 'Tiden gick ut';

  @override
  String get goalCardCheckNotRerun => 'Körs inte om: inget har ändrats';

  @override
  String get goalCardCheckBroken => 'Kan inte köras';

  @override
  String get goalCardCheckNotRun => 'Inte körd ännu';

  @override
  String get goalCardCriterionMet => 'Uppfylld';

  @override
  String get goalCardCriterionUnmet => 'Inte uppfylld';

  @override
  String get goalCardCriterionCannotTell => 'Kan inte avgöra';

  @override
  String get goalCardVerdictPass => 'Senaste kontroll: klart';

  @override
  String get goalCardVerdictFail => 'Senaste kontroll: inte klart';

  @override
  String get goalCardVerdictCannotVerify =>
      'Senaste kontroll: kunde inte avgöra';

  @override
  String get goalCardConcerns => 'Invändningar';

  @override
  String goalCardVerifiedBy(String agent) {
    return 'Verifierad av $agent';
  }

  @override
  String get goalCardVerifiedBySelf =>
      'Verifierad av sig själv (ingen separat granskare)';

  @override
  String get goalCardClosedByPerson =>
      'Stängd av en person utan godkänd kontroll';

  @override
  String get goalCardNoMachineCheck => 'Ingen maskinkontroll';

  @override
  String get goalCardAddCheck => 'Lägg till kontroll';

  @override
  String get goalCardOpen => 'Öppna mål';

  @override
  String get goalCardApprove => 'Godkänn slutförande';

  @override
  String get goalCardApproveTitle => 'Stäng det här målet som klart?';

  @override
  String get goalCardApproveBody =>
      'Ingen kontroll bekräftade det. Du stänger det på ditt eget ord, och målet noterar att en person stängde det overifierat.';

  @override
  String get goalCardApproveConfirm => 'Stäng som klart';

  @override
  String get goalCardResumeNotYours =>
      'Att återuppta det eller höja dess budget tillhör den som startade det.';

  @override
  String get goalHoldDetailStalled =>
      'Inga framsteg under dess senaste segment.';

  @override
  String get goalHoldDetailStalledWaiting =>
      'Väntar, efter segment utan framsteg.';

  @override
  String get goalHoldDetailVerificationFailed =>
      'Den senaste kontrollen misslyckades.';

  @override
  String get goalHoldDetailCannotVerify =>
      'Granskaren kunde inte avgöra om det är klart.';

  @override
  String get goalHoldDetailSandboxUnavailable =>
      'Ingen sandlåda är tillgänglig för att köra dess kontroller.';

  @override
  String get goalHoldDetailCheckerUnavailable =>
      'Dess granskningsagent är inte tillgänglig. Välj en annan granskare och återuppta sedan.';

  @override
  String get goalHoldDetailCheckBroken => 'Den här kontrollen kan inte köras:';

  @override
  String get goalHoldDetailWakeSkipped => 'Dess väckning levererades inte.';

  @override
  String get goalHoldDetailClaimPending =>
      'Dess påstående att det är klart väntar på en kontroll.';

  @override
  String get goalHoldDetailUnanswered =>
      'En fråga eller godkännandebegäran till en person har inte fått något svar.';

  @override
  String get goalHoldDetailLimitParks =>
      'Det nådde användningsgränser för ofta. Titta igenom det och återuppta sedan.';

  @override
  String get goalHoldDetailInput => 'Väntar på ett svar i samtalet.';

  @override
  String get slashHintGoal =>
      'Arbeta mot ett mål tills det är klart. Flaggor: --check, --checker, --fresh, --unattended';

  @override
  String get slashHintLoop =>
      'Upprepa en uppgift, med ett visst intervall eller i agentens takt';

  @override
  String get slashHintSchedule =>
      'Kör en uppgift senare: om 2h, kl. 09:00 eller enligt en cron';

  @override
  String get slashHintRefine =>
      'Granska samtalets arbete och föreslå förbättringar';

  @override
  String get notifGoalCompleted => 'Mål klart';

  @override
  String get notifGoalFailed => 'Målet misslyckades';

  @override
  String get notifGoalCancelled => 'Målet avbröts';

  @override
  String get notifGoalBudgetExhausted => 'Målet använde sin budget';

  @override
  String get notifGoalNeedsReview => 'Ett mål väntar på din granskning';

  @override
  String get notifGoalNeedsPerson => 'Ett mål behöver dig';

  @override
  String get notifGoalOnHold => 'Ett mål är parkerat';

  @override
  String get notifWakeRuleEnded => 'Ett schema avslutades';

  @override
  String notifWaitingDigest(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count saker väntar på dig',
      one: '1 sak väntar på dig',
    );
    return '$_temp0';
  }

  @override
  String notifImprovementProposed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count förbättringsförslag lades fram',
      one: 'Ett förbättringsförslag lades fram',
    );
    return '$_temp0';
  }

  @override
  String get notifPipelineRunHeld =>
      'En pipelinekörning är parkerad vid sin budget';

  @override
  String notifPipelineRunHeldBody(String spent, String cap) {
    return 'Använt $spent av $cap';
  }

  @override
  String get inboxGoalNeedsReview => 'Mål väntar på granskning';

  @override
  String get inboxGoalNeedsPerson => 'Målet behöver dig';

  @override
  String get inboxImprovementProposed => 'Förbättring föreslagen';

  @override
  String get improvementRefusalAlreadyDecided =>
      'Någon har redan beslutat om det här förslaget.';

  @override
  String get improvementRefusalCampaignRequired =>
      'Den här ändringen har inte godkänts i en utvärdering mot den nuvarande färdigheten, eller så ändrades färdigheten efter att den mättes. Kör utvärderingen igen.';

  @override
  String get improvementRefusalChangedSince =>
      'Målet ändrades sedan det här föreslogs. Avvisa det och låt agenten föreslå igen.';

  @override
  String get improvementRefusalTargetMissing =>
      'Det som det här förslaget ändrar finns inte längre.';

  @override
  String get improvementRefusalCampaignState =>
      'Utvärderingen kan inte starta eller slutföras i sitt nuvarande läge.';

  @override
  String get improvementRefusalReviewCooldown =>
      'Det här samtalet granskades nyligen. Försök igen senare.';

  @override
  String get improvementRefusalAdminRequired =>
      'Bara en arbetsytadministratör kan besluta om det här förslaget.';

  @override
  String get improvementKindMemoryFact => 'Minnesfakta';

  @override
  String get improvementKindPolicy => 'Policy';

  @override
  String get improvementKindSkillEdit => 'Färdighetsändring';

  @override
  String get improvementKindSkillNew => 'Ny färdighet';

  @override
  String get improvementScopeRepository => 'Det här arkivet';

  @override
  String get improvementScopeWorkspace => 'Hela arbetsytan';

  @override
  String get improvementStatusProposed => 'Föreslagen';

  @override
  String get improvementStatusAccepted => 'Godkänd';

  @override
  String get improvementStatusRejected => 'Avvisad';

  @override
  String get improvementStatusRolledBack => 'Återställd';

  @override
  String get improvementStatusExpired => 'Utgången';

  @override
  String get improvementOperationAdd => 'Lägger till';

  @override
  String get improvementOperationReplace => 'Ersätter';

  @override
  String get improvementOperationRemove => 'Tar bort';

  @override
  String scheduleTriggerOnce(String time) {
    return 'En gång, $time';
  }

  @override
  String scheduleTriggerEvery(String interval) {
    return 'Var $interval';
  }

  @override
  String scheduleTriggerCron(String cron, String zone) {
    return 'Enligt schemat $cron ($zone)';
  }

  @override
  String get scheduleTriggerSelfPaced =>
      'När agenten väljer, 1 till 60 minuter emellan';

  @override
  String get scheduleTriggerPrChecks =>
      'När pull requestens kontroller är klara';

  @override
  String scheduleTriggerPrChecksOf(String pr) {
    return 'När kontrollerna för $pr är klara';
  }

  @override
  String get scheduleTriggerPrReview =>
      'När pull requesten får en granskning eller ett svar';

  @override
  String scheduleTriggerPrReviewOf(String pr) {
    return 'När $pr får en granskning eller ett svar';
  }

  @override
  String get scheduleTriggerPrMerged => 'När pull requesten slås samman';

  @override
  String scheduleTriggerPrMergedOf(String pr) {
    return 'När $pr slås samman';
  }

  @override
  String get scheduleTriggerEnvironment =>
      'När en uppgift i miljön avslutas eller när den blir redo';

  @override
  String scheduleTriggerTicket(String id) {
    return 'När ärendet $id avgörs';
  }

  @override
  String scheduleTriggerPipelineRun(String id) {
    return 'När pipelinekörningen $id avslutas';
  }

  @override
  String get goalNextWaiting => 'Den fortsätter när det den väntar på kommer.';

  @override
  String get goalNextVerifying =>
      'När kontrollerna och granskningen är klara slutförs den eller fortsätter arbeta.';

  @override
  String get goalNextLimit =>
      'Den återupptas när användningsgränsen återställs.';

  @override
  String get goalNextPerson =>
      'Den fortsätter när någon har svarat på dess fråga eller godkännandebegäran.';

  @override
  String get goalNextByPerson =>
      'Den förblir pausad tills någon återupptar den.';

  @override
  String get goalNextNeedsReview =>
      'Godkänn den som klar, eller återuppta den för att fortsätta arbeta.';

  @override
  String get goalNextWorking =>
      'Den fortsätter arbeta, ett segment i taget, tills den är klar eller når en gräns.';

  @override
  String get goalContractAddCheck => 'Lägg till kontroll';

  @override
  String goalContractChecksFull(int max) {
    return 'Ett mål har högst $max kontroller.';
  }

  @override
  String goalContractChecksCount(int count, int max) {
    return '$count av $max kontroller';
  }

  @override
  String get goalContractCheckTaskHint =>
      'Namn på miljöuppgift, till exempel test';

  @override
  String get goalContractCheckCommandHint => 'Kommando, till exempel make test';

  @override
  String get goalContractCheckWhere => 'Var den körs';

  @override
  String get goalContractCheckInWorktree => 'I arbetskopian';

  @override
  String get goalContractCheckInEnvironment => 'Miljöuppgift';

  @override
  String get goalContractSecondsSuffix => 's';

  @override
  String goalContractTimeoutRange(int max) {
    return '1 till $max sekunder';
  }

  @override
  String get goalContractRemoveCheck => 'Ta bort kontroll';

  @override
  String get goalContractDoneMeans => 'Klart innebär';

  @override
  String get goalContractDoneMeansHelp =>
      'Varje kriterium är en sak som en granskare kan bekräfta.';

  @override
  String get goalContractCriterionHint =>
      'Versionsanteckningarna listar varje sammanslagen ändring';

  @override
  String goalContractCriterionTooLong(int max) {
    return 'Högst $max tecken.';
  }

  @override
  String get goalContractRemoveCriterion => 'Ta bort kriterium';

  @override
  String get goalContractAddCriterion => 'Lägg till kriterium';

  @override
  String goalContractCriteriaFull(int max) {
    return 'Ett mål har högst $max kriterier.';
  }

  @override
  String goalContractCriteriaCount(int count, int max) {
    return '$count av $max kriterier';
  }

  @override
  String get goalContractChecks => 'Kontroller';

  @override
  String get goalContractChecksHelp =>
      'Servern kör dessa när agenten säger att den är klar. Ett mål utan kontroll förlitar sig bara på granskning.';

  @override
  String get goalContractBoundaries => 'Gränser';

  @override
  String get goalContractBoundariesHint => 'Ändra inte det publika API:et';

  @override
  String get goalContractStopWhen => 'Stoppa och fråga när';

  @override
  String get goalContractStopWhenHint => 'En migrering skulle ta bort data';

  @override
  String get goalContractEditTitle => 'Redigera vad klart innebär';

  @override
  String get goalCheckerLabel => 'Granskare';

  @override
  String get goalCheckerNone => 'Ingen separat granskare';

  @override
  String get goalCheckerNoneWeaker =>
      'Utan en separat granskare granskar agenten sitt eget arbete, vilket fångar mindre.';

  @override
  String goalCheckerRecommend(String agent) {
    return 'Till exempel $agent: en granskare hos en annan leverantör har mindre sannolikt samma blinda fläckar.';
  }

  @override
  String get goalCheckerRecommendGeneric =>
      'En granskare hos en annan leverantör än målagenten har mindre sannolikt samma blinda fläckar.';

  @override
  String raiseCapSpentOf(String spent, String cap) {
    return 'Använt $spent av $cap.';
  }

  @override
  String get raiseCapNewCap => 'Ny gräns i dollar';

  @override
  String raiseCapMustExceed(String cap) {
    return 'Ange mer än $cap.';
  }

  @override
  String get raiseCapConfirm => 'Höj gränsen';

  @override
  String goalPursuedBy(String agent) {
    return 'Drivs av $agent';
  }

  @override
  String get goalOpenConversation => 'Öppna samtalet';

  @override
  String goalStarted(String time) {
    return 'Startade $time';
  }

  @override
  String get goalStopTitle => 'Stoppa det här målet?';

  @override
  String get goalStopBody =>
      'Agenten slutar arbeta med det för gott. Dess arbete hittills finns kvar i samtalet.';

  @override
  String get goalRaiseBudgetTitle => 'Höj budgeten och återuppta';

  @override
  String get goalRaiseBudgetAction => 'Höj budget';

  @override
  String get goalSectionNow => 'Nu';

  @override
  String get goalFactSegments => 'Segment';

  @override
  String get goalFactMoney => 'Använt';

  @override
  String get goalFactDeadline => 'Deadline';

  @override
  String get goalFactNoProgress => 'Inga framsteg';

  @override
  String get goalNoDeadline => 'Ingen';

  @override
  String goalDeadlineWithLeft(String time, String left) {
    return '$time, $left kvar';
  }

  @override
  String goalNoProgressCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'De senaste $count segmenten gav inga framsteg',
      one: 'Det senaste segmentet gav inga framsteg',
    );
    return '$_temp0';
  }

  @override
  String get goalObjective => 'Mål';

  @override
  String get goalSectionContract => 'Vad klart innebär';

  @override
  String get goalContractPauseFirst =>
      'Pausa målet för att ändra vad klart innebär eller vem som kontrollerar det.';

  @override
  String get goalContractEdit => 'Redigera';

  @override
  String get goalCheckerChange => 'Ändra granskare';

  @override
  String get goalContractNone =>
      'Inget nedskrivet ännu. Agenten avgör när det är klart.';

  @override
  String get goalCheckerSelf =>
      'Ingen separat granskare: agenten verifierar sitt eget arbete.';

  @override
  String goalCheckerIs(String agent) {
    return 'Granskas av $agent';
  }

  @override
  String goalCheckWorktree(int seconds) {
    return 'I arbetskopian, högst $seconds s';
  }

  @override
  String goalCheckEnvironmentTask(int seconds) {
    return 'Miljöuppgift, högst $seconds s';
  }

  @override
  String get goalSectionVerification => 'Verifiering';

  @override
  String get goalNotVerifiedYet =>
      'Inte verifierat ännu. Agenten har inte sagt att den är klar.';

  @override
  String goalVerificationRound(int round, int total, String time) {
    return 'Omgång $round av $total, $time';
  }

  @override
  String get goalVerificationClaim => 'Vad agenten påstår';

  @override
  String get goalCheckOutputTail => 'Utdata (sista raderna)';

  @override
  String goalCheckExitCode(int code) {
    return 'Godkänd · slutkod $code';
  }

  @override
  String get goalVerificationReview => 'Granskning';

  @override
  String get goalVerificationNoVerdict => 'Ingen granskning ännu.';

  @override
  String goalVerdictItem(String criterion, String state) {
    return '$criterion · $state';
  }

  @override
  String get goalSectionSchedules => 'Scheman och väckningar';

  @override
  String get goalNoSchedules => 'Inget schema eller någon väntande väckning.';

  @override
  String get goalPendingWakes => 'Väntande väckningar';

  @override
  String workListGroup(String label, int count) {
    return '$label · $count';
  }

  @override
  String get goalNotFound =>
      'Målet finns inte, eller så ligger det i en yta du inte kan öppna.';

  @override
  String get scheduleStatusActive => 'Aktiv';

  @override
  String get scheduleStatusPaused => 'Pausad';

  @override
  String get scheduleStatusEnded => 'Avslutat';

  @override
  String get scheduleWhenBusySkip =>
      'Hoppar över en körning medan agenten är upptagen';

  @override
  String get scheduleWhenBusyQueue => 'Väntar tills agenten är ledig';

  @override
  String get scheduleDeliverRun => 'Startar en körning';

  @override
  String get scheduleDeliverNotify => 'Aviserar bara';

  @override
  String get scheduleNew => 'Nytt schema';

  @override
  String get schedulesEmpty => 'Inga scheman eller bevakningar';

  @override
  String get schedulesEmptyHint =>
      'Agenter sätter dem med /loop och /schedule, eller så kan du skapa ett.';

  @override
  String scheduleOwnedBy(String name) {
    return 'Ägare: $name';
  }

  @override
  String scheduleRunsSkips(int runs, int skips) {
    String _temp0 = intl.Intl.pluralLogic(
      runs,
      locale: localeName,
      other: '$runs körningar',
      one: '1 körning',
    );
    String _temp1 = intl.Intl.pluralLogic(
      skips,
      locale: localeName,
      other: '$skips överhoppningar',
      one: '1 överhoppning',
      zero: 'inga överhoppningar',
    );
    return '$_temp0, $_temp1';
  }

  @override
  String scheduleExpires(String time) {
    return 'Slutar $time';
  }

  @override
  String scheduleHeldSince(String time) {
    return 'Parkerad sedan $time: samtalet stoppades. Ett meddelande där, eller att återuppta dess parkerade väckningar, låter schemat köra igen.';
  }

  @override
  String scheduleNextFires(String times) {
    return 'Nästa: $times';
  }

  @override
  String get schedulesTitle => 'Scheman';

  @override
  String get schedulesSubtitle =>
      'Scheman, loopar och bevakningar som väcker agenter.';

  @override
  String get scheduleWhenLabel => 'När det körs';

  @override
  String get scheduleWhenEvery => 'Återkommande, var…';

  @override
  String get scheduleWhenCron => 'Enligt ett cron-schema';

  @override
  String get scheduleWhenOnceIn => 'En gång, efter…';

  @override
  String get scheduleWhenOnceAt => 'En gång, vid nästa…';

  @override
  String get scheduleDurationLabel => 'Intervall';

  @override
  String get scheduleDurationHelp =>
      'Använd s, m, h eller d, till exempel 30m eller 1h30m. Upprepningar ligger minst 60 s från varandra.';

  @override
  String get scheduleDurationInvalid =>
      'Det här är inte en varaktighet, till exempel 30m eller 2h.';

  @override
  String get scheduleHour => 'Timme';

  @override
  String get scheduleMinute => 'Minut';

  @override
  String get scheduleCronLabel => 'Cron (minut timme dag månad veckodag)';

  @override
  String get scheduleCronInvalid =>
      'Det här är inte ett cron-uttryck med fem fält som kan köras.';

  @override
  String get scheduleTimeInvalid =>
      'Det här är inte en tid framåt, till exempel 09:00 eller 2026-11-21T09:00Z.';

  @override
  String scheduleDaysRange(int max) {
    return '1 till $max dagar.';
  }

  @override
  String scheduleOptionUnknown(String option) {
    return '$option är inte ett alternativ.';
  }

  @override
  String get scheduleLimits => 'Gränser';

  @override
  String get schedulePresetWeekdays => 'Vardagar kl. 09:00';

  @override
  String get schedulePresetDaily => 'Varje dag kl. 09:00';

  @override
  String get schedulePresetHourly => 'Varje timme, på hel timme';

  @override
  String get scheduleZoneLabel => 'Tidszon';

  @override
  String get scheduleZoneHelp => 'Tomt betyder arbetsytans zon.';

  @override
  String get scheduleZoneInvalid =>
      'Det här är inte en tidszon, till exempel Europe/Berlin.';

  @override
  String get scheduleCreateTitle => 'Nytt schema';

  @override
  String get scheduleSpaceLabel => 'Yta';

  @override
  String get scheduleSpaceHint => 'Välj en yta';

  @override
  String get scheduleConversationLabel => 'Samtal';

  @override
  String get scheduleConversationHint => 'Välj ett samtal';

  @override
  String get scheduleNoteLabel => 'Vad varje körning utgår från';

  @override
  String get scheduleNoteHint =>
      'Sammanfatta vad som ändrades över natten och flagga allt som är blockerat.';

  @override
  String get scheduleExpiresInDays => 'Slutar efter (dagar)';

  @override
  String get scheduleExpiresInDaysHelp => 'Tomt: 30 dagar, högst 365.';

  @override
  String get scheduleMaxRuns => 'Körningsgräns';

  @override
  String scheduleMaxRunsHelp(int max) {
    return 'Tomt: ingen gräns, högst $max.';
  }

  @override
  String get scheduleCostCap => 'Kostnadsgräns (dollar)';

  @override
  String get scheduleCostCapHelp => 'Tomt: arbetsytans standard.';

  @override
  String get scheduleWhenBusyLabel => 'Om agenten är upptagen';

  @override
  String get scheduleWhenBusyDefault => 'Standarden för den här typen';

  @override
  String get scheduleDeliverLabel => 'Vid varje körning';

  @override
  String get scheduleCreate => 'Skapa schema';

  @override
  String get scheduleExtendTitle => 'Förläng det här schemat';

  @override
  String scheduleExtendNow(String current, String latest) {
    return 'Det slutar $current. Det kan pågå till högst $latest.';
  }

  @override
  String get scheduleExtendDays => 'Lägg till dagar';

  @override
  String scheduleExtendTooLong(String latest) {
    return 'Det kan sluta senast $latest.';
  }

  @override
  String scheduleMaxRunsRange(int max) {
    return '1 till $max körningar.';
  }

  @override
  String scheduleCostCapRange(String max) {
    return 'Minst 1 dollar och högst $max.';
  }

  @override
  String get scheduleExtend => 'Förläng';

  @override
  String get scheduleRemoveTitle => 'Ta bort det här schemat?';

  @override
  String get scheduleDeleteTitle => 'Ta bort det här schemat?';

  @override
  String get scheduleRemoveBody =>
      'Det försvinner från listan. Dess körningar finns kvar i samtalet.';

  @override
  String get scheduleDeleteBody =>
      'Det slutar köras för gott. Dess körningar finns kvar i samtalet.';

  @override
  String get scheduleRemove => 'Ta bort';

  @override
  String get scheduleDelete => 'Ta bort';

  @override
  String get scheduleOwnerOnly =>
      'Bara dess ägare kan återuppta eller förlänga det.';

  @override
  String get schedulesBackToList => 'Alla scheman';

  @override
  String get scheduleNoteByAgent => 'Anteckning, skriven av agenten';

  @override
  String get scheduleNoteByPerson => 'Anteckning, skriven av en person';

  @override
  String scheduleNoteEditedBy(String name) {
    return 'Anteckning, senast redigerad av $name';
  }

  @override
  String get scheduleNoNote => 'Ingen anteckning.';

  @override
  String get schedulePause => 'Pausa';

  @override
  String get scheduleResume => 'Återuppta';

  @override
  String get scheduleOpenChainRoot =>
      'Öppna det första schemat i den här kedjan';

  @override
  String get scheduleSectionFacts => 'Detaljer';

  @override
  String get scheduleFactConversation => 'I';

  @override
  String get scheduleConversationUnknown => 'Ett samtal du inte kan se';

  @override
  String get scheduleFactOwner => 'Ägare';

  @override
  String get scheduleNoOwner => 'Ingen';

  @override
  String get scheduleFactNextFires => 'Nästa körningar';

  @override
  String get scheduleFactNext => 'Nästa körning';

  @override
  String get scheduleFactHeld => 'Parkerad';

  @override
  String get scheduleFactLast => 'Senast körd';

  @override
  String get scheduleFactRuns => 'Körningar';

  @override
  String scheduleRunsNoCap(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count körningar, ingen gräns',
      one: '1 körning, ingen gräns',
    );
    return '$_temp0';
  }

  @override
  String scheduleRunsOfCap(int count, int max) {
    return '$count av $max körningar';
  }

  @override
  String get scheduleFactSkips => 'Överhoppningar';

  @override
  String scheduleSkips(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count körningar överhoppade',
      one: '1 körning överhoppad',
      zero: 'Inga',
    );
    return '$_temp0';
  }

  @override
  String get scheduleFactSpent => 'Använt';

  @override
  String get scheduleFactEnds => 'Slutar';

  @override
  String get scheduleFactWhenBusy => 'Om agenten är upptagen';

  @override
  String get scheduleFactDeliver => 'Vid varje körning';

  @override
  String get scheduleFactChain => 'Kedja';

  @override
  String scheduleChainLeft(int runs, String time) {
    String _temp0 = intl.Intl.pluralLogic(
      runs,
      locale: localeName,
      other: '$runs körningar kvar',
      one: '1 körning kvar',
    );
    return '$_temp0 i kedjan, som slutar $time';
  }

  @override
  String get scheduleFactCreated => 'Skapad';

  @override
  String get scheduleSectionHistory => 'Senaste väckningar och körningar';

  @override
  String scheduleRunLine(String status, String cost) {
    return '$status · $cost';
  }

  @override
  String get scheduleRunPending => 'Väntar på att starta';

  @override
  String get scheduleRunRunning => 'Körs';

  @override
  String get scheduleRunCompleted => 'Klar';

  @override
  String get scheduleRunFailed => 'Misslyckades';

  @override
  String get scheduleNotFound =>
      'Schemat finns inte, eller så ligger det i en yta du inte kan öppna.';

  @override
  String get improvementCampaignTitle => 'Kör en utvärdering';

  @override
  String improvementCampaignCost(int repetitions, String budget) {
    String _temp0 = intl.Intl.pluralLogic(
      repetitions,
      locale: localeName,
      other: 'Varje uppgift körs $repetitions gånger',
      one: 'Varje uppgift körs en gång',
    );
    return '$_temp0 med den nuvarande färdigheten och med ändringen. Den spenderar högst $budget och debiteras den här arbetsytan.';
  }

  @override
  String get improvementCampaignCostUnknown =>
      'Utvärderingen kör korpusen med den nuvarande färdigheten och med ändringen, upp till den budget du anger.';

  @override
  String get improvementCampaignUnavailable =>
      'Utvärderingar kan inte köras på den här servern just nu.';

  @override
  String get improvementCampaignCorpus => 'Korpus';

  @override
  String get improvementCampaignProvider => 'Leverantör';

  @override
  String get improvementCampaignModel => 'Modell';

  @override
  String get improvementCampaignRepetitions => 'Körningar per uppgift';

  @override
  String get improvementCampaignBudget => 'Budget (dollar)';

  @override
  String improvementCampaignRange(int max) {
    return '1 till $max.';
  }

  @override
  String get improvementCampaignStart => 'Starta utvärdering';

  @override
  String get improvementRollbackTitle => 'Återställa den här ändringen?';

  @override
  String get improvementRollbackBody =>
      'Texten den ersatte kommer tillbaka, så länge ingen har ändrat den sedan dess.';

  @override
  String get improvementRollback => 'Återställ';

  @override
  String get improvementRolledBackDone => 'Återställd.';

  @override
  String get improvementNeedsAdmin =>
      'Bara en arbetsytadministratör kan besluta om den här: den ändrar en färdighet eller en policy för hela arbetsytan.';

  @override
  String get improvementAdminDecides =>
      'Som administratör beslutar du om den här: den ändrar en färdighet eller en policy för hela arbetsytan.';

  @override
  String get improvementNeedsCampaign =>
      'Kör en utvärdering som godkänns innan du godkänner den här färdighetsändringen.';

  @override
  String get improvementsBackToList => 'Alla förbättringar';

  @override
  String improvementMetaKindScope(String kind, String scope) {
    return '$kind · $scope';
  }

  @override
  String get improvementAccept => 'Godkänn';

  @override
  String get improvementAcceptedDone => 'Godkänd.';

  @override
  String get improvementReject => 'Avvisa';

  @override
  String get improvementRejectedDone => 'Avvisad.';

  @override
  String get improvementRunEvaluation => 'Kör utvärdering';

  @override
  String get improvementSectionChange => 'Vad som ändras';

  @override
  String get improvementTarget => 'Mål';

  @override
  String improvementScopeLine(String scope) {
    return 'Gäller: $scope';
  }

  @override
  String get improvementNewText => 'Ny text';

  @override
  String get improvementRemovedText => 'Borttagen text';

  @override
  String get improvementExpected => 'Förväntad effekt';

  @override
  String get improvementSectionEvidence => 'Underlag och beslut';

  @override
  String get improvementNoEvidence => 'Inget underlag bifogat.';

  @override
  String get improvementEvidenceRuns => 'Körningar';

  @override
  String get improvementEvidenceMessages => 'Meddelanden';

  @override
  String improvementOpenMessage(int index) {
    return 'Meddelande $index';
  }

  @override
  String get improvementEvidenceChecks => 'Kontrollresultat';

  @override
  String get improvementEvaluation => 'Utvärdering';

  @override
  String get improvementCampaignNone => 'Inte utvärderad ännu.';

  @override
  String get improvementCampaignRunning => 'Utvärderingen pågår.';

  @override
  String get improvementCampaignPassed =>
      'Utvärderingen godkändes: den kördes i sin helhet och ändringen löste minst lika många körningar som den nuvarande färdigheten, vilket inte visar att den är bättre. Den kan godkännas.';

  @override
  String get improvementCampaignFailed =>
      'Utvärderingen godkändes inte, eller så ändrades färdigheten efter att den mättes. Kör den igen, eller avvisa ändringen.';

  @override
  String improvementDecided(String status, String name, String time) {
    return '$status av $name, $time';
  }

  @override
  String get improvementSomeone => 'någon';

  @override
  String improvementExpires(String time) {
    return 'Går ut $time om inte någon beslutar.';
  }

  @override
  String get improvementOpenApplied => 'Öppna det som ändrades';

  @override
  String get improvementsTitle => 'Förbättringar';

  @override
  String get improvementsSubtitle =>
      'Ändringar som agenter föreslagit för sitt minne, sina anteckningar, policyer och färdigheter.';

  @override
  String get improvementsEmpty => 'Inga förslag';

  @override
  String get improvementsEmptyHint =>
      'Agenter föreslår förbättringar efter att de granskat sitt arbete, till exempel med /refine.';

  @override
  String get improvementRowNeedsAdmin => 'En administratör beslutar';

  @override
  String get improvementNotFound =>
      'Förslaget finns inte, eller så ligger det i en yta du inte kan öppna.';

  @override
  String get dispatchSettingsTitle => 'Scheman';

  @override
  String get dispatchLimitsLabel => 'Gränser för scheman';

  @override
  String get dispatchLimitsSubtitle =>
      'Tak för hur många scheman och bevakningar agenter får ha, och deras standardvärden.';

  @override
  String dispatchLimitRange(int max) {
    return '1 till $max';
  }

  @override
  String get dispatchLimitPerConversation => 'Per samtal';

  @override
  String get dispatchLimitPerConversationHelp =>
      'Aktiva eller pausade scheman som ett samtal får ha.';

  @override
  String get dispatchLimitPerWorkspace => 'På arbetsytan';

  @override
  String get dispatchLimitPerWorkspaceHelp =>
      'Aktiva eller pausade scheman på hela arbetsytan.';

  @override
  String get dispatchLimitCostCap => 'Standard kostnadsgräns (dollar)';

  @override
  String get dispatchLimitCostCapHelp =>
      'Hur mycket ett schema totalt får spendera när det inte anger någon egen gräns.';

  @override
  String get dispatchLimitZone => 'Tidszon';

  @override
  String get dispatchLimitZoneHelp =>
      'Zonen som ett cron-schema läses i när det inte anger någon, och zonen för den dagliga sammanfattningen.';

  @override
  String get dispatchUnattendedLabel => 'När ingen svarar';

  @override
  String get dispatchUnattendedSubtitle =>
      'Hur länge en körning som servern startat väntar på en person, och när den dagliga sammanfattningen av det som väntar skickas.';

  @override
  String get dispatchUnattendedExpiry => 'Förfrågningar väntar (timmar)';

  @override
  String get dispatchUnattendedExpiryHelp =>
      'Efter det räknas ett godkännande som nekat och en fråga som obesvarad. Mål som är satta att besvara sina egna frågor gör det efter 10 minuter.';

  @override
  String dispatchUnattendedExpiryRange(int min, int max) {
    return '$min till $max timmar';
  }

  @override
  String get dispatchDigestHour => 'Daglig sammanfattning kl. (timme)';

  @override
  String dispatchDigestHourHelp(String zone) {
    return 'I $zone, tidszonen ovan.';
  }

  @override
  String get dispatchDigestHourRange => '0 till 23';

  @override
  String get goalRecordCrumb => 'Mål';

  @override
  String get goalNodeNeedsObjective => 'Skriv målet.';

  @override
  String get goalNodeContractInvalid =>
      'Kontraktet har ett fält över sin gräns; det sparas inte förrän det är rättat.';

  @override
  String get goalNodeBudget => 'Budget (dollar)';

  @override
  String get goalNodeBudgetHelp =>
      'Det högsta målet får spendera. När den tar slut parkeras målet för en person.';

  @override
  String goalNodeBudgetRange(int max) {
    return 'Krävs: mer än 0, upp till $max.';
  }

  @override
  String get goalNodeMaxRuns => 'Segmentgräns';

  @override
  String get goalNodeMaxRunsHelp =>
      'Valfritt. Det högsta antalet segment (agentkörningar) målet får ta.';

  @override
  String get goalNodeDeadline => 'Deadline (timmar)';

  @override
  String get goalNodeDeadlineHelp =>
      'Valfritt. Timmar från när steget startar målet.';

  @override
  String goalNodeRange(int max) {
    return '1 till $max, eller tomt.';
  }

  @override
  String get goalNodeContract => 'Kontrakt';

  @override
  String get goalNodeContractHelp =>
      'Vad klart innebär: kriterier som granskaren kontrollerar, och kommandon som måste lyckas.';

  @override
  String get nodeConfigObjective => 'Mål';

  @override
  String pipelineRunGoalStep(String step) {
    return 'Steg $step driver ett mål';
  }

  @override
  String get pipelineRunOpenGoal => 'Öppna mål';

  @override
  String get pipelineRunHeldBudget =>
      'Den här körningen är parkerad: den nådde sitt kostnadstak.';

  @override
  String pipelineRunHeldOther(String reason) {
    return 'Den här körningen är parkerad ($reason).';
  }

  @override
  String pipelineRunHeldSpent(String spent, String cap) {
    return 'Använt $spent av $cap. Höj gränsen så fortsätter körningen.';
  }

  @override
  String get pipelineRunRaiseCap => 'Höj gräns';

  @override
  String get pipelineRunRaiseCapTitle => 'Höj körningens kostnadstak';

  @override
  String get pipelineRunCapRaised =>
      'Gränsen höjdes. Körningen fortsätter strax.';

  @override
  String get goalLaunchChecks => 'Kontroller';

  @override
  String get goalLaunchChecksHelp =>
      'Kommandon som måste lyckas innan målet kan slutföras. Valfritt.';

  @override
  String get goalLaunchFresh => 'Starta varje segment på nytt';

  @override
  String get goalLaunchFreshHelp =>
      'Varje körning startar utan samtalets historik, bara från målet och dess anteckningar.';

  @override
  String get goalLaunchAssume => 'Besvara sina egna frågor när ingen gör det';

  @override
  String get goalLaunchAssumeHelp =>
      'Efter 10 minuter utan svar anger agenten sitt antagande och fortsätter, om stoppvillkoren tillåter det.';

  @override
  String workFeedLimitParkOutcomeResumed(String provider, String time) {
    return 'Återupptogs $time efter ${provider}s användningsgräns.';
  }

  @override
  String workFeedLimitParkOutcomeCancelled(String provider, String time) {
    return 'Avbröts $time. Den återupptogs inte efter ${provider}s användningsgräns.';
  }

  @override
  String workFeedLimitParkOutcomeExpired(String provider, String time) {
    return 'Gick ut $time utan att återupptas efter ${provider}s användningsgräns.';
  }

  @override
  String workFeedLimitParkOutcomeSkipped(String provider, String time) {
    return 'Återupptogs inte efter ${provider}s användningsgräns ($time).';
  }

  @override
  String workFeedCommandRefusedNamed(String command) {
    return 'Kommandot /$command nekades.';
  }

  @override
  String get improvementRefusalQueued =>
      'En granskning av det här samtalet väntar redan på att köras.';

  @override
  String get workRefusalWakeQueueFull =>
      'Det väntar redan för många väckningar här. Försök igen när några har körts.';

  @override
  String workFeedCapRaised(String person, String oldCap, String newCap) {
    return '$person höjde körningens gräns från $oldCap till $newCap.';
  }

  @override
  String get workFeedPersonUnknown => 'En person';

  @override
  String workFeedApplyIncomplete(String skill) {
    return 'En godkänd ändring av färdigheten $skill kunde inte slutföras, eftersom färdigheten ändrades under tiden. Förslaget återställdes.';
  }

  @override
  String get workFeedOpenImprovement => 'Öppna förbättring';

  @override
  String heldSteeringLimitHeader(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count meddelanden parkerades vid användningsgränsen',
      one: '1 meddelande parkerades vid användningsgränsen',
    );
    return '$_temp0';
  }

  @override
  String get heldSteeringLimitNote =>
      'Dessa skickas när personen som körningen arbetar för återupptar den. Om den inte återupptas inom 7 dagar efter återställningen parkeras de för den personen.';

  @override
  String get wakeKindRuleFolded =>
      'En senare händelse i samma bevakning tog dess plats.';

  @override
  String goalCardWaitingNext(String time) {
    return 'Väntar på det den satte igång · tittar igen senast $time';
  }

  @override
  String raiseCapAtMost(String max) {
    return 'Ange högst $max.';
  }

  @override
  String raiseCapNowAt(String cap) {
    return 'Gränsen är nu $cap.';
  }

  @override
  String get scheduleWakeReasonSchedule => 'Schemalagd';

  @override
  String get scheduleWakeReasonWatch => 'Bevakning';

  @override
  String get scheduleWakeReasonLimitReset => 'Efter en användningsgräns';

  @override
  String get scheduleWakeStatePending => 'Väntar';

  @override
  String get scheduleWakeStateHeld => 'Parkerad';

  @override
  String get scheduleWakeStateClaimed => 'Startar';

  @override
  String get scheduleWakeStateDelivered => 'Levererad';

  @override
  String get scheduleWakeStateSkipped => 'Överhoppad';

  @override
  String get scheduleWakeStateExpired => 'Utgången';

  @override
  String get scheduleWakeStateCancelled => 'Avbruten';

  @override
  String scheduleWakeLine(String reason, String state) {
    return '$reason · $state';
  }

  @override
  String scheduleWakeExit(int code) {
    return 'slutkod $code';
  }

  @override
  String scheduleWakeEvents(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count händelser',
      one: '1 händelse',
    );
    return '$_temp0';
  }

  @override
  String get scheduleWakesNone => 'Inga väckningar ännu.';

  @override
  String get scheduleWakesOlder => 'Visa äldre';

  @override
  String get improvementCandidateStaged =>
      'Den föreslagna färdigheten lagras som en separat version. Att utvärdera den lämnar den levande färdigheten oförändrad; färdigheten ändras först när förslaget godkänns.';

  @override
  String goalNextWaitingFallback(String time) {
    return 'Den fortsätter när det den väntar på kommer, eller tittar igen $time om ingenting kommer.';
  }

  @override
  String get steeringRefusalHeldByLimit =>
      'Meddelanden som en pausen vid användningsgränsen håller kan inte skickas för hand medan den väntar.';

  @override
  String steeringRefusalHeldByLimitAt(String time) {
    return 'Meddelanden som en pausen vid användningsgränsen håller kan inte skickas för hand medan den väntar. Gränsen återställs $time.';
  }

  @override
  String heldSteeringLimitResetsAt(String time) {
    return 'Gränsen återställs $time. Dessa skickas när personen som körningen arbetar för återupptar den.';
  }

  @override
  String heldSteeringFromPerson(String name) {
    return 'Från $name';
  }

  @override
  String get heldSteeringFromSomeoneElse => 'Från någon annan';

  @override
  String get heldSteeringOnlyWriterSends =>
      'Bara den som skrev ett parkerat meddelande kan skicka det.';

  @override
  String get steeringRefusalNotYours =>
      'De här parkerade meddelandena är någon annans. Bara den som skrev ett av dem kan skicka det.';

  @override
  String improvementEvaluationSolved(
    int pairedRuns,
    int candidateSolved,
    int baselineSolved,
  ) {
    String _temp0 = intl.Intl.pluralLogic(
      pairedRuns,
      locale: localeName,
      other: 'I $pairedRuns parade körningar',
      one: 'I 1 parad körning',
    );
    return '$_temp0, ändringen löste $candidateSolved och den nuvarande färdigheten löste $baselineSolved.';
  }

  @override
  String improvementEvaluationWorse(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count uppgifter blev sämre med ändringen.',
      one: '1 uppgift blev sämre med ändringen.',
    );
    return '$_temp0';
  }

  @override
  String improvementEvaluationCostlier(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count uppgifter kostade mer med ändringen.',
      one: '1 uppgift kostade mer med ändringen.',
    );
    return '$_temp0';
  }

  @override
  String improvementEvaluationHarnessErrors(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count körningar fick ett harnessfel.',
      one: '1 körning fick ett harnessfel.',
    );
    return '$_temp0';
  }

  @override
  String get improvementEvaluationIncomplete =>
      'Utvärderingen kördes inte i sin helhet.';

  @override
  String workFeedLimitParkExpires(String time) {
    return 'Går ut $time';
  }

  @override
  String workFeedSchedulePaused(String person, String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'unnamed': '$person pausade schemat för det här samtalets agent.',
      'other': '$person pausade schemat för $agent.',
    });
    return '$_temp0';
  }

  @override
  String get goalCardApproveNotYours =>
      'Bara personen som startade pipeline-körningen kan godkänna att det här målet är slutfört.';

  @override
  String get goalCardObjective => 'Målet';

  @override
  String scheduleSpentWithChain(String spent, String cap) {
    return '$spent av $cap, med alla scheman i dess kedja räknade';
  }

  @override
  String get ccLoading => 'Läser in';

  @override
  String get ccProgress => 'Förlopp';

  @override
  String get ccBreadcrumb => 'Brödsmulor';

  @override
  String get ccDialog => 'Dialogruta';

  @override
  String get ccResize => 'Ändra storlek';

  @override
  String ccUnverifiedLabel(String label) {
    return '$label (overifierad)';
  }

  @override
  String prRowSelect(String title) {
    return 'Välj $title';
  }

  @override
  String get prTableSelectAll => 'Välj alla pull requests';

  @override
  String get generalSectionWakes => 'Väckningar';

  @override
  String wakeHeaderChip(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count väckningar',
      one: '1 väckning',
    );
    return '$_temp0';
  }

  @override
  String wakeHeaderChipHeld(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tillbakahållna',
      one: '1 tillbakahållen',
    );
    return '$_temp0';
  }

  @override
  String wokeByLabel(String origin) {
    return 'Väckt av $origin';
  }

  @override
  String turnFindingsSummary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fynd',
      one: '1 fynd',
    );
    return '$_temp0';
  }

  @override
  String turnBugsSummary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count buggar',
      one: '1 bugg',
    );
    return '$_temp0';
  }

  @override
  String turnFindingsOpenCount(int count) {
    return '$count öppna';
  }

  @override
  String findingStatusByActor(String status, String actor) {
    return '$status av $actor';
  }

  @override
  String get documents => 'Dokument';

  @override
  String get documentsRecent => 'Senaste';

  @override
  String get documentsMine => 'Mina dokument';

  @override
  String get documentsSharedWithMe => 'Delat med mig';

  @override
  String get documentsRecentlyDeleted => 'Nyligen raderade';

  @override
  String get documentsViewRecentlyDeleted => 'View recently deleted documents';

  @override
  String get documentsNewDocument => 'Nytt dokument';

  @override
  String get documentsNewCanvas => 'Ny arbetsyta';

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
  String get documentsPinned => 'Fästa';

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
  String get documentShare => 'Dela';

  @override
  String get documentShareMenu => 'Dela…';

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
  String get documentDelete => 'Radera';

  @override
  String get documentRestore => 'Återställ';

  @override
  String get documentDeletePermanently => 'Delete permanently';

  @override
  String get documentDeleteConfirmTitle => 'Delete document permanently?';

  @override
  String documentDeleteConfirmBody(String title) {
    return 'This permanently deletes \"$title\" and its revision history.';
  }

  @override
  String get documentEditorEdit => 'Redigera';

  @override
  String get documentEditorSplit => 'Delad';

  @override
  String get documentEditorPreview => 'Förhandsgranskning';

  @override
  String get documentSaving => 'Sparar…';

  @override
  String get documentSaved => 'Sparad';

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
  String get documentCanvasToolSelect => 'Markera';

  @override
  String get documentCanvasToolHand => 'Hand';

  @override
  String get documentCanvasToolDraw => 'Rita';

  @override
  String get documentCanvasToolEraser => 'Sudd';

  @override
  String get documentCanvasToolArrow => 'Pil';

  @override
  String get documentCanvasToolText => 'Text';

  @override
  String get documentCanvasToolRectangle => 'Rektangel';

  @override
  String get documentCanvasToolEllipse => 'Ellips';

  @override
  String get documentCanvasToolDiamond => 'Romb';

  @override
  String get documentCanvasToolLine => 'Linje';

  @override
  String get documentCanvasToolLaser => 'Laserpekare';

  @override
  String get documentCanvasToolFill => 'Fyllning';

  @override
  String get documentCanvasToolEmbed => 'Inbäddning';

  @override
  String documentCanvasFileTooLarge(String name, int megabytes) {
    return '$name är för stor. En arbetsyta tar emot filer på upp till $megabytes MB.';
  }

  @override
  String documentCanvasUploadsTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Laddar upp $count filer',
      one: 'Laddar upp $count fil',
    );
    return '$_temp0';
  }

  @override
  String documentCanvasUploadsDoneTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count filer uppladdade',
      one: '$count fil uppladdad',
    );
    return '$_temp0';
  }

  @override
  String documentCanvasUploadProgress(String sent, String total) {
    return '$sent av $total';
  }

  @override
  String get documentCanvasUploadWaiting => 'Väntar';

  @override
  String get documentCanvasUploadPaused => 'Pausad';

  @override
  String get documentCanvasUploadPause => 'Pausa uppladdning';

  @override
  String get documentCanvasUploadResume => 'Återuppta uppladdning';

  @override
  String get documentCanvasUploadCancel => 'Avbryt uppladdning';

  @override
  String get documentCanvasToolLock => 'Behåll verktyget aktivt efter ritning';

  @override
  String get documentCanvasMoreTools => 'Fler verktyg';

  @override
  String get documentCanvasMoreActions => 'Fler åtgärder';

  @override
  String get documentCanvasStyle => 'Stil';

  @override
  String get documentCanvasOrder => 'Ordning';

  @override
  String get documentCanvasBringToFront => 'Flytta längst fram';

  @override
  String get documentCanvasBringForward => 'Flytta framåt';

  @override
  String get documentCanvasSendBackward => 'Flytta bakåt';

  @override
  String get documentCanvasSendToBack => 'Flytta längst bak';

  @override
  String get documentCanvasAlign => 'Justera';

  @override
  String get documentCanvasAlignLeft => 'Justera till vänster';

  @override
  String get documentCanvasAlignCenterHorizontal => 'Centrera horisontellt';

  @override
  String get documentCanvasAlignRight => 'Justera till höger';

  @override
  String get documentCanvasAlignTop => 'Justera upptill';

  @override
  String get documentCanvasAlignCenterVertical => 'Centrera vertikalt';

  @override
  String get documentCanvasAlignBottom => 'Justera nedtill';

  @override
  String get documentCanvasDistributeHorizontal => 'Fördela horisontellt';

  @override
  String get documentCanvasDistributeVertical => 'Fördela vertikalt';

  @override
  String get documentCanvasGroup => 'Gruppera';

  @override
  String get documentCanvasUngroup => 'Avgruppera';

  @override
  String get documentCanvasLink => 'Länk';

  @override
  String get documentCanvasLock => 'Lås';

  @override
  String get documentCanvasUnlock => 'Lås upp';

  @override
  String get documentCanvasStrokeColor => 'Linjefärg';

  @override
  String get documentCanvasBackgroundColor => 'Bakgrundsfärg';

  @override
  String get documentCanvasColorTransparent => 'Transparent';

  @override
  String get documentCanvasOpacity => 'Opacitet';

  @override
  String get documentCanvasSolid => 'Heltäckande';

  @override
  String get documentCanvasStrokeWidth => 'Linjebredd';

  @override
  String get documentCanvasWidthThin => 'Tunn';

  @override
  String get documentCanvasWidthMedium => 'Medel';

  @override
  String get documentCanvasWidthBold => 'Tjock';

  @override
  String get documentCanvasWidthExtraBold => 'Extra tjock';

  @override
  String get documentCanvasStrokeStyle => 'Linjestil';

  @override
  String get documentCanvasStrokeDashed => 'Streckad';

  @override
  String get documentCanvasStrokeDotted => 'Prickad';

  @override
  String get documentCanvasEdges => 'Hörn';

  @override
  String get documentCanvasSharp => 'Vass';

  @override
  String get documentCanvasRound => 'Rund';

  @override
  String get documentCanvasArrowType => 'Piltyp';

  @override
  String get documentCanvasArrowSharpElbow => 'Vass vinkel';

  @override
  String get documentCanvasArrowheadStart => 'Pilspets i början';

  @override
  String get documentCanvasArrowheadEnd => 'Pilspets i slutet';

  @override
  String get documentCanvasArrowheadNone => 'Ingen';

  @override
  String get documentCanvasArrowheadBar => 'Streck';

  @override
  String get documentCanvasArrowheadDot => 'Prick';

  @override
  String get documentCanvasArrowheadTriangle => 'Triangel';

  @override
  String get documentCanvasFont => 'Typsnitt';

  @override
  String get documentCanvasFontNormal => 'Normal';

  @override
  String get documentCanvasFontCode => 'Kod';

  @override
  String get documentCanvasFontSize => 'Teckenstorlek';

  @override
  String get documentCanvasSizeSmall => 'Liten';

  @override
  String get documentCanvasSizeMedium => 'Medel';

  @override
  String get documentCanvasSizeLarge => 'Stor';

  @override
  String get documentCanvasSizeExtraLarge => 'Extra stor';

  @override
  String get documentCanvasTextAlign => 'Textjustering';

  @override
  String get documentCanvasTextAlignCenter => 'Centrera';

  @override
  String get documentCanvasTextAlignMiddle => 'Mitten';

  @override
  String get documentCanvasLinkEdit => 'Redigera länk';

  @override
  String get documentCanvasFindHint => 'Sök på arbetsytan';

  @override
  String documentCanvasFindCount(int current, int total) {
    return '$current av $total';
  }

  @override
  String get documentCanvasFindNoResults => 'Inga resultat';

  @override
  String get documentCanvasFindPrevious => 'Föregående träff';

  @override
  String get documentCanvasFindNext => 'Nästa träff';

  @override
  String get documentCanvasMinimap => 'Minikarta';

  @override
  String get documentCanvasMinimapShow => 'Visa minikarta';

  @override
  String get documentCanvasMinimapHide => 'Dölj minikarta';

  @override
  String get documentCanvasExitZenMode => 'Avsluta zenläge';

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
  String get documentRoleOwner => 'Ägare';

  @override
  String get documentRoleEditor => 'Redigerare';

  @override
  String get documentRoleViewer => 'Läsare';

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
      'Dokumentet ändrades någon annanstans medan du redigerade. Välj vilken version du vill behålla.';

  @override
  String get documentConflictKeepMine => 'Behåll min version';

  @override
  String get documentConflictLoadLatest => 'Läs in senaste versionen';

  @override
  String get documentSaveFailed => 'Ej sparad';

  @override
  String documentBlockHeading(int level) {
    return 'Rubrik $level';
  }

  @override
  String get documentBlockCallout => 'Callout';

  @override
  String get documentImagesFileType => 'Bilder';

  @override
  String get documentIconFileText => 'Dokument';

  @override
  String get documentIconWorkflow => 'Flöde';

  @override
  String get documentIconRocket => 'Lansering';

  @override
  String get documentIconLayers => 'Arkitektur';

  @override
  String get documentIconCode => 'Kod';

  @override
  String get documentIconTerminal => 'Terminal';

  @override
  String get documentIconCpu => 'Beräkning';

  @override
  String get documentIconNetwork => 'Nätverk';

  @override
  String get documentIconBug => 'Bugg';

  @override
  String get documentIconShield => 'Säkerhet';

  @override
  String get documentIconKeyRound => 'Nycklar';

  @override
  String get documentIconCompass => 'Färdplan';

  @override
  String get documentIconBookMarked => 'Handbok';

  @override
  String get documentIconNotebookText => 'Anteckningar';

  @override
  String get documentIconLightbulb => 'Idé';

  @override
  String get documentIconSparkles => 'AI';

  @override
  String get documentIconBot => 'Agent';

  @override
  String get documentIconTarget => 'Mål';

  @override
  String get documentIconFlag => 'Milstolpe';

  @override
  String get documentIconFlame => 'Populärt';

  @override
  String get documentIconTrophy => 'Framgång';

  @override
  String get documentIconUsers => 'Team';

  @override
  String get documentIconFolder => 'Samling';

  @override
  String get documentIconGlobe => 'Offentlig';

  @override
  String get triggerEventReviewBecameStale => 'Granskningen blev inaktuell';

  @override
  String get triggerReviewBecameStaleHelp =>
      'Nya commits ogiltigförklarade en aktiv PR-granskning.';

  @override
  String get reviewSeverityCritical => 'Kritisk';

  @override
  String get reviewSeverityMajor => 'Allvarlig';

  @override
  String get reviewSeverityMinor => 'Mindre';

  @override
  String get reviewSeverityTrivial => 'Triviell';

  @override
  String get reviewSeverityInfo => 'Info';

  @override
  String get reviewVerdictShip => 'Godkänn';

  @override
  String get reviewVerdictHold => 'Avvakta';

  @override
  String get reviewVerdictBlock => 'Blockera';

  @override
  String get reviewSuggestedChange => 'Föreslagen ändring';

  @override
  String get reviewFilters => 'Filter';

  @override
  String get reviewClearFilters => 'Rensa';

  @override
  String get reviewFindingReply => 'Svara';

  @override
  String get settingsLabs => 'Labs';

  @override
  String get settingsLabsDescription =>
      'Funktioner du kan testa innan de är färdiga. Varje funktion visar vad som händer med ditt arbete när den är avstängd.';

  @override
  String get settingsLabsEmptyTitle => 'Inget att testa just nu';

  @override
  String get settingsLabsEmptyDescription =>
      'En funktion som fortfarande testas visas här med egen omkopplare. Allt i den här versionen är redan på för alla.';

  @override
  String get settingsLabsStageAlpha => 'Alpha';

  @override
  String get settingsLabsStageBeta => 'Beta';

  @override
  String get settingsMaintenance => 'Underhåll';

  @override
  String get settingsMaintenanceDescription =>
      'Diagnostik och integritet, säkerhetskopior och bygget som servern kör.';

  @override
  String settingsChangedCount(int count) {
    return '$count ändrade';
  }

  @override
  String get settingsRestoreDeviceDefaults =>
      'Återställ enhetens standardvärden';

  @override
  String get settingsRestoreDeviceDefaultsTitle =>
      'Återställ enhetens standardvärden?';

  @override
  String get settingsRestoreDeviceDefaultsConfirm => 'Återställ standardvärden';

  @override
  String get settingsRestoreDeviceDefaultsNothing =>
      'Alla inställningar här har redan standardvärden.';

  @override
  String get settingsDiagnosticsRestoreMessage =>
      'Sandboxing slås på igen med backend som väljs automatiskt, datorn hålls vaken medan agenter körs och loggningen stängs av. Kraschrapporter och delning av diffar behålls som du angett. Endast den här enheten ändras.';

  @override
  String get desktopRestoreDefaultsMessage =>
      'Ikonen i systemfältet visas igen, att stänga fönstret håller appen igång och en start vid inloggning öppnar fönstret. Om appen startar vid inloggning ändras inte. Endast den här enheten ändras.';

  @override
  String get settingsDesktopAppOnly => 'Finns i skrivbordsappen.';

  @override
  String get settingsAudioOutputNeedsLibmpv =>
      'Installera libmpv på datorn och starta om appen för att välja var ljudet spelas upp.';

  @override
  String get settingsUpdatesComeWithSite =>
      'Webbläsaren kör den version som sajten erbjuder, så uppdateringar kommer när sajten uppdateras.';

  @override
  String get newsfeedContentBlockingDesktopOnly =>
      'Innehållsblockering fungerar i skrivbordsappens inbyggda läsare.';

  @override
  String get newsfeedReaderUnavailableHere =>
      'Den inbyggda läsaren är inte tillgänglig här. Artiklar öppnas i din webbläsare.';

  @override
  String get newsfeedFilterListsNeedBlocking =>
      'Slå på blockering av annonser och spårare för att använda filterlistor.';

  @override
  String get newsfeedTrustedSitesNeedBlocking =>
      'Slå på blockering av annonser och spårare för att välja betrodda sajter.';

  @override
  String get notificationsOffSoundReason =>
      'Slå på aviseringar för att välja ett ljud.';

  @override
  String get notificationsOffScheduleReason =>
      'Slå på aviseringar för att välja när de kommer.';

  @override
  String get notificationsOffEventsReason =>
      'Slå på aviseringar för att välja vilka händelser som ska meddela dig.';

  @override
  String notificationsMutedReposOfTotal(int muted, int total) {
    return '$muted av $total tystade';
  }

  @override
  String get notificationsQuietHoursWindow => 'Tider';

  @override
  String get notificationsQuietHoursWindowHint =>
      'Start och slut, i 24-timmarsformat.';

  @override
  String get settingsMembersInviteAdminOnly =>
      'Endast en administratör för arbetsytan kan bjuda in medlemmar.';

  @override
  String get accountPoolNeedsSecondAccount =>
      'Lägg till ett andra konto för att ställa in rotation.';

  @override
  String get settingsSandboxBackendNeedsSandboxing =>
      'Slå på sandboxing för att välja en backend.';

  @override
  String get settingsPreviewSampleHeading => 'Pull request redo för granskning';

  @override
  String get settingsPreviewSampleBody =>
      'Två agenter är klara med sina ändringar och alla kontroller är godkända.';

  @override
  String get settingsPreviewSampleCaption => 'Väntar på en granskare';

  @override
  String get settingsSearchHint => 'Sök i inställningar';

  @override
  String settingsSearchNoResults(String query) {
    return 'Ingen inställning matchar ”$query”.';
  }

  @override
  String get settingsSearchClear => 'Rensa sökningen';

  @override
  String get scmMenuPull => 'Pull';

  @override
  String get scmMenuPush => 'Push';

  @override
  String get scmMenuFetch => 'Fetch';

  @override
  String get scmMenuCommitStaged => 'Committa stagade';

  @override
  String get scmMenuCommitAll => 'Committa alla';

  @override
  String get scmMenuUndoLastCommit => 'Ångra senaste commit';

  @override
  String get scmMenuAmend => 'Amenda';

  @override
  String get scmMenuAmendStaged => 'Amenda stagade';

  @override
  String get scmMenuAmendAll => 'Amenda alla';

  @override
  String get scmMenuCopyPatch => 'Kopiera som patch';

  @override
  String get scmMenuPullPush => 'Pull, push';

  @override
  String get scmMenuSync => 'Synka';

  @override
  String get scmMenuPullRebase => 'Pull (rebase)';

  @override
  String get scmMenuFetchPrune => 'Fetch (prune)';

  @override
  String get scmMenuBranch => 'Gren';

  @override
  String get scmMenuMerge => 'Merga…';

  @override
  String get scmMenuRebase => 'Rebasa…';

  @override
  String get scmMenuCreate => 'Skapa…';

  @override
  String get scmMenuRename => 'Byt namn…';

  @override
  String get scmMenuDelete => 'Ta bort…';

  @override
  String get scmMenuDeleteRemote => 'Ta bort på fjärren…';

  @override
  String get scmMenuStash => 'Stash';

  @override
  String get scmMenuStashUntracked => 'Stash (inkludera ospårade)';

  @override
  String get scmMenuStashStaged => 'Stash stagade';

  @override
  String get scmMenuStashApplyLatest => 'Applicera senaste';

  @override
  String get scmMenuStashApply => 'Applicera…';

  @override
  String get scmMenuStashPopLatest => 'Pop senaste';

  @override
  String get scmMenuStashPop => 'Pop…';

  @override
  String get scmMenuStashDrop => 'Släpp…';

  @override
  String get scmMenuStashDropAll => 'Släpp alla…';

  @override
  String get scmPickMergeBranch => 'Välj en gren att merga';

  @override
  String get scmPickRebaseBranch => 'Välj en gren att rebasa på';

  @override
  String get scmRenameBranchTitle => 'Byt namn på gren';

  @override
  String get scmPickDeleteBranch => 'Välj en gren att ta bort';

  @override
  String get scmPickDeleteRemoteBranch => 'Välj en fjärrgren att ta bort';

  @override
  String get scmCreateTagTitle => 'Skapa tagg';

  @override
  String get scmTagName => 'Taggnamn';

  @override
  String get scmTagMessage => 'Meddelande (valfritt)';

  @override
  String get scmPickDeleteTag => 'Välj en tagg att ta bort';

  @override
  String get scmPickDeleteRemoteTag => 'Välj en tagg att ta bort på fjärren';

  @override
  String get scmPickStashApply => 'Välj en stash att applicera';

  @override
  String get scmPickStashPop => 'Välj en stash att pop';

  @override
  String get scmPickStashDrop => 'Välj en stash att släppa';

  @override
  String get scmNoStashes => 'Inga stash';

  @override
  String get scmNothingToPick => 'Inget att välja mellan';

  @override
  String get scmDeleteUnmergedTitle => 'Ta bort ej mergad gren?';

  @override
  String scmDeleteUnmergedBody(String branch) {
    return '⁨$branch⁩ har commits som inte finns på någon annan gren. Om du tar bort grenen förloras de.';
  }

  @override
  String get scmDeleteRemoteBranchTitle => 'Ta bort gren på fjärren?';

  @override
  String scmDeleteRemoteBranchBody(String branch) {
    return '⁨$branch⁩ tas bort från fjärren för alla.';
  }

  @override
  String get scmDeleteRemoteTagTitle => 'Ta bort tagg på fjärren?';

  @override
  String scmDeleteRemoteTagBody(String tag) {
    return '⁨$tag⁩ tas bort från fjärren för alla.';
  }

  @override
  String get scmDropStashTitle => 'Släpp stash?';

  @override
  String get scmDropStashBody => 'Ändringarna i den här stashen förloras.';

  @override
  String get scmDropAllStashesTitle => 'Släpp alla stash?';

  @override
  String get scmDropAllStashesBody =>
      'Ändringarna i varje stash i den här checkouten förloras.';

  @override
  String get scmDrop => 'Släpp';

  @override
  String get scmPulled => 'Pull klar';

  @override
  String get scmUpToDate => 'Redan uppdaterad';

  @override
  String get scmPullFailed => 'Pull misslyckades';

  @override
  String get scmFetched => 'Fetch klar';

  @override
  String get scmCommitUndone => 'Senaste commit ångrad';

  @override
  String scmMerged(String ref) {
    return 'Mergade ⁨$ref⁩';
  }

  @override
  String scmRebased(String ref) {
    return 'Rebasad på ⁨$ref⁩';
  }

  @override
  String scmBranchRenamed(String branch) {
    return 'Bytte namn till ⁨$branch⁩';
  }

  @override
  String scmBranchDeleted(String branch) {
    return 'Tog bort ⁨$branch⁩';
  }

  @override
  String scmRemoteBranchDeleted(String branch) {
    return 'Tog bort ⁨$branch⁩ på fjärren';
  }

  @override
  String scmTagCreated(String tag) {
    return 'Skapade tagg ⁨$tag⁩';
  }

  @override
  String scmTagDeleted(String tag) {
    return 'Tog bort tagg ⁨$tag⁩';
  }

  @override
  String scmRemoteTagDeleted(String tag) {
    return 'Tog bort tagg ⁨$tag⁩ på fjärren';
  }

  @override
  String get scmStashed => 'Stashad';

  @override
  String get scmStashApplied => 'Stash applicerad';

  @override
  String get scmStashDropped => 'Stash släppt';

  @override
  String get scmStashesDropped => 'Alla stash släppta';

  @override
  String get scmStashConflict =>
      'Applicerad med konflikter. Lös dem i filerna. Stashen behölls.';

  @override
  String get scmCommitMessageNeeded => 'Skriv ett commitmeddelande först';

  @override
  String get scmNoPatch => 'Inga ändringar att kopiera';

  @override
  String get scmActionFailed => 'Git kunde inte göra det';

  @override
  String get scmRefusalNoWorktree =>
      'Det här utrymmet har ingen checkout av repot';

  @override
  String get scmRefusalDetached => 'Checka ut en gren först';

  @override
  String get scmRefusalInvalidName => 'Namnet är inte giltigt';

  @override
  String get scmRefusalUnknownRef => 'Den finns inte längre';

  @override
  String get scmRefusalExists => 'Namnet är redan upptaget';

  @override
  String get scmRefusalDirty => 'Committa eller förkasta ändringar först';

  @override
  String get scmRefusalConflict =>
      'Det skulle ge en konflikt, så inget ändrades';

  @override
  String get scmRefusalNothingToUndo =>
      'Det finns ingen tidigare commit att gå tillbaka till';

  @override
  String get scmRefusalCurrentBranch => 'Byt till en annan gren först';

  @override
  String get scmRefusalNotMerged => 'Grenen har omergade commits';

  @override
  String get scmRefusalDefaultBranch => 'Huvudgrenen kan inte tas bort här';

  @override
  String get scmRefusalStackLayer => 'Grenen ingår i en stack';

  @override
  String get scmRefusalNothingToStash => 'Inga ändringar att stasha';

  @override
  String get scmRefusalSharedStash => 'Stashar finns inte i den här checkouten';

  @override
  String get scmRefusalTooLarge => 'Ändringarna är för stora för att kopieras';
}
