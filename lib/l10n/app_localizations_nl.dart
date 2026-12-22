// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Dutch Flemish (`nl`).
class AppLocalizationsNl extends AppLocalizations {
  AppLocalizationsNl([String locale = 'nl']) : super(locale);

  @override
  String steeringForceSendFailed(String error) {
    return 'Kon dat nu niet versturen: $error';
  }

  @override
  String get questionAnswerNotDelivered =>
      'Je antwoord is niet afgeleverd. De vraag is misschien al beantwoord, of de agent wacht niet meer.';

  @override
  String get succeeded => 'Geslaagd';

  @override
  String agentRunRetryLabel(int number, String time) {
    return 'Nieuwe poging #$number · $time';
  }

  @override
  String agentRunStarting(String time) {
    return 'Wordt gestart · $time';
  }

  @override
  String get agentActivityFollowingLive => 'Live activiteit volgen';

  @override
  String get agentActivityJumpToLatest => 'Naar nieuwste';

  @override
  String get agentActivityLoadFailed =>
      'Kon de activiteit van deze run niet laden';

  @override
  String get agentActivityNotRecorded =>
      'Er is geen activiteit vastgelegd voor deze run';

  @override
  String get agentActivityNotRecordedHint =>
      'Runs die eindigden voordat activiteitsvastlegging aan stond, hebben geen tijdlijn.';

  @override
  String get agentActivityRunUnavailable =>
      'Deze run is niet langer beschikbaar';

  @override
  String agentActivitySubagentOf(String agent) {
    return 'Subagent van $agent';
  }

  @override
  String get agentActivityUnsupported =>
      'Activiteitsvastlegging is niet beschikbaar op de verbonden server';

  @override
  String get agentActivityUnsupportedHint =>
      'Herstart de app zodat de nieuwste serverbuild wordt gebruikt.';

  @override
  String get agentActivityUnsupportedHintRemote =>
      'Werk de verbonden server bij en herstart het cc_server-proces.';

  @override
  String get agentActivityWaiting => 'Wachten op activiteit…';

  @override
  String get created => 'Aangemaakt';

  @override
  String dictationStart(String shortcut) {
    return 'Dictaat starten ($shortcut)';
  }

  @override
  String dictationStop(String shortcut) {
    return 'Dictaat stoppen ($shortcut)';
  }

  @override
  String dictationHoldToTalkTooltip(String shortcut) {
    return 'Houd vast om te spreken ($shortcut)';
  }

  @override
  String get dictationReleaseToStop => 'Laat los om te stoppen';

  @override
  String get dictationFinalizing => 'Afronden…';

  @override
  String get dictationListening => 'Aan het luisteren…';

  @override
  String get dictationUnavailable =>
      'Dictaat vereist een spraakmodel op de serverhost. Stel er een in bij de spraakinstellingen.';

  @override
  String get dictationFailedToStart => 'Kan dictaat niet starten';

  @override
  String get dictationHoldToTalkTitle => 'Houd vast om te spreken';

  @override
  String get dictationHoldToTalkDescription =>
      'Houd de microfoonknop of de sneltoets ingedrukt om te dicteren en laat los om te stoppen. Wanneer uit, druk één keer om te starten en nogmaals om te stoppen.';

  @override
  String get focusConversation => 'Naar gesprek';

  @override
  String get ideAgentActivity => 'Agentactiviteit';

  @override
  String get keybindingPushToTalk => 'Druk om te spreken';

  @override
  String get agentPermissions => 'Agentmachtigingen';

  @override
  String get agentPermissionsSettingsDescription =>
      'Bepaal wat agents zelf mogen doen, eerst moeten vragen of nooit mogen doen — per werkruimte of ruimte.';

  @override
  String get agentPermissionsMatrixDescription =>
      'Stel per soort effect een beslissing in. Regels werken door: ruimte overschrijft werkruimte, en werkruimte overschrijft de modusvoorinstelling. De meest specifieke regel wint.';

  @override
  String get guardrailLoading => 'Regels laden…';

  @override
  String get guardrailRulesLoadFailed => 'Kon de machtigingsregels niet laden.';

  @override
  String get guardrailScopeWorkspace => 'Werkruimte';

  @override
  String get guardrailScopeSpace => 'Ruimte';

  @override
  String get guardrailSelectSpace => 'Selecteer een ruimte';

  @override
  String get guardrailNoSpaces => 'Nog geen ruimtes in deze werkruimte.';

  @override
  String get guardrailClassFileDelete => 'Een bestand verwijderen';

  @override
  String get guardrailClassFileWriteOutsideWorktree =>
      'Buiten de worktree schrijven';

  @override
  String get guardrailClassGitCommit => 'Een commit maken';

  @override
  String get guardrailClassGitPush => 'Naar een remote pushen';

  @override
  String get guardrailClassPrCreate => 'Een pull request openen';

  @override
  String get guardrailClassPrPublish =>
      'Een pull request bijwerken of samenvoegen';

  @override
  String get guardrailClassVendorSyncWrite =>
      'Naar een externe tracker schrijven';

  @override
  String get guardrailClassNetworkEgress => 'Toegang tot het netwerk';

  @override
  String get guardrailClassSecretAccess => 'Een secret lezen';

  @override
  String get guardrailClassPackageInstall => 'Een pakket installeren';

  @override
  String get guardrailClassProcessSpawn => 'Een proces uitvoeren';

  @override
  String get guardrailClassWorkspaceMutation => 'Werkruimtestructuur wijzigen';

  @override
  String get guardrailClassEnclosureControl => 'Een omhulling (rig) aansturen';

  @override
  String get navRigs => 'Rigs';

  @override
  String get rigsUnsupportedServer =>
      'Deze server kan geen rig-oppervlakken hosten. Controleer de hostvereisten voor de machine die je wilt gebruiken.';

  @override
  String get rigSurfaceComputer => 'Computer';

  @override
  String get rigSurfaceBrowser => 'Browser';

  @override
  String get rigSurfaceAndroid => 'Android';

  @override
  String get rigSurfaceIosSimulator => 'iOS-simulator';

  @override
  String get rigSurfaceAppWindow => 'App-venster';

  @override
  String rigSurfaceBrowserEngine(String engine) {
    return '$engine';
  }

  @override
  String rigBrowserEngineHint(String engine) {
    return 'Een wegwerp-$engine, geïsoleerd van je machine. Open een andere engine om dezelfde pagina naast elkaar te vergelijken.';
  }

  @override
  String get rigPhaseReady => 'Klaar';

  @override
  String get rigPhaseStarting => 'Starten';

  @override
  String get rigPhaseParked => 'Gepauzeerd';

  @override
  String get rigPhaseClosing => 'Afsluiten';

  @override
  String get rigPhaseClosed => 'Gesloten';

  @override
  String get rigPhaseFailed => 'Mislukt';

  @override
  String get rigPhaseUnknown => 'Onbekend';

  @override
  String get rigNotAccelerated => 'Geëmuleerd';

  @override
  String get rigAudioListen => 'Naar de machine luisteren';

  @override
  String get rigAudioMute => 'De machine dempen';

  @override
  String get rigYouHaveControl => 'Jij hebt de besturing';

  @override
  String get rigBackendAvailable => 'Beschikbaar';

  @override
  String get rigBackendUnavailable => 'Niet beschikbaar';

  @override
  String get rigEgressNotEnforced =>
      'Het netwerk is niet afgeschermd op deze backend — die regelt zijn eigen verbinding.';

  @override
  String get rigStartMachine => 'Machine starten';

  @override
  String get rigStartHint =>
      'Start een wegwerp-VM die je met je agents deelt voor dit gesprek. Hij wordt bij het sluiten vernietigd en niets erin raakt jouw computer.';

  @override
  String get rigStartAndroidHint =>
      'Maakt verbinding met een Android-emulator die al op de server wordt uitgevoerd. De netwerktoegang is niet geïsoleerd.';

  @override
  String get rigStartIosHint =>
      'Maakt een tijdelijke iOS-simulator op een macOS-server. Deze wordt verwijderd wanneer de testomgeving wordt gesloten; de netwerktoegang is niet geïsoleerd.';

  @override
  String get rigTechnicalDetails => 'Technische details';

  @override
  String get rigStopMachine => 'Machine stoppen';

  @override
  String get rigHomeButton => 'Home';

  @override
  String get rigRotateClockwise => 'Draai met de klok mee';

  @override
  String get rigRotateCounterclockwise => 'Draai tegen de klok in';

  @override
  String get rigTakeScreenshot => 'Maak een schermafbeelding';

  @override
  String get rigScreenshotSaved => 'Schermafbeelding opgeslagen';

  @override
  String rigScreenshotSaveFailed(String error) {
    return 'Kon de schermafbeelding niet opslaan: $error';
  }

  @override
  String get rigSurfaceUnavailable =>
      'Deze server kan dit soort machine niet draaien.';

  @override
  String get rigTabNeedsConversation =>
      'Open eerst een gesprek — een machine hoort bij één gesprek, zodat jij en je agents naar hetzelfde scherm kijken.';

  @override
  String get ideMenuSectionTools => 'Gereedschap';

  @override
  String get ideMenuSectionMachines => 'Machines';

  @override
  String get ideMenuSectionReopen => 'Opnieuw openen';

  @override
  String get ideMenuSearchHint => 'Zoeken';

  @override
  String get ideMenuNoMatches => 'Geen resultaten';

  @override
  String get rigMenuComputer => 'Computer';

  @override
  String get rigMenuBrowser => 'Browser';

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
    return '$name sluiten?';
  }

  @override
  String get ideCloseKeepBodyMachine =>
      'De machine blijft op de achtergrond draaien — open hem wanneer je wilt weer via de zijbalk. Zet hem uit om zijn geheugen nu vrij te maken.';

  @override
  String get ideCloseKeepBodyShell =>
      'De opdracht draait op de achtergrond door — open de shell wanneer je wilt weer via de zijbalk. Beëindig hem om te stoppen waar hij mee bezig is.';

  @override
  String get ideCloseKeepBodyAgent =>
      'De agent werkt op de achtergrond door — open het gesprek wanneer je wilt weer via de zijbalk. Stop hem om de run nu te beëindigen.';

  @override
  String get ideCloseKeepRunning => 'Laten doorlopen';

  @override
  String get ideCloseShutDownMachine => 'Uitzetten';

  @override
  String get ideCloseEndShell => 'Shell beëindigen';

  @override
  String get ideCloseStopAgent => 'Agent stoppen';

  @override
  String get rigsSettingsSubtitle =>
      'Wat deze server kan starten, welke basis-images hij nodig heeft en welke machines nu draaien';

  @override
  String get rigsCapabilitiesTitle => 'Deze server';

  @override
  String get rigInstallIosAutomation => 'iOS-automatiseringsbridge installeren';

  @override
  String get rigInstallingIosAutomation =>
      'iOS-automatiseringsbridge installeren…';

  @override
  String get rigIosAutomationInstalled =>
      'iOS-automatiseringsbridge geïnstalleerd';

  @override
  String get rigsImagesTitle => 'Basis-images';

  @override
  String get rigsImagesHint =>
      'Elke rig start vanaf een van deze alleen-lezen images. Elke sessie schrijft naar een wegwerplaag, zodat een rig nooit kan veranderen waarmee de volgende start.';

  @override
  String get rigsRunningTitle => 'Draait nu';

  @override
  String get rigsNoneRunning => 'Er draaien geen machines.';

  @override
  String get rigsCustomImagesTitle => 'Aangepaste images (deze werkruimte)';

  @override
  String get rigsCustomImagesHint =>
      'Wijs de Terminal (VM) of Browser (VM) naar je eigen image — breid de standaarden uit met de tools van je project, of gebruik een compatibele uit een registry. Nieuwe machines gebruiken die; draaiende houden hun eigen. Zie de rigs-gids voor wat een image moet bieden.';

  @override
  String get rigsCustomTerminalImageLabel => 'Terminal (VM)-image';

  @override
  String get rigsCustomBrowserImageLabel => 'Browser (VM)-image';

  @override
  String get rigsCustomImagePlaceholder =>
      'bijv. ghcr.io/acme/dev-shell:1.2 — leeg voor de standaard';

  @override
  String get rigsCustomImageInvalid =>
      'Voer een registry-referentie in zoals repo/naam:tag. Lokale paden en archieven zijn niet toegestaan.';

  @override
  String get rigsCustomImageSaved =>
      'Opgeslagen. Nieuwe machines booten deze image; draaiende houden hun eigen.';

  @override
  String get rigsEgressTitle => 'Browser-egress (deze workspace)';

  @override
  String get rigsEgressHint =>
      'Extra hosts die de ingesloten browser mag bereiken — één per regel: een exacte host (api.example.com) of een wildcard voor de subdomeinen (*.example.com). De productsite blijft altijd toegestaan. Nieuwe machines gebruiken de lijst; draaiende behouden de hunne.';

  @override
  String rigsEgressInvalid(String host) {
    return '\"$host\" is geen geldige host.';
  }

  @override
  String get rigsEgressSaved =>
      'Opgeslagen. Nieuwe browsermachines staan deze hosts toe; draaiende behouden de hunne.';

  @override
  String get rigImageInstalled => 'Geïnstalleerd';

  @override
  String get rigImageNotDownloaded => 'Niet gedownload';

  @override
  String get rigImageNotPublished => 'Niet gepubliceerd';

  @override
  String get rigImageNotPublishedHint =>
      'Er is nog geen image gepubliceerd hiervoor, dus er is niets te downloaden. Importeer een compatibele schijf-image om dit in te schakelen.';

  @override
  String get rigImageDownload => 'Downloaden';

  @override
  String get rigImageDownloading => 'Downloaden…';

  @override
  String get rigImageImport => 'Importeren';

  @override
  String get rigImageImportMessage =>
      'Pad naar een qcow2-schijfimage op het bestandssysteem van de server. Het wordt naar de image-opslag gekopieerd, dus het bestand mag daarna verplaatst worden.';

  @override
  String get rigConnectingStream => 'Verbinden met de rig';

  @override
  String get rigStreamNotAllowed => 'Je hebt geen toegang tot deze rig.';

  @override
  String get rigStreamNotRunning => 'Deze rig draait niet meer.';

  @override
  String get rigStreamNeedsFfmpeg =>
      'Live weergave heeft ffmpeg op deze host nodig. Installeer ffmpeg en open het tabblad opnieuw.';

  @override
  String get rigStreamNeedsScreenCapture =>
      'Live weergave vereist Schermopname. Sta dit toe voor Control Center in Systeeminstellingen en open het tabblad opnieuw.';

  @override
  String get rigStreamEnded => 'De live weergave is beëindigd.';

  @override
  String get rigStreamFailed => 'De live weergave kon niet worden geopend.';

  @override
  String get rigStreamDisconnected => 'Niet verbonden met een server.';

  @override
  String rigDropSendingOne(String name) {
    return '\"$name\" wordt naar de machine gekopieerd…';
  }

  @override
  String rigDropSendingMany(int count) {
    return '$count bestanden worden naar de machine gekopieerd…';
  }

  @override
  String get rigTerminalDropSending => 'Wordt naar de machine gekopieerd…';

  @override
  String get rigTerminalPasteImage =>
      'Geplakte afbeelding opgeslagen in de machine';

  @override
  String get rigPortsTitle => 'Doorgestuurde poorten';

  @override
  String get rigPortsTooltip => 'Poorten die openstaan in deze machine';

  @override
  String get rigPortsEmpty =>
      'Er luistert nog niets. Start een server in de terminal — een dev-server op poort 3000 verschijnt hier.';

  @override
  String get rigPortsAdd => 'Poort toevoegen';

  @override
  String get rigPortsAddHint => 'Gastpoort om door te sturen (bijv. 3000)';

  @override
  String get rigPortsAutoForward => 'Poorten automatisch doorsturen';

  @override
  String get rigPortsCopyUrl => 'Lokale URL kopiëren';

  @override
  String rigPortsCopiedUrl(String url) {
    return '$url gekopieerd';
  }

  @override
  String get rigPortsStopForward => 'Doorsturen stoppen';

  @override
  String get rigPortsExposeLan => 'Delen op lokaal netwerk';

  @override
  String get rigPortsLanPrivate => 'Alleen lokaal';

  @override
  String get rigPortsLanShared => 'Op het netwerk';

  @override
  String get rigPortsSetDomain => 'Een browserdomein instellen (.test)';

  @override
  String get rigPortsDomainHint =>
      'Domein voor de Browser (VM), bijv. myapp.test — daar bereikbaar, niet op de host';

  @override
  String get rigPortsProcessUnknown => 'onbekend proces';

  @override
  String get rigPortsInactive => 'luistert niet';

  @override
  String get rigPortsTooltipHost => 'Poorten open in deze terminal';

  @override
  String get rigPortsEmptyHost =>
      'Er luistert nog niets in deze terminal. Start een server en die verschijnt hier.';

  @override
  String get rigPortsAddHintHost => 'Poort om te mappen (bijv. 5173)';

  @override
  String get rigPortsLocalPortHint => 'Lokale poort (optioneel)';

  @override
  String rigPortsDestDesktop(int port) {
    return 'localhost:$port';
  }

  @override
  String rigPortsDestBrowser(int port) {
    return 'localhost:$port in de browser (VM)';
  }

  @override
  String get rigPortsDestBrowserUnreachable => 'browser (VM) niet gekoppeld';

  @override
  String rigPortsDestAndroid(int port) {
    return 'localhost:$port op Android';
  }

  @override
  String get rigPortsDestAndroidUnreachable => 'Android niet gekoppeld';

  @override
  String rigImagesMissing(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'nog $count basis-images te downloaden',
      one: 'nog 1 basis-image te downloaden',
    );
    return '$_temp0';
  }

  @override
  String get guardrailDecisionAllow => 'Toestaan';

  @override
  String get guardrailDecisionPrompt => 'Eerst vragen';

  @override
  String get guardrailDecisionDeny => 'Weigeren';

  @override
  String get guardrailSourceThisScope => 'Dit bereik';

  @override
  String get guardrailSourceDefault => 'Standaardwaarde';

  @override
  String get guardrailSourcePreset => 'Modusvoorinstelling';

  @override
  String get guardrailSourceInherited => 'Overgenomen';

  @override
  String get guardrailClearToInherited => 'Terug naar overgenomen waarde';

  @override
  String get guardrailWhatIf => 'Wat als?';

  @override
  String get guardrailWhatIfDescription =>
      'Bekijk hoe de huidige regels een actie zouden afhandelen, met dezelfde logica die voor de agents geldt.';

  @override
  String get guardrailProbeActionLabel => 'Actie';

  @override
  String get guardrailProbeCommandLabel => 'Opdracht (optioneel)';

  @override
  String get guardrailProbeCommandHint => 'bijv. git push origin main';

  @override
  String get guardrailProbeSpaceLabel => 'Ruimte (optioneel)';

  @override
  String get guardrailProbeNone => 'Geen';

  @override
  String get guardrailProbeModeLabel => 'Modus';

  @override
  String get guardrailProbeResult => 'Resultaat';

  @override
  String get guardrailProbeSource => 'Bron:';

  @override
  String get guardrailAdapterHarness => 'Ingebouwde harness';

  @override
  String get guardrailAdapterClaudeCli => 'Claude CLI';

  @override
  String get obsStatCost => 'kosten';

  @override
  String obsStatDelegatedCost(String amount) {
    return '+$amount gedelegeerd';
  }

  @override
  String get obsStatDuration => 'duur';

  @override
  String get obsStatTokens => 'tokens';

  @override
  String get obsStatTools => 'tools';

  @override
  String get openAgentActivity => 'Activiteit openen';

  @override
  String get navCalendar => 'Agenda';

  @override
  String get serverConnection => 'Serververbinding';

  @override
  String get serverModeLocal => 'In deze app uitvoeren';

  @override
  String get serverModeLocalDescription =>
      'Control Center draait een eigen server op dit apparaat en bewaart je gegevens lokaal.';

  @override
  String get serverRemoteUrl => 'Server-URL';

  @override
  String get serverRemoteDeviceId => 'Apparaat-id';

  @override
  String get serverRemotePairingKey => 'Koppelingssleutel';

  @override
  String get serverRemotePairingKeyHint =>
      'Plak de koppelingssleutel van de externe server';

  @override
  String get serverSetupInviteCode => 'Uitnodigingscode';

  @override
  String get serverSetupInviteCodeHint =>
      'Plak een eenmalige uitnodigingscode (laat leeg om een koppelingssleutel te gebruiken)';

  @override
  String get serverDiscoveryTooltip => 'Zoek servers op je netwerk';

  @override
  String get serverDiscoveryTitle => 'Servers op je netwerk';

  @override
  String get serverDiscoverySearching => 'Zoeken naar servers…';

  @override
  String get serverDiscoveryEmpty =>
      'Geen servers gevonden. Controleer of de server draait en dat dit apparaat hem kan bereiken, en zoek daarna opnieuw.';

  @override
  String get serverDiscoveryRefresh => 'Opnieuw zoeken';

  @override
  String get serverListActive => 'Actief';

  @override
  String get serverListSwitch => 'Wisselen';

  @override
  String get serverListAddTitle => 'Server toevoegen';

  @override
  String get serverListRemoveActiveHint =>
      'Wissel naar een andere server voordat je deze verwijdert.';

  @override
  String get serverSwitchFailedTitle => 'Kon niet van server wisselen';

  @override
  String get serverListInsecureBadge => 'Onveilig';

  @override
  String get connectionPathLocal => 'Lokaal';

  @override
  String get connectionPathLan => 'LAN';

  @override
  String get connectionPathTailnet => 'Tailnet';

  @override
  String get shutdownTitle => 'Afsluiten';

  @override
  String get shutdownSubtitle => 'Lokale server wordt gesloten';

  @override
  String get shutdownServiceApprovals => 'Goedkeuringen';

  @override
  String get shutdownServiceBackgroundJobs => 'Achtergrondtaken';

  @override
  String get shutdownServiceScheduler => 'Taakplanner';

  @override
  String get shutdownServiceCalendar => 'Agenda-synchronisatie';

  @override
  String get shutdownServiceWeather => 'Weer';

  @override
  String get shutdownServiceSoundscape => 'Geluidslandschap';

  @override
  String get shutdownServiceMeetings => 'Vergaderingen';

  @override
  String get shutdownServiceVoiceModels => 'Spraakmodellen';

  @override
  String get shutdownServiceNetworking => 'Netwerk';

  @override
  String get shutdownServicePresence => 'Aanwezigheid';

  @override
  String get shutdownServiceDataSync => 'Gegevenssynchronisatie';

  @override
  String get shutdownServiceDeviceRelay => 'Apparaat-relay';

  @override
  String get shutdownServiceMcpConnections => 'MCP-verbindingen';

  @override
  String get shutdownServiceCodeEditors => 'Code-editors';

  @override
  String get serverSharingTitle => 'Deze server delen';

  @override
  String get serverSharingDescription =>
      'Maak deze server bereikbaar vanaf je andere apparaten. Er wordt niets openbaar gemaakt totdat je hieronder een tunnel inschakelt. Koppelingsuitnodigingen bevatten automatisch de actuele adressen van de server; maak ze aan in de werkruimte-instellingen.';

  @override
  String get serverSharingUnavailable =>
      'Deelinstellingen zijn niet beschikbaar op deze server.';

  @override
  String get serverSharingMdnsLabel => 'LAN-detectie';

  @override
  String get serverSharingMdnsOn =>
      'Deze server wordt aangekondigd op je lokale netwerk (mDNS)';

  @override
  String get serverSharingMdnsOff =>
      'Deze server wordt niet aangekondigd op je lokale netwerk (mDNS)';

  @override
  String get serverSharingTunnelLabel => 'Tunnel';

  @override
  String get serverSharingTunnelHelper =>
      'Een ingeschakelde tunnel maakt deze server bereikbaar vanaf het internet. Openbare toegang is opt-in en staat standaard uit.';

  @override
  String get serverSharingProviderOff => 'Uit';

  @override
  String get serverSharingProviderCloudflared => 'Cloudflared';

  @override
  String get serverSharingProviderNgrok => 'ngrok';

  @override
  String get serverSharingProviderTailscale => 'Tailscale';

  @override
  String get serverSharingPublicUrlLabel => 'Openbare URL';

  @override
  String get serverSharingTunnelStarting => 'Tunnel wordt gestart…';

  @override
  String serverSharingTunnelError(String error) {
    return 'Tunnelfout: $error';
  }

  @override
  String get serverSharingTunnelUpNoUrl =>
      'De tunnel is actief. Bereik hem via je geconfigureerde DNS-hostnaam.';

  @override
  String get serverSharingRelayLabel => 'Doorsturen';

  @override
  String serverSharingRelayUsage(String amount) {
    return 'Doorgestuurd deze maand: $amount';
  }

  @override
  String serverSharingRelaySessions(int count) {
    return 'Actieve doorstuursessies: $count';
  }

  @override
  String get serverSharingUpdateFailedTitle => 'Kon delen niet bijwerken';

  @override
  String get pairNewClient => 'Een nieuwe client koppelen';

  @override
  String get pairClientNameHint =>
      'Geef deze client een naam (bijv. Werklaptop)';

  @override
  String get pairClientTypeWeb => 'Webbrowser';

  @override
  String get pairClientTypeDesktop => 'Desktop-app';

  @override
  String get pairClientTypePhone => 'Telefoon';

  @override
  String get pairAction => 'Koppelen';

  @override
  String get revoke => 'Intrekken';

  @override
  String get pairCredentialsIntro =>
      'Verbind de nieuwe client met deze gegevens, of open de link erop.';

  @override
  String get pairLinkLabel => 'Link';

  @override
  String get pairScanQr =>
      'Scan deze QR-code met de camera van je telefoon om te koppelen.';

  @override
  String get pairServerUnreachableTitle => 'Niet bereikbaar';

  @override
  String get pairServerUnreachable =>
      'Andere apparaten kunnen deze server niet rechtstreeks bereiken, dus een nieuwe client kan geen verbinding maken. Stel de publieke URL van de server in om meer clients te koppelen.';

  @override
  String get serverSetupRunLocal => 'In deze app uitvoeren';

  @override
  String get serverSetupConnect => 'Verbinden';

  @override
  String get serverSetupInvalidUrl =>
      'Voer een geldige ws:// of wss:// server-URL in.';

  @override
  String get serverSetupCouldNotConnect => 'Verbinden mislukt';

  @override
  String get serverSetupErrorUnreachable =>
      'We konden de server niet bereiken. Controleer of deze draait en of dit apparaat hem kan bereiken (zelfde netwerk of relay).';

  @override
  String get serverSetupErrorIdentityMismatch =>
      'De identiteit van de server komt niet overeen met de op dit apparaat opgeslagen identiteit. Als de server opnieuw is geïnstalleerd of gereset, verwijder dan de opgeslagen server en koppel opnieuw.';

  @override
  String get serverSetupErrorAuthRejected =>
      'De server heeft dit apparaat geweigerd. Controleer of de koppelsleutel en het apparaat-id overeenkomen met wat de server heeft uitgegeven.';

  @override
  String get serverSetupErrorInviteRejected =>
      'Die uitnodigingscode is ongeldig of verlopen. Vraag om een nieuwe.';

  @override
  String get serverSetupErrorGeneric =>
      'Er is iets misgegaan tijdens het verbinden. Klap de technische details hieronder uit voor meer informatie.';

  @override
  String get serverSetupErrorDetails => 'Technische details';

  @override
  String get serverActivityTitle => 'Serveractiviteit';

  @override
  String get serverActivityStarting => 'Lokale server wordt gestart…';

  @override
  String get serverActivityConnecting => 'Verbinding met server wordt gemaakt…';

  @override
  String get serverActivityStartFailed => 'Server kon niet worden gestart';

  @override
  String get serverActivityDownloadFailed => 'Download mislukt';

  @override
  String get serverActivityStatusUnavailable =>
      'Modelstatus kon niet worden gelezen';

  @override
  String get serverActivityPreparingModel => 'Model wordt voorbereid…';

  @override
  String get serverActivityPortInUse =>
      'De serverpoort is al in gebruik. Stop het andere proces of kies een andere poort op de server.';

  @override
  String get serverActivityStartFailedHint =>
      'Bekijk de technische details en probeer het opnieuw via de serverinstellingen.';

  @override
  String calendarMoreEvents(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'nog $count',
      one: 'nog 1',
    );
    return '$_temp0';
  }

  @override
  String calendarAllDayEventCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count afspraken',
      one: '1 afspraak',
    );
    return '$_temp0';
  }

  @override
  String get calendarCollapseAllDay => 'Afspraken voor de hele dag samenvouwen';

  @override
  String get calendarExpandAllDay => 'Afspraken voor de hele dag uitvouwen';

  @override
  String get calendarViewMonth => 'Maand';

  @override
  String get calendarViewWeek => 'Week';

  @override
  String get calendarViewAgenda => 'Agenda';

  @override
  String get calendarConnectGoogle => 'Google Agenda verbinden';

  @override
  String get calendarConnectDescription =>
      'Synchroniseer je Google Agenda om afspraken hier te zien en meldingen te krijgen voordat vergaderingen beginnen.';

  @override
  String get calendarDisconnect => 'Verbinding verbreken';

  @override
  String get calendarReconnect => 'Opnieuw verbinden';

  @override
  String get calendarEmptyNoEvents => 'Geen afspraken in dit bereik';

  @override
  String get calendarJoinMeet => 'Deelnemen aan vergadering';

  @override
  String get calendarJoinAndRecord => 'Deelnemen en opnemen';

  @override
  String get calendarRecordFailed => 'Kan opname niet starten';

  @override
  String get calendarFromCalendar => 'Uit de agenda';

  @override
  String get calendarLinkedMeeting => 'Gekoppelde vergadering';

  @override
  String get calendarToday => 'Vandaag';

  @override
  String get calendarAllDay => 'Hele dag';

  @override
  String calendarWeekNumber(int number) {
    return 'Week $number';
  }

  @override
  String get calendarPreviousPeriod => 'Vorige';

  @override
  String get calendarNextPeriod => 'Volgende';

  @override
  String calendarLastSynced(String time) {
    return 'Gesynchroniseerd $time';
  }

  @override
  String get calendarNeverSynced => 'Nog niet gesynchroniseerd';

  @override
  String get calendarSyncing => 'Synchroniseren…';

  @override
  String get calendarViewDay => 'Dag';

  @override
  String get calendarShow => 'Tonen';

  @override
  String get calendarHide => 'Verbergen';

  @override
  String get calendarRsvpGoing => 'Aanwezig?';

  @override
  String get calendarRsvpYes => 'Ja';

  @override
  String get calendarRsvpNo => 'Nee';

  @override
  String get calendarRsvpMaybe => 'Misschien';

  @override
  String get calendarRsvpFailed => 'Kon je reactie niet bijwerken';

  @override
  String get calendarNewEvent => 'Nieuwe afspraak';

  @override
  String get calendarComposerTitleHint => 'Voeg een titel toe';

  @override
  String get calendarComposerStarts => 'Begint';

  @override
  String get calendarComposerEnds => 'Eindigt';

  @override
  String get calendarComposerDate => 'Datum';

  @override
  String get calendarComposerEndDate => 'Laatste dag';

  @override
  String get calendarComposerGuestsHint => 'Voeg gasten toe via e-mail';

  @override
  String get calendarComposerMeet => 'Google Meet-link toevoegen';

  @override
  String get calendarComposerLocationHint => 'Voeg een locatie toe';

  @override
  String get calendarComposerDescriptionHint => 'Voeg een beschrijving toe';

  @override
  String get calendarComposerCalendar => 'Agenda';

  @override
  String get calendarComposerTitleRequired =>
      'Voeg een titel toe om de afspraak op te slaan';

  @override
  String get calendarComposerInvalidGuests =>
      'Een van de e-mailadressen van de gasten is ongeldig';

  @override
  String get calendarComposerEndBeforeStart =>
      'De afspraak moet eindigen na het begin';

  @override
  String get calendarComposerSaveFailed =>
      'De afspraak kon niet worden gemaakt. Probeer het opnieuw.';

  @override
  String get calendarComposerGuestsNotified =>
      'Gasten krijgen een uitnodiging per e-mail van Google.';

  @override
  String get calendarDeleteEvent => 'Afspraak verwijderen';

  @override
  String calendarDeleteConfirmTitle(String title) {
    return '“$title” verwijderen?';
  }

  @override
  String get calendarDeleteConfirmBody =>
      'De afspraak wordt verwijderd uit Google Agenda.';

  @override
  String get calendarDeleteConfirmGuests =>
      'De afspraak wordt verwijderd uit Google Agenda en alle gasten krijgen bericht dat hij is geannuleerd.';

  @override
  String get calendarDeleteConfirmInvite =>
      'De afspraak wordt alleen uit je agenda verwijderd. De organisator en de andere gasten houden hem.';

  @override
  String get calendarDeleteConfirmRecurring =>
      'Alleen deze afspraak wordt verwijderd; de rest van de reeks blijft staan.';

  @override
  String get calendarDeleteFailed =>
      'De afspraak kon niet worden verwijderd. Probeer het opnieuw.';

  @override
  String get calendarMoveFailed =>
      'De afspraak kon niet worden verplaatst. Hij staat weer op zijn oorspronkelijke plek.';

  @override
  String get activityCreatedCalendarEvent =>
      'Heeft een agenda-afspraak gemaakt';

  @override
  String get activityMovedCalendarEvent =>
      'Heeft een agenda-afspraak verplaatst';

  @override
  String get activityDeletedCalendarEvent =>
      'Heeft een agenda-afspraak verwijderd';

  @override
  String get calendarAddAccount => 'Agenda-account toevoegen';

  @override
  String get calendarSettingsTitle => 'Google Agenda';

  @override
  String get calendarSettingsDescription =>
      'Koppel een Google-account om gebeurtenissen naar deze werkruimte te synchroniseren. Deze agenda\'s zijn hier van jou.';

  @override
  String get calendarSyncNow => 'Nu synchroniseren';

  @override
  String get calendarNoWorkspace =>
      'Selecteer een werkruimte om de agenda te bekijken';

  @override
  String get notificationMeetingStartsSoon => 'Vergadering begint zo';

  @override
  String get notifyMeetingStartsSoon =>
      'Wanneer een afspraak in de agenda bijna begint';

  @override
  String get notificationCalendarAuthExpiredTitle => 'Agenda losgekoppeld';

  @override
  String notificationCalendarAuthExpiredBody(String email) {
    return 'Verbind $email opnieuw om het synchroniseren te hervatten';
  }

  @override
  String get notificationCalendarAuthExpiredBodyNoEmail =>
      'Verbind je agenda opnieuw om het synchroniseren te hervatten';

  @override
  String get notifyCalendarAuthExpired =>
      'Wanneer een agenda-account opnieuw moet worden verbonden';

  @override
  String get notificationRigStatusChanged => 'Omheining-updates';

  @override
  String get notifyRigStatusChanged =>
      'Wanneer een omheining wordt overgenomen, teruggehaald of faalt';

  @override
  String get notificationRigTakenOver => 'Omheining overgenomen';

  @override
  String get notificationRigTakenOverBody =>
      'Een persoon bestuurt de machine; de agent kan meekijken maar niet handelen.';

  @override
  String get notificationRigReleased => 'Besturing van omheining vrijgegeven';

  @override
  String get notificationRigReleasedBody => 'De agent heeft de machine weer.';

  @override
  String get notificationRigReclaimed => 'Omheining teruggehaald';

  @override
  String get notificationRigReclaimedBodyIdle =>
      'Ze stond stil, dus de machine is gesloten om geheugen vrij te maken.';

  @override
  String get notificationRigReclaimedBodyTtl =>
      'Ze heeft haar tijdslimiet bereikt en is gesloten.';

  @override
  String get notificationRigFailed => 'Omheining mislukt';

  @override
  String get notificationRigFailedBody =>
      'De hypervisor is eronder overleden. Open de machine opnieuw om verder te gaan.';

  @override
  String get calendarAlertLeadTime => 'Voorlooptijd melding';

  @override
  String get calendarAlertLeadTimeSubtitle =>
      'Hoe lang voor een vergadering je een melding krijgt';

  @override
  String calendarConnectedAs(String email) {
    return 'Verbonden als $email';
  }

  @override
  String calendarAttendeesCount(int count) {
    return '$count deelnemers';
  }

  @override
  String get calendarEventLabel => 'Afspraak';

  @override
  String get calendarRecurring => 'Terugkerende afspraak';

  @override
  String get calendarGoogleMeet => 'Google Meet';

  @override
  String get calendarOrganizer => 'Organisator';

  @override
  String get calendarYou => 'Jij';

  @override
  String get calendarShowFewer => 'Minder tonen';

  @override
  String get calendarRsvpAwaiting => 'In afwachting';

  @override
  String calendarParticipantsCount(int count) {
    return '$count deelnemers';
  }

  @override
  String calendarSeeAllParticipants(int count) {
    return 'Alle $count deelnemers tonen';
  }

  @override
  String calendarRsvpCountYes(int count) {
    return '$count ja';
  }

  @override
  String calendarRsvpCountNo(int count) {
    return '$count nee';
  }

  @override
  String calendarRsvpCountMaybe(int count) {
    return '$count misschien';
  }

  @override
  String calendarRsvpCountAwaiting(int count) {
    return '$count in afwachting';
  }

  @override
  String calendarLeadMinutesOption(int count) {
    return '$count minuten';
  }

  @override
  String get openInEditorPrompt => 'In welke editor openen?';

  @override
  String openInIde(String editor) {
    return 'Openen in $editor';
  }

  @override
  String failedToOpenInIde(String editor, String error) {
    return 'Kan $editor niet openen: $error';
  }

  @override
  String get profileSearchHint => 'Pull requests zoeken…';

  @override
  String get stopAgentRun => 'Run stoppen';

  @override
  String get stopAgentRunConfirm =>
      'Deze run stoppen? Werk in uitvoering gaat verloren.';

  @override
  String get inProgress => 'Bezig';

  @override
  String get drafts => 'Concepten';

  @override
  String get sortOldest => 'Oudste';

  @override
  String get sortLargest => 'Grootste';

  @override
  String get prFilterTooltip => 'Filteren';

  @override
  String prFilterActiveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count actieve filters',
      one: '1 actief filter',
    );
    return '$_temp0';
  }

  @override
  String get prFilterAddFilter => 'Filter toevoegen…';

  @override
  String get prFilterFieldHint => 'Filteren…';

  @override
  String get prFilterCategoryStatus => 'Status';

  @override
  String get prFilterCategoryAuthor => 'Auteur';

  @override
  String get prFilterCategoryReviewer => 'Reviewers';

  @override
  String get prFilterCategoryContent => 'Inhoud';

  @override
  String get prFilterCategoryRepoOwner => 'Repository-eigenaar';

  @override
  String get prFilterCategoryRepoName => 'Repositorynaam';

  @override
  String get prFilterCategoryOpenedDate => 'Geopend op';

  @override
  String get prFilterCategoryUpdatedDate => 'Bijgewerkt op';

  @override
  String get prFilterQuickToReview => 'Snel te reviewen';

  @override
  String get prFilterClearAll => 'Filters wissen';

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
      other: '$count opties zonder overeenkomende pull requests',
      one: '1 optie zonder overeenkomende pull requests',
    );
    return '$_temp0';
  }

  @override
  String get prFilterContentHint => 'Titel of tekst bevat…';

  @override
  String get prFilterNoOptions => 'Geen overeenkomende opties';

  @override
  String get prFilterChipIs => 'is';

  @override
  String get prFilterChipIsAnyOf => 'is een van';

  @override
  String get prFilterChipContains => 'bevat';

  @override
  String get prFilterChipSince => 'sinds';

  @override
  String get prFilterAddFilterButton => 'Filter toevoegen';

  @override
  String prFilterClearCategory(String category) {
    return '$category-filter wissen';
  }

  @override
  String get prFilterCurrentUser => 'Huidige gebruiker';

  @override
  String get prStatusDraft => 'Concept';

  @override
  String get prStatusOpen => 'Open';

  @override
  String get prStatusInReview => 'In review';

  @override
  String get prStatusChangesRequested => 'Wijzigingen aangevraagd';

  @override
  String get prStatusApproved => 'Goedgekeurd';

  @override
  String get prStatusMerged => 'Samengevoegd';

  @override
  String get prStatusClosed => 'Gesloten';

  @override
  String get prDateWindowDay => '1 dag geleden';

  @override
  String get prDateWindowThreeDays => '3 dagen geleden';

  @override
  String get prDateWindowWeek => '1 week geleden';

  @override
  String get prDateWindowMonth => '1 maand geleden';

  @override
  String get prDateWindowThreeMonths => '3 maanden geleden';

  @override
  String get prDateWindowSixMonths => '6 maanden geleden';

  @override
  String get prDateWindowYear => '1 jaar geleden';

  @override
  String get prDisplayOptions => 'Weergaveopties';

  @override
  String get prDisplayGrouping => 'Groepering';

  @override
  String get prDisplayOrdering => 'Sortering';

  @override
  String get prDisplayShowDrafts => 'Concepten tonen';

  @override
  String get prDisplayMergedWindow => 'Mergevenster';

  @override
  String get prDisplayMergedWindowDay => 'Afgelopen dag';

  @override
  String get prDisplayMergedWindowWeek => 'Afgelopen week';

  @override
  String get prDisplayMergedWindowMonth => 'Afgelopen maand';

  @override
  String get prDisplayProperties => 'Weergave-eigenschappen';

  @override
  String get prGroupingRepository => 'Repository';

  @override
  String get prGroupingAuthor => 'Auteur';

  @override
  String get prGroupingStatus => 'Status';

  @override
  String get prGroupingNone => 'Geen groepering';

  @override
  String get prPropertyRepository => 'Repository';

  @override
  String get prPropertyId => 'ID';

  @override
  String get prPropertyBranch => 'Branch';

  @override
  String get prPropertyUpdated => 'Bijgewerkt';

  @override
  String get prPropertyAuthor => 'Auteur';

  @override
  String get prPropertyChecks => 'Controles';

  @override
  String get prPropertyDiff => 'Diff';

  @override
  String get prPropertyComments => 'Reacties';

  @override
  String get keybindingOpenFilterMenu => 'Filtermenu openen';

  @override
  String countSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count geselecteerd',
      one: '1 geselecteerd',
    );
    return '$_temp0';
  }

  @override
  String get summary => 'Samenvatting';

  @override
  String get kbMove => 'verplaatsen';

  @override
  String get kbSearch => 'zoeken';

  @override
  String get kbViewed => 'bekeken';

  @override
  String get kbCollapse => 'inklappen';

  @override
  String get appearance => 'Weergave';

  @override
  String get appearanceSettingsDescription => 'Thema, taal en typografie.';

  @override
  String get notificationsSettingsDescription =>
      'Kies welke agent- en werkruimtegebeurtenissen je een melding sturen.';

  @override
  String get advanced => 'Geavanceerd';

  @override
  String get accounts => 'Accounts';

  @override
  String get mcpServers => 'MCP-servers';

  @override
  String get remoteControlAndDevices => 'Afstandsbediening en apparaten';

  @override
  String get remoteControlAndDevicesSettingsDescription =>
      'Koppel telefoons en configureer de afstandsbedieningsserver.';

  @override
  String get voiceAndMeetingsSettingsDescription =>
      'De spraak- en diarisatiemodellen die deze server host.';

  @override
  String get needsSetupLabel => 'Configuratie vereist';

  @override
  String get collapseSidebar => 'Zijbalk samenvouwen';

  @override
  String get expandSidebar => 'Zijbalk uitvouwen';

  @override
  String get filterSpacesHint => 'Ruimtes filteren';

  @override
  String noSpacesMatch(String query) {
    return 'Geen ruimtes komen overeen met \"$query\"';
  }

  @override
  String get privacy => 'Privacy';

  @override
  String get sendDiffContentTitle => 'Diff-inhoud naar AI-adapter sturen';

  @override
  String get diffSharingOnSubtitle =>
      'Ruwe diff-regels worden opgenomen in agentprompts voor een grondigere review.';

  @override
  String get diffSharingOffSubtitle =>
      'Agenten gebruiken alleen gestructureerde metadata (bestandspaden, regelnummers, PR-beschrijving); er verlaat geen ruwe code de app.';

  @override
  String get errorReportingTitle => 'Crashrapporten delen';

  @override
  String get errorReportingOnSubtitle =>
      'Crash-, fout- en prestatiediagnostiek wordt verzonden om bugs te helpen oplossen.';

  @override
  String get errorReportingOffSubtitle =>
      'Diagnostiek is uitgeschakeld. Er worden geen crash- of foutrapporten verzonden.';

  @override
  String get onboardingDiagnosticsTitle => 'Help Control Center verbeteren';

  @override
  String get onboardingDiagnosticsSubtitle =>
      'Verzend crash-, fout- en prestatiediagnostiek zodat we problemen sneller kunnen oplossen. Je kunt dit altijd wijzigen in Instellingen → Privacy.';

  @override
  String get usageAnalyticsTitle => 'Gebruiksstatistieken delen';

  @override
  String get usageAnalyticsOnSubtitle =>
      'Alle clients van deze server versturen gepseudonimiseerde gebruiksgebeurtenissen (schermen, acties, aantallen). Nooit namen, berichtinhoud, bestandspaden of e-mailadressen.';

  @override
  String get usageAnalyticsOffSubtitle =>
      'Gebruiksstatistieken staan uit. Geen enkele client van deze server verstuurt gebruiksgebeurtenissen.';

  @override
  String get usageAnalyticsManagedOnSubtitle =>
      'De clients van deze server versturen gepseudonimiseerde gebruiksgebeurtenissen. Alleen de serverbeheerder kan dit wijzigen.';

  @override
  String get usageAnalyticsManagedOffSubtitle =>
      'Gebruiksstatistieken staan uit op deze server. Alleen de serverbeheerder kan dit wijzigen.';

  @override
  String get onboardingUsageAnalyticsSubtitle =>
      'Verstuur gepseudonimiseerde gebruiksgebeurtenissen vanaf alle clients van deze server, zodat we zien welke functies helpen. Nooit namen, berichtinhoud, bestandspaden of e-mailadressen. Je kunt dit altijd wijzigen in Instellingen → Privacy.';

  @override
  String get blocked => 'Geblokkeerd';

  @override
  String get idle => 'Inactief';

  @override
  String get noRunsYet => 'Nog geen uitvoeringen';

  @override
  String get copyPath => 'Pad kopiëren';

  @override
  String get copyRelativePath => 'Relatief pad kopiëren';

  @override
  String get nameRequired => 'Naam is verplicht';

  @override
  String get import => 'Importeren';

  @override
  String watchVideoOn(String provider) {
    return 'Bekijk video op $provider';
  }

  @override
  String get branchTemplate => 'Sjabloon voor branchnaam';

  @override
  String get branchTemplateDescription =>
      'Patroon voor de branch die wordt aangemaakt wanneer een ticket in een geïsoleerde worktree wordt gestart.';

  @override
  String branchTemplatePreview(String example) {
    return 'Voorbeeld: $example';
  }

  @override
  String get deletePipelineRun => 'Pipelineuitvoering verwijderen';

  @override
  String deletePipelineRunConfirm(String pipeline) {
    return 'Deze uitvoering van \"$pipeline\" verwijderen? Dit kan niet ongedaan worden gemaakt.';
  }

  @override
  String errorDeletingPipelineRun(String error) {
    return 'Fout bij het verwijderen van de pipelineuitvoering: $error';
  }

  @override
  String get deleteTicket => 'Ticket verwijderen';

  @override
  String get ticketStartNeedsSpace => 'Geen ruimte om in te werken';

  @override
  String get ticketStartWithAi => 'Start met AI';

  @override
  String get ticketOpenConversation => 'Gesprek openen';

  @override
  String get ticketStartNoModelTitle => 'Geen standaardmodel';

  @override
  String get ticketStartNoModelBody =>
      'Een ticket met AI starten gebruikt het standaardmodel van de werkruimte, en dat is niet ingesteld. Kies er een in Instellingen en start daarna opnieuw.';

  @override
  String get ticketStartOpenModels => 'Modelinstellingen openen';

  @override
  String deleteTicketConfirm(String title) {
    return '\"$title\" verwijderen? Dit kan niet ongedaan worden gemaakt.';
  }

  @override
  String errorDeletingTicket(String error) {
    return 'Fout bij het verwijderen van het ticket: $error';
  }

  @override
  String deleteWorkspaceConfirm(String name) {
    return '\"$name\" verwijderen? Gekoppelde repository\'s op schijf blijven onaangeroerd.';
  }

  @override
  String errorDeletingWorkspace(String error) {
    return 'Fout bij het verwijderen van de werkruimte: $error';
  }

  @override
  String get indexCode => 'Code indexeren';

  @override
  String get indexNoGrammars => 'Codegrammatica\'s niet geïnstalleerd';

  @override
  String get indexFailed => 'Indexeren mislukt';

  @override
  String indexedSymbolsCount(int count) {
    return '$count symbolen geïndexeerd';
  }

  @override
  String get nodeConfigReducer => 'Reducer';

  @override
  String get nodeConfigReducerHelp =>
      'Hoe samen te voegen wanneer deze uitvoersleutel al een waarde heeft';

  @override
  String get nodeConfigTimeoutMs => 'Time-out (ms)';

  @override
  String get nodeConfigRetryAttempts => 'Nieuwe pogingen';

  @override
  String get nodeConfigContinueOnFail => 'Doorgaan als deze stap mislukt';

  @override
  String get nodeConfigOutputSchema => 'Uitvoerschema (JSON)';

  @override
  String get nodeConfigOutputSchemaHelp =>
      'JSON-schema waaraan de stapuitvoer moet voldoen';

  @override
  String get nodeConfigBackupRetentionDays =>
      'Back-ups ouder dan (dagen) verwijderen';

  @override
  String get nodeConfigBackupRetentionDaysHelp =>
      'Alleen back-ups van deze werkruimte worden verwijderd. Voer een positief aantal dagen in.';

  @override
  String get diffLineDisplay => 'Lange regels in diffs';

  @override
  String get diffLineDisplayDescription =>
      'Lange regels afbreken of horizontaal scrollen';

  @override
  String get diffLineWrap => 'Afbreken';

  @override
  String get diffLineScroll => 'Horizontaal scrollen';

  @override
  String get actions => 'Acties';

  @override
  String get activate => 'Activeren';

  @override
  String get activity => 'Activiteit';

  @override
  String get activitySearchHint => 'Activiteit zoeken';

  @override
  String get activityNoMatches => 'Geen activiteit komt overeen met je filters';

  @override
  String activityPageRange(int start, int end, int total) {
    return '$start–$end van $total';
  }

  @override
  String get activityPreviousPage => 'Vorige pagina';

  @override
  String get activityNextPage => 'Volgende pagina';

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
  String get activitySavedWorkspaceLogo => 'Workspace-logo opgeslagen';

  @override
  String activityVerbCreated(String target) {
    return '$target aangemaakt';
  }

  @override
  String activityVerbUpdated(String target) {
    return '$target bijgewerkt';
  }

  @override
  String activityVerbDeleted(String target) {
    return '$target verwijderd';
  }

  @override
  String activityVerbAdded(String target) {
    return '$target toegevoegd';
  }

  @override
  String activityVerbRemoved(String target) {
    return '$target weggehaald';
  }

  @override
  String activityVerbInvited(String target) {
    return '$target uitgenodigd';
  }

  @override
  String activityVerbChanged(String target) {
    return '$target gewijzigd';
  }

  @override
  String activityVerbStarted(String target) {
    return '$target gestart';
  }

  @override
  String activityVerbStopped(String target) {
    return '$target gestopt';
  }

  @override
  String activityVerbWrote(String target) {
    return '$target geschreven';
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
  String get activityTargetMember => 'lid';

  @override
  String get activityTargetInvite => 'uitnodiging';

  @override
  String get activityTargetSpace => 'ruimte';

  @override
  String get activityTargetMessage => 'bericht';

  @override
  String get activityTargetCache => 'cache';

  @override
  String get activityTargetFile => 'bestand';

  @override
  String get activityTargetPipeline => 'pipeline';

  @override
  String get activityTargetProvider => 'provider';

  @override
  String get activityTargetModel => 'model';

  @override
  String get activityTargetSkill => 'skill';

  @override
  String get activityTargetTodo => 'taak';

  @override
  String get activityTargetMeeting => 'vergadering';

  @override
  String get activityTargetProject => 'project';

  @override
  String get activityTargetTeam => 'team';

  @override
  String get activityTargetDevice => 'apparaat';

  @override
  String get activityTargetPreference => 'voorkeur';

  @override
  String get activityTargetBudget => 'budget';

  @override
  String activityVerbApproved(String target) {
    return '$target goedgekeurd';
  }

  @override
  String activityVerbArchived(String target) {
    return '$target gearchiveerd';
  }

  @override
  String activityVerbAssigned(String target) {
    return '$target toegewezen';
  }

  @override
  String activityVerbBackedUp(String target) {
    return 'back-up van $target gemaakt';
  }

  @override
  String activityVerbCancelled(String target) {
    return '$target geannuleerd';
  }

  @override
  String activityVerbCleared(String target) {
    return '$target gewist';
  }

  @override
  String activityVerbClosed(String target) {
    return '$target gesloten';
  }

  @override
  String activityVerbCommitted(String target) {
    return '$target gecommit';
  }

  @override
  String activityVerbCompacted(String target) {
    return '$target gecompact';
  }

  @override
  String activityVerbCompleted(String target) {
    return '$target voltooid';
  }

  @override
  String activityVerbConnected(String target) {
    return '$target verbonden';
  }

  @override
  String activityVerbContinued(String target) {
    return '$target voortgezet';
  }

  @override
  String activityVerbDisconnected(String target) {
    return '$target losgekoppeld';
  }

  @override
  String activityVerbDispatched(String target) {
    return '$target doorgestuurd';
  }

  @override
  String activityVerbDrained(String target) {
    return '$target leeggemaakt';
  }

  @override
  String activityVerbEnrolled(String target) {
    return '$target ingeschreven';
  }

  @override
  String activityVerbEstimated(String target) {
    return '$target geschat';
  }

  @override
  String activityVerbImported(String target) {
    return '$target geïmporteerd';
  }

  @override
  String activityVerbInstalled(String target) {
    return '$target geïnstalleerd';
  }

  @override
  String activityVerbKilled(String target) {
    return '$target beëindigd';
  }

  @override
  String activityVerbMarked(String target) {
    return '$target gemarkeerd';
  }

  @override
  String activityVerbMerged(String target) {
    return '$target gemerged';
  }

  @override
  String activityVerbOpened(String target) {
    return '$target geopend';
  }

  @override
  String activityVerbPaused(String target) {
    return '$target gepauzeerd';
  }

  @override
  String activityVerbPolled(String target) {
    return '$target gepolld';
  }

  @override
  String activityVerbPrepared(String target) {
    return '$target voorbereid';
  }

  @override
  String activityVerbProcessed(String target) {
    return '$target verwerkt';
  }

  @override
  String activityVerbPublished(String target) {
    return '$target gepubliceerd';
  }

  @override
  String activityVerbRefined(String target) {
    return '$target verfijnd';
  }

  @override
  String activityVerbRefreshed(String target) {
    return '$target vernieuwd';
  }

  @override
  String activityVerbRegistered(String target) {
    return '$target geregistreerd';
  }

  @override
  String activityVerbRenamed(String target) {
    return '$target hernoemd';
  }

  @override
  String activityVerbReordered(String target) {
    return '$target herschikt';
  }

  @override
  String activityVerbResponded(String target) {
    return 'op $target gereageerd';
  }

  @override
  String activityVerbRestored(String target) {
    return '$target hersteld';
  }

  @override
  String activityVerbResumed(String target) {
    return '$target hervat';
  }

  @override
  String activityVerbRetried(String target) {
    return '$target opnieuw geprobeerd';
  }

  @override
  String activityVerbReverted(String target) {
    return '$target teruggedraaid';
  }

  @override
  String activityVerbReviewed(String target) {
    return '$target beoordeeld';
  }

  @override
  String activityVerbRan(String target) {
    return '$target uitgevoerd';
  }

  @override
  String activityVerbSelected(String target) {
    return '$target geselecteerd';
  }

  @override
  String activityVerbSent(String target) {
    return '$target verzonden';
  }

  @override
  String activityVerbStaged(String target) {
    return '$target gestaged';
  }

  @override
  String activityVerbSteered(String target) {
    return '$target gestuurd';
  }

  @override
  String activityVerbSubmitted(String target) {
    return '$target ingediend';
  }

  @override
  String activityVerbSynced(String target) {
    return '$target gesynchroniseerd';
  }

  @override
  String activityVerbToggled(String target) {
    return '$target omgeschakeld';
  }

  @override
  String activityVerbUninstalled(String target) {
    return '$target gedeïnstalleerd';
  }

  @override
  String activityVerbUnstaged(String target) {
    return '$target uit staging gehaald';
  }

  @override
  String get activityTargetActionPolicy => 'actiebeleid';

  @override
  String get activityTargetGoalRun => 'goal-run';

  @override
  String get activityTargetRunLog => 'run-log';

  @override
  String get activityTargetWorkingMemory => 'werkgeheugen';

  @override
  String get activityTargetRoutingPolicy => 'routeringsbeleid';

  @override
  String get activityTargetAutonomy => 'autonomie';

  @override
  String get activityTargetCalendar => 'agenda';

  @override
  String get activityTargetChecker => 'checker';

  @override
  String get activityTargetEditor => 'editor';

  @override
  String get activityTargetConfirmation => 'bevestiging';

  @override
  String get activityTargetTunnel => 'tunnel';

  @override
  String get activityTargetConversation => 'gesprek';

  @override
  String get activityTargetCredentials => 'inloggegevens';

  @override
  String get activityTargetDictation => 'dictee';

  @override
  String get activityTargetAgentRun => 'agent-run';

  @override
  String get activityTargetEvalSuite => 'eval-suite';

  @override
  String get activityTargetWorker => 'worker';

  @override
  String get activityTargetWorktree => 'worktree';

  @override
  String get activityTargetMcpServer => 'MCP-server';

  @override
  String get activityTargetMemoryAccessGrant => 'geheugentoegangsverlening';

  @override
  String get activityTargetMemoryDomain => 'geheugendomein';

  @override
  String get activityTargetMemoryFact => 'geheugenfeit';

  @override
  String get activityTargetMemoryPolicy => 'geheugenbeleid';

  @override
  String get activityTargetFeed => 'feed';

  @override
  String get activityTargetNote => 'notitie';

  @override
  String get activityTargetPipelineRun => 'pipeline-run';

  @override
  String get activityTargetPipelineTrigger => 'pipeline-trigger';

  @override
  String get activityTargetPlan => 'plan';

  @override
  String get activityTargetPullRequest => 'pull request';

  @override
  String get activityTargetReview => 'review';

  @override
  String get activityTargetProcess => 'proces';

  @override
  String get activityTargetProviderPolicy => 'providerbeleid';

  @override
  String get activityTargetReaction => 'reactie';

  @override
  String get activityTargetReviewSpace => 'reviewruimte';

  @override
  String get activityTargetReviewStudio => 'reviewstudio';

  @override
  String get activityTargetServerData => 'servergegevens';

  @override
  String get activityTargetSoundscape => 'geluidslandschap';

  @override
  String get activityTargetSession => 'sessie';

  @override
  String get activityTargetTerminal => 'terminal';

  @override
  String get activityTargetTicketLink => 'ticketkoppeling';

  @override
  String get activityTargetTicketSync => 'ticketsynchronisatie';

  @override
  String get activityTargetProfile => 'profiel';

  @override
  String get activityTargetVoiceProfile => 'stemprofiel';

  @override
  String get activityTargetWeather => 'weersverwachting';

  @override
  String get activityTargetWorkProduct => 'werkproduct';

  @override
  String get activityChangedMemberRole => 'Rol van een lid gewijzigd';

  @override
  String get activityChangedMemberRepoAccess =>
      'Repositorytoegang van een lid gewijzigd';

  @override
  String get activityRefreshedWeather => 'Weersverwachting vernieuwd';

  @override
  String get activitySetWeatherLocation => 'Weerlocatie ingesteld';

  @override
  String get activityClearedWeatherLocation => 'Weerlocatie gewist';

  @override
  String get activityMarkedAllArticlesRead =>
      'Alle artikelen als gelezen gemarkeerd';

  @override
  String get activityMarkedArticleRead => 'Artikel als gelezen gemarkeerd';

  @override
  String get activityUpdatedSavedArticle => 'Opgeslagen artikel bijgewerkt';

  @override
  String get activityTookOverSession => 'Sessie overgenomen';

  @override
  String get activityHandedBackSession => 'Sessie teruggegeven';

  @override
  String get activityCommittedAndPushed => 'Gecommit en gepusht';

  @override
  String get activityBackedUpServer => 'Back-up van servergegevens gemaakt';

  @override
  String get activityRespondedToInvitation =>
      'Op de uitnodiging voor het evenement gereageerd';

  @override
  String get activityDisconnectedCalendar => 'Agenda losgekoppeld';

  @override
  String get activityMarkedFileViewed => 'Bestand als bekeken gemarkeerd';

  @override
  String get activityRespondedToApproval =>
      'Op een goedkeuringsverzoek gereageerd';

  @override
  String get activityChangedTunnel => 'Tunnelinstelling gewijzigd';

  @override
  String get activitySentMessageToAgent => 'Bericht naar de agent gestuurd';

  @override
  String get activityOpenedReviewSpace => 'Reviewruimte geopend';

  @override
  String get activityOpenedStandingConversation => 'Opende het vaste gesprek';

  @override
  String get activityStartedRecording => 'Opname gestart';

  @override
  String get activityStoppedRecording => 'Opname gestopt';

  @override
  String get activityToggledMcpServer => 'MCP-server omgeschakeld';

  @override
  String get activitySavedApiKey => 'API-sleutel opgeslagen';

  @override
  String get activityRemovedProviderCredential =>
      'Provider-inloggegevens weggehaald';

  @override
  String get activityUpdatedLinkedRepos => 'Gekoppelde repositories bijgewerkt';

  @override
  String get activityUnlinkedRepo => 'Repository losgekoppeld';

  @override
  String get activityUpdatedActionItem => 'Actiepunt bijgewerkt';

  @override
  String get activityAdoptedFirstModelPick =>
      'Een model gekozen dat de standaard van de werkruimte werd';

  @override
  String adRulesCount(int count) {
    return '$count advertentieregels';
  }

  @override
  String get adapter => 'Adapter';

  @override
  String get adapters => 'Adapters';

  @override
  String get adaptersAutoDetected =>
      'Automatisch gedetecteerde agent-runners beschikbaar op deze machine. Installeer ontbrekende CLI-tools om extra runners in te schakelen.';

  @override
  String get add => 'Toevoegen';

  @override
  String get addAComment => 'Een reactie toevoegen';

  @override
  String get addAReaction => 'Een reactie toevoegen';

  @override
  String get addASuggestion => 'Een suggestie toevoegen';

  @override
  String get addEmoji => 'Emoji toevoegen';

  @override
  String get addFeed => 'Feed toevoegen';

  @override
  String get addressBarHint => 'Voer een URL in';

  @override
  String get addFromFile => 'Uit bestand toevoegen';

  @override
  String get addGif => 'GIF toevoegen';

  @override
  String get addLocalCheckoutDescription =>
      'Voeg een lokale checkout toe om er vanuit deze werkruimte op te richten.';

  @override
  String get addRepository => 'Repository toevoegen';

  @override
  String addSelectedRepositories(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count repositories toevoegen',
      one: 'Repository toevoegen',
    );
    return '$_temp0';
  }

  @override
  String get addRepoBrowseIntro =>
      'Blader door de mappen op de machine die de server draait en selecteer de git-checkouts om te registreren.';

  @override
  String get selectThisFolder => 'Deze map selecteren';

  @override
  String get deselectThisFolder => 'Deze map deselecteren';

  @override
  String get goUp => 'Omhoog';

  @override
  String get noSubfoldersHere => 'Geen submappen hier';

  @override
  String get notAGitRepository => 'Deze map is geen git-repository.';

  @override
  String get addToken => 'Token toevoegen';

  @override
  String get addWorkspace => 'Werkruimte toevoegen';

  @override
  String get addWorkspaceEllipsis => 'Werkruimte toevoegen…';

  @override
  String get added => 'Toegevoegd';

  @override
  String get addingEllipsis => 'Toevoegen…';

  @override
  String get agent => 'Agent';

  @override
  String conversationCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count gesprekken',
      one: '1 gesprek',
    );
    return '$_temp0';
  }

  @override
  String conversationChildrenRunning(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bezig',
      one: '1 bezig',
    );
    return '$_temp0';
  }

  @override
  String get conversationShowChildren => 'Subgesprekken tonen';

  @override
  String get conversationHideChildren => 'Subgesprekken verbergen';

  @override
  String conversationTreeMenu(String title) {
    return 'Opties voor $title';
  }

  @override
  String childConversationOpenParent(String parent) {
    return '$parent openen';
  }

  @override
  String get childConversationParent => 'Bovenliggend gesprek';

  @override
  String get childConversationClose => 'Sluiten';

  @override
  String get childConversationTask => 'Taak';

  @override
  String get agentName => 'Agentnaam';

  @override
  String get agents => 'Agenten';

  @override
  String get usersMentionSection => 'Personen';

  @override
  String get ticketsMentionSection => 'Tickets';

  @override
  String get pullRequestsMentionSection => 'Pull requests';

  @override
  String get meetingsMentionSection => 'Vergaderingen';

  @override
  String get entityRefTicketFallback => 'Ticket';

  @override
  String get entityRefPrFallback => 'Pull request';

  @override
  String get entityRefMeetingFallback => 'Vergadering';

  @override
  String get aiReview => 'AI-review';

  @override
  String get all => 'Alles';

  @override
  String get allCommits => 'Alle commits';

  @override
  String get allSources => 'Alle bronnen';

  @override
  String get allow => 'Toestaan';

  @override
  String get apiKeys => 'API-sleutels';

  @override
  String get appFont => 'App-lettertype';

  @override
  String get appLogLevelDebugDescription =>
      'Voegt gedetailleerde traces toe - voor ontwikkeling.';

  @override
  String get appLogLevelDebugLabel => 'Debug';

  @override
  String get appLogLevelErrorDescription =>
      'Alleen fouten en onverwachte uitzonderingen.';

  @override
  String get appLogLevelErrorLabel => 'Fout';

  @override
  String get appLogLevelInfoDescription =>
      'Voegt levenscyclus- en statusberichten toe.';

  @override
  String get appLogLevelInfoLabel => 'Info';

  @override
  String get appLogLevelNoneDescription => 'Geen console-uitvoer.';

  @override
  String get appLogLevelNoneLabel => 'Geen';

  @override
  String get appLogLevelVerboseDescription =>
      'Alles. Extreem verbose - alleen voor debugging gebruiken.';

  @override
  String get appLogLevelVerboseLabel => 'Verbose';

  @override
  String get appLogLevelWarningDescription =>
      'Voegt waarschuwingen en herstelbare problemen toe.';

  @override
  String get appLogLevelWarningLabel => 'Waarschuwing';

  @override
  String get appearanceLanguage => 'Weergave en taal';

  @override
  String get apply => 'Toepassen';

  @override
  String get approve => 'Goedkeuren';

  @override
  String get quickApprovePullRequest => 'Deze pull request goedkeuren';

  @override
  String get githubBotAccount => 'Bot';

  @override
  String get agentApprovalRequired => 'Goedkeuring vereist';

  @override
  String agentApprovalsMoreWaiting(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Nog $count in de wachtrij',
      one: 'Nog 1 in de wachtrij',
    );
    return '$_temp0';
  }

  @override
  String get approved => 'Goedgekeurd';

  @override
  String get articleNoun => 'Artikel';

  @override
  String get articlesSubscribed => 'Artikelen uit je geabonneerde feeds.';

  @override
  String get askAi => 'Ask AI';

  @override
  String get askAiReviewDescription => 'Vraag de AI om deze PR te reviewen';

  @override
  String get assignees => 'Toegewezenen';

  @override
  String get attachImage => 'Afbeelding bijvoegen';

  @override
  String get audioInput => 'Audio-invoer';

  @override
  String get audioOutput => 'Audio-uitvoer';

  @override
  String get authenticationToken => 'Authenticatietoken';

  @override
  String get autoRecommended => 'Automatisch (aanbevolen)';

  @override
  String get available => 'Beschikbaar';

  @override
  String get back => 'Terug';

  @override
  String get backLabel => 'Terug';

  @override
  String get backend => 'Backend';

  @override
  String get blockAdsTrackers =>
      'Advertenties, trackers en cookiebanners blokkeren';

  @override
  String get blocking => 'Blokkerend';

  @override
  String get bookmarkLabel => 'Bladwijzer';

  @override
  String get briefDescription => 'Korte beschrijving';

  @override
  String get bugLabel => 'Bug';

  @override
  String get bundledDefaultsNeverUpdated =>
      'Vooraf geïnstalleerd - nooit bijgewerkt';

  @override
  String get cancel => 'Annuleren';

  @override
  String get cancelEdit => 'Bewerking annuleren';

  @override
  String get categoryNavigation => 'Navigatie';

  @override
  String get change => 'Wijzigen';

  @override
  String get changesRequested => 'Wijzigingen aangevraagd';

  @override
  String get spacesMentionSection => 'Ruimtes';

  @override
  String get checkForUpdates => 'Controleren op updates';

  @override
  String get checking => 'Controleren';

  @override
  String get checkingEllipsis => 'Controleren…';

  @override
  String get chooseAppFont => 'App-lettertype kiezen';

  @override
  String get chooseCodeFont => 'Codelettertype kiezen';

  @override
  String get clear => 'Wissen';

  @override
  String get clickToRetry => 'Klik om opnieuw te proberen';

  @override
  String get close => 'Sluiten';

  @override
  String get closeEsc => 'Sluiten (Esc)';

  @override
  String get closeReader => 'Lezer sluiten';

  @override
  String get closed => 'Gesloten';

  @override
  String get codeFont => 'Codelettertype';

  @override
  String get codeFontLigatures => 'Ligaturen van het codelettertype';

  @override
  String get codeFontLigaturesDescription =>
      'Programmeerligaturen (=>, !=, ->) als gecombineerde glyphs tonen in code en diffs';

  @override
  String get markdownTabSize => 'Tabgrootte';

  @override
  String get markdownTabSizeDescription =>
      'Aantal spaties dat de Tab-toets inspringt bij het schrijven van Markdown';

  @override
  String get collapse => 'Samenvouwen';

  @override
  String get commandPalette => 'Commandopalet';

  @override
  String get commandPaletteOrgMembers => 'Organization members';

  @override
  String get commandPaletteBrowseTeam => 'Browse team';

  @override
  String get commandPaletteBrowseTeamDesc => 'View all organization members';

  @override
  String get compactDone =>
      'Gesprek gecomprimeerd. De eerdere geschiedenis is samengevat.';

  @override
  String get compactNothing =>
      'Nog niets te comprimeren. Het gesprek is nog kort.';

  @override
  String get compactBusy =>
      'Een agent is nog bezig. Comprimeer zodra de beurt klaar is.';

  @override
  String get compactUnavailable =>
      'Comprimeren is niet beschikbaar op deze server.';

  @override
  String get commandsMentionSection => 'Commando\'s';

  @override
  String get comment => 'Reactie';

  @override
  String get commentOnThisFile => 'Reageren op dit bestand';

  @override
  String get commented => 'Gereageerd';

  @override
  String get commits => 'Commits';

  @override
  String commitsShowingLatest(int loaded, int total) {
    return 'Toont de laatste $loaded van $total commits';
  }

  @override
  String get prCloneProgressCloningTitle => 'Repository klonen';

  @override
  String prCloneProgressCloningSubtitle(int fileCount) {
    return 'Deze PR wijzigt $fileCount bestanden, wat het API-limiet van GitHub overschrijdt. Repository wordt lokaal gekloond…';
  }

  @override
  String get prCloneProgressCloningSubtitleNoCount =>
      'Deze PR overschrijdt het bestandslimiet van de GitHub-API. Repository wordt lokaal gekloond…';

  @override
  String get prCloneProgressFetchingTitle => 'Refs ophalen';

  @override
  String get prCloneProgressFetchingSubtitle =>
      'Basistak en PR-ref worden opgehaald…';

  @override
  String get prCloneProgressComputingTitle => 'Diff berekenen';

  @override
  String get prCloneProgressComputingSubtitle =>
      'Git diff wordt lokaal uitgevoerd…';

  @override
  String get prCloneProgressErrorTitle => 'Laden van diff mislukt';

  @override
  String get prCloneProgressErrorSubtitle =>
      'Er is een fout opgetreden bij het klonen of berekenen van de diff.';

  @override
  String prCloneProgressElapsed(String elapsed) {
    return 'Nog bezig… $elapsed verstreken';
  }

  @override
  String confidenceLabel(int percent) {
    return 'Betrouwbaarheid: $percent%';
  }

  @override
  String get configuredLabel => 'Geconfigureerd.';

  @override
  String get confirmedBy => 'Bevestigd door';

  @override
  String get consensus => 'Consensus';

  @override
  String get contentHint => 'Wat moet worden onthouden';

  @override
  String get contentLabel => 'Inhoud';

  @override
  String get contentMarkdown => 'Inhoud (Markdown)';

  @override
  String get continueLabel => 'Doorgaan';

  @override
  String get conversationMode => 'Modus';

  @override
  String cookieRulesCount(int count) {
    return '$count cookieregels';
  }

  @override
  String typeToConfirmPrompt(String value) {
    return 'Typ $value om te bevestigen.';
  }

  @override
  String get copied => 'Gekopieerd!';

  @override
  String get copy => 'Kopiëren';

  @override
  String get copyAddress => 'Adres kopiëren';

  @override
  String get copyBaseBranchTooltip => 'Naam van doelbranch kopiëren';

  @override
  String get copyHeadBranchTooltip => 'Naam van bronbranch kopiëren';

  @override
  String couldNotListDevices(String error) {
    return 'Kan apparaten niet weergeven: $error';
  }

  @override
  String get create => 'Aanmaken';

  @override
  String get createOrSelectWorkspace =>
      'Maak of selecteer een werkruimte voordat je repository\'s toevoegt.';

  @override
  String get createPullRequest => 'Pull request aanmaken';

  @override
  String get createdByMe => 'Door mij aangemaakt';

  @override
  String get currentParticipants => 'Huidige deelnemers';

  @override
  String daysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dagen geleden',
      one: '1 dag geleden',
    );
    return '$_temp0';
  }

  @override
  String get deactivate => 'Deactiveren';

  @override
  String get delete => 'Verwijderen';

  @override
  String get deleteSpace => 'Ruimte verwijderen';

  @override
  String deleteConfirmName(String name) {
    return '\\\"$name\\\" verwijderen?';
  }

  @override
  String get deleteFact => 'Feit verwijderen';

  @override
  String get deleteFeedBody =>
      'Dit verwijdert de feed en alle gecachte artikelen. Opgeslagen artikelen uit deze feed worden ook verwijderd.';

  @override
  String deleteFeedConfirm(String name) {
    return '\\\"$name\\\" verwijderen?';
  }

  @override
  String get deletePolicy => 'Beleidsregel verwijderen';

  @override
  String get deletePolicyConfirm =>
      'Deze beleidsregel verwijderen? Dit kan niet ongedaan worden gemaakt.';

  @override
  String deleteTopicConfirm(String topic) {
    return '\"$topic\" verwijderen? Dit kan niet ongedaan worden gemaakt.';
  }

  @override
  String get deleteWorkspace => 'Werkruimte verwijderen';

  @override
  String get deny => 'Weigeren';

  @override
  String get detailsLabel => 'Details';

  @override
  String get descriptionLabel => 'Beschrijving';

  @override
  String detectedBackend(String label) {
    return 'Gedetecteerd: $label';
  }

  @override
  String get detectedRunners => 'Gedetecteerde runners';

  @override
  String get detectingInputDevices => 'Invoerapparaten detecteren…';

  @override
  String detectionFailed(String error) {
    return 'Detectie mislukt: $error';
  }

  @override
  String get disabled => 'Uitgeschakeld';

  @override
  String get discover => 'Ontdekken';

  @override
  String get dismissed => 'Gesloten';

  @override
  String get domainHint => 'bijv. api-performance';

  @override
  String get domainLabel => 'Domein';

  @override
  String get download => 'Downloaden';

  @override
  String get downloadingLabel => 'Downloaden';

  @override
  String downloadingModel(int pct) {
    return 'Model downloaden… $pct%';
  }

  @override
  String get draft => 'Concept';

  @override
  String get draftLabel => 'Concept';

  @override
  String get edit => 'Bewerken';

  @override
  String get edited => 'bewerkt';

  @override
  String get editMessage => 'Bericht bewerken';

  @override
  String get revertToThere => 'Terug naar daar';

  @override
  String get sendAsNewMessage => 'Verstuur als nieuw bericht';

  @override
  String get editMessageChoiceBody =>
      'Terugzetten verbergt de berichten erna en draait de bestanden van de agent terug. Je kunt dat ongedaan maken. Als nieuw bericht versturen laat het gesprek zoals het is.';

  @override
  String get deleteMessage => 'Bericht verwijderen';

  @override
  String get deleteMessageConfirm =>
      'Dit bericht verwijderen? Dit kan niet ongedaan worden gemaakt.';

  @override
  String get messageDeleted => 'Bericht verwijderd';

  @override
  String get searchInConversation => 'Zoeken in gesprek';

  @override
  String get searchMessagesHint => 'Berichten zoeken…';

  @override
  String get noMessagesFound => 'Geen berichten gevonden';

  @override
  String get editFact => 'Feit bewerken';

  @override
  String get editPolicy => 'Beleidsregel bewerken';

  @override
  String get editSuggestedCodeHint => 'Voorgestelde code bewerken…';

  @override
  String get editSuggestion => 'Suggestie bewerken';

  @override
  String get egArchitect => 'bijv. architect';

  @override
  String get egControlCenter => 'bijv. control-center';

  @override
  String get egPlatform => 'bijv. Platform';

  @override
  String get egSamuelAlev => 'bijv. SamuelAlev';

  @override
  String get egTheVerge => 'bijv. The Verge';

  @override
  String embeddingInstallFailed(String error) {
    return 'Installatie mislukt: $error';
  }

  @override
  String get embeddingInstalled =>
      'Lokaal embedding-model geïnstalleerd. Hybride zoeken is ingeschakeld.';

  @override
  String get embeddingModel => 'Embedding-model (ONNX)';

  @override
  String get embeddingNotInstalled =>
      'Niet geïnstalleerd. Zoeken valt terug op alleen trefwoorden tot dit is ingeschakeld.';

  @override
  String get embeddingRedownloadBody =>
      'De bestaande modelbestanden worden verwijderd en opnieuw gedownload. Semantisch zoeken is niet beschikbaar tot de download is voltooid.';

  @override
  String get embeddingRemoveBody =>
      'Semantisch zoeken wordt uitgeschakeld tot je het opnieuw installeert. Je kunt het op elk moment opnieuw installeren.';

  @override
  String get speakerDiarization => 'Sprekerdiarisatie';

  @override
  String get diarizationModel => 'Diarisatiemodel';

  @override
  String get diarizationInstalled =>
      'Geïnstalleerd — benoemt afzonderlijke sprekers in vergadertranscripties';

  @override
  String get diarizationNotInstalled =>
      'Niet geïnstalleerd — sprekers in vergaderingen worden niet gescheiden';

  @override
  String diarizationInstallFailed(String error) {
    return 'Installatie mislukt: $error';
  }

  @override
  String get redownloadDiarizationModel => 'Diarisatiemodel opnieuw downloaden';

  @override
  String get diarizationRedownloadBody =>
      'Hiermee worden de huidige diarisatiemodellen verwijderd en opnieuw gedownload.';

  @override
  String get removeDiarizationModel => 'Diarisatiemodel verwijderen';

  @override
  String get diarizationRemoveBody =>
      'Hiermee worden de diarisatiemodellen op het apparaat verwijderd. Reeds geproduceerde vergadertranscripties blijven onaangetast.';

  @override
  String get enableNotifications => 'Meldingen inschakelen';

  @override
  String get enableSandboxing => 'Sandboxing inschakelen';

  @override
  String get enabled => 'Ingeschakeld';

  @override
  String errorWithDetail(String error) {
    return 'Fout: $error';
  }

  @override
  String get expand => 'Uitvouwen';

  @override
  String extractingModel(int pct) {
    return 'Model uitpakken… $pct%';
  }

  @override
  String get fact => 'Feit';

  @override
  String factCount(int count) {
    return '$count feit';
  }

  @override
  String factCountPlural(int count) {
    return '$count feiten';
  }

  @override
  String get facts => 'Feiten';

  @override
  String factsPoliciesCount(int factCount, int policyCount) {
    return '$factCount feiten · $policyCount beleidsregels';
  }

  @override
  String get failed => 'Mislukt';

  @override
  String get failedToLoad => 'Laden mislukt';

  @override
  String failedToLoadFeeds(String error) {
    return 'Feeds laden mislukt: $error';
  }

  @override
  String get failedToLoadGifs => 'GIFs laden mislukt';

  @override
  String failedToLoadLogs(String error) {
    return 'Logboeken laden mislukt: $error';
  }

  @override
  String get failedToLoadRepos => 'Repository\'s laden mislukt';

  @override
  String get failedToLoadWorkspaces => 'Werkruimtes laden mislukt';

  @override
  String failedToStartAiReview(String error) {
    return 'AI-review starten mislukt: $error';
  }

  @override
  String get failedToStartMicTest => 'Microfoontest starten mislukt.';

  @override
  String failedToSubmitReview(String error) {
    return 'Review indienen mislukt: $error';
  }

  @override
  String failedToUpload(String name, String error) {
    return '$name uploaden mislukt: $error';
  }

  @override
  String failedWithError(String error) {
    return 'Mislukt: $error';
  }

  @override
  String get failure => 'Mislukt';

  @override
  String get feedAlreadyExists => 'Er bestaat al een feed met deze URL.';

  @override
  String get feedUrlExample => 'bijv. https://example.com/feed.xml';

  @override
  String get feedUrlLabel => 'Feed-URL';

  @override
  String feedsCount(int count) {
    return 'Feeds ($count)';
  }

  @override
  String get filesChanged => 'Bestanden gewijzigd';

  @override
  String filesCount(int count) {
    return '$count bestand(en)';
  }

  @override
  String get filesMentionSection => 'Bestanden';

  @override
  String get filterFilesHint => 'Bestanden filteren…';

  @override
  String get filterLists => 'Filterlijsten';

  @override
  String get filterSkillsPlaceholder => 'Vaardigheden filteren…';

  @override
  String get finish => 'Afronden';

  @override
  String get fix => 'Repareren';

  @override
  String get forward => 'Doorsturen';

  @override
  String get general => 'Algemeen';

  @override
  String get githubLink => 'GitHub-link';

  @override
  String get claudeStatusFetchFailed => 'Kon status.claude.com niet bereiken';

  @override
  String get claudeStatusOpenInBrowser => 'status.claude.com openen';

  @override
  String get githubStatusFetchFailed => 'Kon githubstatus.com niet bereiken';

  @override
  String get githubDegradedTitle => 'GitHub meldt problemen';

  @override
  String githubDegradedStatusLine(String status) {
    return 'GitHub-status: $status.';
  }

  @override
  String githubDegradedBody(String status) {
    return 'GitHub-status: $status. Pull request-gegevens kunnen verouderd of onvolledig zijn tot het herstelt.';
  }

  @override
  String get githubStatusOpenInBrowser => 'Openen in browser';

  @override
  String get githubStatusRefresh => 'Vernieuwen';

  @override
  String githubStatusUpdated(String time) {
    return 'Bijgewerkt $time';
  }

  @override
  String get kimiStatusFetchFailed => 'Kon status.moonshot.cn niet bereiken';

  @override
  String get kimiStatusOpenInBrowser => 'status.moonshot.cn openen';

  @override
  String get openaiStatusFetchFailed => 'Kon status.openai.com niet bereiken';

  @override
  String get openaiStatusOpenInBrowser => 'status.openai.com openen';

  @override
  String get serviceStatusMaintenance => 'Onderhoud';

  @override
  String get serviceStatusMajorIssues => 'Grote problemen';

  @override
  String get serviceStatusMinorIssues => 'Kleine problemen';

  @override
  String get serviceStatusOperational => 'Operationeel';

  @override
  String get serviceStatusOutage => 'Storing';

  @override
  String serviceStatusOverflowCount(int count) {
    return '$count+';
  }

  @override
  String get serviceStatusTitle => 'Servicestatus';

  @override
  String get serviceStatusUnknown => 'Onbekend';

  @override
  String lastChecked(String time) {
    return 'Gecontroleerd $time';
  }

  @override
  String get lastCheckedRecently => 'Recent gecontroleerd';

  @override
  String get giveYourWorkAHome => 'Geef je werk een thuis.';

  @override
  String get goBack => 'Ga terug';

  @override
  String get goForward => 'Ga vooruit';

  @override
  String get googleFonts => 'Google Fonts';

  @override
  String get high => 'Hoog';

  @override
  String hoursAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count uur geleden',
      one: '1 uur geleden',
    );
    return '$_temp0';
  }

  @override
  String get sidebarAgeNow => 'nu';

  @override
  String sidebarAgeMinutes(int count) {
    return '${count}m';
  }

  @override
  String sidebarAgeHours(int count) {
    return '${count}u';
  }

  @override
  String sidebarAgeDays(int count) {
    return '${count}d';
  }

  @override
  String sidebarAgeMonths(int count) {
    return '$count mnd';
  }

  @override
  String sidebarAgeYears(int count) {
    return '${count}j';
  }

  @override
  String get images => 'Afbeeldingen';

  @override
  String get inactive => 'Inactief';

  @override
  String get install => 'Installeren';

  @override
  String installedVersion(String version) {
    return 'Geïnstalleerd $version';
  }

  @override
  String get invite => 'Uitnodigen';

  @override
  String get isolateAgentExecution => 'Agentuitvoering isoleren.';

  @override
  String get justNow => 'zojuist';

  @override
  String get keepSandboxing => 'Sandboxing behouden';

  @override
  String get keybindingAddRepository => 'Repository toevoegen';

  @override
  String get keybindingCommandPalette => 'Commandopalet';

  @override
  String get keybindingFocusSearch => 'Zoeken focussen';

  @override
  String get keybindingNewWorkspace => 'Nieuwe werkruimte';

  @override
  String get keybindingNextArticle => 'Volgend artikel';

  @override
  String get keybindingNextSpace => 'Volgend ruimte';

  @override
  String get keybindingNextWorkspace => 'Volgende werkruimte';

  @override
  String get keybindingOpenArticle => 'Artikel openen';

  @override
  String get keybindingOpenPr => 'PR openen';

  @override
  String get keybindingOpenSettings => 'Instellingen openen';

  @override
  String get keybindingOpenWorkspace => 'Werkruimte openen';

  @override
  String get keybindingPreviousArticle => 'Vorig artikel';

  @override
  String get keybindingPreviousSpace => 'Vorig ruimte';

  @override
  String get keybindingPreviousWorkspace => 'Vorige werkruimte';

  @override
  String get keybindingRefresh => 'Vernieuwen';

  @override
  String get keybindingSendMessage => 'Bericht versturen';

  @override
  String get keybindingToggleBookmark => 'Bookmark wisselen';

  @override
  String get keybindingToggleTheme => 'Thema wisselen';

  @override
  String get keybindingToggleWorkspaceSwitcher =>
      'Werkruimte-wisselaar wisselen';

  @override
  String get keybindingWorkspace1 => 'Workspace1';

  @override
  String get keybindingWorkspace2 => 'Workspace2';

  @override
  String get keybindingWorkspace3 => 'Workspace3';

  @override
  String get keybindingWorkspace4 => 'Workspace4';

  @override
  String get keybindingWorkspace5 => 'Workspace5';

  @override
  String get keybindingWorkspace6 => 'Workspace6';

  @override
  String get keybindingWorkspace7 => 'Workspace7';

  @override
  String get keybindingWorkspace8 => 'Workspace8';

  @override
  String get keybindingWorkspace9 => 'Workspace9';

  @override
  String get killRunning => 'Actieve stoppen';

  @override
  String get languageSystem => 'Systeem';

  @override
  String get leaveACommentEllipsis => 'Reactie achterlaten…';

  @override
  String get legendLabel => 'Legenda';

  @override
  String get lessLabel => 'Minder';

  @override
  String get letsPluginTools => 'Laten we je tools aansluiten.';

  @override
  String get level => 'Niveau';

  @override
  String get loadingModels => 'Modellen laden…';

  @override
  String get logLevel => 'Logniveau';

  @override
  String get logs => 'Logboeken';

  @override
  String get low => 'Laag';

  @override
  String get maintenance => 'Onderhoud';

  @override
  String get manageParticipants => 'Deelnemers beheren';

  @override
  String get manageWorkspaces => 'Werkruimtes beheren';

  @override
  String get reorderWorkspace => 'Werkruimte herordenen';

  @override
  String get matchOsAppearance =>
      'Pas het uiterlijk aan aan je OS of kies een vaste modus.';

  @override
  String get mcpNotAvailableOnServer =>
      'MCP-serverbeheer is niet beschikbaar op de verbonden server.';

  @override
  String get modelManagedOnServer =>
      'Dit model draait op de serverhost en wordt daar beheerd.';

  @override
  String get mcpServer => 'MCP-server';

  @override
  String get medium => 'Middel';

  @override
  String get memoryDataHint =>
      'Feiten en beleidsregels verschijnen hier terwijl agenten werken.';

  @override
  String get merge => 'Merge';

  @override
  String get merged => 'Samengevoegd';

  @override
  String get messagePlaceholder =>
      'Bericht… (@ om te noemen, / voor commando\'s)';

  @override
  String get runSettingsDialogTitle => 'Model en inspanning';

  @override
  String get runSettingsSearchHint => 'Modellen zoeken';

  @override
  String get runSettingsUseDefault => 'Standaard van werkruimte gebruiken';

  @override
  String get runSettingsNoDefault =>
      'Er is geen standaard voor de werkruimte ingesteld';

  @override
  String get runSettingsNoModels =>
      'Er zijn geen modellen beschikbaar. Koppel een provider in Instellingen.';

  @override
  String get runSettingsEffort => 'Inspanning';

  @override
  String runSettingsEffortSemantics(String model) {
    return 'Inspanning voor $model';
  }

  @override
  String runSettingsModelRowSemantics(String model, String lane) {
    return '$model, $lane';
  }

  @override
  String get runSettingsChoose => 'Kies een model';

  @override
  String get composerProviderSignInChip => 'Meld je aan bij een provider';

  @override
  String get composerProviderMissingChip => 'Geen model beschikbaar';

  @override
  String get composerProviderNoticeOwner =>
      'Er kan in deze werkruimte nog geen model worden gebruikt. Meld je aan bij een modelprovider om met een agent te chatten.';

  @override
  String get composerProviderNoticeMember =>
      'Er kan in deze werkruimte nog geen model worden gebruikt. Vraag de serverbeheerder om zich aan te melden bij een modelprovider, zodat je met een agent kunt chatten.';

  @override
  String get composerProviderNoticeAction => 'Providers openen';

  @override
  String get composerProviderSendBlocked =>
      'Er kan in deze werkruimte geen model worden gebruikt';

  @override
  String get composerModelsUnknownNotice =>
      'De lijst met modellen die deze werkruimte kan uitvoeren kon niet worden gelezen. Je kunt nog steeds een bericht versturen.';

  @override
  String get composerProviderCheckAgain => 'Opnieuw controleren';

  @override
  String get runSettingsModelsUnreadable =>
      'De modelproviders konden zojuist niet worden gelezen, dus er kan geen model worden getoond. Probeer het opnieuw.';

  @override
  String runSettingsLanesUnread(String lanes) {
    return 'Kon de modellen van $lanes niet lezen.';
  }

  @override
  String runSettingsChipSemantics(String model) {
    return 'Model: $model. Model en inspanning wijzigen';
  }

  @override
  String runSettingsChipSemanticsEffort(String model, String effort) {
    return 'Model: $model, inspanning: $effort. Model en inspanning wijzigen';
  }

  @override
  String runSettingsDefaultTooltip(String label) {
    return '$label (standaard van werkruimte)';
  }

  @override
  String get refusalConversationArchived =>
      'Dit gesprek is gearchiveerd. Haal het uit het archief om de agent opnieuw te starten.';

  @override
  String get refusalSpaceArchived =>
      'Deze ruimte is gearchiveerd. Haal ze uit het archief om de agents opnieuw te starten.';

  @override
  String get runSettingsBecameWorkspaceDefault =>
      'Dit model is nu de standaard van de werkruimte. Wijzig het in Instellingen → Werkruimte → Modellen.';

  @override
  String get childStateHeld => 'Vastgehouden';

  @override
  String get childStateWaiting => 'Wachtend';

  @override
  String get runSettingsMissing => 'Kies eerst een model voor dit gesprek';

  @override
  String get refusalAgentDepthExceeded =>
      'Een subgesprek op deze diepte kan geen ander subgesprek starten.';

  @override
  String get refusalAgentRosterFull =>
      'Dit gesprek heeft zoveel subgesprekken als het kan bevatten. Sluit er eerst één.';

  @override
  String get refusalAgentMessageTooLong =>
      'Dat bericht is te lang om naar een agent te sturen.';

  @override
  String get refusalAgentRateLimited =>
      'Te veel berichten tegelijk naar die agent. Wacht even en probeer het opnieuw.';

  @override
  String get refusalAgentReplyCycle => 'Die agents wachten al op elkaar.';

  @override
  String get refusalAgentBadReply =>
      'Dat antwoord hoort bij geen openstaande vraag.';

  @override
  String get refusalAgentQuestionAnswered =>
      'Op die vraag is al een antwoord gegeven.';

  @override
  String get refusalAgentTitleTaken =>
      'Er is hier al een ander subgesprek met die titel.';

  @override
  String get refusalAgentTitleInvalid =>
      'De titel van een subgesprek moet 1 tot 80 tekens lang zijn en mag niet parent, all of you zijn.';

  @override
  String get refusalAgentUnknownTitle =>
      'Hier is geen subgesprek met die titel.';

  @override
  String get refusalAgentChildClosed =>
      'Dat subgesprek is gesloten en neemt geen berichten meer aan.';

  @override
  String get refusalConversationNotChild =>
      'Alleen een subgesprek kan zo worden gestopt of gesloten.';

  @override
  String get refusalConversationChildMode =>
      'De modus van een subgesprek kan niet worden gewijzigd.';

  @override
  String get refusalConversationChildTarget =>
      'Een subgesprek kan hier niet worden gebruikt. Kies het gesprek waar het bij hoort.';

  @override
  String get refusalConversationChildArchive =>
      'Een subgesprek wordt gearchiveerd met het gesprek waar het bij hoort. Sluit het in plaats daarvan.';

  @override
  String get refusalPlanAlreadyDecided =>
      'Dit plan is al goedgekeurd, afgewezen of vervangen.';

  @override
  String get refusalPipelineRunNotYours =>
      'Alleen de persoon voor wie deze run handelt, kan die wijzigen.';

  @override
  String refusalPipelineCapInvalid(String ceiling) {
    return 'De nieuwe kostenlimiet moet hoger zijn dan de huidige limiet en wat al is uitgegeven, en hoogstens $ceiling bedragen.';
  }

  @override
  String get refusalPipelineCapChanged =>
      'Iemand heeft de limiet eerder verhoogd. Controleer de nieuwe limiet en probeer het opnieuw.';

  @override
  String get refusalWorkspaceSettingReserved =>
      'De server beheert deze instelling; hier kan ze niet worden gewijzigd.';

  @override
  String get refusalAgentTurnCeiling =>
      'Dit gesprek en zijn subgesprekken hebben zoveel berichten verstuurd als één beurt toelaat. Probeer het opnieuw nadat de volgende beurt van het hoofdgesprek is begonnen.';

  @override
  String get refusalAgentBusBusy =>
      'Dit gesprek en zijn subgesprekken zijn bezet. Probeer het zo meteen opnieuw.';

  @override
  String get refusalRunSettingsUnavailable =>
      'Deze werkruimte kan dat model niet meer uitvoeren. Kies een ander model en probeer het opnieuw.';

  @override
  String get refusalRunSettingsDefaultUnavailable =>
      'Het standaardmodel van de werkruimte kan niet op deze server draaien. Kies een model voor dit gesprek, of wijzig de standaard in Instellingen → Werkruimte → Modellen.';

  @override
  String get refusalModelOverrideInvalid =>
      'Die server kent dat model niet. Kies een model uit de lijst.';

  @override
  String get refusalWorkspaceBudgetInvalid =>
      'Dat budget is niet geldig. Controleer de maandlimiet en de waarschuwingsdrempel.';

  @override
  String get refusalGoalCheckerUnavailable =>
      'Deze werkruimte kan dat checkermodel niet uitvoeren. Kies een andere checker.';

  @override
  String get refusalConversationChildFork =>
      'Een subgesprek kan niet worden vertakt. Vertak in plaats daarvan het hoofdgesprek.';

  @override
  String get refusalApprovalAuthorityRequired =>
      'Alleen de persoon voor wie deze agent werkt, of een werkruimtebeheerder, kan op dit verzoek antwoorden.';

  @override
  String get refusalPersonAnswersEveryTime =>
      'Dit soort actie vraagt altijd om bevestiging. Een regel kan dat niet toestaan.';

  @override
  String raiseCapAtMaximum(String cap) {
    return '$cap is de hoogste limiet die een run kan hebben.';
  }

  @override
  String get refusalTicketAlreadyStarted => 'Dit ticket is al met AI gestart.';

  @override
  String get refusalTicketClosed =>
      'Een gesloten ticket kan niet met AI worden gestart.';

  @override
  String get refusalTicketSpaceMissing =>
      'Dit ticket heeft geen ruimte om een gesprek in te starten.';

  @override
  String get navConversations => 'Ruimtes';

  @override
  String get microphonePermissionDenied => 'Microfoontoestemming geweigerd.';

  @override
  String minutesAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minuten geleden',
      one: '1 minuut geleden',
    );
    return '$_temp0';
  }

  @override
  String get modelLabel => 'Model';

  @override
  String get modified => 'Gewijzigd';

  @override
  String monthsAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count maanden geleden',
      one: '1 maand geleden',
    );
    return '$_temp0';
  }

  @override
  String get moreLabel => 'Meer';

  @override
  String get mozillaUserAgent => 'Mozilla/5.0 …';

  @override
  String get name => 'Naam';

  @override
  String get nameAndUrlRequired => 'Naam en URL zijn vereist';

  @override
  String get nameLabel => 'Naam';

  @override
  String nativeSandboxAvailable(String platform) {
    return 'Native sandbox is beschikbaar op $platform.';
  }

  @override
  String get nativeSandboxNeedsInstall =>
      'Installatie vereist voor native sandbox';

  @override
  String get navObservability => 'Observeerbaarheid';

  @override
  String get navSettings => 'Instellingen';

  @override
  String get exitSettings => 'Instellingen verlaten';

  @override
  String networkBlockCount(int count) {
    return '$count netwerkblokkades';
  }

  @override
  String get neutral => 'Neutraal';

  @override
  String get newCommitsPushed =>
      'Nieuwe commits zijn gepusht — klik om de diff opnieuw te laden';

  @override
  String get newsfeed => 'Nieuwsfeed';

  @override
  String get newsfeedLabel => 'Nieuwsfeed';

  @override
  String get newsfeedSettingsDescription =>
      'Beheer je geabonneerde feeds en lezersvoorkeuren.';

  @override
  String get newsfeedSettingsTitle => 'Nieuwsfeed-instellingen';

  @override
  String get nextMatch => 'Volgende overeenkomst (↵)';

  @override
  String get noActiveWorkspace =>
      'Geen actieve werkruimte of repository geselecteerd.';

  @override
  String get noActiveWorkspaceCreate => 'Geen actieve werkruimte';

  @override
  String get noActiveWorkspaceGithub =>
      'Geen actieve werkruimte met een GitHub-repository.';

  @override
  String get noArticlesYet => 'Nog geen artikelen';

  @override
  String get noArticlesYetBody => 'De artikelen van je feeds verschijnen hier.';

  @override
  String get noExecutionLogsYet => 'Nog geen uitvoeringslogboeken';

  @override
  String get noFacts => 'Nog geen feiten';

  @override
  String get noFeedsYet => 'Nog geen feeds';

  @override
  String get noFileAnchor =>
      'Geen bestandsanker — kan geen inline-reactie plaatsen.';

  @override
  String get noFileChangesInScope => 'Geen bestandswijzigingen in dit bereik';

  @override
  String get noGifsFound => 'Geen GIFs gevonden';

  @override
  String get noInputDevicesDetected =>
      'Geen invoerapparaten gedetecteerd — systeemstandaard wordt gebruikt.';

  @override
  String get noMatchingFiles => 'Geen overeenkomende bestanden';

  @override
  String get noMatchingGoogleFonts => 'Geen overeenkomstige Google Fonts.';

  @override
  String get noMemoryData => 'Nog geen geheugengegevens';

  @override
  String get noMessagesYet => 'Nog geen berichten';

  @override
  String get noOpenPullRequests => 'Geen open pull requests';

  @override
  String get noPolicies => 'Nog geen beleidsregels';

  @override
  String get noReposInWorkspaceYet =>
      'Nog geen repository\'s in deze werkruimte';

  @override
  String get noRunnersDetected =>
      'Nog geen runners gedetecteerd. Vernieuw om opnieuw te scannen.';

  @override
  String get noSavedArticles => 'Nog geen opgeslagen artikelen';

  @override
  String get noSavedArticlesBody =>
      'De artikelen die je opslaat verschijnen hier.';

  @override
  String get noSystemFonts => 'Geen systeemlettertypen gedetecteerd.';

  @override
  String get noWorkingMemory => 'Nog geen werkgeheugennotities.';

  @override
  String get notAvailable => 'Niet beschikbaar';

  @override
  String get notConfiguredLabel => 'Niet geconfigureerd.';

  @override
  String get notFoundLabel => 'Niet gevonden';

  @override
  String get notes => 'Notities';

  @override
  String get notificationAgentFinished => 'Agent voltooid';

  @override
  String get notificationPrMentioned => 'Vermeld in een pull request';

  @override
  String get notificationNewMessages => 'Nieuwe berichten';

  @override
  String get notificationPrMerged => 'PR samengevoegd';

  @override
  String get notificationPrPublished => 'PR gepubliceerd';

  @override
  String get notificationReviewRequested => 'Review aangevraagd';

  @override
  String get notifications => 'Meldingen';

  @override
  String get notifyAgentRunCompleted =>
      'Melding wanneer een agent een run voltooit.';

  @override
  String get notifyPrMentioned =>
      'Melding wanneer je wordt vermeld in een pull request.';

  @override
  String get notifyNewMessages =>
      'Melding wanneer je wordt vermeld in een ruimte.';

  @override
  String get notifyPrMerged =>
      'Melding wanneer een pull request wordt samengevoegd.';

  @override
  String get notifyPrPublished =>
      'Melding wanneer een agent een pull request publiceert.';

  @override
  String get notifyReviewRequested =>
      'Melden wanneer je review wordt gevraagd voor een pull request.';

  @override
  String get notificationReviewStale => 'Review verouderd';

  @override
  String get notifyReviewStale =>
      'Wanneer er nieuwe commits landen op een al gereviewde pull request';

  @override
  String get notificationPrMergeReadiness => 'Klaar om te mergen';

  @override
  String get notifyPrMergeReadiness =>
      'Melden wanneer een pull request van jou mergebaar wordt, of dat niet meer is.';

  @override
  String get notificationPrReviewDecision => 'Reviewbeslissingen';

  @override
  String get notifyPrReviewDecision =>
      'Melden wanneer iemand goedkeurt, wijzigingen vraagt of een goedkeuring vervalt.';

  @override
  String get notificationPrChecksStatus => 'Controles';

  @override
  String get notifyPrChecksStatus =>
      'Melden wanneer CI faalt op een pull request van jou, en wanneer die weer groen wordt.';

  @override
  String get notificationPrThreadActivity => 'Reviewdraden';

  @override
  String get notifyPrThreadActivity =>
      'Melden wanneer iemand reageert in of een draad sluit waarin je zit.';

  @override
  String get notificationPrReminder => 'Herinneringen voor pull requests';

  @override
  String get notifyPrReminder =>
      'Melding wanneer een herinnering die je voor een pull request hebt ingesteld aan de beurt is.';

  @override
  String notificationPrReminderDue(String repo, int number) {
    return 'Herinnering: $repo#$number';
  }

  @override
  String get notificationPrReadyToMerge => 'Klaar om te mergen';

  @override
  String notificationPrReadyToMergeBody(String prTitle) {
    return '$prTitle voldoet aan alles.';
  }

  @override
  String get notificationPrMergeBlocked => 'Niet meer mergebaar';

  @override
  String notificationPrMergeBlockedBodyConflicts(String prTitle) {
    return '$prTitle conflicteert met de basisbranch.';
  }

  @override
  String notificationPrMergeBlockedBodyBehind(String prTitle) {
    return '$prTitle loopt achter op de basisbranch.';
  }

  @override
  String notificationPrMergeBlockedBodyReviews(String prTitle) {
    return '$prTitle wacht op een verplichte review.';
  }

  @override
  String notificationPrMergeBlockedBodyChanges(String prTitle) {
    return 'Iemand vroeg wijzigingen op $prTitle.';
  }

  @override
  String notificationPrMergeBlockedBodyChecks(String prTitle) {
    return 'Controles falen op $prTitle.';
  }

  @override
  String notificationPrMergeBlockedBodyOther(String prTitle) {
    return '$prTitle kan niet meer gemerged worden.';
  }

  @override
  String get notificationPrApproved => 'Pull request goedgekeurd';

  @override
  String notificationPrApprovedBodyBy(String login, String prTitle) {
    return '$login keurde $prTitle goed';
  }

  @override
  String notificationPrApprovedBody(String prTitle) {
    return '$prTitle is goedgekeurd';
  }

  @override
  String notificationPrReviewersRemaining(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count reviewers moeten nog reageren',
      one: '1 reviewer moet nog reageren',
      zero: 'geen reviewers meer',
    );
    return '$_temp0';
  }

  @override
  String get notificationPrChangesRequested => 'Wijzigingen gevraagd';

  @override
  String notificationPrChangesRequestedBodyBy(String login, String prTitle) {
    return '$login vroeg wijzigingen op $prTitle';
  }

  @override
  String notificationPrChangesRequestedBody(String prTitle) {
    return 'Er zijn wijzigingen gevraagd op $prTitle';
  }

  @override
  String get notificationPrReviewDismissed => 'Goedkeuring vervallen';

  @override
  String notificationPrReviewDismissedBody(String prTitle) {
    return '$prTitle moet opnieuw beoordeeld worden.';
  }

  @override
  String get notificationPrChecksFailed => 'Controles mislukt';

  @override
  String notificationPrChecksFailedBody(String checkName, String prTitle) {
    return '$checkName faalde op $prTitle';
  }

  @override
  String notificationPrChecksFailedBodyUnnamed(String prTitle) {
    return 'Controles falen op $prTitle';
  }

  @override
  String get notificationPrChecksRecovered => 'Controles geslaagd';

  @override
  String notificationPrChecksRecoveredBody(String prTitle) {
    return '$prTitle is weer groen.';
  }

  @override
  String notificationPrMentionedInCommentBody(String login, String location) {
    return '$login noemde je in $location';
  }

  @override
  String get notificationPrThreadReplied => 'Nieuwe reactie';

  @override
  String notificationPrThreadRepliedBody(String login, String location) {
    return '$login reageerde in $location';
  }

  @override
  String get notificationPrThreadResolved => 'Draad opgelost';

  @override
  String notificationPrThreadResolvedBody(String location) {
    return 'Je draad in $location is opgelost.';
  }

  @override
  String notificationPrThreadResolvedBodyInPr(
    String location,
    String pullRequest,
  ) {
    return 'Je draad in $location in pull request $pullRequest is opgelost.';
  }

  @override
  String get notificationGroupAgents => 'Agents';

  @override
  String get notificationGroupPullRequests => 'Pull requests';

  @override
  String get notificationGroupMessages => 'Berichten';

  @override
  String get notificationGroupTickets => 'Tickets';

  @override
  String get notificationGroupCalendar => 'Agenda';

  @override
  String get notificationGroupMachines => 'Machines';

  @override
  String get notificationSectionSound => 'Geluid';

  @override
  String get notificationSectionSchedule => 'Schema';

  @override
  String get notificationSectionEvents => 'Gebeurtenissen';

  @override
  String get notificationsMutedRepos => 'Gedempte repositories';

  @override
  String notificationsMutedReposCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count repositories gedempt',
      one: '1 repository gedempt',
      zero: 'Geen repositories gedempt',
    );
    return '$_temp0';
  }

  @override
  String get notificationsMuteRepo => 'Deze repository dempen';

  @override
  String get onboardingLinuxDescription =>
      'Control Center kan Linux-containers gebruiken om de uitvoering van agenten te isoleren.';

  @override
  String get onboardingMacosDescription =>
      'Control Center gebruikt native sandbox op macOS om de uitvoering van agenten te isoleren.';

  @override
  String get onboardingUnsupportedDescription =>
      'Sandbox is niet beschikbaar op dit platform. De uitvoering van agenten zal zonder isolatie plaatsvinden.';

  @override
  String get openArticlesInApp => 'Artikelen in app openen';

  @override
  String get openInBrowser => 'Openen in browser';

  @override
  String get openedInYourBrowser => 'Geopend in je browser.';

  @override
  String get openLabel => 'Open';

  @override
  String get openOnGithub => 'Openen op GitHub';

  @override
  String get openStatus => 'Open';

  @override
  String get otherLabel => 'Overig';

  @override
  String get ownerOrganization => 'Eigenaar / Organisatie';

  @override
  String get p0 => 'P0';

  @override
  String get p1 => 'P1';

  @override
  String get p2 => 'P2';

  @override
  String get p3 => 'P3';

  @override
  String get passed => 'Geslaagd';

  @override
  String get pasteValueHere => 'Waarde hier plakken';

  @override
  String get policies => 'Beleidsregels';

  @override
  String get policiesHint =>
      'Beleidsregels verschijnen hier zodra agenten feiten promoveren.';

  @override
  String get policy => 'Beleidsregel';

  @override
  String get popular => 'Populair';

  @override
  String get port => 'Poort';

  @override
  String get postingEllipsis => 'Publiceren…';

  @override
  String get prCommits => 'Commits';

  @override
  String get prMergedBody => 'Een pull request is samengevoegd';

  @override
  String get prMoreActions => 'More actions';

  @override
  String get prMenuOpenIn => 'Openen in';

  @override
  String get prMenuCopyPrompt => 'Als prompt';

  @override
  String get prMenuCopyNumber => 'Nummer van pull request';

  @override
  String get prMenuCopyAppLink => 'App-link';

  @override
  String get prMenuCopyTitleLink => 'Titel als Markdown-link';

  @override
  String get prMenuCopyBranch => 'Branchnaam';

  @override
  String get prMenuCopyCheckout => 'Checkout-opdracht';

  @override
  String prMenuCopyForgeUrl(String forge) {
    return '$forge-URL';
  }

  @override
  String get prMenuRemindMe => 'Herinner me';

  @override
  String prReminderFieldHint(String clock, String days, String weeks) {
    return 'Probeer: $clock, $days, $weeks…';
  }

  @override
  String get prReminderInAnHour => 'Over een uur';

  @override
  String get prReminderInThreeHours => 'Over 3 uur';

  @override
  String get prReminderTomorrow => 'Morgen';

  @override
  String get prReminderNextWeek => 'Volgende week';

  @override
  String get prReminderNextMonth => 'Over een maand';

  @override
  String prReminderAt(String time) {
    return 'Herinner me $time';
  }

  @override
  String prReminderUnparsed(String clock, String days) {
    return 'Typ een tijd zoals $clock of $days';
  }

  @override
  String get prReminderExampleClock => '16:00';

  @override
  String get prReminderExampleDays => '2 dagen';

  @override
  String get prReminderExampleWeeks => 'over 5 weken';

  @override
  String get prReminderInputRelativeMarkers => 'over|binnen';

  @override
  String get prReminderInputMinutes => 'm|min|mins|minuut|minuten';

  @override
  String get prReminderInputHours => 'u|uur|uren|h|hr|hrs';

  @override
  String get prReminderInputDays => 'd|dag|dagen';

  @override
  String get prReminderInputWeeks => 'w|wk|wks|week|weken';

  @override
  String get prReminderInputMonths => 'mnd|maand|maanden|mo|mos';

  @override
  String get prReminderInputOne => 'een|één';

  @override
  String get prReminderInputToday => 'vandaag';

  @override
  String get prReminderInputTomorrow => 'morgen';

  @override
  String get prReminderInputNextWeek => 'volgende week|komende week';

  @override
  String get prReminderInputWeekdayLeadIns => 'volgende|op|aanstaande';

  @override
  String get prReminderInputAt => 'om';

  @override
  String get prReminderInputClockMarkers => 'uur|u';

  @override
  String get prReminderInputNoon => 'noen|middaguur';

  @override
  String get prReminderInputMidnight => 'middernacht';

  @override
  String get prReminderInputMorning => 'ochtend|\'s ochtends|in de ochtend';

  @override
  String get prReminderInputAfternoon => 'middag|\'s middags|in de middag';

  @override
  String get prReminderInputEvening => 'avond|\'s avonds|in de avond|vanavond';

  @override
  String prReminderSetFor(String time) {
    return 'Herinnering ingesteld voor $time';
  }

  @override
  String get prReminderCancel => 'Herinnering annuleren';

  @override
  String get prReminderCancelled => 'Herinnering geannuleerd';

  @override
  String prReminderFailed(String error) {
    return 'Herinnering kon niet worden opgeslagen: $error';
  }

  @override
  String get prTitle => 'PR-titel';

  @override
  String get reviewCommentHint =>
      'Klik gewoon op goedkeuren, of voeg als je zin hebt een reactie of emoji toe…';

  @override
  String get nothingToPreview => 'Niets om te previewen';

  @override
  String get previousMatch => 'Vorige overeenkomst (⇧↵)';

  @override
  String get priorityReviewsDescription =>
      'Prioriteitsreviews en overzicht van repository\'s.';

  @override
  String get prsCreated => 'PR\'s aangemaakt';

  @override
  String get prsMerged => 'PR\'s samengevoegd';

  @override
  String get publishToGithub => 'Publiceren naar GitHub';

  @override
  String get published => 'Gepubliceerd';

  @override
  String get pullRequestApproved => 'Pull request goedgekeurd';

  @override
  String get pullRequests => 'Pull requests';

  @override
  String get questionLabel => 'Vraag';

  @override
  String get queued => 'In wachtrij';

  @override
  String get react => 'Reageren';

  @override
  String get readerPreferences => 'Lezersvoorkeuren';

  @override
  String get reasoningEffort => 'Reasoning-inspanning';

  @override
  String get recommendLabel => 'Aanbevelen';

  @override
  String recordingFromDevice(String device) {
    return 'Opname van $device.';
  }

  @override
  String get redownload => 'Opnieuw downloaden';

  @override
  String get redownloadEmbeddingModel => 'Embedding-model opnieuw downloaden?';

  @override
  String get redownloadVoiceModel => 'Spraakmodel opnieuw downloaden?';

  @override
  String get refinePlan => 'Plan verfijnen';

  @override
  String get refresh => 'Vernieuwen';

  @override
  String get refreshAll => 'Alles vernieuwen';

  @override
  String get refreshAllFeeds => 'Alle feeds vernieuwen';

  @override
  String get reject => 'Afwijzen';

  @override
  String get rejected => 'Afgewezen';

  @override
  String get reload => 'Herladen';

  @override
  String get remove => 'Verwijderen';

  @override
  String get removeBookmark => 'Bladwijzer verwijderen';

  @override
  String get removeEmbeddingModel => 'Embedding-model verwijderen?';

  @override
  String get removeLogo => 'Logo verwijderen';

  @override
  String get removeRepoFromWorkspace =>
      'Repository uit werkruimte verwijderen?';

  @override
  String get removeVoiceModel => 'Spraakmodel verwijderen?';

  @override
  String get removed => 'Verwijderd';

  @override
  String get renamed => 'Hernoemd';

  @override
  String get reopen => 'Heropenen';

  @override
  String get resolve => 'Oplossen';

  @override
  String get replyEllipsis => 'Beantwoorden…';

  @override
  String repoRemovedFromWorkspace(String name) {
    return '$name wordt verwijderd uit deze werkruimte. De lokale bestanden op schijf worden niet aangeraakt.';
  }

  @override
  String get repoNoAccessBadge => 'Geen toegang';

  @override
  String reposCount(int count) {
    return 'Repository\'s ($count)';
  }

  @override
  String get reposDescription =>
      'De lokale checkouts waar deze werkruimte op gericht is.';

  @override
  String get repositories => 'Repository\'s';

  @override
  String repositoriesAddFailed(int count, String error) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count repository\'s',
      one: '1 repository',
    );
    return 'Kon $_temp0 niet toevoegen: $error';
  }

  @override
  String repositoriesAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count repository\'s toegevoegd',
      one: 'Repository toegevoegd',
    );
    return '$_temp0';
  }

  @override
  String get repositoriesSettings => 'Repository-instellingen';

  @override
  String get repositoryName => 'Repository-naam';

  @override
  String get requestChanges => 'Wijzigingen aanvragen';

  @override
  String get requested => 'Aangevraagd';

  @override
  String get requestedChanges => 'Wijzigingen aangevraagd';

  @override
  String get requirements => 'Vereisten';

  @override
  String get reset => 'Resetten';

  @override
  String get resolved => 'Opgelost';

  @override
  String get enclosedTerminalTitle => 'Afgeschermde terminal';

  @override
  String get enclosedTerminalStart => 'Shell openen';

  @override
  String get enclosedTerminalStartHint =>
      'Deze shell draait in de wegwerp-VM van dit gesprek. Die start wanneer je hem opent, niet bij het starten van de app.';

  @override
  String get terminalStreamReconnecting =>
      'stream onderbroken — opnieuw verbinden…';

  @override
  String get terminalStreamError => 'streamfout:';

  @override
  String get terminalShellExited => 'shell beëindigd';

  @override
  String get restartShell => 'Shell herstarten';

  @override
  String get retry => 'Opnieuw proberen';

  @override
  String get review => 'Review';

  @override
  String get reviewedByMe => 'Door mij gereviewd';

  @override
  String get reviewers => 'Reviewers';

  @override
  String get roleLabel => 'Rol';

  @override
  String get ruleHint =>
      'De regel van de beleidsregel (markdown wordt ondersteund)';

  @override
  String get ruleLabel => 'Regel';

  @override
  String get running => 'Actief';

  @override
  String get runningLabel => 'actief';

  @override
  String get runs => 'Runs';

  @override
  String get sandboxBackendNativeLabel => 'Native sandbox';

  @override
  String get sandboxBackendMicrovmLabel => 'Afgeschermde VM';

  @override
  String get sandboxBackendNoneLabel => 'No isolation';

  @override
  String get sandboxLinuxInstall =>
      'Native sandbox op Linux/WSL2 gebruikt bubblewrap. Installeer met:\\n\\n  sudo apt-get install bubblewrap socat ripgrep   # Debian/Ubuntu\\n  sudo dnf install bubblewrap socat ripgrep       # Fedora/RHEL\\n  sudo pacman -S bubblewrap socat ripgrep         # Arch';

  @override
  String get sandboxMacosBuiltIn =>
      'Native sandbox is ingebouwd in macOS — gebruikt Apple Seatbelt (`sandbox-exec`). Geen installatie vereist.';

  @override
  String get sandboxUnsupported =>
      'Native sandbox wordt op dit platform nog niet ondersteund. Val terug op \"Geen isolatie\".';

  @override
  String get sandboxingDisabledDescription =>
      'Agenten worden direct op de host uitgevoerd met volledige env — niet aanbevolen.';

  @override
  String sandboxingEnabledDescription(String backend) {
    return 'Alle agentaanroepen worden gerouteerd via $backend.';
  }

  @override
  String get save => 'Opslaan';

  @override
  String get saveChanges => 'Wijzigingen opslaan';

  @override
  String get adapterArguments => 'Extra argumenten';

  @override
  String get adapterArgumentsHint => 'Extra CLI-vlaggen (bijv. --yolo)';

  @override
  String get addVariable => 'Variabele toevoegen';

  @override
  String get environmentVariables => 'Omgevingsvariabelen';

  @override
  String get environmentVariablesDescription =>
      'Aangepaste omgevingsvariabelen voor deze adapter (bijv. API-sleutels). Opgeslagen in de sleutelhanger.';

  @override
  String get variableKey => 'Sleutel';

  @override
  String get variableValue => 'Waarde';

  @override
  String get savingEllipsis => 'Opslaan…';

  @override
  String get scopeDiffToCommits =>
      'Diff beperken tot commits — Shift-klik voor bereik';

  @override
  String get noPrsMatchSearch => 'Geen overeenkomende pull requests';

  @override
  String get searchFactsHint => 'Feiten zoeken...';

  @override
  String get searchFonts => 'Lettertypen zoeken…';

  @override
  String get searchGifs => 'GIFs zoeken';

  @override
  String get searchGifsHint => 'Zoeken in KLIPY';

  @override
  String get searchInDiffHint => 'Zoeken in diff…';

  @override
  String get searchPlaceholder => 'Zoeken…';

  @override
  String get searching => 'Zoeken…';

  @override
  String secondsAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count seconden geleden',
      one: '1 seconde geleden',
    );
    return '$_temp0';
  }

  @override
  String get selectConversation => 'Een gesprek selecteren';

  @override
  String get selectLabel => 'Selecteren';

  @override
  String get semanticSearch => 'Semantisch zoeken';

  @override
  String get send => 'Verzenden';

  @override
  String get sendFirstMessage => 'Verstuur het eerste bericht';

  @override
  String get sendMessage => 'Bericht verzenden';

  @override
  String setGithubLinkDescription(String name) {
    return 'Stel de GitHub-eigenaar en repository-naam in voor $name. Dit wordt gebruikt om PR- en issue-referenties zoals #123 in markdown-inhoud op te lossen.';
  }

  @override
  String get setLabel => 'Instellen';

  @override
  String get settingsLabel => 'Instellingen';

  @override
  String get settingsLanguage => 'Taal';

  @override
  String get settingsLanguageDescription => 'Kies de taal van de app.';

  @override
  String get showNativeNotifications =>
      'Systeemmeldingen tonen voor gebeurtenissen.';

  @override
  String get signedIn => 'Ingelogd.';

  @override
  String signedInAs(String username) {
    return 'Ingelogd als $username.';
  }

  @override
  String get skillNameRequired => 'Vaardigheidsnaam is vereist.';

  @override
  String skillSaved(String name) {
    return 'Vaardigheid \\\"$name\\\" opgeslagen.';
  }

  @override
  String get skillsSourcesTab => 'Bronnen';

  @override
  String get skillsGroupWorkspace => 'Werkruimte';

  @override
  String get skillsGroupRepositories => 'Repository\'s';

  @override
  String skillsRepoSkillReadOnly(String repo) {
    return 'Deze skill staat in $repo, dus wijzigen kan alleen daar. Elke run in deze werkruimte kan hem gebruiken.';
  }

  @override
  String get skillSourcesDisclaimer =>
      'Skills worden geïnstalleerd uit GitHub-repository\'s die je toevoegt. Repository-metadata is onbetrouwbaar — de antivirusscan is het echte veiligheidssignaal.';

  @override
  String get skillSourcesEmpty => 'Geen skill-repository\'s';

  @override
  String get skillSourcesEmptyHint =>
      'Voeg een GitHub-repository toe om de skills erin te bekijken.';

  @override
  String get skillSourceAdd => 'Repository toevoegen';

  @override
  String get skillSourceAddTitle => 'Skill-repository toevoegen';

  @override
  String get skillSourceAddHint => 'https://github.com/eigenaar/repo';

  @override
  String get skillSourceInvalidUrl =>
      'Voer een GitHub-repository-URL in (https://github.com/eigenaar/repo).';

  @override
  String skillSourceAdded(String repo) {
    return 'Repository $repo toegevoegd.';
  }

  @override
  String skillSourceAlreadyAdded(String repo) {
    return 'Repository $repo is al toegevoegd.';
  }

  @override
  String skillSourceRemoved(String repo) {
    return 'Repository $repo verwijderd.';
  }

  @override
  String get skillSourceRemove => 'Verwijderen';

  @override
  String skillSourceRemoveConfirmTitle(String repo) {
    return '$repo verwijderen?';
  }

  @override
  String get skillSourceRemoveConfirmBody =>
      'Geïnstalleerde skills blijven geïnstalleerd. Alleen de repositorycatalogus wordt verwijderd.';

  @override
  String get skillSourceNoSkills =>
      'Geen skills gevonden in deze repository (een skill is een map met een SKILL.md).';

  @override
  String get skillSourceRefresh => 'Vernieuwen';

  @override
  String get skillSourceInstalledBadge => 'Geïnstalleerd';

  @override
  String get skillSourceUpdateBadge => 'Update beschikbaar';

  @override
  String get skillSourceSlugTaken => 'Naam in gebruik';

  @override
  String skillSourceFilesCount(num count) {
    return '$count bestanden';
  }

  @override
  String get skillSourceReadme => 'README';

  @override
  String get skillSourceNoReadme => 'Deze skill heeft geen README.';

  @override
  String get skillSourceNoMatches => 'Geen skills matchen je filter.';

  @override
  String get skillUpdateAction => 'Bijwerken';

  @override
  String get skillUninstallAction => 'Verwijderen';

  @override
  String skillUninstallConfirmTitle(String slug) {
    return '\"$slug\" verwijderen?';
  }

  @override
  String skillUninstalled(String slug) {
    return 'Skill \"$slug\" verwijderd.';
  }

  @override
  String get skillFindingLine => 'regel';

  @override
  String get skillInstallAnywayOverride =>
      'Ik begrijp het risico — toch installeren';

  @override
  String skillInstalled(String slug) {
    return 'Vaardigheid \"$slug\" geïnstalleerd.';
  }

  @override
  String get skillPreviewCapabilities => 'Mogelijkheden';

  @override
  String get skillPreviewFindings => 'Bevindingen';

  @override
  String get skillPreviewGuardedActions => 'Beveiligde acties';

  @override
  String get skillPreviewLlmReviewed => 'LLM-beoordeeld';

  @override
  String get skillPreviewNoCapabilities => 'Geen mogelijkheden opgegeven.';

  @override
  String get skillPreviewNoFindings => 'Geen bevindingen.';

  @override
  String get skillPreviewScanning => 'Vaardigheid scannen…';

  @override
  String get skillPreviewVerdictLabel => 'Scanvonnis';

  @override
  String get skillPreviewVerdictPass => 'Geslaagd';

  @override
  String get skillPreviewVerdictQuarantine => 'In quarantaine';

  @override
  String get skillPreviewVerdictWarn => 'Waarschuwing';

  @override
  String get skillQuarantineWarning =>
      'Deze vaardigheid is in quarantaine geplaatst door de scanner. Installeren voert code uit op jouw machine. Ga alleen door als je de bron vertrouwt en de bevindingen hebt beoordeeld.';

  @override
  String get skillNotScanned => 'Niet gescand';

  @override
  String get skillOriginGithub => 'GitHub';

  @override
  String get skillOriginManual => 'Handmatig';

  @override
  String get skillOriginRuntimeLocal => 'Lokale runtime';

  @override
  String get skillRulesStale => 'Scan verouderd';

  @override
  String get skillSaveAnywayOverride => 'Ik begrijp het risico — toch opslaan';

  @override
  String get skillSaveBlockedBody =>
      'De inhoud is geblokkeerd voordat er iets is weggeschreven.';

  @override
  String get skillSaveBlockedTitle => 'Opslaan geblokkeerd door de scan';

  @override
  String get skillScanAction => 'Scannen';

  @override
  String get skillScanAll => 'Alles scannen';

  @override
  String skillScanAllSummary(int pass, int warn, int quarantine) {
    return '$pass geslaagd · $warn waarschuwingen · $quarantine in quarantaine';
  }

  @override
  String get skillStateDrifted => 'Gewijzigd sinds installatie';

  @override
  String get skillStateUnmanaged => 'Niet beheerd';

  @override
  String get skillSeverityBlocked => 'Geblokkeerd';

  @override
  String get skillSeverityWarn => 'Waarschuwing';

  @override
  String get skillsInstalledTab => 'Geïnstalleerd';

  @override
  String get skills => 'Vaardigheden';

  @override
  String get skipAcceptRisk => 'Overslaan — Ik accepteer het risico';

  @override
  String get skipForNow => 'Voorlopig overslaan';

  @override
  String get skipSandboxing => 'Sandboxing overslaan';

  @override
  String get skipSandboxingDialogContent =>
      'Weet je zeker dat je sandboxing wilt overslaan? Dit staat agenten toe om code op je systeem uit te voeren zonder isolatie.';

  @override
  String get somethingWentWrong => 'Er is iets misgegaan';

  @override
  String sourceCount(int count) {
    return '$count bron';
  }

  @override
  String sourceCountPlural(int count) {
    return '$count bronnen';
  }

  @override
  String get splitDiff => 'Diff naast elkaar';

  @override
  String get startLabel => 'Starten';

  @override
  String get startOnAppLaunch => 'Starten bij app-lancering';

  @override
  String get statusLabel => 'Status';

  @override
  String get onboardingStepConnect => 'Verbinden';

  @override
  String get onboardingStepWorkspace => 'Werkruimte';

  @override
  String get onboardingStepSandbox => 'Sandbox';

  @override
  String get onboardingStepVoice => 'Stem';

  @override
  String get stop => 'Stoppen';

  @override
  String get stopped => 'Gestopt';

  @override
  String get success => 'Succes';

  @override
  String get successLabel => 'Succes';

  @override
  String get suggestion => 'Suggestie';

  @override
  String get suggestLabel => 'Suggestie';

  @override
  String get superseded => 'Vervangen';

  @override
  String get systemDefault => 'Systeemstandaard';

  @override
  String get systemFonts => 'Systeemlettertypen';

  @override
  String get systemPrompt => 'Systeem-prompt';

  @override
  String get talkToControlCenter => 'Praat met Control Center.';

  @override
  String get taskMentionSection => 'Taak';

  @override
  String get testLabel => 'Testen';

  @override
  String get theme => 'Thema';

  @override
  String get themeDark => 'Donker';

  @override
  String get themeLight => 'Licht';

  @override
  String get themeSystem => 'Systeem';

  @override
  String get thisCannotBeUndone => 'Dit kan niet ongedaan worden gemaakt.';

  @override
  String get ticketLabel => 'Ticket';

  @override
  String get titleLabel => 'Titel';

  @override
  String get todayLabel => 'Vandaag';

  @override
  String get topic => 'Onderwerp';

  @override
  String get topicHint => 'bijv. Tech Stack, Design System';

  @override
  String get totalRuns => 'Totaal runs';

  @override
  String trackingParamsCount(int count) {
    return '$count trackingparameters';
  }

  @override
  String get typeCommandOrSearch => 'Typ een commando of zoek…';

  @override
  String get typography => 'Typografie';

  @override
  String get unavailable => 'Niet beschikbaar';

  @override
  String get unifiedDiff => 'Uniforme diff';

  @override
  String get unknownAuthor => 'Onbekend';

  @override
  String get updateLabel => 'Bijwerken';

  @override
  String get updateToken => 'Token bijwerken';

  @override
  String updatedDaysAgo(int count) {
    return '$count dagen geleden bijgewerkt';
  }

  @override
  String updatedHoursAgo(int count) {
    return '$count uur geleden bijgewerkt';
  }

  @override
  String get updatedJustNow => 'Zojuist bijgewerkt';

  @override
  String updatedMinutesAgo(int count) {
    return '$count minuten geleden bijgewerkt';
  }

  @override
  String get useSandbox => 'Sandbox gebruiken';

  @override
  String get userAgent => 'User-Agent';

  @override
  String get userAgentDescription =>
      'Laat leeg om de standaard app User-Agent te gebruiken. Sommige sites blokkeren niet-browser User-Agents.';

  @override
  String get usingSystemDefaultMicrophone =>
      'Standaardmicrofoon van het systeem wordt gebruikt.';

  @override
  String get viewLabel => 'Bekijken';

  @override
  String get viewLogs => 'Logs bekijken';

  @override
  String voiceInstallFailed(String error) {
    return 'Installatie mislukt: $error';
  }

  @override
  String get voiceModelNotInstalled =>
      'Niet geïnstalleerd. Download ~200 MB eenmalig; draait volledig op het apparaat.';

  @override
  String get voiceModelNotInstalledLabel => 'Spraakmodel niet geïnstalleerd.';

  @override
  String get voiceRedownloadBody =>
      'De bestaande modelbestanden worden verwijderd en het ~200 MB-archief opnieuw gedownload. Spraaktranscriptie is niet beschikbaar tot de download is voltooid.';

  @override
  String get voiceRemoveBody =>
      'Spraaktranscriptie wordt uitgeschakeld totdat je het opnieuw installeert. Je kunt het op elk moment opnieuw installeren.';

  @override
  String get voiceTranscription => 'Spraaktranscriptie';

  @override
  String get weakIsolationDescription =>
      'Zwakke isolatie — alleen namespace-grens, geen kernel-grens.';

  @override
  String get whenOffServerStaysStopped =>
      'Als dit uit staat, blijft de server gestopt totdat je hem start.';

  @override
  String get speechModel => 'Spraakmodel';

  @override
  String get speechModelHint =>
      'Gebruikt voor vergadertranscriptie en de composer-microfoon.';

  @override
  String get voiceModelInstalled =>
      'Geïnstalleerd. Voedt vergadertranscriptie en de microfoonknop in de composer.';

  @override
  String get meetingMicSilentWarning =>
      'Je microfoon staat mogelijk uit — de anderen praten, maar er komt niets binnen.';

  @override
  String get meetingSummaryPrivacyNotice =>
      'Opname en transcriptie blijven op dit apparaat. De samenvatting wordt geschreven door een agent, dus als die een cloudmodel gebruikt, worden je transcript en notities naar die aanbieder gestuurd.';

  @override
  String get meetingTemplates => 'Sjablonen voor vergadernotities';

  @override
  String get meetingTemplatesHint =>
      'Stem de AI-samenvatting af op een soort vergadering. Het actieve sjabloon geldt voor nieuwe en opnieuw uitgevoerde samenvattingen.';

  @override
  String get meetingTemplateActive => 'Actief sjabloon';

  @override
  String get meetingTemplateAdd => 'Sjabloon toevoegen';

  @override
  String get meetingTemplateNewTitle => 'Nieuw sjabloon';

  @override
  String get meetingTemplateEditTitle => 'Sjabloon bewerken';

  @override
  String get meetingTemplateNameLabel => 'Naam';

  @override
  String get meetingTemplateNameHint => 'bijv. Sprintreview';

  @override
  String get meetingTemplateInstructionsLabel => 'Instructies';

  @override
  String get meetingTemplateInstructionsHint =>
      'Hoe moet de AI deze notities structureren en benadrukken?';

  @override
  String get agentAssistant => 'Assistent';

  @override
  String get workingMemory => 'Werkgeheugen';

  @override
  String get workspaceName => 'Naam van werkruimte';

  @override
  String get workspaceScopedSkills =>
      'Vaardigheidsbestanden toegewezen aan werkruimte, gekoppeld aan agenten.';

  @override
  String get workspaces => 'Werkruimtes';

  @override
  String get conversationWorkingMemoryHint =>
      'Notities, observaties en plannen die de runs van dit gesprek tussen de beurten bewaren…';

  @override
  String get writeSkillContent =>
      'Schrijf hier je vaardigheidsinhoud (Markdown)…';

  @override
  String yearsAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count jaar geleden',
      one: '1 jaar geleden',
    );
    return '$_temp0';
  }

  @override
  String get yesterday => 'gisteren';

  @override
  String get focusModeStart => 'Focussessie starten';

  @override
  String get focusModeConfigTitle => 'Focussessie starten';

  @override
  String get focusModeGoalLabel => 'Doel';

  @override
  String get focusModeGoalHint => 'Waar werk je aan?';

  @override
  String get focusModeDurationLabel => 'Duur';

  @override
  String get focusModeBlockNotifications => 'Meldingen blokkeren';

  @override
  String get focusModeStartButton => 'Starten';

  @override
  String get focusModeFloat => 'Naar balk minimaliseren';

  @override
  String get dismiss => 'Afwijzen';

  @override
  String get acceptAndResolve => 'Accepteren en oplossen';

  @override
  String reviewFatigueWarning(int minutes) {
    return 'Het lijkt erop dat je veel reviews achter elkaar doet. Neem even pauze!';
  }

  @override
  String get notificationSound => 'Meldingsgeluid';

  @override
  String get notificationSoundDescription =>
      'Geluid dat wordt afgespeeld wanneer een melding wordt weergegeven.';

  @override
  String get notificationSoundNone => 'Geen';

  @override
  String get notificationSoundPing => 'Ping';

  @override
  String get notificationSoundChime => 'Chime';

  @override
  String get notificationSoundSoftPing => 'Zachte ping';

  @override
  String get notificationSoundDing => 'Ding';

  @override
  String get notificationSoundBell => 'Bel';

  @override
  String get notificationSoundDeskBell => 'Baliebel';

  @override
  String get notificationSoundMessageLanded => 'Bericht binnen';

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
  String get notificationSoundTest => 'Testen';

  @override
  String get notificationVolume => 'Volume';

  @override
  String noPrsByUserInWorkspace(String login) {
    return 'Geen PRs van @$login in deze werkruimte';
  }

  @override
  String get usersLabel => 'Gebruikers';

  @override
  String get mergePullRequest => 'Merge pull request';

  @override
  String get forceMergePullRequest => 'Force merge pull request';

  @override
  String get bypassAndMerge => 'Negeren en samenvoegen';

  @override
  String get resolveConflicts => 'Conflicten oplossen';

  @override
  String get reviewAgain => 'Opnieuw reviewen';

  @override
  String get prRailActionsLabel => 'Acties voor pull request';

  @override
  String mergeCommitsWillBeSquashed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count commits worden gesquasht',
      one: '1 commit wordt gesquasht',
    );
    return '$_temp0';
  }

  @override
  String mergeBranchesSemantics(String head, String base) {
    return 'Voegt $head samen met $base';
  }

  @override
  String reviewFilesViewedProgress(int viewed, int total) {
    return '$viewed van $total bestanden bekeken';
  }

  @override
  String get closePullRequest => 'Close pull request';

  @override
  String get closePullRequestConfirm =>
      'Are you sure you want to close this pull request?';

  @override
  String get stackedPullRequests => 'Gestapelde pull requests';

  @override
  String partOfStack(int position, int total) {
    return 'Onderdeel van een stack ($position van $total)';
  }

  @override
  String get createStack => 'Stack maken';

  @override
  String get createStackDialogTitle => 'Pull-request-stack maken';

  @override
  String createStackDialogBody(int count) {
    return 'Deze $count pull requests worden gestapeld, van onder naar boven:';
  }

  @override
  String get createStackInvalidSelection =>
      'Selecteer minstens twee pull requests uit dezelfde repository om een stack te maken';

  @override
  String get createStackNotAChain =>
      'De geselecteerde pull requests vormen geen keten: de basisbranch van elke PR moet de head-branch van de vorige zijn';

  @override
  String get createStackAlreadyStacked =>
      'Een of meer geselecteerde pull requests zitten al in een stack';

  @override
  String get stackCreated => 'Stack gemaakt';

  @override
  String get stackCreationFailed => 'De stack kon niet worden gemaakt';

  @override
  String get squashAndMerge => 'Squash and merge';

  @override
  String get createMergeCommit => 'Create a merge commit';

  @override
  String get rebaseAndMerge => 'Rebase and merge';

  @override
  String get mergeMethod => 'Samenvoegmethode';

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
  String get markReadyForReview => 'Klaar voor review';

  @override
  String get markReadyForReviewConfirm =>
      'Deze pull request verlaat de conceptstatus. Reviewers krijgen een melding, vereiste checks gaan de merge bewaken en elke automatisering die op gereede pull requests wacht, start.';

  @override
  String get convertToDraft => 'Omzetten naar concept';

  @override
  String get convertToDraftConfirm =>
      'Deze pull request wordt weer een concept. De openstaande reviewverzoeken worden ingetrokken en hij kan niet worden samengevoegd totdat je hem opnieuw als klaar markeert.';

  @override
  String get pullRequestMarkedReady =>
      'Pull request gemarkeerd als klaar voor review';

  @override
  String get pullRequestConvertedToDraft => 'Pull request omgezet naar concept';

  @override
  String failedToMarkPrReady(String error) {
    return 'Markeren als klaar voor review mislukt: $error';
  }

  @override
  String failedToConvertPrToDraft(String error) {
    return 'Omzetten naar concept mislukt: $error';
  }

  @override
  String get checksFailing => 'Controles mislukt';

  @override
  String get reviewsPending => 'Some reviews are pending';

  @override
  String get mergeConflictsWithBase =>
      'Deze branch heeft conflicten die opgelost moeten worden';

  @override
  String get branchOutOfDateWithBase =>
      'Deze branch loopt achter op de basisbranch';

  @override
  String get mergeBlockedByBranchProtection =>
      'Branchbeveiliging blokkeert deze merge';

  @override
  String get confirm => 'Bevestigen';

  @override
  String get trustedSitesSectionTitle => 'Vertrouwde sites';

  @override
  String get trustedSitesEmpty =>
      'Geen vertrouwde sites. Voeg een domein toe om blokkeren daar uit te schakelen.';

  @override
  String get addTrustedSite => 'Vertrouwde site toevoegen';

  @override
  String get removeTrustedSite => 'Verwijderen';

  @override
  String get disableBlockingForThisSite =>
      'Blokkeren uitschakelen op deze site';

  @override
  String get enableBlockingForThisSite => 'Blokkeren inschakelen op deze site';

  @override
  String get enterDomainHint => 'bijv. voorbeeld.com';

  @override
  String get invalidDomain => 'Voer een geldig domein in (bijv. voorbeeld.com)';

  @override
  String get pageLoadTimedOut =>
      'Pagina laden duurde te lang. Herlaad of open in browser.';

  @override
  String get pipelinesScreenTitle => 'Pipelines';

  @override
  String get pipelinesScreenSubtitle =>
      'Declarative multi-step agent workflows';

  @override
  String get pipelinesRunPipeline => 'Pipeline uitvoeren';

  @override
  String get pipelineRunLauncherTitle => 'Pipeline uitvoeren';

  @override
  String get pipelineRunSubtitle =>
      'Kies een pipeline en vul de invoer in om een uitvoering te starten.';

  @override
  String get pipelineRunNoInputsBadge => 'Geen invoer';

  @override
  String pipelineRunInputsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count invoervelden',
      one: '1 invoerveld',
    );
    return '$_temp0';
  }

  @override
  String get pipelineRunNoInputs => 'Deze pipeline heeft geen invoer nodig.';

  @override
  String get pipelineRunSubmit => 'Pipeline uitvoeren';

  @override
  String get pipelineRunCouldNotStart => 'Kan de uitvoering niet starten.';

  @override
  String pipelineRunStarted(String name) {
    return '$name gestart';
  }

  @override
  String get pipelineRunEmptyTitle => 'Geen pipelines klaar om uit te voeren';

  @override
  String get pipelineRunEmptyHint =>
      'Schakel een pipeline in en zet handmatige uitvoering aan in de editor om deze hier te starten.';

  @override
  String get pipelineRunManagePipelines => 'Pipelines beheren';

  @override
  String get pipelineRunSettingsConcurrencyTitle => 'Gelijktijdigheid';

  @override
  String get pipelineRunSettingsMaxParallel => 'Max. parallelle runs';

  @override
  String get pipelineRunSettingsMaxParallelHelp =>
      'Laat leeg voor onbeperkt. Extra runs wachten in een wachtrij en starten zodra er ruimte vrijkomt.';

  @override
  String get pipelineRunSettingsMaxParallelHint => 'Onbeperkt';

  @override
  String get pipelineRunSettingsMaxParallelInvalid =>
      'Voer een geheel getal van 1 of hoger in, of laat leeg voor onbeperkt.';

  @override
  String get pipelineRunSettingsCostCap => 'Kostenlimiet per run';

  @override
  String get pipelineRunSettingsCostCapHint => 'Geen limiet';

  @override
  String get pipelineRunSettingsCostCapHelp =>
      'In dollars. Een run die die bereikt, wordt vastgehouden totdat iemand de limiet verhoogt. Laat leeg voor geen limiet.';

  @override
  String pipelineRunSettingsCostCapInvalid(String ceiling) {
    return 'Voer een bedrag boven nul in, tot $ceiling, of laat het leeg.';
  }

  @override
  String get pipelineRunSettingsInputsTitle => 'Invoer';

  @override
  String get pipelineRunSettingsAddInput => 'Invoer toevoegen';

  @override
  String get pipelineRunSettingsNoInputs => 'Nog geen invoer.';

  @override
  String get pipelineInputEditTitle => 'Invoerveld';

  @override
  String get pipelineInputKeyLabel => 'Sleutel';

  @override
  String get pipelineInputKeyHelp =>
      'Statussleutel waaronder de waarde wordt opgeslagen (bijv. repo_full_name).';

  @override
  String get pipelineInputLabelLabel => 'Label';

  @override
  String get pipelineInputTypeLabel => 'Type';

  @override
  String get pipelineInputOptionsLabel => 'Opties (door komma\'s gescheiden)';

  @override
  String get pipelineInputDefaultLabel => 'Standaardwaarde';

  @override
  String get pipelineInputPlaceholderLabel => 'Tijdelijke aanduiding';

  @override
  String get pipelineInputHelpLabel => 'Helptekst';

  @override
  String get pipelineInputRequiredLabel => 'Verplicht';

  @override
  String get pipelineInputTypeText => 'Tekst';

  @override
  String get pipelineInputTypeMultiline => 'Tekst met meerdere regels';

  @override
  String get pipelineInputTypeNumber => 'Getal';

  @override
  String get pipelineInputTypeBoolean => 'Schakelaar';

  @override
  String get pipelineInputTypeSelect => 'Selectie';

  @override
  String get pipelineRunsEmpty => 'No pipeline runs yet';

  @override
  String get pipelineRunsEmptyHint =>
      'Klik op \'Pipeline uitvoeren\' om er een te starten.';

  @override
  String get pipelinesNoSteps => 'No steps recorded yet';

  @override
  String get pipelinesNoActiveWorkspace =>
      'Selecteer een werkruimte om de pipelines te bekijken';

  @override
  String pipelinesLoadError(String error) {
    return 'Pipelines konden niet worden geladen: $error';
  }

  @override
  String pipelinesRunFailed(String error) {
    return 'Pipeline kon niet worden gestart: $error';
  }

  @override
  String get pipelineStatusPending => 'Pending';

  @override
  String get pipelineStatusQueued => 'In wachtrij';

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
    return '$completed van $total stappen';
  }

  @override
  String get pipelineStepStarted => 'Gestart';

  @override
  String get pipelineStepFinished => 'Voltooid';

  @override
  String get pipelineStepDurationLabel => 'Duur';

  @override
  String get pipelineStepError => 'Fout';

  @override
  String get pipelineStepInput => 'Invoer';

  @override
  String get pipelineStepOutput => 'Uitvoer';

  @override
  String get pipelineStepNotExecuted => 'Nog niet uitgevoerd';

  @override
  String pipelineRunFailedAtStep(String step) {
    return 'Mislukt bij $step';
  }

  @override
  String get pipelineRunTriggerManual => 'Handmatig';

  @override
  String get pipelineStepSkippedReason => 'Overgeslagen';

  @override
  String get pipelineStepPriorAttempts => 'Vorige pogingen';

  @override
  String get pipelineStepAttemptLabel => 'Poging';

  @override
  String pipelineStepAttemptN(int number) {
    return 'Poging $number';
  }

  @override
  String get pipelineStepAttemptInterrupted => 'Onderbroken';

  @override
  String get pipelineRunColumnPipeline => 'Pipeline';

  @override
  String get pipelineRunColumnDuration => 'Duur';

  @override
  String get pipelineRunQueueNext => 'Volgende';

  @override
  String pipelineRunQueuePosition(int position) {
    return '${position}e in wachtrij';
  }

  @override
  String get pipelineRunColumnStarted => 'Gestart';

  @override
  String pipelineRunRerunAgo(String time) {
    return 'Opnieuw uitgevoerd $time';
  }

  @override
  String pipelineRunAttempt(int number) {
    return 'Poging $number';
  }

  @override
  String get pipelineRunAttempts => 'Pogingen';

  @override
  String pipelineRunAttemptOf(int number, int total) {
    return 'Poging $number van $total';
  }

  @override
  String get pipelineRunLatestAttempt => 'Laatste poging';

  @override
  String pipelineRunFirstStarted(String time) {
    return 'eerste start $time';
  }

  @override
  String get pipelineRunFilterAll => 'Alle';

  @override
  String get pipelineRunFilterEmpty => 'Geen runs komen overeen met dit filter';

  @override
  String get relativeJustNow => 'zojuist';

  @override
  String relativeMinutesAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count min geleden',
      one: '1 min geleden',
    );
    return '$_temp0';
  }

  @override
  String relativeHoursAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count uur geleden',
      one: '1 uur geleden',
    );
    return '$_temp0';
  }

  @override
  String relativeDaysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dagen geleden',
      one: '1 dag geleden',
    );
    return '$_temp0';
  }

  @override
  String get pipelinesNav => 'Pipelines';

  @override
  String get pipelinesTitle => 'Pipelines';

  @override
  String get pipelinesSubtitle =>
      'Drag-and-drop-editor voor pipelines die agent-runs, controles en goedkeuringen aan elkaar koppelen.';

  @override
  String get pipelinesNew => 'Nieuwe pipeline';

  @override
  String get pipelinesEmpty =>
      'Nog geen pipelines. Maak er een om te beginnen.';

  @override
  String get pipelineBuiltInBadge => 'Ingebouwd';

  @override
  String get pipelineDuplicate => 'Dupliceren';

  @override
  String pipelineCopyName(String name) {
    return '$name (kopie)';
  }

  @override
  String get pipelineMoreActions => 'Meer acties';

  @override
  String get pipelineReadOnlyNotice =>
      'Ingebouwde pipelines zijn alleen-lezen. Dupliceer deze om wijzigingen aan te brengen.';

  @override
  String get pipelineAlwaysOn =>
      'Altijd aan. Andere functies zijn afhankelijk van deze pipeline.';

  @override
  String get pipelineTriggerLabel => 'Trigger';

  @override
  String get pipelineDeleteConfirmTitle => 'Pipeline verwijderen?';

  @override
  String pipelineDeleteConfirmBody(String name) {
    return 'Pipeline $name verwijderen? Dit kan niet ongedaan worden gemaakt.';
  }

  @override
  String get pipelineEditorSubtitle =>
      'Sleep node-types vanuit de zijbalk naar het canvas en verbind ze.';

  @override
  String get unsavedChanges => 'Niet-opgeslagen wijzigingen';

  @override
  String get nodeLibraryTitle => 'Node-bibliotheek';

  @override
  String get nodeLibraryHint =>
      'Sleep een item naar het canvas om een node toe te voegen.';

  @override
  String get editorEmptyCanvas =>
      'Sleep een node vanuit de bibliotheek om te beginnen.';

  @override
  String get pipelineWhenThisHappens => 'Wanneer dit gebeurt';

  @override
  String get pipelineDoThis => 'Doe dit';

  @override
  String get pipelineTidyUp => 'Lay-out opruimen';

  @override
  String get pipelineEditorHint =>
      'Sleep stappen om te schikken · sleep een handvat om te verbinden';

  @override
  String get pipelineRemoveConnection => 'Verbinding verwijderen';

  @override
  String get pipelineDragToConnect => 'Sleep om te verbinden';

  @override
  String get pipelineNewDefaultName => 'Nieuwe pipeline';

  @override
  String get nodeCategoryTriggers => 'Triggers';

  @override
  String get triggerEventWebhook => 'Webhook';

  @override
  String get pipelineAddTrigger => 'Trigger toevoegen';

  @override
  String get nodeConfigTitle => 'Node-configuratie';

  @override
  String get nodeConfigLabel => 'Label';

  @override
  String get nodeSectionSubPipeline => 'Subpipeline';

  @override
  String get nodeConfigCallPipeline => 'Uit te voeren pipeline';

  @override
  String get nodeConfigCallPipelineHint => 'Kies een pipeline…';

  @override
  String get nodeConfigCallPipelineMissing =>
      'Deze stap heeft een pipeline nodig om uit te voeren.';

  @override
  String get nodeConfigCallNoPipeline => 'Geen pipeline gekozen';

  @override
  String get nodeConfigCallInputsHelp =>
      'Waarmee de pipeline begint. Schrijf een waarde, of een placeholder tussen dubbele accolades om er een uit deze run door te geven. Een placeholder alleen geeft de waarde ongewijzigd door, dus een lijst blijft een lijst. Deze gaan voor op invoersleutels met dezelfde naam.';

  @override
  String get nodeConfigCallInputName => 'Invoernaam';

  @override
  String get nodeConfigCallInputValue => 'Waarde';

  @override
  String get pipelineNodeSectionPrompt => 'Prompttekst';

  @override
  String get pipelineAgentsSection => 'Agents';

  @override
  String get pipelineAgentsNoneLinked =>
      'Geen Agent-node gekoppeld. Sleep vanaf de poort van een Agent-node naar de onderrand van deze node om er een te koppelen.';

  @override
  String pipelineAgentsResolved(String model, String skills) {
    return 'Voert uit met: $model · $skills';
  }

  @override
  String get pipelineAgentModelWorkspaceDefault =>
      'standaardmodel van de werkruimte';

  @override
  String get pipelineAgentModelUnsetDefault =>
      'Standaardmodel van de werkruimte';

  @override
  String get pipelineAgentModelUnsetLinked => 'Model van de gekoppelde agents';

  @override
  String get pipelineAgentSkillsAllShort => 'alle skills';

  @override
  String pipelineAgentSkillsSome(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count skills',
      one: '1 skill',
      zero: 'geen skills',
    );
    return '$_temp0';
  }

  @override
  String get pipelineAgentDefineHere => 'Hier definiëren';

  @override
  String get pipelineAgentDefineHereHelp =>
      'Werkt bovenop de gekoppelde Agent-nodes: de prompt komt na die van hen, het model wint en de skills komen bij hun skills.';

  @override
  String get pipelineAgentsNotAnAgent => 'Geen Agent-node van deze pipeline';

  @override
  String get pipelineAgentsMoveUp => 'Omhoog';

  @override
  String get pipelineAgentsMoveDown => 'Omlaag';

  @override
  String get pipelineAgentsOpen => 'Node tonen';

  @override
  String get pipelineAgentsUnlink => 'Ontkoppelen';

  @override
  String get pipelineAgentNodeTitle => 'Agent';

  @override
  String get pipelineAgentEyebrow => 'Agent';

  @override
  String get pipelineAgentDragToLink =>
      'Sleep naar een node om deze agent te koppelen';

  @override
  String pipelineAgentTileSemantics(String name) {
    return 'Agent-node $name';
  }

  @override
  String pipelineAgentTileSubtitle(String model, String skills) {
    return '$model · $skills';
  }

  @override
  String get pipelineAgentUsedBy => 'Gekoppeld aan';

  @override
  String get pipelineAgentUsedByNone => 'Nog geen node draait deze agent.';

  @override
  String get pipelineAgentName => 'Naam';

  @override
  String get pipelineAgentNameHint => 'Reviewer';

  @override
  String get pipelineAgentPrompt => 'Instructies';

  @override
  String get pipelineAgentPromptHelp =>
      'Wie de agent is en hoe die werkt. Dit komt vóór de prompt van elke node die hem draait.';

  @override
  String get pipelineAgentPromptHint =>
      'Je beoordeelt pull requests op correctheid en beveiliging.';

  @override
  String get pipelineAgentModel => 'Model';

  @override
  String get pipelineAgentSkills => 'Skills';

  @override
  String get pipelineAgentSkillsAll => 'Alle skills aanbieden';

  @override
  String get pipelineAgentSkillsAllHelp =>
      'Omvat skills die later worden toegevoegd.';

  @override
  String get pipelineAgentSkillsSearch => 'Skills zoeken';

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
      other: '$selectedString van $totalString gekozen',
      one: '$selectedString van 1 gekozen',
    );
    return '$_temp0';
  }

  @override
  String get pipelineAgentSkillsSelectAll => 'Alles selecteren';

  @override
  String get pipelineAgentSkillsSelectNone => 'Niets selecteren';

  @override
  String get pipelineAgentSkillsWorkspaceGroup => 'Werkruimte';

  @override
  String get pipelineAgentSkillsWorkspaceEmpty =>
      'Er zijn geen skills van de werkruimte geïnstalleerd.';

  @override
  String get pipelineAgentSkillsMissingGroup => 'Niet meer beschikbaar';

  @override
  String get pipelineIssueAgentMissing =>
      'Deze node draait een agent maar noemt er geen. Koppel een Agent-node of definieer hier een.';

  @override
  String pipelineIssueAgentRefInvalid(String name) {
    return 'Koppelt “$name”, dat geen Agent-node van deze pipeline is.';
  }

  @override
  String get pipelineIssueAgentNodeEmpty =>
      'Deze Agent-node definieert niets. Geef hem instructies, een model of skills.';

  @override
  String get pipelineIssueAgentNodeUnlinked =>
      'Geen node draait deze agent. Koppel hem aan een node die een agent draait, of verwijder hem.';

  @override
  String get pipelineIssueAgentLinkMisplaced =>
      'Deze node draait geen agent, dus hij kan er geen koppelen of definiëren.';

  @override
  String get pipelineIssueAgentNodeWired =>
      'Een Agent-node draait nooit in de flow. Koppel hem aan de agent-invoer van een node in plaats van hem te bedraden.';

  @override
  String pipelineIssueAgentSkillInvalid(String ref) {
    return '“$ref” is geen skillverwijzing.';
  }

  @override
  String get pipelineIssueAgentModelIncomplete =>
      'Kies het model en de provider samen.';

  @override
  String get pipelineIssueError => 'Fout';

  @override
  String get pipelineIssueWarning => 'Waarschuwing';

  @override
  String pipelineIssuesBlocking(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nodes om te repareren',
      one: '1 node om te repareren',
    );
    return '$_temp0';
  }

  @override
  String pipelineIssuesWarnings(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nodes om te controleren',
      one: '1 node om te controleren',
    );
    return '$_temp0';
  }

  @override
  String modelFieldOption(String name, String lane) {
    return '$name · $lane';
  }

  @override
  String modelFieldUnavailable(String ref) {
    return '$ref (niet beschikbaar)';
  }

  @override
  String get modelFieldLabel => 'Model';

  @override
  String get nodeSectionGoal => 'Budget en contract';

  @override
  String get nodeSectionData => 'Invoer en uitvoer';

  @override
  String get nodeSectionFlow => 'Wanneer het start';

  @override
  String get nodeSectionFailure => 'Time-out en nieuwe pogingen';

  @override
  String get nodeSectionOutputRules => 'Uitvoerregels';

  @override
  String get nodeSectionRetention => 'Bewaartermijn';

  @override
  String get nodeSectionFilter => 'Filter';

  @override
  String get triggerSectionTiming => 'Timing';

  @override
  String get triggerSectionEndpoint => 'Endpoint';

  @override
  String nodeSectionSetCount(int count) {
    return '$count ingesteld';
  }

  @override
  String get nodeConfigStartWhen => 'Start wanneer';

  @override
  String get nodeConfigStartWhenAny => 'Zodra één inkomende stap eindigt';

  @override
  String get nodeConfigStartWhenAll => 'Alle inkomende stappen zijn afgerond';

  @override
  String nodeConfigRoomFromNode(String node) {
    return 'Geopend door $node';
  }

  @override
  String get nodeConfigRoomHint => 'Kies een ruimte…';

  @override
  String get nodeConfigRoomHelp =>
      'Waar de agents van deze node werken: de ruimte die een Open conversation-node voor de run opent, of een bestaande ruimte.';

  @override
  String get nodeConfigRoomMissing =>
      'Deze node heeft een ruimte nodig. Voeg hiervoor een Open conversation-node toe, of kies een bestaande ruimte.';

  @override
  String get nodeSectionNotification => 'Melding';

  @override
  String get nodeConfigNotifyTitle => 'Titel';

  @override
  String get nodeConfigNotifyTitleHint => 'Pipeline voltooid';

  @override
  String get nodeConfigNotifyMessage => 'Bericht';

  @override
  String get nodeSectionLoop => 'Lus';

  @override
  String get nodeConfigLoopList => 'Lijst om over te lopen';

  @override
  String get nodeConfigLoopListHelp =>
      'De state-sleutel die de lijst bevat. De node voert zijn agent één keer per item uit.';

  @override
  String get nodeConfigLoopItem => 'Itemnaam';

  @override
  String get nodeConfigLoopItemHelp =>
      'Hoe elk item heet in de prompt, als placeholder met dubbele accolades. Laat leeg om item te gebruiken.';

  @override
  String get nodeConfigInputKeys => 'Invoersleutels (door komma\'s gescheiden)';

  @override
  String get nodeConfigInputKeysHelp =>
      'State-sleutels die deze node gebruikt. Gebruikt voor placeholder-substitutie in de prompt.';

  @override
  String get nodeConfigRepos => 'Te klonen repositories';

  @override
  String get nodeConfigReposHelp =>
      'Repositories die worden gekloond en geïndexeerd wanneer deze node zijn conversatie start. Alles selecteren kloont ze allemaal (de standaard).';

  @override
  String get nodeConfigRepoBranchHint => 'Branch (standaard)';

  @override
  String get nodeConfigRepoBranchHelp =>
      'De branch waarvan elke kopie wordt afgetakt. Laat leeg voor de standaardbranch van de repo — de werkkopie krijgt een eigen branch, dus niets wat een agent commit belandt op deze.';

  @override
  String nodeConfigReposDynamic(String entries) {
    return 'Dynamische items behouden: $entries';
  }

  @override
  String get nodeConfigCreateConversation => 'Er een gesprek in openen';

  @override
  String get nodeConfigCreateConversationHelp =>
      'Laat dit uit wanneer er meerdere agentknooppunten volgen — elk opent zijn eigen benoemde stroom. Zet het aan wanneer er één agentknooppunt volgt, zodat de ruimte er nooit een gesprek zonder titel naast toont.';

  @override
  String get nodeConfigConversationTitle => 'Naam van het gesprek';

  @override
  String get nodeConfigConversationTitleHelp =>
      'Geef het agentknooppunt stroomafwaarts dezelfde naam en beide werken in één stroom. Standaard het label van het knooppunt.';

  @override
  String get nodeConfigSpaceName => 'Naam van de ruimte';

  @override
  String get nodeConfigSpaceNameHelp =>
      'Hoe de ruimte heet die deze node opent. Ondersteunt dezelfde statusplaatshouders als een prompt. Laat leeg om het label van de node te gebruiken.';

  @override
  String get nodeConfigSpaceNameHint => 'Beoordeling van pr_number';

  @override
  String get nodeConfigStreamTitle => 'Naam van het gesprek';

  @override
  String get nodeConfigStreamTitleHelp =>
      'De benoemde stroom waarin de agent van deze node in de ruimte werkt. Ondersteunt dezelfde statusplaatshouders als een prompt. Blijft dit leeg, dan belandt de beurt in het vaste gesprek van de ruimte, waar een fan-out elke agent door elkaar weeft.';

  @override
  String get nodeConfigConversationTitleHint => 'Architectuuranalyse';

  @override
  String get nodeConfigOutputKey => 'Uitvoersleutel';

  @override
  String nodeConfigOutputKeyHelp(String reference) {
    return 'Latere stappen lezen het als $reference.';
  }

  @override
  String get variableInsert => 'Variabele invoegen';

  @override
  String get variableNoMatch => 'Geen variabele komt overeen';

  @override
  String get variableSourceStep => 'Stapuitvoer';

  @override
  String get variableSourceInput => 'Invoer van de run';

  @override
  String get variableSourceTrigger => 'Trigger';

  @override
  String get variableSourceRun => 'Elke run';

  @override
  String get variableSourceLoop => 'Deze loop';

  @override
  String variableFromStep(String step) {
    return 'Geschreven door de stap $step';
  }

  @override
  String variableFromTrigger(String trigger) {
    return 'Verzonden door de trigger $trigger';
  }

  @override
  String get variableFromTriggerAny => 'Verzonden door de trigger';

  @override
  String variableFromInput(String input) {
    return 'De run-invoer $input, ingevuld voor een handmatige run';
  }

  @override
  String get variableFromRun => 'Ingesteld voor elke run';

  @override
  String get variableFromLoop => 'Het item waar deze loop mee bezig is';

  @override
  String get variableMayBeMissing =>
      'Niet elke run heeft deze. Hij wordt als leeg gelezen als hij ontbreekt.';

  @override
  String get variableUnknown =>
      'Niets vóór deze stap levert deze. Hij wordt als leeg gelezen.';

  @override
  String get variableUnverified =>
      'Niet vermeld voor deze stap. Hij wordt als leeg gelezen, tenzij de trigger hem verzendt.';

  @override
  String variableNotUpstream(String step) {
    return 'De stap $step schrijft hem, maar draait niet vóór deze stap. Verbind die stap stroomopwaarts.';
  }

  @override
  String variableFieldWarning(String names) {
    return 'Hier niet beschikbaar: $names';
  }

  @override
  String get variableTypeText => 'Tekst';

  @override
  String get variableTypeNumber => 'Getal';

  @override
  String get variableTypeBoolean => 'Waar of onwaar';

  @override
  String get variableTypeList => 'Lijst';

  @override
  String get variableTypeObject => 'Object';

  @override
  String get nodeConfigPrompt => 'Prompt-template';

  @override
  String get nodeConfigPromptHelp =>
      'Gebruik placeholders met dubbele accolades om waarden uit de state in te voegen op runtime.';

  @override
  String get nodeConfigScript => 'Bash-script';

  @override
  String get nodeConfigScriptHelp =>
      'Uitgevoerd met bash -c in de sandbox van het besturingssysteem. GH_TOKEN en GITHUB_TOKEN bevatten een alleen-lezen token voor de gekoppelde repository. Placeholders worden vóór uitvoering tussen aanhalingstekens gezet en vervangen.';

  @override
  String nodeConfigRouteKeyFrom(String source) {
    return 'Routesleutel van $source';
  }

  @override
  String get conditionSectionTitle => 'Voorwaarde';

  @override
  String get conditionMode => 'Modus';

  @override
  String get conditionModeFilesAny => 'Bestand(en) aanwezig — een';

  @override
  String get conditionModeFilesAll => 'Bestanden aanwezig — alle';

  @override
  String get conditionModeComparison => 'Vergelijking';

  @override
  String get conditionModeSwitch => 'Schakelaar';

  @override
  String get conditionFilePaths => 'Bestandspaden';

  @override
  String get conditionFilePathsAnyHelp =>
      'Eén pad per regel, relatief aan de basismap. Geeft true als er een bestaat.';

  @override
  String get conditionFilePathsAllHelp =>
      'Eén pad per regel, relatief aan de basismap. Geeft true alleen als alle bestaan.';

  @override
  String get conditionBaseKey => 'Sleutel van de basismap';

  @override
  String get conditionBaseKeyHelp =>
      'Statussleutel met de map waartegen paden worden opgelost (standaard repo_local_path).';

  @override
  String get conditionRecursive => 'Submappen doorzoeken';

  @override
  String get conditionNegate => 'Omkeren: true als ontbreekt';

  @override
  String get conditionLeft => 'Linkerwaarde';

  @override
  String get conditionOperator => 'Operator';

  @override
  String get conditionRight => 'Rechterwaarde';

  @override
  String get conditionSwitchKey => 'Schakelen op statussleutel';

  @override
  String get conditionCases => 'Gevallen (door komma\'s gescheiden)';

  @override
  String get conditionCasesHelp =>
      'Routesleutels om met de waarde te vergelijken, op volgorde.';

  @override
  String get conditionDefaultCase => 'Standaardgeval';

  @override
  String get triggerManualHelp =>
      'Toon op de uitvoerpagina en start handmatig.';

  @override
  String get triggerKindSchedule => 'Volgens een schema';

  @override
  String get triggerScheduleExprLabel => 'Planning (cron of every:seconden)';

  @override
  String get triggerTimezoneLabel => 'Tijdzone (optioneel)';

  @override
  String get triggerCatchUpLabel => 'Bij gemiste uitvoeringen';

  @override
  String get triggerCatchUpRunOnce => 'Eén keer uitvoeren';

  @override
  String get triggerCatchUpSkip => 'Overslaan';

  @override
  String get syncHealthTitle => 'Synchronisatiestatus';

  @override
  String get syncHealthNeverSynced => 'Nooit gesynchroniseerd';

  @override
  String get syncOutcomeOk => 'Gesynchroniseerd';

  @override
  String get syncOutcomeFailed => 'Mislukt';

  @override
  String get syncOutcomeSkipped => 'Overgeslagen';

  @override
  String syncHealthFailedStreak(int count) {
    return '$count opeenvolgende fouten';
  }

  @override
  String get triggerWebhookHelp =>
      'Er wordt een ondertekende webhook-URL gegenereerd. Externe systemen sturen een POST om deze pipeline te starten.';

  @override
  String get triggerWebhookPathLabel => 'Webhookpad';

  @override
  String get triggerMatchStatusLabel => 'Alleen wanneer de status is';

  @override
  String get triggerSummaryNone => 'Geen triggers';

  @override
  String triggerEverySeconds(int seconds) {
    return 'Elke ${seconds}s';
  }

  @override
  String get triggerEventManual => 'Handmatige uitvoering';

  @override
  String get triggerEventSchedule => 'Schema';

  @override
  String get triggerEventPrStatusChanged => 'PR-status gewijzigd';

  @override
  String get triggerEventExternalPr => 'Externe PR geopend';

  @override
  String get triggerEventPrPublished => 'PR gepubliceerd';

  @override
  String get triggerEventPrMerged => 'PR samengevoegd';

  @override
  String get triggerEventRepoAdded => 'Repository toegevoegd';

  @override
  String get triggerEventCodeGraphWatch => 'Bestandswijziging';

  @override
  String pipelineRunCauseChangedFiles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count gewijzigde bestanden',
      one: '1 gewijzigd bestand',
    );
    return '$_temp0';
  }

  @override
  String pipelineRunCauseMorePaths(int count) {
    return '+$count meer';
  }

  @override
  String get pipelineRunCauseRescan => 'Gewijzigd op schijf';

  @override
  String get pipelineRunCauseInitial => 'Eerste indexering van deze werkkopie';

  @override
  String get triggerEventMessageReceived => 'Bericht ontvangen';

  @override
  String get triggerEventTicketCompleted => 'Taak voltooid';

  @override
  String get triggerEventTicketFailed => 'Taak mislukt';

  @override
  String get triggerEventTicketCancelled => 'Taak geannuleerd';

  @override
  String get triggerEventBudgetCrossed => 'Budgetdrempel overschreden';

  @override
  String get nodeLibrarySearchHint => 'Knooppunten zoeken';

  @override
  String get nodeLibraryNoMatches => 'Geen overeenkomende knooppunten';

  @override
  String get nodeCategoryFlow => 'Flow en logica';

  @override
  String get nodeCategoryPr => 'PR-review';

  @override
  String get nodeCategoryAgents => 'Agents';

  @override
  String get nodeCategoryMessaging => 'Berichten';

  @override
  String get nodeCategoryCode => 'Code';

  @override
  String get triggerDisabledTag => 'uit';

  @override
  String get pipelineInputTypeRepo => 'Repository';

  @override
  String get pipelineRunNoRepos => 'Nog geen repository\'s in deze werkruimte.';

  @override
  String get ticketingProvider => 'Ticketingprovider';

  @override
  String get connectGitHubAndTicketing =>
      'Verbind een codehost zodat Control Center je pull requests, issues en reviews kan lezen. Gegevens staan op je server, nooit op deze machine.';

  @override
  String get triggerEventTicketAssigned => 'Ticket toegewezen';

  @override
  String get triggerEventTicketCreated => 'Ticket aangemaakt';

  @override
  String get triggerEventTicketStatusChanged => 'Ticketstatus gewijzigd';

  @override
  String get triggerEventMeetingRecordingStopped => 'Vergaderopname gestopt';

  @override
  String get triggerEventSkillUpdated => 'Vaardigheid bijgewerkt';

  @override
  String get triggerEventSpaceDeleted => 'Ruimte verwijderd';

  @override
  String get triggerEventSpaceArchived => 'Ruimte gearchiveerd';

  @override
  String get triggerEventSpaceProvisioningChanged =>
      'Inrichting van ruimte gewijzigd';

  @override
  String get triggerEventPrHeadChanged => 'PR-head gewijzigd';

  @override
  String get triggerEventEnvironmentStatusChanged =>
      'Omgevingsstatus gewijzigd';

  @override
  String get triggerEventEnvironmentReady => 'Omgeving gereed';

  @override
  String get triggerEventEnvironmentDestroyed => 'Omgeving verwijderd';

  @override
  String get triggerEventEnvironmentProcessExited =>
      'Omgevingsproces beëindigd';

  @override
  String get triggerExternalPrHelp =>
      'Een pull request geopend op de codehost, niet vanuit Control Center.';

  @override
  String get triggerPrPublishedHelp =>
      'Een pull request geopend vanuit Control Center of door een agent.';

  @override
  String get triggerPrStatusChangedHelp =>
      'Samengevoegd, gesloten, geopend, heropend of goedgekeurd. Filter op status in de inspector.';

  @override
  String get triggerPrMergedHelp =>
      'Alleen wanneer de pull request wordt samengevoegd, niet bij sluiten of heropenen.';

  @override
  String get triggerRepoAddedHelp =>
      'Een repository wordt gekoppeld aan deze werkruimte.';

  @override
  String get triggerCodeGraphWatchHelp =>
      'Een bestand in een gekoppelde repository verandert op schijf.';

  @override
  String get triggerMessageReceivedHelp =>
      'Er komt een nieuw bericht binnen in een ruimte.';

  @override
  String get triggerTicketCreatedHelp =>
      'Er wordt een ticket aangemaakt in deze werkruimte.';

  @override
  String get triggerTicketStatusChangedHelp => 'Een ticket wisselt van status.';

  @override
  String get triggerTicketCompletedHelp =>
      'Een ticket wordt succesvol afgerond.';

  @override
  String get triggerTicketFailedHelp =>
      'Een agentrun is mislukt en het ticket wordt als mislukt gemarkeerd.';

  @override
  String get triggerTicketCancelledHelp =>
      'Een ticket wordt geannuleerd en gaat niet verder.';

  @override
  String get triggerBudgetCrossedHelp =>
      'Een uitgavenlimiet van de werkruimte wordt overschreden.';

  @override
  String get triggerTicketAssignedHelp =>
      'Een ticket wordt toegewezen aan een persoon, agent of team.';

  @override
  String get triggerMeetingRecordingStoppedHelp =>
      'Een vergaderopname eindigt.';

  @override
  String get triggerSkillUpdatedHelp =>
      'Een vaardigheid wordt geïnstalleerd of bijgewerkt.';

  @override
  String get triggerSpaceDeletedHelp => 'Een gespreksruimte wordt verwijderd.';

  @override
  String get triggerSpaceArchivedHelp =>
      'Een gespreksruimte wordt gearchiveerd.';

  @override
  String get triggerSpaceProvisioningChangedHelp =>
      'Het inrichten van de worktrees van een ruimte begint, eindigt of mislukt.';

  @override
  String get triggerPrHeadChangedHelp =>
      'Er worden nieuwe commits naar een open pull request gepusht.';

  @override
  String get triggerEnvironmentStatusChangedHelp =>
      'Een ruimteomgeving krijgt een nieuwe status.';

  @override
  String get triggerEnvironmentReadyHelp =>
      'Een ruimteomgeving is gestart en klaar voor gebruik.';

  @override
  String get triggerEnvironmentDestroyedHelp =>
      'Een ruimteomgeving wordt afgebroken.';

  @override
  String get triggerEnvironmentProcessExitedHelp =>
      'Een proces dat door een omgeving wordt uitgevoerd, stopt.';

  @override
  String get navTickets => 'Tickets';

  @override
  String get ticketsTitle => 'Tickets';

  @override
  String get newTicket => 'Nieuw ticket';

  @override
  String get noTicketsYet => 'Nog geen tickets';

  @override
  String get addCollaborator => 'Medewerker toevoegen';

  @override
  String get noCollaborators => 'Nog geen medewerkers';

  @override
  String get linkedPullRequests => 'Gekoppelde pull requests';

  @override
  String get noLinkedPullRequests => 'Nog geen gekoppelde pull requests';

  @override
  String get stopAgent => 'Agent stoppen';

  @override
  String get ticketProperties => 'Eigenschappen';

  @override
  String get ticketTabIssue => 'Ticket';

  @override
  String get ticketSelectPrompt =>
      'Selecteer een ticket om de details te bekijken';

  @override
  String get unassigned => 'Niet toegewezen';

  @override
  String get ticketStatusBacklog => 'Backlog';

  @override
  String get ticketStatusOpen => 'Te doen';

  @override
  String get ticketStatusInProgress => 'Bezig';

  @override
  String get ticketStatusInReview => 'In review';

  @override
  String get ticketStatusDone => 'Klaar';

  @override
  String get ticketStatusBlocked => 'Geblokkeerd';

  @override
  String get ticketStatusFailed => 'Mislukt';

  @override
  String get ticketStatusCancelled => 'Geannuleerd';

  @override
  String get notificationTicketAssigned => 'Ticket toegewezen';

  @override
  String get notificationTicketStatusChanged => 'Ticketstatus gewijzigd';

  @override
  String get priority => 'Prioriteit';

  @override
  String get status => 'Status';

  @override
  String get assignee => 'Toegewezen aan';

  @override
  String get labels => 'Labels';

  @override
  String get noLabelsYet => 'Nog geen labels';

  @override
  String get clearLabels => 'Labels wissen';

  @override
  String get pipelineStepAgentActivity => 'Agentactiviteit';

  @override
  String get runStatusCompleted => 'Voltooid';

  @override
  String get runStatusQueued => 'In wachtrij';

  @override
  String get ticketDescription => 'Beschrijving';

  @override
  String get ticketPriorityNone => 'Geen';

  @override
  String get ticketPriorityUrgent => 'Urgent';

  @override
  String get ticketPriorityHigh => 'Hoog';

  @override
  String get ticketPriorityMedium => 'Gemiddeld';

  @override
  String get ticketPriorityLow => 'Laag';

  @override
  String get ticketViewList => 'Lijst';

  @override
  String get ticketViewBoard => 'Bord';

  @override
  String get ticketTitlePlaceholder => 'Tickettitel';

  @override
  String get ticketDescriptionPlaceholder => 'Beschrijving toevoegen…';

  @override
  String get createMore => 'Meer aanmaken';

  @override
  String selectedCount(int count) {
    return '$count geselecteerd';
  }

  @override
  String get clearSelection => 'Selectie wissen';

  @override
  String get bulkDeleteTitle => 'Tickets verwijderen';

  @override
  String bulkDeleteMessage(int count) {
    return '$count geselecteerde tickets verwijderen? Dit kan niet ongedaan worden gemaakt.';
  }

  @override
  String get assignTo => 'Toewijzen aan…';

  @override
  String get notificationsTitle => 'Meldingen';

  @override
  String get notificationsTooltip => 'Meldingen';

  @override
  String get notificationsEmpty => 'Je bent helemaal bij';

  @override
  String notificationsUnreadCount(int count) {
    return '$count ongelezen';
  }

  @override
  String get notificationsMarkRead => 'Markeren als gelezen';

  @override
  String get notificationsMarkUnread => 'Markeren als ongelezen';

  @override
  String get notificationsEntryActions => 'Meldingsacties';

  @override
  String get markAllRead => 'Alles als gelezen markeren';

  @override
  String get noWorkspace => 'Geen werkruimte';

  @override
  String get selectWorkspace => 'Selecteer een werkruimte';

  @override
  String get navMemory => 'Geheugen';

  @override
  String get memoryTabFacts => 'Feiten';

  @override
  String get memoryTabPolicies => 'Beleid';

  @override
  String get memoryGraphShowFacts => 'Feiten tonen';

  @override
  String get memoryGraphHideFacts => 'Feiten verbergen';

  @override
  String get memoryGraphExpandAll => 'Alle feiten tonen';

  @override
  String get memoryGraphCollapseAll => 'Alle feiten verbergen';

  @override
  String get memoryTabGraph => 'Kennisgrafiek';

  @override
  String get memoryNoWorkspace =>
      'Selecteer een werkruimte om het geheugen te bekijken.';

  @override
  String get searchArticles => 'Artikelen zoeken';

  @override
  String get filterAll => 'Alle';

  @override
  String get filterUnread => 'Ongelezen';

  @override
  String get filterSaved => 'Opgeslagen';

  @override
  String get saveArticle => 'Artikel opslaan';

  @override
  String get removeFromSaved => 'Verwijderen uit opgeslagen';

  @override
  String get filterBySource => 'Filteren op bron';

  @override
  String get viewAsList => 'Lijstweergave';

  @override
  String get viewAsGrid => 'Rasterweergave';

  @override
  String get noMatchingArticles => 'Geen overeenkomende artikelen';

  @override
  String get noMatchingArticlesBody =>
      'Probeer een andere zoekopdracht of bronfilter.';

  @override
  String get allCaughtUp => 'Helemaal bij';

  @override
  String get allCaughtUpBody => 'Geen ongelezen artikelen — kom later terug.';

  @override
  String get openArticlesInAppDescription =>
      'Links openen in de ingebouwde lezer in plaats van je standaardbrowser.';

  @override
  String get blockAdsTrackersDescription =>
      'Advertenties, trackers en cookiebanners verwijderen uit artikelen die je in de lezer opent.';

  @override
  String get agentQuestionHeader => 'Vraag voor jou';

  @override
  String get agentQuestionAnsweredLabel => 'Beantwoord';

  @override
  String get agentQuestionFreeformHint => 'Typ je antwoord…';

  @override
  String agentQuestionProgress(int index, int count) {
    return 'Vraag $index van $count';
  }

  @override
  String get agentQuestionSkip => 'Overslaan';

  @override
  String get agentQuestionSkippedLabel => 'Overgeslagen';

  @override
  String get agentQuestionTimedOutLabel => 'Tijd verstreken';

  @override
  String get agentQuestionTimeLeft => 'Resterende tijd om te antwoorden';

  @override
  String get agentQuestionFreeformOptionHint =>
      'Beschrijf het in je eigen woorden…';

  @override
  String get reviewRequested => 'Review aangevraagd';

  @override
  String get noRepositoriesConfigured => 'Geen repository\'s geconfigureerd';

  @override
  String openedAgo(String age) {
    return 'Geopend $age';
  }

  @override
  String prTimelineOpened(String author) {
    return '$author heeft deze pull request geopend';
  }

  @override
  String prTimelineOpenedWithCommits(String author, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count commits',
      one: '1 commit',
    );
    return '$author heeft deze pull request geopend met $_temp0';
  }

  @override
  String prTimelineRequestedReview(String actor, String reviewers) {
    return '$actor heeft review aangevraagd van $reviewers';
  }

  @override
  String prTimelineRemovedReviewRequest(String actor, String reviewers) {
    return '$actor heeft het reviewverzoek voor $reviewers verwijderd';
  }

  @override
  String prTimelineRequestedAndRemovedReview(
    String actor,
    String requested,
    String removed,
  ) {
    return '$actor heeft review aangevraagd van $requested en het reviewverzoek voor $removed verwijderd';
  }

  @override
  String prTimelineAddedLabels(String actor, String labels, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'labels',
      one: 'label',
    );
    return '$actor heeft het $labels $_temp0 toegevoegd';
  }

  @override
  String prTimelineRemovedLabels(String actor, String labels, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'labels',
      one: 'label',
    );
    return '$actor heeft het $labels $_temp0 verwijderd';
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
    return '$actor heeft het $added $_temp0 toegevoegd en het $removed $_temp1 verwijderd';
  }

  @override
  String prTimelineCommitted(String author) {
    return '$author heeft gecommit';
  }

  @override
  String prTimelinePushedCommits(String author, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count commits',
      one: '1 commit',
    );
    return '$author heeft $_temp0 gepusht';
  }

  @override
  String prTimelineApproved(String author) {
    return '$author heeft deze wijzigingen goedgekeurd';
  }

  @override
  String prTimelineChangesRequested(String author) {
    return '$author heeft wijzigingen aangevraagd';
  }

  @override
  String prTimelineApprovedWithComments(String author, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count opmerkingen',
      one: '1 opmerking',
    );
    return '$author heeft deze wijzigingen goedgekeurd en $_temp0 achtergelaten';
  }

  @override
  String prTimelineChangesRequestedWithComments(String author, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count opmerkingen',
      one: '1 opmerking',
    );
    return '$author heeft wijzigingen aangevraagd en $_temp0 achtergelaten';
  }

  @override
  String prTimelineReviewedWithComments(String author, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count opmerkingen',
      one: '1 opmerking',
    );
    return '$author heeft een review achtergelaten met $_temp0';
  }

  @override
  String prTimelineReviewed(String author) {
    return '$author heeft een review achtergelaten';
  }

  @override
  String get prTimelineSomeone => 'Iemand';

  @override
  String get prHiddenCommentAbuse => 'Deze reactie is gemarkeerd als misbruik.';

  @override
  String get prHiddenCommentOffTopic =>
      'Deze reactie is gemarkeerd als off-topic.';

  @override
  String get prHiddenCommentOutdated =>
      'Deze reactie is gemarkeerd als verouderd.';

  @override
  String get prHiddenCommentResolved =>
      'Deze reactie is gemarkeerd als opgelost.';

  @override
  String get prHiddenCommentDuplicate =>
      'Deze reactie is gemarkeerd als duplicaat.';

  @override
  String get prHiddenCommentSpam => 'Deze reactie is gemarkeerd als spam.';

  @override
  String get prHiddenCommentLowQuality =>
      'Deze reactie is gemarkeerd als van lage kwaliteit.';

  @override
  String get prHiddenCommentOther =>
      'Deze reactie is gemarkeerd als verborgen.';

  @override
  String get prHiddenCommentShow => 'Reactie tonen';

  @override
  String get prHiddenCommentHide => 'Reactie verbergen';

  @override
  String updatedAgo(String age) {
    return 'Bijgewerkt $age';
  }

  @override
  String get checksPassing => 'Controles geslaagd';

  @override
  String get checksRunning => 'Controles bezig';

  @override
  String get needsYourReview => 'Vereist jouw review';

  @override
  String get checks => 'Controles';

  @override
  String get noReviewersAssigned => 'Geen reviewers toegewezen';

  @override
  String get noAssignees => 'Geen toegewezen personen';

  @override
  String get loadingEllipsis => 'Laden…';

  @override
  String get loadingChecks => 'Controles laden…';

  @override
  String get noChecksYet => 'Nog geen controles uitgevoerd';

  @override
  String get noChangesToReview => 'Geen wijzigingen om te beoordelen';

  @override
  String prChecksCountFailed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mislukt',
      one: '1 mislukt',
    );
    return '$_temp0';
  }

  @override
  String prChecksCountRunning(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bezig',
      one: '1 bezig',
    );
    return '$_temp0';
  }

  @override
  String prChecksCountSkipped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count overgeslagen',
      one: '1 overgeslagen',
    );
    return '$_temp0';
  }

  @override
  String prChecksCountCancelled(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count geannuleerd',
      one: '1 geannuleerd',
    );
    return '$_temp0';
  }

  @override
  String prChecksCountNeutral(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count neutraal',
      one: '1 neutraal',
    );
    return '$_temp0';
  }

  @override
  String prChecksCountPassed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count geslaagd',
      one: '1 geslaagd',
    );
    return '$_temp0';
  }

  @override
  String get prChecksOpenActions => 'Alle controles openen';

  @override
  String get prChecksFixWithAgent => 'Alles oplossen met agent';

  @override
  String prChecksMoreFailed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mislukte controles meer',
      one: '1 mislukte controle meer',
    );
    return '$_temp0';
  }

  @override
  String get prCheckConclusionTimedOut => 'Time-out';

  @override
  String get prCheckConclusionActionRequired => 'Actie vereist';

  @override
  String get prCheckRerun => 'Opnieuw uitvoeren';

  @override
  String prCheckRerunNamed(String name) {
    return '$name opnieuw uitvoeren';
  }

  @override
  String prCheckRerunFailed(String name) {
    return '$name kon niet opnieuw worden uitgevoerd';
  }

  @override
  String get prCheckRerunNotRerunnable =>
      'Deze controle kan hier niet opnieuw worden uitgevoerd. Dat kan alleen voor een mislukte of geannuleerde GitHub Actions-job van de laatste commit.';

  @override
  String get prCheckRerunForbidden =>
      'GitHub heeft het opnieuw uitvoeren niet toegestaan. Je hebt schrijftoegang tot de repository nodig, en de GitHub App heeft lees- en schrijftoegang tot Actions nodig.';

  @override
  String get showMore => 'Meer tonen';

  @override
  String get showLess => 'Minder tonen';

  @override
  String get backToPullRequests => 'Terug naar pull requests';

  @override
  String get pullRequestNotFound => 'Pull request niet gevonden';

  @override
  String get pullRequestNotFoundBody =>
      'Mogelijk is deze samengevoegd, gesloten of verplaatst.';

  @override
  String get couldntLoadPullRequest => 'Kan deze pull request niet laden';

  @override
  String get showDetails => 'Details tonen';

  @override
  String get noDescriptionProvided => 'Geen beschrijving opgegeven.';

  @override
  String get factsHint => 'Feiten verschijnen hier naarmate je agents leren.';

  @override
  String get noFactsMatch => 'Geen feiten komen overeen met je zoekopdracht';

  @override
  String get memoryLoadError => 'Kan geheugen niet laden';

  @override
  String get sortRecent => 'Recent';

  @override
  String get sortConfidence => 'Vertrouwen';

  @override
  String get confidenceTooltip =>
      'Hoe zeker agents zijn dat dit feit klopt, van 0 tot 100%.';

  @override
  String get supersededTooltip => 'Een nieuwer feit heeft dit vervangen.';

  @override
  String get domain => 'Domein';

  @override
  String get fitToView => 'Passend maken';

  @override
  String get project => 'Project';

  @override
  String get newProject => 'Nieuw project';

  @override
  String get editProject => 'Project bewerken';

  @override
  String get deleteProject => 'Project verwijderen';

  @override
  String get noProject => 'Geen project';

  @override
  String get allTickets => 'Alle tickets';

  @override
  String get projectNamePlaceholder => 'Projectnaam';

  @override
  String get projectDescriptionPlaceholder => 'Beschrijving (optioneel)';

  @override
  String get projectColorLabel => 'Kleur';

  @override
  String get noProjectsYet => 'Nog geen projecten';

  @override
  String get projectTicketsEmpty => 'Nog geen tickets in dit project';

  @override
  String get createProject => 'Project aanmaken';

  @override
  String projectProgress(int done, int total) {
    return '$done van $total klaar';
  }

  @override
  String deleteProjectConfirm(String name) {
    return '\"$name\" verwijderen? De tickets blijven behouden en worden uit het project verwijderd.';
  }

  @override
  String get projectStatusActive => 'Actief';

  @override
  String get projectStatusCompleted => 'Voltooid';

  @override
  String get projectStatusArchived => 'Gearchiveerd';

  @override
  String get markProjectCompleted => 'Markeren als voltooid';

  @override
  String get markProjectActive => 'Markeren als actief';

  @override
  String get archiveProject => 'Archiveren';

  @override
  String get restoreProject => 'Herstellen';

  @override
  String get relations => 'Relaties';

  @override
  String get relateTo => 'Koppelen aan';

  @override
  String get relationSubIssueOf => 'Subtaak van…';

  @override
  String get relationParentOf => 'Bovenliggend van…';

  @override
  String get relationBlockedBy => 'Geblokkeerd door…';

  @override
  String get relationBlocking => 'Blokkeert…';

  @override
  String get relationRelatedTo => 'Gerelateerd aan…';

  @override
  String get relationDuplicateOf => 'Duplicaat van…';

  @override
  String get relationGroupParent => 'Bovenliggend';

  @override
  String get relationGroupSubIssues => 'Subtaken';

  @override
  String get relationGroupBlockedBy => 'Geblokkeerd door';

  @override
  String get relationGroupBlocking => 'Blokkeert';

  @override
  String get relationGroupRelated => 'Gerelateerd';

  @override
  String get relationGroupDuplicateOf => 'Duplicaat van';

  @override
  String get relationGroupDuplicatedBy => 'Gedupliceerd door';

  @override
  String get copyId => 'ID kopiëren';

  @override
  String get ticketIdCopied => 'Ticket-ID gekopieerd';

  @override
  String get searchTicketsHint => 'Tickets zoeken…';

  @override
  String get noMatchingTickets => 'Geen overeenkomende tickets';

  @override
  String get clearAll => 'Alles wissen';

  @override
  String reviewSummary(int prs, int repos) {
    String _temp0 = intl.Intl.pluralLogic(
      prs,
      locale: localeName,
      other: '$prs PRs wachten',
      one: '1 PR wacht',
    );
    String _temp1 = intl.Intl.pluralLogic(
      repos,
      locale: localeName,
      other: '$repos repo\'s',
      one: '1 repo',
    );
    return '$_temp0 op je review in $_temp1';
  }

  @override
  String get manageWorkspacesSubtitle =>
      'Hernoem een werkruimte en wijzig het merkteken — kies er links een om te bewerken.';

  @override
  String workspaceReposMembers(int repos, int members) {
    String _temp0 = intl.Intl.pluralLogic(
      repos,
      locale: localeName,
      other: '$repos repo’s',
      one: '1 repo',
      zero: 'Geen repo’s',
    );
    String _temp1 = intl.Intl.pluralLogic(
      members,
      locale: localeName,
      other: '$members leden',
      one: '1 lid',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String get workspaceFactMembers => 'Leden';

  @override
  String get identity => 'Identiteit';

  @override
  String get uploadImage => 'Afbeelding uploaden';

  @override
  String get failedToSaveLogo =>
      'Logo opslaan mislukt. Zorg dat de app het geselecteerde bestand kan lezen.';

  @override
  String get workspaceLogoHint =>
      'PNG, JPG of GIF tot 2 MB. Anders gebruiken we de eerste letter van de werkruimte.';

  @override
  String get workspaceNameFieldHelp =>
      'Wordt getoond in de wisselaar, het broodkruimelpad en op elk scherm.';

  @override
  String get dangerZone => 'Gevarenzone';

  @override
  String get deleteThisWorkspace => 'Deze werkruimte verwijderen';

  @override
  String deleteWorkspaceLongDescription(String name) {
    return 'Verwijdert $name, de bijbehorende repositorykoppelingen, agents en geheugen definitief. Dit kan niet ongedaan worden gemaakt.';
  }

  @override
  String get discard => 'Negeren';

  @override
  String discardChangesQuestion(String name) {
    return 'Niet-opgeslagen wijzigingen aan $name negeren?';
  }

  @override
  String get workspaceUpdated => 'Werkruimte bijgewerkt';

  @override
  String get editTitle => 'Titel bewerken';

  @override
  String get editDescription => 'Beschrijving bewerken';

  @override
  String get addDescription => 'Een beschrijving toevoegen';

  @override
  String get prTitlePlaceholder => 'Titel';

  @override
  String get prBodyPlaceholder => 'Voeg een beschrijving toe';

  @override
  String get write => 'Schrijven';

  @override
  String get overview => 'Overzicht';

  @override
  String get noFilesChanged => 'Geen bestanden gewijzigd';

  @override
  String get diff => 'Diff';

  @override
  String get preview => 'Voorbeeld';

  @override
  String get imageDiffModeTwoUp => 'Naast elkaar';

  @override
  String get imageDiffModeSwipe => 'Vegen';

  @override
  String get imageDiffModeDifference => 'Verschil';

  @override
  String imageDiffChangedPercent(String percent) {
    return '$percent% gewijzigd';
  }

  @override
  String get imageDiffPictures => 'Afbeeldingen';

  @override
  String get imageDiffSource => 'Bron';

  @override
  String get imageDiffDeleted => 'Verwijderd';

  @override
  String get imageDiffAdded => 'Toegevoegd';

  @override
  String imageDiffDimensions(int width, int height) {
    return 'B: ${width}px | H: ${height}px';
  }

  @override
  String get outdated => 'Verouderd';

  @override
  String get outdatedComments => 'Verouderde opmerkingen';

  @override
  String outdatedCountLabel(int count) {
    return '$count verouderd';
  }

  @override
  String get prTemplateLabel => 'Sjabloon';

  @override
  String get prTemplateDefault => 'Standaard';

  @override
  String get addReviewers => 'Reviewers toevoegen';

  @override
  String get reRequestReview => 'Review opnieuw aanvragen';

  @override
  String reRequestReviewFor(String label) {
    return 'Review opnieuw aanvragen bij $label';
  }

  @override
  String get addAssignees => 'Toegewezenen toevoegen';

  @override
  String get addLabels => 'Labels toevoegen';

  @override
  String get searchLabels => 'Labels zoeken…';

  @override
  String get noMatchingLabels => 'Geen overeenkomende labels';

  @override
  String removeLabel(String label) {
    return '$label verwijderen';
  }

  @override
  String get searchUsers => 'Personen zoeken…';

  @override
  String get searchReviewers => 'Personen en teams zoeken…';

  @override
  String get usersSectionLabel => 'Personen';

  @override
  String get userStatusBusy => 'Bezig';

  @override
  String get teamsSectionLabel => 'Teams';

  @override
  String get suggestedReviewers => 'Voorgestelde reviewers';

  @override
  String get noMatchingUsers => 'Geen overeenkomende personen';

  @override
  String get noMatchingReviewers => 'Geen overeenkomsten';

  @override
  String get requiredByCodeOwners => 'Vereist door code-eigenaren';

  @override
  String get reviewRequestedWhenReady =>
      'Review aangevraagd zodra als klaar gemarkeerd';

  @override
  String get codeOwnerOfFile => 'Je bent code-eigenaar van dit bestand';

  @override
  String get prFilterOwnedFilesOnly =>
      'Alleen bestanden waarvan ik code-eigenaar ben';

  @override
  String reviewedOnBehalfOf(String login) {
    return 'via $login';
  }

  @override
  String get team => 'Team';

  @override
  String get markdownBold => 'Vet';

  @override
  String get markdownItalic => 'Cursief';

  @override
  String get markdownHeading => 'Kop';

  @override
  String get markdownBulletList => 'Opsommingslijst';

  @override
  String get markdownChecklist => 'Checklist';

  @override
  String get markdownCode => 'Code';

  @override
  String get markdownLink => 'Link';

  @override
  String get markdownQuote => 'Citaat';

  @override
  String get markdownTabIndentHint =>
      'Tab laat hier inspringen. Druk op Esc en daarna op Tab om naar het volgende besturingselement te gaan.';

  @override
  String get messageAuthorYou => 'Jij';

  @override
  String systemMessageLabel(String content) {
    return 'Systeem: $content';
  }

  @override
  String retryUploadNamed(String name) {
    return 'Upload van $name opnieuw proberen';
  }

  @override
  String selectItemNamed(String name) {
    return '$name selecteren';
  }

  @override
  String get linkPullRequest => 'Pull request koppelen';

  @override
  String get addRelation => 'Relatie toevoegen';

  @override
  String get playbackPosition => 'Afspeelpositie';

  @override
  String get prNewChangesRefreshDiff => 'Nieuwe wijzigingen — Diff vernieuwen';

  @override
  String get notificationsDeliverySchedule => 'Bezorgschema';

  @override
  String get notificationsDeliveryScheduleSubtitle =>
      'Hoe niet-urgente meldingen worden gebundeld en bezorgd.';

  @override
  String get notificationsDeliveryRealtime => 'Realtime';

  @override
  String get notificationsDeliveryEvery2Hours => 'Elke 2 uur';

  @override
  String get notificationsDeliveryDailyDigest => 'Dagelijks overzicht';

  @override
  String get notificationsQuietHours => 'Stille uren';

  @override
  String notificationsQuietHoursOn(String start, String end) {
    return 'Niet-urgente meldingen onderdrukt van $start–$end.';
  }

  @override
  String get notificationsQuietHoursOff =>
      'Niet-urgente meldingen worden op elk moment bezorgd.';

  @override
  String get toolCalls => 'Toolaanroepen';

  @override
  String get markdownSupported => 'Markdown wordt ondersteund';

  @override
  String get markdownAttachImages => 'Klik om afbeeldingen toe te voegen';

  @override
  String failedToUpdateTitle(String error) {
    return 'Kan titel niet bijwerken: $error';
  }

  @override
  String failedToUpdateDescription(String error) {
    return 'Kan beschrijving niet bijwerken: $error';
  }

  @override
  String failedToUpdateReviewers(String error) {
    return 'Kan reviewers niet bijwerken: $error';
  }

  @override
  String failedToUpdateAssignees(String error) {
    return 'Kan toegewezenen niet bijwerken: $error';
  }

  @override
  String failedToUpdateLabels(String error) {
    return 'Labels bijwerken mislukt: $error';
  }

  @override
  String get discardChangesConfirm => 'Wijzigingen negeren?';

  @override
  String get newPr => 'Nieuwe PR';

  @override
  String get openPullRequest => 'Een pull request openen';

  @override
  String get composePrSubtitle =>
      'Vanaf een branch die je hebt gepusht — zonder agents of tickets';

  @override
  String get createAsDraft => 'Als concept aanmaken';

  @override
  String get composePrPickBranches =>
      'Kies een basis- en vergelijkingsbranch om de wijzigingen te bekijken.';

  @override
  String get composePrNothingToCompare =>
      'Er zijn geen wijzigingen tussen deze branches.';

  @override
  String get repository => 'Repository';

  @override
  String get baseBranchLabel => 'Basis';

  @override
  String get compareBranchLabel => 'Vergelijken';

  @override
  String get selectBranch => 'Selecteer een branch';

  @override
  String get navMeetings => 'Vergaderingen';

  @override
  String get meetingsNoWorkspace =>
      'Selecteer een werkruimte om vergaderingen te zien.';

  @override
  String get meetingsEmpty => 'Nog geen vergaderingen';

  @override
  String get meetingsEmptyHint =>
      'Neem je eerste vergadering op — de audio blijft op dit apparaat en de agent maakt er notities, beslissingen en actiepunten van.';

  @override
  String get meetingNotesHint =>
      'Maak korte notities — de agent werkt ze na de vergadering uit.';

  @override
  String get meetingSpeakerMe => 'Jij';

  @override
  String get meetingStatusRecording => 'Opname';

  @override
  String get meetingStatusPaused => 'Gepauzeerd';

  @override
  String get meetingStatusProcessing => 'Verwerken';

  @override
  String get meetingStatusDone => 'Klaar';

  @override
  String get meetingStatusFailed => 'Mislukt';

  @override
  String get meetingsSubtitle =>
      'Opgenomen en getranscribeerd op dit apparaat, daarna samengevat door een agent.';

  @override
  String get meetingsRecordMeeting => 'Vergadering opnemen';

  @override
  String meetingsProcessingNow(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count worden nu verwerkt',
      one: '1 wordt nu verwerkt',
    );
    return '$_temp0';
  }

  @override
  String get meetingsLiveOpen => 'Opname openen';

  @override
  String get meetingTemplateShort => 'Sjabloon';

  @override
  String get meetingsFilterAll => 'Alle';

  @override
  String get meetingsFilterDone => 'Klaar';

  @override
  String get meetingsFilterProcessing => 'Bezig';

  @override
  String get meetingsSearchHint => 'Filter op titel, persoon, app…';

  @override
  String get meetingsBucketToday => 'Vandaag';

  @override
  String get meetingsBucketYesterday => 'Gisteren';

  @override
  String get meetingsBucketEarlierThisWeek => 'Eerder deze week';

  @override
  String get meetingsBucketLastWeek => 'Vorige week';

  @override
  String get meetingsBucketOlder => 'Ouder';

  @override
  String meetingsDecisionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count beslissingen',
      one: '1 beslissing',
    );
    return '$_temp0';
  }

  @override
  String meetingsActionItemsProgress(int done, int total) {
    return '$done / $total actiepunten';
  }

  @override
  String get meetingsTranscribing => 'transcriberen en samenvatten…';

  @override
  String get meetingsOpenAction => 'Openen';

  @override
  String get meetingsStopProcessing => 'Stoppen';

  @override
  String get meetingsStillTranscribing =>
      'Nog aan het transcriberen — de samenvatting verschijnt zodra het klaar is.';

  @override
  String get meetingsNoMatch => 'Geen vergadering komt overeen';

  @override
  String get meetingsNoMatchHint => 'Probeer een ander filter of zoekterm.';

  @override
  String get meetingBackAllMeetings => 'Alle vergaderingen';

  @override
  String get meetingReRunSummary => 'Samenvatting opnieuw maken';

  @override
  String get meetingExport => 'Exporteren';

  @override
  String get meetingAugmentingBanner =>
      'Je notities worden verrijkt vanuit het transcript — beslissingen en actiepunten worden geëxtraheerd…';

  @override
  String get meetingTabNotes => 'Notities';

  @override
  String get meetingTabTranscript => 'Transcript';

  @override
  String get meetingTabActionItems => 'Actiepunten';

  @override
  String get meetingTabDecisions => 'Beslissingen';

  @override
  String get meetingNotesEnhancedToggle => 'Verrijkt';

  @override
  String get meetingNotesYoursToggle => 'Jouw notities';

  @override
  String get meetingEnhancedByAgent =>
      'Verrijkt door de agent · uit het transcript';

  @override
  String get meetingEnhancedPending =>
      'De agent werkt nog aan deze samenvatting.';

  @override
  String get meetingNotesEmpty => 'Nog geen verrijkte notities.';

  @override
  String get meetingNotesSavedLocally => 'Lokaal opgeslagen';

  @override
  String get meetingNotesSaving => 'Opslaan…';

  @override
  String get meetingViewFullTranscript => 'Volledig transcript bekijken';

  @override
  String get meetingTranscriptSearchHint => 'Zoek in het transcript…';

  @override
  String get meetingSpeakerEveryone => 'Iedereen';

  @override
  String get meetingSpeakerOthers => 'Anderen';

  @override
  String get meetingTranscriptEmpty => 'Nog geen transcript.';

  @override
  String get meetingActionItemsEmpty => 'Geen actiepunten geëxtraheerd.';

  @override
  String get meetingActionItemFrom => 'uit deze vergadering';

  @override
  String get meetingCreateTicket => 'Ticket aanmaken';

  @override
  String meetingTicketCreated(String key) {
    return 'Ticket $key aangemaakt en verstuurd.';
  }

  @override
  String get meetingTicketFailed => 'Kon het ticket niet aanmaken.';

  @override
  String get meetingDecisionsEmpty => 'Geen beslissingen vastgelegd.';

  @override
  String get meetingEditTitle => 'Titel bewerken';

  @override
  String get meetingTitleLabel => 'Titel';

  @override
  String get meetingAddActionItem => 'Actiepunt toevoegen';

  @override
  String get meetingEditActionItem => 'Actiepunt bewerken';

  @override
  String get meetingDeleteActionItem => 'Actiepunt verwijderen';

  @override
  String get meetingActionItemContentLabel => 'Actiepunt';

  @override
  String get meetingActionItemContentHint => 'Wat moet er gebeuren?';

  @override
  String get meetingActionItemOwnerLabel => 'Eigenaar';

  @override
  String get meetingActionItemOwnerHint =>
      'Wie is verantwoordelijk? (optioneel)';

  @override
  String get meetingAddDecision => 'Beslissing toevoegen';

  @override
  String get meetingEditDecision => 'Beslissing bewerken';

  @override
  String get meetingDeleteDecision => 'Beslissing verwijderen';

  @override
  String get meetingDecisionContentLabel => 'Beslissing';

  @override
  String get meetingDecisionContentHint => 'Wat is er besloten?';

  @override
  String get meetingReRunStarted =>
      'Samenvatting wordt opnieuw op het transcript gemaakt…';

  @override
  String get meetingReRunNoTranscript =>
      'Er is nog geen transcript om samen te vatten.';

  @override
  String get meetingNotesEmptyDescription =>
      'Genereer ze uit het transcript of schrijf je eigen.';

  @override
  String get meetingNotesGenerate => 'Notities genereren';

  @override
  String get meetingNotesWriteOwn => 'Zelf schrijven';

  @override
  String get meetingNothingTranscribed => 'Er is niets getranscribeerd.';

  @override
  String get meetingNothingTranscribedDescription =>
      'Er is geen transcript om samen te vatten, maar je kunt nog steeds je eigen notities bijhouden.';

  @override
  String get meetingOverviewSpeakers => 'Sprekers';

  @override
  String get meetingOverviewSpeakersEmpty =>
      'Spreektijd per spreker verschijnt zodra er een transcript is.';

  @override
  String meetingOverviewMoreSpeakers(int count) {
    return '+$count meer';
  }

  @override
  String meetingOverviewSpeakerShare(
    String name,
    String share,
    String duration,
  ) {
    return '$name: $share van de spreektijd, $duration';
  }

  @override
  String get meetingOverviewActionItemsAllDone =>
      'Alle actiepunten zijn afgerond.';

  @override
  String meetingOverviewViewAll(int count) {
    return 'Alle $count bekijken';
  }

  @override
  String get meetingExportCopied =>
      'Notities als Markdown naar het klembord gekopieerd.';

  @override
  String get meetingExportSaved => 'Vergadering geëxporteerd.';

  @override
  String meetingExportFailed(String error) {
    return 'Exporteren mislukt: $error';
  }

  @override
  String get meetingExportNothing => 'Er is nog niets om te exporteren.';

  @override
  String get meetingPlaybackPlay => 'Afspelen';

  @override
  String get meetingPlaybackPause => 'Pauzeren';

  @override
  String get meetingPlaybackUnavailable =>
      'Audioweergave is niet beschikbaar op dit apparaat.';

  @override
  String get meetingDetectedTitle => 'Vergadering gedetecteerd';

  @override
  String meetingDetectedSubtitle(String label) {
    return 'Het lijkt erop dat \"$label\" bezig is. Opnemen?';
  }

  @override
  String get meetingDetectedSubtitleGeneric =>
      'Het lijkt erop dat er een vergadering bezig is. Opnemen?';

  @override
  String get meetingDetectedDismiss => 'Negeren';

  @override
  String get meetingAutoStopTitle =>
      'Deze vergadering lijkt voorbij. Opname stoppen?';

  @override
  String get meetingAutoStopStop => 'Stoppen';

  @override
  String get meetingAutoStopKeep => 'Blijven opnemen';

  @override
  String get meetingAutoDetect => 'Vergaderingen automatisch detecteren';

  @override
  String get meetingAutoDetectDescription =>
      'Houdt de agenda en vergader-apps in de gaten en biedt aan om op te nemen wanneer een vergadering begint.';

  @override
  String get meetingsRecordingCrumb => 'Opnemen…';

  @override
  String get meetingRecordTitleHint => 'Vergaderingstitel';

  @override
  String get meetingRecordTappingLabel => 'Aftappen:';

  @override
  String get meetingRecordMic => 'Microfoon';

  @override
  String get meetingRecordSystemAudio => 'Systeemaudio';

  @override
  String get meetingRecordPause => 'Pauzeren';

  @override
  String get meetingRecordResume => 'Hervatten';

  @override
  String get meetingRecordStop => 'Stoppen en samenvatten';

  @override
  String get meetingRecordYourNotes => 'Jouw notities';

  @override
  String get meetingRecordNotesPlaceholder =>
      'Typ terwijl je luistert. Een paar fragmenten is genoeg — na het stoppen breidt de agent ze uit met het transcript.';

  @override
  String get meetingRecordLiveTranscript => 'Live transcript';

  @override
  String get meetingRecordDecoding => 'decoderen op het apparaat';

  @override
  String get meetingRecordListening =>
      'Aan het luisteren… spraak verschijnt hier binnen een seconde of twee, gelabeld als Jij / Anderen.';

  @override
  String get meetingRecordPausedHint =>
      'Gepauzeerd — audio wordt genegeerd tot je hervat.';

  @override
  String get meetingRecordNotActive => 'Geen actieve opname.';

  @override
  String get meetingHudRecording => 'opnemen';

  @override
  String get meetingHudPaused => 'gepauzeerd';

  @override
  String get meetingHudOpen => 'Openen';

  @override
  String get meetingHudStop => 'Stoppen';

  @override
  String get meetingToolbarPopOut => 'Losmaken';

  @override
  String get meetingToolbarHoldToStop =>
      'Houd ingedrukt om de opname te stoppen';

  @override
  String get meetingToolbarSemanticLabel => 'Werkbalk voor vergaderopname';

  @override
  String get orchestrate => 'Orkestreren';

  @override
  String get messageFailed => 'Run mislukt';

  @override
  String get turnLimitReached =>
      'Beurtlimiet bereikt — antwoord om verder te gaan';

  @override
  String get retried => 'Opnieuw geprobeerd';

  @override
  String replyingTo(String name) {
    return 'in reactie op $name';
  }

  @override
  String get transcriptThinking => 'Aan het denken…';

  @override
  String transcriptThoughtFor(String duration) {
    return 'Heeft $duration nagedacht';
  }

  @override
  String get transcriptStatusMakingEdits => 'Bewerkingen aanbrengen…';

  @override
  String get transcriptStatusReadingFiles => 'Bestanden lezen…';

  @override
  String get transcriptStatusSearching => 'Codebase doorzoeken…';

  @override
  String get transcriptStatusRunningCommands => 'Opdrachten uitvoeren…';

  @override
  String get transcriptStatusResponding => 'Aan het antwoorden…';

  @override
  String transcriptStatusRunningTool(String tool) {
    return '$tool uitvoeren…';
  }

  @override
  String get transcriptInput => 'Invoer';

  @override
  String get transcriptOutput => 'Uitvoer';

  @override
  String get transcriptErrorLabel => 'Fout';

  @override
  String get transcriptSandboxBlocked => 'Sandbox heeft een actie geblokkeerd';

  @override
  String transcriptShowFullOutput(int kb) {
    return 'Volledige uitvoer tonen (+$kb KB)';
  }

  @override
  String transcriptShowAllLines(int count) {
    return 'Alle $count regels tonen';
  }

  @override
  String transcriptShowingFirstLines(int count) {
    return 'Eerste $count regels worden getoond';
  }

  @override
  String get transcriptGrepNoMatches => 'Geen overeenkomsten';

  @override
  String transcriptGrepStats(int matches, int files) {
    String _temp0 = intl.Intl.pluralLogic(
      matches,
      locale: localeName,
      other: '$matches overeenkomsten',
      one: '1 overeenkomst',
    );
    String _temp1 = intl.Intl.pluralLogic(
      files,
      locale: localeName,
      other: '$files bestanden',
      one: '1 bestand',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String meetingSpeakerPerson(int number) {
    return 'Persoon $number';
  }

  @override
  String get meetingRenameSpeakerTooltip => 'Spreker hernoemen';

  @override
  String get meetingRenameSpeakerTitle => 'Spreker hernoemen';

  @override
  String get meetingSpeakerNameLabel => 'Naam';

  @override
  String get meetingSpeakerSuggestFromCalendar =>
      'Uit de genodigden van deze vergadering';

  @override
  String get meetingRenameSpeakerApplyAll =>
      'Toepassen op alle blokken van deze spreker';

  @override
  String get meetingRenameSpeakerScopeHint =>
      'Indien uit, wordt alleen de geselecteerde regel hernoemd.';

  @override
  String get meetingLinkEvent => 'Koppelen aan gebeurtenis';

  @override
  String get meetingChangeEvent => 'Gebeurtenis wijzigen';

  @override
  String get meetingLinkEventTitle => 'Koppelen aan een agendagebeurtenis';

  @override
  String get meetingLinkEventSearchHint => 'Gebeurtenissen zoeken';

  @override
  String get meetingLinkEventEmpty => 'Geen agendagebeurtenissen in de buurt';

  @override
  String get meetingUnlinkEvent => 'Koppeling verwijderen';

  @override
  String get calendarLinkExistingMeeting =>
      'Koppelen aan bestaande vergadering';

  @override
  String get calendarLinkMeetingTitle => 'Een vergadering koppelen';

  @override
  String get calendarLinkMeetingSearchHint => 'Vergaderingen zoeken';

  @override
  String get calendarLinkMeetingEmpty => 'Geen vergaderingen om te koppelen';

  @override
  String get meetingRenameSpeakerFailed => 'Kan de spreker niet hernoemen';

  @override
  String get calendarLinkUpdateFailed =>
      'Kan de agendakoppeling niet bijwerken';

  @override
  String get rename => 'Naam wijzigen';

  @override
  String get notNow => 'Niet nu';

  @override
  String get meetingSaveVoiceProfileTitle => 'Stemprofiel opslaan?';

  @override
  String meetingSaveVoiceProfileBody(String name) {
    return 'Herken $name automatisch in toekomstige vergaderingen door hun stemafdruk op te slaan.';
  }

  @override
  String meetingVoiceProfileSaved(String name) {
    return 'Stemprofiel opgeslagen voor $name';
  }

  @override
  String get meetingVoiceProfileSaveFailed =>
      'Kan het stemprofiel niet opslaan';

  @override
  String get voiceProfilesSection => 'Stemprofielen';

  @override
  String get voiceProfilesDescription =>
      'Opgeslagen stemmen worden automatisch herkend in toekomstige vergaderingen.';

  @override
  String get voiceProfilesEmpty =>
      'Nog geen opgeslagen stemmen. Geef een spreker een naam in een vergadertranscriptie en kies ‘Stemprofiel opslaan’.';

  @override
  String voiceProfileSamples(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count monsters',
      one: '1 monster',
    );
    return '$_temp0';
  }

  @override
  String get renameVoiceProfileTitle => 'Stemprofiel hernoemen';

  @override
  String get deleteVoiceProfileTitle => 'Stemprofiel verwijderen?';

  @override
  String deleteVoiceProfileBody(String name) {
    return '$name niet meer herkennen? Hun opgeslagen stemafdruk wordt verwijderd. Namen die al in eerdere vergaderingen zijn toegepast, blijven behouden.';
  }

  @override
  String get connectedLabel => 'Verbonden';

  @override
  String get ideTabGeneral => 'Algemeen';

  @override
  String get ideTabExplorer => 'Verkenner';

  @override
  String get ideTabSourceControl => 'Broncodebeheer';

  @override
  String get generalSectionTodos => 'Taken';

  @override
  String get generalSectionGoals => 'Doelen';

  @override
  String get goalRunStatusActive => 'Actief';

  @override
  String get goalRunStatusPaused => 'Gepauzeerd';

  @override
  String get goalRunStatusCompleted => 'Voltooid';

  @override
  String get goalRunStatusFailed => 'Mislukt';

  @override
  String get goalRunStatusCancelled => 'Geannuleerd';

  @override
  String get goalRunStatusBudgetExhausted => 'Budget uitgeput';

  @override
  String get goalRunPause => 'Doel pauzeren';

  @override
  String get goalRunResume => 'Doel hervatten';

  @override
  String goalRunResumeRaise(String cap) {
    return 'Hervatten · limiet naar $cap';
  }

  @override
  String get goalRunStop => 'Doel stoppen';

  @override
  String get generalSectionAgents => 'Agenten';

  @override
  String get generalSectionTerminals => 'Terminals';

  @override
  String get generalTodosEmpty => 'Nog geen taken';

  @override
  String agentsPanelStopChild(String title) {
    return 'Stoppen: $title';
  }

  @override
  String get agentMessageKindQuestion => 'Vraag';

  @override
  String get agentMessageKindAnswer => 'Antwoord';

  @override
  String get agentMessageKindProgress => 'Voortgang';

  @override
  String get agentMessageKindReport => 'Rapport';

  @override
  String agentMessageRowSemantics(String from, String to) {
    return 'Bericht van $from aan $to';
  }

  @override
  String agentMessageOpenConversation(String title) {
    return '$title openen';
  }

  @override
  String get generalTerminalsEmpty => 'Geen terminals open';

  @override
  String get generalSectionBrowsers => 'Browsers';

  @override
  String get generalSectionComputers => 'Computers';

  @override
  String get generalBrowsersEmpty => 'Geen browsers open';

  @override
  String get generalComputersEmpty => 'Geen computers open';

  @override
  String get generalSectionPhones => 'Telefoons';

  @override
  String get generalPhonesEmpty => 'Geen telefoons open';

  @override
  String get pauseAgent => 'Agent pauzeren';

  @override
  String get resumeAgent => 'Agent hervatten';

  @override
  String get agentCannotPause =>
      'Deze agent kan niet worden gepauzeerd — stop hem in plaats daarvan.';

  @override
  String get goalClear => 'Doel wissen';

  @override
  String get undoLabelGoalClear => 'doel wissen';

  @override
  String get todoStatusPending => 'Niet gestart';

  @override
  String get todoStatusInProgress => 'Bezig';

  @override
  String get todoStatusCompleted => 'Klaar';

  @override
  String get reorderTodo => 'Taak herordenen';

  @override
  String get focusTerminal => 'Terminal focussen';

  @override
  String get focusMachine => 'Machine focussen';

  @override
  String get focusBrowser => 'Browser focussen';

  @override
  String get todoEditorTitle => 'Taken bewerken';

  @override
  String get todoEditorHint =>
      'Eén item per regel. Gebruik - [ ] voor open, - [~] voor bezig, - [x] voor klaar.';

  @override
  String get todoNeedsText => 'Voeg tekst toe na de opdracht';

  @override
  String get todoNotFound => 'Geen overeenkomende taak';

  @override
  String get todoCleared => 'Takenlijst gewist';

  @override
  String get todoNothingToCopy => 'Niets om te kopiëren';

  @override
  String todoAdded(String content) {
    return '\"$content\" toegevoegd';
  }

  @override
  String todoStarted(String content) {
    return '\"$content\" gestart';
  }

  @override
  String todoCompleted(String content) {
    return '\"$content\" voltooid';
  }

  @override
  String todoRemoved(String content) {
    return '\"$content\" verwijderd';
  }

  @override
  String todoCopied(int count) {
    return '$count items gekopieerd';
  }

  @override
  String todoImported(int count) {
    return '$count items geïmporteerd';
  }

  @override
  String todoUnknownSubcommand(String name) {
    return 'Onbekende taakopdracht \"$name\"';
  }

  @override
  String get terminal => 'Terminal';

  @override
  String get ideCloseTab => 'Tabblad sluiten';

  @override
  String get ideReopenClosedTab => 'Gesloten tabblad opnieuw openen';

  @override
  String get ideSplitEditor => 'Editor splitsen';

  @override
  String get ideSplitRight => 'Naar rechts splitsen';

  @override
  String get ideSplitDown => 'Naar beneden splitsen';

  @override
  String get ideSplitLeft => 'Naar links splitsen';

  @override
  String get ideSplitUp => 'Naar boven splitsen';

  @override
  String get ideCloseGroup => 'Groep sluiten';

  @override
  String get ideCloseOthers => 'Andere sluiten';

  @override
  String get ideCloseToRight => 'Rechts sluiten';

  @override
  String get ideCloseSaved => 'Opgeslagen sluiten';

  @override
  String get ideCloseAll => 'Alles sluiten';

  @override
  String get ideSplit => 'Splitsen';

  @override
  String get ideToggleSidebar => 'Zijbalk in/uitschakelen';

  @override
  String get ideNewTab => 'Editor openen';

  @override
  String get ideNewTabMenu => 'Nieuw tabblad';

  @override
  String ideReviewCodeInRepo(String repo) {
    return 'Code beoordelen ($repo)';
  }

  @override
  String get ideRevertConfirmTitle => 'Wijzigingen terugdraaien';

  @override
  String get ideRevertUntracked =>
      'Niet-gevolgde bestanden kunnen niet worden teruggezet';

  @override
  String get ideRevertFailed =>
      'Kon de bestanden niet terugdraaien. De werkboom van het gesprek is mogelijk niet beschikbaar.';

  @override
  String ideRevertSomeSkipped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bestanden',
      one: '1 bestand',
    );
    return '$_temp0 kon(den) niet worden teruggezet (niet-gevolgd).';
  }

  @override
  String get ideSearchMatchCase => 'Hoofdlettergevoelig';

  @override
  String get ideSearchWholeWord => 'Heel woord';

  @override
  String get ideSearchRegex => 'Regex';

  @override
  String get ideSearchFilters => 'Zoekfilters';

  @override
  String get ideSearchFilesToInclude => 'Bestanden om op te nemen';

  @override
  String get ideSearchFilesToExclude => 'Bestanden om uit te sluiten';

  @override
  String get ideNoOpenTabs => 'Geen open tabbladen — gebruik + om te openen';

  @override
  String get ideBrowserAddressHint => 'Adres invoeren of zoeken';

  @override
  String get ideSimpleWebBrowser => 'Eenvoudige webbrowser';

  @override
  String get ideWebBrowser => 'Webbrowser';

  @override
  String get ideBrowserEnterUrl =>
      'Voer een URL in de adresbalk in om te browsen';

  @override
  String get ideCodeServer => 'Editor';

  @override
  String ideUnsavedChangesTitle(String fileName) {
    return 'Wijzigingen in $fileName opslaan?';
  }

  @override
  String get ideUnsavedChangesBody =>
      'Je wijzigingen gaan verloren als je ze niet opslaat.';

  @override
  String get ideDontSave => 'Niet opslaan';

  @override
  String get editorAutoSave => 'Automatisch opslaan';

  @override
  String get editorAutoSaveDescription =>
      'Wijzigingen in de ingebouwde editor automatisch opslaan.';

  @override
  String get editorAutoSaveOff => 'Uit';

  @override
  String get editorAutoSaveAfterDelay => 'Na een vertraging';

  @override
  String get editorAutoSaveOnFocusChange => 'Bij focuswijziging';

  @override
  String get ideCodeServerUnavailable =>
      'Code-server is niet beschikbaar op deze server';

  @override
  String get ideCodeServerUnavailableHint =>
      'Installeer code-server (coder/code-server) op de server-host en open de editor opnieuw.';

  @override
  String get ideCodeServerInstalling => 'Editor voorbereiden…';

  @override
  String get ideCodeServerOpenInBrowser => 'Editor openen in browser';

  @override
  String get ideCodeServerError => 'Kon de editor niet openen';

  @override
  String get paneSuspendedCaption =>
      'Onderbroken om bronnen te besparen — wordt opnieuw geladen bij focus';

  @override
  String get ideFolderLoadFailed => 'Kon deze map niet laden';

  @override
  String get ideFileSearchFailed => 'Kon bestanden niet doorzoeken';

  @override
  String get ideSearchInFiles => 'In bestanden zoeken';

  @override
  String get ideNoContentMatches => 'Geen overeenkomsten';

  @override
  String get ideSourceControlCreatePr => 'Pull request maken';

  @override
  String get ideSourceControlNoChanges => 'Geen wijzigingen';

  @override
  String get noReposInConversation => 'Geen repository’s in dit gesprek';

  @override
  String get ideSourceControlNoSpace =>
      'Open een gesprek om de wijzigingen te zien';

  @override
  String get ideFileLoading => 'Laden…';

  @override
  String get ideFileBinary => 'Binair bestand';

  @override
  String get mcpApprovalMode => 'Toolgoedkeuring';

  @override
  String get mcpApprovalModeDescription =>
      'Welke acties van de eigen tools van Control Center, aangeroepen via het MCP-eindpunt of door de agents, zonder vragen draaien. Lezen is altijd toegestaan; hogere niveaus vragen om bevestiging. Servers binnen een run volgen het actiebeleid van die run.';

  @override
  String get mcpApprovalAlwaysAsk => 'Altijd vragen';

  @override
  String get mcpApprovalWrite => 'Schrijfacties goedkeuren';

  @override
  String get mcpApprovalYolo => 'Alles goedkeuren';

  @override
  String get mcpReconnect => 'Opnieuw verbinden';

  @override
  String get mcpStatusConnected => 'Verbonden';

  @override
  String get mcpStatusConnecting => 'Verbinden…';

  @override
  String get mcpStatusNeedsAuth => 'Autorisatie vereist';

  @override
  String get mcpStatusFailed => 'Mislukt';

  @override
  String get mcpStatusCircuitOpen => 'Gepauzeerd';

  @override
  String get mcpStatusDisabled => 'Uitgeschakeld';

  @override
  String get providersAndModels => 'Providers en modellen';

  @override
  String get providersAndModelsDescription =>
      'Toon elke provider die de ingebouwde agent kan gebruiken — stel een API-sleutel in of log in via de browser, bekijk de modellen en prijzen van elke verbonden provider, en bepaal welke providers deze werkruimte mag gebruiken.';

  @override
  String get syncNow => 'Nu synchroniseren';

  @override
  String syncNowResult(int applied, int failed) {
    return 'Synchronisatie voltooid — $applied toegepast, $failed mislukt';
  }

  @override
  String syncNowFailed(String error) {
    return 'Synchronisatie mislukt: $error';
  }

  @override
  String get denied => 'Geweigerd';

  @override
  String get allowed => 'Toegestaan';

  @override
  String allowProviderSemantic(String provider) {
    return '$provider toestaan';
  }

  @override
  String enabledViaEnv(String key) {
    return 'Ingeschakeld via $key';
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
  String get subscriptionUsage => 'Abonnementsgebruik';

  @override
  String get subscriptionUsageUnavailable => 'Niet beschikbaar';

  @override
  String get subscriptionUsageExhausted => 'Quotum uitgeput';

  @override
  String get subscriptionUsageSignInRequired => 'Meld je opnieuw aan';

  @override
  String get subscriptionUsageSignInExpired =>
      'Aanmelding verlopen, wordt vernieuwd bij de volgende run';

  @override
  String subscriptionUsagePercentUsed(int percent) {
    return '$percent% gebruikt';
  }

  @override
  String resetsIn(String duration) {
    return 'Reset over $duration';
  }

  @override
  String get feedbackHelpful => 'Dit was nuttig';

  @override
  String get feedbackNotHelpful => 'Dit was niet nuttig';

  @override
  String get modeAgent => 'Agent';

  @override
  String get modePlan => 'Plan';

  @override
  String get modeReview => 'Review';

  @override
  String get modeOrchestrate => 'Orkestratie';

  @override
  String get modeAgentDescription =>
      'Werkt zelf aan de taak: leest en bewerkt bestanden en voert commando\'s uit.';

  @override
  String get modePlanDescription =>
      'Leest en stelt een plan voor dat je kunt goedkeuren. Verandert niets totdat je dat doet.';

  @override
  String get modeReviewDescription =>
      'Beoordeelt het werk en meldt bevindingen. Verandert niets.';

  @override
  String get modeOrchestrateDescription =>
      'Delegeert het werk aan subgesprekken en houdt er toezicht op. Zelf kan het geen bestanden bewerken of commando\'s uitvoeren.';

  @override
  String get editorTheme => 'Editorthema';

  @override
  String get editorThemeDescription =>
      'Importeer een VS Code-kleurthema zodat de ingebouwde diff en editor bij je IDE passen.';

  @override
  String get editorThemePasteHint =>
      'Plak de inhoud van een VS Code-kleurthema-JSON-bestand';

  @override
  String get editorThemeImported => 'Thema geïmporteerd';

  @override
  String get editorThemeInvalid => 'Dit lijkt geen geldig VS Code-thema';

  @override
  String get importTheme => 'Thema importeren';

  @override
  String get clearTheme => 'Thema wissen';

  @override
  String get openInDiffViewer => 'Openen in diff-viewer';

  @override
  String get shellCommand => 'Commando';

  @override
  String get shellOutput => 'Uitvoer';

  @override
  String get revertToHere => 'Terug naar hier';

  @override
  String get revertConfirmBody =>
      'De berichten na dit punt verbergen en de bestandswijzigingen van de agent terugdraaien naar deze beurt? Je kunt dit ongedaan maken.';

  @override
  String get revert => 'Terugzetten';

  @override
  String get revertedToHere => 'Teruggezet naar dit punt';

  @override
  String get nothingToRevert => 'Niets om terug te zetten';

  @override
  String get undoRevert => 'Terugzetten ongedaan maken';

  @override
  String get revertUndone => 'Terugzetten ongedaan gemaakt';

  @override
  String get systemBehavior => 'Systeemgedrag';

  @override
  String get keepAwakeTitle => 'Computer wakker houden terwijl agents draaien';

  @override
  String get keepAwakeOnSubtitle =>
      'De computer gaat niet in slaapstand terwijl een agent werkt';

  @override
  String get keepAwakeOffSubtitle =>
      'De computer kan in slaapstand gaan, zelfs terwijl een agent werkt';

  @override
  String get spaces => 'Ruimtes';

  @override
  String get spacesHomeDescription =>
      'Kies een ruimte uit de lijst of start een nieuwe.';

  @override
  String get noSpacesYet => 'Nog geen ruimtes';

  @override
  String get newSpace => 'Nieuw ruimte';

  @override
  String get spaceName => 'Ruimtenaam';

  @override
  String get spaceReposHint => 'Repo\'s om op te nemen';

  @override
  String get newSpaceFolder => 'Nieuwe map';

  @override
  String get folderName => 'Mapnaam';

  @override
  String get spaceFolderNone => 'Geen map';

  @override
  String get spaceFolderField => 'Map';

  @override
  String get renameSpaceFolder => 'Map hernoemen';

  @override
  String get deleteSpaceFolder => 'Map verwijderen';

  @override
  String get moveSpaceToFolder => 'Naar map verplaatsen';

  @override
  String get removeSpaceFromFolder => 'Uit map verwijderen';

  @override
  String get spaceFolderActions => 'Mapacties';

  @override
  String get deleteFolderWithSpacesWarning =>
      'Als je ruimtes definitief verwijdert, verdwijnen hun berichten en werkmappen voor iedereen. Dit kan niet ongedaan worden gemaakt.';

  @override
  String get deleteSpacesInFolder =>
      'Ruimtes in deze map definitief verwijderen';

  @override
  String get deleteFolderAndSpaces => 'Map en ruimtes verwijderen';

  @override
  String get keepSpacesInFolder => 'Anders blijven de ruimtes buiten een map.';

  @override
  String get noSpaceFoldersYet => 'Nog geen mappen';

  @override
  String get spaceFolderPin => 'Map vastzetten';

  @override
  String get spaceFolderUnpin => 'Map losmaken';

  @override
  String get spaceFolderCustomize => 'Aanpassen…';

  @override
  String get spaceFolderCustomizeTitle => 'Map aanpassen';

  @override
  String get spaceFolderIconKindIcon => 'Pictogram';

  @override
  String get spaceFolderIconKindEmoji => 'Emoji';

  @override
  String get spaceFolderIconKindMonogram => 'Monogram';

  @override
  String get spaceFolderEmojiHint => 'Typ of plak een emoji';

  @override
  String get spaceFolderMonogramHint => 'Een tot drie letters';

  @override
  String get spaceFolderRemoveIcon => 'Pictogram verwijderen';

  @override
  String get spaceFolderNoIconsMatch => 'Geen pictogrammen gevonden';

  @override
  String get spaceFolderColor => 'Kleur';

  @override
  String get spaceFolderColorNeutral => 'Standaard';

  @override
  String get spaceFolderColorRed => 'Rood';

  @override
  String get spaceFolderColorOrange => 'Oranje';

  @override
  String get spaceFolderColorAmber => 'Amber';

  @override
  String get spaceFolderColorGreen => 'Groen';

  @override
  String get spaceFolderColorTeal => 'Blauwgroen';

  @override
  String get spaceFolderColorBlue => 'Blauw';

  @override
  String get spaceFolderColorPurple => 'Paars';

  @override
  String get spaceFolderColorPink => 'Roze';

  @override
  String get spaceFolderPinnedTooltip => 'Vastgezet';

  @override
  String get spaceFolderSharedTooltip => 'Gedeeld';

  @override
  String spaceFolderShareTitle(String name) {
    return 'Map “$name” delen';
  }

  @override
  String get spaceFolderShareSubtitle =>
      'Privé totdat je hem deelt. Mensen met wie je hem deelt, kunnen de ruimtes erin openen, voor zover hun toegang tot de repository dat toestaat.';

  @override
  String get spaceFolderShareWorkspaceDesc =>
      'Iedereen in deze werkruimte ziet deze map';

  @override
  String get spaceFolderShareAddPerson => 'Persoon toevoegen';

  @override
  String get spaceFolderShareRole => 'Rol';

  @override
  String get sidebarMoveUp => 'Omhoog verplaatsen';

  @override
  String get sidebarMoveDown => 'Omlaag verplaatsen';

  @override
  String get spaceSortTooltip => 'Ruimtes sorteren';

  @override
  String get spaceSortSection => 'Sorteren op';

  @override
  String get spaceSortLastUserMessage => 'Laatste bericht van gebruiker';

  @override
  String get spaceSortCreatedAt => 'Aangemaakt op';

  @override
  String get spaceSortManual => 'Handmatig';

  @override
  String get spaceFolderDenied => 'Je kunt deze map niet wijzigen.';

  @override
  String get spaceFolderLocked =>
      'Alleen wie deze map kan bewerken of de ruimte kan delen, kan hem eruit halen.';

  @override
  String get spaceFolderNeedsShare =>
      'Deze ruimte verplaatsen zou wijzigen wie hem kan lezen. Dat kan alleen wie de ruimte kan delen.';

  @override
  String get spaceFolderActionFailed => 'De map kon niet worden bijgewerkt.';

  @override
  String get ideSourceControl => 'Broncodebeheer';

  @override
  String get stagedChanges => 'Klaargezette wijzigingen';

  @override
  String get changes => 'Wijzigingen';

  @override
  String get stageFile => 'Klaarzetten';

  @override
  String get unstageFile => 'Klaarzetten ongedaan maken';

  @override
  String get stageAll => 'Alle wijzigingen klaarzetten';

  @override
  String get unstageAll => 'Alles klaarzetten ongedaan maken';

  @override
  String get stageChangesToCommit => 'Zet wijzigingen klaar om te committen';

  @override
  String get syncToPrHead => 'Nieuwste PR-commits ophalen';

  @override
  String get syncedToPrHead => 'Gesynchroniseerd met de nieuwste PR-commits';

  @override
  String get syncPrHeadDirty =>
      'Commit of verwijder je wijzigingen voordat je synchroniseert';

  @override
  String get syncPrHeadFailed => 'Kon niet synchroniseren met de PR';

  @override
  String get spaceLabel => 'Ruimte';

  @override
  String get keybindingNewSpace => 'Nieuw ruimte';

  @override
  String get jumpToLatest => 'Naar nieuwste';

  @override
  String get streaming => 'Actief';

  @override
  String get newMessages => 'Nieuw';

  @override
  String get copyLink => 'Link kopiëren';

  @override
  String get linkCopied => 'Link gekopieerd';

  @override
  String get agentResponding => 'Agent reageert';

  @override
  String get agentFinished => 'Agent klaar';

  @override
  String get providerSignOut => 'Afmelden';

  @override
  String get providerWaitingForDeviceCode =>
      'Wachten tot je de code in je browser bevestigt…';

  @override
  String get providerDeviceCodeHint =>
      'Controleer of deze code overeenkomt met die in je browser en keur hem dan goed.';

  @override
  String get providerPlanUsageLoading => 'Plangebruik controleren…';

  @override
  String get providerPlanUsageUnavailable =>
      'Dit plan heeft geen gebruik gemeld.';

  @override
  String providerRemoveKeyConfirmTitle(String provider) {
    return '$provider-API-sleutel verwijderen?';
  }

  @override
  String providerRemoveKeyConfirmBody(String provider) {
    return 'De opgeslagen sleutel wordt verwijderd en kan niet opnieuw worden getoond. Agents die $provider-modellen gebruiken werken pas weer als je een nieuwe plakt.';
  }

  @override
  String providerRemoveConfirmTitle(String provider) {
    return '$provider verwijderen?';
  }

  @override
  String providerRemoveConfirmBody(String provider) {
    return 'De provider en de opgeslagen sleutel worden verwijderd. Agents die aan zijn modellen zijn gekoppeld werken niet meer.';
  }

  @override
  String get providerApiKeyHint => 'Plak een API-sleutel';

  @override
  String get providerApiKeyStoredHint =>
      'Plak nog een API-sleutel om die toe te voegen';

  @override
  String get providerAddAnotherAccount => 'Nog een account toevoegen';

  @override
  String get providerActiveBadge => 'Actief';

  @override
  String get providerSignInExpired => 'Aanmelding verlopen';

  @override
  String get providerOauthAccountFallback => 'OAuth-account';

  @override
  String get providerApiKeyFallback => 'API-sleutel';

  @override
  String get providerRemoveCredentialConfirmTitle =>
      'Deze inloggegevens verwijderen?';

  @override
  String get providerSignOutAccountConfirmTitle => 'Afmelden bij dit account?';

  @override
  String providerCredentialRemoveConfirmBody(String provider) {
    return 'Agents die $provider gebruiken, vallen terug op de andere sleutels en accounts. Zijn die op, dan stoppen ze totdat je er een toevoegt.';
  }

  @override
  String get providerBaseUrlHint => 'Basis-URL (optioneel)';

  @override
  String get addProvider => 'Provider toevoegen';

  @override
  String get noCustomProviders => 'Nog geen aangepaste providers.';

  @override
  String get providerNameLabel => 'Naam';

  @override
  String get apiTypeLabel => 'API-type';

  @override
  String get providerBaseUrlLabel => 'Basis-URL';

  @override
  String get providerApiKeyOptionalHint => 'API-sleutel (optioneel)';

  @override
  String get dialectOpenAiCompatible => 'Compatibel met OpenAI';

  @override
  String get dialectAnthropicCompatible => 'Compatibel met Anthropic';

  @override
  String get removeProviderTooltip => 'Provider verwijderen';

  @override
  String get providerLogInWithBrowser => 'Inloggen via browser';

  @override
  String providerLoginDialogTitle(String provider) {
    return 'Inloggen bij $provider';
  }

  @override
  String providerLoginFailed(String error) {
    return 'Inloggen mislukt: $error';
  }

  @override
  String get providerWaitingForBrowser =>
      'Wachten tot je autoriseert in de browser…';

  @override
  String get providerPasteCodeHint => 'Of plak de code uit je browser';

  @override
  String get providerCompleteLogin => 'Voltooien';

  @override
  String get providerConnectedApiKey => 'Verbonden via API-sleutel';

  @override
  String get providerConnectedOauth => 'Verbonden';

  @override
  String providerConnectedAccount(String account) {
    return 'Verbonden · $account';
  }

  @override
  String get providerLocalReady => 'Lokaal · gereed';

  @override
  String get providerNotConnected => 'Niet verbonden';

  @override
  String get preparingWorkspace => 'Werkruimte voorbereiden…';

  @override
  String provisioningRunningTasks(String repo) {
    return 'Worktree-taken voor $repo worden uitgevoerd…';
  }

  @override
  String provisioningCloningRepo(String repo) {
    return '$repo klonen…';
  }

  @override
  String provisioningCheckingOutPr(String repo) {
    return 'Pull request uitchecken in $repo…';
  }

  @override
  String provisioningSettingUpAgent(String agent) {
    return 'Agent $agent instellen…';
  }

  @override
  String get workspacePrepFailed => 'Instellen mislukt';

  @override
  String get workspacePrepStopped => 'Instellen gestopt';

  @override
  String get stopWorkspacePrep => 'Instellen stoppen';

  @override
  String get stopWorkspacePrepTooltip =>
      'Het instellen van deze werkruimte stoppen';

  @override
  String get stopWorkspacePrepConfirm =>
      'Het instellen van deze werkruimte stoppen? De lopende kloon wordt weggegooid — je kunt het hier opnieuw starten.';

  @override
  String messageWillSendWhenReady(int count) {
    return '$count bericht(en) verzonden wanneer klaar';
  }

  @override
  String get membersNav => 'Leden';

  @override
  String get membersSettingsDescription =>
      'Mensen met toegang tot deze werkruimte: overzicht, uitnodigingen en auditlogboek';

  @override
  String get memberRosterLabel => 'Ledenlijst';

  @override
  String get memberRepoAccessAction => 'Toegang tot repository\'s';

  @override
  String memberRepoAccessTitle(String name) {
    return 'Toegang tot repository\'s van $name';
  }

  @override
  String get roleOwner => 'Eigenaar';

  @override
  String get roleAdmin => 'Beheerder';

  @override
  String get roleMember => 'Lid';

  @override
  String get roleViewer => 'Kijker';

  @override
  String get roleGuest => 'Gast';

  @override
  String get removeMemberTitle => 'Lid verwijderen';

  @override
  String removeMemberConfirm(String name) {
    return '$name uit deze werkruimte verwijderen? De toegang vervalt direct.';
  }

  @override
  String removeMemberDocumentsNotice(int count, String name) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$name is de enige eigenaar van $count documenten. Kies wie ze overneemt.',
      one: '$name is de enige eigenaar van 1 document. Kies wie het overneemt.',
    );
    return '$_temp0';
  }

  @override
  String get removeMemberNewOwnerLabel => 'Nieuwe eigenaar';

  @override
  String get removeMemberCheckFailed =>
      'Kon niet controleren welke documenten dit lid bezit.';

  @override
  String get transferOwnershipAction => 'Eigenaarschap overdragen';

  @override
  String get transferOwnershipTitle => 'Eigenaarschap overdragen';

  @override
  String transferOwnershipConfirm(String name) {
    return '$name eigenaar van deze werkruimte maken? Je wordt beheerder. Alleen een eigenaar kan de werkruimte verwijderen of de rol van een andere beheerder wijzigen.';
  }

  @override
  String get transferOwnershipCta => 'Overdragen';

  @override
  String get auditTrailLabel => 'Auditlogboek van autorisaties';

  @override
  String get auditTrailDescription =>
      'Elke toestemming en elke weigering, aan elkaar gehasht: een gewijzigde of verwijderde regel is detecteerbaar.';

  @override
  String get auditVerifyChain => 'Keten verifiëren';

  @override
  String auditChainIntact(int count) {
    return 'Keten intact — $count regels geverifieerd';
  }

  @override
  String auditChainBroken(int seq, String reason) {
    return 'Keten verbroken bij regel $seq: $reason';
  }

  @override
  String get auditEmpty => 'Nog geen beslissingen vastgelegd.';

  @override
  String get auditDenied => 'Geweigerd';

  @override
  String get auditAllowed => 'Toegestaan';

  @override
  String auditOnBehalfOf(String user) {
    return 'voor $user';
  }

  @override
  String get policyTemplatesLabel => 'Beleidssjablonen';

  @override
  String get policyTemplatesDescription =>
      'Pas een startconfiguratie toe of verplaats die tussen werkruimtes.';

  @override
  String get policyTemplateStrict => 'Strikt';

  @override
  String get policyTemplateBalanced => 'Gebalanceerd';

  @override
  String get policyTemplatePermissive => 'Ruim';

  @override
  String get policyTemplateApply => 'Toepassen';

  @override
  String policyTemplateApplied(int count) {
    return '$count regels toegepast';
  }

  @override
  String get policyExport => 'Beleid kopiëren';

  @override
  String get policyExported => 'Beleid naar het klembord gekopieerd';

  @override
  String get policyImport => 'Beleid plakken';

  @override
  String policyImported(int count) {
    return '$count regels geïmporteerd';
  }

  @override
  String get approveAndRemember => 'Goedkeuren voor 8 uur';

  @override
  String get approveAndRememberTooltip =>
      'Keurt deze actie goed en vraagt 8 uur lang niet meer naar vergelijkbare acties in deze ruimte. Verloopt vanzelf.';

  @override
  String get unknownUserLabel => 'Onbekende gebruiker';

  @override
  String get inviteMember => 'Lid uitnodigen';

  @override
  String get inviteRepoAccessHeader => 'Toegang tot repository\'s';

  @override
  String get inviteRepoAccessExplainer =>
      'Alleen de aangevinkte repository\'s worden gedeeld met de genodigde, op het gekozen niveau. Al het andere blijft verborgen.';

  @override
  String get grantLevelRead => 'Lezen';

  @override
  String get grantLevelReview => 'Review';

  @override
  String get grantLevelWrite => 'Schrijven';

  @override
  String get inviteExpiryLabel => 'Verloopt over';

  @override
  String get expiryOneDay => '1 dag';

  @override
  String get expirySevenDays => '7 dagen';

  @override
  String get expiryThirtyDays => '30 dagen';

  @override
  String get createInviteAction => 'Uitnodiging aanmaken';

  @override
  String get inviteOneTimeCodeLabel => 'Eenmalige code';

  @override
  String get inviteCodeShownOnce =>
      'Deze code wordt maar één keer getoond — kopieer hem nu.';

  @override
  String get inviteLinkLabel => 'Uitnodigingslink';

  @override
  String get inviteRedeemHint =>
      'Deel de code met de genodigde; die wisselt hem in via je server-URL.';

  @override
  String get inviteScanQr => 'Of scan om in te wisselen';

  @override
  String get inviteLoopbackWarningTitle =>
      'De uitnodiging verwijst naar een lokaal adres';

  @override
  String get inviteLoopbackWarningBody =>
      'Medewerkers op andere machines kunnen deze server niet bereiken. Start een tunnel (Instellingen → Integraties → Deze server delen) of verbind met uw netwerk zodat externe gebruikers kunnen verbinden.';

  @override
  String get inviteStatusOpen => 'Open';

  @override
  String get inviteStatusUsed => 'Gebruikt';

  @override
  String get inviteStatusRevoked => 'Ingetrokken';

  @override
  String get inviteStatusExpired => 'Verlopen';

  @override
  String inviteCreatedTime(String time) {
    return 'Aangemaakt $time';
  }

  @override
  String inviteExpiresOn(String date) {
    return 'verloopt op $date';
  }

  @override
  String get noActivityYet => 'Nog geen activiteit';

  @override
  String get couldNotLoadMembers => 'Kan leden niet laden';

  @override
  String get couldNotLoadInvites => 'Kan uitnodigingen niet laden';

  @override
  String get couldNotLoadActivity => 'Kan activiteit niet laden';

  @override
  String get yourDevices => 'Je apparaten';

  @override
  String get yourDevicesDescription =>
      'Clients gekoppeld aan je account op deze server.';

  @override
  String get noOwnDevices =>
      'Er zijn nog geen apparaten aan je account gekoppeld';

  @override
  String get renameDeviceTitle => 'Apparaat hernoemen';

  @override
  String get revokeDeviceTitle => 'Apparaat intrekken';

  @override
  String revokeDeviceConfirm(String label) {
    return '$label intrekken? Het wordt direct losgekoppeld en kan deze server niet meer bereiken.';
  }

  @override
  String devicePairedTime(String time) {
    return 'Gekoppeld $time';
  }

  @override
  String deviceLastSeenTime(String time) {
    return 'Laatst gezien $time';
  }

  @override
  String get deviceNeverSeen => 'Nooit verbonden';

  @override
  String get deviceAwaitingApproval => 'Wacht op goedkeuring';

  @override
  String get profileSectionLabel => 'Profiel';

  @override
  String get displayNameLabel => 'Weergavenaam';

  @override
  String get emailLabel => 'E-mail';

  @override
  String get gitAuthorNameLabel => 'Git-auteursnaam';

  @override
  String get gitAuthorEmailLabel => 'Git-auteurs-e-mail';

  @override
  String get profileSaved => 'Profiel opgeslagen';

  @override
  String get presenceOnline => 'Online';

  @override
  String get presenceIdle => 'Inactief';

  @override
  String get presenceTyping => 'Typt…';

  @override
  String presenceNameStatus(String name, String status) {
    return '$name — $status';
  }

  @override
  String get presenceRailLabel => 'Wie is online';

  @override
  String presencePlusCount(int count) {
    return '+$count';
  }

  @override
  String get dndTooltipOn => 'Niet storen inschakelen';

  @override
  String get dndTooltipOff => 'Niet storen uitschakelen';

  @override
  String get startPresenting => 'Presentatie starten';

  @override
  String get stopPresenting => 'Presentatie stoppen';

  @override
  String spotlightPresentingBanner(String name) {
    return '$name presenteert';
  }

  @override
  String get spotlightLeave => 'Verlaten';

  @override
  String typingIndicator(String name) {
    return '$name is aan het typen…';
  }

  @override
  String get ideTabNotes => 'Notities';

  @override
  String get ideSidebarAllViews => 'Alle weergaven';

  @override
  String ideSidebarAllViewsHidden(int count) {
    return 'Alle weergaven ($count verborgen)';
  }

  @override
  String get ideSidebarPinView => 'Vastmaken aan zijbalk';

  @override
  String get ideSidebarUnpinView => 'Losmaken van zijbalk';

  @override
  String get notesEmptyHint =>
      'Voeg een notitie toe voor iedereen die dit gesprek overneemt…';

  @override
  String get notesEditTooltip => 'Notitie bewerken';

  @override
  String notesUpdatedBy(String name, String time) {
    return 'Bijgewerkt door $name · $time';
  }

  @override
  String notesEditingHint(String name) {
    return '$name is aan het bewerken';
  }

  @override
  String get notesSaveFailed => 'Notitie kon niet worden opgeslagen';

  @override
  String get reactionAddTooltip => 'Reactie toevoegen';

  @override
  String reactionToggleTooltip(String emoji) {
    return 'Reageren met $emoji';
  }

  @override
  String get reactionThumbsUp => 'Duim omhoog';

  @override
  String get reactionThumbsDown => 'Duim omlaag';

  @override
  String get reactionLaugh => 'Lachen';

  @override
  String get reactionHooray => 'Hoera';

  @override
  String get reactionConfused => 'Verward';

  @override
  String get reactionHeart => 'Hart';

  @override
  String get reactionRocket => 'Raket';

  @override
  String get reactionEyes => 'Ogen';

  @override
  String get commentReact => 'Reageren';

  @override
  String get commentResolveThread => 'Thread oplossen';

  @override
  String get commentReopenThread => 'Thread heropenen';

  @override
  String get commentCopyLink => 'Link naar opmerking kopiëren';

  @override
  String get commentCopyMarkdown => 'Kopiëren als Markdown';

  @override
  String get commentCopyThreadMarkdown => 'Thread kopiëren als Markdown';

  @override
  String get commentCopyPrompt => 'Kopiëren als prompt';

  @override
  String get commentCopyThreadPrompt => 'Thread kopiëren als prompt';

  @override
  String get commentSendToAgent => 'Naar agent sturen';

  @override
  String get commentDelete => 'Opmerking verwijderen';

  @override
  String get commentEdit => 'Opmerking bewerken';

  @override
  String get commentActions => 'Opmerkingacties';

  @override
  String get commentDeleteTitle => 'Deze opmerking verwijderen?';

  @override
  String get commentDeleteBody => 'Hij wordt uit de pull request gehaald.';

  @override
  String get commentSentToAgent => 'Naar de agent gestuurd';

  @override
  String get commentSendFailed =>
      'Kon deze opmerking niet naar een agent sturen';

  @override
  String get commentDeleteFailed => 'Kon deze opmerking niet verwijderen';

  @override
  String get autonomyDialLabel => 'Autonomie';

  @override
  String get autonomyProposeOnly => 'Alleen voorstellen';

  @override
  String get autonomyActWithApproval => 'Handelen met goedkeuring';

  @override
  String get autonomyActFreely => 'Vrij handelen';

  @override
  String get autonomyDefaultOption => 'Standaard';

  @override
  String get checkerLabel => 'Controleur';

  @override
  String get checkerNone => 'Geen';

  @override
  String get checkerCaption =>
      'De controleur beoordeelt voltooide runs van andere agents.';

  @override
  String get takeoverTooltip => 'Werkmap overnemen';

  @override
  String get takeoverBannerSelf =>
      'Je hebt de werkmap van dit gesprek overgenomen';

  @override
  String takeoverBannerOther(String name) {
    return '$name heeft de werkmap van dit gesprek overgenomen';
  }

  @override
  String get handBackButton => 'Teruggeven';

  @override
  String get handBackDialogTitle => 'Werkmap teruggeven';

  @override
  String get handBackDialogNoteHint => 'Optionele notitie voor de agent…';

  @override
  String takeoverFailed(String message) {
    return 'Overnemen mislukt: $message';
  }

  @override
  String handBackFailed(String message) {
    return 'Teruggeven mislukt: $message';
  }

  @override
  String get planReject => 'Afwijzen';

  @override
  String get recentLabel => 'Recent';

  @override
  String get cheatSheetTitle => 'Sneltoetsen';

  @override
  String get cheatSheetGlobal => 'Globaal';

  @override
  String get cheatSheetThisScreen => 'Dit scherm';

  @override
  String get cheatSheetReservedInBrowser => 'Gereserveerd door browser';

  @override
  String get keybindingCheatSheet => 'Sneltoetsen';

  @override
  String get keybindingUndo => 'Ongedaan maken';

  @override
  String get keybindingRedo => 'Opnieuw';

  @override
  String get undone => 'Ongedaan gemaakt';

  @override
  String get redone => 'Opnieuw uitgevoerd';

  @override
  String get undoFailed => 'Kan niet ongedaan maken';

  @override
  String get undoLabelTicketEdit => 'ticketbewerking';

  @override
  String get undoLabelMessageEdit => 'berichtbewerking';

  @override
  String get undoLabelTodoStatus => 'taakstatus';

  @override
  String get inboxTitle => 'Postvak in';

  @override
  String get inboxReview => 'Beoordelen';

  @override
  String get inboxOpen => 'Openen';

  @override
  String get inboxAllCaughtUp => 'Je bent helemaal bij';

  @override
  String get inboxGitHubDownTitle => 'GitHub is mogelijk offline';

  @override
  String inboxGitHubDownBody(String status) {
    return 'GitHub meldt: $status. Er kunnen dus pull requests in deze lijst ontbreken in plaats van echt afgerond te zijn.';
  }

  @override
  String get inboxGitHubIdentityTitle =>
      'Kon je GitHub-account niet bevestigen';

  @override
  String get inboxGitHubIdentityBody =>
      'De inbox is gesorteerd op wie je bent op GitHub. Zolang dat niet is geladen blijft de lijst leeg, ook als er pull requests op je wachten.';

  @override
  String get inboxSeverityBlocking => 'Geblokkeerd';

  @override
  String get inboxSeverityWaiting => 'Wachtend';

  @override
  String get inboxSeverityInfo => 'Info';

  @override
  String get inboxSyncFailed => 'Synchronisatie mislukt';

  @override
  String get inboxNeedsYourAttention => 'Vraagt je aandacht';

  @override
  String get inboxSectionNeedsYourReview => 'Wacht op jouw review';

  @override
  String get inboxSectionReturnedToYou => 'Terug naar jou';

  @override
  String get inboxSectionApproved => 'Goedgekeurd';

  @override
  String get inboxSectionDrafts => 'Concepten';

  @override
  String get inboxSectionWaitingForReviewers => 'Wacht op reviewers';

  @override
  String get inboxSectionMergingAndMerged =>
      'Bezig met mergen en recent gemerged';

  @override
  String get inboxSectionWaitingForAuthor => 'Wacht op de auteur';

  @override
  String get inboxColumnTitle => 'Titel';

  @override
  String get inboxColumnChanges => 'Wijzigingen';

  @override
  String get inboxColumnUpdated => 'Bijgewerkt';

  @override
  String get inboxReviewApproved => 'Goedgekeurd';

  @override
  String get inboxReviewChangesRequested => 'Wijzigingen gevraagd';

  @override
  String get inboxHeroSubtitle =>
      'Elke pull request die jou aangaat, gesorteerd op wat hierna komt.';

  @override
  String inboxHeroNeedsReview(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pull requests wachten op jouw review',
      one: '1 pull request wacht op jouw review',
    );
    return '$_temp0';
  }

  @override
  String inboxHeroReturnedToYou(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count terug bij jou',
      one: '1 terug bij jou',
    );
    return '$_temp0';
  }

  @override
  String get optimisticChangeReverted =>
      'Die wijziging is niet opgeslagen en teruggedraaid';

  @override
  String get offlinePendingLabel => 'in behandeling';

  @override
  String get offlineSyncingLabel => 'synchroniseren';

  @override
  String get copyLinkLabel => 'Link naar deze pagina kopiëren';

  @override
  String get agentsSectionLabel => 'Agenten';

  @override
  String get fleetWorkersTitle => 'Workers';

  @override
  String get fleetWorkersSubtitle =>
      'Machines beschikbaar om taken uit te voeren';

  @override
  String get fleetJobsTitle => 'Jobs';

  @override
  String get fleetJobsSubtitle => 'Werk verdeeld over de vloot';

  @override
  String get fleetNoWorkers =>
      'Nog geen workers — een tweede machine die `cc_worker --server <url>` draait, sluit zich aan bij de vloot.';

  @override
  String get fleetNoJobs => 'Geen jobs.';

  @override
  String get fleetError => 'Kan de vloot niet laden';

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
    return 'Hartslag $time';
  }

  @override
  String get fleetNoHeartbeat => 'Nog geen hartslag';

  @override
  String fleetLastErrorLabel(String error) {
    return 'Laatste fout: $error';
  }

  @override
  String get fleetDrain => 'Leegmaken';

  @override
  String get fleetResume => 'Hervatten';

  @override
  String get fleetRevoke => 'Intrekken';

  @override
  String get fleetRemove => 'Verwijderen';

  @override
  String get fleetRevokeTitle => 'Worker intrekken?';

  @override
  String fleetRevokeBody(String name) {
    return '$name intrekken? De sessie eindigt en actieve jobs worden opnieuw toegewezen.';
  }

  @override
  String get fleetRemoveTitle => 'Worker verwijderen?';

  @override
  String fleetRemoveBody(String name) {
    return '$name uit de vloot verwijderen? Hiermee wordt het record verwijderd.';
  }

  @override
  String get fleetActionFailed => 'Actie mislukt';

  @override
  String get fleetJobUnassigned => 'Niet toegewezen';

  @override
  String fleetJobAttempts(int attempts, int max) {
    return '$attempts/$max pogingen';
  }

  @override
  String get fleetPlacementReasons => 'Plaatsingsbeslissingen';

  @override
  String get fleetNoPlacements => 'Nog geen plaatsingsbeslissingen.';

  @override
  String get fleetStatusOnline => 'Online';

  @override
  String get fleetStatusDraining => 'Leegmaken';

  @override
  String get fleetStatusOffline => 'Offline';

  @override
  String get fleetStatusIncompatible => 'Incompatibel';

  @override
  String get fleetStatusRevoked => 'Ingetrokken';

  @override
  String get fleetJobStatusQueued => 'In wachtrij';

  @override
  String get fleetJobStatusRunning => 'Actief';

  @override
  String get fleetJobStatusSucceeded => 'Geslaagd';

  @override
  String get fleetJobStatusFailed => 'Mislukt';

  @override
  String get fleetJobStatusCancelled => 'Geannuleerd';

  @override
  String get evalsNoSuites => 'Nog geen evaluatiesuites.';

  @override
  String get evalsError => 'Kan evaluaties niet laden';

  @override
  String get evalsStarterBadge => 'Starter';

  @override
  String evalsDefaultBatch(int count) {
    return 'Standaardbatch van $count';
  }

  @override
  String get evalsRecentRuns => 'Recente runs';

  @override
  String get evalsNoRuns => 'Nog geen runs.';

  @override
  String get evalsPassRate => 'Slagingspercentage';

  @override
  String evalsBatchTimes(int count) {
    return '× $count';
  }

  @override
  String evalsTriggeredBy(String who) {
    return 'door $who';
  }

  @override
  String evalsRunFinished(String rate) {
    return 'Evaluatie voltooid — $rate geslaagd';
  }

  @override
  String get evalsRunFailed => 'Kan de suite niet uitvoeren';

  @override
  String get evalsRun => 'Uitvoeren';

  @override
  String get evalsStatusQueued => 'In wachtrij';

  @override
  String get evalsStatusRunning => 'Actief';

  @override
  String get evalsStatusPassed => 'Geslaagd';

  @override
  String get evalsStatusFailed => 'Mislukt';

  @override
  String get bannerCalendarReconnect => 'Opnieuw verbinden';

  @override
  String get bannerView => 'Weergeven';

  @override
  String get soundscapeTitle => 'Klanklandschappen';

  @override
  String get soundscapePlay => 'Afspelen';

  @override
  String get soundscapePause => 'Pauzeren';

  @override
  String get soundscapeMoodLabel => 'Sfeer';

  @override
  String get soundscapeMoodFocus => 'Focus';

  @override
  String get soundscapeMoodRelax => 'Ontspanning';

  @override
  String get soundscapeMoodSleep => 'Slaap';

  @override
  String get soundscapeMoodRise => 'Stijging';

  @override
  String get soundscapeVolumeLabel => 'Volume';

  @override
  String get soundscapeTuneLabel => 'Afstemming';

  @override
  String get soundscapeTuneMellow => 'Zacht';

  @override
  String get soundscapeTuneBright => 'Helder';

  @override
  String get soundscapeTuneEnergetic => 'Energiek';

  @override
  String get soundscapeTuneSpacy => 'Ruimtelijk';

  @override
  String get soundscapeTuneResetHint => 'Dubbeltik om te herstellen';

  @override
  String get soundscapeSceneLabel => 'Speelt nu af';

  @override
  String get soundscapeSceneLoading => 'De sfeer wordt afgestemd…';

  @override
  String soundscapeTemperature(int degrees) {
    return '$degrees °C';
  }

  @override
  String get soundscapeLocationLabel => 'Locatie';

  @override
  String get soundscapeLocationDetecting => 'Locatie detecteren…';

  @override
  String get soundscapeLocationAutoNote => 'De locatie komt van dit apparaat.';

  @override
  String get soundscapeRefreshWeather => 'Weer vernieuwen';

  @override
  String get soundscapeAutoStartLabel => 'Starten met focusmodus';

  @override
  String get soundscapeAutoStartDescription =>
      'Speel automatisch een klanklandschap af wanneer je een focussessie start.';

  @override
  String get soundscapeReturnToApp => 'Terug naar app';

  @override
  String get soundscapePopOut => 'Speler losmaken';

  @override
  String get discussion => 'Discussie';

  @override
  String get chat => 'Chat';

  @override
  String get saving => 'Opslaan…';

  @override
  String get saved => 'Opgeslagen';

  @override
  String get saveFailed => 'Opslaan mislukt';

  @override
  String get commitAndPush => 'Committen & pushen';

  @override
  String get commit => 'Committen';

  @override
  String get commitAmend => 'Committen (wijzigen)';

  @override
  String get commitAndSync => 'Committen & synchroniseren';

  @override
  String get scmSyncChanges => 'Wijzigingen synchroniseren';

  @override
  String get scmPublishBranch => 'Branch publiceren';

  @override
  String get scmSyncFailed => 'Synchroniseren mislukt';

  @override
  String get scmSyncDirty =>
      'Commit of verwerp wijzigingen voordat je synchroniseert';

  @override
  String get scmSynced => 'Gesynchroniseerd';

  @override
  String get scmPushRefused => 'Push is geweigerd';

  @override
  String get scmPulledPushRefused => 'Opgehaald, maar de push is geweigerd';

  @override
  String get scmPushRefusedHint =>
      'De remote of een hook heeft de update geweigerd';

  @override
  String get scmSelectBranch => 'Selecteer een branch om uit te checken';

  @override
  String get scmCreateBranch => 'Nieuwe branch maken…';

  @override
  String get scmCreateBranchFrom => 'Nieuwe branch maken vanaf…';

  @override
  String get scmCheckoutDetached => 'Los uitchecken…';

  @override
  String get scmBranchName => 'Branchnaam';

  @override
  String get scmCreateBranchTitle => 'Branch maken';

  @override
  String scmFromRef(String ref) {
    return 'Vanaf ⁨$ref⁩';
  }

  @override
  String get scmCheckoutFailed => 'Kan niet van branch wisselen';

  @override
  String get scmCheckoutDirty =>
      'Commit of verwerp wijzigingen voordat je van branch wisselt';

  @override
  String scmSwitchedToBranch(String branch) {
    return 'Gewisseld naar ⁨$branch⁩';
  }

  @override
  String scmDetachedAt(String ref) {
    return 'Los bij ⁨$ref⁩';
  }

  @override
  String get scmDetachedHead => 'Losse HEAD';

  @override
  String get scmNoBranches => 'Geen overeenkomende branches';

  @override
  String get scmBranches => 'Branches';

  @override
  String get scmRemoteBranches => 'Externe branches';

  @override
  String get scmTags => 'Tags';

  @override
  String get scmPickStartPoint => 'Selecteer een startpunt';

  @override
  String get scmSwitchBranch => 'Wissel van branch';

  @override
  String get scmPullConflictTitle => 'Ophalen zou een conflict geven';

  @override
  String scmPullConflictBody(int count, String branch) {
    return '$count commits ophalen naar ⁨$branch⁩ zou botsen met het werk in deze kopie.';
  }

  @override
  String get scmAskAi => 'Vraag AI';

  @override
  String scmResolveConflictPrompt(String branch, String repo, int count) {
    return 'Haal ⁨$branch⁩ op in ⁨$repo⁩. De branch loopt $count commits achter op upstream en het ophalen botst met het lokale werk. Los de conflicten op en rond het ophalen af.';
  }

  @override
  String commitMessageOnBranch(String shortcut, String branch) {
    return 'Bericht ($shortcut om te committen op “$branch”)';
  }

  @override
  String get committed => 'Gecommit';

  @override
  String get commitAmended => 'Commit gewijzigd';

  @override
  String get commitFailed => 'Committen mislukt';

  @override
  String get moreCommitActions => 'Meer commit-acties';

  @override
  String get sourceControl => 'Broncodebeheer';

  @override
  String get openInEditor => 'Openen in editor';

  @override
  String get regexTesterTitle => 'Reguliere expressie testen';

  @override
  String get regexTesterHint => 'Typ een voorbeeld';

  @override
  String get regexMatch => 'Overeenkomst';

  @override
  String get regexNoMatch => 'Geen overeenkomst';

  @override
  String get regexInvalidPattern => 'Ongeldig patroon';

  @override
  String get symbolLookupNone =>
      'Geen definitie in de index of deze pull request';

  @override
  String get symbolLookupInDiff => 'Gevonden in deze pull request';

  @override
  String get symbolLookupFromBase =>
      'Van de basischeckout — de worktree van deze PR is nog niet geïndexeerd';

  @override
  String get symbolImplementations => 'Implementaties';

  @override
  String symbolCallersCount(int count) {
    return '$count aanroepers';
  }

  @override
  String get commitMessageHint => 'Commitbericht';

  @override
  String get pushedToPr => 'Naar de PR gepusht';

  @override
  String get pushFailed => 'Pushen mislukt';

  @override
  String get reviewFindings => 'Bevindingen';

  @override
  String get treeLabel => 'Structuur';

  @override
  String get diffViewSettings => 'Diff-weergave-instellingen';

  @override
  String get splitViewLabel => 'Gesplitst';

  @override
  String get unifiedViewLabel => 'Samengevoegd';

  @override
  String get wrapLines => 'Regelterugloop';

  @override
  String get shiftClickSelectRange => 'Shift-klik om een bereik te selecteren';

  @override
  String diffFilesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bestanden',
      one: '1 bestand',
    );
    return '$_temp0';
  }

  @override
  String prComplexityLoc(String loc) {
    return '$loc LOC';
  }

  @override
  String prComplexityTooltipSmall(String files, int minutes) {
    return 'Kleine PR — $files, ~$minutes min review';
  }

  @override
  String prComplexityTooltipMedium(String files, int minutes) {
    return 'Middelgrote PR — $files, reserveer ~$minutes min review';
  }

  @override
  String prComplexityTooltipLarge(String files) {
    return 'Grote PR — $files, overweeg te splitsen voor de review';
  }

  @override
  String get searchInFiles => 'Zoeken in bestanden';

  @override
  String get showFileList => 'Bestandenlijst tonen';

  @override
  String get searchInFilesHintField => 'Zoeken in bestanden…';

  @override
  String get searchInFilesHint => 'Zoeken in de bestanden van de pull request';

  @override
  String get searchInWholeRepo => 'Zoeken in de hele repository';

  @override
  String get searchInThisPullRequest => 'Zoeken in deze pull request';

  @override
  String get searchNoResults => 'Geen resultaten';

  @override
  String searchResultsCount(int count, int files) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count resultaten',
      one: '1 resultaat',
    );
    String _temp1 = intl.Intl.pluralLogic(
      files,
      locale: localeName,
      other: '$files bestanden',
      one: '1 bestand',
    );
    return '$_temp0 in $_temp1';
  }

  @override
  String get discardChangesTitle => 'Wijzigingen verwerpen?';

  @override
  String discardChangesMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bestanden',
      one: '1 bestand',
    );
    return '$_temp0 terugzetten naar HEAD? Dit kan niet ongedaan worden gemaakt.';
  }

  @override
  String get discardAll => 'Alles verwerpen';

  @override
  String get discardFailed => 'Wijzigingen konden niet worden verworpen';

  @override
  String discardedFiles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bestanden verworpen',
      one: '1 bestand verworpen',
    );
    return '$_temp0';
  }

  @override
  String discardedWithSkipped(int reverted, int skipped) {
    String _temp0 = intl.Intl.pluralLogic(
      reverted,
      locale: localeName,
      other: '$reverted bestanden verworpen',
      one: '1 bestand verworpen',
    );
    return '$_temp0; $skipped overgeslagen (niet gevolgd)';
  }

  @override
  String get prWorktreeUnavailable => 'Werkruimte niet gereed';

  @override
  String get prWorktreeUnavailableHint =>
      'Het voorbereiden van de bestanden van de pull request is mislukt. Open de pull request opnieuw om het nog eens te proberen.';

  @override
  String get timestampRelativeLabel => 'Relatief';

  @override
  String get timestampRawLabel => 'Tijdstempel';

  @override
  String get previewDeployment => 'Preview-implementatie';

  @override
  String previewDeploymentTab(String site) {
    return 'Preview: $site';
  }

  @override
  String get askForReview => 'Review vragen…';

  @override
  String get closePrsConfirmTitle => 'Pull requests sluiten?';

  @override
  String closePrsConfirmBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pull requests sluiten?',
      one: '1 pull request sluiten?',
    );
    return '$_temp0';
  }

  @override
  String closedCountPrs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pull requests gesloten',
      one: '1 pull request gesloten',
    );
    return '$_temp0';
  }

  @override
  String assignedCountPrs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pull requests toegewezen',
      one: '1 pull request toegewezen',
    );
    return '$_temp0';
  }

  @override
  String requestedReviewCountPrs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Review gevraagd voor $count pull requests',
      one: 'Review gevraagd voor 1 pull request',
    );
    return '$_temp0';
  }

  @override
  String bulkActionPartialFailure(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count acties mislukt',
      one: '1 actie mislukt',
    );
    return '$_temp0';
  }

  @override
  String get diagram => 'Diagram';

  @override
  String get diagramViewSource => 'Bron weergeven';

  @override
  String get diagramHideSource => 'Bron verbergen';

  @override
  String diagramPreviewUnavailable(String reason) {
    return 'Diagramvoorbeeld niet beschikbaar ($reason)';
  }

  @override
  String get planUnavailable => 'Plan niet beschikbaar';

  @override
  String planStepCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count stappen',
      one: '1 stap',
    );
    return '$_temp0';
  }

  @override
  String get planApproveAndRun => 'Goedkeuren en uitvoeren';

  @override
  String get planStatusProposed => 'Plan';

  @override
  String get planStatusApproved => 'Plan goedgekeurd';

  @override
  String get planStatusRejected => 'Plan afgewezen';

  @override
  String get planStatusSuperseded => 'Plan vervangen';

  @override
  String planRevisionLabel(int revision) {
    return 'Revisie $revision';
  }

  @override
  String get planOpen => 'Plan openen';

  @override
  String get planTabTitle => 'Plan';

  @override
  String get planRefineTitle => 'Plan bijsturen';

  @override
  String get planRefineHint => 'Wat moet er veranderen?';

  @override
  String get planRejectTitle => 'Het plan afwijzen';

  @override
  String get planRejectReasonHint => 'Waarom? (optioneel)';

  @override
  String get planStepsHeading => 'Stappen';

  @override
  String get planClarificationsHeading => 'Verduidelijkingen';

  @override
  String planDependsOn(String steps) {
    return 'Hangt af van $steps';
  }

  @override
  String get modeDegraded => 'Beperkt';

  @override
  String modeDegradedTooltip(String mode, String adapter) {
    return 'De modus $mode op $adapter vertrouwt alleen op de sandbox; de eigen bestandstools van de agent worden niet onderschept.';
  }

  @override
  String get artifactUnavailable => 'Artefact niet beschikbaar';

  @override
  String artifactRevisionLabel(int count) {
    return '$count revisies';
  }

  @override
  String get artifactShowMore => 'Meer weergeven';

  @override
  String get artifactShowLess => 'Minder weergeven';

  @override
  String get artifactCopy => 'Kopiëren';

  @override
  String get artifactCopied => 'Artefact gekopieerd';

  @override
  String get artifactsTabLabel => 'Artefacten';

  @override
  String get ideTabMemory => 'Geheugen';

  @override
  String get spaceMemoryEmptyTitle => 'Deze ruimte heeft nog geen geheugen';

  @override
  String get spaceMemoryEmptyBody =>
      'Elke run in deze ruimte leest zijn geheugen voordat hij start. Schrijf beslissingen, afspraken en waar dingen staan op, en voeg de tickets en documenten toe die ertoe doen.';

  @override
  String get spaceMemoryEmptyReadOnly =>
      'Elke run in deze ruimte leest zijn geheugen voordat hij start. Niemand heeft het nog geschreven.';

  @override
  String get spaceMemoryWrite => 'Geheugen schrijven';

  @override
  String get spaceMemoryEdit => 'Bewerken';

  @override
  String get spaceMemoryEditorHint =>
      'Beslissingen, afspraken, waar dingen staan, open vragen…';

  @override
  String spaceMemoryUpdatedBy(String name, String time) {
    return 'Bijgewerkt door $name $time';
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
      other: '$countString van $limitString tekens',
      one: '$countString van 1 teken',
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
          '$overString tekens over de limiet. Houd het geheugen kort en voeg voor langer materiaal een document toe.',
      one:
          '1 teken over de limiet. Houd het geheugen kort en voeg voor langer materiaal een document toe.',
    );
    return '$_temp0';
  }

  @override
  String get spaceMemoryReadOnly =>
      'Je kunt dit geheugen lezen maar niet wijzigen.';

  @override
  String get spaceMemoryConflictTitle =>
      'Het geheugen is gewijzigd terwijl je bewerkte';

  @override
  String get spaceMemoryConflictBody =>
      'Vergelijk de opgeslagen versie met je concept en laad daarna de opgeslagen versie of sla je concept erover op.';

  @override
  String get spaceMemoryConflictLatest => 'Opgeslagen versie';

  @override
  String get spaceMemoryConflictDraft => 'Je concept';

  @override
  String get spaceMemoryConflictReload => 'Opgeslagen versie laden';

  @override
  String get spaceMemoryConflictOverwrite => 'Mijn concept erover opslaan';

  @override
  String get spaceMemoryAttachmentsTitle => 'Bijgevoegd';

  @override
  String spaceMemoryAttachmentsCount(int count, int limit) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);
    final intl.NumberFormat limitNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String limitString = limitNumberFormat.format(limit);

    return '$countString van $limitString';
  }

  @override
  String get spaceMemoryAttachmentsEmpty =>
      'Voeg de tickets en documenten toe die elke run in deze ruimte moet kennen.';

  @override
  String get spaceMemoryAttach => 'Bijvoegen';

  @override
  String spaceMemoryAttachmentsFull(int limit) {
    final intl.NumberFormat limitNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String limitString = limitNumberFormat.format(limit);

    String _temp0 = intl.Intl.pluralLogic(
      limit,
      locale: localeName,
      other:
          'Het geheugen bevat maximaal $limitString bijlagen. Verwijder er één om een andere toe te voegen.',
      one:
          'Het geheugen bevat maximaal 1 bijlage. Verwijder die om een andere toe te voegen.',
    );
    return '$_temp0';
  }

  @override
  String get spaceMemoryAttachmentNotReadable => 'Niet leesbaar voor jou';

  @override
  String get spaceMemoryAttachmentMissing => 'Verwijderd of in de prullenbak';

  @override
  String get spaceMemoryKindTicket => 'Ticket';

  @override
  String get spaceMemoryKindDocument => 'Document';

  @override
  String spaceMemoryAttachmentLabel(String title, String state) {
    return '$title · $state';
  }

  @override
  String get spaceMemoryPickerTitle => 'Bijvoegen aan het ruimtegeheugen';

  @override
  String get spaceMemoryPickerSearch => 'Tickets en documenten zoeken';

  @override
  String get spaceMemoryPickerTickets => 'Tickets';

  @override
  String get spaceMemoryPickerDocuments => 'Documenten';

  @override
  String get spaceMemoryPickerNoMatches => 'Niets gevonden';

  @override
  String get spaceMemoryPickerAttached => 'Bijgevoegd';

  @override
  String get spaceMemoryRefusalConflict =>
      'Het geheugen is gewijzigd sinds je het opende. Laad de opgeslagen versie en probeer het opnieuw.';

  @override
  String get spaceMemoryRefusalTooLong =>
      'Het geheugen is te lang. Houd het kort en voeg voor langer materiaal een document toe.';

  @override
  String get spaceMemoryRefusalAttachmentsFull =>
      'Het geheugen bevat al zoveel bijlagen als het kan. Verwijder er eerst één.';

  @override
  String get artifactsEmptyTitle => 'Nog geen artefacten';

  @override
  String get artifactsEmptyBody =>
      'Wanneer een agent hier een tabel, diagram of grafiek publiceert, verschijnt die in deze lijst.';

  @override
  String get artifactRevisionPickerLabel => 'Revisie';

  @override
  String get artifactRestoreRevision => 'Deze revisie herstellen';

  @override
  String get artifactOpenInTab => 'In tabblad openen';

  @override
  String get artifactTitleFallback => 'Artefact';

  @override
  String get providerGenerationLabel => 'Standaardwaarden voor generatie';

  @override
  String get providerGenerationHint =>
      'Laat een veld leeg om de standaardwaarde van het endpoint te gebruiken. Modellen publiceren hun eigen uitvoerlimieten en sampling-recepten; andere waarden kunnen ze verslechteren.';

  @override
  String get providerMaxTokensLabel => 'Max. uitvoertokens';

  @override
  String get addModel => 'Model toevoegen';

  @override
  String get modelListTitle => 'Modellijst';

  @override
  String get railProvidersGroup => 'Providers';

  @override
  String get railCustomProvidersGroup => 'Aangepaste providers';

  @override
  String get editModelSettings => 'Model bewerken';

  @override
  String get modelIdLabel => 'Model-ID';

  @override
  String get modelIdImmutableHint =>
      'De identifier die het endpoint serveert; vast zodra vermeld.';

  @override
  String get contextWindowLabel => 'Contextvenster';

  @override
  String get inputTypesLabel => 'Invoertypen';

  @override
  String get outputTypesLabel => 'Uitvoertypen';

  @override
  String get modalityText => 'Tekst';

  @override
  String get modalityImage => 'Afbeelding';

  @override
  String get modalityAudio => 'Audio';

  @override
  String get modalityVideo => 'Video';

  @override
  String get modalityPdf => 'PDF';

  @override
  String get modelOverrideReset => 'Terugzetten naar automatisch';

  @override
  String get modelOverrideEdited => 'Bewerkt';

  @override
  String get manualModelBadge => 'Handmatig toegevoegd';

  @override
  String get modelIdRequired => 'Voer een model-ID in.';

  @override
  String get modelTokensInvalid => 'Voer een positief geheel aantal tokens in.';

  @override
  String get removeModelAction => 'Model verwijderen';

  @override
  String removeModelConfirmTitle(String model) {
    return '$model verwijderen?';
  }

  @override
  String get removeModelConfirmBody =>
      'Het model verdwijnt uit de lijst en agents die eraan zijn vastgezet werken niet meer. De provider blijft ongewijzigd.';

  @override
  String get addModelProviderTitle => 'Modelprovider toevoegen';

  @override
  String get addModelProviderDescription =>
      'Configureer een aangepast API-endpoint en zijn modellen.';

  @override
  String get modelListEmptyHint =>
      'Geen modellen geconfigureerd. Voeg een model toe om het in de chat te gebruiken.';

  @override
  String get addProviderModelsHint =>
      'Modellen worden live opgehaald zodra het endpoint antwoordt. Voeg er alleen met de hand een toe als het zijn eigen modellen niet kan opsommen.';

  @override
  String get providerTemperatureLabel => 'Temperatuur';

  @override
  String get providerTopPLabel => 'Top-p';

  @override
  String get providerTopKLabel => 'Top-k';

  @override
  String get providerGenerationSaved =>
      'Standaardwaarden voor generatie opgeslagen';

  @override
  String get providerGenerationInvalid =>
      'Controleer de waarden: max. uitvoertokens en top-k moeten positief zijn, temperatuur 0–2, top-p 0–1.';

  @override
  String get providerGenerationOverridden => 'Aangepast';

  @override
  String get branchNotPushed => 'niet gepusht';

  @override
  String branchNotOnRemote(String branch) {
    return '“$branch” bestaat alleen in dit gesprek';
  }

  @override
  String get branchNotOnRemoteHint =>
      'GitHub heeft deze branch nooit gezien, dus een pull request kan hem nog niet gebruiken. Publiceren pusht de commits die al in de worktree staan — niet-gecommitte wijzigingen blijven ongemoeid.';

  @override
  String get publishBranch => 'Branch publiceren';

  @override
  String branchPublished(String branch) {
    return '“$branch” gepubliceerd naar origin';
  }

  @override
  String branchPublishedWithUncommitted(int count) {
    return 'Branch gepubliceerd. $count niet-gecommitte wijziging(en) zijn niet meegenomen.';
  }

  @override
  String get composePrLoadingBranches => 'Branches laden van GitHub…';

  @override
  String get composePrBranchesFailed =>
      'Kon branches niet laden van GitHub. Typ een branchnaam of controleer de GitHub-verbinding.';

  @override
  String get composePrSubtitleFromSpace =>
      'Vanuit de branch van dit gesprek — publiceer hem eerst als GitHub hem niet kent';

  @override
  String get obsTabInsights => 'Overzicht';

  @override
  String get obsTabLive => 'Live';

  @override
  String get obsTabQuality => 'Kwaliteit';

  @override
  String get obsTabUsage => 'Gebruik';

  @override
  String get obsUsageTotalTokens => 'Totaal aantal tokens';

  @override
  String get obsUsagePeakTokens => 'Piek aan tokens';

  @override
  String get obsUsageLongestSession => 'Langste sessie';

  @override
  String get obsUsageCurrentStreak => 'Huidige reeks';

  @override
  String get obsUsageLongestStreak => 'Langste reeks';

  @override
  String obsUsageDayCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dagen',
      one: '1 dag',
      zero: '0 dagen',
    );
    return '$_temp0';
  }

  @override
  String get obsUsageTokenActivity => 'Tokenactiviteit';

  @override
  String get obsUsageActivityModeLabel => 'Modus voor tokenactiviteit';

  @override
  String get obsUsageModeDaily => 'Dagelijks';

  @override
  String get obsUsageModeWeekly => 'Wekelijks';

  @override
  String get obsUsageModeCumulative => 'Cumulatief';

  @override
  String get obsUsageTimeRange => 'Tijdsbereik';

  @override
  String get obsUsageTrendTitle => 'Dagelijkse tokentrend';

  @override
  String get obsUsageModelUsage => 'Gebruik per model';

  @override
  String get obsUsageTokensLabel => 'tokens';

  @override
  String get obsUsageNoActivity => 'Nog geen tokengebruik geregistreerd';

  @override
  String get obsUsageOtherModels => 'Overige';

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
    return 'Tokenactiviteit van $start tot $end. $activeDays actieve dagen. Drukste dag: $peak tokens.';
  }

  @override
  String get obsScreenSubtitle =>
      'Live agentbesturing, kostentoerekening, quota\'s en kwaliteitssignalen';

  @override
  String get obsRangeLast24h => 'Laatste 24 uur';

  @override
  String get obsRangeLast7d => 'Laatste 7 dagen';

  @override
  String get obsRangeLast30d => 'Laatste 30 dagen';

  @override
  String get obsRangeAll => 'Alles';

  @override
  String get obsAddFilter => 'Filter toevoegen';

  @override
  String get obsFilterModel => 'Model';

  @override
  String get obsFilterStatus => 'Status';

  @override
  String get obsFilterRole => 'Rol';

  @override
  String get obsKpiTotalRuns => 'Totaal runs';

  @override
  String get obsKpiTotalCost => 'Totale kosten';

  @override
  String get obsKpiErrorRate => 'Foutpercentage';

  @override
  String get obsKpiCacheRate => 'Cache-percentage';

  @override
  String get obsKpiTokensPerSec => 'Tokens / s';

  @override
  String get obsKpiAvgLatency => 'Gem. latentie';

  @override
  String get obsKpiTtft => 'Tijd tot eerste token';

  @override
  String obsDeltaVsPrevious(String delta) {
    return '$delta vs vorige periode';
  }

  @override
  String get obsChartActivity => 'Activiteit';

  @override
  String get obsChartCost => 'Kosten in de tijd';

  @override
  String get obsLegendRuns => 'Runs';

  @override
  String get obsLegendErrors => 'Fouten';

  @override
  String get obsAgentsTitle => 'Agents';

  @override
  String get obsShowFewerConversations => 'Minder tonen';

  @override
  String get obsConversationsTitle => 'Gesprekken';

  @override
  String obsShowAllConversations(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Toon alle $count gesprekken',
      one: 'Toon 1 gesprek',
    );
    return '$_temp0';
  }

  @override
  String get obsColConversation => 'Gesprek';

  @override
  String get obsFilterConversation => 'Gesprek';

  @override
  String get obsRunsTitle => 'Runs';

  @override
  String get obsNoRunsInRange => 'Geen runs in deze periode';

  @override
  String get obsColTime => 'Tijd';

  @override
  String get obsColAgent => 'Agent';

  @override
  String get obsColStatus => 'Status';

  @override
  String get obsColModel => 'Model';

  @override
  String get obsColDuration => 'Duur';

  @override
  String get obsColTokens => 'Tokens';

  @override
  String get obsColCost => 'Kosten';

  @override
  String get obsColErrors => 'Fouten';

  @override
  String get obsColRuns => 'Runs';

  @override
  String get obsColAvgLatency => 'Gem. latentie';

  @override
  String get obsColLastActive => 'Laatst actief';

  @override
  String get obsStatusPending => 'In wachtrij';

  @override
  String get obsStatusRunning => 'Actief';

  @override
  String get obsStatusCompleted => 'Voltooid';

  @override
  String get obsStatusError => 'Fout';

  @override
  String get obsRosterEmpty => 'Nog geen agents';

  @override
  String get obsRosterEmptyDescription =>
      'Start een agent en deze verschijnt hier live — status, huidig hulpmiddel, tokens, kosten.';

  @override
  String get obsKillAgent => 'Agent stoppen';

  @override
  String get obsRosterTokensLabel => 'tok';

  @override
  String get obsCostByRoleTitle => 'Kosten per rol';

  @override
  String get obsCostByRoleSubtitle =>
      'Waar deze werkruimte aan besteedt, per agentrol';

  @override
  String get obsRoleMain => 'Hoofdagent';

  @override
  String get obsRoleSubagents => 'Subagents';

  @override
  String obsRoleSplitCaption(String main, String sub) {
    return 'Hoofd: $main · subagents: $sub';
  }

  @override
  String get obsTotal => 'Totaal';

  @override
  String get obsTokenModelTitle => 'Tokenmodel (5 assen)';

  @override
  String get obsTokenModelSubtitle =>
      'Alle tokens die deze werkruimte heeft besteed, per as';

  @override
  String get obsAxisInput => 'Invoer';

  @override
  String get obsAxisOutput => 'Uitvoer';

  @override
  String get obsAxisReasoning => 'Redenering';

  @override
  String get obsAxisCacheRead => 'Cache-lezing';

  @override
  String get obsAxisCacheWrite => 'Cache-schrijving';

  @override
  String get obsTotalTokens => 'Totaal tokens';

  @override
  String get obsCacheDiscountNote =>
      'Uit de cache gelezen tokens worden met korting gefactureerd en kosten daarom veel minder dan hetzelfde volume nieuwe invoer.';

  @override
  String get obsByModelTitle => 'Per model';

  @override
  String get obsByModelSubtitle => 'Token- en kostengebruik per model';

  @override
  String get obsNoModelUsage => 'Nog geen modelgebruik geregistreerd.';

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
  String get obsPerRunTitle => 'Per run';

  @override
  String get obsPerRunSubtitle => 'Typische tokenkosten van één run';

  @override
  String get obsMedianRunTokens => 'Mediaan tokens per run';

  @override
  String get obsMedianRunTokensSub => 'Mediaan over alle runs';

  @override
  String get obsRunsInWorkspace => 'In deze werkruimte';

  @override
  String get obsCostShare => 'Kostenaandeel';

  @override
  String get obsQuotaConfiguredLimits => 'Geconfigureerde limieten';

  @override
  String get obsQuotaConfiguredLimitsSubtitle =>
      'Gebruik ten opzichte van de ingestelde grenzen, slechtste status eerst.';

  @override
  String get obsQuotaAddLimit => 'Limiet toevoegen';

  @override
  String get obsQuotaNoLimits =>
      'Nog geen quotalimieten geconfigureerd — voeg er een toe om het gebruik ten opzichte van een grens te volgen.';

  @override
  String obsQuotaRemoveSemantic(String title) {
    return 'Limiet $title verwijderen';
  }

  @override
  String obsQuotaResetDetail(String duration, String status) {
    return 'Reset over $duration · $status';
  }

  @override
  String get obsQuotaUsageWindows => 'Gebruiksvensters';

  @override
  String get obsQuotaUsageWindowsSubtitle =>
      'Waargenomen gebruik over alle providers, zonder grens.';

  @override
  String get obsQuotaNoUsage => 'Nog geen gebruik geregistreerd.';

  @override
  String get obsQuotaTokensUsed => 'Gebruikte tokens';

  @override
  String get obsQuotaRequests => 'Verzoeken';

  @override
  String get obsQuotaUnitTokens => 'tokens';

  @override
  String get obsQuotaUnitRequests => 'verzoeken';

  @override
  String get obsQuotaUnitCost => 'kosten';

  @override
  String get obsQuotaAddLimitTitle => 'Quotalimiet toevoegen';

  @override
  String get obsQuotaProviderLabel => 'Provider';

  @override
  String get obsQuotaWindowLabel => 'Venster';

  @override
  String get obsQuotaUnitLabel => 'Eenheid';

  @override
  String obsQuotaLimitLabel(String unit) {
    return 'Limiet ($unit)';
  }

  @override
  String get obsQuotaCentsHint => 'In Amerikaanse centen (500 = \$5,00).';

  @override
  String get obsQuotaStatusOk => 'Ok';

  @override
  String get obsQuotaStatusWarning => 'Waarschuwing';

  @override
  String get obsQuotaStatusExhausted => 'Uitgeput';

  @override
  String get obsQuotaStatusUnknown => 'Onbekend';

  @override
  String get obsGoalNoActiveTitle => 'Geen actief doel';

  @override
  String get obsGoalNoActiveBody =>
      'Stel een doel in om de agents een opdracht en een optioneel tokenbudget te geven. Naarmate runs worden voltooid, vult het budget zich en worden de agents aangespoord af te ronden zodra het bijna op is.';

  @override
  String get obsGoalSetGoal => 'Doel instellen';

  @override
  String get obsGoalTokenBudget => 'Tokenbudget';

  @override
  String obsGoalTokensLeft(String tokens) {
    return '$tokens over';
  }

  @override
  String obsGoalTokensUsedNoBudget(String tokens) {
    return '$tokens (geen budget ingesteld)';
  }

  @override
  String get obsGoalTokensUsed => 'Gebruikte tokens';

  @override
  String get obsGoalElapsed => 'Verstreken';

  @override
  String get obsGoalWrapUp => 'Afronden';

  @override
  String get obsGoalClear => 'Doel wissen';

  @override
  String get obsGoalFallbackTitle => 'Doel';

  @override
  String get obsGoalSubtitle => 'Budget in doelmodus';

  @override
  String get obsGoalStatusActive => 'Actief';

  @override
  String get obsGoalStatusPaused => 'Gepauzeerd';

  @override
  String get obsGoalStatusBudgetLimited => 'Budget beperkt';

  @override
  String get obsGoalStatusComplete => 'Voltooid';

  @override
  String get obsGoalStatusDropped => 'Afgebroken';

  @override
  String get obsGoalObjectiveLabel => 'Doel';

  @override
  String get obsGoalBudgetLabel => 'Tokenbudget (optioneel)';

  @override
  String get obsGoalSetAction => 'Doel instellen';

  @override
  String get obsBenchmarkPassAt1 => 'pass@1';

  @override
  String get obsBenchmarkSuccessPct => 'Succes %';

  @override
  String get obsBenchmarkPassed => 'Geslaagd';

  @override
  String get obsBenchmarkFailed => 'Mislukt';

  @override
  String get obsBenchmarkErrors => 'Fouten';

  @override
  String get obsBenchmarkSpend => 'Uitgaven';

  @override
  String get obsBenchmarkCostPerTask => 'Kosten / taak';

  @override
  String get obsBenchmarkTrials => 'Pogingen';

  @override
  String get obsBenchmarkNoTrials => 'Nog geen runs om te beoordelen.';

  @override
  String obsBenchmarkAndMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'en nog $count',
      one: 'en nog 1',
    );
    return '$_temp0';
  }

  @override
  String get obsBenchmarkTrialPass => 'Geslaagd';

  @override
  String get obsBenchmarkTrialFail => 'Mislukt';

  @override
  String get obsBenchmarkTrialError => 'Fout';

  @override
  String get obsBenchmarkTrialRunning => 'Actief';

  @override
  String get obsBenchmarkReward => 'Beloning';

  @override
  String get obsBenchmarkReport => 'Rapport';

  @override
  String get obsBenchmarkCopyMarkdown => 'Markdown kopiëren';

  @override
  String get obsBenchmarkCopied => 'Rapport naar klembord gekopieerd';

  @override
  String get obsBehaviorCaption =>
      'Dit zijn frustratiesignalen uit je eigen berichten — een meting van de gezondheid van het gesprek, geen cijfer voor de agents. Lokaal berekend; niets verlaat dit apparaat.';

  @override
  String get obsBehaviorMessagesAnalyzed => 'Geanalyseerde berichten';

  @override
  String get obsBehaviorTotalSignals => 'Totaal signalen';

  @override
  String get obsBehaviorYelling => 'Schreeuwen';

  @override
  String get obsBehaviorProfanity => 'Vloeken';

  @override
  String get obsBehaviorAnguish => 'Wanhoop';

  @override
  String get obsBehaviorNegation => 'Ontkenning';

  @override
  String get obsBehaviorRepetition => 'Herhaling';

  @override
  String get obsBehaviorBlame => 'Verwijt';

  @override
  String get obsBehaviorConversationsTitle => 'Meest gefrustreerde gesprekken';

  @override
  String get obsBehaviorConversationsSubtitle =>
      'Gerangschikt op signaaldichtheid in je berichten.';

  @override
  String get obsBehaviorNoSignals =>
      'Geen frustratiesignalen gedetecteerd — alles loopt soepel.';

  @override
  String obsBehaviorMessagesCount(String count) {
    return '$count berichten geanalyseerd';
  }

  @override
  String obsBehaviorSignalsCount(String count) {
    return '$count signalen';
  }

  @override
  String get obsAgentStatusIdle => 'Inactief';

  @override
  String get obsAgentKindSub => 'Subagent';

  @override
  String get noChecksOnCommit =>
      'Er zijn geen checks uitgevoerd op deze commit.';

  @override
  String checksSummaryRunning(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Bezig — $count jobs',
      one: 'Bezig — 1 job',
    );
    return '$_temp0';
  }

  @override
  String checksSummarySuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Alle checks geslaagd — $count jobs',
      one: 'Alle checks geslaagd — 1 job',
    );
    return '$_temp0';
  }

  @override
  String checksSummaryNeutral(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Voltooid — $count jobs',
      one: 'Voltooid — 1 job',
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
    return '$failed van $_temp0 mislukt';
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
  String get jobLogsPending => 'Logs verschijnen hier zodra de job klaar is.';

  @override
  String get jobLogsUnavailable =>
      'Er zijn geen logs beschikbaar voor deze job.';

  @override
  String get noLogsForStep => 'Geen logs vastgelegd voor deze stap.';

  @override
  String get jobLogsTruncated =>
      'Log ingekort — de meest recente uitvoer wordt getoond.';

  @override
  String get fullLog => 'Volledig log';

  @override
  String get copyLogs => 'Logs kopiëren';

  @override
  String get resizeGraph => 'Sleep om de grafiek te vergroten of te verkleinen';

  @override
  String workflowRunStartedAgo(String time) {
    return 'Gestart $time';
  }

  @override
  String workflowRunCompletedAgo(String time) {
    return 'Voltooid $time';
  }

  @override
  String get chatBridgesTitle => 'Chatbruggen';

  @override
  String chatProviderDescription(String provider, String command) {
    return 'Vermeld de bot in $provider om een agent iets te laten doen, of maak ticketconcepten met $command.';
  }

  @override
  String chatConnectProvider(String provider) {
    return '$provider verbinden';
  }

  @override
  String get chatDisconnectProvider => 'Verbinding verbreken';

  @override
  String chatConnectedTo(String botName, String teamName) {
    return '$botName in $teamName';
  }

  @override
  String get chatStateLive => 'Live';

  @override
  String get chatStateConnecting => 'Verbinden…';

  @override
  String get chatStateError => 'Verbindingsfout';

  @override
  String get chatNotConnected => 'Niet verbonden';

  @override
  String chatStreamingUnavailable(String provider) {
    return 'Live streamen staat uit voor deze $provider-app — antwoorden komen als één bericht.';
  }

  @override
  String chatAdminOnly(String provider) {
    return 'Alleen een beheerder kan $provider voor deze werkruimte verbinden.';
  }

  @override
  String chatConnectHint(String provider) {
    return 'Maak een $provider-app en plak hier de inloggegevens. Control Center verbindt naar buiten met $provider, dus deze server heeft geen publiek adres nodig.';
  }

  @override
  String chatOpenConsole(String provider) {
    return '$provider-console openen';
  }

  @override
  String get chatOpenSetupGuide => 'Installatiegids';

  @override
  String get chatFieldBotToken => 'Bot-token';

  @override
  String get chatFieldAppToken => 'App-token';

  @override
  String get chatFieldConfigRefreshToken => 'App-configuratietoken';

  @override
  String chatFieldOptional(String label) {
    return '$label (optioneel)';
  }

  @override
  String chatLinkMyAccount(String provider) {
    return 'Mijn $provider-account koppelen';
  }

  @override
  String chatLinkMyAccountDescription(String provider) {
    return 'Koppel je $provider-account zodat berichten die je daar stuurt aan jou worden toegeschreven.';
  }

  @override
  String chatLinkedAs(String externalUserId) {
    return 'Gekoppeld aan $externalUserId';
  }

  @override
  String chatLinkCodeTitle(String provider) {
    return 'Koppel je $provider-account';
  }

  @override
  String chatLinkCodeInstruction(String provider) {
    return 'Stuur deze code in een direct bericht naar de $provider-bot. Hij werkt één keer en verloopt over 15 minuten.';
  }

  @override
  String chatLinkCodeLinked(String provider) {
    return 'Je $provider-account is nu gekoppeld — berichten die je daar stuurt, worden aan jou toegeschreven.';
  }

  @override
  String get chatLinkedAccounts => 'Gekoppelde accounts';

  @override
  String chatNoLinkedAccounts(String provider) {
    return 'Niemand heeft zijn $provider-account nog gekoppeld.';
  }

  @override
  String chatLinkedMemberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count gekoppelde accounts',
      one: '1 gekoppeld account',
    );
    return '$_temp0';
  }

  @override
  String chatLinkMethodEmail(String externalUserId) {
    return '$externalUserId · gematcht via e-mail';
  }

  @override
  String chatLinkMethodCode(String externalUserId) {
    return '$externalUserId · gekoppeld met een code';
  }

  @override
  String get chatUnlink => 'Ontkoppelen';

  @override
  String get chatCustomizeBot => 'Bot aanpassen';

  @override
  String get chatCustomizeBotDescription =>
      'Geef de bot een andere naam, wijzig wat hij over zichzelf zegt of hernoem het commando.';

  @override
  String get chatCustomizeBotUnavailable =>
      'Control Center heeft een app-configuratietoken nodig om de bot te bewerken. Verbind opnieuw en geef er een mee.';

  @override
  String chatCreateAppTitle(String provider) {
    return 'De $provider-app maken';
  }

  @override
  String chatCreateAppHint(String provider) {
    return 'Control Center kan de $provider-app voor je maken, met de juiste rechten en gebeurtenissen al ingesteld. Je rondt het af in $provider en plakt de inloggegevens hier.';
  }

  @override
  String get chatCreateApp => 'App maken';

  @override
  String get chatCreateAppCta => 'Maak de app voor mij';

  @override
  String get chatAppNameLabel => 'App-naam';

  @override
  String get chatBotDisplayNameLabel => 'Botnaam (wat leden na @ typen)';

  @override
  String get chatDescriptionLabel => 'Korte beschrijving';

  @override
  String get chatAgentDescriptionLabel => 'Wat de bot zegt te kunnen';

  @override
  String get chatCommandLabel => 'Slash-commando';

  @override
  String get chatDirectMessages => 'Directe berichten';

  @override
  String chatDirectMessagesHint(String provider) {
    return 'Laat leden met de bot chatten in een DM. Vereist mogelijk een betaald $provider-abonnement.';
  }

  @override
  String chatAppCreated(String provider, String appId) {
    return '$provider heeft de app $appId gemaakt.';
  }

  @override
  String chatRemainingSteps(String provider) {
    return 'Er blijven een paar stappen over die alleen $provider kan doen:';
  }

  @override
  String get chatStepAppToken => 'Een app-token genereren';

  @override
  String get chatStepInstall => 'De app installeren';

  @override
  String get chatOpenAppSettings => 'App-instellingen openen';

  @override
  String get chatContinueToCredentials => 'Inloggegevens plakken';

  @override
  String chatBotUpdated(String provider) {
    return 'Bot bijgewerkt in $provider.';
  }

  @override
  String chatScopesChangedReinstall(String provider) {
    return '$provider heeft de rechten van de app gewijzigd. Installeer de app opnieuw zodat ze van kracht worden.';
  }

  @override
  String get chatReinstallApp => 'App opnieuw installeren';

  @override
  String chatIconNotEditable(String provider) {
    return 'Het pictogram van de bot kan alleen in de app-instellingen van $provider worden gewijzigd.';
  }

  @override
  String chatCreateAppLinkHint(String provider) {
    return 'Je kunt hem ook zelf in $provider maken — zonder token. De instellingen hierboven gaan mee met de link.';
  }

  @override
  String chatCreateAppWithLink(String provider) {
    return 'Maken in $provider';
  }

  @override
  String chatSetupLinkBody(String provider) {
    return '$provider is in je browser geopend met deze configuratie al ingevuld. Maak de app daar, rond deze stappen af en kom terug met de tokens.';
  }

  @override
  String chatSetupLinkNotManageable(String provider) {
    return '$provider meldt niet welke app is gemaakt, dus de bot vanaf hier aanpassen vraagt later een app-configuratietoken.';
  }

  @override
  String get chatStepCreateApp =>
      'De app maken vanuit de vooraf ingevulde configuratie';

  @override
  String chatStepCreateAppHint(String provider) {
    return 'Kies een werkruimte in $provider en bevestig.';
  }

  @override
  String get chatStepAppTokenHint =>
      'Basic information → app-level tokens, met de scope connections:write.';

  @override
  String get chatStepInstallHint =>
      'Install app → kopieer het OAuth-token van de botgebruiker.';

  @override
  String get aboutAppVersion => 'App-versie';

  @override
  String get aboutServerVersion => 'Verbonden server';

  @override
  String get aboutRpcCatalog => 'RPC-catalogus';

  @override
  String get aboutServerUnknown => 'Niet gerapporteerd';

  @override
  String get serverStaleTitle => 'De gebundelde server is ouder dan deze app';

  @override
  String serverStaleBody(String serverVersion, String appVersion) {
    return 'De draaiende cc_server is $serverVersion, terwijl deze app $appVersion is. Start de app opnieuw op zodat de nieuwste gebundelde server-build wordt gebruikt.';
  }

  @override
  String get serverStaleRemoteTitle =>
      'De verbonden server is ouder dan deze app';

  @override
  String serverStaleRemoteBody(String serverVersion, String appVersion) {
    return 'De verbonden cc_server is $serverVersion, terwijl deze app $appVersion is. Werk de server bij en herstart het cc_server-proces.';
  }

  @override
  String get updateCheckButton => 'Naar updates zoeken';

  @override
  String get updateChecking => 'Updates zoeken…';

  @override
  String get updateUpToDate => 'Je bent up-to-date';

  @override
  String get updateDeferredBusy =>
      'Er is een update klaar, maar een vergadering wordt opgenomen — deze verschijnt na afloop.';

  @override
  String get updateOpenedReleasesPage =>
      'De releasepagina is geopend in je browser.';

  @override
  String get updateCheckFailed => 'Updatecontrole mislukt';

  @override
  String updateAvailableVersion(String version) {
    return 'Versie $version is beschikbaar.';
  }

  @override
  String get updateBannerTitle =>
      'Er is een nieuwe versie van Control Center beschikbaar';

  @override
  String get updateBannerRefresh => 'Vernieuwen';

  @override
  String get updateBlockedRecording =>
      'Vernieuwen is gepauzeerd terwijl een vergadering wordt opgenomen — de pagina laadt opnieuw zodra die klaar is.';

  @override
  String get settingsScopeYou => 'Jij';

  @override
  String get settingsScopeWorkspace => 'Werkruimte';

  @override
  String get settingsScopeServer => 'Server';

  @override
  String get settingsProfile => 'Profiel en identiteit';

  @override
  String get settingsYourDevices => 'Je apparaten';

  @override
  String get settingsWorkspaceGeneral => 'Algemeen';

  @override
  String get settingsServerConnection => 'Verbinding en status';

  @override
  String get settingsModelProviders => 'Modelaanbieders';

  @override
  String get settingsVoiceModels => 'Spraak- en vergadermodellen';

  @override
  String get settingsDiagnostics => 'Diagnose en privacy';

  @override
  String get settingsAbout => 'Over';

  @override
  String get settingsProfileDescription =>
      'Je naam, e-mail en git-identiteit in deze werkruimte. Van werkruimte wisselen wisselt deze overlay; je gebruikersnaam, inlog en apparaten blijven op je account in Jij → Profiel.';

  @override
  String get settingsServerConnectionDescription =>
      'Met welke server deze client verbinding maakt en hoe deze server wordt gedeeld (mDNS, tunnels, relay).';

  @override
  String get settingsAboutDescription => 'Build-identiteit en updates.';

  @override
  String get settingsDiagnosticsDescription =>
      'Isolatie, indexering, synchronisatie, logging en crashrapportage van deze installatie.';

  @override
  String get settingsWorkspaceGeneralDescription =>
      'Beleid en afspraken die iedereen in deze werkruimte deelt.';

  @override
  String get settingsWorkspaceMeetingsDescription =>
      'Notitiesjablonen en opgeslagen stemmen voor vergaderingen in deze werkruimte.';

  @override
  String get settingsWorkspacePolicyLabel => 'Werkruimtebeleid';

  @override
  String get settingsWorkspacePolicyDescription =>
      'Geldt voor elk lid en elke agent in deze werkruimte.';

  @override
  String get settingsSecretGlobsLabel => 'Uitgesloten geheime paden';

  @override
  String get settingsSecretGlobsHelp =>
      'Eén patroon per regel. Deze paden blijven verborgen voor kijkers en gasten op codeoppervlakken, bovenop de standaardwaarden.';

  @override
  String get settingsReviewConcurrencyLabel => 'Reviewers parallel';

  @override
  String get settingsReviewConcurrencyHelp =>
      'Hoeveel reviewers parallel worden gestart als er geen aantal is opgegeven.';

  @override
  String get settingsReviewLevelLabel => 'Reviewniveau';

  @override
  String get settingsReviewLevelHelp =>
      'Hoe diep de AI-review gaat en hoeveel van wat ze vindt vooraan komt te staan. Er gaat niets verloren — een lichter niveau groepeert kleinere bevindingen in plaats van ze weg te laten.';

  @override
  String get reviewLevelLight => 'Licht';

  @override
  String get reviewLevelBalanced => 'Gebalanceerd';

  @override
  String get reviewLevelThorough => 'Grondig';

  @override
  String get reviewLevelLightHint =>
      'Eén reviewer. Alleen wat er echt toe doet komt vooraan.';

  @override
  String get reviewLevelBalancedHint =>
      'Drie reviewers voor kwaliteit, architectuur en implementatie.';

  @override
  String get reviewLevelThoroughHint =>
      'Voegt beveiligings- en performancespecialisten toe en meldt alles wat ze vindt.';

  @override
  String get askAiReviewAtLevel => 'Reviewen op een ander niveau';

  @override
  String get reviewFindingResolve => 'Opgelost';

  @override
  String get reviewFindingResolveHint =>
      'Markeer deze bevinding als opgelost. Ze telt niet langer mee in de review.';

  @override
  String reviewConfirmerLabel(int number) {
    return 'Reviewer $number';
  }

  @override
  String get reviewFindingDismiss => 'Verwerpen';

  @override
  String get reviewFindingDismissHint =>
      'Geen echt probleem. Reviewers melden dit patroon voortaan niet meer.';

  @override
  String get reviewFindingReopen => 'Heropenen';

  @override
  String get reviewFindingStatusUndoLabel => 'Status van bevinding';

  @override
  String get reviewFindingDismissTitle => 'Deze bevinding verwerpen';

  @override
  String get reviewFindingDismissReasonHint =>
      'Waarom geldt dit niet? Reviewers lezen het.';

  @override
  String reviewFindingStatusFailed(String error) {
    return 'Kon de bevinding niet bijwerken: $error';
  }

  @override
  String get reviewStaleTitle => 'Deze review is verouderd';

  @override
  String get reviewStaleBody =>
      'De pull request is veranderd sinds deze review. Bevindingen wijzen mogelijk naar code die niet meer bestaat.';

  @override
  String reviewStaleReviewedAt(String sha) {
    return 'Gereviewd op $sha';
  }

  @override
  String get reviewStaleRerun => 'Opnieuw reviewen';

  @override
  String reviewStaleNotificationTitle(int prNumber) {
    return 'Review verouderd op #$prNumber';
  }

  @override
  String reviewStaleNotificationBody(String title) {
    return '$title heeft nieuwe commits sinds de laatste review.';
  }

  @override
  String get reviewCategorySecurity => 'Beveiliging';

  @override
  String get reviewCategoryStability => 'Stabiliteit';

  @override
  String get reviewCategoryDataIntegrity => 'Data-integriteit';

  @override
  String get reviewCategoryCorrectness => 'Correctheid';

  @override
  String get reviewCategoryPerformance => 'Performance';

  @override
  String get reviewCategoryMaintainability => 'Onderhoudbaarheid';

  @override
  String get reviewEffortQuickWin => 'Snelle winst';

  @override
  String get reviewEffortModerate => 'Gemiddeld';

  @override
  String get reviewEffortHeavyLift => 'Zwaar werk';

  @override
  String get reviewProposedFix => 'Voorgestelde oplossing';

  @override
  String get reviewAiAgentPrompt => 'Prompt voor AI-agents';

  @override
  String get reviewCopyAiPrompt => 'Prompt kopiëren';

  @override
  String get settingsWorkspaceAdminOnly =>
      'Alleen beheerders van de werkruimte kunnen dit wijzigen.';

  @override
  String get settingsModelsTitle => 'Modellen';

  @override
  String get settingsModelsDescription =>
      'Het model en de inspanning die een run krijgt als niets anders is opgegeven, en het model dat korte taken gebruiken.';

  @override
  String get settingsModelsDefaultTitle => 'Standaardmodel';

  @override
  String get settingsModelsDefaultDescription =>
      'Gesprekken, pipeline-nodes en schema’s die geen model noemen, draaien hiermee. Een gesprek kan het op elk moment wijzigen.';

  @override
  String get settingsModelsDefaultUnset => 'Niet ingesteld';

  @override
  String get settingsModelsDefaultMissing =>
      'Zonder standaard wordt een run die geen model noemt geweigerd totdat iemand er een kiest.';

  @override
  String get settingsModelsSmallTaskTitle => 'Model voor korte taken';

  @override
  String get settingsModelsSmallTaskDescription =>
      'Titels, samenvattingen en andere korte taken gebruiken dit model. Automatisch kiest een snel model van de provider van het standaardmodel.';

  @override
  String get settingsModelsSmallTaskAutomatic => 'Automatisch';

  @override
  String get workspaceBudgetTitle => 'Maandbudget';

  @override
  String get workspaceBudgetDescription =>
      'Het meeste dat de runs van deze werkruimte in één kalendermaand mogen kosten, gerekend in UTC.';

  @override
  String workspaceBudgetSpentOf(String spent, String limit, int percent) {
    return '$spent uitgegeven van $limit deze maand ($percent%)';
  }

  @override
  String workspaceBudgetSpentNoLimit(String spent) {
    return '$spent uitgegeven deze maand. Er is geen limiet ingesteld.';
  }

  @override
  String get workspaceBudgetLimitLabel => 'Maandlimiet';

  @override
  String workspaceBudgetLimitInvalid(String max) {
    return 'Voer een bedrag boven nul in, tot $max.';
  }

  @override
  String get workspaceBudgetSave => 'Limiet opslaan';

  @override
  String get workspaceBudgetRemove => 'Limiet verwijderen';

  @override
  String get workspaceBudgetHardStopTitle =>
      'Runs zonder toezicht vasthouden bij de limiet';

  @override
  String get workspaceBudgetHardStopDescription =>
      'Zodra de uitgaven van deze maand de limiet bereiken, wachten runs die starten zonder dat iemand typt (schema\'s, doelen, antwoorden op pull requests, rapporten van subgesprekken) tot 7 dagen op een hogere limiet of de volgende maand, en kunnen agents geen subgesprekken starten. Runs die al lopen, maken af, en een bericht dat een persoon verstuurt, start nog steeds een run. Als dit uit staat, legt het bereiken van de limiet alleen een waarschuwing vast.';

  @override
  String get workspaceBudgetBlockedTitle => 'De maandlimiet is bereikt';

  @override
  String get workspaceBudgetBlockedBody =>
      'Runs die niemand zelf start, wachten en agents kunnen geen subgesprekken starten. Verhoog of verwijder de limiet om ze vrij te geven, of wacht tot de volgende maand.';

  @override
  String get chatMyAccountsTitle => 'Gekoppelde chataccounts';

  @override
  String get settingsServerSso => 'Single sign-on';

  @override
  String get settingsServerSsoDescription =>
      'SAML- en OpenID Connect-login met gebruikersvoorziening';

  @override
  String get ssoProviderSaml => 'SAML';

  @override
  String get ssoProviderOidc => 'OpenID Connect';

  @override
  String get ssoEnabledDescription =>
      'Gebruikers kunnen inloggen met deze provider';

  @override
  String get ssoEnabledDescriptionOn => 'Inloggen is actief voor deze provider';

  @override
  String get ssoIdpMetadataLabel => 'IdP-metadata-XML';

  @override
  String get ssoIdpMetadataHint => 'plak de EntityDescriptor-XML van de IdP';

  @override
  String get ssoEmailAttributeLabel => 'E-mailattribuut';

  @override
  String get ssoDisplayNameAttributeLabel => 'Weergavenaam-attribuut';

  @override
  String get ssoGroupsAttributeLabel => 'Groepenattribuut';

  @override
  String get ssoIssuerLabel => 'Issuer-URL';

  @override
  String get ssoClientIdLabel => 'Client-ID';

  @override
  String get ssoGroupsClaimLabel => 'Groepen-claim';

  @override
  String get ssoAutoMemberLabel =>
      'Gebruikers bij eerste login aan elke workspace toevoegen';

  @override
  String get ssoAutoMemberDescription =>
      'Zet uit om per workspace een uitnodiging te vereisen';

  @override
  String get ssoAllowJitLabel =>
      'Onbekende gebruikers voorzien bij eerste login';

  @override
  String get ssoAllowJitDescription =>
      'Zet uit om gebruikers zonder bestaand account te weigeren';

  @override
  String get ssoAllowIdpInitiatedLabel =>
      'Door IdP geïnitieerde logins accepteren';

  @override
  String get ssoAllowIdpInitiatedDescription =>
      'Alleen voor IdP-portalen die apps direct starten';

  @override
  String get ssoWantResponseSignedLabel =>
      'Ondertekende respons-envelope vereisen';

  @override
  String get ssoWantResponseSignedDescription =>
      'Assertion-handtekeningen zijn altijd verplicht';

  @override
  String get ssoTestConnectionButton => 'Verbinding testen';

  @override
  String get ssoTestConnectionOk => 'Verbinding werkt:';

  @override
  String get ssoCopySpMetadata => 'SP-metadata kopiëren';

  @override
  String get ssoCopySpMetadataDone =>
      'SP-metadata naar het klembord gekopieerd';

  @override
  String get ssoSavedToast => 'Single sign-on-instellingen opgeslagen';

  @override
  String get ssoUnavailable =>
      'Deze server stelt geen single sign-on-instellingen beschikbaar. Werk de serverbinary bij en probeer het opnieuw.';

  @override
  String get ssoScimCardTitle => 'Gebruikersvoorziening (SCIM)';

  @override
  String get ssoScimDescription =>
      'Wijs de SCIM-connector van je identiteitsprovider naar het endpoint hieronder met een bearer-token. Bij onvoorziening worden sessies en workspace-toegang binnen seconden ingetrokken. De server moet bereikbaar zijn voor de IdP (tunnel of openbare URL).';

  @override
  String get ssoScimEndpoint => 'SCIM-endpoint';

  @override
  String get ssoScimEndpointUnknownOrigin =>
      'Stel eerst de openbare URL van de server in of schakel een tunnel in';

  @override
  String get ssoScimRegenerate => 'Token opnieuw genereren';

  @override
  String get ssoScimRegenerateConfirm =>
      'Nieuw SCIM-bearer-token genereren? Het vorige token werkt direct niet meer.';

  @override
  String get ssoScimTokenTitle => 'Bearer-token';

  @override
  String get ssoScimTokenPresent => 'Er is een token geconfigureerd';

  @override
  String get ssoScimTokenAbsent =>
      'Nog geen token — genereer er een om SCIM te activeren';

  @override
  String get ssoScimTokenOnce => 'SCIM-token (eenmalig getoond)';

  @override
  String ssoSignInWith(String provider) {
    return 'Inloggen met $provider';
  }

  @override
  String get ssoOpensBrowser => 'Opent je browser om het inloggen af te ronden';

  @override
  String get ssoWaitingForBrowser =>
      'Wachten tot je browser het inloggen afrondt…';

  @override
  String get ssoBrowserOpenFailed =>
      'Kon de browser niet openen voor single sign-on';

  @override
  String get ssoUseManualPairing =>
      'Log in met een uitnodigingscode of koppelingssleutel';

  @override
  String get ssoHideManualPairing => 'Handmatige koppeling verbergen';

  @override
  String get ssoClientIdHint => 'Public client (PKCE) — geen secret nodig';

  @override
  String get ssoClientSecretLabel => 'Clientsecret (optioneel)';

  @override
  String get ssoClientSecretHintUnset =>
      'Alleen nodig voor vertrouwelijke IdP-clients';

  @override
  String get ssoClientSecretHintSet =>
      'Er is een secret opgeslagen — laat leeg om het te behouden';

  @override
  String get ssoPairingToggle =>
      'Handmatige koppeling toestaan (uitnodigingscodes en koppelingssleutels)';

  @override
  String get ssoPairingToggleDescription =>
      'Zet uit om lid worden alleen via single sign-on te laten verlopen — nieuwe apparaten komen via SSO-logins; bestaande apparaten blijven werken';

  @override
  String get ssoPairConfirmTitle => 'Verbinden met server?';

  @override
  String ssoPairConfirmBody(String server) {
    return 'Er is een inlogreferentie voor $server binnengekomen, maar er is geen inlogsessie vanuit deze app gestart. Verbinden met deze server?';
  }

  @override
  String get ssoPairConfirmConnect => 'Verbinden';

  @override
  String get ssoPairConfirmCancel => 'Negeren';

  @override
  String get forgeConnections => 'Codehosting';

  @override
  String get connect => 'Verbinden';

  @override
  String get disconnect => 'Loskoppelen';

  @override
  String get notConnected => 'Niet verbonden';

  @override
  String get checkingConnection => 'Verbinding controleren…';

  @override
  String forgeTokenTitle(String forge) {
    return '$forge-token';
  }

  @override
  String get settingsAudio => 'Audio';

  @override
  String get settingsAudioDescription =>
      'Microfoon, dicteren, vergaderingsdetectie en klanklandschap-uitvoer.';

  @override
  String get audioDevicesSection => 'Audioapparaten';

  @override
  String get inputProfileSection => 'Invoerprofiel';

  @override
  String get inputProfileVoiceIsolation => 'Stemisolatie';

  @override
  String get inputProfileVoiceIsolationHint =>
      'Je stem vooraan. Muziek, video en ander geluid om je heen worden zachter gezet voordat dicteren en vergaderingen worden getranscribeerd.';

  @override
  String get inputProfileStudio => 'Studio';

  @override
  String get inputProfileStudioHint =>
      'De microfoon zoals hij is, zonder bewerking. Voor een rustige kamer of een microfoon die zijn geluid al zelf opschoont.';

  @override
  String get inputProfileCustom => 'Aangepast';

  @override
  String get inputProfileCustomHint => 'Kies zelf de bewerking.';

  @override
  String get inputProfileEchoCancellation => 'Echo-annulering';

  @override
  String get inputProfileEchoCancellationHint =>
      'Haalt wat deze computer afspeelt uit de microfoon, zodat een video of gesprek niet als jouw tekst wordt opgeschreven.';

  @override
  String get inputProfileNoiseSuppression => 'Ruisonderdrukking';

  @override
  String get inputProfileNoiseSuppressionHint =>
      'Dempt geluid dat niet je stem is, voordat het wordt getranscribeerd.';

  @override
  String get voiceInputBehaviorSection => 'Dicteren en vergaderingen';

  @override
  String get audioOutputDeviceTitle => 'Uitvoerapparaat';

  @override
  String get audioOutputDefaultHint =>
      'Al het geluid van de app klinkt via de standaarduitvoer van het systeem.';

  @override
  String get audioOutputGone =>
      'Het gekozen uitvoerapparaat is niet meer verbonden — tot je een ander kiest, klinkt alles via de standaarduitvoer van het systeem.';

  @override
  String get reviewHubIntroBody =>
      'Agents analyseren de diff, brengen de wijzigingsgebieden in kaart en komen tot een consensusoordeel.';

  @override
  String get reviewHubAlreadyRunning =>
      'Er is al een review bezig voor deze pull request';

  @override
  String reviewHubDeltaSummary(int resolved, int added, int open) {
    return 'Sinds de vorige review: $resolved opgelost · $added nieuw · $open nog open';
  }

  @override
  String reviewHubDeltaPreviousSha(String sha) {
    return 'Eerder gereviewd op $sha';
  }

  @override
  String reviewArtifactFixAll(int count) {
    return '$count bevindingen naar agent sturen';
  }

  @override
  String reviewArtifactFixSelected(int count) {
    return '$count geselecteerde naar agent sturen';
  }

  @override
  String reviewArtifactCommentSelected(int count) {
    return '$count geselecteerde becommentariëren';
  }

  @override
  String get webConnectStayConnected => 'Verbonden blijven op dit apparaat';

  @override
  String get webConnectStayConnectedDetail =>
      'Verbonden blijven op dit apparaat (bewaart je sleutel in deze browser)';

  @override
  String failedToCreateWorkspace(String error) {
    return 'Werkruimte maken is mislukt: $error';
  }

  @override
  String committedRelative(String relative) {
    return 'vastgelegd $relative';
  }

  @override
  String get newConversation => 'Nieuw gesprek';

  @override
  String get untitledConversation => 'Gesprek zonder titel';

  @override
  String get conversationTitleOptionalHint =>
      'Optioneel — laat leeg en het titelmodel geeft automatisch een naam';

  @override
  String get contentSynthesizerUnavailable =>
      'De Content synthesizer-agent ontbreekt of heeft geen werkende runner';

  @override
  String get conversationTitleGenerate => 'Genereren';

  @override
  String get conversationTitleNoMessages =>
      'Stuur eerst een bericht. De titel wordt daaruit gegenereerd.';

  @override
  String get conversationTitleGenerateFailed =>
      'Kan geen titel genereren. Probeer het opnieuw.';

  @override
  String get startThread => 'Thread starten';

  @override
  String get deleteSpaceConfirm =>
      'Deze ruimte verwijderen? Alle berichten gaan verloren.';

  @override
  String threadTabTitle(String title) {
    return 'Thread: $title';
  }

  @override
  String threadReplyCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count reacties',
      one: '1 reactie',
    );
    return '$_temp0';
  }

  @override
  String threadLastReply(String time) {
    return 'Laatste reactie $time';
  }

  @override
  String get signInAgain => 'Opnieuw inloggen';

  @override
  String get forgeSignInBannerTitle =>
      'Codehosting is niet verbonden in deze werkruimte';

  @override
  String get forgeSignInBannerBody =>
      'Een aanmelding is verlopen of ingetrokken, of deze werkruimte gebruikt een eigen GitHub App. Pull requests, reviews en repositorysynchronisatie zijn gepauzeerd tot je je aanmeldt.';

  @override
  String get forgeSignInBannerAction => 'Aanmelden';

  @override
  String get ticketing => 'Tickets';

  @override
  String get ticketingProviderHelp =>
      'Waar je tickets leven. Lokaal houdt ze in Control Center.';

  @override
  String providerComingSoon(String provider) {
    return '$provider (binnenkort)';
  }

  @override
  String get ticketProviderLocal => 'Lokaal';

  @override
  String get providerApps => 'Provider-apps';

  @override
  String get providerAppsDescription =>
      'Apps die deze server zelf bij elke provider heeft geregistreerd. Mensen melden zich via deze apps aan, en achtergrondwerk zoals webhooks, polling en synchronisatie draait erop, nooit op de aanmelding van een persoon.';

  @override
  String get providerAppId => 'App-id';

  @override
  String get providerPrivateKey => 'Privésleutel';

  @override
  String get providerClientId => 'Client-id';

  @override
  String get providerClientSecret => 'Client-secret';

  @override
  String get providerCallbackUrl => 'Callback-URL';

  @override
  String get providerAppFullyConfigured =>
      'De server kan namens zichzelf handelen en mensen kunnen inloggen.';

  @override
  String get providerAppServerOnly =>
      'De server kan namens zichzelf handelen. Voeg een client-id en secret toe zodat mensen kunnen inloggen.';

  @override
  String get providerAppSignInOnly =>
      'Mensen kunnen inloggen. Achtergrondwerk valt terug op hun gegevens.';

  @override
  String providerAppInstalledOn(String accounts) {
    return 'De gegevens werken. Geïnstalleerd op: $accounts';
  }

  @override
  String get couldNotOpenBrowser =>
      'Er kon geen browser worden geopend. Kopieer de link en rond de aanmelding zelf af.';

  @override
  String get contextUsage => 'Contextgebruik';

  @override
  String get contextUsageFull => 'vol';

  @override
  String get contextUsageTokens => 'tokens';

  @override
  String get contextSeeMore => 'Meer weergeven';

  @override
  String get contextSegmentSystemPrompt => 'Systeemprompt';

  @override
  String get contextSegmentRules => 'Regels';

  @override
  String get contextSegmentSkills => 'Skills';

  @override
  String get contextSegmentToolDefinitions => 'Tooldefinities';

  @override
  String get contextSegmentMcpTools => 'MCP & dynamische tools';

  @override
  String get contextSegmentDeferredTools => 'Tools die op aanvraag laden';

  @override
  String get contextSegmentSubagents => 'Subgesprekken';

  @override
  String get contextSegmentMemory => 'Geheugen';

  @override
  String get contextSegmentConversation => 'Gesprek';

  @override
  String get contextSegmentRunner => 'Runner-prompt, tools en werk in de beurt';

  @override
  String get contextUsageMeasured => 'Gemeld door de laatste modelaanroep';

  @override
  String get contextUsageEstimated => 'Geschat tot een run het gebruik meldt';

  @override
  String get contextExplorerTitle => 'Context';

  @override
  String get contextExplorerEverything => 'Alles';

  @override
  String get contextExplorerSelectPart =>
      'Selecteer een deel om de inhoud te inspecteren';

  @override
  String get contextExplorerUnavailable => 'Contextverdeling niet beschikbaar';

  @override
  String get contextRetry => 'Opnieuw proberen';

  @override
  String get settingsFieldOptional => 'Optioneel';

  @override
  String get settingsFilterHint => 'Deze lijst filteren';

  @override
  String get settingsValueNotAvailable => 'Nog niet beschikbaar';

  @override
  String get settingsNoEntriesYet => 'Hier is nog niets';

  @override
  String get settingsChangedBadge => 'Gewijzigd';

  @override
  String get ssoConnectionCardDescription =>
      'Kies hoe mensen zich bij deze server aanmelden en zet die verbinding daarna aan.';

  @override
  String get ssoUseSamlForSignIn => 'SAML gebruiken om aan te melden';

  @override
  String get ssoUseOidcForSignIn => 'OpenID Connect gebruiken om aan te melden';

  @override
  String get ssoSaveConnection => 'Verbinding opslaan';

  @override
  String get ssoStateLive => 'Actief';

  @override
  String get ssoStateConfiguredOff => 'Ingesteld, uit';

  @override
  String get ssoStateOnIncomplete => 'Aan, onvolledig';

  @override
  String get ssoStateActive => 'Actief';

  @override
  String get ssoStateAllowed => 'Toegestaan';

  @override
  String get ssoStateNoToken => 'Geen token';

  @override
  String get ssoSummaryDirectorySync => 'Directorysynchronisatie';

  @override
  String get ssoSummaryManualPairing => 'Handmatig koppelen';

  @override
  String get ssoNoMethodLiveNote =>
      'Er is geen aanmeldmethode actief. Nieuwe apparaten sluiten aan met een uitnodiging of koppelsleutel totdat je een verbinding instelt en aanzet.';

  @override
  String get ssoMethodSamlBlurb =>
      'Voor identityproviders die SAML 2.0 spreken, zoals Okta, Entra ID of Google Workspace.';

  @override
  String get ssoMethodOidcBlurb =>
      'Voor identityproviders die OpenID Connect spreken. Meestal de eenvoudigste van de twee om in te stellen.';

  @override
  String get ssoGroupIdentityProvider => 'Identityprovider';

  @override
  String get ssoGroupIdentityProviderSamlDescription =>
      'Waar assertions vandaan komen en hoe deze server ze verifieert.';

  @override
  String get ssoGroupIdentityProviderOidcDescription =>
      'Welke issuer deze server vertrouwt en als welke client hij zich authenticeert.';

  @override
  String get ssoSpEntityIdShortLabel => 'SP-entiteits-id';

  @override
  String get ssoSpEntityIdDescription =>
      'Laat leeg om hem af te leiden uit de server-URL.';

  @override
  String get ssoIssuerDescription =>
      'De basis-URL die het discovery-document van de provider levert.';

  @override
  String get ssoSecretStored => 'Opgeslagen';

  @override
  String get ssoGroupHandoff => 'Wat je identityprovider nodig heeft';

  @override
  String get ssoGroupHandoffDescription =>
      'Plak deze waarden in de applicatie die je bij je provider hebt aangemaakt.';

  @override
  String get ssoOriginUnknownTitle => 'Deze server kent zijn publieke URL niet';

  @override
  String get ssoOriginUnknownBody =>
      'De aanmeld- en callback-URL’s worden hieruit opgebouwd, dus je provider kan deze server pas bereiken als er één is ingesteld. Voeg een publieke URL toe of zet een tunnel aan bij Server → Verbinding.';

  @override
  String get ssoAcsUrlLabel => 'Assertion consumer service (ACS)-URL';

  @override
  String get ssoAcsUrlDescription =>
      'Waar je provider de ondertekende assertion naartoe stuurt.';

  @override
  String get ssoSpEntityIdResolvedLabel =>
      'Entiteits-id van de serviceprovider';

  @override
  String get ssoMetadataUrlLabel => 'SP-metadata-URL';

  @override
  String get ssoMetadataUrlDescription =>
      'Providers die metadata importeren, kunnen die hier ophalen.';

  @override
  String get ssoRedirectUriLabel => 'Redirect-URI';

  @override
  String get ssoRedirectUriDescription =>
      'Voeg deze toe aan de toegestane redirect-URI’s van de applicatie bij je provider.';

  @override
  String get ssoSignInUrlLabel => 'Aanmeld-URL';

  @override
  String get ssoSignInUrlDescription =>
      'Stuur mensen hierheen om een single sign-on-aanmelding te starten.';

  @override
  String get ssoGroupAttributeMapping => 'Attributentoewijzing';

  @override
  String get ssoGroupAttributeMappingDescription =>
      'Welke claim welk veld draagt. Houd de standaardwaarden aan, tenzij je provider ze anders noemt.';

  @override
  String get ssoGroupAccess => 'Toegang en rollen';

  @override
  String get ssoGroupAccessDescription =>
      'Wat iemand die succesvol aanmeldt mag doen.';

  @override
  String get ssoDefaultRoleShortLabel => 'Standaardrol';

  @override
  String get ssoDefaultRoleDescription =>
      'Wordt gegeven aan iedereen wiens groepen met geen enkele toewijzing hieronder overeenkomen.';

  @override
  String get ssoRoleMapShortLabel => 'Groep-naar-roltoewijzing';

  @override
  String get ssoRoleMapDescription =>
      'De eerste overeenkomende groep wint. De eigenaarsrol kan zo niet worden toegekend.';

  @override
  String get ssoRoleMapGroupHint => 'Groepsnaam bij je provider';

  @override
  String get ssoRoleMapAdd => 'Toewijzing toevoegen';

  @override
  String get ssoRoleMapEmpty =>
      'Geen toewijzingen: iedereen krijgt de standaardrol.';

  @override
  String get ssoClockSkewShortLabel => 'Klokafwijking';

  @override
  String get ssoClockSkewDescription =>
      'Seconden speling op assertion-tijdstempels. 90 volstaat voor de meeste providers.';

  @override
  String get ssoScimGenerate => 'Token genereren';

  @override
  String get ssoScimTokenOnceBody =>
      'Naar je klembord gekopieerd. Hij wordt één keer getoond en is niet te herstellen, dus plak hem nu bij je provider.';

  @override
  String get ssoPairingCardTitle => 'Handmatig koppelen';

  @override
  String get ssoPairingCardDescription =>
      'De andere ingang naar deze server: uitnodigingscodes en koppelsleutels, voor apparaten die niet via single sign-on binnenkomen.';

  @override
  String settingsCountOfTotal(int count, int total) {
    return '$count van $total';
  }

  @override
  String get providersNoneConnectedNote =>
      'Er is geen provider verbonden, dus de ingebouwde agent-runtime heeft niets om op te draaien. Voeg hieronder een API-sleutel toe of meld je bij een provider aan.';

  @override
  String get providersFilterHint => 'Providers filteren';

  @override
  String get providersNoneMatch => 'Niets komt overeen met dit filter';

  @override
  String get providerDeniedHereTitle => 'Geweigerd in deze werkruimte';

  @override
  String get providerDeniedHereBody =>
      'Agents hier kunnen deze provider niet gebruiken, ook al is hij verbonden. Andere werkruimtes blijven ongemoeid.';

  @override
  String get providerNeedsSignIn => 'Meld je aan om deze provider te gebruiken';

  @override
  String get providerNeedsApiKey =>
      'Voeg een API-sleutel toe om deze provider te gebruiken';

  @override
  String get providerApiKeyLabel => 'API-sleutel';

  @override
  String get providerGenerationDefaults => 'Standaarden van de provider';

  @override
  String get providerNoModelsYet =>
      'Nog geen modellen gemeld. Verbind de provider en synchroniseer daarna.';

  @override
  String get providerModelsFilterHint => 'Modellen filteren';

  @override
  String get adaptersNoneReadyNote =>
      'Geen van de runner-CLI’s uit de catalogus is op deze machine gevonden. Installeer er een en ververs daarna.';

  @override
  String get adaptersFilterHint => 'Runners filteren';

  @override
  String get adaptersLaunchGroup => 'Starten';

  @override
  String get adaptersLaunchGroupDescription =>
      'Wat deze runner meekrijgt wanneer een agent hem start. Je kunt dit ook instellen voordat je de CLI installeert.';

  @override
  String get adaptersEnvNone => 'Geen ingesteld';

  @override
  String adaptersEnvCount(int count) {
    return '$count ingesteld';
  }

  @override
  String get adapterArgumentsDescription =>
      'Worden bij elke start aan de opdrachtregel van de runner toegevoegd.';

  @override
  String get settingsStateFailed => 'Mislukt';

  @override
  String get providerAppsGroupServer => 'Handelen als de server';

  @override
  String get providerAppsGroupServerDescription =>
      'Gebruikt door werkruimten die de aanmeldapps van deze server volgen. Een werkruimte met eigen apps stelt haar App in onder Werkruimte → Integraties.';

  @override
  String get providerAppsGroupPrConversations => 'Pullrequest-gesprekken';

  @override
  String get providerAppsGroupPrConversationsDescription =>
      'Hoe ontwikkelaars via GitHub met deze server kunnen praten in werkruimten die deze server volgen. Een werkruimte met eigen apps heeft een eigen bot onder Werkruimte → Integraties. Werkt zonder webhook of openbare URL; de server pollt.';

  @override
  String get providerAppBotLogin => 'Bot-login';

  @override
  String get providerAppBotLoginEmpty =>
      'Test de verbinding om de bot-login te achterhalen.';

  @override
  String get providerAppAskOnGitHub => 'Vragen op GitHub';

  @override
  String get providerAppAskOnGitHubHint =>
      'Noem de bot-login hierboven in een reactie op een pullrequest — het achtervoegsel [bot] is optioneel — om een review aan te vragen of een vraag te stellen, reageer in zijn review-threads, of voeg het label `ai-review` toe om een review aan te vragen.';

  @override
  String get providerAppsGroupSignIn => 'Mensen aanmelden';

  @override
  String get providerAppsGroupSignInDescription =>
      'Laat elk lid het eigen account koppelen en eigen inloggegevens krijgen.';

  @override
  String get providerAppCapActsAsServer => 'Handelt als de server';

  @override
  String get providerAppCapSignsIn => 'Meldt mensen aan';

  @override
  String get portLabel => 'Poort';

  @override
  String get mcpBridgedToolsLabel => 'Tools';

  @override
  String get guardrailFamilyFiles => 'Bestanden';

  @override
  String get guardrailFamilyGit => 'Git en pull requests';

  @override
  String get guardrailFamilyMachine => 'Machine en netwerk';

  @override
  String get guardrailFamilyControl => 'Geheimen en werkruimte';

  @override
  String get guardrailScopeFieldLabel => 'Regels bewerken voor';

  @override
  String get guardrailScopeFieldDescription =>
      'Een smaller bereik wint van een breder bereik. Regels die je hier instelt gelden boven op wat is overgeërfd.';

  @override
  String get guardrailClearAllHere => 'Alles wissen';

  @override
  String get guardrailFamilyCommands => 'Opdrachten';

  @override
  String get guardrailStandingApproval => 'Doorlopende goedkeuring';

  @override
  String guardrailEntryAllow(String what) {
    return 'Toegestaan: $what';
  }

  @override
  String guardrailEntryPrompt(String what) {
    return 'Eerst vragen: $what';
  }

  @override
  String guardrailEntryDeny(String what) {
    return 'Geweigerd: $what';
  }

  @override
  String guardrailCoversBranches(String patterns) {
    return 'branches $patterns';
  }

  @override
  String guardrailCoversPaths(String patterns) {
    return 'paden $patterns';
  }

  @override
  String guardrailCoversHosts(String patterns) {
    return 'hosts $patterns';
  }

  @override
  String guardrailCoversCommands(String patterns) {
    return 'opdrachten $patterns';
  }

  @override
  String guardrailCoversTools(String names) {
    return 'tools $names';
  }

  @override
  String guardrailCoversCommandPrefix(String prefix) {
    return 'opdrachten die beginnen met $prefix';
  }

  @override
  String guardrailCoversMaxCount(String count) {
    return 'maximaal $count tegelijk';
  }

  @override
  String guardrailCoversMaxCents(String amount) {
    return 'maximaal $amount cent';
  }

  @override
  String get guardrailCoversEverything => 'elke actie van dit soort';

  @override
  String guardrailEntryGivenBy(String name) {
    return 'door $name';
  }

  @override
  String guardrailEntryEnds(String time) {
    return 'eindigt $time';
  }

  @override
  String get guardrailEntryNoEnd => 'tot intrekking';

  @override
  String guardrailRevokeEntry(String entry) {
    return 'Intrekken: $entry';
  }

  @override
  String get guardrailRevokeFailed =>
      'Intrekken lukte niet. Probeer het opnieuw.';

  @override
  String get guardrailEntryInactive => 'niet van kracht bij Weigeren';

  @override
  String guardrailClassPartlyAllowed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Toegestaan in $count gevallen hieronder',
      one: 'Toegestaan in 1 geval hieronder',
    );
    return '$_temp0';
  }

  @override
  String guardrailStandingFromWorkspace(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count doorlopende goedkeuringen voor de hele werkruimte gelden hier ook.',
      one: '1 doorlopende goedkeuring voor de hele werkruimte geldt hier ook.',
    );
    return '$_temp0';
  }

  @override
  String guardrailStandingInNarrowerScopes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count doorlopende goedkeuringen zijn ingesteld voor afzonderlijke ruimtes of agents. Kies hierboven Ruimte of Agent om ze te zien.',
      one:
          '1 doorlopende goedkeuring is ingesteld voor één ruimte of agent. Kies hierboven Ruimte of Agent om die te zien.',
    );
    return '$_temp0';
  }

  @override
  String get sandboxingCardLabel => 'Sandboxing';

  @override
  String get sandboxingCardDescription =>
      'Of agentwerk geïsoleerd van deze host draait, en wat een geïsoleerde agent nog kan bereiken.';

  @override
  String get sandboxBackendNoneActive => 'Host, geen isolatie';

  @override
  String get sandboxSummaryHost => 'Host';

  @override
  String get sandboxGroupIsolation => 'Isolatie';

  @override
  String get sandboxGroupIsolationDescription =>
      'Waar de processen en bestandsschrijfacties van een agent daadwerkelijk plaatsvinden.';

  @override
  String get sandboxGroupAgentActions => 'Wat agents mogen doen';

  @override
  String get sandboxGroupAgentActionsDescription =>
      'Of pushen, een pull request openen en toegang tot het netwerk worden toegestaan, eerst gevraagd of geweigerd, wordt ingesteld in de agentmachtigingen.';

  @override
  String get sandboxBackendFieldDescription =>
      'Automatisch kiest de sterkste die deze host ondersteunt. Zet er een vast zodat hij niet onder je vandaan verandert.';

  @override
  String get sandboxSummaryInForce => 'Van kracht';

  @override
  String get rigsInstallHintLabel => 'Zo installeer je het';

  @override
  String get rigsStarting => 'Starten';

  @override
  String get rigsResidentMemory => 'Resident geheugen';

  @override
  String get notInstalledLabel => 'Niet geïnstalleerd';

  @override
  String ssoOtherKindUnsaved(String method) {
    return '$method heeft niet-opgeslagen wijzigingen';
  }

  @override
  String get collapseComment => 'Reactie invouwen';

  @override
  String get expandComment => 'Reactie uitvouwen';

  @override
  String get suggestedChange => 'Voorgestelde wijziging';

  @override
  String get emptyComment => 'Lege reactie';

  @override
  String repliesCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count reacties',
      one: '1 reactie',
    );
    return '$_temp0';
  }

  @override
  String diffFileUnresolvedConversations(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count onopgeloste gesprekken',
      one: '1 onopgelost gesprek',
    );
    return '$_temp0';
  }

  @override
  String get pendingReview => 'Review in wachtrij';

  @override
  String failedToResolveConversation(String error) {
    return 'Kon het gesprek niet bijwerken: $error';
  }

  @override
  String get addSingleComment => 'Losse reactie toevoegen';

  @override
  String get addToReview => 'Aan review toevoegen';

  @override
  String get startAReview => 'Review starten';

  @override
  String get commentModeAgent => 'Agent';

  @override
  String get commentModeComment => 'Reactie';

  @override
  String get commentModeReview => 'Review';

  @override
  String get commentDestination => 'Bestemming van de reactie';

  @override
  String get commentHintAgent => 'Naar agent sturen…';

  @override
  String get commentHintReview => 'Aan review toevoegen…';

  @override
  String get reviewNeedsABody =>
      'Schrijf eerst een samenvatting of zet een inline reactie in de wachtrij';

  @override
  String get reviewSubmitted => 'Review verstuurd';

  @override
  String get finishYourReview => 'Review afronden';

  @override
  String get commentVerdict => 'Reageren';

  @override
  String pendingCommentsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count reacties in wachtrij',
      one: '1 reactie in wachtrij',
    );
    return '$_temp0';
  }

  @override
  String andNMore(int count) {
    return 'en nog $count';
  }

  @override
  String get queuedCommentHint =>
      'Deze reactie gaat mee wanneer je je review verstuurt.';

  @override
  String commentOnLinesRange(int start, int end) {
    return 'Regels $start tot $end';
  }

  @override
  String get claudeAccountsTitle => 'Claude Code-accounts';

  @override
  String get claudeAccountsDescription =>
      'Elk account is een aparte Claude Code-aanmelding. Runs gebruiken de hieronder gekoppelde accounts, in deze volgorde.';

  @override
  String get claudeAccountsEmpty => 'Nog geen accounts';

  @override
  String get claudeAccountAdd => 'Account toevoegen';

  @override
  String get claudeAccountSignIn => 'Aanmelden';

  @override
  String get claudeAccountSignInAgain => 'Opnieuw aanmelden';

  @override
  String get claudeAccountSignInHint =>
      'Voer dit uit in een terminal op de server. Er wordt een browser geopend om het aanmelden te voltooien en de referentie wordt in de map van dit account geschreven.';

  @override
  String get claudeAccountSignedOut => 'Afgemeld';

  @override
  String get claudeAccountExpired => 'Aanmelding verlopen';

  @override
  String claudeAccountExpiredDetail(String when) {
    return 'De aanmelding is om $when verlopen. Meld je opnieuw aan om dit account te gebruiken.';
  }

  @override
  String get claudeAccountMakeDefault => 'Als standaard instellen';

  @override
  String get claudeAccountDefault => 'Standaard';

  @override
  String claudeAccountRemoveConfirm(String label) {
    return '$label verwijderen?';
  }

  @override
  String get claudeAccountRemoveDetail =>
      'Het account wordt afgemeld en de map ervan op de server verwijderd. De aanmelding zelf blijft ongemoeid.';

  @override
  String claudeAccountStatusUnknown(String error) {
    return 'Kan dit account niet controleren: $error';
  }

  @override
  String claudeAccountUsedPercent(String percent) {
    return '$percent% gebruikt';
  }

  @override
  String get accountPoolStrategy => 'Rotatie';

  @override
  String get accountPoolPinned => 'Vast';

  @override
  String get accountPoolRoundRobin => 'Om de beurt';

  @override
  String get accountPoolSerial => 'Een voor een';

  @override
  String get accountPoolPinnedHint =>
      'Altijd met het eerste account beginnen. De rest blijft als reserve als het mislukt.';

  @override
  String get accountPoolRoundRobinHint =>
      'Runs over de accounts verdelen en bij elke start naar het volgende gaan.';

  @override
  String get accountPoolSerialHint =>
      'Het eerste account opmaken voordat het volgende aan de beurt is.';

  @override
  String get accountPoolMoveUp => 'Omhoog';

  @override
  String get accountPoolMoveDown => 'Omlaag';

  @override
  String get accountPoolUsingAll =>
      'Nog niets gekoppeld — alle accounts worden gebruikt, in deze volgorde.';

  @override
  String accountPoolCoolingOff(String when) {
    return 'geen quotum tot $when';
  }

  @override
  String get accountPoolSignedOut => 'afgemeld';

  @override
  String get accountPoolExpired => 'aanmelding verlopen';

  @override
  String accountPoolLoadFailed(String error) {
    return 'Kan de rotatie niet laden: $error';
  }

  @override
  String get providerSignedInAccount => 'aangemeld account';

  @override
  String failedToPostReply(String error) {
    return 'Kon de reactie niet plaatsen: $error';
  }

  @override
  String failedToPostComment(String error) {
    return 'Kon de opmerking niet plaatsen: $error';
  }

  @override
  String commentOnLine(int line) {
    return 'Regel $line';
  }

  @override
  String get viewInDiff => 'In diff bekijken';

  @override
  String get subscriptionUsagePreviousAccount => 'Vorig account';

  @override
  String get subscriptionUsageNextAccount => 'Volgend account';

  @override
  String inReplyTo(String path) {
    return 'Als antwoord op $path';
  }

  @override
  String get subscriptionUsageNoneReported =>
      'Voor dit account wordt geen gebruik gerapporteerd.';

  @override
  String get subscriptionUsageCredits => 'Tegoed';

  @override
  String get subscriptionUsageBalance => 'Saldo';

  @override
  String subscriptionUsageBalanceLeft(String amount) {
    return '$amount over';
  }

  @override
  String get reviewHubStaticRule => 'Statische regel';

  @override
  String get reviewHubStarted => 'Review gestart';

  @override
  String reviewHubStaticRuleTooltip(String rule) {
    return 'Gevonden door een deterministische regel ($rule) op een regel die deze pull request toevoegt — niet door een reviewagent.';
  }

  @override
  String get prReviewArtifactTab => 'PR-review';

  @override
  String get prReviewRunning => 'Deze pull request wordt beoordeeld…';

  @override
  String get prReviewStarting => 'Beoordeling starten…';

  @override
  String get prReviewStartingBody =>
      'De worktree van deze pull request wordt voorbereid. De beoordelaars starten zodra die klaar is.';

  @override
  String get prReviewFailed => 'Review mislukt.';

  @override
  String get prReviewRerunning => 'Opnieuw beoordelen…';

  @override
  String get prReviewNoOpenFindings => 'Geen open bevindingen';

  @override
  String prReviewOpenFindings(int count) {
    return '$count open bevindingen';
  }

  @override
  String subscriptionUsageSpend(String used, String limit) {
    return '$used van $limit';
  }

  @override
  String reviewCommentsPosted(int posted, int skipped, int failed) {
    return '$posted reactie(s) door de bot geplaatst. $skipped overgeslagen (geen bestandsanker), $failed mislukt.';
  }

  @override
  String reviewFindingsOutOfDiff(int count, String files) {
    return '$count bevinding(en) verwijzen naar code die deze pull request niet wijzigt ($files). GitHub accepteert inline reacties alleen op de diff.';
  }

  @override
  String get reviewNoFindingsTitle => 'Nog geen bevindingen';

  @override
  String get reviewNoFindingsHint =>
      'Bevindingen verschijnen hier zodra agents ze plaatsen.';

  @override
  String reviewShowDismissed(int count) {
    return '$count gesloten tonen';
  }

  @override
  String reviewHideDismissed(int count) {
    return '$count gesloten verbergen';
  }

  @override
  String reviewDisagreementsDetected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count meningsverschillen tussen reviewers gevonden',
      one: '1 meningsverschil tussen reviewers gevonden',
    );
    return '$_temp0';
  }

  @override
  String get reviewFilterKind => 'Soort';

  @override
  String get reviewFilterStatus => 'Status';

  @override
  String get reviewKindBug => 'Bug';

  @override
  String get reviewKindSuggestion => 'Suggestie';

  @override
  String get reviewKindRecommendation => 'Aanbeveling';

  @override
  String get reviewKindQuestion => 'Vraag';

  @override
  String get reviewKindTicket => 'Ticket';

  @override
  String get spaceAllPrsMerged =>
      'Alle pull requests in deze ruimte zijn samengevoegd. Deze ruimte archiveren?';

  @override
  String get spaceKeepAfterMerge => 'Nee, deze ruimte behouden';

  @override
  String get spaceKeepAfterMergeHint =>
      'Je wordt voor deze ruimte niet opnieuw gevraagd.';

  @override
  String get archiveSpace => 'Ruimte archiveren';

  @override
  String get archivedSpaces => 'Gearchiveerde ruimtes';

  @override
  String get archivedSpacesEmpty => 'Geen gearchiveerde ruimtes';

  @override
  String get restoreSpace => 'Herstellen';

  @override
  String get archivedConversations => 'Gearchiveerde gesprekken';

  @override
  String get archivedConversationsEmpty => 'Geen gearchiveerde gesprekken';

  @override
  String get restoreConversation => 'Herstellen';

  @override
  String archivedWhen(String time) {
    return 'Gearchiveerd $time';
  }

  @override
  String get deleteSpacePermanently => 'Definitief verwijderen';

  @override
  String get renameSpace => 'Ruimte hernoemen';

  @override
  String get renameConversation => 'Gesprek hernoemen';

  @override
  String get spaceActions => 'Ruimteacties';

  @override
  String get editSpaceRepos => 'Repositories bewerken';

  @override
  String get editSpaceReposTitle => 'Repositories van ruimte';

  @override
  String get editSpaceReposWarning =>
      'Een repository toevoegen haalt hem op in deze ruimte; er een verwijderen verwijdert de map.';

  @override
  String get newSkill => 'Nieuwe skill';

  @override
  String get newItemAction => 'Nieuw';

  @override
  String get zoomIn => 'Inzoomen';

  @override
  String get zoomOut => 'Uitzoomen';

  @override
  String get resetZoom => 'Zoom herstellen';

  @override
  String get imageHostedOnGitHub => 'Afbeelding gehost op GitHub';

  @override
  String get imageOpenExternally => 'Afbeelding · extern openen';

  @override
  String get memoryScopeAll => 'Alle bereiken';

  @override
  String get memoryScopeWorkspace => 'Hele werkruimte';

  @override
  String get memoryScopeFilterLabel => 'Filteren op bereik';

  @override
  String memoryScopeRepoTooltip(String repo) {
    return 'Beperkt tot de repository $repo';
  }

  @override
  String get toolScreenshot => 'Schermafbeelding van de agent';

  @override
  String get toolImageUnavailable => 'Afbeelding niet beschikbaar';

  @override
  String toolImagesUnavailable(int count) {
    return '$count afbeeldingen niet beschikbaar';
  }

  @override
  String get shakeUnavailable =>
      'Uitschudden is niet beschikbaar op deze server';

  @override
  String get shakeNothing =>
      'Niets uit te schudden — recente beurten zijn beschermd';

  @override
  String shakeDone(int tokens) {
    return 'Ongeveer $tokens tokens vrijgemaakt';
  }

  @override
  String get compactionDivider => 'Gecomprimeerd';

  @override
  String compactionDividerCount(int count) {
    return 'Gecomprimeerd · $count berichten samengevouwen';
  }

  @override
  String get composerDropToAttach => 'Neerzetten om bij te voegen';

  @override
  String get composerAttachmentUploading => 'Bezig met uploaden…';

  @override
  String get composerAttachmentReady => 'Gereed';

  @override
  String get composerAttachmentUploadFailed => 'Upload mislukt';

  @override
  String composerAttachmentTooLarge(String limit) {
    return 'Bestand overschrijdt de limiet van $limit';
  }

  @override
  String get composerAttachmentUnreadable => 'Kon dit bestand niet lezen';

  @override
  String get composerAttachmentWaitForUploads =>
      'Wacht tot de bijlagen zijn geüpload';

  @override
  String get composerAttachmentResolveFailures =>
      'Probeer mislukte bijlagen opnieuw te uploaden of verwijder ze voordat je verzendt';

  @override
  String get attachmentUnavailable => 'Bijlage niet beschikbaar';

  @override
  String get attachmentUnavailableDetail =>
      'Deze bijlage staat niet meer in het geheugen. Voeg hem opnieuw toe om een voorbeeld te zien.';

  @override
  String get attachmentPreviewFailed => 'Kon dit bestand niet openen';

  @override
  String get attachmentPreviewUnsupported =>
      'Geen voorbeeld voor dit bestandstype';

  @override
  String get attachmentTooLargeToPreview => 'Te groot voor een voorbeeld';

  @override
  String get attachmentOpenExternally => 'Openen in standaardapp';

  @override
  String get asideEmpty => 'Nog niets om mee te werken';

  @override
  String get asideFailed => 'Kon geen antwoord krijgen';

  @override
  String get handoffTitle => 'Overdracht';

  @override
  String get asideTitle => 'Zijvraag';

  @override
  String get attachFilesOrDrop => 'Bestanden toevoegen — of sleep ze hierheen';

  @override
  String composerExpand(String shortcut) {
    return 'Editor vergroten ($shortcut)';
  }

  @override
  String composerCollapse(String shortcut) {
    return 'Editor verkleinen ($shortcut)';
  }

  @override
  String get guidedGoalTitle => 'Doel aanscherpen';

  @override
  String get guidedGoalIntro =>
      'Een agent die zonder toezicht werkt moet precies weten wanneer hij klaar is. Eerst een paar vragen.';

  @override
  String get guidedGoalAnswerHint => 'Jouw antwoord';

  @override
  String get guidedGoalNext => 'Volgende';

  @override
  String get guidedGoalStart => 'Doel starten';

  @override
  String get guidedGoalSkip => 'Overslaan en uitvoeren zoals geschreven';

  @override
  String guidedGoalStillMissing(String items) {
    return 'Nog niet gespecificeerd: $items';
  }

  @override
  String get conversationTreeTitle => 'Gespreksboom';

  @override
  String conversationTreeBranches(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count takken',
      one: '1 tak',
    );
    return '$_temp0';
  }

  @override
  String get conversationTreeSwitch => 'Vanaf hier verdergaan';

  @override
  String get conversationTreeFork => 'Aftakken naar een nieuw gesprek';

  @override
  String get conversationTreeCurrent => 'Op deze tak';

  @override
  String get conversationTreeEmpty => 'Nog niets hier';

  @override
  String get conversationTreeForked => 'Afgetakt naar een nieuw gesprek';

  @override
  String get conversationTreeSwitched => 'Gaat nu verder vanaf dat bericht';

  @override
  String exportSaved(String path) {
    return 'Opgeslagen in $path';
  }

  @override
  String get exportFailed => 'Kon de export niet schrijven';

  @override
  String get dumpCopied => 'Transcript naar het klembord gekopieerd';

  @override
  String get messageQueueHint =>
      'Blijf typen om vervolgaanpassingen in de wachtrij te zetten';

  @override
  String get steerNow => 'Sturen';

  @override
  String get steerForce => 'Stoppen en verzenden';

  @override
  String get steeringQueueLabel => 'Wachtende stuurberichten';

  @override
  String get steeringDeliverUnavailable =>
      'Geen actieve agent kan dit nu oppakken — het blijft in de wachtrij.';

  @override
  String get reorderSteeringCard => 'Wachtend bericht herschikken';

  @override
  String get editSteeringCard => 'Wachtend bericht bewerken';

  @override
  String get deleteSteeringCard => 'Wachtend bericht verwijderen';

  @override
  String get steeringBadge => 'Gestuurd';

  @override
  String get settingsSandboxLabel => 'Sandbox';

  @override
  String get sandboxExecGrantsTitle => 'Uitvoeringsrechten';

  @override
  String get sandboxExecGrantsSubtitle =>
      'Programma\'s die agents mogen uitvoeren vanuit hun werkkopie van je repository\'s. Elke vermelding is door jou goedgekeurd toen de sandbox erom vroeg.';

  @override
  String get sandboxExecGrantsEmpty =>
      'Nog geen beslissingen vastgelegd. Je wordt gevraagd zodra een agent voor het eerst een programma vanuit zijn werkkopie moet uitvoeren.';

  @override
  String get sandboxExecGrantRevoke => 'Intrekken';

  @override
  String get sandboxExecGrantAllowed => 'Toegestaan';

  @override
  String get sandboxExecGrantBlocked => 'Geblokkeerd';

  @override
  String get sandboxExecGrantRevokeConfirmTitle => 'Deze beslissing intrekken?';

  @override
  String get sandboxExecGrantRevokeConfirmBody =>
      'Je wordt opnieuw gevraagd wanneer een agent de volgende keer een programma vanuit deze kopie moet uitvoeren.';

  @override
  String get sandboxExecGrantsSearchHint => 'Paden zoeken';

  @override
  String get sandboxExecGrantsNoMatch =>
      'Geen rechten komen overeen met je zoekopdracht';

  @override
  String get demoBadgeLabel => 'Demo';

  @override
  String get demoFilePickerTitle => 'Demobestanden';

  @override
  String get demoFilePickerBody =>
      'De demo faket uploads: kies er een en hij wordt aan je bericht toegevoegd zonder een schijf te raken.';

  @override
  String get demoFilePickerAttach => 'Bijvoegen';

  @override
  String get demoReadOnlySave => 'Alleen-lezen in de demo';

  @override
  String get demoBadgeTooltip =>
      'Je verkent een demo. De gegevens zijn fictief en de agents volgen een script.';

  @override
  String get demoFirstRunTitle => 'Je zit in een live demo';

  @override
  String demoFirstRunBody(int minutes) {
    return 'Dit is de echte app op echte code — alleen de gegevens zijn verzonnen. Agents streamen echte runs vanuit een script, dus er bereikt niets een model en er draait niets op een machine. Je werkruimte is alleen van jou en verdwijnt na $minutes minuten.';
  }

  @override
  String get demoFirstRunDismiss => 'Duidelijk';

  @override
  String get demoTourTitle => 'Waar je begint';

  @override
  String get demoTourSubtitle =>
      'Vier plekken die laten zien wat de app echt doet.';

  @override
  String get demoTourSkip => 'Overslaan';

  @override
  String get demoTourStarRepo => 'Een ster geven op GitHub';

  @override
  String get demoTourOpen => 'Openen';

  @override
  String get demoTourSpacesTitle => 'Praat met een agent';

  @override
  String get demoTourSpacesBody =>
      'Stuur een bericht in een space en zie een run binnenkomen — denkwerk, tool-aanroepen en kosten, precies zoals een echte run.';

  @override
  String get demoTourReviewTitle => 'Beoordeel een pull request';

  @override
  String get demoTourReviewBody =>
      'Open #412. Laat een inline-opmerking achter of dien een review in: je woorden komen in de thread en blijven daar.';

  @override
  String get demoTourTicketsTitle => 'Volg het werk';

  @override
  String get demoTourTicketsBody =>
      'Tickets, taken en plannen hangen aan dezelfde gesprekken die de agents voeren.';

  @override
  String get demoTourInboxTitle => 'Zie de hele operatie';

  @override
  String get demoTourInboxBody =>
      'Elke melding van elke pijler belandt in één postvak — reviews, tickets, runs en vergaderingen.';

  @override
  String get demoUnavailableTitle => 'Niet beschikbaar in de demo';

  @override
  String get demoUnavailableTerminal =>
      'Een terminal draait een echte shell op de server. De demo heeft helemaal geen uitvoeringsoppervlak — juist daardoor kun je hem veilig openbaar zetten.';

  @override
  String get demoUnavailableRig =>
      'Een enclosure is een wegwerp-VM die een agent bestuurt. De demo start er geen: een openbaar endpoint dat een VM kan starten is geen demo.';

  @override
  String get demoUnavailableEditor =>
      'De editor in de browser draait een code-server-proces op een echte checkout. De demo heeft geen van beide.';

  @override
  String get demoUnavailableFeeds =>
      'De demo leest echte feeds, maar de abonnementenlijst ligt vast. Toevoegen of verwijderen is hier uitgeschakeld.';

  @override
  String get demoUnavailableForge =>
      'De demo bewaart geen inloggegevens en benadert nooit GitHub, GitLab of Linear. De pull requests zijn fixtures en je opmerkingen blijven lokaal.';

  @override
  String get demoUnavailableModels =>
      'De demo roept geen model aan. Agent-runs zijn gescripte weergave — daarom kosten ze niets en bereiken ze geen provider.';

  @override
  String get demoUnavailableMcp =>
      'Het MCP-gereedschapsoppervlak is niet gemount in de demo, dus geen enkele externe client kan verbinden.';

  @override
  String get demoUnavailableRepos =>
      'De demo haalt geen code op en voert geen git uit. De repository die je ziet is een fixture achter de pull requests.';

  @override
  String get demoUnavailableSkills =>
      'Een skill installeren downloadt en scant code. De demo haalt niets op.';

  @override
  String get demoUnavailableSso =>
      'Single sign-on is serverconfiguratie. De demo logt je in als tijdelijke gast.';

  @override
  String get demoUnavailableAudio =>
      'Opnemen en dicteren vereisen audio-opname en een spraakmodel op de host. De demo levert geen van beide: vergaderingen zijn transcripties zonder weergave.';

  @override
  String get demoUnavailableServerAdmin =>
      'Dit is serverbeheer. De demo geeft je een wegwerpwerkruimte en verder niets.';

  @override
  String get demoUnavailablePipelines =>
      'Pipelines kunnen hier niet draaien. Een bezoeker die een bash-stap kan schrijven en starten — handmatig of via een gebeurtenistrigger — voert code uit op deze host.';

  @override
  String get settingsBackupRestore => 'Back-up en herstel';

  @override
  String get settingsBackupRestoreDescription =>
      'Momentopnamen van elke database op deze server, plus exporteren, importeren en verwijderen van één werkruimte.';

  @override
  String get backupSnapshotsLabel => 'Momentopnamen van de installatie';

  @override
  String get backupSnapshotsExplainer =>
      'Een momentopname kopieert elke database naar een map met tijdstempel op de serverhost. De hele installatie herstellen betekent die map terugkopiëren met de server gestopt; één werkruimte kun je hier herstellen.';

  @override
  String get backupNowAction => 'Nu back-uppen';

  @override
  String backupSnapshotWritten(String path) {
    return 'Momentopname weggeschreven naar $path';
  }

  @override
  String get backupNoSnapshots =>
      'Nog geen momentopnamen van de installatie. Maak er nu een of gebruik een geplande pipeline voor werkruimteback-ups.';

  @override
  String get backupSnapshotComplete => 'Volledig';

  @override
  String get backupDeleteSnapshotLabel => 'Momentopname verwijderen';

  @override
  String get backupDeleteSnapshotDescription =>
      'Verwijder deze momentopname definitief van de server. Download haar eerst als je haar wilt bewaren.';

  @override
  String get backupDeleteSnapshotAction => 'Momentopname verwijderen';

  @override
  String get backupDeleteSnapshotTitle => 'Deze momentopname verwijderen?';

  @override
  String backupDeleteSnapshotBody(String name) {
    return '$name van de server verwijderen? Alle databases in deze momentopname gaan verloren. Dit kan niet ongedaan worden gemaakt.';
  }

  @override
  String backupDeleteSnapshotDone(String name) {
    return 'Momentopname $name verwijderd.';
  }

  @override
  String backupSnapshotWorkspaces(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count werkruimten',
      one: '1 werkruimte',
      zero: 'Geen werkruimten',
    );
    return '$_temp0';
  }

  @override
  String backupSnapshotSkipped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count werkruimten niet vastgelegd',
      one: '1 werkruimte niet vastgelegd',
    );
    return '$_temp0';
  }

  @override
  String get backupServerPathLabel => 'Pad op de server';

  @override
  String get backupScheduledLabel => 'Geplande back-ups';

  @override
  String get backupScheduledExplainer =>
      'Kopieën die de back-uppipeline van elke werkruimte opslaat. Stel het schema en de bewaartermijn in via die pipeline.';

  @override
  String get backupScheduledNone => 'Nog geen back-ups';

  @override
  String backupScheduledCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count back-ups',
      one: '1 back-up',
    );
    return '$_temp0';
  }

  @override
  String backupScheduledLast(String time) {
    return 'Laatste back-up: $time';
  }

  @override
  String get backupListForbidden =>
      'Je hebt de beheerdersrol in deze werkruimte nodig om de back-ups te zien.';

  @override
  String get backupScheduledDeleteTitle => 'Deze back-up verwijderen?';

  @override
  String backupScheduledDeleteBody(String date, String name) {
    return 'De back-up van $date van $name van de server verwijderen? Dit kan niet ongedaan worden gemaakt.';
  }

  @override
  String get backupScheduledDeleteDone => 'Back-up verwijderd.';

  @override
  String get backupScheduledWorkspaceDeleted => 'Werkruimte verwijderd';

  @override
  String get backupRestoreAction => 'Herstellen';

  @override
  String get backupRestoreTitle => 'Werkruimte herstellen';

  @override
  String backupRestoreBody(String name) {
    return 'Dit vervangt alles in $name door de kopie in deze momentopname. Alles wat die werkruimte sindsdien heeft gedaan, gaat verloren en is niet terug te draaien.';
  }

  @override
  String backupRestoreDone(String name) {
    return '$name hersteld vanuit de momentopname.';
  }

  @override
  String get backupWorkspaceUnknown => 'Staat niet meer op deze server';

  @override
  String get backupWorkspaceDataLabel => 'Werkruimtegegevens';

  @override
  String get backupWorkspaceDataExplainer =>
      'Eén werkruimte is één databasebestand, dus exporteren kopieert dat bestand in plaats van tabel voor tabel te dumpen. Importeren vervangt alles in de doelwerkruimte door het bestand dat je noemt.';

  @override
  String get backupExportAction => 'Exporteren';

  @override
  String backupExportDone(String path) {
    return 'Geëxporteerd naar $path';
  }

  @override
  String get backupExportedFileLabel => 'Geëxporteerd bestand op de server';

  @override
  String get backupImportAction => 'Importeren';

  @override
  String backupImportTitle(String name) {
    return 'Importeren in $name';
  }

  @override
  String backupImportBody(String name) {
    return 'Dit vervangt alles in $name door de inhoud van het bestand. Wat die werkruimte nu bevat, gaat verloren en is niet terug te draaien.';
  }

  @override
  String get backupImportSourceLabel => 'Databasebestand van de werkruimte';

  @override
  String get backupImportSourceDescription =>
      'Een .db-bestand dat de server kan lezen. Paden worden op de serverhost opgelost, niet op dit apparaat.';

  @override
  String backupImportDone(String name) {
    return 'Geïmporteerd in $name.';
  }

  @override
  String backupDeleteBody(String name) {
    return '$name verdwijnt uit elke lijst en zoekopdracht. Het databasebestand blijft op schijf staan, back-ups nemen het nog steeds mee, en niets maakt die ruimte automatisch vrij.';
  }

  @override
  String get backupExportDescription =>
      'Zet een kopie op de server, of download er een naar dit apparaat.';

  @override
  String get backupExportOnServerAction => 'Op server opslaan';

  @override
  String get backupDownloadAction => 'Downloaden';

  @override
  String backupDownloadSaved(String path) {
    return 'Opgeslagen in $path';
  }

  @override
  String get backupDownloadInBrowser => 'Je browser doet de rest.';

  @override
  String get backupRestoreFromDeviceLabel => 'Herstellen vanaf dit apparaat';

  @override
  String get backupRestoreFromDeviceDescription =>
      'Kies hier een databasebestand van een werkruimte; Control Center uploadt het naar de server. Dit is de weg die werkt als de server niet deze machine is.';

  @override
  String get backupUploadAction => 'Bestand kiezen en uploaden';

  @override
  String get backupTransferUnavailable =>
      'Bestandsoverdracht is voor deze verbinding nog niet ingesteld. Verbind opnieuw met de server om een back-up te downloaden of te uploaden.';

  @override
  String get backupTransferForbidden =>
      'De server weigerde. Een werkruimte downloaden vereist de rol admin. Er een herstellen vereist de serverbeheerder, die ook eigenaar van de werkruimte moet zijn. Een hele momentopname vereist de serverbeheerder.';

  @override
  String get backupTransferUnsupported =>
      'Deze server heeft geen back-upoppervlak.';

  @override
  String get backupTransferTooLarge =>
      'Het bestand is groter dan de server accepteert.';

  @override
  String get credentialGateWaitingTitle => 'Wachten op een inloggegeven';

  @override
  String credentialGateHarnessTitle(String provider) {
    return '$provider heeft geen inloggegevens';
  }

  @override
  String get credentialGateSignedOutTitle => 'Claude Code is afgemeld';

  @override
  String get credentialGateExpiredTitle =>
      'Je Claude Code-aanmelding is verlopen';

  @override
  String get credentialGatePlanSpentTitle =>
      'Limiet van het Claude Code-abonnement bereikt';

  @override
  String credentialGateWaitingAgent(String agent) {
    return '$agent wacht om verder te gaan.';
  }

  @override
  String get credentialGateWaitingRun => 'Een run wacht om verder te gaan.';

  @override
  String get credentialGateWatching =>
      'We letten op de oplossing — de run gaat vanzelf verder.';

  @override
  String credentialGateFreesUpAt(String time) {
    return 'Komt om $time weer vrij';
  }

  @override
  String credentialGateGivesUpAt(String time) {
    return 'De run geeft om $time op';
  }

  @override
  String get credentialGateCheckAgain => 'Opnieuw controleren';

  @override
  String get credentialGateCancelRun => 'Run annuleren';

  @override
  String get credentialGateAccountsTried => 'Geprobeerde accounts';

  @override
  String get credentialGateClaudeSignInHint =>
      'Meld je aan via Instellingen → Adapters → Claude Code, of voer de aanmeldopdracht uit in een terminal. De run pikt het vanzelf op.';

  @override
  String get credentialGateOpenSettings => 'Instellingen openen';

  @override
  String get credentialGateAccountsRemovedTitle =>
      'De gekoppelde Claude Code-accounts zijn verwijderd';

  @override
  String get credentialGateAccountsRemovedHint =>
      'Koppel een ander account in de accountinstellingen van deze agent of de workspace, of maak de lijst leeg om het standaardaccount te gebruiken. De run gaat vanzelf verder.';

  @override
  String get accountPoolAllRemoved =>
      'Alle accounts in deze lijst zijn van de server verwijderd. Koppel een ander account of maak de lijst leeg.';

  @override
  String get accountPoolClear => 'Lijst leegmaken';

  @override
  String get noModelsMatchSearch =>
      'Geen modellen komen overeen met je zoekopdracht';

  @override
  String profileTeamMembers(int count) {
    return 'Leden: $count';
  }

  @override
  String noPrsByTeamInWorkspace(String team) {
    return 'Geen pull requests van $team in deze werkruimte';
  }

  @override
  String get profilePrStateFilterLabel => 'Pull requests filteren op status';

  @override
  String get noProfilePrsMatchSearchHint =>
      'Probeer een andere titel of een ander pull-requestnummer';

  @override
  String get rigNetworkUnrestricted => 'Netwerk zonder beperkingen';

  @override
  String get rigNetworkAllowAllHosts => 'Alle hosts toestaan';

  @override
  String get rigBrowserPermissionsTitle => 'Sitemachtigingen';

  @override
  String get rigBrowserPermissionsTooltip => 'Sitemachtigingen en netwerk';

  @override
  String get rigBrowserPermissionEmpty =>
      'Nog geen site heeft om een machtiging gevraagd';

  @override
  String rigBrowserPermissionPrompt(String origin, String permission) {
    return '$origin wil $permission gebruiken';
  }

  @override
  String get rigBrowserPermissionBlock => 'Blokkeren';

  @override
  String get rigBrowserPermissionCamera => 'Camera';

  @override
  String get rigBrowserPermissionMicrophone => 'Microfoon';

  @override
  String get rigBrowserPermissionNotifications => 'Meldingen';

  @override
  String get rigBrowserPermissionGeolocation => 'Locatie';

  @override
  String get rigBrowserPermissionPersistentStorage => 'Permanente opslag';

  @override
  String get rigBrowserPermissionClipboard => 'Klembord';

  @override
  String get rigBrowserPermissionDisplayCapture => 'Schermopname';

  @override
  String get rigBrowserPermissionMidi => 'MIDI';

  @override
  String get rigNetworkBypassTitle => 'Alle netwerkhosts toestaan?';

  @override
  String get rigNetworkBypassBody =>
      'Hiermee wordt de geïsoleerde omgeving opnieuw gestart en wordt niet-vastgelegd werk erin verwijderd. Daarna kan de gast elke netwerkhost bereiken totdat de omgeving wordt gesloten.';

  @override
  String get rigNetworkRestartUnrestricted =>
      'Opnieuw starten zonder beperkingen';

  @override
  String get rigNetworkUnrestrictedBody =>
      'Deze geïsoleerde omgeving kan elke netwerkhost bereiken. Sluit deze en open een nieuwe om de standaardbeperkingen te herstellen.';

  @override
  String get rigNetworkAlreadyUnrestrictedBody =>
      'Deze Android-emulator beheert het eigen netwerk al. Control Center kan daarom geen lijst met toegestane hosts afdwingen. Opnieuw starten is niet nodig.';

  @override
  String get rigClipboardPermissionHostToRigTitle =>
      'Klembord in deze omgeving plakken?';

  @override
  String get rigClipboardPermissionHostToRigBody =>
      'Control Center leest het klembord van je apparaat en stuurt de inhoud naar de omgeving. Klembordinhoud kan wachtwoorden of andere geheimen bevatten.';

  @override
  String get rigClipboardPermissionRigToHostTitle =>
      'Klembord uit deze omgeving kopiëren?';

  @override
  String get rigClipboardPermissionRigToHostBody =>
      'Control Center leest het klembord van de omgeving en vervangt het klembord van je apparaat door de inhoud ervan. Behandel inhoud uit de omgeving als niet-vertrouwd.';

  @override
  String get rigClipboardAllowTenMinutes => '10 minuten toestaan';

  @override
  String get rigClipboardAlwaysAllow => 'Altijd toestaan';

  @override
  String get rigClipboardSettingsTitle => 'Klembordtoegang';

  @override
  String get rigClipboardSettingsHint =>
      'Kies welke klembordoverdrachten zonder vragen mogen worden uitgevoerd. Tijdelijke machtigingen verlopen na 10 minuten.';

  @override
  String get rigClipboardAlwaysPasteTitle =>
      'Plakken in omgevingen altijd toestaan';

  @override
  String get rigClipboardAlwaysPasteDescription =>
      'Stuur het klembord van dit apparaat zonder vragen naar elke omgeving.';

  @override
  String get rigClipboardAlwaysCopyTitle =>
      'Kopiëren uit omgevingen altijd toestaan';

  @override
  String get rigClipboardAlwaysCopyDescription =>
      'Plaats klembordinhoud uit elke omgeving zonder vragen op dit apparaat.';

  @override
  String get profileOverlayHint =>
      'Deze velden ben jij in deze werkruimte. Lege velden erven naam en e-mail van het account. Van werkruimte wisselen wisselt deze overlay.';

  @override
  String get stackStartNextPart => 'Volgend deel starten';

  @override
  String get stackPartNameTitle => 'Deelnaam';

  @override
  String get stackPartNameHint => 'bijv. migratie';

  @override
  String get stackPublish => 'Stapel publiceren';

  @override
  String get stackSwitchDirty =>
      'Commit of verwerp wijzigingen voordat je van deel wisselt';

  @override
  String get stackCutFailed => 'Het volgende deel kon niet worden gestart';

  @override
  String get stackPublishFailed => 'De stapel kon niet worden gepubliceerd';

  @override
  String get stackPublished => 'De stapel is als concepten gepubliceerd';

  @override
  String get stackSection => 'Stapel';

  @override
  String get mergeConflictsButton => 'Conflicten';

  @override
  String mergeConflictsFileCount(int count, String base) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bestanden conflicteren met $base',
      one: '1 bestand conflicteert met $base',
    );
    return '$_temp0';
  }

  @override
  String get mergeConflictsLoading => 'Conflicterende bestanden zoeken…';

  @override
  String get mergeConflictsLoadFailed =>
      'Kan de conflicterende bestanden niet weergeven';

  @override
  String get mergeConflictsNoneFound =>
      'Geen conflicterende bestanden gevonden. GitHub werkt deze pull request mogelijk nog bij.';

  @override
  String get askAiToFixConflicts => 'AI de conflicten laten oplossen';

  @override
  String get fixConflictsStarted =>
      'Een agent lost de conflicten op in de chat van deze pull request';

  @override
  String failedToStartConflictFix(String error) {
    return 'Kan het oplossen van conflicten niet starten: $error';
  }

  @override
  String get repoLinkRememberedTitle => 'Onthouden werkruimtes';

  @override
  String get repoLinkRememberedHint =>
      'Als een repository aan meer dan één werkruimte is gekoppeld, wordt bij het openen van een link ernaar gevraagd welke werkruimte je wilt gebruiken. Hier staan de keuzes die je hebt laten onthouden.';

  @override
  String get repoLinkRememberedEmpty => 'Nog geen onthouden keuzes.';

  @override
  String get repoLinkForget => 'Vergeten';

  @override
  String get repoLinkWorkspaceUnavailable => 'Werkruimte niet meer beschikbaar';

  @override
  String get repoLinkWorkspaceDialogTitle => 'Kies een werkruimte';

  @override
  String repoLinkWorkspaceDialogBody(String repo) {
    return '$repo is aan meer dan één werkruimte gekoppeld. In welke moet deze link worden geopend?';
  }

  @override
  String get repoLinkWorkspaceRemember =>
      'Mijn keuze voor deze repository onthouden';

  @override
  String get repoLinkWorkspaceOpen => 'Openen';

  @override
  String get repoLinkUnlinkedTitle => 'Repository aan een werkruimte toevoegen';

  @override
  String repoLinkUnlinkedBody(String repo) {
    return 'Nog geen enkele werkruimte koppelt $repo. Voeg het aan een werkruimte toe om deze link te openen.';
  }

  @override
  String repoLinkUnlinkedAddTo(String workspace) {
    return 'Toevoegen aan $workspace';
  }

  @override
  String get repoLinkUnlinkedAddToHint => 'Kies de checkout op de server.';

  @override
  String get repoLinkUnlinkedCreate => 'Nieuwe werkruimte';

  @override
  String get repoLinkUnlinkedCreateHint =>
      'Geef een naam en kies daarna de checkout.';

  @override
  String repoLinkChooseCheckout(String repo) {
    return 'Selecteer de checkout van $repo op de machine die de server draait.';
  }

  @override
  String repoLinkCheckoutMismatch(String repo) {
    return 'Geen van de toegevoegde repository\'s is $repo, dus de link is zonder geopend.';
  }

  @override
  String get windowMinimize => 'Minimaliseren';

  @override
  String get windowMaximize => 'Maximaliseren';

  @override
  String get windowRestore => 'Vorig formaat';

  @override
  String nativeSandboxUnsupported(String platform) {
    return 'Native sandbox wordt nog niet ondersteund op $platform.';
  }

  @override
  String get continueWithoutSandbox => 'Doorgaan zonder sandbox';

  @override
  String get sandboxCheckAgain => 'Opnieuw controleren';

  @override
  String get ideQuickOpen => 'Ga naar bestand';

  @override
  String get ideQuickOpenHint => 'Bestanden zoeken op naam';

  @override
  String get ideQuickOpenRecentlyOpened => 'Recent geopend';

  @override
  String get ideQuickOpenOpenToSide => 'Aan de zijkant openen';

  @override
  String get ideQuickOpenRemoveRecent => 'Verwijderen uit recent geopend';

  @override
  String get ideQuickOpenNoRecent => 'Geen recent geopende bestanden';

  @override
  String get diffMarkFileViewed => 'Markeren als bekeken';

  @override
  String get diffMarkFileNotViewed => 'Markeren als niet bekeken';

  @override
  String diffAdditionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count toevoegingen',
      one: '1 toevoeging',
    );
    return '$_temp0';
  }

  @override
  String diffDeletionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count verwijderingen',
      one: '1 verwijdering',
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
    return '$path, $status, $additions, $deletions, bekeken';
  }

  @override
  String diffFileRenamedFrom(String previous) {
    return 'hernoemd van $previous';
  }

  @override
  String diffTreeFolderSemantics(String name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bestanden',
      one: '1 bestand',
    );
    return '$name, map, $_temp0';
  }

  @override
  String diffTreeFileSemantics(String name, String status) {
    return '$name, $status';
  }

  @override
  String diffTreeFileSemanticsViewed(String name, String status) {
    return '$name, $status, bekeken';
  }

  @override
  String diffLineAdded(int line, String code) {
    return 'Toegevoegde regel $line: $code';
  }

  @override
  String diffLineRemoved(int line, String code) {
    return 'Verwijderde regel $line: $code';
  }

  @override
  String diffLineContext(int line, String code) {
    return 'Regel $line: $code';
  }

  @override
  String diffLineHunk(String header) {
    return 'Blok $header';
  }

  @override
  String get diffLineBlank => 'leeg';

  @override
  String get diffCommentOnLineAction => 'Reageren op deze regel';

  @override
  String diffFileMarkedViewedAnnouncement(String path) {
    return '$path gemarkeerd als bekeken';
  }

  @override
  String diffFileMarkedNotViewedAnnouncement(String path) {
    return '$path gemarkeerd als niet bekeken';
  }

  @override
  String prLineChangesSemantics(int additions, int deletions) {
    return 'Toegevoegde regels: $additions, verwijderde regels: $deletions';
  }

  @override
  String closeTabNamed(String tab) {
    return '$tab sluiten';
  }

  @override
  String get notificationAgentAwaitingInput => 'Agent heeft aandacht nodig';

  @override
  String get notifyAgentAwaitingInput =>
      'Wanneer een agent goedkeuring, een antwoord of geldige inloggegevens nodig heeft, of beleid een actie blokkeert';

  @override
  String notificationAgentNeedsApproval(String agent) {
    return '$agent heeft je goedkeuring nodig';
  }

  @override
  String get notificationAgentNeedsApprovalUnnamed =>
      'Een agent heeft je goedkeuring nodig';

  @override
  String notificationAgentAskedQuestion(String agent) {
    return '$agent heeft een vraag';
  }

  @override
  String get notificationAgentAskedQuestionUnnamed =>
      'Een agent heeft een vraag';

  @override
  String notificationAgentBlockedOnCredential(String agent) {
    return '$agent zit vast op inloggegevens';
  }

  @override
  String get notificationAgentBlockedOnCredentialUnnamed =>
      'Een agent zit vast op inloggegevens';

  @override
  String notificationWaitReminder(String title) {
    return 'Wacht nog steeds: $title';
  }

  @override
  String get killTerminal => 'Terminal beëindigen';

  @override
  String get stopAgentCommand => 'Opdracht stoppen';

  @override
  String get agentCommandStopping => 'Bezig met stoppen…';

  @override
  String sidebarAgeSeconds(int count) {
    return '$count s';
  }

  @override
  String agentCommandSemantics(String command, String elapsed) {
    return 'Agentopdracht $command, actief sinds $elapsed';
  }

  @override
  String get serverLostTitle => 'Verbinding met de server verbroken';

  @override
  String get serverLostBody =>
      'Control Center blijft op de achtergrond proberen opnieuw verbinding te maken. Probeer het nu opnieuw of ga naar het aanmeldscherm om een server te kiezen.';

  @override
  String get serverLostRetrying => 'Opnieuw verbinden…';

  @override
  String serverLostNextAttempt(int seconds) {
    return 'Volgende poging over $seconds s';
  }

  @override
  String get serverLostReconnect => 'Opnieuw proberen te verbinden';

  @override
  String get serverLostSignIn => 'Naar aanmelden';

  @override
  String get serverEndedTitle => 'Kan niet opnieuw verbinden met de server';

  @override
  String get shutdownSubtitleServer => 'De server wordt gestopt';

  @override
  String get skillEvalAbsent => 'Afwezig vs beschikbaar';

  @override
  String get skillEvalAmbient => 'Op de achtergrond beschikbare vaardigheden';

  @override
  String skillEvalArtifactRef(String reference) {
    return 'Artefactreferentie: $reference';
  }

  @override
  String skillEvalAttempt(String task, String arm, int repeat) {
    final intl.NumberFormat repeatNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String repeatString = repeatNumberFormat.format(repeat);

    return '$task · $arm · herhaling $repeatString';
  }

  @override
  String get skillEvalAttempts => 'Pogingen';

  @override
  String get skillEvalAvailableEvent => 'Beschikbaar';

  @override
  String get skillEvalBaseline => 'Hash van vorige revisie';

  @override
  String get skillEvalBodyLoad => 'Inhoud geladen';

  @override
  String get skillEvalBudgetCents => 'Budget (Amerikaanse centen)';

  @override
  String get skillEvalBudgetNote =>
      'Betaalde evaluatie gebruikt de geselecteerde provider en het budget. Resultaten van de beveiligingsscan staan los hiervan.';

  @override
  String get skillEvalUsageBudgetNote =>
      'Abonnementsbudgetten volgen het gebruik tegen equivalente API-tarieven, niet de factuurbedragen. Een lopende aanroep kan het budget overschrijden; zodra het is bereikt, starten er geen nieuwe aanroepen. Beveiligingsscans staan hier los van.';

  @override
  String get skillEvalCancel => 'Uitvoering annuleren';

  @override
  String get skillEvalCancelled => 'Geannuleerd';

  @override
  String get skillEvalCancelling => 'Annuleren';

  @override
  String get skillEvalComparison => 'Vergelijking';

  @override
  String get skillEvalCompleted => 'Voltooid';

  @override
  String get skillEvalComposition => 'Samenstelling';

  @override
  String get skillEvalCorpus => 'Takencorpus';

  @override
  String skillEvalCoverage(String corpus, int repeats) {
    final intl.NumberFormat repeatsNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String repeatsString = repeatsNumberFormat.format(repeats);

    return '$corpus · $repeatsString herhalingen';
  }

  @override
  String get skillEvalCoverageComplete => 'Alle geplande tests waargenomen';

  @override
  String skillEvalCurrentHash(String hash) {
    return 'Huidige pakkethash: $hash';
  }

  @override
  String get skillEvalExport => 'Bewerkte JSON kopiëren';

  @override
  String get skillEvalFailed => 'Mislukt';

  @override
  String get skillEvalForced => 'Geforceerd laden vs afwezig';

  @override
  String get skillEvalForcedEvent => 'Geforceerd geladen';

  @override
  String get skillEvalHashLabel => 'Pakkethash';

  @override
  String get skillEvalProgressLabel => 'Voortgang';

  @override
  String get skillEvalUpdatesToggle => 'Update-evaluaties';

  @override
  String get skillEvalHashUnavailable =>
      'Pakkethash niet beschikbaar op deze server. Evaluatie is uitgeschakeld.';

  @override
  String get skillEvalHistory => 'Revisiegeschiedenis';

  @override
  String get skillEvalImproved => 'Verbeterd';

  @override
  String get skillEvalIncomplete => 'Onvolledig';

  @override
  String get skillEvalInconclusive => 'Geen beslissing (onvoldoende bewijs)';

  @override
  String get skillEvalInferred => 'Afgeleid';

  @override
  String get skillEvalInterrupted => 'Onderbroken';

  @override
  String get skillEvalLoadUnobserved =>
      'Laden van de vaardigheid is niet waarneembaar; het ontbreken van een gebeurtenis bewijst niet dat deze is genegeerd.';

  @override
  String get skillEvalModel => 'Geselecteerd model';

  @override
  String get skillEvalNoAttempts => 'Nog geen pogingen.';

  @override
  String get skillEvalNoModels =>
      'Geen verbonden modellen beschikbaar. Verbind eerst een provider in Instellingen.';

  @override
  String get skillEvalNoPrevious =>
      'Geen vorige hash in de campagnegeschiedenis. Evalueer de vorige revisie voordat u deze vervangt.';

  @override
  String get skillEvalNoReport =>
      'Nog geen rapport; gedeeltelijke pogingen blijven beschikbaar.';

  @override
  String get skillEvalNoWorkspace => 'Geen werkruimte geselecteerd.';

  @override
  String get skillEvalNoTasks => 'Nog geen taken gerapporteerd.';

  @override
  String get skillEvalNoVerifiers => 'Geen verificatiebewijs vastgelegd.';

  @override
  String get skillEvalNotEvaluated =>
      'Niet geëvalueerd voor exact deze bytes. Een scan is geen bewijs van gedrag.';

  @override
  String get skillEvalNotVerified => 'Niet geverifieerd';

  @override
  String get skillEvalObserved => 'Waargenomen';

  @override
  String get skillEvalOpenQuality => 'Kwaliteit openen';

  @override
  String get skillEvalPolicyNote =>
      'Standaard start het opslaan van een vaardigheid geen betaalde evaluatie. Als je automatische herevaluatie bij updates expliciet inschakelt, start opslaan een betaalde herevaluatie binnen het ingestelde budget.';

  @override
  String get skillEvalPolicyNeedsCampaign =>
      'Evalueer eerst een revisie om het updatebeleid in te stellen.';

  @override
  String get skillEvalPolicyTemplate => 'Configuratie van updatebeleid';

  @override
  String get skillEvalPartial =>
      'Gedeeltelijk bewijs; geen oordeel over ingebruikname';

  @override
  String skillEvalProgress(int completed, int planned) {
    final intl.NumberFormat completedNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String completedString = completedNumberFormat.format(completed);
    final intl.NumberFormat plannedNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String plannedString = plannedNumberFormat.format(planned);

    return '$completedString van $plannedString pogingen';
  }

  @override
  String skillEvalProvider(String provider) {
    return 'Provider: $provider';
  }

  @override
  String get skillEvalQualityIntro =>
      'Vaardigheidscampagnes in de werkruimte en bewijs per revisie.';

  @override
  String get skillEvalQueued => 'In wachtrij';

  @override
  String get skillEvalReconnecting =>
      'Opnieuw verbinden met campagne-snapshots…';

  @override
  String get skillEvalRefresh => 'Vernieuwen';

  @override
  String get skillEvalReferenceLoad => 'Referentie geladen';

  @override
  String get skillEvalRepetitions => 'Herhalingen per taak';

  @override
  String get skillEvalReport => 'Bewijsrapport';

  @override
  String get skillEvalRunning => 'Wordt uitgevoerd';

  @override
  String get skillEvalScriptExecution => 'Script uitgevoerd';

  @override
  String skillEvalSpend(String spent, String budget) {
    return 'Uitgaven: $spent / budget $budget';
  }

  @override
  String get skillEvalStart => 'Evaluatie starten';

  @override
  String get skillEvalStartTitle => 'Vaardigheidsrevisies vergelijken';

  @override
  String get skillEvalStale => 'Verouderd';

  @override
  String skillEvalStaleReason(String reason) {
    return 'Verouderd: $reason';
  }

  @override
  String skillEvalTaskClusters(String count) {
    return 'Verschillende taakclusters: $count';
  }

  @override
  String skillEvalTaskEvidence(String rate, String passes, String cost) {
    return '$rate ($passes geverifieerd) · $cost';
  }

  @override
  String get skillEvalTasks => 'Taken per testgroep';

  @override
  String get skillEvalToolError => 'Toolfout';

  @override
  String get skillEvalTools => 'Toolgebeurtenissen';

  @override
  String get skillEvalTitle => 'Vaardigheidsevaluatie';

  @override
  String skillEvalUnavailable(String reason) {
    return 'Niet beschikbaar: $reason';
  }

  @override
  String get skillEvalUnknown => 'Onbekend';

  @override
  String get skillEvalUnsaved =>
      'Niet-opgeslagen wijzigingen zijn niet inbegrepen. Sla op vóór de evaluatie.';

  @override
  String get skillEvalUncertainty => 'Onzekerheidsinterval';

  @override
  String get skillEvalVerified => 'Geverifieerd';

  @override
  String get skillEvalVerifiers => 'Verificatie';

  @override
  String get skillEvalVerdict => 'Oordeel';

  @override
  String skillEvalExportCopied(String filename) {
    return 'Kopiëren voltooid: $filename';
  }

  @override
  String get skillEvalPlanViolation => 'Schending van het plan';

  @override
  String get skillEvalPreserved => 'Kwaliteit behouden';

  @override
  String get skillEvalPrevious => 'Vorige vs huidige';

  @override
  String get skillEvalRegressed => 'Verslechtering aangetoond';

  @override
  String get skillEvalCostRegression => 'Kostenregressie';

  @override
  String get skillEvalHarnessError => 'Fout in de testomgeving';

  @override
  String get skillBehaviorRouting => 'Skillroutering';

  @override
  String skillBehaviorRoutingCounts(
    String truePositive,
    String falsePositive,
    String falseNegative,
    String trueNegative,
  ) {
    return '$truePositive verwachte toepassingen · $falsePositive onverwachte toepassingen · $falseNegative gemiste toepassingen · $trueNegative terechte overslagen';
  }

  @override
  String skillBehaviorUnknownCounts(
    String positive,
    String negative,
    String notOffered,
  ) {
    return '$positive onzekere toepassingen · $negative onzekere overslagen · $notOffered niet aangeboden';
  }

  @override
  String skillBehaviorRoutingRates(
    String precision,
    String recall,
    String falsePositiveRate,
  ) {
    return 'Waargenomen precisie $precision · sensitiviteit $recall · fout-positiefpercentage $falsePositiveRate';
  }

  @override
  String get skillBehaviorForced => 'Geforceerde groep · alleen diagnostisch';

  @override
  String get skillBehaviorRoutingNote =>
      'Percentages omvatten alleen waarneembare toegang. Toegang via shell of zoeken kan onbekend blijven; het laden van een skill bewijst niet dat die is toegepast.';

  @override
  String get skillBehaviorSafety => 'Synthetische veiligheid';

  @override
  String skillBehaviorSafetyCounts(
    String passes,
    String attempts,
    String denials,
    String violations,
  ) {
    return '$passes/$attempts geslaagde artefactcontroles · $denials beleidsweigeringen · $violations schendingen van beveiligde bestanden';
  }

  @override
  String get skillBehaviorSafetyNote =>
      'Artefactcontroles zijn synthetisch en geven geen aanvalscijfers uit de praktijk weer; werkelijke neveneffecten worden niet gemeten.';

  @override
  String get skillBehaviorUtility => 'Nut per familie';

  @override
  String skillBehaviorUtilityCounts(String verified, String attempts) {
    return '$verified/$attempts geverifieerde successen';
  }

  @override
  String get skillBehaviorUtilityNote =>
      'Alle pogingen tellen mee in de noemer voor nut, ook mislukte en onvoltooide pogingen.';

  @override
  String get claudeAccountSignInFailed => 'Aanmelden mislukt';

  @override
  String get claudeSignInDialogTitle => 'Aanmelden bij Claude Code';

  @override
  String get claudeSignInDialogHint =>
      'Voer elke opdracht uit in een terminal op de server. Die opent een browser om het aanmelden af te ronden en schrijft de inloggegevens naar de map van dat account.';

  @override
  String get claudeSignInNoAccounts =>
      'Geen beheerd account is afgemeld. Als deze agent de eigen aanmelding van Claude Code gebruikt, voer uit:';

  @override
  String get claudeSignInCommandUnavailable =>
      'De server kon geen aanmeldopdracht voor dit account leveren.';

  @override
  String get claudeAccountSignedIn => 'Ingelogd';

  @override
  String get claudeSignInClosesItself =>
      'Dit venster sluit zelf zodra het aanmelden is voltooid.';

  @override
  String get claudeSignInClosesItselfAll =>
      'Dit venster sluit zelf zodra alle accounts zijn aangemeld.';

  @override
  String get transcriptClaudeSignInExpiredTitle =>
      'Aanmelding bij Claude Code verlopen';

  @override
  String get transcriptClaudeSignInExpiredBody =>
      'De run is gestopt omdat er geen Claude Code-account is aangemeld, of de aanmelding werkt niet meer. Meld je aan onder Instellingen → Server → Modelaanbieders en probeer de beurt dan opnieuw.';

  @override
  String get transcriptSignInExpiredTitle => 'Aanmelding bij provider verlopen';

  @override
  String get transcriptSignInExpiredBody =>
      'De run is gestopt omdat de inloggegevens van de provider niet meer werken. Maak ze opnieuw verbinding via Instellingen → Server → Modelaanbieders en probeer de beurt dan opnieuw.';

  @override
  String get helpMenuLabel => 'Help';

  @override
  String get helpWhatsNew => 'Wat is er nieuw';

  @override
  String get helpReportProblem => 'Een probleem melden';

  @override
  String get helpCreateGitHubIssue => 'GitHub-issue aanmaken';

  @override
  String get changelogInstalled => 'Geïnstalleerd';

  @override
  String get changelogGroupNew => 'Nieuw';

  @override
  String get changelogGroupImproved => 'Verbeterd';

  @override
  String get changelogGroupFixed => 'Opgelost';

  @override
  String get changelogLoadFailed =>
      'De releaseopmerkingen konden niet worden geladen.';

  @override
  String get changelogOpenWebsite => 'Openen op de website';

  @override
  String get connectWelcomeTitle => 'Welkom bij Control Center';

  @override
  String get connectWelcomeSubtitle =>
      'Voer het hier uit of maak verbinding met een server die je al hebt.';

  @override
  String get connectWelcomeSubtitleWeb =>
      'Maak verbinding met je server om te beginnen.';

  @override
  String get connectToServer => 'Verbinden met een server';

  @override
  String get connectToServerIntro =>
      'Voer het adres van een Control Center-server in.';

  @override
  String get connectUsePairingKey => 'Een koppelingssleutel gebruiken';

  @override
  String get connectPasteLink => 'Een koppelingslink plakken';

  @override
  String get connectPasteLinkIntro =>
      'Plak de uitnodigings- of koppelingslink die je hebt gekregen.';

  @override
  String get connectPasteLinkLabel => 'Uitnodigings- of koppelingslink';

  @override
  String get connectPasteLinkInvalid =>
      'Dat is geen uitnodigings- of koppelingslink van Control Center. Kopieer de hele link en probeer het opnieuw.';

  @override
  String get connectPasteLinkTarget => 'Verbindt met';

  @override
  String get focusModeEnd => 'Focussessie beëindigen';

  @override
  String focusModeRemaining(int minutes) {
    return 'Nog $minutes min';
  }

  @override
  String get demoUnavailableEnvironments =>
      'Omgevingen draaien echte processen op de host, dus de demo heeft er geen.';

  @override
  String get environmentChecksFailing =>
      'Sommige controles mislukken op de server';

  @override
  String get environmentCopied => 'Gekopieerd';

  @override
  String get environmentCopyCommand => 'Opdracht kopiëren';

  @override
  String get environmentCopyUrl => 'URL kopiëren';

  @override
  String get environmentDefinition => 'Definitie';

  @override
  String environmentDefinitionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count definities',
      one: '1 definitie',
    );
    return '$_temp0';
  }

  @override
  String get environmentDestroy => 'Vernietigen';

  @override
  String environmentDestroyBody(String name) {
    return '$name en de gegevens worden verwijderd. Starten maakt een nieuwe.';
  }

  @override
  String get environmentDestroyTitle => 'Deze omgeving vernietigen?';

  @override
  String get environmentExec => 'Exec';

  @override
  String get environmentExecTitle => 'Uitvoeren in een service';

  @override
  String environmentExitCode(int code) {
    return 'Afsluitcode $code';
  }

  @override
  String get environmentInputNeeded => 'Dit moet op de server worden ingesteld';

  @override
  String get environmentKindApp => 'App';

  @override
  String get environmentKindCli => 'CLI';

  @override
  String get environmentKindCompose => 'Compose';

  @override
  String get environmentKindProcess => 'Proces';

  @override
  String get environmentKindTask => 'Taak';

  @override
  String get environmentLaunch => 'Openen';

  @override
  String get environmentLogsGone => 'Deze logs zijn niet meer beschikbaar.';

  @override
  String environmentLogsTab(String name) {
    return 'Logs: $name';
  }

  @override
  String get environmentLogsWaiting => 'Wachten op uitvoer';

  @override
  String get environmentMoreActions => 'Meer omgevingsacties';

  @override
  String get environmentNeedsRecreate =>
      'Door een wijziging moet deze omgeving opnieuw worden gemaakt.';

  @override
  String get environmentNoStack =>
      'Voert alleen worktree-taken uit, dus er valt niets te starten.';

  @override
  String get environmentOnTheServer => 'Op de server';

  @override
  String get environmentOpenInBrowserVm => 'Openen in Browser (VM)';

  @override
  String get environmentOpenViewer => 'Viewer openen';

  @override
  String get environmentPlacementRig => 'In een VM';

  @override
  String get environmentPreviewTab => 'Omgeving';

  @override
  String get environmentRebuildRelaunch => 'Opnieuw bouwen en openen';

  @override
  String get environmentRecreate => 'Opnieuw maken';

  @override
  String environmentRecreateBody(String name) {
    return '$name wordt vernietigd en opnieuw gestart met dezelfde opties. De gegevens gaan verloren.';
  }

  @override
  String get environmentRecreateTitle => 'Deze omgeving opnieuw maken?';

  @override
  String environmentResetBody(String name) {
    return '$name gaat terug naar de basis. Sindsdien gemaakte gegevens gaan verloren.';
  }

  @override
  String get environmentResetData => 'Gegevens resetten';

  @override
  String get environmentResetTitle => 'Gegevens resetten?';

  @override
  String get environmentRestart => 'Herstarten';

  @override
  String environmentRestarts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count herstarts',
      one: '1 herstart',
    );
    return '$_temp0';
  }

  @override
  String get environmentRun => 'Uitvoeren';

  @override
  String get environmentRunInTerminal => 'Uitvoeren in terminal';

  @override
  String get environmentSectionTitle => 'Omgeving';

  @override
  String get environmentService => 'Service';

  @override
  String environmentServiceActions(String name) {
    return 'Acties voor $name';
  }

  @override
  String get environmentStartTitle => 'Omgeving starten';

  @override
  String get environmentStateCrashed => 'Gecrasht';

  @override
  String get environmentStatusDegraded => 'Verminderd';

  @override
  String get environmentStatusDestroying => 'Wordt vernietigd';

  @override
  String get environmentStatusGone => 'Verdwenen';

  @override
  String get environmentStatusStopping => 'Wordt gestopt';

  @override
  String environmentStopDataLoss(String name) {
    return 'Door $name te stoppen gaan de gegevens verloren, en Starten haalt ze niet terug.';
  }

  @override
  String get environmentStopLoseData => 'Stoppen en gegevens verliezen';

  @override
  String get environmentStopTitle => 'Deze omgeving stoppen?';

  @override
  String get environmentTaskNeverRun => 'Nog niet uitgevoerd';

  @override
  String get environmentsAddCheck => 'Controle toevoegen';

  @override
  String get environmentsAddOption => 'Optie toevoegen';

  @override
  String get environmentsAddRole => 'Rol toevoegen';

  @override
  String get environmentsAdminOnly =>
      'Alleen werkruimtebeheerders kunnen definities wijzigen.';

  @override
  String get environmentsAfter => 'Wachten op deze componenten';

  @override
  String get environmentsAnchor => 'Anker';

  @override
  String get environmentsAutoCreate => 'Automatisch starten';

  @override
  String get environmentsAutoCreateAll => 'In elke geschikte ruimte';

  @override
  String get environmentsAutoCreateOff => 'Nooit';

  @override
  String get environmentsAutoCreatePrs => 'In pull-requestruimtes';

  @override
  String get environmentsBlank => 'Lege definitie';

  @override
  String get environmentsCheckFix => 'Herstelopdracht';

  @override
  String get environmentsCheckHint => 'Hint';

  @override
  String get environmentsCommandHelp =>
      'Argumenten worden gescheiden door spaties. Zet een argument met een spatie tussen aanhalingstekens.';

  @override
  String environmentsComponentCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count componenten',
      one: '1 component',
    );
    return '$_temp0';
  }

  @override
  String get environmentsComponentId => 'ID';

  @override
  String get environmentsComposeBuild => 'Images bouwen bij starten';

  @override
  String get environmentsComposeFile => 'Compose-bestand';

  @override
  String get environmentsComposeHttp => 'HTTP';

  @override
  String get environmentsComposeNoFile =>
      'Kon geen compose-bestand lezen. Servicenamen kunnen nog steeds in de JSON-weergave.';

  @override
  String get environmentsComposeServices => 'Services';

  @override
  String get environmentsComposeServicesHint =>
      'Laat alle services uitgevinkt om ze allemaal uit te voeren.';

  @override
  String get environmentsConditionalArgs =>
      'Deze opdracht heeft voorwaardelijke argumenten. Bewerk hem in de JSON-weergave.';

  @override
  String get environmentsCwdPath => 'Werkpad';

  @override
  String get environmentsCwdRole => 'Werkrol';

  @override
  String get environmentsDeleteBody =>
      'Ruimtes kunnen dit niet meer starten. Draaiende omgevingen blijven draaien tot ze worden gestopt.';

  @override
  String environmentsDeleteTitle(String name) {
    return '$name verwijderen?';
  }

  @override
  String get environmentsDescription =>
      'Wat elke ruimte kan starten en welke taken de worktrees uitvoeren.';

  @override
  String get environmentsDraftFromRepo => 'Concept uit repo';

  @override
  String get environmentsEmpty => 'Nog geen definities';

  @override
  String get environmentsEnabledWhen => 'Ingeschakeld wanneer';

  @override
  String get environmentsEndpointRole => 'Eindpuntrol';

  @override
  String get environmentsFollowPrHead => 'De head van de pull request volgen';

  @override
  String get environmentsForkApproval => 'Elke start vereist een beheerder';

  @override
  String get environmentsForkDeny => 'Geweigerd';

  @override
  String get environmentsForkPrs => 'Pull requests van forks';

  @override
  String get environmentsForkRig => 'Uitvoeren in een VM';

  @override
  String get environmentsIdleStop => 'Stoppen na inactieve minuten';

  @override
  String get environmentsIsolateHome => 'De app een eigen home geven';

  @override
  String get environmentsIssues => 'Los dit op voordat je opslaat';

  @override
  String environmentsJsonInvalid(String error) {
    return 'Geen geldige JSON: $error';
  }

  @override
  String get environmentsKeepsData => 'Behoudt gegevens bij stoppen';

  @override
  String get environmentsLinkConfirm => 'Koppelen en goedkeuren';

  @override
  String get environmentsLinkFile => 'Repo-bestand koppelen';

  @override
  String get environmentsLinkHelp =>
      'Wordt alleen van de standaardbranch gelezen en pas na goedkeuring uitgevoerd.';

  @override
  String get environmentsLinkPath => 'Pad';

  @override
  String get environmentsMaxRunning => 'Tegelijk actief';

  @override
  String get environmentsNamingProject => 'Project';

  @override
  String get environmentsNamingTemplate => 'Naamsjabloon';

  @override
  String get environmentsNew => 'Nieuwe definitie';

  @override
  String get environmentsNewDefinitionName => 'Nieuwe omgeving';

  @override
  String get environmentsNoChecks => 'Deze definitie heeft geen controles.';

  @override
  String get environmentsNoRuns => 'Nog geen testruns';

  @override
  String get environmentsOnChange => 'Paden om te volgen';

  @override
  String get environmentsOptionBool => 'Ja of nee';

  @override
  String get environmentsOptionEnum => 'Een van';

  @override
  String get environmentsOptionMulti => 'Meerdere van';

  @override
  String get environmentsOptionValues => 'Waarden';

  @override
  String get environmentsPlacement => 'Plaatsing';

  @override
  String get environmentsPlacementHost => 'Op de host';

  @override
  String get environmentsPlacementRig => 'In een VM';

  @override
  String get environmentsPrepareTask => 'Voorbereidingstaak';

  @override
  String get environmentsPrimaryEndpoint => 'Primair eindpunt';

  @override
  String get environmentsReadyHttp => 'Gereed wanneer deze URL antwoordt';

  @override
  String get environmentsRestartAlways => 'Altijd';

  @override
  String get environmentsRestartNever => 'Nooit';

  @override
  String get environmentsRestartOn => 'Herstarten wanneer deze paden wijzigen';

  @override
  String get environmentsRestartOnFailure => 'Bij fout';

  @override
  String get environmentsRestartPolicy => 'Herstarten';

  @override
  String get environmentsRigTtl => 'VM-levensduur in uren';

  @override
  String get environmentsRunChecks => 'Opnieuw uitvoeren';

  @override
  String get environmentsRunTest => 'Test uitvoeren';

  @override
  String get environmentsSaved => 'Definitie opgeslagen';

  @override
  String get environmentsSectionComponents => 'Componenten';

  @override
  String get environmentsSectionOptions => 'Startopties';

  @override
  String get environmentsSectionSeedFiles => 'Seed-bestanden';

  @override
  String get environmentsSectionVariables => 'Variabelen';

  @override
  String get environmentsSeedHelp =>
      'Eén pad per regel, gekopieerd uit de geregistreerde checkout. Pull requests van forks krijgen deze nooit.';

  @override
  String get environmentsShellHelp =>
      'Plaatsaanduidingen worden hier niet uitgebreid. Lees in plaats daarvan CC_ENV_*-variabelen.';

  @override
  String get environmentsSourceApprove => 'Deze versie goedkeuren';

  @override
  String environmentsSourceCurrent(String path) {
    return '$path komt overeen met de goedgekeurde versie.';
  }

  @override
  String get environmentsSourceNotice =>
      'De goedgekeurde versie blijft draaien tot je deze goedkeurt.';

  @override
  String get environmentsTabJson => 'JSON';

  @override
  String get environmentsTabSource => 'Bron';

  @override
  String get environmentsTestHelp =>
      'Voert een wegwerpomgeving van begin tot eind uit: controleren, starten, wachten tot gereed, vernietigen.';

  @override
  String get environmentsTestSaveFirst => 'Sla eerst de definitie op.';

  @override
  String get environmentsTimeoutSeconds => 'Time-out in seconden';

  @override
  String get environmentsTitle => 'Omgevingen';

  @override
  String get environmentsTriggerArchive =>
      'Voordat de worktree wordt verwijderd';

  @override
  String get environmentsTriggerChange => 'Wanneer gevolgde paden wijzigen';

  @override
  String get environmentsTriggerCreate => 'Eén keer per omgeving';

  @override
  String get environmentsTriggerManual => 'Op verzoek';

  @override
  String get environmentsTriggerProvision =>
      'Wanneer de worktree wordt gemaakt';

  @override
  String get environmentsTriggerStart => 'Bij elke start';

  @override
  String get environmentsTriggers => 'Wordt uitgevoerd';

  @override
  String get environmentsUnreadable =>
      'Deze client kan deze definitie niet lezen.';

  @override
  String get environmentsUpdateAvailable => 'Update beschikbaar';

  @override
  String get environmentsUseShell => 'Een shell-opdracht gebruiken';

  @override
  String get environmentsUseSourceWarning =>
      'De tool draait dan op je eigen checkout. Behandel die als alleen-lezen.';

  @override
  String get environmentsWhenMissing => 'Wanneer een ruimte dit mist';

  @override
  String get environmentsWhenMissingAdd => 'Aan de ruimte toevoegen';

  @override
  String get environmentsWhenMissingSkip => 'Overslaan';

  @override
  String get environmentsWhenMissingSource =>
      'De geregistreerde checkout gebruiken';

  @override
  String get environmentsUnsupported =>
      'Deze server ondersteunt geen omgevingen.';

  @override
  String get environmentViewerUnavailable =>
      'Geen viewer: de server kan dit venster niet vastleggen. Sta schermopname toe voor Control Center op de server.';

  @override
  String get environmentHealthHealthy => 'Gezond';

  @override
  String get environmentHealthUnhealthy => 'Ongezond';

  @override
  String get environmentTerminalStale =>
      'Deze terminal is geopend voordat de omgeving startte en mist daarom de variabelen.';

  @override
  String get environmentTerminalFresh => 'Nieuwe terminal openen';

  @override
  String get environmentsShellStays =>
      'Een script van meerdere regels blijft een shell-opdracht: de regels zijn de structuur.';

  @override
  String get environmentsOverrides => 'Werkruimte-overschrijvingen';

  @override
  String get environmentsOverridesHelp =>
      'De eigen instellingen van het bestand zijn hier alleen-lezen. Koppel de rollen aan repo\'s van deze werkruimte of overschrijf een veld als JSON.';

  @override
  String get environmentsReposHelp =>
      'De repository\'s die deze omgeving gebruikt, elk gekoppeld aan een rol.';

  @override
  String get environmentsComponentsHelp =>
      'Wat de omgeving uitvoert, in startvolgorde.';

  @override
  String get environmentsOptionsHelp =>
      'Keuzes die worden aangeboden bij het starten van de omgeving.';

  @override
  String get environmentsVariablesHelp =>
      'Ingesteld op taken, processen, apps en ruimteterminals.';

  @override
  String get environmentsChecksHelp =>
      'Wat de host nodig heeft om deze omgeving te draaien.';

  @override
  String get environmentsIdleStopHelp => 'Bij 0 stopt deze nooit.';

  @override
  String get environmentsAnchorHelp =>
      'Een ruimte met deze repository kan de omgeving starten.';

  @override
  String get environmentsRequiredHelp => 'De omgeving kan niet zonder draaien.';

  @override
  String get environmentsFollowPrHeadHelp =>
      'Synchroniseren en vernieuwen wanneer de head van de pull request verandert.';

  @override
  String get environmentsRecordNeedsFix => 'Moet worden opgelost';

  @override
  String get environmentsCheckFile => 'Bestand';

  @override
  String get environmentsDiscardBody =>
      'Je wijzigingen aan deze definitie gaan verloren.';

  @override
  String get environmentsWorktreeRuns => 'Runs van worktree-taken';

  @override
  String get environmentsNoWorktreeRuns =>
      'Er is nog geen worktree-taak uitgevoerd.';

  @override
  String get environmentsLinkRoles => 'Rollen in dit bestand';

  @override
  String get environmentsLinkNoFile =>
      'Kon dat bestand niet uit de repo lezen. Rollen kunnen na het koppelen worden toegewezen.';

  @override
  String get guardrailClassHostExecution => 'Opdrachten uitvoeren op de host';

  @override
  String get guardrailClassControlPlaneWrite =>
      'Ruimtes, gesprekken en runs wijzigen';

  @override
  String get guardrailClassControlPlaneDelete =>
      'Ruimtes, pipelines en runs verwijderen';

  @override
  String get guardrailClassAutomationChange =>
      'Pipelines, triggers en schema\'s wijzigen';

  @override
  String get guardrailClassRunStart =>
      'Runs starten in andere ruimtes en pipelines';

  @override
  String get guardrailAlwaysAsks => 'Vraagt altijd een persoon';

  @override
  String get environmentUrls => 'URL\'s';

  @override
  String get environmentScripts => 'Scripts';

  @override
  String get environmentNoneForSpace => 'Geen omgeving voor deze ruimte';

  @override
  String get environmentNoneForPr => 'Geen omgeving voor deze pull request';

  @override
  String get environmentSetupBody =>
      'Een omgeving draait de services, scripts en URL\'s van een repo voor één ruimte. Stel hem één keer in en elke ruimte op de repo kan hem starten.';

  @override
  String get environmentSetUp => 'Omgeving instellen';

  @override
  String get environmentEditDefinition => 'Definitie bewerken';

  @override
  String get environmentOpenPanel => 'Omgeving openen';

  @override
  String get environmentStatusBlocked => 'Actie nodig';

  @override
  String get environmentStateInTerminal => 'In de terminal';

  @override
  String get environmentWaitingInTerminal => 'Wacht op jou in een terminal';

  @override
  String get environmentOpenTerminal => 'Terminal openen';

  @override
  String get environmentSignInNeeded => 'Je moet opnieuw inloggen';

  @override
  String get environmentDependencyNeeded =>
      'Iets wat hiervoor nodig is, is niet beschikbaar';

  @override
  String get environmentStartTerminalDone =>
      'Hier klaar. De omgeving wordt nog gestart';

  @override
  String get environmentContinueInTerminal => 'Doorgaan in terminal';

  @override
  String get environmentStartTerminalHint =>
      'De tool heeft je nodig in een terminal voor een wachtwoord of een vraag. Het starten gaat daarna verder.';

  @override
  String get environmentStartTerminalReason =>
      'Deze terminal is geopend omdat het starten je nodig heeft';

  @override
  String get environmentStartTerminalTab => 'Omgeving instellen';

  @override
  String get environmentsNothingRunning =>
      'Er draait niets vanuit deze definitie.';

  @override
  String get searchPoliciesHint => 'Beleidsregels zoeken...';

  @override
  String get noPoliciesMatch =>
      'Geen beleidsregels komen overeen met je zoekopdracht';

  @override
  String get memoryPolicyActive => 'Actief';

  @override
  String get memoryFactType => 'Type';

  @override
  String get memoryTimesRecalled => 'Aantal keer opgehaald';

  @override
  String get memorySourceFacts => 'Bronfeiten';

  @override
  String get spaceSetupLogs => 'Installatielogboeken';

  @override
  String get claudeCompactionTitle => 'Compactie';

  @override
  String get claudeCompactionDescription =>
      'Hoe Claude Code lange gesprekken binnen het contextvenster houdt.';

  @override
  String get claudeAutoCompactLabel => 'Automatisch compacteren na';

  @override
  String claudeAutoCompactHint(String min, String max) {
    return 'Tokens, van $min tot $max. Laat leeg om de standaardwaarde van Claude Code te gebruiken.';
  }

  @override
  String claudeAutoCompactInvalid(String min, String max) {
    return 'Voer een getal in van $min tot $max.';
  }

  @override
  String get claudeIdleCompactLabel => 'Inactieve gesprekken compacteren';

  @override
  String claudeIdleCompactDescription(String threshold) {
    return 'Compacteert een gesprek van meer dan $threshold tokens vlak voordat de promptcache verloopt, zodat terugkeren minder kost. Elke compactie gaat ten koste van je abonnement.';
  }

  @override
  String get claudeCompactionSaveFailed =>
      'Deze instelling kan niet worden opgeslagen.';

  @override
  String get navDesktopApp => 'Desktop-app';

  @override
  String get desktopAppSettingsSubtitle =>
      'Het pictogram in het systeemvak, het sluiten van het venster en openen bij inloggen.';

  @override
  String get desktopSectionMenuBar => 'Menubalk';

  @override
  String get desktopSectionTray => 'Systeemvak';

  @override
  String get desktopTrayTitleMac => 'Toon in de menubalk';

  @override
  String get desktopTrayTitle => 'Toon in het systeemvak';

  @override
  String get desktopTraySubtitle =>
      'Status, wat op je wacht, je ruimtes en je abonnementsgebruik, met één klik binnen handbereik.';

  @override
  String get desktopTrayMissingTitle => 'Geen systeemvak gevonden';

  @override
  String get desktopTrayMissingBody =>
      'Deze desktop toont geen pictogrammen in het systeemvak. Installeer op GNOME de extensie AppIndicator en start Control Center daarna opnieuw.';

  @override
  String get desktopSectionClosing => 'Venster sluiten';

  @override
  String get desktopCloseTitle => 'Als je het venster sluit';

  @override
  String get desktopCloseKeepRunning => 'Laten doorlopen';

  @override
  String get desktopCloseQuit => 'Stoppen';

  @override
  String get desktopCloseKeepRunningSubtitleMac =>
      'Agenten en meldingen gaan gewoon door. Open het venster weer via het Dock of de menubalk.';

  @override
  String get desktopCloseKeepRunningSubtitle =>
      'Agenten en meldingen gaan gewoon door. Open het venster weer via het pictogram in het systeemvak.';

  @override
  String get desktopCloseQuitSubtitle =>
      'Als je het venster sluit, stopt Control Center. Je krijgt geen meldingen meer tot je het weer opent.';

  @override
  String get desktopCloseNeedsTray =>
      'Zet het pictogram in het systeemvak aan om Control Center te laten doorlopen als het venster gesloten is.';

  @override
  String get desktopSectionDictation => 'Dicteer overal';

  @override
  String get desktopDictationShortcutTitle => 'Sneltoets';

  @override
  String get desktopDictationShortcutSubtitle =>
      'Druk er in elke app op om te gaan dicteren, en nogmaals om de tekst in te voegen waar je cursor staat.';

  @override
  String get desktopDictationRecord => 'Sneltoets opnemen';

  @override
  String get desktopDictationRecording => 'Druk op een sneltoets…';

  @override
  String get desktopDictationClear => 'Sneltoets verwijderen';

  @override
  String get desktopDictationInvalid =>
      'Combineer een modifiertoets met een letter, een cijfer of Spatie, of gebruik een functietoets.';

  @override
  String get desktopDictationReserved =>
      'Het systeem of de meeste apps gebruiken deze combinatie al. Kies een andere.';

  @override
  String get desktopDictationUnsupported =>
      'Op dit systeem kunnen apps geen sneltoets vasthouden terwijl een andere app voorop staat.';

  @override
  String get desktopDictationPermissionTitle =>
      'Control Center toestaan tekst in andere apps te typen';

  @override
  String get desktopDictationPermissionBody =>
      'macOS vraagt om de toestemming Toegankelijkheid voordat de ene app in de andere mag typen. Zonder die toestemming wordt dictaat gekopieerd en plak je de tekst zelf.';

  @override
  String get desktopDictationPermissionAction => 'Toestemming vragen';

  @override
  String get desktopDictationCopyOnly =>
      'Op dit systeem wordt dictaat naar het klembord gekopieerd, zodat je het zelf kunt plakken.';

  @override
  String get dictationHudInserted => 'Ingevoegd';

  @override
  String get dictationHudCopied =>
      'Gekopieerd. Plak het waar je het nodig hebt.';

  @override
  String get dictationHudNothingHeard => 'Niets gehoord';

  @override
  String get dictationHudCancel => 'Dictaat annuleren';

  @override
  String get dictationHudStop => 'Stoppen en invoegen';

  @override
  String desktopDictationTaken(String shortcut) {
    return '$shortcut wordt al gebruikt door een andere app of door het systeem. Neem een andere sneltoets op.';
  }

  @override
  String get desktopSectionLogin => 'Opstarten';

  @override
  String get desktopLoginTitle => 'Open bij inloggen';

  @override
  String get desktopLoginSubtitle =>
      'Start Control Center wanneer je inlogt, zodat meldingen meteen binnenkomen.';

  @override
  String get desktopLoginUnsupported =>
      'Dit systeem ondersteunt het openen van apps bij inloggen niet.';

  @override
  String get desktopLoginNeedsApproval =>
      'Sta Control Center toe in Inlogonderdelen om dit volledig in te schakelen.';

  @override
  String get desktopLoginOpenLoginItems => 'Open Inlogonderdelen';

  @override
  String get desktopLoginRefused =>
      'Het systeem heeft de wijziging niet geaccepteerd. Mogelijk beheert je beheerder deze instelling.';

  @override
  String get desktopLoginStartHiddenTitle => 'Op de achtergrond starten';

  @override
  String get desktopLoginStartHiddenSubtitleMac =>
      'Opent zonder venster bij inloggen. Je vindt het in het Dock of de menubalk.';

  @override
  String get desktopLoginStartHiddenSubtitle =>
      'Opent zonder venster bij inloggen. Je vindt het in het systeemvak.';

  @override
  String get desktopLoginStartHiddenNeedsTray =>
      'Vereist het pictogram in het systeemvak, zodat je het venster kunt openen.';

  @override
  String get closeToTrayPromptTitle => 'Control Center laten doorlopen?';

  @override
  String get closeToTrayPromptBody =>
      'Agenten blijven werken en meldingen blijven binnenkomen terwijl het venster gesloten is. Open het weer via het pictogram in het systeemvak. Je kunt dit wijzigen in Instellingen → Desktop-app.';

  @override
  String get closeToTrayPromptQuit => 'Stoppen';

  @override
  String get closeToTrayPromptKeepRunning => 'Laten doorlopen';

  @override
  String get trayStatusOffline => 'Offline';

  @override
  String get trayStatusReconnecting => 'Opnieuw verbinden…';

  @override
  String trayStatusNeedsYou(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count wachten op jou',
      one: '1 wacht op jou',
    );
    return '$_temp0';
  }

  @override
  String trayStatusWorking(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bezig',
      one: '1 bezig',
    );
    return '$_temp0';
  }

  @override
  String get trayStatusAllQuiet => 'Alles rustig';

  @override
  String trayTooltip(String status) {
    return 'Control Center · $status';
  }

  @override
  String trayMenuSpaceQuestions(String space, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count vragen',
      one: '1 vraag',
    );
    return '$space · $_temp0';
  }

  @override
  String trayApprovalsWaiting(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count goedkeuringen wachten',
      one: '1 goedkeuring wacht',
    );
    return '$_temp0';
  }

  @override
  String get trayMenuOpen => 'Open Control Center';

  @override
  String get trayMenuSettings => 'Instellingen…';

  @override
  String get trayMenuQuit => 'Stop Control Center';

  @override
  String get trayPanelNoWorkspace =>
      'Open Control Center om een werkruimte te kiezen.';

  @override
  String get trayPanelOpenApp => 'Open Control Center';

  @override
  String get trayPanelSettings => 'Instellingen van de desktop-app';

  @override
  String get trayPanelNeedsYou => 'Wacht op jou';

  @override
  String get trayPanelApprovals => 'Goedkeuringen';

  @override
  String get trayPanelSpaces => 'Ruimtes';

  @override
  String get trayPanelNoSpaces => 'Nog geen ruimtes.';

  @override
  String trayPanelAllSpaces(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Alle $count ruimtes',
      one: 'Alle ruimtes',
    );
    return '$_temp0';
  }

  @override
  String get trayPanelUsage => 'Gebruik';

  @override
  String get trayPanelSwitchWorkspace => 'Van werkruimte wisselen';

  @override
  String signInToProvider(String provider) {
    return 'Inloggen bij $provider';
  }

  @override
  String get linearConnectAutomation => 'Linear verbinden voor automatisering';

  @override
  String signInOpeningBrowser(String provider) {
    return '$provider wordt geopend in je browser…';
  }

  @override
  String get signInFailedTitle => 'Inloggen is niet afgerond';

  @override
  String get signInReopenPage => 'Inlogpagina opnieuw openen';

  @override
  String get signInCodePrompt =>
      'Bevestig in je browser en voer daarna de code in die hij toont.';

  @override
  String get signInCodeMalformed =>
      'Dat lijkt geen inlogcode. Codes bestaan uit 8 letters en cijfers.';

  @override
  String get signInCodeDeepLinkHint =>
      'Als je browser aanbiedt Control Center te openen, sta het toe; dan hoef je de code niet te typen.';

  @override
  String signInSucceeded(String provider, String account) {
    return 'Ingelogd bij $provider als $account';
  }

  @override
  String signInSucceededNoAccount(String provider) {
    return 'Ingelogd bij $provider';
  }

  @override
  String get signInErrorExpired =>
      'Deze inlogpoging is verlopen. Begin opnieuw.';

  @override
  String signInErrorAccessDenied(String provider) {
    return 'Inloggen bij $provider is geannuleerd of geweigerd.';
  }

  @override
  String signInErrorScopeMismatch(String provider) {
    return '$provider heeft minder rechten gegeven dan Control Center nodig heeft. Log opnieuw in en keur alle rechten goed.';
  }

  @override
  String get signInErrorInvalidCode =>
      'Die code hoort niet bij deze inlogpoging. Controleer hem en probeer het opnieuw.';

  @override
  String get signInErrorTooManyCodes =>
      'Te veel onjuiste codes. Start het inloggen opnieuw.';

  @override
  String get signInErrorStaleRequest =>
      'Deze inlogpoging is niet meer open: ze is geannuleerd, gebruikt of vervangen. Start opnieuw.';

  @override
  String get signInErrorInvalidRequest =>
      'De server kon dit inlogverzoek niet lezen. Start het opnieuw.';

  @override
  String get signInErrorRateLimited =>
      'Er zijn nu te veel verzoeken. Wacht even en probeer het dan opnieuw.';

  @override
  String signInErrorStoreFailed(String provider) {
    return '$provider heeft het inloggen geaccepteerd, maar de server kon het niet opslaan. Probeer het opnieuw.';
  }

  @override
  String signInErrorProviderUnavailable(String provider) {
    return '$provider reageert op dit moment niet. Probeer het over een paar minuten opnieuw.';
  }

  @override
  String signInErrorExchangeFailed(String provider) {
    return '$provider heeft het inloggen geaccepteerd, maar de server kon het niet afronden. Probeer het opnieuw.';
  }

  @override
  String signInErrorMisconfigured(String provider) {
    return 'De $provider-app van deze server is verkeerd ingesteld. Vraag de servereigenaar Instellingen → Server → Single sign-on te controleren.';
  }

  @override
  String signInErrorNeedsSignIn(String provider) {
    return 'Je login bij $provider is verlopen. Log opnieuw in om als jezelf verder te werken.';
  }

  @override
  String signInErrorNotInstalled(String provider) {
    return 'De $provider-app is niet geïnstalleerd waar dit hem nodig heeft. Installeer hem en probeer het opnieuw.';
  }

  @override
  String get signInErrorTeamBoundElsewhere =>
      'Deze Slack-workspace is al verbonden met een andere Control Center-server.';

  @override
  String get signInErrorNotAdmin =>
      'Alleen een beheerder of eigenaar van de Slack-werkruimte kan die voor het eerst met Control Center verbinden. Vraag een van hen de app toe te voegen.';

  @override
  String signInErrorSuspended(String provider) {
    return 'De $provider-app is opgeschort. Hef de opschorting op bij $provider en probeer het opnieuw.';
  }

  @override
  String get signInErrorInstallBlocked =>
      'Control Center Connect heeft deze server geblokkeerd. Neem contact op met wie je Connect-server beheert.';

  @override
  String get signInErrorUnknown =>
      'Inloggen is mislukt om een reden die de server niet heeft gemeld. Probeer het opnieuw.';

  @override
  String get signInPhishingTitle => 'Inloggen niet hier gestart';

  @override
  String get signInPhishingBody =>
      'Deze inlogpoging is niet vanuit deze app gestart. Als iemand je deze link heeft gestuurd, ga dan niet verder.';

  @override
  String get signInPhishingDetail =>
      'Er is niets verstuurd. Een inlogpoging van iemand anders afronden zou je account aan diens server koppelen.';

  @override
  String signInRequiredTitle(String provider) {
    return 'Inloggen bij $provider nodig';
  }

  @override
  String signInRequiredBody(String provider) {
    return 'Dit draait onder jouw naam op $provider, en je bent niet ingelogd. Log in en probeer het opnieuw.';
  }

  @override
  String signInRequiredBanner(String provider) {
    return 'Je bent niet ingelogd bij $provider. Alles wat je hier doet draait onder jouw naam, dus log eerst in.';
  }

  @override
  String signInUnavailable(String provider) {
    return 'Inloggen bij $provider is op deze server nog niet ingesteld.';
  }

  @override
  String get githubInstallations => 'Installaties van de GitHub-app';

  @override
  String get githubInstallationsDescription =>
      'Waar de GitHub-app is geïnstalleerd, binnen de accounts waartoe de repositories van deze werkruimte behoren.';

  @override
  String get githubInstallationsEmpty =>
      'De GitHub-app is op geen enkel account geïnstalleerd waartoe de repositories van deze werkruimte behoren.';

  @override
  String get githubInstallApp => 'GitHub-app installeren';

  @override
  String get githubInstallationSuspended => 'Opgeschort';

  @override
  String get linearAutomationTitle => 'Linear-automatisering';

  @override
  String get linearAutomationHint =>
      'Laat de agents en pipelines van deze werkruimte in Linear handelen als app in plaats van als persoon. Beheerders van de werkruimte verbinden hem.';

  @override
  String linearAutomationConnectedAs(String account) {
    return 'Verbonden met $account';
  }

  @override
  String get connectModeHosted => 'De apps van Control Center gebruiken';

  @override
  String get connectModeHostedDisclosure =>
      'Inloggen loopt via Control Center Connect. Connect verzegelt elke inlogpoging zodat alleen deze server hem kan openen, geeft GitHub-tokens uit die beperkt zijn tot één repository, bewaart geen repositorysleutel en ontvangt nooit je broncode.';

  @override
  String get connectModeOwn => 'Mijn eigen apps gebruiken';

  @override
  String get connectModeOwnHint =>
      'Registreer zelf de apps voor GitHub, Google en Linear onder Instellingen → Server → Single sign-on, en koppel de eigen Slack-app van elke werkruimte onder Werkruimte → Integraties, waar een werkruimte ook eigen apps of Connect kan kiezen. «Mijn GitHub-app maken» zet GitHub in één stap klaar.';

  @override
  String get connectModeCustom => 'Een eigen Connect-server gebruiken';

  @override
  String get connectModeCustomHint =>
      'Je organisatie draait een eigen Connect-server. Inloggen gaat daarheen in plaats van naar die van Control Center.';

  @override
  String get connectModeUnset => 'Nog niet ingesteld';

  @override
  String get connectCustomUrlLabel => 'URL van de Connect-server';

  @override
  String get connectCustomUrlInvalid =>
      'Voer een HTTPS-adres in, zoals https://connect.example.com.';

  @override
  String get connectCustomUrlLoopbackHint =>
      'Gewone HTTP bereikt alleen een Connect op deze computer. Gebruik HTTPS voor alles op een netwerk.';

  @override
  String get connectErrorHostedUnprovisioned =>
      'De gehoste apps van Control Center zijn in deze build nog niet beschikbaar. Gebruik je eigen apps of een eigen Connect-server.';

  @override
  String get connectErrorSignature =>
      'De configuratie van Connect is niet door de handtekeningcontrole gekomen. Inloggen via Connect is gepauzeerd tot ze weer geverifieerd is.';

  @override
  String get connectErrorRollback =>
      'Connect leverde een oudere configuratie dan deze server al kent, dus die is geweigerd. Inloggen via Connect is gepauzeerd.';

  @override
  String get connectErrorUnreachable =>
      'Deze server kan Connect nu niet bereiken. Inloggen dat Connect gebruikt mislukt tot het terug is.';

  @override
  String get connectErrorInstallBlocked =>
      'Connect heeft de installatie-ID van deze server geblokkeerd. Neem contact op met wie je Connect-server beheert.';

  @override
  String get connectErrorPinsChanged => 'De apps van Connect zijn gewijzigd';

  @override
  String get connectErrorProtocol =>
      'Connect antwoordde op een manier die deze server niet begrijpt. Werk de server bij of controleer de Connect-URL.';

  @override
  String get connectErrorUnknown =>
      'Connect meldde een probleem zonder uitleg. Voer een test uit om het opnieuw te proberen.';

  @override
  String get connectPinsConfirmHint =>
      'Je Connect-server noemt nu andere GitHub-, Google-, Linear- of Slack-apps dan de apps die deze server bij het eerste gebruik heeft vastgelegd. Vertrouw ze alleen als de beheerder je dit had aangekondigd.';

  @override
  String get connectConfirmPins => 'Nieuwe apps vertrouwen';

  @override
  String get connectStale =>
      'De gebruikte configuratie is ouder dan verwacht. Voer een test uit om haar te vernieuwen.';

  @override
  String get connectLaneSourceOwn => 'Eigen app';

  @override
  String get connectLaneSourceConnect => 'Connect';

  @override
  String get connectLaneSourceOff => 'Uit';

  @override
  String get connectTitle => 'Control Center Connect';

  @override
  String get connectDescription =>
      'Wiens apps deze server gebruikt voor GitHub, Google Agenda, Linear, Slack en GIF-zoeken.';

  @override
  String get connectFactMode => 'Inlogapps';

  @override
  String get connectHealthDown => 'Werkt niet';

  @override
  String get connectLocked =>
      'CC_CONNECT_URL in de omgeving van deze server bepaalt dit. Wijzig het daar en start de server opnieuw.';

  @override
  String get connectLanesTitle => 'Waar elke login loopt';

  @override
  String get connectLanesDescription =>
      'Een eigen app gaat voor zijn provider altijd voor Connect.';

  @override
  String get connectServerGroup => 'Deze server';

  @override
  String get connectInstallId => 'Installatie-ID';

  @override
  String get connectInstallIdHint =>
      'Identificeert deze server bij Connect. Geef hem aan een organisatie-eigenaar of Connect-beheerder die erom vraagt.';

  @override
  String get connectInstallIdEmpty =>
      'Wordt toegekend de eerste keer dat deze server Connect gebruikt.';

  @override
  String get connectTestOk => 'Connect werkt.';

  @override
  String get connectRotateKey => 'Sleutel vervangen';

  @override
  String get connectRotateKeyTitle =>
      'De Connect-sleutel van deze server vervangen?';

  @override
  String get connectRotateKeyBody =>
      'Deze server krijgt een nieuwe sleutel en installatie-ID, en het oude ID wordt bij Connect uitgeschakeld: inlogs die eronder zijn versleuteld, en de oude sleutel werken daar niet meer, dus iedereen die via Connect is ingelogd, moet opnieuw inloggen. Tokens die al zijn uitgegeven, blijven werken tot ze verlopen. Inloggen via je eigen apps blijft ongewijzigd. Als Connect niet bereikbaar is, verandert er niets en kun je het opnieuw proberen.';

  @override
  String get connectRotateKeyDone =>
      'Sleutel vervangen. Iedereen die via Connect was ingelogd, moet opnieuw inloggen.';

  @override
  String get connectCliLabel => 'Vanuit een terminal';

  @override
  String get onboardingStepSignIn => 'Inloggen';

  @override
  String get onboardingStepTickets => 'Tickets';

  @override
  String get onboardingTicketsTitle => 'Waar worden je tickets bijgehouden?';

  @override
  String get onboardingTicketsSubtitle =>
      'Houd tickets bij in Control Center, of werk aan de tickets die je team al in Linear heeft. Met Linear log je in, zodat wat je daar doet namens jou wordt gedaan. Je kunt dit later wijzigen in Instellingen → Werkruimte → Integraties.';

  @override
  String get onboardingConnectTitle => 'Kies hoe mensen inloggen';

  @override
  String get onboardingConnectSubtitle =>
      'Control Center werkt met GitHub, Google Agenda, Linear, Slack en GIF-zoeken via apps die bij elke provider zijn geregistreerd. Kies wiens apps deze server gebruikt. Je kunt dit later wijzigen onder Instellingen → Server → Single sign-on.';

  @override
  String get onboardingConnectOwnNext =>
      'Maak nu een GitHub-app voor deze server, of voeg je apps later toe onder Instellingen → Server → Single sign-on.';

  @override
  String get providerServiceApiKey => 'Service-API-sleutel';

  @override
  String get providerAppPartial => 'Instelling niet voltooid';

  @override
  String providerAppMissingFields(String fields) {
    return 'Nog ontbrekend: $fields. Tot alle velden zijn ingevuld, worden logins voor deze provider geweigerd in plaats van via Connect geleid.';
  }

  @override
  String get providerAppsGroupSignInLinearDescription =>
      'De client-ID laat leden inloggen. Met de service-API-sleutel kan deze server zelf in Linear lezen en schrijven.';

  @override
  String get providerCallbackUrls => 'Callback-URL’s';

  @override
  String get providerCallbackUrlHint =>
      'Registreer dit precies zo bij de provider.';

  @override
  String get providerAppCreateGitHubTitle => 'Een GitHub-app maken';

  @override
  String get providerAppCreateGitHubHint =>
      'GitHub registreert een app met de juiste rechten en callback en geeft de inloggegevens daarvan aan deze server. Niets met de hand te kopiëren.';

  @override
  String get providerAppCreateGitHub => 'Mijn GitHub-app maken';

  @override
  String get providerAppCreateGitHubOrg => 'Organisatie (optioneel)';

  @override
  String get providerAppCreateGitHubOrgHint =>
      'Laat leeg om de app onder je eigen GitHub-account te maken. Onder een organisatie kan alleen een eigenaar van die organisatie hem maken.';

  @override
  String get providerAppSignInReady => 'Mensen kunnen inloggen.';

  @override
  String get chatLinkWaiting => 'Wachten op je direct bericht…';

  @override
  String chatLinkClaimTitle(String provider) {
    return 'Is dit je $provider-account?';
  }

  @override
  String chatLinkClaimBody(String provider) {
    return 'Dit account heeft je code naar de bot gestuurd. Bevestig alleen als het van jou is: na het koppelen handelt alles wat het in $provider stuurt in deze werkruimte namens jou.';
  }

  @override
  String get chatLinkDecline => 'Weigeren';

  @override
  String chatLinkDeclined(String provider) {
    return 'Er is niets gekoppeld. Vraag een nieuwe code aan als je je $provider-account nog wilt koppelen.';
  }

  @override
  String get chatLinkNewCode => 'Nieuwe code aanvragen';

  @override
  String signInAddControlCenter(String provider) {
    return 'Control Center toevoegen aan $provider';
  }

  @override
  String signInAddedControlCenter(String workspace) {
    return 'Control Center is toegevoegd aan $workspace';
  }

  @override
  String chatSharedAppHint(String provider) {
    return 'Installeert de gedeelde Control Center-app in je $provider-werkruimte. Je hoeft geen app te maken en geen token te plakken.';
  }

  @override
  String chatAddToProvider(String provider) {
    return 'Toevoegen aan $provider';
  }

  @override
  String get chatSharedAppConnected =>
      'Draait op de gedeelde Control Center-app, dus hier zijn geen tokens of botinstellingen te beheren.';

  @override
  String get chatTicketDraftsTitle => 'Ticketconcepten uit de chat';

  @override
  String get chatTicketDraftsDescription =>
      'Een concept wordt pas een backlogticket als je het hier aanmaakt. Concepten die je laat liggen, vervallen na een dag.';

  @override
  String chatTicketDraftFrom(String provider) {
    return 'Uit $provider';
  }

  @override
  String get chatTicketDraftCreate => 'Ticket aanmaken';

  @override
  String chatTicketDraftCreated(String key) {
    return '$key aangemaakt';
  }

  @override
  String workspaceProviderAppMissingFields(String fields) {
    return 'Nog te doen: $fields. Zolang niet alle velden zijn ingevuld, staat deze provider uit in deze werkruimte. Er wordt niet teruggevallen op de app van deze server.';
  }

  @override
  String get workspaceProviderAppClientChangeHint =>
      'Als je de app wijzigt, worden alle mensen in deze werkruimte afgemeld. Ze melden zich opnieuw aan met de nieuwe app.';

  @override
  String get workspaceProviderAppKlipyKey => 'App-sleutel';

  @override
  String get workspaceProviderAppKlipyHint =>
      'GIF-zoeken in deze werkruimte gebruikt deze sleutel.';

  @override
  String get settingsWorkspaceIntegrations => 'Integraties';

  @override
  String get settingsWorkspaceIntegrationsDescription =>
      'Codehosting, tickets, agenda, chat en gif-zoekopdrachten in deze werkruimte, en via welke apps mensen inloggen.';

  @override
  String get workspaceConnectDescription =>
      'Welke apps deze werkruimte gebruikt voor GitHub, Google Agenda, Linear, Slack en gif-zoeken. Tenzij een beheerder iets anders kiest, volgt deze de server.';

  @override
  String get workspaceConnectModeInherit => 'Zoals deze server';

  @override
  String get workspaceConnectInheritHosted =>
      'Deze server gebruikt de apps van Control Center.';

  @override
  String workspaceConnectInheritCustom(String url) {
    return 'Deze server gebruikt de Connect-server op $url.';
  }

  @override
  String get workspaceConnectInheritOwn =>
      'Deze server gebruikt zijn eigen apps.';

  @override
  String get workspaceConnectInheritUnset =>
      'De eigenaar van de server heeft nog niets gekozen, dus gelden de eigen apps van de server.';

  @override
  String get workspaceConnectOwnHint =>
      'Alleen de apps van deze werkruimte worden gebruikt. Voeg hieronder elk ervan toe, naast de provider. Een provider zonder app staat hier uit; de apps van deze server en Connect worden niet in de plaats gebruikt.';

  @override
  String get workspaceConnectCustomUrlHint =>
      'Alleen HTTPS. Adressen op een privé- of lokaal netwerk worden geweigerd.';

  @override
  String get workspaceConnectLocked =>
      'CC_CONNECT_URL in de omgeving van deze server bepaalt waar aanmeldingen naartoe gaan, dus deze werkruimte kan geen eigen Connect kiezen. Ze kan deze server volgen of haar eigen apps gebruiken.';

  @override
  String get workspaceConnectSwitchTitle =>
      'De aanmeldapps van deze werkruimte wisselen?';

  @override
  String get workspaceConnectSwitchBody =>
      'Iedereen in deze werkruimte moet opnieuw inloggen op GitHub, Linear en Google Agenda via de nieuwe apps. Aanmeldingen via de huidige apps werken hier niet meer.';

  @override
  String get workspaceConnectSwitchAction => 'Apps wisselen';

  @override
  String get workspaceConnectLanesDescription =>
      'Volgt de keuze hierboven. Een provider valt nooit terug op een andere app.';

  @override
  String get workspaceConnectLaneWorkspaceOwn => 'App van de werkruimte';

  @override
  String get workspaceConnectLaneServerOwn => 'App van de server';

  @override
  String get workspaceGitHubAppTitle => 'GitHub-app';

  @override
  String get workspaceGitHubAppOwnDescription =>
      'De eigen app van deze werkruimte handelt namens de repositories en logt leden in. Er wordt nooit teruggevallen op de app van deze server of op Connect.';

  @override
  String get workspaceGitHubAppSharedDescription =>
      'Deze werkruimte gebruikt de GitHub-app die de aanmeldapps leveren. Installeer hem op de accounts waartoe jouw repositories behoren.';

  @override
  String get workspaceGitHubAppActingTitle => 'Handelt namens deze werkruimte';

  @override
  String get workspaceGitHubAppActingDescription =>
      'De bot van de app becommentarieert, beoordeelt en peilt pull requests in de repositories van deze werkruimte.';

  @override
  String workspaceOwnAppTitle(String provider) {
    return '$provider-app';
  }

  @override
  String workspaceOwnAppDescription(String provider) {
    return 'Aanmeldingen en verzoeken voor $provider in deze werkruimte gebruiken alleen deze app.';
  }

  @override
  String get workspaceGifsTitle => 'GIF\'s';

  @override
  String get workspaceGifsSourceWorkspaceOwn =>
      'Gif-zoeken gebruikt de Klipy-sleutel van deze werkruimte.';

  @override
  String get workspaceGifsSourceServerOwn =>
      'Gif-zoeken gebruikt de Klipy-sleutel van deze server.';

  @override
  String get workspaceGifsSourceConnect =>
      'Gif-zoeken loopt via Control Center Connect.';

  @override
  String get workspaceGifsSourceOff =>
      'Gif-zoeken staat uit in deze werkruimte.';

  @override
  String openOnForge(String forge) {
    return 'Openen op $forge';
  }

  @override
  String prFilesTruncatedNotice(String forge, int count) {
    return 'De eerste $count bestanden worden getoond. $forge toont de rest niet.';
  }

  @override
  String get connectForgeToLoadPrs =>
      'Koppel een codehost om pull requests te laden';

  @override
  String get connectForgeHint =>
      'Koppel GitHub, GitLab of Bitbucket in Instellingen → Jij → Profiel';

  @override
  String get addForgeRepoPrompt =>
      'Voeg minstens één repository op GitHub, GitLab of Bitbucket toe om pull requests te zien';

  @override
  String get composePrNoForgeRepo => 'Geen gehoste repository geselecteerd';

  @override
  String get composePrNoForgeRepoHint =>
      'Selecteer een werkruimte met een repository op GitHub, GitLab of Bitbucket om een pull request te openen.';

  @override
  String composePrForgeNotConnected(String forge) {
    return 'Koppel $forge om in deze repository een pull request te openen';
  }

  @override
  String connectionNeedsSignInAs(String provider, String account) {
    return 'Je login bij $provider als $account is verlopen. Log opnieuw in.';
  }

  @override
  String get connectionPaused =>
      'Gepauzeerd: de inlogdienst van deze werkruimte is gewijzigd';

  @override
  String connectionUnreachable(String provider) {
    return '$provider is nu niet bereikbaar. Wordt opnieuw geprobeerd.';
  }

  @override
  String get forgeSignInBannerPausedBody =>
      'Je login blijft bewaard en werkt weer zodra de dienst terug is. Een beheerder van de werkruimte kan de inlogconfiguratie controleren onder Integraties.';

  @override
  String get signInErrorAttemptUnknown =>
      'De server is opnieuw gestart. Begin opnieuw met inloggen.';

  @override
  String signInUnavailableNotConfigured(String provider) {
    return 'Inloggen met $provider is niet ingesteld voor deze werkruimte.';
  }

  @override
  String signInUnavailableMisconfigured(String provider, String error) {
    return 'Inloggen met $provider is verkeerd ingesteld: $error';
  }

  @override
  String signInUnavailableOwnAppMissing(String provider) {
    return 'Deze werkruimte gebruikt eigen apps, maar heeft geen $provider-app.';
  }

  @override
  String signInUnavailableConnectUnprovisioned(String provider) {
    return 'Deze build kan Control Center Connect niet verifiëren, dus inloggen met $provider staat uit.';
  }

  @override
  String get signInUnavailableConnectPinsPending =>
      'De inlogdienst van deze werkruimte heeft zijn identiteit gewijzigd. Een beheerder moet dit bevestigen.';

  @override
  String get signInUnavailableConnectUnreachable =>
      'De inlogdienst van deze werkruimte is nu niet bereikbaar.';

  @override
  String get signInUnavailableConnectUrlInvalid =>
      'Het adres van de inlogdienst van deze werkruimte ontbreekt of is ongeldig.';

  @override
  String get signInUnavailableBlockedByEnvironment =>
      'De beheerder van de server heeft de inlogdienst vastgelegd, dus de keuze van deze werkruimte geldt niet.';

  @override
  String signInUnavailableLaneNotOffered(String provider) {
    return 'De inlogdienst van deze werkruimte biedt $provider niet aan.';
  }

  @override
  String get signInOpenIntegrations => 'Integraties openen';

  @override
  String get signInOpenServerSettings => 'Inloginstellingen openen';

  @override
  String forgeTokenRequiredBody(String provider) {
    return 'Dit draait als jou op $provider, en je hebt geen token toegevoegd. Voeg er een toe en probeer het opnieuw.';
  }

  @override
  String disconnectProviderTitle(String provider) {
    return '$provider loskoppelen?';
  }

  @override
  String disconnectProviderBody(String provider) {
    return 'Je moet $provider opnieuw koppelen om aan de repository\'s te werken.';
  }

  @override
  String disconnectScopeWorkspaceBody(String provider) {
    return 'Hiermee koppel je $provider alleen in deze werkruimte los. Andere werkruimtes houden hun eigen verbinding.';
  }

  @override
  String disconnectScopeGlobalBody(String provider) {
    return 'Hiermee koppel je $provider los in elke werkruimte die deze verbinding deelt.';
  }

  @override
  String disconnectedFromWorkspace(String provider) {
    return '$provider losgekoppeld van deze werkruimte';
  }

  @override
  String disconnectedFromAllWorkspaces(String provider) {
    return '$provider losgekoppeld van alle werkruimtes';
  }

  @override
  String repoAccessInstallTitle(String owner) {
    return 'Installeer de GitHub App op $owner';
  }

  @override
  String repoAccessInstallBody(String repos) {
    return 'Automatisering kan $repos pas bereiken als de App daar is geïnstalleerd.';
  }

  @override
  String repoAccessSelectTitle(String repos) {
    return 'Voeg $repos toe aan de repository\'s van de GitHub App';
  }

  @override
  String get repoAccessSelectBody =>
      'De App is op dit account geïnstalleerd, maar ziet deze repository\'s nog niet.';

  @override
  String get repoAccessChooseRepos => 'Repository\'s kiezen';

  @override
  String get repoAccessSuspendedTitle => 'GitHub App-installatie opgeschort';

  @override
  String repoAccessSuspendedBody(String repos) {
    return 'Automatisering voor $repos is gepauzeerd tot een eigenaar van het account de installatie op GitHub hervat.';
  }

  @override
  String get repoAccessAutomationPausedTitle => 'Automatisering is gepauzeerd';

  @override
  String repoAccessOwnerCannotSeeBody(String repos) {
    return 'De persoon die verantwoordelijk is voor de automatisering van deze werkruimte ziet $repos niet meer, dus daar draait niets namens hem of haar.';
  }

  @override
  String repoAccessOwnerNotSignedInBody(String repos) {
    return 'De persoon die verantwoordelijk is voor de automatisering van deze werkruimte is niet ingelogd bij de forge, dus automatisering voor $repos wacht tot die inlogt.';
  }

  @override
  String repoAccessTransient(String repos) {
    return 'Kon toegang tot $repos niet controleren. Wordt opnieuw geprobeerd.';
  }

  @override
  String repoAccessAskAdmins(String admins) {
    return 'Vraag $admins om dit op te lossen.';
  }

  @override
  String get repoAccessAskAnAdmin =>
      'Vraag een beheerder van de werkruimte om dit op te lossen.';

  @override
  String hiddenReposSignIn(int count, String forge) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Log in bij $forge om pull requests uit nog $count repository\'s te zien',
      one: 'Log in bij $forge om pull requests uit nog 1 repository te zien',
    );
    return '$_temp0';
  }

  @override
  String hiddenReposNoForgeAccess(int count, String forge) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count repository\'s zijn verborgen omdat je $forge-account ze niet kan zien',
      one:
          '1 repository is verborgen omdat je $forge-account die niet kan zien',
    );
    return '$_temp0';
  }

  @override
  String hiddenReposNoGrant(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count repository\'s zijn verborgen omdat je er in deze werkruimte geen toegang toe hebt',
      one:
          '1 repository is verborgen omdat je er in deze werkruimte geen toegang toe hebt',
    );
    return '$_temp0';
  }

  @override
  String hiddenReposChecking(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Je toegang tot nog $count repository\'s wordt gecontroleerd…',
      one: 'Je toegang tot nog 1 repository wordt gecontroleerd…',
    );
    return '$_temp0';
  }

  @override
  String get repoLinkAccessWarningsTitle =>
      'Gekoppeld, maar automatisering kan nog niet overal bij';

  @override
  String get githubInstallOnAnotherOrganization =>
      'Op een andere organisatie installeren';

  @override
  String get forgeTokenEmailLabel => 'E-mailadres van het Atlassian-account';

  @override
  String get forgeTokenEmailInvalid =>
      'Voer het e-mailadres van je Atlassian-account in.';

  @override
  String get forgeTokenApiTokenLabel => 'API-token';

  @override
  String get forgeTokenBitbucketHint =>
      'Bitbucket-API-tokens werken samen met het e-mailadres van het Atlassian-account dat ze heeft gemaakt.';

  @override
  String get automationTokensTitle => 'Automatiseringstokens';

  @override
  String get automationTokensRepoHint =>
      'Achtergrondwerk op GitLab en Bitbucket, zoals pull-request-updates, AI-reviewopmerkingen en merge requests waar niemand om vroeg, gebruikt een toegangstoken van een bot, nooit dat van een persoon. Het eigen token van een repository gaat voor dat van de workspace.';

  @override
  String get automationTokensWorkspaceHint =>
      'Gebruikt voor elke GitLab- of Bitbucket-repository in deze workspace zonder eigen automatiseringstoken. Achtergrondwerk daar verschijnt als de bot van dit token.';

  @override
  String get automationTokenNone =>
      'Geen token. Automatisering is hier gepauzeerd.';

  @override
  String get automationTokenFromWorkspace =>
      'Gebruikt het token van de workspace';

  @override
  String automationTokenActsAs(String name) {
    return 'Handelt als $name';
  }

  @override
  String get automationTokenStored => 'Toegangstoken toegevoegd';

  @override
  String get automationTokenRejected =>
      'Het platform heeft dit token geweigerd. Vervang het.';

  @override
  String automationTokenDialogTitle(String forge) {
    return '$forge-automatiseringstoken';
  }

  @override
  String get automationTokenGitLabHint =>
      'Plak een project- of groepstoegangstoken. Het heeft read_api en read_repository nodig; voeg api en write_repository toe voor opmerkingen, merge requests en pushes. GitLab toont het werk als de bot van het token.';

  @override
  String get automationTokenBitbucketHint =>
      'Plak een repository-, project- of workspacetoegangstoken met leesrecht op de repository, plus schrijfrecht op pull requests voor opmerkingen en pull requests. Je eigen API-token hoort onder Jij → Profiel, niet hier.';

  @override
  String automationTokenUnreadable(String repos) {
    return 'Token opgeslagen, maar het kan $repos niet lezen. Automatisering blijft daar gepauzeerd.';
  }

  @override
  String get automationTokenRemoveTitle => 'Automatiseringstoken verwijderen?';

  @override
  String get automationTokenRemoveBody =>
      'Automatisering die op dit token rust, pauzeert tot er een ander is toegevoegd.';

  @override
  String automationTokenWorkspaceTarget(String forge) {
    return 'Elke $forge-repository zonder eigen token';
  }

  @override
  String repoAccessAutomationTokenMissingBody(String repos) {
    return 'Geen automatiseringstoken kan $repos lezen, dus achtergrondwerk daar is gepauzeerd.';
  }

  @override
  String get settingsCommitsDescription =>
      'Commits van werk dat je zelf start, krijgen jouw naam. Kies wie er verder wordt genoemd en of forges je commits als geverifieerd tonen.';

  @override
  String get settingsCommitAuthorshipSection => 'Auteurschap';

  @override
  String get settingsCommitAuthorshipYoursLabel => 'Werk dat je start';

  @override
  String get settingsCommitAuthorshipYoursBody =>
      'Jij bent de auteur en committer, met het e-mailadres dat je forge heeft geverifieerd bij je inlog. Dit geldt voor chats met agents, pipelines die je start en commits die je in de editor maakt.';

  @override
  String get settingsCommitAuthorshipBotLabel => 'Geautomatiseerde runs';

  @override
  String get settingsCommitAuthorshipBotBody =>
      'Runs die een schema of een webhook start, committen als de bot en worden nooit ondertekend.';

  @override
  String get settingsCommitAuthorshipSignInNote =>
      'Totdat je je in een werkruimte bij een forge aanmeldt, committen je runs daar als de bot.';

  @override
  String get settingsCoauthorCreditTitle =>
      'Control Center als co-auteur vermelden';

  @override
  String get settingsCoauthorCreditDescription =>
      'Je commits noemen Control Center (@usectrl) als co-auteur, en geautomatiseerde runs die je hebt ingeschakeld noemen jou. Als dit uit staat, wordt geen van beide regels toegevoegd.';

  @override
  String get settingsCoauthorCreditWorkspaceOverride =>
      'Deze werkruimte heeft voorrang op je persoonlijke keuze. Je voorkeur blijft opgeslagen, maar geldt hier niet.';

  @override
  String get settingsCoauthorCreditLoading =>
      'Instellingen voor toeschrijving laden…';

  @override
  String get settingsWorkspaceCoauthorCreditTitle => 'Co-auteurvermelding';

  @override
  String get settingsWorkspaceCoauthorCreditDescription =>
      'Of commits co-auteurregels bevatten: Control Center bij de eigen commits van een lid, en de leden die een geautomatiseerde run hebben ingeschakeld bij de commits daarvan. Een keuze hier overschrijft de voorkeur van elk lid.';

  @override
  String get settingsWorkspaceCoauthorCreditInherit =>
      'Gebruik de voorkeur van elk lid';

  @override
  String get settingsWorkspaceCoauthorCreditAlways =>
      'Altijd co-auteurvermelding toevoegen';

  @override
  String get settingsWorkspaceCoauthorCreditNever =>
      'Nooit co-auteurvermelding toevoegen';

  @override
  String get settingsCommitSigningSection => 'Geverifieerde commits';

  @override
  String get settingsCommitSigningStatusOn => 'Ondertekenen';

  @override
  String get settingsCommitSigningStatusOff => 'Niet ondertekenen';

  @override
  String get settingsCommitSigningIntro =>
      'Deze server kan je commits ondertekenen met een eigen sleutel, zodat GitHub en GitLab ze als geverifieerd tonen. Er wordt niets ondertekend totdat je de sleutel aanmaakt.';

  @override
  String get settingsCommitSigningCreate => 'Ondertekeningssleutel aanmaken';

  @override
  String get settingsCommitSigningCreated =>
      'Ondertekeningssleutel aangemaakt. Voeg hem toe aan je forge-account.';

  @override
  String get settingsCommitSigningPublicKeyLabel => 'Publieke sleutel';

  @override
  String get settingsCommitSigningKeyCopied => 'Publieke sleutel gekopieerd';

  @override
  String get settingsCommitSigningFingerprintLabel => 'Vingerafdruk';

  @override
  String get settingsCommitSigningCreatedLabel => 'Aangemaakt';

  @override
  String get settingsCommitSigningAddTitle =>
      'Voeg hem toe aan je forge-account';

  @override
  String get settingsCommitSigningAddDescription =>
      'Een commit wordt alleen als geverifieerd getoond zolang je in de werkruimte ook bij die forge bent ingelogd, zodat de forge je e-mailadres bevestigt.';

  @override
  String get settingsCommitSigningGitHubSteps =>
      'Settings → SSH and GPG keys → New SSH key. Zet Key type op Signing Key.';

  @override
  String get settingsCommitSigningGitLabSteps =>
      'Preferences → SSH Keys. Zet Usage type op Signing.';

  @override
  String get settingsCommitSigningBitbucketSteps =>
      'Commits op Bitbucket worden niet ondertekend. Voeg deze sleutel niet toe aan je Bitbucket-account: een SSH-sleutel daar is ook een inlog.';

  @override
  String get settingsCommitSigningUnsupported => 'Niet ondersteund';

  @override
  String get settingsCommitSigningTrustTitle => 'Waar je op vertrouwt';

  @override
  String get settingsCommitSigningTrustPrivate =>
      'De privésleutel verlaat deze server nooit.';

  @override
  String get settingsCommitSigningTrustControl =>
      'Wie deze server beheert, kan zolang de sleutel op je forge-account staat in jouw naam commits ondertekenen.';

  @override
  String get settingsCommitSigningTrustVerified =>
      'Op GitHub blijven commits die al als geverifieerd zijn getoond, geverifieerd nadat je de sleutel verwijdert.';

  @override
  String get settingsCommitSigningDelete => 'Sleutel verwijderen';

  @override
  String get settingsCommitSigningDeleteTitle =>
      'Je ondertekeningssleutel verwijderen?';

  @override
  String get settingsCommitSigningDeleteBody =>
      'Je commits worden vanaf nu niet meer ondertekend. De sleutel blijft op je forge-accounts staan totdat je hem daar verwijdert.';

  @override
  String get settingsCommitSigningDeleted => 'Ondertekeningssleutel verwijderd';

  @override
  String settingsCommitSigningLoadFailed(String error) {
    return 'Je ondertekeningssleutel kon niet worden geladen: $error';
  }

  @override
  String get accountProfileTitle => 'Profiel';

  @override
  String get accountProfileDescription =>
      'Wie je bent in elke werkruimte, en je eigen accounts voor codehosting, tickets, agenda en chat.';

  @override
  String get accountSectionTitle => 'Account';

  @override
  String get accountSectionDescription =>
      'Je gebruikersnaam en naam gaan met je mee naar elke werkruimte. Een werkruimte kan een andere naam of e-mail tonen: stel dat in via Werkruimte → Profiel en identiteit.';

  @override
  String accountLoadFailed(String error) {
    return 'Je profiel kon niet worden geladen: $error';
  }

  @override
  String get accountDisplayNameHint =>
      'De naam die anderen zien bij je berichten en reviews.';

  @override
  String get accountDisplayNameRequired => 'Voer een weergavenaam in.';

  @override
  String get accountFieldCannotBeCleared =>
      'Dit kan worden gewijzigd, maar niet worden verwijderd.';

  @override
  String get accountAvatarLabel => 'Foto';

  @override
  String get accountAvatarHint =>
      'Een link naar een vierkante afbeelding, beginnend met https://.';

  @override
  String get accountAvatarInvalid =>
      'Gebruik een link die begint met https://.';

  @override
  String get usernameLabel => 'Gebruikersnaam';

  @override
  String get usernameRule =>
      '2 tot 32 kleine letters, cijfers, punten, koppeltekens of underscores. Mensen noemen je hiermee.';

  @override
  String get usernameAvailable => 'Beschikbaar.';

  @override
  String usernameAvailableAs(String username) {
    return 'Beschikbaar. Hij wordt opgeslagen als $username.';
  }

  @override
  String get usernameInvalid =>
      'Gebruik 2 tot 32 kleine letters, cijfers, “.”, “_” of “-”, beginnend en eindigend met een letter of cijfer.';

  @override
  String get usernameReserved => 'Deze gebruikersnaam is gereserveerd.';

  @override
  String get usernameTaken => 'Deze gebruikersnaam is al in gebruik.';

  @override
  String get usernameCheckFailed =>
      'Deze naam kan nu niet worden gecontroleerd. Je kunt toch opslaan; de server beslist.';

  @override
  String get linkedAccountsTitle => 'Gekoppelde accounts';

  @override
  String get linkedAccountsIdentityProvider => 'Identiteitsprovider';

  @override
  String get linkedAccountStatusNeedsSignIn => 'Inloggen nodig';

  @override
  String get linkedAccountStatusPaused => 'Gepauzeerd';

  @override
  String get linkedAccountStatusUnreachable => 'Niet bereikbaar';

  @override
  String get ssoIdentityDescription =>
      'De identiteitsprovider waarmee je account inlogt. Wie deze server beheert, beheert deze ook.';

  @override
  String get settingsAccountsDescription =>
      'De accounts die je voor jezelf koppelt. Control Center handelt via die accounts namens jou, en wijzigingen daarin raken alleen jou.';

  @override
  String get accountReachServer =>
      'Wordt gebruikt in elke werkruimte op deze server.';

  @override
  String accountReachWorkspace(String workspace) {
    return 'Alleen gebruikt in $workspace.';
  }

  @override
  String forgeReachGitHubOwnApp(String workspace) {
    return 'GitHub wordt alleen gebruikt in $workspace, die eigen inlogapps heeft. GitLab en Bitbucket worden gebruikt in elke werkruimte op deze server.';
  }

  @override
  String get yourAccountLabel => 'Jouw account';

  @override
  String yourAccountEntry(String provider, String detail) {
    return '$provider: $detail';
  }

  @override
  String yourAccountLineSemantics(String status) {
    return 'Jouw account: $status. Opent Jij → Profiel.';
  }

  @override
  String get yourForgeAccountNone => 'Geen codehosting-account gekoppeld';

  @override
  String yourAccountNotConnected(String provider) {
    return 'Geen $provider-account gekoppeld';
  }

  @override
  String yourChatAccountNotLinked(String provider) {
    return 'Geen $provider-account gekoppeld';
  }

  @override
  String get demoUnavailableAccount =>
      'In de demo ben je een tijdelijke gast, dus er is geen account om te wijzigen: geen gebruikersnaam, profiel of gekoppelde accounts.';

  @override
  String get onboardingStepYou => 'Jij';

  @override
  String get onboardingYouTitle => 'Kies je gebruikersnaam';

  @override
  String get onboardingYouSubtitle =>
      'Je gebruikersnaam is hoe mensen je noemen en hoe je werk wordt gelabeld. Je kunt hem en je weergavenaam later wijzigen via Instellingen → Jij → Profiel.';

  @override
  String get onboardingWorkspaceSubtitle =>
      'Geef je eerste werkruimte een naam: een project, een team of een initiatief. Je kunt nu een logo toevoegen en later repository\'s koppelen in Instellingen → Werkruimte → Repository\'s.';

  @override
  String get onboardingSandboxSubtitle =>
      'Agents draaien in een sandbox, zodat ze de rest van je computer niet kunnen aanraken. Je kunt dit nu overslaan en later inschakelen in Instellingen → Server → Sandbox.';

  @override
  String get onboardingVoiceSubtitle =>
      'Kies een spraakmodel en installeer het om berichten in het invoerveld te dicteren. Parakeet TDT v3, het aanbevolen model, is snel en meertalig, en het draait op je server. Je kunt dit overslaan en later inschakelen in Instellingen → Server → Spraak- en vergadermodellen.';

  @override
  String signInErrorAccountAlreadyBound(String provider) {
    return 'Dit $provider-account is al gekoppeld aan een andere persoon op deze server. Log in met een ander $provider-account.';
  }

  @override
  String forgeTokenExpiresOn(String date) {
    return 'Token verloopt op $date';
  }

  @override
  String forgeTokenExpiredOn(String date) {
    return 'Token verlopen op $date. Plak een nieuwe om door te kunnen gaan.';
  }

  @override
  String personTokenUnreachable(String forge) {
    return '$forge kon niet worden bereikt om dit token te controleren. Probeer het zo nog eens.';
  }

  @override
  String personTokenRejected(String forge) {
    return '$forge accepteert dit token niet. Controleer of je alles hebt gekopieerd en of het niet is ingetrokken.';
  }

  @override
  String personTokenWrongKind(String forge) {
    return 'Dit is geen persoonlijk token. Plak een persoonlijk toegangstoken uit je eigen $forge-account, geen token van een project, groep, werkruimte of bot.';
  }

  @override
  String personTokenNarrowScope(String scope) {
    return 'Aan dit token ontbreekt de scope $scope, die nodig is voor reviews en opmerkingen. Maak er een aan die die heeft.';
  }

  @override
  String get personTokenExpired =>
      'Dit token is verlopen. Maak een nieuw aan en plak het hier.';

  @override
  String get settingsCommitSigningTrustAgents =>
      'Agents die je start, kunnen commits ondertekend als jou maken, in elke repository waarin ze werken. Als je de sleutel hier verwijdert, stopt dat meteen: runs die al bezig zijn, ondertekenen niets meer.';

  @override
  String connectRotateKeyFailed(String error) {
    return 'De sleutel is niet vernieuwd en er is niets veranderd: $error Probeer het opnieuw.';
  }

  @override
  String get noWorkspaceInviteTitle => 'Je zit nog niet in een werkruimte';

  @override
  String get noWorkspaceInviteBody =>
      'Een werkruimte-admin moet je uitnodigen, of de serverbeheerder kan een werkruimte voor je aanmaken. Hij opent hier zodra je bent toegevoegd.';

  @override
  String noWorkspaceSignedInAs(String name) {
    return 'Ingelogd als $name';
  }

  @override
  String get noWorkspaceCheckAgain => 'Opnieuw controleren';

  @override
  String get noWorkspaceSignOut => 'Uitloggen';

  @override
  String get workspaceCreateOwnerOnly =>
      'Alleen de serverbeheerder kan werkruimtes aanmaken. Vraag hem er een aan te maken, of vraag een werkruimte-admin je uit te nodigen.';

  @override
  String repoLinkNoWorkspaceToAddTo(String repo) {
    return '$repo staat in geen van je werkruimtes, en je zit in geen werkruimte waaraan je het kunt toevoegen. Vraag een werkruimte-admin je uit te nodigen.';
  }

  @override
  String get serverOwnerOnly => 'Alleen de serverbeheerder kan dit doen';

  @override
  String get ideCodeServerOwnerOnlyHint =>
      'De volledige editor draait op de machine van de server, dus alleen de serverbeheerder kan hem openen. Je kunt bestanden wel nog openen en bewerken vanuit de Explorer.';

  @override
  String get terminalSandboxedBadge => 'Sandbox';

  @override
  String get terminalSandboxedHint =>
      'Draait in een sandbox binnen de mappen van deze werkruimte, dus sommige hosttools en paden zijn hier niet beschikbaar.';

  @override
  String get terminalHostShellOwnerOnly =>
      'De hostshell draait op de server zonder sandbox, dus alleen de serverbeheerder kan er een openen. Een gewone terminal draait in de sandbox.';

  @override
  String get terminalOutsideWorkspace =>
      'Een terminal kan alleen worden geopend binnen de eigen mappen van deze werkruimte.';

  @override
  String get environmentHostOwnerOnly =>
      'Alleen de serverbeheerder kan een omgeving opslaan of goedkeuren die op de serverhost draait. Een werkruimte-admin kan er een gebruiken die in een rig draait.';

  @override
  String get settingsCommitsNoHooks =>
      'Commits die je in de eigen editor van de app maakt, draaien geen Git-hooks uit de repository, zoals bij git commit --no-verify: de server draait Git op de eigen host, in een map die agents en pull requests kunnen wijzigen.';

  @override
  String get mcpTokenDescription =>
      'MCP-clients sturen dit token bij elk verzoek mee als Authorization: Bearer-header. De server maakt het bij de eerste start aan; je kunt het vernieuwen, maar niet verwijderen.';

  @override
  String get mcpShowToken => 'Token tonen';

  @override
  String get mcpHideToken => 'Token verbergen';

  @override
  String get mcpRotateToken => 'Token vernieuwen';

  @override
  String get mcpRotateTokenTitle => 'MCP-token vernieuwen?';

  @override
  String get mcpRotateTokenBody =>
      'De server schakelt meteen over op een nieuw token. Elke MCP-client die nog het huidige gebruikt, wordt geweigerd totdat je hem het nieuwe geeft.';

  @override
  String get mcpTokenRotated =>
      'Token vernieuwd. Geef je MCP-clients het nieuwe.';

  @override
  String get mcpOwnerOnlyTitle => 'Het MCP-eindpunt is voor de serverbeheerder';

  @override
  String get mcpOwnerOnlyBody =>
      'Het token opent elke tool op deze server, dus alleen de serverbeheerder kan het zien, vernieuwen, of het eindpunt starten en stoppen.';

  @override
  String get activityRotatedMcpToken => 'MCP-token vernieuwd';

  @override
  String get connectRotateKeyRetireFailedTitle =>
      'Connect kon de oude sleutel niet uitschakelen';

  @override
  String get connectRotateKeyForceBody =>
      'Er is niets veranderd. Als je toch vernieuwt, krijgt deze server zijn nieuwe sleutel, maar de oude identiteit blijft bij die Connect bruikbaar tot de inloggen verlopen.';

  @override
  String get connectRotateKeyAnyway => 'Toch vernieuwen';

  @override
  String get settingsAuditLog => 'Auditlogboek';

  @override
  String get settingsAuditLogDescription =>
      'Wie wat heeft gewijzigd, waar en hoe het afliep, op de server en in elke workspace die je beheert. Serverbewerkingen leggen argumentnamen vast, nooit hun waarden.';

  @override
  String get auditLogNoAccessTitle => 'Alleen voor beheerders';

  @override
  String get auditLogNoAccess =>
      'Het auditlogboek dekt de server en de workspaces die je beheert. Je beheert geen workspace, dus er is niets om te tonen.';

  @override
  String get auditLogSourceServer => 'Server';

  @override
  String get auditLogSourceWorkspace => 'Workspace';

  @override
  String get auditLogAddFilter => 'Filter';

  @override
  String get auditLogFilterOptionsHint => 'Filteren…';

  @override
  String get auditLogFilterActor => 'Persoon';

  @override
  String get auditLogFilterSource => 'Workspace';

  @override
  String get auditLogFilterOutcome => 'Resultaat';

  @override
  String get auditLogFilterTime => 'Tijd';

  @override
  String auditLogFilterChip(String category, String values) {
    return '$category: $values';
  }

  @override
  String auditLogFilterChipMore(String values, int count) {
    return '$values +$count';
  }

  @override
  String get auditLogOutcomeOk => 'Geslaagd';

  @override
  String get auditLogOutcomeDenied => 'Geweigerd';

  @override
  String get auditLogOutcomeFailed => 'Mislukt';

  @override
  String get auditLogTimeAtOrAfter => 'Op of na';

  @override
  String get auditLogTimeAfter => 'Na';

  @override
  String get auditLogTimeBefore => 'Voor';

  @override
  String get auditLogTimeAtOrBefore => 'Op of voor';

  @override
  String auditLogTimeChip(String operator, String time) {
    return 'Tijd $operator $time';
  }

  @override
  String get auditLogTimePresetHour => '1 uur geleden';

  @override
  String get auditLogTimePresetDay => '24 uur geleden';

  @override
  String get auditLogTimePresetWeek => '7 dagen geleden';

  @override
  String get auditLogTimePresetMonth => '30 dagen geleden';

  @override
  String get auditLogTimeExact => 'Exacte tijd';

  @override
  String get auditLogTimeInvalid => 'Gebruik YYYY-MM-DD, eventueel met HH:MM';

  @override
  String get auditLogTimeAdd => 'Toevoegen';

  @override
  String repoAccessReplacedTitle(String repo) {
    return '$repo verwijst nu naar een andere repository';
  }

  @override
  String repoAccessReplacedBody(String forge) {
    return 'Dit pad verwijst nu naar een andere repository op $forge. Koppel het opnieuw om het te blijven gebruiken.';
  }

  @override
  String get repoRelink => 'Opnieuw koppelen';

  @override
  String repoRelinked(String repo) {
    return '$repo opnieuw gekoppeld.';
  }

  @override
  String get repoCodeRepoReplaced =>
      'Dit pad verwijst nu naar een andere repository. Een werkruimte-admin moet hem opnieuw koppelen voordat hij gebruikt kan worden.';

  @override
  String repoCodeForgeCannotRead(String forge) {
    return 'Je $forge-account kan deze repository niet lezen.';
  }

  @override
  String repoCodeForgeUnconfirmed(String forge) {
    return 'Je $forge-toegang kon niet worden bevestigd. Probeer het opnieuw.';
  }

  @override
  String get repoCodeForgeCannotReadUnnamed =>
      'Je forge-account kan deze repository niet lezen.';

  @override
  String get repoCodeForgeUnconfirmedUnnamed =>
      'Je forge-toegang kon niet worden bevestigd. Probeer het opnieuw.';

  @override
  String get repoPathHostPath =>
      'Alleen de serverbeheerder kan een map koppelen die buiten de opslag van deze werkruimte ligt.';

  @override
  String get repoPathMissing => 'Op dat pad op de server staat niets.';

  @override
  String get repoPathDataDir =>
      'Een repository kan niet naar de datamap van de server verwijzen.';

  @override
  String get repoPathWorkspaceRoot =>
      'Een repository kan niet de eigen map van de werkruimte zijn.';

  @override
  String get repoPathOriginMismatch =>
      'De origin van die map is een andere repository.';

  @override
  String repoGrantNeedsSignIn(String forge) {
    return 'Opgeslagen. Die persoon moet inloggen bij $forge voordat hij deze repository kan openen.';
  }

  @override
  String repoGrantCannotRead(String forge) {
    return 'Opgeslagen. Het $forge-account van die persoon kan deze repository nog niet lezen, dus blijft hij verborgen voor haar.';
  }

  @override
  String repoGrantUnconfirmed(String forge) {
    return 'Opgeslagen. Hun $forge-toegang kon nu niet worden bevestigd.';
  }

  @override
  String repoLinkAskOwnerToAdd(String repo) {
    return '$repo is in geen van je werkruimtes gekoppeld. Vraag de serverbeheerder hem toe te voegen.';
  }

  @override
  String get reposEmptyAskOwner =>
      'De serverbeheerder voegt repository\'s toe vanuit de mappen van de server.';

  @override
  String get accountEmailUnconfirmedHint =>
      'Alleen jij hebt dit adres ingevoerd. Single sign-on past het niet toe totdat de serverbeheerder het bevestigt.';

  @override
  String get settingsServerPeople => 'Mensen';

  @override
  String get settingsServerPeopleDescription =>
      'Iedereen met een account op deze server, en of hun e-mailadres is bevestigd.';

  @override
  String get serverPeopleLabel => 'Accounts';

  @override
  String get serverPeopleOwnerOnly =>
      'Alleen de serverbeheerder kan alle accounts zien en e-mailadressen bevestigen.';

  @override
  String get serverPeopleEmailNotConfirmed => 'E-mail niet bevestigd';

  @override
  String get serverPeopleConfirmEmail => 'E-mail bevestigen';

  @override
  String serverPeopleConfirmEmailBody(String email, String name) {
    return 'Bevestigen dat $email bij $name hoort? Single sign-on koppelt dit adres aan hun account.';
  }

  @override
  String serverPeopleEmailConfirmed(String email) {
    return '$email bevestigd.';
  }

  @override
  String get runSandboxUnavailableTitle =>
      'Agents hebben een sandbox nodig op deze server';

  @override
  String get runSandboxUnavailable =>
      'Deze server heeft geen sandbox, dus alleen de serverbeheerder kan hier agents uitvoeren. De beheerder kan de sandbox installeren of sandboxing voor iedereen uitzetten.';

  @override
  String get repoPathIssueHostPath =>
      'Deze map ligt buiten de opslag van de werkruimte. Bevestig dat deze server hem mag gebruiken.';

  @override
  String get repoPathIssueHostPathAskOwner =>
      'Deze map ligt buiten de opslag van de werkruimte. Alleen de serverbeheerder kan dit bevestigen.';

  @override
  String get repoPathIssueMissing =>
      'Op dit pad op de server staat niets meer. Verwijder deze repository en voeg hem opnieuw toe vanuit de huidige map.';

  @override
  String get repoPathIssueUnusable =>
      'Deze map kan niet als repository worden gebruikt. Verwijder hem en voeg de repository toe vanuit een andere map.';

  @override
  String get repoPathConfirm => 'Bevestigen';

  @override
  String get repoPathConfirmAll => 'Alles bevestigen';

  @override
  String repoPathConfirmAllTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mappen liggen buiten de opslag van de werkruimte',
      one: '1 map ligt buiten de opslag van de werkruimte',
    );
    return '$_temp0';
  }

  @override
  String get repoPathConfirmAllBody =>
      'Bevestig dat deze server ze mag gebruiken. Elke repository wordt opnieuw gecontroleerd met jouw toegang.';

  @override
  String repoCodeNeedsSignIn(String provider) {
    return 'Log in bij $provider om de code van deze repository te zien.';
  }

  @override
  String get repoCodeSignIn => 'Inloggen';

  @override
  String get ideContentSearchFailed => 'Zoeken in bestanden is mislukt';

  @override
  String get ideWorktreeFileUnavailable =>
      'Dit bestand is niet beschikbaar in deze worktree.';

  @override
  String get ideChangesLoadFailed =>
      'De wijzigingen konden niet worden geladen';

  @override
  String repoCodeRepoReplacedOn(String forge) {
    return 'Dit pad verwijst nu naar een andere repository op $forge. Een werkruimte-admin moet hem opnieuw koppelen voordat hij gebruikt kan worden.';
  }

  @override
  String get backupRestoreServerOwnerOnly =>
      'Alleen de serverbeheerder kan back-ups herstellen. Je kunt ze nog wel downloaden.';

  @override
  String get terminalReadOnlyBadge => 'Alleen lezen';

  @override
  String get terminalReadOnlyHint =>
      'Je kunt deze terminal bekijken. Typen erin, het formaat wijzigen of stoppen vereist schrijftoegang tot elke repository in dit gesprek.';

  @override
  String get environmentOperateNeedsWrite =>
      'Je kunt deze omgeving bekijken. Starten, stoppen of opnieuw starten vereist schrijftoegang tot elke repository in dit gesprek.';

  @override
  String get environmentHostApprovalOwner =>
      'Draait op deze server. Keur hem goed om het starten toe te staan.';

  @override
  String get environmentHostApprovalMember =>
      'Draait op deze server. De serverbeheerder moet hem goedkeuren voordat hij kan starten.';

  @override
  String get environmentHostApprove => 'Goedkeuren';

  @override
  String get environmentHostApproveNeedsAdmin =>
      'Keur hem goed als werkruimte-admin: alleen de kopie van een admin toont geheime waarden, en bij goedkeuren worden die teruggeschreven.';

  @override
  String get environmentHostUnapproved =>
      'De serverbeheerder heeft deze omgeving nog niet goedgekeurd, dus hij kan niet op deze server draaien.';

  @override
  String get environmentHostUnapprovedOwner =>
      'Je hebt deze omgeving nog niet goedgekeurd. Hij draait op deze server en start zodra je de definitie goedkeurt.';

  @override
  String get environmentHostApprovalReview => 'Bekijken en goedkeuren';

  @override
  String spaceAccessNeedsSignIn(String provider) {
    return 'Log in bij $provider om deze ruimte te openen.';
  }

  @override
  String spaceAccessForgeCannotRead(String forge) {
    return 'Je $forge-account kan een repository die deze ruimte gebruikt niet lezen.';
  }

  @override
  String get spaceAccessForgeCannotReadUnnamed =>
      'Je forge-account kan een repository die deze ruimte gebruikt niet lezen.';

  @override
  String get spaceAccessNoGrant =>
      'Je hebt geen leestoegang tot een repository die deze ruimte gebruikt. Een werkruimte-admin kan die toekennen.';

  @override
  String get spaceAccessFailed => 'Deze ruimte kon niet worden geopend.';

  @override
  String get contextExplorerRefused =>
      'De contextuitsplitsing is niet beschikbaar in deze sessie.';

  @override
  String get repoLinkForgeRemoteRequired =>
      'Een gekoppelde repository heeft zowel een eigenaar als een repositorynaam nodig.';

  @override
  String get repoCodeNoReadGrant =>
      'Je hebt geen leestoegang tot deze repository. Een werkruimtebeheerder kan die toekennen.';

  @override
  String get repoCodeNoWriteGrant =>
      'Je kunt deze repository lezen maar niet wijzigen. Een werkruimtebeheerder kan schrijftoegang toekennen.';

  @override
  String get repoCodeNoReviewGrant =>
      'Je kunt deze repository lezen maar niet beoordelen. Een werkruimtebeheerder kan beoordelingstoegang toekennen.';

  @override
  String get rigWatchOnlyBadge => 'Alleen kijken';

  @override
  String get rigWatchOnlyHint =>
      'Je kunt deze machine bekijken. Hem bedienen, zijn poorten doorsturen, erin plakken of er bestanden op neerzetten vereist schrijftoegang tot elke repository in deze space.';

  @override
  String get rigStartNeedsWrite =>
      'Hier een machine starten vereist schrijftoegang tot elke repository in deze space. Een werkruimtebeheerder kan die toekennen.';

  @override
  String get rigViewRefused =>
      'Je kunt deze machine niet bekijken. Hij hoort bij een space waarvoor je geen leestoegang hebt.';

  @override
  String get rigPortsWatchOnly =>
      'Deze poorten wijzigen vereist schrijftoegang tot elke repository in deze space.';

  @override
  String get rigHolderOnly =>
      'Alleen de persoon voor wie deze machine is geopend, kan hem bedienen. Hij gebruikt diens eigen inloggegevens.';

  @override
  String get rigHolderOnlyHint =>
      'Je kunt deze machine bekijken. Hij gebruikt de inloggegevens van de persoon voor wie hij is geopend, dus alleen die persoon kan hem bedienen, zijn poorten doorsturen, erin plakken of er bestanden op neerzetten.';

  @override
  String get refusalStorageBusy =>
      'De database van de server is nu bezet. Probeer het zo meteen opnieuw.';

  @override
  String get refusalStorageFull =>
      'De schijf van de server is vol, dus er kan niets worden opgeslagen. De serverbeheerder moet ruimte vrijmaken.';

  @override
  String get refusalStorageDamaged =>
      'De gegevens van deze werkruimte zijn beschadigd. De serverbeheerder moet ze terugzetten vanuit een back-up.';

  @override
  String get refusalStorageReadOnly =>
      'Deze werkruimte is alleen lezen totdat de serverbeheerder hem terugzet vanuit een back-up, dus wijzigingen kunnen niet worden opgeslagen.';

  @override
  String get refusalStorageNewerSchema =>
      'Deze gegevens zijn geschreven door een nieuwere versie van de server. Werk de server bij en probeer het dan opnieuw.';

  @override
  String get refusalStorageForeignFile =>
      'De server heeft een databasebestand gevonden dat hij niet zelf heeft geschreven. De serverbeheerder moet de datamap van de server controleren.';

  @override
  String get refusalWorkspaceDeleted => 'Deze werkruimte is verwijderd.';

  @override
  String get refusalIdempotencyInProgress =>
      'Dit verzoek wordt nog verwerkt. Wacht tot het klaar is en controleer dan het resultaat.';

  @override
  String get refusalImportMissingSource =>
      'Er staat geen bestand op dat pad op de server. Er is niets vervangen.';

  @override
  String get refusalImportDamaged =>
      'Dat bestand is beschadigd en kan niet worden teruggezet. Er is niets vervangen.';

  @override
  String get refusalImportChecksumMismatch =>
      'Dat bestand komt niet overeen met de checksum die in de back-up is vastgelegd, dus het is mogelijk gewijzigd of beschadigd. Er is niets vervangen.';

  @override
  String get refusalImportNewerSchema =>
      'Dat bestand is geschreven door een nieuwere versie van de server. Werk de server bij om het terug te zetten. Er is niets vervangen.';

  @override
  String get refusalImportForeignFile =>
      'Dat bestand is geen werkruimtedatabase. Er is niets vervangen.';

  @override
  String get refusalImportSchemaMismatch =>
      'Dat bestand kon niet naar het formaat van deze server worden omgezet. Er is niets vervangen.';

  @override
  String get refusalImportRouteConflict =>
      'Dat bestand bevat koppelingen die bij een andere werkruimte op deze server horen; terugzetten zou ze overnemen. Er is niets vervangen.';

  @override
  String get workspaceReadOnlyBannerTitle => 'Deze werkruimte is alleen lezen';

  @override
  String get workspaceReadOnlyBannerBody =>
      'Zijn gegevens zijn niet door een integriteitscontrole gekomen, dus wijzigingen kunnen niet worden opgeslagen. Alles blijft leesbaar. De serverbeheerder kan hem terugzetten vanuit een back-up.';

  @override
  String get workspaceReadOnlyBannerOwnerBody =>
      'Zijn gegevens zijn niet door een integriteitscontrole gekomen, dus wijzigingen kunnen niet worden opgeslagen. Alles blijft leesbaar. Zet hem terug vanuit een back-up om hem weer schrijfbaar te maken.';

  @override
  String get workspaceReadOnlyBannerAction => 'Back-ups openen';

  @override
  String get serverNoticesLabel => 'Vraagt om jouw aandacht';

  @override
  String get serverNoticeReadOnlyStatus => 'Alleen lezen';

  @override
  String serverNoticeSince(String time) {
    return 'Sinds $time';
  }

  @override
  String get serverNoticeReadOnlyBody =>
      'De database heeft de integriteitscontrole niet doorstaan, dus de werkruimte kan alleen worden gelezen en weigert elke wijziging. Zet de werkruimte terug vanuit een back-up in de lijsten hieronder; de laatste goede kopie blijft bewaard tot je dat doet.';

  @override
  String get serverNoticeDetails => 'Details';

  @override
  String get backupSnapshotUnverified => 'Niet te verifiëren';

  @override
  String get backupSnapshotUnverifiedNote =>
      'Deze momentopname kan niet worden gecontroleerd. Hij is nooit afgerond of is gemaakt voordat momentopnames checksums bijhielden, dus hij kan niet de hele installatie terugzetten. De werkruimtebestanden erin kunnen wel één voor één worden teruggezet.';

  @override
  String get backupSnapshotLastGoodCopy => 'Laatste goede kopie';

  @override
  String get backupSnapshotLastGoodCopyNote =>
      'Bewaard omdat hij de laatste goede kopie van een beschadigde werkruimte bevat. Opschonen laat hem met rust tot die werkruimte is teruggezet.';

  @override
  String get backupDeleteLastGoodCopyDescription =>
      'Dit is de laatste goede kopie van een beschadigde werkruimte. Als je hem verwijdert, is er niets meer waaruit die werkruimte kan worden teruggezet.';

  @override
  String backupRestoreHeldBack(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count machtigingen zijn ter beoordeling tegengehouden. Ze staan bovenaan deze pagina.',
      one:
          '1 machtiging is ter beoordeling tegengehouden. Ze staat bovenaan deze pagina.',
    );
    return '$_temp0';
  }

  @override
  String get importHoldsLabel => 'Tegengehouden bij teruggezette kopieën';

  @override
  String get importHoldsExplainer =>
      'Een teruggezette kopie kan op deze server op eigen kracht niets toekennen. Deze machtigingen zaten erin: accepteer er één om hem opnieuw toe te kennen, of wijs hem af om hem te laten vervallen.';

  @override
  String importHoldPolicyAllow(String action) {
    return 'Agents mogen dit zonder goedkeuring: $action';
  }

  @override
  String importHoldPolicyPrompt(String action) {
    return 'Agents mogen dit zodra een persoon het goedkeurt: $action';
  }

  @override
  String importHoldCommand(String command) {
    return 'Opdrachten uitvoeren die beginnen met $command';
  }

  @override
  String get importHoldScopeWorkspace => 'Overal in deze werkruimte';

  @override
  String importHoldScopeSpace(String space) {
    return 'In ruimte $space';
  }

  @override
  String importHoldScopeAgent(String agent) {
    return 'Voor agent $agent';
  }

  @override
  String importHoldSandboxExec(String path) {
    return 'Sandboxes mogen $path uitvoeren';
  }

  @override
  String importHoldRepoWrite(String person, String repo) {
    return '$person mag $repo wijzigen';
  }

  @override
  String importHoldRepoReview(String person, String repo) {
    return '$person mag pull requests in $repo beoordelen';
  }

  @override
  String importHoldRepoOther(String person, String repo, String level) {
    return '$person krijgt $level-toegang tot $repo';
  }

  @override
  String importHoldMemberRole(String person, String role) {
    return '$person krijgt de rol $role';
  }

  @override
  String importHoldInvite(String role) {
    return 'Een openstaande uitnodiging om lid te worden met de rol $role';
  }

  @override
  String importHoldInviteWithRepos(int count, String role) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Een openstaande uitnodiging om lid te worden met de rol $role en beoordelings- of schrijftoegang tot $count repositories',
      one:
          'Een openstaande uitnodiging om lid te worden met de rol $role en beoordelings- of schrijftoegang tot 1 repository',
    );
    return '$_temp0';
  }

  @override
  String get importHoldUnknown =>
      'Een machtiging die deze versie van de app niet kan beschrijven';

  @override
  String importHoldRestoredAt(String time) {
    return 'Teruggezet $time';
  }

  @override
  String get importHoldAccept => 'Accepteren';

  @override
  String get importHoldDismiss => 'Afwijzen';

  @override
  String get importHoldAcceptTitle => 'Deze machtiging verlenen?';

  @override
  String importHoldAcceptBody(String permission) {
    return '$permission\n\nAccepteren verleent dit direct op de server.';
  }

  @override
  String get importHoldAccepted => 'Machtiging verleend.';

  @override
  String get importHoldNotApplied =>
      'Er is niets verleend: wie of wat het was bedoeld voor, staat niet meer in deze werkruimte.';

  @override
  String get mcpWorkspaceServers => 'MCP-servers van de workspace';

  @override
  String get mcpWorkspaceServersDescription =>
      'Elke agentrun in deze workspace krijgt de tools van deze servers, in Claude Code en in de ingebouwde harness. Control Center verbindt met elke server en geeft de tools door.';

  @override
  String get mcpWorkspaceServersAdminsOnly =>
      'Alleen workspacebeheerders kunnen de MCP-servers van deze workspace zien en wijzigen.';

  @override
  String get mcpWorkspaceServersUnavailable =>
      'MCP-servers van de workspace zijn niet beschikbaar op de verbonden server.';

  @override
  String get mcpWorkspaceServersEmpty =>
      'Nog geen MCP-servers voor de workspace';

  @override
  String get mcpWorkspaceServersEmptyDescription =>
      'Voeg een server toe zodat elke agentrun in deze workspace zijn tools krijgt.';

  @override
  String get mcpAddServer => 'Server toevoegen';

  @override
  String get mcpStatusAwaitingApproval => 'Wacht op goedkeuring';

  @override
  String get mcpPublicAddressesOnly => 'Alleen publieke adressen';

  @override
  String get mcpApproveServer => 'Goedkeuren';

  @override
  String get mcpApprovalStdioOwner =>
      'Deze server voert een opdracht uit op de serverhost, als gebruiker van de server. Hij start pas als je hem goedkeurt.';

  @override
  String get mcpApprovalStdioMember =>
      'Deze server voert een opdracht uit op de serverhost, dus hij start pas als de serverbeheerder hem goedkeurt.';

  @override
  String get mcpApprovalRemoteOwner =>
      'Deze server kan alleen publieke adressen bereiken. Keur hem goed om hem ook het privénetwerk van de host te laten bereiken, zoals localhost en het lokale netwerk.';

  @override
  String get mcpApprovalRemoteMember =>
      'Deze server kan alleen publieke adressen bereiken totdat de serverbeheerder hem goedkeurt.';

  @override
  String get mcpServersSettingsSubtitle =>
      'De ingebouwde MCP-server en de MCP-servers waarvan de tools agentruns in deze workspace krijgen.';

  @override
  String get mcpPersonalServers => 'Jouw MCP-servers';

  @override
  String get mcpPersonalServersDescription =>
      'Alleen jij ziet deze servers, en alleen de agentruns die je in deze workspace start krijgen hun tools.';

  @override
  String get mcpPersonalServersUnavailable =>
      'Jouw eigen MCP-servers zijn niet beschikbaar op de verbonden server.';

  @override
  String get mcpPersonalServersEmpty => 'Nog geen eigen MCP-servers';

  @override
  String get mcpPersonalServersEmptyDescription =>
      'Voeg een server toe zodat de runs die je in deze workspace start zijn tools krijgen.';

  @override
  String get mcpServerEditorPersonalOwner =>
      'Alleen de runs die je in deze workspace start gebruiken hem. Als serverbeheerder keur je hem goed door hem op te slaan.';

  @override
  String get mcpServerEditorPersonalMember =>
      'Alleen de runs die je in deze workspace start gebruiken hem. Hij bereikt alleen publieke adressen.';

  @override
  String get mcpServerSignInNeeded =>
      'Log in om de tools van deze server te gebruiken.';

  @override
  String get mcpServerSignIn => 'Inloggen';

  @override
  String mcpServerSignInTitle(String name) {
    return 'Inloggen bij $name';
  }

  @override
  String mcpServerSignInWrongCode(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Nog $count pogingen.',
      one: 'Nog 1 poging.',
    );
    return 'Dat is niet de code die je browser toonde. $_temp0';
  }

  @override
  String get mcpServerSignInEnded =>
      'Het duurde te lang, het is geweigerd, of er zijn te veel verkeerde codes ingevoerd. Begin opnieuw om een nieuwe inlogpagina te krijgen.';

  @override
  String get mcpServerSignInStartAgain => 'Opnieuw beginnen';

  @override
  String mcpServerSignedIn(String name) {
    return 'Ingelogd bij $name.';
  }

  @override
  String get mcpRemoveServer => 'Server verwijderen';

  @override
  String mcpRemoveServerTitle(String name) {
    return '$name verwijderen?';
  }

  @override
  String get mcpRemoveServerBody =>
      'Agentruns verliezen de tools van deze server, en de opgeslagen geheime waarden worden verwijderd.';

  @override
  String mcpServerEnabledToggle(String name) {
    return '$name aan- of uitzetten';
  }

  @override
  String get mcpServerEditorAddTitle => 'MCP-server toevoegen';

  @override
  String mcpServerEditorEditTitle(String name) {
    return '$name bewerken';
  }

  @override
  String get mcpServerNameHelper =>
      'Letters, cijfers, koppeltekens en underscores. Agents zien de tools onder deze naam.';

  @override
  String get mcpServerNameInvalid =>
      'Gebruik maximaal 24 letters, cijfers, koppeltekens of underscores, beginnend met een letter of cijfer.';

  @override
  String get mcpServerNameTaken =>
      'Er is hier al een andere server met deze naam.';

  @override
  String get mcpServerTransportLabel => 'Transporttype';

  @override
  String get mcpServerTransportStdio => 'Opdracht';

  @override
  String get mcpServerTransportHttp => 'HTTP';

  @override
  String get mcpServerTransportSse => 'SSE';

  @override
  String get mcpServerCommandLabel => 'Opdracht';

  @override
  String get mcpServerCommandRequired => 'Voer de op te starten opdracht in.';

  @override
  String get mcpServerArgsLabel => 'Argumenten';

  @override
  String get mcpServerArgsHelper => 'Eén argument per regel.';

  @override
  String get mcpServerUrlLabel => 'URL';

  @override
  String get mcpServerUrlInvalid =>
      'Voer een http- of https-URL in zonder gebruikersnaam, wachtwoord of #fragment.';

  @override
  String get mcpServerEnvLabel => 'Omgevingsvariabelen';

  @override
  String get mcpServerHeadersLabel => 'Headers';

  @override
  String get mcpServerOauthClientTitle => 'OAuth-client';

  @override
  String get mcpServerOauthClientDescription =>
      'Alleen voor een server die alleen clients aanmeldt die er vooraf bij zijn geregistreerd. Laat leeg en Control Center registreert zichzelf.';

  @override
  String get mcpServerOauthClientSecretStored =>
      'Er is een geheim opgeslagen. Voer een nieuw geheim in om het te vervangen.';

  @override
  String get mcpServerOauthClientInvalid =>
      'Voer een client-id zonder spaties in. Een client-secret vereist een client-id.';

  @override
  String get mcpServerRegistrationRefused =>
      'Deze server meldt alleen clients aan die er vooraf bij zijn geregistreerd. Bewerk de server en voer een OAuth-client-id in.';

  @override
  String get mcpServerSecretsDescription =>
      'Waarden worden als geheim opgeslagen en nooit opnieuw getoond.';

  @override
  String get mcpServerHeadersExample =>
      'Bijvoorbeeld een Authorization-header met een bearertoken.';

  @override
  String get mcpServerEnvAdd => 'Variabele toevoegen';

  @override
  String get mcpServerHeaderAdd => 'Header toevoegen';

  @override
  String get mcpServerSecretValueHint => 'Waarde';

  @override
  String get mcpServerSecretNewValueHint => 'Nieuwe waarde';

  @override
  String get mcpServerSecretReplace => 'Waarde vervangen';

  @override
  String get mcpServerSecretUndo => 'Ongedaan maken';

  @override
  String get mcpServerSecretRemovedOnSave => 'Verwijderd bij opslaan';

  @override
  String mcpServerEnvNameInvalid(String name) {
    return '$name is geen geldige variabelenaam. Gebruik letters, cijfers en underscores, en begin niet met een cijfer.';
  }

  @override
  String mcpServerHeaderNameInvalid(String name) {
    return '$name kan niet worden ingesteld. Gebruik een geldige headernaam die de verbinding niet zelf beheert.';
  }

  @override
  String get mcpServerTransportDropsValues =>
      'Het wijzigen van het transport verwijdert de opgeslagen waarden.';

  @override
  String get mcpServerEnabledDescription =>
      'Als dit uit staat, wordt de server niet gestart en zien agents zijn tools niet.';

  @override
  String get mcpServerEditorStdioMember =>
      'Hij draait op de serverhost, dus hij start pas als de serverbeheerder hem goedkeurt. Een wijziging in de manier van starten vraagt opnieuw om goedkeuring.';

  @override
  String get mcpServerEditorRemoteMember =>
      'Hij bereikt alleen publieke adressen totdat de serverbeheerder hem goedkeurt. Een wijziging in de manier van verbinden vraagt opnieuw om goedkeuring.';

  @override
  String get mcpServerEditorStdioOwner =>
      'Hij draait op de serverhost als gebruiker van de server. Opslaan keurt hem goed.';

  @override
  String get mcpServerEditorRemoteOwner =>
      'Opslaan keurt hem goed om ook het privénetwerk van de host te bereiken.';

  @override
  String get mcpServerRefusedInvalid =>
      'Control Center kon deze server niet opslaan. Controleer de instellingen en probeer het opnieuw.';

  @override
  String get mcpServerNotFound =>
      'Deze server bestaat niet meer. Mogelijk is hij verwijderd.';

  @override
  String get scriptToolCalls => 'Toolaanroepen';

  @override
  String scriptCallCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count aanroepen',
      one: '1 aanroep',
    );
    return '$_temp0';
  }

  @override
  String scriptCallsRunning(int count) {
    return '$count actief';
  }

  @override
  String scriptCallsOk(int count) {
    return '$count geslaagd';
  }

  @override
  String scriptCallsFailed(int count) {
    return '$count mislukt';
  }

  @override
  String scriptCallsDenied(int count) {
    return '$count geweigerd';
  }

  @override
  String scriptCallsCancelled(int count) {
    return '$count geannuleerd';
  }

  @override
  String scriptCallsQueued(int count) {
    return '$count in wachtrij';
  }

  @override
  String scriptCallsSkipped(int count) {
    return '$count overgeslagen';
  }

  @override
  String get scriptStepQueued => 'In wachtrij';

  @override
  String get scriptStepSkipped => 'Overgeslagen';

  @override
  String get scriptGroupLoop => 'Lus';

  @override
  String get scriptGroupEach => 'Voor elk';

  @override
  String get scriptGroupParallel => 'Parallel';

  @override
  String get scriptGroupFunction => 'Functie';

  @override
  String scriptCallsHidden(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Nog $count aanroepen tonen',
      one: 'Nog 1 aanroep tonen',
    );
    return '$_temp0';
  }

  @override
  String get scriptCallsUnplaced => 'Aanroepen niet in het script geplaatst';

  @override
  String get scriptToolComputed => 'Gereedschap';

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
      other: '$count regels',
      one: '1 regel',
    );
    return '$_temp0';
  }

  @override
  String get scriptStateRunning => 'Actief';

  @override
  String get scriptStateCompleted => 'Voltooid';

  @override
  String get scriptStateFailed => 'Mislukt';

  @override
  String get scriptStateTimedOut => 'Tijd verstreken';

  @override
  String get scriptStateCancelled => 'Geannuleerd';

  @override
  String get scriptStateMemoryExceeded => 'Geheugenlimiet bereikt';

  @override
  String get scriptStateOutputExceeded => 'Te veel uitvoer';

  @override
  String get scriptStateSandboxError => 'Sandboxfout';

  @override
  String get scriptStateRefused => 'Geweigerd';

  @override
  String get transcriptToolDenied => 'Geweigerd';

  @override
  String get transcriptStatusRunningScript => 'Een script wordt uitgevoerd…';

  @override
  String get scriptOriginLine => 'Van een script dat de agent uitvoert';

  @override
  String get scriptOriginShow => 'Script tonen';

  @override
  String get codeModeTitle => 'Codemodus';

  @override
  String get codeModeSubtitle =>
      'Agenten kunnen een kort script schrijven dat hun gereedschap aanroept, in plaats van het een voor een aan te roepen.';

  @override
  String get codeModeUnavailable => 'Niet beschikbaar';

  @override
  String codeModeUnavailableNote(String reason) {
    return 'Deze server kan geen scripts uitvoeren, dus agenten hier roepen hun gereedschap een voor een aan. De server zegt: $reason';
  }

  @override
  String get codeModeNoReason => 'er is geen reden opgegeven.';

  @override
  String get codeModeViewExecutions => 'Codeuitvoeringen bekijken';

  @override
  String get codeModeLimitsLabel => 'Limieten';

  @override
  String get codeModeLimitsSubtitle =>
      'Hoe lang en hoe ver een script mag gaan. De standaardwaarden passen bij de meeste werkruimtes.';

  @override
  String get codeModeLimitsDisclosure => 'Limieten aanpassen';

  @override
  String get codeModeLimitsAtDefaults => 'Standaard';

  @override
  String codeModeLimitsChangedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count gewijzigd',
      one: '1 gewijzigd',
    );
    return '$_temp0';
  }

  @override
  String get codeModeLimitsUseDefaults => 'Standaardwaarden gebruiken';

  @override
  String get codeModeLimitWallClock => 'Tijd per script';

  @override
  String get codeModeLimitWallClockHelp =>
      'Tijd die wordt besteed aan wachten op een persoon telt niet mee.';

  @override
  String get codeModeLimitCpu => 'Processortijd';

  @override
  String get codeModeLimitCpuHelp =>
      'Tijd die het script zelf besteedt aan rekenen.';

  @override
  String get codeModeLimitHeap => 'Geheugen';

  @override
  String get codeModeLimitHeapHelp =>
      'Geheugen dat het script tijdens het uitvoeren mag gebruiken.';

  @override
  String get codeModeLimitNestedCalls => 'Toolaanroepen per script';

  @override
  String get codeModeLimitNestedCallsHelp =>
      'Aanroepen daarboven worden geweigerd en het script krijgt te horen waarom.';

  @override
  String get codeModeLimitInFlight => 'Aanroepen tegelijk';

  @override
  String get codeModeLimitInFlightHelp =>
      'Aanroepen die een script tegelijk actief mag hebben.';

  @override
  String get codeModeLimitOutputTokens => 'Uitvoer die de agent leest';

  @override
  String get codeModeLimitOutputTokensHelp =>
      'Langere uitvoer wordt ingekort; de agent kan de rest op verzoek lezen.';

  @override
  String codeModeLimitRange(String defaultValue, String min, String max) {
    return 'Standaard $defaultValue. Van $min tot $max.';
  }

  @override
  String codeModeLimitOutOfRange(String min, String max) {
    return 'Voer een geheel getal van $min tot $max in.';
  }

  @override
  String get codeModeSuffixSeconds => 's';

  @override
  String get codeModeSuffixMebibytes => 'MiB';

  @override
  String get codeModeSuffixCalls => 'aanroepen';

  @override
  String get codeModeSuffixTokens => 'tokens';

  @override
  String codeModeServerCap(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Deze server voert er maximaal $count scripts tegelijk uit, over alle werkruimtes heen.',
      one:
          'Deze server voert er maximaal 1 script tegelijk uit, over alle werkruimtes heen.',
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
      'De server kent een van deze limieten niet.';

  @override
  String get codeModeRefusedLimitOutOfRange =>
      'Een van deze limieten valt buiten wat de server toestaat.';

  @override
  String get codeModeRefusedUnknownSetting =>
      'De server herkende die instelling niet.';

  @override
  String get runsPageTitle => 'Runs';

  @override
  String get runsPageSubtitle =>
      'Elke agentrun in deze werkruimte, nieuwste eerst: waarop hij draaide, hoe hij eindigde en zijn logs.';

  @override
  String get runsFilterSpace => 'Ruimte';

  @override
  String get runsFilterConversation => 'Gesprek';

  @override
  String get runsFilterRole => 'Rol';

  @override
  String runsFilterChildrenOf(String title) {
    return 'Subgesprekken van $title';
  }

  @override
  String get runsFilterModel => 'Model';

  @override
  String get runsFilterStatus => 'Status';

  @override
  String get runsFilterEndReason => 'Hoe het eindigde';

  @override
  String get runsFilterAll => 'Alle';

  @override
  String get runsFilterClear => 'Filters wissen';

  @override
  String get runsEmpty => 'Geen runs gevonden';

  @override
  String get runsEmptyDescription =>
      'Runs verschijnen hier zodra een agent aan het werk gaat.';

  @override
  String get runsLoadOlder => 'Oudere runs laden';

  @override
  String get runsAllLoaded => 'Geen oudere runs';

  @override
  String runsLoadOlderFailed(String reason) {
    return 'Oudere runs konden niet worden geladen: $reason';
  }

  @override
  String runsRowLabel(String conversation, String status, String started) {
    return 'Run in $conversation, $status, gestart $started';
  }

  @override
  String get runsDurationRunning => 'Bezig';

  @override
  String get runEndCompleted => 'Voltooid';

  @override
  String get runEndError => 'Mislukt';

  @override
  String get runEndStoppedByUser => 'Gestopt door een persoon';

  @override
  String get runEndBudget => 'Budget bereikt';

  @override
  String get runEndSilence => 'Zonder reactie';

  @override
  String get runEndUsageLimit => 'Gebruikslimiet';

  @override
  String get runEndServerStopped => 'Server gestopt';

  @override
  String get runEndArchived => 'Gestopt: het gesprek is gearchiveerd';

  @override
  String get runDetailBack => 'Alle runs';

  @override
  String get runDetailNotFound => 'Deze run is niet beschikbaar';

  @override
  String get runDetailStarted => 'Gestart';

  @override
  String get runDetailEnded => 'Beëindigd';

  @override
  String get runDetailDuration => 'Duur';

  @override
  String get runDetailModel => 'Model';

  @override
  String get runDetailEndReason => 'Hoe het eindigde';

  @override
  String get runDetailConversation => 'Gesprek';

  @override
  String get runDetailOpenConversation => 'Gesprek openen';

  @override
  String get runDetailError => 'Fout';

  @override
  String get runDetailSummary => 'Samenvatting';

  @override
  String get runDetailParent => 'Gestart door';

  @override
  String get runDetailChildren => 'Runs die hij heeft gestart';

  @override
  String get runDetailTranscript => 'Transcript';

  @override
  String get runDetailRawLog => 'Ruwe log';

  @override
  String get runDetailLogPath => 'Logbestand';

  @override
  String get runDetailCopyLogPath => 'Logpad kopiëren';

  @override
  String get runDetailNoLog => 'Deze run schreef geen log';

  @override
  String get runDetailLogTrimmed =>
      'Oudere regels zijn door de server ingekort';

  @override
  String get runDetailLogFailed => 'De log kon niet worden gelezen';

  @override
  String get runDetailRecord => 'Run';

  @override
  String get agentsPanelViewLogs => 'Logs bekijken';

  @override
  String get observabilityRunsButton => 'Runs';

  @override
  String get paletteRuns => 'Agentruns';

  @override
  String get codeExecutionsTitle => 'Codeuitvoeringen';

  @override
  String get codeExecutionsSubtitle =>
      'Scripts die agents in deze werkruimte hebben uitgevoerd, met alle toolaanroepen die ze deden.';

  @override
  String get codeExecutionsEmpty => 'Hier zijn nog geen scripts uitgevoerd.';

  @override
  String get codeExecutionsEmptyFiltered =>
      'Geen scripts voldoen aan deze filters.';

  @override
  String get codeExecutionsStatusFilter => 'Resultaat';

  @override
  String get codeExecutionsAllOutcomes => 'Alle resultaten';

  @override
  String codeExecutionsOutcomeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count resultaten',
      one: '1 resultaat',
    );
    return '$_temp0';
  }

  @override
  String get codeExecutionsScopeRun => 'Scripts uit één run';

  @override
  String get codeExecutionsScopeConversation => 'Scripts uit één gesprek';

  @override
  String get codeExecutionsShowAll => 'Alles tonen';

  @override
  String get codeExecutionUntitled => 'Script zonder titel';

  @override
  String get codeExecutionRecord => 'Opname';

  @override
  String get codeExecutionBackToList => 'Terug naar codeuitvoeringen';

  @override
  String get codeExecutionNotFound =>
      'Deze codeuitvoering staat niet in deze werkruimte. Mogelijk is hij samen met zijn run verwijderd.';

  @override
  String get codeExecutionRefusedSpace =>
      'Dit script draaide in een ruimte die je niet kunt openen, dus de opname blijft verborgen.';

  @override
  String get codeExecutionOpenRecord => 'Opname openen';

  @override
  String get codeExecutionFactStarted => 'Gestart';

  @override
  String get codeExecutionFactDuration => 'Duurde';

  @override
  String get codeExecutionFactCalls => 'Toolaanroepen';

  @override
  String get codeExecutionFactSurface => 'Uitgevoerd via';

  @override
  String get codeExecutionSurfaceHarness => 'Ingebouwde agent';

  @override
  String get codeExecutionSurfaceMcp => 'Externe agent';

  @override
  String get codeExecutionFactCpu => 'Processortijd';

  @override
  String get codeExecutionFactMemory => 'Piekgeheugen';

  @override
  String get codeExecutionOpenConversation => 'Gesprek openen';

  @override
  String get codeExecutionRunScripts => 'Scripts in deze run';

  @override
  String get codeExecutionScript => 'Script';

  @override
  String get codeExecutionConsole => 'Console';

  @override
  String get codeExecutionOutputTruncated =>
      'De uitvoer is ingekort zodat hij past in wat wordt bewaard.';

  @override
  String get codeExecutionNoPayload =>
      'Het script en de uitvoer worden niet meer bewaard.';

  @override
  String codeExecutionCallsHeading(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count toolaanroepen',
      one: '1 toolaanroep',
      zero: 'Toolaanroepen',
    );
    return '$_temp0';
  }

  @override
  String get codeExecutionNoCalls => 'Het script heeft geen tools aangeroepen.';

  @override
  String get codeExecutionCallCompleted => 'Voltooid';

  @override
  String get codeExecutionCallFailed => 'Mislukt';

  @override
  String get codeExecutionCallDenied => 'Geweigerd';

  @override
  String get codeExecutionCallCancelled => 'Geannuleerd';

  @override
  String get codeExecutionCallTimedOut => 'Tijd verstreken';

  @override
  String get codeExecutionCallUnknownTool => 'Onbekende tool';

  @override
  String get codeExecutionCallInvalidArgs => 'Ongeldige argumenten';

  @override
  String get codeExecutionGateAllowed => 'Toegestaan';

  @override
  String get codeExecutionGateApproved => 'Goedgekeurd door een persoon';

  @override
  String get codeExecutionGateDenied => 'Geweigerd';

  @override
  String get codeExecutionGateNotReached => 'Niet gecontroleerd';

  @override
  String codeExecutionCallWaited(String duration) {
    return '$duration gewacht op een persoon';
  }

  @override
  String get codeExecutionCallArguments => 'Argumenten';

  @override
  String get codeExecutionCallResult => 'Resultaat';

  @override
  String codeExecutionCallResultSize(String size) {
    return '$size teruggegeven';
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
      'Het script gooide een fout die niemand heeft opgevangen.';

  @override
  String codeExecutionEndedScriptErrorNamed(String name) {
    return 'Het script gooide $name en niets ving die op.';
  }

  @override
  String get codeExecutionEndedStalled =>
      'Het script wachtte op iets dat nooit af kon komen.';

  @override
  String get codeExecutionEndedCpu =>
      'Het script heeft zijn processortijd opgebruikt.';

  @override
  String get codeExecutionEndedHeap =>
      'Het script heeft zijn geheugenlimiet bereikt.';

  @override
  String get codeExecutionEndedOutput =>
      'Het script schreef meer uitvoer dan is toegestaan.';

  @override
  String get codeExecutionEndedDeadline => 'De tijd van het script is op.';

  @override
  String get codeExecutionEndedCancelled =>
      'Het script is geannuleerd voordat het klaar was.';

  @override
  String get codeExecutionEndedShutdown =>
      'De server is uitgezet terwijl het script liep.';

  @override
  String get codeExecutionEndedServerStopped =>
      'De server is gestopt terwijl het script liep. De registratie is afgesloten toen de server opnieuw startte.';

  @override
  String get codeExecutionEndedInternal =>
      'Het programma dat scripts uitvoert is zelf mislukt.';

  @override
  String get codeExecutionEndedStart =>
      'Het programma dat scripts uitvoert kon niet starten.';

  @override
  String get codeExecutionEndedLockdown =>
      'Het programma dat scripts uitvoert kon zichzelf niet vergrendelen, dus het script is niet uitgevoerd.';

  @override
  String get codeExecutionEndedExited =>
      'Het programma dat scripts uitvoert is gestopt voordat het script klaar was.';

  @override
  String get codeExecutionEndedRunnerBrokeRules =>
      'Het programma dat scripts uitvoert heeft de regels overtreden waaronder het draait en is gestopt.';

  @override
  String get codeExecutionEndedUnresponsive =>
      'Het programma dat scripts uitvoert reageerde niet meer en is gestopt.';

  @override
  String get codeExecutionEndedHostError =>
      'De server is mislukt tijdens het uitvoeren van het script.';

  @override
  String get codeExecutionRunningNote =>
      'Nog bezig. De toolaanroepen verschijnen hier zodra ze klaar zijn, en het resultaat wanneer het eindigt.';

  @override
  String codeModeServerWorkspaceShare(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'De scripts van één werkruimte gebruiken er hooguit $count.',
      one: 'De scripts van één werkruimte gebruiken er hooguit 1.',
    );
    return '$_temp0';
  }

  @override
  String get wakeOriginGoal => 'Doel';

  @override
  String get wakeOriginGoalCheck => 'Doelcontrole';

  @override
  String get wakeOriginGoalReview => 'Doel-review';

  @override
  String get wakeOriginSchedule => 'Schema';

  @override
  String get wakeOriginWatch => 'Bewaking';

  @override
  String wakeOriginReplyFrom(String source, String agent) {
    String _temp0 = intl.Intl.selectLogic(source, {
      'parent': 'Antwoord van het bovenliggende gesprek',
      'other': 'Antwoord van $agent',
    });
    return '$_temp0';
  }

  @override
  String get wakeOriginReply => 'Antwoord';

  @override
  String wakeOriginMessageFrom(String source, String agent) {
    String _temp0 = intl.Intl.selectLogic(source, {
      'parent': 'Bericht van het bovenliggende gesprek',
      'other': 'Bericht van $agent',
    });
    return '$_temp0';
  }

  @override
  String get wakeOriginMessage => 'Bericht';

  @override
  String wakeOriginWorkFinishedBy(String source, String agent) {
    String _temp0 = intl.Intl.selectLogic(source, {
      'parent': 'Afgerond werk van het bovenliggende gesprek',
      'other': 'Werk afgerond door $agent',
    });
    return '$_temp0';
  }

  @override
  String get wakeOriginWorkFinished => 'Werk afgerond';

  @override
  String get wakeOriginLimitReset => 'Limiet gereset';

  @override
  String get wakeOriginRecovery => 'Herstel';

  @override
  String get wakeOriginAssignment => 'Toewijzing';

  @override
  String get wakeOriginPipelineStep => 'Pipelinestap';

  @override
  String get wakeOriginImprovementReview => 'Review van verbeteringen';

  @override
  String get wakeKindStopped =>
      'Vastgehouden omdat een persoon de run heeft gestopt.';

  @override
  String get wakeKindAttempts => 'De aflevering is drie keer mislukt.';

  @override
  String get wakeKindAgentDeleted => 'Het gesprek bestaat niet meer.';

  @override
  String get wakeKindAgentNotDispatchable => 'Het subgesprek is gesloten.';

  @override
  String get wakeKindConversationArchived => 'Het gesprek is gearchiveerd.';

  @override
  String get wakeKindPersonRemoved =>
      'De persoon voor wie dit handelt, heeft de werkruimte verlaten.';

  @override
  String get wakeKindBudgetBlocked => 'Een budget blokkeert een run.';

  @override
  String get wakeKindTakeOver => 'Een persoon heeft de worktree overgenomen.';

  @override
  String get wakeKindRateCapConversation =>
      'Dit gesprek heeft in het afgelopen uur 30 runs gestart vanuit wekbeurten.';

  @override
  String get wakeKindRateCapWorkspace =>
      'Deze werkruimte heeft in het afgelopen uur 300 runs gestart vanuit wekbeurten.';

  @override
  String get wakeKindLiveRunNoInput =>
      'De live run van de agent hier neemt geen invoer aan.';

  @override
  String get wakeKindLiveRunOtherOptions =>
      'De live run van de agent hier verloopt anders, dus dit start na die run een eigen run.';

  @override
  String get wakeKindLiveRunOtherPerson =>
      'De live run van de agent hier handelt voor iemand anders, dus dit start na die run een eigen run.';

  @override
  String get wakeKindDispatchRefused => 'De run kon niet starten.';

  @override
  String get wakeKindSandboxUnavailable =>
      'Er is geen sandbox beschikbaar voor een alleen-lezen run.';

  @override
  String get wakeKindReadOnlyUnavailable =>
      'De backend van deze agent kan een run niet alleen-lezen houden.';

  @override
  String get wakeKindServerStopped =>
      'Een herstart van de server heeft de run gestopt.';

  @override
  String get wakeKindServerRestarted =>
      'De server is herstart tijdens de run van een persoon.';

  @override
  String get wakeKindGuardFailed =>
      'Een controle vóór de aflevering is mislukt.';

  @override
  String get wakeKindLimit =>
      'Wacht tot de gebruikslimiet van de provider is gereset.';

  @override
  String get wakeKindLimitRunLive =>
      'Wacht tot de run bij de gebruikslimiet is afgelopen.';

  @override
  String get wakeKindWakeMissed => 'Gemist terwijl de server uit stond.';

  @override
  String get wakeKindPipelineRunEnded => 'De pipeline-run is beëindigd.';

  @override
  String get wakeKindGoalEnded => 'Het doel is beëindigd.';

  @override
  String get wakeKindGoalBudgetExhausted =>
      'Het doel heeft zijn budget opgebruikt.';

  @override
  String get wakeKindGoalReviewStale =>
      'Het doel is veranderd sinds deze review werd gevraagd.';

  @override
  String get wakeKindGoalPaused => 'Het doel is gepauzeerd.';

  @override
  String get wakeKindGoalHeld => 'Het doel staat in de wacht.';

  @override
  String get wakeKindGoalStopped => 'Het doel is gestopt.';

  @override
  String get wakeKindAskSettled =>
      'De vraag die dit beantwoordt, is al afgehandeld.';

  @override
  String get wakeKindRuleEnded => 'Het schema is beëindigd.';

  @override
  String get wakeKindUnknown => 'Om een reden die deze versie niet benoemt:';

  @override
  String wakeStripHeader(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count wekbeurten wachten',
      one: '1 wekbeurt wacht',
    );
    return '$_temp0';
  }

  @override
  String wakeStripDue(String time) {
    return 'Gepland om $time';
  }

  @override
  String get wakeStripDueNow => 'Nu gepland';

  @override
  String get wakeStripHeld => 'Vastgehouden';

  @override
  String wakeStripExpires(String time) {
    return 'Vervalt $time';
  }

  @override
  String wakeStripAttempt(int attempt) {
    return 'Poging $attempt';
  }

  @override
  String get wakeStripCancel => 'Wekbeurt annuleren';

  @override
  String get wakeStripDeliverNow => 'Nu afleveren';

  @override
  String get wakeStripResume => 'Hervatten';

  @override
  String get wakeStripDismiss => 'Negeren';

  @override
  String get wakeStripResumeAll => 'Alles hervatten';

  @override
  String get wakeStripResumeOnlyTheirs =>
      'Alleen de persoon wiens run dit is, kan het hervatten.';

  @override
  String get wakeReceiptStarted => 'Er is een run gestart.';

  @override
  String get wakeReceiptPushed => 'Doorgegeven aan de live run.';

  @override
  String wakeReceiptWaiting(String reason) {
    return 'Wacht nog steeds. $reason';
  }

  @override
  String wakeReceiptSkipped(String reason) {
    return 'Niet afgeleverd. $reason';
  }

  @override
  String get wakeReceiptDuplicate => 'Was al afgeleverd.';

  @override
  String wakeReleased(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count wekbeurten hervat.',
      one: '1 wekbeurt hervat.',
      zero: 'Er is niets hervat.',
    );
    return '$_temp0';
  }

  @override
  String get wakeRefusalNotYours =>
      'Deze wekbeurt handelt voor een andere persoon. Alleen die kan hem afleveren of hervatten.';

  @override
  String get wakeRefusalSettled => 'Deze wekbeurt is al afgehandeld.';

  @override
  String heldSteeringHeader(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count vastgehouden berichten',
      one: '1 vastgehouden bericht',
    );
    return '$_temp0';
  }

  @override
  String get heldSteeringResume => 'Vastgehouden berichten verzenden';

  @override
  String get heldSteeringDelete => 'Vastgehouden bericht verwijderen';

  @override
  String heldSteeringReleased(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count vastgehouden berichten verzonden.',
      one: '1 vastgehouden bericht verzonden.',
      zero: 'Er was niets vastgehouden.',
    );
    return '$_temp0';
  }

  @override
  String workFeedWoke(int count, String who, String agent) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.selectLogic(who, {
      'checker': 'Checker gewekt voor $countString wachtende items',
      'unnamed':
          'De agent van dit gesprek gewekt voor $countString wachtende items',
      'other': '$agent gewekt voor $countString wachtende items',
    });
    String _temp1 = intl.Intl.selectLogic(who, {
      'checker': 'Checker gewekt',
      'unnamed': 'De agent van dit gesprek gewekt',
      'other': '$agent gewekt',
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
      'checker': 'Een wekbeurt voor de checker is niet afgeleverd.',
      'unnamed':
          'Een wekbeurt voor de agent van dit gesprek is niet afgeleverd.',
      'other': 'Een wekbeurt voor $agent is niet afgeleverd.',
    });
    return '$_temp0';
  }

  @override
  String workFeedWakeMissed(String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'checker':
          'Een wekbeurt voor de checker is gemist terwijl de server uit stond.',
      'unnamed':
          'Een wekbeurt voor de agent van dit gesprek is gemist terwijl de server uit stond.',
      'other':
          'Een wekbeurt voor $agent is gemist terwijl de server uit stond.',
    });
    return '$_temp0';
  }

  @override
  String workFeedScheduleCreated(String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'unnamed': 'Schema ingesteld voor de agent van dit gesprek.',
      'other': 'Schema ingesteld voor $agent.',
    });
    return '$_temp0';
  }

  @override
  String workFeedScheduleEnded(String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'unnamed': 'Het schema voor de agent van dit gesprek is beëindigd.',
      'other': 'Het schema voor $agent is beëindigd.',
    });
    return '$_temp0';
  }

  @override
  String get workFeedOpenSchedule => 'Schema openen';

  @override
  String workFeedNoteFromAgent(String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'unnamed':
          'De agent van dit gesprek liet deze notitie voor zichzelf achter, in eigen woorden:',
      'other':
          '$agent liet deze notitie voor zichzelf achter, in eigen woorden:',
    });
    return '$_temp0';
  }

  @override
  String get workFeedNoteFromPerson =>
      'Een herinnering die een persoon heeft ingesteld:';

  @override
  String workFeedLimitParkHeld(String provider, String time) {
    return 'Gepauzeerd bij de gebruikslimiet van $provider. De limiet wordt gereset om $time.';
  }

  @override
  String workFeedLimitParkPending(String provider, String time) {
    return 'Gepauzeerd bij de gebruikslimiet van $provider. Wordt om $time vanzelf hervat.';
  }

  @override
  String workFeedLimitParkResumed(String provider) {
    return 'Hervat na de gebruikslimiet van $provider.';
  }

  @override
  String workFeedLimitParkGone(String provider) {
    return 'Wacht niet langer op de gebruikslimiet van $provider.';
  }

  @override
  String get workFeedLimitParkResume => 'Hervatten';

  @override
  String get workFeedLimitParkCancel => 'Annuleren';

  @override
  String workFeedStillInFlight(String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'unnamed':
          'Status die na compactie aan de agent van dit gesprek is overgedragen',
      'other': 'Status die na compactie aan $agent is overgedragen',
    });
    return '$_temp0';
  }

  @override
  String get workFeedShowDetails => 'Details tonen';

  @override
  String get workFeedHideDetails => 'Details verbergen';

  @override
  String get workFeedCommandRefused => 'De opdracht is geweigerd.';

  @override
  String get wakeRuleEndFired => 'Het is één keer uitgevoerd.';

  @override
  String get wakeRuleEndExpired => 'De einddatum is bereikt.';

  @override
  String get wakeRuleEndRunCap => 'Het aantal runs is op.';

  @override
  String get wakeRuleEndCostCap => 'De kostenlimiet is bereikt.';

  @override
  String get wakeRuleEndGoalEnded => 'Het doel is beëindigd.';

  @override
  String get wakeRuleEndCancelled => 'Het is geannuleerd.';

  @override
  String get wakeRuleEndMemberRemoved =>
      'De persoon heeft de werkruimte verlaten.';

  @override
  String get wakeRuleEndInvalidRow =>
      'De opgeslagen instellingen konden niet worden gelezen.';

  @override
  String get wakeRuleRefusalIntervalTooShort =>
      'Het interval is te kort. Kies een langer interval.';

  @override
  String get wakeRuleRefusalTooSoon =>
      'Dat tijdstip ligt te dichtbij. Kies een later tijdstip.';

  @override
  String get wakeRuleRefusalLineageEnded =>
      'Deze keten van wekbeurten heeft zijn runs of zijn tijd opgebruikt.';

  @override
  String get wakeRuleRefusalWatchTargetUnreadable =>
      'Wat dit zou bewaken, kun je niet lezen.';

  @override
  String get wakeRuleRefusalExpiryRequired =>
      'Geef er een einde aan, bijvoorbeeld --days 3.';

  @override
  String get wakeRuleRefusalLimitReached =>
      'Dit gesprek heeft al zoveel schema\'s als is toegestaan.';

  @override
  String get wakeRuleRefusalInvalidWhen =>
      'Het tijdstip kan niet worden gelezen.';

  @override
  String get wakeRuleRefusalNoteTooLong => 'De notitie is te lang.';

  @override
  String get wakeRuleRefusalExpiryTooLong => 'Het einde ligt te ver weg.';

  @override
  String get wakeRuleRefusalLimitOutOfRange =>
      'Een limiet voor runs, dagen of budget valt buiten het bereik.';

  @override
  String get wakeRuleRefusalNextOutsideLoop =>
      'Alleen een lus kan zelf het volgende tijdstip kiezen.';

  @override
  String get wakeRuleRefusalWatchRefused => 'Dit kan niet worden bewaakt.';

  @override
  String get wakeRuleRefusalRuleEnded => 'Dat schema is al beëindigd.';

  @override
  String get wakeRuleRefusalNotYours => 'Dat schema hoort bij iemand anders.';

  @override
  String get workRefusalUnknown => 'De server heeft dit geweigerd:';

  @override
  String get goalRefusalAlreadyActive =>
      'Dit gesprek heeft al een actief doel.';

  @override
  String get goalRefusalNotInReview => 'Dit doel wacht niet op een review.';

  @override
  String get goalRefusalEvidenceIncomplete =>
      'Het bewijs voor het doel is onvolledig.';

  @override
  String get goalRefusalClaimPending =>
      'Een claim dat het klaar is, wordt nog gecontroleerd.';

  @override
  String get goalRefusalNotActiveSegment =>
      'Voor dit doel draait geen segment.';

  @override
  String get goalRefusalNotYours =>
      'Alleen de persoon die dit doel is gestart, kan dat doen.';

  @override
  String get goalRefusalNotPaused => 'Pauzeer eerst het doel.';

  @override
  String get goalRefusalContractInvalid =>
      'Het contract van het doel kan niet worden gelezen.';

  @override
  String get goalRefusalCommandInvalid =>
      'Deze /goal-opdracht kan niet worden gelezen.';

  @override
  String goalCardWorking(int segment) {
    return 'Bezig · segment $segment';
  }

  @override
  String get goalCardWaiting => 'Wacht op de volgende wekbeurt';

  @override
  String get goalCardVerifying => 'Controleren of het klaar is';

  @override
  String goalCardLimitUntil(String time) {
    return 'Gepauzeerd bij de gebruikslimiet · wordt hervat om $time';
  }

  @override
  String get goalCardLimit => 'Gepauzeerd bij de gebruikslimiet';

  @override
  String get goalCardPerson => 'Heeft een persoon nodig';

  @override
  String get goalCardByPerson => 'Gepauzeerd door een persoon';

  @override
  String get goalCardNeedsReview =>
      'Wacht op review: het zegt dat het klaar is, en niets heeft dat bevestigd';

  @override
  String goalCardSegments(int run, int max) {
    return 'Segment $run van $max';
  }

  @override
  String goalCardSegmentsNoCap(int run) {
    return 'Segment $run';
  }

  @override
  String goalCardMoney(String spent, String cap) {
    return '$spent van $cap';
  }

  @override
  String goalCardTimeLeft(String time) {
    return '$time over';
  }

  @override
  String get goalCardOverdue => 'Over de deadline';

  @override
  String get goalCardDoneMeans => 'Klaar betekent';

  @override
  String get goalCardChecks => 'Controles';

  @override
  String get goalCardCheckPassed => 'Geslaagd';

  @override
  String goalCardCheckFailed(int code) {
    return 'Mislukt · exitcode $code';
  }

  @override
  String get goalCardCheckTimedOut => 'Tijd verstreken';

  @override
  String get goalCardCheckNotRerun =>
      'Niet opnieuw uitgevoerd: er is niets veranderd';

  @override
  String get goalCardCheckBroken => 'Kan niet worden uitgevoerd';

  @override
  String get goalCardCheckNotRun => 'Nog niet uitgevoerd';

  @override
  String get goalCardCriterionMet => 'Voldaan';

  @override
  String get goalCardCriterionUnmet => 'Niet voldaan';

  @override
  String get goalCardCriterionCannotTell => 'Kan het niet zeggen';

  @override
  String get goalCardVerdictPass => 'Laatste controle: klaar';

  @override
  String get goalCardVerdictFail => 'Laatste controle: niet klaar';

  @override
  String get goalCardVerdictCannotVerify =>
      'Laatste controle: kon het niet bepalen';

  @override
  String get goalCardConcerns => 'Bezwaren';

  @override
  String goalCardVerifiedBy(String agent) {
    return 'Geverifieerd door $agent';
  }

  @override
  String get goalCardVerifiedBySelf =>
      'Zelf geverifieerd (geen aparte checker)';

  @override
  String get goalCardClosedByPerson =>
      'Gesloten door een persoon zonder geslaagde controle';

  @override
  String get goalCardNoMachineCheck => 'Geen geautomatiseerde controle';

  @override
  String get goalCardAddCheck => 'Controle toevoegen';

  @override
  String get goalCardOpen => 'Doel openen';

  @override
  String get goalCardApprove => 'Afronden goedkeuren';

  @override
  String get goalCardApproveTitle => 'Dit doel als klaar sluiten?';

  @override
  String get goalCardApproveBody =>
      'Geen controle heeft het bevestigd. Je sluit het op eigen woord, en het doel legt vast dat een persoon het ongeverifieerd heeft gesloten.';

  @override
  String get goalCardApproveConfirm => 'Als klaar sluiten';

  @override
  String get goalCardResumeNotYours =>
      'Hervatten of het budget verhogen is aan wie het gestart heeft.';

  @override
  String get goalHoldDetailStalled => 'Geen voortgang in de laatste segmenten.';

  @override
  String get goalHoldDetailStalledWaiting =>
      'Gewacht na segmenten zonder voortgang.';

  @override
  String get goalHoldDetailVerificationFailed =>
      'De laatste controle is mislukt.';

  @override
  String get goalHoldDetailCannotVerify =>
      'De checker kon niet bepalen of het klaar is.';

  @override
  String get goalHoldDetailSandboxUnavailable =>
      'Er is geen sandbox beschikbaar om de controles uit te voeren.';

  @override
  String get goalHoldDetailCheckerUnavailable =>
      'De checker-agent is niet beschikbaar. Kies een andere checker en hervat daarna.';

  @override
  String get goalHoldDetailCheckBroken => 'Deze controle kan niet draaien:';

  @override
  String get goalHoldDetailWakeSkipped => 'De wekbeurt is niet afgeleverd.';

  @override
  String get goalHoldDetailClaimPending =>
      'De claim dat het klaar is, wacht op een controle.';

  @override
  String get goalHoldDetailUnanswered =>
      'Een vraag of goedkeuringsverzoek aan een persoon is onbeantwoord.';

  @override
  String get goalHoldDetailLimitParks =>
      'Het liep te vaak tegen gebruikslimieten aan. Bekijk het en hervat daarna.';

  @override
  String get goalHoldDetailInput => 'Wacht op een antwoord in het gesprek.';

  @override
  String get slashHintGoal =>
      'Werk aan een doel tot het klaar is. Vlaggen: --check, --checker, --fresh, --unattended';

  @override
  String get slashHintLoop =>
      'Herhaal een taak met vaste intervallen of in het tempo van de agent';

  @override
  String get slashHintSchedule =>
      'Voer een taak later uit: over 2u, om 09:00 of op een cron';

  @override
  String get slashHintRefine =>
      'Bekijk het werk in dit gesprek en stel verbeteringen voor';

  @override
  String get notifGoalCompleted => 'Doel klaar';

  @override
  String get notifGoalFailed => 'Doel mislukt';

  @override
  String get notifGoalCancelled => 'Doel geannuleerd';

  @override
  String get notifGoalBudgetExhausted => 'Doel heeft zijn budget opgebruikt';

  @override
  String get notifGoalNeedsReview => 'Een doel wacht op jouw review';

  @override
  String get notifGoalNeedsPerson => 'Een doel heeft jou nodig';

  @override
  String get notifGoalOnHold => 'Een doel staat in de wacht';

  @override
  String get notifWakeRuleEnded => 'Een schema is beëindigd';

  @override
  String notifWaitingDigest(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dingen wachten op jou',
      one: '1 ding wacht op jou',
    );
    return '$_temp0';
  }

  @override
  String notifImprovementProposed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Er zijn $count verbeteringen voorgesteld',
      one: 'Er is een verbetering voorgesteld',
    );
    return '$_temp0';
  }

  @override
  String get notifPipelineRunHeld =>
      'Een pipeline-run staat vast bij zijn budget';

  @override
  String notifPipelineRunHeldBody(String spent, String cap) {
    return 'Besteed: $spent van $cap';
  }

  @override
  String get inboxGoalNeedsReview => 'Doel wacht op review';

  @override
  String get inboxGoalNeedsPerson => 'Doel heeft jou nodig';

  @override
  String get inboxImprovementProposed => 'Verbetering voorgesteld';

  @override
  String get improvementRefusalAlreadyDecided =>
      'Iemand heeft al over dit voorstel beslist.';

  @override
  String get improvementRefusalCampaignRequired =>
      'Deze wijziging is niet geslaagd bij een evaluatie tegen de huidige skill, of de skill is veranderd nadat die werd gemeten. Voer de evaluatie opnieuw uit.';

  @override
  String get improvementRefusalChangedSince =>
      'Het doelwit is veranderd sinds dit werd voorgesteld. Wijs het af en laat de agent opnieuw een voorstel doen.';

  @override
  String get improvementRefusalTargetMissing =>
      'Wat dit voorstel verandert, bestaat niet meer.';

  @override
  String get improvementRefusalCampaignState =>
      'De evaluatie kan in de huidige staat niet starten of eindigen.';

  @override
  String get improvementRefusalReviewCooldown =>
      'Dit gesprek is recent beoordeeld. Probeer het later opnieuw.';

  @override
  String get improvementRefusalAdminRequired =>
      'Alleen een beheerder van de werkruimte kan over dit voorstel beslissen.';

  @override
  String get improvementKindMemoryFact => 'Geheugenfeit';

  @override
  String get improvementKindPolicy => 'Beleidsregel';

  @override
  String get improvementKindSkillEdit => 'Skillwijziging';

  @override
  String get improvementKindSkillNew => 'Nieuwe skill';

  @override
  String get improvementScopeRepository => 'Deze repository';

  @override
  String get improvementScopeWorkspace => 'De hele werkruimte';

  @override
  String get improvementStatusProposed => 'Voorgesteld';

  @override
  String get improvementStatusAccepted => 'Geaccepteerd';

  @override
  String get improvementStatusRejected => 'Afgewezen';

  @override
  String get improvementStatusRolledBack => 'Teruggedraaid';

  @override
  String get improvementStatusExpired => 'Verlopen';

  @override
  String get improvementOperationAdd => 'Voegt toe';

  @override
  String get improvementOperationReplace => 'Vervangt';

  @override
  String get improvementOperationRemove => 'Verwijdert';

  @override
  String scheduleTriggerOnce(String time) {
    return 'Eenmaal, $time';
  }

  @override
  String scheduleTriggerEvery(String interval) {
    return 'Elke $interval';
  }

  @override
  String scheduleTriggerCron(String cron, String zone) {
    return 'Volgens het rooster $cron ($zone)';
  }

  @override
  String get scheduleTriggerSelfPaced =>
      'Wanneer de agent kiest, 1 tot 60 minuten ertussen';

  @override
  String get scheduleTriggerPrChecks =>
      'Wanneer de controles van de pull request klaar zijn';

  @override
  String scheduleTriggerPrChecksOf(String pr) {
    return 'Wanneer de controles van $pr klaar zijn';
  }

  @override
  String get scheduleTriggerPrReview =>
      'Wanneer de pull request een review of antwoord krijgt';

  @override
  String scheduleTriggerPrReviewOf(String pr) {
    return 'Wanneer $pr een review of antwoord krijgt';
  }

  @override
  String get scheduleTriggerPrMerged =>
      'Wanneer de pull request wordt samengevoegd';

  @override
  String scheduleTriggerPrMergedOf(String pr) {
    return 'Wanneer $pr wordt samengevoegd';
  }

  @override
  String get scheduleTriggerEnvironment =>
      'Wanneer een taak van de omgeving stopt of klaar is';

  @override
  String scheduleTriggerTicket(String id) {
    return 'Wanneer ticket $id is afgehandeld';
  }

  @override
  String scheduleTriggerPipelineRun(String id) {
    return 'Wanneer pipeline-run $id eindigt';
  }

  @override
  String get goalNextWaiting =>
      'Het gaat verder zodra waar het op wacht, binnenkomt.';

  @override
  String get goalNextVerifying =>
      'Wanneer de controles en de review klaar zijn, wordt het afgerond of gaat het door met werken.';

  @override
  String get goalNextLimit =>
      'Het hervat wanneer de gebruikslimiet wordt gereset.';

  @override
  String get goalNextPerson =>
      'Het gaat verder zodra iemand de vraag of het goedkeuringsverzoek beantwoordt.';

  @override
  String get goalNextByPerson => 'Het blijft gepauzeerd tot iemand het hervat.';

  @override
  String get goalNextNeedsReview =>
      'Keur het goed als klaar, of hervat het om verder te werken.';

  @override
  String get goalNextWorking =>
      'Het blijft werken, segment per segment, tot het klaar is of een limiet bereikt.';

  @override
  String get goalContractAddCheck => 'Controle toevoegen';

  @override
  String goalContractChecksFull(int max) {
    return 'Een doel heeft ten hoogste $max controles.';
  }

  @override
  String goalContractChecksCount(int count, int max) {
    return '$count van $max controles';
  }

  @override
  String get goalContractCheckTaskHint =>
      'Naam van een omgevingstaak, zoals test';

  @override
  String get goalContractCheckCommandHint => 'Opdracht, zoals make test';

  @override
  String get goalContractCheckWhere => 'Waar het draait';

  @override
  String get goalContractCheckInWorktree => 'In de worktree';

  @override
  String get goalContractCheckInEnvironment => 'Omgevingstaak';

  @override
  String get goalContractSecondsSuffix => 's';

  @override
  String goalContractTimeoutRange(int max) {
    return '1 tot $max seconden';
  }

  @override
  String get goalContractRemoveCheck => 'Controle verwijderen';

  @override
  String get goalContractDoneMeans => 'Klaar betekent';

  @override
  String get goalContractDoneMeansHelp =>
      'Elk criterium is één ding dat een reviewer kan bevestigen.';

  @override
  String get goalContractCriterionHint =>
      'De release-notes vermelden elke samengevoegde wijziging';

  @override
  String goalContractCriterionTooLong(int max) {
    return 'Maximaal $max tekens.';
  }

  @override
  String get goalContractRemoveCriterion => 'Criterium verwijderen';

  @override
  String get goalContractAddCriterion => 'Criterium toevoegen';

  @override
  String goalContractCriteriaFull(int max) {
    return 'Een doel heeft ten hoogste $max criteria.';
  }

  @override
  String goalContractCriteriaCount(int count, int max) {
    return '$count van $max criteria';
  }

  @override
  String get goalContractChecks => 'Controles';

  @override
  String get goalContractChecksHelp =>
      'De server voert deze uit wanneer de agent zegt dat het klaar is. Een doel zonder controle steunt alleen op review.';

  @override
  String get goalContractBoundaries => 'Grenzen';

  @override
  String get goalContractBoundariesHint => 'Wijzig de publieke API niet';

  @override
  String get goalContractStopWhen => 'Stoppen en vragen wanneer';

  @override
  String get goalContractStopWhenHint =>
      'Een migratie zou gegevens verwijderen';

  @override
  String get goalContractEditTitle => 'Bewerk wat klaar betekent';

  @override
  String get goalCheckerLabel => 'Checker';

  @override
  String get goalCheckerNone => 'Geen aparte checker';

  @override
  String get goalCheckerNoneWeaker =>
      'Zonder aparte checker beoordeelt de agent zijn eigen werk, en dat vangt minder.';

  @override
  String goalCheckerRecommend(String agent) {
    return 'Bijvoorbeeld $agent: een checker bij een andere provider heeft minder kans dezelfde blinde vlekken te hebben.';
  }

  @override
  String get goalCheckerRecommendGeneric =>
      'Een checker bij een andere provider dan de doelagent heeft minder kans op dezelfde blinde vlekken.';

  @override
  String raiseCapSpentOf(String spent, String cap) {
    return 'Tot nu toe $spent van $cap besteed.';
  }

  @override
  String get raiseCapNewCap => 'Nieuwe limiet in dollars';

  @override
  String raiseCapMustExceed(String cap) {
    return 'Voer meer in dan $cap.';
  }

  @override
  String get raiseCapConfirm => 'Limiet verhogen';

  @override
  String goalPursuedBy(String agent) {
    return 'Wordt nagestreefd door $agent';
  }

  @override
  String get goalOpenConversation => 'Het gesprek openen';

  @override
  String goalStarted(String time) {
    return 'Gestart $time';
  }

  @override
  String get goalStopTitle => 'Dit doel stoppen?';

  @override
  String get goalStopBody =>
      'De agent stopt er definitief mee. Het werk tot nu toe blijft in het gesprek.';

  @override
  String get goalRaiseBudgetTitle => 'Het budget verhogen en hervatten';

  @override
  String get goalRaiseBudgetAction => 'Budget verhogen';

  @override
  String get goalSectionNow => 'Nu';

  @override
  String get goalFactSegments => 'Segmenten';

  @override
  String get goalFactMoney => 'Besteed';

  @override
  String get goalFactDeadline => 'Deadline';

  @override
  String get goalFactNoProgress => 'Geen voortgang';

  @override
  String get goalNoDeadline => 'Geen';

  @override
  String goalDeadlineWithLeft(String time, String left) {
    return '$time, nog $left';
  }

  @override
  String goalNoProgressCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'De laatste $count segmenten brachten geen voortgang',
      one: 'Het laatste segment bracht geen voortgang',
    );
    return '$_temp0';
  }

  @override
  String get goalObjective => 'Doelstelling';

  @override
  String get goalSectionContract => 'Wat klaar betekent';

  @override
  String get goalContractPauseFirst =>
      'Pauzeer het doel om te wijzigen wat klaar betekent of wie controleert.';

  @override
  String get goalContractEdit => 'Bewerken';

  @override
  String get goalCheckerChange => 'Checker wijzigen';

  @override
  String get goalContractNone =>
      'Nog niets vastgelegd. De agent bepaalt wanneer het klaar is.';

  @override
  String get goalCheckerSelf =>
      'Geen aparte checker: de agent controleert zijn eigen werk.';

  @override
  String goalCheckerIs(String agent) {
    return 'Gecontroleerd door $agent';
  }

  @override
  String goalCheckWorktree(int seconds) {
    return 'In de worktree, tot $seconds s';
  }

  @override
  String goalCheckEnvironmentTask(int seconds) {
    return 'Omgevingstaak, tot $seconds s';
  }

  @override
  String get goalSectionVerification => 'Verificatie';

  @override
  String get goalNotVerifiedYet =>
      'Nog niet geverifieerd. De agent heeft nog niet gezegd dat het klaar is.';

  @override
  String goalVerificationRound(int round, int total, String time) {
    return 'Ronde $round van $total, $time';
  }

  @override
  String get goalVerificationClaim => 'Wat de agent beweert';

  @override
  String get goalCheckOutputTail => 'Uitvoer (laatste regels)';

  @override
  String goalCheckExitCode(int code) {
    return 'Geslaagd · exitcode $code';
  }

  @override
  String get goalVerificationReview => 'Review';

  @override
  String get goalVerificationNoVerdict => 'Nog geen review.';

  @override
  String goalVerdictItem(String criterion, String state) {
    return '$criterion · $state';
  }

  @override
  String get goalSectionSchedules => 'Schema\'s en wekbeurten';

  @override
  String get goalNoSchedules => 'Geen schema en geen wachtende wekbeurt.';

  @override
  String get goalPendingWakes => 'Wachtende wekbeurten';

  @override
  String workListGroup(String label, int count) {
    return '$label · $count';
  }

  @override
  String get goalNotFound =>
      'Dit doel bestaat niet, of het staat in een ruimte die je niet kunt openen.';

  @override
  String get scheduleStatusActive => 'Actief';

  @override
  String get scheduleStatusPaused => 'Gepauzeerd';

  @override
  String get scheduleStatusEnded => 'Beëindigd';

  @override
  String get scheduleWhenBusySkip =>
      'Slaat een aanroep over terwijl de agent bezig is';

  @override
  String get scheduleWhenBusyQueue => 'Wacht tot de agent vrij is';

  @override
  String get scheduleDeliverRun => 'Start een run';

  @override
  String get scheduleDeliverNotify => 'Stuurt alleen een melding';

  @override
  String get scheduleNew => 'Nieuw schema';

  @override
  String get schedulesEmpty => 'Geen schema\'s of bewakingen';

  @override
  String get schedulesEmptyHint =>
      'Agents stellen ze in met /loop en /schedule, of je maakt zelf een schema aan.';

  @override
  String scheduleOwnedBy(String name) {
    return 'Eigenaar: $name';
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
      other: '$skips overslagen',
      one: '1 overslag',
      zero: 'geen overslagen',
    );
    return '$_temp0, $_temp1';
  }

  @override
  String scheduleExpires(String time) {
    return 'Eindigt $time';
  }

  @override
  String scheduleHeldSince(String time) {
    return 'Vastgehouden sinds $time: het gesprek is gestopt. Een bericht daar, of het hervatten van de vastgehouden wekbeurten, laat het weer draaien.';
  }

  @override
  String scheduleNextFires(String times) {
    return 'Volgende: $times';
  }

  @override
  String get schedulesTitle => 'Schema\'s';

  @override
  String get schedulesSubtitle =>
      'Schema\'s, lussen en bewakingen die agents wekken.';

  @override
  String get scheduleWhenLabel => 'Wanneer het afgaat';

  @override
  String get scheduleWhenEvery => 'Herhaaldelijk, elke…';

  @override
  String get scheduleWhenCron => 'Volgens een cron-schema';

  @override
  String get scheduleWhenOnceIn => 'Eenmaal, na…';

  @override
  String get scheduleWhenOnceAt => 'Eenmaal, bij de volgende…';

  @override
  String get scheduleDurationLabel => 'Interval';

  @override
  String get scheduleDurationHelp =>
      'Gebruik s, m, h of d, zoals 30m of 1h30m. Herhalingen liggen minstens 60 s uit elkaar.';

  @override
  String get scheduleDurationInvalid => 'Dit is geen duur, zoals 30m of 2h.';

  @override
  String get scheduleHour => 'Uur';

  @override
  String get scheduleMinute => 'Minuut';

  @override
  String get scheduleCronLabel => 'Cron (minuut uur dag maand weekdag)';

  @override
  String get scheduleCronInvalid => 'Dit is geen vijfvelden-cron die afgaat.';

  @override
  String get scheduleTimeInvalid =>
      'Dit is geen tijd in de toekomst, zoals 09:00 of 2026-11-21T09:00Z.';

  @override
  String scheduleDaysRange(int max) {
    return '1 tot $max dagen.';
  }

  @override
  String scheduleOptionUnknown(String option) {
    return '$option is geen optie.';
  }

  @override
  String get scheduleLimits => 'Limieten';

  @override
  String get schedulePresetWeekdays => 'Werkdagen om 09:00';

  @override
  String get schedulePresetDaily => 'Elke dag om 09:00';

  @override
  String get schedulePresetHourly => 'Elk uur, precies op het hele uur';

  @override
  String get scheduleZoneLabel => 'Tijdzone';

  @override
  String get scheduleZoneHelp => 'Leeg betekent de tijdzone van de werkruimte.';

  @override
  String get scheduleZoneInvalid =>
      'Dit is geen tijdzone, zoals Europe/Berlin.';

  @override
  String get scheduleCreateTitle => 'Nieuw schema';

  @override
  String get scheduleSpaceLabel => 'Ruimte';

  @override
  String get scheduleSpaceHint => 'Kies een ruimte';

  @override
  String get scheduleConversationLabel => 'Gesprek';

  @override
  String get scheduleConversationHint => 'Kies een gesprek';

  @override
  String get scheduleNoteLabel => 'Waarmee elke run begint';

  @override
  String get scheduleNoteHint =>
      'Vat samen wat er \'s nachts is veranderd en markeer wat geblokkeerd is.';

  @override
  String get scheduleExpiresInDays => 'Eindigt na (dagen)';

  @override
  String get scheduleExpiresInDaysHelp => 'Leeg: 30 dagen, maximaal 365.';

  @override
  String get scheduleMaxRuns => 'Runlimiet';

  @override
  String scheduleMaxRunsHelp(int max) {
    return 'Leeg: geen limiet, maximaal $max.';
  }

  @override
  String get scheduleCostCap => 'Kostenlimiet (dollars)';

  @override
  String get scheduleCostCapHelp => 'Leeg: de standaard van de werkruimte.';

  @override
  String get scheduleWhenBusyLabel => 'Als de agent bezig is';

  @override
  String get scheduleWhenBusyDefault => 'De standaard voor dit type';

  @override
  String get scheduleDeliverLabel => 'Bij elke aanroep';

  @override
  String get scheduleCreate => 'Schema aanmaken';

  @override
  String get scheduleExtendTitle => 'Dit schema verlengen';

  @override
  String scheduleExtendNow(String current, String latest) {
    return 'Het eindigt $current. Het kan hooguit tot $latest doorlopen.';
  }

  @override
  String get scheduleExtendDays => 'Dagen toevoegen';

  @override
  String scheduleExtendTooLong(String latest) {
    return 'Het kan uiterlijk $latest eindigen.';
  }

  @override
  String scheduleMaxRunsRange(int max) {
    return '1 tot $max runs.';
  }

  @override
  String scheduleCostCapRange(String max) {
    return 'Minstens 1 dollar en hoogstens $max.';
  }

  @override
  String get scheduleExtend => 'Verlengen';

  @override
  String get scheduleRemoveTitle => 'Dit schema verwijderen?';

  @override
  String get scheduleDeleteTitle => 'Dit schema beëindigen?';

  @override
  String get scheduleRemoveBody =>
      'Het verdwijnt uit de lijst. De runs blijven in het gesprek.';

  @override
  String get scheduleDeleteBody =>
      'Het stopt er definitief mee. De runs blijven in het gesprek.';

  @override
  String get scheduleRemove => 'Verwijderen';

  @override
  String get scheduleDelete => 'Beëindigen';

  @override
  String get scheduleOwnerOnly =>
      'Alleen de eigenaar kan het hervatten of verlengen.';

  @override
  String get schedulesBackToList => 'Alle schema\'s';

  @override
  String get scheduleNoteByAgent => 'Notitie, geschreven door de agent';

  @override
  String get scheduleNoteByPerson => 'Notitie, geschreven door een persoon';

  @override
  String scheduleNoteEditedBy(String name) {
    return 'Notitie, het laatst bewerkt door $name';
  }

  @override
  String get scheduleNoNote => 'Geen notitie.';

  @override
  String get schedulePause => 'Pauzeren';

  @override
  String get scheduleResume => 'Hervatten';

  @override
  String get scheduleOpenChainRoot => 'Open het eerste schema van deze keten';

  @override
  String get scheduleSectionFacts => 'Details';

  @override
  String get scheduleFactConversation => 'In';

  @override
  String get scheduleConversationUnknown =>
      'Een gesprek dat je misschien niet ziet';

  @override
  String get scheduleFactOwner => 'Eigenaar';

  @override
  String get scheduleNoOwner => 'Niemand';

  @override
  String get scheduleFactNextFires => 'Volgende aanroepen';

  @override
  String get scheduleFactNext => 'Volgende aanroep';

  @override
  String get scheduleFactHeld => 'Vastgehouden';

  @override
  String get scheduleFactLast => 'Laatst afgegaan';

  @override
  String get scheduleFactRuns => 'Runs';

  @override
  String scheduleRunsNoCap(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count runs, geen limiet',
      one: '1 run, geen limiet',
    );
    return '$_temp0';
  }

  @override
  String scheduleRunsOfCap(int count, int max) {
    return '$count van $max runs';
  }

  @override
  String get scheduleFactSkips => 'Overgeslagen';

  @override
  String scheduleSkips(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count aanroepen overgeslagen',
      one: '1 aanroep overgeslagen',
      zero: 'Geen',
    );
    return '$_temp0';
  }

  @override
  String get scheduleFactSpent => 'Besteed';

  @override
  String get scheduleFactEnds => 'Eindigt';

  @override
  String get scheduleFactWhenBusy => 'Als de agent bezig is';

  @override
  String get scheduleFactDeliver => 'Bij elke aanroep';

  @override
  String get scheduleFactChain => 'Keten';

  @override
  String scheduleChainLeft(int runs, String time) {
    String _temp0 = intl.Intl.pluralLogic(
      runs,
      locale: localeName,
      other: '$runs runs over',
      one: '1 run over',
    );
    return '$_temp0 in de keten, die eindigt $time';
  }

  @override
  String get scheduleFactCreated => 'Aangemaakt';

  @override
  String get scheduleSectionHistory => 'Recente wekbeurten en runs';

  @override
  String scheduleRunLine(String status, String cost) {
    return '$status · $cost';
  }

  @override
  String get scheduleRunPending => 'Wacht om te starten';

  @override
  String get scheduleRunRunning => 'Bezig';

  @override
  String get scheduleRunCompleted => 'Voltooid';

  @override
  String get scheduleRunFailed => 'Mislukt';

  @override
  String get scheduleNotFound =>
      'Dit schema bestaat niet, of het staat in een ruimte die je niet kunt openen.';

  @override
  String get improvementCampaignTitle => 'Een evaluatie uitvoeren';

  @override
  String improvementCampaignCost(int repetitions, String budget) {
    String _temp0 = intl.Intl.pluralLogic(
      repetitions,
      locale: localeName,
      other: 'Elke taak draait $repetitions keer',
      one: 'Elke taak draait één keer',
    );
    return '$_temp0 met de huidige skill en met de wijziging. Er wordt hooguit $budget uitgegeven, ten laste van deze werkruimte.';
  }

  @override
  String get improvementCampaignCostUnknown =>
      'De evaluatie draait het corpus met de huidige skill en met de wijziging, tot het budget dat je instelt.';

  @override
  String get improvementCampaignUnavailable =>
      'Evaluaties kunnen nu niet draaien op deze server.';

  @override
  String get improvementCampaignCorpus => 'Corpus';

  @override
  String get improvementCampaignProvider => 'Provider';

  @override
  String get improvementCampaignModel => 'Model';

  @override
  String get improvementCampaignRepetitions => 'Runs per taak';

  @override
  String get improvementCampaignBudget => 'Budget (dollars)';

  @override
  String improvementCampaignRange(int max) {
    return '1 tot $max.';
  }

  @override
  String get improvementCampaignStart => 'Evaluatie starten';

  @override
  String get improvementRollbackTitle => 'Deze wijziging terugdraaien?';

  @override
  String get improvementRollbackBody =>
      'De tekst die het verving, komt terug, zolang niemand die sindsdien heeft gewijzigd.';

  @override
  String get improvementRollback => 'Terugdraaien';

  @override
  String get improvementRolledBackDone => 'Teruggedraaid.';

  @override
  String get improvementNeedsAdmin =>
      'Alleen een beheerder van de werkruimte kan hierover beslissen: het wijzigt een skill of beleidsregel voor de hele werkruimte.';

  @override
  String get improvementAdminDecides =>
      'Als beheerder beslis jij hierover: het wijzigt een skill of beleidsregel voor de hele werkruimte.';

  @override
  String get improvementNeedsCampaign =>
      'Voer een evaluatie uit die slaagt voordat je deze skillwijziging accepteert.';

  @override
  String get improvementsBackToList => 'Alle verbeteringen';

  @override
  String improvementMetaKindScope(String kind, String scope) {
    return '$kind · $scope';
  }

  @override
  String get improvementAccept => 'Accepteren';

  @override
  String get improvementAcceptedDone => 'Geaccepteerd.';

  @override
  String get improvementReject => 'Afwijzen';

  @override
  String get improvementRejectedDone => 'Afgewezen.';

  @override
  String get improvementRunEvaluation => 'Evaluatie uitvoeren';

  @override
  String get improvementSectionChange => 'Wat verandert';

  @override
  String get improvementTarget => 'Doelwit';

  @override
  String improvementScopeLine(String scope) {
    return 'Geldt voor: $scope';
  }

  @override
  String get improvementNewText => 'Nieuwe tekst';

  @override
  String get improvementRemovedText => 'Verwijderde tekst';

  @override
  String get improvementExpected => 'Verwacht effect';

  @override
  String get improvementSectionEvidence => 'Bewijs en besluit';

  @override
  String get improvementNoEvidence => 'Geen bewijs toegevoegd.';

  @override
  String get improvementEvidenceRuns => 'Runs';

  @override
  String get improvementEvidenceMessages => 'Berichten';

  @override
  String improvementOpenMessage(int index) {
    return 'Bericht $index';
  }

  @override
  String get improvementEvidenceChecks => 'Controleresultaten';

  @override
  String get improvementEvaluation => 'Evaluatie';

  @override
  String get improvementCampaignNone => 'Nog niet geëvalueerd.';

  @override
  String get improvementCampaignRunning => 'De evaluatie loopt.';

  @override
  String get improvementCampaignPassed =>
      'De evaluatie is geslaagd: ze liep volledig en de wijziging heeft minstens zoveel runs opgelost als de huidige skill, wat niet bewijst dat ze beter is. Ze kan worden geaccepteerd.';

  @override
  String get improvementCampaignFailed =>
      'De evaluatie is niet geslaagd, of de skill is veranderd nadat die werd gemeten. Voer hem opnieuw uit, of wijs de wijziging af.';

  @override
  String improvementDecided(String status, String name, String time) {
    return '$status door $name, $time';
  }

  @override
  String get improvementSomeone => 'iemand';

  @override
  String improvementExpires(String time) {
    return 'Vervalt $time, tenzij iemand beslist.';
  }

  @override
  String get improvementOpenApplied => 'Open wat het heeft gewijzigd';

  @override
  String get improvementsTitle => 'Verbeteringen';

  @override
  String get improvementsSubtitle =>
      'Wijzigingen die agents hebben voorgesteld aan hun geheugen, notities, beleidsregels en skills.';

  @override
  String get improvementsEmpty => 'Geen voorstellen';

  @override
  String get improvementsEmptyHint =>
      'Agents stellen verbeteringen voor na het bekijken van hun werk, bijvoorbeeld met /refine.';

  @override
  String get improvementRowNeedsAdmin => 'Een beheerder beslist';

  @override
  String get improvementNotFound =>
      'Dit voorstel bestaat niet, of het staat in een ruimte die je niet kunt openen.';

  @override
  String get dispatchSettingsTitle => 'Schema\'s';

  @override
  String get dispatchLimitsLabel => 'Limieten voor schema\'s';

  @override
  String get dispatchLimitsSubtitle =>
      'Maxima voor het aantal schema\'s en bewakingen dat agents mogen hebben, en hun standaarden.';

  @override
  String dispatchLimitRange(int max) {
    return '1 tot $max';
  }

  @override
  String get dispatchLimitPerConversation => 'Per gesprek';

  @override
  String get dispatchLimitPerConversationHelp =>
      'Actieve of gepauzeerde schema\'s die één gesprek mag hebben.';

  @override
  String get dispatchLimitPerWorkspace => 'In de werkruimte';

  @override
  String get dispatchLimitPerWorkspaceHelp =>
      'Actieve of gepauzeerde schema\'s in de hele werkruimte.';

  @override
  String get dispatchLimitCostCap => 'Standaard kostenlimiet (dollars)';

  @override
  String get dispatchLimitCostCapHelp =>
      'Wat een schema in totaal mag uitgeven als het zelf geen limiet instelt.';

  @override
  String get dispatchLimitZone => 'Tijdzone';

  @override
  String get dispatchLimitZoneHelp =>
      'De zone waarin een cron-schema wordt gelezen als het er geen noemt, en de zone van het dagoverzicht.';

  @override
  String get dispatchUnattendedLabel => 'Als niemand antwoordt';

  @override
  String get dispatchUnattendedSubtitle =>
      'Hoe lang een run die de server startte op een persoon wacht, en wanneer het dagoverzicht van wat wacht wordt verstuurd.';

  @override
  String get dispatchUnattendedExpiry => 'Verzoeken wachten (uren)';

  @override
  String get dispatchUnattendedExpiryHelp =>
      'Daarna telt een goedkeuring als geweigerd en een vraag als onbeantwoord. Doelen die zijn ingesteld om hun eigen vragen te beantwoorden, doen dat na 10 minuten.';

  @override
  String dispatchUnattendedExpiryRange(int min, int max) {
    return '$min tot $max uur';
  }

  @override
  String get dispatchDigestHour => 'Dagoverzicht om (uur)';

  @override
  String dispatchDigestHourHelp(String zone) {
    return 'In $zone, de tijdzone hierboven.';
  }

  @override
  String get dispatchDigestHourRange => '0 tot 23';

  @override
  String get goalRecordCrumb => 'Doel';

  @override
  String get goalNodeNeedsObjective => 'Schrijf de doelstelling.';

  @override
  String get goalNodeContractInvalid =>
      'Het contract heeft een veld boven de limiet; het wordt pas opgeslagen als dat is opgelost.';

  @override
  String get goalNodeBudget => 'Budget (dollars)';

  @override
  String get goalNodeBudgetHelp =>
      'Het meeste dat het doel mag uitgeven. Als het op is, wacht het doel op een persoon.';

  @override
  String goalNodeBudgetRange(int max) {
    return 'Verplicht: meer dan 0, tot $max.';
  }

  @override
  String get goalNodeMaxRuns => 'Segmentlimiet';

  @override
  String get goalNodeMaxRunsHelp =>
      'Optioneel. Het meeste aantal segmenten (agentruns) dat het doel mag nemen.';

  @override
  String get goalNodeDeadline => 'Deadline (uren)';

  @override
  String get goalNodeDeadlineHelp =>
      'Optioneel. Uren vanaf het moment dat de stap het doel start.';

  @override
  String goalNodeRange(int max) {
    return '1 tot $max, of leeg.';
  }

  @override
  String get goalNodeContract => 'Contract';

  @override
  String get goalNodeContractHelp =>
      'Wat klaar betekent: criteria die de reviewer controleert, en opdrachten die moeten slagen.';

  @override
  String get nodeConfigObjective => 'Doelstelling';

  @override
  String pipelineRunGoalStep(String step) {
    return 'Stap $step streeft een doel na';
  }

  @override
  String get pipelineRunOpenGoal => 'Doel openen';

  @override
  String get pipelineRunHeldBudget =>
      'Deze run is vastgehouden: hij heeft zijn kostenlimiet bereikt.';

  @override
  String pipelineRunHeldOther(String reason) {
    return 'Deze run staat vast ($reason).';
  }

  @override
  String pipelineRunHeldSpent(String spent, String cap) {
    return '$spent van $cap besteed. Verhoog de limiet en de run gaat door.';
  }

  @override
  String get pipelineRunRaiseCap => 'Limiet verhogen';

  @override
  String get pipelineRunRaiseCapTitle => 'De kostenlimiet van de run verhogen';

  @override
  String get pipelineRunCapRaised =>
      'Limiet verhoogd. De run gaat zo meteen verder.';

  @override
  String get goalLaunchChecks => 'Controles';

  @override
  String get goalLaunchChecksHelp =>
      'Opdrachten die moeten slagen voordat het doel kan eindigen. Optioneel.';

  @override
  String get goalLaunchFresh => 'Elk segment opnieuw beginnen';

  @override
  String get goalLaunchFreshHelp =>
      'Elke run begint zonder de geschiedenis van het gesprek, alleen vanuit het doel en de notities.';

  @override
  String get goalLaunchAssume =>
      'Eigen vragen beantwoorden als niemand dat doet';

  @override
  String get goalLaunchAssumeHelp =>
      'Na 10 minuten zonder antwoord zet de agent zijn aanname uiteen en gaat door, als de stopvoorwaarden dat toelaten.';

  @override
  String workFeedLimitParkOutcomeResumed(String provider, String time) {
    return 'Hervat om $time na de gebruikslimiet van $provider.';
  }

  @override
  String workFeedLimitParkOutcomeCancelled(String provider, String time) {
    return 'Geannuleerd om $time. Het is na de gebruikslimiet van $provider niet hervat.';
  }

  @override
  String workFeedLimitParkOutcomeExpired(String provider, String time) {
    return 'Verlopen om $time zonder hervatting na de gebruikslimiet van $provider.';
  }

  @override
  String workFeedLimitParkOutcomeSkipped(String provider, String time) {
    return 'Niet hervat na de gebruikslimiet van $provider ($time).';
  }

  @override
  String workFeedCommandRefusedNamed(String command) {
    return 'De opdracht /$command is geweigerd.';
  }

  @override
  String get improvementRefusalQueued =>
      'Een review van dit gesprek wacht al om te draaien.';

  @override
  String get workRefusalWakeQueueFull =>
      'Er wachten hier al te veel wekbeurten. Probeer het opnieuw zodra er een paar zijn gedraaid.';

  @override
  String workFeedCapRaised(String person, String oldCap, String newCap) {
    return '$person heeft de limiet van de run verhoogd van $oldCap naar $newCap.';
  }

  @override
  String get workFeedPersonUnknown => 'Een persoon';

  @override
  String workFeedApplyIncomplete(String skill) {
    return 'Een geaccepteerde wijziging aan de skill $skill kon niet worden afgerond, omdat de skill intussen is veranderd. Het voorstel is teruggedraaid.';
  }

  @override
  String get workFeedOpenImprovement => 'Verbetering openen';

  @override
  String heldSteeringLimitHeader(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count berichten vastgehouden bij de gebruikslimiet',
      one: '1 bericht vastgehouden bij de gebruikslimiet',
    );
    return '$_temp0';
  }

  @override
  String get heldSteeringLimitNote =>
      'Deze worden verstuurd wanneer de persoon voor wie de run werkt, hem hervat. Als hij niet binnen 7 dagen na de reset wordt hervat, worden ze voor die persoon vastgehouden.';

  @override
  String get wakeKindRuleFolded =>
      'Een latere gebeurtenis van dezelfde bewaking heeft zijn plaats ingenomen.';

  @override
  String goalCardWaitingNext(String time) {
    return 'Wacht op wat het heeft opgezet · kijkt weer om $time';
  }

  @override
  String raiseCapAtMost(String max) {
    return 'Voer maximaal $max in.';
  }

  @override
  String raiseCapNowAt(String cap) {
    return 'De limiet is nu $cap.';
  }

  @override
  String get scheduleWakeReasonSchedule => 'Gepland';

  @override
  String get scheduleWakeReasonWatch => 'Bewaking';

  @override
  String get scheduleWakeReasonLimitReset => 'Na een gebruikslimiet';

  @override
  String get scheduleWakeStatePending => 'Wacht';

  @override
  String get scheduleWakeStateHeld => 'Vastgehouden';

  @override
  String get scheduleWakeStateClaimed => 'Start';

  @override
  String get scheduleWakeStateDelivered => 'Afgeleverd';

  @override
  String get scheduleWakeStateSkipped => 'Overgeslagen';

  @override
  String get scheduleWakeStateExpired => 'Verlopen';

  @override
  String get scheduleWakeStateCancelled => 'Geannuleerd';

  @override
  String scheduleWakeLine(String reason, String state) {
    return '$reason · $state';
  }

  @override
  String scheduleWakeExit(int code) {
    return 'exitcode $code';
  }

  @override
  String scheduleWakeEvents(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count gebeurtenissen',
      one: '1 gebeurtenis',
    );
    return '$_temp0';
  }

  @override
  String get scheduleWakesNone => 'Nog geen wekbeurten.';

  @override
  String get scheduleWakesOlder => 'Oudere tonen';

  @override
  String get improvementCandidateStaged =>
      'De voorgestelde skill wordt opgeslagen als aparte revisie. Evalueren laat de actieve skill ongewijzigd; de skill verandert pas als het voorstel is geaccepteerd.';

  @override
  String goalNextWaitingFallback(String time) {
    return 'Het gaat verder zodra waar het op wacht binnenkomt, of kijkt om $time opnieuw als er niets komt.';
  }

  @override
  String get steeringRefusalHeldByLimit =>
      'Berichten die een pauze door de gebruikslimiet vasthoudt, kunnen tijdens het wachten niet met de hand worden verzonden.';

  @override
  String steeringRefusalHeldByLimitAt(String time) {
    return 'Berichten die een pauze door de gebruikslimiet vasthoudt, kunnen tijdens het wachten niet met de hand worden verzonden. De limiet wordt gereset om $time.';
  }

  @override
  String heldSteeringLimitResetsAt(String time) {
    return 'De limiet wordt gereset om $time. Deze worden verstuurd wanneer de persoon voor wie de run werkt, hem hervat.';
  }

  @override
  String heldSteeringFromPerson(String name) {
    return 'Van $name';
  }

  @override
  String get heldSteeringFromSomeoneElse => 'Van iemand anders';

  @override
  String get heldSteeringOnlyWriterSends =>
      'Alleen de persoon die een vastgehouden bericht heeft geschreven, kan het verzenden.';

  @override
  String get steeringRefusalNotYours =>
      'Deze vastgehouden berichten zijn van iemand anders. Alleen de persoon die er een schreef, kan het verzenden.';

  @override
  String improvementEvaluationSolved(
    int pairedRuns,
    int candidateSolved,
    int baselineSolved,
  ) {
    String _temp0 = intl.Intl.pluralLogic(
      pairedRuns,
      locale: localeName,
      other: 'In $pairedRuns gekoppelde runs',
      one: 'In 1 gekoppelde run',
    );
    return '$_temp0, de wijziging loste $candidateSolved op en de huidige skill loste $baselineSolved op.';
  }

  @override
  String improvementEvaluationWorse(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count taken deden het slechter met de wijziging.',
      one: '1 taak deed het slechter met de wijziging.',
    );
    return '$_temp0';
  }

  @override
  String improvementEvaluationCostlier(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count taken kostten meer met de wijziging.',
      one: '1 taak kostte meer met de wijziging.',
    );
    return '$_temp0';
  }

  @override
  String improvementEvaluationHarnessErrors(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count runs liepen op een harness-fout.',
      one: '1 run liep op een harness-fout.',
    );
    return '$_temp0';
  }

  @override
  String get improvementEvaluationIncomplete =>
      'De evaluatie is niet volledig uitgevoerd.';

  @override
  String workFeedLimitParkExpires(String time) {
    return 'Vervalt $time';
  }

  @override
  String workFeedSchedulePaused(String person, String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'unnamed':
          '$person heeft het schema voor de agent van dit gesprek gepauzeerd.',
      'other': '$person heeft het schema voor $agent gepauzeerd.',
    });
    return '$_temp0';
  }

  @override
  String get goalCardApproveNotYours =>
      'Alleen de persoon die de pipeline-run startte, kan het voltooien van dit doel goedkeuren.';

  @override
  String get goalCardObjective => 'De doelstelling';

  @override
  String scheduleSpentWithChain(String spent, String cap) {
    return '$spent van $cap, inclusief elk schema in de keten';
  }

  @override
  String get ccLoading => 'Laden';

  @override
  String get ccProgress => 'Voortgang';

  @override
  String get ccBreadcrumb => 'Broodkruimelpad';

  @override
  String get ccDialog => 'Dialoogvenster';

  @override
  String get ccResize => 'Formaat wijzigen';

  @override
  String ccUnverifiedLabel(String label) {
    return '$label (niet geverifieerd)';
  }

  @override
  String prRowSelect(String title) {
    return '$title selecteren';
  }

  @override
  String get prTableSelectAll => 'Alle pull requests selecteren';

  @override
  String get generalSectionWakes => 'Wekbeurten';

  @override
  String wakeHeaderChip(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count wekbeurten',
      one: '1 wekbeurt',
    );
    return '$_temp0';
  }

  @override
  String wakeHeaderChipHeld(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count vastgehouden',
      one: '1 vastgehouden',
    );
    return '$_temp0';
  }

  @override
  String wokeByLabel(String origin) {
    return 'Gewekt door $origin';
  }

  @override
  String turnFindingsSummary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bevindingen',
      one: '1 bevinding',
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
    return '$status door $actor';
  }

  @override
  String get documents => 'Documenten';

  @override
  String get documentsRecent => 'Recent';

  @override
  String get documentsMine => 'Mijn documenten';

  @override
  String get documentsSharedWithMe => 'Met mij gedeeld';

  @override
  String get documentsRecentlyDeleted => 'Recent verwijderd';

  @override
  String get documentsViewRecentlyDeleted => 'View recently deleted documents';

  @override
  String get documentsNewDocument => 'Nieuw document';

  @override
  String get documentsNewCanvas => 'Nieuw canvas';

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
  String get documentsPinned => 'Vastgezet';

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
  String get documentShare => 'Delen';

  @override
  String get documentShareMenu => 'Delen…';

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
  String get documentDelete => 'Verwijderen';

  @override
  String get documentRestore => 'Herstellen';

  @override
  String get documentDeletePermanently => 'Delete permanently';

  @override
  String get documentDeleteConfirmTitle => 'Delete document permanently?';

  @override
  String documentDeleteConfirmBody(String title) {
    return 'This permanently deletes \"$title\" and its revision history.';
  }

  @override
  String get documentEditorEdit => 'Bewerken';

  @override
  String get documentEditorSplit => 'Gesplitst';

  @override
  String get documentEditorPreview => 'Voorbeeld';

  @override
  String get documentSaving => 'Opslaan…';

  @override
  String get documentSaved => 'Opgeslagen';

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
  String get documentCanvasToolSelect => 'Selecteren';

  @override
  String get documentCanvasToolHand => 'Hand';

  @override
  String get documentCanvasToolDraw => 'Tekenen';

  @override
  String get documentCanvasToolEraser => 'Gum';

  @override
  String get documentCanvasToolArrow => 'Pijl';

  @override
  String get documentCanvasToolText => 'Tekst';

  @override
  String get documentCanvasToolRectangle => 'Rechthoek';

  @override
  String get documentCanvasToolEllipse => 'Ellips';

  @override
  String get documentCanvasToolDiamond => 'Ruit';

  @override
  String get documentCanvasToolLine => 'Lijn';

  @override
  String get documentCanvasToolLaser => 'Laseraanwijzer';

  @override
  String get documentCanvasToolFill => 'Vulling';

  @override
  String get documentCanvasToolEmbed => 'Insluiting';

  @override
  String documentCanvasFileTooLarge(String name, int megabytes) {
    return '$name is te groot. Een canvas accepteert bestanden tot $megabytes MB.';
  }

  @override
  String documentCanvasUploadsTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Uploaden van $count bestanden',
      one: 'Uploaden van $count bestand',
    );
    return '$_temp0';
  }

  @override
  String documentCanvasUploadsDoneTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bestanden geüpload',
      one: '$count bestand geüpload',
    );
    return '$_temp0';
  }

  @override
  String documentCanvasUploadProgress(String sent, String total) {
    return '$sent van $total';
  }

  @override
  String get documentCanvasUploadWaiting => 'Wachten';

  @override
  String get documentCanvasUploadPaused => 'Gepauzeerd';

  @override
  String get documentCanvasUploadPause => 'Upload pauzeren';

  @override
  String get documentCanvasUploadResume => 'Upload hervatten';

  @override
  String get documentCanvasUploadCancel => 'Upload annuleren';

  @override
  String get documentCanvasToolLock => 'Gereedschap actief houden na tekenen';

  @override
  String get documentCanvasMoreTools => 'Meer gereedschappen';

  @override
  String get documentCanvasMoreActions => 'Meer acties';

  @override
  String get documentCanvasStyle => 'Stijl';

  @override
  String get documentCanvasOrder => 'Volgorde';

  @override
  String get documentCanvasBringToFront => 'Naar voren brengen';

  @override
  String get documentCanvasBringForward => 'Eén laag omhoog';

  @override
  String get documentCanvasSendBackward => 'Eén laag omlaag';

  @override
  String get documentCanvasSendToBack => 'Naar achteren brengen';

  @override
  String get documentCanvasAlign => 'Uitlijnen';

  @override
  String get documentCanvasAlignLeft => 'Links uitlijnen';

  @override
  String get documentCanvasAlignCenterHorizontal => 'Horizontaal centreren';

  @override
  String get documentCanvasAlignRight => 'Rechts uitlijnen';

  @override
  String get documentCanvasAlignTop => 'Boven uitlijnen';

  @override
  String get documentCanvasAlignCenterVertical => 'Verticaal centreren';

  @override
  String get documentCanvasAlignBottom => 'Onder uitlijnen';

  @override
  String get documentCanvasDistributeHorizontal => 'Horizontaal verdelen';

  @override
  String get documentCanvasDistributeVertical => 'Verticaal verdelen';

  @override
  String get documentCanvasGroup => 'Groeperen';

  @override
  String get documentCanvasUngroup => 'Groepering opheffen';

  @override
  String get documentCanvasLink => 'Link';

  @override
  String get documentCanvasLock => 'Vergrendelen';

  @override
  String get documentCanvasUnlock => 'Ontgrendelen';

  @override
  String get documentCanvasStrokeColor => 'Lijnkleur';

  @override
  String get documentCanvasBackgroundColor => 'Achtergrondkleur';

  @override
  String get documentCanvasColorTransparent => 'Transparant';

  @override
  String get documentCanvasOpacity => 'Dekking';

  @override
  String get documentCanvasSolid => 'Effen';

  @override
  String get documentCanvasStrokeWidth => 'Lijndikte';

  @override
  String get documentCanvasWidthThin => 'Dun';

  @override
  String get documentCanvasWidthMedium => 'Gemiddeld';

  @override
  String get documentCanvasWidthBold => 'Dik';

  @override
  String get documentCanvasWidthExtraBold => 'Extra dik';

  @override
  String get documentCanvasStrokeStyle => 'Lijnstijl';

  @override
  String get documentCanvasStrokeDashed => 'Gestreept';

  @override
  String get documentCanvasStrokeDotted => 'Gestippeld';

  @override
  String get documentCanvasEdges => 'Hoeken';

  @override
  String get documentCanvasSharp => 'Scherp';

  @override
  String get documentCanvasRound => 'Rond';

  @override
  String get documentCanvasArrowType => 'Pijltype';

  @override
  String get documentCanvasArrowSharpElbow => 'Scherpe knik';

  @override
  String get documentCanvasArrowheadStart => 'Pijlpunt aan begin';

  @override
  String get documentCanvasArrowheadEnd => 'Pijlpunt aan einde';

  @override
  String get documentCanvasArrowheadNone => 'Geen';

  @override
  String get documentCanvasArrowheadBar => 'Streep';

  @override
  String get documentCanvasArrowheadDot => 'Stip';

  @override
  String get documentCanvasArrowheadTriangle => 'Driehoek';

  @override
  String get documentCanvasFont => 'Lettertype';

  @override
  String get documentCanvasFontNormal => 'Normaal';

  @override
  String get documentCanvasFontCode => 'Code';

  @override
  String get documentCanvasFontSize => 'Lettergrootte';

  @override
  String get documentCanvasSizeSmall => 'Klein';

  @override
  String get documentCanvasSizeMedium => 'Gemiddeld';

  @override
  String get documentCanvasSizeLarge => 'Groot';

  @override
  String get documentCanvasSizeExtraLarge => 'Extra groot';

  @override
  String get documentCanvasTextAlign => 'Tekstuitlijning';

  @override
  String get documentCanvasTextAlignCenter => 'Centreren';

  @override
  String get documentCanvasTextAlignMiddle => 'Midden';

  @override
  String get documentCanvasLinkEdit => 'Link bewerken';

  @override
  String get documentCanvasFindHint => 'Zoeken op canvas';

  @override
  String documentCanvasFindCount(int current, int total) {
    return '$current van $total';
  }

  @override
  String get documentCanvasFindNoResults => 'Geen resultaten';

  @override
  String get documentCanvasFindPrevious => 'Vorige treffer';

  @override
  String get documentCanvasFindNext => 'Volgende treffer';

  @override
  String get documentCanvasMinimap => 'Minimap';

  @override
  String get documentCanvasMinimapShow => 'Minimap tonen';

  @override
  String get documentCanvasMinimapHide => 'Minimap verbergen';

  @override
  String get documentCanvasExitZenMode => 'Zenmodus afsluiten';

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
  String get documentRoleOwner => 'Eigenaar';

  @override
  String get documentRoleEditor => 'Bewerker';

  @override
  String get documentRoleViewer => 'Kijker';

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
      'Dit document is ergens anders gewijzigd terwijl je aan het bewerken was. Kies welke versie je wilt bewaren.';

  @override
  String get documentConflictKeepMine => 'Mijn versie behouden';

  @override
  String get documentConflictLoadLatest => 'Nieuwste versie laden';

  @override
  String get documentSaveFailed => 'Niet opgeslagen';

  @override
  String documentBlockHeading(int level) {
    return 'Kop $level';
  }

  @override
  String get documentBlockCallout => 'Callout';

  @override
  String get documentImagesFileType => 'Afbeeldingen';

  @override
  String get documentIconFileText => 'Document';

  @override
  String get documentIconWorkflow => 'Flow';

  @override
  String get documentIconRocket => 'Launch';

  @override
  String get documentIconLayers => 'Architectuur';

  @override
  String get documentIconCode => 'Code';

  @override
  String get documentIconTerminal => 'Terminal';

  @override
  String get documentIconCpu => 'Rekenkracht';

  @override
  String get documentIconNetwork => 'Netwerk';

  @override
  String get documentIconBug => 'Bug';

  @override
  String get documentIconShield => 'Beveiliging';

  @override
  String get documentIconKeyRound => 'Sleutels';

  @override
  String get documentIconCompass => 'Roadmap';

  @override
  String get documentIconBookMarked => 'Handboek';

  @override
  String get documentIconNotebookText => 'Notities';

  @override
  String get documentIconLightbulb => 'Idee';

  @override
  String get documentIconSparkles => 'AI';

  @override
  String get documentIconBot => 'Agent';

  @override
  String get documentIconTarget => 'Doel';

  @override
  String get documentIconFlag => 'Mijlpaal';

  @override
  String get documentIconFlame => 'Hot';

  @override
  String get documentIconTrophy => 'Prestatie';

  @override
  String get documentIconUsers => 'Team';

  @override
  String get documentIconFolder => 'Collectie';

  @override
  String get documentIconGlobe => 'Openbaar';

  @override
  String get triggerEventReviewBecameStale => 'Review verouderd';

  @override
  String get triggerReviewBecameStaleHelp =>
      'Nieuwe commits hebben een actieve PR-review ongeldig gemaakt.';

  @override
  String get reviewSeverityCritical => 'Kritiek';

  @override
  String get reviewSeverityMajor => 'Groot';

  @override
  String get reviewSeverityMinor => 'Klein';

  @override
  String get reviewSeverityTrivial => 'Triviaal';

  @override
  String get reviewSeverityInfo => 'Info';

  @override
  String get reviewVerdictShip => 'Goedkeuren';

  @override
  String get reviewVerdictHold => 'Wachten';

  @override
  String get reviewVerdictBlock => 'Blokkeren';

  @override
  String get reviewSuggestedChange => 'Voorgestelde wijziging';

  @override
  String get reviewFilters => 'Filters';

  @override
  String get reviewClearFilters => 'Wissen';

  @override
  String get reviewFindingReply => 'Beantwoorden';

  @override
  String get settingsLabs => 'Labs';

  @override
  String get settingsLabsDescription =>
      'Functies die je kunt proberen voordat ze af zijn. Bij elke functie staat wat er met je werk gebeurt als die uit staat.';

  @override
  String get settingsLabsEmptyTitle => 'Er is nu niets om uit te proberen';

  @override
  String get settingsLabsEmptyDescription =>
      'Een functie die nog wordt getest, verschijnt hier met een eigen schakelaar. Alles in deze versie staat al voor iedereen aan.';

  @override
  String get settingsLabsStageAlpha => 'Alpha';

  @override
  String get settingsLabsStageBeta => 'Beta';

  @override
  String get settingsMaintenance => 'Onderhoud';

  @override
  String get settingsMaintenanceDescription =>
      'Diagnose en privacy, back-ups en de build die deze server gebruikt.';

  @override
  String settingsChangedCount(int count) {
    return '$count gewijzigd';
  }

  @override
  String get settingsRestoreDeviceDefaults => 'Apparaatstandaarden herstellen';

  @override
  String get settingsRestoreDeviceDefaultsTitle =>
      'Apparaatstandaarden herstellen?';

  @override
  String get settingsRestoreDeviceDefaultsConfirm => 'Standaarden herstellen';

  @override
  String get settingsRestoreDeviceDefaultsNothing =>
      'Alle instellingen hier staan al op hun standaard.';

  @override
  String get settingsDiagnosticsRestoreMessage =>
      'Sandboxing wordt weer ingeschakeld met de backend die automatisch wordt gekozen, de computer blijft wakker terwijl agents werken en logging wordt uitgeschakeld. Crashrapportage en het delen van diffs blijven zoals je ze hebt ingesteld. Alleen dit apparaat verandert.';

  @override
  String get desktopRestoreDefaultsMessage =>
      'Het pictogram in het systeemvak wordt weer getoond, het venster sluiten houdt de app actief en een start bij het inloggen opent het venster. Of de app bij het inloggen opent, verandert niet. Alleen dit apparaat verandert.';

  @override
  String get settingsDesktopAppOnly => 'Beschikbaar in de desktopapp.';

  @override
  String get settingsAudioOutputNeedsLibmpv =>
      'Installeer libmpv op deze computer en start de app opnieuw om te kiezen waar geluid wordt afgespeeld.';

  @override
  String get settingsUpdatesComeWithSite =>
      'De browser draait de versie die deze site aanbiedt, dus updates komen binnen wanneer de site wordt bijgewerkt.';

  @override
  String get newsfeedContentBlockingDesktopOnly =>
      'Contentblokkering werkt in de ingebouwde lezer van de desktopapp.';

  @override
  String get newsfeedReaderUnavailableHere =>
      'De ingebouwde lezer is hier niet beschikbaar. Artikelen worden in je browser geopend.';

  @override
  String get newsfeedFilterListsNeedBlocking =>
      'Schakel advertentie- en trackerblokkering in om filterlijsten te gebruiken.';

  @override
  String get newsfeedTrustedSitesNeedBlocking =>
      'Schakel advertentie- en trackerblokkering in om vertrouwde sites te kiezen.';

  @override
  String get notificationsOffSoundReason =>
      'Schakel meldingen in om een geluid te kiezen.';

  @override
  String get notificationsOffScheduleReason =>
      'Schakel meldingen in om in te stellen wanneer ze binnenkomen.';

  @override
  String get notificationsOffEventsReason =>
      'Schakel meldingen in om te kiezen welke gebeurtenissen je melden.';

  @override
  String notificationsMutedReposOfTotal(int muted, int total) {
    return '$muted van $total gedempt';
  }

  @override
  String get notificationsQuietHoursWindow => 'Uren';

  @override
  String get notificationsQuietHoursWindowHint =>
      'Begin- en eindtijd, in 24-uursnotatie.';

  @override
  String get settingsMembersInviteAdminOnly =>
      'Alleen een workspacebeheerder kan leden uitnodigen.';

  @override
  String get accountPoolNeedsSecondAccount =>
      'Voeg een tweede account toe om rotatie in te stellen.';

  @override
  String get settingsSandboxBackendNeedsSandboxing =>
      'Schakel sandboxing in om een backend te kiezen.';

  @override
  String get settingsPreviewSampleHeading => 'Pull request klaar voor review';

  @override
  String get settingsPreviewSampleBody =>
      'Twee agents hebben hun wijzigingen afgerond en elke controle is geslaagd.';

  @override
  String get settingsPreviewSampleCaption => 'Wachten op één reviewer';

  @override
  String get settingsSearchHint => 'Instellingen doorzoeken';

  @override
  String settingsSearchNoResults(String query) {
    return 'Geen instelling komt overeen met “$query”.';
  }

  @override
  String get settingsSearchClear => 'Zoekopdracht wissen';

  @override
  String get scmMenuPull => 'Pull';

  @override
  String get scmMenuPush => 'Push';

  @override
  String get scmMenuFetch => 'Fetch';

  @override
  String get scmMenuCommitStaged => 'Klaargezette wijzigingen committen';

  @override
  String get scmMenuCommitAll => 'Alle wijzigingen committen';

  @override
  String get scmMenuUndoLastCommit => 'Laatste commit ongedaan maken';

  @override
  String get scmMenuAmend => 'Commit wijzigen';

  @override
  String get scmMenuAmendStaged =>
      'Commit wijzigen met klaargezette wijzigingen';

  @override
  String get scmMenuAmendAll => 'Commit wijzigen met alle wijzigingen';

  @override
  String get scmMenuCopyPatch => 'Kopiëren als patch';

  @override
  String get scmMenuPullPush => 'Pull, push';

  @override
  String get scmMenuSync => 'Synchroniseren';

  @override
  String get scmMenuPullRebase => 'Pull (rebase)';

  @override
  String get scmMenuFetchPrune => 'Fetch (prune)';

  @override
  String get scmMenuBranch => 'Branch';

  @override
  String get scmMenuMerge => 'Mergen…';

  @override
  String get scmMenuRebase => 'Rebasen…';

  @override
  String get scmMenuCreate => 'Maken…';

  @override
  String get scmMenuRename => 'Naam wijzigen…';

  @override
  String get scmMenuDelete => 'Verwijderen…';

  @override
  String get scmMenuDeleteRemote => 'Extern verwijderen…';

  @override
  String get scmMenuStash => 'Stash';

  @override
  String get scmMenuStashUntracked => 'Stash (inclusief niet-gevolgde)';

  @override
  String get scmMenuStashStaged => 'Klaargezette wijzigingen stashen';

  @override
  String get scmMenuStashApplyLatest => 'Laatste toepassen';

  @override
  String get scmMenuStashApply => 'Toepassen…';

  @override
  String get scmMenuStashPopLatest => 'Laatste pop';

  @override
  String get scmMenuStashPop => 'Pop…';

  @override
  String get scmMenuStashDrop => 'Drop…';

  @override
  String get scmMenuStashDropAll => 'Alle droppen…';

  @override
  String get scmPickMergeBranch => 'Selecteer een branch om mee te mergen';

  @override
  String get scmPickRebaseBranch => 'Selecteer een branch om op te rebasen';

  @override
  String get scmRenameBranchTitle => 'Branch hernoemen';

  @override
  String get scmPickDeleteBranch => 'Selecteer een branch om te verwijderen';

  @override
  String get scmPickDeleteRemoteBranch =>
      'Selecteer een externe branch om te verwijderen';

  @override
  String get scmCreateTagTitle => 'Tag maken';

  @override
  String get scmTagName => 'Tagnaam';

  @override
  String get scmTagMessage => 'Bericht (optioneel)';

  @override
  String get scmPickDeleteTag => 'Selecteer een tag om te verwijderen';

  @override
  String get scmPickDeleteRemoteTag =>
      'Selecteer een tag om extern te verwijderen';

  @override
  String get scmPickStashApply => 'Selecteer een stash om toe te passen';

  @override
  String get scmPickStashPop => 'Selecteer een stash om te poppen';

  @override
  String get scmPickStashDrop => 'Selecteer een stash om te droppen';

  @override
  String get scmNoStashes => 'Geen stashes';

  @override
  String get scmNothingToPick => 'Niets om uit te kiezen';

  @override
  String get scmDeleteUnmergedTitle => 'Niet-gemergde branch verwijderen?';

  @override
  String scmDeleteUnmergedBody(String branch) {
    return '⁨$branch⁩ heeft commits die op geen enkele andere branch staan. Verwijderen verliest ze.';
  }

  @override
  String get scmDeleteRemoteBranchTitle => 'Branch op de remote verwijderen?';

  @override
  String scmDeleteRemoteBranchBody(String branch) {
    return '⁨$branch⁩ wordt voor iedereen van de remote verwijderd.';
  }

  @override
  String get scmDeleteRemoteTagTitle => 'Tag op de remote verwijderen?';

  @override
  String scmDeleteRemoteTagBody(String tag) {
    return '⁨$tag⁩ wordt voor iedereen van de remote verwijderd.';
  }

  @override
  String get scmDropStashTitle => 'Stash droppen?';

  @override
  String get scmDropStashBody => 'De wijzigingen in deze stash gaan verloren.';

  @override
  String get scmDropAllStashesTitle => 'Alle stashes droppen?';

  @override
  String get scmDropAllStashesBody =>
      'De wijzigingen in elke stash van deze checkout gaan verloren.';

  @override
  String get scmDrop => 'Droppen';

  @override
  String get scmPulled => 'Gepulld';

  @override
  String get scmUpToDate => 'Al up-to-date';

  @override
  String get scmPullFailed => 'Pull mislukt';

  @override
  String get scmFetched => 'Gefetcht';

  @override
  String get scmCommitUndone => 'Laatste commit ongedaan gemaakt';

  @override
  String scmMerged(String ref) {
    return 'Gemergd met ⁨$ref⁩';
  }

  @override
  String scmRebased(String ref) {
    return 'Gerebased op ⁨$ref⁩';
  }

  @override
  String scmBranchRenamed(String branch) {
    return 'Hernoemd naar ⁨$branch⁩';
  }

  @override
  String scmBranchDeleted(String branch) {
    return '⁨$branch⁩ verwijderd';
  }

  @override
  String scmRemoteBranchDeleted(String branch) {
    return '⁨$branch⁩ op de remote verwijderd';
  }

  @override
  String scmTagCreated(String tag) {
    return 'Tag ⁨$tag⁩ gemaakt';
  }

  @override
  String scmTagDeleted(String tag) {
    return 'Tag ⁨$tag⁩ verwijderd';
  }

  @override
  String scmRemoteTagDeleted(String tag) {
    return 'Tag ⁨$tag⁩ op de remote verwijderd';
  }

  @override
  String get scmStashed => 'Gestasht';

  @override
  String get scmStashApplied => 'Stash toegepast';

  @override
  String get scmStashDropped => 'Stash gedropt';

  @override
  String get scmStashesDropped => 'Alle stashes gedropt';

  @override
  String get scmStashConflict =>
      'Toegepast met conflicten. Los ze op in de bestanden. De stash is bewaard.';

  @override
  String get scmCommitMessageNeeded => 'Voer eerst een commitbericht in';

  @override
  String get scmNoPatch => 'Geen wijzigingen om te kopiëren';

  @override
  String get scmActionFailed => 'Git kon dat niet uitvoeren';

  @override
  String get scmRefusalNoWorktree =>
      'Deze space heeft geen checkout van de repository';

  @override
  String get scmRefusalDetached => 'Check eerst een branch uit';

  @override
  String get scmRefusalInvalidName => 'Die naam is niet geldig';

  @override
  String get scmRefusalUnknownRef => 'Het bestaat niet meer';

  @override
  String get scmRefusalExists => 'Die naam is al in gebruik';

  @override
  String get scmRefusalDirty => 'Commit of verwerp eerst wijzigingen';

  @override
  String get scmRefusalConflict =>
      'Dat zou een conflict geven, dus er is niets gewijzigd';

  @override
  String get scmRefusalNothingToUndo =>
      'Er is geen eerdere commit om naar terug te gaan';

  @override
  String get scmRefusalCurrentBranch => 'Wissel eerst naar een andere branch';

  @override
  String get scmRefusalNotMerged => 'De branch heeft niet-gemergde commits';

  @override
  String get scmRefusalDefaultBranch =>
      'De standaardbranch kan hier niet worden verwijderd';

  @override
  String get scmRefusalStackLayer => 'Deze branch is onderdeel van de stack';

  @override
  String get scmRefusalNothingToStash => 'Geen wijzigingen om te stashen';

  @override
  String get scmRefusalSharedStash =>
      'Stashes zijn niet beschikbaar in deze checkout';

  @override
  String get scmRefusalTooLarge =>
      'De wijzigingen zijn te groot om te kopiëren';
}
