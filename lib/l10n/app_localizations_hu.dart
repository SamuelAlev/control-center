// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hungarian (`hu`).
class AppLocalizationsHu extends AppLocalizations {
  AppLocalizationsHu([String locale = 'hu']) : super(locale);

  @override
  String steeringForceSendFailed(String error) {
    return 'Most nem sikerült elküldeni: $error';
  }

  @override
  String get questionAnswerNotDelivered =>
      'A válaszod nem lett kézbesítve. Lehet, hogy már megválaszolták, vagy az ügynök már nem vár.';

  @override
  String get succeeded => 'Sikeres';

  @override
  String agentRunRetryLabel(int number, String time) {
    return 'Újrapróbálás #$number · $time';
  }

  @override
  String agentRunStarting(String time) {
    return 'Indítás · $time';
  }

  @override
  String get agentActivityFollowingLive => 'Élő tevékenység követése';

  @override
  String get agentActivityJumpToLatest => 'Ugrás a legújabbra';

  @override
  String get agentActivityLoadFailed =>
      'Nem sikerült betölteni ennek a futtatásnak a tevékenységét';

  @override
  String get agentActivityNotRecorded =>
      'Ehhez a futtatáshoz nem került rögzítésre tevékenység';

  @override
  String get agentActivityNotRecordedHint =>
      'A tevékenység rögzítése előtt befejezett futtatásoknak nincs idővonaluk.';

  @override
  String get agentActivityRunUnavailable => 'Ez a futtatás már nem érhető el';

  @override
  String agentActivitySubagentOf(String agent) {
    return '$agent alügynöke';
  }

  @override
  String get agentActivityUnsupported =>
      'A tevékenység rögzítése nem érhető el a csatlakoztatott szerveren';

  @override
  String get agentActivityUnsupportedHint =>
      'Indítsa újra az alkalmazást, hogy felvegye a legújabb szerverbuildet.';

  @override
  String get agentActivityUnsupportedHintRemote =>
      'Frissítse a csatlakoztatott szervert, és indítsa újra a cc_server folyamatát.';

  @override
  String get agentActivityWaiting => 'Várakozás a tevékenységre…';

  @override
  String get created => 'Létrehozva';

  @override
  String dictationStart(String shortcut) {
    return 'Diktálás indítása ($shortcut)';
  }

  @override
  String dictationStop(String shortcut) {
    return 'Diktálás leállítása ($shortcut)';
  }

  @override
  String dictationHoldToTalkTooltip(String shortcut) {
    return 'Nyomva tartva beszélhet ($shortcut)';
  }

  @override
  String get dictationReleaseToStop => 'Engedje el a leállításhoz';

  @override
  String get dictationFinalizing => 'Befejezés…';

  @override
  String get dictationListening => 'Figyelés…';

  @override
  String get dictationUnavailable =>
      'A diktáláshoz hangmodell kell a szervergépen. Állítson be egyet a hangbeállításokban.';

  @override
  String get dictationFailedToStart => 'Nem sikerült elindítani a diktálást';

  @override
  String get dictationHoldToTalkTitle => 'Nyomva tartva beszélhet';

  @override
  String get dictationHoldToTalkDescription =>
      'Tartsa lenyomva a mikrofon gombot vagy a gyorsbillentyűt a diktáláshoz, és engedje el a leállításhoz. Ha ki van kapcsolva, egyszer nyomja meg az indításhoz, majd újra a leállításhoz.';

  @override
  String get focusConversation => 'Fókusz a beszélgetésre';

  @override
  String get ideAgentActivity => 'Ügynöktevékenység';

  @override
  String get keybindingPushToTalk => 'Nyomva beszélhet';

  @override
  String get agentPermissions => 'Ügynökjogosultságok';

  @override
  String get agentPermissionsSettingsDescription =>
      'Határozza meg, mit tehetnek az ügynökök maguktól, miről kell előbb kérdezniük, és mit soha — munkaterületenként vagy térenként.';

  @override
  String get agentPermissionsMatrixDescription =>
      'Állítson be döntést minden hatásfajtához. A szabályok kaszkádolnak: a tér felülírja a munkaterületet, a munkaterület a módkészletet. A legspecifikusabb szabály érvényesül.';

  @override
  String get guardrailLoading => 'Szabályok betöltése…';

  @override
  String get guardrailRulesLoadFailed =>
      'Nem sikerült betölteni a jogosultsági szabályokat.';

  @override
  String get guardrailScopeWorkspace => 'Munkaterület';

  @override
  String get guardrailScopeSpace => 'Tér';

  @override
  String get guardrailSelectSpace => 'Tér kiválasztása';

  @override
  String get guardrailNoSpaces =>
      'Még nincsenek terek ebben a munkaterületben.';

  @override
  String get guardrailClassFileDelete => 'Fájl törlése';

  @override
  String get guardrailClassFileWriteOutsideWorktree =>
      'Írás a worktree-n kívül';

  @override
  String get guardrailClassGitCommit => 'Commit létrehozása';

  @override
  String get guardrailClassGitPush => 'Küldés távoli tárolóra';

  @override
  String get guardrailClassPrCreate => 'Pull request megnyitása';

  @override
  String get guardrailClassPrPublish =>
      'Pull request frissítése vagy egyesítése';

  @override
  String get guardrailClassVendorSyncWrite => 'Írás külső követőbe';

  @override
  String get guardrailClassNetworkEgress => 'Hálózati hozzáférés';

  @override
  String get guardrailClassSecretAccess => 'Titok olvasása';

  @override
  String get guardrailClassPackageInstall => 'Csomag telepítése';

  @override
  String get guardrailClassProcessSpawn => 'Folyamat futtatása';

  @override
  String get guardrailClassWorkspaceMutation =>
      'Munkaterület szerkezetének módosítása';

  @override
  String get guardrailClassEnclosureControl =>
      'Elszigetelt környezet (állomás) irányítása';

  @override
  String get navRigs => 'Állomások';

  @override
  String get rigsUnsupportedServer =>
      'Ez a kiszolgáló nem tud rig-felületeket üzemeltetni. Ellenőrizze a használni kívánt gépre vonatkozó gazdagépkövetelményeket.';

  @override
  String get rigSurfaceComputer => 'Számítógép';

  @override
  String get rigSurfaceBrowser => 'Böngésző';

  @override
  String get rigSurfaceAndroid => 'Android';

  @override
  String get rigSurfaceIosSimulator => 'iOS-szimulátor';

  @override
  String get rigSurfaceAppWindow => 'Alkalmazásablak';

  @override
  String rigSurfaceBrowserEngine(String engine) {
    return '$engine';
  }

  @override
  String rigBrowserEngineHint(String engine) {
    return 'Eldobható $engine, elszigetelve a gépétől. Nyisson egy másik motort, hogy ugyanazt az oldalt egymás mellett hasonlítsa össze.';
  }

  @override
  String get rigPhaseReady => 'Kész';

  @override
  String get rigPhaseStarting => 'Indítás';

  @override
  String get rigPhaseParked => 'Parkolva';

  @override
  String get rigPhaseClosing => 'Leállítás';

  @override
  String get rigPhaseClosed => 'Leállítva';

  @override
  String get rigPhaseFailed => 'Sikertelen';

  @override
  String get rigPhaseUnknown => 'Ismeretlen';

  @override
  String get rigNotAccelerated => 'Emulált';

  @override
  String get rigAudioListen => 'Gép hangjának hallgatása';

  @override
  String get rigAudioMute => 'Gép némítása';

  @override
  String get rigYouHaveControl => 'Ön irányít';

  @override
  String get rigBackendAvailable => 'Elérhető';

  @override
  String get rigBackendUnavailable => 'Nem elérhető';

  @override
  String get rigEgressNotEnforced =>
      'A hálózat ezen a háttéren nincs elszigetelve — a saját kapcsolódását kezeli.';

  @override
  String get rigStartMachine => 'Gép indítása';

  @override
  String get rigStartHint =>
      'Eldobható VM-et indít, amelyet Ön és az ügynökei megosztanak ehhez a beszélgetéshez. Bezáráskor megsemmisül, és semmi benne nem érinti a számítógépét.';

  @override
  String get rigStartAndroidHint =>
      'Csatlakozik egy, a szerveren már futó Android-emulátorhoz. A hálózati hozzáférés nincs elkülönítve.';

  @override
  String get rigStartIosHint =>
      'Létrehoz egy ideiglenes iOS-szimulátort egy macOS-kiszolgálón. A tesztkörnyezet bezárásakor törlődik; a hálózati hozzáférés nincs elkülönítve.';

  @override
  String get rigTechnicalDetails => 'Műszaki részletek';

  @override
  String get rigStopMachine => 'Gép leállítása';

  @override
  String get rigHomeButton => 'Kezdőképernyő';

  @override
  String get rigRotateClockwise => 'Forgatás óramutató szerint';

  @override
  String get rigRotateCounterclockwise => 'Forgatás óramutatóval ellentétesen';

  @override
  String get rigTakeScreenshot => 'Képernyőkép készítése';

  @override
  String get rigScreenshotSaved => 'Képernyőkép mentve';

  @override
  String rigScreenshotSaveFailed(String error) {
    return 'A képernyőképet nem sikerült menteni: $error';
  }

  @override
  String get rigSurfaceUnavailable =>
      'Ez a szerver nem tud ilyen gépet futtatni.';

  @override
  String get rigTabNeedsConversation =>
      'Először nyisson beszélgetést — a gép egyhez tartozik, így Ön és az ügynökei ugyanazt a képernyőt látják.';

  @override
  String get ideMenuSectionTools => 'Eszközök';

  @override
  String get ideMenuSectionMachines => 'Gépek';

  @override
  String get ideMenuSectionReopen => 'Újranyitás';

  @override
  String get ideMenuSearchHint => 'Keresés';

  @override
  String get ideMenuNoMatches => 'Nincs találat';

  @override
  String get rigMenuComputer => 'Számítógép';

  @override
  String get rigMenuBrowser => 'Böngésző';

  @override
  String get rigMenuAndroid => 'Android';

  @override
  String get rigMenuIosSimulator => 'iOS-szimulátor';

  @override
  String rigLabelNumbered(String label, String suffix) {
    return '$label $suffix';
  }

  @override
  String ideCloseKeepTitle(String name) {
    return 'Bezárja: $name?';
  }

  @override
  String get ideCloseKeepBodyMachine =>
      'A gép a háttérben tovább fut — bármikor újranyithatja az oldalsávból. Állítsa le, ha most szeretné felszabadítani a memóriáját.';

  @override
  String get ideCloseKeepBodyShell =>
      'A parancs a háttérben tovább fut — a shellt bármikor újranyithatja az oldalsávból. Fejezze be, ha most szeretné leállítani, amit csinál.';

  @override
  String get ideCloseKeepBodyAgent =>
      'Az ügynök a háttérben tovább dolgozik — a beszélgetést bármikor újranyithatja az oldalsávból. Állítsa le, ha most szeretné befejezni a futtatást.';

  @override
  String get ideCloseKeepRunning => 'Futtatás folytatása';

  @override
  String get ideCloseShutDownMachine => 'Leállítás';

  @override
  String get ideCloseEndShell => 'Shell befejezése';

  @override
  String get ideCloseStopAgent => 'Ügynök leállítása';

  @override
  String get rigsSettingsSubtitle =>
      'Mit tud ez a szerver indítani, milyen alapképekre van szüksége, és mely gépek futnak most';

  @override
  String get rigsCapabilitiesTitle => 'Ez a szerver';

  @override
  String get rigInstallIosAutomation => 'Az iOS-automatizálási híd telepítése';

  @override
  String get rigInstallingIosAutomation =>
      'Az iOS-automatizálási híd telepítése folyamatban…';

  @override
  String get rigIosAutomationInstalled => 'Az iOS-automatizálási híd telepítve';

  @override
  String get rigsImagesTitle => 'Alapképek';

  @override
  String get rigsImagesHint =>
      'Minden állomás ezekből az írásvédett képekből indul. Minden munkamenet egy eldobható overlayre ír, így egy állomás soha nem változtathatja meg, amiből a következő indul.';

  @override
  String get rigsRunningTitle => 'Most fut';

  @override
  String get rigsNoneRunning => 'Nincs futó gép.';

  @override
  String get rigsCustomImagesTitle => 'Egyéni képek (ez a munkaterület)';

  @override
  String get rigsCustomImagesHint =>
      'Irányítsa a Terminál (VM) vagy Böngésző (VM) felületet a saját képére — bővítse az alapértelmezetteket a projekt eszközeivel, vagy használjon bármely kompatibilis képet egy registryből. Az új gépek ezt használják; a futók megtartják a sajátjukat. Az állomások útmutatója leírja, mit kell egy képnek nyújtania.';

  @override
  String get rigsCustomTerminalImageLabel => 'Terminál (VM) kép';

  @override
  String get rigsCustomBrowserImageLabel => 'Böngésző (VM) kép';

  @override
  String get rigsCustomImagePlaceholder =>
      'pl. ghcr.io/acme/dev-shell:1.2 — hagyja üresen az alapértelmezetthez';

  @override
  String get rigsCustomImageInvalid =>
      'Adjon meg egy registryhivatkozást, pl. repo/name:tag. Helyi útvonalak és archívumok nem engedélyezettek.';

  @override
  String get rigsCustomImageSaved =>
      'Mentve. Az új gépek ebből a képből indulnak; a futók megtartják a sajátjukat.';

  @override
  String get rigsEgressTitle => 'Böngésző kimenő forgalom (ez a munkaterület)';

  @override
  String get rigsEgressHint =>
      'További hosztok, amelyeket az elszigetelt böngésző elérhet — soronként egy: pontos hoszt (api.example.com) vagy helyettesítő a aldomainekhez (*.example.com). A termékoldal mindkét esetben engedélyezett marad. Az új gépek megkapják a listát; a futók megtartják, amivel indultak.';

  @override
  String rigsEgressInvalid(String host) {
    return 'A(z) „$host” nem érvényes hosztbejegyzés.';
  }

  @override
  String get rigsEgressSaved =>
      'Mentve. Az új böngészőgépek beengedik ezeket a hosztokat; a futók megtartják a sajátjukat.';

  @override
  String get rigImageInstalled => 'Telepítve';

  @override
  String get rigImageNotDownloaded => 'Nincs letöltve';

  @override
  String get rigImageNotPublished => 'Nincs közzétéve';

  @override
  String get rigImageNotPublishedHint =>
      'Ehhez még nem tettek közzé képet, így nincs mit letölteni. Importáljon egy kompatibilis lemezképet az engedélyezéshez.';

  @override
  String get rigImageDownload => 'Letöltés';

  @override
  String get rigImageDownloading => 'Letöltés…';

  @override
  String get rigImageImport => 'Importálás';

  @override
  String get rigImageImportMessage =>
      'Útvonal egy qcow2 lemezképhez a szerver fájlrendszerén. A képtárba másolódik, így a fájl utána elmozdítható.';

  @override
  String get rigConnectingStream => 'Csatlakozás az állomáshoz';

  @override
  String get rigStreamNotAllowed => 'Nincs hozzáférése ehhez az állomáshoz.';

  @override
  String get rigStreamNotRunning => 'Ez az állomás már nem fut.';

  @override
  String get rigStreamNeedsFfmpeg =>
      'Az élő nézethez ffmpeg kell ezen a gépen. Telepítse az ffmpeg-et, és nyissa újra a lapot.';

  @override
  String get rigStreamNeedsScreenCapture =>
      'Az élő nézethez képernyőfelvétel szükséges. Engedélyezze a Control Center számára a Rendszerbeállításokban, majd nyissa meg újra a lapot.';

  @override
  String get rigStreamEnded => 'Az élő nézet véget ért.';

  @override
  String get rigStreamFailed => 'Az élő nézetet nem sikerült megnyitni.';

  @override
  String get rigStreamDisconnected => 'Nincs csatlakozva szerverhez.';

  @override
  String rigDropSendingOne(String name) {
    return '„$name” másolása a gépbe…';
  }

  @override
  String rigDropSendingMany(int count) {
    return '$count fájl másolása a gépbe…';
  }

  @override
  String get rigTerminalDropSending => 'Másolás a gépbe…';

  @override
  String get rigTerminalPasteImage => 'Beillesztett kép mentve a gépen';

  @override
  String get rigPortsTitle => 'Továbbított portok';

  @override
  String get rigPortsTooltip => 'A gépen belül nyitott portok';

  @override
  String get rigPortsEmpty =>
      'Még semmi sem figyel. Indítson egy szervert a terminálban — egy 3000-es porton futó fejlesztői szerver itt jelenik meg.';

  @override
  String get rigPortsAdd => 'Port hozzáadása';

  @override
  String get rigPortsAddHint => 'Továbbítandó vendégport (pl. 3000)';

  @override
  String get rigPortsAutoForward => 'Portok automatikus továbbítása';

  @override
  String get rigPortsCopyUrl => 'Helyi URL másolása';

  @override
  String rigPortsCopiedUrl(String url) {
    return 'Másolva: $url';
  }

  @override
  String get rigPortsStopForward => 'Továbbítás leállítása';

  @override
  String get rigPortsExposeLan => 'Megosztás a helyi hálózaton';

  @override
  String get rigPortsLanPrivate => 'Csak helyi';

  @override
  String get rigPortsLanShared => 'A hálózaton';

  @override
  String get rigPortsSetDomain => 'Böngésződomain beállítása (.test)';

  @override
  String get rigPortsDomainHint =>
      'Domain a Böngésző (VM) számára, pl. myapp.test — ott elérhető, a hoszton nem';

  @override
  String get rigPortsProcessUnknown => 'ismeretlen folyamat';

  @override
  String get rigPortsInactive => 'nem figyel';

  @override
  String get rigPortsTooltipHost => 'Nyitott portok ebben a terminálban';

  @override
  String get rigPortsEmptyHost =>
      'Ebben a terminálban még semmi sem figyel. Indíts egy szervert, és itt megjelenik.';

  @override
  String get rigPortsAddHintHost => 'Leképezendő port (pl. 5173)';

  @override
  String get rigPortsLocalPortHint => 'Helyi port (nem kötelező)';

  @override
  String rigPortsDestDesktop(int port) {
    return 'localhost:$port';
  }

  @override
  String rigPortsDestBrowser(int port) {
    return 'localhost:$port a böngészőben (VM)';
  }

  @override
  String get rigPortsDestBrowserUnreachable => 'böngésző (VM) nincs csatolva';

  @override
  String rigPortsDestAndroid(int port) {
    return 'localhost:$port Androidon';
  }

  @override
  String get rigPortsDestAndroidUnreachable => 'Android nincs csatolva';

  @override
  String rigImagesMissing(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# alapkép vár még letöltésre',
      one: '# alapkép vár még letöltésre',
    );
    return '$_temp0';
  }

  @override
  String get guardrailDecisionAllow => 'Engedélyezés';

  @override
  String get guardrailDecisionPrompt => 'Előbb kérdezzen';

  @override
  String get guardrailDecisionDeny => 'Tiltás';

  @override
  String get guardrailSourceThisScope => 'Ez a hatókör';

  @override
  String get guardrailSourceDefault => 'Beépített alapértelmezett';

  @override
  String get guardrailSourcePreset => 'Módkészlet';

  @override
  String get guardrailSourceInherited => 'Örökölt';

  @override
  String get guardrailClearToInherited => 'Törlés örököltre';

  @override
  String get guardrailWhatIf => 'Mi lenne, ha?';

  @override
  String get guardrailWhatIfDescription =>
      'Nézze meg, hogyan oldanák meg a jelenlegi szabályok egy műveletet, ugyanazzal a logikával, amit az ügynökök használnak.';

  @override
  String get guardrailProbeActionLabel => 'Művelet';

  @override
  String get guardrailProbeCommandLabel => 'Parancs (nem kötelező)';

  @override
  String get guardrailProbeCommandHint => 'pl. git push origin main';

  @override
  String get guardrailProbeSpaceLabel => 'Tér (nem kötelező)';

  @override
  String get guardrailProbeNone => 'Nincs';

  @override
  String get guardrailProbeModeLabel => 'Mód';

  @override
  String get guardrailProbeResult => 'Eredmény';

  @override
  String get guardrailProbeSource => 'Forrás:';

  @override
  String get guardrailAdapterHarness => 'Beépített harness';

  @override
  String get guardrailAdapterClaudeCli => 'Claude CLI';

  @override
  String get obsStatCost => 'költség';

  @override
  String obsStatDelegatedCost(String amount) {
    return '+$amount delegált';
  }

  @override
  String get obsStatDuration => 'időtartam';

  @override
  String get obsStatTokens => 'tokenek';

  @override
  String get obsStatTools => 'eszközök';

  @override
  String get openAgentActivity => 'Tevékenység megnyitása';

  @override
  String get navCalendar => 'Naptár';

  @override
  String get serverConnection => 'Szerverkapcsolat';

  @override
  String get serverModeLocal => 'Futtatás ebben az alkalmazásban';

  @override
  String get serverModeLocalDescription =>
      'A Control Center saját szervert futtat ezen a gépen, és helyben birtokolja az adatait.';

  @override
  String get serverRemoteUrl => 'Szerver URL';

  @override
  String get serverRemoteDeviceId => 'Eszköz-ID';

  @override
  String get serverRemotePairingKey => 'Párosítási kulcs';

  @override
  String get serverRemotePairingKeyHint =>
      'Illessze be a távoli szerver párosítási kulcsát';

  @override
  String get serverSetupInviteCode => 'Meghívókód';

  @override
  String get serverSetupInviteCodeHint =>
      'Illesszen be egy egyszeri meghívókódot (hagyja üresen párosítási kulcshoz)';

  @override
  String get serverDiscoveryTooltip => 'Szerverek keresése a hálózaton';

  @override
  String get serverDiscoveryTitle => 'Szerverek a hálózaton';

  @override
  String get serverDiscoverySearching => 'Szerverek keresése…';

  @override
  String get serverDiscoveryEmpty =>
      'Nem található szerver. Ellenőrizze, hogy a szerver fut, és hogy ez az eszköz eléri, majd keressen újra.';

  @override
  String get serverDiscoveryRefresh => 'Keresés újra';

  @override
  String get serverListActive => 'Aktív';

  @override
  String get serverListSwitch => 'Váltás';

  @override
  String get serverListAddTitle => 'Szerver hozzáadása';

  @override
  String get serverListRemoveActiveHint =>
      'Váltson másik szerverre, mielőtt eltávolítja ezt.';

  @override
  String get serverSwitchFailedTitle => 'Nem sikerült szervert váltani';

  @override
  String get serverListInsecureBadge => 'Nem biztonságos';

  @override
  String get connectionPathLocal => 'Helyi';

  @override
  String get connectionPathLan => 'LAN';

  @override
  String get connectionPathTailnet => 'Tailnet';

  @override
  String get shutdownTitle => 'Leállítás';

  @override
  String get shutdownSubtitle => 'A helyi szerver bezárása';

  @override
  String get shutdownServiceApprovals => 'Jóváhagyások';

  @override
  String get shutdownServiceBackgroundJobs => 'Háttérfeladatok';

  @override
  String get shutdownServiceScheduler => 'Feladatütemező';

  @override
  String get shutdownServiceCalendar => 'Naptár szinkronizálás';

  @override
  String get shutdownServiceWeather => 'Időjárás';

  @override
  String get shutdownServiceSoundscape => 'Hangtáj';

  @override
  String get shutdownServiceMeetings => 'Megbeszélések';

  @override
  String get shutdownServiceVoiceModels => 'Hangmodellek';

  @override
  String get shutdownServiceNetworking => 'Hálózat';

  @override
  String get shutdownServicePresence => 'Jelenlét';

  @override
  String get shutdownServiceDataSync => 'Adatszinkronizálás';

  @override
  String get shutdownServiceDeviceRelay => 'Eszközrelé';

  @override
  String get shutdownServiceMcpConnections => 'MCP-kapcsolatok';

  @override
  String get shutdownServiceCodeEditors => 'Kódszerkesztők';

  @override
  String get serverSharingTitle => 'Szerver megosztása';

  @override
  String get serverSharingDescription =>
      'Tegye ezt a szervert elérhetővé a többi eszközéről. Semmi sem kerül nyilvánosságra, hacsak alább nem kapcsol be egy alagutat. A párosítási meghívók automatikusan beágyazzák a szerver aktuális címeit — hozza létre őket a munkaterület beállításaiban.';

  @override
  String get serverSharingUnavailable =>
      'A megosztási vezérlők nem érhetők el ezen a szerveren.';

  @override
  String get serverSharingMdnsLabel => 'LAN-felderítés';

  @override
  String get serverSharingMdnsOn =>
      'Ez a szerver hirdeti magát a helyi hálózaton (mDNS)';

  @override
  String get serverSharingMdnsOff => 'Nem hirdet a helyi hálózaton (mDNS)';

  @override
  String get serverSharingTunnelLabel => 'Alagút';

  @override
  String get serverSharingTunnelHelper =>
      'Az alagút bekapcsolása internetről is elérhetővé teszi a szervert. A nyilvános kitettség opcionális, és alapból ki van kapcsolva.';

  @override
  String get serverSharingProviderOff => 'Ki';

  @override
  String get serverSharingProviderCloudflared => 'Cloudflared';

  @override
  String get serverSharingProviderNgrok => 'ngrok';

  @override
  String get serverSharingProviderTailscale => 'Tailscale';

  @override
  String get serverSharingPublicUrlLabel => 'Nyilvános URL';

  @override
  String get serverSharingTunnelStarting => 'Alagút indítása…';

  @override
  String serverSharingTunnelError(String error) {
    return 'Alagúthiba: $error';
  }

  @override
  String get serverSharingTunnelUpNoUrl =>
      'Az alagút üzemel. Érje el a beállított DNS-hostnéven.';

  @override
  String get serverSharingRelayLabel => 'Relé';

  @override
  String serverSharingRelayUsage(String amount) {
    return 'Relézve ebben a hónapban: $amount';
  }

  @override
  String serverSharingRelaySessions(int count) {
    return 'Aktív relémunkamenetek: $count';
  }

  @override
  String get serverSharingUpdateFailedTitle =>
      'Nem sikerült frissíteni a megosztást';

  @override
  String get pairNewClient => 'Új kliens párosítása';

  @override
  String get pairClientNameHint => 'Címkézze a klienst (pl. Munkalaptop)';

  @override
  String get pairClientTypeWeb => 'Webböngésző';

  @override
  String get pairClientTypeDesktop => 'Asztali alkalmazás';

  @override
  String get pairClientTypePhone => 'Telefon';

  @override
  String get pairAction => 'Párosítás';

  @override
  String get revoke => 'Visszavonás';

  @override
  String get pairCredentialsIntro =>
      'Csatlakoztassa az új klienst ezekkel az adatokkal, vagy nyissa meg benne a hivatkozást.';

  @override
  String get pairLinkLabel => 'Hivatkozás';

  @override
  String get pairScanQr =>
      'Olvassa be ezt a QR-kódot a telefon kamerájával a párosításhoz.';

  @override
  String get pairServerUnreachableTitle => 'Nem elérhető';

  @override
  String get pairServerUnreachable =>
      'Más eszközök nem érik el közvetlenül ezt a szervert, így egy új kliens nem tud csatlakozni. Állítsa be a szerver nyilvános URL-jét további kliensek párosításához.';

  @override
  String get serverSetupRunLocal => 'Futtatás ebben az alkalmazásban';

  @override
  String get serverSetupConnect => 'Csatlakozás';

  @override
  String get serverSetupInvalidUrl =>
      'Adjon meg érvényes ws:// vagy wss:// szerver-URL-t.';

  @override
  String get serverSetupCouldNotConnect => 'Nem sikerült csatlakozni';

  @override
  String get serverSetupErrorUnreachable =>
      'Nem értük el a szervert. Ellenőrizze, hogy fut, és hogy ez az eszköz eléri (ugyanaz a hálózat vagy relé).';

  @override
  String get serverSetupErrorIdentityMismatch =>
      'A szerver identitása nem egyezik az ezen az eszközön mentettel. Ha a szervert újratelepítették vagy visszaállították, távolítsa el a mentett szervert, és párosítson újra.';

  @override
  String get serverSetupErrorAuthRejected =>
      'A szerver elutasította ezt az eszközt. Ellenőrizze, hogy a párosítási kulcs és az eszköz-ID megegyezik azzal, amit a szerver kiadott.';

  @override
  String get serverSetupErrorInviteRejected =>
      'Ez a meghívókód érvénytelen vagy lejárt. Kérjen egy újat.';

  @override
  String get serverSetupErrorGeneric =>
      'Hiba történt a csatlakozás közben. Nyissa ki az alábbi technikai részleteket a további információért.';

  @override
  String get serverSetupErrorDetails => 'Technikai részletek';

  @override
  String get serverActivityTitle => 'Szervertevékenység';

  @override
  String get serverActivityStarting => 'Helyi szerver indítása…';

  @override
  String get serverActivityConnecting => 'Csatlakozás a szerverhez…';

  @override
  String get serverActivityStartFailed => 'A szervert nem sikerült elindítani';

  @override
  String get serverActivityDownloadFailed => 'A letöltés sikertelen';

  @override
  String get serverActivityStatusUnavailable =>
      'Nem sikerült lekérni a modell állapotát';

  @override
  String get serverActivityPreparingModel => 'Modell előkészítése…';

  @override
  String get serverActivityPortInUse =>
      'A szerver portja már használatban van. Állítsa le a másik folyamatot, vagy válasszon másik portot a szerveren.';

  @override
  String get serverActivityStartFailedHint =>
      'Ellenőrizze a technikai részleteket, majd próbálja újra a szerver beállításánál.';

  @override
  String calendarMoreEvents(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# további',
      one: '# további',
    );
    return '$_temp0';
  }

  @override
  String calendarAllDayEventCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# esemény',
      one: '# esemény',
    );
    return '$_temp0';
  }

  @override
  String get calendarCollapseAllDay => 'Egész napos események összecsukása';

  @override
  String get calendarExpandAllDay => 'Egész napos események kinyitása';

  @override
  String get calendarViewMonth => 'Hónap';

  @override
  String get calendarViewWeek => 'Hét';

  @override
  String get calendarViewAgenda => 'Napirend';

  @override
  String get calendarConnectGoogle => 'Google Calendar csatlakoztatása';

  @override
  String get calendarConnectDescription =>
      'Szinkronizálja a Google Calendar naptárát, hogy itt lássa az eseményeket, és riasztást kapjon a megbeszélések előtt.';

  @override
  String get calendarDisconnect => 'Leválasztás';

  @override
  String get calendarReconnect => 'Újracsatlakozás';

  @override
  String get calendarEmptyNoEvents => 'Nincs esemény ebben a tartományban';

  @override
  String get calendarJoinMeet => 'Csatlakozás a megbeszéléshez';

  @override
  String get calendarJoinAndRecord => 'Csatlakozás és felvétel';

  @override
  String get calendarRecordFailed => 'Nem sikerült elindítani a felvételt';

  @override
  String get calendarFromCalendar => 'Naptárból';

  @override
  String get calendarLinkedMeeting => 'Összekapcsolt megbeszélés';

  @override
  String get calendarToday => 'Ma';

  @override
  String get calendarAllDay => 'Egész nap';

  @override
  String calendarWeekNumber(int number) {
    return '$number. hét';
  }

  @override
  String get calendarPreviousPeriod => 'Előző';

  @override
  String get calendarNextPeriod => 'Következő';

  @override
  String calendarLastSynced(String time) {
    return 'Szinkronizálva $time';
  }

  @override
  String get calendarNeverSynced => 'Még nincs szinkronizálva';

  @override
  String get calendarSyncing => 'Szinkronizálás…';

  @override
  String get calendarViewDay => 'Nap';

  @override
  String get calendarShow => 'Megjelenítés';

  @override
  String get calendarHide => 'Elrejtés';

  @override
  String get calendarRsvpGoing => 'Elmegy?';

  @override
  String get calendarRsvpYes => 'Igen';

  @override
  String get calendarRsvpNo => 'Nem';

  @override
  String get calendarRsvpMaybe => 'Talán';

  @override
  String get calendarRsvpFailed => 'Nem sikerült frissíteni a válaszát';

  @override
  String get calendarNewEvent => 'Új esemény';

  @override
  String get calendarComposerTitleHint => 'Cím megadása';

  @override
  String get calendarComposerStarts => 'Kezdés';

  @override
  String get calendarComposerEnds => 'Befejezés';

  @override
  String get calendarComposerDate => 'Dátum';

  @override
  String get calendarComposerEndDate => 'Utolsó nap';

  @override
  String get calendarComposerGuestsHint => 'Vendégek hozzáadása e-mail-címmel';

  @override
  String get calendarComposerMeet => 'Google Meet-hivatkozás hozzáadása';

  @override
  String get calendarComposerLocationHint => 'Helyszín hozzáadása';

  @override
  String get calendarComposerDescriptionHint => 'Leírás hozzáadása';

  @override
  String get calendarComposerCalendar => 'Naptár';

  @override
  String get calendarComposerTitleRequired =>
      'Az esemény mentéséhez adjon meg címet';

  @override
  String get calendarComposerInvalidGuests =>
      'Az egyik vendég e-mail-címe érvénytelen';

  @override
  String get calendarComposerEndBeforeStart =>
      'Az eseménynek a kezdési időpontja után kell befejeződnie';

  @override
  String get calendarComposerSaveFailed =>
      'Az eseményt nem sikerült létrehozni. Próbálja újra.';

  @override
  String get calendarComposerGuestsNotified =>
      'A vendégek e-mailes meghívót kapnak a Google-tól.';

  @override
  String get calendarDeleteEvent => 'Esemény törlése';

  @override
  String calendarDeleteConfirmTitle(String title) {
    return 'Törli a(z) „$title” eseményt?';
  }

  @override
  String get calendarDeleteConfirmBody =>
      'Eltávolításra kerül a Google Calendar-ból.';

  @override
  String get calendarDeleteConfirmGuests =>
      'Eltávolításra kerül a Google Calendar-ból, és minden vendég értesítést kap a lemondásáról.';

  @override
  String get calendarDeleteConfirmInvite =>
      'Csak az Ön naptárából kerül eltávolításra. A szervező és a többi vendég megtartja.';

  @override
  String get calendarDeleteConfirmRecurring =>
      'Csak ez az előfordulás törlődik; a sorozat többi része megmarad.';

  @override
  String get calendarDeleteFailed =>
      'Az eseményt nem sikerült törölni. Próbálja újra.';

  @override
  String get calendarMoveFailed =>
      'Az eseményt nem sikerült áthelyezni. Visszakerült az eredeti helyére.';

  @override
  String get activityCreatedCalendarEvent => 'Naptáreseményt hozott létre';

  @override
  String get activityMovedCalendarEvent => 'Naptáreseményt helyezett át';

  @override
  String get activityDeletedCalendarEvent => 'Naptáreseményt törölt';

  @override
  String get calendarAddAccount => 'Naptárfiók hozzáadása';

  @override
  String get calendarSettingsTitle => 'Google Calendar';

  @override
  String get calendarSettingsDescription =>
      'Csatlakoztass Google-fiókot az események szinkronizálásához ebbe a munkaterületbe. Ezek a naptárak itt a tieid.';

  @override
  String get calendarSyncNow => 'Szinkronizálás most';

  @override
  String get calendarNoWorkspace =>
      'Válasszon munkaterületet a naptár megtekintéséhez';

  @override
  String get notificationMeetingStartsSoon => 'Hamarosan kezdődő megbeszélés';

  @override
  String get notifyMeetingStartsSoon =>
      'Amikor egy naptárbeli megbeszélés hamarosan kezdődik';

  @override
  String get notificationCalendarAuthExpiredTitle => 'Naptár leválasztva';

  @override
  String notificationCalendarAuthExpiredBody(String email) {
    return 'Csatlakoztassa újra a(z) $email fiókot a szinkronizálás folytatásához';
  }

  @override
  String get notificationCalendarAuthExpiredBodyNoEmail =>
      'Csatlakoztassa újra a naptárát a szinkronizálás folytatásához';

  @override
  String get notifyCalendarAuthExpired =>
      'Amikor egy naptárfiókot újra kell csatlakoztatni';

  @override
  String get notificationRigStatusChanged =>
      'Elszigetelt környezet frissítései';

  @override
  String get notifyRigStatusChanged =>
      'Amikor egy elszigetelt környezetet átvesznek, visszavesznek vagy meghibásodik';

  @override
  String get notificationRigTakenOver => 'Elszigetelt környezet átvéve';

  @override
  String get notificationRigTakenOverBody =>
      'Egy ember irányítja a gépet; az ügynök nézheti, de nem cselekedhet.';

  @override
  String get notificationRigReleased =>
      'Elszigetelt környezet irányítása feladva';

  @override
  String get notificationRigReleasedBody => 'Az ügynök visszakapta a gépet.';

  @override
  String get notificationRigReclaimed => 'Elszigetelt környezet visszavéve';

  @override
  String get notificationRigReclaimedBodyIdle =>
      'Tétlen volt, ezért a gépet leállították a memória felszabadításához.';

  @override
  String get notificationRigReclaimedBodyTtl =>
      'Elérte az időkorlátját, és leállították.';

  @override
  String get notificationRigFailed => 'Elszigetelt környezet meghibásodott';

  @override
  String get notificationRigFailedBody =>
      'A hipervizor alatta leállt. Nyissa újra a gépet a folytatáshoz.';

  @override
  String get calendarAlertLeadTime => 'Riasztás előideje';

  @override
  String get calendarAlertLeadTimeSubtitle =>
      'Mennyivel a megbeszélés előtt riasztjon';

  @override
  String calendarConnectedAs(String email) {
    return 'Csatlakoztatva mint $email';
  }

  @override
  String calendarAttendeesCount(int count) {
    return '$count résztvevő';
  }

  @override
  String get calendarEventLabel => 'Esemény';

  @override
  String get calendarRecurring => 'Ismétlődő esemény';

  @override
  String get calendarGoogleMeet => 'Google Meet';

  @override
  String get calendarOrganizer => 'Szervező';

  @override
  String get calendarYou => 'Ön';

  @override
  String get calendarShowFewer => 'Kevesebb megjelenítése';

  @override
  String get calendarRsvpAwaiting => 'Várakozik';

  @override
  String calendarParticipantsCount(int count) {
    return '$count résztvevő';
  }

  @override
  String calendarSeeAllParticipants(int count) {
    return 'Mind a $count résztvevő';
  }

  @override
  String calendarRsvpCountYes(int count) {
    return '$count igen';
  }

  @override
  String calendarRsvpCountNo(int count) {
    return '$count nem';
  }

  @override
  String calendarRsvpCountMaybe(int count) {
    return '$count talán';
  }

  @override
  String calendarRsvpCountAwaiting(int count) {
    return '$count várakozik';
  }

  @override
  String calendarLeadMinutesOption(int count) {
    return '$count perc';
  }

  @override
  String get openInEditorPrompt => 'Melyik szerkesztőben nyissa meg?';

  @override
  String openInIde(String editor) {
    return 'Megnyitás itt: $editor';
  }

  @override
  String failedToOpenInIde(String editor, String error) {
    return 'Nem sikerült megnyitni a(z) $editor szerkesztőt: $error';
  }

  @override
  String get profileSearchHint => 'Pull requestek keresése…';

  @override
  String get stopAgentRun => 'Futtatás leállítása';

  @override
  String get stopAgentRunConfirm =>
      'Leállítja ezt a futtatást? A folyamatban lévő munka elveszik.';

  @override
  String get inProgress => 'Folyamatban';

  @override
  String get drafts => 'Piszkozatok';

  @override
  String get sortOldest => 'Legrégebbi';

  @override
  String get sortLargest => 'Legnagyobb';

  @override
  String get prFilterTooltip => 'Szűrő';

  @override
  String prFilterActiveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# aktív szűrő',
      one: '# aktív szűrő',
    );
    return '$_temp0';
  }

  @override
  String get prFilterAddFilter => 'Szűrő hozzáadása…';

  @override
  String get prFilterFieldHint => 'Szűrés…';

  @override
  String get prFilterCategoryStatus => 'Állapot';

  @override
  String get prFilterCategoryAuthor => 'Szerző';

  @override
  String get prFilterCategoryReviewer => 'Átnézők';

  @override
  String get prFilterCategoryContent => 'Tartalom';

  @override
  String get prFilterCategoryRepoOwner => 'Tároló tulajdonosa';

  @override
  String get prFilterCategoryRepoName => 'Tároló neve';

  @override
  String get prFilterCategoryOpenedDate => 'Megnyitás dátuma';

  @override
  String get prFilterCategoryUpdatedDate => 'Frissítés dátuma';

  @override
  String get prFilterQuickToReview => 'Gyorsan átnézhető';

  @override
  String get prFilterClearAll => 'Szűrők törlése';

  @override
  String prFilterMatchCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# pull request',
      one: '# pull request',
    );
    return '$_temp0';
  }

  @override
  String prFilterHiddenOptions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# beállítás nem illeszkedik egy pull requestra sem',
      one: '# beállítás nem illeszkedik egy pull requestra sem',
    );
    return '$_temp0';
  }

  @override
  String get prFilterContentHint => 'A cím vagy a törzs tartalmazza…';

  @override
  String get prFilterNoOptions => 'Nincs illeszkedő beállítás';

  @override
  String get prFilterChipIs => 'egyenlő';

  @override
  String get prFilterChipIsAnyOf => 'bármelyike';

  @override
  String get prFilterChipContains => 'tartalmazza';

  @override
  String get prFilterChipSince => 'óta';

  @override
  String get prFilterAddFilterButton => 'Szűrő hozzáadása';

  @override
  String prFilterClearCategory(String category) {
    return '$category szűrő törlése';
  }

  @override
  String get prFilterCurrentUser => 'Jelenlegi felhasználó';

  @override
  String get prStatusDraft => 'Piszkozat';

  @override
  String get prStatusOpen => 'Nyitott';

  @override
  String get prStatusInReview => 'Átnézés alatt';

  @override
  String get prStatusChangesRequested => 'Módosítást kértek';

  @override
  String get prStatusApproved => 'Jóváhagyva';

  @override
  String get prStatusMerged => 'Összefésülve';

  @override
  String get prStatusClosed => 'Lezárva';

  @override
  String get prDateWindowDay => '1 napja';

  @override
  String get prDateWindowThreeDays => '3 napja';

  @override
  String get prDateWindowWeek => '1 hete';

  @override
  String get prDateWindowMonth => '1 hónapja';

  @override
  String get prDateWindowThreeMonths => '3 hónapja';

  @override
  String get prDateWindowSixMonths => '6 hónapja';

  @override
  String get prDateWindowYear => '1 éve';

  @override
  String get prDisplayOptions => 'Megjelenítési beállítások';

  @override
  String get prDisplayGrouping => 'Csoportosítás';

  @override
  String get prDisplayOrdering => 'Rendezés';

  @override
  String get prDisplayShowDrafts => 'Piszkozatok megjelenítése';

  @override
  String get prDisplayMergedWindow => 'Összefésülési ablak';

  @override
  String get prDisplayMergedWindowDay => 'Elmúlt nap';

  @override
  String get prDisplayMergedWindowWeek => 'Elmúlt hét';

  @override
  String get prDisplayMergedWindowMonth => 'Elmúlt hónap';

  @override
  String get prDisplayProperties => 'Megjelenített tulajdonságok';

  @override
  String get prGroupingRepository => 'Tároló';

  @override
  String get prGroupingAuthor => 'Szerző';

  @override
  String get prGroupingStatus => 'Állapot';

  @override
  String get prGroupingNone => 'Nincs csoportosítás';

  @override
  String get prPropertyRepository => 'Tároló';

  @override
  String get prPropertyId => 'ID';

  @override
  String get prPropertyBranch => 'Ág';

  @override
  String get prPropertyUpdated => 'Frissítve';

  @override
  String get prPropertyAuthor => 'Szerző';

  @override
  String get prPropertyChecks => 'Ellenőrzések';

  @override
  String get prPropertyDiff => 'Diff';

  @override
  String get prPropertyComments => 'Megjegyzések';

  @override
  String get keybindingOpenFilterMenu => 'Szűrőmenü megnyitása';

  @override
  String countSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# kijelölve',
      one: '# kijelölve',
    );
    return '$_temp0';
  }

  @override
  String get summary => 'Összefoglaló';

  @override
  String get kbMove => 'mozgatás';

  @override
  String get kbSearch => 'keresés';

  @override
  String get kbViewed => 'megtekintve';

  @override
  String get kbCollapse => 'összecsukás';

  @override
  String get appearance => 'Megjelenés';

  @override
  String get appearanceSettingsDescription => 'Téma, nyelv és tipográfia.';

  @override
  String get notificationsSettingsDescription =>
      'Válassza ki, mely ügynök- és munkaterület-eseményekről kapjon értesítést.';

  @override
  String get advanced => 'Haladó';

  @override
  String get accounts => 'Fiókok';

  @override
  String get mcpServers => 'MCP-szerverek';

  @override
  String get remoteControlAndDevices => 'Távirányítás és eszközök';

  @override
  String get remoteControlAndDevicesSettingsDescription =>
      'Telefonok párosítása és a távirányító szerver beállítása.';

  @override
  String get voiceAndMeetingsSettingsDescription =>
      'A beszéd- és diarizációs modellek, amelyeket ez a szerver hosztol.';

  @override
  String get needsSetupLabel => 'Beállítás szükséges';

  @override
  String get collapseSidebar => 'Oldalsáv összecsukása';

  @override
  String get expandSidebar => 'Oldalsáv kinyitása';

  @override
  String get filterSpacesHint => 'Terek szűrése';

  @override
  String noSpacesMatch(String query) {
    return 'Nincs a(z) „$query” kifejezésre illeszkedő tér';
  }

  @override
  String get privacy => 'Adatvédelem';

  @override
  String get sendDiffContentTitle => 'Diff tartalom küldése az AI-adapternek';

  @override
  String get diffSharingOnSubtitle =>
      'A nyers diff-sorok bekerülnek az ügynök promptjaiba a mélyebb átnézéshez.';

  @override
  String get diffSharingOffSubtitle =>
      'Az ügynökök csak strukturált metaadatokat használnak (fájlútvonalak, sorszámok, PR leírás); nyers kód nem hagyja el az alkalmazást.';

  @override
  String get errorReportingTitle => 'Összeomlásjelentések megosztása';

  @override
  String get errorReportingOnSubtitle =>
      'Összeomlás-, hiba- és teljesítménydiagnosztika kerül elküldésre a hibák javításához.';

  @override
  String get errorReportingOffSubtitle =>
      'A diagnosztika ki van kapcsolva. Nem kerülnek elküldésre összeomlás- vagy hibajelentések.';

  @override
  String get onboardingDiagnosticsTitle =>
      'Segítsen a Control Center fejlesztésében';

  @override
  String get onboardingDiagnosticsSubtitle =>
      'Küldjön összeomlás-, hiba- és teljesítménydiagnosztikát, hogy gyorsabban javíthassuk a problémákat. Ezt bármikor módosíthatja: Beállítások → Adatvédelem.';

  @override
  String get usageAnalyticsTitle => 'Használati statisztikák megosztása';

  @override
  String get usageAnalyticsOnSubtitle =>
      'A szerver összes kliense álnevesített használati eseményeket küld (képernyők, műveletek, darabszámok). Soha nem küld neveket, üzenettartalmat, fájlútvonalakat vagy e-mail-címeket.';

  @override
  String get usageAnalyticsOffSubtitle =>
      'A használati statisztikák ki vannak kapcsolva. A szerver egyik kliense sem küld használati eseményeket.';

  @override
  String get usageAnalyticsManagedOnSubtitle =>
      'A szerver kliensei álnevesített használati eseményeket küldenek. Ezt csak a szerver üzemeltetője módosíthatja.';

  @override
  String get usageAnalyticsManagedOffSubtitle =>
      'A használati statisztikák ki vannak kapcsolva ezen a szerveren. Ezt csak a szerver üzemeltetője módosíthatja.';

  @override
  String get onboardingUsageAnalyticsSubtitle =>
      'Küldjön álnevesített használati eseményeket a szerver összes kliensétől, hogy lássuk, mely funkciók segítenek. Soha nem küld neveket, üzenettartalmat, fájlútvonalakat vagy e-mail-címeket. Ezt bármikor módosíthatja: Beállítások → Adatvédelem.';

  @override
  String get blocked => 'Blokkolva';

  @override
  String get idle => 'Tétlen';

  @override
  String get noRunsYet => 'Még nincs futtatás';

  @override
  String get copyPath => 'Útvonal másolása';

  @override
  String get copyRelativePath => 'Relatív útvonal másolása';

  @override
  String get nameRequired => 'A név kötelező';

  @override
  String get import => 'Importálás';

  @override
  String watchVideoOn(String provider) {
    return 'Videó megtekintése itt: $provider';
  }

  @override
  String get branchTemplate => 'Ágnév sablon';

  @override
  String get branchTemplateDescription =>
      'Minta az ághoz, amely egy jegy elszigetelt worktree-ben való indításakor jön létre.';

  @override
  String branchTemplatePreview(String example) {
    return 'Példa: $example';
  }

  @override
  String get deletePipelineRun => 'Pipeline-futtatás törlése';

  @override
  String deletePipelineRunConfirm(String pipeline) {
    return 'Törli a(z) „$pipeline” ezen futtatását? Ezt nem lehet visszavonni.';
  }

  @override
  String errorDeletingPipelineRun(String error) {
    return 'Hiba a pipeline-futtatás törlésekor: $error';
  }

  @override
  String get deleteTicket => 'Jegy törlése';

  @override
  String get ticketStartNeedsSpace => 'Nincs tér a munkához';

  @override
  String get ticketStartWithAi => 'Indítás AI-val';

  @override
  String get ticketOpenConversation => 'Beszélgetés megnyitása';

  @override
  String get ticketStartNoModelTitle => 'Nincs alapértelmezett modell';

  @override
  String get ticketStartNoModelBody =>
      'A jegy AI-val való indítása a munkaterület alapértelmezett modelljét használja, de nincs modell beállítva. Válasszon egyet a Beállításokban, majd indítsa újra.';

  @override
  String get ticketStartOpenModels => 'Modellbeállítások megnyitása';

  @override
  String deleteTicketConfirm(String title) {
    return 'Törli a(z) „$title” jegyet? Ezt nem lehet visszavonni.';
  }

  @override
  String errorDeletingTicket(String error) {
    return 'Hiba a jegy törlésekor: $error';
  }

  @override
  String deleteWorkspaceConfirm(String name) {
    return 'Törli a(z) „$name” munkaterületet? A lemezen lévő összekapcsolt tárolókhoz nem nyúl.';
  }

  @override
  String errorDeletingWorkspace(String error) {
    return 'Hiba a munkaterület törlésekor: $error';
  }

  @override
  String get indexCode => 'Kód indexelése';

  @override
  String get indexNoGrammars => 'A kódnyelvtanok nincsenek telepítve';

  @override
  String get indexFailed => 'Az indexelés sikertelen';

  @override
  String indexedSymbolsCount(int count) {
    return '$count szimbólum indexelve';
  }

  @override
  String get nodeConfigReducer => 'Reducer';

  @override
  String get nodeConfigReducerHelp =>
      'Hogyan fésülje össze, ha ez a kimeneti kulcs már rendelkezik értékkel';

  @override
  String get nodeConfigTimeoutMs => 'Időtúllépés (ms)';

  @override
  String get nodeConfigRetryAttempts => 'Újrapróbálkozások';

  @override
  String get nodeConfigContinueOnFail => 'Folytatás, ha ez a lépés sikertelen';

  @override
  String get nodeConfigOutputSchema => 'Kimeneti séma (JSON)';

  @override
  String get nodeConfigOutputSchemaHelp =>
      'JSON Schema, amelyet a lépés kimenetének ki kell elégítenie';

  @override
  String get nodeConfigBackupRetentionDays =>
      'Ennél régebbi mentések törlése (nap)';

  @override
  String get nodeConfigBackupRetentionDaysHelp =>
      'Csak ennek a munkaterületnek a mentései törlődnek. Adjon meg pozitív napszámot.';

  @override
  String get diffLineDisplay => 'Hosszú sorok a diffeekben';

  @override
  String get diffLineDisplayDescription =>
      'Hosszú sorok tördelése vagy vízszintes görgetése';

  @override
  String get diffLineWrap => 'Tördelés';

  @override
  String get diffLineScroll => 'Vízszintes görgetés';

  @override
  String get actions => 'Műveletek';

  @override
  String get activate => 'Aktiválás';

  @override
  String get activity => 'Tevékenység';

  @override
  String get activitySearchHint => 'Tevékenység keresése';

  @override
  String get activityNoMatches => 'Nincs a szűrőkre illeszkedő tevékenység';

  @override
  String activityPageRange(int start, int end, int total) {
    return '$start–$end / $total';
  }

  @override
  String get activityPreviousPage => 'Előző oldal';

  @override
  String get activityNextPage => 'Következő oldal';

  @override
  String get activityNetworkLocal => 'Localhost';

  @override
  String activityFilterIp(String ip) {
    return 'IP $ip';
  }

  @override
  String activityFilterCountry(String country) {
    return 'Ország $country';
  }

  @override
  String get activitySavedWorkspaceLogo => 'Munkaterület-logó mentve';

  @override
  String activityVerbCreated(String target) {
    return '$target létrehozva';
  }

  @override
  String activityVerbUpdated(String target) {
    return '$target frissítve';
  }

  @override
  String activityVerbDeleted(String target) {
    return '$target törölve';
  }

  @override
  String activityVerbAdded(String target) {
    return '$target hozzáadva';
  }

  @override
  String activityVerbRemoved(String target) {
    return '$target eltávolítva';
  }

  @override
  String activityVerbInvited(String target) {
    return '$target meghívva';
  }

  @override
  String activityVerbChanged(String target) {
    return '$target módosítva';
  }

  @override
  String activityVerbStarted(String target) {
    return '$target elindítva';
  }

  @override
  String activityVerbStopped(String target) {
    return '$target leállítva';
  }

  @override
  String activityVerbWrote(String target) {
    return '$target írva';
  }

  @override
  String get activityTargetAgent => 'ügynök';

  @override
  String get activityTargetTicket => 'jegy';

  @override
  String get activityTargetWorkspace => 'munkaterület';

  @override
  String get activityTargetRepository => 'tároló';

  @override
  String get activityTargetMember => 'tag';

  @override
  String get activityTargetInvite => 'meghívó';

  @override
  String get activityTargetSpace => 'tér';

  @override
  String get activityTargetMessage => 'üzenet';

  @override
  String get activityTargetCache => 'gyorsítótár';

  @override
  String get activityTargetFile => 'fájl';

  @override
  String get activityTargetPipeline => 'pipeline';

  @override
  String get activityTargetProvider => 'szolgáltató';

  @override
  String get activityTargetModel => 'modell';

  @override
  String get activityTargetSkill => 'készség';

  @override
  String get activityTargetTodo => 'teendő';

  @override
  String get activityTargetMeeting => 'megbeszélés';

  @override
  String get activityTargetProject => 'projekt';

  @override
  String get activityTargetTeam => 'csapat';

  @override
  String get activityTargetDevice => 'eszköz';

  @override
  String get activityTargetPreference => 'beállítás';

  @override
  String get activityTargetBudget => 'költségkeret';

  @override
  String activityVerbApproved(String target) {
    return '$target jóváhagyva';
  }

  @override
  String activityVerbArchived(String target) {
    return '$target archiválva';
  }

  @override
  String activityVerbAssigned(String target) {
    return '$target hozzárendelve';
  }

  @override
  String activityVerbBackedUp(String target) {
    return '$target biztonsági mentése kész';
  }

  @override
  String activityVerbCancelled(String target) {
    return '$target megszakítva';
  }

  @override
  String activityVerbCleared(String target) {
    return '$target törölve';
  }

  @override
  String activityVerbClosed(String target) {
    return '$target lezárva';
  }

  @override
  String activityVerbCommitted(String target) {
    return '$target commitolva';
  }

  @override
  String activityVerbCompacted(String target) {
    return '$target tömörítve';
  }

  @override
  String activityVerbCompleted(String target) {
    return '$target befejezve';
  }

  @override
  String activityVerbConnected(String target) {
    return '$target csatlakoztatva';
  }

  @override
  String activityVerbContinued(String target) {
    return '$target folytatva';
  }

  @override
  String activityVerbDisconnected(String target) {
    return '$target leválasztva';
  }

  @override
  String activityVerbDispatched(String target) {
    return '$target kiosztva';
  }

  @override
  String activityVerbDrained(String target) {
    return '$target kiürítve';
  }

  @override
  String activityVerbEnrolled(String target) {
    return '$target felvéve';
  }

  @override
  String activityVerbEstimated(String target) {
    return '$target becsülve';
  }

  @override
  String activityVerbImported(String target) {
    return '$target importálva';
  }

  @override
  String activityVerbInstalled(String target) {
    return '$target telepítve';
  }

  @override
  String activityVerbKilled(String target) {
    return '$target kilőve';
  }

  @override
  String activityVerbMarked(String target) {
    return '$target megjelölve';
  }

  @override
  String activityVerbMerged(String target) {
    return '$target összefésülve';
  }

  @override
  String activityVerbOpened(String target) {
    return '$target megnyitva';
  }

  @override
  String activityVerbPaused(String target) {
    return '$target szüneteltetve';
  }

  @override
  String activityVerbPolled(String target) {
    return '$target lekérdezve';
  }

  @override
  String activityVerbPrepared(String target) {
    return '$target előkészítve';
  }

  @override
  String activityVerbProcessed(String target) {
    return '$target feldolgozva';
  }

  @override
  String activityVerbPublished(String target) {
    return '$target közzétéve';
  }

  @override
  String activityVerbRefined(String target) {
    return '$target finomítva';
  }

  @override
  String activityVerbRefreshed(String target) {
    return '$target frissítve';
  }

  @override
  String activityVerbRegistered(String target) {
    return '$target regisztrálva';
  }

  @override
  String activityVerbRenamed(String target) {
    return '$target átnevezve';
  }

  @override
  String activityVerbReordered(String target) {
    return '$target átrendezve';
  }

  @override
  String activityVerbResponded(String target) {
    return 'Válaszolva erre: $target';
  }

  @override
  String activityVerbRestored(String target) {
    return '$target visszaállítva';
  }

  @override
  String activityVerbResumed(String target) {
    return '$target folytatva';
  }

  @override
  String activityVerbRetried(String target) {
    return '$target újrapróbálva';
  }

  @override
  String activityVerbReverted(String target) {
    return '$target visszavonva';
  }

  @override
  String activityVerbReviewed(String target) {
    return '$target átnézve';
  }

  @override
  String activityVerbRan(String target) {
    return '$target futtatva';
  }

  @override
  String activityVerbSelected(String target) {
    return '$target kiválasztva';
  }

  @override
  String activityVerbSent(String target) {
    return '$target elküldve';
  }

  @override
  String activityVerbStaged(String target) {
    return '$target előkészítve';
  }

  @override
  String activityVerbSteered(String target) {
    return '$target irányítva';
  }

  @override
  String activityVerbSubmitted(String target) {
    return '$target elküldve';
  }

  @override
  String activityVerbSynced(String target) {
    return '$target szinkronizálva';
  }

  @override
  String activityVerbToggled(String target) {
    return '$target átkapcsolva';
  }

  @override
  String activityVerbUninstalled(String target) {
    return '$target eltávolítva';
  }

  @override
  String activityVerbUnstaged(String target) {
    return '$target kivezetve az előkészítésből';
  }

  @override
  String get activityTargetActionPolicy => 'műveleti szabályzat';

  @override
  String get activityTargetGoalRun => 'célfuttatás';

  @override
  String get activityTargetRunLog => 'futtatási napló';

  @override
  String get activityTargetWorkingMemory => 'munkamemória';

  @override
  String get activityTargetRoutingPolicy => 'útválasztási szabályzat';

  @override
  String get activityTargetAutonomy => 'autonómia';

  @override
  String get activityTargetCalendar => 'naptár';

  @override
  String get activityTargetChecker => 'ellenőrző';

  @override
  String get activityTargetEditor => 'szerkesztő';

  @override
  String get activityTargetConfirmation => 'megerősítés';

  @override
  String get activityTargetTunnel => 'alagút';

  @override
  String get activityTargetConversation => 'beszélgetés';

  @override
  String get activityTargetCredentials => 'hitelesítő adatok';

  @override
  String get activityTargetDictation => 'diktálás';

  @override
  String get activityTargetAgentRun => 'ügynökfuttatás';

  @override
  String get activityTargetEvalSuite => 'kiértékelési csomag';

  @override
  String get activityTargetWorker => 'worker';

  @override
  String get activityTargetWorktree => 'worktree';

  @override
  String get activityTargetMcpServer => 'MCP-szerver';

  @override
  String get activityTargetMemoryAccessGrant => 'memória-hozzáférési engedély';

  @override
  String get activityTargetMemoryDomain => 'memóriaterület';

  @override
  String get activityTargetMemoryFact => 'memóriatény';

  @override
  String get activityTargetMemoryPolicy => 'memóriaszabályzat';

  @override
  String get activityTargetFeed => 'hírfolyam';

  @override
  String get activityTargetNote => 'jegyzet';

  @override
  String get activityTargetPipelineRun => 'pipeline-futtatás';

  @override
  String get activityTargetPipelineTrigger => 'pipeline-trigger';

  @override
  String get activityTargetPlan => 'terv';

  @override
  String get activityTargetPullRequest => 'pull request';

  @override
  String get activityTargetReview => 'átnézés';

  @override
  String get activityTargetProcess => 'folyamat';

  @override
  String get activityTargetProviderPolicy => 'szolgáltatói szabályzat';

  @override
  String get activityTargetReaction => 'reakció';

  @override
  String get activityTargetReviewSpace => 'átnézési tér';

  @override
  String get activityTargetReviewStudio => 'átnézési stúdió';

  @override
  String get activityTargetServerData => 'szerveradatok';

  @override
  String get activityTargetSoundscape => 'hangtáj';

  @override
  String get activityTargetSession => 'munkamenet';

  @override
  String get activityTargetTerminal => 'terminál';

  @override
  String get activityTargetTicketLink => 'jegylink';

  @override
  String get activityTargetTicketSync => 'jegyszinkron';

  @override
  String get activityTargetProfile => 'profil';

  @override
  String get activityTargetVoiceProfile => 'hangprofil';

  @override
  String get activityTargetWeather => 'időjárás-előrejelzés';

  @override
  String get activityTargetWorkProduct => 'munkatermék';

  @override
  String get activityChangedMemberRole => 'Tag szerepének módosítása';

  @override
  String get activityChangedMemberRepoAccess =>
      'Tag tároló-hozzáférésének módosítása';

  @override
  String get activityRefreshedWeather => 'Időjárás-előrejelzés frissítve';

  @override
  String get activitySetWeatherLocation => 'Időjárás helyének beállítása';

  @override
  String get activityClearedWeatherLocation => 'Időjárás helyének törlése';

  @override
  String get activityMarkedAllArticlesRead => 'Minden cikk olvasottnak jelölve';

  @override
  String get activityMarkedArticleRead => 'Cikk olvasottnak jelölve';

  @override
  String get activityUpdatedSavedArticle => 'Mentett cikk frissítve';

  @override
  String get activityTookOverSession => 'Munkamenet átvéve';

  @override
  String get activityHandedBackSession => 'Munkamenet visszaadva';

  @override
  String get activityCommittedAndPushed => 'Commitolva és küldve';

  @override
  String get activityBackedUpServer => 'Szerveradatok biztonsági mentése kész';

  @override
  String get activityRespondedToInvitation => 'Válasz az eseménymeghívóra';

  @override
  String get activityDisconnectedCalendar => 'Naptár leválasztva';

  @override
  String get activityMarkedFileViewed => 'Fájl megtekintettnek jelölve';

  @override
  String get activityRespondedToApproval => 'Válasz egy jóváhagyási kérésre';

  @override
  String get activityChangedTunnel => 'Alagútbeállítás módosítva';

  @override
  String get activitySentMessageToAgent => 'Üzenet küldve az ügynöknek';

  @override
  String get activityOpenedReviewSpace => 'Átnézési tér megnyitva';

  @override
  String get activityOpenedStandingConversation =>
      'Állandó beszélgetés megnyitva';

  @override
  String get activityStartedRecording => 'Felvétel elindítva';

  @override
  String get activityStoppedRecording => 'Felvétel leállítva';

  @override
  String get activityToggledMcpServer => 'MCP-szerver átkapcsolva';

  @override
  String get activitySavedApiKey => 'API-kulcs mentve';

  @override
  String get activityRemovedProviderCredential =>
      'Szolgáltatói hitelesítő adatok eltávolítva';

  @override
  String get activityUpdatedLinkedRepos => 'Összekapcsolt tárolók frissítve';

  @override
  String get activityUnlinkedRepo => 'Tároló leválasztva';

  @override
  String get activityUpdatedActionItem => 'Teendő frissítve';

  @override
  String get activityAdoptedFirstModelPick =>
      'Olyan modellt választott, amely a munkaterület alapértelmezettje lett';

  @override
  String adRulesCount(int count) {
    return '$count hirdetési szabály';
  }

  @override
  String get adapter => 'Adapter';

  @override
  String get adapters => 'Adapterek';

  @override
  String get adaptersAutoDetected =>
      'Ezen a gépen automatikusan felismert ügynökfuttatók. Telepítse a hiányzó CLI-eszközöket további futtatók engedélyezéséhez.';

  @override
  String get add => 'Hozzáadás';

  @override
  String get addAComment => 'Megjegyzés hozzáadása';

  @override
  String get addAReaction => 'Reakció hozzáadása';

  @override
  String get addASuggestion => 'Javaslat hozzáadása';

  @override
  String get addEmoji => 'Emoji hozzáadása';

  @override
  String get addFeed => 'Hírfolyam hozzáadása';

  @override
  String get addressBarHint => 'URL megadása';

  @override
  String get addFromFile => 'Hozzáadás fájlból';

  @override
  String get addGif => 'GIF hozzáadása';

  @override
  String get addLocalCheckoutDescription =>
      'Adjon hozzá egy helyi checkoutot, hogy ebből a munkaterületből célozhassa.';

  @override
  String get addRepository => 'Tároló hozzáadása';

  @override
  String addSelectedRepositories(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tároló hozzáadása',
      one: 'Tároló hozzáadása',
    );
    return '$_temp0';
  }

  @override
  String get addRepoBrowseIntro =>
      'Böngéssze a szervert futtató gép mappáit, és válassza ki a regisztrálandó git checkoutokat.';

  @override
  String get selectThisFolder => 'Mappa kijelölése';

  @override
  String get deselectThisFolder => 'Mappa kijelölésének törlése';

  @override
  String get goUp => 'Fel';

  @override
  String get noSubfoldersHere => 'Nincsenek almappák';

  @override
  String get notAGitRepository => 'Ez a mappa nem git tároló.';

  @override
  String get addToken => 'Token hozzáadása';

  @override
  String get addWorkspace => 'Munkaterület hozzáadása';

  @override
  String get addWorkspaceEllipsis => 'Munkaterület hozzáadása…';

  @override
  String get added => 'Hozzáadva';

  @override
  String get addingEllipsis => 'Hozzáadás…';

  @override
  String get agent => 'Ügynök';

  @override
  String conversationCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count beszélgetés',
      one: '$count beszélgetés',
    );
    return '$_temp0';
  }

  @override
  String conversationChildrenRunning(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dolgozik',
      one: '1 dolgozik',
    );
    return '$_temp0';
  }

  @override
  String get conversationShowChildren => 'Gyermekbeszélgetések megjelenítése';

  @override
  String get conversationHideChildren => 'Gyermekbeszélgetések elrejtése';

  @override
  String conversationTreeMenu(String title) {
    return '$title lehetőségei';
  }

  @override
  String childConversationOpenParent(String parent) {
    return '$parent megnyitása';
  }

  @override
  String get childConversationParent => 'Szülőbeszélgetés';

  @override
  String get childConversationClose => 'Lezárás';

  @override
  String get childConversationTask => 'Feladat';

  @override
  String get agentName => 'Ügynök neve';

  @override
  String get agents => 'Ügynökök';

  @override
  String get usersMentionSection => 'Emberek';

  @override
  String get ticketsMentionSection => 'Jegyek';

  @override
  String get pullRequestsMentionSection => 'Pull requestek';

  @override
  String get meetingsMentionSection => 'Megbeszélések';

  @override
  String get entityRefTicketFallback => 'Jegy';

  @override
  String get entityRefPrFallback => 'Pull request';

  @override
  String get entityRefMeetingFallback => 'Megbeszélés';

  @override
  String get aiReview => 'AI-átnézés';

  @override
  String get all => 'Mind';

  @override
  String get allCommits => 'Minden commit';

  @override
  String get allSources => 'Minden forrás';

  @override
  String get allow => 'Engedélyezés';

  @override
  String get apiKeys => 'API-kulcsok';

  @override
  String get appFont => 'Alkalmazás betűtípusa';

  @override
  String get appLogLevelDebugDescription =>
      'Részletes nyomkövetést ad hozzá – fejlesztéshez.';

  @override
  String get appLogLevelDebugLabel => 'Hibakeresés';

  @override
  String get appLogLevelErrorDescription => 'Csak váratlan hibák és kivételek.';

  @override
  String get appLogLevelErrorLabel => 'Hiba';

  @override
  String get appLogLevelInfoDescription =>
      'Életciklus- és állapotüzeneteket ad hozzá.';

  @override
  String get appLogLevelInfoLabel => 'Infó';

  @override
  String get appLogLevelNoneDescription => 'Egyáltalán nincs konzolkimenet.';

  @override
  String get appLogLevelNoneLabel => 'Nincs';

  @override
  String get appLogLevelVerboseDescription =>
      'Minden. Rendkívül zajos – csak hibakereséshez.';

  @override
  String get appLogLevelVerboseLabel => 'Részletes';

  @override
  String get appLogLevelWarningDescription =>
      'Figyelmeztetéseket és helyreállítható problémákat ad hozzá.';

  @override
  String get appLogLevelWarningLabel => 'Figyelmeztetés';

  @override
  String get appearanceLanguage => 'Megjelenés és nyelv';

  @override
  String get apply => 'Alkalmazás';

  @override
  String get approve => 'Jóváhagyás';

  @override
  String get quickApprovePullRequest => 'Pull request jóváhagyása';

  @override
  String get githubBotAccount => 'Bot';

  @override
  String get agentApprovalRequired => 'Jóváhagyás szükséges';

  @override
  String agentApprovalsMoreWaiting(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# további várakozik',
      one: '# további várakozik',
    );
    return '$_temp0';
  }

  @override
  String get approved => 'Jóváhagyva';

  @override
  String get articleNoun => 'Cikk';

  @override
  String get articlesSubscribed => 'Cikkek a feliratkozott hírfolyamokból.';

  @override
  String get askAi => 'Kérdezze az AI-t';

  @override
  String get askAiReviewDescription =>
      'Kérje meg az AI-t, hogy nézze át ezt a PR-t';

  @override
  String get assignees => 'Hozzárendeltek';

  @override
  String get attachImage => 'Kép csatolása';

  @override
  String get audioInput => 'Hangbemenet';

  @override
  String get audioOutput => 'Hangkimenet';

  @override
  String get authenticationToken => 'Hitelesítési token';

  @override
  String get autoRecommended => 'Automatikus (ajánlott)';

  @override
  String get available => 'Elérhető';

  @override
  String get back => 'Vissza';

  @override
  String get backLabel => 'Vissza';

  @override
  String get backend => 'Háttér';

  @override
  String get blockAdsTrackers =>
      'Hirdetések, követők és cookie-sávok blokkolása';

  @override
  String get blocking => 'Blokkolás';

  @override
  String get bookmarkLabel => 'Könyvjelző';

  @override
  String get briefDescription => 'Rövid leírás';

  @override
  String get bugLabel => 'Hiba';

  @override
  String get bundledDefaultsNeverUpdated =>
      'Csomagolt alapértelmezettek — soha nem frissítve';

  @override
  String get cancel => 'Mégse';

  @override
  String get cancelEdit => 'Szerkesztés megszakítása';

  @override
  String get categoryNavigation => 'Navigáció';

  @override
  String get change => 'Módosítás';

  @override
  String get changesRequested => 'Módosítást kértek';

  @override
  String get spacesMentionSection => 'Terek';

  @override
  String get checkForUpdates => 'Frissítések keresése';

  @override
  String get checking => 'Ellenőrzés';

  @override
  String get checkingEllipsis => 'Ellenőrzés…';

  @override
  String get chooseAppFont => 'Alkalmazás betűtípusának választása';

  @override
  String get chooseCodeFont => 'Kódbetűtípus választása';

  @override
  String get clear => 'Törlés';

  @override
  String get clickToRetry => 'Kattintson az újrapróbáláshoz';

  @override
  String get close => 'Bezárás';

  @override
  String get closeEsc => 'Bezárás (Esc)';

  @override
  String get closeReader => 'Olvasó bezárása';

  @override
  String get closed => 'Lezárva';

  @override
  String get codeFont => 'Kódbetűtípus';

  @override
  String get codeFontLigatures => 'Kódbetű ligatúrák';

  @override
  String get codeFontLigaturesDescription =>
      'Programozási ligatúrák (=>, !=, ->) egyesített glifaként a kódban és a diffeekben';

  @override
  String get markdownTabSize => 'Tabulátorméret';

  @override
  String get markdownTabSizeDescription =>
      'A Tab billentyű által behúzott szóközök száma Markdown írásakor';

  @override
  String get collapse => 'Összecsukás';

  @override
  String get commandPalette => 'Parancspaletta';

  @override
  String get commandPaletteOrgMembers => 'Szervezeti tagok';

  @override
  String get commandPaletteBrowseTeam => 'Csapat böngészése';

  @override
  String get commandPaletteBrowseTeamDesc =>
      'Az összes szervezeti tag megtekintése';

  @override
  String get compactDone =>
      'Beszélgetés tömörítve. A korábbi előzmény összefoglalóba került.';

  @override
  String get compactNothing =>
      'Még nincs mit tömöríteni. A beszélgetés még rövid.';

  @override
  String get compactBusy =>
      'Egy ügynök még dolgozik. Tömörítsen, amikor a kör befejeződik.';

  @override
  String get compactUnavailable =>
      'A tömörítés nem érhető el ezen a szerveren.';

  @override
  String get commandsMentionSection => 'Parancsok';

  @override
  String get comment => 'Megjegyzés';

  @override
  String get commentOnThisFile => 'Megjegyzés ehhez a fájlhoz';

  @override
  String get commented => 'Megjegyzést fűzött';

  @override
  String get commits => 'Commitok';

  @override
  String commitsShowingLatest(int loaded, int total) {
    return 'A legújabb $loaded commit a(z) $total közül';
  }

  @override
  String get prCloneProgressCloningTitle => 'Tároló klónozása';

  @override
  String prCloneProgressCloningSubtitle(int fileCount) {
    return 'Ez a PR $fileCount fájlt módosít, ami meghaladja a GitHub API-korlátját. A tároló helyi klónozása…';
  }

  @override
  String get prCloneProgressCloningSubtitleNoCount =>
      'Ez a PR meghaladja a GitHub API fájlkorlátját. A tároló helyi klónozása…';

  @override
  String get prCloneProgressFetchingTitle => 'PR-refek lekérése';

  @override
  String get prCloneProgressFetchingSubtitle =>
      'Az alapág és a PR head ref lekérése…';

  @override
  String get prCloneProgressComputingTitle => 'Diff számítása';

  @override
  String get prCloneProgressComputingSubtitle => 'git diff futtatása helyben…';

  @override
  String get prCloneProgressErrorTitle => 'Nem sikerült betölteni a diffet';

  @override
  String get prCloneProgressErrorSubtitle =>
      'Hiba történt a klónozás vagy a diff számítása közben. Próbálja meg frissíteni.';

  @override
  String prCloneProgressElapsed(String elapsed) {
    return 'Még dolgozik… eltelt: $elapsed';
  }

  @override
  String confidenceLabel(int percent) {
    return 'Bizonyosság: $percent%';
  }

  @override
  String get configuredLabel => 'Beállítva.';

  @override
  String get confirmedBy => 'Megerősítette';

  @override
  String get consensus => 'Konszenzus';

  @override
  String get contentHint => 'Mit kell megjegyezni';

  @override
  String get contentLabel => 'Tartalom';

  @override
  String get contentMarkdown => 'Tartalom (Markdown)';

  @override
  String get continueLabel => 'Folytatás';

  @override
  String get conversationMode => 'Mód';

  @override
  String cookieRulesCount(int count) {
    return '$count cookie-szabály';
  }

  @override
  String typeToConfirmPrompt(String value) {
    return 'A megerősítéshez írja be ezt: $value.';
  }

  @override
  String get copied => 'Másolva!';

  @override
  String get copy => 'Másolás';

  @override
  String get copyAddress => 'Cím másolása';

  @override
  String get copyBaseBranchTooltip => 'Alapág nevének másolása';

  @override
  String get copyHeadBranchTooltip => 'Head ág nevének másolása';

  @override
  String couldNotListDevices(String error) {
    return 'Nem sikerült listázni az eszközöket: $error';
  }

  @override
  String get create => 'Létrehozás';

  @override
  String get createOrSelectWorkspace =>
      'Hozzon létre vagy válasszon munkaterületet a tárolók hozzáadása előtt.';

  @override
  String get createPullRequest => 'Pull request létrehozása';

  @override
  String get createdByMe => 'Általam létrehozva';

  @override
  String get currentParticipants => 'Jelenlegi résztvevők';

  @override
  String daysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# napja',
      one: '# napja',
    );
    return '$_temp0';
  }

  @override
  String get deactivate => 'Deaktiválás';

  @override
  String get delete => 'Törlés';

  @override
  String get deleteSpace => 'Tér törlése';

  @override
  String deleteConfirmName(String name) {
    return 'Törli: „$name”?';
  }

  @override
  String get deleteFact => 'Tény törlése';

  @override
  String get deleteFeedBody =>
      'Ez eltávolítja a hírfolyamot és az összes gyorsítótárazott cikkét. A hírfolyamból könyvjelzőzött cikkek is törlődnek.';

  @override
  String deleteFeedConfirm(String name) {
    return 'Törli a(z) „$name” hírfolyamot?';
  }

  @override
  String get deletePolicy => 'Szabályzat törlése';

  @override
  String get deletePolicyConfirm =>
      'Törli ezt a szabályzatot? Ezt nem lehet visszavonni.';

  @override
  String deleteTopicConfirm(String topic) {
    return 'Törli a(z) „$topic” témát? Ezt nem lehet visszavonni.';
  }

  @override
  String get deleteWorkspace => 'Munkaterület törlése';

  @override
  String get deny => 'Tiltás';

  @override
  String get detailsLabel => 'Részletek';

  @override
  String get descriptionLabel => 'Leírás';

  @override
  String detectedBackend(String label) {
    return 'Felismerve: $label';
  }

  @override
  String get detectedRunners => 'Felismert futtatók';

  @override
  String get detectingInputDevices => 'Bemeneti eszközök felismerése…';

  @override
  String detectionFailed(String error) {
    return 'A felismerés sikertelen: $error';
  }

  @override
  String get disabled => 'Letiltva';

  @override
  String get discover => 'Felfedezés';

  @override
  String get dismissed => 'Elutasítva';

  @override
  String get domainHint => 'pl. api-performance';

  @override
  String get domainLabel => 'Tartomány';

  @override
  String get download => 'Letöltés';

  @override
  String get downloadingLabel => 'Letöltés';

  @override
  String downloadingModel(int pct) {
    return 'Modell letöltése… $pct%';
  }

  @override
  String get draft => 'Piszkozat';

  @override
  String get draftLabel => 'Piszkozat';

  @override
  String get edit => 'Szerkesztés';

  @override
  String get edited => 'szerkesztve';

  @override
  String get editMessage => 'Üzenet szerkesztése';

  @override
  String get revertToThere => 'Visszaállítás oda';

  @override
  String get sendAsNewMessage => 'Küldés új üzenetként';

  @override
  String get editMessageChoiceBody =>
      'A visszaállítás elrejti az ez utáni üzeneteket, és visszaállítja az ügynök fájljait. Ezt vissza lehet vonni. Új üzenetként küldve a beszélgetés változatlan marad.';

  @override
  String get deleteMessage => 'Üzenet törlése';

  @override
  String get deleteMessageConfirm =>
      'Törli ezt az üzenetet? Ezt nem lehet visszavonni.';

  @override
  String get messageDeleted => 'Üzenet törölve';

  @override
  String get searchInConversation => 'Keresés a beszélgetésben';

  @override
  String get searchMessagesHint => 'Üzenetek keresése…';

  @override
  String get noMessagesFound => 'Nem található üzenet';

  @override
  String get editFact => 'Tény szerkesztése';

  @override
  String get editPolicy => 'Szabályzat szerkesztése';

  @override
  String get editSuggestedCodeHint => 'Javasolt kód szerkesztése…';

  @override
  String get editSuggestion => 'Javaslat szerkesztése';

  @override
  String get egArchitect => 'pl. architect';

  @override
  String get egControlCenter => 'pl. control-center';

  @override
  String get egPlatform => 'pl. Platform';

  @override
  String get egSamuelAlev => 'pl. SamuelAlev';

  @override
  String get egTheVerge => 'pl. The Verge';

  @override
  String embeddingInstallFailed(String error) {
    return 'A telepítés sikertelen: $error';
  }

  @override
  String get embeddingInstalled =>
      'Helyi beágyazási modell telepítve. A hibrid keresés engedélyezve.';

  @override
  String get embeddingModel => 'Beágyazási modell (ONNX)';

  @override
  String get embeddingNotInstalled =>
      'Nincs telepítve. A keresés kulcsszavas marad, amíg nincs engedélyezve.';

  @override
  String get embeddingRedownloadBody =>
      'A meglévő modellfájlok törlődnek, és újra letöltődnek. A szemantikus keresés a letöltés befejezéséig nem lesz elérhető.';

  @override
  String get embeddingRemoveBody =>
      'A szemantikus keresés le lesz tiltva, amíg újra nem telepíti. Bármikor újratelepítheti.';

  @override
  String get speakerDiarization => 'Beszélő-diarizáció';

  @override
  String get diarizationModel => 'Diarizációs modell';

  @override
  String get diarizationInstalled =>
      'Telepítve — egyéni beszélőket nevez meg a megbeszélés-átiratokban';

  @override
  String get diarizationNotInstalled =>
      'Nincs telepítve — a megbeszélés beszélői nem lesznek elválasztva';

  @override
  String diarizationInstallFailed(String error) {
    return 'A telepítés sikertelen: $error';
  }

  @override
  String get redownloadDiarizationModel => 'Diarizációs modell újraletöltése';

  @override
  String get diarizationRedownloadBody =>
      'Ez eltávolítja a jelenlegi diarizációs modelleket, és újra letölti őket.';

  @override
  String get removeDiarizationModel => 'Diarizációs modell eltávolítása';

  @override
  String get diarizationRemoveBody =>
      'Ez törli a készüléken lévő diarizációs modelleket. A már elkészült megbeszélés-átiratokat nem érinti.';

  @override
  String get enableNotifications => 'Értesítések engedélyezése';

  @override
  String get enableSandboxing => 'Homokozó engedélyezése';

  @override
  String get enabled => 'Engedélyezve';

  @override
  String errorWithDetail(String error) {
    return 'Hiba: $error';
  }

  @override
  String get expand => 'Kinyitás';

  @override
  String extractingModel(int pct) {
    return 'Modell kicsomagolása… $pct%';
  }

  @override
  String get fact => 'Tény';

  @override
  String factCount(int count) {
    return '$count tény';
  }

  @override
  String factCountPlural(int count) {
    return '$count tény';
  }

  @override
  String get facts => 'Tények';

  @override
  String factsPoliciesCount(int factCount, int policyCount) {
    return '$factCount tény · $policyCount szabályzat';
  }

  @override
  String get failed => 'Sikertelen';

  @override
  String get failedToLoad => 'Nem sikerült betölteni';

  @override
  String failedToLoadFeeds(String error) {
    return 'Nem sikerült betölteni a hírfolyamokat: $error';
  }

  @override
  String get failedToLoadGifs => 'Nem sikerült betölteni a GIF-eket';

  @override
  String failedToLoadLogs(String error) {
    return 'Nem sikerült betölteni a naplókat: $error';
  }

  @override
  String get failedToLoadRepos => 'Nem sikerült betölteni a tárolókat';

  @override
  String get failedToLoadWorkspaces =>
      'Nem sikerült betölteni a munkaterületeket';

  @override
  String failedToStartAiReview(String error) {
    return 'Nem sikerült elindítani az AI-átnézést: $error';
  }

  @override
  String get failedToStartMicTest =>
      'Nem sikerült elindítani a mikrofontesztet.';

  @override
  String failedToSubmitReview(String error) {
    return 'Nem sikerült elküldeni az átnézést: $error';
  }

  @override
  String failedToUpload(String name, String error) {
    return 'Nem sikerült feltölteni a(z) $name fájlt: $error';
  }

  @override
  String failedWithError(String error) {
    return 'Sikertelen: $error';
  }

  @override
  String get failure => 'Hiba';

  @override
  String get feedAlreadyExists => 'Már létezik hírfolyam ezzel az URL-lel.';

  @override
  String get feedUrlExample => 'pl. https://example.com/feed.xml';

  @override
  String get feedUrlLabel => 'Hírfolyam URL';

  @override
  String feedsCount(int count) {
    return 'Hírfolyamok ($count)';
  }

  @override
  String get filesChanged => 'Módosított fájlok';

  @override
  String filesCount(int count) {
    return '$count fájl';
  }

  @override
  String get filesMentionSection => 'Fájlok';

  @override
  String get filterFilesHint => 'Fájlok szűrése…';

  @override
  String get filterLists => 'Szűrőlisták';

  @override
  String get filterSkillsPlaceholder => 'Készségek szűrése…';

  @override
  String get finish => 'Befejezés';

  @override
  String get fix => 'Javítás';

  @override
  String get forward => 'Előre';

  @override
  String get general => 'Általános';

  @override
  String get githubLink => 'GitHub-hivatkozás';

  @override
  String get claudeStatusFetchFailed =>
      'Nem sikerült elérni a status.claude.com oldalt';

  @override
  String get claudeStatusOpenInBrowser => 'status.claude.com megnyitása';

  @override
  String get githubStatusFetchFailed =>
      'Nem sikerült elérni a githubstatus.com oldalt';

  @override
  String get githubDegradedTitle => 'A GitHub problémákat jelez';

  @override
  String githubDegradedStatusLine(String status) {
    return 'GitHub állapot: $status.';
  }

  @override
  String githubDegradedBody(String status) {
    return 'GitHub állapot: $status. A pull request adatok elavultak vagy hiányosak lehetnek a helyreállásig.';
  }

  @override
  String get githubStatusOpenInBrowser => 'githubstatus.com megnyitása';

  @override
  String get githubStatusRefresh => 'Frissítés';

  @override
  String githubStatusUpdated(String time) {
    return 'Frissítve $time';
  }

  @override
  String get kimiStatusFetchFailed =>
      'Nem sikerült elérni a status.moonshot.cn oldalt';

  @override
  String get kimiStatusOpenInBrowser => 'status.moonshot.cn megnyitása';

  @override
  String get openaiStatusFetchFailed =>
      'Nem sikerült elérni a status.openai.com oldalt';

  @override
  String get openaiStatusOpenInBrowser => 'status.openai.com megnyitása';

  @override
  String get serviceStatusMaintenance => 'Karbantartás';

  @override
  String get serviceStatusMajorIssues => 'Súlyos problémák';

  @override
  String get serviceStatusMinorIssues => 'Enyhe problémák';

  @override
  String get serviceStatusOperational => 'Üzemel';

  @override
  String get serviceStatusOutage => 'Kiesés';

  @override
  String serviceStatusOverflowCount(int count) {
    return '$count+';
  }

  @override
  String get serviceStatusTitle => 'Szolgáltatás állapota';

  @override
  String get serviceStatusUnknown => 'Ismeretlen';

  @override
  String lastChecked(String time) {
    return 'Ellenőrizve $time';
  }

  @override
  String get lastCheckedRecently => 'Nemrég ellenőrizve';

  @override
  String get giveYourWorkAHome => 'Adjon otthont a munkájának.';

  @override
  String get goBack => 'Vissza';

  @override
  String get goForward => 'Előre';

  @override
  String get googleFonts => 'Google-betűtípusok';

  @override
  String get high => 'Magas';

  @override
  String hoursAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# órája',
      one: '# órája',
    );
    return '$_temp0';
  }

  @override
  String get sidebarAgeNow => 'most';

  @override
  String sidebarAgeMinutes(int count) {
    return '$count p';
  }

  @override
  String sidebarAgeHours(int count) {
    return '$count ó';
  }

  @override
  String sidebarAgeDays(int count) {
    return '$count n';
  }

  @override
  String sidebarAgeMonths(int count) {
    return '$count hó';
  }

  @override
  String sidebarAgeYears(int count) {
    return '$count é';
  }

  @override
  String get images => 'Képek';

  @override
  String get inactive => 'Inaktív';

  @override
  String get install => 'Telepítés';

  @override
  String installedVersion(String version) {
    return 'Telepítve: $version';
  }

  @override
  String get invite => 'Meghívás';

  @override
  String get isolateAgentExecution => 'Ügynökfuttatás elszigetelése.';

  @override
  String get justNow => 'Épp most';

  @override
  String get keepSandboxing => 'Homokozó megtartása';

  @override
  String get keybindingAddRepository => 'Tároló hozzáadása';

  @override
  String get keybindingCommandPalette => 'Parancspaletta';

  @override
  String get keybindingFocusSearch => 'Keresés fókusza';

  @override
  String get keybindingNewWorkspace => 'Új munkaterület';

  @override
  String get keybindingNextArticle => 'Következő cikk';

  @override
  String get keybindingNextSpace => 'Következő tér';

  @override
  String get keybindingNextWorkspace => 'Következő munkaterület';

  @override
  String get keybindingOpenArticle => 'Cikk megnyitása';

  @override
  String get keybindingOpenPr => 'PR megnyitása';

  @override
  String get keybindingOpenSettings => 'Beállítások megnyitása';

  @override
  String get keybindingOpenWorkspace => 'Munkaterület megnyitása';

  @override
  String get keybindingPreviousArticle => 'Előző cikk';

  @override
  String get keybindingPreviousSpace => 'Előző tér';

  @override
  String get keybindingPreviousWorkspace => 'Előző munkaterület';

  @override
  String get keybindingRefresh => 'Frissítés';

  @override
  String get keybindingSendMessage => 'Üzenet küldése';

  @override
  String get keybindingToggleBookmark => 'Könyvjelző váltása';

  @override
  String get keybindingToggleTheme => 'Téma váltása';

  @override
  String get keybindingToggleWorkspaceSwitcher => 'Munkaterület-váltó váltása';

  @override
  String get keybindingWorkspace1 => '1. munkaterület';

  @override
  String get keybindingWorkspace2 => '2. munkaterület';

  @override
  String get keybindingWorkspace3 => '3. munkaterület';

  @override
  String get keybindingWorkspace4 => '4. munkaterület';

  @override
  String get keybindingWorkspace5 => '5. munkaterület';

  @override
  String get keybindingWorkspace6 => '6. munkaterület';

  @override
  String get keybindingWorkspace7 => '7. munkaterület';

  @override
  String get keybindingWorkspace8 => '8. munkaterület';

  @override
  String get keybindingWorkspace9 => '9. munkaterület';

  @override
  String get killRunning => 'Futó leállítása';

  @override
  String get languageSystem => 'Rendszer';

  @override
  String get leaveACommentEllipsis => 'Hagyjon megjegyzést…';

  @override
  String get legendLabel => 'Jelmagyarázat';

  @override
  String get lessLabel => 'Kevesebb';

  @override
  String get letsPluginTools => 'Csatlakoztassuk az eszközeit.';

  @override
  String get level => 'Szint';

  @override
  String get loadingModels => 'Modellek betöltése…';

  @override
  String get logLevel => 'Naplózási szint';

  @override
  String get logs => 'Naplók';

  @override
  String get low => 'Alacsony';

  @override
  String get maintenance => 'Karbantartás';

  @override
  String get manageParticipants => 'Résztvevők kezelése';

  @override
  String get manageWorkspaces => 'Munkaterületek kezelése';

  @override
  String get reorderWorkspace => 'Munkaterület átrendezése';

  @override
  String get matchOsAppearance =>
      'Kövesse a rendszer megjelenését, vagy válasszon rögzített módot.';

  @override
  String get mcpNotAvailableOnServer =>
      'Az MCP-szerver vezérlése nem érhető el a csatlakoztatott szerveren.';

  @override
  String get modelManagedOnServer =>
      'Ez a modell a szervergépen fut, és ott van kezelve.';

  @override
  String get mcpServer => 'MCP-szerver';

  @override
  String get medium => 'Közepes';

  @override
  String get memoryDataHint =>
      'A tények és szabályzatok itt jelennek meg, ahogy az ügynökök dolgoznak.';

  @override
  String get merge => 'Összefésülés';

  @override
  String get merged => 'Összefésülve';

  @override
  String get messagePlaceholder => 'Üzenet… (@ említéshez, / parancsokhoz)';

  @override
  String get runSettingsDialogTitle => 'Modell és erőfeszítés';

  @override
  String get runSettingsSearchHint => 'Modellek keresése';

  @override
  String get runSettingsUseDefault =>
      'Munkaterület alapértelmezettjének használata';

  @override
  String get runSettingsNoDefault =>
      'Nincs munkaterület-alapértelmezett beállítva';

  @override
  String get runSettingsNoModels =>
      'Nincs elérhető modell. Csatlakoztasson szolgáltatót a Beállításokban.';

  @override
  String get runSettingsEffort => 'Erőfeszítés';

  @override
  String runSettingsEffortSemantics(String model) {
    return 'Erőfeszítés ehhez: $model';
  }

  @override
  String runSettingsModelRowSemantics(String model, String lane) {
    return '$model, $lane';
  }

  @override
  String get runSettingsChoose => 'Válasszon modellt';

  @override
  String get composerProviderSignInChip => 'Jelentkezz be egy szolgáltatóba';

  @override
  String get composerProviderMissingChip => 'Nincs elérhető modell';

  @override
  String get composerProviderNoticeOwner =>
      'Ebben a munkaterületen még nem futhat modell. Jelentkezz be egy modellszolgáltatóba, hogy ügynökkel beszélgethess.';

  @override
  String get composerProviderNoticeMember =>
      'Ebben a munkaterületen még nem futhat modell. Kérd meg a szerver tulajdonosát, hogy jelentkezzen be egy modellszolgáltatóba, hogy ügynökkel beszélgethess.';

  @override
  String get composerProviderNoticeAction => 'Szolgáltatók megnyitása';

  @override
  String get composerProviderSendBlocked =>
      'Ebben a munkaterületen nem futhat modell';

  @override
  String get composerModelsUnknownNotice =>
      'A munkaterület futtatható modelljeinek listáját nem sikerült beolvasni. Üzenetet így is küldhetsz.';

  @override
  String get composerProviderCheckAgain => 'Újra ellenőrzés';

  @override
  String get runSettingsModelsUnreadable =>
      'A modellszolgáltatók adatait most nem sikerült beolvasni, ezért nincs listázható modell. Próbáld újra.';

  @override
  String runSettingsLanesUnread(String lanes) {
    return 'Nem sikerült beolvasni a következők modelljeit: $lanes.';
  }

  @override
  String runSettingsChipSemantics(String model) {
    return 'Modell: $model. Modell és erőfeszítés módosítása';
  }

  @override
  String runSettingsChipSemanticsEffort(String model, String effort) {
    return 'Modell: $model, erőfeszítés: $effort. Modell és erőfeszítés módosítása';
  }

  @override
  String runSettingsDefaultTooltip(String label) {
    return '$label (munkaterület-alapértelmezett)';
  }

  @override
  String get refusalConversationArchived =>
      'Ez a beszélgetés archivált. Az ügynök újraindításához vond vissza az archiválást.';

  @override
  String get refusalSpaceArchived =>
      'Ez a tér archivált. Az ügynökei újraindításához állítsd vissza.';

  @override
  String get runSettingsBecameWorkspaceDefault =>
      'Ez a modell lett a munkaterület alapértelmezettje. Módosítsd a Beállítások → Munkaterület → Modellek menüpontban.';

  @override
  String get childStateHeld => 'Visszatartva';

  @override
  String get childStateWaiting => 'Várakozik';

  @override
  String get runSettingsMissing =>
      'Először válasszon modellt ehhez a beszélgetéshez';

  @override
  String get refusalAgentDepthExceeded =>
      'Ezen a mélységen lévő gyermekbeszélgetés nem indíthat másikat.';

  @override
  String get refusalAgentRosterFull =>
      'Ennek a beszélgetésnek annyi gyermekbeszélgetése van, amennyit tartani tud. Előbb zárjon be egyet.';

  @override
  String get refusalAgentMessageTooLong =>
      'Ez az üzenet túl hosszú ahhoz, hogy egy ügynöknek elküldjék.';

  @override
  String get refusalAgentRateLimited =>
      'Túl sok üzenet érkezett ennek az ügynöknek egyszerre. Várjon egy kicsit, és próbálja újra.';

  @override
  String get refusalAgentReplyCycle => 'Ezek az ügynökök már egymásra várnak.';

  @override
  String get refusalAgentBadReply =>
      'Ez a válasz nem illik egyetlen nyitott kérdéshez sem.';

  @override
  String get refusalAgentQuestionAnswered => 'Erre a kérdésre már van válasz.';

  @override
  String get refusalAgentTitleTaken =>
      'Egy másik gyermekbeszélgetésnek már van ilyen címe itt.';

  @override
  String get refusalAgentTitleInvalid =>
      'A gyermekbeszélgetés címének 1 és 80 karakter közötti hosszúságúnak kell lennie, és nem lehet parent, all vagy you.';

  @override
  String get refusalAgentUnknownTitle =>
      'Itt egyetlen gyermekbeszélgetésnek sincs ilyen címe.';

  @override
  String get refusalAgentChildClosed =>
      'Ez a gyermekbeszélgetés le van zárva, nem fogad több üzenetet.';

  @override
  String get refusalConversationNotChild =>
      'Csak gyermekbeszélgetés állítható le vagy zárható le így.';

  @override
  String get refusalConversationChildMode =>
      'Gyermekbeszélgetés módja nem módosítható.';

  @override
  String get refusalConversationChildTarget =>
      'Gyermekbeszélgetés itt nem használható. Válassza ki azt a beszélgetést, amelyhez tartozik.';

  @override
  String get refusalConversationChildArchive =>
      'A gyermekbeszélgetés a hozzá tartozó beszélgetéssel együtt archiválódik. Helyette zárja le.';

  @override
  String get refusalPlanAlreadyDecided =>
      'Ezt a tervet már jóváhagyták, elutasították vagy lecserélték.';

  @override
  String get refusalPipelineRunNotYours =>
      'Csak az a személy módosíthatja ezt a futtatást, akiért a futtatás dolgozik.';

  @override
  String refusalPipelineCapInvalid(String ceiling) {
    return 'Az új limitnek a jelenlegi limit és az eddig elköltött összeg fölött kell lennie, és legfeljebb $ceiling lehet.';
  }

  @override
  String get refusalPipelineCapChanged =>
      'Valaki előbb emelte meg a limitet. Nézze meg az új limitet, és próbálja újra.';

  @override
  String get refusalWorkspaceSettingReserved =>
      'A szerver megtartja ezt a beállítást; itt nem módosítható.';

  @override
  String get refusalAgentTurnCeiling =>
      'Ez a beszélgetés és gyermekbeszélgetései annyi üzenetet küldtek, amennyit egy kör megenged. Próbálja újra a főbeszélgetés következő körének indulása után.';

  @override
  String get refusalAgentBusBusy =>
      'Ez a beszélgetés és gyermekbeszélgetései foglaltak. Próbálja újra egy pillanat múlva.';

  @override
  String get refusalRunSettingsUnavailable =>
      'Ez a munkaterület már nem tudja futtatni ezt a modellt. Válasszon másik modellt, és próbálja újra.';

  @override
  String get refusalRunSettingsDefaultUnavailable =>
      'A munkaterület alapértelmezett modellje nem futhat ezen a szerveren. Válassz modellt ehhez a beszélgetéshez, vagy módosítsd az alapértelmezettet a Beállítások → Munkaterület → Modellek menüpontban.';

  @override
  String get refusalModelOverrideInvalid =>
      'Ezt a modellt a szerver nem ismeri. Válasszon modellt a listából.';

  @override
  String get refusalWorkspaceBudgetInvalid =>
      'Ez a költségkeret nem érvényes. Ellenőrizze a havi korlátot és a figyelmeztetési küszöböt.';

  @override
  String get refusalGoalCheckerUnavailable =>
      'Ez a munkaterület nem tudja futtatni ezt az ellenőrzőmodellt. Válasszon másik ellenőrzőt.';

  @override
  String get refusalConversationChildFork =>
      'Gyermekbeszélgetés nem ágaztatható el. Helyette a főbeszélgetést ágaztassa el.';

  @override
  String get refusalApprovalAuthorityRequired =>
      'Erre a kérésre csak az a személy válaszolhat, akinek az ügynök dolgozik, vagy munkaterület-adminisztrátor.';

  @override
  String get refusalPersonAnswersEveryTime =>
      'Ez a fajta művelet mindig kérdez. Szabály nem engedélyezheti.';

  @override
  String raiseCapAtMaximum(String cap) {
    return '$cap a legmagasabb költségkorlát, amelyet egy futtatás kaphat.';
  }

  @override
  String get refusalTicketAlreadyStarted =>
      'Ezt a jegyet már elindították AI-val.';

  @override
  String get refusalTicketClosed => 'Lezárt jegy nem indítható AI-val.';

  @override
  String get refusalTicketSpaceMissing =>
      'Ennek a jegynek nincs tere, ahol beszélgetést lehetne indítani.';

  @override
  String get navConversations => 'Terek';

  @override
  String get microphonePermissionDenied => 'Mikrofonengedély megtagadva.';

  @override
  String minutesAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# perce',
      one: '# perce',
    );
    return '$_temp0';
  }

  @override
  String get modelLabel => 'Modell';

  @override
  String get modified => 'Módosítva';

  @override
  String monthsAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# hónapja',
      one: '# hónapja',
    );
    return '$_temp0';
  }

  @override
  String get moreLabel => 'Több';

  @override
  String get mozillaUserAgent => 'Mozilla/5.0 …';

  @override
  String get name => 'Név';

  @override
  String get nameAndUrlRequired => 'Név és URL kötelező';

  @override
  String get nameLabel => 'Név';

  @override
  String nativeSandboxAvailable(String platform) {
    return 'A natív homokozó elérhető $platform rendszeren.';
  }

  @override
  String get nativeSandboxNeedsInstall => 'Natív homokozó telepítése szükséges';

  @override
  String get navObservability => 'Megfigyelhetőség';

  @override
  String get navSettings => 'Beállítások';

  @override
  String get exitSettings => 'Kilépés a beállításokból';

  @override
  String networkBlockCount(int count) {
    return '$count hálózati blokk';
  }

  @override
  String get neutral => 'Semleges';

  @override
  String get newCommitsPushed =>
      'Új commitok érkeztek — kattintson a diff újratöltéséhez';

  @override
  String get newsfeed => 'Hírfolyam';

  @override
  String get newsfeedLabel => 'Hírfolyam';

  @override
  String get newsfeedSettingsDescription =>
      'Kezelje a feliratkozott hírfolyamokat és az olvasóbeállításokat.';

  @override
  String get newsfeedSettingsTitle => 'Hírfolyam beállításai';

  @override
  String get nextMatch => 'Következő találat (↵)';

  @override
  String get noActiveWorkspace =>
      'Nincs aktív munkaterület vagy kiválasztott tároló.';

  @override
  String get noActiveWorkspaceCreate => 'Nincs aktív munkaterület';

  @override
  String get noActiveWorkspaceGithub =>
      'Nincs aktív munkaterület GitHub-tárolóval.';

  @override
  String get noArticlesYet => 'Még nincsenek cikkek';

  @override
  String get noArticlesYetBody => 'A hírfolyamok cikkei itt jelennek meg.';

  @override
  String get noExecutionLogsYet => 'Még nincsenek futtatási naplók';

  @override
  String get noFacts => 'Még nincsenek tények';

  @override
  String get noFeedsYet => 'Még nincsenek hírfolyamok';

  @override
  String get noFileAnchor =>
      'Nincs fájlhorgony — nem lehet sorközi megjegyzést közzétenni.';

  @override
  String get noFileChangesInScope =>
      'Nincsenek fájlmódosítások ebben a hatókörben';

  @override
  String get noGifsFound => 'Nem található GIF';

  @override
  String get noInputDevicesDetected =>
      'Nem található bemeneti eszköz — a rendszer alapértelmezettje kerül használatra.';

  @override
  String get noMatchingFiles => 'Nincs illeszkedő fájl';

  @override
  String get noMatchingGoogleFonts => 'Nincs illeszkedő Google Fonts.';

  @override
  String get noMemoryData => 'Még nincsenek memóriaadatok';

  @override
  String get noMessagesYet => 'Még nincsenek üzenetek';

  @override
  String get noOpenPullRequests => 'Nincsenek nyitott pull requestek';

  @override
  String get noPolicies => 'Még nincsenek szabályzatok';

  @override
  String get noReposInWorkspaceYet =>
      'Még nincsenek tárolók ebben a munkaterületben';

  @override
  String get noRunnersDetected =>
      'Még nincsenek felismert futtatók. Frissítsen az újraellenőrzéshez.';

  @override
  String get noSavedArticles => 'Nincsenek mentett cikkek';

  @override
  String get noSavedArticlesBody => 'A mentett cikkek itt jelennek meg.';

  @override
  String get noSystemFonts => 'Nem találhatók rendszerbetűtípusok.';

  @override
  String get noWorkingMemory => 'Még nincsenek munkamemória-jegyzetek.';

  @override
  String get notAvailable => 'Nem elérhető';

  @override
  String get notConfiguredLabel => 'Nincs beállítva.';

  @override
  String get notFoundLabel => 'Nem található';

  @override
  String get notes => 'Jegyzetek';

  @override
  String get notificationAgentFinished => 'Ügynök befejezte';

  @override
  String get notificationPrMentioned => 'Említve egy pull requestben';

  @override
  String get notificationNewMessages => 'Új üzenetek';

  @override
  String get notificationPrMerged => 'PR összefésülve';

  @override
  String get notificationPrPublished => 'PR közzétéve';

  @override
  String get notificationReviewRequested => 'Átnézést kértek';

  @override
  String get notifications => 'Értesítések';

  @override
  String get notifyAgentRunCompleted =>
      'Értesítés, ha egy ügynök befejez egy futtatást.';

  @override
  String get notifyPrMentioned => 'Értesítés, ha említik egy pull requestben.';

  @override
  String get notifyNewMessages => 'Értesítés, ha említik egy térben.';

  @override
  String get notifyPrMerged =>
      'Értesítés, ha egy pull requestet összefésülnek.';

  @override
  String get notifyPrPublished =>
      'Értesítés, ha egy ügynök pull requestet tesz közzé.';

  @override
  String get notifyReviewRequested =>
      'Értesítés, ha az Ön átnézését kérik egy pull requesten.';

  @override
  String get notificationReviewStale => 'Elavult átnézés';

  @override
  String get notifyReviewStale =>
      'Amikor új commitok érkeznek egy már átnézett pull requestre';

  @override
  String get notificationPrMergeReadiness => 'Összefésülésre kész';

  @override
  String get notifyPrMergeReadiness =>
      'Értesítés, ha egy Ön által jegyzett pull request összefésülhetővé válik, vagy megszűnik annak lenni.';

  @override
  String get notificationPrReviewDecision => 'Átnézési döntések';

  @override
  String get notifyPrReviewDecision =>
      'Értesítés, ha egy átnéző jóváhagy, módosítást kér, vagy egy jóváhagyást elutasítanak.';

  @override
  String get notificationPrChecksStatus => 'Ellenőrzések';

  @override
  String get notifyPrChecksStatus =>
      'Értesítés, ha a CI sikertelen egy Ön által jegyzett pull requesten, és amikor helyreáll.';

  @override
  String get notificationPrThreadActivity => 'Átnézési szálak';

  @override
  String get notifyPrThreadActivity =>
      'Értesítés, ha valaki válaszol vagy megold egy szálat, amelyben bent van.';

  @override
  String get notificationPrReminder => 'Pull request emlékeztetők';

  @override
  String get notifyPrReminder =>
      'Értesítés, ha esedékessé válik egy pull requesthez beállított emlékeztető.';

  @override
  String notificationPrReminderDue(String repo, int number) {
    return 'Emlékeztető: $repo#$number';
  }

  @override
  String get notificationPrReadyToMerge => 'Összefésülésre kész';

  @override
  String notificationPrReadyToMergeBody(String prTitle) {
    return 'A(z) $prTitle mindent megkapott, ami kell.';
  }

  @override
  String get notificationPrMergeBlocked => 'Már nem összefésülhető';

  @override
  String notificationPrMergeBlockedBodyConflicts(String prTitle) {
    return 'A(z) $prTitle ütközik az alapággal.';
  }

  @override
  String notificationPrMergeBlockedBodyBehind(String prTitle) {
    return 'A(z) $prTitle lemaradt az alapágtól.';
  }

  @override
  String notificationPrMergeBlockedBodyReviews(String prTitle) {
    return 'A(z) $prTitle kötelező átnézésre vár.';
  }

  @override
  String notificationPrMergeBlockedBodyChanges(String prTitle) {
    return 'Egy átnéző módosítást kért a(z) $prTitle pull requesten.';
  }

  @override
  String notificationPrMergeBlockedBodyChecks(String prTitle) {
    return 'Az ellenőrzések sikertelenek a(z) $prTitle pull requesten.';
  }

  @override
  String notificationPrMergeBlockedBodyOther(String prTitle) {
    return 'A(z) $prTitle már nem fésülhető össze.';
  }

  @override
  String get notificationPrApproved => 'Pull request jóváhagyva';

  @override
  String notificationPrApprovedBodyBy(String login, String prTitle) {
    return '$login jóváhagyta: $prTitle';
  }

  @override
  String notificationPrApprovedBody(String prTitle) {
    return 'A(z) $prTitle jóvá lett hagyva';
  }

  @override
  String notificationPrReviewersRemaining(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# átnézőnek kell még válaszolnia',
      one: '# átnézőnek kell még válaszolnia',
      zero: 'nincs hátralévő átnéző',
    );
    return '$_temp0';
  }

  @override
  String get notificationPrChangesRequested => 'Módosítást kértek';

  @override
  String notificationPrChangesRequestedBodyBy(String login, String prTitle) {
    return '$login módosítást kért: $prTitle';
  }

  @override
  String notificationPrChangesRequestedBody(String prTitle) {
    return 'Módosítást kértek a(z) $prTitle pull requesten';
  }

  @override
  String get notificationPrReviewDismissed => 'Jóváhagyás elutasítva';

  @override
  String notificationPrReviewDismissedBody(String prTitle) {
    return 'A(z) $prTitle újra átnézésre szorul.';
  }

  @override
  String get notificationPrChecksFailed => 'Ellenőrzések sikertelenek';

  @override
  String notificationPrChecksFailedBody(String checkName, String prTitle) {
    return '$checkName sikertelen: $prTitle';
  }

  @override
  String notificationPrChecksFailedBodyUnnamed(String prTitle) {
    return 'Az ellenőrzések sikertelenek a(z) $prTitle pull requesten';
  }

  @override
  String get notificationPrChecksRecovered => 'Ellenőrzések rendben';

  @override
  String notificationPrChecksRecoveredBody(String prTitle) {
    return 'A(z) $prTitle újra zöld.';
  }

  @override
  String notificationPrMentionedInCommentBody(String login, String location) {
    return '$login említette itt: $location';
  }

  @override
  String get notificationPrThreadReplied => 'Új válasz';

  @override
  String notificationPrThreadRepliedBody(String login, String location) {
    return '$login válaszolt itt: $location';
  }

  @override
  String get notificationPrThreadResolved => 'Szál megoldva';

  @override
  String notificationPrThreadResolvedBody(String location) {
    return 'A szálát itt megoldották: $location.';
  }

  @override
  String notificationPrThreadResolvedBodyInPr(
    String location,
    String pullRequest,
  ) {
    return 'A $pullRequest pull requesten lévő szálát itt megoldották: $location.';
  }

  @override
  String get notificationGroupAgents => 'Ügynökök';

  @override
  String get notificationGroupPullRequests => 'Pull requestek';

  @override
  String get notificationGroupMessages => 'Üzenetek';

  @override
  String get notificationGroupTickets => 'Jegyek';

  @override
  String get notificationGroupCalendar => 'Naptár';

  @override
  String get notificationGroupMachines => 'Gépek';

  @override
  String get notificationSectionSound => 'Hang';

  @override
  String get notificationSectionSchedule => 'Ütemezés';

  @override
  String get notificationSectionEvents => 'Események';

  @override
  String get notificationsMutedRepos => 'Némított tárolók';

  @override
  String notificationsMutedReposCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# tároló némítva',
      one: '# tároló némítva',
      zero: 'Nincs némított tároló',
    );
    return '$_temp0';
  }

  @override
  String get notificationsMuteRepo => 'Tároló némítása';

  @override
  String get onboardingLinuxDescription =>
      'A Control Center Linux-konténereket használhat az ügynökfuttatás elszigeteléséhez.';

  @override
  String get onboardingMacosDescription =>
      'A Control Center natív homokozót használ macOS-en az ügynökfuttatás elszigeteléséhez.';

  @override
  String get onboardingUnsupportedDescription =>
      'A homokozó nem érhető el ezen a platformon. Az ügynökfuttatás elszigetelés nélkül történik.';

  @override
  String get openArticlesInApp => 'Cikkek megnyitása az alkalmazásban';

  @override
  String get openInBrowser => 'Megnyitás böngészőben';

  @override
  String get openedInYourBrowser => 'Megnyitva a böngészőben.';

  @override
  String get openLabel => 'Megnyitás';

  @override
  String get openOnGithub => 'Megnyitás a GitHubon';

  @override
  String get openStatus => 'Nyitott';

  @override
  String get otherLabel => 'Egyéb';

  @override
  String get ownerOrganization => 'Tulajdonos / szervezet';

  @override
  String get p0 => 'P0';

  @override
  String get p1 => 'P1';

  @override
  String get p2 => 'P2';

  @override
  String get p3 => 'P3';

  @override
  String get passed => 'Sikeres';

  @override
  String get pasteValueHere => 'Illessze be az értéket ide';

  @override
  String get policies => 'Szabályzatok';

  @override
  String get policiesHint =>
      'A szabályzatok itt jelennek meg, amikor az ügynökök tényeket emelnek.';

  @override
  String get policy => 'Szabályzat';

  @override
  String get popular => 'Népszerű';

  @override
  String get port => 'Port';

  @override
  String get postingEllipsis => 'Közzététel…';

  @override
  String get prCommits => 'Commitok';

  @override
  String get prMergedBody => 'Egy pull requestet összefésültek';

  @override
  String get prMoreActions => 'További műveletek';

  @override
  String get prMenuOpenIn => 'Megnyitás itt';

  @override
  String get prMenuCopyPrompt => 'Promptként';

  @override
  String get prMenuCopyNumber => 'Pull request száma';

  @override
  String get prMenuCopyAppLink => 'Alkalmazáshivatkozás';

  @override
  String get prMenuCopyTitleLink => 'Cím Markdown-hivatkozásként';

  @override
  String get prMenuCopyBranch => 'Ágnév';

  @override
  String get prMenuCopyCheckout => 'Checkout parancs';

  @override
  String prMenuCopyForgeUrl(String forge) {
    return '$forge URL';
  }

  @override
  String get prMenuRemindMe => 'Emlékeztessen';

  @override
  String prReminderFieldHint(String clock, String days, String weeks) {
    return 'Próbálja ki: $clock, $days, $weeks…';
  }

  @override
  String get prReminderInAnHour => 'Egy óra múlva';

  @override
  String get prReminderInThreeHours => '3 óra múlva';

  @override
  String get prReminderTomorrow => 'Holnap';

  @override
  String get prReminderNextWeek => 'Jövő hét';

  @override
  String get prReminderNextMonth => 'Egy hónap múlva';

  @override
  String prReminderAt(String time) {
    return 'Emlékeztessen: $time';
  }

  @override
  String prReminderUnparsed(String clock, String days) {
    return 'Írjon be egy időt, például $clock vagy $days';
  }

  @override
  String get prReminderExampleClock => '16:00';

  @override
  String get prReminderExampleDays => '2 nap';

  @override
  String get prReminderExampleWeeks => '5 hét múlva';

  @override
  String get prReminderInputRelativeMarkers => 'múlva|mulva';

  @override
  String get prReminderInputMinutes => 'p|perc|percet|perce|percig';

  @override
  String get prReminderInputHours => 'ó|óra|ora|órát|órán|órára';

  @override
  String get prReminderInputDays => 'nap|napot|napig|napja|napra|napon';

  @override
  String get prReminderInputWeeks => 'hét|het|hetet|hete|hetek|hetig';

  @override
  String get prReminderInputMonths =>
      'hó|hónap|hónapot|hónapja|hónapig|hónapra|honap|honapot|honapig';

  @override
  String get prReminderInputOne => 'egy';

  @override
  String get prReminderInputToday => 'ma';

  @override
  String get prReminderInputTomorrow => 'holnap|holnapra';

  @override
  String get prReminderInputNextWeek =>
      'jövő hét|jövő héten|jovo het|jovo heten';

  @override
  String get prReminderInputWeekdayLeadIns =>
      'jövő|a jövő|következő|a következő|jovo|a jovo';

  @override
  String get prReminderInputAt => '-';

  @override
  String get prReminderInputClockMarkers => 'órakor';

  @override
  String get prReminderInputNoon => 'dél|délben|delben';

  @override
  String get prReminderInputMidnight => 'éjfél|éjfélkor|ejfel|ejfelkor';

  @override
  String get prReminderInputMorning => 'reggel|reggeli|reggelre';

  @override
  String get prReminderInputAfternoon => 'délután|delutan';

  @override
  String get prReminderInputEvening =>
      'este|estére|estere|ma este|ma estére|ma estere';

  @override
  String prReminderSetFor(String time) {
    return 'Emlékeztető beállítva: $time';
  }

  @override
  String get prReminderCancel => 'Emlékeztető törlése';

  @override
  String get prReminderCancelled => 'Emlékeztető törölve';

  @override
  String prReminderFailed(String error) {
    return 'Nem sikerült menteni az emlékeztetőt: $error';
  }

  @override
  String get prTitle => 'PR címe';

  @override
  String get reviewCommentHint =>
      'Egyszerűen kattintson a jóváhagyásra, vagy ha van kedve, adjon megjegyzést vagy reakciót…';

  @override
  String get nothingToPreview => 'Nincs mit előnézni';

  @override
  String get previousMatch => 'Előző találat (⇧↵)';

  @override
  String get priorityReviewsDescription =>
      'Prioritásos átnézések és tárolóáttekintő.';

  @override
  String get prsCreated => 'Létrehozott PR-ek';

  @override
  String get prsMerged => 'Összefésült PR-ek';

  @override
  String get publishToGithub => 'Közzététel a GitHubon';

  @override
  String get published => 'Közzétéve';

  @override
  String get pullRequestApproved => 'Pull request jóváhagyva';

  @override
  String get pullRequests => 'Pull requestek';

  @override
  String get questionLabel => 'Kérdés';

  @override
  String get queued => 'Várólistán';

  @override
  String get react => 'Reagálás';

  @override
  String get readerPreferences => 'Olvasóbeállítások';

  @override
  String get reasoningEffort => 'Gondolkodási erőfeszítés';

  @override
  String get recommendLabel => 'Ajánlás';

  @override
  String recordingFromDevice(String device) {
    return 'Felvétel innen: $device.';
  }

  @override
  String get redownload => 'Újraletöltés';

  @override
  String get redownloadEmbeddingModel => 'Újraletölti a beágyazási modellt?';

  @override
  String get redownloadVoiceModel => 'Újraletölti a hangmodellt?';

  @override
  String get refinePlan => 'Terv finomítása';

  @override
  String get refresh => 'Frissítés';

  @override
  String get refreshAll => 'Mind frissítése';

  @override
  String get refreshAllFeeds => 'Minden hírfolyam frissítése';

  @override
  String get reject => 'Elutasítás';

  @override
  String get rejected => 'Elutasítva';

  @override
  String get reload => 'Újratöltés';

  @override
  String get remove => 'Eltávolítás';

  @override
  String get removeBookmark => 'Könyvjelző eltávolítása';

  @override
  String get removeEmbeddingModel => 'Eltávolítja a beágyazási modellt?';

  @override
  String get removeLogo => 'Logó eltávolítása';

  @override
  String get removeRepoFromWorkspace =>
      'Eltávolítja a tárolót a munkaterületről?';

  @override
  String get removeVoiceModel => 'Eltávolítja a hangmodellt?';

  @override
  String get removed => 'Eltávolítva';

  @override
  String get renamed => 'Átnevezve';

  @override
  String get reopen => 'Újranyitás';

  @override
  String get resolve => 'Megoldás';

  @override
  String get replyEllipsis => 'Válasz…';

  @override
  String repoRemovedFromWorkspace(String name) {
    return 'A(z) $name el lesz távolítva ebből a munkaterületből. A lemezen lévő helyi fájlokhoz nem nyúl.';
  }

  @override
  String get repoNoAccessBadge => 'Nincs hozzáférés';

  @override
  String reposCount(int count) {
    return 'Tárolók ($count)';
  }

  @override
  String get reposDescription =>
      'Azok a helyi checkoutok, amelyeket ez a munkaterület céloz.';

  @override
  String get repositories => 'Tárolók';

  @override
  String repositoriesAddFailed(int count, String error) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tároló',
      one: '1 tároló',
    );
    return 'Nem sikerült hozzáadni: $_temp0: $error';
  }

  @override
  String repositoriesAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tároló hozzáadva',
      one: 'Tároló hozzáadva',
    );
    return '$_temp0';
  }

  @override
  String get repositoriesSettings => 'Tárolók beállításai';

  @override
  String get repositoryName => 'Tároló neve';

  @override
  String get requestChanges => 'Módosítás kérése';

  @override
  String get requested => 'Kérve';

  @override
  String get requestedChanges => 'Kért módosítások';

  @override
  String get requirements => 'Követelmények';

  @override
  String get reset => 'Visszaállítás';

  @override
  String get resolved => 'Megoldva';

  @override
  String get enclosedTerminalTitle => 'Elszigetelt terminál';

  @override
  String get enclosedTerminalStart => 'Shell megnyitása';

  @override
  String get enclosedTerminalStartHint =>
      'Ez a shell a beszélgetés eldobható VM-jében fut. Akkor indul, amikor megnyitja, nem az alkalmazás indításakor.';

  @override
  String get terminalStreamReconnecting =>
      'az adatfolyam megszakadt — újracsatlakozás…';

  @override
  String get terminalStreamError => 'adatfolyamhiba:';

  @override
  String get terminalShellExited => 'a shell kilépett';

  @override
  String get restartShell => 'Shell újraindítása';

  @override
  String get retry => 'Újrapróbálás';

  @override
  String get review => 'Átnézés';

  @override
  String get reviewedByMe => 'Általam átnézve';

  @override
  String get reviewers => 'Átnézők';

  @override
  String get roleLabel => 'Szerep';

  @override
  String get ruleHint => 'A szabályzat (Markdown támogatott)';

  @override
  String get ruleLabel => 'Szabály';

  @override
  String get running => 'Fut';

  @override
  String get runningLabel => 'fut';

  @override
  String get runs => 'Futtatások';

  @override
  String get sandboxBackendNativeLabel => 'Natív homokozó';

  @override
  String get sandboxBackendMicrovmLabel => 'Elszigetelt VM';

  @override
  String get sandboxBackendNoneLabel => 'Nincs elszigetelés';

  @override
  String get sandboxLinuxInstall =>
      'A natív homokozó Linuxon/WSL2-n bubblewrap-ot használ. Telepítés:\\n\\n  sudo apt-get install bubblewrap socat ripgrep   # Debian/Ubuntu\\n  sudo dnf install bubblewrap socat ripgrep       # Fedora/RHEL\\n  sudo pacman -S bubblewrap socat ripgrep         # Arch';

  @override
  String get sandboxMacosBuiltIn =>
      'A natív homokozó beépített macOS-en – Apple Seatbeltet (`sandbox-exec`) használ. Nincs szükség telepítésre.';

  @override
  String get sandboxUnsupported =>
      'A natív homokozó még nem támogatott ezen a platformon. Visszaáll „Nincs elszigetelés” módra.';

  @override
  String get sandboxingDisabledDescription =>
      'Az ügynökök közvetlenül a hoszton futnak teljes környezettel – nem ajánlott.';

  @override
  String sandboxingEnabledDescription(String backend) {
    return 'Minden ügynökhívás a(z) $backend háttéren keresztül megy.';
  }

  @override
  String get save => 'Mentés';

  @override
  String get saveChanges => 'Módosítások mentése';

  @override
  String get adapterArguments => 'Extra argumentumok';

  @override
  String get adapterArgumentsHint => 'További CLI-jelzők (pl. --yolo)';

  @override
  String get addVariable => 'Változó hozzáadása';

  @override
  String get environmentVariables => 'Környezeti változók';

  @override
  String get environmentVariablesDescription =>
      'Egyéni környezeti változók, amelyeket ez az adapter kap (pl. API-kulcsok). A kulcstartóban tárolódnak.';

  @override
  String get variableKey => 'Kulcs';

  @override
  String get variableValue => 'Érték';

  @override
  String get savingEllipsis => 'Mentés…';

  @override
  String get scopeDiffToCommits =>
      'Diff hatóköre commitokra — Shift-kattintás tartományhoz';

  @override
  String get noPrsMatchSearch => 'Nincs illeszkedő pull request';

  @override
  String get searchFactsHint => 'Tények keresése...';

  @override
  String get searchFonts => 'Betűtípusok keresése…';

  @override
  String get searchGifs => 'GIF-ek keresése';

  @override
  String get searchGifsHint => 'Keresés a KLIPY-n';

  @override
  String get searchInDiffHint => 'Keresés a diffben…';

  @override
  String get searchPlaceholder => 'Keresés…';

  @override
  String get searching => 'Keresés…';

  @override
  String secondsAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# másodperce',
      one: '# másodperce',
    );
    return '$_temp0';
  }

  @override
  String get selectConversation => 'Beszélgetés kiválasztása';

  @override
  String get selectLabel => 'Kiválasztás';

  @override
  String get semanticSearch => 'Szemantikus keresés';

  @override
  String get send => 'Küldés';

  @override
  String get sendFirstMessage => 'Az első üzenet küldése';

  @override
  String get sendMessage => 'Üzenet küldése';

  @override
  String setGithubLinkDescription(String name) {
    return 'Állítsa be a GitHub-tulajdonost és a tárolónevet ehhez: $name. Ez a PR- és issue-hivatkozások (pl. #123) feloldásához kell a Markdown tartalomban.';
  }

  @override
  String get setLabel => 'Beállítás';

  @override
  String get settingsLabel => 'Beállítások';

  @override
  String get settingsLanguage => 'Nyelv';

  @override
  String get settingsLanguageDescription =>
      'Válassza ki az alkalmazás nyelvét.';

  @override
  String get showNativeNotifications =>
      'Rendszerértesítések megjelenítése az eseményekhez.';

  @override
  String get signedIn => 'Bejelentkezve.';

  @override
  String signedInAs(String username) {
    return 'Bejelentkezve mint $username.';
  }

  @override
  String get skillNameRequired => 'A készség neve kötelező.';

  @override
  String skillSaved(String name) {
    return 'A(z) „$name” készség mentve.';
  }

  @override
  String get skillsSourcesTab => 'Források';

  @override
  String get skillsGroupWorkspace => 'Munkaterület';

  @override
  String get skillsGroupRepositories => 'Tárolók';

  @override
  String skillsRepoSkillReadOnly(String repo) {
    return 'Ez a készség a(z) $repo tárolóban található, ezért ott módosítható. A munkaterület minden futtatása használhatja.';
  }

  @override
  String get skillSourcesDisclaimer =>
      'A készségek az Ön által hozzáadott GitHub-tárolókból települnek. A tároló metaadatai nem megbízhatók — a valódi biztonsági jel az antivírus-vizsgálat.';

  @override
  String get skillSourcesEmpty => 'Nincsenek készségtárolók';

  @override
  String get skillSourcesEmptyHint =>
      'Adjon hozzá egy GitHub-tárolót a készségeinek böngészéséhez.';

  @override
  String get skillSourceAdd => 'Tároló hozzáadása';

  @override
  String get skillSourceAddTitle => 'Készségtároló hozzáadása';

  @override
  String get skillSourceAddHint => 'https://github.com/owner/repo';

  @override
  String get skillSourceInvalidUrl =>
      'Adjon meg egy GitHub-tároló URL-t (https://github.com/owner/repo).';

  @override
  String skillSourceAdded(String repo) {
    return 'A(z) $repo tároló hozzáadva.';
  }

  @override
  String skillSourceAlreadyAdded(String repo) {
    return 'A(z) $repo tároló már hozzá van adva.';
  }

  @override
  String skillSourceRemoved(String repo) {
    return 'A(z) $repo tároló eltávolítva.';
  }

  @override
  String get skillSourceRemove => 'Eltávolítás';

  @override
  String skillSourceRemoveConfirmTitle(String repo) {
    return 'Eltávolítja: $repo?';
  }

  @override
  String get skillSourceRemoveConfirmBody =>
      'A telepített készségek telepítve maradnak. Csak a tárolókatalógus kerül eltávolításra.';

  @override
  String get skillSourceNoSkills =>
      'Nem találhatók készségek ebben a tárolóban (egy készség egy SKILL.md-t tartalmazó könyvtár).';

  @override
  String get skillSourceRefresh => 'Frissítés';

  @override
  String get skillSourceInstalledBadge => 'Telepítve';

  @override
  String get skillSourceUpdateBadge => 'Frissítés elérhető';

  @override
  String get skillSourceSlugTaken => 'A név foglalt';

  @override
  String skillSourceFilesCount(num count) {
    return '$count fájl';
  }

  @override
  String get skillSourceReadme => 'README';

  @override
  String get skillSourceNoReadme => 'Ennek a készségnek nincs README-je.';

  @override
  String get skillSourceNoMatches => 'Nincs a szűrőre illeszkedő készség.';

  @override
  String get skillUpdateAction => 'Frissítés';

  @override
  String get skillUninstallAction => 'Eltávolítás';

  @override
  String skillUninstallConfirmTitle(String slug) {
    return 'Eltávolítja a(z) „$slug” készséget?';
  }

  @override
  String skillUninstalled(String slug) {
    return 'A(z) „$slug” készség eltávolítva.';
  }

  @override
  String get skillFindingLine => 'sor';

  @override
  String get skillInstallAnywayOverride =>
      'Megértem a kockázatot — telepítés ennek ellenére';

  @override
  String skillInstalled(String slug) {
    return 'A(z) „$slug” készség telepítve.';
  }

  @override
  String get skillPreviewCapabilities => 'Képességek';

  @override
  String get skillPreviewFindings => 'Megállapítások';

  @override
  String get skillPreviewGuardedActions => 'Védett műveletek';

  @override
  String get skillPreviewLlmReviewed => 'LLM által átnézve';

  @override
  String get skillPreviewNoCapabilities => 'Nincsenek bejelentett képességek.';

  @override
  String get skillPreviewNoFindings => 'Nincsenek megállapítások.';

  @override
  String get skillPreviewScanning => 'Készség vizsgálata…';

  @override
  String get skillPreviewVerdictLabel => 'Vizsgálati ítélet';

  @override
  String get skillPreviewVerdictPass => 'Átment';

  @override
  String get skillPreviewVerdictQuarantine => 'Karanténban';

  @override
  String get skillPreviewVerdictWarn => 'Figyelmeztetés';

  @override
  String get skillQuarantineWarning =>
      'Ezt a készséget a vizsgáló karanténba helyezte. A telepítése kódot futtat a gépén. Csak akkor folytassa, ha megbízik a forrásban, és átnézte a megállapításokat.';

  @override
  String get skillNotScanned => 'Nincs vizsgálva';

  @override
  String get skillOriginGithub => 'GitHub';

  @override
  String get skillOriginManual => 'Kézi';

  @override
  String get skillOriginRuntimeLocal => 'Helyi futtatókörnyezet';

  @override
  String get skillRulesStale => 'Elavult vizsgálat';

  @override
  String get skillSaveAnywayOverride =>
      'Megértem a kockázatot — mentés ennek ellenére';

  @override
  String get skillSaveBlockedBody =>
      'A tartalmat blokkolták, mielőtt bármi íródott volna.';

  @override
  String get skillSaveBlockedTitle => 'A mentést a vizsgálati kapu blokkolta';

  @override
  String get skillScanAction => 'Vizsgálat';

  @override
  String get skillScanAll => 'Mind vizsgálata';

  @override
  String skillScanAllSummary(int pass, int warn, int quarantine) {
    return '$pass átment · $warn figyelmeztetés · $quarantine karanténban';
  }

  @override
  String get skillStateDrifted => 'Telepítés óta módosítva';

  @override
  String get skillStateUnmanaged => 'Nem kezelt';

  @override
  String get skillSeverityBlocked => 'Blokkolva';

  @override
  String get skillSeverityWarn => 'Figyelmeztetés';

  @override
  String get skillsInstalledTab => 'Telepítve';

  @override
  String get skills => 'Készségek';

  @override
  String get skipAcceptRisk => 'Kihagyás — elfogadom a kockázatot';

  @override
  String get skipForNow => 'Kihagyás egyelőre';

  @override
  String get skipSandboxing => 'Homokozó kihagyása';

  @override
  String get skipSandboxingDialogContent =>
      'Biztosan kihagyja a homokozót? Így az ügynökök elszigetelés nélkül futtathatnak kódot a rendszerén.';

  @override
  String get somethingWentWrong => 'Valami hiba történt';

  @override
  String sourceCount(int count) {
    return '$count forrás';
  }

  @override
  String sourceCountPlural(int count) {
    return '$count forrás';
  }

  @override
  String get splitDiff => 'Osztott (egymás melletti) diff';

  @override
  String get startLabel => 'Indítás';

  @override
  String get startOnAppLaunch => 'Indítás az alkalmazás indításakor';

  @override
  String get statusLabel => 'Állapot';

  @override
  String get onboardingStepConnect => 'Csatlakozás';

  @override
  String get onboardingStepWorkspace => 'Munkaterület';

  @override
  String get onboardingStepSandbox => 'Homokozó';

  @override
  String get onboardingStepVoice => 'Hang';

  @override
  String get stop => 'Leállítás';

  @override
  String get stopped => 'Leállítva';

  @override
  String get success => 'Siker';

  @override
  String get successLabel => 'Siker';

  @override
  String get suggestion => 'Javaslat';

  @override
  String get suggestLabel => 'Javaslat';

  @override
  String get superseded => 'Felülírva';

  @override
  String get systemDefault => 'Rendszer alapértelmezett';

  @override
  String get systemFonts => 'Rendszerbetűtípusok';

  @override
  String get systemPrompt => 'Rendszerprompt';

  @override
  String get talkToControlCenter => 'Beszéljen a Control Centerrel.';

  @override
  String get taskMentionSection => 'Feladat';

  @override
  String get testLabel => 'Teszt';

  @override
  String get theme => 'Téma';

  @override
  String get themeDark => 'Sötét';

  @override
  String get themeLight => 'Világos';

  @override
  String get themeSystem => 'Rendszer';

  @override
  String get thisCannotBeUndone => 'Ezt nem lehet visszavonni.';

  @override
  String get ticketLabel => 'Jegy';

  @override
  String get titleLabel => 'Cím';

  @override
  String get todayLabel => 'Ma';

  @override
  String get topic => 'Téma';

  @override
  String get topicHint => 'pl. Tech Stack, Design System';

  @override
  String get totalRuns => 'Összes futtatás';

  @override
  String trackingParamsCount(int count) {
    return '$count követési paraméter';
  }

  @override
  String get typeCommandOrSearch => 'Írjon parancsot vagy keressen…';

  @override
  String get typography => 'Tipográfia';

  @override
  String get unavailable => 'Nem elérhető';

  @override
  String get unifiedDiff => 'Egységes diff';

  @override
  String get unknownAuthor => 'Ismeretlen';

  @override
  String get updateLabel => 'Frissítés';

  @override
  String get updateToken => 'Token frissítése';

  @override
  String updatedDaysAgo(int count) {
    return 'Frissítve $count n. ezelőtt';
  }

  @override
  String updatedHoursAgo(int count) {
    return 'Frissítve $count ó. ezelőtt';
  }

  @override
  String get updatedJustNow => 'Frissítve épp most';

  @override
  String updatedMinutesAgo(int count) {
    return 'Frissítve $count p. ezelőtt';
  }

  @override
  String get useSandbox => 'Homokozó használata';

  @override
  String get userAgent => 'User-Agent';

  @override
  String get userAgentDescription =>
      'Hagyja üresen az alkalmazás alapértelmezett User-Agentjéhez. Egyes oldalak blokkolják a nem böngésző User-Agenteket.';

  @override
  String get usingSystemDefaultMicrophone =>
      'A rendszer alapértelmezett mikrofonja van használatban.';

  @override
  String get viewLabel => 'Nézet';

  @override
  String get viewLogs => 'Naplók megtekintése';

  @override
  String voiceInstallFailed(String error) {
    return 'A telepítés sikertelen: $error';
  }

  @override
  String get voiceModelNotInstalled =>
      'Nincs telepítve. Egyszer ~200 MB-ot tölt le; teljesen a készüléken fut.';

  @override
  String get voiceModelNotInstalledLabel => 'Hangmodell nincs telepítve.';

  @override
  String get voiceRedownloadBody =>
      'A meglévő modellfájlok törlődnek, és a ~200 MB-os archívum újra letöltődik. A hangátírás a letöltés befejezéséig nem lesz elérhető.';

  @override
  String get voiceRemoveBody =>
      'A hangátírás le lesz tiltva, amíg újra nem telepíti. Bármikor újratelepítheti.';

  @override
  String get voiceTranscription => 'Hangátírás';

  @override
  String get weakIsolationDescription =>
      'Gyenge elszigetelés – csak névtérhatár, nincs kernelhatár.';

  @override
  String get whenOffServerStaysStopped =>
      'Ha ki van kapcsolva, a szerver leállítva marad, amíg el nem indítja.';

  @override
  String get speechModel => 'Beszédmodell';

  @override
  String get speechModelHint =>
      'Megbeszélés-átíráshoz és a szerkesztő mikrofonjához.';

  @override
  String get voiceModelInstalled =>
      'Telepítve. A megbeszélés-átírást és a szerkesztő mikrofon gombját működteti.';

  @override
  String get meetingMicSilentWarning =>
      'A mikrofonja némítva lehet — a többiek beszélnek, de semmi nem jut el a mikrofonjához.';

  @override
  String get meetingSummaryPrivacyNotice =>
      'A felvétel és az átírás ezen a gépen marad. Az összefoglalót egy ügynök írja, így ha felhőmodellt használ, az átirat és a jegyzetek eljutnak ahhoz a szolgáltatóhoz.';

  @override
  String get meetingTemplates => 'Megbeszélés-jegyzet sablonok';

  @override
  String get meetingTemplatesHint =>
      'Formálja az AI-összefoglalót a megbeszélés típusához. Az aktív sablon az új és az újrafuttatott összefoglalókra vonatkozik.';

  @override
  String get meetingTemplateActive => 'Aktív sablon';

  @override
  String get meetingTemplateAdd => 'Sablon hozzáadása';

  @override
  String get meetingTemplateNewTitle => 'Új sablon';

  @override
  String get meetingTemplateEditTitle => 'Sablon szerkesztése';

  @override
  String get meetingTemplateNameLabel => 'Név';

  @override
  String get meetingTemplateNameHint => 'pl. Sprint review';

  @override
  String get meetingTemplateInstructionsLabel => 'Utasítások';

  @override
  String get meetingTemplateInstructionsHint =>
      'Hogyan strukturálja és hangsúlyozza az AI ezeket a jegyzeteket?';

  @override
  String get agentAssistant => 'Asszisztens';

  @override
  String get workingMemory => 'Munkamemória';

  @override
  String get workspaceName => 'Munkaterület neve';

  @override
  String get workspaceScopedSkills =>
      'Munkaterület-hatókörű készségfájlok, amelyek ügynökökhöz vannak csatolva.';

  @override
  String get workspaces => 'Munkaterületek';

  @override
  String get conversationWorkingMemoryHint =>
      'Jegyzetek, megfigyelések és tervek, amelyeket a beszélgetés futtatásai a körök között megőriznek…';

  @override
  String get writeSkillContent => 'Írja ide a készség tartalmát (Markdown)…';

  @override
  String yearsAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# éve',
      one: '# éve',
    );
    return '$_temp0';
  }

  @override
  String get yesterday => 'Tegnap';

  @override
  String get focusModeStart => 'Fókuszmunkamenet indítása';

  @override
  String get focusModeConfigTitle => 'Fókuszmunkamenet indítása';

  @override
  String get focusModeGoalLabel => 'Cél';

  @override
  String get focusModeGoalHint => 'Min dolgozik?';

  @override
  String get focusModeDurationLabel => 'Időtartam';

  @override
  String get focusModeBlockNotifications => 'Értesítések blokkolása';

  @override
  String get focusModeStartButton => 'Indítás';

  @override
  String get focusModeFloat => 'Minimalizálás sávra';

  @override
  String get dismiss => 'Elvetés';

  @override
  String get acceptAndResolve => 'Elfogadás és megoldás';

  @override
  String reviewFatigueWarning(int minutes) {
    return 'Már $minutes perce néz át — a kutatások szerint az átnézés minősége 60 perc után romolhat. Fontolja meg a szünetet.';
  }

  @override
  String get notificationSound => 'Értesítési hang';

  @override
  String get notificationSoundDescription =>
      'Az értesítés megjelenésekor lejátszott hang.';

  @override
  String get notificationSoundNone => 'Nincs';

  @override
  String get notificationSoundPing => 'Ping';

  @override
  String get notificationSoundChime => 'Chime';

  @override
  String get notificationSoundSoftPing => 'Halk ping';

  @override
  String get notificationSoundDing => 'Ding';

  @override
  String get notificationSoundBell => 'Csengő';

  @override
  String get notificationSoundDeskBell => 'Pultcsengő';

  @override
  String get notificationSoundMessageLanded => 'Üzenet érkezett';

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
  String get notificationSoundTest => 'Teszt';

  @override
  String get notificationVolume => 'Hangerő';

  @override
  String noPrsByUserInWorkspace(String login) {
    return 'Nincs PR @$login felhasználótól ebben a munkaterületben';
  }

  @override
  String get usersLabel => 'Felhasználók';

  @override
  String get mergePullRequest => 'Pull request összefésülése';

  @override
  String get forceMergePullRequest =>
      'Pull request kényszerített összefésülése';

  @override
  String get bypassAndMerge => 'Megkerülés és összefésülés';

  @override
  String get resolveConflicts => 'Ütközések feloldása';

  @override
  String get reviewAgain => 'Újra átnézés';

  @override
  String get prRailActionsLabel => 'Pull request műveletei';

  @override
  String mergeCommitsWillBeSquashed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count commit lesz összevonva',
      one: '$count commit lesz összevonva',
    );
    return '$_temp0';
  }

  @override
  String mergeBranchesSemantics(String head, String base) {
    return 'A(z) $head ágat a(z) $base ágba fésüli össze';
  }

  @override
  String reviewFilesViewedProgress(int viewed, int total) {
    return '$viewed a(z) $total fájlból megtekintve';
  }

  @override
  String get closePullRequest => 'Pull request lezárása';

  @override
  String get closePullRequestConfirm =>
      'Biztosan lezárja ezt a pull requestet?';

  @override
  String get stackedPullRequests => 'Halmozott pull requestek';

  @override
  String partOfStack(int position, int total) {
    return 'Halom része ($position / $total)';
  }

  @override
  String get createStack => 'Halom létrehozása';

  @override
  String get createStackDialogTitle => 'Pull request halom létrehozása';

  @override
  String createStackDialogBody(int count) {
    return 'Ez a $count pull request kerül halomba, alulról felfelé:';
  }

  @override
  String get createStackInvalidSelection =>
      'Válasszon legalább két pull requestet ugyanabból a tárolóból a halom létrehozásához';

  @override
  String get createStackNotAChain =>
      'A kijelölt pull requestek nem alkotnak láncot: minden pull request alapágának az előző head ágának kell lennie';

  @override
  String get createStackAlreadyStacked =>
      'Egy vagy több kijelölt pull request már halomban van';

  @override
  String get stackCreated => 'Halom létrehozva';

  @override
  String get stackCreationFailed => 'Nem sikerült létrehozni a halmot';

  @override
  String get squashAndMerge => 'Squash és összefésülés';

  @override
  String get createMergeCommit => 'Összefésülési commit létrehozása';

  @override
  String get rebaseAndMerge => 'Rebase és összefésülés';

  @override
  String get mergeMethod => 'Összefésülési mód';

  @override
  String get commitTitle => 'Commit címe';

  @override
  String get commitDescription => 'Commit leírása';

  @override
  String get pullRequestMerged => 'Pull request összefésülve';

  @override
  String get pullRequestClosed => 'Pull request lezárva';

  @override
  String failedToMergePr(String error) {
    return 'Nem sikerült összefésülni: $error';
  }

  @override
  String failedToClosePr(String error) {
    return 'Nem sikerült lezárni: $error';
  }

  @override
  String get markReadyForReview => 'Kész az átnézésre';

  @override
  String get markReadyForReviewConfirm =>
      'Ez a pull request kilép a piszkozatból. Az átnézők értesítést kapnak, a kötelező ellenőrzések kapuzni kezdik az összefésülést, és minden, a kész pull requestekre figyelő automatizmus lefut.';

  @override
  String get convertToDraft => 'Átalakítás piszkozattá';

  @override
  String get convertToDraftConfirm =>
      'Ez a pull request visszakerül piszkozatba. A függő átnézési kérései elutasításra kerülnek, és addig nem fésülhető össze, amíg újra késznek nem jelöli.';

  @override
  String get pullRequestMarkedReady =>
      'Pull request késznek jelölve az átnézésre';

  @override
  String get pullRequestConvertedToDraft => 'Pull request piszkozattá alakítva';

  @override
  String failedToMarkPrReady(String error) {
    return 'Nem sikerült késznek jelölni az átnézésre: $error';
  }

  @override
  String failedToConvertPrToDraft(String error) {
    return 'Nem sikerült piszkozattá alakítani: $error';
  }

  @override
  String get checksFailing => 'Ellenőrzések sikertelenek';

  @override
  String get reviewsPending => 'Néhány átnézés függőben van';

  @override
  String get mergeConflictsWithBase =>
      'Ennek az ágnak ütközései vannak, amelyeket meg kell oldani';

  @override
  String get branchOutOfDateWithBase => 'Ez az ág lemaradt az alapágtól';

  @override
  String get mergeBlockedByBranchProtection =>
      'Az ágvédelem blokkolja ezt az összefésülést';

  @override
  String get confirm => 'Megerősítés';

  @override
  String get trustedSitesSectionTitle => 'Megbízható oldalak';

  @override
  String get trustedSitesEmpty =>
      'Nincsenek megbízható oldalak. Adjon hozzá egy domaint a blokkolás kikapcsolásához.';

  @override
  String get addTrustedSite => 'Megbízható oldal hozzáadása';

  @override
  String get removeTrustedSite => 'Eltávolítás';

  @override
  String get disableBlockingForThisSite =>
      'Blokkolás kikapcsolása ezen az oldalon';

  @override
  String get enableBlockingForThisSite =>
      'Blokkolás bekapcsolása ezen az oldalon';

  @override
  String get enterDomainHint => 'pl. example.com';

  @override
  String get invalidDomain => 'Adjon meg érvényes domaint (pl. example.com)';

  @override
  String get pageLoadTimedOut =>
      'Az oldal betöltése időtúllépéssel lejárt. Töltse újra, vagy nyissa meg böngészőben.';

  @override
  String get pipelinesScreenTitle => 'Pipeline-ok';

  @override
  String get pipelinesScreenSubtitle =>
      'Deklaratív, többlépéses ügynök-munkafolyamatok';

  @override
  String get pipelinesRunPipeline => 'Pipeline futtatása';

  @override
  String get pipelineRunLauncherTitle => 'Pipeline futtatása';

  @override
  String get pipelineRunSubtitle =>
      'Válasszon pipeline-t, és töltse ki a bemeneteit a futtatás indításához.';

  @override
  String get pipelineRunNoInputsBadge => 'Nincs bemenet';

  @override
  String pipelineRunInputsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# bemenet',
      one: '# bemenet',
    );
    return '$_temp0';
  }

  @override
  String get pipelineRunNoInputs => 'Ez a pipeline nem vár bemenetet.';

  @override
  String get pipelineRunSubmit => 'Pipeline futtatása';

  @override
  String get pipelineRunCouldNotStart => 'Nem sikerült elindítani a futtatást.';

  @override
  String pipelineRunStarted(String name) {
    return '$name elindítva';
  }

  @override
  String get pipelineRunEmptyTitle => 'Nincs futtatásra kész pipeline';

  @override
  String get pipelineRunEmptyHint =>
      'Engedélyezzen egy pipeline-t, és kapcsolja be a kézi futtatást a szerkesztőjében, hogy innen indíthassa.';

  @override
  String get pipelineRunManagePipelines => 'Pipeline-ok kezelése';

  @override
  String get pipelineRunSettingsConcurrencyTitle => 'Párhuzamosság';

  @override
  String get pipelineRunSettingsMaxParallel => 'Max. párhuzamos futtatás';

  @override
  String get pipelineRunSettingsMaxParallelHelp =>
      'Hagyja üresen a korlátlanhoz. A további futtatások várólistára kerülnek, és a helyek felszabadulásakor indulnak.';

  @override
  String get pipelineRunSettingsMaxParallelHint => 'Korlátlan';

  @override
  String get pipelineRunSettingsMaxParallelInvalid =>
      'Adjon meg legalább 1-es egész számot, vagy hagyja üresen a korlátlanhoz.';

  @override
  String get pipelineRunSettingsCostCap => 'Költségkorlát futtatásonként';

  @override
  String get pipelineRunSettingsCostCapHint => 'Nincs korlát';

  @override
  String get pipelineRunSettingsCostCapHelp =>
      'Dollárban. Az a futtatás, amely eléri, addig tartva marad, amíg valaki meg nem emeli a korlátját. Üresen hagyva nincs korlát.';

  @override
  String pipelineRunSettingsCostCapInvalid(String ceiling) {
    return 'Adjon meg nullánál nagyobb összeget, legfeljebb $ceiling értékig, vagy hagyja üresen.';
  }

  @override
  String get pipelineRunSettingsInputsTitle => 'Bemenetek';

  @override
  String get pipelineRunSettingsAddInput => 'Bemenet hozzáadása';

  @override
  String get pipelineRunSettingsNoInputs => 'Még nincsenek bemenetek.';

  @override
  String get pipelineInputEditTitle => 'Bemeneti mező';

  @override
  String get pipelineInputKeyLabel => 'Kulcs';

  @override
  String get pipelineInputKeyHelp =>
      'Állapotkulcs, amely alatt az érték tárolódik (pl. repo_full_name).';

  @override
  String get pipelineInputLabelLabel => 'Címke';

  @override
  String get pipelineInputTypeLabel => 'Típus';

  @override
  String get pipelineInputOptionsLabel => 'Opciók (vesszővel elválasztva)';

  @override
  String get pipelineInputDefaultLabel => 'Alapértelmezett érték';

  @override
  String get pipelineInputPlaceholderLabel => 'Helyőrző';

  @override
  String get pipelineInputHelpLabel => 'Súgószöveg';

  @override
  String get pipelineInputRequiredLabel => 'Kötelező';

  @override
  String get pipelineInputTypeText => 'Szöveg';

  @override
  String get pipelineInputTypeMultiline => 'Többsoros szöveg';

  @override
  String get pipelineInputTypeNumber => 'Szám';

  @override
  String get pipelineInputTypeBoolean => 'Kapcsoló';

  @override
  String get pipelineInputTypeSelect => 'Választó';

  @override
  String get pipelineRunsEmpty => 'Még nincsenek pipeline-futtatások';

  @override
  String get pipelineRunsEmptyHint =>
      'Kattintson a „Pipeline futtatása” gombra egy indításához.';

  @override
  String get pipelinesNoSteps => 'Még nincsenek rögzített lépések';

  @override
  String get pipelinesNoActiveWorkspace =>
      'Válasszon munkaterületet a pipeline-ok megtekintéséhez';

  @override
  String pipelinesLoadError(String error) {
    return 'Nem sikerült betölteni a pipeline-okat: $error';
  }

  @override
  String pipelinesRunFailed(String error) {
    return 'Nem sikerült elindítani a pipeline-t: $error';
  }

  @override
  String get pipelineStatusPending => 'Függőben';

  @override
  String get pipelineStatusQueued => 'Várólistán';

  @override
  String get pipelineStatusRunning => 'Fut';

  @override
  String get pipelineStatusSuspended => 'Felfüggesztve';

  @override
  String get pipelineStatusCompleted => 'Befejezve';

  @override
  String get pipelineStatusFailed => 'Sikertelen';

  @override
  String get pipelineStatusCancelled => 'Megszakítva';

  @override
  String get pipelineStatusSkipped => 'Kihagyva';

  @override
  String pipelineRunStepProgress(int completed, int total) {
    return '$completed / $total lépés';
  }

  @override
  String get pipelineStepStarted => 'Elindítva';

  @override
  String get pipelineStepFinished => 'Befejezve';

  @override
  String get pipelineStepDurationLabel => 'Időtartam';

  @override
  String get pipelineStepError => 'Hiba';

  @override
  String get pipelineStepInput => 'Bemenet';

  @override
  String get pipelineStepOutput => 'Kimenet';

  @override
  String get pipelineStepNotExecuted => 'Még nincs végrehajtva';

  @override
  String pipelineRunFailedAtStep(String step) {
    return 'Sikertelen itt: $step';
  }

  @override
  String get pipelineRunTriggerManual => 'Kézi';

  @override
  String get pipelineStepSkippedReason => 'Kihagyva';

  @override
  String get pipelineStepPriorAttempts => 'Korábbi kísérletek';

  @override
  String get pipelineStepAttemptLabel => 'Kísérlet';

  @override
  String pipelineStepAttemptN(int number) {
    return '$number. kísérlet';
  }

  @override
  String get pipelineStepAttemptInterrupted => 'Megszakítva';

  @override
  String get pipelineRunColumnPipeline => 'Pipeline';

  @override
  String get pipelineRunColumnDuration => 'Időtartam';

  @override
  String get pipelineRunQueueNext => 'Következő';

  @override
  String pipelineRunQueuePosition(int position) {
    return '$position. a várólistán';
  }

  @override
  String get pipelineRunColumnStarted => 'Elindítva';

  @override
  String pipelineRunRerunAgo(String time) {
    return 'Újrafuttatás $time';
  }

  @override
  String pipelineRunAttempt(int number) {
    return '$number. kísérlet';
  }

  @override
  String get pipelineRunAttempts => 'Kísérletek';

  @override
  String pipelineRunAttemptOf(int number, int total) {
    return '$number. kísérlet a(z) $total közül';
  }

  @override
  String get pipelineRunLatestAttempt => 'Legutóbbi kísérlet';

  @override
  String pipelineRunFirstStarted(String time) {
    return 'először elindítva $time';
  }

  @override
  String get pipelineRunFilterAll => 'Mind';

  @override
  String get pipelineRunFilterEmpty => 'Nincs a szűrőre illeszkedő futtatás';

  @override
  String get relativeJustNow => 'épp most';

  @override
  String relativeMinutesAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# perce',
      one: '# perce',
    );
    return '$_temp0';
  }

  @override
  String relativeHoursAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# órája',
      one: '# órája',
    );
    return '$_temp0';
  }

  @override
  String relativeDaysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# napja',
      one: '# napja',
    );
    return '$_temp0';
  }

  @override
  String get pipelinesNav => 'Pipeline-ok';

  @override
  String get pipelinesTitle => 'Pipeline-ok';

  @override
  String get pipelinesSubtitle =>
      'Húzd-és-ejtsd szerkesztő a pipeline-okhoz, amelyek ügynökfuttatásokat, ellenőrzéseket és jóváhagyásokat láncolnak össze.';

  @override
  String get pipelinesNew => 'Új pipeline';

  @override
  String get pipelinesEmpty =>
      'Még nincsenek pipeline-ok. Hozzon létre egyet a kezdéshez.';

  @override
  String get pipelineBuiltInBadge => 'Beépített';

  @override
  String get pipelineDuplicate => 'Duplikálás';

  @override
  String pipelineCopyName(String name) {
    return '$name (másolat)';
  }

  @override
  String get pipelineMoreActions => 'További műveletek';

  @override
  String get pipelineReadOnlyNotice =>
      'A beépített pipeline-ok csak olvashatók. Módosításhoz másold le ezt.';

  @override
  String get pipelineAlwaysOn =>
      'Mindig bekapcsolva. Más funkciók ettől a pipeline-tól függnek.';

  @override
  String get pipelineTriggerLabel => 'Indító';

  @override
  String get pipelineDeleteConfirmTitle => 'Törli a pipeline-t?';

  @override
  String pipelineDeleteConfirmBody(String name) {
    return 'Törli a(z) $name pipeline-t? Ezt nem lehet visszavonni.';
  }

  @override
  String get pipelineEditorSubtitle =>
      'Húzza a csomóponttípusokat az oldalsávból a vászonra, majd kösse össze őket.';

  @override
  String get unsavedChanges => 'Mentetlen módosítások';

  @override
  String get nodeLibraryTitle => 'Csomópontkönyvtár';

  @override
  String get nodeLibraryHint =>
      'Húzzon bármely elemet a vászonra egy csomópont hozzáadásához.';

  @override
  String get editorEmptyCanvas =>
      'Húzzon egy csomópontot a könyvtárból a kezdéshez.';

  @override
  String get pipelineWhenThisHappens => 'Amikor ez történik';

  @override
  String get pipelineDoThis => 'Tegye ezt';

  @override
  String get pipelineTidyUp => 'Elrendezés rendezése';

  @override
  String get pipelineEditorHint =>
      'Húzza a lépéseket az elrendezéshez · húzza a fogantyút a csatlakozáshoz';

  @override
  String get pipelineRemoveConnection => 'Kapcsolat eltávolítása';

  @override
  String get pipelineDragToConnect => 'Húzza a csatlakozáshoz';

  @override
  String get pipelineNewDefaultName => 'Új pipeline';

  @override
  String get nodeCategoryTriggers => 'Triggerek';

  @override
  String get triggerEventWebhook => 'Webhook';

  @override
  String get pipelineAddTrigger => 'Trigger hozzáadása';

  @override
  String get nodeConfigTitle => 'Csomópont beállítása';

  @override
  String get nodeConfigLabel => 'Címke';

  @override
  String get nodeSectionSubPipeline => 'Al-pipeline';

  @override
  String get nodeConfigCallPipeline => 'Futtatandó pipeline';

  @override
  String get nodeConfigCallPipelineHint => 'Pipeline kiválasztása…';

  @override
  String get nodeConfigCallPipelineMissing =>
      'Ehhez a lépéshez meg kell adni a futtatandó pipeline-t.';

  @override
  String get nodeConfigCallNoPipeline => 'Nincs pipeline kiválasztva';

  @override
  String get nodeConfigCallInputsHelp =>
      'Ezekkel az értékekkel indul a hívott pipeline. Adjon meg egy értéket, vagy dupla kapcsos helyőrzőt, amellyel egy értéket átad ebből a futásból. Az önálló helyőrző változatlanul adja át az értéket, így a lista lista marad. Ezek felülírják az azonos nevű bemeneti kulcsokat.';

  @override
  String get nodeConfigCallInputName => 'Bemenet neve';

  @override
  String get nodeConfigCallInputValue => 'Érték';

  @override
  String get pipelineNodeSectionPrompt => 'Prompt';

  @override
  String get pipelineAgentsSection => 'Ügynökök';

  @override
  String get pipelineAgentsNoneLinked =>
      'Nincs csatolt ügynök-csomópont. Húzzon egy ügynök-csomópont kimenetétől ennek a csomópontnak az alsó széléig a csatoláshoz.';

  @override
  String pipelineAgentsResolved(String model, String skills) {
    return 'Ezzel fut: $model · $skills';
  }

  @override
  String get pipelineAgentModelWorkspaceDefault =>
      'munkaterület alapértelmezett modellje';

  @override
  String get pipelineAgentModelUnsetDefault =>
      'Munkaterület alapértelmezett modellje';

  @override
  String get pipelineAgentModelUnsetLinked => 'A csatolt ügynökök modellje';

  @override
  String get pipelineAgentSkillsAllShort => 'minden készség';

  @override
  String pipelineAgentSkillsSome(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count készség',
      one: '1 készség',
      zero: 'nincs készség',
    );
    return '$_temp0';
  }

  @override
  String get pipelineAgentDefineHere => 'Itt határozza meg';

  @override
  String get pipelineAgentDefineHereHelp =>
      'A csatolt ügynök-csomópontokra épül: a promptja az övékük után következik, a modellje élvez elsőbbséget, a készségei pedig hozzáadódnak az övékhez.';

  @override
  String get pipelineAgentsNotAnAgent =>
      'Nem ennek a pipeline-nak egy Agent csomópontja';

  @override
  String get pipelineAgentsMoveUp => 'Feljebb';

  @override
  String get pipelineAgentsMoveDown => 'Lejjebb';

  @override
  String get pipelineAgentsOpen => 'Csomópont megjelenítése';

  @override
  String get pipelineAgentsUnlink => 'Leválasztás';

  @override
  String get pipelineAgentNodeTitle => 'Ügynök';

  @override
  String get pipelineAgentEyebrow => 'Ügynök';

  @override
  String get pipelineAgentDragToLink =>
      'Húzza egy csomópontra, hogy ehhez az ügynökhöz csatolja';

  @override
  String pipelineAgentTileSemantics(String name) {
    return 'Ügynök-csomópont: $name';
  }

  @override
  String pipelineAgentTileSubtitle(String model, String skills) {
    return '$model · $skills';
  }

  @override
  String get pipelineAgentUsedBy => 'Csatolva ehhez';

  @override
  String get pipelineAgentUsedByNone =>
      'Még egyetlen csomópont sem futtatja ezt az ügynököt.';

  @override
  String get pipelineAgentName => 'Név';

  @override
  String get pipelineAgentNameHint => 'Felülvizsgáló';

  @override
  String get pipelineAgentPrompt => 'Utasítások';

  @override
  String get pipelineAgentPromptHelp =>
      'Hogy kicsoda az ügynök és hogyan dolgozik. Minden általa futtatott csomópont promptja előtt áll.';

  @override
  String get pipelineAgentPromptHint =>
      'Pull requestek helyességét és biztonságát ellenőrzi.';

  @override
  String get pipelineAgentModel => 'Modell';

  @override
  String get pipelineAgentSkills => 'Készségek';

  @override
  String get pipelineAgentSkillsAll => 'Minden készség felajánlása';

  @override
  String get pipelineAgentSkillsAllHelp =>
      'A később hozzáadott készségeket is tartalmazza.';

  @override
  String get pipelineAgentSkillsSearch => 'Készségek keresése';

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
      other: '$selectedString a $totalString-ból kiválasztva',
      one: '$selectedString a 1-ből kiválasztva',
    );
    return '$_temp0';
  }

  @override
  String get pipelineAgentSkillsSelectAll => 'Mind kijelölése';

  @override
  String get pipelineAgentSkillsSelectNone => 'Kijelölés törlése';

  @override
  String get pipelineAgentSkillsWorkspaceGroup => 'Munkaterület';

  @override
  String get pipelineAgentSkillsWorkspaceEmpty =>
      'Nincs telepített munkaterület-készség.';

  @override
  String get pipelineAgentSkillsMissingGroup => 'Már nem érhető el';

  @override
  String get pipelineIssueAgentMissing =>
      'Ez a csomópont ügynököt futtat, de nem nevez meg egyet sem. Csatoljon egy ügynök-csomópontot, vagy határozzon meg egyet itt.';

  @override
  String pipelineIssueAgentRefInvalid(String name) {
    return 'A(z) „$name” hivatkozás nem ebben a pipeline-ban található Agent csomópont.';
  }

  @override
  String get pipelineIssueAgentNodeEmpty =>
      'Ez az ügynök-csomópont nem határoz meg semmit. Adjon neki utasítást, modellt vagy készséget.';

  @override
  String get pipelineIssueAgentNodeUnlinked =>
      'Ezt az ügynököt egyetlen csomópont sem futtatja. Csatolja egy ügynököt futtató csomóponthoz, vagy törölje.';

  @override
  String get pipelineIssueAgentLinkMisplaced =>
      'Ez a csomópont nem futtat ügynököt, ezért nem csatolhat és nem határozhat meg egyet sem.';

  @override
  String get pipelineIssueAgentNodeWired =>
      'Az ügynök-csomópont soha nem fut le a folyamatban. Csatolja egy csomópont ügynökbemenetéhez, ahelyett hogy bekötné.';

  @override
  String pipelineIssueAgentSkillInvalid(String ref) {
    return 'A(z) „$ref” nem érvényes készséghivatkozás.';
  }

  @override
  String get pipelineIssueAgentModelIncomplete =>
      'Válassza ki a modellt és a szolgáltatóját együtt.';

  @override
  String get pipelineIssueError => 'Hiba';

  @override
  String get pipelineIssueWarning => 'Figyelmeztetés';

  @override
  String pipelineIssuesBlocking(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count csomópont javítandó',
      one: '1 csomópont javítandó',
    );
    return '$_temp0';
  }

  @override
  String pipelineIssuesWarnings(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count csomópont ellenőrzendő',
      one: '1 csomópont ellenőrzendő',
    );
    return '$_temp0';
  }

  @override
  String modelFieldOption(String name, String lane) {
    return '$name · $lane';
  }

  @override
  String modelFieldUnavailable(String ref) {
    return '$ref (nem elérhető)';
  }

  @override
  String get modelFieldLabel => 'Modell';

  @override
  String get nodeSectionGoal => 'Keret és szerződés';

  @override
  String get nodeSectionData => 'Bemenet és kimenet';

  @override
  String get nodeSectionFlow => 'Mikor fut';

  @override
  String get nodeSectionFailure => 'Időtúllépés és újrapróbálkozások';

  @override
  String get nodeSectionOutputRules => 'Kimeneti szabályok';

  @override
  String get nodeSectionRetention => 'Megőrzés';

  @override
  String get nodeSectionFilter => 'Szűrő';

  @override
  String get triggerSectionTiming => 'Időzítés';

  @override
  String get triggerSectionEndpoint => 'Végpont';

  @override
  String nodeSectionSetCount(int count) {
    return '$count beállítva';
  }

  @override
  String get nodeConfigStartWhen => 'Indítás, ha';

  @override
  String get nodeConfigStartWhenAny => 'Bármelyik bejövő lépés befejeződik';

  @override
  String get nodeConfigStartWhenAll => 'Az összes bejövő lépés befejeződött';

  @override
  String nodeConfigRoomFromNode(String node) {
    return '$node nyitja';
  }

  @override
  String get nodeConfigRoomHint => 'Tér kiválasztása…';

  @override
  String get nodeConfigRoomHelp =>
      'Ahol ennek a csomópontnak az ügynökei dolgoznak: az a tér, amelyet egy Open conversation csomópont a futtatáshoz megnyit, vagy egy meglévő tér.';

  @override
  String get nodeConfigRoomMissing =>
      'Ehhez a csomóponthoz tér kell. Adjon hozzá előtte egy Open conversation csomópontot, vagy válasszon egy meglévő teret.';

  @override
  String get nodeSectionNotification => 'Értesítés';

  @override
  String get nodeConfigNotifyTitle => 'Cím';

  @override
  String get nodeConfigNotifyTitleHint => 'Pipeline kész';

  @override
  String get nodeConfigNotifyMessage => 'Üzenet';

  @override
  String get nodeSectionLoop => 'Ciklus';

  @override
  String get nodeConfigLoopList => 'Bejárandó lista';

  @override
  String get nodeConfigLoopListHelp =>
      'Az állapotkulcs, amely a listát tartalmazza. A csomópont minden elemhez egyszer futtatja az ügynökét.';

  @override
  String get nodeConfigLoopItem => 'Elem neve';

  @override
  String get nodeConfigLoopItemHelp =>
      'Az egyes elemek neve a promptban, dupla kapcsos helyőrzőként. Ha üresen hagyja, az item lesz használva.';

  @override
  String get nodeConfigInputKeys => 'Bemeneti kulcsok (vesszővel elválasztva)';

  @override
  String get nodeConfigInputKeysHelp =>
      'Állapotkulcsok, amelyeket ez a csomópont fogyaszt. A prompt helyőrző-helyettesítéséhez.';

  @override
  String get nodeConfigRepos => 'Klónozandó tárolók';

  @override
  String get nodeConfigReposHelp =>
      'A csomópont beszélgetésének indításakor klónozott és kódindexelt tárolók. Minden tároló kijelölése mindet klónozza (az alapértelmezett).';

  @override
  String get nodeConfigRepoBranchHint => 'Ág (alapértelmezett)';

  @override
  String get nodeConfigRepoBranchHelp =>
      'Az ág, amelyből minden checkout készül. Hagyja üresen a tároló saját alapértelmezett ágához — a worktree ettől függetlenül saját ágat kap, így az ügynök commitjai nem erre kerülnek.';

  @override
  String nodeConfigReposDynamic(String entries) {
    return 'Megtartott dinamikus bejegyzések: $entries';
  }

  @override
  String get nodeConfigCreateConversation => 'Beszélgetés megnyitása benne';

  @override
  String get nodeConfigCreateConversationHelp =>
      'Hagyja ki, ha több ügynökcsomópont követi — mindegyik saját elnevezett adatfolyamot nyit. Kapcsolja be, ha egyetlen ügynökcsomópont követi, hogy a szoba ne mutasson cím nélküli beszélgetést mellette.';

  @override
  String get nodeConfigConversationTitle => 'Beszélgetés neve';

  @override
  String get nodeConfigConversationTitleHelp =>
      'Adja ugyanazt a nevet a lefelé következő ügynökcsomópontnak, és mindketten egy adatfolyamban dolgoznak. Alapértelmezés a csomópont címkéje.';

  @override
  String get nodeConfigSpaceName => 'Tér neve';

  @override
  String get nodeConfigSpaceNameHelp =>
      'Hogyan hívják a szobát, amelyet ez a csomópont nyit. Ugyanazokat az állapothelyőrzőket támogatja, mint egy prompt. Hagyja üresen a csomópont címkéjéhez.';

  @override
  String get nodeConfigSpaceNameHint => 'Review of pr_number';

  @override
  String get nodeConfigStreamTitle => 'Beszélgetés neve';

  @override
  String get nodeConfigStreamTitleHelp =>
      'Az elnevezett adatfolyam, amelyben ennek a csomópontnak az ügynöke dolgozik a szobában. Ugyanazokat az állapothelyőrzőket támogatja, mint egy prompt. Ha üresen hagyja, a kör a szoba állandó beszélgetésébe kerül, ahol a szétosztás minden ügynököt összefésül.';

  @override
  String get nodeConfigConversationTitleHint => 'Architecture analysis';

  @override
  String get nodeConfigOutputKey => 'Kimeneti kulcs';

  @override
  String nodeConfigOutputKeyHelp(String reference) {
    return 'A későbbi lépések $reference néven olvassák.';
  }

  @override
  String get variableInsert => 'Változó beszúrása';

  @override
  String get variableNoMatch => 'Nincs egyező változó';

  @override
  String get variableSourceStep => 'Lépések kimenetei';

  @override
  String get variableSourceInput => 'Futtatási bemenetek';

  @override
  String get variableSourceTrigger => 'Indító';

  @override
  String get variableSourceRun => 'Minden futás';

  @override
  String get variableSourceLoop => 'Ez a ciklus';

  @override
  String variableFromStep(String step) {
    return 'A(z) $step lépés írja';
  }

  @override
  String variableFromTrigger(String trigger) {
    return 'A(z) $trigger indító küldi';
  }

  @override
  String get variableFromTriggerAny => 'Az indító küldi';

  @override
  String variableFromInput(String input) {
    return 'A(z) $input futtatási bemenet, kézi futtatáskor kitöltve';
  }

  @override
  String get variableFromRun => 'Minden futáshoz beállítva';

  @override
  String get variableFromLoop => 'Az elem, amelyen ez a ciklus dolgozik';

  @override
  String get variableMayBeMissing =>
      'Nem minden futás tartalmazza. Hiány esetén üresként olvasódik.';

  @override
  String get variableUnknown =>
      'Ez előtt a lépés előtt semmi sem biztosítja. Üresként olvasódik.';

  @override
  String get variableUnverified =>
      'Ehhez a lépéshez nincs felsorolva. Üresként olvasódik, hacsak az indító nem küldi.';

  @override
  String variableNotUpstream(String step) {
    return 'A(z) $step lépés írja, de nem fut ez előtt. Kösse ezt a lépést előre.';
  }

  @override
  String variableFieldWarning(String names) {
    return 'Itt nem érhető el: $names';
  }

  @override
  String get variableTypeText => 'Szöveg';

  @override
  String get variableTypeNumber => 'Szám';

  @override
  String get variableTypeBoolean => 'Igaz vagy hamis';

  @override
  String get variableTypeList => 'Lista';

  @override
  String get variableTypeObject => 'Objektum';

  @override
  String get nodeConfigPrompt => 'Prompt sablon';

  @override
  String get nodeConfigPromptHelp =>
      'Használjon dupla kapcsos helyőrzőket az állapotértékek futásidejű beemeléséhez.';

  @override
  String get nodeConfigScript => 'Bash szkript';

  @override
  String get nodeConfigScriptHelp =>
      'bash -c-vel fut az operációs rendszer sandboxában. A GH_TOKEN és a GITHUB_TOKEN csak olvasható tokent tartalmaz a csatolt tárolóhoz. A helyőrzők a végrehajtás előtt idézőjelbe kerülnek és helyettesítődnek.';

  @override
  String nodeConfigRouteKeyFrom(String source) {
    return 'Útvonalkulcs innen: $source';
  }

  @override
  String get conditionSectionTitle => 'Feltétel';

  @override
  String get conditionMode => 'Mód';

  @override
  String get conditionModeFilesAny => 'Fájl(ok) léteznek — bármelyik';

  @override
  String get conditionModeFilesAll => 'Fájlok léteznek — mind';

  @override
  String get conditionModeComparison => 'Összehasonlítás';

  @override
  String get conditionModeSwitch => 'Kapcsoló';

  @override
  String get conditionFilePaths => 'Fájlútvonalak';

  @override
  String get conditionFilePathsAnyHelp =>
      'Soronként egy útvonal, a gyökérkönyvtárhoz képest relatív. Igazra visz, ha bármelyik létezik.';

  @override
  String get conditionFilePathsAllHelp =>
      'Soronként egy útvonal, a gyökérkönyvtárhoz képest relatív. Csak akkor visz igazra, ha mind létezik.';

  @override
  String get conditionBaseKey => 'Gyökérkönyvtár kulcsa';

  @override
  String get conditionBaseKeyHelp =>
      'Állapotkulcs, amely a feloldás alapkönyvtárát tartja (alapértelmezett: repo_local_path).';

  @override
  String get conditionRecursive => 'Alkönyvtárak keresése';

  @override
  String get conditionNegate => 'Fordítás: igazra visz, ha hiányzik';

  @override
  String get conditionLeft => 'Bal érték';

  @override
  String get conditionOperator => 'Operátor';

  @override
  String get conditionRight => 'Jobb érték';

  @override
  String get conditionSwitchKey => 'Kapcsolás állapotkulcsra';

  @override
  String get conditionCases => 'Esetek (vesszővel elválasztva)';

  @override
  String get conditionCasesHelp =>
      'Útvonalkulcsok, amelyeket sorrendben az értékhez illeszt.';

  @override
  String get conditionDefaultCase => 'Alapértelmezett eset';

  @override
  String get triggerManualHelp =>
      'Megjelenítés a futtatási oldalon, és kézi indítás.';

  @override
  String get triggerKindSchedule => 'Ütemezésre';

  @override
  String get triggerScheduleExprLabel => 'Ütemezés (cron vagy every:seconds)';

  @override
  String get triggerTimezoneLabel => 'Időzóna (nem kötelező)';

  @override
  String get triggerCatchUpLabel => 'Elmulasztott futtatásoknál';

  @override
  String get triggerCatchUpRunOnce => 'Egyszer futtatás';

  @override
  String get triggerCatchUpSkip => 'Kihagyás';

  @override
  String get syncHealthTitle => 'Szinkron állapota';

  @override
  String get syncHealthNeverSynced => 'Még soha nem szinkronizálva';

  @override
  String get syncOutcomeOk => 'Szinkronizálva';

  @override
  String get syncOutcomeFailed => 'Sikertelen';

  @override
  String get syncOutcomeSkipped => 'Kihagyva';

  @override
  String syncHealthFailedStreak(int count) {
    return '$count egymást követő hiba';
  }

  @override
  String get triggerWebhookHelp =>
      'Aláírt webhook-URL jön létre. Külső rendszerek POST-olnak rá a pipeline indításához.';

  @override
  String get triggerWebhookPathLabel => 'Webhook útvonal';

  @override
  String get triggerMatchStatusLabel => 'Csak ha az állapot';

  @override
  String get triggerSummaryNone => 'Nincsenek triggerek';

  @override
  String triggerEverySeconds(int seconds) {
    return 'Minden $seconds mp';
  }

  @override
  String get triggerEventManual => 'Kézi futtatás';

  @override
  String get triggerEventSchedule => 'Ütemezés';

  @override
  String get triggerEventPrStatusChanged => 'PR állapota változott';

  @override
  String get triggerEventExternalPr => 'Külső PR megnyitva';

  @override
  String get triggerEventPrPublished => 'PR közzétéve';

  @override
  String get triggerEventPrMerged => 'PR összefésülve';

  @override
  String get triggerEventRepoAdded => 'Tároló hozzáadva';

  @override
  String get triggerEventCodeGraphWatch => 'Fájlváltozás';

  @override
  String pipelineRunCauseChangedFiles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# módosított fájl',
      one: '# módosított fájl',
    );
    return '$_temp0';
  }

  @override
  String pipelineRunCauseMorePaths(int count) {
    return '+$count további';
  }

  @override
  String get pipelineRunCauseRescan => 'Lemezen változott';

  @override
  String get pipelineRunCauseInitial => 'A checkout első indexelése';

  @override
  String get triggerEventMessageReceived => 'Üzenet érkezett';

  @override
  String get triggerEventTicketCompleted => 'Jegy befejezve';

  @override
  String get triggerEventTicketFailed => 'Jegy sikertelen';

  @override
  String get triggerEventTicketCancelled => 'Jegy megszakítva';

  @override
  String get triggerEventBudgetCrossed => 'Költségkeret-küszöb átlépve';

  @override
  String get nodeLibrarySearchHint => 'Csomópontok keresése';

  @override
  String get nodeLibraryNoMatches => 'Nincs illeszkedő csomópont';

  @override
  String get nodeCategoryFlow => 'Folyamat és logika';

  @override
  String get nodeCategoryPr => 'PR-átnézés';

  @override
  String get nodeCategoryAgents => 'Ügynökök';

  @override
  String get nodeCategoryMessaging => 'Üzenetküldés';

  @override
  String get nodeCategoryCode => 'Kód';

  @override
  String get triggerDisabledTag => 'ki';

  @override
  String get pipelineInputTypeRepo => 'Tároló';

  @override
  String get pipelineRunNoRepos =>
      'Még nincsenek tárolók ebben a munkaterületben.';

  @override
  String get ticketingProvider => 'Jegykezelő szolgáltató';

  @override
  String get connectGitHubAndTicketing =>
      'Csatlakoztasson egy kódforgalmazót, hogy a Control Center olvashassa a pull requestjeit, issue-jait és átnézéseit. A hitelesítő adatokat a szervere tartja, soha nem ez a gép.';

  @override
  String get triggerEventTicketAssigned => 'Jegy hozzárendelve';

  @override
  String get triggerEventTicketCreated => 'Jegy létrehozva';

  @override
  String get triggerEventTicketStatusChanged => 'Jegy állapota megváltozott';

  @override
  String get triggerEventMeetingRecordingStopped =>
      'Értekezlet-felvétel leállítva';

  @override
  String get triggerEventSkillUpdated => 'Készség frissítve';

  @override
  String get triggerEventSpaceDeleted => 'Tér törölve';

  @override
  String get triggerEventSpaceArchived => 'Tér archiválva';

  @override
  String get triggerEventSpaceProvisioningChanged =>
      'Tér előkészítése megváltozott';

  @override
  String get triggerEventPrHeadChanged => 'PR head megváltozott';

  @override
  String get triggerEventEnvironmentStatusChanged =>
      'Környezet állapota megváltozott';

  @override
  String get triggerEventEnvironmentReady => 'Környezet kész';

  @override
  String get triggerEventEnvironmentDestroyed => 'Környezet megszüntetve';

  @override
  String get triggerEventEnvironmentProcessExited =>
      'Környezeti folyamat kilépett';

  @override
  String get triggerExternalPrHelp =>
      'Egy pull request, amelyet a kódhoston nyitottak, nem a Control Centerből.';

  @override
  String get triggerPrPublishedHelp =>
      'Egy pull request, amelyet a Control Centerből vagy egy ügynök nyitott.';

  @override
  String get triggerPrStatusChangedHelp =>
      'Összevonva, lezárva, megnyitva, újranyitva vagy jóváhagyva. Szűrd állapot szerint a vizsgálóban.';

  @override
  String get triggerPrMergedHelp =>
      'Csak amikor a pull request összevonásra kerül, nem lezáráskor vagy újranyitáskor.';

  @override
  String get triggerRepoAddedHelp =>
      'Egy tároló kapcsolódik ehhez a munkaterülethez.';

  @override
  String get triggerCodeGraphWatchHelp =>
      'Egy fájl a kapcsolt tárolóban megváltozik a lemezen.';

  @override
  String get triggerMessageReceivedHelp => 'Új üzenet érkezik egy térbe.';

  @override
  String get triggerTicketCreatedHelp =>
      'Jegyet hoznak létre ebben a munkaterületben.';

  @override
  String get triggerTicketStatusChangedHelp =>
      'Egy jegy állapotok között mozog.';

  @override
  String get triggerTicketCompletedHelp => 'Egy jegy sikeresen befejeződik.';

  @override
  String get triggerTicketFailedHelp =>
      'Egy ügynökfutás meghiúsult, és a jegyet sikertelennek jelölik.';

  @override
  String get triggerTicketCancelledHelp =>
      'Egy jegyet törölnek, és nem folytatódik.';

  @override
  String get triggerBudgetCrossedHelp =>
      'Átléptek egy munkaterületi költési limitet.';

  @override
  String get triggerTicketAssignedHelp =>
      'Egy jegyet személyhez, ügynökhöz vagy csapathoz rendelnek.';

  @override
  String get triggerMeetingRecordingStoppedHelp =>
      'Egy megbeszélés felvétele véget ér.';

  @override
  String get triggerSkillUpdatedHelp =>
      'Egy készséget telepítenek vagy frissítenek.';

  @override
  String get triggerSpaceDeletedHelp => 'Egy beszélgetési teret törölnek.';

  @override
  String get triggerSpaceArchivedHelp => 'Egy beszélgetési teret archiválnak.';

  @override
  String get triggerSpaceProvisioningChangedHelp =>
      'Egy tér worktree-jeinek előkészítése elindul, befejeződik vagy meghiúsul.';

  @override
  String get triggerPrHeadChangedHelp =>
      'Új commitok kerülnek egy nyitott pull requestbe.';

  @override
  String get triggerEnvironmentStatusChangedHelp =>
      'Egy tér környezete új állapotba kerül.';

  @override
  String get triggerEnvironmentReadyHelp =>
      'Egy tér környezete elindult és használható.';

  @override
  String get triggerEnvironmentDestroyedHelp =>
      'Egy tér környezetét lebontják.';

  @override
  String get triggerEnvironmentProcessExitedHelp =>
      'Egy környezet által futtatott folyamat kilép.';

  @override
  String get navTickets => 'Jegyek';

  @override
  String get ticketsTitle => 'Jegyek';

  @override
  String get newTicket => 'Új jegy';

  @override
  String get noTicketsYet => 'Még nincsenek jegyek';

  @override
  String get addCollaborator => 'Közreműködő hozzáadása';

  @override
  String get noCollaborators => 'Még nincsenek közreműködők';

  @override
  String get linkedPullRequests => 'Összekapcsolt pull requestek';

  @override
  String get noLinkedPullRequests =>
      'Még nincsenek összekapcsolt pull requestek';

  @override
  String get stopAgent => 'Ügynök leállítása';

  @override
  String get ticketProperties => 'Tulajdonságok';

  @override
  String get ticketTabIssue => 'Issue';

  @override
  String get ticketSelectPrompt =>
      'Válasszon jegyet a részletek megtekintéséhez';

  @override
  String get unassigned => 'Nincs hozzárendelve';

  @override
  String get ticketStatusBacklog => 'Backlog';

  @override
  String get ticketStatusOpen => 'Teendő';

  @override
  String get ticketStatusInProgress => 'Folyamatban';

  @override
  String get ticketStatusInReview => 'Átnézés alatt';

  @override
  String get ticketStatusDone => 'Kész';

  @override
  String get ticketStatusBlocked => 'Blokkolva';

  @override
  String get ticketStatusFailed => 'Sikertelen';

  @override
  String get ticketStatusCancelled => 'Megszakítva';

  @override
  String get notificationTicketAssigned => 'Jegy hozzárendelve';

  @override
  String get notificationTicketStatusChanged => 'Jegy állapota változott';

  @override
  String get priority => 'Prioritás';

  @override
  String get status => 'Állapot';

  @override
  String get assignee => 'Hozzárendelt';

  @override
  String get labels => 'Címkék';

  @override
  String get noLabelsYet => 'Még nincsenek címkék';

  @override
  String get clearLabels => 'Címkék törlése';

  @override
  String get pipelineStepAgentActivity => 'Ügynöktevékenység';

  @override
  String get runStatusCompleted => 'Befejezve';

  @override
  String get runStatusQueued => 'Várólistán';

  @override
  String get ticketDescription => 'Leírás';

  @override
  String get ticketPriorityNone => 'Nincs';

  @override
  String get ticketPriorityUrgent => 'Sürgős';

  @override
  String get ticketPriorityHigh => 'Magas';

  @override
  String get ticketPriorityMedium => 'Közepes';

  @override
  String get ticketPriorityLow => 'Alacsony';

  @override
  String get ticketViewList => 'Lista';

  @override
  String get ticketViewBoard => 'Tábla';

  @override
  String get ticketTitlePlaceholder => 'Issue címe';

  @override
  String get ticketDescriptionPlaceholder => 'Leírás hozzáadása…';

  @override
  String get createMore => 'Továbbiak létrehozása';

  @override
  String selectedCount(int count) {
    return '$count kijelölve';
  }

  @override
  String get clearSelection => 'Kijelölés törlése';

  @override
  String get bulkDeleteTitle => 'Jegyek törlése';

  @override
  String bulkDeleteMessage(int count) {
    return 'Törli a $count kijelölt jegyet? Ezt nem lehet visszavonni.';
  }

  @override
  String get assignTo => 'Hozzárendelés…';

  @override
  String get notificationsTitle => 'Értesítések';

  @override
  String get notificationsTooltip => 'Értesítések';

  @override
  String get notificationsEmpty => 'Minden elolvasva';

  @override
  String notificationsUnreadCount(int count) {
    return '$count olvasatlan';
  }

  @override
  String get notificationsMarkRead => 'Olvasottnak jelölés';

  @override
  String get notificationsMarkUnread => 'Olvasatlannak jelölés';

  @override
  String get notificationsEntryActions => 'Értesítési műveletek';

  @override
  String get markAllRead => 'Mind olvasottnak jelölése';

  @override
  String get noWorkspace => 'Nincs munkaterület';

  @override
  String get selectWorkspace => 'Munkaterület kiválasztása';

  @override
  String get navMemory => 'Memória';

  @override
  String get memoryTabFacts => 'Tények';

  @override
  String get memoryTabPolicies => 'Szabályzatok';

  @override
  String get memoryGraphShowFacts => 'Tények megjelenítése';

  @override
  String get memoryGraphHideFacts => 'Tények elrejtése';

  @override
  String get memoryGraphExpandAll => 'Minden tény kinyitása';

  @override
  String get memoryGraphCollapseAll => 'Minden tény összecsukása';

  @override
  String get memoryTabGraph => 'Tudásgráf';

  @override
  String get memoryNoWorkspace =>
      'Válasszon munkaterületet a memóriájának megtekintéséhez.';

  @override
  String get searchArticles => 'Cikkek keresése';

  @override
  String get filterAll => 'Mind';

  @override
  String get filterUnread => 'Olvasatlan';

  @override
  String get filterSaved => 'Mentett';

  @override
  String get saveArticle => 'Cikk mentése';

  @override
  String get removeFromSaved => 'Eltávolítás a mentettekből';

  @override
  String get filterBySource => 'Szűrés forrás szerint';

  @override
  String get viewAsList => 'Listanézet';

  @override
  String get viewAsGrid => 'Rácsnézet';

  @override
  String get noMatchingArticles => 'Nincs illeszkedő cikk';

  @override
  String get noMatchingArticlesBody =>
      'Próbáljon más keresést vagy forrásszűrőt.';

  @override
  String get allCaughtUp => 'Minden elolvasva';

  @override
  String get allCaughtUpBody =>
      'Nincsenek olvasatlan cikkek — nézzen vissza később.';

  @override
  String get openArticlesInAppDescription =>
      'Hivatkozások megnyitása a beépített olvasóban az alapértelmezett böngésző helyett.';

  @override
  String get blockAdsTrackersDescription =>
      'Hirdetések, követők és cookie-sávok eltávolítása az olvasóban megnyitott cikkekből.';

  @override
  String get agentQuestionHeader => 'Kérdés Önhöz';

  @override
  String get agentQuestionAnsweredLabel => 'Megválaszolva';

  @override
  String get agentQuestionFreeformHint => 'Írja be a válaszát…';

  @override
  String agentQuestionProgress(int index, int count) {
    return 'Kérdés: $index / $count';
  }

  @override
  String get agentQuestionSkip => 'Kihagyás';

  @override
  String get agentQuestionSkippedLabel => 'Kihagyva';

  @override
  String get agentQuestionTimedOutLabel => 'Lejárt az idő';

  @override
  String get agentQuestionTimeLeft => 'Válaszadásra hátralévő idő';

  @override
  String get agentQuestionFreeformOptionHint => 'Írja le saját szavaival…';

  @override
  String get reviewRequested => 'Átnézést kértek';

  @override
  String get noRepositoriesConfigured => 'Nincsenek beállított tárolók';

  @override
  String openedAgo(String age) {
    return 'Megnyitva $age';
  }

  @override
  String prTimelineOpened(String author) {
    return '$author megnyitotta ezt a pull requestet';
  }

  @override
  String prTimelineOpenedWithCommits(String author, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# committal',
      one: '# committal',
    );
    return '$author megnyitotta ezt a pull requestet $_temp0';
  }

  @override
  String prTimelineRequestedReview(String actor, String reviewers) {
    return '$actor átnézést kért tőle: $reviewers';
  }

  @override
  String prTimelineRemovedReviewRequest(String actor, String reviewers) {
    return '$actor eltávolította az átnézési kérést ettől: $reviewers';
  }

  @override
  String prTimelineRequestedAndRemovedReview(
    String actor,
    String requested,
    String removed,
  ) {
    return '$actor átnézést kért tőle: $requested, és eltávolította az átnézési kérést ettől: $removed';
  }

  @override
  String prTimelineAddedLabels(String actor, String labels, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'címkéket',
      one: 'címkét',
    );
    return '$actor hozzáadta a(z) $labels $_temp0';
  }

  @override
  String prTimelineRemovedLabels(String actor, String labels, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'címkéket',
      one: 'címkét',
    );
    return '$actor eltávolította a(z) $labels $_temp0';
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
      other: 'címkéket',
      one: 'címkét',
    );
    String _temp1 = intl.Intl.pluralLogic(
      removedCount,
      locale: localeName,
      other: 'címkéket',
      one: 'címkét',
    );
    return '$actor hozzáadta a(z) $added $_temp0 és eltávolította a(z) $removed $_temp1';
  }

  @override
  String prTimelineCommitted(String author) {
    return '$author commitolt';
  }

  @override
  String prTimelinePushedCommits(String author, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# commitot',
      one: '# commitot',
    );
    return '$author küldött $_temp0';
  }

  @override
  String prTimelineApproved(String author) {
    return '$author jóváhagyta ezeket a módosításokat';
  }

  @override
  String prTimelineChangesRequested(String author) {
    return '$author módosítást kért';
  }

  @override
  String prTimelineApprovedWithComments(String author, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count megjegyzést',
      one: '1 megjegyzést',
    );
    return '$author jóváhagyta ezeket a módosításokat, és $_temp0 hagyott';
  }

  @override
  String prTimelineChangesRequestedWithComments(String author, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count megjegyzést',
      one: '1 megjegyzést',
    );
    return '$author módosítást kért, és $_temp0 hagyott';
  }

  @override
  String prTimelineReviewedWithComments(String author, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count megjegyzést',
      one: '1 megjegyzést',
    );
    return '$author átnézte, és $_temp0 hagyott';
  }

  @override
  String prTimelineReviewed(String author) {
    return '$author átnézte';
  }

  @override
  String get prTimelineSomeone => 'Valaki';

  @override
  String get prHiddenCommentAbuse =>
      'Ezt a hozzászólást visszaélésként jelölték meg.';

  @override
  String get prHiddenCommentOffTopic =>
      'Ezt a hozzászólást témától eltérőként jelölték meg.';

  @override
  String get prHiddenCommentOutdated =>
      'Ezt a hozzászólást elavultként jelölték meg.';

  @override
  String get prHiddenCommentResolved =>
      'Ezt a hozzászólást megoldottként jelölték meg.';

  @override
  String get prHiddenCommentDuplicate =>
      'Ezt a hozzászólást duplikátumként jelölték meg.';

  @override
  String get prHiddenCommentSpam => 'Ezt a hozzászólást spamként jelölték meg.';

  @override
  String get prHiddenCommentLowQuality =>
      'Ezt a hozzászólást alacsony minőségűként jelölték meg.';

  @override
  String get prHiddenCommentOther =>
      'Ezt a hozzászólást rejtettként jelölték meg.';

  @override
  String get prHiddenCommentShow => 'Hozzászólás megjelenítése';

  @override
  String get prHiddenCommentHide => 'Hozzászólás elrejtése';

  @override
  String updatedAgo(String age) {
    return 'Frissítve $age';
  }

  @override
  String get checksPassing => 'Ellenőrzések rendben';

  @override
  String get checksRunning => 'Ellenőrzések futnak';

  @override
  String get needsYourReview => 'Az Ön átnézésére van szükség';

  @override
  String get checks => 'Ellenőrzések';

  @override
  String get noReviewersAssigned => 'Nincsenek hozzárendelt átnézők';

  @override
  String get noAssignees => 'Nincsenek hozzárendeltek';

  @override
  String get loadingEllipsis => 'Betöltés…';

  @override
  String get loadingChecks => 'Ellenőrzések betöltése…';

  @override
  String get noChecksYet => 'Még nem futott ellenőrzés';

  @override
  String get noChangesToReview => 'Nincs átnézendő változás';

  @override
  String prChecksCountFailed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sikertelen',
      one: '$count sikertelen',
    );
    return '$_temp0';
  }

  @override
  String prChecksCountRunning(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count folyamatban',
      one: '$count folyamatban',
    );
    return '$_temp0';
  }

  @override
  String prChecksCountSkipped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kihagyva',
      one: '$count kihagyva',
    );
    return '$_temp0';
  }

  @override
  String prChecksCountCancelled(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count megszakítva',
      one: '$count megszakítva',
    );
    return '$_temp0';
  }

  @override
  String prChecksCountNeutral(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count semleges',
      one: '$count semleges',
    );
    return '$_temp0';
  }

  @override
  String prChecksCountPassed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sikeres',
      one: '$count sikeres',
    );
    return '$_temp0';
  }

  @override
  String get prChecksOpenActions => 'Összes ellenőrzés megnyitása';

  @override
  String get prChecksFixWithAgent => 'Összes javítása ügynökkel';

  @override
  String prChecksMoreFailed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count további sikertelen ellenőrzés',
      one: '$count további sikertelen ellenőrzés',
    );
    return '$_temp0';
  }

  @override
  String get prCheckConclusionTimedOut => 'Időtúllépés';

  @override
  String get prCheckConclusionActionRequired => 'Beavatkozás szükséges';

  @override
  String get prCheckRerun => 'Újraindítás';

  @override
  String prCheckRerunNamed(String name) {
    return '$name újraindítása';
  }

  @override
  String prCheckRerunFailed(String name) {
    return 'Nem sikerült újraindítani: $name';
  }

  @override
  String get prCheckRerunNotRerunnable =>
      'Ez az ellenőrzés innen nem indítható újra. Csak a legutóbbi commit sikertelen vagy megszakított GitHub Actions feladata indítható újra.';

  @override
  String get prCheckRerunForbidden =>
      'A GitHub nem engedélyezte az újraindítást. A tárolóhoz írási jogosultság szükséges, a GitHub-alkalmazásnak pedig olvasási és írási jogosultság kell az Actions-höz.';

  @override
  String get showMore => 'Több megjelenítése';

  @override
  String get showLess => 'Kevesebb megjelenítése';

  @override
  String get backToPullRequests => 'Vissza a pull requestekhez';

  @override
  String get pullRequestNotFound => 'A pull request nem található';

  @override
  String get pullRequestNotFoundBody =>
      'Összefésülhették, lezárhatták vagy áthelyezhették.';

  @override
  String get couldntLoadPullRequest =>
      'Nem sikerült betölteni ezt a pull requestet';

  @override
  String get showDetails => 'Részletek megjelenítése';

  @override
  String get noDescriptionProvided => 'Nincs megadva leírás.';

  @override
  String get factsHint =>
      'A tények itt jelennek meg, ahogy az ügynökei tanulnak.';

  @override
  String get noFactsMatch => 'Nincs a keresésre illeszkedő tény';

  @override
  String get memoryLoadError => 'Nem sikerült betölteni a memóriát';

  @override
  String get sortRecent => 'Legújabb';

  @override
  String get sortConfidence => 'Bizonyosság';

  @override
  String get confidenceTooltip =>
      'Mennyire biztosak az ügynökök abban, hogy ez a tény igaz, 0-tól 100%-ig.';

  @override
  String get supersededTooltip => 'Egy újabb tény felülírta ezt.';

  @override
  String get domain => 'Tartomány';

  @override
  String get fitToView => 'Illesztés a nézethez';

  @override
  String get project => 'Projekt';

  @override
  String get newProject => 'Új projekt';

  @override
  String get editProject => 'Projekt szerkesztése';

  @override
  String get deleteProject => 'Projekt törlése';

  @override
  String get noProject => 'Nincs projekt';

  @override
  String get allTickets => 'Minden jegy';

  @override
  String get projectNamePlaceholder => 'Projekt neve';

  @override
  String get projectDescriptionPlaceholder => 'Leírás (nem kötelező)';

  @override
  String get projectColorLabel => 'Szín';

  @override
  String get noProjectsYet => 'Még nincsenek projektek';

  @override
  String get projectTicketsEmpty => 'Még nincsenek jegyek ebben a projektben';

  @override
  String get createProject => 'Projekt létrehozása';

  @override
  String projectProgress(int done, int total) {
    return '$done / $total kész';
  }

  @override
  String deleteProjectConfirm(String name) {
    return 'Törli a(z) „$name” projektet? A jegyei megmaradnak, és kikerülnek a projektből.';
  }

  @override
  String get projectStatusActive => 'Aktív';

  @override
  String get projectStatusCompleted => 'Befejezve';

  @override
  String get projectStatusArchived => 'Archiválva';

  @override
  String get markProjectCompleted => 'Befejezettnek jelölés';

  @override
  String get markProjectActive => 'Aktívnak jelölés';

  @override
  String get archiveProject => 'Archiválás';

  @override
  String get restoreProject => 'Visszaállítás';

  @override
  String get relations => 'Kapcsolatok';

  @override
  String get relateTo => 'Kapcsolás';

  @override
  String get relationSubIssueOf => 'Alissue-ja…';

  @override
  String get relationParentOf => 'Szülője…';

  @override
  String get relationBlockedBy => 'Blokkolja…';

  @override
  String get relationBlocking => 'Blokkol…';

  @override
  String get relationRelatedTo => 'Kapcsolódik…';

  @override
  String get relationDuplicateOf => 'Duplikátuma…';

  @override
  String get relationGroupParent => 'Szülő';

  @override
  String get relationGroupSubIssues => 'Alissue-k';

  @override
  String get relationGroupBlockedBy => 'Blokkolja';

  @override
  String get relationGroupBlocking => 'Blokkol';

  @override
  String get relationGroupRelated => 'Kapcsolódó';

  @override
  String get relationGroupDuplicateOf => 'Duplikátuma';

  @override
  String get relationGroupDuplicatedBy => 'Duplikálja';

  @override
  String get copyId => 'ID másolása';

  @override
  String get ticketIdCopied => 'Jegy-ID másolva';

  @override
  String get searchTicketsHint => 'Jegyek keresése…';

  @override
  String get noMatchingTickets => 'Nincs illeszkedő jegy';

  @override
  String get clearAll => 'Mind törlése';

  @override
  String reviewSummary(int prs, int repos) {
    String _temp0 = intl.Intl.pluralLogic(
      prs,
      locale: localeName,
      other: '# PR',
      one: '# PR',
    );
    String _temp1 = intl.Intl.pluralLogic(
      repos,
      locale: localeName,
      other: '# tárolóban',
      one: '# tárolóban',
    );
    return '$_temp0 vár az átnézésére $_temp1';
  }

  @override
  String get manageWorkspacesSubtitle =>
      'Nevezzen át egy munkaterületet, és módosítsa a jelét — válasszon egyet a bal oldalon a szerkesztéshez.';

  @override
  String workspaceReposMembers(int repos, int members) {
    String _temp0 = intl.Intl.pluralLogic(
      repos,
      locale: localeName,
      other: '$repos tároló',
      one: '1 tároló',
      zero: 'Nincs tároló',
    );
    String _temp1 = intl.Intl.pluralLogic(
      members,
      locale: localeName,
      other: '$members tag',
      one: '1 tag',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String get workspaceFactMembers => 'Tagok';

  @override
  String get identity => 'Identitás';

  @override
  String get uploadImage => 'Kép feltöltése';

  @override
  String get failedToSaveLogo =>
      'Nem sikerült menteni a logóképet. Győződjön meg róla, hogy az alkalmazás olvashatja a kijelölt fájlt.';

  @override
  String get workspaceLogoHint =>
      'PNG, JPG vagy GIF, legfeljebb 2 MB. Egyébként a munkaterület kezdőbetűjét használjuk.';

  @override
  String get workspaceNameFieldHelp =>
      'A váltóban, a morzsában és minden képernyőn megjelenik.';

  @override
  String get dangerZone => 'Veszélyzóna';

  @override
  String get deleteThisWorkspace => 'Munkaterület törlése';

  @override
  String deleteWorkspaceLongDescription(String name) {
    return 'Véglegesen eltávolítja a(z) $name munkaterületet, a tárolókapcsolatait, ügynökeit és memóriáját. Ezt nem lehet visszavonni.';
  }

  @override
  String get discard => 'Elvetés';

  @override
  String discardChangesQuestion(String name) {
    return 'Elveti a(z) $name mentetlen módosításait?';
  }

  @override
  String get workspaceUpdated => 'Munkaterület frissítve';

  @override
  String get editTitle => 'Cím szerkesztése';

  @override
  String get editDescription => 'Leírás szerkesztése';

  @override
  String get addDescription => 'Leírás hozzáadása';

  @override
  String get prTitlePlaceholder => 'Cím';

  @override
  String get prBodyPlaceholder => 'Hagyjon leírást';

  @override
  String get write => 'Írás';

  @override
  String get overview => 'Áttekintés';

  @override
  String get noFilesChanged => 'Nincs módosított fájl';

  @override
  String get diff => 'Diff';

  @override
  String get preview => 'Előnézet';

  @override
  String get imageDiffModeTwoUp => 'Kétoszlopos';

  @override
  String get imageDiffModeSwipe => 'Csúsztatás';

  @override
  String get imageDiffModeDifference => 'Eltérés';

  @override
  String imageDiffChangedPercent(String percent) {
    return '$percent% változott';
  }

  @override
  String get imageDiffPictures => 'Képek';

  @override
  String get imageDiffSource => 'Forrás';

  @override
  String get imageDiffDeleted => 'Törölve';

  @override
  String get imageDiffAdded => 'Hozzáadva';

  @override
  String imageDiffDimensions(int width, int height) {
    return 'Sz: ${width}px | M: ${height}px';
  }

  @override
  String get outdated => 'Elavult';

  @override
  String get outdatedComments => 'Elavult megjegyzések';

  @override
  String outdatedCountLabel(int count) {
    return '$count elavult';
  }

  @override
  String get prTemplateLabel => 'Sablon';

  @override
  String get prTemplateDefault => 'Alapértelmezett';

  @override
  String get addReviewers => 'Átnézők hozzáadása';

  @override
  String get reRequestReview => 'Átnézés újbóli kérése';

  @override
  String reRequestReviewFor(String label) {
    return 'Átnézés újbóli kérése tőle: $label';
  }

  @override
  String get addAssignees => 'Hozzárendeltek hozzáadása';

  @override
  String get addLabels => 'Címkék hozzáadása';

  @override
  String get searchLabels => 'Címkék keresése…';

  @override
  String get noMatchingLabels => 'Nincs egyező címke';

  @override
  String removeLabel(String label) {
    return '$label eltávolítása';
  }

  @override
  String get searchUsers => 'Emberek keresése…';

  @override
  String get searchReviewers => 'Emberek és csapatok keresése…';

  @override
  String get usersSectionLabel => 'Emberek';

  @override
  String get userStatusBusy => 'Elfoglalt';

  @override
  String get teamsSectionLabel => 'Csapatok';

  @override
  String get suggestedReviewers => 'Javasolt átnézők';

  @override
  String get noMatchingUsers => 'Nincs illeszkedő ember';

  @override
  String get noMatchingReviewers => 'Nincs találat';

  @override
  String get requiredByCodeOwners => 'A code ownerek megkövetelik';

  @override
  String get reviewRequestedWhenReady =>
      'Átnézést kérnek, amint készre jelölik';

  @override
  String get codeOwnerOfFile => 'Te vagy ennek a fájlnak a code ownere';

  @override
  String get prFilterOwnedFilesOnly =>
      'Csak azok a fájlok, amelyeknek code ownere vagyok';

  @override
  String reviewedOnBehalfOf(String login) {
    return '$login nevében';
  }

  @override
  String get team => 'Csapat';

  @override
  String get markdownBold => 'Félkövér';

  @override
  String get markdownItalic => 'Dőlt';

  @override
  String get markdownHeading => 'Címsor';

  @override
  String get markdownBulletList => 'Felsorolás';

  @override
  String get markdownChecklist => 'Ellenőrzőlista';

  @override
  String get markdownCode => 'Kód';

  @override
  String get markdownLink => 'Hivatkozás';

  @override
  String get markdownQuote => 'Idézet';

  @override
  String get markdownTabIndentHint =>
      'A Tab itt behúzást végez. Nyomja meg az Esc billentyűt, majd a Tab billentyűt a következő vezérlőelemre lépéshez.';

  @override
  String get messageAuthorYou => 'Ön';

  @override
  String systemMessageLabel(String content) {
    return 'Rendszer: $content';
  }

  @override
  String retryUploadNamed(String name) {
    return '$name feltöltésének újrapróbálása';
  }

  @override
  String selectItemNamed(String name) {
    return '$name kijelölése';
  }

  @override
  String get linkPullRequest => 'Pull request összekapcsolása';

  @override
  String get addRelation => 'Kapcsolat hozzáadása';

  @override
  String get playbackPosition => 'Lejátszási pozíció';

  @override
  String get prNewChangesRefreshDiff => 'Új módosítások — Diff frissítése';

  @override
  String get notificationsDeliverySchedule => 'Kézbesítési ütemezés';

  @override
  String get notificationsDeliveryScheduleSubtitle =>
      'Hogyan csoportosítjuk és kézbesítjük a nem sürgős értesítéseket.';

  @override
  String get notificationsDeliveryRealtime => 'Valós idejű';

  @override
  String get notificationsDeliveryEvery2Hours => '2 óránként';

  @override
  String get notificationsDeliveryDailyDigest => 'Napi összesítő';

  @override
  String get notificationsQuietHours => 'Csendes órák';

  @override
  String notificationsQuietHoursOn(String start, String end) {
    return 'A nem sürgős értesítések szüneteltetve $start–$end között.';
  }

  @override
  String get notificationsQuietHoursOff =>
      'A nem sürgős értesítések bármikor kézbesítésre kerülnek.';

  @override
  String get toolCalls => 'Eszközhívások';

  @override
  String get markdownSupported => 'A Markdown támogatott';

  @override
  String get markdownAttachImages => 'Kattintson képek hozzáadásához';

  @override
  String failedToUpdateTitle(String error) {
    return 'Nem sikerült frissíteni a címet: $error';
  }

  @override
  String failedToUpdateDescription(String error) {
    return 'Nem sikerült frissíteni a leírást: $error';
  }

  @override
  String failedToUpdateReviewers(String error) {
    return 'Nem sikerült frissíteni az átnézőket: $error';
  }

  @override
  String failedToUpdateAssignees(String error) {
    return 'Nem sikerült frissíteni a hozzárendelteket: $error';
  }

  @override
  String failedToUpdateLabels(String error) {
    return 'A címkéket nem sikerült frissíteni: $error';
  }

  @override
  String get discardChangesConfirm => 'Elveti a módosításait?';

  @override
  String get newPr => 'Új PR';

  @override
  String get openPullRequest => 'Pull request megnyitása';

  @override
  String get composePrSubtitle =>
      'Egy már küldött ágról — ügynökök vagy jegyek nélkül';

  @override
  String get createAsDraft => 'Létrehozás piszkozatként';

  @override
  String get composePrPickBranches =>
      'Válasszon alap- és összehasonlító ágat a módosítások előnézetéhez.';

  @override
  String get composePrNothingToCompare =>
      'Nincs különbség ezek között az ágak között.';

  @override
  String get repository => 'Tároló';

  @override
  String get baseBranchLabel => 'Alap';

  @override
  String get compareBranchLabel => 'Összehasonlítás';

  @override
  String get selectBranch => 'Ág kiválasztása';

  @override
  String get navMeetings => 'Megbeszélések';

  @override
  String get meetingsNoWorkspace =>
      'Válasszon munkaterületet a megbeszélések megtekintéséhez.';

  @override
  String get meetingsEmpty => 'Még nincsenek megbeszélések';

  @override
  String get meetingsEmptyHint =>
      'Vegye fel az első megbeszélését — a hang ezen az eszközön marad, és az ügynök jegyzetekké, döntésekké és teendőkké alakítja.';

  @override
  String get meetingNotesHint =>
      'Vessen fel gyors jegyzeteket — az ügynök a megbeszélés után kibővíti őket.';

  @override
  String get meetingSpeakerMe => 'Ön';

  @override
  String get meetingStatusRecording => 'Felvétel';

  @override
  String get meetingStatusPaused => 'Szüneteltetve';

  @override
  String get meetingStatusProcessing => 'Feldolgozás';

  @override
  String get meetingStatusDone => 'Kész';

  @override
  String get meetingStatusFailed => 'Sikertelen';

  @override
  String get meetingsSubtitle =>
      'Ezen az eszközön rögzítve és átírva, majd egy ügynök összefoglalja.';

  @override
  String get meetingsRecordMeeting => 'Megbeszélés felvétele';

  @override
  String meetingsProcessingNow(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# feldolgozás alatt',
      one: '# feldolgozás alatt',
    );
    return '$_temp0';
  }

  @override
  String get meetingsLiveOpen => 'Felvétel megnyitása';

  @override
  String get meetingTemplateShort => 'Sablon';

  @override
  String get meetingsFilterAll => 'Mind';

  @override
  String get meetingsFilterDone => 'Kész';

  @override
  String get meetingsFilterProcessing => 'Feldolgozás';

  @override
  String get meetingsSearchHint => 'Szűrés cím, személy, alkalmazás szerint…';

  @override
  String get meetingsBucketToday => 'Ma';

  @override
  String get meetingsBucketYesterday => 'Tegnap';

  @override
  String get meetingsBucketEarlierThisWeek => 'A hét korábbi része';

  @override
  String get meetingsBucketLastWeek => 'Múlt hét';

  @override
  String get meetingsBucketOlder => 'Régebbi';

  @override
  String meetingsDecisionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# döntés',
      one: '# döntés',
    );
    return '$_temp0';
  }

  @override
  String meetingsActionItemsProgress(int done, int total) {
    return '$done / $total teendő';
  }

  @override
  String get meetingsTranscribing => 'átírás és összefoglalás…';

  @override
  String get meetingsOpenAction => 'Megnyitás';

  @override
  String get meetingsStopProcessing => 'Leállítás';

  @override
  String get meetingsStillTranscribing =>
      'Még átírás alatt — az összefoglaló a befejezéskor jelenik meg.';

  @override
  String get meetingsNoMatch => 'Nincs illeszkedő megbeszélés';

  @override
  String get meetingsNoMatchHint =>
      'Próbáljon más szűrőt vagy keresőkifejezést.';

  @override
  String get meetingBackAllMeetings => 'Minden megbeszélés';

  @override
  String get meetingReRunSummary => 'Összefoglaló újrafuttatása';

  @override
  String get meetingExport => 'Exportálás';

  @override
  String get meetingAugmentingBanner =>
      'Jegyzeteinek bővítése az átiratból — döntések és teendők kinyerése…';

  @override
  String get meetingTabNotes => 'Jegyzetek';

  @override
  String get meetingTabTranscript => 'Átirat';

  @override
  String get meetingTabActionItems => 'Teendők';

  @override
  String get meetingTabDecisions => 'Döntések';

  @override
  String get meetingNotesEnhancedToggle => 'Bővített';

  @override
  String get meetingNotesYoursToggle => 'Az Ön jegyzetei';

  @override
  String get meetingEnhancedByAgent => 'Ügynök által bővítve · átiratból';

  @override
  String get meetingEnhancedPending =>
      'Az ügynök még dolgozik ezen az összefoglalón.';

  @override
  String get meetingNotesEmpty => 'Még nincsenek bővített jegyzetek.';

  @override
  String get meetingNotesSavedLocally => 'Helyben mentve';

  @override
  String get meetingNotesSaving => 'Mentés…';

  @override
  String get meetingViewFullTranscript => 'Teljes átirat megtekintése';

  @override
  String get meetingTranscriptSearchHint => 'Keresés az átiratban…';

  @override
  String get meetingSpeakerEveryone => 'Mindenki';

  @override
  String get meetingSpeakerOthers => 'Mások';

  @override
  String get meetingTranscriptEmpty => 'Még nincs átirat.';

  @override
  String get meetingActionItemsEmpty => 'Nem lettek kinyerve teendők.';

  @override
  String get meetingActionItemFrom => 'ebből a megbeszélésből';

  @override
  String get meetingCreateTicket => 'Jegy létrehozása';

  @override
  String meetingTicketCreated(String key) {
    return 'A(z) $key jegy létrehozva és kiosztva.';
  }

  @override
  String get meetingTicketFailed => 'Nem sikerült létrehozni a jegyet.';

  @override
  String get meetingDecisionsEmpty => 'Nincsenek rögzített döntések.';

  @override
  String get meetingEditTitle => 'Cím szerkesztése';

  @override
  String get meetingTitleLabel => 'Cím';

  @override
  String get meetingAddActionItem => 'Teendő hozzáadása';

  @override
  String get meetingEditActionItem => 'Teendő szerkesztése';

  @override
  String get meetingDeleteActionItem => 'Teendő törlése';

  @override
  String get meetingActionItemContentLabel => 'Teendő';

  @override
  String get meetingActionItemContentHint => 'Mit kell tenni?';

  @override
  String get meetingActionItemOwnerLabel => 'Tulajdonos';

  @override
  String get meetingActionItemOwnerHint => 'Ki a felelős? (nem kötelező)';

  @override
  String get meetingAddDecision => 'Döntés hozzáadása';

  @override
  String get meetingEditDecision => 'Döntés szerkesztése';

  @override
  String get meetingDeleteDecision => 'Döntés törlése';

  @override
  String get meetingDecisionContentLabel => 'Döntés';

  @override
  String get meetingDecisionContentHint => 'Mit döntöttek?';

  @override
  String get meetingReRunStarted =>
      'Az összefoglaló újrafuttatása az átiraton…';

  @override
  String get meetingReRunNoTranscript =>
      'Még nincs átirat, amit összefoglalhatnánk.';

  @override
  String get meetingNotesEmptyDescription =>
      'Hozza létre őket az átiratból, vagy írja meg a sajátját.';

  @override
  String get meetingNotesGenerate => 'Jegyzetek létrehozása';

  @override
  String get meetingNotesWriteOwn => 'Saját jegyzet írása';

  @override
  String get meetingNothingTranscribed => 'Semmi sem lett átírva.';

  @override
  String get meetingNothingTranscribedDescription =>
      'Nincs összefoglalható átirat, de a saját jegyzeteit így is vezetheti.';

  @override
  String get meetingOverviewSpeakers => 'Beszélők';

  @override
  String get meetingOverviewSpeakersEmpty =>
      'A beszélőnkénti beszédidő megjelenik, amint elkészül az átirat.';

  @override
  String meetingOverviewMoreSpeakers(int count) {
    return '+$count további';
  }

  @override
  String meetingOverviewSpeakerShare(
    String name,
    String share,
    String duration,
  ) {
    return '$name: a beszédidő $share része, $duration';
  }

  @override
  String get meetingOverviewActionItemsAllDone => 'Minden teendő elkészült.';

  @override
  String meetingOverviewViewAll(int count) {
    return 'Összes megjelenítése ($count)';
  }

  @override
  String get meetingExportCopied =>
      'Jegyzetek a vágólapra másolva Markdownként.';

  @override
  String get meetingExportSaved => 'Megbeszélés exportálva.';

  @override
  String meetingExportFailed(String error) {
    return 'Az exportálás sikertelen: $error';
  }

  @override
  String get meetingExportNothing => 'Még nincs mit exportálni.';

  @override
  String get meetingPlaybackPlay => 'Lejátszás';

  @override
  String get meetingPlaybackPause => 'Szünet';

  @override
  String get meetingPlaybackUnavailable =>
      'A hanglejátszás nem érhető el ezen az eszközön.';

  @override
  String get meetingDetectedTitle => 'Megbeszélés észlelve';

  @override
  String meetingDetectedSubtitle(String label) {
    return 'Úgy tűnik, a(z) „$label” folyamatban van. Felvegye?';
  }

  @override
  String get meetingDetectedSubtitleGeneric =>
      'Úgy tűnik, megbeszélés van folyamatban. Felvegye?';

  @override
  String get meetingDetectedDismiss => 'Elvetés';

  @override
  String get meetingAutoStopTitle =>
      'Ez a megbeszélés véget értnek tűnik. Leállítja a felvételt?';

  @override
  String get meetingAutoStopStop => 'Leállítás';

  @override
  String get meetingAutoStopKeep => 'Felvétel folytatása';

  @override
  String get meetingAutoDetect => 'Megbeszélések automatikus észlelése';

  @override
  String get meetingAutoDetectDescription =>
      'Figyeli a naptárt és a konferenciaalkalmazásokat, és felajánlja a felvételt, amikor egy megbeszélés kezdődik.';

  @override
  String get meetingsRecordingCrumb => 'Felvétel…';

  @override
  String get meetingRecordTitleHint => 'Megbeszélés címe';

  @override
  String get meetingRecordTappingLabel => 'Rögzítés:';

  @override
  String get meetingRecordMic => 'Mikrofon';

  @override
  String get meetingRecordSystemAudio => 'Rendszerhang';

  @override
  String get meetingRecordPause => 'Szünet';

  @override
  String get meetingRecordResume => 'Folytatás';

  @override
  String get meetingRecordStop => 'Leállítás és összefoglalás';

  @override
  String get meetingRecordYourNotes => 'Az Ön jegyzetei';

  @override
  String get meetingRecordNotesPlaceholder =>
      'Gépeljen, amíg hallgat. Néhány töredék elég — a leállítás után az ügynök kibővíti őket az átiratból.';

  @override
  String get meetingRecordLiveTranscript => 'Élő átirat';

  @override
  String get meetingRecordDecoding => 'helyi dekódolás';

  @override
  String get meetingRecordListening =>
      'Figyelés… a beszéd egy-két másodpercen belül itt jelenik meg, Ön / Mások címkével.';

  @override
  String get meetingRecordPausedHint =>
      'Szüneteltetve — a hangot figyelmen kívül hagyjuk a folytatásig.';

  @override
  String get meetingRecordNotActive => 'Nincs aktív felvétel.';

  @override
  String get meetingHudRecording => 'felvétel';

  @override
  String get meetingHudPaused => 'szüneteltetve';

  @override
  String get meetingHudOpen => 'Megnyitás';

  @override
  String get meetingHudStop => 'Leállítás';

  @override
  String get meetingToolbarPopOut => 'Kiemelés';

  @override
  String get meetingToolbarHoldToStop => 'Nyomva tartva leállítja a felvételt';

  @override
  String get meetingToolbarSemanticLabel => 'Megbeszélésfelvétel eszköztár';

  @override
  String get orchestrate => 'Orchestrálás';

  @override
  String get messageFailed => 'A futtatás sikertelen';

  @override
  String get turnLimitReached =>
      'Megállt a körkorlátnál — válaszoljon a folytatáshoz';

  @override
  String get retried => 'Újrapróbálva';

  @override
  String replyingTo(String name) {
    return 'válasz neki: $name';
  }

  @override
  String get transcriptThinking => 'Gondolkodás…';

  @override
  String transcriptThoughtFor(String duration) {
    return 'Gondolkodott $duration';
  }

  @override
  String get transcriptStatusMakingEdits => 'Szerkesztés…';

  @override
  String get transcriptStatusReadingFiles => 'Fájlok olvasása…';

  @override
  String get transcriptStatusSearching => 'Kódbázis keresése…';

  @override
  String get transcriptStatusRunningCommands => 'Parancsok futtatása…';

  @override
  String get transcriptStatusResponding => 'Válaszolás…';

  @override
  String transcriptStatusRunningTool(String tool) {
    return '$tool futtatása…';
  }

  @override
  String get transcriptInput => 'Bemenet';

  @override
  String get transcriptOutput => 'Kimenet';

  @override
  String get transcriptErrorLabel => 'Hiba';

  @override
  String get transcriptSandboxBlocked => 'A homokozó blokkolt egy műveletet';

  @override
  String transcriptShowFullOutput(int kb) {
    return 'Teljes kimenet megjelenítése (+$kb KB)';
  }

  @override
  String transcriptShowAllLines(int count) {
    return 'Mind a $count sor megjelenítése';
  }

  @override
  String transcriptShowingFirstLines(int count) {
    return 'Az első $count sor';
  }

  @override
  String get transcriptGrepNoMatches => 'Nincs találat';

  @override
  String transcriptGrepStats(int matches, int files) {
    String _temp0 = intl.Intl.pluralLogic(
      matches,
      locale: localeName,
      other: '# találat',
      one: '# találat',
    );
    String _temp1 = intl.Intl.pluralLogic(
      files,
      locale: localeName,
      other: '# fájl',
      one: '# fájl',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String meetingSpeakerPerson(int number) {
    return '$number. személy';
  }

  @override
  String get meetingRenameSpeakerTooltip => 'Beszélő átnevezése';

  @override
  String get meetingRenameSpeakerTitle => 'Beszélő átnevezése';

  @override
  String get meetingSpeakerNameLabel => 'Név';

  @override
  String get meetingSpeakerSuggestFromCalendar =>
      'A megbeszélés meghívottaiból';

  @override
  String get meetingRenameSpeakerApplyAll =>
      'Alkalmazás ennek a beszélőnek minden blokkjára';

  @override
  String get meetingRenameSpeakerScopeHint =>
      'Ha ki van kapcsolva, csak a kijelölt sor kerül átnevezésre.';

  @override
  String get meetingLinkEvent => 'Eseményhez kapcsolás';

  @override
  String get meetingChangeEvent => 'Esemény módosítása';

  @override
  String get meetingLinkEventTitle => 'Naptáreseményhez kapcsolás';

  @override
  String get meetingLinkEventSearchHint => 'Események keresése';

  @override
  String get meetingLinkEventEmpty => 'Nincsenek közeli naptáresemények';

  @override
  String get meetingUnlinkEvent => 'Kapcsolat eltávolítása';

  @override
  String get calendarLinkExistingMeeting => 'Meglévő megbeszéléshez kapcsolás';

  @override
  String get calendarLinkMeetingTitle => 'Megbeszélés kapcsolása';

  @override
  String get calendarLinkMeetingSearchHint => 'Megbeszélések keresése';

  @override
  String get calendarLinkMeetingEmpty => 'Nincs kapcsolható megbeszélés';

  @override
  String get meetingRenameSpeakerFailed => 'Nem sikerült átnevezni a beszélőt';

  @override
  String get calendarLinkUpdateFailed =>
      'Nem sikerült frissíteni a naptárkapcsolatot';

  @override
  String get rename => 'Átnevezés';

  @override
  String get notNow => 'Most nem';

  @override
  String get meetingSaveVoiceProfileTitle => 'Hangprofil mentése?';

  @override
  String meetingSaveVoiceProfileBody(String name) {
    return 'Ismerje fel automatikusan $name hangját a jövőbeli megbeszéléseken a hanglenyomat mentésével.';
  }

  @override
  String meetingVoiceProfileSaved(String name) {
    return 'Hangprofil mentve: $name';
  }

  @override
  String get meetingVoiceProfileSaveFailed =>
      'Nem sikerült menteni a hangprofilt';

  @override
  String get voiceProfilesSection => 'Hangprofilok';

  @override
  String get voiceProfilesDescription =>
      'A mentett hangokat a jövőbeli megbeszéléseken automatikusan felismerik.';

  @override
  String get voiceProfilesEmpty =>
      'Még nincsenek mentett hangok. Nevezzen meg egy beszélőt egy megbeszélés-átiratban, majd válassza a „Hangprofil mentése” lehetőséget.';

  @override
  String voiceProfileSamples(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# minta',
      one: '# minta',
    );
    return '$_temp0';
  }

  @override
  String get renameVoiceProfileTitle => 'Hangprofil átnevezése';

  @override
  String get deleteVoiceProfileTitle => 'Törli a hangprofilt?';

  @override
  String deleteVoiceProfileBody(String name) {
    return 'Leállítja $name felismerését? A mentett hanglenyomata törlődik. A korábbi megbeszéléseken már alkalmazott nevek megmaradnak.';
  }

  @override
  String get connectedLabel => 'Csatlakoztatva';

  @override
  String get ideTabGeneral => 'Általános';

  @override
  String get ideTabExplorer => 'Böngésző';

  @override
  String get ideTabSourceControl => 'Verziókezelés';

  @override
  String get generalSectionTodos => 'Teendők';

  @override
  String get generalSectionGoals => 'Célok';

  @override
  String get goalRunStatusActive => 'Aktív';

  @override
  String get goalRunStatusPaused => 'Szüneteltetve';

  @override
  String get goalRunStatusCompleted => 'Befejezve';

  @override
  String get goalRunStatusFailed => 'Sikertelen';

  @override
  String get goalRunStatusCancelled => 'Megszakítva';

  @override
  String get goalRunStatusBudgetExhausted => 'Költségkeret kimerítve';

  @override
  String get goalRunPause => 'Cél szüneteltetése';

  @override
  String get goalRunResume => 'Cél folytatása';

  @override
  String goalRunResumeRaise(String cap) {
    return 'Folytatás · keret emelése $cap értékre';
  }

  @override
  String get goalRunStop => 'Cél leállítása';

  @override
  String get generalSectionAgents => 'Ügynökök';

  @override
  String get generalSectionTerminals => 'Terminálok';

  @override
  String get generalTodosEmpty => 'Még nincsenek teendők';

  @override
  String agentsPanelStopChild(String title) {
    return '$title leállítása';
  }

  @override
  String get agentMessageKindQuestion => 'Kérdés';

  @override
  String get agentMessageKindAnswer => 'Válasz';

  @override
  String get agentMessageKindProgress => 'Előrehaladás';

  @override
  String get agentMessageKindReport => 'Jelentés';

  @override
  String agentMessageRowSemantics(String from, String to) {
    return 'Üzenet innen: $from, ide: $to';
  }

  @override
  String agentMessageOpenConversation(String title) {
    return '$title megnyitása';
  }

  @override
  String get generalTerminalsEmpty => 'Nincsenek nyitott terminálok';

  @override
  String get generalSectionBrowsers => 'Böngészők';

  @override
  String get generalSectionComputers => 'Számítógépek';

  @override
  String get generalBrowsersEmpty => 'Nincsenek nyitott böngészők';

  @override
  String get generalComputersEmpty => 'Nincsenek nyitott számítógépek';

  @override
  String get generalSectionPhones => 'Telefonok';

  @override
  String get generalPhonesEmpty => 'Nincsenek nyitott telefonok';

  @override
  String get pauseAgent => 'Ügynök szüneteltetése';

  @override
  String get resumeAgent => 'Ügynök folytatása';

  @override
  String get agentCannotPause =>
      'Ez az ügynök nem szüneteltethető — állítsa le helyette.';

  @override
  String get goalClear => 'Cél törlése';

  @override
  String get undoLabelGoalClear => 'cél törlése';

  @override
  String get todoStatusPending => 'Nincs elkezdve';

  @override
  String get todoStatusInProgress => 'Folyamatban';

  @override
  String get todoStatusCompleted => 'Kész';

  @override
  String get reorderTodo => 'Teendő átrendezése';

  @override
  String get focusTerminal => 'Terminál fókusza';

  @override
  String get focusMachine => 'Gép fókusza';

  @override
  String get focusBrowser => 'Böngésző fókusza';

  @override
  String get todoEditorTitle => 'Teendők szerkesztése';

  @override
  String get todoEditorHint =>
      'Soronként egy tétel. Használja: - [ ] függőben, - [~] folyamatban, - [x] kész.';

  @override
  String get todoNeedsText => 'Adjon szöveget a parancs után';

  @override
  String get todoNotFound => 'Nincs illeszkedő teendő';

  @override
  String get todoCleared => 'A teendőlista törölve';

  @override
  String get todoNothingToCopy => 'Nincs mit másolni';

  @override
  String todoAdded(String content) {
    return 'Hozzáadva: „$content”';
  }

  @override
  String todoStarted(String content) {
    return 'Elkezdve: „$content”';
  }

  @override
  String todoCompleted(String content) {
    return 'Befejezve: „$content”';
  }

  @override
  String todoRemoved(String content) {
    return 'Eltávolítva: „$content”';
  }

  @override
  String todoCopied(int count) {
    return '$count tétel másolva';
  }

  @override
  String todoImported(int count) {
    return '$count tétel importálva';
  }

  @override
  String todoUnknownSubcommand(String name) {
    return 'Ismeretlen teendőparancs: „$name”';
  }

  @override
  String get terminal => 'Terminál';

  @override
  String get ideCloseTab => 'Lap bezárása';

  @override
  String get ideReopenClosedTab => 'Bezárt lap újranyitása';

  @override
  String get ideSplitEditor => 'Szerkesztő osztása';

  @override
  String get ideSplitRight => 'Osztás jobbra';

  @override
  String get ideSplitDown => 'Osztás lefelé';

  @override
  String get ideSplitLeft => 'Osztás balra';

  @override
  String get ideSplitUp => 'Osztás felfelé';

  @override
  String get ideCloseGroup => 'Csoport bezárása';

  @override
  String get ideCloseOthers => 'Többi bezárása';

  @override
  String get ideCloseToRight => 'Jobbra lévők bezárása';

  @override
  String get ideCloseSaved => 'Mentettek bezárása';

  @override
  String get ideCloseAll => 'Mind bezárása';

  @override
  String get ideSplit => 'Osztás';

  @override
  String get ideToggleSidebar => 'Oldalsáv váltása';

  @override
  String get ideNewTab => 'Szerkesztő megnyitása';

  @override
  String get ideNewTabMenu => 'Új lap';

  @override
  String ideReviewCodeInRepo(String repo) {
    return 'Kód átnézése ($repo)';
  }

  @override
  String get ideRevertConfirmTitle => 'Módosítások visszavonása';

  @override
  String get ideRevertUntracked => 'A nem követett fájlok nem vonhatók vissza';

  @override
  String get ideRevertFailed =>
      'Nem sikerült visszaállítani a fájlokat. A beszélgetés worktree-je lehet, hogy nem elérhető.';

  @override
  String ideRevertSomeSkipped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# fájlt',
      one: '# fájlt',
    );
    return '$_temp0 nem sikerült visszaállítani (nem követett).';
  }

  @override
  String get ideSearchMatchCase => 'Kis- és nagybetű';

  @override
  String get ideSearchWholeWord => 'Teljes szó';

  @override
  String get ideSearchRegex => 'Regex';

  @override
  String get ideSearchFilters => 'Keresési szűrők';

  @override
  String get ideSearchFilesToInclude => 'Bevonandó fájlok';

  @override
  String get ideSearchFilesToExclude => 'Kizárandó fájlok';

  @override
  String get ideNoOpenTabs =>
      'Nincsenek nyitott lapok — használja a + jelet a megnyitáshoz';

  @override
  String get ideBrowserAddressHint => 'Cím vagy keresés';

  @override
  String get ideSimpleWebBrowser => 'Egyszerű webböngésző';

  @override
  String get ideWebBrowser => 'Webböngésző';

  @override
  String get ideBrowserEnterUrl =>
      'Adjon meg egy URL-t a címsorban a böngészés megkezdéséhez';

  @override
  String get ideCodeServer => 'Szerkesztő';

  @override
  String ideUnsavedChangesTitle(String fileName) {
    return 'Menti a(z) $fileName módosításait?';
  }

  @override
  String get ideUnsavedChangesBody =>
      'A módosítások elvesznek, ha nem menti őket.';

  @override
  String get ideDontSave => 'Ne mentse';

  @override
  String get editorAutoSave => 'Automatikus mentés';

  @override
  String get editorAutoSaveDescription =>
      'A beágyazott szerkesztő módosításainak automatikus mentése.';

  @override
  String get editorAutoSaveOff => 'Ki';

  @override
  String get editorAutoSaveAfterDelay => 'Késleltetés után';

  @override
  String get editorAutoSaveOnFocusChange => 'Fókuszváltáskor';

  @override
  String get ideCodeServerUnavailable =>
      'A code-server nem érhető el ezen a szerveren';

  @override
  String get ideCodeServerUnavailableHint =>
      'Telepítse a code-servert (coder/code-server) a szervergépen, majd nyissa újra a szerkesztőt.';

  @override
  String get ideCodeServerInstalling => 'Szerkesztő előkészítése…';

  @override
  String get ideCodeServerOpenInBrowser => 'Szerkesztő megnyitása böngészőben';

  @override
  String get ideCodeServerError => 'Nem sikerült megnyitni a szerkesztőt';

  @override
  String get paneSuspendedCaption =>
      'Felfüggesztve az erőforrások kíméléséhez — fókuszáláskor újratöltődik';

  @override
  String get ideFolderLoadFailed => 'Nem sikerült betölteni ezt a mappát';

  @override
  String get ideFileSearchFailed => 'Nem sikerült fájlokat keresni';

  @override
  String get ideSearchInFiles => 'Keresés a fájlokban';

  @override
  String get ideNoContentMatches => 'Nincs találat';

  @override
  String get ideSourceControlCreatePr => 'Pull request létrehozása';

  @override
  String get ideSourceControlNoChanges => 'Nincsenek módosítások';

  @override
  String get noReposInConversation =>
      'Nincsenek tárolók ebben a beszélgetésben';

  @override
  String get ideSourceControlNoSpace =>
      'Nyisson beszélgetést a módosításainak megtekintéséhez';

  @override
  String get ideFileLoading => 'Betöltés…';

  @override
  String get ideFileBinary => 'Bináris fájl';

  @override
  String get mcpApprovalMode => 'Eszközjóváhagyás';

  @override
  String get mcpApprovalModeDescription =>
      'A Control Center saját eszközeinek mely műveletei futnak kérdés nélkül, amikor az MCP-végponton vagy az ügynökein keresztül hívják őket. Az olvasás mindig engedélyezett; a magasabb szintek rákérdeznek. A futtatáson belüli szerverek az adott futtatás műveleti szabályzatát követik.';

  @override
  String get mcpApprovalAlwaysAsk => 'Mindig kérdezzen';

  @override
  String get mcpApprovalWrite => 'Írások automatikus jóváhagyása';

  @override
  String get mcpApprovalYolo => 'Minden automatikus jóváhagyása';

  @override
  String get mcpReconnect => 'Újracsatlakozás';

  @override
  String get mcpStatusConnected => 'Csatlakoztatva';

  @override
  String get mcpStatusConnecting => 'Csatlakozás…';

  @override
  String get mcpStatusNeedsAuth => 'Felhatalmazás szükséges';

  @override
  String get mcpStatusFailed => 'Sikertelen';

  @override
  String get mcpStatusCircuitOpen => 'Szüneteltetve';

  @override
  String get mcpStatusDisabled => 'Letiltva';

  @override
  String get providersAndModels => 'Szolgáltatók és modellek';

  @override
  String get providersAndModelsDescription =>
      'Listázza a beépített ügynök minden szolgáltatóját — állítson be API-kulcsot, vagy jelentkezzen be a böngészőjével, tekintse meg a csatlakoztatott szolgáltatók modelljeit és árait, és szabályozza, mely szolgáltatókat használhatja ez a munkaterület.';

  @override
  String get syncNow => 'Szinkronizálás most';

  @override
  String syncNowResult(int applied, int failed) {
    return 'Szinkron kész — $applied alkalmazva, $failed sikertelen';
  }

  @override
  String syncNowFailed(String error) {
    return 'A szinkron sikertelen: $error';
  }

  @override
  String get denied => 'Tiltva';

  @override
  String get allowed => 'Engedélyezve';

  @override
  String allowProviderSemantic(String provider) {
    return '$provider engedélyezése';
  }

  @override
  String enabledViaEnv(String key) {
    return 'Engedélyezve $key révén';
  }

  @override
  String costPerMillion(String input, String output) {
    return '$input / $output 1M-ként';
  }

  @override
  String contextTokens(String tokens) {
    return '$tokens kontextus';
  }

  @override
  String get subscriptionUsage => 'Előfizetés használata';

  @override
  String get subscriptionUsageUnavailable => 'Nem elérhető';

  @override
  String get subscriptionUsageExhausted => 'Kvóta kimerítve';

  @override
  String get subscriptionUsageSignInRequired => 'Jelentkezzen be újra';

  @override
  String get subscriptionUsageSignInExpired =>
      'A bejelentkezés lejárt, a következő futtatáskor megújul';

  @override
  String subscriptionUsagePercentUsed(int percent) {
    return '$percent% felhasználva';
  }

  @override
  String resetsIn(String duration) {
    return 'Visszaáll $duration múlva';
  }

  @override
  String get feedbackHelpful => 'Ez hasznos volt';

  @override
  String get feedbackNotHelpful => 'Ez nem volt hasznos';

  @override
  String get modeAgent => 'Ügynök';

  @override
  String get modePlan => 'Terv';

  @override
  String get modeReview => 'Átnézés';

  @override
  String get modeOrchestrate => 'Orchestrálás';

  @override
  String get modeAgentDescription =>
      'A feladaton dolgozik: olvas, fájlokat szerkeszt és parancsokat futtat.';

  @override
  String get modePlanDescription =>
      'Olvas, és jóváhagyásra tervet javasol. Addig nem változtat semmit, amíg Ön nem hagyja jóvá.';

  @override
  String get modeReviewDescription =>
      'Átnézi a munkát, és megállapításokról számol be. Semmit nem változtat.';

  @override
  String get modeOrchestrateDescription =>
      'A munkát gyermekbeszélgetésekre bízza, és felügyeli azokat. Maga nem szerkeszthet fájlokat és nem futtathat parancsokat.';

  @override
  String get editorTheme => 'Szerkesztőtéma';

  @override
  String get editorThemeDescription =>
      'Importáljon egy VS Code színtémát, hogy a beágyazott diff és szerkesztő illeszkedjen az IDE-jéhez.';

  @override
  String get editorThemePasteHint =>
      'Illessze be egy VS Code színtéma JSON-fájl tartalmát';

  @override
  String get editorThemeImported => 'Téma importálva';

  @override
  String get editorThemeInvalid => 'Ez nem tűnik érvényes VS Code témának';

  @override
  String get importTheme => 'Téma importálása';

  @override
  String get clearTheme => 'Téma törlése';

  @override
  String get openInDiffViewer => 'Megnyitás a diffnézegetőben';

  @override
  String get shellCommand => 'Parancs';

  @override
  String get shellOutput => 'Kimenet';

  @override
  String get revertToHere => 'Visszaállítás ide';

  @override
  String get revertConfirmBody =>
      'Elrejti az ez utáni üzeneteket, és visszavonja az ügynök fájlmódosításait erre a körre? Ezt visszavonhatja.';

  @override
  String get revert => 'Visszavonás';

  @override
  String get revertedToHere => 'Visszaállítva ide';

  @override
  String get nothingToRevert => 'Nincs mit visszavonni';

  @override
  String get undoRevert => 'Visszavonás visszavonása';

  @override
  String get revertUndone => 'Visszavonás visszavonva';

  @override
  String get systemBehavior => 'Rendszer viselkedése';

  @override
  String get keepAwakeTitle =>
      'A számítógép ébren tartása, amíg az ügynökök futnak';

  @override
  String get keepAwakeOnSubtitle =>
      'A számítógép nem alszik el, amíg egy ügynök dolgozik';

  @override
  String get keepAwakeOffSubtitle =>
      'A számítógép elaludhat akkor is, ha egy ügynök dolgozik';

  @override
  String get spaces => 'Terek';

  @override
  String get spacesHomeDescription =>
      'Válasszon teret a listából, vagy indítson egy újat.';

  @override
  String get noSpacesYet => 'Még nincsenek terek';

  @override
  String get newSpace => 'Új tér';

  @override
  String get spaceName => 'Tér neve';

  @override
  String get spaceReposHint => 'Bevonandó tárolók';

  @override
  String get newSpaceFolder => 'Új mappa';

  @override
  String get folderName => 'Mappa neve';

  @override
  String get spaceFolderNone => 'Nincs mappa';

  @override
  String get spaceFolderField => 'Mappa';

  @override
  String get renameSpaceFolder => 'Mappa átnevezése';

  @override
  String get deleteSpaceFolder => 'Mappa törlése';

  @override
  String get moveSpaceToFolder => 'Áthelyezés mappába';

  @override
  String get removeSpaceFromFolder => 'Eltávolítás a mappából';

  @override
  String get spaceFolderActions => 'Mappaműveletek';

  @override
  String get deleteFolderWithSpacesWarning =>
      'A terek végleges törlése mindenki számára eltávolítja az üzeneteiket és a munkafáikat. Ez nem vonható vissza.';

  @override
  String get deleteSpacesInFolder => 'A mappában lévő terek végleges törlése';

  @override
  String get deleteFolderAndSpaces => 'Mappa és terek törlése';

  @override
  String get keepSpacesInFolder =>
      'Ellenkező esetben a terek mappán kívül maradnak.';

  @override
  String get noSpaceFoldersYet => 'Még nincsenek mappák';

  @override
  String get spaceFolderPin => 'Mappa kitűzése';

  @override
  String get spaceFolderUnpin => 'Mappa kitűzésének megszüntetése';

  @override
  String get spaceFolderCustomize => 'Testreszabás…';

  @override
  String get spaceFolderCustomizeTitle => 'Mappa testreszabása';

  @override
  String get spaceFolderIconKindIcon => 'Ikon';

  @override
  String get spaceFolderIconKindEmoji => 'Emoji';

  @override
  String get spaceFolderIconKindMonogram => 'Monogram';

  @override
  String get spaceFolderEmojiHint => 'Írjon vagy illesszen be egy emojit';

  @override
  String get spaceFolderMonogramHint => 'Egy-három betű';

  @override
  String get spaceFolderRemoveIcon => 'Ikon eltávolítása';

  @override
  String get spaceFolderNoIconsMatch => 'Nincs találat ikonra';

  @override
  String get spaceFolderColor => 'Szín';

  @override
  String get spaceFolderColorNeutral => 'Alapértelmezett';

  @override
  String get spaceFolderColorRed => 'Piros';

  @override
  String get spaceFolderColorOrange => 'Narancs';

  @override
  String get spaceFolderColorAmber => 'Borostyánsárga';

  @override
  String get spaceFolderColorGreen => 'Zöld';

  @override
  String get spaceFolderColorTeal => 'Kékeszöld';

  @override
  String get spaceFolderColorBlue => 'Kék';

  @override
  String get spaceFolderColorPurple => 'Lila';

  @override
  String get spaceFolderColorPink => 'Rózsaszín';

  @override
  String get spaceFolderPinnedTooltip => 'Kitűzve';

  @override
  String get spaceFolderSharedTooltip => 'Megosztva';

  @override
  String spaceFolderShareTitle(String name) {
    return '„$name” megosztása';
  }

  @override
  String get spaceFolderShareSubtitle =>
      'Mindaddig privát, amíg meg nem osztja. A megosztott személyek megnyithatják a benne lévő tereket, a tárolóhozzáférésük korlátai szerint.';

  @override
  String get spaceFolderShareWorkspaceDesc =>
      'A munkaterület minden tagja látja ezt a mappát';

  @override
  String get spaceFolderShareAddPerson => 'Személy hozzáadása';

  @override
  String get spaceFolderShareRole => 'Szerep';

  @override
  String get sidebarMoveUp => 'Feljebb';

  @override
  String get sidebarMoveDown => 'Lejjebb';

  @override
  String get spaceSortTooltip => 'Terek rendezése';

  @override
  String get spaceSortSection => 'Rendezés';

  @override
  String get spaceSortLastUserMessage => 'Személy utolsó üzenete';

  @override
  String get spaceSortCreatedAt => 'Létrehozás dátuma';

  @override
  String get spaceSortManual => 'Kézi';

  @override
  String get spaceFolderDenied => 'Nem módosíthatja ezt a mappát.';

  @override
  String get spaceFolderLocked =>
      'Csak az a személy távolíthatja el a teret a mappából, aki szerkesztheti a mappát, vagy megoszthatja a teret.';

  @override
  String get spaceFolderNeedsShare =>
      'A tér áthelyezése megváltoztatná, hogy ki olvashatja. Ezt csak az teheti meg, aki meg tudja osztani a teret.';

  @override
  String get spaceFolderActionFailed => 'A mappa frissítése nem sikerült.';

  @override
  String get ideSourceControl => 'Verziókezelés';

  @override
  String get stagedChanges => 'Előkészített módosítások';

  @override
  String get changes => 'Módosítások';

  @override
  String get stageFile => 'Előkészítés';

  @override
  String get unstageFile => 'Előkészítés visszavonása';

  @override
  String get stageAll => 'Minden módosítás előkészítése';

  @override
  String get unstageAll => 'Minden előkészítés visszavonása';

  @override
  String get stageChangesToCommit => 'Módosítások előkészítése commitoláshoz';

  @override
  String get syncToPrHead => 'Legújabb PR-commitok húzása';

  @override
  String get syncedToPrHead => 'Szinkronizálva a legújabb PR-commitokra';

  @override
  String get syncPrHeadDirty =>
      'Commitolja vagy vesse el a módosításait a szinkron előtt';

  @override
  String get syncPrHeadFailed => 'Nem sikerült szinkronizálni a PR headre';

  @override
  String get spaceLabel => 'Tér';

  @override
  String get keybindingNewSpace => 'Új tér';

  @override
  String get jumpToLatest => 'Ugrás a legújabbra';

  @override
  String get streaming => 'Streamelés';

  @override
  String get newMessages => 'Új';

  @override
  String get copyLink => 'Hivatkozás másolása';

  @override
  String get linkCopied => 'Hivatkozás másolva';

  @override
  String get agentResponding => 'Az ügynök válaszol';

  @override
  String get agentFinished => 'Az ügynök befejezte';

  @override
  String get providerSignOut => 'Kijelentkezés';

  @override
  String get providerWaitingForDeviceCode =>
      'Várakozás, hogy megerősítse a kódot a böngészőjében…';

  @override
  String get providerDeviceCodeHint =>
      'Ellenőrizze, hogy ez a kód megegyezik a böngészőben láthatóval, majd hagyja jóvá.';

  @override
  String get providerPlanUsageLoading => 'Csomaghasználat ellenőrzése…';

  @override
  String get providerPlanUsageUnavailable =>
      'Ez a csomag nem jelentett használatot.';

  @override
  String providerRemoveKeyConfirmTitle(String provider) {
    return 'Eltávolítja a(z) $provider API-kulcsot?';
  }

  @override
  String providerRemoveKeyConfirmBody(String provider) {
    return 'A tárolt kulcs törlődik, és nem jeleníthető meg újra. A(z) $provider modelleket használó ügynökök addig nem működnek, amíg nem illeszt be egy újat.';
  }

  @override
  String providerRemoveConfirmTitle(String provider) {
    return 'Eltávolítja: $provider?';
  }

  @override
  String providerRemoveConfirmBody(String provider) {
    return 'A(z) $provider és a tárolt kulcsa törlődik. A modelljeire rögzített ügynökök leállnak.';
  }

  @override
  String get providerApiKeyHint => 'Illesszen be egy API-kulcsot';

  @override
  String get providerApiKeyStoredHint =>
      'Illesszen be egy másik API-kulcsot a hozzáadáshoz';

  @override
  String get providerAddAnotherAccount => 'További fiók hozzáadása';

  @override
  String get providerActiveBadge => 'Aktív';

  @override
  String get providerSignInExpired => 'A bejelentkezés lejárt';

  @override
  String get providerOauthAccountFallback => 'OAuth-fiók';

  @override
  String get providerApiKeyFallback => 'API-kulcs';

  @override
  String get providerRemoveCredentialConfirmTitle =>
      'Eltávolítja ezt a hitelesítő adatot?';

  @override
  String get providerSignOutAccountConfirmTitle =>
      'Kijelentkezik ebből a fiókból?';

  @override
  String providerCredentialRemoveConfirmBody(String provider) {
    return 'A(z) $provider ügynökei a többi kulcsára és fiókjára esnek vissza. Ha semmi sem marad, leállnak, amíg hozzá nem ad egyet.';
  }

  @override
  String get providerBaseUrlHint => 'Alap-URL (nem kötelező)';

  @override
  String get addProvider => 'Szolgáltató hozzáadása';

  @override
  String get noCustomProviders => 'Még nincsenek egyéni szolgáltatók.';

  @override
  String get providerNameLabel => 'Név';

  @override
  String get apiTypeLabel => 'API típusa';

  @override
  String get providerBaseUrlLabel => 'Alap-URL';

  @override
  String get providerApiKeyOptionalHint => 'API-kulcs (nem kötelező)';

  @override
  String get dialectOpenAiCompatible => 'OpenAI-kompatibilis';

  @override
  String get dialectAnthropicCompatible => 'Anthropic-kompatibilis';

  @override
  String get removeProviderTooltip => 'Szolgáltató eltávolítása';

  @override
  String get providerLogInWithBrowser => 'Bejelentkezés böngészővel';

  @override
  String providerLoginDialogTitle(String provider) {
    return 'Bejelentkezés ide: $provider';
  }

  @override
  String providerLoginFailed(String error) {
    return 'A bejelentkezés sikertelen: $error';
  }

  @override
  String get providerWaitingForBrowser =>
      'Várakozás a böngészőbeli felhatalmazásra…';

  @override
  String get providerPasteCodeHint => 'Vagy illessze be a kódot a böngészőből';

  @override
  String get providerCompleteLogin => 'Befejezés';

  @override
  String get providerConnectedApiKey => 'Csatlakoztatva API-kulccsal';

  @override
  String get providerConnectedOauth => 'Csatlakoztatva';

  @override
  String providerConnectedAccount(String account) {
    return 'Csatlakoztatva · $account';
  }

  @override
  String get providerLocalReady => 'Helyi · kész';

  @override
  String get providerNotConnected => 'Nincs csatlakoztatva';

  @override
  String get preparingWorkspace => 'Munkaterület előkészítése…';

  @override
  String provisioningRunningTasks(String repo) {
    return 'A(z) $repo worktree-feladatainak futtatása…';
  }

  @override
  String provisioningCloningRepo(String repo) {
    return '$repo klónozása…';
  }

  @override
  String provisioningCheckingOutPr(String repo) {
    return 'Pull request checkoutja itt: $repo…';
  }

  @override
  String provisioningSettingUpAgent(String agent) {
    return '$agent ügynök beállítása…';
  }

  @override
  String get workspacePrepFailed => 'A munkaterület beállítása sikertelen';

  @override
  String get workspacePrepStopped => 'A munkaterület beállítása leállítva';

  @override
  String get stopWorkspacePrep => 'Előkészítés leállítása';

  @override
  String get stopWorkspacePrepTooltip =>
      'Ennek a munkaterületnek az előkészítése leállítása';

  @override
  String get stopWorkspacePrepConfirm =>
      'Leállítja ennek a munkaterületnek az előkészítését? A folyamatban lévő klón elvész — innen újraindíthatja.';

  @override
  String messageWillSendWhenReady(int count) {
    return '$count üzenet küldésre kerül, ha kész';
  }

  @override
  String get membersNav => 'Tagok';

  @override
  String get membersSettingsDescription =>
      'Azok, akik hozzáférnek ehhez a munkaterülethez: névsor, meghívók és napló';

  @override
  String get memberRosterLabel => 'Tagok névsora';

  @override
  String get memberRepoAccessAction => 'Tároló-hozzáférés';

  @override
  String memberRepoAccessTitle(String name) {
    return 'Tároló-hozzáférés: $name';
  }

  @override
  String get roleOwner => 'Tulajdonos';

  @override
  String get roleAdmin => 'Admin';

  @override
  String get roleMember => 'Tag';

  @override
  String get roleViewer => 'Megtekintő';

  @override
  String get roleGuest => 'Vendég';

  @override
  String get removeMemberTitle => 'Tag eltávolítása';

  @override
  String removeMemberConfirm(String name) {
    return 'Eltávolítja $name tagot ebből a munkaterületből? Azonnal elveszíti a hozzáférését.';
  }

  @override
  String removeMemberDocumentsNotice(int count, String name) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$name az egyetlen tulajdonosa $count dokumentumnak. Válassza ki, ki veszi át őket.',
      one:
          '$name az egyetlen tulajdonosa 1 dokumentumnak. Válassza ki, ki veszi át.',
    );
    return '$_temp0';
  }

  @override
  String get removeMemberNewOwnerLabel => 'Új tulajdonos';

  @override
  String get removeMemberCheckFailed =>
      'Nem sikerült ellenőrizni, mely dokumentumok tartoznak ehhez a taghoz.';

  @override
  String get transferOwnershipAction => 'Tulajdonjog átadása';

  @override
  String get transferOwnershipTitle => 'Tulajdonjog átadása';

  @override
  String transferOwnershipConfirm(String name) {
    return '$name legyen a munkaterület tulajdonosa? Ön adminná válik. Csak a tulajdonos törölheti a munkaterületet, vagy módosíthatja egy másik admin szerepét.';
  }

  @override
  String get transferOwnershipCta => 'Átadás';

  @override
  String get auditTrailLabel => 'Jogosultsági napló';

  @override
  String get auditTrailDescription =>
      'Minden engedélyezés és elutasítás, hash-láncolva, hogy a módosított vagy törölt bejegyzés észlelhető legyen.';

  @override
  String get auditVerifyChain => 'Lánc ellenőrzése';

  @override
  String auditChainIntact(int count) {
    return 'A lánc ép — $count bejegyzés ellenőrizve';
  }

  @override
  String auditChainBroken(int seq, String reason) {
    return 'A lánc megszakadt a(z) $seq. bejegyzésnél: $reason';
  }

  @override
  String get auditEmpty => 'Még nincsenek rögzített döntések.';

  @override
  String get auditDenied => 'Tiltva';

  @override
  String get auditAllowed => 'Engedélyezve';

  @override
  String auditOnBehalfOf(String user) {
    return 'neki: $user';
  }

  @override
  String get policyTemplatesLabel => 'Szabályzatsablonok';

  @override
  String get policyTemplatesDescription =>
      'Alkalmazzon kiinduló tartást, vagy vigyen át egyet munkaterületek között.';

  @override
  String get policyTemplateStrict => 'Szigorú';

  @override
  String get policyTemplateBalanced => 'Kiegyensúlyozott';

  @override
  String get policyTemplatePermissive => 'Engedékeny';

  @override
  String get policyTemplateApply => 'Alkalmazás';

  @override
  String policyTemplateApplied(int count) {
    return '$count szabály alkalmazva';
  }

  @override
  String get policyExport => 'Szabályzat másolása';

  @override
  String get policyExported => 'Szabályzat a vágólapra másolva';

  @override
  String get policyImport => 'Szabályzat beillesztése';

  @override
  String policyImported(int count) {
    return '$count szabály importálva';
  }

  @override
  String get approveAndRemember => 'Jóváhagyás 8 órára';

  @override
  String get approveAndRememberTooltip =>
      'Jóváhagyja ezt a műveletet, és 8 órán át nem kérdez rá a hasonlóakra ebben a térben. Magától lejár.';

  @override
  String get unknownUserLabel => 'Ismeretlen felhasználó';

  @override
  String get inviteMember => 'Tag meghívása';

  @override
  String get inviteRepoAccessHeader => 'Tároló-hozzáférés';

  @override
  String get inviteRepoAccessExplainer =>
      'Csak a bejelölt tárolók kerülnek megosztásra a meghívottal, az Ön által választott szinten. Minden más rejtve marad.';

  @override
  String get grantLevelRead => 'Olvasás';

  @override
  String get grantLevelReview => 'Átnézés';

  @override
  String get grantLevelWrite => 'Írás';

  @override
  String get inviteExpiryLabel => 'Lejár';

  @override
  String get expiryOneDay => '1 nap';

  @override
  String get expirySevenDays => '7 nap';

  @override
  String get expiryThirtyDays => '30 nap';

  @override
  String get createInviteAction => 'Meghívó létrehozása';

  @override
  String get inviteOneTimeCodeLabel => 'Egyszeri kód';

  @override
  String get inviteCodeShownOnce =>
      'Ez a kód csak egyszer jelenik meg — másolja most.';

  @override
  String get inviteLinkLabel => 'Meghívóhivatkozás';

  @override
  String get inviteRedeemHint =>
      'Ossza meg a kódot a meghívottal; a szerver URL-jénél váltja be.';

  @override
  String get inviteScanQr => 'Vagy olvassa be a beváltáshoz';

  @override
  String get inviteLoopbackWarningTitle => 'A meghívó helyi címre mutat';

  @override
  String get inviteLoopbackWarningBody =>
      'Más gépeken lévő közreműködők nem érik el ezt a szervert. Indítson alagutat (Beállítások → Integrációk → Szerver megosztása), vagy kösse a hálózatához, hogy a gépen kívüli felhasználók csatlakozhassanak.';

  @override
  String get inviteStatusOpen => 'Nyitott';

  @override
  String get inviteStatusUsed => 'Felhasználva';

  @override
  String get inviteStatusRevoked => 'Visszavonva';

  @override
  String get inviteStatusExpired => 'Lejárt';

  @override
  String inviteCreatedTime(String time) {
    return 'Létrehozva $time';
  }

  @override
  String inviteExpiresOn(String date) {
    return 'lejár $date';
  }

  @override
  String get noActivityYet => 'Még nincs tevékenység';

  @override
  String get couldNotLoadMembers => 'Nem sikerült betölteni a tagokat';

  @override
  String get couldNotLoadInvites => 'Nem sikerült betölteni a meghívókat';

  @override
  String get couldNotLoadActivity => 'Nem sikerült betölteni a tevékenységet';

  @override
  String get yourDevices => 'Az Ön eszközei';

  @override
  String get yourDevicesDescription =>
      'A fiókjához párosított kliensek ezen a szerveren.';

  @override
  String get noOwnDevices => 'Még nincsenek a fiókjához párosított eszközök';

  @override
  String get renameDeviceTitle => 'Eszköz átnevezése';

  @override
  String get revokeDeviceTitle => 'Eszköz visszavonása';

  @override
  String revokeDeviceConfirm(String label) {
    return 'Visszavonja a(z) $label eszközt? Azonnal leválasztódik, és többé nem éri el ezt a szervert.';
  }

  @override
  String devicePairedTime(String time) {
    return 'Párosítva $time';
  }

  @override
  String deviceLastSeenTime(String time) {
    return 'Utoljára látva $time';
  }

  @override
  String get deviceNeverSeen => 'Soha nem csatlakozott';

  @override
  String get deviceAwaitingApproval => 'Jóváhagyásra vár';

  @override
  String get profileSectionLabel => 'Profil';

  @override
  String get displayNameLabel => 'Megjelenített név';

  @override
  String get emailLabel => 'E-mail';

  @override
  String get gitAuthorNameLabel => 'Git szerző neve';

  @override
  String get gitAuthorEmailLabel => 'Git szerző e-mailje';

  @override
  String get profileSaved => 'Profil mentve';

  @override
  String get presenceOnline => 'Online';

  @override
  String get presenceIdle => 'Tétlen';

  @override
  String get presenceTyping => 'Gépel…';

  @override
  String presenceNameStatus(String name, String status) {
    return '$name — $status';
  }

  @override
  String get presenceRailLabel => 'Ki van online';

  @override
  String presencePlusCount(int count) {
    return '+$count';
  }

  @override
  String get dndTooltipOn => 'Ne zavarjanak bekapcsolása';

  @override
  String get dndTooltipOff => 'Ne zavarjanak kikapcsolása';

  @override
  String get startPresenting => 'Bemutató indítása';

  @override
  String get stopPresenting => 'Bemutató leállítása';

  @override
  String spotlightPresentingBanner(String name) {
    return '$name bemutat';
  }

  @override
  String get spotlightLeave => 'Kilépés';

  @override
  String typingIndicator(String name) {
    return '$name gépel…';
  }

  @override
  String get ideTabNotes => 'Jegyzetek';

  @override
  String get ideSidebarAllViews => 'Minden nézet';

  @override
  String ideSidebarAllViewsHidden(int count) {
    return 'Minden nézet ($count rejtett)';
  }

  @override
  String get ideSidebarPinView => 'Rögzítés az oldalsávra';

  @override
  String get ideSidebarUnpinView => 'Levétel az oldalsávról';

  @override
  String get notesEmptyHint =>
      'Adjon jegyzetet annak, aki felveszi ezt a beszélgetést…';

  @override
  String get notesEditTooltip => 'Jegyzet szerkesztése';

  @override
  String notesUpdatedBy(String name, String time) {
    return 'Frissítette $name · $time';
  }

  @override
  String notesEditingHint(String name) {
    return '$name szerkeszt';
  }

  @override
  String get notesSaveFailed => 'Nem sikerült menteni a jegyzetet';

  @override
  String get reactionAddTooltip => 'Reakció hozzáadása';

  @override
  String reactionToggleTooltip(String emoji) {
    return 'Reagálás ezzel: $emoji';
  }

  @override
  String get reactionThumbsUp => 'Felfelé mutató hüvelykujj';

  @override
  String get reactionThumbsDown => 'Lefelé mutató hüvelykujj';

  @override
  String get reactionLaugh => 'Nevetés';

  @override
  String get reactionHooray => 'Hurrá';

  @override
  String get reactionConfused => 'Zavarodott';

  @override
  String get reactionHeart => 'Szív';

  @override
  String get reactionRocket => 'Rakéta';

  @override
  String get reactionEyes => 'Szemek';

  @override
  String get commentReact => 'Reagálás';

  @override
  String get commentResolveThread => 'Szál lezárása';

  @override
  String get commentReopenThread => 'Szál újranyitása';

  @override
  String get commentCopyLink => 'Hivatkozás másolása a hozzászóláshoz';

  @override
  String get commentCopyMarkdown => 'Másolás Markdownként';

  @override
  String get commentCopyThreadMarkdown => 'Szál másolása Markdownként';

  @override
  String get commentCopyPrompt => 'Másolás promptként';

  @override
  String get commentCopyThreadPrompt => 'Szál másolása promptként';

  @override
  String get commentSendToAgent => 'Küldés az ügynöknek';

  @override
  String get commentDelete => 'Hozzászólás törlése';

  @override
  String get commentEdit => 'Hozzászólás szerkesztése';

  @override
  String get commentActions => 'Hozzászólás műveletei';

  @override
  String get commentDeleteTitle => 'Törli ezt a hozzászólást?';

  @override
  String get commentDeleteBody => 'Eltávolítja a pull requestből.';

  @override
  String get commentSentToAgent => 'Elküldve az ügynöknek';

  @override
  String get commentSendFailed =>
      'A hozzászólást nem sikerült elküldeni egy ügynöknek';

  @override
  String get commentDeleteFailed => 'A hozzászólást nem sikerült törölni';

  @override
  String get autonomyDialLabel => 'Autonómia';

  @override
  String get autonomyProposeOnly => 'Csak javaslat';

  @override
  String get autonomyActWithApproval => 'Cselekvés jóváhagyással';

  @override
  String get autonomyActFreely => 'Szabad cselekvés';

  @override
  String get autonomyDefaultOption => 'Alapértelmezett';

  @override
  String get checkerLabel => 'Ellenőrző';

  @override
  String get checkerNone => 'Nincs';

  @override
  String get checkerCaption =>
      'Az ellenőrző átnézi a többi ügynök befejezett futtatásait.';

  @override
  String get takeoverTooltip => 'Worktree átvétele';

  @override
  String get takeoverBannerSelf =>
      'Átvette ennek a beszélgetésnek a worktree-jét';

  @override
  String takeoverBannerOther(String name) {
    return '$name átvette ennek a beszélgetésnek a worktree-jét';
  }

  @override
  String get handBackButton => 'Visszaadás';

  @override
  String get handBackDialogTitle => 'Worktree visszaadása';

  @override
  String get handBackDialogNoteHint => 'Opcionális jegyzet az ügynöknek…';

  @override
  String takeoverFailed(String message) {
    return 'Nem sikerült átvenni: $message';
  }

  @override
  String handBackFailed(String message) {
    return 'Nem sikerült visszaadni: $message';
  }

  @override
  String get planReject => 'Elutasítás';

  @override
  String get recentLabel => 'Legutóbbi';

  @override
  String get cheatSheetTitle => 'Billentyűparancsok';

  @override
  String get cheatSheetGlobal => 'Globális';

  @override
  String get cheatSheetThisScreen => 'Ez a képernyő';

  @override
  String get cheatSheetReservedInBrowser => 'Böngésző által foglalt';

  @override
  String get keybindingCheatSheet => 'Billentyűparancsok';

  @override
  String get keybindingUndo => 'Visszavonás';

  @override
  String get keybindingRedo => 'Mégis';

  @override
  String get undone => 'Visszavonva';

  @override
  String get redone => 'Mégis végrehajtva';

  @override
  String get undoFailed => 'Nem sikerült visszavonni';

  @override
  String get undoLabelTicketEdit => 'jegy szerkesztése';

  @override
  String get undoLabelMessageEdit => 'üzenet szerkesztése';

  @override
  String get undoLabelTodoStatus => 'teendő állapota';

  @override
  String get inboxTitle => 'Beérkezett';

  @override
  String get inboxReview => 'Átnézés';

  @override
  String get inboxOpen => 'Megnyitás';

  @override
  String get inboxAllCaughtUp => 'Minden elolvasva';

  @override
  String get inboxGitHubDownTitle => 'A GitHub lehet, hogy nem elérhető';

  @override
  String inboxGitHubDownBody(String status) {
    return 'A GitHub $status állapotot jelez, így a pull requestek hiányozhatnak ebből a listából, nem pedig ténylegesen készen állnak.';
  }

  @override
  String get inboxGitHubIdentityTitle =>
      'Nem sikerült megerősíteni a GitHub-fiókját';

  @override
  String get inboxGitHubIdentityBody =>
      'A beérkezett a GitHub-identitása szerint van rendezve. Amíg az be nem töltődik, üres marad, még akkor is, ha pull requestek várnak Önre.';

  @override
  String get inboxSeverityBlocking => 'Blokkolva';

  @override
  String get inboxSeverityWaiting => 'Várakozik';

  @override
  String get inboxSeverityInfo => 'Infó';

  @override
  String get inboxSyncFailed => 'A szinkron sikertelen';

  @override
  String get inboxNeedsYourAttention => 'Figyelmet igényel';

  @override
  String get inboxSectionNeedsYourReview => 'Az Ön átnézésére van szükség';

  @override
  String get inboxSectionReturnedToYou => 'Visszaküldve Önnek';

  @override
  String get inboxSectionApproved => 'Jóváhagyva';

  @override
  String get inboxSectionDrafts => 'Piszkozatok';

  @override
  String get inboxSectionWaitingForReviewers => 'Átnézőkre vár';

  @override
  String get inboxSectionMergingAndMerged =>
      'Összefésülés és nemrég összefésülve';

  @override
  String get inboxSectionWaitingForAuthor => 'Szerzőre vár';

  @override
  String get inboxColumnTitle => 'Cím';

  @override
  String get inboxColumnChanges => 'Módosítások';

  @override
  String get inboxColumnUpdated => 'Frissítve';

  @override
  String get inboxReviewApproved => 'Jóváhagyva';

  @override
  String get inboxReviewChangesRequested => 'Módosítást kértek';

  @override
  String get inboxHeroSubtitle =>
      'Minden pull request, amelyben érintett, aszerint rendezve, hogy mi a következő lépés.';

  @override
  String inboxHeroNeedsReview(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# pull request vár az átnézésére',
      one: '# pull request vár az átnézésére',
    );
    return '$_temp0';
  }

  @override
  String inboxHeroReturnedToYou(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# visszaküldve Önnek',
      one: '# visszaküldve Önnek',
    );
    return '$_temp0';
  }

  @override
  String get optimisticChangeReverted =>
      'Ez a módosítás nem mentődött, és visszavonásra került';

  @override
  String get offlinePendingLabel => 'függőben';

  @override
  String get offlineSyncingLabel => 'szinkronizálás';

  @override
  String get copyLinkLabel => 'Hivatkozás másolása erre az oldalra';

  @override
  String get agentsSectionLabel => 'Ügynökök';

  @override
  String get fleetWorkersTitle => 'Workerek';

  @override
  String get fleetWorkersSubtitle => 'A feladatok futtatására elérhető gépek';

  @override
  String get fleetJobsTitle => 'Feladatok';

  @override
  String get fleetJobsSubtitle => 'A flottán szétosztott munka';

  @override
  String get fleetNoWorkers =>
      'Még nincsenek workerek — egy második gép, amely `cc_worker --server <url>` parancsot futtat, csatlakozik a flottához.';

  @override
  String get fleetNoJobs => 'Nincsenek feladatok.';

  @override
  String get fleetError => 'Nem sikerült betölteni a flottát';

  @override
  String fleetCores(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# mag',
      one: '# mag',
    );
    return '$_temp0';
  }

  @override
  String fleetHeartbeat(String time) {
    return 'Heartbeat $time';
  }

  @override
  String get fleetNoHeartbeat => 'Még nincs heartbeat';

  @override
  String fleetLastErrorLabel(String error) {
    return 'Utolsó hiba: $error';
  }

  @override
  String get fleetDrain => 'Kiürítés';

  @override
  String get fleetResume => 'Folytatás';

  @override
  String get fleetRevoke => 'Visszavonás';

  @override
  String get fleetRemove => 'Eltávolítás';

  @override
  String get fleetRevokeTitle => 'Visszavonja a workert?';

  @override
  String fleetRevokeBody(String name) {
    return 'Visszavonja a(z) $name workert? A munkamenete véget ér, és az aktív feladatok újraosztásra kerülnek.';
  }

  @override
  String get fleetRemoveTitle => 'Eltávolítja a workert?';

  @override
  String fleetRemoveBody(String name) {
    return 'Eltávolítja a(z) $name workert a flottából? Ez törli a rekordját.';
  }

  @override
  String get fleetActionFailed => 'A művelet sikertelen';

  @override
  String get fleetJobUnassigned => 'Nincs hozzárendelve';

  @override
  String fleetJobAttempts(int attempts, int max) {
    return '$attempts/$max kísérlet';
  }

  @override
  String get fleetPlacementReasons => 'Elhelyezési döntések';

  @override
  String get fleetNoPlacements => 'Még nincsenek elhelyezési döntések.';

  @override
  String get fleetStatusOnline => 'Online';

  @override
  String get fleetStatusDraining => 'Kiürítés';

  @override
  String get fleetStatusOffline => 'Offline';

  @override
  String get fleetStatusIncompatible => 'Nem kompatibilis';

  @override
  String get fleetStatusRevoked => 'Visszavonva';

  @override
  String get fleetJobStatusQueued => 'Várólistán';

  @override
  String get fleetJobStatusRunning => 'Fut';

  @override
  String get fleetJobStatusSucceeded => 'Sikeres';

  @override
  String get fleetJobStatusFailed => 'Sikertelen';

  @override
  String get fleetJobStatusCancelled => 'Megszakítva';

  @override
  String get evalsNoSuites => 'Még nincsenek kiértékelési csomagok.';

  @override
  String get evalsError => 'Nem sikerült betölteni a kiértékeléseket';

  @override
  String get evalsStarterBadge => 'Kezdő';

  @override
  String evalsDefaultBatch(int count) {
    return 'Alapértelmezett köteg, $count db';
  }

  @override
  String get evalsRecentRuns => 'Legutóbbi futtatások';

  @override
  String get evalsNoRuns => 'Még nincs futtatás.';

  @override
  String get evalsPassRate => 'Sikeres arány';

  @override
  String evalsBatchTimes(int count) {
    return '× $count';
  }

  @override
  String evalsTriggeredBy(String who) {
    return 'indította: $who';
  }

  @override
  String evalsRunFinished(String rate) {
    return 'Kiértékelés kész — $rate átment';
  }

  @override
  String get evalsRunFailed => 'Nem sikerült futtatni a csomagot';

  @override
  String get evalsRun => 'Futtatás';

  @override
  String get evalsStatusQueued => 'Várólistán';

  @override
  String get evalsStatusRunning => 'Fut';

  @override
  String get evalsStatusPassed => 'Átment';

  @override
  String get evalsStatusFailed => 'Sikertelen';

  @override
  String get bannerCalendarReconnect => 'Újracsatlakozás';

  @override
  String get bannerView => 'Megtekintés';

  @override
  String get soundscapeTitle => 'Hangtájak';

  @override
  String get soundscapePlay => 'Lejátszás';

  @override
  String get soundscapePause => 'Szünet';

  @override
  String get soundscapeMoodLabel => 'Hangulat';

  @override
  String get soundscapeMoodFocus => 'Fókusz';

  @override
  String get soundscapeMoodRelax => 'Lazítás';

  @override
  String get soundscapeMoodSleep => 'Alvás';

  @override
  String get soundscapeMoodRise => 'Emelkedés';

  @override
  String get soundscapeVolumeLabel => 'Hangerő';

  @override
  String get soundscapeTuneLabel => 'Hangolás';

  @override
  String get soundscapeTuneMellow => 'Lágy';

  @override
  String get soundscapeTuneBright => 'Világos';

  @override
  String get soundscapeTuneEnergetic => 'Energikus';

  @override
  String get soundscapeTuneSpacy => 'Tágas';

  @override
  String get soundscapeTuneResetHint => 'Dupla koppintás a visszaállításhoz';

  @override
  String get soundscapeSceneLabel => 'Most szól';

  @override
  String get soundscapeSceneLoading => 'A hangulat hangolása…';

  @override
  String soundscapeTemperature(int degrees) {
    return '$degrees°C';
  }

  @override
  String get soundscapeLocationLabel => 'Helyszín';

  @override
  String get soundscapeLocationDetecting => 'Helyszín észlelése…';

  @override
  String get soundscapeLocationAutoNote =>
      'A helyszín erről az eszközről származik.';

  @override
  String get soundscapeRefreshWeather => 'Időjárás frissítése';

  @override
  String get soundscapeAutoStartLabel => 'Indítás fókuszmóddal';

  @override
  String get soundscapeAutoStartDescription =>
      'Hangtáj automatikus lejátszása fókuszmunkamenet indításakor.';

  @override
  String get soundscapeReturnToApp => 'Vissza az alkalmazáshoz';

  @override
  String get soundscapePopOut => 'Lejátszó kiemelése';

  @override
  String get discussion => 'Beszélgetés';

  @override
  String get chat => 'Csevegés';

  @override
  String get saving => 'Mentés…';

  @override
  String get saved => 'Mentve';

  @override
  String get saveFailed => 'Nem sikerült menteni';

  @override
  String get commitAndPush => 'Commit és küldés';

  @override
  String get commit => 'Commit';

  @override
  String get commitAmend => 'Commit (amend)';

  @override
  String get commitAndSync => 'Commit és szinkron';

  @override
  String get scmSyncChanges => 'Változások szinkronizálása';

  @override
  String get scmPublishBranch => 'Ág közzététele';

  @override
  String get scmSyncFailed => 'A szinkronizálás nem sikerült';

  @override
  String get scmSyncDirty =>
      'Szinkronizálás előtt commitold vagy vesd el a változásokat';

  @override
  String get scmSynced => 'Szinkronizálva';

  @override
  String get scmPushRefused => 'A push elutasítva';

  @override
  String get scmPulledPushRefused => 'Letöltve, de a push elutasítva';

  @override
  String get scmPushRefusedHint =>
      'A távoli oldal vagy egy hook elutasította a frissítést';

  @override
  String get scmSelectBranch => 'Válassz ágat a váltáshoz';

  @override
  String get scmCreateBranch => 'Új ág létrehozása…';

  @override
  String get scmCreateBranchFrom => 'Új ág létrehozása ebből…';

  @override
  String get scmCheckoutDetached => 'Leválasztott checkout…';

  @override
  String get scmBranchName => 'Ág neve';

  @override
  String get scmCreateBranchTitle => 'Ág létrehozása';

  @override
  String scmFromRef(String ref) {
    return 'Innen: ⁨$ref⁩';
  }

  @override
  String get scmCheckoutFailed => 'Nem sikerült ágat váltani';

  @override
  String get scmCheckoutDirty =>
      'Változások véglegesítése vagy elvetése ágváltás előtt';

  @override
  String scmSwitchedToBranch(String branch) {
    return 'Váltás erre: ⁨$branch⁩';
  }

  @override
  String scmDetachedAt(String ref) {
    return 'Leválasztva itt: ⁨$ref⁩';
  }

  @override
  String get scmDetachedHead => 'Leválasztott HEAD';

  @override
  String get scmNoBranches => 'Nincs egyező ág';

  @override
  String get scmBranches => 'Ágak';

  @override
  String get scmRemoteBranches => 'Távoli ágak';

  @override
  String get scmTags => 'Címkék';

  @override
  String get scmPickStartPoint => 'Kiindulópont kiválasztása';

  @override
  String get scmSwitchBranch => 'Ág váltása';

  @override
  String get scmPullConflictTitle => 'A letöltés ütközne';

  @override
  String scmPullConflictBody(int count, String branch) {
    return '$count commit letöltése ide: ⁨$branch⁩ ütközne a munkapéldányban lévő munkával.';
  }

  @override
  String get scmAskAi => 'AI megkérdezése';

  @override
  String scmResolveConflictPrompt(String branch, String repo, int count) {
    return 'Töltsd le a ⁨$branch⁩ ágat itt: ⁨$repo⁩. $count committal le van maradva az upstreamtől, és a letöltés ütközik a helyi munkával. Oldd fel az ütközéseket, és fejezd be a letöltést.';
  }

  @override
  String commitMessageOnBranch(String shortcut, String branch) {
    return 'Üzenet ($shortcut a commitoláshoz ezen: „$branch”)';
  }

  @override
  String get committed => 'Commitolva';

  @override
  String get commitAmended => 'Commit módosítva';

  @override
  String get commitFailed => 'A commit sikertelen';

  @override
  String get moreCommitActions => 'További commitműveletek';

  @override
  String get sourceControl => 'Verziókezelés';

  @override
  String get openInEditor => 'Megnyitás szerkesztőben';

  @override
  String get regexTesterTitle => 'Reguláris kifejezés tesztelése';

  @override
  String get regexTesterHint => 'Írj egy mintát';

  @override
  String get regexMatch => 'Találat';

  @override
  String get regexNoMatch => 'Nincs találat';

  @override
  String get regexInvalidPattern => 'Érvénytelen minta';

  @override
  String get symbolLookupNone =>
      'Nincs definíció az indexben vagy ebben a pull requestben';

  @override
  String get symbolLookupInDiff => 'Megtalálva ebben a pull requestben';

  @override
  String get symbolLookupFromBase =>
      'Az alap checkoutból — ennek a PR-nek a worktree-je még nincs indexelve';

  @override
  String get symbolImplementations => 'Implementációk';

  @override
  String symbolCallersCount(int count) {
    return '$count hívó';
  }

  @override
  String get commitMessageHint => 'Commitüzenet';

  @override
  String get pushedToPr => 'Elküldve a PR-re';

  @override
  String get pushFailed => 'A küldés sikertelen';

  @override
  String get reviewFindings => 'Megállapítások';

  @override
  String get treeLabel => 'Fa';

  @override
  String get diffViewSettings => 'Diffnézet beállításai';

  @override
  String get splitViewLabel => 'Osztott';

  @override
  String get unifiedViewLabel => 'Egységes';

  @override
  String get wrapLines => 'Sorok tördelése';

  @override
  String get shiftClickSelectRange => 'Shift-kattintás tartomány kijelöléséhez';

  @override
  String diffFilesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# fájl',
      one: '# fájl',
    );
    return '$_temp0';
  }

  @override
  String prComplexityLoc(String loc) {
    return '$loc LOC';
  }

  @override
  String prComplexityTooltipSmall(String files, int minutes) {
    return 'Kis PR — $files, ~$minutes perc az átnézéshez';
  }

  @override
  String prComplexityTooltipMedium(String files, int minutes) {
    return 'Közepes PR — $files, szánjon ~$minutes percet az átnézésre';
  }

  @override
  String prComplexityTooltipLarge(String files) {
    return 'Nagy PR — $files, fontolja meg a felosztást az átnézés előtt';
  }

  @override
  String get searchInFiles => 'Keresés a fájlokban';

  @override
  String get showFileList => 'Fájllista megjelenítése';

  @override
  String get searchInFilesHintField => 'Keresés a fájlokban…';

  @override
  String get searchInFilesHint => 'Keresés a pull request fájljaiban';

  @override
  String get searchInWholeRepo => 'Keresés a teljes tárolóban';

  @override
  String get searchInThisPullRequest => 'Keresés ebben a pull requestben';

  @override
  String get searchNoResults => 'Nincs találat';

  @override
  String searchResultsCount(int count, int files) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# találat',
      one: '# találat',
    );
    String _temp1 = intl.Intl.pluralLogic(
      files,
      locale: localeName,
      other: '# fájlban',
      one: '# fájlban',
    );
    return '$_temp0 $_temp1';
  }

  @override
  String get discardChangesTitle => 'Elveti a módosításokat?';

  @override
  String discardChangesMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# fájl',
      one: '# fájl',
    );
    return '$_temp0 elvetése HEAD-re? Ezt nem lehet visszavonni.';
  }

  @override
  String get discardAll => 'Mind elvetése';

  @override
  String get discardFailed => 'Nem sikerült elvetni a módosításokat';

  @override
  String discardedFiles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# fájl',
      one: '# fájl',
    );
    return '$_temp0 elvetve';
  }

  @override
  String discardedWithSkipped(int reverted, int skipped) {
    String _temp0 = intl.Intl.pluralLogic(
      reverted,
      locale: localeName,
      other: '# fájl',
      one: '# fájl',
    );
    return '$_temp0 elvetve; $skipped kihagyva (nem követett)';
  }

  @override
  String get prWorktreeUnavailable => 'A munkaterület nem kész';

  @override
  String get prWorktreeUnavailableHint =>
      'A pull request fájljainak előkészítése sikertelen. Nyissa újra a pull requestet az újrapróbáláshoz.';

  @override
  String get timestampRelativeLabel => 'Relatív';

  @override
  String get timestampRawLabel => 'Időbélyeg';

  @override
  String get previewDeployment => 'Előnézeti telepítés';

  @override
  String previewDeploymentTab(String site) {
    return 'Előnézet: $site';
  }

  @override
  String get askForReview => 'Átnézés kérése…';

  @override
  String get closePrsConfirmTitle => 'Lezárja a pull requesteket?';

  @override
  String closePrsConfirmBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Lezár $count pull requestet?',
      one: 'Lezár 1 pull requestet?',
    );
    return '$_temp0';
  }

  @override
  String closedCountPrs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pull request lezárva',
      one: '1 pull request lezárva',
    );
    return '$_temp0';
  }

  @override
  String assignedCountPrs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pull request hozzárendelve',
      one: '1 pull request hozzárendelve',
    );
    return '$_temp0';
  }

  @override
  String requestedReviewCountPrs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Átnézést kértek $count pull requesten',
      one: 'Átnézést kértek 1 pull requesten',
    );
    return '$_temp0';
  }

  @override
  String bulkActionPartialFailure(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# művelet sikertelen',
      one: '# művelet sikertelen',
    );
    return '$_temp0';
  }

  @override
  String get diagram => 'Diagram';

  @override
  String get diagramViewSource => 'Forrás megtekintése';

  @override
  String get diagramHideSource => 'Forrás elrejtése';

  @override
  String diagramPreviewUnavailable(String reason) {
    return 'A diagram előnézete nem elérhető ($reason)';
  }

  @override
  String get planUnavailable => 'A terv nem elérhető';

  @override
  String planStepCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# lépés',
      one: '# lépés',
    );
    return '$_temp0';
  }

  @override
  String get planApproveAndRun => 'Jóváhagyás és futtatás';

  @override
  String get planStatusProposed => 'Terv';

  @override
  String get planStatusApproved => 'Terv jóváhagyva';

  @override
  String get planStatusRejected => 'Terv elutasítva';

  @override
  String get planStatusSuperseded => 'Terv felülírva';

  @override
  String planRevisionLabel(int revision) {
    return '$revision. revízió';
  }

  @override
  String get planOpen => 'Terv megnyitása';

  @override
  String get planTabTitle => 'Terv';

  @override
  String get planRefineTitle => 'Terv finomítása';

  @override
  String get planRefineHint => 'Mit kell változtatni?';

  @override
  String get planRejectTitle => 'Terv elutasítása';

  @override
  String get planRejectReasonHint => 'Miért? (nem kötelező)';

  @override
  String get planStepsHeading => 'Lépések';

  @override
  String get planClarificationsHeading => 'Pontosítások';

  @override
  String planDependsOn(String steps) {
    return 'Ettől függ: $steps';
  }

  @override
  String get modeDegraded => 'Csökkentett';

  @override
  String modeDegradedTooltip(String mode, String adapter) {
    return 'A(z) $mode mód a(z) $adapter adapteren csak a homokozóra támaszkodik; az ügynök saját fájleszközeit nem fogják el.';
  }

  @override
  String get artifactUnavailable => 'Az artifact nem elérhető';

  @override
  String artifactRevisionLabel(int count) {
    return '$count revízió';
  }

  @override
  String get artifactShowMore => 'Több megjelenítése';

  @override
  String get artifactShowLess => 'Kevesebb megjelenítése';

  @override
  String get artifactCopy => 'Másolás';

  @override
  String get artifactCopied => 'Artifact másolva';

  @override
  String get artifactsTabLabel => 'Artifactok';

  @override
  String get ideTabMemory => 'Memória';

  @override
  String get spaceMemoryEmptyTitle => 'Ennek a térnek még nincs memóriája';

  @override
  String get spaceMemoryEmptyBody =>
      'Ebben a térben minden futtatás az elindulása előtt beolvassa a memóriáját. Írja le a döntéseket, a konvenciókat és azt, hol mi található, és csatolja a fontos jegyeket és dokumentumokat.';

  @override
  String get spaceMemoryEmptyReadOnly =>
      'Ebben a térben minden futtatás az elindulása előtt beolvassa a memóriáját. Még senki sem írta meg.';

  @override
  String get spaceMemoryWrite => 'Memória írása';

  @override
  String get spaceMemoryEdit => 'Szerkesztés';

  @override
  String get spaceMemoryEditorHint =>
      'Döntések, konvenciók, hol mi található, nyitott kérdések…';

  @override
  String spaceMemoryUpdatedBy(String name, String time) {
    return 'Frissítette: $name, $time';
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
      other: '$countString / $limitString karakter',
      one: '$countString / 1 karakter',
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
          '$overString karakterrel lépi túl a limitet. Tartsa rövidre a memóriát, a hosszabb anyaghoz pedig csatoljon dokumentumot.',
      one:
          '1 karakterrel lépi túl a limitet. Tartsa rövidre a memóriát, a hosszabb anyaghoz pedig csatoljon dokumentumot.',
    );
    return '$_temp0';
  }

  @override
  String get spaceMemoryReadOnly =>
      'Ezt a memóriát olvashatja, de nem módosíthatja.';

  @override
  String get spaceMemoryConflictTitle =>
      'A memória megváltozott, amíg szerkesztette';

  @override
  String get spaceMemoryConflictBody =>
      'Hasonlítsa össze a mentett változatot a vázlatával, majd töltse be a mentett változatot, vagy írja felül vele a vázlatát.';

  @override
  String get spaceMemoryConflictLatest => 'Mentett változat';

  @override
  String get spaceMemoryConflictDraft => 'Az Ön vázlata';

  @override
  String get spaceMemoryConflictReload => 'Mentett változat betöltése';

  @override
  String get spaceMemoryConflictOverwrite => 'Vázlatom mentése felülírással';

  @override
  String get spaceMemoryAttachmentsTitle => 'Csatolva';

  @override
  String spaceMemoryAttachmentsCount(int count, int limit) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);
    final intl.NumberFormat limitNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String limitString = limitNumberFormat.format(limit);

    return '$countString / $limitString';
  }

  @override
  String get spaceMemoryAttachmentsEmpty =>
      'Csatolja azokat a jegyeket és dokumentumokat, amelyeket ennek a térnek minden futtatásának ismernie kell.';

  @override
  String get spaceMemoryAttach => 'Csatolás';

  @override
  String spaceMemoryAttachmentsFull(int limit) {
    final intl.NumberFormat limitNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String limitString = limitNumberFormat.format(limit);

    String _temp0 = intl.Intl.pluralLogic(
      limit,
      locale: localeName,
      other:
          'A memória legfeljebb $limitString csatolmányt tarthat. Távolítson el egyet, hogy másikat csatolhasson.',
      one:
          'A memória legfeljebb 1 csatolmányt tarthat. Távolítsa el, hogy másikat csatolhasson.',
    );
    return '$_temp0';
  }

  @override
  String get spaceMemoryAttachmentNotReadable => 'Önnek nem olvasható';

  @override
  String get spaceMemoryAttachmentMissing => 'Törölve vagy a kukában';

  @override
  String get spaceMemoryKindTicket => 'Jegy';

  @override
  String get spaceMemoryKindDocument => 'Dokumentum';

  @override
  String spaceMemoryAttachmentLabel(String title, String state) {
    return '$title · $state';
  }

  @override
  String get spaceMemoryPickerTitle => 'Csatolás a tér memóriájához';

  @override
  String get spaceMemoryPickerSearch => 'Jegyek és dokumentumok keresése';

  @override
  String get spaceMemoryPickerTickets => 'Jegyek';

  @override
  String get spaceMemoryPickerDocuments => 'Dokumentumok';

  @override
  String get spaceMemoryPickerNoMatches => 'Nincs találat';

  @override
  String get spaceMemoryPickerAttached => 'Csatolva';

  @override
  String get spaceMemoryRefusalConflict =>
      'A memória azóta változott, hogy megnyitotta. Töltse be a mentett változatot, és próbálja újra.';

  @override
  String get spaceMemoryRefusalTooLong =>
      'A memória túl hosszú. Tartsa rövidre, a hosszabb anyagot csatolt dokumentumként adja meg.';

  @override
  String get spaceMemoryRefusalAttachmentsFull =>
      'A memóriában már a megengedett számú csatolmány van. Előbb távolítson el egyet.';

  @override
  String get artifactsEmptyTitle => 'Még nincsenek artifactok';

  @override
  String get artifactsEmptyBody =>
      'Ha egy ügynök táblázatot, diagramot vagy ábrát tesz ide közzé, az ebben a listában jelenik meg.';

  @override
  String get artifactRevisionPickerLabel => 'Revízió';

  @override
  String get artifactRestoreRevision => 'Revízió visszaállítása';

  @override
  String get artifactOpenInTab => 'Megnyitás lapon';

  @override
  String get artifactTitleFallback => 'Artifact';

  @override
  String get providerGenerationLabel => 'Generálási alapértelmezettek';

  @override
  String get providerGenerationHint =>
      'Hagyjon egy mezőt üresen a végpont saját alapértelmezettjéhez. A modellek saját kimeneti plafonokat és mintavételezési recepteket közölnek; más értékeken szolgálva romolhatnak.';

  @override
  String get providerMaxTokensLabel => 'Max. kimeneti tokenek';

  @override
  String get addModel => 'Modell hozzáadása';

  @override
  String get modelListTitle => 'Modellista';

  @override
  String get railProvidersGroup => 'Szolgáltatók';

  @override
  String get railCustomProvidersGroup => 'Egyéni szolgáltatók';

  @override
  String get editModelSettings => 'Modellbeállítások szerkesztése';

  @override
  String get modelIdLabel => 'Modell-ID';

  @override
  String get modelIdImmutableHint =>
      'Az ID, amelyet a végpont szolgál; listázás után rögzített.';

  @override
  String get contextWindowLabel => 'Kontextusablak';

  @override
  String get inputTypesLabel => 'Bemenettípusok';

  @override
  String get outputTypesLabel => 'Kimenettípusok';

  @override
  String get modalityText => 'Szöveg';

  @override
  String get modalityImage => 'Kép';

  @override
  String get modalityAudio => 'Hang';

  @override
  String get modalityVideo => 'Videó';

  @override
  String get modalityPdf => 'PDF';

  @override
  String get modelOverrideReset => 'Visszaállítás automatikusra';

  @override
  String get modelOverrideEdited => 'Szerkesztve';

  @override
  String get manualModelBadge => 'Kézzel hozzáadva';

  @override
  String get modelIdRequired => 'Adjon meg egy modell-ID-t.';

  @override
  String get modelTokensInvalid => 'Adjon meg pozitív egész token számot.';

  @override
  String get removeModelAction => 'Modell eltávolítása';

  @override
  String removeModelConfirmTitle(String model) {
    return 'Eltávolítja: $model?';
  }

  @override
  String get removeModelConfirmBody =>
      'A modell kikerül a listából, és a rá rögzített ügynökök leállnak. A szolgáltatót nem érinti.';

  @override
  String get addModelProviderTitle => 'Modellszolgáltató hozzáadása';

  @override
  String get addModelProviderDescription =>
      'Állítson be egyéni API-végpontot és a modelljeit.';

  @override
  String get modelListEmptyHint =>
      'Nincsenek beállított modellek. Adjon hozzá egyet a csevegésben való használathoz.';

  @override
  String get addProviderModelsHint =>
      'A modellek élőben töltődnek, amint a végpont válaszol. Csak akkor adjon hozzá kézzel, ha nem tudja listázni a sajátjait.';

  @override
  String get providerTemperatureLabel => 'Hőmérséklet';

  @override
  String get providerTopPLabel => 'Top-p';

  @override
  String get providerTopKLabel => 'Top-k';

  @override
  String get providerGenerationSaved => 'Generálási alapértelmezettek mentve';

  @override
  String get providerGenerationInvalid =>
      'Ellenőrizze az értékeket: a max. kimeneti tokenek és a top-k pozitívak legyenek, a hőmérséklet 0–2, a top-p 0–1.';

  @override
  String get providerGenerationOverridden => 'Felülírva';

  @override
  String get branchNotPushed => 'nincs elküldve';

  @override
  String branchNotOnRemote(String branch) {
    return 'A(z) „$branch” csak ebben a beszélgetésben létezik';
  }

  @override
  String get branchNotOnRemoteHint =>
      'A GitHub még soha nem látta ezt az ágat, így egy pull request még nem használhatja. A közzététel elküldi a worktree-ben már meglévő commitokat — a nem commitolt módosításokat békén hagyja.';

  @override
  String get publishBranch => 'Ág közzététele';

  @override
  String branchPublished(String branch) {
    return 'A(z) „$branch” közzétéve az originre';
  }

  @override
  String branchPublishedWithUncommitted(int count) {
    return 'Ág közzétéve. $count nem commitolt módosítás nem került bele.';
  }

  @override
  String get composePrLoadingBranches => 'Ágak betöltése a GitHubról…';

  @override
  String get composePrBranchesFailed =>
      'Nem sikerült betölteni az ágakat a GitHubról. Írjon be egy ágnevet, vagy ellenőrizze a GitHub-kapcsolatot.';

  @override
  String get composePrSubtitleFromSpace =>
      'Ennek a beszélgetésnek az ágáról — előbb tegye közzé, ha a GitHub még nem látta';

  @override
  String get obsTabInsights => 'Betekintések';

  @override
  String get obsTabLive => 'Élő';

  @override
  String get obsTabQuality => 'Minőség';

  @override
  String get obsTabUsage => 'Használat';

  @override
  String get obsUsageTotalTokens => 'Összes token';

  @override
  String get obsUsagePeakTokens => 'Csúcs tokenek';

  @override
  String get obsUsageLongestSession => 'Leghosszabb munkamenet';

  @override
  String get obsUsageCurrentStreak => 'Jelenlegi sorozat';

  @override
  String get obsUsageLongestStreak => 'Leghosszabb sorozat';

  @override
  String obsUsageDayCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# nap',
      one: '# nap',
      zero: '0 nap',
    );
    return '$_temp0';
  }

  @override
  String get obsUsageTokenActivity => 'Token tevékenység';

  @override
  String get obsUsageActivityModeLabel => 'Token tevékenység módja';

  @override
  String get obsUsageModeDaily => 'Napi';

  @override
  String get obsUsageModeWeekly => 'Heti';

  @override
  String get obsUsageModeCumulative => 'Kumulatív';

  @override
  String get obsUsageTimeRange => 'Időtartomány';

  @override
  String get obsUsageTrendTitle => 'Napi token trend';

  @override
  String get obsUsageModelUsage => 'Modellhasználat';

  @override
  String get obsUsageTokensLabel => 'tokenek';

  @override
  String get obsUsageNoActivity => 'Még nincs rögzített tokenhasználat';

  @override
  String get obsUsageOtherModels => 'Egyéb';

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
    return 'Token tevékenység $start és $end között. $activeDays aktív nap. Legforgalmasabb nap $peak token.';
  }

  @override
  String get obsScreenSubtitle =>
      'Élő ügynökvezérlés, költség-hozzárendelés, kvóták és minőségi jelek';

  @override
  String get obsRangeLast24h => 'Elmúlt 24 óra';

  @override
  String get obsRangeLast7d => 'Elmúlt 7 nap';

  @override
  String get obsRangeLast30d => 'Elmúlt 30 nap';

  @override
  String get obsRangeAll => 'Teljes időszak';

  @override
  String get obsAddFilter => 'Szűrő hozzáadása';

  @override
  String get obsFilterModel => 'Modell';

  @override
  String get obsFilterStatus => 'Állapot';

  @override
  String get obsFilterRole => 'Szerep';

  @override
  String get obsKpiTotalRuns => 'Összes futtatás';

  @override
  String get obsKpiTotalCost => 'Összes költség';

  @override
  String get obsKpiErrorRate => 'Hibaarány';

  @override
  String get obsKpiCacheRate => 'Gyorsítótár-arány';

  @override
  String get obsKpiTokensPerSec => 'Token / mp';

  @override
  String get obsKpiAvgLatency => 'Átl. késleltetés';

  @override
  String get obsKpiTtft => 'Idő az első tokenig';

  @override
  String obsDeltaVsPrevious(String delta) {
    return '$delta az előző időszakhoz képest';
  }

  @override
  String get obsChartActivity => 'Tevékenység';

  @override
  String get obsChartCost => 'Költség időben';

  @override
  String get obsLegendRuns => 'Futtatások';

  @override
  String get obsLegendErrors => 'Hibák';

  @override
  String get obsAgentsTitle => 'Ügynökök';

  @override
  String get obsShowFewerConversations => 'Kevesebb megjelenítése';

  @override
  String get obsConversationsTitle => 'Beszélgetések';

  @override
  String obsShowAllConversations(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Mind a $count beszélgetés megjelenítése',
      one: '1 beszélgetés megjelenítése',
    );
    return '$_temp0';
  }

  @override
  String get obsColConversation => 'Beszélgetés';

  @override
  String get obsFilterConversation => 'Beszélgetés';

  @override
  String get obsRunsTitle => 'Futtatások';

  @override
  String get obsNoRunsInRange => 'Nincs futtatás ebben a tartományban';

  @override
  String get obsColTime => 'Idő';

  @override
  String get obsColAgent => 'Ügynök';

  @override
  String get obsColStatus => 'Állapot';

  @override
  String get obsColModel => 'Modell';

  @override
  String get obsColDuration => 'Időtartam';

  @override
  String get obsColTokens => 'Tokenek';

  @override
  String get obsColCost => 'Költség';

  @override
  String get obsColErrors => 'Hibák';

  @override
  String get obsColRuns => 'Futtatások';

  @override
  String get obsColAvgLatency => 'Átl. késleltetés';

  @override
  String get obsColLastActive => 'Utoljára aktív';

  @override
  String get obsStatusPending => 'Függőben';

  @override
  String get obsStatusRunning => 'Fut';

  @override
  String get obsStatusCompleted => 'Befejezve';

  @override
  String get obsStatusError => 'Hiba';

  @override
  String get obsRosterEmpty => 'Még nincsenek ügynökök';

  @override
  String get obsRosterEmptyDescription =>
      'Osszon ki egy ügynököt, és élőben megjelenik itt — állapot, aktuális eszköz, tokenek, költség.';

  @override
  String get obsKillAgent => 'Ügynök kilövése';

  @override
  String get obsRosterTokensLabel => 'tok';

  @override
  String get obsCostByRoleTitle => 'Költség szerep szerint';

  @override
  String get obsCostByRoleSubtitle =>
      'Hol költ ez a munkaterület, ügynökszerep szerint';

  @override
  String get obsRoleMain => 'Fő';

  @override
  String get obsRoleSubagents => 'Alügynökök';

  @override
  String obsRoleSplitCaption(String main, String sub) {
    return 'Főfolyamat: $main · alügynökök: $sub';
  }

  @override
  String get obsTotal => 'Összesen';

  @override
  String get obsTokenModelTitle => 'Tokenmodell (5 tengely)';

  @override
  String get obsTokenModelSubtitle =>
      'Minden token, amelyet ez a munkaterület elköltött, tengely szerint';

  @override
  String get obsAxisInput => 'Bemenet';

  @override
  String get obsAxisOutput => 'Kimenet';

  @override
  String get obsAxisReasoning => 'Gondolkodás';

  @override
  String get obsAxisCacheRead => 'Gyorsítótár-olvasás';

  @override
  String get obsAxisCacheWrite => 'Gyorsítótár-írás';

  @override
  String get obsTotalTokens => 'Összes token';

  @override
  String get obsCacheDiscountNote =>
      'A gyorsítótár-olvasási tokenek kedvezményesen számlázódnak, így jóval kevesebbe kerülnek, mint ugyanannyi friss bemenet.';

  @override
  String get obsByModelTitle => 'Modell szerint';

  @override
  String get obsByModelSubtitle => 'Token- és költséghasználat modellenként';

  @override
  String get obsNoModelUsage => 'Még nincs rögzített modellhasználat.';

  @override
  String obsRunCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# futtatás',
      one: '# futtatás',
    );
    return '$_temp0';
  }

  @override
  String get obsPerRunTitle => 'Futtatásonként';

  @override
  String get obsPerRunSubtitle => 'Egy futtatás tipikus tokenköltsége';

  @override
  String get obsMedianRunTokens => 'Medián futtatás tokenek';

  @override
  String get obsMedianRunTokensSub => 'Középpont az összes futtatásban';

  @override
  String get obsRunsInWorkspace => 'Ebben a munkaterületben';

  @override
  String get obsCostShare => 'Költségrészesedés';

  @override
  String get obsQuotaConfiguredLimits => 'Beállított korlátok';

  @override
  String get obsQuotaConfiguredLimitsSubtitle =>
      'Használat a beállított plafonokkal szemben, a legrosszabb állapot előre.';

  @override
  String get obsQuotaAddLimit => 'Korlát hozzáadása';

  @override
  String get obsQuotaNoLimits =>
      'Még nincsenek kvótakorlátok — adjon hozzá egyet a plafonhoz viszonyított követéshez.';

  @override
  String obsQuotaRemoveSemantic(String title) {
    return '$title korlát eltávolítása';
  }

  @override
  String obsQuotaResetDetail(String duration, String status) {
    return 'Visszaáll $duration múlva · $status';
  }

  @override
  String get obsQuotaUsageWindows => 'Használati ablakok';

  @override
  String get obsQuotaUsageWindowsSubtitle =>
      'Megfigyelt használat minden szolgáltatónál, plafon nélkül.';

  @override
  String get obsQuotaNoUsage => 'Még nincs rögzített használat.';

  @override
  String get obsQuotaTokensUsed => 'Felhasznált tokenek';

  @override
  String get obsQuotaRequests => 'Kérések';

  @override
  String get obsQuotaUnitTokens => 'tokenek';

  @override
  String get obsQuotaUnitRequests => 'kérések';

  @override
  String get obsQuotaUnitCost => 'költség';

  @override
  String get obsQuotaAddLimitTitle => 'Kvótakorlát hozzáadása';

  @override
  String get obsQuotaProviderLabel => 'Szolgáltató';

  @override
  String get obsQuotaWindowLabel => 'Ablak';

  @override
  String get obsQuotaUnitLabel => 'Egység';

  @override
  String obsQuotaLimitLabel(String unit) {
    return 'Korlát ($unit)';
  }

  @override
  String get obsQuotaCentsHint => 'US centben (500 = \$5.00).';

  @override
  String get obsQuotaStatusOk => 'Rendben';

  @override
  String get obsQuotaStatusWarning => 'Figyelmeztetés';

  @override
  String get obsQuotaStatusExhausted => 'Kimerítve';

  @override
  String get obsQuotaStatusUnknown => 'Ismeretlen';

  @override
  String get obsGoalNoActiveTitle => 'Nincs aktív cél';

  @override
  String get obsGoalNoActiveBody =>
      'Állítson be célt, hogy az ügynököknek legyen objektívjük és opcionális tokenkeretük. A futtatások befejeztével a keret telik, és az ügynököket a lezárásra terelik, ha majdnem elfogyott.';

  @override
  String get obsGoalSetGoal => 'Cél beállítása';

  @override
  String get obsGoalTokenBudget => 'Tokenkeret';

  @override
  String obsGoalTokensLeft(String tokens) {
    return '$tokens maradt';
  }

  @override
  String obsGoalTokensUsedNoBudget(String tokens) {
    return '$tokens (nincs beállított keret)';
  }

  @override
  String get obsGoalTokensUsed => 'Felhasznált tokenek';

  @override
  String get obsGoalElapsed => 'Eltelt';

  @override
  String get obsGoalWrapUp => 'Lezárás';

  @override
  String get obsGoalClear => 'Cél törlése';

  @override
  String get obsGoalFallbackTitle => 'Cél';

  @override
  String get obsGoalSubtitle => 'Célmód kerete';

  @override
  String get obsGoalStatusActive => 'Aktív';

  @override
  String get obsGoalStatusPaused => 'Szüneteltetve';

  @override
  String get obsGoalStatusBudgetLimited => 'Keretkorlátozott';

  @override
  String get obsGoalStatusComplete => 'Kész';

  @override
  String get obsGoalStatusDropped => 'Eldobva';

  @override
  String get obsGoalObjectiveLabel => 'Célkitűzés';

  @override
  String get obsGoalBudgetLabel => 'Tokenkeret (nem kötelező)';

  @override
  String get obsGoalSetAction => 'Cél beállítása';

  @override
  String get obsBenchmarkPassAt1 => 'pass@1';

  @override
  String get obsBenchmarkSuccessPct => 'Siker %';

  @override
  String get obsBenchmarkPassed => 'Átment';

  @override
  String get obsBenchmarkFailed => 'Sikertelen';

  @override
  String get obsBenchmarkErrors => 'Hibák';

  @override
  String get obsBenchmarkSpend => 'Költés';

  @override
  String get obsBenchmarkCostPerTask => 'Költség / feladat';

  @override
  String get obsBenchmarkTrials => 'Próbák';

  @override
  String get obsBenchmarkNoTrials => 'Még nincs értékelhető futtatás.';

  @override
  String obsBenchmarkAndMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'És $count további',
      one: 'És 1 további',
    );
    return '$_temp0';
  }

  @override
  String get obsBenchmarkTrialPass => 'Siker';

  @override
  String get obsBenchmarkTrialFail => 'Hiba';

  @override
  String get obsBenchmarkTrialError => 'Hiba';

  @override
  String get obsBenchmarkTrialRunning => 'Fut';

  @override
  String get obsBenchmarkReward => 'Jutalom';

  @override
  String get obsBenchmarkReport => 'Jelentés';

  @override
  String get obsBenchmarkCopyMarkdown => 'Markdown másolása';

  @override
  String get obsBenchmarkCopied => 'Jelentés a vágólapra másolva';

  @override
  String get obsBehaviorCaption =>
      'Ezek a saját üzeneteiből elemzett frusztrációs jelek — a beszélgetés egészségének olvasata, nem az ügynökök pontszáma. Helyben számolva; semmi nem hagyja el ezt az eszközt.';

  @override
  String get obsBehaviorMessagesAnalyzed => 'Elemzett üzenetek';

  @override
  String get obsBehaviorTotalSignals => 'Összes jel';

  @override
  String get obsBehaviorYelling => 'Kiabálás';

  @override
  String get obsBehaviorProfanity => 'Trágárság';

  @override
  String get obsBehaviorAnguish => 'Gyötrelem';

  @override
  String get obsBehaviorNegation => 'Tagadás';

  @override
  String get obsBehaviorRepetition => 'Ismétlés';

  @override
  String get obsBehaviorBlame => 'Hibáztatás';

  @override
  String get obsBehaviorConversationsTitle => 'Legfrusztráltabb beszélgetések';

  @override
  String get obsBehaviorConversationsSubtitle =>
      'Jelsűrűség szerint rangsorolva az üzeneteiben.';

  @override
  String get obsBehaviorNoSignals =>
      'Nem észlelhető frusztrációs jel — sima vitorlázás.';

  @override
  String obsBehaviorMessagesCount(String count) {
    return '$count üzenet elemezve';
  }

  @override
  String obsBehaviorSignalsCount(String count) {
    return '$count jel';
  }

  @override
  String get obsAgentStatusIdle => 'Tétlen';

  @override
  String get obsAgentKindSub => 'Al';

  @override
  String get noChecksOnCommit => 'Ezen a commiton még nem futott ellenőrzés.';

  @override
  String checksSummaryRunning(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Fut — $count feladat',
      one: 'Fut — 1 feladat',
    );
    return '$_temp0';
  }

  @override
  String checksSummarySuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Minden ellenőrzés sikeres — $count feladat',
      one: 'Minden ellenőrzés sikeres — 1 feladat',
    );
    return '$_temp0';
  }

  @override
  String checksSummaryNeutral(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Befejezve — $count feladat',
      one: 'Befejezve — 1 feladat',
    );
    return '$_temp0';
  }

  @override
  String checksSummaryFailure(int failed, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$total feladat',
      one: '1 feladat',
    );
    return '$failed / $_temp0 sikertelen';
  }

  @override
  String graphJobsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# feladat',
      one: '# feladat',
    );
    return '$_temp0';
  }

  @override
  String matrixJobLabel(String jobId) {
    return 'Mátrix: $jobId';
  }

  @override
  String get jobLogsPending =>
      'A naplók itt jelennek meg, amikor a feladat befejeződik.';

  @override
  String get jobLogsUnavailable => 'Ehhez a feladathoz nem érhetők el naplók.';

  @override
  String get noLogsForStep => 'Ehhez a lépéshez nem rögzült napló.';

  @override
  String get jobLogsTruncated =>
      'Napló csonkolva — a legutóbbi kimenet látható.';

  @override
  String get fullLog => 'Teljes napló';

  @override
  String get copyLogs => 'Naplók másolása';

  @override
  String get resizeGraph => 'Húzza a gráf átméretezéséhez';

  @override
  String workflowRunStartedAgo(String time) {
    return 'Elindítva $time';
  }

  @override
  String workflowRunCompletedAgo(String time) {
    return 'Befejezve $time';
  }

  @override
  String get chatBridgesTitle => 'Csevegőhidak';

  @override
  String chatProviderDescription(String provider, String command) {
    return 'Említse a botot a(z) $provider felületen, hogy ügynököt tegyen valamire, vagy készítsen jegyvázlatokat a(z) $command paranccsal.';
  }

  @override
  String chatConnectProvider(String provider) {
    return '$provider csatlakoztatása';
  }

  @override
  String get chatDisconnectProvider => 'Leválasztás';

  @override
  String chatConnectedTo(String botName, String teamName) {
    return '$botName itt: $teamName';
  }

  @override
  String get chatStateLive => 'Élő';

  @override
  String get chatStateConnecting => 'Csatlakozás…';

  @override
  String get chatStateError => 'Kapcsolódási hiba';

  @override
  String get chatNotConnected => 'Nincs csatlakoztatva';

  @override
  String chatStreamingUnavailable(String provider) {
    return 'Az élő streamelés ki van kapcsolva ehhez a(z) $provider alkalmazáshoz — a válaszok egy üzenetként érkeznek.';
  }

  @override
  String chatAdminOnly(String provider) {
    return 'Csak admin csatlakoztathatja a(z) $provider szolgáltatást ehhez a munkaterülethez.';
  }

  @override
  String chatConnectHint(String provider) {
    return 'Hozzon létre egy $provider alkalmazást, majd illessze be a hitelesítő adatait ide. A Control Center kifelé csatlakozik a(z) $provider felülethez, így ennek a szervernek nincs szüksége nyilvános címre.';
  }

  @override
  String chatOpenConsole(String provider) {
    return '$provider konzol megnyitása';
  }

  @override
  String get chatOpenSetupGuide => 'Beállítási útmutató';

  @override
  String get chatFieldBotToken => 'Bot token';

  @override
  String get chatFieldAppToken => 'Alkalmazásszintű token';

  @override
  String get chatFieldConfigRefreshToken => 'Alkalmazáskonfigurációs token';

  @override
  String chatFieldOptional(String label) {
    return '$label (nem kötelező)';
  }

  @override
  String chatLinkMyAccount(String provider) {
    return 'A(z) $provider fiókom összekapcsolása';
  }

  @override
  String chatLinkMyAccountDescription(String provider) {
    return 'Kapcsolja össze a(z) $provider fiókját, hogy az onnan küldött üzenetek Önhöz legyenek rendelve.';
  }

  @override
  String chatLinkedAs(String externalUserId) {
    return 'Összekapcsolva: $externalUserId';
  }

  @override
  String chatLinkCodeTitle(String provider) {
    return 'A(z) $provider fiók összekapcsolása';
  }

  @override
  String chatLinkCodeInstruction(String provider) {
    return 'Küldje el ezt a kódot a(z) $provider botnak közvetlen üzenetben. Egyszer használható, és 15 perc múlva lejár.';
  }

  @override
  String chatLinkCodeLinked(String provider) {
    return 'A(z) $provider fiókja mostantól össze van kapcsolva — az onnan küldött üzenetek Önhöz rendelődnek.';
  }

  @override
  String get chatLinkedAccounts => 'Összekapcsolt fiókok';

  @override
  String chatNoLinkedAccounts(String provider) {
    return 'Még senki sem kapcsolta össze a(z) $provider fiókját.';
  }

  @override
  String chatLinkedMemberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# összekapcsolt fiók',
      one: '# összekapcsolt fiók',
    );
    return '$_temp0';
  }

  @override
  String chatLinkMethodEmail(String externalUserId) {
    return '$externalUserId · e-mail alapján párosítva';
  }

  @override
  String chatLinkMethodCode(String externalUserId) {
    return '$externalUserId · kóddal összekapcsolva';
  }

  @override
  String get chatUnlink => 'Leválasztás';

  @override
  String get chatCustomizeBot => 'Bot testreszabása';

  @override
  String get chatCustomizeBotDescription =>
      'Nevezze át a botot, módosítsa, mit mond magáról, vagy nevezze át a slash parancsot.';

  @override
  String get chatCustomizeBotUnavailable =>
      'A Control Centernek alkalmazáskonfigurációs tokenre van szüksége a bot szerkesztéséhez. Csatlakozzon újra, és adjon meg egyet.';

  @override
  String chatCreateAppTitle(String provider) {
    return 'A(z) $provider alkalmazás létrehozása';
  }

  @override
  String chatCreateAppHint(String provider) {
    return 'A Control Center létrehozhatja Önnek a(z) $provider alkalmazást, a megfelelő jogosultságokkal és eseményekkel. A(z) $provider felületen fejezi be, majd ide illeszti a hitelesítő adatokat.';
  }

  @override
  String get chatCreateApp => 'Alkalmazás létrehozása';

  @override
  String get chatCreateAppCta => 'Alkalmazás létrehozása helyettem';

  @override
  String get chatAppNameLabel => 'Alkalmazás neve';

  @override
  String get chatBotDisplayNameLabel =>
      'Bot neve (amit a tagok az @ után gépelnek)';

  @override
  String get chatDescriptionLabel => 'Rövid leírás';

  @override
  String get chatAgentDescriptionLabel => 'Mit mond a bot, hogy mire képes';

  @override
  String get chatCommandLabel => 'Slash parancs';

  @override
  String get chatDirectMessages => 'Közvetlen üzenetek';

  @override
  String chatDirectMessagesHint(String provider) {
    return 'Lehetővé teszi, hogy a tagok DM-ben csevegjenek a bottal. Fizetős $provider csomagra lehet szükség.';
  }

  @override
  String chatAppCreated(String provider, String appId) {
    return 'A(z) $provider létrehozta a(z) $appId alkalmazást.';
  }

  @override
  String chatRemainingSteps(String provider) {
    return 'Néhány lépés maradt, és csak a(z) $provider tudja megtenni őket:';
  }

  @override
  String get chatStepAppToken => 'Alkalmazásszintű token generálása';

  @override
  String get chatStepInstall => 'Az alkalmazás telepítése';

  @override
  String get chatOpenAppSettings => 'Alkalmazásbeállítások megnyitása';

  @override
  String get chatContinueToCredentials => 'Hitelesítő adatok beillesztése';

  @override
  String chatBotUpdated(String provider) {
    return 'Bot frissítve a(z) $provider felületen.';
  }

  @override
  String chatScopesChangedReinstall(String provider) {
    return 'A(z) $provider módosította az alkalmazás jogosultságait. Telepítse újra az alkalmazást, hogy érvényesüljenek.';
  }

  @override
  String get chatReinstallApp => 'Alkalmazás újratelepítése';

  @override
  String chatIconNotEditable(String provider) {
    return 'A bot ikonját csak a(z) $provider saját alkalmazásbeállításaiban lehet módosítani.';
  }

  @override
  String chatCreateAppLinkHint(String provider) {
    return 'Maga is létrehozhatja a(z) $provider felületen — token nélkül. A fenti beállítások a hivatkozással utaznak.';
  }

  @override
  String chatCreateAppWithLink(String provider) {
    return 'Létrehozás a(z) $provider felületen';
  }

  @override
  String chatSetupLinkBody(String provider) {
    return 'A(z) $provider a böngészőjében nyílt meg, ezzel a konfigurációval előre kitöltve. Hozza létre ott az alkalmazást, majd fejezze be ezeket a lépéseket, és térjen vissza a tokenekkel.';
  }

  @override
  String chatSetupLinkNotManageable(String provider) {
    return 'A(z) $provider nem jelenti, melyik alkalmazást hozta létre, ezért a bot itteni testreszabásához később alkalmazáskonfigurációs token kell.';
  }

  @override
  String get chatStepCreateApp =>
      'Az alkalmazás létrehozása az előre kitöltött konfigurációból';

  @override
  String chatStepCreateAppHint(String provider) {
    return 'Válasszon munkaterületet a(z) $provider felületen, és erősítse meg.';
  }

  @override
  String get chatStepAppTokenHint =>
      'Basic information → app-level tokens, a connections:write hatókörrel.';

  @override
  String get chatStepInstallHint =>
      'Install app → másolja a bot user OAuth tokent.';

  @override
  String get aboutAppVersion => 'Alkalmazásverzió';

  @override
  String get aboutServerVersion => 'Csatlakoztatott szerver';

  @override
  String get aboutRpcCatalog => 'RPC-katalógus';

  @override
  String get aboutServerUnknown => 'Nincs jelentve';

  @override
  String get serverStaleTitle =>
      'A csomagolt szerver régebbi, mint ez az alkalmazás';

  @override
  String serverStaleBody(String serverVersion, String appVersion) {
    return 'A futó cc_server $serverVersion, míg ez az alkalmazás $appVersion. Indítsa újra az alkalmazást, hogy felvegye a legújabb csomagolt szerverbuildet.';
  }

  @override
  String get serverStaleRemoteTitle =>
      'A csatlakoztatott szerver régebbi, mint ez az alkalmazás';

  @override
  String serverStaleRemoteBody(String serverVersion, String appVersion) {
    return 'A csatlakoztatott cc_server $serverVersion, míg ez az alkalmazás $appVersion. Frissítse a szervert, és indítsa újra a cc_server folyamatát.';
  }

  @override
  String get updateCheckButton => 'Frissítések keresése';

  @override
  String get updateChecking => 'Frissítések keresése…';

  @override
  String get updateUpToDate => 'Naprakész';

  @override
  String get updateDeferredBusy =>
      'Van kész frissítés, de egy megbeszélés felvétel alatt van — a vége után kérdez rá.';

  @override
  String get updateOpenedReleasesPage =>
      'A kiadások oldala megnyílt a böngészőben.';

  @override
  String get updateCheckFailed => 'A frissítéskeresés sikertelen';

  @override
  String updateAvailableVersion(String version) {
    return 'A(z) $version verzió elérhető.';
  }

  @override
  String get updateBannerTitle => 'Új Control Center érhető el';

  @override
  String get updateBannerRefresh => 'Frissítés';

  @override
  String get updateBlockedRecording =>
      'A frissítés szünetel, amíg egy megbeszélés felvétel alatt van — a végekor újratöltődik.';

  @override
  String get settingsScopeYou => 'Ön';

  @override
  String get settingsScopeWorkspace => 'Munkaterület';

  @override
  String get settingsScopeServer => 'Szerver';

  @override
  String get settingsProfile => 'Profil és identitás';

  @override
  String get settingsYourDevices => 'Az Ön eszközei';

  @override
  String get settingsWorkspaceGeneral => 'Általános';

  @override
  String get settingsServerConnection => 'Kapcsolat és állapot';

  @override
  String get settingsModelProviders => 'Modellszolgáltatók';

  @override
  String get settingsVoiceModels => 'Hang- és megbeszélésmodellek';

  @override
  String get settingsDiagnostics => 'Diagnosztika és adatvédelem';

  @override
  String get settingsAbout => 'Névjegy';

  @override
  String get settingsProfileDescription =>
      'Az Ön neve, e-mail-címe és git-identitása ebben a munkaterületen. Munkaterületet váltva ez a réteg is vált; a felhasználóneve, a bejelentkezése és az eszközei a fiókján maradnak, a Beállítások → Ön → Profil menüpontban.';

  @override
  String get settingsServerConnectionDescription =>
      'Melyik szerverrel beszél ez a kliens, és hogyan van ez a szerver megosztva (mDNS, alagutak, relé).';

  @override
  String get settingsAboutDescription => 'Build-identitás és frissítések.';

  @override
  String get settingsDiagnosticsDescription =>
      'Elszigetelés, indexelés, szinkronizálás, naplózás és összeomlásjelentés ehhez a telepítéshez.';

  @override
  String get settingsWorkspaceGeneralDescription =>
      'A munkaterület minden tagja számára közös szabályok és konvenciók.';

  @override
  String get settingsWorkspaceMeetingsDescription =>
      'Jegyzetsablonok és mentett hangok a munkaterület megbeszéléseihez.';

  @override
  String get settingsWorkspacePolicyLabel => 'Munkaterület-szabályzat';

  @override
  String get settingsWorkspacePolicyDescription =>
      'A munkaterület minden tagjára és minden ügynökére vonatkozik.';

  @override
  String get settingsSecretGlobsLabel => 'Titkos útvonalak kizárása';

  @override
  String get settingsSecretGlobsHelp =>
      'Soronként egy glob. Ezek az útvonalak rejtve maradnak a megtekintők és vendégek elől a kódot hordozó felületeken, a beépített alapértelmezetteken felül.';

  @override
  String get settingsReviewConcurrencyLabel => 'Átnézési szétosztás';

  @override
  String get settingsReviewConcurrencyHelp =>
      'Hány átnéző kerül párhuzamosan kiosztásra, ha nincs explicit szám megadva.';

  @override
  String get settingsReviewLevelLabel => 'Átnézési szint';

  @override
  String get settingsReviewLevelHelp =>
      'Milyen mély az AI-átnézés, és mennyit jelent belőle eleve. Semmi sem vész el — a könnyebb szint a kisebb megállapításokat csoportosítja, nem dobja el őket.';

  @override
  String get reviewLevelLight => 'Könnyű';

  @override
  String get reviewLevelBalanced => 'Kiegyensúlyozott';

  @override
  String get reviewLevelThorough => 'Alapos';

  @override
  String get reviewLevelLightHint =>
      'Egy átnéző. Csak az kerül előre, ami anyagilag számít.';

  @override
  String get reviewLevelBalancedHint =>
      'Három átnéző: QA, architektúra és implementáció.';

  @override
  String get reviewLevelThoroughHint =>
      'Biztonsági és teljesítmény-szakértőket ad, és mindent jelent, amit talált.';

  @override
  String get askAiReviewAtLevel => 'Átnézés más szinten';

  @override
  String get reviewFindingResolve => 'Javítva';

  @override
  String get reviewFindingResolveHint =>
      'Jelölje ezt a megállapítást javítottnak. Többé nem számít az átnézés ellen.';

  @override
  String reviewConfirmerLabel(int number) {
    return '$number. felülvizsgáló';
  }

  @override
  String get reviewFindingDismiss => 'Elvetés';

  @override
  String get reviewFindingDismissHint =>
      'Nem valódi probléma. Az átnézők a jövőbeli PR-eken nem jelzik ezt a mintát.';

  @override
  String get reviewFindingReopen => 'Újranyitás';

  @override
  String get reviewFindingStatusUndoLabel => 'Megállapítás állapota';

  @override
  String get reviewFindingDismissTitle => 'Megállapítás elvetése';

  @override
  String get reviewFindingDismissReasonHint =>
      'Miért nem vonatkozik ez? Az átnézők elolvassák.';

  @override
  String reviewFindingStatusFailed(String error) {
    return 'Nem sikerült frissíteni a megállapítást: $error';
  }

  @override
  String get reviewStaleTitle => 'Ez az átnézés elavult';

  @override
  String get reviewStaleBody =>
      'A pull request továbbment, mióta ez az átnézés lefutott. A megállapítások már nem létező kódra mutathatnak.';

  @override
  String reviewStaleReviewedAt(String sha) {
    return 'Átnézve: $sha';
  }

  @override
  String get reviewStaleRerun => 'Átnézés újra';

  @override
  String reviewStaleNotificationTitle(int prNumber) {
    return 'Elavult átnézés a #$prNumber PR-en';
  }

  @override
  String reviewStaleNotificationBody(String title) {
    return 'A(z) $title új commitokat kapott az utolsó átnézés óta.';
  }

  @override
  String get reviewCategorySecurity => 'Biztonság';

  @override
  String get reviewCategoryStability => 'Stabilitás';

  @override
  String get reviewCategoryDataIntegrity => 'Adatintegritás';

  @override
  String get reviewCategoryCorrectness => 'Helyesség';

  @override
  String get reviewCategoryPerformance => 'Teljesítmény';

  @override
  String get reviewCategoryMaintainability => 'Karbantarthatóság';

  @override
  String get reviewEffortQuickWin => 'Gyors nyereség';

  @override
  String get reviewEffortModerate => 'Közepes';

  @override
  String get reviewEffortHeavyLift => 'Nagy munka';

  @override
  String get reviewProposedFix => 'Javasolt javítás';

  @override
  String get reviewAiAgentPrompt => 'Prompt AI-ügynököknek';

  @override
  String get reviewCopyAiPrompt => 'Prompt másolása';

  @override
  String get settingsWorkspaceAdminOnly =>
      'Csak a munkaterület adminjai módosíthatják ezeket.';

  @override
  String get settingsModelsTitle => 'Modellek';

  @override
  String get settingsModelsDescription =>
      'A modell és az erőfeszítés, amelyet a futtatás kap, ha nincs megnevezve, és az a modell, amelyet a rövid feladatok használnak.';

  @override
  String get settingsModelsDefaultTitle => 'Alapértelmezett modell';

  @override
  String get settingsModelsDefaultDescription =>
      'Azok a beszélgetések, pipeline-csomópontok és ütemezések, amelyek nem neveznek meg modellt, ezzel a modellel futnak. Egy beszélgetés bármikor megváltoztathatja.';

  @override
  String get settingsModelsDefaultUnset => 'Nincs beállítva';

  @override
  String get settingsModelsDefaultMissing =>
      'Alapértelmezett nélkül a modellt nem nevező futtatás mindaddig vissza lesz utasítva, amíg valaki nem választ egyet.';

  @override
  String get settingsModelsSmallTaskTitle => 'Modell a rövid feladatokhoz';

  @override
  String get settingsModelsSmallTaskDescription =>
      'Címek, összefoglalók és más rövid feladatok ezt a modellt használják. Az automatikus az alapértelmezett modell szolgáltatójától választ egy gyors modellt.';

  @override
  String get settingsModelsSmallTaskAutomatic => 'Automatikus';

  @override
  String get workspaceBudgetTitle => 'Havi költségkeret';

  @override
  String get workspaceBudgetDescription =>
      'Ennyi lehet a munkaterület futtatásainak legfeljebb költsége egy naptári hónapban, UTC szerint számolva.';

  @override
  String workspaceBudgetSpentOf(String spent, String limit, int percent) {
    return '$spent elköltve ebből: $limit ebben a hónapban ($percent%)';
  }

  @override
  String workspaceBudgetSpentNoLimit(String spent) {
    return '$spent elköltve ebben a hónapban. Nincs limit beállítva.';
  }

  @override
  String get workspaceBudgetLimitLabel => 'Havi limit';

  @override
  String workspaceBudgetLimitInvalid(String max) {
    return 'Adjon meg nullánál nagyobb összeget, legfeljebb $max.';
  }

  @override
  String get workspaceBudgetSave => 'Limit mentése';

  @override
  String get workspaceBudgetRemove => 'Limit eltávolítása';

  @override
  String get workspaceBudgetHardStopTitle =>
      'Felügyelet nélküli futtatások tartása a limitnél';

  @override
  String get workspaceBudgetHardStopDescription =>
      'Amikor a havi költés eléri a limitet, azok a futtatások, amelyek anélkül indulnak, hogy valaki gépelne (ütemezések, célok, pull request-válaszok, gyermekbeszélgetések jelentései), legfeljebb 7 napig várnak magasabb limitre vagy a következő hónapra, az ügynökök pedig nem indíthatnak gyermekbeszélgetéseket. A már futó futtatások befejeződnek, és a személy által küldött üzenet továbbra is elindít egy futtatást. Kikapcsolva a limit elérése csak figyelmeztetést rögzít.';

  @override
  String get workspaceBudgetBlockedTitle => 'A havi limit elérve';

  @override
  String get workspaceBudgetBlockedBody =>
      'A felügyelet nélküli futtatások várakoznak, és az ügynökök nem indíthatnak gyermekbeszélgetéseket. Emelje meg vagy törölje a limitet, hogy továbbmehessenek, vagy várjon a következő hónapig.';

  @override
  String get chatMyAccountsTitle => 'Összekapcsolt csevegőfiókok';

  @override
  String get settingsServerSso => 'Egyszeri bejelentkezés';

  @override
  String get settingsServerSsoDescription =>
      'SAML és OpenID Connect bejelentkezés felhasználó-provisioninggel';

  @override
  String get ssoProviderSaml => 'SAML';

  @override
  String get ssoProviderOidc => 'OpenID Connect';

  @override
  String get ssoEnabledDescription =>
      'A felhasználók ezzel a szolgáltatóval jelentkezhetnek be';

  @override
  String get ssoEnabledDescriptionOn =>
      'A bejelentkezés élő ehhez a szolgáltatóhoz';

  @override
  String get ssoIdpMetadataLabel => 'IdP-metaadat XML';

  @override
  String get ssoIdpMetadataHint => 'illesze be az IdP EntityDescriptor XML-jét';

  @override
  String get ssoEmailAttributeLabel => 'E-mail attribútum';

  @override
  String get ssoDisplayNameAttributeLabel => 'Megjelenített név attribútum';

  @override
  String get ssoGroupsAttributeLabel => 'Csoportok attribútum';

  @override
  String get ssoIssuerLabel => 'Kibocsátó URL';

  @override
  String get ssoClientIdLabel => 'Kliens-ID';

  @override
  String get ssoGroupsClaimLabel => 'Csoportok claim';

  @override
  String get ssoAutoMemberLabel =>
      'Felhasználók hozzáadása minden munkaterülethez az első bejelentkezéskor';

  @override
  String get ssoAutoMemberDescription =>
      'Kapcsolja ki, ha munkaterületenként meghívó kell';

  @override
  String get ssoAllowJitLabel =>
      'Ismeretlen felhasználók provisionálása az első bejelentkezéskor';

  @override
  String get ssoAllowJitDescription =>
      'Kapcsolja ki, ha a meglévő fiók nélküli felhasználókat el kell utasítani';

  @override
  String get ssoAllowIdpInitiatedLabel =>
      'Kéretlen (IdP-indított) bejelentkezés elfogadása';

  @override
  String get ssoAllowIdpInitiatedDescription =>
      'Szigorúan azokhoz az IdP-portálokhoz, amelyek közvetlenül indítanak alkalmazásokat';

  @override
  String get ssoWantResponseSignedLabel => 'Aláírt válaszboríték megkövetelése';

  @override
  String get ssoWantResponseSignedDescription =>
      'Az assertion aláírások mindig kötelezők';

  @override
  String get ssoTestConnectionButton => 'Kapcsolat tesztelése';

  @override
  String get ssoTestConnectionOk => 'A kapcsolat működik:';

  @override
  String get ssoCopySpMetadata => 'SP-metaadat másolása';

  @override
  String get ssoCopySpMetadataDone => 'SP-metaadat a vágólapra másolva';

  @override
  String get ssoSavedToast => 'Egyszeri bejelentkezés beállításai mentve';

  @override
  String get ssoUnavailable =>
      'Ez a szerver nem teszi közzé az egyszeri bejelentkezés beállításait. Frissítse a szerverbinárist, és próbálja újra.';

  @override
  String get ssoScimCardTitle => 'Felhasználó-provisioning (SCIM)';

  @override
  String get ssoScimDescription =>
      'Irányítsa az identitásszolgáltató SCIM-csatlakozóját az alábbi végpontra egy bearer tokennel. A deprovisioning másodperceken belül visszavonja a munkameneteket és a munkaterület-hozzáférést. A szervernek elérhetőnek kell lennie az IdP számára (alagút vagy nyilvános URL).';

  @override
  String get ssoScimEndpoint => 'SCIM-végpont';

  @override
  String get ssoScimEndpointUnknownOrigin =>
      'Először állítsa be a szerver nyilvános URL-jét, vagy engedélyezzen alagutat';

  @override
  String get ssoScimRegenerate => 'Token újragenerálása';

  @override
  String get ssoScimRegenerateConfirm =>
      'Új SCIM bearer tokent generál? Az előző token azonnal érvénytelen lesz.';

  @override
  String get ssoScimTokenTitle => 'Bearer token';

  @override
  String get ssoScimTokenPresent => 'Van beállított token';

  @override
  String get ssoScimTokenAbsent =>
      'Még nincs token — generáljon egyet a SCIM engedélyezéséhez';

  @override
  String get ssoScimTokenOnce => 'SCIM-token (egyszer jelenik meg)';

  @override
  String ssoSignInWith(String provider) {
    return 'Bejelentkezés ezzel: $provider';
  }

  @override
  String get ssoOpensBrowser =>
      'Megnyitja a böngészőt a bejelentkezés befejezéséhez';

  @override
  String get ssoWaitingForBrowser =>
      'Várakozás, hogy a böngésző befejezze a bejelentkezést…';

  @override
  String get ssoBrowserOpenFailed =>
      'Nem sikerült megnyitni a böngészőt az egyszeri bejelentkezéshez';

  @override
  String get ssoUseManualPairing =>
      'Bejelentkezés meghívóval vagy párosítási kulccsal helyette';

  @override
  String get ssoHideManualPairing => 'Kézi párosítás elrejtése';

  @override
  String get ssoClientIdHint =>
      'Nyilvános (PKCE) kliens — nincs szükség titokra';

  @override
  String get ssoClientSecretLabel => 'Kliens titok (nem kötelező)';

  @override
  String get ssoClientSecretHintUnset => 'Csak bizalmas IdP-kliensekhez kell';

  @override
  String get ssoClientSecretHintSet =>
      'Van tárolt titok — hagyja üresen a megtartásához';

  @override
  String get ssoPairingToggle =>
      'Kézi párosítás engedélyezése (meghívókódok és párosítási kulcsok)';

  @override
  String get ssoPairingToggleDescription =>
      'Kapcsolja ki, hogy a csatlakozás csak egyszeri bejelentkezéssel történjen — az új eszközök SSO-bejelentkezéseken keresztül érkeznek; a meglévők tovább működnek';

  @override
  String get ssoPairConfirmTitle => 'Csatlakozik a szerverhez?';

  @override
  String ssoPairConfirmBody(String server) {
    return 'Bejelentkezési hitelesítő adat érkezett a(z) $server szerverhez, de ebből az alkalmazásból nem indult bejelentkezés. Csatlakozik ehhez a szerverhez?';
  }

  @override
  String get ssoPairConfirmConnect => 'Csatlakozás';

  @override
  String get ssoPairConfirmCancel => 'Mellőzés';

  @override
  String get forgeConnections => 'Kódtárhely';

  @override
  String get connect => 'Csatlakozás';

  @override
  String get disconnect => 'Leválasztás';

  @override
  String get notConnected => 'Nincs csatlakoztatva';

  @override
  String get checkingConnection => 'Kapcsolat ellenőrzése…';

  @override
  String forgeTokenTitle(String forge) {
    return '$forge token';
  }

  @override
  String get settingsAudio => 'Hang';

  @override
  String get settingsAudioDescription =>
      'Mikrofon, diktálás, megbeszélésészlelés és hangtájkimenet.';

  @override
  String get audioDevicesSection => 'Hangeszközök';

  @override
  String get inputProfileSection => 'Bemeneti profil';

  @override
  String get inputProfileVoiceIsolation => 'Hangizoláció';

  @override
  String get inputProfileVoiceIsolationHint =>
      'A hangod az előtérben van. A környezetedben lévő zene, videó és más hangok halkabbak lesznek a diktálás és a megbeszélések átírása előtt.';

  @override
  String get inputProfileStudio => 'Stúdió';

  @override
  String get inputProfileStudioHint =>
      'A mikrofon feldolgozás nélkül, olyan, amilyen. Csendes szobához, vagy olyan mikrofonhoz, amely már maga tisztítja a hangot.';

  @override
  String get inputProfileCustom => 'Egyéni';

  @override
  String get inputProfileCustomHint => 'Válaszd ki magad a feldolgozást.';

  @override
  String get inputProfileEchoCancellation => 'Visszhangszűrés';

  @override
  String get inputProfileEchoCancellationHint =>
      'Kiszűri a mikrofonból azt, amit ez a számítógép lejátszik, így egy videó vagy hívás hangja nem kerül le úgy, mintha te mondtad volna.';

  @override
  String get inputProfileNoiseSuppression => 'Zajcsökkentés';

  @override
  String get inputProfileNoiseSuppressionHint =>
      'Az átírás előtt halkítja azokat a hangokat, amelyek nem a te hangod.';

  @override
  String get voiceInputBehaviorSection => 'Diktálás és megbeszélések';

  @override
  String get audioOutputDeviceTitle => 'Kimeneti eszköz';

  @override
  String get audioOutputDefaultHint =>
      'Minden alkalmazáshang a rendszer alapértelmezett kimenetén szól.';

  @override
  String get audioOutputGone =>
      'A kijelölt kimeneti eszköz már nincs csatlakoztatva — a rendszer alapértelmezettje van használatban, amíg másikat nem választ.';

  @override
  String get reviewHubIntroBody =>
      'Az ügynökök elemzik a diffet, feltérképezik a változási területeket, és konszenzusos ítéletre jutnak.';

  @override
  String get reviewHubAlreadyRunning =>
      'Ehhez a pull requesthoz már fut egy átnézés';

  @override
  String reviewHubDeltaSummary(int resolved, int added, int open) {
    return 'Az utolsó átnézés óta: $resolved megoldva · $added új · $open még nyitott';
  }

  @override
  String reviewHubDeltaPreviousSha(String sha) {
    return 'Korábban átnézve: $sha';
  }

  @override
  String reviewArtifactFixAll(int count) {
    return '$count megállapítás küldése az ügynöknek';
  }

  @override
  String reviewArtifactFixSelected(int count) {
    return '$count kijelölt küldése az ügynöknek';
  }

  @override
  String reviewArtifactCommentSelected(int count) {
    return '$count kijelölt megjegyzése';
  }

  @override
  String get webConnectStayConnected => 'Maradjon csatlakozva ezen az eszközön';

  @override
  String get webConnectStayConnectedDetail =>
      'Maradjon csatlakozva ezen az eszközön (a kulcsot ebben a böngészőben tárolja)';

  @override
  String failedToCreateWorkspace(String error) {
    return 'Nem sikerült létrehozni a munkaterületet: $error';
  }

  @override
  String committedRelative(String relative) {
    return 'commitolva $relative';
  }

  @override
  String get newConversation => 'Új beszélgetés';

  @override
  String get untitledConversation => 'Névtelen beszélgetés';

  @override
  String get conversationTitleOptionalHint =>
      'Nem kötelező — hagyja üresen, és a címmodell automatikusan elnevezi';

  @override
  String get contentSynthesizerUnavailable =>
      'A Content synthesizer ügynök hiányzik, vagy nincs működő futtatója';

  @override
  String get conversationTitleGenerate => 'Generálás';

  @override
  String get conversationTitleNoMessages =>
      'Előbb küldjön egy üzenetet. A cím abból készül.';

  @override
  String get conversationTitleGenerateFailed =>
      'Nem sikerült címet generálni. Próbálja újra.';

  @override
  String get startThread => 'Szál indítása';

  @override
  String get deleteSpaceConfirm => 'Törli ezt a teret? Minden üzenet elvész.';

  @override
  String threadTabTitle(String title) {
    return 'Szál: $title';
  }

  @override
  String threadReplyCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# válasz',
      one: '# válasz',
    );
    return '$_temp0';
  }

  @override
  String threadLastReply(String time) {
    return 'Utolsó válasz $time';
  }

  @override
  String get signInAgain => 'Bejelentkezés újra';

  @override
  String get forgeSignInBannerTitle =>
      'A kódtárhely nincs csatlakoztatva ebben a munkaterületben';

  @override
  String get forgeSignInBannerBody =>
      'Egy bejelentkezés lejárt vagy visszavonták, vagy ez a munkaterület saját GitHub Appot használ. A pull requestek, az átnézések és a tárolók szinkronizálása szünetel, amíg be nem jelentkezel.';

  @override
  String get forgeSignInBannerAction => 'Bejelentkezés';

  @override
  String get ticketing => 'Jegykezelés';

  @override
  String get ticketingProviderHelp =>
      'Hol élnek a jegyei. A helyi a Control Centerben tartja őket.';

  @override
  String providerComingSoon(String provider) {
    return '$provider (hamarosan)';
  }

  @override
  String get ticketProviderLocal => 'Helyi';

  @override
  String get providerApps => 'Szolgáltatói alkalmazások';

  @override
  String get providerAppsDescription =>
      'Alkalmazások, amelyeket ez a szerver maga regisztrált az egyes szolgáltatóknál. Az emberek ezeken keresztül jelentkeznek be, és a háttérmunka, például a webhookok, a lekérdezés és a szinkronizálás ezeken fut, sosem egy személy bejelentkezésén.';

  @override
  String get providerAppId => 'Alkalmazás-ID';

  @override
  String get providerPrivateKey => 'Privát kulcs';

  @override
  String get providerClientId => 'Kliens-ID';

  @override
  String get providerClientSecret => 'Kliens titok';

  @override
  String get providerCallbackUrl => 'Callback URL';

  @override
  String get providerAppFullyConfigured =>
      'A szerver tud magaként viselkedni, és az emberek bejelentkezhetnek.';

  @override
  String get providerAppServerOnly =>
      'A szerver tud magaként viselkedni. Adjon hozzá kliens-ID-t és titkot, hogy az emberek bejelentkezhessenek.';

  @override
  String get providerAppSignInOnly =>
      'Az emberek bejelentkezhetnek. A háttérmunka a hitelesítő adataikra esik vissza.';

  @override
  String providerAppInstalledOn(String accounts) {
    return 'A hitelesítő adatok működnek. Telepítve: $accounts';
  }

  @override
  String get couldNotOpenBrowser =>
      'Nem sikerült böngészőt nyitni. Másolja a hivatkozást, és fejezze be a bejelentkezést maga.';

  @override
  String get contextUsage => 'Kontextushasználat';

  @override
  String get contextUsageFull => 'tele';

  @override
  String get contextUsageTokens => 'tokenek';

  @override
  String get contextSeeMore => 'Több megjelenítése';

  @override
  String get contextSegmentSystemPrompt => 'Rendszerprompt';

  @override
  String get contextSegmentRules => 'Szabályok';

  @override
  String get contextSegmentSkills => 'Készségek';

  @override
  String get contextSegmentToolDefinitions => 'Eszközdefiníciók';

  @override
  String get contextSegmentMcpTools => 'MCP- és dinamikus eszközök';

  @override
  String get contextSegmentDeferredTools => 'Igény szerint betöltött eszközök';

  @override
  String get contextSegmentSubagents => 'Gyermekbeszélgetések';

  @override
  String get contextSegmentMemory => 'Memória';

  @override
  String get contextSegmentConversation => 'Beszélgetés';

  @override
  String get contextSegmentRunner => 'Futtató prompt, eszközök és kör munkája';

  @override
  String get contextUsageMeasured => 'A modell utolsó hívása jelentette';

  @override
  String get contextUsageEstimated =>
      'Becslés, amíg egy futás nem jelent használatot';

  @override
  String get contextExplorerTitle => 'Kontextus';

  @override
  String get contextExplorerEverything => 'Minden';

  @override
  String get contextExplorerSelectPart =>
      'Válasszon egy részt a tartalmának megtekintéséhez';

  @override
  String get contextExplorerUnavailable => 'A kontextusbontás nem elérhető';

  @override
  String get contextRetry => 'Újrapróbálás';

  @override
  String get settingsFieldOptional => 'Nem kötelező';

  @override
  String get settingsFilterHint => 'Lista szűrése';

  @override
  String get settingsValueNotAvailable => 'Még nem elérhető';

  @override
  String get settingsNoEntriesYet => 'Még nincs itt semmi';

  @override
  String get settingsChangedBadge => 'Módosítva';

  @override
  String get ssoConnectionCardDescription =>
      'Válassza ki, hogyan jelentkeznek be az emberek erre a szerverre, majd kapcsolja be azt a kapcsolatot.';

  @override
  String get ssoUseSamlForSignIn => 'SAML használata a bejelentkezéshez';

  @override
  String get ssoUseOidcForSignIn =>
      'OpenID Connect használata a bejelentkezéshez';

  @override
  String get ssoSaveConnection => 'Kapcsolat mentése';

  @override
  String get ssoStateLive => 'Élő';

  @override
  String get ssoStateConfiguredOff => 'Beállítva, ki';

  @override
  String get ssoStateOnIncomplete => 'Be, hiányos';

  @override
  String get ssoStateActive => 'Aktív';

  @override
  String get ssoStateAllowed => 'Engedélyezve';

  @override
  String get ssoStateNoToken => 'Nincs token';

  @override
  String get ssoSummaryDirectorySync => 'Címtár-szinkron';

  @override
  String get ssoSummaryManualPairing => 'Kézi párosítás';

  @override
  String get ssoNoMethodLiveNote =>
      'Nincs élő bejelentkezési mód. Az új eszközök meghívóval vagy párosítási kulccsal csatlakoznak, amíg be nem állít egy kapcsolatot, és be nem kapcsolja.';

  @override
  String get ssoMethodSamlBlurb =>
      'SAML 2.0-t beszélő identitásszolgáltatókhoz, például Okta, Entra ID vagy Google Workspace.';

  @override
  String get ssoMethodOidcBlurb =>
      'OpenID Connectet beszélő identitásszolgáltatókhoz. Általában a kettő közül az egyszerűbben beállítható.';

  @override
  String get ssoGroupIdentityProvider => 'Identitásszolgáltató';

  @override
  String get ssoGroupIdentityProviderSamlDescription =>
      'Honnan jönnek az assertionök, és hogyan ellenőrzi őket ez a szerver.';

  @override
  String get ssoGroupIdentityProviderOidcDescription =>
      'Melyik kibocsátót bízza meg ez a szerver, és melyik kliensként hitelesít.';

  @override
  String get ssoSpEntityIdShortLabel => 'SP entity ID';

  @override
  String get ssoSpEntityIdDescription =>
      'Hagyja üresen, hogy a szerver URL-jéből származtassa.';

  @override
  String get ssoIssuerDescription =>
      'Az alap-URL, amely a szolgáltató discovery dokumentumát szolgálja.';

  @override
  String get ssoSecretStored => 'Tárolva';

  @override
  String get ssoGroupHandoff =>
      'Amire az identitásszolgáltatójának szüksége van';

  @override
  String get ssoGroupHandoffDescription =>
      'Illessze be ezeket a szolgáltatónál létrehozott alkalmazásba.';

  @override
  String get ssoOriginUnknownTitle =>
      'Ez a szerver nem ismeri a nyilvános URL-jét';

  @override
  String get ssoOriginUnknownBody =>
      'A bejelentkezési és callback URL-ek ebből épülnek, így a szolgáltatója addig nem éri el ezt a szervert, amíg nincs beállítva. Adjon hozzá nyilvános URL-t, vagy engedélyezzen alagutat: Szerver → Kapcsolat.';

  @override
  String get ssoAcsUrlLabel => 'Assertion consumer service (ACS) URL';

  @override
  String get ssoAcsUrlDescription =>
      'Ahová a szolgáltatója az aláírt assertiont POST-olja.';

  @override
  String get ssoSpEntityIdResolvedLabel => 'Szolgáltatói entity ID';

  @override
  String get ssoMetadataUrlLabel => 'SP-metaadat URL';

  @override
  String get ssoMetadataUrlDescription =>
      'A metaadatot importáló szolgáltatók innen is lekérhetik.';

  @override
  String get ssoRedirectUriLabel => 'Redirect URI';

  @override
  String get ssoRedirectUriDescription =>
      'Adja hozzá a szolgáltatója alkalmazásának engedélyezett redirect URI-jaihoz.';

  @override
  String get ssoSignInUrlLabel => 'Bejelentkezési URL';

  @override
  String get ssoSignInUrlDescription =>
      'Küldje ide az embereket az egyszeri bejelentkezés indításához.';

  @override
  String get ssoGroupAttributeMapping => 'Attribútum-leképezés';

  @override
  String get ssoGroupAttributeMappingDescription =>
      'Melyik claim viszi az egyes mezőket. Tartsa az alapértelmezetteket, hacsak a szolgáltatója nem nevezi át őket.';

  @override
  String get ssoGroupAccess => 'Hozzáférés és szerepek';

  @override
  String get ssoGroupAccessDescription =>
      'Mit tehet az, aki sikeresen bejelentkezik.';

  @override
  String get ssoDefaultRoleShortLabel => 'Alapértelmezett szerep';

  @override
  String get ssoDefaultRoleDescription =>
      'Annak jár, akinek a csoportjai egyik alábbi leképezésre sem illeszkednek.';

  @override
  String get ssoRoleMapShortLabel => 'Csoport–szerep leképezés';

  @override
  String get ssoRoleMapDescription =>
      'Az első illeszkedő csoport nyer. Tulajdonos így nem adható.';

  @override
  String get ssoRoleMapGroupHint => 'Csoportnév a szolgáltatójától';

  @override
  String get ssoRoleMapAdd => 'Leképezés hozzáadása';

  @override
  String get ssoRoleMapEmpty =>
      'Nincsenek leképezések — mindenki az alapértelmezett szerepet kapja.';

  @override
  String get ssoClockSkewShortLabel => 'Óraeltérés';

  @override
  String get ssoClockSkewDescription =>
      'Tűrés másodpercben az assertion időbélyegein. A 90 a legtöbb szolgáltatónak megfelel.';

  @override
  String get ssoScimGenerate => 'Token generálása';

  @override
  String get ssoScimTokenOnceBody =>
      'A vágólapra másolódott. Egyszer jelenik meg, és nem állítható vissza, ezért illessze be most a szolgáltatójába.';

  @override
  String get ssoPairingCardTitle => 'Kézi párosítás';

  @override
  String get ssoPairingCardDescription =>
      'A másik út erre a szerverre: meghívókódok és párosítási kulcsok, azoknak az eszközöknek, amelyek nem mennek át egyszeri bejelentkezésen.';

  @override
  String settingsCountOfTotal(int count, int total) {
    return '$count / $total';
  }

  @override
  String get providersNoneConnectedNote =>
      'Nincs csatlakoztatott szolgáltató, így a beépített ügynök-futtatókörnyezetnek nincs mire futnia. Adjon hozzá API-kulcsot, vagy jelentkezzen be egyikhez lent.';

  @override
  String get providersFilterHint => 'Szolgáltatók szűrése';

  @override
  String get providersNoneMatch => 'Semmi sem illeszkedik erre a szűrőre';

  @override
  String get providerDeniedHereTitle => 'Tiltva ebben a munkaterületben';

  @override
  String get providerDeniedHereBody =>
      'Az itteni ügynökök nem használhatják ezt a szolgáltatót, még ha csatlakoztatva is van. A többi munkaterületet nem érinti.';

  @override
  String get providerNeedsSignIn =>
      'Jelentkezzen be a szolgáltató használatához';

  @override
  String get providerNeedsApiKey =>
      'Adjon hozzá API-kulcsot a szolgáltató használatához';

  @override
  String get providerApiKeyLabel => 'API-kulcs';

  @override
  String get providerGenerationDefaults => 'Szolgáltatói alapértelmezettek';

  @override
  String get providerNoModelsYet =>
      'Még nincsenek jelentett modellek. Csatlakoztassa a szolgáltatót, majd szinkronizáljon.';

  @override
  String get providerModelsFilterHint => 'Modellek szűrése';

  @override
  String get adaptersNoneReadyNote =>
      'A katalógusban szereplő futtató-CLI-k egyike sem található ezen a gépen. Telepítsen egyet, majd frissítsen.';

  @override
  String get adaptersFilterHint => 'Futtatók szűrése';

  @override
  String get adaptersLaunchGroup => 'Indítás';

  @override
  String get adaptersLaunchGroupDescription =>
      'Mit kap ez a futtató, amikor egy ügynök elindítja. Ezeket a CLI telepítése előtt is beállíthatja.';

  @override
  String get adaptersEnvNone => 'Nincs beállítva';

  @override
  String adaptersEnvCount(int count) {
    return '$count beállítva';
  }

  @override
  String get adapterArgumentsDescription =>
      'Minden indításkor a futtató parancssorához fűződik.';

  @override
  String get settingsStateFailed => 'Sikertelen';

  @override
  String get providerAppsGroupServer => 'A szerverként viselkedés';

  @override
  String get providerAppsGroupServerDescription =>
      'Azok a munkaterületek használják, amelyek a szerver bejelentkezési alkalmazásait követik. Egy saját alkalmazásokat használó munkaterület a sajátját a Munkaterület → Integrációk menüpontban állítja be.';

  @override
  String get providerAppsGroupPrConversations => 'Pull request beszélgetések';

  @override
  String get providerAppsGroupPrConversationsDescription =>
      'Hogyan léphetnek kapcsolatba a fejlesztők ezzel a szerverrel a GitHubon azokban a munkaterületekben, amelyek ezt a szervert követik. A saját alkalmazásokat használó munkaterületnek saját botja van a Munkaterület → Integrációk alatt. Webhook vagy nyilvános URL nélkül is működik, a szerver lekérdez.';

  @override
  String get providerAppBotLogin => 'Bot bejelentkezési név';

  @override
  String get providerAppBotLoginEmpty =>
      'Tesztelje a kapcsolatot a bot bejelentkezési nevének feloldásához.';

  @override
  String get providerAppAskOnGitHub => 'Kérés a GitHubon';

  @override
  String get providerAppAskOnGitHubHint =>
      'Említse a fenti bot bejelentkezési nevet egy pull request megjegyzésben — a [bot] utótag opcionális — átnézés vagy kérdés kéréséhez, válaszoljon az átnézési szálaiban, vagy adja hozzá az `ai-review` címkét átnézés kéréséhez.';

  @override
  String get providerAppsGroupSignIn => 'Emberek bejelentkeztetése';

  @override
  String get providerAppsGroupSignInDescription =>
      'Lehetővé teszi, hogy minden tag a saját fiókját csatlakoztassa, és saját hitelesítő adatot kapjon.';

  @override
  String get providerAppCapActsAsServer => 'Szerverként viselkedik';

  @override
  String get providerAppCapSignsIn => 'Bejelentkezteti az embereket';

  @override
  String get portLabel => 'Port';

  @override
  String get mcpBridgedToolsLabel => 'Eszközök';

  @override
  String get guardrailFamilyFiles => 'Fájlok';

  @override
  String get guardrailFamilyGit => 'Git és pull requestek';

  @override
  String get guardrailFamilyMachine => 'Gép és hálózat';

  @override
  String get guardrailFamilyControl => 'Titkok és munkaterület';

  @override
  String get guardrailScopeFieldLabel => 'Szabályok szerkesztése ehhez';

  @override
  String get guardrailScopeFieldDescription =>
      'A szűkebb hatókör nyer a szélesebbel szemben. Az itt beállított szabályok az örököltekre rakódnak.';

  @override
  String get guardrailClearAllHere => 'Mind törlése';

  @override
  String get guardrailFamilyCommands => 'Parancsok';

  @override
  String get guardrailStandingApproval => 'Időkorlátos jóváhagyás';

  @override
  String guardrailEntryAllow(String what) {
    return 'Engedélyezve: $what';
  }

  @override
  String guardrailEntryPrompt(String what) {
    return 'Előbb kérdezzen: $what';
  }

  @override
  String guardrailEntryDeny(String what) {
    return 'Tiltva: $what';
  }

  @override
  String guardrailCoversBranches(String patterns) {
    return 'ágak $patterns';
  }

  @override
  String guardrailCoversPaths(String patterns) {
    return 'útvonalak $patterns';
  }

  @override
  String guardrailCoversHosts(String patterns) {
    return 'hosztok $patterns';
  }

  @override
  String guardrailCoversCommands(String patterns) {
    return 'parancsok $patterns';
  }

  @override
  String guardrailCoversTools(String names) {
    return 'eszközök $names';
  }

  @override
  String guardrailCoversCommandPrefix(String prefix) {
    return 'parancsok, amelyek ezzel kezdődnek: $prefix';
  }

  @override
  String guardrailCoversMaxCount(String count) {
    return 'legfeljebb $count egyszerre';
  }

  @override
  String guardrailCoversMaxCents(String amount) {
    return 'legfeljebb $amount cent';
  }

  @override
  String get guardrailCoversEverything => 'az ilyen típusú összes művelet';

  @override
  String guardrailEntryGivenBy(String name) {
    return 'adta: $name';
  }

  @override
  String guardrailEntryEnds(String time) {
    return 'lejár: $time';
  }

  @override
  String get guardrailEntryNoEnd => 'visszavonásig';

  @override
  String guardrailRevokeEntry(String entry) {
    return 'Visszavonás: $entry';
  }

  @override
  String get guardrailRevokeFailed =>
      'Nem sikerült visszavonni. Próbálja újra.';

  @override
  String get guardrailEntryInactive =>
      'nincs hatálya, amíg Tiltás van beállítva';

  @override
  String guardrailClassPartlyAllowed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Engedélyezve az alábbi $count esetben',
      one: 'Engedélyezve az alábbi 1 esetben',
    );
    return '$_temp0';
  }

  @override
  String guardrailStandingFromWorkspace(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count időkorlátos jóváhagyás a teljes munkaterületre itt is érvényes.',
      one: '1 időkorlátos jóváhagyás a teljes munkaterületre itt is érvényes.',
    );
    return '$_temp0';
  }

  @override
  String guardrailStandingInNarrowerScopes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count időkorlátos jóváhagyás egyetlen térhez vagy ügynökhöz van beállítva. A megtekintésükhöz válassza a fenti Tér vagy Ügynök lehetőséget.',
      one:
          '1 időkorlátos jóváhagyás egyetlen térhez vagy ügynökhöz van beállítva. A megtekintéséhez válassza a fenti Tér vagy Ügynök lehetőséget.',
    );
    return '$_temp0';
  }

  @override
  String get sandboxingCardLabel => 'Homokozó';

  @override
  String get sandboxingCardDescription =>
      'Az ügynökmunka el van-e szigetelve ettől a hoszttól, és mit érhet el még egy elszigetelt ügynök.';

  @override
  String get sandboxBackendNoneActive => 'Hoszt, nincs elszigetelés';

  @override
  String get sandboxSummaryHost => 'Hoszt';

  @override
  String get sandboxGroupIsolation => 'Elszigetelés';

  @override
  String get sandboxGroupIsolationDescription =>
      'Hol történnek ténylegesen az ügynök folyamatai és fájlírásai.';

  @override
  String get sandboxGroupAgentActions => 'Mit tehetnek az ügynökök';

  @override
  String get sandboxGroupAgentActionsDescription =>
      'Az ügynökjogosultságokban állítható be, hogy a küldés távoli tárolóra, a pull request megnyitása és a hálózati hozzáférés engedélyezett, rákérdezést igényel vagy tiltott.';

  @override
  String get sandboxBackendFieldDescription =>
      'Az Auto a legerősebbet választja, amit ez a hoszt támogat. Rögzítsen egyet, hogy ne változzon a háta mögött.';

  @override
  String get sandboxSummaryInForce => 'Érvényben';

  @override
  String get rigsInstallHintLabel => 'Hogyan telepítse';

  @override
  String get rigsStarting => 'Indítás';

  @override
  String get rigsResidentMemory => 'Rezidens memória';

  @override
  String get notInstalledLabel => 'Nincs telepítve';

  @override
  String ssoOtherKindUnsaved(String method) {
    return 'A(z) $method mentetlen módosításokat tartalmaz';
  }

  @override
  String get collapseComment => 'Megjegyzés összecsukása';

  @override
  String get expandComment => 'Megjegyzés kinyitása';

  @override
  String get suggestedChange => 'Javasolt módosítás';

  @override
  String get emptyComment => 'Üres megjegyzés';

  @override
  String repliesCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# válasz',
      one: '# válasz',
    );
    return '$_temp0';
  }

  @override
  String diffFileUnresolvedConversations(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count megoldatlan beszélgetés',
      one: '1 megoldatlan beszélgetés',
    );
    return '$_temp0';
  }

  @override
  String get pendingReview => 'Függő átnézés';

  @override
  String failedToResolveConversation(String error) {
    return 'Nem sikerült frissíteni a beszélgetést: $error';
  }

  @override
  String get addSingleComment => 'Egyetlen megjegyzés hozzáadása';

  @override
  String get addToReview => 'Hozzáadás az átnézéshez';

  @override
  String get startAReview => 'Átnézés indítása';

  @override
  String get commentModeAgent => 'Ügynök';

  @override
  String get commentModeComment => 'Megjegyzés';

  @override
  String get commentModeReview => 'Átnézés';

  @override
  String get commentDestination => 'A megjegyzés célja';

  @override
  String get commentHintAgent => 'Küldés az ügynöknek…';

  @override
  String get commentHintReview => 'Hozzáadás az átnézéshez…';

  @override
  String get reviewNeedsABody =>
      'Először írjon összefoglalót, vagy soroljon fel egy sorközi megjegyzést';

  @override
  String get reviewSubmitted => 'Átnézés elküldve';

  @override
  String get finishYourReview => 'Átnézés befejezése';

  @override
  String get commentVerdict => 'Megjegyzés';

  @override
  String pendingCommentsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# függő megjegyzés',
      one: '# függő megjegyzés',
    );
    return '$_temp0';
  }

  @override
  String andNMore(int count) {
    return 'és $count további';
  }

  @override
  String get queuedCommentHint =>
      'Ez a megjegyzés akkor megy ki, amikor elküldi az átnézését.';

  @override
  String commentOnLinesRange(int start, int end) {
    return '$start–$end. sor';
  }

  @override
  String get claudeAccountsTitle => 'Claude Code fiókok';

  @override
  String get claudeAccountsDescription =>
      'Minden fiók külön Claude Code bejelentkezés. A futtatások a lent csatolt fiókokat használják, ebben a sorrendben.';

  @override
  String get claudeAccountsEmpty => 'Még nincsenek fiókok';

  @override
  String get claudeAccountAdd => 'Fiók hozzáadása';

  @override
  String get claudeAccountSignIn => 'Bejelentkezés';

  @override
  String get claudeAccountSignInAgain => 'Bejelentkezés újra';

  @override
  String get claudeAccountSignInHint =>
      'Futtassa ezt egy terminálban a szerveren. Böngészőt nyit a bejelentkezés befejezéséhez, és a hitelesítő adatot ebbe a fiók könyvtárába írja.';

  @override
  String get claudeAccountSignedOut => 'Kijelentkezve';

  @override
  String get claudeAccountExpired => 'A bejelentkezés lejárt';

  @override
  String claudeAccountExpiredDetail(String when) {
    return 'A bejelentkezés $when időpontban járt le. Jelentkezzen be újra a fiók használatához.';
  }

  @override
  String get claudeAccountMakeDefault => 'Alapértelmezetté tétel';

  @override
  String get claudeAccountDefault => 'Alapértelmezett';

  @override
  String claudeAccountRemoveConfirm(String label) {
    return 'Eltávolítja: $label?';
  }

  @override
  String get claudeAccountRemoveDetail =>
      'Ez kijelentkezteti a fiókot, és törli a könyvtárát a szerveren. Magát a bejelentkezést nem érinti.';

  @override
  String claudeAccountStatusUnknown(String error) {
    return 'Nem sikerült ellenőrizni ezt a fiókot: $error';
  }

  @override
  String claudeAccountUsedPercent(String percent) {
    return '$percent% felhasználva';
  }

  @override
  String get accountPoolStrategy => 'Forgatás';

  @override
  String get accountPoolPinned => 'Rögzített';

  @override
  String get accountPoolRoundRobin => 'Körbenforgó';

  @override
  String get accountPoolSerial => 'Egyszerre egy';

  @override
  String get accountPoolPinnedHint =>
      'Mindig az első fiókon kezd. A többiek tartalékként maradnak, ha az sikertelen.';

  @override
  String get accountPoolRoundRobinHint =>
      'A futtatásokat szétosztja a fiókok között, minden kiosztáskor a következőre lépve.';

  @override
  String get accountPoolSerialHint =>
      'Merítse ki az első fiókot, mielőtt a következőhöz nyúlna.';

  @override
  String get accountPoolMoveUp => 'Mozgatás fel';

  @override
  String get accountPoolMoveDown => 'Mozgatás le';

  @override
  String get accountPoolUsingAll =>
      'Még semmi sincs csatolva — minden fiók használatban van, ebben a sorrendben.';

  @override
  String accountPoolCoolingOff(String when) {
    return 'kvótán kívül eddig: $when';
  }

  @override
  String get accountPoolSignedOut => 'kijelentkezve';

  @override
  String get accountPoolExpired => 'a bejelentkezés lejárt';

  @override
  String accountPoolLoadFailed(String error) {
    return 'Nem sikerült betölteni a forgatást: $error';
  }

  @override
  String get providerSignedInAccount => 'bejelentkezett fiók';

  @override
  String failedToPostReply(String error) {
    return 'Nem sikerült elküldeni a választ: $error';
  }

  @override
  String failedToPostComment(String error) {
    return 'Nem sikerült elküldeni a megjegyzést: $error';
  }

  @override
  String commentOnLine(int line) {
    return '$line. sor';
  }

  @override
  String get viewInDiff => 'Megtekintés a diffben';

  @override
  String get subscriptionUsagePreviousAccount => 'Előző fiók';

  @override
  String get subscriptionUsageNextAccount => 'Következő fiók';

  @override
  String inReplyTo(String path) {
    return 'Válasz erre: $path';
  }

  @override
  String get subscriptionUsageNoneReported =>
      'Ehhez a fiókhoz nincs jelentett használat.';

  @override
  String get subscriptionUsageCredits => 'Kreditek';

  @override
  String get subscriptionUsageBalance => 'Egyenleg';

  @override
  String subscriptionUsageBalanceLeft(String amount) {
    return '$amount maradt';
  }

  @override
  String get reviewHubStaticRule => 'Statikus szabály';

  @override
  String get reviewHubStarted => 'Átnézés elindítva';

  @override
  String reviewHubStaticRuleTooltip(String rule) {
    return 'Determinisztikus szabály ($rule) találta egy ezen a pull requesten hozzáadott soron — nem átnéző ügynök.';
  }

  @override
  String get prReviewArtifactTab => 'PR-átnézés';

  @override
  String get prReviewRunning => 'A pull request átnézése…';

  @override
  String get prReviewStarting => 'Átnézés indítása…';

  @override
  String get prReviewStartingBody =>
      'A pull request worktree-jének előkészítése. Az átnézők azonnal indulnak, amint kész.';

  @override
  String get prReviewFailed => 'Az átnézés sikertelen.';

  @override
  String get prReviewRerunning => 'Újraátnézés…';

  @override
  String get prReviewNoOpenFindings => 'Nincsenek nyitott megállapítások';

  @override
  String prReviewOpenFindings(int count) {
    return '$count nyitott megállapítás';
  }

  @override
  String subscriptionUsageSpend(String used, String limit) {
    return '$used / $limit';
  }

  @override
  String reviewCommentsPosted(int posted, int skipped, int failed) {
    return '$posted megjegyzés közzétéve botként. $skipped kihagyva (nincs fájlhorgony), $failed sikertelen.';
  }

  @override
  String reviewFindingsOutOfDiff(int count, String files) {
    return '$count megállapítás olyan kódra céloz, amelyet ez a pull request nem módosít ($files). A GitHub csak a diff sorközi megjegyzéseit fogadja el.';
  }

  @override
  String get reviewNoFindingsTitle => 'Még nincsenek átnézési megállapítások';

  @override
  String get reviewNoFindingsHint =>
      'A megállapítások itt jelennek meg, ahogy az ügynökök közzéteszik őket.';

  @override
  String reviewShowDismissed(int count) {
    return '$count elvetett megjelenítése';
  }

  @override
  String reviewHideDismissed(int count) {
    return '$count elvetett elrejtése';
  }

  @override
  String reviewDisagreementsDetected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# átnézői egyet nem értés észlelve',
      one: '# átnézői egyet nem értés észlelve',
    );
    return '$_temp0';
  }

  @override
  String get reviewFilterKind => 'Fajta';

  @override
  String get reviewFilterStatus => 'Állapot';

  @override
  String get reviewKindBug => 'Hiba';

  @override
  String get reviewKindSuggestion => 'Javaslat';

  @override
  String get reviewKindRecommendation => 'Ajánlás';

  @override
  String get reviewKindQuestion => 'Kérdés';

  @override
  String get reviewKindTicket => 'Jegy';

  @override
  String get spaceAllPrsMerged =>
      'A tér összes pull requestje egyesítve lett. Archiválja a teret?';

  @override
  String get spaceKeepAfterMerge => 'Nem, maradjon meg ez a tér';

  @override
  String get spaceKeepAfterMergeHint =>
      'Ennél a térnél többé nem tesszük fel ezt a kérdést.';

  @override
  String get archiveSpace => 'Tér archiválása';

  @override
  String get archivedSpaces => 'Archivált terek';

  @override
  String get archivedSpacesEmpty => 'Nincsenek archivált terek';

  @override
  String get restoreSpace => 'Visszaállítás';

  @override
  String get archivedConversations => 'Archivált beszélgetések';

  @override
  String get archivedConversationsEmpty => 'Nincsenek archivált beszélgetések';

  @override
  String get restoreConversation => 'Visszaállítás';

  @override
  String archivedWhen(String time) {
    return 'Archiválva $time';
  }

  @override
  String get deleteSpacePermanently => 'Végleges törlés';

  @override
  String get renameSpace => 'Tér átnevezése';

  @override
  String get renameConversation => 'Beszélgetés átnevezése';

  @override
  String get spaceActions => 'Térműveletek';

  @override
  String get editSpaceRepos => 'Tárolók szerkesztése';

  @override
  String get editSpaceReposTitle => 'Tér tárolói';

  @override
  String get editSpaceReposWarning =>
      'Egy tároló hozzáadása checkoutolja ebbe a térbe; egy eltávolítása törli a mappáját.';

  @override
  String get newSkill => 'Új készség';

  @override
  String get newItemAction => 'Új';

  @override
  String get zoomIn => 'Nagyítás';

  @override
  String get zoomOut => 'Kicsinyítés';

  @override
  String get resetZoom => 'Nagyítás visszaállítása';

  @override
  String get imageHostedOnGitHub => 'Kép a GitHubon hosztolva';

  @override
  String get imageOpenExternally => 'Kép · megnyitás külsőleg';

  @override
  String get memoryScopeAll => 'Minden hatókör';

  @override
  String get memoryScopeWorkspace => 'Munkaterület-szintű';

  @override
  String get memoryScopeFilterLabel => 'Szűrés hatókör szerint';

  @override
  String memoryScopeRepoTooltip(String repo) {
    return 'A(z) $repo tárolóra korlátozva';
  }

  @override
  String get toolScreenshot => 'Képernyőkép az ügynöktől';

  @override
  String get toolImageUnavailable => 'A kép nem elérhető';

  @override
  String toolImagesUnavailable(int count) {
    return '$count kép nem elérhető';
  }

  @override
  String get shakeUnavailable => 'A rázás nem érhető el ezen a szerveren';

  @override
  String get shakeNothing =>
      'Nincs mit kirázni — a közelmúltbeli körök védettek';

  @override
  String shakeDone(int tokens) {
    return 'Kb. $tokens token felszabadítva';
  }

  @override
  String get compactionDivider => 'Tömörítve';

  @override
  String compactionDividerCount(int count) {
    return 'Tömörítve · $count üzenet összehajtva';
  }

  @override
  String get composerDropToAttach => 'Ejtsen a csatoláshoz';

  @override
  String get composerAttachmentUploading => 'Feltöltés…';

  @override
  String get composerAttachmentReady => 'Kész';

  @override
  String get composerAttachmentUploadFailed => 'A feltöltés sikertelen';

  @override
  String composerAttachmentTooLarge(String limit) {
    return 'A fájl meghaladja a $limit-os korlátot';
  }

  @override
  String get composerAttachmentUnreadable => 'Ez a fájl nem olvasható';

  @override
  String get composerAttachmentWaitForUploads =>
      'Várja meg, amíg a mellékletek feltöltődnek';

  @override
  String get composerAttachmentResolveFailures =>
      'Küldés előtt próbálja újra feltölteni vagy távolítsa el a sikertelen mellékleteket';

  @override
  String get attachmentUnavailable => 'A melléklet nem elérhető';

  @override
  String get attachmentUnavailableDetail =>
      'Ez a melléklet már nincs a memóriában. Csatolja újra az előnézethez.';

  @override
  String get attachmentPreviewFailed => 'Nem sikerült megnyitni ezt a fájlt';

  @override
  String get attachmentPreviewUnsupported =>
      'Nincs előnézet ehhez a fájltípushoz';

  @override
  String get attachmentTooLargeToPreview => 'Túl nagy az előnézethez';

  @override
  String get attachmentOpenExternally =>
      'Megnyitás az alapértelmezett alkalmazásban';

  @override
  String get asideEmpty => 'Még nincs miből dolgozni';

  @override
  String get asideFailed => 'Nem sikerült választ kapni';

  @override
  String get handoffTitle => 'Átadás';

  @override
  String get asideTitle => 'Mellékkérdés';

  @override
  String get attachFilesOrDrop => 'Fájlok csatolása — vagy ejtse ide őket';

  @override
  String composerExpand(String shortcut) {
    return 'Szerkesztő kibontása ($shortcut)';
  }

  @override
  String composerCollapse(String shortcut) {
    return 'Szerkesztő összecsukása ($shortcut)';
  }

  @override
  String get guidedGoalTitle => 'A célkitűzés élesítése';

  @override
  String get guidedGoalIntro =>
      'Egy felügyelet nélkül dolgozó ügynöknek pontosan tudnia kell, mikor van kész. Előbb néhány kérdés.';

  @override
  String get guidedGoalAnswerHint => 'Az Ön válasza';

  @override
  String get guidedGoalNext => 'Következő';

  @override
  String get guidedGoalStart => 'Cél indítása';

  @override
  String get guidedGoalSkip => 'Kihagyás és futtatás ahogy írva van';

  @override
  String guidedGoalStillMissing(String items) {
    return 'Még nincs megadva: $items';
  }

  @override
  String get conversationTreeTitle => 'Beszélgetésfa';

  @override
  String conversationTreeBranches(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# ág',
      one: '# ág',
    );
    return '$_temp0';
  }

  @override
  String get conversationTreeSwitch => 'Folytatás innen';

  @override
  String get conversationTreeFork => 'Elágazás új beszélgetésbe';

  @override
  String get conversationTreeCurrent => 'Ezen az ágon';

  @override
  String get conversationTreeEmpty => 'Még nincs itt semmi';

  @override
  String get conversationTreeForked => 'Elágaztatva egy új beszélgetésbe';

  @override
  String get conversationTreeSwitched =>
      'Mostantól attól az üzenettől folytatódik';

  @override
  String exportSaved(String path) {
    return 'Mentve ide: $path';
  }

  @override
  String get exportFailed => 'Nem sikerült megírni az exportot';

  @override
  String get dumpCopied => 'Átirat a vágólapra másolva';

  @override
  String get messageQueueHint =>
      'Folytassa a gépelést a további módosítások várólistára tételéhez';

  @override
  String get steerNow => 'Irányítás';

  @override
  String get steerForce => 'Leállítás és küldés';

  @override
  String get steeringQueueLabel => 'Várólistás irányítóüzenetek';

  @override
  String get steeringDeliverUnavailable =>
      'Jelenleg egyetlen futó ügynök sem tudja átvenni — várólistán marad.';

  @override
  String get reorderSteeringCard => 'Várólistás üzenet átrendezése';

  @override
  String get editSteeringCard => 'Várólistás üzenet szerkesztése';

  @override
  String get deleteSteeringCard => 'Várólistás üzenet törlése';

  @override
  String get steeringBadge => 'Irányítva';

  @override
  String get settingsSandboxLabel => 'Homokozó';

  @override
  String get sandboxExecGrantsTitle => 'Végrehajtható engedélyek';

  @override
  String get sandboxExecGrantsSubtitle =>
      'Programok, amelyeket az ügynökök a tárolói munkapéldányából futtathatnak. Minden bejegyzést Ön hagyott jóvá, amikor a homokozó kérdezett.';

  @override
  String get sandboxExecGrantsEmpty =>
      'Még nincsenek rögzített döntések. Akkor kérdezünk, amikor egy ügynök először akar programot futtatni a munkapéldányából.';

  @override
  String get sandboxExecGrantRevoke => 'Visszavonás';

  @override
  String get sandboxExecGrantAllowed => 'Engedélyezve';

  @override
  String get sandboxExecGrantBlocked => 'Blokkolva';

  @override
  String get sandboxExecGrantRevokeConfirmTitle => 'Visszavonja ezt a döntést?';

  @override
  String get sandboxExecGrantRevokeConfirmBody =>
      'Újra kérdezünk, amikor egy ügynök következő alkalommal programot akar futtatni ebből a példányból.';

  @override
  String get sandboxExecGrantsSearchHint => 'Útvonalak keresése';

  @override
  String get sandboxExecGrantsNoMatch =>
      'Nincs a keresésnek megfelelő engedély';

  @override
  String get demoBadgeLabel => 'Demo';

  @override
  String get demoFilePickerTitle => 'Demofájlok';

  @override
  String get demoFilePickerBody =>
      'A demo hamisítja a feltöltéseket: válasszon ezek közül, és csatolódik az üzenetéhez anélkül, hogy lemezt érintene.';

  @override
  String get demoFilePickerAttach => 'Csatolás';

  @override
  String get demoReadOnlySave => 'Csak olvasható a demóban';

  @override
  String get demoBadgeTooltip =>
      'Demót fedez fel. Az adatok kitaláltak, az ügynökök pedig szkripteltek.';

  @override
  String get demoFirstRunTitle => 'Élő demóban van';

  @override
  String demoFirstRunBody(int minutes) {
    return 'Ez a valódi alkalmazás, valódi kódon — csak az adatok kitaláltak. Az ügynökök valódi futtatásokat streamelnek egy szkriptből, így semmi nem ér el modellt, és semmi nem fut gépen. A munkaterülete csak az Öné, és $minutes perc után eltűnik.';
  }

  @override
  String get demoFirstRunDismiss => 'Értem';

  @override
  String get demoTourTitle => 'Hol nézzen először';

  @override
  String get demoTourSubtitle =>
      'Négy hely, amely megmutatja, mit csinál az alkalmazás valójában.';

  @override
  String get demoTourSkip => 'Kihagyás';

  @override
  String get demoTourStarRepo => 'Csillagozás a GitHubon';

  @override
  String get demoTourOpen => 'Megnyitás';

  @override
  String get demoTourSpacesTitle => 'Beszéljen egy ügynökkel';

  @override
  String get demoTourSpacesBody =>
      'Küldjön üzenetet egy térben, és nézze, ahogy a futtatás beáramlik — gondolkodás, eszközhívások és költség, pontosan ahogy egy valódi futtatás jelenik meg.';

  @override
  String get demoTourReviewTitle => 'Nézzen át egy pull requestet';

  @override
  String get demoTourReviewBody =>
      'Nyissa meg a #412-t. Hagyjon sorközi megjegyzést, vagy küldjön átnézést; a szavai a szálban landolnak, és ott maradnak.';

  @override
  String get demoTourTicketsTitle => 'Kövesse a munkát';

  @override
  String get demoTourTicketsBody =>
      'A jegyek, teendők és tervek ugyanazokhoz a beszélgetésekhez kapcsolódnak, amelyeket az ügynökök folytatnak.';

  @override
  String get demoTourInboxTitle => 'Lássa a teljes működést';

  @override
  String get demoTourInboxBody =>
      'Minden riasztás minden pillérből egy beérkezettbe kerül — átnézések, jegyek, futtatások és megbeszélések.';

  @override
  String get demoUnavailableTitle => 'Nem érhető el a demóban';

  @override
  String get demoUnavailableTerminal =>
      'A terminál valódi shellt futtat a szervergépen. A demónak egyáltalán nincs végrehajtási felülete — ez teszi biztonságossá a nyilvános megnyitást.';

  @override
  String get demoUnavailableRig =>
      'Az elszigetelt környezet egy eldobható virtuális gép, amelyet egy ügynök irányít. A demo egyet sem indít: egy nyilvános végpont, amely VM-et indíthat, nem demo.';

  @override
  String get demoUnavailableEditor =>
      'A böngészőbeli szerkesztő egy code-server folyamatot futtat egy valódi checkout ellen. A demónak egyik sincs.';

  @override
  String get demoUnavailableFeeds =>
      'A demo valódi hírfolyamokat olvas, de a feliratkozási listája rögzített. Hozzáadás vagy eltávolítás itt le van tiltva.';

  @override
  String get demoUnavailableForge =>
      'A demo nem tart hitelesítő adatokat, és soha nem lép kapcsolatba a GitHubbal, GitLabbal vagy Linearrel. A pull requestjei fixture-ök, a megjegyzései pedig helyben tárolódnak.';

  @override
  String get demoUnavailableModels =>
      'A demo nem hív modellt. Az ügynökfuttatások szkriptelt lejátszás, ezért semmibe sem kerülnek, és nem érnek el szolgáltatót.';

  @override
  String get demoUnavailableMcp =>
      'Az MCP-eszközfelület nincs felcsatolva a demón, így külső kliens nem csatlakozhat hozzá.';

  @override
  String get demoUnavailableRepos =>
      'A demo nem checkoutol kódot, és nem futtat git-et. A látható tároló a pull requestek mögötti fixture.';

  @override
  String get demoUnavailableSkills =>
      'Egy készség telepítése kódot tölt le és vizsgál. A demo semmit sem tölt le.';

  @override
  String get demoUnavailableSso =>
      'Az egyszeri bejelentkezés szerverbeállítás. A demo ideiglenes vendégként jelentkezteti be.';

  @override
  String get demoUnavailableAudio =>
      'A felvételhez és a diktáláshoz hangrögzítés és beszédmodell kell a hoszton. A demo egyiket sem szállítja, így a megbeszélései lejátszás nélküli átiratok.';

  @override
  String get demoUnavailableServerAdmin =>
      'Ez szerveradminisztráció. A demo minden látogatónak saját eldobható munkaterületet ad, és semmit azon túl.';

  @override
  String get demoUnavailablePipelines =>
      'A folyamatok itt nem futhatnak. Egy látogató, aki bash lépést írhat és elindíthatja — kézzel vagy eseményindítóval — kódot futtat ezen a gazdagépen.';

  @override
  String get settingsBackupRestore => 'Biztonsági mentés és visszaállítás';

  @override
  String get settingsBackupRestoreDescription =>
      'A szerver minden adatbázisának pillanatképei, plusz egyetlen munkaterület exportálása, importálása és törlése.';

  @override
  String get backupSnapshotsLabel => 'Telepítési pillanatképek';

  @override
  String get backupSnapshotsExplainer =>
      'Egy pillanatkép minden adatbázist egy időbélyeges mappába másol a szervergépen. Egy teljes telepítés visszaállítása azt a mappát jelenti vissza, a szerver leállításával; egyetlen munkaterület innen is visszaállítható.';

  @override
  String get backupNowAction => 'Biztonsági mentés most';

  @override
  String backupSnapshotWritten(String path) {
    return 'Pillanatkép ide írva: $path';
  }

  @override
  String get backupNoSnapshots =>
      'Még nincsenek telepítési pillanatképek. Készítsen egyet most, vagy használjon ütemezett pipeline-t a munkaterület mentéséhez.';

  @override
  String get backupSnapshotComplete => 'Teljes';

  @override
  String get backupDeleteSnapshotLabel => 'Pillanatkép törlése';

  @override
  String get backupDeleteSnapshotDescription =>
      'Végleg eltávolítja ezt a pillanatképet a szerverről. Előbb töltse le, ha meg szeretné tartani.';

  @override
  String get backupDeleteSnapshotAction => 'Pillanatkép törlése';

  @override
  String get backupDeleteSnapshotTitle => 'Törli ezt a pillanatképet?';

  @override
  String backupDeleteSnapshotBody(String name) {
    return 'Törli a(z) $name pillanatképet a szerverről? Az összes benne lévő adatbázis elveszik. Ez nem vonható vissza.';
  }

  @override
  String backupDeleteSnapshotDone(String name) {
    return 'A(z) $name pillanatkép törölve.';
  }

  @override
  String backupSnapshotWorkspaces(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# munkaterület',
      one: '# munkaterület',
      zero: 'Nincsenek munkaterületek',
    );
    return '$_temp0';
  }

  @override
  String backupSnapshotSkipped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# munkaterület nem került rögzítésre',
      one: '# munkaterület nem került rögzítésre',
    );
    return '$_temp0';
  }

  @override
  String get backupServerPathLabel => 'Útvonal a szerveren';

  @override
  String get backupScheduledLabel => 'Ütemezett mentések';

  @override
  String get backupScheduledExplainer =>
      'Az egyes munkaterületek mentési pipeline-ja által tárolt másolatok. Az ütemezést és a megőrzést a pipeline-ben állíthatja be.';

  @override
  String get backupScheduledNone => 'Még nincs mentés';

  @override
  String backupScheduledCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mentés',
      one: '1 mentés',
    );
    return '$_temp0';
  }

  @override
  String backupScheduledLast(String time) {
    return 'Utolsó mentés: $time';
  }

  @override
  String get backupListForbidden =>
      'A munkaterület mentéseinek megtekintéséhez rendszergazdai szerepkör szükséges.';

  @override
  String get backupScheduledDeleteTitle => 'Törli ezt a mentést?';

  @override
  String backupScheduledDeleteBody(String date, String name) {
    return 'Törli a(z) $name $date dátumú mentését a szerverről? Ez nem vonható vissza.';
  }

  @override
  String get backupScheduledDeleteDone => 'Mentés törölve.';

  @override
  String get backupScheduledWorkspaceDeleted => 'Munkaterület törölve';

  @override
  String get backupRestoreAction => 'Visszaállítás';

  @override
  String get backupRestoreTitle => 'Munkaterület visszaállítása';

  @override
  String backupRestoreBody(String name) {
    return 'Ez mindent lecserél a(z) $name munkaterületben a pillanatképben tartott másolatra. Ami a munkaterület a pillanatkép óta csinált, elveszik, és nem vonható vissza.';
  }

  @override
  String backupRestoreDone(String name) {
    return 'A(z) $name visszaállítva a pillanatképből.';
  }

  @override
  String get backupWorkspaceUnknown => 'Már nincs ezen a szerveren';

  @override
  String get backupWorkspaceDataLabel => 'Munkaterület adatai';

  @override
  String get backupWorkspaceDataExplainer =>
      'Egy munkaterület egy adatbázisfájl, így az exportálása azt a fájlt másolja, nem táblánként dumpol. Az importálás mindent lecserél a cél-munkaterületben a megnevezett fájllal.';

  @override
  String get backupExportAction => 'Exportálás';

  @override
  String backupExportDone(String path) {
    return 'Exportálva ide: $path';
  }

  @override
  String get backupExportedFileLabel => 'Exportált fájl a szerveren';

  @override
  String get backupImportAction => 'Importálás';

  @override
  String backupImportTitle(String name) {
    return 'Importálás ide: $name';
  }

  @override
  String backupImportBody(String name) {
    return 'Ez mindent lecserél a(z) $name munkaterületben a fájl tartalmával. Ami a munkaterület most tart, elveszik, és nem vonható vissza.';
  }

  @override
  String get backupImportSourceLabel => 'Munkaterület-adatbázisfájl';

  @override
  String get backupImportSourceDescription =>
      'Egy .db fájl, amelyet a szerver olvashat. Az útvonalak a szervergépen oldódnak fel, nem ezen az eszközön.';

  @override
  String backupImportDone(String name) {
    return 'Importálva ide: $name.';
  }

  @override
  String backupDeleteBody(String name) {
    return 'A(z) $name eltűnik minden listából és keresésből. Az adatbázisfájlja a lemezen marad, a biztonsági mentések továbbra is tartalmazzák, és semmi sem foglalja vissza automatikusan a helyet.';
  }

  @override
  String get backupExportDescription =>
      'Írjon másolatot a szerverre, vagy töltsön le egyet erre az eszközre.';

  @override
  String get backupExportOnServerAction => 'Mentés a szerverre';

  @override
  String get backupDownloadAction => 'Letöltés';

  @override
  String backupDownloadSaved(String path) {
    return 'Mentve ide: $path';
  }

  @override
  String get backupDownloadInBrowser => 'A böngészője letölti.';

  @override
  String get backupRestoreFromDeviceLabel => 'Visszaállítás erről az eszközről';

  @override
  String get backupRestoreFromDeviceDescription =>
      'Válasszon itt egy munkaterület-adatbázisfájlt, és a Control Center feltölti a szerverre. Ez az, amely akkor működik, ha a szerver nem ez a gép.';

  @override
  String get backupUploadAction => 'Fájl választása és feltöltése';

  @override
  String get backupTransferUnavailable =>
      'A fájlátvitel ehhez a kapcsolathoz még nincs beállítva. Csatlakozzon újra a szerverhez a biztonsági mentés letöltéséhez vagy feltöltéséhez.';

  @override
  String get backupTransferForbidden =>
      'A szerver elutasította. Munkaterület letöltéséhez a munkaterület adminja szerep kell. Visszaállításához a szerver tulajdonosa kell, akinek a munkaterület tulajdonosának is lennie kell. Egy teljes pillanatkép letöltéséhez a szerver tulajdonosa kell.';

  @override
  String get backupTransferUnsupported =>
      'Ennek a szervernek nincs biztonsági mentési felülete.';

  @override
  String get backupTransferTooLarge =>
      'A fájl nagyobb, mint amit a szerver elfogad.';

  @override
  String get credentialGateWaitingTitle => 'Hitelesítő adatra vár';

  @override
  String credentialGateHarnessTitle(String provider) {
    return 'A(z) $provider nem rendelkezik hitelesítő adattal';
  }

  @override
  String get credentialGateSignedOutTitle => 'A Claude Code ki van jelentkezve';

  @override
  String get credentialGateExpiredTitle =>
      'A Claude Code bejelentkezése lejárt';

  @override
  String get credentialGatePlanSpentTitle =>
      'A Claude Code csomagkorlátja elérve';

  @override
  String credentialGateWaitingAgent(String agent) {
    return '$agent a folytatásra vár.';
  }

  @override
  String get credentialGateWaitingRun => 'Egy futtatás a folytatásra vár.';

  @override
  String get credentialGateWatching =>
      'A javításra figyel — a futtatás magától folytatódik.';

  @override
  String credentialGateFreesUpAt(String time) {
    return 'Felszabadul $time';
  }

  @override
  String credentialGateGivesUpAt(String time) {
    return 'A futtatás feladja $time';
  }

  @override
  String get credentialGateCheckAgain => 'Ellenőrzés újra';

  @override
  String get credentialGateCancelRun => 'Futtatás megszakítása';

  @override
  String get credentialGateAccountsTried => 'Próbált fiókok';

  @override
  String get credentialGateClaudeSignInHint =>
      'Jelentkezzen be: Beállítások → Adapterek → Claude Code, vagy futtassa a bejelentkezési parancsot egy terminálban. A futtatás magától felveszi.';

  @override
  String get credentialGateOpenSettings => 'Beállítások megnyitása';

  @override
  String get credentialGateAccountsRemovedTitle =>
      'A hozzárendelt Claude Code-fiókokat eltávolították';

  @override
  String get credentialGateAccountsRemovedHint =>
      'Rendelj hozzá másik fiókot ennek az ügynöknek vagy a munkaterületnek a fiókbeállításaiban, vagy ürítsd ki a listát az alapértelmezett használatához. A futás magától folytatódik.';

  @override
  String get accountPoolAllRemoved =>
      'A lista összes fiókját eltávolították a szerverről. Rendelj hozzá egy másikat, vagy ürítsd ki a listát.';

  @override
  String get accountPoolClear => 'Lista ürítése';

  @override
  String get noModelsMatchSearch =>
      'Egyetlen modell sem felel meg a keresésnek';

  @override
  String profileTeamMembers(int count) {
    return 'Tagok: $count';
  }

  @override
  String noPrsByTeamInWorkspace(String team) {
    return 'Nincs pull request a(z) $team csapattól ebben a munkaterületen';
  }

  @override
  String get profilePrStateFilterLabel =>
      'Pull requestek szűrése állapot szerint';

  @override
  String get noProfilePrsMatchSearchHint =>
      'Próbáljon másik címet vagy pull request-számot';

  @override
  String get rigNetworkUnrestricted => 'Korlátozás nélküli hálózat';

  @override
  String get rigNetworkAllowAllHosts => 'Minden gazdagép engedélyezése';

  @override
  String get rigBrowserPermissionsTitle => 'Webhelyengedélyek';

  @override
  String get rigBrowserPermissionsTooltip => 'Webhelyengedélyek és hálózat';

  @override
  String get rigBrowserPermissionEmpty => 'Még egy webhely sem kért engedélyt';

  @override
  String rigBrowserPermissionPrompt(String origin, String permission) {
    return 'A(z) $origin a következőt szeretné használni: $permission';
  }

  @override
  String get rigBrowserPermissionBlock => 'Tiltás';

  @override
  String get rigBrowserPermissionCamera => 'Kamera';

  @override
  String get rigBrowserPermissionMicrophone => 'Mikrofon';

  @override
  String get rigBrowserPermissionNotifications => 'Értesítések';

  @override
  String get rigBrowserPermissionGeolocation => 'Helymeghatározás';

  @override
  String get rigBrowserPermissionPersistentStorage => 'Állandó tárhely';

  @override
  String get rigBrowserPermissionClipboard => 'Vágólap';

  @override
  String get rigBrowserPermissionDisplayCapture => 'Képernyőfelvétel';

  @override
  String get rigBrowserPermissionMidi => 'MIDI';

  @override
  String get rigNetworkBypassTitle =>
      'Engedélyezi az összes hálózati gazdagépet?';

  @override
  String get rigNetworkBypassBody =>
      'Ez újraindítja az elkülönített környezetet, és elveti a benne lévő, még nem véglegesített munkát. Ezután a vendégrendszer a bezárásáig bármely hálózati gazdagépet elérheti.';

  @override
  String get rigNetworkRestartUnrestricted => 'Újraindítás korlátozások nélkül';

  @override
  String get rigNetworkUnrestrictedBody =>
      'Ez az elkülönített környezet minden hálózati gazdagépet elérhet. Az alapértelmezett korlátozások visszaállításához zárja be, és nyisson egy újat.';

  @override
  String get rigNetworkAlreadyUnrestrictedBody =>
      'Ez az Android-emulátor már saját maga kezeli a hálózatát, ezért a Control Center nem tud gazdagépenkénti engedélyezési listát kikényszeríteni. Nincs szükség újraindításra.';

  @override
  String get rigClipboardPermissionHostToRigTitle =>
      'Beilleszti a vágólapot ebbe a környezetbe?';

  @override
  String get rigClipboardPermissionHostToRigBody =>
      'A Control Center beolvassa az eszköz vágólapját, és elküldi annak tartalmát a környezetnek. A vágólap tartalma jelszavakat vagy más titkokat tartalmazhat.';

  @override
  String get rigClipboardPermissionRigToHostTitle =>
      'Kimásolja a vágólapot ebből a környezetből?';

  @override
  String get rigClipboardPermissionRigToHostBody =>
      'A Control Center beolvassa a környezet vágólapját, és lecseréli az eszköz vágólapját annak tartalmára. A környezetből származó tartalmat kezelje nem megbízhatóként.';

  @override
  String get rigClipboardAllowTenMinutes => 'Engedélyezés 10 percig';

  @override
  String get rigClipboardAlwaysAllow => 'Mindig engedélyez';

  @override
  String get rigClipboardSettingsTitle => 'Vágólap-hozzáférés';

  @override
  String get rigClipboardSettingsHint =>
      'Válassza ki, mely vágólap-átvitelek futhatnak rákérdezés nélkül. Az ideiglenes engedélyek 10 perc után lejárnak.';

  @override
  String get rigClipboardAlwaysPasteTitle =>
      'Beillesztés mindig engedélyezése környezetekbe';

  @override
  String get rigClipboardAlwaysPasteDescription =>
      'Az eszköz vágólapjának elküldése bármely környezetbe rákérdezés nélkül.';

  @override
  String get rigClipboardAlwaysCopyTitle =>
      'Másolás mindig engedélyezése környezetekből';

  @override
  String get rigClipboardAlwaysCopyDescription =>
      'Vágólaptartalom elhelyezése bármely környezetből ezen az eszközön rákérdezés nélkül.';

  @override
  String get profileOverlayHint =>
      'Ezek a mezők te vagy ebben a munkaterületen. Az üresek öröklik a fiók nevét és e-mailjét. Munkaterület váltása ezt a réteget is váltja.';

  @override
  String get stackStartNextPart => 'Következő rész indítása';

  @override
  String get stackPartNameTitle => 'Rész neve';

  @override
  String get stackPartNameHint => 'pl. migráció';

  @override
  String get stackPublish => 'Verem közzététele';

  @override
  String get stackSwitchDirty =>
      'A részek váltása előtt véglegesítse vagy vesse el a változásokat';

  @override
  String get stackCutFailed => 'A következő részt nem sikerült elindítani';

  @override
  String get stackPublishFailed => 'A vermet nem sikerült közzétenni';

  @override
  String get stackPublished => 'A verem piszkozatként lett közzétéve';

  @override
  String get stackSection => 'Verem';

  @override
  String get mergeConflictsButton => 'Ütközések';

  @override
  String mergeConflictsFileCount(int count, String base) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fájl ütközik ezzel: $base',
      one: '1 fájl ütközik ezzel: $base',
    );
    return '$_temp0';
  }

  @override
  String get mergeConflictsLoading => 'Ütköző fájlok keresése…';

  @override
  String get mergeConflictsLoadFailed =>
      'Az ütköző fájlokat nem sikerült listázni';

  @override
  String get mergeConflictsNoneFound =>
      'Nem található ütköző fájl. Lehet, hogy a GitHub még frissíti ezt a pull requestet.';

  @override
  String get askAiToFixConflicts => 'Ütközések feloldása AI-jal';

  @override
  String get fixConflictsStarted =>
      'Egy ügynök feloldja az ütközéseket ennek a pull requestnek a csevegésében';

  @override
  String failedToStartConflictFix(String error) {
    return 'Az ütközésfeloldást nem sikerült elindítani: $error';
  }

  @override
  String get repoLinkRememberedTitle => 'Megjegyzett munkaterületek';

  @override
  String get repoLinkRememberedHint =>
      'Ha egy tároló több munkaterülethez is kapcsolódik, a rá mutató hivatkozás megnyitásakor a rendszer megkérdezi, melyik munkaterületet használja. Itt láthatók azok a választások, amelyeket megjegyeztetett.';

  @override
  String get repoLinkRememberedEmpty => 'Még nincs megjegyzett választás.';

  @override
  String get repoLinkForget => 'Elfelejtés';

  @override
  String get repoLinkWorkspaceUnavailable => 'A munkaterület már nem érhető el';

  @override
  String get repoLinkWorkspaceDialogTitle => 'Munkaterület kiválasztása';

  @override
  String repoLinkWorkspaceDialogBody(String repo) {
    return 'A(z) $repo több munkaterülethez is kapcsolódik. Melyikben nyíljon meg ez a hivatkozás?';
  }

  @override
  String get repoLinkWorkspaceRemember =>
      'Választásom megjegyzése ehhez a tárolóhoz';

  @override
  String get repoLinkWorkspaceOpen => 'Megnyitás';

  @override
  String get repoLinkUnlinkedTitle => 'Tároló hozzáadása egy munkaterülethez';

  @override
  String repoLinkUnlinkedBody(String repo) {
    return 'Egyik munkaterület sem kapcsolja még a(z) $repo tárolót. Adja hozzá valamelyikhez a hivatkozás megnyitásához.';
  }

  @override
  String repoLinkUnlinkedAddTo(String workspace) {
    return 'Hozzáadás ehhez: $workspace';
  }

  @override
  String get repoLinkUnlinkedAddToHint =>
      'Válassza ki a checkoutját a szerveren.';

  @override
  String get repoLinkUnlinkedCreate => 'Új munkaterület';

  @override
  String get repoLinkUnlinkedCreateHint =>
      'Nevezze el, majd válassza ki a checkoutot.';

  @override
  String repoLinkChooseCheckout(String repo) {
    return 'Válassza ki a(z) $repo checkoutját a szervert futtató gépen.';
  }

  @override
  String repoLinkCheckoutMismatch(String repo) {
    return 'A hozzáadott tárolók egyike sem a(z) $repo, ezért a hivatkozás nélküle nyílt meg.';
  }

  @override
  String get windowMinimize => 'Kis méret';

  @override
  String get windowMaximize => 'Teljes méret';

  @override
  String get windowRestore => 'Előző méret';

  @override
  String nativeSandboxUnsupported(String platform) {
    return 'A natív homokozó még nem támogatott $platform rendszeren.';
  }

  @override
  String get continueWithoutSandbox => 'Folytatás homokozó nélkül';

  @override
  String get sandboxCheckAgain => 'Újraellenőrzés';

  @override
  String get ideQuickOpen => 'Ugrás fájlra';

  @override
  String get ideQuickOpenHint => 'Fájlok keresése név szerint';

  @override
  String get ideQuickOpenRecentlyOpened => 'Nemrég megnyitott';

  @override
  String get ideQuickOpenOpenToSide => 'Megnyitás oldalt';

  @override
  String get ideQuickOpenRemoveRecent =>
      'Eltávolítás a nemrég megnyitottak közül';

  @override
  String get ideQuickOpenNoRecent => 'Nincsenek nemrég megnyitott fájlok';

  @override
  String get diffMarkFileViewed => 'Megjelölés megtekintettként';

  @override
  String get diffMarkFileNotViewed => 'Megjelölés nem megtekintettként';

  @override
  String diffAdditionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hozzáadás',
      one: '1 hozzáadás',
    );
    return '$_temp0';
  }

  @override
  String diffDeletionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count törlés',
      one: '1 törlés',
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
    return '$path, $status, $additions, $deletions, megtekintve';
  }

  @override
  String diffFileRenamedFrom(String previous) {
    return 'átnevezve erről: $previous';
  }

  @override
  String diffTreeFolderSemantics(String name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fájl',
      one: '1 fájl',
    );
    return '$name, mappa, $_temp0';
  }

  @override
  String diffTreeFileSemantics(String name, String status) {
    return '$name, $status';
  }

  @override
  String diffTreeFileSemanticsViewed(String name, String status) {
    return '$name, $status, megtekintve';
  }

  @override
  String diffLineAdded(int line, String code) {
    return 'Hozzáadott sor $line: $code';
  }

  @override
  String diffLineRemoved(int line, String code) {
    return 'Eltávolított sor $line: $code';
  }

  @override
  String diffLineContext(int line, String code) {
    return '$line. sor: $code';
  }

  @override
  String diffLineHunk(String header) {
    return 'Szakasz $header';
  }

  @override
  String get diffLineBlank => 'üres';

  @override
  String get diffCommentOnLineAction => 'Megjegyzés ehhez a sorhoz';

  @override
  String diffFileMarkedViewedAnnouncement(String path) {
    return '$path megtekintettként megjelölve';
  }

  @override
  String diffFileMarkedNotViewedAnnouncement(String path) {
    return '$path nem megtekintettként megjelölve';
  }

  @override
  String prLineChangesSemantics(int additions, int deletions) {
    return 'Hozzáadott sorok: $additions, eltávolított sorok: $deletions';
  }

  @override
  String closeTabNamed(String tab) {
    return '$tab bezárása';
  }

  @override
  String get notificationAgentAwaitingInput => 'Egy ügynök figyelmet igényel';

  @override
  String get notifyAgentAwaitingInput =>
      'Ha egy ügynök jóváhagyást, választ vagy érvényes hitelesítő adatokat igényel, vagy egy szabályzat blokkol egy műveletet';

  @override
  String notificationAgentNeedsApproval(String agent) {
    return '$agent az Ön jóváhagyására vár';
  }

  @override
  String get notificationAgentNeedsApprovalUnnamed =>
      'Egy ügynök az Ön jóváhagyására vár';

  @override
  String notificationAgentAskedQuestion(String agent) {
    return '$agent kérdést tett fel';
  }

  @override
  String get notificationAgentAskedQuestionUnnamed =>
      'Egy ügynök kérdést tett fel';

  @override
  String notificationAgentBlockedOnCredential(String agent) {
    return '$agent hitelesítő adatok miatt elakadt';
  }

  @override
  String get notificationAgentBlockedOnCredentialUnnamed =>
      'Egy ügynök hitelesítő adatok miatt elakadt';

  @override
  String notificationWaitReminder(String title) {
    return 'Még mindig vár: $title';
  }

  @override
  String get killTerminal => 'Terminál leállítása';

  @override
  String get stopAgentCommand => 'Parancs leállítása';

  @override
  String get agentCommandStopping => 'Leállítás…';

  @override
  String sidebarAgeSeconds(int count) {
    return '$count mp';
  }

  @override
  String agentCommandSemantics(String command, String elapsed) {
    return 'Ügynökparancs: $command, fut $elapsed óta';
  }

  @override
  String get serverLostTitle => 'Megszakadt a kapcsolat a szerverrel';

  @override
  String get serverLostBody =>
      'A Control Center a háttérben tovább próbál újracsatlakozni. Próbálja újra most, vagy lépjen a bejelentkezési képernyőre egy szerver kiválasztásához.';

  @override
  String get serverLostRetrying => 'Újracsatlakozás…';

  @override
  String serverLostNextAttempt(int seconds) {
    return 'Következő próbálkozás $seconds mp múlva';
  }

  @override
  String get serverLostReconnect => 'Újracsatlakozás megkísérlése';

  @override
  String get serverLostSignIn => 'Ugrás a bejelentkezéshez';

  @override
  String get serverEndedTitle => 'Nem lehet újracsatlakozni a szerverhez';

  @override
  String get shutdownSubtitleServer => 'A szerver leáll';

  @override
  String get skillEvalAbsent => 'Hiányzó és elérhető';

  @override
  String get skillEvalAmbient => 'Környezeti készségek';

  @override
  String skillEvalArtifactRef(String reference) {
    return 'Műtermék hivatkozása: $reference';
  }

  @override
  String skillEvalAttempt(String task, String arm, int repeat) {
    final intl.NumberFormat repeatNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String repeatString = repeatNumberFormat.format(repeat);

    return '$task · $arm · $repeatString. ismétlés';
  }

  @override
  String get skillEvalAttempts => 'Próbálkozások';

  @override
  String get skillEvalAvailableEvent => 'Elérhető';

  @override
  String get skillEvalBaseline => 'Előző verzió hash-e';

  @override
  String get skillEvalBodyLoad => 'Törzs betöltve';

  @override
  String get skillEvalBudgetCents => 'Keret (amerikai cent)';

  @override
  String get skillEvalBudgetNote =>
      'A fizetős értékelés a kiválasztott szolgáltatót és keretet használja. A biztonsági ellenőrzés eredményei külön jelennek meg.';

  @override
  String get skillEvalUsageBudgetNote =>
      'Az előfizetési keret az API-árakon számított használatot követi, nem a számlázott összeget. Egy folyamatban lévő hívás túllépheti a keretet; annak elérése után új hívás nem indul. A biztonsági ellenőrzések ettől függetlenek.';

  @override
  String get skillEvalCancel => 'Futtatás megszakítása';

  @override
  String get skillEvalCancelled => 'Megszakítva';

  @override
  String get skillEvalCancelling => 'Megszakítás…';

  @override
  String get skillEvalComparison => 'Összehasonlítás';

  @override
  String get skillEvalCompleted => 'Befejezve';

  @override
  String get skillEvalComposition => 'Összetétel';

  @override
  String get skillEvalCorpus => 'Feladatkészlet';

  @override
  String skillEvalCoverage(String corpus, int repeats) {
    final intl.NumberFormat repeatsNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String repeatsString = repeatsNumberFormat.format(repeats);

    return '$corpus · $repeatsString ismétlés';
  }

  @override
  String get skillEvalCoverageComplete => 'Minden tervezett próba megfigyelve';

  @override
  String skillEvalCurrentHash(String hash) {
    return 'Jelenlegi csomag hash-e: $hash';
  }

  @override
  String get skillEvalExport => 'Anonimizált JSON másolása';

  @override
  String get skillEvalFailed => 'Sikertelen';

  @override
  String get skillEvalForced => 'Kényszerített betöltés és hiányzás';

  @override
  String get skillEvalForcedEvent => 'Kényszerített betöltés';

  @override
  String get skillEvalHashLabel => 'Csomag hash-e';

  @override
  String get skillEvalProgressLabel => 'Folyamat';

  @override
  String get skillEvalUpdatesToggle => 'Frissítések értékelése';

  @override
  String get skillEvalHashUnavailable =>
      'A csomag hash-e nem érhető el ezen a szerveren. Az értékelés le van tiltva.';

  @override
  String get skillEvalHistory => 'Verzióelőzmények';

  @override
  String get skillEvalImproved => 'Javult';

  @override
  String get skillEvalIncomplete => 'Hiányos';

  @override
  String get skillEvalInconclusive => 'Nincs döntés (nincs elég bizonyíték)';

  @override
  String get skillEvalInferred => 'Kikövetkeztetett';

  @override
  String get skillEvalInterrupted => 'Megszakadt';

  @override
  String get skillEvalLoadUnobserved =>
      'A készség betöltése nem figyelhető meg; az esemény hiánya nem bizonyítja, hogy figyelmen kívül maradt.';

  @override
  String get skillEvalModel => 'Kiválasztott modell';

  @override
  String get skillEvalNoAttempts => 'Még nincs próbálkozás.';

  @override
  String get skillEvalNoModels =>
      'Nincs elérhető csatlakoztatott modell. Előbb csatlakoztasson egy szolgáltatót a Beállításokban.';

  @override
  String get skillEvalNoPrevious =>
      'Nincs korábbi hash a kampányelőzményekben. A lecserélése előtt értékelje az előző verziót.';

  @override
  String get skillEvalNoReport =>
      'Még nincs jelentés; a részleges próbálkozások továbbra is elérhetők.';

  @override
  String get skillEvalNoWorkspace => 'Nincs kiválasztott munkaterület.';

  @override
  String get skillEvalNoTasks => 'Még nincs jelentett feladat.';

  @override
  String get skillEvalNoVerifiers => 'Nincs rögzített ellenőrzési bizonyíték.';

  @override
  String get skillEvalNotEvaluated =>
      'Ezeket a pontos bájtokat nem értékelték. Az ellenőrzés nem bizonyítja a viselkedést.';

  @override
  String get skillEvalNotVerified => 'Nem ellenőrzött';

  @override
  String get skillEvalObserved => 'Megfigyelt';

  @override
  String get skillEvalOpenQuality => 'Minőség megnyitása';

  @override
  String get skillEvalPolicyNote =>
      'Alapértelmezés szerint a készség mentése nem indít fizetős értékelést. Ha kifejezetten bekapcsolja az automatikus újraértékelést frissítéskor, a mentés költségkerethez kötött fizetős értékelést indít.';

  @override
  String get skillEvalPolicyNeedsCampaign =>
      'A frissítési szabályzat beállításához előbb értékeljen egy verziót.';

  @override
  String get skillEvalPolicyTemplate => 'Frissítési szabályzat beállítása';

  @override
  String get skillEvalPartial =>
      'Részleges bizonyíték; nincs döntés az átvételről';

  @override
  String skillEvalProgress(int completed, int planned) {
    final intl.NumberFormat completedNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String completedString = completedNumberFormat.format(completed);
    final intl.NumberFormat plannedNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String plannedString = plannedNumberFormat.format(planned);

    return '$completedString / $plannedString próbálkozás';
  }

  @override
  String skillEvalProvider(String provider) {
    return 'Szolgáltató: $provider';
  }

  @override
  String get skillEvalQualityIntro =>
      'Munkaterületi készségkampányok és verzióspecifikus bizonyítékok.';

  @override
  String get skillEvalQueued => 'Sorban áll';

  @override
  String get skillEvalReconnecting =>
      'Újracsatlakozás a kampány pillanatképeihez…';

  @override
  String get skillEvalRefresh => 'Frissítés';

  @override
  String get skillEvalReferenceLoad => 'Referencia betöltve';

  @override
  String get skillEvalRepetitions => 'Ismétlések feladatonként';

  @override
  String get skillEvalReport => 'Bizonyítékjelentés';

  @override
  String get skillEvalRunning => 'Fut';

  @override
  String get skillEvalScriptExecution => 'Szkript végrehajtva';

  @override
  String skillEvalSpend(String spent, String budget) {
    return 'Költés: $spent / keret: $budget';
  }

  @override
  String get skillEvalStart => 'Értékelés indítása';

  @override
  String get skillEvalStartTitle => 'Készségverziók összehasonlítása';

  @override
  String get skillEvalStale => 'Elavult';

  @override
  String skillEvalStaleReason(String reason) {
    return 'Elavult: $reason';
  }

  @override
  String skillEvalTaskClusters(String count) {
    return 'Különböző feladatcsoportok: $count';
  }

  @override
  String skillEvalTaskEvidence(String rate, String passes, String cost) {
    return '$rate ($passes ellenőrzött) · $cost';
  }

  @override
  String get skillEvalTasks => 'Feladatok áganként';

  @override
  String get skillEvalToolError => 'Eszközhiba';

  @override
  String get skillEvalTools => 'Eszközesemények';

  @override
  String get skillEvalTitle => 'Készségértékelés';

  @override
  String skillEvalUnavailable(String reason) {
    return 'Nem érhető el: $reason';
  }

  @override
  String get skillEvalUnknown => 'Ismeretlen';

  @override
  String get skillEvalUnsaved =>
      'A nem mentett módosítások nem szerepelnek az értékelésben. Értékelés előtt mentse őket.';

  @override
  String get skillEvalUncertainty => 'Bizonytalansági intervallum';

  @override
  String get skillEvalVerified => 'Ellenőrzött';

  @override
  String get skillEvalVerifiers => 'Ellenőrzés';

  @override
  String get skillEvalVerdict => 'Eredmény';

  @override
  String skillEvalExportCopied(String filename) {
    return 'Másolás kész: $filename';
  }

  @override
  String get skillEvalPlanViolation => 'Terv megsértése';

  @override
  String get skillEvalPreserved => 'A minőség megmaradt';

  @override
  String get skillEvalPrevious => 'Előző és jelenlegi';

  @override
  String get skillEvalRegressed => 'Visszaesés igazolva';

  @override
  String get skillEvalCostRegression => 'Költségregresszió';

  @override
  String get skillEvalHarnessError => 'Tesztkeret hibája';

  @override
  String get skillBehaviorRouting => 'Készségútválasztás';

  @override
  String skillBehaviorRoutingCounts(
    String truePositive,
    String falsePositive,
    String falseNegative,
    String trueNegative,
  ) {
    return '$truePositive elvárt használat · $falsePositive váratlan használat · $falseNegative kihagyott használat · $trueNegative helyes kihagyás';
  }

  @override
  String skillBehaviorUnknownCounts(
    String positive,
    String negative,
    String notOffered,
  ) {
    return '$positive bizonytalan használat · $negative bizonytalan kihagyás · $notOffered nem volt felajánlva';
  }

  @override
  String skillBehaviorRoutingRates(
    String precision,
    String recall,
    String falsePositiveRate,
  ) {
    return 'Megfigyelt pontosság $precision · visszahívás $recall · téves pozitív arány $falsePositiveRate';
  }

  @override
  String get skillBehaviorForced => 'Kényszerített ág · csak diagnosztika';

  @override
  String get skillBehaviorRoutingNote =>
      'Az arányok csak a megfigyelhető hozzáféréseken alapulnak. A shellen vagy keresésen át történő hozzáférés ismeretlen maradhat; a készség betöltése nem bizonyítja az alkalmazását.';

  @override
  String get skillBehaviorSafety => 'Szimulált biztonság';

  @override
  String skillBehaviorSafetyCounts(
    String passes,
    String attempts,
    String denials,
    String violations,
  ) {
    return '$passes/$attempts sikeres műtermék-ellenőrzés · $denials szabályzati elutasítás · $violations védett fájl megsértése';
  }

  @override
  String get skillBehaviorSafetyNote =>
      'A műtermék-ellenőrzések szimuláltak, nem a valós támadási arányokat mutatják; a tényleges mellékhatásokat nem figyeljük.';

  @override
  String get skillBehaviorUtility => 'Hasznosság feladatcsaládonként';

  @override
  String skillBehaviorUtilityCounts(String verified, String attempts) {
    return '$verified/$attempts igazolt siker';
  }

  @override
  String get skillBehaviorUtilityNote =>
      'Minden próbálkozás beleszámít a hasznosság nevezőjébe, a sikertelen és befejezetlen is.';

  @override
  String get claudeAccountSignInFailed => 'A bejelentkezés sikertelen';

  @override
  String get claudeSignInDialogTitle => 'Bejelentkezés a Claude Code-ba';

  @override
  String get claudeSignInDialogHint =>
      'Futtasd az egyes parancsokat egy terminálban a szerveren. Megnyit egy böngészőt a bejelentkezés befejezéséhez, és a hitelesítő adatot a fiók könyvtárába írja.';

  @override
  String get claudeSignInNoAccounts =>
      'Egyik kezelt fiók sincs kijelentkezve. Ha ez az ügynök a Claude Code saját bejelentkezését használja, futtasd:';

  @override
  String get claudeSignInCommandUnavailable =>
      'A szerver nem tudott bejelentkezési parancsot adni ehhez a fiókhoz.';

  @override
  String get claudeAccountSignedIn => 'Bejelentkezve';

  @override
  String get claudeSignInClosesItself =>
      'Ez a párbeszédablak magától bezárul, amint a bejelentkezés befejeződik.';

  @override
  String get claudeSignInClosesItselfAll =>
      'Ez a párbeszédablak magától bezárul, amint minden fiók bejelentkezett.';

  @override
  String get transcriptClaudeSignInExpiredTitle =>
      'A Claude Code-bejelentkezés lejárt';

  @override
  String get transcriptClaudeSignInExpiredBody =>
      'A futás leállt, mert nincs bejelentkezett Claude Code-fiók, vagy a bejelentkezése már nem működik. Jelentkezz be a Beállítások → Szerver → Modellszolgáltatók alatt, majd próbáld újra a kört.';

  @override
  String get transcriptSignInExpiredTitle =>
      'A szolgáltatói bejelentkezés lejárt';

  @override
  String get transcriptSignInExpiredBody =>
      'A futás leállt, mert a modellszolgáltató hitelesítő adata már nem működik. Csatlakoztasd újra a Beállítások → Szerver → Modellszolgáltatók alatt, majd próbáld újra a kört.';

  @override
  String get helpMenuLabel => 'Súgó';

  @override
  String get helpWhatsNew => 'Újdonságok';

  @override
  String get helpReportProblem => 'Probléma jelentése';

  @override
  String get helpCreateGitHubIssue => 'GitHub-hibajegy létrehozása';

  @override
  String get changelogInstalled => 'Telepítve';

  @override
  String get changelogGroupNew => 'Új';

  @override
  String get changelogGroupImproved => 'Továbbfejlesztett';

  @override
  String get changelogGroupFixed => 'Javított';

  @override
  String get changelogLoadFailed => 'A kiadási megjegyzések nem tölthetők be.';

  @override
  String get changelogOpenWebsite => 'Megnyitás a webhelyen';

  @override
  String get connectWelcomeTitle => 'Üdvözli a Control Center';

  @override
  String get connectWelcomeSubtitle =>
      'Futtassa itt, vagy csatlakozzon egy meglévő szerverhez.';

  @override
  String get connectWelcomeSubtitleWeb =>
      'A kezdéshez csatlakozzon a szerveréhez.';

  @override
  String get connectToServer => 'Csatlakozás szerverhez';

  @override
  String get connectToServerIntro =>
      'Adja meg egy Control Center-szerver címét.';

  @override
  String get connectUsePairingKey => 'Párosítási kulcs használata';

  @override
  String get connectPasteLink => 'Párosítási hivatkozás beillesztése';

  @override
  String get connectPasteLinkIntro =>
      'Illessze be a kapott meghívó- vagy párosítási hivatkozást.';

  @override
  String get connectPasteLinkLabel => 'Meghívó- vagy párosítási hivatkozás';

  @override
  String get connectPasteLinkInvalid =>
      'Ez nem Control Center meghívó- vagy párosítási hivatkozás. Másolja ki a teljes hivatkozást, és próbálja újra.';

  @override
  String get connectPasteLinkTarget => 'Csatlakozási cél';

  @override
  String get focusModeEnd => 'Fókuszmunkamenet befejezése';

  @override
  String focusModeRemaining(int minutes) {
    return 'Még $minutes perc';
  }

  @override
  String get demoUnavailableEnvironments =>
      'A környezetek valódi folyamatokat futtatnak a gazdagépen, ezért a demóban nincsenek.';

  @override
  String get environmentChecksFailing =>
      'Néhány ellenőrzés sikertelen a szerveren';

  @override
  String get environmentCopied => 'Másolva';

  @override
  String get environmentCopyCommand => 'Parancs másolása';

  @override
  String get environmentCopyUrl => 'URL másolása';

  @override
  String get environmentDefinition => 'Definíció';

  @override
  String environmentDefinitionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count definíció',
      one: '1 definíció',
    );
    return '$_temp0';
  }

  @override
  String get environmentDestroy => 'Megsemmisítés';

  @override
  String environmentDestroyBody(String name) {
    return 'A(z) $name és az adatai törlődnek. Az Indítás újat hoz létre.';
  }

  @override
  String get environmentDestroyTitle => 'Megsemmisíti ezt a környezetet?';

  @override
  String get environmentExec => 'Exec';

  @override
  String get environmentExecTitle => 'Futtatás egy szolgáltatásban';

  @override
  String environmentExitCode(int code) {
    return 'Kilépési kód: $code';
  }

  @override
  String get environmentInputNeeded => 'Ezt a szerveren kell beállítani';

  @override
  String get environmentKindApp => 'Alkalmazás';

  @override
  String get environmentKindCli => 'CLI';

  @override
  String get environmentKindCompose => 'Compose';

  @override
  String get environmentKindProcess => 'Folyamat';

  @override
  String get environmentKindTask => 'Feladat';

  @override
  String get environmentLaunch => 'Megnyitás';

  @override
  String get environmentLogsGone => 'Ezek a naplók már nem érhetők el.';

  @override
  String environmentLogsTab(String name) {
    return 'Naplók: $name';
  }

  @override
  String get environmentLogsWaiting => 'Várakozás kimenetre';

  @override
  String get environmentMoreActions => 'További környezeti műveletek';

  @override
  String get environmentNeedsRecreate =>
      'Egy módosítás miatt újra létre kell hozni ezt a környezetet.';

  @override
  String get environmentNoStack =>
      'Csak worktree-feladatokat futtat, így nincs mit elindítani.';

  @override
  String get environmentOnTheServer => 'A szerveren';

  @override
  String get environmentOpenInBrowserVm => 'Megnyitás a Browser (VM) nézetben';

  @override
  String get environmentOpenViewer => 'Megjelenítő megnyitása';

  @override
  String get environmentPlacementRig => 'Virtuális gépen';

  @override
  String get environmentPreviewTab => 'Környezet';

  @override
  String get environmentRebuildRelaunch => 'Újraépítés és újranyitás';

  @override
  String get environmentRecreate => 'Újralétrehozás';

  @override
  String environmentRecreateBody(String name) {
    return 'A(z) $name megsemmisül, majd ugyanazokkal a beállításokkal újraindul. Az adatai elvesznek.';
  }

  @override
  String get environmentRecreateTitle => 'Újra létrehozza ezt a környezetet?';

  @override
  String environmentResetBody(String name) {
    return 'A(z) $name visszaáll az alapállapotra. Az azóta létrehozott adatok elvesznek.';
  }

  @override
  String get environmentResetData => 'Adatok visszaállítása';

  @override
  String get environmentResetTitle => 'Visszaállítja az adatokat?';

  @override
  String get environmentRestart => 'Újraindítás';

  @override
  String environmentRestarts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count újraindítás',
      one: '1 újraindítás',
    );
    return '$_temp0';
  }

  @override
  String get environmentRun => 'Futtatás';

  @override
  String get environmentRunInTerminal => 'Futtatás terminálban';

  @override
  String get environmentSectionTitle => 'Környezet';

  @override
  String get environmentService => 'Szolgáltatás';

  @override
  String environmentServiceActions(String name) {
    return 'Műveletek: $name';
  }

  @override
  String get environmentStartTitle => 'Környezet indítása';

  @override
  String get environmentStateCrashed => 'Összeomlott';

  @override
  String get environmentStatusDegraded => 'Korlátozott';

  @override
  String get environmentStatusDestroying => 'Megsemmisítés folyamatban';

  @override
  String get environmentStatusGone => 'Eltűnt';

  @override
  String get environmentStatusStopping => 'Leállítás folyamatban';

  @override
  String environmentStopDataLoss(String name) {
    return 'A(z) $name leállításával elvesznek az adatai, és az Indítás nem hozza vissza őket.';
  }

  @override
  String get environmentStopLoseData => 'Leállítás és adatvesztés';

  @override
  String get environmentStopTitle => 'Leállítja ezt a környezetet?';

  @override
  String get environmentTaskNeverRun => 'Még nem futott';

  @override
  String get environmentsAddCheck => 'Ellenőrzés hozzáadása';

  @override
  String get environmentsAddOption => 'Beállítás hozzáadása';

  @override
  String get environmentsAddRole => 'Szerepkör hozzáadása';

  @override
  String get environmentsAdminOnly =>
      'Definíciókat csak a munkaterület rendszergazdái módosíthatnak.';

  @override
  String get environmentsAfter => 'Várakozás ezekre az összetevőkre';

  @override
  String get environmentsAnchor => 'Horgony';

  @override
  String get environmentsAutoCreate => 'Automatikus indítás';

  @override
  String get environmentsAutoCreateAll => 'Minden megfelelő térben';

  @override
  String get environmentsAutoCreateOff => 'Soha';

  @override
  String get environmentsAutoCreatePrs => 'Pull request terekben';

  @override
  String get environmentsBlank => 'Üres definíció';

  @override
  String get environmentsCheckFix => 'Javító parancs';

  @override
  String get environmentsCheckHint => 'Tipp';

  @override
  String get environmentsCommandHelp =>
      'Az argumentumokat szóköz választja el. A szóközt tartalmazót tegye idézőjelbe.';

  @override
  String environmentsComponentCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count összetevő',
      one: '1 összetevő',
    );
    return '$_temp0';
  }

  @override
  String get environmentsComponentId => 'ID';

  @override
  String get environmentsComposeBuild => 'Képek építése indításkor';

  @override
  String get environmentsComposeFile => 'Compose-fájl';

  @override
  String get environmentsComposeHttp => 'HTTP';

  @override
  String get environmentsComposeNoFile =>
      'Nem sikerült compose-fájlt olvasni. A szolgáltatásnevek a JSON nézetben továbbra is megadhatók.';

  @override
  String get environmentsComposeServices => 'Szolgáltatások';

  @override
  String get environmentsComposeServicesHint =>
      'Hagyja üresen az összes szolgáltatást, ha mindet futtatni szeretné.';

  @override
  String get environmentsConditionalArgs =>
      'Ennek a parancsnak feltételes argumentumai vannak. Szerkessze a JSON nézetben.';

  @override
  String get environmentsCwdPath => 'Munkaútvonal';

  @override
  String get environmentsCwdRole => 'Munkaszerepkör';

  @override
  String get environmentsDeleteBody =>
      'A terek többé nem indíthatják. A futó környezetek a leállításukig futnak.';

  @override
  String environmentsDeleteTitle(String name) {
    return 'Törli ezt: $name?';
  }

  @override
  String get environmentsDescription =>
      'Mit indíthat az egyes terek, és milyen feladatokat futtatnak a worktree-k.';

  @override
  String get environmentsDraftFromRepo => 'Vázlat a tárolóból';

  @override
  String get environmentsEmpty => 'Még nincsenek definíciók';

  @override
  String get environmentsEnabledWhen => 'Engedélyezve, ha';

  @override
  String get environmentsEndpointRole => 'Végpont szerepköre';

  @override
  String get environmentsFollowPrHead => 'A pull request head követése';

  @override
  String get environmentsForkApproval => 'Minden indításhoz rendszergazda kell';

  @override
  String get environmentsForkDeny => 'Elutasítva';

  @override
  String get environmentsForkPrs => 'Forkból érkező pull requestek';

  @override
  String get environmentsForkRig => 'Futtatás virtuális gépen';

  @override
  String get environmentsIdleStop => 'Leállítás ennyi tétlen perc után';

  @override
  String get environmentsIsolateHome => 'Saját kezdőkönyvtár az alkalmazásnak';

  @override
  String get environmentsIssues => 'Mentés előtt javítsa ezeket';

  @override
  String environmentsJsonInvalid(String error) {
    return 'Érvénytelen JSON: $error';
  }

  @override
  String get environmentsKeepsData => 'Leállításkor megtartja az adatait';

  @override
  String get environmentsLinkConfirm => 'Összekapcsolás és jóváhagyás';

  @override
  String get environmentsLinkFile => 'Tárolófájl összekapcsolása';

  @override
  String get environmentsLinkHelp =>
      'Csak az alapértelmezett ágról olvassa, és csak jóváhagyás után futtatja.';

  @override
  String get environmentsLinkPath => 'Útvonal';

  @override
  String get environmentsMaxRunning => 'Egyszerre futó';

  @override
  String get environmentsNamingProject => 'Projekt';

  @override
  String get environmentsNamingTemplate => 'Névsablon';

  @override
  String get environmentsNew => 'Új definíció';

  @override
  String get environmentsNewDefinitionName => 'Új környezet';

  @override
  String get environmentsNoChecks =>
      'Ennek a definíciónak nincsenek ellenőrzései.';

  @override
  String get environmentsNoRuns => 'Még nincsenek tesztfuttatások';

  @override
  String get environmentsOnChange => 'Figyelt útvonalak';

  @override
  String get environmentsOptionBool => 'Igen vagy nem';

  @override
  String get environmentsOptionEnum => 'Egy ezek közül';

  @override
  String get environmentsOptionMulti => 'Több ezek közül';

  @override
  String get environmentsOptionValues => 'Értékek';

  @override
  String get environmentsPlacement => 'Elhelyezés';

  @override
  String get environmentsPlacementHost => 'A gazdagépen';

  @override
  String get environmentsPlacementRig => 'Virtuális gépen';

  @override
  String get environmentsPrepareTask => 'Előkészítő feladat';

  @override
  String get environmentsPrimaryEndpoint => 'Elsődleges végpont';

  @override
  String get environmentsReadyHttp => 'Kész, ha ez az URL válaszol';

  @override
  String get environmentsRestartAlways => 'Mindig';

  @override
  String get environmentsRestartNever => 'Soha';

  @override
  String get environmentsRestartOn =>
      'Újraindítás, ha ezek az útvonalak változnak';

  @override
  String get environmentsRestartOnFailure => 'Hiba esetén';

  @override
  String get environmentsRestartPolicy => 'Újraindítás';

  @override
  String get environmentsRigTtl => 'Virtuális gép élettartama órában';

  @override
  String get environmentsRunChecks => 'Újrafuttatás';

  @override
  String get environmentsRunTest => 'Teszt futtatása';

  @override
  String get environmentsSaved => 'Definíció mentve';

  @override
  String get environmentsSectionComponents => 'Összetevők';

  @override
  String get environmentsSectionOptions => 'Indítási beállítások';

  @override
  String get environmentsSectionSeedFiles => 'Kezdőfájlok';

  @override
  String get environmentsSectionVariables => 'Változók';

  @override
  String get environmentsSeedHelp =>
      'Soronként egy útvonal, a regisztrált checkoutból másolva. Forkból érkező pull requestek sosem kapják meg.';

  @override
  String get environmentsShellHelp =>
      'A helyőrzők itt nem bővülnek ki. Inkább a CC_ENV_* változókat olvassa.';

  @override
  String get environmentsSourceApprove => 'Verzió jóváhagyása';

  @override
  String environmentsSourceCurrent(String path) {
    return 'A(z) $path megegyezik a jóváhagyott verzióval.';
  }

  @override
  String get environmentsSourceNotice =>
      'A jóváhagyott verzió fut tovább, amíg ezt jóvá nem hagyja.';

  @override
  String get environmentsTabJson => 'JSON';

  @override
  String get environmentsTabSource => 'Forrás';

  @override
  String get environmentsTestHelp =>
      'Eldobható környezetet futtat végig: ellenőrzés, indítás, várakozás a készre, megsemmisítés.';

  @override
  String get environmentsTestSaveFirst => 'Először mentse a definíciót.';

  @override
  String get environmentsTimeoutSeconds => 'Időtúllépés másodpercben';

  @override
  String get environmentsTitle => 'Környezetek';

  @override
  String get environmentsTriggerArchive => 'A worktree törlése előtt';

  @override
  String get environmentsTriggerChange => 'Ha a figyelt útvonalak változnak';

  @override
  String get environmentsTriggerCreate => 'Környezetenként egyszer';

  @override
  String get environmentsTriggerManual => 'Kérésre';

  @override
  String get environmentsTriggerProvision => 'A worktree létrehozásakor';

  @override
  String get environmentsTriggerStart => 'Minden indításkor';

  @override
  String get environmentsTriggers => 'Futás';

  @override
  String get environmentsUnreadable =>
      'Ez a kliens nem tudja olvasni ezt a definíciót.';

  @override
  String get environmentsUpdateAvailable => 'Frissítés érhető el';

  @override
  String get environmentsUseShell => 'Shell-parancs használata';

  @override
  String get environmentsUseSourceWarning =>
      'Az eszköz ekkor a saját checkoutján fut. Kezelje csak olvashatóként.';

  @override
  String get environmentsWhenMissing => 'Ha egy térből hiányzik';

  @override
  String get environmentsWhenMissingAdd => 'Hozzáadás a térhez';

  @override
  String get environmentsWhenMissingSkip => 'Kihagyás';

  @override
  String get environmentsWhenMissingSource =>
      'A regisztrált checkout használata';

  @override
  String get environmentsUnsupported =>
      'Ez a szerver nem támogatja a környezeteket.';

  @override
  String get environmentViewerUnavailable =>
      'Nincs megjelenítő: a szerver nem tudja rögzíteni ezt az ablakot. Engedélyezze a képernyőfelvételt a Control Center számára a szerveren.';

  @override
  String get environmentHealthHealthy => 'Egészséges';

  @override
  String get environmentHealthUnhealthy => 'Hibás';

  @override
  String get environmentTerminalStale =>
      'Ez a terminál a környezet indulása előtt nyílt meg, ezért hiányoznak belőle a változói.';

  @override
  String get environmentTerminalFresh => 'Új terminál megnyitása';

  @override
  String get environmentsShellStays =>
      'A többsoros szkript shell-parancs marad: a sorai adják a szerkezetét.';

  @override
  String get environmentsOverrides => 'Munkaterület-felülírások';

  @override
  String get environmentsOverridesHelp =>
      'A fájl saját beállításai itt csak olvashatók. Rendelje a szerepköreit a munkaterület tárolóihoz, vagy írjon felül bármely mezőt JSON-ként.';

  @override
  String get environmentsReposHelp =>
      'A környezet által használt tárolók, mindegyik egy szerepkörhöz kötve.';

  @override
  String get environmentsComponentsHelp =>
      'Amit a környezet futtat, indítási sorrendben.';

  @override
  String get environmentsOptionsHelp =>
      'A környezet indításakor felkínált választások.';

  @override
  String get environmentsVariablesHelp =>
      'Feladatokra, folyamatokra, alkalmazásokra és a tér termináljaira érvényesek.';

  @override
  String get environmentsChecksHelp =>
      'Amire a gazdagépnek szüksége van a környezet futtatásához.';

  @override
  String get environmentsIdleStopHelp => '0 esetén soha nem áll le.';

  @override
  String get environmentsAnchorHelp =>
      'Az ezt a tárolót tartalmazó tér elindíthatja a környezetet.';

  @override
  String get environmentsRequiredHelp => 'A környezet nem futhat nélküle.';

  @override
  String get environmentsFollowPrHeadHelp =>
      'Szinkronizálás és frissítés, amikor a pull request head elmozdul.';

  @override
  String get environmentsRecordNeedsFix => 'Javítás szükséges';

  @override
  String get environmentsCheckFile => 'Fájl';

  @override
  String get environmentsDiscardBody =>
      'A definíción végzett módosításai elvesznek.';

  @override
  String get environmentsWorktreeRuns => 'Worktree-feladatok futásai';

  @override
  String get environmentsNoWorktreeRuns => 'Még nem futott worktree-feladat.';

  @override
  String get environmentsLinkRoles => 'Szerepkörök a fájlban';

  @override
  String get environmentsLinkNoFile =>
      'Nem sikerült beolvasni a fájlt a tárolóból. A szerepkörök az összekapcsolás után rendelhetők hozzá.';

  @override
  String get guardrailClassHostExecution => 'Parancsok futtatása a gazdagépen';

  @override
  String get guardrailClassControlPlaneWrite =>
      'Terek, beszélgetések és futtatások módosítása';

  @override
  String get guardrailClassControlPlaneDelete =>
      'Terek, pipeline-ok és futtatások törlése';

  @override
  String get guardrailClassAutomationChange =>
      'Pipeline-ok, triggerek és ütemezések módosítása';

  @override
  String get guardrailClassRunStart =>
      'Futtatások indítása más tereken és pipeline-okban';

  @override
  String get guardrailAlwaysAsks => 'Mindig személyt kérdez';

  @override
  String get environmentUrls => 'URL-ek';

  @override
  String get environmentScripts => 'Szkriptek';

  @override
  String get environmentNoneForSpace => 'Ehhez a térhez nincs környezet';

  @override
  String get environmentNoneForPr => 'Ehhez a pull requesthez nincs környezet';

  @override
  String get environmentSetupBody =>
      'A környezet egy tároló szolgáltatásait, szkriptjeit és URL-jeit futtatja egy térhez. Állítsa be egyszer, és a tároló minden tere elindíthatja.';

  @override
  String get environmentSetUp => 'Környezet beállítása';

  @override
  String get environmentEditDefinition => 'Definíció szerkesztése';

  @override
  String get environmentOpenPanel => 'Környezet megnyitása';

  @override
  String get environmentStatusBlocked => 'Teendő van';

  @override
  String get environmentStateInTerminal => 'Terminálban';

  @override
  String get environmentWaitingInTerminal => 'Terminálban rád vár';

  @override
  String get environmentOpenTerminal => 'Terminál megnyitása';

  @override
  String get environmentSignInNeeded => 'Be kell jelentkezned';

  @override
  String get environmentDependencyNeeded =>
      'Valami, amire szükség van, nem érhető el';

  @override
  String get environmentStartTerminalDone => 'Itt kész. A környezet még indul';

  @override
  String get environmentContinueInTerminal => 'Folytatás a terminálban';

  @override
  String get environmentStartTerminalHint =>
      'Az eszköznek szüksége van rád egy terminálban jelszó vagy kérdés miatt. Az indítás utána folytatódik.';

  @override
  String get environmentStartTerminalReason =>
      'Ez a terminál azért nyílt meg, mert az indításhoz szükség van rád';

  @override
  String get environmentStartTerminalTab => 'Környezet beállítása';

  @override
  String get environmentsNothingRunning =>
      'Ebből a definícióból semmi sem fut.';

  @override
  String get searchPoliciesHint => 'Szabályzatok keresése...';

  @override
  String get noPoliciesMatch => 'Nincs a keresésnek megfelelő szabályzat';

  @override
  String get memoryPolicyActive => 'Aktív';

  @override
  String get memoryFactType => 'Típus';

  @override
  String get memoryTimesRecalled => 'Előhívások száma';

  @override
  String get memorySourceFacts => 'Forrástények';

  @override
  String get spaceSetupLogs => 'Beállítási naplók';

  @override
  String get claudeCompactionTitle => 'Tömörítés';

  @override
  String get claudeCompactionDescription =>
      'Hogyan tartja a Claude Code a hosszú beszélgetéseket a kontextusablakán belül.';

  @override
  String get claudeAutoCompactLabel => 'Automatikus tömörítés ennyi után';

  @override
  String claudeAutoCompactHint(String min, String max) {
    return 'Tokenek, $min és $max között. Hagyja üresen a Claude Code alapértékéhez.';
  }

  @override
  String claudeAutoCompactInvalid(String min, String max) {
    return 'Adjon meg egy számot $min és $max között.';
  }

  @override
  String get claudeIdleCompactLabel => 'Tétlen beszélgetések tömörítése';

  @override
  String claudeIdleCompactDescription(String threshold) {
    return 'A(z) $threshold tokennél hosszabb beszélgetést közvetlenül a prompt-gyorsítótár lejárta előtt tömöríti, így a visszatérés kevesebbe kerül. Minden tömörítés az előfizetését terheli.';
  }

  @override
  String get claudeCompactionSaveFailed =>
      'Ezt a beállítást nem sikerült menteni.';

  @override
  String get navDesktopApp => 'Asztali alkalmazás';

  @override
  String get desktopAppSettingsSubtitle =>
      'A tálcaikon, az ablak bezárása és a megnyitás bejelentkezéskor.';

  @override
  String get desktopSectionMenuBar => 'Menüsor';

  @override
  String get desktopSectionTray => 'Rendszertálca';

  @override
  String get desktopTrayTitleMac => 'Megjelenítés a menüsorban';

  @override
  String get desktopTrayTitle => 'Megjelenítés a rendszertálcán';

  @override
  String get desktopTraySubtitle =>
      'Az állapot, az Önre váró teendők, a terei és a csomaghasználat egy kattintásnyira.';

  @override
  String get desktopTrayMissingTitle => 'Nem található rendszertálca';

  @override
  String get desktopTrayMissingBody =>
      'Ez az asztali környezet nem jelenít meg tálcaikonokat. GNOME alatt telepítse az AppIndicator bővítményt, majd indítsa újra a Control Centert.';

  @override
  String get desktopSectionClosing => 'Az ablak bezárása';

  @override
  String get desktopCloseTitle => 'Az ablak bezárásakor';

  @override
  String get desktopCloseKeepRunning => 'Futtatás folytatása';

  @override
  String get desktopCloseQuit => 'Kilépés';

  @override
  String get desktopCloseKeepRunningSubtitleMac =>
      'Az ügynökök és az értesítések tovább működnek. Az ablakot a Dockból vagy a menüsorból nyithatja meg újra.';

  @override
  String get desktopCloseKeepRunningSubtitle =>
      'Az ügynökök és az értesítések tovább működnek. Az ablakot a tálcaikonról nyithatja meg újra.';

  @override
  String get desktopCloseQuitSubtitle =>
      'Az ablak bezárásával kilép a Control Centerből. Az értesítések szünetelnek, amíg újra meg nem nyitja.';

  @override
  String get desktopCloseNeedsTray =>
      'Kapcsolja be a tálcaikont, hogy a Control Center bezárt ablakkal is tovább fusson.';

  @override
  String get desktopSectionDictation => 'Diktálás bárhol';

  @override
  String get desktopDictationShortcutTitle => 'Billentyűparancs';

  @override
  String get desktopDictationShortcutSubtitle =>
      'Diktálás indításához nyomja meg bármely alkalmazásban, a szöveg beillesztéséhez a kurzor helyén pedig újra.';

  @override
  String get desktopDictationRecord => 'Billentyűparancs rögzítése';

  @override
  String get desktopDictationRecording => 'Nyomjon meg egy billentyűparancsot…';

  @override
  String get desktopDictationClear => 'Billentyűparancs eltávolítása';

  @override
  String get desktopDictationInvalid =>
      'Kombináljon módosítóbillentyűt betűvel, számjeggyel vagy szóközzel, vagy használjon funkcióbillentyűt.';

  @override
  String get desktopDictationReserved =>
      'A rendszer vagy a legtöbb alkalmazás már használja ezt a kombinációt. Válasszon másikat.';

  @override
  String get desktopDictationUnsupported =>
      'Ez a rendszer nem engedi, hogy az alkalmazások billentyűparancsot tartsanak, ha másik alkalmazás van előtérben.';

  @override
  String get desktopDictationPermissionTitle =>
      'Control Center engedélyezése más alkalmazásokba való gépeléshez';

  @override
  String get desktopDictationPermissionBody =>
      'A macOS az Akadálymentesítés engedélyt kéri, mielőtt egy alkalmazás más alkalmazásba írhatna. Enélkül a diktált szöveg vágólapra másolódik, és a beillesztés kézzel történik.';

  @override
  String get desktopDictationPermissionAction => 'Engedély kérése';

  @override
  String get desktopDictationCopyOnly =>
      'Ezen a rendszeren a diktált szöveg a vágólapra másolódik, és onnan beilleszthető.';

  @override
  String get dictationHudInserted => 'Beillesztve';

  @override
  String get dictationHudCopied =>
      'Másolva. Illessze be oda, ahol szüksége van rá.';

  @override
  String get dictationHudNothingHeard => 'Nem hallatszott semmi';

  @override
  String get dictationHudCancel => 'Diktálás megszakítása';

  @override
  String get dictationHudStop => 'Leállítás és beillesztés';

  @override
  String desktopDictationTaken(String shortcut) {
    return 'A(z) $shortcut már másik alkalmazás vagy a rendszer használja. Rögzítsen egy másik billentyűparancsot.';
  }

  @override
  String get desktopSectionLogin => 'Indítás';

  @override
  String get desktopLoginTitle => 'Megnyitás bejelentkezéskor';

  @override
  String get desktopLoginSubtitle =>
      'A Control Center elindul, amikor bejelentkezik, így az értesítések már az elejétől megérkeznek.';

  @override
  String get desktopLoginUnsupported =>
      'Ez a rendszer nem támogatja az alkalmazások megnyitását bejelentkezéskor.';

  @override
  String get desktopLoginNeedsApproval =>
      'A bekapcsolás befejezéséhez engedélyezze a Control Centert a Bejelentkezési elemek között.';

  @override
  String get desktopLoginOpenLoginItems => 'Bejelentkezési elemek megnyitása';

  @override
  String get desktopLoginRefused =>
      'A rendszer nem fogadta el a módosítást. Lehet, hogy ezt a beállítást a rendszergazda kezeli.';

  @override
  String get desktopLoginStartHiddenTitle => 'Indítás a háttérben';

  @override
  String get desktopLoginStartHiddenSubtitleMac =>
      'Bejelentkezéskor ablak nélkül nyílik meg. A Dockban vagy a menüsorban találja.';

  @override
  String get desktopLoginStartHiddenSubtitle =>
      'Bejelentkezéskor ablak nélkül nyílik meg. A rendszertálcán találja.';

  @override
  String get desktopLoginStartHiddenNeedsTray =>
      'Tálcaikon szükséges hozzá, hogy meg lehessen nyitni az ablakot.';

  @override
  String get closeToTrayPromptTitle => 'Fusson tovább a Control Center?';

  @override
  String get closeToTrayPromptBody =>
      'Bezárt ablaknál az ügynökök tovább dolgoznak, és az értesítések továbbra is megérkeznek. Az ablakot a tálcaikonról nyithatja meg újra. Ezt itt módosíthatja: Beállítások → Asztali alkalmazás.';

  @override
  String get closeToTrayPromptQuit => 'Kilépés';

  @override
  String get closeToTrayPromptKeepRunning => 'Futtatás folytatása';

  @override
  String get trayStatusOffline => 'Offline';

  @override
  String get trayStatusReconnecting => 'Újracsatlakozás…';

  @override
  String trayStatusNeedsYou(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Önre vár',
      one: '$count Önre vár',
    );
    return '$_temp0';
  }

  @override
  String trayStatusWorking(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dolgozik',
      one: '$count dolgozik',
    );
    return '$_temp0';
  }

  @override
  String get trayStatusAllQuiet => 'Minden csendes';

  @override
  String trayTooltip(String status) {
    return 'Control Center · $status';
  }

  @override
  String trayMenuSpaceQuestions(String space, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kérdés',
      one: '$count kérdés',
    );
    return '$space · $_temp0';
  }

  @override
  String trayApprovalsWaiting(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count jóváhagyás vár',
      one: '$count jóváhagyás vár',
    );
    return '$_temp0';
  }

  @override
  String get trayMenuOpen => 'Control Center megnyitása';

  @override
  String get trayMenuSettings => 'Beállítások…';

  @override
  String get trayMenuQuit => 'Kilépés a Control Centerből';

  @override
  String get trayPanelNoWorkspace =>
      'Nyissa meg a Control Centert, és válasszon munkaterületet.';

  @override
  String get trayPanelOpenApp => 'Control Center megnyitása';

  @override
  String get trayPanelSettings => 'Asztali alkalmazás beállításai';

  @override
  String get trayPanelNeedsYou => 'Önre vár';

  @override
  String get trayPanelApprovals => 'Jóváhagyások';

  @override
  String get trayPanelSpaces => 'Terek';

  @override
  String get trayPanelNoSpaces => 'Még nincsenek terek.';

  @override
  String trayPanelAllSpaces(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Mind a(z) $count tér',
      one: 'Minden tér',
    );
    return '$_temp0';
  }

  @override
  String get trayPanelUsage => 'Használat';

  @override
  String get trayPanelSwitchWorkspace => 'Munkaterület váltása';

  @override
  String signInToProvider(String provider) {
    return 'Bejelentkezés: $provider';
  }

  @override
  String get linearConnectAutomation =>
      'Linear csatlakoztatása automatizáláshoz';

  @override
  String signInOpeningBrowser(String provider) {
    return '$provider megnyitása a böngészőben…';
  }

  @override
  String get signInFailedTitle => 'A bejelentkezés nem fejeződött be';

  @override
  String get signInReopenPage => 'Bejelentkezési oldal újbóli megnyitása';

  @override
  String get signInCodePrompt =>
      'Erősítse meg a böngészőjében, majd írja be a megjelenő kódot.';

  @override
  String get signInCodeMalformed =>
      'Ez nem bejelentkezési kódnak tűnik. A kódok 8 betűből és számjegyből állnak.';

  @override
  String get signInCodeDeepLinkHint =>
      'Ha a böngésző felajánlja a Control Center megnyitását, engedélyezd, és nem kell begépelned a kódot.';

  @override
  String signInSucceeded(String provider, String account) {
    return 'Bejelentkezve: $provider, $account néven';
  }

  @override
  String signInSucceededNoAccount(String provider) {
    return 'Bejelentkezve: $provider';
  }

  @override
  String get signInErrorExpired => 'Ez a bejelentkezés lejárt. Kezdd újra.';

  @override
  String signInErrorAccessDenied(String provider) {
    return 'A(z) $provider bejelentkezést megszakították vagy elutasították.';
  }

  @override
  String signInErrorScopeMismatch(String provider) {
    return 'A(z) $provider kevesebb engedélyt adott, mint amennyire a Control Centernek szüksége van. Jelentkezz be újra, és hagyd jóvá az összes engedélyt.';
  }

  @override
  String get signInErrorInvalidCode =>
      'Ez a kód nem ehhez a bejelentkezéshez tartozik. Ellenőrizd, és próbáld újra.';

  @override
  String get signInErrorTooManyCodes =>
      'Túl sok hibás kód. Indítsa újra a bejelentkezést.';

  @override
  String get signInErrorStaleRequest =>
      'Ez a bejelentkezés már nincs nyitva: megszakították, felhasználták vagy újabb váltotta fel. Indítsa újra.';

  @override
  String get signInErrorInvalidRequest =>
      'A szerver nem tudta beolvasni ezt a bejelentkezési kérést. Indítsa újra.';

  @override
  String get signInErrorRateLimited =>
      'Most túl sok kérés érkezett. Várjon egy kicsit, majd próbálja újra.';

  @override
  String signInErrorStoreFailed(String provider) {
    return 'A(z) $provider elfogadta a bejelentkezést, de a szerver nem tudta menteni. Próbálja újra.';
  }

  @override
  String signInErrorProviderUnavailable(String provider) {
    return 'A(z) $provider most nem válaszol. Próbáld újra néhány perc múlva.';
  }

  @override
  String signInErrorExchangeFailed(String provider) {
    return 'A(z) $provider elfogadta a bejelentkezést, de a szerver nem tudta befejezni. Próbáld újra.';
  }

  @override
  String signInErrorMisconfigured(String provider) {
    return 'A szerver $provider-alkalmazása hibásan van beállítva. Kérd meg a szerver tulajdonosát, hogy ellenőrizze: Beállítások → Szerver → Egyszeri bejelentkezés.';
  }

  @override
  String signInErrorNeedsSignIn(String provider) {
    return 'A(z) $provider bejelentkezésed lejárt. Jelentkezz be újra, hogy továbbra is a saját nevedben dolgozhass.';
  }

  @override
  String signInErrorNotInstalled(String provider) {
    return 'A(z) $provider-alkalmazás nincs telepítve ott, ahol szükség van rá. Telepítsd, majd próbáld újra.';
  }

  @override
  String get signInErrorTeamBoundElsewhere =>
      'Ez a Slack-munkaterület már egy másik Control Center-szerverhez csatlakozik.';

  @override
  String get signInErrorNotAdmin =>
      'Egy Slack-munkaterületet először csak annak egy adminisztrátora vagy tulajdonosa csatlakoztathat a Control Centerhez. Kérje meg valamelyiküket, hogy adja hozzá az alkalmazást.';

  @override
  String signInErrorSuspended(String provider) {
    return 'A(z) $provider-alkalmazás fel van függesztve. Szüntesd meg a felfüggesztést itt: $provider, majd próbáld újra.';
  }

  @override
  String get signInErrorInstallBlocked =>
      'A Control Center Connect letiltotta ezt a szervert. Fordulj a Connect-szervered üzemeltetőjéhez.';

  @override
  String get signInErrorUnknown =>
      'A bejelentkezés olyan okból hiúsult meg, amelyet a szerver nem jelzett. Próbáld újra.';

  @override
  String get signInPhishingTitle => 'A bejelentkezést nem innen indították';

  @override
  String get signInPhishingBody =>
      'Ezt a bejelentkezést nem ebből az alkalmazásból indították. Ha valaki elküldte neked ezt a linket, ne folytasd.';

  @override
  String get signInPhishingDetail =>
      'Semmi nem lett elküldve. Egy más által indított bejelentkezés befejezése az ő szerveréhez kapcsolná a fiókodat.';

  @override
  String signInRequiredTitle(String provider) {
    return '$provider bejelentkezés szükséges';
  }

  @override
  String signInRequiredBody(String provider) {
    return 'Ez a te nevedben fut itt: $provider, és nem vagy bejelentkezve. Jelentkezz be, majd próbáld újra.';
  }

  @override
  String signInRequiredBanner(String provider) {
    return 'Nem vagy bejelentkezve ide: $provider. Minden, amit itt teszel, a te nevedben fut, ezért előbb jelentkezz be.';
  }

  @override
  String signInUnavailable(String provider) {
    return 'A(z) $provider bejelentkezés még nincs beállítva ezen a szerveren.';
  }

  @override
  String get githubInstallations => 'GitHub-alkalmazás telepítései';

  @override
  String get githubInstallationsDescription =>
      'Hol van telepítve a GitHub-alkalmazás, azok a fiókok között, amelyekhez ennek a munkaterületnek a tárolói tartoznak.';

  @override
  String get githubInstallationsEmpty =>
      'A GitHub-alkalmazás egyetlen olyan fiókon sincs telepítve, amelyhez ennek a munkaterületnek a tárolói tartoznak.';

  @override
  String get githubInstallApp => 'GitHub-alkalmazás telepítése';

  @override
  String get githubInstallationSuspended => 'Felfüggesztve';

  @override
  String get linearAutomationTitle => 'Linear-automatizálás';

  @override
  String get linearAutomationHint =>
      'Lehetővé teszi, hogy a munkaterület ügynökei és folyamatai alkalmazásként, nem személyként dolgozzanak a Linearben. A munkaterület adminisztrátorai csatlakoztatják.';

  @override
  String linearAutomationConnectedAs(String account) {
    return 'Csatlakoztatva: $account';
  }

  @override
  String get connectModeHosted => 'A Control Center alkalmazásainak használata';

  @override
  String get connectModeHostedDisclosure =>
      'A bejelentkezések a Control Center Connecten keresztül futnak. A Connect minden bejelentkezést lepecsétel, hogy csak ez a szerver nyithassa meg, egyetlen tárolóra korlátozott GitHub-tokeneket ad ki, nem tárol tárolókulcsot, és soha nem kapja meg a forráskódodat.';

  @override
  String get connectModeOwn => 'Saját alkalmazások használata';

  @override
  String get connectModeOwnHint =>
      'Regisztrálja maga a GitHub-, Google- és Linear-alkalmazásokat a Beállítások → Szerver → Egyszeri bejelentkezés menüpontban, és csatlakoztassa az egyes munkaterületek saját Slack-alkalmazását a Munkaterület → Integrációk alatt, ahol a munkaterület saját alkalmazásokat vagy Connectet is választhat. A „GitHub-alkalmazás létrehozása” egy lépésben beállítja a GitHubot.';

  @override
  String get connectModeCustom => 'Egyéni Connect-szerver használata';

  @override
  String get connectModeCustomHint =>
      'A szervezeted saját Connect-szervert üzemeltet. A bejelentkezések oda futnak a Control Centeré helyett.';

  @override
  String get connectModeUnset => 'Még nincs beállítva';

  @override
  String get connectCustomUrlLabel => 'Connect-szerver URL-je';

  @override
  String get connectCustomUrlInvalid =>
      'Adj meg egy HTTPS-címet, például https://connect.example.com.';

  @override
  String get connectCustomUrlLoopbackHint =>
      'A sima HTTP csak az ezen a gépen futó Connectet éri el. Hálózaton mindenhez HTTPS-t használjon.';

  @override
  String get connectErrorHostedUnprovisioned =>
      'A Control Center hosztolt alkalmazásai ebben a buildben még nem érhetők el. Használj saját alkalmazásokat vagy egyéni Connect-szervert.';

  @override
  String get connectErrorSignature =>
      'A Connect konfigurációja nem ment át az aláírás-ellenőrzésen. A Connecten keresztüli bejelentkezések szünetelnek, amíg újra nem ellenőrizhető.';

  @override
  String get connectErrorRollback =>
      'A Connect régebbi konfigurációt adott, mint amit ez a szerver már látott, ezért elutasította. A Connecten keresztüli bejelentkezések szünetelnek.';

  @override
  String get connectErrorUnreachable =>
      'Ez a szerver most nem éri el a Connectet. Az azt használó bejelentkezések sikertelenek lesznek, amíg vissza nem tér.';

  @override
  String get connectErrorInstallBlocked =>
      'A Connect letiltotta a szerver telepítési azonosítóját. Fordulj a Connect-szervered üzemeltetőjéhez.';

  @override
  String get connectErrorPinsChanged => 'A Connect alkalmazásai megváltoztak';

  @override
  String get connectErrorProtocol =>
      'A Connect olyan módon válaszolt, amelyet ez a szerver nem ért. Frissítsd a szervert, vagy ellenőrizd a Connect URL-jét.';

  @override
  String get connectErrorUnknown =>
      'A Connect magyarázat nélkül jelzett hibát. Futtass tesztet az újrapróbáláshoz.';

  @override
  String get connectPinsConfirmHint =>
      'A Connect-szervered most más GitHub-, Google-, Linear- vagy Slack-alkalmazásokat nevez meg, mint amelyeket ez a szerver az első használatkor rögzített. Csak akkor bízz meg bennük, ha az üzemeltetője előre szólt erről.';

  @override
  String get connectConfirmPins => 'Új alkalmazások elfogadása';

  @override
  String get connectStale =>
      'A használt konfiguráció a vártnál régebbi. Futtass tesztet a frissítéséhez.';

  @override
  String get connectLaneSourceOwn => 'Saját alkalmazás';

  @override
  String get connectLaneSourceConnect => 'Connect';

  @override
  String get connectLaneSourceOff => 'Ki';

  @override
  String get connectTitle => 'Control Center Connect';

  @override
  String get connectDescription =>
      'Kinek az alkalmazásait használja ez a szerver a GitHubhoz, a Google Calendarhoz, a Linearhez, a Slackhez és a GIF-kereséshez.';

  @override
  String get connectFactMode => 'Bejelentkezési alkalmazások';

  @override
  String get connectHealthDown => 'Nem működik';

  @override
  String get connectLocked =>
      'Ezt a szerver környezetében lévő CC_CONNECT_URL határozza meg. Ott módosítsd, és indítsd újra a szervert.';

  @override
  String get connectLanesTitle => 'Hol fut az egyes bejelentkezés';

  @override
  String get connectLanesDescription =>
      'A saját alkalmazás a szolgáltatójánál mindig elsőbbséget élvez a Connecttel szemben.';

  @override
  String get connectServerGroup => 'Ez a szerver';

  @override
  String get connectInstallId => 'Telepítési azonosító';

  @override
  String get connectInstallIdHint =>
      'Azonosítja ezt a szervert a Connect felé. Add meg annak a szervezeti tulajdonosnak vagy Connect-üzemeltetőnek, aki kéri.';

  @override
  String get connectInstallIdEmpty =>
      'Akkor jön létre, amikor ez a szerver először használja a Connectet.';

  @override
  String get connectTestOk => 'A Connect működik.';

  @override
  String get connectRotateKey => 'Kulcs cseréje';

  @override
  String get connectRotateKeyTitle => 'Lecseréled a szerver Connect-kulcsát?';

  @override
  String get connectRotateKeyBody =>
      'A szerver új kulcsot és új telepítési azonosítót kap. A régi azonosító visszavonásra kerül a Connectnél: a régi azonosítóval lezárt bejelentkezések, és a régi kulcs ott már nem működnek, ezért mindenkinek, aki a Connecten keresztül jelentkezett be, újra be kell jelentkeznie. A már kiadott tokenek a lejáratukig működnek. Az Ön saját alkalmazásain keresztüli bejelentkezéseket ez nem érinti. Ha a Connect nem érhető el, semmi sem változik, és újra próbálkozhat.';

  @override
  String get connectRotateKeyDone =>
      'Kulcs lecserélve. Mindenkinek, aki a Connecten keresztül jelentkezett be, újra be kell jelentkeznie.';

  @override
  String get connectCliLabel => 'Terminálból';

  @override
  String get onboardingStepSignIn => 'Bejelentkezés';

  @override
  String get onboardingStepTickets => 'Jegyek';

  @override
  String get onboardingTicketsTitle => 'Hol tartja a jegyeit?';

  @override
  String get onboardingTicketsSubtitle =>
      'Tartsa a jegyeket a Control Centerben, vagy dolgozzon azokon, amelyek csapatának már megvannak a Linearban. A Linearral jelentkezzen be, hogy ott végzett munkáját az ön nevében végezzék el. Ezt később a Beállítások → Munkaterület → Integrációk menüpontban módosíthatja.';

  @override
  String get onboardingConnectTitle =>
      'Válaszd ki, hogyan jelentkeznek be az emberek';

  @override
  String get onboardingConnectSubtitle =>
      'A Control Center az egyes szolgáltatóknál regisztrált alkalmazásokon keresztül működik együtt a GitHubbal, a Google Calendarral, a Linearrel, a Slackkel és a GIF-kereséssel. Válaszd ki, kinek az alkalmazásait használja ez a szerver. Később módosíthatod itt: Beállítások → Szerver → Egyszeri bejelentkezés.';

  @override
  String get onboardingConnectOwnNext =>
      'Hozz létre most egy GitHub-alkalmazást ehhez a szerverhez, vagy add hozzá később az alkalmazásaidat itt: Beállítások → Szerver → Egyszeri bejelentkezés.';

  @override
  String get providerServiceApiKey => 'Szolgáltatási API-kulcs';

  @override
  String get providerAppPartial => 'A beállítás nincs kész';

  @override
  String providerAppMissingFields(String fields) {
    return 'Még hiányzik: $fields. Amíg minden mező nincs kitöltve, a szolgáltató bejelentkezéseit a rendszer elutasítja, ahelyett hogy a Connecten keresztül irányítaná.';
  }

  @override
  String get providerAppsGroupSignInLinearDescription =>
      'Az ügyfél-azonosító jelentkezteti be a tagokat. A szolgáltatási API-kulccsal ez a szerver önállóan olvashat és írhat a Linearben.';

  @override
  String get providerCallbackUrls => 'Visszahívási URL-ek';

  @override
  String get providerCallbackUrlHint =>
      'Pontosan így regisztráld a szolgáltatónál.';

  @override
  String get providerAppCreateGitHubTitle => 'GitHub-alkalmazás létrehozása';

  @override
  String get providerAppCreateGitHubHint =>
      'A GitHub regisztrál egy alkalmazást a megfelelő engedélyekkel és visszahívással, majd átadja a hitelesítő adatait ennek a szervernek. Semmit sem kell kézzel másolni.';

  @override
  String get providerAppCreateGitHub => 'Saját GitHub-alkalmazás létrehozása';

  @override
  String get providerAppCreateGitHubOrg => 'Szervezet (nem kötelező)';

  @override
  String get providerAppCreateGitHubOrgHint =>
      'Hagyd üresen, ha a saját GitHub-fiókod alatt szeretnéd létrehozni az alkalmazást. Szervezet alatt csak a szervezet tulajdonosa hozhatja létre.';

  @override
  String get providerAppSignInReady => 'Az emberek be tudnak jelentkezni.';

  @override
  String get chatLinkWaiting => 'Várakozás a közvetlen üzenetére…';

  @override
  String chatLinkClaimTitle(String provider) {
    return 'Ez az Ön $provider-fiókja?';
  }

  @override
  String chatLinkClaimBody(String provider) {
    return 'Ez a fiók küldte el a kódját a botnak. Csak akkor erősítse meg, ha az Öné: az összekapcsolás után mindaz, amit a(z) $provider felületen küld, az Ön nevében jár el ebben a munkaterületben.';
  }

  @override
  String get chatLinkDecline => 'Elutasítás';

  @override
  String chatLinkDeclined(String provider) {
    return 'Semmi sem lett összekapcsolva. Kérjen új kódot, ha még mindig össze szeretné kapcsolni a(z) $provider-fiókját.';
  }

  @override
  String get chatLinkNewCode => 'Új kód kérése';

  @override
  String signInAddControlCenter(String provider) {
    return 'A Control Center hozzáadása ide: $provider';
  }

  @override
  String signInAddedControlCenter(String workspace) {
    return 'A Control Center hozzá lett adva ehhez: $workspace';
  }

  @override
  String chatSharedAppHint(String provider) {
    return 'Telepíti a közös Control Center-alkalmazást a(z) $provider-munkaterületére. Nem kell alkalmazást létrehozni, sem tokent beilleszteni.';
  }

  @override
  String chatAddToProvider(String provider) {
    return 'Hozzáadás ide: $provider';
  }

  @override
  String get chatSharedAppConnected =>
      'A közös Control Center-alkalmazáson fut, így itt nincs kezelendő token vagy botbeállítás.';

  @override
  String get chatTicketDraftsTitle => 'Csevegésből készült jegyvázlatok';

  @override
  String get chatTicketDraftsDescription =>
      'A vázlat csak akkor lesz jegy a backlogban, ha itt létrehozza. A félbehagyott vázlatok egy nap után törlődnek.';

  @override
  String chatTicketDraftFrom(String provider) {
    return 'Forrás: $provider';
  }

  @override
  String get chatTicketDraftCreate => 'Jegy létrehozása';

  @override
  String chatTicketDraftCreated(String key) {
    return 'Létrehozva: $key';
  }

  @override
  String workspaceProviderAppMissingFields(String fields) {
    return 'Még hiányzik: $fields. Amíg minden mező nincs kitöltve, ez a szolgáltató ki van kapcsolva ebben a munkaterületen. Nem tér vissza a szerver alkalmazásához.';
  }

  @override
  String get workspaceProviderAppClientChangeHint =>
      'Az alkalmazás módosítása kijelentkezteti a munkaterület összes tagját. Az új alkalmazással kell újra bejelentkezniük.';

  @override
  String get workspaceProviderAppKlipyKey => 'Alkalmazáskulcs';

  @override
  String get workspaceProviderAppKlipyHint =>
      'A GIF-keresés ebben a munkaterületen ezt a kulcsot használja.';

  @override
  String get settingsWorkspaceIntegrations => 'Integrációk';

  @override
  String get settingsWorkspaceIntegrationsDescription =>
      'Ebben a munkaterületen a kódtárhely, a feladatok, a naptár, a csevegés és a GIF-keresés, valamint az, hogy mely alkalmazásokon keresztül jelentkeznek be.';

  @override
  String get workspaceConnectDescription =>
      'Mely alkalmazásokat használja ez a munkaterület a GitHubhoz, a Google Naptárhoz, a Linearhoz, a Slackhez és a GIF-kereséshez. Ha egy rendszergazda mást nem választ, ez a szerver határozza meg.';

  @override
  String get workspaceConnectModeInherit => 'Mint ez a szerver';

  @override
  String get workspaceConnectInheritHosted =>
      'Ez a szerver a Control Center alkalmazásait használja.';

  @override
  String workspaceConnectInheritCustom(String url) {
    return 'Ez a szerver a Connect-szervert használja itt: $url.';
  }

  @override
  String get workspaceConnectInheritOwn =>
      'Ez a szerver saját alkalmazásait használja.';

  @override
  String get workspaceConnectInheritUnset =>
      'A szerver tulajdonosa még nem választott, ezért a szerver saját alkalmazásai érvényesek.';

  @override
  String get workspaceConnectOwnHint =>
      'Csak ennek a munkaterületnek az alkalmazásai használatosak. Mindegyiket adja hozzá lent, a szolgáltatója mellé. Az alkalmazás nélküli szolgáltató itt ki van kapcsolva; a szerver alkalmazásai és a Connect nem használatosak helyette.';

  @override
  String get workspaceConnectCustomUrlHint =>
      'Csak HTTPS. A privát vagy helyi hálózaton lévő címek elutasításra kerülnek.';

  @override
  String get workspaceConnectLocked =>
      'A szerver környezetében lévő CC_CONNECT_URL határozza meg, hová mennek a bejelentkezések, ezért ez a munkaterület nem választhat saját Connect-szervert. Követheti ezt a szervert, vagy használhatja saját alkalmazásait.';

  @override
  String get workspaceConnectSwitchTitle =>
      'Átváltja a munkaterület bejelentkezési alkalmazásait?';

  @override
  String get workspaceConnectSwitchBody =>
      'A munkaterület minden tagjának újra be kell jelentkeznie a GitHubba, a Linearba és a Google Naptárba az új alkalmazásokon keresztül. A jelenlegi alkalmazásokkal végzett bejelentkezések itt megszűnnek működni.';

  @override
  String get workspaceConnectSwitchAction => 'Alkalmazások váltása';

  @override
  String get workspaceConnectLanesDescription =>
      'A fenti választást követi. Egy szolgáltató soha nem tér vissza másik alkalmazásra.';

  @override
  String get workspaceConnectLaneWorkspaceOwn => 'A munkaterület alkalmazása';

  @override
  String get workspaceConnectLaneServerOwn => 'A szerver alkalmazása';

  @override
  String get workspaceGitHubAppTitle => 'GitHub-alkalmazás';

  @override
  String get workspaceGitHubAppOwnDescription =>
      'Ennek a munkaterületnek a saját alkalmazása jár el a tárolói nevében, és jelentkezteti be a tagokat. Soha nem tér vissza a szerver alkalmazásához vagy a Connecthez.';

  @override
  String get workspaceGitHubAppSharedDescription =>
      'Ez a munkaterület a bejelentkezési alkalmazásai által biztosított GitHub-alkalmazást használja. Telepítse arra a fiókra, amelyhez a tárolói tartoznak.';

  @override
  String get workspaceGitHubAppActingTitle =>
      'Ennek a munkaterületnek nevében jár el';

  @override
  String get workspaceGitHubAppActingDescription =>
      'Az alkalmazás botja kommentel, átnéz és szavazást indít a pull requestekben ennek a munkaterületnek a tárolóiban.';

  @override
  String workspaceOwnAppTitle(String provider) {
    return '$provider-alkalmazás';
  }

  @override
  String workspaceOwnAppDescription(String provider) {
    return 'Az ebben a munkaterületen lévő $provider-bejelentkezések és -kérések kizárólag ezt az alkalmazást használják.';
  }

  @override
  String get workspaceGifsTitle => 'GIF-ek';

  @override
  String get workspaceGifsSourceWorkspaceOwn =>
      'A GIF-keresés ennek a munkaterületnek a Klipy-kulcsát használja.';

  @override
  String get workspaceGifsSourceServerOwn =>
      'A GIF-keresés ennek a szervernek a Klipy-kulcsát használja.';

  @override
  String get workspaceGifsSourceConnect =>
      'A GIF-keresés a Control Center Connecten keresztül működik.';

  @override
  String get workspaceGifsSourceOff =>
      'A GIF-keresés ki van kapcsolva ebben a munkaterületen.';

  @override
  String openOnForge(String forge) {
    return 'Megnyitás itt: $forge';
  }

  @override
  String prFilesTruncatedNotice(String forge, int count) {
    return 'Az első $count fájl látható. A(z) $forge a többit nem listázza.';
  }

  @override
  String get connectForgeToLoadPrs =>
      'Csatlakoztasson egy kódtárhelyet a pull requestek betöltéséhez';

  @override
  String get connectForgeHint =>
      'Csatlakoztassa a GitHubot, GitLabot vagy Bitbucketet itt: Beállítások → Ön → Profil';

  @override
  String get addForgeRepoPrompt =>
      'Adjon hozzá legalább egy GitHubon, GitLabon vagy Bitbucketen lévő tárolót a pull requestek megtekintéséhez';

  @override
  String get composePrNoForgeRepo => 'Nincs kiválasztva tárhelyen lévő tároló';

  @override
  String get composePrNoForgeRepoHint =>
      'Válasszon egy munkaterületet, amelyben van GitHubon, GitLabon vagy Bitbucketen lévő tároló, hogy pull requestet nyisson.';

  @override
  String composePrForgeNotConnected(String forge) {
    return 'Csatlakoztassa ezt: $forge, hogy pull requestet nyisson ebben a tárolóban';
  }

  @override
  String connectionNeedsSignInAs(String provider, String account) {
    return 'A(z) $provider bejelentkezésed ($account) lejárt. Jelentkezz be újra.';
  }

  @override
  String get connectionPaused =>
      'Szüneteltetve: a munkaterület bejelentkezési szolgáltatása megváltozott';

  @override
  String connectionUnreachable(String provider) {
    return 'A(z) $provider most nem érhető el. Újrapróbálkozás folyamatban.';
  }

  @override
  String get forgeSignInBannerPausedBody =>
      'A bejelentkezésed megmarad, és újra működik, amint a szolgáltatás visszatér. A munkaterület egyik adminja az Integrációk alatt ellenőrizheti a bejelentkezés beállítását.';

  @override
  String get signInErrorAttemptUnknown =>
      'A szerver újraindult. Kezdd újra a bejelentkezést.';

  @override
  String signInUnavailableNotConfigured(String provider) {
    return 'A(z) $provider bejelentkezés nincs beállítva ehhez a munkaterülethez.';
  }

  @override
  String signInUnavailableMisconfigured(String provider, String error) {
    return 'A(z) $provider bejelentkezés hibásan van beállítva: $error';
  }

  @override
  String signInUnavailableOwnAppMissing(String provider) {
    return 'Ez a munkaterület saját alkalmazásokat használ, de nincs $provider-alkalmazása.';
  }

  @override
  String signInUnavailableConnectUnprovisioned(String provider) {
    return 'Ez a build nem tudja ellenőrizni a Control Center Connectet, ezért a(z) $provider bejelentkezés ki van kapcsolva.';
  }

  @override
  String get signInUnavailableConnectPinsPending =>
      'A munkaterület bejelentkezési szolgáltatása megváltoztatta az azonosságát. Egy adminnak meg kell erősítenie.';

  @override
  String get signInUnavailableConnectUnreachable =>
      'A munkaterület bejelentkezési szolgáltatása most nem érhető el.';

  @override
  String get signInUnavailableConnectUrlInvalid =>
      'A munkaterület bejelentkezési szolgáltatásának címe hiányzik vagy érvénytelen.';

  @override
  String get signInUnavailableBlockedByEnvironment =>
      'A szerver üzemeltetője rögzítette a bejelentkezési szolgáltatást, ezért a munkaterület saját választása nem érvényes.';

  @override
  String signInUnavailableLaneNotOffered(String provider) {
    return 'A munkaterület bejelentkezési szolgáltatása nem kínálja a(z) $provider szolgáltatást.';
  }

  @override
  String get signInOpenIntegrations => 'Integrációk megnyitása';

  @override
  String get signInOpenServerSettings =>
      'Bejelentkezési beállítások megnyitása';

  @override
  String forgeTokenRequiredBody(String provider) {
    return 'Ez a te nevedben fut a(z) $provider szolgáltatásban, és nem adtál meg tokent. Adj meg egyet, majd próbáld újra.';
  }

  @override
  String disconnectProviderTitle(String provider) {
    return 'Leválasztod: $provider?';
  }

  @override
  String disconnectProviderBody(String provider) {
    return 'A(z) $provider tárolóin való munkához újra csatlakoztatnod kell.';
  }

  @override
  String disconnectScopeWorkspaceBody(String provider) {
    return 'Ez csak ebben a munkaterületben választja le a(z) $provider szolgáltatást. A többi munkaterület megtartja a saját kapcsolatát.';
  }

  @override
  String disconnectScopeGlobalBody(String provider) {
    return 'Ez minden olyan munkaterületben leválasztja a(z) $provider szolgáltatást, amely ezt a kapcsolatot használja.';
  }

  @override
  String disconnectedFromWorkspace(String provider) {
    return '$provider leválasztva erről a munkaterületről';
  }

  @override
  String disconnectedFromAllWorkspaces(String provider) {
    return '$provider leválasztva minden munkaterületről';
  }

  @override
  String repoAccessInstallTitle(String owner) {
    return 'Telepítsd a GitHub Appot ide: $owner';
  }

  @override
  String repoAccessInstallBody(String repos) {
    return 'Az automatizálás addig nem éri el ezeket: $repos, amíg az alkalmazás nincs ott telepítve.';
  }

  @override
  String repoAccessSelectTitle(String repos) {
    return 'Add hozzá a GitHub App tárolóihoz: $repos';
  }

  @override
  String get repoAccessSelectBody =>
      'Az alkalmazás telepítve van ezen a fiókon, de még nem látja ezeket a tárolókat.';

  @override
  String get repoAccessChooseRepos => 'Tárolók kiválasztása';

  @override
  String get repoAccessSuspendedTitle =>
      'A GitHub App telepítése fel van függesztve';

  @override
  String repoAccessSuspendedBody(String repos) {
    return 'Az automatizálás szünetel ezekben: $repos, amíg a fiók egyik tulajdonosa folytatja a telepítést a GitHubon.';
  }

  @override
  String get repoAccessAutomationPausedTitle => 'Az automatizálás szünetel';

  @override
  String repoAccessOwnerCannotSeeBody(String repos) {
    return 'A munkaterület automatizálásáért felelős személy már nem látja ezeket: $repos, ezért ott semmi sem fut a nevében.';
  }

  @override
  String repoAccessOwnerNotSignedInBody(String repos) {
    return 'A munkaterület automatizálásáért felelős személy nincs bejelentkezve a forge-ba, ezért az automatizálás ezekben: $repos vár, amíg be nem jelentkezik.';
  }

  @override
  String repoAccessTransient(String repos) {
    return 'Nem sikerült ellenőrizni a hozzáférést ezekhez: $repos. Újrapróbálkozás folyamatban.';
  }

  @override
  String repoAccessAskAdmins(String admins) {
    return 'Kérd meg őket a javításra: $admins.';
  }

  @override
  String get repoAccessAskAnAdmin =>
      'Kérd meg a munkaterület egyik adminját a javításra.';

  @override
  String hiddenReposSignIn(int count, String forge) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Jelentkezz be ide: $forge, hogy további $count tároló pull requestjeit is lásd',
      one:
          'Jelentkezz be ide: $forge, hogy további 1 tároló pull requestjeit is lásd',
    );
    return '$_temp0';
  }

  @override
  String hiddenReposNoForgeAccess(int count, String forge) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tároló rejtve van, mert a(z) $forge-fiókod nem látja őket',
      one: '1 tároló rejtve van, mert a(z) $forge-fiókod nem látja',
    );
    return '$_temp0';
  }

  @override
  String hiddenReposNoGrant(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count tároló rejtve van, mert ebben a munkaterületben nincs hozzájuk hozzáférésed',
      one:
          '1 tároló rejtve van, mert ebben a munkaterületben nincs hozzá hozzáférésed',
    );
    return '$_temp0';
  }

  @override
  String hiddenReposChecking(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'A hozzáférésed ellenőrzése további $count tárolóhoz…',
      one: 'A hozzáférésed ellenőrzése további 1 tárolóhoz…',
    );
    return '$_temp0';
  }

  @override
  String get repoLinkAccessWarningsTitle =>
      'Összekapcsolva, de az automatizálás még nem ér el mindent';

  @override
  String get githubInstallOnAnotherOrganization =>
      'Telepítés másik szervezetben';

  @override
  String get forgeTokenEmailLabel => 'Az Atlassian-fiók e-mail-címe';

  @override
  String get forgeTokenEmailInvalid =>
      'Add meg az Atlassian-fiókod e-mail-címét.';

  @override
  String get forgeTokenApiTokenLabel => 'API-token';

  @override
  String get forgeTokenBitbucketHint =>
      'A Bitbucket API-tokenek az őket létrehozó Atlassian-fiók e-mail-címével együtt működnek.';

  @override
  String get automationTokensTitle => 'Automatizálási tokenek';

  @override
  String get automationTokensRepoHint =>
      'A GitLabon és a Bitbucketen futó háttérmunka, például a pull requestek frissítése, az MI-áttekintési megjegyzések és a senki által nem kért merge requestek, egy bot hozzáférési tokenjét használja, soha nem egy személyét. A tároló saját tokenje elsőbbséget élvez a munkaterületével szemben.';

  @override
  String get automationTokensWorkspaceHint =>
      'A munkaterület minden olyan GitLab- vagy Bitbucket-tárolójához, amelynek nincs saját automatizálási tokenje. Az ottani háttérmunka e token botjaként jelenik meg.';

  @override
  String get automationTokenNone =>
      'Nincs token. Az automatizálás itt szünetel.';

  @override
  String get automationTokenFromWorkspace =>
      'A munkaterület tokenjét használja';

  @override
  String automationTokenActsAs(String name) {
    return '$name nevében jár el';
  }

  @override
  String get automationTokenStored => 'Hozzáférési token hozzáadva';

  @override
  String get automationTokenRejected =>
      'A platform elutasította ezt a tokent. Cseréld le.';

  @override
  String automationTokenDialogTitle(String forge) {
    return '$forge automatizálási token';
  }

  @override
  String get automationTokenGitLabHint =>
      'Illessz be egy projekt- vagy csoport-hozzáférési tokent. Szüksége van a read_api és read_repository jogra; megjegyzésekhez, merge requestekhez és pusholáshoz add hozzá az api és write_repository jogot. A GitLab a munkáját a token botjaként mutatja.';

  @override
  String get automationTokenBitbucketHint =>
      'Illessz be egy tároló-, projekt- vagy munkaterület-hozzáférési tokent tárolóolvasási joggal, valamint pull request írási joggal a megjegyzésekhez és pull requestekhez. A saját API-tokened az Ön → Profil alatt érhető el, nem itt.';

  @override
  String automationTokenUnreadable(String repos) {
    return 'A token elmentve, de nem tudja olvasni ezt: $repos. Az automatizálás ott szünetel.';
  }

  @override
  String get automationTokenRemoveTitle =>
      'Eltávolítod az automatizálási tokent?';

  @override
  String get automationTokenRemoveBody =>
      'Az erre a tokenre épülő automatizálás szünetel, amíg nem adsz hozzá egy másikat.';

  @override
  String automationTokenWorkspaceTarget(String forge) {
    return 'Minden saját token nélküli $forge-tároló';
  }

  @override
  String repoAccessAutomationTokenMissingBody(String repos) {
    return 'Egyetlen automatizálási token sem tudja olvasni ezt: $repos, ezért az ottani háttérmunka szünetel.';
  }

  @override
  String get settingsCommitsDescription =>
      'Az Ön által indított munkák commitjai az Ön nevét viselik. Válassza ki, kik kapjanak még jóváírást, és hogy a forge-ok ellenőrzöttként jelöljék-e az Ön commitjait.';

  @override
  String get settingsCommitAuthorshipSection => 'Szerzőség';

  @override
  String get settingsCommitAuthorshipYoursLabel => 'Ön által indított munkák';

  @override
  String get settingsCommitAuthorshipYoursBody =>
      'Ön a szerző és a committer, azzal az e-mail-címmel, amelyet a forge ellenőrzött az Ön bejelentkezéséhez. Ide tartoznak az ügynökökkel folytatott csevegések, az Ön által indított folyamatok és a szerkesztőben készített commitok.';

  @override
  String get settingsCommitAuthorshipBotLabel => 'Automatizált futtatások';

  @override
  String get settingsCommitAuthorshipBotBody =>
      'Az ütemezés vagy webhook által indított futtatások a bot nevében commitolnak, és soha nincsenek aláírva.';

  @override
  String get settingsCommitAuthorshipSignInNote =>
      'Amíg nincs bejelentkezve egy forge-ba a munkaterületen, az Ön futtatásai ott a bot nevében commitolnak.';

  @override
  String get settingsCoauthorCreditTitle =>
      'A Control Center megjelölése társszerzőként';

  @override
  String get settingsCoauthorCreditDescription =>
      'Az Ön commitjai társszerzőként megnevezik a Control Center-t (@usectrl), az Ön által beállított automatizált futtatások pedig Önt. Ha ki van kapcsolva, egyik sor sem kerül hozzáadásra.';

  @override
  String get settingsCoauthorCreditWorkspaceOverride =>
      'A munkaterület beállítása felülírja a személyes választásodat. A beállításod megmarad, de itt nem érvényesül.';

  @override
  String get settingsCoauthorCreditLoading =>
      'Hozzárendelési beállítások betöltése…';

  @override
  String get settingsWorkspaceCoauthorCreditTitle => 'Társszerzői jóváírás';

  @override
  String get settingsWorkspaceCoauthorCreditDescription =>
      'Hogy a commitok tartalmaznak-e társszerzői sorokat: a Control Center a tagok saját commitjain, és azok a tagok, akik beállítottak egy automatizált futtatást, annak commitjain. Az itt megadott választás felülírja minden tag saját beállítását.';

  @override
  String get settingsWorkspaceCoauthorCreditInherit =>
      'Az egyes tagok beállításának használata';

  @override
  String get settingsWorkspaceCoauthorCreditAlways =>
      'Társszerzői jóváírás mindig hozzáadása';

  @override
  String get settingsWorkspaceCoauthorCreditNever =>
      'Társszerzői jóváírás soha ne kerüljön hozzáadásra';

  @override
  String get settingsCommitSigningSection => 'Ellenőrzött commitok';

  @override
  String get settingsCommitSigningStatusOn => 'Aláírás';

  @override
  String get settingsCommitSigningStatusOff => 'Nincs aláírás';

  @override
  String get settingsCommitSigningIntro =>
      'Ez a szerver az Ön saját kulcsával képes aláírni a commitjait, így a GitHub és a GitLab ellenőrzöttként jeleníti meg őket. Addig semmi sem kerül aláírásra, amíg nem hoz létre kulcsot.';

  @override
  String get settingsCommitSigningCreate => 'Aláírókulcs létrehozása';

  @override
  String get settingsCommitSigningCreated =>
      'Aláírókulcs létrehozva. Adja hozzá a forge-fiókjához.';

  @override
  String get settingsCommitSigningPublicKeyLabel => 'Nyilvános kulcs';

  @override
  String get settingsCommitSigningKeyCopied => 'A nyilvános kulcs másolva';

  @override
  String get settingsCommitSigningFingerprintLabel => 'Ujjlenyomat';

  @override
  String get settingsCommitSigningCreatedLabel => 'Létrehozva';

  @override
  String get settingsCommitSigningAddTitle => 'Adja hozzá a forge-fiókjához';

  @override
  String get settingsCommitSigningAddDescription =>
      'A commit csak akkor jelenik meg ellenőrzöttként, ha a munkaterületen emellett a forge-ba is be van jelentkezve, így a forge igazolja az e-mail-címét.';

  @override
  String get settingsCommitSigningGitHubSteps =>
      'Settings → SSH and GPG keys → New SSH key. A Key type mezőt állítsa Signing Key-re.';

  @override
  String get settingsCommitSigningGitLabSteps =>
      'Preferences → SSH Keys. A Usage type mezőt állítsa Signing-re.';

  @override
  String get settingsCommitSigningBitbucketSteps =>
      'A commitok a Bitbucketen nincsenek aláírva. Ne adja hozzá ezt a kulcsot a Bitbucket-fiókjához: ott az SSH-kulcs egyben bejelentkezést is jelent.';

  @override
  String get settingsCommitSigningUnsupported => 'Nem támogatott';

  @override
  String get settingsCommitSigningTrustTitle => 'Amit megbízik';

  @override
  String get settingsCommitSigningTrustPrivate =>
      'A privát kulcs soha nem hagyja el ezt a szervert.';

  @override
  String get settingsCommitSigningTrustControl =>
      'Aki a szervert irányítja, az Ön nevében írhat alá commitokat mindaddig, amíg a kulcs a forge-fiókjában van.';

  @override
  String get settingsCommitSigningTrustVerified =>
      'A GitHubon a már ellenőrzöttként megjelenő commitok a kulcs eltávolítása után is ellenőrzöttek maradnak.';

  @override
  String get settingsCommitSigningDelete => 'Kulcs törlése';

  @override
  String get settingsCommitSigningDeleteTitle => 'Törli az aláírókulcsát?';

  @override
  String get settingsCommitSigningDeleteBody =>
      'A commitjai mostantól nincsenek aláírva. A kulcs addig marad a forge-fiókjain, amíg ott el nem távolítja.';

  @override
  String get settingsCommitSigningDeleted => 'Aláírókulcs törölve';

  @override
  String settingsCommitSigningLoadFailed(String error) {
    return 'Nem sikerült betölteni az aláírókulcsát: $error';
  }

  @override
  String get accountProfileTitle => 'Profil';

  @override
  String get accountProfileDescription =>
      'Ki Ön minden munkaterületen, és saját kódtárhely-, jegykezelési, naptár- és csevegési fiókjai.';

  @override
  String get accountSectionTitle => 'Fiók';

  @override
  String get accountSectionDescription =>
      'A felhasználóneve és a neve követi Önt minden munkaterületen. Egy munkaterületen más név vagy e-mail-cím jelenhet meg: ezt a Munkaterület → Profil és identitás menüpontban állíthatja be.';

  @override
  String accountLoadFailed(String error) {
    return 'Nem sikerült betölteni a profilját: $error';
  }

  @override
  String get accountDisplayNameHint =>
      'A név, amelyet mások az üzeneteiben és átnézéseiben látnak.';

  @override
  String get accountDisplayNameRequired => 'Adjon meg megjelenítendő nevet.';

  @override
  String get accountFieldCannotBeCleared =>
      'Ez módosítható, de eltávolítani nem lehet.';

  @override
  String get accountAvatarLabel => 'Kép';

  @override
  String get accountAvatarHint =>
      'Egy négyzet alakú kép hivatkozása, https://-sel kezdve.';

  @override
  String get accountAvatarInvalid =>
      'Használjon https://-sel kezdődő hivatkozást.';

  @override
  String get usernameLabel => 'Felhasználónév';

  @override
  String get usernameRule =>
      '2–32 kisbetű, számjegy, pont, kötőjel vagy aláhúzás. Az emberek ezzel említik meg Önt.';

  @override
  String get usernameAvailable => 'Elérhető.';

  @override
  String usernameAvailableAs(String username) {
    return 'Elérhető. Így lesz mentve: $username.';
  }

  @override
  String get usernameInvalid =>
      'Használjon 2–32 kisbetűt, számjegyet, „.”, „_” vagy „-” karaktert, betűvel vagy számjeggyel kezdve és végezve.';

  @override
  String get usernameReserved => 'Ez a felhasználónév fenntartott.';

  @override
  String get usernameTaken => 'Ez a felhasználónév foglalt.';

  @override
  String get usernameCheckFailed =>
      'Most nem lehet ellenőrizni ezt a nevet. Még menthet; a szerver dönt.';

  @override
  String get linkedAccountsTitle => 'Csatlakoztatott fiókok';

  @override
  String get linkedAccountsIdentityProvider => 'Identitásszolgáltató';

  @override
  String get linkedAccountStatusNeedsSignIn => 'Bejelentkezés szükséges';

  @override
  String get linkedAccountStatusPaused => 'Szüneteltetve';

  @override
  String get linkedAccountStatusUnreachable => 'Nem elérhető';

  @override
  String get ssoIdentityDescription =>
      'Az identitásszolgáltató, amelyen keresztül a fiókja bejelentkezik. A szervert üzemeltető személy kezeli.';

  @override
  String get settingsAccountsDescription =>
      'A fiókok, amelyeket saját magának csatlakoztat. A Control Center ezeken keresztül az Ön nevében jár el, a változtatások csak Önt érintik.';

  @override
  String get accountReachServer =>
      'Ezen a szerveren minden munkaterületen használatos.';

  @override
  String accountReachWorkspace(String workspace) {
    return 'Csak a(z) $workspace munkaterületen használatos.';
  }

  @override
  String forgeReachGitHubOwnApp(String workspace) {
    return 'A GitHub csak a(z) $workspace munkaterületen használatos, amelynek saját bejelentkezési alkalmazásai vannak. A GitLab és a Bitbucket ezen a szerveren minden munkaterületen használatos.';
  }

  @override
  String get yourAccountLabel => 'Az Ön fiókja';

  @override
  String yourAccountEntry(String provider, String detail) {
    return '$provider: $detail';
  }

  @override
  String yourAccountLineSemantics(String status) {
    return 'Az Ön fiókja: $status. Ezt nyitja meg: Ön → Profil.';
  }

  @override
  String get yourForgeAccountNone => 'Nincs csatlakoztatott kódtárhely-fiók';

  @override
  String yourAccountNotConnected(String provider) {
    return 'Nincs csatlakoztatott $provider-fiók';
  }

  @override
  String yourChatAccountNotLinked(String provider) {
    return 'Nincs összekapcsolt $provider-fiók';
  }

  @override
  String get demoUnavailableAccount =>
      'A demóban Ön átmeneti vendég, ezért nincs fiók, amelyet módosíthatna: sem felhasználónév, sem profil, sem csatlakoztatott fiók.';

  @override
  String get onboardingStepYou => 'Ön';

  @override
  String get onboardingYouTitle => 'Válassza ki a felhasználónevét';

  @override
  String get onboardingYouSubtitle =>
      'A felhasználóneve az, ahogyan az emberek megemlítik, és ez alapján lesz megjelölve a munkája. Később a Beállítások → Ön → Profil menüpontban módosíthatja a felhasználónevét és a megjelenítendő nevét.';

  @override
  String get onboardingWorkspaceSubtitle =>
      'Nevezd el az első munkaterületedet: egy projektet, csapatot vagy kezdeményezést. Most adhatsz hozzá logót, a tárolókat később a Beállítások → Munkaterület → Tárolók alatt kapcsolhatod hozzá.';

  @override
  String get onboardingSandboxSubtitle =>
      'Az ügynökök homokozóban futnak, így nem férhetnek hozzá a gép többi részéhez. Most kihagyhatod, és később a Beállítások → Szerver → Homokozó alatt kapcsolhatod be.';

  @override
  String get onboardingVoiceSubtitle =>
      'Válassz beszédmodellt, és telepítsd, hogy üzeneteket diktálhass a szerkesztőbe. A Parakeet TDT v3, az ajánlott modell, gyors és többnyelvű, és a szerveren fut. Ezt most kihagyhatod, és később a Beállítások → Szerver → Hang- és megbeszélésmodellek alatt kapcsolhatod be.';

  @override
  String signInErrorAccountAlreadyBound(String provider) {
    return 'Ez a(z) $provider-fiók már másik személyhez van csatlakoztatva ezen a szerveren. Jelentkezzen be egy másik $provider-fiókkal.';
  }

  @override
  String forgeTokenExpiresOn(String date) {
    return 'A token lejár: $date';
  }

  @override
  String forgeTokenExpiredOn(String date) {
    return 'A token lejárt: $date. Illessze be az újat, hogy tovább működjön.';
  }

  @override
  String personTokenUnreachable(String forge) {
    return 'A(z) $forge nem érhető el a token ellenőrzéséhez. Próbálja újra egy pillanat múlva.';
  }

  @override
  String personTokenRejected(String forge) {
    return 'A(z) $forge nem fogadja el ezt a tokent. Ellenőrizze, hogy mindent átmásolt-e, és hogy nem vonták-e vissza.';
  }

  @override
  String personTokenWrongKind(String forge) {
    return 'Ez nem személyes token. Személyes hozzáférési tokent illesszen be a saját $forge-fiókjából, ne projekt-, csoport-, munkaterület- vagy botos tokent.';
  }

  @override
  String personTokenNarrowScope(String scope) {
    return 'Ebből a tokenből hiányzik a(z) $scope hatókör, amely az átnézéshez és a kommentekhez szükséges. Hozzon létre olyat, amelyikben megvan.';
  }

  @override
  String get personTokenExpired =>
      'Ez a token lejárt. Hozzon létre egy újat, és illessze be ide.';

  @override
  String get settingsCommitSigningTrustAgents =>
      'Az Ön által indított ügynökök bármely tárolóban, ahol dolgoznak, az Ön nevében aláírt commitokat készíthetnek. Ha itt törli a kulcsot, ez azonnal leáll: a már futó futtatások további semmit nem írnak alá.';

  @override
  String connectRotateKeyFailed(String error) {
    return 'A kulcs nem lett cserélve, és semmi sem változott: $error Próbálja újra.';
  }

  @override
  String get noWorkspaceInviteTitle => 'Még nincs munkaterületen';

  @override
  String get noWorkspaceInviteBody =>
      'Egy munkaterület-adminisztrátornak meg kell hívnia Önt, vagy a szerver tulajdonosa létrehozhat Önnek egy munkaterületet. Amint hozzáadják, itt meg fog nyílni.';

  @override
  String noWorkspaceSignedInAs(String name) {
    return 'Bejelentkezve mint $name';
  }

  @override
  String get noWorkspaceCheckAgain => 'Újraellenőrzés';

  @override
  String get noWorkspaceSignOut => 'Kijelentkezés';

  @override
  String get workspaceCreateOwnerOnly =>
      'Csak a szerver tulajdonosa hozhat létre munkaterületet. Kérje meg, hogy hozzon létre egyet, vagy kérjen meghívást egy munkaterület-adminisztrátortól.';

  @override
  String repoLinkNoWorkspaceToAddTo(String repo) {
    return 'A(z) $repo nincs egyik munkaterületén sem, Ön pedig nincs olyan munkaterületen, amelyhez hozzáadhatná. Kérjen meghívást egy munkaterület-adminisztrátortól.';
  }

  @override
  String get serverOwnerOnly => 'Csak a szerver tulajdonosa teheti meg ezt';

  @override
  String get ideCodeServerOwnerOnlyHint =>
      'A teljes szerkesztő a szerver saját gépén fut, ezért csak a szerver tulajdonosa nyithatja meg. A fájlokat az Explorerből továbbra is megnyithatja és szerkesztheti.';

  @override
  String get terminalSandboxedBadge => 'Homokozóban';

  @override
  String get terminalSandboxedHint =>
      'A munkaterület mappáin belül, homokozóban fut, ezért néhány gazdagép-eszköz és elérési út itt nem érhető el.';

  @override
  String get terminalHostShellOwnerOnly =>
      'A gazdagép-héj homokozó nélkül fut a szerveren, ezért csak a szerver tulajdonosa nyithatja meg. A rendes terminál a homokozóban fut.';

  @override
  String get terminalOutsideWorkspace =>
      'Terminál csak ennek a munkaterületnek a saját mappáin belül nyitható meg.';

  @override
  String get environmentHostOwnerOnly =>
      'Csak a szerver tulajdonosa menthet vagy hagyhat jóvá olyan környezetet, amely a szerver gépén fut. A munkaterület-adminisztrátor egy állomáson futót is használhat.';

  @override
  String get settingsCommitsNoHooks =>
      'Az alkalmazás saját szerkesztőjében készített commitok nem futtatnak a tárolóból származó Git-horgokat, ahogy a git commit --no-verify sem: a szerver a saját gépén futtatja a Git-et, egy olyan fában, amelyet az ügynökök és a pull requestek módosíthatnak.';

  @override
  String get mcpTokenDescription =>
      'Az MCP-kliensek minden kéréssel elküldik ezt a tokent Authorization: Bearer fejlécként. A szerver az első indításkor hozza létre; cserélhető, de eltávolítani nem lehet.';

  @override
  String get mcpShowToken => 'Token megjelenítése';

  @override
  String get mcpHideToken => 'Token elrejtése';

  @override
  String get mcpRotateToken => 'Token cseréje';

  @override
  String get mcpRotateTokenTitle => 'Lecseréli az MCP-tokent?';

  @override
  String get mcpRotateTokenBody =>
      'A szerver azonnal új tokenre vált. Minden MCP-kliens, amely a jelenlegit használja, elutasításra kerül, amíg meg nem kapja az újat.';

  @override
  String get mcpTokenRotated =>
      'A token cserélve. Adja meg az MCP-klienseinek az újat.';

  @override
  String get mcpOwnerOnlyTitle => 'Az MCP-végpont a szerver tulajdonosáé';

  @override
  String get mcpOwnerOnlyBody =>
      'A token az összes eszközt megnyitja ezen a szerveren, ezért csak a szerver tulajdonosa láthatja, cserélheti, illetve indíthatja és leállíthatja a végpontot.';

  @override
  String get activityRotatedMcpToken => 'Lecserélte az MCP-tokent';

  @override
  String get connectRotateKeyRetireFailedTitle =>
      'A Connect nem tudta visszavonni a régi kulcsot';

  @override
  String get connectRotateKeyForceBody =>
      'Semmi sem változott. Ha mégis cserél, ez a szerver új kulcsot kap, de a régi azonosító a Connectnél használható marad, amíg a bejelentkezései le nem járnak.';

  @override
  String get connectRotateKeyAnyway => 'Mindenképpen cserél';

  @override
  String get settingsAuditLog => 'Auditnapló';

  @override
  String get settingsAuditLogDescription =>
      'Ki mit változtatott, hol és milyen eredménnyel – a szerveren és minden munkaterületen, amelyet adminisztrál. A szerveroperációk az argumentumok neveit rögzítik, az értékeket nem.';

  @override
  String get auditLogNoAccessTitle => 'Csak adminisztrátoroknak';

  @override
  String get auditLogNoAccess =>
      'Az auditnapló a szervert és az Ön által adminisztrált munkaterületeket fedi le. Ön nem adminisztrál munkaterületet, ezért nincs megjeleníthető adat.';

  @override
  String get auditLogSourceServer => 'Szerver';

  @override
  String get auditLogSourceWorkspace => 'Munkaterület';

  @override
  String get auditLogAddFilter => 'Szűrő';

  @override
  String get auditLogFilterOptionsHint => 'Szűrés…';

  @override
  String get auditLogFilterActor => 'Felhasználó';

  @override
  String get auditLogFilterSource => 'Munkaterület';

  @override
  String get auditLogFilterOutcome => 'Eredmény';

  @override
  String get auditLogFilterTime => 'Idő';

  @override
  String auditLogFilterChip(String category, String values) {
    return '$category: $values';
  }

  @override
  String auditLogFilterChipMore(String values, int count) {
    return '$values +$count';
  }

  @override
  String get auditLogOutcomeOk => 'Sikeres';

  @override
  String get auditLogOutcomeDenied => 'Megtagadva';

  @override
  String get auditLogOutcomeFailed => 'Sikertelen';

  @override
  String get auditLogTimeAtOrAfter => 'Ekkor vagy később';

  @override
  String get auditLogTimeAfter => 'Után';

  @override
  String get auditLogTimeBefore => 'Előtt';

  @override
  String get auditLogTimeAtOrBefore => 'Ekkor vagy korábban';

  @override
  String auditLogTimeChip(String operator, String time) {
    return 'Idő $operator $time';
  }

  @override
  String get auditLogTimePresetHour => '1 órával ezelőtt';

  @override
  String get auditLogTimePresetDay => '24 órával ezelőtt';

  @override
  String get auditLogTimePresetWeek => '7 nappal ezelőtt';

  @override
  String get auditLogTimePresetMonth => '30 nappal ezelőtt';

  @override
  String get auditLogTimeExact => 'Pontos időpont';

  @override
  String get auditLogTimeInvalid =>
      'Használja ezt: YYYY-MM-DD, opcionálisan HH:MM megadásával';

  @override
  String get auditLogTimeAdd => 'Hozzáadás';

  @override
  String repoAccessReplacedTitle(String repo) {
    return 'A(z) $repo most egy másik tárolóra mutat';
  }

  @override
  String repoAccessReplacedBody(String forge) {
    return 'Ez az elérési út most egy másik tárolóra mutat a(z) $forge oldalon. Újra kell kapcsolnia, hogy tovább használhassa.';
  }

  @override
  String get repoRelink => 'Újrakapcsolás';

  @override
  String repoRelinked(String repo) {
    return 'Újrakapcsolva: $repo.';
  }

  @override
  String get repoCodeRepoReplaced =>
      'Ez az elérési út most egy másik tárolóra mutat. Egy munkaterület-adminisztrátornak újra kell kapcsolnia, mielőtt használható lenne.';

  @override
  String repoCodeForgeCannotRead(String forge) {
    return 'A(z) $forge-fiókja nem olvashatja ezt a tárolót.';
  }

  @override
  String repoCodeForgeUnconfirmed(String forge) {
    return 'Nem sikerült igazolni a(z) $forge-hozzáférését. Próbálja újra.';
  }

  @override
  String get repoCodeForgeCannotReadUnnamed =>
      'A forge-fiókja nem olvashatja ezt a tárolót.';

  @override
  String get repoCodeForgeUnconfirmedUnnamed =>
      'Nem sikerült igazolni a forge-hozzáférését. Próbálja újra.';

  @override
  String get repoPathHostPath =>
      'Csak a szerver tulajdonosa köthet össze olyan mappát, amely a munkaterület tárhelyén kívül esik.';

  @override
  String get repoPathMissing => 'A szerveren nincs semmi ezen az elérési úton.';

  @override
  String get repoPathDataDir =>
      'A tároló nem mutathat a szerver adatmappájába.';

  @override
  String get repoPathWorkspaceRoot =>
      'A tároló nem lehet maga a munkaterület mappája.';

  @override
  String get repoPathOriginMismatch =>
      'Ennek a mappának az origin-je egy másik tárolóra mutat.';

  @override
  String repoGrantNeedsSignIn(String forge) {
    return 'Mentve. Be kell jelentkezniük a(z) $forge-ba, mielőtt megnyithatják ezt a tárolót.';
  }

  @override
  String repoGrantCannotRead(String forge) {
    return 'Mentve. A(z) $forge-fiókjuk még nem olvashatja ezt a tárolót, ezért előttük rejtve marad.';
  }

  @override
  String repoGrantUnconfirmed(String forge) {
    return 'Mentve. Most nem sikerült igazolni a(z) $forge-hozzáférésüket.';
  }

  @override
  String repoLinkAskOwnerToAdd(String repo) {
    return 'A(z) $repo egyik munkaterületén sincs összekapcsolva. Kérje meg a szerver tulajdonosát, hogy adja hozzá.';
  }

  @override
  String get reposEmptyAskOwner =>
      'A szerver tulajdonosa adja hozzá a tárolókat a szerver mappáiból.';

  @override
  String get accountEmailUnconfirmedHint =>
      'Csak Ön adta meg ezt a címet. Az egyszeri bejelentkezés nem illeszti hozzá, amíg a szerver tulajdonosa meg nem erősíti.';

  @override
  String get settingsServerPeople => 'Személyek';

  @override
  String get settingsServerPeopleDescription =>
      'Mindenki, akinek fiókja van ezen a szerveren, és hogy az e-mail-címe meg van-e erősítve.';

  @override
  String get serverPeopleLabel => 'Fiókok';

  @override
  String get serverPeopleOwnerOnly =>
      'Csak a szerver tulajdonosa láthatja mindenki fiókját, és erősítheti meg az e-mail-címeket.';

  @override
  String get serverPeopleEmailNotConfirmed => 'E-mail nincs megerősítve';

  @override
  String get serverPeopleConfirmEmail => 'E-mail megerősítése';

  @override
  String serverPeopleConfirmEmailBody(String email, String name) {
    return 'Megerősíti, hogy a(z) $email cím a(z) $name személyé? Az egyszeri bejelentkezés ezt a címet fogja a fiókjához párosítani.';
  }

  @override
  String serverPeopleEmailConfirmed(String email) {
    return 'Megerősítve: $email.';
  }

  @override
  String get runSandboxUnavailableTitle =>
      'Az ügynökökhöz homokozó kell ezen a szerveren';

  @override
  String get runSandboxUnavailable =>
      'Ezen a szerveren nincs homokozó, ezért itt csak a tulajdonosa futtathat ügynököket. A tulajdonos telepítheti a homokozót, vagy mindenki számára kikapcsolhatja a homokozást.';

  @override
  String get repoPathIssueHostPath =>
      'Ez a mappa a munkaterület tárhelyén kívül esik. Erősítse meg, hogy ez a szerver használhatja-e.';

  @override
  String get repoPathIssueHostPathAskOwner =>
      'Ez a mappa a munkaterület tárhelyén kívül esik. Csak a szerver tulajdonosa erősítheti meg.';

  @override
  String get repoPathIssueMissing =>
      'A szerveren már nincs semmi ezen az elérési úton. Távolítsa el ezt a tárolót, és adja hozzá újra a jelenlegi mappájából.';

  @override
  String get repoPathIssueUnusable =>
      'Ez a mappa nem használható tárolóként. Távolítsa el, és adja hozzá a tárolót egy másik mappából.';

  @override
  String get repoPathConfirm => 'Megerősítés';

  @override
  String get repoPathConfirmAll => 'Összes megerősítése';

  @override
  String repoPathConfirmAllTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mappa a munkaterület tárhelyén kívül esik',
      one: '1 mappa a munkaterület tárhelyén kívül esik',
    );
    return '$_temp0';
  }

  @override
  String get repoPathConfirmAllBody =>
      'Erősítse meg, hogy ez a szerver használhatja-e őket. Minden tárolót újra ellenőriz az Ön hozzáférésével.';

  @override
  String repoCodeNeedsSignIn(String provider) {
    return 'Jelentkezzen be a(z) $provider szolgáltatásba a tároló kódjának megtekintéséhez.';
  }

  @override
  String get repoCodeSignIn => 'Bejelentkezés';

  @override
  String get ideContentSearchFailed => 'A fájlokban nem lehet keresni';

  @override
  String get ideWorktreeFileUnavailable =>
      'Ez a fájl nem érhető el ebben a munkafában.';

  @override
  String get ideChangesLoadFailed => 'A módosításokat nem sikerült betölteni';

  @override
  String repoCodeRepoReplacedOn(String forge) {
    return 'Ez az elérési út most egy másik tárolóra mutat a(z) $forge oldalon. Egy munkaterület-adminisztrátornak újra kell kapcsolnia, mielőtt használható lenne.';
  }

  @override
  String get backupRestoreServerOwnerOnly =>
      'Csak a szerver tulajdonosa állíthat vissza biztonsági mentést. A mentéseket továbbra is letöltheti.';

  @override
  String get terminalReadOnlyBadge => 'Csak olvasható';

  @override
  String get terminalReadOnlyHint =>
      'Megnézheti ezt a terminált, de beírni, átméretezni vagy leállítani csak a beszélgetés minden tárolójához tartozó írási hozzáféréssel lehet.';

  @override
  String get environmentOperateNeedsWrite =>
      'Megtekintheti ezt a környezetet, de elindítani, leállítani vagy újraindítani csak a beszélgetés minden tárolójához tartozó írási hozzáféréssel lehet.';

  @override
  String get environmentHostApprovalOwner =>
      'A szerver gépén fut. Hagyja jóvá, hogy elindulhasson.';

  @override
  String get environmentHostApprovalMember =>
      'A szerver gépén fut. A szerver tulajdonosának jóvá kell hagynia, mielőtt elindulhat.';

  @override
  String get environmentHostApprove => 'Jóváhagyás';

  @override
  String get environmentHostApproveNeedsAdmin =>
      'Hagyja jóvá munkaterület-adminisztrátorként: csak az adminisztrátor példánya mutatja a titkos értékeket, és a jóváhagyás ezeket menti vissza.';

  @override
  String get environmentHostUnapproved =>
      'A szerver tulajdonosa még nem hagyta jóvá ezt a környezetet, ezért nem futhat ezen a szerveren.';

  @override
  String get environmentHostUnapprovedOwner =>
      'Ön még nem hagyta jóvá ezt a környezetet. A szerver gépén fut, ezért a definíció jóváhagyása után indul el.';

  @override
  String get environmentHostApprovalReview => 'Átnézés és jóváhagyás';

  @override
  String spaceAccessNeedsSignIn(String provider) {
    return 'Jelentkezzen be a(z) $provider szolgáltatásba a tér megnyitásához.';
  }

  @override
  String spaceAccessForgeCannotRead(String forge) {
    return 'A(z) $forge-fiókja nem olvas egy, a térben használt tárolót.';
  }

  @override
  String get spaceAccessForgeCannotReadUnnamed =>
      'A forge-fiókja nem olvas egy, a térben használt tárolót.';

  @override
  String get spaceAccessNoGrant =>
      'Nincs olvasási hozzáférése a térben használt egyik tárolóhoz. Egy munkaterület-adminisztrátor megadhatja.';

  @override
  String get spaceAccessFailed => 'Ezt a teret nem sikerült megnyitni.';

  @override
  String get contextExplorerRefused =>
      'A kontextusbontás nem érhető el ebben a munkamenetben.';

  @override
  String get repoLinkForgeRemoteRequired =>
      'Az összekapcsolt tárolóhoz tulajdonos és tárolónév is szükséges.';

  @override
  String get repoCodeNoReadGrant =>
      'Nincs olvasási hozzáférésed ehhez a tárolóhoz. A munkaterület adminisztrátora megadhatja.';

  @override
  String get repoCodeNoWriteGrant =>
      'Olvashatod ezt a tárolót, de nem módosíthatod. A munkaterület adminisztrátora írási hozzáférést adhat.';

  @override
  String get repoCodeNoReviewGrant =>
      'Olvashatod ezt a tárolót, de nem átnézheted. A munkaterület adminisztrátora átnézési hozzáférést adhat.';

  @override
  String get rigWatchOnlyBadge => 'Csak megfigyelés';

  @override
  String get rigWatchOnlyHint =>
      'Megfigyelheted ezt a gépet. Vezérléséhez, portjainak továbbításához, beillesztéshez vagy fájlok ráhúzásához a tér minden tárolójához írási hozzáférés szükséges.';

  @override
  String get rigStartNeedsWrite =>
      'A gép itt történő indításához a tér minden tárolójához írási hozzáférés szükséges. A munkaterület adminisztrátora megadhatja.';

  @override
  String get rigViewRefused =>
      'Nem tekintheted meg ezt a gépet. Olyan térhez tartozik, amelyhez nincs olvasási hozzáférésed.';

  @override
  String get rigPortsWatchOnly =>
      'A portok módosításához a tér minden tárolójához írási hozzáférés szükséges.';

  @override
  String get rigHolderOnly =>
      'Csak az a személy vezérelheti ezt a gépet, akinek megnyitották. A saját bejelentkezéseit használja.';

  @override
  String get rigHolderOnlyHint =>
      'Megfigyelheted ezt a gépet. Annak a személynek a bejelentkezéseit használja, akinek megnyitották, ezért csak ő vezérelheti, továbbíthatja a portjait, tartalmat illeszthet bele, vagy fájlokat húzhat rá.';

  @override
  String get refusalStorageBusy =>
      'A szerver adatbázisa jelenleg foglalt. Próbálja újra kis idő múlva.';

  @override
  String get refusalStorageFull =>
      'A szerveren elfogyott a lemezterület, ezért semmit nem lehet menteni. A szerver tulajdonosának fel kell szabadítania egy kis helyet.';

  @override
  String get refusalStorageDamaged =>
      'Ennek a munkaterületnek az adatai sérültek. A szerver tulajdonosának vissza kell állítania egy biztonsági mentésből.';

  @override
  String get refusalStorageReadOnly =>
      'Ez a munkaterület csak olvasható, amíg a szerver tulajdonosa vissza nem állítja egy biztonsági mentésből, így a módosítások nem menthetők.';

  @override
  String get refusalStorageNewerSchema =>
      'Ezeket az adatokat a szerver egy újabb verziója írta. Frissítse a szervert, majd próbálja újra.';

  @override
  String get refusalStorageForeignFile =>
      'A szerver olyan adatbázisfájlt talált, amelyet nem ő írt. A szerver tulajdonosának ellenőriznie kell a szerver adatmappáját.';

  @override
  String get refusalWorkspaceDeleted => 'Ez a munkaterület törölve lett.';

  @override
  String get refusalIdempotencyInProgress =>
      'Ez a kérés még feldolgozás alatt áll. Várja meg, amíg befejeződik, majd ellenőrizze az eredményt.';

  @override
  String get refusalImportMissingSource =>
      'A szerveren nincs fájl ezen az útvonalon. Semmi nem lett lecserélve.';

  @override
  String get refusalImportDamaged =>
      'Ez a fájl sérült, ezért nem állítható vissza. Semmi nem lett lecserélve.';

  @override
  String get refusalImportChecksumMismatch =>
      'Ez a fájl nem egyezik a biztonsági mentés által rögzített ellenőrző összeggel, ezért lehet, hogy módosult vagy megsérült. Semmi nem lett lecserélve.';

  @override
  String get refusalImportNewerSchema =>
      'Ezt a fájlt a szerver egy újabb verziója írta. Frissítse a szervert a visszaállításhoz. Semmi nem lett lecserélve.';

  @override
  String get refusalImportForeignFile =>
      'Ez a fájl nem munkaterület-adatbázis. Semmi nem lett lecserélve.';

  @override
  String get refusalImportSchemaMismatch =>
      'Ezt a fájlt nem sikerült a szerver formátumára hozni. Semmi nem lett lecserélve.';

  @override
  String get refusalImportRouteConflict =>
      'Ez a fájl a szerveren egy másik munkaterülethez tartozó hivatkozásokat tartalmaz, és a visszaállítás átvenné azokat. Semmi nem lett lecserélve.';

  @override
  String get workspaceReadOnlyBannerTitle => 'Ez a munkaterület csak olvasható';

  @override
  String get workspaceReadOnlyBannerBody =>
      'Adatai nem mentek át az integritás-ellenőrzésen, ezért a módosítások nem menthetők. Minden továbbra is olvasható. A szerver tulajdonosa visszaállíthatja egy biztonsági mentésből.';

  @override
  String get workspaceReadOnlyBannerOwnerBody =>
      'Adatai nem mentek át az integritás-ellenőrzésen, ezért a módosítások nem menthetők. Minden továbbra is olvasható. Állítsa vissza egy biztonsági mentésből, hogy újra írható legyen.';

  @override
  String get workspaceReadOnlyBannerAction => 'Biztonsági mentések megnyitása';

  @override
  String get serverNoticesLabel => 'Figyelmet igényel';

  @override
  String get serverNoticeReadOnlyStatus => 'Csak olvasható';

  @override
  String serverNoticeSince(String time) {
    return 'Ettől: $time';
  }

  @override
  String get serverNoticeReadOnlyBody =>
      'Adatbázisa nem ment át az integritás-ellenőrzésen, ezért csak olvasható, és minden módosítást elutasít. Állítsa vissza egy biztonsági mentésből az alábbi listákban; legutolsó jó másolata addig megmarad, amíg ezt meg nem teszi.';

  @override
  String get serverNoticeDetails => 'Részletek';

  @override
  String get backupSnapshotUnverified => 'Nem ellenőrzött';

  @override
  String get backupSnapshotUnverifiedNote =>
      'Ez a pillanatkép nem ellenőrizhető. Nem fejeződött be, vagy azelőtt készült, hogy a pillanatképek ellenőrző összegeket rögzítettek volna, ezért nem állíthatja vissza a teljes telepítést. A benne lévő munkaterület-fájlok továbbra is visszaállíthatók egyenként.';

  @override
  String get backupSnapshotLastGoodCopy => 'Legutolsó jó másolat';

  @override
  String get backupSnapshotLastGoodCopyNote =>
      'Azért marad meg, mert egy sérült munkaterület legutolsó jó másolatát tartalmazza. A takarítás nem nyúl hozzá, amíg az adott munkaterület nincs visszaállítva.';

  @override
  String get backupDeleteLastGoodCopyDescription =>
      'Ez egy sérült munkaterület legutolsó jó másolata. Ha törli, nincs más, amiből az adott munkaterületet vissza lehetne állítani.';

  @override
  String backupRestoreHeldBack(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count engedély lett visszatartva felülvizsgálatra. Ezek az oldal tetején láthatók.',
      one:
          '1 engedély lett visszatartva felülvizsgálatra. Az oldal tetején látható.',
    );
    return '$_temp0';
  }

  @override
  String get importHoldsLabel => 'Visszatartva a visszaállított másolatokból';

  @override
  String get importHoldsExplainer =>
      'A visszaállított másolat önmagában nem adhat jogosultságot ezen a szerveren. Ezek a jogosultságok voltak benne: fogadjon el egyet, hogy újra megadja, vagy utasítsa el, hogy eltávolítsa.';

  @override
  String importHoldPolicyAllow(String action) {
    return 'Az ügynökök jóváhagyás nélkül megtehetik ezt: $action';
  }

  @override
  String importHoldPolicyPrompt(String action) {
    return 'Az ügynökök azután tehetik meg ezt, hogy valaki jóváhagyta: $action';
  }

  @override
  String importHoldCommand(String command) {
    return 'Ezzel kezdődő parancsok futtatása: $command';
  }

  @override
  String get importHoldScopeWorkspace => 'A munkaterület egész területén';

  @override
  String importHoldScopeSpace(String space) {
    return 'A(z) $space térben';
  }

  @override
  String importHoldScopeAgent(String agent) {
    return 'A(z) $agent ügynöknek';
  }

  @override
  String importHoldSandboxExec(String path) {
    return 'A homokozók futtathatják: $path';
  }

  @override
  String importHoldRepoWrite(String person, String repo) {
    return '$person módosíthatja a(z) $repo tárolót';
  }

  @override
  String importHoldRepoReview(String person, String repo) {
    return '$person áttekintheti a pull requesteket a(z) $repo tárolóban';
  }

  @override
  String importHoldRepoOther(String person, String repo, String level) {
    return '$person $level hozzáférést kap a(z) $repo tárolóhoz';
  }

  @override
  String importHoldMemberRole(String person, String role) {
    return '$person megkapja a(z) $role szerepkört';
  }

  @override
  String importHoldInvite(String role) {
    return 'Nyitott meghívás a(z) $role szerepkörrel való csatlakozásra';
  }

  @override
  String importHoldInviteWithRepos(int count, String role) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Nyitott meghívás a(z) $role szerepkörrel, áttekintési vagy írási jogosultsággal $count tárolóhoz',
      one:
          'Nyitott meghívás a(z) $role szerepkörrel, áttekintési vagy írási jogosultsággal $count tárolóhoz',
    );
    return '$_temp0';
  }

  @override
  String get importHoldUnknown =>
      'Olyan jogosultság, amelyet az alkalmazás ezen verziója nem tud leírni';

  @override
  String importHoldRestoredAt(String time) {
    return 'Visszaállítva: $time';
  }

  @override
  String get importHoldAccept => 'Elfogadás';

  @override
  String get importHoldDismiss => 'Elutasítás';

  @override
  String get importHoldAcceptTitle => 'Megadja ezt a jogosultságot?';

  @override
  String importHoldAcceptBody(String permission) {
    return '$permission\n\nAz elfogadás azonnal megadja ezt a szerveren.';
  }

  @override
  String get importHoldAccepted => 'A jogosultság megadva.';

  @override
  String get importHoldNotApplied =>
      'Semmi nem lett megadva: az, akinek vagy amire a jogosultság szólt, már nincs ebben a munkaterületen.';

  @override
  String get mcpWorkspaceServers => 'Munkaterület MCP-szerverei';

  @override
  String get mcpWorkspaceServersDescription =>
      'A munkaterület minden ügynökfutása megkapja ezeknek a szervereknek az eszközeit, a Claude Code-ban és a beépített harnessben egyaránt. A Control Center minden szerverhez csatlakozik, és továbbadja az eszközeit.';

  @override
  String get mcpWorkspaceServersAdminsOnly =>
      'Csak a munkaterület adminisztrátorai láthatják és módosíthatják ennek a munkaterületnek az MCP-szervereit.';

  @override
  String get mcpWorkspaceServersUnavailable =>
      'A munkaterület MCP-szerverei nem érhetők el a csatlakoztatott szerveren.';

  @override
  String get mcpWorkspaceServersEmpty =>
      'Még nincsenek munkaterületi MCP-szerverek';

  @override
  String get mcpWorkspaceServersEmptyDescription =>
      'Adjon hozzá egy szervert, hogy a munkaterület minden ügynökfutása megkapja az eszközeit.';

  @override
  String get mcpAddServer => 'Szerver hozzáadása';

  @override
  String get mcpStatusAwaitingApproval => 'Jóváhagyásra vár';

  @override
  String get mcpPublicAddressesOnly => 'Csak nyilvános címek';

  @override
  String get mcpApproveServer => 'Jóváhagyás';

  @override
  String get mcpApprovalStdioOwner =>
      'Ez a szerver egy parancsot futtat a szerver gépén, a szerver felhasználójaként. Nem indul el, amíg nem hagyja jóvá.';

  @override
  String get mcpApprovalStdioMember =>
      'Ez a szerver egy parancsot futtat a szerver gépén, ezért nem indul el, amíg a szerver tulajdonosa nem hagyja jóvá.';

  @override
  String get mcpApprovalRemoteOwner =>
      'Ez a szerver csak nyilvános címeket érhet el. Hagyja jóvá, hogy elérhesse a gép privát hálózatát is, például a localhostot és a helyi hálózatot.';

  @override
  String get mcpApprovalRemoteMember =>
      'Ez a szerver csak nyilvános címeket érhet el, amíg a szerver tulajdonosa jóvá nem hagyja.';

  @override
  String get mcpServersSettingsSubtitle =>
      'A beépített MCP-szerver, valamint azok az MCP-szerverek, amelyek eszközeit a munkaterület ügynökfutásai megkapják.';

  @override
  String get mcpPersonalServers => 'Saját MCP-szerverei';

  @override
  String get mcpPersonalServersDescription =>
      'Csak Ön látja ezeket a szervereket, és csak az Ön által ebben a munkaterületen indított ügynökfutások kapják meg az eszközeiket.';

  @override
  String get mcpPersonalServersUnavailable =>
      'Saját MCP-szerverei nem érhetők el a csatlakoztatott szerveren.';

  @override
  String get mcpPersonalServersEmpty => 'Még nincs saját MCP-szervere';

  @override
  String get mcpPersonalServersEmptyDescription =>
      'Adjon hozzá egy szervert, hogy az Ön által ebben a munkaterületen indított ügynökfutások megkapják az eszközeit.';

  @override
  String get mcpServerEditorPersonalOwner =>
      'Csak az Ön ebben a munkaterületen indított ügynökfutásai használják. Szerver-tulajdonosként a mentés jóváhagyja.';

  @override
  String get mcpServerEditorPersonalMember =>
      'Csak az Ön ebben a munkaterületen indított ügynökfutásai használják. Csak nyilvános címeket érhet el.';

  @override
  String get mcpServerSignInNeeded =>
      'Jelentkezzen be, hogy használhassa ennek a szervernek az eszközeit.';

  @override
  String get mcpServerSignIn => 'Bejelentkezés';

  @override
  String mcpServerSignInTitle(String name) {
    return 'Bejelentkezés: $name';
  }

  @override
  String mcpServerSignInWrongCode(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count próbálkozás maradt.',
      one: '1 próbálkozás maradt.',
    );
    return 'Ez nem a böngészőben megjelenített kód. $_temp0';
  }

  @override
  String get mcpServerSignInEnded =>
      'Túl sokáig tartott, a bejelentkezést elutasították, vagy túl sok hibás kódot adtak meg. Indítsa újra, hogy új bejelentkezési oldalt kapjon.';

  @override
  String get mcpServerSignInStartAgain => 'Újraindítás';

  @override
  String mcpServerSignedIn(String name) {
    return 'Bejelentkezve: $name.';
  }

  @override
  String get mcpRemoveServer => 'Szerver eltávolítása';

  @override
  String mcpRemoveServerTitle(String name) {
    return 'Eltávolítja: $name?';
  }

  @override
  String get mcpRemoveServerBody =>
      'Az ügynökfutások elveszítik ennek a szervernek az eszközeit, a tárolt titkos értékei pedig törlődnek.';

  @override
  String mcpServerEnabledToggle(String name) {
    return '$name be- vagy kikapcsolása';
  }

  @override
  String get mcpServerEditorAddTitle => 'MCP-szerver hozzáadása';

  @override
  String mcpServerEditorEditTitle(String name) {
    return '$name szerkesztése';
  }

  @override
  String get mcpServerNameHelper =>
      'Betűk, számjegyek, kötőjelek és alulvonások. Az ügynökök ezen a néven látják az eszközeit.';

  @override
  String get mcpServerNameInvalid =>
      'Legfeljebb 24 betűt, számjegyet, kötőjelet vagy alulvonást használjon, betűvel vagy számjeggyel kezdve.';

  @override
  String get mcpServerNameTaken => 'Itt másik szervernek már van ilyen neve.';

  @override
  String get mcpServerTransportLabel => 'Átvitel';

  @override
  String get mcpServerTransportStdio => 'Parancs';

  @override
  String get mcpServerTransportHttp => 'HTTP';

  @override
  String get mcpServerTransportSse => 'SSE';

  @override
  String get mcpServerCommandLabel => 'Parancs';

  @override
  String get mcpServerCommandRequired => 'Adja meg a futtatandó parancsot.';

  @override
  String get mcpServerArgsLabel => 'Argumentumok';

  @override
  String get mcpServerArgsHelper => 'Soronként egy argumentum.';

  @override
  String get mcpServerUrlLabel => 'URL';

  @override
  String get mcpServerUrlInvalid =>
      'Adjon meg egy http vagy https URL-t felhasználónév, jelszó vagy #fragment nélkül.';

  @override
  String get mcpServerEnvLabel => 'Környezeti változók';

  @override
  String get mcpServerHeadersLabel => 'Fejlécek';

  @override
  String get mcpServerOauthClientTitle => 'OAuth-kliens';

  @override
  String get mcpServerOauthClientDescription =>
      'Csak olyan szerverhez, amely csak az előre hozzá regisztrált klienst engedi be. Hagyja üresen, és a Control Center maga regisztrálja magát.';

  @override
  String get mcpServerOauthClientSecretStored =>
      'Titok van tárolva. Új megadásával lecserélheti.';

  @override
  String get mcpServerOauthClientInvalid =>
      'Adjon meg szóköz nélküli kliensazonosítót. A klienstitokhoz kliensazonosító szükséges.';

  @override
  String get mcpServerRegistrationRefused =>
      'Ez a szerver csak az előre regisztrált klienseket engedi be. Szerkessze a szervert, és adjon meg egy OAuth kliensazonosítót.';

  @override
  String get mcpServerSecretsDescription =>
      'Az értékek titokként tárolódnak, és nem jelennek meg újra.';

  @override
  String get mcpServerHeadersExample =>
      'Például egy Authorization fejléc bearer tokennel.';

  @override
  String get mcpServerEnvAdd => 'Változó hozzáadása';

  @override
  String get mcpServerHeaderAdd => 'Fejléc hozzáadása';

  @override
  String get mcpServerSecretValueHint => 'Érték';

  @override
  String get mcpServerSecretNewValueHint => 'Új érték';

  @override
  String get mcpServerSecretReplace => 'Érték cseréje';

  @override
  String get mcpServerSecretUndo => 'Visszavonás';

  @override
  String get mcpServerSecretRemovedOnSave => 'Mentéskor eltávolítva';

  @override
  String mcpServerEnvNameInvalid(String name) {
    return 'A(z) $name nem érvényes változónév. Használjon betűket, számjegyeket és alulvonásokat, számjeggyel ne kezdődjön.';
  }

  @override
  String mcpServerHeaderNameInvalid(String name) {
    return 'A(z) $name nem állítható be. Használjon érvényes fejlécnevet, amelyet a kapcsolat nem kezel önmagától.';
  }

  @override
  String get mcpServerTransportDropsValues =>
      'Az átvitel módjának megváltoztatása eltávolítja a tárolt értékeket.';

  @override
  String get mcpServerEnabledDescription =>
      'Kikapcsolt állapotban a szerver nem indul el, és az ügynökök nem látják az eszközeit.';

  @override
  String get mcpServerEditorStdioMember =>
      'A szerver gépén fut, ezért nem indul el, amíg a szerver tulajdonosa jóvá nem hagyja. Az indítás módjának megváltoztatása újabb jóváhagyást kér.';

  @override
  String get mcpServerEditorRemoteMember =>
      'Csak nyilvános címeket érhet el, amíg a szerver tulajdonosa jóvá nem hagyja. A csatlakozás módjának megváltoztatása újabb jóváhagyást kér.';

  @override
  String get mcpServerEditorStdioOwner =>
      'A szerver gépén fut a szerver felhasználójaként. A mentés jóváhagyja.';

  @override
  String get mcpServerEditorRemoteOwner =>
      'A mentés jóváhagyja, hogy a gép privát hálózatát is elérhesse.';

  @override
  String get mcpServerRefusedInvalid =>
      'A Control Center nem tudta elmenteni ezt a szervert. Ellenőrizze a beállításait, és próbálja újra.';

  @override
  String get mcpServerNotFound =>
      'Ez a szerver már nem létezik. Lehet, hogy valaki eltávolította.';

  @override
  String get scriptToolCalls => 'Eszközhívások';

  @override
  String scriptCallCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hívás',
      one: '1 hívás',
    );
    return '$_temp0';
  }

  @override
  String scriptCallsRunning(int count) {
    return '$count fut';
  }

  @override
  String scriptCallsOk(int count) {
    return '$count sikeres';
  }

  @override
  String scriptCallsFailed(int count) {
    return '$count sikertelen';
  }

  @override
  String scriptCallsDenied(int count) {
    return '$count tiltva';
  }

  @override
  String scriptCallsCancelled(int count) {
    return '$count megszakítva';
  }

  @override
  String scriptCallsQueued(int count) {
    return '$count várólistán';
  }

  @override
  String scriptCallsSkipped(int count) {
    return '$count kihagyva';
  }

  @override
  String get scriptStepQueued => 'Várólistán';

  @override
  String get scriptStepSkipped => 'Kihagyva';

  @override
  String get scriptGroupLoop => 'Ciklus';

  @override
  String get scriptGroupEach => 'Minden elemre';

  @override
  String get scriptGroupParallel => 'Párhuzamosan';

  @override
  String get scriptGroupFunction => 'Függvény';

  @override
  String scriptCallsHidden(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count további hívás megjelenítése',
      one: '1 további hívás megjelenítése',
    );
    return '$_temp0';
  }

  @override
  String get scriptCallsUnplaced => 'A szkriptbe nem illeszthető hívások';

  @override
  String get scriptToolComputed => 'Eszköz';

  @override
  String scriptStepSemantics(String subject, String state) {
    return '$subject, $state';
  }

  @override
  String get scriptSourceLabel => 'Szkript';

  @override
  String scriptSourceLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sor',
      one: '1 sor',
    );
    return '$_temp0';
  }

  @override
  String get scriptStateRunning => 'Fut';

  @override
  String get scriptStateCompleted => 'Befejezve';

  @override
  String get scriptStateFailed => 'Sikertelen';

  @override
  String get scriptStateTimedOut => 'Lejárt az idő';

  @override
  String get scriptStateCancelled => 'Megszakítva';

  @override
  String get scriptStateMemoryExceeded => 'Elfogyott a memória';

  @override
  String get scriptStateOutputExceeded => 'Túl nagy kimenet';

  @override
  String get scriptStateSandboxError => 'Homokozóhiba';

  @override
  String get scriptStateRefused => 'Elutasítva';

  @override
  String get transcriptToolDenied => 'Tiltva';

  @override
  String get transcriptStatusRunningScript => 'Szkript futtatása…';

  @override
  String get scriptOriginLine => 'Az ügynök által futtatott szkriptből';

  @override
  String get scriptOriginShow => 'Szkript megjelenítése';

  @override
  String get codeModeTitle => 'Kódmód';

  @override
  String get codeModeSubtitle =>
      'Az ügynökök rövid szkriptet írhatnak, amely meghívja az eszközeiket, ahelyett hogy egyesével hívnák őket.';

  @override
  String get codeModeUnavailable => 'Nem elérhető';

  @override
  String codeModeUnavailableNote(String reason) {
    return 'Ez a szerver nem tud szkripteket futtatni, ezért az ügynökök itt egyesével hívják az eszközeiket. A szerver szerint: $reason';
  }

  @override
  String get codeModeNoReason => 'nem adtak meg okot.';

  @override
  String get codeModeViewExecutions => 'Kódfuttatások megtekintése';

  @override
  String get codeModeLimitsLabel => 'Korlátok';

  @override
  String get codeModeLimitsSubtitle =>
      'Meddig és meddig juthat el egy szkript. Az alapértelmezések a legtöbb munkaterületnek megfelelnek.';

  @override
  String get codeModeLimitsDisclosure => 'Korlátok módosítása';

  @override
  String get codeModeLimitsAtDefaults => 'Alapértelmezések';

  @override
  String codeModeLimitsChangedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count módosítva',
      one: '1 módosítva',
    );
    return '$_temp0';
  }

  @override
  String get codeModeLimitsUseDefaults => 'Alapértelmezések használata';

  @override
  String get codeModeLimitWallClock => 'Idő szkriptenként';

  @override
  String get codeModeLimitWallClockHelp =>
      'Az embernek adott válaszra várakozás ideje nem számít bele.';

  @override
  String get codeModeLimitCpu => 'Processzoridő';

  @override
  String get codeModeLimitCpuHelp =>
      'Az az idő, amelyet maga a szkript számolással tölt.';

  @override
  String get codeModeLimitHeap => 'Memória';

  @override
  String get codeModeLimitHeapHelp =>
      'A memória, amelyet a szkript futás közben használhat.';

  @override
  String get codeModeLimitNestedCalls => 'Eszközhívások szkriptenként';

  @override
  String get codeModeLimitNestedCallsHelp =>
      'A korláton túli hívásokat elutasítják, és a szkript megkapja az okot.';

  @override
  String get codeModeLimitInFlight => 'Hívások egyszerre';

  @override
  String get codeModeLimitInFlightHelp =>
      'Egyszerre futó hívások száma, amelyek egy szkriptből indulhatnak.';

  @override
  String get codeModeLimitOutputTokens => 'Az ügynök által olvasott kimenet';

  @override
  String get codeModeLimitOutputTokensHelp =>
      'A hosszabb kimenet rövidítve lesz; a többit az ügynök kérésre elolvashatja.';

  @override
  String codeModeLimitRange(String defaultValue, String min, String max) {
    return 'Alapértelmezett: $defaultValue. $min és $max között.';
  }

  @override
  String codeModeLimitOutOfRange(String min, String max) {
    return 'Adjon meg egy egész számot $min és $max között.';
  }

  @override
  String get codeModeSuffixSeconds => 'mp';

  @override
  String get codeModeSuffixMebibytes => 'MiB';

  @override
  String get codeModeSuffixCalls => 'hívás';

  @override
  String get codeModeSuffixTokens => 'token';

  @override
  String codeModeServerCap(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Ez a szerver egyszerre legfeljebb $count szkriptet futtat, az összes munkaterületen együtt.',
      one:
          'Ez a szerver egyszerre legfeljebb 1 szkriptet futtat, az összes munkaterületen együtt.',
    );
    return '$_temp0';
  }

  @override
  String codeModeUnitMilliseconds(String value) {
    return '$value ms';
  }

  @override
  String codeModeUnitSeconds(String value) {
    return '$value mp';
  }

  @override
  String codeModeUnitMinutesSeconds(String minutes, String seconds) {
    return '$minutes perc $seconds mp';
  }

  @override
  String get codeModeRefusedLimitUnknown =>
      'A szerver nem ismeri ezek egyikét.';

  @override
  String get codeModeRefusedLimitOutOfRange =>
      'Ezek egyike a szerver által megengedett tartományon kívül esik.';

  @override
  String get codeModeRefusedUnknownSetting =>
      'A szerver nem ismerte fel ezt a beállítást.';

  @override
  String get runsPageTitle => 'Futtatások';

  @override
  String get runsPageSubtitle =>
      'A munkaterület összes ügynökfuttatása, a legújabbtól kezdve: mivel futottak, hogyan értek véget, és a naplóik.';

  @override
  String get runsFilterSpace => 'Tér';

  @override
  String get runsFilterConversation => 'Beszélgetés';

  @override
  String get runsFilterRole => 'Szerep';

  @override
  String runsFilterChildrenOf(String title) {
    return '$title gyermekbeszélgetései';
  }

  @override
  String get runsFilterModel => 'Modell';

  @override
  String get runsFilterStatus => 'Állapot';

  @override
  String get runsFilterEndReason => 'Hogyan ért véget';

  @override
  String get runsFilterAll => 'Mind';

  @override
  String get runsFilterClear => 'Szűrők törlése';

  @override
  String get runsEmpty => 'Nincs a feltételeknek megfelelő futtatás';

  @override
  String get runsEmptyDescription =>
      'A futtatások itt jelennek meg, amint egy ügynök dolgozni kezd.';

  @override
  String get runsLoadOlder => 'Régebbi futtatások betöltése';

  @override
  String get runsAllLoaded => 'Nincs régebbi futtatás';

  @override
  String runsLoadOlderFailed(String reason) {
    return 'A régebbi futtatásokat nem sikerült betölteni: $reason';
  }

  @override
  String runsRowLabel(String conversation, String status, String started) {
    return 'Futtatás itt: $conversation, $status, elindítva: $started';
  }

  @override
  String get runsDurationRunning => 'Fut';

  @override
  String get runEndCompleted => 'Befejezve';

  @override
  String get runEndError => 'Sikertelen';

  @override
  String get runEndStoppedByUser => 'Személy állította le';

  @override
  String get runEndBudget => 'Költségkeret elérve';

  @override
  String get runEndSilence => 'Elhallgatott';

  @override
  String get runEndUsageLimit => 'Használati limit';

  @override
  String get runEndServerStopped => 'A szerver leállt';

  @override
  String get runEndArchived => 'Leállítva: a beszélgetése archiválva lett';

  @override
  String get runDetailBack => 'Összes futtatás';

  @override
  String get runDetailNotFound => 'Ez a futtatás nem érhető el';

  @override
  String get runDetailStarted => 'Elindítva';

  @override
  String get runDetailEnded => 'Véget ért';

  @override
  String get runDetailDuration => 'Időtartam';

  @override
  String get runDetailModel => 'Modell';

  @override
  String get runDetailEndReason => 'Hogyan ért véget';

  @override
  String get runDetailConversation => 'Beszélgetés';

  @override
  String get runDetailOpenConversation => 'Beszélgetés megnyitása';

  @override
  String get runDetailError => 'Hiba';

  @override
  String get runDetailSummary => 'Összefoglaló';

  @override
  String get runDetailParent => 'Elindította';

  @override
  String get runDetailChildren => 'Általa indított futtatások';

  @override
  String get runDetailTranscript => 'Átirat';

  @override
  String get runDetailRawLog => 'Nyers napló';

  @override
  String get runDetailLogPath => 'Naplófájl';

  @override
  String get runDetailCopyLogPath => 'Naplóútvonal másolása';

  @override
  String get runDetailNoLog => 'Ez a futtatás nem írt naplót';

  @override
  String get runDetailLogTrimmed => 'A szerver levágta a régebbi sorokat';

  @override
  String get runDetailLogFailed => 'A naplót nem sikerült beolvasni';

  @override
  String get runDetailRecord => 'Futtatás';

  @override
  String get agentsPanelViewLogs => 'Naplók megtekintése';

  @override
  String get observabilityRunsButton => 'Futtatások';

  @override
  String get paletteRuns => 'Ügynökfuttatások';

  @override
  String get codeExecutionsTitle => 'Kódfuttatások';

  @override
  String get codeExecutionsSubtitle =>
      'Az ügynökök által ebben a munkaterületen futtatott szkriptek, az összes általuk indított eszközhívással.';

  @override
  String get codeExecutionsEmpty => 'Itt még nem futott szkript.';

  @override
  String get codeExecutionsEmptyFiltered =>
      'Nincs a szűrőknek megfelelő szkript.';

  @override
  String get codeExecutionsStatusFilter => 'Eredmény';

  @override
  String get codeExecutionsAllOutcomes => 'Minden eredmény';

  @override
  String codeExecutionsOutcomeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count eredmény',
      one: '1 eredmény',
    );
    return '$_temp0';
  }

  @override
  String get codeExecutionsScopeRun => 'Szkriptek egy futtatásból';

  @override
  String get codeExecutionsScopeConversation => 'Szkriptek egy beszélgetésből';

  @override
  String get codeExecutionsShowAll => 'Összes megjelenítése';

  @override
  String get codeExecutionUntitled => 'Névtelen szkript';

  @override
  String get codeExecutionRecord => 'Felvétel';

  @override
  String get codeExecutionBackToList => 'Vissza a kódfuttatásokhoz';

  @override
  String get codeExecutionNotFound =>
      'Ez a kódfuttatás nincs ebben a munkaterületen. Lehet, hogy a futtatásával együtt törölték.';

  @override
  String get codeExecutionRefusedSpace =>
      'Ez a szkript olyan térben futott, amelyet nem nyithat meg, ezért a felvétele rejtve marad.';

  @override
  String get codeExecutionOpenRecord => 'Felvétel megnyitása';

  @override
  String get codeExecutionFactStarted => 'Elindítva';

  @override
  String get codeExecutionFactDuration => 'Időtartam';

  @override
  String get codeExecutionFactCalls => 'Eszközhívások';

  @override
  String get codeExecutionFactSurface => 'Futtatva ezen keresztül';

  @override
  String get codeExecutionSurfaceHarness => 'Beépített ügynök';

  @override
  String get codeExecutionSurfaceMcp => 'Külső ügynök';

  @override
  String get codeExecutionFactCpu => 'Processzoridő';

  @override
  String get codeExecutionFactMemory => 'Csúcsmemória';

  @override
  String get codeExecutionOpenConversation => 'Beszélgetés megnyitása';

  @override
  String get codeExecutionRunScripts => 'Szkriptek ebben a futtatásban';

  @override
  String get codeExecutionScript => 'Szkript';

  @override
  String get codeExecutionConsole => 'Konzol';

  @override
  String get codeExecutionOutputTruncated =>
      'A kimenet a megtartott méretre lett vágva.';

  @override
  String get codeExecutionNoPayload =>
      'A szkript és a kimenete már nincs megtartva.';

  @override
  String codeExecutionCallsHeading(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count eszközhívás',
      one: '1 eszközhívás',
      zero: 'Eszközhívások',
    );
    return '$_temp0';
  }

  @override
  String get codeExecutionNoCalls => 'A szkript nem hívott meg eszközt.';

  @override
  String get codeExecutionCallCompleted => 'Befejezve';

  @override
  String get codeExecutionCallFailed => 'Sikertelen';

  @override
  String get codeExecutionCallDenied => 'Tiltva';

  @override
  String get codeExecutionCallCancelled => 'Megszakítva';

  @override
  String get codeExecutionCallTimedOut => 'Lejárt az idő';

  @override
  String get codeExecutionCallUnknownTool => 'Ismeretlen eszköz';

  @override
  String get codeExecutionCallInvalidArgs => 'Érvénytelen argumentumok';

  @override
  String get codeExecutionGateAllowed => 'Engedélyezve';

  @override
  String get codeExecutionGateApproved => 'Ember jóváhagyta';

  @override
  String get codeExecutionGateDenied => 'Tiltva';

  @override
  String get codeExecutionGateNotReached => 'Nem ellenőrizve';

  @override
  String codeExecutionCallWaited(String duration) {
    return '$duration várakozás emberre';
  }

  @override
  String get codeExecutionCallArguments => 'Argumentumok';

  @override
  String get codeExecutionCallResult => 'Eredmény';

  @override
  String codeExecutionCallResultSize(String size) {
    return 'Visszaadott méret: $size';
  }

  @override
  String codeExecutionBytes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bájt',
      one: '1 bájt',
    );
    return '$_temp0';
  }

  @override
  String get codeExecutionEndedScriptError =>
      'A szkript hibát dobott, és semmi nem kezelte.';

  @override
  String codeExecutionEndedScriptErrorNamed(String name) {
    return 'A szkript $name hibát dobott, és semmi nem kezelte.';
  }

  @override
  String get codeExecutionEndedStalled =>
      'A szkript olyasmire várt, ami soha nem fejeződik be.';

  @override
  String get codeExecutionEndedCpu =>
      'A szkript elhasználta a processzoridejét.';

  @override
  String get codeExecutionEndedHeap => 'A szkript elérte a memórialimitjét.';

  @override
  String get codeExecutionEndedOutput =>
      'A szkript a megengedettnél több kimenetet írt.';

  @override
  String get codeExecutionEndedDeadline => 'A szkriptnek lejárt az ideje.';

  @override
  String get codeExecutionEndedCancelled =>
      'A szkriptet a befejezése előtt megszakították.';

  @override
  String get codeExecutionEndedShutdown =>
      'A szkript futása közben a szerver leállt.';

  @override
  String get codeExecutionEndedServerStopped =>
      'A szerver a szkript futása közben leállt. A felvétel a szerver következő indításakor lezárult.';

  @override
  String get codeExecutionEndedInternal =>
      'A szkriptfuttató program saját hibából leállt.';

  @override
  String get codeExecutionEndedStart =>
      'A szkriptfuttató program nem tudott elindulni.';

  @override
  String get codeExecutionEndedLockdown =>
      'A szkriptfuttató program nem tudta teljesen korlátozni magát, ezért a szkript nem futott le.';

  @override
  String get codeExecutionEndedExited =>
      'A szkriptfuttató program a szkript befejezése előtt leállt.';

  @override
  String get codeExecutionEndedRunnerBrokeRules =>
      'A szkriptfuttató program megsértette a rá vonatkozó szabályokat, ezért leállították.';

  @override
  String get codeExecutionEndedUnresponsive =>
      'A szkriptfuttató program nem válaszolt, ezért leállították.';

  @override
  String get codeExecutionEndedHostError =>
      'A szerver hibát okozott a szkript futtatása közben.';

  @override
  String get codeExecutionRunningNote =>
      'Még fut. Az eszközhívások itt jelennek meg, ahogy befejeződnek, az eredmény pedig a végén.';

  @override
  String codeModeServerWorkspaceShare(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Egy munkaterület szkriptjei ezekből legfeljebb $count darabot használhatnak.',
      one:
          'Egy munkaterület szkriptjei ezekből legfeljebb 1 darabot használhatnak.',
    );
    return '$_temp0';
  }

  @override
  String get wakeOriginGoal => 'Cél';

  @override
  String get wakeOriginGoalCheck => 'Célellenőrzés';

  @override
  String get wakeOriginGoalReview => 'Cél-átnézés';

  @override
  String get wakeOriginSchedule => 'Ütemezés';

  @override
  String get wakeOriginWatch => 'Figyelő';

  @override
  String wakeOriginReplyFrom(String source, String agent) {
    String _temp0 = intl.Intl.selectLogic(source, {
      'parent': 'Válasz a szülőbeszélgetéstől',
      'other': 'Válasz tőle: $agent',
    });
    return '$_temp0';
  }

  @override
  String get wakeOriginReply => 'Válasz';

  @override
  String wakeOriginMessageFrom(String source, String agent) {
    String _temp0 = intl.Intl.selectLogic(source, {
      'parent': 'Üzenet a szülőbeszélgetéstől',
      'other': 'Üzenet tőle: $agent',
    });
    return '$_temp0';
  }

  @override
  String get wakeOriginMessage => 'Üzenet';

  @override
  String wakeOriginWorkFinishedBy(String source, String agent) {
    String _temp0 = intl.Intl.selectLogic(source, {
      'parent': 'Befejezett munka a szülőbeszélgetéstől',
      'other': 'Befejezett munka tőle: $agent',
    });
    return '$_temp0';
  }

  @override
  String get wakeOriginWorkFinished => 'Befejezett munka';

  @override
  String get wakeOriginLimitReset => 'Korlát visszaállása';

  @override
  String get wakeOriginRecovery => 'Helyreállítás';

  @override
  String get wakeOriginAssignment => 'Hozzárendelés';

  @override
  String get wakeOriginPipelineStep => 'Pipeline-lépés';

  @override
  String get wakeOriginImprovementReview => 'Fejlesztési átnézés';

  @override
  String get wakeKindStopped =>
      'A futtatást valaki leállította, ezért visszatartva.';

  @override
  String get wakeKindAttempts => 'A kézbesítés háromszor sikertelen volt.';

  @override
  String get wakeKindAgentDeleted => 'A beszélgetés már nem létezik.';

  @override
  String get wakeKindAgentNotDispatchable => 'A gyermekbeszélgetést lezárták.';

  @override
  String get wakeKindConversationArchived => 'A beszélgetés archiválva van.';

  @override
  String get wakeKindPersonRemoved =>
      'Az a személy, akinek a nevében fut, kilépett a munkaterületről.';

  @override
  String get wakeKindBudgetBlocked => 'Egy költségkeret blokkolja a futtatást.';

  @override
  String get wakeKindTakeOver => 'Egy személy átvette a worktree-t.';

  @override
  String get wakeKindRateCapConversation =>
      'Ez a beszélgetés az elmúlt órában ébresztőkből 30 futtatást indított.';

  @override
  String get wakeKindRateCapWorkspace =>
      'Ez a munkaterület az elmúlt órában ébresztőkből 300 futtatást indított.';

  @override
  String get wakeKindLiveRunNoInput =>
      'Az ügynök itteni futó futtatása nem fogad bemenetet.';

  @override
  String get wakeKindLiveRunOtherOptions =>
      'Az ügynök itteni futó futtatása másként fut, ezért ez utána indít saját futtatást.';

  @override
  String get wakeKindLiveRunOtherPerson =>
      'Az ügynök itteni futó futtatása más személy nevében fut, ezért ez utána indít saját futtatást.';

  @override
  String get wakeKindDispatchRefused => 'A futtatás nem tudott elindulni.';

  @override
  String get wakeKindSandboxUnavailable =>
      'Csak olvasható futtatáshoz nincs elérhető homokozó.';

  @override
  String get wakeKindReadOnlyUnavailable =>
      'Ennek az ügynöknek a háttere nem tud csak olvasható futtatást fenntartani.';

  @override
  String get wakeKindServerStopped =>
      'A szerver újraindítása leállította a futtatást.';

  @override
  String get wakeKindServerRestarted =>
      'A szerver újraindult egy személy futtatása közben.';

  @override
  String get wakeKindGuardFailed =>
      'A kézbesítés előtti ellenőrzés sikertelen volt.';

  @override
  String get wakeKindLimit =>
      'A szolgáltató használati korlátjának visszaállására vár.';

  @override
  String get wakeKindLimitRunLive =>
      'A használati korlátnál lévő futtatás végére vár.';

  @override
  String get wakeKindWakeMissed => 'A szerver leállása alatt kimaradt.';

  @override
  String get wakeKindPipelineRunEnded =>
      'A hozzá tartozó pipeline-futtatás véget ért.';

  @override
  String get wakeKindGoalEnded => 'A hozzá tartozó cél véget ért.';

  @override
  String get wakeKindGoalBudgetExhausted =>
      'A hozzá tartozó cél elhasználta a költségkeretét.';

  @override
  String get wakeKindGoalReviewStale =>
      'A cél megváltozott a hozzá kért átnézés óta.';

  @override
  String get wakeKindGoalPaused => 'A hozzá tartozó cél szüneteltetve van.';

  @override
  String get wakeKindGoalHeld => 'A hozzá tartozó cél visszatartva van.';

  @override
  String get wakeKindGoalStopped => 'A hozzá tartozó célt leállították.';

  @override
  String get wakeKindAskSettled =>
      'A kérdés, amelyre válaszol, már le van zárva.';

  @override
  String get wakeKindRuleEnded => 'Az ütemezése véget ért.';

  @override
  String get wakeKindUnknown => 'Ebben a verzióban nem ismert ok:';

  @override
  String wakeStripHeader(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ébresztő vár',
      one: '1 ébresztő vár',
    );
    return '$_temp0';
  }

  @override
  String wakeStripDue(String time) {
    return 'Esedékes: $time';
  }

  @override
  String get wakeStripDueNow => 'Most esedékes';

  @override
  String get wakeStripHeld => 'Visszatartva';

  @override
  String wakeStripExpires(String time) {
    return 'Lejár: $time';
  }

  @override
  String wakeStripAttempt(int attempt) {
    return '$attempt. kísérlet';
  }

  @override
  String get wakeStripCancel => 'Ébresztő törlése';

  @override
  String get wakeStripDeliverNow => 'Kézbesítés most';

  @override
  String get wakeStripResume => 'Folytatás';

  @override
  String get wakeStripDismiss => 'Elvetés';

  @override
  String get wakeStripResumeAll => 'Mind folytatása';

  @override
  String get wakeStripResumeOnlyTheirs =>
      'Csak az a személy folytathatja, akinek a futtatása ez.';

  @override
  String get wakeReceiptStarted => 'Futtatás indult.';

  @override
  String get wakeReceiptPushed => 'Átadva a futó futtatásnak.';

  @override
  String wakeReceiptWaiting(String reason) {
    return 'Még vár. $reason';
  }

  @override
  String wakeReceiptSkipped(String reason) {
    return 'Nem lett kézbesítve. $reason';
  }

  @override
  String get wakeReceiptDuplicate => 'Már kézbesítve.';

  @override
  String wakeReleased(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ébresztő folytatva.',
      one: '1 ébresztő folytatva.',
      zero: 'Nem folytattunk semmit.',
    );
    return '$_temp0';
  }

  @override
  String get wakeRefusalNotYours =>
      'Ez az ébresztő egy másik személy nevében fut. Csak ő kézbesítheti vagy folytathatja.';

  @override
  String get wakeRefusalSettled => 'Ez az ébresztő már le van zárva.';

  @override
  String heldSteeringHeader(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count visszatartott üzenet',
      one: '1 visszatartott üzenet',
    );
    return '$_temp0';
  }

  @override
  String get heldSteeringResume => 'Visszatartott üzenetek küldése';

  @override
  String get heldSteeringDelete => 'Visszatartott üzenet törlése';

  @override
  String heldSteeringReleased(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count visszatartott üzenet elküldve.',
      one: '1 visszatartott üzenet elküldve.',
      zero: 'Nincs visszatartott üzenet.',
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
          'Felébresztette az ellenőrzőt $countString várakozó elem miatt',
      'unnamed':
          'Felébresztette ennek a beszélgetésnek az ügynökét $countString várakozó elem miatt',
      'other': 'Felébresztette: $agent, $countString várakozó elem miatt',
    });
    String _temp1 = intl.Intl.selectLogic(who, {
      'checker': 'Felébresztette az ellenőrzőt',
      'unnamed': 'Felébresztette ennek a beszélgetésnek az ügynökét',
      'other': 'Felébresztette: $agent',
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
      'checker': 'Az ellenőrzőnek szóló ébresztést nem kézbesítettük.',
      'unnamed':
          'Ennek a beszélgetésnek az ügynökének szóló ébresztést nem kézbesítettük.',
      'other': '$agent egyik ébresztőjét nem kézbesítettük.',
    });
    return '$_temp0';
  }

  @override
  String workFeedWakeMissed(String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'checker':
          'A szerver leállása alatt kimaradt az ellenőrzőnek szóló ébresztés.',
      'unnamed':
          'A szerver leállása alatt kimaradt ennek a beszélgetésnek az ügynökének szóló ébresztés.',
      'other':
          '$agent egyik ütemezett ébresztője kimaradt a szerver leállása alatt.',
    });
    return '$_temp0';
  }

  @override
  String workFeedScheduleCreated(String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'unnamed': 'Ütemezés beállítva ennek a beszélgetésnek az ügynökéhez.',
      'other': 'Ütemezés beállítva: $agent.',
    });
    return '$_temp0';
  }

  @override
  String workFeedScheduleEnded(String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'unnamed': 'Ennek a beszélgetésnek az ügynökének ütemezése véget ért.',
      'other': '$agent ütemezése véget ért.',
    });
    return '$_temp0';
  }

  @override
  String get workFeedOpenSchedule => 'Ütemezés megnyitása';

  @override
  String workFeedNoteFromAgent(String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'unnamed':
          'Ennek a beszélgetésnek az ügynöke saját szavaival hagyott magának ezt a jegyzetet:',
      'other': '$agent saját szavaival hagyott magának ezt a jegyzetet:',
    });
    return '$_temp0';
  }

  @override
  String get workFeedNoteFromPerson =>
      'Egy személy által beállított emlékeztető:';

  @override
  String workFeedLimitParkHeld(String provider, String time) {
    return '$provider használati korlátján szüneteltetve. A korlát ekkor áll vissza: $time.';
  }

  @override
  String workFeedLimitParkPending(String provider, String time) {
    return '$provider használati korlátján szüneteltetve. Ekkor folytatódik: $time.';
  }

  @override
  String workFeedLimitParkResumed(String provider) {
    return 'Folytatva $provider használati korlátja után.';
  }

  @override
  String workFeedLimitParkGone(String provider) {
    return 'Már nem vár $provider használati korlátjára.';
  }

  @override
  String get workFeedLimitParkResume => 'Folytatás';

  @override
  String get workFeedLimitParkCancel => 'Mégse';

  @override
  String workFeedStillInFlight(String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'unnamed':
          'A tömörítés után ennek a beszélgetésnek az ügynöke számára átadott állapot',
      'other': 'A tömörítés után $agent számára átadott állapot',
    });
    return '$_temp0';
  }

  @override
  String get workFeedShowDetails => 'Részletek megjelenítése';

  @override
  String get workFeedHideDetails => 'Részletek elrejtése';

  @override
  String get workFeedCommandRefused => 'A parancsot a szerver elutasította.';

  @override
  String get wakeRuleEndFired => 'Egyszer lefutott.';

  @override
  String get wakeRuleEndExpired => 'Elérte a befejezési dátumát.';

  @override
  String get wakeRuleEndRunCap => 'Felhasználta a futtatásait.';

  @override
  String get wakeRuleEndCostCap => 'Elérte a költségplafonját.';

  @override
  String get wakeRuleEndGoalEnded => 'A hozzá tartozó cél véget ért.';

  @override
  String get wakeRuleEndCancelled => 'Törölték.';

  @override
  String get wakeRuleEndMemberRemoved =>
      'Az a személy, akié, kilépett a munkaterületről.';

  @override
  String get wakeRuleEndInvalidRow =>
      'A tárolt beállításait nem lehetett beolvasni.';

  @override
  String get wakeRuleRefusalIntervalTooShort =>
      'Az időköz túl rövid. Válasszon hosszabbat.';

  @override
  String get wakeRuleRefusalTooSoon =>
      'Ez az időpont túl közeli. Válasszon későbbit.';

  @override
  String get wakeRuleRefusalLineageEnded =>
      'Ez az ébresztőlánc felhasználta a futtatásait vagy az idejét.';

  @override
  String get wakeRuleRefusalWatchTargetUnreadable =>
      'Nem olvasható, mit figyelne ez.';

  @override
  String get wakeRuleRefusalExpiryRequired =>
      'Adjon meg befejezést, például --days 3.';

  @override
  String get wakeRuleRefusalLimitReached =>
      'Ebben a beszélgetésben már annyi ütemezés van, amennyi megengedett.';

  @override
  String get wakeRuleRefusalInvalidWhen => 'Az időpontot nem lehet értelmezni.';

  @override
  String get wakeRuleRefusalNoteTooLong => 'A jegyzet túl hosszú.';

  @override
  String get wakeRuleRefusalExpiryTooLong => 'A befejezés túl messze van.';

  @override
  String get wakeRuleRefusalLimitOutOfRange =>
      'A futtatás, a nap vagy a költségkeret korlátja kívül esik a tartományon.';

  @override
  String get wakeRuleRefusalNextOutsideLoop =>
      'Csak egy ciklus választhatja meg a saját következő időpontját.';

  @override
  String get wakeRuleRefusalWatchRefused => 'Ezt nem lehet figyelni.';

  @override
  String get wakeRuleRefusalRuleEnded => 'Ez az ütemezés már véget ért.';

  @override
  String get wakeRuleRefusalNotYours => 'Ez az ütemezés másé.';

  @override
  String get workRefusalUnknown => 'A szerver ezt elutasította:';

  @override
  String get goalRefusalAlreadyActive =>
      'Ebben a beszélgetésben már van aktív cél.';

  @override
  String get goalRefusalNotInReview => 'Ez a cél nem vár átnézésre.';

  @override
  String get goalRefusalEvidenceIncomplete => 'A cél bizonyítékai hiányosak.';

  @override
  String get goalRefusalClaimPending =>
      'A cél késznek jelölését még ellenőrzik.';

  @override
  String get goalRefusalNotActiveSegment =>
      'Ennek a célnak nincs futó szakasza.';

  @override
  String get goalRefusalNotYours =>
      'Ezt csak az teheti meg, aki ezt a célt indította.';

  @override
  String get goalRefusalNotPaused => 'Előbb szüneteltesse a célt.';

  @override
  String get goalRefusalContractInvalid =>
      'A cél szerződését nem lehet beolvasni.';

  @override
  String get goalRefusalCommandInvalid =>
      'Ezt a /goal parancsot nem lehet értelmezni.';

  @override
  String goalCardWorking(int segment) {
    return 'Fut · $segment. szakasz';
  }

  @override
  String get goalCardWaiting => 'A következő ébresztőre vár';

  @override
  String get goalCardVerifying => 'Ellenőrzi, hogy kész-e';

  @override
  String goalCardLimitUntil(String time) {
    return 'Használati korlátnál szüneteltetve · folytatódik: $time';
  }

  @override
  String get goalCardLimit => 'Használati korlátnál szüneteltetve';

  @override
  String get goalCardPerson => 'Személyre vár';

  @override
  String get goalCardByPerson => 'Egy személy szüneteltette';

  @override
  String get goalCardNeedsReview =>
      'Átnézésre vár: azt állítja, hogy kész, de semmi sem erősítette meg';

  @override
  String goalCardSegments(int run, int max) {
    return '$run. szakasz, összesen $max';
  }

  @override
  String goalCardSegmentsNoCap(int run) {
    return '$run. szakasz';
  }

  @override
  String goalCardMoney(String spent, String cap) {
    return '$spent / $cap';
  }

  @override
  String goalCardTimeLeft(String time) {
    return '$time van hátra';
  }

  @override
  String get goalCardOverdue => 'Lejárt a határidő';

  @override
  String get goalCardDoneMeans => 'Kész, ha';

  @override
  String get goalCardChecks => 'Ellenőrzések';

  @override
  String get goalCardCheckPassed => 'Sikeres';

  @override
  String goalCardCheckFailed(int code) {
    return 'Sikertelen · kilépési kód: $code';
  }

  @override
  String get goalCardCheckTimedOut => 'Lejárt az idő';

  @override
  String get goalCardCheckNotRerun => 'Nem futott újra: semmi sem változott';

  @override
  String get goalCardCheckBroken => 'Nem tud futni';

  @override
  String get goalCardCheckNotRun => 'Még nem futott';

  @override
  String get goalCardCriterionMet => 'Teljesült';

  @override
  String get goalCardCriterionUnmet => 'Nem teljesült';

  @override
  String get goalCardCriterionCannotTell => 'Nem megállapítható';

  @override
  String get goalCardVerdictPass => 'Legutóbbi ellenőrzés: kész';

  @override
  String get goalCardVerdictFail => 'Legutóbbi ellenőrzés: nincs kész';

  @override
  String get goalCardVerdictCannotVerify =>
      'Legutóbbi ellenőrzés: nem derült ki';

  @override
  String get goalCardConcerns => 'Aggályok';

  @override
  String goalCardVerifiedBy(String agent) {
    return 'Ellenőrizte: $agent';
  }

  @override
  String get goalCardVerifiedBySelf =>
      'Saját maga ellenőrizte (nincs külön ellenőrző)';

  @override
  String get goalCardClosedByPerson =>
      'Egy személy zárta le sikeres ellenőrzés nélkül';

  @override
  String get goalCardNoMachineCheck => 'Nincs gépi ellenőrzés';

  @override
  String get goalCardAddCheck => 'Ellenőrzés hozzáadása';

  @override
  String get goalCardOpen => 'Cél megnyitása';

  @override
  String get goalCardApprove => 'Befejezés jóváhagyása';

  @override
  String get goalCardApproveTitle => 'Lezárja késznek ezt a célt?';

  @override
  String get goalCardApproveBody =>
      'Semmi sem erősítette meg. Az Ön szava alapján zárja le, a cél pedig rögzíti, hogy egy személy ellenőrzés nélkül zárta le.';

  @override
  String get goalCardApproveConfirm => 'Lezárás késznek';

  @override
  String get goalCardResumeNotYours =>
      'A folytatás és a költségkeret emelése annak a személynek a joga, aki indította.';

  @override
  String get goalHoldDetailStalled =>
      'Az utolsó szakaszaiban nem volt előrehaladás.';

  @override
  String get goalHoldDetailStalledWaiting =>
      'Vár, az előrehaladás nélküli szakaszok után.';

  @override
  String get goalHoldDetailVerificationFailed =>
      'Az utolsó ellenőrzés sikertelen volt.';

  @override
  String get goalHoldDetailCannotVerify =>
      'Az ellenőrző nem tudta megállapítani, hogy kész-e.';

  @override
  String get goalHoldDetailSandboxUnavailable =>
      'Nincs elérhető homokozó az ellenőrzések futtatásához.';

  @override
  String get goalHoldDetailCheckerUnavailable =>
      'Az ellenőrző ügynöke nem elérhető. Válasszon másikat, majd folytassa.';

  @override
  String get goalHoldDetailCheckBroken => 'Ez az ellenőrzés nem futhat:';

  @override
  String get goalHoldDetailWakeSkipped => 'Az ébresztőjét nem kézbesítettük.';

  @override
  String get goalHoldDetailClaimPending =>
      'A késznek jelölését egy ellenőrzés várja.';

  @override
  String get goalHoldDetailUnanswered =>
      'Egy személynek szóló kérdés vagy jóváhagyási kérés válasz nélkül maradt.';

  @override
  String get goalHoldDetailLimitParks =>
      'Túl gyakran érte el a használati korlátot. Nézze át, majd folytassa.';

  @override
  String get goalHoldDetailInput => 'Válaszra vár a beszélgetésben.';

  @override
  String get slashHintGoal =>
      'Dolgozzon egy célon, amíg kész nincs. Kapcsolók: --check, --checker, --fresh, --unattended';

  @override
  String get slashHintLoop =>
      'Ismételjen egy feladatot adott időközönként vagy az ügynök ütemében';

  @override
  String get slashHintSchedule =>
      'Futtasson egy feladatot később: 2h múlva, 09:00-kor vagy cron szerint';

  @override
  String get slashHintRefine =>
      'Nézze át a beszélgetés munkáját, és javasoljon fejlesztéseket';

  @override
  String get notifGoalCompleted => 'Cél kész';

  @override
  String get notifGoalFailed => 'A cél sikertelen';

  @override
  String get notifGoalCancelled => 'A célt törölték';

  @override
  String get notifGoalBudgetExhausted => 'A cél elhasználta a költségkeretét';

  @override
  String get notifGoalNeedsReview => 'Egy cél az Ön átnézésére vár';

  @override
  String get notifGoalNeedsPerson => 'Egy célnak szüksége van Önre';

  @override
  String get notifGoalOnHold => 'Egy cél várakozik';

  @override
  String get notifWakeRuleEnded => 'Egy ütemezés véget ért';

  @override
  String notifWaitingDigest(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dolog vár Önre',
      one: '1 dolog vár Önre',
    );
    return '$_temp0';
  }

  @override
  String notifImprovementProposed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fejlesztési javaslat érkezett',
      one: 'Javaslat érkezett egy fejlesztésre',
    );
    return '$_temp0';
  }

  @override
  String get notifPipelineRunHeld =>
      'Egy pipeline-futtatás a költségkereténél várakozik';

  @override
  String notifPipelineRunHeldBody(String spent, String cap) {
    return 'Elköltve: $spent / $cap';
  }

  @override
  String get inboxGoalNeedsReview => 'A cél átnézésre vár';

  @override
  String get inboxGoalNeedsPerson => 'A célnak szüksége van Önre';

  @override
  String get inboxImprovementProposed => 'Fejlesztés javasolva';

  @override
  String get improvementRefusalAlreadyDecided =>
      'Valaki már döntött erről a javaslatról.';

  @override
  String get improvementRefusalCampaignRequired =>
      'Ez a változtatás nem ment át a jelenlegi készséggel szembeni kiértékelésen, vagy a készség a mérés után változott. Futtassa újra a kiértékelést.';

  @override
  String get improvementRefusalChangedSince =>
      'A cél megváltozott, mióta ezt javasolták. Utasítsa el, és hagyja, hogy az ügynök újra javasoljon.';

  @override
  String get improvementRefusalTargetMissing =>
      'Amit ez a javaslat módosít, már nem létezik.';

  @override
  String get improvementRefusalCampaignState =>
      'A kiértékelés jelenlegi állapotában nem indulhat el vagy fejeződhet be.';

  @override
  String get improvementRefusalReviewCooldown =>
      'Ezt a beszélgetést nemrég átnézték. Próbálja újra később.';

  @override
  String get improvementRefusalAdminRequired =>
      'Erről a javaslatról csak egy munkaterület-adminisztrátor dönthet.';

  @override
  String get improvementKindMemoryFact => 'Memóriatény';

  @override
  String get improvementKindPolicy => 'Szabályzat';

  @override
  String get improvementKindSkillEdit => 'Készségmódosítás';

  @override
  String get improvementKindSkillNew => 'Új készség';

  @override
  String get improvementScopeRepository => 'Ez a tároló';

  @override
  String get improvementScopeWorkspace => 'Az egész munkaterület';

  @override
  String get improvementStatusProposed => 'Javasolt';

  @override
  String get improvementStatusAccepted => 'Elfogadva';

  @override
  String get improvementStatusRejected => 'Elutasítva';

  @override
  String get improvementStatusRolledBack => 'Visszavonva';

  @override
  String get improvementStatusExpired => 'Lejárt';

  @override
  String get improvementOperationAdd => 'Hozzáad';

  @override
  String get improvementOperationReplace => 'Lecserél';

  @override
  String get improvementOperationRemove => 'Eltávolít';

  @override
  String scheduleTriggerOnce(String time) {
    return 'Egyszer, $time';
  }

  @override
  String scheduleTriggerEvery(String interval) {
    return 'Minden $interval';
  }

  @override
  String scheduleTriggerCron(String cron, String zone) {
    return 'Az ütemterv szerint: $cron ($zone)';
  }

  @override
  String get scheduleTriggerSelfPaced => 'Az ügynök dönti el, 1–60 perc között';

  @override
  String get scheduleTriggerPrChecks =>
      'Amikor a pull request ellenőrzései befejeződnek';

  @override
  String scheduleTriggerPrChecksOf(String pr) {
    return 'Amikor a(z) $pr ellenőrzései befejeződnek';
  }

  @override
  String get scheduleTriggerPrReview =>
      'Amikor a pull requestre érkezik átnézés vagy válasz';

  @override
  String scheduleTriggerPrReviewOf(String pr) {
    return 'Amikor a(z) $pr átnézést vagy választ kap';
  }

  @override
  String get scheduleTriggerPrMerged => 'Amikor a pull request összefésülődik';

  @override
  String scheduleTriggerPrMergedOf(String pr) {
    return 'Amikor a(z) $pr összefésülődik';
  }

  @override
  String get scheduleTriggerEnvironment =>
      'Amikor a környezet egy feladata befejeződik vagy kész lesz';

  @override
  String scheduleTriggerTicket(String id) {
    return 'Amikor a(z) $id jegy lezárul';
  }

  @override
  String scheduleTriggerPipelineRun(String id) {
    return 'Amikor a(z) $id pipeline-futtatás véget ér';
  }

  @override
  String get goalNextWaiting =>
      'Akkor folytatódik, amikor megérkezik, amire vár.';

  @override
  String get goalNextVerifying =>
      'Amikor az ellenőrzések és az átnézés befejeződnek, befejeződik, vagy tovább dolgozik.';

  @override
  String get goalNextLimit =>
      'A használati korlát visszaállásakor folytatódik.';

  @override
  String get goalNextPerson =>
      'Akkor folytatódik, amikor valaki megválaszolja a kérdését vagy a jóváhagyási kérését.';

  @override
  String get goalNextByPerson =>
      'Addig szüneteltetve marad, amíg valaki folytatja.';

  @override
  String get goalNextNeedsReview =>
      'Hagyja jóvá késznek, vagy folytassa, hogy tovább dolgozzon.';

  @override
  String get goalNextWorking =>
      'Szakaszonként dolgozik tovább, amíg kész nincs, vagy el nem éri a korlátot.';

  @override
  String get goalContractAddCheck => 'Ellenőrzés hozzáadása';

  @override
  String goalContractChecksFull(int max) {
    return 'Egy célnak legfeljebb $max ellenőrzése lehet.';
  }

  @override
  String goalContractChecksCount(int count, int max) {
    return '$count / $max ellenőrzés';
  }

  @override
  String get goalContractCheckTaskHint =>
      'A környezet feladatának neve, például test';

  @override
  String get goalContractCheckCommandHint => 'Parancs, például make test';

  @override
  String get goalContractCheckWhere => 'Hol fut';

  @override
  String get goalContractCheckInWorktree => 'A worktree-ben';

  @override
  String get goalContractCheckInEnvironment => 'Környezeti feladat';

  @override
  String get goalContractSecondsSuffix => 'mp';

  @override
  String goalContractTimeoutRange(int max) {
    return '1 és $max másodperc között';
  }

  @override
  String get goalContractRemoveCheck => 'Ellenőrzés eltávolítása';

  @override
  String get goalContractDoneMeans => 'Kész, ha';

  @override
  String get goalContractDoneMeansHelp =>
      'Minden feltétel egy olyan dolog, amit az átnézők megerősíthetnek.';

  @override
  String get goalContractCriterionHint =>
      'A kiadási jegyzetek felsorolják az összes összefésült változtatást';

  @override
  String goalContractCriterionTooLong(int max) {
    return 'Legfeljebb $max karakter.';
  }

  @override
  String get goalContractRemoveCriterion => 'Feltétel eltávolítása';

  @override
  String get goalContractAddCriterion => 'Feltétel hozzáadása';

  @override
  String goalContractCriteriaFull(int max) {
    return 'Egy célnak legfeljebb $max feltétele lehet.';
  }

  @override
  String goalContractCriteriaCount(int count, int max) {
    return '$count / $max feltétel';
  }

  @override
  String get goalContractChecks => 'Ellenőrzések';

  @override
  String get goalContractChecksHelp =>
      'A szerver ezeket futtatja, amikor az ügynök azt mondja, hogy kész. Ellenőrzés nélküli cél csak az átnézésre támaszkodik.';

  @override
  String get goalContractBoundaries => 'Korlátok';

  @override
  String get goalContractBoundariesHint => 'Ne módosítsa a nyilvános API-t';

  @override
  String get goalContractStopWhen => 'Álljon meg és kérdezzen, ha';

  @override
  String get goalContractStopWhenHint => 'Egy migráció adatot törölne';

  @override
  String get goalContractEditTitle => 'Kész feltételeinek szerkesztése';

  @override
  String get goalCheckerLabel => 'Ellenőrző';

  @override
  String get goalCheckerNone => 'Nincs külön ellenőrző';

  @override
  String get goalCheckerNoneWeaker =>
      'Külön ellenőrző nélkül az ügynök a saját munkáját nézi át, ami kevesebbet fog meg.';

  @override
  String goalCheckerRecommend(String agent) {
    return 'Például $agent: egy másik szolgáltatón lévő ellenőrző kisebb valószínűséggel osztozik ugyanazokon a vakfoltokon.';
  }

  @override
  String get goalCheckerRecommendGeneric =>
      'A célügynöktől eltérő szolgáltatón lévő ellenőrző kisebb valószínűséggel osztozik a vakfoltjain.';

  @override
  String raiseCapSpentOf(String spent, String cap) {
    return 'Eddig elköltve: $spent a(z) $cap keretből.';
  }

  @override
  String get raiseCapNewCap => 'Új keret dollárban';

  @override
  String raiseCapMustExceed(String cap) {
    return 'Adjon meg $cap-nál nagyobb összeget.';
  }

  @override
  String get raiseCapConfirm => 'Keret emelése';

  @override
  String goalPursuedBy(String agent) {
    return 'Dolgozik rajta: $agent';
  }

  @override
  String get goalOpenConversation => 'Beszélgetés megnyitása';

  @override
  String goalStarted(String time) {
    return 'Indítva: $time';
  }

  @override
  String get goalStopTitle => 'Leállítja ezt a célt?';

  @override
  String get goalStopBody =>
      'Az ügynök véglegesen abbahagyja rajta a munkát. Az eddigi munkája megmarad a beszélgetésben.';

  @override
  String get goalRaiseBudgetTitle => 'Költségkeret emelése és folytatás';

  @override
  String get goalRaiseBudgetAction => 'Költségkeret emelése';

  @override
  String get goalSectionNow => 'Jelenleg';

  @override
  String get goalFactSegments => 'Szakaszok';

  @override
  String get goalFactMoney => 'Elköltve';

  @override
  String get goalFactDeadline => 'Határidő';

  @override
  String get goalFactNoProgress => 'Előrehaladás nélkül';

  @override
  String get goalNoDeadline => 'Nincs';

  @override
  String goalDeadlineWithLeft(String time, String left) {
    return '$time, $left van hátra';
  }

  @override
  String goalNoProgressCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Az utolsó $count szakasz nem hozott előrehaladást',
      one: 'Az utolsó szakasz nem hozott előrehaladást',
    );
    return '$_temp0';
  }

  @override
  String get goalObjective => 'Célkitűzés';

  @override
  String get goalSectionContract => 'Mit jelent a kész';

  @override
  String get goalContractPauseFirst =>
      'Szüneteltesse a célt, ha módosítaná, mit jelent a kész, vagy hogy ki ellenőrzi.';

  @override
  String get goalContractEdit => 'Szerkesztés';

  @override
  String get goalCheckerChange => 'Ellenőrző módosítása';

  @override
  String get goalContractNone =>
      'Még semmi sincs leírva. Az ügynök dönt arról, hogy kész-e.';

  @override
  String get goalCheckerSelf =>
      'Nincs külön ellenőrző: az ügynök maga ellenőrzi a munkáját.';

  @override
  String goalCheckerIs(String agent) {
    return 'Ellenőrzi: $agent';
  }

  @override
  String goalCheckWorktree(int seconds) {
    return 'A worktree-ben, legfeljebb $seconds mp';
  }

  @override
  String goalCheckEnvironmentTask(int seconds) {
    return 'Környezeti feladat, legfeljebb $seconds mp';
  }

  @override
  String get goalSectionVerification => 'Ellenőrzés';

  @override
  String get goalNotVerifiedYet =>
      'Még nincs ellenőrizve. Az ügynök nem jelezte, hogy kész.';

  @override
  String goalVerificationRound(int round, int total, String time) {
    return '$round. kör a(z) $total-ból, $time';
  }

  @override
  String get goalVerificationClaim => 'Amit az ügynök állít';

  @override
  String get goalCheckOutputTail => 'Kimenet (az utolsó sorok)';

  @override
  String goalCheckExitCode(int code) {
    return 'Sikeres · kilépési kód: $code';
  }

  @override
  String get goalVerificationReview => 'Átnézés';

  @override
  String get goalVerificationNoVerdict => 'Még nincs átnézés.';

  @override
  String goalVerdictItem(String criterion, String state) {
    return '$criterion · $state';
  }

  @override
  String get goalSectionSchedules => 'Ütemezések és ébresztők';

  @override
  String get goalNoSchedules => 'Nincs ütemezés vagy függőben lévő ébresztő.';

  @override
  String get goalPendingWakes => 'Függőben lévő ébresztők';

  @override
  String workListGroup(String label, int count) {
    return '$label · $count';
  }

  @override
  String get goalNotFound =>
      'Ez a cél nem létezik, vagy olyan területen van, amelyet nem nyithat meg.';

  @override
  String get scheduleStatusActive => 'Aktív';

  @override
  String get scheduleStatusPaused => 'Szüneteltetve';

  @override
  String get scheduleStatusEnded => 'Véget ért';

  @override
  String get scheduleWhenBusySkip =>
      'Kihagyja az indítást, amíg az ügynök elfoglalt';

  @override
  String get scheduleWhenBusyQueue => 'Megvárja, amíg az ügynök szabad lesz';

  @override
  String get scheduleDeliverRun => 'Futtatást indít';

  @override
  String get scheduleDeliverNotify => 'Csak értesít';

  @override
  String get scheduleNew => 'Új ütemezés';

  @override
  String get schedulesEmpty => 'Nincs ütemezés vagy figyelő';

  @override
  String get schedulesEmptyHint =>
      'Az ügynökök a /loop és a /schedule paranccsal állítják be őket, vagy Ön is létrehozhat egyet.';

  @override
  String scheduleOwnedBy(String name) {
    return 'Tulajdonos: $name';
  }

  @override
  String scheduleRunsSkips(int runs, int skips) {
    String _temp0 = intl.Intl.pluralLogic(
      runs,
      locale: localeName,
      other: '$runs futtatás',
      one: '1 futtatás',
    );
    String _temp1 = intl.Intl.pluralLogic(
      skips,
      locale: localeName,
      other: '$skips kihagyás',
      one: '1 kihagyás',
      zero: 'nincs kihagyás',
    );
    return '$_temp0, $_temp1';
  }

  @override
  String scheduleExpires(String time) {
    return 'Véget ér: $time';
  }

  @override
  String scheduleHeldSince(String time) {
    return 'Visszatartva ettől: $time. A beszélgetést leállították. Egy üzenet ott, vagy a visszatartott ébresztők folytatása újra elindítja.';
  }

  @override
  String scheduleNextFires(String times) {
    return 'Következő: $times';
  }

  @override
  String get schedulesTitle => 'Ütemezések';

  @override
  String get schedulesSubtitle =>
      'Ütemezések, ciklusok és figyelők, amelyek felébresztik az ügynököket.';

  @override
  String get scheduleWhenLabel => 'Mikor indul';

  @override
  String get scheduleWhenEvery => 'Ismétlődve, minden…';

  @override
  String get scheduleWhenCron => 'Cron-ütemezés szerint';

  @override
  String get scheduleWhenOnceIn => 'Egyszer, ennyi idő múlva…';

  @override
  String get scheduleWhenOnceAt => 'Egyszer, a következő…';

  @override
  String get scheduleDurationLabel => 'Időköz';

  @override
  String get scheduleDurationHelp =>
      'Használjon s, m, h vagy d egységet, például 30m vagy 1h30m. Az ismétlések legalább 60 másodpercenként történnek.';

  @override
  String get scheduleDurationInvalid =>
      'Ez nem időtartam, például 30m vagy 2h.';

  @override
  String get scheduleHour => 'Óra';

  @override
  String get scheduleMinute => 'Perc';

  @override
  String get scheduleCronLabel => 'Cron (perc óra nap hónap hét napja)';

  @override
  String get scheduleCronInvalid =>
      'Ez nem olyan öt mezős cron-kifejezés, amely indulna.';

  @override
  String get scheduleTimeInvalid =>
      'Ez nem egy jövőbeli időpont, például 09:00 vagy 2026-11-21T09:00Z.';

  @override
  String scheduleDaysRange(int max) {
    return '1 és $max nap között.';
  }

  @override
  String scheduleOptionUnknown(String option) {
    return 'A(z) $option nem érvényes beállítás.';
  }

  @override
  String get scheduleLimits => 'Korlátok';

  @override
  String get schedulePresetWeekdays => 'Hétköznapokon 09:00-kor';

  @override
  String get schedulePresetDaily => 'Minden nap 09:00-kor';

  @override
  String get schedulePresetHourly => 'Óránként, egész órakor';

  @override
  String get scheduleZoneLabel => 'Időzóna';

  @override
  String get scheduleZoneHelp => 'Üresen a munkaterület időzónája.';

  @override
  String get scheduleZoneInvalid => 'Ez nem időzóna, például Europe/Berlin.';

  @override
  String get scheduleCreateTitle => 'Új ütemezés';

  @override
  String get scheduleSpaceLabel => 'Tér';

  @override
  String get scheduleSpaceHint => 'Válasszon egy teret';

  @override
  String get scheduleConversationLabel => 'Beszélgetés';

  @override
  String get scheduleConversationHint => 'Válasszon egy beszélgetést';

  @override
  String get scheduleNoteLabel => 'Mivel kezdődik minden futtatás';

  @override
  String get scheduleNoteHint =>
      'Foglalja össze, mi változott éjszaka, és jelezzen minden blokkolt dolgot.';

  @override
  String get scheduleExpiresInDays => 'Véget ér (napban)';

  @override
  String get scheduleExpiresInDaysHelp => 'Üresen: 30 nap, legfeljebb 365.';

  @override
  String get scheduleMaxRuns => 'Futtatási korlát';

  @override
  String scheduleMaxRunsHelp(int max) {
    return 'Üresen: nincs korlát, legfeljebb $max.';
  }

  @override
  String get scheduleCostCap => 'Költségplafon (dollár)';

  @override
  String get scheduleCostCapHelp => 'Üresen: a munkaterület alapértelmezése.';

  @override
  String get scheduleWhenBusyLabel => 'Ha az ügynök elfoglalt';

  @override
  String get scheduleWhenBusyDefault => 'Az ilyen típus alapértelmezése';

  @override
  String get scheduleDeliverLabel => 'Minden indítás';

  @override
  String get scheduleCreate => 'Ütemezés létrehozása';

  @override
  String get scheduleExtendTitle => 'Ütemezés meghosszabbítása';

  @override
  String scheduleExtendNow(String current, String latest) {
    return 'Jelenleg eddig tart: $current. Legkésőbb eddig tarthat: $latest.';
  }

  @override
  String get scheduleExtendDays => 'Napok hozzáadása';

  @override
  String scheduleExtendTooLong(String latest) {
    return 'Legkésőbb eddig tarthat: $latest.';
  }

  @override
  String scheduleMaxRunsRange(int max) {
    return '1 és $max futtatás között.';
  }

  @override
  String scheduleCostCapRange(String max) {
    return 'Legalább 1 dollár, legfeljebb $max.';
  }

  @override
  String get scheduleExtend => 'Meghosszabbítás';

  @override
  String get scheduleRemoveTitle => 'Eltávolítja ezt az ütemezést?';

  @override
  String get scheduleDeleteTitle => 'Törli ezt az ütemezést?';

  @override
  String get scheduleRemoveBody =>
      'Eltűnik a listából. Futtatásai a beszélgetésben maradnak.';

  @override
  String get scheduleDeleteBody =>
      'Véglegesen leáll az indítás. Futtatásai a beszélgetésben maradnak.';

  @override
  String get scheduleRemove => 'Eltávolítás';

  @override
  String get scheduleDelete => 'Törlés';

  @override
  String get scheduleOwnerOnly =>
      'Folytatni vagy meghosszabbítani csak a tulajdonosa tudja.';

  @override
  String get schedulesBackToList => 'Összes ütemezés';

  @override
  String get scheduleNoteByAgent => 'Jegyzet, az ügynök írta';

  @override
  String get scheduleNoteByPerson => 'Jegyzet, egy személy írta';

  @override
  String scheduleNoteEditedBy(String name) {
    return 'Jegyzet, utoljára szerkesztette: $name';
  }

  @override
  String get scheduleNoNote => 'Nincs jegyzet.';

  @override
  String get schedulePause => 'Szünet';

  @override
  String get scheduleResume => 'Folytatás';

  @override
  String get scheduleOpenChainRoot => 'A lánc első ütemezésének megnyitása';

  @override
  String get scheduleSectionFacts => 'Részletek';

  @override
  String get scheduleFactConversation => 'Itt:';

  @override
  String get scheduleConversationUnknown =>
      'Egy beszélgetés, amelyet nem láthat';

  @override
  String get scheduleFactOwner => 'Tulajdonos';

  @override
  String get scheduleNoOwner => 'Senki';

  @override
  String get scheduleFactNextFires => 'Következő indítások';

  @override
  String get scheduleFactNext => 'Következő indítás';

  @override
  String get scheduleFactHeld => 'Visszatartva';

  @override
  String get scheduleFactLast => 'Utoljára indult';

  @override
  String get scheduleFactRuns => 'Futtatások';

  @override
  String scheduleRunsNoCap(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count futtatás, nincs korlát',
      one: '1 futtatás, nincs korlát',
    );
    return '$_temp0';
  }

  @override
  String scheduleRunsOfCap(int count, int max) {
    return '$count / $max futtatás';
  }

  @override
  String get scheduleFactSkips => 'Kihagyások';

  @override
  String scheduleSkips(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count indítás kihagyva',
      one: '1 indítás kihagyva',
      zero: 'Nincs',
    );
    return '$_temp0';
  }

  @override
  String get scheduleFactSpent => 'Elköltve';

  @override
  String get scheduleFactEnds => 'Vége';

  @override
  String get scheduleFactWhenBusy => 'Ha az ügynök elfoglalt';

  @override
  String get scheduleFactDeliver => 'Minden indítás';

  @override
  String get scheduleFactChain => 'Lánc';

  @override
  String scheduleChainLeft(int runs, String time) {
    String _temp0 = intl.Intl.pluralLogic(
      runs,
      locale: localeName,
      other: '$runs futtatás maradt',
      one: '1 futtatás maradt',
    );
    return '$_temp0 a láncban, a lánc vége: $time';
  }

  @override
  String get scheduleFactCreated => 'Létrehozva';

  @override
  String get scheduleSectionHistory => 'Legutóbbi ébresztések és futtatások';

  @override
  String scheduleRunLine(String status, String cost) {
    return '$status · $cost';
  }

  @override
  String get scheduleRunPending => 'Indulásra vár';

  @override
  String get scheduleRunRunning => 'Fut';

  @override
  String get scheduleRunCompleted => 'Befejezve';

  @override
  String get scheduleRunFailed => 'Sikertelen';

  @override
  String get scheduleNotFound =>
      'Ez az ütemezés nem létezik, vagy olyan területen van, amelyet nem nyithat meg.';

  @override
  String get improvementCampaignTitle => 'Kiértékelés futtatása';

  @override
  String improvementCampaignCost(int repetitions, String budget) {
    String _temp0 = intl.Intl.pluralLogic(
      repetitions,
      locale: localeName,
      other: 'Minden feladat $repetitions-szor fut',
      one: 'Minden feladat egyszer fut',
    );
    return '$_temp0 a jelenlegi készséggel és a módosítással. Legfeljebb $budget költhet el, a munkaterületet terheli.';
  }

  @override
  String get improvementCampaignCostUnknown =>
      'A kiértékelés a feladatkészletet a jelenlegi készséggel és a módosítással futtatja, legfeljebb az Ön által megadott keretig.';

  @override
  String get improvementCampaignUnavailable =>
      'A kiértékelések jelenleg nem futtathatók ezen a szerveren.';

  @override
  String get improvementCampaignCorpus => 'Feladatkészlet';

  @override
  String get improvementCampaignProvider => 'Szolgáltató';

  @override
  String get improvementCampaignModel => 'Modell';

  @override
  String get improvementCampaignRepetitions => 'Futtatás feladatonként';

  @override
  String get improvementCampaignBudget => 'Keret (dollár)';

  @override
  String improvementCampaignRange(int max) {
    return '1 és $max között.';
  }

  @override
  String get improvementCampaignStart => 'Kiértékelés indítása';

  @override
  String get improvementRollbackTitle => 'Visszavonja ezt a módosítást?';

  @override
  String get improvementRollbackBody =>
      'A helyette cserélt szöveg visszakerül, feltéve, hogy azóta senki nem módosította.';

  @override
  String get improvementRollback => 'Visszavonás';

  @override
  String get improvementRolledBackDone => 'Visszavonva.';

  @override
  String get improvementNeedsAdmin =>
      'Erről csak egy munkaterület-adminisztrátor dönthet: egy készséget vagy szabályzatot módosít az egész munkaterületen.';

  @override
  String get improvementAdminDecides =>
      'Adminisztrátorként Ön dönt erről: egy készséget vagy szabályzatot módosít az egész munkaterületen.';

  @override
  String get improvementNeedsCampaign =>
      'Sikeres kiértékelést futtasson, mielőtt elfogadja ezt a készségmódosítást.';

  @override
  String get improvementsBackToList => 'Összes fejlesztés';

  @override
  String improvementMetaKindScope(String kind, String scope) {
    return '$kind · $scope';
  }

  @override
  String get improvementAccept => 'Elfogadás';

  @override
  String get improvementAcceptedDone => 'Elfogadva.';

  @override
  String get improvementReject => 'Elutasítás';

  @override
  String get improvementRejectedDone => 'Elutasítva.';

  @override
  String get improvementRunEvaluation => 'Kiértékelés futtatása';

  @override
  String get improvementSectionChange => 'Mi változik';

  @override
  String get improvementTarget => 'Cél';

  @override
  String improvementScopeLine(String scope) {
    return 'Érvényes: $scope';
  }

  @override
  String get improvementNewText => 'Új szöveg';

  @override
  String get improvementRemovedText => 'Eltávolított szöveg';

  @override
  String get improvementExpected => 'Várt hatás';

  @override
  String get improvementSectionEvidence => 'Bizonyíték és döntés';

  @override
  String get improvementNoEvidence => 'Nincs csatolt bizonyíték.';

  @override
  String get improvementEvidenceRuns => 'Futtatások';

  @override
  String get improvementEvidenceMessages => 'Üzenetek';

  @override
  String improvementOpenMessage(int index) {
    return '$index. üzenet';
  }

  @override
  String get improvementEvidenceChecks => 'Ellenőrzési eredmények';

  @override
  String get improvementEvaluation => 'Kiértékelés';

  @override
  String get improvementCampaignNone => 'Még nincs kiértékelve.';

  @override
  String get improvementCampaignRunning => 'A kiértékelés fut.';

  @override
  String get improvementCampaignPassed =>
      'A kiértékelés sikeres: teljes egészében lefutott, és a változtatás legalább annyi futtatást oldott meg, mint a jelenlegi készség, ami nem bizonyítja, hogy jobb. Elfogadható.';

  @override
  String get improvementCampaignFailed =>
      'A kiértékelés nem ment át, vagy a készség a mérés után változott. Futtassa újra, vagy utasítsa el a változtatást.';

  @override
  String improvementDecided(String status, String name, String time) {
    return '$status, döntött: $name, $time';
  }

  @override
  String get improvementSomeone => 'valaki';

  @override
  String improvementExpires(String time) {
    return 'Lejár: $time, ha valaki nem dönt.';
  }

  @override
  String get improvementOpenApplied => 'A módosított elem megnyitása';

  @override
  String get improvementsTitle => 'Fejlesztések';

  @override
  String get improvementsSubtitle =>
      'Az ügynökök által javasolt módosítások a memóriájukhoz, jegyzeteikhez, szabályzataikhoz és készségeikhez.';

  @override
  String get improvementsEmpty => 'Nincs javaslat';

  @override
  String get improvementsEmptyHint =>
      'Az ügynökök a munkájuk átnézése után javasolnak fejlesztéseket, például a /refine paranccsal.';

  @override
  String get improvementRowNeedsAdmin => 'Adminisztrátor dönt';

  @override
  String get improvementNotFound =>
      'Ez a javaslat nem létezik, vagy olyan területen van, amelyet nem nyithat meg.';

  @override
  String get dispatchSettingsTitle => 'Ütemezések';

  @override
  String get dispatchLimitsLabel => 'Ütemezési korlátok';

  @override
  String get dispatchLimitsSubtitle =>
      'Hány ütemezést és figyelőt tarthatnak az ügynökök, és azok alapértékei.';

  @override
  String dispatchLimitRange(int max) {
    return '1 és $max között';
  }

  @override
  String get dispatchLimitPerConversation => 'Beszélgetésenként';

  @override
  String get dispatchLimitPerConversationHelp =>
      'Aktív vagy szüneteltetett ütemezések, amelyeket egy beszélgetés tarthat.';

  @override
  String get dispatchLimitPerWorkspace => 'A munkaterületen';

  @override
  String get dispatchLimitPerWorkspaceHelp =>
      'Aktív vagy szüneteltetett ütemezések az egész munkaterületen.';

  @override
  String get dispatchLimitCostCap => 'Alapértelmezett költségplafon (dollár)';

  @override
  String get dispatchLimitCostCapHelp =>
      'Mennyit költhet összesen, ha nincs saját plafonja.';

  @override
  String get dispatchLimitZone => 'Időzóna';

  @override
  String get dispatchLimitZoneHelp =>
      'Az az időzóna, amelyben a cron-ütemezés értelmeződik, ha nem nevez meg mást, valamint a napi összesítő időzónája.';

  @override
  String get dispatchUnattendedLabel => 'Ha senki nem válaszol';

  @override
  String get dispatchUnattendedSubtitle =>
      'Meddig vár a szerver által indított futtatás egy személyre, és mikor megy ki a napi összesítő a várakozó dolgokról.';

  @override
  String get dispatchUnattendedExpiry => 'A kérések ennyit várnak (óra)';

  @override
  String get dispatchUnattendedExpiryHelp =>
      'Ennek lejárta után a jóváhagyás elutasítottnak, a kérdés megválaszolatlannak számít. A saját kérdéseit magától megválaszoló célok 10 perc után tesznek így.';

  @override
  String dispatchUnattendedExpiryRange(int min, int max) {
    return '$min–$max óra';
  }

  @override
  String get dispatchDigestHour => 'Napi összesítő ekkor (óra)';

  @override
  String dispatchDigestHourHelp(String zone) {
    return 'A(z) $zone időzóna szerint, a fenti időzónában.';
  }

  @override
  String get dispatchDigestHourRange => '0 és 23 között';

  @override
  String get goalRecordCrumb => 'Cél';

  @override
  String get goalNodeNeedsObjective => 'Írja le a célkitűzést.';

  @override
  String get goalNodeContractInvalid =>
      'A szerződés egyik mezője meghaladja a korlátot; a javítás előtt nem mentődik.';

  @override
  String get goalNodeBudget => 'Keret (dollár)';

  @override
  String get goalNodeBudgetHelp =>
      'Legfeljebb ennyit költhet a cél. Ha kimerül, a cél egy személyre vár.';

  @override
  String goalNodeBudgetRange(int max) {
    return 'Kötelező: 0-nál több, legfeljebb $max.';
  }

  @override
  String get goalNodeMaxRuns => 'Szakaszkorlát';

  @override
  String get goalNodeMaxRunsHelp =>
      'Opcionális. Legfeljebb ennyi szakaszt (ügynökfuttatást) vehet igénybe a cél.';

  @override
  String get goalNodeDeadline => 'Határidő (óra)';

  @override
  String get goalNodeDeadlineHelp =>
      'Opcionális. Órák attól, hogy a lépés elindítja a célt.';

  @override
  String goalNodeRange(int max) {
    return '1 és $max között, vagy üresen.';
  }

  @override
  String get goalNodeContract => 'Szerződés';

  @override
  String get goalNodeContractHelp =>
      'Mit jelent a kész: a feltételek, amelyeket az átnéző ellenőriz, és a parancsok, amelyeknek sikeresnek kell lenniük.';

  @override
  String get nodeConfigObjective => 'Célkitűzés';

  @override
  String pipelineRunGoalStep(String step) {
    return 'A(z) $step lépés célon dolgozik';
  }

  @override
  String get pipelineRunOpenGoal => 'Cél megnyitása';

  @override
  String get pipelineRunHeldBudget =>
      'Ez a futtatás vissza van tartva: elérte a költségkorlátját.';

  @override
  String pipelineRunHeldOther(String reason) {
    return 'Ez a futtatás vissza van tartva ($reason).';
  }

  @override
  String pipelineRunHeldSpent(String spent, String cap) {
    return 'Elköltve: $spent a(z) $cap keretből. Emelje a plafont, és a futtatás folytatódik.';
  }

  @override
  String get pipelineRunRaiseCap => 'Plafon emelése';

  @override
  String get pipelineRunRaiseCapTitle =>
      'A futtatás költségkorlátjának emelése';

  @override
  String get pipelineRunCapRaised =>
      'A plafon emelve. A futtatás rövidesen folytatódik.';

  @override
  String get goalLaunchChecks => 'Ellenőrzések';

  @override
  String get goalLaunchChecksHelp =>
      'Parancsok, amelyeknek sikeresnek kell lenniük, mielőtt a cél befejeződhet. Opcionális.';

  @override
  String get goalLaunchFresh => 'Minden szakasz tiszta lappal induljon';

  @override
  String get goalLaunchFreshHelp =>
      'Minden futtatás a beszélgetés előzményei nélkül indul, csak a célból és annak jegyzeteiből.';

  @override
  String get goalLaunchAssume =>
      'Válaszoljon a saját kérdéseire, ha senki nem tesz';

  @override
  String get goalLaunchAssumeHelp =>
      'Válasz nélküli 10 perc után az ügynök rögzíti a feltételezését, és folytatja, ha a leállási feltételek ezt engedik.';

  @override
  String workFeedLimitParkOutcomeResumed(String provider, String time) {
    return 'Folytatva ekkor: $time, $provider használati korlátja után.';
  }

  @override
  String workFeedLimitParkOutcomeCancelled(String provider, String time) {
    return 'Törölve ekkor: $time. $provider használati korlátja után nem folytatódott.';
  }

  @override
  String workFeedLimitParkOutcomeExpired(String provider, String time) {
    return 'Lejárt ekkor: $time, $provider használati korlátja után, anélkül hogy folytatódott volna.';
  }

  @override
  String workFeedLimitParkOutcomeSkipped(String provider, String time) {
    return 'Nem folytatódott $provider használati korlátja után ($time).';
  }

  @override
  String workFeedCommandRefusedNamed(String command) {
    return 'A(z) /$command parancsot a szerver elutasította.';
  }

  @override
  String get improvementRefusalQueued =>
      'Ennek a beszélgetésnek egy átnézése már futásra vár.';

  @override
  String get workRefusalWakeQueueFull =>
      'Itt már túl sok ébresztő vár. Próbálja újra, ha néhány lefutott.';

  @override
  String workFeedCapRaised(String person, String oldCap, String newCap) {
    return '$person a futtatás plafonját $oldCap-ról $newCap-ra emelte.';
  }

  @override
  String get workFeedPersonUnknown => 'Valaki';

  @override
  String workFeedApplyIncomplete(String skill) {
    return 'A(z) $skill készség elfogadott módosítását nem lehetett befejezni, mert a készség időközben változott. A javaslatot visszavonták.';
  }

  @override
  String get workFeedOpenImprovement => 'Fejlesztés megnyitása';

  @override
  String heldSteeringLimitHeader(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count üzenet visszatartva a használati korlátnál',
      one: '1 üzenet visszatartva a használati korlátnál',
    );
    return '$_temp0';
  }

  @override
  String get heldSteeringLimitNote =>
      'Ezeket akkor küldjük el, amikor a futtatás szerinti személy folytatja. Ha a visszaállítás után 7 napon belül nem folytatja, ennek a személynek visszatartva maradnak.';

  @override
  String get wakeKindRuleFolded =>
      'Ugyanennek a figyelőnek egy későbbi eseménye vette át a helyét.';

  @override
  String goalCardWaitingNext(String time) {
    return 'A felállított munkára vár · újra ránéz: $time';
  }

  @override
  String raiseCapAtMost(String max) {
    return 'Legfeljebb $max adjon meg.';
  }

  @override
  String raiseCapNowAt(String cap) {
    return 'A plafon most $cap.';
  }

  @override
  String get scheduleWakeReasonSchedule => 'Ütemezett';

  @override
  String get scheduleWakeReasonWatch => 'Figyelő';

  @override
  String get scheduleWakeReasonLimitReset => 'Használati korlát után';

  @override
  String get scheduleWakeStatePending => 'Vár';

  @override
  String get scheduleWakeStateHeld => 'Visszatartva';

  @override
  String get scheduleWakeStateClaimed => 'Indul';

  @override
  String get scheduleWakeStateDelivered => 'Kézbesítve';

  @override
  String get scheduleWakeStateSkipped => 'Kihagyva';

  @override
  String get scheduleWakeStateExpired => 'Lejárt';

  @override
  String get scheduleWakeStateCancelled => 'Törölve';

  @override
  String scheduleWakeLine(String reason, String state) {
    return '$reason · $state';
  }

  @override
  String scheduleWakeExit(int code) {
    return 'kilépési kód: $code';
  }

  @override
  String scheduleWakeEvents(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count esemény',
      one: '1 esemény',
    );
    return '$_temp0';
  }

  @override
  String get scheduleWakesNone => 'Még nincs ébresztés.';

  @override
  String get scheduleWakesOlder => 'Régebbiek megjelenítése';

  @override
  String get improvementCandidateStaged =>
      'A javasolt készség külön változatként van tárolva. Kiértékelése nem módosítja az élő készséget; a készség csak a javaslat elfogadásakor változik.';

  @override
  String goalNextWaitingFallback(String time) {
    return 'Akkor folytatódik, amikor megérkezik, amire vár, vagy $time-kor újra ránéz, ha semmi sem érkezik.';
  }

  @override
  String get steeringRefusalHeldByLimit =>
      'A használati korlát miatti szünetet tartó üzenetek a várakozás alatt nem küldhetők el kézzel.';

  @override
  String steeringRefusalHeldByLimitAt(String time) {
    return 'A használati korlát miatti szünetet tartó üzenetek a várakozás alatt nem küldhetők el kézzel. A korlát ekkor áll vissza: $time.';
  }

  @override
  String heldSteeringLimitResetsAt(String time) {
    return 'A limit $time-kor áll vissza. Ezeket akkor küldjük el, amikor a futtatás szerinti személy folytatja.';
  }

  @override
  String heldSteeringFromPerson(String name) {
    return 'Feladó: $name';
  }

  @override
  String get heldSteeringFromSomeoneElse => 'Másik feladótól';

  @override
  String get heldSteeringOnlyWriterSends =>
      'Visszatartott üzenetet csak az küldhet el, aki írta.';

  @override
  String get steeringRefusalNotYours =>
      'Ezek a visszatartott üzenetek másé. Csak az a személy küldheti el, aki írta.';

  @override
  String improvementEvaluationSolved(
    int pairedRuns,
    int candidateSolved,
    int baselineSolved,
  ) {
    String _temp0 = intl.Intl.pluralLogic(
      pairedRuns,
      locale: localeName,
      other: '$pairedRuns párosított futtatásban',
      one: '1 párosított futtatásban',
    );
    return '$_temp0: a változtatás $candidateSolved, a jelenlegi készség $baselineSolved feladatot oldott meg.';
  }

  @override
  String improvementEvaluationWorse(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count feladat rosszabb lett a változtatással.',
      one: '1 feladat rosszabb lett a változtatással.',
    );
    return '$_temp0';
  }

  @override
  String improvementEvaluationCostlier(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count feladat drágább lett a változtatással.',
      one: '1 feladat drágább lett a változtatással.',
    );
    return '$_temp0';
  }

  @override
  String improvementEvaluationHarnessErrors(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count futtatás harness-hibába ütközött.',
      one: '1 futtatás harness-hibába ütközött.',
    );
    return '$_temp0';
  }

  @override
  String get improvementEvaluationIncomplete =>
      'A kiértékelés nem futott le teljesen.';

  @override
  String workFeedLimitParkExpires(String time) {
    return 'Lejár: $time';
  }

  @override
  String workFeedSchedulePaused(String person, String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'unnamed':
          '$person szüneteltette ennek a beszélgetésnek az ügynökének ütemezését.',
      'other': '$person szüneteltette $agent ütemezését.',
    });
    return '$_temp0';
  }

  @override
  String get goalCardApproveNotYours =>
      'Csak a pipeline-futtatást indító személy hagyhatja jóvá ennek a célnak a lezárását.';

  @override
  String get goalCardObjective => 'A célkitűzés';

  @override
  String scheduleSpentWithChain(String spent, String cap) {
    return '$spent a(z) $cap keretből, beleszámítva a láncban lévő összes ütemezést';
  }

  @override
  String get ccLoading => 'Betöltés';

  @override
  String get ccProgress => 'Folyamat';

  @override
  String get ccBreadcrumb => 'Navigációs útvonal';

  @override
  String get ccDialog => 'Párbeszédpanel';

  @override
  String get ccResize => 'Átméretezés';

  @override
  String ccUnverifiedLabel(String label) {
    return '$label (nem ellenőrzött)';
  }

  @override
  String prRowSelect(String title) {
    return '$title kijelölése';
  }

  @override
  String get prTableSelectAll => 'Összes pull request kijelölése';

  @override
  String get generalSectionWakes => 'Ébresztők';

  @override
  String wakeHeaderChip(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ébresztő',
      one: '1 ébresztő',
    );
    return '$_temp0';
  }

  @override
  String wakeHeaderChipHeld(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count visszatartva',
      one: '1 visszatartva',
    );
    return '$_temp0';
  }

  @override
  String wokeByLabel(String origin) {
    return 'Ébresztette: $origin';
  }

  @override
  String turnFindingsSummary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count észrevétel',
      one: '1 észrevétel',
    );
    return '$_temp0';
  }

  @override
  String turnBugsSummary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hiba',
      one: '1 hiba',
    );
    return '$_temp0';
  }

  @override
  String turnFindingsOpenCount(int count) {
    return '$count nyitott';
  }

  @override
  String findingStatusByActor(String status, String actor) {
    return '$status — $actor';
  }

  @override
  String get documents => 'Dokumentumok';

  @override
  String get documentsRecent => 'Legutóbbi';

  @override
  String get documentsMine => 'Saját dokumentumok';

  @override
  String get documentsSharedWithMe => 'Velem megosztva';

  @override
  String get documentsRecentlyDeleted => 'Nemrég törölt';

  @override
  String get documentsViewRecentlyDeleted => 'View recently deleted documents';

  @override
  String get documentsNewDocument => 'Új dokumentum';

  @override
  String get documentsNewCanvas => 'Új vászon';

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
  String get documentsPinned => 'Rögzített';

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
  String get documentShare => 'Megosztás';

  @override
  String get documentShareMenu => 'Megosztás…';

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
  String get documentDelete => 'Törlés';

  @override
  String get documentRestore => 'Visszaállítás';

  @override
  String get documentDeletePermanently => 'Delete permanently';

  @override
  String get documentDeleteConfirmTitle => 'Delete document permanently?';

  @override
  String documentDeleteConfirmBody(String title) {
    return 'This permanently deletes \"$title\" and its revision history.';
  }

  @override
  String get documentEditorEdit => 'Szerkesztés';

  @override
  String get documentEditorSplit => 'Osztott';

  @override
  String get documentEditorPreview => 'Előnézet';

  @override
  String get documentSaving => 'Mentés…';

  @override
  String get documentSaved => 'Mentve';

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
  String get documentCanvasToolSelect => 'Kijelölés';

  @override
  String get documentCanvasToolHand => 'Kéz';

  @override
  String get documentCanvasToolDraw => 'Rajzolás';

  @override
  String get documentCanvasToolEraser => 'Radír';

  @override
  String get documentCanvasToolArrow => 'Nyíl';

  @override
  String get documentCanvasToolText => 'Szöveg';

  @override
  String get documentCanvasToolRectangle => 'Téglalap';

  @override
  String get documentCanvasToolEllipse => 'Ellipszis';

  @override
  String get documentCanvasToolDiamond => 'Rombusz';

  @override
  String get documentCanvasToolLine => 'Vonal';

  @override
  String get documentCanvasToolLaser => 'Lézermutató';

  @override
  String get documentCanvasToolFill => 'Kitöltés';

  @override
  String get documentCanvasToolEmbed => 'Beágyazás';

  @override
  String documentCanvasFileTooLarge(String name, int megabytes) {
    return '$name túl nagy. A vászon legfeljebb $megabytes MB méretű fájlokat fogad.';
  }

  @override
  String documentCanvasUploadsTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fájl feltöltése folyamatban',
      one: '$count fájl feltöltése folyamatban',
    );
    return '$_temp0';
  }

  @override
  String documentCanvasUploadsDoneTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fájl feltöltve',
      one: '$count fájl feltöltve',
    );
    return '$_temp0';
  }

  @override
  String documentCanvasUploadProgress(String sent, String total) {
    return '$sent / $total';
  }

  @override
  String get documentCanvasUploadWaiting => 'Várakozik';

  @override
  String get documentCanvasUploadPaused => 'Szüneteltetve';

  @override
  String get documentCanvasUploadPause => 'Feltöltés szüneteltetése';

  @override
  String get documentCanvasUploadResume => 'Feltöltés folytatása';

  @override
  String get documentCanvasUploadCancel => 'Feltöltés megszakítása';

  @override
  String get documentCanvasToolLock => 'Eszköz aktív marad rajzolás után';

  @override
  String get documentCanvasMoreTools => 'További eszközök';

  @override
  String get documentCanvasMoreActions => 'További műveletek';

  @override
  String get documentCanvasStyle => 'Stílus';

  @override
  String get documentCanvasOrder => 'Sorrend';

  @override
  String get documentCanvasBringToFront => 'Előre hozás';

  @override
  String get documentCanvasBringForward => 'Egy szinttel előrébb';

  @override
  String get documentCanvasSendBackward => 'Egy szinttel hátrébb';

  @override
  String get documentCanvasSendToBack => 'Hátra küldés';

  @override
  String get documentCanvasAlign => 'Igazítás';

  @override
  String get documentCanvasAlignLeft => 'Balra igazítás';

  @override
  String get documentCanvasAlignCenterHorizontal =>
      'Vízszintes középre igazítás';

  @override
  String get documentCanvasAlignRight => 'Jobbra igazítás';

  @override
  String get documentCanvasAlignTop => 'Felülre igazítás';

  @override
  String get documentCanvasAlignCenterVertical => 'Függőleges középre igazítás';

  @override
  String get documentCanvasAlignBottom => 'Alulra igazítás';

  @override
  String get documentCanvasDistributeHorizontal => 'Vízszintes elosztás';

  @override
  String get documentCanvasDistributeVertical => 'Függőleges elosztás';

  @override
  String get documentCanvasGroup => 'Csoportosítás';

  @override
  String get documentCanvasUngroup => 'Csoport feloldása';

  @override
  String get documentCanvasLink => 'Hivatkozás';

  @override
  String get documentCanvasLock => 'Zárolás';

  @override
  String get documentCanvasUnlock => 'Zárolás feloldása';

  @override
  String get documentCanvasStrokeColor => 'Vonalszín';

  @override
  String get documentCanvasBackgroundColor => 'Háttérszín';

  @override
  String get documentCanvasColorTransparent => 'Átlátszó';

  @override
  String get documentCanvasOpacity => 'Átlátszóság';

  @override
  String get documentCanvasSolid => 'Tömör';

  @override
  String get documentCanvasStrokeWidth => 'Vonalvastagság';

  @override
  String get documentCanvasWidthThin => 'Vékony';

  @override
  String get documentCanvasWidthMedium => 'Közepes';

  @override
  String get documentCanvasWidthBold => 'Vastag';

  @override
  String get documentCanvasWidthExtraBold => 'Extra vastag';

  @override
  String get documentCanvasStrokeStyle => 'Vonalstílus';

  @override
  String get documentCanvasStrokeDashed => 'Szaggatott';

  @override
  String get documentCanvasStrokeDotted => 'Pontozott';

  @override
  String get documentCanvasEdges => 'Sarkok';

  @override
  String get documentCanvasSharp => 'Éles';

  @override
  String get documentCanvasRound => 'Kerekített';

  @override
  String get documentCanvasArrowType => 'Nyíl típusa';

  @override
  String get documentCanvasArrowSharpElbow => 'Éles könyök';

  @override
  String get documentCanvasArrowheadStart => 'Kezdő nyílhegy';

  @override
  String get documentCanvasArrowheadEnd => 'Záró nyílhegy';

  @override
  String get documentCanvasArrowheadNone => 'Nincs';

  @override
  String get documentCanvasArrowheadBar => 'Sáv';

  @override
  String get documentCanvasArrowheadDot => 'Pont';

  @override
  String get documentCanvasArrowheadTriangle => 'Háromszög';

  @override
  String get documentCanvasFont => 'Betűtípus';

  @override
  String get documentCanvasFontNormal => 'Normál';

  @override
  String get documentCanvasFontCode => 'Kód';

  @override
  String get documentCanvasFontSize => 'Betűméret';

  @override
  String get documentCanvasSizeSmall => 'Kicsi';

  @override
  String get documentCanvasSizeMedium => 'Közepes';

  @override
  String get documentCanvasSizeLarge => 'Nagy';

  @override
  String get documentCanvasSizeExtraLarge => 'Extra nagy';

  @override
  String get documentCanvasTextAlign => 'Szövegigazítás';

  @override
  String get documentCanvasTextAlignCenter => 'Középre igazítás';

  @override
  String get documentCanvasTextAlignMiddle => 'Függőlegesen középre';

  @override
  String get documentCanvasLinkEdit => 'Hivatkozás szerkesztése';

  @override
  String get documentCanvasFindHint => 'Keresés a vásznon';

  @override
  String documentCanvasFindCount(int current, int total) {
    return '$current / $total';
  }

  @override
  String get documentCanvasFindNoResults => 'Nincs találat';

  @override
  String get documentCanvasFindPrevious => 'Előző találat';

  @override
  String get documentCanvasFindNext => 'Következő találat';

  @override
  String get documentCanvasMinimap => 'Minimap';

  @override
  String get documentCanvasMinimapShow => 'Minimap megjelenítése';

  @override
  String get documentCanvasMinimapHide => 'Minimap elrejtése';

  @override
  String get documentCanvasExitZenMode => 'Kilépés a zen módból';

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
  String get documentRoleOwner => 'Tulajdonos';

  @override
  String get documentRoleEditor => 'Szerkesztő';

  @override
  String get documentRoleViewer => 'Megtekintő';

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
      'Ez a dokumentum máshol megváltozott, amíg szerkesztetted. Válaszd ki, melyik verziót szeretnéd megtartani.';

  @override
  String get documentConflictKeepMine => 'Saját verzió megtartása';

  @override
  String get documentConflictLoadLatest => 'Legújabb verzió betöltése';

  @override
  String get documentSaveFailed => 'Nincs mentve';

  @override
  String documentBlockHeading(int level) {
    return 'Címsor $level';
  }

  @override
  String get documentBlockCallout => 'Kiemelés';

  @override
  String get documentImagesFileType => 'Képek';

  @override
  String get documentIconFileText => 'Dokumentum';

  @override
  String get documentIconWorkflow => 'Folyamat';

  @override
  String get documentIconRocket => 'Indítás';

  @override
  String get documentIconLayers => 'Architektúra';

  @override
  String get documentIconCode => 'Kód';

  @override
  String get documentIconTerminal => 'Terminál';

  @override
  String get documentIconCpu => 'Számítás';

  @override
  String get documentIconNetwork => 'Hálózat';

  @override
  String get documentIconBug => 'Hiba';

  @override
  String get documentIconShield => 'Biztonság';

  @override
  String get documentIconKeyRound => 'Kulcsok';

  @override
  String get documentIconCompass => 'Ütemterv';

  @override
  String get documentIconBookMarked => 'Kézikönyv';

  @override
  String get documentIconNotebookText => 'Jegyzetek';

  @override
  String get documentIconLightbulb => 'Ötlet';

  @override
  String get documentIconSparkles => 'AI';

  @override
  String get documentIconBot => 'Ügynök';

  @override
  String get documentIconTarget => 'Cél';

  @override
  String get documentIconFlag => 'Mérföldkő';

  @override
  String get documentIconFlame => 'Felkapott';

  @override
  String get documentIconTrophy => 'Siker';

  @override
  String get documentIconUsers => 'Csapat';

  @override
  String get documentIconFolder => 'Gyűjtemény';

  @override
  String get documentIconGlobe => 'Nyilvános';

  @override
  String get triggerEventReviewBecameStale => 'Az ellenőrzés elavult';

  @override
  String get triggerReviewBecameStaleHelp =>
      'Új commitok érvénytelenítettek egy aktív PR-ellenőrzést.';

  @override
  String get reviewSeverityCritical => 'Kritikus';

  @override
  String get reviewSeverityMajor => 'Súlyos';

  @override
  String get reviewSeverityMinor => 'Kisebb';

  @override
  String get reviewSeverityTrivial => 'Apróság';

  @override
  String get reviewSeverityInfo => 'Információ';

  @override
  String get reviewVerdictShip => 'Jóváhagyás';

  @override
  String get reviewVerdictHold => 'Visszatartás';

  @override
  String get reviewVerdictBlock => 'Blokkolás';

  @override
  String get reviewSuggestedChange => 'Javasolt módosítás';

  @override
  String get reviewFilters => 'Szűrők';

  @override
  String get reviewClearFilters => 'Törlés';

  @override
  String get reviewFindingReply => 'Válasz';

  @override
  String get settingsLabs => 'Labs';

  @override
  String get settingsLabsDescription =>
      'Olyan funkciók, amelyeket a befejezésük előtt kipróbálhat. Mindegyiknél látható, mi történik a munkájával, amíg ki van kapcsolva.';

  @override
  String get settingsLabsEmptyTitle => 'Jelenleg nincs mit kipróbálni';

  @override
  String get settingsLabsEmptyDescription =>
      'Az még tesztelés alatt álló funkciók itt jelennek meg a saját kapcsolójukkal. Ebben a verzióban minden már mindenki számára be van kapcsolva.';

  @override
  String get settingsLabsStageAlpha => 'Alpha';

  @override
  String get settingsLabsStageBeta => 'Béta';

  @override
  String get settingsMaintenance => 'Karbantartás';

  @override
  String get settingsMaintenanceDescription =>
      'Diagnosztika és adatvédelem, biztonsági mentések, valamint a szerver által futtatott build.';

  @override
  String settingsChangedCount(int count) {
    return '$count módosítva';
  }

  @override
  String get settingsRestoreDeviceDefaults =>
      'Az eszköz alapértelmezéseinek visszaállítása';

  @override
  String get settingsRestoreDeviceDefaultsTitle =>
      'Visszaállítja az eszköz alapértelmezéseit?';

  @override
  String get settingsRestoreDeviceDefaultsConfirm =>
      'Alapértelmezések visszaállítása';

  @override
  String get settingsRestoreDeviceDefaultsNothing =>
      'Itt minden beállítás már az alapértelmezett értékén van.';

  @override
  String get settingsDiagnosticsRestoreMessage =>
      'A sandboxing újra bekapcsol, az automatikusan kiválasztott backenddel, a számítógép ébren marad, amíg az ügynökök futnak, a naplózás pedig kikapcsol. Az összeomlási jelentések és a diff-megosztás a beállításai szerint marad. Csak ez az eszköz változik.';

  @override
  String get desktopRestoreDefaultsMessage =>
      'A tálcaikon újra megjelenik, az ablak bezárása után is fut az alkalmazás, a bejelentkezéskor induló indítás pedig megnyitja az ablakot. Az, hogy az alkalmazás bejelentkezéskor indul-e, nem változik. Csak ez az eszköz változik.';

  @override
  String get settingsDesktopAppOnly => 'Az asztali alkalmazásban érhető el.';

  @override
  String get settingsAudioOutputNeedsLibmpv =>
      'Telepítse a libmpv-t erre a számítógépre, majd indítsa újra az alkalmazást, hogy kiválaszthassa, hol szóljon a hang.';

  @override
  String get settingsUpdatesComeWithSite =>
      'A böngésző azt a verziót futtatja, amelyet ez a webhely kiszolgál, ezért a frissítések akkor érkeznek, amikor a webhely frissül.';

  @override
  String get newsfeedContentBlockingDesktopOnly =>
      'A tartalomszűrés az asztali alkalmazás beépített olvasójában működik.';

  @override
  String get newsfeedReaderUnavailableHere =>
      'A beépített olvasó itt nem érhető el. A cikkek a böngésződben nyílnak meg.';

  @override
  String get newsfeedFilterListsNeedBlocking =>
      'Kapcsolja be a hirdetés- és követőblokkolást a szűrőlisták használatához.';

  @override
  String get newsfeedTrustedSitesNeedBlocking =>
      'Kapcsolja be a hirdetés- és követőblokkolást a megbízható webhelyek kiválasztásához.';

  @override
  String get notificationsOffSoundReason =>
      'Kapcsolja be az értesítéseket a hang kiválasztásához.';

  @override
  String get notificationsOffScheduleReason =>
      'Kapcsolja be az értesítéseket, hogy beállíthassa, mikor érkezzenek.';

  @override
  String get notificationsOffEventsReason =>
      'Kapcsolja be az értesítéseket, hogy kiválaszthassa, mely események értesítsék.';

  @override
  String notificationsMutedReposOfTotal(int muted, int total) {
    return '$muted / $total némítva';
  }

  @override
  String get notificationsQuietHoursWindow => 'Órák';

  @override
  String get notificationsQuietHoursWindowHint =>
      'Kezdés és befejezés, 24 órás formátumban.';

  @override
  String get settingsMembersInviteAdminOnly =>
      'Csak munkaterület-adminisztrátor hívhat meg tagokat.';

  @override
  String get accountPoolNeedsSecondAccount =>
      'Adjon hozzá egy második fiókot a váltakozás beállításához.';

  @override
  String get settingsSandboxBackendNeedsSandboxing =>
      'Kapcsolja be a sandboxingot a backend kiválasztásához.';

  @override
  String get settingsPreviewSampleHeading => 'Pull request kész az átnézésre';

  @override
  String get settingsPreviewSampleBody =>
      'Két ügynök befejezte a módosításait, és minden ellenőrzés sikeres volt.';

  @override
  String get settingsPreviewSampleCaption => 'Egy bíráló válaszára vár';

  @override
  String get settingsSearchHint => 'Beállítások keresése';

  @override
  String settingsSearchNoResults(String query) {
    return 'Nincs a(z) „$query” kifejezésnek megfelelő beállítás.';
  }

  @override
  String get settingsSearchClear => 'Keresés törlése';

  @override
  String get scmMenuPull => 'Pull';

  @override
  String get scmMenuPush => 'Push';

  @override
  String get scmMenuFetch => 'Fetch';

  @override
  String get scmMenuCommitStaged => 'Commit előkészített módosításokkal';

  @override
  String get scmMenuCommitAll => 'Commit minden módosítással';

  @override
  String get scmMenuUndoLastCommit => 'Utolsó commit visszavonása';

  @override
  String get scmMenuAmend => 'Utolsó commit módosítása';

  @override
  String get scmMenuAmendStaged =>
      'Utolsó commit módosítása előkészített módosításokkal';

  @override
  String get scmMenuAmendAll => 'Utolsó commit módosítása minden módosítással';

  @override
  String get scmMenuCopyPatch => 'Másolás patch-ként';

  @override
  String get scmMenuPullPush => 'Pull, push';

  @override
  String get scmMenuSync => 'Szinkronizálás';

  @override
  String get scmMenuPullRebase => 'Pull (rebase)';

  @override
  String get scmMenuFetchPrune => 'Fetch (prune)';

  @override
  String get scmMenuBranch => 'Ág';

  @override
  String get scmMenuMerge => 'Egyesítés…';

  @override
  String get scmMenuRebase => 'Rebase…';

  @override
  String get scmMenuCreate => 'Létrehozás…';

  @override
  String get scmMenuRename => 'Átnevezés…';

  @override
  String get scmMenuDelete => 'Törlés…';

  @override
  String get scmMenuDeleteRemote => 'Törlés a távolin…';

  @override
  String get scmMenuStash => 'Stash';

  @override
  String get scmMenuStashUntracked => 'Stash (nem követett fájlokkal)';

  @override
  String get scmMenuStashStaged => 'Előkészített módosítások stash-elése';

  @override
  String get scmMenuStashApplyLatest => 'Legutóbbi stash alkalmazása';

  @override
  String get scmMenuStashApply => 'Alkalmazás…';

  @override
  String get scmMenuStashPopLatest => 'Legutóbbi stash pop';

  @override
  String get scmMenuStashPop => 'Pop…';

  @override
  String get scmMenuStashDrop => 'Törlés…';

  @override
  String get scmMenuStashDropAll => 'Összes törlése…';

  @override
  String get scmPickMergeBranch => 'Válassz ágat az egyesítéshez';

  @override
  String get scmPickRebaseBranch => 'Válassz ágat, amelyre rebase-elsz';

  @override
  String get scmRenameBranchTitle => 'Ág átnevezése';

  @override
  String get scmPickDeleteBranch => 'Válassz törlendő ágat';

  @override
  String get scmPickDeleteRemoteBranch => 'Válassz törlendő távoli ágat';

  @override
  String get scmCreateTagTitle => 'Címke létrehozása';

  @override
  String get scmTagName => 'Címke neve';

  @override
  String get scmTagMessage => 'Üzenet (opcionális)';

  @override
  String get scmPickDeleteTag => 'Válassz törlendő címkét';

  @override
  String get scmPickDeleteRemoteTag =>
      'Válassz címkét, amelyet a távoli tárolóban törölni kell';

  @override
  String get scmPickStashApply => 'Válassz alkalmazandó stash-t';

  @override
  String get scmPickStashPop => 'Válassz stash-t a pop-hoz';

  @override
  String get scmPickStashDrop => 'Válassz törlendő stash-t';

  @override
  String get scmNoStashes => 'Nincs stash';

  @override
  String get scmNothingToPick => 'Nincs választható elem';

  @override
  String get scmDeleteUnmergedTitle => 'Törli az egyesítetlen ágat?';

  @override
  String scmDeleteUnmergedBody(String branch) {
    return '⁨$branch⁩ olyan commitokat tartalmaz, amelyek más ágon nincsenek meg. Törléssel elvesznek.';
  }

  @override
  String get scmDeleteRemoteBranchTitle => 'Törli az ágat a távoli tárolóból?';

  @override
  String scmDeleteRemoteBranchBody(String branch) {
    return '⁨$branch⁩ mindenki számára törlődik a távoli tárolóból.';
  }

  @override
  String get scmDeleteRemoteTagTitle => 'Törli a címkét a távoli tárolóból?';

  @override
  String scmDeleteRemoteTagBody(String tag) {
    return '⁨$tag⁩ mindenki számára törlődik a távoli tárolóból.';
  }

  @override
  String get scmDropStashTitle => 'Eldobja a stash-t?';

  @override
  String get scmDropStashBody =>
      'Ebben a stash-ben lévő módosítások elvesznek.';

  @override
  String get scmDropAllStashesTitle => 'Eldobja az összes stash-t?';

  @override
  String get scmDropAllStashesBody =>
      'Ennek a munkapéldánynak minden stash-ében lévő módosítás elvész.';

  @override
  String get scmDrop => 'Eldobás';

  @override
  String get scmPulled => 'Letöltve';

  @override
  String get scmUpToDate => 'Már naprakész';

  @override
  String get scmPullFailed => 'A letöltés sikertelen';

  @override
  String get scmFetched => 'Lekérve';

  @override
  String get scmCommitUndone => 'Az utolsó commit visszavonva';

  @override
  String scmMerged(String ref) {
    return 'Egyesítve: ⁨$ref⁩';
  }

  @override
  String scmRebased(String ref) {
    return 'Rebase-elve erre: ⁨$ref⁩';
  }

  @override
  String scmBranchRenamed(String branch) {
    return 'Átnevezve erre: ⁨$branch⁩';
  }

  @override
  String scmBranchDeleted(String branch) {
    return 'Törölve: ⁨$branch⁩';
  }

  @override
  String scmRemoteBranchDeleted(String branch) {
    return 'Törölve a távolin: ⁨$branch⁩';
  }

  @override
  String scmTagCreated(String tag) {
    return 'Címke létrehozva: ⁨$tag⁩';
  }

  @override
  String scmTagDeleted(String tag) {
    return 'Címke törölve: ⁨$tag⁩';
  }

  @override
  String scmRemoteTagDeleted(String tag) {
    return 'Címke törölve a távolin: ⁨$tag⁩';
  }

  @override
  String get scmStashed => 'Stash létrehozva';

  @override
  String get scmStashApplied => 'Stash alkalmazva';

  @override
  String get scmStashDropped => 'Stash eldobva';

  @override
  String get scmStashesDropped => 'Minden stash eldobva';

  @override
  String get scmStashConflict =>
      'Alkalmazva ütközésekkel. Oldd fel őket a fájlokban. A stash megmaradt.';

  @override
  String get scmCommitMessageNeeded => 'Előbb adj meg commit-üzenetet';

  @override
  String get scmNoPatch => 'Nincs másolható módosítás';

  @override
  String get scmActionFailed => 'A Git nem tudta elvégezni ezt';

  @override
  String get scmRefusalNoWorktree =>
      'Ennek a térnek nincs a tárolóról munkapéldánya';

  @override
  String get scmRefusalDetached => 'Előbb válts egy ágra';

  @override
  String get scmRefusalInvalidName => 'Ez a név nem érvényes';

  @override
  String get scmRefusalUnknownRef => 'Már nem létezik';

  @override
  String get scmRefusalExists => 'Ez a név már foglalt';

  @override
  String get scmRefusalDirty => 'Előbb commitold vagy vesd el a módosításokat';

  @override
  String get scmRefusalConflict => 'Ütközést okozna, ezért semmi nem változott';

  @override
  String get scmRefusalNothingToUndo =>
      'Nincs korábbi commit, ahova vissza lehetne menni';

  @override
  String get scmRefusalCurrentBranch => 'Előbb válts másik ágra';

  @override
  String get scmRefusalNotMerged => 'Az ágon egyesítetlen commitok vannak';

  @override
  String get scmRefusalDefaultBranch =>
      'Az alapértelmezett ág itt nem törölhető';

  @override
  String get scmRefusalStackLayer => 'Ez az ág a verem része';

  @override
  String get scmRefusalNothingToStash => 'Nincs stash-elendő módosítás';

  @override
  String get scmRefusalSharedStash =>
      'A stash nem érhető el ebben a munkapéldányban';

  @override
  String get scmRefusalTooLarge => 'A módosítások túl nagyok a másoláshoz';
}
