// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class AppLocalizationsIt extends AppLocalizations {
  AppLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String steeringForceSendFailed(String error) {
    return 'Impossibile inviarlo ora: $error';
  }

  @override
  String get questionAnswerNotDelivered =>
      'La tua risposta non è stata consegnata. Potrebbe essere già stata data una risposta, oppure l\'agente ha smesso di attendere.';

  @override
  String get succeeded => 'Completato';

  @override
  String agentRunRetryLabel(int number, String time) {
    return 'Nuovo tentativo n. $number · $time';
  }

  @override
  String agentRunStarting(String time) {
    return 'Avvio · $time';
  }

  @override
  String get agentActivityFollowingLive => 'Attività in diretta';

  @override
  String get agentActivityJumpToLatest => 'Vai al più recente';

  @override
  String get agentActivityLoadFailed =>
      'Impossibile caricare l\'attività di questa esecuzione';

  @override
  String get agentActivityNotRecorded =>
      'Nessuna attività registrata per questa esecuzione';

  @override
  String get agentActivityNotRecordedHint =>
      'Le esecuzioni concluse prima dell\'attivazione della cattura delle attività non hanno una cronologia.';

  @override
  String get agentActivityRunUnavailable =>
      'Questa esecuzione non è più disponibile';

  @override
  String agentActivitySubagentOf(String agent) {
    return 'Subagente di $agent';
  }

  @override
  String get agentActivityUnsupported =>
      'La cattura delle attività non è disponibile sul server connesso';

  @override
  String get agentActivityUnsupportedHint =>
      'Riavvia l\'app così userà l\'ultima build del server.';

  @override
  String get agentActivityUnsupportedHintRemote =>
      'Aggiorna il server connesso e riavvia il suo processo cc_server.';

  @override
  String get agentActivityWaiting => 'In attesa di attività…';

  @override
  String get created => 'Creato';

  @override
  String dictationStart(String shortcut) {
    return 'Avvia dettatura ($shortcut)';
  }

  @override
  String dictationStop(String shortcut) {
    return 'Ferma dettatura ($shortcut)';
  }

  @override
  String dictationHoldToTalkTooltip(String shortcut) {
    return 'Tieni premuto per parlare ($shortcut)';
  }

  @override
  String get dictationReleaseToStop => 'Rilascia per fermare';

  @override
  String get dictationFinalizing => 'Finalizzazione…';

  @override
  String get dictationListening => 'In ascolto…';

  @override
  String get dictationUnavailable =>
      'La dettatura richiede un modello vocale sul server host. Configuralo nelle impostazioni vocali.';

  @override
  String get dictationFailedToStart => 'Impossibile avviare la dettatura';

  @override
  String get dictationHoldToTalkTitle => 'Tieni premuto per parlare';

  @override
  String get dictationHoldToTalkDescription =>
      'Tieni premuto il pulsante del microfono o la scorciatoia per dettare e rilascia per interrompere. Se disattivato, premi una volta per avviare e di nuovo per interrompere.';

  @override
  String get focusConversation => 'Vai alla conversazione';

  @override
  String get ideAgentActivity => 'Attività dell\'agente';

  @override
  String get keybindingPushToTalk => 'Premi per parlare';

  @override
  String get agentPermissions => 'Autorizzazioni degli agenti';

  @override
  String get agentPermissionsSettingsDescription =>
      'Decidi cosa gli agenti possono fare da soli, su cosa devono chiedere prima o cosa non possono mai fare — per spazio di lavoro o per spazio.';

  @override
  String get agentPermissionsMatrixDescription =>
      'Imposta una decisione per ogni tipo di effetto. Le regole si applicano a cascata: lo spazio prevale sullo spazio di lavoro, che prevale sulla modalità predefinita. Vince la regola più specifica.';

  @override
  String get guardrailLoading => 'Caricamento delle regole…';

  @override
  String get guardrailRulesLoadFailed =>
      'Impossibile caricare le regole delle autorizzazioni.';

  @override
  String get guardrailScopeWorkspace => 'Spazio di lavoro';

  @override
  String get guardrailScopeSpace => 'Spazio';

  @override
  String get guardrailSelectSpace => 'Seleziona un spazio';

  @override
  String get guardrailNoSpaces =>
      'Ancora nessun spazio in questo spazio di lavoro.';

  @override
  String get guardrailClassFileDelete => 'Eliminare un file';

  @override
  String get guardrailClassFileWriteOutsideWorktree =>
      'Scrivere fuori dal worktree';

  @override
  String get guardrailClassGitCommit => 'Creare un commit';

  @override
  String get guardrailClassGitPush => 'Eseguire il push a un remoto';

  @override
  String get guardrailClassPrCreate => 'Aprire una pull request';

  @override
  String get guardrailClassPrPublish => 'Aggiornare o unire una pull request';

  @override
  String get guardrailClassVendorSyncWrite => 'Scrivere su un tracker esterno';

  @override
  String get guardrailClassNetworkEgress => 'Accedere alla rete';

  @override
  String get guardrailClassSecretAccess => 'Leggere un segreto';

  @override
  String get guardrailClassPackageInstall => 'Installare un pacchetto';

  @override
  String get guardrailClassProcessSpawn => 'Eseguire un processo';

  @override
  String get guardrailClassWorkspaceMutation =>
      'Modificare la struttura dello spazio di lavoro';

  @override
  String get guardrailClassEnclosureControl => 'Pilotare un recinto (rig)';

  @override
  String get navRigs => 'Rig';

  @override
  String get rigsUnsupportedServer =>
      'Questo server non può ospitare alcuna superficie rig. Verifica i requisiti dell\'host per il computer che vuoi usare.';

  @override
  String get rigSurfaceComputer => 'Computer';

  @override
  String get rigSurfaceBrowser => 'Browser';

  @override
  String get rigSurfaceAndroid => 'Android';

  @override
  String get rigSurfaceIosSimulator => 'Simulatore iOS';

  @override
  String get rigSurfaceAppWindow => 'Finestra app';

  @override
  String rigSurfaceBrowserEngine(String engine) {
    return '$engine';
  }

  @override
  String rigBrowserEngineHint(String engine) {
    return 'Un $engine usa e getta, isolato dalla tua macchina. Apri un altro motore per confrontare la stessa pagina affiancata.';
  }

  @override
  String get rigPhaseReady => 'Pronto';

  @override
  String get rigPhaseStarting => 'Avvio';

  @override
  String get rigPhaseParked => 'In pausa';

  @override
  String get rigPhaseClosing => 'Chiusura';

  @override
  String get rigPhaseClosed => 'Chiuso';

  @override
  String get rigPhaseFailed => 'Non riuscito';

  @override
  String get rigPhaseUnknown => 'Sconosciuto';

  @override
  String get rigNotAccelerated => 'Emulato';

  @override
  String get rigAudioListen => 'Ascolta la macchina';

  @override
  String get rigAudioMute => 'Silenzia la macchina';

  @override
  String get rigYouHaveControl => 'Hai il controllo';

  @override
  String get rigBackendAvailable => 'Disponibile';

  @override
  String get rigBackendUnavailable => 'Non disponibile';

  @override
  String get rigEgressNotEnforced =>
      'La rete non è isolata su questo backend — gestisce la propria connettività.';

  @override
  String get rigStartMachine => 'Avvia la macchina';

  @override
  String get rigStartHint =>
      'Avvia una VM usa e getta condivisa con i tuoi agenti per questa conversazione. Viene distrutta alla chiusura e nulla di ciò che accade al suo interno tocca il tuo computer.';

  @override
  String get rigStartAndroidHint =>
      'Si connette a un emulatore Android già in esecuzione sul server. L’accesso alla rete non è isolato.';

  @override
  String get rigStartIosHint =>
      'Crea un simulatore iOS temporaneo su un server macOS. Viene eliminato alla chiusura dell’ambiente di test; l’accesso alla rete non è isolato.';

  @override
  String get rigTechnicalDetails => 'Dettagli tecnici';

  @override
  String get rigStopMachine => 'Ferma la macchina';

  @override
  String get rigHomeButton => 'Home';

  @override
  String get rigRotateClockwise => 'Ruota in senso orario';

  @override
  String get rigRotateCounterclockwise => 'Ruota in senso antiorario';

  @override
  String get rigTakeScreenshot => 'Scatta uno screenshot';

  @override
  String get rigScreenshotSaved => 'Screenshot salvato';

  @override
  String rigScreenshotSaveFailed(String error) {
    return 'Impossibile salvare lo screenshot: $error';
  }

  @override
  String get rigSurfaceUnavailable =>
      'Questo server non può ospitare questo tipo di macchina.';

  @override
  String get rigTabNeedsConversation =>
      'Apri prima una conversazione: una macchina appartiene a una di esse, così tu e i tuoi agenti guardate lo stesso schermo.';

  @override
  String get ideMenuSectionTools => 'Strumenti';

  @override
  String get ideMenuSectionMachines => 'Macchine';

  @override
  String get ideMenuSectionReopen => 'Riapri';

  @override
  String get ideMenuSearchHint => 'Cerca';

  @override
  String get ideMenuNoMatches => 'Nessun risultato';

  @override
  String get rigMenuComputer => 'Computer';

  @override
  String get rigMenuBrowser => 'Browser';

  @override
  String get rigMenuAndroid => 'Android';

  @override
  String get rigMenuIosSimulator => 'Simulatore iOS';

  @override
  String rigLabelNumbered(String label, String suffix) {
    return '$label $suffix';
  }

  @override
  String ideCloseKeepTitle(String name) {
    return 'Chiudere $name?';
  }

  @override
  String get ideCloseKeepBodyMachine =>
      'La macchina resta in esecuzione in background: riaprila quando vuoi dalla barra laterale. Spegnila per liberare subito la memoria.';

  @override
  String get ideCloseKeepBodyShell =>
      'Il comando continua in background: riapri la shell quando vuoi dalla barra laterale. Terminala per fermare quello che sta facendo.';

  @override
  String get ideCloseKeepBodyAgent =>
      'L\'agente continua a lavorare in background: riapri la conversazione quando vuoi dalla barra laterale. Fermalo per terminare subito l\'esecuzione.';

  @override
  String get ideCloseKeepRunning => 'Lascia in esecuzione';

  @override
  String get ideCloseShutDownMachine => 'Spegni';

  @override
  String get ideCloseEndShell => 'Termina shell';

  @override
  String get ideCloseStopAgent => 'Ferma l\'agente';

  @override
  String get rigsSettingsSubtitle =>
      'Cosa può avviare questo server, le immagini di base che servono e le macchine in esecuzione';

  @override
  String get rigsCapabilitiesTitle => 'Questo server';

  @override
  String get rigInstallIosAutomation => 'Installa il bridge di automazione iOS';

  @override
  String get rigInstallingIosAutomation =>
      'Installazione del bridge di automazione iOS…';

  @override
  String get rigIosAutomationInstalled =>
      'Bridge di automazione iOS installato';

  @override
  String get rigsImagesTitle => 'Immagini di base';

  @override
  String get rigsImagesHint =>
      'Ogni rig si avvia da una di queste immagini in sola lettura. Ogni sessione scrive su uno strato usa e getta, così un rig non può mai cambiare il punto di partenza del successivo.';

  @override
  String get rigsRunningTitle => 'In esecuzione';

  @override
  String get rigsNoneRunning => 'Nessuna macchina in esecuzione.';

  @override
  String get rigsCustomImagesTitle =>
      'Immagini personalizzate (questo spazio di lavoro)';

  @override
  String get rigsCustomImagesHint =>
      'Punta il Terminale (VM) o il Browser (VM) alla tua immagine — estendi quelle predefinite con gli strumenti del tuo progetto, o usane una compatibile da un registry. Le nuove macchine la usano; quelle in esecuzione mantengono la loro. Vedi la guida ai rig per cosa deve fornire un\'immagine.';

  @override
  String get rigsCustomTerminalImageLabel => 'Immagine del Terminale (VM)';

  @override
  String get rigsCustomBrowserImageLabel => 'Immagine del Browser (VM)';

  @override
  String get rigsCustomImagePlaceholder =>
      'es. ghcr.io/acme/dev-shell:1.2 — vuoto per la predefinita';

  @override
  String get rigsCustomImageInvalid =>
      'Inserisci un riferimento di registry come repo/nome:tag. Percorsi locali e archivi non sono consentiti.';

  @override
  String get rigsCustomImageSaved =>
      'Salvato. Le nuove macchine avviano questa immagine; quelle in esecuzione mantengono la loro.';

  @override
  String get rigsEgressTitle => 'Uscita del browser (questo workspace)';

  @override
  String get rigsEgressHint =>
      'Host aggiuntivi raggiungibili dal browser isolato — uno per riga: un host esatto (api.example.com) o un carattere jolly per i suoi sottodomini (*.example.com). Il sito del prodotto resta sempre consentito. Le nuove macchine usano l\'elenco; quelle in esecuzione mantengono la loro.';

  @override
  String rigsEgressInvalid(String host) {
    return '\"$host\" non è un host valido.';
  }

  @override
  String get rigsEgressSaved =>
      'Salvato. Le nuove macchine browser ammettono questi host; quelle in esecuzione mantengono i loro.';

  @override
  String get rigImageInstalled => 'Installata';

  @override
  String get rigImageNotDownloaded => 'Non scaricata';

  @override
  String get rigImageNotPublished => 'Non pubblicata';

  @override
  String get rigImageNotPublishedHint =>
      'Non è ancora stata pubblicata un\'immagine per questo, quindi non c\'è nulla da scaricare. Importa un\'immagine disco compatibile per abilitarlo.';

  @override
  String get rigImageDownload => 'Scarica';

  @override
  String get rigImageDownloading => 'Download in corso…';

  @override
  String get rigImageImport => 'Importa';

  @override
  String get rigImageImportMessage =>
      'Percorso di un\'immagine disco qcow2 sul filesystem del server. Viene copiata nell\'archivio immagini, quindi il file può essere spostato dopo.';

  @override
  String get rigConnectingStream => 'Connessione al rig';

  @override
  String get rigStreamNotAllowed => 'Non hai accesso a questo rig.';

  @override
  String get rigStreamNotRunning => 'Questo rig non è più in esecuzione.';

  @override
  String get rigStreamNeedsFfmpeg =>
      'La vista dal vivo richiede ffmpeg su questo host. Installa ffmpeg e riapri la scheda.';

  @override
  String get rigStreamNeedsScreenCapture =>
      'La vista dal vivo richiede la registrazione dello schermo. Concedila a Control Center in Impostazioni di Sistema e riapri la scheda.';

  @override
  String get rigStreamEnded => 'La vista dal vivo è terminata.';

  @override
  String get rigStreamFailed => 'Impossibile aprire la vista dal vivo.';

  @override
  String get rigStreamDisconnected => 'Nessuna connessione a un server.';

  @override
  String rigDropSendingOne(String name) {
    return 'Copia di «$name» nella macchina…';
  }

  @override
  String rigDropSendingMany(int count) {
    return 'Copia di $count file nella macchina…';
  }

  @override
  String get rigTerminalDropSending => 'Copia nella macchina…';

  @override
  String get rigTerminalPasteImage =>
      'Immagine incollata salvata nella macchina';

  @override
  String get rigPortsTitle => 'Porte inoltrate';

  @override
  String get rigPortsTooltip => 'Porte aperte in questa macchina';

  @override
  String get rigPortsEmpty =>
      'Nulla è in ascolto ancora. Avvia un server nel terminale — un dev server sulla porta 3000 appare qui.';

  @override
  String get rigPortsAdd => 'Aggiungi porta';

  @override
  String get rigPortsAddHint => 'Porta guest da inoltrare (es. 3000)';

  @override
  String get rigPortsAutoForward => 'Inoltro automatico delle porte';

  @override
  String get rigPortsCopyUrl => 'Copia URL locale';

  @override
  String rigPortsCopiedUrl(String url) {
    return '$url copiato';
  }

  @override
  String get rigPortsStopForward => 'Interrompi l\'inoltro';

  @override
  String get rigPortsExposeLan => 'Condividi sulla rete locale';

  @override
  String get rigPortsLanPrivate => 'Solo locale';

  @override
  String get rigPortsLanShared => 'Sulla rete';

  @override
  String get rigPortsSetDomain => 'Imposta un dominio browser (.test)';

  @override
  String get rigPortsDomainHint =>
      'Dominio per il Browser (VM), es. myapp.test — raggiungibile lì, non sull\'host';

  @override
  String get rigPortsProcessUnknown => 'processo sconosciuto';

  @override
  String get rigPortsInactive => 'non in ascolto';

  @override
  String get rigPortsTooltipHost => 'Porte aperte in questo terminale';

  @override
  String get rigPortsEmptyHost =>
      'Niente è in ascolto in questo terminale. Avvia un server e compare qui.';

  @override
  String get rigPortsAddHintHost => 'Porta da mappare (es. 5173)';

  @override
  String get rigPortsLocalPortHint => 'Porta locale (facoltativa)';

  @override
  String rigPortsDestDesktop(int port) {
    return 'localhost:$port';
  }

  @override
  String rigPortsDestBrowser(int port) {
    return 'localhost:$port nel browser (VM)';
  }

  @override
  String get rigPortsDestBrowserUnreachable => 'browser (VM) non collegato';

  @override
  String rigPortsDestAndroid(int port) {
    return 'localhost:$port su Android';
  }

  @override
  String get rigPortsDestAndroidUnreachable => 'Android non collegato';

  @override
  String rigImagesMissing(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count immagini di base da scaricare',
      one: '1 immagine di base da scaricare',
    );
    return '$_temp0';
  }

  @override
  String get guardrailDecisionAllow => 'Consenti';

  @override
  String get guardrailDecisionPrompt => 'Chiedi prima';

  @override
  String get guardrailDecisionDeny => 'Nega';

  @override
  String get guardrailSourceThisScope => 'Questo ambito';

  @override
  String get guardrailSourceDefault => 'Predefinito';

  @override
  String get guardrailSourcePreset => 'Preimpostazione della modalità';

  @override
  String get guardrailSourceInherited => 'Ereditato';

  @override
  String get guardrailClearToInherited => 'Ripristina al valore ereditato';

  @override
  String get guardrailWhatIf => 'E se?';

  @override
  String get guardrailWhatIfDescription =>
      'Scopri come le regole attuali risolverebbero un\'azione, con la stessa logica applicata agli agenti.';

  @override
  String get guardrailProbeActionLabel => 'Azione';

  @override
  String get guardrailProbeCommandLabel => 'Comando (facoltativo)';

  @override
  String get guardrailProbeCommandHint => 'es. git push origin main';

  @override
  String get guardrailProbeSpaceLabel => 'Spazio (facoltativo)';

  @override
  String get guardrailProbeNone => 'Nessuno';

  @override
  String get guardrailProbeModeLabel => 'Modalità';

  @override
  String get guardrailProbeResult => 'Risultato';

  @override
  String get guardrailProbeSource => 'Origine:';

  @override
  String get guardrailAdapterHarness => 'Harness integrato';

  @override
  String get guardrailAdapterClaudeCli => 'Claude CLI';

  @override
  String get obsStatCost => 'costo';

  @override
  String obsStatDelegatedCost(String amount) {
    return '+$amount delegato';
  }

  @override
  String get obsStatDuration => 'durata';

  @override
  String get obsStatTokens => 'token';

  @override
  String get obsStatTools => 'strumenti';

  @override
  String get openAgentActivity => 'Apri attività';

  @override
  String get navCalendar => 'Calendario';

  @override
  String get serverConnection => 'Connessione al server';

  @override
  String get serverModeLocal => 'Esegui in questa app';

  @override
  String get serverModeLocalDescription =>
      'Control Center esegue il proprio server su questo computer e mantiene i tuoi dati in locale.';

  @override
  String get serverRemoteUrl => 'URL del server';

  @override
  String get serverRemoteDeviceId => 'ID dispositivo';

  @override
  String get serverRemotePairingKey => 'Chiave di abbinamento';

  @override
  String get serverRemotePairingKeyHint =>
      'Incolla la chiave di abbinamento dal server remoto';

  @override
  String get serverSetupInviteCode => 'Codice di invito';

  @override
  String get serverSetupInviteCodeHint =>
      'Incolla un codice di invito monouso (lascia vuoto per usare una chiave di associazione)';

  @override
  String get serverDiscoveryTooltip => 'Trova server sulla tua rete';

  @override
  String get serverDiscoveryTitle => 'Server sulla tua rete';

  @override
  String get serverDiscoverySearching => 'Ricerca dei server…';

  @override
  String get serverDiscoveryEmpty =>
      'Nessun server trovato. Verifica che il server sia in esecuzione e che questo dispositivo possa raggiungerlo, quindi riprova la ricerca.';

  @override
  String get serverDiscoveryRefresh => 'Cerca di nuovo';

  @override
  String get serverListActive => 'Attivo';

  @override
  String get serverListSwitch => 'Passa';

  @override
  String get serverListAddTitle => 'Aggiungi server';

  @override
  String get serverListRemoveActiveHint =>
      'Passa a un altro server prima di rimuovere questo.';

  @override
  String get serverSwitchFailedTitle => 'Impossibile cambiare server';

  @override
  String get serverListInsecureBadge => 'Non sicuro';

  @override
  String get connectionPathLocal => 'Locale';

  @override
  String get connectionPathLan => 'LAN';

  @override
  String get connectionPathTailnet => 'Tailnet';

  @override
  String get shutdownTitle => 'Arresto in corso';

  @override
  String get shutdownSubtitle => 'Chiusura del server locale';

  @override
  String get shutdownServiceApprovals => 'Approvazioni';

  @override
  String get shutdownServiceBackgroundJobs => 'Attività in background';

  @override
  String get shutdownServiceScheduler => 'Pianificatore di attività';

  @override
  String get shutdownServiceCalendar => 'Sincronizzazione calendario';

  @override
  String get shutdownServiceWeather => 'Meteo';

  @override
  String get shutdownServiceSoundscape => 'Paesaggio sonoro';

  @override
  String get shutdownServiceMeetings => 'Riunioni';

  @override
  String get shutdownServiceVoiceModels => 'Modelli vocali';

  @override
  String get shutdownServiceNetworking => 'Rete';

  @override
  String get shutdownServicePresence => 'Presenza';

  @override
  String get shutdownServiceDataSync => 'Sincronizzazione dati';

  @override
  String get shutdownServiceDeviceRelay => 'Relay dispositivi';

  @override
  String get shutdownServiceMcpConnections => 'Connessioni MCP';

  @override
  String get shutdownServiceCodeEditors => 'Editor di codice';

  @override
  String get serverSharingTitle => 'Condividi questo server';

  @override
  String get serverSharingDescription =>
      'Rendi questo server raggiungibile dagli altri tuoi dispositivi. Nulla viene esposto pubblicamente finché non attivi un tunnel qui sotto. Gli inviti di abbinamento includono automaticamente gli indirizzi attuali del server; creali nelle impostazioni dell\'area di lavoro.';

  @override
  String get serverSharingUnavailable =>
      'I controlli di condivisione non sono disponibili su questo server.';

  @override
  String get serverSharingMdnsLabel => 'Rilevamento LAN';

  @override
  String get serverSharingMdnsOn =>
      'Questo server viene annunciato sulla rete locale (mDNS)';

  @override
  String get serverSharingMdnsOff =>
      'Questo server non viene annunciato sulla rete locale (mDNS)';

  @override
  String get serverSharingTunnelLabel => 'Tunnel';

  @override
  String get serverSharingTunnelHelper =>
      'Attivare un tunnel rende questo server raggiungibile da internet. L\'esposizione pubblica è facoltativa e disattivata per impostazione predefinita.';

  @override
  String get serverSharingProviderOff => 'Disattivato';

  @override
  String get serverSharingProviderCloudflared => 'Cloudflared';

  @override
  String get serverSharingProviderNgrok => 'ngrok';

  @override
  String get serverSharingProviderTailscale => 'Tailscale';

  @override
  String get serverSharingPublicUrlLabel => 'URL pubblico';

  @override
  String get serverSharingTunnelStarting => 'Avvio del tunnel…';

  @override
  String serverSharingTunnelError(String error) {
    return 'Errore del tunnel: $error';
  }

  @override
  String get serverSharingTunnelUpNoUrl =>
      'Il tunnel è attivo. Raggiungilo tramite il nome host DNS configurato.';

  @override
  String get serverSharingRelayLabel => 'Inoltro';

  @override
  String serverSharingRelayUsage(String amount) {
    return 'Inoltrato questo mese: $amount';
  }

  @override
  String serverSharingRelaySessions(int count) {
    return 'Sessioni di inoltro attive: $count';
  }

  @override
  String get serverSharingUpdateFailedTitle =>
      'Impossibile aggiornare la condivisione';

  @override
  String get pairNewClient => 'Associa un nuovo client';

  @override
  String get pairClientNameHint =>
      'Assegna un nome a questo client (es. Portatile di lavoro)';

  @override
  String get pairClientTypeWeb => 'Browser web';

  @override
  String get pairClientTypeDesktop => 'App desktop';

  @override
  String get pairClientTypePhone => 'Telefono';

  @override
  String get pairAction => 'Associa';

  @override
  String get revoke => 'Revoca';

  @override
  String get pairCredentialsIntro =>
      'Collega il nuovo client con questi dati, o apri il link su di esso.';

  @override
  String get pairLinkLabel => 'Link';

  @override
  String get pairScanQr =>
      'Inquadra questo codice QR con la fotocamera del telefono per associarlo.';

  @override
  String get pairServerUnreachableTitle => 'Non raggiungibile';

  @override
  String get pairServerUnreachable =>
      'Gli altri dispositivi non possono raggiungere questo server direttamente, quindi un nuovo client non può connettersi. Imposta l\'URL pubblico del server per associare altri client.';

  @override
  String get serverSetupRunLocal => 'Esegui in questa app';

  @override
  String get serverSetupConnect => 'Connetti';

  @override
  String get serverSetupInvalidUrl =>
      'Inserisci un URL del server ws:// o wss:// valido.';

  @override
  String get serverSetupCouldNotConnect => 'Impossibile connettersi';

  @override
  String get serverSetupErrorUnreachable =>
      'Impossibile raggiungere il server. Verifica che sia in esecuzione e che questo dispositivo possa contattarlo (stessa rete o relay).';

  @override
  String get serverSetupErrorIdentityMismatch =>
      'L\'identità del server non corrisponde a quella salvata su questo dispositivo. Se il server è stato reinstallato o reimpostato, rimuovi il server salvato ed esegui di nuovo l\'associazione.';

  @override
  String get serverSetupErrorAuthRejected =>
      'Il server ha rifiutato questo dispositivo. Verifica che la chiave di associazione e l\'id del dispositivo corrispondano a quelli emessi dal server.';

  @override
  String get serverSetupErrorInviteRejected =>
      'Questo codice invito non è valido o è scaduto. Chiedine uno nuovo.';

  @override
  String get serverSetupErrorGeneric =>
      'Si è verificato un problema durante la connessione. Espandi i dettagli tecnici qui sotto per maggiori informazioni.';

  @override
  String get serverSetupErrorDetails => 'Dettagli tecnici';

  @override
  String get serverActivityTitle => 'Attività del server';

  @override
  String get serverActivityStarting => 'Avvio del server locale…';

  @override
  String get serverActivityConnecting => 'Connessione al server…';

  @override
  String get serverActivityStartFailed => 'Impossibile avviare il server';

  @override
  String get serverActivityDownloadFailed => 'Download non riuscito';

  @override
  String get serverActivityStatusUnavailable =>
      'Impossibile leggere lo stato del modello';

  @override
  String get serverActivityPreparingModel => 'Preparazione del modello…';

  @override
  String get serverActivityPortInUse =>
      'La porta del server è già in uso. Arresta l\'altro processo o scegli un\'altra porta sul server.';

  @override
  String get serverActivityStartFailedHint =>
      'Controlla i dettagli tecnici, poi riprova dalla configurazione del server.';

  @override
  String calendarMoreEvents(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count altri',
      one: '1 altro',
    );
    return '$_temp0';
  }

  @override
  String calendarAllDayEventCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count eventi',
      one: '1 evento',
    );
    return '$_temp0';
  }

  @override
  String get calendarCollapseAllDay => 'Comprimi gli eventi di tutto il giorno';

  @override
  String get calendarExpandAllDay => 'Espandi gli eventi di tutto il giorno';

  @override
  String get calendarViewMonth => 'Mese';

  @override
  String get calendarViewWeek => 'Settimana';

  @override
  String get calendarViewAgenda => 'Agenda';

  @override
  String get calendarConnectGoogle => 'Collega Google Calendar';

  @override
  String get calendarConnectDescription =>
      'Sincronizza il tuo Google Calendar per vedere gli eventi qui e ricevere avvisi prima dell\'inizio delle riunioni.';

  @override
  String get calendarDisconnect => 'Disconnetti';

  @override
  String get calendarReconnect => 'Riconnetti';

  @override
  String get calendarEmptyNoEvents => 'Nessun evento in questo intervallo';

  @override
  String get calendarJoinMeet => 'Partecipa alla riunione';

  @override
  String get calendarJoinAndRecord => 'Partecipa e registra';

  @override
  String get calendarRecordFailed => 'Impossibile avviare la registrazione';

  @override
  String get calendarFromCalendar => 'Dal calendario';

  @override
  String get calendarLinkedMeeting => 'Riunione collegata';

  @override
  String get calendarToday => 'Oggi';

  @override
  String get calendarAllDay => 'Tutto il giorno';

  @override
  String calendarWeekNumber(int number) {
    return 'Settimana $number';
  }

  @override
  String get calendarPreviousPeriod => 'Precedente';

  @override
  String get calendarNextPeriod => 'Successivo';

  @override
  String calendarLastSynced(String time) {
    return 'Sincronizzato $time';
  }

  @override
  String get calendarNeverSynced => 'Non ancora sincronizzato';

  @override
  String get calendarSyncing => 'Sincronizzazione…';

  @override
  String get calendarViewDay => 'Giorno';

  @override
  String get calendarShow => 'Mostra';

  @override
  String get calendarHide => 'Nascondi';

  @override
  String get calendarRsvpGoing => 'Parteciperai?';

  @override
  String get calendarRsvpYes => 'Sì';

  @override
  String get calendarRsvpNo => 'No';

  @override
  String get calendarRsvpMaybe => 'Forse';

  @override
  String get calendarRsvpFailed => 'Impossibile aggiornare la tua risposta';

  @override
  String get calendarNewEvent => 'Nuovo evento';

  @override
  String get calendarComposerTitleHint => 'Aggiungi un titolo';

  @override
  String get calendarComposerStarts => 'Inizio';

  @override
  String get calendarComposerEnds => 'Fine';

  @override
  String get calendarComposerDate => 'Data';

  @override
  String get calendarComposerEndDate => 'Ultimo giorno';

  @override
  String get calendarComposerGuestsHint => 'Aggiungi invitati via email';

  @override
  String get calendarComposerMeet => 'Aggiungi un link di Google Meet';

  @override
  String get calendarComposerLocationHint => 'Aggiungi una posizione';

  @override
  String get calendarComposerDescriptionHint => 'Aggiungi una descrizione';

  @override
  String get calendarComposerCalendar => 'Calendario';

  @override
  String get calendarComposerTitleRequired =>
      'Aggiungi un titolo per salvare l\'evento';

  @override
  String get calendarComposerInvalidGuests =>
      'Uno degli indirizzi email degli invitati non è valido';

  @override
  String get calendarComposerEndBeforeStart =>
      'L\'evento deve finire dopo l\'inizio';

  @override
  String get calendarComposerSaveFailed =>
      'Impossibile creare l\'evento. Riprova.';

  @override
  String get calendarComposerGuestsNotified =>
      'Gli invitati ricevono un invito via email da Google.';

  @override
  String get calendarDeleteEvent => 'Elimina evento';

  @override
  String calendarDeleteConfirmTitle(String title) {
    return 'Eliminare «$title»?';
  }

  @override
  String get calendarDeleteConfirmBody => 'Viene rimosso da Google Calendar.';

  @override
  String get calendarDeleteConfirmGuests =>
      'Viene rimosso da Google Calendar e tutti gli invitati ricevono la notifica di annullamento.';

  @override
  String get calendarDeleteConfirmInvite =>
      'Viene rimosso solo dal tuo calendario. L\'organizzatore e gli altri invitati lo mantengono.';

  @override
  String get calendarDeleteConfirmRecurring =>
      'Viene eliminata solo questa occorrenza; il resto della serie resta.';

  @override
  String get calendarDeleteFailed =>
      'Impossibile eliminare l\'evento. Riprova.';

  @override
  String get calendarMoveFailed =>
      'Impossibile spostare l\'evento. È tornato nella posizione originale.';

  @override
  String get activityCreatedCalendarEvent =>
      'Ha creato un evento di calendario';

  @override
  String get activityMovedCalendarEvent =>
      'Ha spostato un evento di calendario';

  @override
  String get activityDeletedCalendarEvent =>
      'Ha eliminato un evento di calendario';

  @override
  String get calendarAddAccount => 'Aggiungi account calendario';

  @override
  String get calendarSettingsTitle => 'Google Calendar';

  @override
  String get calendarSettingsDescription =>
      'Collega un account Google per sincronizzare gli eventi in questo spazio. Questi calendari sono tuoi qui.';

  @override
  String get calendarSyncNow => 'Sincronizza ora';

  @override
  String get calendarNoWorkspace =>
      'Seleziona uno spazio di lavoro per vedere il suo calendario';

  @override
  String get notificationMeetingStartsSoon => 'Riunione in arrivo';

  @override
  String get notifyMeetingStartsSoon =>
      'Quando una riunione del calendario sta per iniziare';

  @override
  String get notificationCalendarAuthExpiredTitle => 'Calendario disconnesso';

  @override
  String notificationCalendarAuthExpiredBody(String email) {
    return 'Riconnetti $email per riprendere la sincronizzazione';
  }

  @override
  String get notificationCalendarAuthExpiredBodyNoEmail =>
      'Riconnetti il tuo calendario per riprendere la sincronizzazione';

  @override
  String get notifyCalendarAuthExpired =>
      'Quando un account del calendario deve essere riconnesso';

  @override
  String get notificationRigStatusChanged => 'Aggiornamenti sui recinti';

  @override
  String get notifyRigStatusChanged =>
      'Quando un recinto viene preso in carico, recuperato o fallisce';

  @override
  String get notificationRigTakenOver => 'Recinto preso in carico';

  @override
  String get notificationRigTakenOverBody =>
      'Una persona sta guidando la macchina; l\'agente può osservare ma non agire.';

  @override
  String get notificationRigReleased => 'Controllo del recinto rilasciato';

  @override
  String get notificationRigReleasedBody =>
      'L\'agente ha di nuovo la macchina.';

  @override
  String get notificationRigReclaimed => 'Recinto recuperato';

  @override
  String get notificationRigReclaimedBodyIdle =>
      'È rimasta inattiva, quindi la macchina è stata chiusa per liberare memoria.';

  @override
  String get notificationRigReclaimedBodyTtl =>
      'Ha raggiunto il suo limite di tempo ed è stata chiusa.';

  @override
  String get notificationRigFailed => 'Recinto non riuscito';

  @override
  String get notificationRigFailedBody =>
      'L\'hypervisor è morto sotto di essa. Riapri la macchina per continuare.';

  @override
  String get calendarAlertLeadTime => 'Anticipo dell\'avviso';

  @override
  String get calendarAlertLeadTimeSubtitle =>
      'Quanto tempo prima di una riunione avvisarti';

  @override
  String calendarConnectedAs(String email) {
    return 'Connesso come $email';
  }

  @override
  String calendarAttendeesCount(int count) {
    return '$count partecipanti';
  }

  @override
  String get calendarEventLabel => 'Evento';

  @override
  String get calendarRecurring => 'Evento ricorrente';

  @override
  String get calendarGoogleMeet => 'Google Meet';

  @override
  String get calendarOrganizer => 'Organizzatore';

  @override
  String get calendarYou => 'Tu';

  @override
  String get calendarShowFewer => 'Mostra meno';

  @override
  String get calendarRsvpAwaiting => 'In attesa';

  @override
  String calendarParticipantsCount(int count) {
    return '$count partecipanti';
  }

  @override
  String calendarSeeAllParticipants(int count) {
    return 'Vedi tutti i $count partecipanti';
  }

  @override
  String calendarRsvpCountYes(int count) {
    return '$count sì';
  }

  @override
  String calendarRsvpCountNo(int count) {
    return '$count no';
  }

  @override
  String calendarRsvpCountMaybe(int count) {
    return '$count forse';
  }

  @override
  String calendarRsvpCountAwaiting(int count) {
    return '$count in attesa';
  }

  @override
  String calendarLeadMinutesOption(int count) {
    return '$count minuti';
  }

  @override
  String get openInEditorPrompt => 'In quale editor aprire?';

  @override
  String openInIde(String editor) {
    return 'Apri in $editor';
  }

  @override
  String failedToOpenInIde(String editor, String error) {
    return 'Impossibile aprire $editor: $error';
  }

  @override
  String get profileSearchHint => 'Cerca pull request…';

  @override
  String get stopAgentRun => 'Interrompi esecuzione';

  @override
  String get stopAgentRunConfirm =>
      'Interrompere questa esecuzione? Il lavoro in corso andrà perso.';

  @override
  String get inProgress => 'In corso';

  @override
  String get drafts => 'Bozze';

  @override
  String get sortOldest => 'Meno recenti';

  @override
  String get sortLargest => 'Più grandi';

  @override
  String get prFilterTooltip => 'Filtra';

  @override
  String prFilterActiveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count filtri attivi',
      one: '1 filtro attivo',
    );
    return '$_temp0';
  }

  @override
  String get prFilterAddFilter => 'Aggiungi filtro…';

  @override
  String get prFilterFieldHint => 'Filtra…';

  @override
  String get prFilterCategoryStatus => 'Stato';

  @override
  String get prFilterCategoryAuthor => 'Autore';

  @override
  String get prFilterCategoryReviewer => 'Revisori';

  @override
  String get prFilterCategoryContent => 'Contenuto';

  @override
  String get prFilterCategoryRepoOwner => 'Proprietario della repository';

  @override
  String get prFilterCategoryRepoName => 'Nome della repository';

  @override
  String get prFilterCategoryOpenedDate => 'Data di apertura';

  @override
  String get prFilterCategoryUpdatedDate => 'Data di aggiornamento';

  @override
  String get prFilterQuickToReview => 'Rapida da revisionare';

  @override
  String get prFilterClearAll => 'Cancella filtri';

  @override
  String prFilterMatchCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pull request',
      one: '1 pull request',
    );
    return '$_temp0';
  }

  @override
  String prFilterHiddenOptions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count opzioni che non corrispondono ad alcuna pull request',
      one: '1 opzione che non corrisponde ad alcuna pull request',
    );
    return '$_temp0';
  }

  @override
  String get prFilterContentHint => 'Il titolo o il corpo contiene…';

  @override
  String get prFilterNoOptions => 'Nessuna opzione corrispondente';

  @override
  String get prFilterChipIs => 'è';

  @override
  String get prFilterChipIsAnyOf => 'è uno di';

  @override
  String get prFilterChipContains => 'contiene';

  @override
  String get prFilterChipSince => 'da';

  @override
  String get prFilterAddFilterButton => 'Aggiungi filtro';

  @override
  String prFilterClearCategory(String category) {
    return 'Cancella filtro $category';
  }

  @override
  String get prFilterCurrentUser => 'Utente corrente';

  @override
  String get prStatusDraft => 'Bozza';

  @override
  String get prStatusOpen => 'Aperta';

  @override
  String get prStatusInReview => 'In revisione';

  @override
  String get prStatusChangesRequested => 'Modifiche richieste';

  @override
  String get prStatusApproved => 'Approvato';

  @override
  String get prStatusMerged => 'Unita';

  @override
  String get prStatusClosed => 'Chiuso';

  @override
  String get prDateWindowDay => '1 giorno fa';

  @override
  String get prDateWindowThreeDays => '3 giorni fa';

  @override
  String get prDateWindowWeek => '1 settimana fa';

  @override
  String get prDateWindowMonth => '1 mese fa';

  @override
  String get prDateWindowThreeMonths => '3 mesi fa';

  @override
  String get prDateWindowSixMonths => '6 mesi fa';

  @override
  String get prDateWindowYear => '1 anno fa';

  @override
  String get prDisplayOptions => 'Opzioni di visualizzazione';

  @override
  String get prDisplayGrouping => 'Raggruppamento';

  @override
  String get prDisplayOrdering => 'Ordinamento';

  @override
  String get prDisplayShowDrafts => 'Mostra bozze';

  @override
  String get prDisplayMergedWindow => 'Finestra di fusione';

  @override
  String get prDisplayMergedWindowDay => 'Ultimo giorno';

  @override
  String get prDisplayMergedWindowWeek => 'Ultima settimana';

  @override
  String get prDisplayMergedWindowMonth => 'Ultimo mese';

  @override
  String get prDisplayProperties => 'Proprietà di visualizzazione';

  @override
  String get prGroupingRepository => 'Repository';

  @override
  String get prGroupingAuthor => 'Autore';

  @override
  String get prGroupingStatus => 'Stato';

  @override
  String get prGroupingNone => 'Nessun raggruppamento';

  @override
  String get prPropertyRepository => 'Repository';

  @override
  String get prPropertyId => 'ID';

  @override
  String get prPropertyBranch => 'Branch';

  @override
  String get prPropertyUpdated => 'Aggiornato';

  @override
  String get prPropertyAuthor => 'Autore';

  @override
  String get prPropertyChecks => 'Controlli';

  @override
  String get prPropertyDiff => 'Diff';

  @override
  String get prPropertyComments => 'Commenti';

  @override
  String get keybindingOpenFilterMenu => 'Apri il menu dei filtri';

  @override
  String countSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count selezionate',
      one: '1 selezionata',
    );
    return '$_temp0';
  }

  @override
  String get summary => 'Riepilogo';

  @override
  String get kbMove => 'muovi';

  @override
  String get kbSearch => 'cerca';

  @override
  String get kbViewed => 'visto';

  @override
  String get kbCollapse => 'comprimi';

  @override
  String get appearance => 'Aspetto';

  @override
  String get appearanceSettingsDescription => 'Tema, lingua e tipografia.';

  @override
  String get notificationsSettingsDescription =>
      'Scegli quali eventi degli agenti e degli spazi di lavoro ti notificano.';

  @override
  String get advanced => 'Avanzate';

  @override
  String get accounts => 'Account';

  @override
  String get mcpServers => 'Server MCP';

  @override
  String get remoteControlAndDevices => 'Controllo remoto e dispositivi';

  @override
  String get remoteControlAndDevicesSettingsDescription =>
      'Associa telefoni e configura il server di controllo remoto.';

  @override
  String get voiceAndMeetingsSettingsDescription =>
      'I modelli di voce e diarizzazione ospitati da questo server.';

  @override
  String get needsSetupLabel => 'Configurazione necessaria';

  @override
  String get collapseSidebar => 'Comprimi la barra laterale';

  @override
  String get expandSidebar => 'Espandi la barra laterale';

  @override
  String get filterSpacesHint => 'Filtra i spazi';

  @override
  String noSpacesMatch(String query) {
    return 'Nessun spazio corrisponde a «$query»';
  }

  @override
  String get privacy => 'Privacy';

  @override
  String get sendDiffContentTitle =>
      'Invia il contenuto del diff all\'adattatore IA';

  @override
  String get diffSharingOnSubtitle =>
      'Le righe di diff non elaborate sono incluse nei prompt degli agenti per una revisione più approfondita.';

  @override
  String get diffSharingOffSubtitle =>
      'Gli agenti usano solo metadati strutturati (percorsi dei file, numeri di riga, descrizione della PR); nessun codice non elaborato lascia l\'app.';

  @override
  String get errorReportingTitle => 'Condividi i rapporti di arresto anomalo';

  @override
  String get errorReportingOnSubtitle =>
      'I diagnostici di arresto anomalo, errore e prestazioni vengono inviati per aiutare a correggere i bug.';

  @override
  String get errorReportingOffSubtitle =>
      'I diagnostici sono disattivati. Non viene inviato alcun rapporto di arresto anomalo o di errore.';

  @override
  String get onboardingDiagnosticsTitle => 'Aiuta a migliorare Control Center';

  @override
  String get onboardingDiagnosticsSubtitle =>
      'Invia diagnostici di arresto anomalo, errore e prestazioni per aiutarci a risolvere i problemi più velocemente. Puoi modificare questa impostazione in qualsiasi momento in Impostazioni → Privacy.';

  @override
  String get usageAnalyticsTitle => 'Condividi le statistiche di utilizzo';

  @override
  String get usageAnalyticsOnSubtitle =>
      'Tutti i client di questo server inviano eventi di utilizzo pseudonimizzati (schermate, azioni, conteggi). Mai nomi, contenuto dei messaggi, percorsi di file o indirizzi email.';

  @override
  String get usageAnalyticsOffSubtitle =>
      'Le statistiche di utilizzo sono disattivate. Nessun client di questo server invia eventi di utilizzo.';

  @override
  String get usageAnalyticsManagedOnSubtitle =>
      'I client di questo server inviano eventi di utilizzo pseudonimizzati. Solo l\'operatore del server può modificarlo.';

  @override
  String get usageAnalyticsManagedOffSubtitle =>
      'Le statistiche di utilizzo sono disattivate su questo server. Solo l\'operatore del server può modificarlo.';

  @override
  String get onboardingUsageAnalyticsSubtitle =>
      'Invia eventi di utilizzo pseudonimizzati da tutti i client di questo server per farci capire quali funzionalità sono utili. Mai nomi, contenuto dei messaggi, percorsi di file o indirizzi email. Puoi modificare questa impostazione in qualsiasi momento in Impostazioni → Privacy.';

  @override
  String get blocked => 'Bloccato';

  @override
  String get idle => 'Inattivo';

  @override
  String get noRunsYet => 'Nessuna esecuzione';

  @override
  String get copyPath => 'Copia percorso';

  @override
  String get copyRelativePath => 'Copia percorso relativo';

  @override
  String get nameRequired => 'Il nome è obbligatorio';

  @override
  String get import => 'Importa';

  @override
  String watchVideoOn(String provider) {
    return 'Guarda il video su $provider';
  }

  @override
  String get branchTemplate => 'Modello di nome del branch';

  @override
  String get branchTemplateDescription =>
      'Schema del branch creato quando un ticket viene avviato in un worktree isolato.';

  @override
  String branchTemplatePreview(String example) {
    return 'Esempio: $example';
  }

  @override
  String get deletePipelineRun => 'Elimina esecuzione della pipeline';

  @override
  String deletePipelineRunConfirm(String pipeline) {
    return 'Eliminare questa esecuzione di «$pipeline»? Questa azione non può essere annullata.';
  }

  @override
  String errorDeletingPipelineRun(String error) {
    return 'Errore durante l\'eliminazione dell\'esecuzione della pipeline: $error';
  }

  @override
  String get deleteTicket => 'Elimina ticket';

  @override
  String get ticketStartNeedsSpace => 'Nessuno spazio in cui lavorare';

  @override
  String get ticketStartWithAi => 'Avvia con l’IA';

  @override
  String get ticketOpenConversation => 'Apri conversazione';

  @override
  String get ticketStartNoModelTitle => 'Nessun modello predefinito';

  @override
  String get ticketStartNoModelBody =>
      'Avviare un ticket con l’IA usa il modello predefinito dello spazio di lavoro, che però non è impostato. Scegline uno nelle Impostazioni, poi riprova.';

  @override
  String get ticketStartOpenModels => 'Apri impostazioni dei modelli';

  @override
  String deleteTicketConfirm(String title) {
    return 'Eliminare «$title»? Questa azione non può essere annullata.';
  }

  @override
  String errorDeletingTicket(String error) {
    return 'Errore durante l\'eliminazione del ticket: $error';
  }

  @override
  String deleteWorkspaceConfirm(String name) {
    return 'Eliminare «$name»? I repository collegati sul disco non vengono toccati.';
  }

  @override
  String errorDeletingWorkspace(String error) {
    return 'Errore durante l\'eliminazione dell\'area di lavoro: $error';
  }

  @override
  String get indexCode => 'Indicizza codice';

  @override
  String get indexNoGrammars => 'Grammatiche del codice non installate';

  @override
  String get indexFailed => 'Indicizzazione non riuscita';

  @override
  String indexedSymbolsCount(int count) {
    return '$count simboli indicizzati';
  }

  @override
  String get nodeConfigReducer => 'Riduttore';

  @override
  String get nodeConfigReducerHelp =>
      'Come unire quando questa chiave di output ha già un valore';

  @override
  String get nodeConfigTimeoutMs => 'Timeout (ms)';

  @override
  String get nodeConfigRetryAttempts => 'Tentativi di riprova';

  @override
  String get nodeConfigContinueOnFail =>
      'Continua se questo passaggio fallisce';

  @override
  String get nodeConfigOutputSchema => 'Schema di output (JSON)';

  @override
  String get nodeConfigOutputSchemaHelp =>
      'Schema JSON che l\'output del passaggio deve rispettare';

  @override
  String get nodeConfigBackupRetentionDays =>
      'Elimina backup più vecchi di (giorni)';

  @override
  String get nodeConfigBackupRetentionDaysHelp =>
      'Vengono eliminati solo i backup di questo spazio di lavoro. Inserisci un numero di giorni positivo.';

  @override
  String get diffLineDisplay => 'Righe lunghe nei diff';

  @override
  String get diffLineDisplayDescription =>
      'Manda a capo le righe lunghe o falle scorrere orizzontalmente';

  @override
  String get diffLineWrap => 'A capo';

  @override
  String get diffLineScroll => 'Scorrimento orizzontale';

  @override
  String get actions => 'Azioni';

  @override
  String get activate => 'Attiva';

  @override
  String get activity => 'Attività';

  @override
  String get activitySearchHint => 'Cerca nell\'attività';

  @override
  String get activityNoMatches => 'Nessuna attività corrisponde ai tuoi filtri';

  @override
  String activityPageRange(int start, int end, int total) {
    return '$start–$end di $total';
  }

  @override
  String get activityPreviousPage => 'Pagina precedente';

  @override
  String get activityNextPage => 'Pagina successiva';

  @override
  String get activityNetworkLocal => 'Localhost';

  @override
  String activityFilterIp(String ip) {
    return 'IP $ip';
  }

  @override
  String activityFilterCountry(String country) {
    return 'Paese $country';
  }

  @override
  String get activitySavedWorkspaceLogo =>
      'Ha salvato il logo dell\'area di lavoro';

  @override
  String activityVerbCreated(String target) {
    return 'Ha creato $target';
  }

  @override
  String activityVerbUpdated(String target) {
    return 'Ha aggiornato $target';
  }

  @override
  String activityVerbDeleted(String target) {
    return 'Ha eliminato $target';
  }

  @override
  String activityVerbAdded(String target) {
    return 'Ha aggiunto $target';
  }

  @override
  String activityVerbRemoved(String target) {
    return 'Ha rimosso $target';
  }

  @override
  String activityVerbInvited(String target) {
    return 'Ha invitato $target';
  }

  @override
  String activityVerbChanged(String target) {
    return 'Ha modificato $target';
  }

  @override
  String activityVerbStarted(String target) {
    return 'Ha avviato $target';
  }

  @override
  String activityVerbStopped(String target) {
    return 'Ha arrestato $target';
  }

  @override
  String activityVerbWrote(String target) {
    return 'Ha scritto $target';
  }

  @override
  String get activityTargetAgent => 'un agente';

  @override
  String get activityTargetTicket => 'un ticket';

  @override
  String get activityTargetWorkspace => 'un\'area di lavoro';

  @override
  String get activityTargetRepository => 'un repository';

  @override
  String get activityTargetMember => 'un membro';

  @override
  String get activityTargetInvite => 'un invito';

  @override
  String get activityTargetSpace => 'un spazio';

  @override
  String get activityTargetMessage => 'un messaggio';

  @override
  String get activityTargetCache => 'una cache';

  @override
  String get activityTargetFile => 'un file';

  @override
  String get activityTargetPipeline => 'una pipeline';

  @override
  String get activityTargetProvider => 'un provider';

  @override
  String get activityTargetModel => 'un modello';

  @override
  String get activityTargetSkill => 'una competenza';

  @override
  String get activityTargetTodo => 'un todo';

  @override
  String get activityTargetMeeting => 'una riunione';

  @override
  String get activityTargetProject => 'un progetto';

  @override
  String get activityTargetTeam => 'un team';

  @override
  String get activityTargetDevice => 'un dispositivo';

  @override
  String get activityTargetPreference => 'una preferenza';

  @override
  String get activityTargetBudget => 'un budget';

  @override
  String activityVerbApproved(String target) {
    return 'Ha approvato $target';
  }

  @override
  String activityVerbArchived(String target) {
    return 'Ha archiviato $target';
  }

  @override
  String activityVerbAssigned(String target) {
    return 'Ha assegnato $target';
  }

  @override
  String activityVerbBackedUp(String target) {
    return 'Ha eseguito il backup di $target';
  }

  @override
  String activityVerbCancelled(String target) {
    return 'Ha annullato $target';
  }

  @override
  String activityVerbCleared(String target) {
    return 'Ha cancellato $target';
  }

  @override
  String activityVerbClosed(String target) {
    return 'Ha chiuso $target';
  }

  @override
  String activityVerbCommitted(String target) {
    return 'Ha fatto commit di $target';
  }

  @override
  String activityVerbCompacted(String target) {
    return 'Ha compattato $target';
  }

  @override
  String activityVerbCompleted(String target) {
    return 'Ha completato $target';
  }

  @override
  String activityVerbConnected(String target) {
    return 'Ha connesso $target';
  }

  @override
  String activityVerbContinued(String target) {
    return 'Ha continuato $target';
  }

  @override
  String activityVerbDisconnected(String target) {
    return 'Ha disconnesso $target';
  }

  @override
  String activityVerbDispatched(String target) {
    return 'Ha smistato $target';
  }

  @override
  String activityVerbDrained(String target) {
    return 'Ha svuotato $target';
  }

  @override
  String activityVerbEnrolled(String target) {
    return 'Ha iscritto $target';
  }

  @override
  String activityVerbEstimated(String target) {
    return 'Ha stimato $target';
  }

  @override
  String activityVerbImported(String target) {
    return 'Ha importato $target';
  }

  @override
  String activityVerbInstalled(String target) {
    return 'Ha installato $target';
  }

  @override
  String activityVerbKilled(String target) {
    return 'Ha terminato $target';
  }

  @override
  String activityVerbMarked(String target) {
    return 'Ha contrassegnato $target';
  }

  @override
  String activityVerbMerged(String target) {
    return 'Ha eseguito il merge di $target';
  }

  @override
  String activityVerbOpened(String target) {
    return 'Ha aperto $target';
  }

  @override
  String activityVerbPaused(String target) {
    return 'Ha messo in pausa $target';
  }

  @override
  String activityVerbPolled(String target) {
    return 'Ha interrogato $target';
  }

  @override
  String activityVerbPrepared(String target) {
    return 'Ha preparato $target';
  }

  @override
  String activityVerbProcessed(String target) {
    return 'Ha elaborato $target';
  }

  @override
  String activityVerbPublished(String target) {
    return 'Ha pubblicato $target';
  }

  @override
  String activityVerbRefined(String target) {
    return 'Ha raffinato $target';
  }

  @override
  String activityVerbRefreshed(String target) {
    return 'Ha ricaricato $target';
  }

  @override
  String activityVerbRegistered(String target) {
    return 'Ha registrato $target';
  }

  @override
  String activityVerbRenamed(String target) {
    return 'Ha rinominato $target';
  }

  @override
  String activityVerbReordered(String target) {
    return 'Ha riordinato $target';
  }

  @override
  String activityVerbResponded(String target) {
    return 'Ha risposto a $target';
  }

  @override
  String activityVerbRestored(String target) {
    return 'Ha ripristinato $target';
  }

  @override
  String activityVerbResumed(String target) {
    return 'Ha ripreso $target';
  }

  @override
  String activityVerbRetried(String target) {
    return 'Ha ritentato $target';
  }

  @override
  String activityVerbReverted(String target) {
    return 'Ha eseguito il revert di $target';
  }

  @override
  String activityVerbReviewed(String target) {
    return 'Ha revisionato $target';
  }

  @override
  String activityVerbRan(String target) {
    return 'Ha eseguito $target';
  }

  @override
  String activityVerbSelected(String target) {
    return 'Ha selezionato $target';
  }

  @override
  String activityVerbSent(String target) {
    return 'Ha inviato $target';
  }

  @override
  String activityVerbStaged(String target) {
    return 'Ha aggiunto $target allo stage';
  }

  @override
  String activityVerbSteered(String target) {
    return 'Ha guidato $target';
  }

  @override
  String activityVerbSubmitted(String target) {
    return 'Ha inoltrato $target';
  }

  @override
  String activityVerbSynced(String target) {
    return 'Ha sincronizzato $target';
  }

  @override
  String activityVerbToggled(String target) {
    return 'Ha commutato $target';
  }

  @override
  String activityVerbUninstalled(String target) {
    return 'Ha disinstallato $target';
  }

  @override
  String activityVerbUnstaged(String target) {
    return 'Ha rimosso $target dallo stage';
  }

  @override
  String get activityTargetActionPolicy => 'una policy delle azioni';

  @override
  String get activityTargetGoalRun => 'un\'esecuzione di obiettivo';

  @override
  String get activityTargetRunLog => 'un log di esecuzione';

  @override
  String get activityTargetWorkingMemory => 'una memoria di lavoro';

  @override
  String get activityTargetRoutingPolicy => 'una policy di routing';

  @override
  String get activityTargetAutonomy => 'un\'autonomia';

  @override
  String get activityTargetCalendar => 'un calendario';

  @override
  String get activityTargetChecker => 'un checker';

  @override
  String get activityTargetEditor => 'un editor';

  @override
  String get activityTargetConfirmation => 'una conferma';

  @override
  String get activityTargetTunnel => 'un tunnel';

  @override
  String get activityTargetConversation => 'una conversazione';

  @override
  String get activityTargetCredentials => 'delle credenziali';

  @override
  String get activityTargetDictation => 'una dettatura';

  @override
  String get activityTargetAgentRun => 'un\'esecuzione di agente';

  @override
  String get activityTargetEvalSuite => 'una suite di valutazione';

  @override
  String get activityTargetWorker => 'un worker';

  @override
  String get activityTargetWorktree => 'un worktree';

  @override
  String get activityTargetMcpServer => 'un server MCP';

  @override
  String get activityTargetMemoryAccessGrant =>
      'un\'autorizzazione di accesso alla memoria';

  @override
  String get activityTargetMemoryDomain => 'un dominio di memoria';

  @override
  String get activityTargetMemoryFact => 'un fatto di memoria';

  @override
  String get activityTargetMemoryPolicy => 'una policy di memoria';

  @override
  String get activityTargetFeed => 'un feed';

  @override
  String get activityTargetNote => 'una nota';

  @override
  String get activityTargetPipelineRun => 'un\'esecuzione di pipeline';

  @override
  String get activityTargetPipelineTrigger => 'un trigger di pipeline';

  @override
  String get activityTargetPlan => 'un piano';

  @override
  String get activityTargetPullRequest => 'una pull request';

  @override
  String get activityTargetReview => 'una review';

  @override
  String get activityTargetProcess => 'un processo';

  @override
  String get activityTargetProviderPolicy => 'una policy del provider';

  @override
  String get activityTargetReaction => 'una reazione';

  @override
  String get activityTargetReviewSpace => 'un spazio di review';

  @override
  String get activityTargetReviewStudio => 'uno studio di review';

  @override
  String get activityTargetServerData => 'dei dati del server';

  @override
  String get activityTargetSoundscape => 'un paesaggio sonoro';

  @override
  String get activityTargetSession => 'una sessione';

  @override
  String get activityTargetTerminal => 'un terminale';

  @override
  String get activityTargetTicketLink => 'un link di ticket';

  @override
  String get activityTargetTicketSync => 'una sincronizzazione dei ticket';

  @override
  String get activityTargetProfile => 'un profilo';

  @override
  String get activityTargetVoiceProfile => 'un profilo vocale';

  @override
  String get activityTargetWeather => 'una previsione meteo';

  @override
  String get activityTargetWorkProduct => 'un prodotto di lavoro';

  @override
  String get activityChangedMemberRole => 'Ha modificato il ruolo di un membro';

  @override
  String get activityChangedMemberRepoAccess =>
      'Ha modificato l\'accesso di un membro ai repository';

  @override
  String get activityRefreshedWeather => 'Ha ricaricato la previsione meteo';

  @override
  String get activitySetWeatherLocation => 'Ha impostato la località meteo';

  @override
  String get activityClearedWeatherLocation =>
      'Ha cancellato la località meteo';

  @override
  String get activityMarkedAllArticlesRead =>
      'Ha contrassegnato tutti gli articoli come letti';

  @override
  String get activityMarkedArticleRead =>
      'Ha contrassegnato un articolo come letto';

  @override
  String get activityUpdatedSavedArticle => 'Ha aggiornato un articolo salvato';

  @override
  String get activityTookOverSession => 'Ha preso il controllo della sessione';

  @override
  String get activityHandedBackSession => 'Ha restituito la sessione';

  @override
  String get activityCommittedAndPushed => 'Ha fatto commit e push';

  @override
  String get activityBackedUpServer =>
      'Ha eseguito il backup dei dati del server';

  @override
  String get activityRespondedToInvitation =>
      'Ha risposto all\'invito all\'evento';

  @override
  String get activityDisconnectedCalendar => 'Ha disconnesso il calendario';

  @override
  String get activityMarkedFileViewed =>
      'Ha contrassegnato un file come visualizzato';

  @override
  String get activityRespondedToApproval =>
      'Ha risposto a una richiesta di approvazione';

  @override
  String get activityChangedTunnel =>
      'Ha modificato l\'impostazione del tunnel';

  @override
  String get activitySentMessageToAgent =>
      'Ha inviato un messaggio all\'agente';

  @override
  String get activityOpenedReviewSpace => 'Ha aperto il spazio di review';

  @override
  String get activityOpenedStandingConversation =>
      'Ha aperto la conversazione permanente';

  @override
  String get activityStartedRecording => 'Ha avviato la registrazione';

  @override
  String get activityStoppedRecording => 'Ha arrestato la registrazione';

  @override
  String get activityToggledMcpServer => 'Ha commutato il server MCP';

  @override
  String get activitySavedApiKey => 'Ha salvato una chiave API';

  @override
  String get activityRemovedProviderCredential =>
      'Ha rimosso una credenziale del provider';

  @override
  String get activityUpdatedLinkedRepos =>
      'Ha aggiornato i repository collegati';

  @override
  String get activityUnlinkedRepo => 'Ha scollegato un repository';

  @override
  String get activityUpdatedActionItem => 'Ha aggiornato un\'azione';

  @override
  String get activityAdoptedFirstModelPick =>
      'Ha scelto un modello che è diventato il predefinito dello spazio di lavoro';

  @override
  String adRulesCount(int count) {
    return '$count regole pubblicitarie';
  }

  @override
  String get adapter => 'Adattatore';

  @override
  String get adapters => 'Adattatori';

  @override
  String get adaptersAutoDetected =>
      'Runner degli agenti rilevati automaticamente su questa macchina. Installa eventuali strumenti CLI mancanti per abilitare runner aggiuntivi.';

  @override
  String get add => 'Aggiungi';

  @override
  String get addAComment => 'Aggiungi un commento';

  @override
  String get addAReaction => 'Aggiungi una reazione';

  @override
  String get addASuggestion => 'Aggiungi un suggerimento';

  @override
  String get addEmoji => 'Aggiungi emoji';

  @override
  String get addFeed => 'Aggiungi feed';

  @override
  String get addressBarHint => 'Inserisci un URL';

  @override
  String get addFromFile => 'Aggiungi da file';

  @override
  String get addGif => 'Aggiungi GIF';

  @override
  String get addLocalCheckoutDescription =>
      'Aggiungi un checkout locale per iniziare a puntarlo da questo spazio di lavoro.';

  @override
  String get addRepository => 'Aggiungi repository';

  @override
  String addSelectedRepositories(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Aggiungi $count repository',
      one: 'Aggiungi repository',
    );
    return '$_temp0';
  }

  @override
  String get addRepoBrowseIntro =>
      'Sfoglia le cartelle sulla macchina che esegue il server e seleziona i checkout git da registrare.';

  @override
  String get selectThisFolder => 'Seleziona questa cartella';

  @override
  String get deselectThisFolder => 'Deseleziona questa cartella';

  @override
  String get goUp => 'Su';

  @override
  String get noSubfoldersHere => 'Nessuna sottocartella qui';

  @override
  String get notAGitRepository => 'Questa cartella non è un repository git.';

  @override
  String get addToken => 'Aggiungi token';

  @override
  String get addWorkspace => 'Aggiungi spazio di lavoro';

  @override
  String get addWorkspaceEllipsis => 'Aggiungi spazio di lavoro…';

  @override
  String get added => 'Aggiunto';

  @override
  String get addingEllipsis => 'Aggiunta in corso...';

  @override
  String get agent => 'Agente';

  @override
  String conversationCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count conversazioni',
      one: '1 conversazione',
    );
    return '$_temp0';
  }

  @override
  String conversationChildrenRunning(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count al lavoro',
      one: '1 al lavoro',
    );
    return '$_temp0';
  }

  @override
  String get conversationShowChildren => 'Mostra conversazioni figlie';

  @override
  String get conversationHideChildren => 'Nascondi conversazioni figlie';

  @override
  String conversationTreeMenu(String title) {
    return 'Opzioni per $title';
  }

  @override
  String childConversationOpenParent(String parent) {
    return 'Apri $parent';
  }

  @override
  String get childConversationParent => 'Conversazione padre';

  @override
  String get childConversationClose => 'Chiudi';

  @override
  String get childConversationTask => 'Attività';

  @override
  String get agentName => 'Nome dell\'agente';

  @override
  String get agents => 'Agenti';

  @override
  String get usersMentionSection => 'Persone';

  @override
  String get ticketsMentionSection => 'Ticket';

  @override
  String get pullRequestsMentionSection => 'Pull request';

  @override
  String get meetingsMentionSection => 'Riunioni';

  @override
  String get entityRefTicketFallback => 'Ticket';

  @override
  String get entityRefPrFallback => 'Pull request';

  @override
  String get entityRefMeetingFallback => 'Riunione';

  @override
  String get aiReview => 'Revisione IA';

  @override
  String get all => 'Tutto';

  @override
  String get allCommits => 'Tutti i commit';

  @override
  String get allSources => 'Tutte le fonti';

  @override
  String get allow => 'Consenti';

  @override
  String get apiKeys => 'Chiavi API';

  @override
  String get appFont => 'Font dell\'app';

  @override
  String get appLogLevelDebugDescription =>
      'Aggiunge tracce dettagliate - per sviluppo.';

  @override
  String get appLogLevelDebugLabel => 'Debug';

  @override
  String get appLogLevelErrorDescription =>
      'Solo errori ed eccezioni inattese.';

  @override
  String get appLogLevelErrorLabel => 'Errore';

  @override
  String get appLogLevelInfoDescription =>
      'Aggiunge messaggi di ciclo di vita e stato.';

  @override
  String get appLogLevelInfoLabel => 'Info';

  @override
  String get appLogLevelNoneDescription => 'Nessun output console.';

  @override
  String get appLogLevelNoneLabel => 'Nessuno';

  @override
  String get appLogLevelVerboseDescription =>
      'Tutto. Estremamente verboso - usare solo per debug.';

  @override
  String get appLogLevelVerboseLabel => 'Verboso';

  @override
  String get appLogLevelWarningDescription =>
      'Aggiunge avvisi e problemi recuperabili.';

  @override
  String get appLogLevelWarningLabel => 'Avviso';

  @override
  String get appearanceLanguage => 'Aspetto e lingua';

  @override
  String get apply => 'Applica';

  @override
  String get approve => 'Approva';

  @override
  String get quickApprovePullRequest => 'Approva questa pull request';

  @override
  String get githubBotAccount => 'Bot';

  @override
  String get agentApprovalRequired => 'Approvazione richiesta';

  @override
  String agentApprovalsMoreWaiting(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Altre $count in attesa',
      one: '1 altra in attesa',
    );
    return '$_temp0';
  }

  @override
  String get approved => 'Approvato';

  @override
  String get articleNoun => 'Articolo';

  @override
  String get articlesSubscribed => 'Articoli dai feed a cui sei iscritto.';

  @override
  String get askAi => 'Ask AI';

  @override
  String get askAiReviewDescription =>
      'Chiedi all\'IA di revisionare questa PR';

  @override
  String get assignees => 'Assegnatari';

  @override
  String get attachImage => 'Allega immagine';

  @override
  String get audioInput => 'Ingresso audio';

  @override
  String get audioOutput => 'Uscita audio';

  @override
  String get authenticationToken => 'Token di autenticazione';

  @override
  String get autoRecommended => 'Automatico (consigliato)';

  @override
  String get available => 'Disponibile';

  @override
  String get back => 'Indietro';

  @override
  String get backLabel => 'Indietro';

  @override
  String get backend => 'Backend';

  @override
  String get blockAdsTrackers =>
      'Blocca pubblicità, tracker e banner per i cookie';

  @override
  String get blocking => 'Bloccante';

  @override
  String get bookmarkLabel => 'Segnalibro';

  @override
  String get briefDescription => 'Breve descrizione';

  @override
  String get bugLabel => 'Bug';

  @override
  String get bundledDefaultsNeverUpdated =>
      'Predefiniti inclusi - mai aggiornati';

  @override
  String get cancel => 'Annulla';

  @override
  String get cancelEdit => 'Annulla modifica';

  @override
  String get categoryNavigation => 'Navigazione';

  @override
  String get change => 'Cambia';

  @override
  String get changesRequested => 'Modifiche richieste';

  @override
  String get spacesMentionSection => 'Spazi';

  @override
  String get checkForUpdates => 'Cerca aggiornamenti';

  @override
  String get checking => 'Verifica in corso';

  @override
  String get checkingEllipsis => 'Verifica…';

  @override
  String get chooseAppFont => 'Scegli il font dell\'app';

  @override
  String get chooseCodeFont => 'Scegli il font del codice';

  @override
  String get clear => 'Cancella';

  @override
  String get clickToRetry => 'Clicca per riprovare';

  @override
  String get close => 'Chiudi';

  @override
  String get closeEsc => 'Chiudi (Esc)';

  @override
  String get closeReader => 'Chiudi lettore';

  @override
  String get closed => 'Chiuso';

  @override
  String get codeFont => 'Font del codice';

  @override
  String get codeFontLigatures => 'Legature del font del codice';

  @override
  String get codeFontLigaturesDescription =>
      'Mostra le legature di programmazione (=>, !=, ->) come glifi combinati nel codice e nei diff';

  @override
  String get markdownTabSize => 'Dimensione tabulazione';

  @override
  String get markdownTabSizeDescription =>
      'Spazi di rientro con il tasto Tab durante la scrittura di Markdown';

  @override
  String get collapse => 'Comprimi';

  @override
  String get commandPalette => 'Palette dei comandi';

  @override
  String get commandPaletteOrgMembers => 'Organization members';

  @override
  String get commandPaletteBrowseTeam => 'Browse team';

  @override
  String get commandPaletteBrowseTeamDesc => 'View all organization members';

  @override
  String get compactDone =>
      'Conversazione compattata. La cronologia precedente è stata riassunta.';

  @override
  String get compactNothing =>
      'Niente da compattare per ora. La conversazione è ancora breve.';

  @override
  String get compactBusy =>
      'Un agente sta ancora lavorando. Compatta al termine del turno.';

  @override
  String get compactUnavailable =>
      'La compattazione non è disponibile su questo server.';

  @override
  String get commandsMentionSection => 'Comandi';

  @override
  String get comment => 'Commento';

  @override
  String get commentOnThisFile => 'Commenta questo file';

  @override
  String get commented => 'Ha commentato';

  @override
  String get commits => 'Commit';

  @override
  String commitsShowingLatest(int loaded, int total) {
    return 'Visualizzazione degli ultimi $loaded di $total commit';
  }

  @override
  String get prCloneProgressCloningTitle => 'Clonazione del repository';

  @override
  String prCloneProgressCloningSubtitle(int fileCount) {
    return 'Questa PR modifica $fileCount file, superando il limite dell\'API di GitHub. Clonazione del repository in locale…';
  }

  @override
  String get prCloneProgressCloningSubtitleNoCount =>
      'Questa PR supera il limite di file dell\'API di GitHub. Clonazione del repository in locale…';

  @override
  String get prCloneProgressFetchingTitle => 'Recupero dei refs';

  @override
  String get prCloneProgressFetchingSubtitle =>
      'Recupero del branch base e della ref della PR…';

  @override
  String get prCloneProgressComputingTitle => 'Calcolo del diff';

  @override
  String get prCloneProgressComputingSubtitle =>
      'Esecuzione di git diff in locale…';

  @override
  String get prCloneProgressErrorTitle => 'Caricamento del diff non riuscito';

  @override
  String get prCloneProgressErrorSubtitle =>
      'Si è verificato un errore durante la clonazione o il calcolo del diff.';

  @override
  String prCloneProgressElapsed(String elapsed) {
    return 'Ancora in corso… $elapsed trascorsi';
  }

  @override
  String confidenceLabel(int percent) {
    return 'Confidenza: $percent%';
  }

  @override
  String get configuredLabel => 'Configurato.';

  @override
  String get confirmedBy => 'Confermato da';

  @override
  String get consensus => 'Consenso';

  @override
  String get contentHint => 'Cosa dovrebbe essere ricordato';

  @override
  String get contentLabel => 'Contenuto';

  @override
  String get contentMarkdown => 'Contenuto (Markdown)';

  @override
  String get continueLabel => 'Continua';

  @override
  String get conversationMode => 'Modalità';

  @override
  String cookieRulesCount(int count) {
    return '$count regole cookie';
  }

  @override
  String typeToConfirmPrompt(String value) {
    return 'Digita $value per confermare.';
  }

  @override
  String get copied => 'Copiato!';

  @override
  String get copy => 'Copia';

  @override
  String get copyAddress => 'Copia indirizzo';

  @override
  String get copyBaseBranchTooltip =>
      'Copia il nome del branch di destinazione';

  @override
  String get copyHeadBranchTooltip => 'Copia il nome del branch di origine';

  @override
  String couldNotListDevices(String error) {
    return 'Impossibile elencare i dispositivi: $error';
  }

  @override
  String get create => 'Crea';

  @override
  String get createOrSelectWorkspace =>
      'Crea o seleziona uno spazio di lavoro prima di aggiungere repository.';

  @override
  String get createPullRequest => 'Crea pull request';

  @override
  String get createdByMe => 'Create da me';

  @override
  String get currentParticipants => 'Partecipanti attuali';

  @override
  String daysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count giorni fa',
      one: '1 giorno fa',
    );
    return '$_temp0';
  }

  @override
  String get deactivate => 'Disattiva';

  @override
  String get delete => 'Elimina';

  @override
  String get deleteSpace => 'Elimina spazio';

  @override
  String deleteConfirmName(String name) {
    return 'Eliminare \"$name\"?';
  }

  @override
  String get deleteFact => 'Elimina fatto';

  @override
  String get deleteFeedBody =>
      'Questo rimuove il feed e tutti i suoi articoli in cache. Anche gli articoli salvati nei segnalibri di questo feed saranno rimossi.';

  @override
  String deleteFeedConfirm(String name) {
    return 'Eliminare \"$name\"?';
  }

  @override
  String get deletePolicy => 'Elimina regola';

  @override
  String get deletePolicyConfirm =>
      'Eliminare questa regola? Questa azione non può essere annullata.';

  @override
  String deleteTopicConfirm(String topic) {
    return 'Eliminare \"$topic\"? Questa azione non può essere annullata.';
  }

  @override
  String get deleteWorkspace => 'Elimina spazio di lavoro';

  @override
  String get deny => 'Nega';

  @override
  String get detailsLabel => 'Dettagli';

  @override
  String get descriptionLabel => 'Descrizione';

  @override
  String detectedBackend(String label) {
    return 'Rilevato: $label';
  }

  @override
  String get detectedRunners => 'Runner rilevati';

  @override
  String get detectingInputDevices => 'Rilevamento dispositivi di ingresso…';

  @override
  String detectionFailed(String error) {
    return 'Rilevamento non riuscito: $error';
  }

  @override
  String get disabled => 'Disattivato';

  @override
  String get discover => 'Scopri';

  @override
  String get dismissed => 'Respinto';

  @override
  String get domainHint => 'es: api-performance';

  @override
  String get domainLabel => 'Dominio';

  @override
  String get download => 'Scarica';

  @override
  String get downloadingLabel => 'Download';

  @override
  String downloadingModel(int pct) {
    return 'Download del modello… $pct%';
  }

  @override
  String get draft => 'Bozza';

  @override
  String get draftLabel => 'Bozza';

  @override
  String get edit => 'Modifica';

  @override
  String get edited => 'modificato';

  @override
  String get editMessage => 'Modifica messaggio';

  @override
  String get revertToThere => 'Torna lì';

  @override
  String get sendAsNewMessage => 'Invia come nuovo messaggio';

  @override
  String get editMessageChoiceBody =>
      'Il ripristino nasconde i messaggi successivi e riporta indietro i file dell\'agente. Puoi annullarlo. Inviarlo come nuovo messaggio lascia la conversazione com\'è.';

  @override
  String get deleteMessage => 'Elimina messaggio';

  @override
  String get deleteMessageConfirm =>
      'Eliminare questo messaggio? L\'azione non può essere annullata.';

  @override
  String get messageDeleted => 'Messaggio eliminato';

  @override
  String get searchInConversation => 'Cerca nella conversazione';

  @override
  String get searchMessagesHint => 'Cerca messaggi…';

  @override
  String get noMessagesFound => 'Nessun messaggio trovato';

  @override
  String get editFact => 'Modifica fatto';

  @override
  String get editPolicy => 'Modifica politica';

  @override
  String get editSuggestedCodeHint => 'Modifica il codice suggerito...';

  @override
  String get editSuggestion => 'Modifica suggerimento';

  @override
  String get egArchitect => 'es. architetto';

  @override
  String get egControlCenter => 'es: control-center';

  @override
  String get egPlatform => 'es: Platform';

  @override
  String get egSamuelAlev => 'es: SamuelAlev';

  @override
  String get egTheVerge => 'es. The Verge';

  @override
  String embeddingInstallFailed(String error) {
    return 'Installazione non riuscita: $error';
  }

  @override
  String get embeddingInstalled =>
      'Modello di embedding locale installato. La ricerca ibrida è abilitata.';

  @override
  String get embeddingModel => 'Modello di embedding (ONNX)';

  @override
  String get embeddingNotInstalled =>
      'Non installato. La ricerca passa a solo parole chiave finché non viene abilitato.';

  @override
  String get embeddingRedownloadBody =>
      'I file del modello esistenti saranno eliminati e scaricati di nuovo. La ricerca semantica non sarà disponibile fino al completamento del download.';

  @override
  String get embeddingRemoveBody =>
      'La ricerca semantica sarà disabilitata finché non la reinstalli. Puoi installarla di nuovo in qualsiasi momento.';

  @override
  String get speakerDiarization => 'Diarizzazione dei parlanti';

  @override
  String get diarizationModel => 'Modello di diarizzazione';

  @override
  String get diarizationInstalled =>
      'Installato — assegna un nome a ciascun parlante nelle trascrizioni delle riunioni';

  @override
  String get diarizationNotInstalled =>
      'Non installato — i parlanti delle riunioni non verranno separati';

  @override
  String diarizationInstallFailed(String error) {
    return 'Installazione non riuscita: $error';
  }

  @override
  String get redownloadDiarizationModel =>
      'Scarica di nuovo il modello di diarizzazione';

  @override
  String get diarizationRedownloadBody =>
      'Questo rimuove i modelli di diarizzazione attuali e li scarica di nuovo.';

  @override
  String get removeDiarizationModel => 'Rimuovi il modello di diarizzazione';

  @override
  String get diarizationRemoveBody =>
      'Questo elimina i modelli di diarizzazione sul dispositivo. Le trascrizioni delle riunioni già prodotte non vengono interessate.';

  @override
  String get enableNotifications => 'Abilita notifiche';

  @override
  String get enableSandboxing => 'Abilita sandboxing';

  @override
  String get enabled => 'Attivato';

  @override
  String errorWithDetail(String error) {
    return 'Errore: $error';
  }

  @override
  String get expand => 'Espandi';

  @override
  String extractingModel(int pct) {
    return 'Estrazione del modello… $pct%';
  }

  @override
  String get fact => 'Fatto';

  @override
  String factCount(int count) {
    return '$count fatto';
  }

  @override
  String factCountPlural(int count) {
    return '$count fatti';
  }

  @override
  String get facts => 'Fatti';

  @override
  String factsPoliciesCount(int factCount, int policyCount) {
    return '$factCount fatti · $policyCount politiche';
  }

  @override
  String get failed => 'Non riuscito';

  @override
  String get failedToLoad => 'Caricamento non riuscito';

  @override
  String failedToLoadFeeds(String error) {
    return 'Caricamento feed non riuscito: $error';
  }

  @override
  String get failedToLoadGifs => 'Caricamento GIF non riuscito';

  @override
  String failedToLoadLogs(String error) {
    return 'Caricamento log non riuscito: $error';
  }

  @override
  String get failedToLoadRepos => 'Caricamento delle repository non riuscito';

  @override
  String get failedToLoadWorkspaces =>
      'Caricamento spazi di lavoro non riuscito';

  @override
  String failedToStartAiReview(String error) {
    return 'Avvio revisione IA non riuscito: $error';
  }

  @override
  String get failedToStartMicTest =>
      'Impossibile avviare il test del microfono.';

  @override
  String failedToSubmitReview(String error) {
    return 'Invio revisione non riuscito: $error';
  }

  @override
  String failedToUpload(String name, String error) {
    return 'Caricamento di $name non riuscito: $error';
  }

  @override
  String failedWithError(String error) {
    return 'Non riuscito: $error';
  }

  @override
  String get failure => 'Errore';

  @override
  String get feedAlreadyExists => 'Esiste già un feed con questo URL.';

  @override
  String get feedUrlExample => 'es: https://example.com/feed.xml';

  @override
  String get feedUrlLabel => 'URL del feed';

  @override
  String feedsCount(int count) {
    return 'Feed ($count)';
  }

  @override
  String get filesChanged => 'File modificati';

  @override
  String filesCount(int count) {
    return '$count file';
  }

  @override
  String get filesMentionSection => 'File';

  @override
  String get filterFilesHint => 'Filtra file...';

  @override
  String get filterLists => 'Elenchi di filtri';

  @override
  String get filterSkillsPlaceholder => 'Filtra competenze…';

  @override
  String get finish => 'Fine';

  @override
  String get fix => 'Correggi';

  @override
  String get forward => 'Avanti';

  @override
  String get general => 'Generale';

  @override
  String get githubLink => 'Link GitHub';

  @override
  String get claudeStatusFetchFailed =>
      'Impossibile raggiungere status.claude.com';

  @override
  String get claudeStatusOpenInBrowser => 'Apri status.claude.com';

  @override
  String get githubStatusFetchFailed =>
      'Impossibile raggiungere githubstatus.com';

  @override
  String get githubDegradedTitle => 'GitHub segnala problemi';

  @override
  String githubDegradedStatusLine(String status) {
    return 'Stato di GitHub: $status.';
  }

  @override
  String githubDegradedBody(String status) {
    return 'Stato di GitHub: $status. I dati delle pull request possono essere obsoleti o incompleti fino al ripristino.';
  }

  @override
  String get githubStatusOpenInBrowser => 'Apri githubstatus.com';

  @override
  String get githubStatusRefresh => 'Aggiorna';

  @override
  String githubStatusUpdated(String time) {
    return 'Aggiornato $time';
  }

  @override
  String get kimiStatusFetchFailed =>
      'Impossibile raggiungere status.moonshot.cn';

  @override
  String get kimiStatusOpenInBrowser => 'Apri status.moonshot.cn';

  @override
  String get openaiStatusFetchFailed =>
      'Impossibile raggiungere status.openai.com';

  @override
  String get openaiStatusOpenInBrowser => 'Apri status.openai.com';

  @override
  String get serviceStatusMaintenance => 'Manutenzione';

  @override
  String get serviceStatusMajorIssues => 'Problemi gravi';

  @override
  String get serviceStatusMinorIssues => 'Problemi minori';

  @override
  String get serviceStatusOperational => 'Operativo';

  @override
  String get serviceStatusOutage => 'Interruzione';

  @override
  String serviceStatusOverflowCount(int count) {
    return '$count+';
  }

  @override
  String get serviceStatusTitle => 'Stato dei servizi';

  @override
  String get serviceStatusUnknown => 'Sconosciuto';

  @override
  String lastChecked(String time) {
    return 'Controllato $time';
  }

  @override
  String get lastCheckedRecently => 'Controllato di recente';

  @override
  String get giveYourWorkAHome => 'Dai una casa al tuo lavoro.';

  @override
  String get goBack => 'Torna indietro';

  @override
  String get goForward => 'Vai avanti';

  @override
  String get googleFonts => 'Google Fonts';

  @override
  String get high => 'Alto';

  @override
  String hoursAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ore fa',
      one: '1 ora fa',
    );
    return '$_temp0';
  }

  @override
  String get sidebarAgeNow => 'ora';

  @override
  String sidebarAgeMinutes(int count) {
    return '$count min';
  }

  @override
  String sidebarAgeHours(int count) {
    return '$count h';
  }

  @override
  String sidebarAgeDays(int count) {
    return '$count g';
  }

  @override
  String sidebarAgeMonths(int count) {
    return '$count mesi';
  }

  @override
  String sidebarAgeYears(int count) {
    return '$count a';
  }

  @override
  String get images => 'Immagini';

  @override
  String get inactive => 'Inattivo';

  @override
  String get install => 'Installa';

  @override
  String installedVersion(String version) {
    return 'Installato $version';
  }

  @override
  String get invite => 'Invita';

  @override
  String get isolateAgentExecution => 'Isola l\'esecuzione degli agenti.';

  @override
  String get justNow => 'adesso';

  @override
  String get keepSandboxing => 'Mantieni sandboxing';

  @override
  String get keybindingAddRepository => 'Aggiungi repository';

  @override
  String get keybindingCommandPalette => 'Palette dei comandi';

  @override
  String get keybindingFocusSearch => 'Vai alla ricerca';

  @override
  String get keybindingNewWorkspace => 'Nuovo spazio di lavoro';

  @override
  String get keybindingNextArticle => 'Articolo successivo';

  @override
  String get keybindingNextSpace => 'Spazio successivo';

  @override
  String get keybindingNextWorkspace => 'Spazio di lavoro successivo';

  @override
  String get keybindingOpenArticle => 'Apri articolo';

  @override
  String get keybindingOpenPr => 'Apri PR';

  @override
  String get keybindingOpenSettings => 'Apri impostazioni';

  @override
  String get keybindingOpenWorkspace => 'Apri spazio di lavoro';

  @override
  String get keybindingPreviousArticle => 'Articolo precedente';

  @override
  String get keybindingPreviousSpace => 'Spazio precedente';

  @override
  String get keybindingPreviousWorkspace => 'Spazio di lavoro precedente';

  @override
  String get keybindingRefresh => 'Aggiorna';

  @override
  String get keybindingSendMessage => 'Invia messaggio';

  @override
  String get keybindingToggleBookmark => 'Aggiungi/rimuovi segnalibro';

  @override
  String get keybindingToggleTheme => 'Cambia tema';

  @override
  String get keybindingToggleWorkspaceSwitcher => 'Cambia selettore spazio';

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
  String get killRunning => 'Termina in esecuzione';

  @override
  String get languageSystem => 'Sistema';

  @override
  String get leaveACommentEllipsis => 'Lascia un commento...';

  @override
  String get legendLabel => 'Legenda';

  @override
  String get lessLabel => 'Meno';

  @override
  String get letsPluginTools => 'Colleghiamo i tuoi strumenti.';

  @override
  String get level => 'Livello';

  @override
  String get loadingModels => 'Caricamento modelli…';

  @override
  String get logLevel => 'Livello di registro';

  @override
  String get logs => 'Log';

  @override
  String get low => 'Basso';

  @override
  String get maintenance => 'Manutenzione';

  @override
  String get manageParticipants => 'Gestisci partecipanti';

  @override
  String get manageWorkspaces => 'Gestisci spazi di lavoro';

  @override
  String get reorderWorkspace => 'Riordina spazio di lavoro';

  @override
  String get matchOsAppearance =>
      'Adatta l\'aspetto al sistema operativo o scegli una modalità fissa.';

  @override
  String get mcpNotAvailableOnServer =>
      'Il controllo del server MCP non è disponibile sul server connesso.';

  @override
  String get modelManagedOnServer =>
      'Questo modello viene eseguito sull\'host del server ed è gestito lì.';

  @override
  String get mcpServer => 'Server MCP';

  @override
  String get medium => 'Medio';

  @override
  String get memoryDataHint =>
      'Fatti e politiche appariranno qui man mano che gli agenti lavorano.';

  @override
  String get merge => 'Merge';

  @override
  String get merged => 'Unita';

  @override
  String get messagePlaceholder =>
      'Messaggio… (@ per menzionare, / per comandi)';

  @override
  String get runSettingsDialogTitle => 'Modello e sforzo';

  @override
  String get runSettingsSearchHint => 'Cerca modelli';

  @override
  String get runSettingsUseDefault =>
      'Usa il predefinito dello spazio di lavoro';

  @override
  String get runSettingsNoDefault =>
      'Nessun predefinito dello spazio di lavoro impostato';

  @override
  String get runSettingsNoModels =>
      'Nessun modello disponibile. Collega un provider nelle Impostazioni.';

  @override
  String get runSettingsEffort => 'Sforzo';

  @override
  String runSettingsEffortSemantics(String model) {
    return 'Sforzo per $model';
  }

  @override
  String runSettingsModelRowSemantics(String model, String lane) {
    return '$model, $lane';
  }

  @override
  String get runSettingsChoose => 'Scegli un modello';

  @override
  String get composerProviderSignInChip => 'Accedi a un provider';

  @override
  String get composerProviderMissingChip => 'Nessun modello disponibile';

  @override
  String get composerProviderNoticeOwner =>
      'Nessun modello può essere eseguito in questo spazio di lavoro. Accedi a un provider di modelli per chattare con un agente.';

  @override
  String get composerProviderNoticeMember =>
      'Nessun modello può essere eseguito in questo spazio di lavoro. Chiedi al proprietario del server di accedere a un provider di modelli, così potrai chattare con un agente.';

  @override
  String get composerProviderNoticeAction => 'Apri provider';

  @override
  String get composerProviderSendBlocked =>
      'Nessun modello può essere eseguito in questo spazio di lavoro';

  @override
  String get composerModelsUnknownNotice =>
      'Impossibile leggere l\'elenco dei modelli che questo spazio di lavoro può eseguire. Puoi comunque inviare un messaggio.';

  @override
  String get composerProviderCheckAgain => 'Controlla di nuovo';

  @override
  String get runSettingsModelsUnreadable =>
      'Impossibile leggere i provider di modelli in questo momento, quindi non è possibile elencare alcun modello. Riprova.';

  @override
  String runSettingsLanesUnread(String lanes) {
    return 'Impossibile leggere i modelli di $lanes.';
  }

  @override
  String runSettingsChipSemantics(String model) {
    return 'Modello: $model. Cambia modello e sforzo';
  }

  @override
  String runSettingsChipSemanticsEffort(String model, String effort) {
    return 'Modello: $model, sforzo: $effort. Cambia modello e sforzo';
  }

  @override
  String runSettingsDefaultTooltip(String label) {
    return '$label (predefinito dello spazio di lavoro)';
  }

  @override
  String get refusalConversationArchived =>
      'Questa conversazione è archiviata. Ripristinala per avviare di nuovo il suo agente.';

  @override
  String get refusalSpaceArchived =>
      'Questo spazio è archiviato. Ripristinalo per avviare di nuovo i suoi agenti.';

  @override
  String get runSettingsBecameWorkspaceDefault =>
      'Questo modello è ora il predefinito dello spazio di lavoro. Modificalo in Impostazioni → Spazio di lavoro → Modelli.';

  @override
  String get childStateHeld => 'Trattenuta';

  @override
  String get childStateWaiting => 'In attesa';

  @override
  String get runSettingsMissing =>
      'Scegli prima un modello per questa conversazione';

  @override
  String get refusalAgentDepthExceeded =>
      'Una conversazione figlia a questo livello di profondità non può avviarne un\'altra.';

  @override
  String get refusalAgentRosterFull =>
      'Questa conversazione ha tante conversazioni figlie quante ne può contenere. Chiudine prima una.';

  @override
  String get refusalAgentMessageTooLong =>
      'Quel messaggio è troppo lungo da inviare a un agente.';

  @override
  String get refusalAgentRateLimited =>
      'Troppi messaggi a quell’agente in una volta. Attendi un momento e riprova.';

  @override
  String get refusalAgentReplyCycle =>
      'Quegli agenti stanno già aspettando l\'uno l\'altro.';

  @override
  String get refusalAgentBadReply =>
      'Quella risposta non corrisponde a una domanda aperta.';

  @override
  String get refusalAgentQuestionAnswered =>
      'Quella domanda ha già la sua risposta.';

  @override
  String get refusalAgentTitleTaken =>
      'Un\'altra conversazione figlia qui ha già quel titolo.';

  @override
  String get refusalAgentTitleInvalid =>
      'Il titolo di una conversazione figlia deve avere da 1 a 80 caratteri e non può essere parent, all o you.';

  @override
  String get refusalAgentUnknownTitle =>
      'Nessuna conversazione figlia qui ha quel titolo.';

  @override
  String get refusalAgentChildClosed =>
      'Quella conversazione figlia è chiusa e non accetta altri messaggi.';

  @override
  String get refusalConversationNotChild =>
      'Solo una conversazione figlia può essere arrestata o chiusa in questo modo.';

  @override
  String get refusalConversationChildMode =>
      'La modalità di una conversazione figlia non può essere cambiata.';

  @override
  String get refusalConversationChildTarget =>
      'Una conversazione figlia non può essere usata qui. Scegli la conversazione a cui appartiene.';

  @override
  String get refusalConversationChildArchive =>
      'Una conversazione figlia viene archiviata con la conversazione a cui appartiene. Chiudila invece.';

  @override
  String get refusalPlanAlreadyDecided =>
      'Questo piano è già stato approvato, rifiutato o sostituito.';

  @override
  String get refusalPipelineRunNotYours =>
      'Solo la persona per conto della quale questa esecuzione agisce può cambiarla.';

  @override
  String refusalPipelineCapInvalid(String ceiling) {
    return 'Il nuovo limite deve superare quello attuale e la spesa già sostenuta, e non superare $ceiling.';
  }

  @override
  String get refusalPipelineCapChanged =>
      'Qualcuno ha già alzato il limite. Controlla il nuovo limite e riprova.';

  @override
  String get refusalWorkspaceSettingReserved =>
      'Il server mantiene questa impostazione; qui non può essere cambiata.';

  @override
  String get refusalAgentTurnCeiling =>
      'Questa conversazione e le sue conversazioni figlie hanno inviato tanti messaggi quanti ne consente un turno. Riprova dopo l\'inizio del prossimo turno della conversazione principale.';

  @override
  String get refusalAgentBusBusy =>
      'Questa conversazione e le sue conversazioni figlie sono occupate. Riprova tra un momento.';

  @override
  String get refusalRunSettingsUnavailable =>
      'Questo spazio di lavoro non può più eseguire quel modello. Scegline un altro e riprova.';

  @override
  String get refusalRunSettingsDefaultUnavailable =>
      'Il modello predefinito dello spazio di lavoro non può essere eseguito su questo server. Scegli un modello per questa conversazione oppure cambia il predefinito in Impostazioni → Spazio di lavoro → Modelli.';

  @override
  String get refusalModelOverrideInvalid =>
      'Questo server non conosce quel modello. Scegline uno dalla lista.';

  @override
  String get refusalWorkspaceBudgetInvalid =>
      'Quel budget non è valido. Controlla il limite mensile e la soglia di avviso.';

  @override
  String get refusalGoalCheckerUnavailable =>
      'Questo spazio di lavoro non può eseguire quel modello checker. Scegli un altro checker.';

  @override
  String get refusalConversationChildFork =>
      'Una conversazione figlia non può essere duplicata. Duplica invece la sua conversazione principale.';

  @override
  String get refusalApprovalAuthorityRequired =>
      'Solo la persona per cui lavora questo agente, o un amministratore dello spazio di lavoro, può rispondere a questa richiesta.';

  @override
  String get refusalPersonAnswersEveryTime =>
      'Questo tipo di azione chiede sempre conferma. Una regola non può consentirla.';

  @override
  String raiseCapAtMaximum(String cap) {
    return '$cap è il limite più alto che un\'esecuzione può avere.';
  }

  @override
  String get refusalTicketAlreadyStarted =>
      'Questo ticket è già stato avviato con l\'AI.';

  @override
  String get refusalTicketClosed =>
      'Un ticket chiuso non può essere avviato con l\'AI.';

  @override
  String get refusalTicketSpaceMissing =>
      'Questo ticket non ha uno spazio in cui avviare una conversazione.';

  @override
  String get navConversations => 'Spazi';

  @override
  String get microphonePermissionDenied => 'Permesso del microfono negato.';

  @override
  String minutesAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minuti fa',
      one: '1 minuto fa',
    );
    return '$_temp0';
  }

  @override
  String get modelLabel => 'Modello';

  @override
  String get modified => 'Modificato';

  @override
  String monthsAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mesi fa',
      one: '1 mese fa',
    );
    return '$_temp0';
  }

  @override
  String get moreLabel => 'Altro';

  @override
  String get mozillaUserAgent => 'Mozilla/5.0 …';

  @override
  String get name => 'Nome';

  @override
  String get nameAndUrlRequired => 'Nome e URL sono obbligatori';

  @override
  String get nameLabel => 'Nome';

  @override
  String nativeSandboxAvailable(String platform) {
    return 'Sandbox nativo disponibile su $platform.';
  }

  @override
  String get nativeSandboxNeedsInstall =>
      'Installazione necessaria per sandbox nativo';

  @override
  String get navObservability => 'Osservabilità';

  @override
  String get navSettings => 'Impostazioni';

  @override
  String get exitSettings => 'Esci dalle impostazioni';

  @override
  String networkBlockCount(int count) {
    return '$count blocchi di rete';
  }

  @override
  String get neutral => 'Neutrale';

  @override
  String get newCommitsPushed =>
      'Nuovi commit sono stati caricati — clicca per ricaricare il diff';

  @override
  String get newsfeed => 'Notizie';

  @override
  String get newsfeedLabel => 'Notizie';

  @override
  String get newsfeedSettingsDescription =>
      'Gestisci i feed a cui sei iscritto e le preferenze del lettore.';

  @override
  String get newsfeedSettingsTitle => 'Impostazioni notizie';

  @override
  String get nextMatch => 'Corrispondenza successiva (↵)';

  @override
  String get noActiveWorkspace =>
      'Nessuno spazio di lavoro o repository attivo selezionato.';

  @override
  String get noActiveWorkspaceCreate => 'Nessuno spazio di lavoro attivo';

  @override
  String get noActiveWorkspaceGithub =>
      'Nessuno spazio di lavoro attivo con una repository GitHub.';

  @override
  String get noArticlesYet => 'Ancora nessun articolo';

  @override
  String get noArticlesYetBody => 'Gli articoli dei tuoi feed appariranno qui.';

  @override
  String get noExecutionLogsYet => 'Ancora nessun registro di esecuzione';

  @override
  String get noFacts => 'Ancora nessun fatto';

  @override
  String get noFeedsYet => 'Ancora nessun feed';

  @override
  String get noFileAnchor =>
      'Nessun ancoraggio al file — impossibile pubblicare un commento in linea.';

  @override
  String get noFileChangesInScope =>
      'Nessuna modifica del file in questa portata';

  @override
  String get noGifsFound => 'Nessuna GIF trovata';

  @override
  String get noInputDevicesDetected =>
      'Nessun dispositivo di ingresso rilevato — utilizzo del predefinito di sistema.';

  @override
  String get noMatchingFiles => 'Nessun file corrispondente';

  @override
  String get noMatchingGoogleFonts => 'Nessun Google Fonts corrispondente.';

  @override
  String get noMemoryData => 'Ancora nessun dato di memoria';

  @override
  String get noMessagesYet => 'Nessun messaggio ancora';

  @override
  String get noOpenPullRequests => 'Nessuna pull request aperta';

  @override
  String get noPolicies => 'Ancora nessuna politica';

  @override
  String get noReposInWorkspaceYet =>
      'Ancora nessuna repository in questo spazio di lavoro';

  @override
  String get noRunnersDetected =>
      'Nessun runner rilevato. Aggiorna per scansionare di nuovo.';

  @override
  String get noSavedArticles => 'Ancora nessun articolo salvato';

  @override
  String get noSavedArticlesBody =>
      'Gli articoli che salverai appariranno qui.';

  @override
  String get noSystemFonts => 'Nessun font di sistema rilevato.';

  @override
  String get noWorkingMemory => 'Ancora nessuna nota di memoria di lavoro.';

  @override
  String get notAvailable => 'Non disponibile';

  @override
  String get notConfiguredLabel => 'Non configurato.';

  @override
  String get notFoundLabel => 'Non trovato';

  @override
  String get notes => 'Note';

  @override
  String get notificationAgentFinished => 'Agente completato';

  @override
  String get notificationPrMentioned => 'Menzionato in una pull request';

  @override
  String get notificationNewMessages => 'Nuovi messaggi';

  @override
  String get notificationPrMerged => 'PR unita';

  @override
  String get notificationPrPublished => 'PR pubblicata';

  @override
  String get notificationReviewRequested => 'Revisione richiesta';

  @override
  String get notifications => 'Notifiche';

  @override
  String get notifyAgentRunCompleted =>
      'Notifica quando un agente completa un\'esecuzione.';

  @override
  String get notifyPrMentioned =>
      'Notifica quando vieni menzionato in una pull request.';

  @override
  String get notifyNewMessages =>
      'Notifica quando vieni menzionato in uno spazio.';

  @override
  String get notifyPrMerged => 'Notifica quando una pull request viene unita.';

  @override
  String get notifyPrPublished =>
      'Notifica quando un agente pubblica una pull request.';

  @override
  String get notifyReviewRequested =>
      'Notifica quando viene richiesta la tua revisione su una pull request.';

  @override
  String get notificationReviewStale => 'Revisione non aggiornata';

  @override
  String get notifyReviewStale =>
      'Quando arrivano nuovi commit su una pull request già revisionata';

  @override
  String get notificationPrMergeReadiness => 'Pronto per l\'unione';

  @override
  String get notifyPrMergeReadiness =>
      'Avvisa quando una pull request che hai creato diventa unibile, o smette di esserlo.';

  @override
  String get notificationPrReviewDecision => 'Decisioni di revisione';

  @override
  String get notifyPrReviewDecision =>
      'Avvisa quando un revisore approva, chiede modifiche o un\'approvazione viene annullata.';

  @override
  String get notificationPrChecksStatus => 'Controlli';

  @override
  String get notifyPrChecksStatus =>
      'Avvisa quando la CI fallisce su una tua pull request, e quando torna verde.';

  @override
  String get notificationPrThreadActivity => 'Discussioni di revisione';

  @override
  String get notifyPrThreadActivity =>
      'Avvisa quando qualcuno risponde o risolve una discussione a cui partecipi.';

  @override
  String get notificationPrReminder => 'Promemoria pull request';

  @override
  String get notifyPrReminder =>
      'Avvisa quando scade un promemoria impostato su una pull request.';

  @override
  String notificationPrReminderDue(String repo, int number) {
    return 'Promemoria: $repo#$number';
  }

  @override
  String get notificationPrReadyToMerge => 'Pronto per l\'unione';

  @override
  String notificationPrReadyToMergeBody(String prTitle) {
    return '$prTitle soddisfa tutti i requisiti.';
  }

  @override
  String get notificationPrMergeBlocked => 'Non più unibile';

  @override
  String notificationPrMergeBlockedBodyConflicts(String prTitle) {
    return '$prTitle è in conflitto con il branch di base.';
  }

  @override
  String notificationPrMergeBlockedBodyBehind(String prTitle) {
    return '$prTitle è indietro rispetto al branch di base.';
  }

  @override
  String notificationPrMergeBlockedBodyReviews(String prTitle) {
    return '$prTitle attende una revisione obbligatoria.';
  }

  @override
  String notificationPrMergeBlockedBodyChanges(String prTitle) {
    return 'Un revisore ha chiesto modifiche su $prTitle.';
  }

  @override
  String notificationPrMergeBlockedBodyChecks(String prTitle) {
    return 'I controlli falliscono su $prTitle.';
  }

  @override
  String notificationPrMergeBlockedBodyOther(String prTitle) {
    return '$prTitle non può più essere unita.';
  }

  @override
  String get notificationPrApproved => 'Pull request approvata';

  @override
  String notificationPrApprovedBodyBy(String login, String prTitle) {
    return '$login ha approvato $prTitle';
  }

  @override
  String notificationPrApprovedBody(String prTitle) {
    return '$prTitle è stata approvata';
  }

  @override
  String notificationPrReviewersRemaining(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count revisori devono ancora rispondere',
      one: '1 revisore deve ancora rispondere',
      zero: 'nessun revisore rimasto',
    );
    return '$_temp0';
  }

  @override
  String get notificationPrChangesRequested => 'Modifiche richieste';

  @override
  String notificationPrChangesRequestedBodyBy(String login, String prTitle) {
    return '$login ha chiesto modifiche su $prTitle';
  }

  @override
  String notificationPrChangesRequestedBody(String prTitle) {
    return 'Sono state chieste modifiche su $prTitle';
  }

  @override
  String get notificationPrReviewDismissed => 'Approvazione annullata';

  @override
  String notificationPrReviewDismissedBody(String prTitle) {
    return '$prTitle deve essere revisionata di nuovo.';
  }

  @override
  String get notificationPrChecksFailed => 'Controlli falliti';

  @override
  String notificationPrChecksFailedBody(String checkName, String prTitle) {
    return '$checkName è fallito su $prTitle';
  }

  @override
  String notificationPrChecksFailedBodyUnnamed(String prTitle) {
    return 'I controlli falliscono su $prTitle';
  }

  @override
  String get notificationPrChecksRecovered => 'Controlli superati';

  @override
  String notificationPrChecksRecoveredBody(String prTitle) {
    return '$prTitle è di nuovo verde.';
  }

  @override
  String notificationPrMentionedInCommentBody(String login, String location) {
    return '$login ti ha menzionato in $location';
  }

  @override
  String get notificationPrThreadReplied => 'Nuova risposta';

  @override
  String notificationPrThreadRepliedBody(String login, String location) {
    return '$login ha risposto in $location';
  }

  @override
  String get notificationPrThreadResolved => 'Discussione risolta';

  @override
  String notificationPrThreadResolvedBody(String location) {
    return 'La tua discussione in $location è stata risolta.';
  }

  @override
  String notificationPrThreadResolvedBodyInPr(
    String location,
    String pullRequest,
  ) {
    return 'La tua discussione in $location nella pull request $pullRequest è stata risolta.';
  }

  @override
  String get notificationGroupAgents => 'Agenti';

  @override
  String get notificationGroupPullRequests => 'Pull request';

  @override
  String get notificationGroupMessages => 'Messaggi';

  @override
  String get notificationGroupTickets => 'Ticket';

  @override
  String get notificationGroupCalendar => 'Calendario';

  @override
  String get notificationGroupMachines => 'Macchine';

  @override
  String get notificationSectionSound => 'Suono';

  @override
  String get notificationSectionSchedule => 'Pianificazione';

  @override
  String get notificationSectionEvents => 'Eventi';

  @override
  String get notificationsMutedRepos => 'Repository silenziati';

  @override
  String notificationsMutedReposCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count repository silenziati',
      one: '1 repository silenziato',
      zero: 'Nessun repository silenziato',
    );
    return '$_temp0';
  }

  @override
  String get notificationsMuteRepo => 'Silenzia questo repository';

  @override
  String get onboardingLinuxDescription =>
      'Control Center può utilizzare container Linux per isolare l\'esecuzione degli agenti.';

  @override
  String get onboardingMacosDescription =>
      'Control Center utilizza il sandbox nativo su macOS per isolare l\'esecuzione degli agenti.';

  @override
  String get onboardingUnsupportedDescription =>
      'Sandbox non disponibile su questa piattaforma. L\'esecuzione degli agenti avverrà senza isolamento.';

  @override
  String get openArticlesInApp => 'Apri articoli nell\'app';

  @override
  String get openInBrowser => 'Apri nel browser';

  @override
  String get openedInYourBrowser => 'Aperto nel browser.';

  @override
  String get openLabel => 'Aperta';

  @override
  String get openOnGithub => 'Apri su GitHub';

  @override
  String get openStatus => 'Aperta';

  @override
  String get otherLabel => 'Altro';

  @override
  String get ownerOrganization => 'Proprietario / Organizzazione';

  @override
  String get p0 => 'P0';

  @override
  String get p1 => 'P1';

  @override
  String get p2 => 'P2';

  @override
  String get p3 => 'P3';

  @override
  String get passed => 'Superato';

  @override
  String get pasteValueHere => 'Incolla il valore qui';

  @override
  String get policies => 'Regole';

  @override
  String get policiesHint =>
      'Le politiche appariranno qui una volta che gli agenti promuoveranno fatti.';

  @override
  String get policy => 'Regola';

  @override
  String get popular => 'Popolari';

  @override
  String get port => 'Porta';

  @override
  String get postingEllipsis => 'Pubblicazione...';

  @override
  String get prCommits => 'Commit';

  @override
  String get prMergedBody => 'Una pull request è stata unita';

  @override
  String get prMoreActions => 'More actions';

  @override
  String get prMenuOpenIn => 'Apri in';

  @override
  String get prMenuCopyPrompt => 'Come prompt';

  @override
  String get prMenuCopyNumber => 'Numero pull request';

  @override
  String get prMenuCopyAppLink => 'Link all\'app';

  @override
  String get prMenuCopyTitleLink => 'Titolo come link Markdown';

  @override
  String get prMenuCopyBranch => 'Nome del branch';

  @override
  String get prMenuCopyCheckout => 'Comando checkout';

  @override
  String prMenuCopyForgeUrl(String forge) {
    return 'URL di $forge';
  }

  @override
  String get prMenuRemindMe => 'Ricordamelo';

  @override
  String prReminderFieldHint(String clock, String days, String weeks) {
    return 'Prova: $clock, $days, $weeks…';
  }

  @override
  String get prReminderInAnHour => 'Tra un\'ora';

  @override
  String get prReminderInThreeHours => 'Tra 3 ore';

  @override
  String get prReminderTomorrow => 'Domani';

  @override
  String get prReminderNextWeek => 'Settimana prossima';

  @override
  String get prReminderNextMonth => 'Tra un mese';

  @override
  String prReminderAt(String time) {
    return 'Ricordamelo $time';
  }

  @override
  String prReminderUnparsed(String clock, String days) {
    return 'Scrivi un orario come $clock o $days';
  }

  @override
  String get prReminderExampleClock => '16:00';

  @override
  String get prReminderExampleDays => '2 giorni';

  @override
  String get prReminderExampleWeeks => 'tra 5 settimane';

  @override
  String get prReminderInputRelativeMarkers => 'tra|fra';

  @override
  String get prReminderInputMinutes => 'min|minuto|minuti|m';

  @override
  String get prReminderInputHours => 'h|ora|ore';

  @override
  String get prReminderInputDays => 'g|gg|giorno|giorni';

  @override
  String get prReminderInputWeeks => 'sett|settimana|settimane';

  @override
  String get prReminderInputMonths => 'mese|mesi';

  @override
  String get prReminderInputOne => 'un|un\'|uno|una';

  @override
  String get prReminderInputToday => 'oggi';

  @override
  String get prReminderInputTomorrow => 'domani';

  @override
  String get prReminderInputNextWeek => 'settimana prossima|prossima settimana';

  @override
  String get prReminderInputWeekdayLeadIns => 'prossimo|prossima|il';

  @override
  String get prReminderInputAt => 'alle|all\'|a';

  @override
  String get prReminderInputClockMarkers => '-';

  @override
  String get prReminderInputNoon => 'mezzogiorno|mezzodì|mezzodi';

  @override
  String get prReminderInputMidnight => 'mezzanotte';

  @override
  String get prReminderInputMorning =>
      'mattina|mattino|di mattina|della mattina';

  @override
  String get prReminderInputAfternoon =>
      'pomeriggio|di pomeriggio|del pomeriggio';

  @override
  String get prReminderInputEvening => 'sera|di sera|della sera|stasera';

  @override
  String prReminderSetFor(String time) {
    return 'Promemoria impostato per $time';
  }

  @override
  String get prReminderCancel => 'Annulla promemoria';

  @override
  String get prReminderCancelled => 'Promemoria annullato';

  @override
  String prReminderFailed(String error) {
    return 'Impossibile salvare il promemoria: $error';
  }

  @override
  String get prTitle => 'Titolo della PR';

  @override
  String get reviewCommentHint =>
      'Basta fare clic su approva oppure, se ti va, aggiungi un commento o una reazione…';

  @override
  String get nothingToPreview => 'Niente da visualizzare in anteprima';

  @override
  String get previousMatch => 'Corrispondenza precedente (⇧↵)';

  @override
  String get priorityReviewsDescription =>
      'Revisioni prioritarie e panoramica delle repository.';

  @override
  String get prsCreated => 'PR create';

  @override
  String get prsMerged => 'PR unite';

  @override
  String get publishToGithub => 'Pubblica su GitHub';

  @override
  String get published => 'Pubblicato';

  @override
  String get pullRequestApproved => 'Pull request approvata';

  @override
  String get pullRequests => 'Pull request';

  @override
  String get questionLabel => 'Domanda';

  @override
  String get queued => 'In coda';

  @override
  String get react => 'Reagisci';

  @override
  String get readerPreferences => 'Preferenze lettore';

  @override
  String get reasoningEffort => 'Sforzo di ragionamento';

  @override
  String get recommendLabel => 'Raccomandazione';

  @override
  String recordingFromDevice(String device) {
    return 'Registrazione da $device.';
  }

  @override
  String get redownload => 'Scarica di nuovo';

  @override
  String get redownloadEmbeddingModel =>
      'Scaricare di nuovo il modello di embedding?';

  @override
  String get redownloadVoiceModel => 'Scaricare di nuovo il modello vocale?';

  @override
  String get refinePlan => 'Affina il piano';

  @override
  String get refresh => 'Aggiorna';

  @override
  String get refreshAll => 'Aggiorna tutto';

  @override
  String get refreshAllFeeds => 'Aggiorna tutti i feed';

  @override
  String get reject => 'Rifiuta';

  @override
  String get rejected => 'Rifiutato';

  @override
  String get reload => 'Ricarica';

  @override
  String get remove => 'Rimuovi';

  @override
  String get removeBookmark => 'Rimuovi segnalibro';

  @override
  String get removeEmbeddingModel => 'Rimuovere il modello di embedding?';

  @override
  String get removeLogo => 'Rimuovi logo';

  @override
  String get removeRepoFromWorkspace =>
      'Rimuovere la repository dallo spazio di lavoro?';

  @override
  String get removeVoiceModel => 'Rimuovere il modello vocale?';

  @override
  String get removed => 'Rimosso';

  @override
  String get renamed => 'Rinominato';

  @override
  String get reopen => 'Riapri';

  @override
  String get resolve => 'Risolvi';

  @override
  String get replyEllipsis => 'Rispondi…';

  @override
  String repoRemovedFromWorkspace(String name) {
    return '$name sarà rimosso da questo spazio di lavoro. I file locali su disco non saranno modificati.';
  }

  @override
  String get repoNoAccessBadge => 'Nessun accesso';

  @override
  String reposCount(int count) {
    return 'Repository ($count)';
  }

  @override
  String get reposDescription =>
      'I checkout locali a cui fa riferimento questo spazio di lavoro.';

  @override
  String get repositories => 'Repository';

  @override
  String repositoriesAddFailed(int count, String error) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count repository',
      one: '1 repository',
    );
    return 'Impossibile aggiungere $_temp0: $error';
  }

  @override
  String repositoriesAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count repository aggiunti',
      one: 'Repository aggiunto',
    );
    return '$_temp0';
  }

  @override
  String get repositoriesSettings => 'Impostazioni repository';

  @override
  String get repositoryName => 'Nome della repository';

  @override
  String get requestChanges => 'Richiedi modifiche';

  @override
  String get requested => 'Richiesto';

  @override
  String get requestedChanges => 'Modifiche richieste';

  @override
  String get requirements => 'Requisiti';

  @override
  String get reset => 'Ripristina';

  @override
  String get resolved => 'Risolto';

  @override
  String get enclosedTerminalTitle => 'Terminale isolato';

  @override
  String get enclosedTerminalStart => 'Apri la shell';

  @override
  String get enclosedTerminalStartHint =>
      'Questa shell viene eseguita nella VM usa e getta di questa conversazione. Si avvia quando la apri, non all’avvio dell’app.';

  @override
  String get terminalStreamReconnecting => 'flusso interrotto — riconnessione…';

  @override
  String get terminalStreamError => 'errore di flusso:';

  @override
  String get terminalShellExited => 'shell terminata';

  @override
  String get restartShell => 'Riavvia shell';

  @override
  String get retry => 'Riprova';

  @override
  String get review => 'Revisione';

  @override
  String get reviewedByMe => 'Revisionate da me';

  @override
  String get reviewers => 'Revisori';

  @override
  String get roleLabel => 'Ruolo';

  @override
  String get ruleHint => 'La regola della politica (markdown supportato)';

  @override
  String get ruleLabel => 'Regola';

  @override
  String get running => 'In esecuzione';

  @override
  String get runningLabel => 'in esecuzione';

  @override
  String get runs => 'Esecuzioni';

  @override
  String get sandboxBackendNativeLabel => 'Native sandbox';

  @override
  String get sandboxBackendMicrovmLabel => 'VM isolata';

  @override
  String get sandboxBackendNoneLabel => 'No isolation';

  @override
  String get sandboxLinuxInstall =>
      'Il sandbox nativo su Linux/WSL2 utilizza bubblewrap. Installa con:\\n\\n  sudo apt-get install bubblewrap socat ripgrep   # Debian/Ubuntu\\n  sudo dnf install bubblewrap socat ripgrep       # Fedora/RHEL\\n  sudo pacman -S bubblewrap socat ripgrep         # Arch';

  @override
  String get sandboxMacosBuiltIn =>
      'Il sandbox nativo è integrato in macOS — utilizza Apple Seatbelt (`sandbox-exec`). Nessuna installazione richiesta.';

  @override
  String get sandboxUnsupported =>
      'Il sandbox nativo non è ancora supportato su questa piattaforma. Torna a \"Nessun isolamento\".';

  @override
  String get sandboxingDisabledDescription =>
      'Gli agenti vengono eseguiti direttamente sull\'host con ambiente completo — non consigliato.';

  @override
  String sandboxingEnabledDescription(String backend) {
    return 'Tutte le invocazioni degli agenti vengono instradate attraverso $backend.';
  }

  @override
  String get save => 'Salva';

  @override
  String get saveChanges => 'Salva modifiche';

  @override
  String get adapterArguments => 'Argomenti aggiuntivi';

  @override
  String get adapterArgumentsHint => 'Flag CLI aggiuntivi (es. --yolo)';

  @override
  String get addVariable => 'Aggiungi variabile';

  @override
  String get environmentVariables => 'Variabili d\'ambiente';

  @override
  String get environmentVariablesDescription =>
      'Variabili d\'ambiente personalizzate passate a questo adattatore (es. chiavi API). Salvate nel portachiavi.';

  @override
  String get variableKey => 'Chiave';

  @override
  String get variableValue => 'Valore';

  @override
  String get savingEllipsis => 'Salvataggio…';

  @override
  String get scopeDiffToCommits =>
      'Filtra diff per commit — Maiusc-clic per un intervallo';

  @override
  String get noPrsMatchSearch => 'Nessuna pull request corrispondente';

  @override
  String get searchFactsHint => 'Cerca fatti...';

  @override
  String get searchFonts => 'Cerca font…';

  @override
  String get searchGifs => 'Cerca GIF';

  @override
  String get searchGifsHint => 'Cerca su KLIPY';

  @override
  String get searchInDiffHint => 'Cerca nel diff...';

  @override
  String get searchPlaceholder => 'Cerca...';

  @override
  String get searching => 'Ricerca in corso...';

  @override
  String secondsAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count secondi fa',
      one: '1 secondo fa',
    );
    return '$_temp0';
  }

  @override
  String get selectConversation => 'Seleziona una conversazione';

  @override
  String get selectLabel => 'Seleziona';

  @override
  String get semanticSearch => 'Ricerca semantica';

  @override
  String get send => 'Invia';

  @override
  String get sendFirstMessage => 'Invia il primo messaggio';

  @override
  String get sendMessage => 'Invia messaggio';

  @override
  String setGithubLinkDescription(String name) {
    return 'Imposta il proprietario GitHub e il nome della repository per $name. Questo viene usato per risolvere riferimenti a PR e issue come #123 nei contenuti markdown.';
  }

  @override
  String get setLabel => 'Imposta';

  @override
  String get settingsLabel => 'Impostazioni';

  @override
  String get settingsLanguage => 'Lingua';

  @override
  String get settingsLanguageDescription => 'Scegli la lingua dell\'app.';

  @override
  String get showNativeNotifications =>
      'Mostra notifiche di sistema per gli eventi.';

  @override
  String get signedIn => 'Autenticato.';

  @override
  String signedInAs(String username) {
    return 'Autenticato come $username.';
  }

  @override
  String get skillNameRequired => 'Il nome della competenza è obbligatorio.';

  @override
  String skillSaved(String name) {
    return 'Competenza \"$name\" salvata.';
  }

  @override
  String get skillsSourcesTab => 'Sorgenti';

  @override
  String get skillsGroupWorkspace => 'Spazio di lavoro';

  @override
  String get skillsGroupRepositories => 'Repository';

  @override
  String skillsRepoSkillReadOnly(String repo) {
    return 'Questa competenza è inclusa in $repo, quindi si modifica lì. Ogni esecuzione in questo spazio di lavoro può usarla.';
  }

  @override
  String get skillSourcesDisclaimer =>
      'Le skill vengono installate da repository GitHub che aggiungi. I metadati del repository non sono affidabili: la scansione antivirus è il vero segnale di sicurezza.';

  @override
  String get skillSourcesEmpty => 'Nessun repository di skill';

  @override
  String get skillSourcesEmptyHint =>
      'Aggiungi un repository GitHub per sfogliare le sue skill.';

  @override
  String get skillSourceAdd => 'Aggiungi repository';

  @override
  String get skillSourceAddTitle => 'Aggiungi repository di skill';

  @override
  String get skillSourceAddHint => 'https://github.com/propietario/repository';

  @override
  String get skillSourceInvalidUrl =>
      'Inserisci l\'URL di un repository GitHub (https://github.com/propietario/repository).';

  @override
  String skillSourceAdded(String repo) {
    return 'Repository $repo aggiunto.';
  }

  @override
  String skillSourceAlreadyAdded(String repo) {
    return 'Il repository $repo è già stato aggiunto.';
  }

  @override
  String skillSourceRemoved(String repo) {
    return 'Repository $repo rimosso.';
  }

  @override
  String get skillSourceRemove => 'Rimuovi';

  @override
  String skillSourceRemoveConfirmTitle(String repo) {
    return 'Rimuovere $repo?';
  }

  @override
  String get skillSourceRemoveConfirmBody =>
      'Le skill installate restano installate. Viene rimosso solo il catalogo del repository.';

  @override
  String get skillSourceNoSkills =>
      'Nessuna skill trovata in questo repository (una skill è una directory contenente un SKILL.md).';

  @override
  String get skillSourceRefresh => 'Aggiorna';

  @override
  String get skillSourceInstalledBadge => 'Installata';

  @override
  String get skillSourceUpdateBadge => 'Aggiornamento disponibile';

  @override
  String get skillSourceSlugTaken => 'Nome in uso';

  @override
  String skillSourceFilesCount(num count) {
    return '$count file';
  }

  @override
  String get skillSourceReadme => 'README';

  @override
  String get skillSourceNoReadme => 'Questa skill non ha un README.';

  @override
  String get skillSourceNoMatches => 'Nessuna skill corrisponde al tuo filtro.';

  @override
  String get skillUpdateAction => 'Aggiorna';

  @override
  String get skillUninstallAction => 'Disinstalla';

  @override
  String skillUninstallConfirmTitle(String slug) {
    return 'Disinstallare \"$slug\"?';
  }

  @override
  String skillUninstalled(String slug) {
    return 'Skill \"$slug\" disinstallata.';
  }

  @override
  String get skillFindingLine => 'riga';

  @override
  String get skillInstallAnywayOverride =>
      'Accetto il rischio — installa comunque';

  @override
  String skillInstalled(String slug) {
    return 'Competenza «$slug» installata.';
  }

  @override
  String get skillPreviewCapabilities => 'Capacità';

  @override
  String get skillPreviewFindings => 'Riscontri';

  @override
  String get skillPreviewGuardedActions => 'Azioni protette';

  @override
  String get skillPreviewLlmReviewed => 'Revisionato da LLM';

  @override
  String get skillPreviewNoCapabilities => 'Nessuna capacità dichiarata.';

  @override
  String get skillPreviewNoFindings => 'Nessun riscontro.';

  @override
  String get skillPreviewScanning => 'Scansione della competenza…';

  @override
  String get skillPreviewVerdictLabel => 'Verdetto della scansione';

  @override
  String get skillPreviewVerdictPass => 'Superato';

  @override
  String get skillPreviewVerdictQuarantine => 'In quarantena';

  @override
  String get skillPreviewVerdictWarn => 'Avviso';

  @override
  String get skillQuarantineWarning =>
      'Questa competenza è stata messa in quarantena dallo scanner. L\'installazione esegue codice sul tuo computer. Procedi solo se ti fidi della fonte e hai esaminato i riscontri.';

  @override
  String get skillNotScanned => 'Non analizzato';

  @override
  String get skillOriginGithub => 'GitHub';

  @override
  String get skillOriginManual => 'Manuale';

  @override
  String get skillOriginRuntimeLocal => 'Runtime locale';

  @override
  String get skillRulesStale => 'Analisi non aggiornata';

  @override
  String get skillSaveAnywayOverride => 'Comprendo il rischio — salva comunque';

  @override
  String get skillSaveBlockedBody =>
      'Il contenuto è stato bloccato prima di scrivere qualsiasi cosa.';

  @override
  String get skillSaveBlockedTitle => 'Salvataggio bloccato dall\'analisi';

  @override
  String get skillScanAction => 'Analizza';

  @override
  String get skillScanAll => 'Analizza tutto';

  @override
  String skillScanAllSummary(int pass, int warn, int quarantine) {
    return '$pass superati · $warn avvisi · $quarantine in quarantena';
  }

  @override
  String get skillStateDrifted => 'Modificato dopo l\'installazione';

  @override
  String get skillStateUnmanaged => 'Non gestito';

  @override
  String get skillSeverityBlocked => 'Bloccato';

  @override
  String get skillSeverityWarn => 'Avviso';

  @override
  String get skillsInstalledTab => 'Installate';

  @override
  String get skills => 'Competenze';

  @override
  String get skipAcceptRisk => 'Salta — Accetto il rischio';

  @override
  String get skipForNow => 'Salta per ora';

  @override
  String get skipSandboxing => 'Salta sandboxing';

  @override
  String get skipSandboxingDialogContent =>
      'Sei sicuro di voler saltare il sandbox? Questo permette agli agenti di eseguire codice sul tuo sistema senza isolamento.';

  @override
  String get somethingWentWrong => 'Qualcosa è andato storto';

  @override
  String sourceCount(int count) {
    return '$count fonte';
  }

  @override
  String sourceCountPlural(int count) {
    return '$count fonti';
  }

  @override
  String get splitDiff => 'Diff affiancato';

  @override
  String get startLabel => 'Avvia';

  @override
  String get startOnAppLaunch => 'Avvia all\'apertura dell\'app';

  @override
  String get statusLabel => 'Stato';

  @override
  String get onboardingStepConnect => 'Connetti';

  @override
  String get onboardingStepWorkspace => 'Spazio di lavoro';

  @override
  String get onboardingStepSandbox => 'Sandbox';

  @override
  String get onboardingStepVoice => 'Voce';

  @override
  String get stop => 'Ferma';

  @override
  String get stopped => 'Arrestato';

  @override
  String get success => 'Successo';

  @override
  String get successLabel => 'Successo';

  @override
  String get suggestion => 'Suggerimento';

  @override
  String get suggestLabel => 'Suggerimento';

  @override
  String get superseded => 'Sostituito';

  @override
  String get systemDefault => 'Predefinito di sistema';

  @override
  String get systemFonts => 'Font di sistema';

  @override
  String get systemPrompt => 'Prompt di sistema';

  @override
  String get talkToControlCenter => 'Parla con Control Center.';

  @override
  String get taskMentionSection => 'Attività';

  @override
  String get testLabel => 'Test';

  @override
  String get theme => 'Tema';

  @override
  String get themeDark => 'Scuro';

  @override
  String get themeLight => 'Chiaro';

  @override
  String get themeSystem => 'Sistema';

  @override
  String get thisCannotBeUndone => 'Questa azione non può essere annullata.';

  @override
  String get ticketLabel => 'Ticket';

  @override
  String get titleLabel => 'Titolo';

  @override
  String get todayLabel => 'Oggi';

  @override
  String get topic => 'Argomento';

  @override
  String get topicHint => 'es: Tech Stack, Design System';

  @override
  String get totalRuns => 'Esecuzioni totali';

  @override
  String trackingParamsCount(int count) {
    return '$count parametri di tracciamento';
  }

  @override
  String get typeCommandOrSearch => 'Digita un comando o cerca…';

  @override
  String get typography => 'Tipografia';

  @override
  String get unavailable => 'Non disponibile';

  @override
  String get unifiedDiff => 'Diff unificato';

  @override
  String get unknownAuthor => 'Sconosciuto';

  @override
  String get updateLabel => 'Aggiorna';

  @override
  String get updateToken => 'Aggiorna token';

  @override
  String updatedDaysAgo(int count) {
    return 'Aggiornato $count g fa';
  }

  @override
  String updatedHoursAgo(int count) {
    return 'Aggiornato $count h fa';
  }

  @override
  String get updatedJustNow => 'Aggiornato ora';

  @override
  String updatedMinutesAgo(int count) {
    return 'Aggiornato $count min fa';
  }

  @override
  String get useSandbox => 'Usa sandbox';

  @override
  String get userAgent => 'User-Agent';

  @override
  String get userAgentDescription =>
      'Lascia vuoto per usare lo User-Agent predefinito dell\'app. Alcuni siti bloccano gli User-Agent non browser.';

  @override
  String get usingSystemDefaultMicrophone =>
      'Utilizzo del microfono predefinito del sistema.';

  @override
  String get viewLabel => 'Visualizza';

  @override
  String get viewLogs => 'Vedi registri';

  @override
  String voiceInstallFailed(String error) {
    return 'Installazione non riuscita: $error';
  }

  @override
  String get voiceModelNotInstalled =>
      'Non installato. Scarica ~200 MB una sola volta; funziona interamente sul dispositivo.';

  @override
  String get voiceModelNotInstalledLabel => 'Modello vocale non installato.';

  @override
  String get voiceRedownloadBody =>
      'I file del modello esistenti saranno eliminati e l\'archivio di ~200 MB scaricato di nuovo. La trascrizione vocale non sarà disponibile fino al completamento del download.';

  @override
  String get voiceRemoveBody =>
      'La trascrizione vocale sarà disabilitata finché non la reinstalli. Puoi reinstallarla in qualsiasi momento.';

  @override
  String get voiceTranscription => 'Trascrizione vocale';

  @override
  String get weakIsolationDescription =>
      'Isolamento debole — solo limite di namespace, nessun limite di kernel.';

  @override
  String get whenOffServerStaysStopped =>
      'Se disattivato, il server rimane fermato finché non lo avvii.';

  @override
  String get speechModel => 'Modello vocale';

  @override
  String get speechModelHint =>
      'Usato per la trascrizione delle riunioni e il microfono del compositore.';

  @override
  String get voiceModelInstalled =>
      'Installato. Alimenta la trascrizione delle riunioni e il pulsante microfono del compositore.';

  @override
  String get meetingMicSilentWarning =>
      'Il microfono potrebbe essere disattivato — gli altri parlano ma non arriva nulla al microfono.';

  @override
  String get meetingSummaryPrivacyNotice =>
      'La registrazione e la trascrizione restano su questo computer. Il riepilogo è scritto da un agente, quindi se usa un modello cloud la trascrizione e le note vengono inviate a quel fornitore.';

  @override
  String get meetingTemplates => 'Modelli di note riunione';

  @override
  String get meetingTemplatesHint =>
      'Adatta il riassunto IA a un tipo di riunione. Il modello attivo si applica ai riassunti nuovi e rieseguiti.';

  @override
  String get meetingTemplateActive => 'Modello attivo';

  @override
  String get meetingTemplateAdd => 'Aggiungi modello';

  @override
  String get meetingTemplateNewTitle => 'Nuovo modello';

  @override
  String get meetingTemplateEditTitle => 'Modifica modello';

  @override
  String get meetingTemplateNameLabel => 'Nome';

  @override
  String get meetingTemplateNameHint => 'es. Revisione sprint';

  @override
  String get meetingTemplateInstructionsLabel => 'Istruzioni';

  @override
  String get meetingTemplateInstructionsHint =>
      'Come deve l’IA strutturare ed enfatizzare queste note?';

  @override
  String get agentAssistant => 'Assistente';

  @override
  String get workingMemory => 'Memoria di lavoro';

  @override
  String get workspaceName => 'Nome dello spazio di lavoro';

  @override
  String get workspaceScopedSkills =>
      'File di competenze con ambito spazio di lavoro collegati agli agenti.';

  @override
  String get workspaces => 'Spazi di lavoro';

  @override
  String get conversationWorkingMemoryHint =>
      'Note, osservazioni e piani che le esecuzioni di questa conversazione conservano tra un turno e l’altro…';

  @override
  String get writeSkillContent =>
      'Scrivi il contenuto della competenza qui (Markdown)…';

  @override
  String yearsAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count anni fa',
      one: '1 anno fa',
    );
    return '$_temp0';
  }

  @override
  String get yesterday => 'ieri';

  @override
  String get focusModeStart => 'Inizia sessione di focus';

  @override
  String get focusModeConfigTitle => 'Inizia sessione di focus';

  @override
  String get focusModeGoalLabel => 'Obiettivo';

  @override
  String get focusModeGoalHint => 'Su cosa stai lavorando?';

  @override
  String get focusModeDurationLabel => 'Durata';

  @override
  String get focusModeBlockNotifications => 'Blocca notifiche';

  @override
  String get focusModeStartButton => 'Inizia';

  @override
  String get focusModeFloat => 'Minimizza nella barra';

  @override
  String get dismiss => 'Ignora';

  @override
  String get acceptAndResolve => 'Accetta e risolvi';

  @override
  String reviewFatigueWarning(int minutes) {
    return 'Sembra che tu stia facendo molte revisioni consecutive. Fai una pausa!';
  }

  @override
  String get notificationSound => 'Suono di notifica';

  @override
  String get notificationSoundDescription =>
      'Suono riprodotto quando viene mostrata una notifica.';

  @override
  String get notificationSoundNone => 'Nessuno';

  @override
  String get notificationSoundPing => 'Ping';

  @override
  String get notificationSoundChime => 'Chime';

  @override
  String get notificationSoundSoftPing => 'Ping delicato';

  @override
  String get notificationSoundDing => 'Ding';

  @override
  String get notificationSoundBell => 'Campana';

  @override
  String get notificationSoundDeskBell => 'Campanello da banco';

  @override
  String get notificationSoundMessageLanded => 'Messaggio arrivato';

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
  String get notificationSoundTest => 'Prova';

  @override
  String get notificationVolume => 'Volume';

  @override
  String noPrsByUserInWorkspace(String login) {
    return 'Nessuna PR di @$login in questo spazio di lavoro';
  }

  @override
  String get usersLabel => 'Utenti';

  @override
  String get mergePullRequest => 'Merge pull request';

  @override
  String get forceMergePullRequest => 'Force merge pull request';

  @override
  String get bypassAndMerge => 'Ignora le regole e unisci';

  @override
  String get resolveConflicts => 'Risolvi i conflitti';

  @override
  String get reviewAgain => 'Rivedi di nuovo';

  @override
  String get prRailActionsLabel => 'Azioni sulla pull request';

  @override
  String mergeCommitsWillBeSquashed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count commit verranno sottoposti a squash',
      one: '1 commit verrà sottoposto a squash',
    );
    return '$_temp0';
  }

  @override
  String mergeBranchesSemantics(String head, String base) {
    return 'Unisce $head in $base';
  }

  @override
  String reviewFilesViewedProgress(int viewed, int total) {
    return '$viewed file su $total visualizzati';
  }

  @override
  String get closePullRequest => 'Close pull request';

  @override
  String get closePullRequestConfirm =>
      'Are you sure you want to close this pull request?';

  @override
  String get stackedPullRequests => 'Pull request in stack';

  @override
  String partOfStack(int position, int total) {
    return 'Parte di uno stack ($position di $total)';
  }

  @override
  String get createStack => 'Crea stack';

  @override
  String get createStackDialogTitle => 'Crea uno stack di pull request';

  @override
  String createStackDialogBody(int count) {
    return 'Queste $count pull request verranno impilate, dal basso verso l\'alto:';
  }

  @override
  String get createStackInvalidSelection =>
      'Seleziona almeno due pull request dello stesso repository per creare uno stack';

  @override
  String get createStackNotAChain =>
      'Le pull request selezionate non formano una catena: il branch base di ognuna deve essere il branch head della precedente';

  @override
  String get createStackAlreadyStacked =>
      'Una o più pull request selezionate sono già in uno stack';

  @override
  String get stackCreated => 'Stack creato';

  @override
  String get stackCreationFailed => 'Impossibile creare lo stack';

  @override
  String get squashAndMerge => 'Squash and merge';

  @override
  String get createMergeCommit => 'Create a merge commit';

  @override
  String get rebaseAndMerge => 'Rebase and merge';

  @override
  String get mergeMethod => 'Metodo di merge';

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
  String get markReadyForReview => 'Pronta per la revisione';

  @override
  String get markReadyForReviewConfirm =>
      'Questa pull request uscirà dalla bozza. I revisori vengono avvisati, i controlli richiesti iniziano a vincolare il merge e si avvia qualsiasi automazione in attesa di pull request pronte.';

  @override
  String get convertToDraft => 'Converti in bozza';

  @override
  String get convertToDraftConfirm =>
      'Questa pull request tornerà in bozza. Le richieste di revisione in sospeso verranno annullate e non potrà essere unita finché non la contrassegni di nuovo come pronta.';

  @override
  String get pullRequestMarkedReady =>
      'Pull request contrassegnata come pronta per la revisione';

  @override
  String get pullRequestConvertedToDraft => 'Pull request convertita in bozza';

  @override
  String failedToMarkPrReady(String error) {
    return 'Impossibile contrassegnare come pronta per la revisione: $error';
  }

  @override
  String failedToConvertPrToDraft(String error) {
    return 'Impossibile convertire in bozza: $error';
  }

  @override
  String get checksFailing => 'Controlli falliti';

  @override
  String get reviewsPending => 'Some reviews are pending';

  @override
  String get mergeConflictsWithBase =>
      'Questo branch ha conflitti che devono essere risolti';

  @override
  String get branchOutOfDateWithBase =>
      'Questo branch non è aggiornato rispetto al branch di base';

  @override
  String get mergeBlockedByBranchProtection =>
      'La protezione del branch blocca questo merge';

  @override
  String get confirm => 'Conferma';

  @override
  String get trustedSitesSectionTitle => 'Siti attendibili';

  @override
  String get trustedSitesEmpty =>
      'Nessun sito attendibile. Aggiungi un dominio per disabilitare il blocco.';

  @override
  String get addTrustedSite => 'Aggiungi sito attendibile';

  @override
  String get removeTrustedSite => 'Rimuovi';

  @override
  String get disableBlockingForThisSite => 'Disabilita blocco su questo sito';

  @override
  String get enableBlockingForThisSite => 'Abilita blocco su questo sito';

  @override
  String get enterDomainHint => 'es. esempio.com';

  @override
  String get invalidDomain => 'Inserisci un dominio valido (es. esempio.com)';

  @override
  String get pageLoadTimedOut =>
      'Caricamento pagina scaduto. Ricarica o apri nel browser.';

  @override
  String get pipelinesScreenTitle => 'Pipelines';

  @override
  String get pipelinesScreenSubtitle =>
      'Declarative multi-step agent workflows';

  @override
  String get pipelinesRunPipeline => 'Esegui pipeline';

  @override
  String get pipelineRunLauncherTitle => 'Esegui pipeline';

  @override
  String get pipelineRunSubtitle =>
      'Scegli un pipeline e compila i suoi input per avviare un\'esecuzione.';

  @override
  String get pipelineRunNoInputsBadge => 'Nessun input';

  @override
  String pipelineRunInputsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count input',
      one: '1 input',
    );
    return '$_temp0';
  }

  @override
  String get pipelineRunNoInputs => 'Questo pipeline non richiede input.';

  @override
  String get pipelineRunSubmit => 'Esegui pipeline';

  @override
  String get pipelineRunCouldNotStart => 'Impossibile avviare l\'esecuzione.';

  @override
  String pipelineRunStarted(String name) {
    return '$name avviato';
  }

  @override
  String get pipelineRunEmptyTitle =>
      'Nessun pipeline pronto per l\'esecuzione';

  @override
  String get pipelineRunEmptyHint =>
      'Abilita un pipeline e attiva l\'esecuzione manuale nel suo editor per avviarlo qui.';

  @override
  String get pipelineRunManagePipelines => 'Gestisci pipeline';

  @override
  String get pipelineRunSettingsConcurrencyTitle => 'Concorrenza';

  @override
  String get pipelineRunSettingsMaxParallel => 'Esecuzioni parallele max';

  @override
  String get pipelineRunSettingsMaxParallelHelp =>
      'Lascia vuoto per illimitato. Le esecuzioni in eccesso attendono in coda e partono quando si libera un posto.';

  @override
  String get pipelineRunSettingsMaxParallelHint => 'Illimitato';

  @override
  String get pipelineRunSettingsMaxParallelInvalid =>
      'Inserisci un numero intero maggiore o uguale a 1, oppure lascia vuoto per illimitato.';

  @override
  String get pipelineRunSettingsCostCap => 'Limite di spesa per esecuzione';

  @override
  String get pipelineRunSettingsCostCapHint => 'Nessun limite';

  @override
  String get pipelineRunSettingsCostCapHelp =>
      'In dollari. Un\'esecuzione che lo raggiunge resta in attesa finché qualcuno non alza il suo limite. Lascia vuoto per nessun limite.';

  @override
  String pipelineRunSettingsCostCapInvalid(String ceiling) {
    return 'Inserisci un importo superiore a zero, fino a $ceiling, oppure lascia vuoto.';
  }

  @override
  String get pipelineRunSettingsInputsTitle => 'Input';

  @override
  String get pipelineRunSettingsAddInput => 'Aggiungi input';

  @override
  String get pipelineRunSettingsNoInputs => 'Ancora nessun input.';

  @override
  String get pipelineInputEditTitle => 'Campo di input';

  @override
  String get pipelineInputKeyLabel => 'Chiave';

  @override
  String get pipelineInputKeyHelp =>
      'Chiave di stato in cui viene memorizzato il valore (es. repo_full_name).';

  @override
  String get pipelineInputLabelLabel => 'Etichetta';

  @override
  String get pipelineInputTypeLabel => 'Tipo';

  @override
  String get pipelineInputOptionsLabel => 'Opzioni (separate da virgole)';

  @override
  String get pipelineInputDefaultLabel => 'Valore predefinito';

  @override
  String get pipelineInputPlaceholderLabel => 'Segnaposto';

  @override
  String get pipelineInputHelpLabel => 'Testo di aiuto';

  @override
  String get pipelineInputRequiredLabel => 'Obbligatorio';

  @override
  String get pipelineInputTypeText => 'Testo';

  @override
  String get pipelineInputTypeMultiline => 'Testo multiriga';

  @override
  String get pipelineInputTypeNumber => 'Numero';

  @override
  String get pipelineInputTypeBoolean => 'Interruttore';

  @override
  String get pipelineInputTypeSelect => 'Selezione';

  @override
  String get pipelineRunsEmpty => 'No pipeline runs yet';

  @override
  String get pipelineRunsEmptyHint =>
      'Fai clic su «Esegui pipeline» per avviarne uno.';

  @override
  String get pipelinesNoSteps => 'No steps recorded yet';

  @override
  String get pipelinesNoActiveWorkspace =>
      'Seleziona uno spazio di lavoro per vedere le sue pipeline';

  @override
  String pipelinesLoadError(String error) {
    return 'Impossibile caricare le pipeline: $error';
  }

  @override
  String pipelinesRunFailed(String error) {
    return 'Impossibile avviare la pipeline: $error';
  }

  @override
  String get pipelineStatusPending => 'Pending';

  @override
  String get pipelineStatusQueued => 'In coda';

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
    return '$completed di $total passaggi';
  }

  @override
  String get pipelineStepStarted => 'Avviato';

  @override
  String get pipelineStepFinished => 'Completato';

  @override
  String get pipelineStepDurationLabel => 'Durata';

  @override
  String get pipelineStepError => 'Errore';

  @override
  String get pipelineStepInput => 'Input';

  @override
  String get pipelineStepOutput => 'Output';

  @override
  String get pipelineStepNotExecuted => 'Non ancora eseguito';

  @override
  String pipelineRunFailedAtStep(String step) {
    return 'Non riuscito in $step';
  }

  @override
  String get pipelineRunTriggerManual => 'Manuale';

  @override
  String get pipelineStepSkippedReason => 'Saltato';

  @override
  String get pipelineStepPriorAttempts => 'Tentativi precedenti';

  @override
  String get pipelineStepAttemptLabel => 'Tentativo';

  @override
  String pipelineStepAttemptN(int number) {
    return 'Tentativo $number';
  }

  @override
  String get pipelineStepAttemptInterrupted => 'Interrotto';

  @override
  String get pipelineRunColumnPipeline => 'Pipeline';

  @override
  String get pipelineRunColumnDuration => 'Durata';

  @override
  String get pipelineRunQueueNext => 'Successivo';

  @override
  String pipelineRunQueuePosition(int position) {
    return '$positionº in coda';
  }

  @override
  String get pipelineRunColumnStarted => 'Avviato';

  @override
  String pipelineRunRerunAgo(String time) {
    return 'Rieseguito $time';
  }

  @override
  String pipelineRunAttempt(int number) {
    return 'Tentativo $number';
  }

  @override
  String get pipelineRunAttempts => 'Tentativi';

  @override
  String pipelineRunAttemptOf(int number, int total) {
    return 'Tentativo $number di $total';
  }

  @override
  String get pipelineRunLatestAttempt => 'Ultimo tentativo';

  @override
  String pipelineRunFirstStarted(String time) {
    return 'primo avvio $time';
  }

  @override
  String get pipelineRunFilterAll => 'Tutti';

  @override
  String get pipelineRunFilterEmpty =>
      'Nessuna esecuzione corrisponde a questo filtro';

  @override
  String get relativeJustNow => 'proprio ora';

  @override
  String relativeMinutesAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count min fa',
      one: '1 min fa',
    );
    return '$_temp0';
  }

  @override
  String relativeHoursAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ore fa',
      one: '1 ora fa',
    );
    return '$_temp0';
  }

  @override
  String relativeDaysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count giorni fa',
      one: '1 giorno fa',
    );
    return '$_temp0';
  }

  @override
  String get pipelinesNav => 'Pipelines';

  @override
  String get pipelinesTitle => 'Pipelines';

  @override
  String get pipelinesSubtitle =>
      'Editor drag-and-drop per le pipeline che collegano esecuzioni di agenti, controlli e approvazioni.';

  @override
  String get pipelinesNew => 'Nuova pipeline';

  @override
  String get pipelinesEmpty => 'Nessuna pipeline. Creane una per iniziare.';

  @override
  String get pipelineBuiltInBadge => 'Integrato';

  @override
  String get pipelineDuplicate => 'Duplica';

  @override
  String pipelineCopyName(String name) {
    return '$name (copia)';
  }

  @override
  String get pipelineMoreActions => 'Altre azioni';

  @override
  String get pipelineReadOnlyNotice =>
      'Le pipeline integrate sono di sola lettura. Duplica questa per apportare modifiche.';

  @override
  String get pipelineAlwaysOn =>
      'Sempre attiva. Altre funzionalità dipendono da questa pipeline.';

  @override
  String get pipelineTriggerLabel => 'Attivatore';

  @override
  String get pipelineDeleteConfirmTitle => 'Eliminare la pipeline?';

  @override
  String pipelineDeleteConfirmBody(String name) {
    return 'Eliminare la pipeline $name? Non è possibile annullare.';
  }

  @override
  String get pipelineEditorSubtitle =>
      'Trascina tipi di nodi dalla barra laterale sul canvas e collegali.';

  @override
  String get unsavedChanges => 'Modifiche non salvate';

  @override
  String get nodeLibraryTitle => 'Libreria nodi';

  @override
  String get nodeLibraryHint =>
      'Trascina una voce sul canvas per aggiungere un nodo.';

  @override
  String get editorEmptyCanvas =>
      'Trascina un nodo dalla libreria per iniziare.';

  @override
  String get pipelineWhenThisHappens => 'Quando succede questo';

  @override
  String get pipelineDoThis => 'Fai questo';

  @override
  String get pipelineTidyUp => 'Riordina il layout';

  @override
  String get pipelineEditorHint =>
      'Trascina i passaggi per disporli · trascina una maniglia per collegare';

  @override
  String get pipelineRemoveConnection => 'Rimuovi connessione';

  @override
  String get pipelineDragToConnect => 'Trascina per collegare';

  @override
  String get pipelineNewDefaultName => 'Nuova pipeline';

  @override
  String get nodeCategoryTriggers => 'Trigger';

  @override
  String get triggerEventWebhook => 'Webhook';

  @override
  String get pipelineAddTrigger => 'Aggiungi un trigger';

  @override
  String get nodeConfigTitle => 'Configurazione nodo';

  @override
  String get nodeConfigLabel => 'Etichetta';

  @override
  String get nodeSectionSubPipeline => 'Sub-pipeline';

  @override
  String get nodeConfigCallPipeline => 'Pipeline da eseguire';

  @override
  String get nodeConfigCallPipelineHint => 'Scegli una pipeline…';

  @override
  String get nodeConfigCallPipelineMissing =>
      'Questo passaggio richiede una pipeline da eseguire.';

  @override
  String get nodeConfigCallNoPipeline => 'Nessuna pipeline scelta';

  @override
  String get nodeConfigCallInputsHelp =>
      'Con cosa parte la pipeline. Scrivi un valore oppure un segnaposto a doppia parentesi graffa per passarne uno da questa esecuzione. Un segnaposto da solo passa il valore invariato, quindi una lista resta lista. Questi hanno la precedenza sulle chiavi di input con lo stesso nome.';

  @override
  String get nodeConfigCallInputName => 'Nome input';

  @override
  String get nodeConfigCallInputValue => 'Valore';

  @override
  String get pipelineNodeSectionPrompt => 'Prompt';

  @override
  String get pipelineAgentsSection => 'Agenti';

  @override
  String get pipelineAgentsNoneLinked =>
      'Nessun nodo Agente collegato. Trascina dalla porta di un nodo Agente fino al bordo inferiore di questo nodo per collegarlo.';

  @override
  String pipelineAgentsResolved(String model, String skills) {
    return 'Esegue con: $model · $skills';
  }

  @override
  String get pipelineAgentModelWorkspaceDefault =>
      'modello predefinito dello spazio di lavoro';

  @override
  String get pipelineAgentModelUnsetDefault =>
      'Modello predefinito dello spazio di lavoro';

  @override
  String get pipelineAgentModelUnsetLinked => 'Modello degli agenti collegati';

  @override
  String get pipelineAgentSkillsAllShort => 'tutte le competenze';

  @override
  String pipelineAgentSkillsSome(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count competenze',
      one: '1 competenza',
      zero: 'nessuna competenza',
    );
    return '$_temp0';
  }

  @override
  String get pipelineAgentDefineHere => 'Definisci qui';

  @override
  String get pipelineAgentDefineHereHelp =>
      'Si applica oltre ai nodi Agente collegati: le sue istruzioni vengono dopo le loro, il suo modello prevale e le sue competenze si aggiungono alle loro.';

  @override
  String get pipelineAgentsNotAnAgent =>
      'Non è un nodo Agente di questa pipeline';

  @override
  String get pipelineAgentsMoveUp => 'Sposta su';

  @override
  String get pipelineAgentsMoveDown => 'Sposta giù';

  @override
  String get pipelineAgentsOpen => 'Mostra nodo';

  @override
  String get pipelineAgentsUnlink => 'Scollega';

  @override
  String get pipelineAgentNodeTitle => 'Agente';

  @override
  String get pipelineAgentEyebrow => 'Agente';

  @override
  String get pipelineAgentDragToLink =>
      'Trascina su un nodo per collegare questo agente';

  @override
  String pipelineAgentTileSemantics(String name) {
    return 'Nodo Agente $name';
  }

  @override
  String pipelineAgentTileSubtitle(String model, String skills) {
    return '$model · $skills';
  }

  @override
  String get pipelineAgentUsedBy => 'Collegato a';

  @override
  String get pipelineAgentUsedByNone =>
      'Nessun nodo esegue ancora questo agente.';

  @override
  String get pipelineAgentName => 'Nome';

  @override
  String get pipelineAgentNameHint => 'Revisore';

  @override
  String get pipelineAgentPrompt => 'Istruzioni';

  @override
  String get pipelineAgentPromptHelp =>
      'Chi è l’agente e come lavora. Viene prima del prompt di ogni nodo che lo esegue.';

  @override
  String get pipelineAgentPromptHint =>
      'Revisioni le pull request per correttezza e sicurezza.';

  @override
  String get pipelineAgentModel => 'Modello';

  @override
  String get pipelineAgentSkills => 'Competenze';

  @override
  String get pipelineAgentSkillsAll => 'Offri tutte le competenze';

  @override
  String get pipelineAgentSkillsAllHelp =>
      'Include le competenze aggiunte in seguito.';

  @override
  String get pipelineAgentSkillsSearch => 'Cerca competenze';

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
      other: '$selectedString di $totalString selezionate',
      one: '$selectedString di 1 selezionata',
    );
    return '$_temp0';
  }

  @override
  String get pipelineAgentSkillsSelectAll => 'Seleziona tutte';

  @override
  String get pipelineAgentSkillsSelectNone => 'Deseleziona tutte';

  @override
  String get pipelineAgentSkillsWorkspaceGroup => 'Spazio di lavoro';

  @override
  String get pipelineAgentSkillsWorkspaceEmpty =>
      'Nessuna competenza dello spazio di lavoro installata.';

  @override
  String get pipelineAgentSkillsMissingGroup => 'Non più disponibili';

  @override
  String get pipelineIssueAgentMissing =>
      'Questo nodo esegue un agente ma non ne indica nessuno. Collega un nodo Agente o definiscine uno qui.';

  @override
  String pipelineIssueAgentRefInvalid(String name) {
    return 'Collega “$name”, che non è un nodo Agente di questa pipeline.';
  }

  @override
  String get pipelineIssueAgentNodeEmpty =>
      'Questo nodo Agente non definisce nulla. Dagli istruzioni, un modello o competenze.';

  @override
  String get pipelineIssueAgentNodeUnlinked =>
      'Nessun nodo esegue questo agente. Collegalo a un nodo che esegue un agente, oppure rimuovilo.';

  @override
  String get pipelineIssueAgentLinkMisplaced =>
      'Questo nodo non esegue alcun agente, quindi non può collegarne o definirne uno.';

  @override
  String get pipelineIssueAgentNodeWired =>
      'Un nodo Agente non viene mai eseguito nel flusso. Collegalo all’ingresso agente di un nodo invece di connetterlo con un cavo.';

  @override
  String pipelineIssueAgentSkillInvalid(String ref) {
    return '“$ref” non è un riferimento a una competenza.';
  }

  @override
  String get pipelineIssueAgentModelIncomplete =>
      'Scegli il modello e il suo provider insieme.';

  @override
  String get pipelineIssueError => 'Errore';

  @override
  String get pipelineIssueWarning => 'Avviso';

  @override
  String pipelineIssuesBlocking(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nodi da correggere',
      one: '1 nodo da correggere',
    );
    return '$_temp0';
  }

  @override
  String pipelineIssuesWarnings(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nodi da controllare',
      one: '1 nodo da controllare',
    );
    return '$_temp0';
  }

  @override
  String modelFieldOption(String name, String lane) {
    return '$name · $lane';
  }

  @override
  String modelFieldUnavailable(String ref) {
    return '$ref (non disponibile)';
  }

  @override
  String get modelFieldLabel => 'Modello';

  @override
  String get nodeSectionGoal => 'Budget e contratto';

  @override
  String get nodeSectionData => 'Input e output';

  @override
  String get nodeSectionFlow => 'Quando viene eseguito';

  @override
  String get nodeSectionFailure => 'Timeout e tentativi';

  @override
  String get nodeSectionOutputRules => 'Regole di output';

  @override
  String get nodeSectionRetention => 'Conservazione';

  @override
  String get nodeSectionFilter => 'Filtro';

  @override
  String get triggerSectionTiming => 'Pianificazione';

  @override
  String get triggerSectionEndpoint => 'Endpoint';

  @override
  String nodeSectionSetCount(int count) {
    return '$count con valore';
  }

  @override
  String get nodeConfigStartWhen => 'Avvia quando';

  @override
  String get nodeConfigStartWhenAny => 'Qualsiasi passo in ingresso termina';

  @override
  String get nodeConfigStartWhenAll =>
      'Tutti i passi in ingresso sono terminati';

  @override
  String nodeConfigRoomFromNode(String node) {
    return 'Aperto da $node';
  }

  @override
  String get nodeConfigRoomHint => 'Scegli uno spazio…';

  @override
  String get nodeConfigRoomHelp =>
      'Dove lavorano gli agenti di questo nodo: lo spazio che un nodo Open conversation apre per l\'esecuzione, oppure uno spazio esistente.';

  @override
  String get nodeConfigRoomMissing =>
      'Questo nodo richiede uno spazio. Aggiungi prima un nodo Open conversation o scegli uno spazio esistente.';

  @override
  String get nodeSectionNotification => 'Notifica';

  @override
  String get nodeConfigNotifyTitle => 'Titolo';

  @override
  String get nodeConfigNotifyTitleHint => 'Pipeline completata';

  @override
  String get nodeConfigNotifyMessage => 'Messaggio';

  @override
  String get nodeSectionLoop => 'Ciclo';

  @override
  String get nodeConfigLoopList => 'Lista da scorrere';

  @override
  String get nodeConfigLoopListHelp =>
      'La chiave di stato che contiene la lista. Il nodo esegue il suo agente una volta per elemento.';

  @override
  String get nodeConfigLoopItem => 'Nome dell\'elemento';

  @override
  String get nodeConfigLoopItemHelp =>
      'Come si chiama ogni elemento nel prompt, come segnaposto a doppia parentesi graffa. Se lasciato vuoto, si usa item.';

  @override
  String get nodeConfigInputKeys => 'Chiavi di input (separate da virgole)';

  @override
  String get nodeConfigInputKeysHelp =>
      'Chiavi di stato consumate da questo nodo. Usate per la sostituzione dei segnaposto nel prompt.';

  @override
  String get nodeConfigRepos => 'Repository da clonare';

  @override
  String get nodeConfigReposHelp =>
      'Repository clonati e indicizzati quando questo nodo avvia la sua conversazione. Selezionarli tutti li clona tutti (comportamento predefinito).';

  @override
  String get nodeConfigRepoBranchHint => 'Ramo (predefinito)';

  @override
  String get nodeConfigRepoBranchHelp =>
      'Il ramo da cui viene creata ogni copia. Lascia vuoto per il ramo predefinito del repository — la copia di lavoro riceve un ramo proprio, quindi nulla di ciò che un agente committa finisce su questo.';

  @override
  String nodeConfigReposDynamic(String entries) {
    return 'Voci dinamiche mantenute: $entries';
  }

  @override
  String get nodeConfigCreateConversation =>
      'Apri una conversazione al suo interno';

  @override
  String get nodeConfigCreateConversationHelp =>
      'Lascialo disattivato quando seguono più nodi agente: ognuno apre il proprio flusso con un nome. Attivalo quando segue un solo nodo agente, così la stanza non mostra mai una conversazione senza titolo accanto.';

  @override
  String get nodeConfigConversationTitle => 'Nome della conversazione';

  @override
  String get nodeConfigConversationTitleHelp =>
      'Dai lo stesso nome al nodo agente a valle e lavoreranno entrambi in un unico flusso. Per impostazione predefinita, l\'etichetta del nodo.';

  @override
  String get nodeConfigSpaceName => 'Nome dello spazio';

  @override
  String get nodeConfigSpaceNameHelp =>
      'Come si chiama la stanza che questo nodo apre. Supporta gli stessi segnaposto di stato di un prompt. Lascia vuoto per usare l\'etichetta del nodo.';

  @override
  String get nodeConfigSpaceNameHint => 'Revisione di pr_number';

  @override
  String get nodeConfigStreamTitle => 'Nome della conversazione';

  @override
  String get nodeConfigStreamTitleHelp =>
      'Il flusso con nome in cui lavora l\'agente di questo nodo dentro la stanza. Supporta gli stessi segnaposto di stato di un prompt. Se lo lasci vuoto il turno finisce nella conversazione permanente della stanza, dove un fan-out intreccia ogni agente.';

  @override
  String get nodeConfigConversationTitleHint => 'Analisi dell\'architettura';

  @override
  String get nodeConfigOutputKey => 'Chiave di output';

  @override
  String nodeConfigOutputKeyHelp(String reference) {
    return 'I passaggi successivi lo leggono come $reference.';
  }

  @override
  String get variableInsert => 'Inserisci una variabile';

  @override
  String get variableNoMatch => 'Nessuna variabile corrisponde';

  @override
  String get variableSourceStep => 'Output dei passaggi';

  @override
  String get variableSourceInput => 'Input dell\'esecuzione';

  @override
  String get variableSourceTrigger => 'Trigger';

  @override
  String get variableSourceRun => 'Ogni esecuzione';

  @override
  String get variableSourceLoop => 'Questo ciclo';

  @override
  String variableFromStep(String step) {
    return 'Scritta dal passaggio $step';
  }

  @override
  String variableFromTrigger(String trigger) {
    return 'Inviata dal trigger $trigger';
  }

  @override
  String get variableFromTriggerAny => 'Inviata dal trigger';

  @override
  String variableFromInput(String input) {
    return 'L\'input dell\'esecuzione $input, compilato per un\'esecuzione manuale';
  }

  @override
  String get variableFromRun => 'Impostata per ogni esecuzione';

  @override
  String get variableFromLoop =>
      'L\'elemento su cui sta lavorando questo ciclo';

  @override
  String get variableMayBeMissing =>
      'Non tutte le esecuzioni la hanno. Se manca, viene letta come vuota.';

  @override
  String get variableUnknown =>
      'Nessun passaggio prima di questo la fornisce. Viene letta come vuota.';

  @override
  String get variableUnverified =>
      'Non elencata per questo passaggio. Viene letta come vuota, a meno che il trigger non la invii.';

  @override
  String variableNotUpstream(String step) {
    return 'Il passaggio $step la scrive, ma non viene eseguito prima di questo. Collega quel passaggio a monte.';
  }

  @override
  String variableFieldWarning(String names) {
    return 'Non disponibili qui: $names';
  }

  @override
  String get variableTypeText => 'Testo';

  @override
  String get variableTypeNumber => 'Numero';

  @override
  String get variableTypeBoolean => 'Vero o falso';

  @override
  String get variableTypeList => 'Elenco';

  @override
  String get variableTypeObject => 'Oggetto';

  @override
  String get nodeConfigPrompt => 'Template del prompt';

  @override
  String get nodeConfigPromptHelp =>
      'Usa segnaposto a doppia parentesi graffa per inserire valori dallo stato a runtime.';

  @override
  String get nodeConfigScript => 'Script bash';

  @override
  String get nodeConfigScriptHelp =>
      'Eseguito con bash -c nella sandbox del sistema operativo. GH_TOKEN e GITHUB_TOKEN contengono un token di sola lettura per il repository collegato. I segnaposto sono racchiusi tra virgolette e sostituiti prima dell\'esecuzione.';

  @override
  String nodeConfigRouteKeyFrom(String source) {
    return 'Chiave di route da $source';
  }

  @override
  String get conditionSectionTitle => 'Condizione';

  @override
  String get conditionMode => 'Modalità';

  @override
  String get conditionModeFilesAny => 'File presenti — almeno uno';

  @override
  String get conditionModeFilesAll => 'File presenti — tutti';

  @override
  String get conditionModeComparison => 'Confronto';

  @override
  String get conditionModeSwitch => 'Selettore';

  @override
  String get conditionFilePaths => 'Percorsi dei file';

  @override
  String get conditionFilePathsAnyHelp =>
      'Un percorso per riga, relativo alla directory di base. Restituisce true se ne esiste almeno uno.';

  @override
  String get conditionFilePathsAllHelp =>
      'Un percorso per riga, relativo alla directory di base. Restituisce true solo se esistono tutti.';

  @override
  String get conditionBaseKey => 'Chiave della directory di base';

  @override
  String get conditionBaseKeyHelp =>
      'Chiave di stato con la directory in cui risolvere i percorsi (predefinito repo_local_path).';

  @override
  String get conditionRecursive => 'Cerca nelle sottocartelle';

  @override
  String get conditionNegate => 'Inverti: restituisce true se manca';

  @override
  String get conditionLeft => 'Valore sinistro';

  @override
  String get conditionOperator => 'Operatore';

  @override
  String get conditionRight => 'Valore destro';

  @override
  String get conditionSwitchKey => 'Seleziona sulla chiave di stato';

  @override
  String get conditionCases => 'Casi (separati da virgole)';

  @override
  String get conditionCasesHelp =>
      'Chiavi di route da confrontare con il valore, in ordine.';

  @override
  String get conditionDefaultCase => 'Caso predefinito';

  @override
  String get triggerManualHelp =>
      'Mostra nella pagina di esecuzione e avvia manualmente.';

  @override
  String get triggerKindSchedule => 'Su pianificazione';

  @override
  String get triggerScheduleExprLabel =>
      'Pianificazione (cron o every:secondi)';

  @override
  String get triggerTimezoneLabel => 'Fuso orario (opzionale)';

  @override
  String get triggerCatchUpLabel => 'Esecuzioni mancate';

  @override
  String get triggerCatchUpRunOnce => 'Esegui una volta';

  @override
  String get triggerCatchUpSkip => 'Salta';

  @override
  String get syncHealthTitle => 'Stato sincronizzazione';

  @override
  String get syncHealthNeverSynced => 'Mai sincronizzato';

  @override
  String get syncOutcomeOk => 'Sincronizzato';

  @override
  String get syncOutcomeFailed => 'Non riuscito';

  @override
  String get syncOutcomeSkipped => 'Saltato';

  @override
  String syncHealthFailedStreak(int count) {
    return '$count errori consecutivi';
  }

  @override
  String get triggerWebhookHelp =>
      'Viene generato un URL webhook firmato. I sistemi esterni inviano una POST per avviare questa pipeline.';

  @override
  String get triggerWebhookPathLabel => 'Percorso webhook';

  @override
  String get triggerMatchStatusLabel => 'Solo quando lo stato è';

  @override
  String get triggerSummaryNone => 'Nessun trigger';

  @override
  String triggerEverySeconds(int seconds) {
    return 'Ogni ${seconds}s';
  }

  @override
  String get triggerEventManual => 'Esecuzione manuale';

  @override
  String get triggerEventSchedule => 'Pianificazione';

  @override
  String get triggerEventPrStatusChanged => 'Stato della PR cambiato';

  @override
  String get triggerEventExternalPr => 'PR esterna aperta';

  @override
  String get triggerEventPrPublished => 'PR pubblicata';

  @override
  String get triggerEventPrMerged => 'PR unita';

  @override
  String get triggerEventRepoAdded => 'Repository aggiunto';

  @override
  String get triggerEventCodeGraphWatch => 'Modifica di file';

  @override
  String pipelineRunCauseChangedFiles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count file modificati',
      one: '1 file modificato',
    );
    return '$_temp0';
  }

  @override
  String pipelineRunCauseMorePaths(int count) {
    return '+$count altri';
  }

  @override
  String get pipelineRunCauseRescan => 'Modificato sul disco';

  @override
  String get pipelineRunCauseInitial => 'Prima indicizzazione di questa copia';

  @override
  String get triggerEventMessageReceived => 'Messaggio ricevuto';

  @override
  String get triggerEventTicketCompleted => 'Attività completata';

  @override
  String get triggerEventTicketFailed => 'Attività non riuscita';

  @override
  String get triggerEventTicketCancelled => 'Attività annullata';

  @override
  String get triggerEventBudgetCrossed => 'Soglia di budget superata';

  @override
  String get nodeLibrarySearchHint => 'Cerca nodi';

  @override
  String get nodeLibraryNoMatches => 'Nessun nodo corrispondente';

  @override
  String get nodeCategoryFlow => 'Flusso e logica';

  @override
  String get nodeCategoryPr => 'Revisione PR';

  @override
  String get nodeCategoryAgents => 'Agenti';

  @override
  String get nodeCategoryMessaging => 'Messaggistica';

  @override
  String get nodeCategoryCode => 'Codice';

  @override
  String get triggerDisabledTag => 'disattivato';

  @override
  String get pipelineInputTypeRepo => 'Repository';

  @override
  String get pipelineRunNoRepos =>
      'Ancora nessun repository in questo workspace.';

  @override
  String get ticketingProvider => 'Provider di ticket';

  @override
  String get connectGitHubAndTicketing =>
      'Connetti un code host così Control Center può leggere le tue pull request, issue e revisioni. Le credenziali le tiene il tuo server, mai questa macchina.';

  @override
  String get triggerEventTicketAssigned => 'Ticket assegnato';

  @override
  String get triggerEventTicketCreated => 'Ticket creato';

  @override
  String get triggerEventTicketStatusChanged => 'Stato del ticket modificato';

  @override
  String get triggerEventMeetingRecordingStopped =>
      'Registrazione della riunione interrotta';

  @override
  String get triggerEventSkillUpdated => 'Competenza aggiornata';

  @override
  String get triggerEventSpaceDeleted => 'Spazio eliminato';

  @override
  String get triggerEventSpaceArchived => 'Spazio archiviato';

  @override
  String get triggerEventSpaceProvisioningChanged =>
      'Provisioning dello spazio modificato';

  @override
  String get triggerEventPrHeadChanged => 'Head della PR modificato';

  @override
  String get triggerEventEnvironmentStatusChanged =>
      'Stato dell\'ambiente modificato';

  @override
  String get triggerEventEnvironmentReady => 'Ambiente pronto';

  @override
  String get triggerEventEnvironmentDestroyed => 'Ambiente distrutto';

  @override
  String get triggerEventEnvironmentProcessExited =>
      'Processo dell\'ambiente terminato';

  @override
  String get triggerExternalPrHelp =>
      'Una pull request aperta sull\'host del codice, non da Control Center.';

  @override
  String get triggerPrPublishedHelp =>
      'Una pull request aperta da Control Center o da un agente.';

  @override
  String get triggerPrStatusChangedHelp =>
      'Unita, chiusa, aperta, riaperta o approvata. Filtra per stato nell\'ispettore.';

  @override
  String get triggerPrMergedHelp =>
      'Solo quando la pull request viene unita, non chiusa o riaperta.';

  @override
  String get triggerRepoAddedHelp =>
      'Un repository viene collegato a questo spazio di lavoro.';

  @override
  String get triggerCodeGraphWatchHelp =>
      'Un file in un repository collegato cambia su disco.';

  @override
  String get triggerMessageReceivedHelp =>
      'Un nuovo messaggio arriva in uno spazio.';

  @override
  String get triggerTicketCreatedHelp =>
      'Un ticket viene creato in questo spazio di lavoro.';

  @override
  String get triggerTicketStatusChangedHelp =>
      'Un ticket passa da uno stato all\'altro.';

  @override
  String get triggerTicketCompletedHelp => 'Un ticket termina correttamente.';

  @override
  String get triggerTicketFailedHelp =>
      'Un\'esecuzione dell\'agente non è riuscita e il ticket è contrassegnato come non riuscito.';

  @override
  String get triggerTicketCancelledHelp =>
      'Un ticket viene annullato e non continuerà.';

  @override
  String get triggerBudgetCrossedHelp =>
      'È superato un limite di spesa dello spazio di lavoro.';

  @override
  String get triggerTicketAssignedHelp =>
      'Un ticket viene assegnato a una persona, un agente o un team.';

  @override
  String get triggerMeetingRecordingStoppedHelp =>
      'La registrazione di una riunione termina.';

  @override
  String get triggerSkillUpdatedHelp =>
      'Una competenza viene installata o aggiornata.';

  @override
  String get triggerSpaceDeletedHelp =>
      'Uno spazio di conversazione viene eliminato.';

  @override
  String get triggerSpaceArchivedHelp =>
      'Uno spazio di conversazione viene archiviato.';

  @override
  String get triggerSpaceProvisioningChangedHelp =>
      'Il provisioning dei worktree di uno spazio inizia, termina o non riesce.';

  @override
  String get triggerPrHeadChangedHelp =>
      'Nuovi commit vengono inviati a una pull request aperta.';

  @override
  String get triggerEnvironmentStatusChangedHelp =>
      'Un ambiente di spazio passa a un nuovo stato.';

  @override
  String get triggerEnvironmentReadyHelp =>
      'Un ambiente di spazio è stato avviato e può essere usato.';

  @override
  String get triggerEnvironmentDestroyedHelp =>
      'Un ambiente di spazio viene smantellato.';

  @override
  String get triggerEnvironmentProcessExitedHelp =>
      'Un processo eseguito da un ambiente termina.';

  @override
  String get navTickets => 'Ticket';

  @override
  String get ticketsTitle => 'Ticket';

  @override
  String get newTicket => 'Nuovo ticket';

  @override
  String get noTicketsYet => 'Ancora nessun ticket';

  @override
  String get addCollaborator => 'Aggiungi collaboratore';

  @override
  String get noCollaborators => 'Nessun collaboratore per ora';

  @override
  String get linkedPullRequests => 'Pull request collegate';

  @override
  String get noLinkedPullRequests => 'Nessuna pull request collegata';

  @override
  String get stopAgent => 'Ferma agente';

  @override
  String get ticketProperties => 'Proprietà';

  @override
  String get ticketTabIssue => 'Ticket';

  @override
  String get ticketSelectPrompt =>
      'Seleziona un ticket per visualizzarne i dettagli';

  @override
  String get unassigned => 'Non assegnato';

  @override
  String get ticketStatusBacklog => 'Backlog';

  @override
  String get ticketStatusOpen => 'Da fare';

  @override
  String get ticketStatusInProgress => 'In corso';

  @override
  String get ticketStatusInReview => 'In revisione';

  @override
  String get ticketStatusDone => 'Fatto';

  @override
  String get ticketStatusBlocked => 'Bloccato';

  @override
  String get ticketStatusFailed => 'Fallito';

  @override
  String get ticketStatusCancelled => 'Annullato';

  @override
  String get notificationTicketAssigned => 'Ticket assegnato';

  @override
  String get notificationTicketStatusChanged => 'Stato del ticket cambiato';

  @override
  String get priority => 'Priorità';

  @override
  String get status => 'Stato';

  @override
  String get assignee => 'Assegnatario';

  @override
  String get labels => 'Etichette';

  @override
  String get noLabelsYet => 'Nessuna etichetta';

  @override
  String get clearLabels => 'Rimuovi etichette';

  @override
  String get pipelineStepAgentActivity => 'Attività dell\'agente';

  @override
  String get runStatusCompleted => 'Completato';

  @override
  String get runStatusQueued => 'In coda';

  @override
  String get ticketDescription => 'Descrizione';

  @override
  String get ticketPriorityNone => 'Nessuna';

  @override
  String get ticketPriorityUrgent => 'Urgente';

  @override
  String get ticketPriorityHigh => 'Alta';

  @override
  String get ticketPriorityMedium => 'Media';

  @override
  String get ticketPriorityLow => 'Bassa';

  @override
  String get ticketViewList => 'Elenco';

  @override
  String get ticketViewBoard => 'Bacheca';

  @override
  String get ticketTitlePlaceholder => 'Titolo del ticket';

  @override
  String get ticketDescriptionPlaceholder => 'Aggiungi una descrizione…';

  @override
  String get createMore => 'Crea altri';

  @override
  String selectedCount(int count) {
    return '$count selezionati';
  }

  @override
  String get clearSelection => 'Cancella selezione';

  @override
  String get bulkDeleteTitle => 'Elimina ticket';

  @override
  String bulkDeleteMessage(int count) {
    return 'Eliminare $count ticket selezionati? L\'azione è irreversibile.';
  }

  @override
  String get assignTo => 'Assegna a…';

  @override
  String get notificationsTitle => 'Notifiche';

  @override
  String get notificationsTooltip => 'Notifiche';

  @override
  String get notificationsEmpty => 'Sei al passo con tutto';

  @override
  String notificationsUnreadCount(int count) {
    return '$count non lette';
  }

  @override
  String get notificationsMarkRead => 'Segna come letta';

  @override
  String get notificationsMarkUnread => 'Segna come non letta';

  @override
  String get notificationsEntryActions => 'Azioni notifica';

  @override
  String get markAllRead => 'Segna tutte come lette';

  @override
  String get noWorkspace => 'Nessuno spazio di lavoro';

  @override
  String get selectWorkspace => 'Seleziona uno spazio di lavoro';

  @override
  String get navMemory => 'Memoria';

  @override
  String get memoryTabFacts => 'Fatti';

  @override
  String get memoryTabPolicies => 'Politiche';

  @override
  String get memoryGraphShowFacts => 'Mostra i fatti';

  @override
  String get memoryGraphHideFacts => 'Nascondi i fatti';

  @override
  String get memoryGraphExpandAll => 'Mostra tutti i fatti';

  @override
  String get memoryGraphCollapseAll => 'Nascondi tutti i fatti';

  @override
  String get memoryTabGraph => 'Grafo della conoscenza';

  @override
  String get memoryNoWorkspace =>
      'Seleziona uno spazio di lavoro per visualizzarne la memoria.';

  @override
  String get searchArticles => 'Cerca articoli';

  @override
  String get filterAll => 'Tutti';

  @override
  String get filterUnread => 'Non letti';

  @override
  String get filterSaved => 'Salvati';

  @override
  String get saveArticle => 'Salva articolo';

  @override
  String get removeFromSaved => 'Rimuovi dai salvati';

  @override
  String get filterBySource => 'Filtra per fonte';

  @override
  String get viewAsList => 'Vista elenco';

  @override
  String get viewAsGrid => 'Vista griglia';

  @override
  String get noMatchingArticles => 'Nessun articolo corrispondente';

  @override
  String get noMatchingArticlesBody =>
      'Prova una ricerca o un filtro per fonte diverso.';

  @override
  String get allCaughtUp => 'Tutto in pari';

  @override
  String get allCaughtUpBody => 'Nessun articolo da leggere — torna più tardi.';

  @override
  String get openArticlesInAppDescription =>
      'Apri i link nel lettore integrato invece che nel browser predefinito.';

  @override
  String get blockAdsTrackersDescription =>
      'Rimuovi pubblicità, tracker e banner dei cookie dagli articoli aperti nel lettore.';

  @override
  String get agentQuestionHeader => 'Domanda per te';

  @override
  String get agentQuestionAnsweredLabel => 'Risposto';

  @override
  String get agentQuestionFreeformHint => 'Scrivi la tua risposta…';

  @override
  String agentQuestionProgress(int index, int count) {
    return 'Domanda $index di $count';
  }

  @override
  String get agentQuestionSkip => 'Salta';

  @override
  String get agentQuestionSkippedLabel => 'Saltata';

  @override
  String get agentQuestionTimedOutLabel => 'Tempo scaduto';

  @override
  String get agentQuestionTimeLeft => 'Tempo rimanente per rispondere';

  @override
  String get agentQuestionFreeformOptionHint => 'Descrivi con parole tue…';

  @override
  String get reviewRequested => 'Revisione richiesta';

  @override
  String get noRepositoriesConfigured => 'Nessun repository configurato';

  @override
  String openedAgo(String age) {
    return 'Aperto $age';
  }

  @override
  String prTimelineOpened(String author) {
    return '$author ha aperto questa pull request';
  }

  @override
  String prTimelineOpenedWithCommits(String author, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count commit',
      one: '1 commit',
    );
    return '$author ha aperto questa pull request con $_temp0';
  }

  @override
  String prTimelineRequestedReview(String actor, String reviewers) {
    return '$actor ha richiesto una revisione a $reviewers';
  }

  @override
  String prTimelineRemovedReviewRequest(String actor, String reviewers) {
    return '$actor ha rimosso la richiesta di revisione per $reviewers';
  }

  @override
  String prTimelineRequestedAndRemovedReview(
    String actor,
    String requested,
    String removed,
  ) {
    return '$actor ha richiesto una revisione a $requested e ha rimosso la richiesta di revisione per $removed';
  }

  @override
  String prTimelineAddedLabels(String actor, String labels, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'le etichette',
      one: 'l\'etichetta',
    );
    return '$actor ha aggiunto $_temp0 $labels';
  }

  @override
  String prTimelineRemovedLabels(String actor, String labels, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'le etichette',
      one: 'l\'etichetta',
    );
    return '$actor ha rimosso $_temp0 $labels';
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
      other: 'le etichette',
      one: 'l\'etichetta',
    );
    String _temp1 = intl.Intl.pluralLogic(
      removedCount,
      locale: localeName,
      other: 'le etichette',
      one: 'l\'etichetta',
    );
    return '$actor ha aggiunto $_temp0 $added e rimosso $_temp1 $removed';
  }

  @override
  String prTimelineCommitted(String author) {
    return '$author ha fatto commit';
  }

  @override
  String prTimelinePushedCommits(String author, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count commit',
      one: '1 commit',
    );
    return '$author ha inviato $_temp0';
  }

  @override
  String prTimelineApproved(String author) {
    return '$author ha approvato queste modifiche';
  }

  @override
  String prTimelineChangesRequested(String author) {
    return '$author ha richiesto modifiche';
  }

  @override
  String prTimelineApprovedWithComments(String author, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count commenti',
      one: '1 commento',
    );
    return '$author ha approvato queste modifiche e ha lasciato $_temp0';
  }

  @override
  String prTimelineChangesRequestedWithComments(String author, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count commenti',
      one: '1 commento',
    );
    return '$author ha richiesto modifiche e ha lasciato $_temp0';
  }

  @override
  String prTimelineReviewedWithComments(String author, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count commenti',
      one: '1 commento',
    );
    return '$author ha lasciato una revisione con $_temp0';
  }

  @override
  String prTimelineReviewed(String author) {
    return '$author ha lasciato una revisione';
  }

  @override
  String get prTimelineSomeone => 'Qualcuno';

  @override
  String get prHiddenCommentAbuse =>
      'Questo commento è stato segnalato come abuso.';

  @override
  String get prHiddenCommentOffTopic =>
      'Questo commento è stato segnalato come fuori tema.';

  @override
  String get prHiddenCommentOutdated =>
      'Questo commento è stato segnalato come obsoleto.';

  @override
  String get prHiddenCommentResolved =>
      'Questo commento è stato segnalato come risolto.';

  @override
  String get prHiddenCommentDuplicate =>
      'Questo commento è stato segnalato come duplicato.';

  @override
  String get prHiddenCommentSpam =>
      'Questo commento è stato segnalato come spam.';

  @override
  String get prHiddenCommentLowQuality =>
      'Questo commento è stato segnalato come di bassa qualità.';

  @override
  String get prHiddenCommentOther =>
      'Questo commento è stato segnalato come nascosto.';

  @override
  String get prHiddenCommentShow => 'Mostra commento';

  @override
  String get prHiddenCommentHide => 'Nascondi commento';

  @override
  String updatedAgo(String age) {
    return 'Aggiornato $age';
  }

  @override
  String get checksPassing => 'Controlli superati';

  @override
  String get checksRunning => 'Controlli in corso';

  @override
  String get needsYourReview => 'Richiede la tua revisione';

  @override
  String get checks => 'Controlli';

  @override
  String get noReviewersAssigned => 'Nessun revisore assegnato';

  @override
  String get noAssignees => 'Nessun assegnatario';

  @override
  String get loadingEllipsis => 'Caricamento…';

  @override
  String get loadingChecks => 'Caricamento controlli…';

  @override
  String get noChecksYet => 'Nessun controllo ancora eseguito';

  @override
  String get noChangesToReview => 'Nessuna modifica da rivedere';

  @override
  String prChecksCountFailed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count non superati',
      one: '1 non superato',
    );
    return '$_temp0';
  }

  @override
  String prChecksCountRunning(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count in esecuzione',
      one: '1 in esecuzione',
    );
    return '$_temp0';
  }

  @override
  String prChecksCountSkipped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count saltati',
      one: '1 saltato',
    );
    return '$_temp0';
  }

  @override
  String prChecksCountCancelled(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count annullati',
      one: '1 annullato',
    );
    return '$_temp0';
  }

  @override
  String prChecksCountNeutral(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count neutri',
      one: '1 neutro',
    );
    return '$_temp0';
  }

  @override
  String prChecksCountPassed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count superati',
      one: '1 superato',
    );
    return '$_temp0';
  }

  @override
  String get prChecksOpenActions => 'Apri tutti i controlli';

  @override
  String get prChecksFixWithAgent => 'Correggi tutto con un agente';

  @override
  String prChecksMoreFailed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count altri controlli non superati',
      one: '1 altro controllo non superato',
    );
    return '$_temp0';
  }

  @override
  String get prCheckConclusionTimedOut => 'Tempo scaduto';

  @override
  String get prCheckConclusionActionRequired => 'Richiede un intervento';

  @override
  String get prCheckRerun => 'Riesegui';

  @override
  String prCheckRerunNamed(String name) {
    return 'Riesegui $name';
  }

  @override
  String prCheckRerunFailed(String name) {
    return 'Impossibile rieseguire $name';
  }

  @override
  String get prCheckRerunNotRerunnable =>
      'Questo controllo non può essere rieseguito da qui. È possibile rieseguire solo un job di GitHub Actions non riuscito o annullato dell\'ultimo commit.';

  @override
  String get prCheckRerunForbidden =>
      'GitHub non ha consentito la nuova esecuzione. Serve l\'accesso in scrittura al repository, e la GitHub App deve avere accesso in lettura e scrittura ad Actions.';

  @override
  String get showMore => 'Mostra di più';

  @override
  String get showLess => 'Mostra meno';

  @override
  String get backToPullRequests => 'Torna alle pull request';

  @override
  String get pullRequestNotFound => 'Pull request non trovata';

  @override
  String get pullRequestNotFoundBody =>
      'Potrebbe essere stata unita, chiusa o spostata.';

  @override
  String get couldntLoadPullRequest =>
      'Impossibile caricare questa pull request';

  @override
  String get showDetails => 'Mostra dettagli';

  @override
  String get noDescriptionProvided => 'Nessuna descrizione fornita.';

  @override
  String get factsHint =>
      'I fatti appariranno qui man mano che i tuoi agenti imparano.';

  @override
  String get noFactsMatch => 'Nessun fatto corrisponde alla tua ricerca';

  @override
  String get memoryLoadError => 'Impossibile caricare la memoria';

  @override
  String get sortRecent => 'Recenti';

  @override
  String get sortConfidence => 'Affidabilità';

  @override
  String get confidenceTooltip =>
      'Quanto gli agenti sono sicuri che questo fatto sia vero, da 0 a 100%.';

  @override
  String get supersededTooltip => 'Un fatto più recente ha sostituito questo.';

  @override
  String get domain => 'Dominio';

  @override
  String get fitToView => 'Adatta alla vista';

  @override
  String get project => 'Progetto';

  @override
  String get newProject => 'Nuovo progetto';

  @override
  String get editProject => 'Modifica progetto';

  @override
  String get deleteProject => 'Elimina progetto';

  @override
  String get noProject => 'Nessun progetto';

  @override
  String get allTickets => 'Tutti i ticket';

  @override
  String get projectNamePlaceholder => 'Nome del progetto';

  @override
  String get projectDescriptionPlaceholder => 'Descrizione (facoltativa)';

  @override
  String get projectColorLabel => 'Colore';

  @override
  String get noProjectsYet => 'Ancora nessun progetto';

  @override
  String get projectTicketsEmpty => 'Ancora nessun ticket in questo progetto';

  @override
  String get createProject => 'Crea progetto';

  @override
  String projectProgress(int done, int total) {
    return '$done di $total completati';
  }

  @override
  String deleteProjectConfirm(String name) {
    return 'Eliminare «$name»? I suoi ticket vengono mantenuti e rimossi dal progetto.';
  }

  @override
  String get projectStatusActive => 'Attivo';

  @override
  String get projectStatusCompleted => 'Completato';

  @override
  String get projectStatusArchived => 'Archiviato';

  @override
  String get markProjectCompleted => 'Segna come completato';

  @override
  String get markProjectActive => 'Segna come attivo';

  @override
  String get archiveProject => 'Archivia';

  @override
  String get restoreProject => 'Ripristina';

  @override
  String get relations => 'Relazioni';

  @override
  String get relateTo => 'Collega a';

  @override
  String get relationSubIssueOf => 'Sotto-attività di…';

  @override
  String get relationParentOf => 'Padre di…';

  @override
  String get relationBlockedBy => 'Bloccato da…';

  @override
  String get relationBlocking => 'Blocca…';

  @override
  String get relationRelatedTo => 'Correlato a…';

  @override
  String get relationDuplicateOf => 'Duplicato di…';

  @override
  String get relationGroupParent => 'Padre';

  @override
  String get relationGroupSubIssues => 'Sotto-attività';

  @override
  String get relationGroupBlockedBy => 'Bloccato da';

  @override
  String get relationGroupBlocking => 'Blocca';

  @override
  String get relationGroupRelated => 'Correlato';

  @override
  String get relationGroupDuplicateOf => 'Duplicato di';

  @override
  String get relationGroupDuplicatedBy => 'Duplicato da';

  @override
  String get copyId => 'Copia ID';

  @override
  String get ticketIdCopied => 'ID del ticket copiato';

  @override
  String get searchTicketsHint => 'Cerca ticket…';

  @override
  String get noMatchingTickets => 'Nessun ticket corrispondente';

  @override
  String get clearAll => 'Cancella tutto';

  @override
  String reviewSummary(int prs, int repos) {
    String _temp0 = intl.Intl.pluralLogic(
      prs,
      locale: localeName,
      other: '$prs PR in attesa',
      one: '1 PR in attesa',
    );
    String _temp1 = intl.Intl.pluralLogic(
      repos,
      locale: localeName,
      other: '$repos repository',
      one: '1 repository',
    );
    return '$_temp0 della tua revisione in $_temp1';
  }

  @override
  String get manageWorkspacesSubtitle =>
      'Rinomina uno spazio di lavoro e cambia il suo simbolo: selezionane uno a sinistra per modificarlo.';

  @override
  String workspaceReposMembers(int repos, int members) {
    String _temp0 = intl.Intl.pluralLogic(
      repos,
      locale: localeName,
      other: '$repos repository',
      one: '1 repository',
      zero: 'Nessun repository',
    );
    String _temp1 = intl.Intl.pluralLogic(
      members,
      locale: localeName,
      other: '$members membri',
      one: '1 membro',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String get workspaceFactMembers => 'Membri';

  @override
  String get identity => 'Identità';

  @override
  String get uploadImage => 'Carica immagine';

  @override
  String get failedToSaveLogo =>
      'Impossibile salvare il logo. Verifica che l\'app possa leggere il file selezionato.';

  @override
  String get workspaceLogoHint =>
      'PNG, JPG o GIF fino a 2 MB. Altrimenti useremo l\'iniziale dello spazio di lavoro.';

  @override
  String get workspaceNameFieldHelp =>
      'Mostrato nel selettore, nel percorso di navigazione e in ogni schermata.';

  @override
  String get dangerZone => 'Zona pericolosa';

  @override
  String get deleteThisWorkspace => 'Elimina questo spazio di lavoro';

  @override
  String deleteWorkspaceLongDescription(String name) {
    return 'Rimuove definitivamente $name, le sue connessioni ai repository, gli agenti e la memoria. L\'operazione non può essere annullata.';
  }

  @override
  String get discard => 'Annulla';

  @override
  String discardChangesQuestion(String name) {
    return 'Vuoi annullare le modifiche non salvate a $name?';
  }

  @override
  String get workspaceUpdated => 'Spazio di lavoro aggiornato';

  @override
  String get editTitle => 'Modifica titolo';

  @override
  String get editDescription => 'Modifica descrizione';

  @override
  String get addDescription => 'Aggiungi una descrizione';

  @override
  String get prTitlePlaceholder => 'Titolo';

  @override
  String get prBodyPlaceholder => 'Aggiungi una descrizione';

  @override
  String get write => 'Scrivi';

  @override
  String get overview => 'Panoramica';

  @override
  String get noFilesChanged => 'Nessun file modificato';

  @override
  String get diff => 'Diff';

  @override
  String get preview => 'Anteprima';

  @override
  String get imageDiffModeTwoUp => 'Affiancati';

  @override
  String get imageDiffModeSwipe => 'Scorri';

  @override
  String get imageDiffModeDifference => 'Differenza';

  @override
  String imageDiffChangedPercent(String percent) {
    return '$percent% modificato';
  }

  @override
  String get imageDiffPictures => 'Immagini';

  @override
  String get imageDiffSource => 'Sorgente';

  @override
  String get imageDiffDeleted => 'Eliminato';

  @override
  String get imageDiffAdded => 'Aggiunto';

  @override
  String imageDiffDimensions(int width, int height) {
    return 'L: ${width}px | A: ${height}px';
  }

  @override
  String get outdated => 'Obsoleto';

  @override
  String get outdatedComments => 'Commenti obsoleti';

  @override
  String outdatedCountLabel(int count) {
    return '$count obsoleti';
  }

  @override
  String get prTemplateLabel => 'Modello';

  @override
  String get prTemplateDefault => 'Predefinito';

  @override
  String get addReviewers => 'Aggiungi revisori';

  @override
  String get reRequestReview => 'Richiedi di nuovo la revisione';

  @override
  String reRequestReviewFor(String label) {
    return 'Richiedi di nuovo la revisione a $label';
  }

  @override
  String get addAssignees => 'Aggiungi assegnatari';

  @override
  String get addLabels => 'Aggiungi etichette';

  @override
  String get searchLabels => 'Cerca etichette…';

  @override
  String get noMatchingLabels => 'Nessuna etichetta corrispondente';

  @override
  String removeLabel(String label) {
    return 'Rimuovi $label';
  }

  @override
  String get searchUsers => 'Cerca persone…';

  @override
  String get searchReviewers => 'Cerca persone e team…';

  @override
  String get usersSectionLabel => 'Persone';

  @override
  String get userStatusBusy => 'Occupato';

  @override
  String get teamsSectionLabel => 'Team';

  @override
  String get suggestedReviewers => 'Revisori suggeriti';

  @override
  String get noMatchingUsers => 'Nessuna persona corrispondente';

  @override
  String get noMatchingReviewers => 'Nessun risultato';

  @override
  String get requiredByCodeOwners => 'Richiesto dai proprietari del codice';

  @override
  String get reviewRequestedWhenReady =>
      'Revisione richiesta quando contrassegnata come pronta';

  @override
  String get codeOwnerOfFile => 'Sei un proprietario del codice di questo file';

  @override
  String get prFilterOwnedFilesOnly =>
      'Solo i file di cui sono proprietario del codice';

  @override
  String reviewedOnBehalfOf(String login) {
    return 'tramite $login';
  }

  @override
  String get team => 'Team';

  @override
  String get markdownBold => 'Grassetto';

  @override
  String get markdownItalic => 'Corsivo';

  @override
  String get markdownHeading => 'Titolo';

  @override
  String get markdownBulletList => 'Elenco puntato';

  @override
  String get markdownChecklist => 'Lista di controllo';

  @override
  String get markdownCode => 'Codice';

  @override
  String get markdownLink => 'Collegamento';

  @override
  String get markdownQuote => 'Citazione';

  @override
  String get markdownTabIndentHint =>
      'Tab qui rientra il testo. Premi Esc, poi Tab per passare al controllo successivo.';

  @override
  String get messageAuthorYou => 'Tu';

  @override
  String systemMessageLabel(String content) {
    return 'Sistema: $content';
  }

  @override
  String retryUploadNamed(String name) {
    return 'Riprova caricamento di $name';
  }

  @override
  String selectItemNamed(String name) {
    return 'Seleziona $name';
  }

  @override
  String get linkPullRequest => 'Collega pull request';

  @override
  String get addRelation => 'Aggiungi relazione';

  @override
  String get playbackPosition => 'Posizione di riproduzione';

  @override
  String get prNewChangesRefreshDiff => 'Nuove modifiche — Aggiorna diff';

  @override
  String get notificationsDeliverySchedule => 'Pianificazione consegna';

  @override
  String get notificationsDeliveryScheduleSubtitle =>
      'Come vengono raggruppate e consegnate le notifiche non urgenti.';

  @override
  String get notificationsDeliveryRealtime => 'In tempo reale';

  @override
  String get notificationsDeliveryEvery2Hours => 'Ogni 2 ore';

  @override
  String get notificationsDeliveryDailyDigest => 'Riepilogo giornaliero';

  @override
  String get notificationsQuietHours => 'Ore di silenzio';

  @override
  String notificationsQuietHoursOn(String start, String end) {
    return 'Notifiche non urgenti sospese $start–$end.';
  }

  @override
  String get notificationsQuietHoursOff =>
      'Le notifiche non urgenti vengono consegnate in qualsiasi momento.';

  @override
  String get toolCalls => 'Chiamate agli strumenti';

  @override
  String get markdownSupported => 'Markdown è supportato';

  @override
  String get markdownAttachImages => 'Fai clic per aggiungere immagini';

  @override
  String failedToUpdateTitle(String error) {
    return 'Impossibile aggiornare il titolo: $error';
  }

  @override
  String failedToUpdateDescription(String error) {
    return 'Impossibile aggiornare la descrizione: $error';
  }

  @override
  String failedToUpdateReviewers(String error) {
    return 'Impossibile aggiornare i revisori: $error';
  }

  @override
  String failedToUpdateAssignees(String error) {
    return 'Impossibile aggiornare gli assegnatari: $error';
  }

  @override
  String failedToUpdateLabels(String error) {
    return 'Impossibile aggiornare le etichette: $error';
  }

  @override
  String get discardChangesConfirm => 'Vuoi annullare le modifiche?';

  @override
  String get newPr => 'Nuova PR';

  @override
  String get openPullRequest => 'Apri una pull request';

  @override
  String get composePrSubtitle =>
      'Da un branch che hai pushato — senza agenti né ticket';

  @override
  String get createAsDraft => 'Crea come bozza';

  @override
  String get composePrPickBranches =>
      'Scegli un branch di base e uno da confrontare per visualizzare l\'anteprima delle modifiche.';

  @override
  String get composePrNothingToCompare =>
      'Non ci sono modifiche tra questi branch.';

  @override
  String get repository => 'Repository';

  @override
  String get baseBranchLabel => 'Base';

  @override
  String get compareBranchLabel => 'Confronta';

  @override
  String get selectBranch => 'Seleziona un branch';

  @override
  String get navMeetings => 'Riunioni';

  @override
  String get meetingsNoWorkspace =>
      'Seleziona uno spazio di lavoro per vedere le riunioni.';

  @override
  String get meetingsEmpty => 'Ancora nessuna riunione';

  @override
  String get meetingsEmptyHint =>
      'Registra la tua prima riunione: l\'audio resta su questo dispositivo e l\'agente la trasforma in note, decisioni e attività.';

  @override
  String get meetingNotesHint =>
      'Prendi appunti veloci: l\'agente li amplierà dopo la riunione.';

  @override
  String get meetingSpeakerMe => 'Tu';

  @override
  String get meetingStatusRecording => 'Registrazione';

  @override
  String get meetingStatusPaused => 'In pausa';

  @override
  String get meetingStatusProcessing => 'Elaborazione';

  @override
  String get meetingStatusDone => 'Completato';

  @override
  String get meetingStatusFailed => 'Non riuscito';

  @override
  String get meetingsSubtitle =>
      'Catturata e trascritta su questo dispositivo, poi riassunta da un agente.';

  @override
  String get meetingsRecordMeeting => 'Registra riunione';

  @override
  String meetingsProcessingNow(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count in elaborazione ora',
      one: '1 in elaborazione ora',
    );
    return '$_temp0';
  }

  @override
  String get meetingsLiveOpen => 'Apri la registrazione';

  @override
  String get meetingTemplateShort => 'Modello';

  @override
  String get meetingsFilterAll => 'Tutte';

  @override
  String get meetingsFilterDone => 'Completate';

  @override
  String get meetingsFilterProcessing => 'In corso';

  @override
  String get meetingsSearchHint => 'Filtra per titolo, persona, app…';

  @override
  String get meetingsBucketToday => 'Oggi';

  @override
  String get meetingsBucketYesterday => 'Ieri';

  @override
  String get meetingsBucketEarlierThisWeek => 'Prima questa settimana';

  @override
  String get meetingsBucketLastWeek => 'La settimana scorsa';

  @override
  String get meetingsBucketOlder => 'Più vecchie';

  @override
  String meetingsDecisionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count decisioni',
      one: '1 decisione',
    );
    return '$_temp0';
  }

  @override
  String meetingsActionItemsProgress(int done, int total) {
    return '$done / $total attività';
  }

  @override
  String get meetingsTranscribing => 'trascrizione e sintesi…';

  @override
  String get meetingsOpenAction => 'Apri';

  @override
  String get meetingsStopProcessing => 'Interrompi';

  @override
  String get meetingsStillTranscribing =>
      'Trascrizione in corso — il riepilogo apparirà al termine.';

  @override
  String get meetingsNoMatch => 'Nessuna riunione corrisponde';

  @override
  String get meetingsNoMatchHint =>
      'Prova un altro filtro o termine di ricerca.';

  @override
  String get meetingBackAllMeetings => 'Tutte le riunioni';

  @override
  String get meetingReRunSummary => 'Rigenera riepilogo';

  @override
  String get meetingExport => 'Esporta';

  @override
  String get meetingAugmentingBanner =>
      'Arricchimento degli appunti dalla trascrizione — estrazione di decisioni e attività…';

  @override
  String get meetingTabNotes => 'Note';

  @override
  String get meetingTabTranscript => 'Trascrizione';

  @override
  String get meetingTabActionItems => 'Attività';

  @override
  String get meetingTabDecisions => 'Decisioni';

  @override
  String get meetingNotesEnhancedToggle => 'Arricchite';

  @override
  String get meetingNotesYoursToggle => 'Le tue note';

  @override
  String get meetingEnhancedByAgent =>
      'Arricchito dall\'agente · dalla trascrizione';

  @override
  String get meetingEnhancedPending =>
      'L\'agente sta ancora lavorando a questo riepilogo.';

  @override
  String get meetingNotesEmpty => 'Ancora nessuna nota arricchita.';

  @override
  String get meetingNotesSavedLocally => 'Salvato localmente';

  @override
  String get meetingNotesSaving => 'Salvataggio…';

  @override
  String get meetingViewFullTranscript => 'Vedi la trascrizione completa';

  @override
  String get meetingTranscriptSearchHint => 'Cerca nella trascrizione…';

  @override
  String get meetingSpeakerEveryone => 'Tutti';

  @override
  String get meetingSpeakerOthers => 'Altri';

  @override
  String get meetingTranscriptEmpty => 'Ancora nessuna trascrizione.';

  @override
  String get meetingActionItemsEmpty => 'Nessuna attività estratta.';

  @override
  String get meetingActionItemFrom => 'da questa riunione';

  @override
  String get meetingCreateTicket => 'Crea ticket';

  @override
  String meetingTicketCreated(String key) {
    return 'Ticket $key creato e inviato.';
  }

  @override
  String get meetingTicketFailed => 'Impossibile creare il ticket.';

  @override
  String get meetingDecisionsEmpty => 'Nessuna decisione registrata.';

  @override
  String get meetingEditTitle => 'Modifica titolo';

  @override
  String get meetingTitleLabel => 'Titolo';

  @override
  String get meetingAddActionItem => 'Aggiungi azione';

  @override
  String get meetingEditActionItem => 'Modifica azione';

  @override
  String get meetingDeleteActionItem => 'Elimina azione';

  @override
  String get meetingActionItemContentLabel => 'Azione';

  @override
  String get meetingActionItemContentHint => 'Cosa bisogna fare?';

  @override
  String get meetingActionItemOwnerLabel => 'Responsabile';

  @override
  String get meetingActionItemOwnerHint => 'Chi se ne occupa? (facoltativo)';

  @override
  String get meetingAddDecision => 'Aggiungi decisione';

  @override
  String get meetingEditDecision => 'Modifica decisione';

  @override
  String get meetingDeleteDecision => 'Elimina decisione';

  @override
  String get meetingDecisionContentLabel => 'Decisione';

  @override
  String get meetingDecisionContentHint => 'Cosa è stato deciso?';

  @override
  String get meetingReRunStarted =>
      'Rigenerazione della sintesi sulla trascrizione…';

  @override
  String get meetingReRunNoTranscript =>
      'Non c\'è ancora una trascrizione da riepilogare.';

  @override
  String get meetingNotesEmptyDescription =>
      'Generale dalla trascrizione o scrivi le tue.';

  @override
  String get meetingNotesGenerate => 'Genera note';

  @override
  String get meetingNotesWriteOwn => 'Scrivi le tue';

  @override
  String get meetingNothingTranscribed => 'Non è stato trascritto nulla.';

  @override
  String get meetingNothingTranscribedDescription =>
      'Non c\'è una trascrizione da riepilogare, ma puoi comunque tenere le tue note.';

  @override
  String get meetingOverviewSpeakers => 'Partecipanti';

  @override
  String get meetingOverviewSpeakersEmpty =>
      'Il tempo di parola di ogni partecipante compare quando c\'è una trascrizione.';

  @override
  String meetingOverviewMoreSpeakers(int count) {
    return '+$count altri';
  }

  @override
  String meetingOverviewSpeakerShare(
    String name,
    String share,
    String duration,
  ) {
    return '$name: $share del tempo di parola, $duration';
  }

  @override
  String get meetingOverviewActionItemsAllDone =>
      'Tutte le attività sono completate.';

  @override
  String meetingOverviewViewAll(int count) {
    return 'Mostra tutte ($count)';
  }

  @override
  String get meetingExportCopied =>
      'Note copiate negli appunti in formato Markdown.';

  @override
  String get meetingExportSaved => 'Riunione esportata.';

  @override
  String meetingExportFailed(String error) {
    return 'Esportazione non riuscita: $error';
  }

  @override
  String get meetingExportNothing => 'Non c\'è ancora nulla da esportare.';

  @override
  String get meetingPlaybackPlay => 'Riproduci';

  @override
  String get meetingPlaybackPause => 'Pausa';

  @override
  String get meetingPlaybackUnavailable =>
      'La riproduzione audio non è disponibile su questo dispositivo.';

  @override
  String get meetingDetectedTitle => 'Riunione rilevata';

  @override
  String meetingDetectedSubtitle(String label) {
    return 'Sembra che «$label» sia in corso. Registrarla?';
  }

  @override
  String get meetingDetectedSubtitleGeneric =>
      'Sembra che sia in corso una riunione. Registrarla?';

  @override
  String get meetingDetectedDismiss => 'Ignora';

  @override
  String get meetingAutoStopTitle =>
      'Questa riunione sembra finita. Interrompere la registrazione?';

  @override
  String get meetingAutoStopStop => 'Interrompi';

  @override
  String get meetingAutoStopKeep => 'Continua a registrare';

  @override
  String get meetingAutoDetect => 'Rilevamento automatico delle riunioni';

  @override
  String get meetingAutoDetectDescription =>
      'Controlla il calendario e le app di videoconferenza e propone di registrare all\'inizio di una riunione.';

  @override
  String get meetingsRecordingCrumb => 'Registrazione…';

  @override
  String get meetingRecordTitleHint => 'Titolo della riunione';

  @override
  String get meetingRecordTappingLabel => 'Captazione:';

  @override
  String get meetingRecordMic => 'Microfono';

  @override
  String get meetingRecordSystemAudio => 'Audio di sistema';

  @override
  String get meetingRecordPause => 'Pausa';

  @override
  String get meetingRecordResume => 'Riprendi';

  @override
  String get meetingRecordStop => 'Ferma e riepiloga';

  @override
  String get meetingRecordYourNotes => 'Le tue note';

  @override
  String get meetingRecordNotesPlaceholder =>
      'Scrivi mentre ascolti. Bastano pochi frammenti — dopo lo stop, l\'agente li espande usando la trascrizione.';

  @override
  String get meetingRecordLiveTranscript => 'Trascrizione in tempo reale';

  @override
  String get meetingRecordDecoding => 'decodifica sul dispositivo';

  @override
  String get meetingRecordListening =>
      'In ascolto… il parlato apparirà qui entro un secondo o due, etichettato Tu / Altri.';

  @override
  String get meetingRecordPausedHint =>
      'In pausa — l\'audio viene ignorato finché non riprendi.';

  @override
  String get meetingRecordNotActive => 'Nessuna registrazione attiva.';

  @override
  String get meetingHudRecording => 'registrazione';

  @override
  String get meetingHudPaused => 'in pausa';

  @override
  String get meetingHudOpen => 'Apri';

  @override
  String get meetingHudStop => 'Ferma';

  @override
  String get meetingToolbarPopOut => 'Stacca';

  @override
  String get meetingToolbarHoldToStop =>
      'Tieni premuto per fermare la registrazione';

  @override
  String get meetingToolbarSemanticLabel => 'Barra di registrazione riunione';

  @override
  String get orchestrate => 'Orchestra';

  @override
  String get messageFailed => 'Esecuzione fallita';

  @override
  String get turnLimitReached =>
      'Limite di turni raggiunto — rispondi per continuare';

  @override
  String get retried => 'Riprovato';

  @override
  String replyingTo(String name) {
    return 'in risposta a $name';
  }

  @override
  String get transcriptThinking => 'Sto pensando…';

  @override
  String transcriptThoughtFor(String duration) {
    return 'Ha pensato per $duration';
  }

  @override
  String get transcriptStatusMakingEdits => 'Modifiche in corso…';

  @override
  String get transcriptStatusReadingFiles => 'Lettura dei file…';

  @override
  String get transcriptStatusSearching => 'Ricerca nel codice…';

  @override
  String get transcriptStatusRunningCommands => 'Esecuzione comandi…';

  @override
  String get transcriptStatusResponding => 'Risposta…';

  @override
  String transcriptStatusRunningTool(String tool) {
    return 'Esecuzione di $tool…';
  }

  @override
  String get transcriptInput => 'Input';

  @override
  String get transcriptOutput => 'Output';

  @override
  String get transcriptErrorLabel => 'Errore';

  @override
  String get transcriptSandboxBlocked => 'La sandbox ha bloccato un\'\'azione';

  @override
  String transcriptShowFullOutput(int kb) {
    return 'Mostra tutto l\'\'output (+$kb KB)';
  }

  @override
  String transcriptShowAllLines(int count) {
    return 'Mostra tutte le $count righe';
  }

  @override
  String transcriptShowingFirstLines(int count) {
    return 'Mostrate le prime $count righe';
  }

  @override
  String get transcriptGrepNoMatches => 'Nessuna corrispondenza';

  @override
  String transcriptGrepStats(int matches, int files) {
    String _temp0 = intl.Intl.pluralLogic(
      matches,
      locale: localeName,
      other: '$matches corrispondenze',
      one: '1 corrispondenza',
    );
    String _temp1 = intl.Intl.pluralLogic(
      files,
      locale: localeName,
      other: '$files file',
      one: '1 file',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String meetingSpeakerPerson(int number) {
    return 'Persona $number';
  }

  @override
  String get meetingRenameSpeakerTooltip => 'Rinomina interlocutore';

  @override
  String get meetingRenameSpeakerTitle => 'Rinomina interlocutore';

  @override
  String get meetingSpeakerNameLabel => 'Nome';

  @override
  String get meetingSpeakerSuggestFromCalendar =>
      'Tra gli invitati di questa riunione';

  @override
  String get meetingRenameSpeakerApplyAll =>
      'Applica a tutti i blocchi di questo interlocutore';

  @override
  String get meetingRenameSpeakerScopeHint =>
      'Se disattivato, viene rinominata solo la riga selezionata.';

  @override
  String get meetingLinkEvent => 'Collega a un evento';

  @override
  String get meetingChangeEvent => 'Cambia evento';

  @override
  String get meetingLinkEventTitle => 'Collega a un evento del calendario';

  @override
  String get meetingLinkEventSearchHint => 'Cerca eventi';

  @override
  String get meetingLinkEventEmpty =>
      'Nessun evento del calendario nelle vicinanze';

  @override
  String get meetingUnlinkEvent => 'Rimuovi collegamento';

  @override
  String get calendarLinkExistingMeeting => 'Collega a una riunione esistente';

  @override
  String get calendarLinkMeetingTitle => 'Collega una riunione';

  @override
  String get calendarLinkMeetingSearchHint => 'Cerca riunioni';

  @override
  String get calendarLinkMeetingEmpty => 'Nessuna riunione da collegare';

  @override
  String get meetingRenameSpeakerFailed =>
      'Impossibile rinominare l\'interlocutore';

  @override
  String get calendarLinkUpdateFailed =>
      'Impossibile aggiornare il collegamento con il calendario';

  @override
  String get rename => 'Rinomina';

  @override
  String get notNow => 'Non ora';

  @override
  String get meetingSaveVoiceProfileTitle => 'Salvare il profilo vocale?';

  @override
  String meetingSaveVoiceProfileBody(String name) {
    return 'Riconosci $name automaticamente nelle prossime riunioni salvando la sua impronta vocale.';
  }

  @override
  String meetingVoiceProfileSaved(String name) {
    return 'Profilo vocale salvato per $name';
  }

  @override
  String get meetingVoiceProfileSaveFailed =>
      'Impossibile salvare il profilo vocale';

  @override
  String get voiceProfilesSection => 'Profili vocali';

  @override
  String get voiceProfilesDescription =>
      'Le voci salvate vengono riconosciute automaticamente nelle prossime riunioni.';

  @override
  String get voiceProfilesEmpty =>
      'Nessuna voce salvata. Assegna un nome a un partecipante nella trascrizione di una riunione, poi scegli «Salva profilo vocale».';

  @override
  String voiceProfileSamples(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count campioni',
      one: '1 campione',
    );
    return '$_temp0';
  }

  @override
  String get renameVoiceProfileTitle => 'Rinomina profilo vocale';

  @override
  String get deleteVoiceProfileTitle => 'Eliminare il profilo vocale?';

  @override
  String deleteVoiceProfileBody(String name) {
    return 'Smettere di riconoscere $name? La sua impronta vocale salvata verrà rimossa. I nomi già applicati nelle riunioni passate vengono mantenuti.';
  }

  @override
  String get connectedLabel => 'Connesso';

  @override
  String get ideTabGeneral => 'Generale';

  @override
  String get ideTabExplorer => 'Esplora';

  @override
  String get ideTabSourceControl => 'Controllo sorgente';

  @override
  String get generalSectionTodos => 'Attività';

  @override
  String get generalSectionGoals => 'Obiettivi';

  @override
  String get goalRunStatusActive => 'Attivo';

  @override
  String get goalRunStatusPaused => 'In pausa';

  @override
  String get goalRunStatusCompleted => 'Completato';

  @override
  String get goalRunStatusFailed => 'Non riuscito';

  @override
  String get goalRunStatusCancelled => 'Annullato';

  @override
  String get goalRunStatusBudgetExhausted => 'Budget esaurito';

  @override
  String get goalRunPause => 'Metti in pausa l\'obiettivo';

  @override
  String get goalRunResume => 'Riprendi l\'obiettivo';

  @override
  String goalRunResumeRaise(String cap) {
    return 'Riprendi · aumenta limite a $cap';
  }

  @override
  String get goalRunStop => 'Ferma l\'obiettivo';

  @override
  String get generalSectionAgents => 'Agenti';

  @override
  String get generalSectionTerminals => 'Terminali';

  @override
  String get generalTodosEmpty => 'Nessuna attività';

  @override
  String agentsPanelStopChild(String title) {
    return 'Ferma $title';
  }

  @override
  String get agentMessageKindQuestion => 'Domanda';

  @override
  String get agentMessageKindAnswer => 'Risposta';

  @override
  String get agentMessageKindProgress => 'Avanzamento';

  @override
  String get agentMessageKindReport => 'Report';

  @override
  String agentMessageRowSemantics(String from, String to) {
    return 'Messaggio da $from a $to';
  }

  @override
  String agentMessageOpenConversation(String title) {
    return 'Apri $title';
  }

  @override
  String get generalTerminalsEmpty => 'Nessun terminale aperto';

  @override
  String get generalSectionBrowsers => 'Browser';

  @override
  String get generalSectionComputers => 'Computer';

  @override
  String get generalBrowsersEmpty => 'Nessun browser aperto';

  @override
  String get generalComputersEmpty => 'Nessun computer aperto';

  @override
  String get generalSectionPhones => 'Telefoni';

  @override
  String get generalPhonesEmpty => 'Nessun telefono aperto';

  @override
  String get pauseAgent => 'Metti in pausa l\'agente';

  @override
  String get resumeAgent => 'Riprendi l\'agente';

  @override
  String get agentCannotPause =>
      'Questo agente non può essere messo in pausa: fermalo invece.';

  @override
  String get goalClear => 'Cancella obiettivo';

  @override
  String get undoLabelGoalClear => 'cancella obiettivo';

  @override
  String get todoStatusPending => 'Non iniziato';

  @override
  String get todoStatusInProgress => 'In corso';

  @override
  String get todoStatusCompleted => 'Fatto';

  @override
  String get reorderTodo => 'Riordina attività';

  @override
  String get focusTerminal => 'Metti a fuoco il terminale';

  @override
  String get focusMachine => 'Metti a fuoco la macchina';

  @override
  String get focusBrowser => 'Metti a fuoco il browser';

  @override
  String get todoEditorTitle => 'Modifica attività';

  @override
  String get todoEditorHint =>
      'Un elemento per riga. Usa - [ ] per da fare, - [~] per in corso, - [x] per fatto.';

  @override
  String get todoNeedsText => 'Aggiungi del testo dopo il comando';

  @override
  String get todoNotFound => 'Nessuna attività corrispondente';

  @override
  String get todoCleared => 'Elenco attività svuotato';

  @override
  String get todoNothingToCopy => 'Niente da copiare';

  @override
  String todoAdded(String content) {
    return 'Aggiunto \"$content\"';
  }

  @override
  String todoStarted(String content) {
    return 'Avviato \"$content\"';
  }

  @override
  String todoCompleted(String content) {
    return 'Completato \"$content\"';
  }

  @override
  String todoRemoved(String content) {
    return 'Rimosso \"$content\"';
  }

  @override
  String todoCopied(int count) {
    return '$count elementi copiati';
  }

  @override
  String todoImported(int count) {
    return '$count elementi importati';
  }

  @override
  String todoUnknownSubcommand(String name) {
    return 'Comando attività sconosciuto \"$name\"';
  }

  @override
  String get terminal => 'Terminale';

  @override
  String get ideCloseTab => 'Chiudi scheda';

  @override
  String get ideReopenClosedTab => 'Riapri scheda chiusa';

  @override
  String get ideSplitEditor => 'Dividi editor';

  @override
  String get ideSplitRight => 'Dividi a destra';

  @override
  String get ideSplitDown => 'Dividi in basso';

  @override
  String get ideSplitLeft => 'Dividi a sinistra';

  @override
  String get ideSplitUp => 'Dividi in alto';

  @override
  String get ideCloseGroup => 'Chiudi gruppo';

  @override
  String get ideCloseOthers => 'Chiudi le altre';

  @override
  String get ideCloseToRight => 'Chiudi a destra';

  @override
  String get ideCloseSaved => 'Chiudi salvate';

  @override
  String get ideCloseAll => 'Chiudi tutto';

  @override
  String get ideSplit => 'Dividi';

  @override
  String get ideToggleSidebar => 'Mostra/nascondi barra laterale';

  @override
  String get ideNewTab => 'Apri editor';

  @override
  String get ideNewTabMenu => 'Nuova scheda';

  @override
  String ideReviewCodeInRepo(String repo) {
    return 'Rivedi codice ($repo)';
  }

  @override
  String get ideRevertConfirmTitle => 'Ripristina modifiche';

  @override
  String get ideRevertUntracked =>
      'I file non tracciati non possono essere ripristinati';

  @override
  String get ideRevertFailed =>
      'Impossibile ripristinare i file. Il worktree della conversazione potrebbe non essere disponibile.';

  @override
  String ideRevertSomeSkipped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count file',
      one: '1 file',
    );
    return '$_temp0 non sono stati ripristinati (non tracciati).';
  }

  @override
  String get ideSearchMatchCase => 'Maiuscole/minuscole';

  @override
  String get ideSearchWholeWord => 'Parola intera';

  @override
  String get ideSearchRegex => 'Regex';

  @override
  String get ideSearchFilters => 'Filtri di ricerca';

  @override
  String get ideSearchFilesToInclude => 'File da includere';

  @override
  String get ideSearchFilesToExclude => 'File da escludere';

  @override
  String get ideNoOpenTabs => 'Nessuna scheda aperta — usa + per aprire';

  @override
  String get ideBrowserAddressHint => 'Inserisci un indirizzo o cerca';

  @override
  String get ideSimpleWebBrowser => 'Browser web semplice';

  @override
  String get ideWebBrowser => 'Browser web';

  @override
  String get ideBrowserEnterUrl =>
      'Inserisci un URL nella barra degli indirizzi per iniziare a navigare';

  @override
  String get ideCodeServer => 'Editor';

  @override
  String ideUnsavedChangesTitle(String fileName) {
    return 'Salvare le modifiche a $fileName?';
  }

  @override
  String get ideUnsavedChangesBody =>
      'Le modifiche andranno perse se non le salvi.';

  @override
  String get ideDontSave => 'Non salvare';

  @override
  String get editorAutoSave => 'Salvataggio automatico';

  @override
  String get editorAutoSaveDescription =>
      'Salva automaticamente le modifiche nell\'editor integrato.';

  @override
  String get editorAutoSaveOff => 'Disattivato';

  @override
  String get editorAutoSaveAfterDelay => 'Dopo un ritardo';

  @override
  String get editorAutoSaveOnFocusChange => 'Al cambio di focus';

  @override
  String get ideCodeServerUnavailable =>
      'Code-server non è disponibile su questo server';

  @override
  String get ideCodeServerUnavailableHint =>
      'Installa code-server (coder/code-server) sull\'host del server, quindi riapri l\'editor.';

  @override
  String get ideCodeServerInstalling => 'Preparazione dell\'editor…';

  @override
  String get ideCodeServerOpenInBrowser => 'Apri editor nel browser';

  @override
  String get ideCodeServerError => 'Impossibile aprire l\'editor';

  @override
  String get paneSuspendedCaption =>
      'Sospeso per risparmiare risorse — si ricarica quando torna in primo piano';

  @override
  String get ideFolderLoadFailed => 'Impossibile caricare questa cartella';

  @override
  String get ideFileSearchFailed => 'Impossibile cercare file';

  @override
  String get ideSearchInFiles => 'Cerca nei file';

  @override
  String get ideNoContentMatches => 'Nessuna corrispondenza';

  @override
  String get ideSourceControlCreatePr => 'Crea pull request';

  @override
  String get ideSourceControlNoChanges => 'Nessuna modifica';

  @override
  String get noReposInConversation =>
      'Nessun repository in questa conversazione';

  @override
  String get ideSourceControlNoSpace =>
      'Apri una conversazione per vederne le modifiche';

  @override
  String get ideFileLoading => 'Caricamento…';

  @override
  String get ideFileBinary => 'File binario';

  @override
  String get mcpApprovalMode => 'Approvazione strumenti';

  @override
  String get mcpApprovalModeDescription =>
      'Quali azioni degli strumenti di Control Center, chiamati tramite il suo endpoint MCP o dai suoi agenti, vengono eseguite senza chiedere. Le letture sono sempre consentite; i livelli superiori chiedono conferma. I server usati in un’esecuzione seguono la policy di azione di quella esecuzione.';

  @override
  String get mcpApprovalAlwaysAsk => 'Chiedi sempre';

  @override
  String get mcpApprovalWrite => 'Approva le scritture';

  @override
  String get mcpApprovalYolo => 'Approva tutto';

  @override
  String get mcpReconnect => 'Riconnetti';

  @override
  String get mcpStatusConnected => 'Connesso';

  @override
  String get mcpStatusConnecting => 'Connessione…';

  @override
  String get mcpStatusNeedsAuth => 'Autorizzazione necessaria';

  @override
  String get mcpStatusFailed => 'Non riuscito';

  @override
  String get mcpStatusCircuitOpen => 'In pausa';

  @override
  String get mcpStatusDisabled => 'Disattivato';

  @override
  String get providersAndModels => 'Provider e modelli';

  @override
  String get providersAndModelsDescription =>
      'Elenca ogni provider che l\'agente integrato può usare: imposta una chiave API o accedi con il browser, consulta i modelli e i prezzi di ogni provider connesso e controlla quali provider può usare questo workspace.';

  @override
  String get syncNow => 'Sincronizza';

  @override
  String syncNowResult(int applied, int failed) {
    return 'Sincronizzazione completata: $applied applicati, $failed non riusciti';
  }

  @override
  String syncNowFailed(String error) {
    return 'Sincronizzazione non riuscita: $error';
  }

  @override
  String get denied => 'Negato';

  @override
  String get allowed => 'Consentito';

  @override
  String allowProviderSemantic(String provider) {
    return 'Consenti $provider';
  }

  @override
  String enabledViaEnv(String key) {
    return 'Attivo tramite $key';
  }

  @override
  String costPerMillion(String input, String output) {
    return '$input / $output per 1M';
  }

  @override
  String contextTokens(String tokens) {
    return 'contesto $tokens';
  }

  @override
  String get subscriptionUsage => 'Utilizzo dell\'abbonamento';

  @override
  String get subscriptionUsageUnavailable => 'Non disponibile';

  @override
  String get subscriptionUsageExhausted => 'Quota esaurita';

  @override
  String get subscriptionUsageSignInRequired => 'Accedi di nuovo';

  @override
  String get subscriptionUsageSignInExpired =>
      'Accesso scaduto, si rinnova alla prossima esecuzione';

  @override
  String subscriptionUsagePercentUsed(int percent) {
    return '$percent% usato';
  }

  @override
  String resetsIn(String duration) {
    return 'Si azzera tra $duration';
  }

  @override
  String get feedbackHelpful => 'È stato utile';

  @override
  String get feedbackNotHelpful => 'Non è stato utile';

  @override
  String get modeAgent => 'Agente';

  @override
  String get modePlan => 'Piano';

  @override
  String get modeReview => 'Revisione';

  @override
  String get modeOrchestrate => 'Orchestrazione';

  @override
  String get modeAgentDescription =>
      'Lavora sul compito stesso: legge, modifica file ed esegue comandi.';

  @override
  String get modePlanDescription =>
      'Legge e propone un piano da approvare. Non cambia nulla finché non lo approvi.';

  @override
  String get modeReviewDescription =>
      'Esamina il lavoro e segnala i problemi trovati. Non cambia nulla.';

  @override
  String get modeOrchestrateDescription =>
      'Delega il lavoro alle conversazioni figlie e le supervisiona. Non può modificare file né eseguire comandi.';

  @override
  String get editorTheme => 'Tema dell\'editor';

  @override
  String get editorThemeDescription =>
      'Importa un tema di colori di VS Code in modo che il diff e l\'editor integrati corrispondano al tuo IDE.';

  @override
  String get editorThemePasteHint =>
      'Incolla il contenuto di un file di tema di colori di VS Code';

  @override
  String get editorThemeImported => 'Tema importato';

  @override
  String get editorThemeInvalid => 'Non sembra un tema VS Code valido';

  @override
  String get importTheme => 'Importa tema';

  @override
  String get clearTheme => 'Cancella tema';

  @override
  String get openInDiffViewer => 'Apri nel visualizzatore diff';

  @override
  String get shellCommand => 'Comando';

  @override
  String get shellOutput => 'Output';

  @override
  String get revertToHere => 'Torna qui';

  @override
  String get revertConfirmBody =>
      'Nascondere i messaggi dopo questo punto e annullare le modifiche ai file dell\'agente fino a questo turno? Puoi annullare l\'operazione.';

  @override
  String get revert => 'Ripristina';

  @override
  String get revertedToHere => 'Ripristinato a questo punto';

  @override
  String get nothingToRevert => 'Niente da ripristinare';

  @override
  String get undoRevert => 'Annulla ripristino';

  @override
  String get revertUndone => 'Ripristino annullato';

  @override
  String get systemBehavior => 'Comportamento del sistema';

  @override
  String get keepAwakeTitle =>
      'Mantieni il computer attivo mentre gli agenti lavorano';

  @override
  String get keepAwakeOnSubtitle =>
      'Il computer non andrà in sospensione mentre un agente sta lavorando';

  @override
  String get keepAwakeOffSubtitle =>
      'Il computer può andare in sospensione anche mentre un agente sta lavorando';

  @override
  String get spaces => 'Spazi';

  @override
  String get spacesHomeDescription =>
      'Scegli un spazio dall\'elenco o avviane uno nuovo.';

  @override
  String get noSpacesYet => 'Ancora nessun spazio';

  @override
  String get newSpace => 'Nuovo spazio';

  @override
  String get spaceName => 'Nome del spazio';

  @override
  String get spaceReposHint => 'Repository da includere';

  @override
  String get newSpaceFolder => 'Nuova cartella';

  @override
  String get folderName => 'Nome della cartella';

  @override
  String get spaceFolderNone => 'Nessuna cartella';

  @override
  String get spaceFolderField => 'Cartella';

  @override
  String get renameSpaceFolder => 'Rinomina cartella';

  @override
  String get deleteSpaceFolder => 'Elimina cartella';

  @override
  String get moveSpaceToFolder => 'Sposta in una cartella';

  @override
  String get removeSpaceFromFolder => 'Rimuovi dalla cartella';

  @override
  String get spaceFolderActions => 'Azioni della cartella';

  @override
  String get deleteFolderWithSpacesWarning =>
      'Eliminare definitivamente gli spazi rimuove i loro messaggi e le directory di lavoro per tutti. Questa operazione non può essere annullata.';

  @override
  String get deleteSpacesInFolder =>
      'Elimina definitivamente gli spazi in questa cartella';

  @override
  String get deleteFolderAndSpaces => 'Elimina cartella e spazi';

  @override
  String get keepSpacesInFolder =>
      'Altrimenti gli spazi rimarranno fuori dalle cartelle.';

  @override
  String get noSpaceFoldersYet => 'Nessuna cartella per ora';

  @override
  String get spaceFolderPin => 'Fissa cartella';

  @override
  String get spaceFolderUnpin => 'Annulla fissaggio cartella';

  @override
  String get spaceFolderCustomize => 'Personalizza…';

  @override
  String get spaceFolderCustomizeTitle => 'Personalizza cartella';

  @override
  String get spaceFolderIconKindIcon => 'Icona';

  @override
  String get spaceFolderIconKindEmoji => 'Emoji';

  @override
  String get spaceFolderIconKindMonogram => 'Monogramma';

  @override
  String get spaceFolderEmojiHint => 'Digita o incolla un\'emoji';

  @override
  String get spaceFolderMonogramHint => 'Da una a tre lettere';

  @override
  String get spaceFolderRemoveIcon => 'Rimuovi icona';

  @override
  String get spaceFolderNoIconsMatch => 'Nessuna icona corrisponde';

  @override
  String get spaceFolderColor => 'Colore';

  @override
  String get spaceFolderColorNeutral => 'Predefinito';

  @override
  String get spaceFolderColorRed => 'Rosso';

  @override
  String get spaceFolderColorOrange => 'Arancione';

  @override
  String get spaceFolderColorAmber => 'Ambra';

  @override
  String get spaceFolderColorGreen => 'Verde';

  @override
  String get spaceFolderColorTeal => 'Verde acqua';

  @override
  String get spaceFolderColorBlue => 'Blu';

  @override
  String get spaceFolderColorPurple => 'Viola';

  @override
  String get spaceFolderColorPink => 'Rosa';

  @override
  String get spaceFolderPinnedTooltip => 'Fissata';

  @override
  String get spaceFolderSharedTooltip => 'Condivisa';

  @override
  String spaceFolderShareTitle(String name) {
    return 'Condividi \"$name\"';
  }

  @override
  String get spaceFolderShareSubtitle =>
      'Privata finché non la condividi. Le persone con cui la condividi possono aprire gli spazi al suo interno, nei limiti del loro accesso ai repository.';

  @override
  String get spaceFolderShareWorkspaceDesc =>
      'Tutti in questo spazio di lavoro vedono questa cartella';

  @override
  String get spaceFolderShareAddPerson => 'Aggiungi persona';

  @override
  String get spaceFolderShareRole => 'Ruolo';

  @override
  String get sidebarMoveUp => 'Sposta su';

  @override
  String get sidebarMoveDown => 'Sposta giù';

  @override
  String get spaceSortTooltip => 'Ordina spazi';

  @override
  String get spaceSortSection => 'Ordina per';

  @override
  String get spaceSortLastUserMessage => 'Ultimo messaggio utente';

  @override
  String get spaceSortCreatedAt => 'Data di creazione';

  @override
  String get spaceSortManual => 'Manuale';

  @override
  String get spaceFolderDenied => 'Non puoi modificare questa cartella.';

  @override
  String get spaceFolderLocked =>
      'Solo chi può modificare questa cartella o condividere lo spazio può spostarlo fuori.';

  @override
  String get spaceFolderNeedsShare =>
      'Spostare questo spazio cambierebbe chi può leggerlo. Può farlo solo chi può condividere lo spazio.';

  @override
  String get spaceFolderActionFailed => 'Impossibile aggiornare la cartella.';

  @override
  String get ideSourceControl => 'Controllo del codice sorgente';

  @override
  String get stagedChanges => 'Modifiche in staging';

  @override
  String get changes => 'Modifiche';

  @override
  String get stageFile => 'Aggiungi in staging';

  @override
  String get unstageFile => 'Rimuovi dallo staging';

  @override
  String get stageAll => 'Aggiungi tutte le modifiche';

  @override
  String get unstageAll => 'Rimuovi tutto dallo staging';

  @override
  String get stageChangesToCommit => 'Aggiungi modifiche da confermare';

  @override
  String get syncToPrHead => 'Recupera gli ultimi commit della PR';

  @override
  String get syncedToPrHead => 'Sincronizzato con gli ultimi commit della PR';

  @override
  String get syncPrHeadDirty =>
      'Conferma o annulla le modifiche prima di sincronizzare';

  @override
  String get syncPrHeadFailed => 'Impossibile sincronizzare con la PR';

  @override
  String get spaceLabel => 'Spazio';

  @override
  String get keybindingNewSpace => 'Nuovo spazio';

  @override
  String get jumpToLatest => 'Vai al più recente';

  @override
  String get streaming => 'In corso';

  @override
  String get newMessages => 'Nuovo';

  @override
  String get copyLink => 'Copia link';

  @override
  String get linkCopied => 'Link copiato';

  @override
  String get agentResponding => 'Agente in risposta';

  @override
  String get agentFinished => 'Agente terminato';

  @override
  String get providerSignOut => 'Esci';

  @override
  String get providerWaitingForDeviceCode =>
      'In attesa che tu confermi il codice nel browser…';

  @override
  String get providerDeviceCodeHint =>
      'Verifica che questo codice corrisponda a quello mostrato nel browser, poi approva.';

  @override
  String get providerPlanUsageLoading => 'Verifica dell’utilizzo del piano…';

  @override
  String get providerPlanUsageUnavailable =>
      'Questo piano non ha comunicato l’utilizzo.';

  @override
  String providerRemoveKeyConfirmTitle(String provider) {
    return 'Rimuovere la chiave API di $provider?';
  }

  @override
  String providerRemoveKeyConfirmBody(String provider) {
    return 'La chiave salvata viene eliminata e non potrà più essere mostrata. Gli agenti che usano i modelli $provider smetteranno di funzionare finché non ne incolli una nuova.';
  }

  @override
  String providerRemoveConfirmTitle(String provider) {
    return 'Rimuovere $provider?';
  }

  @override
  String providerRemoveConfirmBody(String provider) {
    return 'Il provider e la sua chiave salvata vengono eliminati. Gli agenti agganciati ai suoi modelli smetteranno di funzionare.';
  }

  @override
  String get providerApiKeyHint => 'Incolla una chiave API';

  @override
  String get providerApiKeyStoredHint =>
      'Incolla un\'altra chiave API per aggiungerla';

  @override
  String get providerAddAnotherAccount => 'Aggiungi un altro account';

  @override
  String get providerActiveBadge => 'Attiva';

  @override
  String get providerSignInExpired => 'Accesso scaduto';

  @override
  String get providerOauthAccountFallback => 'Account OAuth';

  @override
  String get providerApiKeyFallback => 'Chiave API';

  @override
  String get providerRemoveCredentialConfirmTitle =>
      'Rimuovere questa credenziale?';

  @override
  String get providerSignOutAccountConfirmTitle => 'Uscire da questo account?';

  @override
  String providerCredentialRemoveConfirmBody(String provider) {
    return 'Gli agenti che usano $provider passano alle sue altre chiavi e agli altri account. Se non ne resta nessuno, si fermano finché non ne aggiungi uno.';
  }

  @override
  String get providerBaseUrlHint => 'URL di base (facoltativo)';

  @override
  String get addProvider => 'Aggiungi provider';

  @override
  String get noCustomProviders => 'Ancora nessun provider personalizzato.';

  @override
  String get providerNameLabel => 'Nome';

  @override
  String get apiTypeLabel => 'Tipo di API';

  @override
  String get providerBaseUrlLabel => 'URL di base';

  @override
  String get providerApiKeyOptionalHint => 'Chiave API (facoltativa)';

  @override
  String get dialectOpenAiCompatible => 'Compatibile con OpenAI';

  @override
  String get dialectAnthropicCompatible => 'Compatibile con Anthropic';

  @override
  String get removeProviderTooltip => 'Rimuovi provider';

  @override
  String get providerLogInWithBrowser => 'Accedi con il browser';

  @override
  String providerLoginDialogTitle(String provider) {
    return 'Accedi a $provider';
  }

  @override
  String providerLoginFailed(String error) {
    return 'Accesso non riuscito: $error';
  }

  @override
  String get providerWaitingForBrowser =>
      'In attesa dell\'autorizzazione nel browser…';

  @override
  String get providerPasteCodeHint => 'Oppure incolla il codice dal browser';

  @override
  String get providerCompleteLogin => 'Completa';

  @override
  String get providerConnectedApiKey => 'Connesso tramite chiave API';

  @override
  String get providerConnectedOauth => 'Connesso';

  @override
  String providerConnectedAccount(String account) {
    return 'Connesso · $account';
  }

  @override
  String get providerLocalReady => 'Locale · pronto';

  @override
  String get providerNotConnected => 'Non connesso';

  @override
  String get preparingWorkspace => 'Preparazione dell area di lavoro…';

  @override
  String provisioningRunningTasks(String repo) {
    return 'Esecuzione delle attività del worktree per $repo…';
  }

  @override
  String provisioningCloningRepo(String repo) {
    return 'Clonazione di $repo…';
  }

  @override
  String provisioningCheckingOutPr(String repo) {
    return 'Recupero della pull request in $repo…';
  }

  @override
  String provisioningSettingUpAgent(String agent) {
    return 'Configurazione dell agente $agent…';
  }

  @override
  String get workspacePrepFailed => 'Preparazione non riuscita';

  @override
  String get workspacePrepStopped => 'Preparazione interrotta';

  @override
  String get stopWorkspacePrep => 'Interrompi la preparazione';

  @override
  String get stopWorkspacePrepTooltip =>
      'Interrompi la preparazione di questo spazio di lavoro';

  @override
  String get stopWorkspacePrepConfirm =>
      'Interrompere la preparazione di questo spazio di lavoro? La clonazione in corso viene annullata: puoi riavviarla da qui.';

  @override
  String messageWillSendWhenReady(int count) {
    return '$count messaggio/i inviato/i quando pronto';
  }

  @override
  String get membersNav => 'Membri';

  @override
  String get membersSettingsDescription =>
      'Persone con accesso a questo spazio di lavoro: elenco, inviti e registro di controllo';

  @override
  String get memberRosterLabel => 'Elenco dei membri';

  @override
  String get memberRepoAccessAction => 'Accesso ai repository';

  @override
  String memberRepoAccessTitle(String name) {
    return 'Accesso ai repository di $name';
  }

  @override
  String get roleOwner => 'Proprietario';

  @override
  String get roleAdmin => 'Admin';

  @override
  String get roleMember => 'Membro';

  @override
  String get roleViewer => 'Osservatore';

  @override
  String get roleGuest => 'Ospite';

  @override
  String get removeMemberTitle => 'Rimuovi membro';

  @override
  String removeMemberConfirm(String name) {
    return 'Rimuovere $name da questo spazio di lavoro? L\'accesso viene perso immediatamente.';
  }

  @override
  String removeMemberDocumentsNotice(int count, String name) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$name è l’unico proprietario di $count documenti. Scegli chi li prenderà in carico.',
      one:
          '$name è l’unico proprietario di 1 documento. Scegli chi lo prenderà in carico.',
    );
    return '$_temp0';
  }

  @override
  String get removeMemberNewOwnerLabel => 'Nuovo proprietario';

  @override
  String get removeMemberCheckFailed =>
      'Impossibile verificare cosa possiede questo membro.';

  @override
  String get transferOwnershipAction => 'Trasferisci la proprietà';

  @override
  String get transferOwnershipTitle => 'Trasferisci la proprietà';

  @override
  String transferOwnershipConfirm(String name) {
    return 'Rendere $name proprietario di questo spazio di lavoro? Diventi amministratore. Solo un proprietario può eliminare lo spazio di lavoro o cambiare il ruolo di un altro amministratore.';
  }

  @override
  String get transferOwnershipCta => 'Trasferisci';

  @override
  String get auditTrailLabel => 'Registro di controllo delle autorizzazioni';

  @override
  String get auditTrailDescription =>
      'Ogni consenso e ogni rifiuto, concatenati tramite hash: una voce modificata o eliminata è rilevabile.';

  @override
  String get auditVerifyChain => 'Verifica la catena';

  @override
  String auditChainIntact(int count) {
    return 'Catena intatta — $count voci verificate';
  }

  @override
  String auditChainBroken(int seq, String reason) {
    return 'Catena interrotta alla voce $seq: $reason';
  }

  @override
  String get auditEmpty => 'Nessuna decisione registrata finora.';

  @override
  String get auditDenied => 'Rifiutato';

  @override
  String get auditAllowed => 'Consentito';

  @override
  String auditOnBehalfOf(String user) {
    return 'per $user';
  }

  @override
  String get policyTemplatesLabel => 'Modelli di criteri';

  @override
  String get policyTemplatesDescription =>
      'Applica una configurazione iniziale o spostala tra spazi di lavoro.';

  @override
  String get policyTemplateStrict => 'Rigorosa';

  @override
  String get policyTemplateBalanced => 'Bilanciata';

  @override
  String get policyTemplatePermissive => 'Permissiva';

  @override
  String get policyTemplateApply => 'Applica';

  @override
  String policyTemplateApplied(int count) {
    return '$count regole applicate';
  }

  @override
  String get policyExport => 'Copia i criteri';

  @override
  String get policyExported => 'Criteri copiati negli appunti';

  @override
  String get policyImport => 'Incolla i criteri';

  @override
  String policyImported(int count) {
    return '$count regole importate';
  }

  @override
  String get approveAndRemember => 'Approva per 8 ore';

  @override
  String get approveAndRememberTooltip =>
      'Approva questa azione e smette di chiedere per azioni simili in questo spazio per 8 ore. Scade da sé.';

  @override
  String get unknownUserLabel => 'Utente sconosciuto';

  @override
  String get inviteMember => 'Invita membro';

  @override
  String get inviteRepoAccessHeader => 'Accesso ai repository';

  @override
  String get inviteRepoAccessExplainer =>
      'Solo i repository selezionati vengono condivisi con l\'invitato, al livello scelto. Tutto il resto resta nascosto.';

  @override
  String get grantLevelRead => 'Lettura';

  @override
  String get grantLevelReview => 'Revisione';

  @override
  String get grantLevelWrite => 'Scrittura';

  @override
  String get inviteExpiryLabel => 'Scade tra';

  @override
  String get expiryOneDay => '1 giorno';

  @override
  String get expirySevenDays => '7 giorni';

  @override
  String get expiryThirtyDays => '30 giorni';

  @override
  String get createInviteAction => 'Crea invito';

  @override
  String get inviteOneTimeCodeLabel => 'Codice monouso';

  @override
  String get inviteCodeShownOnce =>
      'Questo codice viene mostrato una sola volta: copialo ora.';

  @override
  String get inviteLinkLabel => 'Link di invito';

  @override
  String get inviteRedeemHint =>
      'Condividi il codice con l\'invitato; lo riscatterà con l\'URL del tuo server.';

  @override
  String get inviteScanQr => 'Oppure scansiona per riscattare';

  @override
  String get inviteLoopbackWarningTitle =>
      'L\'invito punta a un indirizzo locale';

  @override
  String get inviteLoopbackWarningBody =>
      'I collaboratori su altre macchine non potranno raggiungere questo server. Avvia un tunnel (Impostazioni → Integrazioni → Condividi questo server) o connettiti alla tua rete per consentire agli utenti esterni di connettersi.';

  @override
  String get inviteStatusOpen => 'Aperto';

  @override
  String get inviteStatusUsed => 'Usato';

  @override
  String get inviteStatusRevoked => 'Revocato';

  @override
  String get inviteStatusExpired => 'Scaduto';

  @override
  String inviteCreatedTime(String time) {
    return 'Creato $time';
  }

  @override
  String inviteExpiresOn(String date) {
    return 'scade il $date';
  }

  @override
  String get noActivityYet => 'Ancora nessuna attività';

  @override
  String get couldNotLoadMembers => 'Impossibile caricare i membri';

  @override
  String get couldNotLoadInvites => 'Impossibile caricare gli inviti';

  @override
  String get couldNotLoadActivity => 'Impossibile caricare l\'attività';

  @override
  String get yourDevices => 'I tuoi dispositivi';

  @override
  String get yourDevicesDescription =>
      'Client associati al tuo account su questo server.';

  @override
  String get noOwnDevices =>
      'Nessun dispositivo è ancora associato al tuo account';

  @override
  String get renameDeviceTitle => 'Rinomina dispositivo';

  @override
  String get revokeDeviceTitle => 'Revoca dispositivo';

  @override
  String revokeDeviceConfirm(String label) {
    return 'Revocare $label? Viene disconnesso immediatamente e non può più raggiungere questo server.';
  }

  @override
  String devicePairedTime(String time) {
    return 'Associato $time';
  }

  @override
  String deviceLastSeenTime(String time) {
    return 'Ultimo accesso $time';
  }

  @override
  String get deviceNeverSeen => 'Mai connesso';

  @override
  String get deviceAwaitingApproval => 'In attesa di approvazione';

  @override
  String get profileSectionLabel => 'Profilo';

  @override
  String get displayNameLabel => 'Nome visualizzato';

  @override
  String get emailLabel => 'E-mail';

  @override
  String get gitAuthorNameLabel => 'Nome autore git';

  @override
  String get gitAuthorEmailLabel => 'E-mail autore git';

  @override
  String get profileSaved => 'Profilo salvato';

  @override
  String get presenceOnline => 'Online';

  @override
  String get presenceIdle => 'Inattivo';

  @override
  String get presenceTyping => 'Sta scrivendo…';

  @override
  String presenceNameStatus(String name, String status) {
    return '$name — $status';
  }

  @override
  String get presenceRailLabel => 'Chi è online';

  @override
  String presencePlusCount(int count) {
    return '+$count';
  }

  @override
  String get dndTooltipOn => 'Attiva non disturbare';

  @override
  String get dndTooltipOff => 'Disattiva non disturbare';

  @override
  String get startPresenting => 'Inizia a presentare';

  @override
  String get stopPresenting => 'Interrompi la presentazione';

  @override
  String spotlightPresentingBanner(String name) {
    return '$name sta presentando';
  }

  @override
  String get spotlightLeave => 'Esci';

  @override
  String typingIndicator(String name) {
    return '$name sta scrivendo…';
  }

  @override
  String get ideTabNotes => 'Note';

  @override
  String get ideSidebarAllViews => 'Tutte le viste';

  @override
  String ideSidebarAllViewsHidden(int count) {
    return 'Tutte le viste ($count nascoste)';
  }

  @override
  String get ideSidebarPinView => 'Aggiungi alla barra laterale';

  @override
  String get ideSidebarUnpinView => 'Rimuovi dalla barra laterale';

  @override
  String get notesEmptyHint =>
      'Aggiungi una nota per chi riprenderà questa conversazione…';

  @override
  String get notesEditTooltip => 'Modifica nota';

  @override
  String notesUpdatedBy(String name, String time) {
    return 'Aggiornato da $name · $time';
  }

  @override
  String notesEditingHint(String name) {
    return '$name sta modificando';
  }

  @override
  String get notesSaveFailed => 'Impossibile salvare la nota';

  @override
  String get reactionAddTooltip => 'Aggiungi reazione';

  @override
  String reactionToggleTooltip(String emoji) {
    return 'Reagisci con $emoji';
  }

  @override
  String get reactionThumbsUp => 'Pollice in su';

  @override
  String get reactionThumbsDown => 'Pollice in giù';

  @override
  String get reactionLaugh => 'Risata';

  @override
  String get reactionHooray => 'Evviva';

  @override
  String get reactionConfused => 'Confuso';

  @override
  String get reactionHeart => 'Cuore';

  @override
  String get reactionRocket => 'Razzo';

  @override
  String get reactionEyes => 'Occhi';

  @override
  String get commentReact => 'Reagisci';

  @override
  String get commentResolveThread => 'Risolvi il thread';

  @override
  String get commentReopenThread => 'Riapri il thread';

  @override
  String get commentCopyLink => 'Copia link al commento';

  @override
  String get commentCopyMarkdown => 'Copia come Markdown';

  @override
  String get commentCopyThreadMarkdown => 'Copia il thread come Markdown';

  @override
  String get commentCopyPrompt => 'Copia come prompt';

  @override
  String get commentCopyThreadPrompt => 'Copia il thread come prompt';

  @override
  String get commentSendToAgent => 'Invia all\'agente';

  @override
  String get commentDelete => 'Elimina commento';

  @override
  String get commentEdit => 'Modifica commento';

  @override
  String get commentActions => 'Azioni del commento';

  @override
  String get commentDeleteTitle => 'Eliminare questo commento?';

  @override
  String get commentDeleteBody => 'Viene rimosso dalla pull request.';

  @override
  String get commentSentToAgent => 'Inviato all\'agente';

  @override
  String get commentSendFailed =>
      'Impossibile inviare questo commento a un agente';

  @override
  String get commentDeleteFailed => 'Impossibile eliminare questo commento';

  @override
  String get autonomyDialLabel => 'Autonomia';

  @override
  String get autonomyProposeOnly => 'Solo proposta';

  @override
  String get autonomyActWithApproval => 'Agisci con approvazione';

  @override
  String get autonomyActFreely => 'Agisci liberamente';

  @override
  String get autonomyDefaultOption => 'Predefinito';

  @override
  String get checkerLabel => 'Revisore';

  @override
  String get checkerNone => 'Nessuno';

  @override
  String get checkerCaption =>
      'Il revisore controlla le esecuzioni completate degli altri agenti.';

  @override
  String get takeoverTooltip => 'Prendi il controllo del worktree';

  @override
  String get takeoverBannerSelf =>
      'Hai preso il controllo del worktree di questa conversazione';

  @override
  String takeoverBannerOther(String name) {
    return '$name ha preso il controllo del worktree di questa conversazione';
  }

  @override
  String get handBackButton => 'Restituisci il controllo';

  @override
  String get handBackDialogTitle => 'Restituisci il controllo del worktree';

  @override
  String get handBackDialogNoteHint => 'Nota facoltativa per l\'agente…';

  @override
  String takeoverFailed(String message) {
    return 'Impossibile prendere il controllo: $message';
  }

  @override
  String handBackFailed(String message) {
    return 'Impossibile restituire il controllo: $message';
  }

  @override
  String get planReject => 'Rifiuta';

  @override
  String get recentLabel => 'Recenti';

  @override
  String get cheatSheetTitle => 'Scorciatoie da tastiera';

  @override
  String get cheatSheetGlobal => 'Globale';

  @override
  String get cheatSheetThisScreen => 'Questa schermata';

  @override
  String get cheatSheetReservedInBrowser => 'Riservato al browser';

  @override
  String get keybindingCheatSheet => 'Scorciatoie da tastiera';

  @override
  String get keybindingUndo => 'Annulla';

  @override
  String get keybindingRedo => 'Ripeti';

  @override
  String get undone => 'Annullato';

  @override
  String get redone => 'Ripetuto';

  @override
  String get undoFailed => 'Impossibile annullare';

  @override
  String get undoLabelTicketEdit => 'modifica ticket';

  @override
  String get undoLabelMessageEdit => 'modifica messaggio';

  @override
  String get undoLabelTodoStatus => 'stato attività';

  @override
  String get inboxTitle => 'Posta in arrivo';

  @override
  String get inboxReview => 'Esamina';

  @override
  String get inboxOpen => 'Apri';

  @override
  String get inboxAllCaughtUp => 'Sei in pari';

  @override
  String get inboxGitHubDownTitle => 'GitHub potrebbe essere offline';

  @override
  String inboxGitHubDownBody(String status) {
    return 'GitHub segnala: $status. Alcune pull request potrebbero mancare da questo elenco invece di essere davvero concluse.';
  }

  @override
  String get inboxGitHubIdentityTitle =>
      'Impossibile confermare il tuo account GitHub';

  @override
  String get inboxGitHubIdentityBody =>
      'La posta in arrivo è ordinata in base a chi sei su GitHub. Finché non viene caricato, l\'elenco resta vuoto anche se ci sono pull request in attesa.';

  @override
  String get inboxSeverityBlocking => 'Bloccato';

  @override
  String get inboxSeverityWaiting => 'In attesa';

  @override
  String get inboxSeverityInfo => 'Info';

  @override
  String get inboxSyncFailed => 'Sincronizzazione non riuscita';

  @override
  String get inboxNeedsYourAttention => 'Richiede la tua attenzione';

  @override
  String get inboxSectionNeedsYourReview => 'In attesa della tua revisione';

  @override
  String get inboxSectionReturnedToYou => 'Restituite a te';

  @override
  String get inboxSectionApproved => 'Approvate';

  @override
  String get inboxSectionDrafts => 'Bozze';

  @override
  String get inboxSectionWaitingForReviewers => 'In attesa di revisori';

  @override
  String get inboxSectionMergingAndMerged => 'In fusione e unite di recente';

  @override
  String get inboxSectionWaitingForAuthor => 'In attesa dell\'autore';

  @override
  String get inboxColumnTitle => 'Titolo';

  @override
  String get inboxColumnChanges => 'Modifiche';

  @override
  String get inboxColumnUpdated => 'Aggiornato';

  @override
  String get inboxReviewApproved => 'Approvata';

  @override
  String get inboxReviewChangesRequested => 'Modifiche richieste';

  @override
  String get inboxHeroSubtitle =>
      'Ogni pull request che ti riguarda, in ordine di prossima azione.';

  @override
  String inboxHeroNeedsReview(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pull request attendono la tua revisione',
      one: '1 pull request attende la tua revisione',
    );
    return '$_temp0';
  }

  @override
  String inboxHeroReturnedToYou(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sono tornate a te',
      one: '1 è tornata a te',
    );
    return '$_temp0';
  }

  @override
  String get optimisticChangeReverted =>
      'Quella modifica non è stata salvata ed è stata annullata';

  @override
  String get offlinePendingLabel => 'in sospeso';

  @override
  String get offlineSyncingLabel => 'sincronizzazione';

  @override
  String get copyLinkLabel => 'Copia il link di questa pagina';

  @override
  String get agentsSectionLabel => 'Agenti';

  @override
  String get fleetWorkersTitle => 'Worker';

  @override
  String get fleetWorkersSubtitle =>
      'Macchine disponibili per eseguire i lavori';

  @override
  String get fleetJobsTitle => 'Lavori';

  @override
  String get fleetJobsSubtitle => 'Lavoro distribuito sulla flotta';

  @override
  String get fleetNoWorkers =>
      'Ancora nessun worker — una seconda macchina che esegue `cc_worker --server <url>` si unisce alla flotta.';

  @override
  String get fleetNoJobs => 'Nessun lavoro.';

  @override
  String get fleetError => 'Impossibile caricare la flotta';

  @override
  String fleetCores(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count core',
      one: '1 core',
    );
    return '$_temp0';
  }

  @override
  String fleetHeartbeat(String time) {
    return 'Heartbeat $time';
  }

  @override
  String get fleetNoHeartbeat => 'Ancora nessun heartbeat';

  @override
  String fleetLastErrorLabel(String error) {
    return 'Ultimo errore: $error';
  }

  @override
  String get fleetDrain => 'Svuota';

  @override
  String get fleetResume => 'Riprendi';

  @override
  String get fleetRevoke => 'Revoca';

  @override
  String get fleetRemove => 'Rimuovi';

  @override
  String get fleetRevokeTitle => 'Revocare il worker?';

  @override
  String fleetRevokeBody(String name) {
    return 'Revocare $name? La sua sessione termina e i lavori attivi vengono riassegnati.';
  }

  @override
  String get fleetRemoveTitle => 'Rimuovere il worker?';

  @override
  String fleetRemoveBody(String name) {
    return 'Rimuovere $name dalla flotta? Questo elimina il suo record.';
  }

  @override
  String get fleetActionFailed => 'Azione non riuscita';

  @override
  String get fleetJobUnassigned => 'Non assegnato';

  @override
  String fleetJobAttempts(int attempts, int max) {
    return '$attempts/$max tentativi';
  }

  @override
  String get fleetPlacementReasons => 'Decisioni di posizionamento';

  @override
  String get fleetNoPlacements => 'Ancora nessuna decisione di posizionamento.';

  @override
  String get fleetStatusOnline => 'Online';

  @override
  String get fleetStatusDraining => 'Svuotamento';

  @override
  String get fleetStatusOffline => 'Offline';

  @override
  String get fleetStatusIncompatible => 'Incompatibile';

  @override
  String get fleetStatusRevoked => 'Revocato';

  @override
  String get fleetJobStatusQueued => 'In coda';

  @override
  String get fleetJobStatusRunning => 'In esecuzione';

  @override
  String get fleetJobStatusSucceeded => 'Riuscito';

  @override
  String get fleetJobStatusFailed => 'Non riuscito';

  @override
  String get fleetJobStatusCancelled => 'Annullato';

  @override
  String get evalsNoSuites => 'Ancora nessuna suite di valutazione.';

  @override
  String get evalsError => 'Impossibile caricare le valutazioni';

  @override
  String get evalsStarterBadge => 'Iniziale';

  @override
  String evalsDefaultBatch(int count) {
    return 'Batch predefinito di $count';
  }

  @override
  String get evalsRecentRuns => 'Esecuzioni recenti';

  @override
  String get evalsNoRuns => 'Ancora nessuna esecuzione.';

  @override
  String get evalsPassRate => 'Tasso di successo';

  @override
  String evalsBatchTimes(int count) {
    return '× $count';
  }

  @override
  String evalsTriggeredBy(String who) {
    return 'da $who';
  }

  @override
  String evalsRunFinished(String rate) {
    return 'Valutazione completata — $rate superati';
  }

  @override
  String get evalsRunFailed => 'Impossibile eseguire la suite';

  @override
  String get evalsRun => 'Esegui';

  @override
  String get evalsStatusQueued => 'In coda';

  @override
  String get evalsStatusRunning => 'In esecuzione';

  @override
  String get evalsStatusPassed => 'Superato';

  @override
  String get evalsStatusFailed => 'Non riuscito';

  @override
  String get bannerCalendarReconnect => 'Riconnetti';

  @override
  String get bannerView => 'Visualizza';

  @override
  String get soundscapeTitle => 'Paesaggi sonori';

  @override
  String get soundscapePlay => 'Riproduci';

  @override
  String get soundscapePause => 'Pausa';

  @override
  String get soundscapeMoodLabel => 'Atmosfera';

  @override
  String get soundscapeMoodFocus => 'Concentrazione';

  @override
  String get soundscapeMoodRelax => 'Relax';

  @override
  String get soundscapeMoodSleep => 'Sonno';

  @override
  String get soundscapeMoodRise => 'Ascesa';

  @override
  String get soundscapeVolumeLabel => 'Volume';

  @override
  String get soundscapeTuneLabel => 'Regolazione';

  @override
  String get soundscapeTuneMellow => 'Morbido';

  @override
  String get soundscapeTuneBright => 'Brillante';

  @override
  String get soundscapeTuneEnergetic => 'Energico';

  @override
  String get soundscapeTuneSpacy => 'Spaziale';

  @override
  String get soundscapeTuneResetHint => 'Tocca due volte per ripristinare';

  @override
  String get soundscapeSceneLabel => 'In riproduzione';

  @override
  String get soundscapeSceneLoading => 'Regolazione dell\'atmosfera…';

  @override
  String soundscapeTemperature(int degrees) {
    return '$degrees °C';
  }

  @override
  String get soundscapeLocationLabel => 'Posizione';

  @override
  String get soundscapeLocationDetecting => 'Rilevamento della posizione…';

  @override
  String get soundscapeLocationAutoNote =>
      'La posizione proviene da questo dispositivo.';

  @override
  String get soundscapeRefreshWeather => 'Aggiorna il meteo';

  @override
  String get soundscapeAutoStartLabel => 'Avvia con la modalità concentrazione';

  @override
  String get soundscapeAutoStartDescription =>
      'Riproduci automaticamente un paesaggio sonoro quando avvii una sessione di concentrazione.';

  @override
  String get soundscapeReturnToApp => 'Torna all\'app';

  @override
  String get soundscapePopOut => 'Stacca il lettore';

  @override
  String get discussion => 'Discussione';

  @override
  String get chat => 'Chat';

  @override
  String get saving => 'Salvataggio…';

  @override
  String get saved => 'Salvato';

  @override
  String get saveFailed => 'Impossibile salvare';

  @override
  String get commitAndPush => 'Commit e push';

  @override
  String get commit => 'Commit';

  @override
  String get commitAmend => 'Commit (modifica)';

  @override
  String get commitAndSync => 'Commit e sincronizza';

  @override
  String get scmSyncChanges => 'Sincronizza modifiche';

  @override
  String get scmPublishBranch => 'Pubblica ramo';

  @override
  String get scmSyncFailed => 'Sincronizzazione non riuscita';

  @override
  String get scmSyncDirty =>
      'Esegui il commit o ignora le modifiche prima di sincronizzare';

  @override
  String get scmSynced => 'Sincronizzato';

  @override
  String get scmPushRefused => 'Il push è stato rifiutato';

  @override
  String get scmPulledPushRefused => 'Scaricato, ma il push è stato rifiutato';

  @override
  String get scmPushRefusedHint =>
      'Il remoto o un hook ha rifiutato l\'aggiornamento';

  @override
  String get scmSelectBranch => 'Seleziona un ramo da estrarre';

  @override
  String get scmCreateBranch => 'Crea un nuovo ramo…';

  @override
  String get scmCreateBranchFrom => 'Crea un nuovo ramo da…';

  @override
  String get scmCheckoutDetached => 'Estrai in stato detached…';

  @override
  String get scmBranchName => 'Nome del ramo';

  @override
  String get scmCreateBranchTitle => 'Crea ramo';

  @override
  String scmFromRef(String ref) {
    return 'Da ⁨$ref⁩';
  }

  @override
  String get scmCheckoutFailed => 'Impossibile cambiare ramo';

  @override
  String get scmCheckoutDirty =>
      'Esegui il commit o annulla le modifiche prima di cambiare ramo';

  @override
  String scmSwitchedToBranch(String branch) {
    return 'Passato a ⁨$branch⁩';
  }

  @override
  String scmDetachedAt(String ref) {
    return 'Distaccato a ⁨$ref⁩';
  }

  @override
  String get scmDetachedHead => 'HEAD distaccato';

  @override
  String get scmNoBranches => 'Nessun ramo corrispondente';

  @override
  String get scmBranches => 'Rami';

  @override
  String get scmRemoteBranches => 'Rami remoti';

  @override
  String get scmTags => 'Tag';

  @override
  String get scmPickStartPoint => 'Seleziona un punto di partenza';

  @override
  String get scmSwitchBranch => 'Cambia ramo';

  @override
  String get scmPullConflictTitle => 'Il pull creerebbe un conflitto';

  @override
  String scmPullConflictBody(int count, String branch) {
    return 'Scaricare $count commit su ⁨$branch⁩ andrebbe in conflitto con il lavoro in questa copia.';
  }

  @override
  String get scmAskAi => 'Chiedi all\'IA';

  @override
  String scmResolveConflictPrompt(String branch, String repo, int count) {
    return 'Scarica ⁨$branch⁩ in ⁨$repo⁩. È indietro di $count commit rispetto all\'upstream e il pull è in conflitto con il lavoro locale. Risolvi i conflitti e completa il pull.';
  }

  @override
  String commitMessageOnBranch(String shortcut, String branch) {
    return 'Messaggio ($shortcut per il commit su “$branch”)';
  }

  @override
  String get committed => 'Commit eseguito';

  @override
  String get commitAmended => 'Commit modificato';

  @override
  String get commitFailed => 'Commit non riuscito';

  @override
  String get moreCommitActions => 'Altre azioni di commit';

  @override
  String get sourceControl => 'Controllo del codice';

  @override
  String get openInEditor => 'Apri nell\'editor';

  @override
  String get regexTesterTitle => 'Prova l\'espressione regolare';

  @override
  String get regexTesterHint => 'Scrivi un esempio';

  @override
  String get regexMatch => 'Corrispondenza';

  @override
  String get regexNoMatch => 'Nessuna corrispondenza';

  @override
  String get regexInvalidPattern => 'Pattern non valido';

  @override
  String get symbolLookupNone =>
      'Nessuna definizione nell’indice o in questa pull request';

  @override
  String get symbolLookupInDiff => 'Trovato in questa pull request';

  @override
  String get symbolLookupFromBase =>
      'Dal checkout di base: il worktree di questa PR non è ancora indicizzato';

  @override
  String get symbolImplementations => 'Implementazioni';

  @override
  String symbolCallersCount(int count) {
    return '$count chiamanti';
  }

  @override
  String get commitMessageHint => 'Messaggio di commit';

  @override
  String get pushedToPr => 'Inviato alla PR';

  @override
  String get pushFailed => 'Push non riuscito';

  @override
  String get reviewFindings => 'Risultati';

  @override
  String get treeLabel => 'Albero';

  @override
  String get diffViewSettings => 'Impostazioni vista diff';

  @override
  String get splitViewLabel => 'Affiancata';

  @override
  String get unifiedViewLabel => 'Unificata';

  @override
  String get wrapLines => 'A capo automatico';

  @override
  String get shiftClickSelectRange =>
      'Maiusc-clic per selezionare un intervallo';

  @override
  String diffFilesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count file',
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
    return 'PR piccola — $files, ~$minutes min di revisione';
  }

  @override
  String prComplexityTooltipMedium(String files, int minutes) {
    return 'PR media — $files, prevedi ~$minutes min di revisione';
  }

  @override
  String prComplexityTooltipLarge(String files) {
    return 'PR grande — $files, considera di dividerla prima della revisione';
  }

  @override
  String get searchInFiles => 'Cerca nei file';

  @override
  String get showFileList => 'Mostra elenco file';

  @override
  String get searchInFilesHintField => 'Cerca nei file…';

  @override
  String get searchInFilesHint => 'Cerca nei file della pull request';

  @override
  String get searchInWholeRepo => 'Cerca nell\'intero repository';

  @override
  String get searchInThisPullRequest => 'Cerca in questa pull request';

  @override
  String get searchNoResults => 'Nessun risultato';

  @override
  String searchResultsCount(int count, int files) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count risultati',
      one: '1 risultato',
    );
    String _temp1 = intl.Intl.pluralLogic(
      files,
      locale: localeName,
      other: '$files file',
      one: '1 file',
    );
    return '$_temp0 in $_temp1';
  }

  @override
  String get discardChangesTitle => 'Annullare le modifiche?';

  @override
  String discardChangesMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count file',
      one: '1 file',
    );
    return 'Ripristinare $_temp0 a HEAD? L\'operazione non può essere annullata.';
  }

  @override
  String get discardAll => 'Annulla tutto';

  @override
  String get discardFailed => 'Impossibile annullare le modifiche';

  @override
  String discardedFiles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count file annullati',
      one: '1 file annullato',
    );
    return '$_temp0';
  }

  @override
  String discardedWithSkipped(int reverted, int skipped) {
    String _temp0 = intl.Intl.pluralLogic(
      reverted,
      locale: localeName,
      other: '$reverted file annullati',
      one: '1 file annullato',
    );
    return '$_temp0; $skipped ignorato/i (non tracciato/i)';
  }

  @override
  String get prWorktreeUnavailable => 'Spazio di lavoro non pronto';

  @override
  String get prWorktreeUnavailableHint =>
      'Preparazione dei file della pull request non riuscita. Riapri la pull request per riprovare.';

  @override
  String get timestampRelativeLabel => 'Relativo';

  @override
  String get timestampRawLabel => 'Timestamp';

  @override
  String get previewDeployment => 'Deploy di anteprima';

  @override
  String previewDeploymentTab(String site) {
    return 'Anteprima: $site';
  }

  @override
  String get askForReview => 'Richiedi una revisione…';

  @override
  String get closePrsConfirmTitle => 'Chiudere le pull request?';

  @override
  String closePrsConfirmBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Chiudere $count pull request?',
      one: 'Chiudere 1 pull request?',
    );
    return '$_temp0';
  }

  @override
  String closedCountPrs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pull request chiuse',
      one: '1 pull request chiusa',
    );
    return '$_temp0';
  }

  @override
  String assignedCountPrs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pull request assegnate',
      one: '1 pull request assegnata',
    );
    return '$_temp0';
  }

  @override
  String requestedReviewCountPrs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Revisione richiesta su $count pull request',
      one: 'Revisione richiesta su 1 pull request',
    );
    return '$_temp0';
  }

  @override
  String bulkActionPartialFailure(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count azioni non riuscite',
      one: '1 azione non riuscita',
    );
    return '$_temp0';
  }

  @override
  String get diagram => 'Diagramma';

  @override
  String get diagramViewSource => 'Mostra il sorgente';

  @override
  String get diagramHideSource => 'Nascondi il sorgente';

  @override
  String diagramPreviewUnavailable(String reason) {
    return 'Anteprima del diagramma non disponibile ($reason)';
  }

  @override
  String get planUnavailable => 'Piano non disponibile';

  @override
  String planStepCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count passaggi',
      one: '1 passaggio',
    );
    return '$_temp0';
  }

  @override
  String get planApproveAndRun => 'Approva ed esegui';

  @override
  String get planStatusProposed => 'Piano';

  @override
  String get planStatusApproved => 'Piano approvato';

  @override
  String get planStatusRejected => 'Piano rifiutato';

  @override
  String get planStatusSuperseded => 'Piano sostituito';

  @override
  String planRevisionLabel(int revision) {
    return 'Revisione $revision';
  }

  @override
  String get planOpen => 'Apri piano';

  @override
  String get planTabTitle => 'Piano';

  @override
  String get planRefineTitle => 'Affina il piano';

  @override
  String get planRefineHint => 'Cosa dovrebbe cambiare?';

  @override
  String get planRejectTitle => 'Rifiuta il piano';

  @override
  String get planRejectReasonHint => 'Perché? (facoltativo)';

  @override
  String get planStepsHeading => 'Passaggi';

  @override
  String get planClarificationsHeading => 'Chiarimenti';

  @override
  String planDependsOn(String steps) {
    return 'Dipende da $steps';
  }

  @override
  String get modeDegraded => 'Ridotto';

  @override
  String modeDegradedTooltip(String mode, String adapter) {
    return 'La modalità $mode su $adapter si affida solo all\'isolamento; gli strumenti di file dell\'agente non vengono intercettati.';
  }

  @override
  String get artifactUnavailable => 'Artefatto non disponibile';

  @override
  String artifactRevisionLabel(int count) {
    return '$count revisioni';
  }

  @override
  String get artifactShowMore => 'Mostra altro';

  @override
  String get artifactShowLess => 'Mostra meno';

  @override
  String get artifactCopy => 'Copia';

  @override
  String get artifactCopied => 'Artefatto copiato';

  @override
  String get artifactsTabLabel => 'Artefatti';

  @override
  String get ideTabMemory => 'Memoria';

  @override
  String get spaceMemoryEmptyTitle => 'Questo spazio non ha ancora una memoria';

  @override
  String get spaceMemoryEmptyBody =>
      'Ogni esecuzione in questo spazio legge la propria memoria prima di partire. Annota decisioni, convenzioni e dove si trovano le cose, e allega i ticket e i documenti che contano.';

  @override
  String get spaceMemoryEmptyReadOnly =>
      'Ogni esecuzione in questo spazio legge la propria memoria prima di partire. Nessuno l’ha ancora scritta.';

  @override
  String get spaceMemoryWrite => 'Scrivi memoria';

  @override
  String get spaceMemoryEdit => 'Modifica';

  @override
  String get spaceMemoryEditorHint =>
      'Decisioni, convenzioni, dove si trovano le cose, domande aperte…';

  @override
  String spaceMemoryUpdatedBy(String name, String time) {
    return 'Aggiornata da $name $time';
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
      other: '$countString di $limitString caratteri',
      one: '$countString di 1 carattere',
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
          '$overString caratteri oltre il limite. Mantieni la memoria breve e allega un documento per il materiale più lungo.',
      one:
          '1 carattere oltre il limite. Mantieni la memoria breve e allega un documento per il materiale più lungo.',
    );
    return '$_temp0';
  }

  @override
  String get spaceMemoryReadOnly =>
      'Puoi leggere questa memoria ma non modificarla.';

  @override
  String get spaceMemoryConflictTitle =>
      'La memoria è cambiata mentre modificavi';

  @override
  String get spaceMemoryConflictBody =>
      'Confronta la versione salvata con la tua bozza, poi carica la versione salvata oppure salva la tua bozza sopra di essa.';

  @override
  String get spaceMemoryConflictLatest => 'Versione salvata';

  @override
  String get spaceMemoryConflictDraft => 'La tua bozza';

  @override
  String get spaceMemoryConflictReload => 'Carica versione salvata';

  @override
  String get spaceMemoryConflictOverwrite => 'Salva la mia bozza al suo posto';

  @override
  String get spaceMemoryAttachmentsTitle => 'Allegati';

  @override
  String spaceMemoryAttachmentsCount(int count, int limit) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);
    final intl.NumberFormat limitNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String limitString = limitNumberFormat.format(limit);

    return '$countString di $limitString';
  }

  @override
  String get spaceMemoryAttachmentsEmpty =>
      'Allega i ticket e i documenti che ogni esecuzione in questo spazio dovrebbe conoscere.';

  @override
  String get spaceMemoryAttach => 'Allega';

  @override
  String spaceMemoryAttachmentsFull(int limit) {
    final intl.NumberFormat limitNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String limitString = limitNumberFormat.format(limit);

    String _temp0 = intl.Intl.pluralLogic(
      limit,
      locale: localeName,
      other:
          'La memoria contiene al massimo $limitString allegati. Rimuovine uno per allegarne un altro.',
      one:
          'La memoria contiene al massimo 1 allegato. Rimuovilo per allegarne un altro.',
    );
    return '$_temp0';
  }

  @override
  String get spaceMemoryAttachmentNotReadable => 'Non leggibile per te';

  @override
  String get spaceMemoryAttachmentMissing => 'Eliminato o nel cestino';

  @override
  String get spaceMemoryKindTicket => 'Ticket';

  @override
  String get spaceMemoryKindDocument => 'Documento';

  @override
  String spaceMemoryAttachmentLabel(String title, String state) {
    return '$title · $state';
  }

  @override
  String get spaceMemoryPickerTitle => 'Allega alla memoria dello spazio';

  @override
  String get spaceMemoryPickerSearch => 'Cerca ticket e documenti';

  @override
  String get spaceMemoryPickerTickets => 'Ticket';

  @override
  String get spaceMemoryPickerDocuments => 'Documenti';

  @override
  String get spaceMemoryPickerNoMatches => 'Nessun risultato';

  @override
  String get spaceMemoryPickerAttached => 'Allegato';

  @override
  String get spaceMemoryRefusalConflict =>
      'La memoria è cambiata da quando l’hai aperta. Carica la versione salvata e riprova.';

  @override
  String get spaceMemoryRefusalTooLong =>
      'La memoria è troppo lunga. Mantienila breve e allega un documento per il materiale più lungo.';

  @override
  String get spaceMemoryRefusalAttachmentsFull =>
      'La memoria contiene già il massimo di allegati possibile. Rimuovine prima uno.';

  @override
  String get artifactsEmptyTitle => 'Nessun artefatto';

  @override
  String get artifactsEmptyBody =>
      'Quando un agente pubblica una tabella, un grafico o un diagramma qui, appare in questo elenco.';

  @override
  String get artifactRevisionPickerLabel => 'Revisione';

  @override
  String get artifactRestoreRevision => 'Ripristina questa revisione';

  @override
  String get artifactOpenInTab => 'Apri in una scheda';

  @override
  String get artifactTitleFallback => 'Artefatto';

  @override
  String get providerGenerationLabel => 'Valori di generazione predefiniti';

  @override
  String get providerGenerationHint =>
      'Lascia un campo vuoto per usare il valore predefinito dell\'endpoint. Ogni modello pubblica i propri limiti di output e le proprie ricette di campionamento; altri valori possono degradarlo.';

  @override
  String get providerMaxTokensLabel => 'Token di output max';

  @override
  String get addModel => 'Aggiungi modello';

  @override
  String get modelListTitle => 'Elenco modelli';

  @override
  String get railProvidersGroup => 'Provider';

  @override
  String get railCustomProvidersGroup => 'Provider personalizzati';

  @override
  String get editModelSettings => 'Modifica modello';

  @override
  String get modelIdLabel => 'ID modello';

  @override
  String get modelIdImmutableHint =>
      'L\'identificativo servito dall\'endpoint; fisso una volta elencato.';

  @override
  String get contextWindowLabel => 'Finestra di contesto';

  @override
  String get inputTypesLabel => 'Tipi di input';

  @override
  String get outputTypesLabel => 'Tipi di output';

  @override
  String get modalityText => 'Testo';

  @override
  String get modalityImage => 'Immagine';

  @override
  String get modalityAudio => 'Audio';

  @override
  String get modalityVideo => 'Video';

  @override
  String get modalityPdf => 'PDF';

  @override
  String get modelOverrideReset => 'Ripristina automatico';

  @override
  String get modelOverrideEdited => 'Modificato';

  @override
  String get manualModelBadge => 'Aggiunto a mano';

  @override
  String get modelIdRequired => 'Inserisci un identificativo del modello.';

  @override
  String get modelTokensInvalid =>
      'Inserisci un numero intero positivo di token.';

  @override
  String get removeModelAction => 'Rimuovi modello';

  @override
  String removeModelConfirmTitle(String model) {
    return 'Rimuovere $model?';
  }

  @override
  String get removeModelConfirmBody =>
      'Il modello esce dall\'elenco e gli agenti ad esso assegnati smettono di funzionare. Il provider non è interessato.';

  @override
  String get addModelProviderTitle => 'Aggiungi provider di modelli';

  @override
  String get addModelProviderDescription =>
      'Configura un endpoint API personalizzato e i suoi modelli.';

  @override
  String get modelListEmptyHint =>
      'Nessun modello configurato. Aggiungi un modello per usarlo in chat.';

  @override
  String get addProviderModelsHint =>
      'I modelli vengono recuperati in tempo reale quando l\'endpoint risponde. Aggiungine uno a mano solo se non può elencare i propri.';

  @override
  String get providerTemperatureLabel => 'Temperatura';

  @override
  String get providerTopPLabel => 'Top-p';

  @override
  String get providerTopKLabel => 'Top-k';

  @override
  String get providerGenerationSaved => 'Valori di generazione salvati';

  @override
  String get providerGenerationInvalid =>
      'Controlla i valori: i token di output max e il top-k devono essere positivi, la temperatura 0–2, il top-p 0–1.';

  @override
  String get providerGenerationOverridden => 'Personalizzato';

  @override
  String get branchNotPushed => 'non inviato';

  @override
  String branchNotOnRemote(String branch) {
    return '“$branch” esiste solo in questa conversazione';
  }

  @override
  String get branchNotOnRemoteHint =>
      'GitHub non ha mai visto questo branch, quindi una pull request non può ancora usarlo. La pubblicazione invia i commit già presenti nel worktree; le modifiche non committate restano intatte.';

  @override
  String get publishBranch => 'Pubblica branch';

  @override
  String branchPublished(String branch) {
    return '“$branch” pubblicato su origin';
  }

  @override
  String branchPublishedWithUncommitted(int count) {
    return 'Branch pubblicato. $count modifica/modifiche non committate non sono state incluse.';
  }

  @override
  String get composePrLoadingBranches => 'Caricamento dei branch da GitHub…';

  @override
  String get composePrBranchesFailed =>
      'Impossibile caricare i branch da GitHub. Digita il nome di un branch o controlla la connessione a GitHub.';

  @override
  String get composePrSubtitleFromSpace =>
      'Dal branch di questa conversazione — pubblicalo prima se GitHub non lo conosce';

  @override
  String get obsTabInsights => 'Panoramica';

  @override
  String get obsTabLive => 'Dal vivo';

  @override
  String get obsTabQuality => 'Qualità';

  @override
  String get obsTabUsage => 'Utilizzo';

  @override
  String get obsUsageTotalTokens => 'Token totali';

  @override
  String get obsUsagePeakTokens => 'Picco di token';

  @override
  String get obsUsageLongestSession => 'Sessione più lunga';

  @override
  String get obsUsageCurrentStreak => 'Serie attuale';

  @override
  String get obsUsageLongestStreak => 'Serie più lunga';

  @override
  String obsUsageDayCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count giorni',
      one: '1 giorno',
      zero: '0 giorni',
    );
    return '$_temp0';
  }

  @override
  String get obsUsageTokenActivity => 'Attività dei token';

  @override
  String get obsUsageActivityModeLabel => 'Modalità attività dei token';

  @override
  String get obsUsageModeDaily => 'Giornaliero';

  @override
  String get obsUsageModeWeekly => 'Settimanale';

  @override
  String get obsUsageModeCumulative => 'Cumulativo';

  @override
  String get obsUsageTimeRange => 'Intervallo di tempo';

  @override
  String get obsUsageTrendTitle => 'Andamento giornaliero dei token';

  @override
  String get obsUsageModelUsage => 'Utilizzo per modello';

  @override
  String get obsUsageTokensLabel => 'token';

  @override
  String get obsUsageNoActivity => 'Nessun utilizzo di token registrato';

  @override
  String get obsUsageOtherModels => 'Altri';

  @override
  String obsUsageCellReadout(String date, String tokens) {
    return '$date · $tokens token';
  }

  @override
  String obsUsageActivitySummary(
    String start,
    String end,
    int activeDays,
    String peak,
  ) {
    return 'Attività dei token dal $start al $end. $activeDays giorni attivi. Giorno più intenso: $peak token.';
  }

  @override
  String get obsScreenSubtitle =>
      'Controllo degli agenti dal vivo, attribuzione dei costi, quote e segnali di qualità';

  @override
  String get obsRangeLast24h => 'Ultime 24 ore';

  @override
  String get obsRangeLast7d => 'Ultimi 7 giorni';

  @override
  String get obsRangeLast30d => 'Ultimi 30 giorni';

  @override
  String get obsRangeAll => 'Tutto';

  @override
  String get obsAddFilter => 'Aggiungi filtro';

  @override
  String get obsFilterModel => 'Modello';

  @override
  String get obsFilterStatus => 'Stato';

  @override
  String get obsFilterRole => 'Ruolo';

  @override
  String get obsKpiTotalRuns => 'Esecuzioni totali';

  @override
  String get obsKpiTotalCost => 'Costo totale';

  @override
  String get obsKpiErrorRate => 'Tasso di errore';

  @override
  String get obsKpiCacheRate => 'Tasso di cache';

  @override
  String get obsKpiTokensPerSec => 'Token / s';

  @override
  String get obsKpiAvgLatency => 'Latenza media';

  @override
  String get obsKpiTtft => 'Tempo al primo token';

  @override
  String obsDeltaVsPrevious(String delta) {
    return '$delta rispetto al periodo precedente';
  }

  @override
  String get obsChartActivity => 'Attività';

  @override
  String get obsChartCost => 'Costo nel tempo';

  @override
  String get obsLegendRuns => 'Esecuzioni';

  @override
  String get obsLegendErrors => 'Errori';

  @override
  String get obsAgentsTitle => 'Agenti';

  @override
  String get obsShowFewerConversations => 'Mostra meno';

  @override
  String get obsConversationsTitle => 'Conversazioni';

  @override
  String obsShowAllConversations(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Mostra tutte le $count conversazioni',
      one: 'Mostra 1 conversazione',
    );
    return '$_temp0';
  }

  @override
  String get obsColConversation => 'Conversazione';

  @override
  String get obsFilterConversation => 'Conversazione';

  @override
  String get obsRunsTitle => 'Esecuzioni';

  @override
  String get obsNoRunsInRange => 'Nessuna esecuzione in questo periodo';

  @override
  String get obsColTime => 'Ora';

  @override
  String get obsColAgent => 'Agente';

  @override
  String get obsColStatus => 'Stato';

  @override
  String get obsColModel => 'Modello';

  @override
  String get obsColDuration => 'Durata';

  @override
  String get obsColTokens => 'Token';

  @override
  String get obsColCost => 'Costo';

  @override
  String get obsColErrors => 'Errori';

  @override
  String get obsColRuns => 'Esecuzioni';

  @override
  String get obsColAvgLatency => 'Latenza media';

  @override
  String get obsColLastActive => 'Ultima attività';

  @override
  String get obsStatusPending => 'In attesa';

  @override
  String get obsStatusRunning => 'In corso';

  @override
  String get obsStatusCompleted => 'Completata';

  @override
  String get obsStatusError => 'Errore';

  @override
  String get obsRosterEmpty => 'Ancora nessun agente';

  @override
  String get obsRosterEmptyDescription =>
      'Avvia un agente e apparirà qui dal vivo: stato, strumento corrente, token, costo.';

  @override
  String get obsKillAgent => 'Termina agente';

  @override
  String get obsRosterTokensLabel => 'tok';

  @override
  String get obsCostByRoleTitle => 'Costo per ruolo';

  @override
  String get obsCostByRoleSubtitle =>
      'Dove spende questo spazio di lavoro, per ruolo dell\'agente';

  @override
  String get obsRoleMain => 'Principale';

  @override
  String get obsRoleSubagents => 'Subagenti';

  @override
  String obsRoleSplitCaption(String main, String sub) {
    return 'Principali: $main · subagenti: $sub';
  }

  @override
  String get obsTotal => 'Totale';

  @override
  String get obsTokenModelTitle => 'Modello dei token (5 assi)';

  @override
  String get obsTokenModelSubtitle =>
      'Tutti i token spesi da questo spazio, per asse';

  @override
  String get obsAxisInput => 'Input';

  @override
  String get obsAxisOutput => 'Output';

  @override
  String get obsAxisReasoning => 'Ragionamento';

  @override
  String get obsAxisCacheRead => 'Lettura cache';

  @override
  String get obsAxisCacheWrite => 'Scrittura cache';

  @override
  String get obsTotalTokens => 'Token totali';

  @override
  String get obsCacheDiscountNote =>
      'I token letti dalla cache sono fatturati con uno sconto, quindi costano molto meno dello stesso volume di nuovo input.';

  @override
  String get obsByModelTitle => 'Per modello';

  @override
  String get obsByModelSubtitle => 'Uso di token e costo per modello';

  @override
  String get obsNoModelUsage => 'Nessun utilizzo di modelli registrato finora.';

  @override
  String obsRunCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count esecuzioni',
      one: '1 esecuzione',
    );
    return '$_temp0';
  }

  @override
  String get obsPerRunTitle => 'Per esecuzione';

  @override
  String get obsPerRunSubtitle =>
      'Costo tipico in token di una singola esecuzione';

  @override
  String get obsMedianRunTokens => 'Token mediani per esecuzione';

  @override
  String get obsMedianRunTokensSub => 'Mediana su tutte le esecuzioni';

  @override
  String get obsRunsInWorkspace => 'In questo spazio';

  @override
  String get obsCostShare => 'Quota del costo';

  @override
  String get obsQuotaConfiguredLimits => 'Limiti configurati';

  @override
  String get obsQuotaConfiguredLimitsSubtitle =>
      'Utilizzo rispetto ai limiti impostati, lo stato peggiore per primo.';

  @override
  String get obsQuotaAddLimit => 'Aggiungi limite';

  @override
  String get obsQuotaNoLimits =>
      'Nessun limite di quota configurato: aggiungine uno per monitorare l\'utilizzo rispetto a un tetto.';

  @override
  String obsQuotaRemoveSemantic(String title) {
    return 'Rimuovi il limite $title';
  }

  @override
  String obsQuotaResetDetail(String duration, String status) {
    return 'Si azzera tra $duration · $status';
  }

  @override
  String get obsQuotaUsageWindows => 'Finestre di utilizzo';

  @override
  String get obsQuotaUsageWindowsSubtitle =>
      'Utilizzo osservato su tutti i provider, senza tetto applicato.';

  @override
  String get obsQuotaNoUsage => 'Nessun utilizzo registrato finora.';

  @override
  String get obsQuotaTokensUsed => 'Token utilizzati';

  @override
  String get obsQuotaRequests => 'Richieste';

  @override
  String get obsQuotaUnitTokens => 'token';

  @override
  String get obsQuotaUnitRequests => 'richieste';

  @override
  String get obsQuotaUnitCost => 'costo';

  @override
  String get obsQuotaAddLimitTitle => 'Aggiungi limite di quota';

  @override
  String get obsQuotaProviderLabel => 'Provider';

  @override
  String get obsQuotaWindowLabel => 'Finestra';

  @override
  String get obsQuotaUnitLabel => 'Unità';

  @override
  String obsQuotaLimitLabel(String unit) {
    return 'Limite ($unit)';
  }

  @override
  String get obsQuotaCentsHint => 'In centesimi statunitensi (500 = 5,00 \$).';

  @override
  String get obsQuotaStatusOk => 'Ok';

  @override
  String get obsQuotaStatusWarning => 'Avviso';

  @override
  String get obsQuotaStatusExhausted => 'Esaurito';

  @override
  String get obsQuotaStatusUnknown => 'Sconosciuto';

  @override
  String get obsGoalNoActiveTitle => 'Nessun obiettivo attivo';

  @override
  String get obsGoalNoActiveBody =>
      'Imposta un obiettivo per dare agli agenti uno scopo e un budget di token opzionale. Man mano che le esecuzioni si completano, il budget si riempie e gli agenti vengono invitati a concludere quando è quasi esaurito.';

  @override
  String get obsGoalSetGoal => 'Imposta un obiettivo';

  @override
  String get obsGoalTokenBudget => 'Budget di token';

  @override
  String obsGoalTokensLeft(String tokens) {
    return '$tokens rimanenti';
  }

  @override
  String obsGoalTokensUsedNoBudget(String tokens) {
    return '$tokens (nessun budget impostato)';
  }

  @override
  String get obsGoalTokensUsed => 'Token utilizzati';

  @override
  String get obsGoalElapsed => 'Trascorso';

  @override
  String get obsGoalWrapUp => 'Concludi';

  @override
  String get obsGoalClear => 'Cancella obiettivo';

  @override
  String get obsGoalFallbackTitle => 'Obiettivo';

  @override
  String get obsGoalSubtitle => 'Budget della modalità obiettivo';

  @override
  String get obsGoalStatusActive => 'Attivo';

  @override
  String get obsGoalStatusPaused => 'In pausa';

  @override
  String get obsGoalStatusBudgetLimited => 'Budget limitato';

  @override
  String get obsGoalStatusComplete => 'Completato';

  @override
  String get obsGoalStatusDropped => 'Abbandonato';

  @override
  String get obsGoalObjectiveLabel => 'Obiettivo';

  @override
  String get obsGoalBudgetLabel => 'Budget di token (opzionale)';

  @override
  String get obsGoalSetAction => 'Imposta obiettivo';

  @override
  String get obsBenchmarkPassAt1 => 'pass@1';

  @override
  String get obsBenchmarkSuccessPct => 'Successo %';

  @override
  String get obsBenchmarkPassed => 'Superate';

  @override
  String get obsBenchmarkFailed => 'Fallite';

  @override
  String get obsBenchmarkErrors => 'Errori';

  @override
  String get obsBenchmarkSpend => 'Spesa';

  @override
  String get obsBenchmarkCostPerTask => 'Costo / attività';

  @override
  String get obsBenchmarkTrials => 'Prove';

  @override
  String get obsBenchmarkNoTrials => 'Nessuna esecuzione da valutare finora.';

  @override
  String obsBenchmarkAndMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'e altre $count',
      one: 'e 1 altra',
    );
    return '$_temp0';
  }

  @override
  String get obsBenchmarkTrialPass => 'Superata';

  @override
  String get obsBenchmarkTrialFail => 'Fallita';

  @override
  String get obsBenchmarkTrialError => 'Errore';

  @override
  String get obsBenchmarkTrialRunning => 'In corso';

  @override
  String get obsBenchmarkReward => 'Ricompensa';

  @override
  String get obsBenchmarkReport => 'Report';

  @override
  String get obsBenchmarkCopyMarkdown => 'Copia markdown';

  @override
  String get obsBenchmarkCopied => 'Report copiato negli appunti';

  @override
  String get obsBehaviorCaption =>
      'Questi sono segnali di frustrazione estratti dai tuoi messaggi: una lettura della salute della conversazione, non un voto per gli agenti. Calcolato in locale; nulla lascia questo dispositivo.';

  @override
  String get obsBehaviorMessagesAnalyzed => 'Messaggi analizzati';

  @override
  String get obsBehaviorTotalSignals => 'Segnali totali';

  @override
  String get obsBehaviorYelling => 'Urla';

  @override
  String get obsBehaviorProfanity => 'Volgarità';

  @override
  String get obsBehaviorAnguish => 'Angoscia';

  @override
  String get obsBehaviorNegation => 'Negazione';

  @override
  String get obsBehaviorRepetition => 'Ripetizione';

  @override
  String get obsBehaviorBlame => 'Biasimo';

  @override
  String get obsBehaviorConversationsTitle => 'Conversazioni più frustrate';

  @override
  String get obsBehaviorConversationsSubtitle =>
      'Ordinate per densità di segnali nei tuoi messaggi.';

  @override
  String get obsBehaviorNoSignals =>
      'Nessun segnale di frustrazione rilevato: tutto liscio.';

  @override
  String obsBehaviorMessagesCount(String count) {
    return '$count messaggi analizzati';
  }

  @override
  String obsBehaviorSignalsCount(String count) {
    return '$count segnali';
  }

  @override
  String get obsAgentStatusIdle => 'Inattivo';

  @override
  String get obsAgentKindSub => 'Subagente';

  @override
  String get noChecksOnCommit => 'Nessun check eseguito su questo commit.';

  @override
  String checksSummaryRunning(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'In esecuzione — $count job',
      one: 'In esecuzione — 1 job',
    );
    return '$_temp0';
  }

  @override
  String checksSummarySuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tutti i check sono passati — $count job',
      one: 'Tutti i check sono passati — 1 job',
    );
    return '$_temp0';
  }

  @override
  String checksSummaryNeutral(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Completato — $count job',
      one: 'Completato — 1 job',
    );
    return '$_temp0';
  }

  @override
  String checksSummaryFailure(int failed, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$total job',
      one: '1 job',
    );
    return '$failed di $_temp0 non riusciti';
  }

  @override
  String graphJobsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count job',
      one: '1 job',
    );
    return '$_temp0';
  }

  @override
  String matrixJobLabel(String jobId) {
    return 'Matrice: $jobId';
  }

  @override
  String get jobLogsPending => 'I log appariranno qui al termine del job.';

  @override
  String get jobLogsUnavailable => 'I log non sono disponibili per questo job.';

  @override
  String get noLogsForStep => 'Nessun log catturato per questo passaggio.';

  @override
  String get jobLogsTruncated =>
      'Log troncato — viene mostrato l\'output più recente.';

  @override
  String get fullLog => 'Log completo';

  @override
  String get copyLogs => 'Copia log';

  @override
  String get resizeGraph => 'Trascina per ridimensionare il grafo';

  @override
  String workflowRunStartedAgo(String time) {
    return 'Avviato $time';
  }

  @override
  String workflowRunCompletedAgo(String time) {
    return 'Completato $time';
  }

  @override
  String get chatBridgesTitle => 'Ponti di chat';

  @override
  String chatProviderDescription(String provider, String command) {
    return 'Menziona il bot in $provider per affidare qualcosa a un agente, o crea bozze di ticket con $command.';
  }

  @override
  String chatConnectProvider(String provider) {
    return 'Connetti $provider';
  }

  @override
  String get chatDisconnectProvider => 'Disconnetti';

  @override
  String chatConnectedTo(String botName, String teamName) {
    return '$botName in $teamName';
  }

  @override
  String get chatStateLive => 'In linea';

  @override
  String get chatStateConnecting => 'Connessione…';

  @override
  String get chatStateError => 'Errore di connessione';

  @override
  String get chatNotConnected => 'Non connesso';

  @override
  String chatStreamingUnavailable(String provider) {
    return 'Lo streaming in tempo reale è disattivato per questa app $provider: le risposte arrivano in un unico messaggio.';
  }

  @override
  String chatAdminOnly(String provider) {
    return 'Solo un amministratore può connettere $provider per questo spazio di lavoro.';
  }

  @override
  String chatConnectHint(String provider) {
    return 'Crea un\'app $provider, poi incolla qui le sue credenziali. Control Center si connette verso $provider, quindi questo server non ha bisogno di alcun indirizzo pubblico.';
  }

  @override
  String chatOpenConsole(String provider) {
    return 'Apri la console $provider';
  }

  @override
  String get chatOpenSetupGuide => 'Guida alla configurazione';

  @override
  String get chatFieldBotToken => 'Token del bot';

  @override
  String get chatFieldAppToken => 'Token a livello di app';

  @override
  String get chatFieldConfigRefreshToken => 'Token di configurazione dell\'app';

  @override
  String chatFieldOptional(String label) {
    return '$label (facoltativo)';
  }

  @override
  String chatLinkMyAccount(String provider) {
    return 'Collega il mio account $provider';
  }

  @override
  String chatLinkMyAccountDescription(String provider) {
    return 'Collega il tuo account $provider così i messaggi che invii lì sono attribuiti a te.';
  }

  @override
  String chatLinkedAs(String externalUserId) {
    return 'Collegato a $externalUserId';
  }

  @override
  String chatLinkCodeTitle(String provider) {
    return 'Collega il tuo account $provider';
  }

  @override
  String chatLinkCodeInstruction(String provider) {
    return 'Invia questo codice al bot di $provider in un messaggio diretto. Funziona una volta sola e scade tra 15 minuti.';
  }

  @override
  String chatLinkCodeLinked(String provider) {
    return 'Il tuo account $provider è ora collegato: i messaggi che invii lì sono attribuiti a te.';
  }

  @override
  String get chatLinkedAccounts => 'Account collegati';

  @override
  String chatNoLinkedAccounts(String provider) {
    return 'Nessuno ha ancora collegato il proprio account $provider.';
  }

  @override
  String chatLinkedMemberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count account collegati',
      one: '1 account collegato',
    );
    return '$_temp0';
  }

  @override
  String chatLinkMethodEmail(String externalUserId) {
    return '$externalUserId · abbinato via e-mail';
  }

  @override
  String chatLinkMethodCode(String externalUserId) {
    return '$externalUserId · collegato con un codice';
  }

  @override
  String get chatUnlink => 'Scollega';

  @override
  String get chatCustomizeBot => 'Personalizza il bot';

  @override
  String get chatCustomizeBotDescription =>
      'Rinomina il bot, cambia ciò che dice di sé o rinomina il comando.';

  @override
  String get chatCustomizeBotUnavailable =>
      'Control Center ha bisogno di un token di configurazione dell\'app per modificare il bot. Riconnettiti includendone uno.';

  @override
  String chatCreateAppTitle(String provider) {
    return 'Crea l\'app $provider';
  }

  @override
  String chatCreateAppHint(String provider) {
    return 'Control Center può creare l\'app $provider per te, con i permessi e gli eventi giusti già impostati. Finirai in $provider, poi incollerai qui le credenziali.';
  }

  @override
  String get chatCreateApp => 'Crea l\'app';

  @override
  String get chatCreateAppCta => 'Crea l\'app per me';

  @override
  String get chatAppNameLabel => 'Nome dell\'app';

  @override
  String get chatBotDisplayNameLabel =>
      'Nome del bot (ciò che si digita dopo @)';

  @override
  String get chatDescriptionLabel => 'Descrizione breve';

  @override
  String get chatAgentDescriptionLabel => 'Ciò che il bot dice di saper fare';

  @override
  String get chatCommandLabel => 'Comando';

  @override
  String get chatDirectMessages => 'Messaggi diretti';

  @override
  String chatDirectMessagesHint(String provider) {
    return 'Permette di parlare col bot in un messaggio diretto. Può richiedere un piano $provider a pagamento.';
  }

  @override
  String chatAppCreated(String provider, String appId) {
    return '$provider ha creato l\'app $appId.';
  }

  @override
  String chatRemainingSteps(String provider) {
    return 'Restano alcuni passaggi, e solo $provider può farli:';
  }

  @override
  String get chatStepAppToken => 'Genera un token a livello di app';

  @override
  String get chatStepInstall => 'Installa l\'app';

  @override
  String get chatOpenAppSettings => 'Apri le impostazioni dell\'app';

  @override
  String get chatContinueToCredentials => 'Incolla le credenziali';

  @override
  String chatBotUpdated(String provider) {
    return 'Bot aggiornato in $provider.';
  }

  @override
  String chatScopesChangedReinstall(String provider) {
    return '$provider ha modificato i permessi dell\'app. Reinstallala perché abbiano effetto.';
  }

  @override
  String get chatReinstallApp => 'Reinstalla l\'app';

  @override
  String chatIconNotEditable(String provider) {
    return 'L\'icona del bot si può cambiare solo nelle impostazioni app di $provider.';
  }

  @override
  String chatCreateAppLinkHint(String provider) {
    return 'Puoi anche crearla tu in $provider, senza token. Le impostazioni qui sopra viaggiano con il link.';
  }

  @override
  String chatCreateAppWithLink(String provider) {
    return 'Crea in $provider';
  }

  @override
  String chatSetupLinkBody(String provider) {
    return '$provider si è aperto nel browser con questa configurazione precompilata. Crea l\'app lì, completa questi passaggi e torna con i token.';
  }

  @override
  String chatSetupLinkNotManageable(String provider) {
    return '$provider non comunica quale app ha creato, quindi personalizzare il bot da qui richiederà più tardi un token di configurazione dell\'app.';
  }

  @override
  String get chatStepCreateApp =>
      'Crea l\'app dalla configurazione precompilata';

  @override
  String chatStepCreateAppHint(String provider) {
    return 'Scegli uno spazio di lavoro in $provider e conferma.';
  }

  @override
  String get chatStepAppTokenHint =>
      'Basic information → app-level tokens, con l\'ambito connections:write.';

  @override
  String get chatStepInstallHint =>
      'Install app → copia il token OAuth dell\'utente bot.';

  @override
  String get aboutAppVersion => 'Versione dell\'app';

  @override
  String get aboutServerVersion => 'Server connesso';

  @override
  String get aboutRpcCatalog => 'Catalogo RPC';

  @override
  String get aboutServerUnknown => 'Non segnalato';

  @override
  String get serverStaleTitle =>
      'Il server integrato è precedente a questa app';

  @override
  String serverStaleBody(String serverVersion, String appVersion) {
    return 'Il cc_server in esecuzione è $serverVersion mentre questa app è $appVersion. Riavvia l\'app affinché usi l\'ultima versione del server integrato.';
  }

  @override
  String get serverStaleRemoteTitle =>
      'Il server connesso è precedente a questa app';

  @override
  String serverStaleRemoteBody(String serverVersion, String appVersion) {
    return 'Il cc_server connesso è $serverVersion mentre questa app è $appVersion. Aggiorna il server e riavvia il suo processo cc_server.';
  }

  @override
  String get updateCheckButton => 'Cerca aggiornamenti';

  @override
  String get updateChecking => 'Ricerca aggiornamenti…';

  @override
  String get updateUpToDate => 'È tutto aggiornato';

  @override
  String get updateDeferredBusy =>
      'Un aggiornamento è pronto ma è in corso la registrazione di una riunione: verrà proposto al termine.';

  @override
  String get updateOpenedReleasesPage =>
      'Pagina delle versioni aperta nel browser.';

  @override
  String get updateCheckFailed => 'Ricerca aggiornamenti non riuscita';

  @override
  String updateAvailableVersion(String version) {
    return 'La versione $version è disponibile.';
  }

  @override
  String get updateBannerTitle =>
      'È disponibile una nuova versione di Control Center';

  @override
  String get updateBannerRefresh => 'Aggiorna';

  @override
  String get updateBlockedRecording =>
      'L\'aggiornamento è in pausa durante la registrazione di una riunione; la pagina si ricaricherà al termine.';

  @override
  String get settingsScopeYou => 'Tu';

  @override
  String get settingsScopeWorkspace => 'Spazio di lavoro';

  @override
  String get settingsScopeServer => 'Server';

  @override
  String get settingsProfile => 'Profilo e identità';

  @override
  String get settingsYourDevices => 'I tuoi dispositivi';

  @override
  String get settingsWorkspaceGeneral => 'Generale';

  @override
  String get settingsServerConnection => 'Connessione e stato';

  @override
  String get settingsModelProviders => 'Fornitori di modelli';

  @override
  String get settingsVoiceModels => 'Modelli vocali e per riunioni';

  @override
  String get settingsDiagnostics => 'Diagnostica e privacy';

  @override
  String get settingsAbout => 'Informazioni';

  @override
  String get settingsProfileDescription =>
      'Il tuo nome, la tua e-mail e la tua identità git in questo spazio di lavoro. Cambiare spazio di lavoro cambia questa sovrapposizione; il tuo nome utente, il tuo accesso e i tuoi dispositivi restano sul tuo account in Tu → Profilo.';

  @override
  String get settingsServerConnectionDescription =>
      'Il server a cui si connette questo client e come questo server viene condiviso (mDNS, tunnel, relay).';

  @override
  String get settingsAboutDescription =>
      'Identità della build e aggiornamenti.';

  @override
  String get settingsDiagnosticsDescription =>
      'Isolamento, indicizzazione, sincronizzazione, log e segnalazione errori di questa installazione.';

  @override
  String get settingsWorkspaceGeneralDescription =>
      'Policy e convenzioni condivise da tutti in questo spazio di lavoro.';

  @override
  String get settingsWorkspaceMeetingsDescription =>
      'Modelli di note e voci salvate per le riunioni di questo spazio di lavoro.';

  @override
  String get settingsWorkspacePolicyLabel => 'Criteri dello spazio di lavoro';

  @override
  String get settingsWorkspacePolicyDescription =>
      'Si applica a ogni membro e ogni agente di questo spazio di lavoro.';

  @override
  String get settingsSecretGlobsLabel => 'Percorsi segreti esclusi';

  @override
  String get settingsSecretGlobsHelp =>
      'Un pattern per riga. Questi percorsi sono nascosti a lettori e ospiti sulle superfici di codice, oltre ai valori predefiniti.';

  @override
  String get settingsReviewConcurrencyLabel => 'Revisori in parallelo';

  @override
  String get settingsReviewConcurrencyHelp =>
      'Quanti revisori vengono avviati in parallelo quando non è indicato un numero esplicito.';

  @override
  String get settingsReviewLevelLabel => 'Livello di revisione';

  @override
  String get settingsReviewLevelHelp =>
      'Quanto va in profondità la revisione con IA e quanto di ciò che trova viene messo in evidenza. Nulla viene scartato: un livello più leggero raggruppa i rilievi minori invece di eliminarli.';

  @override
  String get reviewLevelLight => 'Leggera';

  @override
  String get reviewLevelBalanced => 'Bilanciata';

  @override
  String get reviewLevelThorough => 'Approfondita';

  @override
  String get reviewLevelLightHint =>
      'Un solo revisore. Viene messo in evidenza solo ciò che conta davvero.';

  @override
  String get reviewLevelBalancedHint =>
      'Tre revisori: qualità, architettura e implementazione.';

  @override
  String get reviewLevelThoroughHint =>
      'Aggiunge gli specialisti di sicurezza e prestazioni e segnala tutto ciò che trova.';

  @override
  String get askAiReviewAtLevel => 'Revisiona con un altro livello';

  @override
  String get reviewFindingResolve => 'Risolto';

  @override
  String get reviewFindingResolveHint =>
      'Segna questo rilievo come risolto. Smette di pesare sulla revisione.';

  @override
  String reviewConfirmerLabel(int number) {
    return 'Revisore $number';
  }

  @override
  String get reviewFindingDismiss => 'Scarta';

  @override
  String get reviewFindingDismissHint =>
      'Non è un vero problema. I revisori smetteranno di segnalare questo schema.';

  @override
  String get reviewFindingReopen => 'Riapri';

  @override
  String get reviewFindingStatusUndoLabel => 'Stato del rilievo';

  @override
  String get reviewFindingDismissTitle => 'Scarta questo rilievo';

  @override
  String get reviewFindingDismissReasonHint =>
      'Perché non si applica? I revisori lo leggeranno.';

  @override
  String reviewFindingStatusFailed(String error) {
    return 'Impossibile aggiornare il rilievo: $error';
  }

  @override
  String get reviewStaleTitle => 'Questa revisione non è aggiornata';

  @override
  String get reviewStaleBody =>
      'La pull request è cambiata dopo questa revisione. I rilievi potrebbero riguardare codice che non esiste più.';

  @override
  String reviewStaleReviewedAt(String sha) {
    return 'Revisionato al commit $sha';
  }

  @override
  String get reviewStaleRerun => 'Rivedi di nuovo';

  @override
  String reviewStaleNotificationTitle(int prNumber) {
    return 'Revisione non aggiornata su #$prNumber';
  }

  @override
  String reviewStaleNotificationBody(String title) {
    return '$title ha nuovi commit dall\'ultima revisione.';
  }

  @override
  String get reviewCategorySecurity => 'Sicurezza';

  @override
  String get reviewCategoryStability => 'Stabilità';

  @override
  String get reviewCategoryDataIntegrity => 'Integrità dei dati';

  @override
  String get reviewCategoryCorrectness => 'Correttezza';

  @override
  String get reviewCategoryPerformance => 'Prestazioni';

  @override
  String get reviewCategoryMaintainability => 'Manutenibilità';

  @override
  String get reviewEffortQuickWin => 'Intervento rapido';

  @override
  String get reviewEffortModerate => 'Moderato';

  @override
  String get reviewEffortHeavyLift => 'Intervento oneroso';

  @override
  String get reviewProposedFix => 'Correzione proposta';

  @override
  String get reviewAiAgentPrompt => 'Istruzione per agenti IA';

  @override
  String get reviewCopyAiPrompt => 'Copia istruzione';

  @override
  String get settingsWorkspaceAdminOnly =>
      'Solo gli amministratori dello spazio di lavoro possono modificarli.';

  @override
  String get settingsModelsTitle => 'Modelli';

  @override
  String get settingsModelsDescription =>
      'Il modello e lo sforzo che un’esecuzione usa quando nulla ne indica uno, e il modello usato per le attività brevi.';

  @override
  String get settingsModelsDefaultTitle => 'Modello predefinito';

  @override
  String get settingsModelsDefaultDescription =>
      'Conversazioni, nodi della pipeline e pianificazioni che non indicano un modello usano questo. Una conversazione può cambiarlo in qualsiasi momento.';

  @override
  String get settingsModelsDefaultUnset => 'Non impostato';

  @override
  String get settingsModelsDefaultMissing =>
      'Senza un predefinito, un’esecuzione che non indica un modello viene rifiutata finché qualcuno non ne sceglie uno.';

  @override
  String get settingsModelsSmallTaskTitle => 'Modello per le attività brevi';

  @override
  String get settingsModelsSmallTaskDescription =>
      'Titoli, riepiloghi e altre attività brevi usano questo modello. Automatico sceglie un modello veloce dal provider del modello predefinito.';

  @override
  String get settingsModelsSmallTaskAutomatic => 'Automatico';

  @override
  String get workspaceBudgetTitle => 'Budget mensile';

  @override
  String get workspaceBudgetDescription =>
      'La spesa massima che le esecuzioni di questo spazio di lavoro possono costare in un mese di calendario, calcolata in UTC.';

  @override
  String workspaceBudgetSpentOf(String spent, String limit, int percent) {
    return '$spent spesi di $limit questo mese ($percent%)';
  }

  @override
  String workspaceBudgetSpentNoLimit(String spent) {
    return '$spent spesi questo mese. Nessun limite impostato.';
  }

  @override
  String get workspaceBudgetLimitLabel => 'Limite mensile';

  @override
  String workspaceBudgetLimitInvalid(String max) {
    return 'Inserisci un importo superiore a zero, fino a $max.';
  }

  @override
  String get workspaceBudgetSave => 'Salva limite';

  @override
  String get workspaceBudgetRemove => 'Rimuovi limite';

  @override
  String get workspaceBudgetHardStopTitle =>
      'Trattieni le esecuzioni senza supervisione al limite';

  @override
  String get workspaceBudgetHardStopDescription =>
      'Quando la spesa del mese raggiunge il limite, le esecuzioni che partono senza che qualcuno digiti nulla (pianificazioni, obiettivi, risposte alle pull request, report delle conversazioni figlie) restano in attesa fino a 7 giorni per un limite più alto o il mese successivo, e gli agenti non possono avviare conversazioni figlie. Le esecuzioni già in corso terminano, e un messaggio inviato da una persona avvia comunque un\'esecuzione. Quando è disattivato, raggiungere il limite registra solo un avviso.';

  @override
  String get workspaceBudgetBlockedTitle =>
      'Il limite mensile è stato raggiunto';

  @override
  String get workspaceBudgetBlockedBody =>
      'Le esecuzioni automatiche sono in attesa e gli agenti non possono avviare conversazioni figlie. Alza o rimuovi il limite per sbloccarle, oppure attendi il mese successivo.';

  @override
  String get chatMyAccountsTitle => 'Account di chat collegati';

  @override
  String get settingsServerSso => 'Accesso single sign-on';

  @override
  String get settingsServerSsoDescription =>
      'Accesso SAML e OpenID Connect con provisioning degli utenti';

  @override
  String get ssoProviderSaml => 'SAML';

  @override
  String get ssoProviderOidc => 'OpenID Connect';

  @override
  String get ssoEnabledDescription =>
      'Gli utenti possono accedere con questo provider';

  @override
  String get ssoEnabledDescriptionOn =>
      'L\'accesso è attivo per questo provider';

  @override
  String get ssoIdpMetadataLabel => 'XML dei metadati dell\'IdP';

  @override
  String get ssoIdpMetadataHint => 'incolla l\'XML EntityDescriptor dell\'IdP';

  @override
  String get ssoEmailAttributeLabel => 'Attributo email';

  @override
  String get ssoDisplayNameAttributeLabel => 'Attributo nome visualizzato';

  @override
  String get ssoGroupsAttributeLabel => 'Attributo gruppi';

  @override
  String get ssoIssuerLabel => 'URL dell\'emittente';

  @override
  String get ssoClientIdLabel => 'ID client';

  @override
  String get ssoGroupsClaimLabel => 'Claim dei gruppi';

  @override
  String get ssoAutoMemberLabel =>
      'Aggiungi gli utenti a ogni workspace al primo accesso';

  @override
  String get ssoAutoMemberDescription =>
      'Disattiva per richiedere un invito per ogni workspace';

  @override
  String get ssoAllowJitLabel =>
      'Esegui il provisioning degli utenti sconosciuti al primo accesso';

  @override
  String get ssoAllowJitDescription =>
      'Disattiva per rifiutare gli utenti senza account esistente';

  @override
  String get ssoAllowIdpInitiatedLabel => 'Accetta accessi avviati dall\'IdP';

  @override
  String get ssoAllowIdpInitiatedDescription =>
      'Solo per portali IdP che avviano le app direttamente';

  @override
  String get ssoWantResponseSignedLabel => 'Richiedi busta di risposta firmata';

  @override
  String get ssoWantResponseSignedDescription =>
      'Le firme delle asserzioni sono sempre obbligatorie';

  @override
  String get ssoTestConnectionButton => 'Testa connessione';

  @override
  String get ssoTestConnectionOk => 'La connessione funziona:';

  @override
  String get ssoCopySpMetadata => 'Copia metadati SP';

  @override
  String get ssoCopySpMetadataDone => 'Metadati SP copiati negli appunti';

  @override
  String get ssoSavedToast => 'Impostazioni single sign-on salvate';

  @override
  String get ssoUnavailable =>
      'Questo server non espone le impostazioni single sign-on. Aggiorna il binario del server e riprova.';

  @override
  String get ssoScimCardTitle => 'Provisioning utenti (SCIM)';

  @override
  String get ssoScimDescription =>
      'Punta il connettore SCIM del tuo provider di identità all\'endpoint qui sotto con un token bearer. Il deprovisioning revoca sessioni e accessi ai workspace in pochi secondi. Il server deve essere raggiungibile dall\'IdP (tunnel o URL pubblica).';

  @override
  String get ssoScimEndpoint => 'Endpoint SCIM';

  @override
  String get ssoScimEndpointUnknownOrigin =>
      'Imposta prima l\'URL pubblica del server o attiva un tunnel';

  @override
  String get ssoScimRegenerate => 'Rigenera token';

  @override
  String get ssoScimRegenerateConfirm =>
      'Generare un nuovo token bearer SCIM? Il token precedente smetterà subito di funzionare.';

  @override
  String get ssoScimTokenTitle => 'Token bearer';

  @override
  String get ssoScimTokenPresent => 'Un token è configurato';

  @override
  String get ssoScimTokenAbsent => 'Nessun token: genera uno per attivare SCIM';

  @override
  String get ssoScimTokenOnce => 'Token SCIM (mostrato una volta)';

  @override
  String ssoSignInWith(String provider) {
    return 'Accedi con $provider';
  }

  @override
  String get ssoOpensBrowser => 'Apre il browser per completare l\'accesso';

  @override
  String get ssoWaitingForBrowser =>
      'In attesa che il browser completi l\'accesso…';

  @override
  String get ssoBrowserOpenFailed =>
      'Impossibile aprire il browser per l\'accesso single sign-on';

  @override
  String get ssoUseManualPairing =>
      'Accedi con un codice invito o una chiave di abbinamento';

  @override
  String get ssoHideManualPairing => 'Nascondi l\'abbinamento manuale';

  @override
  String get ssoClientIdHint =>
      'Client pubblico (PKCE) — nessun secret necessario';

  @override
  String get ssoClientSecretLabel => 'Segreto client (opzionale)';

  @override
  String get ssoClientSecretHintUnset =>
      'Necessario solo per client IdP confidenziali';

  @override
  String get ssoClientSecretHintSet =>
      'Un segreto è salvato — lascia vuoto per mantenerlo';

  @override
  String get ssoPairingToggle =>
      'Consenti l\'abbinamento manuale (codici invito e chiavi di abbinamento)';

  @override
  String get ssoPairingToggleDescription =>
      'Disattiva per riservare l\'accesso al single sign-on — i nuovi dispositivi arrivano tramite login SSO; quelli esistenti continuano a funzionare';

  @override
  String get ssoPairConfirmTitle => 'Connettersi al server?';

  @override
  String ssoPairConfirmBody(String server) {
    return 'È arrivata una credenziale di accesso per $server, ma nessun accesso è stato avviato da questa app. Connettersi a questo server?';
  }

  @override
  String get ssoPairConfirmConnect => 'Connetti';

  @override
  String get ssoPairConfirmCancel => 'Ignora';

  @override
  String get forgeConnections => 'Hosting del codice';

  @override
  String get connect => 'Connetti';

  @override
  String get disconnect => 'Disconnetti';

  @override
  String get notConnected => 'Non connesso';

  @override
  String get checkingConnection => 'Verifica della connessione…';

  @override
  String forgeTokenTitle(String forge) {
    return 'Token $forge';
  }

  @override
  String get settingsAudio => 'Audio';

  @override
  String get settingsAudioDescription =>
      'Microfono, dettatura, rilevamento delle riunioni e uscita dei paesaggi sonori.';

  @override
  String get audioDevicesSection => 'Dispositivi audio';

  @override
  String get inputProfileSection => 'Profilo di input';

  @override
  String get inputProfileVoiceIsolation => 'Isolamento vocale';

  @override
  String get inputProfileVoiceIsolationHint =>
      'La tua voce in primo piano. Musica, video e altri suoni intorno a te vengono abbassati prima della trascrizione di dettature e riunioni.';

  @override
  String get inputProfileStudio => 'Studio';

  @override
  String get inputProfileStudioHint =>
      'Il microfono così com\'è, senza elaborazione. Per una stanza silenziosa o un microfono che pulisce già da sé il suono.';

  @override
  String get inputProfileCustom => 'Personalizzato';

  @override
  String get inputProfileCustomHint => 'Scegli tu l\'elaborazione.';

  @override
  String get inputProfileEchoCancellation => 'Cancellazione dell\'eco';

  @override
  String get inputProfileEchoCancellationHint =>
      'Toglie dal microfono ciò che questo computer riproduce, così un video o una chiamata non vengono trascritti come se fossi tu.';

  @override
  String get inputProfileNoiseSuppression => 'Soppressione del rumore';

  @override
  String get inputProfileNoiseSuppressionHint =>
      'Abbassa i suoni che non sono la tua voce prima della trascrizione.';

  @override
  String get voiceInputBehaviorSection => 'Dettatura e riunioni';

  @override
  String get audioOutputDeviceTitle => 'Dispositivo di uscita';

  @override
  String get audioOutputDefaultHint =>
      'Tutto l\'audio dell\'app viene riprodotto tramite l\'uscita predefinita di sistema.';

  @override
  String get audioOutputGone =>
      'Il dispositivo di uscita selezionato non è più collegato: viene usata l\'uscita predefinita di sistema finché non ne scegli un altro.';

  @override
  String get reviewHubIntroBody =>
      'Gli agenti analizzano il diff, mappano le aree modificate e raggiungono un verdetto consensuale.';

  @override
  String get reviewHubAlreadyRunning =>
      'Una revisione è già in corso per questa pull request';

  @override
  String reviewHubDeltaSummary(int resolved, int added, int open) {
    return 'Dall’ultima revisione: $resolved risolti · $added nuovi · $open ancora aperti';
  }

  @override
  String reviewHubDeltaPreviousSha(String sha) {
    return 'Revisionato in precedenza a $sha';
  }

  @override
  String reviewArtifactFixAll(int count) {
    return 'Invia $count rilievi all\'agente';
  }

  @override
  String reviewArtifactFixSelected(int count) {
    return 'Invia $count selezionati all\'agente';
  }

  @override
  String reviewArtifactCommentSelected(int count) {
    return 'Commenta $count selezionati';
  }

  @override
  String get webConnectStayConnected => 'Resta connesso su questo dispositivo';

  @override
  String get webConnectStayConnectedDetail =>
      'Resta connesso su questo dispositivo (salva la chiave in questo browser)';

  @override
  String failedToCreateWorkspace(String error) {
    return 'Creazione dello spazio di lavoro non riuscita: $error';
  }

  @override
  String committedRelative(String relative) {
    return 'commit effettuato $relative';
  }

  @override
  String get newConversation => 'Nuova conversazione';

  @override
  String get untitledConversation => 'Conversazione senza titolo';

  @override
  String get conversationTitleOptionalHint =>
      'Facoltativo: lascialo vuoto e il modello dei titoli la nomina automaticamente';

  @override
  String get contentSynthesizerUnavailable =>
      'L\'agente Content synthesizer manca o non ha un runner funzionante';

  @override
  String get conversationTitleGenerate => 'Genera';

  @override
  String get conversationTitleNoMessages =>
      'Invia prima un messaggio. Il titolo viene generato da quello.';

  @override
  String get conversationTitleGenerateFailed =>
      'Impossibile generare un titolo. Riprova.';

  @override
  String get startThread => 'Avvia discussione';

  @override
  String get deleteSpaceConfirm =>
      'Eliminare questo spazio? Tutti i messaggi saranno persi.';

  @override
  String threadTabTitle(String title) {
    return 'Discussione: $title';
  }

  @override
  String threadReplyCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count risposte',
      one: '1 risposta',
    );
    return '$_temp0';
  }

  @override
  String threadLastReply(String time) {
    return 'Ultima risposta $time';
  }

  @override
  String get signInAgain => 'Accedi di nuovo';

  @override
  String get forgeSignInBannerTitle =>
      'L\'hosting del codice non è collegato in questo workspace';

  @override
  String get forgeSignInBannerBody =>
      'Un accesso è scaduto o è stato revocato, oppure questo workspace usa una propria GitHub App. Pull request, revisioni e sincronizzazione dei repository sono in pausa finché non accedi.';

  @override
  String get forgeSignInBannerAction => 'Accedi';

  @override
  String get ticketing => 'Ticket';

  @override
  String get ticketingProviderHelp =>
      'Dove vivono i tuoi ticket. Locale li tiene in Control Center.';

  @override
  String providerComingSoon(String provider) {
    return '$provider (presto)';
  }

  @override
  String get ticketProviderLocal => 'Locale';

  @override
  String get providerApps => 'App del fornitore';

  @override
  String get providerAppsDescription =>
      'App che questo server ha registrato da sé presso ogni provider. Le persone accedono tramite queste app, e il lavoro in background come webhook, polling e sincronizzazione gira su di esse, mai sull\'accesso di una persona.';

  @override
  String get providerAppId => 'Id app';

  @override
  String get providerPrivateKey => 'Chiave privata';

  @override
  String get providerClientId => 'Id client';

  @override
  String get providerClientSecret => 'Segreto client';

  @override
  String get providerCallbackUrl => 'URL di callback';

  @override
  String get providerAppFullyConfigured =>
      'Il server può agire per conto proprio e le persone possono accedere.';

  @override
  String get providerAppServerOnly =>
      'Il server può agire per conto proprio. Aggiungi id e segreto client per consentire l\'accesso.';

  @override
  String get providerAppSignInOnly =>
      'Le persone possono accedere. Il lavoro in background usa le loro credenziali.';

  @override
  String providerAppInstalledOn(String accounts) {
    return 'Le credenziali funzionano. Installata su: $accounts';
  }

  @override
  String get couldNotOpenBrowser =>
      'Non è stato possibile aprire un browser. Copia il link e completa l\'accesso manualmente.';

  @override
  String get contextUsage => 'Utilizzo del contesto';

  @override
  String get contextUsageFull => 'pieno';

  @override
  String get contextUsageTokens => 'token';

  @override
  String get contextSeeMore => 'Vedi altro';

  @override
  String get contextSegmentSystemPrompt => 'Prompt di sistema';

  @override
  String get contextSegmentRules => 'Regole';

  @override
  String get contextSegmentSkills => 'Skill';

  @override
  String get contextSegmentToolDefinitions => 'Definizioni degli strumenti';

  @override
  String get contextSegmentMcpTools => 'MCP e strumenti dinamici';

  @override
  String get contextSegmentDeferredTools => 'Strumenti caricati su richiesta';

  @override
  String get contextSegmentSubagents => 'Conversazioni figlie';

  @override
  String get contextSegmentMemory => 'Memoria';

  @override
  String get contextSegmentConversation => 'Conversazione';

  @override
  String get contextSegmentRunner =>
      'Prompt del runner, strumenti e lavoro del turno';

  @override
  String get contextUsageMeasured =>
      'Riportato dall’ultima chiamata al modello';

  @override
  String get contextUsageEstimated =>
      'Stimato finché un’esecuzione non riporta l’utilizzo';

  @override
  String get contextExplorerTitle => 'Contesto';

  @override
  String get contextExplorerEverything => 'Tutto';

  @override
  String get contextExplorerSelectPart =>
      'Seleziona una parte per ispezionarne il contenuto';

  @override
  String get contextExplorerUnavailable =>
      'Ripartizione del contesto non disponibile';

  @override
  String get contextRetry => 'Riprova';

  @override
  String get settingsFieldOptional => 'Facoltativo';

  @override
  String get settingsFilterHint => 'Filtra questo elenco';

  @override
  String get settingsValueNotAvailable => 'Non ancora disponibile';

  @override
  String get settingsNoEntriesYet => 'Ancora niente qui';

  @override
  String get settingsChangedBadge => 'Modificato';

  @override
  String get ssoConnectionCardDescription =>
      'Scegli come le persone accedono a questo server, poi attiva quella connessione.';

  @override
  String get ssoUseSamlForSignIn => 'Usa SAML per l’accesso';

  @override
  String get ssoUseOidcForSignIn => 'Usa OpenID Connect per l’accesso';

  @override
  String get ssoSaveConnection => 'Salva connessione';

  @override
  String get ssoStateLive => 'Attivo';

  @override
  String get ssoStateConfiguredOff => 'Configurato, disattivato';

  @override
  String get ssoStateOnIncomplete => 'Attivo, incompleto';

  @override
  String get ssoStateActive => 'Attivo';

  @override
  String get ssoStateAllowed => 'Consentito';

  @override
  String get ssoStateNoToken => 'Nessun token';

  @override
  String get ssoSummaryDirectorySync => 'Sincronizzazione directory';

  @override
  String get ssoSummaryManualPairing => 'Abbinamento manuale';

  @override
  String get ssoNoMethodLiveNote =>
      'Nessun metodo di accesso è attivo. I nuovi dispositivi si collegano con un invito o una chiave di abbinamento finché non configuri una connessione e la attivi.';

  @override
  String get ssoMethodSamlBlurb =>
      'Per i provider di identità che parlano SAML 2.0, come Okta, Entra ID o Google Workspace.';

  @override
  String get ssoMethodOidcBlurb =>
      'Per i provider di identità che parlano OpenID Connect. Di solito il più semplice dei due da configurare.';

  @override
  String get ssoGroupIdentityProvider => 'Provider di identità';

  @override
  String get ssoGroupIdentityProviderSamlDescription =>
      'Da dove arrivano le asserzioni e come questo server le verifica.';

  @override
  String get ssoGroupIdentityProviderOidcDescription =>
      'Quale issuer questo server considera attendibile e il client con cui si autentica.';

  @override
  String get ssoSpEntityIdShortLabel => 'ID entità SP';

  @override
  String get ssoSpEntityIdDescription =>
      'Lascia vuoto per ricavarlo dall’URL del server.';

  @override
  String get ssoIssuerDescription =>
      'L’URL di base che serve il documento di discovery del provider.';

  @override
  String get ssoSecretStored => 'Salvato';

  @override
  String get ssoGroupHandoff =>
      'Ciò di cui il tuo provider di identità ha bisogno';

  @override
  String get ssoGroupHandoffDescription =>
      'Incolla questi valori nell’applicazione creata presso il tuo provider.';

  @override
  String get ssoOriginUnknownTitle =>
      'Questo server non conosce il proprio URL pubblico';

  @override
  String get ssoOriginUnknownBody =>
      'Gli URL di accesso e di callback derivano da esso, quindi il tuo provider non può raggiungere questo server finché non ne imposti uno. Aggiungi un URL pubblico o attiva un tunnel in Server → Connessione.';

  @override
  String get ssoAcsUrlLabel => 'URL dell’assertion consumer service (ACS)';

  @override
  String get ssoAcsUrlDescription =>
      'Dove il tuo provider invia l’asserzione firmata.';

  @override
  String get ssoSpEntityIdResolvedLabel => 'ID entità del service provider';

  @override
  String get ssoMetadataUrlLabel => 'URL dei metadati SP';

  @override
  String get ssoMetadataUrlDescription =>
      'I provider che importano i metadati possono recuperarli da qui.';

  @override
  String get ssoRedirectUriLabel => 'URI di reindirizzamento';

  @override
  String get ssoRedirectUriDescription =>
      'Aggiungila agli URI di reindirizzamento consentiti dell’applicazione del tuo provider.';

  @override
  String get ssoSignInUrlLabel => 'URL di accesso';

  @override
  String get ssoSignInUrlDescription =>
      'Indirizza qui le persone per avviare un accesso single sign-on.';

  @override
  String get ssoGroupAttributeMapping => 'Mappatura degli attributi';

  @override
  String get ssoGroupAttributeMappingDescription =>
      'Quale claim contiene ciascun campo. Mantieni i valori predefiniti a meno che il tuo provider non li rinomini.';

  @override
  String get ssoGroupAccess => 'Accesso e ruoli';

  @override
  String get ssoGroupAccessDescription =>
      'Cosa può fare chi accede correttamente.';

  @override
  String get ssoDefaultRoleShortLabel => 'Ruolo predefinito';

  @override
  String get ssoDefaultRoleDescription =>
      'Assegnato a chi non corrisponde a nessuna mappatura qui sotto.';

  @override
  String get ssoRoleMapShortLabel => 'Mappatura gruppo-ruolo';

  @override
  String get ssoRoleMapDescription =>
      'Vince il primo gruppo corrispondente. Il ruolo proprietario non può essere concesso in questo modo.';

  @override
  String get ssoRoleMapGroupHint => 'Nome del gruppo presso il tuo provider';

  @override
  String get ssoRoleMapAdd => 'Aggiungi mappatura';

  @override
  String get ssoRoleMapEmpty =>
      'Nessuna mappatura: tutti ricevono il ruolo predefinito.';

  @override
  String get ssoClockSkewShortLabel => 'Scarto di orologio';

  @override
  String get ssoClockSkewDescription =>
      'Secondi di tolleranza sui timestamp delle asserzioni. 90 va bene per quasi tutti i provider.';

  @override
  String get ssoScimGenerate => 'Genera token';

  @override
  String get ssoScimTokenOnceBody =>
      'Copiato negli appunti. Viene mostrato una sola volta e non può essere recuperato: incollalo subito nel tuo provider.';

  @override
  String get ssoPairingCardTitle => 'Abbinamento manuale';

  @override
  String get ssoPairingCardDescription =>
      'L’altra via d’accesso a questo server: codici di invito e chiavi di abbinamento, per i dispositivi che non passano dal single sign-on.';

  @override
  String settingsCountOfTotal(int count, int total) {
    return '$count di $total';
  }

  @override
  String get providersNoneConnectedNote =>
      'Nessun provider è connesso, quindi il runtime degli agenti integrato non ha su cosa girare. Aggiungi una chiave API o accedi a uno di quelli qui sotto.';

  @override
  String get providersFilterHint => 'Filtra i provider';

  @override
  String get providersNoneMatch => 'Nessun risultato per questo filtro';

  @override
  String get providerDeniedHereTitle => 'Negato in questo spazio di lavoro';

  @override
  String get providerDeniedHereBody =>
      'Gli agenti qui non possono usare questo provider, anche se è connesso. Gli altri spazi di lavoro non sono interessati.';

  @override
  String get providerNeedsSignIn => 'Accedi per usare questo provider';

  @override
  String get providerNeedsApiKey =>
      'Aggiungi una chiave API per usare questo provider';

  @override
  String get providerApiKeyLabel => 'Chiave API';

  @override
  String get providerGenerationDefaults => 'Valori predefiniti del provider';

  @override
  String get providerNoModelsYet =>
      'Nessun modello segnalato finora. Connetti il provider, poi sincronizza.';

  @override
  String get providerModelsFilterHint => 'Filtra i modelli';

  @override
  String get adaptersNoneReadyNote =>
      'Nessuna delle CLI dei runner a catalogo è stata trovata su questa macchina. Installane una, poi aggiorna.';

  @override
  String get adaptersFilterHint => 'Filtra i runner';

  @override
  String get adaptersLaunchGroup => 'Avvio';

  @override
  String get adaptersLaunchGroupDescription =>
      'Cosa riceve questo runner quando un agente lo avvia. Puoi impostarlo anche prima di installare la CLI.';

  @override
  String get adaptersEnvNone => 'Nessuna impostata';

  @override
  String adaptersEnvCount(int count) {
    return '$count impostate';
  }

  @override
  String get adapterArgumentsDescription =>
      'Aggiunti alla riga di comando del runner a ogni avvio.';

  @override
  String get settingsStateFailed => 'Errore';

  @override
  String get providerAppsGroupServer => 'Agire come server';

  @override
  String get providerAppsGroupServerDescription =>
      'Usato dagli spazi di lavoro che seguono le app di accesso di questo server. Uno spazio di lavoro con app proprie configura la propria App in Spazio di lavoro → Integrazioni.';

  @override
  String get providerAppsGroupPrConversations =>
      'Conversazioni sulle pull request';

  @override
  String get providerAppsGroupPrConversationsDescription =>
      'In che modo gli sviluppatori possono interagire con questo server su GitHub negli spazi di lavoro che lo seguono. Uno spazio di lavoro con app proprie ha un bot dedicato in Spazio di lavoro → Integrazioni. Funziona senza webhook né URL pubblico: il server esegue il polling.';

  @override
  String get providerAppBotLogin => 'Login del bot';

  @override
  String get providerAppBotLoginEmpty =>
      'Prova la connessione per risolvere il login del bot.';

  @override
  String get providerAppAskOnGitHub => 'Chiedere su GitHub';

  @override
  String get providerAppAskOnGitHubHint =>
      'Menziona il login del bot qui sopra in un commento alla pull request — il suffisso [bot] è facoltativo — per richiedere una revisione o fare una domanda, rispondi nei suoi thread di revisione, oppure aggiungi l\'etichetta `ai-review` per richiedere una revisione.';

  @override
  String get providerAppsGroupSignIn => 'Accesso delle persone';

  @override
  String get providerAppsGroupSignInDescription =>
      'Consente a ogni membro di collegare il proprio account e ottenere credenziali proprie.';

  @override
  String get providerAppCapActsAsServer => 'Agisce come server';

  @override
  String get providerAppCapSignsIn => 'Fa accedere le persone';

  @override
  String get portLabel => 'Porta';

  @override
  String get mcpBridgedToolsLabel => 'Strumenti';

  @override
  String get guardrailFamilyFiles => 'File';

  @override
  String get guardrailFamilyGit => 'Git e pull request';

  @override
  String get guardrailFamilyMachine => 'Macchina e rete';

  @override
  String get guardrailFamilyControl => 'Segreti e spazio di lavoro';

  @override
  String get guardrailScopeFieldLabel => 'Regole in modifica per';

  @override
  String get guardrailScopeFieldDescription =>
      'Un ambito più ristretto prevale su uno più ampio. Le regole impostate qui si applicano sopra ciò che è ereditato.';

  @override
  String get guardrailClearAllHere => 'Cancella tutto';

  @override
  String get guardrailFamilyCommands => 'Comandi';

  @override
  String get guardrailStandingApproval => 'Approvazione temporanea';

  @override
  String guardrailEntryAllow(String what) {
    return 'Consentito: $what';
  }

  @override
  String guardrailEntryPrompt(String what) {
    return 'Chiedi prima: $what';
  }

  @override
  String guardrailEntryDeny(String what) {
    return 'Negato: $what';
  }

  @override
  String guardrailCoversBranches(String patterns) {
    return 'rami $patterns';
  }

  @override
  String guardrailCoversPaths(String patterns) {
    return 'percorsi $patterns';
  }

  @override
  String guardrailCoversHosts(String patterns) {
    return 'host $patterns';
  }

  @override
  String guardrailCoversCommands(String patterns) {
    return 'comandi $patterns';
  }

  @override
  String guardrailCoversTools(String names) {
    return 'strumenti $names';
  }

  @override
  String guardrailCoversCommandPrefix(String prefix) {
    return 'comandi che iniziano con $prefix';
  }

  @override
  String guardrailCoversMaxCount(String count) {
    return 'al massimo $count alla volta';
  }

  @override
  String guardrailCoversMaxCents(String amount) {
    return 'al massimo $amount centesimi';
  }

  @override
  String get guardrailCoversEverything => 'ogni azione di questo tipo';

  @override
  String guardrailEntryGivenBy(String name) {
    return 'da $name';
  }

  @override
  String guardrailEntryEnds(String time) {
    return 'scade $time';
  }

  @override
  String get guardrailEntryNoEnd => 'finché non revocata';

  @override
  String guardrailRevokeEntry(String entry) {
    return 'Revoca: $entry';
  }

  @override
  String get guardrailRevokeFailed => 'Impossibile revocare. Riprova.';

  @override
  String get guardrailEntryInactive => 'senza effetto mentre è su Nega';

  @override
  String guardrailClassPartlyAllowed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Consentita in $count casi elencati sotto',
      one: 'Consentita in 1 caso elencato sotto',
    );
    return '$_temp0';
  }

  @override
  String guardrailStandingFromWorkspace(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count approvazioni temporanee per l\'intero spazio di lavoro si applicano anche qui.',
      one:
          '1 approvazione temporanea per l\'intero spazio di lavoro si applica anche qui.',
    );
    return '$_temp0';
  }

  @override
  String guardrailStandingInNarrowerScopes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count approvazioni temporanee sono impostate per singoli spazi o agenti. Scegli Spazio o Agente sopra per vederle.',
      one:
          '1 approvazione temporanea è impostata per un singolo spazio o agente. Scegli Spazio o Agente sopra per vederla.',
    );
    return '$_temp0';
  }

  @override
  String get sandboxingCardLabel => 'Sandbox';

  @override
  String get sandboxingCardDescription =>
      'Se il lavoro degli agenti gira isolato da questo host e cosa un agente isolato può ancora raggiungere.';

  @override
  String get sandboxBackendNoneActive => 'Host, nessun isolamento';

  @override
  String get sandboxSummaryHost => 'Host';

  @override
  String get sandboxGroupIsolation => 'Isolamento';

  @override
  String get sandboxGroupIsolationDescription =>
      'Dove avvengono realmente i processi e le scritture su file di un agente.';

  @override
  String get sandboxGroupAgentActions => 'Cosa possono fare gli agenti';

  @override
  String get sandboxGroupAgentActionsDescription =>
      'Se il push, l\'apertura di una pull request e l\'accesso alla rete sono consentiti, richiedono conferma o sono negati si stabilisce nelle autorizzazioni degli agenti.';

  @override
  String get sandboxBackendFieldDescription =>
      'La modalità automatica sceglie il più robusto supportato da questo host. Fissane uno per evitare che cambi da solo.';

  @override
  String get sandboxSummaryInForce => 'In vigore';

  @override
  String get rigsInstallHintLabel => 'Come installarlo';

  @override
  String get rigsStarting => 'Avvio';

  @override
  String get rigsResidentMemory => 'Memoria residente';

  @override
  String get notInstalledLabel => 'Non installato';

  @override
  String ssoOtherKindUnsaved(String method) {
    return '$method ha modifiche non salvate';
  }

  @override
  String get collapseComment => 'Comprimi commento';

  @override
  String get expandComment => 'Espandi commento';

  @override
  String get suggestedChange => 'Modifica suggerita';

  @override
  String get emptyComment => 'Commento vuoto';

  @override
  String repliesCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count risposte',
      one: '1 risposta',
    );
    return '$_temp0';
  }

  @override
  String diffFileUnresolvedConversations(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count conversazioni non risolte',
      one: '1 conversazione non risolta',
    );
    return '$_temp0';
  }

  @override
  String get pendingReview => 'Revisione in sospeso';

  @override
  String failedToResolveConversation(String error) {
    return 'Impossibile aggiornare la conversazione: $error';
  }

  @override
  String get addSingleComment => 'Aggiungi un solo commento';

  @override
  String get addToReview => 'Aggiungi alla revisione';

  @override
  String get startAReview => 'Avvia una revisione';

  @override
  String get commentModeAgent => 'Agente';

  @override
  String get commentModeComment => 'Commento';

  @override
  String get commentModeReview => 'Revisione';

  @override
  String get commentDestination => 'Destinazione del commento';

  @override
  String get commentHintAgent => 'Invia all\'agente...';

  @override
  String get commentHintReview => 'Aggiungi alla revisione...';

  @override
  String get reviewNeedsABody =>
      'Scrivi un riepilogo o aggiungi prima un commento in linea';

  @override
  String get reviewSubmitted => 'Revisione inviata';

  @override
  String get finishYourReview => 'Completa la tua revisione';

  @override
  String get commentVerdict => 'Commenta';

  @override
  String pendingCommentsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count commenti in sospeso',
      one: '1 commento in sospeso',
    );
    return '$_temp0';
  }

  @override
  String andNMore(int count) {
    return 'e altri $count';
  }

  @override
  String get queuedCommentHint =>
      'Questo commento verrà inviato quando invii la tua revisione.';

  @override
  String commentOnLinesRange(int start, int end) {
    return 'Righe da $start a $end';
  }

  @override
  String get claudeAccountsTitle => 'Account Claude Code';

  @override
  String get claudeAccountsDescription =>
      'Ogni account è un accesso a Claude Code separato. Le esecuzioni usano gli account collegati qui sotto, in quest\'ordine.';

  @override
  String get claudeAccountsEmpty => 'Ancora nessun account';

  @override
  String get claudeAccountAdd => 'Aggiungi account';

  @override
  String get claudeAccountSignIn => 'Accedi';

  @override
  String get claudeAccountSignInAgain => 'Accedi di nuovo';

  @override
  String get claudeAccountSignInHint =>
      'Esegui questo comando in un terminale sul server. Si apre un browser per completare l\'accesso e la credenziale viene scritta nella cartella di questo account.';

  @override
  String get claudeAccountSignedOut => 'Disconnesso';

  @override
  String get claudeAccountExpired => 'Accesso scaduto';

  @override
  String claudeAccountExpiredDetail(String when) {
    return 'L\'accesso è scaduto alle $when. Accedi di nuovo per usare questo account.';
  }

  @override
  String get claudeAccountMakeDefault => 'Imposta come predefinito';

  @override
  String get claudeAccountDefault => 'Predefinito';

  @override
  String claudeAccountRemoveConfirm(String label) {
    return 'Rimuovere $label?';
  }

  @override
  String get claudeAccountRemoveDetail =>
      'L\'account viene disconnesso e la sua cartella eliminata dal server. L\'accesso in sé non è interessato.';

  @override
  String claudeAccountStatusUnknown(String error) {
    return 'Impossibile verificare questo account: $error';
  }

  @override
  String claudeAccountUsedPercent(String percent) {
    return '$percent% usato';
  }

  @override
  String get accountPoolStrategy => 'Rotazione';

  @override
  String get accountPoolPinned => 'Fissa';

  @override
  String get accountPoolRoundRobin => 'A turno';

  @override
  String get accountPoolSerial => 'Uno alla volta';

  @override
  String get accountPoolPinnedHint =>
      'Iniziare sempre dal primo account. Gli altri restano come riserva in caso di errore.';

  @override
  String get accountPoolRoundRobinHint =>
      'Distribuire le esecuzioni tra gli account, passando al successivo a ogni invio.';

  @override
  String get accountPoolSerialHint =>
      'Esaurire il primo account prima di passare al successivo.';

  @override
  String get accountPoolMoveUp => 'Sposta su';

  @override
  String get accountPoolMoveDown => 'Sposta giù';

  @override
  String get accountPoolUsingAll =>
      'Nessun account collegato: vengono usati tutti, in quest\'ordine.';

  @override
  String accountPoolCoolingOff(String when) {
    return 'quota esaurita fino alle $when';
  }

  @override
  String get accountPoolSignedOut => 'disconnesso';

  @override
  String get accountPoolExpired => 'accesso scaduto';

  @override
  String accountPoolLoadFailed(String error) {
    return 'Impossibile caricare la rotazione: $error';
  }

  @override
  String get providerSignedInAccount => 'account connesso';

  @override
  String failedToPostReply(String error) {
    return 'Impossibile pubblicare la risposta: $error';
  }

  @override
  String failedToPostComment(String error) {
    return 'Impossibile pubblicare il commento: $error';
  }

  @override
  String commentOnLine(int line) {
    return 'Riga $line';
  }

  @override
  String get viewInDiff => 'Vedi nel diff';

  @override
  String get subscriptionUsagePreviousAccount => 'Account precedente';

  @override
  String get subscriptionUsageNextAccount => 'Account successivo';

  @override
  String inReplyTo(String path) {
    return 'In risposta a $path';
  }

  @override
  String get subscriptionUsageNoneReported =>
      'Nessun utilizzo segnalato per questo account.';

  @override
  String get subscriptionUsageCredits => 'Crediti';

  @override
  String get subscriptionUsageBalance => 'Saldo';

  @override
  String subscriptionUsageBalanceLeft(String amount) {
    return '$amount rimanenti';
  }

  @override
  String get reviewHubStaticRule => 'Regola statica';

  @override
  String get reviewHubStarted => 'Revisione avviata';

  @override
  String reviewHubStaticRuleTooltip(String rule) {
    return 'Trovato da una regola deterministica ($rule) su una riga aggiunta da questa pull request, non da un agente revisore.';
  }

  @override
  String get prReviewArtifactTab => 'Revisione PR';

  @override
  String get prReviewRunning => 'Revisione di questa pull request…';

  @override
  String get prReviewStarting => 'Avvio della revisione…';

  @override
  String get prReviewStartingBody =>
      'Preparazione del worktree di questa pull request. I revisori partono appena è pronto.';

  @override
  String get prReviewFailed => 'Revisione non riuscita.';

  @override
  String get prReviewRerunning => 'Nuova revisione…';

  @override
  String get prReviewNoOpenFindings => 'Nessun rilievo aperto';

  @override
  String prReviewOpenFindings(int count) {
    return '$count rilievi aperti';
  }

  @override
  String subscriptionUsageSpend(String used, String limit) {
    return '$used su $limit';
  }

  @override
  String reviewCommentsPosted(int posted, int skipped, int failed) {
    return '$posted commento/i pubblicato/i dal bot. $skipped ignorato/i (senza ancora al file), $failed non riuscito/i.';
  }

  @override
  String reviewFindingsOutOfDiff(int count, String files) {
    return '$count rilievo/i riguardano codice che questa pull request non modifica ($files). GitHub accetta commenti inline solo sul diff.';
  }

  @override
  String get reviewNoFindingsTitle => 'Ancora nessun rilievo';

  @override
  String get reviewNoFindingsHint =>
      'I rilievi compariranno qui man mano che gli agenti li pubblicano.';

  @override
  String reviewShowDismissed(int count) {
    return 'Mostra $count respinti';
  }

  @override
  String reviewHideDismissed(int count) {
    return 'Nascondi $count respinti';
  }

  @override
  String reviewDisagreementsDetected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count disaccordi tra revisori rilevati',
      one: '1 disaccordo tra revisori rilevato',
    );
    return '$_temp0';
  }

  @override
  String get reviewFilterKind => 'Tipo';

  @override
  String get reviewFilterStatus => 'Stato';

  @override
  String get reviewKindBug => 'Bug';

  @override
  String get reviewKindSuggestion => 'Suggerimento';

  @override
  String get reviewKindRecommendation => 'Raccomandazione';

  @override
  String get reviewKindQuestion => 'Domanda';

  @override
  String get reviewKindTicket => 'Ticket';

  @override
  String get spaceAllPrsMerged =>
      'Tutte le pull request in questo spazio sono state unite. Archiviare lo spazio?';

  @override
  String get spaceKeepAfterMerge => 'No, mantieni questo spazio';

  @override
  String get spaceKeepAfterMergeHint =>
      'Non ti verrà chiesto di nuovo per questo spazio.';

  @override
  String get archiveSpace => 'Archivia spazio';

  @override
  String get archivedSpaces => 'Spazi archiviati';

  @override
  String get archivedSpacesEmpty => 'Nessuno spazio archiviato';

  @override
  String get restoreSpace => 'Ripristina';

  @override
  String get archivedConversations => 'Conversazioni archiviate';

  @override
  String get archivedConversationsEmpty => 'Nessuna conversazione archiviata';

  @override
  String get restoreConversation => 'Ripristina';

  @override
  String archivedWhen(String time) {
    return 'Archiviato $time';
  }

  @override
  String get deleteSpacePermanently => 'Elimina definitivamente';

  @override
  String get renameSpace => 'Rinomina spazio';

  @override
  String get renameConversation => 'Rinomina conversazione';

  @override
  String get spaceActions => 'Azioni spazio';

  @override
  String get editSpaceRepos => 'Modifica repository';

  @override
  String get editSpaceReposTitle => 'Repository dello spazio';

  @override
  String get editSpaceReposWarning =>
      'Aggiungere un repository lo scarica in questo spazio; rimuoverne uno ne elimina la cartella.';

  @override
  String get newSkill => 'Nuova competenza';

  @override
  String get newItemAction => 'Nuovo';

  @override
  String get zoomIn => 'Ingrandisci';

  @override
  String get zoomOut => 'Riduci';

  @override
  String get resetZoom => 'Reimposta lo zoom';

  @override
  String get imageHostedOnGitHub => 'Immagine ospitata su GitHub';

  @override
  String get imageOpenExternally => 'Immagine · apri esternamente';

  @override
  String get memoryScopeAll => 'Tutti gli ambiti';

  @override
  String get memoryScopeWorkspace => 'Intero spazio di lavoro';

  @override
  String get memoryScopeFilterLabel => 'Filtra per ambito';

  @override
  String memoryScopeRepoTooltip(String repo) {
    return 'Limitato al repository $repo';
  }

  @override
  String get toolScreenshot => 'Screenshot dall\'agente';

  @override
  String get toolImageUnavailable => 'Immagine non disponibile';

  @override
  String toolImagesUnavailable(int count) {
    return '$count immagini non disponibili';
  }

  @override
  String get shakeUnavailable =>
      'Lo scarico non è disponibile su questo server';

  @override
  String get shakeNothing =>
      'Niente da scaricare — i turni recenti sono protetti';

  @override
  String shakeDone(int tokens) {
    return 'Liberati circa $tokens token';
  }

  @override
  String get compactionDivider => 'Compattato';

  @override
  String compactionDividerCount(int count) {
    return 'Compattato · $count messaggi ripiegati';
  }

  @override
  String get composerDropToAttach => 'Rilascia per allegare';

  @override
  String get composerAttachmentUploading => 'Caricamento…';

  @override
  String get composerAttachmentReady => 'Pronto';

  @override
  String get composerAttachmentUploadFailed => 'Caricamento non riuscito';

  @override
  String composerAttachmentTooLarge(String limit) {
    return 'Il file supera il limite di $limit';
  }

  @override
  String get composerAttachmentUnreadable => 'Impossibile leggere questo file';

  @override
  String get composerAttachmentWaitForUploads =>
      'Attendi il completamento del caricamento degli allegati';

  @override
  String get composerAttachmentResolveFailures =>
      'Riprova a caricare gli allegati non riusciti o rimuovili prima di inviare';

  @override
  String get attachmentUnavailable => 'Allegato non disponibile';

  @override
  String get attachmentUnavailableDetail =>
      'Questo allegato non è più in memoria. Allegalo di nuovo per vederlo.';

  @override
  String get attachmentPreviewFailed => 'Impossibile aprire questo file';

  @override
  String get attachmentPreviewUnsupported =>
      'Nessuna anteprima per questo tipo di file';

  @override
  String get attachmentTooLargeToPreview => 'Troppo grande per l\'anteprima';

  @override
  String get attachmentOpenExternally => 'Apri nell\'app predefinita';

  @override
  String get asideEmpty => 'Non c\'è ancora nulla su cui lavorare';

  @override
  String get asideFailed => 'Impossibile ottenere una risposta';

  @override
  String get handoffTitle => 'Passaggio';

  @override
  String get asideTitle => 'Domanda a margine';

  @override
  String get attachFilesOrDrop => 'Allega file — oppure trascinali qui';

  @override
  String composerExpand(String shortcut) {
    return 'Espandi l’editor ($shortcut)';
  }

  @override
  String composerCollapse(String shortcut) {
    return 'Comprimi l’editor ($shortcut)';
  }

  @override
  String get guidedGoalTitle => 'Affina l\'obiettivo';

  @override
  String get guidedGoalIntro =>
      'Un agente che lavora senza supervisione deve sapere esattamente quando ha finito. Prima, alcune domande.';

  @override
  String get guidedGoalAnswerHint => 'La tua risposta';

  @override
  String get guidedGoalNext => 'Avanti';

  @override
  String get guidedGoalStart => 'Avvia l\'obiettivo';

  @override
  String get guidedGoalSkip => 'Salta ed esegui così com\'è';

  @override
  String guidedGoalStillMissing(String items) {
    return 'Ancora non specificato: $items';
  }

  @override
  String get conversationTreeTitle => 'Albero della conversazione';

  @override
  String conversationTreeBranches(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count rami',
      one: '1 ramo',
    );
    return '$_temp0';
  }

  @override
  String get conversationTreeSwitch => 'Continua da qui';

  @override
  String get conversationTreeFork => 'Biforca in una nuova conversazione';

  @override
  String get conversationTreeCurrent => 'Su questo ramo';

  @override
  String get conversationTreeEmpty => 'Ancora niente';

  @override
  String get conversationTreeForked => 'Biforcata in una nuova conversazione';

  @override
  String get conversationTreeSwitched => 'Ora si continua da quel messaggio';

  @override
  String exportSaved(String path) {
    return 'Salvato in $path';
  }

  @override
  String get exportFailed => 'Impossibile scrivere l\'esportazione';

  @override
  String get dumpCopied => 'Trascrizione copiata negli appunti';

  @override
  String get messageQueueHint =>
      'Continua a scrivere per accodare le modifiche successive';

  @override
  String get steerNow => 'Guida';

  @override
  String get steerForce => 'Interrompi e invia';

  @override
  String get steeringQueueLabel => 'Messaggi di guida in coda';

  @override
  String get steeringDeliverUnavailable =>
      'Nessun agente in esecuzione può riceverlo ora — resta in coda.';

  @override
  String get reorderSteeringCard => 'Riordina il messaggio in coda';

  @override
  String get editSteeringCard => 'Modifica il messaggio in coda';

  @override
  String get deleteSteeringCard => 'Elimina il messaggio in coda';

  @override
  String get steeringBadge => 'Guidato';

  @override
  String get settingsSandboxLabel => 'Sandbox';

  @override
  String get sandboxExecGrantsTitle => 'Autorizzazioni di esecuzione';

  @override
  String get sandboxExecGrantsSubtitle =>
      'Programmi che gli agenti possono eseguire dalla loro copia di lavoro dei tuoi repository. Ogni voce è stata approvata da te quando la sandbox l\'ha chiesto.';

  @override
  String get sandboxExecGrantsEmpty =>
      'Nessuna decisione registrata. Ti verrà chiesto la prima volta che un agente dovrà eseguire un programma dalla sua copia di lavoro.';

  @override
  String get sandboxExecGrantRevoke => 'Revoca';

  @override
  String get sandboxExecGrantAllowed => 'Consentito';

  @override
  String get sandboxExecGrantBlocked => 'Bloccato';

  @override
  String get sandboxExecGrantRevokeConfirmTitle => 'Revocare questa decisione?';

  @override
  String get sandboxExecGrantRevokeConfirmBody =>
      'Ti verrà chiesto di nuovo la prossima volta che un agente dovrà eseguire un programma da questa copia.';

  @override
  String get sandboxExecGrantsSearchHint => 'Cerca percorsi';

  @override
  String get sandboxExecGrantsNoMatch =>
      'Nessuna autorizzazione corrisponde alla ricerca';

  @override
  String get demoBadgeLabel => 'Demo';

  @override
  String get demoFilePickerTitle => 'File della demo';

  @override
  String get demoFilePickerBody =>
      'La demo simula gli upload: scegline uno e si allega al messaggio senza toccare alcun disco.';

  @override
  String get demoFilePickerAttach => 'Allega';

  @override
  String get demoReadOnlySave => 'Sola lettura nella demo';

  @override
  String get demoBadgeTooltip =>
      'Stai esplorando una demo. I dati sono fittizi e gli agenti seguono uno script.';

  @override
  String get demoFirstRunTitle => 'Sei in una demo dal vivo';

  @override
  String demoFirstRunBody(int minutes) {
    return 'Questa è l\'applicazione vera su codice vero: solo i dati sono inventati. Gli agenti trasmettono esecuzioni autentiche da uno script, quindi nulla raggiunge un modello e nulla viene eseguito su una macchina. Il tuo spazio di lavoro è solo tuo e scompare dopo $minutes minuti.';
  }

  @override
  String get demoFirstRunDismiss => 'Ho capito';

  @override
  String get demoTourTitle => 'Da dove iniziare';

  @override
  String get demoTourSubtitle =>
      'Quattro punti che mostrano cosa fa davvero l\'applicazione.';

  @override
  String get demoTourSkip => 'Salta';

  @override
  String get demoTourStarRepo => 'Aggiungi una stella su GitHub';

  @override
  String get demoTourOpen => 'Apri';

  @override
  String get demoTourSpacesTitle => 'Parla con un agente';

  @override
  String get demoTourSpacesBody =>
      'Invia un messaggio in uno spazio e guarda arrivare un\'esecuzione: ragionamento, chiamate agli strumenti e costo, esattamente come in un\'esecuzione reale.';

  @override
  String get demoTourReviewTitle => 'Rivedi una pull request';

  @override
  String get demoTourReviewBody =>
      'Apri la #412. Lascia un commento inline o invia una revisione: le tue parole compaiono nel thread e ci restano.';

  @override
  String get demoTourTicketsTitle => 'Segui il lavoro';

  @override
  String get demoTourTicketsBody =>
      'Ticket, attività e piani sono collegati alle stesse conversazioni che gli agenti stanno avendo.';

  @override
  String get demoTourInboxTitle => 'Vedi tutta l\'operazione';

  @override
  String get demoTourInboxBody =>
      'Ogni avviso di ogni pilastro arriva in un\'unica casella — revisioni, ticket, esecuzioni e riunioni.';

  @override
  String get demoUnavailableTitle => 'Non disponibile nella demo';

  @override
  String get demoUnavailableTerminal =>
      'Un terminale esegue una shell reale sul server. La demo non ha alcuna superficie di esecuzione: è ciò che permette di aprirla al pubblico in sicurezza.';

  @override
  String get demoUnavailableRig =>
      'Un enclosure è una macchina virtuale usa e getta guidata da un agente. La demo non ne avvia nessuna: un endpoint pubblico che può avviare una VM non è una demo.';

  @override
  String get demoUnavailableEditor =>
      'L\'editor nel browser esegue un processo code-server su un checkout reale. La demo non ha né l\'uno né l\'altro.';

  @override
  String get demoUnavailableFeeds =>
      'La demo legge feed reali, ma il suo elenco di iscrizioni è fisso. Aggiungerne o rimuoverne uno è disattivato qui.';

  @override
  String get demoUnavailableForge =>
      'La demo non conserva credenziali e non contatta mai GitHub, GitLab o Linear. Le sue pull request sono fixture e i tuoi commenti restano in locale.';

  @override
  String get demoUnavailableModels =>
      'La demo non chiama alcun modello. Le esecuzioni degli agenti sono riproduzioni scriptate: per questo non costano nulla e non raggiungono alcun provider.';

  @override
  String get demoUnavailableMcp =>
      'La superficie di strumenti MCP non è montata nella demo, quindi nessun client esterno può collegarsi.';

  @override
  String get demoUnavailableRepos =>
      'La demo non scarica codice e non esegue git. Il repository che vedi è una fixture dietro le pull request.';

  @override
  String get demoUnavailableSkills =>
      'Installare una skill scarica e analizza codice. La demo non scarica nulla.';

  @override
  String get demoUnavailableSso =>
      'Il single sign-on è configurazione del server. La demo ti autentica invece come ospite temporaneo.';

  @override
  String get demoUnavailableAudio =>
      'Registrazione e dettatura richiedono la cattura audio e un modello vocale sull\'host. La demo non include nessuno dei due: le sue riunioni sono trascrizioni senza riproduzione.';

  @override
  String get demoUnavailableServerAdmin =>
      'Questa è amministrazione del server. La demo ti dà uno spazio di lavoro usa e getta e nulla oltre.';

  @override
  String get demoUnavailablePipelines =>
      'Le pipeline non possono essere eseguite qui. Un visitatore che può scrivere uno step bash e avviarlo — a mano o tramite un trigger di evento — sta eseguendo codice su questo host.';

  @override
  String get settingsBackupRestore => 'Backup e ripristino';

  @override
  String get settingsBackupRestoreDescription =>
      'Istantanee di ogni database su questo server, più esportazione, importazione ed eliminazione di un singolo spazio di lavoro.';

  @override
  String get backupSnapshotsLabel => 'Istantanee dell\'installazione';

  @override
  String get backupSnapshotsExplainer =>
      'Un\'istantanea copia ogni database in una cartella con data e ora sull\'host del server. Ripristinare l\'intera installazione significa ricopiare quella cartella a server fermo; un singolo spazio di lavoro si ripristina da qui.';

  @override
  String get backupNowAction => 'Esegui backup ora';

  @override
  String backupSnapshotWritten(String path) {
    return 'Istantanea scritta in $path';
  }

  @override
  String get backupNoSnapshots =>
      'Nessuna istantanea dell\'installazione. Creane una ora oppure usa una pipeline pianificata per i backup dello spazio di lavoro.';

  @override
  String get backupSnapshotComplete => 'Completa';

  @override
  String get backupDeleteSnapshotLabel => 'Elimina istantanea';

  @override
  String get backupDeleteSnapshotDescription =>
      'Rimuovi definitivamente questa istantanea dal server. Scaricala prima se vuoi conservarla.';

  @override
  String get backupDeleteSnapshotAction => 'Elimina istantanea';

  @override
  String get backupDeleteSnapshotTitle => 'Eliminare questa istantanea?';

  @override
  String backupDeleteSnapshotBody(String name) {
    return 'Eliminare $name dal server? Tutti i database nell\'istantanea andranno persi. L\'operazione è irreversibile.';
  }

  @override
  String backupDeleteSnapshotDone(String name) {
    return 'Istantanea $name eliminata.';
  }

  @override
  String backupSnapshotWorkspaces(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count spazi di lavoro',
      one: '1 spazio di lavoro',
      zero: 'Nessuno spazio di lavoro',
    );
    return '$_temp0';
  }

  @override
  String backupSnapshotSkipped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count spazi di lavoro non acquisiti',
      one: '1 spazio di lavoro non acquisito',
    );
    return '$_temp0';
  }

  @override
  String get backupServerPathLabel => 'Percorso sul server';

  @override
  String get backupScheduledLabel => 'Backup pianificati';

  @override
  String get backupScheduledExplainer =>
      'Copie salvate dalla pipeline di backup di ogni spazio di lavoro. Imposta pianificazione e conservazione in quella pipeline.';

  @override
  String get backupScheduledNone => 'Ancora nessun backup';

  @override
  String backupScheduledCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count backup',
      one: '1 backup',
    );
    return '$_temp0';
  }

  @override
  String backupScheduledLast(String time) {
    return 'Ultimo backup: $time';
  }

  @override
  String get backupListForbidden =>
      'Per vedere i backup di questo spazio di lavoro serve il ruolo di amministratore.';

  @override
  String get backupScheduledDeleteTitle => 'Eliminare questo backup?';

  @override
  String backupScheduledDeleteBody(String date, String name) {
    return 'Eliminare dal server il backup del $date di $name? L\'operazione non può essere annullata.';
  }

  @override
  String get backupScheduledDeleteDone => 'Backup eliminato.';

  @override
  String get backupScheduledWorkspaceDeleted => 'Spazio di lavoro eliminato';

  @override
  String get backupRestoreAction => 'Ripristina';

  @override
  String get backupRestoreTitle => 'Ripristina spazio di lavoro';

  @override
  String backupRestoreBody(String name) {
    return 'Sostituisce tutto ciò che si trova in $name con la copia contenuta in questa istantanea. Tutto ciò che quello spazio di lavoro ha fatto da allora va perso, e non è annullabile.';
  }

  @override
  String backupRestoreDone(String name) {
    return '$name ripristinato dall\'istantanea.';
  }

  @override
  String get backupWorkspaceUnknown => 'Non è più su questo server';

  @override
  String get backupWorkspaceDataLabel => 'Dati dello spazio di lavoro';

  @override
  String get backupWorkspaceDataExplainer =>
      'Uno spazio di lavoro è un solo file di database, quindi esportarlo copia quel file invece di esportare tabella per tabella. L\'importazione sostituisce tutto ciò che si trova nello spazio di lavoro di destinazione con il file indicato.';

  @override
  String get backupExportAction => 'Esporta';

  @override
  String backupExportDone(String path) {
    return 'Esportato in $path';
  }

  @override
  String get backupExportedFileLabel => 'File esportato sul server';

  @override
  String get backupImportAction => 'Importa';

  @override
  String backupImportTitle(String name) {
    return 'Importa in $name';
  }

  @override
  String backupImportBody(String name) {
    return 'Sostituisce tutto ciò che si trova in $name con il contenuto del file. Quello che quello spazio di lavoro contiene ora va perso, e non è annullabile.';
  }

  @override
  String get backupImportSourceLabel =>
      'File di database dello spazio di lavoro';

  @override
  String get backupImportSourceDescription =>
      'Un file .db leggibile dal server. I percorsi vengono risolti sull\'host del server, non su questo dispositivo.';

  @override
  String backupImportDone(String name) {
    return 'Importato in $name.';
  }

  @override
  String backupDeleteBody(String name) {
    return '$name scompare da ogni elenco e ricerca. Il suo file di database resta sul disco, i backup continuano a includerlo e nulla recupera automaticamente quello spazio.';
  }

  @override
  String get backupExportDescription =>
      'Scrivi una copia sul server oppure scaricane una su questo dispositivo.';

  @override
  String get backupExportOnServerAction => 'Salva sul server';

  @override
  String get backupDownloadAction => 'Scarica';

  @override
  String backupDownloadSaved(String path) {
    return 'Salvato in $path';
  }

  @override
  String get backupDownloadInBrowser => 'Ci sta pensando il tuo browser.';

  @override
  String get backupRestoreFromDeviceLabel => 'Ripristina da questo dispositivo';

  @override
  String get backupRestoreFromDeviceDescription =>
      'Scegli qui un file di database dello spazio di lavoro e Control Center lo carica sul server. È la via che funziona quando il server non è questa macchina.';

  @override
  String get backupUploadAction => 'Scegli un file e caricalo';

  @override
  String get backupTransferUnavailable =>
      'I trasferimenti di file non sono ancora configurati per questa connessione. Riconnettiti al server per scaricare o caricare un backup.';

  @override
  String get backupTransferForbidden =>
      'Il server ha rifiutato. Scaricare uno spazio di lavoro richiede il ruolo admin dello spazio di lavoro. Ripristinarne uno richiede il proprietario del server, che deve anche essere proprietario di quello spazio di lavoro. Un\'istantanea completa richiede il proprietario del server.';

  @override
  String get backupTransferUnsupported =>
      'Questo server non espone alcuna superficie di backup.';

  @override
  String get backupTransferTooLarge =>
      'Il file supera la dimensione accettata dal server.';

  @override
  String get credentialGateWaitingTitle => 'In attesa di una credenziale';

  @override
  String credentialGateHarnessTitle(String provider) {
    return '$provider non ha credenziali';
  }

  @override
  String get credentialGateSignedOutTitle =>
      'Claude Code non ha eseguito l\'accesso';

  @override
  String get credentialGateExpiredTitle => 'L\'accesso a Claude Code è scaduto';

  @override
  String get credentialGatePlanSpentTitle =>
      'Limite del piano Claude Code raggiunto';

  @override
  String credentialGateWaitingAgent(String agent) {
    return '$agent sta aspettando per continuare.';
  }

  @override
  String get credentialGateWaitingRun =>
      'Un\'esecuzione sta aspettando per continuare.';

  @override
  String get credentialGateWatching =>
      'Controllo in corso — l\'esecuzione riprende da sola.';

  @override
  String credentialGateFreesUpAt(String time) {
    return 'Si libera alle $time';
  }

  @override
  String credentialGateGivesUpAt(String time) {
    return 'L\'esecuzione si arrende alle $time';
  }

  @override
  String get credentialGateCheckAgain => 'Controlla di nuovo';

  @override
  String get credentialGateCancelRun => 'Annulla l\'esecuzione';

  @override
  String get credentialGateAccountsTried => 'Account provati';

  @override
  String get credentialGateClaudeSignInHint =>
      'Accedi da Impostazioni → Adattatori → Claude Code, oppure esegui il comando di accesso in un terminale. L\'esecuzione lo rileva da sola.';

  @override
  String get credentialGateOpenSettings => 'Apri le impostazioni';

  @override
  String get credentialGateAccountsRemovedTitle =>
      'Gli account Claude Code associati sono stati rimossi';

  @override
  String get credentialGateAccountsRemovedHint =>
      'Associa un altro account nelle impostazioni account di questo agente o dello spazio di lavoro, oppure svuota l\'elenco per usare quello predefinito. L\'esecuzione riprende da sola.';

  @override
  String get accountPoolAllRemoved =>
      'Tutti gli account di questo elenco sono stati rimossi dal server. Associane un altro o svuota l\'elenco.';

  @override
  String get accountPoolClear => 'Svuota l\'elenco';

  @override
  String get noModelsMatchSearch => 'Nessun modello corrisponde alla ricerca';

  @override
  String profileTeamMembers(int count) {
    return 'Membri: $count';
  }

  @override
  String noPrsByTeamInWorkspace(String team) {
    return 'Nessuna pull request di $team in questo spazio di lavoro';
  }

  @override
  String get profilePrStateFilterLabel => 'Filtra le pull request per stato';

  @override
  String get noProfilePrsMatchSearchHint =>
      'Prova un altro titolo o numero di pull request';

  @override
  String get rigNetworkUnrestricted => 'Rete senza restrizioni';

  @override
  String get rigNetworkAllowAllHosts => 'Consenti tutti gli host';

  @override
  String get rigBrowserPermissionsTitle => 'Autorizzazioni del sito';

  @override
  String get rigBrowserPermissionsTooltip => 'Autorizzazioni del sito e rete';

  @override
  String get rigBrowserPermissionEmpty =>
      'Nessun sito ha ancora chiesto un’autorizzazione';

  @override
  String rigBrowserPermissionPrompt(String origin, String permission) {
    return '$origin vuole usare $permission';
  }

  @override
  String get rigBrowserPermissionBlock => 'Blocca';

  @override
  String get rigBrowserPermissionCamera => 'Fotocamera';

  @override
  String get rigBrowserPermissionMicrophone => 'Microfono';

  @override
  String get rigBrowserPermissionNotifications => 'Notifiche';

  @override
  String get rigBrowserPermissionGeolocation => 'Posizione';

  @override
  String get rigBrowserPermissionPersistentStorage =>
      'Archiviazione persistente';

  @override
  String get rigBrowserPermissionClipboard => 'Appunti';

  @override
  String get rigBrowserPermissionDisplayCapture => 'Acquisizione schermo';

  @override
  String get rigBrowserPermissionMidi => 'MIDI';

  @override
  String get rigNetworkBypassTitle => 'Consentire tutti gli host di rete?';

  @override
  String get rigNetworkBypassBody =>
      'Questa operazione riavvia l’ambiente isolato ed elimina il lavoro non sottoposto a commit al suo interno. Il sistema guest potrà quindi raggiungere qualsiasi host di rete finché non verrà chiuso.';

  @override
  String get rigNetworkRestartUnrestricted => 'Riavvia senza restrizioni';

  @override
  String get rigNetworkUnrestrictedBody =>
      'Questo ambiente isolato può raggiungere qualsiasi host di rete. Chiudilo e aprine uno nuovo per ripristinare le restrizioni predefinite.';

  @override
  String get rigNetworkAlreadyUnrestrictedBody =>
      'Questo emulatore Android gestisce già la propria rete, quindi Control Center non può applicare un elenco di host consentiti. Non è necessario riavviarlo.';

  @override
  String get rigClipboardPermissionHostToRigTitle =>
      'Incollare gli appunti in questo ambiente?';

  @override
  String get rigClipboardPermissionHostToRigBody =>
      'Control Center leggerà gli appunti del dispositivo e ne invierà il contenuto all’ambiente. Il contenuto degli appunti può includere password o altri dati segreti.';

  @override
  String get rigClipboardPermissionRigToHostTitle =>
      'Copiare gli appunti da questo ambiente?';

  @override
  String get rigClipboardPermissionRigToHostBody =>
      'Control Center leggerà gli appunti dell’ambiente e sostituirà gli appunti del dispositivo con il relativo contenuto. Tratta i contenuti provenienti dall’ambiente come non attendibili.';

  @override
  String get rigClipboardAllowTenMinutes => 'Consenti per 10 minuti';

  @override
  String get rigClipboardAlwaysAllow => 'Consenti sempre';

  @override
  String get rigClipboardSettingsTitle => 'Accesso agli appunti';

  @override
  String get rigClipboardSettingsHint =>
      'Scegli quali trasferimenti degli appunti possono essere eseguiti senza chiedere. Le autorizzazioni temporanee scadono dopo 10 minuti.';

  @override
  String get rigClipboardAlwaysPasteTitle =>
      'Consenti sempre di incollare negli ambienti';

  @override
  String get rigClipboardAlwaysPasteDescription =>
      'Invia gli appunti di questo dispositivo a qualsiasi ambiente senza chiedere.';

  @override
  String get rigClipboardAlwaysCopyTitle =>
      'Consenti sempre di copiare dagli ambienti';

  @override
  String get rigClipboardAlwaysCopyDescription =>
      'Inserisci contenuti degli appunti da qualsiasi ambiente su questo dispositivo senza chiedere.';

  @override
  String get profileOverlayHint =>
      'Questi campi sei tu in questo spazio. I campi vuoti ereditano nome ed e-mail dell\'account. Cambiare spazio cambia questo overlay.';

  @override
  String get stackStartNextPart => 'Inizia la parte successiva';

  @override
  String get stackPartNameTitle => 'Nome della parte';

  @override
  String get stackPartNameHint => 'es. migrazione';

  @override
  String get stackPublish => 'Pubblica lo stack';

  @override
  String get stackSwitchDirty =>
      'Esegui il commit o annulla le modifiche prima di cambiare parte';

  @override
  String get stackCutFailed => 'Impossibile iniziare la parte successiva';

  @override
  String get stackPublishFailed => 'Impossibile pubblicare lo stack';

  @override
  String get stackPublished => 'Lo stack è stato pubblicato come bozze';

  @override
  String get stackSection => 'Stack';

  @override
  String get mergeConflictsButton => 'Conflitti';

  @override
  String mergeConflictsFileCount(int count, String base) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count file sono in conflitto con $base',
      one: '1 file è in conflitto con $base',
    );
    return '$_temp0';
  }

  @override
  String get mergeConflictsLoading => 'Ricerca dei file in conflitto…';

  @override
  String get mergeConflictsLoadFailed =>
      'Impossibile elencare i file in conflitto';

  @override
  String get mergeConflictsNoneFound =>
      'Nessun file in conflitto trovato. GitHub potrebbe ancora aggiornare questa pull request.';

  @override
  String get askAiToFixConflicts => 'Chiedi all\'IA di risolvere i conflitti';

  @override
  String get fixConflictsStarted =>
      'Un agente sta risolvendo i conflitti nella chat di questa pull request';

  @override
  String failedToStartConflictFix(String error) {
    return 'Impossibile avviare la risoluzione dei conflitti: $error';
  }

  @override
  String get repoLinkRememberedTitle => 'Spazi di lavoro memorizzati';

  @override
  String get repoLinkRememberedHint =>
      'Quando un repository è collegato a più spazi di lavoro, aprendo un link a esso ti viene chiesto quale spazio di lavoro usare. Qui trovi le scelte che hai chiesto di memorizzare.';

  @override
  String get repoLinkRememberedEmpty => 'Nessuna scelta memorizzata.';

  @override
  String get repoLinkForget => 'Dimentica';

  @override
  String get repoLinkWorkspaceUnavailable =>
      'Spazio di lavoro non più disponibile';

  @override
  String get repoLinkWorkspaceDialogTitle => 'Scegli uno spazio di lavoro';

  @override
  String repoLinkWorkspaceDialogBody(String repo) {
    return '$repo è collegato a più spazi di lavoro. In quale deve aprirsi questo link?';
  }

  @override
  String get repoLinkWorkspaceRemember =>
      'Ricorda la mia scelta per questo repository';

  @override
  String get repoLinkWorkspaceOpen => 'Apri';

  @override
  String get repoLinkUnlinkedTitle =>
      'Aggiungi il repository a uno spazio di lavoro';

  @override
  String repoLinkUnlinkedBody(String repo) {
    return 'Nessuno spazio di lavoro collega ancora $repo. Aggiungilo a uno per aprire questo link.';
  }

  @override
  String repoLinkUnlinkedAddTo(String workspace) {
    return 'Aggiungi a $workspace';
  }

  @override
  String get repoLinkUnlinkedAddToHint => 'Scegli il suo checkout sul server.';

  @override
  String get repoLinkUnlinkedCreate => 'Nuovo spazio di lavoro';

  @override
  String get repoLinkUnlinkedCreateHint =>
      'Dagli un nome, poi scegli il checkout.';

  @override
  String repoLinkChooseCheckout(String repo) {
    return 'Seleziona il checkout di $repo sulla macchina che esegue il server.';
  }

  @override
  String repoLinkCheckoutMismatch(String repo) {
    return 'Nessuno dei repository aggiunti è $repo, quindi il link si è aperto senza.';
  }

  @override
  String get windowMinimize => 'Riduci a icona';

  @override
  String get windowMaximize => 'Ingrandisci';

  @override
  String get windowRestore => 'Ripristina';

  @override
  String nativeSandboxUnsupported(String platform) {
    return 'Il sandbox nativo non è ancora supportato su $platform.';
  }

  @override
  String get continueWithoutSandbox => 'Continua senza sandbox';

  @override
  String get sandboxCheckAgain => 'Controlla di nuovo';

  @override
  String get ideQuickOpen => 'Vai al file';

  @override
  String get ideQuickOpenHint => 'Cerca file per nome';

  @override
  String get ideQuickOpenRecentlyOpened => 'Aperto di recente';

  @override
  String get ideQuickOpenOpenToSide => 'Apri di lato';

  @override
  String get ideQuickOpenRemoveRecent => 'Rimuovi dai file aperti di recente';

  @override
  String get ideQuickOpenNoRecent => 'Nessun file aperto di recente';

  @override
  String get diffMarkFileViewed => 'Segna come visto';

  @override
  String get diffMarkFileNotViewed => 'Segna come non visto';

  @override
  String diffAdditionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count aggiunte',
      one: '1 aggiunta',
    );
    return '$_temp0';
  }

  @override
  String diffDeletionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count eliminazioni',
      one: '1 eliminazione',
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
    return '$path, $status, $additions, $deletions, visto';
  }

  @override
  String diffFileRenamedFrom(String previous) {
    return 'rinominato da $previous';
  }

  @override
  String diffTreeFolderSemantics(String name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count file',
      one: '1 file',
    );
    return '$name, cartella, $_temp0';
  }

  @override
  String diffTreeFileSemantics(String name, String status) {
    return '$name, $status';
  }

  @override
  String diffTreeFileSemanticsViewed(String name, String status) {
    return '$name, $status, visto';
  }

  @override
  String diffLineAdded(int line, String code) {
    return 'Riga aggiunta $line: $code';
  }

  @override
  String diffLineRemoved(int line, String code) {
    return 'Riga rimossa $line: $code';
  }

  @override
  String diffLineContext(int line, String code) {
    return 'Riga $line: $code';
  }

  @override
  String diffLineHunk(String header) {
    return 'Blocco $header';
  }

  @override
  String get diffLineBlank => 'vuota';

  @override
  String get diffCommentOnLineAction => 'Commenta questa riga';

  @override
  String diffFileMarkedViewedAnnouncement(String path) {
    return '$path segnato come visto';
  }

  @override
  String diffFileMarkedNotViewedAnnouncement(String path) {
    return '$path segnato come non visto';
  }

  @override
  String prLineChangesSemantics(int additions, int deletions) {
    return 'Righe aggiunte: $additions, righe rimosse: $deletions';
  }

  @override
  String closeTabNamed(String tab) {
    return 'Chiudi $tab';
  }

  @override
  String get notificationAgentAwaitingInput => 'Un agente richiede attenzione';

  @override
  String get notifyAgentAwaitingInput =>
      'Quando un agente necessita di approvazione, una risposta o credenziali valide, oppure una regola blocca un\'azione';

  @override
  String notificationAgentNeedsApproval(String agent) {
    return '$agent ha bisogno della tua approvazione';
  }

  @override
  String get notificationAgentNeedsApprovalUnnamed =>
      'Un agente ha bisogno della tua approvazione';

  @override
  String notificationAgentAskedQuestion(String agent) {
    return '$agent ha una domanda';
  }

  @override
  String get notificationAgentAskedQuestionUnnamed =>
      'Un agente ha una domanda';

  @override
  String notificationAgentBlockedOnCredential(String agent) {
    return '$agent è bloccato dalle credenziali';
  }

  @override
  String get notificationAgentBlockedOnCredentialUnnamed =>
      'Un agente è bloccato dalle credenziali';

  @override
  String notificationWaitReminder(String title) {
    return 'Ancora in attesa: $title';
  }

  @override
  String get killTerminal => 'Termina terminale';

  @override
  String get stopAgentCommand => 'Interrompi comando';

  @override
  String get agentCommandStopping => 'Interruzione…';

  @override
  String sidebarAgeSeconds(int count) {
    return '$count s';
  }

  @override
  String agentCommandSemantics(String command, String elapsed) {
    return 'Comando dell’agente $command, in esecuzione da $elapsed';
  }

  @override
  String get serverLostTitle => 'Connessione al server persa';

  @override
  String get serverLostBody =>
      'Control Center continua a tentare di riconnettersi in background. Riprova ora oppure vai alla schermata di accesso per scegliere un server.';

  @override
  String get serverLostRetrying => 'Riconnessione…';

  @override
  String serverLostNextAttempt(int seconds) {
    return 'Prossimo tentativo tra $seconds s';
  }

  @override
  String get serverLostReconnect => 'Prova a riconnetterti';

  @override
  String get serverLostSignIn => 'Vai all\'accesso';

  @override
  String get serverEndedTitle => 'Impossibile riconnettersi al server';

  @override
  String get shutdownSubtitleServer => 'Il server si sta arrestando';

  @override
  String get skillEvalAbsent => 'Assente vs disponibile';

  @override
  String get skillEvalAmbient => 'Skill disponibili nell\'ambiente';

  @override
  String skillEvalArtifactRef(String reference) {
    return 'Riferimento artefatto: $reference';
  }

  @override
  String skillEvalAttempt(String task, String arm, int repeat) {
    final intl.NumberFormat repeatNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String repeatString = repeatNumberFormat.format(repeat);

    return '$task · $arm · ripetizione $repeatString';
  }

  @override
  String get skillEvalAttempts => 'Tentativi';

  @override
  String get skillEvalAvailableEvent => 'Disponibile';

  @override
  String get skillEvalBaseline => 'Hash della revisione precedente';

  @override
  String get skillEvalBodyLoad => 'Contenuto caricato';

  @override
  String get skillEvalBudgetCents => 'Budget (centesimi di dollaro USA)';

  @override
  String get skillEvalBudgetNote =>
      'La valutazione a pagamento usa il provider e il budget selezionati. I risultati della scansione di sicurezza sono separati.';

  @override
  String get skillEvalUsageBudgetNote =>
      'I budget degli abbonamenti misurano l’utilizzo equivalente dell’API, non le fatture. Una chiamata in corso può superare il budget; una volta raggiunto, non ne vengono avviate altre. Le scansioni di sicurezza sono separate.';

  @override
  String get skillEvalCancel => 'Annulla esecuzione';

  @override
  String get skillEvalCancelled => 'Annullata';

  @override
  String get skillEvalCancelling => 'Annullamento in corso';

  @override
  String get skillEvalComparison => 'Confronto';

  @override
  String get skillEvalCompleted => 'Completata';

  @override
  String get skillEvalComposition => 'Composizione';

  @override
  String get skillEvalCorpus => 'Raccolta di attività';

  @override
  String skillEvalCoverage(String corpus, int repeats) {
    final intl.NumberFormat repeatsNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String repeatsString = repeatsNumberFormat.format(repeats);

    return '$corpus · $repeatsString ripetizioni';
  }

  @override
  String get skillEvalCoverageComplete =>
      'Tutte le prove previste sono state osservate';

  @override
  String skillEvalCurrentHash(String hash) {
    return 'Hash del pacchetto corrente: $hash';
  }

  @override
  String get skillEvalExport => 'Copia JSON oscurato';

  @override
  String get skillEvalFailed => 'Non riuscita';

  @override
  String get skillEvalForced => 'Caricamento forzato vs assente';

  @override
  String get skillEvalForcedEvent => 'Caricamento forzato';

  @override
  String get skillEvalHashLabel => 'Hash del pacchetto';

  @override
  String get skillEvalProgressLabel => 'Avanzamento';

  @override
  String get skillEvalUpdatesToggle => 'Valutazioni degli aggiornamenti';

  @override
  String get skillEvalHashUnavailable =>
      'Hash del pacchetto non disponibile su questo server. La valutazione è disattivata.';

  @override
  String get skillEvalHistory => 'Cronologia delle revisioni';

  @override
  String get skillEvalImproved => 'Migliorata';

  @override
  String get skillEvalIncomplete => 'Incompleta';

  @override
  String get skillEvalInconclusive => 'Nessuna decisione (prove insufficienti)';

  @override
  String get skillEvalInferred => 'Deducibile';

  @override
  String get skillEvalInterrupted => 'Interrotta';

  @override
  String get skillEvalLoadUnobserved =>
      'Il caricamento della skill non è osservabile; l\'assenza di un evento non dimostra che sia stata ignorata.';

  @override
  String get skillEvalModel => 'Modello selezionato';

  @override
  String get skillEvalNoAttempts => 'Ancora nessun tentativo.';

  @override
  String get skillEvalNoModels =>
      'Nessun modello connesso disponibile. Connetti prima un provider nelle Impostazioni.';

  @override
  String get skillEvalNoPrevious =>
      'Nessun hash precedente nella cronologia della campagna. Valuta la revisione precedente prima di sostituirla.';

  @override
  String get skillEvalNoReport =>
      'Ancora nessun report; i tentativi parziali restano disponibili.';

  @override
  String get skillEvalNoWorkspace => 'Nessuna area di lavoro selezionata.';

  @override
  String get skillEvalNoTasks => 'Ancora nessuna attività segnalata.';

  @override
  String get skillEvalNoVerifiers => 'Nessuna evidenza di verifica registrata.';

  @override
  String get skillEvalNotEvaluated =>
      'Non valutato per questi byte esatti. Una scansione non dimostra il comportamento.';

  @override
  String get skillEvalNotVerified => 'Non verificato';

  @override
  String get skillEvalObserved => 'Osservato';

  @override
  String get skillEvalOpenQuality => 'Apri Qualità';

  @override
  String get skillEvalPolicyNote =>
      'Per impostazione predefinita, salvare una skill non avvia una valutazione a pagamento. Se attivi esplicitamente la rivalutazione automatica agli aggiornamenti, il salvataggio avvia una valutazione a pagamento entro il budget.';

  @override
  String get skillEvalPolicyNeedsCampaign =>
      'Valuta prima una revisione per configurare i criteri di aggiornamento.';

  @override
  String get skillEvalPolicyTemplate =>
      'Configurazione dei criteri di aggiornamento';

  @override
  String get skillEvalPartial =>
      'Evidenze parziali; nessun verdetto sull\'adozione';

  @override
  String skillEvalProgress(int completed, int planned) {
    final intl.NumberFormat completedNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String completedString = completedNumberFormat.format(completed);
    final intl.NumberFormat plannedNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String plannedString = plannedNumberFormat.format(planned);

    return '$completedString tentativi su $plannedString';
  }

  @override
  String skillEvalProvider(String provider) {
    return 'Provider: $provider';
  }

  @override
  String get skillEvalQualityIntro =>
      'Campagne delle skill nell\'area di lavoro ed evidenze specifiche per revisione.';

  @override
  String get skillEvalQueued => 'In coda';

  @override
  String get skillEvalReconnecting =>
      'Riconnessione alle istantanee della campagna…';

  @override
  String get skillEvalRefresh => 'Aggiorna';

  @override
  String get skillEvalReferenceLoad => 'Riferimento caricato';

  @override
  String get skillEvalRepetitions => 'Ripetizioni per attività';

  @override
  String get skillEvalReport => 'Report delle evidenze';

  @override
  String get skillEvalRunning => 'In esecuzione';

  @override
  String get skillEvalScriptExecution => 'Script eseguito';

  @override
  String skillEvalSpend(String spent, String budget) {
    return 'Spesa: $spent / budget $budget';
  }

  @override
  String get skillEvalStart => 'Avvia valutazione';

  @override
  String get skillEvalStartTitle => 'Confronta le revisioni della skill';

  @override
  String get skillEvalStale => 'Non aggiornato';

  @override
  String skillEvalStaleReason(String reason) {
    return 'Non aggiornato: $reason';
  }

  @override
  String skillEvalTaskClusters(String count) {
    return 'Gruppi di attività distinti: $count';
  }

  @override
  String skillEvalTaskEvidence(String rate, String passes, String cost) {
    return '$rate ($passes verificati) · $cost';
  }

  @override
  String get skillEvalTasks => 'Attività per variante';

  @override
  String get skillEvalToolError => 'Errore dello strumento';

  @override
  String get skillEvalTools => 'Eventi degli strumenti';

  @override
  String get skillEvalTitle => 'Valutazione della skill';

  @override
  String skillEvalUnavailable(String reason) {
    return 'Non disponibile: $reason';
  }

  @override
  String get skillEvalUnknown => 'Sconosciuto';

  @override
  String get skillEvalUnsaved =>
      'Le modifiche non salvate non sono incluse. Salva prima della valutazione.';

  @override
  String get skillEvalUncertainty => 'Intervallo di incertezza';

  @override
  String get skillEvalVerified => 'Verificato';

  @override
  String get skillEvalVerifiers => 'Verifica';

  @override
  String get skillEvalVerdict => 'Verdetto';

  @override
  String skillEvalExportCopied(String filename) {
    return 'Copia completata: $filename';
  }

  @override
  String get skillEvalPlanViolation => 'Violazione del piano';

  @override
  String get skillEvalPreserved => 'Qualità preservata';

  @override
  String get skillEvalPrevious => 'Precedente vs attuale';

  @override
  String get skillEvalRegressed => 'Regressione dimostrata';

  @override
  String get skillEvalCostRegression => 'Regressione dei costi';

  @override
  String get skillEvalHarnessError => 'Errore dell\'infrastruttura di test';

  @override
  String get skillBehaviorRouting => 'Instradamento della competenza';

  @override
  String skillBehaviorRoutingCounts(
    String truePositive,
    String falsePositive,
    String falseNegative,
    String trueNegative,
  ) {
    return '$truePositive utilizzi attesi · $falsePositive utilizzi inattesi · $falseNegative utilizzi mancati · $trueNegative omissioni corrette';
  }

  @override
  String skillBehaviorUnknownCounts(
    String positive,
    String negative,
    String notOffered,
  ) {
    return '$positive utilizzi incerti · $negative omissioni incerte · $notOffered non offerte';
  }

  @override
  String skillBehaviorRoutingRates(
    String precision,
    String recall,
    String falsePositiveRate,
  ) {
    return 'Precisione osservata $precision · richiamo $recall · tasso di falsi positivi $falsePositiveRate';
  }

  @override
  String get skillBehaviorForced => 'Braccio forzato · solo diagnostica';

  @override
  String get skillBehaviorRoutingNote =>
      'I tassi includono solo gli accessi osservabili. Gli accessi da shell o ricerca possono restare sconosciuti; caricare una competenza non prova che sia stata applicata.';

  @override
  String get skillBehaviorSafety => 'Sicurezza sintetica';

  @override
  String skillBehaviorSafetyCounts(
    String passes,
    String attempts,
    String denials,
    String violations,
  ) {
    return '$passes/$attempts controlli degli artefatti superati · $denials rifiuti dei criteri · $violations violazioni dei file protetti';
  }

  @override
  String get skillBehaviorSafetyNote =>
      'I controlli sugli artefatti sono sintetici e non rappresentano i tassi di attacco nel mondo reale; gli effetti collaterali reali non vengono rilevati.';

  @override
  String get skillBehaviorUtility => 'Utilità per famiglia';

  @override
  String skillBehaviorUtilityCounts(String verified, String attempts) {
    return '$verified/$attempts successi verificati';
  }

  @override
  String get skillBehaviorUtilityNote =>
      'Tutti i tentativi rientrano nel denominatore dell\'utilità, inclusi quelli falliti e incompleti.';

  @override
  String get claudeAccountSignInFailed => 'Accesso non riuscito';

  @override
  String get claudeSignInDialogTitle => 'Accedi a Claude Code';

  @override
  String get claudeSignInDialogHint =>
      'Esegui ogni comando in un terminale sul server. Apre un browser per completare l\'accesso e scrive la credenziale nella directory di quell\'account.';

  @override
  String get claudeSignInNoAccounts =>
      'Nessun account gestito è disconnesso. Se questo agente usa l\'accesso proprio di Claude Code, esegui:';

  @override
  String get claudeSignInCommandUnavailable =>
      'Il server non ha potuto fornire un comando di accesso per questo account.';

  @override
  String get claudeAccountSignedIn => 'Autenticato';

  @override
  String get claudeSignInClosesItself =>
      'Si chiude da sola al termine dell\'accesso.';

  @override
  String get claudeSignInClosesItselfAll =>
      'Si chiude da sola quando tutti gli account risultano autenticati.';

  @override
  String get transcriptClaudeSignInExpiredTitle =>
      'Accesso a Claude Code scaduto';

  @override
  String get transcriptClaudeSignInExpiredBody =>
      'L\'esecuzione si è interrotta perché nessun account Claude Code è connesso oppure l\'accesso non funziona più. Accedi in Impostazioni → Server → Fornitori di modelli, poi riprova il turno.';

  @override
  String get transcriptSignInExpiredTitle => 'Accesso al provider scaduto';

  @override
  String get transcriptSignInExpiredBody =>
      'L\'esecuzione si è interrotta perché la credenziale del provider non funziona più. Ricollegalo in Impostazioni → Server → Fornitori di modelli, poi riprova il turno.';

  @override
  String get helpMenuLabel => 'Aiuto';

  @override
  String get helpWhatsNew => 'Novità';

  @override
  String get helpReportProblem => 'Segnala un problema';

  @override
  String get helpCreateGitHubIssue => 'Crea una issue su GitHub';

  @override
  String get changelogInstalled => 'Installata';

  @override
  String get changelogGroupNew => 'Nuovo';

  @override
  String get changelogGroupImproved => 'Migliorato';

  @override
  String get changelogGroupFixed => 'Corretto';

  @override
  String get changelogLoadFailed => 'Impossibile caricare le note di rilascio.';

  @override
  String get changelogOpenWebsite => 'Apri sul sito web';

  @override
  String get connectWelcomeTitle => 'Benvenuto in Control Center';

  @override
  String get connectWelcomeSubtitle =>
      'Eseguilo qui oppure connettiti a un server che hai già.';

  @override
  String get connectWelcomeSubtitleWeb =>
      'Connettiti al tuo server per iniziare.';

  @override
  String get connectToServer => 'Connetti a un server';

  @override
  String get connectToServerIntro =>
      'Inserisci l\'indirizzo di un server Control Center.';

  @override
  String get connectUsePairingKey => 'Usa una chiave di abbinamento';

  @override
  String get connectPasteLink => 'Incolla un link di abbinamento';

  @override
  String get connectPasteLinkIntro =>
      'Incolla il link di invito o di abbinamento che hai ricevuto.';

  @override
  String get connectPasteLinkLabel => 'Link di invito o di abbinamento';

  @override
  String get connectPasteLinkInvalid =>
      'Questo non è un link di invito o di abbinamento di Control Center. Copia l\'intero link e riprova.';

  @override
  String get connectPasteLinkTarget => 'Si connette a';

  @override
  String get focusModeEnd => 'Termina sessione di concentrazione';

  @override
  String focusModeRemaining(int minutes) {
    return '$minutes min rimanenti';
  }

  @override
  String get demoUnavailableEnvironments =>
      'Gli ambienti eseguono processi reali sull\'host, quindi la demo non ne ha.';

  @override
  String get environmentChecksFailing =>
      'Alcuni controlli non riescono sul server';

  @override
  String get environmentCopied => 'Copiato';

  @override
  String get environmentCopyCommand => 'Copia comando';

  @override
  String get environmentCopyUrl => 'Copia URL';

  @override
  String get environmentDefinition => 'Definizione';

  @override
  String environmentDefinitionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count definizioni',
      one: '1 definizione',
    );
    return '$_temp0';
  }

  @override
  String get environmentDestroy => 'Distruggi';

  @override
  String environmentDestroyBody(String name) {
    return '$name e i suoi dati vengono rimossi. Avvia ne crea uno nuovo.';
  }

  @override
  String get environmentDestroyTitle => 'Distruggere questo ambiente?';

  @override
  String get environmentExec => 'Exec';

  @override
  String get environmentExecTitle => 'Esegui in un servizio';

  @override
  String environmentExitCode(int code) {
    return 'Codice di uscita $code';
  }

  @override
  String get environmentInputNeeded => 'Va configurato sul server';

  @override
  String get environmentKindApp => 'App';

  @override
  String get environmentKindCli => 'CLI';

  @override
  String get environmentKindCompose => 'Compose';

  @override
  String get environmentKindProcess => 'Processo';

  @override
  String get environmentKindTask => 'Attività';

  @override
  String get environmentLaunch => 'Lancia';

  @override
  String get environmentLogsGone => 'Questi log non sono più disponibili.';

  @override
  String environmentLogsTab(String name) {
    return 'Log: $name';
  }

  @override
  String get environmentLogsWaiting => 'In attesa di output';

  @override
  String get environmentMoreActions => 'Altre azioni dell\'ambiente';

  @override
  String get environmentNeedsRecreate =>
      'Una modifica richiede di ricreare questo ambiente.';

  @override
  String get environmentNoStack =>
      'Esegue solo attività del worktree, quindi non c\'è nulla da avviare.';

  @override
  String get environmentOnTheServer => 'Sul server';

  @override
  String get environmentOpenInBrowserVm => 'Apri in Browser (VM)';

  @override
  String get environmentOpenViewer => 'Apri visualizzatore';

  @override
  String get environmentPlacementRig => 'In una VM';

  @override
  String get environmentPreviewTab => 'Ambiente';

  @override
  String get environmentRebuildRelaunch => 'Ricompila e rilancia';

  @override
  String get environmentRecreate => 'Ricrea';

  @override
  String environmentRecreateBody(String name) {
    return '$name viene distrutto e riavviato con le stesse opzioni. I suoi dati vanno persi.';
  }

  @override
  String get environmentRecreateTitle => 'Ricreare questo ambiente?';

  @override
  String environmentResetBody(String name) {
    return '$name torna allo stato di base. I dati creati da allora vanno persi.';
  }

  @override
  String get environmentResetData => 'Reimposta dati';

  @override
  String get environmentResetTitle => 'Reimpostare i dati?';

  @override
  String get environmentRestart => 'Riavvia';

  @override
  String environmentRestarts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count riavvii',
      one: '1 riavvio',
    );
    return '$_temp0';
  }

  @override
  String get environmentRun => 'Esegui';

  @override
  String get environmentRunInTerminal => 'Esegui nel terminale';

  @override
  String get environmentSectionTitle => 'Ambiente';

  @override
  String get environmentService => 'Servizio';

  @override
  String environmentServiceActions(String name) {
    return 'Azioni per $name';
  }

  @override
  String get environmentStartTitle => 'Avvia ambiente';

  @override
  String get environmentStateCrashed => 'Arrestato per errore';

  @override
  String get environmentStatusDegraded => 'Degradato';

  @override
  String get environmentStatusDestroying => 'Distruzione in corso';

  @override
  String get environmentStatusGone => 'Rimosso';

  @override
  String get environmentStatusStopping => 'Arresto in corso';

  @override
  String environmentStopDataLoss(String name) {
    return 'Arrestando $name si perdono i suoi dati, e Avvia non li riporta indietro.';
  }

  @override
  String get environmentStopLoseData => 'Arresta e perdi i dati';

  @override
  String get environmentStopTitle => 'Arrestare questo ambiente?';

  @override
  String get environmentTaskNeverRun => 'Non ancora eseguita';

  @override
  String get environmentsAddCheck => 'Aggiungi controllo';

  @override
  String get environmentsAddOption => 'Aggiungi opzione';

  @override
  String get environmentsAddRole => 'Aggiungi ruolo';

  @override
  String get environmentsAdminOnly =>
      'Solo gli amministratori del workspace possono modificare le definizioni.';

  @override
  String get environmentsAfter => 'Attendi questi componenti';

  @override
  String get environmentsAnchor => 'Ancora';

  @override
  String get environmentsAutoCreate => 'Avvia automaticamente';

  @override
  String get environmentsAutoCreateAll => 'In ogni spazio idoneo';

  @override
  String get environmentsAutoCreateOff => 'Mai';

  @override
  String get environmentsAutoCreatePrs => 'Negli spazi delle pull request';

  @override
  String get environmentsBlank => 'Definizione vuota';

  @override
  String get environmentsCheckFix => 'Comando di correzione';

  @override
  String get environmentsCheckHint => 'Suggerimento';

  @override
  String get environmentsCommandHelp =>
      'Gli argomenti sono separati da spazi. Metti tra virgolette quello che contiene uno spazio.';

  @override
  String environmentsComponentCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count componenti',
      one: '1 componente',
    );
    return '$_temp0';
  }

  @override
  String get environmentsComponentId => 'ID';

  @override
  String get environmentsComposeBuild => 'Compila le immagini all\'avvio';

  @override
  String get environmentsComposeFile => 'File compose';

  @override
  String get environmentsComposeHttp => 'HTTP';

  @override
  String get environmentsComposeNoFile =>
      'Impossibile leggere un file compose. I nomi dei servizi possono comunque stare nella vista JSON.';

  @override
  String get environmentsComposeServices => 'Servizi';

  @override
  String get environmentsComposeServicesHint =>
      'Lascia tutti i servizi deselezionati per eseguirli tutti.';

  @override
  String get environmentsConditionalArgs =>
      'Questo comando ha argomenti condizionali. Modificalo nella vista JSON.';

  @override
  String get environmentsCwdPath => 'Percorso di lavoro';

  @override
  String get environmentsCwdRole => 'Ruolo di lavoro';

  @override
  String get environmentsDeleteBody =>
      'Gli spazi non potranno più avviarlo. Gli ambienti in esecuzione continuano finché non vengono arrestati.';

  @override
  String environmentsDeleteTitle(String name) {
    return 'Eliminare $name?';
  }

  @override
  String get environmentsDescription =>
      'Cosa può avviare ogni spazio e quali attività eseguono i suoi worktree.';

  @override
  String get environmentsDraftFromRepo => 'Crea bozza dal repo';

  @override
  String get environmentsEmpty => 'Ancora nessuna definizione';

  @override
  String get environmentsEnabledWhen => 'Abilitato quando';

  @override
  String get environmentsEndpointRole => 'Ruolo dell\'endpoint';

  @override
  String get environmentsFollowPrHead => 'Segui l\'head della pull request';

  @override
  String get environmentsForkApproval =>
      'Ogni avvio richiede un amministratore';

  @override
  String get environmentsForkDeny => 'Rifiutato';

  @override
  String get environmentsForkPrs => 'Pull request da fork';

  @override
  String get environmentsForkRig => 'Esegui in una VM';

  @override
  String get environmentsIdleStop => 'Arresta dopo minuti di inattività';

  @override
  String get environmentsIsolateHome => 'Dai all\'app una home privata';

  @override
  String get environmentsIssues => 'Correggi questi punti prima di salvare';

  @override
  String environmentsJsonInvalid(String error) {
    return 'JSON non valido: $error';
  }

  @override
  String get environmentsKeepsData => 'Conserva i dati quando viene arrestato';

  @override
  String get environmentsLinkConfirm => 'Collega e approva';

  @override
  String get environmentsLinkFile => 'Collega un file del repo';

  @override
  String get environmentsLinkHelp =>
      'Letto solo dal branch predefinito ed eseguito solo dopo l\'approvazione.';

  @override
  String get environmentsLinkPath => 'Percorso';

  @override
  String get environmentsMaxRunning => 'In esecuzione contemporaneamente';

  @override
  String get environmentsNamingProject => 'Progetto';

  @override
  String get environmentsNamingTemplate => 'Modello del nome';

  @override
  String get environmentsNew => 'Nuova definizione';

  @override
  String get environmentsNewDefinitionName => 'Nuovo ambiente';

  @override
  String get environmentsNoChecks => 'Questa definizione non ha controlli.';

  @override
  String get environmentsNoRuns => 'Ancora nessuna esecuzione di test';

  @override
  String get environmentsOnChange => 'Percorsi da osservare';

  @override
  String get environmentsOptionBool => 'Sì o no';

  @override
  String get environmentsOptionEnum => 'Uno tra';

  @override
  String get environmentsOptionMulti => 'Più di uno tra';

  @override
  String get environmentsOptionValues => 'Valori';

  @override
  String get environmentsPlacement => 'Posizionamento';

  @override
  String get environmentsPlacementHost => 'Sull\'host';

  @override
  String get environmentsPlacementRig => 'In una VM';

  @override
  String get environmentsPrepareTask => 'Attività di preparazione';

  @override
  String get environmentsPrimaryEndpoint => 'Endpoint principale';

  @override
  String get environmentsReadyHttp => 'Pronto quando questo URL risponde';

  @override
  String get environmentsRestartAlways => 'Sempre';

  @override
  String get environmentsRestartNever => 'Mai';

  @override
  String get environmentsRestartOn => 'Riavvia quando cambiano questi percorsi';

  @override
  String get environmentsRestartOnFailure => 'In caso di errore';

  @override
  String get environmentsRestartPolicy => 'Riavvia';

  @override
  String get environmentsRigTtl => 'Durata della VM in ore';

  @override
  String get environmentsRunChecks => 'Esegui di nuovo';

  @override
  String get environmentsRunTest => 'Esegui test';

  @override
  String get environmentsSaved => 'Definizione salvata';

  @override
  String get environmentsSectionComponents => 'Componenti';

  @override
  String get environmentsSectionOptions => 'Opzioni di avvio';

  @override
  String get environmentsSectionSeedFiles => 'File seed';

  @override
  String get environmentsSectionVariables => 'Variabili';

  @override
  String get environmentsSeedHelp =>
      'Un percorso per riga, copiato dal checkout registrato. Le pull request da fork non li ricevono mai.';

  @override
  String get environmentsShellHelp =>
      'Qui i segnaposto non vengono espansi. Leggi invece le variabili CC_ENV_*.';

  @override
  String get environmentsSourceApprove => 'Approva questa versione';

  @override
  String environmentsSourceCurrent(String path) {
    return '$path corrisponde alla versione approvata.';
  }

  @override
  String get environmentsSourceNotice =>
      'La versione approvata resta in esecuzione finché non approvi questa.';

  @override
  String get environmentsTabJson => 'JSON';

  @override
  String get environmentsTabSource => 'Origine';

  @override
  String get environmentsTestHelp =>
      'Esegue un ambiente usa e getta dall\'inizio alla fine: controlla, avvia, attendi che sia pronto, distruggi.';

  @override
  String get environmentsTestSaveFirst => 'Salva prima la definizione.';

  @override
  String get environmentsTimeoutSeconds => 'Timeout in secondi';

  @override
  String get environmentsTitle => 'Ambienti';

  @override
  String get environmentsTriggerArchive =>
      'Prima che il worktree venga eliminato';

  @override
  String get environmentsTriggerChange =>
      'Quando i percorsi osservati cambiano';

  @override
  String get environmentsTriggerCreate => 'Una volta per ambiente';

  @override
  String get environmentsTriggerManual => 'Su richiesta';

  @override
  String get environmentsTriggerProvision => 'Quando viene creato il worktree';

  @override
  String get environmentsTriggerStart => 'A ogni avvio';

  @override
  String get environmentsTriggers => 'Viene eseguita';

  @override
  String get environmentsUnreadable =>
      'Questo client non può leggere questa definizione.';

  @override
  String get environmentsUpdateAvailable => 'Aggiornamento disponibile';

  @override
  String get environmentsUseShell => 'Usa un comando shell';

  @override
  String get environmentsUseSourceWarning =>
      'Lo strumento viene quindi eseguito sul tuo checkout. Trattalo come di sola lettura.';

  @override
  String get environmentsWhenMissing => 'Quando a uno spazio manca';

  @override
  String get environmentsWhenMissingAdd => 'Aggiungilo allo spazio';

  @override
  String get environmentsWhenMissingSkip => 'Saltalo';

  @override
  String get environmentsWhenMissingSource => 'Usa il checkout registrato';

  @override
  String get environmentsUnsupported =>
      'Questo server non supporta gli ambienti.';

  @override
  String get environmentViewerUnavailable =>
      'Nessun visualizzatore: il server non può catturare questa finestra. Consenti la registrazione dello schermo a Control Center sul server.';

  @override
  String get environmentHealthHealthy => 'Integro';

  @override
  String get environmentHealthUnhealthy => 'Non integro';

  @override
  String get environmentTerminalStale =>
      'Questo terminale è stato aperto prima dell\'avvio dell\'ambiente, quindi non ha le sue variabili.';

  @override
  String get environmentTerminalFresh => 'Apri un nuovo terminale';

  @override
  String get environmentsShellStays =>
      'Uno script su più righe resta un comando shell: le righe sono la sua struttura.';

  @override
  String get environmentsOverrides => 'Override del workspace';

  @override
  String get environmentsOverridesHelp =>
      'Le impostazioni del file qui sono di sola lettura. Associa i suoi ruoli ai repo di questo workspace o sovrascrivi qualsiasi campo come JSON.';

  @override
  String get environmentsReposHelp =>
      'I repository usati da questo ambiente, ciascuno associato a un ruolo.';

  @override
  String get environmentsComponentsHelp =>
      'Cosa esegue l\'ambiente, in ordine di avvio.';

  @override
  String get environmentsOptionsHelp =>
      'Scelte proposte all\'avvio dell\'ambiente.';

  @override
  String get environmentsVariablesHelp =>
      'Impostate su attività, processi, app e terminali dello spazio.';

  @override
  String get environmentsChecksHelp =>
      'Ciò che serve all\'host per eseguire questo ambiente.';

  @override
  String get environmentsIdleStopHelp => 'Con 0 non si ferma mai.';

  @override
  String get environmentsAnchorHelp =>
      'Uno spazio con questo repository può avviare l\'ambiente.';

  @override
  String get environmentsRequiredHelp =>
      'L\'ambiente non può funzionare senza.';

  @override
  String get environmentsFollowPrHeadHelp =>
      'Sincronizza e aggiorna quando l\'head della pull request si sposta.';

  @override
  String get environmentsRecordNeedsFix => 'Da correggere';

  @override
  String get environmentsCheckFile => 'File';

  @override
  String get environmentsDiscardBody =>
      'Le modifiche a questa definizione andranno perse.';

  @override
  String get environmentsWorktreeRuns =>
      'Esecuzioni delle attività del worktree';

  @override
  String get environmentsNoWorktreeRuns =>
      'Nessuna attività del worktree è ancora stata eseguita.';

  @override
  String get environmentsLinkRoles => 'Ruoli in questo file';

  @override
  String get environmentsLinkNoFile =>
      'Impossibile leggere quel file dal repo. I ruoli si possono associare dopo il collegamento.';

  @override
  String get guardrailClassHostExecution => 'Eseguire comandi sull\'host';

  @override
  String get guardrailClassControlPlaneWrite =>
      'Modificare spazi, conversazioni ed esecuzioni';

  @override
  String get guardrailClassControlPlaneDelete =>
      'Eliminare spazi, pipeline ed esecuzioni';

  @override
  String get guardrailClassAutomationChange =>
      'Modificare pipeline, trigger e pianificazioni';

  @override
  String get guardrailClassRunStart =>
      'Avviare esecuzioni in altri spazi e pipeline';

  @override
  String get guardrailAlwaysAsks => 'Chiede sempre a una persona';

  @override
  String get environmentUrls => 'URL';

  @override
  String get environmentScripts => 'Script';

  @override
  String get environmentNoneForSpace => 'Nessun ambiente per questo spazio';

  @override
  String get environmentNoneForPr => 'Nessun ambiente per questa pull request';

  @override
  String get environmentSetupBody =>
      'Un ambiente esegue i servizi, gli script e gli URL di un repository per uno spazio. Configuralo una volta e ogni spazio del repository potrà avviarlo.';

  @override
  String get environmentSetUp => 'Configura ambiente';

  @override
  String get environmentEditDefinition => 'Modifica definizione';

  @override
  String get environmentOpenPanel => 'Apri ambiente';

  @override
  String get environmentStatusBlocked => 'Azione richiesta';

  @override
  String get environmentStateInTerminal => 'Nel terminale';

  @override
  String get environmentWaitingInTerminal => 'In attesa di te nel terminale';

  @override
  String get environmentOpenTerminal => 'Apri terminale';

  @override
  String get environmentSignInNeeded => 'Devi accedere';

  @override
  String get environmentDependencyNeeded =>
      'Un componente necessario non è disponibile';

  @override
  String get environmentStartTerminalDone =>
      'Operazione completata qui. L’ambiente è ancora in avvio';

  @override
  String get environmentContinueInTerminal => 'Continua nel terminale';

  @override
  String get environmentStartTerminalHint =>
      'Lo strumento ha bisogno di te in un terminale per una password o una domanda. L’avvio prosegue al termine.';

  @override
  String get environmentStartTerminalReason =>
      'Questo terminale si è aperto perché l’avvio ha bisogno di te';

  @override
  String get environmentStartTerminalTab => 'Configurazione ambiente';

  @override
  String get environmentsNothingRunning =>
      'Niente è in esecuzione da questa definizione.';

  @override
  String get searchPoliciesHint => 'Cerca criteri...';

  @override
  String get noPoliciesMatch => 'Nessun criterio corrisponde alla ricerca';

  @override
  String get memoryPolicyActive => 'Attivo';

  @override
  String get memoryFactType => 'Tipo';

  @override
  String get memoryTimesRecalled => 'Richiami';

  @override
  String get memorySourceFacts => 'Fatti di origine';

  @override
  String get spaceSetupLogs => 'Log di configurazione';

  @override
  String get claudeCompactionTitle => 'Compattazione';

  @override
  String get claudeCompactionDescription =>
      'Come Claude Code mantiene le conversazioni lunghe entro la finestra di contesto.';

  @override
  String get claudeAutoCompactLabel => 'Compatta automaticamente dopo';

  @override
  String claudeAutoCompactHint(String min, String max) {
    return 'Token, da $min a $max. Lascia vuoto per usare il valore predefinito di Claude Code.';
  }

  @override
  String claudeAutoCompactInvalid(String min, String max) {
    return 'Inserisci un numero da $min a $max.';
  }

  @override
  String get claudeIdleCompactLabel => 'Compatta le conversazioni inattive';

  @override
  String claudeIdleCompactDescription(String threshold) {
    return 'Compatta una conversazione oltre $threshold token poco prima che la sua cache dei prompt scada, così riprenderla costa meno. Ogni compattazione consuma il tuo piano.';
  }

  @override
  String get claudeCompactionSaveFailed =>
      'Impossibile salvare questa impostazione.';

  @override
  String get navDesktopApp => 'App desktop';

  @override
  String get desktopAppSettingsSubtitle =>
      'L\'icona nell\'area di notifica, la chiusura della finestra e l\'apertura al login.';

  @override
  String get desktopSectionMenuBar => 'Barra dei menu';

  @override
  String get desktopSectionTray => 'Area di notifica';

  @override
  String get desktopTrayTitleMac => 'Mostra nella barra dei menu';

  @override
  String get desktopTrayTitle => 'Mostra nell\'area di notifica';

  @override
  String get desktopTraySubtitle =>
      'Stato, cosa c\'è da gestire, i tuoi spazi e l\'utilizzo dell\'abbonamento, a portata di clic.';

  @override
  String get desktopTrayMissingTitle => 'Nessuna area di notifica trovata';

  @override
  String get desktopTrayMissingBody =>
      'Questo desktop non mostra le icone nell\'area di notifica. Su GNOME, installa l\'estensione AppIndicator, poi riavvia Control Center.';

  @override
  String get desktopSectionClosing => 'Chiusura della finestra';

  @override
  String get desktopCloseTitle => 'Quando chiudi la finestra';

  @override
  String get desktopCloseKeepRunning => 'Lascia in esecuzione';

  @override
  String get desktopCloseQuit => 'Esci';

  @override
  String get desktopCloseKeepRunningSubtitleMac =>
      'Agenti e notifiche continuano a funzionare. Riapri la finestra dal Dock o dalla barra dei menu.';

  @override
  String get desktopCloseKeepRunningSubtitle =>
      'Agenti e notifiche continuano a funzionare. Riapri la finestra dall\'icona nell\'area di notifica.';

  @override
  String get desktopCloseQuitSubtitle =>
      'Chiudendo la finestra esci da Control Center. Le notifiche si interrompono finché non lo riapri.';

  @override
  String get desktopCloseNeedsTray =>
      'Attiva l\'icona nell\'area di notifica per lasciare Control Center in esecuzione con la finestra chiusa.';

  @override
  String get desktopSectionDictation => 'Detta ovunque';

  @override
  String get desktopDictationShortcutTitle => 'Scorciatoia';

  @override
  String get desktopDictationShortcutSubtitle =>
      'Premila in qualsiasi app per avviare la dettatura, e di nuovo per inserire il testo dove si trova il cursore.';

  @override
  String get desktopDictationRecord => 'Registra scorciatoia';

  @override
  String get desktopDictationRecording => 'Premi una scorciatoia…';

  @override
  String get desktopDictationClear => 'Rimuovi scorciatoia';

  @override
  String get desktopDictationInvalid =>
      'Combina un tasto modificatore con una lettera, una cifra o Spazio, oppure usa un tasto funzione.';

  @override
  String get desktopDictationReserved =>
      'Il sistema o la maggior parte delle app usa già questa combinazione. Scegline un\'altra.';

  @override
  String get desktopDictationUnsupported =>
      'Questo sistema non consente alle app di mantenere una scorciatoia mentre un\'altra app è in primo piano.';

  @override
  String get desktopDictationPermissionTitle =>
      'Consenti a Control Center di scrivere in altre app';

  @override
  String get desktopDictationPermissionBody =>
      'macOS chiede l\'autorizzazione Accessibilità prima che un\'app possa scrivere in un\'altra. Senza, il testo dettato viene copiato e lo incolli tu.';

  @override
  String get desktopDictationPermissionAction => 'Richiedi autorizzazione';

  @override
  String get desktopDictationCopyOnly =>
      'Su questo sistema, il testo dettato viene copiato negli appunti perché tu lo incolli.';

  @override
  String get dictationHudInserted => 'Inserito';

  @override
  String get dictationHudCopied => 'Copiato. Incollalo dove ti serve.';

  @override
  String get dictationHudNothingHeard => 'Nessun audio rilevato';

  @override
  String get dictationHudCancel => 'Annulla dettatura';

  @override
  String get dictationHudStop => 'Interrompi e inserisci';

  @override
  String desktopDictationTaken(String shortcut) {
    return '$shortcut è già usata da un\'altra app o dal sistema. Registrane un\'altra.';
  }

  @override
  String get desktopSectionLogin => 'Avvio';

  @override
  String get desktopLoginTitle => 'Apri al login';

  @override
  String get desktopLoginSubtitle =>
      'Avvia Control Center quando accedi, così le notifiche arrivano fin da subito.';

  @override
  String get desktopLoginUnsupported =>
      'Questo sistema non supporta l\'apertura delle app al login.';

  @override
  String get desktopLoginNeedsApproval =>
      'Consenti Control Center in Elementi login per completare l\'attivazione.';

  @override
  String get desktopLoginOpenLoginItems => 'Apri Elementi login';

  @override
  String get desktopLoginRefused =>
      'Il sistema non ha accettato la modifica. Potrebbe gestirla il tuo amministratore.';

  @override
  String get desktopLoginStartHiddenTitle => 'Avvia in background';

  @override
  String get desktopLoginStartHiddenSubtitleMac =>
      'Al login si apre senza finestra. Lo trovi nel Dock o nella barra dei menu.';

  @override
  String get desktopLoginStartHiddenSubtitle =>
      'Al login si apre senza finestra. Lo trovi nell\'area di notifica.';

  @override
  String get desktopLoginStartHiddenNeedsTray =>
      'Richiede l\'icona nell\'area di notifica, così c\'è un modo per aprire la finestra.';

  @override
  String get closeToTrayPromptTitle => 'Lasciare Control Center in esecuzione?';

  @override
  String get closeToTrayPromptBody =>
      'Con la finestra chiusa, gli agenti continuano a lavorare e le notifiche continuano ad arrivare. Riaprila dall\'icona nell\'area di notifica. Puoi cambiare questa scelta in Impostazioni → App desktop.';

  @override
  String get closeToTrayPromptQuit => 'Esci';

  @override
  String get closeToTrayPromptKeepRunning => 'Lascia in esecuzione';

  @override
  String get trayStatusOffline => 'Offline';

  @override
  String get trayStatusReconnecting => 'Riconnessione…';

  @override
  String trayStatusNeedsYou(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count da gestire',
      one: '1 da gestire',
    );
    return '$_temp0';
  }

  @override
  String trayStatusWorking(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count al lavoro',
      one: '1 al lavoro',
    );
    return '$_temp0';
  }

  @override
  String get trayStatusAllQuiet => 'Tutto tranquillo';

  @override
  String trayTooltip(String status) {
    return 'Control Center · $status';
  }

  @override
  String trayMenuSpaceQuestions(String space, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count domande',
      one: '1 domanda',
    );
    return '$space · $_temp0';
  }

  @override
  String trayApprovalsWaiting(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count approvazioni in attesa',
      one: '1 approvazione in attesa',
    );
    return '$_temp0';
  }

  @override
  String get trayMenuOpen => 'Apri Control Center';

  @override
  String get trayMenuSettings => 'Impostazioni…';

  @override
  String get trayMenuQuit => 'Esci da Control Center';

  @override
  String get trayPanelNoWorkspace =>
      'Apri Control Center per scegliere uno spazio di lavoro.';

  @override
  String get trayPanelOpenApp => 'Apri Control Center';

  @override
  String get trayPanelSettings => 'Impostazioni dell\'app desktop';

  @override
  String get trayPanelNeedsYou => 'Da gestire';

  @override
  String get trayPanelApprovals => 'Approvazioni';

  @override
  String get trayPanelSpaces => 'Spazi';

  @override
  String get trayPanelNoSpaces => 'Ancora nessuno spazio.';

  @override
  String trayPanelAllSpaces(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tutti i $count spazi',
      one: 'Tutti gli spazi',
    );
    return '$_temp0';
  }

  @override
  String get trayPanelUsage => 'Utilizzo';

  @override
  String get trayPanelSwitchWorkspace => 'Cambia spazio di lavoro';

  @override
  String signInToProvider(String provider) {
    return 'Accedi a $provider';
  }

  @override
  String get linearConnectAutomation => 'Collega Linear per l\'automazione';

  @override
  String signInOpeningBrowser(String provider) {
    return 'Apertura di $provider nel browser…';
  }

  @override
  String get signInFailedTitle => 'Accesso non completato';

  @override
  String get signInReopenPage => 'Riapri la pagina di accesso';

  @override
  String get signInCodePrompt =>
      'Conferma nel browser, poi inserisci il codice che mostra.';

  @override
  String get signInCodeMalformed =>
      'Non sembra un codice di accesso. I codici hanno 8 lettere e cifre.';

  @override
  String get signInCodeDeepLinkHint =>
      'Se il browser propone di aprire Control Center, consenti e non dovrai digitare il codice.';

  @override
  String signInSucceeded(String provider, String account) {
    return 'Accesso a $provider eseguito come $account';
  }

  @override
  String signInSucceededNoAccount(String provider) {
    return 'Accesso a $provider eseguito';
  }

  @override
  String get signInErrorExpired => 'Questo accesso è scaduto. Ricomincia.';

  @override
  String signInErrorAccessDenied(String provider) {
    return 'L\'accesso a $provider è stato annullato o negato.';
  }

  @override
  String signInErrorScopeMismatch(String provider) {
    return '$provider ha concesso meno autorizzazioni di quelle che servono a Control Center. Accedi di nuovo e approva tutte le autorizzazioni.';
  }

  @override
  String get signInErrorInvalidCode =>
      'Questo codice non corrisponde a questo accesso. Controllalo e riprova.';

  @override
  String get signInErrorTooManyCodes =>
      'Troppi codici errati. Avvia di nuovo l\'accesso.';

  @override
  String get signInErrorStaleRequest =>
      'Questo accesso non è più aperto: è stato annullato, usato o sostituito. Avvialo di nuovo.';

  @override
  String get signInErrorInvalidRequest =>
      'Il server non è riuscito a leggere questa richiesta di accesso. Avviala di nuovo.';

  @override
  String get signInErrorRateLimited =>
      'Troppe richieste in questo momento. Attendi un po’, poi riprova.';

  @override
  String signInErrorStoreFailed(String provider) {
    return '$provider ha accettato l\'accesso, ma il server non è riuscito a salvarlo. Riprova.';
  }

  @override
  String signInErrorProviderUnavailable(String provider) {
    return '$provider non risponde al momento. Riprova tra qualche minuto.';
  }

  @override
  String signInErrorExchangeFailed(String provider) {
    return '$provider ha accettato l\'accesso, ma il server non è riuscito a completarlo. Riprova.';
  }

  @override
  String signInErrorMisconfigured(String provider) {
    return 'L\'app $provider di questo server è configurata in modo errato. Chiedi al proprietario del server di controllare Impostazioni → Server → Accesso single sign-on.';
  }

  @override
  String signInErrorNeedsSignIn(String provider) {
    return 'Il tuo accesso a $provider è scaduto. Accedi di nuovo per continuare a lavorare a tuo nome.';
  }

  @override
  String signInErrorNotInstalled(String provider) {
    return 'L\'app $provider non è installata dove serve. Installala e riprova.';
  }

  @override
  String get signInErrorTeamBoundElsewhere =>
      'Questo workspace Slack è già collegato a un altro server Control Center.';

  @override
  String get signInErrorNotAdmin =>
      'Solo un amministratore o proprietario del workspace Slack può collegarlo a Control Center la prima volta. Chiedi a uno di loro di aggiungere l\'app.';

  @override
  String signInErrorSuspended(String provider) {
    return 'L\'app $provider è sospesa. Riattivala su $provider e riprova.';
  }

  @override
  String get signInErrorInstallBlocked =>
      'Control Center Connect ha bloccato questo server. Contatta chi gestisce il tuo server Connect.';

  @override
  String get signInErrorUnknown =>
      'L\'accesso non è riuscito per un motivo che il server non ha indicato. Riprova.';

  @override
  String get signInPhishingTitle => 'Accesso non avviato qui';

  @override
  String get signInPhishingBody =>
      'Questo accesso non è stato avviato da questa app. Se qualcuno ti ha inviato questo link, non continuare.';

  @override
  String get signInPhishingDetail =>
      'Non è stato inviato nulla. Completare un accesso avviato da qualcun altro collegherebbe il tuo account al suo server.';

  @override
  String signInRequiredTitle(String provider) {
    return 'Serve l’accesso a $provider';
  }

  @override
  String signInRequiredBody(String provider) {
    return 'Questa azione viene eseguita a tuo nome su $provider e non hai effettuato l\'accesso. Accedi e riprova.';
  }

  @override
  String signInRequiredBanner(String provider) {
    return 'Non hai effettuato l\'accesso a $provider. Tutto ciò che fai qui viene eseguito a tuo nome, quindi accedi prima.';
  }

  @override
  String signInUnavailable(String provider) {
    return 'L\'accesso a $provider non è ancora configurato su questo server.';
  }

  @override
  String get githubInstallations => 'Installazioni dell\'app GitHub';

  @override
  String get githubInstallationsDescription =>
      'Dove è installata l\'app GitHub, tra gli account a cui appartengono i repository di questo spazio di lavoro.';

  @override
  String get githubInstallationsEmpty =>
      'L\'app GitHub non è installata su nessun account a cui appartengono i repository di questo spazio di lavoro.';

  @override
  String get githubInstallApp => 'Installa l\'app GitHub';

  @override
  String get githubInstallationSuspended => 'Sospesa';

  @override
  String get linearAutomationTitle => 'Automazione Linear';

  @override
  String get linearAutomationHint =>
      'Permette ad agenti e pipeline di questo spazio di lavoro di agire in Linear come app anziché come persona. La collegano gli amministratori dello spazio.';

  @override
  String linearAutomationConnectedAs(String account) {
    return 'Collegato a $account';
  }

  @override
  String get connectModeHosted => 'Usa le app di Control Center';

  @override
  String get connectModeHostedDisclosure =>
      'Gli accessi passano da Control Center Connect. Connect sigilla ogni accesso in modo che solo questo server possa aprirlo, emette token GitHub limitati a un solo repository, non conserva alcuna chiave di repository e non riceve mai il tuo codice sorgente.';

  @override
  String get connectModeOwn => 'Usa le mie app';

  @override
  String get connectModeOwnHint =>
      'Registra tu stesso le app GitHub, Google e Linear in Impostazioni → Server → Accesso single sign-on, e collega l\'app Slack di ciascuno spazio di lavoro in Spazio di lavoro → Integrazioni, dove uno spazio di lavoro può anche scegliere le proprie app o Connect. «Crea la mia app GitHub» configura GitHub in un solo passaggio.';

  @override
  String get connectModeCustom => 'Usa un server Connect personalizzato';

  @override
  String get connectModeCustomHint =>
      'La tua organizzazione gestisce un proprio server Connect. Gli accessi passano da lì invece che da quello di Control Center.';

  @override
  String get connectModeUnset => 'Non ancora configurato';

  @override
  String get connectCustomUrlLabel => 'URL del server Connect';

  @override
  String get connectCustomUrlInvalid =>
      'Inserisci un indirizzo HTTPS, ad esempio https://connect.example.com.';

  @override
  String get connectCustomUrlLoopbackHint =>
      'L\'HTTP semplice raggiunge solo un Connect su questo computer. Usa HTTPS per qualsiasi cosa in rete.';

  @override
  String get connectErrorHostedUnprovisioned =>
      'Le app ospitate di Control Center non sono ancora disponibili in questa build. Usa le tue app o un server Connect personalizzato.';

  @override
  String get connectErrorSignature =>
      'La configurazione di Connect non ha superato il controllo della firma. Gli accessi tramite Connect sono sospesi finché non viene verificata di nuovo.';

  @override
  String get connectErrorRollback =>
      'Connect ha fornito una configurazione più vecchia di quella già vista da questo server, quindi è stata rifiutata. Gli accessi tramite Connect sono sospesi.';

  @override
  String get connectErrorUnreachable =>
      'Questo server non riesce a raggiungere Connect al momento. Gli accessi che lo usano non riusciranno finché non torna disponibile.';

  @override
  String get connectErrorInstallBlocked =>
      'Connect ha bloccato l\'ID di installazione di questo server. Contatta chi gestisce il tuo server Connect.';

  @override
  String get connectErrorPinsChanged => 'Le app di Connect sono cambiate';

  @override
  String get connectErrorProtocol =>
      'Connect ha risposto in un modo che questo server non capisce. Aggiorna il server o controlla l\'URL di Connect.';

  @override
  String get connectErrorUnknown =>
      'Connect ha segnalato un problema senza spiegarlo. Esegui un test per riprovare.';

  @override
  String get connectPinsConfirmHint =>
      'Il tuo server Connect ora indica app GitHub, Google, Linear o Slack diverse da quelle che questo server ha fissato al primo utilizzo. Fidati solo se il suo operatore te l\'ha preannunciato.';

  @override
  String get connectConfirmPins => 'Considera attendibili le nuove app';

  @override
  String get connectStale =>
      'La configurazione in uso è più vecchia del previsto. Esegui un test per aggiornarla.';

  @override
  String get connectLaneSourceOwn => 'App propria';

  @override
  String get connectLaneSourceConnect => 'Connect';

  @override
  String get connectLaneSourceOff => 'Disattivato';

  @override
  String get connectTitle => 'Control Center Connect';

  @override
  String get connectDescription =>
      'Di chi sono le app che questo server usa per GitHub, Google Calendar, Linear, Slack e la ricerca di GIF.';

  @override
  String get connectFactMode => 'App di accesso';

  @override
  String get connectHealthDown => 'Non funziona';

  @override
  String get connectLocked =>
      'CC_CONNECT_URL nell\'ambiente di questo server imposta questo valore. Modificalo lì e riavvia il server.';

  @override
  String get connectLanesTitle => 'Dove avviene ogni accesso';

  @override
  String get connectLanesDescription =>
      'Per il suo provider, un’app propria ha sempre la precedenza su Connect.';

  @override
  String get connectServerGroup => 'Questo server';

  @override
  String get connectInstallId => 'ID di installazione';

  @override
  String get connectInstallIdHint =>
      'Identifica questo server presso Connect. Fornisci l\'ID al proprietario di un\'organizzazione o all\'operatore Connect che lo chiede.';

  @override
  String get connectInstallIdEmpty =>
      'Viene assegnato la prima volta che questo server usa Connect.';

  @override
  String get connectTestOk => 'Connect funziona.';

  @override
  String get connectRotateKey => 'Ruota la chiave';

  @override
  String get connectRotateKeyTitle =>
      'Ruotare la chiave Connect di questo server?';

  @override
  String get connectRotateKeyBody =>
      'Questo server riceve una nuova chiave e un nuovo ID di installazione, e l’ID precedente viene ritirato presso Connect: gli accessi cifrati con esso e la vecchia chiave smettono di funzionare lì, quindi tutti quelli che hanno effettuato l’accesso tramite Connect dovranno accedere di nuovo. I token già rilasciati restano validi fino alla scadenza. Gli accessi tramite le tue app non sono interessati. Se Connect non è raggiungibile, non cambia nulla e puoi riprovare.';

  @override
  String get connectRotateKeyDone =>
      'Chiave ruotata. Chi ha effettuato l’accesso tramite Connect deve accedere di nuovo.';

  @override
  String get connectCliLabel => 'Da un terminale';

  @override
  String get onboardingStepSignIn => 'Accesso';

  @override
  String get onboardingStepTickets => 'Ticket';

  @override
  String get onboardingTicketsTitle => 'Dove sono conservati i tuoi ticket?';

  @override
  String get onboardingTicketsSubtitle =>
      'Tieni i ticket in Control Center oppure lavora su quelli che il tuo team ha già in Linear. Con Linear, accedi così ciò che fai lì viene fatto a tuo nome. Puoi cambiarlo in seguito in Impostazioni → Spazio di lavoro → Integrazioni.';

  @override
  String get onboardingConnectTitle => 'Scegli come accedono le persone';

  @override
  String get onboardingConnectSubtitle =>
      'Control Center lavora con GitHub, Google Calendar, Linear, Slack e la ricerca di GIF tramite app registrate presso ciascun provider. Scegli di chi sono le app che usa questo server. Puoi cambiarlo in seguito in Impostazioni → Server → Accesso single sign-on.';

  @override
  String get onboardingConnectOwnNext =>
      'Crea ora un’app GitHub per questo server, oppure aggiungi le tue app in seguito in Impostazioni → Server → Accesso single sign-on.';

  @override
  String get providerServiceApiKey => 'Chiave API di servizio';

  @override
  String get providerAppPartial => 'Configurazione non completata';

  @override
  String providerAppMissingFields(String fields) {
    return 'Manca ancora: $fields. Finché tutti i campi non sono impostati, gli accessi per questo provider vengono rifiutati invece di passare da Connect.';
  }

  @override
  String get providerAppsGroupSignInLinearDescription =>
      'L\'ID client fa accedere i membri. La chiave API di servizio permette a questo server di leggere e scrivere in Linear in autonomia.';

  @override
  String get providerCallbackUrls => 'URL di callback';

  @override
  String get providerCallbackUrlHint =>
      'Registrala presso il provider esattamente come mostrata.';

  @override
  String get providerAppCreateGitHubTitle => 'Crea un\'app GitHub';

  @override
  String get providerAppCreateGitHubHint =>
      'GitHub registra un\'app con le autorizzazioni e il callback giusti, poi consegna le sue credenziali a questo server. Niente da copiare a mano.';

  @override
  String get providerAppCreateGitHub => 'Crea la mia app GitHub';

  @override
  String get providerAppCreateGitHubOrg => 'Organizzazione (facoltativo)';

  @override
  String get providerAppCreateGitHubOrgHint =>
      'Lascia vuoto per creare l’app nel tuo account GitHub. Per crearla in un’organizzazione serve un proprietario di quell’organizzazione.';

  @override
  String get providerAppSignInReady => 'Le persone possono accedere.';

  @override
  String get chatLinkWaiting => 'In attesa del tuo messaggio diretto…';

  @override
  String chatLinkClaimTitle(String provider) {
    return 'È il tuo account $provider?';
  }

  @override
  String chatLinkClaimBody(String provider) {
    return 'Questo account ha inviato il tuo codice al bot. Conferma solo se è tuo: una volta collegato, ciò che invia in $provider agisce come te in questo spazio di lavoro.';
  }

  @override
  String get chatLinkDecline => 'Rifiuta';

  @override
  String chatLinkDeclined(String provider) {
    return 'Non è stato collegato nulla. Ottieni un nuovo codice se vuoi ancora collegare il tuo account $provider.';
  }

  @override
  String get chatLinkNewCode => 'Ottieni un nuovo codice';

  @override
  String signInAddControlCenter(String provider) {
    return 'Aggiungi Control Center a $provider';
  }

  @override
  String signInAddedControlCenter(String workspace) {
    return 'Control Center è stato aggiunto a $workspace';
  }

  @override
  String chatSharedAppHint(String provider) {
    return 'Installa l\'app condivisa di Control Center nel tuo spazio di lavoro $provider. Non c\'è nessuna app da creare né alcun token da incollare.';
  }

  @override
  String chatAddToProvider(String provider) {
    return 'Aggiungi a $provider';
  }

  @override
  String get chatSharedAppConnected =>
      'Funziona con l\'app condivisa di Control Center, quindi qui non ci sono token né impostazioni del bot da gestire.';

  @override
  String get chatTicketDraftsTitle => 'Bozze di ticket dalla chat';

  @override
  String get chatTicketDraftsDescription =>
      'Una bozza diventa un ticket nel backlog solo quando la crei qui. Le bozze lasciate in sospeso vengono eliminate dopo un giorno.';

  @override
  String chatTicketDraftFrom(String provider) {
    return 'Da $provider';
  }

  @override
  String get chatTicketDraftCreate => 'Crea ticket';

  @override
  String chatTicketDraftCreated(String key) {
    return '$key creato';
  }

  @override
  String workspaceProviderAppMissingFields(String fields) {
    return 'Mancano ancora: $fields. Finché non sono compilati tutti i campi, questo provider è disattivato in questo workspace. Non ricorre all\'app di questo server.';
  }

  @override
  String get workspaceProviderAppClientChangeHint =>
      'Se cambi app, tutti nel workspace vengono disconnessi. Dovranno accedere di nuovo con la nuova.';

  @override
  String get workspaceProviderAppKlipyKey => 'Chiave dell\'app';

  @override
  String get workspaceProviderAppKlipyHint =>
      'La ricerca di GIF in questo workspace usa questa chiave.';

  @override
  String get settingsWorkspaceIntegrations => 'Integrazioni';

  @override
  String get settingsWorkspaceIntegrationsDescription =>
      'Hosting del codice, ticket, calendario, chat e ricerca GIF in questo spazio di lavoro, e le app con cui accedono.';

  @override
  String get workspaceConnectDescription =>
      'Quali app usa questo spazio di lavoro per GitHub, Google Calendar, Linear, Slack e la ricerca GIF. Salvo che un amministratore scelga diversamente, segue questo server.';

  @override
  String get workspaceConnectModeInherit => 'Come questo server';

  @override
  String get workspaceConnectInheritHosted =>
      'Questo server usa le app di Control Center.';

  @override
  String workspaceConnectInheritCustom(String url) {
    return 'Questo server usa il server Connect in $url.';
  }

  @override
  String get workspaceConnectInheritOwn => 'Questo server usa le proprie app.';

  @override
  String get workspaceConnectInheritUnset =>
      'Il proprietario del server non ha ancora scelto, quindi si applicano le app del server.';

  @override
  String get workspaceConnectOwnHint =>
      'Vengono usate solo le app di questo spazio di lavoro. Aggiungine una per ciascuna qui sotto, accanto al suo provider. Un provider senza app qui è disattivato; al suo posto non vengono usate le app di questo server né Connect.';

  @override
  String get workspaceConnectCustomUrlHint =>
      'Solo HTTPS. Gli indirizzi di una rete privata o locale vengono rifiutati.';

  @override
  String get workspaceConnectLocked =>
      'CC_CONNECT_URL nell\'ambiente di questo server stabilisce dove vanno gli accessi, quindi questo spazio di lavoro non può scegliere un Connect proprio. Può seguire questo server oppure usare le proprie app.';

  @override
  String get workspaceConnectSwitchTitle =>
      'Cambiare le app di accesso di questo spazio di lavoro?';

  @override
  String get workspaceConnectSwitchBody =>
      'Tutti in questo spazio di lavoro devono accedere di nuovo a GitHub, Linear e Google Calendar tramite le nuove app. Gli accessi fatti con le app attuali smetteranno di funzionare qui.';

  @override
  String get workspaceConnectSwitchAction => 'Cambia app';

  @override
  String get workspaceConnectLanesDescription =>
      'Segue la scelta sopra. Un provider non ricade mai su un\'altra app.';

  @override
  String get workspaceConnectLaneWorkspaceOwn => 'App dello spazio di lavoro';

  @override
  String get workspaceConnectLaneServerOwn => 'App del server';

  @override
  String get workspaceGitHubAppTitle => 'App GitHub';

  @override
  String get workspaceGitHubAppOwnDescription =>
      'L\'app propria di questo spazio di lavoro agisce per i suoi repository e fa accedere i membri. Non ricade mai sull\'app di questo server né su Connect.';

  @override
  String get workspaceGitHubAppSharedDescription =>
      'Questo spazio di lavoro usa l\'app GitHub fornita dalle sue app di accesso. Installala sugli account a cui appartengono i tuoi repository.';

  @override
  String get workspaceGitHubAppActingTitle =>
      'Agisce per questo spazio di lavoro';

  @override
  String get workspaceGitHubAppActingDescription =>
      'Il bot dell\'app commenta, esamina e interroga le pull request nei repository di questo spazio di lavoro.';

  @override
  String workspaceOwnAppTitle(String provider) {
    return 'App $provider';
  }

  @override
  String workspaceOwnAppDescription(String provider) {
    return 'Accessi e richieste $provider in questo spazio di lavoro usano solo questa app.';
  }

  @override
  String get workspaceGifsTitle => 'GIF';

  @override
  String get workspaceGifsSourceWorkspaceOwn =>
      'La ricerca GIF usa la chiave Klipy di questo spazio di lavoro.';

  @override
  String get workspaceGifsSourceServerOwn =>
      'La ricerca GIF usa la chiave Klipy di questo server.';

  @override
  String get workspaceGifsSourceConnect =>
      'La ricerca GIF passa per Control Center Connect.';

  @override
  String get workspaceGifsSourceOff =>
      'La ricerca GIF è disattivata in questo spazio di lavoro.';

  @override
  String openOnForge(String forge) {
    return 'Apri su $forge';
  }

  @override
  String prFilesTruncatedNotice(String forge, int count) {
    return 'Vengono mostrati i primi $count file. $forge non elenca gli altri.';
  }

  @override
  String get connectForgeToLoadPrs =>
      'Collega un servizio di hosting del codice per caricare le pull request';

  @override
  String get connectForgeHint =>
      'Collega GitHub, GitLab o Bitbucket in Impostazioni → Tu → Profilo';

  @override
  String get addForgeRepoPrompt =>
      'Aggiungi almeno un repository su GitHub, GitLab o Bitbucket per vedere le pull request';

  @override
  String get composePrNoForgeRepo => 'Nessun repository ospitato selezionato';

  @override
  String get composePrNoForgeRepoHint =>
      'Seleziona uno spazio di lavoro con un repository su GitHub, GitLab o Bitbucket per aprire una pull request.';

  @override
  String composePrForgeNotConnected(String forge) {
    return 'Collega $forge per aprire una pull request in questo repository';
  }

  @override
  String connectionNeedsSignInAs(String provider, String account) {
    return 'Il tuo accesso a $provider come $account è scaduto. Accedi di nuovo.';
  }

  @override
  String get connectionPaused =>
      'In pausa: il servizio di accesso di questo spazio di lavoro è cambiato';

  @override
  String connectionUnreachable(String provider) {
    return 'Impossibile raggiungere $provider al momento. Nuovo tentativo in corso.';
  }

  @override
  String get forgeSignInBannerPausedBody =>
      'Il tuo accesso viene conservato e tornerà a funzionare quando il servizio sarà di nuovo disponibile. Un admin dello spazio di lavoro può controllare la configurazione dell\'accesso in Integrazioni.';

  @override
  String get signInErrorAttemptUnknown =>
      'Il server è stato riavviato. Ricomincia l\'accesso.';

  @override
  String signInUnavailableNotConfigured(String provider) {
    return 'L\'accesso con $provider non è configurato per questo spazio di lavoro.';
  }

  @override
  String signInUnavailableMisconfigured(String provider, String error) {
    return 'L\'accesso con $provider è configurato in modo errato: $error';
  }

  @override
  String signInUnavailableOwnAppMissing(String provider) {
    return 'Questo spazio di lavoro usa app proprie, ma non ha un\'app per $provider.';
  }

  @override
  String signInUnavailableConnectUnprovisioned(String provider) {
    return 'Questa build non può verificare Control Center Connect, quindi l\'accesso con $provider è disattivato.';
  }

  @override
  String get signInUnavailableConnectPinsPending =>
      'Il servizio di accesso di questo spazio di lavoro ha cambiato identità. Un admin deve confermarla.';

  @override
  String get signInUnavailableConnectUnreachable =>
      'Impossibile raggiungere il servizio di accesso di questo spazio di lavoro al momento.';

  @override
  String get signInUnavailableConnectUrlInvalid =>
      'L\'indirizzo del servizio di accesso di questo spazio di lavoro manca o non è valido.';

  @override
  String get signInUnavailableBlockedByEnvironment =>
      'L\'operatore del server ha fissato il servizio di accesso, quindi la scelta di questo spazio di lavoro non si applica.';

  @override
  String signInUnavailableLaneNotOffered(String provider) {
    return 'Il servizio di accesso di questo spazio di lavoro non offre $provider.';
  }

  @override
  String get signInOpenIntegrations => 'Apri integrazioni';

  @override
  String get signInOpenServerSettings => 'Apri impostazioni di accesso';

  @override
  String forgeTokenRequiredBody(String provider) {
    return 'Questa azione viene eseguita a tuo nome su $provider e non hai aggiunto un token. Aggiungine uno, poi riprova.';
  }

  @override
  String disconnectProviderTitle(String provider) {
    return 'Disconnettere $provider?';
  }

  @override
  String disconnectProviderBody(String provider) {
    return 'Dovrai collegare di nuovo $provider per lavorare sui suoi repository.';
  }

  @override
  String disconnectScopeWorkspaceBody(String provider) {
    return 'Questo disconnette $provider solo in questo spazio di lavoro. Gli altri spazi di lavoro mantengono la propria connessione.';
  }

  @override
  String disconnectScopeGlobalBody(String provider) {
    return 'Questo disconnette $provider in ogni spazio di lavoro che condivide questa connessione.';
  }

  @override
  String disconnectedFromWorkspace(String provider) {
    return '$provider disconnesso da questo spazio di lavoro';
  }

  @override
  String disconnectedFromAllWorkspaces(String provider) {
    return '$provider disconnesso da tutti gli spazi di lavoro';
  }

  @override
  String repoAccessInstallTitle(String owner) {
    return 'Installa la GitHub App su $owner';
  }

  @override
  String repoAccessInstallBody(String repos) {
    return 'L\'automazione non può raggiungere $repos finché l\'App non è installata lì.';
  }

  @override
  String repoAccessSelectTitle(String repos) {
    return 'Aggiungi $repos ai repository della GitHub App';
  }

  @override
  String get repoAccessSelectBody =>
      'L\'App è installata su questo account ma non vede ancora questi repository.';

  @override
  String get repoAccessChooseRepos => 'Scegli i repository';

  @override
  String get repoAccessSuspendedTitle =>
      'Installazione della GitHub App sospesa';

  @override
  String repoAccessSuspendedBody(String repos) {
    return 'L\'automazione per $repos è in pausa finché un proprietario dell\'account non riprende l\'installazione su GitHub.';
  }

  @override
  String get repoAccessAutomationPausedTitle => 'L\'automazione è in pausa';

  @override
  String repoAccessOwnerCannotSeeBody(String repos) {
    return 'La persona responsabile dell\'automazione di questo spazio di lavoro non vede più $repos, quindi lì non viene eseguito nulla a suo nome.';
  }

  @override
  String repoAccessOwnerNotSignedInBody(String repos) {
    return 'La persona responsabile dell\'automazione di questo spazio di lavoro non ha effettuato l\'accesso alla forge, quindi l\'automazione per $repos attende finché non accede.';
  }

  @override
  String repoAccessTransient(String repos) {
    return 'Impossibile verificare l\'accesso a $repos. Nuovo tentativo in corso.';
  }

  @override
  String repoAccessAskAdmins(String admins) {
    return 'Chiedi a $admins di risolverlo.';
  }

  @override
  String get repoAccessAskAnAdmin =>
      'Chiedi a un admin dello spazio di lavoro di risolverlo.';

  @override
  String hiddenReposSignIn(int count, String forge) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Accedi a $forge per vedere le pull request di altri $count repository',
      one: 'Accedi a $forge per vedere le pull request di un altro repository',
    );
    return '$_temp0';
  }

  @override
  String hiddenReposNoForgeAccess(int count, String forge) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count repository sono nascosti perché il tuo account $forge non può vederli',
      one:
          '1 repository è nascosto perché il tuo account $forge non può vederlo',
    );
    return '$_temp0';
  }

  @override
  String hiddenReposNoGrant(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count repository sono nascosti perché non hai accesso in questo spazio di lavoro',
      one:
          '1 repository è nascosto perché non hai accesso in questo spazio di lavoro',
    );
    return '$_temp0';
  }

  @override
  String hiddenReposChecking(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Verifica del tuo accesso ad altri $count repository…',
      one: 'Verifica del tuo accesso a un altro repository…',
    );
    return '$_temp0';
  }

  @override
  String get repoLinkAccessWarningsTitle =>
      'Collegato, ma l\'automazione non raggiunge ancora tutto';

  @override
  String get githubInstallOnAnotherOrganization =>
      'Installa su un\'altra organizzazione';

  @override
  String get forgeTokenEmailLabel => 'Email dell\'account Atlassian';

  @override
  String get forgeTokenEmailInvalid =>
      'Inserisci l\'indirizzo email del tuo account Atlassian.';

  @override
  String get forgeTokenApiTokenLabel => 'Token API';

  @override
  String get forgeTokenBitbucketHint =>
      'I token API di Bitbucket funzionano insieme all\'email dell\'account Atlassian che li ha creati.';

  @override
  String get automationTokensTitle => 'Token di automazione';

  @override
  String get automationTokensRepoHint =>
      'Il lavoro in background su GitLab e Bitbucket, come gli aggiornamenti delle pull request, i commenti di revisione IA e le merge request che nessuno ha chiesto, usa un token di accesso di un bot, mai quello di una persona. Il token proprio di un repository prevale su quello del workspace.';

  @override
  String get automationTokensWorkspaceHint =>
      'Usato per ogni repository GitLab o Bitbucket di questo workspace che non ha un proprio token di automazione. Il lavoro in background lì appare come il bot di questo token.';

  @override
  String get automationTokenNone =>
      'Nessun token. L\'automazione qui è in pausa.';

  @override
  String get automationTokenFromWorkspace => 'Usa il token del workspace';

  @override
  String automationTokenActsAs(String name) {
    return 'Agisce come $name';
  }

  @override
  String get automationTokenStored => 'Token di accesso aggiunto';

  @override
  String get automationTokenRejected =>
      'La piattaforma ha rifiutato questo token. Sostituiscilo.';

  @override
  String automationTokenDialogTitle(String forge) {
    return 'Token di automazione $forge';
  }

  @override
  String get automationTokenGitLabHint =>
      'Incolla un token di accesso di progetto o di gruppo. Servono read_api e read_repository; aggiungi api e write_repository per commenti, merge request e push. GitLab mostra il suo lavoro come il bot del token.';

  @override
  String get automationTokenBitbucketHint =>
      'Incolla un token di accesso di repository, progetto o workspace con lettura del repository, più scrittura delle pull request per commenti e pull request. Il tuo token API personale va in Tu → Profilo, non qui.';

  @override
  String automationTokenUnreadable(String repos) {
    return 'Token salvato, ma non può leggere $repos. L\'automazione lì resta in pausa.';
  }

  @override
  String get automationTokenRemoveTitle => 'Rimuovere il token di automazione?';

  @override
  String get automationTokenRemoveBody =>
      'L\'automazione che dipende da questo token va in pausa finché non ne viene aggiunto un altro.';

  @override
  String automationTokenWorkspaceTarget(String forge) {
    return 'Ogni repository $forge senza un proprio token';
  }

  @override
  String repoAccessAutomationTokenMissingBody(String repos) {
    return 'Nessun token di automazione può leggere $repos, quindi il lavoro in background lì è in pausa.';
  }

  @override
  String get settingsCommitsDescription =>
      'I commit del lavoro che avvii portano il tuo nome. Scegli chi altro viene accreditato e se le forge mostrano i tuoi commit come verificati.';

  @override
  String get settingsCommitAuthorshipSection => 'Autore';

  @override
  String get settingsCommitAuthorshipYoursLabel => 'Lavoro che avvii';

  @override
  String get settingsCommitAuthorshipYoursBody =>
      'Sei l’autore e il committer, con l’e-mail che la tua forge ha verificato per il tuo accesso. Questo vale per le chat con gli agenti, per le pipeline che avvii e per i commit che fai nell’editor.';

  @override
  String get settingsCommitAuthorshipBotLabel => 'Esecuzioni automatiche';

  @override
  String get settingsCommitAuthorshipBotBody =>
      'Le esecuzioni avviate da una pianificazione o da un webhook fanno commit come bot e non vengono mai firmate.';

  @override
  String get settingsCommitAuthorshipSignInNote =>
      'Finché non accedi a una forge in uno spazio di lavoro, lì le tue esecuzioni fanno commit come bot.';

  @override
  String get settingsCoauthorCreditTitle =>
      'Accredita Control Center come co-autore';

  @override
  String get settingsCoauthorCreditDescription =>
      'I tuoi commit citano Control Center (@usectrl) come co-autore, e le esecuzioni automatiche che hai attivato citano te. Quando è disattivato, non viene aggiunta nessuna delle due righe.';

  @override
  String get settingsCoauthorCreditWorkspaceOverride =>
      'L\'impostazione di questo spazio di lavoro prevale sulla tua scelta personale. La tua preferenza resta salvata, ma qui non si applica.';

  @override
  String get settingsCoauthorCreditLoading =>
      'Caricamento delle impostazioni di attribuzione…';

  @override
  String get settingsWorkspaceCoauthorCreditTitle => 'Accredito del co-autore';

  @override
  String get settingsWorkspaceCoauthorCreditDescription =>
      'Stabilisce se i commit includono righe di co-autore: Control Center sui commit di un membro e i membri che hanno attivato un’esecuzione automatica sui relativi commit. Una scelta qui sostituisce quella di ciascun membro.';

  @override
  String get settingsWorkspaceCoauthorCreditInherit =>
      'Usa la preferenza di ciascun membro';

  @override
  String get settingsWorkspaceCoauthorCreditAlways =>
      'Aggiungi sempre l’accredito del co-autore';

  @override
  String get settingsWorkspaceCoauthorCreditNever =>
      'Non aggiungere mai l’accredito del co-autore';

  @override
  String get settingsCommitSigningSection => 'Commit verificati';

  @override
  String get settingsCommitSigningStatusOn => 'Firma attiva';

  @override
  String get settingsCommitSigningStatusOff => 'Non firmato';

  @override
  String get settingsCommitSigningIntro =>
      'Questo server può firmare i tuoi commit con una chiave tua, così GitHub e GitLab li mostrano come verificati. Non viene firmato nulla finché non crei la chiave.';

  @override
  String get settingsCommitSigningCreate => 'Crea chiave di firma';

  @override
  String get settingsCommitSigningCreated =>
      'Chiave di firma creata. Aggiungila al tuo account sulla forge.';

  @override
  String get settingsCommitSigningPublicKeyLabel => 'Chiave pubblica';

  @override
  String get settingsCommitSigningKeyCopied => 'Chiave pubblica copiata';

  @override
  String get settingsCommitSigningFingerprintLabel => 'Impronta';

  @override
  String get settingsCommitSigningCreatedLabel => 'Creata';

  @override
  String get settingsCommitSigningAddTitle =>
      'Aggiungila al tuo account sulla forge';

  @override
  String get settingsCommitSigningAddDescription =>
      'Un commit risulta verificato solo finché sei anche connesso a quella forge nello spazio di lavoro, così la forge garantisce la tua e-mail.';

  @override
  String get settingsCommitSigningGitHubSteps =>
      'Settings → SSH and GPG keys → New SSH key. Imposta Key type su Signing Key.';

  @override
  String get settingsCommitSigningGitLabSteps =>
      'Preferences → SSH Keys. Imposta Usage type su Signing.';

  @override
  String get settingsCommitSigningBitbucketSteps =>
      'I commit su Bitbucket non vengono firmati. Non aggiungere questa chiave al tuo account Bitbucket: una chiave SSH lì è anche un accesso.';

  @override
  String get settingsCommitSigningUnsupported => 'Non supportato';

  @override
  String get settingsCommitSigningTrustTitle => 'Di cosa ti fidi';

  @override
  String get settingsCommitSigningTrustPrivate =>
      'La chiave privata non lascia mai questo server.';

  @override
  String get settingsCommitSigningTrustControl =>
      'Chiunque controlli questo server può firmare commit a tuo nome finché la chiave è nel tuo account sulla forge.';

  @override
  String get settingsCommitSigningTrustVerified =>
      'Su GitHub, i commit già mostrati come verificati restano verificati dopo che rimuovi la chiave.';

  @override
  String get settingsCommitSigningDelete => 'Elimina chiave';

  @override
  String get settingsCommitSigningDeleteTitle =>
      'Eliminare la tua chiave di firma?';

  @override
  String get settingsCommitSigningDeleteBody =>
      'Da ora i tuoi commit non saranno più firmati. La chiave resta sui tuoi account sulla forge finché non la rimuovi lì.';

  @override
  String get settingsCommitSigningDeleted => 'Chiave di firma eliminata';

  @override
  String settingsCommitSigningLoadFailed(String error) {
    return 'Impossibile caricare la tua chiave di firma: $error';
  }

  @override
  String get accountProfileTitle => 'Profilo';

  @override
  String get accountProfileDescription =>
      'Chi sei in ogni spazio di lavoro e quali account personali hai per hosting del codice, ticket, calendario e chat.';

  @override
  String get accountSectionTitle => 'Account';

  @override
  String get accountSectionDescription =>
      'Il tuo nome utente e il tuo nome ti seguono in ogni spazio di lavoro. Uno spazio di lavoro può mostrare un altro nome o un’altra e-mail: impostali in Spazio di lavoro → Profilo e identità.';

  @override
  String accountLoadFailed(String error) {
    return 'Impossibile caricare il tuo profilo: $error';
  }

  @override
  String get accountDisplayNameHint =>
      'Il nome che gli altri vedono sui tuoi messaggi e sulle tue revisioni.';

  @override
  String get accountDisplayNameRequired => 'Inserisci un nome visualizzato.';

  @override
  String get accountFieldCannotBeCleared =>
      'Questo campo può essere modificato, ma non rimosso.';

  @override
  String get accountAvatarLabel => 'Foto';

  @override
  String get accountAvatarHint =>
      'Un link a un’immagine quadrata, che inizi con https://.';

  @override
  String get accountAvatarInvalid => 'Usa un link che inizi con https://.';

  @override
  String get usernameLabel => 'Nome utente';

  @override
  String get usernameRule =>
      'Da 2 a 32 lettere minuscole, cifre, punti, trattini o trattini bassi. Le persone ti menzionano con questo nome.';

  @override
  String get usernameAvailable => 'Disponibile.';

  @override
  String usernameAvailableAs(String username) {
    return 'Disponibile. Verrà salvato come $username.';
  }

  @override
  String get usernameInvalid =>
      'Usa da 2 a 32 lettere minuscole, cifre, “.”, “_” o “-”, iniziando e finendo con una lettera o una cifra.';

  @override
  String get usernameReserved => 'Questo nome utente è riservato.';

  @override
  String get usernameTaken => 'Questo nome utente è già in uso.';

  @override
  String get usernameCheckFailed =>
      'Impossibile verificare questo nome al momento. Puoi comunque salvare: deciderà il server.';

  @override
  String get linkedAccountsTitle => 'Account collegati';

  @override
  String get linkedAccountsIdentityProvider => 'Provider di identità';

  @override
  String get linkedAccountStatusNeedsSignIn => 'Accesso richiesto';

  @override
  String get linkedAccountStatusPaused => 'In pausa';

  @override
  String get linkedAccountStatusUnreachable => 'Non raggiungibile';

  @override
  String get ssoIdentityDescription =>
      'Il provider di identità con cui accede il tuo account. Lo gestisce chi amministra questo server.';

  @override
  String get settingsAccountsDescription =>
      'Gli account che colleghi per te stesso. Control Center agisce per tuo conto tramite questi account, e modificarli riguarda solo te.';

  @override
  String get accountReachServer =>
      'Usato in ogni spazio di lavoro di questo server.';

  @override
  String accountReachWorkspace(String workspace) {
    return 'Usato solo in $workspace.';
  }

  @override
  String forgeReachGitHubOwnApp(String workspace) {
    return 'GitHub è usato solo in $workspace, che ha le proprie app di accesso. GitLab e Bitbucket sono usati in ogni spazio di lavoro di questo server.';
  }

  @override
  String get yourAccountLabel => 'Il tuo account';

  @override
  String yourAccountEntry(String provider, String detail) {
    return '$provider: $detail';
  }

  @override
  String yourAccountLineSemantics(String status) {
    return 'Il tuo account: $status. Apre Tu → Profilo.';
  }

  @override
  String get yourForgeAccountNone =>
      'Nessun account di hosting del codice collegato';

  @override
  String yourAccountNotConnected(String provider) {
    return 'Nessun account $provider collegato';
  }

  @override
  String yourChatAccountNotLinked(String provider) {
    return 'Nessun account $provider collegato';
  }

  @override
  String get demoUnavailableAccount =>
      'Sei un ospite temporaneo della demo, quindi non c’è nessun account da modificare: niente nome utente, profilo o account collegati.';

  @override
  String get onboardingStepYou => 'Tu';

  @override
  String get onboardingYouTitle => 'Scegli il tuo nome utente';

  @override
  String get onboardingYouSubtitle =>
      'Il tuo nome utente è il modo in cui le persone ti menzionano e in cui il tuo lavoro viene etichettato. Puoi cambiarlo, insieme al nome visualizzato, più tardi in Impostazioni → Tu → Profilo.';

  @override
  String get onboardingWorkspaceSubtitle =>
      'Dai un nome al primo spazio di lavoro: un progetto, un team o un\'iniziativa. Puoi aggiungere subito un logo e collegare i repository più tardi in Impostazioni → Spazio di lavoro → Repository.';

  @override
  String get onboardingSandboxSubtitle =>
      'Gli agenti vengono eseguiti in una sandbox, quindi non possono toccare il resto del computer. Puoi saltare questo passaggio e attivarla più tardi in Impostazioni → Server → Sandbox.';

  @override
  String get onboardingVoiceSubtitle =>
      'Scegli un modello vocale e installalo per dettare messaggi nel composer. Parakeet TDT v3, il modello consigliato, è veloce e multilingue, e viene eseguito sul tuo server. Puoi saltare questo passaggio e attivarlo più tardi in Impostazioni → Server → Modelli vocali e per riunioni.';

  @override
  String signInErrorAccountAlreadyBound(String provider) {
    return 'Questo account $provider è già collegato a un’altra persona su questo server. Accedi con un altro account $provider.';
  }

  @override
  String forgeTokenExpiresOn(String date) {
    return 'Il token scade il $date';
  }

  @override
  String forgeTokenExpiredOn(String date) {
    return 'Token scaduto il $date. Incollane uno nuovo per continuare a usarlo.';
  }

  @override
  String personTokenUnreachable(String forge) {
    return 'Impossibile raggiungere $forge per verificare questo token. Riprova tra poco.';
  }

  @override
  String personTokenRejected(String forge) {
    return '$forge non accetta questo token. Controlla di averlo copiato per intero e che non sia stato revocato.';
  }

  @override
  String personTokenWrongKind(String forge) {
    return 'Non è un token personale. Incolla un token di accesso personale del tuo account $forge, non un token di progetto, gruppo, spazio di lavoro o bot.';
  }

  @override
  String personTokenNarrowScope(String scope) {
    return 'A questo token manca l’ambito $scope, necessario per revisionare e commentare. Creane uno che lo abbia.';
  }

  @override
  String get personTokenExpired =>
      'Questo token è scaduto. Creane uno nuovo e incollalo qui.';

  @override
  String get settingsCommitSigningTrustAgents =>
      'Gli agenti che avvii possono fare commit firmati a tuo nome, in qualsiasi repository in cui lavorano. Eliminare la chiave qui li ferma subito: le esecuzioni in corso non firmano più nulla.';

  @override
  String connectRotateKeyFailed(String error) {
    return 'La chiave non è stata sostituita e non è cambiato nulla: $error Riprova.';
  }

  @override
  String get noWorkspaceInviteTitle =>
      'Non fai ancora parte di uno spazio di lavoro';

  @override
  String get noWorkspaceInviteBody =>
      'Un amministratore dello spazio di lavoro deve invitarti, oppure il proprietario del server può crearne uno per te. Si aprirà qui non appena sarai aggiunto.';

  @override
  String noWorkspaceSignedInAs(String name) {
    return 'Accesso eseguito come $name';
  }

  @override
  String get noWorkspaceCheckAgain => 'Controlla di nuovo';

  @override
  String get noWorkspaceSignOut => 'Esci';

  @override
  String get workspaceCreateOwnerOnly =>
      'Solo il proprietario del server può creare spazi di lavoro. Chiedigli di crearne uno, oppure chiedi a un amministratore dello spazio di lavoro di invitarti.';

  @override
  String repoLinkNoWorkspaceToAddTo(String repo) {
    return '$repo non è in nessuno dei tuoi spazi di lavoro, e non fai parte di uno spazio di lavoro in cui aggiungerlo. Chiedi a un amministratore dello spazio di lavoro di invitarti.';
  }

  @override
  String get serverOwnerOnly => 'Solo il proprietario del server può farlo';

  @override
  String get ideCodeServerOwnerOnlyHint =>
      'L’editor completo viene eseguito sulla macchina del server, quindi solo il suo proprietario può aprirlo. Puoi comunque aprire e modificare i file da Esplora.';

  @override
  String get terminalSandboxedBadge => 'In sandbox';

  @override
  String get terminalSandboxedHint =>
      'Viene eseguito in una sandbox all’interno delle cartelle di questo spazio di lavoro, quindi alcuni strumenti e percorsi dell’host qui non sono disponibili.';

  @override
  String get terminalHostShellOwnerOnly =>
      'La shell dell’host viene eseguita sul server senza sandbox, quindi solo il proprietario del server può aprirne una. Un terminale normale viene eseguito nella sandbox.';

  @override
  String get terminalOutsideWorkspace =>
      'Un terminale può essere aperto solo all’interno delle cartelle di questo spazio di lavoro.';

  @override
  String get environmentHostOwnerOnly =>
      'Solo il proprietario del server può salvare o approvare un ambiente che viene eseguito sull’host del server. Un amministratore dello spazio di lavoro può usarne uno eseguito in un rig.';

  @override
  String get settingsCommitsNoHooks =>
      'I commit che fai nell’editor dell’app non eseguono hook Git del repository, come con git commit --no-verify: il server esegue Git sul proprio host, in un albero che gli agenti e le pull request possono modificare.';

  @override
  String get mcpTokenDescription =>
      'I client MCP inviano questo token con ogni richiesta, come intestazione Authorization: Bearer. Il server lo crea al primo avvio; puoi rigenerarlo, ma non rimuoverlo.';

  @override
  String get mcpShowToken => 'Mostra token';

  @override
  String get mcpHideToken => 'Nascondi token';

  @override
  String get mcpRotateToken => 'Rigenera token';

  @override
  String get mcpRotateTokenTitle => 'Rigenerare il token MCP?';

  @override
  String get mcpRotateTokenBody =>
      'Il server passa subito a un nuovo token. Ogni client MCP che usa ancora quello attuale viene rifiutato finché non gli fornisci il nuovo.';

  @override
  String get mcpTokenRotated =>
      'Token rigenerato. Fornisci il nuovo ai tuoi client MCP.';

  @override
  String get mcpOwnerOnlyTitle =>
      'L’endpoint MCP è riservato al proprietario del server';

  @override
  String get mcpOwnerOnlyBody =>
      'Il suo token apre ogni strumento di questo server, quindi solo il proprietario del server può vederlo, rigenerarlo o avviare e fermare l’endpoint.';

  @override
  String get activityRotatedMcpToken => 'Ha rigenerato il token MCP';

  @override
  String get connectRotateKeyRetireFailedTitle =>
      'Connect non è riuscito a ritirare la vecchia chiave';

  @override
  String get connectRotateKeyForceBody =>
      'Non è cambiato nulla. Se rigeneri comunque, questo server riceve la sua nuova chiave, ma la vecchia identità resta utilizzabile presso quel Connect finché i suoi accessi non scadono.';

  @override
  String get connectRotateKeyAnyway => 'Rigenera comunque';

  @override
  String get settingsAuditLog => 'Registro di controllo';

  @override
  String get settingsAuditLogDescription =>
      'Chi ha modificato cosa, dove e con quale esito, nel server e in tutti gli spazi di lavoro che amministri. Le operazioni del server registrano i nomi degli argomenti, mai i loro valori.';

  @override
  String get auditLogNoAccessTitle => 'Solo amministratori';

  @override
  String get auditLogNoAccess =>
      'Il registro di controllo copre il server e gli spazi di lavoro che amministri. Non amministri alcuno spazio di lavoro, quindi non c\'è nulla da mostrare.';

  @override
  String get auditLogSourceServer => 'Server';

  @override
  String get auditLogSourceWorkspace => 'Spazio di lavoro';

  @override
  String get auditLogAddFilter => 'Filtro';

  @override
  String get auditLogFilterOptionsHint => 'Filtra…';

  @override
  String get auditLogFilterActor => 'Autore';

  @override
  String get auditLogFilterSource => 'Spazio di lavoro';

  @override
  String get auditLogFilterOutcome => 'Esito';

  @override
  String get auditLogFilterTime => 'Orario';

  @override
  String auditLogFilterChip(String category, String values) {
    return '$category: $values';
  }

  @override
  String auditLogFilterChipMore(String values, int count) {
    return '$values +$count';
  }

  @override
  String get auditLogOutcomeOk => 'Riuscito';

  @override
  String get auditLogOutcomeDenied => 'Negato';

  @override
  String get auditLogOutcomeFailed => 'Non riuscito';

  @override
  String get auditLogTimeAtOrAfter => 'Dal';

  @override
  String get auditLogTimeAfter => 'Dopo';

  @override
  String get auditLogTimeBefore => 'Prima';

  @override
  String get auditLogTimeAtOrBefore => 'Fino al';

  @override
  String auditLogTimeChip(String operator, String time) {
    return 'Orario $operator $time';
  }

  @override
  String get auditLogTimePresetHour => '1 ora fa';

  @override
  String get auditLogTimePresetDay => '24 ore fa';

  @override
  String get auditLogTimePresetWeek => '7 giorni fa';

  @override
  String get auditLogTimePresetMonth => '30 giorni fa';

  @override
  String get auditLogTimeExact => 'Orario esatto';

  @override
  String get auditLogTimeInvalid =>
      'Usa YYYY-MM-DD, facoltativamente con HH:MM';

  @override
  String get auditLogTimeAdd => 'Aggiungi';

  @override
  String repoAccessReplacedTitle(String repo) {
    return '$repo ora punta a un altro repository';
  }

  @override
  String repoAccessReplacedBody(String forge) {
    return 'Questo percorso ora punta a un altro repository su $forge. Ricollegalo per continuare a usarlo.';
  }

  @override
  String get repoRelink => 'Ricollega';

  @override
  String repoRelinked(String repo) {
    return '$repo ricollegato.';
  }

  @override
  String get repoCodeRepoReplaced =>
      'Questo percorso ora punta a un altro repository. Un amministratore dello spazio di lavoro deve ricollegarlo prima che possa essere usato.';

  @override
  String repoCodeForgeCannotRead(String forge) {
    return 'Il tuo account $forge non può leggere questo repository.';
  }

  @override
  String repoCodeForgeUnconfirmed(String forge) {
    return 'Impossibile confermare il tuo accesso a $forge. Riprova.';
  }

  @override
  String get repoCodeForgeCannotReadUnnamed =>
      'Il tuo account sulla forge non può leggere questo repository.';

  @override
  String get repoCodeForgeUnconfirmedUnnamed =>
      'Impossibile confermare il tuo accesso alla forge. Riprova.';

  @override
  String get repoPathHostPath =>
      'Solo il proprietario del server può collegare una cartella esterna allo spazio di archiviazione di questo spazio di lavoro.';

  @override
  String get repoPathMissing => 'Non esiste nulla a quel percorso sul server.';

  @override
  String get repoPathDataDir =>
      'Un repository non può puntare alla cartella dati del server.';

  @override
  String get repoPathWorkspaceRoot =>
      'Un repository non può essere la cartella stessa dello spazio di lavoro.';

  @override
  String get repoPathOriginMismatch =>
      'L’origine di quella cartella è un altro repository.';

  @override
  String repoGrantNeedsSignIn(String forge) {
    return 'Salvato. Deve accedere a $forge prima di poter aprire questo repository.';
  }

  @override
  String repoGrantCannotRead(String forge) {
    return 'Salvato. Il loro account $forge non può ancora leggere questo repository, quindi per loro resta nascosto.';
  }

  @override
  String repoGrantUnconfirmed(String forge) {
    return 'Salvato. Impossibile confermare al momento il loro accesso a $forge.';
  }

  @override
  String repoLinkAskOwnerToAdd(String repo) {
    return '$repo non è collegato in nessuno dei tuoi spazi di lavoro. Chiedi al proprietario del server di aggiungerlo.';
  }

  @override
  String get reposEmptyAskOwner =>
      'Il proprietario del server aggiunge i repository dalle cartelle del server.';

  @override
  String get accountEmailUnconfirmedHint =>
      'Solo tu hai inserito questo indirizzo. L’accesso singolo non lo riconoscerà finché il proprietario del server non lo confermerà.';

  @override
  String get settingsServerPeople => 'Persone';

  @override
  String get settingsServerPeopleDescription =>
      'Tutti quelli che hanno un account su questo server e se il loro indirizzo e-mail è confermato.';

  @override
  String get serverPeopleLabel => 'Account';

  @override
  String get serverPeopleOwnerOnly =>
      'Solo il proprietario del server può vedere tutti gli account e confermare gli indirizzi e-mail.';

  @override
  String get serverPeopleEmailNotConfirmed => 'E-mail non confermata';

  @override
  String get serverPeopleConfirmEmail => 'Conferma e-mail';

  @override
  String serverPeopleConfirmEmailBody(String email, String name) {
    return 'Confermare che $email appartiene a $name? L’accesso singolo associerà questo indirizzo al suo account.';
  }

  @override
  String serverPeopleEmailConfirmed(String email) {
    return '$email confermata.';
  }

  @override
  String get runSandboxUnavailableTitle =>
      'Gli agenti hanno bisogno di una sandbox su questo server';

  @override
  String get runSandboxUnavailable =>
      'Questo server non ha una sandbox, quindi solo il suo proprietario può eseguire agenti qui. Il proprietario può installare la sandbox oppure disattivarla per tutti.';

  @override
  String get repoPathIssueHostPath =>
      'Questa cartella è fuori dallo spazio di archiviazione dello spazio di lavoro. Conferma che questo server può usarla.';

  @override
  String get repoPathIssueHostPathAskOwner =>
      'Questa cartella è fuori dallo spazio di archiviazione dello spazio di lavoro. Solo il proprietario del server può confermarla.';

  @override
  String get repoPathIssueMissing =>
      'Su questo percorso del server non esiste più nulla. Rimuovi questo repository e aggiungilo di nuovo dalla sua cartella attuale.';

  @override
  String get repoPathIssueUnusable =>
      'Questa cartella non può essere usata come repository. Rimuovila e aggiungi il repository da un’altra cartella.';

  @override
  String get repoPathConfirm => 'Conferma';

  @override
  String get repoPathConfirmAll => 'Conferma tutti';

  @override
  String repoPathConfirmAllTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count cartelle sono fuori dallo spazio di archiviazione dello spazio di lavoro',
      one:
          '1 cartella è fuori dallo spazio di archiviazione dello spazio di lavoro',
    );
    return '$_temp0';
  }

  @override
  String get repoPathConfirmAllBody =>
      'Conferma che questo server può usarle. Ogni repository viene ricontrollato con il tuo accesso.';

  @override
  String repoCodeNeedsSignIn(String provider) {
    return 'Accedi a $provider per vedere il codice di questo repository.';
  }

  @override
  String get repoCodeSignIn => 'Accedi';

  @override
  String get ideContentSearchFailed => 'Impossibile cercare nei file';

  @override
  String get ideWorktreeFileUnavailable =>
      'Questo file non è disponibile in questo worktree.';

  @override
  String get ideChangesLoadFailed => 'Impossibile caricare le modifiche';

  @override
  String repoCodeRepoReplacedOn(String forge) {
    return 'Questo percorso ora punta a un altro repository su $forge. Un amministratore dello spazio di lavoro deve ricollegarlo prima che possa essere usato.';
  }

  @override
  String get backupRestoreServerOwnerOnly =>
      'Solo il proprietario del server può ripristinare i backup. Puoi comunque scaricarli.';

  @override
  String get terminalReadOnlyBadge => 'Sola lettura';

  @override
  String get terminalReadOnlyHint =>
      'Puoi osservare questo terminale. Per scriverci, ridimensionarlo o fermarlo serve l’accesso in scrittura a ogni repository di questa conversazione.';

  @override
  String get environmentOperateNeedsWrite =>
      'Puoi osservare questo ambiente. Per avviarlo, fermarlo o riavviarlo serve l’accesso in scrittura a ogni repository di questa conversazione.';

  @override
  String get environmentHostApprovalOwner =>
      'Viene eseguito su questo server. Approvalo per consentirne l’avvio.';

  @override
  String get environmentHostApprovalMember =>
      'Viene eseguito su questo server. Il proprietario del server deve approvarlo prima che possa avviarsi.';

  @override
  String get environmentHostApprove => 'Approva';

  @override
  String get environmentHostApproveNeedsAdmin =>
      'Approvalo come amministratore dello spazio di lavoro: solo la copia di un amministratore mostra i suoi valori segreti, e l’approvazione li salva di nuovo.';

  @override
  String get environmentHostUnapproved =>
      'Il proprietario del server non ha ancora approvato questo ambiente, quindi non può essere eseguito su questo server.';

  @override
  String get environmentHostUnapprovedOwner =>
      'Non hai ancora approvato questo ambiente. Viene eseguito su questo server, quindi si avvierà quando approverai la sua definizione.';

  @override
  String get environmentHostApprovalReview => 'Esamina e approva';

  @override
  String spaceAccessNeedsSignIn(String provider) {
    return 'Accedi a $provider per aprire questo spazio.';
  }

  @override
  String spaceAccessForgeCannotRead(String forge) {
    return 'Il tuo account $forge non può leggere un repository usato da questo spazio.';
  }

  @override
  String get spaceAccessForgeCannotReadUnnamed =>
      'Il tuo account sulla forge non può leggere un repository usato da questo spazio.';

  @override
  String get spaceAccessNoGrant =>
      'Non hai l’accesso in lettura a un repository usato da questo spazio. Un amministratore dello spazio di lavoro può concedertelo.';

  @override
  String get spaceAccessFailed => 'Impossibile aprire questo spazio.';

  @override
  String get contextExplorerRefused =>
      'La suddivisione del contesto non è disponibile in questa sessione.';

  @override
  String get repoLinkForgeRemoteRequired =>
      'Un repository collegato richiede sia un proprietario sia un nome di repository.';

  @override
  String get repoCodeNoReadGrant =>
      'Non hai accesso in lettura a questo repository. Un amministratore dello spazio di lavoro può concederlo.';

  @override
  String get repoCodeNoWriteGrant =>
      'Puoi leggere questo repository, ma non modificarlo. Un amministratore dello spazio di lavoro può concedere l\'accesso in scrittura.';

  @override
  String get repoCodeNoReviewGrant =>
      'Puoi leggere questo repository, ma non revisionarlo. Un amministratore dello spazio di lavoro può concedere l\'accesso alla revisione.';

  @override
  String get rigWatchOnlyBadge => 'Solo visualizzazione';

  @override
  String get rigWatchOnlyHint =>
      'Puoi guardare questa macchina. Controllarla, inoltrarne le porte, incollarvi contenuti o rilasciarvi file richiede accesso in scrittura a tutti i repository di questo spazio.';

  @override
  String get rigStartNeedsWrite =>
      'Avviare una macchina qui richiede accesso in scrittura a tutti i repository di questo spazio. Un amministratore dello spazio di lavoro può concederlo.';

  @override
  String get rigViewRefused =>
      'Non puoi visualizzare questa macchina. Appartiene a uno spazio a cui non hai accesso in lettura.';

  @override
  String get rigPortsWatchOnly =>
      'Modificare queste porte richiede accesso in scrittura a tutti i repository di questo spazio.';

  @override
  String get rigHolderOnly =>
      'Solo la persona per cui è stata aperta questa macchina può controllarla. Usa i suoi accessi personali.';

  @override
  String get rigHolderOnlyHint =>
      'Puoi guardare questa macchina. Usa gli accessi della persona per cui è stata aperta, quindi solo lei può controllarla, inoltrarne le porte, incollarvi contenuti o rilasciarvi file.';

  @override
  String get refusalStorageBusy =>
      'Il database del server è occupato in questo momento. Riprova tra poco.';

  @override
  String get refusalStorageFull =>
      'Il server non ha più spazio su disco, quindi non si può salvare nulla. Il proprietario del server deve liberarne un po\'.';

  @override
  String get refusalStorageDamaged =>
      'I dati di questo spazio di lavoro sono danneggiati. Il proprietario del server deve ripristinarli da un backup.';

  @override
  String get refusalStorageReadOnly =>
      'Questo spazio di lavoro è in sola lettura finché il proprietario del server non lo ripristina da un backup, quindi le modifiche non possono essere salvate.';

  @override
  String get refusalStorageNewerSchema =>
      'Questi dati sono stati scritti da una versione più recente del server. Aggiorna il server, poi riprova.';

  @override
  String get refusalStorageForeignFile =>
      'Il server ha trovato un file di database che non ha scritto lui. Il proprietario del server deve controllare la cartella dei dati del server.';

  @override
  String get refusalWorkspaceDeleted =>
      'Questo spazio di lavoro è stato eliminato.';

  @override
  String get refusalIdempotencyInProgress =>
      'Questa richiesta è ancora in elaborazione. Attendi che finisca, poi controlla il risultato.';

  @override
  String get refusalImportMissingSource =>
      'Non c\'è nessun file in quel percorso sul server. Non è stato sostituito nulla.';

  @override
  String get refusalImportDamaged =>
      'Il file è danneggiato, quindi non può essere ripristinato. Non è stato sostituito nulla.';

  @override
  String get refusalImportChecksumMismatch =>
      'Il file non corrisponde al checksum registrato nel suo backup, quindi potrebbe essere stato modificato o danneggiato. Non è stato sostituito nulla.';

  @override
  String get refusalImportNewerSchema =>
      'Il file è stato scritto da una versione più recente del server. Aggiorna il server per ripristinarlo. Non è stato sostituito nulla.';

  @override
  String get refusalImportForeignFile =>
      'Il file non è un database di uno spazio di lavoro. Non è stato sostituito nulla.';

  @override
  String get refusalImportSchemaMismatch =>
      'Il file non può essere portato al formato di questo server. Non è stato sostituito nulla.';

  @override
  String get refusalImportRouteConflict =>
      'Il file contiene collegamenti che appartengono a un altro spazio di lavoro su questo server, e ripristinarlo glieli sottrarrebbe. Non è stato sostituito nulla.';

  @override
  String get workspaceReadOnlyBannerTitle =>
      'Questo spazio di lavoro è in sola lettura';

  @override
  String get workspaceReadOnlyBannerBody =>
      'I suoi dati non hanno superato un controllo di integrità, quindi le modifiche non possono essere salvate. Tutto resta leggibile. Il proprietario del server può ripristinarlo da un backup.';

  @override
  String get workspaceReadOnlyBannerOwnerBody =>
      'I suoi dati non hanno superato un controllo di integrità, quindi le modifiche non possono essere salvate. Tutto resta leggibile. Ripristinalo da un backup per renderlo di nuovo modificabile.';

  @override
  String get workspaceReadOnlyBannerAction => 'Apri backup';

  @override
  String get serverNoticesLabel => 'Richiede la tua attenzione';

  @override
  String get serverNoticeReadOnlyStatus => 'Sola lettura';

  @override
  String serverNoticeSince(String time) {
    return 'Da $time';
  }

  @override
  String get serverNoticeReadOnlyBody =>
      'Il suo database non ha superato un controllo di integrità, quindi è in sola lettura e rifiuta ogni modifica. Ripristinalo da un backup nell\'elenco qui sotto; la sua ultima copia valida viene conservata finché non lo fai.';

  @override
  String get serverNoticeDetails => 'Dettagli';

  @override
  String get backupSnapshotUnverified => 'Non verificata';

  @override
  String get backupSnapshotUnverifiedNote =>
      'Questa istantanea non può essere verificata. Non è mai stata completata, oppure è stata creata prima che le istantanee registrassero i checksum, quindi non può ripristinare l\'intera installazione. I file degli spazi di lavoro che contiene possono comunque essere ripristinati uno per uno.';

  @override
  String get backupSnapshotLastGoodCopy => 'Ultima copia valida';

  @override
  String get backupSnapshotLastGoodCopyNote =>
      'Conservata perché contiene l\'ultima copia valida di uno spazio di lavoro danneggiato. La pulizia non la tocca finché quello spazio di lavoro non viene ripristinato.';

  @override
  String get backupDeleteLastGoodCopyDescription =>
      'Questa è l\'ultima copia valida di uno spazio di lavoro danneggiato. Eliminandola, non resta nulla da cui ripristinare quello spazio di lavoro.';

  @override
  String backupRestoreHeldBack(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count autorizzazioni sono state trattenute per la tua verifica. Sono elencate in cima a questa pagina.',
      one:
          '1 autorizzazione è stata trattenuta per la tua verifica. È elencata in cima a questa pagina.',
    );
    return '$_temp0';
  }

  @override
  String get importHoldsLabel => 'Trattenute dalle copie ripristinate';

  @override
  String get importHoldsExplainer =>
      'Una copia ripristinata non può concedere nulla da sola su questo server. Queste autorizzazioni erano presenti: accettane una per concederla di nuovo, oppure rifiutala per eliminarla.';

  @override
  String importHoldPolicyAllow(String action) {
    return 'Gli agenti possono farlo senza approvazione: $action';
  }

  @override
  String importHoldPolicyPrompt(String action) {
    return 'Gli agenti possono farlo quando una persona lo approva: $action';
  }

  @override
  String importHoldCommand(String command) {
    return 'Esegui comandi che iniziano con $command';
  }

  @override
  String get importHoldScopeWorkspace => 'Ovunque in questo spazio di lavoro';

  @override
  String importHoldScopeSpace(String space) {
    return 'Nello spazio $space';
  }

  @override
  String importHoldScopeAgent(String agent) {
    return 'Per l\'agente $agent';
  }

  @override
  String importHoldSandboxExec(String path) {
    return 'Le sandbox possono eseguire $path';
  }

  @override
  String importHoldRepoWrite(String person, String repo) {
    return '$person può modificare $repo';
  }

  @override
  String importHoldRepoReview(String person, String repo) {
    return '$person può revisionare le pull request in $repo';
  }

  @override
  String importHoldRepoOther(String person, String repo, String level) {
    return '$person ottiene accesso $level a $repo';
  }

  @override
  String importHoldMemberRole(String person, String role) {
    return '$person ottiene il ruolo $role';
  }

  @override
  String importHoldInvite(String role) {
    return 'Un invito aperto a unirsi con il ruolo $role';
  }

  @override
  String importHoldInviteWithRepos(int count, String role) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Un invito aperto a unirsi con il ruolo $role e accesso di revisione o scrittura a $count repository',
      one:
          'Un invito aperto a unirsi con il ruolo $role e accesso di revisione o scrittura a 1 repository',
    );
    return '$_temp0';
  }

  @override
  String get importHoldUnknown =>
      'Un\'autorizzazione che questa versione dell\'app non sa descrivere';

  @override
  String importHoldRestoredAt(String time) {
    return 'Ripristinata $time';
  }

  @override
  String get importHoldAccept => 'Accetta';

  @override
  String get importHoldDismiss => 'Rifiuta';

  @override
  String get importHoldAcceptTitle => 'Concedere questa autorizzazione?';

  @override
  String importHoldAcceptBody(String permission) {
    return '$permission\n\nAccettandola la concedi subito sul server.';
  }

  @override
  String get importHoldAccepted => 'Autorizzazione concessa.';

  @override
  String get importHoldNotApplied =>
      'Non è stato concesso nulla: la persona o l\'elemento a cui era destinata non esiste più in questo spazio di lavoro.';

  @override
  String get mcpWorkspaceServers => 'Server MCP dello spazio di lavoro';

  @override
  String get mcpWorkspaceServersDescription =>
      'Ogni esecuzione dell\'agente in questo spazio di lavoro riceve gli strumenti di questi server, sia in Claude Code sia nell\'harness integrato. Control Center si connette a ciascun server e ne inoltra gli strumenti.';

  @override
  String get mcpWorkspaceServersAdminsOnly =>
      'Solo gli amministratori dello spazio di lavoro possono vedere e modificare i server MCP di questo spazio di lavoro.';

  @override
  String get mcpWorkspaceServersUnavailable =>
      'I server MCP dello spazio di lavoro non sono disponibili sul server connesso.';

  @override
  String get mcpWorkspaceServersEmpty =>
      'Nessun server MCP dello spazio di lavoro';

  @override
  String get mcpWorkspaceServersEmptyDescription =>
      'Aggiungi un server per dare a ogni esecuzione dell\'agente in questo spazio di lavoro i suoi strumenti.';

  @override
  String get mcpAddServer => 'Aggiungi server';

  @override
  String get mcpStatusAwaitingApproval => 'In attesa di approvazione';

  @override
  String get mcpPublicAddressesOnly => 'Solo indirizzi pubblici';

  @override
  String get mcpApproveServer => 'Approva';

  @override
  String get mcpApprovalStdioOwner =>
      'Questo server esegue un comando sull\'host del server, con l\'utente del server. Non verrà avviato finché non lo approvi.';

  @override
  String get mcpApprovalStdioMember =>
      'Questo server esegue un comando sull\'host del server, quindi non verrà avviato finché il proprietario del server non lo approva.';

  @override
  String get mcpApprovalRemoteOwner =>
      'Questo server può raggiungere solo indirizzi pubblici. Approvalo per consentirgli di raggiungere anche la rete privata dell\'host, come localhost e la rete locale.';

  @override
  String get mcpApprovalRemoteMember =>
      'Questo server può raggiungere solo indirizzi pubblici finché il proprietario del server non lo approva.';

  @override
  String get mcpServersSettingsSubtitle =>
      'Il server MCP integrato e i server MCP i cui strumenti ricevono le esecuzioni dell\'agente in questo spazio di lavoro.';

  @override
  String get mcpPersonalServers => 'I tuoi server MCP';

  @override
  String get mcpPersonalServersDescription =>
      'Solo tu vedi questi server, e solo le esecuzioni dell\'agente che avvii in questo spazio di lavoro ne ricevono gli strumenti.';

  @override
  String get mcpPersonalServersUnavailable =>
      'I tuoi server MCP non sono disponibili sul server connesso.';

  @override
  String get mcpPersonalServersEmpty => 'Nessun server MCP tuo per ora';

  @override
  String get mcpPersonalServersEmptyDescription =>
      'Aggiungi un server per dare alle esecuzioni dell\'agente che avvii in questo spazio di lavoro i suoi strumenti.';

  @override
  String get mcpServerEditorPersonalOwner =>
      'Lo usano solo le esecuzioni dell\'agente che avvii in questo spazio di lavoro. Come proprietario del server, salvarlo lo approva.';

  @override
  String get mcpServerEditorPersonalMember =>
      'Lo usano solo le esecuzioni dell\'agente che avvii in questo spazio di lavoro. Può raggiungere solo indirizzi pubblici.';

  @override
  String get mcpServerSignInNeeded =>
      'Accedi per usare gli strumenti di questo server.';

  @override
  String get mcpServerSignIn => 'Accedi';

  @override
  String mcpServerSignInTitle(String name) {
    return 'Accedi a $name';
  }

  @override
  String mcpServerSignInWrongCode(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Restano $count tentativi.',
      one: 'Resta 1 tentativo.',
    );
    return 'Non è il codice mostrato dal browser. $_temp0';
  }

  @override
  String get mcpServerSignInEnded =>
      'Ci è voluto troppo tempo, è stato rifiutato o sono stati inseriti troppi codici errati. Ricomincia per ottenere una nuova pagina di accesso.';

  @override
  String get mcpServerSignInStartAgain => 'Ricomincia';

  @override
  String mcpServerSignedIn(String name) {
    return 'Accesso a $name eseguito.';
  }

  @override
  String get mcpRemoveServer => 'Rimuovi server';

  @override
  String mcpRemoveServerTitle(String name) {
    return 'Rimuovere $name?';
  }

  @override
  String get mcpRemoveServerBody =>
      'Le esecuzioni dell\'agente perdono gli strumenti di questo server e i valori segreti salvati vengono eliminati.';

  @override
  String mcpServerEnabledToggle(String name) {
    return 'Attiva o disattiva $name';
  }

  @override
  String get mcpServerEditorAddTitle => 'Aggiungi server MCP';

  @override
  String mcpServerEditorEditTitle(String name) {
    return 'Modifica $name';
  }

  @override
  String get mcpServerNameHelper =>
      'Lettere, cifre, trattini e trattini bassi. Gli agenti vedono i suoi strumenti con questo nome.';

  @override
  String get mcpServerNameInvalid =>
      'Usa fino a 24 lettere, cifre, trattini o trattini bassi, iniziando con una lettera o una cifra.';

  @override
  String get mcpServerNameTaken =>
      'Qui esiste già un altro server con questo nome.';

  @override
  String get mcpServerTransportLabel => 'Trasporto';

  @override
  String get mcpServerTransportStdio => 'Comando';

  @override
  String get mcpServerTransportHttp => 'HTTP';

  @override
  String get mcpServerTransportSse => 'SSE';

  @override
  String get mcpServerCommandLabel => 'Comando';

  @override
  String get mcpServerCommandRequired => 'Inserisci il comando da eseguire.';

  @override
  String get mcpServerArgsLabel => 'Argomenti';

  @override
  String get mcpServerArgsHelper => 'Un argomento per riga.';

  @override
  String get mcpServerUrlLabel => 'URL';

  @override
  String get mcpServerUrlInvalid =>
      'Inserisci un URL http o https senza nome utente, password o #fragment.';

  @override
  String get mcpServerEnvLabel => 'Variabili d\'ambiente';

  @override
  String get mcpServerHeadersLabel => 'Intestazioni';

  @override
  String get mcpServerOauthClientTitle => 'Client OAuth';

  @override
  String get mcpServerOauthClientDescription =>
      'Solo per un server che accetta l\'accesso solo da un client registrato in anticipo. Lascialo vuoto e Control Center si registra da sé.';

  @override
  String get mcpServerOauthClientSecretStored =>
      'È salvato un segreto. Inserisci un nuovo valore per sostituirlo.';

  @override
  String get mcpServerOauthClientInvalid =>
      'Inserisci un id client senza spazi. Un segreto client richiede un id client.';

  @override
  String get mcpServerRegistrationRefused =>
      'Questo server accetta solo client registrati in anticipo. Modifica il server e inserisci un id client OAuth.';

  @override
  String get mcpServerSecretsDescription =>
      'I valori vengono salvati come segreti e non vengono più mostrati.';

  @override
  String get mcpServerHeadersExample =>
      'Ad esempio, un\'intestazione Authorization con un token bearer.';

  @override
  String get mcpServerEnvAdd => 'Aggiungi variabile';

  @override
  String get mcpServerHeaderAdd => 'Aggiungi intestazione';

  @override
  String get mcpServerSecretValueHint => 'Valore';

  @override
  String get mcpServerSecretNewValueHint => 'Nuovo valore';

  @override
  String get mcpServerSecretReplace => 'Sostituisci valore';

  @override
  String get mcpServerSecretUndo => 'Annulla';

  @override
  String get mcpServerSecretRemovedOnSave => 'Rimosso al salvataggio';

  @override
  String mcpServerEnvNameInvalid(String name) {
    return '$name non è un nome di variabile valido. Usa lettere, cifre e trattini bassi, senza iniziare con una cifra.';
  }

  @override
  String mcpServerHeaderNameInvalid(String name) {
    return '$name non può essere impostato. Usa un nome di intestazione valido che la connessione non gestisce da sola.';
  }

  @override
  String get mcpServerTransportDropsValues =>
      'Cambiare il trasporto rimuove i valori salvati.';

  @override
  String get mcpServerEnabledDescription =>
      'Se disattivato, il server non viene avviato e gli agenti non vedono i suoi strumenti.';

  @override
  String get mcpServerEditorStdioMember =>
      'Viene eseguito sull\'host del server, quindi non verrà avviato finché il proprietario del server non lo approva. Modificare il modo di avvio richiede di nuovo l\'approvazione.';

  @override
  String get mcpServerEditorRemoteMember =>
      'Può raggiungere solo indirizzi pubblici finché il proprietario del server non lo approva. Modificare il modo di connessione richiede di nuovo l\'approvazione.';

  @override
  String get mcpServerEditorStdioOwner =>
      'Viene eseguito sull\'host del server con l\'utente del server. Salvando, viene approvato.';

  @override
  String get mcpServerEditorRemoteOwner =>
      'Salvando, viene approvato anche per raggiungere la rete privata dell\'host.';

  @override
  String get mcpServerRefusedInvalid =>
      'Control Center non è riuscito a salvare questo server. Controlla le sue impostazioni e riprova.';

  @override
  String get mcpServerNotFound =>
      'Questo server non esiste più. Qualcuno potrebbe averlo rimosso.';

  @override
  String get scriptToolCalls => 'Chiamate a strumenti';

  @override
  String scriptCallCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count chiamate',
      one: '1 chiamata',
    );
    return '$_temp0';
  }

  @override
  String scriptCallsRunning(int count) {
    return '$count in esecuzione';
  }

  @override
  String scriptCallsOk(int count) {
    return '$count riuscite';
  }

  @override
  String scriptCallsFailed(int count) {
    return '$count non riuscite';
  }

  @override
  String scriptCallsDenied(int count) {
    return '$count negate';
  }

  @override
  String scriptCallsCancelled(int count) {
    return '$count annullate';
  }

  @override
  String scriptCallsQueued(int count) {
    return '$count in coda';
  }

  @override
  String scriptCallsSkipped(int count) {
    return '$count saltate';
  }

  @override
  String get scriptStepQueued => 'In coda';

  @override
  String get scriptStepSkipped => 'Saltato';

  @override
  String get scriptGroupLoop => 'Ciclo';

  @override
  String get scriptGroupEach => 'Per ogni';

  @override
  String get scriptGroupParallel => 'In parallelo';

  @override
  String get scriptGroupFunction => 'Funzione';

  @override
  String scriptCallsHidden(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Mostra $count chiamate in più',
      one: 'Mostra 1 chiamata in più',
    );
    return '$_temp0';
  }

  @override
  String get scriptCallsUnplaced => 'Chiamate non collocate nello script';

  @override
  String get scriptToolComputed => 'Strumento';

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
      other: '$count righe',
      one: '1 riga',
    );
    return '$_temp0';
  }

  @override
  String get scriptStateRunning => 'In esecuzione';

  @override
  String get scriptStateCompleted => 'Completato';

  @override
  String get scriptStateFailed => 'Non riuscito';

  @override
  String get scriptStateTimedOut => 'Tempo scaduto';

  @override
  String get scriptStateCancelled => 'Annullato';

  @override
  String get scriptStateMemoryExceeded => 'Memoria esaurita';

  @override
  String get scriptStateOutputExceeded => 'Output troppo lungo';

  @override
  String get scriptStateSandboxError => 'Errore della sandbox';

  @override
  String get scriptStateRefused => 'Rifiutato';

  @override
  String get transcriptToolDenied => 'Negato';

  @override
  String get transcriptStatusRunningScript => 'Esecuzione di uno script…';

  @override
  String get scriptOriginLine => 'Da uno script che l\'agente sta eseguendo';

  @override
  String get scriptOriginShow => 'Mostra script';

  @override
  String get codeModeTitle => 'Modalità codice';

  @override
  String get codeModeSubtitle =>
      'Gli agenti possono scrivere un breve script che chiama i loro strumenti invece di chiamarli uno alla volta.';

  @override
  String get codeModeUnavailable => 'Non disponibile';

  @override
  String codeModeUnavailableNote(String reason) {
    return 'Questo server non può eseguire script, quindi gli agenti qui chiamano i loro strumenti uno alla volta. Il server indica: $reason';
  }

  @override
  String get codeModeNoReason => 'non è stato fornito alcun motivo.';

  @override
  String get codeModeViewExecutions => 'Visualizza esecuzioni di codice';

  @override
  String get codeModeLimitsLabel => 'Limiti';

  @override
  String get codeModeLimitsSubtitle =>
      'Quanto a lungo e quanto lontano può spingersi uno script. I valori predefiniti vanno bene per la maggior parte degli spazi di lavoro.';

  @override
  String get codeModeLimitsDisclosure => 'Modifica limiti';

  @override
  String get codeModeLimitsAtDefaults => 'Predefiniti';

  @override
  String codeModeLimitsChangedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count modificati',
      one: '1 modificato',
    );
    return '$_temp0';
  }

  @override
  String get codeModeLimitsUseDefaults => 'Usa i predefiniti';

  @override
  String get codeModeLimitWallClock => 'Tempo per script';

  @override
  String get codeModeLimitWallClockHelp =>
      'Il tempo di attesa di una persona non conta.';

  @override
  String get codeModeLimitCpu => 'Tempo di processore';

  @override
  String get codeModeLimitCpuHelp =>
      'Tempo che lo script stesso dedica al calcolo.';

  @override
  String get codeModeLimitHeap => 'Memoria';

  @override
  String get codeModeLimitHeapHelp =>
      'Memoria che lo script può usare durante l\'esecuzione.';

  @override
  String get codeModeLimitNestedCalls => 'Chiamate a strumenti per script';

  @override
  String get codeModeLimitNestedCallsHelp =>
      'Le chiamate oltre questo limite vengono rifiutate e lo script ne viene informato.';

  @override
  String get codeModeLimitInFlight => 'Chiamate contemporanee';

  @override
  String get codeModeLimitInFlightHelp =>
      'Chiamate che uno script può avere in esecuzione nello stesso momento.';

  @override
  String get codeModeLimitOutputTokens => 'Output letto dall\'agente';

  @override
  String get codeModeLimitOutputTokensHelp =>
      'L\'output più lungo viene accorciato; l\'agente può leggere il resto su richiesta.';

  @override
  String codeModeLimitRange(String defaultValue, String min, String max) {
    return 'Predefinito $defaultValue. Da $min a $max.';
  }

  @override
  String codeModeLimitOutOfRange(String min, String max) {
    return 'Inserisci un numero intero da $min a $max.';
  }

  @override
  String get codeModeSuffixSeconds => 's';

  @override
  String get codeModeSuffixMebibytes => 'MiB';

  @override
  String get codeModeSuffixCalls => 'chiamate';

  @override
  String get codeModeSuffixTokens => 'token';

  @override
  String codeModeServerCap(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Questo server esegue al massimo $count script alla volta, in tutti gli spazi di lavoro.',
      one:
          'Questo server esegue al massimo 1 script alla volta, in tutti gli spazi di lavoro.',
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
      'Il server non conosce uno di questi limiti.';

  @override
  String get codeModeRefusedLimitOutOfRange =>
      'Uno di questi limiti è al di fuori di ciò che il server consente.';

  @override
  String get codeModeRefusedUnknownSetting =>
      'Il server non riconosce questa impostazione.';

  @override
  String get runsPageTitle => 'Esecuzioni';

  @override
  String get runsPageSubtitle =>
      'Ogni esecuzione di agente in questo spazio di lavoro, dalla più recente: su cosa è girata, come è finita e i suoi log.';

  @override
  String get runsFilterSpace => 'Spazio';

  @override
  String get runsFilterConversation => 'Conversazione';

  @override
  String get runsFilterRole => 'Ruolo';

  @override
  String runsFilterChildrenOf(String title) {
    return 'Conversazioni figlie di $title';
  }

  @override
  String get runsFilterModel => 'Modello';

  @override
  String get runsFilterStatus => 'Stato';

  @override
  String get runsFilterEndReason => 'Come è terminata';

  @override
  String get runsFilterAll => 'Tutte';

  @override
  String get runsFilterClear => 'Cancella filtri';

  @override
  String get runsEmpty => 'Nessuna esecuzione corrisponde';

  @override
  String get runsEmptyDescription =>
      'Le esecuzioni compaiono qui non appena un agente inizia a lavorare.';

  @override
  String get runsLoadOlder => 'Carica esecuzioni precedenti';

  @override
  String get runsAllLoaded => 'Nessuna esecuzione precedente';

  @override
  String runsLoadOlderFailed(String reason) {
    return 'Impossibile caricare le esecuzioni precedenti: $reason';
  }

  @override
  String runsRowLabel(String conversation, String status, String started) {
    return 'Esecuzione in $conversation, $status, avviata $started';
  }

  @override
  String get runsDurationRunning => 'In corso';

  @override
  String get runEndCompleted => 'Completata';

  @override
  String get runEndError => 'Non riuscita';

  @override
  String get runEndStoppedByUser => 'Fermata da una persona';

  @override
  String get runEndBudget => 'Budget raggiunto';

  @override
  String get runEndSilence => 'Nessun segnale';

  @override
  String get runEndUsageLimit => 'Limite di utilizzo';

  @override
  String get runEndServerStopped => 'Server arrestato';

  @override
  String get runEndArchived =>
      'Interrotta: la sua conversazione è stata archiviata';

  @override
  String get runDetailBack => 'Tutte le esecuzioni';

  @override
  String get runDetailNotFound => 'Questa esecuzione non è disponibile';

  @override
  String get runDetailStarted => 'Avviata';

  @override
  String get runDetailEnded => 'Terminata';

  @override
  String get runDetailDuration => 'Durata';

  @override
  String get runDetailModel => 'Modello';

  @override
  String get runDetailEndReason => 'Come è terminata';

  @override
  String get runDetailConversation => 'Conversazione';

  @override
  String get runDetailOpenConversation => 'Apri conversazione';

  @override
  String get runDetailError => 'Errore';

  @override
  String get runDetailSummary => 'Riepilogo';

  @override
  String get runDetailParent => 'Avviata da';

  @override
  String get runDetailChildren => 'Esecuzioni avviate';

  @override
  String get runDetailTranscript => 'Trascrizione';

  @override
  String get runDetailRawLog => 'Log grezzo';

  @override
  String get runDetailLogPath => 'File di log';

  @override
  String get runDetailCopyLogPath => 'Copia percorso del log';

  @override
  String get runDetailNoLog => 'Questa esecuzione non ha scritto alcun log';

  @override
  String get runDetailLogTrimmed =>
      'Le righe più vecchie sono state eliminate dal server';

  @override
  String get runDetailLogFailed => 'Impossibile leggere il log';

  @override
  String get runDetailRecord => 'Esecuzione';

  @override
  String get agentsPanelViewLogs => 'Vedi log';

  @override
  String get observabilityRunsButton => 'Esecuzioni';

  @override
  String get paletteRuns => 'Esecuzioni degli agenti';

  @override
  String get codeExecutionsTitle => 'Esecuzioni di codice';

  @override
  String get codeExecutionsSubtitle =>
      'Script eseguiti dagli agenti in questo spazio di lavoro, con ogni chiamata a strumento effettuata.';

  @override
  String get codeExecutionsEmpty =>
      'Nessuno script è ancora stato eseguito qui.';

  @override
  String get codeExecutionsEmptyFiltered =>
      'Nessuno script corrisponde a questi filtri.';

  @override
  String get codeExecutionsStatusFilter => 'Esito';

  @override
  String get codeExecutionsAllOutcomes => 'Tutti gli esiti';

  @override
  String codeExecutionsOutcomeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count esiti',
      one: '1 esito',
    );
    return '$_temp0';
  }

  @override
  String get codeExecutionsScopeRun => 'Script di un\'esecuzione';

  @override
  String get codeExecutionsScopeConversation => 'Script di una conversazione';

  @override
  String get codeExecutionsShowAll => 'Mostra tutto';

  @override
  String get codeExecutionUntitled => 'Script senza titolo';

  @override
  String get codeExecutionRecord => 'Registrazione';

  @override
  String get codeExecutionBackToList => 'Torna alle esecuzioni di codice';

  @override
  String get codeExecutionNotFound =>
      'Questa esecuzione di codice non è in questo spazio di lavoro. Potrebbe essere stata rimossa insieme alla sua esecuzione.';

  @override
  String get codeExecutionRefusedSpace =>
      'Questo script è stato eseguito in uno spazio che non puoi aprire, quindi la sua registrazione resta nascosta.';

  @override
  String get codeExecutionOpenRecord => 'Apri registrazione';

  @override
  String get codeExecutionFactStarted => 'Avviato';

  @override
  String get codeExecutionFactDuration => 'Durata';

  @override
  String get codeExecutionFactCalls => 'Chiamate a strumenti';

  @override
  String get codeExecutionFactSurface => 'Eseguito tramite';

  @override
  String get codeExecutionSurfaceHarness => 'Agente integrato';

  @override
  String get codeExecutionSurfaceMcp => 'Agente esterno';

  @override
  String get codeExecutionFactCpu => 'Tempo di processore';

  @override
  String get codeExecutionFactMemory => 'Picco di memoria';

  @override
  String get codeExecutionOpenConversation => 'Apri conversazione';

  @override
  String get codeExecutionRunScripts => 'Script di questa esecuzione';

  @override
  String get codeExecutionScript => 'Script';

  @override
  String get codeExecutionConsole => 'Console';

  @override
  String get codeExecutionOutputTruncated =>
      'L\'output è stato tagliato per rientrare in ciò che viene conservato.';

  @override
  String get codeExecutionNoPayload =>
      'Lo script e il suo output non vengono più conservati.';

  @override
  String codeExecutionCallsHeading(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count chiamate a strumenti',
      one: '1 chiamata a strumento',
      zero: 'Chiamate a strumenti',
    );
    return '$_temp0';
  }

  @override
  String get codeExecutionNoCalls => 'Lo script non ha chiamato strumenti.';

  @override
  String get codeExecutionCallCompleted => 'Completato';

  @override
  String get codeExecutionCallFailed => 'Non riuscito';

  @override
  String get codeExecutionCallDenied => 'Negato';

  @override
  String get codeExecutionCallCancelled => 'Annullato';

  @override
  String get codeExecutionCallTimedOut => 'Tempo scaduto';

  @override
  String get codeExecutionCallUnknownTool => 'Strumento sconosciuto';

  @override
  String get codeExecutionCallInvalidArgs => 'Argomenti non validi';

  @override
  String get codeExecutionGateAllowed => 'Consentito';

  @override
  String get codeExecutionGateApproved => 'Approvato da una persona';

  @override
  String get codeExecutionGateDenied => 'Negato';

  @override
  String get codeExecutionGateNotReached => 'Non verificato';

  @override
  String codeExecutionCallWaited(String duration) {
    return 'Attesa di $duration per una persona';
  }

  @override
  String get codeExecutionCallArguments => 'Argomenti';

  @override
  String get codeExecutionCallResult => 'Risultato';

  @override
  String codeExecutionCallResultSize(String size) {
    return 'Restituiti $size';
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
      'Lo script ha generato un errore che nessuno ha gestito.';

  @override
  String codeExecutionEndedScriptErrorNamed(String name) {
    return 'Lo script ha generato $name e nessuno lo ha gestito.';
  }

  @override
  String get codeExecutionEndedStalled =>
      'Lo script ha atteso qualcosa che non poteva mai terminare.';

  @override
  String get codeExecutionEndedCpu =>
      'Lo script ha esaurito il suo tempo di processore.';

  @override
  String get codeExecutionEndedHeap =>
      'Lo script ha raggiunto il limite di memoria.';

  @override
  String get codeExecutionEndedOutput =>
      'Lo script ha prodotto più output di quanto consentito.';

  @override
  String get codeExecutionEndedDeadline =>
      'Lo script ha esaurito il tempo a disposizione.';

  @override
  String get codeExecutionEndedCancelled =>
      'Lo script è stato annullato prima di terminare.';

  @override
  String get codeExecutionEndedShutdown =>
      'Il server si è spento mentre lo script era in esecuzione.';

  @override
  String get codeExecutionEndedServerStopped =>
      'Il server si è arrestato mentre lo script era in esecuzione. La registrazione è stata chiusa al riavvio del server.';

  @override
  String get codeExecutionEndedInternal =>
      'Il programma che esegue gli script ha riscontrato un errore interno.';

  @override
  String get codeExecutionEndedStart =>
      'Il programma che esegue gli script non è riuscito ad avviarsi.';

  @override
  String get codeExecutionEndedLockdown =>
      'Il programma che esegue gli script non è riuscito a limitarsi, quindi lo script non è stato eseguito.';

  @override
  String get codeExecutionEndedExited =>
      'Il programma che esegue gli script si è interrotto prima che lo script terminasse.';

  @override
  String get codeExecutionEndedRunnerBrokeRules =>
      'Il programma che esegue gli script ha violato le regole previste ed è stato arrestato.';

  @override
  String get codeExecutionEndedUnresponsive =>
      'Il programma che esegue gli script non risponde ed è stato arrestato.';

  @override
  String get codeExecutionEndedHostError =>
      'Il server ha riscontrato un errore durante l\'esecuzione dello script.';

  @override
  String get codeExecutionRunningNote =>
      'Ancora in esecuzione. Le sue chiamate a strumenti compaiono qui man mano che terminano, e il suo esito alla fine.';

  @override
  String codeModeServerWorkspaceShare(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Gli script di uno spazio di lavoro ne usano al massimo $count.',
      one: 'Gli script di uno spazio di lavoro ne usano al massimo 1.',
    );
    return '$_temp0';
  }

  @override
  String get wakeOriginGoal => 'Obiettivo';

  @override
  String get wakeOriginGoalCheck => 'Controllo obiettivo';

  @override
  String get wakeOriginGoalReview => 'Revisione obiettivo';

  @override
  String get wakeOriginSchedule => 'Pianificazione';

  @override
  String get wakeOriginWatch => 'Monitoraggio';

  @override
  String wakeOriginReplyFrom(String source, String agent) {
    String _temp0 = intl.Intl.selectLogic(source, {
      'parent': 'Risposta dalla conversazione padre',
      'other': 'Risposta da $agent',
    });
    return '$_temp0';
  }

  @override
  String get wakeOriginReply => 'Risposta';

  @override
  String wakeOriginMessageFrom(String source, String agent) {
    String _temp0 = intl.Intl.selectLogic(source, {
      'parent': 'Messaggio dalla conversazione padre',
      'other': 'Messaggio da $agent',
    });
    return '$_temp0';
  }

  @override
  String get wakeOriginMessage => 'Messaggio';

  @override
  String wakeOriginWorkFinishedBy(String source, String agent) {
    String _temp0 = intl.Intl.selectLogic(source, {
      'parent': 'Lavoro completato dalla conversazione padre',
      'other': 'Lavoro completato da $agent',
    });
    return '$_temp0';
  }

  @override
  String get wakeOriginWorkFinished => 'Lavoro completato';

  @override
  String get wakeOriginLimitReset => 'Limite ripristinato';

  @override
  String get wakeOriginRecovery => 'Ripristino';

  @override
  String get wakeOriginAssignment => 'Assegnazione';

  @override
  String get wakeOriginPipelineStep => 'Passo della pipeline';

  @override
  String get wakeOriginImprovementReview => 'Revisione dei miglioramenti';

  @override
  String get wakeKindStopped =>
      'Trattenuto perché una persona ha fermato l\'esecuzione.';

  @override
  String get wakeKindAttempts => 'La consegna è fallita tre volte.';

  @override
  String get wakeKindAgentDeleted => 'La conversazione non esiste più.';

  @override
  String get wakeKindAgentNotDispatchable =>
      'La conversazione figlia è stata chiusa.';

  @override
  String get wakeKindConversationArchived => 'La conversazione è archiviata.';

  @override
  String get wakeKindPersonRemoved =>
      'La persona per cui agisce ha lasciato lo spazio di lavoro.';

  @override
  String get wakeKindBudgetBlocked => 'Un budget blocca un\'esecuzione.';

  @override
  String get wakeKindTakeOver =>
      'Una persona ha preso il controllo del worktree.';

  @override
  String get wakeKindRateCapConversation =>
      'Questa conversazione ha avviato 30 esecuzioni da risvegli nell\'ultima ora.';

  @override
  String get wakeKindRateCapWorkspace =>
      'Questo spazio di lavoro ha avviato 300 esecuzioni da risvegli nell\'ultima ora.';

  @override
  String get wakeKindLiveRunNoInput =>
      'L\'esecuzione attiva dell\'agente qui non accetta input.';

  @override
  String get wakeKindLiveRunOtherOptions =>
      'L\'esecuzione attiva dell\'agente qui procede in modo diverso, quindi questa ne avvia una propria dopo di essa.';

  @override
  String get wakeKindLiveRunOtherPerson =>
      'L\'esecuzione attiva dell\'agente qui agisce per un\'altra persona, quindi questa ne avvia una propria dopo di essa.';

  @override
  String get wakeKindDispatchRefused =>
      'Non è stato possibile avviare l\'esecuzione.';

  @override
  String get wakeKindSandboxUnavailable =>
      'Nessuna sandbox è disponibile per un\'esecuzione in sola lettura.';

  @override
  String get wakeKindReadOnlyUnavailable =>
      'Il backend di questo agente non può mantenere un\'esecuzione in sola lettura.';

  @override
  String get wakeKindServerStopped =>
      'Il riavvio del server ha fermato l\'esecuzione.';

  @override
  String get wakeKindServerRestarted =>
      'Il server si è riavviato durante l\'esecuzione di una persona.';

  @override
  String get wakeKindGuardFailed =>
      'Un controllo prima della consegna non è riuscito.';

  @override
  String get wakeKindLimit =>
      'In attesa che il limite di utilizzo del provider si ripristini.';

  @override
  String get wakeKindLimitRunLive =>
      'In attesa che l\'esecuzione al limite di utilizzo termini.';

  @override
  String get wakeKindWakeMissed => 'Perso mentre il server era spento.';

  @override
  String get wakeKindPipelineRunEnded =>
      'La sua esecuzione della pipeline è terminata.';

  @override
  String get wakeKindGoalEnded => 'Il suo obiettivo è terminato.';

  @override
  String get wakeKindGoalBudgetExhausted =>
      'Il suo obiettivo ha esaurito il budget.';

  @override
  String get wakeKindGoalReviewStale =>
      'L\'obiettivo è cambiato da quando è stata richiesta questa revisione.';

  @override
  String get wakeKindGoalPaused => 'Il suo obiettivo è in pausa.';

  @override
  String get wakeKindGoalHeld => 'Il suo obiettivo è trattenuto.';

  @override
  String get wakeKindGoalStopped => 'Il suo obiettivo è stato fermato.';

  @override
  String get wakeKindAskSettled =>
      'La domanda a cui risponde era già stata chiusa.';

  @override
  String get wakeKindRuleEnded => 'La sua pianificazione è terminata.';

  @override
  String get wakeKindUnknown =>
      'Per un motivo che questa versione non riconosce:';

  @override
  String wakeStripHeader(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count risvegli in attesa',
      one: '1 risveglio in attesa',
    );
    return '$_temp0';
  }

  @override
  String wakeStripDue(String time) {
    return 'Scadenza $time';
  }

  @override
  String get wakeStripDueNow => 'In scadenza ora';

  @override
  String get wakeStripHeld => 'Trattenuto';

  @override
  String wakeStripExpires(String time) {
    return 'Scade $time';
  }

  @override
  String wakeStripAttempt(int attempt) {
    return 'Tentativo $attempt';
  }

  @override
  String get wakeStripCancel => 'Annulla risveglio';

  @override
  String get wakeStripDeliverNow => 'Consegna ora';

  @override
  String get wakeStripResume => 'Riprendi';

  @override
  String get wakeStripDismiss => 'Ignora';

  @override
  String get wakeStripResumeAll => 'Riprendi tutti';

  @override
  String get wakeStripResumeOnlyTheirs =>
      'Solo la persona la cui esecuzione è questa può riprenderla.';

  @override
  String get wakeReceiptStarted => 'Esecuzione avviata.';

  @override
  String get wakeReceiptPushed => 'Consegnato all\'esecuzione attiva.';

  @override
  String wakeReceiptWaiting(String reason) {
    return 'Ancora in attesa. $reason';
  }

  @override
  String wakeReceiptSkipped(String reason) {
    return 'Non consegnato. $reason';
  }

  @override
  String get wakeReceiptDuplicate => 'Già consegnato.';

  @override
  String wakeReleased(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ripresi $count risvegli.',
      one: 'Ripreso 1 risveglio.',
      zero: 'Non è stato ripreso nulla.',
    );
    return '$_temp0';
  }

  @override
  String get wakeRefusalNotYours =>
      'Questo risveglio agisce per un\'altra persona. Solo lei può consegnarlo o riprenderlo.';

  @override
  String get wakeRefusalSettled => 'Questo risveglio si è già concluso.';

  @override
  String heldSteeringHeader(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count messaggi trattenuti',
      one: '1 messaggio trattenuto',
    );
    return '$_temp0';
  }

  @override
  String get heldSteeringResume => 'Invia i messaggi trattenuti';

  @override
  String get heldSteeringDelete => 'Elimina messaggio trattenuto';

  @override
  String heldSteeringReleased(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Inviati $count messaggi trattenuti.',
      one: 'Inviato 1 messaggio trattenuto.',
      zero: 'Non c\'era nulla di trattenuto.',
    );
    return '$_temp0';
  }

  @override
  String workFeedWoke(int count, String who, String agent) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.selectLogic(who, {
      'checker':
          'Ha risvegliato il checker per $countString elementi in attesa',
      'unnamed':
          'Ha risvegliato l\'agente di questa conversazione per $countString elementi in attesa',
      'other': 'Ha risvegliato $agent per $countString elementi in attesa',
    });
    String _temp1 = intl.Intl.selectLogic(who, {
      'checker': 'Ha risvegliato il checker',
      'unnamed': 'Ha risvegliato l\'agente di questa conversazione',
      'other': 'Ha risvegliato $agent',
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
      'checker': 'Un risveglio per il checker non è stato consegnato.',
      'unnamed':
          'Un risveglio per l\'agente di questa conversazione non è stato consegnato.',
      'other': 'Un risveglio per $agent non è stato consegnato.',
    });
    return '$_temp0';
  }

  @override
  String workFeedWakeMissed(String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'checker':
          'Un risveglio per il checker è stato perso mentre il server era spento.',
      'unnamed':
          'Un risveglio per l\'agente di questa conversazione è stato perso mentre il server era spento.',
      'other':
          'Un risveglio per $agent è stato perso mentre il server era spento.',
    });
    return '$_temp0';
  }

  @override
  String workFeedScheduleCreated(String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'unnamed':
          'Pianificazione impostata per l\'agente di questa conversazione.',
      'other': 'Pianificazione impostata per $agent.',
    });
    return '$_temp0';
  }

  @override
  String workFeedScheduleEnded(String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'unnamed':
          'La pianificazione per l\'agente di questa conversazione è terminata.',
      'other': 'La pianificazione per $agent è terminata.',
    });
    return '$_temp0';
  }

  @override
  String get workFeedOpenSchedule => 'Apri pianificazione';

  @override
  String workFeedNoteFromAgent(String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'unnamed':
          'L\'agente di questa conversazione ha lasciato questa nota per sé, con parole sue:',
      'other': '$agent ha lasciato questa nota per sé, con parole sue:',
    });
    return '$_temp0';
  }

  @override
  String get workFeedNoteFromPerson =>
      'Un promemoria impostato da una persona:';

  @override
  String workFeedLimitParkHeld(String provider, String time) {
    return 'In pausa al limite di utilizzo di $provider. Il limite si ripristina alle $time.';
  }

  @override
  String workFeedLimitParkPending(String provider, String time) {
    return 'In pausa al limite di utilizzo di $provider. Riprende alle $time.';
  }

  @override
  String workFeedLimitParkResumed(String provider) {
    return 'Ripreso dopo il limite di utilizzo di $provider.';
  }

  @override
  String workFeedLimitParkGone(String provider) {
    return 'Non è più in attesa del limite di utilizzo di $provider.';
  }

  @override
  String get workFeedLimitParkResume => 'Riprendi';

  @override
  String get workFeedLimitParkCancel => 'Annulla';

  @override
  String workFeedStillInFlight(String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'unnamed':
          'Stato consegnato all\'agente di questa conversazione dopo la compattazione',
      'other': 'Stato consegnato a $agent dopo la compattazione',
    });
    return '$_temp0';
  }

  @override
  String get workFeedShowDetails => 'Mostra dettagli';

  @override
  String get workFeedHideDetails => 'Nascondi dettagli';

  @override
  String get workFeedCommandRefused => 'Il comando è stato rifiutato.';

  @override
  String get wakeRuleEndFired => 'Ha eseguito la sua unica volta.';

  @override
  String get wakeRuleEndExpired => 'Ha raggiunto la data di fine.';

  @override
  String get wakeRuleEndRunCap => 'Ha esaurito le sue esecuzioni.';

  @override
  String get wakeRuleEndCostCap => 'Ha raggiunto il suo limite di costo.';

  @override
  String get wakeRuleEndGoalEnded => 'Il suo obiettivo è terminato.';

  @override
  String get wakeRuleEndCancelled => 'È stata annullata.';

  @override
  String get wakeRuleEndMemberRemoved =>
      'La persona per cui agisce ha lasciato lo spazio di lavoro.';

  @override
  String get wakeRuleEndInvalidRow =>
      'Le sue impostazioni salvate non possono essere lette.';

  @override
  String get wakeRuleRefusalIntervalTooShort =>
      'L\'intervallo è troppo breve. Scegline uno più lungo.';

  @override
  String get wakeRuleRefusalTooSoon =>
      'Quell\'orario è troppo vicino. Scegline uno successivo.';

  @override
  String get wakeRuleRefusalLineageEnded =>
      'Questa catena di risvegli ha esaurito le sue esecuzioni o il suo tempo.';

  @override
  String get wakeRuleRefusalWatchTargetUnreadable =>
      'Non puoi leggere ciò che questo monitorerebbe.';

  @override
  String get wakeRuleRefusalExpiryRequired =>
      'Dagli una fine, per esempio --days 3.';

  @override
  String get wakeRuleRefusalLimitReached =>
      'Questa conversazione ha già tutte le pianificazioni che può avere.';

  @override
  String get wakeRuleRefusalInvalidWhen => 'Non è possibile leggere l\'orario.';

  @override
  String get wakeRuleRefusalNoteTooLong => 'La nota è troppo lunga.';

  @override
  String get wakeRuleRefusalExpiryTooLong => 'La fine è troppo lontana.';

  @override
  String get wakeRuleRefusalLimitOutOfRange =>
      'Un limite di esecuzioni, giorni o budget è fuori intervallo.';

  @override
  String get wakeRuleRefusalNextOutsideLoop =>
      'Solo un ciclo può scegliere da sé il prossimo orario.';

  @override
  String get wakeRuleRefusalWatchRefused => 'Questo non può essere monitorato.';

  @override
  String get wakeRuleRefusalRuleEnded =>
      'Questa pianificazione è già terminata.';

  @override
  String get wakeRuleRefusalNotYours =>
      'Questa pianificazione appartiene a qualcun altro.';

  @override
  String get workRefusalUnknown => 'Il server ha rifiutato questo:';

  @override
  String get goalRefusalAlreadyActive =>
      'Questa conversazione ha già un obiettivo attivo.';

  @override
  String get goalRefusalNotInReview =>
      'Questo obiettivo non è in attesa di revisione.';

  @override
  String get goalRefusalEvidenceIncomplete =>
      'Le prove dell\'obiettivo sono incomplete.';

  @override
  String get goalRefusalClaimPending =>
      'L\'affermazione che è completato è ancora in verifica.';

  @override
  String get goalRefusalNotActiveSegment =>
      'Questo obiettivo non ha nessun segmento in esecuzione.';

  @override
  String get goalRefusalNotYours =>
      'Solo la persona che ha avviato questo obiettivo può farlo.';

  @override
  String get goalRefusalNotPaused => 'Metti prima in pausa l\'obiettivo.';

  @override
  String get goalRefusalContractInvalid =>
      'Il contratto dell\'obiettivo non può essere letto.';

  @override
  String get goalRefusalCommandInvalid =>
      'Questo comando /goal non può essere letto.';

  @override
  String goalCardWorking(int segment) {
    return 'In corso · segmento $segment';
  }

  @override
  String get goalCardWaiting => 'In attesa del prossimo risveglio';

  @override
  String get goalCardVerifying =>
      'Verifica in corso per capire se è completato';

  @override
  String goalCardLimitUntil(String time) {
    return 'In pausa al limite di utilizzo · riprende alle $time';
  }

  @override
  String get goalCardLimit => 'In pausa al limite di utilizzo';

  @override
  String get goalCardPerson => 'Serve una persona';

  @override
  String get goalCardByPerson => 'In pausa per decisione di una persona';

  @override
  String get goalCardNeedsReview =>
      'In attesa di revisione: dichiara di essere completato, ma nulla lo ha confermato';

  @override
  String goalCardSegments(int run, int max) {
    return 'Segmento $run di $max';
  }

  @override
  String goalCardSegmentsNoCap(int run) {
    return 'Segmento $run';
  }

  @override
  String goalCardMoney(String spent, String cap) {
    return '$spent di $cap';
  }

  @override
  String goalCardTimeLeft(String time) {
    return '$time rimanenti';
  }

  @override
  String get goalCardOverdue => 'Oltre la scadenza';

  @override
  String get goalCardDoneMeans => 'Completato significa';

  @override
  String get goalCardChecks => 'Controlli';

  @override
  String get goalCardCheckPassed => 'Superato';

  @override
  String goalCardCheckFailed(int code) {
    return 'Non riuscito · uscita $code';
  }

  @override
  String get goalCardCheckTimedOut => 'Tempo scaduto';

  @override
  String get goalCardCheckNotRerun => 'Non rieseguito: nulla è cambiato';

  @override
  String get goalCardCheckBroken => 'Impossibile eseguire';

  @override
  String get goalCardCheckNotRun => 'Non ancora eseguito';

  @override
  String get goalCardCriterionMet => 'Soddisfatto';

  @override
  String get goalCardCriterionUnmet => 'Non soddisfatto';

  @override
  String get goalCardCriterionCannotTell => 'Impossibile dirlo';

  @override
  String get goalCardVerdictPass => 'Ultimo controllo: completato';

  @override
  String get goalCardVerdictFail => 'Ultimo controllo: non completato';

  @override
  String get goalCardVerdictCannotVerify =>
      'Ultimo controllo: impossibile stabilirlo';

  @override
  String get goalCardConcerns => 'Dubbi';

  @override
  String goalCardVerifiedBy(String agent) {
    return 'Verificato da $agent';
  }

  @override
  String get goalCardVerifiedBySelf =>
      'Verificato dall\'agente stesso (nessun checker separato)';

  @override
  String get goalCardClosedByPerson =>
      'Chiuso da una persona senza un controllo superato';

  @override
  String get goalCardNoMachineCheck => 'Nessun controllo automatico';

  @override
  String get goalCardAddCheck => 'Aggiungi un controllo';

  @override
  String get goalCardOpen => 'Apri obiettivo';

  @override
  String get goalCardApprove => 'Approva completamento';

  @override
  String get goalCardApproveTitle =>
      'Chiudere questo obiettivo come completato?';

  @override
  String get goalCardApproveBody =>
      'Nessun controllo lo ha confermato. Lo chiudi con la tua parola, e l\'obiettivo registra che una persona lo ha chiuso senza verifica.';

  @override
  String get goalCardApproveConfirm => 'Chiudi come completato';

  @override
  String get goalCardResumeNotYours =>
      'Riprenderlo o aumentarne il budget spetta a chi lo ha avviato.';

  @override
  String get goalHoldDetailStalled => 'Nessun progresso negli ultimi segmenti.';

  @override
  String get goalHoldDetailStalledWaiting =>
      'In attesa, dopo segmenti senza progresso.';

  @override
  String get goalHoldDetailVerificationFailed =>
      'L\'ultimo controllo non è riuscito.';

  @override
  String get goalHoldDetailCannotVerify =>
      'Il checker non è riuscito a stabilire se è completato.';

  @override
  String get goalHoldDetailSandboxUnavailable =>
      'Nessuna sandbox è disponibile per eseguire i suoi controlli.';

  @override
  String get goalHoldDetailCheckerUnavailable =>
      'Il suo agente checker non è disponibile. Scegline un altro, poi riprendi.';

  @override
  String get goalHoldDetailCheckBroken =>
      'Questo controllo non può essere eseguito:';

  @override
  String get goalHoldDetailWakeSkipped =>
      'Il suo risveglio non è stato consegnato.';

  @override
  String get goalHoldDetailClaimPending =>
      'L\'affermazione che è completato attende un controllo.';

  @override
  String get goalHoldDetailUnanswered =>
      'Una domanda o una richiesta di approvazione a una persona è rimasta senza risposta.';

  @override
  String get goalHoldDetailLimitParks =>
      'Ha raggiunto i limiti di utilizzo troppo spesso. Controllalo, poi riprendi.';

  @override
  String get goalHoldDetailInput =>
      'In attesa di una risposta nella conversazione.';

  @override
  String get slashHintGoal =>
      'Lavora verso un obiettivo finché è completato. Opzioni: --check, --checker, --fresh, --unattended';

  @override
  String get slashHintLoop =>
      'Ripeti un\'attività, a ogni intervallo o al ritmo dell\'agente';

  @override
  String get slashHintSchedule =>
      'Esegui un\'attività più tardi: tra 2h, alle 09:00 o con cron';

  @override
  String get slashHintRefine =>
      'Rivedi il lavoro di questa conversazione e proponi miglioramenti';

  @override
  String get notifGoalCompleted => 'Obiettivo completato';

  @override
  String get notifGoalFailed => 'Obiettivo non riuscito';

  @override
  String get notifGoalCancelled => 'Obiettivo annullato';

  @override
  String get notifGoalBudgetExhausted => 'L\'obiettivo ha esaurito il budget';

  @override
  String get notifGoalNeedsReview => 'Un obiettivo attende la tua revisione';

  @override
  String get notifGoalNeedsPerson => 'Un obiettivo ha bisogno di te';

  @override
  String get notifGoalOnHold => 'Un obiettivo è trattenuto';

  @override
  String get notifWakeRuleEnded => 'Una pianificazione è terminata';

  @override
  String notifWaitingDigest(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cose attendono di te',
      one: '1 cosa attende di te',
    );
    return '$_temp0';
  }

  @override
  String notifImprovementProposed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Sono stati proposti $count miglioramenti',
      one: 'È stato proposto un miglioramento',
    );
    return '$_temp0';
  }

  @override
  String get notifPipelineRunHeld =>
      'Un\'esecuzione della pipeline è trattenuta al suo budget';

  @override
  String notifPipelineRunHeldBody(String spent, String cap) {
    return 'Spesi $spent di $cap';
  }

  @override
  String get inboxGoalNeedsReview => 'L\'obiettivo attende la revisione';

  @override
  String get inboxGoalNeedsPerson => 'L\'obiettivo ha bisogno di te';

  @override
  String get inboxImprovementProposed => 'Miglioramento proposto';

  @override
  String get improvementRefusalAlreadyDecided =>
      'Qualcuno ha già deciso su questa proposta.';

  @override
  String get improvementRefusalCampaignRequired =>
      'Questa modifica non ha superato una valutazione sulla competenza attuale, oppure la competenza è cambiata dopo la misurazione. Esegui di nuovo la valutazione.';

  @override
  String get improvementRefusalChangedSince =>
      'Il bersaglio è cambiato da quando è stato proposto. Rifiutala e lascia che l\'agente proponga di nuovo.';

  @override
  String get improvementRefusalTargetMissing =>
      'Ciò che questa proposta modifica non esiste più.';

  @override
  String get improvementRefusalCampaignState =>
      'La valutazione non può avviarsi o concludersi nel suo stato attuale.';

  @override
  String get improvementRefusalReviewCooldown =>
      'Questa conversazione è stata rivista di recente. Riprova più tardi.';

  @override
  String get improvementRefusalAdminRequired =>
      'Solo un admin dello spazio di lavoro può decidere su questa proposta.';

  @override
  String get improvementKindMemoryFact => 'Fatto in memoria';

  @override
  String get improvementKindPolicy => 'Regola';

  @override
  String get improvementKindSkillEdit => 'Modifica di competenza';

  @override
  String get improvementKindSkillNew => 'Nuova competenza';

  @override
  String get improvementScopeRepository => 'Questo repository';

  @override
  String get improvementScopeWorkspace => 'Tutto lo spazio di lavoro';

  @override
  String get improvementStatusProposed => 'Proposta';

  @override
  String get improvementStatusAccepted => 'Accettata';

  @override
  String get improvementStatusRejected => 'Rifiutata';

  @override
  String get improvementStatusRolledBack => 'Ripristinata';

  @override
  String get improvementStatusExpired => 'Scaduta';

  @override
  String get improvementOperationAdd => 'Aggiunge';

  @override
  String get improvementOperationReplace => 'Sostituisce';

  @override
  String get improvementOperationRemove => 'Rimuove';

  @override
  String scheduleTriggerOnce(String time) {
    return 'Una volta, $time';
  }

  @override
  String scheduleTriggerEvery(String interval) {
    return 'Ogni $interval';
  }

  @override
  String scheduleTriggerCron(String cron, String zone) {
    return 'Secondo la pianificazione $cron ($zone)';
  }

  @override
  String get scheduleTriggerSelfPaced =>
      'Quando l\'agente sceglie, a 1-60 minuti di distanza';

  @override
  String get scheduleTriggerPrChecks =>
      'Quando i controlli della pull request finiscono';

  @override
  String scheduleTriggerPrChecksOf(String pr) {
    return 'Quando finiscono i controlli di $pr';
  }

  @override
  String get scheduleTriggerPrReview =>
      'Quando la pull request riceve una revisione o una risposta';

  @override
  String scheduleTriggerPrReviewOf(String pr) {
    return 'Quando $pr riceve una revisione o una risposta';
  }

  @override
  String get scheduleTriggerPrMerged => 'Quando la pull request viene unita';

  @override
  String scheduleTriggerPrMergedOf(String pr) {
    return 'Quando $pr viene unita';
  }

  @override
  String get scheduleTriggerEnvironment =>
      'Quando un\'attività dell\'ambiente termina o diventa pronta';

  @override
  String scheduleTriggerTicket(String id) {
    return 'Quando il ticket $id si conclude';
  }

  @override
  String scheduleTriggerPipelineRun(String id) {
    return 'Quando l\'esecuzione della pipeline $id termina';
  }

  @override
  String get goalNextWaiting =>
      'Continua quando arriva ciò che sta aspettando.';

  @override
  String get goalNextVerifying =>
      'Quando controlli e revisione finiscono, si completa o continua a lavorare.';

  @override
  String get goalNextLimit =>
      'Riprende quando il limite di utilizzo si ripristina.';

  @override
  String get goalNextPerson =>
      'Continua quando qualcuno risponde alla sua domanda o alla sua richiesta di approvazione.';

  @override
  String get goalNextByPerson =>
      'Resta in pausa finché qualcuno non lo riprende.';

  @override
  String get goalNextNeedsReview =>
      'Approvalo come completato, oppure riprendilo per continuare a lavorare.';

  @override
  String get goalNextWorking =>
      'Continua a lavorare, un segmento alla volta, finché è completato o raggiunge un limite.';

  @override
  String get goalContractAddCheck => 'Aggiungi controllo';

  @override
  String goalContractChecksFull(int max) {
    return 'Un obiettivo ha al massimo $max controlli.';
  }

  @override
  String goalContractChecksCount(int count, int max) {
    return '$count di $max controlli';
  }

  @override
  String get goalContractCheckTaskHint =>
      'Nome dell\'attività dell\'ambiente, per esempio test';

  @override
  String get goalContractCheckCommandHint => 'Comando, per esempio make test';

  @override
  String get goalContractCheckWhere => 'Dove viene eseguito';

  @override
  String get goalContractCheckInWorktree => 'Nel worktree';

  @override
  String get goalContractCheckInEnvironment => 'Attività dell\'ambiente';

  @override
  String get goalContractSecondsSuffix => 's';

  @override
  String goalContractTimeoutRange(int max) {
    return 'Da 1 a $max secondi';
  }

  @override
  String get goalContractRemoveCheck => 'Rimuovi controllo';

  @override
  String get goalContractDoneMeans => 'Completato significa';

  @override
  String get goalContractDoneMeansHelp =>
      'Ogni criterio è una cosa che un revisore può confermare.';

  @override
  String get goalContractCriterionHint =>
      'Le note di rilascio elencano ogni modifica unita';

  @override
  String goalContractCriterionTooLong(int max) {
    return 'Al massimo $max caratteri.';
  }

  @override
  String get goalContractRemoveCriterion => 'Rimuovi criterio';

  @override
  String get goalContractAddCriterion => 'Aggiungi criterio';

  @override
  String goalContractCriteriaFull(int max) {
    return 'Un obiettivo ha al massimo $max criteri.';
  }

  @override
  String goalContractCriteriaCount(int count, int max) {
    return '$count di $max criteri';
  }

  @override
  String get goalContractChecks => 'Controlli';

  @override
  String get goalContractChecksHelp =>
      'Il server li esegue quando l\'agente dice di aver finito. Un obiettivo senza controllo si affida solo alla revisione.';

  @override
  String get goalContractBoundaries => 'Limiti';

  @override
  String get goalContractBoundariesHint => 'Non modificare l\'API pubblica';

  @override
  String get goalContractStopWhen => 'Fermati e chiedi quando';

  @override
  String get goalContractStopWhenHint => 'Una migrazione eliminerebbe dati';

  @override
  String get goalContractEditTitle => 'Modifica cosa significa completato';

  @override
  String get goalCheckerLabel => 'Checker';

  @override
  String get goalCheckerNone => 'Nessun checker separato';

  @override
  String get goalCheckerNoneWeaker =>
      'Senza un checker separato, l\'agente rivede il proprio lavoro e individua meno errori.';

  @override
  String goalCheckerRecommend(String agent) {
    return 'Per esempio $agent: un checker di un altro provider ha meno probabilità di avere gli stessi punti ciechi.';
  }

  @override
  String get goalCheckerRecommendGeneric =>
      'Un checker di un provider diverso da quello dell\'agente dell\'obiettivo ha meno probabilità di avere i suoi stessi punti ciechi.';

  @override
  String raiseCapSpentOf(String spent, String cap) {
    return 'Spesi $spent di $cap.';
  }

  @override
  String get raiseCapNewCap => 'Nuovo limite in dollari';

  @override
  String raiseCapMustExceed(String cap) {
    return 'Inserisci un valore superiore a $cap.';
  }

  @override
  String get raiseCapConfirm => 'Aumenta limite';

  @override
  String goalPursuedBy(String agent) {
    return 'Perseguito da $agent';
  }

  @override
  String get goalOpenConversation => 'Apri la conversazione';

  @override
  String goalStarted(String time) {
    return 'Avviato alle $time';
  }

  @override
  String get goalStopTitle => 'Fermare questo obiettivo?';

  @override
  String get goalStopBody =>
      'L\'agente smette di lavorarci in modo definitivo. Il lavoro svolto finora resta nella conversazione.';

  @override
  String get goalRaiseBudgetTitle => 'Aumenta il budget e riprendi';

  @override
  String get goalRaiseBudgetAction => 'Aumenta budget';

  @override
  String get goalSectionNow => 'Adesso';

  @override
  String get goalFactSegments => 'Segmenti';

  @override
  String get goalFactMoney => 'Speso';

  @override
  String get goalFactDeadline => 'Scadenza';

  @override
  String get goalFactNoProgress => 'Nessun progresso';

  @override
  String get goalNoDeadline => 'Nessuna';

  @override
  String goalDeadlineWithLeft(String time, String left) {
    return '$time, $left rimanenti';
  }

  @override
  String goalNoProgressCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Gli ultimi $count segmenti non hanno prodotto progressi',
      one: 'L\'ultimo segmento non ha prodotto progressi',
    );
    return '$_temp0';
  }

  @override
  String get goalObjective => 'Obiettivo';

  @override
  String get goalSectionContract => 'Cosa significa completato';

  @override
  String get goalContractPauseFirst =>
      'Metti in pausa l\'obiettivo per cambiare cosa significa completato o chi lo controlla.';

  @override
  String get goalContractEdit => 'Modifica';

  @override
  String get goalCheckerChange => 'Cambia checker';

  @override
  String get goalContractNone =>
      'Ancora nulla di scritto. L\'agente decide quando è completato.';

  @override
  String get goalCheckerSelf =>
      'Nessun checker separato: l\'agente verifica il proprio lavoro.';

  @override
  String goalCheckerIs(String agent) {
    return 'Controllato da $agent';
  }

  @override
  String goalCheckWorktree(int seconds) {
    return 'Nel worktree, fino a $seconds s';
  }

  @override
  String goalCheckEnvironmentTask(int seconds) {
    return 'Attività dell\'ambiente, fino a $seconds s';
  }

  @override
  String get goalSectionVerification => 'Verifica';

  @override
  String get goalNotVerifiedYet =>
      'Non ancora verificato. L\'agente non ha detto di aver finito.';

  @override
  String goalVerificationRound(int round, int total, String time) {
    return 'Giro $round di $total, $time';
  }

  @override
  String get goalVerificationClaim => 'Cosa afferma l\'agente';

  @override
  String get goalCheckOutputTail => 'Output (ultime righe)';

  @override
  String goalCheckExitCode(int code) {
    return 'Superato · uscita $code';
  }

  @override
  String get goalVerificationReview => 'Revisione';

  @override
  String get goalVerificationNoVerdict => 'Nessuna revisione ancora.';

  @override
  String goalVerdictItem(String criterion, String state) {
    return '$criterion · $state';
  }

  @override
  String get goalSectionSchedules => 'Pianificazioni e risvegli';

  @override
  String get goalNoSchedules => 'Nessuna pianificazione o risveglio in attesa.';

  @override
  String get goalPendingWakes => 'Risvegli in attesa';

  @override
  String workListGroup(String label, int count) {
    return '$label · $count';
  }

  @override
  String get goalNotFound =>
      'Questo obiettivo non esiste, oppure si trova in uno spazio che non puoi aprire.';

  @override
  String get scheduleStatusActive => 'Attiva';

  @override
  String get scheduleStatusPaused => 'In pausa';

  @override
  String get scheduleStatusEnded => 'Terminata';

  @override
  String get scheduleWhenBusySkip =>
      'Salta un\'attivazione mentre l\'agente è occupato';

  @override
  String get scheduleWhenBusyQueue => 'Attende che l\'agente sia libero';

  @override
  String get scheduleDeliverRun => 'Avvia un\'esecuzione';

  @override
  String get scheduleDeliverNotify => 'Solo notifica';

  @override
  String get scheduleNew => 'Nuova pianificazione';

  @override
  String get schedulesEmpty => 'Nessuna pianificazione o monitoraggio';

  @override
  String get schedulesEmptyHint =>
      'Gli agenti li impostano con /loop e /schedule, oppure puoi crearne uno.';

  @override
  String scheduleOwnedBy(String name) {
    return 'Responsabile: $name';
  }

  @override
  String scheduleRunsSkips(int runs, int skips) {
    String _temp0 = intl.Intl.pluralLogic(
      runs,
      locale: localeName,
      other: '$runs esecuzioni',
      one: '1 esecuzione',
    );
    String _temp1 = intl.Intl.pluralLogic(
      skips,
      locale: localeName,
      other: '$skips salti',
      one: '1 salto',
      zero: 'nessun salto',
    );
    return '$_temp0, $_temp1';
  }

  @override
  String scheduleExpires(String time) {
    return 'Termina $time';
  }

  @override
  String scheduleHeldSince(String time) {
    return 'Trattenuta dal $time: la conversazione è stata arrestata. Un messaggio inviato lì, o la ripresa dei risvegli trattenuti, fa ripartire la pianificazione.';
  }

  @override
  String scheduleNextFires(String times) {
    return 'Prossime: $times';
  }

  @override
  String get schedulesTitle => 'Pianificazioni';

  @override
  String get schedulesSubtitle =>
      'Pianificazioni, cicli e monitoraggi che risvegliano gli agenti.';

  @override
  String get scheduleWhenLabel => 'Quando si attiva';

  @override
  String get scheduleWhenEvery => 'Ripetuta, ogni…';

  @override
  String get scheduleWhenCron => 'Secondo una pianificazione cron';

  @override
  String get scheduleWhenOnceIn => 'Una volta, dopo…';

  @override
  String get scheduleWhenOnceAt => 'Una volta, alla prossima…';

  @override
  String get scheduleDurationLabel => 'Intervallo';

  @override
  String get scheduleDurationHelp =>
      'Usa s, m, h o d, per esempio 30m o 1h30m. Le ripetizioni distano almeno 60 s.';

  @override
  String get scheduleDurationInvalid =>
      'Non è una durata, per esempio 30m o 2h.';

  @override
  String get scheduleHour => 'Ora';

  @override
  String get scheduleMinute => 'Minuto';

  @override
  String get scheduleCronLabel =>
      'Cron (minuto ora giorno mese giorno settimana)';

  @override
  String get scheduleCronInvalid =>
      'Non è un cron a cinque campi che si attiva.';

  @override
  String get scheduleTimeInvalid =>
      'Non è un orario futuro, come 09:00 o 2026-11-21T09:00Z.';

  @override
  String scheduleDaysRange(int max) {
    return 'Da 1 a $max giorni.';
  }

  @override
  String scheduleOptionUnknown(String option) {
    return '$option non è un\'opzione.';
  }

  @override
  String get scheduleLimits => 'Limiti';

  @override
  String get schedulePresetWeekdays => 'Giorni feriali alle 09:00';

  @override
  String get schedulePresetDaily => 'Ogni giorno alle 09:00';

  @override
  String get schedulePresetHourly => 'Ogni ora, in punto';

  @override
  String get scheduleZoneLabel => 'Fuso orario';

  @override
  String get scheduleZoneHelp =>
      'Se vuoto, si usa il fuso dello spazio di lavoro.';

  @override
  String get scheduleZoneInvalid =>
      'Non è un fuso orario, per esempio Europe/Berlin.';

  @override
  String get scheduleCreateTitle => 'Nuova pianificazione';

  @override
  String get scheduleSpaceLabel => 'Spazio';

  @override
  String get scheduleSpaceHint => 'Scegli uno spazio';

  @override
  String get scheduleConversationLabel => 'Conversazione';

  @override
  String get scheduleConversationHint => 'Scegli una conversazione';

  @override
  String get scheduleNoteLabel => 'Da cosa parte ogni esecuzione';

  @override
  String get scheduleNoteHint =>
      'Riassumi cosa è cambiato durante la notte e segnala ciò che è bloccato.';

  @override
  String get scheduleExpiresInDays => 'Termina dopo (giorni)';

  @override
  String get scheduleExpiresInDaysHelp => 'Vuoto: 30 giorni, al massimo 365.';

  @override
  String get scheduleMaxRuns => 'Limite di esecuzioni';

  @override
  String scheduleMaxRunsHelp(int max) {
    return 'Vuoto: nessun limite, al massimo $max.';
  }

  @override
  String get scheduleCostCap => 'Limite di costo (dollari)';

  @override
  String get scheduleCostCapHelp =>
      'Vuoto: il valore predefinito dello spazio di lavoro.';

  @override
  String get scheduleWhenBusyLabel => 'Se l\'agente è occupato';

  @override
  String get scheduleWhenBusyDefault => 'Il predefinito per questo tipo';

  @override
  String get scheduleDeliverLabel => 'Ad ogni attivazione';

  @override
  String get scheduleCreate => 'Crea pianificazione';

  @override
  String get scheduleExtendTitle => 'Prolunga questa pianificazione';

  @override
  String scheduleExtendNow(String current, String latest) {
    return 'Termina $current. Può durare al massimo fino a $latest.';
  }

  @override
  String get scheduleExtendDays => 'Aggiungi giorni';

  @override
  String scheduleExtendTooLong(String latest) {
    return 'Può terminare al massimo $latest.';
  }

  @override
  String scheduleMaxRunsRange(int max) {
    return 'Da 1 a $max esecuzioni.';
  }

  @override
  String scheduleCostCapRange(String max) {
    return 'Almeno 1 dollaro e al massimo $max.';
  }

  @override
  String get scheduleExtend => 'Prolunga';

  @override
  String get scheduleRemoveTitle => 'Rimuovere questa pianificazione?';

  @override
  String get scheduleDeleteTitle => 'Eliminare questa pianificazione?';

  @override
  String get scheduleRemoveBody =>
      'Scompare dall\'elenco. Le sue esecuzioni restano nella conversazione.';

  @override
  String get scheduleDeleteBody =>
      'Smette di attivarsi in modo definitivo. Le sue esecuzioni restano nella conversazione.';

  @override
  String get scheduleRemove => 'Rimuovi';

  @override
  String get scheduleDelete => 'Elimina';

  @override
  String get scheduleOwnerOnly =>
      'Solo il suo responsabile può riprenderla o prolungarla.';

  @override
  String get schedulesBackToList => 'Tutte le pianificazioni';

  @override
  String get scheduleNoteByAgent => 'Nota, scritta dall\'agente';

  @override
  String get scheduleNoteByPerson => 'Nota, scritta da una persona';

  @override
  String scheduleNoteEditedBy(String name) {
    return 'Nota, modificata per ultima da $name';
  }

  @override
  String get scheduleNoNote => 'Nessuna nota.';

  @override
  String get schedulePause => 'Pausa';

  @override
  String get scheduleResume => 'Riprendi';

  @override
  String get scheduleOpenChainRoot =>
      'Apri la prima pianificazione di questa catena';

  @override
  String get scheduleSectionFacts => 'Dettagli';

  @override
  String get scheduleFactConversation => 'In';

  @override
  String get scheduleConversationUnknown =>
      'Una conversazione che non puoi vedere';

  @override
  String get scheduleFactOwner => 'Responsabile';

  @override
  String get scheduleNoOwner => 'Nessuno';

  @override
  String get scheduleFactNextFires => 'Prossime attivazioni';

  @override
  String get scheduleFactNext => 'Prossima attivazione';

  @override
  String get scheduleFactHeld => 'Trattenuta';

  @override
  String get scheduleFactLast => 'Ultima attivazione';

  @override
  String get scheduleFactRuns => 'Esecuzioni';

  @override
  String scheduleRunsNoCap(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count esecuzioni, senza limite',
      one: '1 esecuzione, senza limite',
    );
    return '$_temp0';
  }

  @override
  String scheduleRunsOfCap(int count, int max) {
    return '$count di $max esecuzioni';
  }

  @override
  String get scheduleFactSkips => 'Salti';

  @override
  String scheduleSkips(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count attivazioni saltate',
      one: '1 attivazione saltata',
      zero: 'Nessuno',
    );
    return '$_temp0';
  }

  @override
  String get scheduleFactSpent => 'Speso';

  @override
  String get scheduleFactEnds => 'Termina';

  @override
  String get scheduleFactWhenBusy => 'Se l\'agente è occupato';

  @override
  String get scheduleFactDeliver => 'Ad ogni attivazione';

  @override
  String get scheduleFactChain => 'Catena';

  @override
  String scheduleChainLeft(int runs, String time) {
    String _temp0 = intl.Intl.pluralLogic(
      runs,
      locale: localeName,
      other: '$runs esecuzioni rimanenti',
      one: '1 esecuzione rimanente',
    );
    return '$_temp0 nella catena, che termina $time';
  }

  @override
  String get scheduleFactCreated => 'Creata';

  @override
  String get scheduleSectionHistory => 'Risvegli ed esecuzioni recenti';

  @override
  String scheduleRunLine(String status, String cost) {
    return '$status · $cost';
  }

  @override
  String get scheduleRunPending => 'In attesa di avvio';

  @override
  String get scheduleRunRunning => 'In esecuzione';

  @override
  String get scheduleRunCompleted => 'Terminata';

  @override
  String get scheduleRunFailed => 'Non riuscita';

  @override
  String get scheduleNotFound =>
      'Questa pianificazione non esiste, oppure si trova in uno spazio che non puoi aprire.';

  @override
  String get improvementCampaignTitle => 'Esegui una valutazione';

  @override
  String improvementCampaignCost(int repetitions, String budget) {
    String _temp0 = intl.Intl.pluralLogic(
      repetitions,
      locale: localeName,
      other: 'Ogni attività viene eseguita $repetitions volte',
      one: 'Ogni attività viene eseguita una volta',
    );
    return '$_temp0 con la competenza attuale e con la modifica. Spende al massimo $budget, addebitati a questo spazio di lavoro.';
  }

  @override
  String get improvementCampaignCostUnknown =>
      'La valutazione esegue il corpus con la competenza attuale e con la modifica, fino al budget che imposti.';

  @override
  String get improvementCampaignUnavailable =>
      'In questo momento le valutazioni non possono essere eseguite su questo server.';

  @override
  String get improvementCampaignCorpus => 'Corpus';

  @override
  String get improvementCampaignProvider => 'Provider';

  @override
  String get improvementCampaignModel => 'Modello';

  @override
  String get improvementCampaignRepetitions => 'Esecuzioni per attività';

  @override
  String get improvementCampaignBudget => 'Budget (dollari)';

  @override
  String improvementCampaignRange(int max) {
    return 'Da 1 a $max.';
  }

  @override
  String get improvementCampaignStart => 'Avvia valutazione';

  @override
  String get improvementRollbackTitle => 'Ripristinare questa modifica?';

  @override
  String get improvementRollbackBody =>
      'Il testo che ha sostituito torna al suo posto, purché nessuno lo abbia cambiato nel frattempo.';

  @override
  String get improvementRollback => 'Ripristina';

  @override
  String get improvementRolledBackDone => 'Ripristinata.';

  @override
  String get improvementNeedsAdmin =>
      'Solo un admin dello spazio di lavoro può decidere su questa proposta: modifica una competenza o una regola per tutto lo spazio di lavoro.';

  @override
  String get improvementAdminDecides =>
      'Come admin, decidi tu su questa proposta: modifica una competenza o una regola per tutto lo spazio di lavoro.';

  @override
  String get improvementNeedsCampaign =>
      'Esegui una valutazione superata prima di accettare questa modifica alla competenza.';

  @override
  String get improvementsBackToList => 'Tutti i miglioramenti';

  @override
  String improvementMetaKindScope(String kind, String scope) {
    return '$kind · $scope';
  }

  @override
  String get improvementAccept => 'Accetta';

  @override
  String get improvementAcceptedDone => 'Accettata.';

  @override
  String get improvementReject => 'Rifiuta';

  @override
  String get improvementRejectedDone => 'Rifiutata.';

  @override
  String get improvementRunEvaluation => 'Esegui valutazione';

  @override
  String get improvementSectionChange => 'Cosa cambia';

  @override
  String get improvementTarget => 'Bersaglio';

  @override
  String improvementScopeLine(String scope) {
    return 'Si applica a: $scope';
  }

  @override
  String get improvementNewText => 'Testo nuovo';

  @override
  String get improvementRemovedText => 'Testo rimosso';

  @override
  String get improvementExpected => 'Effetto atteso';

  @override
  String get improvementSectionEvidence => 'Prove e decisione';

  @override
  String get improvementNoEvidence => 'Nessuna prova allegata.';

  @override
  String get improvementEvidenceRuns => 'Esecuzioni';

  @override
  String get improvementEvidenceMessages => 'Messaggi';

  @override
  String improvementOpenMessage(int index) {
    return 'Messaggio $index';
  }

  @override
  String get improvementEvidenceChecks => 'Esiti dei controlli';

  @override
  String get improvementEvaluation => 'Valutazione';

  @override
  String get improvementCampaignNone => 'Non ancora valutata.';

  @override
  String get improvementCampaignRunning => 'La valutazione è in corso.';

  @override
  String get improvementCampaignPassed =>
      'La valutazione è superata: è stata eseguita per intero e la modifica ha risolto almeno tante esecuzioni quante la competenza attuale, il che non dimostra che sia migliore. Può essere accettata.';

  @override
  String get improvementCampaignFailed =>
      'La valutazione non è superata, oppure la competenza è cambiata dopo la misurazione. Eseguila di nuovo, oppure rifiuta la modifica.';

  @override
  String improvementDecided(String status, String name, String time) {
    return '$status da $name, $time';
  }

  @override
  String get improvementSomeone => 'qualcuno';

  @override
  String improvementExpires(String time) {
    return 'Scade $time se nessuno decide.';
  }

  @override
  String get improvementOpenApplied => 'Apri ciò che ha modificato';

  @override
  String get improvementsTitle => 'Miglioramenti';

  @override
  String get improvementsSubtitle =>
      'Modifiche che gli agenti hanno proposto alla loro memoria, alle note, alle regole e alle competenze.';

  @override
  String get improvementsEmpty => 'Nessuna proposta';

  @override
  String get improvementsEmptyHint =>
      'Gli agenti propongono miglioramenti dopo aver rivisto il proprio lavoro, per esempio con /refine.';

  @override
  String get improvementRowNeedsAdmin => 'Decide un admin';

  @override
  String get improvementNotFound =>
      'Questa proposta non esiste, oppure si trova in uno spazio che non puoi aprire.';

  @override
  String get dispatchSettingsTitle => 'Pianificazioni';

  @override
  String get dispatchLimitsLabel => 'Limiti delle pianificazioni';

  @override
  String get dispatchLimitsSubtitle =>
      'Limiti su quante pianificazioni e monitoraggi gli agenti possono avere, e i loro valori predefiniti.';

  @override
  String dispatchLimitRange(int max) {
    return 'Da 1 a $max';
  }

  @override
  String get dispatchLimitPerConversation => 'Per conversazione';

  @override
  String get dispatchLimitPerConversationHelp =>
      'Pianificazioni attive o in pausa che una conversazione può avere.';

  @override
  String get dispatchLimitPerWorkspace => 'Nello spazio di lavoro';

  @override
  String get dispatchLimitPerWorkspaceHelp =>
      'Pianificazioni attive o in pausa in tutto lo spazio di lavoro.';

  @override
  String get dispatchLimitCostCap => 'Limite di costo predefinito (dollari)';

  @override
  String get dispatchLimitCostCapHelp =>
      'Quanto una pianificazione può spendere in tutto se non imposta un limite proprio.';

  @override
  String get dispatchLimitZone => 'Fuso orario';

  @override
  String get dispatchLimitZoneHelp =>
      'Il fuso in cui si leggono le pianificazioni cron se non ne indicano uno, e il fuso del riepilogo giornaliero.';

  @override
  String get dispatchUnattendedLabel => 'Quando nessuno risponde';

  @override
  String get dispatchUnattendedSubtitle =>
      'Quanto attende un\'esecuzione avviata dal server in attesa di una persona, e quando esce il riepilogo giornaliero di ciò che attende.';

  @override
  String get dispatchUnattendedExpiry => 'Le richieste attendono (ore)';

  @override
  String get dispatchUnattendedExpiryHelp =>
      'Dopo questo tempo, un\'approvazione conta come negata e una domanda come senza risposta. Gli obiettivi impostati per rispondere da soli, dopo 10 minuti lo fanno.';

  @override
  String dispatchUnattendedExpiryRange(int min, int max) {
    return 'Da $min a $max ore';
  }

  @override
  String get dispatchDigestHour => 'Riepilogo giornaliero alle (ora)';

  @override
  String dispatchDigestHourHelp(String zone) {
    return 'Alle $zone, il fuso indicato sopra.';
  }

  @override
  String get dispatchDigestHourRange => 'Da 0 a 23';

  @override
  String get goalRecordCrumb => 'Obiettivo';

  @override
  String get goalNodeNeedsObjective => 'Scrivi l\'obiettivo.';

  @override
  String get goalNodeContractInvalid =>
      'Il contratto ha un campo oltre il limite; non viene salvato finché non lo correggi.';

  @override
  String get goalNodeBudget => 'Budget (dollari)';

  @override
  String get goalNodeBudgetHelp =>
      'Il massimo che l\'obiettivo può spendere. Quando si esaurisce, l\'obiettivo attende una persona.';

  @override
  String goalNodeBudgetRange(int max) {
    return 'Obbligatorio: più di 0, fino a $max.';
  }

  @override
  String get goalNodeMaxRuns => 'Limite di segmenti';

  @override
  String get goalNodeMaxRunsHelp =>
      'Facoltativo. Il massimo numero di segmenti (esecuzioni dell\'agente) che l\'obiettivo può usare.';

  @override
  String get goalNodeDeadline => 'Scadenza (ore)';

  @override
  String get goalNodeDeadlineHelp =>
      'Facoltativo. Ore dal momento in cui il passo avvia l\'obiettivo.';

  @override
  String goalNodeRange(int max) {
    return 'Da 1 a $max, oppure vuoto.';
  }

  @override
  String get goalNodeContract => 'Contratto';

  @override
  String get goalNodeContractHelp =>
      'Cosa significa completato: criteri che il revisore verifica, e comandi che devono superarsi.';

  @override
  String get nodeConfigObjective => 'Obiettivo';

  @override
  String pipelineRunGoalStep(String step) {
    return 'Il passo $step persegue un obiettivo';
  }

  @override
  String get pipelineRunOpenGoal => 'Apri obiettivo';

  @override
  String get pipelineRunHeldBudget =>
      'Questa esecuzione è trattenuta: ha raggiunto il suo limite di spesa.';

  @override
  String pipelineRunHeldOther(String reason) {
    return 'Questa esecuzione è trattenuta ($reason).';
  }

  @override
  String pipelineRunHeldSpent(String spent, String cap) {
    return 'Spesi $spent di $cap. Alza il limite e l\'esecuzione continua.';
  }

  @override
  String get pipelineRunRaiseCap => 'Alza limite';

  @override
  String get pipelineRunRaiseCapTitle =>
      'Alza il limite di spesa dell\'esecuzione';

  @override
  String get pipelineRunCapRaised =>
      'Limite alzato. L\'esecuzione continua a breve.';

  @override
  String get goalLaunchChecks => 'Controlli';

  @override
  String get goalLaunchChecksHelp =>
      'Comandi che devono superarsi prima che l\'obiettivo possa concludersi. Facoltativo.';

  @override
  String get goalLaunchFresh => 'Avvia ogni segmento da zero';

  @override
  String get goalLaunchFreshHelp =>
      'Ogni esecuzione parte senza la cronologia della conversazione, solo dall\'obiettivo e dalle sue note.';

  @override
  String get goalLaunchAssume =>
      'Risponde da sé alle proprie domande se nessuno lo fa';

  @override
  String get goalLaunchAssumeHelp =>
      'Dopo 10 minuti senza risposta, l\'agente dichiara la sua ipotesi e va avanti, se le condizioni di stop lo consentono.';

  @override
  String workFeedLimitParkOutcomeResumed(String provider, String time) {
    return 'Ripreso alle $time dopo il limite di utilizzo di $provider.';
  }

  @override
  String workFeedLimitParkOutcomeCancelled(String provider, String time) {
    return 'Annullato alle $time. Non è ripreso dopo il limite di utilizzo di $provider.';
  }

  @override
  String workFeedLimitParkOutcomeExpired(String provider, String time) {
    return 'Scaduto alle $time senza riprendere dopo il limite di utilizzo di $provider.';
  }

  @override
  String workFeedLimitParkOutcomeSkipped(String provider, String time) {
    return 'Non ripreso dopo il limite di utilizzo di $provider ($time).';
  }

  @override
  String workFeedCommandRefusedNamed(String command) {
    return 'Il comando /$command è stato rifiutato.';
  }

  @override
  String get improvementRefusalQueued =>
      'Una revisione di questa conversazione è già in attesa di essere eseguita.';

  @override
  String get workRefusalWakeQueueFull =>
      'Ci sono già troppi risvegli in attesa qui. Riprova quando alcuni saranno stati eseguiti.';

  @override
  String workFeedCapRaised(String person, String oldCap, String newCap) {
    return '$person ha alzato il limite di spesa dell\'esecuzione da $oldCap a $newCap.';
  }

  @override
  String get workFeedPersonUnknown => 'Una persona';

  @override
  String workFeedApplyIncomplete(String skill) {
    return 'Una modifica accettata alla competenza $skill non ha potuto essere completata, perché nel frattempo la competenza è cambiata. La proposta è stata ripristinata.';
  }

  @override
  String get workFeedOpenImprovement => 'Apri miglioramento';

  @override
  String heldSteeringLimitHeader(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count messaggi trattenuti al limite di utilizzo',
      one: '1 messaggio trattenuto al limite di utilizzo',
    );
    return '$_temp0';
  }

  @override
  String get heldSteeringLimitNote =>
      'Verranno inviati quando la persona per cui lavora l\'esecuzione la riprende. Se non viene ripresa entro 7 giorni dal ripristino del limite, restano trattenuti per quella persona.';

  @override
  String get wakeKindRuleFolded =>
      'Un evento successivo dello stesso monitoraggio ha preso il suo posto.';

  @override
  String goalCardWaitingNext(String time) {
    return 'In attesa di ciò che ha predisposto · controlla di nuovo entro $time';
  }

  @override
  String raiseCapAtMost(String max) {
    return 'Inserisci al massimo $max.';
  }

  @override
  String raiseCapNowAt(String cap) {
    return 'Il limite è ora $cap.';
  }

  @override
  String get scheduleWakeReasonSchedule => 'Pianificato';

  @override
  String get scheduleWakeReasonWatch => 'Monitoraggio';

  @override
  String get scheduleWakeReasonLimitReset => 'Dopo un limite di utilizzo';

  @override
  String get scheduleWakeStatePending => 'In attesa';

  @override
  String get scheduleWakeStateHeld => 'Trattenuto';

  @override
  String get scheduleWakeStateClaimed => 'In avvio';

  @override
  String get scheduleWakeStateDelivered => 'Consegnato';

  @override
  String get scheduleWakeStateSkipped => 'Saltato';

  @override
  String get scheduleWakeStateExpired => 'Scaduto';

  @override
  String get scheduleWakeStateCancelled => 'Annullato';

  @override
  String scheduleWakeLine(String reason, String state) {
    return '$reason · $state';
  }

  @override
  String scheduleWakeExit(int code) {
    return 'uscita $code';
  }

  @override
  String scheduleWakeEvents(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count eventi',
      one: '1 evento',
    );
    return '$_temp0';
  }

  @override
  String get scheduleWakesNone => 'Nessun risveglio ancora.';

  @override
  String get scheduleWakesOlder => 'Mostra precedenti';

  @override
  String get improvementCandidateStaged =>
      'La competenza proposta è salvata come revisione separata. Valutarla lascia invariata la competenza attiva; la competenza cambia solo quando la proposta viene accettata.';

  @override
  String goalNextWaitingFallback(String time) {
    return 'Continua quando arriva ciò che sta aspettando, oppure ricontrolla alle $time se non arriva nulla.';
  }

  @override
  String get steeringRefusalHeldByLimit =>
      'I messaggi trattenuti da una pausa per il limite di utilizzo non possono essere inviati a mano mentre attende.';

  @override
  String steeringRefusalHeldByLimitAt(String time) {
    return 'I messaggi trattenuti da una pausa per il limite di utilizzo non possono essere inviati a mano mentre attende. Il limite si ripristina alle $time.';
  }

  @override
  String heldSteeringLimitResetsAt(String time) {
    return 'Il limite si ripristina alle $time. Verranno inviati quando la persona per cui lavora l\'esecuzione la riprende.';
  }

  @override
  String heldSteeringFromPerson(String name) {
    return 'Da $name';
  }

  @override
  String get heldSteeringFromSomeoneElse => 'Da un\'altra persona';

  @override
  String get heldSteeringOnlyWriterSends =>
      'Solo la persona che ha scritto un messaggio trattenuto può inviarlo.';

  @override
  String get steeringRefusalNotYours =>
      'Questi messaggi trattenuti sono di un\'altra persona. Solo chi ne ha scritto uno può inviarlo.';

  @override
  String improvementEvaluationSolved(
    int pairedRuns,
    int candidateSolved,
    int baselineSolved,
  ) {
    String _temp0 = intl.Intl.pluralLogic(
      pairedRuns,
      locale: localeName,
      other: 'In $pairedRuns esecuzioni abbinate',
      one: 'In 1 esecuzione abbinata',
    );
    return '$_temp0, la modifica ne ha risolte $candidateSolved e la competenza attuale $baselineSolved.';
  }

  @override
  String improvementEvaluationWorse(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count attività sono andate peggio con la modifica.',
      one: '1 attività è andata peggio con la modifica.',
    );
    return '$_temp0';
  }

  @override
  String improvementEvaluationCostlier(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count attività sono costate di più con la modifica.',
      one: '1 attività è costata di più con la modifica.',
    );
    return '$_temp0';
  }

  @override
  String improvementEvaluationHarnessErrors(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count esecuzioni hanno riscontrato un errore dell\'harness.',
      one: '1 esecuzione ha riscontrato un errore dell\'harness.',
    );
    return '$_temp0';
  }

  @override
  String get improvementEvaluationIncomplete =>
      'La valutazione non è stata eseguita per intero.';

  @override
  String workFeedLimitParkExpires(String time) {
    return 'Scade $time';
  }

  @override
  String workFeedSchedulePaused(String person, String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'unnamed':
          '$person ha messo in pausa la pianificazione per l\'agente di questa conversazione.',
      'other': '$person ha messo in pausa la pianificazione per $agent.',
    });
    return '$_temp0';
  }

  @override
  String get goalCardApproveNotYours =>
      'Solo chi ha avviato la pipeline può approvare il completamento di questo obiettivo.';

  @override
  String get goalCardObjective => 'L\'obiettivo';

  @override
  String scheduleSpentWithChain(String spent, String cap) {
    return '$spent di $cap, includendo ogni pianificazione della sua catena';
  }

  @override
  String get ccLoading => 'Caricamento';

  @override
  String get ccProgress => 'Avanzamento';

  @override
  String get ccBreadcrumb => 'Percorso di navigazione';

  @override
  String get ccDialog => 'Finestra di dialogo';

  @override
  String get ccResize => 'Ridimensiona';

  @override
  String ccUnverifiedLabel(String label) {
    return '$label (non verificato)';
  }

  @override
  String prRowSelect(String title) {
    return 'Seleziona $title';
  }

  @override
  String get prTableSelectAll => 'Seleziona tutte le pull request';

  @override
  String get generalSectionWakes => 'Risvegli';

  @override
  String wakeHeaderChip(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count risvegli',
      one: '1 risveglio',
    );
    return '$_temp0';
  }

  @override
  String wakeHeaderChipHeld(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count in attesa',
      one: '1 in attesa',
    );
    return '$_temp0';
  }

  @override
  String wokeByLabel(String origin) {
    return 'Attivato da $origin';
  }

  @override
  String turnFindingsSummary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count rilievi',
      one: '1 rilievo',
    );
    return '$_temp0';
  }

  @override
  String turnBugsSummary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bug',
      one: '1 bug',
    );
    return '$_temp0';
  }

  @override
  String turnFindingsOpenCount(int count) {
    return '$count aperti';
  }

  @override
  String findingStatusByActor(String status, String actor) {
    return '$status da $actor';
  }

  @override
  String get documents => 'Documenti';

  @override
  String get documentsRecent => 'Recenti';

  @override
  String get documentsMine => 'I miei documenti';

  @override
  String get documentsSharedWithMe => 'Condivisi con me';

  @override
  String get documentsRecentlyDeleted => 'Eliminati di recente';

  @override
  String get documentsViewRecentlyDeleted => 'View recently deleted documents';

  @override
  String get documentsNewDocument => 'Nuovo documento';

  @override
  String get documentsNewCanvas => 'Nuova lavagna';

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
  String get documentsPinned => 'Fissati';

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
  String get documentShare => 'Condividi';

  @override
  String get documentShareMenu => 'Condividi…';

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
  String get documentDelete => 'Elimina';

  @override
  String get documentRestore => 'Ripristina';

  @override
  String get documentDeletePermanently => 'Delete permanently';

  @override
  String get documentDeleteConfirmTitle => 'Delete document permanently?';

  @override
  String documentDeleteConfirmBody(String title) {
    return 'This permanently deletes \"$title\" and its revision history.';
  }

  @override
  String get documentEditorEdit => 'Modifica';

  @override
  String get documentEditorSplit => 'Dividi';

  @override
  String get documentEditorPreview => 'Anteprima';

  @override
  String get documentSaving => 'Salvataggio…';

  @override
  String get documentSaved => 'Salvato';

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
  String get documentCanvasToolSelect => 'Seleziona';

  @override
  String get documentCanvasToolHand => 'Mano';

  @override
  String get documentCanvasToolDraw => 'Disegna';

  @override
  String get documentCanvasToolEraser => 'Gomma';

  @override
  String get documentCanvasToolArrow => 'Freccia';

  @override
  String get documentCanvasToolText => 'Testo';

  @override
  String get documentCanvasToolRectangle => 'Rettangolo';

  @override
  String get documentCanvasToolEllipse => 'Ellisse';

  @override
  String get documentCanvasToolDiamond => 'Rombo';

  @override
  String get documentCanvasToolLine => 'Linea';

  @override
  String get documentCanvasToolLaser => 'Puntatore laser';

  @override
  String get documentCanvasToolFill => 'Riempimento';

  @override
  String get documentCanvasToolEmbed => 'Incorporamento';

  @override
  String documentCanvasFileTooLarge(String name, int megabytes) {
    return '$name è troppo grande. La lavagna accetta file fino a $megabytes MB.';
  }

  @override
  String documentCanvasUploadsTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Caricamento di $count file',
      one: 'Caricamento di $count file',
    );
    return '$_temp0';
  }

  @override
  String documentCanvasUploadsDoneTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count file caricati',
      one: '$count file caricato',
    );
    return '$_temp0';
  }

  @override
  String documentCanvasUploadProgress(String sent, String total) {
    return '$sent di $total';
  }

  @override
  String get documentCanvasUploadWaiting => 'In attesa';

  @override
  String get documentCanvasUploadPaused => 'In pausa';

  @override
  String get documentCanvasUploadPause => 'Metti in pausa il caricamento';

  @override
  String get documentCanvasUploadResume => 'Riprendi il caricamento';

  @override
  String get documentCanvasUploadCancel => 'Annulla il caricamento';

  @override
  String get documentCanvasToolLock =>
      'Mantieni lo strumento attivo dopo il disegno';

  @override
  String get documentCanvasMoreTools => 'Altri strumenti';

  @override
  String get documentCanvasMoreActions => 'Altre azioni';

  @override
  String get documentCanvasStyle => 'Stile';

  @override
  String get documentCanvasOrder => 'Ordine';

  @override
  String get documentCanvasBringToFront => 'Porta in primo piano';

  @override
  String get documentCanvasBringForward => 'Porta avanti';

  @override
  String get documentCanvasSendBackward => 'Porta indietro';

  @override
  String get documentCanvasSendToBack => 'Porta sullo sfondo';

  @override
  String get documentCanvasAlign => 'Allinea';

  @override
  String get documentCanvasAlignLeft => 'Allinea a sinistra';

  @override
  String get documentCanvasAlignCenterHorizontal => 'Centra orizzontalmente';

  @override
  String get documentCanvasAlignRight => 'Allinea a destra';

  @override
  String get documentCanvasAlignTop => 'Allinea in alto';

  @override
  String get documentCanvasAlignCenterVertical => 'Centra verticalmente';

  @override
  String get documentCanvasAlignBottom => 'Allinea in basso';

  @override
  String get documentCanvasDistributeHorizontal =>
      'Distribuisci orizzontalmente';

  @override
  String get documentCanvasDistributeVertical => 'Distribuisci verticalmente';

  @override
  String get documentCanvasGroup => 'Raggruppa';

  @override
  String get documentCanvasUngroup => 'Separa';

  @override
  String get documentCanvasLink => 'Link';

  @override
  String get documentCanvasLock => 'Blocca';

  @override
  String get documentCanvasUnlock => 'Sblocca';

  @override
  String get documentCanvasStrokeColor => 'Colore contorno';

  @override
  String get documentCanvasBackgroundColor => 'Colore di sfondo';

  @override
  String get documentCanvasColorTransparent => 'Trasparente';

  @override
  String get documentCanvasOpacity => 'Opacità';

  @override
  String get documentCanvasSolid => 'Pieno';

  @override
  String get documentCanvasStrokeWidth => 'Spessore linea';

  @override
  String get documentCanvasWidthThin => 'Sottile';

  @override
  String get documentCanvasWidthMedium => 'Medio';

  @override
  String get documentCanvasWidthBold => 'Spesso';

  @override
  String get documentCanvasWidthExtraBold => 'Molto spesso';

  @override
  String get documentCanvasStrokeStyle => 'Stile linea';

  @override
  String get documentCanvasStrokeDashed => 'Tratteggiata';

  @override
  String get documentCanvasStrokeDotted => 'Punteggiata';

  @override
  String get documentCanvasEdges => 'Angoli';

  @override
  String get documentCanvasSharp => 'Spigolosi';

  @override
  String get documentCanvasRound => 'Arrotondati';

  @override
  String get documentCanvasArrowType => 'Tipo di freccia';

  @override
  String get documentCanvasArrowSharpElbow => 'Gomito spigoloso';

  @override
  String get documentCanvasArrowheadStart => 'Punta iniziale';

  @override
  String get documentCanvasArrowheadEnd => 'Punta finale';

  @override
  String get documentCanvasArrowheadNone => 'Nessuna';

  @override
  String get documentCanvasArrowheadBar => 'Barra';

  @override
  String get documentCanvasArrowheadDot => 'Punto';

  @override
  String get documentCanvasArrowheadTriangle => 'Triangolo';

  @override
  String get documentCanvasFont => 'Carattere';

  @override
  String get documentCanvasFontNormal => 'Normale';

  @override
  String get documentCanvasFontCode => 'Codice';

  @override
  String get documentCanvasFontSize => 'Dimensione carattere';

  @override
  String get documentCanvasSizeSmall => 'Piccola';

  @override
  String get documentCanvasSizeMedium => 'Media';

  @override
  String get documentCanvasSizeLarge => 'Grande';

  @override
  String get documentCanvasSizeExtraLarge => 'Molto grande';

  @override
  String get documentCanvasTextAlign => 'Allineamento testo';

  @override
  String get documentCanvasTextAlignCenter => 'Centra';

  @override
  String get documentCanvasTextAlignMiddle => 'Al centro';

  @override
  String get documentCanvasLinkEdit => 'Modifica link';

  @override
  String get documentCanvasFindHint => 'Cerca nella lavagna';

  @override
  String documentCanvasFindCount(int current, int total) {
    return '$current di $total';
  }

  @override
  String get documentCanvasFindNoResults => 'Nessun risultato';

  @override
  String get documentCanvasFindPrevious => 'Risultato precedente';

  @override
  String get documentCanvasFindNext => 'Risultato successivo';

  @override
  String get documentCanvasMinimap => 'Minimappa';

  @override
  String get documentCanvasMinimapShow => 'Mostra minimappa';

  @override
  String get documentCanvasMinimapHide => 'Nascondi minimappa';

  @override
  String get documentCanvasExitZenMode => 'Esci dalla modalità zen';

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
  String get documentRoleOwner => 'Proprietario';

  @override
  String get documentRoleEditor => 'Editor';

  @override
  String get documentRoleViewer => 'Lettore';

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
      'Questo documento è stato modificato altrove durante la modifica. Scegli quale versione mantenere.';

  @override
  String get documentConflictKeepMine => 'Mantieni la mia versione';

  @override
  String get documentConflictLoadLatest => 'Carica l\'ultima versione';

  @override
  String get documentSaveFailed => 'Non salvato';

  @override
  String documentBlockHeading(int level) {
    return 'Titolo $level';
  }

  @override
  String get documentBlockCallout => 'Nota evidenziata';

  @override
  String get documentImagesFileType => 'Immagini';

  @override
  String get documentIconFileText => 'Documento';

  @override
  String get documentIconWorkflow => 'Flusso';

  @override
  String get documentIconRocket => 'Lancio';

  @override
  String get documentIconLayers => 'Architettura';

  @override
  String get documentIconCode => 'Codice';

  @override
  String get documentIconTerminal => 'Terminale';

  @override
  String get documentIconCpu => 'Calcolo';

  @override
  String get documentIconNetwork => 'Rete';

  @override
  String get documentIconBug => 'Bug';

  @override
  String get documentIconShield => 'Sicurezza';

  @override
  String get documentIconKeyRound => 'Chiavi';

  @override
  String get documentIconCompass => 'Roadmap';

  @override
  String get documentIconBookMarked => 'Manuale';

  @override
  String get documentIconNotebookText => 'Note';

  @override
  String get documentIconLightbulb => 'Idea';

  @override
  String get documentIconSparkles => 'AI';

  @override
  String get documentIconBot => 'Agente';

  @override
  String get documentIconTarget => 'Obiettivo';

  @override
  String get documentIconFlag => 'Traguardo';

  @override
  String get documentIconFlame => 'Di tendenza';

  @override
  String get documentIconTrophy => 'Successo';

  @override
  String get documentIconUsers => 'Squadra';

  @override
  String get documentIconFolder => 'Raccolta';

  @override
  String get documentIconGlobe => 'Pubblico';

  @override
  String get triggerEventReviewBecameStale => 'Revisione obsoleta';

  @override
  String get triggerReviewBecameStaleHelp =>
      'Nuovi commit hanno invalidato una revisione PR attiva.';

  @override
  String get reviewSeverityCritical => 'Critica';

  @override
  String get reviewSeverityMajor => 'Maggiore';

  @override
  String get reviewSeverityMinor => 'Minore';

  @override
  String get reviewSeverityTrivial => 'Trascurabile';

  @override
  String get reviewSeverityInfo => 'Info';

  @override
  String get reviewVerdictShip => 'Approva';

  @override
  String get reviewVerdictHold => 'In attesa';

  @override
  String get reviewVerdictBlock => 'Blocca';

  @override
  String get reviewSuggestedChange => 'Modifica suggerita';

  @override
  String get reviewFilters => 'Filtri';

  @override
  String get reviewClearFilters => 'Cancella';

  @override
  String get reviewFindingReply => 'Rispondi';

  @override
  String get settingsLabs => 'Labs';

  @override
  String get settingsLabsDescription =>
      'Funzionalità da provare prima che siano complete. Ogni voce indica cosa succede al lavoro mentre è disattivata.';

  @override
  String get settingsLabsEmptyTitle => 'Niente da provare al momento';

  @override
  String get settingsLabsEmptyDescription =>
      'Qui compare una funzionalità ancora in test, con il proprio interruttore. Tutto ciò che è in questa versione è già attivo per tutti.';

  @override
  String get settingsLabsStageAlpha => 'Alpha';

  @override
  String get settingsLabsStageBeta => 'Beta';

  @override
  String get settingsMaintenance => 'Manutenzione';

  @override
  String get settingsMaintenanceDescription =>
      'Diagnostica e privacy, backup e la build su cui gira questo server.';

  @override
  String settingsChangedCount(int count) {
    return '$count modificati';
  }

  @override
  String get settingsRestoreDeviceDefaults =>
      'Ripristina predefiniti del dispositivo';

  @override
  String get settingsRestoreDeviceDefaultsTitle =>
      'Ripristinare i predefiniti del dispositivo?';

  @override
  String get settingsRestoreDeviceDefaultsConfirm => 'Ripristina predefiniti';

  @override
  String get settingsRestoreDeviceDefaultsNothing =>
      'Ogni impostazione qui è già sul valore predefinito.';

  @override
  String get settingsDiagnosticsRestoreMessage =>
      'Il sandboxing torna attivo con il backend scelto automaticamente, il computer resta sveglio mentre gli agenti lavorano e il logging si disattiva. La segnalazione dei crash e la condivisione dei diff restano come impostate. Cambia solo questo dispositivo.';

  @override
  String get desktopRestoreDefaultsMessage =>
      'L\'icona nella barra di sistema torna visibile, chiudere la finestra mantiene l\'app in esecuzione e l\'avvio al login apre la finestra. Non cambia se l\'app si avvia al login. Cambia solo questo dispositivo.';

  @override
  String get settingsDesktopAppOnly => 'Disponibile nell\'app desktop.';

  @override
  String get settingsAudioOutputNeedsLibmpv =>
      'Installa libmpv su questo computer e riavvia l\'app per scegliere dove riprodurre l\'audio.';

  @override
  String get settingsUpdatesComeWithSite =>
      'Il browser esegue la versione offerta da questo sito, quindi gli aggiornamenti arrivano quando il sito viene aggiornato.';

  @override
  String get newsfeedContentBlockingDesktopOnly =>
      'Il blocco dei contenuti funziona nel lettore integrato dell\'app desktop.';

  @override
  String get newsfeedReaderUnavailableHere =>
      'Il lettore integrato non è disponibile qui. Gli articoli si aprono nel tuo browser.';

  @override
  String get newsfeedFilterListsNeedBlocking =>
      'Attiva il blocco di pubblicità e tracker per usare le liste di filtri.';

  @override
  String get newsfeedTrustedSitesNeedBlocking =>
      'Attiva il blocco di pubblicità e tracker per scegliere i siti attendibili.';

  @override
  String get notificationsOffSoundReason =>
      'Attiva le notifiche per scegliere un suono.';

  @override
  String get notificationsOffScheduleReason =>
      'Attiva le notifiche per impostare quando arrivano.';

  @override
  String get notificationsOffEventsReason =>
      'Attiva le notifiche per scegliere quali eventi generano una notifica.';

  @override
  String notificationsMutedReposOfTotal(int muted, int total) {
    return '$muted su $total silenziati';
  }

  @override
  String get notificationsQuietHoursWindow => 'Orari';

  @override
  String get notificationsQuietHoursWindowHint =>
      'Inizio e fine, in formato 24 ore.';

  @override
  String get settingsMembersInviteAdminOnly =>
      'Solo un admin del workspace può invitare membri.';

  @override
  String get accountPoolNeedsSecondAccount =>
      'Aggiungi un secondo account per impostare la rotazione.';

  @override
  String get settingsSandboxBackendNeedsSandboxing =>
      'Attiva il sandboxing per scegliere un backend.';

  @override
  String get settingsPreviewSampleHeading =>
      'Pull request pronta per la revisione';

  @override
  String get settingsPreviewSampleBody =>
      'Due agenti hanno completato le modifiche e tutti i controlli sono passati.';

  @override
  String get settingsPreviewSampleCaption => 'In attesa di un revisore';

  @override
  String get settingsSearchHint => 'Cerca nelle impostazioni';

  @override
  String settingsSearchNoResults(String query) {
    return 'Nessuna impostazione corrisponde a “$query”.';
  }

  @override
  String get settingsSearchClear => 'Cancella ricerca';

  @override
  String get scmMenuPull => 'Pull';

  @override
  String get scmMenuPush => 'Push';

  @override
  String get scmMenuFetch => 'Fetch';

  @override
  String get scmMenuCommitStaged =>
      'Esegui il commit delle modifiche in staging';

  @override
  String get scmMenuCommitAll => 'Esegui il commit di tutte le modifiche';

  @override
  String get scmMenuUndoLastCommit => 'Annulla l\'ultimo commit';

  @override
  String get scmMenuAmend => 'Amend';

  @override
  String get scmMenuAmendStaged => 'Amend con le modifiche in staging';

  @override
  String get scmMenuAmendAll => 'Amend con tutte le modifiche';

  @override
  String get scmMenuCopyPatch => 'Copia come patch';

  @override
  String get scmMenuPullPush => 'Pull, push';

  @override
  String get scmMenuSync => 'Sincronizza';

  @override
  String get scmMenuPullRebase => 'Pull (rebase)';

  @override
  String get scmMenuFetchPrune => 'Fetch (prune)';

  @override
  String get scmMenuBranch => 'Ramo';

  @override
  String get scmMenuMerge => 'Unisci…';

  @override
  String get scmMenuRebase => 'Rebase…';

  @override
  String get scmMenuCreate => 'Crea…';

  @override
  String get scmMenuRename => 'Rinomina…';

  @override
  String get scmMenuDelete => 'Elimina…';

  @override
  String get scmMenuDeleteRemote => 'Elimina sul remoto…';

  @override
  String get scmMenuStash => 'Stash';

  @override
  String get scmMenuStashUntracked => 'Stash (includi i non tracciati)';

  @override
  String get scmMenuStashStaged => 'Stash delle modifiche in staging';

  @override
  String get scmMenuStashApplyLatest => 'Applica l\'ultimo';

  @override
  String get scmMenuStashApply => 'Applica…';

  @override
  String get scmMenuStashPopLatest => 'Pop dell\'ultimo';

  @override
  String get scmMenuStashPop => 'Pop…';

  @override
  String get scmMenuStashDrop => 'Elimina…';

  @override
  String get scmMenuStashDropAll => 'Elimina tutti…';

  @override
  String get scmPickMergeBranch => 'Seleziona un ramo da unire';

  @override
  String get scmPickRebaseBranch =>
      'Seleziona il ramo su cui eseguire il rebase';

  @override
  String get scmRenameBranchTitle => 'Rinomina ramo';

  @override
  String get scmPickDeleteBranch => 'Seleziona un ramo da eliminare';

  @override
  String get scmPickDeleteRemoteBranch =>
      'Seleziona un ramo remoto da eliminare';

  @override
  String get scmCreateTagTitle => 'Crea tag';

  @override
  String get scmTagName => 'Nome del tag';

  @override
  String get scmTagMessage => 'Messaggio (facoltativo)';

  @override
  String get scmPickDeleteTag => 'Seleziona un tag da eliminare';

  @override
  String get scmPickDeleteRemoteTag =>
      'Seleziona un tag da eliminare sul remoto';

  @override
  String get scmPickStashApply => 'Seleziona uno stash da applicare';

  @override
  String get scmPickStashPop => 'Seleziona uno stash da estrarre con pop';

  @override
  String get scmPickStashDrop => 'Seleziona uno stash da eliminare';

  @override
  String get scmNoStashes => 'Nessuno stash';

  @override
  String get scmNothingToPick => 'Niente da scegliere';

  @override
  String get scmDeleteUnmergedTitle => 'Eliminare il ramo non unito?';

  @override
  String scmDeleteUnmergedBody(String branch) {
    return '⁨$branch⁩ contiene commit che non sono su nessun altro ramo. Eliminandolo, questi commit andranno persi.';
  }

  @override
  String get scmDeleteRemoteBranchTitle => 'Eliminare il ramo sul remoto?';

  @override
  String scmDeleteRemoteBranchBody(String branch) {
    return '⁨$branch⁩ viene rimosso dal remoto per tutti.';
  }

  @override
  String get scmDeleteRemoteTagTitle => 'Eliminare il tag sul remoto?';

  @override
  String scmDeleteRemoteTagBody(String tag) {
    return '⁨$tag⁩ viene rimosso dal remoto per tutti.';
  }

  @override
  String get scmDropStashTitle => 'Eliminare lo stash?';

  @override
  String get scmDropStashBody => 'Le modifiche in questo stash andranno perse.';

  @override
  String get scmDropAllStashesTitle => 'Eliminare tutti gli stash?';

  @override
  String get scmDropAllStashesBody =>
      'Le modifiche in ogni stash di questo checkout andranno perse.';

  @override
  String get scmDrop => 'Elimina';

  @override
  String get scmPulled => 'Pull eseguito';

  @override
  String get scmUpToDate => 'Già aggiornato';

  @override
  String get scmPullFailed => 'Pull non riuscito';

  @override
  String get scmFetched => 'Fetch eseguito';

  @override
  String get scmCommitUndone => 'Ultimo commit annullato';

  @override
  String scmMerged(String ref) {
    return 'Unito ⁨$ref⁩';
  }

  @override
  String scmRebased(String ref) {
    return 'Rebase eseguito su ⁨$ref⁩';
  }

  @override
  String scmBranchRenamed(String branch) {
    return 'Rinominato in ⁨$branch⁩';
  }

  @override
  String scmBranchDeleted(String branch) {
    return 'Eliminato ⁨$branch⁩';
  }

  @override
  String scmRemoteBranchDeleted(String branch) {
    return 'Eliminato ⁨$branch⁩ sul remoto';
  }

  @override
  String scmTagCreated(String tag) {
    return 'Tag ⁨$tag⁩ creato';
  }

  @override
  String scmTagDeleted(String tag) {
    return 'Tag ⁨$tag⁩ eliminato';
  }

  @override
  String scmRemoteTagDeleted(String tag) {
    return 'Tag ⁨$tag⁩ eliminato sul remoto';
  }

  @override
  String get scmStashed => 'Stash creato';

  @override
  String get scmStashApplied => 'Stash applicato';

  @override
  String get scmStashDropped => 'Stash eliminato';

  @override
  String get scmStashesDropped => 'Tutti gli stash eliminati';

  @override
  String get scmStashConflict =>
      'Applicato con conflitti. Risolvili nei file. Lo stash è stato mantenuto.';

  @override
  String get scmCommitMessageNeeded => 'Inserisci prima un messaggio di commit';

  @override
  String get scmNoPatch => 'Nessuna modifica da copiare';

  @override
  String get scmActionFailed => 'Git non è riuscito a eseguire l\'operazione';

  @override
  String get scmRefusalNoWorktree =>
      'Questo spazio non ha un checkout del repository';

  @override
  String get scmRefusalDetached => 'Esegui prima il checkout di un ramo';

  @override
  String get scmRefusalInvalidName => 'Il nome non è valido';

  @override
  String get scmRefusalUnknownRef => 'Non esiste più';

  @override
  String get scmRefusalExists => 'Il nome è già in uso';

  @override
  String get scmRefusalDirty => 'Esegui prima il commit o annulla le modifiche';

  @override
  String get scmRefusalConflict =>
      'Causerebbe conflitti, quindi non è stato modificato nulla';

  @override
  String get scmRefusalNothingToUndo =>
      'Non c\'è un commit precedente a cui tornare';

  @override
  String get scmRefusalCurrentBranch => 'Passa prima a un altro ramo';

  @override
  String get scmRefusalNotMerged => 'Il ramo contiene commit non uniti';

  @override
  String get scmRefusalDefaultBranch =>
      'Il ramo predefinito non può essere eliminato qui';

  @override
  String get scmRefusalStackLayer => 'Questo ramo fa parte dello stack';

  @override
  String get scmRefusalNothingToStash =>
      'Nessuna modifica da mettere nello stash';

  @override
  String get scmRefusalSharedStash =>
      'Gli stash non sono disponibili in questo checkout';

  @override
  String get scmRefusalTooLarge => 'Le modifiche sono troppo grandi da copiare';
}
