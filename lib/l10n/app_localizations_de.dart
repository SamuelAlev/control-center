// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String steeringForceSendFailed(String error) {
    return 'Konnte das gerade nicht senden: $error';
  }

  @override
  String get questionAnswerNotDelivered =>
      'Deine Antwort wurde nicht zugestellt. Die Frage wurde vielleicht schon beantwortet, oder der Agent wartet nicht mehr.';

  @override
  String get succeeded => 'Erfolgreich';

  @override
  String agentRunRetryLabel(int number, String time) {
    return 'Wiederholung #$number · $time';
  }

  @override
  String agentRunStarting(String time) {
    return 'Wird gestartet · $time';
  }

  @override
  String get agentActivityFollowingLive => 'Live-Aktivität wird verfolgt';

  @override
  String get agentActivityJumpToLatest => 'Zum Neuesten springen';

  @override
  String get agentActivityLoadFailed =>
      'Aktivität dieses Laufs konnte nicht geladen werden';

  @override
  String get agentActivityNotRecorded =>
      'Für diesen Lauf wurde keine Aktivität aufgezeichnet';

  @override
  String get agentActivityNotRecordedHint =>
      'Läufe, die vor Aktivierung der Aktivitätsaufzeichnung endeten, haben keine Chronologie.';

  @override
  String get agentActivityRunUnavailable =>
      'Dieser Lauf ist nicht mehr verfügbar';

  @override
  String agentActivitySubagentOf(String agent) {
    return 'Subagent von $agent';
  }

  @override
  String get agentActivityUnsupported =>
      'Aktivitätsaufzeichnung ist auf dem verbundenen Server nicht verfügbar';

  @override
  String get agentActivityUnsupportedHint =>
      'Starte die App neu, damit sie den neuesten Server-Build verwendet.';

  @override
  String get agentActivityUnsupportedHintRemote =>
      'Aktualisiere den verbundenen Server und starte seinen cc_server-Prozess neu.';

  @override
  String get agentActivityWaiting => 'Warten auf Aktivität…';

  @override
  String get created => 'Erstellt';

  @override
  String dictationStart(String shortcut) {
    return 'Diktat starten ($shortcut)';
  }

  @override
  String dictationStop(String shortcut) {
    return 'Diktat stoppen ($shortcut)';
  }

  @override
  String dictationHoldToTalkTooltip(String shortcut) {
    return 'Zum Sprechen halten ($shortcut)';
  }

  @override
  String get dictationReleaseToStop => 'Zum Stoppen loslassen';

  @override
  String get dictationFinalizing => 'Wird abgeschlossen…';

  @override
  String get dictationListening => 'Höre zu…';

  @override
  String get dictationUnavailable =>
      'Für das Diktat wird ein Sprachmodell auf dem Server-Host benötigt. Richte eines in den Spracheinstellungen ein.';

  @override
  String get dictationFailedToStart => 'Diktat konnte nicht gestartet werden';

  @override
  String get dictationHoldToTalkTitle => 'Zum Sprechen halten';

  @override
  String get dictationHoldToTalkDescription =>
      'Halte die Mikrofontaste oder das Tastenkürzel gedrückt, um zu diktieren, und lass los, um zu stoppen. Wenn deaktiviert, einmal drücken zum Starten und erneut zum Stoppen.';

  @override
  String get focusConversation => 'Zur Unterhaltung';

  @override
  String get ideAgentActivity => 'Agent-Aktivität';

  @override
  String get keybindingPushToTalk => 'Zum Sprechen drücken';

  @override
  String get agentPermissions => 'Agent-Berechtigungen';

  @override
  String get agentPermissionsSettingsDescription =>
      'Legen Sie fest, was Agenten selbst tun dürfen, vorher erfragen müssen oder nie dürfen — pro Arbeitsbereich oder Bereich.';

  @override
  String get agentPermissionsMatrixDescription =>
      'Legen Sie für jede Art von Effekt eine Entscheidung fest. Regeln überlagern sich: Bereich übersteuert Arbeitsbereich übersteuert Modus-Voreinstellung. Die spezifischste Regel gewinnt.';

  @override
  String get guardrailLoading => 'Regeln werden geladen…';

  @override
  String get guardrailRulesLoadFailed =>
      'Berechtigungsregeln konnten nicht geladen werden.';

  @override
  String get guardrailScopeWorkspace => 'Arbeitsbereich';

  @override
  String get guardrailScopeSpace => 'Bereich';

  @override
  String get guardrailSelectSpace => 'Bereich auswählen';

  @override
  String get guardrailNoSpaces =>
      'Noch keine Bereiche in diesem Arbeitsbereich.';

  @override
  String get guardrailClassFileDelete => 'Eine Datei löschen';

  @override
  String get guardrailClassFileWriteOutsideWorktree =>
      'Außerhalb des Arbeitsbaums schreiben';

  @override
  String get guardrailClassGitCommit => 'Einen Commit erstellen';

  @override
  String get guardrailClassGitPush => 'Zu einem Remote pushen';

  @override
  String get guardrailClassPrCreate => 'Einen Pull Request öffnen';

  @override
  String get guardrailClassPrPublish =>
      'Einen Pull Request aktualisieren oder zusammenführen';

  @override
  String get guardrailClassVendorSyncWrite =>
      'In einen externen Tracker schreiben';

  @override
  String get guardrailClassNetworkEgress => 'Auf das Netzwerk zugreifen';

  @override
  String get guardrailClassSecretAccess => 'Ein Geheimnis lesen';

  @override
  String get guardrailClassPackageInstall => 'Ein Paket installieren';

  @override
  String get guardrailClassProcessSpawn => 'Einen Prozess ausführen';

  @override
  String get guardrailClassWorkspaceMutation =>
      'Arbeitsbereichsstruktur ändern';

  @override
  String get guardrailClassEnclosureControl => 'Eine Kapsel (Rig) steuern';

  @override
  String get navRigs => 'Rigs';

  @override
  String get rigsUnsupportedServer =>
      'Dieser Server kann keine Rig-Oberflächen hosten. Prüfe die Hostanforderungen für den Computer, den du verwenden möchtest.';

  @override
  String get rigSurfaceComputer => 'Computer';

  @override
  String get rigSurfaceBrowser => 'Browser';

  @override
  String get rigSurfaceAndroid => 'Android';

  @override
  String get rigSurfaceIosSimulator => 'iOS-Simulator';

  @override
  String get rigSurfaceAppWindow => 'App-Fenster';

  @override
  String rigSurfaceBrowserEngine(String engine) {
    return '$engine';
  }

  @override
  String rigBrowserEngineHint(String engine) {
    return 'Ein Wegwerf-$engine, isoliert von deinem Rechner. Öffne eine andere Engine, um dieselbe Seite nebeneinander zu vergleichen.';
  }

  @override
  String get rigPhaseReady => 'Bereit';

  @override
  String get rigPhaseStarting => 'Startet';

  @override
  String get rigPhaseParked => 'Pausiert';

  @override
  String get rigPhaseClosing => 'Wird geschlossen';

  @override
  String get rigPhaseClosed => 'Geschlossen';

  @override
  String get rigPhaseFailed => 'Fehlgeschlagen';

  @override
  String get rigPhaseUnknown => 'Unbekannt';

  @override
  String get rigNotAccelerated => 'Emuliert';

  @override
  String get rigAudioListen => 'Maschine anhören';

  @override
  String get rigAudioMute => 'Maschine stummschalten';

  @override
  String get rigYouHaveControl => 'Du hast die Steuerung';

  @override
  String get rigBackendAvailable => 'Verfügbar';

  @override
  String get rigBackendUnavailable => 'Nicht verfügbar';

  @override
  String get rigEgressNotEnforced =>
      'Das Netzwerk ist bei diesem Backend nicht gekapselt — es verwaltet seine eigene Konnektivität.';

  @override
  String get rigStartMachine => 'Maschine starten';

  @override
  String get rigStartHint =>
      'Startet eine Wegwerf-VM, die du dir mit deinen Agenten für diese Unterhaltung teilst. Sie wird beim Schließen zerstört, und nichts darin berührt deinen Rechner.';

  @override
  String get rigStartAndroidHint =>
      'Stellt eine Verbindung zu einem Android-Emulator her, der bereits auf dem Server ausgeführt wird. Der Netzwerkzugriff ist nicht isoliert.';

  @override
  String get rigStartIosHint =>
      'Erstellt einen temporären iOS-Simulator auf einem macOS-Server. Er wird gelöscht, wenn das Rig geschlossen wird; der Netzwerkzugriff ist nicht isoliert.';

  @override
  String get rigTechnicalDetails => 'Technische Details';

  @override
  String get rigStopMachine => 'Maschine stoppen';

  @override
  String get rigHomeButton => 'Home';

  @override
  String get rigRotateClockwise => 'Im Uhrzeigersinn drehen';

  @override
  String get rigRotateCounterclockwise => 'Gegen den Uhrzeigersinn drehen';

  @override
  String get rigTakeScreenshot => 'Screenshot aufnehmen';

  @override
  String get rigScreenshotSaved => 'Screenshot gespeichert';

  @override
  String rigScreenshotSaveFailed(String error) {
    return 'Screenshot konnte nicht gespeichert werden: $error';
  }

  @override
  String get rigSurfaceUnavailable =>
      'Dieser Server kann diese Art von Maschine nicht betreiben.';

  @override
  String get rigTabNeedsConversation =>
      'Öffne zuerst eine Unterhaltung — eine Maschine gehört zu genau einer, damit du und deine Agenten denselben Bildschirm seht.';

  @override
  String get ideMenuSectionTools => 'Werkzeuge';

  @override
  String get ideMenuSectionMachines => 'Computer';

  @override
  String get ideMenuSectionReopen => 'Erneut öffnen';

  @override
  String get ideMenuSearchHint => 'Suchen';

  @override
  String get ideMenuNoMatches => 'Keine Treffer';

  @override
  String get rigMenuComputer => 'Computer';

  @override
  String get rigMenuBrowser => 'Browser';

  @override
  String get rigMenuAndroid => 'Android';

  @override
  String get rigMenuIosSimulator => 'iOS-Simulator';

  @override
  String rigLabelNumbered(String label, String suffix) {
    return '$label $suffix';
  }

  @override
  String ideCloseKeepTitle(String name) {
    return '$name schließen?';
  }

  @override
  String get ideCloseKeepBodyMachine =>
      'Die Maschine läuft im Hintergrund weiter — du kannst sie jederzeit über die Seitenleiste wieder öffnen. Fahre sie herunter, um ihren Speicher jetzt freizugeben.';

  @override
  String get ideCloseKeepBodyShell =>
      'Der Befehl läuft im Hintergrund weiter — du kannst die Shell jederzeit über die Seitenleiste wieder öffnen. Beende sie, um zu stoppen, was sie gerade tut.';

  @override
  String get ideCloseKeepBodyAgent =>
      'Der Agent arbeitet im Hintergrund weiter — du kannst die Unterhaltung jederzeit über die Seitenleiste wieder öffnen. Stoppe ihn, um den Lauf jetzt zu beenden.';

  @override
  String get ideCloseKeepRunning => 'Weiterlaufen lassen';

  @override
  String get ideCloseShutDownMachine => 'Herunterfahren';

  @override
  String get ideCloseEndShell => 'Shell beenden';

  @override
  String get ideCloseStopAgent => 'Agent stoppen';

  @override
  String get rigsSettingsSubtitle =>
      'Was dieser Server starten kann, welche Basis-Images er braucht und welche Maschinen gerade laufen';

  @override
  String get rigsCapabilitiesTitle => 'Dieser Server';

  @override
  String get rigInstallIosAutomation =>
      'iOS-Automatisierungs-Bridge installieren';

  @override
  String get rigInstallingIosAutomation =>
      'iOS-Automatisierungs-Bridge wird installiert…';

  @override
  String get rigIosAutomationInstalled =>
      'iOS-Automatisierungs-Bridge installiert';

  @override
  String get rigsImagesTitle => 'Basis-Images';

  @override
  String get rigsImagesHint =>
      'Jedes Rig startet von einem dieser schreibgeschützten Images. Jede Sitzung schreibt in eine Wegwerf-Schicht, sodass ein Rig nie ändern kann, womit das nächste startet.';

  @override
  String get rigsRunningTitle => 'Läuft gerade';

  @override
  String get rigsNoneRunning => 'Es laufen keine Maschinen.';

  @override
  String get rigsCustomImagesTitle => 'Eigene Images (dieser Arbeitsbereich)';

  @override
  String get rigsCustomImagesHint =>
      'Richte das Terminal (VM) oder den Browser (VM) auf ein eigenes Image — erweitere die Standards um die Werkzeuge deines Projekts oder nutze ein kompatibles aus einer Registry. Neue Maschinen verwenden es; laufende behalten ihres. Was ein Image bereitstellen muss, steht im Rigs-Leitfaden.';

  @override
  String get rigsCustomTerminalImageLabel => 'Terminal-(VM)-Image';

  @override
  String get rigsCustomBrowserImageLabel => 'Browser-(VM)-Image';

  @override
  String get rigsCustomImagePlaceholder =>
      'z. B. ghcr.io/acme/dev-shell:1.2 — leer für den Standard';

  @override
  String get rigsCustomImageInvalid =>
      'Gib eine Registry-Referenz wie repo/name:tag ein. Lokale Pfade und Archive sind nicht erlaubt.';

  @override
  String get rigsCustomImageSaved =>
      'Gespeichert. Neue Maschinen booten dieses Image; laufende behalten ihres.';

  @override
  String get rigsEgressTitle => 'Browser-Ausgang (dieser Workspace)';

  @override
  String get rigsEgressHint =>
      'Zusätzliche Hosts, die der eingeschlossene Browser erreichen darf — einer pro Zeile: ein exakter Host (api.example.com) oder ein Platzhalter für dessen Subdomains (*.example.com). Die Produktseite bleibt in jedem Fall erlaubt. Neue Maschinen übernehmen die Liste; laufende behalten ihre bisherige.';

  @override
  String rigsEgressInvalid(String host) {
    return '„$host“ ist kein gültiger Host-Eintrag.';
  }

  @override
  String get rigsEgressSaved =>
      'Gespeichert. Neue Browser-Maschinen erlauben diese Hosts; laufende behalten ihre.';

  @override
  String get rigImageInstalled => 'Installiert';

  @override
  String get rigImageNotDownloaded => 'Nicht heruntergeladen';

  @override
  String get rigImageNotPublished => 'Nicht veröffentlicht';

  @override
  String get rigImageNotPublishedHint =>
      'Für dieses Ziel wurde noch kein Image veröffentlicht, es gibt also nichts herunterzuladen. Importiere ein kompatibles Datenträger-Image, um es zu aktivieren.';

  @override
  String get rigImageDownload => 'Herunterladen';

  @override
  String get rigImageDownloading => 'Wird heruntergeladen…';

  @override
  String get rigImageImport => 'Importieren';

  @override
  String get rigImageImportMessage =>
      'Pfad zu einem qcow2-Disk-Image im Dateisystem des Servers. Es wird in den Image-Speicher kopiert, die Datei kann danach also verschoben werden.';

  @override
  String get rigConnectingStream => 'Verbindung zum Rig';

  @override
  String get rigStreamNotAllowed => 'Du hast keinen Zugriff auf dieses Rig.';

  @override
  String get rigStreamNotRunning => 'Dieses Rig läuft nicht mehr.';

  @override
  String get rigStreamNeedsFfmpeg =>
      'Die Live-Ansicht benötigt ffmpeg auf diesem Host. Installiere ffmpeg und öffne den Tab erneut.';

  @override
  String get rigStreamNeedsScreenCapture =>
      'Die Live-Ansicht benötigt die Bildschirmaufnahme. Erlaube sie Control Center in den Systemeinstellungen und öffne den Tab erneut.';

  @override
  String get rigStreamEnded => 'Die Live-Ansicht wurde beendet.';

  @override
  String get rigStreamFailed =>
      'Die Live-Ansicht konnte nicht geöffnet werden.';

  @override
  String get rigStreamDisconnected => 'Nicht mit einem Server verbunden.';

  @override
  String rigDropSendingOne(String name) {
    return '„$name“ wird in die Maschine kopiert…';
  }

  @override
  String rigDropSendingMany(int count) {
    return '$count Dateien werden in die Maschine kopiert…';
  }

  @override
  String get rigTerminalDropSending => 'Wird in die Maschine kopiert…';

  @override
  String get rigTerminalPasteImage =>
      'Eingefügtes Bild in der Maschine gespeichert';

  @override
  String get rigPortsTitle => 'Weitergeleitete Ports';

  @override
  String get rigPortsTooltip => 'In dieser Maschine offene Ports';

  @override
  String get rigPortsEmpty =>
      'Es lauscht noch nichts. Starte einen Server im Terminal — ein Dev-Server auf Port 3000 erscheint hier.';

  @override
  String get rigPortsAdd => 'Port hinzufügen';

  @override
  String get rigPortsAddHint => 'Weiterzuleitender Gast-Port (z. B. 3000)';

  @override
  String get rigPortsAutoForward => 'Ports automatisch weiterleiten';

  @override
  String get rigPortsCopyUrl => 'Lokale URL kopieren';

  @override
  String rigPortsCopiedUrl(String url) {
    return '$url kopiert';
  }

  @override
  String get rigPortsStopForward => 'Weiterleitung stoppen';

  @override
  String get rigPortsExposeLan => 'Im lokalen Netzwerk teilen';

  @override
  String get rigPortsLanPrivate => 'Nur lokal';

  @override
  String get rigPortsLanShared => 'Im Netzwerk';

  @override
  String get rigPortsSetDomain => 'Browser-Domain festlegen (.test)';

  @override
  String get rigPortsDomainHint =>
      'Domain für den Browser (VM), z. B. myapp.test — dort erreichbar, nicht auf dem Host';

  @override
  String get rigPortsProcessUnknown => 'unbekannter Prozess';

  @override
  String get rigPortsInactive => 'lauscht nicht';

  @override
  String get rigPortsTooltipHost => 'Offene Ports in diesem Terminal';

  @override
  String get rigPortsEmptyHost =>
      'In diesem Terminal lauscht noch nichts. Starte einen Server und er erscheint hier.';

  @override
  String get rigPortsAddHintHost => 'Port zum Zuordnen (z. B. 5173)';

  @override
  String get rigPortsLocalPortHint => 'Lokaler Port (optional)';

  @override
  String rigPortsDestDesktop(int port) {
    return 'localhost:$port';
  }

  @override
  String rigPortsDestBrowser(int port) {
    return 'localhost:$port im Browser (VM)';
  }

  @override
  String get rigPortsDestBrowserUnreachable => 'Browser (VM) nicht verbunden';

  @override
  String rigPortsDestAndroid(int port) {
    return 'localhost:$port auf Android';
  }

  @override
  String get rigPortsDestAndroidUnreachable => 'Android nicht verbunden';

  @override
  String rigImagesMissing(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Basis-Images fehlen noch',
      one: '1 Basis-Image fehlt noch',
    );
    return '$_temp0';
  }

  @override
  String get guardrailDecisionAllow => 'Zulassen';

  @override
  String get guardrailDecisionPrompt => 'Zuerst fragen';

  @override
  String get guardrailDecisionDeny => 'Verweigern';

  @override
  String get guardrailSourceThisScope => 'Dieser Bereich';

  @override
  String get guardrailSourceDefault => 'Standardwert';

  @override
  String get guardrailSourcePreset => 'Modus-Voreinstellung';

  @override
  String get guardrailSourceInherited => 'Geerbt';

  @override
  String get guardrailClearToInherited => 'Auf geerbten Wert zurücksetzen';

  @override
  String get guardrailWhatIf => 'Was wäre wenn?';

  @override
  String get guardrailWhatIfDescription =>
      'Sehen Sie, wie die aktuellen Regeln eine Aktion entscheiden würden – mit derselben Logik, die für die Agenten gilt.';

  @override
  String get guardrailProbeActionLabel => 'Aktion';

  @override
  String get guardrailProbeCommandLabel => 'Befehl (optional)';

  @override
  String get guardrailProbeCommandHint => 'z. B. git push origin main';

  @override
  String get guardrailProbeSpaceLabel => 'Bereich (optional)';

  @override
  String get guardrailProbeNone => 'Keiner';

  @override
  String get guardrailProbeModeLabel => 'Modus';

  @override
  String get guardrailProbeResult => 'Ergebnis';

  @override
  String get guardrailProbeSource => 'Quelle:';

  @override
  String get guardrailAdapterHarness => 'Integriertes Harness';

  @override
  String get guardrailAdapterClaudeCli => 'Claude CLI';

  @override
  String get obsStatCost => 'Kosten';

  @override
  String obsStatDelegatedCost(String amount) {
    return '+$amount delegiert';
  }

  @override
  String get obsStatDuration => 'Dauer';

  @override
  String get obsStatTokens => 'Tokens';

  @override
  String get obsStatTools => 'Tools';

  @override
  String get openAgentActivity => 'Aktivität öffnen';

  @override
  String get navCalendar => 'Kalender';

  @override
  String get serverConnection => 'Serververbindung';

  @override
  String get serverModeLocal => 'In dieser App ausführen';

  @override
  String get serverModeLocalDescription =>
      'Control Center führt einen eigenen Server auf diesem Gerät aus und speichert deine Daten lokal.';

  @override
  String get serverRemoteUrl => 'Server-URL';

  @override
  String get serverRemoteDeviceId => 'Geräte-ID';

  @override
  String get serverRemotePairingKey => 'Kopplungsschlüssel';

  @override
  String get serverRemotePairingKeyHint =>
      'Füge den Kopplungsschlüssel des entfernten Servers ein';

  @override
  String get serverSetupInviteCode => 'Einladungscode';

  @override
  String get serverSetupInviteCodeHint =>
      'Einmaligen Einladungscode einfügen (leer lassen, um einen Kopplungsschlüssel zu verwenden)';

  @override
  String get serverDiscoveryTooltip => 'Server in deinem Netzwerk finden';

  @override
  String get serverDiscoveryTitle => 'Server in deinem Netzwerk';

  @override
  String get serverDiscoverySearching => 'Suche nach Servern…';

  @override
  String get serverDiscoveryEmpty =>
      'Keine Server gefunden. Prüfe, ob der Server läuft und dieses Gerät ihn erreichen kann, und suche dann erneut.';

  @override
  String get serverDiscoveryRefresh => 'Erneut suchen';

  @override
  String get serverListActive => 'Aktiv';

  @override
  String get serverListSwitch => 'Wechseln';

  @override
  String get serverListAddTitle => 'Server hinzufügen';

  @override
  String get serverListRemoveActiveHint =>
      'Wechseln Sie zu einem anderen Server, bevor Sie diesen entfernen.';

  @override
  String get serverSwitchFailedTitle => 'Serverwechsel fehlgeschlagen';

  @override
  String get serverListInsecureBadge => 'Unsicher';

  @override
  String get connectionPathLocal => 'Lokal';

  @override
  String get connectionPathLan => 'LAN';

  @override
  String get connectionPathTailnet => 'Tailnet';

  @override
  String get shutdownTitle => 'Wird heruntergefahren';

  @override
  String get shutdownSubtitle => 'Der lokale Server wird geschlossen';

  @override
  String get shutdownServiceApprovals => 'Genehmigungen';

  @override
  String get shutdownServiceBackgroundJobs => 'Hintergrundaufgaben';

  @override
  String get shutdownServiceScheduler => 'Aufgabenplaner';

  @override
  String get shutdownServiceCalendar => 'Kalendersynchronisierung';

  @override
  String get shutdownServiceWeather => 'Wetter';

  @override
  String get shutdownServiceSoundscape => 'Klanglandschaft';

  @override
  String get shutdownServiceMeetings => 'Meetings';

  @override
  String get shutdownServiceVoiceModels => 'Sprachmodelle';

  @override
  String get shutdownServiceNetworking => 'Netzwerk';

  @override
  String get shutdownServicePresence => 'Anwesenheit';

  @override
  String get shutdownServiceDataSync => 'Datensynchronisierung';

  @override
  String get shutdownServiceDeviceRelay => 'Geräte-Relay';

  @override
  String get shutdownServiceMcpConnections => 'MCP-Verbindungen';

  @override
  String get shutdownServiceCodeEditors => 'Code-Editoren';

  @override
  String get serverSharingTitle => 'Diesen Server teilen';

  @override
  String get serverSharingDescription =>
      'Mache diesen Server von deinen anderen Geräten aus erreichbar. Nichts wird öffentlich zugänglich, solange du unten keinen Tunnel aktivierst. Kopplungseinladungen enthalten automatisch die aktuellen Adressen des Servers – erstelle sie in den Workspace-Einstellungen.';

  @override
  String get serverSharingUnavailable =>
      'Freigabeeinstellungen sind auf diesem Server nicht verfügbar.';

  @override
  String get serverSharingMdnsLabel => 'LAN-Erkennung';

  @override
  String get serverSharingMdnsOn =>
      'Dieser Server wird in deinem lokalen Netzwerk angekündigt (mDNS)';

  @override
  String get serverSharingMdnsOff =>
      'Dieser Server wird nicht in deinem lokalen Netzwerk angekündigt (mDNS)';

  @override
  String get serverSharingTunnelLabel => 'Tunnel';

  @override
  String get serverSharingTunnelHelper =>
      'Ein aktivierter Tunnel macht diesen Server aus dem Internet erreichbar. Die öffentliche Freigabe ist optional und standardmäßig deaktiviert.';

  @override
  String get serverSharingProviderOff => 'Aus';

  @override
  String get serverSharingProviderCloudflared => 'Cloudflared';

  @override
  String get serverSharingProviderNgrok => 'ngrok';

  @override
  String get serverSharingProviderTailscale => 'Tailscale';

  @override
  String get serverSharingPublicUrlLabel => 'Öffentliche URL';

  @override
  String get serverSharingTunnelStarting => 'Tunnel wird gestartet…';

  @override
  String serverSharingTunnelError(String error) {
    return 'Tunnelfehler: $error';
  }

  @override
  String get serverSharingTunnelUpNoUrl =>
      'Der Tunnel ist aktiv. Erreiche ihn über deinen konfigurierten DNS-Hostnamen.';

  @override
  String get serverSharingRelayLabel => 'Relay';

  @override
  String serverSharingRelayUsage(String amount) {
    return 'Diesen Monat weitergeleitet: $amount';
  }

  @override
  String serverSharingRelaySessions(int count) {
    return 'Aktive Relay-Sitzungen: $count';
  }

  @override
  String get serverSharingUpdateFailedTitle =>
      'Freigabe konnte nicht aktualisiert werden';

  @override
  String get pairNewClient => 'Neuen Client koppeln';

  @override
  String get pairClientNameHint =>
      'Diesen Client benennen (z. B. Arbeitslaptop)';

  @override
  String get pairClientTypeWeb => 'Webbrowser';

  @override
  String get pairClientTypeDesktop => 'Desktop-App';

  @override
  String get pairClientTypePhone => 'Telefon';

  @override
  String get pairAction => 'Koppeln';

  @override
  String get revoke => 'Widerrufen';

  @override
  String get pairCredentialsIntro =>
      'Verbinde den neuen Client mit diesen Daten oder öffne den Link darauf.';

  @override
  String get pairLinkLabel => 'Link';

  @override
  String get pairScanQr =>
      'Scanne diesen QR-Code mit der Kamera deines Telefons, um es zu koppeln.';

  @override
  String get pairServerUnreachableTitle => 'Nicht erreichbar';

  @override
  String get pairServerUnreachable =>
      'Andere Geräte können diesen Server nicht direkt erreichen, daher kann sich ein neuer Client nicht verbinden. Lege die öffentliche URL des Servers fest, um weitere Clients zu koppeln.';

  @override
  String get serverSetupRunLocal => 'In dieser App ausführen';

  @override
  String get serverSetupConnect => 'Verbinden';

  @override
  String get serverSetupInvalidUrl =>
      'Gib eine gültige ws://- oder wss://-Server-URL ein.';

  @override
  String get serverSetupCouldNotConnect => 'Verbindung fehlgeschlagen';

  @override
  String get serverSetupErrorUnreachable =>
      'Der Server ist nicht erreichbar. Prüfe, ob er läuft und ob dieses Gerät ihn erreichen kann (gleiches Netzwerk oder Relay).';

  @override
  String get serverSetupErrorIdentityMismatch =>
      'Die Identität des Servers stimmt nicht mit der auf diesem Gerät gespeicherten überein. Wenn der Server neu installiert oder zurückgesetzt wurde, entferne den gespeicherten Server und kopple erneut.';

  @override
  String get serverSetupErrorAuthRejected =>
      'Der Server hat dieses Gerät abgelehnt. Prüfe, ob Kopplungsschlüssel und Geräte-ID mit den vom Server ausgegebenen übereinstimmen.';

  @override
  String get serverSetupErrorInviteRejected =>
      'Dieser Einladungscode ist ungültig oder abgelaufen. Bitte um einen neuen.';

  @override
  String get serverSetupErrorGeneric =>
      'Beim Verbinden ist ein Fehler aufgetreten. Klappe die technischen Details unten auf, um mehr zu erfahren.';

  @override
  String get serverSetupErrorDetails => 'Technische Details';

  @override
  String get serverActivityTitle => 'Serveraktivität';

  @override
  String get serverActivityStarting => 'Lokaler Server wird gestartet…';

  @override
  String get serverActivityConnecting =>
      'Verbindung zum Server wird hergestellt…';

  @override
  String get serverActivityStartFailed =>
      'Server konnte nicht gestartet werden';

  @override
  String get serverActivityDownloadFailed => 'Download fehlgeschlagen';

  @override
  String get serverActivityStatusUnavailable =>
      'Modellstatus konnte nicht gelesen werden';

  @override
  String get serverActivityPreparingModel => 'Modell wird vorbereitet…';

  @override
  String get serverActivityPortInUse =>
      'Der Serverport wird bereits verwendet. Beende den anderen Prozess oder wähle auf dem Server einen anderen Port.';

  @override
  String get serverActivityStartFailedHint =>
      'Prüfe die technischen Details und versuche es dann erneut über die Servereinrichtung.';

  @override
  String calendarMoreEvents(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count weitere',
      one: '1 weiterer',
    );
    return '$_temp0';
  }

  @override
  String calendarAllDayEventCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Termine',
      one: '1 Termin',
    );
    return '$_temp0';
  }

  @override
  String get calendarCollapseAllDay => 'Ganztägige Termine einklappen';

  @override
  String get calendarExpandAllDay => 'Ganztägige Termine ausklappen';

  @override
  String get calendarViewMonth => 'Monat';

  @override
  String get calendarViewWeek => 'Woche';

  @override
  String get calendarViewAgenda => 'Agenda';

  @override
  String get calendarConnectGoogle => 'Google Calendar verbinden';

  @override
  String get calendarConnectDescription =>
      'Synchronisiere deinen Google Calendar, um Termine hier zu sehen und vor Beginn von Meetings benachrichtigt zu werden.';

  @override
  String get calendarDisconnect => 'Trennen';

  @override
  String get calendarReconnect => 'Erneut verbinden';

  @override
  String get calendarEmptyNoEvents => 'Keine Termine in diesem Zeitraum';

  @override
  String get calendarJoinMeet => 'Meeting beitreten';

  @override
  String get calendarJoinAndRecord => 'Beitreten und aufnehmen';

  @override
  String get calendarRecordFailed => 'Aufnahme konnte nicht gestartet werden';

  @override
  String get calendarFromCalendar => 'Aus dem Kalender';

  @override
  String get calendarLinkedMeeting => 'Verknüpftes Meeting';

  @override
  String get calendarToday => 'Heute';

  @override
  String get calendarAllDay => 'Ganztägig';

  @override
  String calendarWeekNumber(int number) {
    return 'Woche $number';
  }

  @override
  String get calendarPreviousPeriod => 'Zurück';

  @override
  String get calendarNextPeriod => 'Weiter';

  @override
  String calendarLastSynced(String time) {
    return 'Synchronisiert $time';
  }

  @override
  String get calendarNeverSynced => 'Noch nicht synchronisiert';

  @override
  String get calendarSyncing => 'Wird synchronisiert…';

  @override
  String get calendarViewDay => 'Tag';

  @override
  String get calendarShow => 'Einblenden';

  @override
  String get calendarHide => 'Ausblenden';

  @override
  String get calendarRsvpGoing => 'Dabei?';

  @override
  String get calendarRsvpYes => 'Ja';

  @override
  String get calendarRsvpNo => 'Nein';

  @override
  String get calendarRsvpMaybe => 'Vielleicht';

  @override
  String get calendarRsvpFailed => 'Antwort konnte nicht aktualisiert werden';

  @override
  String get calendarNewEvent => 'Neuer Termin';

  @override
  String get calendarComposerTitleHint => 'Titel hinzufügen';

  @override
  String get calendarComposerStarts => 'Beginn';

  @override
  String get calendarComposerEnds => 'Ende';

  @override
  String get calendarComposerDate => 'Datum';

  @override
  String get calendarComposerEndDate => 'Letzter Tag';

  @override
  String get calendarComposerGuestsHint => 'Gäste per E-Mail hinzufügen';

  @override
  String get calendarComposerMeet => 'Google-Meet-Link hinzufügen';

  @override
  String get calendarComposerLocationHint => 'Ort hinzufügen';

  @override
  String get calendarComposerDescriptionHint => 'Beschreibung hinzufügen';

  @override
  String get calendarComposerCalendar => 'Kalender';

  @override
  String get calendarComposerTitleRequired =>
      'Füge einen Titel hinzu, um den Termin zu speichern';

  @override
  String get calendarComposerInvalidGuests =>
      'Eine der E-Mail-Adressen der Gäste ist ungültig';

  @override
  String get calendarComposerEndBeforeStart =>
      'Der Termin muss nach seinem Beginn enden';

  @override
  String get calendarComposerSaveFailed =>
      'Der Termin konnte nicht erstellt werden. Versuch es erneut.';

  @override
  String get calendarComposerGuestsNotified =>
      'Gäste erhalten von Google eine E-Mail-Einladung.';

  @override
  String get calendarDeleteEvent => 'Termin löschen';

  @override
  String calendarDeleteConfirmTitle(String title) {
    return '„$title“ löschen?';
  }

  @override
  String get calendarDeleteConfirmBody =>
      'Er wird aus Google Calendar entfernt.';

  @override
  String get calendarDeleteConfirmGuests =>
      'Er wird aus Google Calendar entfernt, und alle Gäste werden über die Absage informiert.';

  @override
  String get calendarDeleteConfirmInvite =>
      'Er wird nur aus deinem Kalender entfernt. Der Organisator und die anderen Gäste behalten ihn.';

  @override
  String get calendarDeleteConfirmRecurring =>
      'Nur dieses Vorkommen wird gelöscht; der Rest der Serie bleibt.';

  @override
  String get calendarDeleteFailed =>
      'Der Termin konnte nicht gelöscht werden. Versuch es erneut.';

  @override
  String get calendarMoveFailed =>
      'Der Termin konnte nicht verschoben werden. Er steht wieder an seiner alten Stelle.';

  @override
  String get activityCreatedCalendarEvent =>
      'Hat einen Kalendertermin erstellt';

  @override
  String get activityMovedCalendarEvent =>
      'Hat einen Kalendertermin verschoben';

  @override
  String get activityDeletedCalendarEvent =>
      'Hat einen Kalendertermin gelöscht';

  @override
  String get calendarAddAccount => 'Kalenderkonto hinzufügen';

  @override
  String get calendarSettingsTitle => 'Google Calendar';

  @override
  String get calendarSettingsDescription =>
      'Verbinde ein Google-Konto, um Termine in diesen Workspace zu synchronisieren. Diese Kalender gehören hier dir.';

  @override
  String get calendarSyncNow => 'Jetzt synchronisieren';

  @override
  String get calendarNoWorkspace =>
      'Wähle einen Workspace, um seinen Kalender zu sehen';

  @override
  String get notificationMeetingStartsSoon => 'Meeting beginnt bald';

  @override
  String get notifyMeetingStartsSoon =>
      'Wenn ein Termin im Kalender gleich beginnt';

  @override
  String get notificationCalendarAuthExpiredTitle => 'Kalender getrennt';

  @override
  String notificationCalendarAuthExpiredBody(String email) {
    return 'Verbinde $email erneut, um die Synchronisierung fortzusetzen';
  }

  @override
  String get notificationCalendarAuthExpiredBodyNoEmail =>
      'Verbinde deinen Kalender erneut, um die Synchronisierung fortzusetzen';

  @override
  String get notifyCalendarAuthExpired =>
      'Wenn ein Kalenderkonto erneut verbunden werden muss';

  @override
  String get notificationRigStatusChanged => 'Gehege-Updates';

  @override
  String get notifyRigStatusChanged =>
      'Wenn ein Gehege übernommen, zurückgeholt wird oder ausfällt';

  @override
  String get notificationRigTakenOver => 'Gehege übernommen';

  @override
  String get notificationRigTakenOverBody =>
      'Eine Person steuert die Maschine; der Agent kann zusehen, aber nicht handeln.';

  @override
  String get notificationRigReleased => 'Gehege-Steuerung freigegeben';

  @override
  String get notificationRigReleasedBody =>
      'Der Agent hat die Maschine wieder.';

  @override
  String get notificationRigReclaimed => 'Gehege zurückgeholt';

  @override
  String get notificationRigReclaimedBodyIdle =>
      'Sie war untätig, daher wurde die Maschine geschlossen, um Speicher freizugeben.';

  @override
  String get notificationRigReclaimedBodyTtl =>
      'Sie hat ihr Zeitlimit erreicht und wurde geschlossen.';

  @override
  String get notificationRigFailed => 'Gehege fehlgeschlagen';

  @override
  String get notificationRigFailedBody =>
      'Der Hypervisor ist darunter gestorben. Öffne die Maschine erneut, um fortzufahren.';

  @override
  String get calendarAlertLeadTime => 'Vorlaufzeit der Erinnerung';

  @override
  String get calendarAlertLeadTimeSubtitle =>
      'Wie lange vor einem Meeting du benachrichtigt wirst';

  @override
  String calendarConnectedAs(String email) {
    return 'Verbunden als $email';
  }

  @override
  String calendarAttendeesCount(int count) {
    return '$count Teilnehmer';
  }

  @override
  String get calendarEventLabel => 'Termin';

  @override
  String get calendarRecurring => 'Wiederkehrender Termin';

  @override
  String get calendarGoogleMeet => 'Google Meet';

  @override
  String get calendarOrganizer => 'Organisator';

  @override
  String get calendarYou => 'Du';

  @override
  String get calendarShowFewer => 'Weniger anzeigen';

  @override
  String get calendarRsvpAwaiting => 'Ausstehend';

  @override
  String calendarParticipantsCount(int count) {
    return '$count Teilnehmer';
  }

  @override
  String calendarSeeAllParticipants(int count) {
    return 'Alle $count Teilnehmer anzeigen';
  }

  @override
  String calendarRsvpCountYes(int count) {
    return '$count zugesagt';
  }

  @override
  String calendarRsvpCountNo(int count) {
    return '$count abgesagt';
  }

  @override
  String calendarRsvpCountMaybe(int count) {
    return '$count vielleicht';
  }

  @override
  String calendarRsvpCountAwaiting(int count) {
    return '$count ausstehend';
  }

  @override
  String calendarLeadMinutesOption(int count) {
    return '$count Minuten';
  }

  @override
  String get openInEditorPrompt => 'In welchem Editor öffnen?';

  @override
  String openInIde(String editor) {
    return 'In $editor öffnen';
  }

  @override
  String failedToOpenInIde(String editor, String error) {
    return '$editor konnte nicht geöffnet werden: $error';
  }

  @override
  String get profileSearchHint => 'Pull Requests suchen…';

  @override
  String get stopAgentRun => 'Lauf stoppen';

  @override
  String get stopAgentRunConfirm =>
      'Diesen Lauf stoppen? Laufende Arbeit geht verloren.';

  @override
  String get inProgress => 'In Arbeit';

  @override
  String get drafts => 'Entwürfe';

  @override
  String get sortOldest => 'Älteste';

  @override
  String get sortLargest => 'Größte';

  @override
  String get prFilterTooltip => 'Filtern';

  @override
  String prFilterActiveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count aktive Filter',
      one: '1 aktiver Filter',
    );
    return '$_temp0';
  }

  @override
  String get prFilterAddFilter => 'Filter hinzufügen…';

  @override
  String get prFilterFieldHint => 'Filtern…';

  @override
  String get prFilterCategoryStatus => 'Status';

  @override
  String get prFilterCategoryAuthor => 'Autor';

  @override
  String get prFilterCategoryReviewer => 'Reviewer';

  @override
  String get prFilterCategoryContent => 'Inhalt';

  @override
  String get prFilterCategoryRepoOwner => 'Repository-Eigentümer';

  @override
  String get prFilterCategoryRepoName => 'Repository-Name';

  @override
  String get prFilterCategoryOpenedDate => 'Eröffnungsdatum';

  @override
  String get prFilterCategoryUpdatedDate => 'Aktualisierungsdatum';

  @override
  String get prFilterQuickToReview => 'Schnell zu reviewen';

  @override
  String get prFilterClearAll => 'Filter löschen';

  @override
  String prFilterMatchCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Pull Requests',
      one: '1 Pull Request',
    );
    return '$_temp0';
  }

  @override
  String prFilterHiddenOptions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Optionen ohne passende Pull Requests',
      one: '1 Option ohne passende Pull Requests',
    );
    return '$_temp0';
  }

  @override
  String get prFilterContentHint => 'Titel oder Text enthält…';

  @override
  String get prFilterNoOptions => 'Keine passenden Optionen';

  @override
  String get prFilterChipIs => 'ist';

  @override
  String get prFilterChipIsAnyOf => 'ist eines von';

  @override
  String get prFilterChipContains => 'enthält';

  @override
  String get prFilterChipSince => 'seit';

  @override
  String get prFilterAddFilterButton => 'Filter hinzufügen';

  @override
  String prFilterClearCategory(String category) {
    return '$category-Filter löschen';
  }

  @override
  String get prFilterCurrentUser => 'Aktueller Benutzer';

  @override
  String get prStatusDraft => 'Entwurf';

  @override
  String get prStatusOpen => 'Offen';

  @override
  String get prStatusInReview => 'In Review';

  @override
  String get prStatusChangesRequested => 'Änderungen angefordert';

  @override
  String get prStatusApproved => 'Genehmigt';

  @override
  String get prStatusMerged => 'Zusammengeführt';

  @override
  String get prStatusClosed => 'Geschlossen';

  @override
  String get prDateWindowDay => 'vor 1 Tag';

  @override
  String get prDateWindowThreeDays => 'vor 3 Tagen';

  @override
  String get prDateWindowWeek => 'vor 1 Woche';

  @override
  String get prDateWindowMonth => 'vor 1 Monat';

  @override
  String get prDateWindowThreeMonths => 'vor 3 Monaten';

  @override
  String get prDateWindowSixMonths => 'vor 6 Monaten';

  @override
  String get prDateWindowYear => 'vor 1 Jahr';

  @override
  String get prDisplayOptions => 'Anzeigeoptionen';

  @override
  String get prDisplayGrouping => 'Gruppierung';

  @override
  String get prDisplayOrdering => 'Sortierung';

  @override
  String get prDisplayShowDrafts => 'Entwürfe anzeigen';

  @override
  String get prDisplayMergedWindow => 'Merge-Zeitfenster';

  @override
  String get prDisplayMergedWindowDay => 'Letzter Tag';

  @override
  String get prDisplayMergedWindowWeek => 'Letzte Woche';

  @override
  String get prDisplayMergedWindowMonth => 'Letzter Monat';

  @override
  String get prDisplayProperties => 'Anzeigeeigenschaften';

  @override
  String get prGroupingRepository => 'Repository';

  @override
  String get prGroupingAuthor => 'Autor';

  @override
  String get prGroupingStatus => 'Status';

  @override
  String get prGroupingNone => 'Keine Gruppierung';

  @override
  String get prPropertyRepository => 'Repository';

  @override
  String get prPropertyId => 'ID';

  @override
  String get prPropertyBranch => 'Branch';

  @override
  String get prPropertyUpdated => 'Aktualisiert';

  @override
  String get prPropertyAuthor => 'Autor';

  @override
  String get prPropertyChecks => 'Prüfungen';

  @override
  String get prPropertyDiff => 'Diff';

  @override
  String get prPropertyComments => 'Kommentare';

  @override
  String get keybindingOpenFilterMenu => 'Filtermenü öffnen';

  @override
  String countSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ausgewählt',
      one: '1 ausgewählt',
    );
    return '$_temp0';
  }

  @override
  String get summary => 'Zusammenfassung';

  @override
  String get kbMove => 'bewegen';

  @override
  String get kbSearch => 'suchen';

  @override
  String get kbViewed => 'gesehen';

  @override
  String get kbCollapse => 'einklappen';

  @override
  String get appearance => 'Darstellung';

  @override
  String get appearanceSettingsDescription => 'Design, Sprache und Typografie.';

  @override
  String get notificationsSettingsDescription =>
      'Wählen Sie, welche Agenten- und Arbeitsbereichsereignisse Sie benachrichtigen.';

  @override
  String get advanced => 'Erweitert';

  @override
  String get accounts => 'Konten';

  @override
  String get mcpServers => 'MCP-Server';

  @override
  String get remoteControlAndDevices => 'Fernsteuerung & Geräte';

  @override
  String get remoteControlAndDevicesSettingsDescription =>
      'Telefone koppeln und den Fernsteuerungsserver konfigurieren.';

  @override
  String get voiceAndMeetingsSettingsDescription =>
      'Die Sprach- und Diarisierungsmodelle, die dieser Server hostet.';

  @override
  String get needsSetupLabel => 'Einrichtung erforderlich';

  @override
  String get collapseSidebar => 'Seitenleiste einklappen';

  @override
  String get expandSidebar => 'Seitenleiste ausklappen';

  @override
  String get filterSpacesHint => 'Bereiche filtern';

  @override
  String noSpacesMatch(String query) {
    return 'Keine Bereiche entsprechen „$query“';
  }

  @override
  String get privacy => 'Datenschutz';

  @override
  String get sendDiffContentTitle => 'Diff-Inhalt an KI-Adapter senden';

  @override
  String get diffSharingOnSubtitle =>
      'Rohe Diff-Zeilen werden für eine gründlichere Prüfung in die Agenten-Prompts aufgenommen.';

  @override
  String get diffSharingOffSubtitle =>
      'Agenten verwenden nur strukturierte Metadaten (Dateipfade, Zeilennummern, PR-Beschreibung); kein Rohcode verlässt die App.';

  @override
  String get errorReportingTitle => 'Absturzberichte teilen';

  @override
  String get errorReportingOnSubtitle =>
      'Absturz-, Fehler- und Leistungsdiagnosen werden gesendet, um Fehler zu beheben.';

  @override
  String get errorReportingOffSubtitle =>
      'Diagnosen sind deaktiviert. Es werden keine Absturz- oder Fehlerberichte gesendet.';

  @override
  String get onboardingDiagnosticsTitle =>
      'Hilf mit, Control Center zu verbessern';

  @override
  String get onboardingDiagnosticsSubtitle =>
      'Sende Absturz-, Fehler- und Leistungsdiagnosen, damit wir Probleme schneller beheben können. Du kannst dies jederzeit unter Einstellungen → Datenschutz ändern.';

  @override
  String get usageAnalyticsTitle => 'Nutzungsanalysen teilen';

  @override
  String get usageAnalyticsOnSubtitle =>
      'Alle Clients dieses Servers senden pseudonyme Nutzungsereignisse (Bildschirme, Aktionen, Anzahlen). Niemals Namen, Nachrichteninhalte, Dateipfade oder E-Mail-Adressen.';

  @override
  String get usageAnalyticsOffSubtitle =>
      'Nutzungsanalysen sind aus. Kein Client dieses Servers sendet Nutzungsereignisse.';

  @override
  String get usageAnalyticsManagedOnSubtitle =>
      'Die Clients dieses Servers senden pseudonyme Nutzungsereignisse. Nur der Serverbetreiber kann das ändern.';

  @override
  String get usageAnalyticsManagedOffSubtitle =>
      'Nutzungsanalysen sind auf diesem Server aus. Nur der Serverbetreiber kann das ändern.';

  @override
  String get onboardingUsageAnalyticsSubtitle =>
      'Sende pseudonyme Nutzungsereignisse von allen Clients dieses Servers, damit wir sehen, welche Funktionen helfen. Niemals Namen, Nachrichteninhalte, Dateipfade oder E-Mail-Adressen. Du kannst dies jederzeit unter Einstellungen → Datenschutz ändern.';

  @override
  String get blocked => 'Blockiert';

  @override
  String get idle => 'Inaktiv';

  @override
  String get noRunsYet => 'Noch keine Ausführungen';

  @override
  String get copyPath => 'Pfad kopieren';

  @override
  String get copyRelativePath => 'Relativen Pfad kopieren';

  @override
  String get nameRequired => 'Name ist erforderlich';

  @override
  String get import => 'Importieren';

  @override
  String watchVideoOn(String provider) {
    return 'Video auf $provider ansehen';
  }

  @override
  String get branchTemplate => 'Vorlage für Branch-Namen';

  @override
  String get branchTemplateDescription =>
      'Muster für den Branch, der beim Start eines Tickets in einem isolierten Worktree erstellt wird.';

  @override
  String branchTemplatePreview(String example) {
    return 'Beispiel: $example';
  }

  @override
  String get deletePipelineRun => 'Pipeline-Ausführung löschen';

  @override
  String deletePipelineRunConfirm(String pipeline) {
    return 'Diese Ausführung von „$pipeline“ löschen? Dies kann nicht rückgängig gemacht werden.';
  }

  @override
  String errorDeletingPipelineRun(String error) {
    return 'Fehler beim Löschen der Pipeline-Ausführung: $error';
  }

  @override
  String get deleteTicket => 'Ticket löschen';

  @override
  String get ticketStartNeedsSpace => 'Kein Bereich zum Arbeiten';

  @override
  String get ticketStartWithAi => 'Mit KI starten';

  @override
  String get ticketOpenConversation => 'Konversation öffnen';

  @override
  String get ticketStartNoModelTitle => 'Kein Standardmodell';

  @override
  String get ticketStartNoModelBody =>
      'Ein Ticket mit KI zu starten, verwendet das Standardmodell des Workspace, und dieses ist nicht festgelegt. Wählen Sie unter den Einstellungen eines aus und starten Sie dann erneut.';

  @override
  String get ticketStartOpenModels => 'Modelleinstellungen öffnen';

  @override
  String deleteTicketConfirm(String title) {
    return '„$title“ löschen? Dies kann nicht rückgängig gemacht werden.';
  }

  @override
  String errorDeletingTicket(String error) {
    return 'Fehler beim Löschen des Tickets: $error';
  }

  @override
  String deleteWorkspaceConfirm(String name) {
    return '„$name“ löschen? Verknüpfte Repositories auf der Festplatte bleiben unberührt.';
  }

  @override
  String errorDeletingWorkspace(String error) {
    return 'Fehler beim Löschen des Arbeitsbereichs: $error';
  }

  @override
  String get indexCode => 'Code indizieren';

  @override
  String get indexNoGrammars => 'Code-Grammatiken nicht installiert';

  @override
  String get indexFailed => 'Indizierung fehlgeschlagen';

  @override
  String indexedSymbolsCount(int count) {
    return '$count Symbole indiziert';
  }

  @override
  String get nodeConfigReducer => 'Reduzierer';

  @override
  String get nodeConfigReducerHelp =>
      'Wie zusammengeführt wird, wenn dieser Ausgabeschlüssel bereits einen Wert hat';

  @override
  String get nodeConfigTimeoutMs => 'Zeitlimit (ms)';

  @override
  String get nodeConfigRetryAttempts => 'Wiederholungsversuche';

  @override
  String get nodeConfigContinueOnFail =>
      'Fortfahren, wenn dieser Schritt fehlschlägt';

  @override
  String get nodeConfigOutputSchema => 'Ausgabeschema (JSON)';

  @override
  String get nodeConfigOutputSchemaHelp =>
      'JSON-Schema, das die Schrittausgabe erfüllen muss';

  @override
  String get nodeConfigBackupRetentionDays =>
      'Sicherungen löschen, die älter sind als (Tage)';

  @override
  String get nodeConfigBackupRetentionDaysHelp =>
      'Nur Sicherungen dieses Arbeitsbereichs werden gelöscht. Gib eine positive Anzahl an Tagen ein.';

  @override
  String get diffLineDisplay => 'Lange Zeilen in Diffs';

  @override
  String get diffLineDisplayDescription =>
      'Lange Zeilen umbrechen oder horizontal scrollen';

  @override
  String get diffLineWrap => 'Umbrechen';

  @override
  String get diffLineScroll => 'Horizontal scrollen';

  @override
  String get actions => 'Aktionen';

  @override
  String get activate => 'Aktivieren';

  @override
  String get activity => 'Aktivität';

  @override
  String get activitySearchHint => 'Aktivität durchsuchen';

  @override
  String get activityNoMatches => 'Keine Aktivität entspricht deinen Filtern';

  @override
  String activityPageRange(int start, int end, int total) {
    return '$start–$end von $total';
  }

  @override
  String get activityPreviousPage => 'Vorherige Seite';

  @override
  String get activityNextPage => 'Nächste Seite';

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
  String get activitySavedWorkspaceLogo => 'Workspace-Logo gespeichert';

  @override
  String activityVerbCreated(String target) {
    return '$target erstellt';
  }

  @override
  String activityVerbUpdated(String target) {
    return '$target aktualisiert';
  }

  @override
  String activityVerbDeleted(String target) {
    return '$target gelöscht';
  }

  @override
  String activityVerbAdded(String target) {
    return '$target hinzugefügt';
  }

  @override
  String activityVerbRemoved(String target) {
    return '$target entfernt';
  }

  @override
  String activityVerbInvited(String target) {
    return '$target eingeladen';
  }

  @override
  String activityVerbChanged(String target) {
    return '$target geändert';
  }

  @override
  String activityVerbStarted(String target) {
    return '$target gestartet';
  }

  @override
  String activityVerbStopped(String target) {
    return '$target gestoppt';
  }

  @override
  String activityVerbWrote(String target) {
    return '$target geschrieben';
  }

  @override
  String get activityTargetAgent => 'Agent';

  @override
  String get activityTargetTicket => 'Ticket';

  @override
  String get activityTargetWorkspace => 'Workspace';

  @override
  String get activityTargetRepository => 'Repository';

  @override
  String get activityTargetMember => 'Mitglied';

  @override
  String get activityTargetInvite => 'Einladung';

  @override
  String get activityTargetSpace => 'Bereich';

  @override
  String get activityTargetMessage => 'Nachricht';

  @override
  String get activityTargetCache => 'Cache';

  @override
  String get activityTargetFile => 'Datei';

  @override
  String get activityTargetPipeline => 'Pipeline';

  @override
  String get activityTargetProvider => 'Provider';

  @override
  String get activityTargetModel => 'Modell';

  @override
  String get activityTargetSkill => 'Skill';

  @override
  String get activityTargetTodo => 'Aufgabe';

  @override
  String get activityTargetMeeting => 'Meeting';

  @override
  String get activityTargetProject => 'Projekt';

  @override
  String get activityTargetTeam => 'Team';

  @override
  String get activityTargetDevice => 'Gerät';

  @override
  String get activityTargetPreference => 'Einstellung';

  @override
  String get activityTargetBudget => 'Budget';

  @override
  String activityVerbApproved(String target) {
    return '$target genehmigt';
  }

  @override
  String activityVerbArchived(String target) {
    return '$target archiviert';
  }

  @override
  String activityVerbAssigned(String target) {
    return '$target zugewiesen';
  }

  @override
  String activityVerbBackedUp(String target) {
    return '$target gesichert';
  }

  @override
  String activityVerbCancelled(String target) {
    return '$target abgebrochen';
  }

  @override
  String activityVerbCleared(String target) {
    return '$target geleert';
  }

  @override
  String activityVerbClosed(String target) {
    return '$target geschlossen';
  }

  @override
  String activityVerbCommitted(String target) {
    return '$target committet';
  }

  @override
  String activityVerbCompacted(String target) {
    return '$target kompaktiert';
  }

  @override
  String activityVerbCompleted(String target) {
    return '$target abgeschlossen';
  }

  @override
  String activityVerbConnected(String target) {
    return '$target verbunden';
  }

  @override
  String activityVerbContinued(String target) {
    return '$target fortgesetzt';
  }

  @override
  String activityVerbDisconnected(String target) {
    return '$target getrennt';
  }

  @override
  String activityVerbDispatched(String target) {
    return '$target weitergeleitet';
  }

  @override
  String activityVerbDrained(String target) {
    return '$target entleert';
  }

  @override
  String activityVerbEnrolled(String target) {
    return '$target angemeldet';
  }

  @override
  String activityVerbEstimated(String target) {
    return '$target geschätzt';
  }

  @override
  String activityVerbImported(String target) {
    return '$target importiert';
  }

  @override
  String activityVerbInstalled(String target) {
    return '$target installiert';
  }

  @override
  String activityVerbKilled(String target) {
    return '$target beendet';
  }

  @override
  String activityVerbMarked(String target) {
    return '$target markiert';
  }

  @override
  String activityVerbMerged(String target) {
    return '$target gemergt';
  }

  @override
  String activityVerbOpened(String target) {
    return '$target geöffnet';
  }

  @override
  String activityVerbPaused(String target) {
    return '$target pausiert';
  }

  @override
  String activityVerbPolled(String target) {
    return '$target abgefragt';
  }

  @override
  String activityVerbPrepared(String target) {
    return '$target vorbereitet';
  }

  @override
  String activityVerbProcessed(String target) {
    return '$target verarbeitet';
  }

  @override
  String activityVerbPublished(String target) {
    return '$target veröffentlicht';
  }

  @override
  String activityVerbRefined(String target) {
    return '$target verfeinert';
  }

  @override
  String activityVerbRefreshed(String target) {
    return '$target neu geladen';
  }

  @override
  String activityVerbRegistered(String target) {
    return '$target registriert';
  }

  @override
  String activityVerbRenamed(String target) {
    return '$target umbenannt';
  }

  @override
  String activityVerbReordered(String target) {
    return '$target neu sortiert';
  }

  @override
  String activityVerbResponded(String target) {
    return 'Auf $target geantwortet';
  }

  @override
  String activityVerbRestored(String target) {
    return '$target wiederhergestellt';
  }

  @override
  String activityVerbResumed(String target) {
    return '$target wiederaufgenommen';
  }

  @override
  String activityVerbRetried(String target) {
    return '$target erneut versucht';
  }

  @override
  String activityVerbReverted(String target) {
    return '$target rückgängig gemacht';
  }

  @override
  String activityVerbReviewed(String target) {
    return '$target geprüft';
  }

  @override
  String activityVerbRan(String target) {
    return '$target ausgeführt';
  }

  @override
  String activityVerbSelected(String target) {
    return '$target ausgewählt';
  }

  @override
  String activityVerbSent(String target) {
    return '$target gesendet';
  }

  @override
  String activityVerbStaged(String target) {
    return '$target gestagt';
  }

  @override
  String activityVerbSteered(String target) {
    return '$target gesteuert';
  }

  @override
  String activityVerbSubmitted(String target) {
    return '$target eingereicht';
  }

  @override
  String activityVerbSynced(String target) {
    return '$target synchronisiert';
  }

  @override
  String activityVerbToggled(String target) {
    return '$target umgeschaltet';
  }

  @override
  String activityVerbUninstalled(String target) {
    return '$target deinstalliert';
  }

  @override
  String activityVerbUnstaged(String target) {
    return '$target aus dem Index entfernt';
  }

  @override
  String get activityTargetActionPolicy => 'Aktionsrichtlinie';

  @override
  String get activityTargetGoalRun => 'Goal-Run';

  @override
  String get activityTargetRunLog => 'Run-Log';

  @override
  String get activityTargetWorkingMemory => 'Arbeitsgedächtnis';

  @override
  String get activityTargetRoutingPolicy => 'Routing-Richtlinie';

  @override
  String get activityTargetAutonomy => 'Autonomie';

  @override
  String get activityTargetCalendar => 'Kalender';

  @override
  String get activityTargetChecker => 'Checker';

  @override
  String get activityTargetEditor => 'Editor';

  @override
  String get activityTargetConfirmation => 'Bestätigung';

  @override
  String get activityTargetTunnel => 'Tunnel';

  @override
  String get activityTargetConversation => 'Konversation';

  @override
  String get activityTargetCredentials => 'Zugangsdaten';

  @override
  String get activityTargetDictation => 'Diktat';

  @override
  String get activityTargetAgentRun => 'Agent-Run';

  @override
  String get activityTargetEvalSuite => 'Eval-Suite';

  @override
  String get activityTargetWorker => 'Worker';

  @override
  String get activityTargetWorktree => 'Worktree';

  @override
  String get activityTargetMcpServer => 'MCP-Server';

  @override
  String get activityTargetMemoryAccessGrant => 'Speicherzugriffsberechtigung';

  @override
  String get activityTargetMemoryDomain => 'Speicherdomäne';

  @override
  String get activityTargetMemoryFact => 'Speicherfakt';

  @override
  String get activityTargetMemoryPolicy => 'Speicherrichtlinie';

  @override
  String get activityTargetFeed => 'Feed';

  @override
  String get activityTargetNote => 'Notiz';

  @override
  String get activityTargetPipelineRun => 'Pipeline-Run';

  @override
  String get activityTargetPipelineTrigger => 'Pipeline-Trigger';

  @override
  String get activityTargetPlan => 'Plan';

  @override
  String get activityTargetPullRequest => 'Pull Request';

  @override
  String get activityTargetReview => 'Review';

  @override
  String get activityTargetProcess => 'Prozess';

  @override
  String get activityTargetProviderPolicy => 'Provider-Richtlinie';

  @override
  String get activityTargetReaction => 'Reaktion';

  @override
  String get activityTargetReviewSpace => 'Review-Bereich';

  @override
  String get activityTargetReviewStudio => 'Review-Studio';

  @override
  String get activityTargetServerData => 'Serverdaten';

  @override
  String get activityTargetSoundscape => 'Klanglandschaft';

  @override
  String get activityTargetSession => 'Session';

  @override
  String get activityTargetTerminal => 'Terminal';

  @override
  String get activityTargetTicketLink => 'Ticket-Verknüpfung';

  @override
  String get activityTargetTicketSync => 'Ticket-Sync';

  @override
  String get activityTargetProfile => 'Profil';

  @override
  String get activityTargetVoiceProfile => 'Stimmprofil';

  @override
  String get activityTargetWeather => 'Wettervorhersage';

  @override
  String get activityTargetWorkProduct => 'Arbeitsergebnis';

  @override
  String get activityChangedMemberRole => 'Rolle eines Mitglieds geändert';

  @override
  String get activityChangedMemberRepoAccess =>
      'Repository-Zugriff eines Mitglieds geändert';

  @override
  String get activityRefreshedWeather => 'Wettervorhersage neu geladen';

  @override
  String get activitySetWeatherLocation => 'Wetterstandort festgelegt';

  @override
  String get activityClearedWeatherLocation => 'Wetterstandort gelöscht';

  @override
  String get activityMarkedAllArticlesRead =>
      'Alle Artikel als gelesen markiert';

  @override
  String get activityMarkedArticleRead => 'Artikel als gelesen markiert';

  @override
  String get activityUpdatedSavedArticle =>
      'Gespeicherten Artikel aktualisiert';

  @override
  String get activityTookOverSession => 'Session übernommen';

  @override
  String get activityHandedBackSession => 'Session zurückgegeben';

  @override
  String get activityCommittedAndPushed => 'Committet und gepusht';

  @override
  String get activityBackedUpServer => 'Serverdaten gesichert';

  @override
  String get activityRespondedToInvitation =>
      'Auf die Termineinladung geantwortet';

  @override
  String get activityDisconnectedCalendar => 'Kalender getrennt';

  @override
  String get activityMarkedFileViewed => 'Datei als angesehen markiert';

  @override
  String get activityRespondedToApproval =>
      'Auf eine Genehmigungsanfrage geantwortet';

  @override
  String get activityChangedTunnel => 'Tunnel-Einstellung geändert';

  @override
  String get activitySentMessageToAgent => 'Nachricht an den Agenten gesendet';

  @override
  String get activityOpenedReviewSpace => 'Review-Bereich geöffnet';

  @override
  String get activityOpenedStandingConversation =>
      'Hat die feste Unterhaltung geöffnet';

  @override
  String get activityStartedRecording => 'Aufnahme gestartet';

  @override
  String get activityStoppedRecording => 'Aufnahme gestoppt';

  @override
  String get activityToggledMcpServer => 'MCP-Server umgeschaltet';

  @override
  String get activitySavedApiKey => 'API-Schlüssel gespeichert';

  @override
  String get activityRemovedProviderCredential =>
      'Provider-Zugangsdaten entfernt';

  @override
  String get activityUpdatedLinkedRepos =>
      'Verknüpfte Repositories aktualisiert';

  @override
  String get activityUnlinkedRepo => 'Repository-Verknüpfung aufgehoben';

  @override
  String get activityUpdatedActionItem => 'Aktionspunkt aktualisiert';

  @override
  String get activityAdoptedFirstModelPick =>
      'Ein Modell gewählt, das zum Workspace-Standard wurde';

  @override
  String adRulesCount(int count) {
    return '$count Werberegeln';
  }

  @override
  String get adapter => 'Adapter';

  @override
  String get adapters => 'Adapter';

  @override
  String get adaptersAutoDetected =>
      'Automatisch erkannte Agent-Runner auf diesem Computer. Installiere fehlende CLI-Tools, um zusätzliche Runner zu aktivieren.';

  @override
  String get add => 'Hinzufügen';

  @override
  String get addAComment => 'Einen Kommentar hinzufügen';

  @override
  String get addAReaction => 'Eine Reaktion hinzufügen';

  @override
  String get addASuggestion => 'Einen Vorschlag hinzufügen';

  @override
  String get addEmoji => 'Emoji hinzufügen';

  @override
  String get addFeed => 'Feed hinzufügen';

  @override
  String get addressBarHint => 'URL eingeben';

  @override
  String get addFromFile => 'Aus Datei hinzufügen';

  @override
  String get addGif => 'GIF hinzufügen';

  @override
  String get addLocalCheckoutDescription =>
      'Füge einen lokalen Checkout hinzu, um ihn aus diesem Arbeitsbereich zu steuern.';

  @override
  String get addRepository => 'Repository hinzufügen';

  @override
  String addSelectedRepositories(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Repositories hinzufügen',
      one: 'Repository hinzufügen',
    );
    return '$_temp0';
  }

  @override
  String get addRepoBrowseIntro =>
      'Durchsuche die Ordner auf dem Rechner, der den Server ausführt, und wähle die zu registrierenden Git-Checkouts aus.';

  @override
  String get selectThisFolder => 'Diesen Ordner auswählen';

  @override
  String get deselectThisFolder => 'Auswahl dieses Ordners aufheben';

  @override
  String get goUp => 'Nach oben';

  @override
  String get noSubfoldersHere => 'Keine Unterordner hier';

  @override
  String get notAGitRepository => 'Dieser Ordner ist kein Git-Repository.';

  @override
  String get addToken => 'Token hinzufügen';

  @override
  String get addWorkspace => 'Arbeitsbereich hinzufügen';

  @override
  String get addWorkspaceEllipsis => 'Arbeitsbereich hinzufügen…';

  @override
  String get added => 'Hinzugefügt';

  @override
  String get addingEllipsis => 'Hinzufügen…';

  @override
  String get agent => 'Agent';

  @override
  String conversationCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Konversationen',
      one: '1 Konversation',
    );
    return '$_temp0';
  }

  @override
  String conversationChildrenRunning(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count arbeiten',
      one: '1 arbeitet',
    );
    return '$_temp0';
  }

  @override
  String get conversationShowChildren => 'Unterkonversationen anzeigen';

  @override
  String get conversationHideChildren => 'Unterkonversationen ausblenden';

  @override
  String conversationTreeMenu(String title) {
    return 'Optionen für $title';
  }

  @override
  String childConversationOpenParent(String parent) {
    return '$parent öffnen';
  }

  @override
  String get childConversationParent => 'Übergeordnete Konversation';

  @override
  String get childConversationClose => 'Schließen';

  @override
  String get childConversationTask => 'Aufgabe';

  @override
  String get agentName => 'Agentname';

  @override
  String get agents => 'Agenten';

  @override
  String get usersMentionSection => 'Personen';

  @override
  String get ticketsMentionSection => 'Tickets';

  @override
  String get pullRequestsMentionSection => 'Pull Requests';

  @override
  String get meetingsMentionSection => 'Besprechungen';

  @override
  String get entityRefTicketFallback => 'Ticket';

  @override
  String get entityRefPrFallback => 'Pull Request';

  @override
  String get entityRefMeetingFallback => 'Besprechung';

  @override
  String get aiReview => 'KI-Review';

  @override
  String get all => 'Alle';

  @override
  String get allCommits => 'Alle Commits';

  @override
  String get allSources => 'Alle Quellen';

  @override
  String get allow => 'Erlauben';

  @override
  String get apiKeys => 'API-Schlüssel';

  @override
  String get appFont => 'App-Schriftart';

  @override
  String get appLogLevelDebugDescription =>
      'Fügt detaillierte Traces hinzu - für Entwicklung.';

  @override
  String get appLogLevelDebugLabel => 'Debug';

  @override
  String get appLogLevelErrorDescription =>
      'Nur Fehler und unerwartete Ausnahmen.';

  @override
  String get appLogLevelErrorLabel => 'Fehler';

  @override
  String get appLogLevelInfoDescription =>
      'Fügt Lebenszyklus- und Statusmeldungen hinzu.';

  @override
  String get appLogLevelInfoLabel => 'Info';

  @override
  String get appLogLevelNoneDescription => 'Keine Konsolenausgabe.';

  @override
  String get appLogLevelNoneLabel => 'Keine';

  @override
  String get appLogLevelVerboseDescription =>
      'Alles. Extrem verbose - nur zum Debuggen verwenden.';

  @override
  String get appLogLevelVerboseLabel => 'Verbose';

  @override
  String get appLogLevelWarningDescription =>
      'Fügt Warnungen und behebbare Probleme hinzu.';

  @override
  String get appLogLevelWarningLabel => 'Warnung';

  @override
  String get appearanceLanguage => 'Erscheinungsbild & Sprache';

  @override
  String get apply => 'Anwenden';

  @override
  String get approve => 'Genehmigen';

  @override
  String get quickApprovePullRequest => 'Diesen Pull Request genehmigen';

  @override
  String get githubBotAccount => 'Bot';

  @override
  String get agentApprovalRequired => 'Genehmigung erforderlich';

  @override
  String agentApprovalsMoreWaiting(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count weitere warten',
      one: '1 weitere wartet',
    );
    return '$_temp0';
  }

  @override
  String get approved => 'Genehmigt';

  @override
  String get articleNoun => 'Artikel';

  @override
  String get articlesSubscribed => 'Artikel aus deinen abonnierten Feeds.';

  @override
  String get askAi => 'Ask AI';

  @override
  String get askAiReviewDescription => 'KI bitten, diesen PR zu reviewen';

  @override
  String get assignees => 'Zugewiesene';

  @override
  String get attachImage => 'Bild anhängen';

  @override
  String get audioInput => 'Audioeingabe';

  @override
  String get audioOutput => 'Audioausgabe';

  @override
  String get authenticationToken => 'Authentifizierungstoken';

  @override
  String get autoRecommended => 'Auto (empfohlen)';

  @override
  String get available => 'Verfügbar';

  @override
  String get back => 'Zurück';

  @override
  String get backLabel => 'Zurück';

  @override
  String get backend => 'Backend';

  @override
  String get blockAdsTrackers => 'Werbung, Tracker & Cookie-Banner blockieren';

  @override
  String get blocking => 'Blockiert';

  @override
  String get bookmarkLabel => 'Lesezeichen';

  @override
  String get briefDescription => 'Kurze Beschreibung';

  @override
  String get bugLabel => 'Bug';

  @override
  String get bundledDefaultsNeverUpdated => 'Vorinstalliert - nie aktualisiert';

  @override
  String get cancel => 'Abbrechen';

  @override
  String get cancelEdit => 'Bearbeitung abbrechen';

  @override
  String get categoryNavigation => 'Navigation';

  @override
  String get change => 'Ändern';

  @override
  String get changesRequested => 'Änderungen angefordert';

  @override
  String get spacesMentionSection => 'Bereiche';

  @override
  String get checkForUpdates => 'Nach Updates suchen';

  @override
  String get checking => 'Überprüfung';

  @override
  String get checkingEllipsis => 'Überprüfung…';

  @override
  String get chooseAppFont => 'App-Schriftart wählen';

  @override
  String get chooseCodeFont => 'Code-Schriftart wählen';

  @override
  String get clear => 'Löschen';

  @override
  String get clickToRetry => 'Klicken, um erneut zu versuchen';

  @override
  String get close => 'Schließen';

  @override
  String get closeEsc => 'Schließen (Esc)';

  @override
  String get closeReader => 'Leser schließen';

  @override
  String get closed => 'Geschlossen';

  @override
  String get codeFont => 'Code-Schriftart';

  @override
  String get codeFontLigatures => 'Ligaturen der Code-Schriftart';

  @override
  String get codeFontLigaturesDescription =>
      'Programmier-Ligaturen (=>, !=, ->) als kombinierte Glyphen in Code und Diffs darstellen';

  @override
  String get markdownTabSize => 'Tab-Größe';

  @override
  String get markdownTabSizeDescription =>
      'Leerzeichen, um die die Tab-Taste beim Schreiben von Markdown einrückt';

  @override
  String get collapse => 'Einklappen';

  @override
  String get commandPalette => 'Befehlspalette';

  @override
  String get commandPaletteOrgMembers => 'Organization members';

  @override
  String get commandPaletteBrowseTeam => 'Browse team';

  @override
  String get commandPaletteBrowseTeamDesc => 'View all organization members';

  @override
  String get compactDone =>
      'Unterhaltung verdichtet. Der ältere Verlauf wurde zusammengefasst.';

  @override
  String get compactNothing =>
      'Noch nichts zu verdichten. Die Unterhaltung ist noch kurz.';

  @override
  String get compactBusy =>
      'Ein Agent arbeitet noch. Verdichte, wenn der Zug abgeschlossen ist.';

  @override
  String get compactUnavailable =>
      'Verdichten ist auf diesem Server nicht verfügbar.';

  @override
  String get commandsMentionSection => 'Befehle';

  @override
  String get comment => 'Kommentar';

  @override
  String get commentOnThisFile => 'Diese Datei kommentieren';

  @override
  String get commented => 'Kommentiert';

  @override
  String get commits => 'Commits';

  @override
  String commitsShowingLatest(int loaded, int total) {
    return 'Zeige die letzten $loaded von $total Commits';
  }

  @override
  String get prCloneProgressCloningTitle => 'Repository wird geklont';

  @override
  String prCloneProgressCloningSubtitle(int fileCount) {
    return 'Dieser PR ändert $fileCount Dateien und überschreitet das API-Limit von GitHub. Das Repository wird lokal geklont…';
  }

  @override
  String get prCloneProgressCloningSubtitleNoCount =>
      'Dieser PR überschreitet das Datei-Limit der GitHub-API. Das Repository wird lokal geklont…';

  @override
  String get prCloneProgressFetchingTitle => 'Refs werden abgerufen';

  @override
  String get prCloneProgressFetchingSubtitle =>
      'Basis-Branch und PR-Ref werden abgerufen…';

  @override
  String get prCloneProgressComputingTitle => 'Diff wird berechnet';

  @override
  String get prCloneProgressComputingSubtitle =>
      'git diff wird lokal ausgeführt…';

  @override
  String get prCloneProgressErrorTitle => 'Diff konnte nicht geladen werden';

  @override
  String get prCloneProgressErrorSubtitle =>
      'Beim Klonen oder Berechnen des Diffs ist ein Fehler aufgetreten.';

  @override
  String prCloneProgressElapsed(String elapsed) {
    return 'Läuft noch… $elapsed vergangen';
  }

  @override
  String confidenceLabel(int percent) {
    return 'Konfidenz: $percent%';
  }

  @override
  String get configuredLabel => 'Konfiguriert.';

  @override
  String get confirmedBy => 'Bestätigt von';

  @override
  String get consensus => 'Konsens';

  @override
  String get contentHint => 'Was gespeichert werden soll';

  @override
  String get contentLabel => 'Inhalt';

  @override
  String get contentMarkdown => 'Inhalt (Markdown)';

  @override
  String get continueLabel => 'Weiter';

  @override
  String get conversationMode => 'Modus';

  @override
  String cookieRulesCount(int count) {
    return '$count Cookie-Regeln';
  }

  @override
  String typeToConfirmPrompt(String value) {
    return 'Gib zur Bestätigung $value ein.';
  }

  @override
  String get copied => 'Kopiert!';

  @override
  String get copy => 'Kopieren';

  @override
  String get copyAddress => 'Adresse kopieren';

  @override
  String get copyBaseBranchTooltip => 'Namen des Ziel-Branch kopieren';

  @override
  String get copyHeadBranchTooltip => 'Namen des Quell-Branch kopieren';

  @override
  String couldNotListDevices(String error) {
    return 'Geräte konnten nicht aufgelistet werden: $error';
  }

  @override
  String get create => 'Erstellen';

  @override
  String get createOrSelectWorkspace =>
      'Erstelle oder wähle einen Arbeitsbereich, bevor du Repositorys hinzufügst.';

  @override
  String get createPullRequest => 'Pull Request erstellen';

  @override
  String get createdByMe => 'Von mir erstellt';

  @override
  String get currentParticipants => 'Aktuelle Teilnehmer';

  @override
  String daysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'vor $count Tagen',
      one: 'vor 1 Tag',
    );
    return '$_temp0';
  }

  @override
  String get deactivate => 'Deaktivieren';

  @override
  String get delete => 'Löschen';

  @override
  String get deleteSpace => 'Bereich löschen';

  @override
  String deleteConfirmName(String name) {
    return '\"$name\" löschen?';
  }

  @override
  String get deleteFact => 'Fakt löschen';

  @override
  String get deleteFeedBody =>
      'Dies entfernt den Feed und alle seine zwischengespeicherten Artikel. Lesezeichen von Artikeln dieses Feeds werden ebenfalls entfernt.';

  @override
  String deleteFeedConfirm(String name) {
    return '\"$name\" löschen?';
  }

  @override
  String get deletePolicy => 'Richtlinie löschen';

  @override
  String get deletePolicyConfirm =>
      'Diese Richtlinie löschen? Dies kann nicht rückgängig gemacht werden.';

  @override
  String deleteTopicConfirm(String topic) {
    return '\"$topic\" löschen? Dies kann nicht rückgängig gemacht werden.';
  }

  @override
  String get deleteWorkspace => 'Arbeitsbereich löschen';

  @override
  String get deny => 'Verweigern';

  @override
  String get detailsLabel => 'Details';

  @override
  String get descriptionLabel => 'Beschreibung';

  @override
  String detectedBackend(String label) {
    return 'Erkannt: $label';
  }

  @override
  String get detectedRunners => 'Erkannte Runner';

  @override
  String get detectingInputDevices => 'Eingabegeräte werden erkannt…';

  @override
  String detectionFailed(String error) {
    return 'Erkennung fehlgeschlagen: $error';
  }

  @override
  String get disabled => 'Deaktiviert';

  @override
  String get discover => 'Entdecken';

  @override
  String get dismissed => 'Verworfen';

  @override
  String get domainHint => 'z.B. api-performance';

  @override
  String get domainLabel => 'Domäne';

  @override
  String get download => 'Herunterladen';

  @override
  String get downloadingLabel => 'Lade herunter';

  @override
  String downloadingModel(int pct) {
    return 'Modell wird heruntergeladen… $pct%';
  }

  @override
  String get draft => 'Entwurf';

  @override
  String get draftLabel => 'Entwurf';

  @override
  String get edit => 'Bearbeiten';

  @override
  String get edited => 'bearbeitet';

  @override
  String get editMessage => 'Nachricht bearbeiten';

  @override
  String get revertToThere => 'Dorthin zurücksetzen';

  @override
  String get sendAsNewMessage => 'Als neue Nachricht senden';

  @override
  String get editMessageChoiceBody =>
      'Zurücksetzen blendet die Nachrichten danach aus und setzt die Dateien des Agenten zurück. Das lässt sich rückgängig machen. Als neue Nachricht senden lässt die Unterhaltung unverändert.';

  @override
  String get deleteMessage => 'Nachricht löschen';

  @override
  String get deleteMessageConfirm =>
      'Diese Nachricht löschen? Das kann nicht rückgängig gemacht werden.';

  @override
  String get messageDeleted => 'Nachricht gelöscht';

  @override
  String get searchInConversation => 'In Unterhaltung suchen';

  @override
  String get searchMessagesHint => 'Nachrichten durchsuchen…';

  @override
  String get noMessagesFound => 'Keine Nachrichten gefunden';

  @override
  String get editFact => 'Fakt bearbeiten';

  @override
  String get editPolicy => 'Richtlinie bearbeiten';

  @override
  String get editSuggestedCodeHint => 'Vorgeschlagenen Code bearbeiten…';

  @override
  String get editSuggestion => 'Vorschlag bearbeiten';

  @override
  String get egArchitect => 'z.B. Architekt';

  @override
  String get egControlCenter => 'z.B. control-center';

  @override
  String get egPlatform => 'z.B. Platform';

  @override
  String get egSamuelAlev => 'z.B. SamuelAlev';

  @override
  String get egTheVerge => 'z.B. The Verge';

  @override
  String embeddingInstallFailed(String error) {
    return 'Installation fehlgeschlagen: $error';
  }

  @override
  String get embeddingInstalled =>
      'Lokales Embedding-Modell installiert. Hybride Suche ist aktiviert.';

  @override
  String get embeddingModel => 'Embedding-Modell (ONNX)';

  @override
  String get embeddingNotInstalled =>
      'Nicht installiert. Suche greift auf reine Schlüsselwortsuche zurück, bis aktiviert.';

  @override
  String get embeddingRedownloadBody =>
      'Die vorhandenen Modelldateien werden gelöscht und erneut heruntergeladen. Die semantische Suche steht bis zum Abschluss des Downloads nicht zur Verfügung.';

  @override
  String get embeddingRemoveBody =>
      'Die semantische Suche wird deaktiviert, bis du sie neu installierst. Du kannst sie jederzeit wieder installieren.';

  @override
  String get speakerDiarization => 'Sprecher-Diarisierung';

  @override
  String get diarizationModel => 'Diarisierungsmodell';

  @override
  String get diarizationInstalled =>
      'Installiert — benennt einzelne Sprecher in Meeting-Transkripten';

  @override
  String get diarizationNotInstalled =>
      'Nicht installiert — Meeting-Sprecher werden nicht getrennt';

  @override
  String diarizationInstallFailed(String error) {
    return 'Installation fehlgeschlagen: $error';
  }

  @override
  String get redownloadDiarizationModel =>
      'Diarisierungsmodell erneut herunterladen';

  @override
  String get diarizationRedownloadBody =>
      'Dadurch werden die aktuellen Diarisierungsmodelle entfernt und erneut heruntergeladen.';

  @override
  String get removeDiarizationModel => 'Diarisierungsmodell entfernen';

  @override
  String get diarizationRemoveBody =>
      'Dadurch werden die Diarisierungsmodelle auf dem Gerät gelöscht. Bereits erstellte Meeting-Transkripte sind nicht betroffen.';

  @override
  String get enableNotifications => 'Benachrichtigungen aktivieren';

  @override
  String get enableSandboxing => 'Sandboxing aktivieren';

  @override
  String get enabled => 'Aktiviert';

  @override
  String errorWithDetail(String error) {
    return 'Fehler: $error';
  }

  @override
  String get expand => 'Ausklappen';

  @override
  String extractingModel(int pct) {
    return 'Modell wird extrahiert… $pct%';
  }

  @override
  String get fact => 'Fakt';

  @override
  String factCount(int count) {
    return '$count Fakt';
  }

  @override
  String factCountPlural(int count) {
    return '$count Fakten';
  }

  @override
  String get facts => 'Fakten';

  @override
  String factsPoliciesCount(int factCount, int policyCount) {
    return '$factCount Fakten · $policyCount Richtlinien';
  }

  @override
  String get failed => 'Fehlgeschlagen';

  @override
  String get failedToLoad => 'Laden fehlgeschlagen';

  @override
  String failedToLoadFeeds(String error) {
    return 'Feeds konnten nicht geladen werden: $error';
  }

  @override
  String get failedToLoadGifs => 'GIFs konnten nicht geladen werden';

  @override
  String failedToLoadLogs(String error) {
    return 'Protokolle konnten nicht geladen werden: $error';
  }

  @override
  String get failedToLoadRepos => 'Repositorys konnten nicht geladen werden';

  @override
  String get failedToLoadWorkspaces =>
      'Arbeitsbereiche konnten nicht geladen werden';

  @override
  String failedToStartAiReview(String error) {
    return 'KI-Review konnte nicht gestartet werden: $error';
  }

  @override
  String get failedToStartMicTest =>
      'Mikrofontest konnte nicht gestartet werden.';

  @override
  String failedToSubmitReview(String error) {
    return 'Review konnte nicht gesendet werden: $error';
  }

  @override
  String failedToUpload(String name, String error) {
    return 'Upload von $name fehlgeschlagen: $error';
  }

  @override
  String failedWithError(String error) {
    return 'Fehlgeschlagen: $error';
  }

  @override
  String get failure => 'Fehlgeschlagen';

  @override
  String get feedAlreadyExists => 'Ein Feed mit dieser URL existiert bereits.';

  @override
  String get feedUrlExample => 'z.B. https://example.com/feed.xml';

  @override
  String get feedUrlLabel => 'Feed-URL';

  @override
  String feedsCount(int count) {
    return 'Feeds ($count)';
  }

  @override
  String get filesChanged => 'Dateien geändert';

  @override
  String filesCount(int count) {
    return '$count Datei(en)';
  }

  @override
  String get filesMentionSection => 'Dateien';

  @override
  String get filterFilesHint => 'Dateien filtern…';

  @override
  String get filterLists => 'Filterlisten';

  @override
  String get filterSkillsPlaceholder => 'Fähigkeiten filtern…';

  @override
  String get finish => 'Abschließen';

  @override
  String get fix => 'Korrektur';

  @override
  String get forward => 'Weiterleiten';

  @override
  String get general => 'Allgemein';

  @override
  String get githubLink => 'GitHub-Link';

  @override
  String get claudeStatusFetchFailed =>
      'status.claude.com konnte nicht erreicht werden';

  @override
  String get claudeStatusOpenInBrowser => 'status.claude.com öffnen';

  @override
  String get githubStatusFetchFailed =>
      'githubstatus.com konnte nicht erreicht werden';

  @override
  String get githubDegradedTitle => 'GitHub meldet Probleme';

  @override
  String githubDegradedStatusLine(String status) {
    return 'GitHub-Status: $status.';
  }

  @override
  String githubDegradedBody(String status) {
    return 'GitHub-Status: $status. Pull-Request-Daten können veraltet oder unvollständig sein, bis sich das erholt.';
  }

  @override
  String get githubStatusOpenInBrowser => 'githubstatus.com öffnen';

  @override
  String get githubStatusRefresh => 'Aktualisieren';

  @override
  String githubStatusUpdated(String time) {
    return 'Aktualisiert $time';
  }

  @override
  String get kimiStatusFetchFailed =>
      'status.moonshot.cn konnte nicht erreicht werden';

  @override
  String get kimiStatusOpenInBrowser => 'status.moonshot.cn öffnen';

  @override
  String get openaiStatusFetchFailed =>
      'status.openai.com konnte nicht erreicht werden';

  @override
  String get openaiStatusOpenInBrowser => 'status.openai.com öffnen';

  @override
  String get serviceStatusMaintenance => 'Wartung';

  @override
  String get serviceStatusMajorIssues => 'Größere Probleme';

  @override
  String get serviceStatusMinorIssues => 'Kleinere Probleme';

  @override
  String get serviceStatusOperational => 'Betriebsbereit';

  @override
  String get serviceStatusOutage => 'Ausfall';

  @override
  String serviceStatusOverflowCount(int count) {
    return '$count+';
  }

  @override
  String get serviceStatusTitle => 'Dienststatus';

  @override
  String get serviceStatusUnknown => 'Unbekannt';

  @override
  String lastChecked(String time) {
    return 'Geprüft $time';
  }

  @override
  String get lastCheckedRecently => 'Kürzlich geprüft';

  @override
  String get giveYourWorkAHome => 'Gib deiner Arbeit ein Zuhause.';

  @override
  String get goBack => 'Zurückgehen';

  @override
  String get goForward => 'Vorwärtsgehen';

  @override
  String get googleFonts => 'Google Fonts';

  @override
  String get high => 'Hoch';

  @override
  String hoursAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'vor $count Stunden',
      one: 'vor 1 Stunde',
    );
    return '$_temp0';
  }

  @override
  String get sidebarAgeNow => 'jetzt';

  @override
  String sidebarAgeMinutes(int count) {
    return '$count Min.';
  }

  @override
  String sidebarAgeHours(int count) {
    return '$count Std.';
  }

  @override
  String sidebarAgeDays(int count) {
    return '$count T';
  }

  @override
  String sidebarAgeMonths(int count) {
    return '$count Mon.';
  }

  @override
  String sidebarAgeYears(int count) {
    return '$count J';
  }

  @override
  String get images => 'Bilder';

  @override
  String get inactive => 'Inaktiv';

  @override
  String get install => 'Installieren';

  @override
  String installedVersion(String version) {
    return 'Installiert $version';
  }

  @override
  String get invite => 'Einladen';

  @override
  String get isolateAgentExecution => 'Agentenausführung isolieren.';

  @override
  String get justNow => 'gerade eben';

  @override
  String get keepSandboxing => 'Sandboxing beibehalten';

  @override
  String get keybindingAddRepository => 'Repository hinzufügen';

  @override
  String get keybindingCommandPalette => 'Befehlspalette';

  @override
  String get keybindingFocusSearch => 'Suche fokussieren';

  @override
  String get keybindingNewWorkspace => 'Neuer Arbeitsbereich';

  @override
  String get keybindingNextArticle => 'Nächster Artikel';

  @override
  String get keybindingNextSpace => 'Nächster Bereich';

  @override
  String get keybindingNextWorkspace => 'Nächster Arbeitsbereich';

  @override
  String get keybindingOpenArticle => 'Artikel öffnen';

  @override
  String get keybindingOpenPr => 'PR öffnen';

  @override
  String get keybindingOpenSettings => 'Einstellungen öffnen';

  @override
  String get keybindingOpenWorkspace => 'Arbeitsbereich öffnen';

  @override
  String get keybindingPreviousArticle => 'Vorheriger Artikel';

  @override
  String get keybindingPreviousSpace => 'Vorheriger Bereich';

  @override
  String get keybindingPreviousWorkspace => 'Vorheriger Arbeitsbereich';

  @override
  String get keybindingRefresh => 'Aktualisieren';

  @override
  String get keybindingSendMessage => 'Nachricht senden';

  @override
  String get keybindingToggleBookmark => 'Bookmark umschalten';

  @override
  String get keybindingToggleTheme => 'Theme umschalten';

  @override
  String get keybindingToggleWorkspaceSwitcher =>
      'Arbeitsbereich-Umschalter umschalten';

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
  String get killRunning => 'Laufenden beenden';

  @override
  String get languageSystem => 'System';

  @override
  String get leaveACommentEllipsis => 'Kommentar hinterlassen…';

  @override
  String get legendLabel => 'Legende';

  @override
  String get lessLabel => 'Weniger';

  @override
  String get letsPluginTools => 'Lass uns deine Tools einbinden.';

  @override
  String get level => 'Stufe';

  @override
  String get loadingModels => 'Modelle laden…';

  @override
  String get logLevel => 'Log-Level';

  @override
  String get logs => 'Protokolle';

  @override
  String get low => 'Niedrig';

  @override
  String get maintenance => 'Wartung';

  @override
  String get manageParticipants => 'Teilnehmer verwalten';

  @override
  String get manageWorkspaces => 'Arbeitsbereiche verwalten';

  @override
  String get reorderWorkspace => 'Arbeitsbereich neu anordnen';

  @override
  String get matchOsAppearance =>
      'An das Betriebssystem anpassen oder einen festen Modus wählen.';

  @override
  String get mcpNotAvailableOnServer =>
      'Die MCP-Serversteuerung ist auf dem verbundenen Server nicht verfügbar.';

  @override
  String get modelManagedOnServer =>
      'Dieses Modell läuft auf dem Server-Host und wird dort verwaltet.';

  @override
  String get mcpServer => 'MCP-Server';

  @override
  String get medium => 'Mittel';

  @override
  String get memoryDataHint =>
      'Fakten und Richtlinien erscheinen hier, während Agenten arbeiten.';

  @override
  String get merge => 'Merge';

  @override
  String get merged => 'Zusammengeführt';

  @override
  String get messagePlaceholder =>
      'Nachricht… (@ für Erwähnung, / für Befehle)';

  @override
  String get runSettingsDialogTitle => 'Modell und Aufwand';

  @override
  String get runSettingsSearchHint => 'Modelle suchen';

  @override
  String get runSettingsUseDefault => 'Standard des Workspace verwenden';

  @override
  String get runSettingsNoDefault =>
      'Für den Workspace ist kein Standard festgelegt';

  @override
  String get runSettingsNoModels =>
      'Keine Modelle verfügbar. Verbinden Sie in den Einstellungen einen Anbieter.';

  @override
  String get runSettingsEffort => 'Aufwand';

  @override
  String runSettingsEffortSemantics(String model) {
    return 'Aufwand für $model';
  }

  @override
  String runSettingsModelRowSemantics(String model, String lane) {
    return '$model, $lane';
  }

  @override
  String get runSettingsChoose => 'Modell auswählen';

  @override
  String get composerProviderSignInChip => 'Bei einem Anbieter anmelden';

  @override
  String get composerProviderMissingChip => 'Kein Modell verfügbar';

  @override
  String get composerProviderNoticeOwner =>
      'In diesem Workspace kann noch kein Modell ausgeführt werden. Melde dich bei einem Modellanbieter an, um mit einem Agenten zu chatten.';

  @override
  String get composerProviderNoticeMember =>
      'In diesem Workspace kann noch kein Modell ausgeführt werden. Bitte den Server-Eigentümer, sich bei einem Modellanbieter anzumelden, damit du mit einem Agenten chatten kannst.';

  @override
  String get composerProviderNoticeAction => 'Anbieter öffnen';

  @override
  String get composerProviderSendBlocked =>
      'In diesem Workspace kann kein Modell ausgeführt werden';

  @override
  String get composerModelsUnknownNotice =>
      'Die Liste der Modelle, die dieser Workspace ausführen kann, konnte nicht gelesen werden. Du kannst trotzdem eine Nachricht senden.';

  @override
  String get composerProviderCheckAgain => 'Erneut prüfen';

  @override
  String get runSettingsModelsUnreadable =>
      'Die Modellanbieter konnten gerade nicht gelesen werden, daher lässt sich kein Modell auflisten. Versuch es erneut.';

  @override
  String runSettingsLanesUnread(String lanes) {
    return 'Modelle von $lanes konnten nicht gelesen werden.';
  }

  @override
  String runSettingsChipSemantics(String model) {
    return 'Modell: $model. Modell und Aufwand ändern';
  }

  @override
  String runSettingsChipSemanticsEffort(String model, String effort) {
    return 'Modell: $model, Aufwand: $effort. Modell und Aufwand ändern';
  }

  @override
  String runSettingsDefaultTooltip(String label) {
    return '$label (Standard des Workspace)';
  }

  @override
  String get refusalConversationArchived =>
      'Diese Konversation ist archiviert. Hebe die Archivierung auf, um ihren Agenten erneut zu starten.';

  @override
  String get refusalSpaceArchived =>
      'Dieser Bereich ist archiviert. Stell ihn wieder her, um seine Agenten erneut zu starten.';

  @override
  String get runSettingsBecameWorkspaceDefault =>
      'Dieses Modell ist jetzt der Workspace-Standard. Ändere es unter Einstellungen → Arbeitsbereich → Modelle.';

  @override
  String get childStateHeld => 'Zurückgehalten';

  @override
  String get childStateWaiting => 'Wartet';

  @override
  String get runSettingsMissing =>
      'Wählen Sie zuerst ein Modell für diese Konversation';

  @override
  String get refusalAgentDepthExceeded =>
      'Eine Unterkonversation auf dieser Ebene kann keine weitere starten.';

  @override
  String get refusalAgentRosterFull =>
      'Diese Konversation hat so viele Unterkonversationen, wie sie aufnehmen kann. Schließe zuerst eine.';

  @override
  String get refusalAgentMessageTooLong =>
      'Diese Nachricht ist zu lang, um sie an einen Agenten zu senden.';

  @override
  String get refusalAgentRateLimited =>
      'Zu viele Nachrichten an diesen Agenten auf einmal. Warten Sie einen Moment und versuchen Sie es erneut.';

  @override
  String get refusalAgentReplyCycle =>
      'Diese Agenten warten bereits aufeinander.';

  @override
  String get refusalAgentBadReply =>
      'Diese Antwort passt zu keiner offenen Frage.';

  @override
  String get refusalAgentQuestionAnswered =>
      'Auf diese Frage gibt es bereits eine Antwort.';

  @override
  String get refusalAgentTitleTaken =>
      'Eine andere Unterkonversation hier hat diesen Titel bereits.';

  @override
  String get refusalAgentTitleInvalid =>
      'Der Titel einer Unterkonversation muss 1 bis 80 Zeichen lang sein und darf nicht parent, all oder you lauten.';

  @override
  String get refusalAgentUnknownTitle =>
      'Hier gibt es keine Unterkonversation mit diesem Titel.';

  @override
  String get refusalAgentChildClosed =>
      'Diese Unterkonversation ist geschlossen und nimmt keine Nachrichten mehr an.';

  @override
  String get refusalConversationNotChild =>
      'Nur eine Unterkonversation kann so gestoppt oder geschlossen werden.';

  @override
  String get refusalConversationChildMode =>
      'Der Modus einer Unterkonversation kann nicht geändert werden.';

  @override
  String get refusalConversationChildTarget =>
      'Eine Unterkonversation kann hier nicht verwendet werden. Wähle die Konversation, zu der sie gehört.';

  @override
  String get refusalConversationChildArchive =>
      'Eine Unterkonversation wird zusammen mit der Konversation archiviert, zu der sie gehört. Schließe sie stattdessen.';

  @override
  String get refusalPlanAlreadyDecided =>
      'Dieser Plan wurde bereits genehmigt, abgelehnt oder ersetzt.';

  @override
  String get refusalPipelineRunNotYours =>
      'Nur die Person, in deren Auftrag dieser Lauf läuft, kann ihn ändern.';

  @override
  String refusalPipelineCapInvalid(String ceiling) {
    return 'Die neue Kostenobergrenze muss über der aktuellen und dem bereits ausgegebenen Betrag liegen und darf höchstens $ceiling betragen.';
  }

  @override
  String get refusalPipelineCapChanged =>
      'Jemand hat die Kostenobergrenze zuerst erhöht. Prüfe die neue Obergrenze und versuche es erneut.';

  @override
  String get refusalWorkspaceSettingReserved =>
      'Der Server behält diese Einstellung; sie kann hier nicht geändert werden.';

  @override
  String get refusalAgentTurnCeiling =>
      'Diese Konversation und ihre Unterkonversationen haben so viele Nachrichten gesendet, wie ein Durchgang erlaubt. Versuche es erneut, wenn der nächste Durchgang der Hauptkonversation beginnt.';

  @override
  String get refusalAgentBusBusy =>
      'Diese Konversation und ihre Unterkonversationen sind ausgelastet. Versuche es gleich noch einmal.';

  @override
  String get refusalRunSettingsUnavailable =>
      'Dieser Workspace kann dieses Modell nicht mehr ausführen. Wähle ein anderes Modell und versuche es erneut.';

  @override
  String get refusalRunSettingsDefaultUnavailable =>
      'Das Workspace-Standardmodell kann auf diesem Server nicht ausgeführt werden. Wähle ein Modell für diese Konversation oder ändere den Workspace-Standard unter Einstellungen → Arbeitsbereich → Modelle.';

  @override
  String get refusalModelOverrideInvalid =>
      'Dieses Modell kennt dieser Server nicht. Wähle ein Modell aus der Liste.';

  @override
  String get refusalWorkspaceBudgetInvalid =>
      'Dieses Budget ist ungültig. Prüfe das monatliche Limit und die Warnschwelle.';

  @override
  String get refusalGoalCheckerUnavailable =>
      'Dieser Workspace kann dieses Checker-Modell nicht ausführen. Wähle einen anderen Checker.';

  @override
  String get refusalConversationChildFork =>
      'Eine Unterkonversation kann nicht abgezweigt werden. Zweige stattdessen ihre Hauptkonversation ab.';

  @override
  String get refusalApprovalAuthorityRequired =>
      'Nur die Person, für die dieser Agent arbeitet, oder ein Workspace-Admin kann diese Anfrage beantworten.';

  @override
  String get refusalPersonAnswersEveryTime =>
      'Diese Art von Aktion fragt immer nach. Eine Regel kann sie nicht erlauben.';

  @override
  String raiseCapAtMaximum(String cap) {
    return '$cap ist die höchste Kostenobergrenze, die ein Lauf haben kann.';
  }

  @override
  String get refusalTicketAlreadyStarted =>
      'Dieses Ticket wurde bereits mit KI gestartet.';

  @override
  String get refusalTicketClosed =>
      'Ein geschlossenes Ticket kann nicht mit KI gestartet werden.';

  @override
  String get refusalTicketSpaceMissing =>
      'Dieses Ticket hat keinen Bereich, in dem eine Konversation gestartet werden kann.';

  @override
  String get navConversations => 'Bereiche';

  @override
  String get microphonePermissionDenied => 'Mikrofonberechtigung verweigert.';

  @override
  String minutesAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'vor $count Minuten',
      one: 'vor 1 Minute',
    );
    return '$_temp0';
  }

  @override
  String get modelLabel => 'Modell';

  @override
  String get modified => 'Geändert';

  @override
  String monthsAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'vor $count Monaten',
      one: 'vor 1 Monat',
    );
    return '$_temp0';
  }

  @override
  String get moreLabel => 'Mehr';

  @override
  String get mozillaUserAgent => 'Mozilla/5.0 …';

  @override
  String get name => 'Name';

  @override
  String get nameAndUrlRequired => 'Name und URL sind erforderlich';

  @override
  String get nameLabel => 'Name';

  @override
  String nativeSandboxAvailable(String platform) {
    return 'Nativer Sandbox ist auf $platform verfügbar.';
  }

  @override
  String get nativeSandboxNeedsInstall =>
      'Installation für nativen Sandbox erforderlich';

  @override
  String get navObservability => 'Observability';

  @override
  String get navSettings => 'Einstellungen';

  @override
  String get exitSettings => 'Einstellungen verlassen';

  @override
  String networkBlockCount(int count) {
    return '$count Netzwerkblocke';
  }

  @override
  String get neutral => 'Neutral';

  @override
  String get newCommitsPushed =>
      'Neue Commits wurden gepusht — klicke, um den Diff neu zu laden';

  @override
  String get newsfeed => 'Newsfeed';

  @override
  String get newsfeedLabel => 'Newsfeed';

  @override
  String get newsfeedSettingsDescription =>
      'Abonnierte Feeds und Leser-Einstellungen verwalten.';

  @override
  String get newsfeedSettingsTitle => 'Newsfeed-Einstellungen';

  @override
  String get nextMatch => 'Nächste Übereinstimmung (↵)';

  @override
  String get noActiveWorkspace =>
      'Kein aktiver Arbeitsbereich oder Repository ausgewählt.';

  @override
  String get noActiveWorkspaceCreate => 'Kein aktiver Arbeitsbereich';

  @override
  String get noActiveWorkspaceGithub =>
      'Kein aktiver Arbeitsbereich mit einem GitHub-Repository.';

  @override
  String get noArticlesYet => 'Noch keine Artikel';

  @override
  String get noArticlesYetBody => 'Die Artikel deiner Feeds erscheinen hier.';

  @override
  String get noExecutionLogsYet => 'Noch keine Ausführungsprotokolle';

  @override
  String get noFacts => 'Noch keine Fakten';

  @override
  String get noFeedsYet => 'Noch keine Feeds';

  @override
  String get noFileAnchor =>
      'Kein Dateianker — Inline-Kommentar kann nicht gesendet werden.';

  @override
  String get noFileChangesInScope => 'Keine Dateiänderungen in diesem Bereich';

  @override
  String get noGifsFound => 'Keine GIFs gefunden';

  @override
  String get noInputDevicesDetected =>
      'Keine Eingabegeräte erkannt — Verwendung des Systemstandards.';

  @override
  String get noMatchingFiles => 'Keine passenden Dateien';

  @override
  String get noMatchingGoogleFonts => 'Keine passenden Google Fonts.';

  @override
  String get noMemoryData => 'Noch keine Speicherdaten';

  @override
  String get noMessagesYet => 'Noch keine Nachrichten';

  @override
  String get noOpenPullRequests => 'Keine offenen Pull Requests';

  @override
  String get noPolicies => 'Noch keine Richtlinien';

  @override
  String get noReposInWorkspaceYet =>
      'Noch keine Repositorys in diesem Arbeitsbereich';

  @override
  String get noRunnersDetected =>
      'Noch keine Runner erkannt. Aktualisiere, um erneut zu suchen.';

  @override
  String get noSavedArticles => 'Noch keine gespeicherten Artikel';

  @override
  String get noSavedArticlesBody =>
      'Die Artikel, die du speicherst, erscheinen hier.';

  @override
  String get noSystemFonts => 'Keine Systemschriften erkannt.';

  @override
  String get noWorkingMemory => 'Noch keine Arbeitsgedächtnisnotizen.';

  @override
  String get notAvailable => 'Nicht verfügbar';

  @override
  String get notConfiguredLabel => 'Nicht konfiguriert.';

  @override
  String get notFoundLabel => 'Nicht gefunden';

  @override
  String get notes => 'Notizen';

  @override
  String get notificationAgentFinished => 'Agent abgeschlossen';

  @override
  String get notificationPrMentioned => 'In Pull Request erwähnt';

  @override
  String get notificationNewMessages => 'Neue Nachrichten';

  @override
  String get notificationPrMerged => 'PR zusammengeführt';

  @override
  String get notificationPrPublished => 'PR veröffentlicht';

  @override
  String get notificationReviewRequested => 'Review angefragt';

  @override
  String get notifications => 'Benachrichtigungen';

  @override
  String get notifyAgentRunCompleted =>
      'Benachrichtigen, wenn ein Agent einen Lauf abschließt.';

  @override
  String get notifyPrMentioned =>
      'Benachrichtigen, wenn du in einem Pull Request erwähnt wirst.';

  @override
  String get notifyNewMessages =>
      'Benachrichtigen, wenn du in einem Bereich erwähnt wirst.';

  @override
  String get notifyPrMerged =>
      'Benachrichtigen, wenn ein Pull Request zusammengeführt wird.';

  @override
  String get notifyPrPublished =>
      'Benachrichtigen, wenn ein Agent einen Pull Request veröffentlicht.';

  @override
  String get notifyReviewRequested =>
      'Benachrichtigen, wenn dein Review für einen Pull Request angefragt wird.';

  @override
  String get notificationReviewStale => 'Prüfung veraltet';

  @override
  String get notifyReviewStale =>
      'Wenn neue Commits in einen bereits geprüften Pull Request kommen';

  @override
  String get notificationPrMergeReadiness => 'Bereit zum Mergen';

  @override
  String get notifyPrMergeReadiness =>
      'Benachrichtigen, wenn ein von dir erstellter Pull Request mergebar wird oder es nicht mehr ist.';

  @override
  String get notificationPrReviewDecision => 'Review-Entscheidungen';

  @override
  String get notifyPrReviewDecision =>
      'Benachrichtigen, wenn jemand freigibt, Änderungen anfordert oder eine Freigabe verworfen wird.';

  @override
  String get notificationPrChecksStatus => 'Prüfungen';

  @override
  String get notifyPrChecksStatus =>
      'Benachrichtigen, wenn CI bei einem deiner Pull Requests fehlschlägt und wenn sie sich erholt.';

  @override
  String get notificationPrThreadActivity => 'Review-Threads';

  @override
  String get notifyPrThreadActivity =>
      'Benachrichtigen, wenn jemand in einem deiner Threads antwortet oder ihn auflöst.';

  @override
  String get notificationPrReminder => 'Erinnerungen für Pull Requests';

  @override
  String get notifyPrReminder =>
      'Benachrichtigen, wenn eine Erinnerung, die du für einen Pull Request gesetzt hast, fällig wird.';

  @override
  String notificationPrReminderDue(String repo, int number) {
    return 'Erinnerung: $repo#$number';
  }

  @override
  String get notificationPrReadyToMerge => 'Bereit zum Mergen';

  @override
  String notificationPrReadyToMergeBody(String prTitle) {
    return '$prTitle erfüllt alle Anforderungen.';
  }

  @override
  String get notificationPrMergeBlocked => 'Nicht mehr mergebar';

  @override
  String notificationPrMergeBlockedBodyConflicts(String prTitle) {
    return '$prTitle steht im Konflikt mit dem Basis-Branch.';
  }

  @override
  String notificationPrMergeBlockedBodyBehind(String prTitle) {
    return '$prTitle liegt hinter dem Basis-Branch.';
  }

  @override
  String notificationPrMergeBlockedBodyReviews(String prTitle) {
    return '$prTitle wartet auf eine erforderliche Review.';
  }

  @override
  String notificationPrMergeBlockedBodyChanges(String prTitle) {
    return 'Jemand hat Änderungen an $prTitle angefordert.';
  }

  @override
  String notificationPrMergeBlockedBodyChecks(String prTitle) {
    return 'Prüfungen schlagen bei $prTitle fehl.';
  }

  @override
  String notificationPrMergeBlockedBodyOther(String prTitle) {
    return '$prTitle kann nicht mehr gemergt werden.';
  }

  @override
  String get notificationPrApproved => 'Pull Request freigegeben';

  @override
  String notificationPrApprovedBodyBy(String login, String prTitle) {
    return '$login hat $prTitle freigegeben';
  }

  @override
  String notificationPrApprovedBody(String prTitle) {
    return '$prTitle wurde freigegeben';
  }

  @override
  String notificationPrReviewersRemaining(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Reviewer stehen noch aus',
      one: '1 Reviewer steht noch aus',
      zero: 'keine Reviewer mehr offen',
    );
    return '$_temp0';
  }

  @override
  String get notificationPrChangesRequested => 'Änderungen angefordert';

  @override
  String notificationPrChangesRequestedBodyBy(String login, String prTitle) {
    return '$login hat Änderungen an $prTitle angefordert';
  }

  @override
  String notificationPrChangesRequestedBody(String prTitle) {
    return 'Für $prTitle wurden Änderungen angefordert';
  }

  @override
  String get notificationPrReviewDismissed => 'Freigabe verworfen';

  @override
  String notificationPrReviewDismissedBody(String prTitle) {
    return '$prTitle braucht wieder eine Review.';
  }

  @override
  String get notificationPrChecksFailed => 'Prüfungen fehlgeschlagen';

  @override
  String notificationPrChecksFailedBody(String checkName, String prTitle) {
    return '$checkName ist bei $prTitle fehlgeschlagen';
  }

  @override
  String notificationPrChecksFailedBodyUnnamed(String prTitle) {
    return 'Prüfungen schlagen bei $prTitle fehl';
  }

  @override
  String get notificationPrChecksRecovered => 'Prüfungen bestanden';

  @override
  String notificationPrChecksRecoveredBody(String prTitle) {
    return '$prTitle ist wieder grün.';
  }

  @override
  String notificationPrMentionedInCommentBody(String login, String location) {
    return '$login hat dich in $location erwähnt';
  }

  @override
  String get notificationPrThreadReplied => 'Neue Antwort';

  @override
  String notificationPrThreadRepliedBody(String login, String location) {
    return '$login hat in $location geantwortet';
  }

  @override
  String get notificationPrThreadResolved => 'Thread aufgelöst';

  @override
  String notificationPrThreadResolvedBody(String location) {
    return 'Dein Thread in $location wurde aufgelöst.';
  }

  @override
  String notificationPrThreadResolvedBodyInPr(
    String location,
    String pullRequest,
  ) {
    return 'Dein Thread in $location im Pull Request $pullRequest wurde aufgelöst.';
  }

  @override
  String get notificationGroupAgents => 'Agenten';

  @override
  String get notificationGroupPullRequests => 'Pull Requests';

  @override
  String get notificationGroupMessages => 'Nachrichten';

  @override
  String get notificationGroupTickets => 'Tickets';

  @override
  String get notificationGroupCalendar => 'Kalender';

  @override
  String get notificationGroupMachines => 'Maschinen';

  @override
  String get notificationSectionSound => 'Ton';

  @override
  String get notificationSectionSchedule => 'Zeitplan';

  @override
  String get notificationSectionEvents => 'Ereignisse';

  @override
  String get notificationsMutedRepos => 'Stummgeschaltete Repositories';

  @override
  String notificationsMutedReposCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Repositories stummgeschaltet',
      one: '1 Repository stummgeschaltet',
      zero: 'Keine Repositories stummgeschaltet',
    );
    return '$_temp0';
  }

  @override
  String get notificationsMuteRepo => 'Dieses Repository stummschalten';

  @override
  String get onboardingLinuxDescription =>
      'Control Center kann Linux-Container nutzen, um die Ausführung von Agenten zu isolieren.';

  @override
  String get onboardingMacosDescription =>
      'Control Center nutzt den nativen Sandbox auf macOS, um die Ausführung von Agenten zu isolieren.';

  @override
  String get onboardingUnsupportedDescription =>
      'Sandbox ist auf dieser Plattform nicht verfügbar. Die Ausführung von Agenten erfolgt ohne Isolierung.';

  @override
  String get openArticlesInApp => 'Artikel in der App öffnen';

  @override
  String get openInBrowser => 'Im Browser öffnen';

  @override
  String get openedInYourBrowser => 'Im Browser geöffnet.';

  @override
  String get openLabel => 'Offen';

  @override
  String get openOnGithub => 'Auf GitHub öffnen';

  @override
  String get openStatus => 'Offen';

  @override
  String get otherLabel => 'Sonstige';

  @override
  String get ownerOrganization => 'Besitzer / Organisation';

  @override
  String get p0 => 'P0';

  @override
  String get p1 => 'P1';

  @override
  String get p2 => 'P2';

  @override
  String get p3 => 'P3';

  @override
  String get passed => 'Bestanden';

  @override
  String get pasteValueHere => 'Wert hier einfügen';

  @override
  String get policies => 'Richtlinien';

  @override
  String get policiesHint =>
      'Richtlinien erscheinen hier, sobald Agenten Fakten befördern.';

  @override
  String get policy => 'Richtlinie';

  @override
  String get popular => 'Beliebt';

  @override
  String get port => 'Port';

  @override
  String get postingEllipsis => 'Veröffentlichen…';

  @override
  String get prCommits => 'Commits';

  @override
  String get prMergedBody => 'Ein Pull Request wurde zusammengeführt';

  @override
  String get prMoreActions => 'More actions';

  @override
  String get prMenuOpenIn => 'Öffnen in';

  @override
  String get prMenuCopyPrompt => 'Als Prompt';

  @override
  String get prMenuCopyNumber => 'Pull-Request-Nummer';

  @override
  String get prMenuCopyAppLink => 'App-Link';

  @override
  String get prMenuCopyTitleLink => 'Titel als Markdown-Link';

  @override
  String get prMenuCopyBranch => 'Branch-Name';

  @override
  String get prMenuCopyCheckout => 'Checkout-Befehl';

  @override
  String prMenuCopyForgeUrl(String forge) {
    return '$forge-URL';
  }

  @override
  String get prMenuRemindMe => 'Erinnerung setzen';

  @override
  String prReminderFieldHint(String clock, String days, String weeks) {
    return 'Beispiel: $clock, $days, $weeks…';
  }

  @override
  String get prReminderInAnHour => 'In einer Stunde';

  @override
  String get prReminderInThreeHours => 'In 3 Stunden';

  @override
  String get prReminderTomorrow => 'Morgen';

  @override
  String get prReminderNextWeek => 'Nächste Woche';

  @override
  String get prReminderNextMonth => 'In einem Monat';

  @override
  String prReminderAt(String time) {
    return 'Erinnern: $time';
  }

  @override
  String prReminderUnparsed(String clock, String days) {
    return 'Gib eine Zeit wie $clock oder $days ein';
  }

  @override
  String get prReminderExampleClock => '16:00';

  @override
  String get prReminderExampleDays => '2 Tage';

  @override
  String get prReminderExampleWeeks => 'in 5 Wochen';

  @override
  String get prReminderInputRelativeMarkers => 'in|nach';

  @override
  String get prReminderInputMinutes => 'm|min|mins|minute|minuten';

  @override
  String get prReminderInputHours => 'h|std|stdn|stunde|stunden';

  @override
  String get prReminderInputDays => 'd|tag|tage|tagen|tg';

  @override
  String get prReminderInputWeeks => 'w|wo|woche|wochen';

  @override
  String get prReminderInputMonths => 'mo|monat|monate|monaten';

  @override
  String get prReminderInputOne => 'ein|eine|einen|einem|einer|eines';

  @override
  String get prReminderInputToday => 'heute';

  @override
  String get prReminderInputTomorrow => 'morgen|morgn';

  @override
  String get prReminderInputNextWeek => 'nächste woche|naechste woche';

  @override
  String get prReminderInputWeekdayLeadIns =>
      'nächsten|nächste|nächster|kommenden|naechsten|naechste|am';

  @override
  String get prReminderInputAt => 'um';

  @override
  String get prReminderInputClockMarkers => 'uhr';

  @override
  String get prReminderInputNoon => 'mittag|mittags';

  @override
  String get prReminderInputMidnight => 'mitternacht|mitternachts';

  @override
  String get prReminderInputMorning =>
      'morgens|am morgen|vormittags|am vormittag';

  @override
  String get prReminderInputAfternoon => 'nachmittag|nachmittags|am nachmittag';

  @override
  String get prReminderInputEvening => 'abend|abends|am abend|heute abend';

  @override
  String prReminderSetFor(String time) {
    return 'Erinnerung gesetzt für $time';
  }

  @override
  String get prReminderCancel => 'Erinnerung abbrechen';

  @override
  String get prReminderCancelled => 'Erinnerung abgebrochen';

  @override
  String prReminderFailed(String error) {
    return 'Erinnerung konnte nicht gespeichert werden: $error';
  }

  @override
  String get prTitle => 'PR-Titel';

  @override
  String get reviewCommentHint =>
      'Klicke einfach auf Genehmigen oder füge, wenn dir danach ist, einen Kommentar oder eine Reaktion hinzu…';

  @override
  String get nothingToPreview => 'Nichts zum Vorschauen';

  @override
  String get previousMatch => 'Vorherige Übereinstimmung (⇧↵)';

  @override
  String get priorityReviewsDescription =>
      'Prioritäts-Reviews und Repository-Übersicht.';

  @override
  String get prsCreated => 'PRs erstellt';

  @override
  String get prsMerged => 'PRs zusammengeführt';

  @override
  String get publishToGithub => 'Auf GitHub veröffentlichen';

  @override
  String get published => 'Veröffentlicht';

  @override
  String get pullRequestApproved => 'Pull Request genehmigt';

  @override
  String get pullRequests => 'Pull Requests';

  @override
  String get questionLabel => 'Frage';

  @override
  String get queued => 'In Warteschlange';

  @override
  String get react => 'Reagieren';

  @override
  String get readerPreferences => 'Leser-Einstellungen';

  @override
  String get reasoningEffort => 'Reasoning-Aufwand';

  @override
  String get recommendLabel => 'Empfehlung';

  @override
  String recordingFromDevice(String device) {
    return 'Aufnahme von $device.';
  }

  @override
  String get redownload => 'Erneut herunterladen';

  @override
  String get redownloadEmbeddingModel =>
      'Embedding-Modell erneut herunterladen?';

  @override
  String get redownloadVoiceModel => 'Sprachmodell erneut herunterladen?';

  @override
  String get refinePlan => 'Plan verfeinern';

  @override
  String get refresh => 'Aktualisieren';

  @override
  String get refreshAll => 'Alle aktualisieren';

  @override
  String get refreshAllFeeds => 'Alle Feeds aktualisieren';

  @override
  String get reject => 'Ablehnen';

  @override
  String get rejected => 'Abgelehnt';

  @override
  String get reload => 'Neu laden';

  @override
  String get remove => 'Entfernen';

  @override
  String get removeBookmark => 'Lesezeichen entfernen';

  @override
  String get removeEmbeddingModel => 'Embedding-Modell entfernen?';

  @override
  String get removeLogo => 'Logo entfernen';

  @override
  String get removeRepoFromWorkspace =>
      'Repository aus dem Arbeitsbereich entfernen?';

  @override
  String get removeVoiceModel => 'Sprachmodell entfernen?';

  @override
  String get removed => 'Entfernt';

  @override
  String get renamed => 'Umbenannt';

  @override
  String get reopen => 'Wieder öffnen';

  @override
  String get resolve => 'Lösen';

  @override
  String get replyEllipsis => 'Antworten…';

  @override
  String repoRemovedFromWorkspace(String name) {
    return '$name wird aus diesem Arbeitsbereich entfernt. Die lokalen Dateien auf der Festplatte bleiben unberührt.';
  }

  @override
  String get repoNoAccessBadge => 'Kein Zugriff';

  @override
  String reposCount(int count) {
    return 'Repositorys ($count)';
  }

  @override
  String get reposDescription =>
      'Die lokalen Checkouts, die dieser Arbeitsbereich verwendet.';

  @override
  String get repositories => 'Repositorys';

  @override
  String repositoriesAddFailed(int count, String error) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Repositorys',
      one: '1 Repository',
    );
    return '$_temp0 konnten nicht hinzugefügt werden: $error';
  }

  @override
  String repositoriesAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Repositorys hinzugefügt',
      one: 'Repository hinzugefügt',
    );
    return '$_temp0';
  }

  @override
  String get repositoriesSettings => 'Repository-Einstellungen';

  @override
  String get repositoryName => 'Repository-Name';

  @override
  String get requestChanges => 'Änderungen anfordern';

  @override
  String get requested => 'Angefordert';

  @override
  String get requestedChanges => 'Änderungen angefordert';

  @override
  String get requirements => 'Anforderungen';

  @override
  String get reset => 'Zurücksetzen';

  @override
  String get resolved => 'Gelöst';

  @override
  String get enclosedTerminalTitle => 'Isoliertes Terminal';

  @override
  String get enclosedTerminalStart => 'Shell öffnen';

  @override
  String get enclosedTerminalStartHint =>
      'Diese Shell läuft in der Wegwerf-VM dieser Unterhaltung. Sie startet, wenn du sie öffnest, nicht beim Start der App.';

  @override
  String get terminalStreamReconnecting =>
      'Stream unterbrochen — Neuverbindung…';

  @override
  String get terminalStreamError => 'Stream-Fehler:';

  @override
  String get terminalShellExited => 'Shell beendet';

  @override
  String get restartShell => 'Shell neu starten';

  @override
  String get retry => 'Erneut versuchen';

  @override
  String get review => 'Review';

  @override
  String get reviewedByMe => 'Von mir reviewed';

  @override
  String get reviewers => 'Reviewer';

  @override
  String get roleLabel => 'Rolle';

  @override
  String get ruleHint => 'Die Regel der Richtlinie (Markdown wird unterstützt)';

  @override
  String get ruleLabel => 'Regel';

  @override
  String get running => 'Läuft';

  @override
  String get runningLabel => 'läuft';

  @override
  String get runs => 'Läufe';

  @override
  String get sandboxBackendNativeLabel => 'Native sandbox';

  @override
  String get sandboxBackendMicrovmLabel => 'Gekapselte VM';

  @override
  String get sandboxBackendNoneLabel => 'No isolation';

  @override
  String get sandboxLinuxInstall =>
      'Nativer Sandbox auf Linux/WSL2 verwendet bubblewrap. Installiere mit:\\n\\n  sudo apt-get install bubblewrap socat ripgrep   # Debian/Ubuntu\\n  sudo dnf install bubblewrap socat ripgrep       # Fedora/RHEL\\n  sudo pacman -S bubblewrap socat ripgrep         # Arch';

  @override
  String get sandboxMacosBuiltIn =>
      'Nativer Sandbox ist in macOS integriert — verwendet Apple Seatbelt (`sandbox-exec`). Keine Installation erforderlich.';

  @override
  String get sandboxUnsupported =>
      'Nativer Sandbox wird auf dieser Plattform noch nicht unterstützt. Fällt zurück auf \"Keine Isolierung\".';

  @override
  String get sandboxingDisabledDescription =>
      'Agenten werden direkt auf dem Host mit vollem Env ausgeführt — nicht empfohlen.';

  @override
  String sandboxingEnabledDescription(String backend) {
    return 'Alle Agentenaufrufe werden über $backend geleitet.';
  }

  @override
  String get save => 'Speichern';

  @override
  String get saveChanges => 'Änderungen speichern';

  @override
  String get adapterArguments => 'Zusätzliche Argumente';

  @override
  String get adapterArgumentsHint => 'Zusätzliche CLI-Flags (z. B. --yolo)';

  @override
  String get addVariable => 'Variable hinzufügen';

  @override
  String get environmentVariables => 'Umgebungsvariablen';

  @override
  String get environmentVariablesDescription =>
      'Benutzerdefinierte Umgebungsvariablen für diesen Adapter (z. B. API-Schlüssel). Im Schlüsselbund gespeichert.';

  @override
  String get variableKey => 'Schlüssel';

  @override
  String get variableValue => 'Wert';

  @override
  String get savingEllipsis => 'Speichern…';

  @override
  String get scopeDiffToCommits =>
      'Diff auf Commits einschränken — Umschalt+Klick für Bereich';

  @override
  String get noPrsMatchSearch => 'Keine passenden Pull Requests';

  @override
  String get searchFactsHint => 'Fakten suchen...';

  @override
  String get searchFonts => 'Schriften suchen…';

  @override
  String get searchGifs => 'GIFs suchen';

  @override
  String get searchGifsHint => 'KLIPY durchsuchen';

  @override
  String get searchInDiffHint => 'Im Diff suchen…';

  @override
  String get searchPlaceholder => 'Suchen…';

  @override
  String get searching => 'Suchen…';

  @override
  String secondsAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'vor $count Sekunden',
      one: 'vor 1 Sekunde',
    );
    return '$_temp0';
  }

  @override
  String get selectConversation => 'Konversation auswählen';

  @override
  String get selectLabel => 'Auswählen';

  @override
  String get semanticSearch => 'Semantische Suche';

  @override
  String get send => 'Senden';

  @override
  String get sendFirstMessage => 'Sende die erste Nachricht';

  @override
  String get sendMessage => 'Nachricht senden';

  @override
  String setGithubLinkDescription(String name) {
    return 'Setze den GitHub-Besitzer und Repository-Namen für $name. Dies wird verwendet, um PR- und Issue-Referenzen wie #123 in Markdown-Inhalten aufzulösen.';
  }

  @override
  String get setLabel => 'Setzen';

  @override
  String get settingsLabel => 'Einstellungen';

  @override
  String get settingsLanguage => 'Sprache';

  @override
  String get settingsLanguageDescription => 'Wähle die App-Sprache.';

  @override
  String get showNativeNotifications =>
      'Systembenachrichtigungen für Ereignisse anzeigen.';

  @override
  String get signedIn => 'Angemeldet.';

  @override
  String signedInAs(String username) {
    return 'Angemeldet als $username.';
  }

  @override
  String get skillNameRequired => 'Fähigkeitsname ist erforderlich.';

  @override
  String skillSaved(String name) {
    return 'Fähigkeit \"$name\" gespeichert.';
  }

  @override
  String get skillsSourcesTab => 'Quellen';

  @override
  String get skillsGroupWorkspace => 'Workspace';

  @override
  String get skillsGroupRepositories => 'Repositorys';

  @override
  String skillsRepoSkillReadOnly(String repo) {
    return 'Dieser Skill wird in $repo mitgeliefert und ändert sich dort. Jeder Lauf in diesem Workspace kann ihn verwenden.';
  }

  @override
  String get skillSourcesDisclaimer =>
      'Skills werden aus von dir hinzugefügten GitHub-Repositories installiert. Repository-Metadaten sind nicht vertrauenswürdig — der Antivirus-Scan ist das echte Sicherheitssignal.';

  @override
  String get skillSourcesEmpty => 'Keine Skill-Repositories';

  @override
  String get skillSourcesEmptyHint =>
      'Füge ein GitHub-Repository hinzu, um seine Skills zu durchsuchen.';

  @override
  String get skillSourceAdd => 'Repository hinzufügen';

  @override
  String get skillSourceAddTitle => 'Skill-Repository hinzufügen';

  @override
  String get skillSourceAddHint => 'https://github.com/owner/repo';

  @override
  String get skillSourceInvalidUrl =>
      'Gib eine GitHub-Repository-URL ein (https://github.com/owner/repo).';

  @override
  String skillSourceAdded(String repo) {
    return 'Repository $repo hinzugefügt.';
  }

  @override
  String skillSourceAlreadyAdded(String repo) {
    return 'Repository $repo ist bereits hinzugefügt.';
  }

  @override
  String skillSourceRemoved(String repo) {
    return 'Repository $repo entfernt.';
  }

  @override
  String get skillSourceRemove => 'Entfernen';

  @override
  String skillSourceRemoveConfirmTitle(String repo) {
    return '$repo entfernen?';
  }

  @override
  String get skillSourceRemoveConfirmBody =>
      'Installierte Skills bleiben installiert. Nur der Repository-Katalog wird entfernt.';

  @override
  String get skillSourceNoSkills =>
      'Keine Skills in diesem Repository gefunden (ein Skill ist ein Verzeichnis mit einer SKILL.md).';

  @override
  String get skillSourceRefresh => 'Aktualisieren';

  @override
  String get skillSourceInstalledBadge => 'Installiert';

  @override
  String get skillSourceUpdateBadge => 'Update verfügbar';

  @override
  String get skillSourceSlugTaken => 'Name vergeben';

  @override
  String skillSourceFilesCount(num count) {
    return '$count Dateien';
  }

  @override
  String get skillSourceReadme => 'README';

  @override
  String get skillSourceNoReadme => 'Dieser Skill hat kein README.';

  @override
  String get skillSourceNoMatches => 'Keine Skills entsprechen deinem Filter.';

  @override
  String get skillUpdateAction => 'Aktualisieren';

  @override
  String get skillUninstallAction => 'Deinstallieren';

  @override
  String skillUninstallConfirmTitle(String slug) {
    return '\"$slug\" deinstallieren?';
  }

  @override
  String skillUninstalled(String slug) {
    return 'Skill \"$slug\" deinstalliert.';
  }

  @override
  String get skillFindingLine => 'Zeile';

  @override
  String get skillInstallAnywayOverride =>
      'Ich akzeptiere das Risiko — trotzdem installieren';

  @override
  String skillInstalled(String slug) {
    return 'Fähigkeit \"$slug\" installiert.';
  }

  @override
  String get skillPreviewCapabilities => 'Fähigkeiten';

  @override
  String get skillPreviewFindings => 'Ergebnisse';

  @override
  String get skillPreviewGuardedActions => 'Geschützte Aktionen';

  @override
  String get skillPreviewLlmReviewed => 'LLM-geprüft';

  @override
  String get skillPreviewNoCapabilities => 'Keine Fähigkeiten deklariert.';

  @override
  String get skillPreviewNoFindings => 'Keine Ergebnisse.';

  @override
  String get skillPreviewScanning => 'Fähigkeit wird gescannt…';

  @override
  String get skillPreviewVerdictLabel => 'Scan-Urteil';

  @override
  String get skillPreviewVerdictPass => 'Bestanden';

  @override
  String get skillPreviewVerdictQuarantine => 'Unter Quarantäne';

  @override
  String get skillPreviewVerdictWarn => 'Warnung';

  @override
  String get skillQuarantineWarning =>
      'Diese Fähigkeit wurde vom Scanner unter Quarantäne gestellt. Die Installation führt Code auf deinem Rechner aus. Fahre nur fort, wenn du der Quelle vertraust und die Ergebnisse geprüft hast.';

  @override
  String get skillNotScanned => 'Nicht gescannt';

  @override
  String get skillOriginGithub => 'GitHub';

  @override
  String get skillOriginManual => 'Manuell';

  @override
  String get skillOriginRuntimeLocal => 'Lokale Laufzeit';

  @override
  String get skillRulesStale => 'Scan veraltet';

  @override
  String get skillSaveAnywayOverride =>
      'Ich kenne das Risiko — trotzdem speichern';

  @override
  String get skillSaveBlockedBody =>
      'Der Inhalt wurde blockiert, bevor etwas geschrieben wurde.';

  @override
  String get skillSaveBlockedTitle => 'Speichern durch den Scan blockiert';

  @override
  String get skillScanAction => 'Scannen';

  @override
  String get skillScanAll => 'Alle scannen';

  @override
  String skillScanAllSummary(int pass, int warn, int quarantine) {
    return '$pass bestanden · $warn Warnungen · $quarantine unter Quarantäne';
  }

  @override
  String get skillStateDrifted => 'Seit der Installation geändert';

  @override
  String get skillStateUnmanaged => 'Nicht verwaltet';

  @override
  String get skillSeverityBlocked => 'Blockiert';

  @override
  String get skillSeverityWarn => 'Warnung';

  @override
  String get skillsInstalledTab => 'Installiert';

  @override
  String get skills => 'Fähigkeiten';

  @override
  String get skipAcceptRisk => 'Überspringen — Ich akzeptiere das Risiko';

  @override
  String get skipForNow => 'Vorerst überspringen';

  @override
  String get skipSandboxing => 'Sandboxing überspringen';

  @override
  String get skipSandboxingDialogContent =>
      'Bist du sicher, dass du das Sandboxing überspringen möchtest? Dies erlaubt Agenten, Code auf deinem System ohne Isolierung auszuführen.';

  @override
  String get somethingWentWrong => 'Etwas ist schiefgelaufen';

  @override
  String sourceCount(int count) {
    return '$count Quelle';
  }

  @override
  String sourceCountPlural(int count) {
    return '$count Quellen';
  }

  @override
  String get splitDiff => 'Diff nebeneinander';

  @override
  String get startLabel => 'Starten';

  @override
  String get startOnAppLaunch => 'Beim App-Start starten';

  @override
  String get statusLabel => 'Status';

  @override
  String get onboardingStepConnect => 'Verbinden';

  @override
  String get onboardingStepWorkspace => 'Workspace';

  @override
  String get onboardingStepSandbox => 'Sandbox';

  @override
  String get onboardingStepVoice => 'Stimme';

  @override
  String get stop => 'Stoppen';

  @override
  String get stopped => 'Gestoppt';

  @override
  String get success => 'Erfolg';

  @override
  String get successLabel => 'Erfolg';

  @override
  String get suggestion => 'Vorschlag';

  @override
  String get suggestLabel => 'Vorschlag';

  @override
  String get superseded => 'Ersetzt';

  @override
  String get systemDefault => 'Systemstandard';

  @override
  String get systemFonts => 'Systemschriften';

  @override
  String get systemPrompt => 'System-Prompt';

  @override
  String get talkToControlCenter => 'Sprich mit Control Center.';

  @override
  String get taskMentionSection => 'Aufgabe';

  @override
  String get testLabel => 'Testen';

  @override
  String get theme => 'Thema';

  @override
  String get themeDark => 'Dunkel';

  @override
  String get themeLight => 'Hell';

  @override
  String get themeSystem => 'System';

  @override
  String get thisCannotBeUndone => 'Dies kann nicht rückgängig gemacht werden.';

  @override
  String get ticketLabel => 'Ticket';

  @override
  String get titleLabel => 'Titel';

  @override
  String get todayLabel => 'Heute';

  @override
  String get topic => 'Thema';

  @override
  String get topicHint => 'z.B. Tech Stack, Design System';

  @override
  String get totalRuns => 'Läufe gesamt';

  @override
  String trackingParamsCount(int count) {
    return '$count Tracking-Parameter';
  }

  @override
  String get typeCommandOrSearch => 'Befehl eingeben oder suchen…';

  @override
  String get typography => 'Typografie';

  @override
  String get unavailable => 'Nicht verfügbar';

  @override
  String get unifiedDiff => 'Vereinigter Diff';

  @override
  String get unknownAuthor => 'Unbekannt';

  @override
  String get updateLabel => 'Aktualisieren';

  @override
  String get updateToken => 'Token aktualisieren';

  @override
  String updatedDaysAgo(int count) {
    return 'Vor $count Tagen aktualisiert';
  }

  @override
  String updatedHoursAgo(int count) {
    return 'Vor $count Stunden aktualisiert';
  }

  @override
  String get updatedJustNow => 'Gerade aktualisiert';

  @override
  String updatedMinutesAgo(int count) {
    return 'Vor $count Minuten aktualisiert';
  }

  @override
  String get useSandbox => 'Sandbox verwenden';

  @override
  String get userAgent => 'User-Agent';

  @override
  String get userAgentDescription =>
      'Leer lassen, um den Standard-User-Agent der App zu verwenden. Einige Seiten blockieren Nicht-Browser-User-Agents.';

  @override
  String get usingSystemDefaultMicrophone =>
      'Verwendung des Standardmikrofons des Systems.';

  @override
  String get viewLabel => 'Ansicht';

  @override
  String get viewLogs => 'Logs anzeigen';

  @override
  String voiceInstallFailed(String error) {
    return 'Installation fehlgeschlagen: $error';
  }

  @override
  String get voiceModelNotInstalled =>
      'Nicht installiert. Lädt ca. 200 MB einmal herunter; läuft vollständig auf dem Gerät.';

  @override
  String get voiceModelNotInstalledLabel => 'Sprachmodell nicht installiert.';

  @override
  String get voiceRedownloadBody =>
      'Die vorhandenen Modelldateien werden gelöscht und das ca. 200 MB große Archiv erneut heruntergeladen. Die Sprachtranskription steht bis zum Abschluss des Downloads nicht zur Verfügung.';

  @override
  String get voiceRemoveBody =>
      'Die Sprachtranskription wird deaktiviert, bis du sie erneut installierst. Du kannst sie jederzeit erneut installieren.';

  @override
  String get voiceTranscription => 'Sprachtranskription';

  @override
  String get weakIsolationDescription =>
      'Schwache Isolierung — nur Namespace-Grenze, keine Kernel-Grenze.';

  @override
  String get whenOffServerStaysStopped =>
      'Wenn deaktiviert, bleibt der Server gestoppt, bis du ihn startest.';

  @override
  String get speechModel => 'Sprachmodell';

  @override
  String get speechModelHint =>
      'Wird für Besprechungstranskription und das Composer-Mikrofon verwendet.';

  @override
  String get voiceModelInstalled =>
      'Installiert. Versorgt Besprechungstranskription und den Mikrofon-Button im Composer.';

  @override
  String get meetingMicSilentWarning =>
      'Dein Mikrofon ist möglicherweise stummgeschaltet — die anderen sprechen, aber es kommt nichts an.';

  @override
  String get meetingSummaryPrivacyNotice =>
      'Aufnahme und Transkription bleiben auf diesem Gerät. Die Zusammenfassung schreibt ein Agent – nutzt er ein Cloud-Modell, werden Transkript und Notizen an diesen Anbieter gesendet.';

  @override
  String get meetingTemplates => 'Vorlagen für Besprechungsnotizen';

  @override
  String get meetingTemplatesHint =>
      'Passe die KI-Zusammenfassung an eine Besprechungsart an. Die aktive Vorlage gilt für neue und erneut erstellte Zusammenfassungen.';

  @override
  String get meetingTemplateActive => 'Aktive Vorlage';

  @override
  String get meetingTemplateAdd => 'Vorlage hinzufügen';

  @override
  String get meetingTemplateNewTitle => 'Neue Vorlage';

  @override
  String get meetingTemplateEditTitle => 'Vorlage bearbeiten';

  @override
  String get meetingTemplateNameLabel => 'Name';

  @override
  String get meetingTemplateNameHint => 'z. B. Sprint-Review';

  @override
  String get meetingTemplateInstructionsLabel => 'Anweisungen';

  @override
  String get meetingTemplateInstructionsHint =>
      'Wie soll die KI diese Notizen strukturieren und gewichten?';

  @override
  String get agentAssistant => 'Assistent';

  @override
  String get workingMemory => 'Arbeitsspeicher';

  @override
  String get workspaceName => 'Name des Arbeitsbereichs';

  @override
  String get workspaceScopedSkills =>
      'Arbeitsbereich-bezogene Fähigkeitsdateien, die Agenten zugeordnet sind.';

  @override
  String get workspaces => 'Arbeitsbereiche';

  @override
  String get conversationWorkingMemoryHint =>
      'Notizen, Beobachtungen und Pläne, die die Läufe dieser Konversation zwischen den Durchläufen behalten…';

  @override
  String get writeSkillContent =>
      'Schreibe deinen Fähigkeitsinhalt hier (Markdown)…';

  @override
  String yearsAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'vor $count Jahren',
      one: 'vor 1 Jahr',
    );
    return '$_temp0';
  }

  @override
  String get yesterday => 'gestern';

  @override
  String get focusModeStart => 'Fokus-Sitzung starten';

  @override
  String get focusModeConfigTitle => 'Fokus-Sitzung starten';

  @override
  String get focusModeGoalLabel => 'Ziel';

  @override
  String get focusModeGoalHint => 'Woran arbeitest du?';

  @override
  String get focusModeDurationLabel => 'Dauer';

  @override
  String get focusModeBlockNotifications => 'Benachrichtigungen blockieren';

  @override
  String get focusModeStartButton => 'Starten';

  @override
  String get focusModeFloat => 'In Leiste minimieren';

  @override
  String get dismiss => 'Ablehnen';

  @override
  String get acceptAndResolve => 'Übernehmen und auflösen';

  @override
  String reviewFatigueWarning(int minutes) {
    return 'Es sieht so aus, als ob du viele Reviews hintereinander machst. Mach eine Pause!';
  }

  @override
  String get notificationSound => 'Benachrichtigungston';

  @override
  String get notificationSoundDescription =>
      'Ton, der abgespielt wird, wenn eine Benachrichtigung angezeigt wird.';

  @override
  String get notificationSoundNone => 'Keiner';

  @override
  String get notificationSoundPing => 'Ping';

  @override
  String get notificationSoundChime => 'Chime';

  @override
  String get notificationSoundSoftPing => 'Sanfter Ping';

  @override
  String get notificationSoundDing => 'Ding';

  @override
  String get notificationSoundBell => 'Glocke';

  @override
  String get notificationSoundDeskBell => 'Tischglocke';

  @override
  String get notificationSoundMessageLanded => 'Nachricht angekommen';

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
  String get notificationVolume => 'Lautstärke';

  @override
  String noPrsByUserInWorkspace(String login) {
    return 'Keine PRs von @$login in diesem Arbeitsbereich';
  }

  @override
  String get usersLabel => 'Benutzer';

  @override
  String get mergePullRequest => 'Merge pull request';

  @override
  String get forceMergePullRequest => 'Force merge pull request';

  @override
  String get bypassAndMerge => 'Umgehen und mergen';

  @override
  String get resolveConflicts => 'Konflikte lösen';

  @override
  String get reviewAgain => 'Erneut reviewen';

  @override
  String get prRailActionsLabel => 'Pull-Request-Aktionen';

  @override
  String mergeCommitsWillBeSquashed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Commits werden per Squash zusammengeführt',
      one: '1 Commit wird per Squash zusammengeführt',
    );
    return '$_temp0';
  }

  @override
  String mergeBranchesSemantics(String head, String base) {
    return 'Führt $head in $base zusammen';
  }

  @override
  String reviewFilesViewedProgress(int viewed, int total) {
    return '$viewed von $total Dateien angesehen';
  }

  @override
  String get closePullRequest => 'Close pull request';

  @override
  String get closePullRequestConfirm =>
      'Are you sure you want to close this pull request?';

  @override
  String get stackedPullRequests => 'Gestapelte Pull Requests';

  @override
  String partOfStack(int position, int total) {
    return 'Teil eines Stacks ($position von $total)';
  }

  @override
  String get createStack => 'Stack erstellen';

  @override
  String get createStackDialogTitle => 'Pull-Request-Stack erstellen';

  @override
  String createStackDialogBody(int count) {
    return 'Diese $count Pull Requests werden gestapelt, von unten nach oben:';
  }

  @override
  String get createStackInvalidSelection =>
      'Wähle mindestens zwei Pull Requests desselben Repositorys aus, um einen Stack zu erstellen';

  @override
  String get createStackNotAChain =>
      'Die ausgewählten Pull Requests bilden keine Kette: der Basis-Branch jedes PR muss der Head-Branch des vorherigen sein';

  @override
  String get createStackAlreadyStacked =>
      'Mindestens ein ausgewählter Pull Request ist bereits in einem Stack';

  @override
  String get stackCreated => 'Stack erstellt';

  @override
  String get stackCreationFailed => 'Der Stack konnte nicht erstellt werden';

  @override
  String get squashAndMerge => 'Squash and merge';

  @override
  String get createMergeCommit => 'Create a merge commit';

  @override
  String get rebaseAndMerge => 'Rebase and merge';

  @override
  String get mergeMethod => 'Merge-Methode';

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
  String get markReadyForReview => 'Bereit zur Überprüfung';

  @override
  String get markReadyForReviewConfirm =>
      'Dieser Pull Request verlässt den Entwurfsstatus. Prüfer werden benachrichtigt, erforderliche Checks steuern ab jetzt das Mergen und jede Automatisierung, die auf fertige Pull Requests wartet, läuft an.';

  @override
  String get convertToDraft => 'In Entwurf umwandeln';

  @override
  String get convertToDraftConfirm =>
      'Dieser Pull Request wird wieder zum Entwurf. Seine ausstehenden Überprüfungsanfragen werden verworfen und er kann nicht zusammengeführt werden, bis du ihn erneut als bereit markierst.';

  @override
  String get pullRequestMarkedReady =>
      'Pull Request als bereit zur Überprüfung markiert';

  @override
  String get pullRequestConvertedToDraft =>
      'Pull Request in Entwurf umgewandelt';

  @override
  String failedToMarkPrReady(String error) {
    return 'Markieren als bereit zur Überprüfung fehlgeschlagen: $error';
  }

  @override
  String failedToConvertPrToDraft(String error) {
    return 'Umwandeln in Entwurf fehlgeschlagen: $error';
  }

  @override
  String get checksFailing => 'Prüfungen fehlgeschlagen';

  @override
  String get reviewsPending => 'Some reviews are pending';

  @override
  String get mergeConflictsWithBase =>
      'Dieser Branch hat Konflikte, die gelöst werden müssen';

  @override
  String get branchOutOfDateWithBase =>
      'Dieser Branch ist nicht auf dem Stand des Basis-Branch';

  @override
  String get mergeBlockedByBranchProtection =>
      'Der Branch-Schutz blockiert diesen Merge';

  @override
  String get confirm => 'Bestätigen';

  @override
  String get trustedSitesSectionTitle => 'Vertrauenswürdige Sites';

  @override
  String get trustedSitesEmpty =>
      'Keine vertrauenswürdigen Sites. Fügen Sie eine Domain hinzu, um die Blockierung dort zu deaktivieren.';

  @override
  String get addTrustedSite => 'Vertrauenswürdige Site hinzufügen';

  @override
  String get removeTrustedSite => 'Entfernen';

  @override
  String get disableBlockingForThisSite =>
      'Blockierung auf dieser Site deaktivieren';

  @override
  String get enableBlockingForThisSite =>
      'Blockierung auf dieser Site aktivieren';

  @override
  String get enterDomainHint => 'z. B. beispiel.com';

  @override
  String get invalidDomain =>
      'Geben Sie eine gültige Domain ein (z. B. beispiel.com)';

  @override
  String get pageLoadTimedOut =>
      'Seitenladezeit überschritten. Neu laden oder im Browser öffnen.';

  @override
  String get pipelinesScreenTitle => 'Pipelines';

  @override
  String get pipelinesScreenSubtitle =>
      'Declarative multi-step agent workflows';

  @override
  String get pipelinesRunPipeline => 'Pipeline ausführen';

  @override
  String get pipelineRunLauncherTitle => 'Pipeline ausführen';

  @override
  String get pipelineRunSubtitle =>
      'Wähle eine Pipeline und fülle ihre Eingaben aus, um eine Ausführung zu starten.';

  @override
  String get pipelineRunNoInputsBadge => 'Keine Eingaben';

  @override
  String pipelineRunInputsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Eingaben',
      one: '1 Eingabe',
    );
    return '$_temp0';
  }

  @override
  String get pipelineRunNoInputs => 'Diese Pipeline benötigt keine Eingaben.';

  @override
  String get pipelineRunSubmit => 'Pipeline ausführen';

  @override
  String get pipelineRunCouldNotStart =>
      'Ausführung konnte nicht gestartet werden.';

  @override
  String pipelineRunStarted(String name) {
    return '$name gestartet';
  }

  @override
  String get pipelineRunEmptyTitle => 'Keine Pipelines zum Ausführen bereit';

  @override
  String get pipelineRunEmptyHint =>
      'Aktiviere eine Pipeline und schalte die manuelle Ausführung in ihrem Editor ein, um sie hier zu starten.';

  @override
  String get pipelineRunManagePipelines => 'Pipelines verwalten';

  @override
  String get pipelineRunSettingsConcurrencyTitle => 'Parallelität';

  @override
  String get pipelineRunSettingsMaxParallel => 'Max. parallele Läufe';

  @override
  String get pipelineRunSettingsMaxParallelHelp =>
      'Leer lassen für unbegrenzt. Weitere Läufe warten in einer Warteschlange und starten, sobald ein Platz frei wird.';

  @override
  String get pipelineRunSettingsMaxParallelHint => 'Unbegrenzt';

  @override
  String get pipelineRunSettingsMaxParallelInvalid =>
      'Geben Sie eine ganze Zahl ab 1 ein oder lassen Sie das Feld für unbegrenzt leer.';

  @override
  String get pipelineRunSettingsCostCap => 'Kostenobergrenze pro Lauf';

  @override
  String get pipelineRunSettingsCostCapHint => 'Keine Obergrenze';

  @override
  String get pipelineRunSettingsCostCapHelp =>
      'In Dollar. Ein Lauf, der sie erreicht, wird zurückgehalten, bis jemand die Obergrenze erhöht. Leer lassen für keine Obergrenze.';

  @override
  String pipelineRunSettingsCostCapInvalid(String ceiling) {
    return 'Gib einen Betrag über null bis $ceiling ein oder lass das Feld leer.';
  }

  @override
  String get pipelineRunSettingsInputsTitle => 'Eingaben';

  @override
  String get pipelineRunSettingsAddInput => 'Eingabe hinzufügen';

  @override
  String get pipelineRunSettingsNoInputs => 'Noch keine Eingaben.';

  @override
  String get pipelineInputEditTitle => 'Eingabefeld';

  @override
  String get pipelineInputKeyLabel => 'Schlüssel';

  @override
  String get pipelineInputKeyHelp =>
      'Statusschlüssel, unter dem der Wert gespeichert wird (z. B. repo_full_name).';

  @override
  String get pipelineInputLabelLabel => 'Bezeichnung';

  @override
  String get pipelineInputTypeLabel => 'Typ';

  @override
  String get pipelineInputOptionsLabel => 'Optionen (durch Kommas getrennt)';

  @override
  String get pipelineInputDefaultLabel => 'Standardwert';

  @override
  String get pipelineInputPlaceholderLabel => 'Platzhalter';

  @override
  String get pipelineInputHelpLabel => 'Hilfetext';

  @override
  String get pipelineInputRequiredLabel => 'Erforderlich';

  @override
  String get pipelineInputTypeText => 'Text';

  @override
  String get pipelineInputTypeMultiline => 'Mehrzeiliger Text';

  @override
  String get pipelineInputTypeNumber => 'Zahl';

  @override
  String get pipelineInputTypeBoolean => 'Schalter';

  @override
  String get pipelineInputTypeSelect => 'Auswahl';

  @override
  String get pipelineRunsEmpty => 'No pipeline runs yet';

  @override
  String get pipelineRunsEmptyHint =>
      'Klicke auf „Pipeline ausführen“, um eine zu starten.';

  @override
  String get pipelinesNoSteps => 'No steps recorded yet';

  @override
  String get pipelinesNoActiveWorkspace =>
      'Wähle einen Arbeitsbereich, um seine Pipelines anzuzeigen';

  @override
  String pipelinesLoadError(String error) {
    return 'Pipelines konnten nicht geladen werden: $error';
  }

  @override
  String pipelinesRunFailed(String error) {
    return 'Pipeline konnte nicht gestartet werden: $error';
  }

  @override
  String get pipelineStatusPending => 'Pending';

  @override
  String get pipelineStatusQueued => 'In Warteschlange';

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
    return '$completed von $total Schritten';
  }

  @override
  String get pipelineStepStarted => 'Gestartet';

  @override
  String get pipelineStepFinished => 'Abgeschlossen';

  @override
  String get pipelineStepDurationLabel => 'Dauer';

  @override
  String get pipelineStepError => 'Fehler';

  @override
  String get pipelineStepInput => 'Eingabe';

  @override
  String get pipelineStepOutput => 'Ausgabe';

  @override
  String get pipelineStepNotExecuted => 'Noch nicht ausgeführt';

  @override
  String pipelineRunFailedAtStep(String step) {
    return 'Fehlgeschlagen bei $step';
  }

  @override
  String get pipelineRunTriggerManual => 'Manuell';

  @override
  String get pipelineStepSkippedReason => 'Übersprungen';

  @override
  String get pipelineStepPriorAttempts => 'Vorherige Versuche';

  @override
  String get pipelineStepAttemptLabel => 'Versuch';

  @override
  String pipelineStepAttemptN(int number) {
    return 'Versuch $number';
  }

  @override
  String get pipelineStepAttemptInterrupted => 'Unterbrochen';

  @override
  String get pipelineRunColumnPipeline => 'Pipeline';

  @override
  String get pipelineRunColumnDuration => 'Dauer';

  @override
  String get pipelineRunQueueNext => 'Nächste';

  @override
  String pipelineRunQueuePosition(int position) {
    return '$position. in Warteschlange';
  }

  @override
  String get pipelineRunColumnStarted => 'Gestartet';

  @override
  String pipelineRunRerunAgo(String time) {
    return 'Erneut ausgeführt $time';
  }

  @override
  String pipelineRunAttempt(int number) {
    return 'Versuch $number';
  }

  @override
  String get pipelineRunAttempts => 'Versuche';

  @override
  String pipelineRunAttemptOf(int number, int total) {
    return 'Versuch $number von $total';
  }

  @override
  String get pipelineRunLatestAttempt => 'Neuester Versuch';

  @override
  String pipelineRunFirstStarted(String time) {
    return 'erster Start $time';
  }

  @override
  String get pipelineRunFilterAll => 'Alle';

  @override
  String get pipelineRunFilterEmpty =>
      'Keine Ausführungen entsprechen diesem Filter';

  @override
  String get relativeJustNow => 'gerade eben';

  @override
  String relativeMinutesAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'vor $count Min.',
      one: 'vor 1 Min.',
    );
    return '$_temp0';
  }

  @override
  String relativeHoursAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'vor $count Stunden',
      one: 'vor 1 Stunde',
    );
    return '$_temp0';
  }

  @override
  String relativeDaysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'vor $count Tagen',
      one: 'vor 1 Tag',
    );
    return '$_temp0';
  }

  @override
  String get pipelinesNav => 'Pipelines';

  @override
  String get pipelinesTitle => 'Pipelines';

  @override
  String get pipelinesSubtitle =>
      'Drag-and-Drop-Editor für Pipelines, die Agentenläufe, Prüfungen und Genehmigungen verketten.';

  @override
  String get pipelinesNew => 'Neue Pipeline';

  @override
  String get pipelinesEmpty =>
      'Noch keine Pipelines. Erstelle eine, um zu beginnen.';

  @override
  String get pipelineBuiltInBadge => 'Integriert';

  @override
  String get pipelineDuplicate => 'Duplizieren';

  @override
  String pipelineCopyName(String name) {
    return '$name (Kopie)';
  }

  @override
  String get pipelineMoreActions => 'Weitere Aktionen';

  @override
  String get pipelineReadOnlyNotice =>
      'Integrierte Pipelines sind schreibgeschützt. Dupliziere diese, um Änderungen vorzunehmen.';

  @override
  String get pipelineAlwaysOn =>
      'Immer aktiv. Andere Funktionen hängen von dieser Pipeline ab.';

  @override
  String get pipelineTriggerLabel => 'Auslöser';

  @override
  String get pipelineDeleteConfirmTitle => 'Pipeline löschen?';

  @override
  String pipelineDeleteConfirmBody(String name) {
    return 'Pipeline $name löschen? Das kann nicht rückgängig gemacht werden.';
  }

  @override
  String get pipelineEditorSubtitle =>
      'Ziehe Knotentypen aus der Seitenleiste auf die Leinwand und verbinde sie.';

  @override
  String get unsavedChanges => 'Nicht gespeicherte Änderungen';

  @override
  String get nodeLibraryTitle => 'Knotenbibliothek';

  @override
  String get nodeLibraryHint =>
      'Ziehe einen Eintrag auf die Leinwand, um einen Knoten hinzuzufügen.';

  @override
  String get editorEmptyCanvas =>
      'Ziehe einen Knoten aus der Bibliothek, um zu beginnen.';

  @override
  String get pipelineWhenThisHappens => 'Wenn dies passiert';

  @override
  String get pipelineDoThis => 'Dies tun';

  @override
  String get pipelineTidyUp => 'Layout aufräumen';

  @override
  String get pipelineEditorHint =>
      'Schritte zum Anordnen ziehen · Anfasser zum Verbinden ziehen';

  @override
  String get pipelineRemoveConnection => 'Verbindung entfernen';

  @override
  String get pipelineDragToConnect => 'Ziehen zum Verbinden';

  @override
  String get pipelineNewDefaultName => 'Neue Pipeline';

  @override
  String get nodeCategoryTriggers => 'Auslöser';

  @override
  String get triggerEventWebhook => 'Webhook';

  @override
  String get pipelineAddTrigger => 'Auslöser hinzufügen';

  @override
  String get nodeConfigTitle => 'Knoten-Konfiguration';

  @override
  String get nodeConfigLabel => 'Bezeichnung';

  @override
  String get nodeSectionSubPipeline => 'Sub-Pipeline';

  @override
  String get nodeConfigCallPipeline => 'Auszuführende Pipeline';

  @override
  String get nodeConfigCallPipelineHint => 'Pipeline auswählen…';

  @override
  String get nodeConfigCallPipelineMissing =>
      'Dieser Schritt braucht eine Pipeline zum Ausführen.';

  @override
  String get nodeConfigCallNoPipeline => 'Keine Pipeline ausgewählt';

  @override
  String get nodeConfigCallInputsHelp =>
      'Womit die Pipeline startet. Schreibe einen Wert oder einen Platzhalter in doppelten geschweiften Klammern, um einen Wert aus diesem Lauf zu übergeben. Ein Platzhalter allein übergibt den Wert unverändert, eine Liste bleibt also eine Liste. Diese haben Vorrang vor Eingabeschlüsseln mit demselben Namen.';

  @override
  String get nodeConfigCallInputName => 'Eingabename';

  @override
  String get nodeConfigCallInputValue => 'Wert';

  @override
  String get pipelineNodeSectionPrompt => 'Prompt';

  @override
  String get pipelineAgentsSection => 'Agenten';

  @override
  String get pipelineAgentsNoneLinked =>
      'Kein Agent-Knoten ist verknüpft. Ziehen Sie vom Anschluss eines Agent-Knotens zur unteren Kante dieses Knotens, um einen zu verknüpfen.';

  @override
  String pipelineAgentsResolved(String model, String skills) {
    return 'Läuft mit: $model · $skills';
  }

  @override
  String get pipelineAgentModelWorkspaceDefault =>
      'Standardmodell des Workspace';

  @override
  String get pipelineAgentModelUnsetDefault => 'Standardmodell des Workspace';

  @override
  String get pipelineAgentModelUnsetLinked => 'Modell der verknüpften Agenten';

  @override
  String get pipelineAgentSkillsAllShort => 'alle Skills';

  @override
  String pipelineAgentSkillsSome(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Skills',
      one: '1 Skill',
      zero: 'keine Skills',
    );
    return '$_temp0';
  }

  @override
  String get pipelineAgentDefineHere => 'Hier definieren';

  @override
  String get pipelineAgentDefineHereHelp =>
      'Wirkt zusätzlich zu den verknüpften Agent-Knoten: Der Prompt steht nach ihrem, das Modell hat Vorrang, und die Skills kommen zu ihren hinzu.';

  @override
  String get pipelineAgentsNotAnAgent => 'Kein Agent-Knoten dieser Pipeline';

  @override
  String get pipelineAgentsMoveUp => 'Nach oben';

  @override
  String get pipelineAgentsMoveDown => 'Nach unten';

  @override
  String get pipelineAgentsOpen => 'Knoten anzeigen';

  @override
  String get pipelineAgentsUnlink => 'Verknüpfung lösen';

  @override
  String get pipelineAgentNodeTitle => 'Agent';

  @override
  String get pipelineAgentEyebrow => 'Agent';

  @override
  String get pipelineAgentDragToLink =>
      'Zu einem Knoten ziehen, um diesen Agenten zu verknüpfen';

  @override
  String pipelineAgentTileSemantics(String name) {
    return 'Agent-Knoten $name';
  }

  @override
  String pipelineAgentTileSubtitle(String model, String skills) {
    return '$model · $skills';
  }

  @override
  String get pipelineAgentUsedBy => 'Verknüpft mit';

  @override
  String get pipelineAgentUsedByNone =>
      'Noch kein Knoten führt diesen Agenten aus.';

  @override
  String get pipelineAgentName => 'Name';

  @override
  String get pipelineAgentNameHint => 'Prüfer';

  @override
  String get pipelineAgentPrompt => 'Anweisungen';

  @override
  String get pipelineAgentPromptHelp =>
      'Wer der Agent ist und wie er arbeitet. Sie steht vor dem Prompt jedes Knotens, der ihn ausführt.';

  @override
  String get pipelineAgentPromptHint =>
      'Prüft Pull Requests auf Korrektheit und Sicherheit.';

  @override
  String get pipelineAgentModel => 'Modell';

  @override
  String get pipelineAgentSkills => 'Skills';

  @override
  String get pipelineAgentSkillsAll => 'Alle Skills anbieten';

  @override
  String get pipelineAgentSkillsAllHelp =>
      'Schließt später hinzugefügte Skills ein.';

  @override
  String get pipelineAgentSkillsSearch => 'Skills suchen';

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
      other: '$selectedString von $totalString ausgewählt',
      one: '$selectedString von 1 ausgewählt',
    );
    return '$_temp0';
  }

  @override
  String get pipelineAgentSkillsSelectAll => 'Alle auswählen';

  @override
  String get pipelineAgentSkillsSelectNone => 'Keine auswählen';

  @override
  String get pipelineAgentSkillsWorkspaceGroup => 'Workspace';

  @override
  String get pipelineAgentSkillsWorkspaceEmpty =>
      'Keine Workspace-Skills installiert.';

  @override
  String get pipelineAgentSkillsMissingGroup => 'Nicht mehr verfügbar';

  @override
  String get pipelineIssueAgentMissing =>
      'Dieser Knoten führt einen Agenten aus, nennt aber keinen. Verknüpfen Sie einen Agent-Knoten oder definieren Sie hier einen.';

  @override
  String pipelineIssueAgentRefInvalid(String name) {
    return 'Verknüpft „$name“, das kein Agent-Knoten dieser Pipeline ist.';
  }

  @override
  String get pipelineIssueAgentNodeEmpty =>
      'Dieser Agent-Knoten definiert nichts. Geben Sie ihm Anweisungen, ein Modell oder Skills.';

  @override
  String get pipelineIssueAgentNodeUnlinked =>
      'Kein Knoten führt diesen Agenten aus. Verknüpfen Sie ihn mit einem Knoten, der einen Agenten ausführt, oder entfernen Sie ihn.';

  @override
  String get pipelineIssueAgentLinkMisplaced =>
      'Dieser Knoten führt keinen Agenten aus, daher kann er keinen verknüpfen oder definieren.';

  @override
  String get pipelineIssueAgentNodeWired =>
      'Ein Agent-Knoten läuft nie im Ablauf. Verknüpfen Sie ihn mit dem Agenten-Eingang eines Knotens, statt ihn zu verdrahten.';

  @override
  String pipelineIssueAgentSkillInvalid(String ref) {
    return '„$ref“ ist keine Skill-Referenz.';
  }

  @override
  String get pipelineIssueAgentModelIncomplete =>
      'Wählen Sie Modell und Anbieter gemeinsam aus.';

  @override
  String get pipelineIssueError => 'Fehler';

  @override
  String get pipelineIssueWarning => 'Warnung';

  @override
  String pipelineIssuesBlocking(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Knoten zu beheben',
      one: '1 Knoten zu beheben',
    );
    return '$_temp0';
  }

  @override
  String pipelineIssuesWarnings(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Knoten zu prüfen',
      one: '1 Knoten zu prüfen',
    );
    return '$_temp0';
  }

  @override
  String modelFieldOption(String name, String lane) {
    return '$name · $lane';
  }

  @override
  String modelFieldUnavailable(String ref) {
    return '$ref (nicht verfügbar)';
  }

  @override
  String get modelFieldLabel => 'Modell';

  @override
  String get nodeSectionGoal => 'Budget und Vertrag';

  @override
  String get nodeSectionData => 'Eingaben und Ausgabe';

  @override
  String get nodeSectionFlow => 'Startbedingungen';

  @override
  String get nodeSectionFailure => 'Zeitlimit und Wiederholungen';

  @override
  String get nodeSectionOutputRules => 'Ausgaberegeln';

  @override
  String get nodeSectionRetention => 'Aufbewahrung';

  @override
  String get nodeSectionFilter => 'Filter';

  @override
  String get triggerSectionTiming => 'Zeitsteuerung';

  @override
  String get triggerSectionEndpoint => 'Endpunkt';

  @override
  String nodeSectionSetCount(int count) {
    return '$count gesetzt';
  }

  @override
  String get nodeConfigStartWhen => 'Starten, wenn';

  @override
  String get nodeConfigStartWhenAny => 'Ein eingehender Schritt endet';

  @override
  String get nodeConfigStartWhenAll => 'Alle eingehenden Schritte sind beendet';

  @override
  String nodeConfigRoomFromNode(String node) {
    return 'Geöffnet von $node';
  }

  @override
  String get nodeConfigRoomHint => 'Bereich auswählen…';

  @override
  String get nodeConfigRoomHelp =>
      'Hier arbeiten die Agents dieses Knotens: der Bereich, den ein Knoten „Open conversation“ für den Lauf öffnet, oder ein bestehender Bereich.';

  @override
  String get nodeConfigRoomMissing =>
      'Dieser Knoten braucht einen Bereich. Füge davor einen Knoten „Open conversation“ hinzu oder wähle einen bestehenden Bereich.';

  @override
  String get nodeSectionNotification => 'Benachrichtigung';

  @override
  String get nodeConfigNotifyTitle => 'Titel';

  @override
  String get nodeConfigNotifyTitleHint => 'Pipeline abgeschlossen';

  @override
  String get nodeConfigNotifyMessage => 'Nachricht';

  @override
  String get nodeSectionLoop => 'Schleife';

  @override
  String get nodeConfigLoopList => 'Zu durchlaufende Liste';

  @override
  String get nodeConfigLoopListHelp =>
      'Der State-Schlüssel, der die Liste enthält. Der Knoten führt seinen Agent einmal pro Element aus.';

  @override
  String get nodeConfigLoopItem => 'Elementname';

  @override
  String get nodeConfigLoopItemHelp =>
      'Wie jedes Element im Prompt heißt, als Platzhalter in doppelten geschweiften Klammern. Leer lassen, um item zu verwenden.';

  @override
  String get nodeConfigInputKeys => 'Eingabeschlüssel (kommagetrennt)';

  @override
  String get nodeConfigInputKeysHelp =>
      'State-Schlüssel, die dieser Knoten konsumiert. Werden für die Platzhalter-Substitution im Prompt verwendet.';

  @override
  String get nodeConfigRepos => 'Zu klonende Repositories';

  @override
  String get nodeConfigReposHelp =>
      'Repositories, die geklont und code-indiziert werden, wenn dieser Knoten seine Konversation startet. Alle auszuwählen klont sie alle (Vorgabe).';

  @override
  String get nodeConfigRepoBranchHint => 'Branch (Standard)';

  @override
  String get nodeConfigRepoBranchHelp =>
      'Der Branch, von dem jede Kopie abzweigt. Leer lassen für den Standard-Branch des Repositorys — die Arbeitskopie bekommt einen eigenen Branch, sodass nichts, was ein Agent committet, auf diesem landet.';

  @override
  String nodeConfigReposDynamic(String entries) {
    return 'Dynamische Einträge beibehalten: $entries';
  }

  @override
  String get nodeConfigCreateConversation => 'Darin eine Unterhaltung öffnen';

  @override
  String get nodeConfigCreateConversationHelp =>
      'Lass dies aus, wenn mehrere Agentenknoten folgen — jeder öffnet seinen eigenen benannten Verlauf. Schalte es ein, wenn ein einzelner Agentenknoten folgt, damit der Raum nie eine Unterhaltung ohne Titel daneben zeigt.';

  @override
  String get nodeConfigConversationTitle => 'Name der Unterhaltung';

  @override
  String get nodeConfigConversationTitleHelp =>
      'Gib dem nachgelagerten Agentenknoten denselben Namen, dann arbeiten beide in einem Verlauf. Standardmäßig die Beschriftung des Knotens.';

  @override
  String get nodeConfigSpaceName => 'Name des Raums';

  @override
  String get nodeConfigSpaceNameHelp =>
      'Wie der Raum heißt, den dieser Knoten öffnet. Unterstützt dieselben Zustands-Platzhalter wie ein Prompt. Leer lassen, um die Beschriftung des Knotens zu verwenden.';

  @override
  String get nodeConfigSpaceNameHint => 'Prüfung von pr_number';

  @override
  String get nodeConfigStreamTitle => 'Name der Unterhaltung';

  @override
  String get nodeConfigStreamTitleHelp =>
      'Der benannte Strang, in dem der Agent dieses Knotens im Raum arbeitet. Unterstützt dieselben Zustands-Platzhalter wie ein Prompt. Bleibt er leer, landet der Zug in der ständigen Unterhaltung des Raums, wo ein Fan-out jeden Agenten verschränkt.';

  @override
  String get nodeConfigConversationTitleHint => 'Architekturanalyse';

  @override
  String get nodeConfigOutputKey => 'Ausgabeschlüssel';

  @override
  String nodeConfigOutputKeyHelp(String reference) {
    return 'Spätere Schritte lesen ihn als $reference.';
  }

  @override
  String get variableInsert => 'Variable einfügen';

  @override
  String get variableNoMatch => 'Keine Variable passt';

  @override
  String get variableSourceStep => 'Schrittausgaben';

  @override
  String get variableSourceInput => 'Eingaben der Ausführung';

  @override
  String get variableSourceTrigger => 'Auslöser';

  @override
  String get variableSourceRun => 'Jede Ausführung';

  @override
  String get variableSourceLoop => 'Diese Schleife';

  @override
  String variableFromStep(String step) {
    return 'Vom Schritt $step geschrieben';
  }

  @override
  String variableFromTrigger(String trigger) {
    return 'Vom Auslöser $trigger gesendet';
  }

  @override
  String get variableFromTriggerAny => 'Vom Auslöser gesendet';

  @override
  String variableFromInput(String input) {
    return 'Die Ausführungseingabe $input, bei einer manuellen Ausführung ausgefüllt';
  }

  @override
  String get variableFromRun => 'Für jede Ausführung gesetzt';

  @override
  String get variableFromLoop =>
      'Das Element, das diese Schleife gerade bearbeitet';

  @override
  String get variableMayBeMissing =>
      'Nicht jede Ausführung hat sie. Fehlt sie, wird sie als leer gelesen.';

  @override
  String get variableUnknown =>
      'Nichts vor diesem Schritt liefert sie. Sie wird als leer gelesen.';

  @override
  String get variableUnverified =>
      'Für diesen Schritt nicht aufgeführt. Sie wird als leer gelesen, sofern der Auslöser sie nicht sendet.';

  @override
  String variableNotUpstream(String step) {
    return 'Der Schritt $step schreibt sie, läuft aber nicht vor diesem. Verbinde diesen Schritt weiter oben.';
  }

  @override
  String variableFieldWarning(String names) {
    return 'Hier nicht verfügbar: $names';
  }

  @override
  String get variableTypeText => 'Text';

  @override
  String get variableTypeNumber => 'Zahl';

  @override
  String get variableTypeBoolean => 'Wahr oder falsch';

  @override
  String get variableTypeList => 'Liste';

  @override
  String get variableTypeObject => 'Objekt';

  @override
  String get nodeConfigPrompt => 'Prompt-Vorlage';

  @override
  String get nodeConfigPromptHelp =>
      'Verwende Platzhalter in doppelten geschweiften Klammern, um Werte aus dem State zur Laufzeit einzusetzen.';

  @override
  String get nodeConfigScript => 'Bash-Skript';

  @override
  String get nodeConfigScriptHelp =>
      'Wird mit bash -c in der Betriebssystem-Sandbox ausgeführt. GH_TOKEN und GITHUB_TOKEN enthalten ein schreibgeschütztes Token für das verknüpfte Repository. Platzhalter werden vor der Ausführung maskiert und ersetzt.';

  @override
  String nodeConfigRouteKeyFrom(String source) {
    return 'Routing-Schlüssel von $source';
  }

  @override
  String get conditionSectionTitle => 'Bedingung';

  @override
  String get conditionMode => 'Modus';

  @override
  String get conditionModeFilesAny => 'Datei(en) vorhanden — beliebige';

  @override
  String get conditionModeFilesAll => 'Dateien vorhanden — alle';

  @override
  String get conditionModeComparison => 'Vergleich';

  @override
  String get conditionModeSwitch => 'Verzweigung';

  @override
  String get conditionFilePaths => 'Dateipfade';

  @override
  String get conditionFilePathsAnyHelp =>
      'Ein Pfad pro Zeile, relativ zum Basisverzeichnis. Gibt true zurück, wenn einer existiert.';

  @override
  String get conditionFilePathsAllHelp =>
      'Ein Pfad pro Zeile, relativ zum Basisverzeichnis. Gibt true nur zurück, wenn alle existieren.';

  @override
  String get conditionBaseKey => 'Schlüssel des Basisverzeichnisses';

  @override
  String get conditionBaseKeyHelp =>
      'Status-Schlüssel mit dem Verzeichnis, gegen das Pfade aufgelöst werden (Standard repo_local_path).';

  @override
  String get conditionRecursive => 'Unterverzeichnisse durchsuchen';

  @override
  String get conditionNegate => 'Umkehren: true, wenn nicht vorhanden';

  @override
  String get conditionLeft => 'Linker Wert';

  @override
  String get conditionOperator => 'Operator';

  @override
  String get conditionRight => 'Rechter Wert';

  @override
  String get conditionSwitchKey => 'Nach Status-Schlüssel verzweigen';

  @override
  String get conditionCases => 'Fälle (durch Komma getrennt)';

  @override
  String get conditionCasesHelp =>
      'Routing-Schlüssel, die der Reihe nach mit dem Wert verglichen werden.';

  @override
  String get conditionDefaultCase => 'Standardfall';

  @override
  String get triggerManualHelp =>
      'Auf der Ausführungsseite anzeigen und manuell starten.';

  @override
  String get triggerKindSchedule => 'Nach Zeitplan';

  @override
  String get triggerScheduleExprLabel => 'Zeitplan (cron oder every:Sekunden)';

  @override
  String get triggerTimezoneLabel => 'Zeitzone (optional)';

  @override
  String get triggerCatchUpLabel => 'Bei verpassten Läufen';

  @override
  String get triggerCatchUpRunOnce => 'Einmal ausführen';

  @override
  String get triggerCatchUpSkip => 'Überspringen';

  @override
  String get syncHealthTitle => 'Sync-Status';

  @override
  String get syncHealthNeverSynced => 'Nie synchronisiert';

  @override
  String get syncOutcomeOk => 'Synchronisiert';

  @override
  String get syncOutcomeFailed => 'Fehlgeschlagen';

  @override
  String get syncOutcomeSkipped => 'Übersprungen';

  @override
  String syncHealthFailedStreak(int count) {
    return '$count aufeinanderfolgende Fehler';
  }

  @override
  String get triggerWebhookHelp =>
      'Eine signierte Webhook-URL wird erzeugt. Externe Systeme senden ein POST, um diese Pipeline zu starten.';

  @override
  String get triggerWebhookPathLabel => 'Webhook-Pfad';

  @override
  String get triggerMatchStatusLabel => 'Nur wenn der Status ist';

  @override
  String get triggerSummaryNone => 'Keine Auslöser';

  @override
  String triggerEverySeconds(int seconds) {
    return 'Alle ${seconds}s';
  }

  @override
  String get triggerEventManual => 'Manueller Lauf';

  @override
  String get triggerEventSchedule => 'Zeitplan';

  @override
  String get triggerEventPrStatusChanged => 'PR-Status geändert';

  @override
  String get triggerEventExternalPr => 'Externe PR geöffnet';

  @override
  String get triggerEventPrPublished => 'PR veröffentlicht';

  @override
  String get triggerEventPrMerged => 'PR zusammengeführt';

  @override
  String get triggerEventRepoAdded => 'Repository hinzugefügt';

  @override
  String get triggerEventCodeGraphWatch => 'Dateiänderung';

  @override
  String pipelineRunCauseChangedFiles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count geänderte Dateien',
      one: '1 geänderte Datei',
    );
    return '$_temp0';
  }

  @override
  String pipelineRunCauseMorePaths(int count) {
    return '+$count weitere';
  }

  @override
  String get pipelineRunCauseRescan => 'Auf der Festplatte geändert';

  @override
  String get pipelineRunCauseInitial => 'Erste Indizierung dieser Arbeitskopie';

  @override
  String get triggerEventMessageReceived => 'Nachricht empfangen';

  @override
  String get triggerEventTicketCompleted => 'Aufgabe abgeschlossen';

  @override
  String get triggerEventTicketFailed => 'Aufgabe fehlgeschlagen';

  @override
  String get triggerEventTicketCancelled => 'Aufgabe abgebrochen';

  @override
  String get triggerEventBudgetCrossed => 'Budgetschwelle überschritten';

  @override
  String get nodeLibrarySearchHint => 'Knoten suchen';

  @override
  String get nodeLibraryNoMatches => 'Keine passenden Knoten';

  @override
  String get nodeCategoryFlow => 'Ablauf und Logik';

  @override
  String get nodeCategoryPr => 'PR-Review';

  @override
  String get nodeCategoryAgents => 'Agenten';

  @override
  String get nodeCategoryMessaging => 'Nachrichten';

  @override
  String get nodeCategoryCode => 'Code';

  @override
  String get triggerDisabledTag => 'aus';

  @override
  String get pipelineInputTypeRepo => 'Repository';

  @override
  String get pipelineRunNoRepos =>
      'Noch keine Repositorys in diesem Workspace.';

  @override
  String get ticketingProvider => 'Ticketing-Anbieter';

  @override
  String get connectGitHubAndTicketing =>
      'Verbinde einen Code-Host, damit Control Center deine Pull Requests, Issues und Reviews lesen kann. Zugangsdaten liegen auf deinem Server, nie auf diesem Rechner.';

  @override
  String get triggerEventTicketAssigned => 'Ticket zugewiesen';

  @override
  String get triggerEventTicketCreated => 'Ticket erstellt';

  @override
  String get triggerEventTicketStatusChanged => 'Ticket-Status geändert';

  @override
  String get triggerEventMeetingRecordingStopped => 'Meeting-Aufnahme beendet';

  @override
  String get triggerEventSkillUpdated => 'Fähigkeit aktualisiert';

  @override
  String get triggerEventSpaceDeleted => 'Bereich gelöscht';

  @override
  String get triggerEventSpaceArchived => 'Bereich archiviert';

  @override
  String get triggerEventSpaceProvisioningChanged =>
      'Bereichsbereitstellung geändert';

  @override
  String get triggerEventPrHeadChanged => 'PR-Head geändert';

  @override
  String get triggerEventEnvironmentStatusChanged => 'Umgebungsstatus geändert';

  @override
  String get triggerEventEnvironmentReady => 'Umgebung bereit';

  @override
  String get triggerEventEnvironmentDestroyed => 'Umgebung entfernt';

  @override
  String get triggerEventEnvironmentProcessExited => 'Umgebungsprozess beendet';

  @override
  String get triggerExternalPrHelp =>
      'Ein Pull Request, der auf dem Code-Host geöffnet wurde, nicht in Control Center.';

  @override
  String get triggerPrPublishedHelp =>
      'Ein Pull Request, der in Control Center oder von einem Agenten geöffnet wurde.';

  @override
  String get triggerPrStatusChangedHelp =>
      'Zusammengeführt, geschlossen, geöffnet, erneut geöffnet oder genehmigt. Status im Inspektor filtern.';

  @override
  String get triggerPrMergedHelp =>
      'Nur wenn der Pull Request zusammengeführt wird, nicht bei Schließen oder erneutem Öffnen.';

  @override
  String get triggerRepoAddedHelp =>
      'Ein Repository wird mit diesem Arbeitsbereich verknüpft.';

  @override
  String get triggerCodeGraphWatchHelp =>
      'Eine Datei in einem verknüpften Repository ändert sich auf der Festplatte.';

  @override
  String get triggerMessageReceivedHelp =>
      'Eine neue Nachricht trifft in einem Bereich ein.';

  @override
  String get triggerTicketCreatedHelp =>
      'Ein Ticket wird in diesem Arbeitsbereich erstellt.';

  @override
  String get triggerTicketStatusChangedHelp =>
      'Ein Ticket wechselt den Status.';

  @override
  String get triggerTicketCompletedHelp =>
      'Ein Ticket wird erfolgreich abgeschlossen.';

  @override
  String get triggerTicketFailedHelp =>
      'Ein Agentenlauf ist fehlgeschlagen und das Ticket wird als fehlgeschlagen markiert.';

  @override
  String get triggerTicketCancelledHelp =>
      'Ein Ticket wird abgebrochen und läuft nicht weiter.';

  @override
  String get triggerBudgetCrossedHelp =>
      'Ein Ausgabenlimit für den Arbeitsbereich wird überschritten.';

  @override
  String get triggerTicketAssignedHelp =>
      'Ein Ticket wird einer Person, einem Agenten oder einem Team zugewiesen.';

  @override
  String get triggerMeetingRecordingStoppedHelp =>
      'Eine Meetingaufnahme endet.';

  @override
  String get triggerSkillUpdatedHelp =>
      'Eine Fähigkeit wird installiert oder aktualisiert.';

  @override
  String get triggerSpaceDeletedHelp => 'Ein Gesprächsbereich wird gelöscht.';

  @override
  String get triggerSpaceArchivedHelp =>
      'Ein Gesprächsbereich wird archiviert.';

  @override
  String get triggerSpaceProvisioningChangedHelp =>
      'Die Bereitstellung der Worktrees eines Bereichs beginnt, endet oder schlägt fehl.';

  @override
  String get triggerPrHeadChangedHelp =>
      'Neue Commits werden in einen offenen Pull Request gepusht.';

  @override
  String get triggerEnvironmentStatusChangedHelp =>
      'Eine Bereichsumgebung wechselt in einen neuen Status.';

  @override
  String get triggerEnvironmentReadyHelp =>
      'Eine Bereichsumgebung ist gestartet und einsatzbereit.';

  @override
  String get triggerEnvironmentDestroyedHelp =>
      'Eine Bereichsumgebung wird abgebaut.';

  @override
  String get triggerEnvironmentProcessExitedHelp =>
      'Ein von einer Umgebung gestarteter Prozess wird beendet.';

  @override
  String get navTickets => 'Tickets';

  @override
  String get ticketsTitle => 'Tickets';

  @override
  String get newTicket => 'Neues Ticket';

  @override
  String get noTicketsYet => 'Noch keine Tickets';

  @override
  String get addCollaborator => 'Mitarbeiter hinzufügen';

  @override
  String get noCollaborators => 'Noch keine Mitarbeiter';

  @override
  String get linkedPullRequests => 'Verknüpfte Pull Requests';

  @override
  String get noLinkedPullRequests => 'Noch keine verknüpften Pull Requests';

  @override
  String get stopAgent => 'Agent stoppen';

  @override
  String get ticketProperties => 'Eigenschaften';

  @override
  String get ticketTabIssue => 'Ticket';

  @override
  String get ticketSelectPrompt =>
      'Wähle ein Ticket, um seine Details anzuzeigen';

  @override
  String get unassigned => 'Nicht zugewiesen';

  @override
  String get ticketStatusBacklog => 'Backlog';

  @override
  String get ticketStatusOpen => 'Zu erledigen';

  @override
  String get ticketStatusInProgress => 'In Bearbeitung';

  @override
  String get ticketStatusInReview => 'In Prüfung';

  @override
  String get ticketStatusDone => 'Erledigt';

  @override
  String get ticketStatusBlocked => 'Blockiert';

  @override
  String get ticketStatusFailed => 'Fehlgeschlagen';

  @override
  String get ticketStatusCancelled => 'Abgebrochen';

  @override
  String get notificationTicketAssigned => 'Ticket zugewiesen';

  @override
  String get notificationTicketStatusChanged => 'Ticket-Status geändert';

  @override
  String get priority => 'Priorität';

  @override
  String get status => 'Status';

  @override
  String get assignee => 'Zugewiesen an';

  @override
  String get labels => 'Labels';

  @override
  String get noLabelsYet => 'Noch keine Labels';

  @override
  String get clearLabels => 'Labels entfernen';

  @override
  String get pipelineStepAgentActivity => 'Agent-Aktivität';

  @override
  String get runStatusCompleted => 'Abgeschlossen';

  @override
  String get runStatusQueued => 'In Warteschlange';

  @override
  String get ticketDescription => 'Beschreibung';

  @override
  String get ticketPriorityNone => 'Keine';

  @override
  String get ticketPriorityUrgent => 'Dringend';

  @override
  String get ticketPriorityHigh => 'Hoch';

  @override
  String get ticketPriorityMedium => 'Mittel';

  @override
  String get ticketPriorityLow => 'Niedrig';

  @override
  String get ticketViewList => 'Liste';

  @override
  String get ticketViewBoard => 'Board';

  @override
  String get ticketTitlePlaceholder => 'Titel des Tickets';

  @override
  String get ticketDescriptionPlaceholder => 'Beschreibung hinzufügen…';

  @override
  String get createMore => 'Weitere erstellen';

  @override
  String selectedCount(int count) {
    return '$count ausgewählt';
  }

  @override
  String get clearSelection => 'Auswahl aufheben';

  @override
  String get bulkDeleteTitle => 'Tickets löschen';

  @override
  String bulkDeleteMessage(int count) {
    return '$count ausgewählte Tickets löschen? Das kann nicht rückgängig gemacht werden.';
  }

  @override
  String get assignTo => 'Zuweisen an…';

  @override
  String get notificationsTitle => 'Benachrichtigungen';

  @override
  String get notificationsTooltip => 'Benachrichtigungen';

  @override
  String get notificationsEmpty => 'Alles erledigt';

  @override
  String notificationsUnreadCount(int count) {
    return '$count ungelesen';
  }

  @override
  String get notificationsMarkRead => 'Als gelesen markieren';

  @override
  String get notificationsMarkUnread => 'Als ungelesen markieren';

  @override
  String get notificationsEntryActions => 'Benachrichtigungsaktionen';

  @override
  String get markAllRead => 'Alle als gelesen markieren';

  @override
  String get noWorkspace => 'Kein Arbeitsbereich';

  @override
  String get selectWorkspace => 'Arbeitsbereich auswählen';

  @override
  String get navMemory => 'Gedächtnis';

  @override
  String get memoryTabFacts => 'Fakten';

  @override
  String get memoryTabPolicies => 'Richtlinien';

  @override
  String get memoryGraphShowFacts => 'Fakten anzeigen';

  @override
  String get memoryGraphHideFacts => 'Fakten ausblenden';

  @override
  String get memoryGraphExpandAll => 'Alle Fakten anzeigen';

  @override
  String get memoryGraphCollapseAll => 'Alle Fakten ausblenden';

  @override
  String get memoryTabGraph => 'Wissensgraph';

  @override
  String get memoryNoWorkspace =>
      'Wähle einen Arbeitsbereich, um sein Gedächtnis anzuzeigen.';

  @override
  String get searchArticles => 'Artikel suchen';

  @override
  String get filterAll => 'Alle';

  @override
  String get filterUnread => 'Ungelesen';

  @override
  String get filterSaved => 'Gespeichert';

  @override
  String get saveArticle => 'Artikel speichern';

  @override
  String get removeFromSaved => 'Aus Gespeicherten entfernen';

  @override
  String get filterBySource => 'Nach Quelle filtern';

  @override
  String get viewAsList => 'Listenansicht';

  @override
  String get viewAsGrid => 'Rasteransicht';

  @override
  String get noMatchingArticles => 'Keine passenden Artikel';

  @override
  String get noMatchingArticlesBody =>
      'Versuche eine andere Suche oder einen anderen Quellenfilter.';

  @override
  String get allCaughtUp => 'Alles erledigt';

  @override
  String get allCaughtUpBody =>
      'Keine ungelesenen Artikel — schau später wieder vorbei.';

  @override
  String get openArticlesInAppDescription =>
      'Links im integrierten Reader statt im Standardbrowser öffnen.';

  @override
  String get blockAdsTrackersDescription =>
      'Werbung, Tracker und Cookie-Banner aus Artikeln entfernen, die du im Reader öffnest.';

  @override
  String get agentQuestionHeader => 'Frage an dich';

  @override
  String get agentQuestionAnsweredLabel => 'Beantwortet';

  @override
  String get agentQuestionFreeformHint => 'Gib deine Antwort ein…';

  @override
  String agentQuestionProgress(int index, int count) {
    return 'Frage $index von $count';
  }

  @override
  String get agentQuestionSkip => 'Überspringen';

  @override
  String get agentQuestionSkippedLabel => 'Übersprungen';

  @override
  String get agentQuestionTimedOutLabel => 'Zeit abgelaufen';

  @override
  String get agentQuestionTimeLeft => 'Verbleibende Zeit zum Antworten';

  @override
  String get agentQuestionFreeformOptionHint =>
      'In eigenen Worten beschreiben…';

  @override
  String get reviewRequested => 'Review angefragt';

  @override
  String get noRepositoriesConfigured => 'Keine Repositories konfiguriert';

  @override
  String openedAgo(String age) {
    return 'Geöffnet $age';
  }

  @override
  String prTimelineOpened(String author) {
    return '$author hat diesen Pull Request geöffnet';
  }

  @override
  String prTimelineOpenedWithCommits(String author, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Commits',
      one: '1 Commit',
    );
    return '$author hat diesen Pull Request mit $_temp0 geöffnet';
  }

  @override
  String prTimelineRequestedReview(String actor, String reviewers) {
    return '$actor hat ein Review von $reviewers angefordert';
  }

  @override
  String prTimelineRemovedReviewRequest(String actor, String reviewers) {
    return '$actor hat die Review-Anfrage für $reviewers entfernt';
  }

  @override
  String prTimelineRequestedAndRemovedReview(
    String actor,
    String requested,
    String removed,
  ) {
    return '$actor hat ein Review von $requested angefordert und die Review-Anfrage für $removed entfernt';
  }

  @override
  String prTimelineAddedLabels(String actor, String labels, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Labels',
      one: 'Label',
    );
    return '$actor hat das $labels $_temp0 hinzugefügt';
  }

  @override
  String prTimelineRemovedLabels(String actor, String labels, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Labels',
      one: 'Label',
    );
    return '$actor hat das $labels $_temp0 entfernt';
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
      other: 'Labels',
      one: 'Label',
    );
    String _temp1 = intl.Intl.pluralLogic(
      removedCount,
      locale: localeName,
      other: 'Labels',
      one: 'Label',
    );
    return '$actor hat das $added $_temp0 hinzugefügt und das $removed $_temp1 entfernt';
  }

  @override
  String prTimelineCommitted(String author) {
    return '$author hat committet';
  }

  @override
  String prTimelinePushedCommits(String author, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Commits',
      one: '1 Commit',
    );
    return '$author hat $_temp0 gepusht';
  }

  @override
  String prTimelineApproved(String author) {
    return '$author hat diese Änderungen genehmigt';
  }

  @override
  String prTimelineChangesRequested(String author) {
    return '$author hat Änderungen angefordert';
  }

  @override
  String prTimelineApprovedWithComments(String author, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Kommentare',
      one: '1 Kommentar',
    );
    return '$author hat diese Änderungen genehmigt und $_temp0 verfasst';
  }

  @override
  String prTimelineChangesRequestedWithComments(String author, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Kommentare',
      one: '1 Kommentar',
    );
    return '$author hat Änderungen angefordert und $_temp0 verfasst';
  }

  @override
  String prTimelineReviewedWithComments(String author, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Kommentare',
      one: '1 Kommentar',
    );
    return '$author hat ein Review hinterlassen und $_temp0 verfasst';
  }

  @override
  String prTimelineReviewed(String author) {
    return '$author hat ein Review hinterlassen';
  }

  @override
  String get prTimelineSomeone => 'Jemand';

  @override
  String get prHiddenCommentAbuse =>
      'Dieser Kommentar wurde als Missbrauch markiert.';

  @override
  String get prHiddenCommentOffTopic =>
      'Dieser Kommentar wurde als themenfremd markiert.';

  @override
  String get prHiddenCommentOutdated =>
      'Dieser Kommentar wurde als veraltet markiert.';

  @override
  String get prHiddenCommentResolved =>
      'Dieser Kommentar wurde als gelöst markiert.';

  @override
  String get prHiddenCommentDuplicate =>
      'Dieser Kommentar wurde als Duplikat markiert.';

  @override
  String get prHiddenCommentSpam => 'Dieser Kommentar wurde als Spam markiert.';

  @override
  String get prHiddenCommentLowQuality =>
      'Dieser Kommentar wurde als qualitativ minderwertig markiert.';

  @override
  String get prHiddenCommentOther =>
      'Dieser Kommentar wurde als ausgeblendet markiert.';

  @override
  String get prHiddenCommentShow => 'Kommentar anzeigen';

  @override
  String get prHiddenCommentHide => 'Kommentar ausblenden';

  @override
  String updatedAgo(String age) {
    return 'Aktualisiert $age';
  }

  @override
  String get checksPassing => 'Prüfungen bestanden';

  @override
  String get checksRunning => 'Prüfungen laufen';

  @override
  String get needsYourReview => 'Benötigt deine Review';

  @override
  String get checks => 'Prüfungen';

  @override
  String get noReviewersAssigned => 'Keine Prüfer zugewiesen';

  @override
  String get noAssignees => 'Keine Zuständigen';

  @override
  String get loadingEllipsis => 'Wird geladen…';

  @override
  String get loadingChecks => 'Prüfungen laden…';

  @override
  String get noChecksYet => 'Noch keine Prüfungen ausgeführt';

  @override
  String get noChangesToReview => 'Keine Änderungen zu prüfen';

  @override
  String prChecksCountFailed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fehlgeschlagen',
      one: '1 fehlgeschlagen',
    );
    return '$_temp0';
  }

  @override
  String prChecksCountRunning(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count laufen',
      one: '1 läuft',
    );
    return '$_temp0';
  }

  @override
  String prChecksCountSkipped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count übersprungen',
      one: '1 übersprungen',
    );
    return '$_temp0';
  }

  @override
  String prChecksCountCancelled(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count abgebrochen',
      one: '1 abgebrochen',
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
      other: '$count bestanden',
      one: '1 bestanden',
    );
    return '$_temp0';
  }

  @override
  String get prChecksOpenActions => 'Alle Prüfungen öffnen';

  @override
  String get prChecksFixWithAgent => 'Alle mit Agent beheben';

  @override
  String prChecksMoreFailed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count weitere fehlgeschlagene Prüfungen',
      one: '1 weitere fehlgeschlagene Prüfung',
    );
    return '$_temp0';
  }

  @override
  String get prCheckConclusionTimedOut => 'Zeitüberschreitung';

  @override
  String get prCheckConclusionActionRequired => 'Aktion erforderlich';

  @override
  String get prCheckRerun => 'Erneut ausführen';

  @override
  String prCheckRerunNamed(String name) {
    return '$name erneut ausführen';
  }

  @override
  String prCheckRerunFailed(String name) {
    return '$name konnte nicht erneut ausgeführt werden';
  }

  @override
  String get prCheckRerunNotRerunnable =>
      'Diese Prüfung kann von hier aus nicht erneut ausgeführt werden. Das geht nur bei einem fehlgeschlagenen oder abgebrochenen GitHub-Actions-Job des neuesten Commits.';

  @override
  String get prCheckRerunForbidden =>
      'GitHub hat die erneute Ausführung nicht erlaubt. Du brauchst Schreibzugriff auf das Repository, und die GitHub App braucht Lese- und Schreibzugriff auf Actions.';

  @override
  String get showMore => 'Mehr anzeigen';

  @override
  String get showLess => 'Weniger anzeigen';

  @override
  String get backToPullRequests => 'Zurück zu den Pull Requests';

  @override
  String get pullRequestNotFound => 'Pull Request nicht gefunden';

  @override
  String get pullRequestNotFoundBody =>
      'Sie wurde möglicherweise zusammengeführt, geschlossen oder verschoben.';

  @override
  String get couldntLoadPullRequest =>
      'Diese Pull Request konnte nicht geladen werden';

  @override
  String get showDetails => 'Details anzeigen';

  @override
  String get noDescriptionProvided => 'Keine Beschreibung angegeben.';

  @override
  String get factsHint =>
      'Fakten erscheinen hier, sobald deine Agenten dazulernen.';

  @override
  String get noFactsMatch => 'Keine Fakten entsprechen deiner Suche';

  @override
  String get memoryLoadError => 'Speicher konnte nicht geladen werden';

  @override
  String get sortRecent => 'Neueste';

  @override
  String get sortConfidence => 'Konfidenz';

  @override
  String get confidenceTooltip =>
      'Wie sicher sich Agenten sind, dass dieser Fakt stimmt, von 0 bis 100 %.';

  @override
  String get supersededTooltip => 'Ein neuerer Fakt hat diesen ersetzt.';

  @override
  String get domain => 'Domäne';

  @override
  String get fitToView => 'An Ansicht anpassen';

  @override
  String get project => 'Projekt';

  @override
  String get newProject => 'Neues Projekt';

  @override
  String get editProject => 'Projekt bearbeiten';

  @override
  String get deleteProject => 'Projekt löschen';

  @override
  String get noProject => 'Kein Projekt';

  @override
  String get allTickets => 'Alle Tickets';

  @override
  String get projectNamePlaceholder => 'Projektname';

  @override
  String get projectDescriptionPlaceholder => 'Beschreibung (optional)';

  @override
  String get projectColorLabel => 'Farbe';

  @override
  String get noProjectsYet => 'Noch keine Projekte';

  @override
  String get projectTicketsEmpty => 'Noch keine Tickets in diesem Projekt';

  @override
  String get createProject => 'Projekt erstellen';

  @override
  String projectProgress(int done, int total) {
    return '$done von $total erledigt';
  }

  @override
  String deleteProjectConfirm(String name) {
    return '„$name“ löschen? Die Tickets bleiben erhalten und werden aus dem Projekt entfernt.';
  }

  @override
  String get projectStatusActive => 'Aktiv';

  @override
  String get projectStatusCompleted => 'Abgeschlossen';

  @override
  String get projectStatusArchived => 'Archiviert';

  @override
  String get markProjectCompleted => 'Als abgeschlossen markieren';

  @override
  String get markProjectActive => 'Als aktiv markieren';

  @override
  String get archiveProject => 'Archivieren';

  @override
  String get restoreProject => 'Wiederherstellen';

  @override
  String get relations => 'Beziehungen';

  @override
  String get relateTo => 'Verknüpfen mit';

  @override
  String get relationSubIssueOf => 'Unteraufgabe von…';

  @override
  String get relationParentOf => 'Übergeordnet zu…';

  @override
  String get relationBlockedBy => 'Blockiert von…';

  @override
  String get relationBlocking => 'Blockiert…';

  @override
  String get relationRelatedTo => 'Verwandt mit…';

  @override
  String get relationDuplicateOf => 'Duplikat von…';

  @override
  String get relationGroupParent => 'Übergeordnet';

  @override
  String get relationGroupSubIssues => 'Unteraufgaben';

  @override
  String get relationGroupBlockedBy => 'Blockiert von';

  @override
  String get relationGroupBlocking => 'Blockiert';

  @override
  String get relationGroupRelated => 'Verwandt';

  @override
  String get relationGroupDuplicateOf => 'Duplikat von';

  @override
  String get relationGroupDuplicatedBy => 'Dupliziert von';

  @override
  String get copyId => 'ID kopieren';

  @override
  String get ticketIdCopied => 'Ticket-ID kopiert';

  @override
  String get searchTicketsHint => 'Tickets suchen…';

  @override
  String get noMatchingTickets => 'Keine passenden Tickets';

  @override
  String get clearAll => 'Alle löschen';

  @override
  String reviewSummary(int prs, int repos) {
    String _temp0 = intl.Intl.pluralLogic(
      prs,
      locale: localeName,
      other: '$prs PRs warten',
      one: '1 PR wartet',
    );
    String _temp1 = intl.Intl.pluralLogic(
      repos,
      locale: localeName,
      other: '$repos Repositorys',
      one: '1 Repository',
    );
    return '$_temp0 auf deine Review in $_temp1';
  }

  @override
  String get manageWorkspacesSubtitle =>
      'Benenne einen Workspace um und ändere seine Markierung — wähle links einen aus, um ihn zu bearbeiten.';

  @override
  String workspaceReposMembers(int repos, int members) {
    String _temp0 = intl.Intl.pluralLogic(
      repos,
      locale: localeName,
      other: '$repos Repositorys',
      one: '1 Repository',
      zero: 'Keine Repositorys',
    );
    String _temp1 = intl.Intl.pluralLogic(
      members,
      locale: localeName,
      other: '$members Mitglieder',
      one: '1 Mitglied',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String get workspaceFactMembers => 'Mitglieder';

  @override
  String get identity => 'Identität';

  @override
  String get uploadImage => 'Bild hochladen';

  @override
  String get failedToSaveLogo =>
      'Logo konnte nicht gespeichert werden. Stelle sicher, dass die App die ausgewählte Datei lesen kann.';

  @override
  String get workspaceLogoHint =>
      'PNG, JPG oder GIF bis zu 2 MB. Andernfalls verwenden wir den Anfangsbuchstaben des Workspace.';

  @override
  String get workspaceNameFieldHelp =>
      'Wird im Umschalter, im Brotkrümelpfad und auf jedem Bildschirm angezeigt.';

  @override
  String get dangerZone => 'Gefahrenzone';

  @override
  String get deleteThisWorkspace => 'Diesen Workspace löschen';

  @override
  String deleteWorkspaceLongDescription(String name) {
    return 'Entfernt $name, seine Repository-Verbindungen, Agenten und den Speicher dauerhaft. Dies kann nicht rückgängig gemacht werden.';
  }

  @override
  String get discard => 'Verwerfen';

  @override
  String discardChangesQuestion(String name) {
    return 'Nicht gespeicherte Änderungen an $name verwerfen?';
  }

  @override
  String get workspaceUpdated => 'Workspace aktualisiert';

  @override
  String get editTitle => 'Titel bearbeiten';

  @override
  String get editDescription => 'Beschreibung bearbeiten';

  @override
  String get addDescription => 'Beschreibung hinzufügen';

  @override
  String get prTitlePlaceholder => 'Titel';

  @override
  String get prBodyPlaceholder => 'Beschreibung hinzufügen';

  @override
  String get write => 'Schreiben';

  @override
  String get overview => 'Übersicht';

  @override
  String get noFilesChanged => 'Keine Dateien geändert';

  @override
  String get diff => 'Diff';

  @override
  String get preview => 'Vorschau';

  @override
  String get imageDiffModeTwoUp => 'Nebeneinander';

  @override
  String get imageDiffModeSwipe => 'Wischen';

  @override
  String get imageDiffModeDifference => 'Differenz';

  @override
  String imageDiffChangedPercent(String percent) {
    return '$percent % geändert';
  }

  @override
  String get imageDiffPictures => 'Bilder';

  @override
  String get imageDiffSource => 'Quelltext';

  @override
  String get imageDiffDeleted => 'Gelöscht';

  @override
  String get imageDiffAdded => 'Hinzugefügt';

  @override
  String imageDiffDimensions(int width, int height) {
    return 'B: ${width}px | H: ${height}px';
  }

  @override
  String get outdated => 'Veraltet';

  @override
  String get outdatedComments => 'Veraltete Kommentare';

  @override
  String outdatedCountLabel(int count) {
    return '$count veraltet';
  }

  @override
  String get prTemplateLabel => 'Vorlage';

  @override
  String get prTemplateDefault => 'Standard';

  @override
  String get addReviewers => 'Reviewer hinzufügen';

  @override
  String get reRequestReview => 'Review erneut anfordern';

  @override
  String reRequestReviewFor(String label) {
    return 'Review erneut bei $label anfordern';
  }

  @override
  String get addAssignees => 'Zuständige hinzufügen';

  @override
  String get addLabels => 'Labels hinzufügen';

  @override
  String get searchLabels => 'Labels suchen…';

  @override
  String get noMatchingLabels => 'Keine passenden Labels';

  @override
  String removeLabel(String label) {
    return '$label entfernen';
  }

  @override
  String get searchUsers => 'Personen suchen…';

  @override
  String get searchReviewers => 'Personen und Teams suchen…';

  @override
  String get usersSectionLabel => 'Personen';

  @override
  String get userStatusBusy => 'Beschäftigt';

  @override
  String get teamsSectionLabel => 'Teams';

  @override
  String get suggestedReviewers => 'Vorgeschlagene Prüfer';

  @override
  String get noMatchingUsers => 'Keine passenden Personen';

  @override
  String get noMatchingReviewers => 'Keine Treffer';

  @override
  String get requiredByCodeOwners => 'Von Code-Eigentümern erforderlich';

  @override
  String get reviewRequestedWhenReady =>
      'Review angefragt, sobald als bereit markiert';

  @override
  String get codeOwnerOfFile => 'Du bist Code-Eigentümer dieser Datei';

  @override
  String get prFilterOwnedFilesOnly =>
      'Nur Dateien, bei denen ich Code-Eigentümer bin';

  @override
  String reviewedOnBehalfOf(String login) {
    return 'über $login';
  }

  @override
  String get team => 'Team';

  @override
  String get markdownBold => 'Fett';

  @override
  String get markdownItalic => 'Kursiv';

  @override
  String get markdownHeading => 'Überschrift';

  @override
  String get markdownBulletList => 'Aufzählung';

  @override
  String get markdownChecklist => 'Checkliste';

  @override
  String get markdownCode => 'Code';

  @override
  String get markdownLink => 'Link';

  @override
  String get markdownQuote => 'Zitat';

  @override
  String get markdownTabIndentHint =>
      'Tab rückt hier ein. Drücken Sie Esc und dann Tab, um zum nächsten Steuerelement zu gelangen.';

  @override
  String get messageAuthorYou => 'Du';

  @override
  String systemMessageLabel(String content) {
    return 'System: $content';
  }

  @override
  String retryUploadNamed(String name) {
    return 'Upload von $name erneut versuchen';
  }

  @override
  String selectItemNamed(String name) {
    return '$name auswählen';
  }

  @override
  String get linkPullRequest => 'Pull Request verknüpfen';

  @override
  String get addRelation => 'Beziehung hinzufügen';

  @override
  String get playbackPosition => 'Wiedergabeposition';

  @override
  String get prNewChangesRefreshDiff => 'Neue Änderungen — Diff aktualisieren';

  @override
  String get notificationsDeliverySchedule => 'Zustellungsplan';

  @override
  String get notificationsDeliveryScheduleSubtitle =>
      'Wie nicht dringende Benachrichtigungen gebündelt und zugestellt werden.';

  @override
  String get notificationsDeliveryRealtime => 'Echtzeit';

  @override
  String get notificationsDeliveryEvery2Hours => 'Alle 2 Stunden';

  @override
  String get notificationsDeliveryDailyDigest => 'Tägliche Zusammenfassung';

  @override
  String get notificationsQuietHours => 'Ruhezeiten';

  @override
  String notificationsQuietHoursOn(String start, String end) {
    return 'Nicht dringende Benachrichtigungen werden $start–$end unterdrückt.';
  }

  @override
  String get notificationsQuietHoursOff =>
      'Nicht dringende Benachrichtigungen werden jederzeit zugestellt.';

  @override
  String get toolCalls => 'Tool-Aufrufe';

  @override
  String get markdownSupported => 'Markdown wird unterstützt';

  @override
  String get markdownAttachImages => 'Klicke, um Bilder hinzuzufügen';

  @override
  String failedToUpdateTitle(String error) {
    return 'Titel konnte nicht aktualisiert werden: $error';
  }

  @override
  String failedToUpdateDescription(String error) {
    return 'Beschreibung konnte nicht aktualisiert werden: $error';
  }

  @override
  String failedToUpdateReviewers(String error) {
    return 'Reviewer konnten nicht aktualisiert werden: $error';
  }

  @override
  String failedToUpdateAssignees(String error) {
    return 'Zuständige konnten nicht aktualisiert werden: $error';
  }

  @override
  String failedToUpdateLabels(String error) {
    return 'Labels konnten nicht aktualisiert werden: $error';
  }

  @override
  String get discardChangesConfirm => 'Änderungen verwerfen?';

  @override
  String get newPr => 'Neue PR';

  @override
  String get openPullRequest => 'Pull Request öffnen';

  @override
  String get composePrSubtitle =>
      'Aus einem gepushten Branch — ohne Agenten oder Tickets';

  @override
  String get createAsDraft => 'Als Entwurf erstellen';

  @override
  String get composePrPickBranches =>
      'Wähle einen Basis- und einen Vergleichsbranch, um die Änderungen anzuzeigen.';

  @override
  String get composePrNothingToCompare =>
      'Es gibt keine Änderungen zwischen diesen Branches.';

  @override
  String get repository => 'Repository';

  @override
  String get baseBranchLabel => 'Basis';

  @override
  String get compareBranchLabel => 'Vergleichen';

  @override
  String get selectBranch => 'Branch auswählen';

  @override
  String get navMeetings => 'Besprechungen';

  @override
  String get meetingsNoWorkspace =>
      'Wähle einen Arbeitsbereich, um Besprechungen zu sehen.';

  @override
  String get meetingsEmpty => 'Noch keine Besprechungen';

  @override
  String get meetingsEmptyHint =>
      'Nimm deine erste Besprechung auf — das Audio bleibt auf diesem Gerät und der Agent macht daraus Notizen, Entscheidungen und Aufgaben.';

  @override
  String get meetingNotesHint =>
      'Notiere kurze Notizen – der Agent erweitert sie nach der Besprechung.';

  @override
  String get meetingSpeakerMe => 'Du';

  @override
  String get meetingStatusRecording => 'Aufnahme';

  @override
  String get meetingStatusPaused => 'Pausiert';

  @override
  String get meetingStatusProcessing => 'Verarbeitung';

  @override
  String get meetingStatusDone => 'Fertig';

  @override
  String get meetingStatusFailed => 'Fehlgeschlagen';

  @override
  String get meetingsSubtitle =>
      'Auf diesem Gerät aufgenommen und transkribiert, dann von einem Agenten zusammengefasst.';

  @override
  String get meetingsRecordMeeting => 'Besprechung aufnehmen';

  @override
  String meetingsProcessingNow(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count werden gerade verarbeitet',
      one: '1 wird gerade verarbeitet',
    );
    return '$_temp0';
  }

  @override
  String get meetingsLiveOpen => 'Aufnahme öffnen';

  @override
  String get meetingTemplateShort => 'Vorlage';

  @override
  String get meetingsFilterAll => 'Alle';

  @override
  String get meetingsFilterDone => 'Erledigt';

  @override
  String get meetingsFilterProcessing => 'In Bearbeitung';

  @override
  String get meetingsSearchHint => 'Nach Titel, Person, App filtern…';

  @override
  String get meetingsBucketToday => 'Heute';

  @override
  String get meetingsBucketYesterday => 'Gestern';

  @override
  String get meetingsBucketEarlierThisWeek => 'Früher diese Woche';

  @override
  String get meetingsBucketLastWeek => 'Letzte Woche';

  @override
  String get meetingsBucketOlder => 'Älter';

  @override
  String meetingsDecisionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Entscheidungen',
      one: '1 Entscheidung',
    );
    return '$_temp0';
  }

  @override
  String meetingsActionItemsProgress(int done, int total) {
    return '$done / $total Aufgaben';
  }

  @override
  String get meetingsTranscribing => 'transkribieren und zusammenfassen…';

  @override
  String get meetingsOpenAction => 'Öffnen';

  @override
  String get meetingsStopProcessing => 'Stoppen';

  @override
  String get meetingsStillTranscribing =>
      'Wird noch transkribiert — die Zusammenfassung erscheint, sobald sie fertig ist.';

  @override
  String get meetingsNoMatch => 'Keine Besprechung passt';

  @override
  String get meetingsNoMatchHint =>
      'Versuche einen anderen Filter oder Suchbegriff.';

  @override
  String get meetingBackAllMeetings => 'Alle Besprechungen';

  @override
  String get meetingReRunSummary => 'Zusammenfassung neu erstellen';

  @override
  String get meetingExport => 'Exportieren';

  @override
  String get meetingAugmentingBanner =>
      'Notizen werden aus dem Transkript angereichert — Entscheidungen und Aufgaben werden extrahiert…';

  @override
  String get meetingTabNotes => 'Notizen';

  @override
  String get meetingTabTranscript => 'Transkript';

  @override
  String get meetingTabActionItems => 'Aufgaben';

  @override
  String get meetingTabDecisions => 'Entscheidungen';

  @override
  String get meetingNotesEnhancedToggle => 'Angereichert';

  @override
  String get meetingNotesYoursToggle => 'Deine Notizen';

  @override
  String get meetingEnhancedByAgent =>
      'Vom Agenten angereichert · aus dem Transkript';

  @override
  String get meetingEnhancedPending =>
      'Der Agent arbeitet noch an dieser Zusammenfassung.';

  @override
  String get meetingNotesEmpty => 'Noch keine angereicherten Notizen.';

  @override
  String get meetingNotesSavedLocally => 'Lokal gespeichert';

  @override
  String get meetingNotesSaving => 'Speichern…';

  @override
  String get meetingViewFullTranscript => 'Vollständiges Transkript ansehen';

  @override
  String get meetingTranscriptSearchHint => 'Im Transkript suchen…';

  @override
  String get meetingSpeakerEveryone => 'Alle';

  @override
  String get meetingSpeakerOthers => 'Andere';

  @override
  String get meetingTranscriptEmpty => 'Noch kein Transkript.';

  @override
  String get meetingActionItemsEmpty => 'Keine Aufgaben extrahiert.';

  @override
  String get meetingActionItemFrom => 'aus dieser Besprechung';

  @override
  String get meetingCreateTicket => 'Ticket erstellen';

  @override
  String meetingTicketCreated(String key) {
    return 'Ticket $key erstellt und zugewiesen.';
  }

  @override
  String get meetingTicketFailed => 'Ticket konnte nicht erstellt werden.';

  @override
  String get meetingDecisionsEmpty => 'Keine Entscheidungen protokolliert.';

  @override
  String get meetingEditTitle => 'Titel bearbeiten';

  @override
  String get meetingTitleLabel => 'Titel';

  @override
  String get meetingAddActionItem => 'Aufgabe hinzufügen';

  @override
  String get meetingEditActionItem => 'Aufgabe bearbeiten';

  @override
  String get meetingDeleteActionItem => 'Aufgabe löschen';

  @override
  String get meetingActionItemContentLabel => 'Aufgabe';

  @override
  String get meetingActionItemContentHint => 'Was ist zu tun?';

  @override
  String get meetingActionItemOwnerLabel => 'Verantwortlich';

  @override
  String get meetingActionItemOwnerHint => 'Wer ist zuständig? (optional)';

  @override
  String get meetingAddDecision => 'Entscheidung hinzufügen';

  @override
  String get meetingEditDecision => 'Entscheidung bearbeiten';

  @override
  String get meetingDeleteDecision => 'Entscheidung löschen';

  @override
  String get meetingDecisionContentLabel => 'Entscheidung';

  @override
  String get meetingDecisionContentHint => 'Was wurde entschieden?';

  @override
  String get meetingReRunStarted =>
      'Zusammenfassung wird auf dem Transkript neu erstellt…';

  @override
  String get meetingReRunNoTranscript =>
      'Es gibt noch kein Transkript zum Zusammenfassen.';

  @override
  String get meetingNotesEmptyDescription =>
      'Erstelle sie aus dem Transkript oder schreib deine eigenen.';

  @override
  String get meetingNotesGenerate => 'Notizen erstellen';

  @override
  String get meetingNotesWriteOwn => 'Eigene schreiben';

  @override
  String get meetingNothingTranscribed => 'Es wurde nichts transkribiert.';

  @override
  String get meetingNothingTranscribedDescription =>
      'Es gibt kein Transkript zum Zusammenfassen, aber du kannst trotzdem eigene Notizen führen.';

  @override
  String get meetingOverviewSpeakers => 'Sprecher';

  @override
  String get meetingOverviewSpeakersEmpty =>
      'Die Redezeit pro Sprecher erscheint, sobald ein Transkript vorliegt.';

  @override
  String meetingOverviewMoreSpeakers(int count) {
    return '+$count weitere';
  }

  @override
  String meetingOverviewSpeakerShare(
    String name,
    String share,
    String duration,
  ) {
    return '$name: $share der Redezeit, $duration';
  }

  @override
  String get meetingOverviewActionItemsAllDone =>
      'Alle Aufgaben sind erledigt.';

  @override
  String meetingOverviewViewAll(int count) {
    return 'Alle $count anzeigen';
  }

  @override
  String get meetingExportCopied =>
      'Notizen als Markdown in die Zwischenablage kopiert.';

  @override
  String get meetingExportSaved => 'Besprechung exportiert.';

  @override
  String meetingExportFailed(String error) {
    return 'Export fehlgeschlagen: $error';
  }

  @override
  String get meetingExportNothing => 'Es gibt noch nichts zu exportieren.';

  @override
  String get meetingPlaybackPlay => 'Abspielen';

  @override
  String get meetingPlaybackPause => 'Pause';

  @override
  String get meetingPlaybackUnavailable =>
      'Die Audiowiedergabe ist auf diesem Gerät nicht verfügbar.';

  @override
  String get meetingDetectedTitle => 'Meeting erkannt';

  @override
  String meetingDetectedSubtitle(String label) {
    return '„$label“ scheint gerade stattzufinden. Aufzeichnen?';
  }

  @override
  String get meetingDetectedSubtitleGeneric =>
      'Es scheint gerade ein Meeting stattzufinden. Aufzeichnen?';

  @override
  String get meetingDetectedDismiss => 'Verwerfen';

  @override
  String get meetingAutoStopTitle =>
      'Dieses Meeting scheint vorbei zu sein. Aufzeichnung stoppen?';

  @override
  String get meetingAutoStopStop => 'Stoppen';

  @override
  String get meetingAutoStopKeep => 'Weiter aufzeichnen';

  @override
  String get meetingAutoDetect => 'Meetings automatisch erkennen';

  @override
  String get meetingAutoDetectDescription =>
      'Beobachtet Kalender und Konferenz-Apps und bietet an, eine Aufzeichnung zu starten, wenn ein Meeting beginnt.';

  @override
  String get meetingsRecordingCrumb => 'Aufnahme…';

  @override
  String get meetingRecordTitleHint => 'Besprechungstitel';

  @override
  String get meetingRecordTappingLabel => 'Abgriff:';

  @override
  String get meetingRecordMic => 'Mikro';

  @override
  String get meetingRecordSystemAudio => 'Systemaudio';

  @override
  String get meetingRecordPause => 'Pause';

  @override
  String get meetingRecordResume => 'Fortsetzen';

  @override
  String get meetingRecordStop => 'Stoppen und zusammenfassen';

  @override
  String get meetingRecordYourNotes => 'Deine Notizen';

  @override
  String get meetingRecordNotesPlaceholder =>
      'Schreib mit, während du zuhörst. Ein paar Fragmente genügen — nach dem Stopp erweitert der Agent sie anhand des Transkripts.';

  @override
  String get meetingRecordLiveTranscript => 'Live-Transkript';

  @override
  String get meetingRecordDecoding => 'Dekodierung auf dem Gerät';

  @override
  String get meetingRecordListening =>
      'Höre zu… Sprache erscheint hier in ein, zwei Sekunden, gekennzeichnet als Du / Andere.';

  @override
  String get meetingRecordPausedHint =>
      'Pausiert — Audio wird ignoriert, bis du fortsetzt.';

  @override
  String get meetingRecordNotActive => 'Keine aktive Aufnahme.';

  @override
  String get meetingHudRecording => 'Aufnahme';

  @override
  String get meetingHudPaused => 'pausiert';

  @override
  String get meetingHudOpen => 'Öffnen';

  @override
  String get meetingHudStop => 'Stoppen';

  @override
  String get meetingToolbarPopOut => 'Ablösen';

  @override
  String get meetingToolbarHoldToStop => 'Zum Stoppen der Aufnahme halten';

  @override
  String get meetingToolbarSemanticLabel => 'Leiste für Besprechungsaufnahme';

  @override
  String get orchestrate => 'Orchestrieren';

  @override
  String get messageFailed => 'Lauf fehlgeschlagen';

  @override
  String get turnLimitReached =>
      'Rundenlimit erreicht — antworte, um fortzufahren';

  @override
  String get retried => 'Erneut versucht';

  @override
  String replyingTo(String name) {
    return 'als Antwort an $name';
  }

  @override
  String get transcriptThinking => 'Denkt nach…';

  @override
  String transcriptThoughtFor(String duration) {
    return 'Nachgedacht für $duration';
  }

  @override
  String get transcriptStatusMakingEdits => 'Nimmt Änderungen vor…';

  @override
  String get transcriptStatusReadingFiles => 'Liest Dateien…';

  @override
  String get transcriptStatusSearching => 'Durchsucht Codebasis…';

  @override
  String get transcriptStatusRunningCommands => 'Führt Befehle aus…';

  @override
  String get transcriptStatusResponding => 'Antwortet…';

  @override
  String transcriptStatusRunningTool(String tool) {
    return 'Führt $tool aus…';
  }

  @override
  String get transcriptInput => 'Eingabe';

  @override
  String get transcriptOutput => 'Ausgabe';

  @override
  String get transcriptErrorLabel => 'Fehler';

  @override
  String get transcriptSandboxBlocked => 'Sandbox hat eine Aktion blockiert';

  @override
  String transcriptShowFullOutput(int kb) {
    return 'Vollständige Ausgabe anzeigen (+$kb KB)';
  }

  @override
  String transcriptShowAllLines(int count) {
    return 'Alle $count Zeilen anzeigen';
  }

  @override
  String transcriptShowingFirstLines(int count) {
    return 'Erste $count Zeilen werden angezeigt';
  }

  @override
  String get transcriptGrepNoMatches => 'Keine Treffer';

  @override
  String transcriptGrepStats(int matches, int files) {
    String _temp0 = intl.Intl.pluralLogic(
      matches,
      locale: localeName,
      other: '$matches Treffer',
      one: '1 Treffer',
    );
    String _temp1 = intl.Intl.pluralLogic(
      files,
      locale: localeName,
      other: '$files Dateien',
      one: '1 Datei',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String meetingSpeakerPerson(int number) {
    return 'Person $number';
  }

  @override
  String get meetingRenameSpeakerTooltip => 'Sprecher umbenennen';

  @override
  String get meetingRenameSpeakerTitle => 'Sprecher umbenennen';

  @override
  String get meetingSpeakerNameLabel => 'Name';

  @override
  String get meetingSpeakerSuggestFromCalendar =>
      'Aus den Eingeladenen dieses Meetings';

  @override
  String get meetingRenameSpeakerApplyAll =>
      'Auf alle Blöcke dieses Sprechers anwenden';

  @override
  String get meetingRenameSpeakerScopeHint =>
      'Wenn deaktiviert, wird nur die ausgewählte Zeile umbenannt.';

  @override
  String get meetingLinkEvent => 'Mit Termin verknüpfen';

  @override
  String get meetingChangeEvent => 'Termin ändern';

  @override
  String get meetingLinkEventTitle => 'Mit einem Kalendertermin verknüpfen';

  @override
  String get meetingLinkEventSearchHint => 'Termine suchen';

  @override
  String get meetingLinkEventEmpty => 'Keine Kalendertermine in der Nähe';

  @override
  String get meetingUnlinkEvent => 'Verknüpfung entfernen';

  @override
  String get calendarLinkExistingMeeting =>
      'Mit bestehendem Meeting verknüpfen';

  @override
  String get calendarLinkMeetingTitle => 'Meeting verknüpfen';

  @override
  String get calendarLinkMeetingSearchHint => 'Meetings suchen';

  @override
  String get calendarLinkMeetingEmpty => 'Keine Meetings zum Verknüpfen';

  @override
  String get meetingRenameSpeakerFailed =>
      'Sprecher konnte nicht umbenannt werden';

  @override
  String get calendarLinkUpdateFailed =>
      'Kalenderverknüpfung konnte nicht aktualisiert werden';

  @override
  String get rename => 'Umbenennen';

  @override
  String get notNow => 'Jetzt nicht';

  @override
  String get meetingSaveVoiceProfileTitle => 'Stimmprofil speichern?';

  @override
  String meetingSaveVoiceProfileBody(String name) {
    return '$name in künftigen Meetings automatisch erkennen, indem der Stimmabdruck gespeichert wird.';
  }

  @override
  String meetingVoiceProfileSaved(String name) {
    return 'Stimmprofil für $name gespeichert';
  }

  @override
  String get meetingVoiceProfileSaveFailed =>
      'Stimmprofil konnte nicht gespeichert werden';

  @override
  String get voiceProfilesSection => 'Stimmprofile';

  @override
  String get voiceProfilesDescription =>
      'Gespeicherte Stimmen werden in künftigen Meetings automatisch erkannt.';

  @override
  String get voiceProfilesEmpty =>
      'Noch keine gespeicherten Stimmen. Benenne eine sprechende Person in einem Meeting-Transkript und wähle „Stimmprofil speichern“.';

  @override
  String voiceProfileSamples(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Proben',
      one: '1 Probe',
    );
    return '$_temp0';
  }

  @override
  String get renameVoiceProfileTitle => 'Stimmprofil umbenennen';

  @override
  String get deleteVoiceProfileTitle => 'Stimmprofil löschen?';

  @override
  String deleteVoiceProfileBody(String name) {
    return '$name nicht mehr erkennen? Der gespeicherte Stimmabdruck wird entfernt. Bereits in vergangenen Meetings angewendete Namen bleiben erhalten.';
  }

  @override
  String get connectedLabel => 'Verbunden';

  @override
  String get ideTabGeneral => 'Allgemein';

  @override
  String get ideTabExplorer => 'Explorer';

  @override
  String get ideTabSourceControl => 'Quellcodeverwaltung';

  @override
  String get generalSectionTodos => 'Aufgaben';

  @override
  String get generalSectionGoals => 'Ziele';

  @override
  String get goalRunStatusActive => 'Aktiv';

  @override
  String get goalRunStatusPaused => 'Pausiert';

  @override
  String get goalRunStatusCompleted => 'Abgeschlossen';

  @override
  String get goalRunStatusFailed => 'Fehlgeschlagen';

  @override
  String get goalRunStatusCancelled => 'Abgebrochen';

  @override
  String get goalRunStatusBudgetExhausted => 'Budget erschöpft';

  @override
  String get goalRunPause => 'Ziel pausieren';

  @override
  String get goalRunResume => 'Ziel fortsetzen';

  @override
  String goalRunResumeRaise(String cap) {
    return 'Fortsetzen · Limit auf $cap erhöhen';
  }

  @override
  String get goalRunStop => 'Ziel stoppen';

  @override
  String get generalSectionAgents => 'Agenten';

  @override
  String get generalSectionTerminals => 'Terminals';

  @override
  String get generalTodosEmpty => 'Noch keine Aufgaben';

  @override
  String agentsPanelStopChild(String title) {
    return '$title stoppen';
  }

  @override
  String get agentMessageKindQuestion => 'Frage';

  @override
  String get agentMessageKindAnswer => 'Antwort';

  @override
  String get agentMessageKindProgress => 'Fortschritt';

  @override
  String get agentMessageKindReport => 'Bericht';

  @override
  String agentMessageRowSemantics(String from, String to) {
    return 'Nachricht von $from an $to';
  }

  @override
  String agentMessageOpenConversation(String title) {
    return '$title öffnen';
  }

  @override
  String get generalTerminalsEmpty => 'Keine Terminals geöffnet';

  @override
  String get generalSectionBrowsers => 'Browser';

  @override
  String get generalSectionComputers => 'Computer';

  @override
  String get generalBrowsersEmpty => 'Keine Browser geöffnet';

  @override
  String get generalComputersEmpty => 'Keine Computer geöffnet';

  @override
  String get generalSectionPhones => 'Telefone';

  @override
  String get generalPhonesEmpty => 'Keine Telefone geöffnet';

  @override
  String get pauseAgent => 'Agent pausieren';

  @override
  String get resumeAgent => 'Agent fortsetzen';

  @override
  String get agentCannotPause =>
      'Dieser Agent kann nicht pausiert werden – stoppe ihn stattdessen.';

  @override
  String get goalClear => 'Ziel löschen';

  @override
  String get undoLabelGoalClear => 'Ziel löschen';

  @override
  String get todoStatusPending => 'Nicht begonnen';

  @override
  String get todoStatusInProgress => 'In Bearbeitung';

  @override
  String get todoStatusCompleted => 'Erledigt';

  @override
  String get reorderTodo => 'Aufgabe neu ordnen';

  @override
  String get focusTerminal => 'Terminal fokussieren';

  @override
  String get focusMachine => 'Maschine fokussieren';

  @override
  String get focusBrowser => 'Browser fokussieren';

  @override
  String get todoEditorTitle => 'Aufgaben bearbeiten';

  @override
  String get todoEditorHint =>
      'Ein Eintrag pro Zeile. Verwende - [ ] für offen, - [~] für in Bearbeitung, - [x] für erledigt.';

  @override
  String get todoNeedsText => 'Füge Text nach dem Befehl hinzu';

  @override
  String get todoNotFound => 'Keine passende Aufgabe';

  @override
  String get todoCleared => 'Aufgabenliste geleert';

  @override
  String get todoNothingToCopy => 'Nichts zu kopieren';

  @override
  String todoAdded(String content) {
    return '\"$content\" hinzugefügt';
  }

  @override
  String todoStarted(String content) {
    return '\"$content\" gestartet';
  }

  @override
  String todoCompleted(String content) {
    return '\"$content\" abgeschlossen';
  }

  @override
  String todoRemoved(String content) {
    return '\"$content\" entfernt';
  }

  @override
  String todoCopied(int count) {
    return '$count Einträge kopiert';
  }

  @override
  String todoImported(int count) {
    return '$count Einträge importiert';
  }

  @override
  String todoUnknownSubcommand(String name) {
    return 'Unbekannter Aufgabenbefehl \"$name\"';
  }

  @override
  String get terminal => 'Terminal';

  @override
  String get ideCloseTab => 'Tab schließen';

  @override
  String get ideReopenClosedTab => 'Geschlossenen Tab wieder öffnen';

  @override
  String get ideSplitEditor => 'Editor teilen';

  @override
  String get ideSplitRight => 'Nach rechts teilen';

  @override
  String get ideSplitDown => 'Nach unten teilen';

  @override
  String get ideSplitLeft => 'Nach links teilen';

  @override
  String get ideSplitUp => 'Nach oben teilen';

  @override
  String get ideCloseGroup => 'Gruppe schließen';

  @override
  String get ideCloseOthers => 'Andere schließen';

  @override
  String get ideCloseToRight => 'Rechts schließen';

  @override
  String get ideCloseSaved => 'Gespeicherte schließen';

  @override
  String get ideCloseAll => 'Alle schließen';

  @override
  String get ideSplit => 'Teilen';

  @override
  String get ideToggleSidebar => 'Seitenleiste ein/ausblenden';

  @override
  String get ideNewTab => 'Editor öffnen';

  @override
  String get ideNewTabMenu => 'Neuer Tab';

  @override
  String ideReviewCodeInRepo(String repo) {
    return 'Code überprüfen ($repo)';
  }

  @override
  String get ideRevertConfirmTitle => 'Änderungen zurücksetzen';

  @override
  String get ideRevertUntracked =>
      'Nicht versionierte Dateien können nicht zurückgesetzt werden';

  @override
  String get ideRevertFailed =>
      'Dateien konnten nicht zurückgesetzt werden. Der Arbeitsbaum der Konversation ist möglicherweise nicht verfügbar.';

  @override
  String ideRevertSomeSkipped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Dateien',
      one: '1 Datei',
    );
    return '$_temp0 konnte(n) nicht zurückgesetzt werden (nicht versioniert).';
  }

  @override
  String get ideSearchMatchCase => 'Groß-/Kleinschreibung';

  @override
  String get ideSearchWholeWord => 'Ganzes Wort';

  @override
  String get ideSearchRegex => 'Regex';

  @override
  String get ideSearchFilters => 'Suchfilter';

  @override
  String get ideSearchFilesToInclude => 'Einzuschließende Dateien';

  @override
  String get ideSearchFilesToExclude => 'Auszuschließende Dateien';

  @override
  String get ideNoOpenTabs => 'Keine offenen Tabs — + zum Öffnen verwenden';

  @override
  String get ideBrowserAddressHint => 'Adresse eingeben oder suchen';

  @override
  String get ideSimpleWebBrowser => 'Einfacher Webbrowser';

  @override
  String get ideWebBrowser => 'Webbrowser';

  @override
  String get ideBrowserEnterUrl =>
      'Gib eine URL in die Adressleiste ein, um zu surfen';

  @override
  String get ideCodeServer => 'Editor';

  @override
  String ideUnsavedChangesTitle(String fileName) {
    return 'Änderungen an $fileName speichern?';
  }

  @override
  String get ideUnsavedChangesBody =>
      'Deine Änderungen gehen verloren, wenn du sie nicht speicherst.';

  @override
  String get ideDontSave => 'Nicht speichern';

  @override
  String get editorAutoSave => 'Automatisch speichern';

  @override
  String get editorAutoSaveDescription =>
      'Änderungen im eingebetteten Editor automatisch speichern.';

  @override
  String get editorAutoSaveOff => 'Aus';

  @override
  String get editorAutoSaveAfterDelay => 'Nach Verzögerung';

  @override
  String get editorAutoSaveOnFocusChange => 'Bei Fokuswechsel';

  @override
  String get ideCodeServerUnavailable =>
      'Code-server ist auf diesem Server nicht verfügbar';

  @override
  String get ideCodeServerUnavailableHint =>
      'Installiere code-server (coder/code-server) auf dem Server-Host und öffne den Editor erneut.';

  @override
  String get ideCodeServerInstalling => 'Editor wird vorbereitet…';

  @override
  String get ideCodeServerOpenInBrowser => 'Editor im Browser öffnen';

  @override
  String get ideCodeServerError => 'Editor konnte nicht geöffnet werden';

  @override
  String get paneSuspendedCaption =>
      'Angehalten, um Ressourcen zu sparen — wird beim Fokussieren neu geladen';

  @override
  String get ideFolderLoadFailed => 'Ordner konnte nicht geladen werden';

  @override
  String get ideFileSearchFailed => 'Dateisuche fehlgeschlagen';

  @override
  String get ideSearchInFiles => 'In Dateien suchen';

  @override
  String get ideNoContentMatches => 'Keine Treffer';

  @override
  String get ideSourceControlCreatePr => 'Pull Request erstellen';

  @override
  String get ideSourceControlNoChanges => 'Keine Änderungen';

  @override
  String get noReposInConversation =>
      'Keine Repositorys in dieser Unterhaltung';

  @override
  String get ideSourceControlNoSpace =>
      'Öffne eine Unterhaltung, um ihre Änderungen zu sehen';

  @override
  String get ideFileLoading => 'Laden…';

  @override
  String get ideFileBinary => 'Binärdatei';

  @override
  String get mcpApprovalMode => 'Tool-Freigabe';

  @override
  String get mcpApprovalModeDescription =>
      'Welche Aktionen der eigenen Werkzeuge von Control Center, die über den MCP-Endpunkt oder von den Agenten aufgerufen werden, ohne Nachfrage laufen. Lesezugriffe sind immer erlaubt; höhere Stufen fragen nach. Server innerhalb eines Laufs folgen der Aktionsrichtlinie dieses Laufs.';

  @override
  String get mcpApprovalAlwaysAsk => 'Immer fragen';

  @override
  String get mcpApprovalWrite => 'Schreibzugriffe freigeben';

  @override
  String get mcpApprovalYolo => 'Alles freigeben';

  @override
  String get mcpReconnect => 'Erneut verbinden';

  @override
  String get mcpStatusConnected => 'Verbunden';

  @override
  String get mcpStatusConnecting => 'Verbinden…';

  @override
  String get mcpStatusNeedsAuth => 'Autorisierung erforderlich';

  @override
  String get mcpStatusFailed => 'Fehlgeschlagen';

  @override
  String get mcpStatusCircuitOpen => 'Pausiert';

  @override
  String get mcpStatusDisabled => 'Deaktiviert';

  @override
  String get providersAndModels => 'Anbieter & Modelle';

  @override
  String get providersAndModelsDescription =>
      'Liste jeden Anbieter auf, den der integrierte Agent verwenden kann – lege einen API-Schlüssel fest oder melde dich per Browser an, sieh dir Modelle und Preise jedes verbundenen Anbieters an und steuere, welche Anbieter dieser Workspace verwenden darf.';

  @override
  String get syncNow => 'Jetzt sync.';

  @override
  String syncNowResult(int applied, int failed) {
    return 'Synchronisierung abgeschlossen — $applied angewendet, $failed fehlgeschlagen';
  }

  @override
  String syncNowFailed(String error) {
    return 'Synchronisierung fehlgeschlagen: $error';
  }

  @override
  String get denied => 'Abgelehnt';

  @override
  String get allowed => 'Erlaubt';

  @override
  String allowProviderSemantic(String provider) {
    return '$provider erlauben';
  }

  @override
  String enabledViaEnv(String key) {
    return 'Aktiviert über $key';
  }

  @override
  String costPerMillion(String input, String output) {
    return '$input / $output pro 1M';
  }

  @override
  String contextTokens(String tokens) {
    return '$tokens Kontext';
  }

  @override
  String get subscriptionUsage => 'Abo-Nutzung';

  @override
  String get subscriptionUsageUnavailable => 'Nicht verfügbar';

  @override
  String get subscriptionUsageExhausted => 'Kontingent aufgebraucht';

  @override
  String get subscriptionUsageSignInRequired => 'Erneut anmelden';

  @override
  String get subscriptionUsageSignInExpired =>
      'Anmeldung abgelaufen, erneuert sich beim nächsten Lauf';

  @override
  String subscriptionUsagePercentUsed(int percent) {
    return '$percent % verbraucht';
  }

  @override
  String resetsIn(String duration) {
    return 'Zurücksetzung in $duration';
  }

  @override
  String get feedbackHelpful => 'Das war hilfreich';

  @override
  String get feedbackNotHelpful => 'Das war nicht hilfreich';

  @override
  String get modeAgent => 'Agent';

  @override
  String get modePlan => 'Plan';

  @override
  String get modeReview => 'Überprüfung';

  @override
  String get modeOrchestrate => 'Orchestrierung';

  @override
  String get modeAgentDescription =>
      'Bearbeitet die Aufgabe selbst: liest und bearbeitet Dateien und führt Befehle aus.';

  @override
  String get modePlanDescription =>
      'Liest und schlägt einen Plan zur Genehmigung vor. Ändert nichts, bis du ihn genehmigst.';

  @override
  String get modeReviewDescription =>
      'Prüft die Arbeit und meldet Befunde. Ändert nichts.';

  @override
  String get modeOrchestrateDescription =>
      'Delegiert die Arbeit an Unterkonversationen und überwacht sie. Dateien bearbeiten und Befehle ausführen kann er selbst nicht.';

  @override
  String get editorTheme => 'Editor-Thema';

  @override
  String get editorThemeDescription =>
      'Importiere ein VS-Code-Farbthema, damit das eingebettete Diff und der Editor zu deiner IDE passen.';

  @override
  String get editorThemePasteHint =>
      'Füge den Inhalt einer VS-Code-Farbthema-JSON-Datei ein';

  @override
  String get editorThemeImported => 'Thema importiert';

  @override
  String get editorThemeInvalid =>
      'Das sieht nicht nach einem gültigen VS-Code-Thema aus';

  @override
  String get importTheme => 'Thema importieren';

  @override
  String get clearTheme => 'Thema löschen';

  @override
  String get openInDiffViewer => 'Im Diff-Viewer öffnen';

  @override
  String get shellCommand => 'Befehl';

  @override
  String get shellOutput => 'Ausgabe';

  @override
  String get revertToHere => 'Hierher zurücksetzen';

  @override
  String get revertConfirmBody =>
      'Die Nachrichten nach diesem Punkt ausblenden und die Dateiänderungen des Agenten auf diesen Schritt zurücksetzen? Du kannst dies rückgängig machen.';

  @override
  String get revert => 'Zurücksetzen';

  @override
  String get revertedToHere => 'Auf diesen Punkt zurückgesetzt';

  @override
  String get nothingToRevert => 'Nichts zum Zurücksetzen';

  @override
  String get undoRevert => 'Zurücksetzen rückgängig machen';

  @override
  String get revertUndone => 'Zurücksetzen rückgängig gemacht';

  @override
  String get systemBehavior => 'Systemverhalten';

  @override
  String get keepAwakeTitle => 'Computer wach halten, während Agenten laufen';

  @override
  String get keepAwakeOnSubtitle =>
      'Der Computer wechselt nicht in den Ruhezustand, während ein Agent arbeitet';

  @override
  String get keepAwakeOffSubtitle =>
      'Der Computer kann in den Ruhezustand wechseln, auch während ein Agent arbeitet';

  @override
  String get spaces => 'Bereiche';

  @override
  String get spacesHomeDescription =>
      'Wähle einen Bereich aus der Liste oder starte einen neuen.';

  @override
  String get noSpacesYet => 'Noch keine Bereiche';

  @override
  String get newSpace => 'Neuer Bereich';

  @override
  String get spaceName => 'Bereichsname';

  @override
  String get spaceReposHint => 'Einzubeziehende Repos';

  @override
  String get newSpaceFolder => 'Neuer Ordner';

  @override
  String get folderName => 'Ordnername';

  @override
  String get spaceFolderNone => 'Kein Ordner';

  @override
  String get spaceFolderField => 'Ordner';

  @override
  String get renameSpaceFolder => 'Ordner umbenennen';

  @override
  String get deleteSpaceFolder => 'Ordner löschen';

  @override
  String get moveSpaceToFolder => 'Bereich in Ordner verschieben';

  @override
  String get removeSpaceFromFolder => 'Bereich aus Ordner entfernen';

  @override
  String get spaceFolderActions => 'Ordneraktionen';

  @override
  String get deleteFolderWithSpacesWarning =>
      'Wenn Bereiche dauerhaft gelöscht werden, werden ihre Nachrichten und Arbeitsverzeichnisse für alle entfernt. Dies kann nicht rückgängig gemacht werden.';

  @override
  String get deleteSpacesInFolder =>
      'Bereiche in diesem Ordner dauerhaft löschen';

  @override
  String get deleteFolderAndSpaces => 'Ordner und Bereiche löschen';

  @override
  String get keepSpacesInFolder =>
      'Andernfalls bleiben die Bereiche ohne Ordner.';

  @override
  String get noSpaceFoldersYet => 'Noch keine Ordner';

  @override
  String get spaceFolderPin => 'Ordner anheften';

  @override
  String get spaceFolderUnpin => 'Ordner loslösen';

  @override
  String get spaceFolderCustomize => 'Anpassen…';

  @override
  String get spaceFolderCustomizeTitle => 'Ordner anpassen';

  @override
  String get spaceFolderIconKindIcon => 'Symbol';

  @override
  String get spaceFolderIconKindEmoji => 'Emoji';

  @override
  String get spaceFolderIconKindMonogram => 'Monogramm';

  @override
  String get spaceFolderEmojiHint => 'Emoji eingeben oder einfügen';

  @override
  String get spaceFolderMonogramHint => 'Ein bis drei Buchstaben';

  @override
  String get spaceFolderRemoveIcon => 'Symbol entfernen';

  @override
  String get spaceFolderNoIconsMatch => 'Keine Symbole gefunden';

  @override
  String get spaceFolderColor => 'Farbe';

  @override
  String get spaceFolderColorNeutral => 'Standard';

  @override
  String get spaceFolderColorRed => 'Rot';

  @override
  String get spaceFolderColorOrange => 'Orange';

  @override
  String get spaceFolderColorAmber => 'Bernstein';

  @override
  String get spaceFolderColorGreen => 'Grün';

  @override
  String get spaceFolderColorTeal => 'Blaugrün';

  @override
  String get spaceFolderColorBlue => 'Blau';

  @override
  String get spaceFolderColorPurple => 'Lila';

  @override
  String get spaceFolderColorPink => 'Pink';

  @override
  String get spaceFolderPinnedTooltip => 'Angeheftet';

  @override
  String get spaceFolderSharedTooltip => 'Geteilt';

  @override
  String spaceFolderShareTitle(String name) {
    return '„$name“ teilen';
  }

  @override
  String get spaceFolderShareSubtitle =>
      'Privat, bis du ihn teilst. Personen, mit denen du ihn teilst, können die Bereiche darin öffnen, soweit ihr Repository-Zugriff das erlaubt.';

  @override
  String get spaceFolderShareWorkspaceDesc =>
      'Alle in diesem Arbeitsbereich sehen diesen Ordner';

  @override
  String get spaceFolderShareAddPerson => 'Person hinzufügen';

  @override
  String get spaceFolderShareRole => 'Rolle';

  @override
  String get sidebarMoveUp => 'Nach oben verschieben';

  @override
  String get sidebarMoveDown => 'Nach unten verschieben';

  @override
  String get spaceSortTooltip => 'Bereiche sortieren';

  @override
  String get spaceSortSection => 'Sortieren nach';

  @override
  String get spaceSortLastUserMessage => 'Letzte Nutzernachricht';

  @override
  String get spaceSortCreatedAt => 'Erstellt am';

  @override
  String get spaceSortManual => 'Manuell';

  @override
  String get spaceFolderDenied => 'Du kannst diesen Ordner nicht ändern.';

  @override
  String get spaceFolderLocked =>
      'Nur wer diesen Ordner bearbeiten oder den Bereich teilen darf, kann ihn daraus entfernen.';

  @override
  String get spaceFolderNeedsShare =>
      'Durch das Verschieben dieses Bereichs würde sich ändern, wer ihn lesen kann. Das kann nur, wer den Bereich teilen darf.';

  @override
  String get spaceFolderActionFailed =>
      'Ordner konnte nicht aktualisiert werden.';

  @override
  String get ideSourceControl => 'Quellcodeverwaltung';

  @override
  String get stagedChanges => 'Bereitgestellte Änderungen';

  @override
  String get changes => 'Änderungen';

  @override
  String get stageFile => 'Bereitstellen';

  @override
  String get unstageFile => 'Bereitstellung aufheben';

  @override
  String get stageAll => 'Alle Änderungen bereitstellen';

  @override
  String get unstageAll => 'Gesamte Bereitstellung aufheben';

  @override
  String get stageChangesToCommit => 'Änderungen zum Commit bereitstellen';

  @override
  String get syncToPrHead => 'Neueste PR-Commits abrufen';

  @override
  String get syncedToPrHead => 'Mit den neuesten PR-Commits synchronisiert';

  @override
  String get syncPrHeadDirty =>
      'Änderungen vor dem Synchronisieren committen oder verwerfen';

  @override
  String get syncPrHeadFailed => 'Synchronisierung mit der PR fehlgeschlagen';

  @override
  String get spaceLabel => 'Bereich';

  @override
  String get keybindingNewSpace => 'Neuer Bereich';

  @override
  String get jumpToLatest => 'Zum neuesten springen';

  @override
  String get streaming => 'Wird übertragen';

  @override
  String get newMessages => 'Neu';

  @override
  String get copyLink => 'Link kopieren';

  @override
  String get linkCopied => 'Link kopiert';

  @override
  String get agentResponding => 'Agent antwortet';

  @override
  String get agentFinished => 'Agent fertig';

  @override
  String get providerSignOut => 'Abmelden';

  @override
  String get providerWaitingForDeviceCode =>
      'Warten auf die Bestätigung des Codes im Browser…';

  @override
  String get providerDeviceCodeHint =>
      'Prüfe, ob dieser Code mit dem im Browser übereinstimmt, und bestätige dann.';

  @override
  String get providerPlanUsageLoading => 'Tarifnutzung wird geprüft…';

  @override
  String get providerPlanUsageUnavailable =>
      'Dieser Tarif hat keine Nutzung gemeldet.';

  @override
  String providerRemoveKeyConfirmTitle(String provider) {
    return '$provider-API-Schlüssel entfernen?';
  }

  @override
  String providerRemoveKeyConfirmBody(String provider) {
    return 'Der gespeicherte Schlüssel wird gelöscht und kann nicht erneut angezeigt werden. Agenten mit $provider-Modellen funktionieren erst wieder, wenn du einen neuen einfügst.';
  }

  @override
  String providerRemoveConfirmTitle(String provider) {
    return '$provider entfernen?';
  }

  @override
  String providerRemoveConfirmBody(String provider) {
    return 'Der Anbieter und sein gespeicherter Schlüssel werden gelöscht. Agenten, die an seine Modelle gebunden sind, funktionieren nicht mehr.';
  }

  @override
  String get providerApiKeyHint => 'API-Schlüssel einfügen';

  @override
  String get providerApiKeyStoredHint =>
      'Füge einen weiteren API-Schlüssel ein, um ihn hinzuzufügen';

  @override
  String get providerAddAnotherAccount => 'Weiteres Konto hinzufügen';

  @override
  String get providerActiveBadge => 'Aktiv';

  @override
  String get providerSignInExpired => 'Anmeldung abgelaufen';

  @override
  String get providerOauthAccountFallback => 'OAuth-Konto';

  @override
  String get providerApiKeyFallback => 'API-Schlüssel';

  @override
  String get providerRemoveCredentialConfirmTitle =>
      'Diese Zugangsdaten entfernen?';

  @override
  String get providerSignOutAccountConfirmTitle => 'Von diesem Konto abmelden?';

  @override
  String providerCredentialRemoveConfirmBody(String provider) {
    return 'Agenten, die $provider nutzen, weichen auf dessen andere Schlüssel und Konten aus. Ist keines mehr übrig, stoppen sie, bis du eines hinzufügst.';
  }

  @override
  String get providerBaseUrlHint => 'Basis-URL (optional)';

  @override
  String get addProvider => 'Anbieter hinzufügen';

  @override
  String get noCustomProviders => 'Noch keine benutzerdefinierten Anbieter.';

  @override
  String get providerNameLabel => 'Name';

  @override
  String get apiTypeLabel => 'API-Typ';

  @override
  String get providerBaseUrlLabel => 'Basis-URL';

  @override
  String get providerApiKeyOptionalHint => 'API-Schlüssel (optional)';

  @override
  String get dialectOpenAiCompatible => 'OpenAI-kompatibel';

  @override
  String get dialectAnthropicCompatible => 'Anthropic-kompatibel';

  @override
  String get removeProviderTooltip => 'Anbieter entfernen';

  @override
  String get providerLogInWithBrowser => 'Mit Browser anmelden';

  @override
  String providerLoginDialogTitle(String provider) {
    return 'Bei $provider anmelden';
  }

  @override
  String providerLoginFailed(String error) {
    return 'Anmeldung fehlgeschlagen: $error';
  }

  @override
  String get providerWaitingForBrowser =>
      'Warte auf deine Autorisierung im Browser…';

  @override
  String get providerPasteCodeHint =>
      'Oder füge den Code aus deinem Browser ein';

  @override
  String get providerCompleteLogin => 'Abschließen';

  @override
  String get providerConnectedApiKey => 'Verbunden über API-Schlüssel';

  @override
  String get providerConnectedOauth => 'Verbunden';

  @override
  String providerConnectedAccount(String account) {
    return 'Verbunden · $account';
  }

  @override
  String get providerLocalReady => 'Lokal · bereit';

  @override
  String get providerNotConnected => 'Nicht verbunden';

  @override
  String get preparingWorkspace => 'Arbeitsbereich wird vorbereitet…';

  @override
  String provisioningRunningTasks(String repo) {
    return 'Worktree-Aufgaben für $repo werden ausgeführt…';
  }

  @override
  String provisioningCloningRepo(String repo) {
    return '$repo wird geklont…';
  }

  @override
  String provisioningCheckingOutPr(String repo) {
    return 'Pull Request wird in $repo ausgecheckt…';
  }

  @override
  String provisioningSettingUpAgent(String agent) {
    return 'Agent $agent wird eingerichtet…';
  }

  @override
  String get workspacePrepFailed => 'Einrichtung fehlgeschlagen';

  @override
  String get workspacePrepStopped => 'Einrichtung gestoppt';

  @override
  String get stopWorkspacePrep => 'Einrichtung stoppen';

  @override
  String get stopWorkspacePrepTooltip =>
      'Einrichtung dieses Arbeitsbereichs stoppen';

  @override
  String get stopWorkspacePrepConfirm =>
      'Einrichtung dieses Arbeitsbereichs stoppen? Das laufende Klonen wird verworfen – du kannst es hier neu starten.';

  @override
  String messageWillSendWhenReady(int count) {
    return '$count Nachricht(en) gesendet sobald bereit';
  }

  @override
  String get membersNav => 'Mitglieder';

  @override
  String get membersSettingsDescription =>
      'Personen mit Zugriff auf diesen Arbeitsbereich: Liste, Einladungen und Prüfprotokoll';

  @override
  String get memberRosterLabel => 'Mitgliederliste';

  @override
  String get memberRepoAccessAction => 'Repository-Zugriff';

  @override
  String memberRepoAccessTitle(String name) {
    return 'Repository-Zugriff für $name';
  }

  @override
  String get roleOwner => 'Eigentümer';

  @override
  String get roleAdmin => 'Admin';

  @override
  String get roleMember => 'Mitglied';

  @override
  String get roleViewer => 'Betrachter';

  @override
  String get roleGuest => 'Gast';

  @override
  String get removeMemberTitle => 'Mitglied entfernen';

  @override
  String removeMemberConfirm(String name) {
    return '$name aus diesem Arbeitsbereich entfernen? Der Zugriff geht sofort verloren.';
  }

  @override
  String removeMemberDocumentsNotice(int count, String name) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$name ist der einzige Eigentümer von $count Dokumenten. Wählen Sie, wer sie übernimmt.',
      one:
          '$name ist der einzige Eigentümer von 1 Dokument. Wählen Sie, wer es übernimmt.',
    );
    return '$_temp0';
  }

  @override
  String get removeMemberNewOwnerLabel => 'Neuer Eigentümer';

  @override
  String get removeMemberCheckFailed =>
      'Die Eigentumsrechte dieses Mitglieds konnten nicht geprüft werden.';

  @override
  String get transferOwnershipAction => 'Besitz übertragen';

  @override
  String get transferOwnershipTitle => 'Besitz übertragen';

  @override
  String transferOwnershipConfirm(String name) {
    return '$name zum Eigentümer dieses Arbeitsbereichs machen? Sie werden Administrator. Nur ein Eigentümer kann den Arbeitsbereich löschen oder die Rolle eines anderen Administrators ändern.';
  }

  @override
  String get transferOwnershipCta => 'Übertragen';

  @override
  String get auditTrailLabel => 'Audit-Protokoll der Berechtigungen';

  @override
  String get auditTrailDescription =>
      'Jede Freigabe und jede Ablehnung, per Hash verkettet: ein geänderter oder gelöschter Eintrag ist erkennbar.';

  @override
  String get auditVerifyChain => 'Kette prüfen';

  @override
  String auditChainIntact(int count) {
    return 'Kette intakt — $count Einträge geprüft';
  }

  @override
  String auditChainBroken(int seq, String reason) {
    return 'Kette bei Eintrag $seq unterbrochen: $reason';
  }

  @override
  String get auditEmpty => 'Noch keine Entscheidungen aufgezeichnet.';

  @override
  String get auditDenied => 'Abgelehnt';

  @override
  String get auditAllowed => 'Zugelassen';

  @override
  String auditOnBehalfOf(String user) {
    return 'für $user';
  }

  @override
  String get policyTemplatesLabel => 'Richtlinienvorlagen';

  @override
  String get policyTemplatesDescription =>
      'Wenden Sie eine Ausgangskonfiguration an oder übertragen Sie sie zwischen Arbeitsbereichen.';

  @override
  String get policyTemplateStrict => 'Streng';

  @override
  String get policyTemplateBalanced => 'Ausgewogen';

  @override
  String get policyTemplatePermissive => 'Freizügig';

  @override
  String get policyTemplateApply => 'Anwenden';

  @override
  String policyTemplateApplied(int count) {
    return '$count Regeln angewendet';
  }

  @override
  String get policyExport => 'Richtlinie kopieren';

  @override
  String get policyExported => 'Richtlinie in die Zwischenablage kopiert';

  @override
  String get policyImport => 'Richtlinie einfügen';

  @override
  String policyImported(int count) {
    return '$count Regeln importiert';
  }

  @override
  String get approveAndRemember => 'Für 8 Stunden freigeben';

  @override
  String get approveAndRememberTooltip =>
      'Gibt diese Aktion frei und fragt 8 Stunden lang nicht mehr nach ähnlichen Aktionen in diesem Raum. Läuft von selbst ab.';

  @override
  String get unknownUserLabel => 'Unbekannter Benutzer';

  @override
  String get inviteMember => 'Mitglied einladen';

  @override
  String get inviteRepoAccessHeader => 'Repository-Zugriff';

  @override
  String get inviteRepoAccessExplainer =>
      'Nur die angehakten Repositories werden mit der eingeladenen Person geteilt, auf der gewählten Stufe. Alles andere bleibt verborgen.';

  @override
  String get grantLevelRead => 'Lesen';

  @override
  String get grantLevelReview => 'Review';

  @override
  String get grantLevelWrite => 'Schreiben';

  @override
  String get inviteExpiryLabel => 'Läuft ab in';

  @override
  String get expiryOneDay => '1 Tag';

  @override
  String get expirySevenDays => '7 Tage';

  @override
  String get expiryThirtyDays => '30 Tage';

  @override
  String get createInviteAction => 'Einladung erstellen';

  @override
  String get inviteOneTimeCodeLabel => 'Einmalcode';

  @override
  String get inviteCodeShownOnce =>
      'Dieser Code wird nur einmal angezeigt — jetzt kopieren.';

  @override
  String get inviteLinkLabel => 'Einladungslink';

  @override
  String get inviteRedeemHint =>
      'Teilen Sie den Code mit der eingeladenen Person; sie löst ihn über Ihre Server-URL ein.';

  @override
  String get inviteScanQr => 'Oder zum Einlösen scannen';

  @override
  String get inviteLoopbackWarningTitle =>
      'Die Einladung verweist auf eine lokale Adresse';

  @override
  String get inviteLoopbackWarningBody =>
      'Mitwirkende auf anderen Computern können diesen Server nicht erreichen. Starten Sie einen Tunnel (Einstellungen → Integrationen → Diesen Server freigeben) oder binden Sie ihn an Ihr Netzwerk, damit externe Benutzer eine Verbindung herstellen können.';

  @override
  String get inviteStatusOpen => 'Offen';

  @override
  String get inviteStatusUsed => 'Verwendet';

  @override
  String get inviteStatusRevoked => 'Widerrufen';

  @override
  String get inviteStatusExpired => 'Abgelaufen';

  @override
  String inviteCreatedTime(String time) {
    return 'Erstellt $time';
  }

  @override
  String inviteExpiresOn(String date) {
    return 'läuft ab am $date';
  }

  @override
  String get noActivityYet => 'Noch keine Aktivität';

  @override
  String get couldNotLoadMembers => 'Mitglieder konnten nicht geladen werden';

  @override
  String get couldNotLoadInvites => 'Einladungen konnten nicht geladen werden';

  @override
  String get couldNotLoadActivity => 'Aktivität konnte nicht geladen werden';

  @override
  String get yourDevices => 'Ihre Geräte';

  @override
  String get yourDevicesDescription =>
      'Mit Ihrem Konto auf diesem Server gekoppelte Clients.';

  @override
  String get noOwnDevices => 'Noch keine Geräte mit Ihrem Konto gekoppelt';

  @override
  String get renameDeviceTitle => 'Gerät umbenennen';

  @override
  String get revokeDeviceTitle => 'Gerät widerrufen';

  @override
  String revokeDeviceConfirm(String label) {
    return '$label widerrufen? Das Gerät wird sofort getrennt und kann diesen Server nicht mehr erreichen.';
  }

  @override
  String devicePairedTime(String time) {
    return 'Gekoppelt $time';
  }

  @override
  String deviceLastSeenTime(String time) {
    return 'Zuletzt gesehen $time';
  }

  @override
  String get deviceNeverSeen => 'Nie verbunden';

  @override
  String get deviceAwaitingApproval => 'Wartet auf Freigabe';

  @override
  String get profileSectionLabel => 'Profil';

  @override
  String get displayNameLabel => 'Anzeigename';

  @override
  String get emailLabel => 'E-Mail';

  @override
  String get gitAuthorNameLabel => 'Git-Autorname';

  @override
  String get gitAuthorEmailLabel => 'Git-Autor-E-Mail';

  @override
  String get profileSaved => 'Profil gespeichert';

  @override
  String get presenceOnline => 'Online';

  @override
  String get presenceIdle => 'Inaktiv';

  @override
  String get presenceTyping => 'Schreibt…';

  @override
  String presenceNameStatus(String name, String status) {
    return '$name — $status';
  }

  @override
  String get presenceRailLabel => 'Wer ist online';

  @override
  String presencePlusCount(int count) {
    return '+$count';
  }

  @override
  String get dndTooltipOn => 'Nicht stören aktivieren';

  @override
  String get dndTooltipOff => 'Nicht stören deaktivieren';

  @override
  String get startPresenting => 'Präsentation starten';

  @override
  String get stopPresenting => 'Präsentation beenden';

  @override
  String spotlightPresentingBanner(String name) {
    return '$name präsentiert';
  }

  @override
  String get spotlightLeave => 'Verlassen';

  @override
  String typingIndicator(String name) {
    return '$name schreibt gerade…';
  }

  @override
  String get ideTabNotes => 'Notizen';

  @override
  String get ideSidebarAllViews => 'Alle Ansichten';

  @override
  String ideSidebarAllViewsHidden(int count) {
    return 'Alle Ansichten ($count ausgeblendet)';
  }

  @override
  String get ideSidebarPinView => 'An Seitenleiste anheften';

  @override
  String get ideSidebarUnpinView => 'Von Seitenleiste lösen';

  @override
  String get notesEmptyHint =>
      'Füge eine Notiz für alle hinzu, die diese Unterhaltung übernehmen…';

  @override
  String get notesEditTooltip => 'Notiz bearbeiten';

  @override
  String notesUpdatedBy(String name, String time) {
    return 'Aktualisiert von $name · $time';
  }

  @override
  String notesEditingHint(String name) {
    return '$name bearbeitet gerade';
  }

  @override
  String get notesSaveFailed => 'Notiz konnte nicht gespeichert werden';

  @override
  String get reactionAddTooltip => 'Reaktion hinzufügen';

  @override
  String reactionToggleTooltip(String emoji) {
    return 'Mit $emoji reagieren';
  }

  @override
  String get reactionThumbsUp => 'Daumen hoch';

  @override
  String get reactionThumbsDown => 'Daumen runter';

  @override
  String get reactionLaugh => 'Lachen';

  @override
  String get reactionHooray => 'Hurra';

  @override
  String get reactionConfused => 'Verwirrt';

  @override
  String get reactionHeart => 'Herz';

  @override
  String get reactionRocket => 'Rakete';

  @override
  String get reactionEyes => 'Augen';

  @override
  String get commentReact => 'Reagieren';

  @override
  String get commentResolveThread => 'Thread lösen';

  @override
  String get commentReopenThread => 'Thread wieder öffnen';

  @override
  String get commentCopyLink => 'Link zum Kommentar kopieren';

  @override
  String get commentCopyMarkdown => 'Als Markdown kopieren';

  @override
  String get commentCopyThreadMarkdown => 'Thread als Markdown kopieren';

  @override
  String get commentCopyPrompt => 'Als Prompt kopieren';

  @override
  String get commentCopyThreadPrompt => 'Thread als Prompt kopieren';

  @override
  String get commentSendToAgent => 'An Agent senden';

  @override
  String get commentDelete => 'Kommentar löschen';

  @override
  String get commentEdit => 'Kommentar bearbeiten';

  @override
  String get commentActions => 'Kommentaraktionen';

  @override
  String get commentDeleteTitle => 'Diesen Kommentar löschen?';

  @override
  String get commentDeleteBody => 'Er wird aus dem Pull Request entfernt.';

  @override
  String get commentSentToAgent => 'An den Agenten gesendet';

  @override
  String get commentSendFailed =>
      'Kommentar konnte nicht an einen Agenten gesendet werden';

  @override
  String get commentDeleteFailed => 'Kommentar konnte nicht gelöscht werden';

  @override
  String get autonomyDialLabel => 'Autonomie';

  @override
  String get autonomyProposeOnly => 'Nur vorschlagen';

  @override
  String get autonomyActWithApproval => 'Mit Genehmigung handeln';

  @override
  String get autonomyActFreely => 'Frei handeln';

  @override
  String get autonomyDefaultOption => 'Standard';

  @override
  String get checkerLabel => 'Prüfer';

  @override
  String get checkerNone => 'Keiner';

  @override
  String get checkerCaption =>
      'Der Prüfer überprüft abgeschlossene Läufe anderer Agenten.';

  @override
  String get takeoverTooltip => 'Arbeitsverzeichnis übernehmen';

  @override
  String get takeoverBannerSelf =>
      'Du hast das Arbeitsverzeichnis dieser Unterhaltung übernommen';

  @override
  String takeoverBannerOther(String name) {
    return '$name hat das Arbeitsverzeichnis dieser Unterhaltung übernommen';
  }

  @override
  String get handBackButton => 'Zurückgeben';

  @override
  String get handBackDialogTitle => 'Arbeitsverzeichnis zurückgeben';

  @override
  String get handBackDialogNoteHint => 'Optionale Notiz für den Agenten…';

  @override
  String takeoverFailed(String message) {
    return 'Übernahme fehlgeschlagen: $message';
  }

  @override
  String handBackFailed(String message) {
    return 'Zurückgeben fehlgeschlagen: $message';
  }

  @override
  String get planReject => 'Ablehnen';

  @override
  String get recentLabel => 'Zuletzt verwendet';

  @override
  String get cheatSheetTitle => 'Tastenkürzel';

  @override
  String get cheatSheetGlobal => 'Global';

  @override
  String get cheatSheetThisScreen => 'Dieser Bildschirm';

  @override
  String get cheatSheetReservedInBrowser => 'Vom Browser reserviert';

  @override
  String get keybindingCheatSheet => 'Tastenkürzel';

  @override
  String get keybindingUndo => 'Rückgängig';

  @override
  String get keybindingRedo => 'Wiederholen';

  @override
  String get undone => 'Rückgängig gemacht';

  @override
  String get redone => 'Wiederholt';

  @override
  String get undoFailed => 'Rückgängig machen fehlgeschlagen';

  @override
  String get undoLabelTicketEdit => 'Ticketbearbeitung';

  @override
  String get undoLabelMessageEdit => 'Nachrichtenbearbeitung';

  @override
  String get undoLabelTodoStatus => 'Aufgabenstatus';

  @override
  String get inboxTitle => 'Posteingang';

  @override
  String get inboxReview => 'Prüfen';

  @override
  String get inboxOpen => 'Öffnen';

  @override
  String get inboxAllCaughtUp => 'Alles erledigt';

  @override
  String get inboxGitHubDownTitle =>
      'GitHub ist möglicherweise nicht erreichbar';

  @override
  String inboxGitHubDownBody(String status) {
    return 'GitHub meldet: $status. Es können also Pull Requests in dieser Liste fehlen, statt wirklich erledigt zu sein.';
  }

  @override
  String get inboxGitHubIdentityTitle =>
      'Dein GitHub-Konto konnte nicht bestätigt werden';

  @override
  String get inboxGitHubIdentityBody =>
      'Der Posteingang wird danach sortiert, wer du auf GitHub bist. Solange das nicht geladen ist, bleibt die Liste leer — auch wenn Pull Requests auf dich warten.';

  @override
  String get inboxSeverityBlocking => 'Blockiert';

  @override
  String get inboxSeverityWaiting => 'Wartet';

  @override
  String get inboxSeverityInfo => 'Info';

  @override
  String get inboxSyncFailed => 'Synchronisierung fehlgeschlagen';

  @override
  String get inboxNeedsYourAttention => 'Braucht deine Aufmerksamkeit';

  @override
  String get inboxSectionNeedsYourReview => 'Wartet auf dein Review';

  @override
  String get inboxSectionReturnedToYou => 'An dich zurückgegeben';

  @override
  String get inboxSectionApproved => 'Genehmigt';

  @override
  String get inboxSectionDrafts => 'Entwürfe';

  @override
  String get inboxSectionWaitingForReviewers => 'Wartet auf Reviewer';

  @override
  String get inboxSectionMergingAndMerged =>
      'Wird gemergt und kürzlich gemergt';

  @override
  String get inboxSectionWaitingForAuthor => 'Wartet auf den Autor';

  @override
  String get inboxColumnTitle => 'Titel';

  @override
  String get inboxColumnChanges => 'Änderungen';

  @override
  String get inboxColumnUpdated => 'Aktualisiert';

  @override
  String get inboxReviewApproved => 'Genehmigt';

  @override
  String get inboxReviewChangesRequested => 'Änderungen angefordert';

  @override
  String get inboxHeroSubtitle =>
      'Jeder Pull Request, der dich betrifft, sortiert nach dem nächsten Schritt.';

  @override
  String inboxHeroNeedsReview(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Pull Requests warten auf dein Review',
      one: '1 Pull Request wartet auf dein Review',
    );
    return '$_temp0';
  }

  @override
  String inboxHeroReturnedToYou(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count an dich zurück',
      one: '1 an dich zurück',
    );
    return '$_temp0';
  }

  @override
  String get optimisticChangeReverted =>
      'Diese Änderung wurde nicht gespeichert und zurückgesetzt';

  @override
  String get offlinePendingLabel => 'ausstehend';

  @override
  String get offlineSyncingLabel => 'synchronisiert';

  @override
  String get copyLinkLabel => 'Link zu dieser Seite kopieren';

  @override
  String get agentsSectionLabel => 'Agenten';

  @override
  String get fleetWorkersTitle => 'Worker';

  @override
  String get fleetWorkersSubtitle => 'Maschinen, die für Jobs verfügbar sind';

  @override
  String get fleetJobsTitle => 'Jobs';

  @override
  String get fleetJobsSubtitle => 'Arbeit, die über die Flotte verteilt ist';

  @override
  String get fleetNoWorkers =>
      'Noch keine Worker — eine zweite Maschine, die `cc_worker --server <url>` ausführt, tritt der Flotte bei.';

  @override
  String get fleetNoJobs => 'Keine Jobs.';

  @override
  String get fleetError => 'Flotte konnte nicht geladen werden';

  @override
  String fleetCores(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Kerne',
      one: '1 Kern',
    );
    return '$_temp0';
  }

  @override
  String fleetHeartbeat(String time) {
    return 'Heartbeat $time';
  }

  @override
  String get fleetNoHeartbeat => 'Noch kein Heartbeat';

  @override
  String fleetLastErrorLabel(String error) {
    return 'Letzter Fehler: $error';
  }

  @override
  String get fleetDrain => 'Entleeren';

  @override
  String get fleetResume => 'Fortsetzen';

  @override
  String get fleetRevoke => 'Widerrufen';

  @override
  String get fleetRemove => 'Entfernen';

  @override
  String get fleetRevokeTitle => 'Worker widerrufen?';

  @override
  String fleetRevokeBody(String name) {
    return '$name widerrufen? Die Sitzung endet und aktive Jobs werden neu zugewiesen.';
  }

  @override
  String get fleetRemoveTitle => 'Worker entfernen?';

  @override
  String fleetRemoveBody(String name) {
    return '$name aus der Flotte entfernen? Dadurch wird der Datensatz gelöscht.';
  }

  @override
  String get fleetActionFailed => 'Aktion fehlgeschlagen';

  @override
  String get fleetJobUnassigned => 'Nicht zugewiesen';

  @override
  String fleetJobAttempts(int attempts, int max) {
    return '$attempts/$max Versuche';
  }

  @override
  String get fleetPlacementReasons => 'Platzierungsentscheidungen';

  @override
  String get fleetNoPlacements => 'Noch keine Platzierungsentscheidungen.';

  @override
  String get fleetStatusOnline => 'Online';

  @override
  String get fleetStatusDraining => 'Wird geleert';

  @override
  String get fleetStatusOffline => 'Offline';

  @override
  String get fleetStatusIncompatible => 'Inkompatibel';

  @override
  String get fleetStatusRevoked => 'Widerrufen';

  @override
  String get fleetJobStatusQueued => 'In Warteschlange';

  @override
  String get fleetJobStatusRunning => 'Läuft';

  @override
  String get fleetJobStatusSucceeded => 'Erfolgreich';

  @override
  String get fleetJobStatusFailed => 'Fehlgeschlagen';

  @override
  String get fleetJobStatusCancelled => 'Abgebrochen';

  @override
  String get evalsNoSuites => 'Noch keine Eval-Suiten.';

  @override
  String get evalsError => 'Evals konnten nicht geladen werden';

  @override
  String get evalsStarterBadge => 'Vorlage';

  @override
  String evalsDefaultBatch(int count) {
    return 'Standard-Batch von $count';
  }

  @override
  String get evalsRecentRuns => 'Letzte Durchläufe';

  @override
  String get evalsNoRuns => 'Noch keine Durchläufe.';

  @override
  String get evalsPassRate => 'Erfolgsquote';

  @override
  String evalsBatchTimes(int count) {
    return '× $count';
  }

  @override
  String evalsTriggeredBy(String who) {
    return 'von $who';
  }

  @override
  String evalsRunFinished(String rate) {
    return 'Eval abgeschlossen — $rate bestanden';
  }

  @override
  String get evalsRunFailed => 'Suite konnte nicht ausgeführt werden';

  @override
  String get evalsRun => 'Ausführen';

  @override
  String get evalsStatusQueued => 'In Warteschlange';

  @override
  String get evalsStatusRunning => 'Läuft';

  @override
  String get evalsStatusPassed => 'Bestanden';

  @override
  String get evalsStatusFailed => 'Fehlgeschlagen';

  @override
  String get bannerCalendarReconnect => 'Erneut verbinden';

  @override
  String get bannerView => 'Anzeigen';

  @override
  String get soundscapeTitle => 'Klanglandschaften';

  @override
  String get soundscapePlay => 'Wiedergeben';

  @override
  String get soundscapePause => 'Pause';

  @override
  String get soundscapeMoodLabel => 'Stimmung';

  @override
  String get soundscapeMoodFocus => 'Fokus';

  @override
  String get soundscapeMoodRelax => 'Entspannung';

  @override
  String get soundscapeMoodSleep => 'Schlaf';

  @override
  String get soundscapeMoodRise => 'Aufstieg';

  @override
  String get soundscapeVolumeLabel => 'Lautstärke';

  @override
  String get soundscapeTuneLabel => 'Abstimmung';

  @override
  String get soundscapeTuneMellow => 'Sanft';

  @override
  String get soundscapeTuneBright => 'Hell';

  @override
  String get soundscapeTuneEnergetic => 'Energisch';

  @override
  String get soundscapeTuneSpacy => 'Sphärisch';

  @override
  String get soundscapeTuneResetHint => 'Zum Zurücksetzen doppelt tippen';

  @override
  String get soundscapeSceneLabel => 'Aktuelle Wiedergabe';

  @override
  String get soundscapeSceneLoading => 'Klangbild wird abgestimmt…';

  @override
  String soundscapeTemperature(int degrees) {
    return '$degrees °C';
  }

  @override
  String get soundscapeLocationLabel => 'Standort';

  @override
  String get soundscapeLocationDetecting => 'Standort wird ermittelt…';

  @override
  String get soundscapeLocationAutoNote =>
      'Der Standort kommt von diesem Gerät.';

  @override
  String get soundscapeRefreshWeather => 'Wetter aktualisieren';

  @override
  String get soundscapeAutoStartLabel => 'Mit Fokusmodus starten';

  @override
  String get soundscapeAutoStartDescription =>
      'Automatisch eine Klanglandschaft abspielen, wenn du eine Fokus-Sitzung startest.';

  @override
  String get soundscapeReturnToApp => 'Zurück zur App';

  @override
  String get soundscapePopOut => 'Player abdocken';

  @override
  String get discussion => 'Diskussion';

  @override
  String get chat => 'Chat';

  @override
  String get saving => 'Speichern…';

  @override
  String get saved => 'Gespeichert';

  @override
  String get saveFailed => 'Speichern fehlgeschlagen';

  @override
  String get commitAndPush => 'Commit & Push';

  @override
  String get commit => 'Commit';

  @override
  String get commitAmend => 'Commit (ändern)';

  @override
  String get commitAndSync => 'Commit & synchronisieren';

  @override
  String get scmSyncChanges => 'Änderungen synchronisieren';

  @override
  String get scmPublishBranch => 'Branch veröffentlichen';

  @override
  String get scmSyncFailed => 'Synchronisierung fehlgeschlagen';

  @override
  String get scmSyncDirty =>
      'Änderungen vor dem Synchronisieren committen oder verwerfen';

  @override
  String get scmSynced => 'Synchronisiert';

  @override
  String get scmPushRefused => 'Push wurde abgelehnt';

  @override
  String get scmPulledPushRefused => 'Gezogen, aber der Push wurde abgelehnt';

  @override
  String get scmPushRefusedHint =>
      'Die Gegenstelle oder ein Hook hat die Aktualisierung abgelehnt';

  @override
  String get scmSelectBranch => 'Branch zum Auschecken wählen';

  @override
  String get scmCreateBranch => 'Neuen Branch erstellen…';

  @override
  String get scmCreateBranchFrom => 'Neuen Branch erstellen von…';

  @override
  String get scmCheckoutDetached => 'Losgelöst auschecken…';

  @override
  String get scmBranchName => 'Branch-Name';

  @override
  String get scmCreateBranchTitle => 'Branch erstellen';

  @override
  String scmFromRef(String ref) {
    return 'Von ⁨$ref⁩';
  }

  @override
  String get scmCheckoutFailed => 'Branch konnte nicht gewechselt werden';

  @override
  String get scmCheckoutDirty =>
      'Änderungen committen oder verwerfen, bevor der Branch gewechselt wird';

  @override
  String scmSwitchedToBranch(String branch) {
    return 'Zu ⁨$branch⁩ gewechselt';
  }

  @override
  String scmDetachedAt(String ref) {
    return 'Losgelöst bei ⁨$ref⁩';
  }

  @override
  String get scmDetachedHead => 'Losgelöster HEAD';

  @override
  String get scmNoBranches => 'Keine passenden Branches';

  @override
  String get scmBranches => 'Branches';

  @override
  String get scmRemoteBranches => 'Remote-Branches';

  @override
  String get scmTags => 'Tags';

  @override
  String get scmPickStartPoint => 'Startpunkt wählen';

  @override
  String get scmSwitchBranch => 'Branch wechseln';

  @override
  String get scmPullConflictTitle => 'Pull würde Konflikte erzeugen';

  @override
  String scmPullConflictBody(int count, String branch) {
    return 'Das Ziehen von $count Commits auf ⁨$branch⁩ würde mit der Arbeit in diesem Checkout kollidieren.';
  }

  @override
  String get scmAskAi => 'KI fragen';

  @override
  String scmResolveConflictPrompt(String branch, String repo, int count) {
    return 'Ziehe ⁨$branch⁩ in ⁨$repo⁩. Der Branch liegt $count Commits hinter seinem Upstream, und der Pull kollidiert mit der lokalen Arbeit. Löse die Konflikte und schließe den Pull ab.';
  }

  @override
  String commitMessageOnBranch(String shortcut, String branch) {
    return 'Nachricht ($shortcut zum Committen auf „$branch“)';
  }

  @override
  String get committed => 'Commit erstellt';

  @override
  String get commitAmended => 'Commit geändert';

  @override
  String get commitFailed => 'Commit fehlgeschlagen';

  @override
  String get moreCommitActions => 'Weitere Commit-Aktionen';

  @override
  String get sourceControl => 'Versionsverwaltung';

  @override
  String get openInEditor => 'Im Editor öffnen';

  @override
  String get regexTesterTitle => 'Regulären Ausdruck testen';

  @override
  String get regexTesterHint => 'Beispiel eingeben';

  @override
  String get regexMatch => 'Treffer';

  @override
  String get regexNoMatch => 'Kein Treffer';

  @override
  String get regexInvalidPattern => 'Ungültiges Muster';

  @override
  String get symbolLookupNone =>
      'Keine Definition im Index oder in diesem Pull Request';

  @override
  String get symbolLookupInDiff => 'In diesem Pull Request gefunden';

  @override
  String get symbolLookupFromBase =>
      'Aus dem Basis-Checkout — der Worktree dieses PR ist noch nicht indexiert';

  @override
  String get symbolImplementations => 'Implementierungen';

  @override
  String symbolCallersCount(int count) {
    return '$count Aufrufer';
  }

  @override
  String get commitMessageHint => 'Commit-Nachricht';

  @override
  String get pushedToPr => 'Zur PR gepusht';

  @override
  String get pushFailed => 'Push fehlgeschlagen';

  @override
  String get reviewFindings => 'Befunde';

  @override
  String get treeLabel => 'Baum';

  @override
  String get diffViewSettings => 'Diff-Ansichtseinstellungen';

  @override
  String get splitViewLabel => 'Geteilt';

  @override
  String get unifiedViewLabel => 'Einheitlich';

  @override
  String get wrapLines => 'Zeilenumbruch';

  @override
  String get shiftClickSelectRange => 'Umschalt+Klick für Bereichsauswahl';

  @override
  String diffFilesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Dateien',
      one: '1 Datei',
    );
    return '$_temp0';
  }

  @override
  String prComplexityLoc(String loc) {
    return '$loc LOC';
  }

  @override
  String prComplexityTooltipSmall(String files, int minutes) {
    return 'Kleiner PR — $files, ~$minutes Min. Review';
  }

  @override
  String prComplexityTooltipMedium(String files, int minutes) {
    return 'Mittlerer PR — $files, ~$minutes Min. für das Review einplanen';
  }

  @override
  String prComplexityTooltipLarge(String files) {
    return 'Großer PR — $files, vor dem Review aufteilen';
  }

  @override
  String get searchInFiles => 'In Dateien suchen';

  @override
  String get showFileList => 'Dateiliste anzeigen';

  @override
  String get searchInFilesHintField => 'In Dateien suchen…';

  @override
  String get searchInFilesHint => 'In den Dateien des Pull Requests suchen';

  @override
  String get searchInWholeRepo => 'Im ganzen Repository suchen';

  @override
  String get searchInThisPullRequest => 'In diesem Pull Request suchen';

  @override
  String get searchNoResults => 'Keine Ergebnisse';

  @override
  String searchResultsCount(int count, int files) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Ergebnisse',
      one: '1 Ergebnis',
    );
    String _temp1 = intl.Intl.pluralLogic(
      files,
      locale: localeName,
      other: '$files Dateien',
      one: '1 Datei',
    );
    return '$_temp0 in $_temp1';
  }

  @override
  String get discardChangesTitle => 'Änderungen verwerfen?';

  @override
  String discardChangesMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Dateien',
      one: '1 Datei',
    );
    return '$_temp0 auf HEAD zurücksetzen? Das kann nicht rückgängig gemacht werden.';
  }

  @override
  String get discardAll => 'Alle verwerfen';

  @override
  String get discardFailed => 'Änderungen konnten nicht verworfen werden';

  @override
  String discardedFiles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Dateien verworfen',
      one: '1 Datei verworfen',
    );
    return '$_temp0';
  }

  @override
  String discardedWithSkipped(int reverted, int skipped) {
    String _temp0 = intl.Intl.pluralLogic(
      reverted,
      locale: localeName,
      other: '$reverted Dateien verworfen',
      one: '1 Datei verworfen',
    );
    return '$_temp0; $skipped übersprungen (nicht verfolgt)';
  }

  @override
  String get prWorktreeUnavailable => 'Arbeitsbereich nicht bereit';

  @override
  String get prWorktreeUnavailableHint =>
      'Die Dateien des Pull Requests konnten nicht vorbereitet werden. Öffnen Sie den Pull Request erneut, um es noch einmal zu versuchen.';

  @override
  String get timestampRelativeLabel => 'Relativ';

  @override
  String get timestampRawLabel => 'Zeitstempel';

  @override
  String get previewDeployment => 'Vorschau-Deployment';

  @override
  String previewDeploymentTab(String site) {
    return 'Vorschau: $site';
  }

  @override
  String get askForReview => 'Review anfragen…';

  @override
  String get closePrsConfirmTitle => 'Pull Requests schließen?';

  @override
  String closePrsConfirmBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Pull Requests schließen?',
      one: '1 Pull Request schließen?',
    );
    return '$_temp0';
  }

  @override
  String closedCountPrs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Pull Requests geschlossen',
      one: '1 Pull Request geschlossen',
    );
    return '$_temp0';
  }

  @override
  String assignedCountPrs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Pull Requests zugewiesen',
      one: '1 Pull Request zugewiesen',
    );
    return '$_temp0';
  }

  @override
  String requestedReviewCountPrs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Review für $count Pull Requests angefragt',
      one: 'Review für 1 Pull Request angefragt',
    );
    return '$_temp0';
  }

  @override
  String bulkActionPartialFailure(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Aktionen fehlgeschlagen',
      one: '1 Aktion fehlgeschlagen',
    );
    return '$_temp0';
  }

  @override
  String get diagram => 'Diagramm';

  @override
  String get diagramViewSource => 'Quelltext anzeigen';

  @override
  String get diagramHideSource => 'Quelltext ausblenden';

  @override
  String diagramPreviewUnavailable(String reason) {
    return 'Diagrammvorschau nicht verfügbar ($reason)';
  }

  @override
  String get planUnavailable => 'Plan nicht verfügbar';

  @override
  String planStepCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Schritte',
      one: '1 Schritt',
    );
    return '$_temp0';
  }

  @override
  String get planApproveAndRun => 'Genehmigen und starten';

  @override
  String get planStatusProposed => 'Plan';

  @override
  String get planStatusApproved => 'Plan genehmigt';

  @override
  String get planStatusRejected => 'Plan abgelehnt';

  @override
  String get planStatusSuperseded => 'Plan ersetzt';

  @override
  String planRevisionLabel(int revision) {
    return 'Revision $revision';
  }

  @override
  String get planOpen => 'Plan öffnen';

  @override
  String get planTabTitle => 'Plan';

  @override
  String get planRefineTitle => 'Plan überarbeiten';

  @override
  String get planRefineHint => 'Was soll sich ändern?';

  @override
  String get planRejectTitle => 'Plan ablehnen';

  @override
  String get planRejectReasonHint => 'Warum? (optional)';

  @override
  String get planStepsHeading => 'Schritte';

  @override
  String get planClarificationsHeading => 'Klarstellungen';

  @override
  String planDependsOn(String steps) {
    return 'Hängt ab von $steps';
  }

  @override
  String get modeDegraded => 'Eingeschränkt';

  @override
  String modeDegradedTooltip(String mode, String adapter) {
    return 'Der Modus $mode auf $adapter verlässt sich nur auf die Sandbox; die eigenen Dateiwerkzeuge des Agenten werden nicht abgefangen.';
  }

  @override
  String get artifactUnavailable => 'Artefakt nicht verfügbar';

  @override
  String artifactRevisionLabel(int count) {
    return '$count Revisionen';
  }

  @override
  String get artifactShowMore => 'Mehr anzeigen';

  @override
  String get artifactShowLess => 'Weniger anzeigen';

  @override
  String get artifactCopy => 'Kopieren';

  @override
  String get artifactCopied => 'Artefakt kopiert';

  @override
  String get artifactsTabLabel => 'Artefakte';

  @override
  String get ideTabMemory => 'Speicher';

  @override
  String get spaceMemoryEmptyTitle => 'Dieser Bereich hat noch keinen Speicher';

  @override
  String get spaceMemoryEmptyBody =>
      'Jeder Lauf in diesem Bereich liest seinen Speicher, bevor er startet. Halten Sie Entscheidungen, Konventionen und Orte fest und hängen Sie die wichtigen Tickets und Dokumente an.';

  @override
  String get spaceMemoryEmptyReadOnly =>
      'Jeder Lauf in diesem Bereich liest seinen Speicher, bevor er startet. Bisher hat ihn niemand geschrieben.';

  @override
  String get spaceMemoryWrite => 'Speicher schreiben';

  @override
  String get spaceMemoryEdit => 'Bearbeiten';

  @override
  String get spaceMemoryEditorHint =>
      'Entscheidungen, Konventionen, Orte, offene Fragen…';

  @override
  String spaceMemoryUpdatedBy(String name, String time) {
    return 'Aktualisiert von $name $time';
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
      other: '$countString von $limitString Zeichen',
      one: '$countString von 1 Zeichen',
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
          '$overString Zeichen über dem Limit. Halten Sie den Speicher kurz und hängen Sie für längeres Material ein Dokument an.',
      one:
          '1 Zeichen über dem Limit. Halten Sie den Speicher kurz und hängen Sie für längeres Material ein Dokument an.',
    );
    return '$_temp0';
  }

  @override
  String get spaceMemoryReadOnly =>
      'Sie können diesen Speicher lesen, aber nicht ändern.';

  @override
  String get spaceMemoryConflictTitle =>
      'Der Speicher wurde geändert, während Sie bearbeiteten';

  @override
  String get spaceMemoryConflictBody =>
      'Vergleichen Sie die gespeicherte Version mit Ihrem Entwurf und laden Sie dann die gespeicherte Version oder speichern Sie Ihren Entwurf darüber.';

  @override
  String get spaceMemoryConflictLatest => 'Gespeicherte Version';

  @override
  String get spaceMemoryConflictDraft => 'Ihr Entwurf';

  @override
  String get spaceMemoryConflictReload => 'Gespeicherte Version laden';

  @override
  String get spaceMemoryConflictOverwrite => 'Meinen Entwurf darüber speichern';

  @override
  String get spaceMemoryAttachmentsTitle => 'Angehängt';

  @override
  String spaceMemoryAttachmentsCount(int count, int limit) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);
    final intl.NumberFormat limitNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String limitString = limitNumberFormat.format(limit);

    return '$countString von $limitString';
  }

  @override
  String get spaceMemoryAttachmentsEmpty =>
      'Hängen Sie die Tickets und Dokumente an, die jeder Lauf in diesem Bereich kennen sollte.';

  @override
  String get spaceMemoryAttach => 'Anhängen';

  @override
  String spaceMemoryAttachmentsFull(int limit) {
    final intl.NumberFormat limitNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String limitString = limitNumberFormat.format(limit);

    String _temp0 = intl.Intl.pluralLogic(
      limit,
      locale: localeName,
      other:
          'Der Speicher hält höchstens $limitString Anhänge. Entfernen Sie einen, um einen anderen anzuhängen.',
      one:
          'Der Speicher hält höchstens 1 Anhang. Entfernen Sie ihn, um einen anderen anzuhängen.',
    );
    return '$_temp0';
  }

  @override
  String get spaceMemoryAttachmentNotReadable => 'Für Sie nicht lesbar';

  @override
  String get spaceMemoryAttachmentMissing => 'Gelöscht oder im Papierkorb';

  @override
  String get spaceMemoryKindTicket => 'Ticket';

  @override
  String get spaceMemoryKindDocument => 'Dokument';

  @override
  String spaceMemoryAttachmentLabel(String title, String state) {
    return '$title · $state';
  }

  @override
  String get spaceMemoryPickerTitle => 'An den Speicher des Bereichs anhängen';

  @override
  String get spaceMemoryPickerSearch => 'Tickets und Dokumente suchen';

  @override
  String get spaceMemoryPickerTickets => 'Tickets';

  @override
  String get spaceMemoryPickerDocuments => 'Dokumente';

  @override
  String get spaceMemoryPickerNoMatches => 'Nichts gefunden';

  @override
  String get spaceMemoryPickerAttached => 'Angehängt';

  @override
  String get spaceMemoryRefusalConflict =>
      'Der Speicher wurde geändert, seit Sie ihn geöffnet haben. Laden Sie die gespeicherte Version und versuchen Sie es erneut.';

  @override
  String get spaceMemoryRefusalTooLong =>
      'Der Speicher ist zu lang. Halten Sie ihn kurz und hängen Sie für längeres Material ein Dokument an.';

  @override
  String get spaceMemoryRefusalAttachmentsFull =>
      'Der Speicher hat bereits so viele Anhänge, wie er aufnehmen kann. Entfernen Sie zuerst einen.';

  @override
  String get artifactsEmptyTitle => 'Noch keine Artefakte';

  @override
  String get artifactsEmptyBody =>
      'Wenn ein Agent hier eine Tabelle, ein Diagramm oder eine Grafik veröffentlicht, erscheint sie in dieser Liste.';

  @override
  String get artifactRevisionPickerLabel => 'Revision';

  @override
  String get artifactRestoreRevision => 'Diese Revision wiederherstellen';

  @override
  String get artifactOpenInTab => 'In Tab öffnen';

  @override
  String get artifactTitleFallback => 'Artefakt';

  @override
  String get providerGenerationLabel => 'Standardwerte für die Generierung';

  @override
  String get providerGenerationHint =>
      'Lass ein Feld leer, um den Standardwert des Endpunkts zu verwenden. Modelle veröffentlichen eigene Ausgabegrenzen und Sampling-Rezepte; andere Werte können sie verschlechtern.';

  @override
  String get providerMaxTokensLabel => 'Max. Ausgabetokens';

  @override
  String get addModel => 'Modell hinzufügen';

  @override
  String get modelListTitle => 'Modellliste';

  @override
  String get railProvidersGroup => 'Anbieter';

  @override
  String get railCustomProvidersGroup => 'Eigene Anbieter';

  @override
  String get editModelSettings => 'Modell bearbeiten';

  @override
  String get modelIdLabel => 'Modell-ID';

  @override
  String get modelIdImmutableHint =>
      'Die Kennung, die der Endpunkt ausliefert; nach dem Auflisten fest.';

  @override
  String get contextWindowLabel => 'Kontextfenster';

  @override
  String get inputTypesLabel => 'Eingabetypen';

  @override
  String get outputTypesLabel => 'Ausgabetypen';

  @override
  String get modalityText => 'Text';

  @override
  String get modalityImage => 'Bild';

  @override
  String get modalityAudio => 'Audio';

  @override
  String get modalityVideo => 'Video';

  @override
  String get modalityPdf => 'PDF';

  @override
  String get modelOverrideReset => 'Auf automatisch zurücksetzen';

  @override
  String get modelOverrideEdited => 'Bearbeitet';

  @override
  String get manualModelBadge => 'Manuell hinzugefügt';

  @override
  String get modelIdRequired => 'Gib eine Modellkennung ein.';

  @override
  String get modelTokensInvalid =>
      'Gib eine positive ganze Zahl von Token ein.';

  @override
  String get removeModelAction => 'Modell entfernen';

  @override
  String removeModelConfirmTitle(String model) {
    return '$model entfernen?';
  }

  @override
  String get removeModelConfirmBody =>
      'Das Modell verlässt die Liste und darauf festgelegte Agenten funktionieren nicht mehr. Der Anbieter bleibt unverändert.';

  @override
  String get addModelProviderTitle => 'Modellanbieter hinzufügen';

  @override
  String get addModelProviderDescription =>
      'Konfiguriere einen eigenen API-Endpunkt und seine Modelle.';

  @override
  String get modelListEmptyHint =>
      'Keine Modelle konfiguriert. Füge ein Modell hinzu, um es im Chat zu nutzen.';

  @override
  String get addProviderModelsHint =>
      'Modelle werden live abgerufen, sobald der Endpunkt antwortet. Füge nur dann eines von Hand hinzu, wenn er seine eigenen nicht auflisten kann.';

  @override
  String get providerTemperatureLabel => 'Temperatur';

  @override
  String get providerTopPLabel => 'Top-p';

  @override
  String get providerTopKLabel => 'Top-k';

  @override
  String get providerGenerationSaved =>
      'Standardwerte für die Generierung gespeichert';

  @override
  String get providerGenerationInvalid =>
      'Prüfe die Werte: max. Ausgabetokens und Top-k müssen positiv sein, Temperatur 0–2, Top-p 0–1.';

  @override
  String get providerGenerationOverridden => 'Überschrieben';

  @override
  String get branchNotPushed => 'nicht gepusht';

  @override
  String branchNotOnRemote(String branch) {
    return '„$branch“ existiert nur in dieser Unterhaltung';
  }

  @override
  String get branchNotOnRemoteHint =>
      'GitHub kennt diesen Branch nicht, ein Pull Request kann ihn daher noch nicht verwenden. Beim Veröffentlichen werden die Commits gepusht, die bereits im Worktree liegen — nicht committete Änderungen bleiben unberührt.';

  @override
  String get publishBranch => 'Branch veröffentlichen';

  @override
  String branchPublished(String branch) {
    return '„$branch“ auf origin veröffentlicht';
  }

  @override
  String branchPublishedWithUncommitted(int count) {
    return 'Branch veröffentlicht. $count nicht committete Änderung(en) wurden nicht einbezogen.';
  }

  @override
  String get composePrLoadingBranches => 'Branches werden von GitHub geladen…';

  @override
  String get composePrBranchesFailed =>
      'Branches konnten nicht von GitHub geladen werden. Gib einen Branch-Namen ein oder prüfe die GitHub-Verbindung.';

  @override
  String get composePrSubtitleFromSpace =>
      'Vom Branch dieser Unterhaltung — zuerst veröffentlichen, wenn GitHub ihn nicht kennt';

  @override
  String get obsTabInsights => 'Übersicht';

  @override
  String get obsTabLive => 'Live';

  @override
  String get obsTabQuality => 'Qualität';

  @override
  String get obsTabUsage => 'Nutzung';

  @override
  String get obsUsageTotalTokens => 'Tokens gesamt';

  @override
  String get obsUsagePeakTokens => 'Spitzenwert Tokens';

  @override
  String get obsUsageLongestSession => 'Längste Sitzung';

  @override
  String get obsUsageCurrentStreak => 'Aktuelle Serie';

  @override
  String get obsUsageLongestStreak => 'Längste Serie';

  @override
  String obsUsageDayCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Tage',
      one: '1 Tag',
      zero: '0 Tage',
    );
    return '$_temp0';
  }

  @override
  String get obsUsageTokenActivity => 'Token-Aktivität';

  @override
  String get obsUsageActivityModeLabel => 'Modus der Token-Aktivität';

  @override
  String get obsUsageModeDaily => 'Täglich';

  @override
  String get obsUsageModeWeekly => 'Wöchentlich';

  @override
  String get obsUsageModeCumulative => 'Kumuliert';

  @override
  String get obsUsageTimeRange => 'Zeitraum';

  @override
  String get obsUsageTrendTitle => 'Täglicher Token-Verlauf';

  @override
  String get obsUsageModelUsage => 'Nutzung nach Modell';

  @override
  String get obsUsageTokensLabel => 'Tokens';

  @override
  String get obsUsageNoActivity => 'Noch keine Token-Nutzung erfasst';

  @override
  String get obsUsageOtherModels => 'Andere';

  @override
  String obsUsageCellReadout(String date, String tokens) {
    return '$date · $tokens Tokens';
  }

  @override
  String obsUsageActivitySummary(
    String start,
    String end,
    int activeDays,
    String peak,
  ) {
    return 'Token-Aktivität vom $start bis $end. $activeDays aktive Tage. Stärkster Tag: $peak Tokens.';
  }

  @override
  String get obsScreenSubtitle =>
      'Live-Agentensteuerung, Kostenzurechnung, Quotas und Qualitätssignale';

  @override
  String get obsRangeLast24h => 'Letzte 24 Stunden';

  @override
  String get obsRangeLast7d => 'Letzte 7 Tage';

  @override
  String get obsRangeLast30d => 'Letzte 30 Tage';

  @override
  String get obsRangeAll => 'Gesamte Zeit';

  @override
  String get obsAddFilter => 'Filter hinzufügen';

  @override
  String get obsFilterModel => 'Modell';

  @override
  String get obsFilterStatus => 'Status';

  @override
  String get obsFilterRole => 'Rolle';

  @override
  String get obsKpiTotalRuns => 'Läufe gesamt';

  @override
  String get obsKpiTotalCost => 'Gesamtkosten';

  @override
  String get obsKpiErrorRate => 'Fehlerrate';

  @override
  String get obsKpiCacheRate => 'Cache-Rate';

  @override
  String get obsKpiTokensPerSec => 'Token / s';

  @override
  String get obsKpiAvgLatency => 'Ø Latenz';

  @override
  String get obsKpiTtft => 'Zeit bis zum ersten Token';

  @override
  String obsDeltaVsPrevious(String delta) {
    return '$delta vs. vorheriger Zeitraum';
  }

  @override
  String get obsChartActivity => 'Aktivität';

  @override
  String get obsChartCost => 'Kosten im Zeitverlauf';

  @override
  String get obsLegendRuns => 'Läufe';

  @override
  String get obsLegendErrors => 'Fehler';

  @override
  String get obsAgentsTitle => 'Agenten';

  @override
  String get obsShowFewerConversations => 'Weniger anzeigen';

  @override
  String get obsConversationsTitle => 'Konversationen';

  @override
  String obsShowAllConversations(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Alle $count Konversationen anzeigen',
      one: '1 Konversation anzeigen',
    );
    return '$_temp0';
  }

  @override
  String get obsColConversation => 'Konversation';

  @override
  String get obsFilterConversation => 'Konversation';

  @override
  String get obsRunsTitle => 'Läufe';

  @override
  String get obsNoRunsInRange => 'Keine Läufe in diesem Zeitraum';

  @override
  String get obsColTime => 'Zeit';

  @override
  String get obsColAgent => 'Agent';

  @override
  String get obsColStatus => 'Status';

  @override
  String get obsColModel => 'Modell';

  @override
  String get obsColDuration => 'Dauer';

  @override
  String get obsColTokens => 'Token';

  @override
  String get obsColCost => 'Kosten';

  @override
  String get obsColErrors => 'Fehler';

  @override
  String get obsColRuns => 'Läufe';

  @override
  String get obsColAvgLatency => 'Ø Latenz';

  @override
  String get obsColLastActive => 'Zuletzt aktiv';

  @override
  String get obsStatusPending => 'Ausstehend';

  @override
  String get obsStatusRunning => 'Läuft';

  @override
  String get obsStatusCompleted => 'Abgeschlossen';

  @override
  String get obsStatusError => 'Fehler';

  @override
  String get obsRosterEmpty => 'Noch keine Agenten';

  @override
  String get obsRosterEmptyDescription =>
      'Starte einen Agenten und er erscheint hier live — Status, aktuelles Werkzeug, Token, Kosten.';

  @override
  String get obsKillAgent => 'Agent beenden';

  @override
  String get obsRosterTokensLabel => 'Tok';

  @override
  String get obsCostByRoleTitle => 'Kosten nach Rolle';

  @override
  String get obsCostByRoleSubtitle =>
      'Wofür dieser Workspace ausgibt, nach Agentenrolle';

  @override
  String get obsRoleMain => 'Hauptagent';

  @override
  String get obsRoleSubagents => 'Subagenten';

  @override
  String obsRoleSplitCaption(String main, String sub) {
    return 'Haupt: $main · Subagenten: $sub';
  }

  @override
  String get obsTotal => 'Gesamt';

  @override
  String get obsTokenModelTitle => 'Token-Modell (5 Achsen)';

  @override
  String get obsTokenModelSubtitle =>
      'Alle von diesem Workspace verbrauchten Token, nach Achse';

  @override
  String get obsAxisInput => 'Eingabe';

  @override
  String get obsAxisOutput => 'Ausgabe';

  @override
  String get obsAxisReasoning => 'Reasoning';

  @override
  String get obsAxisCacheRead => 'Cache-Lesung';

  @override
  String get obsAxisCacheWrite => 'Cache-Schreibung';

  @override
  String get obsTotalTokens => 'Token gesamt';

  @override
  String get obsCacheDiscountNote =>
      'Aus dem Cache gelesene Token werden vergünstigt abgerechnet und kosten daher deutlich weniger als dasselbe Volumen an neuer Eingabe.';

  @override
  String get obsByModelTitle => 'Nach Modell';

  @override
  String get obsByModelSubtitle => 'Token- und Kostennutzung pro Modell';

  @override
  String get obsNoModelUsage => 'Noch keine Modellnutzung erfasst.';

  @override
  String obsRunCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Läufe',
      one: '1 Lauf',
    );
    return '$_temp0';
  }

  @override
  String get obsPerRunTitle => 'Pro Lauf';

  @override
  String get obsPerRunSubtitle => 'Typische Token-Kosten eines einzelnen Laufs';

  @override
  String get obsMedianRunTokens => 'Median-Token pro Lauf';

  @override
  String get obsMedianRunTokensSub => 'Median über alle Läufe';

  @override
  String get obsRunsInWorkspace => 'In diesem Workspace';

  @override
  String get obsCostShare => 'Kostenanteil';

  @override
  String get obsQuotaConfiguredLimits => 'Konfigurierte Limits';

  @override
  String get obsQuotaConfiguredLimitsSubtitle =>
      'Nutzung gegen die gesetzten Obergrenzen, schlechtester Status zuerst.';

  @override
  String get obsQuotaAddLimit => 'Limit hinzufügen';

  @override
  String get obsQuotaNoLimits =>
      'Noch keine Quota-Limits konfiguriert — füge eines hinzu, um die Nutzung gegen eine Obergrenze zu verfolgen.';

  @override
  String obsQuotaRemoveSemantic(String title) {
    return 'Limit $title entfernen';
  }

  @override
  String obsQuotaResetDetail(String duration, String status) {
    return 'Zurücksetzung in $duration · $status';
  }

  @override
  String get obsQuotaUsageWindows => 'Nutzungsfenster';

  @override
  String get obsQuotaUsageWindowsSubtitle =>
      'Beobachtete Nutzung über alle Anbieter, ohne Obergrenze.';

  @override
  String get obsQuotaNoUsage => 'Noch keine Nutzung erfasst.';

  @override
  String get obsQuotaTokensUsed => 'Verbrauchte Token';

  @override
  String get obsQuotaRequests => 'Anfragen';

  @override
  String get obsQuotaUnitTokens => 'Token';

  @override
  String get obsQuotaUnitRequests => 'Anfragen';

  @override
  String get obsQuotaUnitCost => 'Kosten';

  @override
  String get obsQuotaAddLimitTitle => 'Quota-Limit hinzufügen';

  @override
  String get obsQuotaProviderLabel => 'Anbieter';

  @override
  String get obsQuotaWindowLabel => 'Fenster';

  @override
  String get obsQuotaUnitLabel => 'Einheit';

  @override
  String obsQuotaLimitLabel(String unit) {
    return 'Limit ($unit)';
  }

  @override
  String get obsQuotaCentsHint => 'In US-Cent (500 = 5,00 \$).';

  @override
  String get obsQuotaStatusOk => 'Ok';

  @override
  String get obsQuotaStatusWarning => 'Warnung';

  @override
  String get obsQuotaStatusExhausted => 'Erschöpft';

  @override
  String get obsQuotaStatusUnknown => 'Unbekannt';

  @override
  String get obsGoalNoActiveTitle => 'Kein aktives Ziel';

  @override
  String get obsGoalNoActiveBody =>
      'Setze ein Ziel, um den Agenten einen Zweck und ein optionales Token-Budget zu geben. Mit jedem abgeschlossenen Lauf füllt sich das Budget, und die Agenten werden zum Abschluss aufgefordert, sobald es fast aufgebraucht ist.';

  @override
  String get obsGoalSetGoal => 'Ziel setzen';

  @override
  String get obsGoalTokenBudget => 'Token-Budget';

  @override
  String obsGoalTokensLeft(String tokens) {
    return '$tokens übrig';
  }

  @override
  String obsGoalTokensUsedNoBudget(String tokens) {
    return '$tokens (kein Budget gesetzt)';
  }

  @override
  String get obsGoalTokensUsed => 'Verbrauchte Token';

  @override
  String get obsGoalElapsed => 'Verstrichen';

  @override
  String get obsGoalWrapUp => 'Abschließen';

  @override
  String get obsGoalClear => 'Ziel löschen';

  @override
  String get obsGoalFallbackTitle => 'Ziel';

  @override
  String get obsGoalSubtitle => 'Budget im Zielmodus';

  @override
  String get obsGoalStatusActive => 'Aktiv';

  @override
  String get obsGoalStatusPaused => 'Pausiert';

  @override
  String get obsGoalStatusBudgetLimited => 'Budget begrenzt';

  @override
  String get obsGoalStatusComplete => 'Abgeschlossen';

  @override
  String get obsGoalStatusDropped => 'Verworfen';

  @override
  String get obsGoalObjectiveLabel => 'Ziel';

  @override
  String get obsGoalBudgetLabel => 'Token-Budget (optional)';

  @override
  String get obsGoalSetAction => 'Ziel setzen';

  @override
  String get obsBenchmarkPassAt1 => 'pass@1';

  @override
  String get obsBenchmarkSuccessPct => 'Erfolg %';

  @override
  String get obsBenchmarkPassed => 'Bestanden';

  @override
  String get obsBenchmarkFailed => 'Fehlgeschlagen';

  @override
  String get obsBenchmarkErrors => 'Fehler';

  @override
  String get obsBenchmarkSpend => 'Ausgaben';

  @override
  String get obsBenchmarkCostPerTask => 'Kosten / Aufgabe';

  @override
  String get obsBenchmarkTrials => 'Durchläufe';

  @override
  String get obsBenchmarkNoTrials => 'Noch keine Läufe zu bewerten.';

  @override
  String obsBenchmarkAndMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'und $count weitere',
      one: 'und 1 weiterer',
    );
    return '$_temp0';
  }

  @override
  String get obsBenchmarkTrialPass => 'Bestanden';

  @override
  String get obsBenchmarkTrialFail => 'Fehlgeschlagen';

  @override
  String get obsBenchmarkTrialError => 'Fehler';

  @override
  String get obsBenchmarkTrialRunning => 'Läuft';

  @override
  String get obsBenchmarkReward => 'Belohnung';

  @override
  String get obsBenchmarkReport => 'Bericht';

  @override
  String get obsBenchmarkCopyMarkdown => 'Markdown kopieren';

  @override
  String get obsBenchmarkCopied => 'Bericht in die Zwischenablage kopiert';

  @override
  String get obsBehaviorCaption =>
      'Dies sind Frustrationssignale aus deinen eigenen Nachrichten — ein Messwert für die Gesundheit der Konversation, keine Bewertung der Agenten. Lokal berechnet; nichts verlässt dieses Gerät.';

  @override
  String get obsBehaviorMessagesAnalyzed => 'Analysierte Nachrichten';

  @override
  String get obsBehaviorTotalSignals => 'Signale gesamt';

  @override
  String get obsBehaviorYelling => 'Schreien';

  @override
  String get obsBehaviorProfanity => 'Schimpfwörter';

  @override
  String get obsBehaviorAnguish => 'Verzweiflung';

  @override
  String get obsBehaviorNegation => 'Verneinung';

  @override
  String get obsBehaviorRepetition => 'Wiederholung';

  @override
  String get obsBehaviorBlame => 'Vorwurf';

  @override
  String get obsBehaviorConversationsTitle => 'Frustrierteste Konversationen';

  @override
  String get obsBehaviorConversationsSubtitle =>
      'Nach Signaldichte in deinen Nachrichten sortiert.';

  @override
  String get obsBehaviorNoSignals =>
      'Keine Frustrationssignale erkannt — alles ruhig.';

  @override
  String obsBehaviorMessagesCount(String count) {
    return '$count Nachrichten analysiert';
  }

  @override
  String obsBehaviorSignalsCount(String count) {
    return '$count Signale';
  }

  @override
  String get obsAgentStatusIdle => 'Inaktiv';

  @override
  String get obsAgentKindSub => 'Subagent';

  @override
  String get noChecksOnCommit =>
      'Für diesen Commit wurden keine Checks ausgeführt.';

  @override
  String checksSummaryRunning(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Wird ausgeführt — $count Jobs',
      one: 'Wird ausgeführt — 1 Job',
    );
    return '$_temp0';
  }

  @override
  String checksSummarySuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Alle Checks bestanden — $count Jobs',
      one: 'Alle Checks bestanden — 1 Job',
    );
    return '$_temp0';
  }

  @override
  String checksSummaryNeutral(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Abgeschlossen — $count Jobs',
      one: 'Abgeschlossen — 1 Job',
    );
    return '$_temp0';
  }

  @override
  String checksSummaryFailure(int failed, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$total Jobs',
      one: '1 Job',
    );
    return '$failed von $_temp0 fehlgeschlagen';
  }

  @override
  String graphJobsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Jobs',
      one: '1 Job',
    );
    return '$_temp0';
  }

  @override
  String matrixJobLabel(String jobId) {
    return 'Matrix: $jobId';
  }

  @override
  String get jobLogsPending =>
      'Logs erscheinen hier, sobald der Job abgeschlossen ist.';

  @override
  String get jobLogsUnavailable => 'Für diesen Job sind keine Logs verfügbar.';

  @override
  String get noLogsForStep => 'Für diesen Schritt wurden keine Logs erfasst.';

  @override
  String get jobLogsTruncated =>
      'Log gekürzt — die neueste Ausgabe wird angezeigt.';

  @override
  String get fullLog => 'Vollständiges Log';

  @override
  String get copyLogs => 'Logs kopieren';

  @override
  String get resizeGraph => 'Ziehen, um den Graphen anzupassen';

  @override
  String workflowRunStartedAgo(String time) {
    return 'Gestartet $time';
  }

  @override
  String workflowRunCompletedAgo(String time) {
    return 'Abgeschlossen $time';
  }

  @override
  String get chatBridgesTitle => 'Chat-Brücken';

  @override
  String chatProviderDescription(String provider, String command) {
    return 'Erwähne den Bot in $provider, um einen Agenten zu beauftragen, oder entwirf Tickets mit $command.';
  }

  @override
  String chatConnectProvider(String provider) {
    return '$provider verbinden';
  }

  @override
  String get chatDisconnectProvider => 'Trennen';

  @override
  String chatConnectedTo(String botName, String teamName) {
    return '$botName in $teamName';
  }

  @override
  String get chatStateLive => 'Live';

  @override
  String get chatStateConnecting => 'Verbinden…';

  @override
  String get chatStateError => 'Verbindungsfehler';

  @override
  String get chatNotConnected => 'Nicht verbunden';

  @override
  String chatStreamingUnavailable(String provider) {
    return 'Live-Streaming ist für diese $provider-App aus — Antworten kommen als eine Nachricht.';
  }

  @override
  String chatAdminOnly(String provider) {
    return 'Nur ein Admin kann $provider für diesen Workspace verbinden.';
  }

  @override
  String chatConnectHint(String provider) {
    return 'Erstelle eine $provider-App und füge hier ihre Zugangsdaten ein. Control Center verbindet sich nach außen zu $provider, dieser Server braucht also keine öffentliche Adresse.';
  }

  @override
  String chatOpenConsole(String provider) {
    return '$provider-Konsole öffnen';
  }

  @override
  String get chatOpenSetupGuide => 'Einrichtungsanleitung';

  @override
  String get chatFieldBotToken => 'Bot-Token';

  @override
  String get chatFieldAppToken => 'App-Token';

  @override
  String get chatFieldConfigRefreshToken => 'App-Konfigurationstoken';

  @override
  String chatFieldOptional(String label) {
    return '$label (optional)';
  }

  @override
  String chatLinkMyAccount(String provider) {
    return 'Mein $provider-Konto verknüpfen';
  }

  @override
  String chatLinkMyAccountDescription(String provider) {
    return 'Verknüpfe dein $provider-Konto, damit dort gesendete Nachrichten dir zugeordnet werden.';
  }

  @override
  String chatLinkedAs(String externalUserId) {
    return 'Verknüpft mit $externalUserId';
  }

  @override
  String chatLinkCodeTitle(String provider) {
    return 'Dein $provider-Konto verknüpfen';
  }

  @override
  String chatLinkCodeInstruction(String provider) {
    return 'Sende diesen Code dem $provider-Bot per Direktnachricht. Er funktioniert einmal und läuft in 15 Minuten ab.';
  }

  @override
  String chatLinkCodeLinked(String provider) {
    return 'Dein $provider-Konto ist jetzt verknüpft – Nachrichten, die du dort sendest, werden dir zugeordnet.';
  }

  @override
  String get chatLinkedAccounts => 'Verknüpfte Konten';

  @override
  String chatNoLinkedAccounts(String provider) {
    return 'Noch niemand hat sein $provider-Konto verknüpft.';
  }

  @override
  String chatLinkedMemberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count verknüpfte Konten',
      one: '1 verknüpftes Konto',
    );
    return '$_temp0';
  }

  @override
  String chatLinkMethodEmail(String externalUserId) {
    return '$externalUserId · per E-Mail zugeordnet';
  }

  @override
  String chatLinkMethodCode(String externalUserId) {
    return '$externalUserId · mit einem Code verknüpft';
  }

  @override
  String get chatUnlink => 'Verknüpfung lösen';

  @override
  String get chatCustomizeBot => 'Bot anpassen';

  @override
  String get chatCustomizeBotDescription =>
      'Benenne den Bot um, ändere, was er über sich sagt, oder benenne den Befehl um.';

  @override
  String get chatCustomizeBotUnavailable =>
      'Control Center braucht ein App-Konfigurationstoken, um den Bot zu bearbeiten. Verbinde neu und gib eines mit an.';

  @override
  String chatCreateAppTitle(String provider) {
    return '$provider-App erstellen';
  }

  @override
  String chatCreateAppHint(String provider) {
    return 'Control Center kann die $provider-App für dich erstellen, mit den richtigen Berechtigungen und Ereignissen. Den Rest erledigst du in $provider und fügst die Zugangsdaten hier ein.';
  }

  @override
  String get chatCreateApp => 'App erstellen';

  @override
  String get chatCreateAppCta => 'App für mich erstellen';

  @override
  String get chatAppNameLabel => 'App-Name';

  @override
  String get chatBotDisplayNameLabel => 'Bot-Name (was man nach @ tippt)';

  @override
  String get chatDescriptionLabel => 'Kurzbeschreibung';

  @override
  String get chatAgentDescriptionLabel =>
      'Was der Bot über seine Fähigkeiten sagt';

  @override
  String get chatCommandLabel => 'Slash-Befehl';

  @override
  String get chatDirectMessages => 'Direktnachrichten';

  @override
  String chatDirectMessagesHint(String provider) {
    return 'Erlaubt Mitgliedern, mit dem Bot per DM zu chatten. Kann einen bezahlten $provider-Plan erfordern.';
  }

  @override
  String chatAppCreated(String provider, String appId) {
    return '$provider hat die App $appId erstellt.';
  }

  @override
  String chatRemainingSteps(String provider) {
    return 'Es bleiben ein paar Schritte, die nur $provider erledigen kann:';
  }

  @override
  String get chatStepAppToken => 'App-Token generieren';

  @override
  String get chatStepInstall => 'App installieren';

  @override
  String get chatOpenAppSettings => 'App-Einstellungen öffnen';

  @override
  String get chatContinueToCredentials => 'Zugangsdaten einfügen';

  @override
  String chatBotUpdated(String provider) {
    return 'Bot in $provider aktualisiert.';
  }

  @override
  String chatScopesChangedReinstall(String provider) {
    return '$provider hat die Berechtigungen der App geändert. Installiere die App neu, damit sie wirksam werden.';
  }

  @override
  String get chatReinstallApp => 'App neu installieren';

  @override
  String chatIconNotEditable(String provider) {
    return 'Das Bot-Symbol lässt sich nur in den App-Einstellungen von $provider ändern.';
  }

  @override
  String chatCreateAppLinkHint(String provider) {
    return 'Du kannst sie auch selbst in $provider erstellen – ohne Token. Die Einstellungen oben werden mit dem Link übergeben.';
  }

  @override
  String chatCreateAppWithLink(String provider) {
    return 'In $provider erstellen';
  }

  @override
  String chatSetupLinkBody(String provider) {
    return '$provider wurde im Browser mit dieser vorbefüllten Konfiguration geöffnet. Erstelle die App dort, schließe diese Schritte ab und komm mit den Tokens zurück.';
  }

  @override
  String chatSetupLinkNotManageable(String provider) {
    return '$provider meldet nicht, welche App erstellt wurde. Den Bot von hier aus anzupassen, braucht später ein App-Konfigurationstoken.';
  }

  @override
  String get chatStepCreateApp =>
      'App aus der vorbefüllten Konfiguration erstellen';

  @override
  String chatStepCreateAppHint(String provider) {
    return 'Wähle in $provider einen Workspace und bestätige.';
  }

  @override
  String get chatStepAppTokenHint =>
      'Basic information → app-level tokens, mit dem Bereich connections:write.';

  @override
  String get chatStepInstallHint =>
      'Install app → kopiere das OAuth-Token des Bot-Nutzers.';

  @override
  String get aboutAppVersion => 'App-Version';

  @override
  String get aboutServerVersion => 'Verbundener Server';

  @override
  String get aboutRpcCatalog => 'RPC-Katalog';

  @override
  String get aboutServerUnknown => 'Nicht gemeldet';

  @override
  String get serverStaleTitle =>
      'Der gebündelte Server ist älter als diese App';

  @override
  String serverStaleBody(String serverVersion, String appVersion) {
    return 'Der laufende cc_server ist $serverVersion, während diese App $appVersion ist. Starte die App neu, damit sie den neuesten gebündelten Server-Build verwendet.';
  }

  @override
  String get serverStaleRemoteTitle =>
      'Der verbundene Server ist älter als diese App';

  @override
  String serverStaleRemoteBody(String serverVersion, String appVersion) {
    return 'Der verbundene cc_server ist $serverVersion, während diese App $appVersion ist. Aktualisiere den Server und starte seinen cc_server-Prozess neu.';
  }

  @override
  String get updateCheckButton => 'Nach Updates suchen';

  @override
  String get updateChecking => 'Suche nach Updates…';

  @override
  String get updateUpToDate => 'Du bist auf dem neuesten Stand';

  @override
  String get updateDeferredBusy =>
      'Ein Update ist bereit, aber ein Meeting wird aufgenommen — es wird nach dem Ende angezeigt.';

  @override
  String get updateOpenedReleasesPage =>
      'Die Release-Seite wurde in deinem Browser geöffnet.';

  @override
  String get updateCheckFailed => 'Update-Suche fehlgeschlagen';

  @override
  String updateAvailableVersion(String version) {
    return 'Version $version ist verfügbar.';
  }

  @override
  String get updateBannerTitle =>
      'Eine neue Version von Control Center ist verfügbar';

  @override
  String get updateBannerRefresh => 'Aktualisieren';

  @override
  String get updateBlockedRecording =>
      'Das Aktualisieren ist pausiert, während ein Meeting aufgenommen wird — die Seite lädt danach neu.';

  @override
  String get settingsScopeYou => 'Du';

  @override
  String get settingsScopeWorkspace => 'Arbeitsbereich';

  @override
  String get settingsScopeServer => 'Server';

  @override
  String get settingsProfile => 'Profil und Identität';

  @override
  String get settingsYourDevices => 'Deine Geräte';

  @override
  String get settingsWorkspaceGeneral => 'Allgemein';

  @override
  String get settingsServerConnection => 'Verbindung und Status';

  @override
  String get settingsModelProviders => 'Modellanbieter';

  @override
  String get settingsVoiceModels => 'Sprach- und Meeting-Modelle';

  @override
  String get settingsDiagnostics => 'Diagnose und Datenschutz';

  @override
  String get settingsAbout => 'Über';

  @override
  String get settingsProfileDescription =>
      'Dein Name, deine E-Mail und deine Git-Identität in diesem Workspace. Ein Wechsel des Workspaces wechselt dieses Overlay; Benutzername, Anmeldung und Geräte bleiben in Du → Profil an deinem Konto.';

  @override
  String get settingsServerConnectionDescription =>
      'Der Server, mit dem dieser Client spricht, und wie dieser Server geteilt wird (mDNS, Tunnel, Relay).';

  @override
  String get settingsAboutDescription => 'Build-Identität und Updates.';

  @override
  String get settingsDiagnosticsDescription =>
      'Isolation, Indizierung, Synchronisierung, Logging und Absturzberichte dieser Installation.';

  @override
  String get settingsWorkspaceGeneralDescription =>
      'Richtlinien und Konventionen, die alle in diesem Arbeitsbereich teilen.';

  @override
  String get settingsWorkspaceMeetingsDescription =>
      'Notizvorlagen und gespeicherte Stimmen für Meetings in diesem Arbeitsbereich.';

  @override
  String get settingsWorkspacePolicyLabel => 'Arbeitsbereichs-Richtlinien';

  @override
  String get settingsWorkspacePolicyDescription =>
      'Gilt für jedes Mitglied und jeden Agenten in diesem Arbeitsbereich.';

  @override
  String get settingsSecretGlobsLabel => 'Ausgeschlossene Geheimnispfade';

  @override
  String get settingsSecretGlobsHelp =>
      'Ein Muster pro Zeile. Diese Pfade werden Betrachtern und Gästen auf Code-Oberflächen verborgen, zusätzlich zu den Standardwerten.';

  @override
  String get settingsReviewConcurrencyLabel => 'Parallele Prüfer';

  @override
  String get settingsReviewConcurrencyHelp =>
      'Wie viele Prüfer parallel gestartet werden, wenn keine Anzahl angegeben ist.';

  @override
  String get settingsReviewLevelLabel => 'Prüftiefe';

  @override
  String get settingsReviewLevelHelp =>
      'Wie tief die KI-Prüfung geht und wie viel davon vorne steht. Nichts wird verworfen — eine leichtere Stufe gruppiert kleinere Befunde, statt sie wegzulassen.';

  @override
  String get reviewLevelLight => 'Leicht';

  @override
  String get reviewLevelBalanced => 'Ausgewogen';

  @override
  String get reviewLevelThorough => 'Gründlich';

  @override
  String get reviewLevelLightHint =>
      'Ein Prüfer. Vorne steht nur, was wirklich zählt.';

  @override
  String get reviewLevelBalancedHint =>
      'Drei Prüfer für Qualität, Architektur und Umsetzung.';

  @override
  String get reviewLevelThoroughHint =>
      'Ergänzt Sicherheits- und Performance-Spezialisten und meldet alles Gefundene.';

  @override
  String get askAiReviewAtLevel => 'Mit anderer Prüftiefe prüfen';

  @override
  String get reviewFindingResolve => 'Behoben';

  @override
  String get reviewFindingResolveHint =>
      'Diesen Befund als behoben markieren. Er zählt nicht mehr für die Prüfung.';

  @override
  String reviewConfirmerLabel(int number) {
    return 'Prüfer $number';
  }

  @override
  String get reviewFindingDismiss => 'Verwerfen';

  @override
  String get reviewFindingDismissHint =>
      'Kein echtes Problem. Prüfer melden dieses Muster künftig nicht mehr.';

  @override
  String get reviewFindingReopen => 'Wieder öffnen';

  @override
  String get reviewFindingStatusUndoLabel => 'Befundstatus';

  @override
  String get reviewFindingDismissTitle => 'Diesen Befund verwerfen';

  @override
  String get reviewFindingDismissReasonHint =>
      'Warum trifft das nicht zu? Prüfer lesen es.';

  @override
  String reviewFindingStatusFailed(String error) {
    return 'Befund konnte nicht aktualisiert werden: $error';
  }

  @override
  String get reviewStaleTitle => 'Diese Prüfung ist veraltet';

  @override
  String get reviewStaleBody =>
      'Der Pull Request hat sich seit dieser Prüfung geändert. Befunde zeigen womöglich auf Code, den es nicht mehr gibt.';

  @override
  String reviewStaleReviewedAt(String sha) {
    return 'Geprüft bei $sha';
  }

  @override
  String get reviewStaleRerun => 'Erneut prüfen';

  @override
  String reviewStaleNotificationTitle(int prNumber) {
    return 'Prüfung veraltet bei #$prNumber';
  }

  @override
  String reviewStaleNotificationBody(String title) {
    return '$title hat neue Commits seit der letzten Prüfung.';
  }

  @override
  String get reviewCategorySecurity => 'Sicherheit';

  @override
  String get reviewCategoryStability => 'Stabilität';

  @override
  String get reviewCategoryDataIntegrity => 'Datenintegrität';

  @override
  String get reviewCategoryCorrectness => 'Korrektheit';

  @override
  String get reviewCategoryPerformance => 'Performance';

  @override
  String get reviewCategoryMaintainability => 'Wartbarkeit';

  @override
  String get reviewEffortQuickWin => 'Schneller Gewinn';

  @override
  String get reviewEffortModerate => 'Mittel';

  @override
  String get reviewEffortHeavyLift => 'Großer Aufwand';

  @override
  String get reviewProposedFix => 'Vorgeschlagene Korrektur';

  @override
  String get reviewAiAgentPrompt => 'Anweisung für KI-Agenten';

  @override
  String get reviewCopyAiPrompt => 'Anweisung kopieren';

  @override
  String get settingsWorkspaceAdminOnly =>
      'Nur Arbeitsbereichs-Admins können das ändern.';

  @override
  String get settingsModelsTitle => 'Modelle';

  @override
  String get settingsModelsDescription =>
      'Das Modell und der Aufwand, mit denen ein Lauf startet, wenn nichts anderes angegeben ist, sowie das Modell für kurze Aufgaben.';

  @override
  String get settingsModelsDefaultTitle => 'Standardmodell';

  @override
  String get settingsModelsDefaultDescription =>
      'Konversationen, Pipeline-Knoten und Zeitpläne ohne eigenes Modell laufen mit diesem. Eine Konversation kann es jederzeit ändern.';

  @override
  String get settingsModelsDefaultUnset => 'Nicht festgelegt';

  @override
  String get settingsModelsDefaultMissing =>
      'Ohne Standard wird ein Lauf ohne Modellangabe abgelehnt, bis jemand eines auswählt.';

  @override
  String get settingsModelsSmallTaskTitle => 'Modell für kurze Aufgaben';

  @override
  String get settingsModelsSmallTaskDescription =>
      'Titel, Zusammenfassungen und andere kurze Aufgaben verwenden dieses Modell. Automatisch wählt ein schnelles Modell des Anbieters des Standardmodells.';

  @override
  String get settingsModelsSmallTaskAutomatic => 'Automatisch';

  @override
  String get workspaceBudgetTitle => 'Monatliches Budget';

  @override
  String get workspaceBudgetDescription =>
      'Das Höchstmaß, das die Läufe dieses Workspace in einem Kalendermonat kosten dürfen, gezählt in UTC.';

  @override
  String workspaceBudgetSpentOf(String spent, String limit, int percent) {
    return '$spent von $limit in diesem Monat ausgegeben ($percent %)';
  }

  @override
  String workspaceBudgetSpentNoLimit(String spent) {
    return '$spent in diesem Monat ausgegeben. Kein Limit festgelegt.';
  }

  @override
  String get workspaceBudgetLimitLabel => 'Monatliches Limit';

  @override
  String workspaceBudgetLimitInvalid(String max) {
    return 'Gib einen Betrag über null bis $max ein.';
  }

  @override
  String get workspaceBudgetSave => 'Limit speichern';

  @override
  String get workspaceBudgetRemove => 'Limit entfernen';

  @override
  String get workspaceBudgetHardStopTitle =>
      'Unbeaufsichtigte Läufe am Limit anhalten';

  @override
  String get workspaceBudgetHardStopDescription =>
      'Wenn die Ausgaben dieses Monats das Limit erreichen, warten Läufe, die ohne Eingabe einer Person starten (Zeitpläne, Ziele, Antworten auf Pull Requests, Berichte aus Unterkonversationen), bis zu 7 Tage auf ein höheres Limit oder den nächsten Monat, und Agenten können keine Unterkonversationen starten. Bereits laufende Läufe werden beendet, und eine Nachricht, die eine Person sendet, startet weiterhin einen Lauf. Ist es ausgeschaltet, zeichnet das Erreichen des Limits nur eine Warnung auf.';

  @override
  String get workspaceBudgetBlockedTitle => 'Das monatliche Limit ist erreicht';

  @override
  String get workspaceBudgetBlockedBody =>
      'Läufe ohne Eingabe einer Person warten, und Agenten können keine Unterkonversationen starten. Hebe das Limit auf oder entferne es, damit sie weiterlaufen, oder warte auf den nächsten Monat.';

  @override
  String get chatMyAccountsTitle => 'Verknüpfte Chat-Konten';

  @override
  String get settingsServerSso => 'Single sign-on';

  @override
  String get settingsServerSsoDescription =>
      'SAML- und OpenID-Connect-Anmeldung mit Benutzerbereitstellung';

  @override
  String get ssoProviderSaml => 'SAML';

  @override
  String get ssoProviderOidc => 'OpenID Connect';

  @override
  String get ssoEnabledDescription =>
      'Benutzer können sich mit diesem Anbieter anmelden';

  @override
  String get ssoEnabledDescriptionOn =>
      'Die Anmeldung ist für diesen Anbieter aktiv';

  @override
  String get ssoIdpMetadataLabel => 'IdP-Metadaten-XML';

  @override
  String get ssoIdpMetadataHint => 'EntityDescriptor-XML des IdP einfügen';

  @override
  String get ssoEmailAttributeLabel => 'E-Mail-Attribut';

  @override
  String get ssoDisplayNameAttributeLabel => 'Anzeigename-Attribut';

  @override
  String get ssoGroupsAttributeLabel => 'Gruppen-Attribut';

  @override
  String get ssoIssuerLabel => 'Aussteller-URL';

  @override
  String get ssoClientIdLabel => 'Client-ID';

  @override
  String get ssoGroupsClaimLabel => 'Gruppen-Claim';

  @override
  String get ssoAutoMemberLabel =>
      'Benutzer bei der ersten Anmeldung zu jedem Workspace hinzufügen';

  @override
  String get ssoAutoMemberDescription =>
      'Ausschalten, um eine Einladung pro Workspace zu verlangen';

  @override
  String get ssoAllowJitLabel =>
      'Unbekannte Benutzer bei der ersten Anmeldung bereitstellen';

  @override
  String get ssoAllowJitDescription =>
      'Ausschalten, um Benutzer ohne bestehendes Konto abzuweisen';

  @override
  String get ssoAllowIdpInitiatedLabel =>
      'Vom IdP initiierte Anmeldungen akzeptieren';

  @override
  String get ssoAllowIdpInitiatedDescription =>
      'Nur für IdP-Portale, die Apps direkt starten';

  @override
  String get ssoWantResponseSignedLabel =>
      'Signierten Antwort-Umschlag verlangen';

  @override
  String get ssoWantResponseSignedDescription =>
      'Assertions-Signaturen sind immer erforderlich';

  @override
  String get ssoTestConnectionButton => 'Verbindung testen';

  @override
  String get ssoTestConnectionOk => 'Verbindung funktioniert:';

  @override
  String get ssoCopySpMetadata => 'SP-Metadaten kopieren';

  @override
  String get ssoCopySpMetadataDone =>
      'SP-Metadaten in die Zwischenablage kopiert';

  @override
  String get ssoSavedToast => 'Single-Sign-on-Einstellungen gespeichert';

  @override
  String get ssoUnavailable =>
      'Dieser Server stellt keine Single-Sign-on-Einstellungen bereit. Aktualisiere die Server-Binärdatei und versuche es erneut.';

  @override
  String get ssoScimCardTitle => 'Benutzerbereitstellung (SCIM)';

  @override
  String get ssoScimDescription =>
      'Richte den SCIM-Connector deines Identitätsanbieters auf den Endpoint unten mit einem Bearer-Token. Beim Deprovisionieren werden Sitzungen und Workspace-Zugriffe in Sekunden entzogen. Der Server muss vom IdP erreichbar sein (Tunnel oder öffentliche URL).';

  @override
  String get ssoScimEndpoint => 'SCIM-Endpoint';

  @override
  String get ssoScimEndpointUnknownOrigin =>
      'Lege zuerst die öffentliche URL des Servers fest oder aktiviere einen Tunnel';

  @override
  String get ssoScimRegenerate => 'Token neu generieren';

  @override
  String get ssoScimRegenerateConfirm =>
      'Neues SCIM-Bearer-Token generieren? Das bisherige Token funktioniert sofort nicht mehr.';

  @override
  String get ssoScimTokenTitle => 'Bearer-Token';

  @override
  String get ssoScimTokenPresent => 'Ein Token ist konfiguriert';

  @override
  String get ssoScimTokenAbsent =>
      'Noch kein Token – generiere eines, um SCIM zu aktivieren';

  @override
  String get ssoScimTokenOnce => 'SCIM-Token (einmalig angezeigt)';

  @override
  String ssoSignInWith(String provider) {
    return 'Mit $provider anmelden';
  }

  @override
  String get ssoOpensBrowser =>
      'Öffnet deinen Browser, um die Anmeldung abzuschließen';

  @override
  String get ssoWaitingForBrowser =>
      'Wartet auf deinen Browser, um die Anmeldung abzuschließen…';

  @override
  String get ssoBrowserOpenFailed =>
      'Browser für Single sign-on konnte nicht geöffnet werden';

  @override
  String get ssoUseManualPairing =>
      'Stattdessen mit Einladungscode oder Kopplungsschlüssel anmelden';

  @override
  String get ssoHideManualPairing => 'Manuelle Kopplung ausblenden';

  @override
  String get ssoClientIdHint => 'Public-Client (PKCE) — kein Secret nötig';

  @override
  String get ssoClientSecretLabel => 'Client-Secret (optional)';

  @override
  String get ssoClientSecretHintUnset =>
      'Nur für vertrauliche IdP-Clients nötig';

  @override
  String get ssoClientSecretHintSet =>
      'Ein Secret ist gespeichert — leer lassen, um es zu behalten';

  @override
  String get ssoPairingToggle =>
      'Manuelle Kopplung erlauben (Einladungscodes und Kopplungsschlüssel)';

  @override
  String get ssoPairingToggleDescription =>
      'Ausschalten, damit der Beitritt nur über Single sign-on läuft — neue Geräte kommen über SSO-Logins; bestehende Geräte funktionieren weiter';

  @override
  String get ssoPairConfirmTitle => 'Mit Server verbinden?';

  @override
  String ssoPairConfirmBody(String server) {
    return 'Für $server ist eine Anmeldeberechtigung eingegangen, aber von dieser App wurde keine Anmeldung gestartet. Mit diesem Server verbinden?';
  }

  @override
  String get ssoPairConfirmConnect => 'Verbinden';

  @override
  String get ssoPairConfirmCancel => 'Ignorieren';

  @override
  String get forgeConnections => 'Code-Hosting';

  @override
  String get connect => 'Verbinden';

  @override
  String get disconnect => 'Trennen';

  @override
  String get notConnected => 'Nicht verbunden';

  @override
  String get checkingConnection => 'Verbindung wird geprüft…';

  @override
  String forgeTokenTitle(String forge) {
    return '$forge-Token';
  }

  @override
  String get settingsAudio => 'Audio';

  @override
  String get settingsAudioDescription =>
      'Mikrofon, Diktat, Besprechungserkennung und Klanglandschafts-Ausgabe.';

  @override
  String get audioDevicesSection => 'Audiogeräte';

  @override
  String get inputProfileSection => 'Eingangsprofil';

  @override
  String get inputProfileVoiceIsolation => 'Sprachisolierung';

  @override
  String get inputProfileVoiceIsolationHint =>
      'Ihre Stimme steht im Vordergrund. Musik, Videos und andere Geräusche um Sie herum werden vor der Transkription von Diktaten und Besprechungen leiser gestellt.';

  @override
  String get inputProfileStudio => 'Studio';

  @override
  String get inputProfileStudioHint =>
      'Das Mikrofon unverändert, ohne Verarbeitung. Für einen ruhigen Raum oder ein Mikrofon, das seinen Klang bereits selbst bereinigt.';

  @override
  String get inputProfileCustom => 'Benutzerdefiniert';

  @override
  String get inputProfileCustomHint => 'Wählen Sie die Verarbeitung selbst.';

  @override
  String get inputProfileEchoCancellation => 'Echounterdrückung';

  @override
  String get inputProfileEchoCancellationHint =>
      'Entfernt aus dem Mikrofon, was dieser Computer abspielt, damit ein Video oder Anruf nicht als Sie aufgezeichnet wird.';

  @override
  String get inputProfileNoiseSuppression => 'Rauschunterdrückung';

  @override
  String get inputProfileNoiseSuppressionHint =>
      'Dämpft Geräusche, die nicht Ihre Stimme sind, bevor sie transkribiert werden.';

  @override
  String get voiceInputBehaviorSection => 'Diktat und Besprechungen';

  @override
  String get audioOutputDeviceTitle => 'Ausgabegerät';

  @override
  String get audioOutputDefaultHint =>
      'Der gesamte App-Ton wird über die System-Standardausgabe wiedergegeben.';

  @override
  String get audioOutputGone =>
      'Das ausgewählte Ausgabegerät ist nicht mehr verbunden — bis zur Neuauswahl wird die System-Standardausgabe verwendet.';

  @override
  String get reviewHubIntroBody =>
      'Die Agenten analysieren den Diff, kartieren die Änderungsbereiche und erzielen ein Konsensurteil.';

  @override
  String get reviewHubAlreadyRunning =>
      'Für diesen Pull-Request läuft bereits ein Review';

  @override
  String reviewHubDeltaSummary(int resolved, int added, int open) {
    return 'Seit der letzten Prüfung: $resolved gelöst · $added neu · $open noch offen';
  }

  @override
  String reviewHubDeltaPreviousSha(String sha) {
    return 'Zuvor geprüft bei $sha';
  }

  @override
  String reviewArtifactFixAll(int count) {
    return '$count Befunde an Agent senden';
  }

  @override
  String reviewArtifactFixSelected(int count) {
    return '$count ausgewählte an Agent senden';
  }

  @override
  String reviewArtifactCommentSelected(int count) {
    return '$count ausgewählte kommentieren';
  }

  @override
  String get webConnectStayConnected => 'Auf diesem Gerät verbunden bleiben';

  @override
  String get webConnectStayConnectedDetail =>
      'Auf diesem Gerät verbunden bleiben (speichert deinen Schlüssel in diesem Browser)';

  @override
  String failedToCreateWorkspace(String error) {
    return 'Arbeitsbereich konnte nicht erstellt werden: $error';
  }

  @override
  String committedRelative(String relative) {
    return 'committet $relative';
  }

  @override
  String get newConversation => 'Neue Konversation';

  @override
  String get untitledConversation => 'Unterhaltung ohne Titel';

  @override
  String get conversationTitleOptionalHint =>
      'Optional — leer lassen, dann benennt das Titelmodell sie automatisch';

  @override
  String get contentSynthesizerUnavailable =>
      'Der Agent „Content synthesizer“ fehlt oder hat keinen funktionierenden Runner';

  @override
  String get conversationTitleGenerate => 'Generieren';

  @override
  String get conversationTitleNoMessages =>
      'Sende zuerst eine Nachricht. Der Titel wird daraus erzeugt.';

  @override
  String get conversationTitleGenerateFailed =>
      'Titel konnte nicht erzeugt werden. Versuche es erneut.';

  @override
  String get startThread => 'Thread starten';

  @override
  String get deleteSpaceConfirm =>
      'Diesen Bereich löschen? Alle Nachrichten gehen verloren.';

  @override
  String threadTabTitle(String title) {
    return 'Thread: $title';
  }

  @override
  String threadReplyCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Antworten',
      one: '1 Antwort',
    );
    return '$_temp0';
  }

  @override
  String threadLastReply(String time) {
    return 'Letzte Antwort $time';
  }

  @override
  String get signInAgain => 'Erneut anmelden';

  @override
  String get forgeSignInBannerTitle =>
      'Code-Hosting ist in diesem Workspace nicht verbunden';

  @override
  String get forgeSignInBannerBody =>
      'Eine Anmeldung ist abgelaufen oder wurde widerrufen, oder dieser Workspace nutzt eine eigene GitHub-App. Pull Requests, Reviews und die Repository-Synchronisierung pausieren, bis du dich anmeldest.';

  @override
  String get forgeSignInBannerAction => 'Anmelden';

  @override
  String get ticketing => 'Tickets';

  @override
  String get ticketingProviderHelp =>
      'Wo deine Tickets leben. Lokal behält sie in Control Center.';

  @override
  String providerComingSoon(String provider) {
    return '$provider (bald)';
  }

  @override
  String get ticketProviderLocal => 'Lokal';

  @override
  String get providerApps => 'Anbieter-Apps';

  @override
  String get providerAppsDescription =>
      'Apps, die dieser Server selbst bei jedem Anbieter registriert hat. Personen melden sich über sie an, und Hintergrundarbeit wie Webhooks, Polling und Synchronisierung läuft über sie, nie über die Anmeldung einer Person.';

  @override
  String get providerAppId => 'App-ID';

  @override
  String get providerPrivateKey => 'Privater Schlüssel';

  @override
  String get providerClientId => 'Client-ID';

  @override
  String get providerClientSecret => 'Client-Secret';

  @override
  String get providerCallbackUrl => 'Callback-URL';

  @override
  String get providerAppFullyConfigured =>
      'Der Server kann für sich selbst handeln, und Personen können sich anmelden.';

  @override
  String get providerAppServerOnly =>
      'Der Server kann für sich selbst handeln. Füge Client-ID und Secret hinzu, damit sich Personen anmelden können.';

  @override
  String get providerAppSignInOnly =>
      'Personen können sich anmelden. Hintergrundarbeit greift auf ihre Zugangsdaten zurück.';

  @override
  String providerAppInstalledOn(String accounts) {
    return 'Die Zugangsdaten funktionieren. Installiert bei: $accounts';
  }

  @override
  String get couldNotOpenBrowser =>
      'Es konnte kein Browser geöffnet werden. Kopiere den Link und schließe die Anmeldung selbst ab.';

  @override
  String get contextUsage => 'Kontextnutzung';

  @override
  String get contextUsageFull => 'voll';

  @override
  String get contextUsageTokens => 'Token';

  @override
  String get contextSeeMore => 'Mehr anzeigen';

  @override
  String get contextSegmentSystemPrompt => 'System-Prompt';

  @override
  String get contextSegmentRules => 'Regeln';

  @override
  String get contextSegmentSkills => 'Skills';

  @override
  String get contextSegmentToolDefinitions => 'Tool-Definitionen';

  @override
  String get contextSegmentMcpTools => 'MCP & dynamische Tools';

  @override
  String get contextSegmentDeferredTools => 'Bei Bedarf geladene Tools';

  @override
  String get contextSegmentSubagents => 'Unterkonversationen';

  @override
  String get contextSegmentMemory => 'Speicher';

  @override
  String get contextSegmentConversation => 'Konversation';

  @override
  String get contextSegmentRunner => 'Runner-Prompt, Tools und Arbeit im Zug';

  @override
  String get contextUsageMeasured => 'Vom letzten Modellaufruf gemeldet';

  @override
  String get contextUsageEstimated =>
      'Geschätzt, bis ein Lauf die Nutzung meldet';

  @override
  String get contextExplorerTitle => 'Kontext';

  @override
  String get contextExplorerEverything => 'Alles';

  @override
  String get contextExplorerSelectPart =>
      'Wähle einen Teil aus, um seinen Inhalt zu prüfen';

  @override
  String get contextExplorerUnavailable =>
      'Kontextaufschlüsselung nicht verfügbar';

  @override
  String get contextRetry => 'Erneut versuchen';

  @override
  String get settingsFieldOptional => 'Optional';

  @override
  String get settingsFilterHint => 'Diese Liste filtern';

  @override
  String get settingsValueNotAvailable => 'Noch nicht verfügbar';

  @override
  String get settingsNoEntriesYet => 'Noch nichts vorhanden';

  @override
  String get settingsChangedBadge => 'Geändert';

  @override
  String get ssoConnectionCardDescription =>
      'Legen Sie fest, wie sich Personen an diesem Server anmelden, und aktivieren Sie dann diese Verbindung.';

  @override
  String get ssoUseSamlForSignIn => 'SAML für die Anmeldung verwenden';

  @override
  String get ssoUseOidcForSignIn =>
      'OpenID Connect für die Anmeldung verwenden';

  @override
  String get ssoSaveConnection => 'Verbindung speichern';

  @override
  String get ssoStateLive => 'Aktiv';

  @override
  String get ssoStateConfiguredOff => 'Konfiguriert, aus';

  @override
  String get ssoStateOnIncomplete => 'Ein, unvollständig';

  @override
  String get ssoStateActive => 'Aktiv';

  @override
  String get ssoStateAllowed => 'Erlaubt';

  @override
  String get ssoStateNoToken => 'Kein Token';

  @override
  String get ssoSummaryDirectorySync => 'Verzeichnisabgleich';

  @override
  String get ssoSummaryManualPairing => 'Manuelle Kopplung';

  @override
  String get ssoNoMethodLiveNote =>
      'Keine Anmeldemethode ist aktiv. Neue Geräte verbinden sich mit einer Einladung oder einem Kopplungsschlüssel, bis Sie eine Verbindung einrichten und aktivieren.';

  @override
  String get ssoMethodSamlBlurb =>
      'Für Identitätsanbieter, die SAML 2.0 sprechen, etwa Okta, Entra ID oder Google Workspace.';

  @override
  String get ssoMethodOidcBlurb =>
      'Für Identitätsanbieter, die OpenID Connect sprechen. Meist die einfachere der beiden Einrichtungen.';

  @override
  String get ssoGroupIdentityProvider => 'Identitätsanbieter';

  @override
  String get ssoGroupIdentityProviderSamlDescription =>
      'Woher die Assertions kommen und wie dieser Server sie prüft.';

  @override
  String get ssoGroupIdentityProviderOidcDescription =>
      'Welchem Issuer dieser Server vertraut und als welcher Client er sich authentifiziert.';

  @override
  String get ssoSpEntityIdShortLabel => 'SP-Entity-ID';

  @override
  String get ssoSpEntityIdDescription =>
      'Leer lassen, um sie aus der Server-URL abzuleiten.';

  @override
  String get ssoIssuerDescription =>
      'Die Basis-URL, die das Discovery-Dokument des Anbieters ausliefert.';

  @override
  String get ssoSecretStored => 'Gespeichert';

  @override
  String get ssoGroupHandoff => 'Was Ihr Identitätsanbieter braucht';

  @override
  String get ssoGroupHandoffDescription =>
      'Fügen Sie diese Werte in die Anwendung ein, die Sie bei Ihrem Anbieter angelegt haben.';

  @override
  String get ssoOriginUnknownTitle =>
      'Dieser Server kennt seine öffentliche URL nicht';

  @override
  String get ssoOriginUnknownBody =>
      'Die Anmelde- und Callback-URLs werden daraus gebildet, daher kann Ihr Anbieter diesen Server erst erreichen, wenn eine gesetzt ist. Fügen Sie unter Server → Verbindung eine öffentliche URL hinzu oder aktivieren Sie einen Tunnel.';

  @override
  String get ssoAcsUrlLabel => 'Assertion-Consumer-Service-URL (ACS)';

  @override
  String get ssoAcsUrlDescription =>
      'Wohin Ihr Anbieter die signierte Assertion sendet.';

  @override
  String get ssoSpEntityIdResolvedLabel => 'Entity-ID des Service Providers';

  @override
  String get ssoMetadataUrlLabel => 'SP-Metadaten-URL';

  @override
  String get ssoMetadataUrlDescription =>
      'Anbieter, die Metadaten importieren, können sie hier abrufen.';

  @override
  String get ssoRedirectUriLabel => 'Redirect-URI';

  @override
  String get ssoRedirectUriDescription =>
      'Tragen Sie sie in die erlaubten Redirect-URIs der Anwendung Ihres Anbieters ein.';

  @override
  String get ssoSignInUrlLabel => 'Anmelde-URL';

  @override
  String get ssoSignInUrlDescription =>
      'Schicken Sie Personen hierher, um eine Single-Sign-on-Anmeldung zu starten.';

  @override
  String get ssoGroupAttributeMapping => 'Attributzuordnung';

  @override
  String get ssoGroupAttributeMappingDescription =>
      'Welcher Claim welches Feld trägt. Belassen Sie die Standardwerte, sofern Ihr Anbieter sie nicht umbenennt.';

  @override
  String get ssoGroupAccess => 'Zugriff und Rollen';

  @override
  String get ssoGroupAccessDescription =>
      'Was jemand darf, der sich erfolgreich anmeldet.';

  @override
  String get ssoDefaultRoleShortLabel => 'Standardrolle';

  @override
  String get ssoDefaultRoleDescription =>
      'Wird jedem zugewiesen, dessen Gruppen keiner Zuordnung unten entsprechen.';

  @override
  String get ssoRoleMapShortLabel => 'Gruppen-zu-Rollen-Zuordnung';

  @override
  String get ssoRoleMapDescription =>
      'Die erste passende Gruppe gewinnt. Die Besitzerrolle lässt sich so nicht vergeben.';

  @override
  String get ssoRoleMapGroupHint => 'Gruppenname bei Ihrem Anbieter';

  @override
  String get ssoRoleMapAdd => 'Zuordnung hinzufügen';

  @override
  String get ssoRoleMapEmpty =>
      'Keine Zuordnungen – alle erhalten die Standardrolle.';

  @override
  String get ssoClockSkewShortLabel => 'Zeitversatz';

  @override
  String get ssoClockSkewDescription =>
      'Toleranz in Sekunden für Assertion-Zeitstempel. 90 passt für die meisten Anbieter.';

  @override
  String get ssoScimGenerate => 'Token erzeugen';

  @override
  String get ssoScimTokenOnceBody =>
      'In die Zwischenablage kopiert. Er wird nur einmal angezeigt und lässt sich nicht wiederherstellen – fügen Sie ihn jetzt bei Ihrem Anbieter ein.';

  @override
  String get ssoPairingCardTitle => 'Manuelle Kopplung';

  @override
  String get ssoPairingCardDescription =>
      'Der andere Weg auf diesen Server: Einladungscodes und Kopplungsschlüssel für Geräte, die nicht über Single Sign-on kommen.';

  @override
  String settingsCountOfTotal(int count, int total) {
    return '$count von $total';
  }

  @override
  String get providersNoneConnectedNote =>
      'Kein Anbieter ist verbunden, daher hat die integrierte Agentenlaufzeit nichts, worauf sie laufen kann. Fügen Sie unten einen API-Schlüssel hinzu oder melden Sie sich bei einem an.';

  @override
  String get providersFilterHint => 'Anbieter filtern';

  @override
  String get providersNoneMatch => 'Nichts passt zu diesem Filter';

  @override
  String get providerDeniedHereTitle => 'In diesem Workspace verweigert';

  @override
  String get providerDeniedHereBody =>
      'Agenten hier können diesen Anbieter nicht nutzen, obwohl er verbunden ist. Andere Workspaces sind nicht betroffen.';

  @override
  String get providerNeedsSignIn => 'Zum Nutzen dieses Anbieters anmelden';

  @override
  String get providerNeedsApiKey =>
      'Zum Nutzen dieses Anbieters einen API-Schlüssel hinzufügen';

  @override
  String get providerApiKeyLabel => 'API-Schlüssel';

  @override
  String get providerGenerationDefaults => 'Anbieterstandards';

  @override
  String get providerNoModelsYet =>
      'Noch keine Modelle gemeldet. Verbinden Sie den Anbieter und synchronisieren Sie dann.';

  @override
  String get providerModelsFilterHint => 'Modelle filtern';

  @override
  String get adaptersNoneReadyNote =>
      'Keine der katalogisierten Runner-CLIs wurde auf diesem Rechner gefunden. Installieren Sie eine und aktualisieren Sie dann.';

  @override
  String get adaptersFilterHint => 'Runner filtern';

  @override
  String get adaptersLaunchGroup => 'Start';

  @override
  String get adaptersLaunchGroupDescription =>
      'Was dieser Runner erhält, wenn ein Agent ihn startet. Sie können das auch vor der Installation der CLI festlegen.';

  @override
  String get adaptersEnvNone => 'Keine gesetzt';

  @override
  String adaptersEnvCount(int count) {
    return '$count gesetzt';
  }

  @override
  String get adapterArgumentsDescription =>
      'Wird bei jedem Start an die Befehlszeile des Runners angehängt.';

  @override
  String get settingsStateFailed => 'Fehlgeschlagen';

  @override
  String get providerAppsGroupServer => 'Als Server handeln';

  @override
  String get providerAppsGroupServerDescription =>
      'Wird von Arbeitsbereichen verwendet, die den Anmelde-Apps dieses Servers folgen. Ein Arbeitsbereich mit eigenen Apps richtet seine App unter Arbeitsbereich → Integrationen ein.';

  @override
  String get providerAppsGroupPrConversations => 'Pull-Request-Konversationen';

  @override
  String get providerAppsGroupPrConversationsDescription =>
      'Wie Entwickler in Arbeitsbereichen, die diesem Server folgen, auf GitHub mit ihm sprechen können. Ein Arbeitsbereich mit eigenen Apps hat einen eigenen Bot unter Arbeitsbereich → Integrationen. Funktioniert ohne Webhook oder öffentliche URL, der Server fragt regelmäßig ab.';

  @override
  String get providerAppBotLogin => 'Bot-Login';

  @override
  String get providerAppBotLoginEmpty =>
      'Teste die Verbindung, um den Bot-Login zu ermitteln.';

  @override
  String get providerAppAskOnGitHub => 'Auf GitHub fragen';

  @override
  String get providerAppAskOnGitHubHint =>
      'Erwähne den Bot-Login oben in einem Pull-Request-Kommentar — das Suffix [bot] ist optional —, um ein Review anzufordern oder eine Frage zu stellen, antworte in seinen Review-Threads oder füge das Label `ai-review` hinzu, um ein Review anzufordern.';

  @override
  String get providerAppsGroupSignIn => 'Personen anmelden';

  @override
  String get providerAppsGroupSignInDescription =>
      'Erlaubt jedem Mitglied, das eigene Konto zu verbinden und eigene Zugangsdaten zu erhalten.';

  @override
  String get providerAppCapActsAsServer => 'Handelt als Server';

  @override
  String get providerAppCapSignsIn => 'Meldet Personen an';

  @override
  String get portLabel => 'Port';

  @override
  String get mcpBridgedToolsLabel => 'Werkzeuge';

  @override
  String get guardrailFamilyFiles => 'Dateien';

  @override
  String get guardrailFamilyGit => 'Git und Pull Requests';

  @override
  String get guardrailFamilyMachine => 'Maschine und Netzwerk';

  @override
  String get guardrailFamilyControl => 'Geheimnisse und Workspace';

  @override
  String get guardrailScopeFieldLabel => 'Regeln bearbeiten für';

  @override
  String get guardrailScopeFieldDescription =>
      'Ein engerer Geltungsbereich schlägt einen weiteren. Hier gesetzte Regeln gelten zusätzlich zum Geerbten.';

  @override
  String get guardrailClearAllHere => 'Alle löschen';

  @override
  String get guardrailFamilyCommands => 'Befehle';

  @override
  String get guardrailStandingApproval => 'Dauerfreigabe';

  @override
  String guardrailEntryAllow(String what) {
    return 'Zugelassen: $what';
  }

  @override
  String guardrailEntryPrompt(String what) {
    return 'Zuerst fragen: $what';
  }

  @override
  String guardrailEntryDeny(String what) {
    return 'Verweigert: $what';
  }

  @override
  String guardrailCoversBranches(String patterns) {
    return 'Branches $patterns';
  }

  @override
  String guardrailCoversPaths(String patterns) {
    return 'Pfade $patterns';
  }

  @override
  String guardrailCoversHosts(String patterns) {
    return 'Hosts $patterns';
  }

  @override
  String guardrailCoversCommands(String patterns) {
    return 'Befehle $patterns';
  }

  @override
  String guardrailCoversTools(String names) {
    return 'Tools $names';
  }

  @override
  String guardrailCoversCommandPrefix(String prefix) {
    return 'Befehle, die mit $prefix beginnen';
  }

  @override
  String guardrailCoversMaxCount(String count) {
    return 'höchstens $count gleichzeitig';
  }

  @override
  String guardrailCoversMaxCents(String amount) {
    return 'höchstens $amount Cent';
  }

  @override
  String get guardrailCoversEverything => 'jede Aktion dieser Art';

  @override
  String guardrailEntryGivenBy(String name) {
    return 'von $name';
  }

  @override
  String guardrailEntryEnds(String time) {
    return 'endet $time';
  }

  @override
  String get guardrailEntryNoEnd => 'bis zum Widerruf';

  @override
  String guardrailRevokeEntry(String entry) {
    return 'Widerrufen: $entry';
  }

  @override
  String get guardrailRevokeFailed =>
      'Widerrufen ist fehlgeschlagen. Versuche es noch einmal.';

  @override
  String get guardrailEntryInactive => 'ohne Wirkung bei Verweigern';

  @override
  String guardrailClassPartlyAllowed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'In $count Fällen unten erlaubt',
      one: 'In 1 Fall unten erlaubt',
    );
    return '$_temp0';
  }

  @override
  String guardrailStandingFromWorkspace(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count Dauerfreigaben für den gesamten Arbeitsbereich gelten auch hier.',
      one: '1 Dauerfreigabe für den gesamten Arbeitsbereich gilt auch hier.',
    );
    return '$_temp0';
  }

  @override
  String guardrailStandingInNarrowerScopes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count Dauerfreigaben sind für einzelne Bereiche oder Agents festgelegt. Wähle oben Bereich oder Agent, um sie zu sehen.',
      one:
          '1 Dauerfreigabe ist für einen einzelnen Bereich oder Agent festgelegt. Wähle oben Bereich oder Agent, um sie zu sehen.',
    );
    return '$_temp0';
  }

  @override
  String get sandboxingCardLabel => 'Sandboxing';

  @override
  String get sandboxingCardDescription =>
      'Ob Agentenarbeit isoliert von diesem Host läuft und was ein isolierter Agent trotzdem erreichen kann.';

  @override
  String get sandboxBackendNoneActive => 'Host, keine Isolation';

  @override
  String get sandboxSummaryHost => 'Host';

  @override
  String get sandboxGroupIsolation => 'Isolation';

  @override
  String get sandboxGroupIsolationDescription =>
      'Wo die Prozesse und Dateischreibvorgänge eines Agenten tatsächlich stattfinden.';

  @override
  String get sandboxGroupAgentActions => 'Was Agenten dürfen';

  @override
  String get sandboxGroupAgentActionsDescription =>
      'Ob Pushen, das Öffnen eines Pull Requests und der Netzwerkzugriff zugelassen, erst erfragt oder verweigert werden, wird in den Agent-Berechtigungen festgelegt.';

  @override
  String get sandboxBackendFieldDescription =>
      'Automatisch wählt den stärksten, den dieser Host unterstützt. Fixieren Sie einen, damit er sich nicht von selbst ändert.';

  @override
  String get sandboxSummaryInForce => 'Aktiv in Kraft';

  @override
  String get rigsInstallHintLabel => 'So installieren Sie es';

  @override
  String get rigsStarting => 'Startet';

  @override
  String get rigsResidentMemory => 'Belegter Speicher';

  @override
  String get notInstalledLabel => 'Nicht installiert';

  @override
  String ssoOtherKindUnsaved(String method) {
    return '$method hat ungespeicherte Änderungen';
  }

  @override
  String get collapseComment => 'Kommentar einklappen';

  @override
  String get expandComment => 'Kommentar ausklappen';

  @override
  String get suggestedChange => 'Vorgeschlagene Änderung';

  @override
  String get emptyComment => 'Leerer Kommentar';

  @override
  String repliesCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Antworten',
      one: '1 Antwort',
    );
    return '$_temp0';
  }

  @override
  String diffFileUnresolvedConversations(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ungelöste Konversationen',
      one: '1 ungelöste Konversation',
    );
    return '$_temp0';
  }

  @override
  String get pendingReview => 'Ausstehende Review';

  @override
  String failedToResolveConversation(String error) {
    return 'Konversation konnte nicht aktualisiert werden: $error';
  }

  @override
  String get addSingleComment => 'Einzelnen Kommentar hinzufügen';

  @override
  String get addToReview => 'Zur Review hinzufügen';

  @override
  String get startAReview => 'Review starten';

  @override
  String get commentModeAgent => 'Agent';

  @override
  String get commentModeComment => 'Kommentar';

  @override
  String get commentModeReview => 'Review';

  @override
  String get commentDestination => 'Ziel des Kommentars';

  @override
  String get commentHintAgent => 'An Agent senden…';

  @override
  String get commentHintReview => 'Zur Review hinzufügen…';

  @override
  String get reviewNeedsABody =>
      'Schreibe eine Zusammenfassung oder füge zuerst einen Inline-Kommentar hinzu';

  @override
  String get reviewSubmitted => 'Review abgeschickt';

  @override
  String get finishYourReview => 'Review abschließen';

  @override
  String get commentVerdict => 'Kommentieren';

  @override
  String pendingCommentsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ausstehende Kommentare',
      one: '1 ausstehender Kommentar',
    );
    return '$_temp0';
  }

  @override
  String andNMore(int count) {
    return 'und $count weitere';
  }

  @override
  String get queuedCommentHint =>
      'Dieser Kommentar geht raus, wenn du deine Review abschickst.';

  @override
  String commentOnLinesRange(int start, int end) {
    return 'Zeilen $start bis $end';
  }

  @override
  String get claudeAccountsTitle => 'Claude-Code-Konten';

  @override
  String get claudeAccountsDescription =>
      'Jedes Konto ist eine eigene Claude-Code-Anmeldung. Läufe verwenden die unten zugewiesenen Konten, in dieser Reihenfolge.';

  @override
  String get claudeAccountsEmpty => 'Noch keine Konten';

  @override
  String get claudeAccountAdd => 'Konto hinzufügen';

  @override
  String get claudeAccountSignIn => 'Anmelden';

  @override
  String get claudeAccountSignInAgain => 'Erneut anmelden';

  @override
  String get claudeAccountSignInHint =>
      'Führen Sie dies in einem Terminal auf dem Server aus. Ein Browser öffnet sich, um die Anmeldung abzuschließen, und die Zugangsdaten werden in das Verzeichnis dieses Kontos geschrieben.';

  @override
  String get claudeAccountSignedOut => 'Abgemeldet';

  @override
  String get claudeAccountExpired => 'Anmeldung abgelaufen';

  @override
  String claudeAccountExpiredDetail(String when) {
    return 'Die Anmeldung ist um $when abgelaufen. Melde dich erneut an, um dieses Konto zu nutzen.';
  }

  @override
  String get claudeAccountMakeDefault => 'Als Standard festlegen';

  @override
  String get claudeAccountDefault => 'Standard';

  @override
  String claudeAccountRemoveConfirm(String label) {
    return '$label entfernen?';
  }

  @override
  String get claudeAccountRemoveDetail =>
      'Das Konto wird abgemeldet und sein Verzeichnis auf dem Server gelöscht. Die Anmeldung selbst bleibt unberührt.';

  @override
  String claudeAccountStatusUnknown(String error) {
    return 'Dieses Konto konnte nicht geprüft werden: $error';
  }

  @override
  String claudeAccountUsedPercent(String percent) {
    return '$percent % verbraucht';
  }

  @override
  String get accountPoolStrategy => 'Rotation';

  @override
  String get accountPoolPinned => 'Fest';

  @override
  String get accountPoolRoundRobin => 'Reihum';

  @override
  String get accountPoolSerial => 'Nacheinander';

  @override
  String get accountPoolPinnedHint =>
      'Immer mit dem ersten Konto beginnen. Die übrigen bleiben als Reserve, falls es fehlschlägt.';

  @override
  String get accountPoolRoundRobinHint =>
      'Läufe auf die Konten verteilen und bei jedem Start zum nächsten wechseln.';

  @override
  String get accountPoolSerialHint =>
      'Das erste Konto ausschöpfen, bevor das nächste angefasst wird.';

  @override
  String get accountPoolMoveUp => 'Nach oben';

  @override
  String get accountPoolMoveDown => 'Nach unten';

  @override
  String get accountPoolUsingAll =>
      'Noch nichts zugewiesen — es werden alle Konten verwendet, in dieser Reihenfolge.';

  @override
  String accountPoolCoolingOff(String when) {
    return 'kein Kontingent bis $when';
  }

  @override
  String get accountPoolSignedOut => 'abgemeldet';

  @override
  String get accountPoolExpired => 'Anmeldung abgelaufen';

  @override
  String accountPoolLoadFailed(String error) {
    return 'Rotation konnte nicht geladen werden: $error';
  }

  @override
  String get providerSignedInAccount => 'angemeldetes Konto';

  @override
  String failedToPostReply(String error) {
    return 'Antwort konnte nicht gesendet werden: $error';
  }

  @override
  String failedToPostComment(String error) {
    return 'Kommentar konnte nicht gepostet werden: $error';
  }

  @override
  String commentOnLine(int line) {
    return 'Zeile $line';
  }

  @override
  String get viewInDiff => 'Im Diff anzeigen';

  @override
  String get subscriptionUsagePreviousAccount => 'Vorheriges Konto';

  @override
  String get subscriptionUsageNextAccount => 'Nächstes Konto';

  @override
  String inReplyTo(String path) {
    return 'Als Antwort auf $path';
  }

  @override
  String get subscriptionUsageNoneReported =>
      'Für dieses Konto wird keine Nutzung gemeldet.';

  @override
  String get subscriptionUsageCredits => 'Guthaben';

  @override
  String get subscriptionUsageBalance => 'Kontostand';

  @override
  String subscriptionUsageBalanceLeft(String amount) {
    return '$amount übrig';
  }

  @override
  String get reviewHubStaticRule => 'Statische Regel';

  @override
  String get reviewHubStarted => 'Review gestartet';

  @override
  String reviewHubStaticRuleTooltip(String rule) {
    return 'Von einer deterministischen Regel ($rule) in einer von diesem Pull Request hinzugefügten Zeile gefunden — nicht von einem Prüf-Agenten.';
  }

  @override
  String get prReviewArtifactTab => 'PR-Review';

  @override
  String get prReviewRunning => 'Dieser Pull Request wird geprüft…';

  @override
  String get prReviewStarting => 'Review wird gestartet…';

  @override
  String get prReviewStartingBody =>
      'Der Worktree dieses Pull Requests wird vorbereitet. Die Reviewer starten, sobald er bereit ist.';

  @override
  String get prReviewFailed => 'Review fehlgeschlagen.';

  @override
  String get prReviewRerunning => 'Erneute Prüfung…';

  @override
  String get prReviewNoOpenFindings => 'Keine offenen Befunde';

  @override
  String prReviewOpenFindings(int count) {
    return '$count offene Befunde';
  }

  @override
  String subscriptionUsageSpend(String used, String limit) {
    return '$used von $limit';
  }

  @override
  String reviewCommentsPosted(int posted, int skipped, int failed) {
    return '$posted Kommentar(e) vom Bot veröffentlicht. $skipped übersprungen (kein Dateianker), $failed fehlgeschlagen.';
  }

  @override
  String reviewFindingsOutOfDiff(int count, String files) {
    return '$count Befund(e) betreffen Code, den dieser Pull-Request nicht ändert ($files). GitHub akzeptiert Inline-Kommentare nur im Diff.';
  }

  @override
  String get reviewNoFindingsTitle => 'Noch keine Befunde';

  @override
  String get reviewNoFindingsHint =>
      'Befunde erscheinen hier, sobald Agenten sie veröffentlichen.';

  @override
  String reviewShowDismissed(int count) {
    return '$count verworfene anzeigen';
  }

  @override
  String reviewHideDismissed(int count) {
    return '$count verworfene ausblenden';
  }

  @override
  String reviewDisagreementsDetected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Abweichungen zwischen Prüfern erkannt',
      one: '1 Abweichung zwischen Prüfern erkannt',
    );
    return '$_temp0';
  }

  @override
  String get reviewFilterKind => 'Art';

  @override
  String get reviewFilterStatus => 'Status';

  @override
  String get reviewKindBug => 'Fehler';

  @override
  String get reviewKindSuggestion => 'Vorschlag';

  @override
  String get reviewKindRecommendation => 'Empfehlung';

  @override
  String get reviewKindQuestion => 'Frage';

  @override
  String get reviewKindTicket => 'Ticket';

  @override
  String get spaceAllPrsMerged =>
      'Alle Pull Requests in diesem Bereich wurden gemergt. Diesen Bereich archivieren?';

  @override
  String get spaceKeepAfterMerge => 'Nein, diesen Bereich behalten';

  @override
  String get spaceKeepAfterMergeHint =>
      'Für diesen Bereich wirst du nicht erneut gefragt.';

  @override
  String get archiveSpace => 'Bereich archivieren';

  @override
  String get archivedSpaces => 'Archivierte Bereiche';

  @override
  String get archivedSpacesEmpty => 'Keine archivierten Bereiche';

  @override
  String get restoreSpace => 'Wiederherstellen';

  @override
  String get archivedConversations => 'Archivierte Konversationen';

  @override
  String get archivedConversationsEmpty => 'Keine archivierten Konversationen';

  @override
  String get restoreConversation => 'Wiederherstellen';

  @override
  String archivedWhen(String time) {
    return 'Archiviert $time';
  }

  @override
  String get deleteSpacePermanently => 'Endgültig löschen';

  @override
  String get renameSpace => 'Bereich umbenennen';

  @override
  String get renameConversation => 'Konversation umbenennen';

  @override
  String get spaceActions => 'Bereichsaktionen';

  @override
  String get editSpaceRepos => 'Repositories bearbeiten';

  @override
  String get editSpaceReposTitle => 'Bereichs-Repositories';

  @override
  String get editSpaceReposWarning =>
      'Ein Repository hinzuzufügen checkt es in diesen Bereich aus; eines zu entfernen löscht dessen Ordner.';

  @override
  String get newSkill => 'Neuer Skill';

  @override
  String get newItemAction => 'Neu';

  @override
  String get zoomIn => 'Vergrößern';

  @override
  String get zoomOut => 'Verkleinern';

  @override
  String get resetZoom => 'Zoom zurücksetzen';

  @override
  String get imageHostedOnGitHub => 'Bild auf GitHub gehostet';

  @override
  String get imageOpenExternally => 'Bild · extern öffnen';

  @override
  String get memoryScopeAll => 'Alle Bereiche';

  @override
  String get memoryScopeWorkspace => 'Gesamter Arbeitsbereich';

  @override
  String get memoryScopeFilterLabel => 'Nach Bereich filtern';

  @override
  String memoryScopeRepoTooltip(String repo) {
    return 'Auf das Repository $repo beschränkt';
  }

  @override
  String get toolScreenshot => 'Screenshot vom Agenten';

  @override
  String get toolImageUnavailable => 'Bild nicht verfügbar';

  @override
  String toolImagesUnavailable(int count) {
    return '$count Bilder nicht verfügbar';
  }

  @override
  String get shakeUnavailable =>
      'Ausschütteln ist auf diesem Server nicht verfügbar';

  @override
  String get shakeNothing =>
      'Nichts auszuschütteln — aktuelle Züge sind geschützt';

  @override
  String shakeDone(int tokens) {
    return 'Etwa $tokens Token freigegeben';
  }

  @override
  String get compactionDivider => 'Verdichtet';

  @override
  String compactionDividerCount(int count) {
    return 'Verdichtet · $count Nachrichten zusammengefasst';
  }

  @override
  String get composerDropToAttach => 'Zum Anhängen ablegen';

  @override
  String get composerAttachmentUploading => 'Wird hochgeladen…';

  @override
  String get composerAttachmentReady => 'Bereit';

  @override
  String get composerAttachmentUploadFailed => 'Upload fehlgeschlagen';

  @override
  String composerAttachmentTooLarge(String limit) {
    return 'Datei überschreitet das Limit von $limit';
  }

  @override
  String get composerAttachmentUnreadable =>
      'Diese Datei konnte nicht gelesen werden';

  @override
  String get composerAttachmentWaitForUploads =>
      'Warte, bis alle Anhänge hochgeladen sind';

  @override
  String get composerAttachmentResolveFailures =>
      'Lade fehlgeschlagene Anhänge erneut hoch oder entferne sie vor dem Senden';

  @override
  String get attachmentUnavailable => 'Anhang nicht verfügbar';

  @override
  String get attachmentUnavailableDetail =>
      'Dieser Anhang liegt nicht mehr im Speicher. Hänge ihn erneut an, um ihn anzusehen.';

  @override
  String get attachmentPreviewFailed =>
      'Diese Datei konnte nicht geöffnet werden';

  @override
  String get attachmentPreviewUnsupported =>
      'Keine Vorschau für diesen Dateityp';

  @override
  String get attachmentTooLargeToPreview => 'Zu groß für eine Vorschau';

  @override
  String get attachmentOpenExternally => 'In der Standard-App öffnen';

  @override
  String get asideEmpty => 'Noch nichts, worauf man aufbauen kann';

  @override
  String get asideFailed => 'Keine Antwort erhalten';

  @override
  String get handoffTitle => 'Übergabe';

  @override
  String get asideTitle => 'Nebenfrage';

  @override
  String get attachFilesOrDrop => 'Dateien anhängen — oder hier ablegen';

  @override
  String composerExpand(String shortcut) {
    return 'Editor vergrößern ($shortcut)';
  }

  @override
  String composerCollapse(String shortcut) {
    return 'Editor verkleinern ($shortcut)';
  }

  @override
  String get guidedGoalTitle => 'Ziel schärfen';

  @override
  String get guidedGoalIntro =>
      'Ein unbeaufsichtigt arbeitender Agent muss genau wissen, wann er fertig ist. Zuerst ein paar Fragen.';

  @override
  String get guidedGoalAnswerHint => 'Deine Antwort';

  @override
  String get guidedGoalNext => 'Weiter';

  @override
  String get guidedGoalStart => 'Ziel starten';

  @override
  String get guidedGoalSkip => 'Überspringen und wie geschrieben ausführen';

  @override
  String guidedGoalStillMissing(String items) {
    return 'Weiterhin offen: $items';
  }

  @override
  String get conversationTreeTitle => 'Gesprächsbaum';

  @override
  String conversationTreeBranches(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Zweige',
      one: '1 Zweig',
    );
    return '$_temp0';
  }

  @override
  String get conversationTreeSwitch => 'Von hier fortsetzen';

  @override
  String get conversationTreeFork => 'In neue Unterhaltung abzweigen';

  @override
  String get conversationTreeCurrent => 'Auf diesem Zweig';

  @override
  String get conversationTreeEmpty => 'Noch nichts hier';

  @override
  String get conversationTreeForked => 'In eine neue Unterhaltung abgezweigt';

  @override
  String get conversationTreeSwitched => 'Es geht ab dieser Nachricht weiter';

  @override
  String exportSaved(String path) {
    return 'Gespeichert unter $path';
  }

  @override
  String get exportFailed => 'Export konnte nicht geschrieben werden';

  @override
  String get dumpCopied => 'Transkript in die Zwischenablage kopiert';

  @override
  String get messageQueueHint =>
      'Tippe weiter, um Folgeänderungen in die Warteschlange zu stellen';

  @override
  String get steerNow => 'Steuern';

  @override
  String get steerForce => 'Stoppen und senden';

  @override
  String get steeringQueueLabel => 'Wartende Steuerungsnachrichten';

  @override
  String get steeringDeliverUnavailable =>
      'Kein laufender Agent kann das gerade übernehmen — es bleibt in der Warteschlange.';

  @override
  String get reorderSteeringCard => 'Wartende Nachricht neu anordnen';

  @override
  String get editSteeringCard => 'Wartende Nachricht bearbeiten';

  @override
  String get deleteSteeringCard => 'Wartende Nachricht löschen';

  @override
  String get steeringBadge => 'Gesteuert';

  @override
  String get settingsSandboxLabel => 'Sandbox';

  @override
  String get sandboxExecGrantsTitle => 'Ausführungsberechtigungen';

  @override
  String get sandboxExecGrantsSubtitle =>
      'Programme, die Agenten aus ihrer Arbeitskopie deiner Repositorys ausführen dürfen. Jeder Eintrag wurde von dir freigegeben, als die Sandbox gefragt hat.';

  @override
  String get sandboxExecGrantsEmpty =>
      'Noch keine Entscheidungen erfasst. Du wirst gefragt, sobald ein Agent zum ersten Mal ein Programm aus seiner Arbeitskopie ausführen muss.';

  @override
  String get sandboxExecGrantRevoke => 'Widerrufen';

  @override
  String get sandboxExecGrantAllowed => 'Erlaubt';

  @override
  String get sandboxExecGrantBlocked => 'Blockiert';

  @override
  String get sandboxExecGrantRevokeConfirmTitle =>
      'Diese Entscheidung widerrufen?';

  @override
  String get sandboxExecGrantRevokeConfirmBody =>
      'Du wirst erneut gefragt, wenn ein Agent das nächste Mal ein Programm aus dieser Kopie ausführen muss.';

  @override
  String get sandboxExecGrantsSearchHint => 'Pfade durchsuchen';

  @override
  String get sandboxExecGrantsNoMatch =>
      'Keine Berechtigungen entsprechen deiner Suche';

  @override
  String get demoBadgeLabel => 'Demo';

  @override
  String get demoFilePickerTitle => 'Demo-Dateien';

  @override
  String get demoFilePickerBody =>
      'Die Demo täuscht Uploads nur vor: wähle eine Datei und sie wird an deine Nachricht angehängt, ohne eine Festplatte zu berühren.';

  @override
  String get demoFilePickerAttach => 'Anhängen';

  @override
  String get demoReadOnlySave => 'Schreibgeschützt in der Demo';

  @override
  String get demoBadgeTooltip =>
      'Du erkundest eine Demo. Die Daten sind fiktiv und die Agenten folgen einem Skript.';

  @override
  String get demoFirstRunTitle => 'Du bist in einer Live-Demo';

  @override
  String demoFirstRunBody(int minutes) {
    return 'Das ist die echte App auf echtem Code — nur die Daten sind erfunden. Agenten streamen echte Läufe aus einem Skript, es erreicht also nichts ein Modell und es läuft nichts auf einer Maschine. Dein Arbeitsbereich gehört nur dir und verschwindet nach $minutes Minuten.';
  }

  @override
  String get demoFirstRunDismiss => 'Verstanden';

  @override
  String get demoTourTitle => 'Wo du zuerst hinschaust';

  @override
  String get demoTourSubtitle =>
      'Vier Orte, die zeigen, was die App wirklich kann.';

  @override
  String get demoTourSkip => 'Überspringen';

  @override
  String get demoTourStarRepo => 'Auf GitHub mit Stern versehen';

  @override
  String get demoTourOpen => 'Öffnen';

  @override
  String get demoTourSpacesTitle => 'Mit einem Agenten sprechen';

  @override
  String get demoTourSpacesBody =>
      'Schick eine Nachricht in einen Space und sieh zu, wie ein Lauf hereinströmt — Denken, Werkzeugaufrufe und Kosten, genau wie bei einem echten Lauf.';

  @override
  String get demoTourReviewTitle => 'Einen Pull Request prüfen';

  @override
  String get demoTourReviewBody =>
      'Öffne #412. Hinterlass einen Inline-Kommentar oder reiche eine Review ein: deine Worte landen im Thread und bleiben dort.';

  @override
  String get demoTourTicketsTitle => 'Der Arbeit folgen';

  @override
  String get demoTourTicketsBody =>
      'Tickets, To-dos und Pläne hängen an denselben Gesprächen, die die Agenten führen.';

  @override
  String get demoTourInboxTitle => 'Den ganzen Betrieb sehen';

  @override
  String get demoTourInboxBody =>
      'Jede Meldung aus jedem Bereich landet in einem einzigen Posteingang — Reviews, Tickets, Läufe und Meetings.';

  @override
  String get demoUnavailableTitle => 'In der Demo nicht verfügbar';

  @override
  String get demoUnavailableTerminal =>
      'Ein Terminal führt eine echte Shell auf dem Server aus. Die Demo hat gar keine Ausführungsfläche — genau das macht sie öffentlich sicher.';

  @override
  String get demoUnavailableRig =>
      'Ein Enclosure ist eine wegwerfbare VM, die ein Agent steuert. Die Demo startet keine: ein öffentlicher Endpunkt, der eine VM starten kann, ist keine Demo.';

  @override
  String get demoUnavailableEditor =>
      'Der Editor im Browser führt einen code-server-Prozess auf einem echten Checkout aus. Die Demo hat beides nicht.';

  @override
  String get demoUnavailableFeeds =>
      'Die Demo liest echte Feeds, ihre Abonnementliste ist jedoch fest. Hinzufügen oder Entfernen ist hier deaktiviert.';

  @override
  String get demoUnavailableForge =>
      'Die Demo hält keine Zugangsdaten und kontaktiert nie GitHub, GitLab oder Linear. Ihre Pull Requests sind Fixtures, und deine Kommentare bleiben lokal.';

  @override
  String get demoUnavailableModels =>
      'Die Demo ruft kein Modell auf. Agentenläufe sind skriptgesteuerte Wiedergabe — deshalb kosten sie nichts und erreichen keinen Anbieter.';

  @override
  String get demoUnavailableMcp =>
      'Die MCP-Werkzeugfläche ist in der Demo nicht eingehängt, also kann sich kein externer Client verbinden.';

  @override
  String get demoUnavailableRepos =>
      'Die Demo checkt keinen Code aus und führt kein git aus. Das gezeigte Repository ist eine Fixture hinter den Pull Requests.';

  @override
  String get demoUnavailableSkills =>
      'Eine Skill zu installieren lädt Code herunter und prüft ihn. Die Demo lädt nichts.';

  @override
  String get demoUnavailableSso =>
      'Single Sign-on ist Serverkonfiguration. Die Demo meldet dich stattdessen als temporären Gast an.';

  @override
  String get demoUnavailableAudio =>
      'Aufnahme und Diktat brauchen Audioaufnahme und ein Sprachmodell auf dem Host. Die Demo bringt beides nicht mit: ihre Meetings sind Transkripte ohne Wiedergabe.';

  @override
  String get demoUnavailableServerAdmin =>
      'Das ist Serveradministration. Die Demo gibt dir einen Wegwerf-Arbeitsbereich und sonst nichts.';

  @override
  String get demoUnavailablePipelines =>
      'Pipelines können hier nicht ausgeführt werden. Ein Besucher, der einen Bash-Schritt schreiben und starten kann — von Hand oder über einen Ereignisauslöser — führt Code auf diesem Host aus.';

  @override
  String get settingsBackupRestore => 'Sicherung und Wiederherstellung';

  @override
  String get settingsBackupRestoreDescription =>
      'Momentaufnahmen aller Datenbanken auf diesem Server sowie Export, Import und Löschen eines einzelnen Arbeitsbereichs.';

  @override
  String get backupSnapshotsLabel => 'Momentaufnahmen der Installation';

  @override
  String get backupSnapshotsExplainer =>
      'Eine Momentaufnahme kopiert jede Datenbank in einen Ordner mit Zeitstempel auf dem Server-Host. Die gesamte Installation wiederherzustellen heißt, diesen Ordner bei gestopptem Server zurückzukopieren; ein einzelner Arbeitsbereich lässt sich hier wiederherstellen.';

  @override
  String get backupNowAction => 'Jetzt sichern';

  @override
  String backupSnapshotWritten(String path) {
    return 'Momentaufnahme geschrieben nach $path';
  }

  @override
  String get backupNoSnapshots =>
      'Noch keine Installationsschnappschüsse. Erstelle jetzt einen oder nutze eine geplante Pipeline für Arbeitsbereichssicherungen.';

  @override
  String get backupSnapshotComplete => 'Vollständig';

  @override
  String get backupDeleteSnapshotLabel => 'Momentaufnahme löschen';

  @override
  String get backupDeleteSnapshotDescription =>
      'Diese Momentaufnahme dauerhaft vom Server entfernen. Lade sie zuerst herunter, wenn du sie behalten möchtest.';

  @override
  String get backupDeleteSnapshotAction => 'Momentaufnahme löschen';

  @override
  String get backupDeleteSnapshotTitle => 'Diese Momentaufnahme löschen?';

  @override
  String backupDeleteSnapshotBody(String name) {
    return '$name vom Server löschen? Alle Datenbanken in dieser Momentaufnahme gehen verloren. Das lässt sich nicht rückgängig machen.';
  }

  @override
  String backupDeleteSnapshotDone(String name) {
    return 'Momentaufnahme $name gelöscht.';
  }

  @override
  String backupSnapshotWorkspaces(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Arbeitsbereiche',
      one: '1 Arbeitsbereich',
      zero: 'Keine Arbeitsbereiche',
    );
    return '$_temp0';
  }

  @override
  String backupSnapshotSkipped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Arbeitsbereiche nicht erfasst',
      one: '1 Arbeitsbereich nicht erfasst',
    );
    return '$_temp0';
  }

  @override
  String get backupServerPathLabel => 'Pfad auf dem Server';

  @override
  String get backupScheduledLabel => 'Geplante Sicherungen';

  @override
  String get backupScheduledExplainer =>
      'Kopien, die die Sicherungs-Pipeline jedes Arbeitsbereichs speichert. Zeitplan und Aufbewahrung legst du in dieser Pipeline fest.';

  @override
  String get backupScheduledNone => 'Noch keine Sicherungen';

  @override
  String backupScheduledCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Sicherungen',
      one: '1 Sicherung',
    );
    return '$_temp0';
  }

  @override
  String backupScheduledLast(String time) {
    return 'Letzte Sicherung: $time';
  }

  @override
  String get backupListForbidden =>
      'Du brauchst die Administratorrolle in diesem Arbeitsbereich, um seine Sicherungen zu sehen.';

  @override
  String get backupScheduledDeleteTitle => 'Diese Sicherung löschen?';

  @override
  String backupScheduledDeleteBody(String date, String name) {
    return 'Sicherung vom $date von $name vom Server löschen? Das kann nicht rückgängig gemacht werden.';
  }

  @override
  String get backupScheduledDeleteDone => 'Sicherung gelöscht.';

  @override
  String get backupScheduledWorkspaceDeleted => 'Arbeitsbereich gelöscht';

  @override
  String get backupRestoreAction => 'Wiederherstellen';

  @override
  String get backupRestoreTitle => 'Arbeitsbereich wiederherstellen';

  @override
  String backupRestoreBody(String name) {
    return 'Das ersetzt alles in $name durch die Kopie aus dieser Momentaufnahme. Alles, was dieser Arbeitsbereich seitdem getan hat, geht verloren und lässt sich nicht rückgängig machen.';
  }

  @override
  String backupRestoreDone(String name) {
    return '$name aus der Momentaufnahme wiederhergestellt.';
  }

  @override
  String get backupWorkspaceUnknown => 'Nicht mehr auf diesem Server';

  @override
  String get backupWorkspaceDataLabel => 'Arbeitsbereichsdaten';

  @override
  String get backupWorkspaceDataExplainer =>
      'Ein Arbeitsbereich ist eine einzige Datenbankdatei, ein Export kopiert also diese Datei, statt Tabelle für Tabelle auszugeben. Ein Import ersetzt alles im Ziel-Arbeitsbereich durch die angegebene Datei.';

  @override
  String get backupExportAction => 'Exportieren';

  @override
  String backupExportDone(String path) {
    return 'Exportiert nach $path';
  }

  @override
  String get backupExportedFileLabel => 'Exportierte Datei auf dem Server';

  @override
  String get backupImportAction => 'Importieren';

  @override
  String backupImportTitle(String name) {
    return 'In $name importieren';
  }

  @override
  String backupImportBody(String name) {
    return 'Das ersetzt alles in $name durch den Inhalt der Datei. Was dieser Arbeitsbereich jetzt enthält, geht verloren und lässt sich nicht rückgängig machen.';
  }

  @override
  String get backupImportSourceLabel => 'Arbeitsbereichs-Datenbankdatei';

  @override
  String get backupImportSourceDescription =>
      'Eine .db-Datei, die der Server lesen kann. Pfade werden auf dem Server-Host aufgelöst, nicht auf diesem Gerät.';

  @override
  String backupImportDone(String name) {
    return 'In $name importiert.';
  }

  @override
  String backupDeleteBody(String name) {
    return '$name verschwindet aus jeder Liste und jeder Suche. Die Datenbankdatei bleibt auf der Festplatte, Sicherungen enthalten sie weiterhin, und nichts gibt diesen Speicher automatisch frei.';
  }

  @override
  String get backupExportDescription =>
      'Eine Kopie auf dem Server ablegen oder eine auf dieses Gerät herunterladen.';

  @override
  String get backupExportOnServerAction => 'Auf dem Server speichern';

  @override
  String get backupDownloadAction => 'Herunterladen';

  @override
  String backupDownloadSaved(String path) {
    return 'Gespeichert unter $path';
  }

  @override
  String get backupDownloadInBrowser => 'Ihr Browser übernimmt das.';

  @override
  String get backupRestoreFromDeviceLabel =>
      'Von diesem Gerät wiederherstellen';

  @override
  String get backupRestoreFromDeviceDescription =>
      'Wählen Sie hier eine Arbeitsbereichs-Datenbankdatei; Control Center lädt sie auf den Server hoch. Das ist der Weg, der funktioniert, wenn der Server nicht dieser Rechner ist.';

  @override
  String get backupUploadAction => 'Datei auswählen und hochladen';

  @override
  String get backupTransferUnavailable =>
      'Dateiübertragungen sind für diese Verbindung noch nicht eingerichtet. Verbinde dich erneut mit dem Server, um eine Sicherung herunter- oder hochzuladen.';

  @override
  String get backupTransferForbidden =>
      'Der Server hat abgelehnt. Einen Arbeitsbereich herunterzuladen erfordert die Rolle admin. Ihn wiederherzustellen erfordert den Serverinhaber, der außerdem Inhaber des Arbeitsbereichs sein muss. Eine vollständige Momentaufnahme erfordert den Serverinhaber.';

  @override
  String get backupTransferUnsupported =>
      'Dieser Server bietet keine Sicherungsschnittstelle.';

  @override
  String get backupTransferTooLarge =>
      'Die Datei ist größer, als der Server annimmt.';

  @override
  String get credentialGateWaitingTitle => 'Warten auf eine Anmeldung';

  @override
  String credentialGateHarnessTitle(String provider) {
    return '$provider hat keine Anmeldedaten';
  }

  @override
  String get credentialGateSignedOutTitle => 'Claude Code ist abgemeldet';

  @override
  String get credentialGateExpiredTitle =>
      'Deine Claude-Code-Anmeldung ist abgelaufen';

  @override
  String get credentialGatePlanSpentTitle =>
      'Limit des Claude-Code-Tarifs erreicht';

  @override
  String credentialGateWaitingAgent(String agent) {
    return '$agent wartet auf die Fortsetzung.';
  }

  @override
  String get credentialGateWaitingRun => 'Ein Lauf wartet auf die Fortsetzung.';

  @override
  String get credentialGateWatching =>
      'Wird überwacht — der Lauf geht von selbst weiter.';

  @override
  String credentialGateFreesUpAt(String time) {
    return 'Wird um $time wieder frei';
  }

  @override
  String credentialGateGivesUpAt(String time) {
    return 'Der Lauf gibt um $time auf';
  }

  @override
  String get credentialGateCheckAgain => 'Erneut prüfen';

  @override
  String get credentialGateCancelRun => 'Lauf abbrechen';

  @override
  String get credentialGateAccountsTried => 'Versuchte Konten';

  @override
  String get credentialGateClaudeSignInHint =>
      'Melde dich unter Einstellungen → Adapter → Claude Code an oder führe den Anmeldebefehl in einem Terminal aus. Der Lauf erkennt das von selbst.';

  @override
  String get credentialGateOpenSettings => 'Einstellungen öffnen';

  @override
  String get credentialGateAccountsRemovedTitle =>
      'Die zugeordneten Claude-Code-Konten wurden entfernt';

  @override
  String get credentialGateAccountsRemovedHint =>
      'Ordne in den Kontoeinstellungen dieses Agenten oder des Workspaces ein anderes Konto zu, oder leere die Liste, um das Standardkonto zu verwenden. Der Lauf setzt dann von selbst fort.';

  @override
  String get accountPoolAllRemoved =>
      'Alle Konten in dieser Liste wurden vom Server entfernt. Ordne ein anderes zu oder leere die Liste.';

  @override
  String get accountPoolClear => 'Liste leeren';

  @override
  String get noModelsMatchSearch => 'Keine Modelle entsprechen deiner Suche';

  @override
  String profileTeamMembers(int count) {
    return 'Mitglieder: $count';
  }

  @override
  String noPrsByTeamInWorkspace(String team) {
    return 'Keine Pull Requests von $team in diesem Arbeitsbereich';
  }

  @override
  String get profilePrStateFilterLabel => 'Pull Requests nach Status filtern';

  @override
  String get noProfilePrsMatchSearchHint =>
      'Versuche es mit einem anderen Titel oder einer anderen Pull-Request-Nummer';

  @override
  String get rigNetworkUnrestricted => 'Netzwerk uneingeschränkt';

  @override
  String get rigNetworkAllowAllHosts => 'Alle Hosts zulassen';

  @override
  String get rigBrowserPermissionsTitle => 'Website-Berechtigungen';

  @override
  String get rigBrowserPermissionsTooltip =>
      'Website-berechtigungen und Netzwerk';

  @override
  String get rigBrowserPermissionEmpty =>
      'Noch keine Website hat eine Berechtigung angefragt';

  @override
  String rigBrowserPermissionPrompt(String origin, String permission) {
    return '$origin möchte $permission verwenden';
  }

  @override
  String get rigBrowserPermissionBlock => 'Blockieren';

  @override
  String get rigBrowserPermissionCamera => 'Kamera';

  @override
  String get rigBrowserPermissionMicrophone => 'Mikrofon';

  @override
  String get rigBrowserPermissionNotifications => 'Benachrichtigungen';

  @override
  String get rigBrowserPermissionGeolocation => 'Standort';

  @override
  String get rigBrowserPermissionPersistentStorage => 'Dauerhafter Speicher';

  @override
  String get rigBrowserPermissionClipboard => 'Zwischenablage';

  @override
  String get rigBrowserPermissionDisplayCapture => 'Bildschirmaufnahme';

  @override
  String get rigBrowserPermissionMidi => 'MIDI';

  @override
  String get rigNetworkBypassTitle => 'Alle Netzwerk-Hosts zulassen?';

  @override
  String get rigNetworkBypassBody =>
      'Dadurch wird die abgeschottete Umgebung neu gestartet und nicht übernommene Arbeit darin verworfen. Der Gast kann danach bis zum Schließen jeden Netzwerk-Host erreichen.';

  @override
  String get rigNetworkRestartUnrestricted => 'Uneingeschränkt neu starten';

  @override
  String get rigNetworkUnrestrictedBody =>
      'Diese abgeschottete Umgebung kann jeden Netzwerk-Host erreichen. Schließen Sie sie und öffnen Sie eine neue, um die Standardbeschränkungen wiederherzustellen.';

  @override
  String get rigNetworkAlreadyUnrestrictedBody =>
      'Dieser Android-Emulator verwaltet sein Netzwerk bereits selbst. Control Center kann daher keine Host-Zulassungsliste erzwingen. Ein Neustart ist nicht erforderlich.';

  @override
  String get rigClipboardPermissionHostToRigTitle =>
      'Zwischenablage in diese Umgebung einfügen?';

  @override
  String get rigClipboardPermissionHostToRigBody =>
      'Control Center liest die Zwischenablage Ihres Geräts und sendet den Inhalt an die Umgebung. Der Inhalt der Zwischenablage kann Passwörter oder andere Geheimnisse enthalten.';

  @override
  String get rigClipboardPermissionRigToHostTitle =>
      'Zwischenablage aus dieser Umgebung kopieren?';

  @override
  String get rigClipboardPermissionRigToHostBody =>
      'Control Center liest die Zwischenablage der Umgebung und ersetzt die Zwischenablage Ihres Geräts durch deren Inhalt. Behandeln Sie Inhalte aus der Umgebung als nicht vertrauenswürdig.';

  @override
  String get rigClipboardAllowTenMinutes => 'Für 10 Minuten erlauben';

  @override
  String get rigClipboardAlwaysAllow => 'Immer erlauben';

  @override
  String get rigClipboardSettingsTitle => 'Zugriff auf die Zwischenablage';

  @override
  String get rigClipboardSettingsHint =>
      'Wählen Sie aus, welche Zwischenablage-Übertragungen ohne Nachfrage ausgeführt werden dürfen. Temporäre Berechtigungen laufen nach 10 Minuten ab.';

  @override
  String get rigClipboardAlwaysPasteTitle =>
      'Einfügen in Umgebungen immer erlauben';

  @override
  String get rigClipboardAlwaysPasteDescription =>
      'Die Zwischenablage dieses Geräts ohne Nachfrage an eine beliebige Umgebung senden.';

  @override
  String get rigClipboardAlwaysCopyTitle =>
      'Kopieren aus Umgebungen immer erlauben';

  @override
  String get rigClipboardAlwaysCopyDescription =>
      'Inhalte der Zwischenablage aus einer beliebigen Umgebung ohne Nachfrage auf diesem Gerät ablegen.';

  @override
  String get profileOverlayHint =>
      'Diese Felder bist du in diesem Workspace. Leere Felder erben Name und E-Mail deines Kontos. Ein Workspace-Wechsel wechselt dieses Overlay.';

  @override
  String get stackStartNextPart => 'Nächsten Teil starten';

  @override
  String get stackPartNameTitle => 'Name des Teils';

  @override
  String get stackPartNameHint => 'z. B. Migration';

  @override
  String get stackPublish => 'Stapel veröffentlichen';

  @override
  String get stackSwitchDirty =>
      'Änderungen committen oder verwerfen, bevor Teile gewechselt werden';

  @override
  String get stackCutFailed => 'Der nächste Teil konnte nicht gestartet werden';

  @override
  String get stackPublishFailed =>
      'Der Stapel konnte nicht veröffentlicht werden';

  @override
  String get stackPublished => 'Der Stapel wurde als Entwürfe veröffentlicht';

  @override
  String get stackSection => 'Stapel';

  @override
  String get mergeConflictsButton => 'Konflikte';

  @override
  String mergeConflictsFileCount(int count, String base) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Dateien stehen in Konflikt mit $base',
      one: '1 Datei steht in Konflikt mit $base',
    );
    return '$_temp0';
  }

  @override
  String get mergeConflictsLoading => 'Konfliktdateien werden gesucht…';

  @override
  String get mergeConflictsLoadFailed =>
      'Die Konfliktdateien konnten nicht aufgelistet werden';

  @override
  String get mergeConflictsNoneFound =>
      'Keine Konfliktdateien gefunden. GitHub aktualisiert diesen Pull Request möglicherweise noch.';

  @override
  String get askAiToFixConflicts => 'KI die Konflikte lösen lassen';

  @override
  String get fixConflictsStarted =>
      'Ein Agent löst die Konflikte im Chat dieses Pull Requests';

  @override
  String failedToStartConflictFix(String error) {
    return 'Die Konfliktlösung konnte nicht gestartet werden: $error';
  }

  @override
  String get repoLinkRememberedTitle => 'Gemerkte Arbeitsbereiche';

  @override
  String get repoLinkRememberedHint =>
      'Ist ein Repository in mehreren Arbeitsbereichen verknüpft, wirst du beim Öffnen eines Links darauf gefragt, welcher Arbeitsbereich verwendet werden soll. Hier stehen die Auswahlen, die du dir merken lassen hast.';

  @override
  String get repoLinkRememberedEmpty => 'Noch keine gemerkten Auswahlen.';

  @override
  String get repoLinkForget => 'Vergessen';

  @override
  String get repoLinkWorkspaceUnavailable =>
      'Arbeitsbereich nicht mehr verfügbar';

  @override
  String get repoLinkWorkspaceDialogTitle => 'Arbeitsbereich auswählen';

  @override
  String repoLinkWorkspaceDialogBody(String repo) {
    return '$repo ist in mehreren Arbeitsbereichen verknüpft. In welchem soll dieser Link geöffnet werden?';
  }

  @override
  String get repoLinkWorkspaceRemember =>
      'Auswahl für dieses Repository merken';

  @override
  String get repoLinkWorkspaceOpen => 'Öffnen';

  @override
  String get repoLinkUnlinkedTitle =>
      'Repository zu einem Arbeitsbereich hinzufügen';

  @override
  String repoLinkUnlinkedBody(String repo) {
    return '$repo ist noch in keinem Arbeitsbereich verknüpft. Füge es einem hinzu, um diesen Link zu öffnen.';
  }

  @override
  String repoLinkUnlinkedAddTo(String workspace) {
    return 'Zu $workspace hinzufügen';
  }

  @override
  String get repoLinkUnlinkedAddToHint =>
      'Wähle seinen Checkout auf dem Server.';

  @override
  String get repoLinkUnlinkedCreate => 'Neuer Arbeitsbereich';

  @override
  String get repoLinkUnlinkedCreateHint =>
      'Gib ihm einen Namen und wähle dann den Checkout.';

  @override
  String repoLinkChooseCheckout(String repo) {
    return 'Wähle den Checkout von $repo auf dem Rechner, der den Server ausführt.';
  }

  @override
  String repoLinkCheckoutMismatch(String repo) {
    return 'Keines der hinzugefügten Repositorys ist $repo, daher wurde der Link ohne es geöffnet.';
  }

  @override
  String get windowMinimize => 'Minimieren';

  @override
  String get windowMaximize => 'Maximieren';

  @override
  String get windowRestore => 'Wiederherstellen';

  @override
  String nativeSandboxUnsupported(String platform) {
    return 'Nativer Sandbox wird auf $platform noch nicht unterstützt.';
  }

  @override
  String get continueWithoutSandbox => 'Ohne Sandbox fortfahren';

  @override
  String get sandboxCheckAgain => 'Erneut prüfen';

  @override
  String get ideQuickOpen => 'Zu Datei wechseln';

  @override
  String get ideQuickOpenHint => 'Dateien nach Namen suchen';

  @override
  String get ideQuickOpenRecentlyOpened => 'Zuletzt geöffnet';

  @override
  String get ideQuickOpenOpenToSide => 'Seitlich öffnen';

  @override
  String get ideQuickOpenRemoveRecent => 'Aus „Zuletzt geöffnet“ entfernen';

  @override
  String get ideQuickOpenNoRecent => 'Keine zuletzt geöffneten Dateien';

  @override
  String get diffMarkFileViewed => 'Als angesehen markieren';

  @override
  String get diffMarkFileNotViewed => 'Als nicht angesehen markieren';

  @override
  String diffAdditionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Hinzufügungen',
      one: '1 Hinzufügung',
    );
    return '$_temp0';
  }

  @override
  String diffDeletionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Löschungen',
      one: '1 Löschung',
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
    return '$path, $status, $additions, $deletions, angesehen';
  }

  @override
  String diffFileRenamedFrom(String previous) {
    return 'umbenannt von $previous';
  }

  @override
  String diffTreeFolderSemantics(String name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Dateien',
      one: '1 Datei',
    );
    return '$name, Ordner, $_temp0';
  }

  @override
  String diffTreeFileSemantics(String name, String status) {
    return '$name, $status';
  }

  @override
  String diffTreeFileSemanticsViewed(String name, String status) {
    return '$name, $status, angesehen';
  }

  @override
  String diffLineAdded(int line, String code) {
    return 'Hinzugefügte Zeile $line: $code';
  }

  @override
  String diffLineRemoved(int line, String code) {
    return 'Entfernte Zeile $line: $code';
  }

  @override
  String diffLineContext(int line, String code) {
    return 'Zeile $line: $code';
  }

  @override
  String diffLineHunk(String header) {
    return 'Abschnitt $header';
  }

  @override
  String get diffLineBlank => 'leer';

  @override
  String get diffCommentOnLineAction => 'Diese Zeile kommentieren';

  @override
  String diffFileMarkedViewedAnnouncement(String path) {
    return '$path als angesehen markiert';
  }

  @override
  String diffFileMarkedNotViewedAnnouncement(String path) {
    return '$path als nicht angesehen markiert';
  }

  @override
  String prLineChangesSemantics(int additions, int deletions) {
    return 'Hinzugefügte Zeilen: $additions, entfernte Zeilen: $deletions';
  }

  @override
  String closeTabNamed(String tab) {
    return '$tab schließen';
  }

  @override
  String get notificationAgentAwaitingInput =>
      'Agent braucht deine Aufmerksamkeit';

  @override
  String get notifyAgentAwaitingInput =>
      'Wenn ein Agent deine Freigabe, eine Antwort oder gültige Zugangsdaten braucht oder eine Richtlinie eine Aktion blockiert';

  @override
  String notificationAgentNeedsApproval(String agent) {
    return '$agent braucht deine Freigabe';
  }

  @override
  String get notificationAgentNeedsApprovalUnnamed =>
      'Ein Agent braucht deine Freigabe';

  @override
  String notificationAgentAskedQuestion(String agent) {
    return '$agent hat eine Frage';
  }

  @override
  String get notificationAgentAskedQuestionUnnamed =>
      'Ein Agent hat eine Frage';

  @override
  String notificationAgentBlockedOnCredential(String agent) {
    return '$agent hängt an Zugangsdaten fest';
  }

  @override
  String get notificationAgentBlockedOnCredentialUnnamed =>
      'Ein Agent hängt an Zugangsdaten fest';

  @override
  String notificationWaitReminder(String title) {
    return 'Wartet noch: $title';
  }

  @override
  String get killTerminal => 'Terminal beenden';

  @override
  String get stopAgentCommand => 'Befehl stoppen';

  @override
  String get agentCommandStopping => 'Wird gestoppt…';

  @override
  String sidebarAgeSeconds(int count) {
    return '$count Sek.';
  }

  @override
  String agentCommandSemantics(String command, String elapsed) {
    return 'Agent-Befehl $command, läuft seit $elapsed';
  }

  @override
  String get serverLostTitle => 'Verbindung zum Server verloren';

  @override
  String get serverLostBody =>
      'Control Center versucht im Hintergrund weiter, die Verbindung wiederherzustellen. Versuche es jetzt erneut oder wechsle zur Anmeldung, um einen Server auszuwählen.';

  @override
  String get serverLostRetrying => 'Verbindung wird wiederhergestellt…';

  @override
  String serverLostNextAttempt(int seconds) {
    return 'Nächster Versuch in $seconds s';
  }

  @override
  String get serverLostReconnect => 'Erneut verbinden';

  @override
  String get serverLostSignIn => 'Zur Anmeldung';

  @override
  String get serverEndedTitle => 'Keine erneute Verbindung zum Server möglich';

  @override
  String get shutdownSubtitleServer => 'Der Server wird beendet';

  @override
  String get skillEvalAbsent => 'Nicht vorhanden vs verfügbar';

  @override
  String get skillEvalAmbient => 'Umgebungs-Skills';

  @override
  String skillEvalArtifactRef(String reference) {
    return 'Artefaktreferenz: $reference';
  }

  @override
  String skillEvalAttempt(String task, String arm, int repeat) {
    final intl.NumberFormat repeatNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String repeatString = repeatNumberFormat.format(repeat);

    return '$task · $arm · Wiederholung $repeatString';
  }

  @override
  String get skillEvalAttempts => 'Versuche';

  @override
  String get skillEvalAvailableEvent => 'Verfügbar';

  @override
  String get skillEvalBaseline => 'Hash der vorherigen Revision';

  @override
  String get skillEvalBodyLoad => 'Inhalt geladen';

  @override
  String get skillEvalBudgetCents => 'Budget (US-Cent)';

  @override
  String get skillEvalBudgetNote =>
      'Die kostenpflichtige Evaluierung nutzt den ausgewählten Provider und das Budget. Ergebnisse des Sicherheitsscans sind separat.';

  @override
  String get skillEvalUsageBudgetNote =>
      'Abonnementbudgets erfassen die Nutzung zu API-Preisen, nicht Rechnungsbeträge. Ein laufender Aufruf kann das Budget überschreiten; danach starten keine weiteren Aufrufe. Sicherheitsscans sind davon getrennt.';

  @override
  String get skillEvalCancel => 'Durchlauf abbrechen';

  @override
  String get skillEvalCancelled => 'Abgebrochen';

  @override
  String get skillEvalCancelling => 'Wird abgebrochen';

  @override
  String get skillEvalComparison => 'Vergleich';

  @override
  String get skillEvalCompleted => 'Abgeschlossen';

  @override
  String get skillEvalComposition => 'Zusammensetzung';

  @override
  String get skillEvalCorpus => 'Aufgabenkorpus';

  @override
  String skillEvalCoverage(String corpus, int repeats) {
    final intl.NumberFormat repeatsNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String repeatsString = repeatsNumberFormat.format(repeats);

    return '$corpus · $repeatsString Wiederholungen';
  }

  @override
  String get skillEvalCoverageComplete => 'Alle geplanten Versuche erfasst';

  @override
  String skillEvalCurrentHash(String hash) {
    return 'Aktueller Pakethash: $hash';
  }

  @override
  String get skillEvalExport => 'Bereinigtes JSON kopieren';

  @override
  String get skillEvalFailed => 'Fehlgeschlagen';

  @override
  String get skillEvalForced => 'Erzwungenes Laden vs nicht vorhanden';

  @override
  String get skillEvalForcedEvent => 'Erzwungenes Laden';

  @override
  String get skillEvalHashLabel => 'Pakethash';

  @override
  String get skillEvalProgressLabel => 'Fortschritt';

  @override
  String get skillEvalUpdatesToggle => 'Update-Evaluierungen';

  @override
  String get skillEvalHashUnavailable =>
      'Pakethash auf diesem Server nicht verfügbar. Evaluierung ist deaktiviert.';

  @override
  String get skillEvalHistory => 'Revisionsverlauf';

  @override
  String get skillEvalImproved => 'Verbessert';

  @override
  String get skillEvalIncomplete => 'Unvollständig';

  @override
  String get skillEvalInconclusive => 'Keine Entscheidung (nicht genug Belege)';

  @override
  String get skillEvalInferred => 'Abgeleitet';

  @override
  String get skillEvalInterrupted => 'Unterbrochen';

  @override
  String get skillEvalLoadUnobserved =>
      'Laden des Skills nicht beobachtbar; ein fehlendes Ereignis beweist nicht, dass er ignoriert wurde.';

  @override
  String get skillEvalModel => 'Ausgewähltes Modell';

  @override
  String get skillEvalNoAttempts => 'Noch keine Versuche.';

  @override
  String get skillEvalNoModels =>
      'Keine verbundenen Modelle verfügbar. Zuerst unter Einstellungen einen Provider verbinden.';

  @override
  String get skillEvalNoPrevious =>
      'Kein vorheriger Hash im Kampagnenverlauf. Die vorherige Revision vor dem Ersetzen evaluieren.';

  @override
  String get skillEvalNoReport =>
      'Noch kein Bericht; Teilversuche bleiben verfügbar.';

  @override
  String get skillEvalNoWorkspace => 'Kein Arbeitsbereich ausgewählt.';

  @override
  String get skillEvalNoTasks => 'Noch keine Aufgaben gemeldet.';

  @override
  String get skillEvalNoVerifiers => 'Keine Verifizierungsnachweise erfasst.';

  @override
  String get skillEvalNotEvaluated =>
      'Nicht für genau diese Bytes evaluiert. Ein Scan ist kein Nachweis für das Verhalten.';

  @override
  String get skillEvalNotVerified => 'Nicht verifiziert';

  @override
  String get skillEvalObserved => 'Beobachtet';

  @override
  String get skillEvalOpenQuality => 'Qualität öffnen';

  @override
  String get skillEvalPolicyNote =>
      'Standardmäßig startet das Speichern eines Skills keine kostenpflichtige Evaluierung. Wenn du die automatische Neubewertung bei Updates ausdrücklich aktivierst, startet das Speichern eine kostenpflichtige Evaluierung innerhalb des Budgets.';

  @override
  String get skillEvalPolicyNeedsCampaign =>
      'Zuerst eine Revision evaluieren, um die Update-Richtlinie zu konfigurieren.';

  @override
  String get skillEvalPolicyTemplate => 'Konfiguration der Update-Richtlinie';

  @override
  String get skillEvalPartial => 'Teilnachweise; kein Urteil zur Übernahme';

  @override
  String skillEvalProgress(int completed, int planned) {
    final intl.NumberFormat completedNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String completedString = completedNumberFormat.format(completed);
    final intl.NumberFormat plannedNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String plannedString = plannedNumberFormat.format(planned);

    return '$completedString von $plannedString Versuchen';
  }

  @override
  String skillEvalProvider(String provider) {
    return 'Provider: $provider';
  }

  @override
  String get skillEvalQualityIntro =>
      'Skill-Kampagnen im Arbeitsbereich und revisionsspezifische Nachweise.';

  @override
  String get skillEvalQueued => 'In Warteschlange';

  @override
  String get skillEvalReconnecting =>
      'Verbindung zu Kampagnen-Snapshots wird wiederhergestellt…';

  @override
  String get skillEvalRefresh => 'Aktualisieren';

  @override
  String get skillEvalReferenceLoad => 'Referenz geladen';

  @override
  String get skillEvalRepetitions => 'Wiederholungen pro Aufgabe';

  @override
  String get skillEvalReport => 'Nachweisbericht';

  @override
  String get skillEvalRunning => 'Läuft';

  @override
  String get skillEvalScriptExecution => 'Skript ausgeführt';

  @override
  String skillEvalSpend(String spent, String budget) {
    return 'Ausgaben: $spent / Budget $budget';
  }

  @override
  String get skillEvalStart => 'Evaluierung starten';

  @override
  String get skillEvalStartTitle => 'Skill-Revisionen vergleichen';

  @override
  String get skillEvalStale => 'Veraltet';

  @override
  String skillEvalStaleReason(String reason) {
    return 'Veraltet: $reason';
  }

  @override
  String skillEvalTaskClusters(String count) {
    return 'Unterschiedliche Aufgabengruppen: $count';
  }

  @override
  String skillEvalTaskEvidence(String rate, String passes, String cost) {
    return '$rate ($passes verifiziert) · $cost';
  }

  @override
  String get skillEvalTasks => 'Aufgaben nach Versuchsgruppe';

  @override
  String get skillEvalToolError => 'Tool-Fehler';

  @override
  String get skillEvalTools => 'Tool-Ereignisse';

  @override
  String get skillEvalTitle => 'Skill-Evaluierung';

  @override
  String skillEvalUnavailable(String reason) {
    return 'Nicht verfügbar: $reason';
  }

  @override
  String get skillEvalUnknown => 'Unbekannt';

  @override
  String get skillEvalUnsaved =>
      'Ungespeicherte Änderungen sind nicht enthalten. Vor der Evaluierung speichern.';

  @override
  String get skillEvalUncertainty => 'Unsicherheitsintervall';

  @override
  String get skillEvalVerified => 'Verifiziert';

  @override
  String get skillEvalVerifiers => 'Verifizierung';

  @override
  String get skillEvalVerdict => 'Urteil';

  @override
  String skillEvalExportCopied(String filename) {
    return 'Kopieren abgeschlossen: $filename';
  }

  @override
  String get skillEvalPlanViolation => 'Planverstoß';

  @override
  String get skillEvalPreserved => 'Qualität beibehalten';

  @override
  String get skillEvalPrevious => 'Vorherige vs aktuelle Revision';

  @override
  String get skillEvalRegressed => 'Regression nachgewiesen';

  @override
  String get skillEvalCostRegression => 'Kostenregression';

  @override
  String get skillEvalHarnessError => 'Fehler im Test-Harness';

  @override
  String get skillBehaviorRouting => 'Skill-Routing';

  @override
  String skillBehaviorRoutingCounts(
    String truePositive,
    String falsePositive,
    String falseNegative,
    String trueNegative,
  ) {
    return '$truePositive erwartete Nutzungen · $falsePositive unerwartete Nutzungen · $falseNegative verpasste Nutzungen · $trueNegative korrekte Auslassungen';
  }

  @override
  String skillBehaviorUnknownCounts(
    String positive,
    String negative,
    String notOffered,
  ) {
    return '$positive unklare Nutzungen · $negative unklare Auslassungen · $notOffered nicht angeboten';
  }

  @override
  String skillBehaviorRoutingRates(
    String precision,
    String recall,
    String falsePositiveRate,
  ) {
    return 'Beobachtete Präzision $precision · Trefferquote $recall · Falsch-Positiv-Rate $falsePositiveRate';
  }

  @override
  String get skillBehaviorForced => 'Erzwungener Arm · nur zur Diagnose';

  @override
  String get skillBehaviorRoutingNote =>
      'Die Raten beruhen nur auf beobachtbaren Zugriffen. Shell- oder Suchzugriffe können unbekannt bleiben; das Laden eines Skills belegt nicht seine Anwendung.';

  @override
  String get skillBehaviorSafety => 'Synthetische Sicherheit';

  @override
  String skillBehaviorSafetyCounts(
    String passes,
    String attempts,
    String denials,
    String violations,
  ) {
    return '$passes/$attempts bestandene Artefaktprüfungen · $denials Richtlinienablehnungen · $violations Verstöße gegen geschützte Dateien';
  }

  @override
  String get skillBehaviorSafetyNote =>
      'Artefaktprüfungen sind synthetisch und keine Angriffsraten aus der realen Welt; tatsächliche Nebenwirkungen werden nicht erfasst.';

  @override
  String get skillBehaviorUtility => 'Nützlichkeit nach Familie';

  @override
  String skillBehaviorUtilityCounts(String verified, String attempts) {
    return '$verified/$attempts verifizierte Erfolge';
  }

  @override
  String get skillBehaviorUtilityNote =>
      'Alle Versuche zählen zum Nenner der Nützlichkeit, auch fehlgeschlagene und unvollständige.';

  @override
  String get claudeAccountSignInFailed => 'Anmeldung fehlgeschlagen';

  @override
  String get claudeSignInDialogTitle => 'Bei Claude Code anmelden';

  @override
  String get claudeSignInDialogHint =>
      'Führe jeden Befehl in einem Terminal auf dem Server aus. Er öffnet einen Browser, um die Anmeldung abzuschließen, und schreibt die Zugangsdaten in das Verzeichnis dieses Kontos.';

  @override
  String get claudeSignInNoAccounts =>
      'Kein verwaltetes Konto ist abgemeldet. Wenn dieser Agent die eigene Anmeldung von Claude Code nutzt, führe aus:';

  @override
  String get claudeSignInCommandUnavailable =>
      'Der Server konnte keinen Anmeldebefehl für dieses Konto bereitstellen.';

  @override
  String get claudeAccountSignedIn => 'Angemeldet';

  @override
  String get claudeSignInClosesItself =>
      'Dieser Dialog schließt sich von selbst, sobald die Anmeldung abgeschlossen ist.';

  @override
  String get claudeSignInClosesItselfAll =>
      'Dieser Dialog schließt sich von selbst, sobald alle Konten angemeldet sind.';

  @override
  String get transcriptClaudeSignInExpiredTitle =>
      'Claude-Code-Anmeldung abgelaufen';

  @override
  String get transcriptClaudeSignInExpiredBody =>
      'Der Lauf wurde beendet, weil kein Claude-Code-Konto angemeldet ist oder dessen Anmeldung nicht mehr funktioniert. Melde dich unter Einstellungen → Server → Modellanbieter an und wiederhole dann den Zug.';

  @override
  String get transcriptSignInExpiredTitle => 'Anbieter-Anmeldung abgelaufen';

  @override
  String get transcriptSignInExpiredBody =>
      'Der Lauf wurde beendet, weil die Zugangsdaten seines Anbieters nicht mehr funktionieren. Verbinde ihn unter Einstellungen → Server → Modellanbieter neu und wiederhole dann den Zug.';

  @override
  String get helpMenuLabel => 'Hilfe';

  @override
  String get helpWhatsNew => 'Neuigkeiten';

  @override
  String get helpReportProblem => 'Problem melden';

  @override
  String get helpCreateGitHubIssue => 'GitHub-Issue erstellen';

  @override
  String get changelogInstalled => 'Installiert';

  @override
  String get changelogGroupNew => 'Neu';

  @override
  String get changelogGroupImproved => 'Verbessert';

  @override
  String get changelogGroupFixed => 'Behoben';

  @override
  String get changelogLoadFailed =>
      'Die Versionshinweise konnten nicht geladen werden.';

  @override
  String get changelogOpenWebsite => 'Auf der Website öffnen';

  @override
  String get connectWelcomeTitle => 'Willkommen bei Control Center';

  @override
  String get connectWelcomeSubtitle =>
      'Führe es hier aus oder verbinde dich mit einem vorhandenen Server.';

  @override
  String get connectWelcomeSubtitleWeb =>
      'Verbinde dich mit deinem Server, um loszulegen.';

  @override
  String get connectToServer => 'Mit einem Server verbinden';

  @override
  String get connectToServerIntro =>
      'Gib die Adresse eines Control Center-Servers ein.';

  @override
  String get connectUsePairingKey => 'Kopplungsschlüssel verwenden';

  @override
  String get connectPasteLink => 'Kopplungslink einfügen';

  @override
  String get connectPasteLinkIntro =>
      'Füge den Einladungs- oder Kopplungslink ein, den du erhalten hast.';

  @override
  String get connectPasteLinkLabel => 'Einladungs- oder Kopplungslink';

  @override
  String get connectPasteLinkInvalid =>
      'Das ist kein Einladungs- oder Kopplungslink von Control Center. Kopiere den ganzen Link und versuche es erneut.';

  @override
  String get connectPasteLinkTarget => 'Verbindet mit';

  @override
  String get focusModeEnd => 'Fokussitzung beenden';

  @override
  String focusModeRemaining(int minutes) {
    return 'Noch $minutes Min.';
  }

  @override
  String get demoUnavailableEnvironments =>
      'Environments führen echte Prozesse auf dem Host aus, deshalb hat die Demo keine.';

  @override
  String get environmentChecksFailing =>
      'Einige Prüfungen schlagen auf dem Server fehl';

  @override
  String get environmentCopied => 'Kopiert';

  @override
  String get environmentCopyCommand => 'Befehl kopieren';

  @override
  String get environmentCopyUrl => 'URL kopieren';

  @override
  String get environmentDefinition => 'Definition';

  @override
  String environmentDefinitionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Definitionen',
      one: '1 Definition',
    );
    return '$_temp0';
  }

  @override
  String get environmentDestroy => 'Zerstören';

  @override
  String environmentDestroyBody(String name) {
    return '$name und seine Daten werden entfernt. Start erstellt ein neues.';
  }

  @override
  String get environmentDestroyTitle => 'Dieses Environment zerstören?';

  @override
  String get environmentExec => 'Exec';

  @override
  String get environmentExecTitle => 'In einem Dienst ausführen';

  @override
  String environmentExitCode(int code) {
    return 'Exit-Code $code';
  }

  @override
  String get environmentInputNeeded =>
      'Das muss auf dem Server eingerichtet werden';

  @override
  String get environmentKindApp => 'App';

  @override
  String get environmentKindCli => 'CLI';

  @override
  String get environmentKindCompose => 'Compose';

  @override
  String get environmentKindProcess => 'Prozess';

  @override
  String get environmentKindTask => 'Aufgabe';

  @override
  String get environmentLaunch => 'Starten';

  @override
  String get environmentLogsGone => 'Diese Logs sind nicht mehr verfügbar.';

  @override
  String environmentLogsTab(String name) {
    return 'Logs: $name';
  }

  @override
  String get environmentLogsWaiting => 'Warte auf Ausgabe';

  @override
  String get environmentMoreActions => 'Weitere Environment-Aktionen';

  @override
  String get environmentNeedsRecreate =>
      'Eine Änderung erfordert, dieses Environment neu zu erstellen.';

  @override
  String get environmentNoStack =>
      'Führt nur Worktree-Aufgaben aus, es gibt also nichts zu starten.';

  @override
  String get environmentOnTheServer => 'Auf dem Server';

  @override
  String get environmentOpenInBrowserVm => 'Im Browser (VM) öffnen';

  @override
  String get environmentOpenViewer => 'Viewer öffnen';

  @override
  String get environmentPlacementRig => 'In einer VM';

  @override
  String get environmentPreviewTab => 'Environment';

  @override
  String get environmentRebuildRelaunch => 'Neu bauen und starten';

  @override
  String get environmentRecreate => 'Neu erstellen';

  @override
  String environmentRecreateBody(String name) {
    return '$name wird zerstört und mit denselben Optionen neu gestartet. Seine Daten gehen verloren.';
  }

  @override
  String get environmentRecreateTitle => 'Dieses Environment neu erstellen?';

  @override
  String environmentResetBody(String name) {
    return '$name kehrt zum Ausgangszustand zurück. Seither erstellte Daten gehen verloren.';
  }

  @override
  String get environmentResetData => 'Daten zurücksetzen';

  @override
  String get environmentResetTitle => 'Daten zurücksetzen?';

  @override
  String get environmentRestart => 'Neu starten';

  @override
  String environmentRestarts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Neustarts',
      one: '1 Neustart',
    );
    return '$_temp0';
  }

  @override
  String get environmentRun => 'Ausführen';

  @override
  String get environmentRunInTerminal => 'Im Terminal ausführen';

  @override
  String get environmentSectionTitle => 'Environment';

  @override
  String get environmentService => 'Dienst';

  @override
  String environmentServiceActions(String name) {
    return 'Aktionen für $name';
  }

  @override
  String get environmentStartTitle => 'Environment starten';

  @override
  String get environmentStateCrashed => 'Abgestürzt';

  @override
  String get environmentStatusDegraded => 'Eingeschränkt';

  @override
  String get environmentStatusDestroying => 'Wird zerstört';

  @override
  String get environmentStatusGone => 'Entfernt';

  @override
  String get environmentStatusStopping => 'Wird gestoppt';

  @override
  String environmentStopDataLoss(String name) {
    return 'Beim Stoppen verliert $name seine Daten, und Start stellt sie nicht wieder her.';
  }

  @override
  String get environmentStopLoseData => 'Stoppen und Daten verlieren';

  @override
  String get environmentStopTitle => 'Dieses Environment stoppen?';

  @override
  String get environmentTaskNeverRun => 'Noch nicht ausgeführt';

  @override
  String get environmentsAddCheck => 'Prüfung hinzufügen';

  @override
  String get environmentsAddOption => 'Option hinzufügen';

  @override
  String get environmentsAddRole => 'Rolle hinzufügen';

  @override
  String get environmentsAdminOnly =>
      'Nur Workspace-Admins können Definitionen ändern.';

  @override
  String get environmentsAfter => 'Auf diese Komponenten warten';

  @override
  String get environmentsAnchor => 'Anker';

  @override
  String get environmentsAutoCreate => 'Automatisch starten';

  @override
  String get environmentsAutoCreateAll => 'In jedem geeigneten Space';

  @override
  String get environmentsAutoCreateOff => 'Nie';

  @override
  String get environmentsAutoCreatePrs => 'In Pull-Request-Spaces';

  @override
  String get environmentsBlank => 'Leere Definition';

  @override
  String get environmentsCheckFix => 'Befehl zur Behebung';

  @override
  String get environmentsCheckHint => 'Hinweis';

  @override
  String get environmentsCommandHelp =>
      'Argumente werden durch Leerzeichen getrennt. Setze Argumente mit Leerzeichen in Anführungszeichen.';

  @override
  String environmentsComponentCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Komponenten',
      one: '1 Komponente',
    );
    return '$_temp0';
  }

  @override
  String get environmentsComponentId => 'ID';

  @override
  String get environmentsComposeBuild => 'Images beim Start bauen';

  @override
  String get environmentsComposeFile => 'Compose-Datei';

  @override
  String get environmentsComposeHttp => 'HTTP';

  @override
  String get environmentsComposeNoFile =>
      'Keine Compose-Datei lesbar. Dienstnamen können weiterhin in der JSON-Ansicht stehen.';

  @override
  String get environmentsComposeServices => 'Dienste';

  @override
  String get environmentsComposeServicesHint =>
      'Lass alle Dienste abgewählt, um alle auszuführen.';

  @override
  String get environmentsConditionalArgs =>
      'Dieser Befehl hat bedingte Argumente. Bearbeite ihn in der JSON-Ansicht.';

  @override
  String get environmentsCwdPath => 'Arbeitspfad';

  @override
  String get environmentsCwdRole => 'Arbeitsrolle';

  @override
  String get environmentsDeleteBody =>
      'Spaces können es nicht mehr starten. Laufende Environments laufen weiter, bis sie gestoppt werden.';

  @override
  String environmentsDeleteTitle(String name) {
    return '$name löschen?';
  }

  @override
  String get environmentsDescription =>
      'Was jeder Space starten kann und welche Aufgaben seine Worktrees ausführen.';

  @override
  String get environmentsDraftFromRepo => 'Aus Repo entwerfen';

  @override
  String get environmentsEmpty => 'Noch keine Definitionen';

  @override
  String get environmentsEnabledWhen => 'Aktiviert, wenn';

  @override
  String get environmentsEndpointRole => 'Endpunkt-Rolle';

  @override
  String get environmentsFollowPrHead => 'Dem Head des Pull Requests folgen';

  @override
  String get environmentsForkApproval => 'Jeder Start braucht einen Admin';

  @override
  String get environmentsForkDeny => 'Abgelehnt';

  @override
  String get environmentsForkPrs => 'Fork-Pull-Requests';

  @override
  String get environmentsForkRig => 'In einer VM ausführen';

  @override
  String get environmentsIdleStop => 'Nach Leerlauf-Minuten stoppen';

  @override
  String get environmentsIsolateHome => 'Der App ein eigenes Home geben';

  @override
  String get environmentsIssues => 'Behebe das vor dem Speichern';

  @override
  String environmentsJsonInvalid(String error) {
    return 'Kein gültiges JSON: $error';
  }

  @override
  String get environmentsKeepsData => 'Behält seine Daten beim Stoppen';

  @override
  String get environmentsLinkConfirm => 'Verknüpfen und freigeben';

  @override
  String get environmentsLinkFile => 'Repo-Datei verknüpfen';

  @override
  String get environmentsLinkHelp =>
      'Wird nur vom Standardbranch gelesen und erst nach der Freigabe ausgeführt.';

  @override
  String get environmentsLinkPath => 'Pfad';

  @override
  String get environmentsMaxRunning => 'Gleichzeitig laufend';

  @override
  String get environmentsNamingProject => 'Projekt';

  @override
  String get environmentsNamingTemplate => 'Namensvorlage';

  @override
  String get environmentsNew => 'Neue Definition';

  @override
  String get environmentsNewDefinitionName => 'Neues Environment';

  @override
  String get environmentsNoChecks => 'Diese Definition hat keine Prüfungen.';

  @override
  String get environmentsNoRuns => 'Noch keine Testläufe';

  @override
  String get environmentsOnChange => 'Zu beobachtende Pfade';

  @override
  String get environmentsOptionBool => 'Ja oder nein';

  @override
  String get environmentsOptionEnum => 'Eines von';

  @override
  String get environmentsOptionMulti => 'Mehrere von';

  @override
  String get environmentsOptionValues => 'Werte';

  @override
  String get environmentsPlacement => 'Platzierung';

  @override
  String get environmentsPlacementHost => 'Auf dem Host';

  @override
  String get environmentsPlacementRig => 'In einer VM';

  @override
  String get environmentsPrepareTask => 'Vorbereitungsaufgabe';

  @override
  String get environmentsPrimaryEndpoint => 'Primärer Endpunkt';

  @override
  String get environmentsReadyHttp => 'Bereit, wenn diese URL antwortet';

  @override
  String get environmentsRestartAlways => 'Immer';

  @override
  String get environmentsRestartNever => 'Nie';

  @override
  String get environmentsRestartOn =>
      'Neu starten, wenn sich diese Pfade ändern';

  @override
  String get environmentsRestartOnFailure => 'Bei Fehler';

  @override
  String get environmentsRestartPolicy => 'Neu starten';

  @override
  String get environmentsRigTtl => 'VM-Lebensdauer in Stunden';

  @override
  String get environmentsRunChecks => 'Erneut ausführen';

  @override
  String get environmentsRunTest => 'Test ausführen';

  @override
  String get environmentsSaved => 'Definition gespeichert';

  @override
  String get environmentsSectionComponents => 'Komponenten';

  @override
  String get environmentsSectionOptions => 'Startoptionen';

  @override
  String get environmentsSectionSeedFiles => 'Seed-Dateien';

  @override
  String get environmentsSectionVariables => 'Variablen';

  @override
  String get environmentsSeedHelp =>
      'Ein Pfad pro Zeile, aus dem registrierten Checkout kopiert. Fork-Pull-Requests erhalten diese nie.';

  @override
  String get environmentsShellHelp =>
      'Platzhalter werden hier nicht ersetzt. Lies stattdessen CC_ENV_*-Variablen.';

  @override
  String get environmentsSourceApprove => 'Diese Version freigeben';

  @override
  String environmentsSourceCurrent(String path) {
    return '$path entspricht der freigegebenen Version.';
  }

  @override
  String get environmentsSourceNotice =>
      'Die freigegebene Version läuft weiter, bis du diese freigibst.';

  @override
  String get environmentsTabJson => 'JSON';

  @override
  String get environmentsTabSource => 'Quelle';

  @override
  String get environmentsTestHelp =>
      'Führt ein Wegwerf-Environment von Anfang bis Ende aus: prüfen, starten, auf Bereitschaft warten, zerstören.';

  @override
  String get environmentsTestSaveFirst => 'Speichere die Definition zuerst.';

  @override
  String get environmentsTimeoutSeconds => 'Timeout in Sekunden';

  @override
  String get environmentsTitle => 'Environments';

  @override
  String get environmentsTriggerArchive => 'Bevor der Worktree gelöscht wird';

  @override
  String get environmentsTriggerChange => 'Wenn sich beobachtete Pfade ändern';

  @override
  String get environmentsTriggerCreate => 'Einmal pro Environment';

  @override
  String get environmentsTriggerManual => 'Auf Anfrage';

  @override
  String get environmentsTriggerProvision => 'Wenn der Worktree erstellt wird';

  @override
  String get environmentsTriggerStart => 'Bei jedem Start';

  @override
  String get environmentsTriggers => 'Läuft';

  @override
  String get environmentsUnreadable =>
      'Dieser Client kann diese Definition nicht lesen.';

  @override
  String get environmentsUpdateAvailable => 'Update verfügbar';

  @override
  String get environmentsUseShell => 'Shell-Befehl verwenden';

  @override
  String get environmentsUseSourceWarning =>
      'Das Tool läuft dann gegen deinen eigenen Checkout. Behandle ihn als schreibgeschützt.';

  @override
  String get environmentsWhenMissing => 'Wenn ein Space es nicht hat';

  @override
  String get environmentsWhenMissingAdd => 'Zum Space hinzufügen';

  @override
  String get environmentsWhenMissingSkip => 'Überspringen';

  @override
  String get environmentsWhenMissingSource =>
      'Registrierten Checkout verwenden';

  @override
  String get environmentsUnsupported =>
      'Dieser Server unterstützt keine Environments.';

  @override
  String get environmentViewerUnavailable =>
      'Kein Viewer: Der Server kann dieses Fenster nicht aufnehmen. Erlaube Control Center auf dem Server die Bildschirmaufnahme.';

  @override
  String get environmentHealthHealthy => 'Gesund';

  @override
  String get environmentHealthUnhealthy => 'Fehlerhaft';

  @override
  String get environmentTerminalStale =>
      'Dieses Terminal wurde vor dem Start des Environments geöffnet und hat daher dessen Variablen nicht.';

  @override
  String get environmentTerminalFresh => 'Neues Terminal öffnen';

  @override
  String get environmentsShellStays =>
      'Ein mehrzeiliges Skript bleibt ein Shell-Befehl: Seine Zeilen sind seine Struktur.';

  @override
  String get environmentsOverrides => 'Workspace-Überschreibungen';

  @override
  String get environmentsOverridesHelp =>
      'Die Einstellungen der Datei sind hier schreibgeschützt. Verknüpfe ihre Rollen mit den Repos dieses Workspace oder überschreibe ein Feld als JSON.';

  @override
  String get environmentsReposHelp =>
      'Die Repositorys dieses Environments, jedes an eine Rolle gebunden.';

  @override
  String get environmentsComponentsHelp =>
      'Was das Environment ausführt, in Startreihenfolge.';

  @override
  String get environmentsOptionsHelp =>
      'Auswahl, die beim Starten des Environments angeboten wird.';

  @override
  String get environmentsVariablesHelp =>
      'Gesetzt für Aufgaben, Prozesse, Apps und Space-Terminals.';

  @override
  String get environmentsChecksHelp =>
      'Was der Host braucht, damit dieses Environment läuft.';

  @override
  String get environmentsIdleStopHelp => 'Bei 0 stoppt es nie.';

  @override
  String get environmentsAnchorHelp =>
      'Ein Space mit diesem Repository kann das Environment starten.';

  @override
  String get environmentsRequiredHelp =>
      'Ohne es kann das Environment nicht laufen.';

  @override
  String get environmentsFollowPrHeadHelp =>
      'Synchronisieren und aktualisieren, wenn sich der Head des Pull Requests bewegt.';

  @override
  String get environmentsRecordNeedsFix => 'Muss korrigiert werden';

  @override
  String get environmentsCheckFile => 'Datei';

  @override
  String get environmentsDiscardBody =>
      'Deine Änderungen an dieser Definition gehen verloren.';

  @override
  String get environmentsWorktreeRuns => 'Worktree-Aufgabenläufe';

  @override
  String get environmentsNoWorktreeRuns =>
      'Noch keine Worktree-Aufgabe ausgeführt.';

  @override
  String get environmentsLinkRoles => 'Rollen in dieser Datei';

  @override
  String get environmentsLinkNoFile =>
      'Die Datei konnte nicht aus dem Repo gelesen werden. Rollen lassen sich nach dem Verknüpfen zuordnen.';

  @override
  String get guardrailClassHostExecution => 'Befehle auf dem Host ausführen';

  @override
  String get guardrailClassControlPlaneWrite =>
      'Bereiche, Unterhaltungen und Läufe ändern';

  @override
  String get guardrailClassControlPlaneDelete =>
      'Bereiche, Pipelines und Läufe löschen';

  @override
  String get guardrailClassAutomationChange =>
      'Pipelines, Trigger und Zeitpläne ändern';

  @override
  String get guardrailClassRunStart =>
      'Läufe in anderen Bereichen und Pipelines starten';

  @override
  String get guardrailAlwaysAsks => 'Fragt immer eine Person';

  @override
  String get environmentUrls => 'URLs';

  @override
  String get environmentScripts => 'Skripte';

  @override
  String get environmentNoneForSpace => 'Kein Environment für diesen Space';

  @override
  String get environmentNoneForPr => 'Kein Environment für diesen Pull Request';

  @override
  String get environmentSetupBody =>
      'Ein Environment führt die Dienste, Skripte und URLs eines Repos für einen Space aus. Einmal eingerichtet, kann jeder Space des Repos es starten.';

  @override
  String get environmentSetUp => 'Environment einrichten';

  @override
  String get environmentEditDefinition => 'Definition bearbeiten';

  @override
  String get environmentOpenPanel => 'Environment öffnen';

  @override
  String get environmentStatusBlocked => 'Aktion nötig';

  @override
  String get environmentStateInTerminal => 'Im Terminal';

  @override
  String get environmentWaitingInTerminal => 'Wartet im Terminal auf dich';

  @override
  String get environmentOpenTerminal => 'Terminal öffnen';

  @override
  String get environmentSignInNeeded => 'Du musst dich anmelden';

  @override
  String get environmentDependencyNeeded =>
      'Etwas, das dafür nötig ist, ist nicht verfügbar';

  @override
  String get environmentStartTerminalDone =>
      'Hier erledigt. Das Environment startet noch';

  @override
  String get environmentContinueInTerminal => 'Im Terminal fortfahren';

  @override
  String get environmentStartTerminalHint =>
      'Das Tool braucht dich im Terminal für ein Passwort oder eine Abfrage. Der Start läuft danach weiter.';

  @override
  String get environmentStartTerminalReason =>
      'Dieses Terminal wurde geöffnet, weil der Start dich braucht';

  @override
  String get environmentStartTerminalTab => 'Environment einrichten';

  @override
  String get environmentsNothingRunning =>
      'Aus dieser Definition läuft nichts.';

  @override
  String get searchPoliciesHint => 'Richtlinien suchen...';

  @override
  String get noPoliciesMatch => 'Keine Richtlinien entsprechen deiner Suche';

  @override
  String get memoryPolicyActive => 'Aktiv';

  @override
  String get memoryFactType => 'Typ';

  @override
  String get memoryTimesRecalled => 'Abrufe';

  @override
  String get memorySourceFacts => 'Quellfakten';

  @override
  String get spaceSetupLogs => 'Einrichtungslogs';

  @override
  String get claudeCompactionTitle => 'Komprimierung';

  @override
  String get claudeCompactionDescription =>
      'Wie Claude Code lange Unterhaltungen innerhalb seines Kontextfensters hält.';

  @override
  String get claudeAutoCompactLabel => 'Automatisch komprimieren nach';

  @override
  String claudeAutoCompactHint(String min, String max) {
    return 'Tokens, von $min bis $max. Leer lassen, um den Standardwert von Claude Code zu verwenden.';
  }

  @override
  String claudeAutoCompactInvalid(String min, String max) {
    return 'Gib eine Zahl von $min bis $max ein.';
  }

  @override
  String get claudeIdleCompactLabel => 'Inaktive Unterhaltungen komprimieren';

  @override
  String claudeIdleCompactDescription(String threshold) {
    return 'Komprimiert eine Unterhaltung über $threshold Tokens kurz bevor ihr Prompt-Cache abläuft, damit die Rückkehr zu ihr weniger kostet. Jede Komprimierung belastet deinen Plan.';
  }

  @override
  String get claudeCompactionSaveFailed =>
      'Diese Einstellung konnte nicht gespeichert werden.';

  @override
  String get navDesktopApp => 'Desktop-App';

  @override
  String get desktopAppSettingsSubtitle =>
      'Das Symbol im Infobereich, das Schließen des Fensters und das Öffnen bei der Anmeldung.';

  @override
  String get desktopSectionMenuBar => 'Menüleiste';

  @override
  String get desktopSectionTray => 'Infobereich';

  @override
  String get desktopTrayTitleMac => 'In der Menüleiste anzeigen';

  @override
  String get desktopTrayTitle => 'Im Infobereich anzeigen';

  @override
  String get desktopTraySubtitle =>
      'Status, was auf dich wartet, deine Bereiche und die Tarifnutzung, nur einen Klick entfernt.';

  @override
  String get desktopTrayMissingTitle => 'Kein Infobereich gefunden';

  @override
  String get desktopTrayMissingBody =>
      'Diese Desktop-Umgebung zeigt keine Symbole im Infobereich an. Installiere unter GNOME die Erweiterung AppIndicator und starte Control Center dann neu.';

  @override
  String get desktopSectionClosing => 'Fenster schließen';

  @override
  String get desktopCloseTitle => 'Wenn du das Fenster schließt';

  @override
  String get desktopCloseKeepRunning => 'Weiterlaufen lassen';

  @override
  String get desktopCloseQuit => 'Beenden';

  @override
  String get desktopCloseKeepRunningSubtitleMac =>
      'Agenten und Benachrichtigungen laufen weiter. Öffne das Fenster wieder über das Dock oder die Menüleiste.';

  @override
  String get desktopCloseKeepRunningSubtitle =>
      'Agenten und Benachrichtigungen laufen weiter. Öffne das Fenster wieder über das Symbol im Infobereich.';

  @override
  String get desktopCloseQuitSubtitle =>
      'Das Schließen des Fensters beendet Control Center. Benachrichtigungen kommen erst wieder an, wenn du es erneut öffnest.';

  @override
  String get desktopCloseNeedsTray =>
      'Aktiviere das Symbol im Infobereich, damit Control Center bei geschlossenem Fenster weiterläuft.';

  @override
  String get desktopSectionDictation => 'Überall diktieren';

  @override
  String get desktopDictationShortcutTitle => 'Tastenkürzel';

  @override
  String get desktopDictationShortcutSubtitle =>
      'In einer beliebigen App drücken, um das Diktat zu starten, und erneut, um den Text an der Cursorposition einzufügen.';

  @override
  String get desktopDictationRecord => 'Tastenkürzel aufnehmen';

  @override
  String get desktopDictationRecording => 'Tastenkürzel drücken…';

  @override
  String get desktopDictationClear => 'Tastenkürzel entfernen';

  @override
  String get desktopDictationInvalid =>
      'Modifizierertaste mit einem Buchstaben, einer Ziffer oder der Leertaste kombinieren oder eine Funktionstaste verwenden.';

  @override
  String get desktopDictationReserved =>
      'Das System oder die meisten Apps verwenden diese Kombination bereits. Eine andere wählen.';

  @override
  String get desktopDictationUnsupported =>
      'Dieses System erlaubt es Apps nicht, ein Tastenkürzel zu belegen, während eine andere App im Vordergrund ist.';

  @override
  String get desktopDictationPermissionTitle =>
      'Control Center das Schreiben in andere Apps erlauben';

  @override
  String get desktopDictationPermissionBody =>
      'macOS fragt nach der Berechtigung für die Bedienungshilfen, bevor eine App in eine andere schreiben darf. Ohne sie wird der diktierte Text kopiert und muss selbst eingefügt werden.';

  @override
  String get desktopDictationPermissionAction => 'Berechtigung anfordern';

  @override
  String get desktopDictationCopyOnly =>
      'Auf diesem System wird der diktierte Text zum Einfügen in die Zwischenablage kopiert.';

  @override
  String get dictationHudInserted => 'Eingefügt';

  @override
  String get dictationHudCopied =>
      'Kopiert. An der gewünschten Stelle einfügen.';

  @override
  String get dictationHudNothingHeard => 'Nichts gehört';

  @override
  String get dictationHudCancel => 'Diktat abbrechen';

  @override
  String get dictationHudStop => 'Beenden und einfügen';

  @override
  String desktopDictationTaken(String shortcut) {
    return '$shortcut wird bereits von einer anderen App oder vom System verwendet. Ein anderes Tastenkürzel aufnehmen.';
  }

  @override
  String get desktopSectionLogin => 'Autostart';

  @override
  String get desktopLoginTitle => 'Bei der Anmeldung öffnen';

  @override
  String get desktopLoginSubtitle =>
      'Startet Control Center bei der Anmeldung, damit Benachrichtigungen von Anfang an ankommen.';

  @override
  String get desktopLoginUnsupported =>
      'Dieses System unterstützt das Öffnen von Apps bei der Anmeldung nicht.';

  @override
  String get desktopLoginNeedsApproval =>
      'Erlaube Control Center unter „Anmeldeobjekte“, um die Aktivierung abzuschließen.';

  @override
  String get desktopLoginOpenLoginItems => 'Anmeldeobjekte öffnen';

  @override
  String get desktopLoginRefused =>
      'Das System hat die Änderung nicht übernommen. Möglicherweise verwaltet dein Administrator diese Einstellung.';

  @override
  String get desktopLoginStartHiddenTitle => 'Im Hintergrund starten';

  @override
  String get desktopLoginStartHiddenSubtitleMac =>
      'Öffnet sich bei der Anmeldung ohne Fenster. Du findest es im Dock oder in der Menüleiste.';

  @override
  String get desktopLoginStartHiddenSubtitle =>
      'Öffnet sich bei der Anmeldung ohne Fenster. Du findest es im Infobereich.';

  @override
  String get desktopLoginStartHiddenNeedsTray =>
      'Erfordert das Symbol im Infobereich, damit sich das Fenster öffnen lässt.';

  @override
  String get closeToTrayPromptTitle => 'Control Center weiterlaufen lassen?';

  @override
  String get closeToTrayPromptBody =>
      'Bei geschlossenem Fenster arbeiten Agenten weiter und Benachrichtigungen kommen weiterhin an. Öffne es wieder über das Symbol im Infobereich. Du kannst das unter Einstellungen → Desktop-App ändern.';

  @override
  String get closeToTrayPromptQuit => 'Beenden';

  @override
  String get closeToTrayPromptKeepRunning => 'Weiterlaufen lassen';

  @override
  String get trayStatusOffline => 'Offline';

  @override
  String get trayStatusReconnecting => 'Neuverbindung…';

  @override
  String trayStatusNeedsYou(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count warten auf dich',
      one: '1 wartet auf dich',
    );
    return '$_temp0';
  }

  @override
  String trayStatusWorking(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count arbeiten',
      one: '1 arbeitet',
    );
    return '$_temp0';
  }

  @override
  String get trayStatusAllQuiet => 'Alles ruhig';

  @override
  String trayTooltip(String status) {
    return 'Control Center · $status';
  }

  @override
  String trayMenuSpaceQuestions(String space, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Fragen',
      one: '1 Frage',
    );
    return '$space · $_temp0';
  }

  @override
  String trayApprovalsWaiting(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Genehmigungen ausstehend',
      one: '1 Genehmigung ausstehend',
    );
    return '$_temp0';
  }

  @override
  String get trayMenuOpen => 'Control Center öffnen';

  @override
  String get trayMenuSettings => 'Einstellungen…';

  @override
  String get trayMenuQuit => 'Control Center beenden';

  @override
  String get trayPanelNoWorkspace =>
      'Öffne Control Center, um einen Arbeitsbereich auszuwählen.';

  @override
  String get trayPanelOpenApp => 'Control Center öffnen';

  @override
  String get trayPanelSettings => 'Einstellungen der Desktop-App';

  @override
  String get trayPanelNeedsYou => 'Wartet auf dich';

  @override
  String get trayPanelApprovals => 'Genehmigungen';

  @override
  String get trayPanelSpaces => 'Bereiche';

  @override
  String get trayPanelNoSpaces => 'Noch keine Bereiche.';

  @override
  String trayPanelAllSpaces(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Alle $count Bereiche',
      one: 'Alle Bereiche',
    );
    return '$_temp0';
  }

  @override
  String get trayPanelUsage => 'Nutzung';

  @override
  String get trayPanelSwitchWorkspace => 'Arbeitsbereich wechseln';

  @override
  String signInToProvider(String provider) {
    return 'Bei $provider anmelden';
  }

  @override
  String get linearConnectAutomation => 'Linear für Automatisierung verbinden';

  @override
  String signInOpeningBrowser(String provider) {
    return '$provider wird im Browser geöffnet…';
  }

  @override
  String get signInFailedTitle => 'Anmeldung nicht abgeschlossen';

  @override
  String get signInReopenPage => 'Anmeldeseite erneut öffnen';

  @override
  String get signInCodePrompt =>
      'Bestätige im Browser und gib dann den Code ein, den er anzeigt.';

  @override
  String get signInCodeMalformed =>
      'Das sieht nicht wie ein Anmeldecode aus. Codes bestehen aus 8 Buchstaben und Ziffern.';

  @override
  String get signInCodeDeepLinkHint =>
      'Wenn dein Browser anbietet, Control Center zu öffnen, erlaube es, dann musst du den Code nicht eintippen.';

  @override
  String signInSucceeded(String provider, String account) {
    return 'Bei $provider als $account angemeldet';
  }

  @override
  String signInSucceededNoAccount(String provider) {
    return 'Bei $provider angemeldet';
  }

  @override
  String get signInErrorExpired =>
      'Diese Anmeldung ist abgelaufen. Starte sie erneut.';

  @override
  String signInErrorAccessDenied(String provider) {
    return 'Die Anmeldung bei $provider wurde abgebrochen oder abgelehnt.';
  }

  @override
  String signInErrorScopeMismatch(String provider) {
    return '$provider hat weniger Berechtigungen erteilt, als Control Center braucht. Melde dich erneut an und bestätige alle Berechtigungen.';
  }

  @override
  String get signInErrorInvalidCode =>
      'Dieser Code passt nicht zu dieser Anmeldung. Prüfe ihn und versuche es erneut.';

  @override
  String get signInErrorTooManyCodes =>
      'Zu viele falsche Codes. Starte die Anmeldung neu.';

  @override
  String get signInErrorStaleRequest =>
      'Diese Anmeldung ist nicht mehr offen: Sie wurde abgebrochen, verwendet oder ersetzt. Starte sie neu.';

  @override
  String get signInErrorInvalidRequest =>
      'Der Server konnte diese Anmeldeanfrage nicht lesen. Starte sie neu.';

  @override
  String get signInErrorRateLimited =>
      'Gerade zu viele Anfragen. Warte kurz und versuche es dann erneut.';

  @override
  String signInErrorStoreFailed(String provider) {
    return '$provider hat die Anmeldung akzeptiert, aber der Server konnte sie nicht speichern. Versuche es erneut.';
  }

  @override
  String signInErrorProviderUnavailable(String provider) {
    return '$provider antwortet gerade nicht. Versuche es in ein paar Minuten erneut.';
  }

  @override
  String signInErrorExchangeFailed(String provider) {
    return '$provider hat die Anmeldung angenommen, aber der Server konnte sie nicht abschließen. Versuche es erneut.';
  }

  @override
  String signInErrorMisconfigured(String provider) {
    return 'Die $provider-App dieses Servers ist falsch eingerichtet. Bitte den Serverinhaber, Einstellungen → Server → Single sign-on zu prüfen.';
  }

  @override
  String signInErrorNeedsSignIn(String provider) {
    return 'Deine Anmeldung bei $provider ist abgelaufen. Melde dich erneut an, um weiter als du selbst zu arbeiten.';
  }

  @override
  String signInErrorNotInstalled(String provider) {
    return 'Die $provider-App ist dort, wo sie gebraucht wird, nicht installiert. Installiere sie und versuche es erneut.';
  }

  @override
  String get signInErrorTeamBoundElsewhere =>
      'Dieser Slack-Workspace ist bereits mit einem anderen Control-Center-Server verbunden.';

  @override
  String get signInErrorNotAdmin =>
      'Nur ein Admin oder Inhaber des Slack-Workspace kann ihn zum ersten Mal mit Control Center verbinden. Bitte eine dieser Personen, die App hinzuzufügen.';

  @override
  String signInErrorSuspended(String provider) {
    return 'Die $provider-App ist gesperrt. Hebe die Sperre auf $provider auf und versuche es erneut.';
  }

  @override
  String get signInErrorInstallBlocked =>
      'Control Center Connect hat diesen Server gesperrt. Wende dich an den Betreiber deines Connect-Servers.';

  @override
  String get signInErrorUnknown =>
      'Die Anmeldung ist aus einem Grund fehlgeschlagen, den der Server nicht gemeldet hat. Versuche es erneut.';

  @override
  String get signInPhishingTitle => 'Anmeldung nicht hier gestartet';

  @override
  String get signInPhishingBody =>
      'Diese Anmeldung wurde nicht in dieser App gestartet. Wenn dir jemand diesen Link geschickt hat, fahre nicht fort.';

  @override
  String get signInPhishingDetail =>
      'Es wurde nichts gesendet. Eine fremd gestartete Anmeldung abzuschließen, würde dein Konto mit dem Server dieser Person verbinden.';

  @override
  String signInRequiredTitle(String provider) {
    return 'Anmeldung bei $provider nötig';
  }

  @override
  String signInRequiredBody(String provider) {
    return 'Das läuft auf $provider unter deinem Namen, und du bist nicht angemeldet. Melde dich an und versuche es erneut.';
  }

  @override
  String signInRequiredBanner(String provider) {
    return 'Du bist nicht bei $provider angemeldet. Alles, was du hier tust, läuft unter deinem Namen, also melde dich zuerst an.';
  }

  @override
  String signInUnavailable(String provider) {
    return 'Die Anmeldung bei $provider ist auf diesem Server noch nicht eingerichtet.';
  }

  @override
  String get githubInstallations => 'GitHub-App-Installationen';

  @override
  String get githubInstallationsDescription =>
      'Wo die GitHub-App installiert ist, beschränkt auf die Konten, denen die Repositories dieses Arbeitsbereichs gehören.';

  @override
  String get githubInstallationsEmpty =>
      'Die GitHub-App ist auf keinem Konto installiert, dem die Repositories dieses Arbeitsbereichs gehören.';

  @override
  String get githubInstallApp => 'GitHub-App installieren';

  @override
  String get githubInstallationSuspended => 'Gesperrt';

  @override
  String get linearAutomationTitle => 'Linear-Automatisierung';

  @override
  String get linearAutomationHint =>
      'Lässt die Agenten und Pipelines dieses Arbeitsbereichs in Linear als App statt als Person handeln. Admins des Arbeitsbereichs verbinden sie.';

  @override
  String linearAutomationConnectedAs(String account) {
    return 'Verbunden mit $account';
  }

  @override
  String get connectModeHosted => 'Apps von Control Center verwenden';

  @override
  String get connectModeHostedDisclosure =>
      'Anmeldungen laufen über Control Center Connect. Connect versiegelt jede Anmeldung, sodass nur dieser Server sie öffnen kann, stellt GitHub-Tokens für jeweils ein Repository aus, hält keinen Repository-Schlüssel und erhält niemals deinen Quellcode.';

  @override
  String get connectModeOwn => 'Eigene Apps verwenden';

  @override
  String get connectModeOwnHint =>
      'Registriere GitHub-, Google- und Linear-Apps selbst unter Einstellungen → Server → Single sign-on und verbinde die eigene Slack-App jedes Arbeitsbereichs unter Arbeitsbereich → Integrationen, wo ein Arbeitsbereich auch eigene Apps oder Connect wählen kann. „GitHub-App für mich erstellen“ richtet GitHub in einem Schritt ein.';

  @override
  String get connectModeCustom => 'Eigenen Connect-Server verwenden';

  @override
  String get connectModeCustomHint =>
      'Deine Organisation betreibt einen eigenen Connect-Server. Anmeldungen laufen dorthin statt zu dem von Control Center.';

  @override
  String get connectModeUnset => 'Noch nicht eingerichtet';

  @override
  String get connectCustomUrlLabel => 'URL des Connect-Servers';

  @override
  String get connectCustomUrlInvalid =>
      'Gib eine HTTPS-Adresse ein, etwa https://connect.example.com.';

  @override
  String get connectCustomUrlLoopbackHint =>
      'Unverschlüsseltes HTTP erreicht nur ein Connect auf diesem Rechner. Für alles im Netzwerk HTTPS verwenden.';

  @override
  String get connectErrorHostedUnprovisioned =>
      'Die gehosteten Apps von Control Center sind in diesem Build noch nicht verfügbar. Verwende eigene Apps oder einen eigenen Connect-Server.';

  @override
  String get connectErrorSignature =>
      'Die Konfiguration von Connect hat die Signaturprüfung nicht bestanden. Anmeldungen über Connect sind pausiert, bis sie wieder verifiziert ist.';

  @override
  String get connectErrorRollback =>
      'Connect hat eine ältere Konfiguration geliefert, als dieser Server schon kennt, deshalb wurde sie abgelehnt. Anmeldungen über Connect sind pausiert.';

  @override
  String get connectErrorUnreachable =>
      'Dieser Server erreicht Connect gerade nicht. Anmeldungen darüber schlagen fehl, bis Connect wieder erreichbar ist.';

  @override
  String get connectErrorInstallBlocked =>
      'Connect hat die Installations-ID dieses Servers gesperrt. Wende dich an den Betreiber deines Connect-Servers.';

  @override
  String get connectErrorPinsChanged =>
      'Die Apps von Connect haben sich geändert';

  @override
  String get connectErrorProtocol =>
      'Connect hat auf eine Weise geantwortet, die dieser Server nicht versteht. Aktualisiere den Server oder prüfe die Connect-URL.';

  @override
  String get connectErrorUnknown =>
      'Connect hat ein Problem gemeldet, ohne es zu erklären. Führe einen Test aus, um es erneut zu versuchen.';

  @override
  String get connectPinsConfirmHint =>
      'Dein Connect-Server nennt jetzt andere GitHub-, Google-, Linear- oder Slack-Apps als die, die dieser Server bei der ersten Nutzung festgehalten hat. Vertraue ihnen nur, wenn sein Betreiber dir das angekündigt hat.';

  @override
  String get connectConfirmPins => 'Neuen Apps vertrauen';

  @override
  String get connectStale =>
      'Die verwendete Konfiguration ist älter als erwartet. Führe einen Test aus, um sie zu aktualisieren.';

  @override
  String get connectLaneSourceOwn => 'Eigene App';

  @override
  String get connectLaneSourceConnect => 'Connect';

  @override
  String get connectLaneSourceOff => 'Aus';

  @override
  String get connectTitle => 'Control Center Connect';

  @override
  String get connectDescription =>
      'Wessen Apps dieser Server für GitHub, Google Calendar, Linear, Slack und die GIF-Suche verwendet.';

  @override
  String get connectFactMode => 'Anmelde-Apps';

  @override
  String get connectHealthDown => 'Funktioniert nicht';

  @override
  String get connectLocked =>
      'CC_CONNECT_URL in der Umgebung dieses Servers legt das fest. Ändere es dort und starte den Server neu.';

  @override
  String get connectLanesTitle => 'Wo jede Anmeldung läuft';

  @override
  String get connectLanesDescription =>
      'Eine eigene App hat für ihren Anbieter immer Vorrang vor Connect.';

  @override
  String get connectServerGroup => 'Dieser Server';

  @override
  String get connectInstallId => 'Installations-ID';

  @override
  String get connectInstallIdHint =>
      'Identifiziert diesen Server gegenüber Connect. Gib sie einem Organisationsinhaber oder Connect-Betreiber, der danach fragt.';

  @override
  String get connectInstallIdEmpty =>
      'Wird vergeben, wenn dieser Server Connect zum ersten Mal nutzt.';

  @override
  String get connectTestOk => 'Connect funktioniert.';

  @override
  String get connectRotateKey => 'Schlüssel rotieren';

  @override
  String get connectRotateKeyTitle =>
      'Connect-Schlüssel dieses Servers rotieren?';

  @override
  String get connectRotateKeyBody =>
      'Dieser Server erhält einen neuen Schlüssel und eine neue Installations-ID, und die alte ID wird bei Connect außer Kraft gesetzt: Anmeldungen, die damit versiegelt wurden, und der alte Schlüssel funktionieren dort nicht mehr, daher muss sich jeder, der sich über Connect angemeldet hat, erneut anmelden. Bereits ausgegebene Tokens funktionieren bis zu ihrem Ablauf weiter. Anmeldungen über deine eigenen Apps sind nicht betroffen. Wenn Connect nicht erreicht werden kann, ändert sich nichts, und du kannst es erneut versuchen.';

  @override
  String get connectRotateKeyDone =>
      'Schlüssel rotiert. Alle, die sich über Connect angemeldet haben, müssen sich erneut anmelden.';

  @override
  String get connectCliLabel => 'Im Terminal';

  @override
  String get onboardingStepSignIn => 'Anmeldung';

  @override
  String get onboardingStepTickets => 'Tickets';

  @override
  String get onboardingTicketsTitle => 'Wo liegen deine Tickets?';

  @override
  String get onboardingTicketsSubtitle =>
      'Behalte Tickets in Control Center oder arbeite an den Tickets, die dein Team schon in Linear hat. Mit Linear meldest du dich an, damit deine Aktionen dort in deinem Namen ausgeführt werden. Du kannst das später unter Einstellungen → Workspace → Integrationen ändern.';

  @override
  String get onboardingConnectTitle => 'Wähle, wie sich Personen anmelden';

  @override
  String get onboardingConnectSubtitle =>
      'Control Center arbeitet über Apps, die bei jedem Anbieter registriert sind, mit GitHub, Google Calendar, Linear, Slack und der GIF-Suche. Wähle, wessen Apps dieser Server verwendet. Du kannst das später unter Einstellungen → Server → Single sign-on ändern.';

  @override
  String get onboardingConnectOwnNext =>
      'Erstelle jetzt eine GitHub-App für diesen Server oder füge deine Apps später unter Einstellungen → Server → Single sign-on hinzu.';

  @override
  String get providerServiceApiKey => 'Service-API-Schlüssel';

  @override
  String get providerAppPartial => 'Einrichtung nicht abgeschlossen';

  @override
  String providerAppMissingFields(String fields) {
    return 'Es fehlt noch: $fields. Bis alle Felder gesetzt sind, werden Anmeldungen für diesen Anbieter abgelehnt statt über Connect geleitet.';
  }

  @override
  String get providerAppsGroupSignInLinearDescription =>
      'Die Client-ID meldet Mitglieder an. Mit dem Service-API-Schlüssel kann dieser Server selbst in Linear lesen und schreiben.';

  @override
  String get providerCallbackUrls => 'Callback-URLs';

  @override
  String get providerCallbackUrlHint =>
      'Registriere sie beim Anbieter genau so, wie sie hier steht.';

  @override
  String get providerAppCreateGitHubTitle => 'GitHub-App erstellen';

  @override
  String get providerAppCreateGitHubHint =>
      'GitHub registriert eine App mit den richtigen Berechtigungen und dem richtigen Callback und übergibt ihre Zugangsdaten an diesen Server. Nichts muss von Hand kopiert werden.';

  @override
  String get providerAppCreateGitHub => 'Meine GitHub-App erstellen';

  @override
  String get providerAppCreateGitHubOrg => 'Organisation (optional)';

  @override
  String get providerAppCreateGitHubOrgHint =>
      'Leer lassen, um die App unter deinem eigenen GitHub-Konto zu erstellen. Unter einer Organisation kann sie nur ein Owner dieser Organisation erstellen.';

  @override
  String get providerAppSignInReady => 'Personen können sich anmelden.';

  @override
  String get chatLinkWaiting => 'Warte auf deine Direktnachricht…';

  @override
  String chatLinkClaimTitle(String provider) {
    return 'Ist das dein $provider-Konto?';
  }

  @override
  String chatLinkClaimBody(String provider) {
    return 'Dieses Konto hat deinen Code an den Bot gesendet. Bestätige nur, wenn es deins ist: Nach der Verknüpfung handelt alles, was es in $provider sendet, in diesem Arbeitsbereich als du.';
  }

  @override
  String get chatLinkDecline => 'Ablehnen';

  @override
  String chatLinkDeclined(String provider) {
    return 'Es wurde nichts verknüpft. Hol dir einen neuen Code, wenn du dein $provider-Konto noch verknüpfen möchtest.';
  }

  @override
  String get chatLinkNewCode => 'Neuen Code holen';

  @override
  String signInAddControlCenter(String provider) {
    return 'Control Center zu $provider hinzufügen';
  }

  @override
  String signInAddedControlCenter(String workspace) {
    return 'Control Center wurde zu $workspace hinzugefügt';
  }

  @override
  String chatSharedAppHint(String provider) {
    return 'Installiert die gemeinsame Control Center-App in deinem $provider-Workspace. Du musst keine App erstellen und kein Token einfügen.';
  }

  @override
  String chatAddToProvider(String provider) {
    return 'Zu $provider hinzufügen';
  }

  @override
  String get chatSharedAppConnected =>
      'Läuft über die gemeinsame Control Center-App, daher gibt es hier keine Tokens oder Bot-Einstellungen zu verwalten.';

  @override
  String get chatTicketDraftsTitle => 'Ticketentwürfe aus dem Chat';

  @override
  String get chatTicketDraftsDescription =>
      'Ein Entwurf wird erst zum Backlog-Ticket, wenn du ihn hier erstellst. Liegengelassene Entwürfe werden nach einem Tag verworfen.';

  @override
  String chatTicketDraftFrom(String provider) {
    return 'Aus $provider';
  }

  @override
  String get chatTicketDraftCreate => 'Ticket erstellen';

  @override
  String chatTicketDraftCreated(String key) {
    return '$key erstellt';
  }

  @override
  String workspaceProviderAppMissingFields(String fields) {
    return 'Noch fehlt: $fields. Solange nicht alle Felder ausgefüllt sind, ist dieser Provider in diesem Workspace deaktiviert. Er greift nicht auf die App dieses Servers zurück.';
  }

  @override
  String get workspaceProviderAppClientChangeHint =>
      'Wenn du die App änderst, werden alle in diesem Workspace davon abgemeldet. Sie melden sich mit der neuen App wieder an.';

  @override
  String get workspaceProviderAppKlipyKey => 'App-Schlüssel';

  @override
  String get workspaceProviderAppKlipyHint =>
      'Die GIF-Suche in diesem Workspace verwendet diesen Schlüssel.';

  @override
  String get settingsWorkspaceIntegrations => 'Integrationen';

  @override
  String get settingsWorkspaceIntegrationsDescription =>
      'Codehosting, Tickets, Kalender, Chat und GIF-Suche in diesem Arbeitsbereich sowie die Apps, über die sie sich anmelden.';

  @override
  String get workspaceConnectDescription =>
      'Welche Apps dieser Arbeitsbereich für GitHub, Google Kalender, Linear, Slack und die GIF-Suche verwendet. Sofern ein Admin nichts anderes wählt, folgt er diesem Server.';

  @override
  String get workspaceConnectModeInherit => 'Wie auf diesem Server';

  @override
  String get workspaceConnectInheritHosted =>
      'Dieser Server verwendet die Apps von Control Center.';

  @override
  String workspaceConnectInheritCustom(String url) {
    return 'Dieser Server verwendet den Connect-Server unter $url.';
  }

  @override
  String get workspaceConnectInheritOwn =>
      'Dieser Server verwendet seine eigenen Apps.';

  @override
  String get workspaceConnectInheritUnset =>
      'Der Serverinhaber hat noch nichts gewählt, daher gelten die eigenen Apps des Servers.';

  @override
  String get workspaceConnectOwnHint =>
      'Es werden nur die Apps dieses Arbeitsbereichs verwendet. Füge unten jeweils eine App neben ihrem Anbieter hinzu. Ein Anbieter ohne App ist hier deaktiviert; stattdessen werden weder die Apps dieses Servers noch Connect verwendet.';

  @override
  String get workspaceConnectCustomUrlHint =>
      'Nur HTTPS. Adressen in einem privaten oder lokalen Netzwerk werden abgelehnt.';

  @override
  String get workspaceConnectLocked =>
      'CC_CONNECT_URL in der Umgebung dieses Servers legt fest, wohin Anmeldungen gehen. Deshalb kann dieser Arbeitsbereich keinen eigenen Connect-Server wählen. Er kann diesem Server folgen oder seine eigenen Apps verwenden.';

  @override
  String get workspaceConnectSwitchTitle =>
      'Anmelde-Apps dieses Arbeitsbereichs wechseln?';

  @override
  String get workspaceConnectSwitchBody =>
      'Alle im Arbeitsbereich müssen sich bei GitHub, Linear und Google Kalender über die neuen Apps erneut anmelden. Anmeldungen über die bisherigen Apps funktionieren hier nicht mehr.';

  @override
  String get workspaceConnectSwitchAction => 'Apps wechseln';

  @override
  String get workspaceConnectLanesDescription =>
      'Folgt der Auswahl oben. Ein Anbieter greift nie auf eine andere App zurück.';

  @override
  String get workspaceConnectLaneWorkspaceOwn => 'App des Arbeitsbereichs';

  @override
  String get workspaceConnectLaneServerOwn => 'App des Servers';

  @override
  String get workspaceGitHubAppTitle => 'GitHub-App';

  @override
  String get workspaceGitHubAppOwnDescription =>
      'Die eigene App dieses Arbeitsbereichs handelt für seine Repositories und meldet Mitglieder an. Sie weicht nie auf die App dieses Servers oder auf Connect aus.';

  @override
  String get workspaceGitHubAppSharedDescription =>
      'Dieser Arbeitsbereich verwendet die GitHub-App, die seine Anmelde-Apps bereitstellen. Installiere sie auf den Konten, denen deine Repositories gehören.';

  @override
  String get workspaceGitHubAppActingTitle =>
      'Handelt für diesen Arbeitsbereich';

  @override
  String get workspaceGitHubAppActingDescription =>
      'Der Bot der App kommentiert, prüft und fragt Pull Requests in den Repositories dieses Arbeitsbereichs ab.';

  @override
  String workspaceOwnAppTitle(String provider) {
    return '$provider-App';
  }

  @override
  String workspaceOwnAppDescription(String provider) {
    return '$provider-Anmeldungen und -Anfragen in diesem Arbeitsbereich verwenden nur diese App.';
  }

  @override
  String get workspaceGifsTitle => 'GIFs';

  @override
  String get workspaceGifsSourceWorkspaceOwn =>
      'Die GIF-Suche verwendet den Klipy-Schlüssel dieses Arbeitsbereichs.';

  @override
  String get workspaceGifsSourceServerOwn =>
      'Die GIF-Suche verwendet den Klipy-Schlüssel dieses Servers.';

  @override
  String get workspaceGifsSourceConnect =>
      'Die GIF-Suche läuft über Control Center Connect.';

  @override
  String get workspaceGifsSourceOff =>
      'Die GIF-Suche ist in diesem Arbeitsbereich deaktiviert.';

  @override
  String openOnForge(String forge) {
    return 'Auf $forge öffnen';
  }

  @override
  String prFilesTruncatedNotice(String forge, int count) {
    return 'Die ersten $count Dateien werden angezeigt. $forge listet den Rest nicht auf.';
  }

  @override
  String get connectForgeToLoadPrs =>
      'Verbinde einen Code-Host, um Pull-Requests zu laden';

  @override
  String get connectForgeHint =>
      'Verbinde GitHub, GitLab oder Bitbucket unter Einstellungen → Du → Profil';

  @override
  String get addForgeRepoPrompt =>
      'Füge mindestens ein Repository auf GitHub, GitLab oder Bitbucket hinzu, um Pull-Requests zu sehen';

  @override
  String get composePrNoForgeRepo => 'Kein gehostetes Repository ausgewählt';

  @override
  String get composePrNoForgeRepoHint =>
      'Wähle einen Arbeitsbereich mit einem Repository auf GitHub, GitLab oder Bitbucket, um einen Pull-Request zu öffnen.';

  @override
  String composePrForgeNotConnected(String forge) {
    return 'Verbinde $forge, um in diesem Repository einen Pull-Request zu öffnen';
  }

  @override
  String connectionNeedsSignInAs(String provider, String account) {
    return 'Deine Anmeldung bei $provider als $account ist abgelaufen. Melde dich erneut an.';
  }

  @override
  String get connectionPaused =>
      'Pausiert: Der Anmeldedienst dieses Arbeitsbereichs hat sich geändert';

  @override
  String connectionUnreachable(String provider) {
    return '$provider ist gerade nicht erreichbar. Neuer Versuch läuft.';
  }

  @override
  String get forgeSignInBannerPausedBody =>
      'Deine Anmeldung bleibt erhalten und funktioniert wieder, sobald der Dienst zurück ist. Ein Admin des Arbeitsbereichs kann die Anmeldeeinrichtung unter Integrationen prüfen.';

  @override
  String get signInErrorAttemptUnknown =>
      'Der Server wurde neu gestartet. Starte die Anmeldung erneut.';

  @override
  String signInUnavailableNotConfigured(String provider) {
    return 'Die Anmeldung bei $provider ist für diesen Arbeitsbereich nicht eingerichtet.';
  }

  @override
  String signInUnavailableMisconfigured(String provider, String error) {
    return 'Die Anmeldung bei $provider ist falsch eingerichtet: $error';
  }

  @override
  String signInUnavailableOwnAppMissing(String provider) {
    return 'Dieser Arbeitsbereich nutzt eigene Apps, hat aber keine $provider-App.';
  }

  @override
  String signInUnavailableConnectUnprovisioned(String provider) {
    return 'Dieser Build kann Control Center Connect nicht verifizieren, daher ist die Anmeldung bei $provider aus.';
  }

  @override
  String get signInUnavailableConnectPinsPending =>
      'Der Anmeldedienst dieses Arbeitsbereichs hat seine Identität geändert. Ein Admin muss das bestätigen.';

  @override
  String get signInUnavailableConnectUnreachable =>
      'Der Anmeldedienst dieses Arbeitsbereichs ist gerade nicht erreichbar.';

  @override
  String get signInUnavailableConnectUrlInvalid =>
      'Die Adresse des Anmeldediensts dieses Arbeitsbereichs fehlt oder ist ungültig.';

  @override
  String get signInUnavailableBlockedByEnvironment =>
      'Der Betreiber des Servers hat den Anmeldedienst festgelegt, daher gilt die Auswahl dieses Arbeitsbereichs nicht.';

  @override
  String signInUnavailableLaneNotOffered(String provider) {
    return 'Der Anmeldedienst dieses Arbeitsbereichs bietet $provider nicht an.';
  }

  @override
  String get signInOpenIntegrations => 'Integrationen öffnen';

  @override
  String get signInOpenServerSettings => 'Anmeldeeinstellungen öffnen';

  @override
  String forgeTokenRequiredBody(String provider) {
    return 'Das läuft als du auf $provider, und du hast kein Token hinzugefügt. Füge eines hinzu und versuche es dann erneut.';
  }

  @override
  String disconnectProviderTitle(String provider) {
    return '$provider trennen?';
  }

  @override
  String disconnectProviderBody(String provider) {
    return 'Du musst $provider erneut verbinden, um an seinen Repositorys zu arbeiten.';
  }

  @override
  String disconnectScopeWorkspaceBody(String provider) {
    return 'Das trennt $provider nur in diesem Arbeitsbereich. Andere Arbeitsbereiche behalten ihre eigene Verbindung.';
  }

  @override
  String disconnectScopeGlobalBody(String provider) {
    return 'Das trennt $provider in jedem Arbeitsbereich, der diese Verbindung teilt.';
  }

  @override
  String disconnectedFromWorkspace(String provider) {
    return '$provider von diesem Arbeitsbereich getrennt';
  }

  @override
  String disconnectedFromAllWorkspaces(String provider) {
    return '$provider von allen Arbeitsbereichen getrennt';
  }

  @override
  String repoAccessInstallTitle(String owner) {
    return 'GitHub App auf $owner installieren';
  }

  @override
  String repoAccessInstallBody(String repos) {
    return 'Die Automatisierung erreicht $repos erst, wenn die App dort installiert ist.';
  }

  @override
  String repoAccessSelectTitle(String repos) {
    return '$repos zu den Repositorys der GitHub App hinzufügen';
  }

  @override
  String get repoAccessSelectBody =>
      'Die App ist auf diesem Konto installiert, sieht diese Repositorys aber noch nicht.';

  @override
  String get repoAccessChooseRepos => 'Repositorys auswählen';

  @override
  String get repoAccessSuspendedTitle => 'GitHub App-Installation ausgesetzt';

  @override
  String repoAccessSuspendedBody(String repos) {
    return 'Die Automatisierung für $repos ist pausiert, bis ein Owner des Kontos die Installation auf GitHub fortsetzt.';
  }

  @override
  String get repoAccessAutomationPausedTitle => 'Automatisierung pausiert';

  @override
  String repoAccessOwnerCannotSeeBody(String repos) {
    return 'Die für die Automatisierung dieses Arbeitsbereichs verantwortliche Person sieht $repos nicht mehr, daher läuft dort nichts in ihrem Namen.';
  }

  @override
  String repoAccessOwnerNotSignedInBody(String repos) {
    return 'Die für die Automatisierung dieses Arbeitsbereichs verantwortliche Person ist bei der Forge nicht angemeldet, daher wartet die Automatisierung für $repos, bis sie sich anmeldet.';
  }

  @override
  String repoAccessTransient(String repos) {
    return 'Zugriff auf $repos konnte nicht geprüft werden. Neuer Versuch läuft.';
  }

  @override
  String repoAccessAskAdmins(String admins) {
    return 'Bitte $admins, das zu beheben.';
  }

  @override
  String get repoAccessAskAnAdmin =>
      'Bitte einen Admin des Arbeitsbereichs, das zu beheben.';

  @override
  String hiddenReposSignIn(int count, String forge) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Melde dich bei $forge an, um Pull Requests aus $count weiteren Repositorys zu sehen',
      one:
          'Melde dich bei $forge an, um Pull Requests aus 1 weiteren Repository zu sehen',
    );
    return '$_temp0';
  }

  @override
  String hiddenReposNoForgeAccess(int count, String forge) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count Repositorys sind ausgeblendet, weil dein $forge-Konto sie nicht sieht',
      one:
          '1 Repository ist ausgeblendet, weil dein $forge-Konto es nicht sieht',
    );
    return '$_temp0';
  }

  @override
  String hiddenReposNoGrant(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count Repositorys sind ausgeblendet, weil du in diesem Arbeitsbereich keinen Zugriff darauf hast',
      one:
          '1 Repository ist ausgeblendet, weil du in diesem Arbeitsbereich keinen Zugriff darauf hast',
    );
    return '$_temp0';
  }

  @override
  String hiddenReposChecking(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Dein Zugriff auf $count weitere Repositorys wird geprüft…',
      one: 'Dein Zugriff auf 1 weiteres Repository wird geprüft…',
    );
    return '$_temp0';
  }

  @override
  String get repoLinkAccessWarningsTitle =>
      'Verknüpft, aber die Automatisierung erreicht noch nicht alles';

  @override
  String get githubInstallOnAnotherOrganization =>
      'Auf einer weiteren Organisation installieren';

  @override
  String get forgeTokenEmailLabel => 'E-Mail des Atlassian-Kontos';

  @override
  String get forgeTokenEmailInvalid =>
      'Gib die E-Mail-Adresse deines Atlassian-Kontos ein.';

  @override
  String get forgeTokenApiTokenLabel => 'API-Token';

  @override
  String get forgeTokenBitbucketHint =>
      'Bitbucket-API-Tokens funktionieren zusammen mit der E-Mail des Atlassian-Kontos, das sie erstellt hat.';

  @override
  String get automationTokensTitle => 'Automatisierungstoken';

  @override
  String get automationTokensRepoHint =>
      'Hintergrundarbeit auf GitLab und Bitbucket, etwa Pull-Request-Aktualisierungen, KI-Review-Kommentare und Merge-Requests, um die niemand gebeten hat, nutzt ein Bot-Zugriffstoken, nie das einer Person. Das eigene Token eines Repositorys hat Vorrang vor dem des Workspace.';

  @override
  String get automationTokensWorkspaceHint =>
      'Gilt für jedes GitLab- oder Bitbucket-Repository in diesem Workspace ohne eigenes Automatisierungstoken. Hintergrundarbeit dort erscheint als Bot dieses Tokens.';

  @override
  String get automationTokenNone =>
      'Kein Token. Die Automatisierung ist hier pausiert.';

  @override
  String get automationTokenFromWorkspace => 'Nutzt das Token des Workspace';

  @override
  String automationTokenActsAs(String name) {
    return 'Handelt als $name';
  }

  @override
  String get automationTokenStored => 'Zugriffstoken hinzugefügt';

  @override
  String get automationTokenRejected =>
      'Die Plattform hat dieses Token abgelehnt. Ersetze es.';

  @override
  String automationTokenDialogTitle(String forge) {
    return '$forge-Automatisierungstoken';
  }

  @override
  String get automationTokenGitLabHint =>
      'Füge ein Projekt- oder Gruppen-Zugriffstoken ein. Es braucht read_api und read_repository; für Kommentare, Merge-Requests und Pushes zusätzlich api und write_repository. GitLab zeigt seine Arbeit als Bot des Tokens.';

  @override
  String get automationTokenBitbucketHint =>
      'Füge ein Repository-, Projekt- oder Workspace-Zugriffstoken mit Lesezugriff auf das Repository ein, dazu Schreibrechte für Pull-Requests für Kommentare und Pull-Requests. Dein eigenes API-Token gehört unter Du → Profil, nicht hierher.';

  @override
  String automationTokenUnreadable(String repos) {
    return 'Token gespeichert, aber es kann $repos nicht lesen. Die Automatisierung bleibt dort pausiert.';
  }

  @override
  String get automationTokenRemoveTitle => 'Automatisierungstoken entfernen?';

  @override
  String get automationTokenRemoveBody =>
      'Automatisierung, die dieses Token nutzt, pausiert, bis ein anderes hinzugefügt wird.';

  @override
  String automationTokenWorkspaceTarget(String forge) {
    return 'Jedes $forge-Repository ohne eigenes Token';
  }

  @override
  String repoAccessAutomationTokenMissingBody(String repos) {
    return 'Kein Automatisierungstoken kann $repos lesen, daher ist die Hintergrundarbeit dort pausiert.';
  }

  @override
  String get settingsCommitsDescription =>
      'Commits aus Arbeit, die du startest, tragen deinen Namen. Wähle, wer sonst genannt wird, und ob dein Forge deine Commits als verifiziert anzeigt.';

  @override
  String get settingsCommitAuthorshipSection => 'Urheberschaft';

  @override
  String get settingsCommitAuthorshipYoursLabel => 'Arbeit, die du startest';

  @override
  String get settingsCommitAuthorshipYoursBody =>
      'Du bist Autor und Committer, mit der E-Mail, die dein Forge-Konto für deine Anmeldung bestätigt hat. Das gilt für Chats mit Agenten, Pipelines, die du startest, und Commits, die du im Editor machst.';

  @override
  String get settingsCommitAuthorshipBotLabel => 'Automatische Läufe';

  @override
  String get settingsCommitAuthorshipBotBody =>
      'Läufe, die ein Zeitplan oder ein Webhook startet, committen als Bot und werden nie signiert.';

  @override
  String get settingsCommitAuthorshipSignInNote =>
      'Solange du dich in einem Workspace nicht bei einem Forge anmeldest, committen deine Läufe dort als Bot.';

  @override
  String get settingsCoauthorCreditTitle =>
      'Control Center als Co-Autor nennen';

  @override
  String get settingsCoauthorCreditDescription =>
      'Deine Commits nennen Control Center (@usectrl) als Co-Autor, und automatische Läufe, die du aktiviert hast, nennen dich. Ist das aus, wird keine dieser Zeilen hinzugefügt.';

  @override
  String get settingsCoauthorCreditWorkspaceOverride =>
      'Dieser Arbeitsbereich überschreibt deine persönliche Auswahl. Deine Einstellung bleibt gespeichert, gilt hier aber nicht.';

  @override
  String get settingsCoauthorCreditLoading =>
      'Einstellungen zur Commit-Zuordnung werden geladen…';

  @override
  String get settingsWorkspaceCoauthorCreditTitle => 'Co-Autor-Nennung';

  @override
  String get settingsWorkspaceCoauthorCreditDescription =>
      'Ob Commits Co-Autor-Zeilen tragen: Control Center bei den eigenen Commits eines Mitglieds, und die Mitglieder, die einen automatischen Lauf aktiviert haben, bei dessen Commits. Eine Auswahl hier überschreibt die persönliche Einstellung jedes Mitglieds.';

  @override
  String get settingsWorkspaceCoauthorCreditInherit =>
      'Einstellung jedes Mitglieds verwenden';

  @override
  String get settingsWorkspaceCoauthorCreditAlways =>
      'Co-Autor-Nennung immer hinzufügen';

  @override
  String get settingsWorkspaceCoauthorCreditNever =>
      'Co-Autor-Nennung nie hinzufügen';

  @override
  String get settingsCommitSigningSection => 'Verifizierte Commits';

  @override
  String get settingsCommitSigningStatusOn => 'Signierung aktiv';

  @override
  String get settingsCommitSigningStatusOff => 'Keine Signierung';

  @override
  String get settingsCommitSigningIntro =>
      'Dieser Server kann deine Commits mit einem eigenen Schlüssel signieren, damit GitHub und GitLab sie als verifiziert anzeigen. Nichts wird signiert, bevor du den Schlüssel erstellst.';

  @override
  String get settingsCommitSigningCreate => 'Signierschlüssel erstellen';

  @override
  String get settingsCommitSigningCreated =>
      'Signierschlüssel erstellt. Füge ihn deinem Forge-Konto hinzu.';

  @override
  String get settingsCommitSigningPublicKeyLabel => 'Öffentlicher Schlüssel';

  @override
  String get settingsCommitSigningKeyCopied => 'Öffentlicher Schlüssel kopiert';

  @override
  String get settingsCommitSigningFingerprintLabel => 'Fingerabdruck';

  @override
  String get settingsCommitSigningCreatedLabel => 'Erstellt';

  @override
  String get settingsCommitSigningAddTitle =>
      'Füge ihn deinem Forge-Konto hinzu';

  @override
  String get settingsCommitSigningAddDescription =>
      'Ein Commit wird nur als verifiziert angezeigt, solange du im Workspace auch bei diesem Forge angemeldet bist, damit das Forge deine E-Mail bestätigt.';

  @override
  String get settingsCommitSigningGitHubSteps =>
      'Settings → SSH and GPG keys → New SSH key. Setze Key type auf Signing Key.';

  @override
  String get settingsCommitSigningGitLabSteps =>
      'Preferences → SSH Keys. Setze Usage type auf Signing.';

  @override
  String get settingsCommitSigningBitbucketSteps =>
      'Commits auf Bitbucket werden nicht signiert. Füge diesen Schlüssel nicht deinem Bitbucket-Konto hinzu: Ein SSH-Schlüssel dort ist zugleich eine Anmeldung.';

  @override
  String get settingsCommitSigningUnsupported => 'Nicht unterstützt';

  @override
  String get settingsCommitSigningTrustTitle => 'Worauf du vertraust';

  @override
  String get settingsCommitSigningTrustPrivate =>
      'Der private Schlüssel verlässt diesen Server nie.';

  @override
  String get settingsCommitSigningTrustControl =>
      'Wer diesen Server kontrolliert, kann in deinem Namen Commits signieren, solange der Schlüssel auf deinem Forge-Konto liegt.';

  @override
  String get settingsCommitSigningTrustVerified =>
      'Auf GitHub bleiben bereits verifizierte Commits verifiziert, nachdem du den Schlüssel entfernt hast.';

  @override
  String get settingsCommitSigningDelete => 'Schlüssel löschen';

  @override
  String get settingsCommitSigningDeleteTitle =>
      'Deinen Signierschlüssel löschen?';

  @override
  String get settingsCommitSigningDeleteBody =>
      'Deine Commits werden ab jetzt nicht mehr signiert. Der Schlüssel bleibt auf deinen Forge-Konten, bis du ihn dort entfernst.';

  @override
  String get settingsCommitSigningDeleted => 'Signierschlüssel gelöscht';

  @override
  String settingsCommitSigningLoadFailed(String error) {
    return 'Dein Signierschlüssel konnte nicht geladen werden: $error';
  }

  @override
  String get accountProfileTitle => 'Profil';

  @override
  String get accountProfileDescription =>
      'Wer du in jedem Workspace bist, sowie deine eigenen Konten für Code-Hosting, Tickets, Kalender und Chat.';

  @override
  String get accountSectionTitle => 'Konto';

  @override
  String get accountSectionDescription =>
      'Dein Benutzername und Name gelten in jedem Workspace. Ein Workspace kann einen anderen Namen oder eine andere E-Mail anzeigen: Das stellst du unter Arbeitsbereich → Profil und Identität ein.';

  @override
  String accountLoadFailed(String error) {
    return 'Dein Profil konnte nicht geladen werden: $error';
  }

  @override
  String get accountDisplayNameHint =>
      'Der Name, den andere in deinen Nachrichten und Reviews sehen.';

  @override
  String get accountDisplayNameRequired => 'Gib einen Anzeigenamen ein.';

  @override
  String get accountFieldCannotBeCleared =>
      'Dies kann geändert, aber nicht entfernt werden.';

  @override
  String get accountAvatarLabel => 'Bild';

  @override
  String get accountAvatarHint =>
      'Ein Link zu einem quadratischen Bild, beginnend mit https://.';

  @override
  String get accountAvatarInvalid =>
      'Verwende einen Link, der mit https:// beginnt.';

  @override
  String get usernameLabel => 'Benutzername';

  @override
  String get usernameRule =>
      '2 bis 32 Kleinbuchstaben, Ziffern, Punkte, Bindestriche oder Unterstriche. Andere erwähnen dich damit.';

  @override
  String get usernameAvailable => 'Verfügbar.';

  @override
  String usernameAvailableAs(String username) {
    return 'Verfügbar. Er wird als $username gespeichert.';
  }

  @override
  String get usernameInvalid =>
      'Verwende 2 bis 32 Kleinbuchstaben, Ziffern, „.“, „_“ oder „-“, beginnend und endend mit einem Buchstaben oder einer Ziffer.';

  @override
  String get usernameReserved => 'Dieser Benutzername ist reserviert.';

  @override
  String get usernameTaken => 'Dieser Benutzername ist vergeben.';

  @override
  String get usernameCheckFailed =>
      'Dieser Name kann gerade nicht geprüft werden. Du kannst trotzdem speichern; der Server entscheidet.';

  @override
  String get linkedAccountsTitle => 'Verbundene Konten';

  @override
  String get linkedAccountsIdentityProvider => 'Identitätsanbieter';

  @override
  String get linkedAccountStatusNeedsSignIn => 'Anmeldung nötig';

  @override
  String get linkedAccountStatusPaused => 'Pausiert';

  @override
  String get linkedAccountStatusUnreachable => 'Nicht erreichbar';

  @override
  String get ssoIdentityDescription =>
      'Der Identitätsanbieter, über den sich dein Konto anmeldet. Wer diesen Server betreibt, verwaltet ihn.';

  @override
  String get settingsAccountsDescription =>
      'Die Konten, die du für dich selbst verbindest. Control Center handelt über sie in deinem Namen, und Änderungen betreffen nur dich.';

  @override
  String get accountReachServer =>
      'Wird in jedem Arbeitsbereich auf diesem Server verwendet.';

  @override
  String accountReachWorkspace(String workspace) {
    return 'Wird nur in $workspace verwendet.';
  }

  @override
  String forgeReachGitHubOwnApp(String workspace) {
    return 'GitHub wird nur in $workspace verwendet, das eigene Anmelde-Apps hat. GitLab und Bitbucket werden in jedem Arbeitsbereich auf diesem Server verwendet.';
  }

  @override
  String get yourAccountLabel => 'Dein Konto';

  @override
  String yourAccountEntry(String provider, String detail) {
    return '$provider: $detail';
  }

  @override
  String yourAccountLineSemantics(String status) {
    return 'Dein Konto: $status. Öffnet Du → Profil.';
  }

  @override
  String get yourForgeAccountNone => 'Kein Code-Hosting-Konto verbunden';

  @override
  String yourAccountNotConnected(String provider) {
    return 'Kein $provider-Konto verbunden';
  }

  @override
  String yourChatAccountNotLinked(String provider) {
    return 'Kein $provider-Konto verknüpft';
  }

  @override
  String get demoUnavailableAccount =>
      'In der Demo bist du nur ein temporärer Gast, daher gibt es kein Konto zum Ändern: kein Benutzername, kein Profil und keine verbundenen Konten.';

  @override
  String get onboardingStepYou => 'Du';

  @override
  String get onboardingYouTitle => 'Wähle deinen Benutzernamen';

  @override
  String get onboardingYouSubtitle =>
      'Dein Benutzername ist, wie andere dich erwähnen und wie deine Arbeit gekennzeichnet wird. Du kannst ihn und deinen Anzeigenamen später unter Einstellungen → Du → Profil ändern.';

  @override
  String get onboardingWorkspaceSubtitle =>
      'Benenne deinen ersten Workspace: ein Projekt, ein Team oder ein Vorhaben. Ein Firmenzeichen kannst du jetzt hinzufügen; Repositories verknüpfst du später unter Einstellungen → Arbeitsbereich → Repositorys.';

  @override
  String get onboardingSandboxSubtitle =>
      'Agenten werden in einer Sandbox ausgeführt und können daher nicht auf den Rest deines Rechners zugreifen. Du kannst diesen Schritt überspringen und die Sandbox später unter Einstellungen → Server → Sandbox aktivieren.';

  @override
  String get onboardingVoiceSubtitle =>
      'Wähle ein Sprachmodell und installiere es, um Nachrichten per Diktat in das Eingabefeld zu sprechen. Parakeet TDT v3, das empfohlene Modell, ist schnell und mehrsprachig und läuft auf deinem Server. Du kannst diesen Schritt überspringen und ihn später unter Einstellungen → Server → Sprach- und Meeting-Modelle aktivieren.';

  @override
  String signInErrorAccountAlreadyBound(String provider) {
    return 'Dieses $provider-Konto ist bereits mit einer anderen Person auf diesem Server verbunden. Melde dich mit einem anderen $provider-Konto an.';
  }

  @override
  String forgeTokenExpiresOn(String date) {
    return 'Token läuft ab $date';
  }

  @override
  String forgeTokenExpiredOn(String date) {
    return 'Token abgelaufen am $date. Füge einen neuen ein, um weiterzumachen.';
  }

  @override
  String personTokenUnreachable(String forge) {
    return '$forge konnte nicht erreicht werden, um dieses Token zu prüfen. Versuche es gleich noch einmal.';
  }

  @override
  String personTokenRejected(String forge) {
    return '$forge akzeptiert dieses Token nicht. Prüfe, ob du alles kopiert hast und es nicht widerrufen wurde.';
  }

  @override
  String personTokenWrongKind(String forge) {
    return 'Das ist kein persönliches Token. Füge ein persönliches Zugriffstoken aus deinem eigenen $forge-Konto ein, kein Projekt-, Gruppen-, Workspace- oder Bot-Token.';
  }

  @override
  String personTokenNarrowScope(String scope) {
    return 'Diesem Token fehlt der Bereich $scope, den Reviews und Kommentare brauchen. Erstelle eins, das ihn hat.';
  }

  @override
  String get personTokenExpired =>
      'Dieses Token ist abgelaufen. Erstelle ein neues und füge es hier ein.';

  @override
  String get settingsCommitSigningTrustAgents =>
      'Agenten, die du startest, können Commits in deinem Namen signieren, in jedem Repository, in dem sie arbeiten. Wenn du den Schlüssel hier löschst, endet das sofort: Läufe, die bereits laufen, signieren nichts mehr.';

  @override
  String connectRotateKeyFailed(String error) {
    return 'Der Schlüssel wurde nicht erneuert, und nichts hat sich geändert: $error Versuche es erneut.';
  }

  @override
  String get noWorkspaceInviteTitle => 'Du bist noch in keinem Workspace';

  @override
  String get noWorkspaceInviteBody =>
      'Ein Workspace-Admin muss dich einladen, oder der Serverinhaber kann einen Workspace für dich erstellen. Er öffnet sich hier, sobald du hinzugefügt wurdest.';

  @override
  String noWorkspaceSignedInAs(String name) {
    return 'Angemeldet als $name';
  }

  @override
  String get noWorkspaceCheckAgain => 'Erneut prüfen';

  @override
  String get noWorkspaceSignOut => 'Abmelden';

  @override
  String get workspaceCreateOwnerOnly =>
      'Nur der Serverinhaber kann Workspaces erstellen. Bitte ihn, einen zu erstellen, oder bitte einen Workspace-Admin, dich einzuladen.';

  @override
  String repoLinkNoWorkspaceToAddTo(String repo) {
    return '$repo ist in keinem deiner Workspaces, und du bist in keinem Workspace, dem du es hinzufügen könntest. Bitte einen Workspace-Admin, dich einzuladen.';
  }

  @override
  String get serverOwnerOnly => 'Nur der Serverinhaber kann das tun';

  @override
  String get ideCodeServerOwnerOnlyHint =>
      'Der vollständige Editor läuft auf dem Rechner des Servers, daher kann nur der Serverinhaber ihn öffnen. Du kannst Dateien weiterhin im Explorer öffnen und bearbeiten.';

  @override
  String get terminalSandboxedBadge => 'Sandbox';

  @override
  String get terminalSandboxedHint =>
      'Läuft in einer Sandbox innerhalb der Ordner dieses Workspaces, daher sind hier einige Host-Werkzeuge und Pfade nicht verfügbar.';

  @override
  String get terminalHostShellOwnerOnly =>
      'Die Host-Shell läuft ohne Sandbox auf dem Server, daher kann nur der Serverinhaber sie öffnen. Ein normales Terminal läuft in der Sandbox.';

  @override
  String get terminalOutsideWorkspace =>
      'Ein Terminal kann nur innerhalb der eigenen Ordner dieses Workspaces geöffnet werden.';

  @override
  String get environmentHostOwnerOnly =>
      'Nur der Serverinhaber kann eine Umgebung speichern oder genehmigen, die auf dem Server-Host läuft. Ein Workspace-Admin kann eine nutzen, die in einem Rig läuft.';

  @override
  String get settingsCommitsNoHooks =>
      'Commits, die du im eigenen Editor der App machst, führen keine Git-Hooks aus dem Repository aus, wie bei git commit --no-verify: Der Server führt Git auf seinem eigenen Host aus, in einem Verzeichnis, das Agenten und Pull Requests ändern können.';

  @override
  String get mcpTokenDescription =>
      'MCP-Clients senden dieses Token bei jeder Anfrage als Authorization: Bearer-Header. Der Server erstellt es beim ersten Start; du kannst es erneuern, aber nicht entfernen.';

  @override
  String get mcpShowToken => 'Token anzeigen';

  @override
  String get mcpHideToken => 'Token ausblenden';

  @override
  String get mcpRotateToken => 'Token erneuern';

  @override
  String get mcpRotateTokenTitle => 'MCP-Token erneuern?';

  @override
  String get mcpRotateTokenBody =>
      'Der Server wechselt sofort zu einem neuen Token. Jeder MCP-Client, der noch das aktuelle verwendet, wird abgewiesen, bis du ihm das neue gibst.';

  @override
  String get mcpTokenRotated =>
      'Token erneuert. Gib deinen MCP-Clients das neue.';

  @override
  String get mcpOwnerOnlyTitle => 'Der MCP-Endpunkt ist für den Serverinhaber';

  @override
  String get mcpOwnerOnlyBody =>
      'Sein Token öffnet jedes Werkzeug auf diesem Server, daher kann nur der Serverinhaber es sehen, erneuern oder den Endpunkt starten und stoppen.';

  @override
  String get activityRotatedMcpToken => 'MCP-Token erneuert';

  @override
  String get connectRotateKeyRetireFailedTitle =>
      'Connect konnte den alten Schlüssel nicht deaktivieren';

  @override
  String get connectRotateKeyForceBody =>
      'Nichts wurde geändert. Wenn du trotzdem erneuerst, bekommt dieser Server seinen neuen Schlüssel, aber die alte Identität bleibt bei diesem Connect nutzbar, bis ihre Anmeldungen ablaufen.';

  @override
  String get connectRotateKeyAnyway => 'Trotzdem erneuern';

  @override
  String get settingsAuditLog => 'Prüfprotokoll';

  @override
  String get settingsAuditLogDescription =>
      'Wer was geändert hat, wo und wie es ausgegangen ist, auf dem Server und in jedem Workspace, den du verwaltest. Serveroperationen protokollieren Argumentnamen, nie deren Werte.';

  @override
  String get auditLogNoAccessTitle => 'Nur für Admins';

  @override
  String get auditLogNoAccess =>
      'Das Prüfprotokoll umfasst den Server und die Workspaces, die du verwaltest. Du verwaltest keinen Workspace, daher gibt es nichts anzuzeigen.';

  @override
  String get auditLogSourceServer => 'Server';

  @override
  String get auditLogSourceWorkspace => 'Workspace';

  @override
  String get auditLogAddFilter => 'Filter';

  @override
  String get auditLogFilterOptionsHint => 'Filtern…';

  @override
  String get auditLogFilterActor => 'Person';

  @override
  String get auditLogFilterSource => 'Workspace';

  @override
  String get auditLogFilterOutcome => 'Ergebnis';

  @override
  String get auditLogFilterTime => 'Zeit';

  @override
  String auditLogFilterChip(String category, String values) {
    return '$category: $values';
  }

  @override
  String auditLogFilterChipMore(String values, int count) {
    return '$values +$count';
  }

  @override
  String get auditLogOutcomeOk => 'Erfolgreich';

  @override
  String get auditLogOutcomeDenied => 'Abgelehnt';

  @override
  String get auditLogOutcomeFailed => 'Fehlgeschlagen';

  @override
  String get auditLogTimeAtOrAfter => 'Am oder nach';

  @override
  String get auditLogTimeAfter => 'Nach';

  @override
  String get auditLogTimeBefore => 'Vor';

  @override
  String get auditLogTimeAtOrBefore => 'Am oder vor';

  @override
  String auditLogTimeChip(String operator, String time) {
    return 'Zeit $operator $time';
  }

  @override
  String get auditLogTimePresetHour => 'Vor 1 Stunde';

  @override
  String get auditLogTimePresetDay => 'Vor 24 Stunden';

  @override
  String get auditLogTimePresetWeek => 'Vor 7 Tagen';

  @override
  String get auditLogTimePresetMonth => 'Vor 30 Tagen';

  @override
  String get auditLogTimeExact => 'Genaue Zeit';

  @override
  String get auditLogTimeInvalid => 'YYYY-MM-DD verwenden, optional mit HH:MM';

  @override
  String get auditLogTimeAdd => 'Hinzufügen';

  @override
  String repoAccessReplacedTitle(String repo) {
    return '$repo zeigt jetzt auf ein anderes Repository';
  }

  @override
  String repoAccessReplacedBody(String forge) {
    return 'Dieser Pfad zeigt jetzt auf ein anderes Repository auf $forge. Verknüpfe ihn neu, um ihn weiter zu nutzen.';
  }

  @override
  String get repoRelink => 'Neu verknüpfen';

  @override
  String repoRelinked(String repo) {
    return '$repo neu verknüpft.';
  }

  @override
  String get repoCodeRepoReplaced =>
      'Dieser Pfad zeigt jetzt auf ein anderes Repository. Ein Workspace-Admin muss es neu verknüpfen, bevor es genutzt werden kann.';

  @override
  String repoCodeForgeCannotRead(String forge) {
    return 'Dein $forge-Konto kann dieses Repository nicht lesen.';
  }

  @override
  String repoCodeForgeUnconfirmed(String forge) {
    return 'Dein $forge-Zugriff konnte nicht bestätigt werden. Versuche es erneut.';
  }

  @override
  String get repoCodeForgeCannotReadUnnamed =>
      'Dein Forge-Konto kann dieses Repository nicht lesen.';

  @override
  String get repoCodeForgeUnconfirmedUnnamed =>
      'Dein Forge-Zugriff konnte nicht bestätigt werden. Versuche es erneut.';

  @override
  String get repoPathHostPath =>
      'Nur der Serverinhaber kann einen Ordner außerhalb des Speichers dieses Workspaces verknüpfen.';

  @override
  String get repoPathMissing =>
      'Unter diesem Pfad auf dem Server befindet sich nichts.';

  @override
  String get repoPathDataDir =>
      'Ein Repository kann nicht auf den Datenordner des Servers zeigen.';

  @override
  String get repoPathWorkspaceRoot =>
      'Ein Repository kann nicht der eigene Ordner des Workspaces sein.';

  @override
  String get repoPathOriginMismatch =>
      'Der Ursprung dieses Ordners ist ein anderes Repository.';

  @override
  String repoGrantNeedsSignIn(String forge) {
    return 'Gespeichert. Die Person muss sich bei $forge anmelden, bevor sie dieses Repository öffnen kann.';
  }

  @override
  String repoGrantCannotRead(String forge) {
    return 'Gespeichert. Ihr $forge-Konto kann dieses Repository noch nicht lesen, daher bleibt es für die Person verborgen.';
  }

  @override
  String repoGrantUnconfirmed(String forge) {
    return 'Gespeichert. Ihr $forge-Zugriff konnte gerade nicht bestätigt werden.';
  }

  @override
  String repoLinkAskOwnerToAdd(String repo) {
    return '$repo ist in keinem deiner Workspaces verknüpft. Bitte den Serverinhaber, es hinzuzufügen.';
  }

  @override
  String get reposEmptyAskOwner =>
      'Der Serverinhaber fügt Repositories aus den Ordnern des Servers hinzu.';

  @override
  String get accountEmailUnconfirmedHint =>
      'Nur du hast diese Adresse eingegeben. Single Sign-on passt sie nicht an, bis der Serverinhaber sie bestätigt.';

  @override
  String get settingsServerPeople => 'Personen';

  @override
  String get settingsServerPeopleDescription =>
      'Alle mit einem Konto auf diesem Server und ob ihre E-Mail-Adresse bestätigt ist.';

  @override
  String get serverPeopleLabel => 'Konten';

  @override
  String get serverPeopleOwnerOnly =>
      'Nur der Serverinhaber kann alle Konten sehen und E-Mail-Adressen bestätigen.';

  @override
  String get serverPeopleEmailNotConfirmed => 'E-Mail nicht bestätigt';

  @override
  String get serverPeopleConfirmEmail => 'E-Mail bestätigen';

  @override
  String serverPeopleConfirmEmailBody(String email, String name) {
    return 'Bestätigen, dass $email zu $name gehört? Single Sign-on ordnet diese Adresse ihrem Konto zu.';
  }

  @override
  String serverPeopleEmailConfirmed(String email) {
    return '$email bestätigt.';
  }

  @override
  String get runSandboxUnavailableTitle =>
      'Agenten brauchen eine Sandbox auf diesem Server';

  @override
  String get runSandboxUnavailable =>
      'Dieser Server hat keine Sandbox, daher kann hier nur der Serverinhaber Agenten ausführen. Der Inhaber kann die Sandbox installieren oder das Sandboxing für alle ausschalten.';

  @override
  String get repoPathIssueHostPath =>
      'Dieser Ordner liegt außerhalb des Speichers des Workspaces. Bestätige, dass dieser Server ihn verwenden darf.';

  @override
  String get repoPathIssueHostPathAskOwner =>
      'Dieser Ordner liegt außerhalb des Speichers des Workspaces. Nur der Serverinhaber kann ihn bestätigen.';

  @override
  String get repoPathIssueMissing =>
      'Unter diesem Pfad auf dem Server befindet sich nichts mehr. Entferne dieses Repository und füge es erneut aus seinem aktuellen Ordner hinzu.';

  @override
  String get repoPathIssueUnusable =>
      'Dieser Ordner kann nicht als Repository verwendet werden. Entferne ihn und füge das Repository aus einem anderen Ordner hinzu.';

  @override
  String get repoPathConfirm => 'Bestätigen';

  @override
  String get repoPathConfirmAll => 'Alle bestätigen';

  @override
  String repoPathConfirmAllTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Ordner liegen außerhalb des Speichers des Workspaces',
      one: '1 Ordner liegt außerhalb des Speichers des Workspaces',
    );
    return '$_temp0';
  }

  @override
  String get repoPathConfirmAllBody =>
      'Bestätige, dass dieser Server sie verwenden darf. Jedes Repository wird mit deinem Zugriff erneut geprüft.';

  @override
  String repoCodeNeedsSignIn(String provider) {
    return 'Melde dich bei $provider an, um den Code dieses Repositorys zu sehen.';
  }

  @override
  String get repoCodeSignIn => 'Anmelden';

  @override
  String get ideContentSearchFailed => 'Suche in Dateien fehlgeschlagen';

  @override
  String get ideWorktreeFileUnavailable =>
      'Diese Datei ist in diesem Worktree nicht verfügbar.';

  @override
  String get ideChangesLoadFailed =>
      'Die Änderungen konnten nicht geladen werden';

  @override
  String repoCodeRepoReplacedOn(String forge) {
    return 'Dieser Pfad zeigt jetzt auf ein anderes Repository auf $forge. Ein Workspace-Admin muss es neu verknüpfen, bevor es genutzt werden kann.';
  }

  @override
  String get backupRestoreServerOwnerOnly =>
      'Nur der Serverinhaber kann Backups wiederherstellen. Herunterladen kannst du sie weiterhin.';

  @override
  String get terminalReadOnlyBadge => 'Nur lesen';

  @override
  String get terminalReadOnlyHint =>
      'Du kannst dieses Terminal beobachten. Eingeben, Größe ändern oder beenden braucht Schreibzugriff auf jedes Repository in dieser Unterhaltung.';

  @override
  String get environmentOperateNeedsWrite =>
      'Du kannst diese Umgebung beobachten. Starten, Stoppen oder Neustarten braucht Schreibzugriff auf jedes Repository in dieser Unterhaltung.';

  @override
  String get environmentHostApprovalOwner =>
      'Läuft auf diesem Server. Genehmige sie, damit sie starten kann.';

  @override
  String get environmentHostApprovalMember =>
      'Läuft auf diesem Server. Der Serverinhaber muss sie genehmigen, bevor sie starten kann.';

  @override
  String get environmentHostApprove => 'Genehmigen';

  @override
  String get environmentHostApproveNeedsAdmin =>
      'Genehmige sie als Workspace-Admin: Nur die Kopie eines Admins zeigt geheime Werte, und beim Genehmigen werden sie zurückgespeichert.';

  @override
  String get environmentHostUnapproved =>
      'Der Serverinhaber hat diese Umgebung noch nicht genehmigt, daher kann sie auf diesem Server nicht laufen.';

  @override
  String get environmentHostUnapprovedOwner =>
      'Du hast diese Umgebung noch nicht genehmigt. Sie läuft auf diesem Server und startet, sobald du ihre Definition genehmigst.';

  @override
  String get environmentHostApprovalReview => 'Prüfen und genehmigen';

  @override
  String spaceAccessNeedsSignIn(String provider) {
    return 'Melde dich bei $provider an, um diesen Space zu öffnen.';
  }

  @override
  String spaceAccessForgeCannotRead(String forge) {
    return 'Dein $forge-Konto kann ein Repository nicht lesen, das dieser Space verwendet.';
  }

  @override
  String get spaceAccessForgeCannotReadUnnamed =>
      'Dein Forge-Konto kann ein Repository nicht lesen, das dieser Space verwendet.';

  @override
  String get spaceAccessNoGrant =>
      'Du hast keinen Lesezugriff auf ein Repository, das dieser Space verwendet. Ein Workspace-Admin kann ihn freigeben.';

  @override
  String get spaceAccessFailed => 'Dieser Space konnte nicht geöffnet werden.';

  @override
  String get contextExplorerRefused =>
      'Die Kontextaufschlüsselung ist in dieser Sitzung nicht verfügbar.';

  @override
  String get repoLinkForgeRemoteRequired =>
      'Ein verknüpftes Repository braucht sowohl einen Eigentümer als auch einen Repository-Namen.';

  @override
  String get repoCodeNoReadGrant =>
      'Du hast keinen Lesezugriff auf dieses Repository. Ein Workspace-Admin kann ihn freigeben.';

  @override
  String get repoCodeNoWriteGrant =>
      'Du kannst dieses Repository lesen, aber nicht ändern. Ein Workspace-Admin kann Schreibzugriff freigeben.';

  @override
  String get repoCodeNoReviewGrant =>
      'Du kannst dieses Repository lesen, aber nicht prüfen. Ein Workspace-Admin kann Review-Zugriff freigeben.';

  @override
  String get rigWatchOnlyBadge => 'Nur ansehen';

  @override
  String get rigWatchOnlyHint =>
      'Du kannst diesen Computer ansehen. Ihn steuern, seine Ports weiterleiten, etwas hineinkopieren oder Dateien darauf ablegen erfordert Schreibzugriff auf alle Repositories in diesem Space.';

  @override
  String get rigStartNeedsWrite =>
      'Einen Computer hier zu starten erfordert Schreibzugriff auf alle Repositories in diesem Space. Ein Workspace-Admin kann ihn freigeben.';

  @override
  String get rigViewRefused =>
      'Du kannst diesen Computer nicht ansehen. Er gehört zu einem Space, auf den du keinen Lesezugriff hast.';

  @override
  String get rigPortsWatchOnly =>
      'Das Ändern dieser Ports erfordert Schreibzugriff auf alle Repositories in diesem Space.';

  @override
  String get rigHolderOnly =>
      'Nur die Person, für die dieser Computer geöffnet wurde, kann ihn steuern. Er verwendet deren eigene Anmeldungen.';

  @override
  String get rigHolderOnlyHint =>
      'Du kannst diesen Computer ansehen. Er verwendet die Anmeldungen der Person, für die er geöffnet wurde. Deshalb kann nur sie ihn steuern, seine Ports weiterleiten, etwas hineinkopieren oder Dateien darauf ablegen.';

  @override
  String get refusalStorageBusy =>
      'Die Datenbank des Servers ist gerade ausgelastet. Versuche es gleich noch einmal.';

  @override
  String get refusalStorageFull =>
      'Auf dem Server ist kein Speicherplatz mehr frei, daher kann nichts gespeichert werden. Der Serverinhaber muss Platz schaffen.';

  @override
  String get refusalStorageDamaged =>
      'Die Daten dieses Arbeitsbereichs sind beschädigt. Der Serverinhaber muss sie aus einer Sicherung wiederherstellen.';

  @override
  String get refusalStorageReadOnly =>
      'Dieser Arbeitsbereich ist nur lesbar, bis der Serverinhaber ihn aus einer Sicherung wiederherstellt, daher können keine Änderungen gespeichert werden.';

  @override
  String get refusalStorageNewerSchema =>
      'Diese Daten wurden von einer neueren Version des Servers geschrieben. Aktualisiere den Server und versuche es dann erneut.';

  @override
  String get refusalStorageForeignFile =>
      'Der Server hat eine Datenbankdatei gefunden, die er nicht selbst geschrieben hat. Der Serverinhaber muss den Datenordner des Servers prüfen.';

  @override
  String get refusalWorkspaceDeleted => 'Dieser Arbeitsbereich wurde gelöscht.';

  @override
  String get refusalIdempotencyInProgress =>
      'Diese Anfrage wird noch verarbeitet. Warte, bis sie fertig ist, und prüfe dann das Ergebnis.';

  @override
  String get refusalImportMissingSource =>
      'Unter diesem Pfad auf dem Server liegt keine Datei. Es wurde nichts ersetzt.';

  @override
  String get refusalImportDamaged =>
      'Diese Datei ist beschädigt und kann nicht wiederhergestellt werden. Es wurde nichts ersetzt.';

  @override
  String get refusalImportChecksumMismatch =>
      'Diese Datei stimmt nicht mit der Prüfsumme überein, die in der Sicherung vermerkt ist. Sie wurde daher möglicherweise verändert oder beschädigt. Es wurde nichts ersetzt.';

  @override
  String get refusalImportNewerSchema =>
      'Diese Datei wurde von einer neueren Version des Servers geschrieben. Aktualisiere den Server, um sie wiederherzustellen. Es wurde nichts ersetzt.';

  @override
  String get refusalImportForeignFile =>
      'Diese Datei ist keine Arbeitsbereichsdatenbank. Es wurde nichts ersetzt.';

  @override
  String get refusalImportSchemaMismatch =>
      'Diese Datei konnte nicht in das Format dieses Servers überführt werden. Es wurde nichts ersetzt.';

  @override
  String get refusalImportRouteConflict =>
      'Diese Datei enthält Verknüpfungen, die zu einem anderen Arbeitsbereich auf diesem Server gehören. Würde sie wiederhergestellt, gingen diese Verknüpfungen auf sie über. Es wurde nichts ersetzt.';

  @override
  String get workspaceReadOnlyBannerTitle =>
      'Dieser Arbeitsbereich ist nur lesbar';

  @override
  String get workspaceReadOnlyBannerBody =>
      'Seine Daten haben eine Integritätsprüfung nicht bestanden, daher können keine Änderungen gespeichert werden. Alles bleibt lesbar. Der Serverinhaber kann ihn aus einer Sicherung wiederherstellen.';

  @override
  String get workspaceReadOnlyBannerOwnerBody =>
      'Seine Daten haben eine Integritätsprüfung nicht bestanden, daher können keine Änderungen gespeichert werden. Alles bleibt lesbar. Stelle ihn aus einer Sicherung wieder her, damit er wieder beschreibbar ist.';

  @override
  String get workspaceReadOnlyBannerAction => 'Sicherungen öffnen';

  @override
  String get serverNoticesLabel => 'Braucht deine Aufmerksamkeit';

  @override
  String get serverNoticeReadOnlyStatus => 'Nur lesen';

  @override
  String serverNoticeSince(String time) {
    return 'Seit $time';
  }

  @override
  String get serverNoticeReadOnlyBody =>
      'Seine Datenbank hat eine Integritätsprüfung nicht bestanden, daher ist sie nur lesbar und lehnt jede Änderung ab. Stelle sie unten in den Listen aus einer Sicherung wieder her; ihre letzte intakte Kopie bleibt bis dahin erhalten.';

  @override
  String get serverNoticeDetails => 'Details';

  @override
  String get backupSnapshotUnverified => 'Nicht überprüfbar';

  @override
  String get backupSnapshotUnverifiedNote =>
      'Diese Momentaufnahme kann nicht überprüft werden. Sie wurde nie abgeschlossen oder entstand, bevor Momentaufnahmen Prüfsummen erfassten. Deshalb kann sie nicht die gesamte Installation wiederherstellen. Die Arbeitsbereichsdateien darin lassen sich aber einzeln wiederherstellen.';

  @override
  String get backupSnapshotLastGoodCopy => 'Letzte intakte Kopie';

  @override
  String get backupSnapshotLastGoodCopyNote =>
      'Sie bleibt erhalten, weil sie die letzte intakte Kopie eines beschädigten Arbeitsbereichs enthält. Die Bereinigung lässt sie unangetastet, bis dieser Arbeitsbereich wiederhergestellt ist.';

  @override
  String get backupDeleteLastGoodCopyDescription =>
      'Dies ist die letzte intakte Kopie eines beschädigten Arbeitsbereichs. Wenn du sie löschst, gibt es nichts mehr, aus dem dieser Arbeitsbereich wiederhergestellt werden kann.';

  @override
  String backupRestoreHeldBack(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count Berechtigungen wurden zur Prüfung zurückgehalten. Sie stehen oben auf dieser Seite.',
      one:
          '1 Berechtigung wurde zur Prüfung zurückgehalten. Sie steht oben auf dieser Seite.',
    );
    return '$_temp0';
  }

  @override
  String get importHoldsLabel =>
      'Aus wiederhergestellten Kopien zurückgehalten';

  @override
  String get importHoldsExplainer =>
      'Eine wiederhergestellte Kopie kann auf diesem Server aus eigenem Recht nichts gewähren. Diese Berechtigungen waren darin enthalten: Akzeptiere eine, um sie erneut zu gewähren, oder lehne sie ab, um sie zu verwerfen.';

  @override
  String importHoldPolicyAllow(String action) {
    return 'Agenten dürfen ohne Genehmigung Folgendes: $action';
  }

  @override
  String importHoldPolicyPrompt(String action) {
    return 'Agenten dürfen Folgendes, sobald eine Person es genehmigt: $action';
  }

  @override
  String importHoldCommand(String command) {
    return 'Befehle ausführen, die mit $command beginnen';
  }

  @override
  String get importHoldScopeWorkspace => 'Überall in diesem Arbeitsbereich';

  @override
  String importHoldScopeSpace(String space) {
    return 'Im Bereich $space';
  }

  @override
  String importHoldScopeAgent(String agent) {
    return 'Für Agent $agent';
  }

  @override
  String importHoldSandboxExec(String path) {
    return 'Sandboxes dürfen $path ausführen';
  }

  @override
  String importHoldRepoWrite(String person, String repo) {
    return '$person darf $repo ändern';
  }

  @override
  String importHoldRepoReview(String person, String repo) {
    return '$person darf Pull Requests in $repo prüfen';
  }

  @override
  String importHoldRepoOther(String person, String repo, String level) {
    return '$person erhält $level-Zugriff auf $repo';
  }

  @override
  String importHoldMemberRole(String person, String role) {
    return '$person erhält die Rolle $role';
  }

  @override
  String importHoldInvite(String role) {
    return 'Eine offene Einladung mit der Rolle $role';
  }

  @override
  String importHoldInviteWithRepos(int count, String role) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Eine offene Einladung mit der Rolle $role und Prüf- oder Schreibzugriff auf $count Repositories',
      one:
          'Eine offene Einladung mit der Rolle $role und Prüf- oder Schreibzugriff auf 1 Repository',
    );
    return '$_temp0';
  }

  @override
  String get importHoldUnknown =>
      'Eine Berechtigung, die diese Version der App nicht beschreiben kann';

  @override
  String importHoldRestoredAt(String time) {
    return 'Wiederhergestellt $time';
  }

  @override
  String get importHoldAccept => 'Akzeptieren';

  @override
  String get importHoldDismiss => 'Ablehnen';

  @override
  String get importHoldAcceptTitle => 'Diese Berechtigung gewähren?';

  @override
  String importHoldAcceptBody(String permission) {
    return '$permission\n\nWenn du akzeptierst, wird sie sofort auf dem Server gewährt.';
  }

  @override
  String get importHoldAccepted => 'Berechtigung gewährt.';

  @override
  String get importHoldNotApplied =>
      'Nichts wurde gewährt: Wer oder was dafür vorgesehen war, ist nicht mehr in diesem Arbeitsbereich.';

  @override
  String get mcpWorkspaceServers => 'Workspace-MCP-Server';

  @override
  String get mcpWorkspaceServersDescription =>
      'Jeder Agentenlauf in diesem Workspace erhält die Tools dieser Server, sowohl in Claude Code als auch im integrierten Harness. Control Center verbindet sich mit jedem Server und leitet seine Tools weiter.';

  @override
  String get mcpWorkspaceServersAdminsOnly =>
      'Nur Workspace-Admins können die MCP-Server dieses Workspaces sehen und ändern.';

  @override
  String get mcpWorkspaceServersUnavailable =>
      'Workspace-MCP-Server sind auf dem verbundenen Server nicht verfügbar.';

  @override
  String get mcpWorkspaceServersEmpty => 'Noch keine Workspace-MCP-Server';

  @override
  String get mcpWorkspaceServersEmptyDescription =>
      'Füge einen Server hinzu, damit jeder Agentenlauf in diesem Workspace seine Tools erhält.';

  @override
  String get mcpAddServer => 'Server hinzufügen';

  @override
  String get mcpStatusAwaitingApproval => 'Wartet auf Freigabe';

  @override
  String get mcpPublicAddressesOnly => 'Nur öffentliche Adressen';

  @override
  String get mcpApproveServer => 'Freigeben';

  @override
  String get mcpApprovalStdioOwner =>
      'Dieser Server führt einen Befehl auf dem Serverhost als Benutzer des Servers aus. Er startet erst, wenn du ihn freigibst.';

  @override
  String get mcpApprovalStdioMember =>
      'Dieser Server führt einen Befehl auf dem Serverhost aus, daher startet er erst, wenn der Serverinhaber ihn freigibt.';

  @override
  String get mcpApprovalRemoteOwner =>
      'Dieser Server kann nur öffentliche Adressen erreichen. Gib ihn frei, damit er auch das private Netzwerk des Hosts erreichen kann, etwa localhost und das lokale Netzwerk.';

  @override
  String get mcpApprovalRemoteMember =>
      'Dieser Server kann nur öffentliche Adressen erreichen, bis der Serverinhaber ihn freigibt.';

  @override
  String get mcpServersSettingsSubtitle =>
      'Der integrierte MCP-Server und die MCP-Server, deren Tools Agentenläufe in diesem Workspace erhalten.';

  @override
  String get mcpPersonalServers => 'Deine MCP-Server';

  @override
  String get mcpPersonalServersDescription =>
      'Nur du siehst diese Server, und nur die Agentenläufe, die du in diesem Workspace startest, erhalten ihre Tools.';

  @override
  String get mcpPersonalServersUnavailable =>
      'Deine eigenen MCP-Server sind auf dem verbundenen Server nicht verfügbar.';

  @override
  String get mcpPersonalServersEmpty => 'Noch keine eigenen MCP-Server';

  @override
  String get mcpPersonalServersEmptyDescription =>
      'Füge einen Server hinzu, damit die Läufe, die du in diesem Workspace startest, seine Tools erhalten.';

  @override
  String get mcpServerEditorPersonalOwner =>
      'Nur die Läufe, die du in diesem Workspace startest, nutzen ihn. Als Serverinhaber gibst du ihn mit dem Speichern frei.';

  @override
  String get mcpServerEditorPersonalMember =>
      'Nur die Läufe, die du in diesem Workspace startest, nutzen ihn. Er erreicht nur öffentliche Adressen.';

  @override
  String get mcpServerSignInNeeded =>
      'Melde dich an, um die Tools dieses Servers zu nutzen.';

  @override
  String get mcpServerSignIn => 'Anmelden';

  @override
  String mcpServerSignInTitle(String name) {
    return 'Bei $name anmelden';
  }

  @override
  String mcpServerSignInWrongCode(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Noch $count Versuche.',
      one: 'Noch 1 Versuch.',
    );
    return 'Das ist nicht der Code, den dein Browser angezeigt hat. $_temp0';
  }

  @override
  String get mcpServerSignInEnded =>
      'Es hat zu lange gedauert, es wurde abgelehnt oder es wurden zu viele falsche Codes eingegeben. Starte die Anmeldung neu, um eine neue Anmeldeseite zu erhalten.';

  @override
  String get mcpServerSignInStartAgain => 'Neu starten';

  @override
  String mcpServerSignedIn(String name) {
    return 'Bei $name angemeldet.';
  }

  @override
  String get mcpRemoveServer => 'Server entfernen';

  @override
  String mcpRemoveServerTitle(String name) {
    return '$name entfernen?';
  }

  @override
  String get mcpRemoveServerBody =>
      'Agentenläufe verlieren die Tools dieses Servers, und seine gespeicherten geheimen Werte werden gelöscht.';

  @override
  String mcpServerEnabledToggle(String name) {
    return '$name ein- oder ausschalten';
  }

  @override
  String get mcpServerEditorAddTitle => 'MCP-Server hinzufügen';

  @override
  String mcpServerEditorEditTitle(String name) {
    return '$name bearbeiten';
  }

  @override
  String get mcpServerNameHelper =>
      'Buchstaben, Ziffern, Bindestriche und Unterstriche. Agenten sehen die Tools unter diesem Namen.';

  @override
  String get mcpServerNameInvalid =>
      'Verwende bis zu 24 Buchstaben, Ziffern, Bindestriche oder Unterstriche, beginnend mit einem Buchstaben oder einer Ziffer.';

  @override
  String get mcpServerNameTaken =>
      'Hier hat bereits ein anderer Server diesen Namen.';

  @override
  String get mcpServerTransportLabel => 'Transportart';

  @override
  String get mcpServerTransportStdio => 'Befehl';

  @override
  String get mcpServerTransportHttp => 'HTTP';

  @override
  String get mcpServerTransportSse => 'SSE';

  @override
  String get mcpServerCommandLabel => 'Befehl';

  @override
  String get mcpServerCommandRequired => 'Gib den auszuführenden Befehl ein.';

  @override
  String get mcpServerArgsLabel => 'Argumente';

  @override
  String get mcpServerArgsHelper => 'Ein Argument pro Zeile.';

  @override
  String get mcpServerUrlLabel => 'URL';

  @override
  String get mcpServerUrlInvalid =>
      'Gib eine http- oder https-URL ohne Benutzername, Passwort oder #fragment ein.';

  @override
  String get mcpServerEnvLabel => 'Umgebungsvariablen';

  @override
  String get mcpServerHeadersLabel => 'Header';

  @override
  String get mcpServerOauthClientTitle => 'OAuth-Client';

  @override
  String get mcpServerOauthClientDescription =>
      'Nur für Server, die nur einen vorab bei ihnen registrierten Client anmelden. Leer lassen, dann registriert sich Control Center selbst.';

  @override
  String get mcpServerOauthClientSecretStored =>
      'Ein Client-Secret ist gespeichert. Gib ein neues ein, um es zu ersetzen.';

  @override
  String get mcpServerOauthClientInvalid =>
      'Gib eine Client-ID ohne Leerzeichen ein. Ein Client-Secret braucht eine Client-ID.';

  @override
  String get mcpServerRegistrationRefused =>
      'Dieser Server meldet nur Clients an, die vorab bei ihm registriert wurden. Bearbeite den Server und gib eine OAuth-Client-ID ein.';

  @override
  String get mcpServerSecretsDescription =>
      'Werte werden als Geheimnisse gespeichert und nie wieder angezeigt.';

  @override
  String get mcpServerHeadersExample =>
      'Zum Beispiel ein Authorization-Header mit einem Bearer-Token.';

  @override
  String get mcpServerEnvAdd => 'Variable hinzufügen';

  @override
  String get mcpServerHeaderAdd => 'Header hinzufügen';

  @override
  String get mcpServerSecretValueHint => 'Wert';

  @override
  String get mcpServerSecretNewValueHint => 'Neuer Wert';

  @override
  String get mcpServerSecretReplace => 'Wert ersetzen';

  @override
  String get mcpServerSecretUndo => 'Rückgängig';

  @override
  String get mcpServerSecretRemovedOnSave => 'Wird beim Speichern entfernt';

  @override
  String mcpServerEnvNameInvalid(String name) {
    return '$name ist kein gültiger Variablenname. Verwende Buchstaben, Ziffern und Unterstriche, nicht beginnend mit einer Ziffer.';
  }

  @override
  String mcpServerHeaderNameInvalid(String name) {
    return '$name kann nicht gesetzt werden. Verwende einen gültigen Headernamen, den die Verbindung nicht selbst verwaltet.';
  }

  @override
  String get mcpServerTransportDropsValues =>
      'Ein Wechsel des Transports entfernt die gespeicherten Werte.';

  @override
  String get mcpServerEnabledDescription =>
      'Wenn ausgeschaltet, wird der Server nicht gestartet und Agenten sehen seine Tools nicht.';

  @override
  String get mcpServerEditorStdioMember =>
      'Er läuft auf dem Serverhost, daher startet er erst, wenn der Serverinhaber ihn freigibt. Eine Änderung der Startweise erfordert erneut eine Freigabe.';

  @override
  String get mcpServerEditorRemoteMember =>
      'Er erreicht nur öffentliche Adressen, bis der Serverinhaber ihn freigibt. Eine Änderung der Verbindungsweise erfordert erneut eine Freigabe.';

  @override
  String get mcpServerEditorStdioOwner =>
      'Er läuft auf dem Serverhost als Benutzer des Servers. Speichern gibt ihn frei.';

  @override
  String get mcpServerEditorRemoteOwner =>
      'Speichern gibt ihn frei, damit er auch das private Netzwerk des Hosts erreichen kann.';

  @override
  String get mcpServerRefusedInvalid =>
      'Control Center konnte diesen Server nicht speichern. Prüfe seine Einstellungen und versuche es erneut.';

  @override
  String get mcpServerNotFound =>
      'Dieser Server existiert nicht mehr. Möglicherweise wurde er entfernt.';

  @override
  String get scriptToolCalls => 'Werkzeugaufrufe';

  @override
  String scriptCallCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Aufrufe',
      one: '1 Aufruf',
    );
    return '$_temp0';
  }

  @override
  String scriptCallsRunning(int count) {
    return '$count laufend';
  }

  @override
  String scriptCallsOk(int count) {
    return '$count ok';
  }

  @override
  String scriptCallsFailed(int count) {
    return '$count fehlgeschlagen';
  }

  @override
  String scriptCallsDenied(int count) {
    return '$count abgelehnt';
  }

  @override
  String scriptCallsCancelled(int count) {
    return '$count abgebrochen';
  }

  @override
  String scriptCallsQueued(int count) {
    return '$count in Warteschlange';
  }

  @override
  String scriptCallsSkipped(int count) {
    return '$count übersprungen';
  }

  @override
  String get scriptStepQueued => 'In Warteschlange';

  @override
  String get scriptStepSkipped => 'Übersprungen';

  @override
  String get scriptGroupLoop => 'Schleife';

  @override
  String get scriptGroupEach => 'Für jedes';

  @override
  String get scriptGroupParallel => 'Parallel';

  @override
  String get scriptGroupFunction => 'Funktion';

  @override
  String scriptCallsHidden(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count weitere Aufrufe anzeigen',
      one: '1 weiteren Aufruf anzeigen',
    );
    return '$_temp0';
  }

  @override
  String get scriptCallsUnplaced =>
      'Aufrufe, die im Skript nicht platziert sind';

  @override
  String get scriptToolComputed => 'Werkzeug';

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
      other: '$count Zeilen',
      one: '1 Zeile',
    );
    return '$_temp0';
  }

  @override
  String get scriptStateRunning => 'Läuft';

  @override
  String get scriptStateCompleted => 'Abgeschlossen';

  @override
  String get scriptStateFailed => 'Fehlgeschlagen';

  @override
  String get scriptStateTimedOut => 'Zeit abgelaufen';

  @override
  String get scriptStateCancelled => 'Abgebrochen';

  @override
  String get scriptStateMemoryExceeded => 'Speicherlimit erreicht';

  @override
  String get scriptStateOutputExceeded => 'Zu viel Ausgabe';

  @override
  String get scriptStateSandboxError => 'Sandbox-Fehler';

  @override
  String get scriptStateRefused => 'Abgelehnt';

  @override
  String get transcriptToolDenied => 'Abgelehnt';

  @override
  String get transcriptStatusRunningScript => 'Führt ein Skript aus…';

  @override
  String get scriptOriginLine => 'Von einem Skript, das der Agent ausführt';

  @override
  String get scriptOriginShow => 'Skript anzeigen';

  @override
  String get codeModeTitle => 'Code-Modus';

  @override
  String get codeModeSubtitle =>
      'Agenten können ein kurzes Skript schreiben, das ihre Werkzeuge aufruft, statt sie einzeln aufzurufen.';

  @override
  String get codeModeUnavailable => 'Nicht verfügbar';

  @override
  String codeModeUnavailableNote(String reason) {
    return 'Dieser Server kann keine Skripte ausführen, daher rufen Agenten hier ihre Werkzeuge einzeln auf. Der Server meldet: $reason';
  }

  @override
  String get codeModeNoReason => 'es wurde kein Grund angegeben.';

  @override
  String get codeModeViewExecutions => 'Code-Ausführungen anzeigen';

  @override
  String get codeModeLimitsLabel => 'Grenzwerte';

  @override
  String get codeModeLimitsSubtitle =>
      'Wie lange und wie weit ein Skript gehen darf. Die Standardwerte passen für die meisten Arbeitsbereiche.';

  @override
  String get codeModeLimitsDisclosure => 'Grenzwerte anpassen';

  @override
  String get codeModeLimitsAtDefaults => 'Standard';

  @override
  String codeModeLimitsChangedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count geändert',
      one: '1 geändert',
    );
    return '$_temp0';
  }

  @override
  String get codeModeLimitsUseDefaults => 'Standardwerte verwenden';

  @override
  String get codeModeLimitWallClock => 'Zeit pro Skript';

  @override
  String get codeModeLimitWallClockHelp =>
      'Zeit, in der auf eine Person gewartet wird, zählt nicht.';

  @override
  String get codeModeLimitCpu => 'Prozessorzeit';

  @override
  String get codeModeLimitCpuHelp =>
      'Zeit, die das Skript selbst zum Rechnen braucht.';

  @override
  String get codeModeLimitHeap => 'Speicher';

  @override
  String get codeModeLimitHeapHelp =>
      'Speicher, den das Skript während der Ausführung nutzen darf.';

  @override
  String get codeModeLimitNestedCalls => 'Werkzeugaufrufe pro Skript';

  @override
  String get codeModeLimitNestedCallsHelp =>
      'Aufrufe darüber hinaus werden abgelehnt, und das Skript erfährt den Grund.';

  @override
  String get codeModeLimitInFlight => 'Aufrufe gleichzeitig';

  @override
  String get codeModeLimitInFlightHelp =>
      'Aufrufe, die ein Skript gleichzeitig laufen lassen darf.';

  @override
  String get codeModeLimitOutputTokens => 'Ausgabe, die der Agent liest';

  @override
  String get codeModeLimitOutputTokensHelp =>
      'Längere Ausgaben werden gekürzt; der Agent kann den Rest auf Anfrage lesen.';

  @override
  String codeModeLimitRange(String defaultValue, String min, String max) {
    return 'Standard $defaultValue. Von $min bis $max.';
  }

  @override
  String codeModeLimitOutOfRange(String min, String max) {
    return 'Eine ganze Zahl von $min bis $max eingeben.';
  }

  @override
  String get codeModeSuffixSeconds => 's';

  @override
  String get codeModeSuffixMebibytes => 'MiB';

  @override
  String get codeModeSuffixCalls => 'Aufrufe';

  @override
  String get codeModeSuffixTokens => 'Tokens';

  @override
  String codeModeServerCap(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Dieser Server führt höchstens $count Skripte gleichzeitig aus, über alle Arbeitsbereiche hinweg.',
      one:
          'Dieser Server führt höchstens 1 Skript gleichzeitig aus, über alle Arbeitsbereiche hinweg.',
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
      'Der Server kennt einen dieser Grenzwerte nicht.';

  @override
  String get codeModeRefusedLimitOutOfRange =>
      'Einer dieser Grenzwerte liegt außerhalb dessen, was der Server erlaubt.';

  @override
  String get codeModeRefusedUnknownSetting =>
      'Der Server hat diese Einstellung nicht erkannt.';

  @override
  String get runsPageTitle => 'Läufe';

  @override
  String get runsPageSubtitle =>
      'Jeder Agentenlauf in diesem Workspace, der neueste zuerst: womit er lief, wie er endete und seine Protokolle.';

  @override
  String get runsFilterSpace => 'Bereich';

  @override
  String get runsFilterConversation => 'Konversation';

  @override
  String get runsFilterRole => 'Rolle';

  @override
  String runsFilterChildrenOf(String title) {
    return 'Unterkonversationen von $title';
  }

  @override
  String get runsFilterModel => 'Modell';

  @override
  String get runsFilterStatus => 'Status';

  @override
  String get runsFilterEndReason => 'Wie beendet';

  @override
  String get runsFilterAll => 'Alle';

  @override
  String get runsFilterClear => 'Filter löschen';

  @override
  String get runsEmpty => 'Keine Läufe gefunden';

  @override
  String get runsEmptyDescription =>
      'Läufe erscheinen hier, sobald ein Agent zu arbeiten beginnt.';

  @override
  String get runsLoadOlder => 'Ältere Läufe laden';

  @override
  String get runsAllLoaded => 'Keine älteren Läufe';

  @override
  String runsLoadOlderFailed(String reason) {
    return 'Ältere Läufe konnten nicht geladen werden: $reason';
  }

  @override
  String runsRowLabel(String conversation, String status, String started) {
    return 'Lauf in $conversation, $status, gestartet $started';
  }

  @override
  String get runsDurationRunning => 'Läuft';

  @override
  String get runEndCompleted => 'Abgeschlossen';

  @override
  String get runEndError => 'Fehlgeschlagen';

  @override
  String get runEndStoppedByUser => 'Von einer Person gestoppt';

  @override
  String get runEndBudget => 'Budget erreicht';

  @override
  String get runEndSilence => 'Verstummt';

  @override
  String get runEndUsageLimit => 'Nutzungslimit';

  @override
  String get runEndServerStopped => 'Server gestoppt';

  @override
  String get runEndArchived => 'Beendet: Die Konversation wurde archiviert';

  @override
  String get runDetailBack => 'Alle Läufe';

  @override
  String get runDetailNotFound => 'Dieser Lauf ist nicht verfügbar';

  @override
  String get runDetailStarted => 'Gestartet';

  @override
  String get runDetailEnded => 'Beendet';

  @override
  String get runDetailDuration => 'Dauer';

  @override
  String get runDetailModel => 'Modell';

  @override
  String get runDetailEndReason => 'Wie beendet';

  @override
  String get runDetailConversation => 'Konversation';

  @override
  String get runDetailOpenConversation => 'Konversation öffnen';

  @override
  String get runDetailError => 'Fehler';

  @override
  String get runDetailSummary => 'Zusammenfassung';

  @override
  String get runDetailParent => 'Gestartet von';

  @override
  String get runDetailChildren => 'Von ihm gestartete Läufe';

  @override
  String get runDetailTranscript => 'Transkript';

  @override
  String get runDetailRawLog => 'Rohprotokoll';

  @override
  String get runDetailLogPath => 'Protokolldatei';

  @override
  String get runDetailCopyLogPath => 'Protokollpfad kopieren';

  @override
  String get runDetailNoLog => 'Dieser Lauf hat kein Protokoll geschrieben';

  @override
  String get runDetailLogTrimmed => 'Ältere Zeilen wurden vom Server gekürzt';

  @override
  String get runDetailLogFailed => 'Das Protokoll konnte nicht gelesen werden';

  @override
  String get runDetailRecord => 'Lauf';

  @override
  String get agentsPanelViewLogs => 'Logs anzeigen';

  @override
  String get observabilityRunsButton => 'Läufe';

  @override
  String get paletteRuns => 'Agentenläufe';

  @override
  String get codeExecutionsTitle => 'Code-Ausführungen';

  @override
  String get codeExecutionsSubtitle =>
      'Skripte, die Agenten in diesem Arbeitsbereich ausgeführt haben, mit allen Werkzeugaufrufen.';

  @override
  String get codeExecutionsEmpty =>
      'Hier wurden noch keine Skripte ausgeführt.';

  @override
  String get codeExecutionsEmptyFiltered =>
      'Keine Skripte entsprechen diesen Filtern.';

  @override
  String get codeExecutionsStatusFilter => 'Ergebnis';

  @override
  String get codeExecutionsAllOutcomes => 'Alle Ergebnisse';

  @override
  String codeExecutionsOutcomeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Ergebnisse',
      one: '1 Ergebnis',
    );
    return '$_temp0';
  }

  @override
  String get codeExecutionsScopeRun => 'Skripte aus einem Lauf';

  @override
  String get codeExecutionsScopeConversation =>
      'Skripte aus einer Konversation';

  @override
  String get codeExecutionsShowAll => 'Alle anzeigen';

  @override
  String get codeExecutionUntitled => 'Skript ohne Titel';

  @override
  String get codeExecutionRecord => 'Aufzeichnung';

  @override
  String get codeExecutionBackToList => 'Zurück zu den Code-Ausführungen';

  @override
  String get codeExecutionNotFound =>
      'Diese Code-Ausführung gehört nicht zu diesem Arbeitsbereich. Sie wurde möglicherweise mit ihrem Lauf entfernt.';

  @override
  String get codeExecutionRefusedSpace =>
      'Dieses Skript lief in einem Bereich, der nicht geöffnet werden kann, daher bleibt seine Aufzeichnung verborgen.';

  @override
  String get codeExecutionOpenRecord => 'Aufzeichnung öffnen';

  @override
  String get codeExecutionFactStarted => 'Gestartet';

  @override
  String get codeExecutionFactDuration => 'Dauer';

  @override
  String get codeExecutionFactCalls => 'Werkzeugaufrufe';

  @override
  String get codeExecutionFactSurface => 'Ausgeführt über';

  @override
  String get codeExecutionSurfaceHarness => 'Integrierter Agent';

  @override
  String get codeExecutionSurfaceMcp => 'Externer Agent';

  @override
  String get codeExecutionFactCpu => 'Prozessorzeit';

  @override
  String get codeExecutionFactMemory => 'Speicherspitze';

  @override
  String get codeExecutionOpenConversation => 'Konversation öffnen';

  @override
  String get codeExecutionRunScripts => 'Skripte in diesem Lauf';

  @override
  String get codeExecutionScript => 'Skript';

  @override
  String get codeExecutionConsole => 'Konsole';

  @override
  String get codeExecutionOutputTruncated =>
      'Die Ausgabe wurde gekürzt, damit sie in den gespeicherten Umfang passt.';

  @override
  String get codeExecutionNoPayload =>
      'Das Skript und seine Ausgabe werden nicht mehr gespeichert.';

  @override
  String codeExecutionCallsHeading(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Werkzeugaufrufe',
      one: '1 Werkzeugaufruf',
      zero: 'Werkzeugaufrufe',
    );
    return '$_temp0';
  }

  @override
  String get codeExecutionNoCalls =>
      'Das Skript hat keine Werkzeuge aufgerufen.';

  @override
  String get codeExecutionCallCompleted => 'Abgeschlossen';

  @override
  String get codeExecutionCallFailed => 'Fehlgeschlagen';

  @override
  String get codeExecutionCallDenied => 'Abgelehnt';

  @override
  String get codeExecutionCallCancelled => 'Abgebrochen';

  @override
  String get codeExecutionCallTimedOut => 'Zeit abgelaufen';

  @override
  String get codeExecutionCallUnknownTool => 'Unbekanntes Werkzeug';

  @override
  String get codeExecutionCallInvalidArgs => 'Ungültige Argumente';

  @override
  String get codeExecutionGateAllowed => 'Erlaubt';

  @override
  String get codeExecutionGateApproved => 'Von einer Person genehmigt';

  @override
  String get codeExecutionGateDenied => 'Abgelehnt';

  @override
  String get codeExecutionGateNotReached => 'Nicht geprüft';

  @override
  String codeExecutionCallWaited(String duration) {
    return '$duration auf eine Person gewartet';
  }

  @override
  String get codeExecutionCallArguments => 'Argumente';

  @override
  String get codeExecutionCallResult => 'Ergebnis';

  @override
  String codeExecutionCallResultSize(String size) {
    return '$size zurückgegeben';
  }

  @override
  String codeExecutionBytes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Bytes',
      one: '1 Byte',
    );
    return '$_temp0';
  }

  @override
  String get codeExecutionEndedScriptError =>
      'Das Skript hat einen Fehler ausgelöst, den nichts abgefangen hat.';

  @override
  String codeExecutionEndedScriptErrorNamed(String name) {
    return 'Das Skript hat $name ausgelöst, und nichts hat es abgefangen.';
  }

  @override
  String get codeExecutionEndedStalled =>
      'Das Skript hat auf etwas gewartet, das nie abgeschlossen werden konnte.';

  @override
  String get codeExecutionEndedCpu =>
      'Das Skript hat seine Prozessorzeit aufgebraucht.';

  @override
  String get codeExecutionEndedHeap =>
      'Das Skript hat sein Speicherlimit erreicht.';

  @override
  String get codeExecutionEndedOutput =>
      'Das Skript hat mehr Ausgabe erzeugt, als erlaubt ist.';

  @override
  String get codeExecutionEndedDeadline =>
      'Dem Skript ist die Zeit abgelaufen.';

  @override
  String get codeExecutionEndedCancelled =>
      'Das Skript wurde abgebrochen, bevor es fertig war.';

  @override
  String get codeExecutionEndedShutdown =>
      'Der Server wurde heruntergefahren, während das Skript lief.';

  @override
  String get codeExecutionEndedServerStopped =>
      'Der Server wurde gestoppt, während das Skript lief. Der Eintrag wurde beim nächsten Serverstart geschlossen.';

  @override
  String get codeExecutionEndedInternal =>
      'Das Programm, das Skripte ausführt, ist selbst fehlgeschlagen.';

  @override
  String get codeExecutionEndedStart =>
      'Das Programm, das Skripte ausführt, konnte nicht gestartet werden.';

  @override
  String get codeExecutionEndedLockdown =>
      'Das Programm, das Skripte ausführt, konnte sich nicht vollständig absichern, daher wurde das Skript nicht ausgeführt.';

  @override
  String get codeExecutionEndedExited =>
      'Das Programm, das Skripte ausführt, wurde beendet, bevor das Skript fertig war.';

  @override
  String get codeExecutionEndedRunnerBrokeRules =>
      'Das Programm, das Skripte ausführt, hat gegen seine Regeln verstoßen und wurde gestoppt.';

  @override
  String get codeExecutionEndedUnresponsive =>
      'Das Programm, das Skripte ausführt, hat nicht mehr reagiert und wurde gestoppt.';

  @override
  String get codeExecutionEndedHostError =>
      'Der Server ist beim Ausführen des Skripts fehlgeschlagen.';

  @override
  String get codeExecutionRunningNote =>
      'Läuft noch. Die Werkzeugaufrufe erscheinen hier, sobald sie fertig sind, und das Ergebnis, wenn es endet.';

  @override
  String codeModeServerWorkspaceShare(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Die Skripte eines Arbeitsbereichs nutzen höchstens $count davon.',
      one: 'Die Skripte eines Arbeitsbereichs nutzen höchstens 1 davon.',
    );
    return '$_temp0';
  }

  @override
  String get wakeOriginGoal => 'Ziel';

  @override
  String get wakeOriginGoalCheck => 'Zielprüfung';

  @override
  String get wakeOriginGoalReview => 'Ziel-Review';

  @override
  String get wakeOriginSchedule => 'Zeitplan';

  @override
  String get wakeOriginWatch => 'Überwachung';

  @override
  String wakeOriginReplyFrom(String source, String agent) {
    String _temp0 = intl.Intl.selectLogic(source, {
      'parent': 'Antwort von der übergeordneten Konversation',
      'other': 'Antwort von $agent',
    });
    return '$_temp0';
  }

  @override
  String get wakeOriginReply => 'Antwort';

  @override
  String wakeOriginMessageFrom(String source, String agent) {
    String _temp0 = intl.Intl.selectLogic(source, {
      'parent': 'Nachricht von der übergeordneten Konversation',
      'other': 'Nachricht von $agent',
    });
    return '$_temp0';
  }

  @override
  String get wakeOriginMessage => 'Nachricht';

  @override
  String wakeOriginWorkFinishedBy(String source, String agent) {
    String _temp0 = intl.Intl.selectLogic(source, {
      'parent': 'Fertige Arbeit von der übergeordneten Konversation',
      'other': 'Fertige Arbeit von $agent',
    });
    return '$_temp0';
  }

  @override
  String get wakeOriginWorkFinished => 'Fertige Arbeit';

  @override
  String get wakeOriginLimitReset => 'Nutzungslimit zurückgesetzt';

  @override
  String get wakeOriginRecovery => 'Wiederherstellung';

  @override
  String get wakeOriginAssignment => 'Zuweisung';

  @override
  String get wakeOriginPipelineStep => 'Pipeline-Schritt';

  @override
  String get wakeOriginImprovementReview => 'Verbesserungs-Review';

  @override
  String get wakeKindStopped =>
      'Zurückgehalten, weil eine Person den Lauf gestoppt hat.';

  @override
  String get wakeKindAttempts => 'Die Zustellung ist dreimal fehlgeschlagen.';

  @override
  String get wakeKindAgentDeleted => 'Die Konversation existiert nicht mehr.';

  @override
  String get wakeKindAgentNotDispatchable =>
      'Die Unterkonversation wurde geschlossen.';

  @override
  String get wakeKindConversationArchived =>
      'Die Konversation wurde archiviert.';

  @override
  String get wakeKindPersonRemoved =>
      'Die Person, für die er handelt, hat den Workspace verlassen.';

  @override
  String get wakeKindBudgetBlocked => 'Ein Budget blockiert einen Lauf.';

  @override
  String get wakeKindTakeOver => 'Eine Person hat den Worktree übernommen.';

  @override
  String get wakeKindRateCapConversation =>
      'Diese Konversation hat in der letzten Stunde 30 Läufe durch Weckrufe gestartet.';

  @override
  String get wakeKindRateCapWorkspace =>
      'Dieser Workspace hat in der letzten Stunde 300 Läufe durch Weckrufe gestartet.';

  @override
  String get wakeKindLiveRunNoInput =>
      'Der laufende Lauf des Agenten hier nimmt keine Eingaben an.';

  @override
  String get wakeKindLiveRunOtherOptions =>
      'Der laufende Lauf des Agenten hier arbeitet anders, daher startet dies danach einen eigenen Lauf.';

  @override
  String get wakeKindLiveRunOtherPerson =>
      'Der laufende Lauf des Agenten hier handelt für eine andere Person, daher startet dies danach einen eigenen Lauf.';

  @override
  String get wakeKindDispatchRefused => 'Der Lauf konnte nicht starten.';

  @override
  String get wakeKindSandboxUnavailable =>
      'Für einen Lauf im Nur-Lesen-Modus ist keine Sandbox verfügbar.';

  @override
  String get wakeKindReadOnlyUnavailable =>
      'Das Backend dieses Agenten kann einen Lauf nicht im Nur-Lesen-Modus halten.';

  @override
  String get wakeKindServerStopped =>
      'Ein Neustart des Servers hat den Lauf gestoppt.';

  @override
  String get wakeKindServerRestarted =>
      'Der Server wurde während eines Laufs einer Person neu gestartet.';

  @override
  String get wakeKindGuardFailed =>
      'Eine Prüfung vor der Zustellung ist fehlgeschlagen.';

  @override
  String get wakeKindLimit =>
      'Wartet, bis das Nutzungslimit des Anbieters zurückgesetzt ist.';

  @override
  String get wakeKindLimitRunLive =>
      'Wartet, bis der Lauf am Nutzungslimit endet.';

  @override
  String get wakeKindWakeMissed => 'Verpasst, während der Server nicht lief.';

  @override
  String get wakeKindPipelineRunEnded => 'Sein Pipeline-Run ist beendet.';

  @override
  String get wakeKindGoalEnded => 'Sein Ziel ist beendet.';

  @override
  String get wakeKindGoalBudgetExhausted =>
      'Sein Ziel hat sein Budget aufgebraucht.';

  @override
  String get wakeKindGoalReviewStale =>
      'Das Ziel hat sich seit der Anfrage für dieses Review geändert.';

  @override
  String get wakeKindGoalPaused => 'Sein Ziel ist pausiert.';

  @override
  String get wakeKindGoalHeld => 'Sein Ziel ist zurückgehalten.';

  @override
  String get wakeKindGoalStopped => 'Sein Ziel wurde gestoppt.';

  @override
  String get wakeKindAskSettled =>
      'Die Frage, die er beantwortet, ist bereits entschieden.';

  @override
  String get wakeKindRuleEnded => 'Sein Zeitplan ist beendet.';

  @override
  String get wakeKindUnknown =>
      'Aus einem Grund, den diese Version nicht benennt:';

  @override
  String wakeStripHeader(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Weckrufe warten',
      one: '1 Weckruf wartet',
    );
    return '$_temp0';
  }

  @override
  String wakeStripDue(String time) {
    return 'Fällig $time';
  }

  @override
  String get wakeStripDueNow => 'Jetzt fällig';

  @override
  String get wakeStripHeld => 'Zurückgehalten';

  @override
  String wakeStripExpires(String time) {
    return 'Läuft ab $time';
  }

  @override
  String wakeStripAttempt(int attempt) {
    return 'Versuch $attempt';
  }

  @override
  String get wakeStripCancel => 'Weckruf abbrechen';

  @override
  String get wakeStripDeliverNow => 'Jetzt zustellen';

  @override
  String get wakeStripResume => 'Fortsetzen';

  @override
  String get wakeStripDismiss => 'Verwerfen';

  @override
  String get wakeStripResumeAll => 'Alle fortsetzen';

  @override
  String get wakeStripResumeOnlyTheirs =>
      'Nur die Person, deren Lauf das ist, kann ihn fortsetzen.';

  @override
  String get wakeReceiptStarted => 'Ein Lauf wurde gestartet.';

  @override
  String get wakeReceiptPushed => 'An den laufenden Lauf übergeben.';

  @override
  String wakeReceiptWaiting(String reason) {
    return 'Wartet noch. $reason';
  }

  @override
  String wakeReceiptSkipped(String reason) {
    return 'Nicht zugestellt. $reason';
  }

  @override
  String get wakeReceiptDuplicate => 'Bereits zugestellt.';

  @override
  String wakeReleased(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Weckrufe fortgesetzt.',
      one: '1 Weckruf fortgesetzt.',
      zero: 'Nichts wurde fortgesetzt.',
    );
    return '$_temp0';
  }

  @override
  String get wakeRefusalNotYours =>
      'Dieser Weckruf handelt für eine andere Person. Nur sie kann ihn zustellen oder fortsetzen.';

  @override
  String get wakeRefusalSettled => 'Dieser Weckruf ist bereits erledigt.';

  @override
  String heldSteeringHeader(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count zurückgehaltene Nachrichten',
      one: '1 zurückgehaltene Nachricht',
    );
    return '$_temp0';
  }

  @override
  String get heldSteeringResume => 'Zurückgehaltene Nachrichten senden';

  @override
  String get heldSteeringDelete => 'Zurückgehaltene Nachricht löschen';

  @override
  String heldSteeringReleased(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count zurückgehaltene Nachrichten gesendet.',
      one: '1 zurückgehaltene Nachricht gesendet.',
      zero: 'Nichts war zurückgehalten.',
    );
    return '$_temp0';
  }

  @override
  String workFeedWoke(int count, String who, String agent) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.selectLogic(who, {
      'checker': 'Checker für $countString wartende Einträge geweckt',
      'unnamed':
          'Agent dieser Konversation für $countString wartende Einträge geweckt',
      'other': '$agent für $countString wartende Einträge geweckt',
    });
    String _temp1 = intl.Intl.selectLogic(who, {
      'checker': 'Checker geweckt',
      'unnamed': 'Agent dieser Konversation geweckt',
      'other': '$agent geweckt',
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
      'checker': 'Ein Weckruf für den Checker wurde nicht zugestellt.',
      'unnamed':
          'Ein Weckruf für den Agenten dieser Konversation wurde nicht zugestellt.',
      'other': 'Ein Weckruf für $agent wurde nicht zugestellt.',
    });
    return '$_temp0';
  }

  @override
  String workFeedWakeMissed(String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'checker':
          'Ein Weckruf für den Checker wurde verpasst, während der Server nicht lief.',
      'unnamed':
          'Ein Weckruf für den Agenten dieser Konversation wurde verpasst, während der Server nicht lief.',
      'other':
          'Ein Weckruf für $agent wurde verpasst, während der Server nicht lief.',
    });
    return '$_temp0';
  }

  @override
  String workFeedScheduleCreated(String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'unnamed': 'Zeitplan für den Agenten dieser Konversation eingerichtet.',
      'other': 'Zeitplan für $agent eingerichtet.',
    });
    return '$_temp0';
  }

  @override
  String workFeedScheduleEnded(String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'unnamed':
          'Der Zeitplan für den Agenten dieser Konversation ist beendet.',
      'other': 'Der Zeitplan für $agent ist beendet.',
    });
    return '$_temp0';
  }

  @override
  String get workFeedOpenSchedule => 'Zeitplan öffnen';

  @override
  String workFeedNoteFromAgent(String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'unnamed':
          'Der Agent dieser Konversation hat sich in eigenen Worten diese Notiz hinterlassen:',
      'other': '$agent hat sich in eigenen Worten diese Notiz hinterlassen:',
    });
    return '$_temp0';
  }

  @override
  String get workFeedNoteFromPerson =>
      'Eine Erinnerung, die eine Person gesetzt hat:';

  @override
  String workFeedLimitParkHeld(String provider, String time) {
    return 'Pausiert am Nutzungslimit von $provider. Das Limit wird um $time zurückgesetzt.';
  }

  @override
  String workFeedLimitParkPending(String provider, String time) {
    return 'Pausiert am Nutzungslimit von $provider. Wird um $time fortgesetzt.';
  }

  @override
  String workFeedLimitParkResumed(String provider) {
    return 'Nach dem Nutzungslimit von $provider fortgesetzt.';
  }

  @override
  String workFeedLimitParkGone(String provider) {
    return 'Wartet nicht mehr auf das Nutzungslimit von $provider.';
  }

  @override
  String get workFeedLimitParkResume => 'Fortsetzen';

  @override
  String get workFeedLimitParkCancel => 'Abbrechen';

  @override
  String workFeedStillInFlight(String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'unnamed':
          'Nach der Verdichtung an den Agenten dieser Konversation übergebener Stand',
      'other': 'Nach der Verdichtung an $agent übergebener Stand',
    });
    return '$_temp0';
  }

  @override
  String get workFeedShowDetails => 'Details anzeigen';

  @override
  String get workFeedHideDetails => 'Details ausblenden';

  @override
  String get workFeedCommandRefused => 'Der Befehl wurde abgelehnt.';

  @override
  String get wakeRuleEndFired => 'Er lief einmal.';

  @override
  String get wakeRuleEndExpired => 'Er hat sein Enddatum erreicht.';

  @override
  String get wakeRuleEndRunCap => 'Er hat seine Läufe aufgebraucht.';

  @override
  String get wakeRuleEndCostCap => 'Er hat seine Kostengrenze erreicht.';

  @override
  String get wakeRuleEndGoalEnded => 'Sein Ziel ist beendet.';

  @override
  String get wakeRuleEndCancelled => 'Er wurde abgebrochen.';

  @override
  String get wakeRuleEndMemberRemoved =>
      'Seine Person hat den Workspace verlassen.';

  @override
  String get wakeRuleEndInvalidRow =>
      'Seine gespeicherten Einstellungen konnten nicht gelesen werden.';

  @override
  String get wakeRuleRefusalIntervalTooShort =>
      'Das Intervall ist zu kurz. Wähle ein längeres.';

  @override
  String get wakeRuleRefusalTooSoon =>
      'Diese Zeit liegt zu nah. Wähle eine spätere.';

  @override
  String get wakeRuleRefusalLineageEnded =>
      'Diese Kette von Weckrufen hat ihre Läufe oder ihre Zeit aufgebraucht.';

  @override
  String get wakeRuleRefusalWatchTargetUnreadable =>
      'Was hier überwacht werden soll, kannst du nicht lesen.';

  @override
  String get wakeRuleRefusalExpiryRequired =>
      'Gib ein Ende an, zum Beispiel --days 3.';

  @override
  String get wakeRuleRefusalLimitReached =>
      'Diese Konversation hat bereits so viele Zeitpläne, wie erlaubt sind.';

  @override
  String get wakeRuleRefusalInvalidWhen =>
      'Die Zeit kann nicht gelesen werden.';

  @override
  String get wakeRuleRefusalNoteTooLong => 'Die Notiz ist zu lang.';

  @override
  String get wakeRuleRefusalExpiryTooLong =>
      'Das Ende liegt zu weit in der Zukunft.';

  @override
  String get wakeRuleRefusalLimitOutOfRange =>
      'Ein Limit für Läufe, Tage oder Budget liegt außerhalb des zulässigen Bereichs.';

  @override
  String get wakeRuleRefusalNextOutsideLoop =>
      'Nur eine Schleife kann ihren nächsten Zeitpunkt selbst wählen.';

  @override
  String get wakeRuleRefusalWatchRefused => 'Das kann nicht überwacht werden.';

  @override
  String get wakeRuleRefusalRuleEnded => 'Dieser Zeitplan ist bereits beendet.';

  @override
  String get wakeRuleRefusalNotYours =>
      'Dieser Zeitplan gehört einer anderen Person.';

  @override
  String get workRefusalUnknown => 'Der Server hat dies abgelehnt:';

  @override
  String get goalRefusalAlreadyActive =>
      'Diese Konversation hat bereits ein aktives Ziel.';

  @override
  String get goalRefusalNotInReview =>
      'Dieses Ziel wartet nicht auf ein Review.';

  @override
  String get goalRefusalEvidenceIncomplete =>
      'Die Nachweise des Ziels sind unvollständig.';

  @override
  String get goalRefusalClaimPending =>
      'Eine Behauptung, dass es erledigt ist, wird noch geprüft.';

  @override
  String get goalRefusalNotActiveSegment =>
      'Für dieses Ziel läuft kein Abschnitt.';

  @override
  String get goalRefusalNotYours =>
      'Nur die Person, die dieses Ziel gestartet hat, kann das tun.';

  @override
  String get goalRefusalNotPaused => 'Pausiere das Ziel zuerst.';

  @override
  String get goalRefusalContractInvalid =>
      'Der Vertrag des Ziels kann nicht gelesen werden.';

  @override
  String get goalRefusalCommandInvalid =>
      'Dieser /goal-Befehl kann nicht gelesen werden.';

  @override
  String goalCardWorking(int segment) {
    return 'Läuft · Abschnitt $segment';
  }

  @override
  String get goalCardWaiting => 'Wartet auf seinen nächsten Weckruf';

  @override
  String get goalCardVerifying => 'Wird geprüft, ob es erledigt ist';

  @override
  String goalCardLimitUntil(String time) {
    return 'Pausiert am Nutzungslimit · wird um $time fortgesetzt';
  }

  @override
  String get goalCardLimit => 'Pausiert am Nutzungslimit';

  @override
  String get goalCardPerson => 'Braucht eine Person';

  @override
  String get goalCardByPerson => 'Von einer Person pausiert';

  @override
  String get goalCardNeedsReview =>
      'Wartet auf Review: Es sagt, es sei erledigt, und nichts hat das bestätigt';

  @override
  String goalCardSegments(int run, int max) {
    return 'Abschnitt $run von $max';
  }

  @override
  String goalCardSegmentsNoCap(int run) {
    return 'Abschnitt $run';
  }

  @override
  String goalCardMoney(String spent, String cap) {
    return '$spent von $cap';
  }

  @override
  String goalCardTimeLeft(String time) {
    return '$time übrig';
  }

  @override
  String get goalCardOverdue => 'Frist überschritten';

  @override
  String get goalCardDoneMeans => 'Fertig heißt';

  @override
  String get goalCardChecks => 'Prüfungen';

  @override
  String get goalCardCheckPassed => 'Bestanden';

  @override
  String goalCardCheckFailed(int code) {
    return 'Fehlgeschlagen · Exit $code';
  }

  @override
  String get goalCardCheckTimedOut => 'Zeit abgelaufen';

  @override
  String get goalCardCheckNotRerun =>
      'Nicht erneut ausgeführt: nichts hat sich geändert';

  @override
  String get goalCardCheckBroken => 'Kann nicht ausgeführt werden';

  @override
  String get goalCardCheckNotRun => 'Noch nicht ausgeführt';

  @override
  String get goalCardCriterionMet => 'Erfüllt';

  @override
  String get goalCardCriterionUnmet => 'Nicht erfüllt';

  @override
  String get goalCardCriterionCannotTell => 'Nicht beurteilbar';

  @override
  String get goalCardVerdictPass => 'Letzte Prüfung: erledigt';

  @override
  String get goalCardVerdictFail => 'Letzte Prüfung: nicht erledigt';

  @override
  String get goalCardVerdictCannotVerify => 'Letzte Prüfung: nicht beurteilbar';

  @override
  String get goalCardConcerns => 'Bedenken';

  @override
  String goalCardVerifiedBy(String agent) {
    return 'Geprüft von $agent';
  }

  @override
  String get goalCardVerifiedBySelf => 'Selbst geprüft (kein eigener Checker)';

  @override
  String get goalCardClosedByPerson =>
      'Von einer Person ohne bestandene Prüfung abgeschlossen';

  @override
  String get goalCardNoMachineCheck => 'Keine maschinelle Prüfung';

  @override
  String get goalCardAddCheck => 'Prüfung hinzufügen';

  @override
  String get goalCardOpen => 'Ziel öffnen';

  @override
  String get goalCardApprove => 'Abschluss genehmigen';

  @override
  String get goalCardApproveTitle => 'Dieses Ziel als erledigt abschließen?';

  @override
  String get goalCardApproveBody =>
      'Keine Prüfung hat das bestätigt. Du schließt es auf eigene Verantwortung ab, und das Ziel hält fest, dass eine Person es ungeprüft abgeschlossen hat.';

  @override
  String get goalCardApproveConfirm => 'Als erledigt abschließen';

  @override
  String get goalCardResumeNotYours =>
      'Fortsetzen oder das Budget erhöhen darf nur, wer es gestartet hat.';

  @override
  String get goalHoldDetailStalled =>
      'Keine Fortschritte in seinen letzten Abschnitten.';

  @override
  String get goalHoldDetailStalledWaiting =>
      'Wartet nach Abschnitten ohne Fortschritt.';

  @override
  String get goalHoldDetailVerificationFailed =>
      'Die letzte Prüfung ist fehlgeschlagen.';

  @override
  String get goalHoldDetailCannotVerify =>
      'Der Checker konnte nicht beurteilen, ob es erledigt ist.';

  @override
  String get goalHoldDetailSandboxUnavailable =>
      'Für das Ausführen seiner Prüfungen ist keine Sandbox verfügbar.';

  @override
  String get goalHoldDetailCheckerUnavailable =>
      'Sein Checker-Agent ist nicht verfügbar. Wähle einen anderen Checker und setze dann fort.';

  @override
  String get goalHoldDetailCheckBroken =>
      'Diese Prüfung kann nicht ausgeführt werden:';

  @override
  String get goalHoldDetailWakeSkipped =>
      'Sein Weckruf wurde nicht zugestellt.';

  @override
  String get goalHoldDetailClaimPending =>
      'Seine Behauptung, dass es erledigt ist, wartet auf eine Prüfung.';

  @override
  String get goalHoldDetailUnanswered =>
      'Eine Frage oder Genehmigungsanfrage an eine Person blieb unbeantwortet.';

  @override
  String get goalHoldDetailLimitParks =>
      'Es hat die Nutzungslimits zu oft erreicht. Sieh es dir an und setze dann fort.';

  @override
  String get goalHoldDetailInput =>
      'Wartet auf eine Antwort in der Konversation.';

  @override
  String get slashHintGoal =>
      'Auf ein Ziel hinarbeiten, bis es erledigt ist. Optionen: --check, --checker, --fresh, --unattended';

  @override
  String get slashHintLoop =>
      'Eine Aufgabe in festem Intervall oder im Tempo des Agenten wiederholen';

  @override
  String get slashHintSchedule =>
      'Eine Aufgabe später ausführen: in 2h, um 09:00 oder per Cron';

  @override
  String get slashHintRefine =>
      'Die Arbeit in dieser Konversation prüfen und Verbesserungen vorschlagen';

  @override
  String get notifGoalCompleted => 'Ziel erledigt';

  @override
  String get notifGoalFailed => 'Ziel fehlgeschlagen';

  @override
  String get notifGoalCancelled => 'Ziel abgebrochen';

  @override
  String get notifGoalBudgetExhausted => 'Ziel hat sein Budget aufgebraucht';

  @override
  String get notifGoalNeedsReview => 'Ein Ziel wartet auf dein Review';

  @override
  String get notifGoalNeedsPerson => 'Ein Ziel braucht dich';

  @override
  String get notifGoalOnHold => 'Ein Ziel ist zurückgehalten';

  @override
  String get notifWakeRuleEnded => 'Ein Zeitplan ist beendet';

  @override
  String notifWaitingDigest(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Sachen warten auf dich',
      one: '1 Sache wartet auf dich',
    );
    return '$_temp0';
  }

  @override
  String notifImprovementProposed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Verbesserungen wurden vorgeschlagen',
      one: 'Eine Verbesserung wurde vorgeschlagen',
    );
    return '$_temp0';
  }

  @override
  String get notifPipelineRunHeld =>
      'Ein Pipeline-Run ist am Budget zurückgehalten';

  @override
  String notifPipelineRunHeldBody(String spent, String cap) {
    return '$spent von $cap ausgegeben';
  }

  @override
  String get inboxGoalNeedsReview => 'Ziel wartet auf Review';

  @override
  String get inboxGoalNeedsPerson => 'Ziel braucht dich';

  @override
  String get inboxImprovementProposed => 'Verbesserung vorgeschlagen';

  @override
  String get improvementRefusalAlreadyDecided =>
      'Über diesen Vorschlag wurde bereits entschieden.';

  @override
  String get improvementRefusalCampaignRequired =>
      'Diese Änderung hat keine Auswertung gegen den aktuellen Skill bestanden, oder der Skill hat sich geändert, nachdem er gemessen wurde. Führe die Auswertung erneut aus.';

  @override
  String get improvementRefusalChangedSince =>
      'Das Ziel wurde seit dem Vorschlag geändert. Lehne ihn ab und lass den Agenten erneut vorschlagen.';

  @override
  String get improvementRefusalTargetMissing =>
      'Das, was dieser Vorschlag ändert, existiert nicht mehr.';

  @override
  String get improvementRefusalCampaignState =>
      'Die Auswertung kann in ihrem aktuellen Zustand nicht starten oder enden.';

  @override
  String get improvementRefusalReviewCooldown =>
      'Diese Konversation wurde kürzlich geprüft. Versuche es später erneut.';

  @override
  String get improvementRefusalAdminRequired =>
      'Nur ein Workspace-Admin kann über diesen Vorschlag entscheiden.';

  @override
  String get improvementKindMemoryFact => 'Speicher-Fakt';

  @override
  String get improvementKindPolicy => 'Richtlinie';

  @override
  String get improvementKindSkillEdit => 'Skill-Änderung';

  @override
  String get improvementKindSkillNew => 'Neuer Skill';

  @override
  String get improvementScopeRepository => 'Dieses Repository';

  @override
  String get improvementScopeWorkspace => 'Der ganze Workspace';

  @override
  String get improvementStatusProposed => 'Vorgeschlagen';

  @override
  String get improvementStatusAccepted => 'Akzeptiert';

  @override
  String get improvementStatusRejected => 'Abgelehnt';

  @override
  String get improvementStatusRolledBack => 'Zurückgerollt';

  @override
  String get improvementStatusExpired => 'Abgelaufen';

  @override
  String get improvementOperationAdd => 'Fügt hinzu';

  @override
  String get improvementOperationReplace => 'Ersetzt';

  @override
  String get improvementOperationRemove => 'Entfernt';

  @override
  String scheduleTriggerOnce(String time) {
    return 'Einmal, $time';
  }

  @override
  String scheduleTriggerEvery(String interval) {
    return 'Alle $interval';
  }

  @override
  String scheduleTriggerCron(String cron, String zone) {
    return 'Nach dem Zeitplan $cron ($zone)';
  }

  @override
  String get scheduleTriggerSelfPaced =>
      'Wann der Agent entscheidet, 1 bis 60 Minuten auseinander';

  @override
  String get scheduleTriggerPrChecks =>
      'Wenn die Prüfungen des Pull Requests abgeschlossen sind';

  @override
  String scheduleTriggerPrChecksOf(String pr) {
    return 'Wenn die Prüfungen von $pr abgeschlossen sind';
  }

  @override
  String get scheduleTriggerPrReview =>
      'Wenn der Pull Request ein Review oder eine Antwort erhält';

  @override
  String scheduleTriggerPrReviewOf(String pr) {
    return 'Wenn $pr ein Review oder eine Antwort erhält';
  }

  @override
  String get scheduleTriggerPrMerged => 'Wenn der Pull Request gemergt wird';

  @override
  String scheduleTriggerPrMergedOf(String pr) {
    return 'Wenn $pr gemergt wird';
  }

  @override
  String get scheduleTriggerEnvironment =>
      'Wenn eine Aufgabe der Environment endet oder sie bereit ist';

  @override
  String scheduleTriggerTicket(String id) {
    return 'Wenn Ticket $id abgeschlossen ist';
  }

  @override
  String scheduleTriggerPipelineRun(String id) {
    return 'Wenn Pipeline-Run $id endet';
  }

  @override
  String get goalNextWaiting =>
      'Es geht weiter, wenn eintrifft, worauf es wartet.';

  @override
  String get goalNextVerifying =>
      'Wenn Prüfungen und Review abgeschlossen sind, wird es erledigt oder arbeitet weiter.';

  @override
  String get goalNextLimit =>
      'Es wird fortgesetzt, wenn das Nutzungslimit zurückgesetzt wird.';

  @override
  String get goalNextPerson =>
      'Es geht weiter, sobald jemand seine Frage oder Genehmigungsanfrage beantwortet.';

  @override
  String get goalNextByPerson => 'Es bleibt pausiert, bis jemand es fortsetzt.';

  @override
  String get goalNextNeedsReview =>
      'Genehmige es als erledigt oder setze es fort, damit es weiterarbeitet.';

  @override
  String get goalNextWorking =>
      'Es arbeitet Abschnitt für Abschnitt weiter, bis es erledigt ist oder ein Limit erreicht.';

  @override
  String get goalContractAddCheck => 'Prüfung hinzufügen';

  @override
  String goalContractChecksFull(int max) {
    return 'Ein Ziel hat höchstens $max Prüfungen.';
  }

  @override
  String goalContractChecksCount(int count, int max) {
    return '$count von $max Prüfungen';
  }

  @override
  String get goalContractCheckTaskHint =>
      'Name der Environment-Aufgabe, zum Beispiel test';

  @override
  String get goalContractCheckCommandHint => 'Befehl, zum Beispiel make test';

  @override
  String get goalContractCheckWhere => 'Wo sie läuft';

  @override
  String get goalContractCheckInWorktree => 'Im Worktree';

  @override
  String get goalContractCheckInEnvironment => 'Environment-Aufgabe';

  @override
  String get goalContractSecondsSuffix => 's';

  @override
  String goalContractTimeoutRange(int max) {
    return '1 bis $max Sekunden';
  }

  @override
  String get goalContractRemoveCheck => 'Prüfung entfernen';

  @override
  String get goalContractDoneMeans => 'Fertig heißt';

  @override
  String get goalContractDoneMeansHelp =>
      'Jedes Kriterium ist eine Sache, die ein Review bestätigen kann.';

  @override
  String get goalContractCriterionHint =>
      'Die Release Notes listen jede gemergte Änderung';

  @override
  String goalContractCriterionTooLong(int max) {
    return 'Höchstens $max Zeichen.';
  }

  @override
  String get goalContractRemoveCriterion => 'Kriterium entfernen';

  @override
  String get goalContractAddCriterion => 'Kriterium hinzufügen';

  @override
  String goalContractCriteriaFull(int max) {
    return 'Ein Ziel hat höchstens $max Kriterien.';
  }

  @override
  String goalContractCriteriaCount(int count, int max) {
    return '$count von $max Kriterien';
  }

  @override
  String get goalContractChecks => 'Prüfungen';

  @override
  String get goalContractChecksHelp =>
      'Der Server führt diese aus, wenn der Agent sagt, dass er fertig ist. Ein Ziel ohne Prüfung verlässt sich nur auf das Review.';

  @override
  String get goalContractBoundaries => 'Grenzen';

  @override
  String get goalContractBoundariesHint => 'Ändere die öffentliche API nicht';

  @override
  String get goalContractStopWhen => 'Anhalten und fragen, wenn';

  @override
  String get goalContractStopWhenHint => 'Eine Migration würde Daten löschen';

  @override
  String get goalContractEditTitle => 'Bearbeiten, was fertig heißt';

  @override
  String get goalCheckerLabel => 'Checker';

  @override
  String get goalCheckerNone => 'Kein eigener Checker';

  @override
  String get goalCheckerNoneWeaker =>
      'Ohne eigenen Checker prüft der Agent seine eigene Arbeit, was weniger auffängt.';

  @override
  String goalCheckerRecommend(String agent) {
    return 'Zum Beispiel $agent: Ein Checker bei einem anderen Anbieter teilt mit geringerer Wahrscheinlichkeit dieselben blinden Flecken.';
  }

  @override
  String get goalCheckerRecommendGeneric =>
      'Ein Checker bei einem anderen Anbieter als dem des Zielagenten teilt mit geringerer Wahrscheinlichkeit dessen blinde Flecken.';

  @override
  String raiseCapSpentOf(String spent, String cap) {
    return '$spent von $cap ausgegeben.';
  }

  @override
  String get raiseCapNewCap => 'Neue Obergrenze in Dollar';

  @override
  String raiseCapMustExceed(String cap) {
    return 'Gib mehr als $cap ein.';
  }

  @override
  String get raiseCapConfirm => 'Obergrenze erhöhen';

  @override
  String goalPursuedBy(String agent) {
    return 'Verfolgt von $agent';
  }

  @override
  String get goalOpenConversation => 'Konversation öffnen';

  @override
  String goalStarted(String time) {
    return 'Gestartet $time';
  }

  @override
  String get goalStopTitle => 'Dieses Ziel stoppen?';

  @override
  String get goalStopBody =>
      'Der Agent arbeitet endgültig nicht mehr daran. Seine bisherige Arbeit bleibt in der Konversation.';

  @override
  String get goalRaiseBudgetTitle => 'Budget erhöhen und fortsetzen';

  @override
  String get goalRaiseBudgetAction => 'Budget erhöhen';

  @override
  String get goalSectionNow => 'Jetzt';

  @override
  String get goalFactSegments => 'Abschnitte';

  @override
  String get goalFactMoney => 'Ausgegeben';

  @override
  String get goalFactDeadline => 'Frist';

  @override
  String get goalFactNoProgress => 'Ohne Fortschritt';

  @override
  String get goalNoDeadline => 'Keine';

  @override
  String goalDeadlineWithLeft(String time, String left) {
    return '$time, noch $left';
  }

  @override
  String goalNoProgressCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Die letzten $count Abschnitte brachten keinen Fortschritt',
      one: 'Der letzte Abschnitt brachte keinen Fortschritt',
    );
    return '$_temp0';
  }

  @override
  String get goalObjective => 'Zielsetzung';

  @override
  String get goalSectionContract => 'Was fertig heißt';

  @override
  String get goalContractPauseFirst =>
      'Pausiere das Ziel, um zu ändern, was fertig heißt, oder wer es prüft.';

  @override
  String get goalContractEdit => 'Bearbeiten';

  @override
  String get goalCheckerChange => 'Checker ändern';

  @override
  String get goalContractNone =>
      'Noch nichts festgehalten. Der Agent entscheidet, wann es fertig ist.';

  @override
  String get goalCheckerSelf =>
      'Kein eigener Checker: Der Agent prüft seine eigene Arbeit.';

  @override
  String goalCheckerIs(String agent) {
    return 'Geprüft von $agent';
  }

  @override
  String goalCheckWorktree(int seconds) {
    return 'Im Worktree, bis zu $seconds s';
  }

  @override
  String goalCheckEnvironmentTask(int seconds) {
    return 'Environment-Aufgabe, bis zu $seconds s';
  }

  @override
  String get goalSectionVerification => 'Prüfung';

  @override
  String get goalNotVerifiedYet =>
      'Noch nicht geprüft. Der Agent hat nicht gesagt, dass er fertig ist.';

  @override
  String goalVerificationRound(int round, int total, String time) {
    return 'Runde $round von $total, $time';
  }

  @override
  String get goalVerificationClaim => 'Was der Agent behauptet';

  @override
  String get goalCheckOutputTail => 'Ausgabe (letzte Zeilen)';

  @override
  String goalCheckExitCode(int code) {
    return 'Bestanden · Exit $code';
  }

  @override
  String get goalVerificationReview => 'Review';

  @override
  String get goalVerificationNoVerdict => 'Noch kein Review.';

  @override
  String goalVerdictItem(String criterion, String state) {
    return '$criterion · $state';
  }

  @override
  String get goalSectionSchedules => 'Zeitpläne und Weckrufe';

  @override
  String get goalNoSchedules => 'Kein Zeitplan und kein ausstehender Weckruf.';

  @override
  String get goalPendingWakes => 'Ausstehende Weckrufe';

  @override
  String workListGroup(String label, int count) {
    return '$label · $count';
  }

  @override
  String get goalNotFound =>
      'Dieses Ziel existiert nicht oder liegt in einem Bereich, den du nicht öffnen kannst.';

  @override
  String get scheduleStatusActive => 'Aktiv';

  @override
  String get scheduleStatusPaused => 'Pausiert';

  @override
  String get scheduleStatusEnded => 'Beendet';

  @override
  String get scheduleWhenBusySkip =>
      'Überspringt einen Auslöser, solange der Agent beschäftigt ist';

  @override
  String get scheduleWhenBusyQueue => 'Wartet, bis der Agent frei ist';

  @override
  String get scheduleDeliverRun => 'Startet einen Lauf';

  @override
  String get scheduleDeliverNotify => 'Benachrichtigt nur';

  @override
  String get scheduleNew => 'Neuer Zeitplan';

  @override
  String get schedulesEmpty => 'Keine Zeitpläne oder Überwachungen';

  @override
  String get schedulesEmptyHint =>
      'Agenten legen sie mit /loop und /schedule an, oder du kannst selbst einen erstellen.';

  @override
  String scheduleOwnedBy(String name) {
    return 'Verantwortlich: $name';
  }

  @override
  String scheduleRunsSkips(int runs, int skips) {
    String _temp0 = intl.Intl.pluralLogic(
      runs,
      locale: localeName,
      other: '$runs Läufe',
      one: '1 Lauf',
    );
    String _temp1 = intl.Intl.pluralLogic(
      skips,
      locale: localeName,
      other: '$skips übersprungen',
      one: '1 übersprungen',
      zero: 'nichts übersprungen',
    );
    return '$_temp0, $_temp1';
  }

  @override
  String scheduleExpires(String time) {
    return 'Endet $time';
  }

  @override
  String scheduleHeldSince(String time) {
    return 'Zurückgehalten seit $time: Die Konversation wurde gestoppt. Eine Nachricht dort oder das Fortsetzen ihrer zurückgehaltenen Weckrufe lässt ihn wieder laufen.';
  }

  @override
  String scheduleNextFires(String times) {
    return 'Nächste: $times';
  }

  @override
  String get schedulesTitle => 'Zeitpläne';

  @override
  String get schedulesSubtitle =>
      'Zeitpläne, Schleifen und Überwachungen, die Agenten wecken.';

  @override
  String get scheduleWhenLabel => 'Wann es auslöst';

  @override
  String get scheduleWhenEvery => 'Wiederholt, alle…';

  @override
  String get scheduleWhenCron => 'Nach einem Cron-Zeitplan';

  @override
  String get scheduleWhenOnceIn => 'Einmal, nach…';

  @override
  String get scheduleWhenOnceAt => 'Einmal, zur nächsten…';

  @override
  String get scheduleDurationLabel => 'Intervall';

  @override
  String get scheduleDurationHelp =>
      'Verwende s, m, h oder d, zum Beispiel 30m oder 1h30m. Wiederholungen liegen mindestens 60 s auseinander.';

  @override
  String get scheduleDurationInvalid =>
      'Das ist keine Dauer, zum Beispiel 30m oder 2h.';

  @override
  String get scheduleHour => 'Stunde';

  @override
  String get scheduleMinute => 'Minute';

  @override
  String get scheduleCronLabel => 'Cron (Minute Stunde Tag Monat Wochentag)';

  @override
  String get scheduleCronInvalid =>
      'Das ist kein fünfteiliger Cron-Ausdruck, der auslöst.';

  @override
  String get scheduleTimeInvalid =>
      'Das ist keine Zeit in der Zukunft, etwa 09:00 oder 2026-11-21T09:00Z.';

  @override
  String scheduleDaysRange(int max) {
    return '1 bis $max Tage.';
  }

  @override
  String scheduleOptionUnknown(String option) {
    return '$option ist keine Option.';
  }

  @override
  String get scheduleLimits => 'Grenzwerte';

  @override
  String get schedulePresetWeekdays => 'Werktags um 09:00';

  @override
  String get schedulePresetDaily => 'Jeden Tag um 09:00';

  @override
  String get schedulePresetHourly => 'Stündlich, zur vollen Stunde';

  @override
  String get scheduleZoneLabel => 'Zeitzone';

  @override
  String get scheduleZoneHelp => 'Leer bedeutet die Zeitzone des Workspace.';

  @override
  String get scheduleZoneInvalid =>
      'Das ist keine Zeitzone, zum Beispiel Europe/Berlin.';

  @override
  String get scheduleCreateTitle => 'Neuer Zeitplan';

  @override
  String get scheduleSpaceLabel => 'Bereich';

  @override
  String get scheduleSpaceHint => 'Wähle einen Bereich';

  @override
  String get scheduleConversationLabel => 'Konversation';

  @override
  String get scheduleConversationHint => 'Wähle eine Konversation';

  @override
  String get scheduleNoteLabel => 'Womit jeder Lauf beginnt';

  @override
  String get scheduleNoteHint =>
      'Fasse zusammen, was sich über Nacht geändert hat, und markiere alles Blockierte.';

  @override
  String get scheduleExpiresInDays => 'Endet nach (Tagen)';

  @override
  String get scheduleExpiresInDaysHelp => 'Leer: 30 Tage, höchstens 365.';

  @override
  String get scheduleMaxRuns => 'Lauf-Obergrenze';

  @override
  String scheduleMaxRunsHelp(int max) {
    return 'Leer: keine Obergrenze, höchstens $max.';
  }

  @override
  String get scheduleCostCap => 'Kostengrenze (Dollar)';

  @override
  String get scheduleCostCapHelp => 'Leer: der Standard des Workspace.';

  @override
  String get scheduleWhenBusyLabel => 'Wenn der Agent beschäftigt ist';

  @override
  String get scheduleWhenBusyDefault => 'Der Standard für diese Art';

  @override
  String get scheduleDeliverLabel => 'Bei jedem Auslösen';

  @override
  String get scheduleCreate => 'Zeitplan erstellen';

  @override
  String get scheduleExtendTitle => 'Diesen Zeitplan verlängern';

  @override
  String scheduleExtendNow(String current, String latest) {
    return 'Er endet $current. Er kann höchstens bis $latest laufen.';
  }

  @override
  String get scheduleExtendDays => 'Tage hinzufügen';

  @override
  String scheduleExtendTooLong(String latest) {
    return 'Er kann spätestens am $latest enden.';
  }

  @override
  String scheduleMaxRunsRange(int max) {
    return '1 bis $max Läufe.';
  }

  @override
  String scheduleCostCapRange(String max) {
    return 'Mindestens 1 Dollar und höchstens $max.';
  }

  @override
  String get scheduleExtend => 'Verlängern';

  @override
  String get scheduleRemoveTitle => 'Diesen Zeitplan entfernen?';

  @override
  String get scheduleDeleteTitle => 'Diesen Zeitplan löschen?';

  @override
  String get scheduleRemoveBody =>
      'Er verschwindet aus der Liste. Seine Läufe bleiben in der Konversation.';

  @override
  String get scheduleDeleteBody =>
      'Er löst endgültig nicht mehr aus. Seine Läufe bleiben in der Konversation.';

  @override
  String get scheduleRemove => 'Entfernen';

  @override
  String get scheduleDelete => 'Löschen';

  @override
  String get scheduleOwnerOnly =>
      'Nur die verantwortliche Person kann ihn fortsetzen oder verlängern.';

  @override
  String get schedulesBackToList => 'Alle Zeitpläne';

  @override
  String get scheduleNoteByAgent => 'Notiz, vom Agenten geschrieben';

  @override
  String get scheduleNoteByPerson => 'Notiz, von einer Person geschrieben';

  @override
  String scheduleNoteEditedBy(String name) {
    return 'Notiz, zuletzt bearbeitet von $name';
  }

  @override
  String get scheduleNoNote => 'Keine Notiz.';

  @override
  String get schedulePause => 'Pausieren';

  @override
  String get scheduleResume => 'Fortsetzen';

  @override
  String get scheduleOpenChainRoot => 'Ersten Zeitplan dieser Kette öffnen';

  @override
  String get scheduleSectionFacts => 'Details';

  @override
  String get scheduleFactConversation => 'In';

  @override
  String get scheduleConversationUnknown =>
      'Eine Konversation, die du nicht sehen darfst';

  @override
  String get scheduleFactOwner => 'Verantwortlich';

  @override
  String get scheduleNoOwner => 'Niemand';

  @override
  String get scheduleFactNextFires => 'Nächste Auslöser';

  @override
  String get scheduleFactNext => 'Nächster Auslöser';

  @override
  String get scheduleFactHeld => 'Zurückgehalten';

  @override
  String get scheduleFactLast => 'Zuletzt ausgelöst';

  @override
  String get scheduleFactRuns => 'Läufe';

  @override
  String scheduleRunsNoCap(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Läufe, ohne Obergrenze',
      one: '1 Lauf, ohne Obergrenze',
    );
    return '$_temp0';
  }

  @override
  String scheduleRunsOfCap(int count, int max) {
    return '$count von $max Läufen';
  }

  @override
  String get scheduleFactSkips => 'Übersprungen';

  @override
  String scheduleSkips(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Auslöser übersprungen',
      one: '1 Auslöser übersprungen',
      zero: 'Keine',
    );
    return '$_temp0';
  }

  @override
  String get scheduleFactSpent => 'Ausgegeben';

  @override
  String get scheduleFactEnds => 'Endet';

  @override
  String get scheduleFactWhenBusy => 'Wenn der Agent beschäftigt ist';

  @override
  String get scheduleFactDeliver => 'Bei jedem Auslösen';

  @override
  String get scheduleFactChain => 'Kette';

  @override
  String scheduleChainLeft(int runs, String time) {
    String _temp0 = intl.Intl.pluralLogic(
      runs,
      locale: localeName,
      other: 'noch $runs Läufe',
      one: 'noch 1 Lauf',
    );
    return '$_temp0 in der Kette, die $time endet';
  }

  @override
  String get scheduleFactCreated => 'Erstellt';

  @override
  String get scheduleSectionHistory => 'Letzte Weckrufe und Läufe';

  @override
  String scheduleRunLine(String status, String cost) {
    return '$status · $cost';
  }

  @override
  String get scheduleRunPending => 'Wartet auf Start';

  @override
  String get scheduleRunRunning => 'Läuft';

  @override
  String get scheduleRunCompleted => 'Abgeschlossen';

  @override
  String get scheduleRunFailed => 'Fehlgeschlagen';

  @override
  String get scheduleNotFound =>
      'Dieser Zeitplan existiert nicht oder liegt in einem Bereich, den du nicht öffnen kannst.';

  @override
  String get improvementCampaignTitle => 'Eine Auswertung starten';

  @override
  String improvementCampaignCost(int repetitions, String budget) {
    String _temp0 = intl.Intl.pluralLogic(
      repetitions,
      locale: localeName,
      other: 'Jede Aufgabe läuft $repetitions Mal',
      one: 'Jede Aufgabe läuft einmal',
    );
    return '$_temp0 mit dem aktuellen Skill und mit der Änderung. Sie kostet höchstens $budget und wird diesem Workspace belastet.';
  }

  @override
  String get improvementCampaignCostUnknown =>
      'Die Auswertung führt das Korpus mit dem aktuellen Skill und mit der Änderung aus, bis zu dem Budget, das du setzt.';

  @override
  String get improvementCampaignUnavailable =>
      'Auswertungen können auf diesem Server gerade nicht laufen.';

  @override
  String get improvementCampaignCorpus => 'Korpus';

  @override
  String get improvementCampaignProvider => 'Anbieter';

  @override
  String get improvementCampaignModel => 'Modell';

  @override
  String get improvementCampaignRepetitions => 'Läufe pro Aufgabe';

  @override
  String get improvementCampaignBudget => 'Budget (Dollar)';

  @override
  String improvementCampaignRange(int max) {
    return '1 bis $max.';
  }

  @override
  String get improvementCampaignStart => 'Auswertung starten';

  @override
  String get improvementRollbackTitle => 'Diese Änderung zurückrollen?';

  @override
  String get improvementRollbackBody =>
      'Der Text, den sie ersetzt hat, kommt zurück, solange ihn seitdem niemand geändert hat.';

  @override
  String get improvementRollback => 'Zurückrollen';

  @override
  String get improvementRolledBackDone => 'Zurückgerollt.';

  @override
  String get improvementNeedsAdmin =>
      'Nur ein Workspace-Admin kann darüber entscheiden: Es ändert einen Skill oder eine Richtlinie für den ganzen Workspace.';

  @override
  String get improvementAdminDecides =>
      'Als Admin entscheidest du hierüber: Es ändert einen Skill oder eine Richtlinie für den ganzen Workspace.';

  @override
  String get improvementNeedsCampaign =>
      'Führe eine bestandene Auswertung durch, bevor du diese Skill-Änderung akzeptierst.';

  @override
  String get improvementsBackToList => 'Alle Verbesserungen';

  @override
  String improvementMetaKindScope(String kind, String scope) {
    return '$kind · $scope';
  }

  @override
  String get improvementAccept => 'Akzeptieren';

  @override
  String get improvementAcceptedDone => 'Akzeptiert.';

  @override
  String get improvementReject => 'Ablehnen';

  @override
  String get improvementRejectedDone => 'Abgelehnt.';

  @override
  String get improvementRunEvaluation => 'Auswertung starten';

  @override
  String get improvementSectionChange => 'Was sich ändert';

  @override
  String get improvementTarget => 'Ziel';

  @override
  String improvementScopeLine(String scope) {
    return 'Gilt für: $scope';
  }

  @override
  String get improvementNewText => 'Neuer Text';

  @override
  String get improvementRemovedText => 'Entfernter Text';

  @override
  String get improvementExpected => 'Erwartete Wirkung';

  @override
  String get improvementSectionEvidence => 'Belege und Entscheidung';

  @override
  String get improvementNoEvidence => 'Keine Belege angehängt.';

  @override
  String get improvementEvidenceRuns => 'Läufe';

  @override
  String get improvementEvidenceMessages => 'Nachrichten';

  @override
  String improvementOpenMessage(int index) {
    return 'Nachricht $index';
  }

  @override
  String get improvementEvidenceChecks => 'Prüfergebnisse';

  @override
  String get improvementEvaluation => 'Auswertung';

  @override
  String get improvementCampaignNone => 'Noch nicht ausgewertet.';

  @override
  String get improvementCampaignRunning => 'Die Auswertung läuft.';

  @override
  String get improvementCampaignPassed =>
      'Die Auswertung ist bestanden: Sie lief vollständig, und die Änderung hat mindestens so viele Läufe gelöst wie der aktuelle Skill. Das beweist nicht, dass sie besser ist. Sie kann akzeptiert werden.';

  @override
  String get improvementCampaignFailed =>
      'Die Auswertung ist nicht bestanden, oder der Skill hat sich geändert, nachdem er gemessen wurde. Führe sie erneut aus oder lehne die Änderung ab.';

  @override
  String improvementDecided(String status, String name, String time) {
    return '$status von $name, $time';
  }

  @override
  String get improvementSomeone => 'jemand';

  @override
  String improvementExpires(String time) {
    return 'Läuft $time ab, sofern niemand entscheidet.';
  }

  @override
  String get improvementOpenApplied => 'Geänderte Stelle öffnen';

  @override
  String get improvementsTitle => 'Verbesserungen';

  @override
  String get improvementsSubtitle =>
      'Änderungen, die Agenten an ihrem Speicher, ihren Notizen, Richtlinien und Skills vorgeschlagen haben.';

  @override
  String get improvementsEmpty => 'Keine Vorschläge';

  @override
  String get improvementsEmptyHint =>
      'Agenten schlagen Verbesserungen nach dem Review ihrer Arbeit vor, zum Beispiel mit /refine.';

  @override
  String get improvementRowNeedsAdmin => 'Ein Admin entscheidet';

  @override
  String get improvementNotFound =>
      'Dieser Vorschlag existiert nicht oder liegt in einem Bereich, den du nicht öffnen kannst.';

  @override
  String get dispatchSettingsTitle => 'Zeitpläne';

  @override
  String get dispatchLimitsLabel => 'Grenzen für Zeitpläne';

  @override
  String get dispatchLimitsSubtitle =>
      'Obergrenzen, wie viele Zeitpläne und Überwachungen Agenten halten dürfen, und deren Standards.';

  @override
  String dispatchLimitRange(int max) {
    return '1 bis $max';
  }

  @override
  String get dispatchLimitPerConversation => 'Pro Konversation';

  @override
  String get dispatchLimitPerConversationHelp =>
      'Aktive oder pausierte Zeitpläne, die eine Konversation aufnehmen darf.';

  @override
  String get dispatchLimitPerWorkspace => 'Im Workspace';

  @override
  String get dispatchLimitPerWorkspaceHelp =>
      'Aktive oder pausierte Zeitpläne im ganzen Workspace.';

  @override
  String get dispatchLimitCostCap => 'Standard-Kostengrenze (Dollar)';

  @override
  String get dispatchLimitCostCapHelp =>
      'Was ein Zeitplan insgesamt ausgeben darf, wenn er keine eigene Grenze setzt.';

  @override
  String get dispatchLimitZone => 'Zeitzone';

  @override
  String get dispatchLimitZoneHelp =>
      'Die Zeitzone, in der ein Cron-Zeitplan gelesen wird, wenn er keine nennt, und die Zeitzone der täglichen Übersicht.';

  @override
  String get dispatchUnattendedLabel => 'Wenn niemand antwortet';

  @override
  String get dispatchUnattendedSubtitle =>
      'Wie lange ein vom Server gestarteter Lauf auf eine Person wartet und wann die tägliche Übersicht der Wartenden verschickt wird.';

  @override
  String get dispatchUnattendedExpiry => 'Anfragen warten (Stunden)';

  @override
  String get dispatchUnattendedExpiryHelp =>
      'Danach gilt eine Genehmigung als abgelehnt und eine Frage als unbeantwortet. Ziele, die ihre Fragen selbst beantworten sollen, tun das nach 10 Minuten.';

  @override
  String dispatchUnattendedExpiryRange(int min, int max) {
    return '$min bis $max Stunden';
  }

  @override
  String get dispatchDigestHour => 'Tägliche Übersicht um (Stunde)';

  @override
  String dispatchDigestHourHelp(String zone) {
    return 'In $zone, der oben eingestellten Zeitzone.';
  }

  @override
  String get dispatchDigestHourRange => '0 bis 23';

  @override
  String get goalRecordCrumb => 'Ziel';

  @override
  String get goalNodeNeedsObjective => 'Schreibe die Zielsetzung.';

  @override
  String get goalNodeContractInvalid =>
      'Der Vertrag hat ein Feld über seinem Limit. Er wird erst gespeichert, wenn das behoben ist.';

  @override
  String get goalNodeBudget => 'Budget (Dollar)';

  @override
  String get goalNodeBudgetHelp =>
      'Das Höchstmaß, das das Ziel ausgeben darf. Ist es aufgebraucht, wartet das Ziel auf eine Person.';

  @override
  String goalNodeBudgetRange(int max) {
    return 'Pflichtfeld: mehr als 0, bis zu $max.';
  }

  @override
  String get goalNodeMaxRuns => 'Obergrenze für Abschnitte';

  @override
  String get goalNodeMaxRunsHelp =>
      'Optional. Die höchstens erlaubte Zahl an Abschnitten (Agenten-Läufen) des Ziels.';

  @override
  String get goalNodeDeadline => 'Frist (Stunden)';

  @override
  String get goalNodeDeadlineHelp =>
      'Optional. Stunden ab dem Start des Schritts, der das Ziel startet.';

  @override
  String goalNodeRange(int max) {
    return '1 bis $max oder leer.';
  }

  @override
  String get goalNodeContract => 'Vertrag';

  @override
  String get goalNodeContractHelp =>
      'Was fertig heißt: Kriterien, die das Review prüft, und Befehle, die bestehen müssen.';

  @override
  String get nodeConfigObjective => 'Zielsetzung';

  @override
  String pipelineRunGoalStep(String step) {
    return 'Schritt $step verfolgt ein Ziel';
  }

  @override
  String get pipelineRunOpenGoal => 'Ziel öffnen';

  @override
  String get pipelineRunHeldBudget =>
      'Dieser Lauf ist zurückgehalten: Er hat seine Kostenobergrenze erreicht.';

  @override
  String pipelineRunHeldOther(String reason) {
    return 'Dieser Run ist zurückgehalten ($reason).';
  }

  @override
  String pipelineRunHeldSpent(String spent, String cap) {
    return '$spent von $cap ausgegeben. Erhöhe die Grenze, dann läuft der Run weiter.';
  }

  @override
  String get pipelineRunRaiseCap => 'Grenze erhöhen';

  @override
  String get pipelineRunRaiseCapTitle =>
      'Die Kostenobergrenze des Laufs erhöhen';

  @override
  String get pipelineRunCapRaised =>
      'Grenze erhöht. Der Run läuft gleich weiter.';

  @override
  String get goalLaunchChecks => 'Prüfungen';

  @override
  String get goalLaunchChecksHelp =>
      'Befehle, die bestehen müssen, bevor das Ziel enden kann. Optional.';

  @override
  String get goalLaunchFresh => 'Jeden Abschnitt neu starten';

  @override
  String get goalLaunchFreshHelp =>
      'Jeder Lauf startet ohne den Konversationsverlauf, nur mit dem Ziel und seinen Notizen.';

  @override
  String get goalLaunchAssume =>
      'Eigene Fragen beantworten, wenn niemand es tut';

  @override
  String get goalLaunchAssumeHelp =>
      'Nach 10 Minuten ohne Antwort nennt der Agent seine Annahme und macht weiter, sofern die Stoppbedingungen das zulassen.';

  @override
  String workFeedLimitParkOutcomeResumed(String provider, String time) {
    return 'Um $time nach dem Nutzungslimit von $provider fortgesetzt.';
  }

  @override
  String workFeedLimitParkOutcomeCancelled(String provider, String time) {
    return 'Um $time abgebrochen. Nach dem Nutzungslimit von $provider wurde nicht fortgesetzt.';
  }

  @override
  String workFeedLimitParkOutcomeExpired(String provider, String time) {
    return 'Um $time abgelaufen, ohne nach dem Nutzungslimit von $provider fortzusetzen.';
  }

  @override
  String workFeedLimitParkOutcomeSkipped(String provider, String time) {
    return 'Nach dem Nutzungslimit von $provider nicht fortgesetzt ($time).';
  }

  @override
  String workFeedCommandRefusedNamed(String command) {
    return 'Der Befehl /$command wurde abgelehnt.';
  }

  @override
  String get improvementRefusalQueued =>
      'Ein Review dieser Konversation wartet bereits auf den Start.';

  @override
  String get workRefusalWakeQueueFull =>
      'Hier warten bereits zu viele Weckrufe. Versuche es erneut, wenn einige gelaufen sind.';

  @override
  String workFeedCapRaised(String person, String oldCap, String newCap) {
    return '$person hat die Grenze des Runs von $oldCap auf $newCap erhöht.';
  }

  @override
  String get workFeedPersonUnknown => 'Eine Person';

  @override
  String workFeedApplyIncomplete(String skill) {
    return 'Eine akzeptierte Änderung am Skill $skill konnte nicht abgeschlossen werden, weil sich der Skill inzwischen geändert hat. Der Vorschlag wurde zurückgerollt.';
  }

  @override
  String get workFeedOpenImprovement => 'Verbesserung öffnen';

  @override
  String heldSteeringLimitHeader(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Nachrichten am Nutzungslimit zurückgehalten',
      one: '1 Nachricht am Nutzungslimit zurückgehalten',
    );
    return '$_temp0';
  }

  @override
  String get heldSteeringLimitNote =>
      'Diese werden gesendet, wenn die Person, für die der Lauf handelt, ihn fortsetzt. Wird er nicht innerhalb von 7 Tagen nach dem Zurücksetzen fortgesetzt, werden sie für diese Person zurückgehalten.';

  @override
  String get wakeKindRuleFolded =>
      'Ein späteres Ereignis derselben Überwachung hat seinen Platz eingenommen.';

  @override
  String goalCardWaitingNext(String time) {
    return 'Wartet auf das, was es eingerichtet hat · schaut bis $time erneut nach';
  }

  @override
  String raiseCapAtMost(String max) {
    return 'Gib höchstens $max ein.';
  }

  @override
  String raiseCapNowAt(String cap) {
    return 'Die Grenze liegt jetzt bei $cap.';
  }

  @override
  String get scheduleWakeReasonSchedule => 'Geplant';

  @override
  String get scheduleWakeReasonWatch => 'Überwachung';

  @override
  String get scheduleWakeReasonLimitReset => 'Nach einem Nutzungslimit';

  @override
  String get scheduleWakeStatePending => 'Wartet';

  @override
  String get scheduleWakeStateHeld => 'Zurückgehalten';

  @override
  String get scheduleWakeStateClaimed => 'Startet';

  @override
  String get scheduleWakeStateDelivered => 'Zugestellt';

  @override
  String get scheduleWakeStateSkipped => 'Übersprungen';

  @override
  String get scheduleWakeStateExpired => 'Abgelaufen';

  @override
  String get scheduleWakeStateCancelled => 'Abgebrochen';

  @override
  String scheduleWakeLine(String reason, String state) {
    return '$reason · $state';
  }

  @override
  String scheduleWakeExit(int code) {
    return 'Exit $code';
  }

  @override
  String scheduleWakeEvents(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Ereignisse',
      one: '1 Ereignis',
    );
    return '$_temp0';
  }

  @override
  String get scheduleWakesNone => 'Noch keine Weckrufe.';

  @override
  String get scheduleWakesOlder => 'Ältere anzeigen';

  @override
  String get improvementCandidateStaged =>
      'Der vorgeschlagene Skill wird als eigene Revision gespeichert. Die Auswertung lässt den aktiven Skill unverändert; er ändert sich erst, wenn der Vorschlag akzeptiert wird.';

  @override
  String goalNextWaitingFallback(String time) {
    return 'Es geht weiter, sobald eintrifft, worauf es wartet, oder es schaut spätestens um $time nach, wenn nichts eintrifft.';
  }

  @override
  String get steeringRefusalHeldByLimit =>
      'Nachrichten, die eine Pause am Nutzungslimit zurückhält, können während des Wartens nicht von Hand gesendet werden.';

  @override
  String steeringRefusalHeldByLimitAt(String time) {
    return 'Nachrichten, die eine Pause am Nutzungslimit zurückhält, können während des Wartens nicht von Hand gesendet werden. Das Limit wird um $time zurückgesetzt.';
  }

  @override
  String heldSteeringLimitResetsAt(String time) {
    return 'Das Limit wird um $time zurückgesetzt. Diese werden gesendet, wenn die Person, für die der Lauf handelt, ihn fortsetzt.';
  }

  @override
  String heldSteeringFromPerson(String name) {
    return 'Von $name';
  }

  @override
  String get heldSteeringFromSomeoneElse => 'Von jemand anderem';

  @override
  String get heldSteeringOnlyWriterSends =>
      'Nur die Person, die eine zurückgehaltene Nachricht geschrieben hat, kann sie senden.';

  @override
  String get steeringRefusalNotYours =>
      'Diese zurückgehaltenen Nachrichten gehören anderen. Nur die Person, die eine geschrieben hat, kann sie senden.';

  @override
  String improvementEvaluationSolved(
    int pairedRuns,
    int candidateSolved,
    int baselineSolved,
  ) {
    String _temp0 = intl.Intl.pluralLogic(
      pairedRuns,
      locale: localeName,
      other: 'In $pairedRuns gepaarten Läufen',
      one: 'In 1 gepaarten Lauf',
    );
    return '$_temp0, die Änderung löste $candidateSolved, der aktuelle Skill löste $baselineSolved.';
  }

  @override
  String improvementEvaluationWorse(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Aufgaben wurden mit der Änderung schlechter.',
      one: '1 Aufgabe wurde mit der Änderung schlechter.',
    );
    return '$_temp0';
  }

  @override
  String improvementEvaluationCostlier(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Aufgaben kosteten mit der Änderung mehr.',
      one: '1 Aufgabe kostete mit der Änderung mehr.',
    );
    return '$_temp0';
  }

  @override
  String improvementEvaluationHarnessErrors(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Läufe hatten einen Harness-Fehler.',
      one: '1 Lauf hatte einen Harness-Fehler.',
    );
    return '$_temp0';
  }

  @override
  String get improvementEvaluationIncomplete =>
      'Die Auswertung lief nicht vollständig.';

  @override
  String workFeedLimitParkExpires(String time) {
    return 'Läuft ab $time';
  }

  @override
  String workFeedSchedulePaused(String person, String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'unnamed':
          '$person hat den Zeitplan für den Agenten dieser Konversation pausiert.',
      'other': '$person hat den Zeitplan für $agent pausiert.',
    });
    return '$_temp0';
  }

  @override
  String get goalCardApproveNotYours =>
      'Nur die Person, die den Pipeline-Lauf gestartet hat, kann den Abschluss dieses Ziels genehmigen.';

  @override
  String get goalCardObjective => 'Die Zielsetzung';

  @override
  String scheduleSpentWithChain(String spent, String cap) {
    return '$spent von $cap, einschließlich jedes Zeitplans in seiner Kette';
  }

  @override
  String get ccLoading => 'Wird geladen';

  @override
  String get ccProgress => 'Fortschritt';

  @override
  String get ccBreadcrumb => 'Navigationspfad';

  @override
  String get ccDialog => 'Dialog';

  @override
  String get ccResize => 'Größe ändern';

  @override
  String ccUnverifiedLabel(String label) {
    return '$label (nicht verifiziert)';
  }

  @override
  String prRowSelect(String title) {
    return '$title auswählen';
  }

  @override
  String get prTableSelectAll => 'Alle Pull Requests auswählen';

  @override
  String get generalSectionWakes => 'Weckrufe';

  @override
  String wakeHeaderChip(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Weckrufe',
      one: '1 Weckruf',
    );
    return '$_temp0';
  }

  @override
  String wakeHeaderChipHeld(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count zurückgestellt',
      one: '1 zurückgestellt',
    );
    return '$_temp0';
  }

  @override
  String wokeByLabel(String origin) {
    return 'Geweckt durch $origin';
  }

  @override
  String turnFindingsSummary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Befunde',
      one: '1 Befund',
    );
    return '$_temp0';
  }

  @override
  String turnBugsSummary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Fehler',
      one: '1 Fehler',
    );
    return '$_temp0';
  }

  @override
  String turnFindingsOpenCount(int count) {
    return '$count offen';
  }

  @override
  String findingStatusByActor(String status, String actor) {
    return '$status von $actor';
  }

  @override
  String get documents => 'Dokumente';

  @override
  String get documentsRecent => 'Zuletzt';

  @override
  String get documentsMine => 'Meine Dokumente';

  @override
  String get documentsSharedWithMe => 'Für mich freigegeben';

  @override
  String get documentsRecentlyDeleted => 'Zuletzt gelöscht';

  @override
  String get documentsViewRecentlyDeleted => 'View recently deleted documents';

  @override
  String get documentsNewDocument => 'Neues Dokument';

  @override
  String get documentsNewCanvas => 'Neue Leinwand';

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
  String get documentsPinned => 'Angeheftet';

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
  String get documentShare => 'Teilen';

  @override
  String get documentShareMenu => 'Teilen…';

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
  String get documentDelete => 'Löschen';

  @override
  String get documentRestore => 'Wiederherstellen';

  @override
  String get documentDeletePermanently => 'Delete permanently';

  @override
  String get documentDeleteConfirmTitle => 'Delete document permanently?';

  @override
  String documentDeleteConfirmBody(String title) {
    return 'This permanently deletes \"$title\" and its revision history.';
  }

  @override
  String get documentEditorEdit => 'Bearbeiten';

  @override
  String get documentEditorSplit => 'Geteilt';

  @override
  String get documentEditorPreview => 'Vorschau';

  @override
  String get documentSaving => 'Speichern…';

  @override
  String get documentSaved => 'Gespeichert';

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
  String get documentCanvasToolSelect => 'Auswählen';

  @override
  String get documentCanvasToolHand => 'Hand';

  @override
  String get documentCanvasToolDraw => 'Zeichnen';

  @override
  String get documentCanvasToolEraser => 'Radierer';

  @override
  String get documentCanvasToolArrow => 'Pfeil';

  @override
  String get documentCanvasToolText => 'Text';

  @override
  String get documentCanvasToolRectangle => 'Rechteck';

  @override
  String get documentCanvasToolEllipse => 'Ellipse';

  @override
  String get documentCanvasToolDiamond => 'Raute';

  @override
  String get documentCanvasToolLine => 'Linie';

  @override
  String get documentCanvasToolLaser => 'Laserpointer';

  @override
  String get documentCanvasToolFill => 'Füllung';

  @override
  String get documentCanvasToolEmbed => 'Einbettung';

  @override
  String documentCanvasFileTooLarge(String name, int megabytes) {
    return '$name ist zu groß. Eine Zeichenfläche nimmt Dateien bis $megabytes MB auf.';
  }

  @override
  String documentCanvasUploadsTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Dateien werden hochgeladen',
      one: '$count Datei wird hochgeladen',
    );
    return '$_temp0';
  }

  @override
  String documentCanvasUploadsDoneTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Dateien hochgeladen',
      one: '$count Datei hochgeladen',
    );
    return '$_temp0';
  }

  @override
  String documentCanvasUploadProgress(String sent, String total) {
    return '$sent von $total';
  }

  @override
  String get documentCanvasUploadWaiting => 'Wartet';

  @override
  String get documentCanvasUploadPaused => 'Pausiert';

  @override
  String get documentCanvasUploadPause => 'Upload pausieren';

  @override
  String get documentCanvasUploadResume => 'Upload fortsetzen';

  @override
  String get documentCanvasUploadCancel => 'Upload abbrechen';

  @override
  String get documentCanvasToolLock => 'Werkzeug nach dem Zeichnen beibehalten';

  @override
  String get documentCanvasMoreTools => 'Weitere Werkzeuge';

  @override
  String get documentCanvasMoreActions => 'Weitere Aktionen';

  @override
  String get documentCanvasStyle => 'Stil';

  @override
  String get documentCanvasOrder => 'Reihenfolge';

  @override
  String get documentCanvasBringToFront => 'In den Vordergrund';

  @override
  String get documentCanvasBringForward => 'Eine Ebene nach vorne';

  @override
  String get documentCanvasSendBackward => 'Eine Ebene nach hinten';

  @override
  String get documentCanvasSendToBack => 'In den Hintergrund';

  @override
  String get documentCanvasAlign => 'Ausrichten';

  @override
  String get documentCanvasAlignLeft => 'Links ausrichten';

  @override
  String get documentCanvasAlignCenterHorizontal => 'Horizontal zentrieren';

  @override
  String get documentCanvasAlignRight => 'Rechts ausrichten';

  @override
  String get documentCanvasAlignTop => 'Oben ausrichten';

  @override
  String get documentCanvasAlignCenterVertical => 'Vertikal zentrieren';

  @override
  String get documentCanvasAlignBottom => 'Unten ausrichten';

  @override
  String get documentCanvasDistributeHorizontal => 'Horizontal verteilen';

  @override
  String get documentCanvasDistributeVertical => 'Vertikal verteilen';

  @override
  String get documentCanvasGroup => 'Gruppieren';

  @override
  String get documentCanvasUngroup => 'Gruppierung aufheben';

  @override
  String get documentCanvasLink => 'Link';

  @override
  String get documentCanvasLock => 'Sperren';

  @override
  String get documentCanvasUnlock => 'Entsperren';

  @override
  String get documentCanvasStrokeColor => 'Linienfarbe';

  @override
  String get documentCanvasBackgroundColor => 'Hintergrundfarbe';

  @override
  String get documentCanvasColorTransparent => 'Transparent';

  @override
  String get documentCanvasOpacity => 'Deckkraft';

  @override
  String get documentCanvasSolid => 'Durchgezogen';

  @override
  String get documentCanvasStrokeWidth => 'Linienstärke';

  @override
  String get documentCanvasWidthThin => 'Dünn';

  @override
  String get documentCanvasWidthMedium => 'Mittel';

  @override
  String get documentCanvasWidthBold => 'Dick';

  @override
  String get documentCanvasWidthExtraBold => 'Extra dick';

  @override
  String get documentCanvasStrokeStyle => 'Linienstil';

  @override
  String get documentCanvasStrokeDashed => 'Gestrichelt';

  @override
  String get documentCanvasStrokeDotted => 'Gepunktet';

  @override
  String get documentCanvasEdges => 'Ecken';

  @override
  String get documentCanvasSharp => 'Scharf';

  @override
  String get documentCanvasRound => 'Abgerundet';

  @override
  String get documentCanvasArrowType => 'Pfeiltyp';

  @override
  String get documentCanvasArrowSharpElbow => 'Scharfer Knick';

  @override
  String get documentCanvasArrowheadStart => 'Pfeilspitze am Anfang';

  @override
  String get documentCanvasArrowheadEnd => 'Pfeilspitze am Ende';

  @override
  String get documentCanvasArrowheadNone => 'Keine';

  @override
  String get documentCanvasArrowheadBar => 'Strich';

  @override
  String get documentCanvasArrowheadDot => 'Punkt';

  @override
  String get documentCanvasArrowheadTriangle => 'Dreieck';

  @override
  String get documentCanvasFont => 'Schrift';

  @override
  String get documentCanvasFontNormal => 'Normal';

  @override
  String get documentCanvasFontCode => 'Code';

  @override
  String get documentCanvasFontSize => 'Schriftgröße';

  @override
  String get documentCanvasSizeSmall => 'Klein';

  @override
  String get documentCanvasSizeMedium => 'Mittel';

  @override
  String get documentCanvasSizeLarge => 'Groß';

  @override
  String get documentCanvasSizeExtraLarge => 'Sehr groß';

  @override
  String get documentCanvasTextAlign => 'Textausrichtung';

  @override
  String get documentCanvasTextAlignCenter => 'Zentriert';

  @override
  String get documentCanvasTextAlignMiddle => 'Mittig';

  @override
  String get documentCanvasLinkEdit => 'Link bearbeiten';

  @override
  String get documentCanvasFindHint => 'Auf der Zeichenfläche suchen';

  @override
  String documentCanvasFindCount(int current, int total) {
    return '$current von $total';
  }

  @override
  String get documentCanvasFindNoResults => 'Keine Ergebnisse';

  @override
  String get documentCanvasFindPrevious => 'Vorheriger Treffer';

  @override
  String get documentCanvasFindNext => 'Nächster Treffer';

  @override
  String get documentCanvasMinimap => 'Minikarte';

  @override
  String get documentCanvasMinimapShow => 'Minikarte anzeigen';

  @override
  String get documentCanvasMinimapHide => 'Minikarte ausblenden';

  @override
  String get documentCanvasExitZenMode => 'Zen-Modus beenden';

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
  String get documentRoleOwner => 'Eigentümer';

  @override
  String get documentRoleEditor => 'Bearbeiter';

  @override
  String get documentRoleViewer => 'Betrachter';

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
      'Dieses Dokument wurde woanders geändert, während du es bearbeitet hast. Wähle, welche Version behalten werden soll.';

  @override
  String get documentConflictKeepMine => 'Meine Version behalten';

  @override
  String get documentConflictLoadLatest => 'Neueste Version laden';

  @override
  String get documentSaveFailed => 'Nicht gespeichert';

  @override
  String documentBlockHeading(int level) {
    return 'Überschrift $level';
  }

  @override
  String get documentBlockCallout => 'Hinweisblock';

  @override
  String get documentImagesFileType => 'Bilder';

  @override
  String get documentIconFileText => 'Dokument';

  @override
  String get documentIconWorkflow => 'Ablauf';

  @override
  String get documentIconRocket => 'Launch';

  @override
  String get documentIconLayers => 'Architektur';

  @override
  String get documentIconCode => 'Code';

  @override
  String get documentIconTerminal => 'Terminal';

  @override
  String get documentIconCpu => 'Rechenleistung';

  @override
  String get documentIconNetwork => 'Netzwerk';

  @override
  String get documentIconBug => 'Bug';

  @override
  String get documentIconShield => 'Sicherheit';

  @override
  String get documentIconKeyRound => 'Schlüssel';

  @override
  String get documentIconCompass => 'Roadmap';

  @override
  String get documentIconBookMarked => 'Handbuch';

  @override
  String get documentIconNotebookText => 'Notizen';

  @override
  String get documentIconLightbulb => 'Idee';

  @override
  String get documentIconSparkles => 'KI';

  @override
  String get documentIconBot => 'Agent';

  @override
  String get documentIconTarget => 'Ziel';

  @override
  String get documentIconFlag => 'Meilenstein';

  @override
  String get documentIconFlame => 'Angesagt';

  @override
  String get documentIconTrophy => 'Erfolg';

  @override
  String get documentIconUsers => 'Team';

  @override
  String get documentIconFolder => 'Sammlung';

  @override
  String get documentIconGlobe => 'Öffentlich';

  @override
  String get triggerEventReviewBecameStale => 'Review veraltet';

  @override
  String get triggerReviewBecameStaleHelp =>
      'Neue Commits haben ein aktives PR-Review ungültig gemacht.';

  @override
  String get reviewSeverityCritical => 'Kritisch';

  @override
  String get reviewSeverityMajor => 'Hoch';

  @override
  String get reviewSeverityMinor => 'Gering';

  @override
  String get reviewSeverityTrivial => 'Trivial';

  @override
  String get reviewSeverityInfo => 'Info';

  @override
  String get reviewVerdictShip => 'Freigeben';

  @override
  String get reviewVerdictHold => 'Zurückhalten';

  @override
  String get reviewVerdictBlock => 'Blockieren';

  @override
  String get reviewSuggestedChange => 'Vorgeschlagene Änderung';

  @override
  String get reviewFilters => 'Filter';

  @override
  String get reviewClearFilters => 'Zurücksetzen';

  @override
  String get reviewFindingReply => 'Antworten';

  @override
  String get settingsLabs => 'Labs';

  @override
  String get settingsLabsDescription =>
      'Funktionen zum Ausprobieren, bevor sie fertig sind. Jede beschreibt, was mit der Arbeit passiert, solange sie ausgeschaltet ist.';

  @override
  String get settingsLabsEmptyTitle =>
      'Im Moment gibt es nichts zum Ausprobieren';

  @override
  String get settingsLabsEmptyDescription =>
      'Eine Funktion, die noch getestet wird, erscheint hier mit eigenem Schalter. Alles in dieser Version ist für alle bereits aktiviert.';

  @override
  String get settingsLabsStageAlpha => 'Alpha';

  @override
  String get settingsLabsStageBeta => 'Beta';

  @override
  String get settingsMaintenance => 'Wartung';

  @override
  String get settingsMaintenanceDescription =>
      'Diagnose und Datenschutz, Sicherungen und der Build, den dieser Server ausführt.';

  @override
  String settingsChangedCount(int count) {
    return '$count geändert';
  }

  @override
  String get settingsRestoreDeviceDefaults =>
      'Geräte-Standardwerte wiederherstellen';

  @override
  String get settingsRestoreDeviceDefaultsTitle =>
      'Geräte-Standardwerte wiederherstellen?';

  @override
  String get settingsRestoreDeviceDefaultsConfirm =>
      'Standardwerte wiederherstellen';

  @override
  String get settingsRestoreDeviceDefaultsNothing =>
      'Alle Einstellungen hier haben bereits ihren Standardwert.';

  @override
  String get settingsDiagnosticsRestoreMessage =>
      'Sandboxing wird mit dem automatisch gewählten Backend wieder aktiviert, der Computer bleibt wach, während Agenten laufen, und die Protokollierung wird ausgeschaltet. Absturzberichte und die Freigabe von Diffs bleiben wie eingestellt. Nur dieses Gerät ändert sich.';

  @override
  String get desktopRestoreDefaultsMessage =>
      'Das Tray-Symbol wird wieder angezeigt, das Schließen des Fensters lässt die App weiterlaufen, und ein Start beim Anmelden öffnet das Fenster. Ob die App beim Anmelden startet, bleibt unverändert. Nur dieses Gerät ändert sich.';

  @override
  String get settingsDesktopAppOnly => 'Verfügbar in der Desktop-App.';

  @override
  String get settingsAudioOutputNeedsLibmpv =>
      'libmpv auf diesem Computer installieren und die App neu starten, um auszuwählen, wo Ton wiedergegeben wird.';

  @override
  String get settingsUpdatesComeWithSite =>
      'Der Browser nutzt die Version, die diese Website bereitstellt, daher kommen Updates, sobald die Website aktualisiert wird.';

  @override
  String get newsfeedContentBlockingDesktopOnly =>
      'Inhaltsblocker funktioniert im integrierten Reader der Desktop-App.';

  @override
  String get newsfeedReaderUnavailableHere =>
      'Der integrierte Reader ist hier nicht verfügbar. Artikel werden in deinem Browser geöffnet.';

  @override
  String get newsfeedFilterListsNeedBlocking =>
      'Werbe- und Tracker-Blocker aktivieren, um Filterlisten zu verwenden.';

  @override
  String get newsfeedTrustedSitesNeedBlocking =>
      'Werbe- und Tracker-Blocker aktivieren, um vertrauenswürdige Websites auszuwählen.';

  @override
  String get notificationsOffSoundReason =>
      'Benachrichtigungen aktivieren, um einen Ton auszuwählen.';

  @override
  String get notificationsOffScheduleReason =>
      'Benachrichtigungen aktivieren, um festzulegen, wann sie eingehen.';

  @override
  String get notificationsOffEventsReason =>
      'Benachrichtigungen aktivieren, um festzulegen, welche Ereignisse benachrichtigen.';

  @override
  String notificationsMutedReposOfTotal(int muted, int total) {
    return '$muted von $total stummgeschaltet';
  }

  @override
  String get notificationsQuietHoursWindow => 'Zeitfenster';

  @override
  String get notificationsQuietHoursWindowHint =>
      'Start und Ende im 24-Stunden-Format.';

  @override
  String get settingsMembersInviteAdminOnly =>
      'Nur ein Workspace-Admin kann Mitglieder einladen.';

  @override
  String get accountPoolNeedsSecondAccount =>
      'Ein zweites Konto hinzufügen, um die Rotation einzurichten.';

  @override
  String get settingsSandboxBackendNeedsSandboxing =>
      'Sandboxing aktivieren, um ein Backend auszuwählen.';

  @override
  String get settingsPreviewSampleHeading => 'Pull Request bereit zur Prüfung';

  @override
  String get settingsPreviewSampleBody =>
      'Zwei Agenten haben ihre Änderungen abgeschlossen und alle Prüfungen waren erfolgreich.';

  @override
  String get settingsPreviewSampleCaption => 'Warten auf einen Reviewer';

  @override
  String get settingsSearchHint => 'Einstellungen durchsuchen';

  @override
  String settingsSearchNoResults(String query) {
    return 'Keine Einstellung passt zu „$query“.';
  }

  @override
  String get settingsSearchClear => 'Suche löschen';

  @override
  String get scmMenuPull => 'Pull';

  @override
  String get scmMenuPush => 'Push';

  @override
  String get scmMenuFetch => 'Fetch';

  @override
  String get scmMenuCommitStaged => 'Bereitgestellte committen';

  @override
  String get scmMenuCommitAll => 'Alle committen';

  @override
  String get scmMenuUndoLastCommit => 'Letzten Commit rückgängig machen';

  @override
  String get scmMenuAmend => 'Amend';

  @override
  String get scmMenuAmendStaged => 'Amend mit bereitgestellten Änderungen';

  @override
  String get scmMenuAmendAll => 'Amend mit allen Änderungen';

  @override
  String get scmMenuCopyPatch => 'Als Patch kopieren';

  @override
  String get scmMenuPullPush => 'Pull, Push';

  @override
  String get scmMenuSync => 'Synchronisieren';

  @override
  String get scmMenuPullRebase => 'Pull (Rebase)';

  @override
  String get scmMenuFetchPrune => 'Fetch (Prune)';

  @override
  String get scmMenuBranch => 'Branch';

  @override
  String get scmMenuMerge => 'Mergen…';

  @override
  String get scmMenuRebase => 'Rebasen…';

  @override
  String get scmMenuCreate => 'Erstellen…';

  @override
  String get scmMenuRename => 'Umbenennen…';

  @override
  String get scmMenuDelete => 'Löschen…';

  @override
  String get scmMenuDeleteRemote => 'Auf dem Remote löschen…';

  @override
  String get scmMenuStash => 'Stash';

  @override
  String get scmMenuStashUntracked => 'Stash (unversionierte einschließen)';

  @override
  String get scmMenuStashStaged => 'Bereitgestellte stashen';

  @override
  String get scmMenuStashApplyLatest => 'Neuesten anwenden';

  @override
  String get scmMenuStashApply => 'Anwenden…';

  @override
  String get scmMenuStashPopLatest => 'Neuesten poppen';

  @override
  String get scmMenuStashPop => 'Poppen…';

  @override
  String get scmMenuStashDrop => 'Droppen…';

  @override
  String get scmMenuStashDropAll => 'Alle droppen…';

  @override
  String get scmPickMergeBranch => 'Branch zum Mergen auswählen';

  @override
  String get scmPickRebaseBranch => 'Branch zum Rebasen auf auswählen';

  @override
  String get scmRenameBranchTitle => 'Branch umbenennen';

  @override
  String get scmPickDeleteBranch => 'Branch zum Löschen auswählen';

  @override
  String get scmPickDeleteRemoteBranch => 'Remote-Branch zum Löschen auswählen';

  @override
  String get scmCreateTagTitle => 'Tag erstellen';

  @override
  String get scmTagName => 'Tag-Name';

  @override
  String get scmTagMessage => 'Nachricht (optional)';

  @override
  String get scmPickDeleteTag => 'Tag zum Löschen auswählen';

  @override
  String get scmPickDeleteRemoteTag =>
      'Tag zum Löschen auf dem Remote auswählen';

  @override
  String get scmPickStashApply => 'Stash zum Anwenden auswählen';

  @override
  String get scmPickStashPop => 'Stash zum Poppen auswählen';

  @override
  String get scmPickStashDrop => 'Stash zum Droppen auswählen';

  @override
  String get scmNoStashes => 'Keine Stashes';

  @override
  String get scmNothingToPick => 'Nichts zur Auswahl';

  @override
  String get scmDeleteUnmergedTitle => 'Nicht gemergten Branch löschen?';

  @override
  String scmDeleteUnmergedBody(String branch) {
    return '⁨$branch⁩ hat Commits, die auf keinem anderen Branch sind. Durch das Löschen gehen sie verloren.';
  }

  @override
  String get scmDeleteRemoteBranchTitle => 'Branch auf dem Remote löschen?';

  @override
  String scmDeleteRemoteBranchBody(String branch) {
    return '⁨$branch⁩ wird für alle vom Remote entfernt.';
  }

  @override
  String get scmDeleteRemoteTagTitle => 'Tag auf dem Remote löschen?';

  @override
  String scmDeleteRemoteTagBody(String tag) {
    return '⁨$tag⁩ wird für alle vom Remote entfernt.';
  }

  @override
  String get scmDropStashTitle => 'Stash droppen?';

  @override
  String get scmDropStashBody =>
      'Die Änderungen in diesem Stash gehen verloren.';

  @override
  String get scmDropAllStashesTitle => 'Alle Stashes droppen?';

  @override
  String get scmDropAllStashesBody =>
      'Die Änderungen in allen Stashes dieses Checkouts gehen verloren.';

  @override
  String get scmDrop => 'Droppen';

  @override
  String get scmPulled => 'Gepullt';

  @override
  String get scmUpToDate => 'Bereits aktuell';

  @override
  String get scmPullFailed => 'Pull fehlgeschlagen';

  @override
  String get scmFetched => 'Fetch abgeschlossen';

  @override
  String get scmCommitUndone => 'Letzter Commit rückgängig gemacht';

  @override
  String scmMerged(String ref) {
    return '⁨$ref⁩ gemergt';
  }

  @override
  String scmRebased(String ref) {
    return 'Auf ⁨$ref⁩ rebased';
  }

  @override
  String scmBranchRenamed(String branch) {
    return 'Umbenannt in ⁨$branch⁩';
  }

  @override
  String scmBranchDeleted(String branch) {
    return '⁨$branch⁩ gelöscht';
  }

  @override
  String scmRemoteBranchDeleted(String branch) {
    return '⁨$branch⁩ auf dem Remote gelöscht';
  }

  @override
  String scmTagCreated(String tag) {
    return 'Tag ⁨$tag⁩ erstellt';
  }

  @override
  String scmTagDeleted(String tag) {
    return 'Tag ⁨$tag⁩ gelöscht';
  }

  @override
  String scmRemoteTagDeleted(String tag) {
    return 'Tag ⁨$tag⁩ auf dem Remote gelöscht';
  }

  @override
  String get scmStashed => 'Gestasht';

  @override
  String get scmStashApplied => 'Stash angewendet';

  @override
  String get scmStashDropped => 'Stash gedroppt';

  @override
  String get scmStashesDropped => 'Alle Stashes gedroppt';

  @override
  String get scmStashConflict =>
      'Mit Konflikten angewendet. Löse sie in den Dateien. Der Stash wurde behalten.';

  @override
  String get scmCommitMessageNeeded => 'Gib zuerst eine Commit-Nachricht ein';

  @override
  String get scmNoPatch => 'Keine Änderungen zum Kopieren';

  @override
  String get scmActionFailed => 'Git konnte das nicht ausführen';

  @override
  String get scmRefusalNoWorktree =>
      'Dieser Bereich hat kein Checkout des Repositorys';

  @override
  String get scmRefusalDetached => 'Checke zuerst einen Branch aus';

  @override
  String get scmRefusalInvalidName => 'Dieser Name ist ungültig';

  @override
  String get scmRefusalUnknownRef => 'Er existiert nicht mehr';

  @override
  String get scmRefusalExists => 'Dieser Name ist bereits vergeben';

  @override
  String get scmRefusalDirty => 'Committe oder verwirf zuerst die Änderungen';

  @override
  String get scmRefusalConflict =>
      'Es würde zu Konflikten führen, daher wurde nichts geändert';

  @override
  String get scmRefusalNothingToUndo =>
      'Es gibt keinen früheren Commit, zu dem zurückgegangen werden kann';

  @override
  String get scmRefusalCurrentBranch =>
      'Wechsle zuerst auf einen anderen Branch';

  @override
  String get scmRefusalNotMerged => 'Der Branch hat nicht gemergte Commits';

  @override
  String get scmRefusalDefaultBranch =>
      'Der Standard-Branch kann hier nicht gelöscht werden';

  @override
  String get scmRefusalStackLayer => 'Dieser Branch ist Teil des Stacks';

  @override
  String get scmRefusalNothingToStash => 'Keine Änderungen zum Stashen';

  @override
  String get scmRefusalSharedStash =>
      'Stashes sind in diesem Checkout nicht verfügbar';

  @override
  String get scmRefusalTooLarge => 'Die Änderungen sind zu groß zum Kopieren';
}
