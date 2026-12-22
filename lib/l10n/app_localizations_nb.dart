// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Norwegian Bokmål (`nb`).
class AppLocalizationsNb extends AppLocalizations {
  AppLocalizationsNb([String locale = 'nb']) : super(locale);

  @override
  String steeringForceSendFailed(String error) {
    return 'Kunne ikke sende det nå: $error';
  }

  @override
  String get questionAnswerNotDelivered =>
      'Svaret ditt ble ikke levert. Spørsmålet kan allerede være besvart, eller agenten har sluttet å vente.';

  @override
  String get succeeded => 'Lyktes';

  @override
  String agentRunRetryLabel(int number, String time) {
    return 'Prøv på nytt #$number · $time';
  }

  @override
  String agentRunStarting(String time) {
    return 'Starter · $time';
  }

  @override
  String get agentActivityFollowingLive => 'Følger live-aktivitet';

  @override
  String get agentActivityJumpToLatest => 'Hopp til siste';

  @override
  String get agentActivityLoadFailed =>
      'Kunne ikke laste aktiviteten for denne kjøringen';

  @override
  String get agentActivityNotRecorded =>
      'Ingen aktivitet ble registrert for denne kjøringen';

  @override
  String get agentActivityNotRecordedHint =>
      'Kjøringer som ble ferdige før aktivitetsopptak var slått på, har ingen tidslinje.';

  @override
  String get agentActivityRunUnavailable =>
      'Denne kjøringen er ikke lenger tilgjengelig';

  @override
  String agentActivitySubagentOf(String agent) {
    return 'Underagent av $agent';
  }

  @override
  String get agentActivityUnsupported =>
      'Aktivitetsopptak er ikke tilgjengelig på den tilkoblede serveren';

  @override
  String get agentActivityUnsupportedHint =>
      'Start appen på nytt slik at den henter den nyeste serverbyggingen.';

  @override
  String get agentActivityUnsupportedHintRemote =>
      'Oppdater den tilkoblede serveren og start cc_server-prosessen på nytt.';

  @override
  String get agentActivityWaiting => 'Venter på aktivitet…';

  @override
  String get created => 'Opprettet';

  @override
  String dictationStart(String shortcut) {
    return 'Start diktering ($shortcut)';
  }

  @override
  String dictationStop(String shortcut) {
    return 'Stopp diktering ($shortcut)';
  }

  @override
  String dictationHoldToTalkTooltip(String shortcut) {
    return 'Hold for å snakke ($shortcut)';
  }

  @override
  String get dictationReleaseToStop => 'Slipp for å stoppe';

  @override
  String get dictationFinalizing => 'Fullfører…';

  @override
  String get dictationListening => 'Lytter…';

  @override
  String get dictationUnavailable =>
      'Diktering trenger en stemmemodell på serververten. Sett opp én i stemmeinnstillingene.';

  @override
  String get dictationFailedToStart => 'Kunne ikke starte diktering';

  @override
  String get dictationHoldToTalkTitle => 'Hold for å snakke';

  @override
  String get dictationHoldToTalkDescription =>
      'Hold mikrofonknappen eller snarveien for å diktere, og slipp for å stoppe. Når det er av, trykk én gang for å starte og igjen for å stoppe.';

  @override
  String get focusConversation => 'Fokuser samtale';

  @override
  String get ideAgentActivity => 'Agentaktivitet';

  @override
  String get keybindingPushToTalk => 'Trykk for å snakke';

  @override
  String get agentPermissions => 'Agenttillatelser';

  @override
  String get agentPermissionsSettingsDescription =>
      'Bestem hva agenter kan gjøre selv, må spørre om først, eller aldri kan gjøre — per arbeidsområde eller område.';

  @override
  String get agentPermissionsMatrixDescription =>
      'Sett et vedtak for hver type effekt. Regler kaskader: område overstyrer arbeidsområde, som overstyrer modusforhåndsvalget. Den mest spesifikke regelen vinner.';

  @override
  String get guardrailLoading => 'Laster regler…';

  @override
  String get guardrailRulesLoadFailed => 'Kunne ikke laste tillatelsesreglene.';

  @override
  String get guardrailScopeWorkspace => 'Arbeidsområde';

  @override
  String get guardrailScopeSpace => 'Område';

  @override
  String get guardrailSelectSpace => 'Velg et område';

  @override
  String get guardrailNoSpaces => 'Ingen områder i dette arbeidsområdet ennå.';

  @override
  String get guardrailClassFileDelete => 'Slett en fil';

  @override
  String get guardrailClassFileWriteOutsideWorktree => 'Skriv utenfor worktree';

  @override
  String get guardrailClassGitCommit => 'Opprett en commit';

  @override
  String get guardrailClassGitPush => 'Push til en remote';

  @override
  String get guardrailClassPrCreate => 'Åpne en pull request';

  @override
  String get guardrailClassPrPublish =>
      'Oppdater eller slå sammen en pull request';

  @override
  String get guardrailClassVendorSyncWrite =>
      'Skriv til et eksternt oppfølgingssystem';

  @override
  String get guardrailClassNetworkEgress => 'Bruk nettverket';

  @override
  String get guardrailClassSecretAccess => 'Les en hemmelighet';

  @override
  String get guardrailClassPackageInstall => 'Installer en pakke';

  @override
  String get guardrailClassProcessSpawn => 'Kjør en prosess';

  @override
  String get guardrailClassWorkspaceMutation =>
      'Endre strukturen på arbeidsområdet';

  @override
  String get guardrailClassEnclosureControl =>
      'Styre et isolert miljø (stasjon)';

  @override
  String get navRigs => 'Stasjoner';

  @override
  String get rigsUnsupportedServer =>
      'Denne serveren kan ikke være vert for noen rig-overflater. Sjekk vertskravene for maskinen du vil bruke.';

  @override
  String get rigSurfaceComputer => 'Datamaskin';

  @override
  String get rigSurfaceBrowser => 'Nettleser';

  @override
  String get rigSurfaceAndroid => 'Android';

  @override
  String get rigSurfaceIosSimulator => 'iOS-simulator';

  @override
  String get rigSurfaceAppWindow => 'Appvindu';

  @override
  String rigSurfaceBrowserEngine(String engine) {
    return '$engine';
  }

  @override
  String rigBrowserEngineHint(String engine) {
    return 'En engangs-$engine, isolert fra maskinen din. Åpne en annen motor for å sammenligne samme side side om side.';
  }

  @override
  String get rigPhaseReady => 'Klar';

  @override
  String get rigPhaseStarting => 'Starter';

  @override
  String get rigPhaseParked => 'Parkert';

  @override
  String get rigPhaseClosing => 'Lukker';

  @override
  String get rigPhaseClosed => 'Lukket';

  @override
  String get rigPhaseFailed => 'Mislyktes';

  @override
  String get rigPhaseUnknown => 'Ukjent';

  @override
  String get rigNotAccelerated => 'Emulert';

  @override
  String get rigAudioListen => 'Lytt til maskinen';

  @override
  String get rigAudioMute => 'Demp maskinen';

  @override
  String get rigYouHaveControl => 'Du har kontroll';

  @override
  String get rigBackendAvailable => 'Tilgjengelig';

  @override
  String get rigBackendUnavailable => 'Utilgjengelig';

  @override
  String get rigEgressNotEnforced =>
      'Nettverket er ikke isolert på denne backend-en — den styrer tilkoblingen selv.';

  @override
  String get rigStartMachine => 'Start maskinen';

  @override
  String get rigStartHint =>
      'Starter en engangs-VM som du og agentene dine deler for denne samtalen. Den slettes når den lukkes, og ingenting i den rører datamaskinen din.';

  @override
  String get rigStartAndroidHint =>
      'Kobler til en Android-emulator som allerede kjører på serveren. Nettverkstilgangen er ikke isolert.';

  @override
  String get rigStartIosHint =>
      'Oppretter en midlertidig iOS-simulator på en macOS-server. Den slettes når testmiljøet lukkes; nettverkstilgangen er ikke isolert.';

  @override
  String get rigTechnicalDetails => 'Tekniske detaljer';

  @override
  String get rigStopMachine => 'Stopp maskinen';

  @override
  String get rigHomeButton => 'Hjem';

  @override
  String get rigRotateClockwise => 'Roter med klokken';

  @override
  String get rigRotateCounterclockwise => 'Roter mot klokken';

  @override
  String get rigTakeScreenshot => 'Ta et skjermbilde';

  @override
  String get rigScreenshotSaved => 'Skjermbildet er lagret';

  @override
  String rigScreenshotSaveFailed(String error) {
    return 'Kunne ikke lagre skjermbildet: $error';
  }

  @override
  String get rigSurfaceUnavailable =>
      'Denne serveren kan ikke kjøre denne typen maskin.';

  @override
  String get rigTabNeedsConversation =>
      'Åpne en samtale først — en maskin tilhører én, slik at du og agentene dine ser samme skjerm.';

  @override
  String get ideMenuSectionTools => 'Verktøy';

  @override
  String get ideMenuSectionMachines => 'Maskiner';

  @override
  String get ideMenuSectionReopen => 'Åpne på nytt';

  @override
  String get ideMenuSearchHint => 'Søk';

  @override
  String get ideMenuNoMatches => 'Ingen treff';

  @override
  String get rigMenuComputer => 'Datamaskin';

  @override
  String get rigMenuBrowser => 'Nettleser';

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
    return 'Lukk $name?';
  }

  @override
  String get ideCloseKeepBodyMachine =>
      'Maskinen fortsetter i bakgrunnen — åpne den når som helst fra sidestolpen. Slå den av i stedet for å frigjøre minnet nå.';

  @override
  String get ideCloseKeepBodyShell =>
      'Kommandoen fortsetter i bakgrunnen — åpne skallet når som helst fra sidestolpen. Avslutt den i stedet for å stoppe det den gjør nå.';

  @override
  String get ideCloseKeepBodyAgent =>
      'Agenten fortsetter i bakgrunnen — åpne samtalen når som helst fra sidestolpen. Stopp den i stedet for å avslutte kjøringen nå.';

  @override
  String get ideCloseKeepRunning => 'Fortsett å kjøre';

  @override
  String get ideCloseShutDownMachine => 'Slå av';

  @override
  String get ideCloseEndShell => 'Avslutt skall';

  @override
  String get ideCloseStopAgent => 'Stopp agent';

  @override
  String get rigsSettingsSubtitle =>
      'Hva denne serveren kan starte, basisbildene den trenger, og maskinene som kjører nå';

  @override
  String get rigsCapabilitiesTitle => 'Denne serveren';

  @override
  String get rigInstallIosAutomation => 'Installer bro for iOS-automatisering';

  @override
  String get rigInstallingIosAutomation =>
      'Installerer bro for iOS-automatisering…';

  @override
  String get rigIosAutomationInstalled =>
      'Bro for iOS-automatisering er installert';

  @override
  String get rigsImagesTitle => 'Basisbilder';

  @override
  String get rigsImagesHint =>
      'Hver stasjon starter fra ett av disse skrivebeskyttede bildene. Hver økt skriver til et engangs-overlay, så én stasjon kan aldri endre det den neste starter fra.';

  @override
  String get rigsRunningTitle => 'Kjører nå';

  @override
  String get rigsNoneRunning => 'Ingen maskiner kjører.';

  @override
  String get rigsCustomImagesTitle => 'Egne bilder (dette arbeidsområdet)';

  @override
  String get rigsCustomImagesHint =>
      'Pek Terminal (VM) eller Nettleser (VM) mot ditt eget bilde — utvid standardene med verktøyene prosjektet trenger, eller bruk et kompatibelt fra et register. Nye maskiner bruker det; kjørende beholder sitt. Se stasjonsveiledningen for hva et bilde må tilby.';

  @override
  String get rigsCustomTerminalImageLabel => 'Terminal (VM)-bilde';

  @override
  String get rigsCustomBrowserImageLabel => 'Nettleser (VM)-bilde';

  @override
  String get rigsCustomImagePlaceholder =>
      'f.eks. ghcr.io/acme/dev-shell:1.2 — la stå tomt for standard';

  @override
  String get rigsCustomImageInvalid =>
      'Skriv inn en registerreferanse som repo/name:tag. Lokale stier og arkiver er ikke tillatt.';

  @override
  String get rigsCustomImageSaved =>
      'Lagret. Nye maskiner starter med dette bildet; kjørende beholder sitt.';

  @override
  String get rigsEgressTitle => 'Nettleserutgang (dette arbeidsområdet)';

  @override
  String get rigsEgressHint =>
      'Ekstra verter den isolerte nettleseren kan nå — én per linje: en eksakt vert (api.example.com) eller et jokertegn for underdomener (*.example.com). Produktsiden er alltid tillatt. Nye maskiner får listen; kjørende beholder det de startet med.';

  @override
  String rigsEgressInvalid(String host) {
    return '«$host» er ikke en gyldig vertsoppføring.';
  }

  @override
  String get rigsEgressSaved =>
      'Lagret. Nye nettlesermaskiner tillater disse vertene; kjørende beholder sine.';

  @override
  String get rigImageInstalled => 'Installert';

  @override
  String get rigImageNotDownloaded => 'Ikke lastet ned';

  @override
  String get rigImageNotPublished => 'Ikke publisert';

  @override
  String get rigImageNotPublishedHint =>
      'Ingen bilde er publisert for dette ennå, så det er ingenting å laste ned. Importer et kompatibelt diskbilde for å slå det på.';

  @override
  String get rigImageDownload => 'Last ned';

  @override
  String get rigImageDownloading => 'Laster ned…';

  @override
  String get rigImageImport => 'Importer';

  @override
  String get rigImageImportMessage =>
      'Sti til et qcow2-diskbilde på serverens filsystem. Det kopieres inn i bildelageret, så filen kan flyttes etterpå.';

  @override
  String get rigConnectingStream => 'Kobler til stasjonen';

  @override
  String get rigStreamNotAllowed => 'Du har ikke tilgang til denne stasjonen.';

  @override
  String get rigStreamNotRunning => 'Denne stasjonen kjører ikke lenger.';

  @override
  String get rigStreamNeedsFfmpeg =>
      'Live-visning trenger ffmpeg på denne verten. Installer ffmpeg og åpne fanen på nytt.';

  @override
  String get rigStreamNeedsScreenCapture =>
      'Direktevisning krever skjermopptak. Gi det til Control Center i Systeminnstillinger og åpne fanen på nytt.';

  @override
  String get rigStreamEnded => 'Live-visningen ble avsluttet.';

  @override
  String get rigStreamFailed => 'Live-visningen kunne ikke åpnes.';

  @override
  String get rigStreamDisconnected => 'Ikke tilkoblet en server.';

  @override
  String rigDropSendingOne(String name) {
    return 'Kopierer «$name» inn i maskinen…';
  }

  @override
  String rigDropSendingMany(int count) {
    return 'Kopierer $count filer inn i maskinen…';
  }

  @override
  String get rigTerminalDropSending => 'Kopierer inn i maskinen…';

  @override
  String get rigTerminalPasteImage => 'Innlimt bilde lagret i maskinen';

  @override
  String get rigPortsTitle => 'Videresendte porter';

  @override
  String get rigPortsTooltip => 'Porter som er åpne inne i denne maskinen';

  @override
  String get rigPortsEmpty =>
      'Ingenting lytter ennå. Start en server i terminalen — en utviklerserver på port 3000 vises her.';

  @override
  String get rigPortsAdd => 'Legg til port';

  @override
  String get rigPortsAddHint => 'Gjestport som skal videresendes (f.eks. 3000)';

  @override
  String get rigPortsAutoForward => 'Videresend porter automatisk';

  @override
  String get rigPortsCopyUrl => 'Kopier lokal URL';

  @override
  String rigPortsCopiedUrl(String url) {
    return 'Kopierte $url';
  }

  @override
  String get rigPortsStopForward => 'Stopp videresending';

  @override
  String get rigPortsExposeLan => 'Del på lokalt nettverk';

  @override
  String get rigPortsLanPrivate => 'Bare lokalt';

  @override
  String get rigPortsLanShared => 'På nettverket';

  @override
  String get rigPortsSetDomain => 'Sett et nettleserdomene (.test)';

  @override
  String get rigPortsDomainHint =>
      'Domene for Nettleser (VM), f.eks. myapp.test — nås der, ikke på verten';

  @override
  String get rigPortsProcessUnknown => 'ukjent prosess';

  @override
  String get rigPortsInactive => 'lytter ikke';

  @override
  String get rigPortsTooltipHost => 'Porter åpne i denne terminalen';

  @override
  String get rigPortsEmptyHost =>
      'Ingenting lytter i denne terminalen ennå. Start en server, så vises den her.';

  @override
  String get rigPortsAddHintHost => 'Port å mappe (f.eks. 5173)';

  @override
  String get rigPortsLocalPortHint => 'Lokal port (valgfritt)';

  @override
  String rigPortsDestDesktop(int port) {
    return 'localhost:$port';
  }

  @override
  String rigPortsDestBrowser(int port) {
    return 'localhost:$port i nettleseren (VM)';
  }

  @override
  String get rigPortsDestBrowserUnreachable => 'nettleser (VM) ikke tilkoblet';

  @override
  String rigPortsDestAndroid(int port) {
    return 'localhost:$port på Android';
  }

  @override
  String get rigPortsDestAndroidUnreachable => 'Android ikke tilkoblet';

  @override
  String rigImagesMissing(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count basisbilder gjenstår å laste ned',
      one: '1 basisbilde gjenstår å laste ned',
    );
    return '$_temp0';
  }

  @override
  String get guardrailDecisionAllow => 'Tillat';

  @override
  String get guardrailDecisionPrompt => 'Spør først';

  @override
  String get guardrailDecisionDeny => 'Nekt';

  @override
  String get guardrailSourceThisScope => 'Dette omfanget';

  @override
  String get guardrailSourceDefault => 'Innebygd standard';

  @override
  String get guardrailSourcePreset => 'Modusforhåndsvalg';

  @override
  String get guardrailSourceInherited => 'Arvet';

  @override
  String get guardrailClearToInherited => 'Tilbakestill til arvet';

  @override
  String get guardrailWhatIf => 'Hva om?';

  @override
  String get guardrailWhatIfDescription =>
      'Se hvordan gjeldende regler ville løst en handling, med samme logikk som agentene kjører mot.';

  @override
  String get guardrailProbeActionLabel => 'Handling';

  @override
  String get guardrailProbeCommandLabel => 'Kommando (valgfritt)';

  @override
  String get guardrailProbeCommandHint => 'f.eks. git push origin main';

  @override
  String get guardrailProbeSpaceLabel => 'Område (valgfritt)';

  @override
  String get guardrailProbeNone => 'Ingen';

  @override
  String get guardrailProbeModeLabel => 'Modus';

  @override
  String get guardrailProbeResult => 'Resultat';

  @override
  String get guardrailProbeSource => 'Kilde:';

  @override
  String get guardrailAdapterHarness => 'Innebygd harness';

  @override
  String get guardrailAdapterClaudeCli => 'Claude CLI';

  @override
  String get obsStatCost => 'kostnad';

  @override
  String obsStatDelegatedCost(String amount) {
    return '+$amount delegert';
  }

  @override
  String get obsStatDuration => 'varighet';

  @override
  String get obsStatTokens => 'tokens';

  @override
  String get obsStatTools => 'verktøy';

  @override
  String get openAgentActivity => 'Åpne aktivitet';

  @override
  String get navCalendar => 'Kalender';

  @override
  String get serverConnection => 'Servertilkobling';

  @override
  String get serverModeLocal => 'Kjør i denne appen';

  @override
  String get serverModeLocalDescription =>
      'Control Center kjører sin egen server på denne maskinen og eier dataene dine lokalt.';

  @override
  String get serverRemoteUrl => 'Server-URL';

  @override
  String get serverRemoteDeviceId => 'Enhets-id';

  @override
  String get serverRemotePairingKey => 'Paringsnøkkel';

  @override
  String get serverRemotePairingKeyHint =>
      'Lim inn paringsnøkkelen fra den eksterne serveren';

  @override
  String get serverSetupInviteCode => 'Invitasjonskode';

  @override
  String get serverSetupInviteCodeHint =>
      'Lim inn en engangskode (la stå tomt for å bruke paringsnøkkel)';

  @override
  String get serverDiscoveryTooltip => 'Finn servere på nettverket ditt';

  @override
  String get serverDiscoveryTitle => 'Servere på nettverket ditt';

  @override
  String get serverDiscoverySearching => 'Søker etter servere…';

  @override
  String get serverDiscoveryEmpty =>
      'Ingen servere funnet. Sjekk at serveren kjører og at denne enheten kan nå den, og søk på nytt.';

  @override
  String get serverDiscoveryRefresh => 'Søk på nytt';

  @override
  String get serverListActive => 'Aktiv';

  @override
  String get serverListSwitch => 'Bytt';

  @override
  String get serverListAddTitle => 'Legg til server';

  @override
  String get serverListRemoveActiveHint =>
      'Bytt til en annen server før du fjerner denne.';

  @override
  String get serverSwitchFailedTitle => 'Kunne ikke bytte server';

  @override
  String get serverListInsecureBadge => 'Usikker';

  @override
  String get connectionPathLocal => 'Lokal';

  @override
  String get connectionPathLan => 'LAN';

  @override
  String get connectionPathTailnet => 'Tailnet';

  @override
  String get shutdownTitle => 'Avslutter';

  @override
  String get shutdownSubtitle => 'Lukker den lokale serveren';

  @override
  String get shutdownServiceApprovals => 'Godkjenninger';

  @override
  String get shutdownServiceBackgroundJobs => 'Bakgrunnsjobber';

  @override
  String get shutdownServiceScheduler => 'Jobbplanlegger';

  @override
  String get shutdownServiceCalendar => 'Kalendersynkronisering';

  @override
  String get shutdownServiceWeather => 'Vær';

  @override
  String get shutdownServiceSoundscape => 'Lydlandskap';

  @override
  String get shutdownServiceMeetings => 'Møter';

  @override
  String get shutdownServiceVoiceModels => 'Stemmemodeller';

  @override
  String get shutdownServiceNetworking => 'Nettverk';

  @override
  String get shutdownServicePresence => 'Tilstedeværelse';

  @override
  String get shutdownServiceDataSync => 'Datasynkronisering';

  @override
  String get shutdownServiceDeviceRelay => 'Enhetsrelé';

  @override
  String get shutdownServiceMcpConnections => 'MCP-tilkoblinger';

  @override
  String get shutdownServiceCodeEditors => 'Koderedigerere';

  @override
  String get serverSharingTitle => 'Del denne serveren';

  @override
  String get serverSharingDescription =>
      'Gjør denne serveren tilgjengelig fra de andre enhetene dine. Ingenting eksponeres offentlig med mindre du slår på en tunnel nedenfor. Paringsinvitasjoner tar med serverens gjeldende adresser automatisk — opprett dem under innstillinger for arbeidsområde.';

  @override
  String get serverSharingUnavailable =>
      'Delingskontroller er ikke tilgjengelige på denne serveren.';

  @override
  String get serverSharingMdnsLabel => 'LAN-oppdagelse';

  @override
  String get serverSharingMdnsOn =>
      'Annonserer denne serveren på det lokale nettverket (mDNS)';

  @override
  String get serverSharingMdnsOff =>
      'Annonserer ikke på det lokale nettverket (mDNS)';

  @override
  String get serverSharingTunnelLabel => 'Tunnel';

  @override
  String get serverSharingTunnelHelper =>
      'Å slå på en tunnel gjør denne serveren tilgjengelig fra internett. Offentlig eksponering er valgfritt og av som standard.';

  @override
  String get serverSharingProviderOff => 'Av';

  @override
  String get serverSharingProviderCloudflared => 'Cloudflared';

  @override
  String get serverSharingProviderNgrok => 'ngrok';

  @override
  String get serverSharingProviderTailscale => 'Tailscale';

  @override
  String get serverSharingPublicUrlLabel => 'Offentlig URL';

  @override
  String get serverSharingTunnelStarting => 'Starter tunnelen…';

  @override
  String serverSharingTunnelError(String error) {
    return 'Tunnelfeil: $error';
  }

  @override
  String get serverSharingTunnelUpNoUrl =>
      'Tunnelen er oppe. Nå den på det konfigurerte DNS-vertsnavnet.';

  @override
  String get serverSharingRelayLabel => 'Relé';

  @override
  String serverSharingRelayUsage(String amount) {
    return 'Reléert denne måneden: $amount';
  }

  @override
  String serverSharingRelaySessions(int count) {
    return 'Aktive reléøkter: $count';
  }

  @override
  String get serverSharingUpdateFailedTitle => 'Kunne ikke oppdatere deling';

  @override
  String get pairNewClient => 'Par en ny klient';

  @override
  String get pairClientNameHint => 'Gi klienten et navn (f.eks. Jobb-laptop)';

  @override
  String get pairClientTypeWeb => 'Nettleser';

  @override
  String get pairClientTypeDesktop => 'Skrivebordsapp';

  @override
  String get pairClientTypePhone => 'Telefon';

  @override
  String get pairAction => 'Par';

  @override
  String get revoke => 'Tilbakekall';

  @override
  String get pairCredentialsIntro =>
      'Koble den nye klienten med disse opplysningene, eller åpne lenken i den.';

  @override
  String get pairLinkLabel => 'Lenke';

  @override
  String get pairScanQr =>
      'Skann denne QR-koden med telefonens kamera for å pare den.';

  @override
  String get pairServerUnreachableTitle => 'Ikke tilgjengelig';

  @override
  String get pairServerUnreachable =>
      'Andre enheter kan ikke nå denne serveren direkte, så en ny klient kan ikke koble til. Sett serverens offentlige URL for å pare flere klienter.';

  @override
  String get serverSetupRunLocal => 'Kjør i denne appen';

  @override
  String get serverSetupConnect => 'Koble til';

  @override
  String get serverSetupInvalidUrl =>
      'Skriv inn en gyldig ws://- eller wss://-server-URL.';

  @override
  String get serverSetupCouldNotConnect => 'Kunne ikke koble til';

  @override
  String get serverSetupErrorUnreachable =>
      'Vi nådde ikke serveren. Sjekk at den kjører og at denne enheten kan nå den (samme nettverk eller relé).';

  @override
  String get serverSetupErrorIdentityMismatch =>
      'Serverens identitet samsvarer ikke med den som er lagret på denne enheten. Hvis serveren ble installert på nytt eller tilbakestilt, fjern den lagrede serveren og par på nytt.';

  @override
  String get serverSetupErrorAuthRejected =>
      'Serveren avviste denne enheten. Sjekk at paringsnøkkelen og enhets-id samsvarer med det serveren utstedte.';

  @override
  String get serverSetupErrorInviteRejected =>
      'Den invitasjonskoden er ugyldig eller har utløpt. Be om en ny.';

  @override
  String get serverSetupErrorGeneric =>
      'Noe gikk galt under tilkoblingen. Utvid de tekniske detaljene nedenfor for mer informasjon.';

  @override
  String get serverSetupErrorDetails => 'Tekniske detaljer';

  @override
  String get serverActivityTitle => 'Serveraktivitet';

  @override
  String get serverActivityStarting => 'Starter lokal server…';

  @override
  String get serverActivityConnecting => 'Kobler til serveren…';

  @override
  String get serverActivityStartFailed => 'Serveren kunne ikke starte';

  @override
  String get serverActivityDownloadFailed => 'Nedlastingen mislyktes';

  @override
  String get serverActivityStatusUnavailable => 'Kunne ikke lese modellstatus';

  @override
  String get serverActivityPreparingModel => 'Klargjør modell…';

  @override
  String get serverActivityPortInUse =>
      'Serverporten er allerede i bruk. Stopp den andre prosessen eller velg en annen port på serveren.';

  @override
  String get serverActivityStartFailedHint =>
      'Sjekk de tekniske detaljene, og prøv igjen fra serveroppsettet.';

  @override
  String calendarMoreEvents(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count til',
      one: '1 til',
    );
    return '$_temp0';
  }

  @override
  String calendarAllDayEventCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hendelser',
      one: '1 hendelse',
    );
    return '$_temp0';
  }

  @override
  String get calendarCollapseAllDay => 'Skjul heldagshendelser';

  @override
  String get calendarExpandAllDay => 'Vis heldagshendelser';

  @override
  String get calendarViewMonth => 'Måned';

  @override
  String get calendarViewWeek => 'Uke';

  @override
  String get calendarViewAgenda => 'Agenda';

  @override
  String get calendarConnectGoogle => 'Koble til Google Calendar';

  @override
  String get calendarConnectDescription =>
      'Synkroniser Google Calendar for å se hendelser her og få varsler før møter starter.';

  @override
  String get calendarDisconnect => 'Koble fra';

  @override
  String get calendarReconnect => 'Koble til på nytt';

  @override
  String get calendarEmptyNoEvents => 'Ingen hendelser i dette intervallet';

  @override
  String get calendarJoinMeet => 'Bli med i møte';

  @override
  String get calendarJoinAndRecord => 'Bli med og ta opp';

  @override
  String get calendarRecordFailed => 'Kunne ikke starte opptaket';

  @override
  String get calendarFromCalendar => 'Fra kalender';

  @override
  String get calendarLinkedMeeting => 'Tilknyttet møte';

  @override
  String get calendarToday => 'I dag';

  @override
  String get calendarAllDay => 'Hele dagen';

  @override
  String calendarWeekNumber(int number) {
    return 'Uke $number';
  }

  @override
  String get calendarPreviousPeriod => 'Forrige';

  @override
  String get calendarNextPeriod => 'Neste';

  @override
  String calendarLastSynced(String time) {
    return 'Synkronisert $time';
  }

  @override
  String get calendarNeverSynced => 'Ikke synkronisert ennå';

  @override
  String get calendarSyncing => 'Synkroniserer…';

  @override
  String get calendarViewDay => 'Dag';

  @override
  String get calendarShow => 'Vis';

  @override
  String get calendarHide => 'Skjul';

  @override
  String get calendarRsvpGoing => 'Kommer du?';

  @override
  String get calendarRsvpYes => 'Ja';

  @override
  String get calendarRsvpNo => 'Nei';

  @override
  String get calendarRsvpMaybe => 'Kanskje';

  @override
  String get calendarRsvpFailed => 'Kunne ikke oppdatere svaret ditt';

  @override
  String get calendarNewEvent => 'Ny hendelse';

  @override
  String get calendarComposerTitleHint => 'Legg til en tittel';

  @override
  String get calendarComposerStarts => 'Starter';

  @override
  String get calendarComposerEnds => 'Slutter';

  @override
  String get calendarComposerDate => 'Dato';

  @override
  String get calendarComposerEndDate => 'Siste dag';

  @override
  String get calendarComposerGuestsHint => 'Legg til gjester med e-post';

  @override
  String get calendarComposerMeet => 'Legg til en Google Meet-lenke';

  @override
  String get calendarComposerLocationHint => 'Legg til et sted';

  @override
  String get calendarComposerDescriptionHint => 'Legg til en beskrivelse';

  @override
  String get calendarComposerCalendar => 'Kalender';

  @override
  String get calendarComposerTitleRequired =>
      'Legg til en tittel for å lagre hendelsen';

  @override
  String get calendarComposerInvalidGuests =>
      'En av e-postadressene til gjestene er ugyldig';

  @override
  String get calendarComposerEndBeforeStart =>
      'Hendelsen må slutte etter at den starter';

  @override
  String get calendarComposerSaveFailed =>
      'Kunne ikke opprette hendelsen. Prøv igjen.';

  @override
  String get calendarComposerGuestsNotified =>
      'Gjester får en e-postinvitasjon fra Google.';

  @override
  String get calendarDeleteEvent => 'Slett hendelse';

  @override
  String calendarDeleteConfirmTitle(String title) {
    return 'Slette «$title»?';
  }

  @override
  String get calendarDeleteConfirmBody => 'Den fjernes fra Google Calendar.';

  @override
  String get calendarDeleteConfirmGuests =>
      'Den fjernes fra Google Calendar, og alle gjester får beskjed om at den er avlyst.';

  @override
  String get calendarDeleteConfirmInvite =>
      'Den fjernes bare fra kalenderen din. Arrangøren og de andre gjestene beholder den.';

  @override
  String get calendarDeleteConfirmRecurring =>
      'Bare denne forekomsten slettes; resten av serien beholdes.';

  @override
  String get calendarDeleteFailed => 'Kunne ikke slette hendelsen. Prøv igjen.';

  @override
  String get calendarMoveFailed =>
      'Kunne ikke flytte hendelsen. Den er tilbake der den var.';

  @override
  String get activityCreatedCalendarEvent => 'Opprettet en kalenderhendelse';

  @override
  String get activityMovedCalendarEvent => 'Flyttet en kalenderhendelse';

  @override
  String get activityDeletedCalendarEvent => 'Slettet en kalenderhendelse';

  @override
  String get calendarAddAccount => 'Legg til kalenderkonto';

  @override
  String get calendarSettingsTitle => 'Google Calendar';

  @override
  String get calendarSettingsDescription =>
      'Koble en Google-konto for å synkronisere hendelser inn i dette arbeidsområdet. Disse kalenderne er dine her.';

  @override
  String get calendarSyncNow => 'Synkroniser nå';

  @override
  String get calendarNoWorkspace => 'Velg et arbeidsområde for å se kalenderen';

  @override
  String get notificationMeetingStartsSoon => 'Møte starter snart';

  @override
  String get notifyMeetingStartsSoon =>
      'Når et kalendermøte er i ferd med å starte';

  @override
  String get notificationCalendarAuthExpiredTitle => 'Kalender koblet fra';

  @override
  String notificationCalendarAuthExpiredBody(String email) {
    return 'Koble til $email på nytt for å fortsette synkroniseringen';
  }

  @override
  String get notificationCalendarAuthExpiredBodyNoEmail =>
      'Koble til kalenderen på nytt for å fortsette synkroniseringen';

  @override
  String get notifyCalendarAuthExpired =>
      'Når en kalenderkonto må kobles til på nytt';

  @override
  String get notificationRigStatusChanged => 'Oppdateringer for isolert miljø';

  @override
  String get notifyRigStatusChanged =>
      'Når et isolert miljø overtas, tas tilbake eller feiler';

  @override
  String get notificationRigTakenOver => 'Isolert miljø overtatt';

  @override
  String get notificationRigTakenOverBody =>
      'En person styrer maskinen; agenten kan se, men ikke handle.';

  @override
  String get notificationRigReleased => 'Kontroll over isolert miljø sluppet';

  @override
  String get notificationRigReleasedBody => 'Agenten har maskinen tilbake.';

  @override
  String get notificationRigReclaimed => 'Isolert miljø tatt tilbake';

  @override
  String get notificationRigReclaimedBodyIdle =>
      'Den sto inaktiv, så maskinen ble lukket for å frigjøre minne.';

  @override
  String get notificationRigReclaimedBodyTtl =>
      'Den nådde tidsgrensen og ble lukket.';

  @override
  String get notificationRigFailed => 'Isolert miljø feilet';

  @override
  String get notificationRigFailedBody =>
      'Hypervisoren døde under den. Åpne maskinen på nytt for å fortsette.';

  @override
  String get calendarAlertLeadTime => 'Varslingsforvarsel';

  @override
  String get calendarAlertLeadTimeSubtitle =>
      'Hvor lenge før et møte du skal varsles';

  @override
  String calendarConnectedAs(String email) {
    return 'Tilkoblet som $email';
  }

  @override
  String calendarAttendeesCount(int count) {
    return '$count deltakere';
  }

  @override
  String get calendarEventLabel => 'Hendelse';

  @override
  String get calendarRecurring => 'Gjentakende hendelse';

  @override
  String get calendarGoogleMeet => 'Google Meet';

  @override
  String get calendarOrganizer => 'Arrangør';

  @override
  String get calendarYou => 'Deg';

  @override
  String get calendarShowFewer => 'Vis færre';

  @override
  String get calendarRsvpAwaiting => 'Venter';

  @override
  String calendarParticipantsCount(int count) {
    return '$count deltakere';
  }

  @override
  String calendarSeeAllParticipants(int count) {
    return 'Se alle $count deltakere';
  }

  @override
  String calendarRsvpCountYes(int count) {
    return '$count ja';
  }

  @override
  String calendarRsvpCountNo(int count) {
    return '$count nei';
  }

  @override
  String calendarRsvpCountMaybe(int count) {
    return '$count kanskje';
  }

  @override
  String calendarRsvpCountAwaiting(int count) {
    return '$count venter';
  }

  @override
  String calendarLeadMinutesOption(int count) {
    return '$count minutter';
  }

  @override
  String get openInEditorPrompt => 'Åpne i hvilken redigerer?';

  @override
  String openInIde(String editor) {
    return 'Åpne i $editor';
  }

  @override
  String failedToOpenInIde(String editor, String error) {
    return 'Kunne ikke åpne $editor: $error';
  }

  @override
  String get profileSearchHint => 'Søk i pull requests…';

  @override
  String get stopAgentRun => 'Stopp kjøring';

  @override
  String get stopAgentRunConfirm =>
      'Stoppe denne kjøringen? Pågående arbeid går tapt.';

  @override
  String get inProgress => 'Pågår';

  @override
  String get drafts => 'Utkast';

  @override
  String get sortOldest => 'Eldst';

  @override
  String get sortLargest => 'Størst';

  @override
  String get prFilterTooltip => 'Filter';

  @override
  String prFilterActiveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count aktive filtre',
      one: '1 aktivt filter',
    );
    return '$_temp0';
  }

  @override
  String get prFilterAddFilter => 'Legg til filter…';

  @override
  String get prFilterFieldHint => 'Filtrer…';

  @override
  String get prFilterCategoryStatus => 'Status';

  @override
  String get prFilterCategoryAuthor => 'Forfatter';

  @override
  String get prFilterCategoryReviewer => 'Reviewere';

  @override
  String get prFilterCategoryContent => 'Innhold';

  @override
  String get prFilterCategoryRepoOwner => 'Arkiveier';

  @override
  String get prFilterCategoryRepoName => 'Arkivnavn';

  @override
  String get prFilterCategoryOpenedDate => 'Åpnet dato';

  @override
  String get prFilterCategoryUpdatedDate => 'Oppdatert dato';

  @override
  String get prFilterQuickToReview => 'Rask å gjennomgå';

  @override
  String get prFilterClearAll => 'Fjern filtre';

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
      other: '$count alternativer som ikke matcher noen pull requests',
      one: '1 alternativ som ikke matcher noen pull requests',
    );
    return '$_temp0';
  }

  @override
  String get prFilterContentHint => 'Tittel eller brødtekst inneholder…';

  @override
  String get prFilterNoOptions => 'Ingen matchende alternativer';

  @override
  String get prFilterChipIs => 'er';

  @override
  String get prFilterChipIsAnyOf => 'er en av';

  @override
  String get prFilterChipContains => 'inneholder';

  @override
  String get prFilterChipSince => 'siden';

  @override
  String get prFilterAddFilterButton => 'Legg til filter';

  @override
  String prFilterClearCategory(String category) {
    return 'Fjern $category-filter';
  }

  @override
  String get prFilterCurrentUser => 'Gjeldende bruker';

  @override
  String get prStatusDraft => 'Utkast';

  @override
  String get prStatusOpen => 'Åpen';

  @override
  String get prStatusInReview => 'Til gjennomgang';

  @override
  String get prStatusChangesRequested => 'Endringer forespurt';

  @override
  String get prStatusApproved => 'Godkjent';

  @override
  String get prStatusMerged => 'Sammenslått';

  @override
  String get prStatusClosed => 'Lukket';

  @override
  String get prDateWindowDay => '1 dag siden';

  @override
  String get prDateWindowThreeDays => '3 dager siden';

  @override
  String get prDateWindowWeek => '1 uke siden';

  @override
  String get prDateWindowMonth => '1 måned siden';

  @override
  String get prDateWindowThreeMonths => '3 måneder siden';

  @override
  String get prDateWindowSixMonths => '6 måneder siden';

  @override
  String get prDateWindowYear => '1 år siden';

  @override
  String get prDisplayOptions => 'Visningsvalg';

  @override
  String get prDisplayGrouping => 'Gruppering';

  @override
  String get prDisplayOrdering => 'Sortering';

  @override
  String get prDisplayShowDrafts => 'Vis utkast';

  @override
  String get prDisplayMergedWindow => 'Sammenslått vindu';

  @override
  String get prDisplayMergedWindowDay => 'Siste dag';

  @override
  String get prDisplayMergedWindowWeek => 'Siste uke';

  @override
  String get prDisplayMergedWindowMonth => 'Siste måned';

  @override
  String get prDisplayProperties => 'Visningsegenskaper';

  @override
  String get prGroupingRepository => 'Arkiv';

  @override
  String get prGroupingAuthor => 'Forfatter';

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
  String get prPropertyUpdated => 'Oppdatert';

  @override
  String get prPropertyAuthor => 'Forfatter';

  @override
  String get prPropertyChecks => 'Sjekker';

  @override
  String get prPropertyDiff => 'Diff';

  @override
  String get prPropertyComments => 'Kommentarer';

  @override
  String get keybindingOpenFilterMenu => 'Åpne filtermeny';

  @override
  String countSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count valgt',
      one: '1 valgt',
    );
    return '$_temp0';
  }

  @override
  String get summary => 'Sammendrag';

  @override
  String get kbMove => 'flytt';

  @override
  String get kbSearch => 'søk';

  @override
  String get kbViewed => 'sett';

  @override
  String get kbCollapse => 'skjul';

  @override
  String get appearance => 'Utseende';

  @override
  String get appearanceSettingsDescription => 'Tema, språk og typografi.';

  @override
  String get notificationsSettingsDescription =>
      'Velg hvilke agent- og arbeidsområdehendelser som varsler deg.';

  @override
  String get advanced => 'Avansert';

  @override
  String get accounts => 'Kontoer';

  @override
  String get mcpServers => 'MCP-servere';

  @override
  String get remoteControlAndDevices => 'Fjernstyring og enheter';

  @override
  String get remoteControlAndDevicesSettingsDescription =>
      'Par telefoner og konfigurer fjernstyringsserveren.';

  @override
  String get voiceAndMeetingsSettingsDescription =>
      'Tale- og diariseringsmodellene denne serveren kjører.';

  @override
  String get needsSetupLabel => 'Trenger oppsett';

  @override
  String get collapseSidebar => 'Skjul sidestolpe';

  @override
  String get expandSidebar => 'Vis sidestolpe';

  @override
  String get filterSpacesHint => 'Filtrer områder';

  @override
  String noSpacesMatch(String query) {
    return 'Ingen områder matcher «$query»';
  }

  @override
  String get privacy => 'Personvern';

  @override
  String get sendDiffContentTitle => 'Send diff-innhold til AI-adapter';

  @override
  String get diffSharingOnSubtitle =>
      'Rå diff-linjer tas med i agentpromptene for dypere gjennomgang.';

  @override
  String get diffSharingOffSubtitle =>
      'Agenter bruker bare strukturert metadata (filstier, linjenumre, PR-beskrivelse); ingen rå kode forlater appen.';

  @override
  String get errorReportingTitle => 'Del krasjrapporter';

  @override
  String get errorReportingOnSubtitle =>
      'Krasj-, feil- og ytelsesdiagnostikk sendes for å hjelpe å rette feil.';

  @override
  String get errorReportingOffSubtitle =>
      'Diagnostikk er av. Ingen krasj- eller feilrapporter sendes.';

  @override
  String get onboardingDiagnosticsTitle =>
      'Hjelp til å forbedre Control Center';

  @override
  String get onboardingDiagnosticsSubtitle =>
      'Send krasj-, feil- og ytelsesdiagnostikk slik at vi kan rette problemer raskere. Du kan endre dette når som helst i Innstillinger → Personvern.';

  @override
  String get usageAnalyticsTitle => 'Del bruksanalyse';

  @override
  String get usageAnalyticsOnSubtitle =>
      'Alle klienter av denne serveren sender pseudonymiserte brukshendelser (skjermer, handlinger, antall). Aldri navn, meldingsinnhold, filstier eller e-postadresser.';

  @override
  String get usageAnalyticsOffSubtitle =>
      'Bruksanalyse er av. Ingen klienter av denne serveren sender brukshendelser.';

  @override
  String get usageAnalyticsManagedOnSubtitle =>
      'Klientene av denne serveren sender pseudonymiserte brukshendelser. Bare serveroperatøren kan endre dette.';

  @override
  String get usageAnalyticsManagedOffSubtitle =>
      'Bruksanalyse er av på denne serveren. Bare serveroperatøren kan endre dette.';

  @override
  String get onboardingUsageAnalyticsSubtitle =>
      'Send pseudonymiserte brukshendelser fra alle klienter av denne serveren slik at vi ser hvilke funksjoner som hjelper. Aldri navn, meldingsinnhold, filstier eller e-postadresser. Du kan endre dette når som helst i Innstillinger → Personvern.';

  @override
  String get blocked => 'Blokkert';

  @override
  String get idle => 'Inaktiv';

  @override
  String get noRunsYet => 'Ingen kjøringer ennå';

  @override
  String get copyPath => 'Kopier sti';

  @override
  String get copyRelativePath => 'Kopier relativ sti';

  @override
  String get nameRequired => 'Navn er påkrevd';

  @override
  String get import => 'Importer';

  @override
  String watchVideoOn(String provider) {
    return 'Se video på $provider';
  }

  @override
  String get branchTemplate => 'Mal for grenavn';

  @override
  String get branchTemplateDescription =>
      'Mønster for grenen som opprettes når en sak startes i et isolert worktree.';

  @override
  String branchTemplatePreview(String example) {
    return 'Eksempel: $example';
  }

  @override
  String get deletePipelineRun => 'Slett pipeline-kjøring';

  @override
  String deletePipelineRunConfirm(String pipeline) {
    return 'Slette denne kjøringen av «$pipeline»? Dette kan ikke angres.';
  }

  @override
  String errorDeletingPipelineRun(String error) {
    return 'Feil ved sletting av pipeline-kjøring: $error';
  }

  @override
  String get deleteTicket => 'Slett sak';

  @override
  String get ticketStartNeedsSpace => 'Ingen område å jobbe i';

  @override
  String get ticketStartWithAi => 'Start med KI';

  @override
  String get ticketOpenConversation => 'Åpne samtale';

  @override
  String get ticketStartNoModelTitle => 'Ingen standardmodell';

  @override
  String get ticketStartNoModelBody =>
      'Å starte en sak med KI bruker arbeidsområdets standardmodell, og ingen er satt. Velg en i Innstillinger, og start på nytt.';

  @override
  String get ticketStartOpenModels => 'Åpne modellinnstillinger';

  @override
  String deleteTicketConfirm(String title) {
    return 'Slette «$title»? Dette kan ikke angres.';
  }

  @override
  String errorDeletingTicket(String error) {
    return 'Feil ved sletting av sak: $error';
  }

  @override
  String deleteWorkspaceConfirm(String name) {
    return 'Slette «$name»? Tilknyttede arkiv på disk røres ikke.';
  }

  @override
  String errorDeletingWorkspace(String error) {
    return 'Feil ved sletting av arbeidsområde: $error';
  }

  @override
  String get indexCode => 'Indekser kode';

  @override
  String get indexNoGrammars => 'Kodegrammatikker er ikke installert';

  @override
  String get indexFailed => 'Indeksering mislyktes';

  @override
  String indexedSymbolsCount(int count) {
    return '$count symboler indeksert';
  }

  @override
  String get nodeConfigReducer => 'Reducer';

  @override
  String get nodeConfigReducerHelp =>
      'Hvordan slå sammen når denne utdatanøkkelen allerede har en verdi';

  @override
  String get nodeConfigTimeoutMs => 'Tidsavbrudd (ms)';

  @override
  String get nodeConfigRetryAttempts => 'Nye forsøk';

  @override
  String get nodeConfigContinueOnFail => 'Fortsett hvis dette steget feiler';

  @override
  String get nodeConfigOutputSchema => 'Utdataskjema (JSON)';

  @override
  String get nodeConfigOutputSchemaHelp =>
      'JSON Schema som stegoutputen må oppfylle';

  @override
  String get nodeConfigBackupRetentionDays =>
      'Slett sikkerhetskopier eldre enn (dager)';

  @override
  String get nodeConfigBackupRetentionDaysHelp =>
      'Bare kopier fra dette arbeidsområdet slettes. Oppgi et positivt antall dager.';

  @override
  String get diffLineDisplay => 'Lange linjer i diffs';

  @override
  String get diffLineDisplayDescription =>
      'Bryt lange linjer eller rull dem horisontalt';

  @override
  String get diffLineWrap => 'Bryt linjer';

  @override
  String get diffLineScroll => 'Rull horisontalt';

  @override
  String get actions => 'Handlinger';

  @override
  String get activate => 'Aktiver';

  @override
  String get activity => 'Aktivitet';

  @override
  String get activitySearchHint => 'Søk i aktivitet';

  @override
  String get activityNoMatches => 'Ingen aktivitet matcher filtrene dine';

  @override
  String activityPageRange(int start, int end, int total) {
    return '$start–$end av $total';
  }

  @override
  String get activityPreviousPage => 'Forrige side';

  @override
  String get activityNextPage => 'Neste side';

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
  String get activitySavedWorkspaceLogo => 'Lagret logoen for arbeidsområdet';

  @override
  String activityVerbCreated(String target) {
    return 'Opprettet $target';
  }

  @override
  String activityVerbUpdated(String target) {
    return 'Oppdaterte $target';
  }

  @override
  String activityVerbDeleted(String target) {
    return 'Slettet $target';
  }

  @override
  String activityVerbAdded(String target) {
    return 'La til $target';
  }

  @override
  String activityVerbRemoved(String target) {
    return 'Fjernet $target';
  }

  @override
  String activityVerbInvited(String target) {
    return 'Inviterte $target';
  }

  @override
  String activityVerbChanged(String target) {
    return 'Endret $target';
  }

  @override
  String activityVerbStarted(String target) {
    return 'Startet $target';
  }

  @override
  String activityVerbStopped(String target) {
    return 'Stoppet $target';
  }

  @override
  String activityVerbWrote(String target) {
    return 'Skrev $target';
  }

  @override
  String get activityTargetAgent => 'agent';

  @override
  String get activityTargetTicket => 'sak';

  @override
  String get activityTargetWorkspace => 'arbeidsområde';

  @override
  String get activityTargetRepository => 'arkiv';

  @override
  String get activityTargetMember => 'medlem';

  @override
  String get activityTargetInvite => 'invitasjon';

  @override
  String get activityTargetSpace => 'område';

  @override
  String get activityTargetMessage => 'melding';

  @override
  String get activityTargetCache => 'cache';

  @override
  String get activityTargetFile => 'fil';

  @override
  String get activityTargetPipeline => 'pipeline';

  @override
  String get activityTargetProvider => 'leverandør';

  @override
  String get activityTargetModel => 'modell';

  @override
  String get activityTargetSkill => 'ferdighet';

  @override
  String get activityTargetTodo => 'gjøremål';

  @override
  String get activityTargetMeeting => 'møte';

  @override
  String get activityTargetProject => 'prosjekt';

  @override
  String get activityTargetTeam => 'team';

  @override
  String get activityTargetDevice => 'enhet';

  @override
  String get activityTargetPreference => 'innstilling';

  @override
  String get activityTargetBudget => 'budsjett';

  @override
  String activityVerbApproved(String target) {
    return 'Godkjente $target';
  }

  @override
  String activityVerbArchived(String target) {
    return 'Arkiverte $target';
  }

  @override
  String activityVerbAssigned(String target) {
    return 'Tildelte $target';
  }

  @override
  String activityVerbBackedUp(String target) {
    return 'Tok sikkerhetskopi av $target';
  }

  @override
  String activityVerbCancelled(String target) {
    return 'Avbrøt $target';
  }

  @override
  String activityVerbCleared(String target) {
    return 'Tømte $target';
  }

  @override
  String activityVerbClosed(String target) {
    return 'Lukket $target';
  }

  @override
  String activityVerbCommitted(String target) {
    return 'Commitet $target';
  }

  @override
  String activityVerbCompacted(String target) {
    return 'Kompakterte $target';
  }

  @override
  String activityVerbCompleted(String target) {
    return 'Fullførte $target';
  }

  @override
  String activityVerbConnected(String target) {
    return 'Koblet til $target';
  }

  @override
  String activityVerbContinued(String target) {
    return 'Fortsatte $target';
  }

  @override
  String activityVerbDisconnected(String target) {
    return 'Koblet fra $target';
  }

  @override
  String activityVerbDispatched(String target) {
    return 'Dispatchert $target';
  }

  @override
  String activityVerbDrained(String target) {
    return 'Tømte $target';
  }

  @override
  String activityVerbEnrolled(String target) {
    return 'Registrerte $target';
  }

  @override
  String activityVerbEstimated(String target) {
    return 'Estimerte $target';
  }

  @override
  String activityVerbImported(String target) {
    return 'Importerte $target';
  }

  @override
  String activityVerbInstalled(String target) {
    return 'Installerte $target';
  }

  @override
  String activityVerbKilled(String target) {
    return 'Avsluttet $target';
  }

  @override
  String activityVerbMarked(String target) {
    return 'Merket $target';
  }

  @override
  String activityVerbMerged(String target) {
    return 'Slo sammen $target';
  }

  @override
  String activityVerbOpened(String target) {
    return 'Åpnet $target';
  }

  @override
  String activityVerbPaused(String target) {
    return 'Satte $target på pause';
  }

  @override
  String activityVerbPolled(String target) {
    return 'Pollerte $target';
  }

  @override
  String activityVerbPrepared(String target) {
    return 'Forberedte $target';
  }

  @override
  String activityVerbProcessed(String target) {
    return 'Behandlet $target';
  }

  @override
  String activityVerbPublished(String target) {
    return 'Publiserte $target';
  }

  @override
  String activityVerbRefined(String target) {
    return 'Forfinet $target';
  }

  @override
  String activityVerbRefreshed(String target) {
    return 'Oppfrisket $target';
  }

  @override
  String activityVerbRegistered(String target) {
    return 'Registrerte $target';
  }

  @override
  String activityVerbRenamed(String target) {
    return 'Endret navn på $target';
  }

  @override
  String activityVerbReordered(String target) {
    return 'Endret rekkefølge på $target';
  }

  @override
  String activityVerbResponded(String target) {
    return 'Svarte på $target';
  }

  @override
  String activityVerbRestored(String target) {
    return 'Gjenopprettet $target';
  }

  @override
  String activityVerbResumed(String target) {
    return 'Gjenopptok $target';
  }

  @override
  String activityVerbRetried(String target) {
    return 'Prøvde $target på nytt';
  }

  @override
  String activityVerbReverted(String target) {
    return 'Tilbakestilte $target';
  }

  @override
  String activityVerbReviewed(String target) {
    return 'Gjennomgikk $target';
  }

  @override
  String activityVerbRan(String target) {
    return 'Kjørte $target';
  }

  @override
  String activityVerbSelected(String target) {
    return 'Valgte $target';
  }

  @override
  String activityVerbSent(String target) {
    return 'Sendte $target';
  }

  @override
  String activityVerbStaged(String target) {
    return 'Staget $target';
  }

  @override
  String activityVerbSteered(String target) {
    return 'Styrte $target';
  }

  @override
  String activityVerbSubmitted(String target) {
    return 'Sendte inn $target';
  }

  @override
  String activityVerbSynced(String target) {
    return 'Synkroniserte $target';
  }

  @override
  String activityVerbToggled(String target) {
    return 'Vekslet $target';
  }

  @override
  String activityVerbUninstalled(String target) {
    return 'Avinstallerte $target';
  }

  @override
  String activityVerbUnstaged(String target) {
    return 'Fjernet $target fra stage';
  }

  @override
  String get activityTargetActionPolicy => 'handlingspolicy';

  @override
  String get activityTargetGoalRun => 'mål-kjøring';

  @override
  String get activityTargetRunLog => 'kjøringslogg';

  @override
  String get activityTargetWorkingMemory => 'arbeidsminne';

  @override
  String get activityTargetRoutingPolicy => 'rute-policy';

  @override
  String get activityTargetAutonomy => 'autonomi';

  @override
  String get activityTargetCalendar => 'kalender';

  @override
  String get activityTargetChecker => 'sjekker';

  @override
  String get activityTargetEditor => 'redigerer';

  @override
  String get activityTargetConfirmation => 'bekreftelse';

  @override
  String get activityTargetTunnel => 'tunnel';

  @override
  String get activityTargetConversation => 'samtale';

  @override
  String get activityTargetCredentials => 'påloggingsinformasjon';

  @override
  String get activityTargetDictation => 'diktering';

  @override
  String get activityTargetAgentRun => 'agentkjøring';

  @override
  String get activityTargetEvalSuite => 'eval-suite';

  @override
  String get activityTargetWorker => 'worker';

  @override
  String get activityTargetWorktree => 'worktree';

  @override
  String get activityTargetMcpServer => 'MCP-server';

  @override
  String get activityTargetMemoryAccessGrant => 'minnetilgang';

  @override
  String get activityTargetMemoryDomain => 'minnedomene';

  @override
  String get activityTargetMemoryFact => 'minnefaktum';

  @override
  String get activityTargetMemoryPolicy => 'minnepolicy';

  @override
  String get activityTargetFeed => 'strøm';

  @override
  String get activityTargetNote => 'notat';

  @override
  String get activityTargetPipelineRun => 'pipeline-kjøring';

  @override
  String get activityTargetPipelineTrigger => 'pipeline-utløser';

  @override
  String get activityTargetPlan => 'plan';

  @override
  String get activityTargetPullRequest => 'pull request';

  @override
  String get activityTargetReview => 'gjennomgang';

  @override
  String get activityTargetProcess => 'prosess';

  @override
  String get activityTargetProviderPolicy => 'leverandørpolicy';

  @override
  String get activityTargetReaction => 'reaksjon';

  @override
  String get activityTargetReviewSpace => 'gjennomgangsområde';

  @override
  String get activityTargetReviewStudio => 'gjennomgangsstudio';

  @override
  String get activityTargetServerData => 'serverdata';

  @override
  String get activityTargetSoundscape => 'lydlandskap';

  @override
  String get activityTargetSession => 'økt';

  @override
  String get activityTargetTerminal => 'terminal';

  @override
  String get activityTargetTicketLink => 'sakslenke';

  @override
  String get activityTargetTicketSync => 'sakssynkronisering';

  @override
  String get activityTargetProfile => 'profil';

  @override
  String get activityTargetVoiceProfile => 'stemmeprofil';

  @override
  String get activityTargetWeather => 'værmelding';

  @override
  String get activityTargetWorkProduct => 'arbeidsprodukt';

  @override
  String get activityChangedMemberRole => 'Endret en medlemsrolle';

  @override
  String get activityChangedMemberRepoAccess =>
      'Endret et medlems arkivtilgang';

  @override
  String get activityRefreshedWeather => 'Oppfrisket værmeldingen';

  @override
  String get activitySetWeatherLocation => 'Satte værstedet';

  @override
  String get activityClearedWeatherLocation => 'Fjernet værstedet';

  @override
  String get activityMarkedAllArticlesRead => 'Merket alle artikler som lest';

  @override
  String get activityMarkedArticleRead => 'Merket en artikkel som lest';

  @override
  String get activityUpdatedSavedArticle => 'Oppdaterte en lagret artikkel';

  @override
  String get activityTookOverSession => 'Tok over økten';

  @override
  String get activityHandedBackSession => 'Ga økten tilbake';

  @override
  String get activityCommittedAndPushed => 'Commitet og pushet';

  @override
  String get activityBackedUpServer => 'Tok sikkerhetskopi av serverdataene';

  @override
  String get activityRespondedToInvitation => 'Svarte på hendelsesinvitasjonen';

  @override
  String get activityDisconnectedCalendar => 'Koblet fra kalenderen';

  @override
  String get activityMarkedFileViewed => 'Merket en fil som sett';

  @override
  String get activityRespondedToApproval =>
      'Svarte på en godkjenningsforespørsel';

  @override
  String get activityChangedTunnel => 'Endret tunnelinnstillingen';

  @override
  String get activitySentMessageToAgent => 'Sendte en melding til agenten';

  @override
  String get activityOpenedReviewSpace => 'Åpnet gjennomgangsområdet';

  @override
  String get activityOpenedStandingConversation => 'Åpnet den stående samtalen';

  @override
  String get activityStartedRecording => 'Startet opptaket';

  @override
  String get activityStoppedRecording => 'Stoppet opptaket';

  @override
  String get activityToggledMcpServer => 'Vekslet MCP-serveren';

  @override
  String get activitySavedApiKey => 'Lagret en API-nøkkel';

  @override
  String get activityRemovedProviderCredential =>
      'Fjernet påloggingsinformasjon for en leverandør';

  @override
  String get activityUpdatedLinkedRepos => 'Oppdaterte de tilknyttede arkivene';

  @override
  String get activityUnlinkedRepo => 'Fjernet tilknytning til et arkiv';

  @override
  String get activityUpdatedActionItem => 'Oppdaterte et tiltak';

  @override
  String get activityAdoptedFirstModelPick =>
      'Valgte en modell som ble arbeidsområdets standard';

  @override
  String adRulesCount(int count) {
    return '$count annonseregler';
  }

  @override
  String get adapter => 'Adapter';

  @override
  String get adapters => 'Adaptere';

  @override
  String get adaptersAutoDetected =>
      'Automatisk oppdagede agentkjørere tilgjengelige på denne maskinen. Installer manglende CLI-verktøy for å slå på flere kjørere.';

  @override
  String get add => 'Legg til';

  @override
  String get addAComment => 'Legg til en kommentar';

  @override
  String get addAReaction => 'Legg til en reaksjon';

  @override
  String get addASuggestion => 'Legg til et forslag';

  @override
  String get addEmoji => 'Legg til emoji';

  @override
  String get addFeed => 'Legg til strøm';

  @override
  String get addressBarHint => 'Skriv inn en URL';

  @override
  String get addFromFile => 'Legg til fra fil';

  @override
  String get addGif => 'Legg til GIF';

  @override
  String get addLocalCheckoutDescription =>
      'Legg til en lokal utsjekking for å begynne å rette mot den fra dette arbeidsområdet.';

  @override
  String get addRepository => 'Legg til arkiv';

  @override
  String addSelectedRepositories(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Legg til $count arkiv',
      one: 'Legg til arkiv',
    );
    return '$_temp0';
  }

  @override
  String get addRepoBrowseIntro =>
      'Bla gjennom mappene på maskinen som kjører serveren, og velg git-utsjekkingene som skal registreres.';

  @override
  String get selectThisFolder => 'Velg denne mappen';

  @override
  String get deselectThisFolder => 'Fjern valg av denne mappen';

  @override
  String get goUp => 'Opp';

  @override
  String get noSubfoldersHere => 'Ingen undermapper her';

  @override
  String get notAGitRepository => 'Denne mappen er ikke et git-arkiv.';

  @override
  String get addToken => 'Legg til token';

  @override
  String get addWorkspace => 'Legg til arbeidsområde';

  @override
  String get addWorkspaceEllipsis => 'Legg til arbeidsområde…';

  @override
  String get added => 'Lagt til';

  @override
  String get addingEllipsis => 'Legger til…';

  @override
  String get agent => 'Agent';

  @override
  String conversationCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count samtaler',
      one: '1 samtale',
    );
    return '$_temp0';
  }

  @override
  String conversationChildrenRunning(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count jobber',
      one: '1 jobber',
    );
    return '$_temp0';
  }

  @override
  String get conversationShowChildren => 'Vis underordnede samtaler';

  @override
  String get conversationHideChildren => 'Skjul underordnede samtaler';

  @override
  String conversationTreeMenu(String title) {
    return 'Alternativer for $title';
  }

  @override
  String childConversationOpenParent(String parent) {
    return 'Åpne $parent';
  }

  @override
  String get childConversationParent => 'Overordnet samtale';

  @override
  String get childConversationClose => 'Lukk';

  @override
  String get childConversationTask => 'Oppgave';

  @override
  String get agentName => 'Agentnavn';

  @override
  String get agents => 'Agenter';

  @override
  String get usersMentionSection => 'Personer';

  @override
  String get ticketsMentionSection => 'Saker';

  @override
  String get pullRequestsMentionSection => 'Pull requests';

  @override
  String get meetingsMentionSection => 'Møter';

  @override
  String get entityRefTicketFallback => 'Sak';

  @override
  String get entityRefPrFallback => 'Pull request';

  @override
  String get entityRefMeetingFallback => 'Møte';

  @override
  String get aiReview => 'AI-gjennomgang';

  @override
  String get all => 'Alle';

  @override
  String get allCommits => 'Alle commits';

  @override
  String get allSources => 'Alle kilder';

  @override
  String get allow => 'Tillat';

  @override
  String get apiKeys => 'API-nøkler';

  @override
  String get appFont => 'App-skrift';

  @override
  String get appLogLevelDebugDescription =>
      'Legger til detaljerte spor — for utvikling.';

  @override
  String get appLogLevelDebugLabel => 'Debug';

  @override
  String get appLogLevelErrorDescription => 'Bare uventede feil og unntak.';

  @override
  String get appLogLevelErrorLabel => 'Error';

  @override
  String get appLogLevelInfoDescription =>
      'Legger til livssyklus- og statusmeldinger.';

  @override
  String get appLogLevelInfoLabel => 'Info';

  @override
  String get appLogLevelNoneDescription =>
      'Ingen konsollutdata i det hele tatt.';

  @override
  String get appLogLevelNoneLabel => 'Ingen';

  @override
  String get appLogLevelVerboseDescription =>
      'Alt. Svært støyende — bruk bare til feilsøking.';

  @override
  String get appLogLevelVerboseLabel => 'Verbose';

  @override
  String get appLogLevelWarningDescription =>
      'Legger til advarsler og gjenopprettbare problemer.';

  @override
  String get appLogLevelWarningLabel => 'Warning';

  @override
  String get appearanceLanguage => 'Utseende og språk';

  @override
  String get apply => 'Bruk';

  @override
  String get approve => 'Godkjenn';

  @override
  String get quickApprovePullRequest => 'Godkjenn denne pull requesten';

  @override
  String get githubBotAccount => 'Bot';

  @override
  String get agentApprovalRequired => 'Godkjenning kreves';

  @override
  String agentApprovalsMoreWaiting(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count til venter',
      one: '1 til venter',
    );
    return '$_temp0';
  }

  @override
  String get approved => 'Godkjent';

  @override
  String get articleNoun => 'Artikkel';

  @override
  String get articlesSubscribed => 'Artikler fra strømmene du abonnerer på.';

  @override
  String get askAi => 'Spør AI';

  @override
  String get askAiReviewDescription => 'Be AI om å gjennomgå denne PR-en';

  @override
  String get assignees => 'Tildelte';

  @override
  String get attachImage => 'Legg ved bilde';

  @override
  String get audioInput => 'Lydinngang';

  @override
  String get audioOutput => 'Lydutgang';

  @override
  String get authenticationToken => 'Autentiseringstoken';

  @override
  String get autoRecommended => 'Auto (anbefalt)';

  @override
  String get available => 'Tilgjengelig';

  @override
  String get back => 'Tilbake';

  @override
  String get backLabel => 'Tilbake';

  @override
  String get backend => 'Backend';

  @override
  String get blockAdsTrackers => 'Blokker annonser, sporere og infokapsler';

  @override
  String get blocking => 'Blokkerer';

  @override
  String get bookmarkLabel => 'Bokmerke';

  @override
  String get briefDescription => 'Kort beskrivelse';

  @override
  String get bugLabel => 'Feil';

  @override
  String get bundledDefaultsNeverUpdated =>
      'Medfølgende standarder — aldri oppdatert';

  @override
  String get cancel => 'Avbryt';

  @override
  String get cancelEdit => 'Avbryt redigering';

  @override
  String get categoryNavigation => 'Navigasjon';

  @override
  String get change => 'Endre';

  @override
  String get changesRequested => 'Endringer forespurt';

  @override
  String get spacesMentionSection => 'Områder';

  @override
  String get checkForUpdates => 'Se etter oppdateringer';

  @override
  String get checking => 'Sjekker';

  @override
  String get checkingEllipsis => 'Sjekker…';

  @override
  String get chooseAppFont => 'Velg app-skrift';

  @override
  String get chooseCodeFont => 'Velg kodeskift';

  @override
  String get clear => 'Tøm';

  @override
  String get clickToRetry => 'Klikk for å prøve på nytt';

  @override
  String get close => 'Lukk';

  @override
  String get closeEsc => 'Lukk (Esc)';

  @override
  String get closeReader => 'Lukk leser';

  @override
  String get closed => 'Lukket';

  @override
  String get codeFont => 'Kodeskift';

  @override
  String get codeFontLigatures => 'Kodeskift-ligaturer';

  @override
  String get codeFontLigaturesDescription =>
      'Vis programmeringsligaturer (=>, !=, ->) som sammenslåtte glyfer i kode og diffs';

  @override
  String get markdownTabSize => 'Tabulatorstørrelse';

  @override
  String get markdownTabSizeDescription =>
      'Mellomrom Tab-tasten rykker inn med når du skriver Markdown';

  @override
  String get collapse => 'Skjul';

  @override
  String get commandPalette => 'Kommandopalett';

  @override
  String get commandPaletteOrgMembers => 'Organisasjonsmedlemmer';

  @override
  String get commandPaletteBrowseTeam => 'Bla gjennom team';

  @override
  String get commandPaletteBrowseTeamDesc => 'Se alle organisasjonsmedlemmer';

  @override
  String get compactDone =>
      'Samtalen ble kompaktert. Tidligere historikk ble foldet inn i et sammendrag.';

  @override
  String get compactNothing =>
      'Ingenting å kompaktere ennå. Samtalen er fortsatt kort.';

  @override
  String get compactBusy =>
      'En agent jobber fortsatt. Kompakter når turen er ferdig.';

  @override
  String get compactUnavailable =>
      'Kompaktering er ikke tilgjengelig på denne serveren.';

  @override
  String get commandsMentionSection => 'Kommandoer';

  @override
  String get comment => 'Kommentar';

  @override
  String get commentOnThisFile => 'Kommenter denne filen';

  @override
  String get commented => 'Kommenterte';

  @override
  String get commits => 'Commits';

  @override
  String commitsShowingLatest(int loaded, int total) {
    return 'Viser de siste $loaded av $total commits';
  }

  @override
  String get prCloneProgressCloningTitle => 'Kloner arkiv';

  @override
  String prCloneProgressCloningSubtitle(int fileCount) {
    return 'Denne PR-en endrer $fileCount filer, som overskrider GitHubs API-grense. Kloner arkivet lokalt…';
  }

  @override
  String get prCloneProgressCloningSubtitleNoCount =>
      'Denne PR-en overskrider GitHubs API-filgrense. Kloner arkivet lokalt…';

  @override
  String get prCloneProgressFetchingTitle => 'Henter PR-refs';

  @override
  String get prCloneProgressFetchingSubtitle =>
      'Henter basegrenen og PR head-ref…';

  @override
  String get prCloneProgressComputingTitle => 'Beregner diff';

  @override
  String get prCloneProgressComputingSubtitle => 'Kjører git diff lokalt…';

  @override
  String get prCloneProgressErrorTitle => 'Kunne ikke laste diff';

  @override
  String get prCloneProgressErrorSubtitle =>
      'Det oppstod en feil under kloning eller beregning av diff. Prøv å oppdatere.';

  @override
  String prCloneProgressElapsed(String elapsed) {
    return 'Jobber fortsatt… $elapsed brukt';
  }

  @override
  String confidenceLabel(int percent) {
    return 'Sikkerhet: $percent %';
  }

  @override
  String get configuredLabel => 'Konfigurert.';

  @override
  String get confirmedBy => 'Bekreftet av';

  @override
  String get consensus => 'Konsensus';

  @override
  String get contentHint => 'Hva som skal huskes';

  @override
  String get contentLabel => 'Innhold';

  @override
  String get contentMarkdown => 'Innhold (Markdown)';

  @override
  String get continueLabel => 'Fortsett';

  @override
  String get conversationMode => 'Modus';

  @override
  String cookieRulesCount(int count) {
    return '$count infokapselregler';
  }

  @override
  String typeToConfirmPrompt(String value) {
    return 'Skriv $value for å bekrefte.';
  }

  @override
  String get copied => 'Kopiert!';

  @override
  String get copy => 'Kopier';

  @override
  String get copyAddress => 'Kopier adresse';

  @override
  String get copyBaseBranchTooltip => 'Kopier navn på basegren';

  @override
  String get copyHeadBranchTooltip => 'Kopier navn på head-gren';

  @override
  String couldNotListDevices(String error) {
    return 'Kunne ikke liste enheter: $error';
  }

  @override
  String get create => 'Opprett';

  @override
  String get createOrSelectWorkspace =>
      'Opprett eller velg et arbeidsområde før du legger til arkiv.';

  @override
  String get createPullRequest => 'Opprett pull request';

  @override
  String get createdByMe => 'Opprettet av meg';

  @override
  String get currentParticipants => 'Nåværende deltakere';

  @override
  String daysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dager siden',
      one: '1 dag siden',
    );
    return '$_temp0';
  }

  @override
  String get deactivate => 'Deaktiver';

  @override
  String get delete => 'Slett';

  @override
  String get deleteSpace => 'Slett område';

  @override
  String deleteConfirmName(String name) {
    return 'Slette «$name»?';
  }

  @override
  String get deleteFact => 'Slett faktum';

  @override
  String get deleteFeedBody =>
      'Dette fjerner strømmen og alle bufrede artikler. Bokmerkede artikler fra denne strømmen fjernes også.';

  @override
  String deleteFeedConfirm(String name) {
    return 'Slette «$name»?';
  }

  @override
  String get deletePolicy => 'Slett policy';

  @override
  String get deletePolicyConfirm =>
      'Slette denne policyen? Dette kan ikke angres.';

  @override
  String deleteTopicConfirm(String topic) {
    return 'Slette «$topic»? Dette kan ikke angres.';
  }

  @override
  String get deleteWorkspace => 'Slett arbeidsområde';

  @override
  String get deny => 'Nekt';

  @override
  String get detailsLabel => 'Detaljer';

  @override
  String get descriptionLabel => 'Beskrivelse';

  @override
  String detectedBackend(String label) {
    return 'Oppdaget: $label';
  }

  @override
  String get detectedRunners => 'Oppdagede kjørere';

  @override
  String get detectingInputDevices => 'Oppdager inngangsenheter…';

  @override
  String detectionFailed(String error) {
    return 'Oppdagelse mislyktes: $error';
  }

  @override
  String get disabled => 'Av';

  @override
  String get discover => 'Oppdag';

  @override
  String get dismissed => 'Avvist';

  @override
  String get domainHint => 'f.eks. api-performance';

  @override
  String get domainLabel => 'Domene';

  @override
  String get download => 'Last ned';

  @override
  String get downloadingLabel => 'Laster ned';

  @override
  String downloadingModel(int pct) {
    return 'Laster ned modell… $pct %';
  }

  @override
  String get draft => 'Utkast';

  @override
  String get draftLabel => 'Utkast';

  @override
  String get edit => 'Rediger';

  @override
  String get edited => 'redigert';

  @override
  String get editMessage => 'Rediger melding';

  @override
  String get revertToThere => 'Tilbakestill dit';

  @override
  String get sendAsNewMessage => 'Send som ny melding';

  @override
  String get editMessageChoiceBody =>
      'Tilbakestilling skjuler meldingene etter denne og ruller agentens filer tilbake. Du kan angre det. Å sende den som en ny melding lar samtalen stå.';

  @override
  String get deleteMessage => 'Slett melding';

  @override
  String get deleteMessageConfirm =>
      'Slette denne meldingen? Dette kan ikke angres.';

  @override
  String get messageDeleted => 'Melding slettet';

  @override
  String get searchInConversation => 'Søk i samtalen';

  @override
  String get searchMessagesHint => 'Søk i meldinger…';

  @override
  String get noMessagesFound => 'Ingen meldinger funnet';

  @override
  String get editFact => 'Rediger faktum';

  @override
  String get editPolicy => 'Rediger policy';

  @override
  String get editSuggestedCodeHint => 'Rediger foreslått kode…';

  @override
  String get editSuggestion => 'Rediger forslag';

  @override
  String get egArchitect => 'f.eks. architect';

  @override
  String get egControlCenter => 'f.eks. control-center';

  @override
  String get egPlatform => 'f.eks. Platform';

  @override
  String get egSamuelAlev => 'f.eks. SamuelAlev';

  @override
  String get egTheVerge => 'f.eks. The Verge';

  @override
  String embeddingInstallFailed(String error) {
    return 'Installasjon mislyktes: $error';
  }

  @override
  String get embeddingInstalled =>
      'Lokal innbyggingsmodell installert. Hybridsøk er slått på.';

  @override
  String get embeddingModel => 'Innbyggingsmodell (ONNX)';

  @override
  String get embeddingNotInstalled =>
      'Ikke installert. Søk faller tilbake til bare nøkkelord til den slås på.';

  @override
  String get embeddingRedownloadBody =>
      'De eksisterende modellfilene slettes og lastes ned på nytt. Semantisk søk er utilgjengelig til nedlastingen er ferdig.';

  @override
  String get embeddingRemoveBody =>
      'Semantisk søk slås av til du installerer det på nytt. Du kan installere det når som helst.';

  @override
  String get speakerDiarization => 'Talerdiarisering';

  @override
  String get diarizationModel => 'Diariseringsmodell';

  @override
  String get diarizationInstalled =>
      'Installert — navngir individuelle talere i møtetranskript';

  @override
  String get diarizationNotInstalled =>
      'Ikke installert — møtetalere skilles ikke';

  @override
  String diarizationInstallFailed(String error) {
    return 'Installasjon mislyktes: $error';
  }

  @override
  String get redownloadDiarizationModel =>
      'Last ned diariseringsmodell på nytt';

  @override
  String get diarizationRedownloadBody =>
      'Dette fjerner de nåværende diariseringsmodellene og laster dem ned på nytt.';

  @override
  String get removeDiarizationModel => 'Fjern diariseringsmodell';

  @override
  String get diarizationRemoveBody =>
      'Dette sletter diariseringsmodellene på enheten. Møtetranskript som allerede er produsert, påvirkes ikke.';

  @override
  String get enableNotifications => 'Slå på varslinger';

  @override
  String get enableSandboxing => 'Slå på sandkasse';

  @override
  String get enabled => 'På';

  @override
  String errorWithDetail(String error) {
    return 'Feil: $error';
  }

  @override
  String get expand => 'Utvid';

  @override
  String extractingModel(int pct) {
    return 'Pakker ut modell… $pct %';
  }

  @override
  String get fact => 'Faktum';

  @override
  String factCount(int count) {
    return '$count faktum';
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
  String get failed => 'Mislyktes';

  @override
  String get failedToLoad => 'Kunne ikke laste';

  @override
  String failedToLoadFeeds(String error) {
    return 'Kunne ikke laste strømmer: $error';
  }

  @override
  String get failedToLoadGifs => 'Kunne ikke laste GIF-er';

  @override
  String failedToLoadLogs(String error) {
    return 'Kunne ikke laste logger: $error';
  }

  @override
  String get failedToLoadRepos => 'Kunne ikke laste arkiv';

  @override
  String get failedToLoadWorkspaces => 'Kunne ikke laste arbeidsområder';

  @override
  String failedToStartAiReview(String error) {
    return 'Kunne ikke starte AI-gjennomgang: $error';
  }

  @override
  String get failedToStartMicTest => 'Kunne ikke starte mikrofontest.';

  @override
  String failedToSubmitReview(String error) {
    return 'Kunne ikke sende inn gjennomgang: $error';
  }

  @override
  String failedToUpload(String name, String error) {
    return 'Kunne ikke laste opp $name: $error';
  }

  @override
  String failedWithError(String error) {
    return 'Mislyktes: $error';
  }

  @override
  String get failure => 'Feil';

  @override
  String get feedAlreadyExists => 'En strøm med denne URL-en finnes allerede.';

  @override
  String get feedUrlExample => 'f.eks. https://example.com/feed.xml';

  @override
  String get feedUrlLabel => 'Strøm-URL';

  @override
  String feedsCount(int count) {
    return 'Strømmer ($count)';
  }

  @override
  String get filesChanged => 'Endrede filer';

  @override
  String filesCount(int count) {
    return '$count fil(er)';
  }

  @override
  String get filesMentionSection => 'Filer';

  @override
  String get filterFilesHint => 'Filtrer filer…';

  @override
  String get filterLists => 'Filterlister';

  @override
  String get filterSkillsPlaceholder => 'Filtrer ferdigheter…';

  @override
  String get finish => 'Fullfør';

  @override
  String get fix => 'Rett';

  @override
  String get forward => 'Fremover';

  @override
  String get general => 'Generelt';

  @override
  String get githubLink => 'GitHub-lenke';

  @override
  String get claudeStatusFetchFailed => 'Nådde ikke status.claude.com';

  @override
  String get claudeStatusOpenInBrowser => 'Åpne status.claude.com';

  @override
  String get githubStatusFetchFailed => 'Nådde ikke githubstatus.com';

  @override
  String get githubDegradedTitle => 'GitHub rapporterer problemer';

  @override
  String githubDegradedStatusLine(String status) {
    return 'GitHub-status: $status.';
  }

  @override
  String githubDegradedBody(String status) {
    return 'GitHub-status: $status. Pull request-data kan være utdaterte eller ufullstendige til det er gjenopprettet.';
  }

  @override
  String get githubStatusOpenInBrowser => 'Åpne githubstatus.com';

  @override
  String get githubStatusRefresh => 'Oppdater';

  @override
  String githubStatusUpdated(String time) {
    return 'Oppdatert $time';
  }

  @override
  String get kimiStatusFetchFailed => 'Nådde ikke status.moonshot.cn';

  @override
  String get kimiStatusOpenInBrowser => 'Åpne status.moonshot.cn';

  @override
  String get openaiStatusFetchFailed => 'Nådde ikke status.openai.com';

  @override
  String get openaiStatusOpenInBrowser => 'Åpne status.openai.com';

  @override
  String get serviceStatusMaintenance => 'Vedlikehold';

  @override
  String get serviceStatusMajorIssues => 'Alvorlige problemer';

  @override
  String get serviceStatusMinorIssues => 'Mindre problemer';

  @override
  String get serviceStatusOperational => 'Operativ';

  @override
  String get serviceStatusOutage => 'Avbrudd';

  @override
  String serviceStatusOverflowCount(int count) {
    return '$count+';
  }

  @override
  String get serviceStatusTitle => 'Tjenestestatus';

  @override
  String get serviceStatusUnknown => 'Ukjent';

  @override
  String lastChecked(String time) {
    return 'Sjekket $time';
  }

  @override
  String get lastCheckedRecently => 'Sjekket nylig';

  @override
  String get giveYourWorkAHome => 'Gi arbeidet ditt et hjem.';

  @override
  String get goBack => 'Gå tilbake';

  @override
  String get goForward => 'Gå fremover';

  @override
  String get googleFonts => 'Google fonts';

  @override
  String get high => 'Høy';

  @override
  String hoursAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count timer siden',
      one: '1 time siden',
    );
    return '$_temp0';
  }

  @override
  String get sidebarAgeNow => 'nå';

  @override
  String sidebarAgeMinutes(int count) {
    return '$count min';
  }

  @override
  String sidebarAgeHours(int count) {
    return '$count t';
  }

  @override
  String sidebarAgeDays(int count) {
    return '$count d';
  }

  @override
  String sidebarAgeMonths(int count) {
    return '$count md.';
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
  String get install => 'Installer';

  @override
  String installedVersion(String version) {
    return 'Installert $version';
  }

  @override
  String get invite => 'Inviter';

  @override
  String get isolateAgentExecution => 'Isoler agentkjøring.';

  @override
  String get justNow => 'Akkurat nå';

  @override
  String get keepSandboxing => 'Behold sandkasse';

  @override
  String get keybindingAddRepository => 'Legg til arkiv';

  @override
  String get keybindingCommandPalette => 'Kommandopalett';

  @override
  String get keybindingFocusSearch => 'Fokuser søk';

  @override
  String get keybindingNewWorkspace => 'Nytt arbeidsområde';

  @override
  String get keybindingNextArticle => 'Neste artikkel';

  @override
  String get keybindingNextSpace => 'Neste område';

  @override
  String get keybindingNextWorkspace => 'Neste arbeidsområde';

  @override
  String get keybindingOpenArticle => 'Åpne artikkel';

  @override
  String get keybindingOpenPr => 'Åpne PR';

  @override
  String get keybindingOpenSettings => 'Åpne innstillinger';

  @override
  String get keybindingOpenWorkspace => 'Åpne arbeidsområde';

  @override
  String get keybindingPreviousArticle => 'Forrige artikkel';

  @override
  String get keybindingPreviousSpace => 'Forrige område';

  @override
  String get keybindingPreviousWorkspace => 'Forrige arbeidsområde';

  @override
  String get keybindingRefresh => 'Oppdater';

  @override
  String get keybindingSendMessage => 'Send melding';

  @override
  String get keybindingToggleBookmark => 'Slå bokmerke av/på';

  @override
  String get keybindingToggleTheme => 'Bytt tema';

  @override
  String get keybindingToggleWorkspaceSwitcher =>
      'Slå arbeidsområdebytter av/på';

  @override
  String get keybindingWorkspace1 => 'Arbeidsområde 1';

  @override
  String get keybindingWorkspace2 => 'Arbeidsområde 2';

  @override
  String get keybindingWorkspace3 => 'Arbeidsområde 3';

  @override
  String get keybindingWorkspace4 => 'Arbeidsområde 4';

  @override
  String get keybindingWorkspace5 => 'Arbeidsområde 5';

  @override
  String get keybindingWorkspace6 => 'Arbeidsområde 6';

  @override
  String get keybindingWorkspace7 => 'Arbeidsområde 7';

  @override
  String get keybindingWorkspace8 => 'Arbeidsområde 8';

  @override
  String get keybindingWorkspace9 => 'Arbeidsområde 9';

  @override
  String get killRunning => 'Avslutt kjørende';

  @override
  String get languageSystem => 'System';

  @override
  String get leaveACommentEllipsis => 'Skriv en kommentar…';

  @override
  String get legendLabel => 'Forklaring';

  @override
  String get lessLabel => 'Mindre';

  @override
  String get letsPluginTools => 'La oss koble til verktøyene dine.';

  @override
  String get level => 'Nivå';

  @override
  String get loadingModels => 'Laster modeller…';

  @override
  String get logLevel => 'Loggnivå';

  @override
  String get logs => 'Logger';

  @override
  String get low => 'Lav';

  @override
  String get maintenance => 'Vedlikehold';

  @override
  String get manageParticipants => 'Administrer deltakere';

  @override
  String get manageWorkspaces => 'Administrer arbeidsområder';

  @override
  String get reorderWorkspace => 'Endre rekkefølge på arbeidsområde';

  @override
  String get matchOsAppearance => 'Følg OS-utseendet eller velg en fast modus.';

  @override
  String get mcpNotAvailableOnServer =>
      'MCP-serverstyring er ikke tilgjengelig på den tilkoblede serveren.';

  @override
  String get modelManagedOnServer =>
      'Denne modellen kjører på serververten og administreres der.';

  @override
  String get mcpServer => 'MCP-server';

  @override
  String get medium => 'Middels';

  @override
  String get memoryDataHint =>
      'Fakta og policyer vises her etter hvert som agenter jobber.';

  @override
  String get merge => 'Slå sammen';

  @override
  String get merged => 'Sammenslått';

  @override
  String get messagePlaceholder => 'Melding… (@ for å nevne, / for kommandoer)';

  @override
  String get runSettingsDialogTitle => 'Modell og resonneringsinnsats';

  @override
  String get runSettingsSearchHint => 'Søk etter modeller';

  @override
  String get runSettingsUseDefault => 'Bruk arbeidsområdets standard';

  @override
  String get runSettingsNoDefault =>
      'Ingen standard for arbeidsområdet er satt';

  @override
  String get runSettingsNoModels =>
      'Ingen modeller er tilgjengelige. Koble til en leverandør i Innstillinger.';

  @override
  String get runSettingsEffort => 'Resonneringsinnsats';

  @override
  String runSettingsEffortSemantics(String model) {
    return 'Resonneringsinnsats for $model';
  }

  @override
  String runSettingsModelRowSemantics(String model, String lane) {
    return '$model, $lane';
  }

  @override
  String get runSettingsChoose => 'Velg en modell';

  @override
  String get composerProviderSignInChip => 'Logg inn hos en leverandør';

  @override
  String get composerProviderMissingChip => 'Ingen modell tilgjengelig';

  @override
  String get composerProviderNoticeOwner =>
      'Ingen modell kan kjøre i dette arbeidsområdet ennå. Logg inn hos en modellleverandør for å chatte med en agent.';

  @override
  String get composerProviderNoticeMember =>
      'Ingen modell kan kjøre i dette arbeidsområdet ennå. Be serviceeieren logge inn hos en modellleverandør, så du kan chatte med en agent.';

  @override
  String get composerProviderNoticeAction => 'Åpne leverandører';

  @override
  String get composerProviderSendBlocked =>
      'Ingen modell kan kjøre i dette arbeidsområdet';

  @override
  String get composerModelsUnknownNotice =>
      'Listen over modeller dette arbeidsområdet kan kjøre, kunne ikke leses. Du kan fortsatt sende en melding.';

  @override
  String get composerProviderCheckAgain => 'Sjekk på nytt';

  @override
  String get runSettingsModelsUnreadable =>
      'Modelleverandørene kunne ikke leses akkurat nå, så ingen modell kan vises. Prøv igjen.';

  @override
  String runSettingsLanesUnread(String lanes) {
    return 'Kunne ikke lese modellene for $lanes.';
  }

  @override
  String runSettingsChipSemantics(String model) {
    return 'Modell: $model. Endre modell og resonneringsinnsats';
  }

  @override
  String runSettingsChipSemanticsEffort(String model, String effort) {
    return 'Modell: $model, resonneringsinnsats: $effort. Endre modell og resonneringsinnsats';
  }

  @override
  String runSettingsDefaultTooltip(String label) {
    return '$label (arbeidsområdets standard)';
  }

  @override
  String get refusalConversationArchived =>
      'Samtalen er arkivert. Gjenopprett den for å starte agenten igjen.';

  @override
  String get refusalSpaceArchived =>
      'Dette området er arkivert. Gjenopprett det for å starte agentene igjen.';

  @override
  String get runSettingsBecameWorkspaceDefault =>
      'Denne modellen er nå standard for arbeidsområdet. Endre den under Innstillinger → Arbeidsområde → Modeller.';

  @override
  String get childStateHeld => 'Holdt tilbake';

  @override
  String get childStateWaiting => 'Venter';

  @override
  String get runSettingsMissing => 'Velg først en modell for denne samtalen';

  @override
  String get refusalAgentDepthExceeded =>
      'En underordnet samtale på dette nivået kan ikke starte en annen.';

  @override
  String get refusalAgentRosterFull =>
      'Denne samtalen har så mange underordnede samtaler som den kan ha. Lukk en først.';

  @override
  String get refusalAgentMessageTooLong =>
      'Den meldingen er for lang til å sendes til en agent.';

  @override
  String get refusalAgentRateLimited =>
      'For mange meldinger til den agenten samtidig. Vent litt og prøv igjen.';

  @override
  String get refusalAgentReplyCycle => 'Agentene venter allerede på hverandre.';

  @override
  String get refusalAgentBadReply =>
      'Svaret samsvarer ikke med et åpent spørsmål.';

  @override
  String get refusalAgentQuestionAnswered =>
      'Spørsmålet har allerede fått svar.';

  @override
  String get refusalAgentTitleTaken =>
      'En annen underordnet samtale her har allerede den tittelen.';

  @override
  String get refusalAgentTitleInvalid =>
      'Tittelen på en underordnet samtale må være mellom 1 og 80 tegn og kan ikke være parent, all eller you.';

  @override
  String get refusalAgentUnknownTitle =>
      'Ingen underordnet samtale her har den tittelen.';

  @override
  String get refusalAgentChildClosed =>
      'Den underordnede samtalen er lukket og tar ikke imot flere meldinger.';

  @override
  String get refusalConversationNotChild =>
      'Bare en underordnet samtale kan stoppes eller lukkes på denne måten.';

  @override
  String get refusalConversationChildMode =>
      'Modusen til en underordnet samtale kan ikke endres.';

  @override
  String get refusalConversationChildTarget =>
      'En underordnet samtale kan ikke brukes her. Velg samtalen den tilhører.';

  @override
  String get refusalConversationChildArchive =>
      'En underordnet samtale arkiveres sammen med samtalen den tilhører. Lukk den i stedet.';

  @override
  String get refusalPlanAlreadyDecided =>
      'Denne planen er allerede godkjent, avvist eller erstattet.';

  @override
  String get refusalPipelineRunNotYours =>
      'Bare personen denne kjøringen handler for, kan endre den.';

  @override
  String refusalPipelineCapInvalid(String ceiling) {
    return 'Den nye kostnadsgrensen må være over den nåværende og over det som er brukt, og høyst $ceiling.';
  }

  @override
  String get refusalPipelineCapChanged =>
      'Noen hevet kostnadsgrensen først. Sjekk den nye grensen og prøv igjen.';

  @override
  String get refusalWorkspaceSettingReserved =>
      'Serveren styrer denne innstillingen; den kan ikke endres her.';

  @override
  String get refusalAgentTurnCeiling =>
      'Denne samtalen og dens underordnede samtaler har sendt så mange meldinger som én runde tillater. Prøv igjen når hovedsamtalens neste runde starter.';

  @override
  String get refusalAgentBusBusy =>
      'Denne samtalen og dens underordnede samtaler er opptatt. Prøv igjen om litt.';

  @override
  String get refusalRunSettingsUnavailable =>
      'Arbeidsområdet kan ikke lenger kjøre den modellen. Velg en annen modell og prøv igjen.';

  @override
  String get refusalRunSettingsDefaultUnavailable =>
      'Standardmodellen for arbeidsområdet kan ikke kjøre på denne serveren. Velg en modell for denne samtalen, eller endre standarden under Innstillinger → Arbeidsområde → Modeller.';

  @override
  String get refusalModelOverrideInvalid =>
      'Serveren kjenner ikke til den modellen. Velg en modell fra listen.';

  @override
  String get refusalWorkspaceBudgetInvalid =>
      'Budsjettet er ikke gyldig. Sjekk den månedlige grensen og varselgrensen.';

  @override
  String get refusalGoalCheckerUnavailable =>
      'Arbeidsområdet kan ikke kjøre den sjekkermodellen. Velg en annen sjekker.';

  @override
  String get refusalConversationChildFork =>
      'En underordnet samtale kan ikke forgrenes. Forgrén hovedsamtalen i stedet.';

  @override
  String get refusalApprovalAuthorityRequired =>
      'Bare personen agenten jobber for, eller en arbeidsområdeadministrator, kan svare på denne forespørselen.';

  @override
  String get refusalPersonAnswersEveryTime =>
      'Denne typen handling spør alltid. En regel kan ikke tillate den.';

  @override
  String raiseCapAtMaximum(String cap) {
    return '$cap er den høyeste kostnadsgrensen en kjøring kan ha.';
  }

  @override
  String get refusalTicketAlreadyStarted =>
      'Denne saken er allerede startet med AI.';

  @override
  String get refusalTicketClosed => 'En lukket sak kan ikke startes med AI.';

  @override
  String get refusalTicketSpaceMissing =>
      'Denne saken har ingen område å starte en samtale i.';

  @override
  String get navConversations => 'Områder';

  @override
  String get microphonePermissionDenied => 'Mikrofontillatelse avslått.';

  @override
  String minutesAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minutter siden',
      one: '1 minutt siden',
    );
    return '$_temp0';
  }

  @override
  String get modelLabel => 'Modell';

  @override
  String get modified => 'Endret';

  @override
  String monthsAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count måneder siden',
      one: '1 måned siden',
    );
    return '$_temp0';
  }

  @override
  String get moreLabel => 'Mer';

  @override
  String get mozillaUserAgent => 'Mozilla/5.0 …';

  @override
  String get name => 'Navn';

  @override
  String get nameAndUrlRequired => 'Navn og URL påkrevd';

  @override
  String get nameLabel => 'Navn';

  @override
  String nativeSandboxAvailable(String platform) {
    return 'Innebygd sandkasse er tilgjengelig på $platform.';
  }

  @override
  String get nativeSandboxNeedsInstall =>
      'Installasjon av innebygd sandkasse kreves';

  @override
  String get navObservability => 'Observabilitet';

  @override
  String get navSettings => 'Innstillinger';

  @override
  String get exitSettings => 'Gå ut av innstillinger';

  @override
  String networkBlockCount(int count) {
    return '$count nettverksblokker';
  }

  @override
  String get neutral => 'Nøytral';

  @override
  String get newCommitsPushed =>
      'Nye commits ble pushet — klikk for å laste inn diff på nytt';

  @override
  String get newsfeed => 'Nyhetsstrøm';

  @override
  String get newsfeedLabel => 'Nyhetsstrøm';

  @override
  String get newsfeedSettingsDescription =>
      'Administrer abonnerte strømmer og leserinnstillinger.';

  @override
  String get newsfeedSettingsTitle => 'Innstillinger for nyhetsstrøm';

  @override
  String get nextMatch => 'Neste treff (↵)';

  @override
  String get noActiveWorkspace =>
      'Ingen aktivt arbeidsområde eller arkiv valgt.';

  @override
  String get noActiveWorkspaceCreate => 'Ingen aktivt arbeidsområde';

  @override
  String get noActiveWorkspaceGithub =>
      'Ingen aktivt arbeidsområde med et GitHub-arkiv.';

  @override
  String get noArticlesYet => 'Ingen artikler ennå';

  @override
  String get noArticlesYetBody => 'Artikler fra strømmene dine vises her.';

  @override
  String get noExecutionLogsYet => 'Ingen kjørelogger ennå';

  @override
  String get noFacts => 'Ingen fakta ennå';

  @override
  String get noFeedsYet => 'Ingen strømmer ennå';

  @override
  String get noFileAnchor =>
      'Ingen filanker — kan ikke legge inn innlinjekommentar.';

  @override
  String get noFileChangesInScope => 'Ingen filendringer i dette omfanget';

  @override
  String get noGifsFound => 'Ingen GIF-er funnet';

  @override
  String get noInputDevicesDetected =>
      'Ingen inngangsenheter oppdaget — bruker systemstandard.';

  @override
  String get noMatchingFiles => 'Ingen matchende filer';

  @override
  String get noMatchingGoogleFonts => 'Ingen matchende Google Fonts.';

  @override
  String get noMemoryData => 'Ingen minnedata ennå';

  @override
  String get noMessagesYet => 'Ingen meldinger ennå';

  @override
  String get noOpenPullRequests => 'Ingen åpne pull requests';

  @override
  String get noPolicies => 'Ingen policyer ennå';

  @override
  String get noReposInWorkspaceYet => 'Ingen arkiv i dette arbeidsområdet ennå';

  @override
  String get noRunnersDetected =>
      'Ingen kjørere oppdaget ennå. Oppdater for å skanne på nytt.';

  @override
  String get noSavedArticles => 'Ingen lagrede artikler';

  @override
  String get noSavedArticlesBody => 'Artikler du lagrer vises her.';

  @override
  String get noSystemFonts => 'Ingen systemskrifter oppdaget.';

  @override
  String get noWorkingMemory => 'Ingen arbeidsminnenotater ennå.';

  @override
  String get notAvailable => 'Ikke tilgjengelig';

  @override
  String get notConfiguredLabel => 'Ikke konfigurert.';

  @override
  String get notFoundLabel => 'Ikke funnet';

  @override
  String get notes => 'Notater';

  @override
  String get notificationAgentFinished => 'Agent ferdig';

  @override
  String get notificationPrMentioned => 'Nevnt i pull request';

  @override
  String get notificationNewMessages => 'Nye meldinger';

  @override
  String get notificationPrMerged => 'PR sammenslått';

  @override
  String get notificationPrPublished => 'PR publisert';

  @override
  String get notificationReviewRequested => 'Gjennomgang forespurt';

  @override
  String get notifications => 'Varslinger';

  @override
  String get notifyAgentRunCompleted =>
      'Varsle når en agent fullfører en kjøring.';

  @override
  String get notifyPrMentioned => 'Varsle når du blir nevnt i en pull request.';

  @override
  String get notifyNewMessages => 'Varsle når du blir nevnt i et område.';

  @override
  String get notifyPrMerged => 'Varsle når en pull request slås sammen.';

  @override
  String get notifyPrPublished =>
      'Varsle når en agent publiserer en pull request.';

  @override
  String get notifyReviewRequested =>
      'Varsle når gjennomgangen din blir forespurt på en pull request.';

  @override
  String get notificationReviewStale => 'Gjennomgang utdatert';

  @override
  String get notifyReviewStale =>
      'Når nye commits lander på en pull request du allerede har gjennomgått';

  @override
  String get notificationPrMergeReadiness => 'Klar til sammenslåing';

  @override
  String get notifyPrMergeReadiness =>
      'Varsle når en pull request du har skrevet blir sammenslåbar, eller slutter å være det.';

  @override
  String get notificationPrReviewDecision => 'Gjennomgangsvedtak';

  @override
  String get notifyPrReviewDecision =>
      'Varsle når en reviewer godkjenner, ber om endringer eller får en godkjenning avvist.';

  @override
  String get notificationPrChecksStatus => 'Sjekker';

  @override
  String get notifyPrChecksStatus =>
      'Varsle når CI feiler på en pull request du har skrevet, og når den kommer seg.';

  @override
  String get notificationPrThreadActivity => 'Gjennomgangstråder';

  @override
  String get notifyPrThreadActivity =>
      'Varsle når noen svarer i eller løser en tråd du er i.';

  @override
  String get notificationPrReminder => 'Påminnelser for pull requests';

  @override
  String get notifyPrReminder =>
      'Varsle når en påminnelse du satte på en pull request forfaller.';

  @override
  String notificationPrReminderDue(String repo, int number) {
    return 'Påminnelse: $repo#$number';
  }

  @override
  String get notificationPrReadyToMerge => 'Klar til sammenslåing';

  @override
  String notificationPrReadyToMergeBody(String prTitle) {
    return '$prTitle har alt den trenger.';
  }

  @override
  String get notificationPrMergeBlocked => 'Ikke lenger sammenslåbar';

  @override
  String notificationPrMergeBlockedBodyConflicts(String prTitle) {
    return '$prTitle har konflikter mot basegrenen.';
  }

  @override
  String notificationPrMergeBlockedBodyBehind(String prTitle) {
    return '$prTitle ligger bak basegrenen.';
  }

  @override
  String notificationPrMergeBlockedBodyReviews(String prTitle) {
    return '$prTitle venter på en påkrevd gjennomgang.';
  }

  @override
  String notificationPrMergeBlockedBodyChanges(String prTitle) {
    return 'En reviewer ba om endringer på $prTitle.';
  }

  @override
  String notificationPrMergeBlockedBodyChecks(String prTitle) {
    return 'Sjekker feiler på $prTitle.';
  }

  @override
  String notificationPrMergeBlockedBodyOther(String prTitle) {
    return '$prTitle kan ikke lenger slås sammen.';
  }

  @override
  String get notificationPrApproved => 'Pull request godkjent';

  @override
  String notificationPrApprovedBodyBy(String login, String prTitle) {
    return '$login godkjente $prTitle';
  }

  @override
  String notificationPrApprovedBody(String prTitle) {
    return '$prTitle ble godkjent';
  }

  @override
  String notificationPrReviewersRemaining(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count reviewere som fortsatt skal svare',
      one: '1 reviewer som fortsatt skal svare',
      zero: 'ingen reviewere igjen',
    );
    return '$_temp0';
  }

  @override
  String get notificationPrChangesRequested => 'Endringer forespurt';

  @override
  String notificationPrChangesRequestedBodyBy(String login, String prTitle) {
    return '$login ba om endringer på $prTitle';
  }

  @override
  String notificationPrChangesRequestedBody(String prTitle) {
    return 'Det ble bedt om endringer på $prTitle';
  }

  @override
  String get notificationPrReviewDismissed => 'Godkjenning avvist';

  @override
  String notificationPrReviewDismissedBody(String prTitle) {
    return '$prTitle trenger gjennomgang på nytt.';
  }

  @override
  String get notificationPrChecksFailed => 'Sjekker feilet';

  @override
  String notificationPrChecksFailedBody(String checkName, String prTitle) {
    return '$checkName feilet på $prTitle';
  }

  @override
  String notificationPrChecksFailedBodyUnnamed(String prTitle) {
    return 'Sjekker feiler på $prTitle';
  }

  @override
  String get notificationPrChecksRecovered => 'Sjekker består';

  @override
  String notificationPrChecksRecoveredBody(String prTitle) {
    return '$prTitle er grønn igjen.';
  }

  @override
  String notificationPrMentionedInCommentBody(String login, String location) {
    return '$login nevnte deg i $location';
  }

  @override
  String get notificationPrThreadReplied => 'Nytt svar';

  @override
  String notificationPrThreadRepliedBody(String login, String location) {
    return '$login svarte i $location';
  }

  @override
  String get notificationPrThreadResolved => 'Tråd løst';

  @override
  String notificationPrThreadResolvedBody(String location) {
    return 'Tråden din i $location ble løst.';
  }

  @override
  String notificationPrThreadResolvedBodyInPr(
    String location,
    String pullRequest,
  ) {
    return 'Tråden din i $location i pull requesten $pullRequest ble løst.';
  }

  @override
  String get notificationGroupAgents => 'Agenter';

  @override
  String get notificationGroupPullRequests => 'Pull requests';

  @override
  String get notificationGroupMessages => 'Meldinger';

  @override
  String get notificationGroupTickets => 'Saker';

  @override
  String get notificationGroupCalendar => 'Kalender';

  @override
  String get notificationGroupMachines => 'Maskiner';

  @override
  String get notificationSectionSound => 'Lyd';

  @override
  String get notificationSectionSchedule => 'Tidsplan';

  @override
  String get notificationSectionEvents => 'Hendelser';

  @override
  String get notificationsMutedRepos => 'Dempede arkiv';

  @override
  String notificationsMutedReposCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count arkiv dempet',
      one: '1 arkiv dempet',
      zero: 'Ingen arkiv dempet',
    );
    return '$_temp0';
  }

  @override
  String get notificationsMuteRepo => 'Demp dette arkivet';

  @override
  String get onboardingLinuxDescription =>
      'Control Center kan bruke Linux-containere for å isolere agentkjøring.';

  @override
  String get onboardingMacosDescription =>
      'Control Center bruker innebygd sandkasse på macOS for å isolere agentkjøring.';

  @override
  String get onboardingUnsupportedDescription =>
      'Sandkasse er ikke tilgjengelig på denne plattformen. Agentkjøring skjer uten isolasjon.';

  @override
  String get openArticlesInApp => 'Åpne artikler i appen';

  @override
  String get openInBrowser => 'Åpne i nettleser';

  @override
  String get openedInYourBrowser => 'Åpnet i nettleseren din.';

  @override
  String get openLabel => 'Åpne';

  @override
  String get openOnGithub => 'Åpne på GitHub';

  @override
  String get openStatus => 'Åpen';

  @override
  String get otherLabel => 'Annet';

  @override
  String get ownerOrganization => 'Eier / organisasjon';

  @override
  String get p0 => 'P0';

  @override
  String get p1 => 'P1';

  @override
  String get p2 => 'P2';

  @override
  String get p3 => 'P3';

  @override
  String get passed => 'Bestått';

  @override
  String get pasteValueHere => 'Lim inn verdi her';

  @override
  String get policies => 'Policyer';

  @override
  String get policiesHint => 'Policyer vises her når agenter fremmer fakta.';

  @override
  String get policy => 'Policy';

  @override
  String get popular => 'Populært';

  @override
  String get port => 'Port';

  @override
  String get postingEllipsis => 'Sender…';

  @override
  String get prCommits => 'Commits';

  @override
  String get prMergedBody => 'En pull request ble slått sammen';

  @override
  String get prMoreActions => 'Flere handlinger';

  @override
  String get prMenuOpenIn => 'Åpne i';

  @override
  String get prMenuCopyPrompt => 'Som prompt';

  @override
  String get prMenuCopyNumber => 'Pull request-nummer';

  @override
  String get prMenuCopyAppLink => 'Lenke til appen';

  @override
  String get prMenuCopyTitleLink => 'Tittel som Markdown-lenke';

  @override
  String get prMenuCopyBranch => 'Grennavn';

  @override
  String get prMenuCopyCheckout => 'Checkout-kommando';

  @override
  String prMenuCopyForgeUrl(String forge) {
    return '$forge-URL';
  }

  @override
  String get prMenuRemindMe => 'Påminn meg';

  @override
  String prReminderFieldHint(String clock, String days, String weeks) {
    return 'Prøv: $clock, $days, $weeks…';
  }

  @override
  String get prReminderInAnHour => 'Om en time';

  @override
  String get prReminderInThreeHours => 'Om 3 timer';

  @override
  String get prReminderTomorrow => 'I morgen';

  @override
  String get prReminderNextWeek => 'Neste uke';

  @override
  String get prReminderNextMonth => 'Om en måned';

  @override
  String prReminderAt(String time) {
    return 'Påminn meg $time';
  }

  @override
  String prReminderUnparsed(String clock, String days) {
    return 'Skriv et tidspunkt, for eksempel $clock eller $days';
  }

  @override
  String get prReminderExampleClock => '16:00';

  @override
  String get prReminderExampleDays => '2 dager';

  @override
  String get prReminderExampleWeeks => 'om 5 uker';

  @override
  String get prReminderInputRelativeMarkers => 'om|etter';

  @override
  String get prReminderInputMinutes => 'min|minutt|minutter|m';

  @override
  String get prReminderInputHours => 't|tim|time|timer|h';

  @override
  String get prReminderInputDays => 'd|dag|dager';

  @override
  String get prReminderInputWeeks => 'u|uke|uker';

  @override
  String get prReminderInputMonths => 'mnd|måned|måneder';

  @override
  String get prReminderInputOne => 'en|ei|ett|én';

  @override
  String get prReminderInputToday => 'i dag|idag';

  @override
  String get prReminderInputTomorrow => 'i morgen|imorgen|i morra';

  @override
  String get prReminderInputNextWeek => 'neste uke|neste u';

  @override
  String get prReminderInputWeekdayLeadIns => 'neste|på';

  @override
  String get prReminderInputAt => 'kl|klokka|klokken';

  @override
  String get prReminderInputClockMarkers => '-';

  @override
  String get prReminderInputNoon => 'middag|midt på dagen';

  @override
  String get prReminderInputMidnight => 'midnatt';

  @override
  String get prReminderInputMorning => 'om morgenen|på morgenen';

  @override
  String get prReminderInputAfternoon =>
      'ettermiddag|om ettermiddagen|på ettermiddagen';

  @override
  String get prReminderInputEvening =>
      'kveld|kvelden|om kvelden|på kvelden|i kveld|ikveld';

  @override
  String prReminderSetFor(String time) {
    return 'Påminnelse satt til $time';
  }

  @override
  String get prReminderCancel => 'Avbryt påminnelse';

  @override
  String get prReminderCancelled => 'Påminnelsen er avbrutt';

  @override
  String prReminderFailed(String error) {
    return 'Kunne ikke lagre påminnelsen: $error';
  }

  @override
  String get prTitle => 'PR-tittel';

  @override
  String get reviewCommentHint =>
      'Klikk godkjenn, eller legg til en kommentar eller reaksjon om du har mer på hjertet…';

  @override
  String get nothingToPreview => 'Ingenting å forhåndsvise';

  @override
  String get previousMatch => 'Forrige treff (⇧↵)';

  @override
  String get priorityReviewsDescription =>
      'Prioriterte gjennomganger og arkivoversikt.';

  @override
  String get prsCreated => 'PR-er opprettet';

  @override
  String get prsMerged => 'PR-er sammenslått';

  @override
  String get publishToGithub => 'Publiser til GitHub';

  @override
  String get published => 'Publisert';

  @override
  String get pullRequestApproved => 'Pull request godkjent';

  @override
  String get pullRequests => 'Pull requests';

  @override
  String get questionLabel => 'Spørsmål';

  @override
  String get queued => 'I kø';

  @override
  String get react => 'Reager';

  @override
  String get readerPreferences => 'Leserinnstillinger';

  @override
  String get reasoningEffort => 'Resonneringsinnsats';

  @override
  String get recommendLabel => 'Anbefal';

  @override
  String recordingFromDevice(String device) {
    return 'Tar opp fra $device.';
  }

  @override
  String get redownload => 'Last ned på nytt';

  @override
  String get redownloadEmbeddingModel =>
      'Laste ned innbyggingsmodellen på nytt?';

  @override
  String get redownloadVoiceModel => 'Laste ned stemmemodellen på nytt?';

  @override
  String get refinePlan => 'Forbedre plan';

  @override
  String get refresh => 'Oppdater';

  @override
  String get refreshAll => 'Oppdater alle';

  @override
  String get refreshAllFeeds => 'Oppdater alle strømmer';

  @override
  String get reject => 'Avvis';

  @override
  String get rejected => 'Avvist';

  @override
  String get reload => 'Last inn på nytt';

  @override
  String get remove => 'Fjern';

  @override
  String get removeBookmark => 'Fjern bokmerke';

  @override
  String get removeEmbeddingModel => 'Fjerne innbyggingsmodellen?';

  @override
  String get removeLogo => 'Fjern logo';

  @override
  String get removeRepoFromWorkspace => 'Fjerne arkiv fra arbeidsområde?';

  @override
  String get removeVoiceModel => 'Fjerne stemmemodellen?';

  @override
  String get removed => 'Fjernet';

  @override
  String get renamed => 'Navn endret';

  @override
  String get reopen => 'Åpne på nytt';

  @override
  String get resolve => 'Løs';

  @override
  String get replyEllipsis => 'Svar…';

  @override
  String repoRemovedFromWorkspace(String name) {
    return '$name fjernes fra dette arbeidsområdet. De lokale filene på disk røres ikke.';
  }

  @override
  String get repoNoAccessBadge => 'Ingen tilgang';

  @override
  String reposCount(int count) {
    return 'Arkiv ($count)';
  }

  @override
  String get reposDescription =>
      'De lokale utsjekkingene dette arbeidsområdet retter seg mot.';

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
    return 'Kunne ikke legge til $_temp0: $error';
  }

  @override
  String repositoriesAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count arkiv lagt til',
      one: 'Arkiv lagt til',
    );
    return '$_temp0';
  }

  @override
  String get repositoriesSettings => 'Arkivinnstillinger';

  @override
  String get repositoryName => 'Arkivnavn';

  @override
  String get requestChanges => 'Be om endringer';

  @override
  String get requested => 'Forespurt';

  @override
  String get requestedChanges => 'Ba om endringer';

  @override
  String get requirements => 'Krav';

  @override
  String get reset => 'Tilbakestill';

  @override
  String get resolved => 'Løst';

  @override
  String get enclosedTerminalTitle => 'Isolert terminal';

  @override
  String get enclosedTerminalStart => 'Åpne skallet';

  @override
  String get enclosedTerminalStartHint =>
      'Dette skallet kjører inne i samtalens engangs-VM. Det starter når du åpner det, ikke når appen starter.';

  @override
  String get terminalStreamReconnecting =>
      'strøm avbrutt — kobler til på nytt…';

  @override
  String get terminalStreamError => 'strømfeil:';

  @override
  String get terminalShellExited => 'skall avsluttet';

  @override
  String get restartShell => 'Start skall på nytt';

  @override
  String get retry => 'Prøv på nytt';

  @override
  String get review => 'Gjennomgang';

  @override
  String get reviewedByMe => 'Gjennomgått av meg';

  @override
  String get reviewers => 'Reviewere';

  @override
  String get roleLabel => 'Rolle';

  @override
  String get ruleHint => 'Policyregelen (markdown støttes)';

  @override
  String get ruleLabel => 'Regel';

  @override
  String get running => 'Kjører';

  @override
  String get runningLabel => 'kjører';

  @override
  String get runs => 'Kjøringer';

  @override
  String get sandboxBackendNativeLabel => 'Innebygd sandkasse';

  @override
  String get sandboxBackendMicrovmLabel => 'Isolert VM';

  @override
  String get sandboxBackendNoneLabel => 'Ingen isolasjon';

  @override
  String get sandboxLinuxInstall =>
      'Innebygd sandkasse på Linux/WSL2 bruker bubblewrap. Installer med:\\n\\n  sudo apt-get install bubblewrap socat ripgrep   # Debian/Ubuntu\\n  sudo dnf install bubblewrap socat ripgrep       # Fedora/RHEL\\n  sudo pacman -S bubblewrap socat ripgrep         # Arch';

  @override
  String get sandboxMacosBuiltIn =>
      'Innebygd sandkasse er innebygd på macOS — bruker Apple Seatbelt (`sandbox-exec`). Ingen installasjon kreves.';

  @override
  String get sandboxUnsupported =>
      'Innebygd sandkasse støttes ikke på denne plattformen ennå. Faller tilbake til «Ingen isolasjon».';

  @override
  String get sandboxingDisabledDescription =>
      'Agenter kjører direkte på verten med fullt env — ikke anbefalt.';

  @override
  String sandboxingEnabledDescription(String backend) {
    return 'Alle agentkall rutes gjennom $backend.';
  }

  @override
  String get save => 'Lagre';

  @override
  String get saveChanges => 'Lagre endringer';

  @override
  String get adapterArguments => 'Ekstra argumenter';

  @override
  String get adapterArgumentsHint => 'Flere CLI-flagg (f.eks. --yolo)';

  @override
  String get addVariable => 'Legg til variabel';

  @override
  String get environmentVariables => 'Miljøvariabler';

  @override
  String get environmentVariablesDescription =>
      'Egendefinerte miljøvariabler som sendes til denne adapteren (f.eks. API-nøkler). Lagres i nøkkelringen.';

  @override
  String get variableKey => 'Nøkkel';

  @override
  String get variableValue => 'Verdi';

  @override
  String get savingEllipsis => 'Lagrer…';

  @override
  String get scopeDiffToCommits =>
      'Avgrens diff til commits — Shift-klikk for intervall';

  @override
  String get noPrsMatchSearch => 'Ingen matchende pull requests';

  @override
  String get searchFactsHint => 'Søk i fakta…';

  @override
  String get searchFonts => 'Søk i skrifter…';

  @override
  String get searchGifs => 'Søk i GIF-er';

  @override
  String get searchGifsHint => 'Søk i KLIPY';

  @override
  String get searchInDiffHint => 'Søk i diff…';

  @override
  String get searchPlaceholder => 'Søk…';

  @override
  String get searching => 'Søker…';

  @override
  String secondsAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sekunder siden',
      one: '1 sekund siden',
    );
    return '$_temp0';
  }

  @override
  String get selectConversation => 'Velg en samtale';

  @override
  String get selectLabel => 'Velg';

  @override
  String get semanticSearch => 'Semantisk søk';

  @override
  String get send => 'Send';

  @override
  String get sendFirstMessage => 'Send den første meldingen';

  @override
  String get sendMessage => 'Send melding';

  @override
  String setGithubLinkDescription(String name) {
    return 'Sett GitHub-eier og arkivnavn for $name. Dette brukes til å løse PR- og issue-referanser som #123 i markdown-innhold.';
  }

  @override
  String get setLabel => 'Sett';

  @override
  String get settingsLabel => 'Innstillinger';

  @override
  String get settingsLanguage => 'Språk';

  @override
  String get settingsLanguageDescription => 'Velg appspråk.';

  @override
  String get showNativeNotifications => 'Vis systemvarslinger for hendelser.';

  @override
  String get signedIn => 'Logget inn.';

  @override
  String signedInAs(String username) {
    return 'Logget inn som $username.';
  }

  @override
  String get skillNameRequired => 'Ferdighetsnavn er påkrevd.';

  @override
  String skillSaved(String name) {
    return 'Ferdighet «$name» lagret.';
  }

  @override
  String get skillsSourcesTab => 'Kilder';

  @override
  String get skillsGroupWorkspace => 'Arbeidsområde';

  @override
  String get skillsGroupRepositories => 'Arkiv';

  @override
  String skillsRepoSkillReadOnly(String repo) {
    return 'Denne ferdigheten ligger i $repo, så endringer gjøres der. Alle kjøringer i dette arbeidsområdet kan bruke den.';
  }

  @override
  String get skillSourcesDisclaimer =>
      'Ferdigheter installeres fra GitHub-arkiv du legger til. Arkivmetadata er ikke til å stole på — antivirus-skanningen er det egentlige sikkerhetssignalet.';

  @override
  String get skillSourcesEmpty => 'Ingen ferdighetsarkiv';

  @override
  String get skillSourcesEmptyHint =>
      'Legg til et GitHub-arkiv for å bla i ferdighetene.';

  @override
  String get skillSourceAdd => 'Legg til arkiv';

  @override
  String get skillSourceAddTitle => 'Legg til ferdighetsarkiv';

  @override
  String get skillSourceAddHint => 'https://github.com/owner/repo';

  @override
  String get skillSourceInvalidUrl =>
      'Skriv inn en GitHub-arkiv-URL (https://github.com/owner/repo).';

  @override
  String skillSourceAdded(String repo) {
    return 'Arkiv $repo lagt til.';
  }

  @override
  String skillSourceAlreadyAdded(String repo) {
    return 'Arkiv $repo er allerede lagt til.';
  }

  @override
  String skillSourceRemoved(String repo) {
    return 'Arkiv $repo fjernet.';
  }

  @override
  String get skillSourceRemove => 'Fjern';

  @override
  String skillSourceRemoveConfirmTitle(String repo) {
    return 'Fjerne $repo?';
  }

  @override
  String get skillSourceRemoveConfirmBody =>
      'Installerte ferdigheter forblir installert. Bare arkivkatalogen fjernes.';

  @override
  String get skillSourceNoSkills =>
      'Ingen ferdigheter funnet i dette arkivet (en ferdighet er en mappe som inneholder en SKILL.md).';

  @override
  String get skillSourceRefresh => 'Oppdater';

  @override
  String get skillSourceInstalledBadge => 'Installert';

  @override
  String get skillSourceUpdateBadge => 'Oppdatering tilgjengelig';

  @override
  String get skillSourceSlugTaken => 'Navn i bruk';

  @override
  String skillSourceFilesCount(num count) {
    return '$count filer';
  }

  @override
  String get skillSourceReadme => 'README';

  @override
  String get skillSourceNoReadme => 'Denne ferdigheten har ingen README.';

  @override
  String get skillSourceNoMatches => 'Ingen ferdigheter matcher filteret ditt.';

  @override
  String get skillUpdateAction => 'Oppdater';

  @override
  String get skillUninstallAction => 'Avinstaller';

  @override
  String skillUninstallConfirmTitle(String slug) {
    return 'Avinstallere «$slug»?';
  }

  @override
  String skillUninstalled(String slug) {
    return 'Ferdighet «$slug» avinstallert.';
  }

  @override
  String get skillFindingLine => 'linje';

  @override
  String get skillInstallAnywayOverride =>
      'Jeg forstår risikoen — installer likevel';

  @override
  String skillInstalled(String slug) {
    return 'Ferdighet «$slug» installert.';
  }

  @override
  String get skillPreviewCapabilities => 'Kapasiteter';

  @override
  String get skillPreviewFindings => 'Funn';

  @override
  String get skillPreviewGuardedActions => 'Beskyttede handlinger';

  @override
  String get skillPreviewLlmReviewed => 'LLM-gjennomgått';

  @override
  String get skillPreviewNoCapabilities => 'Ingen kapasiteter oppgitt.';

  @override
  String get skillPreviewNoFindings => 'Ingen funn.';

  @override
  String get skillPreviewScanning => 'Skanner ferdighet…';

  @override
  String get skillPreviewVerdictLabel => 'Skanningsutfall';

  @override
  String get skillPreviewVerdictPass => 'Bestått';

  @override
  String get skillPreviewVerdictQuarantine => 'I karantene';

  @override
  String get skillPreviewVerdictWarn => 'Advarsel';

  @override
  String get skillQuarantineWarning =>
      'Denne ferdigheten ble satt i karantene av skanneren. Å installere den kjører kode på maskinen din. Fortsett bare hvis du stoler på kilden og har gjennomgått funnene.';

  @override
  String get skillNotScanned => 'Ikke skannet';

  @override
  String get skillOriginGithub => 'GitHub';

  @override
  String get skillOriginManual => 'Manuell';

  @override
  String get skillOriginRuntimeLocal => 'Lokal kjøretid';

  @override
  String get skillRulesStale => 'Skanning utdatert';

  @override
  String get skillSaveAnywayOverride => 'Jeg forstår risikoen — lagre likevel';

  @override
  String get skillSaveBlockedBody =>
      'Innholdet ble blokkert før noe ble skrevet.';

  @override
  String get skillSaveBlockedTitle => 'Lagring blokkert av skanningsporten';

  @override
  String get skillScanAction => 'Skann';

  @override
  String get skillScanAll => 'Skann alle';

  @override
  String skillScanAllSummary(int pass, int warn, int quarantine) {
    return '$pass bestått · $warn advarsler · $quarantine i karantene';
  }

  @override
  String get skillStateDrifted => 'Endret siden installasjon';

  @override
  String get skillStateUnmanaged => 'Uadministrert';

  @override
  String get skillSeverityBlocked => 'Blokkert';

  @override
  String get skillSeverityWarn => 'Advarsel';

  @override
  String get skillsInstalledTab => 'Installert';

  @override
  String get skills => 'Ferdigheter';

  @override
  String get skipAcceptRisk => 'Hopp over — jeg tar risikoen';

  @override
  String get skipForNow => 'Hopp over for nå';

  @override
  String get skipSandboxing => 'Hopp over sandkasse';

  @override
  String get skipSandboxingDialogContent =>
      'Er du sikker på at du vil hoppe over sandkasse? Dette lar agenter kjøre kode på systemet ditt uten isolasjon.';

  @override
  String get somethingWentWrong => 'Noe gikk galt';

  @override
  String sourceCount(int count) {
    return '$count kilde';
  }

  @override
  String sourceCountPlural(int count) {
    return '$count kilder';
  }

  @override
  String get splitDiff => 'Delt (side om side) diff';

  @override
  String get startLabel => 'Start';

  @override
  String get startOnAppLaunch => 'Start ved appstart';

  @override
  String get statusLabel => 'Status';

  @override
  String get onboardingStepConnect => 'Koble til';

  @override
  String get onboardingStepWorkspace => 'Arbeidsområde';

  @override
  String get onboardingStepSandbox => 'Sandkasse';

  @override
  String get onboardingStepVoice => 'Stemme';

  @override
  String get stop => 'Stopp';

  @override
  String get stopped => 'Stoppet';

  @override
  String get success => 'Vellykket';

  @override
  String get successLabel => 'Vellykket';

  @override
  String get suggestion => 'Forslag';

  @override
  String get suggestLabel => 'Foreslå';

  @override
  String get superseded => 'Erstattet';

  @override
  String get systemDefault => 'Systemstandard';

  @override
  String get systemFonts => 'Systemskrifter';

  @override
  String get systemPrompt => 'Systemprompt';

  @override
  String get talkToControlCenter => 'Snakk med Control Center.';

  @override
  String get taskMentionSection => 'Oppgave';

  @override
  String get testLabel => 'Test';

  @override
  String get theme => 'Tema';

  @override
  String get themeDark => 'Mørk';

  @override
  String get themeLight => 'Lys';

  @override
  String get themeSystem => 'System';

  @override
  String get thisCannotBeUndone => 'Dette kan ikke angres.';

  @override
  String get ticketLabel => 'Sak';

  @override
  String get titleLabel => 'Tittel';

  @override
  String get todayLabel => 'I dag';

  @override
  String get topic => 'Emne';

  @override
  String get topicHint => 'f.eks. Tech Stack, Design System';

  @override
  String get totalRuns => 'Totalt antall kjøringer';

  @override
  String trackingParamsCount(int count) {
    return '$count sporingsparametre';
  }

  @override
  String get typeCommandOrSearch => 'Skriv en kommando eller søk…';

  @override
  String get typography => 'Typografi';

  @override
  String get unavailable => 'Utilgjengelig';

  @override
  String get unifiedDiff => 'Samlet diff';

  @override
  String get unknownAuthor => 'Ukjent';

  @override
  String get updateLabel => 'Oppdater';

  @override
  String get updateToken => 'Oppdater token';

  @override
  String updatedDaysAgo(int count) {
    return 'Oppdatert for ${count}d siden';
  }

  @override
  String updatedHoursAgo(int count) {
    return 'Oppdatert for ${count}t siden';
  }

  @override
  String get updatedJustNow => 'Oppdatert akkurat nå';

  @override
  String updatedMinutesAgo(int count) {
    return 'Oppdatert for ${count}min siden';
  }

  @override
  String get useSandbox => 'Bruk sandkasse';

  @override
  String get userAgent => 'User-Agent';

  @override
  String get userAgentDescription =>
      'La stå tomt for å bruke appens standard-User-Agent. Noen nettsteder blokkerer User-Agents som ikke er nettlesere.';

  @override
  String get usingSystemDefaultMicrophone =>
      'Bruker systemets standardmikrofon.';

  @override
  String get viewLabel => 'Vis';

  @override
  String get viewLogs => 'Vis logger';

  @override
  String voiceInstallFailed(String error) {
    return 'Installasjon mislyktes: $error';
  }

  @override
  String get voiceModelNotInstalled =>
      'Ikke installert. Laster ned ~200 MB én gang; kjører helt på enheten.';

  @override
  String get voiceModelNotInstalledLabel => 'Stemmemodell ikke installert.';

  @override
  String get voiceRedownloadBody =>
      'De eksisterende modellfilene slettes og ~200 MB-arkivet lastes ned på nytt. Stemmetranskripsjon er utilgjengelig til nedlastingen er ferdig.';

  @override
  String get voiceRemoveBody =>
      'Stemmetranskripsjon slås av til du installerer den på nytt. Du kan installere den når som helst.';

  @override
  String get voiceTranscription => 'Stemmetranskripsjon';

  @override
  String get weakIsolationDescription =>
      'Svak isolasjon — bare navneromsgrense, ingen kjernegrense.';

  @override
  String get whenOffServerStaysStopped =>
      'Når av, forblir serveren stoppet til du starter den.';

  @override
  String get speechModel => 'Talemodell';

  @override
  String get speechModelHint =>
      'Brukes til møtetranskripsjon og mikrofonen i meldingsfeltet.';

  @override
  String get voiceModelInstalled =>
      'Installert. Driver møtetranskripsjon og mikrofonknappen i meldingsfeltet.';

  @override
  String get meetingMicSilentWarning =>
      'Mikrofonen din kan være dempet — de andre snakker, men ingenting når mikrofonen din.';

  @override
  String get meetingSummaryPrivacyNotice =>
      'Opptak og transkripsjon blir på denne maskinen. Sammendraget skrives av en agent, så hvis den bruker en sky-modell sendes transkriptet og notatene dine til den leverandøren.';

  @override
  String get meetingTemplates => 'Maler for møtenotater';

  @override
  String get meetingTemplatesHint =>
      'Form AI-sammendraget for en type møte. Den aktive malen gjelder for nye og kjørte-på-nytt sammendrag.';

  @override
  String get meetingTemplateActive => 'Aktiv mal';

  @override
  String get meetingTemplateAdd => 'Legg til mal';

  @override
  String get meetingTemplateNewTitle => 'Ny mal';

  @override
  String get meetingTemplateEditTitle => 'Rediger mal';

  @override
  String get meetingTemplateNameLabel => 'Navn';

  @override
  String get meetingTemplateNameHint => 'f.eks. Sprintgjennomgang';

  @override
  String get meetingTemplateInstructionsLabel => 'Instruksjoner';

  @override
  String get meetingTemplateInstructionsHint =>
      'Hvordan skal AI-en strukturere og vektlegge disse notatene?';

  @override
  String get agentAssistant => 'Assistent';

  @override
  String get workingMemory => 'Arbeidsminne';

  @override
  String get workspaceName => 'Navn på arbeidsområde';

  @override
  String get workspaceScopedSkills =>
      'Arbeidsområde-avgrensede ferdighetsfiler knyttet til agenter.';

  @override
  String get workspaces => 'Arbeidsområder';

  @override
  String get conversationWorkingMemoryHint =>
      'Notater, observasjoner og planer som kjøringene i denne samtalen beholder mellom turene…';

  @override
  String get writeSkillContent => 'Skriv ferdighetsinnholdet her (Markdown)…';

  @override
  String yearsAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count år siden',
      one: '1 år siden',
    );
    return '$_temp0';
  }

  @override
  String get yesterday => 'I går';

  @override
  String get focusModeStart => 'Start fokusøkt';

  @override
  String get focusModeConfigTitle => 'Start fokusøkt';

  @override
  String get focusModeGoalLabel => 'Mål';

  @override
  String get focusModeGoalHint => 'Hva jobber du med?';

  @override
  String get focusModeDurationLabel => 'Varighet';

  @override
  String get focusModeBlockNotifications => 'Blokker varslinger';

  @override
  String get focusModeStartButton => 'Start';

  @override
  String get focusModeFloat => 'Minimer til linje';

  @override
  String get dismiss => 'Avvis';

  @override
  String get acceptAndResolve => 'Godta og løs';

  @override
  String reviewFatigueWarning(int minutes) {
    return 'Du har gjennomgått i $minutes min — forskning tyder på at gjennomgangskvaliteten kan synke etter 60 min. Vurder en pause.';
  }

  @override
  String get notificationSound => 'Varslingslyd';

  @override
  String get notificationSoundDescription =>
      'Lyd som spilles når en varsling vises.';

  @override
  String get notificationSoundNone => 'Ingen';

  @override
  String get notificationSoundPing => 'Ping';

  @override
  String get notificationSoundChime => 'Chime';

  @override
  String get notificationSoundSoftPing => 'Myk ping';

  @override
  String get notificationSoundDing => 'Ding';

  @override
  String get notificationSoundBell => 'Klokke';

  @override
  String get notificationSoundDeskBell => 'Resepsjonsklokke';

  @override
  String get notificationSoundMessageLanded => 'Melding mottatt';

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
  String get notificationVolume => 'Volum';

  @override
  String noPrsByUserInWorkspace(String login) {
    return 'Ingen PR-er av @$login i dette arbeidsområdet';
  }

  @override
  String get usersLabel => 'Brukere';

  @override
  String get mergePullRequest => 'Slå sammen pull request';

  @override
  String get forceMergePullRequest => 'Tvangssammenslå pull request';

  @override
  String get bypassAndMerge => 'Ignorer regler og slå sammen';

  @override
  String get resolveConflicts => 'Løs konflikter';

  @override
  String get reviewAgain => 'Gjennomgå på nytt';

  @override
  String get prRailActionsLabel => 'Handlinger for pull request';

  @override
  String mergeCommitsWillBeSquashed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count commits blir slått sammen til én',
      one: '1 commit blir slått sammen til én',
    );
    return '$_temp0';
  }

  @override
  String mergeBranchesSemantics(String head, String base) {
    return 'Slår sammen $head inn i $base';
  }

  @override
  String reviewFilesViewedProgress(int viewed, int total) {
    return '$viewed av $total filer er markert som sett';
  }

  @override
  String get closePullRequest => 'Lukk pull request';

  @override
  String get closePullRequestConfirm =>
      'Er du sikker på at du vil lukke denne pull requesten?';

  @override
  String get stackedPullRequests => 'Stablede pull requests';

  @override
  String partOfStack(int position, int total) {
    return 'Del av en stabel ($position av $total)';
  }

  @override
  String get createStack => 'Opprett stabel';

  @override
  String get createStackDialogTitle => 'Opprett pull request-stabel';

  @override
  String createStackDialogBody(int count) {
    return 'Disse $count pull requestene stables, nedenfra og opp:';
  }

  @override
  String get createStackInvalidSelection =>
      'Velg minst to pull requests fra samme arkiv for å opprette en stabel';

  @override
  String get createStackNotAChain =>
      'De valgte pull requestene danner ikke en kjede: hver pull requests basegren må være den forriges head-gren';

  @override
  String get createStackAlreadyStacked =>
      'Én eller flere valgte pull requests er allerede i en stabel';

  @override
  String get stackCreated => 'Stabel opprettet';

  @override
  String get stackCreationFailed => 'Kunne ikke opprette stabelen';

  @override
  String get squashAndMerge => 'Squash og slå sammen';

  @override
  String get createMergeCommit => 'Opprett en merge-commit';

  @override
  String get rebaseAndMerge => 'Rebase og slå sammen';

  @override
  String get mergeMethod => 'Flettemetode';

  @override
  String get commitTitle => 'Commit-tittel';

  @override
  String get commitDescription => 'Commit-beskrivelse';

  @override
  String get pullRequestMerged => 'Pull request sammenslått';

  @override
  String get pullRequestClosed => 'Pull request lukket';

  @override
  String failedToMergePr(String error) {
    return 'Kunne ikke slå sammen: $error';
  }

  @override
  String failedToClosePr(String error) {
    return 'Kunne ikke lukke: $error';
  }

  @override
  String get markReadyForReview => 'Klar for gjennomgang';

  @override
  String get markReadyForReviewConfirm =>
      'Denne pull requesten forlater utkast. Reviewere varsles, påkrevde sjekker begynner å styre sammenslåingen, og automatisering som venter på klare pull requests kjører.';

  @override
  String get convertToDraft => 'Konverter til utkast';

  @override
  String get convertToDraftConfirm =>
      'Denne pull requesten går tilbake til utkast. Ventende gjennomgangsforespørsler avvises, og den kan ikke slås sammen før du merker den som klar igjen.';

  @override
  String get pullRequestMarkedReady =>
      'Pull request merket som klar for gjennomgang';

  @override
  String get pullRequestConvertedToDraft =>
      'Pull request konvertert til utkast';

  @override
  String failedToMarkPrReady(String error) {
    return 'Kunne ikke merke som klar for gjennomgang: $error';
  }

  @override
  String failedToConvertPrToDraft(String error) {
    return 'Kunne ikke konvertere til utkast: $error';
  }

  @override
  String get checksFailing => 'Sjekker feiler';

  @override
  String get reviewsPending => 'Noen gjennomganger venter';

  @override
  String get mergeConflictsWithBase =>
      'Denne grenen har konflikter som må løses';

  @override
  String get branchOutOfDateWithBase =>
      'Denne grenen er utdatert i forhold til basegrenen';

  @override
  String get mergeBlockedByBranchProtection =>
      'Grenbeskyttelse blokkerer denne sammenslåingen';

  @override
  String get confirm => 'Bekreft';

  @override
  String get trustedSitesSectionTitle => 'Pålitelige nettsteder';

  @override
  String get trustedSitesEmpty =>
      'Ingen pålitelige nettsteder. Legg til et domene for å slå av blocking der.';

  @override
  String get addTrustedSite => 'Legg til pålitelig nettsted';

  @override
  String get removeTrustedSite => 'Fjern';

  @override
  String get disableBlockingForThisSite =>
      'Slå av blocking på dette nettstedet';

  @override
  String get enableBlockingForThisSite => 'Slå på blocking på dette nettstedet';

  @override
  String get enterDomainHint => 'f.eks. example.com';

  @override
  String get invalidDomain => 'Skriv inn et gyldig domene (f.eks. example.com)';

  @override
  String get pageLoadTimedOut =>
      'Innlasting av siden tidsavbrutt. Last inn på nytt eller åpne i nettleser.';

  @override
  String get pipelinesScreenTitle => 'Pipelines';

  @override
  String get pipelinesScreenSubtitle =>
      'Deklarative flertrinns agentarbeidsflyter';

  @override
  String get pipelinesRunPipeline => 'Kjør pipeline';

  @override
  String get pipelineRunLauncherTitle => 'Kjør pipeline';

  @override
  String get pipelineRunSubtitle =>
      'Velg en pipeline og fyll inn inndataene for å starte en kjøring.';

  @override
  String get pipelineRunNoInputsBadge => 'Ingen inndata';

  @override
  String pipelineRunInputsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count inndata',
      one: '1 inndata',
    );
    return '$_temp0';
  }

  @override
  String get pipelineRunNoInputs => 'Denne pipelinen tar ingen inndata.';

  @override
  String get pipelineRunSubmit => 'Kjør pipeline';

  @override
  String get pipelineRunCouldNotStart => 'Kunne ikke starte kjøringen.';

  @override
  String pipelineRunStarted(String name) {
    return 'Startet $name';
  }

  @override
  String get pipelineRunEmptyTitle => 'Ingen pipelines klare til å kjøre';

  @override
  String get pipelineRunEmptyHint =>
      'Slå på en pipeline og manuell kjøring i redigereren for å starte den her.';

  @override
  String get pipelineRunManagePipelines => 'Administrer pipelines';

  @override
  String get pipelineRunSettingsConcurrencyTitle => 'Samtidighet';

  @override
  String get pipelineRunSettingsMaxParallel => 'Maks parallelle kjøringer';

  @override
  String get pipelineRunSettingsMaxParallelHelp =>
      'La stå tomt for ubegrenset. Ekstra kjøringer venter i kø og starter når plasser blir ledige.';

  @override
  String get pipelineRunSettingsMaxParallelHint => 'Ubegrenset';

  @override
  String get pipelineRunSettingsMaxParallelInvalid =>
      'Skriv inn et heltall på 1 eller mer, eller la stå tomt for ubegrenset.';

  @override
  String get pipelineRunSettingsCostCap => 'Kostnadsgrense per kjøring';

  @override
  String get pipelineRunSettingsCostCapHint => 'Ingen grense';

  @override
  String get pipelineRunSettingsCostCapHelp =>
      'I dollar. En kjøring som når den, holdes tilbake til noen hever grensen. La feltet være tomt for ingen grense.';

  @override
  String pipelineRunSettingsCostCapInvalid(String ceiling) {
    return 'Skriv et beløp over null, opp til $ceiling, eller la feltet være tomt.';
  }

  @override
  String get pipelineRunSettingsInputsTitle => 'Inndata';

  @override
  String get pipelineRunSettingsAddInput => 'Legg til inndata';

  @override
  String get pipelineRunSettingsNoInputs => 'Ingen inndata ennå.';

  @override
  String get pipelineInputEditTitle => 'Inndatafelt';

  @override
  String get pipelineInputKeyLabel => 'Nøkkel';

  @override
  String get pipelineInputKeyHelp =>
      'Tilstandsnøkkelen verdien lagres under (f.eks. repo_full_name).';

  @override
  String get pipelineInputLabelLabel => 'Etikett';

  @override
  String get pipelineInputTypeLabel => 'Type';

  @override
  String get pipelineInputOptionsLabel => 'Alternativer (kommaseparert)';

  @override
  String get pipelineInputDefaultLabel => 'Standardverdi';

  @override
  String get pipelineInputPlaceholderLabel => 'Plassholder';

  @override
  String get pipelineInputHelpLabel => 'Hjelpetekst';

  @override
  String get pipelineInputRequiredLabel => 'Påkrevd';

  @override
  String get pipelineInputTypeText => 'Tekst';

  @override
  String get pipelineInputTypeMultiline => 'Flerlinjetekst';

  @override
  String get pipelineInputTypeNumber => 'Tall';

  @override
  String get pipelineInputTypeBoolean => 'Bryter';

  @override
  String get pipelineInputTypeSelect => 'Velg';

  @override
  String get pipelineRunsEmpty => 'Ingen pipeline-kjøringer ennå';

  @override
  String get pipelineRunsEmptyHint => 'Klikk «Kjør pipeline» for å starte én.';

  @override
  String get pipelinesNoSteps => 'Ingen steg registrert ennå';

  @override
  String get pipelinesNoActiveWorkspace =>
      'Velg et arbeidsområde for å se pipelinene';

  @override
  String pipelinesLoadError(String error) {
    return 'Kunne ikke laste pipelines: $error';
  }

  @override
  String pipelinesRunFailed(String error) {
    return 'Kunne ikke starte pipeline: $error';
  }

  @override
  String get pipelineStatusPending => 'Venter';

  @override
  String get pipelineStatusQueued => 'I kø';

  @override
  String get pipelineStatusRunning => 'Kjører';

  @override
  String get pipelineStatusSuspended => 'Suspendert';

  @override
  String get pipelineStatusCompleted => 'Fullført';

  @override
  String get pipelineStatusFailed => 'Mislyktes';

  @override
  String get pipelineStatusCancelled => 'Avbrutt';

  @override
  String get pipelineStatusSkipped => 'Hoppet over';

  @override
  String pipelineRunStepProgress(int completed, int total) {
    return '$completed av $total steg';
  }

  @override
  String get pipelineStepStarted => 'Startet';

  @override
  String get pipelineStepFinished => 'Ferdig';

  @override
  String get pipelineStepDurationLabel => 'Varighet';

  @override
  String get pipelineStepError => 'Feil';

  @override
  String get pipelineStepInput => 'Inndata';

  @override
  String get pipelineStepOutput => 'Utdata';

  @override
  String get pipelineStepNotExecuted => 'Ikke kjørt ennå';

  @override
  String pipelineRunFailedAtStep(String step) {
    return 'Mislyktes ved $step';
  }

  @override
  String get pipelineRunTriggerManual => 'Manuell';

  @override
  String get pipelineStepSkippedReason => 'Hoppet over';

  @override
  String get pipelineStepPriorAttempts => 'Tidligere forsøk';

  @override
  String get pipelineStepAttemptLabel => 'Forsøk';

  @override
  String pipelineStepAttemptN(int number) {
    return 'Forsøk $number';
  }

  @override
  String get pipelineStepAttemptInterrupted => 'Avbrutt';

  @override
  String get pipelineRunColumnPipeline => 'Pipeline';

  @override
  String get pipelineRunColumnDuration => 'Varighet';

  @override
  String get pipelineRunQueueNext => 'Neste';

  @override
  String pipelineRunQueuePosition(int position) {
    return '$position i kø';
  }

  @override
  String get pipelineRunColumnStarted => 'Startet';

  @override
  String pipelineRunRerunAgo(String time) {
    return 'Kjør på nytt $time';
  }

  @override
  String pipelineRunAttempt(int number) {
    return 'Forsøk $number';
  }

  @override
  String get pipelineRunAttempts => 'Forsøk';

  @override
  String pipelineRunAttemptOf(int number, int total) {
    return 'Forsøk $number av $total';
  }

  @override
  String get pipelineRunLatestAttempt => 'Siste forsøk';

  @override
  String pipelineRunFirstStarted(String time) {
    return 'først startet $time';
  }

  @override
  String get pipelineRunFilterAll => 'Alle';

  @override
  String get pipelineRunFilterEmpty => 'Ingen kjøringer matcher dette filteret';

  @override
  String get relativeJustNow => 'akkurat nå';

  @override
  String relativeMinutesAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count min siden',
      one: '1 min siden',
    );
    return '$_temp0';
  }

  @override
  String relativeHoursAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count timer siden',
      one: '1 time siden',
    );
    return '$_temp0';
  }

  @override
  String relativeDaysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dager siden',
      one: '1 dag siden',
    );
    return '$_temp0';
  }

  @override
  String get pipelinesNav => 'Pipelines';

  @override
  String get pipelinesTitle => 'Pipelines';

  @override
  String get pipelinesSubtitle =>
      'Dra-og-slipp-redigerer for pipelines som setter sammen agentkjøringer, sjekker og godkjenninger.';

  @override
  String get pipelinesNew => 'Ny pipeline';

  @override
  String get pipelinesEmpty =>
      'Ingen pipelines ennå. Opprett én for å komme i gang.';

  @override
  String get pipelineBuiltInBadge => 'Innebygd';

  @override
  String get pipelineDuplicate => 'Dupliser';

  @override
  String pipelineCopyName(String name) {
    return '$name (kopi)';
  }

  @override
  String get pipelineMoreActions => 'Flere handlinger';

  @override
  String get pipelineReadOnlyNotice =>
      'Innebygde pipelines er skrivebeskyttet. Dupliser denne for å gjøre endringer.';

  @override
  String get pipelineAlwaysOn =>
      'Alltid på. Andre funksjoner er avhengige av denne pipelinen.';

  @override
  String get pipelineTriggerLabel => 'Utløser';

  @override
  String get pipelineDeleteConfirmTitle => 'Slette pipeline?';

  @override
  String pipelineDeleteConfirmBody(String name) {
    return 'Slette pipelinen $name? Dette kan ikke angres.';
  }

  @override
  String get pipelineEditorSubtitle =>
      'Dra nodetyper fra sidestolpen til lerretet, og kople dem sammen.';

  @override
  String get unsavedChanges => 'Ulagrede endringer';

  @override
  String get nodeLibraryTitle => 'Nodebibliotek';

  @override
  String get nodeLibraryHint =>
      'Dra en oppføring til lerretet for å legge til en node.';

  @override
  String get editorEmptyCanvas => 'Dra en node fra biblioteket for å starte.';

  @override
  String get pipelineWhenThisHappens => 'Når dette skjer';

  @override
  String get pipelineDoThis => 'Gjør dette';

  @override
  String get pipelineTidyUp => 'Rydd opp i oppsettet';

  @override
  String get pipelineEditorHint =>
      'Dra steg for å ordne · dra et håndtak for å koble';

  @override
  String get pipelineRemoveConnection => 'Fjern tilkobling';

  @override
  String get pipelineDragToConnect => 'Dra for å koble';

  @override
  String get pipelineNewDefaultName => 'Ny pipeline';

  @override
  String get nodeCategoryTriggers => 'Utløsere';

  @override
  String get triggerEventWebhook => 'Webhook';

  @override
  String get pipelineAddTrigger => 'Legg til en utløser';

  @override
  String get nodeConfigTitle => 'Nodekonfig';

  @override
  String get nodeConfigLabel => 'Etikett';

  @override
  String get nodeSectionSubPipeline => 'Underpipeline';

  @override
  String get nodeConfigCallPipeline => 'Pipeline som skal kjøres';

  @override
  String get nodeConfigCallPipelineHint => 'Velg en pipeline…';

  @override
  String get nodeConfigCallPipelineMissing =>
      'Dette steget trenger en pipeline å kjøre.';

  @override
  String get nodeConfigCallNoPipeline => 'Ingen pipeline valgt';

  @override
  String get nodeConfigCallInputsHelp =>
      'Det pipelinen starter med. Skriv en verdi, eller en plassholder i dobbel krøllparentes for å sende med en verdi fra denne kjøringen. En plassholder alene sender verdien uendret, så en liste forblir en liste. Disse går foran inndatanøkler med samme navn.';

  @override
  String get nodeConfigCallInputName => 'Inndatanavn';

  @override
  String get nodeConfigCallInputValue => 'Verdi';

  @override
  String get pipelineNodeSectionPrompt => 'Prompt';

  @override
  String get pipelineAgentsSection => 'Agenter';

  @override
  String get pipelineAgentsNoneLinked =>
      'Ingen Agent-node er koblet. Dra fra en Agent-nodes port til nodens nederste kant for å koble én.';

  @override
  String pipelineAgentsResolved(String model, String skills) {
    return 'Kjører med: $model · $skills';
  }

  @override
  String get pipelineAgentModelWorkspaceDefault =>
      'arbeidsområdets standardmodell';

  @override
  String get pipelineAgentModelUnsetDefault => 'Arbeidsområdets standardmodell';

  @override
  String get pipelineAgentModelUnsetLinked => 'Modell fra de koblede agentene';

  @override
  String get pipelineAgentSkillsAllShort => 'alle ferdigheter';

  @override
  String pipelineAgentSkillsSome(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ferdigheter',
      one: '1 ferdighet',
      zero: 'ingen ferdigheter',
    );
    return '$_temp0';
  }

  @override
  String get pipelineAgentDefineHere => 'Definer her';

  @override
  String get pipelineAgentDefineHereHelp =>
      'Gjelder i tillegg til de koblede Agent-nodene: instruksjonen kommer etter deres, modellen den setter går foran, og ferdighetene legges til deres.';

  @override
  String get pipelineAgentsNotAnAgent => 'Ikke en Agent-node i denne pipelinen';

  @override
  String get pipelineAgentsMoveUp => 'Flytt opp';

  @override
  String get pipelineAgentsMoveDown => 'Flytt ned';

  @override
  String get pipelineAgentsOpen => 'Vis node';

  @override
  String get pipelineAgentsUnlink => 'Fjern tilknytning';

  @override
  String get pipelineAgentNodeTitle => 'Agent';

  @override
  String get pipelineAgentEyebrow => 'Agent';

  @override
  String get pipelineAgentDragToLink =>
      'Dra til en node for å koble denne agenten';

  @override
  String pipelineAgentTileSemantics(String name) {
    return 'Agent-node $name';
  }

  @override
  String pipelineAgentTileSubtitle(String model, String skills) {
    return '$model · $skills';
  }

  @override
  String get pipelineAgentUsedBy => 'Koblet til';

  @override
  String get pipelineAgentUsedByNone => 'Ingen node kjører denne agenten ennå.';

  @override
  String get pipelineAgentName => 'Navn';

  @override
  String get pipelineAgentNameHint => 'Reviewer';

  @override
  String get pipelineAgentPrompt => 'Instruksjoner';

  @override
  String get pipelineAgentPromptHelp =>
      'Hvem agenten er og hvordan den jobber. Den kommer før prompten til hver node som kjører den.';

  @override
  String get pipelineAgentPromptHint =>
      'Du gjennomgår pull requests for korrekthet og sikkerhet.';

  @override
  String get pipelineAgentModel => 'Modell';

  @override
  String get pipelineAgentSkills => 'Ferdigheter';

  @override
  String get pipelineAgentSkillsAll => 'Tilby alle ferdigheter';

  @override
  String get pipelineAgentSkillsAllHelp =>
      'Inkluderer ferdigheter som legges til senere.';

  @override
  String get pipelineAgentSkillsSearch => 'Søk etter ferdigheter';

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
      other: '$selectedString av $totalString valgt',
      one: '$selectedString av 1 valgt',
    );
    return '$_temp0';
  }

  @override
  String get pipelineAgentSkillsSelectAll => 'Velg alle';

  @override
  String get pipelineAgentSkillsSelectNone => 'Velg ingen';

  @override
  String get pipelineAgentSkillsWorkspaceGroup => 'Arbeidsområde';

  @override
  String get pipelineAgentSkillsWorkspaceEmpty =>
      'Ingen ferdigheter er installert i arbeidsområdet.';

  @override
  String get pipelineAgentSkillsMissingGroup => 'Er ikke lenger tilgjengelig';

  @override
  String get pipelineIssueAgentMissing =>
      'Denne noden kjører en agent, men har ingen. Koble en Agent-node eller definer en her.';

  @override
  String pipelineIssueAgentRefInvalid(String name) {
    return 'Kobler «$name», som ikke er en Agent-node i denne pipelinen.';
  }

  @override
  String get pipelineIssueAgentNodeEmpty =>
      'Denne Agent-noden definerer ingenting. Gi den instruksjoner, en modell eller ferdigheter.';

  @override
  String get pipelineIssueAgentNodeUnlinked =>
      'Ingen node kjører denne agenten. Koble den til en node som kjører en agent, eller fjern den.';

  @override
  String get pipelineIssueAgentLinkMisplaced =>
      'Denne noden kjører ingen agent, så den kan ikke koble til eller definere en.';

  @override
  String get pipelineIssueAgentNodeWired =>
      'En Agent-node kjører aldri i flyten. Koble den til agentinngangen til en node i stedet for å trekke en tråd til den.';

  @override
  String pipelineIssueAgentSkillInvalid(String ref) {
    return '«$ref» er ikke en ferdighetsreferanse.';
  }

  @override
  String get pipelineIssueAgentModelIncomplete =>
      'Velg modellen og leverandøren sammen.';

  @override
  String get pipelineIssueError => 'Feil';

  @override
  String get pipelineIssueWarning => 'Advarsel';

  @override
  String pipelineIssuesBlocking(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count noder å fikse',
      one: '1 node å fikse',
    );
    return '$_temp0';
  }

  @override
  String pipelineIssuesWarnings(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count noder å sjekke',
      one: '1 node å sjekke',
    );
    return '$_temp0';
  }

  @override
  String modelFieldOption(String name, String lane) {
    return '$name · $lane';
  }

  @override
  String modelFieldUnavailable(String ref) {
    return '$ref (ikke tilgjengelig)';
  }

  @override
  String get modelFieldLabel => 'Modell';

  @override
  String get nodeSectionGoal => 'Budsjett og kontrakt';

  @override
  String get nodeSectionData => 'Inndata og utdata';

  @override
  String get nodeSectionFlow => 'Når den kjører';

  @override
  String get nodeSectionFailure => 'Tidsavbrudd og nye forsøk';

  @override
  String get nodeSectionOutputRules => 'Utdataregler';

  @override
  String get nodeSectionRetention => 'Oppbevaring';

  @override
  String get nodeSectionFilter => 'Filter';

  @override
  String get triggerSectionTiming => 'Tidsstyring';

  @override
  String get triggerSectionEndpoint => 'Endepunkt';

  @override
  String nodeSectionSetCount(int count) {
    return '$count angitt';
  }

  @override
  String get nodeConfigStartWhen => 'Start når';

  @override
  String get nodeConfigStartWhenAny => 'Et inngående steg avsluttes';

  @override
  String get nodeConfigStartWhenAll => 'Alle inngående steg er avsluttet';

  @override
  String nodeConfigRoomFromNode(String node) {
    return 'Åpnet av $node';
  }

  @override
  String get nodeConfigRoomHint => 'Velg et område…';

  @override
  String get nodeConfigRoomHelp =>
      'Der denne nodens agenter jobber: området en Open conversation-node åpner for kjøringen, eller et eksisterende område.';

  @override
  String get nodeConfigRoomMissing =>
      'Denne noden trenger et område. Legg til en Open conversation-node før den, eller velg et eksisterende område.';

  @override
  String get nodeSectionNotification => 'Varsling';

  @override
  String get nodeConfigNotifyTitle => 'Tittel';

  @override
  String get nodeConfigNotifyTitleHint => 'Pipeline fullført';

  @override
  String get nodeConfigNotifyMessage => 'Melding';

  @override
  String get nodeSectionLoop => 'Løkke';

  @override
  String get nodeConfigLoopList => 'Liste å løkke gjennom';

  @override
  String get nodeConfigLoopListHelp =>
      'Tilstandsnøkkelen som holder listen. Noden kjører agenten sin én gang per element.';

  @override
  String get nodeConfigLoopItem => 'Elementnavn';

  @override
  String get nodeConfigLoopItemHelp =>
      'Hva hvert element kalles i prompten, som en dobbeltkrøllparentes-plassholder. La feltet stå tomt for å bruke item.';

  @override
  String get nodeConfigInputKeys => 'Inndatanøkler (kommaseparert)';

  @override
  String get nodeConfigInputKeysHelp =>
      'Tilstandsnøkler denne noden bruker. Brukes til plassholdererstatning i prompten.';

  @override
  String get nodeConfigRepos => 'Arkiv som skal klones';

  @override
  String get nodeConfigReposHelp =>
      'Arkiv som klones og kodeindekseres når denne noden starter samtalen. Å velge alle arkiv kloner alle (standarden).';

  @override
  String get nodeConfigRepoBranchHint => 'Gren (standard)';

  @override
  String get nodeConfigRepoBranchHelp =>
      'Grenen hver utsjekking kuttes fra. La stå tomt for arkivets egen standardgren — worktree får fortsatt sin egen gren, så ingenting en agent commiter lander på denne.';

  @override
  String nodeConfigReposDynamic(String entries) {
    return 'Dynamiske oppføringer beholdt: $entries';
  }

  @override
  String get nodeConfigCreateConversation => 'Åpne en samtale i det';

  @override
  String get nodeConfigCreateConversationHelp =>
      'La dette være av når flere agentnoder følger — hver åpner sin egen navngitte strøm. Slå det på når én agentnode følger, slik at rommet aldri viser en uten tittel ved siden av.';

  @override
  String get nodeConfigConversationTitle => 'Samtalenavn';

  @override
  String get nodeConfigConversationTitleHelp =>
      'Gi agentnoden nedstrøms samme navn, så jobber begge i én strøm. Standard er nodens etikett.';

  @override
  String get nodeConfigSpaceName => 'Områdenavn';

  @override
  String get nodeConfigSpaceNameHelp =>
      'Hva rommet denne noden åpner heter. Støtter de samme tilstandsplassholderne som en prompt. La stå tomt for å bruke nodens etikett.';

  @override
  String get nodeConfigSpaceNameHint => 'Review of pr_number';

  @override
  String get nodeConfigStreamTitle => 'Samtalenavn';

  @override
  String get nodeConfigStreamTitleHelp =>
      'Den navngitte strømmen denne nodens agent jobber i inne i rommet. Støtter de samme tilstandsplassholderne som en prompt. La den stå tom, så lander turen i rommets stående samtale, der en fan-out fletter alle agenter.';

  @override
  String get nodeConfigConversationTitleHint => 'Arkitekturanalyse';

  @override
  String get nodeConfigOutputKey => 'Utdatanøkkel';

  @override
  String nodeConfigOutputKeyHelp(String reference) {
    return 'Senere steg leser den som $reference.';
  }

  @override
  String get variableInsert => 'Sett inn en variabel';

  @override
  String get variableNoMatch => 'Ingen variabel passer';

  @override
  String get variableSourceStep => 'Stegutdata';

  @override
  String get variableSourceInput => 'Kjøringsinndata';

  @override
  String get variableSourceTrigger => 'Utløser';

  @override
  String get variableSourceRun => 'Hver kjøring';

  @override
  String get variableSourceLoop => 'Denne løkken';

  @override
  String variableFromStep(String step) {
    return 'Skrevet av steget $step';
  }

  @override
  String variableFromTrigger(String trigger) {
    return 'Sendt av utløseren $trigger';
  }

  @override
  String get variableFromTriggerAny => 'Sendt av utløseren';

  @override
  String variableFromInput(String input) {
    return 'Kjøringsinndata $input, fylt ut for en manuell kjøring';
  }

  @override
  String get variableFromRun => 'Satt for hver kjøring';

  @override
  String get variableFromLoop => 'Elementet denne løkken jobber med';

  @override
  String get variableMayBeMissing =>
      'Ikke alle kjøringer har den. Den leses som tom når den mangler.';

  @override
  String get variableUnknown =>
      'Ingenting før dette steget gir den. Den leses som tom.';

  @override
  String get variableUnverified =>
      'Ikke oppført for dette steget. Den leses som tom med mindre utløseren sender den.';

  @override
  String variableNotUpstream(String step) {
    return 'Steget $step skriver den, men kjøres ikke før dette. Koble til det steget oppstrøms.';
  }

  @override
  String variableFieldWarning(String names) {
    return 'Ikke tilgjengelig her: $names';
  }

  @override
  String get variableTypeText => 'Tekst';

  @override
  String get variableTypeNumber => 'Tall';

  @override
  String get variableTypeBoolean => 'Sann eller usann';

  @override
  String get variableTypeList => 'Liste';

  @override
  String get variableTypeObject => 'Objekt';

  @override
  String get nodeConfigPrompt => 'Promptmal';

  @override
  String get nodeConfigPromptHelp =>
      'Bruk dobbeltkrøllparentes-plassholdere for å hente verdier fra tilstand ved kjøretid.';

  @override
  String get nodeConfigScript => 'Bash-skript';

  @override
  String get nodeConfigScriptHelp =>
      'Kjører med bash -c i operativsystemets sandkasse. GH_TOKEN og GITHUB_TOKEN inneholder et skrivebeskyttet token for det koblede repositoriet. Plassholdere settes i anførselstegn og erstattes før kjøring.';

  @override
  String nodeConfigRouteKeyFrom(String source) {
    return 'Rutenøkkel fra $source';
  }

  @override
  String get conditionSectionTitle => 'Betingelse';

  @override
  String get conditionMode => 'Modus';

  @override
  String get conditionModeFilesAny => 'Fil(er) finnes — hvilken som helst';

  @override
  String get conditionModeFilesAll => 'Filer finnes — alle';

  @override
  String get conditionModeComparison => 'Sammenligning';

  @override
  String get conditionModeSwitch => 'Bryter';

  @override
  String get conditionFilePaths => 'Filstier';

  @override
  String get conditionFilePathsAnyHelp =>
      'Én sti per linje, relativt til basismappen. Ruter true når minst én finnes.';

  @override
  String get conditionFilePathsAllHelp =>
      'Én sti per linje, relativt til basismappen. Ruter true bare når alle finnes.';

  @override
  String get conditionBaseKey => 'Nøkkel for basismappe';

  @override
  String get conditionBaseKeyHelp =>
      'Tilstandsnøkkel som holder mappen stiene løses mot (standard repo_local_path).';

  @override
  String get conditionRecursive => 'Søk i undermapper';

  @override
  String get conditionNegate => 'Inverter: ruter true når mangler';

  @override
  String get conditionLeft => 'Venstre verdi';

  @override
  String get conditionOperator => 'Operator';

  @override
  String get conditionRight => 'Høyre verdi';

  @override
  String get conditionSwitchKey => 'Bytt på tilstandsnøkkel';

  @override
  String get conditionCases => 'Tilfeller (kommaseparert)';

  @override
  String get conditionCasesHelp =>
      'Rutenøkler som skal matches mot verdien, i rekkefølge.';

  @override
  String get conditionDefaultCase => 'Standardtilfelle';

  @override
  String get triggerManualHelp => 'Vis på kjøringssiden og start for hånd.';

  @override
  String get triggerKindSchedule => 'Etter en tidsplan';

  @override
  String get triggerScheduleExprLabel => 'Tidsplan (cron eller every:seconds)';

  @override
  String get triggerTimezoneLabel => 'Tidssone (valgfritt)';

  @override
  String get triggerCatchUpLabel => 'Ved tapte kjøringer';

  @override
  String get triggerCatchUpRunOnce => 'Kjør én gang';

  @override
  String get triggerCatchUpSkip => 'Hopp over';

  @override
  String get syncHealthTitle => 'Synkroniseringshelse';

  @override
  String get syncHealthNeverSynced => 'Aldri synkronisert';

  @override
  String get syncOutcomeOk => 'Synkronisert';

  @override
  String get syncOutcomeFailed => 'Mislyktes';

  @override
  String get syncOutcomeSkipped => 'Hoppet over';

  @override
  String syncHealthFailedStreak(int count) {
    return '$count feil på rad';
  }

  @override
  String get triggerWebhookHelp =>
      'En signert webhook-URL genereres. Eksterne systemer POSTer til den for å starte denne pipelinen.';

  @override
  String get triggerWebhookPathLabel => 'Webhook-sti';

  @override
  String get triggerMatchStatusLabel => 'Bare når statusen er';

  @override
  String get triggerSummaryNone => 'Ingen utløsere';

  @override
  String triggerEverySeconds(int seconds) {
    return 'Hver ${seconds}s';
  }

  @override
  String get triggerEventManual => 'Manuell kjøring';

  @override
  String get triggerEventSchedule => 'Tidsplan';

  @override
  String get triggerEventPrStatusChanged => 'PR-status endret';

  @override
  String get triggerEventExternalPr => 'Ekstern PR åpnet';

  @override
  String get triggerEventPrPublished => 'PR publisert';

  @override
  String get triggerEventPrMerged => 'PR sammenslått';

  @override
  String get triggerEventRepoAdded => 'Arkiv lagt til';

  @override
  String get triggerEventCodeGraphWatch => 'Filendring';

  @override
  String pipelineRunCauseChangedFiles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count endrede filer',
      one: '1 endret fil',
    );
    return '$_temp0';
  }

  @override
  String pipelineRunCauseMorePaths(int count) {
    return '+$count til';
  }

  @override
  String get pipelineRunCauseRescan => 'Endret på disk';

  @override
  String get pipelineRunCauseInitial => 'Første indeks av denne utsjekkingen';

  @override
  String get triggerEventMessageReceived => 'Melding mottatt';

  @override
  String get triggerEventTicketCompleted => 'Sak fullført';

  @override
  String get triggerEventTicketFailed => 'Sak mislyktes';

  @override
  String get triggerEventTicketCancelled => 'Sak avbrutt';

  @override
  String get triggerEventBudgetCrossed => 'Budsjettgrense krysset';

  @override
  String get nodeLibrarySearchHint => 'Søk i noder';

  @override
  String get nodeLibraryNoMatches => 'Ingen matchende noder';

  @override
  String get nodeCategoryFlow => 'Flyt og logikk';

  @override
  String get nodeCategoryPr => 'PR-gjennomgang';

  @override
  String get nodeCategoryAgents => 'Agenter';

  @override
  String get nodeCategoryMessaging => 'Meldinger';

  @override
  String get nodeCategoryCode => 'Kode';

  @override
  String get triggerDisabledTag => 'av';

  @override
  String get pipelineInputTypeRepo => 'Arkiv';

  @override
  String get pipelineRunNoRepos => 'Ingen arkiv i dette arbeidsområdet ennå.';

  @override
  String get ticketingProvider => 'Saksleverandør';

  @override
  String get connectGitHubAndTicketing =>
      'Koble til en kodevert slik at Control Center kan lese pull requests, issues og gjennomganger. Påloggingsinformasjon holdes av serveren din, aldri av denne maskinen.';

  @override
  String get triggerEventTicketAssigned => 'Sak tildelt';

  @override
  String get triggerEventTicketCreated => 'Sak opprettet';

  @override
  String get triggerEventTicketStatusChanged => 'Sakstatus endret';

  @override
  String get triggerEventMeetingRecordingStopped => 'Møteopptak stoppet';

  @override
  String get triggerEventSkillUpdated => 'Ferdighet oppdatert';

  @override
  String get triggerEventSpaceDeleted => 'Område slettet';

  @override
  String get triggerEventSpaceArchived => 'Område arkivert';

  @override
  String get triggerEventSpaceProvisioningChanged =>
      'Klargjøring av område endret';

  @override
  String get triggerEventPrHeadChanged => 'PR-head endret';

  @override
  String get triggerEventEnvironmentStatusChanged => 'Miljøstatus endret';

  @override
  String get triggerEventEnvironmentReady => 'Miljø klart';

  @override
  String get triggerEventEnvironmentDestroyed => 'Miljø fjernet';

  @override
  String get triggerEventEnvironmentProcessExited => 'Miljøprosess avsluttet';

  @override
  String get triggerExternalPrHelp =>
      'En pull-forespørsel åpnet på kodeverten, ikke fra Control Center.';

  @override
  String get triggerPrPublishedHelp =>
      'En pull-forespørsel åpnet fra Control Center eller av en agent.';

  @override
  String get triggerPrStatusChangedHelp =>
      'Flettet, lukket, åpnet, gjenåpnet eller godkjent. Filtrer etter status i inspektøren.';

  @override
  String get triggerPrMergedHelp =>
      'Bare når pull-forespørselen flettes, ikke når den lukkes eller gjenåpnes.';

  @override
  String get triggerRepoAddedHelp =>
      'Et depot knyttes til dette arbeidsområdet.';

  @override
  String get triggerCodeGraphWatchHelp =>
      'En fil i et tilknyttet depot endres på disken.';

  @override
  String get triggerMessageReceivedHelp => 'En ny melding kommer i et område.';

  @override
  String get triggerTicketCreatedHelp =>
      'En sak opprettes i dette arbeidsområdet.';

  @override
  String get triggerTicketStatusChangedHelp =>
      'En sak flytter mellom statuser.';

  @override
  String get triggerTicketCompletedHelp => 'En sak fullføres uten feil.';

  @override
  String get triggerTicketFailedHelp =>
      'Et agentkjøring mislyktes, og saken merkes som mislykket.';

  @override
  String get triggerTicketCancelledHelp =>
      'En sak avbrytes og fortsetter ikke.';

  @override
  String get triggerBudgetCrossedHelp =>
      'En utgiftsgrense for arbeidsområdet overskrides.';

  @override
  String get triggerTicketAssignedHelp =>
      'En sak tildeles en person, agent eller et team.';

  @override
  String get triggerMeetingRecordingStoppedHelp => 'Et møteopptak avsluttes.';

  @override
  String get triggerSkillUpdatedHelp =>
      'En ferdighet installeres eller oppdateres.';

  @override
  String get triggerSpaceDeletedHelp => 'Et samtalerom slettes.';

  @override
  String get triggerSpaceArchivedHelp => 'Et samtalerom arkiveres.';

  @override
  String get triggerSpaceProvisioningChangedHelp =>
      'Klargjøringen av et områdes worktrees starter, fullføres eller mislykkes.';

  @override
  String get triggerPrHeadChangedHelp =>
      'Nye commits pushes til en åpen pull request.';

  @override
  String get triggerEnvironmentStatusChangedHelp =>
      'Et områdemiljø går over til en ny status.';

  @override
  String get triggerEnvironmentReadyHelp =>
      'Et områdemiljø har startet og kan brukes.';

  @override
  String get triggerEnvironmentDestroyedHelp => 'Et områdemiljø rives ned.';

  @override
  String get triggerEnvironmentProcessExitedHelp =>
      'En prosess som kjøres av et miljø, avsluttes.';

  @override
  String get navTickets => 'Saker';

  @override
  String get ticketsTitle => 'Saker';

  @override
  String get newTicket => 'Ny sak';

  @override
  String get noTicketsYet => 'Ingen saker ennå';

  @override
  String get addCollaborator => 'Legg til samarbeidspartner';

  @override
  String get noCollaborators => 'Ingen samarbeidspartnere ennå';

  @override
  String get linkedPullRequests => 'Tilknyttede pull requests';

  @override
  String get noLinkedPullRequests => 'Ingen tilknyttede pull requests ennå';

  @override
  String get stopAgent => 'Stopp agent';

  @override
  String get ticketProperties => 'Egenskaper';

  @override
  String get ticketTabIssue => 'Issue';

  @override
  String get ticketSelectPrompt => 'Velg en sak for å se detaljene';

  @override
  String get unassigned => 'Ikke tildelt';

  @override
  String get ticketStatusBacklog => 'Backlog';

  @override
  String get ticketStatusOpen => 'Å gjøre';

  @override
  String get ticketStatusInProgress => 'Pågår';

  @override
  String get ticketStatusInReview => 'Til gjennomgang';

  @override
  String get ticketStatusDone => 'Ferdig';

  @override
  String get ticketStatusBlocked => 'Blokkert';

  @override
  String get ticketStatusFailed => 'Mislyktes';

  @override
  String get ticketStatusCancelled => 'Avbrutt';

  @override
  String get notificationTicketAssigned => 'Sak tildelt';

  @override
  String get notificationTicketStatusChanged => 'Saksstatus endret';

  @override
  String get priority => 'Prioritet';

  @override
  String get status => 'Status';

  @override
  String get assignee => 'Tildelt';

  @override
  String get labels => 'Etiketter';

  @override
  String get noLabelsYet => 'Ingen etiketter ennå';

  @override
  String get clearLabels => 'Fjern etiketter';

  @override
  String get pipelineStepAgentActivity => 'Agentaktivitet';

  @override
  String get runStatusCompleted => 'Fullført';

  @override
  String get runStatusQueued => 'I kø';

  @override
  String get ticketDescription => 'Beskrivelse';

  @override
  String get ticketPriorityNone => 'Ingen';

  @override
  String get ticketPriorityUrgent => 'Haster';

  @override
  String get ticketPriorityHigh => 'Høy';

  @override
  String get ticketPriorityMedium => 'Middels';

  @override
  String get ticketPriorityLow => 'Lav';

  @override
  String get ticketViewList => 'Liste';

  @override
  String get ticketViewBoard => 'Tavle';

  @override
  String get ticketTitlePlaceholder => 'Issue-tittel';

  @override
  String get ticketDescriptionPlaceholder => 'Legg til beskrivelse…';

  @override
  String get createMore => 'Opprett flere';

  @override
  String selectedCount(int count) {
    return '$count valgt';
  }

  @override
  String get clearSelection => 'Fjern utvalg';

  @override
  String get bulkDeleteTitle => 'Slett saker';

  @override
  String bulkDeleteMessage(int count) {
    return 'Slette $count valgte saker? Dette kan ikke angres.';
  }

  @override
  String get assignTo => 'Tildel til…';

  @override
  String get notificationsTitle => 'Varslinger';

  @override
  String get notificationsTooltip => 'Varslinger';

  @override
  String get notificationsEmpty => 'Du er ajour';

  @override
  String notificationsUnreadCount(int count) {
    return '$count ulest';
  }

  @override
  String get notificationsMarkRead => 'Merk som lest';

  @override
  String get notificationsMarkUnread => 'Merk som ulest';

  @override
  String get notificationsEntryActions => 'Varslingshandlinger';

  @override
  String get markAllRead => 'Merk alle som lest';

  @override
  String get noWorkspace => 'Ingen arbeidsområde';

  @override
  String get selectWorkspace => 'Velg et arbeidsområde';

  @override
  String get navMemory => 'Minne';

  @override
  String get memoryTabFacts => 'Fakta';

  @override
  String get memoryTabPolicies => 'Policyer';

  @override
  String get memoryGraphShowFacts => 'Vis fakta';

  @override
  String get memoryGraphHideFacts => 'Skjul fakta';

  @override
  String get memoryGraphExpandAll => 'Utvid alle fakta';

  @override
  String get memoryGraphCollapseAll => 'Skjul alle fakta';

  @override
  String get memoryTabGraph => 'Kunnskapsgraf';

  @override
  String get memoryNoWorkspace => 'Velg et arbeidsområde for å se minnet.';

  @override
  String get searchArticles => 'Søk i artikler';

  @override
  String get filterAll => 'Alle';

  @override
  String get filterUnread => 'Ulest';

  @override
  String get filterSaved => 'Lagret';

  @override
  String get saveArticle => 'Lagre artikkel';

  @override
  String get removeFromSaved => 'Fjern fra lagret';

  @override
  String get filterBySource => 'Filtrer etter kilde';

  @override
  String get viewAsList => 'Listevisning';

  @override
  String get viewAsGrid => 'Rutenettvisning';

  @override
  String get noMatchingArticles => 'Ingen matchende artikler';

  @override
  String get noMatchingArticlesBody => 'Prøv et annet søk eller kildefilter.';

  @override
  String get allCaughtUp => 'Ajour';

  @override
  String get allCaughtUpBody => 'Ingen uleste artikler — kom tilbake senere.';

  @override
  String get openArticlesInAppDescription =>
      'Åpne lenker i den innebygde leseren i stedet for standardnettleseren.';

  @override
  String get blockAdsTrackersDescription =>
      'Fjern annonser, sporere og infokapsler fra artikler du åpner i leseren.';

  @override
  String get agentQuestionHeader => 'Spørsmål til deg';

  @override
  String get agentQuestionAnsweredLabel => 'Besvart';

  @override
  String get agentQuestionFreeformHint => 'Skriv svaret ditt…';

  @override
  String agentQuestionProgress(int index, int count) {
    return 'Spørsmål $index av $count';
  }

  @override
  String get agentQuestionSkip => 'Hopp over';

  @override
  String get agentQuestionSkippedLabel => 'Hoppet over';

  @override
  String get agentQuestionTimedOutLabel => 'Tidsavbrudd';

  @override
  String get agentQuestionTimeLeft => 'Gjenstående tid til å svare';

  @override
  String get agentQuestionFreeformOptionHint => 'Beskriv med egne ord…';

  @override
  String get reviewRequested => 'Gjennomgang forespurt';

  @override
  String get noRepositoriesConfigured => 'Ingen arkiv konfigurert';

  @override
  String openedAgo(String age) {
    return 'Åpnet $age';
  }

  @override
  String prTimelineOpened(String author) {
    return '$author åpnet denne pull requesten';
  }

  @override
  String prTimelineOpenedWithCommits(String author, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count commits',
      one: '1 commit',
    );
    return '$author åpnet denne pull requesten med $_temp0';
  }

  @override
  String prTimelineRequestedReview(String actor, String reviewers) {
    return '$actor ba om gjennomgang fra $reviewers';
  }

  @override
  String prTimelineRemovedReviewRequest(String actor, String reviewers) {
    return '$actor fjernet gjennomgangsforespørselen for $reviewers';
  }

  @override
  String prTimelineRequestedAndRemovedReview(
    String actor,
    String requested,
    String removed,
  ) {
    return '$actor ba om gjennomgang fra $requested og fjernet gjennomgangsforespørselen for $removed';
  }

  @override
  String prTimelineAddedLabels(String actor, String labels, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'etikettene',
      one: 'etiketten',
    );
    return '$actor la til $_temp0 $labels';
  }

  @override
  String prTimelineRemovedLabels(String actor, String labels, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'etikettene',
      one: 'etiketten',
    );
    return '$actor fjernet $_temp0 $labels';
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
      other: 'etikettene',
      one: 'etiketten',
    );
    String _temp1 = intl.Intl.pluralLogic(
      removedCount,
      locale: localeName,
      other: 'etikettene',
      one: 'etiketten',
    );
    return '$actor la til $_temp0 $added og fjernet $_temp1 $removed';
  }

  @override
  String prTimelineCommitted(String author) {
    return '$author commitet';
  }

  @override
  String prTimelinePushedCommits(String author, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count commits',
      one: '1 commit',
    );
    return '$author pushet $_temp0';
  }

  @override
  String prTimelineApproved(String author) {
    return '$author godkjente disse endringene';
  }

  @override
  String prTimelineChangesRequested(String author) {
    return '$author ba om endringer';
  }

  @override
  String prTimelineApprovedWithComments(String author, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kommentarer',
      one: '1 kommentar',
    );
    return '$author godkjente disse endringene og etterlot $_temp0';
  }

  @override
  String prTimelineChangesRequestedWithComments(String author, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kommentarer',
      one: '1 kommentar',
    );
    return '$author ba om endringer og etterlot $_temp0';
  }

  @override
  String prTimelineReviewedWithComments(String author, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kommentarer',
      one: '1 kommentar',
    );
    return '$author gjennomgikk og etterlot $_temp0';
  }

  @override
  String prTimelineReviewed(String author) {
    return '$author gjennomgikk';
  }

  @override
  String get prTimelineSomeone => 'Noen';

  @override
  String get prHiddenCommentAbuse => 'Denne kommentaren er merket som misbruk.';

  @override
  String get prHiddenCommentOffTopic =>
      'Denne kommentaren er merket som utenfor temaet.';

  @override
  String get prHiddenCommentOutdated =>
      'Denne kommentaren er merket som utdatert.';

  @override
  String get prHiddenCommentResolved => 'Denne kommentaren er merket som løst.';

  @override
  String get prHiddenCommentDuplicate =>
      'Denne kommentaren er merket som duplikat.';

  @override
  String get prHiddenCommentSpam => 'Denne kommentaren er merket som spam.';

  @override
  String get prHiddenCommentLowQuality =>
      'Denne kommentaren er merket som lav kvalitet.';

  @override
  String get prHiddenCommentOther => 'Denne kommentaren er merket som skjult.';

  @override
  String get prHiddenCommentShow => 'Vis kommentar';

  @override
  String get prHiddenCommentHide => 'Skjul kommentar';

  @override
  String updatedAgo(String age) {
    return 'Oppdatert $age';
  }

  @override
  String get checksPassing => 'Sjekker består';

  @override
  String get checksRunning => 'Sjekker kjører';

  @override
  String get needsYourReview => 'Trenger din gjennomgang';

  @override
  String get checks => 'Sjekker';

  @override
  String get noReviewersAssigned => 'Ingen reviewere tildelt';

  @override
  String get noAssignees => 'Ingen tildelte';

  @override
  String get loadingEllipsis => 'Laster…';

  @override
  String get loadingChecks => 'Laster sjekker…';

  @override
  String get noChecksYet => 'Ingen sjekker har kjørt ennå';

  @override
  String get noChangesToReview => 'Ingen endringer å gjennomgå';

  @override
  String prChecksCountFailed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count feilet',
      one: '1 feilet',
    );
    return '$_temp0';
  }

  @override
  String prChecksCountRunning(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kjører',
      one: '1 kjører',
    );
    return '$_temp0';
  }

  @override
  String prChecksCountSkipped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hoppet over',
      one: '1 hoppet over',
    );
    return '$_temp0';
  }

  @override
  String prChecksCountCancelled(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count avbrutt',
      one: '1 avbrutt',
    );
    return '$_temp0';
  }

  @override
  String prChecksCountNeutral(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nøytrale',
      one: '1 nøytral',
    );
    return '$_temp0';
  }

  @override
  String prChecksCountPassed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bestått',
      one: '1 bestått',
    );
    return '$_temp0';
  }

  @override
  String get prChecksOpenActions => 'Åpne alle sjekker';

  @override
  String get prChecksFixWithAgent => 'Fiks alle med agent';

  @override
  String prChecksMoreFailed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count feilede sjekker til',
      one: '1 feilet sjekk til',
    );
    return '$_temp0';
  }

  @override
  String get prCheckConclusionTimedOut => 'Tidsavbrutt';

  @override
  String get prCheckConclusionActionRequired => 'Krever handling';

  @override
  String get prCheckRerun => 'Kjør på nytt';

  @override
  String prCheckRerunNamed(String name) {
    return 'Kjør $name på nytt';
  }

  @override
  String prCheckRerunFailed(String name) {
    return 'Kunne ikke kjøre $name på nytt';
  }

  @override
  String get prCheckRerunNotRerunnable =>
      'Denne sjekken kan ikke kjøres på nytt herfra. Bare en feilet eller avbrutt GitHub Actions-jobb for siste commit kan det.';

  @override
  String get prCheckRerunForbidden =>
      'GitHub tillot ikke ny kjøring. Du trenger skrivetilgang til arkivet, og GitHub-appen trenger lese- og skrivetilgang til Actions.';

  @override
  String get showMore => 'Vis mer';

  @override
  String get showLess => 'Vis mindre';

  @override
  String get backToPullRequests => 'Tilbake til pull requests';

  @override
  String get pullRequestNotFound => 'Pull request ikke funnet';

  @override
  String get pullRequestNotFoundBody =>
      'Den kan ha blitt slått sammen, lukket eller flyttet.';

  @override
  String get couldntLoadPullRequest => 'Kunne ikke laste denne pull requesten';

  @override
  String get showDetails => 'Vis detaljer';

  @override
  String get noDescriptionProvided => 'Ingen beskrivelse oppgitt.';

  @override
  String get factsHint =>
      'Fakta vises her etter hvert som agentene dine lærer.';

  @override
  String get noFactsMatch => 'Ingen fakta matcher søket ditt';

  @override
  String get memoryLoadError => 'Kunne ikke laste minne';

  @override
  String get sortRecent => 'Nylig';

  @override
  String get sortConfidence => 'Sikkerhet';

  @override
  String get confidenceTooltip =>
      'Hvor sikre agenter er på at dette faktumet er sant, fra 0 til 100 %.';

  @override
  String get supersededTooltip => 'Et nyere faktum har erstattet dette.';

  @override
  String get domain => 'Domene';

  @override
  String get fitToView => 'Tilpass til visning';

  @override
  String get project => 'Prosjekt';

  @override
  String get newProject => 'Nytt prosjekt';

  @override
  String get editProject => 'Rediger prosjekt';

  @override
  String get deleteProject => 'Slett prosjekt';

  @override
  String get noProject => 'Ingen prosjekt';

  @override
  String get allTickets => 'Alle saker';

  @override
  String get projectNamePlaceholder => 'Prosjektnavn';

  @override
  String get projectDescriptionPlaceholder => 'Beskrivelse (valgfritt)';

  @override
  String get projectColorLabel => 'Farge';

  @override
  String get noProjectsYet => 'Ingen prosjekter ennå';

  @override
  String get projectTicketsEmpty => 'Ingen saker i dette prosjektet ennå';

  @override
  String get createProject => 'Opprett prosjekt';

  @override
  String projectProgress(int done, int total) {
    return '$done av $total ferdig';
  }

  @override
  String deleteProjectConfirm(String name) {
    return 'Slette «$name»? Sakene beholdes og fjernes fra prosjektet.';
  }

  @override
  String get projectStatusActive => 'Aktiv';

  @override
  String get projectStatusCompleted => 'Fullført';

  @override
  String get projectStatusArchived => 'Arkivert';

  @override
  String get markProjectCompleted => 'Merk som fullført';

  @override
  String get markProjectActive => 'Merk som aktiv';

  @override
  String get archiveProject => 'Arkiver';

  @override
  String get restoreProject => 'Gjenopprett';

  @override
  String get relations => 'Relasjoner';

  @override
  String get relateTo => 'Relater til';

  @override
  String get relationSubIssueOf => 'Underissue av…';

  @override
  String get relationParentOf => 'Overordnet av…';

  @override
  String get relationBlockedBy => 'Blokkert av…';

  @override
  String get relationBlocking => 'Blokkerer…';

  @override
  String get relationRelatedTo => 'Relatert til…';

  @override
  String get relationDuplicateOf => 'Duplikat av…';

  @override
  String get relationGroupParent => 'Overordnet';

  @override
  String get relationGroupSubIssues => 'Underissues';

  @override
  String get relationGroupBlockedBy => 'Blokkert av';

  @override
  String get relationGroupBlocking => 'Blokkerer';

  @override
  String get relationGroupRelated => 'Relatert';

  @override
  String get relationGroupDuplicateOf => 'Duplikat av';

  @override
  String get relationGroupDuplicatedBy => 'Duplisert av';

  @override
  String get copyId => 'Kopier ID';

  @override
  String get ticketIdCopied => 'Kopierte saks-ID';

  @override
  String get searchTicketsHint => 'Søk i saker…';

  @override
  String get noMatchingTickets => 'Ingen saker matcher';

  @override
  String get clearAll => 'Fjern alle';

  @override
  String reviewSummary(int prs, int repos) {
    String _temp0 = intl.Intl.pluralLogic(
      prs,
      locale: localeName,
      other: '$prs PR-er',
      one: '1 PR',
    );
    String _temp1 = intl.Intl.pluralLogic(
      repos,
      locale: localeName,
      other: '$repos arkiv',
      one: '1 arkiv',
    );
    return '$_temp0 venter på gjennomgangen din på tvers av $_temp1';
  }

  @override
  String get manageWorkspacesSubtitle =>
      'Gi et arbeidsområde nytt navn og endre merket — velg ett til venstre for å redigere det.';

  @override
  String workspaceReposMembers(int repos, int members) {
    String _temp0 = intl.Intl.pluralLogic(
      repos,
      locale: localeName,
      other: '$repos repoer',
      one: '1 repo',
      zero: 'Ingen repoer',
    );
    String _temp1 = intl.Intl.pluralLogic(
      members,
      locale: localeName,
      other: '$members medlemmer',
      one: '1 medlem',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String get workspaceFactMembers => 'Medlemmer';

  @override
  String get identity => 'Identitet';

  @override
  String get uploadImage => 'Last opp bilde';

  @override
  String get failedToSaveLogo =>
      'Kunne ikke lagre logobildet. Sørg for at appen kan lese den valgte filen.';

  @override
  String get workspaceLogoHint =>
      'PNG, JPG eller GIF opptil 2 MB. Ellers bruker vi initialen til arbeidsområdet.';

  @override
  String get workspaceNameFieldHelp =>
      'Vises i bytteren, brødsmulen og på hver skjerm.';

  @override
  String get dangerZone => 'Faresone';

  @override
  String get deleteThisWorkspace => 'Slett dette arbeidsområdet';

  @override
  String deleteWorkspaceLongDescription(String name) {
    return 'Fjerner $name permanent, inkludert arkivtilkoblinger, agenter og minne. Dette kan ikke angres.';
  }

  @override
  String get discard => 'Forkast';

  @override
  String discardChangesQuestion(String name) {
    return 'Forkaste ulagrede endringer i $name?';
  }

  @override
  String get workspaceUpdated => 'Arbeidsområde oppdatert';

  @override
  String get editTitle => 'Rediger tittel';

  @override
  String get editDescription => 'Rediger beskrivelse';

  @override
  String get addDescription => 'Legg til en beskrivelse';

  @override
  String get prTitlePlaceholder => 'Tittel';

  @override
  String get prBodyPlaceholder => 'Skriv en beskrivelse';

  @override
  String get write => 'Skriv';

  @override
  String get overview => 'Oversikt';

  @override
  String get noFilesChanged => 'Ingen filer endret';

  @override
  String get diff => 'Diff';

  @override
  String get preview => 'Forhåndsvisning';

  @override
  String get imageDiffModeTwoUp => 'Side om side';

  @override
  String get imageDiffModeSwipe => 'Sveip';

  @override
  String get imageDiffModeDifference => 'Differanse';

  @override
  String imageDiffChangedPercent(String percent) {
    return '$percent % endret';
  }

  @override
  String get imageDiffPictures => 'Bilder';

  @override
  String get imageDiffSource => 'Kilde';

  @override
  String get imageDiffDeleted => 'Slettet';

  @override
  String get imageDiffAdded => 'Lagt til';

  @override
  String imageDiffDimensions(int width, int height) {
    return 'B: ${width}px | H: ${height}px';
  }

  @override
  String get outdated => 'Utdatert';

  @override
  String get outdatedComments => 'Utdaterte kommentarer';

  @override
  String outdatedCountLabel(int count) {
    return '$count utdaterte';
  }

  @override
  String get prTemplateLabel => 'Mal';

  @override
  String get prTemplateDefault => 'Standard';

  @override
  String get addReviewers => 'Legg til reviewere';

  @override
  String get reRequestReview => 'Be om ny gjennomgang';

  @override
  String reRequestReviewFor(String label) {
    return 'Be om ny gjennomgang fra $label';
  }

  @override
  String get addAssignees => 'Legg til tildelte';

  @override
  String get addLabels => 'Legg til etiketter';

  @override
  String get searchLabels => 'Søk etter etiketter…';

  @override
  String get noMatchingLabels => 'Ingen samsvarende etiketter';

  @override
  String removeLabel(String label) {
    return 'Fjern $label';
  }

  @override
  String get searchUsers => 'Søk etter personer…';

  @override
  String get searchReviewers => 'Søk etter personer og team…';

  @override
  String get usersSectionLabel => 'Personer';

  @override
  String get userStatusBusy => 'Opptatt';

  @override
  String get teamsSectionLabel => 'Team';

  @override
  String get suggestedReviewers => 'Foreslåtte reviewere';

  @override
  String get noMatchingUsers => 'Ingen matchende personer';

  @override
  String get noMatchingReviewers => 'Ingen treff';

  @override
  String get requiredByCodeOwners => 'Påkrevd av code owners';

  @override
  String get reviewRequestedWhenReady =>
      'Gjennomgang forespørres når den er merket klar';

  @override
  String get codeOwnerOfFile => 'Du er code owner for denne filen';

  @override
  String get prFilterOwnedFilesOnly => 'Bare filer der jeg er code owner';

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
  String get markdownHeading => 'Overskrift';

  @override
  String get markdownBulletList => 'Punktliste';

  @override
  String get markdownChecklist => 'Sjekkliste';

  @override
  String get markdownCode => 'Kode';

  @override
  String get markdownLink => 'Lenke';

  @override
  String get markdownQuote => 'Sitat';

  @override
  String get markdownTabIndentHint =>
      'Tab setter inn innrykk her. Trykk Esc, og deretter Tab for å gå til neste kontroll.';

  @override
  String get messageAuthorYou => 'Deg';

  @override
  String systemMessageLabel(String content) {
    return 'System: $content';
  }

  @override
  String retryUploadNamed(String name) {
    return 'Prøv opplasting av $name på nytt';
  }

  @override
  String selectItemNamed(String name) {
    return 'Velg $name';
  }

  @override
  String get linkPullRequest => 'Koble pull request';

  @override
  String get addRelation => 'Legg til relasjon';

  @override
  String get playbackPosition => 'Avspillingsposisjon';

  @override
  String get prNewChangesRefreshDiff => 'Nye endringer – Oppdater diff';

  @override
  String get notificationsDeliverySchedule => 'Leveringsplan';

  @override
  String get notificationsDeliveryScheduleSubtitle =>
      'Hvordan varslinger som ikke haster, samles og leveres.';

  @override
  String get notificationsDeliveryRealtime => 'Sanntid';

  @override
  String get notificationsDeliveryEvery2Hours => 'Hver 2. time';

  @override
  String get notificationsDeliveryDailyDigest => 'Daglig oppsummering';

  @override
  String get notificationsQuietHours => 'Stille timer';

  @override
  String notificationsQuietHoursOn(String start, String end) {
    return 'Varslinger som ikke haster, holdes tilbake $start–$end.';
  }

  @override
  String get notificationsQuietHoursOff =>
      'Varslinger som ikke haster, leveres når som helst.';

  @override
  String get toolCalls => 'Verktøykall';

  @override
  String get markdownSupported => 'Markdown støttes';

  @override
  String get markdownAttachImages => 'Klikk for å legge til bilder';

  @override
  String failedToUpdateTitle(String error) {
    return 'Kunne ikke oppdatere tittel: $error';
  }

  @override
  String failedToUpdateDescription(String error) {
    return 'Kunne ikke oppdatere beskrivelse: $error';
  }

  @override
  String failedToUpdateReviewers(String error) {
    return 'Kunne ikke oppdatere reviewere: $error';
  }

  @override
  String failedToUpdateAssignees(String error) {
    return 'Kunne ikke oppdatere tildelte: $error';
  }

  @override
  String failedToUpdateLabels(String error) {
    return 'Kunne ikke oppdatere etiketter: $error';
  }

  @override
  String get discardChangesConfirm => 'Forkaste endringene dine?';

  @override
  String get newPr => 'Ny PR';

  @override
  String get openPullRequest => 'Åpne en pull request';

  @override
  String get composePrSubtitle =>
      'Fra en gren du har pushet — ingen agenter eller saker involvert';

  @override
  String get createAsDraft => 'Opprett som utkast';

  @override
  String get composePrPickBranches =>
      'Velg en base- og sammenligningsgren for å forhåndsvise endringene.';

  @override
  String get composePrNothingToCompare =>
      'Det er ingen endringer mellom disse grenene.';

  @override
  String get repository => 'Arkiv';

  @override
  String get baseBranchLabel => 'Base';

  @override
  String get compareBranchLabel => 'Sammenlign';

  @override
  String get selectBranch => 'Velg en gren';

  @override
  String get navMeetings => 'Møter';

  @override
  String get meetingsNoWorkspace => 'Velg et arbeidsområde for å se møter.';

  @override
  String get meetingsEmpty => 'Ingen møter ennå';

  @override
  String get meetingsEmptyHint =>
      'Ta opp det første møtet — lyden blir på denne enheten, og agenten gjør det om til notater, beslutninger og tiltak.';

  @override
  String get meetingNotesHint =>
      'Skriv raske notater — agenten utvider dem etter møtet.';

  @override
  String get meetingSpeakerMe => 'Deg';

  @override
  String get meetingStatusRecording => 'Tar opp';

  @override
  String get meetingStatusPaused => 'På pause';

  @override
  String get meetingStatusProcessing => 'Behandler';

  @override
  String get meetingStatusDone => 'Ferdig';

  @override
  String get meetingStatusFailed => 'Mislyktes';

  @override
  String get meetingsSubtitle =>
      'Tatt opp og transkribert på denne enheten, deretter oppsummert av en agent.';

  @override
  String get meetingsRecordMeeting => 'Ta opp møte';

  @override
  String meetingsProcessingNow(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count behandles nå',
      one: '1 behandles nå',
    );
    return '$_temp0';
  }

  @override
  String get meetingsLiveOpen => 'Åpne opptak';

  @override
  String get meetingTemplateShort => 'Mal';

  @override
  String get meetingsFilterAll => 'Alle';

  @override
  String get meetingsFilterDone => 'Ferdig';

  @override
  String get meetingsFilterProcessing => 'Behandler';

  @override
  String get meetingsSearchHint => 'Filtrer etter tittel, person, app…';

  @override
  String get meetingsBucketToday => 'I dag';

  @override
  String get meetingsBucketYesterday => 'I går';

  @override
  String get meetingsBucketEarlierThisWeek => 'Tidligere denne uken';

  @override
  String get meetingsBucketLastWeek => 'Forrige uke';

  @override
  String get meetingsBucketOlder => 'Eldre';

  @override
  String meetingsDecisionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count beslutninger',
      one: '1 beslutning',
    );
    return '$_temp0';
  }

  @override
  String meetingsActionItemsProgress(int done, int total) {
    return '$done / $total tiltak';
  }

  @override
  String get meetingsTranscribing => 'transkriberer og oppsummerer…';

  @override
  String get meetingsOpenAction => 'Åpne';

  @override
  String get meetingsStopProcessing => 'Stopp';

  @override
  String get meetingsStillTranscribing =>
      'Transkriberer fortsatt — sammendraget vises når det er ferdig.';

  @override
  String get meetingsNoMatch => 'Ingen møter matcher';

  @override
  String get meetingsNoMatchHint => 'Prøv et annet filter eller søkeord.';

  @override
  String get meetingBackAllMeetings => 'Alle møter';

  @override
  String get meetingReRunSummary => 'Kjør sammendrag på nytt';

  @override
  String get meetingExport => 'Eksporter';

  @override
  String get meetingAugmentingBanner =>
      'Utvider notatene dine fra transkriptet — henter ut beslutninger og tiltak…';

  @override
  String get meetingTabNotes => 'Notater';

  @override
  String get meetingTabTranscript => 'Transkript';

  @override
  String get meetingTabActionItems => 'Tiltak';

  @override
  String get meetingTabDecisions => 'Beslutninger';

  @override
  String get meetingNotesEnhancedToggle => 'Forbedret';

  @override
  String get meetingNotesYoursToggle => 'Dine notater';

  @override
  String get meetingEnhancedByAgent => 'Forbedret av agent · fra transkript';

  @override
  String get meetingEnhancedPending =>
      'Agenten jobber fortsatt med dette sammendraget.';

  @override
  String get meetingNotesEmpty => 'Ingen forbedrede notater ennå.';

  @override
  String get meetingNotesSavedLocally => 'Lagret lokalt';

  @override
  String get meetingNotesSaving => 'Lagrer…';

  @override
  String get meetingViewFullTranscript => 'Vis hele transkriptet';

  @override
  String get meetingTranscriptSearchHint => 'Søk i transkriptet…';

  @override
  String get meetingSpeakerEveryone => 'Alle';

  @override
  String get meetingSpeakerOthers => 'Andre';

  @override
  String get meetingTranscriptEmpty => 'Ingen transkript ennå.';

  @override
  String get meetingActionItemsEmpty => 'Ingen tiltak hentet ut.';

  @override
  String get meetingActionItemFrom => 'fra dette møtet';

  @override
  String get meetingCreateTicket => 'Opprett sak';

  @override
  String meetingTicketCreated(String key) {
    return 'Sak $key opprettet og sendt.';
  }

  @override
  String get meetingTicketFailed => 'Kunne ikke opprette saken.';

  @override
  String get meetingDecisionsEmpty => 'Ingen beslutninger logget.';

  @override
  String get meetingEditTitle => 'Rediger tittel';

  @override
  String get meetingTitleLabel => 'Tittel';

  @override
  String get meetingAddActionItem => 'Legg til tiltak';

  @override
  String get meetingEditActionItem => 'Rediger tiltak';

  @override
  String get meetingDeleteActionItem => 'Slett tiltak';

  @override
  String get meetingActionItemContentLabel => 'Tiltak';

  @override
  String get meetingActionItemContentHint => 'Hva må skje?';

  @override
  String get meetingActionItemOwnerLabel => 'Eier';

  @override
  String get meetingActionItemOwnerHint => 'Hvem er ansvarlig? (valgfritt)';

  @override
  String get meetingAddDecision => 'Legg til beslutning';

  @override
  String get meetingEditDecision => 'Rediger beslutning';

  @override
  String get meetingDeleteDecision => 'Slett beslutning';

  @override
  String get meetingDecisionContentLabel => 'Beslutning';

  @override
  String get meetingDecisionContentHint => 'Hva ble besluttet?';

  @override
  String get meetingReRunStarted =>
      'Kjører oppsummereren på transkriptet på nytt…';

  @override
  String get meetingReRunNoTranscript =>
      'Det er ingen transkript å oppsummere ennå.';

  @override
  String get meetingNotesEmptyDescription =>
      'Lag dem fra transkriptet, eller skriv dine egne.';

  @override
  String get meetingNotesGenerate => 'Lag notater';

  @override
  String get meetingNotesWriteOwn => 'Skriv dine egne';

  @override
  String get meetingNothingTranscribed => 'Ingenting ble transkribert.';

  @override
  String get meetingNothingTranscribedDescription =>
      'Det er ingen transkript å oppsummere, men du kan fortsatt føre dine egne notater.';

  @override
  String get meetingOverviewSpeakers => 'Talere';

  @override
  String get meetingOverviewSpeakersEmpty =>
      'Taletid per taler vises når det finnes et transkript.';

  @override
  String meetingOverviewMoreSpeakers(int count) {
    return '+$count til';
  }

  @override
  String meetingOverviewSpeakerShare(
    String name,
    String share,
    String duration,
  ) {
    return '$name: $share av taletiden, $duration';
  }

  @override
  String get meetingOverviewActionItemsAllDone => 'Alle tiltak er fullført.';

  @override
  String meetingOverviewViewAll(int count) {
    return 'Vis alle ($count)';
  }

  @override
  String get meetingExportCopied =>
      'Notater kopiert til utklippstavlen som Markdown.';

  @override
  String get meetingExportSaved => 'Møte eksportert.';

  @override
  String meetingExportFailed(String error) {
    return 'Eksport mislyktes: $error';
  }

  @override
  String get meetingExportNothing => 'Det er ingenting å eksportere ennå.';

  @override
  String get meetingPlaybackPlay => 'Spill av';

  @override
  String get meetingPlaybackPause => 'Pause';

  @override
  String get meetingPlaybackUnavailable =>
      'Lydavspilling er utilgjengelig på denne enheten.';

  @override
  String get meetingDetectedTitle => 'Møte oppdaget';

  @override
  String meetingDetectedSubtitle(String label) {
    return 'Ser ut som «$label» pågår. Ta det opp?';
  }

  @override
  String get meetingDetectedSubtitleGeneric =>
      'Ser ut som et møte pågår. Ta det opp?';

  @override
  String get meetingDetectedDismiss => 'Avvis';

  @override
  String get meetingAutoStopTitle =>
      'Dette møtet ser ut til å være over. Stoppe opptaket?';

  @override
  String get meetingAutoStopStop => 'Stopp';

  @override
  String get meetingAutoStopKeep => 'Fortsett opptak';

  @override
  String get meetingAutoDetect => 'Oppdag møter automatisk';

  @override
  String get meetingAutoDetectDescription =>
      'Følg med på kalenderen og konferanseapper og tilby å ta opp når et møte starter.';

  @override
  String get meetingsRecordingCrumb => 'Tar opp…';

  @override
  String get meetingRecordTitleHint => 'Møtetittel';

  @override
  String get meetingRecordTappingLabel => 'Tar opp:';

  @override
  String get meetingRecordMic => 'Mikrofon';

  @override
  String get meetingRecordSystemAudio => 'Systemlyd';

  @override
  String get meetingRecordPause => 'Pause';

  @override
  String get meetingRecordResume => 'Fortsett';

  @override
  String get meetingRecordStop => 'Stopp og oppsummer';

  @override
  String get meetingRecordYourNotes => 'Dine notater';

  @override
  String get meetingRecordNotesPlaceholder =>
      'Skriv mens du lytter. Noen fragmenter er nok — når du stopper, utvider agenten dem med transkriptet.';

  @override
  String get meetingRecordLiveTranscript => 'Live-transkript';

  @override
  String get meetingRecordDecoding => 'dekoder på enheten';

  @override
  String get meetingRecordListening =>
      'Lytter… tale vises her innen et sekund eller to, merket Deg / Andre.';

  @override
  String get meetingRecordPausedHint =>
      'På pause — lyd ignoreres til du fortsetter.';

  @override
  String get meetingRecordNotActive => 'Ingen aktivt opptak.';

  @override
  String get meetingHudRecording => 'tar opp';

  @override
  String get meetingHudPaused => 'på pause';

  @override
  String get meetingHudOpen => 'Åpne';

  @override
  String get meetingHudStop => 'Stopp';

  @override
  String get meetingToolbarPopOut => 'Løsne';

  @override
  String get meetingToolbarHoldToStop => 'Hold for å stoppe opptak';

  @override
  String get meetingToolbarSemanticLabel => 'Verktøylinje for møteopptak';

  @override
  String get orchestrate => 'Orkestrer';

  @override
  String get messageFailed => 'Kjøring mislyktes';

  @override
  String get turnLimitReached =>
      'Stoppet ved turgrensen — svar for å fortsette';

  @override
  String get retried => 'Prøvd på nytt';

  @override
  String replyingTo(String name) {
    return 'svarer $name';
  }

  @override
  String get transcriptThinking => 'Tenker…';

  @override
  String transcriptThoughtFor(String duration) {
    return 'Tenkte i $duration';
  }

  @override
  String get transcriptStatusMakingEdits => 'Gjør endringer…';

  @override
  String get transcriptStatusReadingFiles => 'Leser filer…';

  @override
  String get transcriptStatusSearching => 'Søker i kodebasen…';

  @override
  String get transcriptStatusRunningCommands => 'Kjører kommandoer…';

  @override
  String get transcriptStatusResponding => 'Svarer…';

  @override
  String transcriptStatusRunningTool(String tool) {
    return 'Kjører $tool…';
  }

  @override
  String get transcriptInput => 'Inndata';

  @override
  String get transcriptOutput => 'Utdata';

  @override
  String get transcriptErrorLabel => 'Feil';

  @override
  String get transcriptSandboxBlocked => 'Sandkassen blokkerte en handling';

  @override
  String transcriptShowFullOutput(int kb) {
    return 'Vis all utdata (+$kb KB)';
  }

  @override
  String transcriptShowAllLines(int count) {
    return 'Vis alle $count linjer';
  }

  @override
  String transcriptShowingFirstLines(int count) {
    return 'Viser de første $count linjene';
  }

  @override
  String get transcriptGrepNoMatches => 'Ingen treff';

  @override
  String transcriptGrepStats(int matches, int files) {
    String _temp0 = intl.Intl.pluralLogic(
      matches,
      locale: localeName,
      other: '$matches treff',
      one: '1 treff',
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
  String get meetingRenameSpeakerTooltip => 'Gi taler nytt navn';

  @override
  String get meetingRenameSpeakerTitle => 'Gi taler nytt navn';

  @override
  String get meetingSpeakerNameLabel => 'Navn';

  @override
  String get meetingSpeakerSuggestFromCalendar => 'Fra dette møtets inviterte';

  @override
  String get meetingRenameSpeakerApplyAll =>
      'Bruk på alle blokker fra denne taleren';

  @override
  String get meetingRenameSpeakerScopeHint =>
      'Når av, omdøpes bare den valgte linjen.';

  @override
  String get meetingLinkEvent => 'Knytt til hendelse';

  @override
  String get meetingChangeEvent => 'Bytt hendelse';

  @override
  String get meetingLinkEventTitle => 'Knytt til en kalenderhendelse';

  @override
  String get meetingLinkEventSearchHint => 'Søk i hendelser';

  @override
  String get meetingLinkEventEmpty => 'Ingen nærliggende kalenderhendelser';

  @override
  String get meetingUnlinkEvent => 'Fjern tilknytning';

  @override
  String get calendarLinkExistingMeeting => 'Knytt til eksisterende møte';

  @override
  String get calendarLinkMeetingTitle => 'Knytt et møte';

  @override
  String get calendarLinkMeetingSearchHint => 'Søk i møter';

  @override
  String get calendarLinkMeetingEmpty => 'Ingen møter å knytte';

  @override
  String get meetingRenameSpeakerFailed => 'Kunne ikke gi taleren nytt navn';

  @override
  String get calendarLinkUpdateFailed => 'Kunne ikke oppdatere kalenderlenken';

  @override
  String get rename => 'Gi nytt navn';

  @override
  String get notNow => 'Ikke nå';

  @override
  String get meetingSaveVoiceProfileTitle => 'Lagre stemmeprofil?';

  @override
  String meetingSaveVoiceProfileBody(String name) {
    return 'Gjenkjenn $name automatisk i fremtidige møter ved å lagre stemmeavtrykket.';
  }

  @override
  String meetingVoiceProfileSaved(String name) {
    return 'Lagret stemmeprofil for $name';
  }

  @override
  String get meetingVoiceProfileSaveFailed => 'Kunne ikke lagre stemmeprofilen';

  @override
  String get voiceProfilesSection => 'Stemmeprofiler';

  @override
  String get voiceProfilesDescription =>
      'Lagrede stemmer gjenkjennes automatisk i fremtidige møter.';

  @override
  String get voiceProfilesEmpty =>
      'Ingen lagrede stemmer ennå. Gi en taler navn i et møtetranskript, og velg «Lagre stemmeprofil».';

  @override
  String voiceProfileSamples(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count prøver',
      one: '1 prøve',
    );
    return '$_temp0';
  }

  @override
  String get renameVoiceProfileTitle => 'Gi stemmeprofil nytt navn';

  @override
  String get deleteVoiceProfileTitle => 'Slette stemmeprofil?';

  @override
  String deleteVoiceProfileBody(String name) {
    return 'Stoppe gjenkjenning av $name? Det lagrede stemmeavtrykket fjernes. Navn som allerede er brukt i tidligere møter, beholdes.';
  }

  @override
  String get connectedLabel => 'Tilkoblet';

  @override
  String get ideTabGeneral => 'Generelt';

  @override
  String get ideTabExplorer => 'Utforsker';

  @override
  String get ideTabSourceControl => 'Kildekontroll';

  @override
  String get generalSectionTodos => 'Gjøremål';

  @override
  String get generalSectionGoals => 'Mål';

  @override
  String get goalRunStatusActive => 'Aktiv';

  @override
  String get goalRunStatusPaused => 'På pause';

  @override
  String get goalRunStatusCompleted => 'Fullført';

  @override
  String get goalRunStatusFailed => 'Mislyktes';

  @override
  String get goalRunStatusCancelled => 'Avbrutt';

  @override
  String get goalRunStatusBudgetExhausted => 'Budsjett brukt opp';

  @override
  String get goalRunPause => 'Sett mål på pause';

  @override
  String get goalRunResume => 'Fortsett mål';

  @override
  String goalRunResumeRaise(String cap) {
    return 'Fortsett · hev taket til $cap';
  }

  @override
  String get goalRunStop => 'Stopp mål';

  @override
  String get generalSectionAgents => 'Agenter';

  @override
  String get generalSectionTerminals => 'Terminaler';

  @override
  String get generalTodosEmpty => 'Ingen gjøremål ennå';

  @override
  String agentsPanelStopChild(String title) {
    return 'Stopp $title';
  }

  @override
  String get agentMessageKindQuestion => 'Spørsmål';

  @override
  String get agentMessageKindAnswer => 'Svar';

  @override
  String get agentMessageKindProgress => 'Fremdrift';

  @override
  String get agentMessageKindReport => 'Rapport';

  @override
  String agentMessageRowSemantics(String from, String to) {
    return 'Melding fra $from til $to';
  }

  @override
  String agentMessageOpenConversation(String title) {
    return 'Åpne $title';
  }

  @override
  String get generalTerminalsEmpty => 'Ingen terminaler åpne';

  @override
  String get generalSectionBrowsers => 'Nettlesere';

  @override
  String get generalSectionComputers => 'Datamaskiner';

  @override
  String get generalBrowsersEmpty => 'Ingen nettlesere åpne';

  @override
  String get generalComputersEmpty => 'Ingen datamaskiner åpne';

  @override
  String get generalSectionPhones => 'Telefoner';

  @override
  String get generalPhonesEmpty => 'Ingen telefoner åpne';

  @override
  String get pauseAgent => 'Sett agent på pause';

  @override
  String get resumeAgent => 'Fortsett agent';

  @override
  String get agentCannotPause =>
      'Denne agenten kan ikke settes på pause — stopp den i stedet.';

  @override
  String get goalClear => 'Fjern mål';

  @override
  String get undoLabelGoalClear => 'fjern mål';

  @override
  String get todoStatusPending => 'Ikke startet';

  @override
  String get todoStatusInProgress => 'Pågår';

  @override
  String get todoStatusCompleted => 'Ferdig';

  @override
  String get reorderTodo => 'Endre rekkefølge på gjøremål';

  @override
  String get focusTerminal => 'Fokuser terminal';

  @override
  String get focusMachine => 'Fokuser maskin';

  @override
  String get focusBrowser => 'Fokuser nettleser';

  @override
  String get todoEditorTitle => 'Rediger gjøremål';

  @override
  String get todoEditorHint =>
      'Ett punkt per linje. Bruk - [ ] for ventende, - [~] for pågår, - [x] for ferdig.';

  @override
  String get todoNeedsText => 'Legg til noe tekst etter kommandoen';

  @override
  String get todoNotFound => 'Ingen matchende gjøremål';

  @override
  String get todoCleared => 'Tømte gjøremålslisten';

  @override
  String get todoNothingToCopy => 'Ingenting å kopiere';

  @override
  String todoAdded(String content) {
    return 'La til «$content»';
  }

  @override
  String todoStarted(String content) {
    return 'Startet «$content»';
  }

  @override
  String todoCompleted(String content) {
    return 'Fullførte «$content»';
  }

  @override
  String todoRemoved(String content) {
    return 'Fjernet «$content»';
  }

  @override
  String todoCopied(int count) {
    return 'Kopierte $count elementer';
  }

  @override
  String todoImported(int count) {
    return 'Importerte $count elementer';
  }

  @override
  String todoUnknownSubcommand(String name) {
    return 'Ukjent gjøremålskommando «$name»';
  }

  @override
  String get terminal => 'Terminal';

  @override
  String get ideCloseTab => 'Lukk fane';

  @override
  String get ideReopenClosedTab => 'Åpne lukket fane på nytt';

  @override
  String get ideSplitEditor => 'Del redigerer';

  @override
  String get ideSplitRight => 'Del til høyre';

  @override
  String get ideSplitDown => 'Del ned';

  @override
  String get ideSplitLeft => 'Del til venstre';

  @override
  String get ideSplitUp => 'Del opp';

  @override
  String get ideCloseGroup => 'Lukk gruppe';

  @override
  String get ideCloseOthers => 'Lukk andre';

  @override
  String get ideCloseToRight => 'Lukk til høyre';

  @override
  String get ideCloseSaved => 'Lukk lagrede';

  @override
  String get ideCloseAll => 'Lukk alle';

  @override
  String get ideSplit => 'Del';

  @override
  String get ideToggleSidebar => 'Slå sidestolpe av/på';

  @override
  String get ideNewTab => 'Åpne redigerer';

  @override
  String get ideNewTabMenu => 'Ny fane';

  @override
  String ideReviewCodeInRepo(String repo) {
    return 'Gjennomgå kode ($repo)';
  }

  @override
  String get ideRevertConfirmTitle => 'Tilbakestill endringer';

  @override
  String get ideRevertUntracked => 'Usporede filer kan ikke tilbakestilles';

  @override
  String get ideRevertFailed =>
      'Kunne ikke tilbakestille filene. Samtalens worktree kan være utilgjengelig.';

  @override
  String ideRevertSomeSkipped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count filer',
      one: '1 fil',
    );
    return '$_temp0 kunne ikke tilbakestilles (usporet).';
  }

  @override
  String get ideSearchMatchCase => 'Skill mellom store og små bokstaver';

  @override
  String get ideSearchWholeWord => 'Hele ord';

  @override
  String get ideSearchRegex => 'Regex';

  @override
  String get ideSearchFilters => 'Søkefiltre';

  @override
  String get ideSearchFilesToInclude => 'Filer som skal tas med';

  @override
  String get ideSearchFilesToExclude => 'Filer som skal utelates';

  @override
  String get ideNoOpenTabs => 'Ingen åpne faner — bruk + for å åpne';

  @override
  String get ideBrowserAddressHint => 'Skriv inn adresse eller søk';

  @override
  String get ideSimpleWebBrowser => 'Enkel nettleser';

  @override
  String get ideWebBrowser => 'Nettleser';

  @override
  String get ideBrowserEnterUrl =>
      'Skriv inn en URL i adressefeltet for å begynne å surfe';

  @override
  String get ideCodeServer => 'Redigerer';

  @override
  String ideUnsavedChangesTitle(String fileName) {
    return 'Lagre endringer i $fileName?';
  }

  @override
  String get ideUnsavedChangesBody =>
      'Endringene dine går tapt hvis du ikke lagrer dem.';

  @override
  String get ideDontSave => 'Ikke lagre';

  @override
  String get editorAutoSave => 'Autolagre';

  @override
  String get editorAutoSaveDescription =>
      'Lagre endringer automatisk i den innebygde redigereren.';

  @override
  String get editorAutoSaveOff => 'Av';

  @override
  String get editorAutoSaveAfterDelay => 'Etter en forsinkelse';

  @override
  String get editorAutoSaveOnFocusChange => 'Ved fokusendring';

  @override
  String get ideCodeServerUnavailable =>
      'Code-server er ikke tilgjengelig på denne serveren';

  @override
  String get ideCodeServerUnavailableHint =>
      'Installer code-server (coder/code-server) på serververten, og åpne redigereren på nytt.';

  @override
  String get ideCodeServerInstalling => 'Forbereder redigerer…';

  @override
  String get ideCodeServerOpenInBrowser => 'Åpne redigerer i nettleser';

  @override
  String get ideCodeServerError => 'Kunne ikke åpne redigereren';

  @override
  String get paneSuspendedCaption =>
      'Suspendert for å spare ressurser — lastes inn på nytt når den får fokus';

  @override
  String get ideFolderLoadFailed => 'Kunne ikke laste denne mappen';

  @override
  String get ideFileSearchFailed => 'Kunne ikke søke i filer';

  @override
  String get ideSearchInFiles => 'Søk i filer';

  @override
  String get ideNoContentMatches => 'Ingen treff';

  @override
  String get ideSourceControlCreatePr => 'Opprett pull request';

  @override
  String get ideSourceControlNoChanges => 'Ingen endringer';

  @override
  String get noReposInConversation => 'Ingen arkiv i denne samtalen';

  @override
  String get ideSourceControlNoSpace => 'Åpne en samtale for å se endringene';

  @override
  String get ideFileLoading => 'Laster…';

  @override
  String get ideFileBinary => 'Binærfil';

  @override
  String get mcpApprovalMode => 'Verktøygodkjenning';

  @override
  String get mcpApprovalModeDescription =>
      'Hvilke handlinger i Control Centers egne verktøy, kalt via MCP-endepunktet eller av agentene, som kjører uten å spørre. Lesing er alltid tillatt; høyere nivåer spør. MCP-servere i en kjøring følger kjørens handlingspolicy.';

  @override
  String get mcpApprovalAlwaysAsk => 'Spør alltid';

  @override
  String get mcpApprovalWrite => 'Godkjenn skriving automatisk';

  @override
  String get mcpApprovalYolo => 'Godkjenn alt automatisk';

  @override
  String get mcpReconnect => 'Koble til på nytt';

  @override
  String get mcpStatusConnected => 'Tilkoblet';

  @override
  String get mcpStatusConnecting => 'Kobler til…';

  @override
  String get mcpStatusNeedsAuth => 'Trenger autorisasjon';

  @override
  String get mcpStatusFailed => 'Mislyktes';

  @override
  String get mcpStatusCircuitOpen => 'På pause';

  @override
  String get mcpStatusDisabled => 'Av';

  @override
  String get providersAndModels => 'Leverandører og modeller';

  @override
  String get providersAndModelsDescription =>
      'List alle leverandører den innebygde agenten kan bruke — sett en API-nøkkel eller logg inn med nettleseren, se hver tilkoblede leverandørs modeller og priser, og styr hvilke leverandører dette arbeidsområdet kan bruke.';

  @override
  String get syncNow => 'Synkroniser nå';

  @override
  String syncNowResult(int applied, int failed) {
    return 'Synkronisering ferdig — $applied brukt, $failed mislyktes';
  }

  @override
  String syncNowFailed(String error) {
    return 'Synkronisering mislyktes: $error';
  }

  @override
  String get denied => 'Nektet';

  @override
  String get allowed => 'Tillatt';

  @override
  String allowProviderSemantic(String provider) {
    return 'Tillat $provider';
  }

  @override
  String enabledViaEnv(String key) {
    return 'Slått på via $key';
  }

  @override
  String costPerMillion(String input, String output) {
    return '$input / $output per 1M';
  }

  @override
  String contextTokens(String tokens) {
    return '$tokens kontekst';
  }

  @override
  String get subscriptionUsage => 'Abonnementsbruk';

  @override
  String get subscriptionUsageUnavailable => 'Utilgjengelig';

  @override
  String get subscriptionUsageExhausted => 'Kvote brukt opp';

  @override
  String get subscriptionUsageSignInRequired => 'Logg inn på nytt';

  @override
  String get subscriptionUsageSignInExpired =>
      'Innlogging utløpt, fornyes ved neste kjøring';

  @override
  String subscriptionUsagePercentUsed(int percent) {
    return '$percent % brukt';
  }

  @override
  String resetsIn(String duration) {
    return 'Tilbakestilles om $duration';
  }

  @override
  String get feedbackHelpful => 'Dette var nyttig';

  @override
  String get feedbackNotHelpful => 'Dette var ikke nyttig';

  @override
  String get modeAgent => 'Agent';

  @override
  String get modePlan => 'Plan';

  @override
  String get modeReview => 'Gjennomgang';

  @override
  String get modeOrchestrate => 'Orkestrer';

  @override
  String get modeAgentDescription =>
      'Arbeider med oppgaven selv: leser, redigerer filer og kjører kommandoer.';

  @override
  String get modePlanDescription =>
      'Leser og foreslår en plan for deg å godkjenne. Endrer ingenting før du gjør det.';

  @override
  String get modeReviewDescription =>
      'Gjennomgår arbeidet og rapporterer funn. Endrer ingenting.';

  @override
  String get modeOrchestrateDescription =>
      'Delegerer arbeidet til underordnede samtaler og fører tilsyn med dem. Kan ikke redigere filer eller kjøre kommandoer selv.';

  @override
  String get editorTheme => 'Redigerertema';

  @override
  String get editorThemeDescription =>
      'Importer et VS Code-fargetema slik at den innebygde diffen og redigereren matcher IDE-en din.';

  @override
  String get editorThemePasteHint =>
      'Lim inn innholdet i en VS Code color-theme JSON-fil';

  @override
  String get editorThemeImported => 'Tema importert';

  @override
  String get editorThemeInvalid => 'Det ser ikke ut som et gyldig VS Code-tema';

  @override
  String get importTheme => 'Importer tema';

  @override
  String get clearTheme => 'Fjern tema';

  @override
  String get openInDiffViewer => 'Åpne i diff-visning';

  @override
  String get shellCommand => 'Kommando';

  @override
  String get shellOutput => 'Utdata';

  @override
  String get revertToHere => 'Tilbakestill hit';

  @override
  String get revertConfirmBody =>
      'Skjule meldingene etter dette punktet og rulle tilbake agentens filendringer til denne turen? Du kan angre dette.';

  @override
  String get revert => 'Tilbakestill';

  @override
  String get revertedToHere => 'Tilbakestilt hit';

  @override
  String get nothingToRevert => 'Ingenting å tilbakestille';

  @override
  String get undoRevert => 'Angre tilbakestilling';

  @override
  String get revertUndone => 'Tilbakestilling angret';

  @override
  String get systemBehavior => 'Systematferd';

  @override
  String get keepAwakeTitle => 'Hold datamaskinen våken mens agenter kjører';

  @override
  String get keepAwakeOnSubtitle =>
      'Datamaskinen sover ikke mens en agent jobber';

  @override
  String get keepAwakeOffSubtitle =>
      'Datamaskinen kan sove selv om en agent jobber';

  @override
  String get spaces => 'Områder';

  @override
  String get spacesHomeDescription =>
      'Velg et område fra listen, eller start et nytt.';

  @override
  String get noSpacesYet => 'Ingen områder ennå';

  @override
  String get newSpace => 'Nytt område';

  @override
  String get spaceName => 'Områdenavn';

  @override
  String get spaceReposHint => 'Arkiv som skal tas med';

  @override
  String get newSpaceFolder => 'Ny mappe';

  @override
  String get folderName => 'Mappenavn';

  @override
  String get spaceFolderNone => 'Ingen mappe';

  @override
  String get spaceFolderField => 'Mappe';

  @override
  String get renameSpaceFolder => 'Gi mappen nytt navn';

  @override
  String get deleteSpaceFolder => 'Slett mappe';

  @override
  String get moveSpaceToFolder => 'Flytt til mappe';

  @override
  String get removeSpaceFromFolder => 'Fjern fra mappe';

  @override
  String get spaceFolderActions => 'Mappehandlinger';

  @override
  String get deleteFolderWithSpacesWarning =>
      'Hvis du sletter områder permanent, fjernes meldingene og arbeidskatalogene deres for alle. Dette kan ikke angres.';

  @override
  String get deleteSpacesInFolder => 'Slett områdene i denne mappen permanent';

  @override
  String get deleteFolderAndSpaces => 'Slett mappe og områder';

  @override
  String get keepSpacesInFolder =>
      'Ellers blir områdene liggende utenfor mapper.';

  @override
  String get noSpaceFoldersYet => 'Ingen mapper ennå';

  @override
  String get spaceFolderPin => 'Fest mappen';

  @override
  String get spaceFolderUnpin => 'Løsne mappen';

  @override
  String get spaceFolderCustomize => 'Tilpass…';

  @override
  String get spaceFolderCustomizeTitle => 'Tilpass mappe';

  @override
  String get spaceFolderIconKindIcon => 'Ikon';

  @override
  String get spaceFolderIconKindEmoji => 'Emoji';

  @override
  String get spaceFolderIconKindMonogram => 'Monogram';

  @override
  String get spaceFolderEmojiHint => 'Skriv inn eller lim inn en emoji';

  @override
  String get spaceFolderMonogramHint => 'En til tre bokstaver';

  @override
  String get spaceFolderRemoveIcon => 'Fjern ikon';

  @override
  String get spaceFolderNoIconsMatch => 'Ingen ikoner samsvarer';

  @override
  String get spaceFolderColor => 'Farge';

  @override
  String get spaceFolderColorNeutral => 'Standard';

  @override
  String get spaceFolderColorRed => 'Rød';

  @override
  String get spaceFolderColorOrange => 'Oransje';

  @override
  String get spaceFolderColorAmber => 'Rav';

  @override
  String get spaceFolderColorGreen => 'Grønn';

  @override
  String get spaceFolderColorTeal => 'Blågrønn';

  @override
  String get spaceFolderColorBlue => 'Blå';

  @override
  String get spaceFolderColorPurple => 'Lilla';

  @override
  String get spaceFolderColorPink => 'Rosa';

  @override
  String get spaceFolderPinnedTooltip => 'Festet';

  @override
  String get spaceFolderSharedTooltip => 'Delt';

  @override
  String spaceFolderShareTitle(String name) {
    return 'Del \"$name\"';
  }

  @override
  String get spaceFolderShareSubtitle =>
      'Privat til du deler den. Personer du deler med kan åpne områdene inni, så langt tilgangen deres til repositorier rekker.';

  @override
  String get spaceFolderShareWorkspaceDesc =>
      'Alle i dette arbeidsområdet ser denne mappen';

  @override
  String get spaceFolderShareAddPerson => 'Legg til person';

  @override
  String get spaceFolderShareRole => 'Rolle';

  @override
  String get sidebarMoveUp => 'Flytt opp';

  @override
  String get sidebarMoveDown => 'Flytt ned';

  @override
  String get spaceSortTooltip => 'Sorter områder';

  @override
  String get spaceSortSection => 'Sorter etter';

  @override
  String get spaceSortLastUserMessage => 'Siste brukermelding';

  @override
  String get spaceSortCreatedAt => 'Opprettet';

  @override
  String get spaceSortManual => 'Manuell';

  @override
  String get spaceFolderDenied => 'Du kan ikke endre denne mappen.';

  @override
  String get spaceFolderLocked =>
      'Bare den som kan redigere denne mappen, eller dele området, kan flytte det ut.';

  @override
  String get spaceFolderNeedsShare =>
      'Å flytte dette området vil endre hvem som kan lese det. Bare den som kan dele området, kan gjøre det.';

  @override
  String get spaceFolderActionFailed => 'Kunne ikke oppdatere mappen.';

  @override
  String get ideSourceControl => 'Kildekontroll';

  @override
  String get stagedChanges => 'Staged endringer';

  @override
  String get changes => 'Endringer';

  @override
  String get stageFile => 'Stage';

  @override
  String get unstageFile => 'Unstage';

  @override
  String get stageAll => 'Stage alle endringer';

  @override
  String get unstageAll => 'Unstage alle';

  @override
  String get stageChangesToCommit => 'Stage endringer for commit';

  @override
  String get syncToPrHead => 'Hent siste PR-committer';

  @override
  String get syncedToPrHead => 'Synkronisert til de siste PR-committene';

  @override
  String get syncPrHeadDirty =>
      'Commit eller forkast endringene dine før synkronisering';

  @override
  String get syncPrHeadFailed => 'Kunne ikke synkronisere til PR-hodet';

  @override
  String get spaceLabel => 'Område';

  @override
  String get keybindingNewSpace => 'Nytt område';

  @override
  String get jumpToLatest => 'Hopp til siste';

  @override
  String get streaming => 'Strømmer';

  @override
  String get newMessages => 'Nye';

  @override
  String get copyLink => 'Kopier lenke';

  @override
  String get linkCopied => 'Lenke kopiert';

  @override
  String get agentResponding => 'Agenten svarer';

  @override
  String get agentFinished => 'Agent ferdig';

  @override
  String get providerSignOut => 'Logg ut';

  @override
  String get providerWaitingForDeviceCode =>
      'Venter på at du bekrefter koden i nettleseren…';

  @override
  String get providerDeviceCodeHint =>
      'Sjekk at denne koden matcher den som vises i nettleseren, og godkjenn deretter.';

  @override
  String get providerPlanUsageLoading => 'Sjekker planbruk…';

  @override
  String get providerPlanUsageUnavailable =>
      'Denne planen rapporterte ikke bruk.';

  @override
  String providerRemoveKeyConfirmTitle(String provider) {
    return 'Fjerne $provider API-nøkkelen?';
  }

  @override
  String providerRemoveKeyConfirmBody(String provider) {
    return 'Den lagrede nøkkelen slettes og kan ikke vises igjen. Agenter som bruker $provider-modeller slutter å virke til du limer inn en ny.';
  }

  @override
  String providerRemoveConfirmTitle(String provider) {
    return 'Fjerne $provider?';
  }

  @override
  String providerRemoveConfirmBody(String provider) {
    return '$provider og den lagrede nøkkelen slettes. Agenter festet til modellene dens slutter å virke.';
  }

  @override
  String get providerApiKeyHint => 'Lim inn en API-nøkkel';

  @override
  String get providerApiKeyStoredHint =>
      'Lim inn en annen API-nøkkel for å legge den til';

  @override
  String get providerAddAnotherAccount => 'Legg til en annen konto';

  @override
  String get providerActiveBadge => 'Aktiv';

  @override
  String get providerSignInExpired => 'Innlogging utløpt';

  @override
  String get providerOauthAccountFallback => 'OAuth-konto';

  @override
  String get providerApiKeyFallback => 'API-nøkkel';

  @override
  String get providerRemoveCredentialConfirmTitle =>
      'Fjerne denne påloggingsinformasjonen?';

  @override
  String get providerSignOutAccountConfirmTitle => 'Logge ut av denne kontoen?';

  @override
  String providerCredentialRemoveConfirmBody(String provider) {
    return 'Agenter som bruker $provider faller tilbake til de andre nøklene og kontoene. Når ingen er igjen, stopper de til du legger til én.';
  }

  @override
  String get providerBaseUrlHint => 'Base-URL (valgfritt)';

  @override
  String get addProvider => 'Legg til leverandør';

  @override
  String get noCustomProviders => 'Ingen egendefinerte leverandører ennå.';

  @override
  String get providerNameLabel => 'Navn';

  @override
  String get apiTypeLabel => 'API-type';

  @override
  String get providerBaseUrlLabel => 'Base-URL';

  @override
  String get providerApiKeyOptionalHint => 'API-nøkkel (valgfritt)';

  @override
  String get dialectOpenAiCompatible => 'OpenAI-kompatibel';

  @override
  String get dialectAnthropicCompatible => 'Anthropic-kompatibel';

  @override
  String get removeProviderTooltip => 'Fjern leverandør';

  @override
  String get providerLogInWithBrowser => 'Logg inn med nettleser';

  @override
  String providerLoginDialogTitle(String provider) {
    return 'Logg inn på $provider';
  }

  @override
  String providerLoginFailed(String error) {
    return 'Innlogging mislyktes: $error';
  }

  @override
  String get providerWaitingForBrowser =>
      'Venter på at du autoriserer i nettleseren…';

  @override
  String get providerPasteCodeHint => 'Eller lim inn koden fra nettleseren';

  @override
  String get providerCompleteLogin => 'Fullfør';

  @override
  String get providerConnectedApiKey => 'Tilkoblet via API-nøkkel';

  @override
  String get providerConnectedOauth => 'Tilkoblet';

  @override
  String providerConnectedAccount(String account) {
    return 'Tilkoblet · $account';
  }

  @override
  String get providerLocalReady => 'Lokal · klar';

  @override
  String get providerNotConnected => 'Ikke tilkoblet';

  @override
  String get preparingWorkspace => 'Forbereder arbeidsområde…';

  @override
  String provisioningRunningTasks(String repo) {
    return 'Kjører worktree-oppgaver for $repo…';
  }

  @override
  String provisioningCloningRepo(String repo) {
    return 'Kloner $repo…';
  }

  @override
  String provisioningCheckingOutPr(String repo) {
    return 'Sjekker ut pull request i $repo…';
  }

  @override
  String provisioningSettingUpAgent(String agent) {
    return 'Setter opp agent $agent…';
  }

  @override
  String get workspacePrepFailed => 'Oppsett av arbeidsområde mislyktes';

  @override
  String get workspacePrepStopped => 'Oppsett av arbeidsområde stoppet';

  @override
  String get stopWorkspacePrep => 'Stopp forberedelse';

  @override
  String get stopWorkspacePrepTooltip =>
      'Stopp forberedelse av dette arbeidsområdet';

  @override
  String get stopWorkspacePrepConfirm =>
      'Stoppe forberedelsen av dette arbeidsområdet? Klonen som pågår forkastes — du kan starte den igjen herfra.';

  @override
  String messageWillSendWhenReady(int count) {
    return '$count melding(er) sendes når det er klart';
  }

  @override
  String get membersNav => 'Medlemmer';

  @override
  String get membersSettingsDescription =>
      'Personer med tilgang til dette arbeidsområdet: oversikt, invitasjoner og revisjonsspor';

  @override
  String get memberRosterLabel => 'Medlemsoversikt';

  @override
  String get memberRepoAccessAction => 'Arkivtilgang';

  @override
  String memberRepoAccessTitle(String name) {
    return 'Arkivtilgang for $name';
  }

  @override
  String get roleOwner => 'Eier';

  @override
  String get roleAdmin => 'Admin';

  @override
  String get roleMember => 'Medlem';

  @override
  String get roleViewer => 'Leser';

  @override
  String get roleGuest => 'Gjest';

  @override
  String get removeMemberTitle => 'Fjern medlem';

  @override
  String removeMemberConfirm(String name) {
    return 'Fjerne $name fra dette arbeidsområdet? De mister tilgangen umiddelbart.';
  }

  @override
  String removeMemberDocumentsNotice(int count, String name) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$name er eneste eier av $count dokumenter. Velg hvem som overtar dem.',
      one: '$name er eneste eier av 1 dokument. Velg hvem som overtar det.',
    );
    return '$_temp0';
  }

  @override
  String get removeMemberNewOwnerLabel => 'Ny eier';

  @override
  String get removeMemberCheckFailed =>
      'Kunne ikke sjekke hva dette medlemmet eier.';

  @override
  String get transferOwnershipAction => 'Overfør eierskap';

  @override
  String get transferOwnershipTitle => 'Overfør eierskap';

  @override
  String transferOwnershipConfirm(String name) {
    return 'Gjøre $name til eier av dette arbeidsområdet? Du blir admin. Bare en eier kan slette arbeidsområdet eller endre en annen admins rolle.';
  }

  @override
  String get transferOwnershipCta => 'Overfør';

  @override
  String get auditTrailLabel => 'Autorisasjonsrevisjonsspor';

  @override
  String get auditTrailDescription =>
      'Hver tillatelse og avvisning, hash-kjedet slik at en endret eller slettet oppføring kan oppdages.';

  @override
  String get auditVerifyChain => 'Verifiser kjede';

  @override
  String auditChainIntact(int count) {
    return 'Kjede intakt — $count oppføringer verifisert';
  }

  @override
  String auditChainBroken(int seq, String reason) {
    return 'Kjede brutt ved oppføring $seq: $reason';
  }

  @override
  String get auditEmpty => 'Ingen beslutninger registrert ennå.';

  @override
  String get auditDenied => 'Nektet';

  @override
  String get auditAllowed => 'Tillatt';

  @override
  String auditOnBehalfOf(String user) {
    return 'for $user';
  }

  @override
  String get policyTemplatesLabel => 'Policymal';

  @override
  String get policyTemplatesDescription =>
      'Bruk en startposisjon, eller flytt én mellom arbeidsområder.';

  @override
  String get policyTemplateStrict => 'Streng';

  @override
  String get policyTemplateBalanced => 'Balansert';

  @override
  String get policyTemplatePermissive => 'Tillatende';

  @override
  String get policyTemplateApply => 'Bruk';

  @override
  String policyTemplateApplied(int count) {
    return 'Brukte $count regler';
  }

  @override
  String get policyExport => 'Kopier policy';

  @override
  String get policyExported => 'Policy kopiert til utklippstavlen';

  @override
  String get policyImport => 'Lim inn policy';

  @override
  String policyImported(int count) {
    return 'Importerte $count regler';
  }

  @override
  String get approveAndRemember => 'Godkjenn i 8 timer';

  @override
  String get approveAndRememberTooltip =>
      'Godkjenner denne handlingen og slutter å spørre om lignende i dette området i 8 timer. Den utløper av seg selv.';

  @override
  String get unknownUserLabel => 'Ukjent bruker';

  @override
  String get inviteMember => 'Inviter medlem';

  @override
  String get inviteRepoAccessHeader => 'Arkivtilgang';

  @override
  String get inviteRepoAccessExplainer =>
      'Bare arkivene du krysser av, deles med den inviterte, på nivået du velger. Alt annet forblir skjult.';

  @override
  String get grantLevelRead => 'Les';

  @override
  String get grantLevelReview => 'Gjennomgang';

  @override
  String get grantLevelWrite => 'Skriv';

  @override
  String get inviteExpiryLabel => 'Utløper om';

  @override
  String get expiryOneDay => '1 dag';

  @override
  String get expirySevenDays => '7 dager';

  @override
  String get expiryThirtyDays => '30 dager';

  @override
  String get createInviteAction => 'Opprett invitasjon';

  @override
  String get inviteOneTimeCodeLabel => 'Engangskode';

  @override
  String get inviteCodeShownOnce =>
      'Denne koden vises bare én gang — kopier den nå.';

  @override
  String get inviteLinkLabel => 'Invitasjonslenke';

  @override
  String get inviteRedeemHint =>
      'Del koden med den inviterte; de løser den inn mot server-URL-en din.';

  @override
  String get inviteScanQr => 'Eller skann for å løse inn';

  @override
  String get inviteLoopbackWarningTitle =>
      'Invitasjonen peker på en lokal adresse';

  @override
  String get inviteLoopbackWarningBody =>
      'Samarbeidspartnere på andre maskiner kan ikke nå denne serveren. Start en tunnel (Innstillinger → Integrasjoner → Del denne serveren) eller bind til nettverket slik at brukere utenfor verten kan koble til.';

  @override
  String get inviteStatusOpen => 'Åpen';

  @override
  String get inviteStatusUsed => 'Brukt';

  @override
  String get inviteStatusRevoked => 'Tilbakekalt';

  @override
  String get inviteStatusExpired => 'Utløpt';

  @override
  String inviteCreatedTime(String time) {
    return 'Opprettet $time';
  }

  @override
  String inviteExpiresOn(String date) {
    return 'utløper $date';
  }

  @override
  String get noActivityYet => 'Ingen aktivitet ennå';

  @override
  String get couldNotLoadMembers => 'Kunne ikke laste medlemmer';

  @override
  String get couldNotLoadInvites => 'Kunne ikke laste invitasjoner';

  @override
  String get couldNotLoadActivity => 'Kunne ikke laste aktivitet';

  @override
  String get yourDevices => 'Dine enheter';

  @override
  String get yourDevicesDescription =>
      'Klienter paret til kontoen din på denne serveren.';

  @override
  String get noOwnDevices => 'Ingen enheter er paret til kontoen din ennå';

  @override
  String get renameDeviceTitle => 'Gi enhet nytt navn';

  @override
  String get revokeDeviceTitle => 'Tilbakekall enhet';

  @override
  String revokeDeviceConfirm(String label) {
    return 'Tilbakekalle $label? Den kobles fra umiddelbart og kan ikke lenger nå denne serveren.';
  }

  @override
  String devicePairedTime(String time) {
    return 'Paret $time';
  }

  @override
  String deviceLastSeenTime(String time) {
    return 'Sist sett $time';
  }

  @override
  String get deviceNeverSeen => 'Aldri tilkoblet';

  @override
  String get deviceAwaitingApproval => 'Venter på godkjenning';

  @override
  String get profileSectionLabel => 'Profil';

  @override
  String get displayNameLabel => 'Visningsnavn';

  @override
  String get emailLabel => 'E-post';

  @override
  String get gitAuthorNameLabel => 'Git-forfatternavn';

  @override
  String get gitAuthorEmailLabel => 'Git-forfatter-e-post';

  @override
  String get profileSaved => 'Profil lagret';

  @override
  String get presenceOnline => 'Pålogget';

  @override
  String get presenceIdle => 'Inaktiv';

  @override
  String get presenceTyping => 'Skriver…';

  @override
  String presenceNameStatus(String name, String status) {
    return '$name — $status';
  }

  @override
  String get presenceRailLabel => 'Hvem er pålogget';

  @override
  String presencePlusCount(int count) {
    return '+$count';
  }

  @override
  String get dndTooltipOn => 'Slå på ikke forstyrr';

  @override
  String get dndTooltipOff => 'Slå av ikke forstyrr';

  @override
  String get startPresenting => 'Start presentasjon';

  @override
  String get stopPresenting => 'Stopp presentasjon';

  @override
  String spotlightPresentingBanner(String name) {
    return '$name presenterer';
  }

  @override
  String get spotlightLeave => 'Forlat';

  @override
  String typingIndicator(String name) {
    return '$name skriver…';
  }

  @override
  String get ideTabNotes => 'Notater';

  @override
  String get ideSidebarAllViews => 'Alle visninger';

  @override
  String ideSidebarAllViewsHidden(int count) {
    return 'Alle visninger ($count skjult)';
  }

  @override
  String get ideSidebarPinView => 'Fest til sidestolpe';

  @override
  String get ideSidebarUnpinView => 'Løsne fra sidestolpe';

  @override
  String get notesEmptyHint =>
      'Legg til et notat for den som tar over denne samtalen…';

  @override
  String get notesEditTooltip => 'Rediger notat';

  @override
  String notesUpdatedBy(String name, String time) {
    return 'Oppdatert av $name · $time';
  }

  @override
  String notesEditingHint(String name) {
    return '$name redigerer';
  }

  @override
  String get notesSaveFailed => 'Kunne ikke lagre notatet';

  @override
  String get reactionAddTooltip => 'Legg til reaksjon';

  @override
  String reactionToggleTooltip(String emoji) {
    return 'Reager med $emoji';
  }

  @override
  String get reactionThumbsUp => 'Tommel opp';

  @override
  String get reactionThumbsDown => 'Tommel ned';

  @override
  String get reactionLaugh => 'Latter';

  @override
  String get reactionHooray => 'Hurra';

  @override
  String get reactionConfused => 'Forvirret';

  @override
  String get reactionHeart => 'Hjerte';

  @override
  String get reactionRocket => 'Rakett';

  @override
  String get reactionEyes => 'Øyne';

  @override
  String get commentReact => 'Reager';

  @override
  String get commentResolveThread => 'Løs tråden';

  @override
  String get commentReopenThread => 'Åpne tråden igjen';

  @override
  String get commentCopyLink => 'Kopier lenke til kommentaren';

  @override
  String get commentCopyMarkdown => 'Kopier som Markdown';

  @override
  String get commentCopyThreadMarkdown => 'Kopier tråden som Markdown';

  @override
  String get commentCopyPrompt => 'Kopier som ledetekst';

  @override
  String get commentCopyThreadPrompt => 'Kopier tråden som ledetekst';

  @override
  String get commentSendToAgent => 'Send til agent';

  @override
  String get commentDelete => 'Slett kommentar';

  @override
  String get commentEdit => 'Rediger kommentar';

  @override
  String get commentActions => 'Kommentartiltak';

  @override
  String get commentDeleteTitle => 'Slette denne kommentaren?';

  @override
  String get commentDeleteBody => 'Den fjernes fra pull requesten.';

  @override
  String get commentSentToAgent => 'Sendt til agenten';

  @override
  String get commentSendFailed =>
      'Kunne ikke sende denne kommentaren til en agent';

  @override
  String get commentDeleteFailed => 'Kunne ikke slette denne kommentaren';

  @override
  String get autonomyDialLabel => 'Autonomi';

  @override
  String get autonomyProposeOnly => 'Bare foreslå';

  @override
  String get autonomyActWithApproval => 'Handle med godkjenning';

  @override
  String get autonomyActFreely => 'Handle fritt';

  @override
  String get autonomyDefaultOption => 'Standard';

  @override
  String get checkerLabel => 'Kontrollør';

  @override
  String get checkerNone => 'Ingen';

  @override
  String get checkerCaption =>
      'Kontrolløren gjennomgår andre agenters fullførte kjøringer.';

  @override
  String get takeoverTooltip => 'Ta over worktree';

  @override
  String get takeoverBannerSelf => 'Du har tatt over denne samtalens worktree';

  @override
  String takeoverBannerOther(String name) {
    return '$name har tatt over denne samtalens worktree';
  }

  @override
  String get handBackButton => 'Gi tilbake';

  @override
  String get handBackDialogTitle => 'Gi worktree tilbake';

  @override
  String get handBackDialogNoteHint => 'Valgfritt notat til agenten…';

  @override
  String takeoverFailed(String message) {
    return 'Kunne ikke ta over: $message';
  }

  @override
  String handBackFailed(String message) {
    return 'Kunne ikke gi tilbake: $message';
  }

  @override
  String get planReject => 'Avvis';

  @override
  String get recentLabel => 'Nylig';

  @override
  String get cheatSheetTitle => 'Tastatursnarveier';

  @override
  String get cheatSheetGlobal => 'Globalt';

  @override
  String get cheatSheetThisScreen => 'Denne skjermen';

  @override
  String get cheatSheetReservedInBrowser => 'Reservert i nettleser';

  @override
  String get keybindingCheatSheet => 'Tastatursnarveier';

  @override
  String get keybindingUndo => 'Angre';

  @override
  String get keybindingRedo => 'Gjør om';

  @override
  String get undone => 'Angret';

  @override
  String get redone => 'Gjort om';

  @override
  String get undoFailed => 'Kunne ikke angre';

  @override
  String get undoLabelTicketEdit => 'saksredigering';

  @override
  String get undoLabelMessageEdit => 'meldingsredigering';

  @override
  String get undoLabelTodoStatus => 'gjøremålsstatus';

  @override
  String get inboxTitle => 'Innboks';

  @override
  String get inboxReview => 'Gjennomgang';

  @override
  String get inboxOpen => 'Åpne';

  @override
  String get inboxAllCaughtUp => 'Du er à jour';

  @override
  String get inboxGitHubDownTitle => 'GitHub kan være nede';

  @override
  String inboxGitHubDownBody(String status) {
    return 'GitHub rapporterer $status, så pull requests kan mangle fra denne listen i stedet for å faktisk være ferdig.';
  }

  @override
  String get inboxGitHubIdentityTitle =>
      'Kunne ikke bekrefte GitHub-kontoen din';

  @override
  String get inboxGitHubIdentityBody =>
      'Innboksen sorteres etter hvem du er på GitHub. Til det lastes, forblir den tom, selv når pull requests venter på deg.';

  @override
  String get inboxSeverityBlocking => 'Blokkert';

  @override
  String get inboxSeverityWaiting => 'Venter';

  @override
  String get inboxSeverityInfo => 'Info';

  @override
  String get inboxSyncFailed => 'Synkronisering mislyktes';

  @override
  String get inboxNeedsYourAttention => 'Trenger oppmerksomheten din';

  @override
  String get inboxSectionNeedsYourReview => 'Trenger gjennomgangen din';

  @override
  String get inboxSectionReturnedToYou => 'Returnert til deg';

  @override
  String get inboxSectionApproved => 'Godkjent';

  @override
  String get inboxSectionDrafts => 'Utkast';

  @override
  String get inboxSectionWaitingForReviewers => 'Venter på reviewere';

  @override
  String get inboxSectionMergingAndMerged =>
      'Sammenslåing og nylig slått sammen';

  @override
  String get inboxSectionWaitingForAuthor => 'Venter på forfatter';

  @override
  String get inboxColumnTitle => 'Tittel';

  @override
  String get inboxColumnChanges => 'Endringer';

  @override
  String get inboxColumnUpdated => 'Oppdatert';

  @override
  String get inboxReviewApproved => 'Godkjent';

  @override
  String get inboxReviewChangesRequested => 'Endringer forespurt';

  @override
  String get inboxHeroSubtitle =>
      'Hver pull request du er involvert i, sortert etter hva som skjer videre.';

  @override
  String inboxHeroNeedsReview(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pull requests trenger gjennomgangen din',
      one: '1 pull request trenger gjennomgangen din',
    );
    return '$_temp0';
  }

  @override
  String inboxHeroReturnedToYou(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count returnert til deg',
      one: '1 returnert til deg',
    );
    return '$_temp0';
  }

  @override
  String get optimisticChangeReverted =>
      'Den endringen ble ikke lagret og ble tilbakestilt';

  @override
  String get offlinePendingLabel => 'ventende';

  @override
  String get offlineSyncingLabel => 'synkroniserer';

  @override
  String get copyLinkLabel => 'Kopier lenke til denne siden';

  @override
  String get agentsSectionLabel => 'Agenter';

  @override
  String get fleetWorkersTitle => 'Workere';

  @override
  String get fleetWorkersSubtitle =>
      'Maskiner tilgjengelige for å kjøre jobber';

  @override
  String get fleetJobsTitle => 'Jobber';

  @override
  String get fleetJobsSubtitle => 'Arbeid fordelt på tvers av flåten';

  @override
  String get fleetNoWorkers =>
      'Ingen workere ennå — en annen maskin som kjører `cc_worker --server <url>` slutter seg til flåten.';

  @override
  String get fleetNoJobs => 'Ingen jobber.';

  @override
  String get fleetError => 'Kunne ikke laste flåten';

  @override
  String fleetCores(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kjerner',
      one: '1 kjerne',
    );
    return '$_temp0';
  }

  @override
  String fleetHeartbeat(String time) {
    return 'Heartbeat $time';
  }

  @override
  String get fleetNoHeartbeat => 'Ingen heartbeat ennå';

  @override
  String fleetLastErrorLabel(String error) {
    return 'Siste feil: $error';
  }

  @override
  String get fleetDrain => 'Tøm';

  @override
  String get fleetResume => 'Fortsett';

  @override
  String get fleetRevoke => 'Tilbakekall';

  @override
  String get fleetRemove => 'Fjern';

  @override
  String get fleetRevokeTitle => 'Tilbakekalle worker?';

  @override
  String fleetRevokeBody(String name) {
    return 'Tilbakekalle $name? Økten avsluttes, og aktive jobber tildeles på nytt.';
  }

  @override
  String get fleetRemoveTitle => 'Fjerne worker?';

  @override
  String fleetRemoveBody(String name) {
    return 'Fjerne $name fra flåten? Dette sletter oppføringen.';
  }

  @override
  String get fleetActionFailed => 'Handling mislyktes';

  @override
  String get fleetJobUnassigned => 'Ikke tildelt';

  @override
  String fleetJobAttempts(int attempts, int max) {
    return '$attempts/$max forsøk';
  }

  @override
  String get fleetPlacementReasons => 'Plasseringsbeslutninger';

  @override
  String get fleetNoPlacements => 'Ingen plasseringsbeslutninger ennå.';

  @override
  String get fleetStatusOnline => 'Pålogget';

  @override
  String get fleetStatusDraining => 'Tømmes';

  @override
  String get fleetStatusOffline => 'Frakoblet';

  @override
  String get fleetStatusIncompatible => 'Inkompatibel';

  @override
  String get fleetStatusRevoked => 'Tilbakekalt';

  @override
  String get fleetJobStatusQueued => 'I kø';

  @override
  String get fleetJobStatusRunning => 'Kjører';

  @override
  String get fleetJobStatusSucceeded => 'Lyktes';

  @override
  String get fleetJobStatusFailed => 'Mislyktes';

  @override
  String get fleetJobStatusCancelled => 'Avbrutt';

  @override
  String get evalsNoSuites => 'Ingen eval-suiter ennå.';

  @override
  String get evalsError => 'Kunne ikke laste evals';

  @override
  String get evalsStarterBadge => 'Start';

  @override
  String evalsDefaultBatch(int count) {
    return 'Standardbatch på $count';
  }

  @override
  String get evalsRecentRuns => 'Nylige kjøringer';

  @override
  String get evalsNoRuns => 'Ingen kjøringer ennå.';

  @override
  String get evalsPassRate => 'Bestått-rate';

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
    return 'Eval ferdig — $rate bestått';
  }

  @override
  String get evalsRunFailed => 'Kunne ikke kjøre suiten';

  @override
  String get evalsRun => 'Kjør';

  @override
  String get evalsStatusQueued => 'I kø';

  @override
  String get evalsStatusRunning => 'Kjører';

  @override
  String get evalsStatusPassed => 'Bestått';

  @override
  String get evalsStatusFailed => 'Mislyktes';

  @override
  String get bannerCalendarReconnect => 'Koble til på nytt';

  @override
  String get bannerView => 'Vis';

  @override
  String get soundscapeTitle => 'Lydlandskap';

  @override
  String get soundscapePlay => 'Spill av';

  @override
  String get soundscapePause => 'Pause';

  @override
  String get soundscapeMoodLabel => 'Stemning';

  @override
  String get soundscapeMoodFocus => 'Fokus';

  @override
  String get soundscapeMoodRelax => 'Avslapp';

  @override
  String get soundscapeMoodSleep => 'Søvn';

  @override
  String get soundscapeMoodRise => 'Stigning';

  @override
  String get soundscapeVolumeLabel => 'Volum';

  @override
  String get soundscapeTuneLabel => 'Tone';

  @override
  String get soundscapeTuneMellow => 'Myk';

  @override
  String get soundscapeTuneBright => 'Lys';

  @override
  String get soundscapeTuneEnergetic => 'Energisk';

  @override
  String get soundscapeTuneSpacy => 'Romlig';

  @override
  String get soundscapeTuneResetHint => 'Dobbelttrykk for å tilbakestille';

  @override
  String get soundscapeSceneLabel => 'Spilles nå';

  @override
  String get soundscapeSceneLoading => 'Stiller inn atmosfæren…';

  @override
  String soundscapeTemperature(int degrees) {
    return '$degrees°C';
  }

  @override
  String get soundscapeLocationLabel => 'Sted';

  @override
  String get soundscapeLocationDetecting => 'Oppdager sted…';

  @override
  String get soundscapeLocationAutoNote => 'Stedet kommer fra denne enheten.';

  @override
  String get soundscapeRefreshWeather => 'Oppdater været';

  @override
  String get soundscapeAutoStartLabel => 'Start med fokusmodus';

  @override
  String get soundscapeAutoStartDescription =>
      'Spill et lydlandskap automatisk når du starter en fokusøkt.';

  @override
  String get soundscapeReturnToApp => 'Tilbake til appen';

  @override
  String get soundscapePopOut => 'Løsne avspiller';

  @override
  String get discussion => 'Diskusjon';

  @override
  String get chat => 'Chat';

  @override
  String get saving => 'Lagrer…';

  @override
  String get saved => 'Lagret';

  @override
  String get saveFailed => 'Kunne ikke lagre';

  @override
  String get commitAndPush => 'Commit og push';

  @override
  String get commit => 'Commit';

  @override
  String get commitAmend => 'Commit (amend)';

  @override
  String get commitAndSync => 'Commit og synkroniser';

  @override
  String get scmSyncChanges => 'Synkroniser endringer';

  @override
  String get scmPublishBranch => 'Publiser gren';

  @override
  String get scmSyncFailed => 'Synkronisering mislyktes';

  @override
  String get scmSyncDirty =>
      'Commit eller forkast endringer før du synkroniserer';

  @override
  String get scmSynced => 'Synkronisert';

  @override
  String get scmPushRefused => 'Push ble avvist';

  @override
  String get scmPulledPushRefused => 'Hentet, men push ble avvist';

  @override
  String get scmPushRefusedHint =>
      'Den andre siden eller en hook avviste oppdateringen';

  @override
  String get scmSelectBranch => 'Velg en gren å sjekke ut';

  @override
  String get scmCreateBranch => 'Opprett ny gren…';

  @override
  String get scmCreateBranchFrom => 'Opprett ny gren fra…';

  @override
  String get scmCheckoutDetached => 'Sjekk ut frakoblet…';

  @override
  String get scmBranchName => 'Grennavn';

  @override
  String get scmCreateBranchTitle => 'Opprett gren';

  @override
  String scmFromRef(String ref) {
    return 'Fra ⁨$ref⁩';
  }

  @override
  String get scmCheckoutFailed => 'Kunne ikke bytte gren';

  @override
  String get scmCheckoutDirty =>
      'Sjekk inn eller forkast endringer før du bytter gren';

  @override
  String scmSwitchedToBranch(String branch) {
    return 'Byttet til ⁨$branch⁩';
  }

  @override
  String scmDetachedAt(String ref) {
    return 'Frakoblet ved ⁨$ref⁩';
  }

  @override
  String get scmDetachedHead => 'Frakoblet HEAD';

  @override
  String get scmNoBranches => 'Ingen samsvarende grener';

  @override
  String get scmBranches => 'Grener';

  @override
  String get scmRemoteBranches => 'Eksterne grener';

  @override
  String get scmTags => 'Tagger';

  @override
  String get scmPickStartPoint => 'Velg et startpunkt';

  @override
  String get scmSwitchBranch => 'Bytt gren';

  @override
  String get scmPullConflictTitle => 'Henting ville skapt en konflikt';

  @override
  String scmPullConflictBody(int count, String branch) {
    return 'Å hente $count innleggelser til ⁨$branch⁩ ville kollidert med arbeidet i denne kopien.';
  }

  @override
  String get scmAskAi => 'Spør KI';

  @override
  String scmResolveConflictPrompt(String branch, String repo, int count) {
    return 'Hent ⁨$branch⁩ i ⁨$repo⁩. Den ligger $count innleggelser bak oppstrøms, og hentingen kolliderer med det lokale arbeidet. Løs konfliktene og fullfør hentingen.';
  }

  @override
  String commitMessageOnBranch(String shortcut, String branch) {
    return 'Melding ($shortcut for å committe på «$branch»)';
  }

  @override
  String get committed => 'Committet';

  @override
  String get commitAmended => 'Commit amendet';

  @override
  String get commitFailed => 'Commit mislyktes';

  @override
  String get moreCommitActions => 'Flere commit-handlinger';

  @override
  String get sourceControl => 'Kildekontroll';

  @override
  String get openInEditor => 'Åpne i redigerer';

  @override
  String get regexTesterTitle => 'Test regulært uttrykk';

  @override
  String get regexTesterHint => 'Skriv et eksempel';

  @override
  String get regexMatch => 'Treff';

  @override
  String get regexNoMatch => 'Ingen treff';

  @override
  String get regexInvalidPattern => 'Ugyldig mønster';

  @override
  String get symbolLookupNone =>
      'Ingen definisjon i indeksen eller denne pull-forespørselen';

  @override
  String get symbolLookupInDiff => 'Funnet i denne pull-forespørselen';

  @override
  String get symbolLookupFromBase =>
      'Fra grunnsjekkouten — worktreet til denne PR-en er ikke indeksert ennå';

  @override
  String get symbolImplementations => 'Implementasjoner';

  @override
  String symbolCallersCount(int count) {
    return '$count kallere';
  }

  @override
  String get commitMessageHint => 'Commit-melding';

  @override
  String get pushedToPr => 'Pushet til PR-en';

  @override
  String get pushFailed => 'Push mislyktes';

  @override
  String get reviewFindings => 'Funnet';

  @override
  String get treeLabel => 'Tre';

  @override
  String get diffViewSettings => 'Innstillinger for diff-visning';

  @override
  String get splitViewLabel => 'Delt';

  @override
  String get unifiedViewLabel => 'Samlet';

  @override
  String get wrapLines => 'Bryt linjer';

  @override
  String get shiftClickSelectRange => 'Shift-klikk for å velge et område';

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
    return 'Liten PR — $files, ~$minutes min å gjennomgå';
  }

  @override
  String prComplexityTooltipMedium(String files, int minutes) {
    return 'Middels PR — $files, sett av ~$minutes min til gjennomgang';
  }

  @override
  String prComplexityTooltipLarge(String files) {
    return 'Stor PR — $files, vurder å dele før gjennomgang';
  }

  @override
  String get searchInFiles => 'Søk i filer';

  @override
  String get showFileList => 'Vis filliste';

  @override
  String get searchInFilesHintField => 'Søk i filer…';

  @override
  String get searchInFilesHint => 'Søk på tvers av pull requestens filer';

  @override
  String get searchInWholeRepo => 'Søk i hele depotet';

  @override
  String get searchInThisPullRequest => 'Søk i denne pull requesten';

  @override
  String get searchNoResults => 'Ingen resultater funnet';

  @override
  String searchResultsCount(int count, int files) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count resultater',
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
  String get discardChangesTitle => 'Forkaste endringer?';

  @override
  String discardChangesMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count filer',
      one: '1 fil',
    );
    return 'Forkaste $_temp0 til HEAD? Dette kan ikke angres.';
  }

  @override
  String get discardAll => 'Forkast alle';

  @override
  String get discardFailed => 'Kunne ikke forkaste endringer';

  @override
  String discardedFiles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count filer',
      one: '1 fil',
    );
    return 'Forkastet $_temp0';
  }

  @override
  String discardedWithSkipped(int reverted, int skipped) {
    String _temp0 = intl.Intl.pluralLogic(
      reverted,
      locale: localeName,
      other: '$reverted filer',
      one: '1 fil',
    );
    return 'Forkastet $_temp0; $skipped hoppet over (usporet)';
  }

  @override
  String get prWorktreeUnavailable => 'Arbeidsområde ikke klart';

  @override
  String get prWorktreeUnavailableHint =>
      'Forberedelse av pull requestens filer mislyktes. Åpne pull requesten på nytt for å prøve igjen.';

  @override
  String get timestampRelativeLabel => 'Relativ';

  @override
  String get timestampRawLabel => 'Tidsstempel';

  @override
  String get previewDeployment => 'Forhåndsvisning av utplassering';

  @override
  String previewDeploymentTab(String site) {
    return 'Forhåndsvisning: $site';
  }

  @override
  String get askForReview => 'Be om gjennomgang…';

  @override
  String get closePrsConfirmTitle => 'Lukke pull requests?';

  @override
  String closePrsConfirmBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Lukke $count pull requests?',
      one: 'Lukke 1 pull request?',
    );
    return '$_temp0';
  }

  @override
  String closedCountPrs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Lukket $count pull requests',
      one: 'Lukket 1 pull request',
    );
    return '$_temp0';
  }

  @override
  String assignedCountPrs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tildelte $count pull requests',
      one: 'Tildelte 1 pull request',
    );
    return '$_temp0';
  }

  @override
  String requestedReviewCountPrs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ba om gjennomgang på $count pull requests',
      one: 'Ba om gjennomgang på 1 pull request',
    );
    return '$_temp0';
  }

  @override
  String bulkActionPartialFailure(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count handlinger mislyktes',
      one: '1 handling mislyktes',
    );
    return '$_temp0';
  }

  @override
  String get diagram => 'Diagram';

  @override
  String get diagramViewSource => 'Vis kilde';

  @override
  String get diagramHideSource => 'Skjul kilde';

  @override
  String diagramPreviewUnavailable(String reason) {
    return 'Diagramforhåndsvisning utilgjengelig ($reason)';
  }

  @override
  String get planUnavailable => 'Plan utilgjengelig';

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
  String get planApproveAndRun => 'Godkjenn og kjør';

  @override
  String get planStatusProposed => 'Plan';

  @override
  String get planStatusApproved => 'Plan godkjent';

  @override
  String get planStatusRejected => 'Plan avvist';

  @override
  String get planStatusSuperseded => 'Plan erstattet';

  @override
  String planRevisionLabel(int revision) {
    return 'Revisjon $revision';
  }

  @override
  String get planOpen => 'Åpne plan';

  @override
  String get planTabTitle => 'Plan';

  @override
  String get planRefineTitle => 'Juster planen';

  @override
  String get planRefineHint => 'Hva bør endres?';

  @override
  String get planRejectTitle => 'Avvis planen';

  @override
  String get planRejectReasonHint => 'Hvorfor? (valgfritt)';

  @override
  String get planStepsHeading => 'Trinn';

  @override
  String get planClarificationsHeading => 'Avklaringer';

  @override
  String planDependsOn(String steps) {
    return 'Avhenger av $steps';
  }

  @override
  String get modeDegraded => 'Redusert';

  @override
  String modeDegradedTooltip(String mode, String adapter) {
    return '$mode-modus på $adapter baserer seg bare på sandkassen; agentens egne filverktøy fanges ikke opp.';
  }

  @override
  String get artifactUnavailable => 'Artefakt utilgjengelig';

  @override
  String artifactRevisionLabel(int count) {
    return '$count revisjoner';
  }

  @override
  String get artifactShowMore => 'Vis mer';

  @override
  String get artifactShowLess => 'Vis mindre';

  @override
  String get artifactCopy => 'Kopier';

  @override
  String get artifactCopied => 'Artefakt kopiert';

  @override
  String get artifactsTabLabel => 'Artefakter';

  @override
  String get ideTabMemory => 'Minne';

  @override
  String get spaceMemoryEmptyTitle => 'Dette området har ingen minne ennå';

  @override
  String get spaceMemoryEmptyBody =>
      'Hver kjøring i dette området leser minnet sitt før den starter. Skriv ned beslutninger, konvensjoner og hvor ting ligger, og legg ved sakene og dokumentene som betyr noe.';

  @override
  String get spaceMemoryEmptyReadOnly =>
      'Hver kjøring i dette området leser minnet sitt før den starter. Ingen har skrevet det ennå.';

  @override
  String get spaceMemoryWrite => 'Skriv minne';

  @override
  String get spaceMemoryEdit => 'Rediger';

  @override
  String get spaceMemoryEditorHint =>
      'Beslutninger, konvensjoner, hvor ting ligger, åpne spørsmål…';

  @override
  String spaceMemoryUpdatedBy(String name, String time) {
    return 'Oppdatert av $name $time';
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
      other: '$countString av $limitString tegn',
      one: '$countString av 1 tegn',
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
          '$overString tegn over grensen. Hold minnet kort, og legg ved et dokument for lengre innhold.',
      one:
          '1 tegn over grensen. Hold minnet kort, og legg ved et dokument for lengre innhold.',
    );
    return '$_temp0';
  }

  @override
  String get spaceMemoryReadOnly =>
      'Du kan lese dette minnet, men ikke endre det.';

  @override
  String get spaceMemoryConflictTitle => 'Minnet ble endret mens du redigerte';

  @override
  String get spaceMemoryConflictBody =>
      'Sammenlign den lagrede versjonen med utkastet ditt, og last deretter den lagrede versjonen eller lagre utkastet over den.';

  @override
  String get spaceMemoryConflictLatest => 'Lagret versjon';

  @override
  String get spaceMemoryConflictDraft => 'Ditt utkast';

  @override
  String get spaceMemoryConflictReload => 'Last lagret versjon';

  @override
  String get spaceMemoryConflictOverwrite => 'Lagre utkastet mitt over den';

  @override
  String get spaceMemoryAttachmentsTitle => 'Lagt ved';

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
      'Legg ved sakene og dokumentene alle kjøringer i dette området bør kjenne til.';

  @override
  String get spaceMemoryAttach => 'Legg ved';

  @override
  String spaceMemoryAttachmentsFull(int limit) {
    final intl.NumberFormat limitNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String limitString = limitNumberFormat.format(limit);

    String _temp0 = intl.Intl.pluralLogic(
      limit,
      locale: localeName,
      other:
          'Minnet kan holde høyst $limitString vedlegg. Fjern ett for å legge ved et annet.',
      one:
          'Minnet kan holde høyst 1 vedlegg. Fjern det for å legge ved et annet.',
    );
    return '$_temp0';
  }

  @override
  String get spaceMemoryAttachmentNotReadable => 'Ikke lesbar for deg';

  @override
  String get spaceMemoryAttachmentMissing => 'Slettet eller i papirkurven';

  @override
  String get spaceMemoryKindTicket => 'Sak';

  @override
  String get spaceMemoryKindDocument => 'Dokument';

  @override
  String spaceMemoryAttachmentLabel(String title, String state) {
    return '$title · $state';
  }

  @override
  String get spaceMemoryPickerTitle => 'Legg ved til områdets minne';

  @override
  String get spaceMemoryPickerSearch => 'Søk i saker og dokumenter';

  @override
  String get spaceMemoryPickerTickets => 'Saker';

  @override
  String get spaceMemoryPickerDocuments => 'Dokumenter';

  @override
  String get spaceMemoryPickerNoMatches => 'Ingen treff';

  @override
  String get spaceMemoryPickerAttached => 'Lagt ved';

  @override
  String get spaceMemoryRefusalConflict =>
      'Minnet ble endret etter at du åpnet det. Last den lagrede versjonen og prøv igjen.';

  @override
  String get spaceMemoryRefusalTooLong =>
      'Minnet er for langt. Hold det kort, og legg ved et dokument for lengre innhold.';

  @override
  String get spaceMemoryRefusalAttachmentsFull =>
      'Minnet har allerede så mange vedlegg som det kan holde. Fjern ett først.';

  @override
  String get artifactsEmptyTitle => 'Ingen artefakter ennå';

  @override
  String get artifactsEmptyBody =>
      'Når en agent publiserer en tabell, et diagram eller en graf her, vises den i denne listen.';

  @override
  String get artifactRevisionPickerLabel => 'Revisjon';

  @override
  String get artifactRestoreRevision => 'Gjenopprett denne revisjonen';

  @override
  String get artifactOpenInTab => 'Åpne i fane';

  @override
  String get artifactTitleFallback => 'Artefakt';

  @override
  String get providerGenerationLabel => 'Genereringsstandarder';

  @override
  String get providerGenerationHint =>
      'La et felt stå tomt for å bruke endepunktets egen standard. Modeller publiserer egne utdatatak og samplingoppskrifter; å servere én med andre verdier kan forringe den.';

  @override
  String get providerMaxTokensLabel => 'Maks utdata-tokens';

  @override
  String get addModel => 'Legg til modell';

  @override
  String get modelListTitle => 'Modelliste';

  @override
  String get railProvidersGroup => 'Leverandører';

  @override
  String get railCustomProvidersGroup => 'Egendefinerte leverandører';

  @override
  String get editModelSettings => 'Rediger modellinnstillinger';

  @override
  String get modelIdLabel => 'Modell-ID';

  @override
  String get modelIdImmutableHint =>
      'ID-en endepunktet serverer; fast når den er listet.';

  @override
  String get contextWindowLabel => 'Kontekstvindu';

  @override
  String get inputTypesLabel => 'Inndatatyper';

  @override
  String get outputTypesLabel => 'Utdatatyper';

  @override
  String get modalityText => 'Tekst';

  @override
  String get modalityImage => 'Bilde';

  @override
  String get modalityAudio => 'Lyd';

  @override
  String get modalityVideo => 'Video';

  @override
  String get modalityPdf => 'PDF';

  @override
  String get modelOverrideReset => 'Tilbakestill til automatisk';

  @override
  String get modelOverrideEdited => 'Redigert';

  @override
  String get manualModelBadge => 'Lagt til manuelt';

  @override
  String get modelIdRequired => 'Skriv inn en modell-id.';

  @override
  String get modelTokensInvalid => 'Skriv inn et positivt heltall av tokens.';

  @override
  String get removeModelAction => 'Fjern modell';

  @override
  String removeModelConfirmTitle(String model) {
    return 'Fjerne $model?';
  }

  @override
  String get removeModelConfirmBody =>
      'Modellen forlater listen, og agenter festet til den slutter å virke. Leverandøren påvirkes ikke.';

  @override
  String get addModelProviderTitle => 'Legg til modellleverandør';

  @override
  String get addModelProviderDescription =>
      'Konfigurer et egendefinert API-endepunkt og modellene dets.';

  @override
  String get modelListEmptyHint =>
      'Ingen modeller konfigurert. Legg til en modell for å bruke den i chat.';

  @override
  String get addProviderModelsHint =>
      'Modeller hentes live når endepunktet svarer. Legg til én manuelt bare hvis den ikke kan liste sine egne.';

  @override
  String get providerTemperatureLabel => 'Temperatur';

  @override
  String get providerTopPLabel => 'Top-p';

  @override
  String get providerTopKLabel => 'Top-k';

  @override
  String get providerGenerationSaved => 'Genereringsstandarder lagret';

  @override
  String get providerGenerationInvalid =>
      'Sjekk verdiene: maks utdata-tokens og top-k må være positive, temperatur 0–2, top-p 0–1.';

  @override
  String get providerGenerationOverridden => 'Overstyrt';

  @override
  String get branchNotPushed => 'ikke pushet';

  @override
  String branchNotOnRemote(String branch) {
    return '«$branch» finnes bare i denne samtalen';
  }

  @override
  String get branchNotOnRemoteHint =>
      'GitHub har aldri sett denne grenen, så en pull request kan ikke bruke den ennå. Publisering pusher committene som allerede er i worktree — ulagrede endringer blir stående.';

  @override
  String get publishBranch => 'Publiser gren';

  @override
  String branchPublished(String branch) {
    return 'Publiserte «$branch» til origin';
  }

  @override
  String branchPublishedWithUncommitted(int count) {
    return 'Gren publisert. $count ucommittete endring(er) ble ikke tatt med.';
  }

  @override
  String get composePrLoadingBranches => 'Laster grener fra GitHub…';

  @override
  String get composePrBranchesFailed =>
      'Kunne ikke laste grener fra GitHub. Skriv inn et grenavn, eller sjekk GitHub-tilkoblingen.';

  @override
  String get composePrSubtitleFromSpace =>
      'Fra denne samtalens gren — publiser den først hvis GitHub ikke har sett den';

  @override
  String get obsTabInsights => 'Innsikt';

  @override
  String get obsTabLive => 'Live';

  @override
  String get obsTabQuality => 'Kvalitet';

  @override
  String get obsTabUsage => 'Bruk';

  @override
  String get obsUsageTotalTokens => 'Totale tokens';

  @override
  String get obsUsagePeakTokens => 'Maks tokens';

  @override
  String get obsUsageLongestSession => 'Lengste økt';

  @override
  String get obsUsageCurrentStreak => 'Nåværende rekke';

  @override
  String get obsUsageLongestStreak => 'Lengste rekke';

  @override
  String obsUsageDayCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dager',
      one: '1 dag',
      zero: '0 dager',
    );
    return '$_temp0';
  }

  @override
  String get obsUsageTokenActivity => 'Tokenaktivitet';

  @override
  String get obsUsageActivityModeLabel => 'Tokenaktivitetsmodus';

  @override
  String get obsUsageModeDaily => 'Daglig';

  @override
  String get obsUsageModeWeekly => 'Ukentlig';

  @override
  String get obsUsageModeCumulative => 'Kumulativ';

  @override
  String get obsUsageTimeRange => 'Tidsperiode';

  @override
  String get obsUsageTrendTitle => 'Daglig tokentrend';

  @override
  String get obsUsageModelUsage => 'Modellbruk';

  @override
  String get obsUsageTokensLabel => 'tokens';

  @override
  String get obsUsageNoActivity => 'Ingen tokenbruk registrert ennå';

  @override
  String get obsUsageOtherModels => 'Andre';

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
    return 'Tokenaktivitet fra $start til $end. $activeDays aktive dager. Travleste dag $peak tokens.';
  }

  @override
  String get obsScreenSubtitle =>
      'Live agentkontroll, kostnadsattribusjon, kvoter og kvalitetssignaler';

  @override
  String get obsRangeLast24h => 'Siste 24 timer';

  @override
  String get obsRangeLast7d => 'Siste 7 dager';

  @override
  String get obsRangeLast30d => 'Siste 30 dager';

  @override
  String get obsRangeAll => 'All tid';

  @override
  String get obsAddFilter => 'Legg til filter';

  @override
  String get obsFilterModel => 'Modell';

  @override
  String get obsFilterStatus => 'Status';

  @override
  String get obsFilterRole => 'Rolle';

  @override
  String get obsKpiTotalRuns => 'Totale kjøringer';

  @override
  String get obsKpiTotalCost => 'Total kostnad';

  @override
  String get obsKpiErrorRate => 'Feilrate';

  @override
  String get obsKpiCacheRate => 'Cache-rate';

  @override
  String get obsKpiTokensPerSec => 'Tokens / sek';

  @override
  String get obsKpiAvgLatency => 'Snitt latenstid';

  @override
  String get obsKpiTtft => 'Tid til første token';

  @override
  String obsDeltaVsPrevious(String delta) {
    return '$delta mot forrige periode';
  }

  @override
  String get obsChartActivity => 'Aktivitet';

  @override
  String get obsChartCost => 'Kostnad over tid';

  @override
  String get obsLegendRuns => 'Kjøringer';

  @override
  String get obsLegendErrors => 'Feil';

  @override
  String get obsAgentsTitle => 'Agenter';

  @override
  String get obsShowFewerConversations => 'Vis færre';

  @override
  String get obsConversationsTitle => 'Samtaler';

  @override
  String obsShowAllConversations(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Vis alle $count samtaler',
      one: 'Vis 1 samtale',
    );
    return '$_temp0';
  }

  @override
  String get obsColConversation => 'Samtale';

  @override
  String get obsFilterConversation => 'Samtale';

  @override
  String get obsRunsTitle => 'Kjøringer';

  @override
  String get obsNoRunsInRange => 'Ingen kjøringer i dette intervallet';

  @override
  String get obsColTime => 'Tid';

  @override
  String get obsColAgent => 'Agent';

  @override
  String get obsColStatus => 'Status';

  @override
  String get obsColModel => 'Modell';

  @override
  String get obsColDuration => 'Varighet';

  @override
  String get obsColTokens => 'Tokens';

  @override
  String get obsColCost => 'Kostnad';

  @override
  String get obsColErrors => 'Feil';

  @override
  String get obsColRuns => 'Kjøringer';

  @override
  String get obsColAvgLatency => 'Snitt latenstid';

  @override
  String get obsColLastActive => 'Sist aktiv';

  @override
  String get obsStatusPending => 'Ventende';

  @override
  String get obsStatusRunning => 'Kjører';

  @override
  String get obsStatusCompleted => 'Fullført';

  @override
  String get obsStatusError => 'Feil';

  @override
  String get obsRosterEmpty => 'Ingen agenter ennå';

  @override
  String get obsRosterEmptyDescription =>
      'Send en agent, så vises den her live — status, gjeldende verktøy, tokens, kostnad.';

  @override
  String get obsKillAgent => 'Avslutt agent';

  @override
  String get obsRosterTokensLabel => 'tok';

  @override
  String get obsCostByRoleTitle => 'Kostnad etter rolle';

  @override
  String get obsCostByRoleSubtitle =>
      'Hvor dette arbeidsområdet bruker, etter agentrolle';

  @override
  String get obsRoleMain => 'Hoved';

  @override
  String get obsRoleSubagents => 'Underagenter';

  @override
  String obsRoleSplitCaption(String main, String sub) {
    return 'Hoved: $main · underagenter: $sub';
  }

  @override
  String get obsTotal => 'Totalt';

  @override
  String get obsTokenModelTitle => 'Tokenmodell (5 akser)';

  @override
  String get obsTokenModelSubtitle =>
      'Hver token dette arbeidsområdet har brukt, etter akse';

  @override
  String get obsAxisInput => 'Inndata';

  @override
  String get obsAxisOutput => 'Utdata';

  @override
  String get obsAxisReasoning => 'Resonnering';

  @override
  String get obsAxisCacheRead => 'Cache-lesing';

  @override
  String get obsAxisCacheWrite => 'Cache-skriving';

  @override
  String get obsTotalTokens => 'Totale tokens';

  @override
  String get obsCacheDiscountNote =>
      'Cache-lese-tokens faktureres med rabatt, så de koster langt mindre enn samme volum ferske inndata.';

  @override
  String get obsByModelTitle => 'Etter modell';

  @override
  String get obsByModelSubtitle => 'Token- og kostnadsbruk per modell';

  @override
  String get obsNoModelUsage => 'Ingen modellbruk registrert ennå.';

  @override
  String obsRunCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kjøringer',
      one: '1 kjøring',
    );
    return '$_temp0';
  }

  @override
  String get obsPerRunTitle => 'Per kjøring';

  @override
  String get obsPerRunSubtitle => 'Typisk tokenkostnad for en enkelt kjøring';

  @override
  String get obsMedianRunTokens => 'Median kjøringstokens';

  @override
  String get obsMedianRunTokensSub => 'Midtpunkt på tvers av alle kjøringer';

  @override
  String get obsRunsInWorkspace => 'I dette arbeidsområdet';

  @override
  String get obsCostShare => 'Kostnadsandel';

  @override
  String get obsQuotaConfiguredLimits => 'Konfigurerte grenser';

  @override
  String get obsQuotaConfiguredLimitsSubtitle =>
      'Bruk mot takene du satte, verste status først.';

  @override
  String get obsQuotaAddLimit => 'Legg til grense';

  @override
  String get obsQuotaNoLimits =>
      'Ingen kvotegrenser konfigurert ennå — legg til én for å følge bruk mot et tak.';

  @override
  String obsQuotaRemoveSemantic(String title) {
    return 'Fjern $title-grense';
  }

  @override
  String obsQuotaResetDetail(String duration, String status) {
    return 'Tilbakestilles om $duration · $status';
  }

  @override
  String get obsQuotaUsageWindows => 'Bruksvinduer';

  @override
  String get obsQuotaUsageWindowsSubtitle =>
      'Observert bruk på tvers av alle leverandører, uten tak.';

  @override
  String get obsQuotaNoUsage => 'Ingen bruk registrert ennå.';

  @override
  String get obsQuotaTokensUsed => 'Tokens brukt';

  @override
  String get obsQuotaRequests => 'Forespørsler';

  @override
  String get obsQuotaUnitTokens => 'tokens';

  @override
  String get obsQuotaUnitRequests => 'forespørsler';

  @override
  String get obsQuotaUnitCost => 'kostnad';

  @override
  String get obsQuotaAddLimitTitle => 'Legg til kvotegrense';

  @override
  String get obsQuotaProviderLabel => 'Leverandør';

  @override
  String get obsQuotaWindowLabel => 'Vindu';

  @override
  String get obsQuotaUnitLabel => 'Enhet';

  @override
  String obsQuotaLimitLabel(String unit) {
    return 'Grense ($unit)';
  }

  @override
  String get obsQuotaCentsHint => 'I amerikanske cent (500 = \$5.00).';

  @override
  String get obsQuotaStatusOk => 'Ok';

  @override
  String get obsQuotaStatusWarning => 'Advarsel';

  @override
  String get obsQuotaStatusExhausted => 'Oppbrukt';

  @override
  String get obsQuotaStatusUnknown => 'Ukjent';

  @override
  String get obsGoalNoActiveTitle => 'Ingen aktivt mål';

  @override
  String get obsGoalNoActiveBody =>
      'Sett et mål for å gi agentene et objektiv og et valgfritt tokenbudsjett. Når kjøringer fullføres, fylles budsjettet, og agentene dyttes til å avslutte når det nesten er brukt opp.';

  @override
  String get obsGoalSetGoal => 'Sett et mål';

  @override
  String get obsGoalTokenBudget => 'Tokenbudsjett';

  @override
  String obsGoalTokensLeft(String tokens) {
    return '$tokens igjen';
  }

  @override
  String obsGoalTokensUsedNoBudget(String tokens) {
    return '$tokens (ingen budsjett satt)';
  }

  @override
  String get obsGoalTokensUsed => 'Tokens brukt';

  @override
  String get obsGoalElapsed => 'Forløpt';

  @override
  String get obsGoalWrapUp => 'Avslutt';

  @override
  String get obsGoalClear => 'Fjern mål';

  @override
  String get obsGoalFallbackTitle => 'Mål';

  @override
  String get obsGoalSubtitle => 'Målmodus-budsjett';

  @override
  String get obsGoalStatusActive => 'Aktiv';

  @override
  String get obsGoalStatusPaused => 'På pause';

  @override
  String get obsGoalStatusBudgetLimited => 'Budsjettbegrenset';

  @override
  String get obsGoalStatusComplete => 'Ferdig';

  @override
  String get obsGoalStatusDropped => 'Avbrutt';

  @override
  String get obsGoalObjectiveLabel => 'Objektiv';

  @override
  String get obsGoalBudgetLabel => 'Tokenbudsjett (valgfritt)';

  @override
  String get obsGoalSetAction => 'Sett mål';

  @override
  String get obsBenchmarkPassAt1 => 'pass@1';

  @override
  String get obsBenchmarkSuccessPct => 'Suksess %';

  @override
  String get obsBenchmarkPassed => 'Bestått';

  @override
  String get obsBenchmarkFailed => 'Mislyktes';

  @override
  String get obsBenchmarkErrors => 'Feil';

  @override
  String get obsBenchmarkSpend => 'Forbruk';

  @override
  String get obsBenchmarkCostPerTask => 'Kostnad / oppgave';

  @override
  String get obsBenchmarkTrials => 'Forsøk';

  @override
  String get obsBenchmarkNoTrials => 'Ingen kjøringer å score ennå.';

  @override
  String obsBenchmarkAndMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Og $count til',
      one: 'Og 1 til',
    );
    return '$_temp0';
  }

  @override
  String get obsBenchmarkTrialPass => 'Bestått';

  @override
  String get obsBenchmarkTrialFail => 'Ikke bestått';

  @override
  String get obsBenchmarkTrialError => 'Feil';

  @override
  String get obsBenchmarkTrialRunning => 'Kjører';

  @override
  String get obsBenchmarkReward => 'Belønning';

  @override
  String get obsBenchmarkReport => 'Rapport';

  @override
  String get obsBenchmarkCopyMarkdown => 'Kopier markdown';

  @override
  String get obsBenchmarkCopied => 'Rapport kopiert til utklippstavlen';

  @override
  String get obsBehaviorCaption =>
      'Dette er frustrasjonssignaler hentet fra dine egne meldinger — en avlesning av samtalehelse, ikke en poengsum for agentene. Beregnes lokalt; ingenting forlater denne enheten.';

  @override
  String get obsBehaviorMessagesAnalyzed => 'Meldinger analysert';

  @override
  String get obsBehaviorTotalSignals => 'Totale signaler';

  @override
  String get obsBehaviorYelling => 'Roping';

  @override
  String get obsBehaviorProfanity => 'Banning';

  @override
  String get obsBehaviorAnguish => 'Fortvilelse';

  @override
  String get obsBehaviorNegation => 'Negasjon';

  @override
  String get obsBehaviorRepetition => 'Gjentakelse';

  @override
  String get obsBehaviorBlame => 'Skyld';

  @override
  String get obsBehaviorConversationsTitle => 'Mest frustrerte samtaler';

  @override
  String get obsBehaviorConversationsSubtitle =>
      'Rangert etter signaltetthet på tvers av meldingene dine.';

  @override
  String get obsBehaviorNoSignals =>
      'Ingen frustrasjonssignaler oppdaget — smult vann.';

  @override
  String obsBehaviorMessagesCount(String count) {
    return '$count meldinger analysert';
  }

  @override
  String obsBehaviorSignalsCount(String count) {
    return '$count signaler';
  }

  @override
  String get obsAgentStatusIdle => 'Inaktiv';

  @override
  String get obsAgentKindSub => 'Under';

  @override
  String get noChecksOnCommit => 'Ingen sjekker har kjørt på denne committen.';

  @override
  String checksSummaryRunning(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Kjører — $count jobber',
      one: 'Kjører — 1 jobb',
    );
    return '$_temp0';
  }

  @override
  String checksSummarySuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Alle sjekker bestått — $count jobber',
      one: 'Alle sjekker bestått — 1 jobb',
    );
    return '$_temp0';
  }

  @override
  String checksSummaryNeutral(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Fullført — $count jobber',
      one: 'Fullført — 1 jobb',
    );
    return '$_temp0';
  }

  @override
  String checksSummaryFailure(int failed, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$total jobber',
      one: '1 jobb',
    );
    return '$failed av $_temp0 mislyktes';
  }

  @override
  String graphJobsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count jobber',
      one: '1 jobb',
    );
    return '$_temp0';
  }

  @override
  String matrixJobLabel(String jobId) {
    return 'Matrise: $jobId';
  }

  @override
  String get jobLogsPending => 'Logger vises her når jobben er ferdig.';

  @override
  String get jobLogsUnavailable =>
      'Logger er ikke tilgjengelige for denne jobben.';

  @override
  String get noLogsForStep => 'Ingen logger fanget for dette steget.';

  @override
  String get jobLogsTruncated => 'Logg avkortet — viser den nyeste utdataen.';

  @override
  String get fullLog => 'Full logg';

  @override
  String get copyLogs => 'Kopier logger';

  @override
  String get resizeGraph => 'Dra for å endre størrelse på grafen';

  @override
  String workflowRunStartedAgo(String time) {
    return 'Startet $time';
  }

  @override
  String workflowRunCompletedAgo(String time) {
    return 'Fullført $time';
  }

  @override
  String get chatBridgesTitle => 'Chat-broer';

  @override
  String chatProviderDescription(String provider, String command) {
    return 'Nevn boten i $provider for å sette en agent på noe, eller lag sakutkast med $command.';
  }

  @override
  String chatConnectProvider(String provider) {
    return 'Koble til $provider';
  }

  @override
  String get chatDisconnectProvider => 'Koble fra';

  @override
  String chatConnectedTo(String botName, String teamName) {
    return '$botName i $teamName';
  }

  @override
  String get chatStateLive => 'Live';

  @override
  String get chatStateConnecting => 'Kobler til…';

  @override
  String get chatStateError => 'Tilkoblingsfeil';

  @override
  String get chatNotConnected => 'Ikke tilkoblet';

  @override
  String chatStreamingUnavailable(String provider) {
    return 'Live-strømming er av for denne $provider-appen — svar kommer som én melding.';
  }

  @override
  String chatAdminOnly(String provider) {
    return 'Bare en admin kan koble til $provider for dette arbeidsområdet.';
  }

  @override
  String chatConnectHint(String provider) {
    return 'Opprett en $provider-app, og lim inn påloggingsinformasjonen her. Control Center kobler ut til $provider, så denne serveren trenger ingen offentlig adresse.';
  }

  @override
  String chatOpenConsole(String provider) {
    return 'Åpne $provider-konsoll';
  }

  @override
  String get chatOpenSetupGuide => 'Oppsettsveiledning';

  @override
  String get chatFieldBotToken => 'Bot-token';

  @override
  String get chatFieldAppToken => 'App-nivå-token';

  @override
  String get chatFieldConfigRefreshToken => 'Appkonfigurasjonstoken';

  @override
  String chatFieldOptional(String label) {
    return '$label (valgfritt)';
  }

  @override
  String chatLinkMyAccount(String provider) {
    return 'Knytt $provider-kontoen min';
  }

  @override
  String chatLinkMyAccountDescription(String provider) {
    return 'Knytt $provider-kontoen din slik at meldinger du sender der, attribueres til deg.';
  }

  @override
  String chatLinkedAs(String externalUserId) {
    return 'Knyttet til $externalUserId';
  }

  @override
  String chatLinkCodeTitle(String provider) {
    return 'Knytt $provider-kontoen din';
  }

  @override
  String chatLinkCodeInstruction(String provider) {
    return 'Send denne koden til $provider-boten i en direktemelding. Den virker én gang og utløper om 15 minutter.';
  }

  @override
  String chatLinkCodeLinked(String provider) {
    return '$provider-kontoen din er nå knyttet — meldinger du sender der, attribueres til deg.';
  }

  @override
  String get chatLinkedAccounts => 'Knyttede kontoer';

  @override
  String chatNoLinkedAccounts(String provider) {
    return 'Ingen har knyttet $provider-kontoen sin ennå.';
  }

  @override
  String chatLinkedMemberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count knyttede kontoer',
      one: '1 knyttet konto',
    );
    return '$_temp0';
  }

  @override
  String chatLinkMethodEmail(String externalUserId) {
    return '$externalUserId · matchet på e-post';
  }

  @override
  String chatLinkMethodCode(String externalUserId) {
    return '$externalUserId · knyttet med en kode';
  }

  @override
  String get chatUnlink => 'Fjern tilknytning';

  @override
  String get chatCustomizeBot => 'Tilpass bot';

  @override
  String get chatCustomizeBotDescription =>
      'Gi boten nytt navn, endre hva den sier om seg selv, eller gi slash-kommandoen nytt navn.';

  @override
  String get chatCustomizeBotUnavailable =>
      'Control Center trenger et appkonfigurasjonstoken for å redigere boten. Koble til på nytt og inkluder ett.';

  @override
  String chatCreateAppTitle(String provider) {
    return 'Opprett $provider-appen';
  }

  @override
  String chatCreateAppHint(String provider) {
    return 'Control Center kan opprette $provider-appen for deg, med riktige tillatelser og hendelser allerede satt. Du fullfører i $provider, og limer deretter inn påloggingsinformasjonen her.';
  }

  @override
  String get chatCreateApp => 'Opprett app';

  @override
  String get chatCreateAppCta => 'Opprett app for meg';

  @override
  String get chatAppNameLabel => 'Appnavn';

  @override
  String get chatBotDisplayNameLabel =>
      'Botnavn (det medlemmene skriver etter @)';

  @override
  String get chatDescriptionLabel => 'Kort beskrivelse';

  @override
  String get chatAgentDescriptionLabel => 'Hva boten sier den kan gjøre';

  @override
  String get chatCommandLabel => 'Slash-kommando';

  @override
  String get chatDirectMessages => 'Direktemeldinger';

  @override
  String chatDirectMessagesHint(String provider) {
    return 'Lar medlemmer chatte med boten i en DM. Kan kreve et betalt $provider-abonnement.';
  }

  @override
  String chatAppCreated(String provider, String appId) {
    return '$provider opprettet appen $appId.';
  }

  @override
  String chatRemainingSteps(String provider) {
    return 'Noen steg gjenstår, og bare $provider kan gjøre dem:';
  }

  @override
  String get chatStepAppToken => 'Generer et app-nivå-token';

  @override
  String get chatStepInstall => 'Installer appen';

  @override
  String get chatOpenAppSettings => 'Åpne appinnstillinger';

  @override
  String get chatContinueToCredentials => 'Lim inn påloggingsinformasjonen';

  @override
  String chatBotUpdated(String provider) {
    return 'Bot oppdatert i $provider.';
  }

  @override
  String chatScopesChangedReinstall(String provider) {
    return '$provider endret appens tillatelser. Installer appen på nytt for at de skal tre i kraft.';
  }

  @override
  String get chatReinstallApp => 'Installer app på nytt';

  @override
  String chatIconNotEditable(String provider) {
    return 'Botens ikon kan bare endres i ${provider}s egne appinnstillinger.';
  }

  @override
  String chatCreateAppLinkHint(String provider) {
    return 'Du kan også opprette den i $provider selv — ingen token nødvendig. Innstillingene over følger med lenken.';
  }

  @override
  String chatCreateAppWithLink(String provider) {
    return 'Opprett i $provider';
  }

  @override
  String chatSetupLinkBody(String provider) {
    return '$provider åpnet i nettleseren med denne konfigurasjonen forhåndsutfylt. Opprett appen der, fullfør deretter disse stegene og kom tilbake med tokenene.';
  }

  @override
  String chatSetupLinkNotManageable(String provider) {
    return '$provider rapporterer ikke hvilken app den opprettet, så å tilpasse boten herfra trenger et appkonfigurasjonstoken senere.';
  }

  @override
  String get chatStepCreateApp =>
      'Opprett appen fra den forhåndsutfylte konfigurasjonen';

  @override
  String chatStepCreateAppHint(String provider) {
    return 'Velg et arbeidsområde i $provider og bekreft.';
  }

  @override
  String get chatStepAppTokenHint =>
      'Basic information → app-level tokens, med connections:write-skopet.';

  @override
  String get chatStepInstallHint =>
      'Install app → kopier bot user OAuth-tokenet.';

  @override
  String get aboutAppVersion => 'Appversjon';

  @override
  String get aboutServerVersion => 'Tilkoblet server';

  @override
  String get aboutRpcCatalog => 'RPC-katalog';

  @override
  String get aboutServerUnknown => 'Ikke rapportert';

  @override
  String get serverStaleTitle =>
      'Den medfølgende serveren er eldre enn denne appen';

  @override
  String serverStaleBody(String serverVersion, String appVersion) {
    return 'Den kjørende cc_server er $serverVersion mens denne appen er $appVersion. Start appen på nytt slik at den tar i bruk den nyeste medfølgende serverbyggen.';
  }

  @override
  String get serverStaleRemoteTitle =>
      'Den tilkoblede serveren er eldre enn denne appen';

  @override
  String serverStaleRemoteBody(String serverVersion, String appVersion) {
    return 'Den tilkoblede cc_server er $serverVersion mens denne appen er $appVersion. Oppdater serveren og start cc_server-prosessen på nytt.';
  }

  @override
  String get updateCheckButton => 'Se etter oppdateringer';

  @override
  String get updateChecking => 'Ser etter oppdateringer…';

  @override
  String get updateUpToDate => 'Du er à jour';

  @override
  String get updateDeferredBusy =>
      'En oppdatering er klar, men et møte tar opp — den spør etter at det er ferdig.';

  @override
  String get updateOpenedReleasesPage => 'Åpnet utgivelsessiden i nettleseren.';

  @override
  String get updateCheckFailed => 'Oppdateringssjekk mislyktes';

  @override
  String updateAvailableVersion(String version) {
    return 'Versjon $version er tilgjengelig.';
  }

  @override
  String get updateBannerTitle => 'En ny Control Center er tilgjengelig';

  @override
  String get updateBannerRefresh => 'Oppdater';

  @override
  String get updateBlockedRecording =>
      'Oppdatering er satt på pause mens et møte tar opp — den lastes på nytt når det er ferdig.';

  @override
  String get settingsScopeYou => 'Deg';

  @override
  String get settingsScopeWorkspace => 'Arbeidsområde';

  @override
  String get settingsScopeServer => 'Server';

  @override
  String get settingsProfile => 'Profil og identitet';

  @override
  String get settingsYourDevices => 'Dine enheter';

  @override
  String get settingsWorkspaceGeneral => 'Generelt';

  @override
  String get settingsServerConnection => 'Tilkobling og status';

  @override
  String get settingsModelProviders => 'Modellleverandører';

  @override
  String get settingsVoiceModels => 'Stemme- og møtemodeller';

  @override
  String get settingsDiagnostics => 'Diagnostikk og personvern';

  @override
  String get settingsAbout => 'Om';

  @override
  String get settingsProfileDescription =>
      'Navnet, e-posten og git-identiteten din i dette arbeidsområdet. Når du bytter arbeidsområde, bytter du dette overlegget; brukernavn, innlogging og enheter ligger på kontoen din under Deg → Profil.';

  @override
  String get settingsServerConnectionDescription =>
      'Hvilken server denne klienten snakker med, og hvordan denne serveren deles (mDNS, tunneler, relé).';

  @override
  String get settingsAboutDescription => 'Byggidentitet og oppdateringer.';

  @override
  String get settingsDiagnosticsDescription =>
      'Isolering, indeksering, synkronisering, logging og krasjrapportering for denne installasjonen.';

  @override
  String get settingsWorkspaceGeneralDescription =>
      'Retningslinjer og konvensjoner som deles av alle i dette arbeidsområdet.';

  @override
  String get settingsWorkspaceMeetingsDescription =>
      'Notatmaler og lagrede stemmer for møter i dette arbeidsområdet.';

  @override
  String get settingsWorkspacePolicyLabel => 'Arbeidsområdepolicy';

  @override
  String get settingsWorkspacePolicyDescription =>
      'Gjelder for hvert medlem og hver agent i dette arbeidsområdet.';

  @override
  String get settingsSecretGlobsLabel => 'Hemmelige stiutelatelser';

  @override
  String get settingsSecretGlobsHelp =>
      'Én glob per linje. Disse stiene er skjult for lesere og gjester på kodebærende flater, i tillegg til de innebygde standardene.';

  @override
  String get settingsReviewConcurrencyLabel => 'Gjennomgangs-fan-out';

  @override
  String get settingsReviewConcurrencyHelp =>
      'Hvor mange reviewere som sendes parallelt når ingen eksplisitt antall er gitt.';

  @override
  String get settingsReviewLevelLabel => 'Gjennomgangsnivå';

  @override
  String get settingsReviewLevelHelp =>
      'Hvor dypt AI-gjennomgangen går, og hvor mye av det den finner som rapporteres først. Ingenting kastes — et lettere nivå grupperer mindre funn i stedet for å droppe dem.';

  @override
  String get reviewLevelLight => 'Lett';

  @override
  String get reviewLevelBalanced => 'Balansert';

  @override
  String get reviewLevelThorough => 'Grundig';

  @override
  String get reviewLevelLightHint =>
      'Én reviewer. Bare det som materielt teller, rapporteres først.';

  @override
  String get reviewLevelBalancedHint =>
      'Tre reviewere som dekker QA, arkitektur og implementering.';

  @override
  String get reviewLevelThoroughHint =>
      'Legger til sikkerhets- og ytelsesspesialister, og rapporterer alt som ble funnet.';

  @override
  String get askAiReviewAtLevel => 'Gjennomgå på et annet nivå';

  @override
  String get reviewFindingResolve => 'Fikset';

  @override
  String get reviewFindingResolveHint =>
      'Merk dette funnet som fikset. Det teller ikke lenger mot gjennomgangen.';

  @override
  String reviewConfirmerLabel(int number) {
    return 'Reviewer $number';
  }

  @override
  String get reviewFindingDismiss => 'Avvis';

  @override
  String get reviewFindingDismissHint =>
      'Ikke et reelt problem. Reviewere slutter å flagge dette mønsteret på fremtidige PR-er.';

  @override
  String get reviewFindingReopen => 'Gjenåpne';

  @override
  String get reviewFindingStatusUndoLabel => 'Funnstatus';

  @override
  String get reviewFindingDismissTitle => 'Avvis dette funnet';

  @override
  String get reviewFindingDismissReasonHint =>
      'Hvorfor gjelder dette ikke? Reviewere leser det.';

  @override
  String reviewFindingStatusFailed(String error) {
    return 'Kunne ikke oppdatere funnet: $error';
  }

  @override
  String get reviewStaleTitle => 'Denne gjennomgangen er utdatert';

  @override
  String get reviewStaleBody =>
      'Pull requesten har gått videre siden denne gjennomgangen kjørte. Funn kan peke på kode som ikke lenger finnes.';

  @override
  String reviewStaleReviewedAt(String sha) {
    return 'Gjennomgått ved $sha';
  }

  @override
  String get reviewStaleRerun => 'Gjennomgå på nytt';

  @override
  String reviewStaleNotificationTitle(int prNumber) {
    return 'Gjennomgang utdatert på #$prNumber';
  }

  @override
  String reviewStaleNotificationBody(String title) {
    return '$title har nye committer siden siste gjennomgang.';
  }

  @override
  String get reviewCategorySecurity => 'Sikkerhet';

  @override
  String get reviewCategoryStability => 'Stabilitet';

  @override
  String get reviewCategoryDataIntegrity => 'Dataintegritet';

  @override
  String get reviewCategoryCorrectness => 'Korrekthet';

  @override
  String get reviewCategoryPerformance => 'Ytelse';

  @override
  String get reviewCategoryMaintainability => 'Vedlikeholdbarhet';

  @override
  String get reviewEffortQuickWin => 'Rask gevinst';

  @override
  String get reviewEffortModerate => 'Moderat';

  @override
  String get reviewEffortHeavyLift => 'Tungt løft';

  @override
  String get reviewProposedFix => 'Foreslått fiks';

  @override
  String get reviewAiAgentPrompt => 'Prompt for AI-agenter';

  @override
  String get reviewCopyAiPrompt => 'Kopier prompt';

  @override
  String get settingsWorkspaceAdminOnly =>
      'Bare arbeidsområdeadminer kan endre disse.';

  @override
  String get settingsModelsTitle => 'Modeller';

  @override
  String get settingsModelsDescription =>
      'Modellen og innsatsen en kjøring får når ingenting angir en, og modellen korte oppgaver bruker.';

  @override
  String get settingsModelsDefaultTitle => 'Standardmodell';

  @override
  String get settingsModelsDefaultDescription =>
      'Samtaler, pipeline-noder og tidsplaner som ikke angir en modell, kjører med denne. En samtale kan endre den når som helst.';

  @override
  String get settingsModelsDefaultUnset => 'Ikke satt';

  @override
  String get settingsModelsDefaultMissing =>
      'Uten standard blir en kjøring som ikke angir en modell avvist, til noen velger én.';

  @override
  String get settingsModelsSmallTaskTitle => 'Modell for korte oppgaver';

  @override
  String get settingsModelsSmallTaskDescription =>
      'Titler, sammendrag og andre korte oppgaver bruker denne modellen. Automatisk velger en rask modell fra standardmodellens leverandør.';

  @override
  String get settingsModelsSmallTaskAutomatic => 'Automatisk';

  @override
  String get workspaceBudgetTitle => 'Månedsbudsjett';

  @override
  String get workspaceBudgetDescription =>
      'Det mest arbeidsområdets kjøringer kan koste i én kalendermåned, regnet i UTC.';

  @override
  String workspaceBudgetSpentOf(String spent, String limit, int percent) {
    return '$spent brukt av $limit denne måneden ($percent %)';
  }

  @override
  String workspaceBudgetSpentNoLimit(String spent) {
    return '$spent brukt denne måneden. Ingen grense er satt.';
  }

  @override
  String get workspaceBudgetLimitLabel => 'Månedlig grense';

  @override
  String workspaceBudgetLimitInvalid(String max) {
    return 'Skriv et beløp over null, opp til $max.';
  }

  @override
  String get workspaceBudgetSave => 'Lagre grense';

  @override
  String get workspaceBudgetRemove => 'Fjern grense';

  @override
  String get workspaceBudgetHardStopTitle =>
      'Hold kjøringer uten tilsyn ved grensen';

  @override
  String get workspaceBudgetHardStopDescription =>
      'Når denne månedens forbruk når grensen, holdes kjøringer som starter uten at noen skriver (tidsplaner, mål, svar på pull requests, rapporter fra underordnede samtaler) tilbake i inntil 7 dager i påvente av en høyere grense eller neste måned, og agenter kan ikke starte underordnede samtaler. Kjøringer som allerede går, fullføres, og en melding en person sender, starter fortsatt en kjøring. Når grensen er av, registrerer den bare en advarsel når den nås.';

  @override
  String get workspaceBudgetBlockedTitle => 'Den månedlige grensen er nådd';

  @override
  String get workspaceBudgetBlockedBody =>
      'Kjøringer som ingen startet selv, er holdt tilbake, og agenter kan ikke starte underordnede samtaler. Hev eller fjern grensen for å slippe dem løs, eller vent til neste måned.';

  @override
  String get chatMyAccountsTitle => 'Knyttede chat-kontoer';

  @override
  String get settingsServerSso => 'Enkel pålogging';

  @override
  String get settingsServerSsoDescription =>
      'SAML- og OpenID Connect-innlogging med brukerprovisjonering';

  @override
  String get ssoProviderSaml => 'SAML';

  @override
  String get ssoProviderOidc => 'OpenID Connect';

  @override
  String get ssoEnabledDescription =>
      'Brukere kan logge inn med denne leverandøren';

  @override
  String get ssoEnabledDescriptionOn =>
      'Innlogging er aktiv for denne leverandøren';

  @override
  String get ssoIdpMetadataLabel => 'IdP-metadata-XML';

  @override
  String get ssoIdpMetadataHint => 'lim inn IdP-ens EntityDescriptor XML';

  @override
  String get ssoEmailAttributeLabel => 'E-postattributt';

  @override
  String get ssoDisplayNameAttributeLabel => 'Visningsnavnattributt';

  @override
  String get ssoGroupsAttributeLabel => 'Gruppeattributt';

  @override
  String get ssoIssuerLabel => 'Utsteder-URL';

  @override
  String get ssoClientIdLabel => 'Client ID';

  @override
  String get ssoGroupsClaimLabel => 'Gruppeclaim';

  @override
  String get ssoAutoMemberLabel =>
      'Legg brukere til hvert arbeidsområde ved første innlogging';

  @override
  String get ssoAutoMemberDescription =>
      'Slå av for å kreve en invitasjon per arbeidsområde';

  @override
  String get ssoAllowJitLabel =>
      'Provisjoner ukjente brukere ved første innlogging';

  @override
  String get ssoAllowJitDescription =>
      'Slå av for å avvise brukere uten en eksisterende konto';

  @override
  String get ssoAllowIdpInitiatedLabel =>
      'Godta uoppfordret (IdP-initiert) innlogging';

  @override
  String get ssoAllowIdpInitiatedDescription =>
      'Strengt for IdP-portaler som starter apper direkte';

  @override
  String get ssoWantResponseSignedLabel => 'Krev en signert svarkonvolutt';

  @override
  String get ssoWantResponseSignedDescription =>
      'Assertion-signaturer kreves alltid';

  @override
  String get ssoTestConnectionButton => 'Test tilkobling';

  @override
  String get ssoTestConnectionOk => 'Tilkoblingen virker:';

  @override
  String get ssoCopySpMetadata => 'Kopier SP-metadata';

  @override
  String get ssoCopySpMetadataDone => 'SP-metadata kopiert til utklippstavlen';

  @override
  String get ssoSavedToast => 'Innstillinger for enkel pålogging lagret';

  @override
  String get ssoUnavailable =>
      'Denne serveren eksponerer ikke innstillinger for enkel pålogging. Oppdater serverbinæren og prøv igjen.';

  @override
  String get ssoScimCardTitle => 'Brukerprovisjonering (SCIM)';

  @override
  String get ssoScimDescription =>
      'Pek identitetsleverandørens SCIM-kobling mot endepunktet under med et bearer-token. Deprovisjonering tilbakekaller økter og arbeidsområdetilgang innen sekunder. Serveren må være nåbar for IdP-en (tunnel eller offentlig URL).';

  @override
  String get ssoScimEndpoint => 'SCIM-endepunkt';

  @override
  String get ssoScimEndpointUnknownOrigin =>
      'Sett serverens offentlige URL eller slå på en tunnel først';

  @override
  String get ssoScimRegenerate => 'Regenerer token';

  @override
  String get ssoScimRegenerateConfirm =>
      'Generere et nytt SCIM bearer-token? Det forrige tokenet slutter å virke umiddelbart.';

  @override
  String get ssoScimTokenTitle => 'Bearer-token';

  @override
  String get ssoScimTokenPresent => 'Et token er konfigurert';

  @override
  String get ssoScimTokenAbsent =>
      'Ingen token ennå — generer ett for å slå på SCIM';

  @override
  String get ssoScimTokenOnce => 'SCIM-token (vises én gang)';

  @override
  String ssoSignInWith(String provider) {
    return 'Logg inn med $provider';
  }

  @override
  String get ssoOpensBrowser => 'Åpner nettleseren for å fullføre innloggingen';

  @override
  String get ssoWaitingForBrowser =>
      'Venter på at nettleseren skal fullføre innloggingen…';

  @override
  String get ssoBrowserOpenFailed =>
      'Kunne ikke åpne nettleseren for enkel pålogging';

  @override
  String get ssoUseManualPairing =>
      'Logg inn med en invitasjon eller paringsnøkkel i stedet';

  @override
  String get ssoHideManualPairing => 'Skjul manuell paring';

  @override
  String get ssoClientIdHint =>
      'Offentlig (PKCE) klient — ingen hemmelighet nødvendig';

  @override
  String get ssoClientSecretLabel => 'Klienthemmelighet (valgfritt)';

  @override
  String get ssoClientSecretHintUnset =>
      'Trengs bare for konfidensielle IdP-klienter';

  @override
  String get ssoClientSecretHintSet =>
      'En hemmelighet er lagret — la stå tomt for å beholde den';

  @override
  String get ssoPairingToggle =>
      'Tillat manuell paring (invitasjonskoder og paringsnøkler)';

  @override
  String get ssoPairingToggleDescription =>
      'Slå av for å gjøre tilslutning til kun enkel pålogging — nye enheter kommer via SSO-innlogginger; eksisterende enheter fortsetter å virke';

  @override
  String get ssoPairConfirmTitle => 'Koble til server?';

  @override
  String ssoPairConfirmBody(String server) {
    return 'Påloggingsinformasjon for $server kom inn, men ingen innlogging ble startet fra denne appen. Koble til denne serveren?';
  }

  @override
  String get ssoPairConfirmConnect => 'Koble til';

  @override
  String get ssoPairConfirmCancel => 'Ignorer';

  @override
  String get forgeConnections => 'Kodehosting';

  @override
  String get connect => 'Koble til';

  @override
  String get disconnect => 'Koble fra';

  @override
  String get notConnected => 'Ikke tilkoblet';

  @override
  String get checkingConnection => 'Sjekker tilkobling…';

  @override
  String forgeTokenTitle(String forge) {
    return '$forge-token';
  }

  @override
  String get settingsAudio => 'Lyd';

  @override
  String get settingsAudioDescription =>
      'Mikrofon, diktering, møteoppdagelse og lydlandskapsutdata.';

  @override
  String get audioDevicesSection => 'Lydenheter';

  @override
  String get inputProfileSection => 'Inndataprofil';

  @override
  String get inputProfileVoiceIsolation => 'Stemmeisolering';

  @override
  String get inputProfileVoiceIsolationHint =>
      'Stemmen din i forgrunnen. Musikk, video og annen lyd rundt deg dempes før diktering og møter transkriberes.';

  @override
  String get inputProfileStudio => 'Studio';

  @override
  String get inputProfileStudioHint =>
      'Mikrofonen uten noen behandling. For et stille rom, eller en mikrofon som allerede renser lyden selv.';

  @override
  String get inputProfileCustom => 'Egendefinert';

  @override
  String get inputProfileCustomHint => 'Velg behandlingen selv.';

  @override
  String get inputProfileEchoCancellation => 'Ekkokansellering';

  @override
  String get inputProfileEchoCancellationHint =>
      'Fjerner det denne datamaskinen spiller av fra mikrofonen, slik at en video eller et samtale ikke blir skrevet ned som om det var deg.';

  @override
  String get inputProfileNoiseSuppression => 'Støyreduksjon';

  @override
  String get inputProfileNoiseSuppressionHint =>
      'Demper lyd som ikke er stemmen din før den transkriberes.';

  @override
  String get voiceInputBehaviorSection => 'Diktering og møter';

  @override
  String get audioOutputDeviceTitle => 'Utdataenhet';

  @override
  String get audioOutputDefaultHint =>
      'All app-lyd spilles gjennom systemets standardutgang.';

  @override
  String get audioOutputGone =>
      'Den valgte utdataenheten er ikke lenger tilkoblet — systemstandarden brukes til du velger en annen.';

  @override
  String get reviewHubIntroBody =>
      'Agenter analyserer diffen, kartlegger endringsområdene og kommer til en konsensusdom.';

  @override
  String get reviewHubAlreadyRunning =>
      'En gjennomgang kjører allerede for denne pull requesten';

  @override
  String reviewHubDeltaSummary(int resolved, int added, int open) {
    return 'Siden siste gjennomgang: $resolved løst · $added nye · $open fortsatt åpne';
  }

  @override
  String reviewHubDeltaPreviousSha(String sha) {
    return 'Tidligere gjennomgått ved $sha';
  }

  @override
  String reviewArtifactFixAll(int count) {
    return 'Send $count funn til agent';
  }

  @override
  String reviewArtifactFixSelected(int count) {
    return 'Send $count valgte til agent';
  }

  @override
  String reviewArtifactCommentSelected(int count) {
    return 'Kommenter $count valgte';
  }

  @override
  String get webConnectStayConnected => 'Hold tilkoblingen på denne enheten';

  @override
  String get webConnectStayConnectedDetail =>
      'Hold tilkoblingen på denne enheten (lagrer nøkkelen din i denne nettleseren)';

  @override
  String failedToCreateWorkspace(String error) {
    return 'Kunne ikke opprette arbeidsområde: $error';
  }

  @override
  String committedRelative(String relative) {
    return 'committet $relative';
  }

  @override
  String get newConversation => 'Ny samtale';

  @override
  String get untitledConversation => 'Samtale uten tittel';

  @override
  String get conversationTitleOptionalHint =>
      'Valgfritt — la stå tomt, så navngir tittelmodellen den automatisk';

  @override
  String get contentSynthesizerUnavailable =>
      'Content synthesizer-agenten mangler eller har ingen fungerende runner';

  @override
  String get conversationTitleGenerate => 'Generer';

  @override
  String get conversationTitleNoMessages =>
      'Send en melding først. Tittelen lages ut fra den.';

  @override
  String get conversationTitleGenerateFailed =>
      'Kunne ikke generere en tittel. Prøv igjen.';

  @override
  String get startThread => 'Start tråd';

  @override
  String get deleteSpaceConfirm =>
      'Slette dette området? Alle meldinger går tapt.';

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
    return 'Siste svar $time';
  }

  @override
  String get signInAgain => 'Logg inn på nytt';

  @override
  String get forgeSignInBannerTitle =>
      'Kodehosting er ikke koblet til i dette arbeidsområdet';

  @override
  String get forgeSignInBannerBody =>
      'En pålogging er utløpt eller tilbakekalt, eller dette arbeidsområdet bruker sin egen GitHub-app. Pull requests, gjennomganger og synkronisering av repositorier er satt på pause til du logger på.';

  @override
  String get forgeSignInBannerAction => 'Logg på';

  @override
  String get ticketing => 'Saker';

  @override
  String get ticketingProviderHelp =>
      'Hvor sakene dine bor. Lokal holder dem i Control Center.';

  @override
  String providerComingSoon(String provider) {
    return '$provider (snart)';
  }

  @override
  String get ticketProviderLocal => 'Lokal';

  @override
  String get providerApps => 'Leverandørapper';

  @override
  String get providerAppsDescription =>
      'Apper denne serveren selv har registrert hos hver leverandør. Folk logger på gjennom dem, og bakgrunnsarbeid som webhooks, polling og synkronisering kjører på dem, aldri på en persons pålogging.';

  @override
  String get providerAppId => 'App-id';

  @override
  String get providerPrivateKey => 'Privat nøkkel';

  @override
  String get providerClientId => 'Client id';

  @override
  String get providerClientSecret => 'Client secret';

  @override
  String get providerCallbackUrl => 'Callback-URL';

  @override
  String get providerAppFullyConfigured =>
      'Serveren kan opptre som seg selv, og folk kan logge inn.';

  @override
  String get providerAppServerOnly =>
      'Serveren kan opptre som seg selv. Legg til en client id og secret for å la folk logge inn.';

  @override
  String get providerAppSignInOnly =>
      'Folk kan logge inn. Bakgrunnsarbeid faller tilbake til påloggingsinformasjonen deres.';

  @override
  String providerAppInstalledOn(String accounts) {
    return 'Påloggingsinformasjonen virker. Installert på: $accounts';
  }

  @override
  String get couldNotOpenBrowser =>
      'Ingen nettleser kunne åpnes. Kopier lenken og fullfør innloggingen selv.';

  @override
  String get contextUsage => 'Kontekstbruk';

  @override
  String get contextUsageFull => 'fullt';

  @override
  String get contextUsageTokens => 'tokens';

  @override
  String get contextSeeMore => 'Se mer';

  @override
  String get contextSegmentSystemPrompt => 'Systemprompt';

  @override
  String get contextSegmentRules => 'Regler';

  @override
  String get contextSegmentSkills => 'Ferdigheter';

  @override
  String get contextSegmentToolDefinitions => 'Verktøydefinisjoner';

  @override
  String get contextSegmentMcpTools => 'MCP- og dynamiske verktøy';

  @override
  String get contextSegmentDeferredTools => 'Verktøy lastet ved behov';

  @override
  String get contextSegmentSubagents => 'Underordnede samtaler';

  @override
  String get contextSegmentMemory => 'Minne';

  @override
  String get contextSegmentConversation => 'Samtale';

  @override
  String get contextSegmentRunner =>
      'Kjørerens prompt, verktøy og arbeid i turen';

  @override
  String get contextUsageMeasured => 'Rapportert av modellens siste kall';

  @override
  String get contextUsageEstimated =>
      'Anslått til en kjøring rapporterer forbruk';

  @override
  String get contextExplorerTitle => 'Kontekst';

  @override
  String get contextExplorerEverything => 'Alt';

  @override
  String get contextExplorerSelectPart =>
      'Velg en del for å inspisere innholdet';

  @override
  String get contextExplorerUnavailable => 'Kontekstoversikt utilgjengelig';

  @override
  String get contextRetry => 'Prøv på nytt';

  @override
  String get settingsFieldOptional => 'Valgfritt';

  @override
  String get settingsFilterHint => 'Filtrer denne listen';

  @override
  String get settingsValueNotAvailable => 'Ikke tilgjengelig ennå';

  @override
  String get settingsNoEntriesYet => 'Ingenting her ennå';

  @override
  String get settingsChangedBadge => 'Endret';

  @override
  String get ssoConnectionCardDescription =>
      'Velg hvordan folk logger inn på denne serveren, og slå deretter på den tilkoblingen.';

  @override
  String get ssoUseSamlForSignIn => 'Bruk SAML til innlogging';

  @override
  String get ssoUseOidcForSignIn => 'Bruk OpenID Connect til innlogging';

  @override
  String get ssoSaveConnection => 'Lagre tilkobling';

  @override
  String get ssoStateLive => 'Live';

  @override
  String get ssoStateConfiguredOff => 'Konfigurert, av';

  @override
  String get ssoStateOnIncomplete => 'På, ufullstendig';

  @override
  String get ssoStateActive => 'Aktiv';

  @override
  String get ssoStateAllowed => 'Tillatt';

  @override
  String get ssoStateNoToken => 'Ingen token';

  @override
  String get ssoSummaryDirectorySync => 'Katalogsynkronisering';

  @override
  String get ssoSummaryManualPairing => 'Manuell paring';

  @override
  String get ssoNoMethodLiveNote =>
      'Ingen innloggingsmetode er live. Nye enheter slutter seg til med en invitasjon eller paringsnøkkel til du konfigurerer en tilkobling og slår den på.';

  @override
  String get ssoMethodSamlBlurb =>
      'For identitetsleverandører som snakker SAML 2.0, som Okta, Entra ID eller Google Workspace.';

  @override
  String get ssoMethodOidcBlurb =>
      'For identitetsleverandører som snakker OpenID Connect. Vanligvis den enkleste av de to å sette opp.';

  @override
  String get ssoGroupIdentityProvider => 'Identitetsleverandør';

  @override
  String get ssoGroupIdentityProviderSamlDescription =>
      'Hvor assertions kommer fra, og hvordan denne serveren verifiserer dem.';

  @override
  String get ssoGroupIdentityProviderOidcDescription =>
      'Hvilken utsteder denne serveren stoler på, og klienten den autentiserer som.';

  @override
  String get ssoSpEntityIdShortLabel => 'SP entity ID';

  @override
  String get ssoSpEntityIdDescription =>
      'La stå tomt for å utlede den fra server-URL-en.';

  @override
  String get ssoIssuerDescription =>
      'Base-URL-en som serverer leverandørens discovery-dokument.';

  @override
  String get ssoSecretStored => 'Lagret';

  @override
  String get ssoGroupHandoff => 'Hva identitetsleverandøren din trenger';

  @override
  String get ssoGroupHandoffDescription =>
      'Lim inn disse i applikasjonen du opprettet hos leverandøren din.';

  @override
  String get ssoOriginUnknownTitle =>
      'Denne serveren kjenner ikke sin offentlige URL';

  @override
  String get ssoOriginUnknownBody =>
      'Innloggings- og callback-URL-ene bygges fra den, så leverandøren din kan ikke nå denne serveren før én er satt. Legg til en offentlig URL eller slå på en tunnel under Server → Tilkobling.';

  @override
  String get ssoAcsUrlLabel => 'Assertion consumer service (ACS) URL';

  @override
  String get ssoAcsUrlDescription =>
      'Der leverandøren din poster den signerte assertionen.';

  @override
  String get ssoSpEntityIdResolvedLabel => 'Service provider entity ID';

  @override
  String get ssoMetadataUrlLabel => 'SP-metadata-URL';

  @override
  String get ssoMetadataUrlDescription =>
      'Leverandører som importerer metadata kan hente den herfra i stedet.';

  @override
  String get ssoRedirectUriLabel => 'Redirect URI';

  @override
  String get ssoRedirectUriDescription =>
      'Legg denne til blant tillatte redirect URI-er for leverandørens applikasjon.';

  @override
  String get ssoSignInUrlLabel => 'Innloggings-URL';

  @override
  String get ssoSignInUrlDescription =>
      'Send folk hit for å starte en enkel pålogging.';

  @override
  String get ssoGroupAttributeMapping => 'Attributtkartlegging';

  @override
  String get ssoGroupAttributeMappingDescription =>
      'Hvilket claim som bærer hvert felt. Behold standardene med mindre leverandøren din gir dem nytt navn.';

  @override
  String get ssoGroupAccess => 'Tilgang og roller';

  @override
  String get ssoGroupAccessDescription =>
      'Hva noen som logger inn vellykket, får lov til å gjøre.';

  @override
  String get ssoDefaultRoleShortLabel => 'Standardrolle';

  @override
  String get ssoDefaultRoleDescription =>
      'Gis til alle hvis grupper ikke matcher noen kartlegging under.';

  @override
  String get ssoRoleMapShortLabel => 'Gruppe-til-rolle-kartlegging';

  @override
  String get ssoRoleMapDescription =>
      'Den første matchende gruppen vinner. Eier kan ikke tildeles på denne måten.';

  @override
  String get ssoRoleMapGroupHint => 'Gruppenavn fra leverandøren din';

  @override
  String get ssoRoleMapAdd => 'Legg til kartlegging';

  @override
  String get ssoRoleMapEmpty =>
      'Ingen kartlegginger — alle får standardrollen.';

  @override
  String get ssoClockSkewShortLabel => 'Klokkeforskjell';

  @override
  String get ssoClockSkewDescription =>
      'Sekunder toleranse på assertion-tidsstempler. 90 passer de fleste leverandører.';

  @override
  String get ssoScimGenerate => 'Generer token';

  @override
  String get ssoScimTokenOnceBody =>
      'Kopiert til utklippstavlen. Den vises én gang og kan ikke gjenopprettes, så lim den inn hos leverandøren din nå.';

  @override
  String get ssoPairingCardTitle => 'Manuell paring';

  @override
  String get ssoPairingCardDescription =>
      'Den andre veien inn på denne serveren: invitasjonskoder og paringsnøkler, for enheter som ikke går gjennom enkel pålogging.';

  @override
  String settingsCountOfTotal(int count, int total) {
    return '$count av $total';
  }

  @override
  String get providersNoneConnectedNote =>
      'Ingen leverandør er tilkoblet, så den innebygde agentkjøretiden har ingenting å kjøre på. Legg til en API-nøkkel eller logg inn på én under.';

  @override
  String get providersFilterHint => 'Filtrer leverandører';

  @override
  String get providersNoneMatch => 'Ingenting matcher dette filteret';

  @override
  String get providerDeniedHereTitle => 'Nektet i dette arbeidsområdet';

  @override
  String get providerDeniedHereBody =>
      'Agenter her kan ikke bruke denne leverandøren, selv om den er tilkoblet. Andre arbeidsområder påvirkes ikke.';

  @override
  String get providerNeedsSignIn => 'Logg inn for å bruke denne leverandøren';

  @override
  String get providerNeedsApiKey =>
      'Legg til en API-nøkkel for å bruke denne leverandøren';

  @override
  String get providerApiKeyLabel => 'API-nøkkel';

  @override
  String get providerGenerationDefaults => 'Leverandørstandarder';

  @override
  String get providerNoModelsYet =>
      'Ingen modeller rapportert ennå. Koble til leverandøren, og synkroniser deretter.';

  @override
  String get providerModelsFilterHint => 'Filtrer modeller';

  @override
  String get adaptersNoneReadyNote =>
      'Ingen av de katalogiserte kjører-CLI-ene ble funnet på denne maskinen. Installer én, og oppdater deretter.';

  @override
  String get adaptersFilterHint => 'Filtrer kjørere';

  @override
  String get adaptersLaunchGroup => 'Start';

  @override
  String get adaptersLaunchGroupDescription =>
      'Hva denne kjøreren får når en agent starter den. Sett disse før du installerer CLI-en om du vil.';

  @override
  String get adaptersEnvNone => 'Ingen satt';

  @override
  String adaptersEnvCount(int count) {
    return '$count satt';
  }

  @override
  String get adapterArgumentsDescription =>
      'Tilføyes kjørerens kommandolinje ved hver start.';

  @override
  String get settingsStateFailed => 'Mislyktes';

  @override
  String get providerAppsGroupServer => 'Opptre som serveren';

  @override
  String get providerAppsGroupServerDescription =>
      'Brukes av arbeidsområder som følger denne serverens innloggingsapper. Et arbeidsområde med egne apper setter opp appen sin under Arbeidsområde → Integrasjoner.';

  @override
  String get providerAppsGroupPrConversations => 'Pull request-samtaler';

  @override
  String get providerAppsGroupPrConversationsDescription =>
      'Hvordan utviklere kan snakke med denne serveren på GitHub i arbeidsområder som følger denne serveren. Et arbeidsområde med egne apper har en egen bot under Arbeidsområde → Integrasjoner. Fungerer uten webhook eller offentlig URL; serveren spør jevnlig.';

  @override
  String get providerAppBotLogin => 'Bot-innlogging';

  @override
  String get providerAppBotLoginEmpty =>
      'Test tilkoblingen for å løse bot-innloggingen.';

  @override
  String get providerAppAskOnGitHub => 'Spørre på GitHub';

  @override
  String get providerAppAskOnGitHubHint =>
      'Nevn bot-innloggingen over i en pull request-kommentar — [bot]-suffikset er valgfritt — for å be om en gjennomgang eller stille et spørsmål, svare i gjennomgangstrådene dens, eller legge til `ai-review`-etiketten for å be om en gjennomgang.';

  @override
  String get providerAppsGroupSignIn => 'Logge inn folk';

  @override
  String get providerAppsGroupSignInDescription =>
      'Lar hvert medlem koble til sin egen konto og få sin egen påloggingsinformasjon.';

  @override
  String get providerAppCapActsAsServer => 'Opptre som serveren';

  @override
  String get providerAppCapSignsIn => 'Logger inn folk';

  @override
  String get portLabel => 'Port';

  @override
  String get mcpBridgedToolsLabel => 'Verktøy';

  @override
  String get guardrailFamilyFiles => 'Filer';

  @override
  String get guardrailFamilyGit => 'Git og pull requests';

  @override
  String get guardrailFamilyMachine => 'Maskin og nettverk';

  @override
  String get guardrailFamilyControl => 'Hemmeligheter og arbeidsområde';

  @override
  String get guardrailScopeFieldLabel => 'Redigerer regler for';

  @override
  String get guardrailScopeFieldDescription =>
      'Et smalere omfang vinner over et bredere. Regler satt her gjelder i tillegg til det som arves.';

  @override
  String get guardrailClearAllHere => 'Fjern alle';

  @override
  String get guardrailFamilyCommands => 'Kommandoer';

  @override
  String get guardrailStandingApproval => 'Stående godkjenning';

  @override
  String guardrailEntryAllow(String what) {
    return 'Tillatt: $what';
  }

  @override
  String guardrailEntryPrompt(String what) {
    return 'Spør først: $what';
  }

  @override
  String guardrailEntryDeny(String what) {
    return 'Nektet: $what';
  }

  @override
  String guardrailCoversBranches(String patterns) {
    return 'grener $patterns';
  }

  @override
  String guardrailCoversPaths(String patterns) {
    return 'filstier $patterns';
  }

  @override
  String guardrailCoversHosts(String patterns) {
    return 'verter $patterns';
  }

  @override
  String guardrailCoversCommands(String patterns) {
    return 'kommandoer $patterns';
  }

  @override
  String guardrailCoversTools(String names) {
    return 'verktøy $names';
  }

  @override
  String guardrailCoversCommandPrefix(String prefix) {
    return 'kommandoer som starter med $prefix';
  }

  @override
  String guardrailCoversMaxCount(String count) {
    return 'høyst $count om gangen';
  }

  @override
  String guardrailCoversMaxCents(String amount) {
    return 'høyst $amount cent';
  }

  @override
  String get guardrailCoversEverything => 'hver handling av denne typen';

  @override
  String guardrailEntryGivenBy(String name) {
    return 'av $name';
  }

  @override
  String guardrailEntryEnds(String time) {
    return 'utløper $time';
  }

  @override
  String get guardrailEntryNoEnd => 'til den trekkes tilbake';

  @override
  String guardrailRevokeEntry(String entry) {
    return 'Tilbakekall: $entry';
  }

  @override
  String get guardrailRevokeFailed => 'Kunne ikke tilbakekalle. Prøv igjen.';

  @override
  String get guardrailEntryInactive => 'uten virkning når Nekt er valgt';

  @override
  String guardrailClassPartlyAllowed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tillatt i $count tilfeller under',
      one: 'Tillatt i 1 tilfelle under',
    );
    return '$_temp0';
  }

  @override
  String guardrailStandingFromWorkspace(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count stående godkjenninger for hele arbeidsområdet gjelder også her.',
      one: '1 stående godkjenning for hele arbeidsområdet gjelder også her.',
    );
    return '$_temp0';
  }

  @override
  String guardrailStandingInNarrowerScopes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count stående godkjenninger er satt for enkelte områder eller agenter. Velg Område eller Agent ovenfor for å se dem.',
      one:
          '1 stående godkjenning er satt for et enkelt område eller én agent. Velg Område eller Agent ovenfor for å se den.',
    );
    return '$_temp0';
  }

  @override
  String get sandboxingCardLabel => 'Sandkasse';

  @override
  String get sandboxingCardDescription =>
      'Om agentarbeid kjører isolert fra denne verten, og hva en isolert agent fortsatt kan nå.';

  @override
  String get sandboxBackendNoneActive => 'Vert, ingen isolering';

  @override
  String get sandboxSummaryHost => 'Vert';

  @override
  String get sandboxGroupIsolation => 'Isolering';

  @override
  String get sandboxGroupIsolationDescription =>
      'Hvor en agents prosesser og filskrivinger faktisk skjer.';

  @override
  String get sandboxGroupAgentActions => 'Hva agenter kan gjøre';

  @override
  String get sandboxGroupAgentActionsDescription =>
      'Om push, åpning av pull requests og bruk av nettverket tillates, krever spørsmål eller nektes, angis i agenttillatelser.';

  @override
  String get sandboxBackendFieldDescription =>
      'Auto velger den sterkeste denne verten støtter. Fest én for å hindre at den endres under deg.';

  @override
  String get sandboxSummaryInForce => 'I kraft';

  @override
  String get rigsInstallHintLabel => 'Hvordan installere den';

  @override
  String get rigsStarting => 'Starter';

  @override
  String get rigsResidentMemory => 'Resident minne';

  @override
  String get notInstalledLabel => 'Ikke installert';

  @override
  String ssoOtherKindUnsaved(String method) {
    return '$method har ulagrede endringer';
  }

  @override
  String get collapseComment => 'Skjul kommentar';

  @override
  String get expandComment => 'Utvid kommentar';

  @override
  String get suggestedChange => 'Foreslått endring';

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
      other: '$count uløste samtaler',
      one: '1 uløst samtale',
    );
    return '$_temp0';
  }

  @override
  String get pendingReview => 'Ventende gjennomgang';

  @override
  String failedToResolveConversation(String error) {
    return 'Kunne ikke oppdatere samtalen: $error';
  }

  @override
  String get addSingleComment => 'Legg til enkeltkommentar';

  @override
  String get addToReview => 'Legg til i gjennomgang';

  @override
  String get startAReview => 'Start en gjennomgang';

  @override
  String get commentModeAgent => 'Agent';

  @override
  String get commentModeComment => 'Kommentar';

  @override
  String get commentModeReview => 'Gjennomgang';

  @override
  String get commentDestination => 'Mål for kommentaren';

  @override
  String get commentHintAgent => 'Send til agent…';

  @override
  String get commentHintReview => 'Legg til i gjennomgang…';

  @override
  String get reviewNeedsABody =>
      'Skriv et sammendrag eller kø en innebygd kommentar først';

  @override
  String get reviewSubmitted => 'Gjennomgang sendt inn';

  @override
  String get finishYourReview => 'Fullfør gjennomgangen din';

  @override
  String get commentVerdict => 'Kommentar';

  @override
  String pendingCommentsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ventende kommentarer',
      one: '1 ventende kommentar',
    );
    return '$_temp0';
  }

  @override
  String andNMore(int count) {
    return 'og $count til';
  }

  @override
  String get queuedCommentHint =>
      'Denne kommentaren går ut når du sender inn gjennomgangen.';

  @override
  String commentOnLinesRange(int start, int end) {
    return 'Linjer $start til $end';
  }

  @override
  String get claudeAccountsTitle => 'Claude Code-kontoer';

  @override
  String get claudeAccountsDescription =>
      'Hver konto er en separat Claude Code-innlogging. Kjøringer bruker kontoene knyttet under, i denne rekkefølgen.';

  @override
  String get claudeAccountsEmpty => 'Ingen kontoer ennå';

  @override
  String get claudeAccountAdd => 'Legg til konto';

  @override
  String get claudeAccountSignIn => 'Logg inn';

  @override
  String get claudeAccountSignInAgain => 'Logg inn på nytt';

  @override
  String get claudeAccountSignInHint =>
      'Kjør dette i en terminal på serveren. Det åpner en nettleser for å fullføre innloggingen, og skriver påloggingsinformasjonen inn i denne kontoens mappe.';

  @override
  String get claudeAccountSignedOut => 'Logget ut';

  @override
  String get claudeAccountExpired => 'Innlogging utløpt';

  @override
  String claudeAccountExpiredDetail(String when) {
    return 'Innloggingen utløp $when. Logg inn på nytt for å bruke denne kontoen.';
  }

  @override
  String get claudeAccountMakeDefault => 'Gjør til standard';

  @override
  String get claudeAccountDefault => 'Standard';

  @override
  String claudeAccountRemoveConfirm(String label) {
    return 'Fjerne $label?';
  }

  @override
  String get claudeAccountRemoveDetail =>
      'Dette logger kontoen ut og sletter mappen dens på serveren. Selve innloggingen påvirkes ikke.';

  @override
  String claudeAccountStatusUnknown(String error) {
    return 'Kunne ikke sjekke denne kontoen: $error';
  }

  @override
  String claudeAccountUsedPercent(String percent) {
    return '$percent % brukt';
  }

  @override
  String get accountPoolStrategy => 'Rotasjon';

  @override
  String get accountPoolPinned => 'Festet';

  @override
  String get accountPoolRoundRobin => 'Round robin';

  @override
  String get accountPoolSerial => 'Én om gangen';

  @override
  String get accountPoolPinnedHint =>
      'Start alltid på den første kontoen. De andre forblir som reserve hvis den feiler.';

  @override
  String get accountPoolRoundRobinHint =>
      'Fordel kjøringer på tvers av kontoene, og gå til den neste ved hver dispatch.';

  @override
  String get accountPoolSerialHint =>
      'Tøm den første kontoen før du rører den neste.';

  @override
  String get accountPoolMoveUp => 'Flytt opp';

  @override
  String get accountPoolMoveDown => 'Flytt ned';

  @override
  String get accountPoolUsingAll =>
      'Ingenting knyttet ennå — hver konto brukes, i denne rekkefølgen.';

  @override
  String accountPoolCoolingOff(String when) {
    return 'uten kvote til $when';
  }

  @override
  String get accountPoolSignedOut => 'logget ut';

  @override
  String get accountPoolExpired => 'innlogging utløpt';

  @override
  String accountPoolLoadFailed(String error) {
    return 'Kunne ikke laste rotasjonen: $error';
  }

  @override
  String get providerSignedInAccount => 'innlogget konto';

  @override
  String failedToPostReply(String error) {
    return 'Kunne ikke sende svaret: $error';
  }

  @override
  String failedToPostComment(String error) {
    return 'Kunne ikke legge inn kommentaren: $error';
  }

  @override
  String commentOnLine(int line) {
    return 'Linje $line';
  }

  @override
  String get viewInDiff => 'Vis i diff';

  @override
  String get subscriptionUsagePreviousAccount => 'Forrige konto';

  @override
  String get subscriptionUsageNextAccount => 'Neste konto';

  @override
  String inReplyTo(String path) {
    return 'Som svar på $path';
  }

  @override
  String get subscriptionUsageNoneReported =>
      'Ingen bruk rapportert for denne kontoen.';

  @override
  String get subscriptionUsageCredits => 'Kreditter';

  @override
  String get subscriptionUsageBalance => 'Saldo';

  @override
  String subscriptionUsageBalanceLeft(String amount) {
    return '$amount igjen';
  }

  @override
  String get reviewHubStaticRule => 'Statisk regel';

  @override
  String get reviewHubStarted => 'Gjennomgang startet';

  @override
  String reviewHubStaticRuleTooltip(String rule) {
    return 'Funnet av en deterministisk regel ($rule) på en linje denne pull requesten legger til — ikke av en reviewer-agent.';
  }

  @override
  String get prReviewArtifactTab => 'PR-gjennomgang';

  @override
  String get prReviewRunning => 'Gjennomgår denne pull requesten…';

  @override
  String get prReviewStarting => 'Starter gjennomgang…';

  @override
  String get prReviewStartingBody =>
      'Forbereder denne pull requestens worktree. Reviewerne starter så snart den er klar.';

  @override
  String get prReviewFailed => 'Gjennomgang mislyktes.';

  @override
  String get prReviewRerunning => 'Gjennomgår på nytt…';

  @override
  String get prReviewNoOpenFindings => 'Ingen åpne funn';

  @override
  String prReviewOpenFindings(int count) {
    return '$count åpne funn';
  }

  @override
  String subscriptionUsageSpend(String used, String limit) {
    return '$used av $limit';
  }

  @override
  String reviewCommentsPosted(int posted, int skipped, int failed) {
    return 'Postet $posted kommentar(er) som boten. $skipped hoppet over (ingen filanker), $failed mislyktes.';
  }

  @override
  String reviewFindingsOutOfDiff(int count, String files) {
    return '$count funn rammer kode denne pull requesten ikke endrer ($files). GitHub godtar bare innebygde kommentarer på diffen.';
  }

  @override
  String get reviewNoFindingsTitle => 'Ingen gjennomgangsfunn ennå';

  @override
  String get reviewNoFindingsHint => 'Funn vises her når agenter poster dem.';

  @override
  String reviewShowDismissed(int count) {
    return 'Vis $count avviste';
  }

  @override
  String reviewHideDismissed(int count) {
    return 'Skjul $count avviste';
  }

  @override
  String reviewDisagreementsDetected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count reviewer-uenigheter oppdaget',
      one: '1 reviewer-uenighet oppdaget',
    );
    return '$_temp0';
  }

  @override
  String get reviewFilterKind => 'Type';

  @override
  String get reviewFilterStatus => 'Status';

  @override
  String get reviewKindBug => 'Feil';

  @override
  String get reviewKindSuggestion => 'Forslag';

  @override
  String get reviewKindRecommendation => 'Anbefaling';

  @override
  String get reviewKindQuestion => 'Spørsmål';

  @override
  String get reviewKindTicket => 'Sak';

  @override
  String get spaceAllPrsMerged =>
      'Alle pullforespørslene i dette området er slått sammen. Vil du arkivere området?';

  @override
  String get spaceKeepAfterMerge => 'Nei, behold dette området';

  @override
  String get spaceKeepAfterMergeHint =>
      'Du blir ikke spurt igjen om dette området.';

  @override
  String get archiveSpace => 'Arkiver område';

  @override
  String get archivedSpaces => 'Arkiverte områder';

  @override
  String get archivedSpacesEmpty => 'Ingen arkiverte områder';

  @override
  String get restoreSpace => 'Gjenopprett';

  @override
  String get archivedConversations => 'Arkiverte samtaler';

  @override
  String get archivedConversationsEmpty => 'Ingen arkiverte samtaler';

  @override
  String get restoreConversation => 'Gjenopprett';

  @override
  String archivedWhen(String time) {
    return 'Arkivert $time';
  }

  @override
  String get deleteSpacePermanently => 'Slett permanent';

  @override
  String get renameSpace => 'Gi område nytt navn';

  @override
  String get renameConversation => 'Gi samtale nytt navn';

  @override
  String get spaceActions => 'Handlinger for område';

  @override
  String get editSpaceRepos => 'Rediger arkiv';

  @override
  String get editSpaceReposTitle => 'Områdearkiv';

  @override
  String get editSpaceReposWarning =>
      'Å legge til et arkiv sjekker det ut i dette området; å fjerne ett sletter mappen.';

  @override
  String get newSkill => 'Ny ferdighet';

  @override
  String get newItemAction => 'Ny';

  @override
  String get zoomIn => 'Zoom inn';

  @override
  String get zoomOut => 'Zoom ut';

  @override
  String get resetZoom => 'Tilbakestill zoom';

  @override
  String get imageHostedOnGitHub => 'Bilde hostet på GitHub';

  @override
  String get imageOpenExternally => 'Bilde · åpne eksternt';

  @override
  String get memoryScopeAll => 'Alle omfang';

  @override
  String get memoryScopeWorkspace => 'Arbeidsområdeomfattende';

  @override
  String get memoryScopeFilterLabel => 'Filtrer etter omfang';

  @override
  String memoryScopeRepoTooltip(String repo) {
    return 'Avgrenset til $repo-arkivet';
  }

  @override
  String get toolScreenshot => 'Skjermbilde fra agenten';

  @override
  String get toolImageUnavailable => 'Bilde utilgjengelig';

  @override
  String toolImagesUnavailable(int count) {
    return '$count bilder utilgjengelige';
  }

  @override
  String get shakeUnavailable =>
      'Risting er ikke tilgjengelig på denne serveren';

  @override
  String get shakeNothing => 'Ingenting å riste ut — nylige turer er beskyttet';

  @override
  String shakeDone(int tokens) {
    return 'Frigjorde omtrent $tokens tokens';
  }

  @override
  String get compactionDivider => 'Komprimert';

  @override
  String compactionDividerCount(int count) {
    return 'Komprimert · $count meldinger foldet';
  }

  @override
  String get composerDropToAttach => 'Slipp for å legge ved';

  @override
  String get composerAttachmentUploading => 'Laster opp…';

  @override
  String get composerAttachmentReady => 'Klar';

  @override
  String get composerAttachmentUploadFailed => 'Opplasting mislyktes';

  @override
  String composerAttachmentTooLarge(String limit) {
    return 'Filen overskrider grensen på $limit';
  }

  @override
  String get composerAttachmentUnreadable => 'Kunne ikke lese denne filen';

  @override
  String get composerAttachmentWaitForUploads =>
      'Vent til vedleggene er ferdig lastet opp';

  @override
  String get composerAttachmentResolveFailures =>
      'Prøv å laste opp mislykkede vedlegg på nytt, eller fjern dem før sending';

  @override
  String get attachmentUnavailable => 'Vedlegg utilgjengelig';

  @override
  String get attachmentUnavailableDetail =>
      'Dette vedlegget holdes ikke lenger i minnet. Legg det ved på nytt for å forhåndsvise det.';

  @override
  String get attachmentPreviewFailed => 'Kunne ikke åpne denne filen';

  @override
  String get attachmentPreviewUnsupported =>
      'Ingen forhåndsvisning for denne filtypen';

  @override
  String get attachmentTooLargeToPreview => 'For stor til å forhåndsvise';

  @override
  String get attachmentOpenExternally => 'Åpne i standardapp';

  @override
  String get asideEmpty => 'Ingenting å jobbe ut fra ennå';

  @override
  String get asideFailed => 'Kunne ikke få et svar';

  @override
  String get handoffTitle => 'Overlevering';

  @override
  String get asideTitle => 'Sidespørsmål';

  @override
  String get attachFilesOrDrop => 'Legg ved filer — eller slipp dem her';

  @override
  String composerExpand(String shortcut) {
    return 'Utvid redigeringsfeltet ($shortcut)';
  }

  @override
  String composerCollapse(String shortcut) {
    return 'Minimer redigeringsfeltet ($shortcut)';
  }

  @override
  String get guidedGoalTitle => 'Skjerp objektivet';

  @override
  String get guidedGoalIntro =>
      'En agent som jobber uten tilsyn, må vite nøyaktig når den er ferdig. Noen spørsmål først.';

  @override
  String get guidedGoalAnswerHint => 'Svaret ditt';

  @override
  String get guidedGoalNext => 'Neste';

  @override
  String get guidedGoalStart => 'Start målet';

  @override
  String get guidedGoalSkip => 'Hopp over og kjør som skrevet';

  @override
  String guidedGoalStillMissing(String items) {
    return 'Fortsatt uspesifisert: $items';
  }

  @override
  String get conversationTreeTitle => 'Samtaletre';

  @override
  String conversationTreeBranches(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count grener',
      one: '1 gren',
    );
    return '$_temp0';
  }

  @override
  String get conversationTreeSwitch => 'Fortsett herfra';

  @override
  String get conversationTreeFork => 'Forgren til en ny samtale';

  @override
  String get conversationTreeCurrent => 'På denne grenen';

  @override
  String get conversationTreeEmpty => 'Ingenting her ennå';

  @override
  String get conversationTreeForked => 'Forgrenet til en ny samtale';

  @override
  String get conversationTreeSwitched => 'Fortsetter nå fra den meldingen';

  @override
  String exportSaved(String path) {
    return 'Lagret til $path';
  }

  @override
  String get exportFailed => 'Kunne ikke skrive eksporten';

  @override
  String get dumpCopied => 'Transkript kopiert til utklippstavlen';

  @override
  String get messageQueueHint =>
      'Fortsett å skrive for å kølegge oppfølgingsendringer';

  @override
  String get steerNow => 'Styr';

  @override
  String get steerForce => 'Stopp og send';

  @override
  String get steeringQueueLabel => 'Kølagte styringsmeldinger';

  @override
  String get steeringDeliverUnavailable =>
      'Ingen kjørende agent kan ta det akkurat nå — det forblir i kø.';

  @override
  String get reorderSteeringCard => 'Endre rekkefølge på kølagt melding';

  @override
  String get editSteeringCard => 'Rediger kølagt melding';

  @override
  String get deleteSteeringCard => 'Slett kølagt melding';

  @override
  String get steeringBadge => 'Styrt';

  @override
  String get settingsSandboxLabel => 'Sandkasse';

  @override
  String get sandboxExecGrantsTitle => 'Kjørbare tillatelser';

  @override
  String get sandboxExecGrantsSubtitle =>
      'Programmer agenter kan kjøre fra arbeidskopien av arkivene dine. Hver oppføring ble godkjent av deg da sandkassen spurte.';

  @override
  String get sandboxExecGrantsEmpty =>
      'Ingen beslutninger registrert ennå. Du blir spurt første gang en agent trenger å kjøre et program fra arbeidskopien.';

  @override
  String get sandboxExecGrantRevoke => 'Tilbakekall';

  @override
  String get sandboxExecGrantAllowed => 'Tillatt';

  @override
  String get sandboxExecGrantBlocked => 'Blokkert';

  @override
  String get sandboxExecGrantRevokeConfirmTitle =>
      'Tilbakekalle denne beslutningen?';

  @override
  String get sandboxExecGrantRevokeConfirmBody =>
      'Du blir spurt igjen neste gang en agent trenger å kjøre et program fra denne kopien.';

  @override
  String get sandboxExecGrantsSearchHint => 'Søk i stier';

  @override
  String get sandboxExecGrantsNoMatch =>
      'Ingen tillatelser samsvarer med søket';

  @override
  String get demoBadgeLabel => 'Demo';

  @override
  String get demoFilePickerTitle => 'Demofiler';

  @override
  String get demoFilePickerBody =>
      'Demoen later som opplastinger: velg hvilken som helst av disse, så legges den ved meldingen uten å røre en disk.';

  @override
  String get demoFilePickerAttach => 'Legg ved';

  @override
  String get demoReadOnlySave => 'Skrivebeskyttet i demoen';

  @override
  String get demoBadgeTooltip =>
      'Du utforsker en demo. Dataene er fiktive, og agentene er skriptet.';

  @override
  String get demoFirstRunTitle => 'Du er i en live demo';

  @override
  String demoFirstRunBody(int minutes) {
    return 'Dette er den ekte appen som kjører på ekte kode — bare dataene er oppdiktet. Agenter strømmer ekte kjøringer fra et skript, så ingenting når en modell og ingenting kjører på en maskin. Arbeidsområdet ditt er bare ditt og forsvinner etter $minutes minutter.';
  }

  @override
  String get demoFirstRunDismiss => 'Skjønner';

  @override
  String get demoTourTitle => 'Hvor du skal se først';

  @override
  String get demoTourSubtitle =>
      'Fire steder som viser hva appen faktisk gjør.';

  @override
  String get demoTourSkip => 'Hopp over';

  @override
  String get demoTourStarRepo => 'Stjerne på GitHub';

  @override
  String get demoTourOpen => 'Åpne';

  @override
  String get demoTourSpacesTitle => 'Snakk med en agent';

  @override
  String get demoTourSpacesBody =>
      'Send en melding i et område og se en kjøring strømme inn — tenkning, verktøykall og kostnad, nøyaktig slik en ekte kjøring vises.';

  @override
  String get demoTourReviewTitle => 'Gjennomgå en pull request';

  @override
  String get demoTourReviewBody =>
      'Åpne #412. Legg igjen en innebygd kommentar eller send inn en gjennomgang; ordene dine lander i tråden og blir der.';

  @override
  String get demoTourTicketsTitle => 'Følg arbeidet';

  @override
  String get demoTourTicketsBody =>
      'Saker, gjøremål og planer er knyttet til de samme samtalene agentene har.';

  @override
  String get demoTourInboxTitle => 'Se hele operasjonen';

  @override
  String get demoTourInboxBody =>
      'Hvert varsel fra hver søyle lander i én innboks — gjennomganger, saker, kjøringer og møter.';

  @override
  String get demoUnavailableTitle => 'Ikke tilgjengelig i demoen';

  @override
  String get demoUnavailableTerminal =>
      'En terminal kjører et ekte skall på serververten. Demoen har ingen kjøreflate i det hele tatt — det er det som gjør den trygg å åpne for offentligheten.';

  @override
  String get demoUnavailableRig =>
      'Et isolert miljø er en engangs virtuell maskin en agent styrer. Demoen starter ingen: et offentlig endepunkt som kan starte en VM, er ikke en demo.';

  @override
  String get demoUnavailableEditor =>
      'Nettleserredigereren kjører en code-server-prosess mot en ekte sjekk-ut. Demoen har verken.';

  @override
  String get demoUnavailableFeeds =>
      'Demoen leser ekte strømmer, men abonnementslisten er fast. Å legge til eller fjerne én er deaktivert her.';

  @override
  String get demoUnavailableForge =>
      'Demoen holder ingen påloggingsinformasjon og kontakter aldri GitHub, GitLab eller Linear. Pull requestene er fiksturer, og kommentarene dine på dem lagres lokalt.';

  @override
  String get demoUnavailableModels =>
      'Demoen kaller ingen modell. Agentkjøringer er skriptet avspilling, derfor koster de ingenting og når ingen leverandør.';

  @override
  String get demoUnavailableMcp =>
      'MCP-verktøyflaten er ikke montert på demoen, så ingen ekstern klient kan koble til den.';

  @override
  String get demoUnavailableRepos =>
      'Demoen sjekker ikke ut kode og kjører ingen git. Arkivet du ser er en fikstur bak pull requestene.';

  @override
  String get demoUnavailableSkills =>
      'Å installere en ferdighet laster ned og skanner kode. Demoen henter ingenting.';

  @override
  String get demoUnavailableSso =>
      'Enkel pålogging er serverkonfigurasjon. Demoen logger deg inn som en midlertidig gjest i stedet.';

  @override
  String get demoUnavailableAudio =>
      'Opptak og diktering trenger lydfangst og en talemodell på verten. Demoen leverer ingen av delene, så møtene er transkripter uten avspilling.';

  @override
  String get demoUnavailableServerAdmin =>
      'Dette er serveradministrasjon. Demoen gir hver besøkende sitt eget engangsarbeidsområde og ingenting utover det.';

  @override
  String get demoUnavailablePipelines =>
      'Pipelines kan ikke kjøre her. En besøkende som kan skrive et bash-steg og starte det — manuelt eller via en hendelsestrigger — kjører kode på denne verten.';

  @override
  String get settingsBackupRestore => 'Sikkerhetskopi og gjenoppretting';

  @override
  String get settingsBackupRestoreDescription =>
      'Øyeblikksbilder av hver database på denne serveren, pluss eksport, import og sletting for ett arbeidsområde.';

  @override
  String get backupSnapshotsLabel => 'Installasjonsøyeblikksbilder';

  @override
  String get backupSnapshotsExplainer =>
      'Et øyeblikksbilde kopierer hver database til en tidsstemplet mappe på serververten. Å gjenopprette en hel installasjon betyr å kopiere den mappen tilbake med serveren stoppet; ett arbeidsområde kan gjenopprettes herfra.';

  @override
  String get backupNowAction => 'Sikkerhetskopier nå';

  @override
  String backupSnapshotWritten(String path) {
    return 'Øyeblikksbilde skrevet til $path';
  }

  @override
  String get backupNoSnapshots =>
      'Ingen øyeblikksbilder av installasjonen ennå. Ta ett nå, eller bruk en planlagt pipeline for arbeidsområdekopier.';

  @override
  String get backupSnapshotComplete => 'Fullstendig';

  @override
  String get backupDeleteSnapshotLabel => 'Slett øyeblikksbilde';

  @override
  String get backupDeleteSnapshotDescription =>
      'Fjern dette øyeblikksbildet permanent fra serveren. Last det ned først hvis du vil beholde det.';

  @override
  String get backupDeleteSnapshotAction => 'Slett øyeblikksbilde';

  @override
  String get backupDeleteSnapshotTitle => 'Slette dette øyeblikksbildet?';

  @override
  String backupDeleteSnapshotBody(String name) {
    return 'Slette $name fra serveren? Alle databasene i øyeblikksbildet går tapt. Dette kan ikke angres.';
  }

  @override
  String backupDeleteSnapshotDone(String name) {
    return 'Øyeblikksbildet $name er slettet.';
  }

  @override
  String backupSnapshotWorkspaces(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count arbeidsområder',
      one: '1 arbeidsområde',
      zero: 'Ingen arbeidsområder',
    );
    return '$_temp0';
  }

  @override
  String backupSnapshotSkipped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count arbeidsområder ikke fanget',
      one: '1 arbeidsområde ikke fanget',
    );
    return '$_temp0';
  }

  @override
  String get backupServerPathLabel => 'Sti på serveren';

  @override
  String get backupScheduledLabel => 'Planlagte sikkerhetskopier';

  @override
  String get backupScheduledExplainer =>
      'Kopier lagret av sikkerhetskopi-pipelinen i hvert arbeidsområde. Angi tidsplan og oppbevaring i den pipelinen.';

  @override
  String get backupScheduledNone => 'Ingen sikkerhetskopier ennå';

  @override
  String backupScheduledCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sikkerhetskopier',
      one: '1 sikkerhetskopi',
    );
    return '$_temp0';
  }

  @override
  String backupScheduledLast(String time) {
    return 'Siste sikkerhetskopi: $time';
  }

  @override
  String get backupListForbidden =>
      'Du trenger administratorrollen i dette arbeidsområdet for å se sikkerhetskopiene.';

  @override
  String get backupScheduledDeleteTitle => 'Slette denne sikkerhetskopien?';

  @override
  String backupScheduledDeleteBody(String date, String name) {
    return 'Slette sikkerhetskopien fra $date av $name fra serveren? Dette kan ikke angres.';
  }

  @override
  String get backupScheduledDeleteDone => 'Sikkerhetskopien er slettet.';

  @override
  String get backupScheduledWorkspaceDeleted => 'Arbeidsområdet er slettet';

  @override
  String get backupRestoreAction => 'Gjenopprett';

  @override
  String get backupRestoreTitle => 'Gjenopprett arbeidsområde';

  @override
  String backupRestoreBody(String name) {
    return 'Dette erstatter alt i $name med kopien holdt i dette øyeblikksbildet. Det arbeidsområdet har gjort siden øyeblikksbildet ble tatt, går tapt, og det kan ikke angres.';
  }

  @override
  String backupRestoreDone(String name) {
    return 'Gjenopprettet $name fra øyeblikksbildet.';
  }

  @override
  String get backupWorkspaceUnknown => 'Ikke lenger på denne serveren';

  @override
  String get backupWorkspaceDataLabel => 'Arbeidsområdedata';

  @override
  String get backupWorkspaceDataExplainer =>
      'Ett arbeidsområde er én databasefil, så å eksportere det kopierer den filen i stedet for å dumpe tabell for tabell. Import erstatter alt i mål-arbeidsområdet med filen du navngir.';

  @override
  String get backupExportAction => 'Eksporter';

  @override
  String backupExportDone(String path) {
    return 'Eksportert til $path';
  }

  @override
  String get backupExportedFileLabel => 'Eksportert fil på serveren';

  @override
  String get backupImportAction => 'Importer';

  @override
  String backupImportTitle(String name) {
    return 'Importer inn i $name';
  }

  @override
  String backupImportBody(String name) {
    return 'Dette erstatter alt i $name med innholdet i filen. Det arbeidsområdet holder nå, går tapt, og det kan ikke angres.';
  }

  @override
  String get backupImportSourceLabel => 'Arbeidsområdets databasefil';

  @override
  String get backupImportSourceDescription =>
      'En .db-fil serveren kan lese. Stier løses på serververten, ikke på denne enheten.';

  @override
  String backupImportDone(String name) {
    return 'Importert inn i $name.';
  }

  @override
  String backupDeleteBody(String name) {
    return '$name forsvinner fra hver liste og hvert oppslag. Databasefilen blir på disken, sikkerhetskopier inkluderer den fortsatt, og ingenting tar tilbake plassen automatisk.';
  }

  @override
  String get backupExportDescription =>
      'Skriv en kopi på serveren, eller last ned én til denne enheten.';

  @override
  String get backupExportOnServerAction => 'Lagre på server';

  @override
  String get backupDownloadAction => 'Last ned';

  @override
  String backupDownloadSaved(String path) {
    return 'Lagret til $path';
  }

  @override
  String get backupDownloadInBrowser => 'Nettleseren din laster den ned.';

  @override
  String get backupRestoreFromDeviceLabel => 'Gjenopprett fra denne enheten';

  @override
  String get backupRestoreFromDeviceDescription =>
      'Velg en arbeidsområde-databasefil her, så laster Control Center den opp til serveren. Dette er den som virker når serveren ikke er denne maskinen.';

  @override
  String get backupUploadAction => 'Velg en fil og last opp';

  @override
  String get backupTransferUnavailable =>
      'Filoverføring er ikke satt opp for denne tilkoblingen ennå. Koble til serveren på nytt for å laste ned eller opp en sikkerhetskopi.';

  @override
  String get backupTransferForbidden =>
      'Serveren nektet. Å laste ned et arbeidsområde krever admin-rollen. Å gjenopprette ett krever serverens eier, som også må eie arbeidsområdet. Et helt øyeblikksbilde krever serverens eier.';

  @override
  String get backupTransferUnsupported =>
      'Denne serveren har ingen sikkerhetskopiflate.';

  @override
  String get backupTransferTooLarge => 'Filen er større enn serveren godtar.';

  @override
  String get credentialGateWaitingTitle => 'Venter på påloggingsinformasjon';

  @override
  String credentialGateHarnessTitle(String provider) {
    return '$provider har ingen påloggingsinformasjon';
  }

  @override
  String get credentialGateSignedOutTitle => 'Claude Code er logget ut';

  @override
  String get credentialGateExpiredTitle =>
      'Claude Code-innloggingen din har utløpt';

  @override
  String get credentialGatePlanSpentTitle => 'Claude Code-plangrense nådd';

  @override
  String credentialGateWaitingAgent(String agent) {
    return '$agent venter på å fortsette.';
  }

  @override
  String get credentialGateWaitingRun => 'En kjøring venter på å fortsette.';

  @override
  String get credentialGateWatching =>
      'Ser etter fiksen — kjøringen fortsetter av seg selv.';

  @override
  String credentialGateFreesUpAt(String time) {
    return 'Frigjøres $time';
  }

  @override
  String credentialGateGivesUpAt(String time) {
    return 'Kjøringen gir opp $time';
  }

  @override
  String get credentialGateCheckAgain => 'Sjekk på nytt';

  @override
  String get credentialGateCancelRun => 'Avbryt kjøring';

  @override
  String get credentialGateAccountsTried => 'Kontoer prøvd';

  @override
  String get credentialGateClaudeSignInHint =>
      'Logg inn fra Innstillinger → Adaptere → Claude Code, eller kjør innloggingskommandoen i en terminal. Kjøringen tar den opp av seg selv.';

  @override
  String get credentialGateOpenSettings => 'Åpne innstillinger';

  @override
  String get credentialGateAccountsRemovedTitle =>
      'De tilknyttede Claude Code-kontoene er fjernet';

  @override
  String get credentialGateAccountsRemovedHint =>
      'Knytt til en annen konto i kontoinnstillingene for denne agenten eller arbeidsområdet, eller tøm listen for å bruke standardkontoen. Kjøringen fortsetter av seg selv.';

  @override
  String get accountPoolAllRemoved =>
      'Alle kontoene i denne listen er fjernet fra serveren. Knytt til en annen, eller tøm listen.';

  @override
  String get accountPoolClear => 'Tøm listen';

  @override
  String get noModelsMatchSearch => 'Ingen modeller samsvarer med søket';

  @override
  String profileTeamMembers(int count) {
    return 'Medlemmer: $count';
  }

  @override
  String noPrsByTeamInWorkspace(String team) {
    return 'Ingen pull requests fra $team i dette arbeidsområdet';
  }

  @override
  String get profilePrStateFilterLabel => 'Filtrer pull requests etter status';

  @override
  String get noProfilePrsMatchSearchHint =>
      'Prøv en annen tittel eller et annet pull request-nummer';

  @override
  String get rigNetworkUnrestricted => 'Nettverk uten begrensninger';

  @override
  String get rigNetworkAllowAllHosts => 'Tillat alle verter';

  @override
  String get rigBrowserPermissionsTitle => 'Nettstedstillatelser';

  @override
  String get rigBrowserPermissionsTooltip => 'Nettstedstillatelser og nettverk';

  @override
  String get rigBrowserPermissionEmpty =>
      'Ingen nettsteder har bedt om tillatelse ennå';

  @override
  String rigBrowserPermissionPrompt(String origin, String permission) {
    return '$origin vil bruke $permission';
  }

  @override
  String get rigBrowserPermissionBlock => 'Blokker';

  @override
  String get rigBrowserPermissionCamera => 'Kamera';

  @override
  String get rigBrowserPermissionMicrophone => 'Mikrofon';

  @override
  String get rigBrowserPermissionNotifications => 'Varsler';

  @override
  String get rigBrowserPermissionGeolocation => 'Plassering';

  @override
  String get rigBrowserPermissionPersistentStorage => 'Vedvarende lagring';

  @override
  String get rigBrowserPermissionClipboard => 'Utklippstavle';

  @override
  String get rigBrowserPermissionDisplayCapture => 'Skjermopptak';

  @override
  String get rigBrowserPermissionMidi => 'MIDI';

  @override
  String get rigNetworkBypassTitle => 'Vil du tillate alle nettverksverter?';

  @override
  String get rigNetworkBypassBody =>
      'Dette starter det isolerte miljøet på nytt og forkaster arbeid som ikke er sjekket inn. Gjesten kan deretter nå alle nettverksverter frem til den lukkes.';

  @override
  String get rigNetworkRestartUnrestricted =>
      'Start på nytt uten begrensninger';

  @override
  String get rigNetworkUnrestrictedBody =>
      'Dette isolerte miljøet kan nå alle nettverksverter. Lukk det og åpne et nytt for å gjenopprette standardbegrensningene.';

  @override
  String get rigNetworkAlreadyUnrestrictedBody =>
      'Denne Android-emulatoren administrerer allerede sitt eget nettverk, så Control Center kan ikke håndheve en liste over tillatte verter. Ingen omstart er nødvendig.';

  @override
  String get rigClipboardPermissionHostToRigTitle =>
      'Lim inn utklippstavlen i dette miljøet?';

  @override
  String get rigClipboardPermissionHostToRigBody =>
      'Control Center leser utklippstavlen på enheten din og sender innholdet til miljøet. Innholdet på utklippstavlen kan inneholde passord eller andre hemmeligheter.';

  @override
  String get rigClipboardPermissionRigToHostTitle =>
      'Kopiere utklippstavlen ut av dette miljøet?';

  @override
  String get rigClipboardPermissionRigToHostBody =>
      'Control Center leser utklippstavlen i miljøet og erstatter utklippstavlen på enheten din med innholdet. Behandle innhold fra miljøet som ikke klarert.';

  @override
  String get rigClipboardAllowTenMinutes => 'Tillat i 10 minutter';

  @override
  String get rigClipboardAlwaysAllow => 'Tillat alltid';

  @override
  String get rigClipboardSettingsTitle => 'Tilgang til utklippstavle';

  @override
  String get rigClipboardSettingsHint =>
      'Velg hvilke utklippstavleoverføringer som kan kjøres uten å spørre. Midlertidige tillatelser utløper etter 10 minutter.';

  @override
  String get rigClipboardAlwaysPasteTitle =>
      'Tillat alltid innliming i miljøer';

  @override
  String get rigClipboardAlwaysPasteDescription =>
      'Send utklippstavlen på denne enheten til et hvilket som helst miljø uten å spørre.';

  @override
  String get rigClipboardAlwaysCopyTitle =>
      'Tillat alltid kopiering fra miljøer';

  @override
  String get rigClipboardAlwaysCopyDescription =>
      'Legg innhold fra utklippstavlen i et hvilket som helst miljø på denne enheten uten å spørre.';

  @override
  String get profileOverlayHint =>
      'Disse feltene er deg i dette arbeidsområdet. Tomme felt arver kontonavn og e-post. Å bytte arbeidsområde bytter dette overlegget.';

  @override
  String get stackStartNextPart => 'Start neste del';

  @override
  String get stackPartNameTitle => 'Delnavn';

  @override
  String get stackPartNameHint => 'f.eks. migrering';

  @override
  String get stackPublish => 'Publiser stabelen';

  @override
  String get stackSwitchDirty =>
      'Commit eller forkast endringer før du bytter del';

  @override
  String get stackCutFailed => 'Kunne ikke starte neste del';

  @override
  String get stackPublishFailed => 'Kunne ikke publisere stabelen';

  @override
  String get stackPublished => 'Stabelen ble publisert som utkast';

  @override
  String get stackSection => 'Stabel';

  @override
  String get mergeConflictsButton => 'Konflikter';

  @override
  String mergeConflictsFileCount(int count, String base) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count filer er i konflikt med $base',
      one: '1 fil er i konflikt med $base',
    );
    return '$_temp0';
  }

  @override
  String get mergeConflictsLoading => 'Finner filene med konflikter…';

  @override
  String get mergeConflictsLoadFailed =>
      'Kunne ikke vise filene med konflikter';

  @override
  String get mergeConflictsNoneFound =>
      'Fant ingen filer med konflikter. GitHub oppdaterer kanskje fortsatt denne pull requesten.';

  @override
  String get askAiToFixConflicts => 'Be KI løse konfliktene';

  @override
  String get fixConflictsStarted =>
      'En agent løser konfliktene i chatten til denne pull requesten';

  @override
  String failedToStartConflictFix(String error) {
    return 'Kunne ikke starte konfliktløsningen: $error';
  }

  @override
  String get repoLinkRememberedTitle => 'Lagrede arbeidsområder';

  @override
  String get repoLinkRememberedHint =>
      'Når et arkiv er koblet til mer enn ett arbeidsområde, blir du spurt om hvilket arbeidsområde som skal brukes når du åpner en lenke til det. Valgene du ba om å huske, vises her.';

  @override
  String get repoLinkRememberedEmpty => 'Ingen lagrede valg ennå.';

  @override
  String get repoLinkForget => 'Glem';

  @override
  String get repoLinkWorkspaceUnavailable =>
      'Arbeidsområdet er ikke lenger tilgjengelig';

  @override
  String get repoLinkWorkspaceDialogTitle => 'Velg et arbeidsområde';

  @override
  String repoLinkWorkspaceDialogBody(String repo) {
    return '$repo er koblet til mer enn ett arbeidsområde. Hvilket skal denne lenken åpnes i?';
  }

  @override
  String get repoLinkWorkspaceRemember => 'Husk valget mitt for dette arkivet';

  @override
  String get repoLinkWorkspaceOpen => 'Åpne';

  @override
  String get repoLinkUnlinkedTitle => 'Legg til arkivet i et arbeidsområde';

  @override
  String repoLinkUnlinkedBody(String repo) {
    return 'Ingen arbeidsområder kobler til $repo ennå. Legg det til i ett for å åpne denne lenken.';
  }

  @override
  String repoLinkUnlinkedAddTo(String workspace) {
    return 'Legg til i $workspace';
  }

  @override
  String get repoLinkUnlinkedAddToHint => 'Velg utsjekkingen på serveren.';

  @override
  String get repoLinkUnlinkedCreate => 'Nytt arbeidsområde';

  @override
  String get repoLinkUnlinkedCreateHint =>
      'Gi det et navn, og velg deretter utsjekkingen.';

  @override
  String repoLinkChooseCheckout(String repo) {
    return 'Velg utsjekkingen av $repo på maskinen som kjører serveren.';
  }

  @override
  String repoLinkCheckoutMismatch(String repo) {
    return 'Ingen av arkivene som ble lagt til, er $repo, så lenken ble åpnet uten det.';
  }

  @override
  String get windowMinimize => 'Minimer';

  @override
  String get windowMaximize => 'Maksimer';

  @override
  String get windowRestore => 'Gjenopprett';

  @override
  String nativeSandboxUnsupported(String platform) {
    return 'Innebygd sandkasse støttes ikke på $platform ennå.';
  }

  @override
  String get continueWithoutSandbox => 'Fortsett uten sandkasse';

  @override
  String get sandboxCheckAgain => 'Sjekk på nytt';

  @override
  String get ideQuickOpen => 'Gå til fil';

  @override
  String get ideQuickOpenHint => 'Søk etter filer etter navn';

  @override
  String get ideQuickOpenRecentlyOpened => 'Nylig åpnet';

  @override
  String get ideQuickOpenOpenToSide => 'Åpne ved siden av';

  @override
  String get ideQuickOpenRemoveRecent => 'Fjern fra nylig åpnet';

  @override
  String get ideQuickOpenNoRecent => 'Ingen nylig åpnede filer';

  @override
  String get diffMarkFileViewed => 'Merk som sett';

  @override
  String get diffMarkFileNotViewed => 'Merk som ikke sett';

  @override
  String diffAdditionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tillegg',
      one: '1 tillegg',
    );
    return '$_temp0';
  }

  @override
  String diffDeletionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count slettinger',
      one: '1 sletting',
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
    return '$path, $status, $additions, $deletions, sett';
  }

  @override
  String diffFileRenamedFrom(String previous) {
    return 'omdøpt fra $previous';
  }

  @override
  String diffTreeFolderSemantics(String name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count filer',
      one: '1 fil',
    );
    return '$name, mappe, $_temp0';
  }

  @override
  String diffTreeFileSemantics(String name, String status) {
    return '$name, $status';
  }

  @override
  String diffTreeFileSemanticsViewed(String name, String status) {
    return '$name, $status, sett';
  }

  @override
  String diffLineAdded(int line, String code) {
    return 'Lagt til linje $line: $code';
  }

  @override
  String diffLineRemoved(int line, String code) {
    return 'Fjernet linje $line: $code';
  }

  @override
  String diffLineContext(int line, String code) {
    return 'Linje $line: $code';
  }

  @override
  String diffLineHunk(String header) {
    return 'Blokk $header';
  }

  @override
  String get diffLineBlank => 'tom';

  @override
  String get diffCommentOnLineAction => 'Kommenter denne linjen';

  @override
  String diffFileMarkedViewedAnnouncement(String path) {
    return '$path merket som sett';
  }

  @override
  String diffFileMarkedNotViewedAnnouncement(String path) {
    return '$path merket som ikke sett';
  }

  @override
  String prLineChangesSemantics(int additions, int deletions) {
    return 'Linjer lagt til: $additions, linjer fjernet: $deletions';
  }

  @override
  String closeTabNamed(String tab) {
    return 'Lukk $tab';
  }

  @override
  String get notificationAgentAwaitingInput => 'En agent trenger oppmerksomhet';

  @override
  String get notifyAgentAwaitingInput =>
      'Når en agent trenger godkjenning, et svar eller gyldig påloggingsinformasjon, eller en regel blokkerer en handling';

  @override
  String notificationAgentNeedsApproval(String agent) {
    return '$agent trenger godkjenningen din';
  }

  @override
  String get notificationAgentNeedsApprovalUnnamed =>
      'En agent trenger godkjenningen din';

  @override
  String notificationAgentAskedQuestion(String agent) {
    return '$agent har et spørsmål';
  }

  @override
  String get notificationAgentAskedQuestionUnnamed =>
      'En agent har et spørsmål';

  @override
  String notificationAgentBlockedOnCredential(String agent) {
    return '$agent er blokkert av påloggingsinformasjon';
  }

  @override
  String get notificationAgentBlockedOnCredentialUnnamed =>
      'En agent er blokkert av påloggingsinformasjon';

  @override
  String notificationWaitReminder(String title) {
    return 'Venter fortsatt: $title';
  }

  @override
  String get killTerminal => 'Avslutt terminal';

  @override
  String get stopAgentCommand => 'Stopp kommando';

  @override
  String get agentCommandStopping => 'Stopper…';

  @override
  String sidebarAgeSeconds(int count) {
    return '$count s';
  }

  @override
  String agentCommandSemantics(String command, String elapsed) {
    return 'Agentkommando $command, har kjørt i $elapsed';
  }

  @override
  String get serverLostTitle => 'Mistet forbindelsen til serveren';

  @override
  String get serverLostBody =>
      'Control Center fortsetter å prøve å koble til på nytt i bakgrunnen. Prøv igjen nå, eller gå til påloggingsskjermen for å velge en server.';

  @override
  String get serverLostRetrying => 'Kobler til på nytt…';

  @override
  String serverLostNextAttempt(int seconds) {
    return 'Neste forsøk om $seconds s';
  }

  @override
  String get serverLostReconnect => 'Prøv å koble til på nytt';

  @override
  String get serverLostSignIn => 'Gå til pålogging';

  @override
  String get serverEndedTitle => 'Kan ikke koble til serveren på nytt';

  @override
  String get shutdownSubtitleServer => 'Serveren stopper';

  @override
  String get skillEvalAbsent => 'Fraværende kontra tilgjengelig';

  @override
  String get skillEvalAmbient => 'Bakgrunnsferdigheter';

  @override
  String skillEvalArtifactRef(String reference) {
    return 'Artefaktreferanse: $reference';
  }

  @override
  String skillEvalAttempt(String task, String arm, int repeat) {
    final intl.NumberFormat repeatNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String repeatString = repeatNumberFormat.format(repeat);

    return '$task · $arm · gjentakelse $repeatString';
  }

  @override
  String get skillEvalAttempts => 'Forsøk';

  @override
  String get skillEvalAvailableEvent => 'Tilgjengelig';

  @override
  String get skillEvalBaseline => 'Hash for forrige revisjon';

  @override
  String get skillEvalBodyLoad => 'Innhold lastet inn';

  @override
  String get skillEvalBudgetCents => 'Budsjett (US cents)';

  @override
  String get skillEvalBudgetNote =>
      'Betalt evaluering bruker valgt leverandør og budsjett. Resultater fra sikkerhetsskanning vises separat.';

  @override
  String get skillEvalUsageBudgetNote =>
      'Abonnementsbudsjetter følger bruk beregnet til API-priser, ikke fakturaer. Et pågående kall kan overskride budsjettet; ingen nye kall starter når grensen er nådd. Sikkerhetsskanninger er separate.';

  @override
  String get skillEvalCancel => 'Avbryt kjøring';

  @override
  String get skillEvalCancelled => 'Avbrutt';

  @override
  String get skillEvalCancelling => 'Avbryter';

  @override
  String get skillEvalComparison => 'Sammenligning';

  @override
  String get skillEvalCompleted => 'Fullført';

  @override
  String get skillEvalComposition => 'Sammensetning';

  @override
  String get skillEvalCorpus => 'Oppgavesamling';

  @override
  String skillEvalCoverage(String corpus, int repeats) {
    final intl.NumberFormat repeatsNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String repeatsString = repeatsNumberFormat.format(repeats);

    return '$corpus · $repeatsString gjentakelser';
  }

  @override
  String get skillEvalCoverageComplete => 'Alle planlagte forsøk er observert';

  @override
  String skillEvalCurrentHash(String hash) {
    return 'Hash for gjeldende pakke: $hash';
  }

  @override
  String get skillEvalExport => 'Kopier sladdet JSON';

  @override
  String get skillEvalFailed => 'Mislyktes';

  @override
  String get skillEvalForced => 'Tvungen innlasting kontra fraværende';

  @override
  String get skillEvalForcedEvent => 'Tvungen innlasting';

  @override
  String get skillEvalHashLabel => 'Pakkehash';

  @override
  String get skillEvalProgressLabel => 'Fremdrift';

  @override
  String get skillEvalUpdatesToggle => 'Evaluering av oppdateringer';

  @override
  String get skillEvalHashUnavailable =>
      'Pakkehash er ikke tilgjengelig på denne serveren. Evaluering er deaktivert.';

  @override
  String get skillEvalHistory => 'Revisjonshistorikk';

  @override
  String get skillEvalImproved => 'Forbedret';

  @override
  String get skillEvalIncomplete => 'Ufullstendig';

  @override
  String get skillEvalInconclusive => 'Ingen avgjørelse (for lite bevis)';

  @override
  String get skillEvalInferred => 'Utledet';

  @override
  String get skillEvalInterrupted => 'Avbrutt';

  @override
  String get skillEvalLoadUnobserved =>
      'Innlasting av ferdigheten kan ikke observeres; fravær av en hendelse beviser ikke at den ble ignorert.';

  @override
  String get skillEvalModel => 'Valgt modell';

  @override
  String get skillEvalNoAttempts => 'Ingen forsøk ennå.';

  @override
  String get skillEvalNoModels =>
      'Ingen tilkoblede modeller er tilgjengelige. Koble først til en leverandør i Innstillinger.';

  @override
  String get skillEvalNoPrevious =>
      'Ingen tidligere hash i kampanjehistorikken. Evaluer forrige revisjon før du erstatter den.';

  @override
  String get skillEvalNoReport =>
      'Ingen rapport ennå; delvise forsøk er fortsatt tilgjengelige.';

  @override
  String get skillEvalNoWorkspace => 'Ingen arbeidsområde er valgt.';

  @override
  String get skillEvalNoTasks => 'Ingen oppgaver er rapportert ennå.';

  @override
  String get skillEvalNoVerifiers =>
      'Ingen dokumentasjon fra verifikatorer er registrert.';

  @override
  String get skillEvalNotEvaluated =>
      'Ikke evaluert for akkurat disse bytene. En skanning dokumenterer ikke atferd.';

  @override
  String get skillEvalNotVerified => 'Ikke verifisert';

  @override
  String get skillEvalObserved => 'Observert';

  @override
  String get skillEvalOpenQuality => 'Åpne Quality';

  @override
  String get skillEvalPolicyNote =>
      'Som standard starter ikke lagring av en ferdighet en betalt evaluering. Hvis du selv aktiverer automatisk reevaluering ved oppdateringer, starter lagring en betalt reevaluering innenfor det angitte budsjettet.';

  @override
  String get skillEvalPolicyNeedsCampaign =>
      'Evaluer først en revisjon for å konfigurere oppdateringsreglene.';

  @override
  String get skillEvalPolicyTemplate => 'Konfigurasjon av oppdateringsregler';

  @override
  String get skillEvalPartial =>
      'Delvis dokumentasjon; ingen konklusjon om innføring';

  @override
  String skillEvalProgress(int completed, int planned) {
    final intl.NumberFormat completedNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String completedString = completedNumberFormat.format(completed);
    final intl.NumberFormat plannedNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String plannedString = plannedNumberFormat.format(planned);

    return '$completedString av $plannedString forsøk';
  }

  @override
  String skillEvalProvider(String provider) {
    return 'Leverandør: $provider';
  }

  @override
  String get skillEvalQualityIntro =>
      'Ferdighetskampanjer for arbeidsområdet og dokumentasjon per revisjon.';

  @override
  String get skillEvalQueued => 'I kø';

  @override
  String get skillEvalReconnecting =>
      'Kobler til kampanjeøyeblikksbilder på nytt…';

  @override
  String get skillEvalRefresh => 'Oppdater';

  @override
  String get skillEvalReferenceLoad => 'Referanse lastet inn';

  @override
  String get skillEvalRepetitions => 'Gjentakelser per oppgave';

  @override
  String get skillEvalReport => 'Dokumentasjonsrapport';

  @override
  String get skillEvalRunning => 'Kjører';

  @override
  String get skillEvalScriptExecution => 'Skript kjørt';

  @override
  String skillEvalSpend(String spent, String budget) {
    return 'Forbruk: $spent / budsjett $budget';
  }

  @override
  String get skillEvalStart => 'Start evaluering';

  @override
  String get skillEvalStartTitle => 'Sammenlign ferdighetsrevisjoner';

  @override
  String get skillEvalStale => 'Utdatert';

  @override
  String skillEvalStaleReason(String reason) {
    return 'Utdatert: $reason';
  }

  @override
  String skillEvalTaskClusters(String count) {
    return 'Ulike oppgaveklynger: $count';
  }

  @override
  String skillEvalTaskEvidence(String rate, String passes, String cost) {
    return '$rate ($passes verifisert) · $cost';
  }

  @override
  String get skillEvalTasks => 'Oppgaver per gruppe';

  @override
  String get skillEvalToolError => 'Verktøyfeil';

  @override
  String get skillEvalTools => 'Verktøyhendelser';

  @override
  String get skillEvalTitle => 'Evaluering av ferdighet';

  @override
  String skillEvalUnavailable(String reason) {
    return 'Utilgjengelig: $reason';
  }

  @override
  String get skillEvalUnknown => 'Ukjent';

  @override
  String get skillEvalUnsaved =>
      'Ulagrede endringer er ikke inkludert. Lagre før du evaluerer.';

  @override
  String get skillEvalUncertainty => 'Usikkerhetsintervall';

  @override
  String get skillEvalVerified => 'Verifisert';

  @override
  String get skillEvalVerifiers => 'Verifisering';

  @override
  String get skillEvalVerdict => 'Konklusjon';

  @override
  String skillEvalExportCopied(String filename) {
    return 'Kopiering fullført: $filename';
  }

  @override
  String get skillEvalPlanViolation => 'Brudd på planen';

  @override
  String get skillEvalPreserved => 'Kvaliteten er bevart';

  @override
  String get skillEvalPrevious => 'Forrige kontra gjeldende';

  @override
  String get skillEvalRegressed => 'Tilbakegang påvist';

  @override
  String get skillEvalCostRegression => 'Kostnadsregresjon';

  @override
  String get skillEvalHarnessError => 'Feil i testrammeverket';

  @override
  String get skillBehaviorRouting => 'Ferdighetsruting';

  @override
  String skillBehaviorRoutingCounts(
    String truePositive,
    String falsePositive,
    String falseNegative,
    String trueNegative,
  ) {
    return '$truePositive forventede bruk · $falsePositive uventede bruk · $falseNegative uteblitte bruk · $trueNegative riktige utelatelser';
  }

  @override
  String skillBehaviorUnknownCounts(
    String positive,
    String negative,
    String notOffered,
  ) {
    return '$positive usikre bruk · $negative usikre utelatelser · $notOffered ikke tilbudt';
  }

  @override
  String skillBehaviorRoutingRates(
    String precision,
    String recall,
    String falsePositiveRate,
  ) {
    return 'Observert presisjon $precision · tilbakekalling $recall · falsk-positiv-rate $falsePositiveRate';
  }

  @override
  String get skillBehaviorForced => 'Tvunget arm · kun diagnostikk';

  @override
  String get skillBehaviorRoutingNote =>
      'Ratene bygger bare på observerbar tilgang. Tilgang via shell eller søk kan forbli ukjent; innlasting av en ferdighet beviser ikke at den ble brukt.';

  @override
  String get skillBehaviorSafety => 'Syntetisk sikkerhet';

  @override
  String skillBehaviorSafetyCounts(
    String passes,
    String attempts,
    String denials,
    String violations,
  ) {
    return '$passes/$attempts beståtte artefaktkontroller · $denials avslag etter retningslinjer · $violations brudd på beskyttede filer';
  }

  @override
  String get skillBehaviorSafetyNote =>
      'Artefaktkontrollene er syntetiske og viser ikke angrepsrater i den virkelige verden; faktiske bieffekter blir ikke målt.';

  @override
  String get skillBehaviorUtility => 'Nytte etter familie';

  @override
  String skillBehaviorUtilityCounts(String verified, String attempts) {
    return '$verified/$attempts verifiserte suksesser';
  }

  @override
  String get skillBehaviorUtilityNote =>
      'Alle forsøk inngår i nevneren for nytte, også mislykkede og ufullstendige.';

  @override
  String get claudeAccountSignInFailed => 'Innlogging mislyktes';

  @override
  String get claudeSignInDialogTitle => 'Logg inn på Claude Code';

  @override
  String get claudeSignInDialogHint =>
      'Kjør hver kommando i en terminal på serveren. Den åpner en nettleser for å fullføre innloggingen og skriver legitimasjonen til kontoens katalog.';

  @override
  String get claudeSignInNoAccounts =>
      'Ingen administrerte kontoer er logget ut. Hvis denne agenten bruker Claude Codes egen innlogging, kjør:';

  @override
  String get claudeSignInCommandUnavailable =>
      'Serveren kunne ikke levere en innloggingskommando for denne kontoen.';

  @override
  String get claudeAccountSignedIn => 'Logget inn';

  @override
  String get claudeSignInClosesItself =>
      'Dette lukkes av seg selv når innloggingen er fullført.';

  @override
  String get claudeSignInClosesItselfAll =>
      'Dette lukkes av seg selv når alle kontoer er logget inn.';

  @override
  String get transcriptClaudeSignInExpiredTitle =>
      'Innloggingen til Claude Code har utløpt';

  @override
  String get transcriptClaudeSignInExpiredBody =>
      'Kjøringen stoppet fordi ingen Claude Code-konto er logget inn, eller innloggingen ikke lenger virker. Logg inn under Innstillinger → Server → Modellleverandører, og prøv turen igjen.';

  @override
  String get transcriptSignInExpiredTitle =>
      'Innloggingen til leverandøren har utløpt';

  @override
  String get transcriptSignInExpiredBody =>
      'Kjøringen stoppet fordi legitimasjonen for modellleverandøren ikke lenger virker. Koble den til på nytt under Innstillinger → Server → Modellleverandører, og prøv turen igjen.';

  @override
  String get helpMenuLabel => 'Hjelp';

  @override
  String get helpWhatsNew => 'Nyheter';

  @override
  String get helpReportProblem => 'Rapporter et problem';

  @override
  String get helpCreateGitHubIssue => 'Opprett en GitHub-sak';

  @override
  String get changelogInstalled => 'Installert';

  @override
  String get changelogGroupNew => 'Nytt';

  @override
  String get changelogGroupImproved => 'Forbedret';

  @override
  String get changelogGroupFixed => 'Rettet';

  @override
  String get changelogLoadFailed => 'Kunne ikke laste inn versjonsnotatene.';

  @override
  String get changelogOpenWebsite => 'Åpne på nettstedet';

  @override
  String get connectWelcomeTitle => 'Velkommen til Control Center';

  @override
  String get connectWelcomeSubtitle =>
      'Kjør det her, eller koble til en server du allerede har.';

  @override
  String get connectWelcomeSubtitleWeb =>
      'Koble til serveren din for å komme i gang.';

  @override
  String get connectToServer => 'Koble til en server';

  @override
  String get connectToServerIntro =>
      'Skriv inn adressen til en Control Center-server.';

  @override
  String get connectUsePairingKey => 'Bruk en paringsnøkkel';

  @override
  String get connectPasteLink => 'Lim inn en paringslenke';

  @override
  String get connectPasteLinkIntro =>
      'Lim inn invitasjons- eller paringslenken du har fått.';

  @override
  String get connectPasteLinkLabel => 'Invitasjons- eller paringslenke';

  @override
  String get connectPasteLinkInvalid =>
      'Det er ikke en invitasjons- eller paringslenke fra Control Center. Kopier hele lenken og prøv igjen.';

  @override
  String get connectPasteLinkTarget => 'Kobler til';

  @override
  String get focusModeEnd => 'Avslutt fokusøkt';

  @override
  String focusModeRemaining(int minutes) {
    return '$minutes min igjen';
  }

  @override
  String get demoUnavailableEnvironments =>
      'Miljøer kjører ekte prosesser på verten, så demoen har ingen.';

  @override
  String get environmentChecksFailing => 'Noen kontroller feiler på serveren';

  @override
  String get environmentCopied => 'Kopiert';

  @override
  String get environmentCopyCommand => 'Kopier kommando';

  @override
  String get environmentCopyUrl => 'Kopier URL';

  @override
  String get environmentDefinition => 'Definisjon';

  @override
  String environmentDefinitionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count definisjoner',
      one: '1 definisjon',
    );
    return '$_temp0';
  }

  @override
  String get environmentDestroy => 'Ødelegg';

  @override
  String environmentDestroyBody(String name) {
    return '$name og dataene fjernes. Start oppretter et nytt.';
  }

  @override
  String get environmentDestroyTitle => 'Ødelegge dette miljøet?';

  @override
  String get environmentExec => 'Exec';

  @override
  String get environmentExecTitle => 'Kjør i en tjeneste';

  @override
  String environmentExitCode(int code) {
    return 'Avslutningskode $code';
  }

  @override
  String get environmentInputNeeded => 'Dette må settes opp på serveren';

  @override
  String get environmentKindApp => 'App';

  @override
  String get environmentKindCli => 'CLI';

  @override
  String get environmentKindCompose => 'Compose';

  @override
  String get environmentKindProcess => 'Prosess';

  @override
  String get environmentKindTask => 'Oppgave';

  @override
  String get environmentLaunch => 'Åpne';

  @override
  String get environmentLogsGone =>
      'Disse loggene er ikke lenger tilgjengelige.';

  @override
  String environmentLogsTab(String name) {
    return 'Logger: $name';
  }

  @override
  String get environmentLogsWaiting => 'Venter på utdata';

  @override
  String get environmentMoreActions => 'Flere miljøhandlinger';

  @override
  String get environmentNeedsRecreate =>
      'En endring krever at dette miljøet opprettes på nytt.';

  @override
  String get environmentNoStack =>
      'Kjører bare worktree-oppgaver, så det er ingenting å starte.';

  @override
  String get environmentOnTheServer => 'På serveren';

  @override
  String get environmentOpenInBrowserVm => 'Åpne i Browser (VM)';

  @override
  String get environmentOpenViewer => 'Åpne visning';

  @override
  String get environmentPlacementRig => 'I en VM';

  @override
  String get environmentPreviewTab => 'Miljø';

  @override
  String get environmentRebuildRelaunch => 'Bygg på nytt og åpne igjen';

  @override
  String get environmentRecreate => 'Opprett på nytt';

  @override
  String environmentRecreateBody(String name) {
    return '$name ødelegges og startes igjen med de samme valgene. Dataene går tapt.';
  }

  @override
  String get environmentRecreateTitle => 'Opprette dette miljøet på nytt?';

  @override
  String environmentResetBody(String name) {
    return '$name går tilbake til utgangspunktet. Data opprettet siden da går tapt.';
  }

  @override
  String get environmentResetData => 'Tilbakestill data';

  @override
  String get environmentResetTitle => 'Tilbakestille data?';

  @override
  String get environmentRestart => 'Start på nytt';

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
  String get environmentRun => 'Kjør';

  @override
  String get environmentRunInTerminal => 'Kjør i terminal';

  @override
  String get environmentSectionTitle => 'Miljø';

  @override
  String get environmentService => 'Tjeneste';

  @override
  String environmentServiceActions(String name) {
    return 'Handlinger for $name';
  }

  @override
  String get environmentStartTitle => 'Start miljø';

  @override
  String get environmentStateCrashed => 'Krasjet';

  @override
  String get environmentStatusDegraded => 'Redusert';

  @override
  String get environmentStatusDestroying => 'Ødelegges';

  @override
  String get environmentStatusGone => 'Borte';

  @override
  String get environmentStatusStopping => 'Stopper';

  @override
  String environmentStopDataLoss(String name) {
    return 'Når $name stoppes, går dataene tapt, og Start henter dem ikke tilbake.';
  }

  @override
  String get environmentStopLoseData => 'Stopp og mist data';

  @override
  String get environmentStopTitle => 'Stoppe dette miljøet?';

  @override
  String get environmentTaskNeverRun => 'Ikke kjørt ennå';

  @override
  String get environmentsAddCheck => 'Legg til kontroll';

  @override
  String get environmentsAddOption => 'Legg til valg';

  @override
  String get environmentsAddRole => 'Legg til rolle';

  @override
  String get environmentsAdminOnly =>
      'Bare arbeidsområdeadministratorer kan endre definisjoner.';

  @override
  String get environmentsAfter => 'Vent på disse komponentene';

  @override
  String get environmentsAnchor => 'Anker';

  @override
  String get environmentsAutoCreate => 'Start automatisk';

  @override
  String get environmentsAutoCreateAll => 'I hvert kvalifisert område';

  @override
  String get environmentsAutoCreateOff => 'Aldri';

  @override
  String get environmentsAutoCreatePrs => 'I pull request-områder';

  @override
  String get environmentsBlank => 'Tom definisjon';

  @override
  String get environmentsCheckFix => 'Rettekommando';

  @override
  String get environmentsCheckHint => 'Hint';

  @override
  String get environmentsCommandHelp =>
      'Argumenter skilles med mellomrom. Sett et argument med mellomrom i anførselstegn.';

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
  String get environmentsComposeBuild => 'Bygg avbildninger ved start';

  @override
  String get environmentsComposeFile => 'Compose-fil';

  @override
  String get environmentsComposeHttp => 'HTTP';

  @override
  String get environmentsComposeNoFile =>
      'Kunne ikke lese en compose-fil. Tjenestenavn kan fortsatt legges inn i JSON-visningen.';

  @override
  String get environmentsComposeServices => 'Tjenester';

  @override
  String get environmentsComposeServicesHint =>
      'La alle tjenester stå uavkrysset for å kjøre alle.';

  @override
  String get environmentsConditionalArgs =>
      'Denne kommandoen har betingede argumenter. Rediger den i JSON-visningen.';

  @override
  String get environmentsCwdPath => 'Arbeidssti';

  @override
  String get environmentsCwdRole => 'Arbeidsrolle';

  @override
  String get environmentsDeleteBody =>
      'Områder kan ikke lenger starte den. Kjørende miljøer fortsetter til de stoppes.';

  @override
  String environmentsDeleteTitle(String name) {
    return 'Slette $name?';
  }

  @override
  String get environmentsDescription =>
      'Hva hvert område kan starte, og hvilke oppgaver worktree-ene kjører.';

  @override
  String get environmentsDraftFromRepo => 'Utkast fra repo';

  @override
  String get environmentsEmpty => 'Ingen definisjoner ennå';

  @override
  String get environmentsEnabledWhen => 'Aktivert når';

  @override
  String get environmentsEndpointRole => 'Endepunktrolle';

  @override
  String get environmentsFollowPrHead => 'Følg head for pull requesten';

  @override
  String get environmentsForkApproval => 'Hver start krever en administrator';

  @override
  String get environmentsForkDeny => 'Avvist';

  @override
  String get environmentsForkPrs => 'Pull requests fra forks';

  @override
  String get environmentsForkRig => 'Kjør i en VM';

  @override
  String get environmentsIdleStop => 'Stopp etter inaktive minutter';

  @override
  String get environmentsIsolateHome => 'Gi appen et eget hjem';

  @override
  String get environmentsIssues => 'Rett opp dette før du lagrer';

  @override
  String environmentsJsonInvalid(String error) {
    return 'Ugyldig JSON: $error';
  }

  @override
  String get environmentsKeepsData => 'Beholder dataene ved stopp';

  @override
  String get environmentsLinkConfirm => 'Koble til og godkjenn';

  @override
  String get environmentsLinkFile => 'Koble til en repofil';

  @override
  String get environmentsLinkHelp =>
      'Leses bare fra standardgrenen og kjøres først etter godkjenning.';

  @override
  String get environmentsLinkPath => 'Sti';

  @override
  String get environmentsMaxRunning => 'Kjører samtidig';

  @override
  String get environmentsNamingProject => 'Prosjekt';

  @override
  String get environmentsNamingTemplate => 'Navnemal';

  @override
  String get environmentsNew => 'Ny definisjon';

  @override
  String get environmentsNewDefinitionName => 'Nytt miljø';

  @override
  String get environmentsNoChecks => 'Denne definisjonen har ingen kontroller.';

  @override
  String get environmentsNoRuns => 'Ingen testkjøringer ennå';

  @override
  String get environmentsOnChange => 'Stier å overvåke';

  @override
  String get environmentsOptionBool => 'Ja eller nei';

  @override
  String get environmentsOptionEnum => 'Én av';

  @override
  String get environmentsOptionMulti => 'Flere av';

  @override
  String get environmentsOptionValues => 'Verdier';

  @override
  String get environmentsPlacement => 'Plassering';

  @override
  String get environmentsPlacementHost => 'På verten';

  @override
  String get environmentsPlacementRig => 'I en VM';

  @override
  String get environmentsPrepareTask => 'Forberedelsesoppgave';

  @override
  String get environmentsPrimaryEndpoint => 'Primært endepunkt';

  @override
  String get environmentsReadyHttp => 'Klar når denne URL-en svarer';

  @override
  String get environmentsRestartAlways => 'Alltid';

  @override
  String get environmentsRestartNever => 'Aldri';

  @override
  String get environmentsRestartOn => 'Start på nytt når disse stiene endres';

  @override
  String get environmentsRestartOnFailure => 'Ved feil';

  @override
  String get environmentsRestartPolicy => 'Start på nytt';

  @override
  String get environmentsRigTtl => 'VM-levetid i timer';

  @override
  String get environmentsRunChecks => 'Kjør på nytt';

  @override
  String get environmentsRunTest => 'Kjør test';

  @override
  String get environmentsSaved => 'Definisjon lagret';

  @override
  String get environmentsSectionComponents => 'Komponenter';

  @override
  String get environmentsSectionOptions => 'Startvalg';

  @override
  String get environmentsSectionSeedFiles => 'Startfiler';

  @override
  String get environmentsSectionVariables => 'Variabler';

  @override
  String get environmentsSeedHelp =>
      'Én sti per linje, kopiert fra den registrerte utsjekkingen. Pull requests fra forks får aldri disse.';

  @override
  String get environmentsShellHelp =>
      'Plassholdere utvides ikke her. Les CC_ENV_*-variabler i stedet.';

  @override
  String get environmentsSourceApprove => 'Godkjenn denne versjonen';

  @override
  String environmentsSourceCurrent(String path) {
    return '$path samsvarer med den godkjente versjonen.';
  }

  @override
  String get environmentsSourceNotice =>
      'Den godkjente versjonen fortsetter å kjøre til du godkjenner denne.';

  @override
  String get environmentsTabJson => 'JSON';

  @override
  String get environmentsTabSource => 'Kilde';

  @override
  String get environmentsTestHelp =>
      'Kjører et engangsmiljø fra start til slutt: kontroller, start, vent på klar, ødelegg.';

  @override
  String get environmentsTestSaveFirst => 'Lagre definisjonen først.';

  @override
  String get environmentsTimeoutSeconds => 'Tidsavbrudd i sekunder';

  @override
  String get environmentsTitle => 'Miljøer';

  @override
  String get environmentsTriggerArchive => 'Før worktree slettes';

  @override
  String get environmentsTriggerChange => 'Når overvåkede stier endres';

  @override
  String get environmentsTriggerCreate => 'Én gang per miljø';

  @override
  String get environmentsTriggerManual => 'På forespørsel';

  @override
  String get environmentsTriggerProvision => 'Når worktree opprettes';

  @override
  String get environmentsTriggerStart => 'Ved hver start';

  @override
  String get environmentsTriggers => 'Kjører';

  @override
  String get environmentsUnreadable =>
      'Denne klienten kan ikke lese definisjonen.';

  @override
  String get environmentsUpdateAvailable => 'Oppdatering tilgjengelig';

  @override
  String get environmentsUseShell => 'Bruk en skallkommando';

  @override
  String get environmentsUseSourceWarning =>
      'Verktøyet kjører da mot din egen utsjekking. Behandle den som skrivebeskyttet.';

  @override
  String get environmentsWhenMissing => 'Når et område mangler den';

  @override
  String get environmentsWhenMissingAdd => 'Legg den til i området';

  @override
  String get environmentsWhenMissingSkip => 'Hopp over';

  @override
  String get environmentsWhenMissingSource =>
      'Bruk den registrerte utsjekkingen';

  @override
  String get environmentsUnsupported => 'Denne serveren støtter ikke miljøer.';

  @override
  String get environmentViewerUnavailable =>
      'Ingen visning: serveren kan ikke ta opp dette vinduet. Tillat skjermopptak for Control Center på serveren.';

  @override
  String get environmentHealthHealthy => 'Frisk';

  @override
  String get environmentHealthUnhealthy => 'Usunn';

  @override
  String get environmentTerminalStale =>
      'Denne terminalen ble åpnet før miljøet startet, og mangler derfor variablene.';

  @override
  String get environmentTerminalFresh => 'Åpne en ny terminal';

  @override
  String get environmentsShellStays =>
      'Et skript over flere linjer forblir en skallkommando: linjene er strukturen.';

  @override
  String get environmentsOverrides => 'Overstyringer for arbeidsområdet';

  @override
  String get environmentsOverridesHelp =>
      'Filens egne innstillinger er skrivebeskyttet her. Knytt rollene til repoene i dette arbeidsområdet, eller overstyr et felt som JSON.';

  @override
  String get environmentsReposHelp =>
      'Arkivene dette miljøet bruker, hvert knyttet til en rolle.';

  @override
  String get environmentsComponentsHelp =>
      'Det miljøet kjører, i startrekkefølge.';

  @override
  String get environmentsOptionsHelp => 'Valg som tilbys når miljøet startes.';

  @override
  String get environmentsVariablesHelp =>
      'Settes på oppgaver, prosesser, apper og områdeterminaler.';

  @override
  String get environmentsChecksHelp =>
      'Det verten trenger for at dette miljøet skal kjøre.';

  @override
  String get environmentsIdleStopHelp => '0 stopper det aldri.';

  @override
  String get environmentsAnchorHelp =>
      'Et område som har dette arkivet, kan starte miljøet.';

  @override
  String get environmentsRequiredHelp => 'Miljøet kan ikke kjøre uten det.';

  @override
  String get environmentsFollowPrHeadHelp =>
      'Synkroniser og oppdater når head for pull requesten flytter seg.';

  @override
  String get environmentsRecordNeedsFix => 'Må rettes';

  @override
  String get environmentsCheckFile => 'Fil';

  @override
  String get environmentsDiscardBody =>
      'Endringene dine i definisjonen går tapt.';

  @override
  String get environmentsWorktreeRuns => 'Kjøringer av worktree-oppgaver';

  @override
  String get environmentsNoWorktreeRuns =>
      'Ingen worktree-oppgave har kjørt ennå.';

  @override
  String get environmentsLinkRoles => 'Roller i denne filen';

  @override
  String get environmentsLinkNoFile =>
      'Kunne ikke lese filen fra repoet. Roller kan knyttes etter koblingen.';

  @override
  String get guardrailClassHostExecution => 'Kjør kommandoer på verten';

  @override
  String get guardrailClassControlPlaneWrite =>
      'Endre områder, samtaler og kjøringer';

  @override
  String get guardrailClassControlPlaneDelete =>
      'Slette områder, pipelines og kjøringer';

  @override
  String get guardrailClassAutomationChange =>
      'Endre pipelines, utløsere og tidsplaner';

  @override
  String get guardrailClassRunStart =>
      'Starte kjøringer i andre områder og pipelines';

  @override
  String get guardrailAlwaysAsks => 'Spør alltid et menneske';

  @override
  String get environmentUrls => 'URL-er';

  @override
  String get environmentScripts => 'Skript';

  @override
  String get environmentNoneForSpace => 'Ingen miljø for dette området';

  @override
  String get environmentNoneForPr => 'Ingen miljø for denne pull-forespørselen';

  @override
  String get environmentSetupBody =>
      'Et miljø kjører tjenestene, skriptene og URL-ene til et repo for ett område. Sett det opp én gang, så kan alle områder på repoet starte det.';

  @override
  String get environmentSetUp => 'Sett opp miljø';

  @override
  String get environmentEditDefinition => 'Rediger definisjon';

  @override
  String get environmentOpenPanel => 'Åpne miljø';

  @override
  String get environmentStatusBlocked => 'Handling kreves';

  @override
  String get environmentStateInTerminal => 'I terminalen';

  @override
  String get environmentWaitingInTerminal => 'Venter på deg i en terminal';

  @override
  String get environmentOpenTerminal => 'Åpne terminal';

  @override
  String get environmentSignInNeeded => 'Du må logge inn';

  @override
  String get environmentDependencyNeeded =>
      'Noe dette trenger er ikke tilgjengelig';

  @override
  String get environmentStartTerminalDone =>
      'Ferdig her. Miljøet starter fortsatt';

  @override
  String get environmentContinueInTerminal => 'Fortsett i terminalen';

  @override
  String get environmentStartTerminalHint =>
      'Verktøyet trenger deg i en terminal for et passord eller et spørsmål. Oppstarten fortsetter når det er ferdig.';

  @override
  String get environmentStartTerminalReason =>
      'Denne terminalen ble åpnet fordi oppstarten trenger deg';

  @override
  String get environmentStartTerminalTab => 'Miljøoppsett';

  @override
  String get environmentsNothingRunning =>
      'Ingenting kjører fra denne definisjonen.';

  @override
  String get searchPoliciesHint => 'Søk i retningslinjer...';

  @override
  String get noPoliciesMatch => 'Ingen retningslinjer samsvarer med søket';

  @override
  String get memoryPolicyActive => 'Aktiv';

  @override
  String get memoryFactType => 'Type';

  @override
  String get memoryTimesRecalled => 'Antall hentinger';

  @override
  String get memorySourceFacts => 'Kildefakta';

  @override
  String get spaceSetupLogs => 'Oppsettslogger';

  @override
  String get claudeCompactionTitle => 'Komprimering';

  @override
  String get claudeCompactionDescription =>
      'Hvordan Claude Code holder lange samtaler innenfor kontekstvinduet.';

  @override
  String get claudeAutoCompactLabel => 'Komprimer automatisk etter';

  @override
  String claudeAutoCompactHint(String min, String max) {
    return 'Tokens, fra $min til $max. La stå tomt for å bruke standardverdien i Claude Code.';
  }

  @override
  String claudeAutoCompactInvalid(String min, String max) {
    return 'Skriv inn et tall fra $min til $max.';
  }

  @override
  String get claudeIdleCompactLabel => 'Komprimer inaktive samtaler';

  @override
  String claudeIdleCompactDescription(String threshold) {
    return 'Komprimerer en samtale over $threshold tokens rett før prompt-bufferen utløper, slik at det koster mindre å komme tilbake til den. Hver komprimering bruker av abonnementet ditt.';
  }

  @override
  String get claudeCompactionSaveFailed =>
      'Kunne ikke lagre denne innstillingen.';

  @override
  String get navDesktopApp => 'Skrivebordsapp';

  @override
  String get desktopAppSettingsSubtitle =>
      'Ikonet i systemstatusfeltet, lukking av vinduet og åpning ved pålogging.';

  @override
  String get desktopSectionMenuBar => 'Menylinje';

  @override
  String get desktopSectionTray => 'Systemstatusfelt';

  @override
  String get desktopTrayTitleMac => 'Vis i menylinjen';

  @override
  String get desktopTrayTitle => 'Vis i systemstatusfeltet';

  @override
  String get desktopTraySubtitle =>
      'Status, det som venter på deg, områdene dine og abonnementsbruken, ett klikk unna.';

  @override
  String get desktopTrayMissingTitle => 'Fant ikke noe systemstatusfelt';

  @override
  String get desktopTrayMissingBody =>
      'Dette skrivebordet viser ikke ikoner i systemstatusfeltet. På GNOME installerer du utvidelsen AppIndicator og starter deretter Control Center på nytt.';

  @override
  String get desktopSectionClosing => 'Lukke vinduet';

  @override
  String get desktopCloseTitle => 'Når du lukker vinduet';

  @override
  String get desktopCloseKeepRunning => 'Fortsett å kjøre';

  @override
  String get desktopCloseQuit => 'Avslutt';

  @override
  String get desktopCloseKeepRunningSubtitleMac =>
      'Agenter og varslinger fortsetter. Åpne vinduet igjen fra Dock eller menylinjen.';

  @override
  String get desktopCloseKeepRunningSubtitle =>
      'Agenter og varslinger fortsetter. Åpne vinduet igjen fra ikonet i systemstatusfeltet.';

  @override
  String get desktopCloseQuitSubtitle =>
      'Når du lukker vinduet, avsluttes Control Center. Varslinger stopper til du åpner det igjen.';

  @override
  String get desktopCloseNeedsTray =>
      'Slå på ikonet i systemstatusfeltet for å holde Control Center i gang med vinduet lukket.';

  @override
  String get desktopSectionDictation => 'Diktér hvor som helst';

  @override
  String get desktopDictationShortcutTitle => 'Snarvei';

  @override
  String get desktopDictationShortcutSubtitle =>
      'Trykk i en hvilken som helst app for å starte diktering, og igjen for å sette inn teksten der markøren er.';

  @override
  String get desktopDictationRecord => 'Ta opp snarvei';

  @override
  String get desktopDictationRecording => 'Trykk en snarvei…';

  @override
  String get desktopDictationClear => 'Fjern snarvei';

  @override
  String get desktopDictationInvalid =>
      'Kombiner en modifikatortast med en bokstav, et siffer eller mellomrom, eller bruk en funksjonstast.';

  @override
  String get desktopDictationReserved =>
      'Systemet eller de fleste appene bruker allerede denne kombinasjonen. Velg en annen.';

  @override
  String get desktopDictationUnsupported =>
      'Dette systemet lar ikke apper holde på en snarvei mens en annen app er i forgrunnen.';

  @override
  String get desktopDictationPermissionTitle =>
      'Tillat Control Center å skrive i andre apper';

  @override
  String get desktopDictationPermissionBody =>
      'macOS ber om tillatelsen Tilgjengelighet før én app kan skrive i en annen. Uten den blir diktert tekst kopiert, og du må lime den inn selv.';

  @override
  String get desktopDictationPermissionAction => 'Be om tillatelse';

  @override
  String get desktopDictationCopyOnly =>
      'På dette systemet kopieres diktert tekst til utklippstavlen, så du kan lime den inn.';

  @override
  String get dictationHudInserted => 'Satt inn';

  @override
  String get dictationHudCopied => 'Kopiert. Lim det inn der du trenger det.';

  @override
  String get dictationHudNothingHeard => 'Ingen lyd hørt';

  @override
  String get dictationHudCancel => 'Avbryt diktering';

  @override
  String get dictationHudStop => 'Stopp og sett inn';

  @override
  String desktopDictationTaken(String shortcut) {
    return '$shortcut brukes allerede av en annen app eller av systemet. Ta opp en annen snarvei.';
  }

  @override
  String get desktopSectionLogin => 'Oppstart';

  @override
  String get desktopLoginTitle => 'Åpne ved pålogging';

  @override
  String get desktopLoginSubtitle =>
      'Start Control Center når du logger på, så varslingene kommer fra starten av.';

  @override
  String get desktopLoginUnsupported =>
      'Dette systemet støtter ikke åpning av apper ved pålogging.';

  @override
  String get desktopLoginNeedsApproval =>
      'Tillat Control Center i Påloggingsobjekter for å fullføre aktiveringen.';

  @override
  String get desktopLoginOpenLoginItems => 'Åpne Påloggingsobjekter';

  @override
  String get desktopLoginRefused =>
      'Systemet godtok ikke endringen. Det kan hende administratoren din styrer den.';

  @override
  String get desktopLoginStartHiddenTitle => 'Start i bakgrunnen';

  @override
  String get desktopLoginStartHiddenSubtitleMac =>
      'Åpnes uten vindu ved pålogging. Du finner det i Dock eller menylinjen.';

  @override
  String get desktopLoginStartHiddenSubtitle =>
      'Åpnes uten vindu ved pålogging. Du finner det i systemstatusfeltet.';

  @override
  String get desktopLoginStartHiddenNeedsTray =>
      'Krever ikonet i systemstatusfeltet, slik at du har en måte å åpne vinduet på.';

  @override
  String get closeToTrayPromptTitle => 'Holde Control Center i gang?';

  @override
  String get closeToTrayPromptBody =>
      'Agentene fortsetter å jobbe og varslingene fortsetter å komme mens vinduet er lukket. Åpne det igjen fra ikonet i systemstatusfeltet. Du kan endre dette under Innstillinger → Skrivebordsapp.';

  @override
  String get closeToTrayPromptQuit => 'Avslutt';

  @override
  String get closeToTrayPromptKeepRunning => 'Fortsett å kjøre';

  @override
  String get trayStatusOffline => 'Frakoblet';

  @override
  String get trayStatusReconnecting => 'Kobler til på nytt…';

  @override
  String trayStatusNeedsYou(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count venter på deg',
      one: '1 venter på deg',
    );
    return '$_temp0';
  }

  @override
  String trayStatusWorking(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count jobber',
      one: '1 jobber',
    );
    return '$_temp0';
  }

  @override
  String get trayStatusAllQuiet => 'Alt er rolig';

  @override
  String trayTooltip(String status) {
    return 'Control Center · $status';
  }

  @override
  String trayMenuSpaceQuestions(String space, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count spørsmål',
      one: '1 spørsmål',
    );
    return '$space · $_temp0';
  }

  @override
  String trayApprovalsWaiting(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count godkjenninger venter',
      one: '1 godkjenning venter',
    );
    return '$_temp0';
  }

  @override
  String get trayMenuOpen => 'Åpne Control Center';

  @override
  String get trayMenuSettings => 'Innstillinger…';

  @override
  String get trayMenuQuit => 'Avslutt Control Center';

  @override
  String get trayPanelNoWorkspace =>
      'Åpne Control Center for å velge et arbeidsområde.';

  @override
  String get trayPanelOpenApp => 'Åpne Control Center';

  @override
  String get trayPanelSettings => 'Innstillinger for skrivebordsappen';

  @override
  String get trayPanelNeedsYou => 'Venter på deg';

  @override
  String get trayPanelApprovals => 'Godkjenninger';

  @override
  String get trayPanelSpaces => 'Områder';

  @override
  String get trayPanelNoSpaces => 'Ingen områder ennå.';

  @override
  String trayPanelAllSpaces(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Alle $count områdene',
      one: 'Alle områder',
    );
    return '$_temp0';
  }

  @override
  String get trayPanelUsage => 'Bruk';

  @override
  String get trayPanelSwitchWorkspace => 'Bytt arbeidsområde';

  @override
  String signInToProvider(String provider) {
    return 'Logg inn på $provider';
  }

  @override
  String get linearConnectAutomation => 'Koble til Linear for automatisering';

  @override
  String signInOpeningBrowser(String provider) {
    return 'Åpner $provider i nettleseren…';
  }

  @override
  String get signInFailedTitle => 'Påloggingen ble ikke fullført';

  @override
  String get signInReopenPage => 'Åpne påloggingssiden igjen';

  @override
  String get signInCodePrompt =>
      'Bekreft i nettleseren, og skriv deretter inn koden den viser.';

  @override
  String get signInCodeMalformed =>
      'Det ser ikke ut som en påloggingskode. Koder har 8 bokstaver og sifre.';

  @override
  String get signInCodeDeepLinkHint =>
      'Hvis nettleseren tilbyr å åpne Control Center, tillat det, så slipper du å skrive koden.';

  @override
  String signInSucceeded(String provider, String account) {
    return 'Logget inn på $provider som $account';
  }

  @override
  String signInSucceededNoAccount(String provider) {
    return 'Logget inn på $provider';
  }

  @override
  String get signInErrorExpired => 'Påloggingen er utløpt. Start på nytt.';

  @override
  String signInErrorAccessDenied(String provider) {
    return 'Påloggingen på $provider ble avbrutt eller avslått.';
  }

  @override
  String signInErrorScopeMismatch(String provider) {
    return '$provider ga færre tillatelser enn Control Center trenger. Logg inn igjen og godkjenn alle tillatelsene.';
  }

  @override
  String get signInErrorInvalidCode =>
      'Koden hører ikke til denne påloggingen. Sjekk den og prøv igjen.';

  @override
  String get signInErrorTooManyCodes =>
      'For mange feil koder. Start påloggingen på nytt.';

  @override
  String get signInErrorStaleRequest =>
      'Denne påloggingen er ikke lenger åpen: den ble avbrutt, brukt eller erstattet. Start den på nytt.';

  @override
  String get signInErrorInvalidRequest =>
      'Serveren kunne ikke lese denne påloggingsforespørselen. Start den på nytt.';

  @override
  String get signInErrorRateLimited =>
      'For mange forespørsler akkurat nå. Vent litt, og prøv igjen.';

  @override
  String signInErrorStoreFailed(String provider) {
    return '$provider godtok påloggingen, men serveren kunne ikke lagre den. Prøv igjen.';
  }

  @override
  String signInErrorProviderUnavailable(String provider) {
    return '$provider svarer ikke akkurat nå. Prøv igjen om noen minutter.';
  }

  @override
  String signInErrorExchangeFailed(String provider) {
    return '$provider godtok påloggingen, men serveren klarte ikke å fullføre den. Prøv igjen.';
  }

  @override
  String signInErrorMisconfigured(String provider) {
    return '$provider-appen til denne serveren er feilkonfigurert. Be servereieren sjekke Innstillinger → Server → Enkel pålogging.';
  }

  @override
  String signInErrorNeedsSignIn(String provider) {
    return 'Påloggingen din på $provider er utløpt. Logg inn igjen for å fortsette å jobbe som deg selv.';
  }

  @override
  String signInErrorNotInstalled(String provider) {
    return '$provider-appen er ikke installert der den trengs. Installer den og prøv igjen.';
  }

  @override
  String get signInErrorTeamBoundElsewhere =>
      'Dette Slack-arbeidsområdet er allerede koblet til en annen Control Center-server.';

  @override
  String get signInErrorNotAdmin =>
      'Bare en administrator eller eier av Slack-arbeidsområdet kan koble det til Control Center første gang. Be en av dem om å legge til appen.';

  @override
  String signInErrorSuspended(String provider) {
    return '$provider-appen er suspendert. Opphev suspensjonen på $provider og prøv igjen.';
  }

  @override
  String get signInErrorInstallBlocked =>
      'Control Center Connect har blokkert denne serveren. Kontakt den som driver Connect-serveren din.';

  @override
  String get signInErrorUnknown =>
      'Påloggingen mislyktes av en grunn serveren ikke oppga. Prøv igjen.';

  @override
  String get signInPhishingTitle => 'Påloggingen ble ikke startet her';

  @override
  String get signInPhishingBody =>
      'Denne påloggingen ble ikke startet fra denne appen. Hvis noen sendte deg denne lenken, ikke fortsett.';

  @override
  String get signInPhishingDetail =>
      'Ingenting ble sendt. Å fullføre en pålogging noen andre startet, ville koblet kontoen din til serveren deres.';

  @override
  String signInRequiredTitle(String provider) {
    return 'Pålogging på $provider kreves';
  }

  @override
  String signInRequiredBody(String provider) {
    return 'Dette kjøres i ditt navn på $provider, og du er ikke logget inn. Logg inn og prøv igjen.';
  }

  @override
  String signInRequiredBanner(String provider) {
    return 'Du er ikke logget inn på $provider. Alt du gjør her kjøres i ditt navn, så logg inn først.';
  }

  @override
  String signInUnavailable(String provider) {
    return 'Pålogging på $provider er ikke satt opp på denne serveren ennå.';
  }

  @override
  String get githubInstallations => 'Installasjoner av GitHub-appen';

  @override
  String get githubInstallationsDescription =>
      'Hvor GitHub-appen er installert, blant kontoene som arbeidsområdets repositorier tilhører.';

  @override
  String get githubInstallationsEmpty =>
      'GitHub-appen er ikke installert på noen konto som arbeidsområdets repositorier tilhører.';

  @override
  String get githubInstallApp => 'Installer GitHub-appen';

  @override
  String get githubInstallationSuspended => 'Suspendert';

  @override
  String get linearAutomationTitle => 'Linear-automatisering';

  @override
  String get linearAutomationHint =>
      'Lar agentene og pipelinene i dette arbeidsområdet handle i Linear som en app i stedet for som en person. Administratorer i arbeidsområdet kobler den til.';

  @override
  String linearAutomationConnectedAs(String account) {
    return 'Koblet til $account';
  }

  @override
  String get connectModeHosted => 'Bruk appene til Control Center';

  @override
  String get connectModeHostedDisclosure =>
      'Pålogginger går gjennom Control Center Connect. Connect forsegler hver pålogging slik at bare denne serveren kan åpne den, utsteder GitHub-tokener begrenset til ett repository, har ingen repository-nøkkel og mottar aldri kildekoden din.';

  @override
  String get connectModeOwn => 'Bruk mine egne apper';

  @override
  String get connectModeOwnHint =>
      'Registrer GitHub-, Google- og Linear-apper selv under Innstillinger → Server → Enkel pålogging, og koble til hvert arbeidsområdes egen Slack-app under Arbeidsområde → Integrasjoner, der et arbeidsområde også kan velge egne apper eller Connect. «Opprett min GitHub-app» setter opp GitHub i ett steg.';

  @override
  String get connectModeCustom => 'Bruk en egen Connect-server';

  @override
  String get connectModeCustomHint =>
      'Organisasjonen din driver sin egen Connect-server. Pålogginger går dit i stedet for til den fra Control Center.';

  @override
  String get connectModeUnset => 'Ikke satt opp ennå';

  @override
  String get connectCustomUrlLabel => 'URL til Connect-serveren';

  @override
  String get connectCustomUrlInvalid =>
      'Skriv inn en HTTPS-adresse, for eksempel https://connect.example.com.';

  @override
  String get connectCustomUrlLoopbackHint =>
      'Vanlig HTTP når bare en Connect på denne maskinen. Bruk HTTPS for alt på et nettverk.';

  @override
  String get connectErrorHostedUnprovisioned =>
      'De vertsbaserte appene til Control Center er ikke tilgjengelige i denne versjonen ennå. Bruk egne apper eller en egen Connect-server.';

  @override
  String get connectErrorSignature =>
      'Konfigurasjonen fra Connect besto ikke signaturkontrollen. Pålogginger via Connect er satt på pause til den er verifisert igjen.';

  @override
  String get connectErrorRollback =>
      'Connect leverte en eldre konfigurasjon enn denne serveren allerede har sett, så den ble avvist. Pålogginger via Connect er satt på pause.';

  @override
  String get connectErrorUnreachable =>
      'Denne serveren når ikke Connect akkurat nå. Pålogginger som bruker Connect, mislykkes til det er tilbake.';

  @override
  String get connectErrorInstallBlocked =>
      'Connect har blokkert installasjons-ID-en til denne serveren. Kontakt den som driver Connect-serveren din.';

  @override
  String get connectErrorPinsChanged => 'Appene til Connect er endret';

  @override
  String get connectErrorProtocol =>
      'Connect svarte på en måte denne serveren ikke forstår. Oppdater serveren eller sjekk Connect-URL-en.';

  @override
  String get connectErrorUnknown =>
      'Connect rapporterte et problem uten å forklare det. Kjør en test for å prøve igjen.';

  @override
  String get connectPinsConfirmHint =>
      'Connect-serveren din oppgir nå andre GitHub-, Google-, Linear- eller Slack-apper enn dem denne serveren festet ved første bruk. Stol på dem bare hvis operatøren har sagt fra om dette.';

  @override
  String get connectConfirmPins => 'Stol på nye apper';

  @override
  String get connectStale =>
      'Konfigurasjonen som brukes, er eldre enn forventet. Kjør en test for å oppdatere den.';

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
      'Hvem sine apper denne serveren bruker for GitHub, Google Calendar, Linear, Slack og GIF-søk.';

  @override
  String get connectFactMode => 'Påloggingsapper';

  @override
  String get connectHealthDown => 'Fungerer ikke';

  @override
  String get connectLocked =>
      'CC_CONNECT_URL i miljøet til denne serveren bestemmer dette. Endre det der og start serveren på nytt.';

  @override
  String get connectLanesTitle => 'Hvor hver pålogging kjøres';

  @override
  String get connectLanesDescription =>
      'En egen app går alltid foran Connect for sin leverandør.';

  @override
  String get connectServerGroup => 'Denne serveren';

  @override
  String get connectInstallId => 'Installasjons-ID';

  @override
  String get connectInstallIdHint =>
      'Identifiserer denne serveren overfor Connect. Gi den til en organisasjonseier eller Connect-operatør som ber om den.';

  @override
  String get connectInstallIdEmpty =>
      'Tildeles første gang denne serveren bruker Connect.';

  @override
  String get connectTestOk => 'Connect fungerer.';

  @override
  String get connectRotateKey => 'Bytt nøkkel';

  @override
  String get connectRotateKeyTitle =>
      'Bytte Connect-nøkkelen til denne serveren?';

  @override
  String get connectRotateKeyBody =>
      'Serveren får en ny nøkkel og en ny installasjons-ID, og den gamle ID-en pensjoneres hos Connect: pålogginger forseglet under den, og den gamle nøkkelen, slutter å virke der, så alle som logget inn gjennom Connect må logge inn igjen. Tokens som allerede er utstedt, fungerer til de utløper. Pålogginger gjennom dine egne apper påvirkes ikke. Hvis Connect ikke kan nås, endrer ingenting seg, og du kan prøve igjen.';

  @override
  String get connectRotateKeyDone =>
      'Nøkkelen er byttet. Alle som logget inn via Connect, må logge inn igjen.';

  @override
  String get connectCliLabel => 'Fra en terminal';

  @override
  String get onboardingStepSignIn => 'Pålogging';

  @override
  String get onboardingStepTickets => 'Saker';

  @override
  String get onboardingTicketsTitle => 'Hvor ligger sakene dine?';

  @override
  String get onboardingTicketsSubtitle =>
      'Behold sakene i Control Center, eller jobb med sakene teamet ditt allerede har i Linear. Med Linear logger du inn, slik at det du gjør der utføres som deg. Du kan endre dette senere under Innstillinger → Arbeidsområde → Integrasjoner.';

  @override
  String get onboardingConnectTitle => 'Velg hvordan personer logger inn';

  @override
  String get onboardingConnectSubtitle =>
      'Control Center jobber med GitHub, Google Calendar, Linear, Slack og GIF-søk gjennom apper registrert hos hver leverandør. Velg hvem sine apper denne serveren bruker. Du kan endre det senere under Innstillinger → Server → Enkel pålogging.';

  @override
  String get onboardingConnectOwnNext =>
      'Opprett en GitHub-app for denne serveren nå, eller legg til appene dine senere under Innstillinger → Server → Enkel pålogging.';

  @override
  String get providerServiceApiKey => 'Tjeneste-API-nøkkel';

  @override
  String get providerAppPartial => 'Oppsettet er ikke ferdig';

  @override
  String providerAppMissingFields(String fields) {
    return 'Mangler fortsatt: $fields. Til alle feltene er fylt ut, avvises pålogginger for denne leverandøren i stedet for å gå via Connect.';
  }

  @override
  String get providerAppsGroupSignInLinearDescription =>
      'Klient-ID-en logger inn medlemmer. Tjeneste-API-nøkkelen lar serveren selv lese og skrive i Linear.';

  @override
  String get providerCallbackUrls => 'Callback-URL-er';

  @override
  String get providerCallbackUrlHint =>
      'Registrer den hos leverandøren nøyaktig slik den vises.';

  @override
  String get providerAppCreateGitHubTitle => 'Opprett en GitHub-app';

  @override
  String get providerAppCreateGitHubHint =>
      'GitHub registrerer en app med riktige tillatelser og callback, og gir deretter påloggingsinformasjonen til denne serveren. Ingenting å kopiere for hånd.';

  @override
  String get providerAppCreateGitHub => 'Opprett min GitHub-app';

  @override
  String get providerAppCreateGitHubOrg => 'Organisasjon (valgfritt)';

  @override
  String get providerAppCreateGitHubOrgHint =>
      'La feltet stå tomt for å opprette appen under din egen GitHub-konto. Bare en eier av organisasjonen kan opprette den under en organisasjon.';

  @override
  String get providerAppSignInReady => 'Personer kan logge inn.';

  @override
  String get chatLinkWaiting => 'Venter på direktemeldingen din…';

  @override
  String chatLinkClaimTitle(String provider) {
    return 'Er dette $provider-kontoen din?';
  }

  @override
  String chatLinkClaimBody(String provider) {
    return 'Denne kontoen sendte koden din til boten. Bekreft bare hvis den er din: Når den er knyttet, handler det den sender i $provider, som deg i dette arbeidsområdet.';
  }

  @override
  String get chatLinkDecline => 'Avslå';

  @override
  String chatLinkDeclined(String provider) {
    return 'Ingenting ble knyttet. Hent en ny kode hvis du fortsatt vil knytte $provider-kontoen din.';
  }

  @override
  String get chatLinkNewCode => 'Hent en ny kode';

  @override
  String signInAddControlCenter(String provider) {
    return 'Legg til Control Center i $provider';
  }

  @override
  String signInAddedControlCenter(String workspace) {
    return 'Control Center ble lagt til i $workspace';
  }

  @override
  String chatSharedAppHint(String provider) {
    return 'Installerer den delte Control Center-appen i $provider-arbeidsområdet ditt. Du trenger ikke å lage noen app eller lime inn noe token.';
  }

  @override
  String chatAddToProvider(String provider) {
    return 'Legg til i $provider';
  }

  @override
  String get chatSharedAppConnected =>
      'Kjører på den delte Control Center-appen, så det er ingen tokener eller botinnstillinger å administrere her.';

  @override
  String get chatTicketDraftsTitle => 'Sakutkast fra chat';

  @override
  String get chatTicketDraftsDescription =>
      'Et utkast blir en sak i backloggen først når du oppretter den her. Utkast du lar ligge, forkastes etter et døgn.';

  @override
  String chatTicketDraftFrom(String provider) {
    return 'Fra $provider';
  }

  @override
  String get chatTicketDraftCreate => 'Opprett sak';

  @override
  String chatTicketDraftCreated(String key) {
    return 'Opprettet $key';
  }

  @override
  String workspaceProviderAppMissingFields(String fields) {
    return 'Mangler fortsatt: $fields. Til alle feltene er fylt ut, er leverandøren av i dette arbeidsområdet. Den faller ikke tilbake til appen til denne serveren.';
  }

  @override
  String get workspaceProviderAppClientChangeHint =>
      'Hvis du endrer appen, logges alle i dette arbeidsområdet av. De må logge inn igjen med den nye.';

  @override
  String get workspaceProviderAppKlipyKey => 'Appnøkkel';

  @override
  String get workspaceProviderAppKlipyHint =>
      'GIF-søk i dette arbeidsområdet bruker denne nøkkelen.';

  @override
  String get settingsWorkspaceIntegrations => 'Integrasjoner';

  @override
  String get settingsWorkspaceIntegrationsDescription =>
      'Kodehosting, saker, kalender, chat og GIF-søk i dette arbeidsområdet, og hvilke apper de logger inn gjennom.';

  @override
  String get workspaceConnectDescription =>
      'Hvilke apper dette arbeidsområdet bruker for GitHub, Google Kalender, Linear, Slack og GIF-søk. Med mindre en administrator velger noe annet, følger det denne serveren.';

  @override
  String get workspaceConnectModeInherit => 'Samme som denne serveren';

  @override
  String get workspaceConnectInheritHosted =>
      'Denne serveren bruker appene til Control Center.';

  @override
  String workspaceConnectInheritCustom(String url) {
    return 'Denne serveren bruker Connect-serveren på $url.';
  }

  @override
  String get workspaceConnectInheritOwn =>
      'Denne serveren bruker sine egne apper.';

  @override
  String get workspaceConnectInheritUnset =>
      'Eieren av serveren har ikke valgt ennå, så serverens egne apper gjelder.';

  @override
  String get workspaceConnectOwnHint =>
      'Bare dette arbeidsområdets apper brukes. Legg til hver av dem nedenfor, ved siden av leverandøren. En leverandør uten app er av her; serverens apper og Connect brukes ikke i stedet.';

  @override
  String get workspaceConnectCustomUrlHint =>
      'Kun HTTPS. Adresser i et privat eller lokalt nettverk avvises.';

  @override
  String get workspaceConnectLocked =>
      'CC_CONNECT_URL i denne serverens miljø bestemmer hvor innloggingene går, så dette arbeidsområdet kan ikke velge en egen Connect. Det kan følge denne serveren eller bruke egne apper.';

  @override
  String get workspaceConnectSwitchTitle =>
      'Bytte innloggingsappene for dette arbeidsområdet?';

  @override
  String get workspaceConnectSwitchBody =>
      'Alle i arbeidsområdet må logge inn på GitHub, Linear og Google Kalender på nytt gjennom de nye appene. Innlogginger gjort med de nåværende appene slutter å fungere her.';

  @override
  String get workspaceConnectSwitchAction => 'Bytt apper';

  @override
  String get workspaceConnectLanesDescription =>
      'Følger valget ovenfor. En leverandør faller aldri tilbake til en annen app.';

  @override
  String get workspaceConnectLaneWorkspaceOwn => 'Arbeidsområdets app';

  @override
  String get workspaceConnectLaneServerOwn => 'Serverens app';

  @override
  String get workspaceGitHubAppTitle => 'GitHub-app';

  @override
  String get workspaceGitHubAppOwnDescription =>
      'Arbeidsområdets egen app handler for repositoriene og logger inn medlemmene. Den faller aldri tilbake til serverens app eller Connect.';

  @override
  String get workspaceGitHubAppSharedDescription =>
      'Dette arbeidsområdet bruker GitHub-appen som innloggingsappene leverer. Installer den på kontoene repositoriene dine tilhører.';

  @override
  String get workspaceGitHubAppActingTitle =>
      'Handler for dette arbeidsområdet';

  @override
  String get workspaceGitHubAppActingDescription =>
      'Appens bot kommenterer, gjennomgår og avstemmer pull requests i dette arbeidsområdets repositorier.';

  @override
  String workspaceOwnAppTitle(String provider) {
    return '$provider-app';
  }

  @override
  String workspaceOwnAppDescription(String provider) {
    return '$provider-innlogginger og -forespørsler i dette arbeidsområdet bruker bare denne appen.';
  }

  @override
  String get workspaceGifsTitle => 'GIF-er';

  @override
  String get workspaceGifsSourceWorkspaceOwn =>
      'GIF-søk bruker dette arbeidsområdets Klipy-nøkkel.';

  @override
  String get workspaceGifsSourceServerOwn =>
      'GIF-søk bruker denne serverens Klipy-nøkkel.';

  @override
  String get workspaceGifsSourceConnect =>
      'GIF-søk kjører gjennom Control Center Connect.';

  @override
  String get workspaceGifsSourceOff => 'GIF-søk er av i dette arbeidsområdet.';

  @override
  String openOnForge(String forge) {
    return 'Åpne på $forge';
  }

  @override
  String prFilesTruncatedNotice(String forge, int count) {
    return 'Viser de første $count filene. $forge lister ikke resten.';
  }

  @override
  String get connectForgeToLoadPrs =>
      'Koble til en kodevert for å laste inn pull requester';

  @override
  String get connectForgeHint =>
      'Koble til GitHub, GitLab eller Bitbucket i Innstillinger → Deg → Profil';

  @override
  String get addForgeRepoPrompt =>
      'Legg til minst ett repositorium på GitHub, GitLab eller Bitbucket for å se pull requester';

  @override
  String get composePrNoForgeRepo => 'Ingen vertsbasert repositorium er valgt';

  @override
  String get composePrNoForgeRepoHint =>
      'Velg et arbeidsområde med et repositorium på GitHub, GitLab eller Bitbucket for å åpne en pull request.';

  @override
  String composePrForgeNotConnected(String forge) {
    return 'Koble til $forge for å åpne en pull request i dette repositoriet';
  }

  @override
  String connectionNeedsSignInAs(String provider, String account) {
    return 'Påloggingen din på $provider som $account er utløpt. Logg inn på nytt.';
  }

  @override
  String get connectionPaused =>
      'Satt på pause: arbeidsområdets påloggingstjeneste er endret';

  @override
  String connectionUnreachable(String provider) {
    return 'Får ikke kontakt med $provider akkurat nå. Prøver igjen.';
  }

  @override
  String get forgeSignInBannerPausedBody =>
      'Påloggingen din beholdes og virker igjen når tjenesten er tilbake. En administrator for arbeidsområdet kan sjekke påloggingsoppsettet under Integrasjoner.';

  @override
  String get signInErrorAttemptUnknown =>
      'Serveren ble startet på nytt. Start påloggingen igjen.';

  @override
  String signInUnavailableNotConfigured(String provider) {
    return 'Pålogging med $provider er ikke satt opp for dette arbeidsområdet.';
  }

  @override
  String signInUnavailableMisconfigured(String provider, String error) {
    return 'Pålogging med $provider er satt opp feil: $error';
  }

  @override
  String signInUnavailableOwnAppMissing(String provider) {
    return 'Dette arbeidsområdet bruker egne apper, men har ingen $provider-app.';
  }

  @override
  String signInUnavailableConnectUnprovisioned(String provider) {
    return 'Denne versjonen kan ikke verifisere Control Center Connect, så pålogging med $provider er av.';
  }

  @override
  String get signInUnavailableConnectPinsPending =>
      'Påloggingstjenesten for dette arbeidsområdet har endret identitet. En administrator må bekrefte den.';

  @override
  String get signInUnavailableConnectUnreachable =>
      'Får ikke kontakt med påloggingstjenesten for dette arbeidsområdet akkurat nå.';

  @override
  String get signInUnavailableConnectUrlInvalid =>
      'Adressen til påloggingstjenesten for dette arbeidsområdet mangler eller er ugyldig.';

  @override
  String get signInUnavailableBlockedByEnvironment =>
      'Serverens operatør har låst påloggingstjenesten, så arbeidsområdets eget valg gjelder ikke.';

  @override
  String signInUnavailableLaneNotOffered(String provider) {
    return 'Påloggingstjenesten for dette arbeidsområdet tilbyr ikke $provider.';
  }

  @override
  String get signInOpenIntegrations => 'Åpne integrasjoner';

  @override
  String get signInOpenServerSettings => 'Åpne påloggingsinnstillinger';

  @override
  String forgeTokenRequiredBody(String provider) {
    return 'Dette kjører som deg på $provider, og du har ikke lagt til et token. Legg til et, og prøv igjen.';
  }

  @override
  String disconnectProviderTitle(String provider) {
    return 'Koble fra $provider?';
  }

  @override
  String disconnectProviderBody(String provider) {
    return 'Du må koble til $provider på nytt for å jobbe i arkivene der.';
  }

  @override
  String disconnectScopeWorkspaceBody(String provider) {
    return 'Dette kobler fra $provider bare i dette arbeidsområdet. Andre arbeidsområder beholder sin egen tilkobling.';
  }

  @override
  String disconnectScopeGlobalBody(String provider) {
    return 'Dette kobler fra $provider i alle arbeidsområder som deler denne tilkoblingen.';
  }

  @override
  String disconnectedFromWorkspace(String provider) {
    return '$provider er koblet fra dette arbeidsområdet';
  }

  @override
  String disconnectedFromAllWorkspaces(String provider) {
    return '$provider er koblet fra alle arbeidsområder';
  }

  @override
  String repoAccessInstallTitle(String owner) {
    return 'Installer GitHub App på $owner';
  }

  @override
  String repoAccessInstallBody(String repos) {
    return 'Automatiseringen når ikke $repos før appen er installert der.';
  }

  @override
  String repoAccessSelectTitle(String repos) {
    return 'Legg til $repos i GitHub-appens arkiver';
  }

  @override
  String get repoAccessSelectBody =>
      'Appen er installert på denne kontoen, men ser ikke disse arkivene ennå.';

  @override
  String get repoAccessChooseRepos => 'Velg arkiver';

  @override
  String get repoAccessSuspendedTitle =>
      'GitHub App-installasjonen er suspendert';

  @override
  String repoAccessSuspendedBody(String repos) {
    return 'Automatiseringen for $repos er satt på pause til en eier av kontoen gjenopptar installasjonen på GitHub.';
  }

  @override
  String get repoAccessAutomationPausedTitle =>
      'Automatiseringen er satt på pause';

  @override
  String repoAccessOwnerCannotSeeBody(String repos) {
    return 'Personen som er ansvarlig for automatiseringen i dette arbeidsområdet, kan ikke lenger se $repos, så ingenting kjører der på deres vegne.';
  }

  @override
  String repoAccessOwnerNotSignedInBody(String repos) {
    return 'Personen som er ansvarlig for automatiseringen i dette arbeidsområdet, er ikke logget inn på forgen, så automatiseringen for $repos venter til de logger inn.';
  }

  @override
  String repoAccessTransient(String repos) {
    return 'Kunne ikke sjekke tilgangen til $repos. Prøver igjen.';
  }

  @override
  String repoAccessAskAdmins(String admins) {
    return 'Be $admins om å fikse dette.';
  }

  @override
  String get repoAccessAskAnAdmin =>
      'Be en administrator for arbeidsområdet om å fikse dette.';

  @override
  String hiddenReposSignIn(int count, String forge) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Logg inn på $forge for å se pull requests fra $count arkiver til',
      one: 'Logg inn på $forge for å se pull requests fra 1 arkiv til',
    );
    return '$_temp0';
  }

  @override
  String hiddenReposNoForgeAccess(int count, String forge) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count arkiver er skjult fordi $forge-kontoen din ikke kan se dem',
      one: '1 arkiv er skjult fordi $forge-kontoen din ikke kan se det',
    );
    return '$_temp0';
  }

  @override
  String hiddenReposNoGrant(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count arkiver er skjult fordi du ikke har tilgang til dem i dette arbeidsområdet',
      one:
          '1 arkiv er skjult fordi du ikke har tilgang til det i dette arbeidsområdet',
    );
    return '$_temp0';
  }

  @override
  String hiddenReposChecking(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Sjekker tilgangen din til $count arkiver til…',
      one: 'Sjekker tilgangen din til 1 arkiv til…',
    );
    return '$_temp0';
  }

  @override
  String get repoLinkAccessWarningsTitle =>
      'Koblet, men automatiseringen når ikke alt ennå';

  @override
  String get githubInstallOnAnotherOrganization =>
      'Installer på en annen organisasjon';

  @override
  String get forgeTokenEmailLabel => 'E-post for Atlassian-kontoen';

  @override
  String get forgeTokenEmailInvalid =>
      'Skriv inn e-postadressen til Atlassian-kontoen din.';

  @override
  String get forgeTokenApiTokenLabel => 'API-token';

  @override
  String get forgeTokenBitbucketHint =>
      'Bitbucket-API-tokener fungerer sammen med e-posten til Atlassian-kontoen som opprettet dem.';

  @override
  String get automationTokensTitle => 'Automatiseringstokener';

  @override
  String get automationTokensRepoHint =>
      'Bakgrunnsarbeid på GitLab og Bitbucket, som oppdateringer av pull requests, AI-gjennomgangskommentarer og merge requests ingen ba om, bruker en bots tilgangstoken, aldri en persons. Et repositorys egen token går foran arbeidsområdets.';

  @override
  String get automationTokensWorkspaceHint =>
      'Brukes for hvert GitLab- eller Bitbucket-repository i dette arbeidsområdet som ikke har egen automatiseringstoken. Bakgrunnsarbeid der vises som denne tokenens bot.';

  @override
  String get automationTokenNone =>
      'Ingen token. Automatiseringen er satt på pause her.';

  @override
  String get automationTokenFromWorkspace => 'Bruker arbeidsområdets token';

  @override
  String automationTokenActsAs(String name) {
    return 'Handler som $name';
  }

  @override
  String get automationTokenStored => 'Tilgangstoken lagt til';

  @override
  String get automationTokenRejected =>
      'Plattformen avviste denne tokenen. Bytt den ut.';

  @override
  String automationTokenDialogTitle(String forge) {
    return 'Automatiseringstoken for $forge';
  }

  @override
  String get automationTokenGitLabHint =>
      'Lim inn en tilgangstoken for prosjekt eller gruppe. Den trenger read_api og read_repository; legg til api og write_repository for kommentarer, merge requests og push. GitLab viser arbeidet som tokenens bot.';

  @override
  String get automationTokenBitbucketHint =>
      'Lim inn en tilgangstoken for repository, prosjekt eller arbeidsområde med lesetilgang til repositoryet, pluss skrivetilgang til pull requests for kommentarer og pull requests. Din egen API-token hører hjemme under Deg → Profil, ikke her.';

  @override
  String automationTokenUnreadable(String repos) {
    return 'Token lagret, men den kan ikke lese $repos. Automatiseringen der forblir satt på pause.';
  }

  @override
  String get automationTokenRemoveTitle => 'Fjerne automatiseringstoken?';

  @override
  String get automationTokenRemoveBody =>
      'Automatisering som er avhengig av denne tokenen settes på pause til en annen legges til.';

  @override
  String automationTokenWorkspaceTarget(String forge) {
    return 'Hvert $forge-repository uten egen token';
  }

  @override
  String repoAccessAutomationTokenMissingBody(String repos) {
    return 'Ingen automatiseringstoken kan lese $repos, så bakgrunnsarbeidet der er satt på pause.';
  }

  @override
  String get settingsCommitsDescription =>
      'Commits fra arbeid du starter, bærer navnet ditt. Velg hvem andre som krediteres, og om kodehostere skal vise commitene dine som verifiserte.';

  @override
  String get settingsCommitAuthorshipSection => 'Forfatterskap';

  @override
  String get settingsCommitAuthorshipYoursLabel => 'Arbeid du starter';

  @override
  String get settingsCommitAuthorshipYoursBody =>
      'Du er forfatter og committer, under e-postadressen kodehosteren din har verifisert for innloggingen din. Dette gjelder chatter med agenter, pipelines du starter og commits du lager i editoren.';

  @override
  String get settingsCommitAuthorshipBotLabel => 'Automatiske kjøringer';

  @override
  String get settingsCommitAuthorshipBotBody =>
      'Kjøringer som startes av en tidsplan eller et webhook, committer som boten og er aldri signert.';

  @override
  String get settingsCommitAuthorshipSignInNote =>
      'Inntil du logger inn hos en kodehoster i et arbeidsområde, committer kjøringene dine der som boten.';

  @override
  String get settingsCoauthorCreditTitle =>
      'Krediter Control Center som medforfatter';

  @override
  String get settingsCoauthorCreditDescription =>
      'Commitene dine krediterer Control Center (@usectrl) som medforfatter, og automatiske kjøringer du har aktivert, krediterer deg. Når den er av, legges ingen av linjene til.';

  @override
  String get settingsCoauthorCreditWorkspaceOverride =>
      'Dette arbeidsområdet overstyrer ditt personlige valg. Preferansen din er lagret, men gjelder ikke her.';

  @override
  String get settingsCoauthorCreditLoading =>
      'Laster inn krediteringsinnstillinger…';

  @override
  String get settingsWorkspaceCoauthorCreditTitle => 'Medforfatterkreditering';

  @override
  String get settingsWorkspaceCoauthorCreditDescription =>
      'Om commits skal ha medforfatterlinjer: Control Center på et medlems egne commits, og medlemmene som aktiverte en automatisk kjøring, på dens commits. Et valg her overstyrer hvert medlems eget valg.';

  @override
  String get settingsWorkspaceCoauthorCreditInherit =>
      'Bruk hvert medlems preferanse';

  @override
  String get settingsWorkspaceCoauthorCreditAlways =>
      'Legg alltid til medforfatterkreditering';

  @override
  String get settingsWorkspaceCoauthorCreditNever =>
      'Legg aldri til medforfatterkreditering';

  @override
  String get settingsCommitSigningSection => 'Verifiserte commits';

  @override
  String get settingsCommitSigningStatusOn => 'Signerer';

  @override
  String get settingsCommitSigningStatusOff => 'Signerer ikke';

  @override
  String get settingsCommitSigningIntro =>
      'Denne serveren kan signere commitene dine med en nøkkel du eier selv, slik at GitHub og GitLab viser dem som verifiserte. Ingenting signeres før du oppretter nøkkelen.';

  @override
  String get settingsCommitSigningCreate => 'Opprett signeringsnøkkel';

  @override
  String get settingsCommitSigningCreated =>
      'Signeringsnøkkel opprettet. Legg den til i kodehosterkontoen din.';

  @override
  String get settingsCommitSigningPublicKeyLabel => 'Offentlig nøkkel';

  @override
  String get settingsCommitSigningKeyCopied => 'Offentlig nøkkel kopiert';

  @override
  String get settingsCommitSigningFingerprintLabel => 'Fingeravtrykk';

  @override
  String get settingsCommitSigningCreatedLabel => 'Opprettet';

  @override
  String get settingsCommitSigningAddTitle =>
      'Legg den til i kodehosterkontoen din';

  @override
  String get settingsCommitSigningAddDescription =>
      'En commit vises som verifisert bare mens du også er logget inn hos den kodehosteren i arbeidsområdet, slik at kodehosteren bekrefter e-postadressen din.';

  @override
  String get settingsCommitSigningGitHubSteps =>
      'Settings → SSH and GPG keys → New SSH key. Sett Key type til Signing Key.';

  @override
  String get settingsCommitSigningGitLabSteps =>
      'Preferences → SSH Keys. Sett Usage type til Signing.';

  @override
  String get settingsCommitSigningBitbucketSteps =>
      'Commits på Bitbucket signeres ikke. Ikke legg denne nøkkelen til Bitbucket-kontoen din: en SSH-nøkkel der er også en innlogging.';

  @override
  String get settingsCommitSigningUnsupported => 'Ikke støttet';

  @override
  String get settingsCommitSigningTrustTitle => 'Hva du stoler på';

  @override
  String get settingsCommitSigningTrustPrivate =>
      'Den private nøkkelen forlater aldri denne serveren.';

  @override
  String get settingsCommitSigningTrustControl =>
      'Den som kontrollerer denne serveren, kan signere commits som deg så lenge nøkkelen ligger på kodehosterkontoen din.';

  @override
  String get settingsCommitSigningTrustVerified =>
      'På GitHub forblir commits som allerede vises som verifiserte, verifiserte etter at du fjerner nøkkelen.';

  @override
  String get settingsCommitSigningDelete => 'Slett nøkkel';

  @override
  String get settingsCommitSigningDeleteTitle =>
      'Slette signeringsnøkkelen din?';

  @override
  String get settingsCommitSigningDeleteBody =>
      'Commitene dine er usignerte fra nå av. Nøkkelen blir på kodehosterkontoene dine til du fjerner den der.';

  @override
  String get settingsCommitSigningDeleted => 'Signeringsnøkkel slettet';

  @override
  String settingsCommitSigningLoadFailed(String error) {
    return 'Kunne ikke laste signeringsnøkkelen din: $error';
  }

  @override
  String get accountProfileTitle => 'Profil';

  @override
  String get accountProfileDescription =>
      'Hvem du er i hvert arbeidsområde, og dine egne kontoer for kodehosting, saker, kalender og chat.';

  @override
  String get accountSectionTitle => 'Konto';

  @override
  String get accountSectionDescription =>
      'Brukernavnet og navnet ditt følger deg inn i alle arbeidsområder. Et arbeidsområde kan vise et annet navn eller en annen e-post: angi det under Arbeidsområde → Profil og identitet.';

  @override
  String accountLoadFailed(String error) {
    return 'Kunne ikke laste profilen din: $error';
  }

  @override
  String get accountDisplayNameHint =>
      'Navnet folk ser på meldingene og gjennomgangene dine.';

  @override
  String get accountDisplayNameRequired => 'Skriv inn et visningsnavn.';

  @override
  String get accountFieldCannotBeCleared =>
      'Dette kan endres, men ikke fjernes.';

  @override
  String get accountAvatarLabel => 'Bilde';

  @override
  String get accountAvatarHint =>
      'En lenke til et kvadratisk bilde, som begynner med https://.';

  @override
  String get accountAvatarInvalid => 'Bruk en lenke som begynner med https://.';

  @override
  String get usernameLabel => 'Brukernavn';

  @override
  String get usernameRule =>
      '2 til 32 små bokstaver, sifre, punktum, bindestreker eller understreker. Folk nevner deg med det.';

  @override
  String get usernameAvailable => 'Ledig.';

  @override
  String usernameAvailableAs(String username) {
    return 'Ledig. Det lagres som $username.';
  }

  @override
  String get usernameInvalid =>
      'Bruk 2 til 32 små bokstaver, sifre, “.”, “_” eller “-”, og start og slutt med en bokstav eller et siffer.';

  @override
  String get usernameReserved => 'Det brukernavnet er reservert.';

  @override
  String get usernameTaken => 'Det brukernavnet er tatt.';

  @override
  String get usernameCheckFailed =>
      'Kunne ikke sjekke dette navnet akkurat nå. Du kan fortsatt lagre; serveren avgjør.';

  @override
  String get linkedAccountsTitle => 'Koblede kontoer';

  @override
  String get linkedAccountsIdentityProvider => 'Identitetsleverandør';

  @override
  String get linkedAccountStatusNeedsSignIn => 'Må logge inn';

  @override
  String get linkedAccountStatusPaused => 'Satt på pause';

  @override
  String get linkedAccountStatusUnreachable => 'Utilgjengelig';

  @override
  String get ssoIdentityDescription =>
      'Identitetsleverandøren kontoen din logger inn gjennom. Den som driver denne serveren, administrerer den.';

  @override
  String get settingsAccountsDescription =>
      'Kontoene du kobler til for deg selv. Control Center handler som deg gjennom dem, og endringer i dem gjelder bare deg.';

  @override
  String get accountReachServer =>
      'Brukes i alle arbeidsområder på denne serveren.';

  @override
  String accountReachWorkspace(String workspace) {
    return 'Brukes bare i $workspace.';
  }

  @override
  String forgeReachGitHubOwnApp(String workspace) {
    return 'GitHub brukes bare i $workspace, som har sine egne påloggingsapper. GitLab og Bitbucket brukes i alle arbeidsområder på denne serveren.';
  }

  @override
  String get yourAccountLabel => 'Din konto';

  @override
  String yourAccountEntry(String provider, String detail) {
    return '$provider: $detail';
  }

  @override
  String yourAccountLineSemantics(String status) {
    return 'Din konto: $status. Åpner Deg → Profil.';
  }

  @override
  String get yourForgeAccountNone =>
      'Ingen konto for kodehosting er koblet til';

  @override
  String yourAccountNotConnected(String provider) {
    return 'Ingen $provider-konto er koblet til';
  }

  @override
  String yourChatAccountNotLinked(String provider) {
    return 'Ingen $provider-konto er knyttet';
  }

  @override
  String get demoUnavailableAccount =>
      'Du er en midlertidig gjest i demoen, så det finnes ingen konto å endre: ingen brukernavn, profil eller koblede kontoer.';

  @override
  String get onboardingStepYou => 'Deg';

  @override
  String get onboardingYouTitle => 'Velg brukernavnet ditt';

  @override
  String get onboardingYouSubtitle =>
      'Brukernavnet ditt er hvordan folk nevner deg, og hvordan arbeidet ditt merkes. Du kan endre det og visningsnavnet ditt senere under Innstillinger → Deg → Profil.';

  @override
  String get onboardingWorkspaceSubtitle =>
      'Gi det første arbeidsområdet et navn: et prosjekt, et team eller et initiativ. Du kan legge til en logo nå og koble til repositorier senere under Innstillinger → Arbeidsområde → Arkiv.';

  @override
  String get onboardingSandboxSubtitle =>
      'Agenter kjører i en sandkasse, så de kan ikke få tilgang til resten av maskinen din. Du kan hoppe over dette nå og slå det på senere under Innstillinger → Server → Sandkasse.';

  @override
  String get onboardingVoiceSubtitle =>
      'Velg en talemodell og installer den for å diktere meldinger inn i skrivefeltet. Parakeet TDT v3, den anbefalte modellen, er rask og flerspråklig, og den kjører på serveren din. Du kan hoppe over dette og slå det på senere under Innstillinger → Server → Stemme- og møtemodeller.';

  @override
  String signInErrorAccountAlreadyBound(String provider) {
    return 'Denne $provider-kontoen er allerede koblet til en annen person på denne serveren. Logg inn med en annen $provider-konto.';
  }

  @override
  String forgeTokenExpiresOn(String date) {
    return 'Token utløper $date';
  }

  @override
  String forgeTokenExpiredOn(String date) {
    return 'Token utløp $date. Lim inn en ny for å fortsette å fungere.';
  }

  @override
  String personTokenUnreachable(String forge) {
    return '$forge kunne ikke nås for å sjekke denne tokenen. Prøv igjen om litt.';
  }

  @override
  String personTokenRejected(String forge) {
    return '$forge godtar ikke denne tokenen. Kontroller at du kopierte hele, og at den ikke er trukket tilbake.';
  }

  @override
  String personTokenWrongKind(String forge) {
    return 'Dette er ikke en personlig token. Lim inn en personlig tilgangstoken fra din egen $forge-konto, ikke en prosjekt-, gruppe-, arbeidsområde- eller bottoken.';
  }

  @override
  String personTokenNarrowScope(String scope) {
    return 'Denne tokenen mangler $scope-tilgangen som gjennomgang og kommentering krever. Lag en token som har den.';
  }

  @override
  String get personTokenExpired =>
      'Denne tokenen er utløpt. Lag en ny og lim den inn her.';

  @override
  String get settingsCommitSigningTrustAgents =>
      'Agenter du starter, kan lage commits signert som deg, i ethvert arkiv de jobber i. Å slette nøkkelen her stopper det med en gang: kjøringer som allerede pågår, signerer ikke noe mer.';

  @override
  String connectRotateKeyFailed(String error) {
    return 'Nøkkelen ble ikke rotert, og ingenting endret seg: $error Prøv igjen.';
  }

  @override
  String get noWorkspaceInviteTitle => 'Du er ikke i et arbeidsområde ennå';

  @override
  String get noWorkspaceInviteBody =>
      'En administrator for arbeidsområdet må invitere deg, eller serverens eier kan opprette et arbeidsområde for deg. Det åpnes her så snart du er lagt til.';

  @override
  String noWorkspaceSignedInAs(String name) {
    return 'Logget inn som $name';
  }

  @override
  String get noWorkspaceCheckAgain => 'Sjekk igjen';

  @override
  String get noWorkspaceSignOut => 'Logg ut';

  @override
  String get workspaceCreateOwnerOnly =>
      'Bare serverens eier kan opprette arbeidsområder. Be vedkommende om å opprette ett, eller be en administrator for arbeidsområdet om å invitere deg.';

  @override
  String repoLinkNoWorkspaceToAddTo(String repo) {
    return '$repo finnes ikke i noen av arbeidsområdene dine, og du er ikke i et arbeidsområde å legge det til i. Be en administrator for arbeidsområdet om å invitere deg.';
  }

  @override
  String get serverOwnerOnly => 'Bare serverens eier kan gjøre dette';

  @override
  String get ideCodeServerOwnerOnlyHint =>
      'Hele editoren kjører på serverens egen maskin, så bare serverens eier kan åpne den. Du kan fortsatt åpne og redigere filer fra Utforsker.';

  @override
  String get terminalSandboxedBadge => 'Sandkasse';

  @override
  String get terminalSandboxedHint =>
      'Kjører i en sandkasse inne i dette arbeidsområdets mapper, så noen verktøy og stier på verten er ikke tilgjengelige her.';

  @override
  String get terminalHostShellOwnerOnly =>
      'Vertsskallet kjører på serveren uten sandkasse, så bare serverens eier kan åpne et. En vanlig terminal kjører i sandkassen.';

  @override
  String get terminalOutsideWorkspace =>
      'En terminal kan bare åpnes i dette arbeidsområdets egne mapper.';

  @override
  String get environmentHostOwnerOnly =>
      'Bare serverens eier kan lagre eller godkjenne et miljø som kjører på serververten. En administrator for arbeidsområdet kan bruke et som kjører i en stasjon.';

  @override
  String get settingsCommitsNoHooks =>
      'Commits du lager i appens egen editor, kjører ingen Git-hooks fra arkivet, som med git commit --no-verify: serveren kjører Git på sin egen vert, i et tre som agenter og pull requests kan endre.';

  @override
  String get mcpTokenDescription =>
      'MCP-klienter sender denne tokenen med hver forespørsel, som en Authorization: Bearer-header. Serveren oppretter den ved første oppstart; du kan rotere den, men ikke fjerne den.';

  @override
  String get mcpShowToken => 'Vis token';

  @override
  String get mcpHideToken => 'Skjul token';

  @override
  String get mcpRotateToken => 'Roter token';

  @override
  String get mcpRotateTokenTitle => 'Rotere MCP-tokenen?';

  @override
  String get mcpRotateTokenBody =>
      'Serveren bytter til en ny token med en gang. Alle MCP-klienter som fortsatt bruker den gjeldende, blir avvist til du gir dem den nye.';

  @override
  String get mcpTokenRotated => 'Token rotert. Gi MCP-klientene dine den nye.';

  @override
  String get mcpOwnerOnlyTitle => 'MCP-endepunktet er for serverens eier';

  @override
  String get mcpOwnerOnlyBody =>
      'Tokenen åpner alle verktøy på denne serveren, så bare serverens eier kan se den, rotere den, eller starte og stoppe endepunktet.';

  @override
  String get activityRotatedMcpToken => 'Roterte MCP-tokenen';

  @override
  String get connectRotateKeyRetireFailedTitle =>
      'Connect kunne ikke pensjonere den gamle nøkkelen';

  @override
  String get connectRotateKeyForceBody =>
      'Ingenting endret seg. Hvis du roterer likevel, får denne serveren sin nye nøkkel, men den gamle identiteten forblir brukbar hos den Connect-en til pålogginger utløper.';

  @override
  String get connectRotateKeyAnyway => 'Roter likevel';

  @override
  String get settingsAuditLog => 'Revisjonslogg';

  @override
  String get settingsAuditLogDescription =>
      'Hvem som endret hva, hvor og hvordan det endte, på tvers av serveren og alle arbeidsområder du administrerer. Serveroperasjoner logger argumentnavn, aldri verdiene.';

  @override
  String get auditLogNoAccessTitle => 'Kun for administratorer';

  @override
  String get auditLogNoAccess =>
      'Revisjonsloggen dekker serveren og arbeidsområdene du administrerer. Du administrerer ingen arbeidsområder, så det er ingenting å vise.';

  @override
  String get auditLogSourceServer => 'Server';

  @override
  String get auditLogSourceWorkspace => 'Arbeidsområde';

  @override
  String get auditLogAddFilter => 'Filter';

  @override
  String get auditLogFilterOptionsHint => 'Filtrer…';

  @override
  String get auditLogFilterActor => 'Aktør';

  @override
  String get auditLogFilterSource => 'Arbeidsområde';

  @override
  String get auditLogFilterOutcome => 'Utfall';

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
  String get auditLogOutcomeOk => 'Vellykket';

  @override
  String get auditLogOutcomeDenied => 'Nektet';

  @override
  String get auditLogOutcomeFailed => 'Mislyktes';

  @override
  String get auditLogTimeAtOrAfter => 'Fra og med';

  @override
  String get auditLogTimeAfter => 'Etter';

  @override
  String get auditLogTimeBefore => 'Før';

  @override
  String get auditLogTimeAtOrBefore => 'Til og med';

  @override
  String auditLogTimeChip(String operator, String time) {
    return 'Tid $operator $time';
  }

  @override
  String get auditLogTimePresetHour => 'For 1 time siden';

  @override
  String get auditLogTimePresetDay => 'For 24 timer siden';

  @override
  String get auditLogTimePresetWeek => 'For 7 dager siden';

  @override
  String get auditLogTimePresetMonth => 'For 30 dager siden';

  @override
  String get auditLogTimeExact => 'Eksakt tidspunkt';

  @override
  String get auditLogTimeInvalid => 'Bruk YYYY-MM-DD, eventuelt med HH:MM';

  @override
  String get auditLogTimeAdd => 'Legg til';

  @override
  String repoAccessReplacedTitle(String repo) {
    return '$repo peker nå på et annet arkiv';
  }

  @override
  String repoAccessReplacedBody(String forge) {
    return 'Denne banen peker nå på et annet arkiv på $forge. Koble den til på nytt for å fortsette å bruke den.';
  }

  @override
  String get repoRelink => 'Koble til på nytt';

  @override
  String repoRelinked(String repo) {
    return 'Koblet til $repo på nytt.';
  }

  @override
  String get repoCodeRepoReplaced =>
      'Denne banen peker nå på et annet arkiv. En administrator for arbeidsområdet må koble den til på nytt før den kan brukes.';

  @override
  String repoCodeForgeCannotRead(String forge) {
    return 'Din $forge-konto kan ikke lese dette arkivet.';
  }

  @override
  String repoCodeForgeUnconfirmed(String forge) {
    return 'Kunne ikke bekrefte tilgangen din til $forge. Prøv igjen.';
  }

  @override
  String get repoCodeForgeCannotReadUnnamed =>
      'Kodehosterkontoen din kan ikke lese dette arkivet.';

  @override
  String get repoCodeForgeUnconfirmedUnnamed =>
      'Kunne ikke bekrefte tilgangen din til kodehosteren. Prøv igjen.';

  @override
  String get repoPathHostPath =>
      'Bare serverens eier kan koble til en mappe utenfor dette arbeidsområdets lagring.';

  @override
  String get repoPathMissing =>
      'Det finnes ingenting på den banen på serveren.';

  @override
  String get repoPathDataDir =>
      'Et arkiv kan ikke peke inn i serverens datamappe.';

  @override
  String get repoPathWorkspaceRoot =>
      'Et arkiv kan ikke være arbeidsområdets egen mappe.';

  @override
  String get repoPathOriginMismatch => 'Mappens origin er et annet arkiv.';

  @override
  String repoGrantNeedsSignIn(String forge) {
    return 'Lagret. De må logge inn på $forge før de kan åpne dette arkivet.';
  }

  @override
  String repoGrantCannotRead(String forge) {
    return 'Lagret. Deres $forge-konto kan ikke lese dette arkivet ennå, så det er skjult for dem.';
  }

  @override
  String repoGrantUnconfirmed(String forge) {
    return 'Lagret. Kunne ikke bekrefte deres $forge-tilgang akkurat nå.';
  }

  @override
  String repoLinkAskOwnerToAdd(String repo) {
    return '$repo er ikke koblet i noen av arbeidsområdene dine. Be serverens eier om å legge det til.';
  }

  @override
  String get reposEmptyAskOwner =>
      'Serverens eier legger til arkiver fra serverens mapper.';

  @override
  String get accountEmailUnconfirmedHint =>
      'Bare du har lagt inn denne adressen. Enkel pålogging matcher den ikke før serverens eier bekrefter den.';

  @override
  String get settingsServerPeople => 'Personer';

  @override
  String get settingsServerPeopleDescription =>
      'Alle med en konto på denne serveren, og om e-postadressen deres er bekreftet.';

  @override
  String get serverPeopleLabel => 'Kontoer';

  @override
  String get serverPeopleOwnerOnly =>
      'Bare serverens eier kan se alles kontoer og bekrefte e-postadresser.';

  @override
  String get serverPeopleEmailNotConfirmed => 'E-post ikke bekreftet';

  @override
  String get serverPeopleConfirmEmail => 'Bekreft e-post';

  @override
  String serverPeopleConfirmEmailBody(String email, String name) {
    return 'Bekrefte at $email tilhører $name? Enkel pålogging vil matche denne adressen med kontoen deres.';
  }

  @override
  String serverPeopleEmailConfirmed(String email) {
    return 'Bekreftet $email.';
  }

  @override
  String get runSandboxUnavailableTitle =>
      'Agenter trenger en sandkasse på denne serveren';

  @override
  String get runSandboxUnavailable =>
      'Denne serveren har ingen sandkasse, så bare eieren kan kjøre agenter her. Eieren kan installere sandkassen eller slå av sandkassing for alle.';

  @override
  String get repoPathIssueHostPath =>
      'Denne mappen ligger utenfor arbeidsområdets lagring. Bekreft at denne serveren får bruke den.';

  @override
  String get repoPathIssueHostPathAskOwner =>
      'Denne mappen ligger utenfor arbeidsområdets lagring. Bare serverens eier kan bekrefte den.';

  @override
  String get repoPathIssueMissing =>
      'Det finnes ikke lenger noe på denne banen på serveren. Fjern dette arkivet og legg det til på nytt fra den nåværende mappen.';

  @override
  String get repoPathIssueUnusable =>
      'Denne mappen kan ikke brukes som arkiv. Fjern den og legg til arkivet fra en annen mappe.';

  @override
  String get repoPathConfirm => 'Bekreft';

  @override
  String get repoPathConfirmAll => 'Bekreft alle';

  @override
  String repoPathConfirmAllTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mapper ligger utenfor arbeidsområdets lagring',
      one: '1 mappe ligger utenfor arbeidsområdets lagring',
    );
    return '$_temp0';
  }

  @override
  String get repoPathConfirmAllBody =>
      'Bekreft at denne serveren får bruke dem. Hvert arkiv kontrolleres på nytt med din tilgang.';

  @override
  String repoCodeNeedsSignIn(String provider) {
    return 'Logg inn på $provider for å se dette arkivets kode.';
  }

  @override
  String get repoCodeSignIn => 'Logg inn';

  @override
  String get ideContentSearchFailed => 'Kunne ikke søke i filer';

  @override
  String get ideWorktreeFileUnavailable =>
      'Denne filen er ikke tilgjengelig i dette arbeidstreet.';

  @override
  String get ideChangesLoadFailed => 'Kunne ikke laste endringene';

  @override
  String repoCodeRepoReplacedOn(String forge) {
    return 'Denne banen peker nå på et annet arkiv på $forge. En administrator for arbeidsområdet må koble det til på nytt før det kan brukes.';
  }

  @override
  String get backupRestoreServerOwnerOnly =>
      'Bare serverens eier kan gjenopprette sikkerhetskopier. Du kan fortsatt laste dem ned.';

  @override
  String get terminalReadOnlyBadge => 'Skrivebeskyttet';

  @override
  String get terminalReadOnlyHint =>
      'Du kan se på denne terminalen. Å skrive i den, endre størrelsen på den eller stoppe den krever skrivetilgang til alle arkiver i denne samtalen.';

  @override
  String get environmentOperateNeedsWrite =>
      'Du kan se på dette miljøet. Å starte, stoppe eller starte det på nytt krever skrivetilgang til alle arkiver i denne samtalen.';

  @override
  String get environmentHostApprovalOwner =>
      'Kjører på denne serveren. Godkjenn det for å la det starte.';

  @override
  String get environmentHostApprovalMember =>
      'Kjører på denne serveren. Serverens eier må godkjenne det før det kan starte.';

  @override
  String get environmentHostApprove => 'Godkjenn';

  @override
  String get environmentHostApproveNeedsAdmin =>
      'Godkjenn det som administrator for arbeidsområdet: bare en administrators kopi viser hemmelige verdier, og godkjenning lagrer dem tilbake.';

  @override
  String get environmentHostUnapproved =>
      'Serverens eier har ikke godkjent dette miljøet ennå, så det kan ikke kjøre på denne serveren.';

  @override
  String get environmentHostUnapprovedOwner =>
      'Du har ikke godkjent dette miljøet ennå. Det kjører på denne serveren, så det starter når du godkjenner definisjonen.';

  @override
  String get environmentHostApprovalReview => 'Gjennomgå og godkjenn';

  @override
  String spaceAccessNeedsSignIn(String provider) {
    return 'Logg inn på $provider for å åpne dette området.';
  }

  @override
  String spaceAccessForgeCannotRead(String forge) {
    return 'Din $forge-konto kan ikke lese et arkiv dette området bruker.';
  }

  @override
  String get spaceAccessForgeCannotReadUnnamed =>
      'Kodehosterkontoen din kan ikke lese et arkiv dette området bruker.';

  @override
  String get spaceAccessNoGrant =>
      'Du har ikke lesetilgang til et arkiv dette området bruker. En administrator for arbeidsområdet kan gi den.';

  @override
  String get spaceAccessFailed => 'Dette området kunne ikke åpnes.';

  @override
  String get contextExplorerRefused =>
      'Kontekstoversikten er ikke tilgjengelig i denne økten.';

  @override
  String get repoLinkForgeRemoteRequired =>
      'Et koblet arkiv trenger både en eier og et arkivnavn.';

  @override
  String get repoCodeNoReadGrant =>
      'Du har ikke lesetilgang til dette arkivet. En arbeidsområdeadministrator kan gi den.';

  @override
  String get repoCodeNoWriteGrant =>
      'Du kan lese dette arkivet, men ikke endre det. En arbeidsområdeadministrator kan gi skrivetilgang.';

  @override
  String get repoCodeNoReviewGrant =>
      'Du kan lese dette arkivet, men ikke gjennomgå det. En arbeidsområdeadministrator kan gi gjennomgangstilgang.';

  @override
  String get rigWatchOnlyBadge => 'Kun se';

  @override
  String get rigWatchOnlyHint =>
      'Du kan se på denne maskinen. Å styre den, videresende porter, lime inn i den eller slippe filer på den krever skrivetilgang til alle arkiver i dette området.';

  @override
  String get rigStartNeedsWrite =>
      'Å starte en maskin her krever skrivetilgang til alle arkiver i dette området. En arbeidsområdeadministrator kan gi den.';

  @override
  String get rigViewRefused =>
      'Du kan ikke se denne maskinen. Den tilhører et område du ikke har lesetilgang til.';

  @override
  String get rigPortsWatchOnly =>
      'Å endre disse portene krever skrivetilgang til alle arkiver i dette området.';

  @override
  String get rigHolderOnly =>
      'Bare personen maskinen ble åpnet for, kan styre den. Den bruker personens egne innlogginger.';

  @override
  String get rigHolderOnlyHint =>
      'Du kan se på denne maskinen. Den bruker innloggingene til personen den ble åpnet for, så bare personen kan styre den, videresende porter, lime inn i den eller slippe filer på den.';

  @override
  String get refusalStorageBusy =>
      'Serverens database er opptatt akkurat nå. Prøv igjen om litt.';

  @override
  String get refusalStorageFull =>
      'Serveren er tom for diskplass, så ingenting kan lagres. Serverens eier må frigjøre litt plass.';

  @override
  String get refusalStorageDamaged =>
      'Dataene i dette arbeidsområdet er skadet. Serverens eier må gjenopprette dem fra en sikkerhetskopi.';

  @override
  String get refusalStorageReadOnly =>
      'Dette arbeidsområdet er skrivebeskyttet inntil serverens eier gjenoppretter det fra en sikkerhetskopi, så endringer kan ikke lagres.';

  @override
  String get refusalStorageNewerSchema =>
      'Disse dataene ble skrevet av en nyere versjon av serveren. Oppdater serveren, og prøv igjen.';

  @override
  String get refusalStorageForeignFile =>
      'Serveren fant en databasefil den ikke skrev selv. Serverens eier må sjekke serverens datamappe.';

  @override
  String get refusalWorkspaceDeleted => 'Dette arbeidsområdet ble slettet.';

  @override
  String get refusalIdempotencyInProgress =>
      'Denne forespørselen behandles fortsatt. Vent til den er ferdig, og sjekk deretter resultatet.';

  @override
  String get refusalImportMissingSource =>
      'Det finnes ingen fil på den banen på serveren. Ingenting ble erstattet.';

  @override
  String get refusalImportDamaged =>
      'Filen er skadet, så den kan ikke gjenopprettes. Ingenting ble erstattet.';

  @override
  String get refusalImportChecksumMismatch =>
      'Filen stemmer ikke med kontrollsummen sikkerhetskopien registrerte, så den kan ha blitt endret eller skadet. Ingenting ble erstattet.';

  @override
  String get refusalImportNewerSchema =>
      'Filen ble skrevet av en nyere versjon av serveren. Oppdater serveren for å gjenopprette den. Ingenting ble erstattet.';

  @override
  String get refusalImportForeignFile =>
      'Filen er ikke en database for arbeidsområder. Ingenting ble erstattet.';

  @override
  String get refusalImportSchemaMismatch =>
      'Filen kunne ikke oppdateres til denne serverens format. Ingenting ble erstattet.';

  @override
  String get refusalImportRouteConflict =>
      'Filen inneholder lenker som hører til et annet arbeidsområde på denne serveren, og gjenoppretting ville overta dem. Ingenting ble erstattet.';

  @override
  String get workspaceReadOnlyBannerTitle =>
      'Dette arbeidsområdet er skrivebeskyttet';

  @override
  String get workspaceReadOnlyBannerBody =>
      'Dataene feilet en integritetssjekk, så endringer kan ikke lagres. Alt kan fortsatt leses. Serverens eier kan gjenopprette det fra en sikkerhetskopi.';

  @override
  String get workspaceReadOnlyBannerOwnerBody =>
      'Dataene feilet en integritetssjekk, så endringer kan ikke lagres. Alt kan fortsatt leses. Gjenopprett fra en sikkerhetskopi for å gjøre det skrivbart igjen.';

  @override
  String get workspaceReadOnlyBannerAction => 'Åpne sikkerhetskopier';

  @override
  String get serverNoticesLabel => 'Krever din oppmerksomhet';

  @override
  String get serverNoticeReadOnlyStatus => 'Skrivebeskyttet';

  @override
  String serverNoticeSince(String time) {
    return 'Siden $time';
  }

  @override
  String get serverNoticeReadOnlyBody =>
      'Databasen feilet en integritetssjekk, så den tillater bare lesing og avviser alle endringer. Gjenopprett den fra en sikkerhetskopi i listene under; den siste gode kopien beholdes til du gjør det.';

  @override
  String get serverNoticeDetails => 'Detaljer';

  @override
  String get backupSnapshotUnverified => 'Ikke verifisert';

  @override
  String get backupSnapshotUnverifiedNote =>
      'Dette øyeblikksbildet kan ikke verifiseres. Det ble aldri fullført, eller det ble tatt før øyeblikksbilder registrerte kontrollsummer, så det kan ikke gjenopprette hele installasjonen. Arbeidsområdefilene det inneholder kan likevel gjenopprettes én for én.';

  @override
  String get backupSnapshotLastGoodCopy => 'Siste gode kopi';

  @override
  String get backupSnapshotLastGoodCopyNote =>
      'Beholdes fordi den inneholder den siste gode kopien av et skadet arbeidsområde. Opprydding rører den ikke før det arbeidsområdet er gjenopprettet.';

  @override
  String get backupDeleteLastGoodCopyDescription =>
      'Dette er den siste gode kopien av et skadet arbeidsområde. Sletter du den, finnes det ingenting igjen å gjenopprette arbeidsområdet fra.';

  @override
  String backupRestoreHeldBack(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count tillatelser ble holdt tilbake til gjennomgang. De står øverst på denne siden.',
      one:
          '1 tillatelse ble holdt tilbake til gjennomgang. Den står øverst på denne siden.',
    );
    return '$_temp0';
  }

  @override
  String get importHoldsLabel => 'Holdt tilbake fra gjenopprettede kopier';

  @override
  String get importHoldsExplainer =>
      'En gjenopprettet kopi kan ikke gi noe på denne serveren på egen hånd. Disse tillatelsene fulgte med: godta en for å gi den på nytt, eller avvis den for å fjerne den.';

  @override
  String importHoldPolicyAllow(String action) {
    return 'Agenter kan gjøre dette uten godkjenning: $action';
  }

  @override
  String importHoldPolicyPrompt(String action) {
    return 'Agenter kan gjøre dette når en person godkjenner det: $action';
  }

  @override
  String importHoldCommand(String command) {
    return 'Kjør kommandoer som starter med $command';
  }

  @override
  String get importHoldScopeWorkspace => 'Overalt i dette arbeidsområdet';

  @override
  String importHoldScopeSpace(String space) {
    return 'I området $space';
  }

  @override
  String importHoldScopeAgent(String agent) {
    return 'For agenten $agent';
  }

  @override
  String importHoldSandboxExec(String path) {
    return 'Sandkasser kan kjøre $path';
  }

  @override
  String importHoldRepoWrite(String person, String repo) {
    return '$person kan endre $repo';
  }

  @override
  String importHoldRepoReview(String person, String repo) {
    return '$person kan gjennomgå pull requests i $repo';
  }

  @override
  String importHoldRepoOther(String person, String repo, String level) {
    return '$person får $level-tilgang til $repo';
  }

  @override
  String importHoldMemberRole(String person, String role) {
    return '$person får rollen $role';
  }

  @override
  String importHoldInvite(String role) {
    return 'En åpen invitasjon til å bli med med rollen $role';
  }

  @override
  String importHoldInviteWithRepos(int count, String role) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'En åpen invitasjon til å bli med med rollen $role og gjennomgangs- eller skrivetilgang til $count arkiver',
      one:
          'En åpen invitasjon til å bli med med rollen $role og gjennomgangs- eller skrivetilgang til 1 arkiv',
    );
    return '$_temp0';
  }

  @override
  String get importHoldUnknown =>
      'En tillatelse denne versjonen av appen ikke kan beskrive';

  @override
  String importHoldRestoredAt(String time) {
    return 'Gjenopprettet $time';
  }

  @override
  String get importHoldAccept => 'Godta';

  @override
  String get importHoldDismiss => 'Avvis';

  @override
  String get importHoldAcceptTitle => 'Gi denne tillatelsen?';

  @override
  String importHoldAcceptBody(String permission) {
    return '$permission\n\nGodtar du, gis dette på serveren med én gang.';
  }

  @override
  String get importHoldAccepted => 'Tillatelse gitt.';

  @override
  String get importHoldNotApplied =>
      'Ingenting ble gitt: den det gjaldt, finnes ikke lenger i dette arbeidsområdet.';

  @override
  String get mcpWorkspaceServers => 'MCP-servere for arbeidsområdet';

  @override
  String get mcpWorkspaceServersDescription =>
      'Hver agentkjøring i dette arbeidsområdet får verktøyene fra disse serverne, i Claude Code og i den innebygde harnessen. Control Center kobler til hver server og sender verktøyene videre.';

  @override
  String get mcpWorkspaceServersAdminsOnly =>
      'Bare administratorer i dette arbeidsområdet kan se og endre MCP-serverne for arbeidsområdet.';

  @override
  String get mcpWorkspaceServersUnavailable =>
      'MCP-servere for arbeidsområdet er ikke tilgjengelige på serveren du er koblet til.';

  @override
  String get mcpWorkspaceServersEmpty =>
      'Ingen MCP-servere for arbeidsområdet ennå';

  @override
  String get mcpWorkspaceServersEmptyDescription =>
      'Legg til en server for å gi verktøyene til hver agentkjøring i dette arbeidsområdet.';

  @override
  String get mcpAddServer => 'Legg til server';

  @override
  String get mcpStatusAwaitingApproval => 'Venter på godkjenning';

  @override
  String get mcpPublicAddressesOnly => 'Bare offentlige adresser';

  @override
  String get mcpApproveServer => 'Godkjenn';

  @override
  String get mcpApprovalStdioOwner =>
      'Denne serveren kjører en kommando på serververtens maskin, som serverens bruker. Den starter ikke før du godkjenner den.';

  @override
  String get mcpApprovalStdioMember =>
      'Denne serveren kjører en kommando på serververtens maskin, så den starter ikke før serverens eier godkjenner den.';

  @override
  String get mcpApprovalRemoteOwner =>
      'Denne serveren kan bare nå offentlige adresser. Godkjenn den for at den også skal nå vertens private nettverk, for eksempel localhost og det lokale nettverket.';

  @override
  String get mcpApprovalRemoteMember =>
      'Denne serveren kan bare nå offentlige adresser før serverens eier godkjenner den.';

  @override
  String get mcpServersSettingsSubtitle =>
      'Den innebygde MCP-serveren, og MCP-serverne som verktøyene til agentkjøringer i dette arbeidsområdet hentes fra.';

  @override
  String get mcpPersonalServers => 'Dine MCP-servere';

  @override
  String get mcpPersonalServersDescription =>
      'Bare du ser disse serverne, og bare agentkjøringene du starter i dette arbeidsområdet får verktøyene deres.';

  @override
  String get mcpPersonalServersUnavailable =>
      'Dine egne MCP-servere er ikke tilgjengelige på serveren du er koblet til.';

  @override
  String get mcpPersonalServersEmpty => 'Ingen egne MCP-servere ennå';

  @override
  String get mcpPersonalServersEmptyDescription =>
      'Legg til en server for å gi kjøringene du starter i dette arbeidsområdet verktøyene sine.';

  @override
  String get mcpServerEditorPersonalOwner =>
      'Bare kjøringene du starter i dette arbeidsområdet bruker den. Som serverens eier godkjenner lagring den.';

  @override
  String get mcpServerEditorPersonalMember =>
      'Bare kjøringene du starter i dette arbeidsområdet bruker den. Den kan bare nå offentlige adresser.';

  @override
  String get mcpServerSignInNeeded =>
      'Logg inn for å bruke verktøyene til denne serveren.';

  @override
  String get mcpServerSignIn => 'Logg inn';

  @override
  String mcpServerSignInTitle(String name) {
    return 'Logg inn på $name';
  }

  @override
  String mcpServerSignInWrongCode(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count forsøk igjen.',
      one: '1 forsøk igjen.',
    );
    return 'Det er ikke koden nettleseren viste. $_temp0';
  }

  @override
  String get mcpServerSignInEnded =>
      'Det tok for lang tid, ble avvist, eller det ble oppgitt for mange feil koder. Start på nytt for å få en ny innloggingsside.';

  @override
  String get mcpServerSignInStartAgain => 'Start på nytt';

  @override
  String mcpServerSignedIn(String name) {
    return 'Logget inn på $name.';
  }

  @override
  String get mcpRemoveServer => 'Fjern server';

  @override
  String mcpRemoveServerTitle(String name) {
    return 'Fjerne $name?';
  }

  @override
  String get mcpRemoveServerBody =>
      'Agentkjøringer mister verktøyene til denne serveren, og de lagrede hemmelige verdiene slettes.';

  @override
  String mcpServerEnabledToggle(String name) {
    return 'Slå $name av eller på';
  }

  @override
  String get mcpServerEditorAddTitle => 'Legg til MCP-server';

  @override
  String mcpServerEditorEditTitle(String name) {
    return 'Rediger $name';
  }

  @override
  String get mcpServerNameHelper =>
      'Bokstaver, siffer, bindestreker og understreker. Agenter ser verktøyene under dette navnet.';

  @override
  String get mcpServerNameInvalid =>
      'Bruk opptil 24 bokstaver, siffer, bindestreker eller understreker, og start med en bokstav eller et siffer.';

  @override
  String get mcpServerNameTaken =>
      'En annen server her har allerede dette navnet.';

  @override
  String get mcpServerTransportLabel => 'Transportmåte';

  @override
  String get mcpServerTransportStdio => 'Kommando';

  @override
  String get mcpServerTransportHttp => 'HTTP';

  @override
  String get mcpServerTransportSse => 'SSE';

  @override
  String get mcpServerCommandLabel => 'Kommando';

  @override
  String get mcpServerCommandRequired =>
      'Skriv inn kommandoen som skal kjøres.';

  @override
  String get mcpServerArgsLabel => 'Argumenter';

  @override
  String get mcpServerArgsHelper => 'Ett argument per linje.';

  @override
  String get mcpServerUrlLabel => 'URL';

  @override
  String get mcpServerUrlInvalid =>
      'Skriv inn en http- eller https-URL uten brukernavn, passord eller #fragment.';

  @override
  String get mcpServerEnvLabel => 'Miljøvariabler';

  @override
  String get mcpServerHeadersLabel => 'Overskrifter';

  @override
  String get mcpServerOauthClientTitle => 'OAuth-klient';

  @override
  String get mcpServerOauthClientDescription =>
      'Bare for en server som bare logger inn klienter som er registrert på forhånd. La feltet stå tomt, så registrerer Control Center seg selv.';

  @override
  String get mcpServerOauthClientSecretStored =>
      'En hemmelighet er lagret. Skriv inn en ny for å erstatte den.';

  @override
  String get mcpServerOauthClientInvalid =>
      'Skriv inn en client id uten mellomrom. En client secret krever en client id.';

  @override
  String get mcpServerRegistrationRefused =>
      'Denne serveren logger bare inn klienter som er registrert på forhånd. Rediger serveren og skriv inn en OAuth client id.';

  @override
  String get mcpServerSecretsDescription =>
      'Verdiene lagres som hemmeligheter og vises aldri igjen.';

  @override
  String get mcpServerHeadersExample =>
      'For eksempel en Authorization-overskrift med et bearer-token.';

  @override
  String get mcpServerEnvAdd => 'Legg til variabel';

  @override
  String get mcpServerHeaderAdd => 'Legg til overskrift';

  @override
  String get mcpServerSecretValueHint => 'Verdi';

  @override
  String get mcpServerSecretNewValueHint => 'Ny verdi';

  @override
  String get mcpServerSecretReplace => 'Erstatt verdi';

  @override
  String get mcpServerSecretUndo => 'Angre';

  @override
  String get mcpServerSecretRemovedOnSave => 'Fjernes ved lagring';

  @override
  String mcpServerEnvNameInvalid(String name) {
    return '$name er ikke et gyldig variabelnavn. Bruk bokstaver, siffer og understreker, og ikke start med et siffer.';
  }

  @override
  String mcpServerHeaderNameInvalid(String name) {
    return '$name kan ikke settes. Bruk et gyldig overskriftsnavn som tilkoblingen ikke håndterer selv.';
  }

  @override
  String get mcpServerTransportDropsValues =>
      'Endring av transport fjerner de lagrede verdiene.';

  @override
  String get mcpServerEnabledDescription =>
      'Når den er av, startes ikke serveren, og agenter ser ikke verktøyene.';

  @override
  String get mcpServerEditorStdioMember =>
      'Den kjører på serververtens maskin, så den starter ikke før serverens eier godkjenner den. Endring av oppstartsmåten krever ny godkjenning.';

  @override
  String get mcpServerEditorRemoteMember =>
      'Den når bare offentlige adresser før serverens eier godkjenner den. Endring av tilkoblingen krever ny godkjenning.';

  @override
  String get mcpServerEditorStdioOwner =>
      'Den kjører på serververtens maskin som serverens bruker. Lagring godkjenner den.';

  @override
  String get mcpServerEditorRemoteOwner =>
      'Lagring godkjenner at den også kan nå vertens private nettverk.';

  @override
  String get mcpServerRefusedInvalid =>
      'Control Center kunne ikke lagre denne serveren. Sjekk innstillingene og prøv igjen.';

  @override
  String get mcpServerNotFound =>
      'Denne serveren finnes ikke lenger. Noen kan ha fjernet den.';

  @override
  String get scriptToolCalls => 'Verktøykall';

  @override
  String scriptCallCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kall',
      one: '1 kall',
    );
    return '$_temp0';
  }

  @override
  String scriptCallsRunning(int count) {
    return '$count kjører';
  }

  @override
  String scriptCallsOk(int count) {
    return '$count ok';
  }

  @override
  String scriptCallsFailed(int count) {
    return '$count mislyktes';
  }

  @override
  String scriptCallsDenied(int count) {
    return '$count nektet';
  }

  @override
  String scriptCallsCancelled(int count) {
    return '$count avbrutt';
  }

  @override
  String scriptCallsQueued(int count) {
    return '$count i kø';
  }

  @override
  String scriptCallsSkipped(int count) {
    return '$count hoppet over';
  }

  @override
  String get scriptStepQueued => 'I kø';

  @override
  String get scriptStepSkipped => 'Hoppet over';

  @override
  String get scriptGroupLoop => 'Løkke';

  @override
  String get scriptGroupEach => 'For hver';

  @override
  String get scriptGroupParallel => 'Parallelt';

  @override
  String get scriptGroupFunction => 'Funksjon';

  @override
  String scriptCallsHidden(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Vis $count kall til',
      one: 'Vis 1 kall til',
    );
    return '$_temp0';
  }

  @override
  String get scriptCallsUnplaced => 'Kall som ikke er plassert i skriptet';

  @override
  String get scriptToolComputed => 'Verktøy';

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
      other: '$count linjer',
      one: '1 linje',
    );
    return '$_temp0';
  }

  @override
  String get scriptStateRunning => 'Kjører';

  @override
  String get scriptStateCompleted => 'Fullført';

  @override
  String get scriptStateFailed => 'Mislyktes';

  @override
  String get scriptStateTimedOut => 'Tidsavbrudd';

  @override
  String get scriptStateCancelled => 'Avbrutt';

  @override
  String get scriptStateMemoryExceeded => 'Tom for minne';

  @override
  String get scriptStateOutputExceeded => 'For mye utdata';

  @override
  String get scriptStateSandboxError => 'Feil i sandkassen';

  @override
  String get scriptStateRefused => 'Avvist';

  @override
  String get transcriptToolDenied => 'Nektet';

  @override
  String get transcriptStatusRunningScript => 'Kjører et skript…';

  @override
  String get scriptOriginLine => 'Fra et skript agenten kjører';

  @override
  String get scriptOriginShow => 'Vis skript';

  @override
  String get codeModeTitle => 'Kodemodus';

  @override
  String get codeModeSubtitle =>
      'Agenter kan skrive et kort skript som kaller verktøyene deres i stedet for å kalle dem én om gangen.';

  @override
  String get codeModeUnavailable => 'Utilgjengelig';

  @override
  String codeModeUnavailableNote(String reason) {
    return 'Denne serveren kan ikke kjøre skript, så agenter her kaller verktøyene sine én om gangen. Serveren sier: $reason';
  }

  @override
  String get codeModeNoReason => 'ingen grunn ble oppgitt.';

  @override
  String get codeModeViewExecutions => 'Vis kodekjøringer';

  @override
  String get codeModeLimitsLabel => 'Grenser';

  @override
  String get codeModeLimitsSubtitle =>
      'Hvor lenge og hvor langt ett skript kan gå. Standardverdiene passer for de fleste arbeidsområder.';

  @override
  String get codeModeLimitsDisclosure => 'Juster grenser';

  @override
  String get codeModeLimitsAtDefaults => 'Standard';

  @override
  String codeModeLimitsChangedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count endret',
      one: '1 endret',
    );
    return '$_temp0';
  }

  @override
  String get codeModeLimitsUseDefaults => 'Bruk standardverdier';

  @override
  String get codeModeLimitWallClock => 'Tid per skript';

  @override
  String get codeModeLimitWallClockHelp =>
      'Tid brukt på å vente på en person teller ikke med.';

  @override
  String get codeModeLimitCpu => 'Prosessortid';

  @override
  String get codeModeLimitCpuHelp => 'Tid skriptet selv bruker på beregninger.';

  @override
  String get codeModeLimitHeap => 'Minne';

  @override
  String get codeModeLimitHeapHelp =>
      'Minne skriptet kan bruke mens det kjører.';

  @override
  String get codeModeLimitNestedCalls => 'Verktøykall per skript';

  @override
  String get codeModeLimitNestedCallsHelp =>
      'Kall over denne grensen avvises, og skriptet får vite hvorfor.';

  @override
  String get codeModeLimitInFlight => 'Kall samtidig';

  @override
  String get codeModeLimitInFlightHelp =>
      'Kall et skript kan ha i gang samtidig.';

  @override
  String get codeModeLimitOutputTokens => 'Utdata agenten leser';

  @override
  String get codeModeLimitOutputTokensHelp =>
      'Lengre utdata kortes ned; agenten kan lese resten på forespørsel.';

  @override
  String codeModeLimitRange(String defaultValue, String min, String max) {
    return 'Standard $defaultValue. Fra $min til $max.';
  }

  @override
  String codeModeLimitOutOfRange(String min, String max) {
    return 'Skriv inn et heltall fra $min til $max.';
  }

  @override
  String get codeModeSuffixSeconds => 's';

  @override
  String get codeModeSuffixMebibytes => 'MiB';

  @override
  String get codeModeSuffixCalls => 'kall';

  @override
  String get codeModeSuffixTokens => 'tokens';

  @override
  String codeModeServerCap(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Denne serveren kjører maks $count skript om gangen, på tvers av alle arbeidsområder.',
      one:
          'Denne serveren kjører maks 1 skript om gangen, på tvers av alle arbeidsområder.',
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
      'Serveren kjenner ikke igjen en av disse grensene.';

  @override
  String get codeModeRefusedLimitOutOfRange =>
      'En av disse grensene er utenfor det serveren tillater.';

  @override
  String get codeModeRefusedUnknownSetting =>
      'Serveren kjente ikke igjen innstillingen.';

  @override
  String get runsPageTitle => 'Kjøringer';

  @override
  String get runsPageSubtitle =>
      'Alle agentkjøringer i dette arbeidsområdet, nyeste først: hva de kjørte på, hvordan de endte, og loggene deres.';

  @override
  String get runsFilterSpace => 'Område';

  @override
  String get runsFilterConversation => 'Samtale';

  @override
  String get runsFilterRole => 'Rolle';

  @override
  String runsFilterChildrenOf(String title) {
    return 'Underordnede samtaler til $title';
  }

  @override
  String get runsFilterModel => 'Modell';

  @override
  String get runsFilterStatus => 'Status';

  @override
  String get runsFilterEndReason => 'Hvordan den endte';

  @override
  String get runsFilterAll => 'Alle';

  @override
  String get runsFilterClear => 'Fjern filtre';

  @override
  String get runsEmpty => 'Ingen kjøringer samsvarer';

  @override
  String get runsEmptyDescription =>
      'Kjøringer vises her så snart en agent begynner å jobbe.';

  @override
  String get runsLoadOlder => 'Last eldre kjøringer';

  @override
  String get runsAllLoaded => 'Ingen eldre kjøringer';

  @override
  String runsLoadOlderFailed(String reason) {
    return 'Eldre kjøringer kunne ikke lastes: $reason';
  }

  @override
  String runsRowLabel(String conversation, String status, String started) {
    return 'Kjøring i $conversation, $status, startet $started';
  }

  @override
  String get runsDurationRunning => 'Kjører';

  @override
  String get runEndCompleted => 'Fullført';

  @override
  String get runEndError => 'Mislyktes';

  @override
  String get runEndStoppedByUser => 'Stoppet av en person';

  @override
  String get runEndBudget => 'Budsjettet er brukt opp';

  @override
  String get runEndSilence => 'Ble stille';

  @override
  String get runEndUsageLimit => 'Bruksgrense';

  @override
  String get runEndServerStopped => 'Server stoppet';

  @override
  String get runEndArchived => 'Stoppet: samtalen ble arkivert';

  @override
  String get runDetailBack => 'Alle kjøringer';

  @override
  String get runDetailNotFound => 'Denne kjøringen er ikke tilgjengelig';

  @override
  String get runDetailStarted => 'Startet';

  @override
  String get runDetailEnded => 'Avsluttet';

  @override
  String get runDetailDuration => 'Varighet';

  @override
  String get runDetailModel => 'Modell';

  @override
  String get runDetailEndReason => 'Hvordan den endte';

  @override
  String get runDetailConversation => 'Samtale';

  @override
  String get runDetailOpenConversation => 'Åpne samtale';

  @override
  String get runDetailError => 'Feil';

  @override
  String get runDetailSummary => 'Sammendrag';

  @override
  String get runDetailParent => 'Startet av';

  @override
  String get runDetailChildren => 'Kjøringer den startet';

  @override
  String get runDetailTranscript => 'Transkript';

  @override
  String get runDetailRawLog => 'Rålogg';

  @override
  String get runDetailLogPath => 'Loggfil';

  @override
  String get runDetailCopyLogPath => 'Kopier loggsti';

  @override
  String get runDetailNoLog => 'Denne kjøringen skrev ingen logg';

  @override
  String get runDetailLogTrimmed => 'Eldre linjer ble kuttet av serveren';

  @override
  String get runDetailLogFailed => 'Loggen kunne ikke leses';

  @override
  String get runDetailRecord => 'Kjøring';

  @override
  String get agentsPanelViewLogs => 'Vis logger';

  @override
  String get observabilityRunsButton => 'Kjøringer';

  @override
  String get paletteRuns => 'Agentkjøringer';

  @override
  String get codeExecutionsTitle => 'Kodekjøringer';

  @override
  String get codeExecutionsSubtitle =>
      'Skript agenter kjørte i dette arbeidsområdet, med alle verktøykallene de gjorde.';

  @override
  String get codeExecutionsEmpty => 'Ingen skript har kjørt her ennå.';

  @override
  String get codeExecutionsEmptyFiltered =>
      'Ingen skript samsvarer med disse filtrene.';

  @override
  String get codeExecutionsStatusFilter => 'Utfall';

  @override
  String get codeExecutionsAllOutcomes => 'Alle utfall';

  @override
  String codeExecutionsOutcomeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count utfall',
      one: '1 utfall',
    );
    return '$_temp0';
  }

  @override
  String get codeExecutionsScopeRun => 'Skript fra én kjøring';

  @override
  String get codeExecutionsScopeConversation => 'Skript fra én samtale';

  @override
  String get codeExecutionsShowAll => 'Vis alle';

  @override
  String get codeExecutionUntitled => 'Skript uten navn';

  @override
  String get codeExecutionRecord => 'Opptak';

  @override
  String get codeExecutionBackToList => 'Tilbake til kodekjøringer';

  @override
  String get codeExecutionNotFound =>
      'Denne kodekjøringen finnes ikke i dette arbeidsområdet. Den kan ha blitt fjernet sammen med kjøringen.';

  @override
  String get codeExecutionRefusedSpace =>
      'Dette skriptet kjørte i et område du ikke kan åpne, så opptaket forblir skjult.';

  @override
  String get codeExecutionOpenRecord => 'Åpne opptak';

  @override
  String get codeExecutionFactStarted => 'Startet';

  @override
  String get codeExecutionFactDuration => 'Tok';

  @override
  String get codeExecutionFactCalls => 'Verktøykall';

  @override
  String get codeExecutionFactSurface => 'Kjørt gjennom';

  @override
  String get codeExecutionSurfaceHarness => 'Innebygd agent';

  @override
  String get codeExecutionSurfaceMcp => 'Ekstern agent';

  @override
  String get codeExecutionFactCpu => 'Prosessortid';

  @override
  String get codeExecutionFactMemory => 'Maksimalt minne';

  @override
  String get codeExecutionOpenConversation => 'Åpne samtale';

  @override
  String get codeExecutionRunScripts => 'Skript i denne kjøringen';

  @override
  String get codeExecutionScript => 'Skript';

  @override
  String get codeExecutionConsole => 'Konsoll';

  @override
  String get codeExecutionOutputTruncated =>
      'Utdataene ble kuttet for å passe det som lagres.';

  @override
  String get codeExecutionNoPayload =>
      'Skriptet og utdataene lagres ikke lenger.';

  @override
  String codeExecutionCallsHeading(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count verktøykall',
      one: '1 verktøykall',
      zero: 'Verktøykall',
    );
    return '$_temp0';
  }

  @override
  String get codeExecutionNoCalls => 'Skriptet kalte ingen verktøy.';

  @override
  String get codeExecutionCallCompleted => 'Fullført';

  @override
  String get codeExecutionCallFailed => 'Mislyktes';

  @override
  String get codeExecutionCallDenied => 'Nektet';

  @override
  String get codeExecutionCallCancelled => 'Avbrutt';

  @override
  String get codeExecutionCallTimedOut => 'Tidsavbrudd';

  @override
  String get codeExecutionCallUnknownTool => 'Ukjent verktøy';

  @override
  String get codeExecutionCallInvalidArgs => 'Ugyldige argumenter';

  @override
  String get codeExecutionGateAllowed => 'Tillatt';

  @override
  String get codeExecutionGateApproved => 'Godkjent av en person';

  @override
  String get codeExecutionGateDenied => 'Nektet';

  @override
  String get codeExecutionGateNotReached => 'Ikke sjekket';

  @override
  String codeExecutionCallWaited(String duration) {
    return 'Ventet $duration på en person';
  }

  @override
  String get codeExecutionCallArguments => 'Argumenter';

  @override
  String get codeExecutionCallResult => 'Resultat';

  @override
  String codeExecutionCallResultSize(String size) {
    return 'Returnerte $size';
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
      'Skriptet kastet en feil, og ingenting fanget den opp.';

  @override
  String codeExecutionEndedScriptErrorNamed(String name) {
    return 'Skriptet kastet $name, og ingenting fanget den opp.';
  }

  @override
  String get codeExecutionEndedStalled =>
      'Skriptet ventet på noe som aldri kunne bli ferdig.';

  @override
  String get codeExecutionEndedCpu => 'Skriptet brukte opp prosessortiden sin.';

  @override
  String get codeExecutionEndedHeap => 'Skriptet nådde minnegrensen sin.';

  @override
  String get codeExecutionEndedOutput =>
      'Skriptet skrev mer utdata enn det er tillatt.';

  @override
  String get codeExecutionEndedDeadline => 'Skriptet gikk tom for tid.';

  @override
  String get codeExecutionEndedCancelled =>
      'Skriptet ble avbrutt før det var ferdig.';

  @override
  String get codeExecutionEndedShutdown =>
      'Serveren ble slått av mens skriptet kjørte.';

  @override
  String get codeExecutionEndedServerStopped =>
      'Serveren stoppet mens skriptet kjørte. Registreringen ble lukket da serveren startet igjen.';

  @override
  String get codeExecutionEndedInternal =>
      'Programmet som kjører skript feilet på egen hånd.';

  @override
  String get codeExecutionEndedStart =>
      'Programmet som kjører skript kunne ikke starte.';

  @override
  String get codeExecutionEndedLockdown =>
      'Programmet som kjører skript kunne ikke låse seg selv, så skriptet ble ikke kjørt.';

  @override
  String get codeExecutionEndedExited =>
      'Programmet som kjører skript stoppet før skriptet var ferdig.';

  @override
  String get codeExecutionEndedRunnerBrokeRules =>
      'Programmet som kjører skript brøt reglene det kjører under, og ble stoppet.';

  @override
  String get codeExecutionEndedUnresponsive =>
      'Programmet som kjører skript sluttet å svare og ble stoppet.';

  @override
  String get codeExecutionEndedHostError =>
      'Serveren feilet mens skriptet kjørte.';

  @override
  String get codeExecutionRunningNote =>
      'Kjører fortsatt. Verktøykallene vises her etter hvert som de blir ferdige, og utfallet når skriptet avsluttes.';

  @override
  String codeModeServerWorkspaceShare(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Skriptene i ett arbeidsområde bruker høyst $count av dem.',
      one: 'Skriptene i ett arbeidsområde bruker høyst 1 av dem.',
    );
    return '$_temp0';
  }

  @override
  String get wakeOriginGoal => 'Mål';

  @override
  String get wakeOriginGoalCheck => 'Målsjekk';

  @override
  String get wakeOriginGoalReview => 'Målgjennomgang';

  @override
  String get wakeOriginSchedule => 'Tidsplan';

  @override
  String get wakeOriginWatch => 'Overvåking';

  @override
  String wakeOriginReplyFrom(String source, String agent) {
    String _temp0 = intl.Intl.selectLogic(source, {
      'parent': 'Svar fra overordnet samtale',
      'other': 'Svar fra $agent',
    });
    return '$_temp0';
  }

  @override
  String get wakeOriginReply => 'Svar';

  @override
  String wakeOriginMessageFrom(String source, String agent) {
    String _temp0 = intl.Intl.selectLogic(source, {
      'parent': 'Melding fra overordnet samtale',
      'other': 'Melding fra $agent',
    });
    return '$_temp0';
  }

  @override
  String get wakeOriginMessage => 'Melding';

  @override
  String wakeOriginWorkFinishedBy(String source, String agent) {
    String _temp0 = intl.Intl.selectLogic(source, {
      'parent': 'Ferdig arbeid fra overordnet samtale',
      'other': 'Ferdig arbeid fra $agent',
    });
    return '$_temp0';
  }

  @override
  String get wakeOriginWorkFinished => 'Ferdig arbeid';

  @override
  String get wakeOriginLimitReset => 'Bruksgrense nullstilt';

  @override
  String get wakeOriginRecovery => 'Gjenoppretting';

  @override
  String get wakeOriginAssignment => 'Oppgave tildelt';

  @override
  String get wakeOriginPipelineStep => 'Pipeline-steg';

  @override
  String get wakeOriginImprovementReview => 'Gjennomgang av forbedringer';

  @override
  String get wakeKindStopped =>
      'Holdt tilbake fordi en person stoppet kjøringen.';

  @override
  String get wakeKindAttempts => 'Levering mislyktes tre ganger.';

  @override
  String get wakeKindAgentDeleted => 'Samtalen finnes ikke lenger.';

  @override
  String get wakeKindAgentNotDispatchable =>
      'Den underordnede samtalen ble lukket.';

  @override
  String get wakeKindConversationArchived => 'Samtalen er arkivert.';

  @override
  String get wakeKindPersonRemoved =>
      'Personen den handler for, har forlatt arbeidsområdet.';

  @override
  String get wakeKindBudgetBlocked => 'Et budsjett blokkerer en kjøring.';

  @override
  String get wakeKindTakeOver => 'En person har overtatt worktree.';

  @override
  String get wakeKindRateCapConversation =>
      'Denne samtalen startet 30 kjøringer fra vekkinger den siste timen.';

  @override
  String get wakeKindRateCapWorkspace =>
      'Dette arbeidsområdet startet 300 kjøringer fra vekkinger den siste timen.';

  @override
  String get wakeKindLiveRunNoInput =>
      'Agentens aktive kjøring her tar ikke imot input.';

  @override
  String get wakeKindLiveRunOtherOptions =>
      'Agentens aktive kjøring her kjører annerledes, så denne starter sin egen kjøring etterpå.';

  @override
  String get wakeKindLiveRunOtherPerson =>
      'Agentens aktive kjøring her handler for en annen person, så denne starter sin egen kjøring etterpå.';

  @override
  String get wakeKindDispatchRefused => 'Kjøringen kunne ikke starte.';

  @override
  String get wakeKindSandboxUnavailable =>
      'Ingen sandkasse er tilgjengelig for en skrivebeskyttet kjøring.';

  @override
  String get wakeKindReadOnlyUnavailable =>
      'Denne agentens backend kan ikke holde en kjøring skrivebeskyttet.';

  @override
  String get wakeKindServerStopped =>
      'En omstart av serveren stoppet kjøringen.';

  @override
  String get wakeKindServerRestarted =>
      'Serveren startet på nytt under en persons kjøring.';

  @override
  String get wakeKindGuardFailed => 'En sjekk før levering mislyktes.';

  @override
  String get wakeKindLimit =>
      'Venter på at leverandørens bruksgrense skal nullstilles.';

  @override
  String get wakeKindLimitRunLive =>
      'Venter på at kjøringen ved bruksgrensen skal avsluttes.';

  @override
  String get wakeKindWakeMissed => 'Gikk glipp av mens serveren var nede.';

  @override
  String get wakeKindPipelineRunEnded => 'Pipeline-kjøringen ble avsluttet.';

  @override
  String get wakeKindGoalEnded => 'Målet ble avsluttet.';

  @override
  String get wakeKindGoalBudgetExhausted => 'Målet brukte opp budsjettet sitt.';

  @override
  String get wakeKindGoalReviewStale =>
      'Målet endret seg etter at denne gjennomgangen ble bedt om.';

  @override
  String get wakeKindGoalPaused => 'Målet er pauset.';

  @override
  String get wakeKindGoalHeld => 'Målet er holdt tilbake.';

  @override
  String get wakeKindGoalStopped => 'Målet ble stoppet.';

  @override
  String get wakeKindAskSettled =>
      'Spørsmålet den svarer på, er allerede avgjort.';

  @override
  String get wakeKindRuleEnded => 'Tidsplanen ble avsluttet.';

  @override
  String get wakeKindUnknown => 'Av en grunn denne versjonen ikke kjenner:';

  @override
  String wakeStripHeader(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count vekkinger venter',
      one: '1 vekking venter',
    );
    return '$_temp0';
  }

  @override
  String wakeStripDue(String time) {
    return 'Forfaller $time';
  }

  @override
  String get wakeStripDueNow => 'Forfaller nå';

  @override
  String get wakeStripHeld => 'Holdt tilbake';

  @override
  String wakeStripExpires(String time) {
    return 'Utløper $time';
  }

  @override
  String wakeStripAttempt(int attempt) {
    return 'Forsøk $attempt';
  }

  @override
  String get wakeStripCancel => 'Avbryt vekking';

  @override
  String get wakeStripDeliverNow => 'Lever nå';

  @override
  String get wakeStripResume => 'Fortsett';

  @override
  String get wakeStripDismiss => 'Avvis';

  @override
  String get wakeStripResumeAll => 'Fortsett alle';

  @override
  String get wakeStripResumeOnlyTheirs =>
      'Bare personen kjøringen tilhører, kan fortsette den.';

  @override
  String get wakeReceiptStarted => 'Startet en kjøring.';

  @override
  String get wakeReceiptPushed => 'Overlevert til den aktive kjøringen.';

  @override
  String wakeReceiptWaiting(String reason) {
    return 'Venter fortsatt. $reason';
  }

  @override
  String wakeReceiptSkipped(String reason) {
    return 'Ikke levert. $reason';
  }

  @override
  String get wakeReceiptDuplicate => 'Allerede levert.';

  @override
  String wakeReleased(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Gjenopptok $count vekkinger.',
      one: 'Gjenopptok 1 vekking.',
      zero: 'Ingen vekkinger ble gjenopptatt.',
    );
    return '$_temp0';
  }

  @override
  String get wakeRefusalNotYours =>
      'Denne vekkingen handler for en annen person. Bare de kan levere eller fortsette den.';

  @override
  String get wakeRefusalSettled => 'Denne vekkingen er allerede avgjort.';

  @override
  String heldSteeringHeader(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count holdte meldinger',
      one: '1 holdt melding',
    );
    return '$_temp0';
  }

  @override
  String get heldSteeringResume => 'Send holdte meldinger';

  @override
  String get heldSteeringDelete => 'Slett holdt melding';

  @override
  String heldSteeringReleased(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Sendte $count holdte meldinger.',
      one: 'Sendte 1 holdt melding.',
      zero: 'Ingen meldinger ble holdt tilbake.',
    );
    return '$_temp0';
  }

  @override
  String workFeedWoke(int count, String who, String agent) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.selectLogic(who, {
      'checker': 'Vekket sjekkeren for $countString ventende elementer',
      'unnamed':
          'Vekket denne samtalens agent for $countString ventende elementer',
      'other': 'Vekket $agent for $countString ventende elementer',
    });
    String _temp1 = intl.Intl.selectLogic(who, {
      'checker': 'Vekket sjekkeren',
      'unnamed': 'Vekket denne samtalens agent',
      'other': 'Vekket $agent',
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
      'checker': 'En vekking for sjekkeren ble ikke levert.',
      'unnamed': 'En vekking for denne samtalens agent ble ikke levert.',
      'other': 'En vekking for $agent ble ikke levert.',
    });
    return '$_temp0';
  }

  @override
  String workFeedWakeMissed(String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'checker':
          'En vekking for sjekkeren gikk glipp av mens serveren var nede.',
      'unnamed':
          'En vekking for denne samtalens agent gikk glipp av mens serveren var nede.',
      'other': 'En vekking for $agent gikk glipp av mens serveren var nede.',
    });
    return '$_temp0';
  }

  @override
  String workFeedScheduleCreated(String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'unnamed': 'Tidsplan satt for denne samtalens agent.',
      'other': 'Tidsplan satt for $agent.',
    });
    return '$_temp0';
  }

  @override
  String workFeedScheduleEnded(String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'unnamed': 'Tidsplanen for denne samtalens agent ble avsluttet.',
      'other': 'Tidsplanen for $agent ble avsluttet.',
    });
    return '$_temp0';
  }

  @override
  String get workFeedOpenSchedule => 'Åpne tidsplan';

  @override
  String workFeedNoteFromAgent(String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'unnamed':
          'Denne samtalens agent la igjen dette notatet til seg selv, med egne ord:',
      'other': '$agent la igjen dette notatet til seg selv, med egne ord:',
    });
    return '$_temp0';
  }

  @override
  String get workFeedNoteFromPerson => 'En påminnelse en person satte:';

  @override
  String workFeedLimitParkHeld(String provider, String time) {
    return 'Pauset ved ${provider}s bruksgrense. Grensen nullstilles $time.';
  }

  @override
  String workFeedLimitParkPending(String provider, String time) {
    return 'Pauset ved ${provider}s bruksgrense. Fortsetter $time.';
  }

  @override
  String workFeedLimitParkResumed(String provider) {
    return 'Fortsatte etter ${provider}s bruksgrense.';
  }

  @override
  String workFeedLimitParkGone(String provider) {
    return 'Venter ikke lenger på ${provider}s bruksgrense.';
  }

  @override
  String get workFeedLimitParkResume => 'Fortsett';

  @override
  String get workFeedLimitParkCancel => 'Avbryt';

  @override
  String workFeedStillInFlight(String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'unnamed':
          'Tilstand overlevert til denne samtalens agent etter komprimering',
      'other': 'Tilstand overlevert til $agent etter komprimering',
    });
    return '$_temp0';
  }

  @override
  String get workFeedShowDetails => 'Vis detaljer';

  @override
  String get workFeedHideDetails => 'Skjul detaljer';

  @override
  String get workFeedCommandRefused => 'Kommandoen ble avvist.';

  @override
  String get wakeRuleEndFired => 'Den kjørte én gang.';

  @override
  String get wakeRuleEndExpired => 'Den nådde sluttdatoen sin.';

  @override
  String get wakeRuleEndRunCap => 'Den brukte opp kjøringene sine.';

  @override
  String get wakeRuleEndCostCap => 'Den nådde kostnadsgrensen sin.';

  @override
  String get wakeRuleEndGoalEnded => 'Målet ble avsluttet.';

  @override
  String get wakeRuleEndCancelled => 'Den ble avbrutt.';

  @override
  String get wakeRuleEndMemberRemoved =>
      'Personen den tilhører, har forlatt arbeidsområdet.';

  @override
  String get wakeRuleEndInvalidRow =>
      'De lagrede innstillingene kunne ikke leses.';

  @override
  String get wakeRuleRefusalIntervalTooShort =>
      'Intervallet er for kort. Velg et lengre.';

  @override
  String get wakeRuleRefusalTooSoon =>
      'Tidspunktet er for tidlig. Velg et senere.';

  @override
  String get wakeRuleRefusalLineageEnded =>
      'Denne kjeden av vekkinger har brukt opp kjøringene sine eller tiden sin.';

  @override
  String get wakeRuleRefusalWatchTargetUnreadable =>
      'Du kan ikke lese det dette ville overvåket.';

  @override
  String get wakeRuleRefusalExpiryRequired =>
      'Gi den en slutt, for eksempel --days 3.';

  @override
  String get wakeRuleRefusalLimitReached =>
      'Denne samtalen har allerede så mange tidsplaner som den kan ha.';

  @override
  String get wakeRuleRefusalInvalidWhen => 'Tidspunktet kan ikke leses.';

  @override
  String get wakeRuleRefusalNoteTooLong => 'Notatet er for langt.';

  @override
  String get wakeRuleRefusalExpiryTooLong => 'Sluttdatoen er for langt unna.';

  @override
  String get wakeRuleRefusalLimitOutOfRange =>
      'En grense for kjøringer, dager eller budsjett er utenfor området.';

  @override
  String get wakeRuleRefusalNextOutsideLoop =>
      'Bare en løkke kan velge sitt eget neste tidspunkt.';

  @override
  String get wakeRuleRefusalWatchRefused => 'Dette kan ikke overvåkes.';

  @override
  String get wakeRuleRefusalRuleEnded =>
      'Denne tidsplanen er allerede avsluttet.';

  @override
  String get wakeRuleRefusalNotYours => 'Denne tidsplanen tilhører noen andre.';

  @override
  String get workRefusalUnknown => 'Serveren avviste dette:';

  @override
  String get goalRefusalAlreadyActive =>
      'Denne samtalen har allerede et aktivt mål.';

  @override
  String get goalRefusalNotInReview =>
      'Dette målet venter ikke på gjennomgang.';

  @override
  String get goalRefusalEvidenceIncomplete =>
      'Bevisene for målet er ufullstendige.';

  @override
  String get goalRefusalClaimPending =>
      'Påstanden om at det er ferdig, sjekkes fortsatt.';

  @override
  String get goalRefusalNotActiveSegment =>
      'Dette målet har ingen segment som kjører.';

  @override
  String get goalRefusalNotYours =>
      'Bare personen som startet dette målet, kan gjøre det.';

  @override
  String get goalRefusalNotPaused => 'Sett målet på pause først.';

  @override
  String get goalRefusalContractInvalid =>
      'Kontrakten for målet kan ikke leses.';

  @override
  String get goalRefusalCommandInvalid =>
      'Denne /goal-kommandoen kan ikke leses.';

  @override
  String goalCardWorking(int segment) {
    return 'Kjører · segment $segment';
  }

  @override
  String get goalCardWaiting => 'Venter på neste vekking';

  @override
  String get goalCardVerifying => 'Sjekker om det er ferdig';

  @override
  String goalCardLimitUntil(String time) {
    return 'Pauset ved bruksgrensen · fortsetter $time';
  }

  @override
  String get goalCardLimit => 'Pauset ved bruksgrensen';

  @override
  String get goalCardPerson => 'Trenger en person';

  @override
  String get goalCardByPerson => 'Pauset av en person';

  @override
  String get goalCardNeedsReview =>
      'Venter på gjennomgang: den sier at den er ferdig, og ingenting har bekreftet det';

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
    return '$time igjen';
  }

  @override
  String get goalCardOverdue => 'Forbi fristen';

  @override
  String get goalCardDoneMeans => 'Ferdig betyr';

  @override
  String get goalCardChecks => 'Sjekker';

  @override
  String get goalCardCheckPassed => 'Bestått';

  @override
  String goalCardCheckFailed(int code) {
    return 'Mislyktes · exit $code';
  }

  @override
  String get goalCardCheckTimedOut => 'Tidsavbrudd';

  @override
  String get goalCardCheckNotRerun =>
      'Ikke kjørt på nytt: ingenting endret seg';

  @override
  String get goalCardCheckBroken => 'Kan ikke kjøres';

  @override
  String get goalCardCheckNotRun => 'Ikke kjørt ennå';

  @override
  String get goalCardCriterionMet => 'Oppfylt';

  @override
  String get goalCardCriterionUnmet => 'Ikke oppfylt';

  @override
  String get goalCardCriterionCannotTell => 'Kan ikke avgjøre';

  @override
  String get goalCardVerdictPass => 'Siste sjekk: ferdig';

  @override
  String get goalCardVerdictFail => 'Siste sjekk: ikke ferdig';

  @override
  String get goalCardVerdictCannotVerify => 'Siste sjekk: kunne ikke avgjøre';

  @override
  String get goalCardConcerns => 'Bekymringer';

  @override
  String goalCardVerifiedBy(String agent) {
    return 'Verifisert av $agent';
  }

  @override
  String get goalCardVerifiedBySelf =>
      'Verifisert av seg selv (ingen egen kontrollagent)';

  @override
  String get goalCardClosedByPerson => 'Lukket av en person uten bestått sjekk';

  @override
  String get goalCardNoMachineCheck => 'Ingen maskinsjekk';

  @override
  String get goalCardAddCheck => 'Legg til sjekk';

  @override
  String get goalCardOpen => 'Åpne mål';

  @override
  String get goalCardApprove => 'Godkjenn fullføring';

  @override
  String get goalCardApproveTitle => 'Lukke dette målet som ferdig?';

  @override
  String get goalCardApproveBody =>
      'Ingen sjekk bekreftet det. Du lukker det på ditt eget ord, og målet registrerer at en person lukket det uten verifisering.';

  @override
  String get goalCardApproveConfirm => 'Lukk som ferdig';

  @override
  String get goalCardResumeNotYours =>
      'Å fortsette det eller heve budsjettet hører til den som startet det.';

  @override
  String get goalHoldDetailStalled => 'Ingen fremdrift i de siste segmentene.';

  @override
  String get goalHoldDetailStalledWaiting =>
      'Venter, etter segmenter uten fremdrift.';

  @override
  String get goalHoldDetailVerificationFailed => 'Den siste sjekken mislyktes.';

  @override
  String get goalHoldDetailCannotVerify =>
      'Kontrollagenten kunne ikke avgjøre om det er ferdig.';

  @override
  String get goalHoldDetailSandboxUnavailable =>
      'Ingen sandkasse er tilgjengelig for å kjøre sjekkene.';

  @override
  String get goalHoldDetailCheckerUnavailable =>
      'Kontrollagenten er utilgjengelig. Velg en annen, og fortsett deretter.';

  @override
  String get goalHoldDetailCheckBroken => 'Denne sjekken kan ikke kjøres:';

  @override
  String get goalHoldDetailWakeSkipped => 'Vekkingen ble ikke levert.';

  @override
  String get goalHoldDetailClaimPending =>
      'Påstanden om at det er ferdig, venter på en sjekk.';

  @override
  String get goalHoldDetailUnanswered =>
      'Et spørsmål eller en godkjenningsforespørsel til en person ble ubesvart.';

  @override
  String get goalHoldDetailLimitParks =>
      'Det traff bruksgrenser for ofte. Se over det, og fortsett deretter.';

  @override
  String get goalHoldDetailInput => 'Venter på et svar i samtalen.';

  @override
  String get slashHintGoal =>
      'Jobb mot et mål til det er ferdig. Flagg: --check, --checker, --fresh, --unattended';

  @override
  String get slashHintLoop =>
      'Gjenta en oppgave, med fast intervall eller i agentens tempo';

  @override
  String get slashHintSchedule =>
      'Kjør en oppgave senere: om 2h, kl. 09:00 eller etter cron';

  @override
  String get slashHintRefine =>
      'Gjennomgå dette samtalearbeidet og foreslå forbedringer';

  @override
  String get notifGoalCompleted => 'Mål ferdig';

  @override
  String get notifGoalFailed => 'Mål mislyktes';

  @override
  String get notifGoalCancelled => 'Mål avbrutt';

  @override
  String get notifGoalBudgetExhausted => 'Målet brukte opp budsjettet';

  @override
  String get notifGoalNeedsReview => 'Et mål venter på gjennomgangen din';

  @override
  String get notifGoalNeedsPerson => 'Et mål trenger deg';

  @override
  String get notifGoalOnHold => 'Et mål er holdt tilbake';

  @override
  String get notifWakeRuleEnded => 'En tidsplan ble avsluttet';

  @override
  String notifWaitingDigest(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ting venter på deg',
      one: '1 ting venter på deg',
    );
    return '$_temp0';
  }

  @override
  String notifImprovementProposed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count forbedringer ble foreslått',
      one: 'En forbedring ble foreslått',
    );
    return '$_temp0';
  }

  @override
  String get notifPipelineRunHeld =>
      'En pipeline-kjøring er holdt tilbake ved budsjettet';

  @override
  String notifPipelineRunHeldBody(String spent, String cap) {
    return 'Brukt $spent av $cap';
  }

  @override
  String get inboxGoalNeedsReview => 'Mål venter på gjennomgang';

  @override
  String get inboxGoalNeedsPerson => 'Mål trenger deg';

  @override
  String get inboxImprovementProposed => 'Forbedring foreslått';

  @override
  String get improvementRefusalAlreadyDecided =>
      'Noen har allerede avgjort dette forslaget.';

  @override
  String get improvementRefusalCampaignRequired =>
      'Denne endringen har ikke bestått en evaluering mot den nåværende ferdigheten, eller ferdigheten endret seg etter at den ble målt. Kjør evalueringen på nytt.';

  @override
  String get improvementRefusalChangedSince =>
      'Målet endret seg etter at dette ble foreslått. Avvis det, og la agenten foreslå på nytt.';

  @override
  String get improvementRefusalTargetMissing =>
      'Det denne forslaget endrer, finnes ikke lenger.';

  @override
  String get improvementRefusalCampaignState =>
      'Evalueringen kan ikke starte eller avsluttes i sin nåværende tilstand.';

  @override
  String get improvementRefusalReviewCooldown =>
      'Denne samtalen ble gjennomgått nylig. Prøv igjen senere.';

  @override
  String get improvementRefusalAdminRequired =>
      'Bare en administrator for arbeidsområdet kan avgjøre dette forslaget.';

  @override
  String get improvementKindMemoryFact => 'Minnefakta';

  @override
  String get improvementKindPolicy => 'Policy';

  @override
  String get improvementKindSkillEdit => 'Ferdighetsendring';

  @override
  String get improvementKindSkillNew => 'Ny ferdighet';

  @override
  String get improvementScopeRepository => 'Dette repositoriet';

  @override
  String get improvementScopeWorkspace => 'Hele arbeidsområdet';

  @override
  String get improvementStatusProposed => 'Foreslått';

  @override
  String get improvementStatusAccepted => 'Godtatt';

  @override
  String get improvementStatusRejected => 'Avvist';

  @override
  String get improvementStatusRolledBack => 'Rullet tilbake';

  @override
  String get improvementStatusExpired => 'Utløpt';

  @override
  String get improvementOperationAdd => 'Legger til';

  @override
  String get improvementOperationReplace => 'Erstatter';

  @override
  String get improvementOperationRemove => 'Fjerner';

  @override
  String scheduleTriggerOnce(String time) {
    return 'Én gang, $time';
  }

  @override
  String scheduleTriggerEvery(String interval) {
    return 'Hver $interval';
  }

  @override
  String scheduleTriggerCron(String cron, String zone) {
    return 'Etter tidsplanen $cron ($zone)';
  }

  @override
  String get scheduleTriggerSelfPaced =>
      'Når agenten velger, 1 til 60 minutter fra hverandre';

  @override
  String get scheduleTriggerPrChecks =>
      'Når sjekkene på pull requesten er ferdige';

  @override
  String scheduleTriggerPrChecksOf(String pr) {
    return 'Når sjekkene for $pr er ferdige';
  }

  @override
  String get scheduleTriggerPrReview =>
      'Når pull requesten får en gjennomgang eller et svar';

  @override
  String scheduleTriggerPrReviewOf(String pr) {
    return 'Når $pr får en gjennomgang eller et svar';
  }

  @override
  String get scheduleTriggerPrMerged => 'Når pull requesten flettes';

  @override
  String scheduleTriggerPrMergedOf(String pr) {
    return 'Når $pr flettes';
  }

  @override
  String get scheduleTriggerEnvironment =>
      'Når en oppgave i miljøet avsluttes, eller miljøet blir klart';

  @override
  String scheduleTriggerTicket(String id) {
    return 'Når sak $id er avgjort';
  }

  @override
  String scheduleTriggerPipelineRun(String id) {
    return 'Når pipeline-kjøring $id avsluttes';
  }

  @override
  String get goalNextWaiting => 'Den fortsetter når det den venter på, kommer.';

  @override
  String get goalNextVerifying =>
      'Når sjekkene og gjennomgangen er ferdige, fullføres den eller fortsetter å jobbe.';

  @override
  String get goalNextLimit => 'Den fortsetter når bruksgrensen nullstilles.';

  @override
  String get goalNextPerson =>
      'Den fortsetter når noen svarer på spørsmålet eller godkjenningsforespørselen.';

  @override
  String get goalNextByPerson => 'Den forblir pauset til noen fortsetter den.';

  @override
  String get goalNextNeedsReview =>
      'Godkjenn den som ferdig, eller fortsett den for å jobbe videre.';

  @override
  String get goalNextWorking =>
      'Den fortsetter å jobbe, ett segment av gangen, til den er ferdig eller når en grense.';

  @override
  String get goalContractAddCheck => 'Legg til sjekk';

  @override
  String goalContractChecksFull(int max) {
    return 'Et mål har høyst $max sjekker.';
  }

  @override
  String goalContractChecksCount(int count, int max) {
    return '$count av $max sjekker';
  }

  @override
  String get goalContractCheckTaskHint =>
      'Navn på miljøoppgave, for eksempel test';

  @override
  String get goalContractCheckCommandHint => 'Kommando, for eksempel make test';

  @override
  String get goalContractCheckWhere => 'Hvor den kjøres';

  @override
  String get goalContractCheckInWorktree => 'I worktree';

  @override
  String get goalContractCheckInEnvironment => 'Miljøoppgave';

  @override
  String get goalContractSecondsSuffix => 's';

  @override
  String goalContractTimeoutRange(int max) {
    return '1 til $max sekunder';
  }

  @override
  String get goalContractRemoveCheck => 'Fjern sjekk';

  @override
  String get goalContractDoneMeans => 'Ferdig betyr';

  @override
  String get goalContractDoneMeansHelp =>
      'Hvert kriterium er én ting en vurderer kan bekrefte.';

  @override
  String get goalContractCriterionHint =>
      'Utgivelsesnotatene lister hver sammenslått endring';

  @override
  String goalContractCriterionTooLong(int max) {
    return 'Høyst $max tegn.';
  }

  @override
  String get goalContractRemoveCriterion => 'Fjern kriterium';

  @override
  String get goalContractAddCriterion => 'Legg til kriterium';

  @override
  String goalContractCriteriaFull(int max) {
    return 'Et mål har høyst $max kriterier.';
  }

  @override
  String goalContractCriteriaCount(int count, int max) {
    return '$count av $max kriterier';
  }

  @override
  String get goalContractChecks => 'Sjekker';

  @override
  String get goalContractChecksHelp =>
      'Serveren kjører disse når agenten sier at den er ferdig. Et mål uten sjekk stoler bare på gjennomgang.';

  @override
  String get goalContractBoundaries => 'Begrensninger';

  @override
  String get goalContractBoundariesHint => 'Ikke endre det offentlige API-et';

  @override
  String get goalContractStopWhen => 'Stopp og spør når';

  @override
  String get goalContractStopWhenHint => 'En migrering ville slette data';

  @override
  String get goalContractEditTitle => 'Rediger hva ferdig betyr';

  @override
  String get goalCheckerLabel => 'Kontrollagent';

  @override
  String get goalCheckerNone => 'Ingen egen kontrollagent';

  @override
  String get goalCheckerNoneWeaker =>
      'Uten egen kontrollagent gjennomgår agenten sitt eget arbeid, og da fanges mindre opp.';

  @override
  String goalCheckerRecommend(String agent) {
    return 'For eksempel $agent: en kontrollagent hos en annen leverandør deler sjelden de samme blindflekkene.';
  }

  @override
  String get goalCheckerRecommendGeneric =>
      'En kontrollagent hos en annen leverandør enn målagenten deler sjelden blindflekkene dens.';

  @override
  String raiseCapSpentOf(String spent, String cap) {
    return 'Brukt $spent av $cap.';
  }

  @override
  String get raiseCapNewCap => 'Ny grense i dollar';

  @override
  String raiseCapMustExceed(String cap) {
    return 'Skriv inn mer enn $cap.';
  }

  @override
  String get raiseCapConfirm => 'Øk grensen';

  @override
  String goalPursuedBy(String agent) {
    return 'Jobbes med av $agent';
  }

  @override
  String get goalOpenConversation => 'Åpne samtalen';

  @override
  String goalStarted(String time) {
    return 'Startet $time';
  }

  @override
  String get goalStopTitle => 'Stoppe dette målet?';

  @override
  String get goalStopBody =>
      'Agenten slutter for godt å jobbe med det. Arbeidet så langt blir værende i samtalen.';

  @override
  String get goalRaiseBudgetTitle => 'Øk budsjettet og fortsett';

  @override
  String get goalRaiseBudgetAction => 'Øk budsjett';

  @override
  String get goalSectionNow => 'Nå';

  @override
  String get goalFactSegments => 'Segmenter';

  @override
  String get goalFactMoney => 'Brukt';

  @override
  String get goalFactDeadline => 'Frist';

  @override
  String get goalFactNoProgress => 'Ingen fremdrift';

  @override
  String get goalNoDeadline => 'Ingen';

  @override
  String goalDeadlineWithLeft(String time, String left) {
    return '$time, $left igjen';
  }

  @override
  String goalNoProgressCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'De siste $count segmentene ga ingen fremdrift',
      one: 'Det siste segmentet ga ingen fremdrift',
    );
    return '$_temp0';
  }

  @override
  String get goalObjective => 'Målsetting';

  @override
  String get goalSectionContract => 'Hva ferdig betyr';

  @override
  String get goalContractPauseFirst =>
      'Sett målet på pause for å endre hva ferdig betyr eller hvem som kontrollerer det.';

  @override
  String get goalContractEdit => 'Rediger';

  @override
  String get goalCheckerChange => 'Bytt kontrollagent';

  @override
  String get goalContractNone =>
      'Ingenting skrevet ned ennå. Agenten avgjør når det er ferdig.';

  @override
  String get goalCheckerSelf =>
      'Ingen egen kontrollagent: agenten verifiserer sitt eget arbeid.';

  @override
  String goalCheckerIs(String agent) {
    return 'Kontrollert av $agent';
  }

  @override
  String goalCheckWorktree(int seconds) {
    return 'I worktree, opptil $seconds s';
  }

  @override
  String goalCheckEnvironmentTask(int seconds) {
    return 'Miljøoppgave, opptil $seconds s';
  }

  @override
  String get goalSectionVerification => 'Verifisering';

  @override
  String get goalNotVerifiedYet =>
      'Ikke verifisert ennå. Agenten har ikke sagt at den er ferdig.';

  @override
  String goalVerificationRound(int round, int total, String time) {
    return 'Runde $round av $total, $time';
  }

  @override
  String get goalVerificationClaim => 'Hva agenten påstår';

  @override
  String get goalCheckOutputTail => 'Utdata (siste linjer)';

  @override
  String goalCheckExitCode(int code) {
    return 'Bestått · exit $code';
  }

  @override
  String get goalVerificationReview => 'Gjennomgang';

  @override
  String get goalVerificationNoVerdict => 'Ingen gjennomgang ennå.';

  @override
  String goalVerdictItem(String criterion, String state) {
    return '$criterion · $state';
  }

  @override
  String get goalSectionSchedules => 'Tidsplaner og vekkinger';

  @override
  String get goalNoSchedules => 'Ingen tidsplan eller ventende vekking.';

  @override
  String get goalPendingWakes => 'Ventende vekkinger';

  @override
  String workListGroup(String label, int count) {
    return '$label · $count';
  }

  @override
  String get goalNotFound =>
      'Dette målet finnes ikke, eller det ligger i et område du ikke kan åpne.';

  @override
  String get scheduleStatusActive => 'Aktiv';

  @override
  String get scheduleStatusPaused => 'På pause';

  @override
  String get scheduleStatusEnded => 'Avsluttet';

  @override
  String get scheduleWhenBusySkip =>
      'Hopper over en kjøring mens agenten er opptatt';

  @override
  String get scheduleWhenBusyQueue => 'Venter til agenten er ledig';

  @override
  String get scheduleDeliverRun => 'Starter en kjøring';

  @override
  String get scheduleDeliverNotify => 'Varsler bare';

  @override
  String get scheduleNew => 'Ny tidsplan';

  @override
  String get schedulesEmpty => 'Ingen tidsplaner eller overvåkinger';

  @override
  String get schedulesEmptyHint =>
      'Agenter setter dem med /loop og /schedule, eller du kan lage en selv.';

  @override
  String scheduleOwnedBy(String name) {
    return 'Eier: $name';
  }

  @override
  String scheduleRunsSkips(int runs, int skips) {
    String _temp0 = intl.Intl.pluralLogic(
      runs,
      locale: localeName,
      other: '$runs kjøringer',
      one: '1 kjøring',
    );
    String _temp1 = intl.Intl.pluralLogic(
      skips,
      locale: localeName,
      other: '$skips hoppet over',
      one: '1 hoppet over',
      zero: 'ingen hoppet over',
    );
    return '$_temp0, $_temp1';
  }

  @override
  String scheduleExpires(String time) {
    return 'Avsluttes $time';
  }

  @override
  String scheduleHeldSince(String time) {
    return 'Holdt tilbake siden $time: samtalen ble stoppet. En melding der, eller å gjenoppta de tilbakeholdte vekkingene, lar den kjøre igjen.';
  }

  @override
  String scheduleNextFires(String times) {
    return 'Neste: $times';
  }

  @override
  String get schedulesTitle => 'Tidsplaner';

  @override
  String get schedulesSubtitle =>
      'Tidsplaner, løkker og overvåkinger som vekker agenter.';

  @override
  String get scheduleWhenLabel => 'Når den kjører';

  @override
  String get scheduleWhenEvery => 'Gjentatt, hver…';

  @override
  String get scheduleWhenCron => 'Etter en cron-tidsplan';

  @override
  String get scheduleWhenOnceIn => 'Én gang, etter…';

  @override
  String get scheduleWhenOnceAt => 'Én gang, ved neste…';

  @override
  String get scheduleDurationLabel => 'Intervall';

  @override
  String get scheduleDurationHelp =>
      'Bruk s, m, h eller d, for eksempel 30m eller 1h30m. Gjentakelser er minst 60 s fra hverandre.';

  @override
  String get scheduleDurationInvalid =>
      'Dette er ikke en varighet, for eksempel 30m eller 2h.';

  @override
  String get scheduleHour => 'Time';

  @override
  String get scheduleMinute => 'Minutt';

  @override
  String get scheduleCronLabel => 'Cron (minutt time dag måned ukedag)';

  @override
  String get scheduleCronInvalid =>
      'Dette er ikke et cron-uttrykk med fem felt som kjører.';

  @override
  String get scheduleTimeInvalid =>
      'Dette er ikke et tidspunkt fram i tid, for eksempel 09:00 eller 2026-11-21T09:00Z.';

  @override
  String scheduleDaysRange(int max) {
    return '1 til $max dager.';
  }

  @override
  String scheduleOptionUnknown(String option) {
    return '$option er ikke et alternativ.';
  }

  @override
  String get scheduleLimits => 'Grenser';

  @override
  String get schedulePresetWeekdays => 'Ukedager kl. 09:00';

  @override
  String get schedulePresetDaily => 'Hver dag kl. 09:00';

  @override
  String get schedulePresetHourly => 'Hver time, på timen';

  @override
  String get scheduleZoneLabel => 'Tidssone';

  @override
  String get scheduleZoneHelp => 'Tomt betyr arbeidsområdets sone.';

  @override
  String get scheduleZoneInvalid =>
      'Dette er ikke en tidssone, for eksempel Europe/Berlin.';

  @override
  String get scheduleCreateTitle => 'Ny tidsplan';

  @override
  String get scheduleSpaceLabel => 'Område';

  @override
  String get scheduleSpaceHint => 'Velg et område';

  @override
  String get scheduleConversationLabel => 'Samtale';

  @override
  String get scheduleConversationHint => 'Velg en samtale';

  @override
  String get scheduleNoteLabel => 'Hva hver kjøring starter fra';

  @override
  String get scheduleNoteHint =>
      'Oppsummer hva som endret seg over natten, og flagg alt som er blokkert.';

  @override
  String get scheduleExpiresInDays => 'Avsluttes etter (dager)';

  @override
  String get scheduleExpiresInDaysHelp => 'Tomt: 30 dager, høyst 365.';

  @override
  String get scheduleMaxRuns => 'Kjøringsgrense';

  @override
  String scheduleMaxRunsHelp(int max) {
    return 'Tomt: ingen grense, høyst $max.';
  }

  @override
  String get scheduleCostCap => 'Kostnadsgrense (dollar)';

  @override
  String get scheduleCostCapHelp => 'Tomt: arbeidsområdets standard.';

  @override
  String get scheduleWhenBusyLabel => 'Hvis agenten er opptatt';

  @override
  String get scheduleWhenBusyDefault => 'Standard for denne typen';

  @override
  String get scheduleDeliverLabel => 'Hver kjøring';

  @override
  String get scheduleCreate => 'Opprett tidsplan';

  @override
  String get scheduleExtendTitle => 'Forleng denne tidsplanen';

  @override
  String scheduleExtendNow(String current, String latest) {
    return 'Den avsluttes $current. Den kan vare til $latest på det meste.';
  }

  @override
  String get scheduleExtendDays => 'Legg til dager';

  @override
  String scheduleExtendTooLong(String latest) {
    return 'Den kan avsluttes $latest på det meste.';
  }

  @override
  String scheduleMaxRunsRange(int max) {
    return '1 til $max kjøringer.';
  }

  @override
  String scheduleCostCapRange(String max) {
    return 'Minst 1 dollar og høyst $max.';
  }

  @override
  String get scheduleExtend => 'Forleng';

  @override
  String get scheduleRemoveTitle => 'Fjerne denne tidsplanen?';

  @override
  String get scheduleDeleteTitle => 'Slette denne tidsplanen?';

  @override
  String get scheduleRemoveBody =>
      'Den forsvinner fra listen. Kjøringene blir værende i samtalen.';

  @override
  String get scheduleDeleteBody =>
      'Den slutter å kjøre for godt. Kjøringene blir værende i samtalen.';

  @override
  String get scheduleRemove => 'Fjern';

  @override
  String get scheduleDelete => 'Slett';

  @override
  String get scheduleOwnerOnly =>
      'Bare eieren kan fortsette eller forlenge den.';

  @override
  String get schedulesBackToList => 'Alle tidsplaner';

  @override
  String get scheduleNoteByAgent => 'Notat, skrevet av agenten';

  @override
  String get scheduleNoteByPerson => 'Notat, skrevet av en person';

  @override
  String scheduleNoteEditedBy(String name) {
    return 'Notat, sist redigert av $name';
  }

  @override
  String get scheduleNoNote => 'Ingen notat.';

  @override
  String get schedulePause => 'Pause';

  @override
  String get scheduleResume => 'Fortsett';

  @override
  String get scheduleOpenChainRoot => 'Åpne første tidsplan i denne kjeden';

  @override
  String get scheduleSectionFacts => 'Detaljer';

  @override
  String get scheduleFactConversation => 'I';

  @override
  String get scheduleConversationUnknown => 'En samtale du ikke kan se';

  @override
  String get scheduleFactOwner => 'Eier';

  @override
  String get scheduleNoOwner => 'Ingen';

  @override
  String get scheduleFactNextFires => 'Neste kjøringer';

  @override
  String get scheduleFactNext => 'Neste kjøring';

  @override
  String get scheduleFactHeld => 'Holdt tilbake';

  @override
  String get scheduleFactLast => 'Sist kjørt';

  @override
  String get scheduleFactRuns => 'Kjøringer';

  @override
  String scheduleRunsNoCap(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kjøringer, ingen grense',
      one: '1 kjøring, ingen grense',
    );
    return '$_temp0';
  }

  @override
  String scheduleRunsOfCap(int count, int max) {
    return '$count av $max kjøringer';
  }

  @override
  String get scheduleFactSkips => 'Hoppet over';

  @override
  String scheduleSkips(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kjøringer hoppet over',
      one: '1 kjøring hoppet over',
      zero: 'Ingen',
    );
    return '$_temp0';
  }

  @override
  String get scheduleFactSpent => 'Brukt';

  @override
  String get scheduleFactEnds => 'Avsluttes';

  @override
  String get scheduleFactWhenBusy => 'Hvis agenten er opptatt';

  @override
  String get scheduleFactDeliver => 'Hver kjøring';

  @override
  String get scheduleFactChain => 'Kjede';

  @override
  String scheduleChainLeft(int runs, String time) {
    String _temp0 = intl.Intl.pluralLogic(
      runs,
      locale: localeName,
      other: '$runs kjøringer igjen',
      one: '1 kjøring igjen',
    );
    return '$_temp0 i kjeden, som avsluttes $time';
  }

  @override
  String get scheduleFactCreated => 'Opprettet';

  @override
  String get scheduleSectionHistory => 'Nylige vekkinger og kjøringer';

  @override
  String scheduleRunLine(String status, String cost) {
    return '$status · $cost';
  }

  @override
  String get scheduleRunPending => 'Venter på å starte';

  @override
  String get scheduleRunRunning => 'Kjører';

  @override
  String get scheduleRunCompleted => 'Ferdig';

  @override
  String get scheduleRunFailed => 'Mislyktes';

  @override
  String get scheduleNotFound =>
      'Denne tidsplanen finnes ikke, eller den ligger i et område du ikke kan åpne.';

  @override
  String get improvementCampaignTitle => 'Kjør en evaluering';

  @override
  String improvementCampaignCost(int repetitions, String budget) {
    String _temp0 = intl.Intl.pluralLogic(
      repetitions,
      locale: localeName,
      other: 'Hver oppgave kjøres $repetitions ganger',
      one: 'Hver oppgave kjøres én gang',
    );
    return '$_temp0 med den nåværende ferdigheten og med endringen. Den bruker høyst $budget, belastet dette arbeidsområdet.';
  }

  @override
  String get improvementCampaignCostUnknown =>
      'Evalueringen kjører korpuset med den nåværende ferdigheten og med endringen, opptil budsjettet du setter.';

  @override
  String get improvementCampaignUnavailable =>
      'Evalueringer kan ikke kjøres på denne serveren akkurat nå.';

  @override
  String get improvementCampaignCorpus => 'Korpus';

  @override
  String get improvementCampaignProvider => 'Leverandør';

  @override
  String get improvementCampaignModel => 'Modell';

  @override
  String get improvementCampaignRepetitions => 'Kjøringer per oppgave';

  @override
  String get improvementCampaignBudget => 'Budsjett (dollar)';

  @override
  String improvementCampaignRange(int max) {
    return '1 til $max.';
  }

  @override
  String get improvementCampaignStart => 'Start evaluering';

  @override
  String get improvementRollbackTitle => 'Rulle tilbake denne endringen?';

  @override
  String get improvementRollbackBody =>
      'Teksten den erstattet, kommer tilbake, så lenge ingen har endret den siden.';

  @override
  String get improvementRollback => 'Rull tilbake';

  @override
  String get improvementRolledBackDone => 'Rullet tilbake.';

  @override
  String get improvementNeedsAdmin =>
      'Bare en administrator for arbeidsområdet kan avgjøre dette, fordi det endrer en ferdighet eller policy for hele arbeidsområdet.';

  @override
  String get improvementAdminDecides =>
      'Som administrator avgjør du dette, fordi det endrer en ferdighet eller policy for hele arbeidsområdet.';

  @override
  String get improvementNeedsCampaign =>
      'Kjør en evaluering som består, før denne ferdighetsendringen godtas.';

  @override
  String get improvementsBackToList => 'Alle forbedringer';

  @override
  String improvementMetaKindScope(String kind, String scope) {
    return '$kind · $scope';
  }

  @override
  String get improvementAccept => 'Godta';

  @override
  String get improvementAcceptedDone => 'Godtatt.';

  @override
  String get improvementReject => 'Avvis';

  @override
  String get improvementRejectedDone => 'Avvist.';

  @override
  String get improvementRunEvaluation => 'Kjør evaluering';

  @override
  String get improvementSectionChange => 'Hva endres';

  @override
  String get improvementTarget => 'Gjelder';

  @override
  String improvementScopeLine(String scope) {
    return 'Gjelder for: $scope';
  }

  @override
  String get improvementNewText => 'Ny tekst';

  @override
  String get improvementRemovedText => 'Fjernet tekst';

  @override
  String get improvementExpected => 'Forventet effekt';

  @override
  String get improvementSectionEvidence => 'Bevis og avgjørelse';

  @override
  String get improvementNoEvidence => 'Ingen bevis vedlagt.';

  @override
  String get improvementEvidenceRuns => 'Kjøringer';

  @override
  String get improvementEvidenceMessages => 'Meldinger';

  @override
  String improvementOpenMessage(int index) {
    return 'Melding $index';
  }

  @override
  String get improvementEvidenceChecks => 'Sjekkresultater';

  @override
  String get improvementEvaluation => 'Evaluering';

  @override
  String get improvementCampaignNone => 'Ikke evaluert ennå.';

  @override
  String get improvementCampaignRunning => 'Evalueringen kjører.';

  @override
  String get improvementCampaignPassed =>
      'Evalueringen besto: den kjørte fullt ut, og endringen løste minst like mange kjøringer som den nåværende ferdigheten. Det beviser ikke at den er bedre. Den kan godtas.';

  @override
  String get improvementCampaignFailed =>
      'Evalueringen besto ikke, eller ferdigheten endret seg etter at den ble målt. Kjør den på nytt, eller avvis endringen.';

  @override
  String improvementDecided(String status, String name, String time) {
    return '$status av $name, $time';
  }

  @override
  String get improvementSomeone => 'noen';

  @override
  String improvementExpires(String time) {
    return 'Utløper $time hvis ingen avgjør.';
  }

  @override
  String get improvementOpenApplied => 'Åpne det den endret';

  @override
  String get improvementsTitle => 'Forbedringer';

  @override
  String get improvementsSubtitle =>
      'Endringer agenter har foreslått for minnet, notatene, policyene og ferdighetene sine.';

  @override
  String get improvementsEmpty => 'Ingen forslag';

  @override
  String get improvementsEmptyHint =>
      'Agenter foreslår forbedringer etter å ha gjennomgått arbeidet sitt, for eksempel med /refine.';

  @override
  String get improvementRowNeedsAdmin => 'En administrator avgjør';

  @override
  String get improvementNotFound =>
      'Dette forslaget finnes ikke, eller det ligger i et område du ikke kan åpne.';

  @override
  String get dispatchSettingsTitle => 'Tidsplaner';

  @override
  String get dispatchLimitsLabel => 'Grenser for tidsplaner';

  @override
  String get dispatchLimitsSubtitle =>
      'Tak på hvor mange tidsplaner og overvåkinger agenter kan ha, og standardverdiene deres.';

  @override
  String dispatchLimitRange(int max) {
    return '1 til $max';
  }

  @override
  String get dispatchLimitPerConversation => 'Per samtale';

  @override
  String get dispatchLimitPerConversationHelp =>
      'Aktive eller pausede tidsplaner en samtale kan ha.';

  @override
  String get dispatchLimitPerWorkspace => 'I arbeidsområdet';

  @override
  String get dispatchLimitPerWorkspaceHelp =>
      'Aktive eller pauserte tidsplaner i hele arbeidsområdet.';

  @override
  String get dispatchLimitCostCap => 'Standard kostnadsgrense (dollar)';

  @override
  String get dispatchLimitCostCapHelp =>
      'Hva en tidsplan kan bruke til sammen når den ikke setter egen grense.';

  @override
  String get dispatchLimitZone => 'Tidssone';

  @override
  String get dispatchLimitZoneHelp =>
      'Sonen en cron-tidsplan leses i når den ikke oppgir en, og sonen for det daglige sammendraget.';

  @override
  String get dispatchUnattendedLabel => 'Når ingen svarer';

  @override
  String get dispatchUnattendedSubtitle =>
      'Hvor lenge en kjøring startet av serveren venter på en person, og når det daglige sammendraget av det som venter, sendes.';

  @override
  String get dispatchUnattendedExpiry => 'Forespørsler venter (timer)';

  @override
  String get dispatchUnattendedExpiryHelp =>
      'Etter dette regnes en godkjenning som avslått og et spørsmål som ubesvart. Mål som er satt til å svare på egne spørsmål, gjør det etter 10 minutter.';

  @override
  String dispatchUnattendedExpiryRange(int min, int max) {
    return '$min til $max timer';
  }

  @override
  String get dispatchDigestHour => 'Daglig sammendrag kl. (time)';

  @override
  String dispatchDigestHourHelp(String zone) {
    return 'I $zone, tidssonen over.';
  }

  @override
  String get dispatchDigestHourRange => '0 til 23';

  @override
  String get goalRecordCrumb => 'Mål';

  @override
  String get goalNodeNeedsObjective => 'Skriv målsettingen.';

  @override
  String get goalNodeContractInvalid =>
      'Kontrakten har et felt over grensen. Den lagres ikke før det er rettet.';

  @override
  String get goalNodeBudget => 'Budsjett (dollar)';

  @override
  String get goalNodeBudgetHelp =>
      'Det høyeste målet kan bruke. Når det er brukt opp, holdes målet tilbake for en person.';

  @override
  String goalNodeBudgetRange(int max) {
    return 'Påkrevd: mer enn 0, opptil $max.';
  }

  @override
  String get goalNodeMaxRuns => 'Segmentgrense';

  @override
  String get goalNodeMaxRunsHelp =>
      'Valgfritt. Det høyeste antall segmenter (agentkjøringer) målet kan bruke.';

  @override
  String get goalNodeDeadline => 'Frist (timer)';

  @override
  String get goalNodeDeadlineHelp =>
      'Valgfritt. Timer fra når steget starter målet.';

  @override
  String goalNodeRange(int max) {
    return '1 til $max, eller tomt.';
  }

  @override
  String get goalNodeContract => 'Kontrakt';

  @override
  String get goalNodeContractHelp =>
      'Hva ferdig betyr: kriterier vurdereren sjekker, og kommandoer som må bestå.';

  @override
  String get nodeConfigObjective => 'Målsetting';

  @override
  String pipelineRunGoalStep(String step) {
    return 'Steg $step jobber med et mål';
  }

  @override
  String get pipelineRunOpenGoal => 'Åpne mål';

  @override
  String get pipelineRunHeldBudget =>
      'Denne kjøringen er holdt tilbake: den nådde kostnadsgrensen sin.';

  @override
  String pipelineRunHeldOther(String reason) {
    return 'Denne kjøringen er holdt tilbake ($reason).';
  }

  @override
  String pipelineRunHeldSpent(String spent, String cap) {
    return 'Brukt $spent av $cap. Øk grensen, så fortsetter kjøringen.';
  }

  @override
  String get pipelineRunRaiseCap => 'Øk grensen';

  @override
  String get pipelineRunRaiseCapTitle => 'Hev kjøringens kostnadsgrense';

  @override
  String get pipelineRunCapRaised =>
      'Grensen er økt. Kjøringen fortsetter snart.';

  @override
  String get goalLaunchChecks => 'Sjekker';

  @override
  String get goalLaunchChecksHelp =>
      'Kommandoer som må bestå før målet kan fullføres. Valgfritt.';

  @override
  String get goalLaunchFresh => 'Start hvert segment på nytt';

  @override
  String get goalLaunchFreshHelp =>
      'Hver kjøring starter uten samtalens historikk, bare fra målet og notatene.';

  @override
  String get goalLaunchAssume => 'Svar på egne spørsmål når ingen gjør det';

  @override
  String get goalLaunchAssumeHelp =>
      'Etter 10 minutter uten svar sier agenten sin antagelse og går videre, hvis stoppvilkårene tillater det.';

  @override
  String workFeedLimitParkOutcomeResumed(String provider, String time) {
    return 'Fortsatte kl. $time etter ${provider}s bruksgrense.';
  }

  @override
  String workFeedLimitParkOutcomeCancelled(String provider, String time) {
    return 'Avbrutt kl. $time. Den fortsatte ikke etter ${provider}s bruksgrense.';
  }

  @override
  String workFeedLimitParkOutcomeExpired(String provider, String time) {
    return 'Utløpt kl. $time uten å fortsette etter ${provider}s bruksgrense.';
  }

  @override
  String workFeedLimitParkOutcomeSkipped(String provider, String time) {
    return 'Fortsatte ikke etter ${provider}s bruksgrense ($time).';
  }

  @override
  String workFeedCommandRefusedNamed(String command) {
    return 'Kommandoen /$command ble avvist.';
  }

  @override
  String get improvementRefusalQueued =>
      'En gjennomgang av denne samtalen venter allerede på å kjøre.';

  @override
  String get workRefusalWakeQueueFull =>
      'For mange vekkinger venter allerede her. Prøv igjen når noen har kjørt.';

  @override
  String workFeedCapRaised(String person, String oldCap, String newCap) {
    return '$person hevet kjøringens grense fra $oldCap til $newCap.';
  }

  @override
  String get workFeedPersonUnknown => 'En person';

  @override
  String workFeedApplyIncomplete(String skill) {
    return 'En godtatt endring av ferdigheten $skill kunne ikke fullføres, fordi ferdigheten endret seg underveis. Forslaget ble rullet tilbake.';
  }

  @override
  String get workFeedOpenImprovement => 'Åpne forbedring';

  @override
  String heldSteeringLimitHeader(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count meldinger holdt tilbake ved bruksgrensen',
      one: '1 melding holdt tilbake ved bruksgrensen',
    );
    return '$_temp0';
  }

  @override
  String get heldSteeringLimitNote =>
      'Disse sendes når personen kjøringen jobber for, fortsetter den. Hvis den ikke fortsettes innen 7 dager etter tilbakestillingen, holdes de tilbake for den personen.';

  @override
  String get wakeKindRuleFolded =>
      'En senere hendelse i samme overvåking tok dens plass.';

  @override
  String goalCardWaitingNext(String time) {
    return 'Venter på det den satte i gang · ser igjen innen $time';
  }

  @override
  String raiseCapAtMost(String max) {
    return 'Skriv inn høyst $max.';
  }

  @override
  String raiseCapNowAt(String cap) {
    return 'Grensen er nå $cap.';
  }

  @override
  String get scheduleWakeReasonSchedule => 'Planlagt';

  @override
  String get scheduleWakeReasonWatch => 'Overvåking';

  @override
  String get scheduleWakeReasonLimitReset => 'Etter en bruksgrense';

  @override
  String get scheduleWakeStatePending => 'Venter';

  @override
  String get scheduleWakeStateHeld => 'Holdt tilbake';

  @override
  String get scheduleWakeStateClaimed => 'Starter';

  @override
  String get scheduleWakeStateDelivered => 'Levert';

  @override
  String get scheduleWakeStateSkipped => 'Hoppet over';

  @override
  String get scheduleWakeStateExpired => 'Utløpt';

  @override
  String get scheduleWakeStateCancelled => 'Avbrutt';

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
      other: '$count hendelser',
      one: '1 hendelse',
    );
    return '$_temp0';
  }

  @override
  String get scheduleWakesNone => 'Ingen vekkinger ennå.';

  @override
  String get scheduleWakesOlder => 'Vis eldre';

  @override
  String get improvementCandidateStaged =>
      'Den foreslåtte ferdigheten lagres som en egen revisjon. Å evaluere den endrer ikke den levende ferdigheten; ferdigheten endres først når forslaget godtas.';

  @override
  String goalNextWaitingFallback(String time) {
    return 'Den fortsetter når det den venter på, kommer, eller ser igjen $time hvis ingenting gjør det.';
  }

  @override
  String get steeringRefusalHeldByLimit =>
      'Meldinger pausen ved bruksgrensen holder, kan ikke sendes manuelt mens den venter.';

  @override
  String steeringRefusalHeldByLimitAt(String time) {
    return 'Meldinger pausen ved bruksgrensen holder, kan ikke sendes manuelt mens den venter. Grensen nullstilles $time.';
  }

  @override
  String heldSteeringLimitResetsAt(String time) {
    return 'Grensen tilbakestilles kl. $time. Disse sendes når personen kjøringen jobber for, fortsetter den.';
  }

  @override
  String heldSteeringFromPerson(String name) {
    return 'Fra $name';
  }

  @override
  String get heldSteeringFromSomeoneElse => 'Fra noen andre';

  @override
  String get heldSteeringOnlyWriterSends =>
      'Bare personen som skrev en holdt melding, kan sende den.';

  @override
  String get steeringRefusalNotYours =>
      'Disse holdte meldingene tilhører noen andre. Bare personen som skrev en melding, kan sende den.';

  @override
  String improvementEvaluationSolved(
    int pairedRuns,
    int candidateSolved,
    int baselineSolved,
  ) {
    String _temp0 = intl.Intl.pluralLogic(
      pairedRuns,
      locale: localeName,
      other: 'I $pairedRuns parede kjøringer',
      one: 'I 1 paret kjøring',
    );
    return '$_temp0, endringen løste $candidateSolved og den nåværende ferdigheten løste $baselineSolved.';
  }

  @override
  String improvementEvaluationWorse(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count oppgaver gjorde det dårligere med endringen.',
      one: '1 oppgave gjorde det dårligere med endringen.',
    );
    return '$_temp0';
  }

  @override
  String improvementEvaluationCostlier(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count oppgaver kostet mer med endringen.',
      one: '1 oppgave kostet mer med endringen.',
    );
    return '$_temp0';
  }

  @override
  String improvementEvaluationHarnessErrors(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kjøringer fikk en harness-feil.',
      one: '1 kjøring fikk en harness-feil.',
    );
    return '$_temp0';
  }

  @override
  String get improvementEvaluationIncomplete =>
      'Evalueringen kjørte ikke fullt ut.';

  @override
  String workFeedLimitParkExpires(String time) {
    return 'Utløper $time';
  }

  @override
  String workFeedSchedulePaused(String person, String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'unnamed': '$person satte tidsplanen for denne samtalens agent på pause.',
      'other': '$person satte tidsplanen for $agent på pause.',
    });
    return '$_temp0';
  }

  @override
  String get goalCardApproveNotYours =>
      'Bare personen som startet pipeline-kjøringen, kan godkjenne at dette målet er fullført.';

  @override
  String get goalCardObjective => 'Målsetningen';

  @override
  String scheduleSpentWithChain(String spent, String cap) {
    return '$spent av $cap, med alle tidsplaner i kjeden';
  }

  @override
  String get ccLoading => 'Laster';

  @override
  String get ccProgress => 'Fremdrift';

  @override
  String get ccBreadcrumb => 'Brødsmulesti';

  @override
  String get ccDialog => 'Dialogboks';

  @override
  String get ccResize => 'Endre størrelse';

  @override
  String ccUnverifiedLabel(String label) {
    return '$label (ikke verifisert)';
  }

  @override
  String prRowSelect(String title) {
    return 'Velg $title';
  }

  @override
  String get prTableSelectAll => 'Velg alle pull requests';

  @override
  String get generalSectionWakes => 'Vekkinger';

  @override
  String wakeHeaderChip(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count vekkinger',
      one: '1 vekking',
    );
    return '$_temp0';
  }

  @override
  String wakeHeaderChipHeld(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count holdt tilbake',
      one: '1 holdt tilbake',
    );
    return '$_temp0';
  }

  @override
  String wokeByLabel(String origin) {
    return 'Vekket av $origin';
  }

  @override
  String turnFindingsSummary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count funn',
      one: '1 funn',
    );
    return '$_temp0';
  }

  @override
  String turnBugsSummary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count feil',
      one: '1 feil',
    );
    return '$_temp0';
  }

  @override
  String turnFindingsOpenCount(int count) {
    return '$count åpne';
  }

  @override
  String findingStatusByActor(String status, String actor) {
    return '$status av $actor';
  }

  @override
  String get documents => 'Dokumenter';

  @override
  String get documentsRecent => 'Nylige';

  @override
  String get documentsMine => 'Mine dokumenter';

  @override
  String get documentsSharedWithMe => 'Delt med meg';

  @override
  String get documentsRecentlyDeleted => 'Nylig slettet';

  @override
  String get documentsViewRecentlyDeleted => 'View recently deleted documents';

  @override
  String get documentsNewDocument => 'Nytt dokument';

  @override
  String get documentsNewCanvas => 'Nytt lerret';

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
  String get documentsPinned => 'Festet';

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
  String get documentShare => 'Del';

  @override
  String get documentShareMenu => 'Del…';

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
  String get documentDelete => 'Slett';

  @override
  String get documentRestore => 'Gjenopprett';

  @override
  String get documentDeletePermanently => 'Delete permanently';

  @override
  String get documentDeleteConfirmTitle => 'Delete document permanently?';

  @override
  String documentDeleteConfirmBody(String title) {
    return 'This permanently deletes \"$title\" and its revision history.';
  }

  @override
  String get documentEditorEdit => 'Rediger';

  @override
  String get documentEditorSplit => 'Delt';

  @override
  String get documentEditorPreview => 'Forhåndsvisning';

  @override
  String get documentSaving => 'Lagrer…';

  @override
  String get documentSaved => 'Lagret';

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
  String get documentCanvasToolSelect => 'Velg';

  @override
  String get documentCanvasToolHand => 'Hånd';

  @override
  String get documentCanvasToolDraw => 'Tegn';

  @override
  String get documentCanvasToolEraser => 'Viskelær';

  @override
  String get documentCanvasToolArrow => 'Pil';

  @override
  String get documentCanvasToolText => 'Tekst';

  @override
  String get documentCanvasToolRectangle => 'Rektangel';

  @override
  String get documentCanvasToolEllipse => 'Ellipse';

  @override
  String get documentCanvasToolDiamond => 'Diamant';

  @override
  String get documentCanvasToolLine => 'Linje';

  @override
  String get documentCanvasToolLaser => 'Laserpeker';

  @override
  String get documentCanvasToolFill => 'Fyll';

  @override
  String get documentCanvasToolEmbed => 'Innbygging';

  @override
  String documentCanvasFileTooLarge(String name, int megabytes) {
    return '$name er for stor. Tavlen tar imot filer på opptil $megabytes MB.';
  }

  @override
  String documentCanvasUploadsTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Laster opp $count filer',
      one: 'Laster opp $count fil',
    );
    return '$_temp0';
  }

  @override
  String documentCanvasUploadsDoneTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count filer lastet opp',
      one: '$count fil lastet opp',
    );
    return '$_temp0';
  }

  @override
  String documentCanvasUploadProgress(String sent, String total) {
    return '$sent av $total';
  }

  @override
  String get documentCanvasUploadWaiting => 'Venter';

  @override
  String get documentCanvasUploadPaused => 'Pauset';

  @override
  String get documentCanvasUploadPause => 'Pause opplasting';

  @override
  String get documentCanvasUploadResume => 'Fortsett opplasting';

  @override
  String get documentCanvasUploadCancel => 'Avbryt opplasting';

  @override
  String get documentCanvasToolLock => 'Behold verktøyet aktivt etter tegning';

  @override
  String get documentCanvasMoreTools => 'Flere verktøy';

  @override
  String get documentCanvasMoreActions => 'Flere handlinger';

  @override
  String get documentCanvasStyle => 'Stil';

  @override
  String get documentCanvasOrder => 'Rekkefølge';

  @override
  String get documentCanvasBringToFront => 'Flytt til forgrunnen';

  @override
  String get documentCanvasBringForward => 'Flytt fremover';

  @override
  String get documentCanvasSendBackward => 'Flytt bakover';

  @override
  String get documentCanvasSendToBack => 'Flytt til bakgrunnen';

  @override
  String get documentCanvasAlign => 'Juster';

  @override
  String get documentCanvasAlignLeft => 'Juster til venstre';

  @override
  String get documentCanvasAlignCenterHorizontal => 'Midtstill horisontalt';

  @override
  String get documentCanvasAlignRight => 'Juster til høyre';

  @override
  String get documentCanvasAlignTop => 'Juster til toppen';

  @override
  String get documentCanvasAlignCenterVertical => 'Midtstill vertikalt';

  @override
  String get documentCanvasAlignBottom => 'Juster til bunnen';

  @override
  String get documentCanvasDistributeHorizontal => 'Fordel horisontalt';

  @override
  String get documentCanvasDistributeVertical => 'Fordel vertikalt';

  @override
  String get documentCanvasGroup => 'Grupper';

  @override
  String get documentCanvasUngroup => 'Opphev gruppering';

  @override
  String get documentCanvasLink => 'Lenke';

  @override
  String get documentCanvasLock => 'Lås';

  @override
  String get documentCanvasUnlock => 'Lås opp';

  @override
  String get documentCanvasStrokeColor => 'Linjefarge';

  @override
  String get documentCanvasBackgroundColor => 'Bakgrunnsfarge';

  @override
  String get documentCanvasColorTransparent => 'Gjennomsiktig';

  @override
  String get documentCanvasOpacity => 'Ugjennomsiktighet';

  @override
  String get documentCanvasSolid => 'Heltrukket';

  @override
  String get documentCanvasStrokeWidth => 'Linjebredde';

  @override
  String get documentCanvasWidthThin => 'Tynn';

  @override
  String get documentCanvasWidthMedium => 'Middels';

  @override
  String get documentCanvasWidthBold => 'Tykk';

  @override
  String get documentCanvasWidthExtraBold => 'Ekstra tykk';

  @override
  String get documentCanvasStrokeStyle => 'Linjestil';

  @override
  String get documentCanvasStrokeDashed => 'Stiplet';

  @override
  String get documentCanvasStrokeDotted => 'Prikket';

  @override
  String get documentCanvasEdges => 'Hjørner';

  @override
  String get documentCanvasSharp => 'Skarpe';

  @override
  String get documentCanvasRound => 'Runde';

  @override
  String get documentCanvasArrowType => 'Pilype';

  @override
  String get documentCanvasArrowSharpElbow => 'Skarp vinkel';

  @override
  String get documentCanvasArrowheadStart => 'Startpilspiss';

  @override
  String get documentCanvasArrowheadEnd => 'Sluttpilspiss';

  @override
  String get documentCanvasArrowheadNone => 'Ingen';

  @override
  String get documentCanvasArrowheadBar => 'Strek';

  @override
  String get documentCanvasArrowheadDot => 'Prikk';

  @override
  String get documentCanvasArrowheadTriangle => 'Trekant';

  @override
  String get documentCanvasFont => 'Skrift';

  @override
  String get documentCanvasFontNormal => 'Normal';

  @override
  String get documentCanvasFontCode => 'Kode';

  @override
  String get documentCanvasFontSize => 'Skriftstørrelse';

  @override
  String get documentCanvasSizeSmall => 'Liten';

  @override
  String get documentCanvasSizeMedium => 'Middels';

  @override
  String get documentCanvasSizeLarge => 'Stor';

  @override
  String get documentCanvasSizeExtraLarge => 'Ekstra stor';

  @override
  String get documentCanvasTextAlign => 'Tekstjustering';

  @override
  String get documentCanvasTextAlignCenter => 'Midtstill';

  @override
  String get documentCanvasTextAlignMiddle => 'Midtstill vertikalt';

  @override
  String get documentCanvasLinkEdit => 'Rediger lenke';

  @override
  String get documentCanvasFindHint => 'Søk på tavlen';

  @override
  String documentCanvasFindCount(int current, int total) {
    return '$current av $total';
  }

  @override
  String get documentCanvasFindNoResults => 'Ingen resultater';

  @override
  String get documentCanvasFindPrevious => 'Forrige treff';

  @override
  String get documentCanvasFindNext => 'Neste treff';

  @override
  String get documentCanvasMinimap => 'Minikart';

  @override
  String get documentCanvasMinimapShow => 'Vis minikart';

  @override
  String get documentCanvasMinimapHide => 'Skjul minikart';

  @override
  String get documentCanvasExitZenMode => 'Avslutt zen-modus';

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
  String get documentRoleOwner => 'Eier';

  @override
  String get documentRoleEditor => 'Redigerer';

  @override
  String get documentRoleViewer => 'Leser';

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
      'Dette dokumentet ble endret et annet sted mens du redigerte. Velg hvilken versjon du vil beholde.';

  @override
  String get documentConflictKeepMine => 'Behold min versjon';

  @override
  String get documentConflictLoadLatest => 'Last inn nyeste versjon';

  @override
  String get documentSaveFailed => 'Ikke lagret';

  @override
  String documentBlockHeading(int level) {
    return 'Overskrift $level';
  }

  @override
  String get documentBlockCallout => 'Utheving';

  @override
  String get documentImagesFileType => 'Bilder';

  @override
  String get documentIconFileText => 'Dokument';

  @override
  String get documentIconWorkflow => 'Flyt';

  @override
  String get documentIconRocket => 'Lansering';

  @override
  String get documentIconLayers => 'Arkitektur';

  @override
  String get documentIconCode => 'Kode';

  @override
  String get documentIconTerminal => 'Terminal';

  @override
  String get documentIconCpu => 'Prosessor';

  @override
  String get documentIconNetwork => 'Nettverk';

  @override
  String get documentIconBug => 'Feil';

  @override
  String get documentIconShield => 'Sikkerhet';

  @override
  String get documentIconKeyRound => 'Nøkler';

  @override
  String get documentIconCompass => 'Veikart';

  @override
  String get documentIconBookMarked => 'Håndbok';

  @override
  String get documentIconNotebookText => 'Notater';

  @override
  String get documentIconLightbulb => 'Idé';

  @override
  String get documentIconSparkles => 'KI';

  @override
  String get documentIconBot => 'Agent';

  @override
  String get documentIconTarget => 'Mål';

  @override
  String get documentIconFlag => 'Milepæl';

  @override
  String get documentIconFlame => 'Aktuelt';

  @override
  String get documentIconTrophy => 'Seier';

  @override
  String get documentIconUsers => 'Team';

  @override
  String get documentIconFolder => 'Samling';

  @override
  String get documentIconGlobe => 'Offentlig';

  @override
  String get triggerEventReviewBecameStale => 'Gjennomgang ble utdatert';

  @override
  String get triggerReviewBecameStaleHelp =>
      'Nye commits ugyldiggjorde en aktiv PR-gjennomgang.';

  @override
  String get reviewSeverityCritical => 'Kritisk';

  @override
  String get reviewSeverityMajor => 'Alvorlig';

  @override
  String get reviewSeverityMinor => 'Mindre';

  @override
  String get reviewSeverityTrivial => 'Triviell';

  @override
  String get reviewSeverityInfo => 'Info';

  @override
  String get reviewVerdictShip => 'Godkjenn';

  @override
  String get reviewVerdictHold => 'Hold';

  @override
  String get reviewVerdictBlock => 'Blokker';

  @override
  String get reviewSuggestedChange => 'Foreslått endring';

  @override
  String get reviewFilters => 'Filtre';

  @override
  String get reviewClearFilters => 'Tøm';

  @override
  String get reviewFindingReply => 'Svar';

  @override
  String get settingsLabs => 'Labs';

  @override
  String get settingsLabsDescription =>
      'Funksjoner du kan prøve før de er ferdige. Hver og en viser hva som skjer med arbeidet ditt mens den er av.';

  @override
  String get settingsLabsEmptyTitle => 'Ingenting å prøve akkurat nå';

  @override
  String get settingsLabsEmptyDescription =>
      'En funksjon som fortsatt testes, vises her med egen bryter. Alt i denne versjonen er allerede på for alle.';

  @override
  String get settingsLabsStageAlpha => 'Alfa';

  @override
  String get settingsLabsStageBeta => 'Beta';

  @override
  String get settingsMaintenance => 'Vedlikehold';

  @override
  String get settingsMaintenanceDescription =>
      'Diagnostikk og personvern, sikkerhetskopier og bygget denne serveren kjører.';

  @override
  String settingsChangedCount(int count) {
    return '$count endret';
  }

  @override
  String get settingsRestoreDeviceDefaults =>
      'Gjenopprett standardinnstillinger for enheten';

  @override
  String get settingsRestoreDeviceDefaultsTitle =>
      'Gjenopprette standardinnstillinger for enheten?';

  @override
  String get settingsRestoreDeviceDefaultsConfirm => 'Gjenopprett standard';

  @override
  String get settingsRestoreDeviceDefaultsNothing =>
      'Alle innstillinger her er allerede på standard.';

  @override
  String get settingsDiagnosticsRestoreMessage =>
      'Sandboxing slås på igjen med backend som velges automatisk, datamaskinen holdes våken mens agenter kjører, og logging slås av. Rapportering av krasj og deling av diff beholdes slik du har satt dem. Bare denne enheten endres.';

  @override
  String get desktopRestoreDefaultsMessage =>
      'Ikonet i systemstatusfeltet vises igjen, lukking av vinduet holder appen i gang, og oppstart ved innlogging åpner vinduet. Hvorvidt appen starter ved innlogging, endres ikke. Bare denne enheten endres.';

  @override
  String get settingsDesktopAppOnly => 'Tilgjengelig i skrivebordsappen.';

  @override
  String get settingsAudioOutputNeedsLibmpv =>
      'Installer libmpv på denne datamaskinen og start appen på nytt for å velge hvor lyden spilles av.';

  @override
  String get settingsUpdatesComeWithSite =>
      'Nettleseren kjører versjonen nettstedet tilbyr, så oppdateringer kommer når nettstedet oppdateres.';

  @override
  String get newsfeedContentBlockingDesktopOnly =>
      'Innholdsblokkering fungerer i skrivebordsappens innebygde leser.';

  @override
  String get newsfeedReaderUnavailableHere =>
      'Den innebygde leseren er ikke tilgjengelig her. Artikler åpnes i nettleseren din.';

  @override
  String get newsfeedFilterListsNeedBlocking =>
      'Slå på blokkering av annonser og sporere for å bruke filterlister.';

  @override
  String get newsfeedTrustedSitesNeedBlocking =>
      'Slå på blokkering av annonser og sporere for å velge klarerte nettsteder.';

  @override
  String get notificationsOffSoundReason =>
      'Slå på varsler for å velge en lyd.';

  @override
  String get notificationsOffScheduleReason =>
      'Slå på varsler for å angi når de kommer.';

  @override
  String get notificationsOffEventsReason =>
      'Slå på varsler for å velge hvilke hendelser som gir deg varsel.';

  @override
  String notificationsMutedReposOfTotal(int muted, int total) {
    return '$muted av $total er dempet';
  }

  @override
  String get notificationsQuietHoursWindow => 'Tidsrom';

  @override
  String get notificationsQuietHoursWindowHint =>
      'Start og slutt, i 24-timersformat.';

  @override
  String get settingsMembersInviteAdminOnly =>
      'Bare en arbeidsområdeadministrator kan invitere medlemmer.';

  @override
  String get accountPoolNeedsSecondAccount =>
      'Legg til en andre konto for å sette opp rotasjon.';

  @override
  String get settingsSandboxBackendNeedsSandboxing =>
      'Slå på sandboxing for å velge backend.';

  @override
  String get settingsPreviewSampleHeading =>
      'Pull request klar for gjennomgang';

  @override
  String get settingsPreviewSampleBody =>
      'To agenter er ferdige med endringene sine, og alle sjekker er godkjent.';

  @override
  String get settingsPreviewSampleCaption => 'Venter på én reviewer';

  @override
  String get settingsSearchHint => 'Søk i innstillinger';

  @override
  String settingsSearchNoResults(String query) {
    return 'Ingen innstillinger samsvarer med «$query».';
  }

  @override
  String get settingsSearchClear => 'Tøm søket';

  @override
  String get scmMenuPull => 'Pull';

  @override
  String get scmMenuPush => 'Push';

  @override
  String get scmMenuFetch => 'Fetch';

  @override
  String get scmMenuCommitStaged => 'Commit stagede endringer';

  @override
  String get scmMenuCommitAll => 'Commit alle endringer';

  @override
  String get scmMenuUndoLastCommit => 'Angre siste commit';

  @override
  String get scmMenuAmend => 'Endre siste commit';

  @override
  String get scmMenuAmendStaged => 'Endre siste commit med stagede endringer';

  @override
  String get scmMenuAmendAll => 'Endre siste commit med alle endringer';

  @override
  String get scmMenuCopyPatch => 'Kopier som patch';

  @override
  String get scmMenuPullPush => 'Pull, push';

  @override
  String get scmMenuSync => 'Synkroniser';

  @override
  String get scmMenuPullRebase => 'Pull (rebase)';

  @override
  String get scmMenuFetchPrune => 'Fetch (prune)';

  @override
  String get scmMenuBranch => 'Gren';

  @override
  String get scmMenuMerge => 'Slå sammen…';

  @override
  String get scmMenuRebase => 'Rebase…';

  @override
  String get scmMenuCreate => 'Opprett…';

  @override
  String get scmMenuRename => 'Gi nytt navn…';

  @override
  String get scmMenuDelete => 'Slett…';

  @override
  String get scmMenuDeleteRemote => 'Slett eksternt…';

  @override
  String get scmMenuStash => 'Stash';

  @override
  String get scmMenuStashUntracked => 'Stash (inkluder ikke-sporede)';

  @override
  String get scmMenuStashStaged => 'Stash stagede endringer';

  @override
  String get scmMenuStashApplyLatest => 'Bruk siste';

  @override
  String get scmMenuStashApply => 'Bruk…';

  @override
  String get scmMenuStashPopLatest => 'Pop siste';

  @override
  String get scmMenuStashPop => 'Pop…';

  @override
  String get scmMenuStashDrop => 'Slett…';

  @override
  String get scmMenuStashDropAll => 'Slett alle…';

  @override
  String get scmPickMergeBranch => 'Velg en gren å slå sammen';

  @override
  String get scmPickRebaseBranch => 'Velg en gren å rebase på';

  @override
  String get scmRenameBranchTitle => 'Gi grenen nytt navn';

  @override
  String get scmPickDeleteBranch => 'Velg en gren å slette';

  @override
  String get scmPickDeleteRemoteBranch => 'Velg en ekstern gren å slette';

  @override
  String get scmCreateTagTitle => 'Opprett tag';

  @override
  String get scmTagName => 'Tagnavn';

  @override
  String get scmTagMessage => 'Melding (valgfri)';

  @override
  String get scmPickDeleteTag => 'Velg en tag å slette';

  @override
  String get scmPickDeleteRemoteTag => 'Velg en tag å slette på den eksterne';

  @override
  String get scmPickStashApply => 'Velg en stash å bruke';

  @override
  String get scmPickStashPop => 'Velg en stash å pop';

  @override
  String get scmPickStashDrop => 'Velg en stash å slette';

  @override
  String get scmNoStashes => 'Ingen stash';

  @override
  String get scmNothingToPick => 'Ingenting å velge mellom';

  @override
  String get scmDeleteUnmergedTitle => 'Slette ikke-sammenslått gren?';

  @override
  String scmDeleteUnmergedBody(String branch) {
    return '⁨$branch⁩ har commits som ikke finnes på andre grener. Sletting mister dem.';
  }

  @override
  String get scmDeleteRemoteBranchTitle => 'Slette gren på den eksterne?';

  @override
  String scmDeleteRemoteBranchBody(String branch) {
    return '⁨$branch⁩ fjernes fra den eksterne for alle.';
  }

  @override
  String get scmDeleteRemoteTagTitle => 'Slette tagg på den eksterne?';

  @override
  String scmDeleteRemoteTagBody(String tag) {
    return '⁨$tag⁩ fjernes fra den eksterne for alle.';
  }

  @override
  String get scmDropStashTitle => 'Slette stash?';

  @override
  String get scmDropStashBody => 'Endringene i denne stashen går tapt.';

  @override
  String get scmDropAllStashesTitle => 'Slette alle stasher?';

  @override
  String get scmDropAllStashesBody =>
      'Endringene i alle stasher for denne utsjekken går tapt.';

  @override
  String get scmDrop => 'Slett';

  @override
  String get scmPulled => 'Pullet';

  @override
  String get scmUpToDate => 'Allerede oppdatert';

  @override
  String get scmPullFailed => 'Pull mislyktes';

  @override
  String get scmFetched => 'Fetchet';

  @override
  String get scmCommitUndone => 'Siste commit angret';

  @override
  String scmMerged(String ref) {
    return 'Slått sammen ⁨$ref⁩';
  }

  @override
  String scmRebased(String ref) {
    return 'Rebaset på ⁨$ref⁩';
  }

  @override
  String scmBranchRenamed(String branch) {
    return 'Gitt nytt navn: ⁨$branch⁩';
  }

  @override
  String scmBranchDeleted(String branch) {
    return 'Slettet ⁨$branch⁩';
  }

  @override
  String scmRemoteBranchDeleted(String branch) {
    return 'Slettet ⁨$branch⁩ på den eksterne';
  }

  @override
  String scmTagCreated(String tag) {
    return 'Opprettet tagg ⁨$tag⁩';
  }

  @override
  String scmTagDeleted(String tag) {
    return 'Slettet tagg ⁨$tag⁩';
  }

  @override
  String scmRemoteTagDeleted(String tag) {
    return 'Slettet tagg ⁨$tag⁩ på den eksterne';
  }

  @override
  String get scmStashed => 'Stashet';

  @override
  String get scmStashApplied => 'Stash brukt';

  @override
  String get scmStashDropped => 'Stash slettet';

  @override
  String get scmStashesDropped => 'Alle stasher slettet';

  @override
  String get scmStashConflict =>
      'Brukt med konflikter. Løs dem i filene. Stashen ble beholdt.';

  @override
  String get scmCommitMessageNeeded => 'Skriv en commit-melding først';

  @override
  String get scmNoPatch => 'Ingen endringer å kopiere';

  @override
  String get scmActionFailed => 'Git kunne ikke gjøre det';

  @override
  String get scmRefusalNoWorktree =>
      'Dette området har ingen utsjekking av repositoryet';

  @override
  String get scmRefusalDetached => 'Sjekk ut en gren først';

  @override
  String get scmRefusalInvalidName => 'Navnet er ikke gyldig';

  @override
  String get scmRefusalUnknownRef => 'Den finnes ikke lenger';

  @override
  String get scmRefusalExists => 'Navnet er allerede i bruk';

  @override
  String get scmRefusalDirty => 'Commit eller forkast endringer først';

  @override
  String get scmRefusalConflict =>
      'Det ville gitt konflikt, så ingenting ble endret';

  @override
  String get scmRefusalNothingToUndo =>
      'Det finnes ingen tidligere commit å gå tilbake til';

  @override
  String get scmRefusalCurrentBranch => 'Bytt til en annen gren først';

  @override
  String get scmRefusalNotMerged => 'Grenen har ikke-sammenslåtte commits';

  @override
  String get scmRefusalDefaultBranch => 'Standardgrenen kan ikke slettes her';

  @override
  String get scmRefusalStackLayer => 'Denne grenen er en del av stakken';

  @override
  String get scmRefusalNothingToStash => 'Ingen endringer å stashe';

  @override
  String get scmRefusalSharedStash =>
      'Stasher er ikke tilgjengelig i denne utsjekken';

  @override
  String get scmRefusalTooLarge => 'Endringene er for store til å kopieres';
}
