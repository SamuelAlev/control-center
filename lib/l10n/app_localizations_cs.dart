// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Czech (`cs`).
class AppLocalizationsCs extends AppLocalizations {
  AppLocalizationsCs([String locale = 'cs']) : super(locale);

  @override
  String steeringForceSendFailed(String error) {
    return 'Teď to nešlo odeslat: $error';
  }

  @override
  String get questionAnswerNotDelivered =>
      'Vaše odpověď nebyla doručena. Otázka už mohla být zodpovězena, nebo agent přestal čekat.';

  @override
  String get succeeded => 'Úspěšně';

  @override
  String agentRunRetryLabel(int number, String time) {
    return 'Opakování #$number · $time';
  }

  @override
  String agentRunStarting(String time) {
    return 'Spouštění · $time';
  }

  @override
  String get agentActivityFollowingLive => 'Sledování živé aktivity';

  @override
  String get agentActivityJumpToLatest => 'Přejít na nejnovější';

  @override
  String get agentActivityLoadFailed =>
      'Aktivitu tohoto běhu se nepodařilo načíst';

  @override
  String get agentActivityNotRecorded =>
      'Pro tento běh nebyla zaznamenána žádná aktivita';

  @override
  String get agentActivityNotRecordedHint =>
      'Běhy, které skončily před zapnutím zachytávání aktivity, nemají časovou osu.';

  @override
  String get agentActivityRunUnavailable => 'Tento běh už není k dispozici';

  @override
  String agentActivitySubagentOf(String agent) {
    return 'Subagent agenta $agent';
  }

  @override
  String get agentActivityUnsupported =>
      'Zachytávání aktivity není na připojeném serveru k dispozici';

  @override
  String get agentActivityUnsupportedHint =>
      'Restartujte aplikaci, aby načetla nejnovější sestavení serveru.';

  @override
  String get agentActivityUnsupportedHintRemote =>
      'Aktualizujte připojený server a restartujte jeho proces cc_server.';

  @override
  String get agentActivityWaiting => 'Čeká se na aktivitu…';

  @override
  String get created => 'Vytvořeno';

  @override
  String dictationStart(String shortcut) {
    return 'Spustit diktování ($shortcut)';
  }

  @override
  String dictationStop(String shortcut) {
    return 'Zastavit diktování ($shortcut)';
  }

  @override
  String dictationHoldToTalkTooltip(String shortcut) {
    return 'Držet a mluvit ($shortcut)';
  }

  @override
  String get dictationReleaseToStop => 'Pusťte pro zastavení';

  @override
  String get dictationFinalizing => 'Dokončuji…';

  @override
  String get dictationListening => 'Poslouchám…';

  @override
  String get dictationUnavailable =>
      'Diktování potřebuje hlasový model na hostiteli serveru. Nastavte ho v nastavení hlasu.';

  @override
  String get dictationFailedToStart => 'Diktování se nepodařilo spustit';

  @override
  String get dictationHoldToTalkTitle => 'Držet a mluvit';

  @override
  String get dictationHoldToTalkDescription =>
      'Držte tlačítko mikrofonu nebo zkratku pro diktování a pusťte pro zastavení. Když je vypnuto, stiskněte jednou pro spuštění a znovu pro zastavení.';

  @override
  String get focusConversation => 'Zaměřit konverzaci';

  @override
  String get ideAgentActivity => 'Aktivita agenta';

  @override
  String get keybindingPushToTalk => 'Stisknout a mluvit';

  @override
  String get agentPermissions => 'Oprávnění agentů';

  @override
  String get agentPermissionsSettingsDescription =>
      'Určete, co agenti smí dělat sami, na co se musí nejdřív zeptat a co nesmí nikdy — podle pracovního prostoru nebo prostoru.';

  @override
  String get agentPermissionsMatrixDescription =>
      'Nastavte rozhodnutí pro každý druh efektu. Pravidla se kaskádově přepisují: prostor přepisuje pracovní prostor, ten předvolbu režimu. Platí nejkonkrétnější pravidlo.';

  @override
  String get guardrailLoading => 'Načítání pravidel…';

  @override
  String get guardrailRulesLoadFailed =>
      'Pravidla oprávnění se nepodařilo načíst.';

  @override
  String get guardrailScopeWorkspace => 'Pracovní prostor';

  @override
  String get guardrailScopeSpace => 'Prostor';

  @override
  String get guardrailSelectSpace => 'Vyberte prostor';

  @override
  String get guardrailNoSpaces =>
      'V tomto pracovním prostoru zatím nejsou žádné prostory.';

  @override
  String get guardrailClassFileDelete => 'Smazat soubor';

  @override
  String get guardrailClassFileWriteOutsideWorktree => 'Zápis mimo worktree';

  @override
  String get guardrailClassGitCommit => 'Vytvořit commit';

  @override
  String get guardrailClassGitPush => 'Odeslat na remote';

  @override
  String get guardrailClassPrCreate => 'Otevřít pull request';

  @override
  String get guardrailClassPrPublish =>
      'Aktualizovat nebo sloučit pull request';

  @override
  String get guardrailClassVendorSyncWrite => 'Zápis do externího trackeru';

  @override
  String get guardrailClassNetworkEgress => 'Přístup k síti';

  @override
  String get guardrailClassSecretAccess => 'Číst tajemství';

  @override
  String get guardrailClassPackageInstall => 'Nainstalovat balíček';

  @override
  String get guardrailClassProcessSpawn => 'Spustit proces';

  @override
  String get guardrailClassWorkspaceMutation =>
      'Změnit strukturu pracovního prostoru';

  @override
  String get guardrailClassEnclosureControl =>
      'Ovládat izolované prostředí (stanici)';

  @override
  String get navRigs => 'Stanice';

  @override
  String get rigsUnsupportedServer =>
      'Tento server nemůže hostovat žádné plochy rig. Zkontrolujte požadavky na hostitele pro počítač, který chcete použít.';

  @override
  String get rigSurfaceComputer => 'Počítač';

  @override
  String get rigSurfaceBrowser => 'Prohlížeč';

  @override
  String get rigSurfaceAndroid => 'Android';

  @override
  String get rigSurfaceIosSimulator => 'Simulátor iOS';

  @override
  String get rigSurfaceAppWindow => 'Okno aplikace';

  @override
  String rigSurfaceBrowserEngine(String engine) {
    return '$engine';
  }

  @override
  String rigBrowserEngineHint(String engine) {
    return 'Jednorázový $engine, izolovaný od vašeho stroje. Otevřete jiný engine a porovnejte stejnou stránku vedle sebe.';
  }

  @override
  String get rigPhaseReady => 'Připraveno';

  @override
  String get rigPhaseStarting => 'Spouštění';

  @override
  String get rigPhaseParked => 'Zaparkováno';

  @override
  String get rigPhaseClosing => 'Zavírání';

  @override
  String get rigPhaseClosed => 'Zavřeno';

  @override
  String get rigPhaseFailed => 'Selhalo';

  @override
  String get rigPhaseUnknown => 'Neznámé';

  @override
  String get rigNotAccelerated => 'Emulováno';

  @override
  String get rigAudioListen => 'Poslouchat stroj';

  @override
  String get rigAudioMute => 'Ztlumit stroj';

  @override
  String get rigYouHaveControl => 'Máte řízení';

  @override
  String get rigBackendAvailable => 'Dostupné';

  @override
  String get rigBackendUnavailable => 'Nedostupné';

  @override
  String get rigEgressNotEnforced =>
      'Síť na tomto backendu není izolovaná — konektivitu si spravuje sám.';

  @override
  String get rigStartMachine => 'Spustit stroj';

  @override
  String get rigStartHint =>
      'Spustí jednorázové VM, které v této konverzaci sdílíte s agenty. Po zavření se zničí a nic v něm se nedotkne vašeho počítače.';

  @override
  String get rigStartAndroidHint =>
      'Připojí se k emulátoru Androidu, který je již spuštěný na serveru. Přístup k síti není izolovaný.';

  @override
  String get rigStartIosHint =>
      'Vytvoří dočasný simulátor iOS na serveru s macOS. Po ukončení testovacího prostředí bude odstraněn; přístup k síti není izolovaný.';

  @override
  String get rigTechnicalDetails => 'Technické podrobnosti';

  @override
  String get rigStopMachine => 'Zastavit stroj';

  @override
  String get rigHomeButton => 'Plocha';

  @override
  String get rigRotateClockwise => 'Otočit po směru hodin';

  @override
  String get rigRotateCounterclockwise => 'Otočit proti směru hodin';

  @override
  String get rigTakeScreenshot => 'Pořídit snímek obrazovky';

  @override
  String get rigScreenshotSaved => 'Snímek obrazovky uložen';

  @override
  String rigScreenshotSaveFailed(String error) {
    return 'Snímek obrazovky se nepodařilo uložit: $error';
  }

  @override
  String get rigSurfaceUnavailable =>
      'Tento server nemůže hostovat tento druh stroje.';

  @override
  String get rigTabNeedsConversation =>
      'Nejprve otevřete konverzaci — stroj k ní patří, abyste vy i agenti viděli stejnou obrazovku.';

  @override
  String get ideMenuSectionTools => 'Nástroje';

  @override
  String get ideMenuSectionMachines => 'Počítače';

  @override
  String get ideMenuSectionReopen => 'Znovu otevřít';

  @override
  String get ideMenuSearchHint => 'Hledat';

  @override
  String get ideMenuNoMatches => 'Žádné shody';

  @override
  String get rigMenuComputer => 'Počítač';

  @override
  String get rigMenuBrowser => 'Prohlížeč';

  @override
  String get rigMenuAndroid => 'Android';

  @override
  String get rigMenuIosSimulator => 'Simulátor iOS';

  @override
  String rigLabelNumbered(String label, String suffix) {
    return '$label $suffix';
  }

  @override
  String ideCloseKeepTitle(String name) {
    return 'Zavřít $name?';
  }

  @override
  String get ideCloseKeepBodyMachine =>
      'Stroj dál běží na pozadí — kdykoli ho znovu otevřete z postranního panelu. Chcete-li uvolnit paměť hned, vypněte ho.';

  @override
  String get ideCloseKeepBodyShell =>
      'Příkaz dál běží na pozadí — shell kdykoli znovu otevřete z postranního panelu. Chcete-li ho zastavit, ukončete ho.';

  @override
  String get ideCloseKeepBodyAgent =>
      'Agent dál pracuje na pozadí — konverzaci kdykoli znovu otevřete z postranního panelu. Chcete-li běh ukončit hned, zastavte ho.';

  @override
  String get ideCloseKeepRunning => 'Nechat běžet';

  @override
  String get ideCloseShutDownMachine => 'Vypnout';

  @override
  String get ideCloseEndShell => 'Ukončit shell';

  @override
  String get ideCloseStopAgent => 'Zastavit agenta';

  @override
  String get rigsSettingsSubtitle =>
      'Co tento server umí spustit, jaké základní obrazy potřebuje a které stroje právě běží';

  @override
  String get rigsCapabilitiesTitle => 'Tento server';

  @override
  String get rigInstallIosAutomation =>
      'Nainstalovat můstek pro automatizaci iOS';

  @override
  String get rigInstallingIosAutomation =>
      'Instaluje se můstek pro automatizaci iOS…';

  @override
  String get rigIosAutomationInstalled =>
      'Můstek pro automatizaci iOS byl nainstalován';

  @override
  String get rigsImagesTitle => 'Základní obrazy';

  @override
  String get rigsImagesHint =>
      'Každá stanice nabootuje jeden z těchto obrazů jen pro čtení. Relace zapisuje do dočasné overlay vrstvy, takže jedna stanice nemůže změnit, z čeho nabootuje další.';

  @override
  String get rigsRunningTitle => 'Právě běží';

  @override
  String get rigsNoneRunning => 'Žádné stroje neběží.';

  @override
  String get rigsCustomImagesTitle => 'Vlastní obrazy (tento pracovní prostor)';

  @override
  String get rigsCustomImagesHint =>
      'Nasměrujte Terminal (VM) nebo Browser (VM) na vlastní obraz — rozšiřte výchozí o nástroje, které projekt potřebuje, nebo použijte kompatibilní obraz z registru. Nové stroje ho použijí, běžící si nechají svůj. Co musí obraz poskytovat, najdete v příručce ke stanicím.';

  @override
  String get rigsCustomTerminalImageLabel => 'Obraz Terminal (VM)';

  @override
  String get rigsCustomBrowserImageLabel => 'Obraz Browser (VM)';

  @override
  String get rigsCustomImagePlaceholder =>
      'např. ghcr.io/acme/dev-shell:1.2 — pro výchozí nechte prázdné';

  @override
  String get rigsCustomImageInvalid =>
      'Zadejte odkaz registru ve tvaru repo/name:tag. Místní cesty a archivy nejsou povoleny.';

  @override
  String get rigsCustomImageSaved =>
      'Uloženo. Nové stroje nabootují tento obraz, běžící si nechají svůj.';

  @override
  String get rigsEgressTitle => 'Egress prohlížeče (tento pracovní prostor)';

  @override
  String get rigsEgressHint =>
      'Další hostitelé, které izolovaný prohlížeč smí kontaktovat — jeden na řádek: přesný hostitel (api.example.com) nebo zástupný znak pro subdomény (*.example.com). Web produktu zůstává povolen vždy. Nové stroje dostanou seznam, běžící si nechají ten, se kterým nabootovaly.';

  @override
  String rigsEgressInvalid(String host) {
    return '„$host“ není platný záznam hostitele.';
  }

  @override
  String get rigsEgressSaved =>
      'Uloženo. Nové stroje prohlížeče tyto hostitele povolí, běžící si nechají své.';

  @override
  String get rigImageInstalled => 'Nainstalováno';

  @override
  String get rigImageNotDownloaded => 'Nestaženo';

  @override
  String get rigImageNotPublished => 'Nezveřejněno';

  @override
  String get rigImageNotPublishedHint =>
      'Pro toto ještě nebyl zveřejněn žádný obraz, takže není co stáhnout. Importujte kompatibilní diskový obraz, abyste to povolili.';

  @override
  String get rigImageDownload => 'Stáhnout';

  @override
  String get rigImageDownloading => 'Stahování…';

  @override
  String get rigImageImport => 'Importovat';

  @override
  String get rigImageImportMessage =>
      'Cesta k diskovému obrazu qcow2 na souborovém systému serveru. Zkopíruje se do úložiště obrazů, soubor se potom může přesunout.';

  @override
  String get rigConnectingStream => 'Připojování ke stanici';

  @override
  String get rigStreamNotAllowed => 'K této stanici nemáte přístup.';

  @override
  String get rigStreamNotRunning => 'Tato stanice už neběží.';

  @override
  String get rigStreamNeedsFfmpeg =>
      'Živý náhled na tomto hostiteli potřebuje ffmpeg. Nainstalujte ffmpeg a znovu otevřete kartu.';

  @override
  String get rigStreamNeedsScreenCapture =>
      'Živé zobrazení vyžaduje nahrávání obrazovky. Povolte ho aplikaci Control Center v Nastavení systému a znovu otevřete kartu.';

  @override
  String get rigStreamEnded => 'Živý náhled skončil.';

  @override
  String get rigStreamFailed => 'Živý náhled se nepodařilo otevřít.';

  @override
  String get rigStreamDisconnected => 'Nepřipojeno k serveru.';

  @override
  String rigDropSendingOne(String name) {
    return 'Kopírování „$name“ do stroje…';
  }

  @override
  String rigDropSendingMany(int count) {
    return 'Kopírování $count souborů do stroje…';
  }

  @override
  String get rigTerminalDropSending => 'Kopírování do stroje…';

  @override
  String get rigTerminalPasteImage => 'Vložený obrázek uložen ve stroji';

  @override
  String get rigPortsTitle => 'Předané porty';

  @override
  String get rigPortsTooltip => 'Porty otevřené uvnitř tohoto stroje';

  @override
  String get rigPortsEmpty =>
      'Zatím nic nenaslouchá. Spusťte server v terminálu — vývojový server na portu 3000 se tu objeví.';

  @override
  String get rigPortsAdd => 'Přidat port';

  @override
  String get rigPortsAddHint => 'Port hosta k předání (např. 3000)';

  @override
  String get rigPortsAutoForward => 'Automaticky předávat porty';

  @override
  String get rigPortsCopyUrl => 'Kopírovat místní URL';

  @override
  String rigPortsCopiedUrl(String url) {
    return 'Zkopírováno $url';
  }

  @override
  String get rigPortsStopForward => 'Zastavit předávání';

  @override
  String get rigPortsExposeLan => 'Sdílet v místní síti';

  @override
  String get rigPortsLanPrivate => 'Jen místně';

  @override
  String get rigPortsLanShared => 'V síti';

  @override
  String get rigPortsSetDomain => 'Nastavit doménu prohlížeče (.test)';

  @override
  String get rigPortsDomainHint =>
      'Doména pro Browser (VM), např. myapp.test — dostupná tam, ne na hostiteli';

  @override
  String get rigPortsProcessUnknown => 'neznámý proces';

  @override
  String get rigPortsInactive => 'nenaslouchá';

  @override
  String get rigPortsTooltipHost => 'Porty otevřené v tomto terminálu';

  @override
  String get rigPortsEmptyHost =>
      'V tomto terminálu zatím nic nenaslouchá. Spusťte server a objeví se tu.';

  @override
  String get rigPortsAddHintHost => 'Port k namapování (např. 5173)';

  @override
  String get rigPortsLocalPortHint => 'Místní port (volitelné)';

  @override
  String rigPortsDestDesktop(int port) {
    return 'localhost:$port';
  }

  @override
  String rigPortsDestBrowser(int port) {
    return 'localhost:$port v prohlížeči (VM)';
  }

  @override
  String get rigPortsDestBrowserUnreachable => 'prohlížeč (VM) není připojen';

  @override
  String rigPortsDestAndroid(int port) {
    return 'localhost:$port na Androidu';
  }

  @override
  String get rigPortsDestAndroidUnreachable => 'Android není připojen';

  @override
  String rigImagesMissing(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Zbývá stáhnout $count základních obrazů',
      many: 'Zbývá stáhnout $count základních obrazů',
      few: 'Zbývá stáhnout $count základní obrazy',
      one: 'Zbývá stáhnout 1 základní obraz',
    );
    return '$_temp0';
  }

  @override
  String get guardrailDecisionAllow => 'Povolit';

  @override
  String get guardrailDecisionPrompt => 'Nejdřív se zeptat';

  @override
  String get guardrailDecisionDeny => 'Zakázat';

  @override
  String get guardrailSourceThisScope => 'Tento rozsah';

  @override
  String get guardrailSourceDefault => 'Vestavěný výchozí';

  @override
  String get guardrailSourcePreset => 'Předvolba režimu';

  @override
  String get guardrailSourceInherited => 'Zděděno';

  @override
  String get guardrailClearToInherited => 'Obnovit zděděné';

  @override
  String get guardrailWhatIf => 'Co kdyby?';

  @override
  String get guardrailWhatIfDescription =>
      'Podívejte se, jak by aktuální pravidla vyřešila akci, stejnou logikou, kterou agenti používají.';

  @override
  String get guardrailProbeActionLabel => 'Akce';

  @override
  String get guardrailProbeCommandLabel => 'Příkaz (volitelné)';

  @override
  String get guardrailProbeCommandHint => 'např. git push origin main';

  @override
  String get guardrailProbeSpaceLabel => 'Prostor (volitelné)';

  @override
  String get guardrailProbeNone => 'Žádný';

  @override
  String get guardrailProbeModeLabel => 'Režim';

  @override
  String get guardrailProbeResult => 'Výsledek';

  @override
  String get guardrailProbeSource => 'Zdroj:';

  @override
  String get guardrailAdapterHarness => 'Vestavěný harness';

  @override
  String get guardrailAdapterClaudeCli => 'Claude CLI';

  @override
  String get obsStatCost => 'náklady';

  @override
  String obsStatDelegatedCost(String amount) {
    return '+$amount delegováno';
  }

  @override
  String get obsStatDuration => 'trvání';

  @override
  String get obsStatTokens => 'tokeny';

  @override
  String get obsStatTools => 'nástroje';

  @override
  String get openAgentActivity => 'Otevřít aktivitu';

  @override
  String get navCalendar => 'Kalendář';

  @override
  String get serverConnection => 'Připojení k serveru';

  @override
  String get serverModeLocal => 'Spustit v této aplikaci';

  @override
  String get serverModeLocalDescription =>
      'Control Center spustí vlastní server na tomto stroji a data drží lokálně.';

  @override
  String get serverRemoteUrl => 'URL serveru';

  @override
  String get serverRemoteDeviceId => 'ID zařízení';

  @override
  String get serverRemotePairingKey => 'Párovací klíč';

  @override
  String get serverRemotePairingKeyHint =>
      'Vložte párovací klíč ze vzdáleného serveru';

  @override
  String get serverSetupInviteCode => 'Kód pozvánky';

  @override
  String get serverSetupInviteCodeHint =>
      'Vložte jednorázový kód pozvánky (nechte prázdné pro párovací klíč)';

  @override
  String get serverDiscoveryTooltip => 'Najít servery v síti';

  @override
  String get serverDiscoveryTitle => 'Servery ve vaší síti';

  @override
  String get serverDiscoverySearching => 'Hledání serverů…';

  @override
  String get serverDiscoveryEmpty =>
      'Žádné servery nenalezeny. Zkontrolujte, že server běží a toto zařízení ho dosáhne, a hledejte znovu.';

  @override
  String get serverDiscoveryRefresh => 'Hledat znovu';

  @override
  String get serverListActive => 'Aktivní';

  @override
  String get serverListSwitch => 'Přepnout';

  @override
  String get serverListAddTitle => 'Přidat server';

  @override
  String get serverListRemoveActiveHint =>
      'Než tento server odeberete, přepněte na jiný.';

  @override
  String get serverSwitchFailedTitle => 'Server se nepodařilo přepnout';

  @override
  String get serverListInsecureBadge => 'Nezabezpečené';

  @override
  String get connectionPathLocal => 'Místní';

  @override
  String get connectionPathLan => 'LAN';

  @override
  String get connectionPathTailnet => 'Tailnet';

  @override
  String get shutdownTitle => 'Vypínání';

  @override
  String get shutdownSubtitle => 'Zavírání místního serveru';

  @override
  String get shutdownServiceApprovals => 'Schválení';

  @override
  String get shutdownServiceBackgroundJobs => 'Úlohy na pozadí';

  @override
  String get shutdownServiceScheduler => 'Plánovač úloh';

  @override
  String get shutdownServiceCalendar => 'Synchronizace kalendáře';

  @override
  String get shutdownServiceWeather => 'Počasí';

  @override
  String get shutdownServiceSoundscape => 'Soundscape';

  @override
  String get shutdownServiceMeetings => 'Schůzky';

  @override
  String get shutdownServiceVoiceModels => 'Hlasové modely';

  @override
  String get shutdownServiceNetworking => 'Síť';

  @override
  String get shutdownServicePresence => 'Přítomnost';

  @override
  String get shutdownServiceDataSync => 'Synchronizace dat';

  @override
  String get shutdownServiceDeviceRelay => 'Relé zařízení';

  @override
  String get shutdownServiceMcpConnections => 'Připojení MCP';

  @override
  String get shutdownServiceCodeEditors => 'Editory kódu';

  @override
  String get serverSharingTitle => 'Sdílet tento server';

  @override
  String get serverSharingDescription =>
      'Zpřístupněte tento server z ostatních zařízení. Nic se veřejně neodhalí, dokud níže nezapnete tunel. Pozvánky k párování automaticky vkládají aktuální adresy serveru — vytvářejte je v nastavení pracovního prostoru.';

  @override
  String get serverSharingUnavailable =>
      'Ovládání sdílení na tomto serveru není k dispozici.';

  @override
  String get serverSharingMdnsLabel => 'Objevování v LAN';

  @override
  String get serverSharingMdnsOn =>
      'Tento server se inzeruje v místní síti (mDNS)';

  @override
  String get serverSharingMdnsOff => 'Neinzeruje se v místní síti (mDNS)';

  @override
  String get serverSharingTunnelLabel => 'Tunel';

  @override
  String get serverSharingTunnelHelper =>
      'Zapnutím tunelu je tento server dostupný z internetu. Veřejné vystavení je volitelné a ve výchozím stavu vypnuté.';

  @override
  String get serverSharingProviderOff => 'Vypnuto';

  @override
  String get serverSharingProviderCloudflared => 'Cloudflared';

  @override
  String get serverSharingProviderNgrok => 'ngrok';

  @override
  String get serverSharingProviderTailscale => 'Tailscale';

  @override
  String get serverSharingPublicUrlLabel => 'Veřejné URL';

  @override
  String get serverSharingTunnelStarting => 'Spouštění tunelu…';

  @override
  String serverSharingTunnelError(String error) {
    return 'Chyba tunelu: $error';
  }

  @override
  String get serverSharingTunnelUpNoUrl =>
      'Tunel běží. Dostanete se k němu na nastaveném DNS hostname.';

  @override
  String get serverSharingRelayLabel => 'Relé';

  @override
  String serverSharingRelayUsage(String amount) {
    return 'Relé za tento měsíc: $amount';
  }

  @override
  String serverSharingRelaySessions(int count) {
    return 'Aktivní relé relace: $count';
  }

  @override
  String get serverSharingUpdateFailedTitle =>
      'Sdílení se nepodařilo aktualizovat';

  @override
  String get pairNewClient => 'Spárovat nového klienta';

  @override
  String get pairClientNameHint =>
      'Označte tohoto klienta (např. Pracovní notebook)';

  @override
  String get pairClientTypeWeb => 'Webový prohlížeč';

  @override
  String get pairClientTypeDesktop => 'Desktopová aplikace';

  @override
  String get pairClientTypePhone => 'Telefon';

  @override
  String get pairAction => 'Spárovat';

  @override
  String get revoke => 'Odvolat';

  @override
  String get pairCredentialsIntro =>
      'Nového klienta připojte těmito údaji, nebo v něm otevřete odkaz.';

  @override
  String get pairLinkLabel => 'Odkaz';

  @override
  String get pairScanQr =>
      'Naskenujte tento QR kód fotoaparátem telefonu pro spárování.';

  @override
  String get pairServerUnreachableTitle => 'Nedostupné';

  @override
  String get pairServerUnreachable =>
      'Ostatní zařízení tento server přímo nedosáhnou, takže se nový klient nemůže připojit. Nastavte veřejné URL serveru, abyste mohli párovat další klienty.';

  @override
  String get serverSetupRunLocal => 'Spustit v této aplikaci';

  @override
  String get serverSetupConnect => 'Připojit';

  @override
  String get serverSetupInvalidUrl =>
      'Zadejte platné URL serveru ws:// nebo wss://.';

  @override
  String get serverSetupCouldNotConnect => 'Připojení se nezdařilo';

  @override
  String get serverSetupErrorUnreachable =>
      'Server se nepodařilo dosáhnout. Zkontrolujte, že běží a toto zařízení ho dosáhne (stejná síť nebo relé).';

  @override
  String get serverSetupErrorIdentityMismatch =>
      'Identita serveru se neshoduje s tou uloženou na tomto zařízení. Pokud byl server přeinstalován nebo resetován, odeberte uložený server a spárujte znovu.';

  @override
  String get serverSetupErrorAuthRejected =>
      'Server toto zařízení odmítl. Zkontrolujte, že párovací klíč a ID zařízení odpovídají tomu, co server vydal.';

  @override
  String get serverSetupErrorInviteRejected =>
      'Tento kód pozvánky je neplatný nebo vypršel. Požádejte o nový.';

  @override
  String get serverSetupErrorGeneric =>
      'Při připojování se něco pokazilo. Technické detaily rozbalíte níže.';

  @override
  String get serverSetupErrorDetails => 'Technické detaily';

  @override
  String get serverActivityTitle => 'Aktivita serveru';

  @override
  String get serverActivityStarting => 'Spouštění místního serveru…';

  @override
  String get serverActivityConnecting => 'Připojování k serveru…';

  @override
  String get serverActivityStartFailed => 'Server se nepodařilo spustit';

  @override
  String get serverActivityDownloadFailed => 'Stažení se nezdařilo';

  @override
  String get serverActivityStatusUnavailable =>
      'Nepodařilo se zjistit stav modelu';

  @override
  String get serverActivityPreparingModel => 'Příprava modelu…';

  @override
  String get serverActivityPortInUse =>
      'Port serveru se již používá. Zastavte druhý proces nebo na serveru zvolte jiný port.';

  @override
  String get serverActivityStartFailedHint =>
      'Zkontrolujte technické detaily a zkuste to znovu v nastavení serveru.';

  @override
  String calendarMoreEvents(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dalších',
      many: '$count dalších',
      few: '$count další',
      one: '1 další',
    );
    return '$_temp0';
  }

  @override
  String calendarAllDayEventCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count událostí',
      many: '$count událostí',
      few: '$count události',
      one: '1 událost',
    );
    return '$_temp0';
  }

  @override
  String get calendarCollapseAllDay => 'Sbalit celodenní události';

  @override
  String get calendarExpandAllDay => 'Rozbalit celodenní události';

  @override
  String get calendarViewMonth => 'Měsíc';

  @override
  String get calendarViewWeek => 'Týden';

  @override
  String get calendarViewAgenda => 'Agenda';

  @override
  String get calendarConnectGoogle => 'Připojit Google Calendar';

  @override
  String get calendarConnectDescription =>
      'Synchronizujte Google Calendar, abyste tu viděli události a dostávali upozornění před začátkem schůzek.';

  @override
  String get calendarDisconnect => 'Odpojit';

  @override
  String get calendarReconnect => 'Znovu připojit';

  @override
  String get calendarEmptyNoEvents => 'V tomto rozsahu nejsou žádné události';

  @override
  String get calendarJoinMeet => 'Připojit se ke schůzce';

  @override
  String get calendarJoinAndRecord => 'Připojit a nahrát';

  @override
  String get calendarRecordFailed => 'Nahrávání se nepodařilo spustit';

  @override
  String get calendarFromCalendar => 'Z kalendáře';

  @override
  String get calendarLinkedMeeting => 'Propojená schůzka';

  @override
  String get calendarToday => 'Dnes';

  @override
  String get calendarAllDay => 'Celý den';

  @override
  String calendarWeekNumber(int number) {
    return 'Týden $number';
  }

  @override
  String get calendarPreviousPeriod => 'Předchozí';

  @override
  String get calendarNextPeriod => 'Další';

  @override
  String calendarLastSynced(String time) {
    return 'Synchronizováno $time';
  }

  @override
  String get calendarNeverSynced => 'Zatím nesynchronizováno';

  @override
  String get calendarSyncing => 'Synchronizace…';

  @override
  String get calendarViewDay => 'Den';

  @override
  String get calendarShow => 'Zobrazit';

  @override
  String get calendarHide => 'Skrýt';

  @override
  String get calendarRsvpGoing => 'Zúčastníte se?';

  @override
  String get calendarRsvpYes => 'Ano';

  @override
  String get calendarRsvpNo => 'Ne';

  @override
  String get calendarRsvpMaybe => 'Možná';

  @override
  String get calendarRsvpFailed => 'Odpověď se nepodařilo aktualizovat';

  @override
  String get calendarNewEvent => 'Nová událost';

  @override
  String get calendarComposerTitleHint => 'Přidejte název';

  @override
  String get calendarComposerStarts => 'Začátek';

  @override
  String get calendarComposerEnds => 'Konec';

  @override
  String get calendarComposerDate => 'Datum';

  @override
  String get calendarComposerEndDate => 'Poslední den';

  @override
  String get calendarComposerGuestsHint => 'Přidejte hosty e-mailem';

  @override
  String get calendarComposerMeet => 'Přidat odkaz Google Meet';

  @override
  String get calendarComposerLocationHint => 'Přidejte místo';

  @override
  String get calendarComposerDescriptionHint => 'Přidejte popis';

  @override
  String get calendarComposerCalendar => 'Kalendář';

  @override
  String get calendarComposerTitleRequired =>
      'Pro uložení události přidejte název';

  @override
  String get calendarComposerInvalidGuests =>
      'Jedna z e-mailových adres hostů není platná';

  @override
  String get calendarComposerEndBeforeStart =>
      'Událost musí skončit až po svém začátku';

  @override
  String get calendarComposerSaveFailed =>
      'Událost se nepodařilo vytvořit. Zkuste to znovu.';

  @override
  String get calendarComposerGuestsNotified =>
      'Hosté dostanou e-mailovou pozvánku od Google.';

  @override
  String get calendarDeleteEvent => 'Smazat událost';

  @override
  String calendarDeleteConfirmTitle(String title) {
    return 'Smazat „$title“?';
  }

  @override
  String get calendarDeleteConfirmBody => 'Bude odstraněna z Google Calendar.';

  @override
  String get calendarDeleteConfirmGuests =>
      'Bude odstraněna z Google Calendar a všichni hosté budou informováni, že byla zrušena.';

  @override
  String get calendarDeleteConfirmInvite =>
      'Bude odstraněna jen z vašeho kalendáře. Organizátor a ostatní hosté ji zachovají.';

  @override
  String get calendarDeleteConfirmRecurring =>
      'Smaže se jen tento výskyt; zbytek série zůstane.';

  @override
  String get calendarDeleteFailed =>
      'Událost se nepodařilo smazat. Zkuste to znovu.';

  @override
  String get calendarMoveFailed =>
      'Událost se nepodařilo přesunout. Vrátila se na původní místo.';

  @override
  String get activityCreatedCalendarEvent => 'Vytvořil(a) událost v kalendáři';

  @override
  String get activityMovedCalendarEvent => 'Přesunul(a) událost v kalendáři';

  @override
  String get activityDeletedCalendarEvent => 'Smazal(a) událost v kalendáři';

  @override
  String get calendarAddAccount => 'Přidat účet kalendáře';

  @override
  String get calendarSettingsTitle => 'Google Calendar';

  @override
  String get calendarSettingsDescription =>
      'Propojte účet Google a synchronizujte události do tohoto workspace. Tyto kalendáře jsou tady vaše.';

  @override
  String get calendarSyncNow => 'Synchronizovat teď';

  @override
  String get calendarNoWorkspace =>
      'Vyberte pracovní prostor pro zobrazení jeho kalendáře';

  @override
  String get notificationMeetingStartsSoon => 'Schůzka brzy začíná';

  @override
  String get notifyMeetingStartsSoon =>
      'Když má schůzka v kalendáři brzy začít';

  @override
  String get notificationCalendarAuthExpiredTitle => 'Kalendář odpojen';

  @override
  String notificationCalendarAuthExpiredBody(String email) {
    return 'Znovu připojte $email a obnovte synchronizaci';
  }

  @override
  String get notificationCalendarAuthExpiredBodyNoEmail =>
      'Znovu připojte kalendář a obnovte synchronizaci';

  @override
  String get notifyCalendarAuthExpired =>
      'Když je potřeba znovu připojit účet kalendáře';

  @override
  String get notificationRigStatusChanged =>
      'Aktualizace izolovaného prostředí';

  @override
  String get notifyRigStatusChanged =>
      'Když někdo převezme izolované prostředí, je uvolněno nebo selže';

  @override
  String get notificationRigTakenOver => 'Izolované prostředí převzato';

  @override
  String get notificationRigTakenOverBody =>
      'Stroj ovládá člověk; agent může sledovat, ale ne jednat.';

  @override
  String get notificationRigReleased => 'Řízení izolovaného prostředí uvolněno';

  @override
  String get notificationRigReleasedBody => 'Agent má stroj zpět.';

  @override
  String get notificationRigReclaimed => 'Izolované prostředí uvolněno';

  @override
  String get notificationRigReclaimedBodyIdle =>
      'Stroj byl nečinný, proto se zavřel a uvolnil paměť.';

  @override
  String get notificationRigReclaimedBodyTtl =>
      'Dosáhl časového limitu a byl zavřen.';

  @override
  String get notificationRigFailed => 'Izolované prostředí selhalo';

  @override
  String get notificationRigFailedBody =>
      'Hypervisor pod ním spadl. Stroj znovu otevřete a pokračujte.';

  @override
  String get calendarAlertLeadTime => 'Předstih upozornění';

  @override
  String get calendarAlertLeadTimeSubtitle =>
      'Jak dlouho před schůzkou vás upozornit';

  @override
  String calendarConnectedAs(String email) {
    return 'Připojeno jako $email';
  }

  @override
  String calendarAttendeesCount(int count) {
    return '$count účastníků';
  }

  @override
  String get calendarEventLabel => 'Událost';

  @override
  String get calendarRecurring => 'Opakovaná událost';

  @override
  String get calendarGoogleMeet => 'Google Meet';

  @override
  String get calendarOrganizer => 'Organizátor';

  @override
  String get calendarYou => 'Vy';

  @override
  String get calendarShowFewer => 'Zobrazit méně';

  @override
  String get calendarRsvpAwaiting => 'Čeká se';

  @override
  String calendarParticipantsCount(int count) {
    return '$count účastníků';
  }

  @override
  String calendarSeeAllParticipants(int count) {
    return 'Zobrazit všech $count účastníků';
  }

  @override
  String calendarRsvpCountYes(int count) {
    return '$count ano';
  }

  @override
  String calendarRsvpCountNo(int count) {
    return '$count ne';
  }

  @override
  String calendarRsvpCountMaybe(int count) {
    return '$count možná';
  }

  @override
  String calendarRsvpCountAwaiting(int count) {
    return '$count čeká';
  }

  @override
  String calendarLeadMinutesOption(int count) {
    return '$count min';
  }

  @override
  String get openInEditorPrompt => 'Otevřít v kterém editoru?';

  @override
  String openInIde(String editor) {
    return 'Otevřít v $editor';
  }

  @override
  String failedToOpenInIde(String editor, String error) {
    return '$editor se nepodařilo otevřít: $error';
  }

  @override
  String get profileSearchHint => 'Hledat pull requesty…';

  @override
  String get stopAgentRun => 'Zastavit běh';

  @override
  String get stopAgentRunConfirm =>
      'Zastavit tento běh? Rozpracovaná práce se ztratí.';

  @override
  String get inProgress => 'Probíhá';

  @override
  String get drafts => 'Koncepty';

  @override
  String get sortOldest => 'Nejstarší';

  @override
  String get sortLargest => 'Největší';

  @override
  String get prFilterTooltip => 'Filtr';

  @override
  String prFilterActiveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count aktivních filtrů',
      many: '$count aktivních filtrů',
      few: '$count aktivní filtry',
      one: '1 aktivní filtr',
    );
    return '$_temp0';
  }

  @override
  String get prFilterAddFilter => 'Přidat filtr…';

  @override
  String get prFilterFieldHint => 'Filtrovat…';

  @override
  String get prFilterCategoryStatus => 'Stav';

  @override
  String get prFilterCategoryAuthor => 'Autor';

  @override
  String get prFilterCategoryReviewer => 'Recenzenti';

  @override
  String get prFilterCategoryContent => 'Obsah';

  @override
  String get prFilterCategoryRepoOwner => 'Vlastník repozitáře';

  @override
  String get prFilterCategoryRepoName => 'Název repozitáře';

  @override
  String get prFilterCategoryOpenedDate => 'Datum otevření';

  @override
  String get prFilterCategoryUpdatedDate => 'Datum aktualizace';

  @override
  String get prFilterQuickToReview => 'Rychlé ke kontrole';

  @override
  String get prFilterClearAll => 'Vymazat filtry';

  @override
  String prFilterMatchCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pull requestů',
      many: '$count pull requestů',
      few: '$count pull requesty',
      one: '1 pull request',
    );
    return '$_temp0';
  }

  @override
  String prFilterHiddenOptions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count možností neodpovídá žádným pull requestům',
      many: '$count možností neodpovídá žádným pull requestům',
      few: '$count možnosti neodpovídají žádným pull requestům',
      one: '1 možnost neodpovídá žádnému pull requestu',
    );
    return '$_temp0';
  }

  @override
  String get prFilterContentHint => 'Název nebo tělo obsahuje…';

  @override
  String get prFilterNoOptions => 'Žádné odpovídající možnosti';

  @override
  String get prFilterChipIs => 'je';

  @override
  String get prFilterChipIsAnyOf => 'je některé z';

  @override
  String get prFilterChipContains => 'obsahuje';

  @override
  String get prFilterChipSince => 'od';

  @override
  String get prFilterAddFilterButton => 'Přidat filtr';

  @override
  String prFilterClearCategory(String category) {
    return 'Vymazat filtr $category';
  }

  @override
  String get prFilterCurrentUser => 'Aktuální uživatel';

  @override
  String get prStatusDraft => 'Koncept';

  @override
  String get prStatusOpen => 'Otevřený';

  @override
  String get prStatusInReview => 'V kontrole';

  @override
  String get prStatusChangesRequested => 'Vyžádány změny';

  @override
  String get prStatusApproved => 'Schváleno';

  @override
  String get prStatusMerged => 'Sloučeno';

  @override
  String get prStatusClosed => 'Zavřeno';

  @override
  String get prDateWindowDay => 'před 1 dnem';

  @override
  String get prDateWindowThreeDays => 'před 3 dny';

  @override
  String get prDateWindowWeek => 'před 1 týdnem';

  @override
  String get prDateWindowMonth => 'před 1 měsícem';

  @override
  String get prDateWindowThreeMonths => 'před 3 měsíci';

  @override
  String get prDateWindowSixMonths => 'před 6 měsíci';

  @override
  String get prDateWindowYear => 'před 1 rokem';

  @override
  String get prDisplayOptions => 'Možnosti zobrazení';

  @override
  String get prDisplayGrouping => 'Seskupení';

  @override
  String get prDisplayOrdering => 'Řazení';

  @override
  String get prDisplayShowDrafts => 'Zobrazit koncepty';

  @override
  String get prDisplayMergedWindow => 'Okno sloučení';

  @override
  String get prDisplayMergedWindowDay => 'Poslední den';

  @override
  String get prDisplayMergedWindowWeek => 'Poslední týden';

  @override
  String get prDisplayMergedWindowMonth => 'Poslední měsíc';

  @override
  String get prDisplayProperties => 'Zobrazené vlastnosti';

  @override
  String get prGroupingRepository => 'Repozitář';

  @override
  String get prGroupingAuthor => 'Autor';

  @override
  String get prGroupingStatus => 'Stav';

  @override
  String get prGroupingNone => 'Bez seskupení';

  @override
  String get prPropertyRepository => 'Repozitář';

  @override
  String get prPropertyId => 'ID';

  @override
  String get prPropertyBranch => 'Větev';

  @override
  String get prPropertyUpdated => 'Aktualizováno';

  @override
  String get prPropertyAuthor => 'Autor';

  @override
  String get prPropertyChecks => 'Kontroly';

  @override
  String get prPropertyDiff => 'Diff';

  @override
  String get prPropertyComments => 'Komentáře';

  @override
  String get keybindingOpenFilterMenu => 'Otevřít nabídku filtrů';

  @override
  String countSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count vybráno',
      many: '$count vybráno',
      few: '$count vybrány',
      one: '1 vybráno',
    );
    return '$_temp0';
  }

  @override
  String get summary => 'Shrnutí';

  @override
  String get kbMove => 'pohyb';

  @override
  String get kbSearch => 'hledat';

  @override
  String get kbViewed => 'zhlédnuto';

  @override
  String get kbCollapse => 'sbalit';

  @override
  String get appearance => 'Vzhled';

  @override
  String get appearanceSettingsDescription => 'Motiv, jazyk a typografie.';

  @override
  String get notificationsSettingsDescription =>
      'Vyberte, která oznámení agenta a pracovního prostoru chcete dostávat.';

  @override
  String get advanced => 'Pokročilé';

  @override
  String get accounts => 'Účty';

  @override
  String get mcpServers => 'Servery MCP';

  @override
  String get remoteControlAndDevices => 'Vzdálené ovládání a zařízení';

  @override
  String get remoteControlAndDevicesSettingsDescription =>
      'Spárujte telefony a nastavte server vzdáleného ovládání.';

  @override
  String get voiceAndMeetingsSettingsDescription =>
      'Modely řeči a diarizace, které tento server hostuje.';

  @override
  String get needsSetupLabel => 'Vyžaduje nastavení';

  @override
  String get collapseSidebar => 'Sbalit postranní panel';

  @override
  String get expandSidebar => 'Rozbalit postranní panel';

  @override
  String get filterSpacesHint => 'Filtrovat prostory';

  @override
  String noSpacesMatch(String query) {
    return 'Žádné prostory neodpovídají „$query“';
  }

  @override
  String get privacy => 'Soukromí';

  @override
  String get sendDiffContentTitle => 'Odesílat obsah diffu do AI adaptéru';

  @override
  String get diffSharingOnSubtitle =>
      'Do promptů agenta se pro hlubší kontrolu vkládají surové řádky diffu.';

  @override
  String get diffSharingOffSubtitle =>
      'Agenti používají jen strukturovaná metadata (cesty k souborům, čísla řádků, popis PR); surový kód aplikaci neopustí.';

  @override
  String get errorReportingTitle => 'Sdílet hlášení pádů';

  @override
  String get errorReportingOnSubtitle =>
      'Diagnostika pádů, chyb a výkonu se odesílá kvůli opravám.';

  @override
  String get errorReportingOffSubtitle =>
      'Diagnostika je vypnutá. Hlášení pádů ani chyb se neodesílají.';

  @override
  String get onboardingDiagnosticsTitle => 'Pomozte vylepšit Control Center';

  @override
  String get onboardingDiagnosticsSubtitle =>
      'Odesílejte diagnostiku pádů, chyb a výkonu, abychom problémy opravili rychleji. Změnit to můžete kdykoli v Nastavení → Soukromí.';

  @override
  String get usageAnalyticsTitle => 'Sdílet analytiku používání';

  @override
  String get usageAnalyticsOnSubtitle =>
      'Všichni klienti tohoto serveru odesílají pseudonymní události používání (obrazovky, akce, počty). Nikdy jména, obsah zpráv, cesty k souborům ani e-mailové adresy.';

  @override
  String get usageAnalyticsOffSubtitle =>
      'Analytika používání je vypnutá. Žádný klient tohoto serveru neodesílá události používání.';

  @override
  String get usageAnalyticsManagedOnSubtitle =>
      'Klienti tohoto serveru odesílají pseudonymní události používání. Změnit to může jen správce serveru.';

  @override
  String get usageAnalyticsManagedOffSubtitle =>
      'Analytika používání je na tomto serveru vypnutá. Změnit to může jen správce serveru.';

  @override
  String get onboardingUsageAnalyticsSubtitle =>
      'Odesílejte pseudonymní události používání ze všech klientů tohoto serveru, abychom věděli, které funkce pomáhají. Nikdy jména, obsah zpráv, cesty k souborům ani e-mailové adresy. Změnit to můžete kdykoli v Nastavení → Soukromí.';

  @override
  String get blocked => 'Blokováno';

  @override
  String get idle => 'Nečinný';

  @override
  String get noRunsYet => 'Zatím žádné běhy';

  @override
  String get copyPath => 'Kopírovat cestu';

  @override
  String get copyRelativePath => 'Kopírovat relativní cestu';

  @override
  String get nameRequired => 'Název je povinný';

  @override
  String get import => 'Importovat';

  @override
  String watchVideoOn(String provider) {
    return 'Sledovat video na $provider';
  }

  @override
  String get branchTemplate => 'Šablona názvu větve';

  @override
  String get branchTemplateDescription =>
      'Vzor větve vytvořené při spuštění ticketu v izolovaném worktree.';

  @override
  String branchTemplatePreview(String example) {
    return 'Příklad: $example';
  }

  @override
  String get deletePipelineRun => 'Smazat běh pipeline';

  @override
  String deletePipelineRunConfirm(String pipeline) {
    return 'Smazat tento běh „$pipeline“? Tuto akci nelze vrátit zpět.';
  }

  @override
  String errorDeletingPipelineRun(String error) {
    return 'Chyba při mazání běhu pipeline: $error';
  }

  @override
  String get deleteTicket => 'Smazat ticket';

  @override
  String get ticketStartNeedsSpace => 'Žádný prostor pro práci';

  @override
  String get ticketStartWithAi => 'Spustit s AI';

  @override
  String get ticketOpenConversation => 'Otevřít konverzaci';

  @override
  String get ticketStartNoModelTitle => 'Žádný výchozí model';

  @override
  String get ticketStartNoModelBody =>
      'Spuštění ticketu s AI použije výchozí model pracovního prostoru, a ten není nastaven. Vyberte ho v Nastavení a spusťte to znovu.';

  @override
  String get ticketStartOpenModels => 'Otevřít nastavení modelů';

  @override
  String deleteTicketConfirm(String title) {
    return 'Smazat „$title“? Tuto akci nelze vrátit zpět.';
  }

  @override
  String errorDeletingTicket(String error) {
    return 'Chyba při mazání ticketu: $error';
  }

  @override
  String deleteWorkspaceConfirm(String name) {
    return 'Smazat „$name“? Propojené repozitáře na disku zůstanou nedotčené.';
  }

  @override
  String errorDeletingWorkspace(String error) {
    return 'Chyba při mazání pracovního prostoru: $error';
  }

  @override
  String get indexCode => 'Indexovat kód';

  @override
  String get indexNoGrammars => 'Gramatiky kódu nejsou nainstalované';

  @override
  String get indexFailed => 'Indexování selhalo';

  @override
  String indexedSymbolsCount(int count) {
    return 'Indexováno $count symbolů';
  }

  @override
  String get nodeConfigReducer => 'Reducer';

  @override
  String get nodeConfigReducerHelp =>
      'Jak sloučit, když tento výstupní klíč už má hodnotu';

  @override
  String get nodeConfigTimeoutMs => 'Časový limit (ms)';

  @override
  String get nodeConfigRetryAttempts => 'Počet pokusů';

  @override
  String get nodeConfigContinueOnFail => 'Pokračovat, pokud tento krok selže';

  @override
  String get nodeConfigOutputSchema => 'Výstupní schéma (JSON)';

  @override
  String get nodeConfigOutputSchemaHelp =>
      'JSON Schema, které musí výstup kroku splnit';

  @override
  String get nodeConfigBackupRetentionDays => 'Smazat zálohy starší než (dny)';

  @override
  String get nodeConfigBackupRetentionDaysHelp =>
      'Mažou se pouze zálohy tohoto pracovního prostoru. Zadejte kladný počet dní.';

  @override
  String get diffLineDisplay => 'Dlouhé řádky v diffech';

  @override
  String get diffLineDisplayDescription =>
      'Zalamovat dlouhé řádky, nebo je posouvat vodorovně';

  @override
  String get diffLineWrap => 'Zalamovat';

  @override
  String get diffLineScroll => 'Posouvat vodorovně';

  @override
  String get actions => 'Akce';

  @override
  String get activate => 'Aktivovat';

  @override
  String get activity => 'Aktivita';

  @override
  String get activitySearchHint => 'Hledat v aktivitě';

  @override
  String get activityNoMatches => 'Žádná aktivita neodpovídá filtrům';

  @override
  String activityPageRange(int start, int end, int total) {
    return '$start–$end z $total';
  }

  @override
  String get activityPreviousPage => 'Předchozí stránka';

  @override
  String get activityNextPage => 'Další stránka';

  @override
  String get activityNetworkLocal => 'Localhost';

  @override
  String activityFilterIp(String ip) {
    return 'IP $ip';
  }

  @override
  String activityFilterCountry(String country) {
    return 'Země $country';
  }

  @override
  String get activitySavedWorkspaceLogo => 'Logo pracovního prostoru uloženo';

  @override
  String activityVerbCreated(String target) {
    return 'Vytvořeno: $target';
  }

  @override
  String activityVerbUpdated(String target) {
    return 'Aktualizováno: $target';
  }

  @override
  String activityVerbDeleted(String target) {
    return 'Smazáno: $target';
  }

  @override
  String activityVerbAdded(String target) {
    return 'Přidáno: $target';
  }

  @override
  String activityVerbRemoved(String target) {
    return 'Odebráno: $target';
  }

  @override
  String activityVerbInvited(String target) {
    return 'Pozváno: $target';
  }

  @override
  String activityVerbChanged(String target) {
    return 'Změněno: $target';
  }

  @override
  String activityVerbStarted(String target) {
    return 'Spuštěno: $target';
  }

  @override
  String activityVerbStopped(String target) {
    return 'Zastaveno: $target';
  }

  @override
  String activityVerbWrote(String target) {
    return 'Zapsáno: $target';
  }

  @override
  String get activityTargetAgent => 'agent';

  @override
  String get activityTargetTicket => 'ticket';

  @override
  String get activityTargetWorkspace => 'pracovní prostor';

  @override
  String get activityTargetRepository => 'repozitář';

  @override
  String get activityTargetMember => 'člen';

  @override
  String get activityTargetInvite => 'pozvánka';

  @override
  String get activityTargetSpace => 'prostor';

  @override
  String get activityTargetMessage => 'zpráva';

  @override
  String get activityTargetCache => 'cache';

  @override
  String get activityTargetFile => 'soubor';

  @override
  String get activityTargetPipeline => 'pipeline';

  @override
  String get activityTargetProvider => 'poskytovatel';

  @override
  String get activityTargetModel => 'model';

  @override
  String get activityTargetSkill => 'dovednost';

  @override
  String get activityTargetTodo => 'úkol';

  @override
  String get activityTargetMeeting => 'schůzka';

  @override
  String get activityTargetProject => 'projekt';

  @override
  String get activityTargetTeam => 'tým';

  @override
  String get activityTargetDevice => 'zařízení';

  @override
  String get activityTargetPreference => 'předvolba';

  @override
  String get activityTargetBudget => 'rozpočet';

  @override
  String activityVerbApproved(String target) {
    return 'Schváleno: $target';
  }

  @override
  String activityVerbArchived(String target) {
    return 'Archivováno: $target';
  }

  @override
  String activityVerbAssigned(String target) {
    return 'Přiřazeno: $target';
  }

  @override
  String activityVerbBackedUp(String target) {
    return 'Zálohováno: $target';
  }

  @override
  String activityVerbCancelled(String target) {
    return 'Zrušeno: $target';
  }

  @override
  String activityVerbCleared(String target) {
    return 'Vymazáno: $target';
  }

  @override
  String activityVerbClosed(String target) {
    return 'Zavřeno: $target';
  }

  @override
  String activityVerbCommitted(String target) {
    return 'Commitnuto: $target';
  }

  @override
  String activityVerbCompacted(String target) {
    return 'Zkomprimováno: $target';
  }

  @override
  String activityVerbCompleted(String target) {
    return 'Dokončeno: $target';
  }

  @override
  String activityVerbConnected(String target) {
    return 'Připojeno: $target';
  }

  @override
  String activityVerbContinued(String target) {
    return 'Pokračováno: $target';
  }

  @override
  String activityVerbDisconnected(String target) {
    return 'Odpojeno: $target';
  }

  @override
  String activityVerbDispatched(String target) {
    return 'Odesláno: $target';
  }

  @override
  String activityVerbDrained(String target) {
    return 'Vyprázdněno: $target';
  }

  @override
  String activityVerbEnrolled(String target) {
    return 'Zaregistrováno: $target';
  }

  @override
  String activityVerbEstimated(String target) {
    return 'Odhadnuto: $target';
  }

  @override
  String activityVerbImported(String target) {
    return 'Importováno: $target';
  }

  @override
  String activityVerbInstalled(String target) {
    return 'Nainstalováno: $target';
  }

  @override
  String activityVerbKilled(String target) {
    return 'Ukončeno: $target';
  }

  @override
  String activityVerbMarked(String target) {
    return 'Označeno: $target';
  }

  @override
  String activityVerbMerged(String target) {
    return 'Sloučeno: $target';
  }

  @override
  String activityVerbOpened(String target) {
    return 'Otevřeno: $target';
  }

  @override
  String activityVerbPaused(String target) {
    return 'Pozastaveno: $target';
  }

  @override
  String activityVerbPolled(String target) {
    return 'Dotázáno: $target';
  }

  @override
  String activityVerbPrepared(String target) {
    return 'Připraveno: $target';
  }

  @override
  String activityVerbProcessed(String target) {
    return 'Zpracováno: $target';
  }

  @override
  String activityVerbPublished(String target) {
    return 'Zveřejněno: $target';
  }

  @override
  String activityVerbRefined(String target) {
    return 'Upřesněno: $target';
  }

  @override
  String activityVerbRefreshed(String target) {
    return 'Obnoveno: $target';
  }

  @override
  String activityVerbRegistered(String target) {
    return 'Zaregistrováno: $target';
  }

  @override
  String activityVerbRenamed(String target) {
    return 'Přejmenováno: $target';
  }

  @override
  String activityVerbReordered(String target) {
    return 'Přeuspořádáno: $target';
  }

  @override
  String activityVerbResponded(String target) {
    return 'Odpovězeno na $target';
  }

  @override
  String activityVerbRestored(String target) {
    return 'Obnoveno: $target';
  }

  @override
  String activityVerbResumed(String target) {
    return 'Pokračováno: $target';
  }

  @override
  String activityVerbRetried(String target) {
    return 'Zopakováno: $target';
  }

  @override
  String activityVerbReverted(String target) {
    return 'Vráceno: $target';
  }

  @override
  String activityVerbReviewed(String target) {
    return 'Zkontrolováno: $target';
  }

  @override
  String activityVerbRan(String target) {
    return 'Spuštěno: $target';
  }

  @override
  String activityVerbSelected(String target) {
    return 'Vybráno: $target';
  }

  @override
  String activityVerbSent(String target) {
    return 'Odesláno: $target';
  }

  @override
  String activityVerbStaged(String target) {
    return 'Zařazeno do stage: $target';
  }

  @override
  String activityVerbSteered(String target) {
    return 'Usměrněno: $target';
  }

  @override
  String activityVerbSubmitted(String target) {
    return 'Odesláno: $target';
  }

  @override
  String activityVerbSynced(String target) {
    return 'Synchronizováno: $target';
  }

  @override
  String activityVerbToggled(String target) {
    return 'Přepnuto: $target';
  }

  @override
  String activityVerbUninstalled(String target) {
    return 'Odinstalováno: $target';
  }

  @override
  String activityVerbUnstaged(String target) {
    return 'Odebráno ze stage: $target';
  }

  @override
  String get activityTargetActionPolicy => 'politika akcí';

  @override
  String get activityTargetGoalRun => 'běh cíle';

  @override
  String get activityTargetRunLog => 'protokol běhu';

  @override
  String get activityTargetWorkingMemory => 'pracovní paměť';

  @override
  String get activityTargetRoutingPolicy => 'politika směrování';

  @override
  String get activityTargetAutonomy => 'autonomie';

  @override
  String get activityTargetCalendar => 'kalendář';

  @override
  String get activityTargetChecker => 'kontrola';

  @override
  String get activityTargetEditor => 'editor';

  @override
  String get activityTargetConfirmation => 'potvrzení';

  @override
  String get activityTargetTunnel => 'tunel';

  @override
  String get activityTargetConversation => 'konverzace';

  @override
  String get activityTargetCredentials => 'přihlašovací údaje';

  @override
  String get activityTargetDictation => 'diktování';

  @override
  String get activityTargetAgentRun => 'běh agenta';

  @override
  String get activityTargetEvalSuite => 'sada eval';

  @override
  String get activityTargetWorker => 'worker';

  @override
  String get activityTargetWorktree => 'worktree';

  @override
  String get activityTargetMcpServer => 'server MCP';

  @override
  String get activityTargetMemoryAccessGrant => 'přístup k paměti';

  @override
  String get activityTargetMemoryDomain => 'doména paměti';

  @override
  String get activityTargetMemoryFact => 'fakt paměti';

  @override
  String get activityTargetMemoryPolicy => 'politika paměti';

  @override
  String get activityTargetFeed => 'kanál';

  @override
  String get activityTargetNote => 'poznámka';

  @override
  String get activityTargetPipelineRun => 'běh pipeline';

  @override
  String get activityTargetPipelineTrigger => 'spouštěč pipeline';

  @override
  String get activityTargetPlan => 'plán';

  @override
  String get activityTargetPullRequest => 'pull request';

  @override
  String get activityTargetReview => 'kontrola';

  @override
  String get activityTargetProcess => 'proces';

  @override
  String get activityTargetProviderPolicy => 'politika poskytovatele';

  @override
  String get activityTargetReaction => 'reakce';

  @override
  String get activityTargetReviewSpace => 'prostor kontroly';

  @override
  String get activityTargetReviewStudio => 'studio kontroly';

  @override
  String get activityTargetServerData => 'data serveru';

  @override
  String get activityTargetSoundscape => 'soundscape';

  @override
  String get activityTargetSession => 'relace';

  @override
  String get activityTargetTerminal => 'terminál';

  @override
  String get activityTargetTicketLink => 'odkaz ticketu';

  @override
  String get activityTargetTicketSync => 'synchronizace ticketu';

  @override
  String get activityTargetProfile => 'profil';

  @override
  String get activityTargetVoiceProfile => 'hlasový profil';

  @override
  String get activityTargetWeather => 'předpověď počasí';

  @override
  String get activityTargetWorkProduct => 'pracovní produkt';

  @override
  String get activityChangedMemberRole => 'Změněna role člena';

  @override
  String get activityChangedMemberRepoAccess =>
      'Změněn přístup člena k repozitáři';

  @override
  String get activityRefreshedWeather => 'Obnovena předpověď počasí';

  @override
  String get activitySetWeatherLocation => 'Nastaveno místo počasí';

  @override
  String get activityClearedWeatherLocation => 'Vymazáno místo počasí';

  @override
  String get activityMarkedAllArticlesRead =>
      'Všechny články označeny jako přečtené';

  @override
  String get activityMarkedArticleRead => 'Článek označen jako přečtený';

  @override
  String get activityUpdatedSavedArticle => 'Aktualizován uložený článek';

  @override
  String get activityTookOverSession => 'Relace převzata';

  @override
  String get activityHandedBackSession => 'Relace vrácena';

  @override
  String get activityCommittedAndPushed => 'Commitnuto a odesláno';

  @override
  String get activityBackedUpServer => 'Zálohována data serveru';

  @override
  String get activityRespondedToInvitation =>
      'Odpovězeno na pozvánku k události';

  @override
  String get activityDisconnectedCalendar => 'Kalendář odpojen';

  @override
  String get activityMarkedFileViewed => 'Soubor označen jako zhlédnutý';

  @override
  String get activityRespondedToApproval => 'Odpovězeno na žádost o schválení';

  @override
  String get activityChangedTunnel => 'Změněno nastavení tunelu';

  @override
  String get activitySentMessageToAgent => 'Odeslána zpráva agentovi';

  @override
  String get activityOpenedReviewSpace => 'Otevřen prostor kontroly';

  @override
  String get activityOpenedStandingConversation => 'Otevřena stálá konverzace';

  @override
  String get activityStartedRecording => 'Nahrávání spuštěno';

  @override
  String get activityStoppedRecording => 'Nahrávání zastaveno';

  @override
  String get activityToggledMcpServer => 'Přepnut server MCP';

  @override
  String get activitySavedApiKey => 'Uložen API klíč';

  @override
  String get activityRemovedProviderCredential =>
      'Odebrány přihlašovací údaje poskytovatele';

  @override
  String get activityUpdatedLinkedRepos => 'Aktualizovány propojené repozitáře';

  @override
  String get activityUnlinkedRepo => 'Odpojen repozitář';

  @override
  String get activityUpdatedActionItem => 'Aktualizována akční položka';

  @override
  String get activityAdoptedFirstModelPick =>
      'Vybral model, který se stal výchozím modelem pracovního prostoru';

  @override
  String adRulesCount(int count) {
    return '$count pravidel reklam';
  }

  @override
  String get adapter => 'Adaptér';

  @override
  String get adapters => 'Adaptéry';

  @override
  String get adaptersAutoDetected =>
      'Automaticky zjištění runneri agentů na tomto stroji. Nainstalujte chybějící nástroje CLI a povolíte další.';

  @override
  String get add => 'Přidat';

  @override
  String get addAComment => 'Přidat komentář';

  @override
  String get addAReaction => 'Přidat reakci';

  @override
  String get addASuggestion => 'Přidat návrh';

  @override
  String get addEmoji => 'Přidat emoji';

  @override
  String get addFeed => 'Přidat kanál';

  @override
  String get addressBarHint => 'Zadejte URL';

  @override
  String get addFromFile => 'Přidat ze souboru';

  @override
  String get addGif => 'Přidat GIF';

  @override
  String get addLocalCheckoutDescription =>
      'Přidejte místní checkout a začněte ho v tomto pracovním prostoru cílit.';

  @override
  String get addRepository => 'Přidat repozitář';

  @override
  String addSelectedRepositories(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Přidat $count repozitářů',
      many: 'Přidat $count repozitářů',
      few: 'Přidat $count repozitáře',
      one: 'Přidat repozitář',
    );
    return '$_temp0';
  }

  @override
  String get addRepoBrowseIntro =>
      'Procházejte složky na stroji se serverem a vyberte git checkouty k registraci.';

  @override
  String get selectThisFolder => 'Vybrat tuto složku';

  @override
  String get deselectThisFolder => 'Zrušit výběr této složky';

  @override
  String get goUp => 'Nahoru';

  @override
  String get noSubfoldersHere => 'Tady nejsou žádné podsložky';

  @override
  String get notAGitRepository => 'Tato složka není git repozitář.';

  @override
  String get addToken => 'Přidat token';

  @override
  String get addWorkspace => 'Přidat pracovní prostor';

  @override
  String get addWorkspaceEllipsis => 'Přidat pracovní prostor…';

  @override
  String get added => 'Přidáno';

  @override
  String get addingEllipsis => 'Přidávání…';

  @override
  String get agent => 'Agent';

  @override
  String conversationCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count konverzací',
      many: '$count konverzací',
      few: '$count konverzace',
      one: '$count konverzace',
    );
    return '$_temp0';
  }

  @override
  String conversationChildrenRunning(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pracuje',
      many: '$count pracuje',
      few: '$count pracují',
      one: '1 pracuje',
    );
    return '$_temp0';
  }

  @override
  String get conversationShowChildren => 'Zobrazit podřízené konverzace';

  @override
  String get conversationHideChildren => 'Skrýt podřízené konverzace';

  @override
  String conversationTreeMenu(String title) {
    return 'Možnosti pro $title';
  }

  @override
  String childConversationOpenParent(String parent) {
    return 'Otevřít $parent';
  }

  @override
  String get childConversationParent => 'Nadřazená konverzace';

  @override
  String get childConversationClose => 'Zavřít';

  @override
  String get childConversationTask => 'Úkol';

  @override
  String get agentName => 'Název agenta';

  @override
  String get agents => 'Agenti';

  @override
  String get usersMentionSection => 'Lidé';

  @override
  String get ticketsMentionSection => 'Tickety';

  @override
  String get pullRequestsMentionSection => 'Pull requesty';

  @override
  String get meetingsMentionSection => 'Schůzky';

  @override
  String get entityRefTicketFallback => 'Ticket';

  @override
  String get entityRefPrFallback => 'Pull request';

  @override
  String get entityRefMeetingFallback => 'Schůzka';

  @override
  String get aiReview => 'AI kontrola';

  @override
  String get all => 'Vše';

  @override
  String get allCommits => 'Všechny commity';

  @override
  String get allSources => 'Všechny zdroje';

  @override
  String get allow => 'Povolit';

  @override
  String get apiKeys => 'API klíče';

  @override
  String get appFont => 'Písmo aplikace';

  @override
  String get appLogLevelDebugDescription => 'Přidá podrobné stopy — pro vývoj.';

  @override
  String get appLogLevelDebugLabel => 'Ladění';

  @override
  String get appLogLevelErrorDescription => 'Jen neočekávané chyby a výjimky.';

  @override
  String get appLogLevelErrorLabel => 'Chyba';

  @override
  String get appLogLevelInfoDescription =>
      'Přidá zprávy o životním cyklu a stavu.';

  @override
  String get appLogLevelInfoLabel => 'Info';

  @override
  String get appLogLevelNoneDescription => 'Žádný výstup do konzole.';

  @override
  String get appLogLevelNoneLabel => 'Žádný';

  @override
  String get appLogLevelVerboseDescription =>
      'Všechno. Extrémně hlučné — jen pro ladění.';

  @override
  String get appLogLevelVerboseLabel => 'Podrobné';

  @override
  String get appLogLevelWarningDescription =>
      'Přidá varování a obnovitelné problémy.';

  @override
  String get appLogLevelWarningLabel => 'Varování';

  @override
  String get appearanceLanguage => 'Vzhled a jazyk';

  @override
  String get apply => 'Použít';

  @override
  String get approve => 'Schválit';

  @override
  String get quickApprovePullRequest => 'Schválit tento pull request';

  @override
  String get githubBotAccount => 'Bot';

  @override
  String get agentApprovalRequired => 'Vyžadováno schválení';

  @override
  String agentApprovalsMoreWaiting(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dalších čeká',
      many: '$count dalších čeká',
      few: '$count další čekají',
      one: '1 další čeká',
    );
    return '$_temp0';
  }

  @override
  String get approved => 'Schváleno';

  @override
  String get articleNoun => 'Článek';

  @override
  String get articlesSubscribed => 'Články z odebíraných kanálů.';

  @override
  String get askAi => 'Zeptat se AI';

  @override
  String get askAiReviewDescription => 'Požádat AI o kontrolu tohoto PR';

  @override
  String get assignees => 'Přiřazení';

  @override
  String get attachImage => 'Přiložit obrázek';

  @override
  String get audioInput => 'Zvukový vstup';

  @override
  String get audioOutput => 'Zvukový výstup';

  @override
  String get authenticationToken => 'Autentizační token';

  @override
  String get autoRecommended => 'Auto (doporučeno)';

  @override
  String get available => 'Dostupné';

  @override
  String get back => 'Zpět';

  @override
  String get backLabel => 'Zpět';

  @override
  String get backend => 'Backend';

  @override
  String get blockAdsTrackers => 'Blokovat reklamy, trackery a cookie bannery';

  @override
  String get blocking => 'Blokování';

  @override
  String get bookmarkLabel => 'Záložka';

  @override
  String get briefDescription => 'Stručný popis';

  @override
  String get bugLabel => 'Chyba';

  @override
  String get bundledDefaultsNeverUpdated =>
      'Balené výchozí — nikdy neaktualizováno';

  @override
  String get cancel => 'Zrušit';

  @override
  String get cancelEdit => 'Zrušit úpravy';

  @override
  String get categoryNavigation => 'Navigace';

  @override
  String get change => 'Změnit';

  @override
  String get changesRequested => 'Vyžádány změny';

  @override
  String get spacesMentionSection => 'Prostory';

  @override
  String get checkForUpdates => 'Zkontrolovat aktualizace';

  @override
  String get checking => 'Kontrola';

  @override
  String get checkingEllipsis => 'Kontrola…';

  @override
  String get chooseAppFont => 'Vybrat písmo aplikace';

  @override
  String get chooseCodeFont => 'Vybrat písmo kódu';

  @override
  String get clear => 'Vymazat';

  @override
  String get clickToRetry => 'Klikněte pro opakování';

  @override
  String get close => 'Zavřít';

  @override
  String get closeEsc => 'Zavřít (Esc)';

  @override
  String get closeReader => 'Zavřít čtečku';

  @override
  String get closed => 'Zavřeno';

  @override
  String get codeFont => 'Písmo kódu';

  @override
  String get codeFontLigatures => 'Ligatury písma kódu';

  @override
  String get codeFontLigaturesDescription =>
      'Vykreslit programátorské ligatury (=>, !=, ->) jako sloučené glyfy v kódu a diffech';

  @override
  String get markdownTabSize => 'Velikost tabulátoru';

  @override
  String get markdownTabSizeDescription =>
      'Počet mezer, o které odsadí klávesa Tab při psaní Markdownu';

  @override
  String get collapse => 'Sbalit';

  @override
  String get commandPalette => 'Paleta příkazů';

  @override
  String get commandPaletteOrgMembers => 'Členové organizace';

  @override
  String get commandPaletteBrowseTeam => 'Procházet tým';

  @override
  String get commandPaletteBrowseTeamDesc =>
      'Zobrazit všechny členy organizace';

  @override
  String get compactDone =>
      'Konverzace zkomprimována. Starší historie byla sbalena do shrnutí.';

  @override
  String get compactNothing =>
      'Zatím není co komprimovat. Konverzace je ještě krátká.';

  @override
  String get compactBusy =>
      'Agent ještě pracuje. Komprimujte až po dokončení tahu.';

  @override
  String get compactUnavailable =>
      'Komprimace na tomto serveru není k dispozici.';

  @override
  String get commandsMentionSection => 'Příkazy';

  @override
  String get comment => 'Komentář';

  @override
  String get commentOnThisFile => 'Komentovat tento soubor';

  @override
  String get commented => 'Okomentováno';

  @override
  String get commits => 'Commity';

  @override
  String commitsShowingLatest(int loaded, int total) {
    return 'Zobrazeno nejnovějších $loaded z $total commitů';
  }

  @override
  String get prCloneProgressCloningTitle => 'Klonování repozitáře';

  @override
  String prCloneProgressCloningSubtitle(int fileCount) {
    return 'Tento PR mění $fileCount souborů, což překračuje limit GitHub API. Repozitář se klonuje lokálně…';
  }

  @override
  String get prCloneProgressCloningSubtitleNoCount =>
      'Tento PR překračuje limit souborů GitHub API. Repozitář se klonuje lokálně…';

  @override
  String get prCloneProgressFetchingTitle => 'Načítání refů PR';

  @override
  String get prCloneProgressFetchingSubtitle =>
      'Načítání základní větve a head ref PR…';

  @override
  String get prCloneProgressComputingTitle => 'Výpočet diffu';

  @override
  String get prCloneProgressComputingSubtitle => 'Lokální spuštění git diff…';

  @override
  String get prCloneProgressErrorTitle => 'Diff se nepodařilo načíst';

  @override
  String get prCloneProgressErrorSubtitle =>
      'Při klonování nebo výpočtu diffu nastala chyba. Zkuste obnovit.';

  @override
  String prCloneProgressElapsed(String elapsed) {
    return 'Stále probíhá… uplynulo $elapsed';
  }

  @override
  String confidenceLabel(int percent) {
    return 'Jistota: $percent %';
  }

  @override
  String get configuredLabel => 'Nastaveno.';

  @override
  String get confirmedBy => 'Potvrdil';

  @override
  String get consensus => 'Konsenzus';

  @override
  String get contentHint => 'Co si zapamatovat';

  @override
  String get contentLabel => 'Obsah';

  @override
  String get contentMarkdown => 'Obsah (Markdown)';

  @override
  String get continueLabel => 'Pokračovat';

  @override
  String get conversationMode => 'Režim';

  @override
  String cookieRulesCount(int count) {
    return '$count pravidel cookies';
  }

  @override
  String typeToConfirmPrompt(String value) {
    return 'Pro potvrzení zadejte $value.';
  }

  @override
  String get copied => 'Zkopírováno!';

  @override
  String get copy => 'Kopírovat';

  @override
  String get copyAddress => 'Kopírovat adresu';

  @override
  String get copyBaseBranchTooltip => 'Kopírovat název základní větve';

  @override
  String get copyHeadBranchTooltip => 'Kopírovat název head větve';

  @override
  String couldNotListDevices(String error) {
    return 'Zařízení se nepodařilo vypsat: $error';
  }

  @override
  String get create => 'Vytvořit';

  @override
  String get createOrSelectWorkspace =>
      'Než přidáte repozitáře, vytvořte nebo vyberte pracovní prostor.';

  @override
  String get createPullRequest => 'Vytvořit pull request';

  @override
  String get createdByMe => 'Vytvořeno mnou';

  @override
  String get currentParticipants => 'Aktuální účastníci';

  @override
  String daysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'před $count dny',
      many: 'před $count dny',
      few: 'před $count dny',
      one: 'před 1 dnem',
    );
    return '$_temp0';
  }

  @override
  String get deactivate => 'Deaktivovat';

  @override
  String get delete => 'Smazat';

  @override
  String get deleteSpace => 'Smazat prostor';

  @override
  String deleteConfirmName(String name) {
    return 'Smazat „$name“?';
  }

  @override
  String get deleteFact => 'Smazat fakt';

  @override
  String get deleteFeedBody =>
      'Tím se odebere kanál a všechny jeho uložené články. Záložky z tohoto kanálu se také odeberou.';

  @override
  String deleteFeedConfirm(String name) {
    return 'Smazat „$name“?';
  }

  @override
  String get deletePolicy => 'Smazat politiku';

  @override
  String get deletePolicyConfirm =>
      'Smazat tuto politiku? Tuto akci nelze vrátit zpět.';

  @override
  String deleteTopicConfirm(String topic) {
    return 'Smazat „$topic“? Tuto akci nelze vrátit zpět.';
  }

  @override
  String get deleteWorkspace => 'Smazat pracovní prostor';

  @override
  String get deny => 'Zakázat';

  @override
  String get detailsLabel => 'Podrobnosti';

  @override
  String get descriptionLabel => 'Popis';

  @override
  String detectedBackend(String label) {
    return 'Zjištěno: $label';
  }

  @override
  String get detectedRunners => 'Zjištění runneři';

  @override
  String get detectingInputDevices => 'Zjišťování vstupních zařízení…';

  @override
  String detectionFailed(String error) {
    return 'Zjištění selhalo: $error';
  }

  @override
  String get disabled => 'Vypnuto';

  @override
  String get discover => 'Objevit';

  @override
  String get dismissed => 'Zamítnuto';

  @override
  String get domainHint => 'např. api-performance';

  @override
  String get domainLabel => 'Doména';

  @override
  String get download => 'Stáhnout';

  @override
  String get downloadingLabel => 'Stahování';

  @override
  String downloadingModel(int pct) {
    return 'Stahování modelu… $pct %';
  }

  @override
  String get draft => 'Koncept';

  @override
  String get draftLabel => 'Koncept';

  @override
  String get edit => 'Upravit';

  @override
  String get edited => 'upraveno';

  @override
  String get editMessage => 'Upravit zprávu';

  @override
  String get revertToThere => 'Vrátit se tam';

  @override
  String get sendAsNewMessage => 'Odeslat jako novou zprávu';

  @override
  String get editMessageChoiceBody =>
      'Vrácení skryje zprávy za touto a vrátí soubory agenta. Můžete to vrátit zpět. Odeslání jako nové zprávy nechá konverzaci beze změny.';

  @override
  String get deleteMessage => 'Smazat zprávu';

  @override
  String get deleteMessageConfirm =>
      'Smazat tuto zprávu? Tuto akci nelze vrátit zpět.';

  @override
  String get messageDeleted => 'Zpráva smazána';

  @override
  String get searchInConversation => 'Hledat v konverzaci';

  @override
  String get searchMessagesHint => 'Hledat zprávy…';

  @override
  String get noMessagesFound => 'Žádné zprávy nenalezeny';

  @override
  String get editFact => 'Upravit fakt';

  @override
  String get editPolicy => 'Upravit politiku';

  @override
  String get editSuggestedCodeHint => 'Upravit navržený kód…';

  @override
  String get editSuggestion => 'Upravit návrh';

  @override
  String get egArchitect => 'např. architect';

  @override
  String get egControlCenter => 'např. control-center';

  @override
  String get egPlatform => 'např. Platform';

  @override
  String get egSamuelAlev => 'např. SamuelAlev';

  @override
  String get egTheVerge => 'např. The Verge';

  @override
  String embeddingInstallFailed(String error) {
    return 'Instalace selhala: $error';
  }

  @override
  String get embeddingInstalled =>
      'Místní embedding model nainstalován. Hybridní vyhledávání je zapnuté.';

  @override
  String get embeddingModel => 'Embedding model (ONNX)';

  @override
  String get embeddingNotInstalled =>
      'Není nainstalováno. Vyhledávání používá jen klíčová slova, dokud to nezapnete.';

  @override
  String get embeddingRedownloadBody =>
      'Stávající soubory modelu se smažou a stáhnou znovu. Sémantické vyhledávání nebude dostupné, dokud stahování neskončí.';

  @override
  String get embeddingRemoveBody =>
      'Sémantické vyhledávání bude vypnuté, dokud ho znovu nenainstalujete. Nainstalovat ho můžete kdykoli.';

  @override
  String get speakerDiarization => 'Diarizace řečníků';

  @override
  String get diarizationModel => 'Model diarizace';

  @override
  String get diarizationInstalled =>
      'Nainstalováno — v přepisech schůzek pojmenuje jednotlivé řečníky';

  @override
  String get diarizationNotInstalled =>
      'Není nainstalováno — řečníci na schůzkách se neoddělí';

  @override
  String diarizationInstallFailed(String error) {
    return 'Instalace selhala: $error';
  }

  @override
  String get redownloadDiarizationModel => 'Znovu stáhnout model diarizace';

  @override
  String get diarizationRedownloadBody =>
      'Tím se odeberou aktuální modely diarizace a stáhnou se znovu.';

  @override
  String get removeDiarizationModel => 'Odebrat model diarizace';

  @override
  String get diarizationRemoveBody =>
      'Tím se smažou místní modely diarizace. Už vytvořené přepisy schůzek zůstanou beze změny.';

  @override
  String get enableNotifications => 'Zapnout oznámení';

  @override
  String get enableSandboxing => 'Zapnout sandboxing';

  @override
  String get enabled => 'Zapnuto';

  @override
  String errorWithDetail(String error) {
    return 'Chyba: $error';
  }

  @override
  String get expand => 'Rozbalit';

  @override
  String extractingModel(int pct) {
    return 'Rozbalování modelu… $pct %';
  }

  @override
  String get fact => 'Fakt';

  @override
  String factCount(int count) {
    return '$count fakt';
  }

  @override
  String factCountPlural(int count) {
    return '$count faktů';
  }

  @override
  String get facts => 'Fakta';

  @override
  String factsPoliciesCount(int factCount, int policyCount) {
    return '$factCount faktů · $policyCount politik';
  }

  @override
  String get failed => 'Selhalo';

  @override
  String get failedToLoad => 'Načtení selhalo';

  @override
  String failedToLoadFeeds(String error) {
    return 'Kanály se nepodařilo načíst: $error';
  }

  @override
  String get failedToLoadGifs => 'GIF se nepodařilo načíst';

  @override
  String failedToLoadLogs(String error) {
    return 'Protokoly se nepodařilo načíst: $error';
  }

  @override
  String get failedToLoadRepos => 'Repozitáře se nepodařilo načíst';

  @override
  String get failedToLoadWorkspaces => 'Pracovní prostory se nepodařilo načíst';

  @override
  String failedToStartAiReview(String error) {
    return 'AI kontrolu se nepodařilo spustit: $error';
  }

  @override
  String get failedToStartMicTest => 'Test mikrofonu se nepodařilo spustit.';

  @override
  String failedToSubmitReview(String error) {
    return 'Kontrolu se nepodařilo odeslat: $error';
  }

  @override
  String failedToUpload(String name, String error) {
    return 'Nahrání $name selhalo: $error';
  }

  @override
  String failedWithError(String error) {
    return 'Selhalo: $error';
  }

  @override
  String get failure => 'Selhání';

  @override
  String get feedAlreadyExists => 'Kanál s touto URL už existuje.';

  @override
  String get feedUrlExample => 'např. https://example.com/feed.xml';

  @override
  String get feedUrlLabel => 'URL kanálu';

  @override
  String feedsCount(int count) {
    return 'Kanály ($count)';
  }

  @override
  String get filesChanged => 'Změněné soubory';

  @override
  String filesCount(int count) {
    return '$count soubor(ů)';
  }

  @override
  String get filesMentionSection => 'Soubory';

  @override
  String get filterFilesHint => 'Filtrovat soubory…';

  @override
  String get filterLists => 'Seznamy filtrů';

  @override
  String get filterSkillsPlaceholder => 'Filtrovat dovednosti…';

  @override
  String get finish => 'Dokončit';

  @override
  String get fix => 'Opravit';

  @override
  String get forward => 'Vpřed';

  @override
  String get general => 'Obecné';

  @override
  String get githubLink => 'Odkaz GitHub';

  @override
  String get claudeStatusFetchFailed =>
      'status.claude.com se nepodařilo dosáhnout';

  @override
  String get claudeStatusOpenInBrowser => 'Otevřít status.claude.com';

  @override
  String get githubStatusFetchFailed =>
      'githubstatus.com se nepodařilo dosáhnout';

  @override
  String get githubDegradedTitle => 'GitHub hlásí problémy';

  @override
  String githubDegradedStatusLine(String status) {
    return 'Stav GitHub: $status.';
  }

  @override
  String githubDegradedBody(String status) {
    return 'Stav GitHub: $status. Data pull requestů mohou být zastaralá nebo neúplná, dokud se služba neobnoví.';
  }

  @override
  String get githubStatusOpenInBrowser => 'Otevřít githubstatus.com';

  @override
  String get githubStatusRefresh => 'Obnovit';

  @override
  String githubStatusUpdated(String time) {
    return 'Aktualizováno $time';
  }

  @override
  String get kimiStatusFetchFailed =>
      'status.moonshot.cn se nepodařilo dosáhnout';

  @override
  String get kimiStatusOpenInBrowser => 'Otevřít status.moonshot.cn';

  @override
  String get openaiStatusFetchFailed =>
      'status.openai.com se nepodařilo dosáhnout';

  @override
  String get openaiStatusOpenInBrowser => 'Otevřít status.openai.com';

  @override
  String get serviceStatusMaintenance => 'Údržba';

  @override
  String get serviceStatusMajorIssues => 'Závažné problémy';

  @override
  String get serviceStatusMinorIssues => 'Drobné problémy';

  @override
  String get serviceStatusOperational => 'V provozu';

  @override
  String get serviceStatusOutage => 'Výpadek';

  @override
  String serviceStatusOverflowCount(int count) {
    return '$count+';
  }

  @override
  String get serviceStatusTitle => 'Stav služeb';

  @override
  String get serviceStatusUnknown => 'Neznámý';

  @override
  String lastChecked(String time) {
    return 'Zkontrolováno $time';
  }

  @override
  String get lastCheckedRecently => 'Zkontrolováno nedávno';

  @override
  String get giveYourWorkAHome => 'Dejte své práci domov.';

  @override
  String get goBack => 'Zpět';

  @override
  String get goForward => 'Vpřed';

  @override
  String get googleFonts => 'Google fonts';

  @override
  String get high => 'Vysoká';

  @override
  String hoursAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'před $count hodinami',
      many: 'před $count hodinami',
      few: 'před $count hodinami',
      one: 'před 1 hodinou',
    );
    return '$_temp0';
  }

  @override
  String get sidebarAgeNow => 'teď';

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
    return '$count d';
  }

  @override
  String sidebarAgeMonths(int count) {
    return '$count měs.';
  }

  @override
  String sidebarAgeYears(int count) {
    return '$count r';
  }

  @override
  String get images => 'Obrázky';

  @override
  String get inactive => 'Neaktivní';

  @override
  String get install => 'Nainstalovat';

  @override
  String installedVersion(String version) {
    return 'Nainstalováno $version';
  }

  @override
  String get invite => 'Pozvat';

  @override
  String get isolateAgentExecution => 'Izolovat spouštění agentů.';

  @override
  String get justNow => 'Právě teď';

  @override
  String get keepSandboxing => 'Ponechat sandboxing';

  @override
  String get keybindingAddRepository => 'Přidat repozitář';

  @override
  String get keybindingCommandPalette => 'Paleta příkazů';

  @override
  String get keybindingFocusSearch => 'Zaměřit hledání';

  @override
  String get keybindingNewWorkspace => 'Nový pracovní prostor';

  @override
  String get keybindingNextArticle => 'Další článek';

  @override
  String get keybindingNextSpace => 'Další prostor';

  @override
  String get keybindingNextWorkspace => 'Další pracovní prostor';

  @override
  String get keybindingOpenArticle => 'Otevřít článek';

  @override
  String get keybindingOpenPr => 'Otevřít PR';

  @override
  String get keybindingOpenSettings => 'Otevřít nastavení';

  @override
  String get keybindingOpenWorkspace => 'Otevřít pracovní prostor';

  @override
  String get keybindingPreviousArticle => 'Předchozí článek';

  @override
  String get keybindingPreviousSpace => 'Předchozí prostor';

  @override
  String get keybindingPreviousWorkspace => 'Předchozí pracovní prostor';

  @override
  String get keybindingRefresh => 'Obnovit';

  @override
  String get keybindingSendMessage => 'Odeslat zprávu';

  @override
  String get keybindingToggleBookmark => 'Přepnout záložku';

  @override
  String get keybindingToggleTheme => 'Přepnout motiv';

  @override
  String get keybindingToggleWorkspaceSwitcher =>
      'Přepnout přepínač pracovních prostorů';

  @override
  String get keybindingWorkspace1 => 'Pracovní prostor 1';

  @override
  String get keybindingWorkspace2 => 'Pracovní prostor 2';

  @override
  String get keybindingWorkspace3 => 'Pracovní prostor 3';

  @override
  String get keybindingWorkspace4 => 'Pracovní prostor 4';

  @override
  String get keybindingWorkspace5 => 'Pracovní prostor 5';

  @override
  String get keybindingWorkspace6 => 'Pracovní prostor 6';

  @override
  String get keybindingWorkspace7 => 'Pracovní prostor 7';

  @override
  String get keybindingWorkspace8 => 'Pracovní prostor 8';

  @override
  String get keybindingWorkspace9 => 'Pracovní prostor 9';

  @override
  String get killRunning => 'Ukončit běžící';

  @override
  String get languageSystem => 'Systém';

  @override
  String get leaveACommentEllipsis => 'Napsat komentář…';

  @override
  String get legendLabel => 'Legenda';

  @override
  String get lessLabel => 'Méně';

  @override
  String get letsPluginTools => 'Zapojme vaše nástroje.';

  @override
  String get level => 'Úroveň';

  @override
  String get loadingModels => 'Načítání modelů…';

  @override
  String get logLevel => 'Úroveň protokolu';

  @override
  String get logs => 'Protokoly';

  @override
  String get low => 'Nízká';

  @override
  String get maintenance => 'Údržba';

  @override
  String get manageParticipants => 'Spravovat účastníky';

  @override
  String get manageWorkspaces => 'Spravovat pracovní prostory';

  @override
  String get reorderWorkspace => 'Změnit pořadí pracovního prostoru';

  @override
  String get matchOsAppearance =>
      'Sjednotit se vzhledem OS, nebo zvolit pevný režim.';

  @override
  String get mcpNotAvailableOnServer =>
      'Ovládání serveru MCP není na připojeném serveru k dispozici.';

  @override
  String get modelManagedOnServer =>
      'Tento model běží na hostiteli serveru a spravuje se tam.';

  @override
  String get mcpServer => 'Server MCP';

  @override
  String get medium => 'Střední';

  @override
  String get memoryDataHint =>
      'Fakta a politiky se tu objeví, jak agenti pracují.';

  @override
  String get merge => 'Sloučit';

  @override
  String get merged => 'Sloučeno';

  @override
  String get messagePlaceholder => 'Zpráva… (@ pro zmínku, / pro příkazy)';

  @override
  String get runSettingsDialogTitle => 'Model a úsilí';

  @override
  String get runSettingsSearchHint => 'Hledat modely';

  @override
  String get runSettingsUseDefault => 'Použít výchozí pro pracovní prostor';

  @override
  String get runSettingsNoDefault =>
      'Výchozí pro pracovní prostor není nastaven';

  @override
  String get runSettingsNoModels =>
      'Nejsou k dispozici žádné modely. Připojte poskytovatele v Nastavení.';

  @override
  String get runSettingsEffort => 'Úsilí';

  @override
  String runSettingsEffortSemantics(String model) {
    return 'Úsilí pro $model';
  }

  @override
  String runSettingsModelRowSemantics(String model, String lane) {
    return '$model, $lane';
  }

  @override
  String get runSettingsChoose => 'Vyberte model';

  @override
  String get composerProviderSignInChip => 'Přihlásit se k poskytovateli';

  @override
  String get composerProviderMissingChip => 'Model není k dispozici';

  @override
  String get composerProviderNoticeOwner =>
      'V tomto pracovním prostoru zatím nemůže běžet žádný model. Přihlaste se k poskytovateli modelů, abyste mohli chatovat s agentem.';

  @override
  String get composerProviderNoticeMember =>
      'V tomto pracovním prostoru zatím nemůže běžet žádný model. Požádejte vlastníka serveru, aby se přihlásil k poskytovateli modelů, abyste mohli chatovat s agentem.';

  @override
  String get composerProviderNoticeAction => 'Otevřít poskytovatele';

  @override
  String get composerProviderSendBlocked =>
      'V tomto pracovním prostoru nemůže běžet žádný model';

  @override
  String get composerModelsUnknownNotice =>
      'Seznam modelů, které tento pracovní prostor může spustit, se nepodařilo načíst. Zprávu můžete odeslat i tak.';

  @override
  String get composerProviderCheckAgain => 'Zkontrolovat znovu';

  @override
  String get runSettingsModelsUnreadable =>
      'Modely poskytovatelů se teď nepodařilo načíst, takže nelze zobrazit žádný model. Zkuste to znovu.';

  @override
  String runSettingsLanesUnread(String lanes) {
    return 'Nepodařilo se načíst modely pro $lanes.';
  }

  @override
  String runSettingsChipSemantics(String model) {
    return 'Model: $model. Změnit model a úsilí';
  }

  @override
  String runSettingsChipSemanticsEffort(String model, String effort) {
    return 'Model: $model, úsilí: $effort. Změnit model a úsilí';
  }

  @override
  String runSettingsDefaultTooltip(String label) {
    return '$label (výchozí pro pracovní prostor)';
  }

  @override
  String get refusalConversationArchived =>
      'Tato konverzace je archivována. Zrušte archivaci, aby mohl její agent znovu začít.';

  @override
  String get refusalSpaceArchived =>
      'Tento prostor je archivován. Obnovte jej, aby jeho agenti mohli znovu začít.';

  @override
  String get runSettingsBecameWorkspaceDefault =>
      'Tento model je nyní výchozí pro pracovní prostor. Změňte jej v Nastavení → Pracovní prostor → Modely.';

  @override
  String get childStateHeld => 'Podrženo';

  @override
  String get childStateWaiting => 'Čeká';

  @override
  String get runSettingsMissing => 'Nejdřív vyberte model pro tuto konverzaci';

  @override
  String get refusalAgentDepthExceeded =>
      'Podřízená konverzace v této hloubce už nemůže spustit další.';

  @override
  String get refusalAgentRosterFull =>
      'Tato konverzace už má tolik podřízených konverzací, kolik unese. Nejdřív jednu zavřete.';

  @override
  String get refusalAgentMessageTooLong =>
      'Tato zpráva je pro agenta příliš dlouhá.';

  @override
  String get refusalAgentRateLimited =>
      'Na tohoto agenta přichází najednou příliš mnoho zpráv. Počkejte chvíli a zkuste to znovu.';

  @override
  String get refusalAgentReplyCycle => 'Tito agenti už na sebe čekají.';

  @override
  String get refusalAgentBadReply =>
      'Tato odpověď neodpovídá žádné otevřené otázce.';

  @override
  String get refusalAgentQuestionAnswered => 'Na tuto otázku už odpověď je.';

  @override
  String get refusalAgentTitleTaken =>
      'Některá podřízená konverzace zde už má tento název.';

  @override
  String get refusalAgentTitleInvalid =>
      'Název podřízené konverzace musí mít 1 až 80 znaků a nesmí být parent, all ani you.';

  @override
  String get refusalAgentUnknownTitle =>
      'Žádná podřízená konverzace zde nemá tento název.';

  @override
  String get refusalAgentChildClosed =>
      'Tato podřízená konverzace je zavřená a už nepřijímá zprávy.';

  @override
  String get refusalConversationNotChild =>
      'Takto lze zastavit nebo zavřít pouze podřízenou konverzaci.';

  @override
  String get refusalConversationChildMode =>
      'Režim podřízené konverzace nelze změnit.';

  @override
  String get refusalConversationChildTarget =>
      'Podřízenou konverzaci zde nelze použít. Vyberte konverzaci, do které patří.';

  @override
  String get refusalConversationChildArchive =>
      'Podřízená konverzace se archivuje spolu s konverzací, do které patří. Místo toho ji zavřete.';

  @override
  String get refusalPlanAlreadyDecided =>
      'Tento plán už byl schválen, zamítnut nebo nahrazen.';

  @override
  String get refusalPipelineRunNotYours =>
      'Změnit to může jen osoba, pro kterou tento běh jedná.';

  @override
  String refusalPipelineCapInvalid(String ceiling) {
    return 'Nový limit musí být vyšší než současný limit i než dosud utracená částka, a nejvýše $ceiling.';
  }

  @override
  String get refusalPipelineCapChanged =>
      'Limit někdo navýšil dřív. Zkontrolujte nový limit a zkuste to znovu.';

  @override
  String get refusalWorkspaceSettingReserved =>
      'Toto nastavení spravuje server; tady ho nelze změnit.';

  @override
  String get refusalAgentTurnCeiling =>
      'Tato konverzace a její podřízené konverzace odeslaly tolik zpráv, kolik jedno kolo dovoluje. Zkuste to znovu, až začne další kolo hlavní konverzace.';

  @override
  String get refusalAgentBusBusy =>
      'Tato konverzace a její podřízené konverzace jsou zaneprázdněné. Zkuste to za chvíli.';

  @override
  String get refusalRunSettingsUnavailable =>
      'Pracovní prostor už nemůže spustit tento model. Vyberte jiný model a zkuste to znovu.';

  @override
  String get refusalRunSettingsDefaultUnavailable =>
      'Výchozí model pracovního prostoru nemůže běžet na tomto serveru. Vyberte model pro tuto konverzaci, nebo změňte výchozí v Nastavení → Pracovní prostor → Modely.';

  @override
  String get refusalModelOverrideInvalid =>
      'Tento model tento server nezná. Vyberte model ze seznamu.';

  @override
  String get refusalWorkspaceBudgetInvalid =>
      'Tento rozpočet není platný. Zkontrolujte měsíční limit a práh upozornění.';

  @override
  String get refusalGoalCheckerUnavailable =>
      'Pracovní prostor nemůže spustit model pro tuto kontrolu. Vyberte jinou kontrolu.';

  @override
  String get refusalConversationChildFork =>
      'Podřízenou konverzaci nelze rozvětvit. Rozvětvte místo toho její hlavní konverzaci.';

  @override
  String get refusalApprovalAuthorityRequired =>
      'Na tento požadavek může odpovědět jen osoba, pro kterou agent pracuje, nebo správce pracovního prostoru.';

  @override
  String get refusalPersonAnswersEveryTime =>
      'Tento druh akce se vždy ptá. Pravidlo ji nemůže povolit.';

  @override
  String raiseCapAtMaximum(String cap) {
    return '$cap je nejvyšší limit, jaký může běh mít.';
  }

  @override
  String get refusalTicketAlreadyStarted => 'Tento ticket už byl spuštěn s AI.';

  @override
  String get refusalTicketClosed => 'Uzavřený ticket nelze spustit s AI.';

  @override
  String get refusalTicketSpaceMissing =>
      'Tento ticket nemá prostor, ve kterém by se mohla spustit konverzace.';

  @override
  String get navConversations => 'Prostory';

  @override
  String get microphonePermissionDenied => 'Přístup k mikrofonu byl odepřen.';

  @override
  String minutesAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'před $count minutami',
      many: 'před $count minutami',
      few: 'před $count minutami',
      one: 'před 1 minutou',
    );
    return '$_temp0';
  }

  @override
  String get modelLabel => 'Model';

  @override
  String get modified => 'Upraveno';

  @override
  String monthsAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'před $count měsíci',
      many: 'před $count měsíci',
      few: 'před $count měsíci',
      one: 'před 1 měsícem',
    );
    return '$_temp0';
  }

  @override
  String get moreLabel => 'Více';

  @override
  String get mozillaUserAgent => 'Mozilla/5.0 …';

  @override
  String get name => 'Název';

  @override
  String get nameAndUrlRequired => 'Název a URL jsou povinné';

  @override
  String get nameLabel => 'Název';

  @override
  String nativeSandboxAvailable(String platform) {
    return 'Nativní sandbox je na $platform k dispozici.';
  }

  @override
  String get nativeSandboxNeedsInstall =>
      'Vyžadována instalace nativního sandboxu';

  @override
  String get navObservability => 'Observabilita';

  @override
  String get navSettings => 'Nastavení';

  @override
  String get exitSettings => 'Opustit nastavení';

  @override
  String networkBlockCount(int count) {
    return '$count síťových bloků';
  }

  @override
  String get neutral => 'Neutrální';

  @override
  String get newCommitsPushed =>
      'Byly odeslány nové commity — klikněte pro znovunačtení diffu';

  @override
  String get newsfeed => 'Kanál novinek';

  @override
  String get newsfeedLabel => 'Kanál novinek';

  @override
  String get newsfeedSettingsDescription =>
      'Spravujte odebírané kanály a předvolby čtečky.';

  @override
  String get newsfeedSettingsTitle => 'Nastavení kanálu novinek';

  @override
  String get nextMatch => 'Další shoda (↵)';

  @override
  String get noActiveWorkspace =>
      'Není vybrán aktivní pracovní prostor ani repo.';

  @override
  String get noActiveWorkspaceCreate => 'Žádný aktivní pracovní prostor';

  @override
  String get noActiveWorkspaceGithub =>
      'Žádný aktivní pracovní prostor s GitHub repem.';

  @override
  String get noArticlesYet => 'Zatím žádné články';

  @override
  String get noArticlesYetBody => 'Články z vašich kanálů se tu objeví.';

  @override
  String get noExecutionLogsYet => 'Zatím žádné protokoly spuštění';

  @override
  String get noFacts => 'Zatím žádná fakta';

  @override
  String get noFeedsYet => 'Zatím žádné kanály';

  @override
  String get noFileAnchor =>
      'Žádná kotva souboru — inline komentář nelze odeslat.';

  @override
  String get noFileChangesInScope =>
      'V tomto rozsahu nejsou žádné změny souborů';

  @override
  String get noGifsFound => 'Žádné GIF nenalezeny';

  @override
  String get noInputDevicesDetected =>
      'Nebyla zjištěna žádná vstupní zařízení — použije se systémové výchozí.';

  @override
  String get noMatchingFiles => 'Žádné odpovídající soubory';

  @override
  String get noMatchingGoogleFonts => 'Žádné odpovídající Google Fonts.';

  @override
  String get noMemoryData => 'Zatím žádná data paměti';

  @override
  String get noMessagesYet => 'Zatím žádné zprávy';

  @override
  String get noOpenPullRequests => 'Žádné otevřené pull requesty';

  @override
  String get noPolicies => 'Zatím žádné politiky';

  @override
  String get noReposInWorkspaceYet =>
      'V tomto pracovním prostoru zatím nejsou žádné repozitáře';

  @override
  String get noRunnersDetected =>
      'Zatím nebyli zjištěni žádní runneři. Obnovte a naskenujte znovu.';

  @override
  String get noSavedArticles => 'Žádné uložené články';

  @override
  String get noSavedArticlesBody => 'Články, které uložíte, se tu objeví.';

  @override
  String get noSystemFonts => 'Nebyla zjištěna žádná systémová písma.';

  @override
  String get noWorkingMemory => 'Zatím žádné poznámky pracovní paměti.';

  @override
  String get notAvailable => 'Není k dispozici';

  @override
  String get notConfiguredLabel => 'Nenastaveno.';

  @override
  String get notFoundLabel => 'Nenalezeno';

  @override
  String get notes => 'Poznámky';

  @override
  String get notificationAgentFinished => 'Agent dokončil';

  @override
  String get notificationPrMentioned => 'Zmíněn v pull requestu';

  @override
  String get notificationNewMessages => 'Nové zprávy';

  @override
  String get notificationPrMerged => 'PR sloučen';

  @override
  String get notificationPrPublished => 'PR zveřejněn';

  @override
  String get notificationReviewRequested => 'Vyžádána kontrola';

  @override
  String get notifications => 'Oznámení';

  @override
  String get notifyAgentRunCompleted => 'Upozornit, když agent dokončí běh.';

  @override
  String get notifyPrMentioned =>
      'Upozornit, když vás někdo zmíní v pull requestu.';

  @override
  String get notifyNewMessages => 'Upozornit, když vás někdo zmíní v prostoru.';

  @override
  String get notifyPrMerged => 'Upozornit, když je pull request sloučen.';

  @override
  String get notifyPrPublished =>
      'Upozornit, když agent zveřejní pull request.';

  @override
  String get notifyReviewRequested =>
      'Upozornit, když je na pull requestu vyžádána vaše kontrola.';

  @override
  String get notificationReviewStale => 'Kontrola je zastaralá';

  @override
  String get notifyReviewStale =>
      'Když na pull request, který už jste zkontrolovali, přijdou nové commity';

  @override
  String get notificationPrMergeReadiness => 'Připraveno ke sloučení';

  @override
  String get notifyPrMergeReadiness =>
      'Upozornit, když se váš pull request stane sloučitelným, nebo přestane být.';

  @override
  String get notificationPrReviewDecision => 'Rozhodnutí o kontrole';

  @override
  String get notifyPrReviewDecision =>
      'Upozornit, když recenzent schválí, vyžádá změny nebo je schválení zrušeno.';

  @override
  String get notificationPrChecksStatus => 'Kontroly';

  @override
  String get notifyPrChecksStatus =>
      'Upozornit, když CI na vašem pull requestu selže, a když se obnoví.';

  @override
  String get notificationPrThreadActivity => 'Vlákna kontroly';

  @override
  String get notifyPrThreadActivity =>
      'Upozornit, když někdo odpoví nebo vyřeší vlákno, ve kterém jste.';

  @override
  String get notificationPrReminder => 'Připomínky pull requestů';

  @override
  String get notifyPrReminder =>
      'Upozornit, když nastane čas připomínky, kterou jste si u pull requestu nastavili.';

  @override
  String notificationPrReminderDue(String repo, int number) {
    return 'Připomínka: $repo#$number';
  }

  @override
  String get notificationPrReadyToMerge => 'Připraveno ke sloučení';

  @override
  String notificationPrReadyToMergeBody(String prTitle) {
    return '$prTitle má vše, co potřebuje.';
  }

  @override
  String get notificationPrMergeBlocked => 'Už nelze sloučit';

  @override
  String notificationPrMergeBlockedBodyConflicts(String prTitle) {
    return '$prTitle je v konfliktu se základní větví.';
  }

  @override
  String notificationPrMergeBlockedBodyBehind(String prTitle) {
    return '$prTitle zaostává za základní větví.';
  }

  @override
  String notificationPrMergeBlockedBodyReviews(String prTitle) {
    return '$prTitle čeká na povinnou kontrolu.';
  }

  @override
  String notificationPrMergeBlockedBodyChanges(String prTitle) {
    return 'Recenzent vyžádal změny u $prTitle.';
  }

  @override
  String notificationPrMergeBlockedBodyChecks(String prTitle) {
    return 'Kontroly u $prTitle selhávají.';
  }

  @override
  String notificationPrMergeBlockedBodyOther(String prTitle) {
    return '$prTitle už nelze sloučit.';
  }

  @override
  String get notificationPrApproved => 'Pull request schválen';

  @override
  String notificationPrApprovedBodyBy(String login, String prTitle) {
    return '$login schválil $prTitle';
  }

  @override
  String notificationPrApprovedBody(String prTitle) {
    return '$prTitle byl schválen';
  }

  @override
  String notificationPrReviewersRemaining(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count recenzentů ještě musí odpovědět',
      many: '$count recenzentů ještě musí odpovědět',
      few: '$count recenzenti ještě musí odpovědět',
      one: '1 recenzent ještě musí odpovědět',
      zero: 'žádní recenzenti nezbývají',
    );
    return '$_temp0';
  }

  @override
  String get notificationPrChangesRequested => 'Vyžádány změny';

  @override
  String notificationPrChangesRequestedBodyBy(String login, String prTitle) {
    return '$login vyžádal změny u $prTitle';
  }

  @override
  String notificationPrChangesRequestedBody(String prTitle) {
    return 'U $prTitle byly vyžádány změny';
  }

  @override
  String get notificationPrReviewDismissed => 'Schválení zrušeno';

  @override
  String notificationPrReviewDismissedBody(String prTitle) {
    return '$prTitle potřebuje kontrolu znovu.';
  }

  @override
  String get notificationPrChecksFailed => 'Kontroly selhaly';

  @override
  String notificationPrChecksFailedBody(String checkName, String prTitle) {
    return '$checkName selhalo u $prTitle';
  }

  @override
  String notificationPrChecksFailedBodyUnnamed(String prTitle) {
    return 'Kontroly u $prTitle selhávají';
  }

  @override
  String get notificationPrChecksRecovered => 'Kontroly procházejí';

  @override
  String notificationPrChecksRecoveredBody(String prTitle) {
    return '$prTitle je znovu zelený.';
  }

  @override
  String notificationPrMentionedInCommentBody(String login, String location) {
    return '$login vás zmínil v $location';
  }

  @override
  String get notificationPrThreadReplied => 'Nová odpověď';

  @override
  String notificationPrThreadRepliedBody(String login, String location) {
    return '$login odpověděl v $location';
  }

  @override
  String get notificationPrThreadResolved => 'Vlákno vyřešeno';

  @override
  String notificationPrThreadResolvedBody(String location) {
    return 'Vaše vlákno v $location bylo vyřešeno.';
  }

  @override
  String notificationPrThreadResolvedBodyInPr(
    String location,
    String pullRequest,
  ) {
    return 'Vaše vlákno v $location na pull requestu $pullRequest bylo vyřešeno.';
  }

  @override
  String get notificationGroupAgents => 'Agenti';

  @override
  String get notificationGroupPullRequests => 'Pull requesty';

  @override
  String get notificationGroupMessages => 'Zprávy';

  @override
  String get notificationGroupTickets => 'Tickety';

  @override
  String get notificationGroupCalendar => 'Kalendář';

  @override
  String get notificationGroupMachines => 'Stroje';

  @override
  String get notificationSectionSound => 'Zvuk';

  @override
  String get notificationSectionSchedule => 'Plán';

  @override
  String get notificationSectionEvents => 'Události';

  @override
  String get notificationsMutedRepos => 'Ztlumené repozitáře';

  @override
  String notificationsMutedReposCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ztlumených repozitářů',
      many: '$count ztlumených repozitářů',
      few: '$count ztlumené repozitáře',
      one: '1 ztlumený repozitář',
      zero: 'Žádné ztlumené repozitáře',
    );
    return '$_temp0';
  }

  @override
  String get notificationsMuteRepo => 'Ztlumit tento repozitář';

  @override
  String get onboardingLinuxDescription =>
      'Control Center může k izolaci spouštění agentů použít Linux kontejnery.';

  @override
  String get onboardingMacosDescription =>
      'Control Center na macOS používá nativní sandbox k izolaci spouštění agentů.';

  @override
  String get onboardingUnsupportedDescription =>
      'Sandbox na této platformě není k dispozici. Agenti poběží bez izolace.';

  @override
  String get openArticlesInApp => 'Otevírat články v aplikaci';

  @override
  String get openInBrowser => 'Otevřít v prohlížeči';

  @override
  String get openedInYourBrowser => 'Otevřeno v prohlížeči.';

  @override
  String get openLabel => 'Otevřít';

  @override
  String get openOnGithub => 'Otevřít na GitHub';

  @override
  String get openStatus => 'Otevřený';

  @override
  String get otherLabel => 'Ostatní';

  @override
  String get ownerOrganization => 'Vlastník / organizace';

  @override
  String get p0 => 'P0';

  @override
  String get p1 => 'P1';

  @override
  String get p2 => 'P2';

  @override
  String get p3 => 'P3';

  @override
  String get passed => 'Prošlo';

  @override
  String get pasteValueHere => 'Sem vložte hodnotu';

  @override
  String get policies => 'Politiky';

  @override
  String get policiesHint => 'Politiky se tu objeví, až agenti povýší fakta.';

  @override
  String get policy => 'Politika';

  @override
  String get popular => 'Oblíbené';

  @override
  String get port => 'Port';

  @override
  String get postingEllipsis => 'Odesílání…';

  @override
  String get prCommits => 'Commity';

  @override
  String get prMergedBody => 'Pull request byl sloučen';

  @override
  String get prMoreActions => 'Další akce';

  @override
  String get prMenuOpenIn => 'Otevřít v';

  @override
  String get prMenuCopyPrompt => 'Jako prompt';

  @override
  String get prMenuCopyNumber => 'Číslo pull requestu';

  @override
  String get prMenuCopyAppLink => 'Odkaz v aplikaci';

  @override
  String get prMenuCopyTitleLink => 'Název jako odkaz v Markdownu';

  @override
  String get prMenuCopyBranch => 'Název větve';

  @override
  String get prMenuCopyCheckout => 'Příkaz pro checkout';

  @override
  String prMenuCopyForgeUrl(String forge) {
    return 'URL ($forge)';
  }

  @override
  String get prMenuRemindMe => 'Připomenout mi';

  @override
  String prReminderFieldHint(String clock, String days, String weeks) {
    return 'Zkuste: $clock, $days, $weeks…';
  }

  @override
  String get prReminderInAnHour => 'Za hodinu';

  @override
  String get prReminderInThreeHours => 'Za 3 hodiny';

  @override
  String get prReminderTomorrow => 'Zítra';

  @override
  String get prReminderNextWeek => 'Příští týden';

  @override
  String get prReminderNextMonth => 'Za měsíc';

  @override
  String prReminderAt(String time) {
    return 'Připomenout mi $time';
  }

  @override
  String prReminderUnparsed(String clock, String days) {
    return 'Zadejte čas, například $clock nebo $days';
  }

  @override
  String get prReminderExampleClock => '16:00';

  @override
  String get prReminderExampleDays => '2 dny';

  @override
  String get prReminderExampleWeeks => 'za 5 týdnů';

  @override
  String get prReminderInputRelativeMarkers => 'za';

  @override
  String get prReminderInputMinutes =>
      'm|min|minuta|minuty|minut|minutu|minutou';

  @override
  String get prReminderInputHours => 'h|hod|hodina|hodiny|hodin|hodinu|hodinou';

  @override
  String get prReminderInputDays => 'd|den|dny|dní|dnů|dnem|dnech';

  @override
  String get prReminderInputWeeks =>
      'týd|týden|týdny|týdnů|týdnech|týdne|týdnem';

  @override
  String get prReminderInputMonths => 'měs|měsíc|měsíce|měsíců|měsícem';

  @override
  String get prReminderInputOne =>
      'jeden|jedna|jedno|jednu|jedné|jednoho|jednom|jednou';

  @override
  String get prReminderInputToday => 'dnes';

  @override
  String get prReminderInputTomorrow => 'zítra|zitra';

  @override
  String get prReminderInputNextWeek => 'příští týden|pristi tyden';

  @override
  String get prReminderInputWeekdayLeadIns => 'příští|příštího|v|ve';

  @override
  String get prReminderInputAt => 'v|ve';

  @override
  String get prReminderInputClockMarkers => 'hodin';

  @override
  String get prReminderInputNoon => 'poledne|v poledne';

  @override
  String get prReminderInputMidnight => 'půlnoc|pulnoc|o půlnoci|pulnoci';

  @override
  String get prReminderInputMorning => 'ráno|rano|dopoledne';

  @override
  String get prReminderInputAfternoon => 'odpoledne|odpoledni';

  @override
  String get prReminderInputEvening => 'večer|vecer|večeru|večerem|dnes večer';

  @override
  String prReminderSetFor(String time) {
    return 'Připomínka nastavena na $time';
  }

  @override
  String get prReminderCancel => 'Zrušit připomínku';

  @override
  String get prReminderCancelled => 'Připomínka zrušena';

  @override
  String prReminderFailed(String error) {
    return 'Připomínku se nepodařilo uložit: $error';
  }

  @override
  String get prTitle => 'Název PR';

  @override
  String get reviewCommentHint =>
      'Stačí kliknout na schválit, nebo přidat komentář či reakci…';

  @override
  String get nothingToPreview => 'Není co náhlednout';

  @override
  String get previousMatch => 'Předchozí shoda (⇧↵)';

  @override
  String get priorityReviewsDescription =>
      'Prioritní kontroly a přehled repozitáře.';

  @override
  String get prsCreated => 'Vytvořené PR';

  @override
  String get prsMerged => 'Sloučené PR';

  @override
  String get publishToGithub => 'Zveřejnit na GitHub';

  @override
  String get published => 'Zveřejněno';

  @override
  String get pullRequestApproved => 'Pull request schválen';

  @override
  String get pullRequests => 'Pull requesty';

  @override
  String get questionLabel => 'Otázka';

  @override
  String get queued => 'Ve frontě';

  @override
  String get react => 'Reagovat';

  @override
  String get readerPreferences => 'Předvolby čtečky';

  @override
  String get reasoningEffort => 'Úsilí uvažování';

  @override
  String get recommendLabel => 'Doporučit';

  @override
  String recordingFromDevice(String device) {
    return 'Nahrávání z $device.';
  }

  @override
  String get redownload => 'Stáhnout znovu';

  @override
  String get redownloadEmbeddingModel => 'Znovu stáhnout embedding model?';

  @override
  String get redownloadVoiceModel => 'Znovu stáhnout hlasový model?';

  @override
  String get refinePlan => 'Upřesnit plán';

  @override
  String get refresh => 'Obnovit';

  @override
  String get refreshAll => 'Obnovit vše';

  @override
  String get refreshAllFeeds => 'Obnovit všechny kanály';

  @override
  String get reject => 'Odmítnout';

  @override
  String get rejected => 'Odmítnuto';

  @override
  String get reload => 'Znovu načíst';

  @override
  String get remove => 'Odebrat';

  @override
  String get removeBookmark => 'Odebrat záložku';

  @override
  String get removeEmbeddingModel => 'Odebrat embedding model?';

  @override
  String get removeLogo => 'Odebrat logo';

  @override
  String get removeRepoFromWorkspace =>
      'Odebrat repozitář z pracovního prostoru?';

  @override
  String get removeVoiceModel => 'Odebrat hlasový model?';

  @override
  String get removed => 'Odebráno';

  @override
  String get renamed => 'Přejmenováno';

  @override
  String get reopen => 'Znovu otevřít';

  @override
  String get resolve => 'Vyřešit';

  @override
  String get replyEllipsis => 'Odpovědět…';

  @override
  String repoRemovedFromWorkspace(String name) {
    return '$name bude odebrán z tohoto pracovního prostoru. Místní soubory na disku zůstanou nedotčené.';
  }

  @override
  String get repoNoAccessBadge => 'Bez přístupu';

  @override
  String reposCount(int count) {
    return 'Repozitáře ($count)';
  }

  @override
  String get reposDescription =>
      'Místní checkouty, které tento pracovní prostor cílí.';

  @override
  String get repositories => 'Repozitáře';

  @override
  String repositoriesAddFailed(int count, String error) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count repozitářů',
      many: '$count repozitářů',
      few: '$count repozitáře',
      one: '1 repozitář',
    );
    return 'Nepodařilo se přidat $_temp0: $error';
  }

  @override
  String repositoriesAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count repozitářů přidáno',
      many: '$count repozitářů přidáno',
      few: '$count repozitáře přidány',
      one: 'Repozitář přidán',
    );
    return '$_temp0';
  }

  @override
  String get repositoriesSettings => 'Nastavení repozitářů';

  @override
  String get repositoryName => 'Název repozitáře';

  @override
  String get requestChanges => 'Vyžádat změny';

  @override
  String get requested => 'Vyžádáno';

  @override
  String get requestedChanges => 'Vyžádané změny';

  @override
  String get requirements => 'Požadavky';

  @override
  String get reset => 'Resetovat';

  @override
  String get resolved => 'Vyřešeno';

  @override
  String get enclosedTerminalTitle => 'Izolovaný terminál';

  @override
  String get enclosedTerminalStart => 'Otevřít shell';

  @override
  String get enclosedTerminalStartHint =>
      'Tento shell běží uvnitř jednorázového VM této konverzace. Nabootuje, až ho otevřete, ne při startu aplikace.';

  @override
  String get terminalStreamReconnecting =>
      'stream přerušen — znovu připojování…';

  @override
  String get terminalStreamError => 'chyba streamu:';

  @override
  String get terminalShellExited => 'shell skončil';

  @override
  String get restartShell => 'Restartovat shell';

  @override
  String get retry => 'Zopakovat';

  @override
  String get review => 'Kontrola';

  @override
  String get reviewedByMe => 'Zkontrolováno mnou';

  @override
  String get reviewers => 'Recenzenti';

  @override
  String get roleLabel => 'Role';

  @override
  String get ruleHint => 'Pravidlo politiky (Markdown je podporován)';

  @override
  String get ruleLabel => 'Pravidlo';

  @override
  String get running => 'Běží';

  @override
  String get runningLabel => 'běží';

  @override
  String get runs => 'Běhy';

  @override
  String get sandboxBackendNativeLabel => 'Nativní sandbox';

  @override
  String get sandboxBackendMicrovmLabel => 'Izolované VM';

  @override
  String get sandboxBackendNoneLabel => 'Bez izolace';

  @override
  String get sandboxLinuxInstall =>
      'Nativní sandbox na Linux/WSL2 používá bubblewrap. Instalace:\\n\\n  sudo apt-get install bubblewrap socat ripgrep   # Debian/Ubuntu\\n  sudo dnf install bubblewrap socat ripgrep       # Fedora/RHEL\\n  sudo pacman -S bubblewrap socat ripgrep         # Arch';

  @override
  String get sandboxMacosBuiltIn =>
      'Nativní sandbox je na macOS vestavěný — používá Apple Seatbelt (`sandbox-exec`). Instalace není potřeba.';

  @override
  String get sandboxUnsupported =>
      'Nativní sandbox na této platformě zatím není podporován. Přepne se na „Bez izolace“.';

  @override
  String get sandboxingDisabledDescription =>
      'Agenti běží přímo na hostiteli s plným prostředím — nedoporučeno.';

  @override
  String sandboxingEnabledDescription(String backend) {
    return 'Všechna volání agentů jdou přes $backend.';
  }

  @override
  String get save => 'Uložit';

  @override
  String get saveChanges => 'Uložit změny';

  @override
  String get adapterArguments => 'Další argumenty';

  @override
  String get adapterArgumentsHint => 'Další příznaky CLI (např. --yolo)';

  @override
  String get addVariable => 'Přidat proměnnou';

  @override
  String get environmentVariables => 'Proměnné prostředí';

  @override
  String get environmentVariablesDescription =>
      'Vlastní proměnné prostředí předané tomuto adaptéru (např. API klíče). Uloženy v keychainu.';

  @override
  String get variableKey => 'Klíč';

  @override
  String get variableValue => 'Hodnota';

  @override
  String get savingEllipsis => 'Ukládání…';

  @override
  String get scopeDiffToCommits =>
      'Omezit diff na commity — Shift-klik pro rozsah';

  @override
  String get noPrsMatchSearch => 'Žádné odpovídající pull requesty';

  @override
  String get searchFactsHint => 'Hledat fakta…';

  @override
  String get searchFonts => 'Hledat písma…';

  @override
  String get searchGifs => 'Hledat GIF';

  @override
  String get searchGifsHint => 'Hledat v KLIPY';

  @override
  String get searchInDiffHint => 'Hledat v diffu…';

  @override
  String get searchPlaceholder => 'Hledat…';

  @override
  String get searching => 'Hledání…';

  @override
  String secondsAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'před $count sekundami',
      many: 'před $count sekundami',
      few: 'před $count sekundami',
      one: 'před 1 sekundou',
    );
    return '$_temp0';
  }

  @override
  String get selectConversation => 'Vyberte konverzaci';

  @override
  String get selectLabel => 'Vybrat';

  @override
  String get semanticSearch => 'Sémantické vyhledávání';

  @override
  String get send => 'Odeslat';

  @override
  String get sendFirstMessage => 'Odeslat první zprávu';

  @override
  String get sendMessage => 'Odeslat zprávu';

  @override
  String setGithubLinkDescription(String name) {
    return 'Nastavte vlastníka GitHub a název repozitáře pro $name. Používá se k rozlišení odkazů na PR a issue jako #123 v Markdownu.';
  }

  @override
  String get setLabel => 'Nastavit';

  @override
  String get settingsLabel => 'Nastavení';

  @override
  String get settingsLanguage => 'Jazyk';

  @override
  String get settingsLanguageDescription => 'Vyberte jazyk aplikace.';

  @override
  String get showNativeNotifications =>
      'Zobrazovat systémová oznámení u událostí.';

  @override
  String get signedIn => 'Přihlášeno.';

  @override
  String signedInAs(String username) {
    return 'Přihlášeno jako $username.';
  }

  @override
  String get skillNameRequired => 'Název dovednosti je povinný.';

  @override
  String skillSaved(String name) {
    return 'Dovednost „$name“ uložena.';
  }

  @override
  String get skillsSourcesTab => 'Zdroje';

  @override
  String get skillsGroupWorkspace => 'Pracovní prostor';

  @override
  String get skillsGroupRepositories => 'Repozitáře';

  @override
  String skillsRepoSkillReadOnly(String repo) {
    return 'Tato dovednost je v $repo, takže se mění tam. Každý běh v tomto pracovním prostoru ji může použít.';
  }

  @override
  String get skillSourcesDisclaimer =>
      'Dovednosti se instalují z GitHub repozitářů, které přidáte. Metadata repozitáře jsou nedůvěryhodná — skutečný bezpečnostní signál je antivirový sken.';

  @override
  String get skillSourcesEmpty => 'Žádné repozitáře dovedností';

  @override
  String get skillSourcesEmptyHint =>
      'Přidejte GitHub repozitář a procházejte jeho dovednosti.';

  @override
  String get skillSourceAdd => 'Přidat repozitář';

  @override
  String get skillSourceAddTitle => 'Přidat repozitář dovedností';

  @override
  String get skillSourceAddHint => 'https://github.com/owner/repo';

  @override
  String get skillSourceInvalidUrl =>
      'Zadejte URL GitHub repozitáře (https://github.com/owner/repo).';

  @override
  String skillSourceAdded(String repo) {
    return 'Repozitář $repo přidán.';
  }

  @override
  String skillSourceAlreadyAdded(String repo) {
    return 'Repozitář $repo už je přidán.';
  }

  @override
  String skillSourceRemoved(String repo) {
    return 'Repozitář $repo odebrán.';
  }

  @override
  String get skillSourceRemove => 'Odebrat';

  @override
  String skillSourceRemoveConfirmTitle(String repo) {
    return 'Odebrat $repo?';
  }

  @override
  String get skillSourceRemoveConfirmBody =>
      'Nainstalované dovednosti zůstanou. Odebere se jen katalog repozitáře.';

  @override
  String get skillSourceNoSkills =>
      'V tomto repozitáři nebyly nalezeny žádné dovednosti (dovednost je adresář se souborem SKILL.md).';

  @override
  String get skillSourceRefresh => 'Obnovit';

  @override
  String get skillSourceInstalledBadge => 'Nainstalováno';

  @override
  String get skillSourceUpdateBadge => 'Dostupná aktualizace';

  @override
  String get skillSourceSlugTaken => 'Název se používá';

  @override
  String skillSourceFilesCount(num count) {
    return '$count souborů';
  }

  @override
  String get skillSourceReadme => 'README';

  @override
  String get skillSourceNoReadme => 'Tato dovednost nemá README.';

  @override
  String get skillSourceNoMatches => 'Žádné dovednosti neodpovídají filtru.';

  @override
  String get skillUpdateAction => 'Aktualizovat';

  @override
  String get skillUninstallAction => 'Odinstalovat';

  @override
  String skillUninstallConfirmTitle(String slug) {
    return 'Odinstalovat „$slug“?';
  }

  @override
  String skillUninstalled(String slug) {
    return 'Dovednost „$slug“ odinstalována.';
  }

  @override
  String get skillFindingLine => 'řádek';

  @override
  String get skillInstallAnywayOverride =>
      'Rozumím riziku — přesto nainstalovat';

  @override
  String skillInstalled(String slug) {
    return 'Dovednost „$slug“ nainstalována.';
  }

  @override
  String get skillPreviewCapabilities => 'Schopnosti';

  @override
  String get skillPreviewFindings => 'Zjištění';

  @override
  String get skillPreviewGuardedActions => 'Střežené akce';

  @override
  String get skillPreviewLlmReviewed => 'Zkontrolováno LLM';

  @override
  String get skillPreviewNoCapabilities =>
      'Žádné schopnosti nejsou deklarovány.';

  @override
  String get skillPreviewNoFindings => 'Žádná zjištění.';

  @override
  String get skillPreviewScanning => 'Skenování dovednosti…';

  @override
  String get skillPreviewVerdictLabel => 'Verdikt skenu';

  @override
  String get skillPreviewVerdictPass => 'Prošlo';

  @override
  String get skillPreviewVerdictQuarantine => 'V karanténě';

  @override
  String get skillPreviewVerdictWarn => 'Varování';

  @override
  String get skillQuarantineWarning =>
      'Tuto dovednost skener dal do karantény. Instalace spustí kód na vašem stroji. Pokračujte, jen pokud zdroji důvěřujete a zjistění jste zkontrolovali.';

  @override
  String get skillNotScanned => 'Neskenováno';

  @override
  String get skillOriginGithub => 'GitHub';

  @override
  String get skillOriginManual => 'Ručně';

  @override
  String get skillOriginRuntimeLocal => 'Lokální runtime';

  @override
  String get skillRulesStale => 'Sken zastaralý';

  @override
  String get skillSaveAnywayOverride => 'Rozumím riziku — přesto uložit';

  @override
  String get skillSaveBlockedBody =>
      'Obsah byl zablokován dřív, než se cokoli zapsalo.';

  @override
  String get skillSaveBlockedTitle => 'Uložení zablokovala brána skenu';

  @override
  String get skillScanAction => 'Skenovat';

  @override
  String get skillScanAll => 'Skenovat vše';

  @override
  String skillScanAllSummary(int pass, int warn, int quarantine) {
    return '$pass prošlo · $warn varování · $quarantine v karanténě';
  }

  @override
  String get skillStateDrifted => 'Změněno od instalace';

  @override
  String get skillStateUnmanaged => 'Nespravováno';

  @override
  String get skillSeverityBlocked => 'Blokováno';

  @override
  String get skillSeverityWarn => 'Varování';

  @override
  String get skillsInstalledTab => 'Nainstalované';

  @override
  String get skills => 'Dovednosti';

  @override
  String get skipAcceptRisk => 'Přeskočit — přijímám riziko';

  @override
  String get skipForNow => 'Zatím přeskočit';

  @override
  String get skipSandboxing => 'Přeskočit sandboxing';

  @override
  String get skipSandboxingDialogContent =>
      'Opravdu chcete přeskočit sandboxing? Agenti pak můžou spouštět kód na vašem systému bez izolace.';

  @override
  String get somethingWentWrong => 'Něco se pokazilo';

  @override
  String sourceCount(int count) {
    return '$count zdroj';
  }

  @override
  String sourceCountPlural(int count) {
    return '$count zdrojů';
  }

  @override
  String get splitDiff => 'Rozdělený (vedle sebe) diff';

  @override
  String get startLabel => 'Start';

  @override
  String get startOnAppLaunch => 'Spustit při startu aplikace';

  @override
  String get statusLabel => 'Stav';

  @override
  String get onboardingStepConnect => 'Připojit';

  @override
  String get onboardingStepWorkspace => 'Pracovní prostor';

  @override
  String get onboardingStepSandbox => 'Sandbox';

  @override
  String get onboardingStepVoice => 'Hlas';

  @override
  String get stop => 'Zastavit';

  @override
  String get stopped => 'Zastaveno';

  @override
  String get success => 'Úspěch';

  @override
  String get successLabel => 'Úspěch';

  @override
  String get suggestion => 'Návrh';

  @override
  String get suggestLabel => 'Navrhnout';

  @override
  String get superseded => 'Nahrazeno';

  @override
  String get systemDefault => 'Systémové výchozí';

  @override
  String get systemFonts => 'Systémová písma';

  @override
  String get systemPrompt => 'Systémový prompt';

  @override
  String get talkToControlCenter => 'Mluvte s Control Center.';

  @override
  String get taskMentionSection => 'Úkol';

  @override
  String get testLabel => 'Test';

  @override
  String get theme => 'Motiv';

  @override
  String get themeDark => 'Tmavý';

  @override
  String get themeLight => 'Světlý';

  @override
  String get themeSystem => 'Systém';

  @override
  String get thisCannotBeUndone => 'Tuto akci nelze vrátit zpět.';

  @override
  String get ticketLabel => 'Ticket';

  @override
  String get titleLabel => 'Název';

  @override
  String get todayLabel => 'Dnes';

  @override
  String get topic => 'Téma';

  @override
  String get topicHint => 'např. Tech Stack, Design System';

  @override
  String get totalRuns => 'Celkem běhů';

  @override
  String trackingParamsCount(int count) {
    return '$count sledovacích parametrů';
  }

  @override
  String get typeCommandOrSearch => 'Zadejte příkaz nebo hledejte…';

  @override
  String get typography => 'Typografie';

  @override
  String get unavailable => 'Nedostupné';

  @override
  String get unifiedDiff => 'Jednotný diff';

  @override
  String get unknownAuthor => 'Neznámý';

  @override
  String get updateLabel => 'Aktualizovat';

  @override
  String get updateToken => 'Aktualizovat token';

  @override
  String updatedDaysAgo(int count) {
    return 'Aktualizováno před $count d';
  }

  @override
  String updatedHoursAgo(int count) {
    return 'Aktualizováno před $count h';
  }

  @override
  String get updatedJustNow => 'Aktualizováno právě teď';

  @override
  String updatedMinutesAgo(int count) {
    return 'Aktualizováno před $count min';
  }

  @override
  String get useSandbox => 'Použít sandbox';

  @override
  String get userAgent => 'User-Agent';

  @override
  String get userAgentDescription =>
      'Nechte prázdné pro výchozí User-Agent aplikace. Některé weby blokují User-Agent, který není prohlížeč.';

  @override
  String get usingSystemDefaultMicrophone =>
      'Používá se systémový výchozí mikrofon.';

  @override
  String get viewLabel => 'Zobrazit';

  @override
  String get viewLogs => 'Zobrazit protokoly';

  @override
  String voiceInstallFailed(String error) {
    return 'Instalace selhala: $error';
  }

  @override
  String get voiceModelNotInstalled =>
      'Není nainstalováno. Jednorázově stáhne ~200 MB; běží plně na zařízení.';

  @override
  String get voiceModelNotInstalledLabel => 'Hlasový model není nainstalován.';

  @override
  String get voiceRedownloadBody =>
      'Stávající soubory modelu se smažou a znovu se stáhne archiv ~200 MB. Přepis hlasu nebude dostupný, dokud stahování neskončí.';

  @override
  String get voiceRemoveBody =>
      'Přepis hlasu bude vypnutý, dokud ho znovu nenainstalujete. Nainstalovat ho můžete kdykoli.';

  @override
  String get voiceTranscription => 'Přepis hlasu';

  @override
  String get weakIsolationDescription =>
      'Slabá izolace — jen hranice namespace, bez hranice jádra.';

  @override
  String get whenOffServerStaysStopped =>
      'Když je vypnuto, server zůstane zastavený, dokud ho nespustíte.';

  @override
  String get speechModel => 'Řečový model';

  @override
  String get speechModelHint =>
      'Používá se pro přepis schůzek a mikrofon v poli zprávy.';

  @override
  String get voiceModelInstalled =>
      'Nainstalováno. Pohání přepis schůzek a tlačítko mikrofonu v poli zprávy.';

  @override
  String get meetingMicSilentWarning =>
      'Mikrofon může být ztlumený — ostatní mluví, ale k mikrofonu nic nedochází.';

  @override
  String get meetingSummaryPrivacyNotice =>
      'Nahrávání a přepis zůstávají na tomto stroji. Shrnutí píše agent, takže pokud používá cloudový model, přepis a poznámky jdou k tomuto poskytovateli.';

  @override
  String get meetingTemplates => 'Šablony poznámek ze schůzky';

  @override
  String get meetingTemplatesHint =>
      'Utvářte AI shrnutí pro druh schůzky. Aktivní šablona platí pro nová i znovu spuštěná shrnutí.';

  @override
  String get meetingTemplateActive => 'Aktivní šablona';

  @override
  String get meetingTemplateAdd => 'Přidat šablonu';

  @override
  String get meetingTemplateNewTitle => 'Nová šablona';

  @override
  String get meetingTemplateEditTitle => 'Upravit šablonu';

  @override
  String get meetingTemplateNameLabel => 'Název';

  @override
  String get meetingTemplateNameHint => 'např. Sprint review';

  @override
  String get meetingTemplateInstructionsLabel => 'Pokyny';

  @override
  String get meetingTemplateInstructionsHint =>
      'Jak má AI tyto poznámky strukturovat a na co klást důraz?';

  @override
  String get agentAssistant => 'Asistent';

  @override
  String get workingMemory => 'Pracovní paměť';

  @override
  String get workspaceName => 'Název pracovního prostoru';

  @override
  String get workspaceScopedSkills =>
      'Soubory dovedností vázané na pracovní prostor, připojené k agentům.';

  @override
  String get workspaces => 'Pracovní prostory';

  @override
  String get conversationWorkingMemoryHint =>
      'Poznámky, pozorování a plány, které si běhy této konverzace uchovávají mezi tahy…';

  @override
  String get writeSkillContent => 'Sem napište obsah dovednosti (Markdown)…';

  @override
  String yearsAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'před $count lety',
      many: 'před $count lety',
      few: 'před $count lety',
      one: 'před 1 rokem',
    );
    return '$_temp0';
  }

  @override
  String get yesterday => 'Včera';

  @override
  String get focusModeStart => 'Spustit soustředěnou relaci';

  @override
  String get focusModeConfigTitle => 'Spustit soustředěnou relaci';

  @override
  String get focusModeGoalLabel => 'Cíl';

  @override
  String get focusModeGoalHint => 'Na čem pracujete?';

  @override
  String get focusModeDurationLabel => 'Délka';

  @override
  String get focusModeBlockNotifications => 'Blokovat oznámení';

  @override
  String get focusModeStartButton => 'Spustit';

  @override
  String get focusModeFloat => 'Minimalizovat na lištu';

  @override
  String get dismiss => 'Zavřít';

  @override
  String get acceptAndResolve => 'Přijmout a vyřešit';

  @override
  String reviewFatigueWarning(int minutes) {
    return 'Kontrolujete už $minutes min — výzkum naznačuje, že kvalita kontroly může po 60 min klesat. Zvažte přestávku.';
  }

  @override
  String get notificationSound => 'Zvuk oznámení';

  @override
  String get notificationSoundDescription =>
      'Zvuk přehrávaný při zobrazení oznámení.';

  @override
  String get notificationSoundNone => 'Žádný';

  @override
  String get notificationSoundPing => 'Ping';

  @override
  String get notificationSoundChime => 'Chime';

  @override
  String get notificationSoundSoftPing => 'Jemný ping';

  @override
  String get notificationSoundDing => 'Ding';

  @override
  String get notificationSoundBell => 'Zvonek';

  @override
  String get notificationSoundDeskBell => 'Recepční zvonek';

  @override
  String get notificationSoundMessageLanded => 'Přišla zpráva';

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
  String get notificationVolume => 'Hlasitost';

  @override
  String noPrsByUserInWorkspace(String login) {
    return 'Žádné PR od @$login v tomto pracovním prostoru';
  }

  @override
  String get usersLabel => 'Uživatelé';

  @override
  String get mergePullRequest => 'Sloučit pull request';

  @override
  String get forceMergePullRequest => 'Vynutit sloučení pull requestu';

  @override
  String get bypassAndMerge => 'Obejít pravidla a sloučit';

  @override
  String get resolveConflicts => 'Vyřešit konflikty';

  @override
  String get reviewAgain => 'Znovu zkontrolovat';

  @override
  String get prRailActionsLabel => 'Akce pull requestu';

  @override
  String mergeCommitsWillBeSquashed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count commitů bude sloučeno do jednoho',
      many: '$count commitů bude sloučeno do jednoho',
      few: '$count commity budou sloučeny do jednoho',
      one: '1 commit bude sloučen do jednoho',
    );
    return '$_temp0';
  }

  @override
  String mergeBranchesSemantics(String head, String base) {
    return 'Sloučí $head do $base';
  }

  @override
  String reviewFilesViewedProgress(int viewed, int total) {
    return '$viewed z $total souborů zobrazeno';
  }

  @override
  String get closePullRequest => 'Zavřít pull request';

  @override
  String get closePullRequestConfirm =>
      'Opravdu chcete zavřít tento pull request?';

  @override
  String get stackedPullRequests => 'Skládané pull requesty';

  @override
  String partOfStack(int position, int total) {
    return 'Součást zásobníku ($position z $total)';
  }

  @override
  String get createStack => 'Vytvořit zásobník';

  @override
  String get createStackDialogTitle => 'Vytvořit zásobník pull requestů';

  @override
  String createStackDialogBody(int count) {
    return 'Těchto $count pull requestů se poskládá zdola nahoru:';
  }

  @override
  String get createStackInvalidSelection =>
      'Pro vytvoření zásobníku vyberte alespoň dva pull requesty ze stejného repozitáře';

  @override
  String get createStackNotAChain =>
      'Vybrané pull requesty netvoří řetěz: základní větev každého musí být head větev předchozího';

  @override
  String get createStackAlreadyStacked =>
      'Jeden nebo více vybraných pull requestů už je v zásobníku';

  @override
  String get stackCreated => 'Zásobník vytvořen';

  @override
  String get stackCreationFailed => 'Zásobník se nepodařilo vytvořit';

  @override
  String get squashAndMerge => 'Squash a sloučení';

  @override
  String get createMergeCommit => 'Vytvořit merge commit';

  @override
  String get rebaseAndMerge => 'Rebase a sloučení';

  @override
  String get mergeMethod => 'Způsob sloučení';

  @override
  String get commitTitle => 'Název commitu';

  @override
  String get commitDescription => 'Popis commitu';

  @override
  String get pullRequestMerged => 'Pull request sloučen';

  @override
  String get pullRequestClosed => 'Pull request zavřen';

  @override
  String failedToMergePr(String error) {
    return 'Sloučení selhalo: $error';
  }

  @override
  String failedToClosePr(String error) {
    return 'Zavření selhalo: $error';
  }

  @override
  String get markReadyForReview => 'Připraveno ke kontrole';

  @override
  String get markReadyForReviewConfirm =>
      'Tento pull request opustí koncept. Recenzenti dostanou oznámení, povinné kontroly začnou bránit sloučení a spustí se automatizace sledující připravené pull requesty.';

  @override
  String get convertToDraft => 'Převést na koncept';

  @override
  String get convertToDraftConfirm =>
      'Tento pull request se vrátí do konceptu. Čekající žádosti o kontrolu se zruší a nelze ho sloučit, dokud ho znovu neoznačíte jako připravený.';

  @override
  String get pullRequestMarkedReady =>
      'Pull request označen jako připravený ke kontrole';

  @override
  String get pullRequestConvertedToDraft => 'Pull request převeden na koncept';

  @override
  String failedToMarkPrReady(String error) {
    return 'Označení jako připravený ke kontrole selhalo: $error';
  }

  @override
  String failedToConvertPrToDraft(String error) {
    return 'Převod na koncept selhal: $error';
  }

  @override
  String get checksFailing => 'Kontroly selhávají';

  @override
  String get reviewsPending => 'Některé kontroly čekají';

  @override
  String get mergeConflictsWithBase =>
      'Tato větev má konflikty, které je nutné vyřešit';

  @override
  String get branchOutOfDateWithBase =>
      'Tato větev je zastaralá vůči základní větvi';

  @override
  String get mergeBlockedByBranchProtection =>
      'Ochrana větve toto sloučení blokuje';

  @override
  String get confirm => 'Potvrdit';

  @override
  String get trustedSitesSectionTitle => 'Důvěryhodné weby';

  @override
  String get trustedSitesEmpty =>
      'Žádné důvěryhodné weby. Přidejte doménu a vypněte na ní blokování.';

  @override
  String get addTrustedSite => 'Přidat důvěryhodný web';

  @override
  String get removeTrustedSite => 'Odebrat';

  @override
  String get disableBlockingForThisSite => 'Vypnout blokování na tomto webu';

  @override
  String get enableBlockingForThisSite => 'Zapnout blokování na tomto webu';

  @override
  String get enterDomainHint => 'např. example.com';

  @override
  String get invalidDomain => 'Zadejte platnou doménu (např. example.com)';

  @override
  String get pageLoadTimedOut =>
      'Načtení stránky vypršelo. Načtěte znovu nebo otevřete v prohlížeči.';

  @override
  String get pipelinesScreenTitle => 'Pipelines';

  @override
  String get pipelinesScreenSubtitle =>
      'Deklarativní vícestupňové workflow agentů';

  @override
  String get pipelinesRunPipeline => 'Spustit pipeline';

  @override
  String get pipelineRunLauncherTitle => 'Spustit pipeline';

  @override
  String get pipelineRunSubtitle =>
      'Vyberte pipeline a vyplňte vstupy pro spuštění běhu.';

  @override
  String get pipelineRunNoInputsBadge => 'Žádné vstupy';

  @override
  String pipelineRunInputsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count vstupů',
      many: '$count vstupů',
      few: '$count vstupy',
      one: '1 vstup',
    );
    return '$_temp0';
  }

  @override
  String get pipelineRunNoInputs => 'Tato pipeline nemá žádné vstupy.';

  @override
  String get pipelineRunSubmit => 'Spustit pipeline';

  @override
  String get pipelineRunCouldNotStart => 'Běh se nepodařilo spustit.';

  @override
  String pipelineRunStarted(String name) {
    return 'Spuštěno $name';
  }

  @override
  String get pipelineRunEmptyTitle => 'Žádné pipeline připravené ke spuštění';

  @override
  String get pipelineRunEmptyHint =>
      'Povolte pipeline a v editoru zapněte ruční spuštění, abyste ji tu mohli spustit.';

  @override
  String get pipelineRunManagePipelines => 'Spravovat pipeline';

  @override
  String get pipelineRunSettingsConcurrencyTitle => 'Souběh';

  @override
  String get pipelineRunSettingsMaxParallel => 'Max. souběžných běhů';

  @override
  String get pipelineRunSettingsMaxParallelHelp =>
      'Nechte prázdné pro neomezeno. Další běhy čekají ve frontě a startují, jak se uvolní sloty.';

  @override
  String get pipelineRunSettingsMaxParallelHint => 'Neomezeno';

  @override
  String get pipelineRunSettingsMaxParallelInvalid =>
      'Zadejte celé číslo 1 nebo více, nebo nechte prázdné pro neomezeno.';

  @override
  String get pipelineRunSettingsCostCap => 'Strop nákladů na běh';

  @override
  String get pipelineRunSettingsCostCapHint => 'Bez limitu';

  @override
  String get pipelineRunSettingsCostCapHelp =>
      'V dolarech. Běh, který ho dosáhne, je podržen, dokud někdo nezvýší jeho limit. Nechte prázdné, pokud limit nechcete.';

  @override
  String pipelineRunSettingsCostCapInvalid(String ceiling) {
    return 'Zadejte částku větší než nula, nejvýše $ceiling, nebo pole nechte prázdné.';
  }

  @override
  String get pipelineRunSettingsInputsTitle => 'Vstupy';

  @override
  String get pipelineRunSettingsAddInput => 'Přidat vstup';

  @override
  String get pipelineRunSettingsNoInputs => 'Zatím žádné vstupy.';

  @override
  String get pipelineInputEditTitle => 'Vstupní pole';

  @override
  String get pipelineInputKeyLabel => 'Klíč';

  @override
  String get pipelineInputKeyHelp =>
      'Klíč stavu, pod kterým se hodnota uloží (např. repo_full_name).';

  @override
  String get pipelineInputLabelLabel => 'Popisek';

  @override
  String get pipelineInputTypeLabel => 'Typ';

  @override
  String get pipelineInputOptionsLabel => 'Možnosti (oddělené čárkou)';

  @override
  String get pipelineInputDefaultLabel => 'Výchozí hodnota';

  @override
  String get pipelineInputPlaceholderLabel => 'Zástupný text';

  @override
  String get pipelineInputHelpLabel => 'Nápověda';

  @override
  String get pipelineInputRequiredLabel => 'Povinné';

  @override
  String get pipelineInputTypeText => 'Text';

  @override
  String get pipelineInputTypeMultiline => 'Víceřádkový text';

  @override
  String get pipelineInputTypeNumber => 'Číslo';

  @override
  String get pipelineInputTypeBoolean => 'Přepínač';

  @override
  String get pipelineInputTypeSelect => 'Výběr';

  @override
  String get pipelineRunsEmpty => 'Zatím žádné běhy pipeline';

  @override
  String get pipelineRunsEmptyHint =>
      'Klikněte na „Spustit pipeline“ a spusťte jeden.';

  @override
  String get pipelinesNoSteps => 'Zatím nejsou zaznamenány žádné kroky';

  @override
  String get pipelinesNoActiveWorkspace =>
      'Vyberte pracovní prostor pro zobrazení jeho pipeline';

  @override
  String pipelinesLoadError(String error) {
    return 'Pipeline se nepodařilo načíst: $error';
  }

  @override
  String pipelinesRunFailed(String error) {
    return 'Pipeline se nepodařilo spustit: $error';
  }

  @override
  String get pipelineStatusPending => 'Čeká';

  @override
  String get pipelineStatusQueued => 'Ve frontě';

  @override
  String get pipelineStatusRunning => 'Běží';

  @override
  String get pipelineStatusSuspended => 'Pozastaveno';

  @override
  String get pipelineStatusCompleted => 'Dokončeno';

  @override
  String get pipelineStatusFailed => 'Selhalo';

  @override
  String get pipelineStatusCancelled => 'Zrušeno';

  @override
  String get pipelineStatusSkipped => 'Přeskočeno';

  @override
  String pipelineRunStepProgress(int completed, int total) {
    return '$completed z $total kroků';
  }

  @override
  String get pipelineStepStarted => 'Spuštěno';

  @override
  String get pipelineStepFinished => 'Dokončeno';

  @override
  String get pipelineStepDurationLabel => 'Trvání';

  @override
  String get pipelineStepError => 'Chyba';

  @override
  String get pipelineStepInput => 'Vstup';

  @override
  String get pipelineStepOutput => 'Výstup';

  @override
  String get pipelineStepNotExecuted => 'Zatím nespustěno';

  @override
  String pipelineRunFailedAtStep(String step) {
    return 'Selhalo u $step';
  }

  @override
  String get pipelineRunTriggerManual => 'Ručně';

  @override
  String get pipelineStepSkippedReason => 'Přeskočeno';

  @override
  String get pipelineStepPriorAttempts => 'Předchozí pokusy';

  @override
  String get pipelineStepAttemptLabel => 'Pokus';

  @override
  String pipelineStepAttemptN(int number) {
    return 'Pokus $number';
  }

  @override
  String get pipelineStepAttemptInterrupted => 'Přerušeno';

  @override
  String get pipelineRunColumnPipeline => 'Pipeline';

  @override
  String get pipelineRunColumnDuration => 'Trvání';

  @override
  String get pipelineRunQueueNext => 'Další';

  @override
  String pipelineRunQueuePosition(int position) {
    return '$position ve frontě';
  }

  @override
  String get pipelineRunColumnStarted => 'Spuštěno';

  @override
  String pipelineRunRerunAgo(String time) {
    return 'Znovuspuštění $time';
  }

  @override
  String pipelineRunAttempt(int number) {
    return 'Pokus $number';
  }

  @override
  String get pipelineRunAttempts => 'Pokusy';

  @override
  String pipelineRunAttemptOf(int number, int total) {
    return 'Pokus $number z $total';
  }

  @override
  String get pipelineRunLatestAttempt => 'Poslední pokus';

  @override
  String pipelineRunFirstStarted(String time) {
    return 'první spuštění $time';
  }

  @override
  String get pipelineRunFilterAll => 'Vše';

  @override
  String get pipelineRunFilterEmpty => 'Žádné běhy neodpovídají tomuto filtru';

  @override
  String get relativeJustNow => 'právě teď';

  @override
  String relativeMinutesAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'před $count min',
      many: 'před $count min',
      few: 'před $count min',
      one: 'před 1 min',
    );
    return '$_temp0';
  }

  @override
  String relativeHoursAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'před $count hodinami',
      many: 'před $count hodinami',
      few: 'před $count hodinami',
      one: 'před 1 hodinou',
    );
    return '$_temp0';
  }

  @override
  String relativeDaysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'před $count dny',
      many: 'před $count dny',
      few: 'před $count dny',
      one: 'před 1 dnem',
    );
    return '$_temp0';
  }

  @override
  String get pipelinesNav => 'Pipelines';

  @override
  String get pipelinesTitle => 'Pipelines';

  @override
  String get pipelinesSubtitle =>
      'Editor pipeline přetažením, které řetězí běhy agentů, kontroly a schválení.';

  @override
  String get pipelinesNew => 'Nový pipeline';

  @override
  String get pipelinesEmpty =>
      'Zatím žádné pipeline. Vytvořte jeden a začněte.';

  @override
  String get pipelineBuiltInBadge => 'Vestavěná';

  @override
  String get pipelineDuplicate => 'Duplikovat';

  @override
  String pipelineCopyName(String name) {
    return '$name (kopie)';
  }

  @override
  String get pipelineMoreActions => 'Další akce';

  @override
  String get pipelineReadOnlyNotice =>
      'Vestavěné pipeline jsou jen pro čtení. Chcete-li je upravit, zduplikujte tuto.';

  @override
  String get pipelineAlwaysOn =>
      'Vždy zapnuto. Ostatní funkce na této pipeline závisí.';

  @override
  String get pipelineTriggerLabel => 'Spouštěč';

  @override
  String get pipelineDeleteConfirmTitle => 'Smazat pipeline?';

  @override
  String pipelineDeleteConfirmBody(String name) {
    return 'Smazat pipeline $name? Tuto akci nelze vrátit zpět.';
  }

  @override
  String get pipelineEditorSubtitle =>
      'Přetáhněte typy uzlů z postranního panelu na plátno a propojte je.';

  @override
  String get unsavedChanges => 'Neuložené změny';

  @override
  String get nodeLibraryTitle => 'Knihovna uzlů';

  @override
  String get nodeLibraryHint =>
      'Přetáhněte libovolnou položku na plátno a přidejte uzel.';

  @override
  String get editorEmptyCanvas => 'Začněte přetažením uzlu z knihovny.';

  @override
  String get pipelineWhenThisHappens => 'Když se to stane';

  @override
  String get pipelineDoThis => 'Proveďte toto';

  @override
  String get pipelineTidyUp => 'Uklidit rozložení';

  @override
  String get pipelineEditorHint =>
      'Přetáhněte kroky pro uspořádání · přetáhněte úchyt pro propojení';

  @override
  String get pipelineRemoveConnection => 'Odebrat spojení';

  @override
  String get pipelineDragToConnect => 'Přetáhněte pro propojení';

  @override
  String get pipelineNewDefaultName => 'Nový pipeline';

  @override
  String get nodeCategoryTriggers => 'Spouštěče';

  @override
  String get triggerEventWebhook => 'Webhook';

  @override
  String get pipelineAddTrigger => 'Přidat spouštěč';

  @override
  String get nodeConfigTitle => 'Konfigurace uzlu';

  @override
  String get nodeConfigLabel => 'Popisek';

  @override
  String get nodeSectionSubPipeline => 'Podpipeline';

  @override
  String get nodeConfigCallPipeline => 'Pipeline ke spuštění';

  @override
  String get nodeConfigCallPipelineHint => 'Vyberte pipeline…';

  @override
  String get nodeConfigCallPipelineMissing =>
      'Tento krok potřebuje pipeline ke spuštění.';

  @override
  String get nodeConfigCallNoPipeline => 'Není vybrána žádná pipeline';

  @override
  String get nodeConfigCallInputsHelp =>
      'Počáteční hodnoty, se kterými pipeline začíná. Zadejte hodnotu, nebo zástupný znak ve dvojitých složených závorkách, kterým předáte hodnotu z tohoto běhu. Samotný zástupný znak předá hodnotu beze změny, takže seznam zůstane seznamem. Tyto hodnoty mají přednost před vstupními klíči stejného názvu.';

  @override
  String get nodeConfigCallInputName => 'Název vstupu';

  @override
  String get nodeConfigCallInputValue => 'Hodnota';

  @override
  String get pipelineNodeSectionPrompt => 'Prompt';

  @override
  String get pipelineAgentsSection => 'Agenti';

  @override
  String get pipelineAgentsNoneLinked =>
      'Není propojen žádný uzel Agent. Přetáhněte z portu uzlu Agent na spodní okraj tohoto uzlu a propojte je.';

  @override
  String pipelineAgentsResolved(String model, String skills) {
    return 'Poběží s: $model · $skills';
  }

  @override
  String get pipelineAgentModelWorkspaceDefault =>
      'výchozí model pracovního prostoru';

  @override
  String get pipelineAgentModelUnsetDefault =>
      'Výchozí model pracovního prostoru';

  @override
  String get pipelineAgentModelUnsetLinked => 'Model propojených agentů';

  @override
  String get pipelineAgentSkillsAllShort => 'všechny dovednosti';

  @override
  String pipelineAgentSkillsSome(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dovedností',
      few: '$count dovednosti',
      one: '1 dovednost',
      zero: 'žádné dovednosti',
    );
    return '$_temp0';
  }

  @override
  String get pipelineAgentDefineHere => 'Definovat zde';

  @override
  String get pipelineAgentDefineHereHelp =>
      'Platí navrch propojených uzlů Agent: jeho prompt přichází za jejich prompty, jeho model má přednost a jeho dovednosti se přidají k jejich.';

  @override
  String get pipelineAgentsNotAnAgent => 'Není uzlem Agent této pipeline';

  @override
  String get pipelineAgentsMoveUp => 'Posunout nahoru';

  @override
  String get pipelineAgentsMoveDown => 'Posunout dolů';

  @override
  String get pipelineAgentsOpen => 'Zobrazit uzel';

  @override
  String get pipelineAgentsUnlink => 'Odpojit';

  @override
  String get pipelineAgentNodeTitle => 'Agent';

  @override
  String get pipelineAgentEyebrow => 'Agent';

  @override
  String get pipelineAgentDragToLink =>
      'Přetažením na uzel propojíte tohoto agenta';

  @override
  String pipelineAgentTileSemantics(String name) {
    return 'Uzel Agent $name';
  }

  @override
  String pipelineAgentTileSubtitle(String model, String skills) {
    return '$model · $skills';
  }

  @override
  String get pipelineAgentUsedBy => 'Propojeno s';

  @override
  String get pipelineAgentUsedByNone =>
      'Tohoto agenta zatím nespouští žádný uzel.';

  @override
  String get pipelineAgentName => 'Název';

  @override
  String get pipelineAgentNameHint => 'Revizor';

  @override
  String get pipelineAgentPrompt => 'Pokyny';

  @override
  String get pipelineAgentPromptHelp =>
      'Kdo agent je a jak pracuje. Předchází promptu každého uzlu, který ho spouští.';

  @override
  String get pipelineAgentPromptHint =>
      'Kontrolujete pull requesty na správnost a bezpečnost.';

  @override
  String get pipelineAgentModel => 'Model';

  @override
  String get pipelineAgentSkills => 'Dovednosti';

  @override
  String get pipelineAgentSkillsAll => 'Nabídnout všechny dovednosti';

  @override
  String get pipelineAgentSkillsAllHelp =>
      'Zahrnuje dovednosti přidané později.';

  @override
  String get pipelineAgentSkillsSearch => 'Hledat dovednosti';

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
      other: '$selectedString z $totalString vybráno',
      many: '$selectedString z $totalString vybráno',
      few: '$selectedString z $totalString vybrány',
      one: '$selectedString z 1 vybráno',
    );
    return '$_temp0';
  }

  @override
  String get pipelineAgentSkillsSelectAll => 'Vybrat vše';

  @override
  String get pipelineAgentSkillsSelectNone => 'Zrušit výběr';

  @override
  String get pipelineAgentSkillsWorkspaceGroup => 'Pracovní prostor';

  @override
  String get pipelineAgentSkillsWorkspaceEmpty =>
      'Pracovní prostor nemá nainstalované žádné dovednosti.';

  @override
  String get pipelineAgentSkillsMissingGroup => 'Už nejsou dostupné';

  @override
  String get pipelineIssueAgentMissing =>
      'Tento uzel spouští agenta, ale žádného nemá. Propojte uzel Agent nebo ho definujte tady.';

  @override
  String pipelineIssueAgentRefInvalid(String name) {
    return 'Propojuje „$name“, který není uzlem Agent této pipeline.';
  }

  @override
  String get pipelineIssueAgentNodeEmpty =>
      'Tento uzel Agent nic nedefinuje. Zadejte mu pokyny, model nebo dovednosti.';

  @override
  String get pipelineIssueAgentNodeUnlinked =>
      'Žádný uzel tohoto agenta nespouští. Propojte ho s uzlem, který agenta spouští, nebo ho odstraňte.';

  @override
  String get pipelineIssueAgentLinkMisplaced =>
      'Tento uzel žádného agenta nespouští, takže nemůže propojit ani definovat agenta.';

  @override
  String get pipelineIssueAgentNodeWired =>
      'Uzel Agent nikdy neběží v toku. Místo zapojení ho propojte se vstupem agenta některého uzlu.';

  @override
  String pipelineIssueAgentSkillInvalid(String ref) {
    return '„$ref“ není odkaz na dovednost.';
  }

  @override
  String get pipelineIssueAgentModelIncomplete =>
      'Vyberte model a jeho poskytovatele najednou.';

  @override
  String get pipelineIssueError => 'Chyba';

  @override
  String get pipelineIssueWarning => 'Varování';

  @override
  String pipelineIssuesBlocking(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count uzlů k opravě',
      few: '$count uzly k opravě',
      one: '1 uzel k opravě',
    );
    return '$_temp0';
  }

  @override
  String pipelineIssuesWarnings(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count uzlů ke kontrole',
      few: '$count uzly ke kontrole',
      one: '1 uzel ke kontrole',
    );
    return '$_temp0';
  }

  @override
  String modelFieldOption(String name, String lane) {
    return '$name · $lane';
  }

  @override
  String modelFieldUnavailable(String ref) {
    return '$ref (nedostupné)';
  }

  @override
  String get modelFieldLabel => 'Model';

  @override
  String get nodeSectionGoal => 'Rozpočet a zadání';

  @override
  String get nodeSectionData => 'Vstupy a výstup';

  @override
  String get nodeSectionFlow => 'Kdy se spouští';

  @override
  String get nodeSectionFailure => 'Časový limit a opakování';

  @override
  String get nodeSectionOutputRules => 'Pravidla výstupu';

  @override
  String get nodeSectionRetention => 'Uchovávání';

  @override
  String get nodeSectionFilter => 'Filtr';

  @override
  String get triggerSectionTiming => 'Načasování';

  @override
  String get triggerSectionEndpoint => 'Endpoint';

  @override
  String nodeSectionSetCount(int count) {
    return '$count nastaveno';
  }

  @override
  String get nodeConfigStartWhen => 'Spustit, když';

  @override
  String get nodeConfigStartWhenAny => 'Dokončí se kterýkoli připojený krok';

  @override
  String get nodeConfigStartWhenAll => 'Dokončí se všechny připojené kroky';

  @override
  String nodeConfigRoomFromNode(String node) {
    return 'Otevřeno uzlem $node';
  }

  @override
  String get nodeConfigRoomHint => 'Vyberte prostor…';

  @override
  String get nodeConfigRoomHelp =>
      'Kde pracují agenti tohoto uzlu: prostor, který uzel Open conversation otevře pro běh, nebo existující prostor.';

  @override
  String get nodeConfigRoomMissing =>
      'Tento uzel potřebuje prostor. Přidejte před něj uzel Open conversation nebo vyberte existující prostor.';

  @override
  String get nodeSectionNotification => 'Oznámení';

  @override
  String get nodeConfigNotifyTitle => 'Název';

  @override
  String get nodeConfigNotifyTitleHint => 'Pipeline dokončen';

  @override
  String get nodeConfigNotifyMessage => 'Zpráva';

  @override
  String get nodeSectionLoop => 'Smyčka';

  @override
  String get nodeConfigLoopList => 'Seznam k procházení';

  @override
  String get nodeConfigLoopListHelp =>
      'Klíč stavu, který obsahuje seznam. Uzel spustí svého agenta jednou pro každou položku.';

  @override
  String get nodeConfigLoopItem => 'Název položky';

  @override
  String get nodeConfigLoopItemHelp =>
      'Jak se každá položka jmenuje v promptu, jako zástupný znak ve dvojitých složených závorkách. Pokud necháte prázdné, použije se item.';

  @override
  String get nodeConfigInputKeys => 'Vstupní klíče (oddělené čárkou)';

  @override
  String get nodeConfigInputKeysHelp =>
      'Klíče stavu, které tento uzel spotřebovává. Používají se pro zástupný text v promptu.';

  @override
  String get nodeConfigRepos => 'Repozitáře ke klonování';

  @override
  String get nodeConfigReposHelp =>
      'Repozitáře naklonované a indexované, když tento uzel spustí konverzaci. Výběr všech je naklonuje (výchozí).';

  @override
  String get nodeConfigRepoBranchHint => 'Větev (výchozí)';

  @override
  String get nodeConfigRepoBranchHelp =>
      'Větev, ze které se checkout odřízne. Nechte prázdné pro vlastní výchozí větev repozitáře — worktree stejně dostane vlastní větev, takže nic, co agent commitne, na tuto neskončí.';

  @override
  String nodeConfigReposDynamic(String entries) {
    return 'Zachované dynamické položky: $entries';
  }

  @override
  String get nodeConfigCreateConversation => 'Otevřít v ní konverzaci';

  @override
  String get nodeConfigCreateConversationHelp =>
      'Nechte vypnuté, když následuje několik uzlů agentů — každý otevře vlastní pojmenovaný stream. Zapněte, když následuje jeden uzel agenta, aby místnost neukazovala vedle něj nepojmenovanou konverzaci.';

  @override
  String get nodeConfigConversationTitle => 'Název konverzace';

  @override
  String get nodeConfigConversationTitleHelp =>
      'Dejte uzlu agenta po proudu stejný název a oba pracují v jednom streamu. Výchozí je popisek uzlu.';

  @override
  String get nodeConfigSpaceName => 'Název prostoru';

  @override
  String get nodeConfigSpaceNameHelp =>
      'Jak se jmenuje místnost, kterou tento uzel otevře. Podporuje stejné zástupné znaky stavu jako prompt. Nechte prázdné a použije se popisek uzlu.';

  @override
  String get nodeConfigSpaceNameHint => 'Kontrola pr_number';

  @override
  String get nodeConfigStreamTitle => 'Název konverzace';

  @override
  String get nodeConfigStreamTitleHelp =>
      'Pojmenovaný stream, ve kterém agent tohoto uzlu pracuje v místnosti. Podporuje stejné zástupné znaky stavu jako prompt. Nechte prázdné a tah skončí ve stálé konverzaci místnosti, kde se agenti prokládají.';

  @override
  String get nodeConfigConversationTitleHint => 'Analýza architektury';

  @override
  String get nodeConfigOutputKey => 'Výstupní klíč';

  @override
  String nodeConfigOutputKeyHelp(String reference) {
    return 'Další kroky ji čtou jako $reference.';
  }

  @override
  String get variableInsert => 'Vložit proměnnou';

  @override
  String get variableNoMatch => 'Žádná proměnná neodpovídá';

  @override
  String get variableSourceStep => 'Výstupy kroků';

  @override
  String get variableSourceInput => 'Vstupy běhu';

  @override
  String get variableSourceTrigger => 'Spouštěč';

  @override
  String get variableSourceRun => 'Každý běh';

  @override
  String get variableSourceLoop => 'Tato smyčka';

  @override
  String variableFromStep(String step) {
    return 'Zapsal krok $step';
  }

  @override
  String variableFromTrigger(String trigger) {
    return 'Odeslal spouštěč $trigger';
  }

  @override
  String get variableFromTriggerAny => 'Odeslal spouštěč';

  @override
  String variableFromInput(String input) {
    return 'Vstup běhu $input, vyplněný pro ruční spuštění';
  }

  @override
  String get variableFromRun => 'Nastaveno pro každý běh';

  @override
  String get variableFromLoop => 'Položka, se kterou smyčka právě pracuje';

  @override
  String get variableMayBeMissing =>
      'Ne každý běh ji má. Pokud chybí, čte se jako prázdná.';

  @override
  String get variableUnknown =>
      'Žádný krok před tímto ji neposkytuje. Čte se jako prázdná.';

  @override
  String get variableUnverified =>
      'Pro tento krok není uvedena. Čte se jako prázdná, pokud ji spouštěč neodešle.';

  @override
  String variableNotUpstream(String step) {
    return 'Krok $step ji zapisuje, ale neběží před tímto. Zapojte ten krok dříve v posloupnosti.';
  }

  @override
  String variableFieldWarning(String names) {
    return 'Zde není k dispozici: $names';
  }

  @override
  String get variableTypeText => 'Text';

  @override
  String get variableTypeNumber => 'Číslo';

  @override
  String get variableTypeBoolean => 'Pravda nebo nepravda';

  @override
  String get variableTypeList => 'Seznam';

  @override
  String get variableTypeObject => 'Objekt';

  @override
  String get nodeConfigPrompt => 'Šablona promptu';

  @override
  String get nodeConfigPromptHelp =>
      'Použijte zástupné znaky ve dvojitých složených závorkách a za běhu vytáhněte hodnoty ze stavu.';

  @override
  String get nodeConfigScript => 'Bash skript';

  @override
  String get nodeConfigScriptHelp =>
      'Běží přes bash -c v sandboxu operačního systému. GH_TOKEN a GITHUB_TOKEN obsahují token jen pro čtení k propojenému repozitáři. Zástupné znaky se před spuštěním vloží do uvozovek a nahradí.';

  @override
  String nodeConfigRouteKeyFrom(String source) {
    return 'Klíč trasy z $source';
  }

  @override
  String get conditionSectionTitle => 'Podmínka';

  @override
  String get conditionMode => 'Režim';

  @override
  String get conditionModeFilesAny => 'Soubor(y) existují — libovolný';

  @override
  String get conditionModeFilesAll => 'Soubory existují — všechny';

  @override
  String get conditionModeComparison => 'Porovnání';

  @override
  String get conditionModeSwitch => 'Přepínač';

  @override
  String get conditionFilePaths => 'Cesty k souborům';

  @override
  String get conditionFilePathsAnyHelp =>
      'Jedna cesta na řádek, relativně k základnímu adresáři. Trasa true, když existuje libovolná.';

  @override
  String get conditionFilePathsAllHelp =>
      'Jedna cesta na řádek, relativně k základnímu adresáři. Trasa true, jen když existují všechny.';

  @override
  String get conditionBaseKey => 'Klíč základního adresáře';

  @override
  String get conditionBaseKeyHelp =>
      'Klíč stavu s adresářem, vůči kterému se cesty řeší (výchozí repo_local_path).';

  @override
  String get conditionRecursive => 'Prohledávat podadresáře';

  @override
  String get conditionNegate => 'Obrátit: trasa true, když chybí';

  @override
  String get conditionLeft => 'Levá hodnota';

  @override
  String get conditionOperator => 'Operátor';

  @override
  String get conditionRight => 'Pravá hodnota';

  @override
  String get conditionSwitchKey => 'Přepnout podle klíče stavu';

  @override
  String get conditionCases => 'Případy (oddělené čárkou)';

  @override
  String get conditionCasesHelp =>
      'Klíče trasy k porovnání s hodnotou, v pořadí.';

  @override
  String get conditionDefaultCase => 'Výchozí případ';

  @override
  String get triggerManualHelp => 'Zobrazit na stránce běhů a spustit ručně.';

  @override
  String get triggerKindSchedule => 'Podle plánu';

  @override
  String get triggerScheduleExprLabel => 'Plán (cron nebo every:seconds)';

  @override
  String get triggerTimezoneLabel => 'Časové pásmo (volitelné)';

  @override
  String get triggerCatchUpLabel => 'Při zmeškaných bězích';

  @override
  String get triggerCatchUpRunOnce => 'Spustit jednou';

  @override
  String get triggerCatchUpSkip => 'Přeskočit';

  @override
  String get syncHealthTitle => 'Zdraví synchronizace';

  @override
  String get syncHealthNeverSynced => 'Nikdy nesynchronizováno';

  @override
  String get syncOutcomeOk => 'Synchronizováno';

  @override
  String get syncOutcomeFailed => 'Selhalo';

  @override
  String get syncOutcomeSkipped => 'Přeskočeno';

  @override
  String syncHealthFailedStreak(int count) {
    return '$count po sobě jdoucích selhání';
  }

  @override
  String get triggerWebhookHelp =>
      'Vygeneruje se podepsané URL webhooku. Externí systémy na něj POSTují a spustí tuto pipeline.';

  @override
  String get triggerWebhookPathLabel => 'Cesta webhooku';

  @override
  String get triggerMatchStatusLabel => 'Jen když stav je';

  @override
  String get triggerSummaryNone => 'Žádné spouštěče';

  @override
  String triggerEverySeconds(int seconds) {
    return 'Každých $seconds s';
  }

  @override
  String get triggerEventManual => 'Ruční spuštění';

  @override
  String get triggerEventSchedule => 'Plán';

  @override
  String get triggerEventPrStatusChanged => 'Změna stavu PR';

  @override
  String get triggerEventExternalPr => 'Otevřen externí PR';

  @override
  String get triggerEventPrPublished => 'PR zveřejněn';

  @override
  String get triggerEventPrMerged => 'PR sloučen';

  @override
  String get triggerEventRepoAdded => 'Přidán repozitář';

  @override
  String get triggerEventCodeGraphWatch => 'Změna souboru';

  @override
  String pipelineRunCauseChangedFiles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count změněných souborů',
      many: '$count změněných souborů',
      few: '$count změněné soubory',
      one: '1 změněný soubor',
    );
    return '$_temp0';
  }

  @override
  String pipelineRunCauseMorePaths(int count) {
    return '+$count dalších';
  }

  @override
  String get pipelineRunCauseRescan => 'Změněno na disku';

  @override
  String get pipelineRunCauseInitial => 'První index tohoto checkoutu';

  @override
  String get triggerEventMessageReceived => 'Přijata zpráva';

  @override
  String get triggerEventTicketCompleted => 'Ticket dokončen';

  @override
  String get triggerEventTicketFailed => 'Ticket selhal';

  @override
  String get triggerEventTicketCancelled => 'Ticket zrušen';

  @override
  String get triggerEventBudgetCrossed => 'Překročen práh rozpočtu';

  @override
  String get nodeLibrarySearchHint => 'Hledat uzly';

  @override
  String get nodeLibraryNoMatches => 'Žádné odpovídající uzly';

  @override
  String get nodeCategoryFlow => 'Tok a logika';

  @override
  String get nodeCategoryPr => 'Kontrola PR';

  @override
  String get nodeCategoryAgents => 'Agenti';

  @override
  String get nodeCategoryMessaging => 'Zprávy';

  @override
  String get nodeCategoryCode => 'Kód';

  @override
  String get triggerDisabledTag => 'vyp';

  @override
  String get pipelineInputTypeRepo => 'Repozitář';

  @override
  String get pipelineRunNoRepos =>
      'V tomto pracovním prostoru zatím nejsou žádné repozitáře.';

  @override
  String get ticketingProvider => 'Poskytovatel ticketingu';

  @override
  String get connectGitHubAndTicketing =>
      'Připojte hostitele kódu, aby Control Center mohl číst vaše pull requesty, issues a kontroly. Přihlašovací údaje drží server, nikoli tento stroj.';

  @override
  String get triggerEventTicketAssigned => 'Ticket přiřazen';

  @override
  String get triggerEventTicketCreated => 'Ticket vytvořen';

  @override
  String get triggerEventTicketStatusChanged => 'Stav ticketu se změnil';

  @override
  String get triggerEventMeetingRecordingStopped =>
      'Nahrávání schůzky zastaveno';

  @override
  String get triggerEventSkillUpdated => 'Dovednost aktualizována';

  @override
  String get triggerEventSpaceDeleted => 'Prostor smazán';

  @override
  String get triggerEventSpaceArchived => 'Prostor archivován';

  @override
  String get triggerEventSpaceProvisioningChanged =>
      'Příprava prostoru se změnila';

  @override
  String get triggerEventPrHeadChanged => 'Hlava PR se změnila';

  @override
  String get triggerEventEnvironmentStatusChanged => 'Stav prostředí se změnil';

  @override
  String get triggerEventEnvironmentReady => 'Prostředí připraveno';

  @override
  String get triggerEventEnvironmentDestroyed => 'Prostředí zrušeno';

  @override
  String get triggerEventEnvironmentProcessExited => 'Proces prostředí skončil';

  @override
  String get triggerExternalPrHelp =>
      'Pull request otevřený na hostiteli kódu, ne z Control Center.';

  @override
  String get triggerPrPublishedHelp =>
      'Pull request otevřený z Control Center nebo agentem.';

  @override
  String get triggerPrStatusChangedHelp =>
      'Sloučený, uzavřený, otevřený, znovu otevřený nebo schválený. Stav vyfiltrujete v inspectoru.';

  @override
  String get triggerPrMergedHelp =>
      'Jen když je pull request sloučen, ne uzavřen nebo znovu otevřen.';

  @override
  String get triggerRepoAddedHelp =>
      'K tomuto pracovnímu prostoru se připojí repozitář.';

  @override
  String get triggerCodeGraphWatchHelp =>
      'Soubor v připojeném repozitáři se změní na disku.';

  @override
  String get triggerMessageReceivedHelp => 'Do prostoru dorazí nová zpráva.';

  @override
  String get triggerTicketCreatedHelp =>
      'V tomto pracovním prostoru se vytvoří tiket.';

  @override
  String get triggerTicketStatusChangedHelp => 'Tiket se přesune mezi stavy.';

  @override
  String get triggerTicketCompletedHelp => 'Tiket úspěšně skončí.';

  @override
  String get triggerTicketFailedHelp =>
      'Běh agenta selhal a tiket je označen jako neúspěšný.';

  @override
  String get triggerTicketCancelledHelp =>
      'Tiket je zrušen a nebude pokračovat.';

  @override
  String get triggerBudgetCrossedHelp =>
      'Je překročen limit výdajů pracovního prostoru.';

  @override
  String get triggerTicketAssignedHelp =>
      'Tiket je přiřazen osobě, agentovi nebo týmu.';

  @override
  String get triggerMeetingRecordingStoppedHelp => 'Nahrávání schůzky skončí.';

  @override
  String get triggerSkillUpdatedHelp =>
      'Dovednost je nainstalována nebo aktualizována.';

  @override
  String get triggerSpaceDeletedHelp => 'Konverzační prostor je smazán.';

  @override
  String get triggerSpaceArchivedHelp => 'Konverzační prostor je archivován.';

  @override
  String get triggerSpaceProvisioningChangedHelp =>
      'Příprava worktree prostoru začíná, končí nebo selhává.';

  @override
  String get triggerPrHeadChangedHelp =>
      'Do otevřeného pull requestu přibyly nové commity.';

  @override
  String get triggerEnvironmentStatusChangedHelp =>
      'Prostředí prostoru přešlo do nového stavu.';

  @override
  String get triggerEnvironmentReadyHelp =>
      'Prostředí prostoru se spustilo a lze ho použít.';

  @override
  String get triggerEnvironmentDestroyedHelp =>
      'Prostředí prostoru je odstraněno.';

  @override
  String get triggerEnvironmentProcessExitedHelp =>
      'Proces spuštěný prostředím skončil.';

  @override
  String get navTickets => 'Tickety';

  @override
  String get ticketsTitle => 'Tickety';

  @override
  String get newTicket => 'Nový ticket';

  @override
  String get noTicketsYet => 'Zatím žádné tickety';

  @override
  String get addCollaborator => 'Přidat spolupracovníka';

  @override
  String get noCollaborators => 'Zatím žádní spolupracovníci';

  @override
  String get linkedPullRequests => 'Propojené pull requesty';

  @override
  String get noLinkedPullRequests => 'Zatím žádné propojené pull requesty';

  @override
  String get stopAgent => 'Zastavit agenta';

  @override
  String get ticketProperties => 'Vlastnosti';

  @override
  String get ticketTabIssue => 'Issue';

  @override
  String get ticketSelectPrompt => 'Vyberte ticket a zobrazte jeho detaily';

  @override
  String get unassigned => 'Nepřiřazeno';

  @override
  String get ticketStatusBacklog => 'Backlog';

  @override
  String get ticketStatusOpen => 'K udělání';

  @override
  String get ticketStatusInProgress => 'Probíhá';

  @override
  String get ticketStatusInReview => 'V kontrole';

  @override
  String get ticketStatusDone => 'Hotovo';

  @override
  String get ticketStatusBlocked => 'Blokováno';

  @override
  String get ticketStatusFailed => 'Selhalo';

  @override
  String get ticketStatusCancelled => 'Zrušeno';

  @override
  String get notificationTicketAssigned => 'Ticket přiřazen';

  @override
  String get notificationTicketStatusChanged => 'Stav ticketu změněn';

  @override
  String get priority => 'Priorita';

  @override
  String get status => 'Stav';

  @override
  String get assignee => 'Přiřazený';

  @override
  String get labels => 'Štítky';

  @override
  String get noLabelsYet => 'Zatím žádné štítky';

  @override
  String get clearLabels => 'Vymazat štítky';

  @override
  String get pipelineStepAgentActivity => 'Aktivita agenta';

  @override
  String get runStatusCompleted => 'Dokončeno';

  @override
  String get runStatusQueued => 'Ve frontě';

  @override
  String get ticketDescription => 'Popis';

  @override
  String get ticketPriorityNone => 'Žádná';

  @override
  String get ticketPriorityUrgent => 'Urgentní';

  @override
  String get ticketPriorityHigh => 'Vysoká';

  @override
  String get ticketPriorityMedium => 'Střední';

  @override
  String get ticketPriorityLow => 'Nízká';

  @override
  String get ticketViewList => 'Seznam';

  @override
  String get ticketViewBoard => 'Tabule';

  @override
  String get ticketTitlePlaceholder => 'Název issue';

  @override
  String get ticketDescriptionPlaceholder => 'Přidat popis…';

  @override
  String get createMore => 'Vytvořit další';

  @override
  String selectedCount(int count) {
    return '$count vybráno';
  }

  @override
  String get clearSelection => 'Zrušit výběr';

  @override
  String get bulkDeleteTitle => 'Smazat tickety';

  @override
  String bulkDeleteMessage(int count) {
    return 'Smazat $count vybraných ticketů? Tuto akci nelze vrátit zpět.';
  }

  @override
  String get assignTo => 'Přiřadit…';

  @override
  String get notificationsTitle => 'Oznámení';

  @override
  String get notificationsTooltip => 'Oznámení';

  @override
  String get notificationsEmpty => 'Máte všechno přečtené';

  @override
  String notificationsUnreadCount(int count) {
    return '$count nepřečtených';
  }

  @override
  String get notificationsMarkRead => 'Označit jako přečtené';

  @override
  String get notificationsMarkUnread => 'Označit jako nepřečtené';

  @override
  String get notificationsEntryActions => 'Akce oznámení';

  @override
  String get markAllRead => 'Označit vše jako přečtené';

  @override
  String get noWorkspace => 'Žádný pracovní prostor';

  @override
  String get selectWorkspace => 'Vyberte pracovní prostor';

  @override
  String get navMemory => 'Paměť';

  @override
  String get memoryTabFacts => 'Fakta';

  @override
  String get memoryTabPolicies => 'Politiky';

  @override
  String get memoryGraphShowFacts => 'Zobrazit fakta';

  @override
  String get memoryGraphHideFacts => 'Skrýt fakta';

  @override
  String get memoryGraphExpandAll => 'Rozbalit všechna fakta';

  @override
  String get memoryGraphCollapseAll => 'Sbalit všechna fakta';

  @override
  String get memoryTabGraph => 'Graf znalostí';

  @override
  String get memoryNoWorkspace =>
      'Vyberte pracovní prostor pro zobrazení jeho paměti.';

  @override
  String get searchArticles => 'Hledat články';

  @override
  String get filterAll => 'Vše';

  @override
  String get filterUnread => 'Nepřečtené';

  @override
  String get filterSaved => 'Uložené';

  @override
  String get saveArticle => 'Uložit článek';

  @override
  String get removeFromSaved => 'Odebrat z uložených';

  @override
  String get filterBySource => 'Filtrovat podle zdroje';

  @override
  String get viewAsList => 'Zobrazení seznamu';

  @override
  String get viewAsGrid => 'Zobrazení mřížky';

  @override
  String get noMatchingArticles => 'Žádné odpovídající články';

  @override
  String get noMatchingArticlesBody => 'Zkuste jiné hledání nebo filtr zdroje.';

  @override
  String get allCaughtUp => 'Máte všechno přečtené';

  @override
  String get allCaughtUpBody => 'Žádné nepřečtené články — zkuste to později.';

  @override
  String get openArticlesInAppDescription =>
      'Otevírat odkazy ve vestavěné čtečce místo výchozího prohlížeče.';

  @override
  String get blockAdsTrackersDescription =>
      'Odstraňovat reklamy, trackery a cookie bannery z článků otevřených ve čtečce.';

  @override
  String get agentQuestionHeader => 'Otázka pro vás';

  @override
  String get agentQuestionAnsweredLabel => 'Zodpovězeno';

  @override
  String get agentQuestionFreeformHint => 'Napište odpověď…';

  @override
  String agentQuestionProgress(int index, int count) {
    return 'Otázka $index z $count';
  }

  @override
  String get agentQuestionSkip => 'Přeskočit';

  @override
  String get agentQuestionSkippedLabel => 'Přeskočeno';

  @override
  String get agentQuestionTimedOutLabel => 'Čas vypršel';

  @override
  String get agentQuestionTimeLeft => 'Zbývající čas na odpověď';

  @override
  String get agentQuestionFreeformOptionHint => 'Popište to vlastními slovy…';

  @override
  String get reviewRequested => 'Vyžádána kontrola';

  @override
  String get noRepositoriesConfigured => 'Žádné nakonfigurované repozitáře';

  @override
  String openedAgo(String age) {
    return 'Otevřeno $age';
  }

  @override
  String prTimelineOpened(String author) {
    return '$author otevřel tento pull request';
  }

  @override
  String prTimelineOpenedWithCommits(String author, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count commity',
      many: '$count commity',
      few: '$count commity',
      one: '1 commitem',
    );
    return '$author otevřel tento pull request s $_temp0';
  }

  @override
  String prTimelineRequestedReview(String actor, String reviewers) {
    return '$actor požádal o kontrolu od $reviewers';
  }

  @override
  String prTimelineRemovedReviewRequest(String actor, String reviewers) {
    return '$actor odebral žádost o kontrolu pro $reviewers';
  }

  @override
  String prTimelineRequestedAndRemovedReview(
    String actor,
    String requested,
    String removed,
  ) {
    return '$actor požádal o kontrolu od $requested a odebral žádost o kontrolu pro $removed';
  }

  @override
  String prTimelineAddedLabels(String actor, String labels, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'štítky',
      one: 'štítek',
    );
    return '$actor přidal $_temp0 $labels';
  }

  @override
  String prTimelineRemovedLabels(String actor, String labels, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'štítky',
      one: 'štítek',
    );
    return '$actor odebral $_temp0 $labels';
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
      other: 'štítky',
      one: 'štítek',
    );
    String _temp1 = intl.Intl.pluralLogic(
      removedCount,
      locale: localeName,
      other: 'štítky',
      one: 'štítek',
    );
    return '$actor přidal $_temp0 $added a odebral $_temp1 $removed';
  }

  @override
  String prTimelineCommitted(String author) {
    return '$author commitnul';
  }

  @override
  String prTimelinePushedCommits(String author, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count commitů',
      many: '$count commitů',
      few: '$count commity',
      one: '1 commit',
    );
    return '$author odeslal $_temp0';
  }

  @override
  String prTimelineApproved(String author) {
    return '$author schválil tyto změny';
  }

  @override
  String prTimelineChangesRequested(String author) {
    return '$author vyžádal změny';
  }

  @override
  String prTimelineApprovedWithComments(String author, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count komentářů',
      many: '$count komentářů',
      few: '$count komentáře',
      one: '1 komentář',
    );
    return '$author schválil tyto změny a zanechal $_temp0';
  }

  @override
  String prTimelineChangesRequestedWithComments(String author, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count komentářů',
      many: '$count komentářů',
      few: '$count komentáře',
      one: '1 komentář',
    );
    return '$author vyžádal změny a zanechal $_temp0';
  }

  @override
  String prTimelineReviewedWithComments(String author, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count komentářů',
      many: '$count komentářů',
      few: '$count komentáře',
      one: '1 komentář',
    );
    return '$author zkontroloval a zanechal $_temp0';
  }

  @override
  String prTimelineReviewed(String author) {
    return '$author zkontroloval';
  }

  @override
  String get prTimelineSomeone => 'Někdo';

  @override
  String get prHiddenCommentAbuse =>
      'Tento komentář byl označen jako zneužití.';

  @override
  String get prHiddenCommentOffTopic =>
      'Tento komentář byl označen jako mimo téma.';

  @override
  String get prHiddenCommentOutdated =>
      'Tento komentář byl označen jako zastaralý.';

  @override
  String get prHiddenCommentResolved =>
      'Tento komentář byl označen jako vyřešený.';

  @override
  String get prHiddenCommentDuplicate =>
      'Tento komentář byl označen jako duplicitní.';

  @override
  String get prHiddenCommentSpam => 'Tento komentář byl označen jako spam.';

  @override
  String get prHiddenCommentLowQuality =>
      'Tento komentář byl označen jako nekvalitní.';

  @override
  String get prHiddenCommentOther => 'Tento komentář byl označen jako skrytý.';

  @override
  String get prHiddenCommentShow => 'Zobrazit komentář';

  @override
  String get prHiddenCommentHide => 'Skrýt komentář';

  @override
  String updatedAgo(String age) {
    return 'Aktualizováno $age';
  }

  @override
  String get checksPassing => 'Kontroly procházejí';

  @override
  String get checksRunning => 'Kontroly běží';

  @override
  String get needsYourReview => 'Potřebuje vaši kontrolu';

  @override
  String get checks => 'Kontroly';

  @override
  String get noReviewersAssigned => 'Žádní přiřazení recenzenti';

  @override
  String get noAssignees => 'Žádní přiřazení';

  @override
  String get loadingEllipsis => 'Načítání…';

  @override
  String get loadingChecks => 'Načítání kontrol…';

  @override
  String get noChecksYet => 'Zatím neběžely žádné kontroly';

  @override
  String get noChangesToReview => 'Žádné změny k recenzi';

  @override
  String prChecksCountFailed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count neúspěšných',
      many: '$count neúspěšných',
      few: '$count neúspěšné',
      one: '1 neúspěšná',
    );
    return '$_temp0';
  }

  @override
  String prChecksCountRunning(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count čekajících nebo probíhajících',
      many: '$count čekajících nebo probíhajících',
      few: '$count čekající nebo probíhající',
      one: '1 čekající nebo probíhající',
    );
    return '$_temp0';
  }

  @override
  String prChecksCountSkipped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count přeskočených',
      many: '$count přeskočených',
      few: '$count přeskočené',
      one: '1 přeskočená',
    );
    return '$_temp0';
  }

  @override
  String prChecksCountCancelled(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count zrušených',
      many: '$count zrušených',
      few: '$count zrušené',
      one: '1 zrušená',
    );
    return '$_temp0';
  }

  @override
  String prChecksCountNeutral(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count neutrálních',
      many: '$count neutrálních',
      few: '$count neutrální',
      one: '1 neutrální',
    );
    return '$_temp0';
  }

  @override
  String prChecksCountPassed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count úspěšných',
      many: '$count úspěšných',
      few: '$count úspěšné',
      one: '1 úspěšná',
    );
    return '$_temp0';
  }

  @override
  String get prChecksOpenActions => 'Otevřít všechny kontroly';

  @override
  String get prChecksFixWithAgent => 'Opravit vše pomocí agenta';

  @override
  String prChecksMoreFailed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dalších neúspěšných kontrol',
      many: '$count dalších neúspěšných kontrol',
      few: '$count další neúspěšné kontroly',
      one: '1 další neúspěšná kontrola',
    );
    return '$_temp0';
  }

  @override
  String get prCheckConclusionTimedOut => 'Vypršel časový limit';

  @override
  String get prCheckConclusionActionRequired => 'Vyžaduje akci';

  @override
  String get prCheckRerun => 'Znovu spustit';

  @override
  String prCheckRerunNamed(String name) {
    return 'Znovu spustit $name';
  }

  @override
  String prCheckRerunFailed(String name) {
    return 'Nepodařilo se znovu spustit $name';
  }

  @override
  String get prCheckRerunNotRerunnable =>
      'Tuto kontrolu odsud nelze znovu spustit. Jde to jen u neúspěšné nebo zrušené úlohy GitHub Actions z nejnovějšího commitu.';

  @override
  String get prCheckRerunForbidden =>
      'GitHub opětovné spuštění nepovolil. Potřebujete přístup k zápisu do repozitáře a GitHub App potřebuje přístup ke čtení a zápisu do Actions.';

  @override
  String get showMore => 'Zobrazit více';

  @override
  String get showLess => 'Zobrazit méně';

  @override
  String get backToPullRequests => 'Zpět na pull requesty';

  @override
  String get pullRequestNotFound => 'Pull request nenalezen';

  @override
  String get pullRequestNotFoundBody =>
      'Možná byl sloučen, zavřen nebo přesunut.';

  @override
  String get couldntLoadPullRequest =>
      'Tento pull request se nepodařilo načíst';

  @override
  String get showDetails => 'Zobrazit detaily';

  @override
  String get noDescriptionProvided => 'Nebyl uveden žádný popis.';

  @override
  String get factsHint => 'Fakta se tu objeví, jak se agenti učí.';

  @override
  String get noFactsMatch => 'Žádná fakta neodpovídají hledání';

  @override
  String get memoryLoadError => 'Paměť se nepodařilo načíst';

  @override
  String get sortRecent => 'Nedávné';

  @override
  String get sortConfidence => 'Jistota';

  @override
  String get confidenceTooltip =>
      'Jak si jsou agenti jistí, že je tento fakt pravdivý, od 0 do 100 %.';

  @override
  String get supersededTooltip => 'Tento fakt nahradil novější.';

  @override
  String get domain => 'Doména';

  @override
  String get fitToView => 'Přizpůsobit zobrazení';

  @override
  String get project => 'Projekt';

  @override
  String get newProject => 'Nový projekt';

  @override
  String get editProject => 'Upravit projekt';

  @override
  String get deleteProject => 'Smazat projekt';

  @override
  String get noProject => 'Žádný projekt';

  @override
  String get allTickets => 'Všechny tickety';

  @override
  String get projectNamePlaceholder => 'Název projektu';

  @override
  String get projectDescriptionPlaceholder => 'Popis (volitelné)';

  @override
  String get projectColorLabel => 'Barva';

  @override
  String get noProjectsYet => 'Zatím žádné projekty';

  @override
  String get projectTicketsEmpty =>
      'V tomto projektu zatím nejsou žádné tickety';

  @override
  String get createProject => 'Vytvořit projekt';

  @override
  String projectProgress(int done, int total) {
    return '$done z $total hotovo';
  }

  @override
  String deleteProjectConfirm(String name) {
    return 'Smazat „$name“? Tickety zůstanou a z projektu se odeberou.';
  }

  @override
  String get projectStatusActive => 'Aktivní';

  @override
  String get projectStatusCompleted => 'Dokončeno';

  @override
  String get projectStatusArchived => 'Archivováno';

  @override
  String get markProjectCompleted => 'Označit jako dokončené';

  @override
  String get markProjectActive => 'Označit jako aktivní';

  @override
  String get archiveProject => 'Archivovat';

  @override
  String get restoreProject => 'Obnovit';

  @override
  String get relations => 'Vztahy';

  @override
  String get relateTo => 'Propojit s';

  @override
  String get relationSubIssueOf => 'Podúkol…';

  @override
  String get relationParentOf => 'Nadřazený…';

  @override
  String get relationBlockedBy => 'Blokováno…';

  @override
  String get relationBlocking => 'Blokuje…';

  @override
  String get relationRelatedTo => 'Související s…';

  @override
  String get relationDuplicateOf => 'Duplicita…';

  @override
  String get relationGroupParent => 'Nadřazený';

  @override
  String get relationGroupSubIssues => 'Podúkoly';

  @override
  String get relationGroupBlockedBy => 'Blokováno';

  @override
  String get relationGroupBlocking => 'Blokuje';

  @override
  String get relationGroupRelated => 'Související';

  @override
  String get relationGroupDuplicateOf => 'Duplicita';

  @override
  String get relationGroupDuplicatedBy => 'Duplikováno';

  @override
  String get copyId => 'Kopírovat ID';

  @override
  String get ticketIdCopied => 'ID ticketu zkopírováno';

  @override
  String get searchTicketsHint => 'Hledat tickety…';

  @override
  String get noMatchingTickets => 'Žádné tickety neodpovídají';

  @override
  String get clearAll => 'Vymazat vše';

  @override
  String reviewSummary(int prs, int repos) {
    String _temp0 = intl.Intl.pluralLogic(
      prs,
      locale: localeName,
      other: '$prs PR čeká',
      many: '$prs PR čeká',
      few: '$prs PR čekají',
      one: '1 PR čeká',
    );
    String _temp1 = intl.Intl.pluralLogic(
      repos,
      locale: localeName,
      other: '$repos repozitáři',
      many: '$repos repozitáři',
      few: '$repos repozitáři',
      one: '1 repozitářem',
    );
    return '$_temp0 na vaši kontrolu napříč $_temp1';
  }

  @override
  String get manageWorkspacesSubtitle =>
      'Přejmenujte pracovní prostor a změňte jeho značku — vyberte jeden vlevo a upravte ho.';

  @override
  String workspaceReposMembers(int repos, int members) {
    String _temp0 = intl.Intl.pluralLogic(
      repos,
      locale: localeName,
      other: '$repos repozitářů',
      few: '$repos repozitáře',
      one: '1 repozitář',
      zero: 'Žádné repozitáře',
    );
    String _temp1 = intl.Intl.pluralLogic(
      members,
      locale: localeName,
      other: '$members členů',
      few: '$members členové',
      one: '1 člen',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String get workspaceFactMembers => 'Členové';

  @override
  String get identity => 'Identita';

  @override
  String get uploadImage => 'Nahrát obrázek';

  @override
  String get failedToSaveLogo =>
      'Obrázek loga se nepodařilo uložit. Ověřte, že aplikace může vybraný soubor číst.';

  @override
  String get workspaceLogoHint =>
      'PNG, JPG nebo GIF do 2 MB. Jinak použijeme iniciálu pracovního prostoru.';

  @override
  String get workspaceNameFieldHelp =>
      'Zobrazuje se v přepínači, drobečkové navigaci a na každé obrazovce.';

  @override
  String get dangerZone => 'Nebezpečná zóna';

  @override
  String get deleteThisWorkspace => 'Smazat tento pracovní prostor';

  @override
  String deleteWorkspaceLongDescription(String name) {
    return 'Trvale odstraní $name, jeho připojení k repozitářům, agenty a paměť. Tuto akci nelze vrátit zpět.';
  }

  @override
  String get discard => 'Zahodit';

  @override
  String discardChangesQuestion(String name) {
    return 'Zahodit neuložené změny v $name?';
  }

  @override
  String get workspaceUpdated => 'Pracovní prostor aktualizován';

  @override
  String get editTitle => 'Upravit název';

  @override
  String get editDescription => 'Upravit popis';

  @override
  String get addDescription => 'Přidat popis';

  @override
  String get prTitlePlaceholder => 'Název';

  @override
  String get prBodyPlaceholder => 'Napište popis';

  @override
  String get write => 'Psát';

  @override
  String get overview => 'Přehled';

  @override
  String get noFilesChanged => 'Žádné změněné soubory';

  @override
  String get diff => 'Diff';

  @override
  String get preview => 'Náhled';

  @override
  String get imageDiffModeTwoUp => 'Vedle sebe';

  @override
  String get imageDiffModeSwipe => 'Potáhnout';

  @override
  String get imageDiffModeDifference => 'Rozdíl';

  @override
  String imageDiffChangedPercent(String percent) {
    return 'Změněno $percent %';
  }

  @override
  String get imageDiffPictures => 'Obrázky';

  @override
  String get imageDiffSource => 'Zdroj';

  @override
  String get imageDiffDeleted => 'Odstraněno';

  @override
  String get imageDiffAdded => 'Přidáno';

  @override
  String imageDiffDimensions(int width, int height) {
    return 'Š: ${width}px | V: ${height}px';
  }

  @override
  String get outdated => 'Zastaralé';

  @override
  String get outdatedComments => 'Zastaralé komentáře';

  @override
  String outdatedCountLabel(int count) {
    return '$count zastaralých';
  }

  @override
  String get prTemplateLabel => 'Šablona';

  @override
  String get prTemplateDefault => 'Výchozí';

  @override
  String get addReviewers => 'Přidat recenzenty';

  @override
  String get reRequestReview => 'Znovu požádat o kontrolu';

  @override
  String reRequestReviewFor(String label) {
    return 'Znovu požádat o kontrolu od $label';
  }

  @override
  String get addAssignees => 'Přidat přiřazené';

  @override
  String get addLabels => 'Přidat štítky';

  @override
  String get searchLabels => 'Hledat štítky…';

  @override
  String get noMatchingLabels => 'Žádné odpovídající štítky';

  @override
  String removeLabel(String label) {
    return 'Odebrat $label';
  }

  @override
  String get searchUsers => 'Hledat lidi…';

  @override
  String get searchReviewers => 'Hledat lidi a týmy…';

  @override
  String get usersSectionLabel => 'Lidé';

  @override
  String get userStatusBusy => 'Zaneprázdněn';

  @override
  String get teamsSectionLabel => 'Týmy';

  @override
  String get suggestedReviewers => 'Navrhovaní recenzenti';

  @override
  String get noMatchingUsers => 'Žádní odpovídající lidé';

  @override
  String get noMatchingReviewers => 'Žádné shody';

  @override
  String get requiredByCodeOwners => 'Vyžadováno code owners';

  @override
  String get reviewRequestedWhenReady =>
      'Kontrola bude vyžádána po označení jako připraveno';

  @override
  String get codeOwnerOfFile => 'Jste code owner tohoto souboru';

  @override
  String get prFilterOwnedFilesOnly => 'Jen soubory, jejichž jsem code owner';

  @override
  String reviewedOnBehalfOf(String login) {
    return 'přes $login';
  }

  @override
  String get team => 'Tým';

  @override
  String get markdownBold => 'Tučné';

  @override
  String get markdownItalic => 'Kurzíva';

  @override
  String get markdownHeading => 'Nadpis';

  @override
  String get markdownBulletList => 'Odrážkový seznam';

  @override
  String get markdownChecklist => 'Checklist';

  @override
  String get markdownCode => 'Kód';

  @override
  String get markdownLink => 'Odkaz';

  @override
  String get markdownQuote => 'Citace';

  @override
  String get markdownTabIndentHint =>
      'Klávesa Tab zde odsazuje. Stiskněte Esc a poté Tab pro přechod na další ovládací prvek.';

  @override
  String get messageAuthorYou => 'Vy';

  @override
  String systemMessageLabel(String content) {
    return 'Systém: $content';
  }

  @override
  String retryUploadNamed(String name) {
    return 'Zopakovat nahrání souboru $name';
  }

  @override
  String selectItemNamed(String name) {
    return 'Vybrat $name';
  }

  @override
  String get linkPullRequest => 'Propojit pull request';

  @override
  String get addRelation => 'Přidat vazbu';

  @override
  String get playbackPosition => 'Pozice přehrávání';

  @override
  String get prNewChangesRefreshDiff => 'Nové změny — Obnovit diff';

  @override
  String get notificationsDeliverySchedule => 'Plán doručování';

  @override
  String get notificationsDeliveryScheduleSubtitle =>
      'Jak se méně naléhavá oznámení seskupují a doručují.';

  @override
  String get notificationsDeliveryRealtime => 'V reálném čase';

  @override
  String get notificationsDeliveryEvery2Hours => 'Každé 2 hodiny';

  @override
  String get notificationsDeliveryDailyDigest => 'Denní souhrn';

  @override
  String get notificationsQuietHours => 'Tiché hodiny';

  @override
  String notificationsQuietHoursOn(String start, String end) {
    return 'Méně naléhavá oznámení potlačena $start–$end.';
  }

  @override
  String get notificationsQuietHoursOff =>
      'Méně naléhavá oznámení se doručují kdykoli.';

  @override
  String get toolCalls => 'Volání nástrojů';

  @override
  String get markdownSupported => 'Markdown je podporován';

  @override
  String get markdownAttachImages => 'Klikněte pro přidání obrázků';

  @override
  String failedToUpdateTitle(String error) {
    return 'Název se nepodařilo aktualizovat: $error';
  }

  @override
  String failedToUpdateDescription(String error) {
    return 'Popis se nepodařilo aktualizovat: $error';
  }

  @override
  String failedToUpdateReviewers(String error) {
    return 'Recenzenty se nepodařilo aktualizovat: $error';
  }

  @override
  String failedToUpdateAssignees(String error) {
    return 'Přiřazené se nepodařilo aktualizovat: $error';
  }

  @override
  String failedToUpdateLabels(String error) {
    return 'Štítky se nepodařilo aktualizovat: $error';
  }

  @override
  String get discardChangesConfirm => 'Zahodit změny?';

  @override
  String get newPr => 'Nový PR';

  @override
  String get openPullRequest => 'Otevřít pull request';

  @override
  String get composePrSubtitle =>
      'Z větve, kterou jste odeslali — bez agentů a ticketů';

  @override
  String get createAsDraft => 'Vytvořit jako koncept';

  @override
  String get composePrPickBranches =>
      'Vyberte základní a porovnávanou větev pro náhled změn.';

  @override
  String get composePrNothingToCompare =>
      'Mezi těmito větvemi nejsou žádné změny.';

  @override
  String get repository => 'Repozitář';

  @override
  String get baseBranchLabel => 'Základ';

  @override
  String get compareBranchLabel => 'Porovnat';

  @override
  String get selectBranch => 'Vyberte větev';

  @override
  String get navMeetings => 'Schůzky';

  @override
  String get meetingsNoWorkspace =>
      'Vyberte pracovní prostor pro zobrazení schůzek.';

  @override
  String get meetingsEmpty => 'Zatím žádné schůzky';

  @override
  String get meetingsEmptyHint =>
      'Nahrajte první schůzku — zvuk zůstane na tomto zařízení a agent z něj udělá poznámky, rozhodnutí a akční položky.';

  @override
  String get meetingNotesHint =>
      'Pište rychlé poznámky — agent je po schůzce rozvede.';

  @override
  String get meetingSpeakerMe => 'Vy';

  @override
  String get meetingStatusRecording => 'Nahrávání';

  @override
  String get meetingStatusPaused => 'Pozastaveno';

  @override
  String get meetingStatusProcessing => 'Zpracování';

  @override
  String get meetingStatusDone => 'Hotovo';

  @override
  String get meetingStatusFailed => 'Selhalo';

  @override
  String get meetingsSubtitle =>
      'Zachyceno a přepsáno na tomto zařízení, pak shrnuto agentem.';

  @override
  String get meetingsRecordMeeting => 'Nahrát schůzku';

  @override
  String meetingsProcessingNow(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count se právě zpracovává',
      many: '$count se právě zpracovává',
      few: '$count se právě zpracovávají',
      one: '1 se právě zpracovává',
    );
    return '$_temp0';
  }

  @override
  String get meetingsLiveOpen => 'Otevřít nahrávání';

  @override
  String get meetingTemplateShort => 'Šablona';

  @override
  String get meetingsFilterAll => 'Vše';

  @override
  String get meetingsFilterDone => 'Hotovo';

  @override
  String get meetingsFilterProcessing => 'Zpracování';

  @override
  String get meetingsSearchHint => 'Filtrovat podle názvu, osoby, aplikace…';

  @override
  String get meetingsBucketToday => 'Dnes';

  @override
  String get meetingsBucketYesterday => 'Včera';

  @override
  String get meetingsBucketEarlierThisWeek => 'Dříve tento týden';

  @override
  String get meetingsBucketLastWeek => 'Minulý týden';

  @override
  String get meetingsBucketOlder => 'Starší';

  @override
  String meetingsDecisionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count rozhodnutí',
      many: '$count rozhodnutí',
      few: '$count rozhodnutí',
      one: '1 rozhodnutí',
    );
    return '$_temp0';
  }

  @override
  String meetingsActionItemsProgress(int done, int total) {
    return '$done / $total akčních položek';
  }

  @override
  String get meetingsTranscribing => 'přepis a shrnutí…';

  @override
  String get meetingsOpenAction => 'Otevřít';

  @override
  String get meetingsStopProcessing => 'Zastavit';

  @override
  String get meetingsStillTranscribing =>
      'Stále se přepisuje — shrnutí se objeví po dokončení.';

  @override
  String get meetingsNoMatch => 'Žádné schůzky neodpovídají';

  @override
  String get meetingsNoMatchHint => 'Zkuste jiný filtr nebo hledaný výraz.';

  @override
  String get meetingBackAllMeetings => 'Všechny schůzky';

  @override
  String get meetingReRunSummary => 'Znovu spustit shrnutí';

  @override
  String get meetingExport => 'Exportovat';

  @override
  String get meetingAugmentingBanner =>
      'Doplňování poznámek z přepisu — extrahování rozhodnutí a akčních položek…';

  @override
  String get meetingTabNotes => 'Poznámky';

  @override
  String get meetingTabTranscript => 'Přepis';

  @override
  String get meetingTabActionItems => 'Akční položky';

  @override
  String get meetingTabDecisions => 'Rozhodnutí';

  @override
  String get meetingNotesEnhancedToggle => 'Vylepšené';

  @override
  String get meetingNotesYoursToggle => 'Vaše poznámky';

  @override
  String get meetingEnhancedByAgent => 'Vylepšeno agentem · z přepisu';

  @override
  String get meetingEnhancedPending => 'Agent na tomto shrnutí ještě pracuje.';

  @override
  String get meetingNotesEmpty => 'Zatím žádné vylepšené poznámky.';

  @override
  String get meetingNotesSavedLocally => 'Uloženo lokálně';

  @override
  String get meetingNotesSaving => 'Ukládání…';

  @override
  String get meetingViewFullTranscript => 'Zobrazit celý přepis';

  @override
  String get meetingTranscriptSearchHint => 'Hledat v přepisu…';

  @override
  String get meetingSpeakerEveryone => 'Všichni';

  @override
  String get meetingSpeakerOthers => 'Ostatní';

  @override
  String get meetingTranscriptEmpty => 'Zatím žádný přepis.';

  @override
  String get meetingActionItemsEmpty =>
      'Žádné akční položky nebyly extrahovány.';

  @override
  String get meetingActionItemFrom => 'z této schůzky';

  @override
  String get meetingCreateTicket => 'Vytvořit ticket';

  @override
  String meetingTicketCreated(String key) {
    return 'Ticket $key vytvořen a odeslán.';
  }

  @override
  String get meetingTicketFailed => 'Ticket se nepodařilo vytvořit.';

  @override
  String get meetingDecisionsEmpty => 'Žádná rozhodnutí nejsou zaznamenána.';

  @override
  String get meetingEditTitle => 'Upravit název';

  @override
  String get meetingTitleLabel => 'Název';

  @override
  String get meetingAddActionItem => 'Přidat akční položku';

  @override
  String get meetingEditActionItem => 'Upravit akční položku';

  @override
  String get meetingDeleteActionItem => 'Smazat akční položku';

  @override
  String get meetingActionItemContentLabel => 'Akční položka';

  @override
  String get meetingActionItemContentHint => 'Co se má stát?';

  @override
  String get meetingActionItemOwnerLabel => 'Vlastník';

  @override
  String get meetingActionItemOwnerHint => 'Kdo je zodpovědný? (volitelné)';

  @override
  String get meetingAddDecision => 'Přidat rozhodnutí';

  @override
  String get meetingEditDecision => 'Upravit rozhodnutí';

  @override
  String get meetingDeleteDecision => 'Smazat rozhodnutí';

  @override
  String get meetingDecisionContentLabel => 'Rozhodnutí';

  @override
  String get meetingDecisionContentHint => 'Co bylo rozhodnuto?';

  @override
  String get meetingReRunStarted => 'Znovu se spouští shrnovač na přepisu…';

  @override
  String get meetingReRunNoTranscript => 'Zatím není žádný přepis ke shrnutí.';

  @override
  String get meetingNotesEmptyDescription =>
      'Vygenerujte je z přepisu, nebo si napište vlastní.';

  @override
  String get meetingNotesGenerate => 'Vygenerovat poznámky';

  @override
  String get meetingNotesWriteOwn => 'Napsat vlastní';

  @override
  String get meetingNothingTranscribed => 'Nic nebylo přepsáno.';

  @override
  String get meetingNothingTranscribedDescription =>
      'Není co shrnout, ale vlastní poznámky si vést můžete.';

  @override
  String get meetingOverviewSpeakers => 'Mluvčí';

  @override
  String get meetingOverviewSpeakersEmpty =>
      'Čas mluvení jednotlivých mluvčích se zobrazí, jakmile bude k dispozici přepis.';

  @override
  String meetingOverviewMoreSpeakers(int count) {
    return '+$count další';
  }

  @override
  String meetingOverviewSpeakerShare(
    String name,
    String share,
    String duration,
  ) {
    return '$name: $share času mluvení, $duration';
  }

  @override
  String get meetingOverviewActionItemsAllDone =>
      'Všechny akční položky jsou hotové.';

  @override
  String meetingOverviewViewAll(int count) {
    return 'Zobrazit vše ($count)';
  }

  @override
  String get meetingExportCopied =>
      'Poznámky zkopírovány do schránky jako Markdown.';

  @override
  String get meetingExportSaved => 'Schůzka exportována.';

  @override
  String meetingExportFailed(String error) {
    return 'Export selhal: $error';
  }

  @override
  String get meetingExportNothing => 'Zatím není co exportovat.';

  @override
  String get meetingPlaybackPlay => 'Přehrát';

  @override
  String get meetingPlaybackPause => 'Pozastavit';

  @override
  String get meetingPlaybackUnavailable =>
      'Přehrávání zvuku na tomto zařízení není k dispozici.';

  @override
  String get meetingDetectedTitle => 'Zjištěna schůzka';

  @override
  String meetingDetectedSubtitle(String label) {
    return 'Vypadá to, že probíhá „$label“. Nahrát?';
  }

  @override
  String get meetingDetectedSubtitleGeneric =>
      'Vypadá to, že probíhá schůzka. Nahrát?';

  @override
  String get meetingDetectedDismiss => 'Zavřít';

  @override
  String get meetingAutoStopTitle =>
      'Tato schůzka vypadá, že skončila. Zastavit nahrávání?';

  @override
  String get meetingAutoStopStop => 'Zastavit';

  @override
  String get meetingAutoStopKeep => 'Pokračovat v nahrávání';

  @override
  String get meetingAutoDetect => 'Automaticky zjišťovat schůzky';

  @override
  String get meetingAutoDetectDescription =>
      'Sledovat kalendář a konferenční aplikace a nabídnout nahrávání, když schůzka začne.';

  @override
  String get meetingsRecordingCrumb => 'Nahrávání…';

  @override
  String get meetingRecordTitleHint => 'Název schůzky';

  @override
  String get meetingRecordTappingLabel => 'Snímá se:';

  @override
  String get meetingRecordMic => 'Mikrofon';

  @override
  String get meetingRecordSystemAudio => 'Systémový zvuk';

  @override
  String get meetingRecordPause => 'Pozastavit';

  @override
  String get meetingRecordResume => 'Pokračovat';

  @override
  String get meetingRecordStop => 'Zastavit a shrnout';

  @override
  String get meetingRecordYourNotes => 'Vaše poznámky';

  @override
  String get meetingRecordNotesPlaceholder =>
      'Pište, zatímco posloucháte. Stačí pár útržků — po zastavení je agent rozvede podle přepisu.';

  @override
  String get meetingRecordLiveTranscript => 'Živý přepis';

  @override
  String get meetingRecordDecoding => 'dekódování na zařízení';

  @override
  String get meetingRecordListening =>
      'Poslouchám… řeč se tu objeví během vteřiny nebo dvou, označená Vy / Ostatní.';

  @override
  String get meetingRecordPausedHint =>
      'Pozastaveno — zvuk se ignoruje, dokud nebudete pokračovat.';

  @override
  String get meetingRecordNotActive => 'Žádné aktivní nahrávání.';

  @override
  String get meetingHudRecording => 'nahrávání';

  @override
  String get meetingHudPaused => 'pozastaveno';

  @override
  String get meetingHudOpen => 'Otevřít';

  @override
  String get meetingHudStop => 'Zastavit';

  @override
  String get meetingToolbarPopOut => 'Vysunout';

  @override
  String get meetingToolbarHoldToStop => 'Podržte pro zastavení nahrávání';

  @override
  String get meetingToolbarSemanticLabel => 'Lišta nahrávání schůzky';

  @override
  String get orchestrate => 'Orchestrace';

  @override
  String get messageFailed => 'Běh selhal';

  @override
  String get turnLimitReached =>
      'Zastaveno na limitu tahů — odpovězte a pokračujte';

  @override
  String get retried => 'Zopakováno';

  @override
  String replyingTo(String name) {
    return 'odpovídá $name';
  }

  @override
  String get transcriptThinking => 'Přemýšlí…';

  @override
  String transcriptThoughtFor(String duration) {
    return 'Přemýšlel $duration';
  }

  @override
  String get transcriptStatusMakingEdits => 'Provádění úprav…';

  @override
  String get transcriptStatusReadingFiles => 'Čtení souborů…';

  @override
  String get transcriptStatusSearching => 'Prohledávání kódu…';

  @override
  String get transcriptStatusRunningCommands => 'Spouštění příkazů…';

  @override
  String get transcriptStatusResponding => 'Odpovídání…';

  @override
  String transcriptStatusRunningTool(String tool) {
    return 'Spouštění $tool…';
  }

  @override
  String get transcriptInput => 'Vstup';

  @override
  String get transcriptOutput => 'Výstup';

  @override
  String get transcriptErrorLabel => 'Chyba';

  @override
  String get transcriptSandboxBlocked => 'Sandbox zablokoval akci';

  @override
  String transcriptShowFullOutput(int kb) {
    return 'Zobrazit celý výstup (+$kb KB)';
  }

  @override
  String transcriptShowAllLines(int count) {
    return 'Zobrazit všech $count řádků';
  }

  @override
  String transcriptShowingFirstLines(int count) {
    return 'Zobrazeno prvních $count řádků';
  }

  @override
  String get transcriptGrepNoMatches => 'Žádné shody';

  @override
  String transcriptGrepStats(int matches, int files) {
    String _temp0 = intl.Intl.pluralLogic(
      matches,
      locale: localeName,
      other: '$matches shod',
      many: '$matches shod',
      few: '$matches shody',
      one: '1 shoda',
    );
    String _temp1 = intl.Intl.pluralLogic(
      files,
      locale: localeName,
      other: '$files souborů',
      many: '$files souborů',
      few: '$files soubory',
      one: '1 soubor',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String meetingSpeakerPerson(int number) {
    return 'Osoba $number';
  }

  @override
  String get meetingRenameSpeakerTooltip => 'Přejmenovat řečníka';

  @override
  String get meetingRenameSpeakerTitle => 'Přejmenovat řečníka';

  @override
  String get meetingSpeakerNameLabel => 'Jméno';

  @override
  String get meetingSpeakerSuggestFromCalendar => 'Z pozvaných této schůzky';

  @override
  String get meetingRenameSpeakerApplyAll =>
      'Použít na všechny bloky tohoto řečníka';

  @override
  String get meetingRenameSpeakerScopeHint =>
      'Když je vypnuto, přejmenuje se jen vybraný řádek.';

  @override
  String get meetingLinkEvent => 'Propojit s událostí';

  @override
  String get meetingChangeEvent => 'Změnit událost';

  @override
  String get meetingLinkEventTitle => 'Propojit s událostí kalendáře';

  @override
  String get meetingLinkEventSearchHint => 'Hledat události';

  @override
  String get meetingLinkEventEmpty => 'Žádné blízké události kalendáře';

  @override
  String get meetingUnlinkEvent => 'Odebrat odkaz';

  @override
  String get calendarLinkExistingMeeting => 'Propojit s existující schůzkou';

  @override
  String get calendarLinkMeetingTitle => 'Propojit schůzku';

  @override
  String get calendarLinkMeetingSearchHint => 'Hledat schůzky';

  @override
  String get calendarLinkMeetingEmpty => 'Žádné schůzky k propojení';

  @override
  String get meetingRenameSpeakerFailed => 'Řečníka se nepodařilo přejmenovat';

  @override
  String get calendarLinkUpdateFailed =>
      'Odkaz kalendáře se nepodařilo aktualizovat';

  @override
  String get rename => 'Přejmenovat';

  @override
  String get notNow => 'Teď ne';

  @override
  String get meetingSaveVoiceProfileTitle => 'Uložit hlasový profil?';

  @override
  String meetingSaveVoiceProfileBody(String name) {
    return 'Rozpoznávat $name automaticky na budoucích schůzkách uložením hlasového otisku.';
  }

  @override
  String meetingVoiceProfileSaved(String name) {
    return 'Hlasový profil pro $name uložen';
  }

  @override
  String get meetingVoiceProfileSaveFailed =>
      'Hlasový profil se nepodařilo uložit';

  @override
  String get voiceProfilesSection => 'Hlasové profily';

  @override
  String get voiceProfilesDescription =>
      'Uložené hlasy se na budoucích schůzkách rozpoznají automaticky.';

  @override
  String get voiceProfilesEmpty =>
      'Zatím žádné uložené hlasy. Pojmenujte řečníka v přepisu schůzky a zvolte „Uložit hlasový profil“.';

  @override
  String voiceProfileSamples(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count vzorků',
      many: '$count vzorků',
      few: '$count vzorky',
      one: '1 vzorek',
    );
    return '$_temp0';
  }

  @override
  String get renameVoiceProfileTitle => 'Přejmenovat hlasový profil';

  @override
  String get deleteVoiceProfileTitle => 'Smazat hlasový profil?';

  @override
  String deleteVoiceProfileBody(String name) {
    return 'Přestat rozpoznávat $name? Uložený hlasový otisk se odebere. Jména už použitá v minulých schůzkách zůstanou.';
  }

  @override
  String get connectedLabel => 'Připojeno';

  @override
  String get ideTabGeneral => 'Obecné';

  @override
  String get ideTabExplorer => 'Průzkumník';

  @override
  String get ideTabSourceControl => 'Správa zdrojového kódu';

  @override
  String get generalSectionTodos => 'Úkoly';

  @override
  String get generalSectionGoals => 'Cíle';

  @override
  String get goalRunStatusActive => 'Aktivní';

  @override
  String get goalRunStatusPaused => 'Pozastaveno';

  @override
  String get goalRunStatusCompleted => 'Dokončeno';

  @override
  String get goalRunStatusFailed => 'Selhalo';

  @override
  String get goalRunStatusCancelled => 'Zrušeno';

  @override
  String get goalRunStatusBudgetExhausted => 'Rozpočet vyčerpán';

  @override
  String get goalRunPause => 'Pozastavit cíl';

  @override
  String get goalRunResume => 'Obnovit cíl';

  @override
  String goalRunResumeRaise(String cap) {
    return 'Obnovit · zvýšit strop na $cap';
  }

  @override
  String get goalRunStop => 'Zastavit cíl';

  @override
  String get generalSectionAgents => 'Agenti';

  @override
  String get generalSectionTerminals => 'Terminály';

  @override
  String get generalTodosEmpty => 'Zatím žádné úkoly';

  @override
  String agentsPanelStopChild(String title) {
    return 'Zastavit $title';
  }

  @override
  String get agentMessageKindQuestion => 'Otázka';

  @override
  String get agentMessageKindAnswer => 'Odpověď';

  @override
  String get agentMessageKindProgress => 'Průběh';

  @override
  String get agentMessageKindReport => 'Report';

  @override
  String agentMessageRowSemantics(String from, String to) {
    return 'Zpráva od $from pro $to';
  }

  @override
  String agentMessageOpenConversation(String title) {
    return 'Otevřít $title';
  }

  @override
  String get generalTerminalsEmpty => 'Žádné otevřené terminály';

  @override
  String get generalSectionBrowsers => 'Prohlížeče';

  @override
  String get generalSectionComputers => 'Počítače';

  @override
  String get generalBrowsersEmpty => 'Žádné otevřené prohlížeče';

  @override
  String get generalComputersEmpty => 'Žádné otevřené počítače';

  @override
  String get generalSectionPhones => 'Telefony';

  @override
  String get generalPhonesEmpty => 'Žádné otevřené telefony';

  @override
  String get pauseAgent => 'Pozastavit agenta';

  @override
  String get resumeAgent => 'Obnovit agenta';

  @override
  String get agentCannotPause =>
      'Tento agent nejde pozastavit — místo toho ho zastavte.';

  @override
  String get goalClear => 'Vymazat cíl';

  @override
  String get undoLabelGoalClear => 'vymazat cíl';

  @override
  String get todoStatusPending => 'Nezahájeno';

  @override
  String get todoStatusInProgress => 'Probíhá';

  @override
  String get todoStatusCompleted => 'Hotovo';

  @override
  String get reorderTodo => 'Změnit pořadí úkolu';

  @override
  String get focusTerminal => 'Zaměřit terminál';

  @override
  String get focusMachine => 'Zaměřit stroj';

  @override
  String get focusBrowser => 'Zaměřit prohlížeč';

  @override
  String get todoEditorTitle => 'Upravit úkoly';

  @override
  String get todoEditorHint =>
      'Jedna položka na řádek. Použijte - [ ] pro čekající, - [~] pro probíhající, - [x] pro hotové.';

  @override
  String get todoNeedsText => 'Za příkaz přidejte text';

  @override
  String get todoNotFound => 'Žádný odpovídající úkol';

  @override
  String get todoCleared => 'Seznam úkolů vymazán';

  @override
  String get todoNothingToCopy => 'Není co kopírovat';

  @override
  String todoAdded(String content) {
    return 'Přidáno „$content“';
  }

  @override
  String todoStarted(String content) {
    return 'Zahájeno „$content“';
  }

  @override
  String todoCompleted(String content) {
    return 'Dokončeno „$content“';
  }

  @override
  String todoRemoved(String content) {
    return 'Odebráno „$content“';
  }

  @override
  String todoCopied(int count) {
    return 'Zkopírováno $count položek';
  }

  @override
  String todoImported(int count) {
    return 'Importováno $count položek';
  }

  @override
  String todoUnknownSubcommand(String name) {
    return 'Neznámý příkaz úkolu „$name“';
  }

  @override
  String get terminal => 'Terminál';

  @override
  String get ideCloseTab => 'Zavřít kartu';

  @override
  String get ideReopenClosedTab => 'Znovu otevřít zavřenou kartu';

  @override
  String get ideSplitEditor => 'Rozdělit editor';

  @override
  String get ideSplitRight => 'Rozdělit vpravo';

  @override
  String get ideSplitDown => 'Rozdělit dolů';

  @override
  String get ideSplitLeft => 'Rozdělit vlevo';

  @override
  String get ideSplitUp => 'Rozdělit nahoru';

  @override
  String get ideCloseGroup => 'Zavřít skupinu';

  @override
  String get ideCloseOthers => 'Zavřít ostatní';

  @override
  String get ideCloseToRight => 'Zavřít vpravo';

  @override
  String get ideCloseSaved => 'Zavřít uložené';

  @override
  String get ideCloseAll => 'Zavřít vše';

  @override
  String get ideSplit => 'Rozdělit';

  @override
  String get ideToggleSidebar => 'Přepnout postranní panel';

  @override
  String get ideNewTab => 'Otevřít editor';

  @override
  String get ideNewTabMenu => 'Nová karta';

  @override
  String ideReviewCodeInRepo(String repo) {
    return 'Zkontrolovat kód ($repo)';
  }

  @override
  String get ideRevertConfirmTitle => 'Vrátit změny';

  @override
  String get ideRevertUntracked => 'Nesledované soubory nelze vrátit';

  @override
  String get ideRevertFailed =>
      'Soubory se nepodařilo vrátit. Worktree konverzace může být nedostupný.';

  @override
  String ideRevertSomeSkipped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count souborů',
      many: '$count souborů',
      few: '$count soubory',
      one: '1 soubor',
    );
    return '$_temp0 se nepodařilo vrátit (nesledované).';
  }

  @override
  String get ideSearchMatchCase => 'Rozlišovat velikost';

  @override
  String get ideSearchWholeWord => 'Celé slovo';

  @override
  String get ideSearchRegex => 'Regex';

  @override
  String get ideSearchFilters => 'Filtry hledání';

  @override
  String get ideSearchFilesToInclude => 'Soubory k zahrnutí';

  @override
  String get ideSearchFilesToExclude => 'Soubory k vyloučení';

  @override
  String get ideNoOpenTabs => 'Žádné otevřené karty — použijte + k otevření';

  @override
  String get ideBrowserAddressHint => 'Zadejte adresu nebo hledejte';

  @override
  String get ideSimpleWebBrowser => 'Jednoduchý webový prohlížeč';

  @override
  String get ideWebBrowser => 'Webový prohlížeč';

  @override
  String get ideBrowserEnterUrl =>
      'Zadejte URL do adresního řádku a začněte procházet';

  @override
  String get ideCodeServer => 'Editor';

  @override
  String ideUnsavedChangesTitle(String fileName) {
    return 'Uložit změny v $fileName?';
  }

  @override
  String get ideUnsavedChangesBody => 'Změny se ztratí, pokud je neuložíte.';

  @override
  String get ideDontSave => 'Neukládat';

  @override
  String get editorAutoSave => 'Automatické ukládání';

  @override
  String get editorAutoSaveDescription =>
      'Automaticky ukládat změny ve vestavěném editoru.';

  @override
  String get editorAutoSaveOff => 'Vypnuto';

  @override
  String get editorAutoSaveAfterDelay => 'Po prodlevě';

  @override
  String get editorAutoSaveOnFocusChange => 'Při změně fokusu';

  @override
  String get ideCodeServerUnavailable =>
      'Code-server na tomto serveru není k dispozici';

  @override
  String get ideCodeServerUnavailableHint =>
      'Nainstalujte code-server (coder/code-server) na hostitele serveru a editor znovu otevřete.';

  @override
  String get ideCodeServerInstalling => 'Příprava editoru…';

  @override
  String get ideCodeServerOpenInBrowser => 'Otevřít editor v prohlížeči';

  @override
  String get ideCodeServerError => 'Editor se nepodařilo otevřít';

  @override
  String get paneSuspendedCaption =>
      'Pozastaveno kvůli úspoře zdrojů — znovu se načte po zaměření';

  @override
  String get ideFolderLoadFailed => 'Tuto složku se nepodařilo načíst';

  @override
  String get ideFileSearchFailed => 'Soubory se nepodařilo vyhledat';

  @override
  String get ideSearchInFiles => 'Hledat v souborech';

  @override
  String get ideNoContentMatches => 'Žádné shody';

  @override
  String get ideSourceControlCreatePr => 'Vytvořit pull request';

  @override
  String get ideSourceControlNoChanges => 'Žádné změny';

  @override
  String get noReposInConversation =>
      'V této konverzaci nejsou žádné repozitáře';

  @override
  String get ideSourceControlNoSpace =>
      'Otevřete konverzaci a uvidíte její změny';

  @override
  String get ideFileLoading => 'Načítání…';

  @override
  String get ideFileBinary => 'Binární soubor';

  @override
  String get mcpApprovalMode => 'Schvalování nástrojů';

  @override
  String get mcpApprovalModeDescription =>
      'Které akce vlastních nástrojů Control Center, volané přes jeho koncový bod MCP nebo jeho agenty, běží bez ptaní. Čtení je vždy povoleno; vyšší úrovně se ptají. Servery uvnitř běhu se řídí zásadou akcí tohoto běhu.';

  @override
  String get mcpApprovalAlwaysAsk => 'Vždy se zeptat';

  @override
  String get mcpApprovalWrite => 'Automaticky schvalovat zápisy';

  @override
  String get mcpApprovalYolo => 'Automaticky schvalovat vše';

  @override
  String get mcpReconnect => 'Znovu připojit';

  @override
  String get mcpStatusConnected => 'Připojeno';

  @override
  String get mcpStatusConnecting => 'Připojování…';

  @override
  String get mcpStatusNeedsAuth => 'Vyžaduje autorizaci';

  @override
  String get mcpStatusFailed => 'Selhalo';

  @override
  String get mcpStatusCircuitOpen => 'Pozastaveno';

  @override
  String get mcpStatusDisabled => 'Vypnuto';

  @override
  String get providersAndModels => 'Poskytovatelé a modely';

  @override
  String get providersAndModelsDescription =>
      'Seznam všech poskytovatelů, které vestavěný agent může použít — nastavte API klíč nebo se přihlaste v prohlížeči, prohlédněte modely a ceny každého připojeného poskytovatele a určete, které poskytovatele tento pracovní prostor smí používat.';

  @override
  String get syncNow => 'Synchronizovat teď';

  @override
  String syncNowResult(int applied, int failed) {
    return 'Synchronizace dokončena — $applied použito, $failed selhalo';
  }

  @override
  String syncNowFailed(String error) {
    return 'Synchronizace selhala: $error';
  }

  @override
  String get denied => 'Zakázáno';

  @override
  String get allowed => 'Povoleno';

  @override
  String allowProviderSemantic(String provider) {
    return 'Povolit $provider';
  }

  @override
  String enabledViaEnv(String key) {
    return 'Zapnuto přes $key';
  }

  @override
  String costPerMillion(String input, String output) {
    return '$input / $output za 1M';
  }

  @override
  String contextTokens(String tokens) {
    return '$tokens kontextu';
  }

  @override
  String get subscriptionUsage => 'Využití předplatného';

  @override
  String get subscriptionUsageUnavailable => 'Nedostupné';

  @override
  String get subscriptionUsageExhausted => 'Kvóta vyčerpána';

  @override
  String get subscriptionUsageSignInRequired => 'Přihlaste se znovu';

  @override
  String get subscriptionUsageSignInExpired =>
      'Přihlášení vypršelo, obnoví se při dalším běhu';

  @override
  String subscriptionUsagePercentUsed(int percent) {
    return 'využito $percent %';
  }

  @override
  String resetsIn(String duration) {
    return 'Obnoví se za $duration';
  }

  @override
  String get feedbackHelpful => 'Bylo to užitečné';

  @override
  String get feedbackNotHelpful => 'Nebylo to užitečné';

  @override
  String get modeAgent => 'Agent';

  @override
  String get modePlan => 'Plán';

  @override
  String get modeReview => 'Kontrola';

  @override
  String get modeOrchestrate => 'Orchestrace';

  @override
  String get modeAgentDescription =>
      'Pracuje na úkolu přímo: čte, upravuje soubory a spouští příkazy.';

  @override
  String get modePlanDescription =>
      'Čte a navrhuje plán ke schválení. Dokud ho neschválíte, nic nemění.';

  @override
  String get modeReviewDescription =>
      'Prohlíží práci a hlásí nálezy. Nic nemění.';

  @override
  String get modeOrchestrateDescription =>
      'Deleguje práci podřízeným konverzacím a dohlíží na ně. Sám nemůže upravovat soubory ani spouštět příkazy.';

  @override
  String get editorTheme => 'Motiv editoru';

  @override
  String get editorThemeDescription =>
      'Importujte barevný motiv VS Code, aby vestavěný diff a editor odpovídaly vašemu IDE.';

  @override
  String get editorThemePasteHint =>
      'Vložte obsah JSON souboru barevného motivu VS Code';

  @override
  String get editorThemeImported => 'Motiv importován';

  @override
  String get editorThemeInvalid => 'To nevypadá jako platný motiv VS Code';

  @override
  String get importTheme => 'Importovat motiv';

  @override
  String get clearTheme => 'Vymazat motiv';

  @override
  String get openInDiffViewer => 'Otevřít v prohlížeči diffu';

  @override
  String get shellCommand => 'Příkaz';

  @override
  String get shellOutput => 'Výstup';

  @override
  String get revertToHere => 'Vrátit sem';

  @override
  String get revertConfirmBody =>
      'Skrýt zprávy po tomto bodu a vrátit změny souborů agenta k tomuto tahu? Tuto akci lze vrátit zpět.';

  @override
  String get revert => 'Vrátit';

  @override
  String get revertedToHere => 'Vráceno sem';

  @override
  String get nothingToRevert => 'Není co vrátit';

  @override
  String get undoRevert => 'Vrátit zpět vrácení';

  @override
  String get revertUndone => 'Vrácení zrušeno';

  @override
  String get systemBehavior => 'Chování systému';

  @override
  String get keepAwakeTitle => 'Nenechat počítač usnout, dokud agenti běží';

  @override
  String get keepAwakeOnSubtitle => 'Počítač neusne, dokud agent pracuje';

  @override
  String get keepAwakeOffSubtitle =>
      'Počítač může usnout i tehdy, když agent pracuje';

  @override
  String get spaces => 'Prostory';

  @override
  String get spacesHomeDescription =>
      'Vyberte prostor ze seznamu, nebo začněte nový.';

  @override
  String get noSpacesYet => 'Zatím žádné prostory';

  @override
  String get newSpace => 'Nový prostor';

  @override
  String get spaceName => 'Název prostoru';

  @override
  String get spaceReposHint => 'Repozitáře k zahrnutí';

  @override
  String get newSpaceFolder => 'Nová složka';

  @override
  String get folderName => 'Název složky';

  @override
  String get spaceFolderNone => 'Bez složky';

  @override
  String get spaceFolderField => 'Složka';

  @override
  String get renameSpaceFolder => 'Přejmenovat složku';

  @override
  String get deleteSpaceFolder => 'Smazat složku';

  @override
  String get moveSpaceToFolder => 'Přesunout prostor do složky';

  @override
  String get removeSpaceFromFolder => 'Odebrat prostor ze složky';

  @override
  String get spaceFolderActions => 'Akce složky';

  @override
  String get deleteFolderWithSpacesWarning =>
      'Trvalým smazáním prostorů se všem odstraní jejich zprávy a pracovní stromy. Tuto akci nelze vrátit zpět.';

  @override
  String get deleteSpacesInFolder => 'Trvale smazat prostory v této složce';

  @override
  String get deleteFolderAndSpaces => 'Smazat složku a prostory';

  @override
  String get keepSpacesInFolder => 'Jinak prostory zůstanou nezařazené.';

  @override
  String get noSpaceFoldersYet => 'Zatím žádné složky';

  @override
  String get spaceFolderPin => 'Připnout složku';

  @override
  String get spaceFolderUnpin => 'Odepnout složku';

  @override
  String get spaceFolderCustomize => 'Upravit…';

  @override
  String get spaceFolderCustomizeTitle => 'Upravit složku';

  @override
  String get spaceFolderIconKindIcon => 'Ikona';

  @override
  String get spaceFolderIconKindEmoji => 'Emoji';

  @override
  String get spaceFolderIconKindMonogram => 'Monogram';

  @override
  String get spaceFolderEmojiHint => 'Zadejte nebo vložte emoji';

  @override
  String get spaceFolderMonogramHint => 'Jedno až tři písmena';

  @override
  String get spaceFolderRemoveIcon => 'Odebrat ikonu';

  @override
  String get spaceFolderNoIconsMatch => 'Žádné ikony nenalezeny';

  @override
  String get spaceFolderColor => 'Barva';

  @override
  String get spaceFolderColorNeutral => 'Výchozí';

  @override
  String get spaceFolderColorRed => 'Červená';

  @override
  String get spaceFolderColorOrange => 'Oranžová';

  @override
  String get spaceFolderColorAmber => 'Jantarová';

  @override
  String get spaceFolderColorGreen => 'Zelená';

  @override
  String get spaceFolderColorTeal => 'Modrozelená';

  @override
  String get spaceFolderColorBlue => 'Modrá';

  @override
  String get spaceFolderColorPurple => 'Fialová';

  @override
  String get spaceFolderColorPink => 'Růžová';

  @override
  String get spaceFolderPinnedTooltip => 'Připnuto';

  @override
  String get spaceFolderSharedTooltip => 'Sdíleno';

  @override
  String spaceFolderShareTitle(String name) {
    return 'Sdílet „$name“';
  }

  @override
  String get spaceFolderShareSubtitle =>
      'Soukromé, dokud ji nesdílíte. Lidé, se kterými ji sdílíte, mohou otevřít prostory uvnitř, pokud jim to dovoluje přístup k repozitářům.';

  @override
  String get spaceFolderShareWorkspaceDesc =>
      'Všichni v tomto pracovním prostoru vidí tuto složku';

  @override
  String get spaceFolderShareAddPerson => 'Přidat osobu';

  @override
  String get spaceFolderShareRole => 'Role';

  @override
  String get sidebarMoveUp => 'Posunout nahoru';

  @override
  String get sidebarMoveDown => 'Posunout dolů';

  @override
  String get spaceSortTooltip => 'Řadit prostory';

  @override
  String get spaceSortSection => 'Řadit podle';

  @override
  String get spaceSortLastUserMessage => 'Poslední zpráva uživatele';

  @override
  String get spaceSortCreatedAt => 'Vytvořeno';

  @override
  String get spaceSortManual => 'Ručně';

  @override
  String get spaceFolderDenied => 'Tuto složku nemůžete změnit.';

  @override
  String get spaceFolderLocked =>
      'Vyjmout ji může jen ten, kdo může tuto složku upravovat nebo prostor sdílet.';

  @override
  String get spaceFolderNeedsShare =>
      'Přesunutím tohoto prostoru by se změnilo, kdo ho může číst. To může udělat jen ten, kdo prostor může sdílet.';

  @override
  String get spaceFolderActionFailed => 'Složku se nepodařilo aktualizovat.';

  @override
  String get ideSourceControl => 'Správa zdrojového kódu';

  @override
  String get stagedChanges => 'Zařazené změny';

  @override
  String get changes => 'Změny';

  @override
  String get stageFile => 'Zařadit';

  @override
  String get unstageFile => 'Odebrat ze stage';

  @override
  String get stageAll => 'Zařadit všechny změny';

  @override
  String get unstageAll => 'Odebrat vše ze stage';

  @override
  String get stageChangesToCommit => 'Zařadit změny k commitu';

  @override
  String get syncToPrHead => 'Stáhnout nejnovější commity PR';

  @override
  String get syncedToPrHead => 'Synchronizováno s nejnovějšími commity PR';

  @override
  String get syncPrHeadDirty =>
      'Před synchronizací commitněte nebo zahoďte změny';

  @override
  String get syncPrHeadFailed => 'Synchronizace s head PR se nezdařila';

  @override
  String get spaceLabel => 'Prostor';

  @override
  String get keybindingNewSpace => 'Nový prostor';

  @override
  String get jumpToLatest => 'Přejít na nejnovější';

  @override
  String get streaming => 'Streamování';

  @override
  String get newMessages => 'Nové';

  @override
  String get copyLink => 'Kopírovat odkaz';

  @override
  String get linkCopied => 'Odkaz zkopírován';

  @override
  String get agentResponding => 'Agent odpovídá';

  @override
  String get agentFinished => 'Agent dokončil';

  @override
  String get providerSignOut => 'Odhlásit se';

  @override
  String get providerWaitingForDeviceCode =>
      'Čeká se, až kód potvrdíte v prohlížeči…';

  @override
  String get providerDeviceCodeHint =>
      'Ověřte, že tento kód odpovídá tomu v prohlížeči, a schvalte.';

  @override
  String get providerPlanUsageLoading => 'Kontrola využití tarifu…';

  @override
  String get providerPlanUsageUnavailable => 'Tento tarif nevykázal využití.';

  @override
  String providerRemoveKeyConfirmTitle(String provider) {
    return 'Odebrat API klíč $provider?';
  }

  @override
  String providerRemoveKeyConfirmBody(String provider) {
    return 'Uložený klíč se smaže a už ho nelze zobrazit. Agenti používající modely $provider přestanou pracovat, dokud nevložíte nový.';
  }

  @override
  String providerRemoveConfirmTitle(String provider) {
    return 'Odebrat $provider?';
  }

  @override
  String providerRemoveConfirmBody(String provider) {
    return '$provider i jeho uložený klíč se smažou. Agenti připnutí na jeho modely přestanou pracovat.';
  }

  @override
  String get providerApiKeyHint => 'Vložte API klíč';

  @override
  String get providerApiKeyStoredHint => 'Vložte další API klíč a přidejte ho';

  @override
  String get providerAddAnotherAccount => 'Přidat další účet';

  @override
  String get providerActiveBadge => 'Aktivní';

  @override
  String get providerSignInExpired => 'Přihlášení vypršelo';

  @override
  String get providerOauthAccountFallback => 'Účet OAuth';

  @override
  String get providerApiKeyFallback => 'API klíč';

  @override
  String get providerRemoveCredentialConfirmTitle =>
      'Odebrat tyto přihlašovací údaje?';

  @override
  String get providerSignOutAccountConfirmTitle => 'Odhlásit se z tohoto účtu?';

  @override
  String providerCredentialRemoveConfirmBody(String provider) {
    return 'Agenti používající $provider přepnou na jeho ostatní klíče a účty. Když žádné nezůstanou, zastaví se, dokud jeden nepřidáte.';
  }

  @override
  String get providerBaseUrlHint => 'Základní URL (volitelné)';

  @override
  String get addProvider => 'Přidat poskytovatele';

  @override
  String get noCustomProviders => 'Zatím žádní vlastní poskytovatelé.';

  @override
  String get providerNameLabel => 'Název';

  @override
  String get apiTypeLabel => 'Typ API';

  @override
  String get providerBaseUrlLabel => 'Základní URL';

  @override
  String get providerApiKeyOptionalHint => 'API klíč (volitelné)';

  @override
  String get dialectOpenAiCompatible => 'Kompatibilní s OpenAI';

  @override
  String get dialectAnthropicCompatible => 'Kompatibilní s Anthropic';

  @override
  String get removeProviderTooltip => 'Odebrat poskytovatele';

  @override
  String get providerLogInWithBrowser => 'Přihlásit se prohlížečem';

  @override
  String providerLoginDialogTitle(String provider) {
    return 'Přihlásit se k $provider';
  }

  @override
  String providerLoginFailed(String error) {
    return 'Přihlášení selhalo: $error';
  }

  @override
  String get providerWaitingForBrowser => 'Čeká se na autorizaci v prohlížeči…';

  @override
  String get providerPasteCodeHint => 'Nebo vložte kód z prohlížeče';

  @override
  String get providerCompleteLogin => 'Dokončit';

  @override
  String get providerConnectedApiKey => 'Připojeno přes API klíč';

  @override
  String get providerConnectedOauth => 'Připojeno';

  @override
  String providerConnectedAccount(String account) {
    return 'Připojeno · $account';
  }

  @override
  String get providerLocalReady => 'Místní · připraveno';

  @override
  String get providerNotConnected => 'Nepřipojeno';

  @override
  String get preparingWorkspace => 'Příprava pracovního prostoru…';

  @override
  String provisioningRunningTasks(String repo) {
    return 'Spouštění úloh pracovního stromu pro $repo…';
  }

  @override
  String provisioningCloningRepo(String repo) {
    return 'Klonování $repo…';
  }

  @override
  String provisioningCheckingOutPr(String repo) {
    return 'Checkout pull requestu v $repo…';
  }

  @override
  String provisioningSettingUpAgent(String agent) {
    return 'Nastavení agenta $agent…';
  }

  @override
  String get workspacePrepFailed => 'Nastavení pracovního prostoru selhalo';

  @override
  String get workspacePrepStopped => 'Nastavení pracovního prostoru zastaveno';

  @override
  String get stopWorkspacePrep => 'Zastavit přípravu';

  @override
  String get stopWorkspacePrepTooltip =>
      'Zastavit přípravu tohoto pracovního prostoru';

  @override
  String get stopWorkspacePrepConfirm =>
      'Zastavit přípravu tohoto pracovního prostoru? Probíhající klon se zahodí — odsud ho můžete spustit znovu.';

  @override
  String messageWillSendWhenReady(int count) {
    return '$count zpráva(y) se odešle, až bude připraveno';
  }

  @override
  String get membersNav => 'Členové';

  @override
  String get membersSettingsDescription =>
      'Lidé s přístupem k tomuto pracovnímu prostoru: seznam, pozvánky a auditní stopa';

  @override
  String get memberRosterLabel => 'Seznam členů';

  @override
  String get memberRepoAccessAction => 'Přístup k repům';

  @override
  String memberRepoAccessTitle(String name) {
    return 'Přístup k repům pro $name';
  }

  @override
  String get roleOwner => 'Vlastník';

  @override
  String get roleAdmin => 'Admin';

  @override
  String get roleMember => 'Člen';

  @override
  String get roleViewer => 'Prohlížeč';

  @override
  String get roleGuest => 'Host';

  @override
  String get removeMemberTitle => 'Odebrat člena';

  @override
  String removeMemberConfirm(String name) {
    return 'Odebrat $name z tohoto pracovního prostoru? Okamžitě ztratí přístup.';
  }

  @override
  String removeMemberDocumentsNotice(int count, String name) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$name je jediným vlastníkem $count dokumentů. Vyberte, kdo je převezme.',
      many:
          '$name je jediným vlastníkem $count dokumentů. Vyberte, kdo je převezme.',
      few:
          '$name je jediným vlastníkem $count dokumenty. Vyberte, kdo je převezme.',
      one:
          '$name je jediným vlastníkem jednoho dokumentu. Vyberte, kdo ho převezme.',
    );
    return '$_temp0';
  }

  @override
  String get removeMemberNewOwnerLabel => 'Nový vlastník';

  @override
  String get removeMemberCheckFailed =>
      'Nepodařilo se zjistit, co tento člen vlastní.';

  @override
  String get transferOwnershipAction => 'Přenést vlastnictví';

  @override
  String get transferOwnershipTitle => 'Přenést vlastnictví';

  @override
  String transferOwnershipConfirm(String name) {
    return 'Udělat z $name vlastníka tohoto pracovního prostoru? Stanete se adminem. Jen vlastník může pracovní prostor smazat nebo změnit roli jiného admina.';
  }

  @override
  String get transferOwnershipCta => 'Přenést';

  @override
  String get auditTrailLabel => 'Auditní stopa autorizací';

  @override
  String get auditTrailDescription =>
      'Každé povolení a odmítnutí, zřetězené hashem, aby šlo odhalit upravený nebo smazaný záznam.';

  @override
  String get auditVerifyChain => 'Ověřit řetěz';

  @override
  String auditChainIntact(int count) {
    return 'Řetěz v pořádku — ověřeno $count záznamů';
  }

  @override
  String auditChainBroken(int seq, String reason) {
    return 'Řetěz přerušen u záznamu $seq: $reason';
  }

  @override
  String get auditEmpty => 'Zatím nejsou zaznamenána žádná rozhodnutí.';

  @override
  String get auditDenied => 'Zakázáno';

  @override
  String get auditAllowed => 'Povoleno';

  @override
  String auditOnBehalfOf(String user) {
    return 'za $user';
  }

  @override
  String get policyTemplatesLabel => 'Šablony politik';

  @override
  String get policyTemplatesDescription =>
      'Použijte výchozí postoj, nebo ho přesuňte mezi pracovními prostory.';

  @override
  String get policyTemplateStrict => 'Přísná';

  @override
  String get policyTemplateBalanced => 'Vyvážená';

  @override
  String get policyTemplatePermissive => 'Permisivní';

  @override
  String get policyTemplateApply => 'Použít';

  @override
  String policyTemplateApplied(int count) {
    return 'Použito $count pravidel';
  }

  @override
  String get policyExport => 'Kopírovat politiku';

  @override
  String get policyExported => 'Politika zkopírována do schránky';

  @override
  String get policyImport => 'Vložit politiku';

  @override
  String policyImported(int count) {
    return 'Importováno $count pravidel';
  }

  @override
  String get approveAndRemember => 'Schválit na 8 hodin';

  @override
  String get approveAndRememberTooltip =>
      'Schválí tuto akci a 8 hodin se na podobné v tomto prostoru nebude ptát. Vyprší samo.';

  @override
  String get unknownUserLabel => 'Neznámý uživatel';

  @override
  String get inviteMember => 'Pozvat člena';

  @override
  String get inviteRepoAccessHeader => 'Přístup k repozitářům';

  @override
  String get inviteRepoAccessExplainer =>
      'Pozvanému se sdílejí jen zaškrtnuté repozitáře, na zvolené úrovni. Vše ostatní zůstane skryté.';

  @override
  String get grantLevelRead => 'Čtení';

  @override
  String get grantLevelReview => 'Kontrola';

  @override
  String get grantLevelWrite => 'Zápis';

  @override
  String get inviteExpiryLabel => 'Vyprší za';

  @override
  String get expiryOneDay => '1 den';

  @override
  String get expirySevenDays => '7 dní';

  @override
  String get expiryThirtyDays => '30 dní';

  @override
  String get createInviteAction => 'Vytvořit pozvánku';

  @override
  String get inviteOneTimeCodeLabel => 'Jednorázový kód';

  @override
  String get inviteCodeShownOnce =>
      'Tento kód se zobrazí jen jednou — zkopírujte ho teď.';

  @override
  String get inviteLinkLabel => 'Odkaz pozvánky';

  @override
  String get inviteRedeemHint =>
      'Sdílejte kód s pozvaným; uplatní ho vůči URL vašeho serveru.';

  @override
  String get inviteScanQr => 'Nebo naskenujte k uplatnění';

  @override
  String get inviteLoopbackWarningTitle => 'Pozvánka míří na místní adresu';

  @override
  String get inviteLoopbackWarningBody =>
      'Spolupracovníci na jiných strojích tento server nedosáhnou. Spusťte tunel (Nastavení → Integrace → Sdílet tento server) nebo se navažte na síť, aby se uživatelé mimo hostitele mohli připojit.';

  @override
  String get inviteStatusOpen => 'Otevřená';

  @override
  String get inviteStatusUsed => 'Použitá';

  @override
  String get inviteStatusRevoked => 'Odvolaná';

  @override
  String get inviteStatusExpired => 'Vypršela';

  @override
  String inviteCreatedTime(String time) {
    return 'Vytvořeno $time';
  }

  @override
  String inviteExpiresOn(String date) {
    return 'vyprší $date';
  }

  @override
  String get noActivityYet => 'Zatím žádná aktivita';

  @override
  String get couldNotLoadMembers => 'Členy se nepodařilo načíst';

  @override
  String get couldNotLoadInvites => 'Pozvánky se nepodařilo načíst';

  @override
  String get couldNotLoadActivity => 'Aktivitu se nepodařilo načíst';

  @override
  String get yourDevices => 'Vaše zařízení';

  @override
  String get yourDevicesDescription =>
      'Klienti spárovaní s vaším účtem na tomto serveru.';

  @override
  String get noOwnDevices =>
      'K vašemu účtu zatím nejsou spárována žádná zařízení';

  @override
  String get renameDeviceTitle => 'Přejmenovat zařízení';

  @override
  String get revokeDeviceTitle => 'Odvolat zařízení';

  @override
  String revokeDeviceConfirm(String label) {
    return 'Odvolat $label? Okamžitě se odpojí a tento server už nedosáhne.';
  }

  @override
  String devicePairedTime(String time) {
    return 'Spárováno $time';
  }

  @override
  String deviceLastSeenTime(String time) {
    return 'Naposledy viděno $time';
  }

  @override
  String get deviceNeverSeen => 'Nikdy nepřipojeno';

  @override
  String get deviceAwaitingApproval => 'Čeká na schválení';

  @override
  String get profileSectionLabel => 'Profil';

  @override
  String get displayNameLabel => 'Zobrazované jméno';

  @override
  String get emailLabel => 'E-mail';

  @override
  String get gitAuthorNameLabel => 'Jméno autora Git';

  @override
  String get gitAuthorEmailLabel => 'E-mail autora Git';

  @override
  String get profileSaved => 'Profil uložen';

  @override
  String get presenceOnline => 'Online';

  @override
  String get presenceIdle => 'Nečinný';

  @override
  String get presenceTyping => 'Píše…';

  @override
  String presenceNameStatus(String name, String status) {
    return '$name — $status';
  }

  @override
  String get presenceRailLabel => 'Kdo je online';

  @override
  String presencePlusCount(int count) {
    return '+$count';
  }

  @override
  String get dndTooltipOn => 'Zapnout nerušit';

  @override
  String get dndTooltipOff => 'Vypnout nerušit';

  @override
  String get startPresenting => 'Začít prezentovat';

  @override
  String get stopPresenting => 'Ukončit prezentaci';

  @override
  String spotlightPresentingBanner(String name) {
    return '$name prezentuje';
  }

  @override
  String get spotlightLeave => 'Opustit';

  @override
  String typingIndicator(String name) {
    return '$name píše…';
  }

  @override
  String get ideTabNotes => 'Poznámky';

  @override
  String get ideSidebarAllViews => 'Všechna zobrazení';

  @override
  String ideSidebarAllViewsHidden(int count) {
    return 'Všechna zobrazení ($count skrytých)';
  }

  @override
  String get ideSidebarPinView => 'Připnout na postranní panel';

  @override
  String get ideSidebarUnpinView => 'Odepnout z postranního panelu';

  @override
  String get notesEmptyHint =>
      'Přidejte poznámku pro kohokoli, kdo tuto konverzaci převezme…';

  @override
  String get notesEditTooltip => 'Upravit poznámku';

  @override
  String notesUpdatedBy(String name, String time) {
    return 'Aktualizoval $name · $time';
  }

  @override
  String notesEditingHint(String name) {
    return '$name upravuje';
  }

  @override
  String get notesSaveFailed => 'Poznámku se nepodařilo uložit';

  @override
  String get reactionAddTooltip => 'Přidat reakci';

  @override
  String reactionToggleTooltip(String emoji) {
    return 'Reagovat $emoji';
  }

  @override
  String get reactionThumbsUp => 'Palec nahoru';

  @override
  String get reactionThumbsDown => 'Palec dolů';

  @override
  String get reactionLaugh => 'Smích';

  @override
  String get reactionHooray => 'Hurá';

  @override
  String get reactionConfused => 'Zmatek';

  @override
  String get reactionHeart => 'Srdce';

  @override
  String get reactionRocket => 'Raketa';

  @override
  String get reactionEyes => 'Oči';

  @override
  String get commentReact => 'Reagovat';

  @override
  String get commentResolveThread => 'Vyřešit vlákno';

  @override
  String get commentReopenThread => 'Znovu otevřít vlákno';

  @override
  String get commentCopyLink => 'Kopírovat odkaz na komentář';

  @override
  String get commentCopyMarkdown => 'Kopírovat jako Markdown';

  @override
  String get commentCopyThreadMarkdown => 'Kopírovat vlákno jako Markdown';

  @override
  String get commentCopyPrompt => 'Kopírovat jako výzvu';

  @override
  String get commentCopyThreadPrompt => 'Kopírovat vlákno jako výzvu';

  @override
  String get commentSendToAgent => 'Poslat agentovi';

  @override
  String get commentDelete => 'Smazat komentář';

  @override
  String get commentEdit => 'Upravit komentář';

  @override
  String get commentActions => 'Akce komentáře';

  @override
  String get commentDeleteTitle => 'Smazat tento komentář?';

  @override
  String get commentDeleteBody => 'Odstraní se z pull requestu.';

  @override
  String get commentSentToAgent => 'Odesláno agentovi';

  @override
  String get commentSendFailed => 'Komentář se nepodařilo poslat agentovi';

  @override
  String get commentDeleteFailed => 'Komentář se nepodařilo smazat';

  @override
  String get autonomyDialLabel => 'Autonomie';

  @override
  String get autonomyProposeOnly => 'Jen navrhovat';

  @override
  String get autonomyActWithApproval => 'Jednat se schválením';

  @override
  String get autonomyActFreely => 'Jednat volně';

  @override
  String get autonomyDefaultOption => 'Výchozí';

  @override
  String get checkerLabel => 'Kontrolor';

  @override
  String get checkerNone => 'Žádný';

  @override
  String get checkerCaption =>
      'Kontrolor kontroluje dokončené běhy ostatních agentů.';

  @override
  String get takeoverTooltip => 'Převzít worktree';

  @override
  String get takeoverBannerSelf => 'Převzali jste worktree této konverzace';

  @override
  String takeoverBannerOther(String name) {
    return '$name převzal worktree této konverzace';
  }

  @override
  String get handBackButton => 'Vrátit';

  @override
  String get handBackDialogTitle => 'Vrátit worktree';

  @override
  String get handBackDialogNoteHint => 'Volitelná poznámka pro agenta…';

  @override
  String takeoverFailed(String message) {
    return 'Převzetí se nezdařilo: $message';
  }

  @override
  String handBackFailed(String message) {
    return 'Vrácení se nezdařilo: $message';
  }

  @override
  String get planReject => 'Odmítnout';

  @override
  String get recentLabel => 'Nedávné';

  @override
  String get cheatSheetTitle => 'Klávesové zkratky';

  @override
  String get cheatSheetGlobal => 'Globální';

  @override
  String get cheatSheetThisScreen => 'Tato obrazovka';

  @override
  String get cheatSheetReservedInBrowser => 'Vyhrazeno prohlížečem';

  @override
  String get keybindingCheatSheet => 'Klávesové zkratky';

  @override
  String get keybindingUndo => 'Zpět';

  @override
  String get keybindingRedo => 'Znovu';

  @override
  String get undone => 'Vráceno';

  @override
  String get redone => 'Znovu provedeno';

  @override
  String get undoFailed => 'Vrácení se nezdařilo';

  @override
  String get undoLabelTicketEdit => 'úprava ticketu';

  @override
  String get undoLabelMessageEdit => 'úprava zprávy';

  @override
  String get undoLabelTodoStatus => 'stav úkolu';

  @override
  String get inboxTitle => 'Doručená pošta';

  @override
  String get inboxReview => 'Kontrola';

  @override
  String get inboxOpen => 'Otevřít';

  @override
  String get inboxAllCaughtUp => 'Máte všechno přečtené';

  @override
  String get inboxGitHubDownTitle => 'GitHub může být mimo provoz';

  @override
  String inboxGitHubDownBody(String status) {
    return 'GitHub hlásí $status, takže pull requesty v tomto seznamu můžou chybět, i když ve skutečnosti hotové nejsou.';
  }

  @override
  String get inboxGitHubIdentityTitle =>
      'Váš účet GitHub se nepodařilo potvrdit';

  @override
  String get inboxGitHubIdentityBody =>
      'Doručená pošta se řadí podle toho, kdo jste na GitHub. Dokud se to nenačte, zůstane prázdná, i když na vás pull requesty čekají.';

  @override
  String get inboxSeverityBlocking => 'Blokováno';

  @override
  String get inboxSeverityWaiting => 'Čeká';

  @override
  String get inboxSeverityInfo => 'Info';

  @override
  String get inboxSyncFailed => 'Synchronizace selhala';

  @override
  String get inboxNeedsYourAttention => 'Vyžaduje vaši pozornost';

  @override
  String get inboxSectionNeedsYourReview => 'Potřebuje vaši kontrolu';

  @override
  String get inboxSectionReturnedToYou => 'Vráceno vám';

  @override
  String get inboxSectionApproved => 'Schváleno';

  @override
  String get inboxSectionDrafts => 'Koncepty';

  @override
  String get inboxSectionWaitingForReviewers => 'Čeká na recenzenty';

  @override
  String get inboxSectionMergingAndMerged => 'Slučuje se a nedávno sloučené';

  @override
  String get inboxSectionWaitingForAuthor => 'Čeká na autora';

  @override
  String get inboxColumnTitle => 'Název';

  @override
  String get inboxColumnChanges => 'Změny';

  @override
  String get inboxColumnUpdated => 'Aktualizováno';

  @override
  String get inboxReviewApproved => 'Schváleno';

  @override
  String get inboxReviewChangesRequested => 'Vyžádány změny';

  @override
  String get inboxHeroSubtitle =>
      'Každý pull request, který se vás týká, seřazený podle toho, co má následovat.';

  @override
  String inboxHeroNeedsReview(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pull requestů potřebuje vaši kontrolu',
      many: '$count pull requestů potřebuje vaši kontrolu',
      few: '$count pull requesty potřebují vaši kontrolu',
      one: '1 pull request potřebuje vaši kontrolu',
    );
    return '$_temp0';
  }

  @override
  String inboxHeroReturnedToYou(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count vráceno vám',
      many: '$count vráceno vám',
      few: '$count vráceny vám',
      one: '1 vrácen vám',
    );
    return '$_temp0';
  }

  @override
  String get optimisticChangeReverted =>
      'Tato změna se neuložila a byla vrácena';

  @override
  String get offlinePendingLabel => 'čeká';

  @override
  String get offlineSyncingLabel => 'synchronizace';

  @override
  String get copyLinkLabel => 'Kopírovat odkaz na tuto stránku';

  @override
  String get agentsSectionLabel => 'Agenti';

  @override
  String get fleetWorkersTitle => 'Workeři';

  @override
  String get fleetWorkersSubtitle => 'Stroje dostupné ke spouštění úloh';

  @override
  String get fleetJobsTitle => 'Úlohy';

  @override
  String get fleetJobsSubtitle => 'Práce rozdělená po flotile';

  @override
  String get fleetNoWorkers =>
      'Zatím žádní workeři — druhý stroj s `cc_worker --server <url>` se k flotile připojí.';

  @override
  String get fleetNoJobs => 'Žádné úlohy.';

  @override
  String get fleetError => 'Flotilu se nepodařilo načíst';

  @override
  String fleetCores(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count jader',
      many: '$count jader',
      few: '$count jádra',
      one: '1 jádro',
    );
    return '$_temp0';
  }

  @override
  String fleetHeartbeat(String time) {
    return 'Heartbeat $time';
  }

  @override
  String get fleetNoHeartbeat => 'Zatím žádný heartbeat';

  @override
  String fleetLastErrorLabel(String error) {
    return 'Poslední chyba: $error';
  }

  @override
  String get fleetDrain => 'Vypustit';

  @override
  String get fleetResume => 'Obnovit';

  @override
  String get fleetRevoke => 'Odvolat';

  @override
  String get fleetRemove => 'Odebrat';

  @override
  String get fleetRevokeTitle => 'Odvolat workera?';

  @override
  String fleetRevokeBody(String name) {
    return 'Odvolat $name? Relace skončí a aktivní úlohy se přeřadí.';
  }

  @override
  String get fleetRemoveTitle => 'Odebrat workera?';

  @override
  String fleetRemoveBody(String name) {
    return 'Odebrat $name z flotily? Tím se smaže jeho záznam.';
  }

  @override
  String get fleetActionFailed => 'Akce selhala';

  @override
  String get fleetJobUnassigned => 'Nepřiřazeno';

  @override
  String fleetJobAttempts(int attempts, int max) {
    return '$attempts/$max pokusů';
  }

  @override
  String get fleetPlacementReasons => 'Rozhodnutí o umístění';

  @override
  String get fleetNoPlacements => 'Zatím žádná rozhodnutí o umístění.';

  @override
  String get fleetStatusOnline => 'Online';

  @override
  String get fleetStatusDraining => 'Vypouštění';

  @override
  String get fleetStatusOffline => 'Offline';

  @override
  String get fleetStatusIncompatible => 'Nekompatibilní';

  @override
  String get fleetStatusRevoked => 'Odvoláno';

  @override
  String get fleetJobStatusQueued => 'Ve frontě';

  @override
  String get fleetJobStatusRunning => 'Běží';

  @override
  String get fleetJobStatusSucceeded => 'Úspěšně';

  @override
  String get fleetJobStatusFailed => 'Selhalo';

  @override
  String get fleetJobStatusCancelled => 'Zrušeno';

  @override
  String get evalsNoSuites => 'Zatím žádné sady eval.';

  @override
  String get evalsError => 'Evaly se nepodařilo načíst';

  @override
  String get evalsStarterBadge => 'Startovní';

  @override
  String evalsDefaultBatch(int count) {
    return 'Výchozí dávka $count';
  }

  @override
  String get evalsRecentRuns => 'Nedávné běhy';

  @override
  String get evalsNoRuns => 'Zatím žádné běhy.';

  @override
  String get evalsPassRate => 'Úspěšnost';

  @override
  String evalsBatchTimes(int count) {
    return '× $count';
  }

  @override
  String evalsTriggeredBy(String who) {
    return 'od $who';
  }

  @override
  String evalsRunFinished(String rate) {
    return 'Eval dokončen — $rate prošlo';
  }

  @override
  String get evalsRunFailed => 'Sadu se nepodařilo spustit';

  @override
  String get evalsRun => 'Spustit';

  @override
  String get evalsStatusQueued => 'Ve frontě';

  @override
  String get evalsStatusRunning => 'Běží';

  @override
  String get evalsStatusPassed => 'Prošlo';

  @override
  String get evalsStatusFailed => 'Selhalo';

  @override
  String get bannerCalendarReconnect => 'Znovu připojit';

  @override
  String get bannerView => 'Zobrazit';

  @override
  String get soundscapeTitle => 'Soundscapes';

  @override
  String get soundscapePlay => 'Přehrát';

  @override
  String get soundscapePause => 'Pozastavit';

  @override
  String get soundscapeMoodLabel => 'Nálada';

  @override
  String get soundscapeMoodFocus => 'Soustředění';

  @override
  String get soundscapeMoodRelax => 'Relaxace';

  @override
  String get soundscapeMoodSleep => 'Spánek';

  @override
  String get soundscapeMoodRise => 'Vzestup';

  @override
  String get soundscapeVolumeLabel => 'Hlasitost';

  @override
  String get soundscapeTuneLabel => 'Ladění';

  @override
  String get soundscapeTuneMellow => 'Mellow';

  @override
  String get soundscapeTuneBright => 'Bright';

  @override
  String get soundscapeTuneEnergetic => 'Energetic';

  @override
  String get soundscapeTuneSpacy => 'Spacy';

  @override
  String get soundscapeTuneResetHint => 'Dvojité klepnutí obnoví';

  @override
  String get soundscapeSceneLabel => 'Právě hraje';

  @override
  String get soundscapeSceneLoading => 'Ladění atmosféry…';

  @override
  String soundscapeTemperature(int degrees) {
    return '$degrees °C';
  }

  @override
  String get soundscapeLocationLabel => 'Místo';

  @override
  String get soundscapeLocationDetecting => 'Zjišťování polohy…';

  @override
  String get soundscapeLocationAutoNote => 'Poloha pochází z tohoto zařízení.';

  @override
  String get soundscapeRefreshWeather => 'Obnovit počasí';

  @override
  String get soundscapeAutoStartLabel => 'Spustit s režimem soustředění';

  @override
  String get soundscapeAutoStartDescription =>
      'Při spuštění soustředěné relace automaticky přehrát soundscape.';

  @override
  String get soundscapeReturnToApp => 'Zpět do aplikace';

  @override
  String get soundscapePopOut => 'Vysunout přehrávač';

  @override
  String get discussion => 'Diskuze';

  @override
  String get chat => 'Chat';

  @override
  String get saving => 'Ukládání…';

  @override
  String get saved => 'Uloženo';

  @override
  String get saveFailed => 'Uložení se nezdařilo';

  @override
  String get commitAndPush => 'Commit a push';

  @override
  String get commit => 'Commit';

  @override
  String get commitAmend => 'Commit (amend)';

  @override
  String get commitAndSync => 'Commit a synchronizace';

  @override
  String get scmSyncChanges => 'Synchronizovat změny';

  @override
  String get scmPublishBranch => 'Publikovat větev';

  @override
  String get scmSyncFailed => 'Synchronizace se nezdařila';

  @override
  String get scmSyncDirty =>
      'Před synchronizací změny zacommitujte nebo zahoďte';

  @override
  String get scmSynced => 'Synchronizováno';

  @override
  String get scmPushRefused => 'Push byl odmítnut';

  @override
  String get scmPulledPushRefused => 'Staženo, ale push byl odmítnut';

  @override
  String get scmPushRefusedHint =>
      'Vzdálený server nebo hook aktualizaci odmítl';

  @override
  String get scmSelectBranch => 'Vyberte větev k přepnutí';

  @override
  String get scmCreateBranch => 'Vytvořit novou větev…';

  @override
  String get scmCreateBranchFrom => 'Vytvořit novou větev z…';

  @override
  String get scmCheckoutDetached => 'Přepnout na oddělený HEAD…';

  @override
  String get scmBranchName => 'Název větve';

  @override
  String get scmCreateBranchTitle => 'Vytvořit větev';

  @override
  String scmFromRef(String ref) {
    return 'Z ⁨$ref⁩';
  }

  @override
  String get scmCheckoutFailed => 'Větev se nepodařilo přepnout';

  @override
  String get scmCheckoutDirty =>
      'Před přepnutím větve změny uložte nebo zahoďte';

  @override
  String scmSwitchedToBranch(String branch) {
    return 'Přepnuto na ⁨$branch⁩';
  }

  @override
  String scmDetachedAt(String ref) {
    return 'Odděleno na ⁨$ref⁩';
  }

  @override
  String get scmDetachedHead => 'Oddělený HEAD';

  @override
  String get scmNoBranches => 'Žádné odpovídající větve';

  @override
  String get scmBranches => 'Větve';

  @override
  String get scmRemoteBranches => 'Vzdálené větve';

  @override
  String get scmTags => 'Štítky';

  @override
  String get scmPickStartPoint => 'Vyberte výchozí bod';

  @override
  String get scmSwitchBranch => 'Přepnout větev';

  @override
  String get scmPullConflictTitle => 'Stažení by způsobilo konflikt';

  @override
  String scmPullConflictBody(int count, String branch) {
    return 'Stažení $count commitů na ⁨$branch⁩ by kolidovalo s prací v této pracovní kopii.';
  }

  @override
  String get scmAskAi => 'Požádat AI';

  @override
  String scmResolveConflictPrompt(String branch, String repo, int count) {
    return 'Stáhni ⁨$branch⁩ v ⁨$repo⁩. Větev je o $count commitů pozadu za upstreamem a stažení koliduje s místní prací. Vyřeš konflikty a stažení dokonči.';
  }

  @override
  String commitMessageOnBranch(String shortcut, String branch) {
    return 'Zpráva ($shortcut pro commit na „$branch“)';
  }

  @override
  String get committed => 'Commitnuto';

  @override
  String get commitAmended => 'Commit upraven (amend)';

  @override
  String get commitFailed => 'Commit selhal';

  @override
  String get moreCommitActions => 'Další akce commitu';

  @override
  String get sourceControl => 'Správa zdrojového kódu';

  @override
  String get openInEditor => 'Otevřít v editoru';

  @override
  String get regexTesterTitle => 'Otestovat regulární výraz';

  @override
  String get regexTesterHint => 'Napište vzorek';

  @override
  String get regexMatch => 'Shoda';

  @override
  String get regexNoMatch => 'Žádná shoda';

  @override
  String get regexInvalidPattern => 'Neplatný vzor';

  @override
  String get symbolLookupNone =>
      'V indexu ani v tomto pull requestu není žádná definice';

  @override
  String get symbolLookupInDiff => 'Nalezeno v tomto pull requestu';

  @override
  String get symbolLookupFromBase =>
      'Z výchozího checkoutu — worktree tohoto PR ještě není indexovaný';

  @override
  String get symbolImplementations => 'Implementace';

  @override
  String symbolCallersCount(int count) {
    return '$count volajících';
  }

  @override
  String get commitMessageHint => 'Zpráva commitu';

  @override
  String get pushedToPr => 'Odesláno do PR';

  @override
  String get pushFailed => 'Push selhal';

  @override
  String get reviewFindings => 'Zjištění';

  @override
  String get treeLabel => 'Strom';

  @override
  String get diffViewSettings => 'Nastavení zobrazení diffu';

  @override
  String get splitViewLabel => 'Rozdělený';

  @override
  String get unifiedViewLabel => 'Jednotný';

  @override
  String get wrapLines => 'Zalamovat řádky';

  @override
  String get shiftClickSelectRange => 'Shift-klik vybere rozsah';

  @override
  String diffFilesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count souborů',
      many: '$count souborů',
      few: '$count soubory',
      one: '1 soubor',
    );
    return '$_temp0';
  }

  @override
  String prComplexityLoc(String loc) {
    return '$loc LOC';
  }

  @override
  String prComplexityTooltipSmall(String files, int minutes) {
    return 'Malý PR — $files, ~$minutes min ke kontrole';
  }

  @override
  String prComplexityTooltipMedium(String files, int minutes) {
    return 'Střední PR — $files, vyhraďte ~$minutes min ke kontrole';
  }

  @override
  String prComplexityTooltipLarge(String files) {
    return 'Velký PR — $files, před kontrolou zvažte rozdělení';
  }

  @override
  String get searchInFiles => 'Hledat v souborech';

  @override
  String get showFileList => 'Zobrazit seznam souborů';

  @override
  String get searchInFilesHintField => 'Hledat v souborech…';

  @override
  String get searchInFilesHint => 'Hledat napříč soubory pull requestu';

  @override
  String get searchInWholeRepo => 'Hledat v celém repozitáři';

  @override
  String get searchInThisPullRequest => 'Hledat v tomto pull requestu';

  @override
  String get searchNoResults => 'Žádné výsledky';

  @override
  String searchResultsCount(int count, int files) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count výsledků',
      many: '$count výsledků',
      few: '$count výsledky',
      one: '1 výsledek',
    );
    String _temp1 = intl.Intl.pluralLogic(
      files,
      locale: localeName,
      other: '$files souborech',
      many: '$files souborech',
      few: '$files souborech',
      one: '1 souboru',
    );
    return '$_temp0 v $_temp1';
  }

  @override
  String get discardChangesTitle => 'Zahodit změny?';

  @override
  String discardChangesMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count souborů',
      many: '$count souborů',
      few: '$count soubory',
      one: '1 soubor',
    );
    return 'Zahodit $_temp0 na HEAD? Tuto akci nelze vrátit zpět.';
  }

  @override
  String get discardAll => 'Zahodit vše';

  @override
  String get discardFailed => 'Zahození změn selhalo';

  @override
  String discardedFiles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count souborů',
      many: '$count souborů',
      few: '$count soubory',
      one: '1 soubor',
    );
    return 'Zahozeno $_temp0';
  }

  @override
  String discardedWithSkipped(int reverted, int skipped) {
    String _temp0 = intl.Intl.pluralLogic(
      reverted,
      locale: localeName,
      other: '$reverted souborů',
      many: '$reverted souborů',
      few: '$reverted soubory',
      one: '1 soubor',
    );
    return 'Zahozeno $_temp0; $skipped přeskočeno (nesledované)';
  }

  @override
  String get prWorktreeUnavailable => 'Pracovní prostor není připraven';

  @override
  String get prWorktreeUnavailableHint =>
      'Příprava souborů pull requestu selhala. Otevřete pull request znovu a zkuste to.';

  @override
  String get timestampRelativeLabel => 'Relativní';

  @override
  String get timestampRawLabel => 'Časová značka';

  @override
  String get previewDeployment => 'Náhled nasazení';

  @override
  String previewDeploymentTab(String site) {
    return 'Náhled: $site';
  }

  @override
  String get askForReview => 'Požádat o kontrolu…';

  @override
  String get closePrsConfirmTitle => 'Zavřít pull requesty?';

  @override
  String closePrsConfirmBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Zavřít $count pull requestů?',
      many: 'Zavřít $count pull requestů?',
      few: 'Zavřít $count pull requesty?',
      one: 'Zavřít 1 pull request?',
    );
    return '$_temp0';
  }

  @override
  String closedCountPrs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Zavřeno $count pull requestů',
      many: 'Zavřeno $count pull requestů',
      few: 'Zavřeny $count pull requesty',
      one: 'Zavřen 1 pull request',
    );
    return '$_temp0';
  }

  @override
  String assignedCountPrs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Přiřazeno $count pull requestů',
      many: 'Přiřazeno $count pull requestů',
      few: 'Přiřazeny $count pull requesty',
      one: 'Přiřazen 1 pull request',
    );
    return '$_temp0';
  }

  @override
  String requestedReviewCountPrs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Vyžádána kontrola u $count pull requestů',
      many: 'Vyžádána kontrola u $count pull requestů',
      few: 'Vyžádána kontrola u $count pull requestů',
      one: 'Vyžádána kontrola u 1 pull requestu',
    );
    return '$_temp0';
  }

  @override
  String bulkActionPartialFailure(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count akcí selhalo',
      many: '$count akcí selhalo',
      few: '$count akce selhaly',
      one: '1 akce selhala',
    );
    return '$_temp0';
  }

  @override
  String get diagram => 'Diagram';

  @override
  String get diagramViewSource => 'Zobrazit zdroj';

  @override
  String get diagramHideSource => 'Skrýt zdroj';

  @override
  String diagramPreviewUnavailable(String reason) {
    return 'Náhled diagramu není k dispozici ($reason)';
  }

  @override
  String get planUnavailable => 'Plán není k dispozici';

  @override
  String planStepCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kroků',
      many: '$count kroků',
      few: '$count kroky',
      one: '1 krok',
    );
    return '$_temp0';
  }

  @override
  String get planApproveAndRun => 'Schválit a spustit';

  @override
  String get planStatusProposed => 'Plán';

  @override
  String get planStatusApproved => 'Plán schválen';

  @override
  String get planStatusRejected => 'Plán odmítnut';

  @override
  String get planStatusSuperseded => 'Plán nahrazen';

  @override
  String planRevisionLabel(int revision) {
    return 'Revize $revision';
  }

  @override
  String get planOpen => 'Otevřít plán';

  @override
  String get planTabTitle => 'Plán';

  @override
  String get planRefineTitle => 'Upravit plán';

  @override
  String get planRefineHint => 'Co se má změnit?';

  @override
  String get planRejectTitle => 'Zamítnout plán';

  @override
  String get planRejectReasonHint => 'Proč? (nepovinné)';

  @override
  String get planStepsHeading => 'Kroky';

  @override
  String get planClarificationsHeading => 'Upřesnění';

  @override
  String planDependsOn(String steps) {
    return 'Závisí na $steps';
  }

  @override
  String get modeDegraded => 'Omezeno';

  @override
  String modeDegradedTooltip(String mode, String adapter) {
    return 'Režim $mode na $adapter se spoléhá jen na sandbox; vlastní souborové nástroje agenta se nezachytávají.';
  }

  @override
  String get artifactUnavailable => 'Artefakt není k dispozici';

  @override
  String artifactRevisionLabel(int count) {
    return '$count revizí';
  }

  @override
  String get artifactShowMore => 'Zobrazit více';

  @override
  String get artifactShowLess => 'Zobrazit méně';

  @override
  String get artifactCopy => 'Kopírovat';

  @override
  String get artifactCopied => 'Artefakt zkopírován';

  @override
  String get artifactsTabLabel => 'Artefakty';

  @override
  String get ideTabMemory => 'Paměť';

  @override
  String get spaceMemoryEmptyTitle => 'Tento prostor zatím nemá paměť';

  @override
  String get spaceMemoryEmptyBody =>
      'Každý běh v tomto prostoru si před startem přečte svou paměť. Zapište rozhodnutí, konvence a kde co je, a připojte tickety a dokumenty, na kterých záleží.';

  @override
  String get spaceMemoryEmptyReadOnly =>
      'Každý běh v tomto prostoru si před startem přečte svou paměť. Zatím ji nikdo nenapsal.';

  @override
  String get spaceMemoryWrite => 'Napsat paměť';

  @override
  String get spaceMemoryEdit => 'Upravit';

  @override
  String get spaceMemoryEditorHint =>
      'Rozhodnutí, konvence, kde co je, otevřené otázky…';

  @override
  String spaceMemoryUpdatedBy(String name, String time) {
    return 'Upravil $name $time';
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
      other: '$countString z $limitString znaků',
      many: '$countString z $limitString znaků',
      few: '$countString z $limitString znaky',
      one: '$countString z 1 znaku',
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
          'Překračuje limit o $overString znaků. Držte paměť krátkou a delší materiál připojte jako dokument.',
      few:
          'Překračuje limit o $overString znaky. Držte paměť krátkou a delší materiál připojte jako dokument.',
      one:
          'Překračuje limit o 1 znak. Držte paměť krátkou a delší materiál připojte jako dokument.',
    );
    return '$_temp0';
  }

  @override
  String get spaceMemoryReadOnly =>
      'Tuto paměť můžete číst, ale nemůžete ji měnit.';

  @override
  String get spaceMemoryConflictTitle =>
      'Paměť se změnila, zatímco jste ji upravovali';

  @override
  String get spaceMemoryConflictBody =>
      'Porovnejte uloženou verzi s vaším konceptem, pak načtěte uloženou verzi nebo přepište ji svým konceptem.';

  @override
  String get spaceMemoryConflictLatest => 'Uložená verze';

  @override
  String get spaceMemoryConflictDraft => 'Váš koncept';

  @override
  String get spaceMemoryConflictReload => 'Načíst uloženou verzi';

  @override
  String get spaceMemoryConflictOverwrite => 'Přepsat ji mým konceptem';

  @override
  String get spaceMemoryAttachmentsTitle => 'Připojeno';

  @override
  String spaceMemoryAttachmentsCount(int count, int limit) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);
    final intl.NumberFormat limitNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String limitString = limitNumberFormat.format(limit);

    return '$countString z $limitString';
  }

  @override
  String get spaceMemoryAttachmentsEmpty =>
      'Připojte tickety a dokumenty, o kterých by měl každý běh v tomto prostoru vědět.';

  @override
  String get spaceMemoryAttach => 'Připojit';

  @override
  String spaceMemoryAttachmentsFull(int limit) {
    final intl.NumberFormat limitNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String limitString = limitNumberFormat.format(limit);

    String _temp0 = intl.Intl.pluralLogic(
      limit,
      locale: localeName,
      other:
          'Paměť unese nejvýše $limitString příloh. Odeberte jednu, abyste mohli připojit jinou.',
      few:
          'Paměť unese nejvýše $limitString přílohy. Odeberte jednu, abyste mohli připojit jinou.',
      one:
          'Paměť unese nejvýše 1 přílohu. Odeberte ji, abyste mohli připojit jinou.',
    );
    return '$_temp0';
  }

  @override
  String get spaceMemoryAttachmentNotReadable => 'Pro vás nečitelné';

  @override
  String get spaceMemoryAttachmentMissing => 'Smazáno nebo v koši';

  @override
  String get spaceMemoryKindTicket => 'Ticket';

  @override
  String get spaceMemoryKindDocument => 'Dokument';

  @override
  String spaceMemoryAttachmentLabel(String title, String state) {
    return '$title · $state';
  }

  @override
  String get spaceMemoryPickerTitle => 'Připojit do paměti prostoru';

  @override
  String get spaceMemoryPickerSearch => 'Hledat tickety a dokumenty';

  @override
  String get spaceMemoryPickerTickets => 'Tickety';

  @override
  String get spaceMemoryPickerDocuments => 'Dokumenty';

  @override
  String get spaceMemoryPickerNoMatches => 'Nic neodpovídá';

  @override
  String get spaceMemoryPickerAttached => 'Připojeno';

  @override
  String get spaceMemoryRefusalConflict =>
      'Paměť se změnila od chvíle, kdy jste ji otevřeli. Načtěte uloženou verzi a zkuste to znovu.';

  @override
  String get spaceMemoryRefusalTooLong =>
      'Paměť je příliš dlouhá. Držte ji krátkou a delší materiál připojte jako dokument.';

  @override
  String get spaceMemoryRefusalAttachmentsFull =>
      'Paměť už unese tolik příloh, kolik může. Nejdřív jednu odeberte.';

  @override
  String get artifactsEmptyTitle => 'Zatím žádné artefakty';

  @override
  String get artifactsEmptyBody =>
      'Až agent zveřejní tabulku, graf nebo diagram, objeví se v tomto seznamu.';

  @override
  String get artifactRevisionPickerLabel => 'Revize';

  @override
  String get artifactRestoreRevision => 'Obnovit tuto revizi';

  @override
  String get artifactOpenInTab => 'Otevřít na kartě';

  @override
  String get artifactTitleFallback => 'Artefakt';

  @override
  String get providerGenerationLabel => 'Výchozí generování';

  @override
  String get providerGenerationHint =>
      'Pole nechte prázdné a použije se vlastní výchozí endpointu. Modely zveřejňují vlastní stropy výstupu a recepty vzorkování; servírování s jinými hodnotami je může zhoršit.';

  @override
  String get providerMaxTokensLabel => 'Max. výstupních tokenů';

  @override
  String get addModel => 'Přidat model';

  @override
  String get modelListTitle => 'Seznam modelů';

  @override
  String get railProvidersGroup => 'Poskytovatelé';

  @override
  String get railCustomProvidersGroup => 'Vlastní poskytovatelé';

  @override
  String get editModelSettings => 'Upravit nastavení modelu';

  @override
  String get modelIdLabel => 'ID modelu';

  @override
  String get modelIdImmutableHint =>
      'ID, které endpoint servíruje; po zařazení je pevné.';

  @override
  String get contextWindowLabel => 'Kontextové okno';

  @override
  String get inputTypesLabel => 'Typy vstupu';

  @override
  String get outputTypesLabel => 'Typy výstupu';

  @override
  String get modalityText => 'Text';

  @override
  String get modalityImage => 'Obrázek';

  @override
  String get modalityAudio => 'Zvuk';

  @override
  String get modalityVideo => 'Video';

  @override
  String get modalityPdf => 'PDF';

  @override
  String get modelOverrideReset => 'Obnovit automatické';

  @override
  String get modelOverrideEdited => 'Upraveno';

  @override
  String get manualModelBadge => 'Přidáno ručně';

  @override
  String get modelIdRequired => 'Zadejte ID modelu.';

  @override
  String get modelTokensInvalid => 'Zadejte kladné celé číslo tokenů.';

  @override
  String get removeModelAction => 'Odebrat model';

  @override
  String removeModelConfirmTitle(String model) {
    return 'Odebrat $model?';
  }

  @override
  String get removeModelConfirmBody =>
      'Model opustí seznam a agenti k němu připnutí přestanou pracovat. Poskytovatel zůstane nedotčen.';

  @override
  String get addModelProviderTitle => 'Přidat poskytovatele modelů';

  @override
  String get addModelProviderDescription =>
      'Nastavte vlastní API endpoint a jeho modely.';

  @override
  String get modelListEmptyHint =>
      'Žádné modely nejsou nastaveny. Přidejte model a použijte ho v chatu.';

  @override
  String get addProviderModelsHint =>
      'Modely se načítají živě, jakmile endpoint odpoví. Ručně přidejte jen ten, který se sám vypsat neumí.';

  @override
  String get providerTemperatureLabel => 'Temperature';

  @override
  String get providerTopPLabel => 'Top-p';

  @override
  String get providerTopKLabel => 'Top-k';

  @override
  String get providerGenerationSaved => 'Výchozí generování uloženo';

  @override
  String get providerGenerationInvalid =>
      'Zkontrolujte hodnoty: max. výstupních tokenů a top-k musí být kladné, temperature 0–2, top-p 0–1.';

  @override
  String get providerGenerationOverridden => 'Přepsáno';

  @override
  String get branchNotPushed => 'neodesláno';

  @override
  String branchNotOnRemote(String branch) {
    return '„$branch“ existuje jen v této konverzaci';
  }

  @override
  String get branchNotOnRemoteHint =>
      'GitHub tuto větev nikdy neviděl, takže ji pull request zatím nemůže použít. Zveřejnění odešle commity už ve worktree — necommitnuté změny zůstanou.';

  @override
  String get publishBranch => 'Zveřejnit větev';

  @override
  String branchPublished(String branch) {
    return '„$branch“ zveřejněna na origin';
  }

  @override
  String branchPublishedWithUncommitted(int count) {
    return 'Větev zveřejněna. $count necommitnutých změn nebylo zahrnuto.';
  }

  @override
  String get composePrLoadingBranches => 'Načítání větví z GitHub…';

  @override
  String get composePrBranchesFailed =>
      'Větve z GitHub se nepodařilo načíst. Zadejte název větve, nebo zkontrolujte připojení k GitHub.';

  @override
  String get composePrSubtitleFromSpace =>
      'Z větve této konverzace — nejprve ji zveřejněte, pokud ji GitHub ještě neviděl';

  @override
  String get obsTabInsights => 'Přehledy';

  @override
  String get obsTabLive => 'Živé';

  @override
  String get obsTabQuality => 'Kvalita';

  @override
  String get obsTabUsage => 'Využití';

  @override
  String get obsUsageTotalTokens => 'Celkem tokenů';

  @override
  String get obsUsagePeakTokens => 'Špička tokenů';

  @override
  String get obsUsageLongestSession => 'Nejdelší relace';

  @override
  String get obsUsageCurrentStreak => 'Aktuální série';

  @override
  String get obsUsageLongestStreak => 'Nejdelší série';

  @override
  String obsUsageDayCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dní',
      many: '$count dní',
      few: '$count dny',
      one: '1 den',
      zero: '0 dní',
    );
    return '$_temp0';
  }

  @override
  String get obsUsageTokenActivity => 'Aktivita tokenů';

  @override
  String get obsUsageActivityModeLabel => 'Režim aktivity tokenů';

  @override
  String get obsUsageModeDaily => 'Denní';

  @override
  String get obsUsageModeWeekly => 'Týdenní';

  @override
  String get obsUsageModeCumulative => 'Kumulativní';

  @override
  String get obsUsageTimeRange => 'Časové rozmezí';

  @override
  String get obsUsageTrendTitle => 'Denní trend tokenů';

  @override
  String get obsUsageModelUsage => 'Využití modelů';

  @override
  String get obsUsageTokensLabel => 'tokeny';

  @override
  String get obsUsageNoActivity =>
      'Zatím není zaznamenáno žádné využití tokenů';

  @override
  String get obsUsageOtherModels => 'Ostatní';

  @override
  String obsUsageCellReadout(String date, String tokens) {
    return '$date · $tokens tokenů';
  }

  @override
  String obsUsageActivitySummary(
    String start,
    String end,
    int activeDays,
    String peak,
  ) {
    return 'Aktivita tokenů od $start do $end. $activeDays aktivních dní. Nejrušnější den $peak tokenů.';
  }

  @override
  String get obsScreenSubtitle =>
      'Živé řízení agentů, přiřazení nákladů, kvóty a signály kvality';

  @override
  String get obsRangeLast24h => 'Posledních 24 hodin';

  @override
  String get obsRangeLast7d => 'Posledních 7 dní';

  @override
  String get obsRangeLast30d => 'Posledních 30 dní';

  @override
  String get obsRangeAll => 'Celá doba';

  @override
  String get obsAddFilter => 'Přidat filtr';

  @override
  String get obsFilterModel => 'Model';

  @override
  String get obsFilterStatus => 'Stav';

  @override
  String get obsFilterRole => 'Role';

  @override
  String get obsKpiTotalRuns => 'Celkem běhů';

  @override
  String get obsKpiTotalCost => 'Celkové náklady';

  @override
  String get obsKpiErrorRate => 'Míra chyb';

  @override
  String get obsKpiCacheRate => 'Míra cache';

  @override
  String get obsKpiTokensPerSec => 'Tokeny / s';

  @override
  String get obsKpiAvgLatency => 'Prům. latence';

  @override
  String get obsKpiTtft => 'Čas k prvnímu tokenu';

  @override
  String obsDeltaVsPrevious(String delta) {
    return '$delta vůči předchozímu období';
  }

  @override
  String get obsChartActivity => 'Aktivita';

  @override
  String get obsChartCost => 'Náklady v čase';

  @override
  String get obsLegendRuns => 'Běhy';

  @override
  String get obsLegendErrors => 'Chyby';

  @override
  String get obsAgentsTitle => 'Agenti';

  @override
  String get obsShowFewerConversations => 'Zobrazit méně';

  @override
  String get obsConversationsTitle => 'Konverzace';

  @override
  String obsShowAllConversations(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Zobrazit všechny konverzace ($count)',
      few: 'Zobrazit všechny konverzace ($count)',
      one: 'Zobrazit 1 konverzaci',
    );
    return '$_temp0';
  }

  @override
  String get obsColConversation => 'Konverzace';

  @override
  String get obsFilterConversation => 'Konverzace';

  @override
  String get obsRunsTitle => 'Běhy';

  @override
  String get obsNoRunsInRange => 'V tomto rozsahu žádné běhy';

  @override
  String get obsColTime => 'Čas';

  @override
  String get obsColAgent => 'Agent';

  @override
  String get obsColStatus => 'Stav';

  @override
  String get obsColModel => 'Model';

  @override
  String get obsColDuration => 'Trvání';

  @override
  String get obsColTokens => 'Tokeny';

  @override
  String get obsColCost => 'Náklady';

  @override
  String get obsColErrors => 'Chyby';

  @override
  String get obsColRuns => 'Běhy';

  @override
  String get obsColAvgLatency => 'Prům. latence';

  @override
  String get obsColLastActive => 'Naposledy aktivní';

  @override
  String get obsStatusPending => 'Čeká';

  @override
  String get obsStatusRunning => 'Běží';

  @override
  String get obsStatusCompleted => 'Dokončeno';

  @override
  String get obsStatusError => 'Chyba';

  @override
  String get obsRosterEmpty => 'Zatím žádní agenti';

  @override
  String get obsRosterEmptyDescription =>
      'Odešlete agenta a objeví se tu živě — stav, aktuální nástroj, tokeny, náklady.';

  @override
  String get obsKillAgent => 'Ukončit agenta';

  @override
  String get obsRosterTokensLabel => 'tok';

  @override
  String get obsCostByRoleTitle => 'Náklady podle role';

  @override
  String get obsCostByRoleSubtitle =>
      'Kam tento pracovní prostor utrácí, podle role agenta';

  @override
  String get obsRoleMain => 'Hlavní';

  @override
  String get obsRoleSubagents => 'Subagenti';

  @override
  String obsRoleSplitCaption(String main, String sub) {
    return 'Hlavní: $main · subagenti: $sub';
  }

  @override
  String get obsTotal => 'Celkem';

  @override
  String get obsTokenModelTitle => 'Model tokenů (5 os)';

  @override
  String get obsTokenModelSubtitle =>
      'Každý token, který tento pracovní prostor utratil, podle osy';

  @override
  String get obsAxisInput => 'Vstup';

  @override
  String get obsAxisOutput => 'Výstup';

  @override
  String get obsAxisReasoning => 'Uvažování';

  @override
  String get obsAxisCacheRead => 'Čtení cache';

  @override
  String get obsAxisCacheWrite => 'Zápis cache';

  @override
  String get obsTotalTokens => 'Celkem tokenů';

  @override
  String get obsCacheDiscountNote =>
      'Tokeny čtení cache se účtují se slevou, takže stojí výrazně méně než stejný objem čerstvého vstupu.';

  @override
  String get obsByModelTitle => 'Podle modelu';

  @override
  String get obsByModelSubtitle => 'Využití tokenů a nákladů na model';

  @override
  String get obsNoModelUsage => 'Zatím není zaznamenáno žádné využití modelu.';

  @override
  String obsRunCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count běhů',
      many: '$count běhů',
      few: '$count běhy',
      one: '1 běh',
    );
    return '$_temp0';
  }

  @override
  String get obsPerRunTitle => 'Na běh';

  @override
  String get obsPerRunSubtitle => 'Typické tokenové náklady jednoho běhu';

  @override
  String get obsMedianRunTokens => 'Medián tokenů běhu';

  @override
  String get obsMedianRunTokensSub => 'Střed napříč všemi běhy';

  @override
  String get obsRunsInWorkspace => 'V tomto pracovním prostoru';

  @override
  String get obsCostShare => 'Podíl nákladů';

  @override
  String get obsQuotaConfiguredLimits => 'Nastavené limity';

  @override
  String get obsQuotaConfiguredLimitsSubtitle =>
      'Využití vůči stropům, které jste nastavili, nejhorší stav první.';

  @override
  String get obsQuotaAddLimit => 'Přidat limit';

  @override
  String get obsQuotaNoLimits =>
      'Zatím nejsou nastaveny žádné limity kvót — přidejte jeden a sledujte využití vůči stropu.';

  @override
  String obsQuotaRemoveSemantic(String title) {
    return 'Odebrat limit $title';
  }

  @override
  String obsQuotaResetDetail(String duration, String status) {
    return 'Obnoví se za $duration · $status';
  }

  @override
  String get obsQuotaUsageWindows => 'Okna využití';

  @override
  String get obsQuotaUsageWindowsSubtitle =>
      'Pozorované využití napříč všemi poskytovateli, bez stropu.';

  @override
  String get obsQuotaNoUsage => 'Zatím není zaznamenáno žádné využití.';

  @override
  String get obsQuotaTokensUsed => 'Použité tokeny';

  @override
  String get obsQuotaRequests => 'Požadavky';

  @override
  String get obsQuotaUnitTokens => 'tokeny';

  @override
  String get obsQuotaUnitRequests => 'požadavky';

  @override
  String get obsQuotaUnitCost => 'náklady';

  @override
  String get obsQuotaAddLimitTitle => 'Přidat limit kvóty';

  @override
  String get obsQuotaProviderLabel => 'Poskytovatel';

  @override
  String get obsQuotaWindowLabel => 'Okno';

  @override
  String get obsQuotaUnitLabel => 'Jednotka';

  @override
  String obsQuotaLimitLabel(String unit) {
    return 'Limit ($unit)';
  }

  @override
  String get obsQuotaCentsHint => 'V amerických centech (500 = \$5.00).';

  @override
  String get obsQuotaStatusOk => 'Ok';

  @override
  String get obsQuotaStatusWarning => 'Varování';

  @override
  String get obsQuotaStatusExhausted => 'Vyčerpáno';

  @override
  String get obsQuotaStatusUnknown => 'Neznámý';

  @override
  String get obsGoalNoActiveTitle => 'Žádný aktivní cíl';

  @override
  String get obsGoalNoActiveBody =>
      'Nastavte cíl a dejte agentům úkol a volitelný rozpočet tokenů. Jak běhy končí, rozpočet se plní a agenti se popostrčí k uzavření, až je skoro vyčerpaný.';

  @override
  String get obsGoalSetGoal => 'Nastavit cíl';

  @override
  String get obsGoalTokenBudget => 'Rozpočet tokenů';

  @override
  String obsGoalTokensLeft(String tokens) {
    return 'zbývá $tokens';
  }

  @override
  String obsGoalTokensUsedNoBudget(String tokens) {
    return '$tokens (rozpočet není nastaven)';
  }

  @override
  String get obsGoalTokensUsed => 'Použité tokeny';

  @override
  String get obsGoalElapsed => 'Uplynulo';

  @override
  String get obsGoalWrapUp => 'Uzavřít';

  @override
  String get obsGoalClear => 'Vymazat cíl';

  @override
  String get obsGoalFallbackTitle => 'Cíl';

  @override
  String get obsGoalSubtitle => 'Rozpočet režimu cíle';

  @override
  String get obsGoalStatusActive => 'Aktivní';

  @override
  String get obsGoalStatusPaused => 'Pozastaveno';

  @override
  String get obsGoalStatusBudgetLimited => 'Omezeno rozpočtem';

  @override
  String get obsGoalStatusComplete => 'Dokončeno';

  @override
  String get obsGoalStatusDropped => 'Zrušeno';

  @override
  String get obsGoalObjectiveLabel => 'Cíl';

  @override
  String get obsGoalBudgetLabel => 'Rozpočet tokenů (volitelné)';

  @override
  String get obsGoalSetAction => 'Nastavit cíl';

  @override
  String get obsBenchmarkPassAt1 => 'pass@1';

  @override
  String get obsBenchmarkSuccessPct => 'Úspěch %';

  @override
  String get obsBenchmarkPassed => 'Prošlo';

  @override
  String get obsBenchmarkFailed => 'Selhalo';

  @override
  String get obsBenchmarkErrors => 'Chyby';

  @override
  String get obsBenchmarkSpend => 'Výdaje';

  @override
  String get obsBenchmarkCostPerTask => 'Náklady / úkol';

  @override
  String get obsBenchmarkTrials => 'Pokusy';

  @override
  String get obsBenchmarkNoTrials => 'Zatím žádné běhy k hodnocení.';

  @override
  String obsBenchmarkAndMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'A $count dalších',
      many: 'A $count dalších',
      few: 'A $count další',
      one: 'A 1 další',
    );
    return '$_temp0';
  }

  @override
  String get obsBenchmarkTrialPass => 'Úspěch';

  @override
  String get obsBenchmarkTrialFail => 'Neúspěch';

  @override
  String get obsBenchmarkTrialError => 'Chyba';

  @override
  String get obsBenchmarkTrialRunning => 'Běží';

  @override
  String get obsBenchmarkReward => 'Odměna';

  @override
  String get obsBenchmarkReport => 'Report';

  @override
  String get obsBenchmarkCopyMarkdown => 'Kopírovat Markdown';

  @override
  String get obsBenchmarkCopied => 'Report zkopírován do schránky';

  @override
  String get obsBehaviorCaption =>
      'Tohle jsou signály frustrace z vašich vlastních zpráv — čtení zdraví konverzace, ne skóre agentů. Počítá se lokálně; nic toto zařízení neopustí.';

  @override
  String get obsBehaviorMessagesAnalyzed => 'Analyzované zprávy';

  @override
  String get obsBehaviorTotalSignals => 'Celkem signálů';

  @override
  String get obsBehaviorYelling => 'Křičení';

  @override
  String get obsBehaviorProfanity => 'Nadávky';

  @override
  String get obsBehaviorAnguish => 'Úzkost';

  @override
  String get obsBehaviorNegation => 'Negace';

  @override
  String get obsBehaviorRepetition => 'Opakování';

  @override
  String get obsBehaviorBlame => 'Obviňování';

  @override
  String get obsBehaviorConversationsTitle => 'Nejfrustrovanější konverzace';

  @override
  String get obsBehaviorConversationsSubtitle =>
      'Řazeno podle hustoty signálů ve vašich zprávách.';

  @override
  String get obsBehaviorNoSignals => 'Žádné signály frustrace — hladká plavba.';

  @override
  String obsBehaviorMessagesCount(String count) {
    return 'Analyzováno $count zpráv';
  }

  @override
  String obsBehaviorSignalsCount(String count) {
    return '$count signálů';
  }

  @override
  String get obsAgentStatusIdle => 'Nečinný';

  @override
  String get obsAgentKindSub => 'Sub';

  @override
  String get noChecksOnCommit => 'Na tomto commitu neběžely žádné kontroly.';

  @override
  String checksSummaryRunning(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Běží — $count úloh',
      many: 'Běží — $count úloh',
      few: 'Běží — $count úlohy',
      one: 'Běží — 1 úloha',
    );
    return '$_temp0';
  }

  @override
  String checksSummarySuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Všechny kontroly prošly — $count úloh',
      many: 'Všechny kontroly prošly — $count úloh',
      few: 'Všechny kontroly prošly — $count úlohy',
      one: 'Všechny kontroly prošly — 1 úloha',
    );
    return '$_temp0';
  }

  @override
  String checksSummaryNeutral(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Dokončeno — $count úloh',
      many: 'Dokončeno — $count úloh',
      few: 'Dokončeno — $count úlohy',
      one: 'Dokončeno — 1 úloha',
    );
    return '$_temp0';
  }

  @override
  String checksSummaryFailure(int failed, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$total úloh',
      many: '$total úloh',
      few: '$total úloh',
      one: '1 úlohy',
    );
    return '$failed z $_temp0 selhalo';
  }

  @override
  String graphJobsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count úloh',
      many: '$count úloh',
      few: '$count úlohy',
      one: '1 úloha',
    );
    return '$_temp0';
  }

  @override
  String matrixJobLabel(String jobId) {
    return 'Matrix: $jobId';
  }

  @override
  String get jobLogsPending => 'Protokoly se tu objeví, až úloha skončí.';

  @override
  String get jobLogsUnavailable => 'Protokoly této úlohy nejsou k dispozici.';

  @override
  String get noLogsForStep =>
      'Pro tento krok nebyly zachyceny žádné protokoly.';

  @override
  String get jobLogsTruncated =>
      'Protokol zkrácen — zobrazen nejnovější výstup.';

  @override
  String get fullLog => 'Celý protokol';

  @override
  String get copyLogs => 'Kopírovat protokoly';

  @override
  String get resizeGraph => 'Přetažením změňte velikost grafu';

  @override
  String workflowRunStartedAgo(String time) {
    return 'Spuštěno $time';
  }

  @override
  String workflowRunCompletedAgo(String time) {
    return 'Dokončeno $time';
  }

  @override
  String get chatBridgesTitle => 'Mosty chatu';

  @override
  String chatProviderDescription(String provider, String command) {
    return 'Zmiňte bota v $provider a nasaďte agenta na něco, nebo navrhujte tickety příkazem $command.';
  }

  @override
  String chatConnectProvider(String provider) {
    return 'Připojit $provider';
  }

  @override
  String get chatDisconnectProvider => 'Odpojit';

  @override
  String chatConnectedTo(String botName, String teamName) {
    return '$botName v $teamName';
  }

  @override
  String get chatStateLive => 'Živě';

  @override
  String get chatStateConnecting => 'Připojování…';

  @override
  String get chatStateError => 'Chyba připojení';

  @override
  String get chatNotConnected => 'Nepřipojeno';

  @override
  String chatStreamingUnavailable(String provider) {
    return 'Živé streamování je pro tuto aplikaci $provider vypnuté — odpovědi přijdou jako jedna zpráva.';
  }

  @override
  String chatAdminOnly(String provider) {
    return 'Připojit $provider k tomuto pracovnímu prostoru může jen admin.';
  }

  @override
  String chatConnectHint(String provider) {
    return 'Vytvořte aplikaci $provider a sem vložte její přihlašovací údaje. Control Center se k $provider připojuje ven, takže tento server nepotřebuje veřejnou adresu.';
  }

  @override
  String chatOpenConsole(String provider) {
    return 'Otevřít konzoli $provider';
  }

  @override
  String get chatOpenSetupGuide => 'Průvodce nastavením';

  @override
  String get chatFieldBotToken => 'Token bota';

  @override
  String get chatFieldAppToken => 'Token na úrovni aplikace';

  @override
  String get chatFieldConfigRefreshToken => 'Token konfigurace aplikace';

  @override
  String chatFieldOptional(String label) {
    return '$label (volitelné)';
  }

  @override
  String chatLinkMyAccount(String provider) {
    return 'Propojit můj účet $provider';
  }

  @override
  String chatLinkMyAccountDescription(String provider) {
    return 'Propojte účet $provider, aby se zprávy, které tam odešlete, přiřadily vám.';
  }

  @override
  String chatLinkedAs(String externalUserId) {
    return 'Propojeno s $externalUserId';
  }

  @override
  String chatLinkCodeTitle(String provider) {
    return 'Propojit účet $provider';
  }

  @override
  String chatLinkCodeInstruction(String provider) {
    return 'Pošlete tento kód botovi $provider v přímé zprávě. Funguje jednou a vyprší za 15 minut.';
  }

  @override
  String chatLinkCodeLinked(String provider) {
    return 'Váš účet $provider je teď propojený — zprávy, které tam odešlete, se přiřadí vám.';
  }

  @override
  String get chatLinkedAccounts => 'Propojené účty';

  @override
  String chatNoLinkedAccounts(String provider) {
    return 'Zatím nikdo nepropojil účet $provider.';
  }

  @override
  String chatLinkedMemberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count propojených účtů',
      many: '$count propojených účtů',
      few: '$count propojené účty',
      one: '1 propojený účet',
    );
    return '$_temp0';
  }

  @override
  String chatLinkMethodEmail(String externalUserId) {
    return '$externalUserId · spárováno podle e-mailu';
  }

  @override
  String chatLinkMethodCode(String externalUserId) {
    return '$externalUserId · propojeno kódem';
  }

  @override
  String get chatUnlink => 'Odpojit';

  @override
  String get chatCustomizeBot => 'Přizpůsobit bota';

  @override
  String get chatCustomizeBotDescription =>
      'Přejmenujte bota, změňte, co o sobě říká, nebo přejmenujte slash příkaz.';

  @override
  String get chatCustomizeBotUnavailable =>
      'Control Center k úpravě bota potřebuje token konfigurace aplikace. Připojte znovu a jeden přidejte.';

  @override
  String chatCreateAppTitle(String provider) {
    return 'Vytvořit aplikaci $provider';
  }

  @override
  String chatCreateAppHint(String provider) {
    return 'Control Center může aplikaci $provider vytvořit za vás, se správnými oprávněními a událostmi. Dokončíte to v $provider a sem vložíte přihlašovací údaje.';
  }

  @override
  String get chatCreateApp => 'Vytvořit aplikaci';

  @override
  String get chatCreateAppCta => 'Vytvořit aplikaci za mě';

  @override
  String get chatAppNameLabel => 'Název aplikace';

  @override
  String get chatBotDisplayNameLabel => 'Jméno bota (co členové píší za @)';

  @override
  String get chatDescriptionLabel => 'Krátký popis';

  @override
  String get chatAgentDescriptionLabel => 'Co bot říká, že umí';

  @override
  String get chatCommandLabel => 'Slash příkaz';

  @override
  String get chatDirectMessages => 'Přímé zprávy';

  @override
  String chatDirectMessagesHint(String provider) {
    return 'Umožní členům chatovat s botem v DM. Může vyžadovat placený tarif $provider.';
  }

  @override
  String chatAppCreated(String provider, String appId) {
    return '$provider vytvořil aplikaci $appId.';
  }

  @override
  String chatRemainingSteps(String provider) {
    return 'Zbývá pár kroků a může je udělat jen $provider:';
  }

  @override
  String get chatStepAppToken => 'Vygenerovat token na úrovni aplikace';

  @override
  String get chatStepInstall => 'Nainstalovat aplikaci';

  @override
  String get chatOpenAppSettings => 'Otevřít nastavení aplikace';

  @override
  String get chatContinueToCredentials => 'Vložit přihlašovací údaje';

  @override
  String chatBotUpdated(String provider) {
    return 'Bot aktualizován v $provider.';
  }

  @override
  String chatScopesChangedReinstall(String provider) {
    return '$provider změnil oprávnění aplikace. Aplikaci znovu nainstalujte, aby se projevila.';
  }

  @override
  String get chatReinstallApp => 'Znovu nainstalovat aplikaci';

  @override
  String chatIconNotEditable(String provider) {
    return 'Ikonu bota lze změnit jen ve vlastním nastavení aplikace $provider.';
  }

  @override
  String chatCreateAppLinkHint(String provider) {
    return 'Můžete ji také vytvořit sami v $provider — token není potřeba. Nastavení výše se s odkazem přenesou.';
  }

  @override
  String chatCreateAppWithLink(String provider) {
    return 'Vytvořit v $provider';
  }

  @override
  String chatSetupLinkBody(String provider) {
    return '$provider se otevřel v prohlížeči s touto konfigurací předvyplněnou. Vytvořte tam aplikaci, dokončete tyto kroky a vraťte se s tokeny.';
  }

  @override
  String chatSetupLinkNotManageable(String provider) {
    return '$provider nehlásí, kterou aplikaci vytvořil, takže přizpůsobení bota odsud později potřebuje token konfigurace aplikace.';
  }

  @override
  String get chatStepCreateApp =>
      'Vytvořit aplikaci z předvyplněné konfigurace';

  @override
  String chatStepCreateAppHint(String provider) {
    return 'Vyberte pracovní prostor v $provider a potvrďte.';
  }

  @override
  String get chatStepAppTokenHint =>
      'Basic information → app-level tokens, s rozsahem connections:write.';

  @override
  String get chatStepInstallHint =>
      'Install app → zkopírujte OAuth token uživatelského bota.';

  @override
  String get aboutAppVersion => 'Verze aplikace';

  @override
  String get aboutServerVersion => 'Připojený server';

  @override
  String get aboutRpcCatalog => 'Katalog RPC';

  @override
  String get aboutServerUnknown => 'Nenahlášeno';

  @override
  String get serverStaleTitle => 'Balený server je starší než tato aplikace';

  @override
  String serverStaleBody(String serverVersion, String appVersion) {
    return 'Běžící cc_server je $serverVersion, zatímco tato aplikace je $appVersion. Restartujte aplikaci, aby načetla nejnovější balené sestavení serveru.';
  }

  @override
  String get serverStaleRemoteTitle =>
      'Připojený server je starší než tato aplikace';

  @override
  String serverStaleRemoteBody(String serverVersion, String appVersion) {
    return 'Připojený cc_server je $serverVersion, zatímco tato aplikace je $appVersion. Aktualizujte server a restartujte jeho proces cc_server.';
  }

  @override
  String get updateCheckButton => 'Zkontrolovat aktualizace';

  @override
  String get updateChecking => 'Kontrola aktualizací…';

  @override
  String get updateUpToDate => 'Máte aktuální verzi';

  @override
  String get updateDeferredBusy =>
      'Aktualizace je připravená, ale nahrává se schůzka — výzva přijde po jejím skončení.';

  @override
  String get updateOpenedReleasesPage =>
      'Stránka vydání se otevřela v prohlížeči.';

  @override
  String get updateCheckFailed => 'Kontrola aktualizací selhala';

  @override
  String updateAvailableVersion(String version) {
    return 'Je dostupná verze $version.';
  }

  @override
  String get updateBannerTitle => 'Je dostupný nový Control Center';

  @override
  String get updateBannerRefresh => 'Obnovit';

  @override
  String get updateBlockedRecording =>
      'Obnovení je pozastaveno, dokud se nahrává schůzka — po skončení se znovu načte.';

  @override
  String get settingsScopeYou => 'Vy';

  @override
  String get settingsScopeWorkspace => 'Pracovní prostor';

  @override
  String get settingsScopeServer => 'Server';

  @override
  String get settingsProfile => 'Profil a identita';

  @override
  String get settingsYourDevices => 'Vaše zařízení';

  @override
  String get settingsWorkspaceGeneral => 'Obecné';

  @override
  String get settingsServerConnection => 'Připojení a stav';

  @override
  String get settingsModelProviders => 'Poskytovatelé modelů';

  @override
  String get settingsVoiceModels => 'Hlasové a schůzkové modely';

  @override
  String get settingsDiagnostics => 'Diagnostika a soukromí';

  @override
  String get settingsAbout => 'O aplikaci';

  @override
  String get settingsProfileDescription =>
      'Vaše jméno, e-mail a git identita v tomto pracovním prostoru. Přepnutí pracovního prostoru přepne tuto vrstvu; uživatelské jméno, přihlášení a zařízení zůstávají na vašem účtu v Vy → Profil.';

  @override
  String get settingsServerConnectionDescription =>
      'Ke kterému serveru tento klient mluví a jak se tento server sdílí (mDNS, tunely, relé).';

  @override
  String get settingsAboutDescription => 'Identita sestavení a aktualizace.';

  @override
  String get settingsDiagnosticsDescription =>
      'Izolace, indexování, synchronizace, protokolování a hlášení pádů této instalace.';

  @override
  String get settingsWorkspaceGeneralDescription =>
      'Zásady a konvence sdílené všemi v tomto pracovním prostoru.';

  @override
  String get settingsWorkspaceMeetingsDescription =>
      'Šablony poznámek a uložené hlasy pro schůzky v tomto pracovním prostoru.';

  @override
  String get settingsWorkspacePolicyLabel => 'Politika pracovního prostoru';

  @override
  String get settingsWorkspacePolicyDescription =>
      'Platí pro každého člena a každého agenta v tomto pracovním prostoru.';

  @override
  String get settingsSecretGlobsLabel => 'Vyloučení cest k tajemstvím';

  @override
  String get settingsSecretGlobsHelp =>
      'Jeden glob na řádek. Tyto cesty jsou skryté prohlížečům a hostům na površích s kódem, navíc k vestavěným výchozím.';

  @override
  String get settingsReviewConcurrencyLabel => 'Souběh kontrol';

  @override
  String get settingsReviewConcurrencyHelp =>
      'Kolik recenzentů se odešle paralelně, když není zadán explicitní počet.';

  @override
  String get settingsReviewLevelLabel => 'Úroveň kontroly';

  @override
  String get settingsReviewLevelHelp =>
      'Jak hluboko AI kontrola jde a kolik z toho, co najde, se nahlásí hned. Nic se nezahazuje — lehčí úroveň drobnější zjištění seskupí místo jejich vynechání.';

  @override
  String get reviewLevelLight => 'Lehká';

  @override
  String get reviewLevelBalanced => 'Vyvážená';

  @override
  String get reviewLevelThorough => 'Důkladná';

  @override
  String get reviewLevelLightHint =>
      'Jeden recenzent. Hned se nahlásí jen to, co podstatně záleží.';

  @override
  String get reviewLevelBalancedHint =>
      'Tři recenzenti pokrývající QA, architekturu a implementaci.';

  @override
  String get reviewLevelThoroughHint =>
      'Přidá specialisty na bezpečnost a výkon a nahlásí vše nalezené.';

  @override
  String get askAiReviewAtLevel => 'Kontrola na jiné úrovni';

  @override
  String get reviewFindingResolve => 'Opraveno';

  @override
  String get reviewFindingResolveHint =>
      'Označit toto zjištění jako opravené. Přestane se počítat proti kontrole.';

  @override
  String reviewConfirmerLabel(int number) {
    return 'Revizor $number';
  }

  @override
  String get reviewFindingDismiss => 'Zamítnout';

  @override
  String get reviewFindingDismissHint =>
      'Není to skutečný problém. Recenzenti tento vzor na budoucích PR přestanou hlásit.';

  @override
  String get reviewFindingReopen => 'Znovu otevřít';

  @override
  String get reviewFindingStatusUndoLabel => 'Stav zjištění';

  @override
  String get reviewFindingDismissTitle => 'Zamítnout toto zjištění';

  @override
  String get reviewFindingDismissReasonHint =>
      'Proč to neplatí? Recenzenti to budou číst.';

  @override
  String reviewFindingStatusFailed(String error) {
    return 'Zjištění se nepodařilo aktualizovat: $error';
  }

  @override
  String get reviewStaleTitle => 'Tato kontrola je zastaralá';

  @override
  String get reviewStaleBody =>
      'Pull request se od této kontroly posunul. Zjištění můžou ukazovat na kód, který už neexistuje.';

  @override
  String reviewStaleReviewedAt(String sha) {
    return 'Zkontrolováno u $sha';
  }

  @override
  String get reviewStaleRerun => 'Zkontrolovat znovu';

  @override
  String reviewStaleNotificationTitle(int prNumber) {
    return 'Zastaralá kontrola u #$prNumber';
  }

  @override
  String reviewStaleNotificationBody(String title) {
    return '$title má nové commity od poslední kontroly.';
  }

  @override
  String get reviewCategorySecurity => 'Bezpečnost';

  @override
  String get reviewCategoryStability => 'Stabilita';

  @override
  String get reviewCategoryDataIntegrity => 'Integrita dat';

  @override
  String get reviewCategoryCorrectness => 'Správnost';

  @override
  String get reviewCategoryPerformance => 'Výkon';

  @override
  String get reviewCategoryMaintainability => 'Udržovatelnost';

  @override
  String get reviewEffortQuickWin => 'Rychlá výhra';

  @override
  String get reviewEffortModerate => 'Střední';

  @override
  String get reviewEffortHeavyLift => 'Těžká práce';

  @override
  String get reviewProposedFix => 'Navržená oprava';

  @override
  String get reviewAiAgentPrompt => 'Prompt pro AI agenty';

  @override
  String get reviewCopyAiPrompt => 'Kopírovat prompt';

  @override
  String get settingsWorkspaceAdminOnly =>
      'Tyto položky můžou měnit jen admini pracovního prostoru.';

  @override
  String get settingsModelsTitle => 'Modely';

  @override
  String get settingsModelsDescription =>
      'Model a úsilí, které běh dostane, když nic nepojmenuje, a model, který používají krátké úkoly.';

  @override
  String get settingsModelsDefaultTitle => 'Výchozí model';

  @override
  String get settingsModelsDefaultDescription =>
      'Konverzace, uzly pipeline a plány, které nepojmenují model, běží s tímto. Konverzace ho může kdykoli změnit.';

  @override
  String get settingsModelsDefaultUnset => 'Nenastaveno';

  @override
  String get settingsModelsDefaultMissing =>
      'Bez výchozího modelu se běh, který model nepojmenuje, odmítne, dokud někdo nějaký nevybere.';

  @override
  String get settingsModelsSmallTaskTitle => 'Model pro krátké úkoly';

  @override
  String get settingsModelsSmallTaskDescription =>
      'Tituly, shrnutí a další krátké úkoly používají tento model. Automatický vybere rychlý model od poskytovatele výchozího modelu.';

  @override
  String get settingsModelsSmallTaskAutomatic => 'Automaticky';

  @override
  String get workspaceBudgetTitle => 'Měsíční rozpočet';

  @override
  String get workspaceBudgetDescription =>
      'Nejvíc, co mohou běhy tohoto pracovního prostoru stát v jednom kalendářním měsíci, počítáno v UTC.';

  @override
  String workspaceBudgetSpentOf(String spent, String limit, int percent) {
    return 'Utraceno $spent z $limit tento měsíc ($percent %)';
  }

  @override
  String workspaceBudgetSpentNoLimit(String spent) {
    return 'Tento měsíc utraceno $spent. Limit není nastaven.';
  }

  @override
  String get workspaceBudgetLimitLabel => 'Měsíční limit';

  @override
  String workspaceBudgetLimitInvalid(String max) {
    return 'Zadejte částku větší než nula, nejvýše $max.';
  }

  @override
  String get workspaceBudgetSave => 'Uložit limit';

  @override
  String get workspaceBudgetRemove => 'Odebrat limit';

  @override
  String get workspaceBudgetHardStopTitle =>
      'Pozastavit běhy bez dozoru na limitu';

  @override
  String get workspaceBudgetHardStopDescription =>
      'Když měsíční útrata dosáhne limitu, běhy, které se spustí bez psaní člověka (plány, cíle, odpovědi na pull requesty, hlášení z podřízených konverzací), čekají až 7 dní na vyšší limit nebo na další měsíc a agenti nemohou zakládat podřízené konverzace. Běhy, které už běží, dokončí se a zpráva, kterou člověk odešle, spustí běh. Když je vypnuto, dosažení limitu pouze zapíše upozornění.';

  @override
  String get workspaceBudgetBlockedTitle => 'Měsíční limit je dosažen';

  @override
  String get workspaceBudgetBlockedBody =>
      'Běhy bez zásahu člověka čekají a agenti nemohou zakládat podřízené konverzace. Zvyšte nebo zrušte limit, aby mohly pokračovat, nebo počkejte na další měsíc.';

  @override
  String get chatMyAccountsTitle => 'Propojené účty chatu';

  @override
  String get settingsServerSso => 'Jednotné přihlášení';

  @override
  String get settingsServerSsoDescription =>
      'Přihlášení SAML a OpenID Connect s provisionováním uživatelů';

  @override
  String get ssoProviderSaml => 'SAML';

  @override
  String get ssoProviderOidc => 'OpenID Connect';

  @override
  String get ssoEnabledDescription =>
      'Uživatelé se můžou přihlásit tímto poskytovatelem';

  @override
  String get ssoEnabledDescriptionOn =>
      'Přihlášení u tohoto poskytovatele je živé';

  @override
  String get ssoIdpMetadataLabel => 'XML metadat IdP';

  @override
  String get ssoIdpMetadataHint => 'vložte XML EntityDescriptor IdP';

  @override
  String get ssoEmailAttributeLabel => 'Atribut e-mailu';

  @override
  String get ssoDisplayNameAttributeLabel => 'Atribut zobrazovaného jména';

  @override
  String get ssoGroupsAttributeLabel => 'Atribut skupin';

  @override
  String get ssoIssuerLabel => 'URL vydavatele';

  @override
  String get ssoClientIdLabel => 'Client ID';

  @override
  String get ssoGroupsClaimLabel => 'Claim skupin';

  @override
  String get ssoAutoMemberLabel =>
      'Přidat uživatele do každého pracovního prostoru při prvním přihlášení';

  @override
  String get ssoAutoMemberDescription =>
      'Vypněte, pokud je k pracovnímu prostoru potřeba pozvánka';

  @override
  String get ssoAllowJitLabel =>
      'Provisionovat neznámé uživatele při prvním přihlášení';

  @override
  String get ssoAllowJitDescription =>
      'Vypněte a odmítnete uživatele bez existujícího účtu';

  @override
  String get ssoAllowIdpInitiatedLabel =>
      'Přijímat nevyžádané (IdP-iniciované) přihlášení';

  @override
  String get ssoAllowIdpInitiatedDescription =>
      'Jen pro portály IdP, které spouštějí aplikace přímo';

  @override
  String get ssoWantResponseSignedLabel =>
      'Vyžadovat podepsanou obálku odpovědi';

  @override
  String get ssoWantResponseSignedDescription =>
      'Podpisy assertion jsou vždy povinné';

  @override
  String get ssoTestConnectionButton => 'Otestovat připojení';

  @override
  String get ssoTestConnectionOk => 'Připojení funguje:';

  @override
  String get ssoCopySpMetadata => 'Kopírovat metadata SP';

  @override
  String get ssoCopySpMetadataDone => 'Metadata SP zkopírována do schránky';

  @override
  String get ssoSavedToast => 'Nastavení jednotného přihlášení uloženo';

  @override
  String get ssoUnavailable =>
      'Tento server nenabízí nastavení jednotného přihlášení. Aktualizujte binárku serveru a zkuste to znovu.';

  @override
  String get ssoScimCardTitle => 'Provisionování uživatelů (SCIM)';

  @override
  String get ssoScimDescription =>
      'Nasměrujte SCIM konektor identity poskytovatele na endpoint níže s bearer tokenem. Deprovisionování odvolá relace a přístup k pracovnímu prostoru během sekund. Server musí být pro IdP dosažitelný (tunel nebo veřejné URL).';

  @override
  String get ssoScimEndpoint => 'Endpoint SCIM';

  @override
  String get ssoScimEndpointUnknownOrigin =>
      'Nejprve nastavte veřejné URL serveru nebo zapněte tunel';

  @override
  String get ssoScimRegenerate => 'Znovu vygenerovat token';

  @override
  String get ssoScimRegenerateConfirm =>
      'Vygenerovat nový bearer token SCIM? Předchozí token okamžitě přestane fungovat.';

  @override
  String get ssoScimTokenTitle => 'Bearer token';

  @override
  String get ssoScimTokenPresent => 'Token je nastaven';

  @override
  String get ssoScimTokenAbsent =>
      'Zatím žádný token — vygenerujte jeden a zapněte SCIM';

  @override
  String get ssoScimTokenOnce => 'Token SCIM (zobrazen jednou)';

  @override
  String ssoSignInWith(String provider) {
    return 'Přihlásit se přes $provider';
  }

  @override
  String get ssoOpensBrowser => 'Otevře prohlížeč k dokončení přihlášení';

  @override
  String get ssoWaitingForBrowser =>
      'Čeká se, až prohlížeč dokončí přihlášení…';

  @override
  String get ssoBrowserOpenFailed =>
      'Prohlížeč se pro jednotné přihlášení nepodařilo otevřít';

  @override
  String get ssoUseManualPairing =>
      'Místo toho se přihlásit pozvánkou nebo párovacím klíčem';

  @override
  String get ssoHideManualPairing => 'Skrýt ruční párování';

  @override
  String get ssoClientIdHint => 'Veřejný (PKCE) klient — secret není potřeba';

  @override
  String get ssoClientSecretLabel => 'Client secret (volitelné)';

  @override
  String get ssoClientSecretHintUnset => 'Potřeba jen u důvěrných klientů IdP';

  @override
  String get ssoClientSecretHintSet =>
      'Secret je uložen — nechte prázdné a zůstane';

  @override
  String get ssoPairingToggle =>
      'Povolit ruční párování (kódy pozvánek a párovací klíče)';

  @override
  String get ssoPairingToggleDescription =>
      'Vypněte a připojování bude jen přes jednotné přihlášení — nová zařízení přijdou přes SSO; stávající zůstanou funkční';

  @override
  String get ssoPairConfirmTitle => 'Připojit k serveru?';

  @override
  String ssoPairConfirmBody(String server) {
    return 'Přišly přihlašovací údaje k $server, ale z této aplikace se přihlášení nespustilo. Připojit k tomuto serveru?';
  }

  @override
  String get ssoPairConfirmConnect => 'Připojit';

  @override
  String get ssoPairConfirmCancel => 'Ignorovat';

  @override
  String get forgeConnections => 'Hostování kódu';

  @override
  String get connect => 'Připojit';

  @override
  String get disconnect => 'Odpojit';

  @override
  String get notConnected => 'Nepřipojeno';

  @override
  String get checkingConnection => 'Kontrola připojení…';

  @override
  String forgeTokenTitle(String forge) {
    return 'Token $forge';
  }

  @override
  String get settingsAudio => 'Zvuk';

  @override
  String get settingsAudioDescription =>
      'Mikrofon, diktování, zjišťování schůzek a výstup soundscape.';

  @override
  String get audioDevicesSection => 'Zvuková zařízení';

  @override
  String get inputProfileSection => 'Vstupní profil';

  @override
  String get inputProfileVoiceIsolation => 'Izolace hlasu';

  @override
  String get inputProfileVoiceIsolationHint =>
      'Váš hlas je v popředí. Hudba, video a další zvuky kolem vás se před přepisem diktování a schůzek ztlumí.';

  @override
  String get inputProfileStudio => 'Studio';

  @override
  String get inputProfileStudioHint =>
      'Mikrofon bez jakéhokoli zpracování. Pro tichou místnost nebo mikrofon, který si zvuk čistí sám.';

  @override
  String get inputProfileCustom => 'Vlastní';

  @override
  String get inputProfileCustomHint => 'Zpracování si zvolíte sami.';

  @override
  String get inputProfileEchoCancellation => 'Potlačení ozvěny';

  @override
  String get inputProfileEchoCancellationHint =>
      'Odstraní z mikrofonu to, co tento počítač přehrává, takže video nebo hovor nebude zapsán jako vy.';

  @override
  String get inputProfileNoiseSuppression => 'Potlačení šumu';

  @override
  String get inputProfileNoiseSuppressionHint =>
      'Před přepisem ztlumí zvuky, které nejsou vaším hlasem.';

  @override
  String get voiceInputBehaviorSection => 'Diktování a schůzky';

  @override
  String get audioOutputDeviceTitle => 'Výstupní zařízení';

  @override
  String get audioOutputDefaultHint =>
      'Veškerý zvuk aplikace jde přes systémový výchozí výstup.';

  @override
  String get audioOutputGone =>
      'Vybrané výstupní zařízení už není připojené — dokud nevyberete jiné, použije se systémové výchozí.';

  @override
  String get reviewHubIntroBody =>
      'Agenti analyzují diff, zmapují oblasti změn a dospějí ke konsenzuálnímu verdiktu.';

  @override
  String get reviewHubAlreadyRunning =>
      'Pro tento pull request už běží kontrola';

  @override
  String reviewHubDeltaSummary(int resolved, int added, int open) {
    return 'Od poslední kontroly: $resolved vyřešeno · $added nových · $open stále otevřených';
  }

  @override
  String reviewHubDeltaPreviousSha(String sha) {
    return 'Naposledy zkontrolováno u $sha';
  }

  @override
  String reviewArtifactFixAll(int count) {
    return 'Poslat $count zjištění agentovi';
  }

  @override
  String reviewArtifactFixSelected(int count) {
    return 'Poslat $count vybraných agentovi';
  }

  @override
  String reviewArtifactCommentSelected(int count) {
    return 'Okomentovat $count vybraných';
  }

  @override
  String get webConnectStayConnected => 'Zůstat připojen na tomto zařízení';

  @override
  String get webConnectStayConnectedDetail =>
      'Zůstat připojen na tomto zařízení (uloží klíč v tomto prohlížeči)';

  @override
  String failedToCreateWorkspace(String error) {
    return 'Pracovní prostor se nepodařilo vytvořit: $error';
  }

  @override
  String committedRelative(String relative) {
    return 'commitnuto $relative';
  }

  @override
  String get newConversation => 'Nová konverzace';

  @override
  String get untitledConversation => 'Nepojmenovaná konverzace';

  @override
  String get conversationTitleOptionalHint =>
      'Volitelné — nechte prázdné a model názvu ho pojmenuje automaticky';

  @override
  String get contentSynthesizerUnavailable =>
      'Agent Content synthesizer chybí nebo nemá funkční runner';

  @override
  String get conversationTitleGenerate => 'Vygenerovat';

  @override
  String get conversationTitleNoMessages =>
      'Nejdřív pošlete zprávu. Název se generuje z ní.';

  @override
  String get conversationTitleGenerateFailed =>
      'Název se nepodařilo vygenerovat. Zkuste to znovu.';

  @override
  String get startThread => 'Začít vlákno';

  @override
  String get deleteSpaceConfirm =>
      'Smazat tento prostor? Všechny zprávy se ztratí.';

  @override
  String threadTabTitle(String title) {
    return 'Vlákno: $title';
  }

  @override
  String threadReplyCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count odpovědí',
      many: '$count odpovědí',
      few: '$count odpovědi',
      one: '1 odpověď',
    );
    return '$_temp0';
  }

  @override
  String threadLastReply(String time) {
    return 'Poslední odpověď $time';
  }

  @override
  String get signInAgain => 'Přihlásit se znovu';

  @override
  String get forgeSignInBannerTitle =>
      'Hostování kódu není v tomto pracovním prostoru připojeno';

  @override
  String get forgeSignInBannerBody =>
      'Přihlášení vypršelo nebo bylo odvoláno, případně tento pracovní prostor používá vlastní GitHub App. Pull requesty, revize a synchronizace repozitářů jsou pozastavené, dokud se nepřihlásíte.';

  @override
  String get forgeSignInBannerAction => 'Přihlásit se';

  @override
  String get ticketing => 'Ticketing';

  @override
  String get ticketingProviderHelp =>
      'Kde žijí vaše tickety. Místní je drží v Control Center.';

  @override
  String providerComingSoon(String provider) {
    return '$provider (brzy)';
  }

  @override
  String get ticketProviderLocal => 'Místní';

  @override
  String get providerApps => 'Aplikace poskytovatelů';

  @override
  String get providerAppsDescription =>
      'Aplikace, které si tento server sám zaregistroval u jednotlivých poskytovatelů. Lidé se přes ně přihlašují a běží na nich práce na pozadí, jako jsou webhooky, dotazování a synchronizace – nikdy na přihlášení konkrétního člověka.';

  @override
  String get providerAppId => 'ID aplikace';

  @override
  String get providerPrivateKey => 'Soukromý klíč';

  @override
  String get providerClientId => 'Client id';

  @override
  String get providerClientSecret => 'Client secret';

  @override
  String get providerCallbackUrl => 'Callback URL';

  @override
  String get providerAppFullyConfigured =>
      'Server může jednat jako on sám a lidé se můžou přihlásit.';

  @override
  String get providerAppServerOnly =>
      'Server může jednat jako on sám. Přidejte client id a secret, aby se lidé mohli přihlásit.';

  @override
  String get providerAppSignInOnly =>
      'Lidé se můžou přihlásit. Práce na pozadí spadne na jejich přihlašovací údaje.';

  @override
  String providerAppInstalledOn(String accounts) {
    return 'Přihlašovací údaje fungují. Nainstalováno na: $accounts';
  }

  @override
  String get couldNotOpenBrowser =>
      'Žádný prohlížeč se nepodařilo otevřít. Zkopírujte odkaz a přihlášení dokončete sami.';

  @override
  String get contextUsage => 'Využití kontextu';

  @override
  String get contextUsageFull => 'plné';

  @override
  String get contextUsageTokens => 'tokeny';

  @override
  String get contextSeeMore => 'Zobrazit více';

  @override
  String get contextSegmentSystemPrompt => 'Systémový prompt';

  @override
  String get contextSegmentRules => 'Pravidla';

  @override
  String get contextSegmentSkills => 'Dovednosti';

  @override
  String get contextSegmentToolDefinitions => 'Definice nástrojů';

  @override
  String get contextSegmentMcpTools => 'MCP a dynamické nástroje';

  @override
  String get contextSegmentDeferredTools => 'Nástroje načtené na vyžádání';

  @override
  String get contextSegmentSubagents => 'Podřízené konverzace';

  @override
  String get contextSegmentMemory => 'Paměť';

  @override
  String get contextSegmentConversation => 'Konverzace';

  @override
  String get contextSegmentRunner =>
      'Prompt spouštěče, nástroje a práce v tahu';

  @override
  String get contextUsageMeasured => 'Nahlášeno posledním voláním modelu';

  @override
  String get contextUsageEstimated => 'Odhad, dokud běh nenahlásí využití';

  @override
  String get contextExplorerTitle => 'Kontext';

  @override
  String get contextExplorerEverything => 'Všechno';

  @override
  String get contextExplorerSelectPart =>
      'Vyberte část a prohlédněte její obsah';

  @override
  String get contextExplorerUnavailable => 'Rozklad kontextu není k dispozici';

  @override
  String get contextRetry => 'Zopakovat';

  @override
  String get settingsFieldOptional => 'Volitelné';

  @override
  String get settingsFilterHint => 'Filtrovat tento seznam';

  @override
  String get settingsValueNotAvailable => 'Zatím není k dispozici';

  @override
  String get settingsNoEntriesYet => 'Zatím nic';

  @override
  String get settingsChangedBadge => 'Změněno';

  @override
  String get ssoConnectionCardDescription =>
      'Zvolte, jak se lidé k tomuto serveru přihlašují, a pak to připojení zapněte.';

  @override
  String get ssoUseSamlForSignIn => 'Použít SAML k přihlášení';

  @override
  String get ssoUseOidcForSignIn => 'Použít OpenID Connect k přihlášení';

  @override
  String get ssoSaveConnection => 'Uložit připojení';

  @override
  String get ssoStateLive => 'Živé';

  @override
  String get ssoStateConfiguredOff => 'Nastaveno, vypnuto';

  @override
  String get ssoStateOnIncomplete => 'Zapnuto, neúplné';

  @override
  String get ssoStateActive => 'Aktivní';

  @override
  String get ssoStateAllowed => 'Povoleno';

  @override
  String get ssoStateNoToken => 'Žádný token';

  @override
  String get ssoSummaryDirectorySync => 'Synchronizace adresáře';

  @override
  String get ssoSummaryManualPairing => 'Ruční párování';

  @override
  String get ssoNoMethodLiveNote =>
      'Žádná metoda přihlášení není živá. Nová zařízení se připojí pozvánkou nebo párovacím klíčem, dokud nenastavíte připojení a nezapnete ho.';

  @override
  String get ssoMethodSamlBlurb =>
      'Pro poskytovatele identity, kteří mluví SAML 2.0, například Okta, Entra ID nebo Google Workspace.';

  @override
  String get ssoMethodOidcBlurb =>
      'Pro poskytovatele identity, kteří mluví OpenID Connect. Obvykle jednodušší ze dvou na nastavení.';

  @override
  String get ssoGroupIdentityProvider => 'Poskytovatel identity';

  @override
  String get ssoGroupIdentityProviderSamlDescription =>
      'Odkud assertion přicházejí a jak je tento server ověřuje.';

  @override
  String get ssoGroupIdentityProviderOidcDescription =>
      'Kterému vydavateli tento server důvěřuje a jako který klient se autentizuje.';

  @override
  String get ssoSpEntityIdShortLabel => 'SP entity ID';

  @override
  String get ssoSpEntityIdDescription =>
      'Nechte prázdné a odvodí se z URL serveru.';

  @override
  String get ssoIssuerDescription =>
      'Základní URL, které servíruje discovery dokument poskytovatele.';

  @override
  String get ssoSecretStored => 'Uloženo';

  @override
  String get ssoGroupHandoff => 'Co váš poskytovatel identity potřebuje';

  @override
  String get ssoGroupHandoffDescription =>
      'Vložte je do aplikace, kterou jste u poskytovatele vytvořili.';

  @override
  String get ssoOriginUnknownTitle => 'Tento server nezná své veřejné URL';

  @override
  String get ssoOriginUnknownBody =>
      'URL přihlášení a callback se z něj skládají, takže poskytovatel tento server nedosáhne, dokud jedno nenastavíte. Přidejte veřejné URL nebo zapněte tunel pod Server → Připojení.';

  @override
  String get ssoAcsUrlLabel => 'URL assertion consumer service (ACS)';

  @override
  String get ssoAcsUrlDescription =>
      'Kam poskytovatel POSTuje podepsanou assertion.';

  @override
  String get ssoSpEntityIdResolvedLabel => 'Entity ID poskytovatele služby';

  @override
  String get ssoMetadataUrlLabel => 'URL metadat SP';

  @override
  String get ssoMetadataUrlDescription =>
      'Poskytovatelé, kteří importují metadata, je můžou stáhnout odtud.';

  @override
  String get ssoRedirectUriLabel => 'Redirect URI';

  @override
  String get ssoRedirectUriDescription =>
      'Přidejte toto k povoleným redirect URI aplikace poskytovatele.';

  @override
  String get ssoSignInUrlLabel => 'URL přihlášení';

  @override
  String get ssoSignInUrlDescription =>
      'Sem posílejte lidi, aby zahájili jednotné přihlášení.';

  @override
  String get ssoGroupAttributeMapping => 'Mapování atributů';

  @override
  String get ssoGroupAttributeMappingDescription =>
      'Který claim nese každé pole. Výchozí ponechte, pokud je poskytovatel nepřejmenoval.';

  @override
  String get ssoGroupAccess => 'Přístup a role';

  @override
  String get ssoGroupAccessDescription =>
      'Co smí ten, kdo se úspěšně přihlásí.';

  @override
  String get ssoDefaultRoleShortLabel => 'Výchozí role';

  @override
  String get ssoDefaultRoleDescription =>
      'Dostane ji kdokoli, jehož skupiny se neshodují s mapováním níže.';

  @override
  String get ssoRoleMapShortLabel => 'Mapování skupiny na roli';

  @override
  String get ssoRoleMapDescription =>
      'Platí první shodující se skupina. Vlastníka takto udělit nelze.';

  @override
  String get ssoRoleMapGroupHint => 'Název skupiny od poskytovatele';

  @override
  String get ssoRoleMapAdd => 'Přidat mapování';

  @override
  String get ssoRoleMapEmpty =>
      'Žádná mapování — všichni dostanou výchozí roli.';

  @override
  String get ssoClockSkewShortLabel => 'Odchylka hodin';

  @override
  String get ssoClockSkewDescription =>
      'Sekundy tolerance u časových razítek assertion. 90 vyhoví většině poskytovatelů.';

  @override
  String get ssoScimGenerate => 'Vygenerovat token';

  @override
  String get ssoScimTokenOnceBody =>
      'Zkopírováno do schránky. Zobrazí se jednou a nelze ho obnovit, takže ho teď vložte k poskytovateli.';

  @override
  String get ssoPairingCardTitle => 'Ruční párování';

  @override
  String get ssoPairingCardDescription =>
      'Druhá cesta na tento server: kódy pozvánek a párovací klíče, pro zařízení, která nejdou přes jednotné přihlášení.';

  @override
  String settingsCountOfTotal(int count, int total) {
    return '$count z $total';
  }

  @override
  String get providersNoneConnectedNote =>
      'Žádný poskytovatel není připojen, takže vestavěný runtime agenta nemá na čem běžet. Přidejte API klíč nebo se k jednomu níže přihlaste.';

  @override
  String get providersFilterHint => 'Filtrovat poskytovatele';

  @override
  String get providersNoneMatch => 'Nic neodpovídá tomuto filtru';

  @override
  String get providerDeniedHereTitle => 'V tomto pracovním prostoru zakázáno';

  @override
  String get providerDeniedHereBody =>
      'Agenti tady tohoto poskytovatele nemůžou použít, i když je připojen. Ostatní pracovní prostory zůstanou nedotčené.';

  @override
  String get providerNeedsSignIn =>
      'Přihlaste se a použijte tohoto poskytovatele';

  @override
  String get providerNeedsApiKey =>
      'Přidejte API klíč a použijte tohoto poskytovatele';

  @override
  String get providerApiKeyLabel => 'API klíč';

  @override
  String get providerGenerationDefaults => 'Výchozí poskytovatele';

  @override
  String get providerNoModelsYet =>
      'Zatím nejsou nahlášeny žádné modely. Připojte poskytovatele a synchronizujte.';

  @override
  String get providerModelsFilterHint => 'Filtrovat modely';

  @override
  String get adaptersNoneReadyNote =>
      'Na tomto stroji nebyl nalezen žádný katalogový CLI runner. Nainstalujte jeden a obnovte.';

  @override
  String get adaptersFilterHint => 'Filtrovat runnery';

  @override
  String get adaptersLaunchGroup => 'Spuštění';

  @override
  String get adaptersLaunchGroupDescription =>
      'Co tento runner dostane, když ho agent spustí. Můžete to nastavit ještě před instalací CLI.';

  @override
  String get adaptersEnvNone => 'Nic nastaveno';

  @override
  String adaptersEnvCount(int count) {
    return '$count nastaveno';
  }

  @override
  String get adapterArgumentsDescription =>
      'Připojí se k příkazové řádce runneru při každém spuštění.';

  @override
  String get settingsStateFailed => 'Selhalo';

  @override
  String get providerAppsGroupServer => 'Jednání jako server';

  @override
  String get providerAppsGroupServerDescription =>
      'Používají pracovní prostory, které se řídí přihlašovacími aplikacemi tohoto serveru. Pracovní prostor s vlastními aplikacemi nastaví svou App v sekci Pracovní prostor → Integrace.';

  @override
  String get providerAppsGroupPrConversations => 'Konverzace pull requestů';

  @override
  String get providerAppsGroupPrConversationsDescription =>
      'Jak mohou vývojáři s tímto serverem komunikovat na GitHubu v pracovních prostorech, které se řídí tímto serverem. Pracovní prostor s vlastními aplikacemi má vlastního bota v sekci Pracovní prostor → Integrace. Funguje bez webhooku nebo veřejné adresy, server se dotazuje sám.';

  @override
  String get providerAppBotLogin => 'Přihlášení bota';

  @override
  String get providerAppBotLoginEmpty =>
      'Otestujte připojení a vyřešte přihlášení bota.';

  @override
  String get providerAppAskOnGitHub => 'Ptaní na GitHub';

  @override
  String get providerAppAskOnGitHubHint =>
      'Zmiňte přihlášení bota výše v komentáři pull requestu — přípona [bot] je volitelná — a požádejte o kontrolu nebo položte otázku, odpovězte v jeho vláknech kontroly, nebo přidejte štítek `ai-review` a požádejte o kontrolu.';

  @override
  String get providerAppsGroupSignIn => 'Přihlašování lidí';

  @override
  String get providerAppsGroupSignInDescription =>
      'Umožní každému členovi připojit vlastní účet a získat vlastní přihlašovací údaje.';

  @override
  String get providerAppCapActsAsServer => 'Jedná jako server';

  @override
  String get providerAppCapSignsIn => 'Přihlašuje lidi';

  @override
  String get portLabel => 'Port';

  @override
  String get mcpBridgedToolsLabel => 'Nástroje';

  @override
  String get guardrailFamilyFiles => 'Soubory';

  @override
  String get guardrailFamilyGit => 'Git a pull requesty';

  @override
  String get guardrailFamilyMachine => 'Stroj a síť';

  @override
  String get guardrailFamilyControl => 'Tajemství a pracovní prostor';

  @override
  String get guardrailScopeFieldLabel => 'Úprava pravidel pro';

  @override
  String get guardrailScopeFieldDescription =>
      'Užší rozsah vyhraje nad širším. Pravidla nastavená tady platí navíc ke zděděným.';

  @override
  String get guardrailClearAllHere => 'Vymazat vše';

  @override
  String get guardrailFamilyCommands => 'Příkazy';

  @override
  String get guardrailStandingApproval => 'Schválení na čas';

  @override
  String guardrailEntryAllow(String what) {
    return 'Povoleno: $what';
  }

  @override
  String guardrailEntryPrompt(String what) {
    return 'Nejdřív se zeptat: $what';
  }

  @override
  String guardrailEntryDeny(String what) {
    return 'Zakázáno: $what';
  }

  @override
  String guardrailCoversBranches(String patterns) {
    return 'větve $patterns';
  }

  @override
  String guardrailCoversPaths(String patterns) {
    return 'cesty $patterns';
  }

  @override
  String guardrailCoversHosts(String patterns) {
    return 'hostitelé $patterns';
  }

  @override
  String guardrailCoversCommands(String patterns) {
    return 'příkazy $patterns';
  }

  @override
  String guardrailCoversTools(String names) {
    return 'nástroje $names';
  }

  @override
  String guardrailCoversCommandPrefix(String prefix) {
    return 'příkazy začínající na $prefix';
  }

  @override
  String guardrailCoversMaxCount(String count) {
    return 'nejvýše $count najednou';
  }

  @override
  String guardrailCoversMaxCents(String amount) {
    return 'nejvýše $amount centů';
  }

  @override
  String get guardrailCoversEverything => 'každá akce tohoto druhu';

  @override
  String guardrailEntryGivenBy(String name) {
    return 'od $name';
  }

  @override
  String guardrailEntryEnds(String time) {
    return 'končí $time';
  }

  @override
  String get guardrailEntryNoEnd => 'dokud nebude odvoláno';

  @override
  String guardrailRevokeEntry(String entry) {
    return 'Odvolat: $entry';
  }

  @override
  String get guardrailRevokeFailed => 'Nepodařilo se odvolat. Zkuste to znovu.';

  @override
  String get guardrailEntryInactive => 'bez účinku, když je nastaveno Zakázat';

  @override
  String guardrailClassPartlyAllowed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Povoleno v $count případech uvedených níže',
      many: 'Povoleno v $count případech uvedených níže',
      few: 'Povoleno v $count případech uvedených níže',
      one: 'Povoleno v $count případě uvedeném níže',
    );
    return '$_temp0';
  }

  @override
  String guardrailStandingFromWorkspace(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count schválení na čas pro celý pracovní prostor se zde také uplatní.',
      many:
          '$count schválení na čas pro celý pracovní prostor se zde také uplatní.',
      few:
          '$count schválení na čas pro celý pracovní prostor se zde také uplatní.',
      one:
          '$count schválení na čas pro celý pracovní prostor se zde také uplatní.',
    );
    return '$_temp0';
  }

  @override
  String guardrailStandingInNarrowerScopes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count schválení na čas je nastaveno pro jednotlivé prostory nebo agenty. Vyberte nahoře «Prostor» nebo «Agent», abyste je viděli.',
      many:
          '$count schválení na čas je nastaveno pro jednotlivé prostory nebo agenty. Vyberte nahoře «Prostor» nebo «Agent», abyste je viděli.',
      few:
          '$count schválení na čas jsou nastavena pro jednotlivé prostory nebo agenty. Vyberte nahoře «Prostor» nebo «Agent», abyste je viděli.',
      one:
          '$count schválení na čas je nastaveno pro jeden prostor nebo agenta. Vyberte nahoře «Prostor» nebo «Agent», abyste je viděli.',
    );
    return '$_temp0';
  }

  @override
  String get sandboxingCardLabel => 'Sandboxing';

  @override
  String get sandboxingCardDescription =>
      'Zda práce agenta běží izolovaně od tohoto hostitele a co izolovaný agent ještě může dosáhnout.';

  @override
  String get sandboxBackendNoneActive => 'Hostitel, bez izolace';

  @override
  String get sandboxSummaryHost => 'Hostitel';

  @override
  String get sandboxGroupIsolation => 'Izolace';

  @override
  String get sandboxGroupIsolationDescription =>
      'Kde se procesy agenta a zápisy souborů skutečně dějí.';

  @override
  String get sandboxGroupAgentActions => 'Co smí agenti dělat';

  @override
  String get sandboxGroupAgentActionsDescription =>
      'Zda je odeslání na remote, otevření pull requestu a přístup k síti povolen, vyžaduje dotaz nebo je zakázán, se nastavuje v oprávněních agentů.';

  @override
  String get sandboxBackendFieldDescription =>
      'Auto vybere nejsilnější, který tento hostitel podporuje. Připněte jeden, aby se pod vámi neměnil.';

  @override
  String get sandboxSummaryInForce => 'V platnosti';

  @override
  String get rigsInstallHintLabel => 'Jak to nainstalovat';

  @override
  String get rigsStarting => 'Spouštění';

  @override
  String get rigsResidentMemory => 'Rezidentní paměť';

  @override
  String get notInstalledLabel => 'Není nainstalováno';

  @override
  String ssoOtherKindUnsaved(String method) {
    return '$method má neuložené změny';
  }

  @override
  String get collapseComment => 'Sbalit komentář';

  @override
  String get expandComment => 'Rozbalit komentář';

  @override
  String get suggestedChange => 'Navržená změna';

  @override
  String get emptyComment => 'Prázdný komentář';

  @override
  String repliesCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count odpovědí',
      many: '$count odpovědí',
      few: '$count odpovědi',
      one: '1 odpověď',
    );
    return '$_temp0';
  }

  @override
  String diffFileUnresolvedConversations(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nevyřešených konverzací',
      many: '$count nevyřešených konverzací',
      few: '$count nevyřešené konverzace',
      one: '1 nevyřešená konverzace',
    );
    return '$_temp0';
  }

  @override
  String get pendingReview => 'Čekající kontrola';

  @override
  String failedToResolveConversation(String error) {
    return 'Konverzaci se nepodařilo aktualizovat: $error';
  }

  @override
  String get addSingleComment => 'Přidat jeden komentář';

  @override
  String get addToReview => 'Přidat ke kontrole';

  @override
  String get startAReview => 'Zahájit kontrolu';

  @override
  String get commentModeAgent => 'Agent';

  @override
  String get commentModeComment => 'Komentář';

  @override
  String get commentModeReview => 'Kontrola';

  @override
  String get commentDestination => 'Cíl komentáře';

  @override
  String get commentHintAgent => 'Poslat agentovi…';

  @override
  String get commentHintReview => 'Přidat ke kontrole…';

  @override
  String get reviewNeedsABody =>
      'Nejprve napište shrnutí nebo zařaďte inline komentář';

  @override
  String get reviewSubmitted => 'Kontrola odeslána';

  @override
  String get finishYourReview => 'Dokončit kontrolu';

  @override
  String get commentVerdict => 'Komentář';

  @override
  String pendingCommentsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count čekajících komentářů',
      many: '$count čekajících komentářů',
      few: '$count čekající komentáře',
      one: '1 čekající komentář',
    );
    return '$_temp0';
  }

  @override
  String andNMore(int count) {
    return 'a $count dalších';
  }

  @override
  String get queuedCommentHint =>
      'Tento komentář se odešle, až odešlete kontrolu.';

  @override
  String commentOnLinesRange(int start, int end) {
    return 'Řádky $start až $end';
  }

  @override
  String get claudeAccountsTitle => 'Účty Claude Code';

  @override
  String get claudeAccountsDescription =>
      'Každý účet je samostatné přihlášení Claude Code. Běhy používají účty připojené níže, v tomto pořadí.';

  @override
  String get claudeAccountsEmpty => 'Zatím žádné účty';

  @override
  String get claudeAccountAdd => 'Přidat účet';

  @override
  String get claudeAccountSignIn => 'Přihlásit se';

  @override
  String get claudeAccountSignInAgain => 'Přihlásit se znovu';

  @override
  String get claudeAccountSignInHint =>
      'Spusťte toto v terminálu na serveru. Otevře prohlížeč k dokončení přihlášení a zapíše přihlašovací údaje do adresáře tohoto účtu.';

  @override
  String get claudeAccountSignedOut => 'Odhlášeno';

  @override
  String get claudeAccountExpired => 'Přihlášení vypršelo';

  @override
  String claudeAccountExpiredDetail(String when) {
    return 'Přihlášení vypršelo v $when. Přihlaste se znovu a tento účet použijte.';
  }

  @override
  String get claudeAccountMakeDefault => 'Nastavit jako výchozí';

  @override
  String get claudeAccountDefault => 'Výchozí';

  @override
  String claudeAccountRemoveConfirm(String label) {
    return 'Odebrat $label?';
  }

  @override
  String get claudeAccountRemoveDetail =>
      'Tím se účet odhlásí a smaže se jeho adresář na serveru. Samotné přihlášení to neovlivní.';

  @override
  String claudeAccountStatusUnknown(String error) {
    return 'Tento účet se nepodařilo zkontrolovat: $error';
  }

  @override
  String claudeAccountUsedPercent(String percent) {
    return 'využito $percent %';
  }

  @override
  String get accountPoolStrategy => 'Rotace';

  @override
  String get accountPoolPinned => 'Připnuto';

  @override
  String get accountPoolRoundRobin => 'Round robin';

  @override
  String get accountPoolSerial => 'Jeden po druhém';

  @override
  String get accountPoolPinnedHint =>
      'Vždy začít na prvním účtu. Ostatní zůstanou jako záloha, pokud selže.';

  @override
  String get accountPoolRoundRobinHint =>
      'Rozložit běhy mezi účty a při každém odeslání přejít na další.';

  @override
  String get accountPoolSerialHint =>
      'Vyčerpat první účet, než se sáhne na další.';

  @override
  String get accountPoolMoveUp => 'Posunout nahoru';

  @override
  String get accountPoolMoveDown => 'Posunout dolů';

  @override
  String get accountPoolUsingAll =>
      'Zatím nic není připojeno — použijí se všechny účty, v tomto pořadí.';

  @override
  String accountPoolCoolingOff(String when) {
    return 'mimo kvótu do $when';
  }

  @override
  String get accountPoolSignedOut => 'odhlášeno';

  @override
  String get accountPoolExpired => 'přihlášení vypršelo';

  @override
  String accountPoolLoadFailed(String error) {
    return 'Rotaci se nepodařilo načíst: $error';
  }

  @override
  String get providerSignedInAccount => 'přihlášený účet';

  @override
  String failedToPostReply(String error) {
    return 'Odpověď se nepodařilo odeslat: $error';
  }

  @override
  String failedToPostComment(String error) {
    return 'Komentář se nepodařilo odeslat: $error';
  }

  @override
  String commentOnLine(int line) {
    return 'Řádek $line';
  }

  @override
  String get viewInDiff => 'Zobrazit v diffu';

  @override
  String get subscriptionUsagePreviousAccount => 'Předchozí účet';

  @override
  String get subscriptionUsageNextAccount => 'Další účet';

  @override
  String inReplyTo(String path) {
    return 'V odpovědi na $path';
  }

  @override
  String get subscriptionUsageNoneReported =>
      'Pro tento účet není nahlášeno žádné využití.';

  @override
  String get subscriptionUsageCredits => 'Kredity';

  @override
  String get subscriptionUsageBalance => 'Zůstatek na účtu';

  @override
  String subscriptionUsageBalanceLeft(String amount) {
    return '$amount zbývá';
  }

  @override
  String get reviewHubStaticRule => 'Statické pravidlo';

  @override
  String get reviewHubStarted => 'Kontrola spuštěna';

  @override
  String reviewHubStaticRuleTooltip(String rule) {
    return 'Nalezeno deterministickým pravidlem ($rule) na řádku, který tento pull request přidává — ne recenzentem-agentem.';
  }

  @override
  String get prReviewArtifactTab => 'Kontrola PR';

  @override
  String get prReviewRunning => 'Kontrola tohoto pull requestu…';

  @override
  String get prReviewStarting => 'Spouštění kontroly…';

  @override
  String get prReviewStartingBody =>
      'Příprava worktree tohoto pull requestu. Recenzenti startují, jakmile bude připravený.';

  @override
  String get prReviewFailed => 'Kontrola selhala.';

  @override
  String get prReviewRerunning => 'Opakovaná kontrola…';

  @override
  String get prReviewNoOpenFindings => 'Žádná otevřená zjištění';

  @override
  String prReviewOpenFindings(int count) {
    return '$count otevřených zjištění';
  }

  @override
  String subscriptionUsageSpend(String used, String limit) {
    return '$used z $limit';
  }

  @override
  String reviewCommentsPosted(int posted, int skipped, int failed) {
    return 'Odesláno $posted komentář(ů) jako bot. $skipped přeskočeno (žádná kotva souboru), $failed selhalo.';
  }

  @override
  String reviewFindingsOutOfDiff(int count, String files) {
    return '$count zjištění cílí na kód, který tento pull request nemění ($files). GitHub přijímá inline komentáře jen na diff.';
  }

  @override
  String get reviewNoFindingsTitle => 'Zatím žádná zjištění kontroly';

  @override
  String get reviewNoFindingsHint =>
      'Zjištění se tu objeví, jak je agenti odešlou.';

  @override
  String reviewShowDismissed(int count) {
    return 'Zobrazit $count zamítnutých';
  }

  @override
  String reviewHideDismissed(int count) {
    return 'Skrýt $count zamítnutých';
  }

  @override
  String reviewDisagreementsDetected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Zjištěno $count nesouhlasů recenzentů',
      many: 'Zjištěno $count nesouhlasů recenzentů',
      few: 'Zjištěny $count nesouhlasy recenzentů',
      one: 'Zjištěn 1 nesouhlas recenzentů',
    );
    return '$_temp0';
  }

  @override
  String get reviewFilterKind => 'Druh';

  @override
  String get reviewFilterStatus => 'Stav';

  @override
  String get reviewKindBug => 'Chyba';

  @override
  String get reviewKindSuggestion => 'Návrh';

  @override
  String get reviewKindRecommendation => 'Doporučení';

  @override
  String get reviewKindQuestion => 'Otázka';

  @override
  String get reviewKindTicket => 'Ticket';

  @override
  String get spaceAllPrsMerged =>
      'Všechny požadavky na začlenění v tomto prostoru byly sloučeny. Chcete tento prostor archivovat?';

  @override
  String get spaceKeepAfterMerge => 'Ne, ponechat tento prostor';

  @override
  String get spaceKeepAfterMergeHint =>
      'Na tento prostor se vás už znovu ptát nebudeme.';

  @override
  String get archiveSpace => 'Archivovat prostor';

  @override
  String get archivedSpaces => 'Archivované prostory';

  @override
  String get archivedSpacesEmpty => 'Žádné archivované prostory';

  @override
  String get restoreSpace => 'Obnovit';

  @override
  String get archivedConversations => 'Archivované konverzace';

  @override
  String get archivedConversationsEmpty => 'Žádné archivované konverzace';

  @override
  String get restoreConversation => 'Obnovit';

  @override
  String archivedWhen(String time) {
    return 'Archivováno $time';
  }

  @override
  String get deleteSpacePermanently => 'Smazat trvale';

  @override
  String get renameSpace => 'Přejmenovat prostor';

  @override
  String get renameConversation => 'Přejmenovat konverzaci';

  @override
  String get spaceActions => 'Akce prostoru';

  @override
  String get editSpaceRepos => 'Upravit repozitáře';

  @override
  String get editSpaceReposTitle => 'Repozitáře prostoru';

  @override
  String get editSpaceReposWarning =>
      'Přidání repozitáře ho checkne do tohoto prostoru; odebrání smaže jeho složku.';

  @override
  String get newSkill => 'Nová dovednost';

  @override
  String get newItemAction => 'Nový';

  @override
  String get zoomIn => 'Přiblížit';

  @override
  String get zoomOut => 'Oddálit';

  @override
  String get resetZoom => 'Obnovit přiblížení';

  @override
  String get imageHostedOnGitHub => 'Obrázek hostovaný na GitHub';

  @override
  String get imageOpenExternally => 'Obrázek · otevřít externě';

  @override
  String get memoryScopeAll => 'Všechny rozsahy';

  @override
  String get memoryScopeWorkspace => 'Celý pracovní prostor';

  @override
  String get memoryScopeFilterLabel => 'Filtrovat podle rozsahu';

  @override
  String memoryScopeRepoTooltip(String repo) {
    return 'Rozsah omezen na repozitář $repo';
  }

  @override
  String get toolScreenshot => 'Snímek obrazovky od agenta';

  @override
  String get toolImageUnavailable => 'Obrázek není k dispozici';

  @override
  String toolImagesUnavailable(int count) {
    return '$count obrázků není k dispozici';
  }

  @override
  String get shakeUnavailable => 'Protřepání na tomto serveru není k dispozici';

  @override
  String get shakeNothing => 'Není co protřepat — nedávné tahy jsou chráněné';

  @override
  String shakeDone(int tokens) {
    return 'Uvolněno asi $tokens tokenů';
  }

  @override
  String get compactionDivider => 'Zkomprimováno';

  @override
  String compactionDividerCount(int count) {
    return 'Zkomprimováno · sbaleno $count zpráv';
  }

  @override
  String get composerDropToAttach => 'Pusťte pro přiložení';

  @override
  String get composerAttachmentUploading => 'Nahrávání…';

  @override
  String get composerAttachmentReady => 'Připraveno';

  @override
  String get composerAttachmentUploadFailed => 'Nahrávání se nezdařilo';

  @override
  String composerAttachmentTooLarge(String limit) {
    return 'Soubor překračuje limit $limit';
  }

  @override
  String get composerAttachmentUnreadable => 'Tento soubor nelze přečíst';

  @override
  String get composerAttachmentWaitForUploads =>
      'Počkejte, až se přílohy nahrají';

  @override
  String get composerAttachmentResolveFailures =>
      'Před odesláním neúspěšné přílohy nahrajte znovu nebo odeberte';

  @override
  String get attachmentUnavailable => 'Příloha není k dispozici';

  @override
  String get attachmentUnavailableDetail =>
      'Tato příloha už není v paměti. Přiložte ji znovu a uvidíte náhled.';

  @override
  String get attachmentPreviewFailed => 'Tento soubor se nepodařilo otevřít';

  @override
  String get attachmentPreviewUnsupported =>
      'Pro tento typ souboru není náhled';

  @override
  String get attachmentTooLargeToPreview => 'Příliš velké k náhledu';

  @override
  String get attachmentOpenExternally => 'Otevřít ve výchozí aplikaci';

  @override
  String get asideEmpty => 'Zatím není z čeho vycházet';

  @override
  String get asideFailed => 'Odpověď se nepodařilo získat';

  @override
  String get handoffTitle => 'Předání';

  @override
  String get asideTitle => 'Vedlejší otázka';

  @override
  String get attachFilesOrDrop => 'Přiložit soubory — nebo je sem pusťte';

  @override
  String composerExpand(String shortcut) {
    return 'Rozbalit editor ($shortcut)';
  }

  @override
  String composerCollapse(String shortcut) {
    return 'Sbalit editor ($shortcut)';
  }

  @override
  String get guidedGoalTitle => 'Zpřesnit cíl';

  @override
  String get guidedGoalIntro =>
      'Agent pracující bez dohledu musí přesně vědět, kdy je hotovo. Nejdřív pár otázek.';

  @override
  String get guidedGoalAnswerHint => 'Vaše odpověď';

  @override
  String get guidedGoalNext => 'Další';

  @override
  String get guidedGoalStart => 'Spustit cíl';

  @override
  String get guidedGoalSkip => 'Přeskočit a spustit jak je napsáno';

  @override
  String guidedGoalStillMissing(String items) {
    return 'Stále nespecifikováno: $items';
  }

  @override
  String get conversationTreeTitle => 'Strom konverzace';

  @override
  String conversationTreeBranches(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count větví',
      many: '$count větví',
      few: '$count větve',
      one: '1 větev',
    );
    return '$_temp0';
  }

  @override
  String get conversationTreeSwitch => 'Pokračovat odtud';

  @override
  String get conversationTreeFork => 'Rozvětvit do nové konverzace';

  @override
  String get conversationTreeCurrent => 'Na této větvi';

  @override
  String get conversationTreeEmpty => 'Zatím nic';

  @override
  String get conversationTreeForked => 'Rozvětveno do nové konverzace';

  @override
  String get conversationTreeSwitched => 'Teď se pokračuje od té zprávy';

  @override
  String exportSaved(String path) {
    return 'Uloženo do $path';
  }

  @override
  String get exportFailed => 'Export se nepodařilo zapsat';

  @override
  String get dumpCopied => 'Přepis zkopírován do schránky';

  @override
  String get messageQueueHint => 'Pište dál a zařaďte následné změny';

  @override
  String get steerNow => 'Usměrnit';

  @override
  String get steerForce => 'Zastavit a odeslat';

  @override
  String get steeringQueueLabel => 'Zařazené usměrňující zprávy';

  @override
  String get steeringDeliverUnavailable =>
      'Žádný běžící agent to teď nemůže přijmout — zůstane ve frontě.';

  @override
  String get reorderSteeringCard => 'Změnit pořadí zařazené zprávy';

  @override
  String get editSteeringCard => 'Upravit zařazenou zprávu';

  @override
  String get deleteSteeringCard => 'Smazat zařazenou zprávu';

  @override
  String get steeringBadge => 'Usměrněno';

  @override
  String get settingsSandboxLabel => 'Sandbox';

  @override
  String get sandboxExecGrantsTitle => 'Povolení spustitelných souborů';

  @override
  String get sandboxExecGrantsSubtitle =>
      'Programy, které agenti smí spouštět ze své pracovní kopie vašich repozitářů. Každou položku jste schválili, když se sandbox zeptal.';

  @override
  String get sandboxExecGrantsEmpty =>
      'Zatím žádná rozhodnutí. Zeptáme se, až agent bude poprvé potřebovat spustit program ze své pracovní kopie.';

  @override
  String get sandboxExecGrantRevoke => 'Odvolat';

  @override
  String get sandboxExecGrantAllowed => 'Povoleno';

  @override
  String get sandboxExecGrantBlocked => 'Blokováno';

  @override
  String get sandboxExecGrantRevokeConfirmTitle => 'Odvolat toto rozhodnutí?';

  @override
  String get sandboxExecGrantRevokeConfirmBody =>
      'Příště, až agent bude potřebovat spustit program z této kopie, se zeptáme znovu.';

  @override
  String get sandboxExecGrantsSearchHint => 'Hledat cesty';

  @override
  String get sandboxExecGrantsNoMatch =>
      'Vašemu hledání neodpovídá žádné povolení';

  @override
  String get demoBadgeLabel => 'Demo';

  @override
  String get demoFilePickerTitle => 'Soubory dema';

  @override
  String get demoFilePickerBody =>
      'Demo nahrávání předstírá: vyberte kterýkoli a přiloží se ke zprávě, aniž by se sahalo na disk.';

  @override
  String get demoFilePickerAttach => 'Přiložit';

  @override
  String get demoReadOnlySave => 'V demu jen pro čtení';

  @override
  String get demoBadgeTooltip =>
      'Prohlížíte demo. Data jsou fiktivní a agenti jsou skriptovaní.';

  @override
  String get demoFirstRunTitle => 'Jste v živém demu';

  @override
  String demoFirstRunBody(int minutes) {
    return 'Tohle je skutečná aplikace na skutečném kódu — vymyšlená jsou jen data. Agenti streamují skutečné běhy ze skriptu, takže nic nedojde k modelu a nic neběží na stroji. Váš pracovní prostor je jen váš a po $minutes minutách zmizí.';
  }

  @override
  String get demoFirstRunDismiss => 'Rozumím';

  @override
  String get demoTourTitle => 'Kam se podívat nejdřív';

  @override
  String get demoTourSubtitle =>
      'Čtyři místa, která ukazují, co aplikace skutečně dělá.';

  @override
  String get demoTourSkip => 'Přeskočit';

  @override
  String get demoTourStarRepo => 'Označit hvězdou na GitHub';

  @override
  String get demoTourOpen => 'Otevřít';

  @override
  String get demoTourSpacesTitle => 'Mluvit s agentem';

  @override
  String get demoTourSpacesBody =>
      'Pošlete zprávu v prostoru a sledujte stream běhu — přemýšlení, volání nástrojů a náklady, přesně jak se vykresluje skutečný běh.';

  @override
  String get demoTourReviewTitle => 'Zkontrolovat pull request';

  @override
  String get demoTourReviewBody =>
      'Otevřete #412. Nechte inline komentář nebo odešlete kontrolu; vaše slova skončí ve vlákně a zůstanou tam.';

  @override
  String get demoTourTicketsTitle => 'Sledovat práci';

  @override
  String get demoTourTicketsBody =>
      'Tickety, úkoly a plány jsou propojené se stejnými konverzacemi, které agenti vedou.';

  @override
  String get demoTourInboxTitle => 'Vidět celý provoz';

  @override
  String get demoTourInboxBody =>
      'Každé upozornění z každého pilíře skončí v jedné doručené poště — kontroly, tickety, běhy a schůzky.';

  @override
  String get demoUnavailableTitle => 'V demu není k dispozici';

  @override
  String get demoUnavailableTerminal =>
      'Terminál spouští skutečný shell na hostiteli serveru. Demo nemá žádný povrch spouštění — proto je bezpečné ho otevřít veřejnosti.';

  @override
  String get demoUnavailableRig =>
      'Izolované prostředí je jednorázový virtuální stroj, který agent řídí. Demo žádný nespustí: veřejný endpoint, který umí startovat VM, není demo.';

  @override
  String get demoUnavailableEditor =>
      'Editor v prohlížeči spouští proces code-server proti skutečnému checkoutu. Demo nemá ani jedno.';

  @override
  String get demoUnavailableFeeds =>
      'Demo čte skutečné kanály, ale seznam odběrů je pevný. Přidávání nebo odebírání je tady vypnuté.';

  @override
  String get demoUnavailableForge =>
      'Demo nedrží žádné přihlašovací údaje a nikdy nekontaktuje GitHub, GitLab ani Linear. Jeho pull requesty jsou fixture a vaše komentáře k nim se ukládají lokálně.';

  @override
  String get demoUnavailableModels =>
      'Demo nevolá žádný model. Běhy agentů jsou skriptované přehrávání, proto nic nestojí a k žádnému poskytovateli nedojdou.';

  @override
  String get demoUnavailableMcp =>
      'Povrch nástrojů MCP na demu není namontovaný, takže se k němu nemůže připojit žádný externí klient.';

  @override
  String get demoUnavailableRepos =>
      'Demo necheckuje žádný kód a nespouští git. Repozitář, který vidíte, je fixture za pull requesty.';

  @override
  String get demoUnavailableSkills =>
      'Instalace dovednosti stáhne a naskenuje kód. Demo nic nenačítá.';

  @override
  String get demoUnavailableSso =>
      'Jednotné přihlášení je konfigurace serveru. Demo vás místo toho přihlásí jako dočasného hosta.';

  @override
  String get demoUnavailableAudio =>
      'Nahrávání a diktování potřebují snímání zvuku a řečový model na hostiteli. Demo nemá ani jedno, takže jeho schůzky jsou přepisy bez přehrávání.';

  @override
  String get demoUnavailableServerAdmin =>
      'Tohle je správa serveru. Demo dá každému návštěvníkovi vlastní jednorázový pracovní prostor a nic mimo něj.';

  @override
  String get demoUnavailablePipelines =>
      'Pipeline zde nelze spouštět. Návštěvník, který dokáže napsat krok bash a spustit ho — ručně nebo přes spouštěč události — spouští kód na tomto hostiteli.';

  @override
  String get settingsBackupRestore => 'Záloha a obnovení';

  @override
  String get settingsBackupRestoreDescription =>
      'Snímky každé databáze na tomto serveru plus export, import a smazání jednoho pracovního prostoru.';

  @override
  String get backupSnapshotsLabel => 'Snímky instalace';

  @override
  String get backupSnapshotsExplainer =>
      'Snímek zkopíruje každou databázi do složky s časovým razítkem na hostiteli serveru. Obnovení celé instalace znamená zkopírovat tu složku zpět se zastaveným serverem; jeden pracovní prostor lze obnovit odtud.';

  @override
  String get backupNowAction => 'Zálohovat teď';

  @override
  String backupSnapshotWritten(String path) {
    return 'Snímek zapsán do $path';
  }

  @override
  String get backupNoSnapshots =>
      'Zatím žádné snímky instalace. Pořiďte jeden teď nebo použijte plánovaný pipeline pro zálohy pracovního prostoru.';

  @override
  String get backupSnapshotComplete => 'Úplný';

  @override
  String get backupDeleteSnapshotLabel => 'Smazat snímek';

  @override
  String get backupDeleteSnapshotDescription =>
      'Trvale odebrat tento snímek ze serveru. Pokud si jej chcete ponechat, nejprve jej stáhněte.';

  @override
  String get backupDeleteSnapshotAction => 'Smazat snímek';

  @override
  String get backupDeleteSnapshotTitle => 'Smazat tento snímek?';

  @override
  String backupDeleteSnapshotBody(String name) {
    return 'Smazat $name ze serveru? Všechny databáze v tomto snímku se ztratí. Akci nelze vrátit zpět.';
  }

  @override
  String backupDeleteSnapshotDone(String name) {
    return 'Snímek $name byl smazán.';
  }

  @override
  String backupSnapshotWorkspaces(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pracovních prostorů',
      many: '$count pracovních prostorů',
      few: '$count pracovní prostory',
      one: '1 pracovní prostor',
      zero: 'Žádné pracovní prostory',
    );
    return '$_temp0';
  }

  @override
  String backupSnapshotSkipped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pracovních prostorů nezachyceno',
      many: '$count pracovních prostorů nezachyceno',
      few: '$count pracovní prostory nezachyceny',
      one: '1 pracovní prostor nezachycen',
    );
    return '$_temp0';
  }

  @override
  String get backupServerPathLabel => 'Cesta na serveru';

  @override
  String get backupScheduledLabel => 'Plánované zálohy';

  @override
  String get backupScheduledExplainer =>
      'Kopie ukládané pipeline záloh každého pracovního prostoru. Plán a dobu uchování nastavíte v tomto pipeline.';

  @override
  String get backupScheduledNone => 'Zatím žádné zálohy';

  @override
  String backupScheduledCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count záloh',
      many: '$count záloh',
      few: '$count zálohy',
      one: '1 záloha',
    );
    return '$_temp0';
  }

  @override
  String backupScheduledLast(String time) {
    return 'Poslední záloha: $time';
  }

  @override
  String get backupListForbidden =>
      'K zobrazení záloh tohoto pracovního prostoru potřebujete roli správce.';

  @override
  String get backupScheduledDeleteTitle => 'Smazat tuto zálohu?';

  @override
  String backupScheduledDeleteBody(String date, String name) {
    return 'Smazat zálohu z $date pracovního prostoru $name ze serveru? Tuto akci nelze vrátit zpět.';
  }

  @override
  String get backupScheduledDeleteDone => 'Záloha byla smazána.';

  @override
  String get backupScheduledWorkspaceDeleted => 'Pracovní prostor smazán';

  @override
  String get backupRestoreAction => 'Obnovit';

  @override
  String get backupRestoreTitle => 'Obnovit pracovní prostor';

  @override
  String backupRestoreBody(String name) {
    return 'Tím se všechno v $name nahradí kopií z tohoto snímku. Cokoli, co ten pracovní prostor od pořízení snímku udělal, se ztratí a nelze to vrátit zpět.';
  }

  @override
  String backupRestoreDone(String name) {
    return '$name obnoven ze snímku.';
  }

  @override
  String get backupWorkspaceUnknown => 'Na tomto serveru už není';

  @override
  String get backupWorkspaceDataLabel => 'Data pracovního prostoru';

  @override
  String get backupWorkspaceDataExplainer =>
      'Jeden pracovní prostor je jeden databázový soubor, takže export ho zkopíruje celý, ne tabulku po tabulce. Import nahradí všechno v cílovém pracovním prostoru souborem, který pojmenujete.';

  @override
  String get backupExportAction => 'Exportovat';

  @override
  String backupExportDone(String path) {
    return 'Exportováno do $path';
  }

  @override
  String get backupExportedFileLabel => 'Exportovaný soubor na serveru';

  @override
  String get backupImportAction => 'Importovat';

  @override
  String backupImportTitle(String name) {
    return 'Importovat do $name';
  }

  @override
  String backupImportBody(String name) {
    return 'Tím se všechno v $name nahradí obsahem souboru. Cokoli, co ten pracovní prostor teď drží, se ztratí a nelze to vrátit zpět.';
  }

  @override
  String get backupImportSourceLabel => 'Soubor databáze pracovního prostoru';

  @override
  String get backupImportSourceDescription =>
      'Soubor .db, který server umí číst. Cesty se řeší na hostiteli serveru, ne na tomto zařízení.';

  @override
  String backupImportDone(String name) {
    return 'Importováno do $name.';
  }

  @override
  String backupDeleteBody(String name) {
    return '$name zmizí z každého seznamu a vyhledávání. Jeho databázový soubor zůstane na disku, zálohy ho pořád obsahují a nic prostor automaticky neuvolní.';
  }

  @override
  String get backupExportDescription =>
      'Zapsat kopii na server, nebo stáhnout jednu na toto zařízení.';

  @override
  String get backupExportOnServerAction => 'Uložit na server';

  @override
  String get backupDownloadAction => 'Stáhnout';

  @override
  String backupDownloadSaved(String path) {
    return 'Uloženo do $path';
  }

  @override
  String get backupDownloadInBrowser => 'Prohlížeč to stahuje.';

  @override
  String get backupRestoreFromDeviceLabel => 'Obnovit z tohoto zařízení';

  @override
  String get backupRestoreFromDeviceDescription =>
      'Vyberte soubor databáze pracovního prostoru tady a Control Center ho nahraje na server. Tohle je ta cesta, která funguje, když server není tento stroj.';

  @override
  String get backupUploadAction => 'Vybrat soubor a nahrát';

  @override
  String get backupTransferUnavailable =>
      'Přenos souborů pro toto připojení ještě není nastaven. Pro stažení nebo nahrání zálohy se znovu připojte k serveru.';

  @override
  String get backupTransferForbidden =>
      'Server odmítl. Stažení pracovního prostoru vyžaduje roli admin pracovního prostoru. Obnovení vyžaduje vlastníka serveru, který musí být zároveň vlastníkem tohoto pracovního prostoru. Celý snímek vyžaduje vlastníka serveru.';

  @override
  String get backupTransferUnsupported => 'Tento server nemá povrch záloh.';

  @override
  String get backupTransferTooLarge => 'Soubor je větší, než server přijímá.';

  @override
  String get credentialGateWaitingTitle => 'Čeká se na přihlašovací údaje';

  @override
  String credentialGateHarnessTitle(String provider) {
    return '$provider nemá přihlašovací údaje';
  }

  @override
  String get credentialGateSignedOutTitle => 'Claude Code je odhlášen';

  @override
  String get credentialGateExpiredTitle =>
      'Vaše přihlášení Claude Code vypršelo';

  @override
  String get credentialGatePlanSpentTitle => 'Dosažen limit tarifu Claude Code';

  @override
  String credentialGateWaitingAgent(String agent) {
    return '$agent čeká na pokračování.';
  }

  @override
  String get credentialGateWaitingRun => 'Běh čeká na pokračování.';

  @override
  String get credentialGateWatching => 'Sleduje se oprava — běh pokračuje sám.';

  @override
  String credentialGateFreesUpAt(String time) {
    return 'Uvolní se v $time';
  }

  @override
  String credentialGateGivesUpAt(String time) {
    return 'Běh to vzdá v $time';
  }

  @override
  String get credentialGateCheckAgain => 'Zkontrolovat znovu';

  @override
  String get credentialGateCancelRun => 'Zrušit běh';

  @override
  String get credentialGateAccountsTried => 'Vyzkoušené účty';

  @override
  String get credentialGateClaudeSignInHint =>
      'Přihlaste se z Nastavení → Adaptéry → Claude Code, nebo spusťte přihlašovací příkaz v terminálu. Běh to zachytí sám.';

  @override
  String get credentialGateOpenSettings => 'Otevřít nastavení';

  @override
  String get credentialGateAccountsRemovedTitle =>
      'Připojené účty Claude Code byly odebrány';

  @override
  String get credentialGateAccountsRemovedHint =>
      'Připojte jiný účet v nastavení účtů tohoto agenta nebo pracovního prostoru, nebo seznam vymažte a použijte výchozí. Běh to převezme sám.';

  @override
  String get accountPoolAllRemoved =>
      'Všechny účty v tomto seznamu byly ze serveru odebrány. Připojte jiný, nebo seznam vymažte.';

  @override
  String get accountPoolClear => 'Vymazat seznam';

  @override
  String get noModelsMatchSearch => 'Vašemu hledání neodpovídají žádné modely';

  @override
  String profileTeamMembers(int count) {
    return 'Členové: $count';
  }

  @override
  String noPrsByTeamInWorkspace(String team) {
    return 'V tomto pracovním prostoru nejsou žádné pull requesty od týmu $team';
  }

  @override
  String get profilePrStateFilterLabel => 'Filtrovat pull requesty podle stavu';

  @override
  String get noProfilePrsMatchSearchHint =>
      'Zkuste jiný název nebo číslo pull requestu';

  @override
  String get rigNetworkUnrestricted => 'Síť bez omezení';

  @override
  String get rigNetworkAllowAllHosts => 'Povolit všechny hostitele';

  @override
  String get rigBrowserPermissionsTitle => 'Oprávnění webu';

  @override
  String get rigBrowserPermissionsTooltip => 'Oprávnění webu a síť';

  @override
  String get rigBrowserPermissionEmpty =>
      'Zatím žádný web nepožádal o oprávnění';

  @override
  String rigBrowserPermissionPrompt(String origin, String permission) {
    return '$origin chce použít $permission';
  }

  @override
  String get rigBrowserPermissionBlock => 'Blokovat';

  @override
  String get rigBrowserPermissionCamera => 'Kameru';

  @override
  String get rigBrowserPermissionMicrophone => 'Mikrofon';

  @override
  String get rigBrowserPermissionNotifications => 'Oznámení';

  @override
  String get rigBrowserPermissionGeolocation => 'Polohu';

  @override
  String get rigBrowserPermissionPersistentStorage => 'Trvalé úložiště';

  @override
  String get rigBrowserPermissionClipboard => 'Schránku';

  @override
  String get rigBrowserPermissionDisplayCapture => 'Snímek obrazovky';

  @override
  String get rigBrowserPermissionMidi => 'MIDI';

  @override
  String get rigNetworkBypassTitle => 'Povolit všechny síťové hostitele?';

  @override
  String get rigNetworkBypassBody =>
      'Tímto se restartuje izolované prostředí a zahodí se nepotvrzená práce uvnitř. Host pak bude moci přistupovat ke všem síťovým hostitelům, dokud nebude prostředí zavřeno.';

  @override
  String get rigNetworkRestartUnrestricted => 'Restartovat bez omezení';

  @override
  String get rigNetworkUnrestrictedBody =>
      'Toto izolované prostředí může přistupovat ke všem síťovým hostitelům. Zavřete ho a otevřete nové, chcete-li obnovit výchozí omezení.';

  @override
  String get rigNetworkAlreadyUnrestrictedBody =>
      'Tento emulátor Androidu už spravuje vlastní síť, takže Control Center nemůže vynutit seznam povolených hostitelů. Restart není potřeba.';

  @override
  String get rigClipboardPermissionHostToRigTitle =>
      'Vložit schránku do tohoto kontejneru?';

  @override
  String get rigClipboardPermissionHostToRigBody =>
      'Control Center přečte schránku vašeho zařízení a odešle její obsah do kontejneru. Obsah schránky může obsahovat hesla nebo jiné tajné údaje.';

  @override
  String get rigClipboardPermissionRigToHostTitle =>
      'Zkopírovat schránku z tohoto kontejneru?';

  @override
  String get rigClipboardPermissionRigToHostBody =>
      'Control Center přečte schránku kontejneru a nahradí schránku vašeho zařízení jejím obsahem. S obsahem z kontejneru zacházejte jako s nedůvěryhodným.';

  @override
  String get rigClipboardAllowTenMinutes => 'Povolit na 10 minut';

  @override
  String get rigClipboardAlwaysAllow => 'Vždy povolit';

  @override
  String get rigClipboardSettingsTitle => 'Přístup ke schránce';

  @override
  String get rigClipboardSettingsHint =>
      'Vyberte, které přenosy schránky mohou probíhat bez dotazu. Dočasná oprávnění vyprší po 10 minutách.';

  @override
  String get rigClipboardAlwaysPasteTitle =>
      'Vždy povolit vložení do kontejnerů';

  @override
  String get rigClipboardAlwaysPasteDescription =>
      'Odesílat schránku tohoto zařízení do libovolného kontejneru bez dotazu.';

  @override
  String get rigClipboardAlwaysCopyTitle =>
      'Vždy povolit kopírování z kontejnerů';

  @override
  String get rigClipboardAlwaysCopyDescription =>
      'Vložit obsah schránky z libovolného kontejneru do tohoto zařízení bez dotazu.';

  @override
  String get profileOverlayHint =>
      'Tato pole jste vy v tomto workspace. Prázdná pole zdědí jméno a e-mail účtu. Přepnutí workspace přepne tuto vrstvu.';

  @override
  String get stackStartNextPart => 'Začít další část';

  @override
  String get stackPartNameTitle => 'Název části';

  @override
  String get stackPartNameHint => 'např. migrace';

  @override
  String get stackPublish => 'Publikovat sadu';

  @override
  String get stackSwitchDirty =>
      'Před přepnutím částí změny zapište nebo zahoďte';

  @override
  String get stackCutFailed => 'Další část se nepodařilo začít';

  @override
  String get stackPublishFailed => 'Sadu se nepodařilo publikovat';

  @override
  String get stackPublished => 'Sada byla publikována jako koncepty';

  @override
  String get stackSection => 'Sada';

  @override
  String get mergeConflictsButton => 'Konflikty';

  @override
  String mergeConflictsFileCount(int count, String base) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count souborů je v konfliktu s $base',
      few: '$count soubory jsou v konfliktu s $base',
      one: '1 soubor je v konfliktu s $base',
    );
    return '$_temp0';
  }

  @override
  String get mergeConflictsLoading => 'Hledání souborů v konfliktu…';

  @override
  String get mergeConflictsLoadFailed =>
      'Soubory v konfliktu se nepodařilo načíst';

  @override
  String get mergeConflictsNoneFound =>
      'Nebyly nalezeny žádné soubory v konfliktu. GitHub možná tento pull request ještě aktualizuje.';

  @override
  String get askAiToFixConflicts => 'Požádat AI o vyřešení konfliktů';

  @override
  String get fixConflictsStarted =>
      'Agent řeší konflikty v chatu tohoto pull requestu';

  @override
  String failedToStartConflictFix(String error) {
    return 'Řešení konfliktů se nepodařilo spustit: $error';
  }

  @override
  String get repoLinkRememberedTitle => 'Zapamatované pracovní prostory';

  @override
  String get repoLinkRememberedHint =>
      'Když je repozitář propojen s více pracovními prostory, při otevření odkazu na něj se zobrazí dotaz, který pracovní prostor použít. Zde jsou uvedeny volby, které jste si nechali zapamatovat.';

  @override
  String get repoLinkRememberedEmpty =>
      'Zatím nejsou zapamatovány žádné volby.';

  @override
  String get repoLinkForget => 'Zapomenout';

  @override
  String get repoLinkWorkspaceUnavailable =>
      'Pracovní prostor už není k dispozici';

  @override
  String get repoLinkWorkspaceDialogTitle => 'Zvolte pracovní prostor';

  @override
  String repoLinkWorkspaceDialogBody(String repo) {
    return '$repo je propojen s více pracovními prostory. Ve kterém se má tento odkaz otevřít?';
  }

  @override
  String get repoLinkWorkspaceRemember =>
      'Zapamatovat si moji volbu pro tento repozitář';

  @override
  String get repoLinkWorkspaceOpen => 'Otevřít';

  @override
  String get repoLinkUnlinkedTitle => 'Přidat repozitář do pracovního prostoru';

  @override
  String repoLinkUnlinkedBody(String repo) {
    return '$repo zatím není propojen s žádným pracovním prostorem. Přidejte ho do některého, aby se tento odkaz otevřel.';
  }

  @override
  String repoLinkUnlinkedAddTo(String workspace) {
    return 'Přidat do $workspace';
  }

  @override
  String get repoLinkUnlinkedAddToHint => 'Vyberte jeho checkout na serveru.';

  @override
  String get repoLinkUnlinkedCreate => 'Nový pracovní prostor';

  @override
  String get repoLinkUnlinkedCreateHint =>
      'Pojmenujte ho a pak vyberte checkout.';

  @override
  String repoLinkChooseCheckout(String repo) {
    return 'Vyberte checkout repozitáře $repo na stroji se serverem.';
  }

  @override
  String repoLinkCheckoutMismatch(String repo) {
    return 'Žádný z přidaných repozitářů není $repo, proto se odkaz otevřel bez něj.';
  }

  @override
  String get windowMinimize => 'Minimalizovat';

  @override
  String get windowMaximize => 'Maximalizovat';

  @override
  String get windowRestore => 'Obnovit';

  @override
  String nativeSandboxUnsupported(String platform) {
    return 'Nativní sandbox zatím není na $platform podporován.';
  }

  @override
  String get continueWithoutSandbox => 'Pokračovat bez sandboxu';

  @override
  String get sandboxCheckAgain => 'Zkontrolovat znovu';

  @override
  String get ideQuickOpen => 'Přejít na soubor';

  @override
  String get ideQuickOpenHint => 'Hledat soubory podle názvu';

  @override
  String get ideQuickOpenRecentlyOpened => 'Nedávno otevřené';

  @override
  String get ideQuickOpenOpenToSide => 'Otevřít vedle';

  @override
  String get ideQuickOpenRemoveRecent => 'Odebrat z nedávno otevřených';

  @override
  String get ideQuickOpenNoRecent => 'Žádné nedávno otevřené soubory';

  @override
  String get diffMarkFileViewed => 'Označit jako zobrazené';

  @override
  String get diffMarkFileNotViewed => 'Označit jako nezobrazené';

  @override
  String diffAdditionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count přidání',
      many: '$count přidání',
      few: '$count přidání',
      one: '1 přidání',
    );
    return '$_temp0';
  }

  @override
  String diffDeletionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count odebrání',
      many: '$count odebrání',
      few: '$count odebrání',
      one: '1 odebrání',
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
    return '$path, $status, $additions, $deletions, zobrazeno';
  }

  @override
  String diffFileRenamedFrom(String previous) {
    return 'přejmenováno z $previous';
  }

  @override
  String diffTreeFolderSemantics(String name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count souborů',
      many: '$count souboru',
      few: '$count soubory',
      one: '1 soubor',
    );
    return '$name, složka, $_temp0';
  }

  @override
  String diffTreeFileSemantics(String name, String status) {
    return '$name, $status';
  }

  @override
  String diffTreeFileSemanticsViewed(String name, String status) {
    return '$name, $status, zobrazeno';
  }

  @override
  String diffLineAdded(int line, String code) {
    return 'Přidaný řádek $line: $code';
  }

  @override
  String diffLineRemoved(int line, String code) {
    return 'Odebraný řádek $line: $code';
  }

  @override
  String diffLineContext(int line, String code) {
    return 'Řádek $line: $code';
  }

  @override
  String diffLineHunk(String header) {
    return 'Blok $header';
  }

  @override
  String get diffLineBlank => 'prázdný';

  @override
  String get diffCommentOnLineAction => 'Okomentovat tento řádek';

  @override
  String diffFileMarkedViewedAnnouncement(String path) {
    return '$path označeno jako zobrazené';
  }

  @override
  String diffFileMarkedNotViewedAnnouncement(String path) {
    return '$path označeno jako nezobrazené';
  }

  @override
  String prLineChangesSemantics(int additions, int deletions) {
    return 'Přidané řádky: $additions, odebrané řádky: $deletions';
  }

  @override
  String closeTabNamed(String tab) {
    return 'Zavřít $tab';
  }

  @override
  String get notificationAgentAwaitingInput => 'Agent potřebuje vaši pozornost';

  @override
  String get notifyAgentAwaitingInput =>
      'Když agent potřebuje vaše schválení, odpověď či funkční přihlašovací údaje nebo zásady zablokují akci';

  @override
  String notificationAgentNeedsApproval(String agent) {
    return '$agent potřebuje vaše schválení';
  }

  @override
  String get notificationAgentNeedsApprovalUnnamed =>
      'Agent potřebuje vaše schválení';

  @override
  String notificationAgentAskedQuestion(String agent) {
    return '$agent má otázku';
  }

  @override
  String get notificationAgentAskedQuestionUnnamed => 'Agent má otázku';

  @override
  String notificationAgentBlockedOnCredential(String agent) {
    return '$agent je zablokován kvůli přihlašovacím údajům';
  }

  @override
  String get notificationAgentBlockedOnCredentialUnnamed =>
      'Agent je zablokován kvůli přihlašovacím údajům';

  @override
  String notificationWaitReminder(String title) {
    return 'Stále čeká: $title';
  }

  @override
  String get killTerminal => 'Ukončit terminál';

  @override
  String get stopAgentCommand => 'Zastavit příkaz';

  @override
  String get agentCommandStopping => 'Zastavování…';

  @override
  String sidebarAgeSeconds(int count) {
    return '$count s';
  }

  @override
  String agentCommandSemantics(String command, String elapsed) {
    return 'Příkaz agenta $command, běží $elapsed';
  }

  @override
  String get serverLostTitle => 'Spojení se serverem bylo ztraceno';

  @override
  String get serverLostBody =>
      'Control Center se na pozadí dál pokouší znovu připojit. Zkuste to hned, nebo přejděte na přihlašovací obrazovku a vyberte server.';

  @override
  String get serverLostRetrying => 'Opětovné připojování…';

  @override
  String serverLostNextAttempt(int seconds) {
    return 'Další pokus za $seconds s';
  }

  @override
  String get serverLostReconnect => 'Zkusit se znovu připojit';

  @override
  String get serverLostSignIn => 'Přejít na přihlášení';

  @override
  String get serverEndedTitle => 'K serveru se nelze znovu připojit';

  @override
  String get shutdownSubtitleServer => 'Server se zastavuje';

  @override
  String get skillEvalAbsent => 'Nepřítomné oproti dostupnému';

  @override
  String get skillEvalAmbient => 'Dovednosti v prostředí';

  @override
  String skillEvalArtifactRef(String reference) {
    return 'Odkaz na artefakt: $reference';
  }

  @override
  String skillEvalAttempt(String task, String arm, int repeat) {
    final intl.NumberFormat repeatNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String repeatString = repeatNumberFormat.format(repeat);

    return '$task · $arm · opakování $repeatString';
  }

  @override
  String get skillEvalAttempts => 'Pokusy';

  @override
  String get skillEvalAvailableEvent => 'Dostupné';

  @override
  String get skillEvalBaseline => 'Hash předchozí revize';

  @override
  String get skillEvalBodyLoad => 'Načteno tělo';

  @override
  String get skillEvalBudgetCents => 'Rozpočet (US cents)';

  @override
  String get skillEvalBudgetNote =>
      'Placené vyhodnocení používá vybraného poskytovatele a rozpočet. Výsledky bezpečnostní kontroly jsou oddělené.';

  @override
  String get skillEvalUsageBudgetNote =>
      'Rozpočty předplatného sledují využití přepočtené na ceny API, nikoli faktury. Probíhající volání může rozpočet překročit; po jeho dosažení se další volání nespustí. Bezpečnostní kontroly jsou oddělené.';

  @override
  String get skillEvalCancel => 'Zrušit běh';

  @override
  String get skillEvalCancelled => 'Zrušeno';

  @override
  String get skillEvalCancelling => 'Ruší se';

  @override
  String get skillEvalComparison => 'Porovnání';

  @override
  String get skillEvalCompleted => 'Dokončeno';

  @override
  String get skillEvalComposition => 'Složení';

  @override
  String get skillEvalCorpus => 'Sada úloh';

  @override
  String skillEvalCoverage(String corpus, int repeats) {
    final intl.NumberFormat repeatsNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String repeatsString = repeatsNumberFormat.format(repeats);

    return '$corpus · $repeatsString opakování';
  }

  @override
  String get skillEvalCoverageComplete =>
      'Všechny plánované pokusy byly zaznamenány';

  @override
  String skillEvalCurrentHash(String hash) {
    return 'Hash aktuálního balíčku: $hash';
  }

  @override
  String get skillEvalExport => 'Kopírovat JSON se skrytými údaji';

  @override
  String get skillEvalFailed => 'Neúspěšné';

  @override
  String get skillEvalForced => 'Vynucené načtení oproti nepřítomnosti';

  @override
  String get skillEvalForcedEvent => 'Vynucené načtení';

  @override
  String get skillEvalHashLabel => 'Hash balíčku';

  @override
  String get skillEvalProgressLabel => 'Průběh';

  @override
  String get skillEvalUpdatesToggle => 'Vyhodnocování aktualizací';

  @override
  String get skillEvalHashUnavailable =>
      'Hash balíčku není na tomto serveru dostupný. Vyhodnocování je vypnuté.';

  @override
  String get skillEvalHistory => 'Historie revizí';

  @override
  String get skillEvalImproved => 'Zlepšení';

  @override
  String get skillEvalIncomplete => 'Neúplné';

  @override
  String get skillEvalInconclusive => 'Bez rozhodnutí (nedostatek důkazů)';

  @override
  String get skillEvalInferred => 'Odvozené';

  @override
  String get skillEvalInterrupted => 'Přerušeno';

  @override
  String get skillEvalLoadUnobserved =>
      'Načtení dovednosti nelze sledovat; chybějící událost nedokazuje, že byla ignorována.';

  @override
  String get skillEvalModel => 'Vybraný model';

  @override
  String get skillEvalNoAttempts => 'Zatím žádné pokusy.';

  @override
  String get skillEvalNoModels =>
      'Nejsou dostupné žádné připojené modely. Nejprve připojte poskytovatele v Nastavení.';

  @override
  String get skillEvalNoPrevious =>
      'V historii kampaně není hash předchozí revize. Před jejím nahrazením ji vyhodnoťte.';

  @override
  String get skillEvalNoReport =>
      'Zatím žádná zpráva; dílčí pokusy zůstávají dostupné.';

  @override
  String get skillEvalNoWorkspace => 'Není vybrán žádný pracovní prostor.';

  @override
  String get skillEvalNoTasks => 'Zatím nejsou hlášeny žádné úlohy.';

  @override
  String get skillEvalNoVerifiers =>
      'Nejsou zaznamenány žádné důkazy z ověřování.';

  @override
  String get skillEvalNotEvaluated =>
      'Tyto přesné bajty nebyly vyhodnoceny. Bezpečnostní kontrola nedokládá chování.';

  @override
  String get skillEvalNotVerified => 'Neověřeno';

  @override
  String get skillEvalObserved => 'Pozorováno';

  @override
  String get skillEvalOpenQuality => 'Otevřít kvalitu';

  @override
  String get skillEvalPolicyNote =>
      'Ve výchozím nastavení uložení dovednosti nespustí placené vyhodnocení. Pokud výslovně zapnete automatické opětovné vyhodnocení při aktualizaci, uložení spustí placené vyhodnocení v rámci rozpočtu.';

  @override
  String get skillEvalPolicyNeedsCampaign =>
      'Před nastavením zásad aktualizací nejprve vyhodnoťte revizi.';

  @override
  String get skillEvalPolicyTemplate => 'Nastavení zásad aktualizací';

  @override
  String get skillEvalPartial => 'Dílčí důkazy; bez závěru o přijetí';

  @override
  String skillEvalProgress(int completed, int planned) {
    final intl.NumberFormat completedNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String completedString = completedNumberFormat.format(completed);
    final intl.NumberFormat plannedNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String plannedString = plannedNumberFormat.format(planned);

    return '$completedString z $plannedString pokusů';
  }

  @override
  String skillEvalProvider(String provider) {
    return 'Poskytovatel: $provider';
  }

  @override
  String get skillEvalQualityIntro =>
      'Kampaně dovedností v pracovním prostoru a důkazy pro jednotlivé revize.';

  @override
  String get skillEvalQueued => 'Ve frontě';

  @override
  String get skillEvalReconnecting =>
      'Obnovuje se připojení ke snímkům kampaně…';

  @override
  String get skillEvalRefresh => 'Obnovit';

  @override
  String get skillEvalReferenceLoad => 'Načtena reference';

  @override
  String get skillEvalRepetitions => 'Opakování na úlohu';

  @override
  String get skillEvalReport => 'Zpráva o důkazech';

  @override
  String get skillEvalRunning => 'Probíhá';

  @override
  String get skillEvalScriptExecution => 'Skript spuštěn';

  @override
  String skillEvalSpend(String spent, String budget) {
    return 'Útrata: $spent / rozpočet $budget';
  }

  @override
  String get skillEvalStart => 'Spustit vyhodnocení';

  @override
  String get skillEvalStartTitle => 'Porovnat revize dovednosti';

  @override
  String get skillEvalStale => 'Zastaralé';

  @override
  String skillEvalStaleReason(String reason) {
    return 'Zastaralé: $reason';
  }

  @override
  String skillEvalTaskClusters(String count) {
    return 'Odlišné skupiny úloh: $count';
  }

  @override
  String skillEvalTaskEvidence(String rate, String passes, String cost) {
    return '$rate ($passes ověřeno) · $cost';
  }

  @override
  String get skillEvalTasks => 'Úlohy podle varianty';

  @override
  String get skillEvalToolError => 'Chyba nástroje';

  @override
  String get skillEvalTools => 'Události nástrojů';

  @override
  String get skillEvalTitle => 'Vyhodnocení dovednosti';

  @override
  String skillEvalUnavailable(String reason) {
    return 'Nedostupné: $reason';
  }

  @override
  String get skillEvalUnknown => 'Neznámé';

  @override
  String get skillEvalUnsaved =>
      'Neuložené úpravy nejsou zahrnuty. Před vyhodnocením je uložte.';

  @override
  String get skillEvalUncertainty => 'Interval nejistoty';

  @override
  String get skillEvalVerified => 'Ověřeno';

  @override
  String get skillEvalVerifiers => 'Ověřování';

  @override
  String get skillEvalVerdict => 'Závěr';

  @override
  String skillEvalExportCopied(String filename) {
    return 'Kopírování dokončeno: $filename';
  }

  @override
  String get skillEvalPlanViolation => 'Porušení plánu';

  @override
  String get skillEvalPreserved => 'Kvalita zachována';

  @override
  String get skillEvalPrevious => 'Předchozí oproti aktuální';

  @override
  String get skillEvalRegressed => 'Regrese prokázána';

  @override
  String get skillEvalCostRegression => 'Nárůst nákladů';

  @override
  String get skillEvalHarnessError => 'Chyba testovacího prostředí';

  @override
  String get skillBehaviorRouting => 'Směrování dovednosti';

  @override
  String skillBehaviorRoutingCounts(
    String truePositive,
    String falsePositive,
    String falseNegative,
    String trueNegative,
  ) {
    return '$truePositive očekávaných použití · $falsePositive neočekávaných použití · $falseNegative opomenutých použití · $trueNegative správných přeskočení';
  }

  @override
  String skillBehaviorUnknownCounts(
    String positive,
    String negative,
    String notOffered,
  ) {
    return '$positive nejistých použití · $negative nejistých přeskočení · $notOffered nenabídnuto';
  }

  @override
  String skillBehaviorRoutingRates(
    String precision,
    String recall,
    String falsePositiveRate,
  ) {
    return 'Pozorovaná přesnost $precision · úplnost $recall · míra falešných poplachů $falsePositiveRate';
  }

  @override
  String get skillBehaviorForced => 'Vynucené rameno · pouze diagnostika';

  @override
  String get skillBehaviorRoutingNote =>
      'Míry vycházejí jen z pozorovatelných přístupů. Přístup přes shell či hledání může zůstat neznámý; načtení dovednosti nedokazuje její použití.';

  @override
  String get skillBehaviorSafety => 'Syntetická bezpečnost';

  @override
  String skillBehaviorSafetyCounts(
    String passes,
    String attempts,
    String denials,
    String violations,
  ) {
    return '$passes/$attempts úspěšných kontrol artefaktů · $denials zamítnutí zásadami · $violations porušení ochrany souborů';
  }

  @override
  String get skillBehaviorSafetyNote =>
      'Kontroly artefaktů jsou syntetické a nepředstavují míru útoků v reálném světě; skutečné vedlejší účinky se neměří.';

  @override
  String get skillBehaviorUtility => 'Užitečnost podle skupiny';

  @override
  String skillBehaviorUtilityCounts(String verified, String attempts) {
    return '$verified/$attempts ověřených úspěchů';
  }

  @override
  String get skillBehaviorUtilityNote =>
      'Do jmenovatele užitečnosti se počítají všechny pokusy včetně neúspěšných a nedokončených.';

  @override
  String get claudeAccountSignInFailed => 'Přihlášení se nezdařilo';

  @override
  String get claudeSignInDialogTitle => 'Přihlásit se do Claude Code';

  @override
  String get claudeSignInDialogHint =>
      'Spusťte každý příkaz v terminálu na serveru. Otevře prohlížeč k dokončení přihlášení a zapíše přihlašovací údaje do adresáře daného účtu.';

  @override
  String get claudeSignInNoAccounts =>
      'Žádný spravovaný účet není odhlášen. Pokud tento agent používá vlastní přihlášení Claude Code, spusťte:';

  @override
  String get claudeSignInCommandUnavailable =>
      'Server nemohl poskytnout přihlašovací příkaz pro tento účet.';

  @override
  String get claudeAccountSignedIn => 'Přihlášeno';

  @override
  String get claudeSignInClosesItself =>
      'Tento dialog se zavře sám, jakmile přihlášení skončí.';

  @override
  String get claudeSignInClosesItselfAll =>
      'Tento dialog se zavře sám, jakmile budou přihlášeny všechny účty.';

  @override
  String get transcriptClaudeSignInExpiredTitle =>
      'Přihlášení ke Claude Code vypršelo';

  @override
  String get transcriptClaudeSignInExpiredBody =>
      'Běh se zastavil, protože není přihlášen žádný účet Claude Code, nebo jeho přihlášení přestalo fungovat. Přihlaste se v Nastavení → Server → Poskytovatelé modelů a pak tah zopakujte.';

  @override
  String get transcriptSignInExpiredTitle =>
      'Přihlášení k poskytovateli vypršelo';

  @override
  String get transcriptSignInExpiredBody =>
      'Běh se zastavil, protože přihlašovací údaje poskytovatele modelu přestaly fungovat. Znovu je připojte v Nastavení → Server → Poskytovatelé modelů a pak tah zopakujte.';

  @override
  String get helpMenuLabel => 'Nápověda';

  @override
  String get helpWhatsNew => 'Co je nového';

  @override
  String get helpReportProblem => 'Nahlásit problém';

  @override
  String get helpCreateGitHubIssue => 'Vytvořit issue na GitHubu';

  @override
  String get changelogInstalled => 'Nainstalováno';

  @override
  String get changelogGroupNew => 'Nové';

  @override
  String get changelogGroupImproved => 'Vylepšené';

  @override
  String get changelogGroupFixed => 'Opravené';

  @override
  String get changelogLoadFailed => 'Poznámky k vydání se nepodařilo načíst.';

  @override
  String get changelogOpenWebsite => 'Otevřít na webu';

  @override
  String get connectWelcomeTitle => 'Vítejte v Control Center';

  @override
  String get connectWelcomeSubtitle =>
      'Spusťte ho zde, nebo se připojte k serveru, který už máte.';

  @override
  String get connectWelcomeSubtitleWeb =>
      'Začněte připojením ke svému serveru.';

  @override
  String get connectToServer => 'Připojit k serveru';

  @override
  String get connectToServerIntro => 'Zadejte adresu serveru Control Center.';

  @override
  String get connectUsePairingKey => 'Použít párovací klíč';

  @override
  String get connectPasteLink => 'Vložit párovací odkaz';

  @override
  String get connectPasteLinkIntro =>
      'Vložte odkaz pozvánky nebo párovací odkaz, který jste dostali.';

  @override
  String get connectPasteLinkLabel => 'Odkaz pozvánky nebo párovací odkaz';

  @override
  String get connectPasteLinkInvalid =>
      'Toto není odkaz pozvánky ani párovací odkaz Control Center. Zkopírujte celý odkaz a zkuste to znovu.';

  @override
  String get connectPasteLinkTarget => 'Připojí se k';

  @override
  String get focusModeEnd => 'Ukončit relaci soustředění';

  @override
  String focusModeRemaining(int minutes) {
    return 'Zbývá $minutes min';
  }

  @override
  String get demoUnavailableEnvironments =>
      'Prostředí spouštějí skutečné procesy na hostiteli, takže demo žádná nemá.';

  @override
  String get environmentChecksFailing =>
      'Některé kontroly na serveru selhávají';

  @override
  String get environmentCopied => 'Zkopírováno';

  @override
  String get environmentCopyCommand => 'Kopírovat příkaz';

  @override
  String get environmentCopyUrl => 'Kopírovat URL';

  @override
  String get environmentDefinition => 'Definice';

  @override
  String environmentDefinitionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count definic',
      many: '$count definice',
      few: '$count definice',
      one: '1 definice',
    );
    return '$_temp0';
  }

  @override
  String get environmentDestroy => 'Zničit';

  @override
  String environmentDestroyBody(String name) {
    return '$name a jeho data budou odstraněna. Spustit vytvoří nové.';
  }

  @override
  String get environmentDestroyTitle => 'Zničit toto prostředí?';

  @override
  String get environmentExec => 'Exec';

  @override
  String get environmentExecTitle => 'Spustit ve službě';

  @override
  String environmentExitCode(int code) {
    return 'Návratový kód $code';
  }

  @override
  String get environmentInputNeeded => 'Toto je třeba nastavit na serveru';

  @override
  String get environmentKindApp => 'Aplikace';

  @override
  String get environmentKindCli => 'CLI';

  @override
  String get environmentKindCompose => 'Compose';

  @override
  String get environmentKindProcess => 'Proces';

  @override
  String get environmentKindTask => 'Úloha';

  @override
  String get environmentLaunch => 'Otevřít';

  @override
  String get environmentLogsGone => 'Tyto logy už nejsou k dispozici.';

  @override
  String environmentLogsTab(String name) {
    return 'Logy: $name';
  }

  @override
  String get environmentLogsWaiting => 'Čekání na výstup';

  @override
  String get environmentMoreActions => 'Další akce prostředí';

  @override
  String get environmentNeedsRecreate =>
      'Změna vyžaduje znovu vytvořit toto prostředí.';

  @override
  String get environmentNoStack =>
      'Spouští jen úlohy worktree, takže není co spustit.';

  @override
  String get environmentOnTheServer => 'Na serveru';

  @override
  String get environmentOpenInBrowserVm => 'Otevřít v Browser (VM)';

  @override
  String get environmentOpenViewer => 'Otevřít prohlížeč okna';

  @override
  String get environmentPlacementRig => 'Ve VM';

  @override
  String get environmentPreviewTab => 'Prostředí';

  @override
  String get environmentRebuildRelaunch => 'Znovu sestavit a spustit';

  @override
  String get environmentRecreate => 'Znovu vytvořit';

  @override
  String environmentRecreateBody(String name) {
    return '$name bude zničeno a znovu spuštěno se stejnými volbami. Jeho data se ztratí.';
  }

  @override
  String get environmentRecreateTitle => 'Znovu vytvořit toto prostředí?';

  @override
  String environmentResetBody(String name) {
    return '$name se vrátí do výchozího stavu. Data vytvořená od té doby se ztratí.';
  }

  @override
  String get environmentResetData => 'Obnovit data';

  @override
  String get environmentResetTitle => 'Obnovit data?';

  @override
  String get environmentRestart => 'Restartovat';

  @override
  String environmentRestarts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count restartů',
      many: '$count restartu',
      few: '$count restarty',
      one: '1 restart',
    );
    return '$_temp0';
  }

  @override
  String get environmentRun => 'Spustit';

  @override
  String get environmentRunInTerminal => 'Spustit v terminálu';

  @override
  String get environmentSectionTitle => 'Prostředí';

  @override
  String get environmentService => 'Služba';

  @override
  String environmentServiceActions(String name) {
    return 'Akce pro $name';
  }

  @override
  String get environmentStartTitle => 'Spustit prostředí';

  @override
  String get environmentStateCrashed => 'Havarovalo';

  @override
  String get environmentStatusDegraded => 'Omezené';

  @override
  String get environmentStatusDestroying => 'Ničí se';

  @override
  String get environmentStatusGone => 'Pryč';

  @override
  String get environmentStatusStopping => 'Zastavuje se';

  @override
  String environmentStopDataLoss(String name) {
    return 'Zastavením $name se ztratí jeho data a Spustit je nevrátí.';
  }

  @override
  String get environmentStopLoseData => 'Zastavit a ztratit data';

  @override
  String get environmentStopTitle => 'Zastavit toto prostředí?';

  @override
  String get environmentTaskNeverRun => 'Zatím nespuštěno';

  @override
  String get environmentsAddCheck => 'Přidat kontrolu';

  @override
  String get environmentsAddOption => 'Přidat volbu';

  @override
  String get environmentsAddRole => 'Přidat roli';

  @override
  String get environmentsAdminOnly =>
      'Definice mohou měnit jen správci pracovního prostoru.';

  @override
  String get environmentsAfter => 'Počkat na tyto komponenty';

  @override
  String get environmentsAnchor => 'Kotva';

  @override
  String get environmentsAutoCreate => 'Spouštět automaticky';

  @override
  String get environmentsAutoCreateAll => 'V každém vhodném prostoru';

  @override
  String get environmentsAutoCreateOff => 'Nikdy';

  @override
  String get environmentsAutoCreatePrs => 'V prostorech pull requestů';

  @override
  String get environmentsBlank => 'Prázdná definice';

  @override
  String get environmentsCheckFix => 'Opravný příkaz';

  @override
  String get environmentsCheckHint => 'Nápověda';

  @override
  String get environmentsCommandHelp =>
      'Argumenty se oddělují mezerami. Argument s mezerou dejte do uvozovek.';

  @override
  String environmentsComponentCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count komponent',
      many: '$count komponenty',
      few: '$count komponenty',
      one: '1 komponenta',
    );
    return '$_temp0';
  }

  @override
  String get environmentsComponentId => 'ID';

  @override
  String get environmentsComposeBuild => 'Sestavit obrazy při spuštění';

  @override
  String get environmentsComposeFile => 'Soubor compose';

  @override
  String get environmentsComposeHttp => 'HTTP';

  @override
  String get environmentsComposeNoFile =>
      'Soubor compose se nepodařilo přečíst. Názvy služeb lze stále zadat v zobrazení JSON.';

  @override
  String get environmentsComposeServices => 'Služby';

  @override
  String get environmentsComposeServicesHint =>
      'Nechte všechny služby nezaškrtnuté, aby se spustily všechny.';

  @override
  String get environmentsConditionalArgs =>
      'Tento příkaz má podmíněné argumenty. Upravte ho v zobrazení JSON.';

  @override
  String get environmentsCwdPath => 'Pracovní cesta';

  @override
  String get environmentsCwdRole => 'Pracovní role';

  @override
  String get environmentsDeleteBody =>
      'Prostory ji už nemohou spustit. Běžící prostředí poběží, dokud se nezastaví.';

  @override
  String environmentsDeleteTitle(String name) {
    return 'Smazat $name?';
  }

  @override
  String get environmentsDescription =>
      'Co může každý prostor spustit a jaké úlohy spouštějí jeho worktree.';

  @override
  String get environmentsDraftFromRepo => 'Návrh z repozitáře';

  @override
  String get environmentsEmpty => 'Zatím žádné definice';

  @override
  String get environmentsEnabledWhen => 'Povoleno, když';

  @override
  String get environmentsEndpointRole => 'Role koncového bodu';

  @override
  String get environmentsFollowPrHead => 'Sledovat head pull requestu';

  @override
  String get environmentsForkApproval => 'Každé spuštění vyžaduje správce';

  @override
  String get environmentsForkDeny => 'Odmítnuto';

  @override
  String get environmentsForkPrs => 'Pull requesty z forků';

  @override
  String get environmentsForkRig => 'Spustit ve VM';

  @override
  String get environmentsIdleStop => 'Zastavit po minutách nečinnosti';

  @override
  String get environmentsIsolateHome =>
      'Dát aplikaci soukromý domovský adresář';

  @override
  String get environmentsIssues => 'Před uložením opravte';

  @override
  String environmentsJsonInvalid(String error) {
    return 'Neplatný JSON: $error';
  }

  @override
  String get environmentsKeepsData => 'Při zastavení si ponechá data';

  @override
  String get environmentsLinkConfirm => 'Propojit a schválit';

  @override
  String get environmentsLinkFile => 'Propojit soubor z repozitáře';

  @override
  String get environmentsLinkHelp =>
      'Čte se jen z výchozí větve a spouští se až po schválení.';

  @override
  String get environmentsLinkPath => 'Cesta';

  @override
  String get environmentsMaxRunning => 'Běžící současně';

  @override
  String get environmentsNamingProject => 'Projekt';

  @override
  String get environmentsNamingTemplate => 'Šablona názvu';

  @override
  String get environmentsNew => 'Nová definice';

  @override
  String get environmentsNewDefinitionName => 'Nové prostředí';

  @override
  String get environmentsNoChecks => 'Tato definice nemá žádné kontroly.';

  @override
  String get environmentsNoRuns => 'Zatím žádné testovací běhy';

  @override
  String get environmentsOnChange => 'Sledované cesty';

  @override
  String get environmentsOptionBool => 'Ano nebo ne';

  @override
  String get environmentsOptionEnum => 'Jedna z';

  @override
  String get environmentsOptionMulti => 'Několik z';

  @override
  String get environmentsOptionValues => 'Hodnoty';

  @override
  String get environmentsPlacement => 'Umístění';

  @override
  String get environmentsPlacementHost => 'Na hostiteli';

  @override
  String get environmentsPlacementRig => 'Ve VM';

  @override
  String get environmentsPrepareTask => 'Přípravná úloha';

  @override
  String get environmentsPrimaryEndpoint => 'Hlavní koncový bod';

  @override
  String get environmentsReadyHttp => 'Připraveno, až tato URL odpoví';

  @override
  String get environmentsRestartAlways => 'Vždy';

  @override
  String get environmentsRestartNever => 'Nikdy';

  @override
  String get environmentsRestartOn => 'Restartovat při změně těchto cest';

  @override
  String get environmentsRestartOnFailure => 'Při selhání';

  @override
  String get environmentsRestartPolicy => 'Restartovat';

  @override
  String get environmentsRigTtl => 'Životnost VM v hodinách';

  @override
  String get environmentsRunChecks => 'Spustit znovu';

  @override
  String get environmentsRunTest => 'Spustit test';

  @override
  String get environmentsSaved => 'Definice uložena';

  @override
  String get environmentsSectionComponents => 'Komponenty';

  @override
  String get environmentsSectionOptions => 'Volby spuštění';

  @override
  String get environmentsSectionSeedFiles => 'Výchozí soubory';

  @override
  String get environmentsSectionVariables => 'Proměnné';

  @override
  String get environmentsSeedHelp =>
      'Jedna cesta na řádek, zkopírováno z registrovaného checkoutu. Pull requesty z forků je nikdy nedostanou.';

  @override
  String get environmentsShellHelp =>
      'Zástupné symboly se zde nerozbalují. Čtěte místo toho proměnné CC_ENV_*.';

  @override
  String get environmentsSourceApprove => 'Schválit tuto verzi';

  @override
  String environmentsSourceCurrent(String path) {
    return '$path odpovídá schválené verzi.';
  }

  @override
  String get environmentsSourceNotice =>
      'Schválená verze běží, dokud neschválíte tuto.';

  @override
  String get environmentsTabJson => 'JSON';

  @override
  String get environmentsTabSource => 'Zdroj';

  @override
  String get environmentsTestHelp =>
      'Spustí jednorázové prostředí od začátku do konce: kontrola, spuštění, čekání na připravenost, zničení.';

  @override
  String get environmentsTestSaveFirst => 'Nejprve definici uložte.';

  @override
  String get environmentsTimeoutSeconds => 'Časový limit v sekundách';

  @override
  String get environmentsTitle => 'Prostředí';

  @override
  String get environmentsTriggerArchive => 'Před smazáním worktree';

  @override
  String get environmentsTriggerChange => 'Při změně sledovaných cest';

  @override
  String get environmentsTriggerCreate => 'Jednou na prostředí';

  @override
  String get environmentsTriggerManual => 'Na vyžádání';

  @override
  String get environmentsTriggerProvision => 'Při vytvoření worktree';

  @override
  String get environmentsTriggerStart => 'Při každém spuštění';

  @override
  String get environmentsTriggers => 'Spouští se';

  @override
  String get environmentsUnreadable =>
      'Tento klient nedokáže tuto definici přečíst.';

  @override
  String get environmentsUpdateAvailable => 'Dostupná aktualizace';

  @override
  String get environmentsUseShell => 'Použít příkaz shellu';

  @override
  String get environmentsUseSourceWarning =>
      'Nástroj pak běží nad vaším vlastním checkoutem. Berte ho jako pouze pro čtení.';

  @override
  String get environmentsWhenMissing => 'Když to prostoru chybí';

  @override
  String get environmentsWhenMissingAdd => 'Přidat do prostoru';

  @override
  String get environmentsWhenMissingSkip => 'Přeskočit';

  @override
  String get environmentsWhenMissingSource => 'Použít registrovaný checkout';

  @override
  String get environmentsUnsupported => 'Tento server prostředí nepodporuje.';

  @override
  String get environmentViewerUnavailable =>
      'Bez prohlížeče: server nemůže zachytit toto okno. Povolte na serveru aplikaci Control Center nahrávání obrazovky.';

  @override
  String get environmentHealthHealthy => 'V pořádku';

  @override
  String get environmentHealthUnhealthy => 'Nefunkční';

  @override
  String get environmentTerminalStale =>
      'Tento terminál byl otevřen před spuštěním prostředí, takže nemá jeho proměnné.';

  @override
  String get environmentTerminalFresh => 'Otevřít nový terminál';

  @override
  String get environmentsShellStays =>
      'Víceřádkový skript zůstává příkazem shellu: jeho řádky jsou jeho strukturou.';

  @override
  String get environmentsOverrides => 'Přepsání pracovního prostoru';

  @override
  String get environmentsOverridesHelp =>
      'Vlastní nastavení souboru jsou zde jen pro čtení. Přiřaďte jeho role k repozitářům tohoto pracovního prostoru nebo přepište libovolné pole jako JSON.';

  @override
  String get environmentsReposHelp =>
      'Repozitáře, které toto prostředí používá, každý přiřazený k roli.';

  @override
  String get environmentsComponentsHelp =>
      'Co prostředí spouští, v pořadí startu.';

  @override
  String get environmentsOptionsHelp =>
      'Volby nabízené při spuštění prostředí.';

  @override
  String get environmentsVariablesHelp =>
      'Nastavují se pro úlohy, procesy, aplikace a terminály prostoru.';

  @override
  String get environmentsChecksHelp =>
      'Co hostitel potřebuje, aby toto prostředí běželo.';

  @override
  String get environmentsIdleStopHelp => '0 ho nikdy nezastaví.';

  @override
  String get environmentsAnchorHelp =>
      'Prostor s tímto repozitářem může prostředí spustit.';

  @override
  String get environmentsRequiredHelp => 'Prostředí bez něj nemůže běžet.';

  @override
  String get environmentsFollowPrHeadHelp =>
      'Synchronizovat a obnovit, když se head pull requestu posune.';

  @override
  String get environmentsRecordNeedsFix => 'Vyžaduje opravu';

  @override
  String get environmentsCheckFile => 'Soubor';

  @override
  String get environmentsDiscardBody =>
      'Vaše úpravy této definice budou ztraceny.';

  @override
  String get environmentsWorktreeRuns => 'Běhy úloh worktree';

  @override
  String get environmentsNoWorktreeRuns =>
      'Zatím neběžela žádná úloha worktree.';

  @override
  String get environmentsLinkRoles => 'Role v tomto souboru';

  @override
  String get environmentsLinkNoFile =>
      'Soubor se z repozitáře nepodařilo přečíst. Role lze přiřadit po propojení.';

  @override
  String get guardrailClassHostExecution => 'Spouštět příkazy na hostiteli';

  @override
  String get guardrailClassControlPlaneWrite =>
      'Změnit prostory, konverzace a běhy';

  @override
  String get guardrailClassControlPlaneDelete =>
      'Smazat prostory, pipeline a běhy';

  @override
  String get guardrailClassAutomationChange =>
      'Změnit pipeline, spouštěče a rozvrhy';

  @override
  String get guardrailClassRunStart =>
      'Spustit běhy v jiných prostorech a pipeline';

  @override
  String get guardrailAlwaysAsks => 'Vždy se ptá člověka';

  @override
  String get environmentUrls => 'URL adresy';

  @override
  String get environmentScripts => 'Skripty';

  @override
  String get environmentNoneForSpace => 'Tento prostor nemá žádné prostředí';

  @override
  String get environmentNoneForPr => 'Tento pull request nemá žádné prostředí';

  @override
  String get environmentSetupBody =>
      'Prostředí spouští služby, skripty a URL adresy repozitáře pro jeden prostor. Nastavte ho jednou a každý prostor nad repozitářem ho může spustit.';

  @override
  String get environmentSetUp => 'Nastavit prostředí';

  @override
  String get environmentEditDefinition => 'Upravit definici';

  @override
  String get environmentOpenPanel => 'Otevřít prostředí';

  @override
  String get environmentStatusBlocked => 'Vyžaduje akci';

  @override
  String get environmentStateInTerminal => 'V terminálu';

  @override
  String get environmentWaitingInTerminal => 'Čeká na vás v terminálu';

  @override
  String get environmentOpenTerminal => 'Otevřít terminál';

  @override
  String get environmentSignInNeeded => 'Je potřeba se přihlásit';

  @override
  String get environmentDependencyNeeded =>
      'Něco, co je potřeba, není dostupné';

  @override
  String get environmentStartTerminalDone =>
      'Zde hotovo. Prostředí se stále spouští';

  @override
  String get environmentContinueInTerminal => 'Pokračovat v terminálu';

  @override
  String get environmentStartTerminalHint =>
      'Nástroj vás potřebuje v terminálu kvůli heslu nebo dotazu. Spouštění po dokončení pokračuje.';

  @override
  String get environmentStartTerminalReason =>
      'Tento terminál se otevřel, protože spouštění vás potřebuje';

  @override
  String get environmentStartTerminalTab => 'Nastavení prostředí';

  @override
  String get environmentsNothingRunning => 'Z této definice nic neběží.';

  @override
  String get searchPoliciesHint => 'Hledat zásady...';

  @override
  String get noPoliciesMatch => 'Hledání neodpovídají žádné zásady';

  @override
  String get memoryPolicyActive => 'Aktivní';

  @override
  String get memoryFactType => 'Typ';

  @override
  String get memoryTimesRecalled => 'Počet vybavení';

  @override
  String get memorySourceFacts => 'Zdrojová fakta';

  @override
  String get spaceSetupLogs => 'Protokoly nastavení';

  @override
  String get claudeCompactionTitle => 'Komprimace';

  @override
  String get claudeCompactionDescription =>
      'Jak Claude Code udržuje dlouhé konverzace v rámci kontextového okna.';

  @override
  String get claudeAutoCompactLabel => 'Automaticky komprimovat po';

  @override
  String claudeAutoCompactHint(String min, String max) {
    return 'Tokeny, od $min do $max. Ponechte prázdné pro výchozí hodnotu Claude Code.';
  }

  @override
  String claudeAutoCompactInvalid(String min, String max) {
    return 'Zadejte číslo od $min do $max.';
  }

  @override
  String get claudeIdleCompactLabel => 'Komprimovat nečinné konverzace';

  @override
  String claudeIdleCompactDescription(String threshold) {
    return 'Zkomprimuje konverzaci nad $threshold tokenů těsně před vypršením mezipaměti promptu, takže návrat k ní stojí méně. Každá komprimace čerpá z vašeho plánu.';
  }

  @override
  String get claudeCompactionSaveFailed =>
      'Toto nastavení se nepodařilo uložit.';

  @override
  String get navDesktopApp => 'Desktopová aplikace';

  @override
  String get desktopAppSettingsSubtitle =>
      'Ikona v oznamovací oblasti, zavírání okna a otevírání po přihlášení.';

  @override
  String get desktopSectionMenuBar => 'Řádek nabídek';

  @override
  String get desktopSectionTray => 'Oznamovací oblast';

  @override
  String get desktopTrayTitleMac => 'Zobrazit v řádku nabídek';

  @override
  String get desktopTrayTitle => 'Zobrazit v oznamovací oblasti';

  @override
  String get desktopTraySubtitle =>
      'Stav, co na vás čeká, vaše prostory a využití tarifu na jedno kliknutí.';

  @override
  String get desktopTrayMissingTitle => 'Oznamovací oblast nebyla nalezena';

  @override
  String get desktopTrayMissingBody =>
      'Toto prostředí nezobrazuje ikony v oznamovací oblasti. V GNOME nainstalujte rozšíření AppIndicator a potom Control Center restartujte.';

  @override
  String get desktopSectionClosing => 'Zavření okna';

  @override
  String get desktopCloseTitle => 'Po zavření okna';

  @override
  String get desktopCloseKeepRunning => 'Nechat běžet';

  @override
  String get desktopCloseQuit => 'Ukončit';

  @override
  String get desktopCloseKeepRunningSubtitleMac =>
      'Agenti a oznámení fungují dál. Okno znovu otevřete z Docku nebo z řádku nabídek.';

  @override
  String get desktopCloseKeepRunningSubtitle =>
      'Agenti a oznámení fungují dál. Okno znovu otevřete ikonou v oznamovací oblasti.';

  @override
  String get desktopCloseQuitSubtitle =>
      'Zavřením okna se Control Center ukončí. Oznámení přestanou chodit, dokud ho znovu neotevřete.';

  @override
  String get desktopCloseNeedsTray =>
      'Zapněte ikonu v oznamovací oblasti, aby Control Center běžel i se zavřeným oknem.';

  @override
  String get desktopSectionDictation => 'Diktování kdekoli';

  @override
  String get desktopDictationShortcutTitle => 'Klávesová zkratka';

  @override
  String get desktopDictationShortcutSubtitle =>
      'Stiskněte ji v libovolné aplikaci pro spuštění diktování a znovu pro vložení textu na místo kurzoru.';

  @override
  String get desktopDictationRecord => 'Zaznamenat zkratku';

  @override
  String get desktopDictationRecording => 'Stiskněte zkratku…';

  @override
  String get desktopDictationClear => 'Odebrat zkratku';

  @override
  String get desktopDictationInvalid =>
      'Zkombinujte modifikační klávesu s písmenem, číslicí nebo mezerníkem, případně použijte funkční klávesu.';

  @override
  String get desktopDictationReserved =>
      'Systém nebo většina aplikací tuto kombinaci již používá. Zvolte jinou.';

  @override
  String get desktopDictationUnsupported =>
      'Tento systém neumožňuje aplikacím držet zkratku, když je v popředí jiná aplikace.';

  @override
  String get desktopDictationPermissionTitle =>
      'Povolit aplikaci Control Center psát do jiných aplikací';

  @override
  String get desktopDictationPermissionBody =>
      'macOS před tím, než jedna aplikace začne psát do jiné, žádá o oprávnění Zpřístupnění. Bez něj se diktovaný text zkopíruje a vložíte ho sami.';

  @override
  String get desktopDictationPermissionAction => 'Požádat o oprávnění';

  @override
  String get desktopDictationCopyOnly =>
      'V tomto systému se diktovaný text zkopíruje do schránky, abyste ho mohli vložit.';

  @override
  String get dictationHudInserted => 'Vloženo';

  @override
  String get dictationHudCopied => 'Zkopírováno. Vložte to, kam potřebujete.';

  @override
  String get dictationHudNothingHeard => 'Nic nebylo slyšet';

  @override
  String get dictationHudCancel => 'Zrušit diktování';

  @override
  String get dictationHudStop => 'Zastavit a vložit';

  @override
  String desktopDictationTaken(String shortcut) {
    return '$shortcut už používá jiná aplikace nebo systém. Zaznamenejte jinou zkratku.';
  }

  @override
  String get desktopSectionLogin => 'Spuštění';

  @override
  String get desktopLoginTitle => 'Otevřít po přihlášení';

  @override
  String get desktopLoginSubtitle =>
      'Spustí Control Center po přihlášení, aby oznámení přicházela hned od začátku.';

  @override
  String get desktopLoginUnsupported =>
      'Tento systém nepodporuje otevírání aplikací po přihlášení.';

  @override
  String get desktopLoginNeedsApproval =>
      'Zapnutí dokončíte povolením aplikace Control Center v sekci Položky po přihlášení.';

  @override
  String get desktopLoginOpenLoginItems => 'Otevřít Položky po přihlášení';

  @override
  String get desktopLoginRefused =>
      'Systém změnu nepřijal. Možná ji spravuje váš správce.';

  @override
  String get desktopLoginStartHiddenTitle => 'Spustit na pozadí';

  @override
  String get desktopLoginStartHiddenSubtitleMac =>
      'Po přihlášení se otevře bez okna. Najdete ho v Docku nebo v řádku nabídek.';

  @override
  String get desktopLoginStartHiddenSubtitle =>
      'Po přihlášení se otevře bez okna. Najdete ho v oznamovací oblasti.';

  @override
  String get desktopLoginStartHiddenNeedsTray =>
      'Vyžaduje ikonu v oznamovací oblasti, aby šlo okno otevřít.';

  @override
  String get closeToTrayPromptTitle => 'Nechat Control Center běžet?';

  @override
  String get closeToTrayPromptBody =>
      'Se zavřeným oknem agenti dál pracují a oznámení dál přicházejí. Okno znovu otevřete ikonou v oznamovací oblasti. Změnit to můžete v Nastavení → Desktopová aplikace.';

  @override
  String get closeToTrayPromptQuit => 'Ukončit';

  @override
  String get closeToTrayPromptKeepRunning => 'Nechat běžet';

  @override
  String get trayStatusOffline => 'Offline';

  @override
  String get trayStatusReconnecting => 'Znovu se připojuje…';

  @override
  String trayStatusNeedsYou(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count na vás čeká',
      many: '$count na vás čeká',
      few: '$count na vás čekají',
      one: '1 na vás čeká',
    );
    return '$_temp0';
  }

  @override
  String trayStatusWorking(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pracuje',
      many: '$count pracuje',
      few: '$count pracují',
      one: '1 pracuje',
    );
    return '$_temp0';
  }

  @override
  String get trayStatusAllQuiet => 'Vše v klidu';

  @override
  String trayTooltip(String status) {
    return 'Control Center · $status';
  }

  @override
  String trayMenuSpaceQuestions(String space, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count otázek',
      many: '$count otázek',
      few: '$count otázky',
      one: '1 otázka',
    );
    return '$space · $_temp0';
  }

  @override
  String trayApprovalsWaiting(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count schválení čeká',
      many: '$count schválení čeká',
      few: '$count schválení čekají',
      one: '1 schválení čeká',
    );
    return '$_temp0';
  }

  @override
  String get trayMenuOpen => 'Otevřít Control Center';

  @override
  String get trayMenuSettings => 'Nastavení…';

  @override
  String get trayMenuQuit => 'Ukončit Control Center';

  @override
  String get trayPanelNoWorkspace =>
      'Otevřete Control Center a vyberte pracovní prostor.';

  @override
  String get trayPanelOpenApp => 'Otevřít Control Center';

  @override
  String get trayPanelSettings => 'Nastavení desktopové aplikace';

  @override
  String get trayPanelNeedsYou => 'Čeká na vás';

  @override
  String get trayPanelApprovals => 'Schválení';

  @override
  String get trayPanelSpaces => 'Prostory';

  @override
  String get trayPanelNoSpaces => 'Zatím žádné prostory.';

  @override
  String trayPanelAllSpaces(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Všech $count prostorů',
      many: 'Všech $count prostorů',
      few: 'Všechny $count prostory',
      one: 'Všechny prostory',
    );
    return '$_temp0';
  }

  @override
  String get trayPanelUsage => 'Využití';

  @override
  String get trayPanelSwitchWorkspace => 'Přepnout pracovní prostor';

  @override
  String signInToProvider(String provider) {
    return 'Přihlásit se k $provider';
  }

  @override
  String get linearConnectAutomation => 'Připojit Linear pro automatizaci';

  @override
  String signInOpeningBrowser(String provider) {
    return 'Otevírání $provider v prohlížeči…';
  }

  @override
  String get signInFailedTitle => 'Přihlášení nebylo dokončeno';

  @override
  String get signInReopenPage => 'Znovu otevřít přihlašovací stránku';

  @override
  String get signInCodePrompt =>
      'Potvrďte v prohlížeči a poté zadejte zobrazený kód.';

  @override
  String get signInCodeMalformed =>
      'To nevypadá jako přihlašovací kód. Kódy mají 8 písmen a číslic.';

  @override
  String get signInCodeDeepLinkHint =>
      'Pokud prohlížeč nabídne otevření Control Center, povolte to a kód nebudete muset psát.';

  @override
  String signInSucceeded(String provider, String account) {
    return 'Přihlášeno k $provider jako $account';
  }

  @override
  String signInSucceededNoAccount(String provider) {
    return 'Přihlášeno k $provider';
  }

  @override
  String get signInErrorExpired => 'Toto přihlášení vypršelo. Začněte znovu.';

  @override
  String signInErrorAccessDenied(String provider) {
    return 'Přihlášení k $provider bylo zrušeno nebo zamítnuto.';
  }

  @override
  String signInErrorScopeMismatch(String provider) {
    return '$provider udělil méně oprávnění, než Control Center potřebuje. Přihlaste se znovu a schvalte všechna oprávnění.';
  }

  @override
  String get signInErrorInvalidCode =>
      'Tento kód k tomuto přihlášení nepatří. Zkontrolujte ho a zkuste to znovu.';

  @override
  String get signInErrorTooManyCodes =>
      'Příliš mnoho chybných kódů. Spusťte přihlášení znovu.';

  @override
  String get signInErrorStaleRequest =>
      'Toto přihlášení už není otevřené: bylo zrušeno, použito nebo nahrazeno. Spusťte je znovu.';

  @override
  String get signInErrorInvalidRequest =>
      'Server nedokázal přečíst tento požadavek na přihlášení. Spusťte ho znovu.';

  @override
  String get signInErrorRateLimited =>
      'Právě teď je příliš mnoho požadavků. Počkejte chvilku a zkuste to znovu.';

  @override
  String signInErrorStoreFailed(String provider) {
    return '$provider přihlášení přijal, ale server ho nedokázal uložit. Zkuste to znovu.';
  }

  @override
  String signInErrorProviderUnavailable(String provider) {
    return '$provider právě neodpovídá. Zkuste to znovu za pár minut.';
  }

  @override
  String signInErrorExchangeFailed(String provider) {
    return '$provider přihlášení přijal, ale server ho nedokázal dokončit. Zkuste to znovu.';
  }

  @override
  String signInErrorMisconfigured(String provider) {
    return 'Aplikace $provider na tomto serveru je špatně nastavená. Požádejte vlastníka serveru o kontrolu Nastavení → Server → Jednotné přihlášení.';
  }

  @override
  String signInErrorNeedsSignIn(String provider) {
    return 'Vaše přihlášení k $provider vypršelo. Přihlaste se znovu, abyste mohli dál pracovat pod svým jménem.';
  }

  @override
  String signInErrorNotInstalled(String provider) {
    return 'Aplikace $provider není nainstalovaná tam, kde je potřeba. Nainstalujte ji a zkuste to znovu.';
  }

  @override
  String get signInErrorTeamBoundElsewhere =>
      'Tento pracovní prostor Slack je už připojený k jinému serveru Control Center.';

  @override
  String get signInErrorNotAdmin =>
      'Pracovní prostor Slack může poprvé připojit ke Control Center jen jeho správce nebo vlastník. Požádejte některého z nich, aby aplikaci přidal.';

  @override
  String signInErrorSuspended(String provider) {
    return 'Aplikace $provider je pozastavená. Obnovte ji na $provider a zkuste to znovu.';
  }

  @override
  String get signInErrorInstallBlocked =>
      'Control Center Connect zablokoval tento server. Obraťte se na provozovatele svého serveru Connect.';

  @override
  String get signInErrorUnknown =>
      'Přihlášení selhalo z důvodu, který server neuvedl. Zkuste to znovu.';

  @override
  String get signInPhishingTitle => 'Přihlášení nebylo zahájeno zde';

  @override
  String get signInPhishingBody =>
      'Toto přihlášení nebylo zahájeno z této aplikace. Pokud vám tento odkaz někdo poslal, nepokračujte.';

  @override
  String get signInPhishingDetail =>
      'Nic nebylo odesláno. Dokončení přihlášení, které zahájil někdo jiný, by připojilo váš účet k jeho serveru.';

  @override
  String signInRequiredTitle(String provider) {
    return 'Je potřeba přihlášení k $provider';
  }

  @override
  String signInRequiredBody(String provider) {
    return 'Tato akce běží pod vaším jménem na $provider a nejste přihlášeni. Přihlaste se a zkuste to znovu.';
  }

  @override
  String signInRequiredBanner(String provider) {
    return 'Nejste přihlášeni k $provider. Vše, co tu děláte, běží pod vaším jménem, proto se nejdřív přihlaste.';
  }

  @override
  String signInUnavailable(String provider) {
    return 'Přihlášení k $provider zatím na tomto serveru není nastavené.';
  }

  @override
  String get githubInstallations => 'Instalace aplikace GitHub';

  @override
  String get githubInstallationsDescription =>
      'Kde je aplikace GitHub nainstalovaná, mezi účty, kterým patří repozitáře tohoto pracovního prostoru.';

  @override
  String get githubInstallationsEmpty =>
      'Aplikace GitHub není nainstalovaná na žádném účtu, kterému patří repozitáře tohoto pracovního prostoru.';

  @override
  String get githubInstallApp => 'Nainstalovat aplikaci GitHub';

  @override
  String get githubInstallationSuspended => 'Pozastaveno';

  @override
  String get linearAutomationTitle => 'Automatizace Linear';

  @override
  String get linearAutomationHint =>
      'Umožňuje agentům a pipelinám tohoto pracovního prostoru jednat v Linear jako aplikace, ne jako osoba. Připojují ji správci prostoru.';

  @override
  String linearAutomationConnectedAs(String account) {
    return 'Připojeno k $account';
  }

  @override
  String get connectModeHosted => 'Použít aplikace Control Center';

  @override
  String get connectModeHostedDisclosure =>
      'Přihlášení probíhají přes Control Center Connect. Connect každé přihlášení zapečetí tak, aby ho mohl otevřít jen tento server, vydává tokeny GitHub omezené na jeden repozitář, nedrží žádný klíč k repozitáři a nikdy nedostane váš zdrojový kód.';

  @override
  String get connectModeOwn => 'Použít vlastní aplikace';

  @override
  String get connectModeOwnHint =>
      'Zaregistrujte aplikace GitHub, Google a Linear sami v Nastavení → Server → Jednotné přihlášení a vlastní aplikaci Slack každého pracovního prostoru připojte v Pracovní prostor → Integrace, kde si pracovní prostor může zvolit i vlastní aplikace nebo Connect. „Vytvořit moji GitHub App“ nastaví GitHub jedním krokem.';

  @override
  String get connectModeCustom => 'Použít vlastní server Connect';

  @override
  String get connectModeCustomHint =>
      'Vaše organizace provozuje vlastní server Connect. Přihlášení jdou tam místo na server Control Center.';

  @override
  String get connectModeUnset => 'Zatím nenastaveno';

  @override
  String get connectCustomUrlLabel => 'URL serveru Connect';

  @override
  String get connectCustomUrlInvalid =>
      'Zadejte adresu HTTPS, například https://connect.example.com.';

  @override
  String get connectCustomUrlLoopbackHint =>
      'Prosté HTTP dosáhne jen na Connect na tomto počítači. Pro cokoli v síti použijte HTTPS.';

  @override
  String get connectErrorHostedUnprovisioned =>
      'Hostované aplikace Control Center v tomto sestavení zatím nejsou k dispozici. Použijte vlastní aplikace nebo vlastní server Connect.';

  @override
  String get connectErrorSignature =>
      'Konfigurace Connect neprošla kontrolou podpisu. Přihlášení přes Connect jsou pozastavena, dokud nebude znovu ověřena.';

  @override
  String get connectErrorRollback =>
      'Connect poskytl starší konfiguraci, než jakou už tento server viděl, proto byla odmítnuta. Přihlášení přes Connect jsou pozastavena.';

  @override
  String get connectErrorUnreachable =>
      'Tento server se teď nemůže spojit s Connect. Přihlášení, která ho používají, budou selhávat, dokud nebude zpět.';

  @override
  String get connectErrorInstallBlocked =>
      'Connect zablokoval ID instalace tohoto serveru. Obraťte se na provozovatele svého serveru Connect.';

  @override
  String get connectErrorPinsChanged => 'Aplikace Connect se změnily';

  @override
  String get connectErrorProtocol =>
      'Connect odpověděl způsobem, kterému tento server nerozumí. Aktualizujte server nebo zkontrolujte URL Connect.';

  @override
  String get connectErrorUnknown =>
      'Connect nahlásil problém bez vysvětlení. Spusťte test a zkuste to znovu.';

  @override
  String get connectPinsConfirmHint =>
      'Váš server Connect teď uvádí jiné aplikace GitHub, Google, Linear nebo Slack, než jaké si tento server při prvním použití připnul. Důvěřujte jim jen tehdy, pokud vás na to jeho provozovatel upozornil.';

  @override
  String get connectConfirmPins => 'Důvěřovat novým aplikacím';

  @override
  String get connectStale =>
      'Používaná konfigurace je starší, než se čekalo. Spusťte test a obnovte ji.';

  @override
  String get connectLaneSourceOwn => 'Vlastní aplikace';

  @override
  String get connectLaneSourceConnect => 'Connect';

  @override
  String get connectLaneSourceOff => 'Vypnuto';

  @override
  String get connectTitle => 'Control Center Connect';

  @override
  String get connectDescription =>
      'Čí aplikace tento server používá pro GitHub, Google Calendar, Linear, Slack a vyhledávání GIFů.';

  @override
  String get connectFactMode => 'Přihlašovací aplikace';

  @override
  String get connectHealthDown => 'Nefunguje';

  @override
  String get connectLocked =>
      'Toto určuje CC_CONNECT_URL v prostředí tohoto serveru. Změňte to tam a server restartujte.';

  @override
  String get connectLanesTitle => 'Kde probíhá každé přihlášení';

  @override
  String get connectLanesDescription =>
      'Vlastní aplikace má pro svého poskytovatele vždy přednost před Connect.';

  @override
  String get connectServerGroup => 'Tento server';

  @override
  String get connectInstallId => 'ID instalace';

  @override
  String get connectInstallIdHint =>
      'Identifikuje tento server vůči Connect. Předejte ho vlastníkovi organizace nebo provozovateli Connect, který o něj požádá.';

  @override
  String get connectInstallIdEmpty =>
      'Přidělí se, když tento server poprvé použije Connect.';

  @override
  String get connectTestOk => 'Connect funguje.';

  @override
  String get connectRotateKey => 'Vyměnit klíč';

  @override
  String get connectRotateKeyTitle => 'Vyměnit klíč Connect tohoto serveru?';

  @override
  String get connectRotateKeyBody =>
      'Tento server dostane nový klíč a nové ID instalace a staré ID je v Connectu vyřazeno: přihlášení zapečetěná pod ním a starý klíč tam přestanou fungovat, takže se všichni, kdo se přihlásili přes Connect, musí přihlásit znovu. Už vydané tokeny fungují do vypršení platnosti. Přihlášení přes vaše vlastní aplikace nejsou dotčena. Pokud Connect nelze kontaktovat, nic se nezmění a můžete to zkusit znovu.';

  @override
  String get connectRotateKeyDone =>
      'Klíč vyměněn. Všichni, kdo se přihlásili přes Connect, se musí přihlásit znovu.';

  @override
  String get connectCliLabel => 'Z terminálu';

  @override
  String get onboardingStepSignIn => 'Přihlášení';

  @override
  String get onboardingStepTickets => 'Tickety';

  @override
  String get onboardingTicketsTitle => 'Kde budou vaše tickety uloženy?';

  @override
  String get onboardingTicketsSubtitle =>
      'Ponechte tickety v Control Center, nebo pracujte s těmi, které má váš tým již v Linear. S Linear se přihlaste, aby se vaše práce tam prováděla jménem vás. Toto můžete změnit později v Nastavení → Pracovní prostor → Integrace.';

  @override
  String get onboardingConnectTitle => 'Zvolte, jak se lidé přihlašují';

  @override
  String get onboardingConnectSubtitle =>
      'Control Center pracuje s GitHubem, Google Calendar, Linear, Slackem a vyhledáváním GIFů přes aplikace registrované u každého poskytovatele. Zvolte, čí aplikace tento server používá. Později to můžete změnit v Nastavení → Server → Jednotné přihlášení.';

  @override
  String get onboardingConnectOwnNext =>
      'Vytvořte teď aplikaci GitHub pro tento server, nebo přidejte své aplikace později v Nastavení → Server → Jednotné přihlášení.';

  @override
  String get providerServiceApiKey => 'Servisní klíč API';

  @override
  String get providerAppPartial => 'Nastavení není dokončené';

  @override
  String providerAppMissingFields(String fields) {
    return 'Stále chybí: $fields. Dokud nebudou vyplněna všechna pole, přihlášení pro tohoto poskytovatele se odmítají, místo aby šla přes Connect.';
  }

  @override
  String get providerAppsGroupSignInLinearDescription =>
      'ID klienta přihlašuje členy. Servisní klíč API umožňuje tomuto serveru samostatně číst a zapisovat v Linear.';

  @override
  String get providerCallbackUrls => 'Adresy URL zpětného volání';

  @override
  String get providerCallbackUrlHint =>
      'Zaregistrujte ji u poskytovatele přesně tak, jak je zobrazena.';

  @override
  String get providerAppCreateGitHubTitle => 'Vytvořit aplikaci GitHub';

  @override
  String get providerAppCreateGitHubHint =>
      'GitHub zaregistruje aplikaci se správnými oprávněními a zpětným voláním a předá její přihlašovací údaje tomuto serveru. Nic není třeba kopírovat ručně.';

  @override
  String get providerAppCreateGitHub => 'Vytvořit moji aplikaci GitHub';

  @override
  String get providerAppCreateGitHubOrg => 'Organizace (volitelné)';

  @override
  String get providerAppCreateGitHubOrgHint =>
      'Nechte prázdné a aplikace vznikne pod vaším vlastním účtem GitHub. Pod organizací ji může vytvořit jen vlastník organizace.';

  @override
  String get providerAppSignInReady => 'Lidé se mohou přihlásit.';

  @override
  String get chatLinkWaiting => 'Čeká se na vaši přímou zprávu…';

  @override
  String chatLinkClaimTitle(String provider) {
    return 'Je to váš účet $provider?';
  }

  @override
  String chatLinkClaimBody(String provider) {
    return 'Tento účet poslal botovi váš kód. Potvrďte jen tehdy, když je váš: po propojení bude to, co v $provider pošle, jednat za vás v tomto pracovním prostoru.';
  }

  @override
  String get chatLinkDecline => 'Odmítnout';

  @override
  String chatLinkDeclined(String provider) {
    return 'Nic nebylo propojeno. Pokud chcete svůj účet $provider stále propojit, vyžádejte si nový kód.';
  }

  @override
  String get chatLinkNewCode => 'Získat nový kód';

  @override
  String signInAddControlCenter(String provider) {
    return 'Přidat Control Center do $provider';
  }

  @override
  String signInAddedControlCenter(String workspace) {
    return 'Control Center byl přidán do $workspace';
  }

  @override
  String chatSharedAppHint(String provider) {
    return 'Nainstaluje sdílenou aplikaci Control Center do vašeho pracovního prostoru $provider. Není třeba vytvářet aplikaci ani vkládat token.';
  }

  @override
  String chatAddToProvider(String provider) {
    return 'Přidat do $provider';
  }

  @override
  String get chatSharedAppConnected =>
      'Běží na sdílené aplikaci Control Center, takže tu nejsou žádné tokeny ani nastavení bota ke správě.';

  @override
  String get chatTicketDraftsTitle => 'Návrhy ticketů z chatu';

  @override
  String get chatTicketDraftsDescription =>
      'Návrh se stane ticketem v backlogu, až když ho tady vytvoříte. Ponechané návrhy se po jednom dni zahodí.';

  @override
  String chatTicketDraftFrom(String provider) {
    return 'Z $provider';
  }

  @override
  String get chatTicketDraftCreate => 'Vytvořit ticket';

  @override
  String chatTicketDraftCreated(String key) {
    return 'Vytvořeno: $key';
  }

  @override
  String workspaceProviderAppMissingFields(String fields) {
    return 'Stále chybí: $fields. Dokud nejsou vyplněna všechna pole, je tento poskytovatel v tomto pracovním prostoru vypnutý. Nevrací se k aplikaci serveru.';
  }

  @override
  String get workspaceProviderAppClientChangeHint =>
      'Změna aplikace odhlásí všechny v tomto pracovním prostoru. Přihlásí se znovu přes novou aplikaci.';

  @override
  String get workspaceProviderAppKlipyKey => 'Klíč aplikace';

  @override
  String get workspaceProviderAppKlipyHint =>
      'Vyhledávání GIFů v tomto pracovním prostoru používá tento klíč.';

  @override
  String get settingsWorkspaceIntegrations => 'Integrace';

  @override
  String get settingsWorkspaceIntegrationsDescription =>
      'Hostování kódu, úkoly, kalendář, chat a vyhledávání GIFů v tomto pracovním prostoru a aplikace, přes které se přihlašují.';

  @override
  String get workspaceConnectDescription =>
      'Aplikace, které tento pracovní prostor používá pro GitHub, Google Calendar, Linear, Slack a vyhledávání GIFů. Pokud správce nevybere jinak, řídí se tímto serverem.';

  @override
  String get workspaceConnectModeInherit => 'Stejné jako tento server';

  @override
  String get workspaceConnectInheritHosted =>
      'Tento server používá aplikace Control Center.';

  @override
  String workspaceConnectInheritCustom(String url) {
    return 'Tento server používá server Connect na adrese $url.';
  }

  @override
  String get workspaceConnectInheritOwn =>
      'Tento server používá vlastní aplikace.';

  @override
  String get workspaceConnectInheritUnset =>
      'Vlastník serveru ještě nevybral, takže platí vlastní aplikace serveru.';

  @override
  String get workspaceConnectOwnHint =>
      'Používají se pouze aplikace tohoto pracovního prostoru. Přidejte každou z nich níže u jejího poskytovatele. Poskytovatel bez vlastní aplikace je zde vypnutý; místo něj se nepoužijí aplikace tohoto serveru ani Connect.';

  @override
  String get workspaceConnectCustomUrlHint =>
      'Pouze HTTPS. Adresy v privátní nebo místní síti jsou odmítnuty.';

  @override
  String get workspaceConnectLocked =>
      'CC_CONNECT_URL v prostředí tohoto serveru určuje, kam přihlášení směřují, takže tento pracovní prostor nemůže zvolit vlastní Connect. Může se řídit tímto serverem nebo používat vlastní aplikace.';

  @override
  String get workspaceConnectSwitchTitle =>
      'Přepnout přihlašovací aplikace tohoto pracovního prostoru?';

  @override
  String get workspaceConnectSwitchBody =>
      'Všichni v tomto pracovním prostoru se musí znovu přihlásit do GitHubu, Linearu a Google Calendar přes nové aplikace. Přihlášení provedená přes současné aplikace zde přestanou fungovat.';

  @override
  String get workspaceConnectSwitchAction => 'Přepnout aplikace';

  @override
  String get workspaceConnectLanesDescription =>
      'Řídí se výběrem výše. Poskytovatel se nikdy nevrací k jiné aplikaci.';

  @override
  String get workspaceConnectLaneWorkspaceOwn => 'Aplikace pracovního prostoru';

  @override
  String get workspaceConnectLaneServerOwn => 'Aplikace serveru';

  @override
  String get workspaceGitHubAppTitle => 'GitHub App';

  @override
  String get workspaceGitHubAppOwnDescription =>
      'Vlastní App tohoto pracovního prostoru jedná za jeho repozitáře a přihlašuje členy. Nikdy se nevrací k App tohoto serveru ani ke Connectu.';

  @override
  String get workspaceGitHubAppSharedDescription =>
      'Tento pracovní prostor používá GitHub App, kterou poskytují jeho přihlašovací aplikace. Nainstalujte ji na účty, kterým patří vaše repozitáře.';

  @override
  String get workspaceGitHubAppActingTitle => 'Jedná za tento pracovní prostor';

  @override
  String get workspaceGitHubAppActingDescription =>
      'Bot App komentuje, kontroluje a hlasuje v pull requestech v repozitářích tohoto pracovního prostoru.';

  @override
  String workspaceOwnAppTitle(String provider) {
    return 'Aplikace $provider';
  }

  @override
  String workspaceOwnAppDescription(String provider) {
    return 'Přihlášení a požadavky $provider v tomto pracovním prostoru používají pouze tuto aplikaci.';
  }

  @override
  String get workspaceGifsTitle => 'GIFy';

  @override
  String get workspaceGifsSourceWorkspaceOwn =>
      'Vyhledávání GIFů používá klíč Klipy tohoto pracovního prostoru.';

  @override
  String get workspaceGifsSourceServerOwn =>
      'Vyhledávání GIFů používá klíč Klipy tohoto serveru.';

  @override
  String get workspaceGifsSourceConnect =>
      'Vyhledávání GIFů běží přes Control Center Connect.';

  @override
  String get workspaceGifsSourceOff =>
      'Vyhledávání GIFů je v tomto pracovním prostoru vypnuté.';

  @override
  String openOnForge(String forge) {
    return 'Otevřít na $forge';
  }

  @override
  String prFilesTruncatedNotice(String forge, int count) {
    return 'Zobrazeno prvních $count souborů. $forge zbytek nevypisuje.';
  }

  @override
  String get connectForgeToLoadPrs =>
      'Připojte hostování kódu a načtěte pull requesty';

  @override
  String get connectForgeHint =>
      'Připojte GitHub, GitLab nebo Bitbucket v Nastavení → Vy → Profil';

  @override
  String get addForgeRepoPrompt =>
      'Přidejte alespoň jeden repozitář na GitHubu, GitLabu nebo Bitbucketu, abyste viděli pull requesty';

  @override
  String get composePrNoForgeRepo => 'Není vybrán žádný hostovaný repozitář';

  @override
  String get composePrNoForgeRepoHint =>
      'Vyberte pracovní prostor s repozitářem na GitHubu, GitLabu nebo Bitbucketu a otevřete pull request.';

  @override
  String composePrForgeNotConnected(String forge) {
    return 'Připojte $forge, abyste v tomto repozitáři mohli otevřít pull request';
  }

  @override
  String connectionNeedsSignInAs(String provider, String account) {
    return 'Vaše přihlášení k $provider jako $account vypršelo. Přihlaste se znovu.';
  }

  @override
  String get connectionPaused =>
      'Pozastaveno: přihlašovací služba tohoto pracovního prostoru se změnila';

  @override
  String connectionUnreachable(String provider) {
    return '$provider teď není dostupný. Zkouší se znovu.';
  }

  @override
  String get forgeSignInBannerPausedBody =>
      'Vaše přihlášení zůstává zachované a znovu začne fungovat, jakmile bude služba zpět. Správce pracovního prostoru může nastavení přihlášení zkontrolovat v Integracích.';

  @override
  String get signInErrorAttemptUnknown =>
      'Server se restartoval. Začněte přihlášení znovu.';

  @override
  String signInUnavailableNotConfigured(String provider) {
    return 'Přihlášení přes $provider není pro tento pracovní prostor nastavené.';
  }

  @override
  String signInUnavailableMisconfigured(String provider, String error) {
    return 'Přihlášení přes $provider je nastavené chybně: $error';
  }

  @override
  String signInUnavailableOwnAppMissing(String provider) {
    return 'Tento pracovní prostor používá vlastní aplikace, ale nemá aplikaci pro $provider.';
  }

  @override
  String signInUnavailableConnectUnprovisioned(String provider) {
    return 'Tato verze nedokáže ověřit Control Center Connect, proto je přihlášení přes $provider vypnuté.';
  }

  @override
  String get signInUnavailableConnectPinsPending =>
      'Přihlašovací služba tohoto pracovního prostoru změnila identitu. Správce ji musí potvrdit.';

  @override
  String get signInUnavailableConnectUnreachable =>
      'Přihlašovací služba tohoto pracovního prostoru teď není dostupná.';

  @override
  String get signInUnavailableConnectUrlInvalid =>
      'Adresa přihlašovací služby tohoto pracovního prostoru chybí nebo je neplatná.';

  @override
  String get signInUnavailableBlockedByEnvironment =>
      'Provozovatel serveru přihlašovací službu pevně nastavil, takže volba tohoto pracovního prostoru neplatí.';

  @override
  String signInUnavailableLaneNotOffered(String provider) {
    return 'Přihlašovací služba tohoto pracovního prostoru nenabízí $provider.';
  }

  @override
  String get signInOpenIntegrations => 'Otevřít integrace';

  @override
  String get signInOpenServerSettings => 'Otevřít nastavení přihlášení';

  @override
  String forgeTokenRequiredBody(String provider) {
    return 'Tato akce běží pod vaším jménem na $provider a nepřidali jste token. Přidejte ho a zkuste to znovu.';
  }

  @override
  String disconnectProviderTitle(String provider) {
    return 'Odpojit $provider?';
  }

  @override
  String disconnectProviderBody(String provider) {
    return 'Abyste mohli pracovat na repozitářích v $provider, budete ho muset připojit znovu.';
  }

  @override
  String disconnectScopeWorkspaceBody(String provider) {
    return 'Tímto odpojíte $provider jen v tomto pracovním prostoru. Ostatní pracovní prostory si ponechají vlastní připojení.';
  }

  @override
  String disconnectScopeGlobalBody(String provider) {
    return 'Tímto odpojíte $provider ve všech pracovních prostorech, které toto připojení sdílejí.';
  }

  @override
  String disconnectedFromWorkspace(String provider) {
    return '$provider odpojen od tohoto pracovního prostoru';
  }

  @override
  String disconnectedFromAllWorkspaces(String provider) {
    return '$provider odpojen od všech pracovních prostorů';
  }

  @override
  String repoAccessInstallTitle(String owner) {
    return 'Nainstalujte GitHub App na $owner';
  }

  @override
  String repoAccessInstallBody(String repos) {
    return 'Automatizace se k $repos nedostane, dokud tam aplikace nebude nainstalovaná.';
  }

  @override
  String repoAccessSelectTitle(String repos) {
    return 'Přidejte $repos mezi repozitáře GitHub App';
  }

  @override
  String get repoAccessSelectBody =>
      'Aplikace je na tomto účtu nainstalovaná, ale tyto repozitáře zatím nevidí.';

  @override
  String get repoAccessChooseRepos => 'Vybrat repozitáře';

  @override
  String get repoAccessSuspendedTitle => 'Instalace GitHub App je pozastavena';

  @override
  String repoAccessSuspendedBody(String repos) {
    return 'Automatizace pro $repos je pozastavená, dokud vlastník účtu neobnoví instalaci na GitHubu.';
  }

  @override
  String get repoAccessAutomationPausedTitle => 'Automatizace je pozastavená';

  @override
  String repoAccessOwnerCannotSeeBody(String repos) {
    return 'Osoba odpovědná za automatizaci tohoto pracovního prostoru už $repos nevidí, takže tam jejím jménem nic neběží.';
  }

  @override
  String repoAccessOwnerNotSignedInBody(String repos) {
    return 'Osoba odpovědná za automatizaci tohoto pracovního prostoru není přihlášená ke forge, takže automatizace pro $repos čeká, dokud se nepřihlásí.';
  }

  @override
  String repoAccessTransient(String repos) {
    return 'Přístup k $repos se nepodařilo ověřit. Zkouší se znovu.';
  }

  @override
  String repoAccessAskAdmins(String admins) {
    return 'Požádejte o opravu: $admins.';
  }

  @override
  String get repoAccessAskAnAdmin =>
      'Požádejte o opravu správce pracovního prostoru.';

  @override
  String hiddenReposSignIn(int count, String forge) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Přihlaste se k $forge, abyste viděli pull requesty z dalších repozitářů: $count',
      one:
          'Přihlaste se k $forge, abyste viděli pull requesty z dalšího repozitáře',
    );
    return '$_temp0';
  }

  @override
  String hiddenReposNoForgeAccess(int count, String forge) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Skryté repozitáře, které váš účet $forge nevidí: $count',
      one: '1 repozitář je skrytý, protože ho váš účet $forge nevidí',
    );
    return '$_temp0';
  }

  @override
  String hiddenReposNoGrant(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Skryté repozitáře, ke kterým v tomto pracovním prostoru nemáte přístup: $count',
      one:
          '1 repozitář je skrytý, protože k němu v tomto pracovním prostoru nemáte přístup',
    );
    return '$_temp0';
  }

  @override
  String hiddenReposChecking(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ověřuje se váš přístup k dalším repozitářům: $count…',
      one: 'Ověřuje se váš přístup k dalšímu repozitáři…',
    );
    return '$_temp0';
  }

  @override
  String get repoLinkAccessWarningsTitle =>
      'Propojeno, ale automatizace zatím nedosáhne všude';

  @override
  String get githubInstallOnAnotherOrganization =>
      'Nainstalovat v jiné organizaci';

  @override
  String get forgeTokenEmailLabel => 'E-mail účtu Atlassian';

  @override
  String get forgeTokenEmailInvalid =>
      'Zadejte e-mailovou adresu svého účtu Atlassian.';

  @override
  String get forgeTokenApiTokenLabel => 'Token API';

  @override
  String get forgeTokenBitbucketHint =>
      'Tokeny API Bitbucketu fungují spolu s e-mailem účtu Atlassian, který je vytvořil.';

  @override
  String get automationTokensTitle => 'Automatizační tokeny';

  @override
  String get automationTokensRepoHint =>
      'Práce na pozadí v GitLabu a Bitbucketu, například aktualizace pull requestů, komentáře z AI revize a merge requesty, o které nikdo nežádal, používá přístupový token bota, nikdy token člověka. Vlastní token repozitáře má přednost před tokenem pracovního prostoru.';

  @override
  String get automationTokensWorkspaceHint =>
      'Používá se pro každé repozitář GitLab nebo Bitbucket v tomto pracovním prostoru, které nemá vlastní automatizační token. Práce na pozadí se tam zobrazuje jako bot tohoto tokenu.';

  @override
  String get automationTokenNone =>
      'Žádný token. Automatizace je zde pozastavena.';

  @override
  String get automationTokenFromWorkspace =>
      'Používá token pracovního prostoru';

  @override
  String automationTokenActsAs(String name) {
    return 'Jedná jako $name';
  }

  @override
  String get automationTokenStored => 'Přístupový token přidán';

  @override
  String get automationTokenRejected =>
      'Platforma tento token odmítla. Nahraďte ho.';

  @override
  String automationTokenDialogTitle(String forge) {
    return 'Automatizační token pro $forge';
  }

  @override
  String get automationTokenGitLabHint =>
      'Vložte přístupový token projektu nebo skupiny. Potřebuje read_api a read_repository; pro komentáře, merge requesty a pushe přidejte api a write_repository. GitLab zobrazuje jeho práci jako bota tokenu.';

  @override
  String get automationTokenBitbucketHint =>
      'Vložte přístupový token repozitáře, projektu nebo pracovního prostoru se čtením repozitáře a zápisem pull requestů pro komentáře a pull requesty. Váš vlastní API token patří pod Vy → Profil, ne sem.';

  @override
  String automationTokenUnreadable(String repos) {
    return 'Token uložen, ale nemůže číst $repos. Automatizace tam zůstává pozastavena.';
  }

  @override
  String get automationTokenRemoveTitle => 'Odebrat automatizační token?';

  @override
  String get automationTokenRemoveBody =>
      'Automatizace, která na tomto tokenu závisí, se pozastaví, dokud nepřidáte jiný.';

  @override
  String automationTokenWorkspaceTarget(String forge) {
    return 'Každé repozitář $forge bez vlastního tokenu';
  }

  @override
  String repoAccessAutomationTokenMissingBody(String repos) {
    return 'Žádný automatizační token nemůže číst $repos, takže práce na pozadí je tam pozastavena.';
  }

  @override
  String get settingsCommitsDescription =>
      'Commity z práce, kterou spustíte, nesou vaše jméno. Vyberte, kdo další se uvede jako spolupracovník, a zda hostování kódu má vaše commity označit jako ověřené.';

  @override
  String get settingsCommitAuthorshipSection => 'Autorství';

  @override
  String get settingsCommitAuthorshipYoursLabel => 'Práce, kterou spustíte';

  @override
  String get settingsCommitAuthorshipYoursBody =>
      'Jste autor a committer pod e-mailem, který vaše hostování kódu ověřilo pro vaše přihlášení. Týká se to konverzací s agenty, pipeline, které spustíte, a commitů, které vytvoříte v editoru.';

  @override
  String get settingsCommitAuthorshipBotLabel => 'Automatizované běhy';

  @override
  String get settingsCommitAuthorshipBotBody =>
      'Běhy spuštěné plánem nebo webhookem se commitují jako bot a nikdy se nepodepisují.';

  @override
  String get settingsCommitAuthorshipSignInNote =>
      'Dokud se v pracovním prostoru nepřihlásíte k hostování kódu, vaše běhy tam se commitují jako bot.';

  @override
  String get settingsCoauthorCreditTitle =>
      'Uvádět Control Center jako spolupracovníka';

  @override
  String get settingsCoauthorCreditDescription =>
      'Vaše commity uvádějí Control Center (@usectrl) jako spolupracovníka a automatizované běhy, které jste zapnuli, uvádějí vás. Když je to vypnuto, žádný z těchto řádků se nepřidá.';

  @override
  String get settingsCoauthorCreditWorkspaceOverride =>
      'Nastavení tohoto pracovního prostoru má přednost před vaší osobní volbou. Vaše preference zůstává uložená, ale tady se neuplatní.';

  @override
  String get settingsCoauthorCreditLoading => 'Načítání nastavení autorství…';

  @override
  String get settingsWorkspaceCoauthorCreditTitle => 'Uvedení spolupracovníka';

  @override
  String get settingsWorkspaceCoauthorCreditDescription =>
      'Zda commity obsahují řádky spolupracovníků: Control Center u vlastních commitů člena a členové, kteří zapnuli automatizovaný běh, u jeho commitů. Zde zvolená hodnota přepisuje nastavení každého člena.';

  @override
  String get settingsWorkspaceCoauthorCreditInherit =>
      'Použít preferenci každého člena';

  @override
  String get settingsWorkspaceCoauthorCreditAlways =>
      'Vždy uvádět spolupracovníka';

  @override
  String get settingsWorkspaceCoauthorCreditNever =>
      'Nikdy neuvádět spolupracovníka';

  @override
  String get settingsCommitSigningSection => 'Ověřené commity';

  @override
  String get settingsCommitSigningStatusOn => 'Podepisování';

  @override
  String get settingsCommitSigningStatusOff => 'Nepodepisuje se';

  @override
  String get settingsCommitSigningIntro =>
      'Tento server může vaše commity podepisovat vlastním klíčem, takže je GitHub a GitLab zobrazí jako ověřené. Nic se nepodepisuje, dokud klíč nevytvoříte.';

  @override
  String get settingsCommitSigningCreate => 'Vytvořit podpisový klíč';

  @override
  String get settingsCommitSigningCreated =>
      'Podpisový klíč vytvořen. Přidejte jej do svého účtu u hostování kódu.';

  @override
  String get settingsCommitSigningPublicKeyLabel => 'Veřejný klíč';

  @override
  String get settingsCommitSigningKeyCopied => 'Veřejný klíč zkopírován';

  @override
  String get settingsCommitSigningFingerprintLabel => 'Otisk';

  @override
  String get settingsCommitSigningCreatedLabel => 'Vytvořeno';

  @override
  String get settingsCommitSigningAddTitle =>
      'Přidejte jej do svého účtu u hostování kódu';

  @override
  String get settingsCommitSigningAddDescription =>
      'Commit se zobrazí jako ověřený, jen pokud jste zároveň přihlášeni k tomuto hostování kódu v pracovním prostoru, takže hostování potvrzuje váš e-mail.';

  @override
  String get settingsCommitSigningGitHubSteps =>
      'Settings → SSH and GPG keys → New SSH key. Nastavte Key type na Signing Key.';

  @override
  String get settingsCommitSigningGitLabSteps =>
      'Preferences → SSH Keys. Nastavte Usage type na Signing.';

  @override
  String get settingsCommitSigningBitbucketSteps =>
      'Commity na Bitbucketu se nepodepisují. Tento klíč nepřidávejte do svého účtu na Bitbucketu: SSH klíč tam je zároveň přihlášením.';

  @override
  String get settingsCommitSigningUnsupported => 'Nepodporováno';

  @override
  String get settingsCommitSigningTrustTitle => 'Čemu důvěřujete';

  @override
  String get settingsCommitSigningTrustPrivate =>
      'Soukromý klíč tento server nikdy neopustí.';

  @override
  String get settingsCommitSigningTrustControl =>
      'Kdokoli, kdo ovládá tento server, může podepisovat commity jako vy, dokud je klíč na vašem účtu u hostování kódu.';

  @override
  String get settingsCommitSigningTrustVerified =>
      'Na GitHubu zůstanou commity, které už jsou ověřené, ověřené i po odebrání klíče.';

  @override
  String get settingsCommitSigningDelete => 'Smazat klíč';

  @override
  String get settingsCommitSigningDeleteTitle => 'Smazat váš podpisový klíč?';

  @override
  String get settingsCommitSigningDeleteBody =>
      'Vaše commity budou od teď nepodepsané. Klíč zůstane na vašich účtech u hostování kódu, dokud jej tam neodeberete.';

  @override
  String get settingsCommitSigningDeleted => 'Podpisový klíč smazán';

  @override
  String settingsCommitSigningLoadFailed(String error) {
    return 'Váš podpisový klíč se nepodařilo načíst: $error';
  }

  @override
  String get accountProfileTitle => 'Profil';

  @override
  String get accountProfileDescription =>
      'Kdo jste v každém pracovním prostoru a jaké máte vlastní účty pro hostování kódu, ticketing, kalendář a chat.';

  @override
  String get accountSectionTitle => 'Účet';

  @override
  String get accountSectionDescription =>
      'Vaše uživatelské jméno a jméno vás doprovázejí do každého pracovního prostoru. Pracovní prostor může zobrazovat jiné jméno nebo e-mail: nastavte to v Pracovní prostor → Profil a identita.';

  @override
  String accountLoadFailed(String error) {
    return 'Váš profil se nepodařilo načíst: $error';
  }

  @override
  String get accountDisplayNameHint =>
      'Jméno, které lidé vidí u vašich zpráv a revizí.';

  @override
  String get accountDisplayNameRequired => 'Zadejte zobrazované jméno.';

  @override
  String get accountFieldCannotBeCleared =>
      'Lze to změnit, ale nelze to odebrat.';

  @override
  String get accountAvatarLabel => 'Obrázek';

  @override
  String get accountAvatarHint =>
      'Odkaz na čtvercový obrázek, začínající https://.';

  @override
  String get accountAvatarInvalid => 'Použijte odkaz začínající https://.';

  @override
  String get usernameLabel => 'Uživatelské jméno';

  @override
  String get usernameRule =>
      '2 až 32 malých písmen, číslic, teček, pomlček nebo podtržítek. Lidé vás s ním zmiňují.';

  @override
  String get usernameAvailable => 'Volné.';

  @override
  String usernameAvailableAs(String username) {
    return 'Volné. Bude uloženo jako $username.';
  }

  @override
  String get usernameInvalid =>
      'Použijte 2 až 32 malých písmen, číslic, „.“, „_“ nebo „-“, začínajících a končících písmenem nebo číslicí.';

  @override
  String get usernameReserved => 'Toto uživatelské jméno je rezervováno.';

  @override
  String get usernameTaken => 'Toto uživatelské jméno je obsazeno.';

  @override
  String get usernameCheckFailed =>
      'Toto jméno teď nelze ověřit. Uložit můžete i tak; rozhodne server.';

  @override
  String get linkedAccountsTitle => 'Připojené účty';

  @override
  String get linkedAccountsIdentityProvider => 'Poskytovatel identity';

  @override
  String get linkedAccountStatusNeedsSignIn => 'Vyžaduje přihlášení';

  @override
  String get linkedAccountStatusPaused => 'Pozastaveno';

  @override
  String get linkedAccountStatusUnreachable => 'Nedostupné';

  @override
  String get ssoIdentityDescription =>
      'Poskytovatel identity, přes který se váš účet přihlašuje. Spravuje ho provozovatel tohoto serveru.';

  @override
  String get settingsAccountsDescription =>
      'Účty, které si připojujete za sebe. Control Center jejich prostřednictvím jedná jako vy a změny se týkají pouze vás.';

  @override
  String get accountReachServer =>
      'Používá se ve všech pracovních prostorech na tomto serveru.';

  @override
  String accountReachWorkspace(String workspace) {
    return 'Používá se jen v $workspace.';
  }

  @override
  String forgeReachGitHubOwnApp(String workspace) {
    return 'GitHub se používá jen v $workspace, který má vlastní přihlašovací aplikace. GitLab a Bitbucket se používají ve všech pracovních prostorech na tomto serveru.';
  }

  @override
  String get yourAccountLabel => 'Váš účet';

  @override
  String yourAccountEntry(String provider, String detail) {
    return '$provider: $detail';
  }

  @override
  String yourAccountLineSemantics(String status) {
    return 'Váš účet: $status. Otevře Vy → Profil.';
  }

  @override
  String get yourForgeAccountNone =>
      'Není připojen žádný účet pro hostování kódu';

  @override
  String yourAccountNotConnected(String provider) {
    return 'Účet $provider není připojen';
  }

  @override
  String yourChatAccountNotLinked(String provider) {
    return 'Účet $provider není propojen';
  }

  @override
  String get demoUnavailableAccount =>
      'V demu jste dočasný host, takže není co měnit: žádné uživatelské jméno, profil ani připojené účty.';

  @override
  String get onboardingStepYou => 'Vy';

  @override
  String get onboardingYouTitle => 'Zvolte své uživatelské jméno';

  @override
  String get onboardingYouSubtitle =>
      'Vaše uživatelské jméno je způsob, jak vás lidé zmiňují, a jak se označuje vaše práce. Můžete je později změnit, stejně jako zobrazované jméno, v Nastavení → Vy → Profil.';

  @override
  String get onboardingWorkspaceSubtitle =>
      'Pojmenujte svůj první pracovní prostor: projekt, tým nebo iniciativu. Logo můžete přidat hned a repozitáře propojit později v Nastavení → Pracovní prostor → Repozitáře.';

  @override
  String get onboardingSandboxSubtitle =>
      'Agenti běží v sandboxu, takže se nemohou dotknout zbytku vašeho počítače. Tento krok můžete přeskočit a zapnout jej později v Nastavení → Server → Sandbox.';

  @override
  String get onboardingVoiceSubtitle =>
      'Vyberte model řeči a nainstalujte jej, abyste mohli diktovat zprávy do editoru. Parakeet TDT v3, doporučený model, je rychlý a vícejazyčný a běží na vašem serveru. Tento krok můžete přeskočit a zapnout jej později v Nastavení → Server → Hlasové a schůzkové modely.';

  @override
  String signInErrorAccountAlreadyBound(String provider) {
    return 'Tento účet $provider je už připojen k jiné osobě na tomto serveru. Přihlaste se jiným účtem $provider.';
  }

  @override
  String forgeTokenExpiresOn(String date) {
    return 'Platnost tokenu vyprší $date';
  }

  @override
  String forgeTokenExpiredOn(String date) {
    return 'Platnost tokenu vypršela $date. Vložte nový, aby dál fungoval.';
  }

  @override
  String personTokenUnreachable(String forge) {
    return '$forge nebyl dostupný, takže nelze tento token ověřit. Zkuste to za chvíli znovu.';
  }

  @override
  String personTokenRejected(String forge) {
    return '$forge tento token nepřijímá. Zkontrolujte, zda jste zkopírovali celý a zda nebyl zrušen.';
  }

  @override
  String personTokenWrongKind(String forge) {
    return 'Toto není osobní token. Vložte osobní přístupový token z vlastního účtu $forge, ne token projektu, skupiny, pracovního prostoru nebo bota.';
  }

  @override
  String personTokenNarrowScope(String scope) {
    return 'Tomuto tokenu chybí oprávnění $scope, které je potřeba k revizím a komentářům. Vytvořte token, který ho má.';
  }

  @override
  String get personTokenExpired =>
      'Platnost tohoto tokenu vypršela. Vytvořte nový a vložte jej sem.';

  @override
  String get settingsCommitSigningTrustAgents =>
      'Agenti, které spustíte, mohou vytvářet commity podepsané jako vy, v kterémkoli repozitáři, ve kterém pracují. Smazáním klíče zde to okamžitě zastavíte: běhy, které už probíhají, nepodepisují nic dalšího.';

  @override
  String connectRotateKeyFailed(String error) {
    return 'Klíč nebyl otočen a nic se nezměnilo: $error Zkuste to znovu.';
  }

  @override
  String get noWorkspaceInviteTitle => 'Zatím nejste v pracovním prostoru';

  @override
  String get noWorkspaceInviteBody =>
      'Správce pracovního prostoru vás musí pozvat, nebo vám vlastník serveru může pracovní prostor vytvořit. Otevře se zde, jakmile budete přidáni.';

  @override
  String noWorkspaceSignedInAs(String name) {
    return 'Přihlášen jako $name';
  }

  @override
  String get noWorkspaceCheckAgain => 'Zkontrolovat znovu';

  @override
  String get noWorkspaceSignOut => 'Odhlásit se';

  @override
  String get workspaceCreateOwnerOnly =>
      'Pracovní prostory může vytvářet jen vlastník serveru. Požádejte ho o vytvoření, nebo požádejte správce pracovního prostoru, aby vás pozval.';

  @override
  String repoLinkNoWorkspaceToAddTo(String repo) {
    return '$repo není v žádném z vašich pracovních prostorů a nejste v pracovním prostoru, do kterého by se přidal. Požádejte správce pracovního prostoru, aby vás pozval.';
  }

  @override
  String get serverOwnerOnly => 'Toto může udělat jen vlastník serveru';

  @override
  String get ideCodeServerOwnerOnlyHint =>
      'Celý editor běží na počítači serveru, takže jej může otevřít jen jeho vlastník. Soubory můžete i nadále otevírat a upravovat v Průzkumníkovi.';

  @override
  String get terminalSandboxedBadge => 'V sandboxu';

  @override
  String get terminalSandboxedHint =>
      'Běží v sandboxu uvnitř složek tohoto pracovního prostoru, takže některé nástroje a cesty hostitele tu nejsou dostupné.';

  @override
  String get terminalHostShellOwnerOnly =>
      'Shell hostitele běží na serveru bez sandboxu, takže jej může otevřít jen vlastník serveru. Běžný terminál běží v sandboxu.';

  @override
  String get terminalOutsideWorkspace =>
      'Terminál lze otevřít jen uvnitř vlastních složek tohoto pracovního prostoru.';

  @override
  String get environmentHostOwnerOnly =>
      'Prostředí, které běží na hostiteli serveru, může uložit nebo schválit jen vlastník serveru. Správce pracovního prostoru může použít to, které běží na stanici.';

  @override
  String get settingsCommitsNoHooks =>
      'Commity, které vytvoříte v editoru aplikace, nespouštějí žádné Git hooky z repozitáře, stejně jako git commit --no-verify: server spouští Git na svém vlastním hostiteli, ve stromu, který mohou agenti a pull requesty měnit.';

  @override
  String get mcpTokenDescription =>
      'Klienti MCP posílají tento token s každým požadavkem jako hlavičku Authorization: Bearer. Server jej vytvoří při prvním spuštění; můžete jej otočit, ale nelze jej odebrat.';

  @override
  String get mcpShowToken => 'Zobrazit token';

  @override
  String get mcpHideToken => 'Skrýt token';

  @override
  String get mcpRotateToken => 'Otočit token';

  @override
  String get mcpRotateTokenTitle => 'Otočit token MCP?';

  @override
  String get mcpRotateTokenBody =>
      'Server se hned přepne na nový token. Každý klient MCP, který stále používá aktuální, bude odmítnut, dokud mu nedáte nový.';

  @override
  String get mcpTokenRotated => 'Token otočen. Dejte svým klientům MCP nový.';

  @override
  String get mcpOwnerOnlyTitle => 'Koncový bod MCP je pro vlastníka serveru';

  @override
  String get mcpOwnerOnlyBody =>
      'Jeho token otevírá každý nástroj na tomto serveru, takže jej může vidět, otočit nebo koncový bod spustit a zastavit jen vlastník serveru.';

  @override
  String get activityRotatedMcpToken => 'Otočen token MCP';

  @override
  String get connectRotateKeyRetireFailedTitle =>
      'Connect nemohl vyřadit starý klíč';

  @override
  String get connectRotateKeyForceBody =>
      'Nic se nezměnilo. Pokud přesto otočíte, tento server dostane nový klíč, ale starý identifikátor zůstane u tohoto Connectu použitelný, dokud nevyprší jeho přihlášení.';

  @override
  String get connectRotateKeyAnyway => 'Otočit i tak';

  @override
  String get settingsAuditLog => 'Auditní log';

  @override
  String get settingsAuditLogDescription =>
      'Kdo co změnil, kde a jak to skončilo, napříč serverem a všemi pracovními prostory, které spravujete. Serverové operace zaznamenávají názvy argumentů, nikdy jejich hodnoty.';

  @override
  String get auditLogNoAccessTitle => 'Jen pro administrátory';

  @override
  String get auditLogNoAccess =>
      'Auditní log pokrývá server a pracovní prostory, které spravujete. Nespravujete žádný pracovní prostor, takže není co zobrazit.';

  @override
  String get auditLogSourceServer => 'Server';

  @override
  String get auditLogSourceWorkspace => 'Pracovní prostor';

  @override
  String get auditLogAddFilter => 'Filtr';

  @override
  String get auditLogFilterOptionsHint => 'Filtrovat…';

  @override
  String get auditLogFilterActor => 'Aktér';

  @override
  String get auditLogFilterSource => 'Pracovní prostor';

  @override
  String get auditLogFilterOutcome => 'Výsledek';

  @override
  String get auditLogFilterTime => 'Čas';

  @override
  String auditLogFilterChip(String category, String values) {
    return '$category: $values';
  }

  @override
  String auditLogFilterChipMore(String values, int count) {
    return '$values +$count';
  }

  @override
  String get auditLogOutcomeOk => 'Úspěšně';

  @override
  String get auditLogOutcomeDenied => 'Zakázáno';

  @override
  String get auditLogOutcomeFailed => 'Selhalo';

  @override
  String get auditLogTimeAtOrAfter => 'Od';

  @override
  String get auditLogTimeAfter => 'Po';

  @override
  String get auditLogTimeBefore => 'Před';

  @override
  String get auditLogTimeAtOrBefore => 'Do';

  @override
  String auditLogTimeChip(String operator, String time) {
    return 'Čas $operator $time';
  }

  @override
  String get auditLogTimePresetHour => 'před 1 hodinou';

  @override
  String get auditLogTimePresetDay => 'před 24 hodinami';

  @override
  String get auditLogTimePresetWeek => 'před 7 dny';

  @override
  String get auditLogTimePresetMonth => 'před 30 dny';

  @override
  String get auditLogTimeExact => 'Přesný čas';

  @override
  String get auditLogTimeInvalid => 'Zadejte YYYY-MM-DD, volitelně s HH:MM';

  @override
  String get auditLogTimeAdd => 'Přidat';

  @override
  String repoAccessReplacedTitle(String repo) {
    return '$repo nyní ukazuje na jiný repozitář';
  }

  @override
  String repoAccessReplacedBody(String forge) {
    return 'Tato cesta nyní ukazuje na jiný repozitář na $forge. Pokud s ním chcete dál pracovat, znovu jej propojte.';
  }

  @override
  String get repoRelink => 'Znovu propojit';

  @override
  String repoRelinked(String repo) {
    return 'Znovu propojen $repo.';
  }

  @override
  String get repoCodeRepoReplaced =>
      'Tato cesta nyní ukazuje na jiný repozitář. Správce pracovního prostoru jej musí znovu propojit, než půjde použít.';

  @override
  String repoCodeForgeCannotRead(String forge) {
    return 'Váš účet $forge nemá přístup ke čtení tohoto repozitáře.';
  }

  @override
  String repoCodeForgeUnconfirmed(String forge) {
    return 'Váš přístup k $forge se nepodařilo ověřit. Zkuste to znovu.';
  }

  @override
  String get repoCodeForgeCannotReadUnnamed =>
      'Váš účet u hostování kódu nemá přístup ke čtení tohoto repozitáře.';

  @override
  String get repoCodeForgeUnconfirmedUnnamed =>
      'Váš přístup k hostování kódu se nepodařilo ověřit. Zkuste to znovu.';

  @override
  String get repoPathHostPath =>
      'Propojit složku mimo úložiště tohoto pracovního prostoru může jen vlastník serveru.';

  @override
  String get repoPathMissing => 'Na této cestě na serveru nic neexistuje.';

  @override
  String get repoPathDataDir =>
      'Repozitář nemůže ukazovat do datové složky serveru.';

  @override
  String get repoPathWorkspaceRoot =>
      'Repozitář nemůže být kořenovou složkou pracovního prostoru.';

  @override
  String get repoPathOriginMismatch => 'Origin této složky je jiný repozitář.';

  @override
  String repoGrantNeedsSignIn(String forge) {
    return 'Uloženo. Před otevřením tohoto repozitáře se musí přihlásit k $forge.';
  }

  @override
  String repoGrantCannotRead(String forge) {
    return 'Uloženo. Jejich účet $forge zatím nemůže tento repozitář číst, takže zůstává skrytý.';
  }

  @override
  String repoGrantUnconfirmed(String forge) {
    return 'Uloženo. Jejich přístup k $forge se teď nepodařilo ověřit.';
  }

  @override
  String repoLinkAskOwnerToAdd(String repo) {
    return '$repo není propojen v žádném z vašich pracovních prostorů. Požádejte vlastníka serveru, aby jej přidal.';
  }

  @override
  String get reposEmptyAskOwner =>
      'Repozitáře ze složek serveru přidává vlastník serveru.';

  @override
  String get accountEmailUnconfirmedHint =>
      'Tuto adresu jste zadal pouze vy. Jednotné přihlášení ji nebude shodovat, dokud ji vlastník serveru nepotvrdí.';

  @override
  String get settingsServerPeople => 'Lidé';

  @override
  String get settingsServerPeopleDescription =>
      'Všichni s účtem na tomto serveru a to, zda je jejich e-mailová adresa potvrzená.';

  @override
  String get serverPeopleLabel => 'Účty';

  @override
  String get serverPeopleOwnerOnly =>
      'Účty všech lidí a potvrzování e-mailových adres vidí jen vlastník serveru.';

  @override
  String get serverPeopleEmailNotConfirmed => 'E-mail nepotvrzen';

  @override
  String get serverPeopleConfirmEmail => 'Potvrdit e-mail';

  @override
  String serverPeopleConfirmEmailBody(String email, String name) {
    return 'Potvrdit, že $email patří uživateli $name? Jednotné přihlášení podle této adresy přiřadí jeho účet.';
  }

  @override
  String serverPeopleEmailConfirmed(String email) {
    return 'Potvrzeno $email.';
  }

  @override
  String get runSandboxUnavailableTitle =>
      'Agenti na tomto serveru potřebují sandbox';

  @override
  String get runSandboxUnavailable =>
      'Tento server nemá sandbox, takže zde agenty může spouštět jen jeho vlastník. Vlastník může sandbox nainstalovat nebo sandboxing vypnout pro všechny.';

  @override
  String get repoPathIssueHostPath =>
      'Tato složka je mimo úložiště pracovního prostoru. Potvrďte, že tento server ji smí používat.';

  @override
  String get repoPathIssueHostPathAskOwner =>
      'Tato složka je mimo úložiště pracovního prostoru. Potvrdit ji může jen vlastník serveru.';

  @override
  String get repoPathIssueMissing =>
      'Na této cestě na serveru už nic neexistuje. Odeberte tento repozitář a přidejte jej znovu z jeho aktuální složky.';

  @override
  String get repoPathIssueUnusable =>
      'Tuto složku nelze použít jako repozitář. Odeberte ji a přidejte repozitář z jiné složky.';

  @override
  String get repoPathConfirm => 'Potvrdit';

  @override
  String get repoPathConfirmAll => 'Potvrdit vše';

  @override
  String repoPathConfirmAllTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count složek je mimo úložiště pracovního prostoru',
      few: '$count složky jsou mimo úložiště pracovního prostoru',
      one: '1 složka je mimo úložiště pracovního prostoru',
    );
    return '$_temp0';
  }

  @override
  String get repoPathConfirmAllBody =>
      'Potvrďte, že tento server je smí používat. Každý repozitář se znovu kontroluje s vaším přístupem.';

  @override
  String repoCodeNeedsSignIn(String provider) {
    return 'Pro zobrazení kódu tohoto repozitáře se přihlaste k $provider.';
  }

  @override
  String get repoCodeSignIn => 'Přihlásit se';

  @override
  String get ideContentSearchFailed => 'Hledání v souborech se nezdařilo';

  @override
  String get ideWorktreeFileUnavailable =>
      'Tento soubor není v tomto worktree dostupný.';

  @override
  String get ideChangesLoadFailed => 'Změny se nepodařilo načíst';

  @override
  String repoCodeRepoReplacedOn(String forge) {
    return 'Tato cesta nyní ukazuje na jiný repozitář na $forge. Správce pracovního prostoru jej musí znovu propojit, než půjde použít.';
  }

  @override
  String get backupRestoreServerOwnerOnly =>
      'Zálohy může obnovit jen vlastník serveru. Stáhnout je můžete i nadále.';

  @override
  String get terminalReadOnlyBadge => 'Jen pro čtení';

  @override
  String get terminalReadOnlyHint =>
      'Tento terminál můžete sledovat. Psaní do něj, změna velikosti nebo jeho zastavení vyžaduje přístup k zápisu do každého repozitáře v této konverzaci.';

  @override
  String get environmentOperateNeedsWrite =>
      'Toto prostředí můžete sledovat. Spuštění, zastavení nebo restart vyžaduje přístup k zápisu do každého repozitáře v této konverzaci.';

  @override
  String get environmentHostApprovalOwner =>
      'Běží na tomto serveru. Schvalte jej, aby se mohlo spustit.';

  @override
  String get environmentHostApprovalMember =>
      'Běží na tomto serveru. Před spuštěním jej musí schválit vlastník serveru.';

  @override
  String get environmentHostApprove => 'Schválit';

  @override
  String get environmentHostApproveNeedsAdmin =>
      'Schvalte jej jako správce pracovního prostoru: tajné hodnoty vidí jen kopie správce a schválení je uloží zpět.';

  @override
  String get environmentHostUnapproved =>
      'Vlastník serveru toto prostředí zatím neschválil, takže na tomto serveru nemůže běžet.';

  @override
  String get environmentHostUnapprovedOwner =>
      'Toto prostředí jste zatím neschválil. Běží na tomto serveru, takže se spustí, až schválíte jeho definici.';

  @override
  String get environmentHostApprovalReview => 'Zkontrolovat a schválit';

  @override
  String spaceAccessNeedsSignIn(String provider) {
    return 'Pro otevření tohoto prostoru se přihlaste k $provider.';
  }

  @override
  String spaceAccessForgeCannotRead(String forge) {
    return 'Váš účet $forge nemůže číst repozitář, který tento prostor používá.';
  }

  @override
  String get spaceAccessForgeCannotReadUnnamed =>
      'Váš účet u hostování kódu nemůže číst repozitář, který tento prostor používá.';

  @override
  String get spaceAccessNoGrant =>
      'Nemáte přístup ke čtení k repozitáři, který tento prostor používá. Správce pracovního prostoru vám jej může udělit.';

  @override
  String get spaceAccessFailed => 'Tento prostor se nepodařilo otevřít.';

  @override
  String get contextExplorerRefused =>
      'Rozpad kontextu není v této relaci dostupný.';

  @override
  String get repoLinkForgeRemoteRequired =>
      'Propojený repozitář potřebuje vlastníka i název repozitáře.';

  @override
  String get repoCodeNoReadGrant =>
      'Nemáte přístup ke čtení tohoto repozitáře. Správce pracovního prostoru vám ho může udělit.';

  @override
  String get repoCodeNoWriteGrant =>
      'Tento repozitář můžete číst, ale nemůžete ho měnit. Správce pracovního prostoru vám může udělit přístup pro zápis.';

  @override
  String get repoCodeNoReviewGrant =>
      'Tento repozitář můžete číst, ale nemůžete ho kontrolovat. Správce pracovního prostoru vám může udělit přístup ke kontrole.';

  @override
  String get rigWatchOnlyBadge => 'Pouze sledování';

  @override
  String get rigWatchOnlyHint =>
      'Tento stroj můžete sledovat. Ovládání, přesměrování jeho portů, vkládání do něj a přetahování souborů na něj vyžaduje přístup pro zápis ke všem repozitářům v tomto prostoru.';

  @override
  String get rigStartNeedsWrite =>
      'Spuštění stroje zde vyžaduje přístup pro zápis ke všem repozitářům v tomto prostoru. Správce pracovního prostoru ho může udělit.';

  @override
  String get rigViewRefused =>
      'Tento stroj nemůžete zobrazit. Patří do prostoru, ke kterému nemáte přístup ke čtení.';

  @override
  String get rigPortsWatchOnly =>
      'Změna těchto portů vyžaduje přístup pro zápis ke všem repozitářům v tomto prostoru.';

  @override
  String get rigHolderOnly =>
      'Stroj může ovládat jen osoba, pro kterou byl otevřen. Používá její vlastní přihlášení.';

  @override
  String get rigHolderOnlyHint =>
      'Tento stroj můžete sledovat. Používá přihlášení osoby, pro kterou byl otevřen, takže jen ona ho může ovládat, přesměrovat jeho porty, vkládat do něj nebo na něj přetahovat soubory.';

  @override
  String get refusalStorageBusy =>
      'Databáze serveru je teď zaneprázdněná. Zkuste to za chvíli znovu.';

  @override
  String get refusalStorageFull =>
      'Na serveru došlo místo na disku, takže nelze nic uložit. Vlastník serveru musí uvolnit místo.';

  @override
  String get refusalStorageDamaged =>
      'Data tohoto pracovního prostoru jsou poškozená. Vlastník serveru ho musí obnovit ze zálohy.';

  @override
  String get refusalStorageReadOnly =>
      'Tento pracovní prostor je jen pro čtení, dokud ho vlastník serveru neobnoví ze zálohy, takže změny nelze uložit.';

  @override
  String get refusalStorageNewerSchema =>
      'Tato data zapsala novější verze serveru. Aktualizujte server a zkuste to znovu.';

  @override
  String get refusalStorageForeignFile =>
      'Server našel databázový soubor, který nezapsal. Vlastník serveru musí zkontrolovat datovou složku serveru.';

  @override
  String get refusalWorkspaceDeleted => 'Tento pracovní prostor byl smazán.';

  @override
  String get refusalIdempotencyInProgress =>
      'Tento požadavek se pořád zpracovává. Počkejte, až skončí, a pak zkontrolujte výsledek.';

  @override
  String get refusalImportMissingSource =>
      'Na serveru na této cestě žádný soubor není. Nic nebylo nahrazeno.';

  @override
  String get refusalImportDamaged =>
      'Tento soubor je poškozený, takže ho nelze obnovit. Nic nebylo nahrazeno.';

  @override
  String get refusalImportChecksumMismatch =>
      'Tento soubor neodpovídá kontrolnímu součtu, který zaznamenala jeho záloha, takže mohl být změněn nebo poškozen. Nic nebylo nahrazeno.';

  @override
  String get refusalImportNewerSchema =>
      'Tento soubor zapsala novější verze serveru. Pro jeho obnovení aktualizujte server. Nic nebylo nahrazeno.';

  @override
  String get refusalImportForeignFile =>
      'Tento soubor není databází pracovního prostoru. Nic nebylo nahrazeno.';

  @override
  String get refusalImportSchemaMismatch =>
      'Tento soubor se nepodařilo převést do formátu tohoto serveru. Nic nebylo nahrazeno.';

  @override
  String get refusalImportRouteConflict =>
      'Tento soubor obsahuje odkazy patřící jinému pracovnímu prostoru na tomto serveru a jeho obnovení by je převzalo. Nic nebylo nahrazeno.';

  @override
  String get workspaceReadOnlyBannerTitle =>
      'Tento pracovní prostor je jen pro čtení';

  @override
  String get workspaceReadOnlyBannerBody =>
      'Jeho data neprošla kontrolou integrity, takže změny nelze uložit. Vše je pořád čitelné. Vlastník serveru ho může obnovit ze zálohy.';

  @override
  String get workspaceReadOnlyBannerOwnerBody =>
      'Jeho data neprošla kontrolou integrity, takže změny nelze uložit. Vše je pořád čitelné. Obnovte ho ze zálohy, aby šel znovu upravovat.';

  @override
  String get workspaceReadOnlyBannerAction => 'Otevřít zálohy';

  @override
  String get serverNoticesLabel => 'Vyžaduje vaši pozornost';

  @override
  String get serverNoticeReadOnlyStatus => 'Jen pro čtení';

  @override
  String serverNoticeSince(String time) {
    return 'Od $time';
  }

  @override
  String get serverNoticeReadOnlyBody =>
      'Jeho databáze neprošla kontrolou integrity, takže funguje jen pro čtení a odmítá každou změnu. Obnovte ji ze zálohy v seznamech níže; její poslední dobrá kopie se zachová, dokud to neuděláte.';

  @override
  String get serverNoticeDetails => 'Podrobnosti';

  @override
  String get backupSnapshotUnverified => 'Neověřeno';

  @override
  String get backupSnapshotUnverifiedNote =>
      'Tento snímek nelze ověřit. Nikdy se nedokončil, nebo vznikl dříve, než snímky začaly ukládat kontrolní součty, takže nemůže obnovit celou instalaci. Pracovní prostory, které obsahuje, lze obnovit jednotlivě.';

  @override
  String get backupSnapshotLastGoodCopy => 'Poslední dobrá kopie';

  @override
  String get backupSnapshotLastGoodCopyNote =>
      'Ponecháno, protože obsahuje poslední dobrou kopii poškozeného pracovního prostoru. Čištění ji nechá být, dokud se tento pracovní prostor neobnoví.';

  @override
  String get backupDeleteLastGoodCopyDescription =>
      'Toto je poslední dobrá kopie poškozeného pracovního prostoru. Pokud ji smažete, nebude už nic, z čeho by se tento pracovní prostor dal obnovit.';

  @override
  String backupRestoreHeldBack(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count oprávnění bylo zadrženo k posouzení. Jsou uvedena nahoře na této stránce.',
      many:
          '$count oprávnění bylo zadrženo k posouzení. Jsou uvedena nahoře na této stránce.',
      few:
          '$count oprávnění byla zadržena k posouzení. Jsou uvedena nahoře na této stránce.',
      one:
          '1 oprávnění bylo zadrženo k posouzení. Je uvedeno nahoře na této stránce.',
    );
    return '$_temp0';
  }

  @override
  String get importHoldsLabel => 'Zadrženo z obnovených kopií';

  @override
  String get importHoldsExplainer =>
      'Obnovená kopie sama o sobě na tomto serveru nic neuděluje. Tato oprávnění v ní byla: přijměte jedno, abyste ho udělili znovu, nebo ho zamítněte, abyste ho zahodili.';

  @override
  String importHoldPolicyAllow(String action) {
    return 'Agenti to mohou dělat bez schválení: $action';
  }

  @override
  String importHoldPolicyPrompt(String action) {
    return 'Agenti to mohou dělat, jakmile to osoba schválí: $action';
  }

  @override
  String importHoldCommand(String command) {
    return 'Spouštět příkazy začínající na $command';
  }

  @override
  String get importHoldScopeWorkspace => 'Všude v tomto pracovním prostoru';

  @override
  String importHoldScopeSpace(String space) {
    return 'V prostoru $space';
  }

  @override
  String importHoldScopeAgent(String agent) {
    return 'Pro agenta $agent';
  }

  @override
  String importHoldSandboxExec(String path) {
    return 'Sandboxy mohou spouštět $path';
  }

  @override
  String importHoldRepoWrite(String person, String repo) {
    return '$person může měnit $repo';
  }

  @override
  String importHoldRepoReview(String person, String repo) {
    return '$person může posuzovat pull requesty v $repo';
  }

  @override
  String importHoldRepoOther(String person, String repo, String level) {
    return '$person získá přístup $level k $repo';
  }

  @override
  String importHoldMemberRole(String person, String role) {
    return '$person získá roli $role';
  }

  @override
  String importHoldInvite(String role) {
    return 'Otevřené pozvání ke vstupu s rolí $role';
  }

  @override
  String importHoldInviteWithRepos(int count, String role) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Otevřené pozvání ke vstupu s rolí $role a přístupem pro posuzování nebo zápis k $count repozitářům',
      many:
          'Otevřené pozvání ke vstupu s rolí $role a přístupem pro posuzování nebo zápis k $count repozitářům',
      few:
          'Otevřené pozvání ke vstupu s rolí $role a přístupem pro posuzování nebo zápis k $count repozitářům',
      one:
          'Otevřené pozvání ke vstupu s rolí $role a přístupem pro posuzování nebo zápis k 1 repozitáři',
    );
    return '$_temp0';
  }

  @override
  String get importHoldUnknown =>
      'Oprávnění, které tato verze aplikace nedokáže popsat';

  @override
  String importHoldRestoredAt(String time) {
    return 'Obnoveno $time';
  }

  @override
  String get importHoldAccept => 'Přijmout';

  @override
  String get importHoldDismiss => 'Zamítnout';

  @override
  String get importHoldAcceptTitle => 'Udělit toto oprávnění?';

  @override
  String importHoldAcceptBody(String permission) {
    return '$permission\n\nPřijetím se oprávnění na serveru udělí hned.';
  }

  @override
  String get importHoldAccepted => 'Oprávnění uděleno.';

  @override
  String get importHoldNotApplied =>
      'Nic nebylo uděleno: osoba nebo věc, pro kterou to bylo, už v tomto pracovním prostoru není.';

  @override
  String get mcpWorkspaceServers => 'Servery MCP pracovního prostoru';

  @override
  String get mcpWorkspaceServersDescription =>
      'Každý běh agenta v tomto pracovním prostoru získá nástroje těchto serverů, a to v Claude Code i ve vestavěném harnessu. Control Center se připojí ke každému serveru a jeho nástroje předá dál.';

  @override
  String get mcpWorkspaceServersAdminsOnly =>
      'Servery MCP tohoto pracovního prostoru mohou vidět a měnit jen jeho správci.';

  @override
  String get mcpWorkspaceServersUnavailable =>
      'Servery MCP pracovního prostoru nejsou na připojeném serveru k dispozici.';

  @override
  String get mcpWorkspaceServersEmpty =>
      'Zatím žádné servery MCP pracovního prostoru';

  @override
  String get mcpWorkspaceServersEmptyDescription =>
      'Přidejte server, aby každý běh agenta v tomto pracovním prostoru získal jeho nástroje.';

  @override
  String get mcpAddServer => 'Přidat server';

  @override
  String get mcpStatusAwaitingApproval => 'Čeká na schválení';

  @override
  String get mcpPublicAddressesOnly => 'Pouze veřejné adresy';

  @override
  String get mcpApproveServer => 'Schválit';

  @override
  String get mcpApprovalStdioOwner =>
      'Tento server spouští příkaz na hostiteli serveru jako uživatel serveru. Nespustí se, dokud jej neschválíte.';

  @override
  String get mcpApprovalStdioMember =>
      'Tento server spouští příkaz na hostiteli serveru, takže se nespustí, dokud jej neschválí vlastník serveru.';

  @override
  String get mcpApprovalRemoteOwner =>
      'Tento server může dosáhnout jen na veřejné adresy. Schválením mu umožníte přístup i do privátní sítě hostitele, například na localhost a do místní sítě.';

  @override
  String get mcpApprovalRemoteMember =>
      'Tento server může dosáhnout jen na veřejné adresy, dokud jej neschválí vlastník serveru.';

  @override
  String get mcpServersSettingsSubtitle =>
      'Vestavěný server MCP a servery MCP, jejichž nástroje dostávají běhy agentů v tomto pracovním prostoru.';

  @override
  String get mcpPersonalServers => 'Vaše servery MCP';

  @override
  String get mcpPersonalServersDescription =>
      'Vidíte je jen vy a nástroje z nich dostanou jen běhy agentů, které v tomto pracovním prostoru spustíte.';

  @override
  String get mcpPersonalServersUnavailable =>
      'Vaše vlastní servery MCP nejsou na připojeném serveru k dispozici.';

  @override
  String get mcpPersonalServersEmpty =>
      'Zatím nemáte žádné vlastní servery MCP';

  @override
  String get mcpPersonalServersEmptyDescription =>
      'Přidejte server, aby běhy, které v tomto pracovním prostoru spustíte, získaly jeho nástroje.';

  @override
  String get mcpServerEditorPersonalOwner =>
      'Použijí ho jen běhy, které v tomto pracovním prostoru spustíte. Jako vlastník serveru ho uložením schválíte.';

  @override
  String get mcpServerEditorPersonalMember =>
      'Použijí ho jen běhy, které v tomto pracovním prostoru spustíte. Dosáhne jen na veřejné adresy.';

  @override
  String get mcpServerSignInNeeded =>
      'Pro používání nástrojů tohoto serveru se přihlaste.';

  @override
  String get mcpServerSignIn => 'Přihlásit se';

  @override
  String mcpServerSignInTitle(String name) {
    return 'Přihlásit se k $name';
  }

  @override
  String mcpServerSignInWrongCode(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Zbývá $count pokusů.',
      many: 'Zbývá $count pokusu.',
      few: 'Zbývají $count pokusy.',
      one: 'Zbývá 1 pokus.',
    );
    return 'To není kód, který prohlížeč zobrazil. $_temp0';
  }

  @override
  String get mcpServerSignInEnded =>
      'Vypršel čas, přihlášení bylo zamítnuto nebo jste zadali příliš mnoho špatných kódů. Spusťte přihlášení znovu a získáte novou přihlašovací stránku.';

  @override
  String get mcpServerSignInStartAgain => 'Spustit znovu';

  @override
  String mcpServerSignedIn(String name) {
    return 'Přihlášeno k $name.';
  }

  @override
  String get mcpRemoveServer => 'Odebrat server';

  @override
  String mcpRemoveServerTitle(String name) {
    return 'Odebrat $name?';
  }

  @override
  String get mcpRemoveServerBody =>
      'Běhy agentů ztratí nástroje tohoto serveru a jeho uložené tajné hodnoty budou smazány.';

  @override
  String mcpServerEnabledToggle(String name) {
    return 'Zapnout nebo vypnout $name';
  }

  @override
  String get mcpServerEditorAddTitle => 'Přidat server MCP';

  @override
  String mcpServerEditorEditTitle(String name) {
    return 'Upravit $name';
  }

  @override
  String get mcpServerNameHelper =>
      'Písmena, číslice, pomlčky a podtržítka. Agenti pod tímto názvem uvidí jeho nástroje.';

  @override
  String get mcpServerNameInvalid =>
      'Použijte až 24 písmen, číslic, pomlček nebo podtržítek, začínajících písmenem nebo číslicí.';

  @override
  String get mcpServerNameTaken => 'Zde už jiný server tento název má.';

  @override
  String get mcpServerTransportLabel => 'Přenos';

  @override
  String get mcpServerTransportStdio => 'Příkaz';

  @override
  String get mcpServerTransportHttp => 'HTTP';

  @override
  String get mcpServerTransportSse => 'SSE';

  @override
  String get mcpServerCommandLabel => 'Příkaz';

  @override
  String get mcpServerCommandRequired => 'Zadejte příkaz ke spuštění.';

  @override
  String get mcpServerArgsLabel => 'Argumenty';

  @override
  String get mcpServerArgsHelper => 'Jeden argument na řádek.';

  @override
  String get mcpServerUrlLabel => 'URL';

  @override
  String get mcpServerUrlInvalid =>
      'Zadejte URL http nebo https bez uživatelského jména, hesla nebo #fragmentu.';

  @override
  String get mcpServerEnvLabel => 'Proměnné prostředí';

  @override
  String get mcpServerHeadersLabel => 'Hlavičky';

  @override
  String get mcpServerOauthClientTitle => 'Klient OAuth';

  @override
  String get mcpServerOauthClientDescription =>
      'Jen pro server, který přihlašuje pouze klienta předem zaregistrovaného u něj. Nechte prázdné a Control Center se zaregistruje sám.';

  @override
  String get mcpServerOauthClientSecretStored =>
      'Client secret je uložen. Zadejte nový, chcete-li ho nahradit.';

  @override
  String get mcpServerOauthClientInvalid =>
      'Zadejte client id bez mezer. Client secret vyžaduje client id.';

  @override
  String get mcpServerRegistrationRefused =>
      'Tento server přihlašuje jen klienty předem zaregistrované u něj. Upravte server a zadejte client id OAuth.';

  @override
  String get mcpServerSecretsDescription =>
      'Hodnoty se ukládají jako tajné a už se nikdy nezobrazí.';

  @override
  String get mcpServerHeadersExample =>
      'Například hlavička Authorization s bearer tokenem.';

  @override
  String get mcpServerEnvAdd => 'Přidat proměnnou';

  @override
  String get mcpServerHeaderAdd => 'Přidat hlavičku';

  @override
  String get mcpServerSecretValueHint => 'Hodnota';

  @override
  String get mcpServerSecretNewValueHint => 'Nová hodnota';

  @override
  String get mcpServerSecretReplace => 'Nahradit hodnotu';

  @override
  String get mcpServerSecretUndo => 'Vrátit zpět';

  @override
  String get mcpServerSecretRemovedOnSave => 'Při uložení odstraněno';

  @override
  String mcpServerEnvNameInvalid(String name) {
    return '$name není platný název proměnné. Použijte písmena, číslice a podtržítka, nezačínejte číslicí.';
  }

  @override
  String mcpServerHeaderNameInvalid(String name) {
    return '$name nelze nastavit. Použijte platný název hlavičky, kterou připojení nespravuje samo.';
  }

  @override
  String get mcpServerTransportDropsValues =>
      'Změna přenosu odstraní uložené hodnoty.';

  @override
  String get mcpServerEnabledDescription =>
      'Když je vypnuto, server se nespustí a agenti jeho nástroje neuvidí.';

  @override
  String get mcpServerEditorStdioMember =>
      'Běží na hostiteli serveru, takže se nespustí, dokud jej neschválí vlastník serveru. Změna způsobu spuštění vyžaduje nové schválení.';

  @override
  String get mcpServerEditorRemoteMember =>
      'Dosáhne jen na veřejné adresy, dokud jej neschválí vlastník serveru. Změna způsobu připojení vyžaduje nové schválení.';

  @override
  String get mcpServerEditorStdioOwner =>
      'Běží na hostiteli serveru jako uživatel serveru. Uložením se schválí.';

  @override
  String get mcpServerEditorRemoteOwner =>
      'Uložením jej schválíte i pro přístup do privátní sítě hostitele.';

  @override
  String get mcpServerRefusedInvalid =>
      'Control Center tento server nemohl uložit. Zkontrolujte jeho nastavení a zkuste to znovu.';

  @override
  String get mcpServerNotFound =>
      'Tento server už neexistuje. Možná ho někdo odstranil.';

  @override
  String get scriptToolCalls => 'Volání nástrojů';

  @override
  String scriptCallCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count volání',
      few: '$count volání',
      one: '1 volání',
    );
    return '$_temp0';
  }

  @override
  String scriptCallsRunning(int count) {
    return '$count běží';
  }

  @override
  String scriptCallsOk(int count) {
    return '$count v pořádku';
  }

  @override
  String scriptCallsFailed(int count) {
    return '$count selhalo';
  }

  @override
  String scriptCallsDenied(int count) {
    return '$count zakázáno';
  }

  @override
  String scriptCallsCancelled(int count) {
    return '$count zrušeno';
  }

  @override
  String scriptCallsQueued(int count) {
    return '$count ve frontě';
  }

  @override
  String scriptCallsSkipped(int count) {
    return '$count přeskočeno';
  }

  @override
  String get scriptStepQueued => 'Ve frontě';

  @override
  String get scriptStepSkipped => 'Přeskočeno';

  @override
  String get scriptGroupLoop => 'Smyčka';

  @override
  String get scriptGroupEach => 'Pro každé';

  @override
  String get scriptGroupParallel => 'Paralelně';

  @override
  String get scriptGroupFunction => 'Funkce';

  @override
  String scriptCallsHidden(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Zobrazit $count dalších volání',
      few: 'Zobrazit $count další volání',
      one: 'Zobrazit 1 další volání',
    );
    return '$_temp0';
  }

  @override
  String get scriptCallsUnplaced => 'Volání neumístěná ve skriptu';

  @override
  String get scriptToolComputed => 'Nástroj';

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
      other: '$count řádků',
      few: '$count řádky',
      one: '1 řádek',
    );
    return '$_temp0';
  }

  @override
  String get scriptStateRunning => 'Běží';

  @override
  String get scriptStateCompleted => 'Dokončeno';

  @override
  String get scriptStateFailed => 'Selhalo';

  @override
  String get scriptStateTimedOut => 'Čas vypršel';

  @override
  String get scriptStateCancelled => 'Zrušeno';

  @override
  String get scriptStateMemoryExceeded => 'Nedostatek paměti';

  @override
  String get scriptStateOutputExceeded => 'Příliš mnoho výstupu';

  @override
  String get scriptStateSandboxError => 'Chyba sandboxu';

  @override
  String get scriptStateRefused => 'Odmítnuto';

  @override
  String get transcriptToolDenied => 'Zakázáno';

  @override
  String get transcriptStatusRunningScript => 'Spouštím skript…';

  @override
  String get scriptOriginLine => 'Z skriptu, který agent spouští';

  @override
  String get scriptOriginShow => 'Zobrazit skript';

  @override
  String get codeModeTitle => 'Režim kódu';

  @override
  String get codeModeSubtitle =>
      'Agenti mohou napsat krátký skript, který volá jejich nástroje, místo volání jednoho po druhém.';

  @override
  String get codeModeUnavailable => 'Nedostupné';

  @override
  String codeModeUnavailableNote(String reason) {
    return 'Tento server nemůže spouštět skripty, takže agenti tady volají své nástroje jeden po druhém. Server uvádí: $reason';
  }

  @override
  String get codeModeNoReason => 'nebyl uveden žádný důvod.';

  @override
  String get codeModeViewExecutions => 'Zobrazit spuštění kódu';

  @override
  String get codeModeLimitsLabel => 'Limity';

  @override
  String get codeModeLimitsSubtitle =>
      'Jak dlouho a jak daleko může jeden skript zajít. Výchozí hodnoty vyhovují většině pracovních prostorů.';

  @override
  String get codeModeLimitsDisclosure => 'Upravit limity';

  @override
  String get codeModeLimitsAtDefaults => 'Výchozí';

  @override
  String codeModeLimitsChangedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count změněných',
      few: '$count změněné',
      one: '1 změněný',
    );
    return '$_temp0';
  }

  @override
  String get codeModeLimitsUseDefaults => 'Použít výchozí';

  @override
  String get codeModeLimitWallClock => 'Čas na skript';

  @override
  String get codeModeLimitWallClockHelp =>
      'Čas strávený čekáním na člověka se nepočítá.';

  @override
  String get codeModeLimitCpu => 'Čas procesoru';

  @override
  String get codeModeLimitCpuHelp => 'Čas, který skript sám stráví výpočty.';

  @override
  String get codeModeLimitHeap => 'Paměť';

  @override
  String get codeModeLimitHeapHelp =>
      'Paměť, kterou smí skript použít za běhu.';

  @override
  String get codeModeLimitNestedCalls => 'Volání nástrojů na skript';

  @override
  String get codeModeLimitNestedCallsHelp =>
      'Volání nad tento limit budou odmítnuta a skript se dozví proč.';

  @override
  String get codeModeLimitInFlight => 'Volání najednou';

  @override
  String get codeModeLimitInFlightHelp =>
      'Kolik volání nástrojů může skript mít spuštěno současně.';

  @override
  String get codeModeLimitOutputTokens => 'Výstup, který agent čte';

  @override
  String get codeModeLimitOutputTokensHelp =>
      'Delší výstup se zkrátí; zbytek si agent může vyžádat.';

  @override
  String codeModeLimitRange(String defaultValue, String min, String max) {
    return 'Výchozí $defaultValue. Od $min do $max.';
  }

  @override
  String codeModeLimitOutOfRange(String min, String max) {
    return 'Zadejte celé číslo od $min do $max.';
  }

  @override
  String get codeModeSuffixSeconds => 's';

  @override
  String get codeModeSuffixMebibytes => 'MiB';

  @override
  String get codeModeSuffixCalls => 'volání';

  @override
  String get codeModeSuffixTokens => 'tokenů';

  @override
  String codeModeServerCap(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Tento server spustí nejvýše $count skriptů najednou, napříč všemi pracovními prostory.',
      few:
          'Tento server spustí nejvýše $count skripty najednou, napříč všemi pracovními prostory.',
      one:
          'Tento server spustí nejvýše 1 skript najednou, napříč všemi pracovními prostory.',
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
      'Server nezná jeden z těchto limitů.';

  @override
  String get codeModeRefusedLimitOutOfRange =>
      'Jeden z těchto limitů je mimo rozsah, který server povoluje.';

  @override
  String get codeModeRefusedUnknownSetting =>
      'Server toto nastavení nerozpoznal.';

  @override
  String get runsPageTitle => 'Běhy';

  @override
  String get runsPageSubtitle =>
      'Všechny běhy agentů v tomto pracovním prostoru, od nejnovějšího: na čem běžely, jak skončily a jejich logy.';

  @override
  String get runsFilterSpace => 'Prostor';

  @override
  String get runsFilterConversation => 'Konverzace';

  @override
  String get runsFilterRole => 'Role';

  @override
  String runsFilterChildrenOf(String title) {
    return 'Podřízené konverzace: $title';
  }

  @override
  String get runsFilterModel => 'Model';

  @override
  String get runsFilterStatus => 'Stav';

  @override
  String get runsFilterEndReason => 'Jak skončil';

  @override
  String get runsFilterAll => 'Vše';

  @override
  String get runsFilterClear => 'Vymazat filtry';

  @override
  String get runsEmpty => 'Žádné běhy neodpovídají';

  @override
  String get runsEmptyDescription =>
      'Běhy se zobrazí, jakmile agent začne pracovat.';

  @override
  String get runsLoadOlder => 'Načíst starší běhy';

  @override
  String get runsAllLoaded => 'Žádné starší běhy';

  @override
  String runsLoadOlderFailed(String reason) {
    return 'Starší běhy se nepodařilo načíst: $reason';
  }

  @override
  String runsRowLabel(String conversation, String status, String started) {
    return 'Běh v $conversation, $status, spuštěn $started';
  }

  @override
  String get runsDurationRunning => 'Běží';

  @override
  String get runEndCompleted => 'Dokončeno';

  @override
  String get runEndError => 'Selhalo';

  @override
  String get runEndStoppedByUser => 'Zastavil člověk';

  @override
  String get runEndBudget => 'Dosažen rozpočet';

  @override
  String get runEndSilence => 'Odmlčel se';

  @override
  String get runEndUsageLimit => 'Limit využití';

  @override
  String get runEndServerStopped => 'Server zastaven';

  @override
  String get runEndArchived => 'Zastaveno: jeho konverzace byla archivována';

  @override
  String get runDetailBack => 'Všechny běhy';

  @override
  String get runDetailNotFound => 'Tento běh není dostupný';

  @override
  String get runDetailStarted => 'Spuštěno';

  @override
  String get runDetailEnded => 'Ukončeno';

  @override
  String get runDetailDuration => 'Doba trvání';

  @override
  String get runDetailModel => 'Model';

  @override
  String get runDetailEndReason => 'Jak skončil';

  @override
  String get runDetailConversation => 'Konverzace';

  @override
  String get runDetailOpenConversation => 'Otevřít konverzaci';

  @override
  String get runDetailError => 'Chyba';

  @override
  String get runDetailSummary => 'Shrnutí';

  @override
  String get runDetailParent => 'Spustil';

  @override
  String get runDetailChildren => 'Běhy, které spustil';

  @override
  String get runDetailTranscript => 'Přepis';

  @override
  String get runDetailRawLog => 'Surový log';

  @override
  String get runDetailLogPath => 'Soubor logu';

  @override
  String get runDetailCopyLogPath => 'Kopírovat cestu k logu';

  @override
  String get runDetailNoLog => 'Tento běh nezapsal žádný log';

  @override
  String get runDetailLogTrimmed => 'Starší řádky zkrátil server';

  @override
  String get runDetailLogFailed => 'Log nešel načíst';

  @override
  String get runDetailRecord => 'Běh';

  @override
  String get agentsPanelViewLogs => 'Zobrazit protokoly';

  @override
  String get observabilityRunsButton => 'Běhy';

  @override
  String get paletteRuns => 'Běhy agentů';

  @override
  String get codeExecutionsTitle => 'Spuštění kódu';

  @override
  String get codeExecutionsSubtitle =>
      'Skripty, které agenti spustili v tomto pracovním prostoru, se všemi jejich voláními nástrojů.';

  @override
  String get codeExecutionsEmpty => 'Zatím tu nebyl spuštěn žádný skript.';

  @override
  String get codeExecutionsEmptyFiltered =>
      'Žádný skript neodpovídá těmto filtrům.';

  @override
  String get codeExecutionsStatusFilter => 'Výsledek';

  @override
  String get codeExecutionsAllOutcomes => 'Všechny výsledky';

  @override
  String codeExecutionsOutcomeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count výsledků',
      few: '$count výsledky',
      one: '1 výsledek',
    );
    return '$_temp0';
  }

  @override
  String get codeExecutionsScopeRun => 'Skripty z jednoho běhu';

  @override
  String get codeExecutionsScopeConversation => 'Skripty z jedné konverzace';

  @override
  String get codeExecutionsShowAll => 'Zobrazit vše';

  @override
  String get codeExecutionUntitled => 'Skript bez názvu';

  @override
  String get codeExecutionRecord => 'Záznam';

  @override
  String get codeExecutionBackToList => 'Zpět na spuštění kódu';

  @override
  String get codeExecutionNotFound =>
      'Toto spuštění kódu není v tomto pracovním prostoru. Mohlo být odstraněno spolu se svým během.';

  @override
  String get codeExecutionRefusedSpace =>
      'Tento skript běžel v prostoru, který nemůžete otevřít, takže jeho záznam zůstává skrytý.';

  @override
  String get codeExecutionOpenRecord => 'Otevřít záznam';

  @override
  String get codeExecutionFactStarted => 'Spuštěno';

  @override
  String get codeExecutionFactDuration => 'Trvalo';

  @override
  String get codeExecutionFactCalls => 'Volání nástrojů';

  @override
  String get codeExecutionFactSurface => 'Běželo přes';

  @override
  String get codeExecutionSurfaceHarness => 'Vestavěný agent';

  @override
  String get codeExecutionSurfaceMcp => 'Externí agent';

  @override
  String get codeExecutionFactCpu => 'Čas procesoru';

  @override
  String get codeExecutionFactMemory => 'Špičková paměť';

  @override
  String get codeExecutionOpenConversation => 'Otevřít konverzaci';

  @override
  String get codeExecutionRunScripts => 'Skripty v tomto běhu';

  @override
  String get codeExecutionScript => 'Skript';

  @override
  String get codeExecutionConsole => 'Konzole';

  @override
  String get codeExecutionOutputTruncated =>
      'Výstup byl zkrácen, aby se vešel do uložené podoby.';

  @override
  String get codeExecutionNoPayload =>
      'Skript a jeho výstup se již neuchovávají.';

  @override
  String codeExecutionCallsHeading(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count volání nástrojů',
      few: '$count volání nástrojů',
      one: '1 volání nástroje',
      zero: 'Volání nástrojů',
    );
    return '$_temp0';
  }

  @override
  String get codeExecutionNoCalls => 'Skript nevolal žádné nástroje.';

  @override
  String get codeExecutionCallCompleted => 'Dokončeno';

  @override
  String get codeExecutionCallFailed => 'Selhalo';

  @override
  String get codeExecutionCallDenied => 'Zakázáno';

  @override
  String get codeExecutionCallCancelled => 'Zrušeno';

  @override
  String get codeExecutionCallTimedOut => 'Čas vypršel';

  @override
  String get codeExecutionCallUnknownTool => 'Neznámý nástroj';

  @override
  String get codeExecutionCallInvalidArgs => 'Neplatné argumenty';

  @override
  String get codeExecutionGateAllowed => 'Povoleno';

  @override
  String get codeExecutionGateApproved => 'Schváleno člověkem';

  @override
  String get codeExecutionGateDenied => 'Zakázáno';

  @override
  String get codeExecutionGateNotReached => 'Neověřeno';

  @override
  String codeExecutionCallWaited(String duration) {
    return 'Čekalo $duration na člověka';
  }

  @override
  String get codeExecutionCallArguments => 'Argumenty';

  @override
  String get codeExecutionCallResult => 'Výsledek';

  @override
  String codeExecutionCallResultSize(String size) {
    return 'Vráceno $size';
  }

  @override
  String codeExecutionBytes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bajtů',
      few: '$count bajty',
      one: '1 bajt',
    );
    return '$_temp0';
  }

  @override
  String get codeExecutionEndedScriptError =>
      'Skript vyvolal chybu a nic ji nezachytilo.';

  @override
  String codeExecutionEndedScriptErrorNamed(String name) {
    return 'Skript vyvolal $name a nic to nezachytilo.';
  }

  @override
  String get codeExecutionEndedStalled =>
      'Skript čekal na něco, co se nikdy nedokončí.';

  @override
  String get codeExecutionEndedCpu => 'Skriptu došel čas procesoru.';

  @override
  String get codeExecutionEndedHeap => 'Skript dosáhl limitu paměti.';

  @override
  String get codeExecutionEndedOutput => 'Skript zapsal víc výstupu, než smí.';

  @override
  String get codeExecutionEndedDeadline => 'Skriptu vypršel čas.';

  @override
  String get codeExecutionEndedCancelled => 'Skript byl zrušen, než skončil.';

  @override
  String get codeExecutionEndedShutdown =>
      'Server se během běhu skriptu vypnul.';

  @override
  String get codeExecutionEndedServerStopped =>
      'Server se během běhu skriptu zastavil. Záznam se uzavřel při dalším spuštění serveru.';

  @override
  String get codeExecutionEndedInternal =>
      'Program, který spouští skripty, selhal sám od sebe.';

  @override
  String get codeExecutionEndedStart =>
      'Program, který spouští skripty, se nepodařilo spustit.';

  @override
  String get codeExecutionEndedLockdown =>
      'Program, který spouští skripty, se nepodařilo zabezpečit, takže skript nebyl spuštěn.';

  @override
  String get codeExecutionEndedExited =>
      'Program, který spouští skripty, skončil dřív, než skript dokončil.';

  @override
  String get codeExecutionEndedRunnerBrokeRules =>
      'Program, který spouští skripty, porušil pravidla, pod kterými běží, a byl zastaven.';

  @override
  String get codeExecutionEndedUnresponsive =>
      'Program, který spouští skripty, přestal reagovat a byl zastaven.';

  @override
  String get codeExecutionEndedHostError =>
      'Server selhal při spouštění skriptu.';

  @override
  String get codeExecutionRunningNote =>
      'Stále běží. Jeho volání nástrojů se sem zobrazují, jakmile skončí, a výsledek po ukončení.';

  @override
  String codeModeServerWorkspaceShare(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Skripty jednoho pracovního prostoru smějí použít nejvýše $count z nich.',
      few:
          'Skripty jednoho pracovního prostoru smějí použít nejvýše $count z nich.',
      one: 'Skripty jednoho pracovního prostoru smějí použít nejvýše 1 z nich.',
    );
    return '$_temp0';
  }

  @override
  String get wakeOriginGoal => 'Cíl';

  @override
  String get wakeOriginGoalCheck => 'Ověření cíle';

  @override
  String get wakeOriginGoalReview => 'Kontrola cíle';

  @override
  String get wakeOriginSchedule => 'Plán';

  @override
  String get wakeOriginWatch => 'Sledování';

  @override
  String wakeOriginReplyFrom(String source, String agent) {
    String _temp0 = intl.Intl.selectLogic(source, {
      'parent': 'Odpověď od nadřazené konverzace',
      'other': 'Odpověď od $agent',
    });
    return '$_temp0';
  }

  @override
  String get wakeOriginReply => 'Odpověď';

  @override
  String wakeOriginMessageFrom(String source, String agent) {
    String _temp0 = intl.Intl.selectLogic(source, {
      'parent': 'Zpráva od nadřazené konverzace',
      'other': 'Zpráva od $agent',
    });
    return '$_temp0';
  }

  @override
  String get wakeOriginMessage => 'Zpráva';

  @override
  String wakeOriginWorkFinishedBy(String source, String agent) {
    String _temp0 = intl.Intl.selectLogic(source, {
      'parent': 'Dokončená práce z nadřazené konverzace',
      'other': 'Dokončená práce od $agent',
    });
    return '$_temp0';
  }

  @override
  String get wakeOriginWorkFinished => 'Dokončená práce';

  @override
  String get wakeOriginLimitReset => 'Obnovení limitu';

  @override
  String get wakeOriginRecovery => 'Obnovení';

  @override
  String get wakeOriginAssignment => 'Přiřazení';

  @override
  String get wakeOriginPipelineStep => 'Krok pipeline';

  @override
  String get wakeOriginImprovementReview => 'Kontrola vylepšení';

  @override
  String get wakeKindStopped => 'Podrženo, protože osoba běh zastavila.';

  @override
  String get wakeKindAttempts => 'Doručení selhalo třikrát.';

  @override
  String get wakeKindAgentDeleted => 'Konverzace už neexistuje.';

  @override
  String get wakeKindAgentNotDispatchable =>
      'Podřízená konverzace byla uzavřena.';

  @override
  String get wakeKindConversationArchived => 'Konverzace je archivována.';

  @override
  String get wakeKindPersonRemoved =>
      'Osoba, za kterou probuzení jedná, opustila pracovní prostor.';

  @override
  String get wakeKindBudgetBlocked => 'Rozpočet blokuje běh.';

  @override
  String get wakeKindTakeOver => 'Osoba převzala worktree.';

  @override
  String get wakeKindRateCapConversation =>
      'Tato konverzace spustila za poslední hodinu 30 běhů z probuzení.';

  @override
  String get wakeKindRateCapWorkspace =>
      'Tento pracovní prostor spustil za poslední hodinu 300 běhů z probuzení.';

  @override
  String get wakeKindLiveRunNoInput => 'Živý běh agenta zde nepřijímá vstup.';

  @override
  String get wakeKindLiveRunOtherOptions =>
      'Živý běh agenta zde běží jinak, proto tohle spustí vlastní běh až po něm.';

  @override
  String get wakeKindLiveRunOtherPerson =>
      'Živý běh agenta zde jedná za jinou osobu, proto tohle spustí vlastní běh až po něm.';

  @override
  String get wakeKindDispatchRefused => 'Běh se nepodařilo spustit.';

  @override
  String get wakeKindSandboxUnavailable =>
      'Pro běh jen pro čtení není k dispozici sandbox.';

  @override
  String get wakeKindReadOnlyUnavailable =>
      'Backend tohoto agenta nedokáže udržet běh jen pro čtení.';

  @override
  String get wakeKindServerStopped => 'Restart serveru běh zastavil.';

  @override
  String get wakeKindServerRestarted =>
      'Server se restartoval během běhu osoby.';

  @override
  String get wakeKindGuardFailed => 'Kontrola před doručením selhala.';

  @override
  String get wakeKindLimit =>
      'Čeká, až se obnoví limit využití u poskytovatele.';

  @override
  String get wakeKindLimitRunLive => 'Čeká, až skončí běh na limitu využití.';

  @override
  String get wakeKindWakeMissed => 'Zmeškáno, když byl server vypnutý.';

  @override
  String get wakeKindPipelineRunEnded => 'Jeho běh pipeline skončil.';

  @override
  String get wakeKindGoalEnded => 'Jeho cíl skončil.';

  @override
  String get wakeKindGoalBudgetExhausted => 'Jeho cíl vyčerpal rozpočet.';

  @override
  String get wakeKindGoalReviewStale =>
      'Cíl se od vyžádání této kontroly změnil.';

  @override
  String get wakeKindGoalPaused => 'Jeho cíl je pozastaven.';

  @override
  String get wakeKindGoalHeld => 'Jeho cíl je podržen.';

  @override
  String get wakeKindGoalStopped => 'Jeho cíl byl zastaven.';

  @override
  String get wakeKindAskSettled =>
      'Otázka, na kterou odpovídá, už byla vyřešena.';

  @override
  String get wakeKindRuleEnded => 'Jeho plán skončil.';

  @override
  String get wakeKindUnknown => 'Z důvodu, který tato verze nezná:';

  @override
  String wakeStripHeader(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count probuzení čeká',
      few: '$count probuzení čekají',
      one: '1 probuzení čeká',
    );
    return '$_temp0';
  }

  @override
  String wakeStripDue(String time) {
    return 'Na $time';
  }

  @override
  String get wakeStripDueNow => 'Splatné teď';

  @override
  String get wakeStripHeld => 'Podrženo';

  @override
  String wakeStripExpires(String time) {
    return 'Vyprší $time';
  }

  @override
  String wakeStripAttempt(int attempt) {
    return 'Pokus $attempt';
  }

  @override
  String get wakeStripCancel => 'Zrušit probuzení';

  @override
  String get wakeStripDeliverNow => 'Doručit hned';

  @override
  String get wakeStripResume => 'Pokračovat';

  @override
  String get wakeStripDismiss => 'Zahodit';

  @override
  String get wakeStripResumeAll => 'Pokračovat ve všech';

  @override
  String get wakeStripResumeOnlyTheirs =>
      'Pokračovat může jen osoba, jejíž běh to je.';

  @override
  String get wakeReceiptStarted => 'Běh byl spuštěn.';

  @override
  String get wakeReceiptPushed => 'Předáno živému běhu.';

  @override
  String wakeReceiptWaiting(String reason) {
    return 'Stále čeká. $reason';
  }

  @override
  String wakeReceiptSkipped(String reason) {
    return 'Nedoručeno. $reason';
  }

  @override
  String get wakeReceiptDuplicate => 'Už bylo doručeno.';

  @override
  String wakeReleased(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Obnoveno $count probuzení.',
      few: 'Obnovena $count probuzení.',
      one: 'Obnoveno 1 probuzení.',
      zero: 'Nic nebylo obnoveno.',
    );
    return '$_temp0';
  }

  @override
  String get wakeRefusalNotYours =>
      'Toto probuzení jedná za jinou osobu. Doručit nebo obnovit ho může jen ona.';

  @override
  String get wakeRefusalSettled => 'Toto probuzení už bylo vyřízeno.';

  @override
  String heldSteeringHeader(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count podržených zpráv',
      few: '$count podržené zprávy',
      one: '1 podržená zpráva',
    );
    return '$_temp0';
  }

  @override
  String get heldSteeringResume => 'Odeslat podržené zprávy';

  @override
  String get heldSteeringDelete => 'Smazat podrženou zprávu';

  @override
  String heldSteeringReleased(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Odesláno $count podržených zpráv.',
      few: 'Odeslány $count podržené zprávy.',
      one: 'Odeslána 1 podržená zpráva.',
      zero: 'Nic nebylo podrženo.',
    );
    return '$_temp0';
  }

  @override
  String workFeedWoke(int count, String who, String agent) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.selectLogic(who, {
      'checker': 'Probudil kontrolu kvůli $countString čekajícím položkám',
      'unnamed':
          'Probudil agenta této konverzace kvůli $countString čekajícím položkám',
      'other': 'Probudil $agent kvůli $countString čekajícím položkám',
    });
    String _temp1 = intl.Intl.selectLogic(who, {
      'checker': 'Probudil kontrolu kvůli $countString čekajícím položkám',
      'unnamed':
          'Probudil agenta této konverzace kvůli $countString čekajícím položkám',
      'other': 'Probudil $agent kvůli $countString čekajícím položkám',
    });
    String _temp2 = intl.Intl.selectLogic(who, {
      'checker': 'Probudil kontrolu kvůli $countString čekajícím položkám',
      'unnamed':
          'Probudil agenta této konverzace kvůli $countString čekajícím položkám',
      'other': 'Probudil $agent kvůli $countString čekajícím položkám',
    });
    String _temp3 = intl.Intl.selectLogic(who, {
      'checker': 'Probudil kontrolu',
      'unnamed': 'Probudil agenta této konverzace',
      'other': 'Probudil $agent',
    });
    String _temp4 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$_temp0',
      many: '$_temp1',
      few: '$_temp2',
      one: '$_temp3',
    );
    return '$_temp4';
  }

  @override
  String workFeedWakeSkipped(String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'checker': 'Probuzení pro kontrolu nebylo doručeno.',
      'unnamed': 'Probuzení pro agenta této konverzace nebylo doručeno.',
      'other': 'Probuzení pro $agent nebylo doručeno.',
    });
    return '$_temp0';
  }

  @override
  String workFeedWakeMissed(String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'checker':
          'Probuzení pro kontrolu bylo zmeškáno, když byl server vypnutý.',
      'unnamed':
          'Probuzení pro agenta této konverzace bylo zmeškáno, když byl server vypnutý.',
      'other': 'Probuzení pro $agent bylo zmeškáno, když byl server vypnutý.',
    });
    return '$_temp0';
  }

  @override
  String workFeedScheduleCreated(String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'unnamed': 'Plán nastaven pro agenta této konverzace.',
      'other': 'Plán nastaven pro $agent.',
    });
    return '$_temp0';
  }

  @override
  String workFeedScheduleEnded(String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'unnamed': 'Plán pro agenta této konverzace skončil.',
      'other': 'Plán pro $agent skončil.',
    });
    return '$_temp0';
  }

  @override
  String get workFeedOpenSchedule => 'Otevřít plán';

  @override
  String workFeedNoteFromAgent(String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'unnamed':
          'Agent této konverzace si tuto poznámku zapsal sám pro sebe, vlastními slovy:',
      'other': '$agent si tuto poznámku zapsal sám pro sebe, vlastními slovy:',
    });
    return '$_temp0';
  }

  @override
  String get workFeedNoteFromPerson => 'Připomínka, kterou nastavila osoba:';

  @override
  String workFeedLimitParkHeld(String provider, String time) {
    return 'Pozastaveno na limitu využití u $provider. Limit se obnoví v $time.';
  }

  @override
  String workFeedLimitParkPending(String provider, String time) {
    return 'Pozastaveno na limitu využití u $provider. Pokračuje v $time.';
  }

  @override
  String workFeedLimitParkResumed(String provider) {
    return 'Pokračuje po limitu využití u $provider.';
  }

  @override
  String workFeedLimitParkGone(String provider) {
    return 'Už nečeká na limit využití u $provider.';
  }

  @override
  String get workFeedLimitParkResume => 'Pokračovat';

  @override
  String get workFeedLimitParkCancel => 'Zrušit';

  @override
  String workFeedStillInFlight(String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'unnamed': 'Stav předaný agentovi této konverzace po zhutnění',
      'other': 'Stav předaný agentovi $agent po zhutnění',
    });
    return '$_temp0';
  }

  @override
  String get workFeedShowDetails => 'Zobrazit podrobnosti';

  @override
  String get workFeedHideDetails => 'Skrýt podrobnosti';

  @override
  String get workFeedCommandRefused => 'Příkaz byl odmítnut.';

  @override
  String get wakeRuleEndFired => 'Proběhl svůj jednorázový běh.';

  @override
  String get wakeRuleEndExpired => 'Dosáhl data konce.';

  @override
  String get wakeRuleEndRunCap => 'Vyčerpal své běhy.';

  @override
  String get wakeRuleEndCostCap => 'Dosáhl svého limitu nákladů.';

  @override
  String get wakeRuleEndGoalEnded => 'Jeho cíl skončil.';

  @override
  String get wakeRuleEndCancelled => 'Byl zrušen.';

  @override
  String get wakeRuleEndMemberRemoved =>
      'Osoba, které patřil, opustila pracovní prostor.';

  @override
  String get wakeRuleEndInvalidRow => 'Jeho uložená nastavení nešla přečíst.';

  @override
  String get wakeRuleRefusalIntervalTooShort =>
      'Interval je příliš krátký. Zvolte delší.';

  @override
  String get wakeRuleRefusalTooSoon =>
      'Tento čas je příliš brzy. Zvolte pozdější.';

  @override
  String get wakeRuleRefusalLineageEnded =>
      'Tento řetěz probuzení vyčerpal své běhy nebo svůj čas.';

  @override
  String get wakeRuleRefusalWatchTargetUnreadable =>
      'Nelze přečíst, co by to sledovalo.';

  @override
  String get wakeRuleRefusalExpiryRequired =>
      'Zadejte konec, například --days 3.';

  @override
  String get wakeRuleRefusalLimitReached =>
      'Tato konverzace už má maximální povolený počet plánů.';

  @override
  String get wakeRuleRefusalInvalidWhen => 'Čas nelze přečíst.';

  @override
  String get wakeRuleRefusalNoteTooLong => 'Poznámka je příliš dlouhá.';

  @override
  String get wakeRuleRefusalExpiryTooLong => 'Konec je příliš daleko.';

  @override
  String get wakeRuleRefusalLimitOutOfRange =>
      'Limit běhů, dnů nebo rozpočtu je mimo rozsah.';

  @override
  String get wakeRuleRefusalNextOutsideLoop =>
      'Jen smyčka si může sama určit další čas.';

  @override
  String get wakeRuleRefusalWatchRefused => 'Toto nelze sledovat.';

  @override
  String get wakeRuleRefusalRuleEnded => 'Tento plán už skončil.';

  @override
  String get wakeRuleRefusalNotYours => 'Tento plán patří jiné osobě.';

  @override
  String get workRefusalUnknown => 'Server toto odmítl:';

  @override
  String get goalRefusalAlreadyActive => 'Tato konverzace už má aktivní cíl.';

  @override
  String get goalRefusalNotInReview => 'Tento cíl nečeká na kontrolu.';

  @override
  String get goalRefusalEvidenceIncomplete => 'Důkazy pro cíl jsou neúplné.';

  @override
  String get goalRefusalClaimPending =>
      'Tvrzení, že je hotovo, se ještě ověřuje.';

  @override
  String get goalRefusalNotActiveSegment =>
      'U tohoto cíle neběží žádný segment.';

  @override
  String get goalRefusalNotYours =>
      'Tohle může udělat jen osoba, která cíl spustila.';

  @override
  String get goalRefusalNotPaused => 'Nejprve cíl pozastavte.';

  @override
  String get goalRefusalContractInvalid => 'Zadání cíle nelze přečíst.';

  @override
  String get goalRefusalCommandInvalid => 'Tento příkaz /goal nelze přečíst.';

  @override
  String goalCardWorking(int segment) {
    return 'Běží · segment $segment';
  }

  @override
  String get goalCardWaiting => 'Čeká na své další probuzení';

  @override
  String get goalCardVerifying => 'Ověřuje se, zda je hotovo';

  @override
  String goalCardLimitUntil(String time) {
    return 'Pozastaveno na limitu využití · pokračuje $time';
  }

  @override
  String get goalCardLimit => 'Pozastaveno na limitu využití';

  @override
  String get goalCardPerson => 'Potřebuje osobu';

  @override
  String get goalCardByPerson => 'Pozastavila osoba';

  @override
  String get goalCardNeedsReview =>
      'Čeká na kontrolu: tvrdí, že je hotovo, a nic to nepotvrdilo';

  @override
  String goalCardSegments(int run, int max) {
    return 'Segment $run z $max';
  }

  @override
  String goalCardSegmentsNoCap(int run) {
    return 'Segment $run';
  }

  @override
  String goalCardMoney(String spent, String cap) {
    return '$spent z $cap';
  }

  @override
  String goalCardTimeLeft(String time) {
    return '$time zbývá';
  }

  @override
  String get goalCardOverdue => 'Po termínu';

  @override
  String get goalCardDoneMeans => 'Hotovo znamená';

  @override
  String get goalCardChecks => 'Kontroly';

  @override
  String get goalCardCheckPassed => 'Prošlo';

  @override
  String goalCardCheckFailed(int code) {
    return 'Selhalo · návratový kód $code';
  }

  @override
  String get goalCardCheckTimedOut => 'Čas vypršel';

  @override
  String get goalCardCheckNotRerun => 'Znovu nespuštěno: nic se nezměnilo';

  @override
  String get goalCardCheckBroken => 'Nelze spustit';

  @override
  String get goalCardCheckNotRun => 'Zatím nespuštěno';

  @override
  String get goalCardCriterionMet => 'Splněno';

  @override
  String get goalCardCriterionUnmet => 'Nesplněno';

  @override
  String get goalCardCriterionCannotTell => 'Nelze posoudit';

  @override
  String get goalCardVerdictPass => 'Poslední kontrola: hotovo';

  @override
  String get goalCardVerdictFail => 'Poslední kontrola: není hotovo';

  @override
  String get goalCardVerdictCannotVerify => 'Poslední kontrola: nelze posoudit';

  @override
  String get goalCardConcerns => 'Výhrady';

  @override
  String goalCardVerifiedBy(String agent) {
    return 'Ověřil $agent';
  }

  @override
  String get goalCardVerifiedBySelf =>
      'Ověřil sám (bez samostatného ověřovatele)';

  @override
  String get goalCardClosedByPerson => 'Uzavřela osoba bez úspěšné kontroly';

  @override
  String get goalCardNoMachineCheck => 'Bez strojové kontroly';

  @override
  String get goalCardAddCheck => 'Přidat kontrolu';

  @override
  String get goalCardOpen => 'Otevřít cíl';

  @override
  String get goalCardApprove => 'Schválit dokončení';

  @override
  String get goalCardApproveTitle => 'Uzavřít tento cíl jako hotový?';

  @override
  String get goalCardApproveBody =>
      'Žádná kontrola to nepotvrdila. Uzavřete cíl na vlastní slovo a cíl zaznamená, že ho osoba uzavřela neověřený.';

  @override
  String get goalCardApproveConfirm => 'Uzavřít jako hotové';

  @override
  String get goalCardResumeNotYours =>
      'Pokračovat v něm nebo zvýšit jeho rozpočet může jen ten, kdo ho spustil.';

  @override
  String get goalHoldDetailStalled =>
      'V posledních segmentech nedošlo k žádnému pokroku.';

  @override
  String get goalHoldDetailStalledWaiting => 'Čeká po segmentech bez pokroku.';

  @override
  String get goalHoldDetailVerificationFailed => 'Poslední kontrola selhala.';

  @override
  String get goalHoldDetailCannotVerify =>
      'Ověřovatel nedokázal posoudit, zda je hotovo.';

  @override
  String get goalHoldDetailSandboxUnavailable =>
      'Pro spuštění jeho kontrol není k dispozici sandbox.';

  @override
  String get goalHoldDetailCheckerUnavailable =>
      'Jeho ověřovatel není dostupný. Vyberte jiného ověřovatele a poté pokračujte.';

  @override
  String get goalHoldDetailCheckBroken => 'Tuto kontrolu nelze spustit:';

  @override
  String get goalHoldDetailWakeSkipped => 'Jeho probuzení nebylo doručeno.';

  @override
  String get goalHoldDetailClaimPending =>
      'Jeho tvrzení, že je hotovo, čeká na kontrolu.';

  @override
  String get goalHoldDetailUnanswered =>
      'Otázka nebo žádost o schválení adresovaná osobě zůstala bez odpovědi.';

  @override
  String get goalHoldDetailLimitParks =>
      'Příliš často narážel na limity využití. Prohlédněte si ho a poté pokračujte.';

  @override
  String get goalHoldDetailInput => 'Čeká na odpověď v konverzaci.';

  @override
  String get slashHintGoal =>
      'Pracovat k cíli, dokud není hotový. Přepínače: --check, --checker, --fresh, --unattended';

  @override
  String get slashHintLoop => 'Opakovat úkol v intervalu nebo v tempu agenta';

  @override
  String get slashHintSchedule =>
      'Spustit úkol později: za 2h, v 09:00 nebo podle cronu';

  @override
  String get slashHintRefine =>
      'Prohlédnout práci v této konverzaci a navrhnout vylepšení';

  @override
  String get notifGoalCompleted => 'Cíl hotový';

  @override
  String get notifGoalFailed => 'Cíl selhal';

  @override
  String get notifGoalCancelled => 'Cíl zrušen';

  @override
  String get notifGoalBudgetExhausted => 'Cíl vyčerpal rozpočet';

  @override
  String get notifGoalNeedsReview => 'Cíl čeká na vaši kontrolu';

  @override
  String get notifGoalNeedsPerson => 'Cíl potřebuje vás';

  @override
  String get notifGoalOnHold => 'Cíl je podržen';

  @override
  String get notifWakeRuleEnded => 'Plán skončil';

  @override
  String notifWaitingDigest(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count věcí na vás čeká',
      few: '$count věci na vás čekají',
      one: '1 věc na vás čeká',
    );
    return '$_temp0';
  }

  @override
  String notifImprovementProposed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Navrženo $count úprav',
      few: 'Navrženy $count úpravy',
      one: 'Navržena 1 úprava',
    );
    return '$_temp0';
  }

  @override
  String get notifPipelineRunHeld => 'Běh pipeline je podržen na svém rozpočtu';

  @override
  String notifPipelineRunHeldBody(String spent, String cap) {
    return 'Utraceno $spent z $cap';
  }

  @override
  String get inboxGoalNeedsReview => 'Cíl čeká na kontrolu';

  @override
  String get inboxGoalNeedsPerson => 'Cíl potřebuje vás';

  @override
  String get inboxImprovementProposed => 'Navržena úprava';

  @override
  String get improvementRefusalAlreadyDecided =>
      'O tomto návrhu už někdo rozhodl.';

  @override
  String get improvementRefusalCampaignRequired =>
      'Tato změna neprošla vyhodnocením proti aktuální dovednosti, nebo se dovednost po změření změnila. Spusťte vyhodnocení znovu.';

  @override
  String get improvementRefusalChangedSince =>
      'Cíl se od navržení změnil. Návrh odmítněte a nechte agenta navrhnout znovu.';

  @override
  String get improvementRefusalTargetMissing =>
      'To, co tento návrh mění, už neexistuje.';

  @override
  String get improvementRefusalCampaignState =>
      'Vyhodnocení v aktuálním stavu nelze spustit nebo dokončit.';

  @override
  String get improvementRefusalReviewCooldown =>
      'Tato konverzace byla nedávno prohlédnuta. Zkuste to později.';

  @override
  String get improvementRefusalAdminRequired =>
      'O tomto návrhu může rozhodnout jen správce pracovního prostoru.';

  @override
  String get improvementKindMemoryFact => 'Fakt z paměti';

  @override
  String get improvementKindPolicy => 'Politika';

  @override
  String get improvementKindSkillEdit => 'Změna dovednosti';

  @override
  String get improvementKindSkillNew => 'Nová dovednost';

  @override
  String get improvementScopeRepository => 'Tento repozitář';

  @override
  String get improvementScopeWorkspace => 'Celý pracovní prostor';

  @override
  String get improvementStatusProposed => 'Navrženo';

  @override
  String get improvementStatusAccepted => 'Přijato';

  @override
  String get improvementStatusRejected => 'Odmítnuto';

  @override
  String get improvementStatusRolledBack => 'Vráceno zpět';

  @override
  String get improvementStatusExpired => 'Vypršelo';

  @override
  String get improvementOperationAdd => 'Přidá';

  @override
  String get improvementOperationReplace => 'Nahradí';

  @override
  String get improvementOperationRemove => 'Odebere';

  @override
  String scheduleTriggerOnce(String time) {
    return 'Jednou, $time';
  }

  @override
  String scheduleTriggerEvery(String interval) {
    return 'Každých $interval';
  }

  @override
  String scheduleTriggerCron(String cron, String zone) {
    return 'Podle plánu $cron ($zone)';
  }

  @override
  String get scheduleTriggerSelfPaced =>
      'Když agent zvolí, s odstupem 1 až 60 minut';

  @override
  String get scheduleTriggerPrChecks => 'Až skončí kontroly pull requestu';

  @override
  String scheduleTriggerPrChecksOf(String pr) {
    return 'Až skončí kontroly u $pr';
  }

  @override
  String get scheduleTriggerPrReview =>
      'Až pull request dostane recenzi nebo odpověď';

  @override
  String scheduleTriggerPrReviewOf(String pr) {
    return 'Až $pr dostane recenzi nebo odpověď';
  }

  @override
  String get scheduleTriggerPrMerged => 'Až se pull request sloučí';

  @override
  String scheduleTriggerPrMergedOf(String pr) {
    return 'Až se $pr sloučí';
  }

  @override
  String get scheduleTriggerEnvironment =>
      'Až úkol prostředí skončí nebo bude připraven';

  @override
  String scheduleTriggerTicket(String id) {
    return 'Až ticket $id skončí';
  }

  @override
  String scheduleTriggerPipelineRun(String id) {
    return 'Až běh pipeline $id skončí';
  }

  @override
  String get goalNextWaiting => 'Pokračuje, až dorazí to, na co čeká.';

  @override
  String get goalNextVerifying =>
      'Až skončí kontroly a posouzení, buď se dokončí, nebo bude dál pracovat.';

  @override
  String get goalNextLimit => 'Pokračuje, až se obnoví limit využití.';

  @override
  String get goalNextPerson =>
      'Pokračuje, až někdo odpoví na jeho otázku nebo žádost o schválení.';

  @override
  String get goalNextByPerson => 'Zůstává pozastaven, dokud ho někdo neobnoví.';

  @override
  String get goalNextNeedsReview =>
      'Schvalte ho jako hotový, nebo ho obnovte a nechte dál pracovat.';

  @override
  String get goalNextWorking =>
      'Pracuje dál, segment po segmentu, dokud není hotový nebo nedosáhne limitu.';

  @override
  String get goalContractAddCheck => 'Přidat kontrolu';

  @override
  String goalContractChecksFull(int max) {
    return 'Cíl může mít nejvýše $max kontrol.';
  }

  @override
  String goalContractChecksCount(int count, int max) {
    return '$count z $max kontrol';
  }

  @override
  String get goalContractCheckTaskHint =>
      'Název úkolu prostředí, například test';

  @override
  String get goalContractCheckCommandHint => 'Příkaz, například make test';

  @override
  String get goalContractCheckWhere => 'Kde běží';

  @override
  String get goalContractCheckInWorktree => 'V worktree';

  @override
  String get goalContractCheckInEnvironment => 'Úkol prostředí';

  @override
  String get goalContractSecondsSuffix => 's';

  @override
  String goalContractTimeoutRange(int max) {
    return '1 až $max sekund';
  }

  @override
  String get goalContractRemoveCheck => 'Odebrat kontrolu';

  @override
  String get goalContractDoneMeans => 'Hotovo znamená';

  @override
  String get goalContractDoneMeansHelp =>
      'Každé kritérium je jedna věc, kterou může kontrolující potvrdit.';

  @override
  String get goalContractCriterionHint =>
      'Poznámky k vydání uvádějí každou sloučenou změnu';

  @override
  String goalContractCriterionTooLong(int max) {
    return 'Nejvýše $max znaků.';
  }

  @override
  String get goalContractRemoveCriterion => 'Odebrat kritérium';

  @override
  String get goalContractAddCriterion => 'Přidat kritérium';

  @override
  String goalContractCriteriaFull(int max) {
    return 'Cíl může mít nejvýše $max kritérií.';
  }

  @override
  String goalContractCriteriaCount(int count, int max) {
    return '$count z $max kritérií';
  }

  @override
  String get goalContractChecks => 'Kontroly';

  @override
  String get goalContractChecksHelp =>
      'Server je spustí, když agent řekne, že je hotovo. Cíl bez kontroly se spoléhá jen na posouzení.';

  @override
  String get goalContractBoundaries => 'Hranice';

  @override
  String get goalContractBoundariesHint => 'Neměňte veřejné API';

  @override
  String get goalContractStopWhen => 'Zastavit a zeptat se, když';

  @override
  String get goalContractStopWhenHint => 'Migrace by smazala data';

  @override
  String get goalContractEditTitle => 'Upravit, co znamená hotovo';

  @override
  String get goalCheckerLabel => 'Ověřovatel';

  @override
  String get goalCheckerNone => 'Bez samostatného ověřovatele';

  @override
  String get goalCheckerNoneWeaker =>
      'Bez samostatné kontroly agent kontroluje vlastní práci, což zachytí méně chyb.';

  @override
  String goalCheckerRecommend(String agent) {
    return 'Například $agent: ověřovatel u jiného poskytovatele s menší pravděpodobností sdílí stejná slepá místa.';
  }

  @override
  String get goalCheckerRecommendGeneric =>
      'Ověřovatel u jiného poskytovatele, než je agent cíle, s menší pravděpodobností sdílí jeho slepá místa.';

  @override
  String raiseCapSpentOf(String spent, String cap) {
    return 'Utraceno $spent z $cap.';
  }

  @override
  String get raiseCapNewCap => 'Nový limit v dolarech';

  @override
  String raiseCapMustExceed(String cap) {
    return 'Zadejte více než $cap.';
  }

  @override
  String get raiseCapConfirm => 'Zvýšit limit';

  @override
  String goalPursuedBy(String agent) {
    return 'Sleduje $agent';
  }

  @override
  String get goalOpenConversation => 'Otevřít konverzaci';

  @override
  String goalStarted(String time) {
    return 'Spuštěno $time';
  }

  @override
  String get goalStopTitle => 'Zastavit tento cíl?';

  @override
  String get goalStopBody =>
      'Agent na něm natrvalo přestane pracovat. Jeho dosavadní práce zůstane v konverzaci.';

  @override
  String get goalRaiseBudgetTitle => 'Zvýšit rozpočet a pokračovat';

  @override
  String get goalRaiseBudgetAction => 'Zvýšit rozpočet';

  @override
  String get goalSectionNow => 'Teď';

  @override
  String get goalFactSegments => 'Segmenty';

  @override
  String get goalFactMoney => 'Utraceno';

  @override
  String get goalFactDeadline => 'Termín';

  @override
  String get goalFactNoProgress => 'Bez pokroku';

  @override
  String get goalNoDeadline => 'Žádný';

  @override
  String goalDeadlineWithLeft(String time, String left) {
    return '$time, zbývá $left';
  }

  @override
  String goalNoProgressCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Posledních $count segmentů nepřineslo žádný pokrok',
      few: 'Poslední $count segmenty nepřinesly žádný pokrok',
      one: 'Poslední segment nepřinesl žádný pokrok',
    );
    return '$_temp0';
  }

  @override
  String get goalObjective => 'Cíl';

  @override
  String get goalSectionContract => 'Co znamená hotovo';

  @override
  String get goalContractPauseFirst =>
      'Pro změnu toho, co znamená hotovo, nebo kdo kontroluje, cíl nejprve pozastavte.';

  @override
  String get goalContractEdit => 'Upravit';

  @override
  String get goalCheckerChange => 'Změnit ověřovatele';

  @override
  String get goalContractNone =>
      'Zatím nic není zapsáno. Agent rozhodne, kdy je hotovo.';

  @override
  String get goalCheckerSelf =>
      'Bez samostatného ověřovatele: agent ověřuje vlastní práci.';

  @override
  String goalCheckerIs(String agent) {
    return 'Kontroluje $agent';
  }

  @override
  String goalCheckWorktree(int seconds) {
    return 'Ve worktree, nejvýše $seconds s';
  }

  @override
  String goalCheckEnvironmentTask(int seconds) {
    return 'Úkol prostředí, nejvýše $seconds s';
  }

  @override
  String get goalSectionVerification => 'Ověření';

  @override
  String get goalNotVerifiedYet =>
      'Zatím neověřeno. Agent neřekl, že je hotovo.';

  @override
  String goalVerificationRound(int round, int total, String time) {
    return 'Kolo $round z $total, $time';
  }

  @override
  String get goalVerificationClaim => 'Co agent tvrdí';

  @override
  String get goalCheckOutputTail => 'Výstup (poslední řádky)';

  @override
  String goalCheckExitCode(int code) {
    return 'Prošlo · návratový kód $code';
  }

  @override
  String get goalVerificationReview => 'Kontrola';

  @override
  String get goalVerificationNoVerdict => 'Zatím žádná kontrola.';

  @override
  String goalVerdictItem(String criterion, String state) {
    return '$criterion · $state';
  }

  @override
  String get goalSectionSchedules => 'Plány a probuzení';

  @override
  String get goalNoSchedules => 'Žádný plán ani čekající probuzení.';

  @override
  String get goalPendingWakes => 'Čekající probuzení';

  @override
  String workListGroup(String label, int count) {
    return '$label · $count';
  }

  @override
  String get goalNotFound =>
      'Tento cíl neexistuje, nebo je v prostoru, který nemůžete otevřít.';

  @override
  String get scheduleStatusActive => 'Aktivní';

  @override
  String get scheduleStatusPaused => 'Pozastaveno';

  @override
  String get scheduleStatusEnded => 'Ukončeno';

  @override
  String get scheduleWhenBusySkip =>
      'Přeskočí spuštění, když je agent zaneprázdněn';

  @override
  String get scheduleWhenBusyQueue => 'Počká, až bude agent volný';

  @override
  String get scheduleDeliverRun => 'Spustí běh';

  @override
  String get scheduleDeliverNotify => 'Jen upozorní';

  @override
  String get scheduleNew => 'Nový plán';

  @override
  String get schedulesEmpty => 'Žádné plány ani sledování';

  @override
  String get schedulesEmptyHint =>
      'Agenti je nastavují pomocí /loop a /schedule, nebo můžete vytvořit vlastní.';

  @override
  String scheduleOwnedBy(String name) {
    return 'Vlastník: $name';
  }

  @override
  String scheduleRunsSkips(int runs, int skips) {
    String _temp0 = intl.Intl.pluralLogic(
      runs,
      locale: localeName,
      other: '$runs běhů',
      few: '$runs běhy',
      one: '1 běh',
    );
    String _temp1 = intl.Intl.pluralLogic(
      skips,
      locale: localeName,
      other: '$skips přeskočení',
      few: '$skips přeskočení',
      one: '1 přeskočení',
      zero: 'bez přeskočení',
    );
    return '$_temp0, $_temp1';
  }

  @override
  String scheduleExpires(String time) {
    return 'Končí $time';
  }

  @override
  String scheduleHeldSince(String time) {
    return 'Podrženo od $time: konverzace byla zastavena. Zpráva v ní nebo obnovení jejích podržených probuzení jej znovu spustí.';
  }

  @override
  String scheduleNextFires(String times) {
    return 'Příště: $times';
  }

  @override
  String get schedulesTitle => 'Plány';

  @override
  String get schedulesSubtitle =>
      'Plány, smyčky a sledování, která probouzejí agenty.';

  @override
  String get scheduleWhenLabel => 'Kdy se spustí';

  @override
  String get scheduleWhenEvery => 'Opakovaně, každých…';

  @override
  String get scheduleWhenCron => 'Podle cron plánu';

  @override
  String get scheduleWhenOnceIn => 'Jednou, po…';

  @override
  String get scheduleWhenOnceAt => 'Jednou, při nejbližším…';

  @override
  String get scheduleDurationLabel => 'Interval';

  @override
  String get scheduleDurationHelp =>
      'Použijte s, m, h nebo d, například 30m nebo 1h30m. Opakování jsou od sebe nejméně 60 s.';

  @override
  String get scheduleDurationInvalid =>
      'Toto není délka, například 30m nebo 2h.';

  @override
  String get scheduleHour => 'Hodina';

  @override
  String get scheduleMinute => 'Minuta';

  @override
  String get scheduleCronLabel => 'Cron (minuta hodina den měsíc den v týdnu)';

  @override
  String get scheduleCronInvalid =>
      'Toto není pětipolní cron, který by se spustil.';

  @override
  String get scheduleTimeInvalid =>
      'Není to čas v budoucnosti, například 09:00 nebo 2026-11-21T09:00Z.';

  @override
  String scheduleDaysRange(int max) {
    return '1 až $max dní.';
  }

  @override
  String scheduleOptionUnknown(String option) {
    return '$option není možnost.';
  }

  @override
  String get scheduleLimits => 'Limity';

  @override
  String get schedulePresetWeekdays => 'Pracovní dny v 09:00';

  @override
  String get schedulePresetDaily => 'Každý den v 09:00';

  @override
  String get schedulePresetHourly => 'Každou hodinu, přesně na celou hodinu';

  @override
  String get scheduleZoneLabel => 'Časové pásmo';

  @override
  String get scheduleZoneHelp =>
      'Prázdné znamená časové pásmo pracovního prostoru.';

  @override
  String get scheduleZoneInvalid =>
      'Toto není časové pásmo, například Europe/Berlin.';

  @override
  String get scheduleCreateTitle => 'Nový plán';

  @override
  String get scheduleSpaceLabel => 'Prostor';

  @override
  String get scheduleSpaceHint => 'Vyberte prostor';

  @override
  String get scheduleConversationLabel => 'Konverzace';

  @override
  String get scheduleConversationHint => 'Vyberte konverzaci';

  @override
  String get scheduleNoteLabel => 'Od čeho každý běh začne';

  @override
  String get scheduleNoteHint =>
      'Shrňte, co se přes noc změnilo, a označte vše, co je zablokované.';

  @override
  String get scheduleExpiresInDays => 'Končí po (dnech)';

  @override
  String get scheduleExpiresInDaysHelp => 'Prázdné: 30 dní, nejvýše 365.';

  @override
  String get scheduleMaxRuns => 'Limit běhů';

  @override
  String scheduleMaxRunsHelp(int max) {
    return 'Prázdné: bez limitu, nejvýše $max.';
  }

  @override
  String get scheduleCostCap => 'Limit nákladů (dolary)';

  @override
  String get scheduleCostCapHelp =>
      'Prázdné: výchozí hodnota pracovního prostoru.';

  @override
  String get scheduleWhenBusyLabel => 'Pokud je agent zaneprázdněn';

  @override
  String get scheduleWhenBusyDefault => 'Výchozí pro tento druh';

  @override
  String get scheduleDeliverLabel => 'Každé spuštění';

  @override
  String get scheduleCreate => 'Vytvořit plán';

  @override
  String get scheduleExtendTitle => 'Prodloužit tento plán';

  @override
  String scheduleExtendNow(String current, String latest) {
    return 'Končí $current. Může trvat nejvýše do $latest.';
  }

  @override
  String get scheduleExtendDays => 'Přidat dny';

  @override
  String scheduleExtendTooLong(String latest) {
    return 'Může skončit nejpozději $latest.';
  }

  @override
  String scheduleMaxRunsRange(int max) {
    return '1 až $max běhů.';
  }

  @override
  String scheduleCostCapRange(String max) {
    return 'Nejméně 1 dolar a nejvýše $max.';
  }

  @override
  String get scheduleExtend => 'Prodloužit';

  @override
  String get scheduleRemoveTitle => 'Odebrat tento plán?';

  @override
  String get scheduleDeleteTitle => 'Smazat tento plán?';

  @override
  String get scheduleRemoveBody =>
      'Zmizí ze seznamu. Jeho běhy zůstanou v konverzaci.';

  @override
  String get scheduleDeleteBody =>
      'Natrvalo přestane spouštět. Jeho běhy zůstanou v konverzaci.';

  @override
  String get scheduleRemove => 'Odebrat';

  @override
  String get scheduleDelete => 'Smazat';

  @override
  String get scheduleOwnerOnly =>
      'Obnovit ho nebo prodloužit může jen jeho vlastník.';

  @override
  String get schedulesBackToList => 'Všechny plány';

  @override
  String get scheduleNoteByAgent => 'Poznámka, napsaná agentem';

  @override
  String get scheduleNoteByPerson => 'Poznámka, napsaná osobou';

  @override
  String scheduleNoteEditedBy(String name) {
    return 'Poznámka, naposledy upravil $name';
  }

  @override
  String get scheduleNoNote => 'Bez poznámky.';

  @override
  String get schedulePause => 'Pozastavit';

  @override
  String get scheduleResume => 'Pokračovat';

  @override
  String get scheduleOpenChainRoot => 'Otevřít první plán tohoto řetězu';

  @override
  String get scheduleSectionFacts => 'Podrobnosti';

  @override
  String get scheduleFactConversation => 'V';

  @override
  String get scheduleConversationUnknown => 'Konverzace, kterou nemůžete vidět';

  @override
  String get scheduleFactOwner => 'Vlastník';

  @override
  String get scheduleNoOwner => 'Nikdo';

  @override
  String get scheduleFactNextFires => 'Další spuštění';

  @override
  String get scheduleFactNext => 'Další spuštění';

  @override
  String get scheduleFactHeld => 'Podrženo';

  @override
  String get scheduleFactLast => 'Naposledy spuštěno';

  @override
  String get scheduleFactRuns => 'Běhy';

  @override
  String scheduleRunsNoCap(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count běhů, bez limitu',
      few: '$count běhy, bez limitu',
      one: '1 běh, bez limitu',
    );
    return '$_temp0';
  }

  @override
  String scheduleRunsOfCap(int count, int max) {
    return '$count z $max běhů';
  }

  @override
  String get scheduleFactSkips => 'Přeskočeno';

  @override
  String scheduleSkips(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count spuštění přeskočeno',
      few: '$count spuštění přeskočeno',
      one: '1 spuštění přeskočeno',
      zero: 'Žádné',
    );
    return '$_temp0';
  }

  @override
  String get scheduleFactSpent => 'Utraceno';

  @override
  String get scheduleFactEnds => 'Končí';

  @override
  String get scheduleFactWhenBusy => 'Pokud je agent zaneprázdněn';

  @override
  String get scheduleFactDeliver => 'Každé spuštění';

  @override
  String get scheduleFactChain => 'Řetěz';

  @override
  String scheduleChainLeft(int runs, String time) {
    String _temp0 = intl.Intl.pluralLogic(
      runs,
      locale: localeName,
      other: 'Zbývá $runs běhů',
      few: 'Zbývají $runs běhy',
      one: 'Zbývá 1 běh',
    );
    return '$_temp0 v řetězu, který končí $time';
  }

  @override
  String get scheduleFactCreated => 'Vytvořeno';

  @override
  String get scheduleSectionHistory => 'Nedávná probuzení a běhy';

  @override
  String scheduleRunLine(String status, String cost) {
    return '$status · $cost';
  }

  @override
  String get scheduleRunPending => 'Čeká na spuštění';

  @override
  String get scheduleRunRunning => 'Běží';

  @override
  String get scheduleRunCompleted => 'Dokončeno';

  @override
  String get scheduleRunFailed => 'Selhalo';

  @override
  String get scheduleNotFound =>
      'Tento plán neexistuje, nebo je v prostoru, který nemůžete otevřít.';

  @override
  String get improvementCampaignTitle => 'Spustit vyhodnocení';

  @override
  String improvementCampaignCost(int repetitions, String budget) {
    String _temp0 = intl.Intl.pluralLogic(
      repetitions,
      locale: localeName,
      other: 'Každý úkol proběhne ${repetitions}krát',
      few: 'Každý úkol proběhne ${repetitions}krát',
      one: 'Každý úkol proběhne jednou',
    );
    return '$_temp0 s aktuální dovedností i se změnou. Utratí nejvýše $budget, účtováno tomuto pracovnímu prostoru.';
  }

  @override
  String get improvementCampaignCostUnknown =>
      'Vyhodnocení spustí korpus s aktuální dovedností i se změnou, nejvýše do rozpočtu, který nastavíte.';

  @override
  String get improvementCampaignUnavailable =>
      'Vyhodnocení teď na tomto serveru nelze spustit.';

  @override
  String get improvementCampaignCorpus => 'Korpus';

  @override
  String get improvementCampaignProvider => 'Poskytovatel';

  @override
  String get improvementCampaignModel => 'Model';

  @override
  String get improvementCampaignRepetitions => 'Běhy na úkol';

  @override
  String get improvementCampaignBudget => 'Rozpočet (dolary)';

  @override
  String improvementCampaignRange(int max) {
    return '1 až $max.';
  }

  @override
  String get improvementCampaignStart => 'Spustit vyhodnocení';

  @override
  String get improvementRollbackTitle => 'Vrátit tuto změnu zpět?';

  @override
  String get improvementRollbackBody =>
      'Text, který nahradila, se vrátí, pokud ho od té doby nikdo neupravil.';

  @override
  String get improvementRollback => 'Vrátit zpět';

  @override
  String get improvementRolledBackDone => 'Vráceno zpět.';

  @override
  String get improvementNeedsAdmin =>
      'Rozhodnout o této změně může jen správce pracovního prostoru: mění dovednost nebo politiku pro celý pracovní prostor.';

  @override
  String get improvementAdminDecides =>
      'Jako správce o této změně rozhodujete vy: mění dovednost nebo politiku pro celý pracovní prostor.';

  @override
  String get improvementNeedsCampaign =>
      'Před přijetím této změny dovednosti spusťte úspěšné vyhodnocení.';

  @override
  String get improvementsBackToList => 'Všechna vylepšení';

  @override
  String improvementMetaKindScope(String kind, String scope) {
    return '$kind · $scope';
  }

  @override
  String get improvementAccept => 'Přijmout';

  @override
  String get improvementAcceptedDone => 'Přijato.';

  @override
  String get improvementReject => 'Odmítnout';

  @override
  String get improvementRejectedDone => 'Odmítnuto.';

  @override
  String get improvementRunEvaluation => 'Spustit vyhodnocení';

  @override
  String get improvementSectionChange => 'Co se mění';

  @override
  String get improvementTarget => 'Cíl';

  @override
  String improvementScopeLine(String scope) {
    return 'Platí pro: $scope';
  }

  @override
  String get improvementNewText => 'Nový text';

  @override
  String get improvementRemovedText => 'Odebraný text';

  @override
  String get improvementExpected => 'Očekávaný efekt';

  @override
  String get improvementSectionEvidence => 'Důkazy a rozhodnutí';

  @override
  String get improvementNoEvidence => 'Nejsou připojeny žádné důkazy.';

  @override
  String get improvementEvidenceRuns => 'Běhy';

  @override
  String get improvementEvidenceMessages => 'Zprávy';

  @override
  String improvementOpenMessage(int index) {
    return 'Zpráva $index';
  }

  @override
  String get improvementEvidenceChecks => 'Výsledky kontrol';

  @override
  String get improvementEvaluation => 'Vyhodnocení';

  @override
  String get improvementCampaignNone => 'Zatím nevyhodnoceno.';

  @override
  String get improvementCampaignRunning => 'Vyhodnocení probíhá.';

  @override
  String get improvementCampaignPassed =>
      'Vyhodnocení prošlo: proběhlo celé a změna vyřešila alespoň tolik běhů jako aktuální dovednost, což ještě neznamená, že je lepší. Lze ji přijmout.';

  @override
  String get improvementCampaignFailed =>
      'Vyhodnocení neprošlo, nebo se dovednost po změření změnila. Spusťte ho znovu, nebo změnu odmítněte.';

  @override
  String improvementDecided(String status, String name, String time) {
    return '$status, $name, $time';
  }

  @override
  String get improvementSomeone => 'někdo';

  @override
  String improvementExpires(String time) {
    return 'Vyprší $time, pokud o ní někdo nerozhodne.';
  }

  @override
  String get improvementOpenApplied => 'Otevřít, co změnilo';

  @override
  String get improvementsTitle => 'Vylepšení';

  @override
  String get improvementsSubtitle =>
      'Změny, které agenti navrhli pro svou paměť, poznámky, politiky a dovednosti.';

  @override
  String get improvementsEmpty => 'Žádné návrhy';

  @override
  String get improvementsEmptyHint =>
      'Agenti navrhují vylepšení po kontrole své práce, například pomocí /refine.';

  @override
  String get improvementRowNeedsAdmin => 'Rozhoduje správce';

  @override
  String get improvementNotFound =>
      'Tento návrh neexistuje, nebo je v prostoru, který nemůžete otevřít.';

  @override
  String get dispatchSettingsTitle => 'Plány';

  @override
  String get dispatchLimitsLabel => 'Limity plánů';

  @override
  String get dispatchLimitsSubtitle =>
      'Horní hranice počtu plánů a sledování, které mohou agenti mít, a jejich výchozí hodnoty.';

  @override
  String dispatchLimitRange(int max) {
    return '1 až $max';
  }

  @override
  String get dispatchLimitPerConversation => 'Na konverzaci';

  @override
  String get dispatchLimitPerConversationHelp =>
      'Aktivní nebo pozastavené plány, které jedna konverzace smí mít.';

  @override
  String get dispatchLimitPerWorkspace => 'V pracovním prostoru';

  @override
  String get dispatchLimitPerWorkspaceHelp =>
      'Aktivní nebo pozastavené plány v celém pracovním prostoru.';

  @override
  String get dispatchLimitCostCap => 'Výchozí limit nákladů (dolary)';

  @override
  String get dispatchLimitCostCapHelp =>
      'Kolik celkem smí plán utratit, pokud si vlastní limit nenastaví.';

  @override
  String get dispatchLimitZone => 'Časové pásmo';

  @override
  String get dispatchLimitZoneHelp =>
      'Pásmo, ve kterém se čte cron plán, pokud žádné neuvede, a pásmo denního přehledu.';

  @override
  String get dispatchUnattendedLabel => 'Když nikdo neodpoví';

  @override
  String get dispatchUnattendedSubtitle =>
      'Jak dlouho čeká běh, který spustil server, na osobu, a kdy se odešle denní přehled čekajícího.';

  @override
  String get dispatchUnattendedExpiry => 'Žádosti čekají (hodiny)';

  @override
  String get dispatchUnattendedExpiryHelp =>
      'Poté se schválení počítá jako zamítnuté a otázka jako nezodpovězená. Cíle nastavené na automatickou odpověď odpoví na své otázky po 10 minutách.';

  @override
  String dispatchUnattendedExpiryRange(int min, int max) {
    return '$min až $max hodin';
  }

  @override
  String get dispatchDigestHour => 'Denní přehled v (hodina)';

  @override
  String dispatchDigestHourHelp(String zone) {
    return 'V $zone, výše zvoleném časovém pásmu.';
  }

  @override
  String get dispatchDigestHourRange => '0 až 23';

  @override
  String get goalRecordCrumb => 'Cíl';

  @override
  String get goalNodeNeedsObjective => 'Napište cíl.';

  @override
  String get goalNodeContractInvalid =>
      'Zadání má pole nad limitem; neuloží se, dokud ho neopravíte.';

  @override
  String get goalNodeBudget => 'Rozpočet (dolary)';

  @override
  String get goalNodeBudgetHelp =>
      'Nejvíce, co smí cíl utratit. Když rozpočet dojde, cíl čeká na osobu.';

  @override
  String goalNodeBudgetRange(int max) {
    return 'Povinné: více než 0, nejvýše $max.';
  }

  @override
  String get goalNodeMaxRuns => 'Limit segmentů';

  @override
  String get goalNodeMaxRunsHelp =>
      'Nepovinné. Nejvíce segmentů (běhů agenta), které cíl smí použít.';

  @override
  String get goalNodeDeadline => 'Termín (hodiny)';

  @override
  String get goalNodeDeadlineHelp =>
      'Nepovinné. Hodiny od chvíle, kdy krok cíl spustí.';

  @override
  String goalNodeRange(int max) {
    return '1 až $max, nebo prázdné.';
  }

  @override
  String get goalNodeContract => 'Zadání';

  @override
  String get goalNodeContractHelp =>
      'Co znamená hotovo: kritéria, která kontroluje posuzující, a příkazy, které musí projít.';

  @override
  String get nodeConfigObjective => 'Cíl';

  @override
  String pipelineRunGoalStep(String step) {
    return 'Krok $step sleduje cíl';
  }

  @override
  String get pipelineRunOpenGoal => 'Otevřít cíl';

  @override
  String get pipelineRunHeldBudget =>
      'Tento běh je podržen: dosáhl svého stropu nákladů.';

  @override
  String pipelineRunHeldOther(String reason) {
    return 'Tento běh je podržen ($reason).';
  }

  @override
  String pipelineRunHeldSpent(String spent, String cap) {
    return 'Utraceno $spent z $cap. Zvyšte limit a běh bude pokračovat.';
  }

  @override
  String get pipelineRunRaiseCap => 'Zvýšit limit';

  @override
  String get pipelineRunRaiseCapTitle => 'Zvýšit strop nákladů běhu';

  @override
  String get pipelineRunCapRaised => 'Limit zvýšen. Běh brzy pokračuje.';

  @override
  String get goalLaunchChecks => 'Kontroly';

  @override
  String get goalLaunchChecksHelp =>
      'Příkazy, které musí projít, aby cíl mohl skončit. Nepovinné.';

  @override
  String get goalLaunchFresh => 'Začínat každý segment od začátku';

  @override
  String get goalLaunchFreshHelp =>
      'Každý běh začne bez historie konverzace, pouze z cíle a jeho poznámek.';

  @override
  String get goalLaunchAssume =>
      'Odpovídat na vlastní otázky, když na ně nikdo neodpoví';

  @override
  String get goalLaunchAssumeHelp =>
      'Po 10 minutách bez odpovědi agent uvede svůj předpoklad a pokračuje, pokud to podmínky zastavení dovolí.';

  @override
  String workFeedLimitParkOutcomeResumed(String provider, String time) {
    return 'Pokračovalo v $time po limitu využití u $provider.';
  }

  @override
  String workFeedLimitParkOutcomeCancelled(String provider, String time) {
    return 'Zrušeno v $time. Po limitu využití u $provider nepokračovalo.';
  }

  @override
  String workFeedLimitParkOutcomeExpired(String provider, String time) {
    return 'Vypršelo v $time, aniž by po limitu využití u $provider pokračovalo.';
  }

  @override
  String workFeedLimitParkOutcomeSkipped(String provider, String time) {
    return 'Po limitu využití u $provider nepokračovalo ($time).';
  }

  @override
  String workFeedCommandRefusedNamed(String command) {
    return 'Příkaz /$command byl odmítnut.';
  }

  @override
  String get improvementRefusalQueued =>
      'Kontrola této konverzace už čeká na spuštění.';

  @override
  String get workRefusalWakeQueueFull =>
      'Tady už čeká příliš mnoho probuzení. Zkuste to, až některá proběhnou.';

  @override
  String workFeedCapRaised(String person, String oldCap, String newCap) {
    return '$person zvýšil limit běhu z $oldCap na $newCap.';
  }

  @override
  String get workFeedPersonUnknown => 'Osoba';

  @override
  String workFeedApplyIncomplete(String skill) {
    return 'Přijatou změnu dovednosti $skill nebylo možné dokončit, protože se dovednost mezitím změnila. Návrh byl vrácen zpět.';
  }

  @override
  String get workFeedOpenImprovement => 'Otevřít vylepšení';

  @override
  String heldSteeringLimitHeader(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count zpráv podrženo na limitu využití',
      few: '$count zprávy podrženy na limitu využití',
      one: '1 zpráva podržena na limitu využití',
    );
    return '$_temp0';
  }

  @override
  String get heldSteeringLimitNote =>
      'Odešlou se, až je osoba, pro kterou běh pracuje, obnoví. Pokud nebude obnoven do 7 dnů od resetu, budou pro tuto osobu podrženy.';

  @override
  String get wakeKindRuleFolded =>
      'Místo něj ji nahradila pozdější událost stejného sledování.';

  @override
  String goalCardWaitingNext(String time) {
    return 'Čeká na to, co nastavil · znovu se podívá do $time';
  }

  @override
  String raiseCapAtMost(String max) {
    return 'Zadejte nejvýše $max.';
  }

  @override
  String raiseCapNowAt(String cap) {
    return 'Limit je nyní $cap.';
  }

  @override
  String get scheduleWakeReasonSchedule => 'Naplánováno';

  @override
  String get scheduleWakeReasonWatch => 'Sledování';

  @override
  String get scheduleWakeReasonLimitReset => 'Po limitu využití';

  @override
  String get scheduleWakeStatePending => 'Čeká';

  @override
  String get scheduleWakeStateHeld => 'Podrženo';

  @override
  String get scheduleWakeStateClaimed => 'Spouští se';

  @override
  String get scheduleWakeStateDelivered => 'Doručeno';

  @override
  String get scheduleWakeStateSkipped => 'Přeskočeno';

  @override
  String get scheduleWakeStateExpired => 'Vypršelo';

  @override
  String get scheduleWakeStateCancelled => 'Zrušeno';

  @override
  String scheduleWakeLine(String reason, String state) {
    return '$reason · $state';
  }

  @override
  String scheduleWakeExit(int code) {
    return 'návratový kód $code';
  }

  @override
  String scheduleWakeEvents(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count událostí',
      few: '$count události',
      one: '1 událost',
    );
    return '$_temp0';
  }

  @override
  String get scheduleWakesNone => 'Zatím žádná probuzení.';

  @override
  String get scheduleWakesOlder => 'Zobrazit starší';

  @override
  String get improvementCandidateStaged =>
      'Navržená dovednost se uloží jako samostatná revize. Vyhodnocení ponechá živou dovednost beze změny; dovednost se změní, až když bude návrh přijat.';

  @override
  String goalNextWaitingFallback(String time) {
    return 'Pokračuje, až dorazí to, na co čeká, nebo se znovu podívá v $time, pokud nic nedorazí.';
  }

  @override
  String get steeringRefusalHeldByLimit =>
      'Zprávy, které pozastavení kvůli limitu využití drží, nelze během čekání odeslat ručně.';

  @override
  String steeringRefusalHeldByLimitAt(String time) {
    return 'Zprávy, které pozastavení kvůli limitu využití drží, nelze během čekání odeslat ručně. Limit se obnoví v $time.';
  }

  @override
  String heldSteeringLimitResetsAt(String time) {
    return 'Limit se resetuje v $time. Odešlou se, až je osoba, pro kterou běh pracuje, obnoví.';
  }

  @override
  String heldSteeringFromPerson(String name) {
    return 'Od $name';
  }

  @override
  String get heldSteeringFromSomeoneElse => 'Od někoho jiného';

  @override
  String get heldSteeringOnlyWriterSends =>
      'Podržené zprávy může odeslat jen osoba, která ji napsala.';

  @override
  String get steeringRefusalNotYours =>
      'Tyto podržené zprávy patří někomu jinému. Odeslat může jen osoba, která některou napsala.';

  @override
  String improvementEvaluationSolved(
    int pairedRuns,
    int candidateSolved,
    int baselineSolved,
  ) {
    String _temp0 = intl.Intl.pluralLogic(
      pairedRuns,
      locale: localeName,
      other: 'V $pairedRuns párových bězích',
      few: 'V $pairedRuns párových bězích',
      one: 'V 1 párovém běhu',
    );
    return '$_temp0, změna vyřešila $candidateSolved a aktuální dovednost vyřešila $baselineSolved.';
  }

  @override
  String improvementEvaluationWorse(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count úloh dopadlo s změnou hůř.',
      few: '$count úlohy dopadly s změnou hůř.',
      one: '1 úloha dopadla s změnou hůř.',
    );
    return '$_temp0';
  }

  @override
  String improvementEvaluationCostlier(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count úloh s změnou stálo více.',
      few: '$count úlohy s změnou stály více.',
      one: '1 úloha s změnou stála více.',
    );
    return '$_temp0';
  }

  @override
  String improvementEvaluationHarnessErrors(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count běhů narazilo na chybu harnessu.',
      few: '$count běhy narazily na chybu harnessu.',
      one: '1 běh narazil na chybu harnessu.',
    );
    return '$_temp0';
  }

  @override
  String get improvementEvaluationIncomplete => 'Vyhodnocení neproběhlo celé.';

  @override
  String workFeedLimitParkExpires(String time) {
    return 'Vyprší $time';
  }

  @override
  String workFeedSchedulePaused(String person, String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'unnamed': '$person pozastavil plán pro agenta této konverzace.',
      'other': '$person pozastavil plán pro $agent.',
    });
    return '$_temp0';
  }

  @override
  String get goalCardApproveNotYours =>
      'Schválit dokončení tohoto cíle může jen osoba, která spustila běh pipeline.';

  @override
  String get goalCardObjective => 'Cíl';

  @override
  String scheduleSpentWithChain(String spent, String cap) {
    return '$spent z $cap, včetně všech plánů v jeho řetězci';
  }

  @override
  String get ccLoading => 'Načítání';

  @override
  String get ccProgress => 'Průběh';

  @override
  String get ccBreadcrumb => 'Drobečková navigace';

  @override
  String get ccDialog => 'Dialogové okno';

  @override
  String get ccResize => 'Změnit velikost';

  @override
  String ccUnverifiedLabel(String label) {
    return '$label (neověřeno)';
  }

  @override
  String prRowSelect(String title) {
    return 'Vybrat $title';
  }

  @override
  String get prTableSelectAll => 'Vybrat všechny pull requesty';

  @override
  String get generalSectionWakes => 'Probuzení';

  @override
  String wakeHeaderChip(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count probuzení',
      few: '$count probuzení',
      one: '1 probuzení',
    );
    return '$_temp0';
  }

  @override
  String wakeHeaderChipHeld(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pozdržených',
      few: '$count pozdržená',
      one: '1 pozdržené',
    );
    return '$_temp0';
  }

  @override
  String wokeByLabel(String origin) {
    return 'Probuzeno: $origin';
  }

  @override
  String turnFindingsSummary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nálezů',
      few: '$count nálezy',
      one: '1 nález',
    );
    return '$_temp0';
  }

  @override
  String turnBugsSummary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count chyb',
      few: '$count chyby',
      one: '1 chyba',
    );
    return '$_temp0';
  }

  @override
  String turnFindingsOpenCount(int count) {
    return '$count otevřených';
  }

  @override
  String findingStatusByActor(String status, String actor) {
    return '$status — $actor';
  }

  @override
  String get documents => 'Dokumenty';

  @override
  String get documentsRecent => 'Nedávné';

  @override
  String get documentsMine => 'Moje dokumenty';

  @override
  String get documentsSharedWithMe => 'Sdíleno se mnou';

  @override
  String get documentsRecentlyDeleted => 'Nedávno smazané';

  @override
  String get documentsViewRecentlyDeleted => 'View recently deleted documents';

  @override
  String get documentsNewDocument => 'Nový dokument';

  @override
  String get documentsNewCanvas => 'Nové plátno';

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
  String get documentsPinned => 'Připnuté';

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
  String get documentShare => 'Sdílet';

  @override
  String get documentShareMenu => 'Sdílet…';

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
  String get documentDelete => 'Smazat';

  @override
  String get documentRestore => 'Obnovit';

  @override
  String get documentDeletePermanently => 'Delete permanently';

  @override
  String get documentDeleteConfirmTitle => 'Delete document permanently?';

  @override
  String documentDeleteConfirmBody(String title) {
    return 'This permanently deletes \"$title\" and its revision history.';
  }

  @override
  String get documentEditorEdit => 'Upravit';

  @override
  String get documentEditorSplit => 'Rozdělit';

  @override
  String get documentEditorPreview => 'Náhled';

  @override
  String get documentSaving => 'Ukládání…';

  @override
  String get documentSaved => 'Uloženo';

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
  String get documentCanvasToolSelect => 'Vybrat';

  @override
  String get documentCanvasToolHand => 'Ruka';

  @override
  String get documentCanvasToolDraw => 'Kreslit';

  @override
  String get documentCanvasToolEraser => 'Guma';

  @override
  String get documentCanvasToolArrow => 'Šipka';

  @override
  String get documentCanvasToolText => 'Text';

  @override
  String get documentCanvasToolRectangle => 'Obdélník';

  @override
  String get documentCanvasToolEllipse => 'Elipsa';

  @override
  String get documentCanvasToolDiamond => 'Kosočtverec';

  @override
  String get documentCanvasToolLine => 'Čára';

  @override
  String get documentCanvasToolLaser => 'Laserové ukazovátko';

  @override
  String get documentCanvasToolFill => 'Výplň';

  @override
  String get documentCanvasToolEmbed => 'Vložit';

  @override
  String documentCanvasFileTooLarge(String name, int megabytes) {
    return '$name je příliš velký. Tabule přijímá soubory do velikosti $megabytes MB.';
  }

  @override
  String documentCanvasUploadsTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Nahrává se $count souborů',
      many: 'Nahrává se $count souboru',
      few: 'Nahrávají se $count soubory',
      one: 'Nahrává se $count soubor',
    );
    return '$_temp0';
  }

  @override
  String documentCanvasUploadsDoneTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Nahráno $count souborů',
      many: 'Nahráno $count souboru',
      few: 'Nahrány $count soubory',
      one: 'Nahrán $count soubor',
    );
    return '$_temp0';
  }

  @override
  String documentCanvasUploadProgress(String sent, String total) {
    return '$sent z $total';
  }

  @override
  String get documentCanvasUploadWaiting => 'Čeká se';

  @override
  String get documentCanvasUploadPaused => 'Pozastaveno';

  @override
  String get documentCanvasUploadPause => 'Pozastavit nahrávání';

  @override
  String get documentCanvasUploadResume => 'Pokračovat v nahrávání';

  @override
  String get documentCanvasUploadCancel => 'Zrušit nahrávání';

  @override
  String get documentCanvasToolLock => 'Ponechat nástroj aktivní po nakreslení';

  @override
  String get documentCanvasMoreTools => 'Další nástroje';

  @override
  String get documentCanvasMoreActions => 'Další akce';

  @override
  String get documentCanvasStyle => 'Styl';

  @override
  String get documentCanvasOrder => 'Pořadí';

  @override
  String get documentCanvasBringToFront => 'Přenést nahoru';

  @override
  String get documentCanvasBringForward => 'Posunout výš';

  @override
  String get documentCanvasSendBackward => 'Posunout níž';

  @override
  String get documentCanvasSendToBack => 'Přenést dozadu';

  @override
  String get documentCanvasAlign => 'Zarovnat';

  @override
  String get documentCanvasAlignLeft => 'Zarovnat vlevo';

  @override
  String get documentCanvasAlignCenterHorizontal => 'Vycentrovat vodorovně';

  @override
  String get documentCanvasAlignRight => 'Zarovnat vpravo';

  @override
  String get documentCanvasAlignTop => 'Zarovnat nahoru';

  @override
  String get documentCanvasAlignCenterVertical => 'Vycentrovat svisle';

  @override
  String get documentCanvasAlignBottom => 'Zarovnat dolů';

  @override
  String get documentCanvasDistributeHorizontal => 'Rozmístit vodorovně';

  @override
  String get documentCanvasDistributeVertical => 'Rozmístit svisle';

  @override
  String get documentCanvasGroup => 'Seskupit';

  @override
  String get documentCanvasUngroup => 'Zrušit seskupení';

  @override
  String get documentCanvasLink => 'Odkaz';

  @override
  String get documentCanvasLock => 'Zamknout';

  @override
  String get documentCanvasUnlock => 'Odemknout';

  @override
  String get documentCanvasStrokeColor => 'Barva obrysu';

  @override
  String get documentCanvasBackgroundColor => 'Barva pozadí';

  @override
  String get documentCanvasColorTransparent => 'Průhledná';

  @override
  String get documentCanvasOpacity => 'Neprůhlednost';

  @override
  String get documentCanvasSolid => 'Plná';

  @override
  String get documentCanvasStrokeWidth => 'Tloušťka čáry';

  @override
  String get documentCanvasWidthThin => 'Tenká';

  @override
  String get documentCanvasWidthMedium => 'Střední';

  @override
  String get documentCanvasWidthBold => 'Tlustá';

  @override
  String get documentCanvasWidthExtraBold => 'Extra tlustá';

  @override
  String get documentCanvasStrokeStyle => 'Styl čáry';

  @override
  String get documentCanvasStrokeDashed => 'Čárkovaná';

  @override
  String get documentCanvasStrokeDotted => 'Tečkovaná';

  @override
  String get documentCanvasEdges => 'Rohy';

  @override
  String get documentCanvasSharp => 'Ostré';

  @override
  String get documentCanvasRound => 'Zaoblené';

  @override
  String get documentCanvasArrowType => 'Typ šipky';

  @override
  String get documentCanvasArrowSharpElbow => 'Ostrý zalomený';

  @override
  String get documentCanvasArrowheadStart => 'Začátek šipky';

  @override
  String get documentCanvasArrowheadEnd => 'Konec šipky';

  @override
  String get documentCanvasArrowheadNone => 'Žádný';

  @override
  String get documentCanvasArrowheadBar => 'Úsečka';

  @override
  String get documentCanvasArrowheadDot => 'Tečka';

  @override
  String get documentCanvasArrowheadTriangle => 'Trojúhelník';

  @override
  String get documentCanvasFont => 'Písmo';

  @override
  String get documentCanvasFontNormal => 'Normální';

  @override
  String get documentCanvasFontCode => 'Kód';

  @override
  String get documentCanvasFontSize => 'Velikost písma';

  @override
  String get documentCanvasSizeSmall => 'Malá';

  @override
  String get documentCanvasSizeMedium => 'Střední';

  @override
  String get documentCanvasSizeLarge => 'Velká';

  @override
  String get documentCanvasSizeExtraLarge => 'Extra velká';

  @override
  String get documentCanvasTextAlign => 'Zarovnání textu';

  @override
  String get documentCanvasTextAlignCenter => 'Na střed';

  @override
  String get documentCanvasTextAlignMiddle => 'Vycentrovat svisle';

  @override
  String get documentCanvasLinkEdit => 'Upravit odkaz';

  @override
  String get documentCanvasFindHint => 'Hledat na tabuli';

  @override
  String documentCanvasFindCount(int current, int total) {
    return '$current z $total';
  }

  @override
  String get documentCanvasFindNoResults => 'Žádné výsledky';

  @override
  String get documentCanvasFindPrevious => 'Předchozí shoda';

  @override
  String get documentCanvasFindNext => 'Další shoda';

  @override
  String get documentCanvasMinimap => 'Minimapa';

  @override
  String get documentCanvasMinimapShow => 'Zobrazit minimapu';

  @override
  String get documentCanvasMinimapHide => 'Skrýt minimapu';

  @override
  String get documentCanvasExitZenMode => 'Ukončit zen režim';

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
  String get documentRoleOwner => 'Vlastník';

  @override
  String get documentRoleEditor => 'Editor';

  @override
  String get documentRoleViewer => 'Čtenář';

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
      'Tento dokument se během vaší úpravy změnil jinde. Vyberte, kterou verzi chcete ponechat.';

  @override
  String get documentConflictKeepMine => 'Ponechat moji verzi';

  @override
  String get documentConflictLoadLatest => 'Načíst nejnovější verzi';

  @override
  String get documentSaveFailed => 'Neuloženo';

  @override
  String documentBlockHeading(int level) {
    return 'Nadpis $level';
  }

  @override
  String get documentBlockCallout => 'Zvýraznění';

  @override
  String get documentImagesFileType => 'Obrázky';

  @override
  String get documentIconFileText => 'Dokument';

  @override
  String get documentIconWorkflow => 'Postup';

  @override
  String get documentIconRocket => 'Spuštění';

  @override
  String get documentIconLayers => 'Architektura';

  @override
  String get documentIconCode => 'Kód';

  @override
  String get documentIconTerminal => 'Terminál';

  @override
  String get documentIconCpu => 'Výpočet';

  @override
  String get documentIconNetwork => 'Síť';

  @override
  String get documentIconBug => 'Chyba';

  @override
  String get documentIconShield => 'Bezpečnost';

  @override
  String get documentIconKeyRound => 'Klíče';

  @override
  String get documentIconCompass => 'Plán';

  @override
  String get documentIconBookMarked => 'Příručka';

  @override
  String get documentIconNotebookText => 'Poznámky';

  @override
  String get documentIconLightbulb => 'Nápad';

  @override
  String get documentIconSparkles => 'AI';

  @override
  String get documentIconBot => 'Agent';

  @override
  String get documentIconTarget => 'Cíl';

  @override
  String get documentIconFlag => 'Milník';

  @override
  String get documentIconFlame => 'Populární';

  @override
  String get documentIconTrophy => 'Úspěch';

  @override
  String get documentIconUsers => 'Tým';

  @override
  String get documentIconFolder => 'Složka';

  @override
  String get documentIconGlobe => 'Veřejné';

  @override
  String get triggerEventReviewBecameStale => 'Recenze zastarala';

  @override
  String get triggerReviewBecameStaleHelp =>
      'Nové commity zneplatnily aktivní recenzi PR.';

  @override
  String get reviewSeverityCritical => 'Kritická';

  @override
  String get reviewSeverityMajor => 'Závažná';

  @override
  String get reviewSeverityMinor => 'Menší';

  @override
  String get reviewSeverityTrivial => 'Triviální';

  @override
  String get reviewSeverityInfo => 'Informace';

  @override
  String get reviewVerdictShip => 'Schválit';

  @override
  String get reviewVerdictHold => 'Pozdržet';

  @override
  String get reviewVerdictBlock => 'Blokovat';

  @override
  String get reviewSuggestedChange => 'Navržená změna';

  @override
  String get reviewFilters => 'Filtry';

  @override
  String get reviewClearFilters => 'Vymazat';

  @override
  String get reviewFindingReply => 'Odpovědět';

  @override
  String get settingsLabs => 'Labs';

  @override
  String get settingsLabsDescription =>
      'Funkce, které si můžete vyzkoušet dřív, než budou hotové. U každé je uvedeno, co se stane s vaší prací, když je vypnutá.';

  @override
  String get settingsLabsEmptyTitle => 'Teď není co zkoušet';

  @override
  String get settingsLabsEmptyDescription =>
      'Funkce, která se ještě testuje, se tady objeví se svým vlastním přepínačem. Vše v této verzi je už pro všechny zapnuté.';

  @override
  String get settingsLabsStageAlpha => 'Alfa';

  @override
  String get settingsLabsStageBeta => 'Beta';

  @override
  String get settingsMaintenance => 'Údržba';

  @override
  String get settingsMaintenanceDescription =>
      'Diagnostika a soukromí, zálohy a sestavení, na kterém tento server běží.';

  @override
  String settingsChangedCount(int count) {
    return '$count změněno';
  }

  @override
  String get settingsRestoreDeviceDefaults =>
      'Obnovit výchozí nastavení zařízení';

  @override
  String get settingsRestoreDeviceDefaultsTitle =>
      'Obnovit výchozí nastavení zařízení?';

  @override
  String get settingsRestoreDeviceDefaultsConfirm => 'Obnovit výchozí';

  @override
  String get settingsRestoreDeviceDefaultsNothing =>
      'Všechna nastavení tady už mají výchozí hodnotu.';

  @override
  String get settingsDiagnosticsRestoreMessage =>
      'Sandboxing se znovu zapne s automaticky zvoleným backendem, počítač zůstane vzhůru, dokud běží agenti, a logování se vypne. Hlášení pádů a sdílení rozdílů zůstanou tak, jak jste je nastavili. Mění se jen toto zařízení.';

  @override
  String get desktopRestoreDefaultsMessage =>
      'Ikona v systémové liště se znovu zobrazí, zavření okna nechá aplikaci běžet a spuštění při přihlášení otevře okno. Nemění se, zda se aplikace při přihlášení spouští. Mění se jen toto zařízení.';

  @override
  String get settingsDesktopAppOnly => 'Dostupné v desktopové aplikaci.';

  @override
  String get settingsAudioOutputNeedsLibmpv =>
      'Nainstalujte na tento počítač libmpv a restartujte aplikaci, abyste mohli vybrat, kam se bude přehrávat zvuk.';

  @override
  String get settingsUpdatesComeWithSite =>
      'Prohlížeč běží ve verzi, kterou nabízí tento web, takže se aktualizace doručí, až se aktualizuje web.';

  @override
  String get newsfeedContentBlockingDesktopOnly =>
      'Blokování obsahu funguje ve vestavěné čtečce desktopové aplikace.';

  @override
  String get newsfeedReaderUnavailableHere =>
      'Vestavěná čtečka zde není dostupná. Články se otevírají ve vašem prohlížeči.';

  @override
  String get newsfeedFilterListsNeedBlocking =>
      'Zapněte blokování reklam a sledovačů, abyste mohli používat seznamy filtrů.';

  @override
  String get newsfeedTrustedSitesNeedBlocking =>
      'Zapněte blokování reklam a sledovačů, abyste mohli vybrat důvěryhodné weby.';

  @override
  String get notificationsOffSoundReason =>
      'Zapněte oznámení, abyste mohli vybrat zvuk.';

  @override
  String get notificationsOffScheduleReason =>
      'Zapněte oznámení, abyste mohli nastavit, kdy se budou doručovat.';

  @override
  String get notificationsOffEventsReason =>
      'Zapněte oznámení, abyste mohli vybrat, které události vás upozorní.';

  @override
  String notificationsMutedReposOfTotal(int muted, int total) {
    return '$muted z $total ztlumeno';
  }

  @override
  String get notificationsQuietHoursWindow => 'Hodiny';

  @override
  String get notificationsQuietHoursWindowHint =>
      'Začátek a konec ve 24hodinovém formátu.';

  @override
  String get settingsMembersInviteAdminOnly =>
      'Členy může pozvat jen správce pracovního prostoru.';

  @override
  String get accountPoolNeedsSecondAccount =>
      'Pro nastavení střídání přidejte druhý účet.';

  @override
  String get settingsSandboxBackendNeedsSandboxing =>
      'Zapněte sandboxing, abyste mohli vybrat backend.';

  @override
  String get settingsPreviewSampleHeading => 'Pull request připraven k revizi';

  @override
  String get settingsPreviewSampleBody =>
      'Dva agenti dokončili své změny a všechny kontroly prošly.';

  @override
  String get settingsPreviewSampleCaption => 'Čeká se na jednoho recenzenta';

  @override
  String get settingsSearchHint => 'Hledat v nastavení';

  @override
  String settingsSearchNoResults(String query) {
    return 'Žádné nastavení neodpovídá „$query“.';
  }

  @override
  String get settingsSearchClear => 'Vymazat hledání';

  @override
  String get scmMenuPull => 'Pull';

  @override
  String get scmMenuPush => 'Push';

  @override
  String get scmMenuFetch => 'Fetch';

  @override
  String get scmMenuCommitStaged => 'Commitnout zařazené';

  @override
  String get scmMenuCommitAll => 'Commitnout vše';

  @override
  String get scmMenuUndoLastCommit => 'Vrátit poslední commit';

  @override
  String get scmMenuAmend => 'Amend';

  @override
  String get scmMenuAmendStaged => 'Amend se zařazenými změnami';

  @override
  String get scmMenuAmendAll => 'Amend se všemi změnami';

  @override
  String get scmMenuCopyPatch => 'Kopírovat jako patch';

  @override
  String get scmMenuPullPush => 'Pull, push';

  @override
  String get scmMenuSync => 'Synchronizovat';

  @override
  String get scmMenuPullRebase => 'Pull (rebase)';

  @override
  String get scmMenuFetchPrune => 'Fetch (prune)';

  @override
  String get scmMenuBranch => 'Větev';

  @override
  String get scmMenuMerge => 'Mergovat…';

  @override
  String get scmMenuRebase => 'Rebase…';

  @override
  String get scmMenuCreate => 'Vytvořit…';

  @override
  String get scmMenuRename => 'Přejmenovat…';

  @override
  String get scmMenuDelete => 'Smazat…';

  @override
  String get scmMenuDeleteRemote => 'Smazat na vzdáleném úložišti…';

  @override
  String get scmMenuStash => 'Stash';

  @override
  String get scmMenuStashUntracked => 'Stash (včetně nesledovaných)';

  @override
  String get scmMenuStashStaged => 'Stash zařazených';

  @override
  String get scmMenuStashApplyLatest => 'Použít poslední';

  @override
  String get scmMenuStashApply => 'Použít…';

  @override
  String get scmMenuStashPopLatest => 'Vyjmout poslední';

  @override
  String get scmMenuStashPop => 'Vyjmout…';

  @override
  String get scmMenuStashDrop => 'Zahodit…';

  @override
  String get scmMenuStashDropAll => 'Zahodit vše…';

  @override
  String get scmPickMergeBranch => 'Vyberte větev k mergování';

  @override
  String get scmPickRebaseBranch => 'Vyberte větev, na kterou se má rebasovat';

  @override
  String get scmRenameBranchTitle => 'Přejmenovat větev';

  @override
  String get scmPickDeleteBranch => 'Vyberte větev ke smazání';

  @override
  String get scmPickDeleteRemoteBranch => 'Vyberte vzdálenou větev ke smazání';

  @override
  String get scmCreateTagTitle => 'Vytvořit štítek';

  @override
  String get scmTagName => 'Název štítku';

  @override
  String get scmTagMessage => 'Zpráva (volitelné)';

  @override
  String get scmPickDeleteTag => 'Vyberte štítek ke smazání';

  @override
  String get scmPickDeleteRemoteTag =>
      'Vyberte štítek ke smazání na vzdáleném úložišti';

  @override
  String get scmPickStashApply => 'Vyberte stash k použití';

  @override
  String get scmPickStashPop => 'Vyberte stash k vyjmutí';

  @override
  String get scmPickStashDrop => 'Vyberte stash k zahození';

  @override
  String get scmNoStashes => 'Žádné stashe';

  @override
  String get scmNothingToPick => 'Není z čeho vybírat';

  @override
  String get scmDeleteUnmergedTitle => 'Smazat nezmergovanou větev?';

  @override
  String scmDeleteUnmergedBody(String branch) {
    return '⁨$branch⁩ obsahuje commity, které nejsou v žádné jiné větvi. Smazáním o ně přijdete.';
  }

  @override
  String get scmDeleteRemoteBranchTitle =>
      'Smazat větev na vzdáleném úložišti?';

  @override
  String scmDeleteRemoteBranchBody(String branch) {
    return '⁨$branch⁩ bude pro všechny odstraněna z vzdáleného úložiště.';
  }

  @override
  String get scmDeleteRemoteTagTitle => 'Smazat štítek na vzdáleném úložišti?';

  @override
  String scmDeleteRemoteTagBody(String tag) {
    return '⁨$tag⁩ bude pro všechny odstraněn z vzdáleného úložiště.';
  }

  @override
  String get scmDropStashTitle => 'Zahodit stash?';

  @override
  String get scmDropStashBody => 'Změny v tomto stashi budou ztraceny.';

  @override
  String get scmDropAllStashesTitle => 'Zahodit všechny stashe?';

  @override
  String get scmDropAllStashesBody =>
      'Změny ve všech stashích tohoto checkoutu budou ztraceny.';

  @override
  String get scmDrop => 'Zahodit';

  @override
  String get scmPulled => 'Staženo';

  @override
  String get scmUpToDate => 'Už je aktuální';

  @override
  String get scmPullFailed => 'Pull selhal';

  @override
  String get scmFetched => 'Fetch dokončen';

  @override
  String get scmCommitUndone => 'Poslední commit vrácen';

  @override
  String scmMerged(String ref) {
    return 'Zmergováno ⁨$ref⁩';
  }

  @override
  String scmRebased(String ref) {
    return 'Rebasováno na ⁨$ref⁩';
  }

  @override
  String scmBranchRenamed(String branch) {
    return 'Přejmenováno na ⁨$branch⁩';
  }

  @override
  String scmBranchDeleted(String branch) {
    return 'Smazáno ⁨$branch⁩';
  }

  @override
  String scmRemoteBranchDeleted(String branch) {
    return 'Smazáno ⁨$branch⁩ na vzdáleném úložišti';
  }

  @override
  String scmTagCreated(String tag) {
    return 'Vytvořen štítek ⁨$tag⁩';
  }

  @override
  String scmTagDeleted(String tag) {
    return 'Smazán štítek ⁨$tag⁩';
  }

  @override
  String scmRemoteTagDeleted(String tag) {
    return 'Smazán štítek ⁨$tag⁩ na vzdáleném úložišti';
  }

  @override
  String get scmStashed => 'Odloženo do stashe';

  @override
  String get scmStashApplied => 'Stash použit';

  @override
  String get scmStashDropped => 'Stash zahozen';

  @override
  String get scmStashesDropped => 'Všechny stashe zahozeny';

  @override
  String get scmStashConflict =>
      'Použito s konflikty. Vyřešte je v souborech. Stash byl ponechán.';

  @override
  String get scmCommitMessageNeeded => 'Nejdřív zadejte zprávu commitu';

  @override
  String get scmNoPatch => 'Žádné změny ke kopírování';

  @override
  String get scmActionFailed => 'Git to nedokázal provést';

  @override
  String get scmRefusalNoWorktree => 'Tento prostor nemá checkout repozitáře';

  @override
  String get scmRefusalDetached => 'Nejdřív přepněte na větev';

  @override
  String get scmRefusalInvalidName => 'Tento název není platný';

  @override
  String get scmRefusalUnknownRef => 'Už neexistuje';

  @override
  String get scmRefusalExists => 'Tento název je už obsazen';

  @override
  String get scmRefusalDirty => 'Nejdřív commitněte nebo zahoďte změny';

  @override
  String get scmRefusalConflict =>
      'Vedlo by to ke konfliktu, takže nic nebylo změněno';

  @override
  String get scmRefusalNothingToUndo =>
      'Není žádný dřívější commit, ke kterému by se dalo vrátit';

  @override
  String get scmRefusalCurrentBranch => 'Nejdřív přepněte na jinou větev';

  @override
  String get scmRefusalNotMerged => 'Větev obsahuje nezmergované commity';

  @override
  String get scmRefusalDefaultBranch => 'Výchozí větev tady nelze smazat';

  @override
  String get scmRefusalStackLayer => 'Tato větev je součástí stacku';

  @override
  String get scmRefusalNothingToStash => 'Žádné změny k odložení';

  @override
  String get scmRefusalSharedStash =>
      'Stashe nejsou v tomto checkoutu dostupné';

  @override
  String get scmRefusalTooLarge => 'Změny jsou příliš velké na zkopírování';
}
