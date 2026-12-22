// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Polish (`pl`).
class AppLocalizationsPl extends AppLocalizations {
  AppLocalizationsPl([String locale = 'pl']) : super(locale);

  @override
  String steeringForceSendFailed(String error) {
    return 'Nie udało się teraz wysłać: $error';
  }

  @override
  String get questionAnswerNotDelivered =>
      'Twoja odpowiedź nie została dostarczona. Pytanie mogło już zostać odebrane albo agent przestał czekać.';

  @override
  String get succeeded => 'Zakończono pomyślnie';

  @override
  String agentRunRetryLabel(int number, String time) {
    return 'Ponowna próba #$number · $time';
  }

  @override
  String agentRunStarting(String time) {
    return 'Rozpoczynanie · $time';
  }

  @override
  String get agentActivityFollowingLive => 'Śledzenie aktywności na żywo';

  @override
  String get agentActivityJumpToLatest => 'Przejdź do najnowszych';

  @override
  String get agentActivityLoadFailed =>
      'Nie udało się wczytać aktywności tego uruchomienia';

  @override
  String get agentActivityNotRecorded =>
      'Dla tego uruchomienia nie zarejestrowano żadnej aktywności';

  @override
  String get agentActivityNotRecordedHint =>
      'Uruchomienia zakończone przed włączeniem rejestrowania aktywności nie mają osi czasu.';

  @override
  String get agentActivityRunUnavailable =>
      'To uruchomienie nie jest już dostępne';

  @override
  String agentActivitySubagentOf(String agent) {
    return 'Podagent agenta $agent';
  }

  @override
  String get agentActivityUnsupported =>
      'Rejestrowanie aktywności jest niedostępne na połączonym serwerze';

  @override
  String get agentActivityUnsupportedHint =>
      'Uruchom aplikację ponownie, aby pobrała najnowszą wersję serwera.';

  @override
  String get agentActivityUnsupportedHintRemote =>
      'Zaktualizuj połączony serwer i uruchom ponownie jego proces cc_server.';

  @override
  String get agentActivityWaiting => 'Oczekiwanie na aktywność…';

  @override
  String get created => 'Utworzono';

  @override
  String dictationStart(String shortcut) {
    return 'Rozpocznij dyktowanie ($shortcut)';
  }

  @override
  String dictationStop(String shortcut) {
    return 'Zatrzymaj dyktowanie ($shortcut)';
  }

  @override
  String dictationHoldToTalkTooltip(String shortcut) {
    return 'Przytrzymaj, aby mówić ($shortcut)';
  }

  @override
  String get dictationReleaseToStop => 'Puść, aby zatrzymać';

  @override
  String get dictationFinalizing => 'Finalizowanie…';

  @override
  String get dictationListening => 'Nasłuchiwanie…';

  @override
  String get dictationUnavailable =>
      'Dyktowanie wymaga modelu głosowego na hoście serwera. Skonfiguruj go w ustawieniach głosu.';

  @override
  String get dictationFailedToStart => 'Nie udało się rozpocząć dyktowania';

  @override
  String get dictationHoldToTalkTitle => 'Przytrzymaj, aby mówić';

  @override
  String get dictationHoldToTalkDescription =>
      'Przytrzymaj przycisk mikrofonu lub skrót, aby dyktować, i puść, aby zatrzymać. Gdy wyłączone, naciśnij raz, aby rozpocząć, i ponownie, aby zatrzymać.';

  @override
  String get focusConversation => 'Przejdź do rozmowy';

  @override
  String get ideAgentActivity => 'Aktywność agenta';

  @override
  String get keybindingPushToTalk => 'Przyciśnij i mów';

  @override
  String get agentPermissions => 'Uprawnienia agentów';

  @override
  String get agentPermissionsSettingsDescription =>
      'Zdecyduj, co agenty mogą robić samodzielnie, o czym muszą najpierw zapytać i czego nie mogą robić nigdy — osobno dla obszaru roboczego lub przestrzeni.';

  @override
  String get agentPermissionsMatrixDescription =>
      'Ustaw decyzję dla każdego rodzaju efektu. Reguły kaskadują: przestrzeń nadpisuje obszar roboczy, a obszar roboczy nadpisuje preset trybu. Wygrywa najbardziej szczegółowa reguła.';

  @override
  String get guardrailLoading => 'Wczytywanie reguł…';

  @override
  String get guardrailRulesLoadFailed =>
      'Nie udało się wczytać reguł uprawnień.';

  @override
  String get guardrailScopeWorkspace => 'Obszar roboczy';

  @override
  String get guardrailScopeSpace => 'Przestrzeń';

  @override
  String get guardrailSelectSpace => 'Wybierz przestrzeń';

  @override
  String get guardrailNoSpaces =>
      'W tym obszarze roboczym nie ma jeszcze przestrzeni.';

  @override
  String get guardrailClassFileDelete => 'Usunięcie pliku';

  @override
  String get guardrailClassFileWriteOutsideWorktree =>
      'Zapis poza drzewem roboczym';

  @override
  String get guardrailClassGitCommit => 'Utworzenie commita';

  @override
  String get guardrailClassGitPush => 'Push do zdalnego repozytorium';

  @override
  String get guardrailClassPrCreate => 'Otwarcie pull requesta';

  @override
  String get guardrailClassPrPublish =>
      'Aktualizacja lub scalenie pull requesta';

  @override
  String get guardrailClassVendorSyncWrite => 'Zapis do zewnętrznego trackera';

  @override
  String get guardrailClassNetworkEgress => 'Dostęp do sieci';

  @override
  String get guardrailClassSecretAccess => 'Odczyt sekretu';

  @override
  String get guardrailClassPackageInstall => 'Instalacja pakietu';

  @override
  String get guardrailClassProcessSpawn => 'Uruchomienie procesu';

  @override
  String get guardrailClassWorkspaceMutation =>
      'Zmiana struktury obszaru roboczego';

  @override
  String get guardrailClassEnclosureControl => 'Sterowanie rigiem';

  @override
  String get navRigs => 'Rigi';

  @override
  String get rigsUnsupportedServer =>
      'Ten serwer nie może hostować żadnych powierzchni rig. Sprawdź wymagania hosta dla komputera, którego chcesz użyć.';

  @override
  String get rigSurfaceComputer => 'Komputer';

  @override
  String get rigSurfaceBrowser => 'Przeglądarka';

  @override
  String get rigSurfaceAndroid => 'Android';

  @override
  String get rigSurfaceIosSimulator => 'Symulator iOS';

  @override
  String get rigSurfaceAppWindow => 'Okno aplikacji';

  @override
  String rigSurfaceBrowserEngine(String engine) {
    return '$engine';
  }

  @override
  String rigBrowserEngineHint(String engine) {
    return 'Jednorazowa przeglądarka $engine, odizolowana od Twojego komputera. Otwórz drugą, aby porównać tę samą stronę obok siebie.';
  }

  @override
  String get rigPhaseReady => 'Gotowy';

  @override
  String get rigPhaseStarting => 'Uruchamianie';

  @override
  String get rigPhaseParked => 'Zaparkowany';

  @override
  String get rigPhaseClosing => 'Zamykanie';

  @override
  String get rigPhaseClosed => 'Zamknięty';

  @override
  String get rigPhaseFailed => 'Niepowodzenie';

  @override
  String get rigPhaseUnknown => 'Nieznany';

  @override
  String get rigNotAccelerated => 'Emulacja';

  @override
  String get rigAudioListen => 'Słuchaj maszyny';

  @override
  String get rigAudioMute => 'Wycisz maszynę';

  @override
  String get rigYouHaveControl => 'Masz kontrolę';

  @override
  String get rigBackendAvailable => 'Dostępny';

  @override
  String get rigBackendUnavailable => 'Niedostępny';

  @override
  String get rigEgressNotEnforced =>
      'W tym backendzie sieć nie jest odizolowana — maszyna sama zarządza swoją łącznością.';

  @override
  String get rigStartMachine => 'Uruchom maszynę';

  @override
  String get rigStartHint =>
      'Uruchamia jednorazową maszynę wirtualną współdzieloną przez Ciebie i Twoich agentów w tej rozmowie. Jest niszczona po zamknięciu, a nic w niej nie ma dostępu do Twojego komputera.';

  @override
  String get rigStartAndroidHint =>
      'Łączy się z emulatorem Androida, który jest już uruchomiony na serwerze. Dostęp do sieci nie jest odizolowany.';

  @override
  String get rigStartIosHint =>
      'Tworzy tymczasowy symulator iOS na serwerze macOS. Jest usuwany po zamknięciu środowiska testowego; dostęp do sieci nie jest odizolowany.';

  @override
  String get rigTechnicalDetails => 'Szczegóły techniczne';

  @override
  String get rigStopMachine => 'Zatrzymaj maszynę';

  @override
  String get rigHomeButton => 'Ekran główny';

  @override
  String get rigRotateClockwise => 'Obróć w prawo';

  @override
  String get rigRotateCounterclockwise => 'Obróć w lewo';

  @override
  String get rigTakeScreenshot => 'Zrób zrzut ekranu';

  @override
  String get rigScreenshotSaved => 'Zrzut ekranu zapisany';

  @override
  String rigScreenshotSaveFailed(String error) {
    return 'Nie udało się zapisać zrzutu ekranu: $error';
  }

  @override
  String get rigSurfaceUnavailable =>
      'Ten serwer nie może hostować tego rodzaju maszyny.';

  @override
  String get rigTabNeedsConversation =>
      'Najpierw otwórz rozmowę — maszyna należy do rozmowy, dzięki czemu Ty i Twoi agenci widzicie ten sam ekran.';

  @override
  String get ideMenuSectionTools => 'Narzędzia';

  @override
  String get ideMenuSectionMachines => 'Maszyny';

  @override
  String get ideMenuSectionReopen => 'Otwórz ponownie';

  @override
  String get ideMenuSearchHint => 'Szukaj';

  @override
  String get ideMenuNoMatches => 'Brak dopasowań';

  @override
  String get rigMenuComputer => 'Komputer';

  @override
  String get rigMenuBrowser => 'Przeglądarka';

  @override
  String get rigMenuAndroid => 'Android';

  @override
  String get rigMenuIosSimulator => 'Symulator iOS';

  @override
  String rigLabelNumbered(String label, String suffix) {
    return '$label $suffix';
  }

  @override
  String ideCloseKeepTitle(String name) {
    return 'Zamknąć $name?';
  }

  @override
  String get ideCloseKeepBodyMachine =>
      'Maszyna będzie działać w tle — możesz ją ponownie otworzyć w każdej chwili z paska bocznego. Wyłącz ją całkowicie, aby natychmiast zwolnić pamięć.';

  @override
  String get ideCloseKeepBodyShell =>
      'Polecenie będzie działać w tle — powłokę możesz ponownie otworzyć w każdej chwili z paska bocznego. Zakończ ją, aby natychmiast przerwać wykonywane czynności.';

  @override
  String get ideCloseKeepBodyAgent =>
      'Agent będzie pracował w tle — rozmowę możesz ponownie otworzyć w każdej chwili z paska bocznego. Zatrzymaj go, aby natychmiast zakończyć uruchomienie.';

  @override
  String get ideCloseKeepRunning => 'Pozostaw w tle';

  @override
  String get ideCloseShutDownMachine => 'Wyłącz';

  @override
  String get ideCloseEndShell => 'Zakończ powłokę';

  @override
  String get ideCloseStopAgent => 'Zatrzymaj agenta';

  @override
  String get rigsSettingsSubtitle =>
      'Co ten serwer potrafi uruchomić, potrzebne obrazy podstawowe i maszyny działające teraz';

  @override
  String get rigsCapabilitiesTitle => 'Ten serwer';

  @override
  String get rigInstallIosAutomation => 'Zainstaluj most automatyzacji iOS';

  @override
  String get rigInstallingIosAutomation =>
      'Instalowanie mostu automatyzacji iOS…';

  @override
  String get rigIosAutomationInstalled =>
      'Most automatyzacji iOS został zainstalowany';

  @override
  String get rigsImagesTitle => 'Obrazy podstawowe';

  @override
  String get rigsImagesHint =>
      'Każdy rig uruchamia się z jednego z tych obrazów tylko do odczytu. Każda sesja zapisuje do jednorazowej warstwy, więc jeden rig nigdy nie zmieni stanu wyjściowego kolejnego.';

  @override
  String get rigsRunningTitle => 'Działające teraz';

  @override
  String get rigsNoneRunning => 'Żadna maszyna nie działa.';

  @override
  String get rigsCustomImagesTitle =>
      'Obrazy niestandardowe (ten obszar roboczy)';

  @override
  String get rigsCustomImagesHint =>
      'Wskaż Terminalowi (VM) lub Przeglądarce (VM) własny obraz — rozszerz domyślne o narzędzia potrzebne Twojemu projektowi albo użyj dowolnego zgodnego z rejestru. Nowe maszyny będą go używać; działające zachowają własne. Zobacz przewodnik rigów, aby dowiedzieć się, co musi zawierać obraz.';

  @override
  String get rigsCustomTerminalImageLabel => 'Obraz terminala (VM)';

  @override
  String get rigsCustomBrowserImageLabel => 'Obraz przeglądarki (VM)';

  @override
  String get rigsCustomImagePlaceholder =>
      'np. ghcr.io/acme/dev-shell:1.2 — zostaw puste, aby użyć domyślnego';

  @override
  String get rigsCustomImageInvalid =>
      'Wpisz odniesienie do rejestru, np. repo/name:tag. Ścieżki lokalne i archiwa są niedozwolone.';

  @override
  String get rigsCustomImageSaved =>
      'Zapisano. Nowe maszyny uruchamiają ten obraz; działające zachowują swoje.';

  @override
  String get rigsEgressTitle =>
      'Ruch wychodzący przeglądarki (ten obszar roboczy)';

  @override
  String get rigsEgressHint =>
      'Dodatkowe hosty, z którymi zamknięta przeglądarka może się łączyć — po jednym w wierszu: dokładny host (api.example.com) lub symbol wieloznaczny dla jego subdomen (*.example.com). Witryna produktu pozostaje dozwolona w każdym przypadku. Nowe maszyny otrzymają tę listę; działające zachowują tę, z którą wystartowały.';

  @override
  String rigsEgressInvalid(String host) {
    return '„$host” nie jest prawidłowym wpisem hosta.';
  }

  @override
  String get rigsEgressSaved =>
      'Zapisano. Nowe maszyny przeglądarki przyjmą te hosty; działające zachowują swoje.';

  @override
  String get rigImageInstalled => 'Zainstalowany';

  @override
  String get rigImageNotDownloaded => 'Niepobrany';

  @override
  String get rigImageNotPublished => 'Nieopublikowany';

  @override
  String get rigImageNotPublishedHint =>
      'Nie opublikowano jeszcze żadnego obrazu, więc nie ma czego pobierać. Zaimportuj zgodny obraz dysku, aby to włączyć.';

  @override
  String get rigImageDownload => 'Pobierz';

  @override
  String get rigImageDownloading => 'Pobieranie…';

  @override
  String get rigImageImport => 'Importuj';

  @override
  String get rigImageImportMessage =>
      'Ścieżka do obrazu dysku qcow2 w systemie plików serwera. Jest kopiowany do magazynu obrazów, więc plik można później przenieść.';

  @override
  String get rigConnectingStream => 'Łączenie z rigiem';

  @override
  String get rigStreamNotAllowed => 'Nie masz dostępu do tego riga.';

  @override
  String get rigStreamNotRunning => 'Ten rig już nie działa.';

  @override
  String get rigStreamNeedsFfmpeg =>
      'Podgląd na żywo wymaga ffmpeg na tym hoście. Zainstaluj ffmpeg i otwórz kartę ponownie.';

  @override
  String get rigStreamNeedsScreenCapture =>
      'Podgląd na żywo wymaga nagrywania ekranu. Przyznaj je aplikacji Control Center w Ustawieniach systemowych i otwórz kartę ponownie.';

  @override
  String get rigStreamEnded => 'Podgląd na żywo został zakończony.';

  @override
  String get rigStreamFailed => 'Nie udało się otworzyć podglądu na żywo.';

  @override
  String get rigStreamDisconnected => 'Brak połączenia z serwerem.';

  @override
  String rigDropSendingOne(String name) {
    return 'Kopiowanie „$name” do maszyny…';
  }

  @override
  String rigDropSendingMany(int count) {
    return 'Kopiowanie $count plików do maszyny…';
  }

  @override
  String get rigTerminalDropSending => 'Kopiowanie do maszyny…';

  @override
  String get rigTerminalPasteImage => 'Wklejony obraz zapisany w maszynie';

  @override
  String get rigPortsTitle => 'Przekierowane porty';

  @override
  String get rigPortsTooltip => 'Porty otwarte w tej maszynie';

  @override
  String get rigPortsEmpty =>
      'Niczego jeszcze nie nasłuchuje. Uruchom serwer w terminalu — serwer deweloperski na porcie 3000 pojawi się tutaj.';

  @override
  String get rigPortsAdd => 'Dodaj port';

  @override
  String get rigPortsAddHint => 'Port gościa do przekierowania (np. 3000)';

  @override
  String get rigPortsAutoForward => 'Automatyczne przekierowywanie portów';

  @override
  String get rigPortsCopyUrl => 'Kopiuj lokalny adres URL';

  @override
  String rigPortsCopiedUrl(String url) {
    return 'Skopiowano $url';
  }

  @override
  String get rigPortsStopForward => 'Zatrzymaj przekierowywanie';

  @override
  String get rigPortsExposeLan => 'Udostępnij w sieci lokalnej';

  @override
  String get rigPortsLanPrivate => 'Tylko lokalnie';

  @override
  String get rigPortsLanShared => 'W sieci';

  @override
  String get rigPortsSetDomain => 'Ustaw domenę przeglądarki (.test)';

  @override
  String get rigPortsDomainHint =>
      'Domena przeglądarki (VM), np. myapp.test — osiągalna tam, nie na hoście';

  @override
  String get rigPortsProcessUnknown => 'nieznany proces';

  @override
  String get rigPortsInactive => 'nie nasłuchuje';

  @override
  String get rigPortsTooltipHost => 'Porty otwarte w tym terminalu';

  @override
  String get rigPortsEmptyHost =>
      'W tym terminalu nic jeszcze nie nasłuchuje. Uruchom serwer, a pojawi się tutaj.';

  @override
  String get rigPortsAddHintHost => 'Port do zmapowania (np. 5173)';

  @override
  String get rigPortsLocalPortHint => 'Port lokalny (opcjonalnie)';

  @override
  String rigPortsDestDesktop(int port) {
    return 'localhost:$port';
  }

  @override
  String rigPortsDestBrowser(int port) {
    return 'localhost:$port w przeglądarce (VM)';
  }

  @override
  String get rigPortsDestBrowserUnreachable =>
      'przeglądarka (VM) niepodłączona';

  @override
  String rigPortsDestAndroid(int port) {
    return 'localhost:$port na Androidzie';
  }

  @override
  String get rigPortsDestAndroidUnreachable => 'Android niepodłączony';

  @override
  String rigImagesMissing(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count obrazu podstawowego jeszcze do pobrania',
      many: '$count obrazów podstawowych jeszcze do pobrania',
      few: '$count obrazy podstawowe jeszcze do pobrania',
      one: '$count obraz podstawowy jeszcze do pobrania',
    );
    return '$_temp0';
  }

  @override
  String get guardrailDecisionAllow => 'Zezwól';

  @override
  String get guardrailDecisionPrompt => 'Zapytaj najpierw';

  @override
  String get guardrailDecisionDeny => 'Odmów';

  @override
  String get guardrailSourceThisScope => 'Ten zakres';

  @override
  String get guardrailSourceDefault => 'Wbudowana wartość domyślna';

  @override
  String get guardrailSourcePreset => 'Preset trybu';

  @override
  String get guardrailSourceInherited => 'Odziedziczone';

  @override
  String get guardrailClearToInherited => 'Przywróć odziedziczone';

  @override
  String get guardrailWhatIf => 'A co jeśli?';

  @override
  String get guardrailWhatIfDescription =>
      'Zobacz, jak bieżące reguły rozstrzygnęłyby akcję, według tej samej logiki, którą stosują agenty.';

  @override
  String get guardrailProbeActionLabel => 'Akcja';

  @override
  String get guardrailProbeCommandLabel => 'Polecenie (opcjonalnie)';

  @override
  String get guardrailProbeCommandHint => 'np. git push origin main';

  @override
  String get guardrailProbeSpaceLabel => 'Przestrzeń (opcjonalnie)';

  @override
  String get guardrailProbeNone => 'Brak';

  @override
  String get guardrailProbeModeLabel => 'Tryb';

  @override
  String get guardrailProbeResult => 'Wynik';

  @override
  String get guardrailProbeSource => 'Źródło:';

  @override
  String get guardrailAdapterHarness => 'Wbudowany harness';

  @override
  String get guardrailAdapterClaudeCli => 'Claude CLI';

  @override
  String get obsStatCost => 'koszt';

  @override
  String obsStatDelegatedCost(String amount) {
    return '+$amount oddelegowane';
  }

  @override
  String get obsStatDuration => 'czas trwania';

  @override
  String get obsStatTokens => 'tokeny';

  @override
  String get obsStatTools => 'narzędzia';

  @override
  String get openAgentActivity => 'Otwórz aktywność';

  @override
  String get navCalendar => 'Kalendarz';

  @override
  String get serverConnection => 'Połączenie z serwerem';

  @override
  String get serverModeLocal => 'Uruchom w tej aplikacji';

  @override
  String get serverModeLocalDescription =>
      'Control Center uruchamia własny serwer na tym komputerze i przechowuje Twoje dane lokalnie.';

  @override
  String get serverRemoteUrl => 'Adres URL serwera';

  @override
  String get serverRemoteDeviceId => 'Identyfikator urządzenia';

  @override
  String get serverRemotePairingKey => 'Klucz parowania';

  @override
  String get serverRemotePairingKeyHint =>
      'Wklej klucz parowania ze zdalnego serwera';

  @override
  String get serverSetupInviteCode => 'Kod zaproszenia';

  @override
  String get serverSetupInviteCodeHint =>
      'Wklej jednorazowy kod zaproszenia (zostaw puste, aby użyć klucza parowania)';

  @override
  String get serverDiscoveryTooltip => 'Znajdź serwery w Twojej sieci';

  @override
  String get serverDiscoveryTitle => 'Serwery w Twojej sieci';

  @override
  String get serverDiscoverySearching => 'Wyszukiwanie serwerów…';

  @override
  String get serverDiscoveryEmpty =>
      'Nie znaleziono serwerów. Sprawdź, czy serwer działa i czy to urządzenie może się z nim połączyć, a potem wyszukaj ponownie.';

  @override
  String get serverDiscoveryRefresh => 'Wyszukaj ponownie';

  @override
  String get serverListActive => 'Aktywny';

  @override
  String get serverListSwitch => 'Przełącz';

  @override
  String get serverListAddTitle => 'Dodaj serwer';

  @override
  String get serverListRemoveActiveHint =>
      'Przełącz się na inny serwer przed usunięciem tego.';

  @override
  String get serverSwitchFailedTitle => 'Nie udało się przełączyć serwera';

  @override
  String get serverListInsecureBadge => 'Niezabezpieczone';

  @override
  String get connectionPathLocal => 'Lokalnie';

  @override
  String get connectionPathLan => 'LAN';

  @override
  String get connectionPathTailnet => 'Tailnet';

  @override
  String get shutdownTitle => 'Wyłączanie';

  @override
  String get shutdownSubtitle => 'Zamykanie lokalnego serwera';

  @override
  String get shutdownServiceApprovals => 'Zatwierdzenia';

  @override
  String get shutdownServiceBackgroundJobs => 'Zadania w tle';

  @override
  String get shutdownServiceScheduler => 'Harmonogram zadań';

  @override
  String get shutdownServiceCalendar => 'Synchronizacja kalendarza';

  @override
  String get shutdownServiceWeather => 'Pogoda';

  @override
  String get shutdownServiceSoundscape => 'Pejzaż dźwiękowy';

  @override
  String get shutdownServiceMeetings => 'Spotkania';

  @override
  String get shutdownServiceVoiceModels => 'Modele głosowe';

  @override
  String get shutdownServiceNetworking => 'Sieć';

  @override
  String get shutdownServicePresence => 'Obecność';

  @override
  String get shutdownServiceDataSync => 'Synchronizacja danych';

  @override
  String get shutdownServiceDeviceRelay => 'Relay urządzeń';

  @override
  String get shutdownServiceMcpConnections => 'Połączenia MCP';

  @override
  String get shutdownServiceCodeEditors => 'Edytory kodu';

  @override
  String get serverSharingTitle => 'Udostępnij ten serwer';

  @override
  String get serverSharingDescription =>
      'Spraw, by ten serwer był osiągalny z Twoich innych urządzeń. Nic nie jest wystawiane publicznie, chyba że włączysz tunel poniżej. Zaproszenia parowania automatycznie osadzają bieżące adresy serwera — twórz je w ustawieniach obszaru roboczego.';

  @override
  String get serverSharingUnavailable =>
      'Sterowanie udostępnianiem nie jest dostępne na tym serwerze.';

  @override
  String get serverSharingMdnsLabel => 'Wykrywanie w LAN';

  @override
  String get serverSharingMdnsOn =>
      'Ogłaszanie tego serwera w sieci lokalnej (mDNS)';

  @override
  String get serverSharingMdnsOff => 'Brak ogłaszania w sieci lokalnej (mDNS)';

  @override
  String get serverSharingTunnelLabel => 'Tunel';

  @override
  String get serverSharingTunnelHelper =>
      'Włączenie tunelu sprawia, że ten serwer jest osiągalny z internetu. Publiczna ekspozycja jest opcjonalna i domyślnie wyłączona.';

  @override
  String get serverSharingProviderOff => 'Wyłączony';

  @override
  String get serverSharingProviderCloudflared => 'Cloudflared';

  @override
  String get serverSharingProviderNgrok => 'ngrok';

  @override
  String get serverSharingProviderTailscale => 'Tailscale';

  @override
  String get serverSharingPublicUrlLabel => 'Publiczny adres URL';

  @override
  String get serverSharingTunnelStarting => 'Uruchamianie tunelu…';

  @override
  String serverSharingTunnelError(String error) {
    return 'Błąd tunelu: $error';
  }

  @override
  String get serverSharingTunnelUpNoUrl =>
      'Tunel działa. Osiągniesz go pod skonfigurowaną nazwą DNS.';

  @override
  String get serverSharingRelayLabel => 'Relay';

  @override
  String serverSharingRelayUsage(String amount) {
    return 'Retransmitowano w tym miesiącu: $amount';
  }

  @override
  String serverSharingRelaySessions(int count) {
    return 'Aktywne sesje relay: $count';
  }

  @override
  String get serverSharingUpdateFailedTitle =>
      'Nie udało się zaktualizować udostępniania';

  @override
  String get pairNewClient => 'Sparuj nowego klienta';

  @override
  String get pairClientNameHint => 'Nazwij tego klienta (np. Laptop służbowy)';

  @override
  String get pairClientTypeWeb => 'Przeglądarka internetowa';

  @override
  String get pairClientTypeDesktop => 'Aplikacja desktopowa';

  @override
  String get pairClientTypePhone => 'Telefon';

  @override
  String get pairAction => 'Sparuj';

  @override
  String get revoke => 'Cofnij';

  @override
  String get pairCredentialsIntro =>
      'Połącz nowego klienta tymi danymi albo otwórz w nim ten link.';

  @override
  String get pairLinkLabel => 'Link';

  @override
  String get pairScanQr =>
      'Zeskanuj ten kod QR aparatem telefonu, aby go sparować.';

  @override
  String get pairServerUnreachableTitle => 'Nieosiągalny';

  @override
  String get pairServerUnreachable =>
      'Inne urządzenia nie mogą połączyć się z tym serwerem bezpośrednio, więc nowy klient nie może się połączyć. Ustaw publiczny adres URL serwera, aby sparować więcej klientów.';

  @override
  String get serverSetupRunLocal => 'Uruchom w tej aplikacji';

  @override
  String get serverSetupConnect => 'Połącz';

  @override
  String get serverSetupInvalidUrl =>
      'Wpisz prawidłowy adres URL serwera (ws:// lub wss://).';

  @override
  String get serverSetupCouldNotConnect => 'Nie udało się połączyć';

  @override
  String get serverSetupErrorUnreachable =>
      'Nie mogliśmy połączyć się z serwerem. Sprawdź, czy działa i czy to urządzenie może się z nim połączyć (ta sama sieć lub relay).';

  @override
  String get serverSetupErrorIdentityMismatch =>
      'Tożsamość serwera nie zgadza się z zapisaną na tym urządzeniu. Jeśli serwer został przeinstalowany lub zresetowany, usuń zapisany serwer i sparuj ponownie.';

  @override
  String get serverSetupErrorAuthRejected =>
      'Serwer odrzucił to urządzenie. Sprawdź, czy klucz parowania i identyfikator urządzenia zgadzają się z wydanymi przez serwer.';

  @override
  String get serverSetupErrorInviteRejected =>
      'Ten kod zaproszenia jest nieprawidłowy lub wygasł. Poproś o nowy.';

  @override
  String get serverSetupErrorGeneric =>
      'Coś poszło nie tak podczas łączenia. Rozwiń szczegóły techniczne poniżej, aby uzyskać więcej informacji.';

  @override
  String get serverSetupErrorDetails => 'Szczegóły techniczne';

  @override
  String get serverActivityTitle => 'Aktywność serwera';

  @override
  String get serverActivityStarting => 'Uruchamianie lokalnego serwera…';

  @override
  String get serverActivityConnecting => 'Łączenie z serwerem…';

  @override
  String get serverActivityStartFailed => 'Nie udało się uruchomić serwera';

  @override
  String get serverActivityDownloadFailed => 'Pobieranie nie powiodło się';

  @override
  String get serverActivityStatusUnavailable =>
      'Nie udało się odczytać stanu modelu';

  @override
  String get serverActivityPreparingModel => 'Przygotowywanie modelu…';

  @override
  String get serverActivityPortInUse =>
      'Port serwera jest już używany. Zatrzymaj drugi proces lub wybierz inny port na serwerze.';

  @override
  String get serverActivityStartFailedHint =>
      'Sprawdź szczegóły techniczne, a następnie spróbuj ponownie w konfiguracji serwera.';

  @override
  String calendarMoreEvents(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Jeszcze $count',
      many: 'Jeszcze $count',
      few: 'Jeszcze $count',
      one: 'Jeszcze $count',
    );
    return '$_temp0';
  }

  @override
  String calendarAllDayEventCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count wydarzenia',
      many: '$count wydarzeń',
      few: '$count wydarzenia',
      one: '$count wydarzenie',
    );
    return '$_temp0';
  }

  @override
  String get calendarCollapseAllDay => 'Zwiń wydarzenia całodniowe';

  @override
  String get calendarExpandAllDay => 'Rozwiń wydarzenia całodniowe';

  @override
  String get calendarViewMonth => 'Miesiąc';

  @override
  String get calendarViewWeek => 'Tydzień';

  @override
  String get calendarViewAgenda => 'Agenda';

  @override
  String get calendarConnectGoogle => 'Połącz Kalendarz Google';

  @override
  String get calendarConnectDescription =>
      'Zsynchronizuj Kalendarz Google, aby widzieć tutaj wydarzenia i otrzymywać alerty przed rozpoczęciem spotkań.';

  @override
  String get calendarDisconnect => 'Rozłącz';

  @override
  String get calendarReconnect => 'Połącz ponownie';

  @override
  String get calendarEmptyNoEvents => 'Brak wydarzeń w tym zakresie';

  @override
  String get calendarJoinMeet => 'Dołącz do spotkania';

  @override
  String get calendarJoinAndRecord => 'Dołącz i nagraj';

  @override
  String get calendarRecordFailed => 'Nie udało się rozpocząć nagrywania';

  @override
  String get calendarFromCalendar => 'Z kalendarza';

  @override
  String get calendarLinkedMeeting => 'Powiązane spotkanie';

  @override
  String get calendarToday => 'Dziś';

  @override
  String get calendarAllDay => 'Cały dzień';

  @override
  String calendarWeekNumber(int number) {
    return 'Tydzień $number';
  }

  @override
  String get calendarPreviousPeriod => 'Poprzedni';

  @override
  String get calendarNextPeriod => 'Następny';

  @override
  String calendarLastSynced(String time) {
    return 'Zsynchronizowano $time';
  }

  @override
  String get calendarNeverSynced => 'Jeszcze nie zsynchronizowano';

  @override
  String get calendarSyncing => 'Synchronizowanie…';

  @override
  String get calendarViewDay => 'Dzień';

  @override
  String get calendarShow => 'Pokaż';

  @override
  String get calendarHide => 'Ukryj';

  @override
  String get calendarRsvpGoing => 'Idziesz?';

  @override
  String get calendarRsvpYes => 'Tak';

  @override
  String get calendarRsvpNo => 'Nie';

  @override
  String get calendarRsvpMaybe => 'Może';

  @override
  String get calendarRsvpFailed => 'Nie udało się zaktualizować odpowiedzi';

  @override
  String get calendarNewEvent => 'Nowe wydarzenie';

  @override
  String get calendarComposerTitleHint => 'Dodaj tytuł';

  @override
  String get calendarComposerStarts => 'Początek';

  @override
  String get calendarComposerEnds => 'Koniec';

  @override
  String get calendarComposerDate => 'Data';

  @override
  String get calendarComposerEndDate => 'Ostatni dzień';

  @override
  String get calendarComposerGuestsHint => 'Dodaj gości przez e-mail';

  @override
  String get calendarComposerMeet => 'Dodaj link do Google Meet';

  @override
  String get calendarComposerLocationHint => 'Dodaj lokalizację';

  @override
  String get calendarComposerDescriptionHint => 'Dodaj opis';

  @override
  String get calendarComposerCalendar => 'Kalendarz';

  @override
  String get calendarComposerTitleRequired =>
      'Dodaj tytuł, aby zapisać wydarzenie';

  @override
  String get calendarComposerInvalidGuests =>
      'Jeden z adresów e-mail gości jest nieprawidłowy';

  @override
  String get calendarComposerEndBeforeStart =>
      'Wydarzenie musi kończyć się po rozpoczęciu';

  @override
  String get calendarComposerSaveFailed =>
      'Nie udało się utworzyć wydarzenia. Spróbuj ponownie.';

  @override
  String get calendarComposerGuestsNotified =>
      'Goście dostają zaproszenie e-mailem od Google.';

  @override
  String get calendarDeleteEvent => 'Usuń wydarzenie';

  @override
  String calendarDeleteConfirmTitle(String title) {
    return 'Usunąć „$title”?';
  }

  @override
  String get calendarDeleteConfirmBody =>
      'Zostanie usunięte z Kalendarza Google.';

  @override
  String get calendarDeleteConfirmGuests =>
      'Zostanie usunięte z Kalendarza Google, a wszyscy goście dostaną informację o odwołaniu.';

  @override
  String get calendarDeleteConfirmInvite =>
      'Zostanie usunięte tylko z Twojego kalendarza. Organizator i pozostali goście nadal będą je mieć.';

  @override
  String get calendarDeleteConfirmRecurring =>
      'Usunięte zostanie tylko to wystąpienie; reszta cyklu pozostanie.';

  @override
  String get calendarDeleteFailed =>
      'Nie udało się usunąć wydarzenia. Spróbuj ponownie.';

  @override
  String get calendarMoveFailed =>
      'Nie udało się przenieść wydarzenia. Wróciło na poprzednie miejsce.';

  @override
  String get activityCreatedCalendarEvent =>
      'Utworzono wydarzenie w kalendarzu';

  @override
  String get activityMovedCalendarEvent =>
      'Przeniesiono wydarzenie w kalendarzu';

  @override
  String get activityDeletedCalendarEvent => 'Usunięto wydarzenie z kalendarza';

  @override
  String get calendarAddAccount => 'Dodaj konto kalendarza';

  @override
  String get calendarSettingsTitle => 'Kalendarz Google';

  @override
  String get calendarSettingsDescription =>
      'Połącz konto Google, aby synchronizować wydarzenia do tej przestrzeni. Te kalendarze są tutaj twoje.';

  @override
  String get calendarSyncNow => 'Synchronizuj teraz';

  @override
  String get calendarNoWorkspace =>
      'Wybierz obszar roboczy, aby wyświetlić jego kalendarz';

  @override
  String get notificationMeetingStartsSoon =>
      'Spotkanie wkrótce się rozpocznie';

  @override
  String get notifyMeetingStartsSoon =>
      'Gdy spotkanie z kalendarza ma się wkrótce rozpocząć';

  @override
  String get notificationCalendarAuthExpiredTitle => 'Kalendarz rozłączony';

  @override
  String notificationCalendarAuthExpiredBody(String email) {
    return 'Połącz ponownie $email, aby wznowić synchronizację';
  }

  @override
  String get notificationCalendarAuthExpiredBodyNoEmail =>
      'Połącz ponownie kalendarz, aby wznowić synchronizację';

  @override
  String get notifyCalendarAuthExpired =>
      'Gdy konto kalendarza wymaga ponownego połączenia';

  @override
  String get notificationRigStatusChanged => 'Aktualizacje rigów';

  @override
  String get notifyRigStatusChanged =>
      'Gdy rig zostanie przejęty, odzyskany lub ulegnie awarii';

  @override
  String get notificationRigTakenOver => 'Rig przejęty';

  @override
  String get notificationRigTakenOverBody =>
      'Osoba steruje maszyną; agent może obserwować, ale nie działać.';

  @override
  String get notificationRigReleased => 'Zwolniono kontrolę nad rigiem';

  @override
  String get notificationRigReleasedBody => 'Agent odzyskał maszynę.';

  @override
  String get notificationRigReclaimed => 'Rig odzyskany';

  @override
  String get notificationRigReclaimedBodyIdle =>
      'Był bezczynny, więc maszyna została zamknięta, aby zwolnić pamięć.';

  @override
  String get notificationRigReclaimedBodyTtl =>
      'Osiągnął limit czasu i został zamknięty.';

  @override
  String get notificationRigFailed => 'Awaria riga';

  @override
  String get notificationRigFailedBody =>
      'Hiperwizor pod nim przestał działać. Otwórz maszynę ponownie, aby kontynuować.';

  @override
  String get calendarAlertLeadTime => 'Czas wyprzedzenia alertu';

  @override
  String get calendarAlertLeadTimeSubtitle =>
      'Jak wcześnie przed spotkaniem Cię powiadomić';

  @override
  String calendarConnectedAs(String email) {
    return 'Połączono jako $email';
  }

  @override
  String calendarAttendeesCount(int count) {
    return '$count uczestników';
  }

  @override
  String get calendarEventLabel => 'Wydarzenie';

  @override
  String get calendarRecurring => 'Wydarzenie cykliczne';

  @override
  String get calendarGoogleMeet => 'Google Meet';

  @override
  String get calendarOrganizer => 'Organizator';

  @override
  String get calendarYou => 'Ty';

  @override
  String get calendarShowFewer => 'Pokaż mniej';

  @override
  String get calendarRsvpAwaiting => 'Oczekuje';

  @override
  String calendarParticipantsCount(int count) {
    return '$count uczestników';
  }

  @override
  String calendarSeeAllParticipants(int count) {
    return 'Zobacz wszystkich $count uczestników';
  }

  @override
  String calendarRsvpCountYes(int count) {
    return '$count tak';
  }

  @override
  String calendarRsvpCountNo(int count) {
    return '$count nie';
  }

  @override
  String calendarRsvpCountMaybe(int count) {
    return '$count może';
  }

  @override
  String calendarRsvpCountAwaiting(int count) {
    return '$count oczekuje';
  }

  @override
  String calendarLeadMinutesOption(int count) {
    return '$count min';
  }

  @override
  String get openInEditorPrompt => 'Otworzyć w którym edytorze?';

  @override
  String openInIde(String editor) {
    return 'Otwórz w $editor';
  }

  @override
  String failedToOpenInIde(String editor, String error) {
    return 'Nie udało się otworzyć w $editor: $error';
  }

  @override
  String get profileSearchHint => 'Szukaj pull requestów…';

  @override
  String get stopAgentRun => 'Zatrzymaj uruchomienie';

  @override
  String get stopAgentRunConfirm =>
      'Zatrzymać to uruchomienie? Praca w toku zostanie utracona.';

  @override
  String get inProgress => 'W toku';

  @override
  String get drafts => 'Szkice';

  @override
  String get sortOldest => 'Najstarsze';

  @override
  String get sortLargest => 'Największe';

  @override
  String get prFilterTooltip => 'Filtruj';

  @override
  String prFilterActiveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count aktywnego filtra',
      many: '$count aktywnych filtrów',
      few: '$count aktywne filtry',
      one: '$count aktywny filtr',
    );
    return '$_temp0';
  }

  @override
  String get prFilterAddFilter => 'Dodaj filtr…';

  @override
  String get prFilterFieldHint => 'Filtruj…';

  @override
  String get prFilterCategoryStatus => 'Status';

  @override
  String get prFilterCategoryAuthor => 'Autor';

  @override
  String get prFilterCategoryReviewer => 'Recenzenci';

  @override
  String get prFilterCategoryContent => 'Treść';

  @override
  String get prFilterCategoryRepoOwner => 'Właściciel repozytorium';

  @override
  String get prFilterCategoryRepoName => 'Nazwa repozytorium';

  @override
  String get prFilterCategoryOpenedDate => 'Data otwarcia';

  @override
  String get prFilterCategoryUpdatedDate => 'Data aktualizacji';

  @override
  String get prFilterQuickToReview => 'Szybkie do zrecenzowania';

  @override
  String get prFilterClearAll => 'Wyczyść filtry';

  @override
  String prFilterMatchCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pull requesta',
      many: '$count pull requestów',
      few: '$count pull requesty',
      one: '$count pull request',
    );
    return '$_temp0';
  }

  @override
  String prFilterHiddenOptions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count opcji niepasujących do żadnego pull requesta',
      many: '$count opcji niepasujących do żadnego pull requesta',
      few: '$count opcje niepasujące do żadnego pull requesta',
      one: '$count opcja niepasująca do żadnego pull requesta',
    );
    return '$_temp0';
  }

  @override
  String get prFilterContentHint => 'Tytuł lub treść zawiera…';

  @override
  String get prFilterNoOptions => 'Brak pasujących opcji';

  @override
  String get prFilterChipIs => 'jest';

  @override
  String get prFilterChipIsAnyOf => 'jest jednym z';

  @override
  String get prFilterChipContains => 'zawiera';

  @override
  String get prFilterChipSince => 'od';

  @override
  String get prFilterAddFilterButton => 'Dodaj filtr';

  @override
  String prFilterClearCategory(String category) {
    return 'Wyczyść filtr $category';
  }

  @override
  String get prFilterCurrentUser => 'Bieżący użytkownik';

  @override
  String get prStatusDraft => 'Szkic';

  @override
  String get prStatusOpen => 'Otwarty';

  @override
  String get prStatusInReview => 'W recenzji';

  @override
  String get prStatusChangesRequested => 'Zażądano zmian';

  @override
  String get prStatusApproved => 'Zatwierdzony';

  @override
  String get prStatusMerged => 'Scalony';

  @override
  String get prStatusClosed => 'Zamknięty';

  @override
  String get prDateWindowDay => '1 dzień temu';

  @override
  String get prDateWindowThreeDays => '3 dni temu';

  @override
  String get prDateWindowWeek => 'Tydzień temu';

  @override
  String get prDateWindowMonth => 'Miesiąc temu';

  @override
  String get prDateWindowThreeMonths => '3 miesiące temu';

  @override
  String get prDateWindowSixMonths => '6 miesięcy temu';

  @override
  String get prDateWindowYear => 'Rok temu';

  @override
  String get prDisplayOptions => 'Opcje wyświetlania';

  @override
  String get prDisplayGrouping => 'Grupowanie';

  @override
  String get prDisplayOrdering => 'Sortowanie';

  @override
  String get prDisplayShowDrafts => 'Pokaż szkice';

  @override
  String get prDisplayMergedWindow => 'Zakres scalonych';

  @override
  String get prDisplayMergedWindowDay => 'Ostatni dzień';

  @override
  String get prDisplayMergedWindowWeek => 'Ostatni tydzień';

  @override
  String get prDisplayMergedWindowMonth => 'Ostatni miesiąc';

  @override
  String get prDisplayProperties => 'Właściwości wyświetlania';

  @override
  String get prGroupingRepository => 'Repozytorium';

  @override
  String get prGroupingAuthor => 'Autor';

  @override
  String get prGroupingStatus => 'Status';

  @override
  String get prGroupingNone => 'Bez grupowania';

  @override
  String get prPropertyRepository => 'Repozytorium';

  @override
  String get prPropertyId => 'ID';

  @override
  String get prPropertyBranch => 'Gałąź';

  @override
  String get prPropertyUpdated => 'Zaktualizowano';

  @override
  String get prPropertyAuthor => 'Autor';

  @override
  String get prPropertyChecks => 'Sprawdzenia';

  @override
  String get prPropertyDiff => 'Diff';

  @override
  String get prPropertyComments => 'Komentarze';

  @override
  String get keybindingOpenFilterMenu => 'Otwórz menu filtrów';

  @override
  String countSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count wybranych',
      many: '$count wybranych',
      few: '$count wybrane',
      one: '$count wybrany',
    );
    return '$_temp0';
  }

  @override
  String get summary => 'Podsumowanie';

  @override
  String get kbMove => 'przenoszenie';

  @override
  String get kbSearch => 'wyszukiwanie';

  @override
  String get kbViewed => 'wyświetlone';

  @override
  String get kbCollapse => 'zwijanie';

  @override
  String get appearance => 'Wygląd';

  @override
  String get appearanceSettingsDescription => 'Motyw, język i typografia.';

  @override
  String get notificationsSettingsDescription =>
      'Wybierz, które zdarzenia agentów i obszarów roboczych Cię powiadamiają.';

  @override
  String get advanced => 'Zaawansowane';

  @override
  String get accounts => 'Konta';

  @override
  String get mcpServers => 'Serwery MCP';

  @override
  String get remoteControlAndDevices => 'Sterowanie zdalne i urządzenia';

  @override
  String get remoteControlAndDevicesSettingsDescription =>
      'Sparuj telefony i skonfiguruj serwer zdalnego sterowania.';

  @override
  String get voiceAndMeetingsSettingsDescription =>
      'Modele mowy i diaryzacji hostowane przez ten serwer.';

  @override
  String get needsSetupLabel => 'Wymaga konfiguracji';

  @override
  String get collapseSidebar => 'Zwiń pasek boczny';

  @override
  String get expandSidebar => 'Rozwiń pasek boczny';

  @override
  String get filterSpacesHint => 'Filtruj przestrzenie';

  @override
  String noSpacesMatch(String query) {
    return 'Żadne przestrzenie nie pasują do „$query”';
  }

  @override
  String get privacy => 'Prywatność';

  @override
  String get sendDiffContentTitle => 'Wysyłanie treści diffów do adaptera AI';

  @override
  String get diffSharingOnSubtitle =>
      'Surowe wiersze diffów są dołączane do promptów agenta, aby pogłębić recenzję.';

  @override
  String get diffSharingOffSubtitle =>
      'Agenty korzystają tylko z metadanych strukturalnych (ścieżki plików, numery wierszy, opis PR); surowy kod nie opuszcza aplikacji.';

  @override
  String get errorReportingTitle => 'Udostępnianie raportów awarii';

  @override
  String get errorReportingOnSubtitle =>
      'Diagnostyka awarii, błędów i wydajności jest wysyłana, aby pomóc naprawiać błędy.';

  @override
  String get errorReportingOffSubtitle =>
      'Diagnostyka jest wyłączona. Żadne raporty awarii ani błędów nie są wysyłane.';

  @override
  String get onboardingDiagnosticsTitle => 'Pomóż ulepszać Control Center';

  @override
  String get onboardingDiagnosticsSubtitle =>
      'Wysyłaj diagnostykę awarii, błędów i wydajności, abyśmy mogli szybciej naprawiać problemy. Możesz to zmienić w każdej chwili w Ustawienia → Prywatność.';

  @override
  String get usageAnalyticsTitle => 'Udostępnianie analityki użycia';

  @override
  String get usageAnalyticsOnSubtitle =>
      'Wszyscy klienci tego serwera wysyłają pseudonimizowane zdarzenia użycia (ekrany, akcje, liczniki). Nigdy imion, treści wiadomości, ścieżek plików ani adresów e-mail.';

  @override
  String get usageAnalyticsOffSubtitle =>
      'Analityka użycia jest wyłączona. Żaden klient tego serwera nie wysyła zdarzeń użycia.';

  @override
  String get usageAnalyticsManagedOnSubtitle =>
      'Klienci tego serwera wysyłają pseudonimizowane zdarzenia użycia. Zmienić to może tylko operator serwera.';

  @override
  String get usageAnalyticsManagedOffSubtitle =>
      'Analityka użycia jest wyłączona na tym serwerze. Zmienić to może tylko operator serwera.';

  @override
  String get onboardingUsageAnalyticsSubtitle =>
      'Wysyłaj pseudonimizowane zdarzenia użycia ze wszystkich klientów tego serwera, abyśmy wiedzieli, które funkcje pomagają. Nigdy imion, treści wiadomości, ścieżek plików ani adresów e-mail. Możesz to zmienić w każdej chwili w Ustawienia → Prywatność.';

  @override
  String get blocked => 'Zablokowany';

  @override
  String get idle => 'Bezczynny';

  @override
  String get noRunsYet => 'Brak uruchomień';

  @override
  String get copyPath => 'Kopiuj ścieżkę';

  @override
  String get copyRelativePath => 'Kopiuj ścieżkę względną';

  @override
  String get nameRequired => 'Nazwa jest wymagana';

  @override
  String get import => 'Importuj';

  @override
  String watchVideoOn(String provider) {
    return 'Zobacz film na $provider';
  }

  @override
  String get branchTemplate => 'Szablon nazwy gałęzi';

  @override
  String get branchTemplateDescription =>
      'Wzorzec nazwy gałęzi tworzonej, gdy zgłoszenie jest rozpoczynane w odizolowanym drzewie roboczym.';

  @override
  String branchTemplatePreview(String example) {
    return 'Przykład: $example';
  }

  @override
  String get deletePipelineRun => 'Usuń uruchomienie potoku';

  @override
  String deletePipelineRunConfirm(String pipeline) {
    return 'Usunąć to uruchomienie potoku „$pipeline”? Tej operacji nie można cofnąć.';
  }

  @override
  String errorDeletingPipelineRun(String error) {
    return 'Błąd usuwania uruchomienia potoku: $error';
  }

  @override
  String get deleteTicket => 'Usuń zgłoszenie';

  @override
  String get ticketStartNeedsSpace => 'Brak przestrzeni do pracy';

  @override
  String get ticketStartWithAi => 'Rozpocznij z AI';

  @override
  String get ticketOpenConversation => 'Otwórz rozmowę';

  @override
  String get ticketStartNoModelTitle => 'Brak domyślnego modelu';

  @override
  String get ticketStartNoModelBody =>
      'Rozpoczęcie zgłoszenia z AI używa domyślnego modelu obszaru roboczego, a żaden nie jest ustawiony. Wybierz model w Ustawieniach, a następnie rozpocznij ponownie.';

  @override
  String get ticketStartOpenModels => 'Otwórz ustawienia modeli';

  @override
  String deleteTicketConfirm(String title) {
    return 'Usunąć „$title”? Tej operacji nie można cofnąć.';
  }

  @override
  String errorDeletingTicket(String error) {
    return 'Błąd usuwania zgłoszenia: $error';
  }

  @override
  String deleteWorkspaceConfirm(String name) {
    return 'Usunąć „$name”? Powiązane repozytoria na dysku nie zostaną dotknięte.';
  }

  @override
  String errorDeletingWorkspace(String error) {
    return 'Błąd usuwania obszaru roboczego: $error';
  }

  @override
  String get indexCode => 'Indeksuj kod';

  @override
  String get indexNoGrammars => 'Gramatyki kodu niezainstalowane';

  @override
  String get indexFailed => 'Indeksowanie nie powiodło się';

  @override
  String indexedSymbolsCount(int count) {
    return 'Zindeksowano $count symboli';
  }

  @override
  String get nodeConfigReducer => 'Reducer';

  @override
  String get nodeConfigReducerHelp =>
      'Jak scalić, gdy ten klucz wyjściowy ma już wartość';

  @override
  String get nodeConfigTimeoutMs => 'Limit czasu (ms)';

  @override
  String get nodeConfigRetryAttempts => 'Liczba ponownych prób';

  @override
  String get nodeConfigContinueOnFail =>
      'Kontynuuj, jeśli ten krok się nie powiedzie';

  @override
  String get nodeConfigOutputSchema => 'Schemat wyjściowy (JSON)';

  @override
  String get nodeConfigOutputSchemaHelp =>
      'Schemat JSON, jaki musi spełniać wyjście kroku';

  @override
  String get nodeConfigBackupRetentionDays => 'Usuń kopie starsze niż (dni)';

  @override
  String get nodeConfigBackupRetentionDaysHelp =>
      'Usuwane są tylko kopie tego obszaru roboczego. Podaj dodatnią liczbę dni.';

  @override
  String get diffLineDisplay => 'Długie wiersze w diffach';

  @override
  String get diffLineDisplayDescription =>
      'Zawijaj długie wiersze lub przewijaj je w poziomie';

  @override
  String get diffLineWrap => 'Zawijaj';

  @override
  String get diffLineScroll => 'Przewijaj w poziomie';

  @override
  String get actions => 'Akcje';

  @override
  String get activate => 'Aktywuj';

  @override
  String get activity => 'Aktywność';

  @override
  String get activitySearchHint => 'Szukaj w aktywności';

  @override
  String get activityNoMatches =>
      'Żadna aktywność nie spełnia kryteriów filtrów';

  @override
  String activityPageRange(int start, int end, int total) {
    return '$start–$end z $total';
  }

  @override
  String get activityPreviousPage => 'Poprzednia strona';

  @override
  String get activityNextPage => 'Następna strona';

  @override
  String get activityNetworkLocal => 'Localhost';

  @override
  String activityFilterIp(String ip) {
    return 'IP $ip';
  }

  @override
  String activityFilterCountry(String country) {
    return 'Kraj $country';
  }

  @override
  String get activitySavedWorkspaceLogo => 'Zapisano logo obszaru roboczego';

  @override
  String activityVerbCreated(String target) {
    return 'Utworzono $target';
  }

  @override
  String activityVerbUpdated(String target) {
    return 'Zaktualizowano $target';
  }

  @override
  String activityVerbDeleted(String target) {
    return 'Skasowano $target';
  }

  @override
  String activityVerbAdded(String target) {
    return 'Dodano $target';
  }

  @override
  String activityVerbRemoved(String target) {
    return 'Usunięto $target';
  }

  @override
  String activityVerbInvited(String target) {
    return 'Zaproszono $target';
  }

  @override
  String activityVerbChanged(String target) {
    return 'Zmieniono $target';
  }

  @override
  String activityVerbStarted(String target) {
    return 'Rozpoczęto $target';
  }

  @override
  String activityVerbStopped(String target) {
    return 'Zatrzymano $target';
  }

  @override
  String activityVerbWrote(String target) {
    return 'Zapisano $target';
  }

  @override
  String get activityTargetAgent => 'agenta';

  @override
  String get activityTargetTicket => 'zgłoszenie';

  @override
  String get activityTargetWorkspace => 'obszar roboczy';

  @override
  String get activityTargetRepository => 'repozytorium';

  @override
  String get activityTargetMember => 'członka';

  @override
  String get activityTargetInvite => 'zaproszenie';

  @override
  String get activityTargetSpace => 'przestrzeń';

  @override
  String get activityTargetMessage => 'wiadomość';

  @override
  String get activityTargetCache => 'cache';

  @override
  String get activityTargetFile => 'plik';

  @override
  String get activityTargetPipeline => 'potok';

  @override
  String get activityTargetProvider => 'dostawcę';

  @override
  String get activityTargetModel => 'model';

  @override
  String get activityTargetSkill => 'skill';

  @override
  String get activityTargetTodo => 'zadanie';

  @override
  String get activityTargetMeeting => 'spotkanie';

  @override
  String get activityTargetProject => 'projekt';

  @override
  String get activityTargetTeam => 'zespół';

  @override
  String get activityTargetDevice => 'urządzenie';

  @override
  String get activityTargetPreference => 'preferencję';

  @override
  String get activityTargetBudget => 'budżet';

  @override
  String activityVerbApproved(String target) {
    return 'Zatwierdzono $target';
  }

  @override
  String activityVerbArchived(String target) {
    return 'Zarchiwizowano $target';
  }

  @override
  String activityVerbAssigned(String target) {
    return 'Przypisano $target';
  }

  @override
  String activityVerbBackedUp(String target) {
    return 'Zabezpieczono $target';
  }

  @override
  String activityVerbCancelled(String target) {
    return 'Anulowano $target';
  }

  @override
  String activityVerbCleared(String target) {
    return 'Wyczyszczono $target';
  }

  @override
  String activityVerbClosed(String target) {
    return 'Zamknięto $target';
  }

  @override
  String activityVerbCommitted(String target) {
    return 'Wycommitowano $target';
  }

  @override
  String activityVerbCompacted(String target) {
    return 'Skompresowano $target';
  }

  @override
  String activityVerbCompleted(String target) {
    return 'Ukończono $target';
  }

  @override
  String activityVerbConnected(String target) {
    return 'Połączono $target';
  }

  @override
  String activityVerbContinued(String target) {
    return 'Kontynuowano $target';
  }

  @override
  String activityVerbDisconnected(String target) {
    return 'Rozłączono $target';
  }

  @override
  String activityVerbDispatched(String target) {
    return 'Zlecono $target';
  }

  @override
  String activityVerbDrained(String target) {
    return 'Opróżniono $target';
  }

  @override
  String activityVerbEnrolled(String target) {
    return 'Zapisano $target';
  }

  @override
  String activityVerbEstimated(String target) {
    return 'Oszacowano $target';
  }

  @override
  String activityVerbImported(String target) {
    return 'Zaimportowano $target';
  }

  @override
  String activityVerbInstalled(String target) {
    return 'Zainstalowano $target';
  }

  @override
  String activityVerbKilled(String target) {
    return 'Zabito $target';
  }

  @override
  String activityVerbMarked(String target) {
    return 'Oznaczono $target';
  }

  @override
  String activityVerbMerged(String target) {
    return 'Scalono $target';
  }

  @override
  String activityVerbOpened(String target) {
    return 'Otwarto $target';
  }

  @override
  String activityVerbPaused(String target) {
    return 'Wstrzymano $target';
  }

  @override
  String activityVerbPolled(String target) {
    return 'Odpytano $target';
  }

  @override
  String activityVerbPrepared(String target) {
    return 'Przygotowano $target';
  }

  @override
  String activityVerbProcessed(String target) {
    return 'Przetworzono $target';
  }

  @override
  String activityVerbPublished(String target) {
    return 'Opublikowano $target';
  }

  @override
  String activityVerbRefined(String target) {
    return 'Dopracowano $target';
  }

  @override
  String activityVerbRefreshed(String target) {
    return 'Odświeżono $target';
  }

  @override
  String activityVerbRegistered(String target) {
    return 'Zarejestrowano $target';
  }

  @override
  String activityVerbRenamed(String target) {
    return 'Zmieniono nazwę $target';
  }

  @override
  String activityVerbReordered(String target) {
    return 'Zmieniono kolejność $target';
  }

  @override
  String activityVerbResponded(String target) {
    return 'Odpowiedziano na $target';
  }

  @override
  String activityVerbRestored(String target) {
    return 'Przywrócono $target';
  }

  @override
  String activityVerbResumed(String target) {
    return 'Wznowiono $target';
  }

  @override
  String activityVerbRetried(String target) {
    return 'Ponowiono $target';
  }

  @override
  String activityVerbReverted(String target) {
    return 'Cofnięto $target';
  }

  @override
  String activityVerbReviewed(String target) {
    return 'Zrecenzowano $target';
  }

  @override
  String activityVerbRan(String target) {
    return 'Uruchomiono $target';
  }

  @override
  String activityVerbSelected(String target) {
    return 'Wybrano $target';
  }

  @override
  String activityVerbSent(String target) {
    return 'Wysłano $target';
  }

  @override
  String activityVerbStaged(String target) {
    return 'Dodano do stage\'u $target';
  }

  @override
  String activityVerbSteered(String target) {
    return 'Nakierowano $target';
  }

  @override
  String activityVerbSubmitted(String target) {
    return 'Zgłoszono $target';
  }

  @override
  String activityVerbSynced(String target) {
    return 'Zsynchronizowano $target';
  }

  @override
  String activityVerbToggled(String target) {
    return 'Przełączono $target';
  }

  @override
  String activityVerbUninstalled(String target) {
    return 'Odinstalowano $target';
  }

  @override
  String activityVerbUnstaged(String target) {
    return 'Usunięto ze stage\'u $target';
  }

  @override
  String get activityTargetActionPolicy => 'politykę akcji';

  @override
  String get activityTargetGoalRun => 'uruchomienie celu';

  @override
  String get activityTargetRunLog => 'dziennik uruchomienia';

  @override
  String get activityTargetWorkingMemory => 'pamięć roboczą';

  @override
  String get activityTargetRoutingPolicy => 'politykę routingu';

  @override
  String get activityTargetAutonomy => 'autonomię';

  @override
  String get activityTargetCalendar => 'kalendarz';

  @override
  String get activityTargetChecker => 'kontrolera';

  @override
  String get activityTargetEditor => 'edytor';

  @override
  String get activityTargetConfirmation => 'potwierdzenie';

  @override
  String get activityTargetTunnel => 'tunel';

  @override
  String get activityTargetConversation => 'rozmowę';

  @override
  String get activityTargetCredentials => 'dane uwierzytelniające';

  @override
  String get activityTargetDictation => 'dyktowanie';

  @override
  String get activityTargetAgentRun => 'uruchomienie agenta';

  @override
  String get activityTargetEvalSuite => 'zestaw eval';

  @override
  String get activityTargetWorker => 'workera';

  @override
  String get activityTargetWorktree => 'drzewo robocze';

  @override
  String get activityTargetMcpServer => 'serwer MCP';

  @override
  String get activityTargetMemoryAccessGrant =>
      'uprawnienie dostępu do pamięci';

  @override
  String get activityTargetMemoryDomain => 'dziedzinę pamięci';

  @override
  String get activityTargetMemoryFact => 'fakt pamięci';

  @override
  String get activityTargetMemoryPolicy => 'politykę pamięci';

  @override
  String get activityTargetFeed => 'kanał';

  @override
  String get activityTargetNote => 'notatkę';

  @override
  String get activityTargetPipelineRun => 'uruchomienie potoku';

  @override
  String get activityTargetPipelineTrigger => 'wyzwalacz potoku';

  @override
  String get activityTargetPlan => 'plan';

  @override
  String get activityTargetPullRequest => 'pull request';

  @override
  String get activityTargetReview => 'recenzję';

  @override
  String get activityTargetProcess => 'proces';

  @override
  String get activityTargetProviderPolicy => 'politykę dostawcy';

  @override
  String get activityTargetReaction => 'reakcję';

  @override
  String get activityTargetReviewSpace => 'przestrzeń recenzji';

  @override
  String get activityTargetReviewStudio => 'studio recenzji';

  @override
  String get activityTargetServerData => 'dane serwera';

  @override
  String get activityTargetSoundscape => 'pejzaż dźwiękowy';

  @override
  String get activityTargetSession => 'sesję';

  @override
  String get activityTargetTerminal => 'terminal';

  @override
  String get activityTargetTicketLink => 'powiązanie zgłoszenia';

  @override
  String get activityTargetTicketSync => 'synchronizację zgłoszenia';

  @override
  String get activityTargetProfile => 'profil';

  @override
  String get activityTargetVoiceProfile => 'profil głosowy';

  @override
  String get activityTargetWeather => 'prognozę pogody';

  @override
  String get activityTargetWorkProduct => 'efekt pracy';

  @override
  String get activityChangedMemberRole => 'Zmieniono rolę członka';

  @override
  String get activityChangedMemberRepoAccess =>
      'Zmieniono dostęp członka do repozytorium';

  @override
  String get activityRefreshedWeather => 'Odświeżono prognozę pogody';

  @override
  String get activitySetWeatherLocation => 'Ustawiono lokalizację pogody';

  @override
  String get activityClearedWeatherLocation =>
      'Wyczyszczono lokalizację pogody';

  @override
  String get activityMarkedAllArticlesRead =>
      'Oznaczono wszystkie artykuły jako przeczytane';

  @override
  String get activityMarkedArticleRead => 'Oznaczono artykuł jako przeczytany';

  @override
  String get activityUpdatedSavedArticle => 'Zaktualizowano zapisany artykuł';

  @override
  String get activityTookOverSession => 'Przejęto sesję';

  @override
  String get activityHandedBackSession => 'Zwrócono sesję';

  @override
  String get activityCommittedAndPushed => 'Wycommitowano i wypchnięto';

  @override
  String get activityBackedUpServer => 'Wykonano kopię zapasową danych serwera';

  @override
  String get activityRespondedToInvitation =>
      'Odpowiedziano na zaproszenie na wydarzenie';

  @override
  String get activityDisconnectedCalendar => 'Rozłączono kalendarz';

  @override
  String get activityMarkedFileViewed => 'Oznaczono plik jako obejrzany';

  @override
  String get activityRespondedToApproval =>
      'Odpowiedziano na prośbę o zatwierdzenie';

  @override
  String get activityChangedTunnel => 'Zmieniono ustawienie tunelu';

  @override
  String get activitySentMessageToAgent => 'Wysłano wiadomość do agenta';

  @override
  String get activityOpenedReviewSpace => 'Otwarto przestrzeń recenzji';

  @override
  String get activityOpenedStandingConversation => 'Otwarto stałą rozmowę';

  @override
  String get activityStartedRecording => 'Rozpoczęto nagranie';

  @override
  String get activityStoppedRecording => 'Zatrzymano nagranie';

  @override
  String get activityToggledMcpServer => 'Przełączono serwer MCP';

  @override
  String get activitySavedApiKey => 'Zapisano klucz API';

  @override
  String get activityRemovedProviderCredential =>
      'Usunięto dane uwierzytelniające dostawcy';

  @override
  String get activityUpdatedLinkedRepos =>
      'Zaktualizowano powiązane repozytoria';

  @override
  String get activityUnlinkedRepo => 'Odwiązano repozytorium';

  @override
  String get activityUpdatedActionItem => 'Zaktualizowano zadanie do wykonania';

  @override
  String get activityAdoptedFirstModelPick =>
      'Wybrano model, który został domyślnym modelem obszaru roboczego';

  @override
  String adRulesCount(int count) {
    return '$count reguł reklam';
  }

  @override
  String get adapter => 'Adapter';

  @override
  String get adapters => 'Adaptery';

  @override
  String get adaptersAutoDetected =>
      'Automatycznie wykryte runnery agentów dostępne na tym komputerze. Zainstaluj brakujące narzędzia CLI, aby włączyć dodatkowe runnery.';

  @override
  String get add => 'Dodaj';

  @override
  String get addAComment => 'Dodaj komentarz';

  @override
  String get addAReaction => 'Dodaj reakcję';

  @override
  String get addASuggestion => 'Dodaj sugestię';

  @override
  String get addEmoji => 'Dodaj emoji';

  @override
  String get addFeed => 'Dodaj kanał';

  @override
  String get addressBarHint => 'Wpisz adres URL';

  @override
  String get addFromFile => 'Dodaj z pliku';

  @override
  String get addGif => 'Dodaj GIF';

  @override
  String get addLocalCheckoutDescription =>
      'Dodaj lokalny checkout, aby zacząć na nim pracować z tego obszaru roboczego.';

  @override
  String get addRepository => 'Dodaj repozytorium';

  @override
  String addSelectedRepositories(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Dodaj $count repozytorium',
      many: 'Dodaj $count repozytoriów',
      few: 'Dodaj $count repozytoria',
      one: 'Dodaj repozytorium',
    );
    return '$_temp0';
  }

  @override
  String get addRepoBrowseIntro =>
      'Przeglądaj foldery na maszynie, na której działa serwer, i wybierz checkouty gita do zarejestrowania.';

  @override
  String get selectThisFolder => 'Wybierz ten folder';

  @override
  String get deselectThisFolder => 'Odznacz ten folder';

  @override
  String get goUp => 'W górę';

  @override
  String get noSubfoldersHere => 'Brak podfolderów';

  @override
  String get notAGitRepository => 'Ten folder nie jest repozytorium gita.';

  @override
  String get addToken => 'Dodaj token';

  @override
  String get addWorkspace => 'Dodaj obszar roboczy';

  @override
  String get addWorkspaceEllipsis => 'Dodaj obszar roboczy…';

  @override
  String get added => 'Dodano';

  @override
  String get addingEllipsis => 'Dodawanie…';

  @override
  String get agent => 'Agent';

  @override
  String conversationCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count rozmowy',
      many: '$count rozmów',
      few: '$count rozmowy',
      one: '$count rozmowa',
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
      few: '$count pracują',
      one: '$count pracuje',
    );
    return '$_temp0';
  }

  @override
  String get conversationShowChildren => 'Pokaż rozmowy podrzędne';

  @override
  String get conversationHideChildren => 'Ukryj rozmowy podrzędne';

  @override
  String conversationTreeMenu(String title) {
    return 'Opcje: $title';
  }

  @override
  String childConversationOpenParent(String parent) {
    return 'Otwórz $parent';
  }

  @override
  String get childConversationParent => 'Rozmowa nadrzędna';

  @override
  String get childConversationClose => 'Zamknij';

  @override
  String get childConversationTask => 'Zadanie';

  @override
  String get agentName => 'Nazwa agenta';

  @override
  String get agents => 'Agenci';

  @override
  String get usersMentionSection => 'Osoby';

  @override
  String get ticketsMentionSection => 'Zgłoszenia';

  @override
  String get pullRequestsMentionSection => 'Pull requesty';

  @override
  String get meetingsMentionSection => 'Spotkania';

  @override
  String get entityRefTicketFallback => 'Zgłoszenie';

  @override
  String get entityRefPrFallback => 'Pull request';

  @override
  String get entityRefMeetingFallback => 'Spotkanie';

  @override
  String get aiReview => 'Recenzja AI';

  @override
  String get all => 'Wszystkie';

  @override
  String get allCommits => 'Wszystkie commity';

  @override
  String get allSources => 'Wszystkie źródła';

  @override
  String get allow => 'Zezwól';

  @override
  String get apiKeys => 'Klucze API';

  @override
  String get appFont => 'Czcionka aplikacji';

  @override
  String get appLogLevelDebugDescription =>
      'Dodaje szczegółowe ślady - do celów programistycznych.';

  @override
  String get appLogLevelDebugLabel => 'Debug';

  @override
  String get appLogLevelErrorDescription =>
      'Tylko nieoczekiwane błędy i wyjątki.';

  @override
  String get appLogLevelErrorLabel => 'Błąd';

  @override
  String get appLogLevelInfoDescription =>
      'Dodaje komunikaty cyklu życia i stanu.';

  @override
  String get appLogLevelInfoLabel => 'Info';

  @override
  String get appLogLevelNoneDescription =>
      'Brak jakichkolwiek danych wyjściowych w konsoli.';

  @override
  String get appLogLevelNoneLabel => 'Brak';

  @override
  String get appLogLevelVerboseDescription =>
      'Wszystko. Bardzo szumne - używaj tylko do debugowania.';

  @override
  String get appLogLevelVerboseLabel => 'Verbose';

  @override
  String get appLogLevelWarningDescription =>
      'Dodaje ostrzeżenia i problemy możliwe do naprawienia.';

  @override
  String get appLogLevelWarningLabel => 'Ostrzeżenie';

  @override
  String get appearanceLanguage => 'Wygląd i język';

  @override
  String get apply => 'Zastosuj';

  @override
  String get approve => 'Zatwierdź';

  @override
  String get quickApprovePullRequest => 'Zatwierdź ten pull request';

  @override
  String get githubBotAccount => 'Bot';

  @override
  String get agentApprovalRequired => 'Wymagane zatwierdzenie';

  @override
  String agentApprovalsMoreWaiting(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Jeszcze $count oczekuje',
      many: 'Jeszcze $count oczekuje',
      few: 'Jeszcze $count oczekują',
      one: 'Jeszcze $count oczekuje',
    );
    return '$_temp0';
  }

  @override
  String get approved => 'Zatwierdzono';

  @override
  String get articleNoun => 'Artykuł';

  @override
  String get articlesSubscribed => 'Artykuły z Twoich subskrybowanych kanałów.';

  @override
  String get askAi => 'Zapytaj AI';

  @override
  String get askAiReviewDescription => 'Poproś AI o zrecenzowanie tego PR';

  @override
  String get assignees => 'Osoby przypisane';

  @override
  String get attachImage => 'Załącz obraz';

  @override
  String get audioInput => 'Wejście audio';

  @override
  String get audioOutput => 'Wyjście audio';

  @override
  String get authenticationToken => 'Token uwierzytelniający';

  @override
  String get autoRecommended => 'Auto (zalecane)';

  @override
  String get available => 'Dostępne';

  @override
  String get back => 'Wstecz';

  @override
  String get backLabel => 'Wstecz';

  @override
  String get backend => 'Backend';

  @override
  String get blockAdsTrackers => 'Blokuj reklamy, trackery i banery cookie';

  @override
  String get blocking => 'Blokujące';

  @override
  String get bookmarkLabel => 'Zakładka';

  @override
  String get briefDescription => 'Krótki opis';

  @override
  String get bugLabel => 'Błąd';

  @override
  String get bundledDefaultsNeverUpdated =>
      'Wbudowane domyślne — bez aktualizacji';

  @override
  String get cancel => 'Anuluj';

  @override
  String get cancelEdit => 'Anuluj edycję';

  @override
  String get categoryNavigation => 'Nawigacja';

  @override
  String get change => 'Zmień';

  @override
  String get changesRequested => 'Zażądano zmian';

  @override
  String get spacesMentionSection => 'Przestrzenie';

  @override
  String get checkForUpdates => 'Sprawdź aktualizacje';

  @override
  String get checking => 'Sprawdzanie';

  @override
  String get checkingEllipsis => 'Sprawdzanie…';

  @override
  String get chooseAppFont => 'Wybierz czcionkę aplikacji';

  @override
  String get chooseCodeFont => 'Wybierz czcionkę kodu';

  @override
  String get clear => 'Wyczyść';

  @override
  String get clickToRetry => 'Kliknij, aby ponowić';

  @override
  String get close => 'Zamknij';

  @override
  String get closeEsc => 'Zamknij (Esc)';

  @override
  String get closeReader => 'Zamknij czytnik';

  @override
  String get closed => 'Zamknięte';

  @override
  String get codeFont => 'Czcionka kodu';

  @override
  String get codeFontLigatures => 'Ligatury czcionki kodu';

  @override
  String get codeFontLigaturesDescription =>
      'Renderuj ligatury programistyczne (=>, !=, ->) jako połączone glify w kodzie i diffach';

  @override
  String get markdownTabSize => 'Rozmiar tabulatora';

  @override
  String get markdownTabSizeDescription =>
      'Liczba spacji, o które klawisz Tab wcina tekst podczas pisania w Markdown';

  @override
  String get collapse => 'Zwiń';

  @override
  String get commandPalette => 'Paleta poleceń';

  @override
  String get commandPaletteOrgMembers => 'Członkowie organizacji';

  @override
  String get commandPaletteBrowseTeam => 'Przeglądaj zespół';

  @override
  String get commandPaletteBrowseTeamDesc =>
      'Wyświetl wszystkich członków organizacji';

  @override
  String get compactDone =>
      'Rozmowa została skompresowana. Wcześniejsza historia została zwinięta w podsumowanie.';

  @override
  String get compactNothing =>
      'Nie ma jeszcze czego kompresować. Rozmowa jest wciąż krótka.';

  @override
  String get compactBusy =>
      'Agent nadal pracuje. Skompresuj po zakończeniu tury.';

  @override
  String get compactUnavailable =>
      'Kompresja jest niedostępna na tym serwerze.';

  @override
  String get commandsMentionSection => 'Polecenia';

  @override
  String get comment => 'Komentarz';

  @override
  String get commentOnThisFile => 'Skomentuj ten plik';

  @override
  String get commented => 'Skomentowano';

  @override
  String get commits => 'Commity';

  @override
  String commitsShowingLatest(int loaded, int total) {
    return 'Wyświetlanie najnowszych $loaded z $total commitów';
  }

  @override
  String get prCloneProgressCloningTitle => 'Klonowanie repozytorium';

  @override
  String prCloneProgressCloningSubtitle(int fileCount) {
    return 'Ten PR zmienia $fileCount plików, co przekracza limit API GitHuba. Klonowanie repozytorium lokalnie…';
  }

  @override
  String get prCloneProgressCloningSubtitleNoCount =>
      'Ten PR przekracza limit plików API GitHuba. Klonowanie repozytorium lokalnie…';

  @override
  String get prCloneProgressFetchingTitle => 'Pobieranie refów PR';

  @override
  String get prCloneProgressFetchingSubtitle =>
      'Pobieranie gałęzi bazowej i refa head PR…';

  @override
  String get prCloneProgressComputingTitle => 'Obliczanie diffa';

  @override
  String get prCloneProgressComputingSubtitle =>
      'Uruchamianie git diff lokalnie…';

  @override
  String get prCloneProgressErrorTitle => 'Nie udało się wczytać diffa';

  @override
  String get prCloneProgressErrorSubtitle =>
      'Wystąpił błąd podczas klonowania lub obliczania diffa. Spróbuj odświeżyć.';

  @override
  String prCloneProgressElapsed(String elapsed) {
    return 'Nadal trwa… minęło $elapsed';
  }

  @override
  String confidenceLabel(int percent) {
    return 'Pewność: $percent%';
  }

  @override
  String get configuredLabel => 'Skonfigurowano.';

  @override
  String get confirmedBy => 'Potwierdzone przez';

  @override
  String get consensus => 'Konsensus';

  @override
  String get contentHint => 'Co powinno zostać zapamiętane';

  @override
  String get contentLabel => 'Treść';

  @override
  String get contentMarkdown => 'Treść (Markdown)';

  @override
  String get continueLabel => 'Kontynuuj';

  @override
  String get conversationMode => 'Tryb';

  @override
  String cookieRulesCount(int count) {
    return '$count reguł cookie';
  }

  @override
  String typeToConfirmPrompt(String value) {
    return 'Wpisz $value, aby potwierdzić.';
  }

  @override
  String get copied => 'Skopiowano!';

  @override
  String get copy => 'Kopiuj';

  @override
  String get copyAddress => 'Kopiuj adres';

  @override
  String get copyBaseBranchTooltip => 'Kopiuj nazwę gałęzi bazowej';

  @override
  String get copyHeadBranchTooltip => 'Kopiuj nazwę gałęzi źródłowej';

  @override
  String couldNotListDevices(String error) {
    return 'Nie udało się wyświetlić listy urządzeń: $error';
  }

  @override
  String get create => 'Utwórz';

  @override
  String get createOrSelectWorkspace =>
      'Utwórz lub wybierz obszar roboczy przed dodaniem repozytoriów.';

  @override
  String get createPullRequest => 'Utwórz pull request';

  @override
  String get createdByMe => 'Utworzone przeze mnie';

  @override
  String get currentParticipants => 'Bieżący uczestnicy';

  @override
  String daysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dnia temu',
      many: '$count dni temu',
      few: '$count dni temu',
      one: '$count dzień temu',
    );
    return '$_temp0';
  }

  @override
  String get deactivate => 'Dezaktywuj';

  @override
  String get delete => 'Usuń';

  @override
  String get deleteSpace => 'Usuń przestrzeń';

  @override
  String deleteConfirmName(String name) {
    return 'Usunąć „$name”?';
  }

  @override
  String get deleteFact => 'Usuń fakt';

  @override
  String get deleteFeedBody =>
      'Spowoduje to usunięcie kanału i wszystkich jego zbuforowanych artykułów. Artykuły z tego kanału zapisane w zakładkach także zostaną usunięte.';

  @override
  String deleteFeedConfirm(String name) {
    return 'Usunąć „$name”?';
  }

  @override
  String get deletePolicy => 'Usuń politykę';

  @override
  String get deletePolicyConfirm =>
      'Usunąć tę politykę? Tej operacji nie można cofnąć.';

  @override
  String deleteTopicConfirm(String topic) {
    return 'Usunąć „$topic”? Tej operacji nie można cofnąć.';
  }

  @override
  String get deleteWorkspace => 'Usuń obszar roboczy';

  @override
  String get deny => 'Odmów';

  @override
  String get detailsLabel => 'Szczegóły';

  @override
  String get descriptionLabel => 'Opis';

  @override
  String detectedBackend(String label) {
    return 'Wykryto: $label';
  }

  @override
  String get detectedRunners => 'Wykryte runnery';

  @override
  String get detectingInputDevices => 'Wykrywanie urządzeń wejściowych…';

  @override
  String detectionFailed(String error) {
    return 'Wykrywanie nie powiodło się: $error';
  }

  @override
  String get disabled => 'Wyłączone';

  @override
  String get discover => 'Odkrywaj';

  @override
  String get dismissed => 'Odrzucone';

  @override
  String get domainHint => 'np. api-performance';

  @override
  String get domainLabel => 'Domena';

  @override
  String get download => 'Pobierz';

  @override
  String get downloadingLabel => 'Pobieranie';

  @override
  String downloadingModel(int pct) {
    return 'Pobieranie modelu… $pct%';
  }

  @override
  String get draft => 'Szkic';

  @override
  String get draftLabel => 'Szkic';

  @override
  String get edit => 'Edytuj';

  @override
  String get edited => 'edytowano';

  @override
  String get editMessage => 'Edytuj wiadomość';

  @override
  String get revertToThere => 'Przywróć do tamtego miejsca';

  @override
  String get sendAsNewMessage => 'Wyślij jako nową wiadomość';

  @override
  String get editMessageChoiceBody =>
      'Przywrócenie ukrywa późniejsze wiadomości i cofa pliki agenta. Można to cofnąć. Wysłanie jako nowej wiadomości zostawia rozmowę bez zmian.';

  @override
  String get deleteMessage => 'Usuń wiadomość';

  @override
  String get deleteMessageConfirm =>
      'Usunąć tę wiadomość? Tej operacji nie można cofnąć.';

  @override
  String get messageDeleted => 'Wiadomość usunięta';

  @override
  String get searchInConversation => 'Szukaj w rozmowie';

  @override
  String get searchMessagesHint => 'Szukaj wiadomości…';

  @override
  String get noMessagesFound => 'Nie znaleziono wiadomości';

  @override
  String get editFact => 'Edytuj fakt';

  @override
  String get editPolicy => 'Edytuj politykę';

  @override
  String get editSuggestedCodeHint => 'Edytuj sugerowany kod…';

  @override
  String get editSuggestion => 'Edytuj sugestię';

  @override
  String get egArchitect => 'np. architekt';

  @override
  String get egControlCenter => 'np. control-center';

  @override
  String get egPlatform => 'np. Platform';

  @override
  String get egSamuelAlev => 'np. SamuelAlev';

  @override
  String get egTheVerge => 'np. The Verge';

  @override
  String embeddingInstallFailed(String error) {
    return 'Instalacja nie powiodła się: $error';
  }

  @override
  String get embeddingInstalled =>
      'Lokalny model osadzeń zainstalowany. Wyszukiwanie hybrydowe jest włączone.';

  @override
  String get embeddingModel => 'Model osadzeń (ONNX)';

  @override
  String get embeddingNotInstalled =>
      'Niezainstalowany. Wyszukiwanie wraca do trybu opartego tylko na słowach kluczowych do czasu włączenia.';

  @override
  String get embeddingRedownloadBody =>
      'Istniejące pliki modelu zostaną usunięte i pobrane ponownie. Wyszukiwanie semantyczne będzie niedostępne do zakończenia pobierania.';

  @override
  String get embeddingRemoveBody =>
      'Wyszukiwanie semantyczne zostanie wyłączone do czasu ponownej instalacji. Możesz zainstalować je ponownie w każdej chwili.';

  @override
  String get speakerDiarization => 'Diaryzacja mówców';

  @override
  String get diarizationModel => 'Model diaryzacji';

  @override
  String get diarizationInstalled =>
      'Zainstalowany — nazywa poszczególnych mówców w transkrypcjach spotkań';

  @override
  String get diarizationNotInstalled =>
      'Niezainstalowany — mówcy na spotkaniach nie będą rozróżniani';

  @override
  String diarizationInstallFailed(String error) {
    return 'Instalacja nie powiodła się: $error';
  }

  @override
  String get redownloadDiarizationModel => 'Pobierz ponownie model diaryzacji';

  @override
  String get diarizationRedownloadBody =>
      'Usuwa bieżące modele diaryzacji i pobiera je ponownie.';

  @override
  String get removeDiarizationModel => 'Usuń model diaryzacji';

  @override
  String get diarizationRemoveBody =>
      'Spowoduje to usunięcie modeli diaryzacji z urządzenia. Już utworzone transkrypcje spotkań pozostaną bez zmian.';

  @override
  String get enableNotifications => 'Włącz powiadomienia';

  @override
  String get enableSandboxing => 'Włącz sandboxowanie';

  @override
  String get enabled => 'Włączone';

  @override
  String errorWithDetail(String error) {
    return 'Błąd: $error';
  }

  @override
  String get expand => 'Rozwiń';

  @override
  String extractingModel(int pct) {
    return 'Rozpakowywanie modelu… $pct%';
  }

  @override
  String get fact => 'Fakt';

  @override
  String factCount(int count) {
    return '$count fakt';
  }

  @override
  String factCountPlural(int count) {
    return '$count faktów';
  }

  @override
  String get facts => 'Fakty';

  @override
  String factsPoliciesCount(int factCount, int policyCount) {
    return '$factCount faktów · $policyCount polityk';
  }

  @override
  String get failed => 'Niepowodzenie';

  @override
  String get failedToLoad => 'Nie udało się wczytać';

  @override
  String failedToLoadFeeds(String error) {
    return 'Nie udało się wczytać kanałów: $error';
  }

  @override
  String get failedToLoadGifs => 'Nie udało się wczytać GIF-ów';

  @override
  String failedToLoadLogs(String error) {
    return 'Nie udało się wczytać logów: $error';
  }

  @override
  String get failedToLoadRepos => 'Nie udało się wczytać repozytoriów';

  @override
  String get failedToLoadWorkspaces =>
      'Nie udało się wczytać obszarów roboczych';

  @override
  String failedToStartAiReview(String error) {
    return 'Nie udało się rozpocząć recenzji AI: $error';
  }

  @override
  String get failedToStartMicTest => 'Nie udało się rozpocząć testu mikrofonu.';

  @override
  String failedToSubmitReview(String error) {
    return 'Nie udało się przesłać recenzji: $error';
  }

  @override
  String failedToUpload(String name, String error) {
    return 'Nie udało się przesłać $name: $error';
  }

  @override
  String failedWithError(String error) {
    return 'Niepowodzenie: $error';
  }

  @override
  String get failure => 'Niepowodzenie';

  @override
  String get feedAlreadyExists => 'Kanał z tym adresem URL już istnieje.';

  @override
  String get feedUrlExample => 'np. https://example.com/feed.xml';

  @override
  String get feedUrlLabel => 'Adres URL kanału';

  @override
  String feedsCount(int count) {
    return 'Kanały ($count)';
  }

  @override
  String get filesChanged => 'Zmienione pliki';

  @override
  String filesCount(int count) {
    return '$count plik(ów)';
  }

  @override
  String get filesMentionSection => 'Pliki';

  @override
  String get filterFilesHint => 'Filtruj pliki…';

  @override
  String get filterLists => 'Filtruj listy';

  @override
  String get filterSkillsPlaceholder => 'Filtruj skille…';

  @override
  String get finish => 'Zakończ';

  @override
  String get fix => 'Napraw';

  @override
  String get forward => 'Dalej';

  @override
  String get general => 'Ogólne';

  @override
  String get githubLink => 'Link do GitHuba';

  @override
  String get claudeStatusFetchFailed =>
      'Nie udało się połączyć ze status.claude.com';

  @override
  String get claudeStatusOpenInBrowser => 'Otwórz status.claude.com';

  @override
  String get githubStatusFetchFailed =>
      'Nie udało się połączyć z githubstatus.com';

  @override
  String get githubDegradedTitle => 'GitHub zgłasza problemy';

  @override
  String githubDegradedStatusLine(String status) {
    return 'Status GitHuba: $status.';
  }

  @override
  String githubDegradedBody(String status) {
    return 'Status GitHuba: $status. Dane pull requestów mogą być nieaktualne lub niekompletne do czasu odzyskania sprawności.';
  }

  @override
  String get githubStatusOpenInBrowser => 'Otwórz githubstatus.com';

  @override
  String get githubStatusRefresh => 'Odśwież';

  @override
  String githubStatusUpdated(String time) {
    return 'Zaktualizowano $time';
  }

  @override
  String get kimiStatusFetchFailed =>
      'Nie udało się połączyć ze status.moonshot.cn';

  @override
  String get kimiStatusOpenInBrowser => 'Otwórz status.moonshot.cn';

  @override
  String get openaiStatusFetchFailed =>
      'Nie udało się połączyć ze status.openai.com';

  @override
  String get openaiStatusOpenInBrowser => 'Otwórz status.openai.com';

  @override
  String get serviceStatusMaintenance => 'Przerwa techniczna';

  @override
  String get serviceStatusMajorIssues => 'Poważne problemy';

  @override
  String get serviceStatusMinorIssues => 'Drobne problemy';

  @override
  String get serviceStatusOperational => 'Działa';

  @override
  String get serviceStatusOutage => 'Awaria';

  @override
  String serviceStatusOverflowCount(int count) {
    return '$count+';
  }

  @override
  String get serviceStatusTitle => 'Status usługi';

  @override
  String get serviceStatusUnknown => 'Nieznany';

  @override
  String lastChecked(String time) {
    return 'Sprawdzono $time';
  }

  @override
  String get lastCheckedRecently => 'Sprawdzono niedawno';

  @override
  String get giveYourWorkAHome => 'Znajdź dom dla swojej pracy.';

  @override
  String get goBack => 'Wstecz';

  @override
  String get goForward => 'Naprzód';

  @override
  String get googleFonts => 'Czcionki Google';

  @override
  String get high => 'Wysoki';

  @override
  String hoursAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count godziny temu',
      many: '$count godzin temu',
      few: '$count godziny temu',
      one: '$count godzinę temu',
    );
    return '$_temp0';
  }

  @override
  String get sidebarAgeNow => 'teraz';

  @override
  String sidebarAgeMinutes(int count) {
    return '$count min';
  }

  @override
  String sidebarAgeHours(int count) {
    return '$count godz.';
  }

  @override
  String sidebarAgeDays(int count) {
    return '$count d';
  }

  @override
  String sidebarAgeMonths(int count) {
    return '$count mies.';
  }

  @override
  String sidebarAgeYears(int count) {
    return '$count l.';
  }

  @override
  String get images => 'Obrazy';

  @override
  String get inactive => 'Nieaktywny';

  @override
  String get install => 'Zainstaluj';

  @override
  String installedVersion(String version) {
    return 'Zainstalowano $version';
  }

  @override
  String get invite => 'Zaproś';

  @override
  String get isolateAgentExecution => 'Odizoluj wykonywanie agentów.';

  @override
  String get justNow => 'Właśnie teraz';

  @override
  String get keepSandboxing => 'Zachowaj sandboxowanie';

  @override
  String get keybindingAddRepository => 'Dodaj repozytorium';

  @override
  String get keybindingCommandPalette => 'Paleta poleceń';

  @override
  String get keybindingFocusSearch => 'Przejdź do wyszukiwania';

  @override
  String get keybindingNewWorkspace => 'Nowy obszar roboczy';

  @override
  String get keybindingNextArticle => 'Następny artykuł';

  @override
  String get keybindingNextSpace => 'Następna przestrzeń';

  @override
  String get keybindingNextWorkspace => 'Następny obszar roboczy';

  @override
  String get keybindingOpenArticle => 'Otwórz artykuł';

  @override
  String get keybindingOpenPr => 'Otwórz PR';

  @override
  String get keybindingOpenSettings => 'Otwórz ustawienia';

  @override
  String get keybindingOpenWorkspace => 'Otwórz obszar roboczy';

  @override
  String get keybindingPreviousArticle => 'Poprzedni artykuł';

  @override
  String get keybindingPreviousSpace => 'Poprzednia przestrzeń';

  @override
  String get keybindingPreviousWorkspace => 'Poprzedni obszar roboczy';

  @override
  String get keybindingRefresh => 'Odśwież';

  @override
  String get keybindingSendMessage => 'Wyślij wiadomość';

  @override
  String get keybindingToggleBookmark => 'Przełącz zakładkę';

  @override
  String get keybindingToggleTheme => 'Przełącz motyw';

  @override
  String get keybindingToggleWorkspaceSwitcher =>
      'Przełącz przełącznik obszarów roboczych';

  @override
  String get keybindingWorkspace1 => 'Obszar roboczy 1';

  @override
  String get keybindingWorkspace2 => 'Obszar roboczy 2';

  @override
  String get keybindingWorkspace3 => 'Obszar roboczy 3';

  @override
  String get keybindingWorkspace4 => 'Obszar roboczy 4';

  @override
  String get keybindingWorkspace5 => 'Obszar roboczy 5';

  @override
  String get keybindingWorkspace6 => 'Obszar roboczy 6';

  @override
  String get keybindingWorkspace7 => 'Obszar roboczy 7';

  @override
  String get keybindingWorkspace8 => 'Obszar roboczy 8';

  @override
  String get keybindingWorkspace9 => 'Obszar roboczy 9';

  @override
  String get killRunning => 'Zabij uruchomione';

  @override
  String get languageSystem => 'Systemowy';

  @override
  String get leaveACommentEllipsis => 'Zostaw komentarz…';

  @override
  String get legendLabel => 'Legenda';

  @override
  String get lessLabel => 'Mniej';

  @override
  String get letsPluginTools => 'Czas podłączyć Twoje narzędzia.';

  @override
  String get level => 'Poziom';

  @override
  String get loadingModels => 'Wczytywanie modeli…';

  @override
  String get logLevel => 'Poziom logów';

  @override
  String get logs => 'Logi';

  @override
  String get low => 'Niski';

  @override
  String get maintenance => 'Przerwa techniczna';

  @override
  String get manageParticipants => 'Zarządzaj uczestnikami';

  @override
  String get manageWorkspaces => 'Zarządzaj obszarami roboczymi';

  @override
  String get reorderWorkspace => 'Zmień kolejność obszarów roboczych';

  @override
  String get matchOsAppearance =>
      'Dopasuj do wyglądu systemu operacyjnego lub wybierz stały tryb.';

  @override
  String get mcpNotAvailableOnServer =>
      'Sterowanie serwerem MCP nie jest dostępne na połączonym serwerze.';

  @override
  String get modelManagedOnServer =>
      'Ten model działa na hoście serwera i jest tam zarządzany.';

  @override
  String get mcpServer => 'Serwer MCP';

  @override
  String get medium => 'Średni';

  @override
  String get memoryDataHint =>
      'Fakty i polityki pojawią się tutaj w miarę pracy agentów.';

  @override
  String get merge => 'Scal';

  @override
  String get merged => 'Scalono';

  @override
  String get messagePlaceholder => 'Wiadomość… (@ dla wzmianek, / dla poleceń)';

  @override
  String get runSettingsDialogTitle => 'Model i wysiłek';

  @override
  String get runSettingsSearchHint => 'Szukaj modeli';

  @override
  String get runSettingsUseDefault => 'Użyj domyślnego dla obszaru roboczego';

  @override
  String get runSettingsNoDefault =>
      'Domyślny model obszaru roboczego nie jest ustawiony';

  @override
  String get runSettingsNoModels =>
      'Brak dostępnych modeli. Połącz dostawcę w Ustawieniach.';

  @override
  String get runSettingsEffort => 'Wysiłek';

  @override
  String runSettingsEffortSemantics(String model) {
    return 'Wysiłek dla $model';
  }

  @override
  String runSettingsModelRowSemantics(String model, String lane) {
    return '$model, $lane';
  }

  @override
  String get runSettingsChoose => 'Wybierz model';

  @override
  String get composerProviderSignInChip => 'Zaloguj się do dostawcy';

  @override
  String get composerProviderMissingChip => 'Brak dostępnego modelu';

  @override
  String get composerProviderNoticeOwner =>
      'Żaden model nie może jeszcze działać w tym obszarze roboczym. Zaloguj się do dostawcy modelu, aby rozmawiać z agentem.';

  @override
  String get composerProviderNoticeMember =>
      'Żaden model nie może jeszcze działać w tym obszarze roboczym. Poproś właściciela serwera, aby zalogował się do dostawcy modelu, abyś mógł rozmawiać z agentem.';

  @override
  String get composerProviderNoticeAction => 'Otwórz dostawców';

  @override
  String get composerProviderSendBlocked =>
      'Żaden model nie może działać w tym obszarze roboczym';

  @override
  String get composerModelsUnknownNotice =>
      'Nie udało się odczytać listy modeli, które ten obszar roboczy może uruchomić. Nadal możesz wysłać wiadomość.';

  @override
  String get composerProviderCheckAgain => 'Sprawdź ponownie';

  @override
  String get runSettingsModelsUnreadable =>
      'Dostawców modeli nie udało się odczytać w tej chwili, więc nie można wyświetlić żadnego modelu. Spróbuj ponownie.';

  @override
  String runSettingsLanesUnread(String lanes) {
    return 'Nie udało się odczytać modeli dla $lanes.';
  }

  @override
  String runSettingsChipSemantics(String model) {
    return 'Model: $model. Zmień model i wysiłek';
  }

  @override
  String runSettingsChipSemanticsEffort(String model, String effort) {
    return 'Model: $model, wysiłek: $effort. Zmień model i wysiłek';
  }

  @override
  String runSettingsDefaultTooltip(String label) {
    return '$label (domyślny dla obszaru roboczego)';
  }

  @override
  String get refusalConversationArchived =>
      'Ta rozmowa jest zarchiwizowana. Przywróć ją, aby ponownie uruchomić jej agenta.';

  @override
  String get refusalSpaceArchived =>
      'Ta przestrzeń jest zarchiwizowana. Przywróć ją, aby ponownie uruchomić jej agentów.';

  @override
  String get runSettingsBecameWorkspaceDefault =>
      'Ten model jest teraz domyślnym modelem obszaru roboczego. Zmień go w Ustawienia → Obszar roboczy → Modele.';

  @override
  String get childStateHeld => 'Wstrzymane';

  @override
  String get childStateWaiting => 'Oczekuje';

  @override
  String get runSettingsMissing => 'Najpierw wybierz model dla tej rozmowy';

  @override
  String get refusalAgentDepthExceeded =>
      'Rozmowa podrzędna na tym poziomie nie może uruchomić kolejnej.';

  @override
  String get refusalAgentRosterFull =>
      'Ta rozmowa ma już tyle rozmów podrzędnych, ile może mieć. Najpierw zamknij jedną.';

  @override
  String get refusalAgentMessageTooLong =>
      'Ta wiadomość jest za długa, by wysłać ją do agenta.';

  @override
  String get refusalAgentRateLimited =>
      'Za dużo wiadomości do tego agenta naraz. Poczekaj chwilę i spróbuj ponownie.';

  @override
  String get refusalAgentReplyCycle =>
      'Te agenty już czekają na siebie nawzajem.';

  @override
  String get refusalAgentBadReply =>
      'Ta odpowiedź nie pasuje do żadnego otwartego pytania.';

  @override
  String get refusalAgentQuestionAnswered => 'To pytanie ma już odpowiedź.';

  @override
  String get refusalAgentTitleTaken =>
      'Inna rozmowa podrzędna tutaj ma już ten tytuł.';

  @override
  String get refusalAgentTitleInvalid =>
      'Tytuł rozmowy podrzędnej musi mieć od 1 do 80 znaków i nie może brzmieć parent, all ani you.';

  @override
  String get refusalAgentUnknownTitle =>
      'Żadna rozmowa podrzędna tutaj nie ma takiego tytułu.';

  @override
  String get refusalAgentChildClosed =>
      'Ta rozmowa podrzędna jest zamknięta i nie przyjmuje kolejnych wiadomości.';

  @override
  String get refusalConversationNotChild =>
      'Tylko rozmowę podrzędną można w ten sposób zatrzymać lub zamknąć.';

  @override
  String get refusalConversationChildMode =>
      'Trybu rozmowy podrzędnej nie można zmienić.';

  @override
  String get refusalConversationChildTarget =>
      'Rozmowy podrzędnej nie można tu użyć. Wybierz rozmowę, do której należy.';

  @override
  String get refusalConversationChildArchive =>
      'Rozmowa podrzędna jest archiwizowana razem z rozmową, do której należy. Zamknij ją zamiast tego.';

  @override
  String get refusalPlanAlreadyDecided =>
      'Ten plan został już zatwierdzony, odrzucony lub zastąpiony.';

  @override
  String get refusalPipelineRunNotYours =>
      'Tylko osoba, w imieniu której działa to uruchomienie, może je zmienić.';

  @override
  String refusalPipelineCapInvalid(String ceiling) {
    return 'Nowy limit musi być wyższy niż obecny limit i wydane środki, i wynosić co najwyżej $ceiling.';
  }

  @override
  String get refusalPipelineCapChanged =>
      'Ktoś najpierw podniósł limit. Sprawdź nowy limit i spróbuj ponownie.';

  @override
  String get refusalWorkspaceSettingReserved =>
      'Serwer zachowuje to ustawienie; tutaj nie można go zmienić.';

  @override
  String get refusalAgentTurnCeiling =>
      'Ta rozmowa i jej rozmowy podrzędne wysłały tyle wiadomości, ile pozwala jedna tura. Spróbuj ponownie, gdy rozpocznie się następna tura rozmowy głównej.';

  @override
  String get refusalAgentBusBusy =>
      'Ta rozmowa i jej rozmowy podrzędne są zajęte. Spróbuj ponownie za chwilę.';

  @override
  String get refusalRunSettingsUnavailable =>
      'Ten obszar roboczy nie może już uruchomić tego modelu. Wybierz inny model i spróbuj ponownie.';

  @override
  String get refusalRunSettingsDefaultUnavailable =>
      'Domyślny model obszaru roboczego nie może działać na tym serwerze. Wybierz model dla tej rozmowy albo zmień domyślny w Ustawienia → Obszar roboczy → Modele.';

  @override
  String get refusalModelOverrideInvalid =>
      'Ten model nie jest znany temu serwerowi. Wybierz model z listy.';

  @override
  String get refusalWorkspaceBudgetInvalid =>
      'Ten budżet jest nieprawidłowy. Sprawdź miesięczny limit i próg ostrzeżenia.';

  @override
  String get refusalGoalCheckerUnavailable =>
      'Ten obszar roboczy nie może uruchomić tego modelu kontrolera. Wybierz innego kontrolera.';

  @override
  String get refusalConversationChildFork =>
      'Rozmowy podrzędnej nie można rozgałęzić. Zamiast tego rozgałęź rozmowę główną.';

  @override
  String get refusalApprovalAuthorityRequired =>
      'Na tę prośbę może odpowiedzieć tylko osoba, dla której działa ten agent, lub administrator obszaru roboczego.';

  @override
  String get refusalPersonAnswersEveryTime =>
      'Ten rodzaj działania zawsze pyta. Reguła nie może go zezwolić.';

  @override
  String raiseCapAtMaximum(String cap) {
    return '$cap to najwyższy limit, jaki może mieć uruchomienie.';
  }

  @override
  String get refusalTicketAlreadyStarted =>
      'To zgłoszenie zostało już rozpoczęte z AI.';

  @override
  String get refusalTicketClosed =>
      'Zamkniętego zgłoszenia nie można rozpocząć z AI.';

  @override
  String get refusalTicketSpaceMissing =>
      'To zgłoszenie nie ma przestrzeni, w której można rozpocząć rozmowę.';

  @override
  String get navConversations => 'Przestrzenie';

  @override
  String get microphonePermissionDenied =>
      'Odmówiono uprawnienia do mikrofonu.';

  @override
  String minutesAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minuty temu',
      many: '$count minut temu',
      few: '$count minuty temu',
      one: '$count minutę temu',
    );
    return '$_temp0';
  }

  @override
  String get modelLabel => 'Model';

  @override
  String get modified => 'Zmodyfikowano';

  @override
  String monthsAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count miesiąca temu',
      many: '$count miesięcy temu',
      few: '$count miesiące temu',
      one: '$count miesiąc temu',
    );
    return '$_temp0';
  }

  @override
  String get moreLabel => 'Więcej';

  @override
  String get mozillaUserAgent => 'Mozilla/5.0 …';

  @override
  String get name => 'Nazwa';

  @override
  String get nameAndUrlRequired => 'Nazwa i adres URL są wymagane';

  @override
  String get nameLabel => 'Nazwa';

  @override
  String nativeSandboxAvailable(String platform) {
    return 'Natywny sandbox jest dostępny na $platform.';
  }

  @override
  String get nativeSandboxNeedsInstall =>
      'Wymagana instalacja natywnego sandboxa';

  @override
  String get navObservability => 'Obserwowalność';

  @override
  String get navSettings => 'Ustawienia';

  @override
  String get exitSettings => 'Wyjdź z ustawień';

  @override
  String networkBlockCount(int count) {
    return '$count blokad sieci';
  }

  @override
  String get neutral => 'Neutralny';

  @override
  String get newCommitsPushed =>
      'Wypchnięto nowe commity — kliknij, aby ponownie wczytać diffa';

  @override
  String get newsfeed => 'Newsfeed';

  @override
  String get newsfeedLabel => 'Newsfeed';

  @override
  String get newsfeedSettingsDescription =>
      'Zarządzaj subskrybowanymi kanałami i preferencjami czytnika.';

  @override
  String get newsfeedSettingsTitle => 'Ustawienia newsfeeda';

  @override
  String get nextMatch => 'Następne dopasowanie (↵)';

  @override
  String get noActiveWorkspace =>
      'Nie wybrano aktywnego obszaru roboczego ani repozytorium.';

  @override
  String get noActiveWorkspaceCreate => 'Brak aktywnego obszaru roboczego';

  @override
  String get noActiveWorkspaceGithub =>
      'Brak aktywnego obszaru roboczego z repozytorium GitHub.';

  @override
  String get noArticlesYet => 'Brak artykułów';

  @override
  String get noArticlesYetBody =>
      'Artykuły z Twoich kanałów pojawią się tutaj.';

  @override
  String get noExecutionLogsYet => 'Brak logów wykonania';

  @override
  String get noFacts => 'Brak faktów';

  @override
  String get noFeedsYet => 'Brak kanałów';

  @override
  String get noFileAnchor =>
      'Brak zakotwiczenia pliku — nie można opublikować komentarza w wierszu.';

  @override
  String get noFileChangesInScope => 'Brak zmian plików w tym zakresie';

  @override
  String get noGifsFound => 'Nie znaleziono GIF-ów';

  @override
  String get noInputDevicesDetected =>
      'Nie wykryto urządzeń wejściowych — używane jest domyślne systemowe.';

  @override
  String get noMatchingFiles => 'Brak pasujących plików';

  @override
  String get noMatchingGoogleFonts => 'Brak pasujących czcionek Google Fonts.';

  @override
  String get noMemoryData => 'Brak danych pamięci';

  @override
  String get noMessagesYet => 'Brak wiadomości';

  @override
  String get noOpenPullRequests => 'Brak otwartych pull requestów';

  @override
  String get noPolicies => 'Brak polityk';

  @override
  String get noReposInWorkspaceYet =>
      'W tym obszarze roboczym nie ma jeszcze repozytoriów';

  @override
  String get noRunnersDetected =>
      'Nie wykryto jeszcze runnerów. Odśwież, aby przeskanować ponownie.';

  @override
  String get noSavedArticles => 'Brak zapisanych artykułów';

  @override
  String get noSavedArticlesBody =>
      'Artykuły, które zapiszesz, pojawią się tutaj.';

  @override
  String get noSystemFonts => 'Nie wykryto czcionek systemowych.';

  @override
  String get noWorkingMemory => 'Brak notatek pamięci roboczej.';

  @override
  String get notAvailable => 'Niedostępne';

  @override
  String get notConfiguredLabel => 'Nieskonfigurowane.';

  @override
  String get notFoundLabel => 'Nie znaleziono';

  @override
  String get notes => 'Notatki';

  @override
  String get notificationAgentFinished => 'Agent ukończył pracę';

  @override
  String get notificationPrMentioned => 'Wzmianka w pull requeście';

  @override
  String get notificationNewMessages => 'Nowe wiadomości';

  @override
  String get notificationPrMerged => 'Scalono PR';

  @override
  String get notificationPrPublished => 'Opublikowano PR';

  @override
  String get notificationReviewRequested => 'Prośba o recenzję';

  @override
  String get notifications => 'Powiadomienia';

  @override
  String get notifyAgentRunCompleted =>
      'Powiadom, gdy agent zakończy uruchomienie.';

  @override
  String get notifyPrMentioned =>
      'Powiadom, gdy zostaniesz wspomniany w pull requeście.';

  @override
  String get notifyNewMessages =>
      'Powiadom, gdy zostaniesz wspomniany w przestrzeni.';

  @override
  String get notifyPrMerged => 'Powiadom, gdy pull request zostanie scalony.';

  @override
  String get notifyPrPublished =>
      'Powiadom, gdy agent opublikuje pull request.';

  @override
  String get notifyReviewRequested =>
      'Powiadom, gdy Twoja recenzja będzie potrzebna w pull requeście.';

  @override
  String get notificationReviewStale => 'Nieaktualna recenzja';

  @override
  String get notifyReviewStale =>
      'Gdy nowe commity trafią do pull requesta, który już zrecenzowałeś';

  @override
  String get notificationPrMergeReadiness => 'Gotowy do scalenia';

  @override
  String get notifyPrMergeReadiness =>
      'Powiadom, gdy utworzony przez Ciebie pull request stanie się możliwy do scalenia albo przestanie.';

  @override
  String get notificationPrReviewDecision => 'Decyzje recenzji';

  @override
  String get notifyPrReviewDecision =>
      'Powiadom, gdy recenzent zatwierdzi, zażąda zmian albo gdy jego zatwierdzenie zostanie odrzucone.';

  @override
  String get notificationPrChecksStatus => 'Sprawdzenia';

  @override
  String get notifyPrChecksStatus =>
      'Powiadom, gdy CI zawiedzie w Twoim pull requeście i gdy znów zadziała.';

  @override
  String get notificationPrThreadActivity => 'Wątki recenzji';

  @override
  String get notifyPrThreadActivity =>
      'Powiadom, gdy ktoś odpowie w wątku, w którym uczestniczysz, albo go rozwiąże.';

  @override
  String get notificationPrReminder => 'Przypomnienia o pull requestach';

  @override
  String get notifyPrReminder =>
      'Powiadom, gdy przypomnienie ustawione na pull requeście nadejdzie.';

  @override
  String notificationPrReminderDue(String repo, int number) {
    return 'Przypomnienie: $repo#$number';
  }

  @override
  String get notificationPrReadyToMerge => 'Gotowy do scalenia';

  @override
  String notificationPrReadyToMergeBody(String prTitle) {
    return '$prTitle ma wszystko, czego potrzebuje.';
  }

  @override
  String get notificationPrMergeBlocked => 'Scalanie już niemożliwe';

  @override
  String notificationPrMergeBlockedBodyConflicts(String prTitle) {
    return '$prTitle jest w konflikcie z gałęzią bazową.';
  }

  @override
  String notificationPrMergeBlockedBodyBehind(String prTitle) {
    return '$prTitle jest w tyle za gałęzią bazową.';
  }

  @override
  String notificationPrMergeBlockedBodyReviews(String prTitle) {
    return '$prTitle czeka na wymaganą recenzję.';
  }

  @override
  String notificationPrMergeBlockedBodyChanges(String prTitle) {
    return 'Recenzent zażądał zmian w $prTitle.';
  }

  @override
  String notificationPrMergeBlockedBodyChecks(String prTitle) {
    return 'Sprawdzenia nie przechodzą na $prTitle.';
  }

  @override
  String notificationPrMergeBlockedBodyOther(String prTitle) {
    return '$prTitle nie może już zostać scalony.';
  }

  @override
  String get notificationPrApproved => 'Pull request zatwierdzony';

  @override
  String notificationPrApprovedBodyBy(String login, String prTitle) {
    return '$login zatwierdził $prTitle';
  }

  @override
  String notificationPrApprovedBody(String prTitle) {
    return '$prTitle został zatwierdzony';
  }

  @override
  String notificationPrReviewersRemaining(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Czeka jeszcze odpowiedź $count recenzenta',
      many: 'Czeka jeszcze odpowiedź $count recenzentów',
      few: 'Czekają jeszcze odpowiedzi $count recenzentów',
      one: 'Czeka jeszcze odpowiedź 1 recenzenta',
      zero: 'Nie czeka już żaden recenzent',
    );
    return '$_temp0';
  }

  @override
  String get notificationPrChangesRequested => 'Zażądano zmian';

  @override
  String notificationPrChangesRequestedBodyBy(String login, String prTitle) {
    return '$login zażądał zmian w $prTitle';
  }

  @override
  String notificationPrChangesRequestedBody(String prTitle) {
    return 'Zażądano zmian w $prTitle';
  }

  @override
  String get notificationPrReviewDismissed => 'Zatwierdzenie odrzucone';

  @override
  String notificationPrReviewDismissedBody(String prTitle) {
    return '$prTitle wymaga ponownej recenzji.';
  }

  @override
  String get notificationPrChecksFailed => 'Sprawdzenia nieudane';

  @override
  String notificationPrChecksFailedBody(String checkName, String prTitle) {
    return '$checkName nie powiódł się na $prTitle';
  }

  @override
  String notificationPrChecksFailedBodyUnnamed(String prTitle) {
    return 'Sprawdzenia nie przechodzą na $prTitle';
  }

  @override
  String get notificationPrChecksRecovered => 'Sprawdzenia przechodzą';

  @override
  String notificationPrChecksRecoveredBody(String prTitle) {
    return '$prTitle jest znów zielony.';
  }

  @override
  String notificationPrMentionedInCommentBody(String login, String location) {
    return '$login wspomniał o Tobie w $location';
  }

  @override
  String get notificationPrThreadReplied => 'Nowa odpowiedź';

  @override
  String notificationPrThreadRepliedBody(String login, String location) {
    return '$login odpowiedział w $location';
  }

  @override
  String get notificationPrThreadResolved => 'Wątek rozwiązany';

  @override
  String notificationPrThreadResolvedBody(String location) {
    return 'Twój wątek w $location został rozwiązany.';
  }

  @override
  String notificationPrThreadResolvedBodyInPr(
    String location,
    String pullRequest,
  ) {
    return 'Twój wątek w $location w pull requeście $pullRequest został rozwiązany.';
  }

  @override
  String get notificationGroupAgents => 'Agenci';

  @override
  String get notificationGroupPullRequests => 'Pull requesty';

  @override
  String get notificationGroupMessages => 'Wiadomości';

  @override
  String get notificationGroupTickets => 'Zgłoszenia';

  @override
  String get notificationGroupCalendar => 'Kalendarz';

  @override
  String get notificationGroupMachines => 'Maszyny';

  @override
  String get notificationSectionSound => 'Dźwięk';

  @override
  String get notificationSectionSchedule => 'Harmonogram';

  @override
  String get notificationSectionEvents => 'Zdarzenia';

  @override
  String get notificationsMutedRepos => 'Wyciszone repozytoria';

  @override
  String notificationsMutedReposCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Wyciszono $count repozytorium',
      many: 'Wyciszono $count repozytoriów',
      few: 'Wyciszono $count repozytoria',
      one: 'Wyciszono 1 repozytorium',
      zero: 'Brak wyciszonych repozytoriów',
    );
    return '$_temp0';
  }

  @override
  String get notificationsMuteRepo => 'Wycisz to repozytorium';

  @override
  String get onboardingLinuxDescription =>
      'Control Center może używać kontenerów Linuksa do odizolowania wykonywania agentów.';

  @override
  String get onboardingMacosDescription =>
      'Control Center używa natywnego sandboxa w systemie macOS do odizolowania wykonywania agentów.';

  @override
  String get onboardingUnsupportedDescription =>
      'Sandbox jest niedostępny na tej platformie. Wykonywanie agentów będzie bez izolacji.';

  @override
  String get openArticlesInApp => 'Otwieraj artykuły w aplikacji';

  @override
  String get openInBrowser => 'Otwórz w przeglądarce';

  @override
  String get openedInYourBrowser => 'Otwarto w przeglądarce.';

  @override
  String get openLabel => 'Otwórz';

  @override
  String get openOnGithub => 'Otwórz na GitHubie';

  @override
  String get openStatus => 'Otwarte';

  @override
  String get otherLabel => 'Inne';

  @override
  String get ownerOrganization => 'Właściciel / Organizacja';

  @override
  String get p0 => 'P0';

  @override
  String get p1 => 'P1';

  @override
  String get p2 => 'P2';

  @override
  String get p3 => 'P3';

  @override
  String get passed => 'Zaliczone';

  @override
  String get pasteValueHere => 'Wklej wartość tutaj';

  @override
  String get policies => 'Polityki';

  @override
  String get policiesHint =>
      'Polityki pojawią się tutaj, gdy agenty awansują fakty.';

  @override
  String get policy => 'Polityka';

  @override
  String get popular => 'Popularne';

  @override
  String get port => 'Port';

  @override
  String get postingEllipsis => 'Publikowanie…';

  @override
  String get prCommits => 'Commity';

  @override
  String get prMergedBody => 'Pull request został scalony';

  @override
  String get prMoreActions => 'Więcej akcji';

  @override
  String get prMenuOpenIn => 'Otwórz w';

  @override
  String get prMenuCopyPrompt => 'Jako prompt';

  @override
  String get prMenuCopyNumber => 'Numer pull requesta';

  @override
  String get prMenuCopyAppLink => 'Link do aplikacji';

  @override
  String get prMenuCopyTitleLink => 'Tytuł jako link Markdown';

  @override
  String get prMenuCopyBranch => 'Nazwa gałęzi';

  @override
  String get prMenuCopyCheckout => 'Polecenie checkout';

  @override
  String prMenuCopyForgeUrl(String forge) {
    return 'URL $forge';
  }

  @override
  String get prMenuRemindMe => 'Przypomnij mi';

  @override
  String prReminderFieldHint(String clock, String days, String weeks) {
    return 'Spróbuj: $clock, $days, $weeks…';
  }

  @override
  String get prReminderInAnHour => 'Za godzinę';

  @override
  String get prReminderInThreeHours => 'Za 3 godziny';

  @override
  String get prReminderTomorrow => 'Jutro';

  @override
  String get prReminderNextWeek => 'Za tydzień';

  @override
  String get prReminderNextMonth => 'Za miesiąc';

  @override
  String prReminderAt(String time) {
    return 'Przypomnij mi $time';
  }

  @override
  String prReminderUnparsed(String clock, String days) {
    return 'Wpisz czas, np. $clock lub $days';
  }

  @override
  String get prReminderExampleClock => '16:00';

  @override
  String get prReminderExampleDays => '2 dni';

  @override
  String get prReminderExampleWeeks => 'za 5 tygodni';

  @override
  String get prReminderInputRelativeMarkers => 'za';

  @override
  String get prReminderInputMinutes => 'm|min|minuta|minuty|minut|minutę';

  @override
  String get prReminderInputHours => 'h|godz|godzina|godziny|godzin|godzinę';

  @override
  String get prReminderInputDays => 'd|dzień|dzien|dnia|dni|dn';

  @override
  String get prReminderInputWeeks =>
      'tyg|tydz|tydzień|tydzien|tygodnia|tygodnie|tygodni';

  @override
  String get prReminderInputMonths =>
      'mies|miesiąc|miesiac|miesiąca|miesiące|miesiace|miesięcy|miesiecy';

  @override
  String get prReminderInputOne => 'jeden|jedna|jedną|jednego|jednej|jednym';

  @override
  String get prReminderInputToday => 'dzisiaj|dziś|dzis';

  @override
  String get prReminderInputTomorrow => 'jutro|jutr';

  @override
  String get prReminderInputNextWeek =>
      'przyszły tydzień|przyszly tydzien|w przyszłym tygodniu|w przyszlym tygodniu|przyszły tydz';

  @override
  String get prReminderInputWeekdayLeadIns =>
      'w|we|następny|nastepny|następnego|przyszły|przyszly|przyszła|przyszla';

  @override
  String get prReminderInputAt => 'o|o godz|o godzinie';

  @override
  String get prReminderInputClockMarkers => '-';

  @override
  String get prReminderInputNoon => 'południe|poludnie|w południe|w poludnie';

  @override
  String get prReminderInputMidnight => 'północ|polnoc|północy|polnocy';

  @override
  String get prReminderInputMorning => 'rano|rankiem|poranek|z rana';

  @override
  String get prReminderInputAfternoon =>
      'po południu|po poludniu|popołudniu|popoludniu|popołudnie|popoludnie';

  @override
  String get prReminderInputEvening =>
      'wieczorem|wieczór|wieczor|wieczorze|dziś wieczorem|dzis wieczorem|dzisiaj wieczorem';

  @override
  String prReminderSetFor(String time) {
    return 'Przypomnienie ustawione na $time';
  }

  @override
  String get prReminderCancel => 'Anuluj przypomnienie';

  @override
  String get prReminderCancelled => 'Anulowano przypomnienie';

  @override
  String prReminderFailed(String error) {
    return 'Nie udało się zapisać przypomnienia: $error';
  }

  @override
  String get prTitle => 'Tytuł PR';

  @override
  String get reviewCommentHint =>
      'Po prostu kliknij zatwierdź, a jeśli czujesz się odważnie, dodaj komentarz lub reakcję…';

  @override
  String get nothingToPreview => 'Nie ma czego podglądać';

  @override
  String get previousMatch => 'Poprzednie dopasowanie (⇧↵)';

  @override
  String get priorityReviewsDescription =>
      'Priorytetowe recenzje i przegląd repozytoriów.';

  @override
  String get prsCreated => 'Utworzone PR';

  @override
  String get prsMerged => 'Scalone PR';

  @override
  String get publishToGithub => 'Opublikuj na GitHubie';

  @override
  String get published => 'Opublikowano';

  @override
  String get pullRequestApproved => 'Pull request zatwierdzony';

  @override
  String get pullRequests => 'Pull requesty';

  @override
  String get questionLabel => 'Pytanie';

  @override
  String get queued => 'W kolejce';

  @override
  String get react => 'Zareaguj';

  @override
  String get readerPreferences => 'Preferencje czytnika';

  @override
  String get reasoningEffort => 'Wysiłek rozumowania';

  @override
  String get recommendLabel => 'Polecane';

  @override
  String recordingFromDevice(String device) {
    return 'Nagrywanie z $device.';
  }

  @override
  String get redownload => 'Pobierz ponownie';

  @override
  String get redownloadEmbeddingModel => 'Pobrać ponownie model osadzeń?';

  @override
  String get redownloadVoiceModel => 'Pobrać ponownie model głosowy?';

  @override
  String get refinePlan => 'Dopracuj plan';

  @override
  String get refresh => 'Odśwież';

  @override
  String get refreshAll => 'Odśwież wszystko';

  @override
  String get refreshAllFeeds => 'Odśwież wszystkie kanały';

  @override
  String get reject => 'Odrzuć';

  @override
  String get rejected => 'Odrzucono';

  @override
  String get reload => 'Przeładuj';

  @override
  String get remove => 'Usuń';

  @override
  String get removeBookmark => 'Usuń zakładkę';

  @override
  String get removeEmbeddingModel => 'Usunąć model osadzeń?';

  @override
  String get removeLogo => 'Usuń logo';

  @override
  String get removeRepoFromWorkspace =>
      'Usunąć repozytorium z obszaru roboczego?';

  @override
  String get removeVoiceModel => 'Usunąć model głosowy?';

  @override
  String get removed => 'Usunięto';

  @override
  String get renamed => 'Zmieniono nazwę';

  @override
  String get reopen => 'Otwórz ponownie';

  @override
  String get resolve => 'Rozwiąż';

  @override
  String get replyEllipsis => 'Odpowiedz…';

  @override
  String repoRemovedFromWorkspace(String name) {
    return '$name zostanie usunięty z tego obszaru roboczego. Lokalne pliki na dysku nie zostaną dotknięte.';
  }

  @override
  String get repoNoAccessBadge => 'Brak dostępu';

  @override
  String reposCount(int count) {
    return 'Repozytoria ($count)';
  }

  @override
  String get reposDescription =>
      'Lokalne checkouty, na których pracuje ten obszar roboczy.';

  @override
  String get repositories => 'Repozytoria';

  @override
  String repositoriesAddFailed(int count, String error) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count repozytorium',
      many: '$count repozytoriów',
      few: '$count repozytoria',
      one: '$count repozytorium',
    );
    return 'Nie udało się dodać $_temp0: $error';
  }

  @override
  String repositoriesAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Dodano $count repozytorium',
      many: 'Dodano $count repozytoriów',
      few: 'Dodano $count repozytoria',
      one: 'Dodano repozytorium',
    );
    return '$_temp0';
  }

  @override
  String get repositoriesSettings => 'Ustawienia repozytoriów';

  @override
  String get repositoryName => 'Nazwa repozytorium';

  @override
  String get requestChanges => 'Zażądaj zmian';

  @override
  String get requested => 'Zażądano';

  @override
  String get requestedChanges => 'Zażądane zmiany';

  @override
  String get requirements => 'Wymagania';

  @override
  String get reset => 'Resetuj';

  @override
  String get resolved => 'Rozwiązane';

  @override
  String get enclosedTerminalTitle => 'Zamknięty terminal';

  @override
  String get enclosedTerminalStart => 'Otwórz powłokę';

  @override
  String get enclosedTerminalStartHint =>
      'Ta powłoka działa w jednorazowej maszynie wirtualnej tej rozmowy. Uruchamia się, gdy ją otworzysz, a nie gdy startuje aplikacja.';

  @override
  String get terminalStreamReconnecting =>
      'strumień przerwany — ponowne łączenie…';

  @override
  String get terminalStreamError => 'błąd strumienia:';

  @override
  String get terminalShellExited => 'powłoka zakończyła działanie';

  @override
  String get restartShell => 'Uruchom powłokę ponownie';

  @override
  String get retry => 'Ponów';

  @override
  String get review => 'Recenzja';

  @override
  String get reviewedByMe => 'Zrecenzowane przeze mnie';

  @override
  String get reviewers => 'Recenzenci';

  @override
  String get roleLabel => 'Rola';

  @override
  String get ruleHint => 'Reguła polityki (obsługa markdown)';

  @override
  String get ruleLabel => 'Reguła';

  @override
  String get running => 'Działa';

  @override
  String get runningLabel => 'uruchomione';

  @override
  String get runs => 'Uruchomienia';

  @override
  String get sandboxBackendNativeLabel => 'Natywny sandbox';

  @override
  String get sandboxBackendMicrovmLabel => 'Zamknięta VM';

  @override
  String get sandboxBackendNoneLabel => 'Bez izolacji';

  @override
  String get sandboxLinuxInstall =>
      'Natywna piaskownica na Linux/WSL2 korzysta z bubblewrap. Instalacja:\\n\\n  sudo apt-get install bubblewrap socat ripgrep   # Debian/Ubuntu\\n  sudo dnf install bubblewrap socat ripgrep       # Fedora/RHEL\\n  sudo pacman -S bubblewrap socat ripgrep         # Arch';

  @override
  String get sandboxMacosBuiltIn =>
      'Natywna piaskownica jest wbudowana w macOS — korzysta z Apple Seatbelt (`sandbox-exec`). Instalacja nie jest wymagana.';

  @override
  String get sandboxUnsupported =>
      'Natywna piaskownica nie jest jeszcze obsługiwana na tej platformie. Używane jest „Bez izolacji”.';

  @override
  String get sandboxingDisabledDescription =>
      'Agenty działają bezpośrednio na hoście z pełnym środowiskiem — niezalecane.';

  @override
  String sandboxingEnabledDescription(String backend) {
    return 'Wszystkie wywołania agenta przechodzą przez $backend.';
  }

  @override
  String get save => 'Zapisz';

  @override
  String get saveChanges => 'Zapisz zmiany';

  @override
  String get adapterArguments => 'Dodatkowe argumenty';

  @override
  String get adapterArgumentsHint => 'Dodatkowe flagi CLI (np. --yolo)';

  @override
  String get addVariable => 'Dodaj zmienną';

  @override
  String get environmentVariables => 'Zmienne środowiskowe';

  @override
  String get environmentVariablesDescription =>
      'Niestandardowe zmienne środowiskowe przekazywane do tego adaptera (np. klucze API). Przechowywane w pęku kluczy.';

  @override
  String get variableKey => 'Klucz';

  @override
  String get variableValue => 'Wartość';

  @override
  String get savingEllipsis => 'Zapisywanie…';

  @override
  String get scopeDiffToCommits =>
      'Ogranicz diff do commitów — Shift+klik dla zakresu';

  @override
  String get noPrsMatchSearch => 'Brak pasujących pull requestów';

  @override
  String get searchFactsHint => 'Szukaj faktów...';

  @override
  String get searchFonts => 'Szukaj czcionek…';

  @override
  String get searchGifs => 'Szukaj GIF-ów';

  @override
  String get searchGifsHint => 'Szukaj w KLIPY';

  @override
  String get searchInDiffHint => 'Szukaj w diffie…';

  @override
  String get searchPlaceholder => 'Szukaj…';

  @override
  String get searching => 'Wyszukiwanie…';

  @override
  String secondsAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sekund temu',
      many: '$count sekund temu',
      few: '$count sekundy temu',
      one: '$count sekundę temu',
    );
    return '$_temp0';
  }

  @override
  String get selectConversation => 'Wybierz rozmowę';

  @override
  String get selectLabel => 'Wybierz';

  @override
  String get semanticSearch => 'Wyszukiwanie semantyczne';

  @override
  String get send => 'Wyślij';

  @override
  String get sendFirstMessage => 'Wyślij pierwszą wiadomość';

  @override
  String get sendMessage => 'Wyślij wiadomość';

  @override
  String setGithubLinkDescription(String name) {
    return 'Ustaw właściciela i nazwę repozytorium GitHub dla $name. Służy do rozpoznawania odwołań do PR i zgłoszeń takich jak #123 w treści markdown.';
  }

  @override
  String get setLabel => 'Ustaw';

  @override
  String get settingsLabel => 'Ustawienia';

  @override
  String get settingsLanguage => 'Język';

  @override
  String get settingsLanguageDescription => 'Wybierz język aplikacji.';

  @override
  String get showNativeNotifications =>
      'Pokazuj powiadomienia systemowe dla zdarzeń.';

  @override
  String get signedIn => 'Zalogowano.';

  @override
  String signedInAs(String username) {
    return 'Zalogowano jako $username.';
  }

  @override
  String get skillNameRequired => 'Nazwa skillu jest wymagana.';

  @override
  String skillSaved(String name) {
    return 'Zapisano skill „$name”.';
  }

  @override
  String get skillsSourcesTab => 'Źródła';

  @override
  String get skillsGroupWorkspace => 'Obszar roboczy';

  @override
  String get skillsGroupRepositories => 'Repozytoria';

  @override
  String skillsRepoSkillReadOnly(String repo) {
    return 'Ta umiejętność pochodzi z $repo, więc zmienia się tam. Każde uruchomienie w tym obszarze roboczym może z niej korzystać.';
  }

  @override
  String get skillSourcesDisclaimer =>
      'Skille instalujesz z dodanych repozytoriów GitHub. Metadane repozytorium są niezaufane — prawdziwym sygnałem bezpieczeństwa jest skan antywirusowy.';

  @override
  String get skillSourcesEmpty => 'Brak repozytoriów skilli';

  @override
  String get skillSourcesEmptyHint =>
      'Dodaj repozytorium GitHub, aby przeglądać jego skille.';

  @override
  String get skillSourceAdd => 'Dodaj repozytorium';

  @override
  String get skillSourceAddTitle => 'Dodaj repozytorium skilli';

  @override
  String get skillSourceAddHint => 'https://github.com/owner/repo';

  @override
  String get skillSourceInvalidUrl =>
      'Podaj URL repozytorium GitHub (https://github.com/owner/repo).';

  @override
  String skillSourceAdded(String repo) {
    return 'Dodano repozytorium $repo.';
  }

  @override
  String skillSourceAlreadyAdded(String repo) {
    return 'Repozytorium $repo jest już dodane.';
  }

  @override
  String skillSourceRemoved(String repo) {
    return 'Usunięto repozytorium $repo.';
  }

  @override
  String get skillSourceRemove => 'Usuń';

  @override
  String skillSourceRemoveConfirmTitle(String repo) {
    return 'Usunąć $repo?';
  }

  @override
  String get skillSourceRemoveConfirmBody =>
      'Zainstalowane skille pozostaną. Usunięty zostanie tylko katalog repozytorium.';

  @override
  String get skillSourceNoSkills =>
      'W tym repozytorium nie znaleziono skilli (skill to katalog zawierający SKILL.md).';

  @override
  String get skillSourceRefresh => 'Odśwież';

  @override
  String get skillSourceInstalledBadge => 'Zainstalowany';

  @override
  String get skillSourceUpdateBadge => 'Dostępna aktualizacja';

  @override
  String get skillSourceSlugTaken => 'Nazwa zajęta';

  @override
  String skillSourceFilesCount(num count) {
    return '$count plików';
  }

  @override
  String get skillSourceReadme => 'README';

  @override
  String get skillSourceNoReadme => 'Ten skill nie ma pliku README.';

  @override
  String get skillSourceNoMatches => 'Żaden skill nie pasuje do filtra.';

  @override
  String get skillUpdateAction => 'Aktualizuj';

  @override
  String get skillUninstallAction => 'Odinstaluj';

  @override
  String skillUninstallConfirmTitle(String slug) {
    return 'Odinstalować „$slug”?';
  }

  @override
  String skillUninstalled(String slug) {
    return 'Odinstalowano skill „$slug”.';
  }

  @override
  String get skillFindingLine => 'wiersz';

  @override
  String get skillInstallAnywayOverride =>
      'Rozumiem ryzyko — zainstaluj mimo to';

  @override
  String skillInstalled(String slug) {
    return 'Zainstalowano skill „$slug”.';
  }

  @override
  String get skillPreviewCapabilities => 'Możliwości';

  @override
  String get skillPreviewFindings => 'Ustalenia';

  @override
  String get skillPreviewGuardedActions => 'Chronione działania';

  @override
  String get skillPreviewLlmReviewed => 'Przejrzane przez LLM';

  @override
  String get skillPreviewNoCapabilities => 'Nie zadeklarowano możliwości.';

  @override
  String get skillPreviewNoFindings => 'Brak ustaleń.';

  @override
  String get skillPreviewScanning => 'Skanowanie skilla…';

  @override
  String get skillPreviewVerdictLabel => 'Werdykt skanu';

  @override
  String get skillPreviewVerdictPass => 'Zaliczony';

  @override
  String get skillPreviewVerdictQuarantine => 'Kwarantanna';

  @override
  String get skillPreviewVerdictWarn => 'Ostrzeżenie';

  @override
  String get skillQuarantineWarning =>
      'Skaner objął ten skill kwarantanną. Instalacja uruchamia kod na Twoim komputerze. Kontynuuj tylko, jeśli ufasz źródłu i zapoznałeś się z ustaleniami.';

  @override
  String get skillNotScanned => 'Nieskanowany';

  @override
  String get skillOriginGithub => 'GitHub';

  @override
  String get skillOriginManual => 'Ręczne';

  @override
  String get skillOriginRuntimeLocal => 'Lokalny runtime';

  @override
  String get skillRulesStale => 'Skan nieaktualny';

  @override
  String get skillSaveAnywayOverride => 'Rozumiem ryzyko — zapisz mimo to';

  @override
  String get skillSaveBlockedBody =>
      'Treść została zablokowana, zanim cokolwiek zapisano.';

  @override
  String get skillSaveBlockedTitle => 'Zapis zablokowany przez bramkę skanu';

  @override
  String get skillScanAction => 'Skanuj';

  @override
  String get skillScanAll => 'Skanuj wszystko';

  @override
  String skillScanAllSummary(int pass, int warn, int quarantine) {
    return '$pass zaliczone · $warn ostrzeżenia · $quarantine w kwarantannie';
  }

  @override
  String get skillStateDrifted => 'Zmieniony od instalacji';

  @override
  String get skillStateUnmanaged => 'Niezarządzany';

  @override
  String get skillSeverityBlocked => 'Zablokowany';

  @override
  String get skillSeverityWarn => 'Ostrzeżenie';

  @override
  String get skillsInstalledTab => 'Zainstalowane';

  @override
  String get skills => 'Umiejętności';

  @override
  String get skipAcceptRisk => 'Pomiń — akceptuję ryzyko';

  @override
  String get skipForNow => 'Pomiń na razie';

  @override
  String get skipSandboxing => 'Pomiń sandboxing';

  @override
  String get skipSandboxingDialogContent =>
      'Na pewno chcesz pominąć sandboxing? Agenty będą mogły wykonywać kod w systemie bez izolacji.';

  @override
  String get somethingWentWrong => 'Coś poszło nie tak';

  @override
  String sourceCount(int count) {
    return '$count źródło';
  }

  @override
  String sourceCountPlural(int count) {
    return '$count źródeł';
  }

  @override
  String get splitDiff => 'Podzielony diff (obok siebie)';

  @override
  String get startLabel => 'Uruchom';

  @override
  String get startOnAppLaunch => 'Uruchom przy starcie aplikacji';

  @override
  String get statusLabel => 'Status';

  @override
  String get onboardingStepConnect => 'Połącz';

  @override
  String get onboardingStepWorkspace => 'Obszar roboczy';

  @override
  String get onboardingStepSandbox => 'Sandbox';

  @override
  String get onboardingStepVoice => 'Głos';

  @override
  String get stop => 'Zatrzymaj';

  @override
  String get stopped => 'Zatrzymano';

  @override
  String get success => 'Sukces';

  @override
  String get successLabel => 'Sukces';

  @override
  String get suggestion => 'Sugestia';

  @override
  String get suggestLabel => 'Sugestia';

  @override
  String get superseded => 'Zastąpiono';

  @override
  String get systemDefault => 'Domyślne systemowe';

  @override
  String get systemFonts => 'Czcionki systemowe';

  @override
  String get systemPrompt => 'Prompt systemowy';

  @override
  String get talkToControlCenter => 'Porozmawiaj z Control Center.';

  @override
  String get taskMentionSection => 'Zadanie';

  @override
  String get testLabel => 'Test';

  @override
  String get theme => 'Motyw';

  @override
  String get themeDark => 'Ciemny';

  @override
  String get themeLight => 'Jasny';

  @override
  String get themeSystem => 'Systemowy';

  @override
  String get thisCannotBeUndone => 'Tej operacji nie można cofnąć.';

  @override
  String get ticketLabel => 'Zgłoszenie';

  @override
  String get titleLabel => 'Tytuł';

  @override
  String get todayLabel => 'Dzisiaj';

  @override
  String get topic => 'Temat';

  @override
  String get topicHint => 'np. Tech Stack, Design System';

  @override
  String get totalRuns => 'Łącznie uruchomień';

  @override
  String trackingParamsCount(int count) {
    return '$count parametrów śledzenia';
  }

  @override
  String get typeCommandOrSearch => 'Wpisz polecenie lub wyszukaj…';

  @override
  String get typography => 'Typografia';

  @override
  String get unavailable => 'Niedostępne';

  @override
  String get unifiedDiff => 'Zunifikowany diff';

  @override
  String get unknownAuthor => 'Nieznany';

  @override
  String get updateLabel => 'Aktualizuj';

  @override
  String get updateToken => 'Aktualizuj token';

  @override
  String updatedDaysAgo(int count) {
    return 'Zaktualizowano $count dn. temu';
  }

  @override
  String updatedHoursAgo(int count) {
    return 'Zaktualizowano $count godz. temu';
  }

  @override
  String get updatedJustNow => 'Zaktualizowano przed chwilą';

  @override
  String updatedMinutesAgo(int count) {
    return 'Zaktualizowano $count min temu';
  }

  @override
  String get useSandbox => 'Użyj piaskownicy';

  @override
  String get userAgent => 'User-Agent';

  @override
  String get userAgentDescription =>
      'Pozostaw puste, aby użyć domyślnego User-Agent aplikacji. Niektóre witryny blokują User-Agent spoza przeglądarki.';

  @override
  String get usingSystemDefaultMicrophone =>
      'Używany jest domyślny mikrofon systemu.';

  @override
  String get viewLabel => 'Widok';

  @override
  String get viewLogs => 'Pokaż logi';

  @override
  String voiceInstallFailed(String error) {
    return 'Instalacja nie powiodła się: $error';
  }

  @override
  String get voiceModelNotInstalled =>
      'Nie zainstalowano. Jednorazowe pobranie ~200 MB; działa w pełni na urządzeniu.';

  @override
  String get voiceModelNotInstalledLabel =>
      'Model głosowy nie jest zainstalowany.';

  @override
  String get voiceRedownloadBody =>
      'Istniejące pliki modelu zostaną usunięte, a archiwum (~200 MB) zostanie pobrane ponownie. Transkrypcja głosu będzie niedostępna do zakończenia pobierania.';

  @override
  String get voiceRemoveBody =>
      'Transkrypcja głosu zostanie wyłączona do czasu ponownej instalacji. Możesz zainstalować ją ponownie w dowolnym momencie.';

  @override
  String get voiceTranscription => 'Transkrypcja głosu';

  @override
  String get weakIsolationDescription =>
      'Słaba izolacja — tylko granica przestrzeni nazw, bez granicy jądra.';

  @override
  String get whenOffServerStaysStopped =>
      'Gdy wyłączone, serwer pozostaje zatrzymany, dopóki go nie uruchomisz.';

  @override
  String get speechModel => 'Model mowy';

  @override
  String get speechModelHint =>
      'Używany do transkrypcji spotkań i mikrofonu w Composerze.';

  @override
  String get voiceModelInstalled =>
      'Zainstalowano. Obsługuje transkrypcję spotkań i przycisk mikrofonu w Composerze.';

  @override
  String get meetingMicSilentWarning =>
      'Mikrofon może być wyciszony — inni mówią, ale nic nie dociera do mikrofonu.';

  @override
  String get meetingSummaryPrivacyNotice =>
      'Nagrywanie i transkrypcja pozostają na tym komputerze. Podsumowanie pisze agent, więc jeśli używa modelu w chmurze, transkrypt i notatki są wysyłane do tego dostawcy.';

  @override
  String get meetingTemplates => 'Szablony notatek ze spotkań';

  @override
  String get meetingTemplatesHint =>
      'Dostosuj podsumowanie AI do rodzaju spotkania. Aktywny szablon dotyczy nowych podsumowań i ponownych wygenerowań.';

  @override
  String get meetingTemplateActive => 'Aktywny szablon';

  @override
  String get meetingTemplateAdd => 'Dodaj szablon';

  @override
  String get meetingTemplateNewTitle => 'Nowy szablon';

  @override
  String get meetingTemplateEditTitle => 'Edytuj szablon';

  @override
  String get meetingTemplateNameLabel => 'Nazwa';

  @override
  String get meetingTemplateNameHint => 'np. Przegląd sprintu';

  @override
  String get meetingTemplateInstructionsLabel => 'Instrukcje';

  @override
  String get meetingTemplateInstructionsHint =>
      'Jak AI ma strukturyzować i akcentować te notatki?';

  @override
  String get agentAssistant => 'Asystent';

  @override
  String get workingMemory => 'Pamięć robocza';

  @override
  String get workspaceName => 'Nazwa obszaru roboczego';

  @override
  String get workspaceScopedSkills =>
      'Pliki umiejętności z zakresu obszaru roboczego dołączone do agentów.';

  @override
  String get workspaces => 'Obszary robocze';

  @override
  String get conversationWorkingMemoryHint =>
      'Notatki, obserwacje i plany, które uruchomienia tej rozmowy zachowują między turami…';

  @override
  String get writeSkillContent => 'Wpisz treść umiejętności tutaj (Markdown)…';

  @override
  String yearsAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lat temu',
      many: '$count lat temu',
      few: '$count lata temu',
      one: '$count rok temu',
    );
    return '$_temp0';
  }

  @override
  String get yesterday => 'Wczoraj';

  @override
  String get focusModeStart => 'Rozpocznij sesję skupienia';

  @override
  String get focusModeConfigTitle => 'Rozpocznij sesję skupienia';

  @override
  String get focusModeGoalLabel => 'Cel';

  @override
  String get focusModeGoalHint => 'Nad czym pracujesz?';

  @override
  String get focusModeDurationLabel => 'Czas trwania';

  @override
  String get focusModeBlockNotifications => 'Blokuj powiadomienia';

  @override
  String get focusModeStartButton => 'Rozpocznij';

  @override
  String get focusModeFloat => 'Zminimalizuj do paska';

  @override
  String get dismiss => 'Odrzuć';

  @override
  String get acceptAndResolve => 'Zaakceptuj i rozwiąż';

  @override
  String reviewFatigueWarning(int minutes) {
    return 'Przeglądasz już od $minutes min — badania wskazują, że jakość recenzji może spaść po 60 min. Rozważ przerwę.';
  }

  @override
  String get notificationSound => 'Dźwięk powiadomienia';

  @override
  String get notificationSoundDescription =>
      'Dźwięk odtwarzany przy wyświetleniu powiadomienia.';

  @override
  String get notificationSoundNone => 'Brak';

  @override
  String get notificationSoundPing => 'Ping';

  @override
  String get notificationSoundChime => 'Chime';

  @override
  String get notificationSoundSoftPing => 'Delikatny ping';

  @override
  String get notificationSoundDing => 'Ding';

  @override
  String get notificationSoundBell => 'Dzwonek';

  @override
  String get notificationSoundDeskBell => 'Dzwonek recepcyjny';

  @override
  String get notificationSoundMessageLanded => 'Przyszła wiadomość';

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
  String get notificationVolume => 'Głośność';

  @override
  String noPrsByUserInWorkspace(String login) {
    return 'Brak PR użytkownika @$login w tym obszarze roboczym';
  }

  @override
  String get usersLabel => 'Użytkownicy';

  @override
  String get mergePullRequest => 'Scal pull request';

  @override
  String get forceMergePullRequest => 'Wymuś scalenie pull requestu';

  @override
  String get bypassAndMerge => 'Pomiń wymagania i scal';

  @override
  String get resolveConflicts => 'Rozwiąż konflikty';

  @override
  String get reviewAgain => 'Zrecenzuj ponownie';

  @override
  String get prRailActionsLabel => 'Działania na pull requeście';

  @override
  String mergeCommitsWillBeSquashed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count commita zostanie zesquashowane',
      many: '$count commitów zostanie zesquashowanych',
      few: '$count commity zostaną zesquashowane',
      one: '$count commit zostanie zesquashowany',
    );
    return '$_temp0';
  }

  @override
  String mergeBranchesSemantics(String head, String base) {
    return 'Scala $head do $base';
  }

  @override
  String reviewFilesViewedProgress(int viewed, int total) {
    return 'Obejrzano $viewed z $total plików';
  }

  @override
  String get closePullRequest => 'Zamknij pull request';

  @override
  String get closePullRequestConfirm =>
      'Czy na pewno chcesz zamknąć ten pull request?';

  @override
  String get stackedPullRequests => 'Stos pull requestów';

  @override
  String partOfStack(int position, int total) {
    return 'Część stosu ($position z $total)';
  }

  @override
  String get createStack => 'Utwórz stos';

  @override
  String get createStackDialogTitle => 'Utwórz stos pull requestów';

  @override
  String createStackDialogBody(int count) {
    return 'Te $count pull requesty zostaną ułożone w stos, od dołu:';
  }

  @override
  String get createStackInvalidSelection =>
      'Wybierz co najmniej dwa pull requesty z tego samego repozytorium, aby utworzyć stos';

  @override
  String get createStackNotAChain =>
      'Wybrane pull requesty nie tworzą łańcucha: gałąź bazowa każdego pull requestu musi być gałęzią head poprzedniego';

  @override
  String get createStackAlreadyStacked =>
      'Co najmniej jeden z wybranych pull requestów jest już w stosie';

  @override
  String get stackCreated => 'Utworzono stos';

  @override
  String get stackCreationFailed => 'Nie udało się utworzyć stosu';

  @override
  String get squashAndMerge => 'Scal ze squashowaniem';

  @override
  String get createMergeCommit => 'Utwórz commit scalający';

  @override
  String get rebaseAndMerge => 'Rebase i scal';

  @override
  String get mergeMethod => 'Metoda scalania';

  @override
  String get commitTitle => 'Tytuł commita';

  @override
  String get commitDescription => 'Opis commita';

  @override
  String get pullRequestMerged => 'Scalono pull request';

  @override
  String get pullRequestClosed => 'Zamknięto pull request';

  @override
  String failedToMergePr(String error) {
    return 'Nie udało się scalić: $error';
  }

  @override
  String failedToClosePr(String error) {
    return 'Nie udało się zamknąć: $error';
  }

  @override
  String get markReadyForReview => 'Gotowe do recenzji';

  @override
  String get markReadyForReviewConfirm =>
      'Ten pull request przestanie być wersją roboczą. Recenzenci zostaną powiadomieni, wymagane kontrole zaczną blokować scalenie, a automatyzacja nasłuchująca gotowych pull requestów zostanie uruchomiona.';

  @override
  String get convertToDraft => 'Konwertuj na wersję roboczą';

  @override
  String get convertToDraftConfirm =>
      'Ten pull request wróci do wersji roboczej. Oczekujące prośby o recenzję zostaną odrzucone i nie będzie można go scalić, dopóki ponownie nie oznaczysz go jako gotowy.';

  @override
  String get pullRequestMarkedReady =>
      'Oznaczono pull request jako gotowy do recenzji';

  @override
  String get pullRequestConvertedToDraft =>
      'Przekonwertowano pull request na wersję roboczą';

  @override
  String failedToMarkPrReady(String error) {
    return 'Nie udało się oznaczyć jako gotowy do recenzji: $error';
  }

  @override
  String failedToConvertPrToDraft(String error) {
    return 'Nie udało się przekonwertować na wersję roboczą: $error';
  }

  @override
  String get checksFailing => 'Kontrole nie przechodzą';

  @override
  String get reviewsPending => 'Oczekują recenzje';

  @override
  String get mergeConflictsWithBase =>
      'Ta gałąź ma konflikty, które trzeba rozwiązać';

  @override
  String get branchOutOfDateWithBase =>
      'Ta gałąź jest nieaktualna względem gałęzi bazowej';

  @override
  String get mergeBlockedByBranchProtection =>
      'Ochrona gałęzi blokuje to scalenie';

  @override
  String get confirm => 'Potwierdź';

  @override
  String get trustedSitesSectionTitle => 'Zaufane witryny';

  @override
  String get trustedSitesEmpty =>
      'Brak zaufanych witryn. Dodaj domenę, aby wyłączyć na niej blokowanie.';

  @override
  String get addTrustedSite => 'Dodaj zaufaną witrynę';

  @override
  String get removeTrustedSite => 'Usuń';

  @override
  String get disableBlockingForThisSite => 'Wyłącz blokowanie na tej witrynie';

  @override
  String get enableBlockingForThisSite => 'Włącz blokowanie na tej witrynie';

  @override
  String get enterDomainHint => 'np. example.com';

  @override
  String get invalidDomain => 'Podaj prawidłową domenę (np. example.com)';

  @override
  String get pageLoadTimedOut =>
      'Przekroczono czas ładowania strony. Odśwież lub otwórz w przeglądarce.';

  @override
  String get pipelinesScreenTitle => 'Potoki';

  @override
  String get pipelinesScreenSubtitle =>
      'Deklaratywne wieloetapowe przepływy pracy agentów';

  @override
  String get pipelinesRunPipeline => 'Uruchom potok';

  @override
  String get pipelineRunLauncherTitle => 'Uruchom potok';

  @override
  String get pipelineRunSubtitle =>
      'Wybierz potok i uzupełnij dane wejściowe, aby go uruchomić.';

  @override
  String get pipelineRunNoInputsBadge => 'Brak danych wejściowych';

  @override
  String pipelineRunInputsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pola wejściowe',
      many: '$count pól wejściowych',
      few: '$count pola wejściowe',
      one: '$count pole wejściowe',
    );
    return '$_temp0';
  }

  @override
  String get pipelineRunNoInputs =>
      'Ten potok nie przyjmuje danych wejściowych.';

  @override
  String get pipelineRunSubmit => 'Uruchom potok';

  @override
  String get pipelineRunCouldNotStart =>
      'Nie udało się rozpocząć uruchomienia.';

  @override
  String pipelineRunStarted(String name) {
    return 'Uruchomiono $name';
  }

  @override
  String get pipelineRunEmptyTitle => 'Brak potoków gotowych do uruchomienia';

  @override
  String get pipelineRunEmptyHint =>
      'Włącz potok i zezwól na ręczne uruchamianie w jego edytorze, aby uruchamiać go tutaj.';

  @override
  String get pipelineRunManagePipelines => 'Zarządzaj potokami';

  @override
  String get pipelineRunSettingsConcurrencyTitle => 'Współbieżność';

  @override
  String get pipelineRunSettingsMaxParallel => 'Maks. równoległych uruchomień';

  @override
  String get pipelineRunSettingsMaxParallelHelp =>
      'Zostaw puste, aby nie ograniczać. Nadmiarowe uruchomienia czekają w kolejce i startują, gdy zwolni się miejsce.';

  @override
  String get pipelineRunSettingsMaxParallelHint => 'Bez limitu';

  @override
  String get pipelineRunSettingsMaxParallelInvalid =>
      'Podaj liczbę całkowitą 1 lub większą albo zostaw puste, aby nie ograniczać.';

  @override
  String get pipelineRunSettingsCostCap => 'Limit kosztów na uruchomienie';

  @override
  String get pipelineRunSettingsCostCapHint => 'Brak limitu';

  @override
  String get pipelineRunSettingsCostCapHelp =>
      'W dolarach. Uruchomienie, które go osiągnie, wstrzymuje się, aż ktoś podniesie jego limit. Zostaw puste, aby nie ustawiać limitu.';

  @override
  String pipelineRunSettingsCostCapInvalid(String ceiling) {
    return 'Wpisz kwotę powyżej zera, do $ceiling, lub zostaw pole puste.';
  }

  @override
  String get pipelineRunSettingsInputsTitle => 'Dane wejściowe';

  @override
  String get pipelineRunSettingsAddInput => 'Dodaj pole';

  @override
  String get pipelineRunSettingsNoInputs => 'Brak pól wejściowych.';

  @override
  String get pipelineInputEditTitle => 'Pole wejściowe';

  @override
  String get pipelineInputKeyLabel => 'Klucz';

  @override
  String get pipelineInputKeyHelp =>
      'Klucz stanu, pod którym zapisywana jest wartość (np. repo_full_name).';

  @override
  String get pipelineInputLabelLabel => 'Etykieta';

  @override
  String get pipelineInputTypeLabel => 'Typ';

  @override
  String get pipelineInputOptionsLabel => 'Opcje (oddzielone przecinkami)';

  @override
  String get pipelineInputDefaultLabel => 'Wartość domyślna';

  @override
  String get pipelineInputPlaceholderLabel => 'Tekst zastępczy';

  @override
  String get pipelineInputHelpLabel => 'Tekst pomocy';

  @override
  String get pipelineInputRequiredLabel => 'Wymagane';

  @override
  String get pipelineInputTypeText => 'Tekst';

  @override
  String get pipelineInputTypeMultiline => 'Tekst wielowierszowy';

  @override
  String get pipelineInputTypeNumber => 'Liczba';

  @override
  String get pipelineInputTypeBoolean => 'Przełącznik';

  @override
  String get pipelineInputTypeSelect => 'Lista wyboru';

  @override
  String get pipelineRunsEmpty => 'Brak uruchomień potoków';

  @override
  String get pipelineRunsEmptyHint => 'Kliknij „Uruchom potok”, aby rozpocząć.';

  @override
  String get pipelinesNoSteps => 'Brak zarejestrowanych kroków';

  @override
  String get pipelinesNoActiveWorkspace =>
      'Wybierz obszar roboczy, aby zobaczyć jego potoki';

  @override
  String pipelinesLoadError(String error) {
    return 'Nie udało się wczytać potoków: $error';
  }

  @override
  String pipelinesRunFailed(String error) {
    return 'Nie udało się uruchomić potoku: $error';
  }

  @override
  String get pipelineStatusPending => 'Oczekujące';

  @override
  String get pipelineStatusQueued => 'W kolejce';

  @override
  String get pipelineStatusRunning => 'W toku';

  @override
  String get pipelineStatusSuspended => 'Wstrzymane';

  @override
  String get pipelineStatusCompleted => 'Ukończone';

  @override
  String get pipelineStatusFailed => 'Niepowodzenie';

  @override
  String get pipelineStatusCancelled => 'Anulowane';

  @override
  String get pipelineStatusSkipped => 'Pominięte';

  @override
  String pipelineRunStepProgress(int completed, int total) {
    return '$completed z $total kroków';
  }

  @override
  String get pipelineStepStarted => 'Rozpoczęto';

  @override
  String get pipelineStepFinished => 'Zakończono';

  @override
  String get pipelineStepDurationLabel => 'Czas trwania';

  @override
  String get pipelineStepError => 'Błąd';

  @override
  String get pipelineStepInput => 'Wejście';

  @override
  String get pipelineStepOutput => 'Wyjście';

  @override
  String get pipelineStepNotExecuted => 'Jeszcze nie wykonano';

  @override
  String pipelineRunFailedAtStep(String step) {
    return 'Niepowodzenie na kroku $step';
  }

  @override
  String get pipelineRunTriggerManual => 'Ręczne';

  @override
  String get pipelineStepSkippedReason => 'Pominięto';

  @override
  String get pipelineStepPriorAttempts => 'Poprzednie próby';

  @override
  String get pipelineStepAttemptLabel => 'Próba';

  @override
  String pipelineStepAttemptN(int number) {
    return 'Próba $number';
  }

  @override
  String get pipelineStepAttemptInterrupted => 'Przerwano';

  @override
  String get pipelineRunColumnPipeline => 'Potok';

  @override
  String get pipelineRunColumnDuration => 'Czas trwania';

  @override
  String get pipelineRunQueueNext => 'Następny';

  @override
  String pipelineRunQueuePosition(int position) {
    return '$position w kolejce';
  }

  @override
  String get pipelineRunColumnStarted => 'Start';

  @override
  String pipelineRunRerunAgo(String time) {
    return 'Ponownie $time';
  }

  @override
  String pipelineRunAttempt(int number) {
    return 'Próba $number';
  }

  @override
  String get pipelineRunAttempts => 'Próby';

  @override
  String pipelineRunAttemptOf(int number, int total) {
    return 'Próba $number z $total';
  }

  @override
  String get pipelineRunLatestAttempt => 'Najnowsza próba';

  @override
  String pipelineRunFirstStarted(String time) {
    return 'pierwsze uruchomienie $time';
  }

  @override
  String get pipelineRunFilterAll => 'Wszystkie';

  @override
  String get pipelineRunFilterEmpty => 'Brak uruchomień pasujących do filtra';

  @override
  String get relativeJustNow => 'przed chwilą';

  @override
  String relativeMinutesAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count min temu',
      many: '$count min temu',
      few: '$count min temu',
      one: '1 min temu',
    );
    return '$_temp0';
  }

  @override
  String relativeHoursAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count godziny temu',
      many: '$count godzin temu',
      few: '$count godziny temu',
      one: '1 godzinę temu',
    );
    return '$_temp0';
  }

  @override
  String relativeDaysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dnia temu',
      many: '$count dni temu',
      few: '$count dni temu',
      one: '1 dzień temu',
    );
    return '$_temp0';
  }

  @override
  String get pipelinesNav => 'Potoki';

  @override
  String get pipelinesTitle => 'Potoki';

  @override
  String get pipelinesSubtitle =>
      'Edytor przeciągnij i upuść do potoków, które łączą uruchomienia agentów, kontrole i zatwierdzenia.';

  @override
  String get pipelinesNew => 'Nowy potok';

  @override
  String get pipelinesEmpty =>
      'Nie ma jeszcze potoków. Utwórz pierwszy, aby zacząć.';

  @override
  String get pipelineBuiltInBadge => 'Wbudowany';

  @override
  String get pipelineDuplicate => 'Duplikuj';

  @override
  String pipelineCopyName(String name) {
    return '$name (kopia)';
  }

  @override
  String get pipelineMoreActions => 'Więcej akcji';

  @override
  String get pipelineReadOnlyNotice =>
      'Wbudowane potoki są tylko do odczytu. Zduplikuj ten, aby wprowadzić zmiany.';

  @override
  String get pipelineAlwaysOn =>
      'Zawsze włączone. Inne funkcje zależą od tego potoku.';

  @override
  String get pipelineTriggerLabel => 'Wyzwalacz';

  @override
  String get pipelineDeleteConfirmTitle => 'Usunąć potok?';

  @override
  String pipelineDeleteConfirmBody(String name) {
    return 'Usunąć potok $name? Tej operacji nie można cofnąć.';
  }

  @override
  String get pipelineEditorSubtitle =>
      'Przeciągnij typy węzłów z paska bocznego na kanwę i połącz je ze sobą.';

  @override
  String get unsavedChanges => 'Niezapisane zmiany';

  @override
  String get nodeLibraryTitle => 'Biblioteka węzłów';

  @override
  String get nodeLibraryHint =>
      'Przeciągnij dowolny element na kanwę, aby dodać węzeł.';

  @override
  String get editorEmptyCanvas => 'Przeciągnij węzeł z biblioteki, aby zacząć.';

  @override
  String get pipelineWhenThisHappens => 'Gdy to się zdarzy';

  @override
  String get pipelineDoThis => 'Zrób to';

  @override
  String get pipelineTidyUp => 'Uporządkuj układ';

  @override
  String get pipelineEditorHint =>
      'Przeciągnij kroki, aby ułożyć · przeciągnij uchwyt, aby połączyć';

  @override
  String get pipelineRemoveConnection => 'Usuń połączenie';

  @override
  String get pipelineDragToConnect => 'Przeciągnij, aby połączyć';

  @override
  String get pipelineNewDefaultName => 'Nowy potok';

  @override
  String get nodeCategoryTriggers => 'Wyzwalacze';

  @override
  String get triggerEventWebhook => 'Webhook';

  @override
  String get pipelineAddTrigger => 'Dodaj wyzwalacz';

  @override
  String get nodeConfigTitle => 'Konfiguracja węzła';

  @override
  String get nodeConfigLabel => 'Etykieta';

  @override
  String get nodeSectionSubPipeline => 'Podpotok';

  @override
  String get nodeConfigCallPipeline => 'Potok do uruchomienia';

  @override
  String get nodeConfigCallPipelineHint => 'Wybierz potok…';

  @override
  String get nodeConfigCallPipelineMissing =>
      'Ten krok wymaga potoku do uruchomienia.';

  @override
  String get nodeConfigCallNoPipeline => 'Nie wybrano potoku';

  @override
  String get nodeConfigCallInputsHelp =>
      'Wartości początkowe, z którymi startuje potok. Wpisz wartość albo placeholder w podwójnych nawiasach klamrowych, aby przekazać wartość z tego uruchomienia. Sam placeholder przekazuje wartość bez zmian, więc lista pozostaje listą. Mają one pierwszeństwo przed kluczami wejściowymi o tej samej nazwie.';

  @override
  String get nodeConfigCallInputName => 'Nazwa wejścia';

  @override
  String get nodeConfigCallInputValue => 'Wartość';

  @override
  String get pipelineNodeSectionPrompt => 'Prompt';

  @override
  String get pipelineAgentsSection => 'Agenci';

  @override
  String get pipelineAgentsNoneLinked =>
      'Żaden węzeł Agent nie jest połączony. Przeciągnij od portu węzła Agent do dolnej krawędzi tego węzła, aby go połączyć.';

  @override
  String pipelineAgentsResolved(String model, String skills) {
    return 'Uruchamia z: $model · $skills';
  }

  @override
  String get pipelineAgentModelWorkspaceDefault =>
      'domyślny model obszaru roboczego';

  @override
  String get pipelineAgentModelUnsetDefault =>
      'Domyślny model obszaru roboczego';

  @override
  String get pipelineAgentModelUnsetLinked => 'Model połączonych agentów';

  @override
  String get pipelineAgentSkillsAllShort => 'wszystkie umiejętności';

  @override
  String pipelineAgentSkillsSome(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count umiejętności',
      many: '$count umiejętności',
      few: '$count umiejętności',
      one: '1 umiejętność',
      zero: 'bez umiejętności',
    );
    return '$_temp0';
  }

  @override
  String get pipelineAgentDefineHere => 'Zdefiniuj tutaj';

  @override
  String get pipelineAgentDefineHereHelp =>
      'Działa na połączonych węzłach Agent: jego prompt przychodzi po ich promptach, jego model ma pierwszeństwo, a jego umiejętności są dodawane do ich umiejętności.';

  @override
  String get pipelineAgentsNotAnAgent => 'Nie jest węzłem Agent tego potoku';

  @override
  String get pipelineAgentsMoveUp => 'Przenieś wyżej';

  @override
  String get pipelineAgentsMoveDown => 'Przenieś niżej';

  @override
  String get pipelineAgentsOpen => 'Pokaż węzeł';

  @override
  String get pipelineAgentsUnlink => 'Odłącz';

  @override
  String get pipelineAgentNodeTitle => 'Agent';

  @override
  String get pipelineAgentEyebrow => 'Agent';

  @override
  String get pipelineAgentDragToLink =>
      'Przeciągnij do węzła, aby połączyć tego agenta';

  @override
  String pipelineAgentTileSemantics(String name) {
    return 'Węzeł Agent $name';
  }

  @override
  String pipelineAgentTileSubtitle(String model, String skills) {
    return '$model · $skills';
  }

  @override
  String get pipelineAgentUsedBy => 'Połączony z';

  @override
  String get pipelineAgentUsedByNone =>
      'Żaden węzeł jeszcze nie uruchamia tego agenta.';

  @override
  String get pipelineAgentName => 'Nazwa';

  @override
  String get pipelineAgentNameHint => 'Recenzent';

  @override
  String get pipelineAgentPrompt => 'Instrukcje';

  @override
  String get pipelineAgentPromptHelp =>
      'Kim jest agent i jak działa. Pojawia się przed promptem każdego węzła, który go uruchamia.';

  @override
  String get pipelineAgentPromptHint =>
      'Sprawdzasz pull requesty pod kątem poprawności i bezpieczeństwa.';

  @override
  String get pipelineAgentModel => 'Model';

  @override
  String get pipelineAgentSkills => 'Umiejętności';

  @override
  String get pipelineAgentSkillsAll => 'Udostępnij wszystkie umiejętności';

  @override
  String get pipelineAgentSkillsAllHelp =>
      'Obejmuje także umiejętności dodane później.';

  @override
  String get pipelineAgentSkillsSearch => 'Szukaj umiejętności';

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
      other: '$selectedString z $totalString wybranych',
      many: '$selectedString z $totalString wybranych',
      few: '$selectedString z $totalString wybranych',
      one: '$selectedString z 1 wybranej',
    );
    return '$_temp0';
  }

  @override
  String get pipelineAgentSkillsSelectAll => 'Zaznacz wszystkie';

  @override
  String get pipelineAgentSkillsSelectNone => 'Odznacz wszystkie';

  @override
  String get pipelineAgentSkillsWorkspaceGroup => 'Obszar roboczy';

  @override
  String get pipelineAgentSkillsWorkspaceEmpty =>
      'Nie zainstalowano żadnych umiejętności obszaru roboczego.';

  @override
  String get pipelineAgentSkillsMissingGroup => 'Już niedostępne';

  @override
  String get pipelineIssueAgentMissing =>
      'Ten węzeł uruchamia agenta, ale nie wskazuje żadnego. Połącz węzeł Agent albo zdefiniuj agenta tutaj.';

  @override
  String pipelineIssueAgentRefInvalid(String name) {
    return 'Łączy „$name”, który nie jest węzłem Agent tego potoku.';
  }

  @override
  String get pipelineIssueAgentNodeEmpty =>
      'Ten węzeł Agent niczego nie definiuje. Dodaj instrukcje, model lub umiejętności.';

  @override
  String get pipelineIssueAgentNodeUnlinked =>
      'Żaden węzeł nie uruchamia tego agenta. Połącz go z węzłem, który uruchamia agenta, albo go usuń.';

  @override
  String get pipelineIssueAgentLinkMisplaced =>
      'Ten węzeł nie uruchamia agenta, więc nie może łączyć ani definiować agenta.';

  @override
  String get pipelineIssueAgentNodeWired =>
      'Węzeł Agent nigdy nie działa w przepływie. Połącz go z wejściem agenta węzła zamiast łączyć go przewodem.';

  @override
  String pipelineIssueAgentSkillInvalid(String ref) {
    return '„$ref” nie jest odwołaniem do umiejętności.';
  }

  @override
  String get pipelineIssueAgentModelIncomplete =>
      'Wybierz model i jego dostawcę razem.';

  @override
  String get pipelineIssueError => 'Błąd';

  @override
  String get pipelineIssueWarning => 'Ostrzeżenie';

  @override
  String pipelineIssuesBlocking(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count węzła do poprawy',
      many: '$count węzłów do poprawy',
      few: '$count węzły do poprawy',
      one: '1 węzeł do poprawy',
    );
    return '$_temp0';
  }

  @override
  String pipelineIssuesWarnings(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count węzła do sprawdzenia',
      many: '$count węzłów do sprawdzenia',
      few: '$count węzły do sprawdzenia',
      one: '1 węzeł do sprawdzenia',
    );
    return '$_temp0';
  }

  @override
  String modelFieldOption(String name, String lane) {
    return '$name · $lane';
  }

  @override
  String modelFieldUnavailable(String ref) {
    return '$ref (niedostępny)';
  }

  @override
  String get modelFieldLabel => 'Model';

  @override
  String get nodeSectionGoal => 'Budżet i kontrakt';

  @override
  String get nodeSectionData => 'Wejścia i wyjście';

  @override
  String get nodeSectionFlow => 'Kiedy się uruchamia';

  @override
  String get nodeSectionFailure => 'Limit czasu i ponowne próby';

  @override
  String get nodeSectionOutputRules => 'Reguły wyjścia';

  @override
  String get nodeSectionRetention => 'Retencja';

  @override
  String get nodeSectionFilter => 'Filtr';

  @override
  String get triggerSectionTiming => 'Czas uruchamiania';

  @override
  String get triggerSectionEndpoint => 'Endpoint';

  @override
  String nodeSectionSetCount(int count) {
    return 'Ustawione: $count';
  }

  @override
  String get nodeConfigStartWhen => 'Uruchom, gdy';

  @override
  String get nodeConfigStartWhenAny => 'Zakończy się dowolny połączony krok';

  @override
  String get nodeConfigStartWhenAll => 'Zakończą się wszystkie połączone kroki';

  @override
  String nodeConfigRoomFromNode(String node) {
    return 'Otwarte przez węzeł $node';
  }

  @override
  String get nodeConfigRoomHint => 'Wybierz przestrzeń…';

  @override
  String get nodeConfigRoomHelp =>
      'Tutaj pracują agenci tego węzła: przestrzeń, którą węzeł Open conversation otwiera na potrzeby uruchomienia, lub istniejąca przestrzeń.';

  @override
  String get nodeConfigRoomMissing =>
      'Ten węzeł wymaga przestrzeni. Dodaj przed nim węzeł Open conversation albo wybierz istniejącą przestrzeń.';

  @override
  String get nodeSectionNotification => 'Powiadomienie';

  @override
  String get nodeConfigNotifyTitle => 'Tytuł';

  @override
  String get nodeConfigNotifyTitleHint => 'Pipeline ukończony';

  @override
  String get nodeConfigNotifyMessage => 'Wiadomość';

  @override
  String get nodeSectionLoop => 'Pętla';

  @override
  String get nodeConfigLoopList => 'Lista do przejścia';

  @override
  String get nodeConfigLoopListHelp =>
      'Klucz stanu zawierający listę. Węzeł uruchamia swojego agenta raz dla każdego elementu.';

  @override
  String get nodeConfigLoopItem => 'Nazwa elementu';

  @override
  String get nodeConfigLoopItemHelp =>
      'Jak każdy element nazywa się w prompcie, jako placeholder w podwójnych nawiasach klamrowych. Jeśli pole zostanie puste, użyte zostanie item.';

  @override
  String get nodeConfigInputKeys => 'Klucze wejściowe (oddzielone przecinkami)';

  @override
  String get nodeConfigInputKeysHelp =>
      'Klucze stanu, które ten węzeł pobiera. Służą do podstawiania placeholderów w prompcie.';

  @override
  String get nodeConfigRepos => 'Repozytoria do sklonowania';

  @override
  String get nodeConfigReposHelp =>
      'Repozytoria klonowane i indeksowane przy starcie rozmowy tego węzła. Zaznaczenie wszystkich klonuje każde z nich (domyślnie).';

  @override
  String get nodeConfigRepoBranchHint => 'Gałąź (domyślna)';

  @override
  String get nodeConfigRepoBranchHelp =>
      'Gałąź, z której wycinany jest każdy checkout. Pozostaw puste, aby użyć domyślnej gałęzi repozytorium — drzewo robocze i tak dostaje własną gałąź, więc commity agenta nie trafiają na tę.';

  @override
  String nodeConfigReposDynamic(String entries) {
    return 'Zachowane wpisy dynamiczne: $entries';
  }

  @override
  String get nodeConfigCreateConversation => 'Otwórz w nim rozmowę';

  @override
  String get nodeConfigCreateConversationHelp =>
      'Zostaw wyłączone, gdy dalej idzie kilka węzłów agenta — każdy otwiera własny nazwany strumień. Włącz, gdy dalej jest jeden węzeł agenta, żeby w pokoju nie pojawiła się nienazwana rozmowa obok.';

  @override
  String get nodeConfigConversationTitle => 'Nazwa rozmowy';

  @override
  String get nodeConfigConversationTitleHelp =>
      'Nadaj węzłowi agenta dalej w potoku tę samą nazwę, a oba będą pracować w jednym strumieniu. Domyślnie etykieta węzła.';

  @override
  String get nodeConfigSpaceName => 'Nazwa przestrzeni';

  @override
  String get nodeConfigSpaceNameHelp =>
      'Nazwa pokoju, który otwiera ten węzeł. Obsługuje te same placeholdery stanu co prompt. Zostaw puste, aby użyć etykiety węzła.';

  @override
  String get nodeConfigSpaceNameHint => 'Przegląd pr_number';

  @override
  String get nodeConfigStreamTitle => 'Nazwa rozmowy';

  @override
  String get nodeConfigStreamTitleHelp =>
      'Nazwany strumień, w którym w pokoju pracuje agent tego węzła. Obsługuje te same placeholdery stanu co prompt. Zostaw puste, a tura trafi do stałej rozmowy pokoju, gdzie fan-out przeplata wszystkich agentów.';

  @override
  String get nodeConfigConversationTitleHint => 'Analiza architektury';

  @override
  String get nodeConfigOutputKey => 'Klucz wyjściowy';

  @override
  String nodeConfigOutputKeyHelp(String reference) {
    return 'Kolejne kroki odczytują ją jako $reference.';
  }

  @override
  String get variableInsert => 'Wstaw zmienną';

  @override
  String get variableNoMatch => 'Żadna zmienna nie pasuje';

  @override
  String get variableSourceStep => 'Wyjścia kroków';

  @override
  String get variableSourceInput => 'Dane wejściowe uruchomienia';

  @override
  String get variableSourceTrigger => 'Wyzwalacz';

  @override
  String get variableSourceRun => 'Każde uruchomienie';

  @override
  String get variableSourceLoop => 'Ta pętla';

  @override
  String variableFromStep(String step) {
    return 'Zapisany przez krok $step';
  }

  @override
  String variableFromTrigger(String trigger) {
    return 'Wysłany przez wyzwalacz $trigger';
  }

  @override
  String get variableFromTriggerAny => 'Wysłany przez wyzwalacz';

  @override
  String variableFromInput(String input) {
    return 'Dane wejściowe uruchomienia $input, uzupełniane przy ręcznym uruchomieniu';
  }

  @override
  String get variableFromRun => 'Ustawiana przy każdym uruchomieniu';

  @override
  String get variableFromLoop => 'Element, nad którym pracuje ta pętla';

  @override
  String get variableMayBeMissing =>
      'Nie każde uruchomienie ją ma. Gdy brakuje, odczytywana jest jako pusta.';

  @override
  String get variableUnknown =>
      'Żaden krok przed tym nie dostarcza jej. Jest odczytywana jako pusta.';

  @override
  String get variableUnverified =>
      'Nie ma jej na liście dla tego kroku. Jest odczytywana jako pusta, chyba że wyzwalacz ją wysyła.';

  @override
  String variableNotUpstream(String step) {
    return 'Krok $step ją zapisuje, ale nie działa przed tym krokiem. Połącz ten krok wcześniej w przepływie.';
  }

  @override
  String variableFieldWarning(String names) {
    return 'Niedostępne tutaj: $names';
  }

  @override
  String get variableTypeText => 'Tekst';

  @override
  String get variableTypeNumber => 'Liczba';

  @override
  String get variableTypeBoolean => 'Prawda lub fałsz';

  @override
  String get variableTypeList => 'Lista';

  @override
  String get variableTypeObject => 'Obiekt';

  @override
  String get nodeConfigPrompt => 'Szablon promptu';

  @override
  String get nodeConfigPromptHelp =>
      'Użyj placeholderów w podwójnych nawiasach klamrowych, aby w czasie wykonania pobrać wartości ze stanu.';

  @override
  String get nodeConfigScript => 'Skrypt bash';

  @override
  String get nodeConfigScriptHelp =>
      'Uruchamiany przez bash -c w piaskownicy systemu operacyjnego. GH_TOKEN i GITHUB_TOKEN zawierają token tylko do odczytu dla połączonego repozytorium. Placeholdery są ujmowane w cudzysłów i podstawiane przed wykonaniem.';

  @override
  String nodeConfigRouteKeyFrom(String source) {
    return 'Klucz routingu z $source';
  }

  @override
  String get conditionSectionTitle => 'Warunek';

  @override
  String get conditionMode => 'Tryb';

  @override
  String get conditionModeFilesAny => 'Plik(i) istnieją — dowolny';

  @override
  String get conditionModeFilesAll => 'Pliki istnieją — wszystkie';

  @override
  String get conditionModeComparison => 'Porównanie';

  @override
  String get conditionModeSwitch => 'Przełącznik';

  @override
  String get conditionFilePaths => 'Ścieżki plików';

  @override
  String get conditionFilePathsAnyHelp =>
      'Jedna ścieżka na wiersz, względem katalogu bazowego. Warunek spełniony, gdy istnieje dowolna.';

  @override
  String get conditionFilePathsAllHelp =>
      'Jedna ścieżka na wiersz, względem katalogu bazowego. Warunek spełniony tylko, gdy istnieją wszystkie.';

  @override
  String get conditionBaseKey => 'Klucz katalogu bazowego';

  @override
  String get conditionBaseKeyHelp =>
      'Klucz stanu z katalogiem, względem którego rozwiązywane są ścieżki (domyślnie repo_local_path).';

  @override
  String get conditionRecursive => 'Przeszukuj podkatalogi';

  @override
  String get conditionNegate => 'Odwróć: kieruj na true, gdy brakuje';

  @override
  String get conditionLeft => 'Lewa wartość';

  @override
  String get conditionOperator => 'Operator';

  @override
  String get conditionRight => 'Prawa wartość';

  @override
  String get conditionSwitchKey => 'Przełącz według klucza stanu';

  @override
  String get conditionCases => 'Przypadki (oddzielone przecinkami)';

  @override
  String get conditionCasesHelp =>
      'Klucze tras do dopasowania do wartości, w kolejności.';

  @override
  String get conditionDefaultCase => 'Przypadek domyślny';

  @override
  String get triggerManualHelp =>
      'Pokaż na stronie uruchomienia i startuj ręcznie.';

  @override
  String get triggerKindSchedule => 'Według harmonogramu';

  @override
  String get triggerScheduleExprLabel => 'Harmonogram (cron lub every:seconds)';

  @override
  String get triggerTimezoneLabel => 'Strefa czasowa (opcjonalnie)';

  @override
  String get triggerCatchUpLabel => 'Przy pominiętych uruchomieniach';

  @override
  String get triggerCatchUpRunOnce => 'Uruchom raz';

  @override
  String get triggerCatchUpSkip => 'Pomiń';

  @override
  String get syncHealthTitle => 'Stan synchronizacji';

  @override
  String get syncHealthNeverSynced => 'Nigdy nie zsynchronizowano';

  @override
  String get syncOutcomeOk => 'Zsynchronizowano';

  @override
  String get syncOutcomeFailed => 'Niepowodzenie';

  @override
  String get syncOutcomeSkipped => 'Pominięto';

  @override
  String syncHealthFailedStreak(int count) {
    return '$count kolejnych niepowodzeń';
  }

  @override
  String get triggerWebhookHelp =>
      'Generowany jest podpisany adres URL webhooka. Systemy zewnętrzne wysyłają do niego POST, aby uruchomić ten potok.';

  @override
  String get triggerWebhookPathLabel => 'Ścieżka webhooka';

  @override
  String get triggerMatchStatusLabel => 'Tylko gdy status to';

  @override
  String get triggerSummaryNone => 'Brak wyzwalaczy';

  @override
  String triggerEverySeconds(int seconds) {
    return 'Co $seconds s';
  }

  @override
  String get triggerEventManual => 'Uruchomienie ręczne';

  @override
  String get triggerEventSchedule => 'Harmonogram';

  @override
  String get triggerEventPrStatusChanged => 'Zmieniono status PR';

  @override
  String get triggerEventExternalPr => 'Otwarto zewnętrzny PR';

  @override
  String get triggerEventPrPublished => 'Opublikowano PR';

  @override
  String get triggerEventPrMerged => 'Scalono PR';

  @override
  String get triggerEventRepoAdded => 'Dodano repozytorium';

  @override
  String get triggerEventCodeGraphWatch => 'Zmiana pliku';

  @override
  String pipelineRunCauseChangedFiles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count zmienionych plików',
      many: '$count zmienionych plików',
      few: '$count zmienione pliki',
      one: '$count zmieniony plik',
    );
    return '$_temp0';
  }

  @override
  String pipelineRunCauseMorePaths(int count) {
    return '+$count więcej';
  }

  @override
  String get pipelineRunCauseRescan => 'Zmieniono na dysku';

  @override
  String get pipelineRunCauseInitial => 'Pierwsze indeksowanie tego checkoutu';

  @override
  String get triggerEventMessageReceived => 'Otrzymano wiadomość';

  @override
  String get triggerEventTicketCompleted => 'Zgłoszenie ukończone';

  @override
  String get triggerEventTicketFailed => 'Zgłoszenie nieudane';

  @override
  String get triggerEventTicketCancelled => 'Zgłoszenie anulowane';

  @override
  String get triggerEventBudgetCrossed => 'Przekroczono próg budżetu';

  @override
  String get nodeLibrarySearchHint => 'Szukaj węzłów';

  @override
  String get nodeLibraryNoMatches => 'Brak pasujących węzłów';

  @override
  String get nodeCategoryFlow => 'Przepływ i logika';

  @override
  String get nodeCategoryPr => 'Przegląd PR';

  @override
  String get nodeCategoryAgents => 'Agenci';

  @override
  String get nodeCategoryMessaging => 'Wiadomości';

  @override
  String get nodeCategoryCode => 'Kod';

  @override
  String get triggerDisabledTag => 'wył.';

  @override
  String get pipelineInputTypeRepo => 'Repozytorium';

  @override
  String get pipelineRunNoRepos =>
      'W tym obszarze roboczym nie ma jeszcze repozytoriów.';

  @override
  String get ticketingProvider => 'Dostawca zgłoszeń';

  @override
  String get connectGitHubAndTicketing =>
      'Połącz host kodu, aby Control Center mógł odczytywać twoje pull requesty, issues i recenzje. Dane logowania przechowuje serwer, nigdy ta maszyna.';

  @override
  String get triggerEventTicketAssigned => 'Przypisano zgłoszenie';

  @override
  String get triggerEventTicketCreated => 'Utworzono zgłoszenie';

  @override
  String get triggerEventTicketStatusChanged => 'Zmieniono status zgłoszenia';

  @override
  String get triggerEventMeetingRecordingStopped =>
      'Zatrzymano nagranie spotkania';

  @override
  String get triggerEventSkillUpdated => 'Zaktualizowano umiejętność';

  @override
  String get triggerEventSpaceDeleted => 'Przestrzeń usunięta';

  @override
  String get triggerEventSpaceArchived => 'Przestrzeń zarchiwizowana';

  @override
  String get triggerEventSpaceProvisioningChanged =>
      'Zmieniono przygotowanie przestrzeni';

  @override
  String get triggerEventPrHeadChanged => 'Zmieniono head PR';

  @override
  String get triggerEventEnvironmentStatusChanged =>
      'Zmieniono status środowiska';

  @override
  String get triggerEventEnvironmentReady => 'Środowisko gotowe';

  @override
  String get triggerEventEnvironmentDestroyed => 'Środowisko zniszczone';

  @override
  String get triggerEventEnvironmentProcessExited =>
      'Proces środowiska zakończony';

  @override
  String get triggerExternalPrHelp =>
      'Pull request otwarty na hoście kodu, nie z Control Center.';

  @override
  String get triggerPrPublishedHelp =>
      'Pull request otwarty z Control Center lub przez agenta.';

  @override
  String get triggerPrStatusChangedHelp =>
      'Scalony, zamknięty, otwarty, ponownie otwarty lub zatwierdzony. Filtruj według statusu w inspektorze.';

  @override
  String get triggerPrMergedHelp =>
      'Tylko gdy pull request zostanie scalony, nie zamknięty ani ponownie otwarty.';

  @override
  String get triggerRepoAddedHelp =>
      'Repozytorium jest łączone z tą przestrzenią roboczą.';

  @override
  String get triggerCodeGraphWatchHelp =>
      'Plik w połączonym repozytorium zmienia się na dysku.';

  @override
  String get triggerMessageReceivedHelp =>
      'Nowa wiadomość pojawia się w przestrzeni.';

  @override
  String get triggerTicketCreatedHelp =>
      'Zgłoszenie jest tworzone w tej przestrzeni roboczej.';

  @override
  String get triggerTicketStatusChangedHelp => 'Zgłoszenie zmienia status.';

  @override
  String get triggerTicketCompletedHelp => 'Zgłoszenie kończy się pomyślnie.';

  @override
  String get triggerTicketFailedHelp =>
      'Uruchomienie agenta nie powiodło się, a zgłoszenie jest oznaczone jako nieudane.';

  @override
  String get triggerTicketCancelledHelp =>
      'Zgłoszenie jest anulowane i nie będzie kontynuowane.';

  @override
  String get triggerBudgetCrossedHelp =>
      'Przekroczono limit wydatków obszaru roboczego.';

  @override
  String get triggerTicketAssignedHelp =>
      'Zgłoszenie jest przypisywane do osoby, agenta lub zespołu.';

  @override
  String get triggerMeetingRecordingStoppedHelp =>
      'Nagranie spotkania się kończy.';

  @override
  String get triggerSkillUpdatedHelp =>
      'Umiejętność jest instalowana lub aktualizowana.';

  @override
  String get triggerSpaceDeletedHelp => 'Przestrzeń rozmowy jest usuwana.';

  @override
  String get triggerSpaceArchivedHelp =>
      'Przestrzeń rozmowy jest archiwizowana.';

  @override
  String get triggerSpaceProvisioningChangedHelp =>
      'Przygotowanie drzew roboczych przestrzeni zaczyna się, kończy lub nie powodzi się.';

  @override
  String get triggerPrHeadChangedHelp =>
      'Do otwartego pull requesta wypchnięto nowe commity.';

  @override
  String get triggerEnvironmentStatusChangedHelp =>
      'Środowisko przestrzeni przechodzi w nowy status.';

  @override
  String get triggerEnvironmentReadyHelp =>
      'Środowisko przestrzeni uruchomiło się i można z niego korzystać.';

  @override
  String get triggerEnvironmentDestroyedHelp =>
      'Środowisko przestrzeni jest usuwane.';

  @override
  String get triggerEnvironmentProcessExitedHelp =>
      'Proces uruchomiony przez środowisko kończy działanie.';

  @override
  String get navTickets => 'Zgłoszenia';

  @override
  String get ticketsTitle => 'Zgłoszenia';

  @override
  String get newTicket => 'Nowe zgłoszenie';

  @override
  String get noTicketsYet => 'Brak zgłoszeń';

  @override
  String get addCollaborator => 'Dodaj współpracownika';

  @override
  String get noCollaborators => 'Brak współpracowników';

  @override
  String get linkedPullRequests => 'Powiązane pull requesty';

  @override
  String get noLinkedPullRequests => 'Brak powiązanych pull requestów';

  @override
  String get stopAgent => 'Zatrzymaj agenta';

  @override
  String get ticketProperties => 'Właściwości';

  @override
  String get ticketTabIssue => 'Zgłoszenie';

  @override
  String get ticketSelectPrompt => 'Wybierz zgłoszenie, aby zobaczyć szczegóły';

  @override
  String get unassigned => 'Nieprzypisane';

  @override
  String get ticketStatusBacklog => 'Backlog';

  @override
  String get ticketStatusOpen => 'Do zrobienia';

  @override
  String get ticketStatusInProgress => 'W toku';

  @override
  String get ticketStatusInReview => 'W recenzji';

  @override
  String get ticketStatusDone => 'Gotowe';

  @override
  String get ticketStatusBlocked => 'Zablokowane';

  @override
  String get ticketStatusFailed => 'Nieudane';

  @override
  String get ticketStatusCancelled => 'Anulowane';

  @override
  String get notificationTicketAssigned => 'Przypisano zgłoszenie';

  @override
  String get notificationTicketStatusChanged => 'Zmieniono status zgłoszenia';

  @override
  String get priority => 'Priorytet';

  @override
  String get status => 'Status';

  @override
  String get assignee => 'Osoba przypisana';

  @override
  String get labels => 'Etykiety';

  @override
  String get noLabelsYet => 'Brak etykiet';

  @override
  String get clearLabels => 'Wyczyść etykiety';

  @override
  String get pipelineStepAgentActivity => 'Aktywność agenta';

  @override
  String get runStatusCompleted => 'Ukończono';

  @override
  String get runStatusQueued => 'W kolejce';

  @override
  String get ticketDescription => 'Opis';

  @override
  String get ticketPriorityNone => 'Brak';

  @override
  String get ticketPriorityUrgent => 'Pilny';

  @override
  String get ticketPriorityHigh => 'Wysoki';

  @override
  String get ticketPriorityMedium => 'Średni';

  @override
  String get ticketPriorityLow => 'Niski';

  @override
  String get ticketViewList => 'Lista';

  @override
  String get ticketViewBoard => 'Tablica';

  @override
  String get ticketTitlePlaceholder => 'Tytuł zgłoszenia';

  @override
  String get ticketDescriptionPlaceholder => 'Dodaj opis…';

  @override
  String get createMore => 'Utwórz kolejne';

  @override
  String selectedCount(int count) {
    return '$count selected';
  }

  @override
  String get clearSelection => 'Wyczyść zaznaczenie';

  @override
  String get bulkDeleteTitle => 'Usuń zgłoszenia';

  @override
  String bulkDeleteMessage(int count) {
    return 'Delete $count selected tickets? This can\'t be undone.';
  }

  @override
  String get assignTo => 'Przypisz do…';

  @override
  String get notificationsTitle => 'Powiadomienia';

  @override
  String get notificationsTooltip => 'Powiadomienia';

  @override
  String get notificationsEmpty => 'Jesteś na bieżąco';

  @override
  String notificationsUnreadCount(int count) {
    return '$count nieprzeczytanych';
  }

  @override
  String get notificationsMarkRead => 'Oznacz jako przeczytane';

  @override
  String get notificationsMarkUnread => 'Oznacz jako nieprzeczytane';

  @override
  String get notificationsEntryActions => 'Akcje powiadomienia';

  @override
  String get markAllRead => 'Oznacz wszystkie jako przeczytane';

  @override
  String get noWorkspace => 'Brak obszaru roboczego';

  @override
  String get selectWorkspace => 'Wybierz obszar roboczy';

  @override
  String get navMemory => 'Pamięć';

  @override
  String get memoryTabFacts => 'Fakty';

  @override
  String get memoryTabPolicies => 'Zasady';

  @override
  String get memoryGraphShowFacts => 'Pokaż fakty';

  @override
  String get memoryGraphHideFacts => 'Ukryj fakty';

  @override
  String get memoryGraphExpandAll => 'Rozwiń wszystkie fakty';

  @override
  String get memoryGraphCollapseAll => 'Zwiń wszystkie fakty';

  @override
  String get memoryTabGraph => 'Graf wiedzy';

  @override
  String get memoryNoWorkspace =>
      'Wybierz obszar roboczy, aby zobaczyć jego pamięć.';

  @override
  String get searchArticles => 'Szukaj artykułów';

  @override
  String get filterAll => 'Wszystkie';

  @override
  String get filterUnread => 'Nieprzeczytane';

  @override
  String get filterSaved => 'Zapisane';

  @override
  String get saveArticle => 'Zapisz artykuł';

  @override
  String get removeFromSaved => 'Usuń z zapisanych';

  @override
  String get filterBySource => 'Filtruj według źródła';

  @override
  String get viewAsList => 'Widok listy';

  @override
  String get viewAsGrid => 'Widok siatki';

  @override
  String get noMatchingArticles => 'Brak pasujących artykułów';

  @override
  String get noMatchingArticlesBody =>
      'Spróbuj innego wyszukiwania lub filtra źródła.';

  @override
  String get allCaughtUp => 'Wszystko na bieżąco';

  @override
  String get allCaughtUpBody =>
      'Brak nieprzeczytanych artykułów — sprawdź później.';

  @override
  String get openArticlesInAppDescription =>
      'Otwieraj linki we wbudowanym czytniku zamiast w domyślnej przeglądarce.';

  @override
  String get blockAdsTrackersDescription =>
      'Usuwaj reklamy, trackery i banery cookies z artykułów otwieranych w czytniku.';

  @override
  String get agentQuestionHeader => 'Pytanie do ciebie';

  @override
  String get agentQuestionAnsweredLabel => 'Odpowiedziano';

  @override
  String get agentQuestionFreeformHint => 'Wpisz odpowiedź…';

  @override
  String agentQuestionProgress(int index, int count) {
    return 'Pytanie $index z $count';
  }

  @override
  String get agentQuestionSkip => 'Pomiń';

  @override
  String get agentQuestionSkippedLabel => 'Pominięto';

  @override
  String get agentQuestionTimedOutLabel => 'Upłynął limit czasu';

  @override
  String get agentQuestionTimeLeft => 'Pozostały czas na odpowiedź';

  @override
  String get agentQuestionFreeformOptionHint => 'Opisz własnymi słowami…';

  @override
  String get reviewRequested => 'Poproszono o recenzję';

  @override
  String get noRepositoriesConfigured => 'Nie skonfigurowano repozytoriów';

  @override
  String openedAgo(String age) {
    return 'Otwarto $age';
  }

  @override
  String prTimelineOpened(String author) {
    return '$author otworzył to pull request';
  }

  @override
  String prTimelineOpenedWithCommits(String author, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count commitami',
      many: '$count commitami',
      few: '$count commitami',
      one: '$count commitem',
    );
    return '$author otworzył to pull request z $_temp0';
  }

  @override
  String prTimelineRequestedReview(String actor, String reviewers) {
    return '$actor poprosił $reviewers o recenzję';
  }

  @override
  String prTimelineRemovedReviewRequest(String actor, String reviewers) {
    return '$actor usunął prośbę o recenzję dla $reviewers';
  }

  @override
  String prTimelineRequestedAndRemovedReview(
    String actor,
    String requested,
    String removed,
  ) {
    return '$actor poprosił $requested o recenzję i usunął prośbę o recenzję dla $removed';
  }

  @override
  String prTimelineAddedLabels(String actor, String labels, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'etykiety',
      one: 'etykietę',
    );
    return '$actor dodał $_temp0 $labels';
  }

  @override
  String prTimelineRemovedLabels(String actor, String labels, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'etykiety',
      one: 'etykietę',
    );
    return '$actor usunął $_temp0 $labels';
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
      other: 'etykiety',
      one: 'etykietę',
    );
    String _temp1 = intl.Intl.pluralLogic(
      removedCount,
      locale: localeName,
      other: 'etykiety',
      one: 'etykietę',
    );
    return '$actor dodał $_temp0 $added i usunął $_temp1 $removed';
  }

  @override
  String prTimelineCommitted(String author) {
    return '$author utworzył commit';
  }

  @override
  String prTimelinePushedCommits(String author, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count commitów',
      many: '$count commitów',
      few: '$count commity',
      one: '$count commit',
    );
    return '$author wypchnął $_temp0';
  }

  @override
  String prTimelineApproved(String author) {
    return '$author zatwierdził te zmiany';
  }

  @override
  String prTimelineChangesRequested(String author) {
    return '$author poprosił o zmiany';
  }

  @override
  String prTimelineApprovedWithComments(String author, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count komentarzy',
      many: '$count komentarzy',
      few: '$count komentarze',
      one: '$count komentarz',
    );
    return '$author zatwierdził te zmiany i zostawił $_temp0';
  }

  @override
  String prTimelineChangesRequestedWithComments(String author, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count komentarzy',
      many: '$count komentarzy',
      few: '$count komentarze',
      one: '$count komentarz',
    );
    return '$author poprosił o zmiany i zostawił $_temp0';
  }

  @override
  String prTimelineReviewedWithComments(String author, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count komentarzy',
      many: '$count komentarzy',
      few: '$count komentarze',
      one: '$count komentarz',
    );
    return '$author zrecenzował i zostawił $_temp0';
  }

  @override
  String prTimelineReviewed(String author) {
    return '$author zrecenzował';
  }

  @override
  String get prTimelineSomeone => 'Ktoś';

  @override
  String get prHiddenCommentAbuse =>
      'Ten komentarz został oznaczony jako nadużycie.';

  @override
  String get prHiddenCommentOffTopic =>
      'Ten komentarz został oznaczony jako nie na temat.';

  @override
  String get prHiddenCommentOutdated =>
      'Ten komentarz został oznaczony jako nieaktualny.';

  @override
  String get prHiddenCommentResolved =>
      'Ten komentarz został oznaczony jako rozwiązany.';

  @override
  String get prHiddenCommentDuplicate =>
      'Ten komentarz został oznaczony jako duplikat.';

  @override
  String get prHiddenCommentSpam => 'Ten komentarz został oznaczony jako spam.';

  @override
  String get prHiddenCommentLowQuality =>
      'Ten komentarz został oznaczony jako niskiej jakości.';

  @override
  String get prHiddenCommentOther =>
      'Ten komentarz został oznaczony jako ukryty.';

  @override
  String get prHiddenCommentShow => 'Pokaż komentarz';

  @override
  String get prHiddenCommentHide => 'Ukryj komentarz';

  @override
  String updatedAgo(String age) {
    return 'Zaktualizowano $age';
  }

  @override
  String get checksPassing => 'Kontrole przechodzą';

  @override
  String get checksRunning => 'Kontrole w toku';

  @override
  String get needsYourReview => 'Wymaga Twojej recenzji';

  @override
  String get checks => 'Kontrole';

  @override
  String get noReviewersAssigned => 'Nie przypisano recenzentów';

  @override
  String get noAssignees => 'Brak przypisanych';

  @override
  String get loadingEllipsis => 'Ładowanie…';

  @override
  String get loadingChecks => 'Ładowanie kontroli…';

  @override
  String get noChecksYet => 'Nie uruchomiono jeszcze kontroli';

  @override
  String get noChangesToReview => 'Brak zmian do przejrzenia';

  @override
  String prChecksCountFailed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nieudanej',
      many: '$count nieudanych',
      few: '$count nieudane',
      one: '$count nieudana',
    );
    return '$_temp0';
  }

  @override
  String prChecksCountRunning(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count w toku',
      many: '$count w toku',
      few: '$count w toku',
      one: '$count w toku',
    );
    return '$_temp0';
  }

  @override
  String prChecksCountSkipped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pominiętej',
      many: '$count pominiętych',
      few: '$count pominięte',
      one: '$count pominięta',
    );
    return '$_temp0';
  }

  @override
  String prChecksCountCancelled(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count anulowanej',
      many: '$count anulowanych',
      few: '$count anulowane',
      one: '$count anulowana',
    );
    return '$_temp0';
  }

  @override
  String prChecksCountNeutral(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count neutralnej',
      many: '$count neutralnych',
      few: '$count neutralne',
      one: '$count neutralna',
    );
    return '$_temp0';
  }

  @override
  String prChecksCountPassed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count zaliczonej',
      many: '$count zaliczonych',
      few: '$count zaliczone',
      one: '$count zaliczona',
    );
    return '$_temp0';
  }

  @override
  String get prChecksOpenActions => 'Otwórz wszystkie kontrole';

  @override
  String get prChecksFixWithAgent => 'Napraw wszystkie z agentem';

  @override
  String prChecksMoreFailed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kolejnej nieudanej kontroli',
      many: '$count kolejnych nieudanych kontroli',
      few: '$count kolejne nieudane kontrole',
      one: '$count kolejna nieudana kontrola',
    );
    return '$_temp0';
  }

  @override
  String get prCheckConclusionTimedOut => 'Przekroczono limit czasu';

  @override
  String get prCheckConclusionActionRequired => 'Wymaga działania';

  @override
  String get prCheckRerun => 'Uruchom ponownie';

  @override
  String prCheckRerunNamed(String name) {
    return 'Uruchom ponownie $name';
  }

  @override
  String prCheckRerunFailed(String name) {
    return 'Nie udało się uruchomić ponownie $name';
  }

  @override
  String get prCheckRerunNotRerunnable =>
      'Tej kontroli nie można uruchomić ponownie stąd. Można to zrobić tylko dla nieudanego lub anulowanego zadania GitHub Actions z najnowszego commita.';

  @override
  String get prCheckRerunForbidden =>
      'GitHub nie zezwolił na ponowne uruchomienie. Potrzebujesz uprawnień zapisu do repozytorium, a aplikacja GitHub App musi mieć dostęp do odczytu i zapisu w Actions.';

  @override
  String get showMore => 'Pokaż więcej';

  @override
  String get showLess => 'Pokaż mniej';

  @override
  String get backToPullRequests => 'Wróć do pull requestów';

  @override
  String get pullRequestNotFound => 'Nie znaleziono pull requestu';

  @override
  String get pullRequestNotFoundBody =>
      'Mógł zostać scalony, zamknięty lub przeniesiony.';

  @override
  String get couldntLoadPullRequest =>
      'Nie udało się wczytać tego pull requestu';

  @override
  String get showDetails => 'Pokaż szczegóły';

  @override
  String get noDescriptionProvided => 'Nie podano opisu.';

  @override
  String get factsHint => 'Fakty pojawią się tutaj, gdy agenci będą się uczyć.';

  @override
  String get noFactsMatch => 'Brak faktów pasujących do wyszukiwania';

  @override
  String get memoryLoadError => 'Nie udało się wczytać pamięci';

  @override
  String get sortRecent => 'Najnowsze';

  @override
  String get sortConfidence => 'Pewność';

  @override
  String get confidenceTooltip =>
      'Jak bardzo agenci są pewni, że ten fakt jest prawdziwy, od 0 do 100%.';

  @override
  String get supersededTooltip => 'Nowszy fakt zastąpił ten.';

  @override
  String get domain => 'Domena';

  @override
  String get fitToView => 'Dopasuj do widoku';

  @override
  String get project => 'Projekt';

  @override
  String get newProject => 'Nowy projekt';

  @override
  String get editProject => 'Edytuj projekt';

  @override
  String get deleteProject => 'Usuń projekt';

  @override
  String get noProject => 'Brak projektu';

  @override
  String get allTickets => 'Wszystkie zgłoszenia';

  @override
  String get projectNamePlaceholder => 'Nazwa projektu';

  @override
  String get projectDescriptionPlaceholder => 'Opis (opcjonalnie)';

  @override
  String get projectColorLabel => 'Kolor';

  @override
  String get noProjectsYet => 'Nie ma jeszcze projektów';

  @override
  String get projectTicketsEmpty => 'W tym projekcie nie ma jeszcze zgłoszeń';

  @override
  String get createProject => 'Utwórz projekt';

  @override
  String projectProgress(int done, int total) {
    return '$done z $total ukończonych';
  }

  @override
  String deleteProjectConfirm(String name) {
    return 'Usunąć „$name”? Zgłoszenia zostaną zachowane i usunięte z projektu.';
  }

  @override
  String get projectStatusActive => 'Aktywny';

  @override
  String get projectStatusCompleted => 'Ukończony';

  @override
  String get projectStatusArchived => 'Zarchiwizowany';

  @override
  String get markProjectCompleted => 'Oznacz jako ukończony';

  @override
  String get markProjectActive => 'Oznacz jako aktywny';

  @override
  String get archiveProject => 'Archiwizuj';

  @override
  String get restoreProject => 'Przywróć';

  @override
  String get relations => 'Powiązania';

  @override
  String get relateTo => 'Powiąż z';

  @override
  String get relationSubIssueOf => 'Podzgłoszenie…';

  @override
  String get relationParentOf => 'Nadrzędne wobec…';

  @override
  String get relationBlockedBy => 'Blokowane przez…';

  @override
  String get relationBlocking => 'Blokuje…';

  @override
  String get relationRelatedTo => 'Powiązane z…';

  @override
  String get relationDuplicateOf => 'Duplikat…';

  @override
  String get relationGroupParent => 'Nadrzędne';

  @override
  String get relationGroupSubIssues => 'Podzgłoszenia';

  @override
  String get relationGroupBlockedBy => 'Blokowane przez';

  @override
  String get relationGroupBlocking => 'Blokujące';

  @override
  String get relationGroupRelated => 'Powiązane';

  @override
  String get relationGroupDuplicateOf => 'Duplikat';

  @override
  String get relationGroupDuplicatedBy => 'Zduplikowane przez';

  @override
  String get copyId => 'Kopiuj ID';

  @override
  String get ticketIdCopied => 'Skopiowano ID zgłoszenia';

  @override
  String get searchTicketsHint => 'Szukaj zgłoszeń…';

  @override
  String get noMatchingTickets => 'Brak pasujących zgłoszeń';

  @override
  String get clearAll => 'Wyczyść wszystko';

  @override
  String reviewSummary(int prs, int repos) {
    String _temp0 = intl.Intl.pluralLogic(
      prs,
      locale: localeName,
      other: '$prs PR oczekuje na Twoją recenzję',
      many: '$prs PR-ów oczekuje na Twoją recenzję',
      few: '$prs PR-y oczekują na Twoją recenzję',
      one: '1 PR oczekuje na Twoją recenzję',
    );
    String _temp1 = intl.Intl.pluralLogic(
      repos,
      locale: localeName,
      other: '$repos repozytorium',
      many: '$repos repozytoriach',
      few: '$repos repozytoriach',
      one: '1 repozytorium',
    );
    return '$_temp0 w $_temp1';
  }

  @override
  String get manageWorkspacesSubtitle =>
      'Zmień nazwę obszaru roboczego i jego oznaczenie — wybierz jeden z lewej, aby go edytować.';

  @override
  String workspaceReposMembers(int repos, int members) {
    String _temp0 = intl.Intl.pluralLogic(
      repos,
      locale: localeName,
      other: '$repos repozytorium',
      many: '$repos repozytoriów',
      few: '$repos repozytoria',
      one: '1 repozytorium',
      zero: 'Brak repozytoriów',
    );
    String _temp1 = intl.Intl.pluralLogic(
      members,
      locale: localeName,
      other: '$members członka',
      many: '$members członków',
      few: '$members członkowie',
      one: '1 członek',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String get workspaceFactMembers => 'Członkowie';

  @override
  String get identity => 'Tożsamość';

  @override
  String get uploadImage => 'Prześlij obraz';

  @override
  String get failedToSaveLogo =>
      'Nie udało się zapisać obrazu logo. Upewnij się, że aplikacja może odczytać wybrany plik.';

  @override
  String get workspaceLogoHint =>
      'PNG, JPG lub GIF do 2 MB. W przeciwnym razie użyjemy inicjału obszaru roboczego.';

  @override
  String get workspaceNameFieldHelp =>
      'Wyświetlana w przełączniku, ścieżce nawigacji i na każdym ekranie.';

  @override
  String get dangerZone => 'Strefa niebezpieczeństwa';

  @override
  String get deleteThisWorkspace => 'Usuń ten obszar roboczy';

  @override
  String deleteWorkspaceLongDescription(String name) {
    return 'Trwale usuwa $name, połączenia z repozytoriami, agentów i pamięć. Tej operacji nie można cofnąć.';
  }

  @override
  String get discard => 'Odrzuć';

  @override
  String discardChangesQuestion(String name) {
    return 'Odrzucić niezapisane zmiany w $name?';
  }

  @override
  String get workspaceUpdated => 'Zaktualizowano obszar roboczy';

  @override
  String get editTitle => 'Edytuj tytuł';

  @override
  String get editDescription => 'Edytuj opis';

  @override
  String get addDescription => 'Dodaj opis';

  @override
  String get prTitlePlaceholder => 'Tytuł';

  @override
  String get prBodyPlaceholder => 'Zostaw opis';

  @override
  String get write => 'Napisz';

  @override
  String get overview => 'Przegląd';

  @override
  String get noFilesChanged => 'Brak zmienionych plików';

  @override
  String get diff => 'Diff';

  @override
  String get preview => 'Podgląd';

  @override
  String get imageDiffModeTwoUp => 'Obok siebie';

  @override
  String get imageDiffModeSwipe => 'Przesuń';

  @override
  String get imageDiffModeDifference => 'Różnica';

  @override
  String imageDiffChangedPercent(String percent) {
    return 'zmieniono $percent%';
  }

  @override
  String get imageDiffPictures => 'Obrazy';

  @override
  String get imageDiffSource => 'Źródło';

  @override
  String get imageDiffDeleted => 'Usunięto';

  @override
  String get imageDiffAdded => 'Dodano';

  @override
  String imageDiffDimensions(int width, int height) {
    return 'S: ${width}px | W: ${height}px';
  }

  @override
  String get outdated => 'Nieaktualne';

  @override
  String get outdatedComments => 'Nieaktualne komentarze';

  @override
  String outdatedCountLabel(int count) {
    return '$count nieaktualne';
  }

  @override
  String get prTemplateLabel => 'Szablon';

  @override
  String get prTemplateDefault => 'Domyślny';

  @override
  String get addReviewers => 'Dodaj recenzentów';

  @override
  String get reRequestReview => 'Poproś ponownie o recenzję';

  @override
  String reRequestReviewFor(String label) {
    return 'Poproś $label ponownie o recenzję';
  }

  @override
  String get addAssignees => 'Dodaj osoby przypisane';

  @override
  String get addLabels => 'Dodaj etykiety';

  @override
  String get searchLabels => 'Szukaj etykiet…';

  @override
  String get noMatchingLabels => 'Brak pasujących etykiet';

  @override
  String removeLabel(String label) {
    return 'Usuń $label';
  }

  @override
  String get searchUsers => 'Szukaj osób…';

  @override
  String get searchReviewers => 'Szukaj osób i zespołów…';

  @override
  String get usersSectionLabel => 'Osoby';

  @override
  String get userStatusBusy => 'Zajęty';

  @override
  String get teamsSectionLabel => 'Zespoły';

  @override
  String get suggestedReviewers => 'Sugerowani recenzenci';

  @override
  String get noMatchingUsers => 'Brak pasujących osób';

  @override
  String get noMatchingReviewers => 'Brak wyników';

  @override
  String get requiredByCodeOwners => 'Wymagane przez właścicieli kodu';

  @override
  String get reviewRequestedWhenReady =>
      'Prośba o recenzję po oznaczeniu jako gotowe';

  @override
  String get codeOwnerOfFile => 'Jesteś właścicielem kodu tego pliku';

  @override
  String get prFilterOwnedFilesOnly =>
      'Tylko pliki, których jestem właścicielem kodu';

  @override
  String reviewedOnBehalfOf(String login) {
    return 'przez $login';
  }

  @override
  String get team => 'Zespół';

  @override
  String get markdownBold => 'Pogrubienie';

  @override
  String get markdownItalic => 'Kursywa';

  @override
  String get markdownHeading => 'Nagłówek';

  @override
  String get markdownBulletList => 'Lista punktowana';

  @override
  String get markdownChecklist => 'Lista zadań';

  @override
  String get markdownCode => 'Kod';

  @override
  String get markdownLink => 'Link';

  @override
  String get markdownQuote => 'Cytat';

  @override
  String get markdownTabIndentHint =>
      'Tab wcina tekst w tym miejscu. Naciśnij Esc, a następnie Tab, aby przejść do następnego elementu sterującego.';

  @override
  String get messageAuthorYou => 'Ty';

  @override
  String systemMessageLabel(String content) {
    return 'System: $content';
  }

  @override
  String retryUploadNamed(String name) {
    return 'Ponów przesyłanie $name';
  }

  @override
  String selectItemNamed(String name) {
    return 'Wybierz $name';
  }

  @override
  String get linkPullRequest => 'Połącz pull request';

  @override
  String get addRelation => 'Dodaj relację';

  @override
  String get playbackPosition => 'Pozycja odtwarzania';

  @override
  String get prNewChangesRefreshDiff => 'Nowe zmiany — odśwież diff';

  @override
  String get notificationsDeliverySchedule => 'Harmonogram dostarczania';

  @override
  String get notificationsDeliveryScheduleSubtitle =>
      'Sposób grupowania i dostarczania powiadomień niepilnych.';

  @override
  String get notificationsDeliveryRealtime => 'W czasie rzeczywistym';

  @override
  String get notificationsDeliveryEvery2Hours => 'Co 2 godziny';

  @override
  String get notificationsDeliveryDailyDigest => 'Dzienne podsumowanie';

  @override
  String get notificationsQuietHours => 'Godziny ciszy';

  @override
  String notificationsQuietHoursOn(String start, String end) {
    return 'Powiadomienia niepilne wstrzymane $start–$end.';
  }

  @override
  String get notificationsQuietHoursOff =>
      'Powiadomienia niepilne są dostarczane o każdej porze.';

  @override
  String get toolCalls => 'Wywołania narzędzi';

  @override
  String get markdownSupported => 'Markdown jest obsługiwany';

  @override
  String get markdownAttachImages => 'Kliknij, aby dodać obrazy';

  @override
  String failedToUpdateTitle(String error) {
    return 'Nie udało się zaktualizować tytułu: $error';
  }

  @override
  String failedToUpdateDescription(String error) {
    return 'Nie udało się zaktualizować opisu: $error';
  }

  @override
  String failedToUpdateReviewers(String error) {
    return 'Nie udało się zaktualizować recenzentów: $error';
  }

  @override
  String failedToUpdateAssignees(String error) {
    return 'Nie udało się zaktualizować osób przypisanych: $error';
  }

  @override
  String failedToUpdateLabels(String error) {
    return 'Nie udało się zaktualizować etykiet: $error';
  }

  @override
  String get discardChangesConfirm => 'Odrzucić zmiany?';

  @override
  String get newPr => 'Nowy PR';

  @override
  String get openPullRequest => 'Otwórz pull request';

  @override
  String get composePrSubtitle =>
      'Z wypchniętej gałęzi — bez agentów i zgłoszeń';

  @override
  String get createAsDraft => 'Utwórz jako szkic';

  @override
  String get composePrPickBranches =>
      'Wybierz gałąź bazową i porównywaną, aby zobaczyć podgląd zmian.';

  @override
  String get composePrNothingToCompare => 'Brak zmian między tymi gałęziami.';

  @override
  String get repository => 'Repozytorium';

  @override
  String get baseBranchLabel => 'Baza';

  @override
  String get compareBranchLabel => 'Porównaj';

  @override
  String get selectBranch => 'Wybierz gałąź';

  @override
  String get navMeetings => 'Spotkania';

  @override
  String get meetingsNoWorkspace =>
      'Wybierz obszar roboczy, aby zobaczyć spotkania.';

  @override
  String get meetingsEmpty => 'Brak spotkań';

  @override
  String get meetingsEmptyHint =>
      'Nagraj pierwsze spotkanie — dźwięk zostaje na tym urządzeniu, a agent zamienia je w notatki, decyzje i zadania.';

  @override
  String get meetingNotesHint =>
      'Zapisz szybkie notatki — agent rozwinie je po spotkaniu.';

  @override
  String get meetingSpeakerMe => 'Ty';

  @override
  String get meetingStatusRecording => 'Nagrywanie';

  @override
  String get meetingStatusPaused => 'Wstrzymany';

  @override
  String get meetingStatusProcessing => 'Przetwarzanie';

  @override
  String get meetingStatusDone => 'Gotowe';

  @override
  String get meetingStatusFailed => 'Niepowodzenie';

  @override
  String get meetingsSubtitle =>
      'Nagrywane i transkrybowane na tym urządzeniu, potem podsumowywane przez agenta.';

  @override
  String get meetingsRecordMeeting => 'Nagraj spotkanie';

  @override
  String meetingsProcessingNow(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count w trakcie',
      many: '$count w trakcie',
      few: '$count w trakcie',
      one: '1 w trakcie',
    );
    return '$_temp0';
  }

  @override
  String get meetingsLiveOpen => 'Otwórz nagranie';

  @override
  String get meetingTemplateShort => 'Szablon';

  @override
  String get meetingsFilterAll => 'Wszystkie';

  @override
  String get meetingsFilterDone => 'Gotowe';

  @override
  String get meetingsFilterProcessing => 'Przetwarzanie';

  @override
  String get meetingsSearchHint => 'Filtruj po tytule, osobie, aplikacji…';

  @override
  String get meetingsBucketToday => 'Dzisiaj';

  @override
  String get meetingsBucketYesterday => 'Wczoraj';

  @override
  String get meetingsBucketEarlierThisWeek => 'Wcześniej w tym tygodniu';

  @override
  String get meetingsBucketLastWeek => 'W zeszłym tygodniu';

  @override
  String get meetingsBucketOlder => 'Starsze';

  @override
  String meetingsDecisionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count decyzji',
      many: '$count decyzji',
      few: '$count decyzje',
      one: '1 decyzja',
    );
    return '$_temp0';
  }

  @override
  String meetingsActionItemsProgress(int done, int total) {
    return '$done / $total zadań';
  }

  @override
  String get meetingsTranscribing => 'transkrypcja i podsumowanie…';

  @override
  String get meetingsOpenAction => 'Otwórz';

  @override
  String get meetingsStopProcessing => 'Zatrzymaj';

  @override
  String get meetingsStillTranscribing =>
      'Nadal trwa transkrypcja — podsumowanie pojawi się po jej zakończeniu.';

  @override
  String get meetingsNoMatch => 'Brak pasujących spotkań';

  @override
  String get meetingsNoMatchHint => 'Spróbuj innego filtra lub frazy.';

  @override
  String get meetingBackAllMeetings => 'Wszystkie spotkania';

  @override
  String get meetingReRunSummary => 'Ponów podsumowanie';

  @override
  String get meetingExport => 'Eksportuj';

  @override
  String get meetingAugmentingBanner =>
      'Uzupełniam notatki na podstawie transkryptu — wyodrębniam decyzje i zadania…';

  @override
  String get meetingTabNotes => 'Notatki';

  @override
  String get meetingTabTranscript => 'Transkrypt';

  @override
  String get meetingTabActionItems => 'Zadania';

  @override
  String get meetingTabDecisions => 'Decyzje';

  @override
  String get meetingNotesEnhancedToggle => 'Rozszerzone';

  @override
  String get meetingNotesYoursToggle => 'Twoje notatki';

  @override
  String get meetingEnhancedByAgent =>
      'Rozszerzone przez agenta · z transkryptu';

  @override
  String get meetingEnhancedPending =>
      'Agent nadal pracuje nad tym podsumowaniem.';

  @override
  String get meetingNotesEmpty => 'Nie ma jeszcze rozszerzonych notatek.';

  @override
  String get meetingNotesSavedLocally => 'Zapisano lokalnie';

  @override
  String get meetingNotesSaving => 'Zapisywanie…';

  @override
  String get meetingViewFullTranscript => 'Pokaż pełny transkrypt';

  @override
  String get meetingTranscriptSearchHint => 'Szukaj w transkrypcie…';

  @override
  String get meetingSpeakerEveryone => 'Wszyscy';

  @override
  String get meetingSpeakerOthers => 'Inni';

  @override
  String get meetingTranscriptEmpty => 'Nie ma jeszcze transkryptu.';

  @override
  String get meetingActionItemsEmpty => 'Nie wyodrębniono zadań.';

  @override
  String get meetingActionItemFrom => 'z tego spotkania';

  @override
  String get meetingCreateTicket => 'Utwórz zgłoszenie';

  @override
  String meetingTicketCreated(String key) {
    return 'Utworzono zgłoszenie $key i wysłano je.';
  }

  @override
  String get meetingTicketFailed => 'Nie udało się utworzyć zgłoszenia.';

  @override
  String get meetingDecisionsEmpty => 'Nie zapisano decyzji.';

  @override
  String get meetingEditTitle => 'Edytuj tytuł';

  @override
  String get meetingTitleLabel => 'Tytuł';

  @override
  String get meetingAddActionItem => 'Dodaj zadanie';

  @override
  String get meetingEditActionItem => 'Edytuj zadanie';

  @override
  String get meetingDeleteActionItem => 'Usuń zadanie';

  @override
  String get meetingActionItemContentLabel => 'Zadanie';

  @override
  String get meetingActionItemContentHint => 'Co trzeba zrobić?';

  @override
  String get meetingActionItemOwnerLabel => 'Osoba odpowiedzialna';

  @override
  String get meetingActionItemOwnerHint =>
      'Kto jest odpowiedzialny? (opcjonalnie)';

  @override
  String get meetingAddDecision => 'Dodaj decyzję';

  @override
  String get meetingEditDecision => 'Edytuj decyzję';

  @override
  String get meetingDeleteDecision => 'Usuń decyzję';

  @override
  String get meetingDecisionContentLabel => 'Decyzja';

  @override
  String get meetingDecisionContentHint => 'Co ustalono?';

  @override
  String get meetingReRunStarted => 'Ponownie podsumowuję transkrypt…';

  @override
  String get meetingReRunNoTranscript =>
      'Nie ma jeszcze transkryptu do podsumowania.';

  @override
  String get meetingNotesEmptyDescription =>
      'Wygeneruj je z transkryptu albo napisz własne.';

  @override
  String get meetingNotesGenerate => 'Wygeneruj notatki';

  @override
  String get meetingNotesWriteOwn => 'Napisz własne';

  @override
  String get meetingNothingTranscribed => 'Nic nie zostało przetranskrybowane.';

  @override
  String get meetingNothingTranscribedDescription =>
      'Nie ma transkryptu do podsumowania, ale nadal możesz prowadzić własne notatki.';

  @override
  String get meetingOverviewSpeakers => 'Mówcy';

  @override
  String get meetingOverviewSpeakersEmpty =>
      'Czas mówienia każdej osoby pojawi się, gdy będzie transkrypt.';

  @override
  String meetingOverviewMoreSpeakers(int count) {
    return '+$count więcej';
  }

  @override
  String meetingOverviewSpeakerShare(
    String name,
    String share,
    String duration,
  ) {
    return '$name: $share czasu mówienia, $duration';
  }

  @override
  String get meetingOverviewActionItemsAllDone =>
      'Wszystkie zadania są wykonane.';

  @override
  String meetingOverviewViewAll(int count) {
    return 'Pokaż wszystkie ($count)';
  }

  @override
  String get meetingExportCopied =>
      'Skopiowano notatki do schowka jako Markdown.';

  @override
  String get meetingExportSaved => 'Wyeksportowano spotkanie.';

  @override
  String meetingExportFailed(String error) {
    return 'Eksport nie powiódł się: $error';
  }

  @override
  String get meetingExportNothing => 'Nie ma jeszcze nic do wyeksportowania.';

  @override
  String get meetingPlaybackPlay => 'Odtwórz';

  @override
  String get meetingPlaybackPause => 'Wstrzymaj';

  @override
  String get meetingPlaybackUnavailable =>
      'Odtwarzanie dźwięku jest niedostępne na tym urządzeniu.';

  @override
  String get meetingDetectedTitle => 'Wykryto spotkanie';

  @override
  String meetingDetectedSubtitle(String label) {
    return 'Wygląda na to, że trwa „$label”. Nagrać?';
  }

  @override
  String get meetingDetectedSubtitleGeneric =>
      'Wygląda na to, że trwa spotkanie. Nagrać?';

  @override
  String get meetingDetectedDismiss => 'Odrzuć';

  @override
  String get meetingAutoStopTitle =>
      'To spotkanie wygląda na zakończone. Zatrzymać nagrywanie?';

  @override
  String get meetingAutoStopStop => 'Zatrzymaj';

  @override
  String get meetingAutoStopKeep => 'Kontynuuj nagrywanie';

  @override
  String get meetingAutoDetect => 'Automatycznie wykrywaj spotkania';

  @override
  String get meetingAutoDetectDescription =>
      'Obserwuj kalendarz i aplikacje do wideokonferencji i zaproponuj nagranie, gdy spotkanie się zacznie.';

  @override
  String get meetingsRecordingCrumb => 'Nagrywanie…';

  @override
  String get meetingRecordTitleHint => 'Tytuł spotkania';

  @override
  String get meetingRecordTappingLabel => 'Przechwytywanie:';

  @override
  String get meetingRecordMic => 'Mikrofon';

  @override
  String get meetingRecordSystemAudio => 'Dźwięk systemowy';

  @override
  String get meetingRecordPause => 'Wstrzymaj';

  @override
  String get meetingRecordResume => 'Wznów';

  @override
  String get meetingRecordStop => 'Zatrzymaj i podsumuj';

  @override
  String get meetingRecordYourNotes => 'Twoje notatki';

  @override
  String get meetingRecordNotesPlaceholder =>
      'Pisz w trakcie słuchania. Wystarczy kilka fragmentów — po zatrzymaniu agent rozwinie je na podstawie transkrypcji.';

  @override
  String get meetingRecordLiveTranscript => 'Transkrypcja na żywo';

  @override
  String get meetingRecordDecoding => 'dekodowanie na urządzeniu';

  @override
  String get meetingRecordListening =>
      'Nasłuchiwanie… mowa pojawi się tu w ciągu sekundy lub dwóch, oznaczona jako Ty / Inni.';

  @override
  String get meetingRecordPausedHint =>
      'Wstrzymano — dźwięk jest ignorowany do wznowienia.';

  @override
  String get meetingRecordNotActive => 'Brak aktywnego nagrania.';

  @override
  String get meetingHudRecording => 'nagrywanie';

  @override
  String get meetingHudPaused => 'wstrzymane';

  @override
  String get meetingHudOpen => 'Otwórz';

  @override
  String get meetingHudStop => 'Zatrzymaj';

  @override
  String get meetingToolbarPopOut => 'Odepnij';

  @override
  String get meetingToolbarHoldToStop =>
      'Przytrzymaj, aby zatrzymać nagrywanie';

  @override
  String get meetingToolbarSemanticLabel =>
      'Pasek narzędzi nagrywania spotkania';

  @override
  String get orchestrate => 'Orkiestruj';

  @override
  String get messageFailed => 'Uruchomienie nie powiodło się';

  @override
  String get turnLimitReached =>
      'Zatrzymano na limicie tur — odpowiedz, aby kontynuować';

  @override
  String get retried => 'Ponowiono';

  @override
  String replyingTo(String name) {
    return 'odpowiadanie do $name';
  }

  @override
  String get transcriptThinking => 'Myślenie…';

  @override
  String transcriptThoughtFor(String duration) {
    return 'Myślenie przez $duration';
  }

  @override
  String get transcriptStatusMakingEdits => 'Wprowadzanie zmian…';

  @override
  String get transcriptStatusReadingFiles => 'Odczytywanie plików…';

  @override
  String get transcriptStatusSearching => 'Przeszukiwanie kodu…';

  @override
  String get transcriptStatusRunningCommands => 'Wykonywanie poleceń…';

  @override
  String get transcriptStatusResponding => 'Odpowiadanie…';

  @override
  String transcriptStatusRunningTool(String tool) {
    return 'Uruchamianie $tool…';
  }

  @override
  String get transcriptInput => 'Wejście';

  @override
  String get transcriptOutput => 'Wyjście';

  @override
  String get transcriptErrorLabel => 'Błąd';

  @override
  String get transcriptSandboxBlocked => 'Piaskownica zablokowała działanie';

  @override
  String transcriptShowFullOutput(int kb) {
    return 'Pokaż pełne wyjście (+$kb KB)';
  }

  @override
  String transcriptShowAllLines(int count) {
    return 'Pokaż wszystkie $count wierszy';
  }

  @override
  String transcriptShowingFirstLines(int count) {
    return 'Pokazano pierwsze $count wierszy';
  }

  @override
  String get transcriptGrepNoMatches => 'Brak dopasowań';

  @override
  String transcriptGrepStats(int matches, int files) {
    String _temp0 = intl.Intl.pluralLogic(
      matches,
      locale: localeName,
      other: '$matches dopasowań',
      many: '$matches dopasowań',
      few: '$matches dopasowania',
      one: '$matches dopasowanie',
    );
    String _temp1 = intl.Intl.pluralLogic(
      files,
      locale: localeName,
      other: '$files plików',
      many: '$files plików',
      few: '$files pliki',
      one: '$files plik',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String meetingSpeakerPerson(int number) {
    return 'Osoba $number';
  }

  @override
  String get meetingRenameSpeakerTooltip => 'Zmień nazwę mówcy';

  @override
  String get meetingRenameSpeakerTitle => 'Zmień nazwę mówcy';

  @override
  String get meetingSpeakerNameLabel => 'Nazwa';

  @override
  String get meetingSpeakerSuggestFromCalendar =>
      'Z zaproszonych na to spotkanie';

  @override
  String get meetingRenameSpeakerApplyAll =>
      'Zastosuj do wszystkich bloków tego mówcy';

  @override
  String get meetingRenameSpeakerScopeHint =>
      'Gdy wyłączone, zmieniana jest tylko zaznaczona linia.';

  @override
  String get meetingLinkEvent => 'Powiąż z wydarzeniem';

  @override
  String get meetingChangeEvent => 'Zmień wydarzenie';

  @override
  String get meetingLinkEventTitle => 'Powiąż z wydarzeniem kalendarza';

  @override
  String get meetingLinkEventSearchHint => 'Szukaj wydarzeń';

  @override
  String get meetingLinkEventEmpty => 'Brak pobliskich wydarzeń kalendarza';

  @override
  String get meetingUnlinkEvent => 'Usuń powiązanie';

  @override
  String get calendarLinkExistingMeeting => 'Powiąż z istniejącym spotkaniem';

  @override
  String get calendarLinkMeetingTitle => 'Powiąż spotkanie';

  @override
  String get calendarLinkMeetingSearchHint => 'Szukaj spotkań';

  @override
  String get calendarLinkMeetingEmpty => 'Brak spotkań do powiązania';

  @override
  String get meetingRenameSpeakerFailed => 'Nie udało się zmienić nazwy mówcy';

  @override
  String get calendarLinkUpdateFailed =>
      'Nie udało się zaktualizować powiązania z kalendarzem';

  @override
  String get rename => 'Zmień nazwę';

  @override
  String get notNow => 'Nie teraz';

  @override
  String get meetingSaveVoiceProfileTitle => 'Zapisać profil głosu?';

  @override
  String meetingSaveVoiceProfileBody(String name) {
    return 'Rozpoznawaj $name automatycznie na przyszłych spotkaniach, zapisując odcisk głosu.';
  }

  @override
  String meetingVoiceProfileSaved(String name) {
    return 'Zapisano profil głosu dla $name';
  }

  @override
  String get meetingVoiceProfileSaveFailed =>
      'Nie udało się zapisać profilu głosu';

  @override
  String get voiceProfilesSection => 'Profile głosu';

  @override
  String get voiceProfilesDescription =>
      'Zapisane głosy są rozpoznawane automatycznie na przyszłych spotkaniach.';

  @override
  String get voiceProfilesEmpty =>
      'Nie zapisano jeszcze żadnych głosów. Nadaj imię mówcy w transkrypcji spotkania, a następnie wybierz „Zapisz profil głosu”.';

  @override
  String voiceProfileSamples(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count próbek',
      many: '$count próbek',
      few: '$count próbki',
      one: '1 próbka',
    );
    return '$_temp0';
  }

  @override
  String get renameVoiceProfileTitle => 'Zmień nazwę profilu głosu';

  @override
  String get deleteVoiceProfileTitle => 'Usunąć profil głosu?';

  @override
  String deleteVoiceProfileBody(String name) {
    return 'Przestać rozpoznawać $name? Zapisany odcisk głosu zostanie usunięty. Nazwy już zastosowane w poprzednich spotkaniach pozostaną.';
  }

  @override
  String get connectedLabel => 'Połączono';

  @override
  String get ideTabGeneral => 'Ogólne';

  @override
  String get ideTabExplorer => 'Eksplorator';

  @override
  String get ideTabSourceControl => 'Kontrola źródła';

  @override
  String get generalSectionTodos => 'Zadania';

  @override
  String get generalSectionGoals => 'Cele';

  @override
  String get goalRunStatusActive => 'Aktywny';

  @override
  String get goalRunStatusPaused => 'Wstrzymany';

  @override
  String get goalRunStatusCompleted => 'Ukończony';

  @override
  String get goalRunStatusFailed => 'Niepowodzenie';

  @override
  String get goalRunStatusCancelled => 'Anulowany';

  @override
  String get goalRunStatusBudgetExhausted => 'Budżet wyczerpany';

  @override
  String get goalRunPause => 'Wstrzymaj cel';

  @override
  String get goalRunResume => 'Wznów cel';

  @override
  String goalRunResumeRaise(String cap) {
    return 'Wznów · podnieś limit do $cap';
  }

  @override
  String get goalRunStop => 'Zatrzymaj cel';

  @override
  String get generalSectionAgents => 'Agenci';

  @override
  String get generalSectionTerminals => 'Terminale';

  @override
  String get generalTodosEmpty => 'Brak zadań';

  @override
  String agentsPanelStopChild(String title) {
    return 'Zatrzymaj $title';
  }

  @override
  String get agentMessageKindQuestion => 'Pytanie';

  @override
  String get agentMessageKindAnswer => 'Odpowiedź';

  @override
  String get agentMessageKindProgress => 'Postęp';

  @override
  String get agentMessageKindReport => 'Raport';

  @override
  String agentMessageRowSemantics(String from, String to) {
    return 'Wiadomość od $from do $to';
  }

  @override
  String agentMessageOpenConversation(String title) {
    return 'Otwórz $title';
  }

  @override
  String get generalTerminalsEmpty => 'Brak otwartych terminali';

  @override
  String get generalSectionBrowsers => 'Przeglądarki';

  @override
  String get generalSectionComputers => 'Komputery';

  @override
  String get generalBrowsersEmpty => 'Brak otwartych przeglądarek';

  @override
  String get generalComputersEmpty => 'Brak otwartych komputerów';

  @override
  String get generalSectionPhones => 'Telefony';

  @override
  String get generalPhonesEmpty => 'Brak otwartych telefonów';

  @override
  String get pauseAgent => 'Wstrzymaj agenta';

  @override
  String get resumeAgent => 'Wznów agenta';

  @override
  String get agentCannotPause =>
      'Tego agenta nie można wstrzymać — zatrzymaj go.';

  @override
  String get goalClear => 'Wyczyść cel';

  @override
  String get undoLabelGoalClear => 'wyczyść cel';

  @override
  String get todoStatusPending => 'Nie rozpoczęte';

  @override
  String get todoStatusInProgress => 'W toku';

  @override
  String get todoStatusCompleted => 'Gotowe';

  @override
  String get reorderTodo => 'Zmień kolejność todo';

  @override
  String get focusTerminal => 'Przejdź do terminala';

  @override
  String get focusMachine => 'Przejdź do maszyny';

  @override
  String get focusBrowser => 'Przejdź do przeglądarki';

  @override
  String get todoEditorTitle => 'Edytuj todo';

  @override
  String get todoEditorHint =>
      'Jedna pozycja w wierszu. Użyj - [ ] dla nie rozpoczętych, - [~] dla w toku, - [x] dla ukończonych.';

  @override
  String get todoNeedsText => 'Dodaj tekst po poleceniu';

  @override
  String get todoNotFound => 'Brak pasującego todo';

  @override
  String get todoCleared => 'Wyczyszczono listę todo';

  @override
  String get todoNothingToCopy => 'Nie ma nic do skopiowania';

  @override
  String todoAdded(String content) {
    return 'Dodano \"$content\"';
  }

  @override
  String todoStarted(String content) {
    return 'Rozpoczęto \"$content\"';
  }

  @override
  String todoCompleted(String content) {
    return 'Ukończono \"$content\"';
  }

  @override
  String todoRemoved(String content) {
    return 'Usunięto \"$content\"';
  }

  @override
  String todoCopied(int count) {
    return 'Skopiowano $count pozycji';
  }

  @override
  String todoImported(int count) {
    return 'Zaimportowano $count pozycji';
  }

  @override
  String todoUnknownSubcommand(String name) {
    return 'Nieznane polecenie todo \"$name\"';
  }

  @override
  String get terminal => 'Terminal';

  @override
  String get ideCloseTab => 'Zamknij kartę';

  @override
  String get ideReopenClosedTab => 'Otwórz ponownie zamkniętą kartę';

  @override
  String get ideSplitEditor => 'Podziel edytor';

  @override
  String get ideSplitRight => 'Podziel w prawo';

  @override
  String get ideSplitDown => 'Podziel w dół';

  @override
  String get ideSplitLeft => 'Podziel w lewo';

  @override
  String get ideSplitUp => 'Podziel w górę';

  @override
  String get ideCloseGroup => 'Zamknij grupę';

  @override
  String get ideCloseOthers => 'Zamknij pozostałe';

  @override
  String get ideCloseToRight => 'Zamknij po prawej';

  @override
  String get ideCloseSaved => 'Zamknij zapisane';

  @override
  String get ideCloseAll => 'Zamknij wszystkie';

  @override
  String get ideSplit => 'Podziel';

  @override
  String get ideToggleSidebar => 'Przełącz panel boczny';

  @override
  String get ideNewTab => 'Otwórz edytor';

  @override
  String get ideNewTabMenu => 'Nowa karta';

  @override
  String ideReviewCodeInRepo(String repo) {
    return 'Przejrzyj kod ($repo)';
  }

  @override
  String get ideRevertConfirmTitle => 'Przywróć zmiany';

  @override
  String get ideRevertUntracked => 'Nieśledzonych plików nie można przywrócić';

  @override
  String get ideRevertFailed =>
      'Nie udało się przywrócić plików. Drzewo robocze rozmowy może być niedostępne.';

  @override
  String ideRevertSomeSkipped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count plików nie mogło zostać przywróconych',
      many: '$count plików nie mogło zostać przywróconych',
      few: '$count pliki nie mogły zostać przywrócone',
      one: '1 plik nie mógł zostać przywrócony',
    );
    return '$_temp0 (nieśledzone).';
  }

  @override
  String get ideSearchMatchCase => 'Uwzględnij wielkość liter';

  @override
  String get ideSearchWholeWord => 'Całe słowo';

  @override
  String get ideSearchRegex => 'Regex';

  @override
  String get ideSearchFilters => 'Filtry wyszukiwania';

  @override
  String get ideSearchFilesToInclude => 'Pliki do uwzględnienia';

  @override
  String get ideSearchFilesToExclude => 'Pliki do wykluczenia';

  @override
  String get ideNoOpenTabs => 'Brak otwartych kart — użyj + aby otworzyć';

  @override
  String get ideBrowserAddressHint => 'Wpisz adres lub wyszukaj';

  @override
  String get ideSimpleWebBrowser => 'Prosta przeglądarka';

  @override
  String get ideWebBrowser => 'Przeglądarka';

  @override
  String get ideBrowserEnterUrl =>
      'Wpisz adres URL na pasku adresu, aby rozpocząć przeglądanie';

  @override
  String get ideCodeServer => 'Edytor';

  @override
  String ideUnsavedChangesTitle(String fileName) {
    return 'Zapisać zmiany w $fileName?';
  }

  @override
  String get ideUnsavedChangesBody => 'Niezapisane zmiany zostaną utracone.';

  @override
  String get ideDontSave => 'Nie zapisuj';

  @override
  String get editorAutoSave => 'Autozapis';

  @override
  String get editorAutoSaveDescription =>
      'Automatycznie zapisuj zmiany w osadzonym edytorze.';

  @override
  String get editorAutoSaveOff => 'Wyłączony';

  @override
  String get editorAutoSaveAfterDelay => 'Po opóźnieniu';

  @override
  String get editorAutoSaveOnFocusChange => 'Przy zmianie fokusu';

  @override
  String get ideCodeServerUnavailable =>
      'code-server jest niedostępny na tym serwerze';

  @override
  String get ideCodeServerUnavailableHint =>
      'Zainstaluj code-server (coder/code-server) na hoście serwera, a następnie otwórz edytor ponownie.';

  @override
  String get ideCodeServerInstalling => 'Przygotowywanie edytora…';

  @override
  String get ideCodeServerOpenInBrowser => 'Otwórz edytor w przeglądarce';

  @override
  String get ideCodeServerError => 'Nie udało się otworzyć edytora';

  @override
  String get paneSuspendedCaption =>
      'Wstrzymano, aby oszczędzać zasoby — wczyta się ponownie po uaktywnieniu';

  @override
  String get ideFolderLoadFailed => 'Nie udało się wczytać tego folderu';

  @override
  String get ideFileSearchFailed => 'Nie udało się wyszukać plików';

  @override
  String get ideSearchInFiles => 'Szukaj w plikach';

  @override
  String get ideNoContentMatches => 'Brak wyników';

  @override
  String get ideSourceControlCreatePr => 'Utwórz pull request';

  @override
  String get ideSourceControlNoChanges => 'Brak zmian';

  @override
  String get noReposInConversation => 'Brak repozytoriów w tej rozmowie';

  @override
  String get ideSourceControlNoSpace =>
      'Otwórz rozmowę, aby zobaczyć jej zmiany';

  @override
  String get ideFileLoading => 'Wczytywanie…';

  @override
  String get ideFileBinary => 'Plik binarny';

  @override
  String get mcpApprovalMode => 'Zatwierdzanie narzędzi';

  @override
  String get mcpApprovalModeDescription =>
      'Które akcje narzędzi Control Center, wywoływane przez jego punkt końcowy MCP lub przez agenty, wykonują się bez pytania. Odczyty są zawsze dozwolone; wyższe poziomy wymagają potwierdzenia. Serwery w uruchomieniu podlegają polityce akcji tego uruchomienia.';

  @override
  String get mcpApprovalAlwaysAsk => 'Zawsze pytaj';

  @override
  String get mcpApprovalWrite => 'Automatycznie zatwierdzaj zapisy';

  @override
  String get mcpApprovalYolo => 'Automatycznie zatwierdzaj wszystko';

  @override
  String get mcpReconnect => 'Połącz ponownie';

  @override
  String get mcpStatusConnected => 'Połączono';

  @override
  String get mcpStatusConnecting => 'Łączenie…';

  @override
  String get mcpStatusNeedsAuth => 'Wymaga autoryzacji';

  @override
  String get mcpStatusFailed => 'Niepowodzenie';

  @override
  String get mcpStatusCircuitOpen => 'Wstrzymano';

  @override
  String get mcpStatusDisabled => 'Wyłączony';

  @override
  String get providersAndModels => 'Dostawcy i modele';

  @override
  String get providersAndModelsDescription =>
      'Lista wszystkich dostawców, z których może korzystać wbudowany agent — ustaw klucz API lub zaloguj się w przeglądarce, zobacz modele i cennik każdego połączonego dostawcy i zdecyduj, których dostawców może używać ten obszar roboczy.';

  @override
  String get syncNow => 'Synchronizuj teraz';

  @override
  String syncNowResult(int applied, int failed) {
    return 'Synchronizacja zakończona — zastosowano: $applied, niepowodzeń: $failed';
  }

  @override
  String syncNowFailed(String error) {
    return 'Synchronizacja nie powiodła się: $error';
  }

  @override
  String get denied => 'Odmówiono';

  @override
  String get allowed => 'Zezwolono';

  @override
  String allowProviderSemantic(String provider) {
    return 'Zezwól na $provider';
  }

  @override
  String enabledViaEnv(String key) {
    return 'Włączono przez $key';
  }

  @override
  String costPerMillion(String input, String output) {
    return '$input / $output na 1 mln';
  }

  @override
  String contextTokens(String tokens) {
    return '$tokens kontekstu';
  }

  @override
  String get subscriptionUsage => 'Zużycie subskrypcji';

  @override
  String get subscriptionUsageUnavailable => 'Niedostępne';

  @override
  String get subscriptionUsageExhausted => 'Limit wyczerpany';

  @override
  String get subscriptionUsageSignInRequired => 'Zaloguj się ponownie';

  @override
  String get subscriptionUsageSignInExpired =>
      'Sesja wygasła, odnowi się przy następnym uruchomieniu';

  @override
  String subscriptionUsagePercentUsed(int percent) {
    return 'wykorzystano $percent%';
  }

  @override
  String resetsIn(String duration) {
    return 'Reset za $duration';
  }

  @override
  String get feedbackHelpful => 'To było pomocne';

  @override
  String get feedbackNotHelpful => 'To nie było pomocne';

  @override
  String get modeAgent => 'Agent';

  @override
  String get modePlan => 'Plan';

  @override
  String get modeReview => 'Przegląd';

  @override
  String get modeOrchestrate => 'Orkiestracja';

  @override
  String get modeAgentDescription =>
      'Pracuje nad samym zadaniem: czyta i edytuje pliki oraz uruchamia polecenia.';

  @override
  String get modePlanDescription =>
      'Czyta i proponuje plan do zatwierdzenia. Nic nie zmienia, dopóki go nie zatwierdzisz.';

  @override
  String get modeReviewDescription =>
      'Ocenia pracę i zgłasza ustalenia. Nic nie zmienia.';

  @override
  String get modeOrchestrateDescription =>
      'Deleguje pracę rozmowom podrzędnym i nadzoruje je. Sama nie może edytować plików ani uruchamiać poleceń.';

  @override
  String get editorTheme => 'Motyw edytora';

  @override
  String get editorThemeDescription =>
      'Zaimportuj motyw kolorów VS Code, aby osadzony diff i edytor pasowały do twojego IDE.';

  @override
  String get editorThemePasteHint =>
      'Wklej zawartość pliku JSON motywu kolorów VS Code';

  @override
  String get editorThemeImported => 'Zaimportowano motyw';

  @override
  String get editorThemeInvalid => 'To nie wygląda na prawidłowy motyw VS Code';

  @override
  String get importTheme => 'Importuj motyw';

  @override
  String get clearTheme => 'Wyczyść motyw';

  @override
  String get openInDiffViewer => 'Otwórz w przeglądarce diff';

  @override
  String get shellCommand => 'Polecenie';

  @override
  String get shellOutput => 'Wyjście';

  @override
  String get revertToHere => 'Przywróć do tego miejsca';

  @override
  String get revertConfirmBody =>
      'Ukryć wiadomości po tym punkcie i wycofać zmiany plików agenta do tej tury? Możesz to cofnąć.';

  @override
  String get revert => 'Przywróć';

  @override
  String get revertedToHere => 'Przywrócono do tego miejsca';

  @override
  String get nothingToRevert => 'Nie ma nic do przywrócenia';

  @override
  String get undoRevert => 'Cofnij przywrócenie';

  @override
  String get revertUndone => 'Cofnięto przywrócenie';

  @override
  String get systemBehavior => 'Zachowanie systemu';

  @override
  String get keepAwakeTitle => 'Nie usypiaj komputera, gdy działają agenci';

  @override
  String get keepAwakeOnSubtitle =>
      'Komputer nie przejdzie w sen, gdy pracuje agent';

  @override
  String get keepAwakeOffSubtitle =>
      'Komputer może przejść w sen nawet gdy pracuje agent';

  @override
  String get spaces => 'Przestrzenie';

  @override
  String get spacesHomeDescription =>
      'Wybierz przestrzeń z listy albo utwórz nową.';

  @override
  String get noSpacesYet => 'Brak przestrzeni';

  @override
  String get newSpace => 'Nowa przestrzeń';

  @override
  String get spaceName => 'Nazwa przestrzeni';

  @override
  String get spaceReposHint => 'Repozytoria do uwzględnienia';

  @override
  String get newSpaceFolder => 'Nowy folder';

  @override
  String get folderName => 'Nazwa folderu';

  @override
  String get spaceFolderNone => 'Bez folderu';

  @override
  String get spaceFolderField => 'Folder';

  @override
  String get renameSpaceFolder => 'Zmień nazwę folderu';

  @override
  String get deleteSpaceFolder => 'Usuń folder';

  @override
  String get moveSpaceToFolder => 'Przenieś do folderu';

  @override
  String get removeSpaceFromFolder => 'Usuń z folderu';

  @override
  String get spaceFolderActions => 'Akcje folderu';

  @override
  String get deleteFolderWithSpacesWarning =>
      'Trwałe usunięcie przestrzeni usuwa ich wiadomości i drzewa robocze dla wszystkich. Tej czynności nie można cofnąć.';

  @override
  String get deleteSpacesInFolder => 'Trwale usuń przestrzenie w tym folderze';

  @override
  String get deleteFolderAndSpaces => 'Usuń folder i przestrzenie';

  @override
  String get keepSpacesInFolder =>
      'W przeciwnym razie przestrzenie pozostaną poza folderami.';

  @override
  String get noSpaceFoldersYet => 'Nie ma jeszcze folderów';

  @override
  String get spaceFolderPin => 'Przypnij folder';

  @override
  String get spaceFolderUnpin => 'Odepnij folder';

  @override
  String get spaceFolderCustomize => 'Dostosuj…';

  @override
  String get spaceFolderCustomizeTitle => 'Dostosuj folder';

  @override
  String get spaceFolderIconKindIcon => 'Ikona';

  @override
  String get spaceFolderIconKindEmoji => 'Emoji';

  @override
  String get spaceFolderIconKindMonogram => 'Monogram';

  @override
  String get spaceFolderEmojiHint => 'Wpisz lub wklej emoji';

  @override
  String get spaceFolderMonogramHint => 'Jedna do trzech liter';

  @override
  String get spaceFolderRemoveIcon => 'Usuń ikonę';

  @override
  String get spaceFolderNoIconsMatch => 'Brak pasujących ikon';

  @override
  String get spaceFolderColor => 'Kolor';

  @override
  String get spaceFolderColorNeutral => 'Domyślny';

  @override
  String get spaceFolderColorRed => 'Czerwony';

  @override
  String get spaceFolderColorOrange => 'Pomarańczowy';

  @override
  String get spaceFolderColorAmber => 'Bursztynowy';

  @override
  String get spaceFolderColorGreen => 'Zielony';

  @override
  String get spaceFolderColorTeal => 'Turkusowy';

  @override
  String get spaceFolderColorBlue => 'Niebieski';

  @override
  String get spaceFolderColorPurple => 'Fioletowy';

  @override
  String get spaceFolderColorPink => 'Różowy';

  @override
  String get spaceFolderPinnedTooltip => 'Przypięty';

  @override
  String get spaceFolderSharedTooltip => 'Udostępniony';

  @override
  String spaceFolderShareTitle(String name) {
    return 'Udostępnij folder „$name”';
  }

  @override
  String get spaceFolderShareSubtitle =>
      'Prywatny, dopóki go nie udostępnisz. Osoby, którym go udostępnisz, mogą otwierać przestrzenie w środku, o ile pozwala na to ich dostęp do repozytoriów.';

  @override
  String get spaceFolderShareWorkspaceDesc =>
      'Wszyscy w tym obszarze roboczym widzą ten folder';

  @override
  String get spaceFolderShareAddPerson => 'Dodaj osobę';

  @override
  String get spaceFolderShareRole => 'Rola';

  @override
  String get sidebarMoveUp => 'Przesuń w górę';

  @override
  String get sidebarMoveDown => 'Przesuń w dół';

  @override
  String get spaceSortTooltip => 'Sortuj przestrzenie';

  @override
  String get spaceSortSection => 'Sortuj według';

  @override
  String get spaceSortLastUserMessage => 'Ostatnia wiadomość użytkownika';

  @override
  String get spaceSortCreatedAt => 'Utworzono';

  @override
  String get spaceSortManual => 'Ręcznie';

  @override
  String get spaceFolderDenied => 'Nie możesz zmienić tego folderu.';

  @override
  String get spaceFolderLocked =>
      'Tylko osoba, która może edytować ten folder lub udostępniać przestrzeń, może ją z niego wyjąć.';

  @override
  String get spaceFolderNeedsShare =>
      'Przeniesienie tej przestrzeni zmieniłoby, kto może ją czytać. Może to zrobić tylko osoba, która może udostępnić przestrzeń.';

  @override
  String get spaceFolderActionFailed => 'Nie udało się zaktualizować folderu.';

  @override
  String get ideSourceControl => 'Kontrola źródła';

  @override
  String get stagedChanges => 'Zmiany w poczekalni';

  @override
  String get changes => 'Zmiany';

  @override
  String get stageFile => 'Do poczekalni';

  @override
  String get unstageFile => 'Z poczekalni';

  @override
  String get stageAll => 'Dodaj wszystkie zmiany do poczekalni';

  @override
  String get unstageAll => 'Wycofaj wszystkie z poczekalni';

  @override
  String get stageChangesToCommit => 'Przygotuj zmiany do commita';

  @override
  String get syncToPrHead => 'Pobierz najnowsze commity z PR';

  @override
  String get syncedToPrHead => 'Zsynchronizowano z najnowszymi commitami PR';

  @override
  String get syncPrHeadDirty =>
      'Wykonaj commit lub odrzuć zmiany przed synchronizacją';

  @override
  String get syncPrHeadFailed => 'Nie udało się zsynchronizować z HEAD PR';

  @override
  String get spaceLabel => 'Przestrzeń';

  @override
  String get keybindingNewSpace => 'Nowa przestrzeń';

  @override
  String get jumpToLatest => 'Przejdź do najnowszych';

  @override
  String get streaming => 'Strumieniowanie';

  @override
  String get newMessages => 'Nowe';

  @override
  String get copyLink => 'Kopiuj link';

  @override
  String get linkCopied => 'Skopiowano link';

  @override
  String get agentResponding => 'Agent odpowiada';

  @override
  String get agentFinished => 'Agent zakończył';

  @override
  String get providerSignOut => 'Wyloguj się';

  @override
  String get providerWaitingForDeviceCode =>
      'Czekam, aż potwierdzisz kod w przeglądarce…';

  @override
  String get providerDeviceCodeHint =>
      'Sprawdź, czy ten kod zgadza się z kodem w przeglądarce, a następnie zatwierdź.';

  @override
  String get providerPlanUsageLoading => 'Sprawdzanie użycia planu…';

  @override
  String get providerPlanUsageUnavailable => 'Ten plan nie zgłosił użycia.';

  @override
  String providerRemoveKeyConfirmTitle(String provider) {
    return 'Usunąć klucz API $provider?';
  }

  @override
  String providerRemoveKeyConfirmBody(String provider) {
    return 'Zapisany klucz zostanie usunięty i nie będzie można go ponownie wyświetlić. Agenty korzystające z modeli $provider przestaną działać, dopóki nie wkleisz nowego.';
  }

  @override
  String providerRemoveConfirmTitle(String provider) {
    return 'Usunąć $provider?';
  }

  @override
  String providerRemoveConfirmBody(String provider) {
    return 'Dostawca i zapisany klucz zostaną usunięte. Agenty przypięte do jego modeli przestaną działać.';
  }

  @override
  String get providerApiKeyHint => 'Wklej klucz API';

  @override
  String get providerApiKeyStoredHint =>
      'Wklej kolejny klucz API, aby go dodać';

  @override
  String get providerAddAnotherAccount => 'Dodaj kolejne konto';

  @override
  String get providerActiveBadge => 'Aktywny';

  @override
  String get providerSignInExpired => 'Logowanie wygasło';

  @override
  String get providerOauthAccountFallback => 'Konto OAuth';

  @override
  String get providerApiKeyFallback => 'Klucz API';

  @override
  String get providerRemoveCredentialConfirmTitle =>
      'Usunąć te dane logowania?';

  @override
  String get providerSignOutAccountConfirmTitle => 'Wylogować z tego konta?';

  @override
  String providerCredentialRemoveConfirmBody(String provider) {
    return 'Agenty korzystające z $provider przełączą się na inne klucze i konta. Gdy nie zostanie żadne, przestaną działać, dopóki nie dodasz nowego.';
  }

  @override
  String get providerBaseUrlHint => 'Bazowy URL (opcjonalnie)';

  @override
  String get addProvider => 'Dodaj dostawcę';

  @override
  String get noCustomProviders => 'Brak niestandardowych dostawców.';

  @override
  String get providerNameLabel => 'Nazwa';

  @override
  String get apiTypeLabel => 'Typ API';

  @override
  String get providerBaseUrlLabel => 'Bazowy URL';

  @override
  String get providerApiKeyOptionalHint => 'Klucz API (opcjonalnie)';

  @override
  String get dialectOpenAiCompatible => 'Zgodny z OpenAI';

  @override
  String get dialectAnthropicCompatible => 'Zgodny z Anthropic';

  @override
  String get removeProviderTooltip => 'Usuń dostawcę';

  @override
  String get providerLogInWithBrowser => 'Zaloguj przez przeglądarkę';

  @override
  String providerLoginDialogTitle(String provider) {
    return 'Zaloguj się do $provider';
  }

  @override
  String providerLoginFailed(String error) {
    return 'Logowanie nie powiodło się: $error';
  }

  @override
  String get providerWaitingForBrowser =>
      'Czekam na autoryzację w przeglądarce…';

  @override
  String get providerPasteCodeHint => 'Lub wklej kod z przeglądarki';

  @override
  String get providerCompleteLogin => 'Dokończ';

  @override
  String get providerConnectedApiKey => 'Połączono przez klucz API';

  @override
  String get providerConnectedOauth => 'Połączono';

  @override
  String providerConnectedAccount(String account) {
    return 'Połączono · $account';
  }

  @override
  String get providerLocalReady => 'Lokalny · gotowy';

  @override
  String get providerNotConnected => 'Nie połączono';

  @override
  String get preparingWorkspace => 'Przygotowywanie obszaru roboczego…';

  @override
  String provisioningRunningTasks(String repo) {
    return 'Uruchamianie zadań worktree dla $repo…';
  }

  @override
  String provisioningCloningRepo(String repo) {
    return 'Klonowanie $repo…';
  }

  @override
  String provisioningCheckingOutPr(String repo) {
    return 'Przełączanie na pull request w $repo…';
  }

  @override
  String provisioningSettingUpAgent(String agent) {
    return 'Konfigurowanie agenta $agent…';
  }

  @override
  String get workspacePrepFailed =>
      'Nie udało się przygotować obszaru roboczego';

  @override
  String get workspacePrepStopped =>
      'Zatrzymano przygotowanie obszaru roboczego';

  @override
  String get stopWorkspacePrep => 'Zatrzymaj przygotowanie';

  @override
  String get stopWorkspacePrepTooltip =>
      'Zatrzymaj przygotowanie tego obszaru roboczego';

  @override
  String get stopWorkspacePrepConfirm =>
      'Zatrzymać przygotowanie tego obszaru roboczego? Trwające klonowanie zostanie odrzucone — możesz zacząć od nowa stąd.';

  @override
  String messageWillSendWhenReady(int count) {
    return '$count message(s) will send when ready';
  }

  @override
  String get membersNav => 'Członkowie';

  @override
  String get membersSettingsDescription =>
      'Osoby z dostępem do tego obszaru roboczego: lista, zaproszenia i dziennik audytu';

  @override
  String get memberRosterLabel => 'Lista członków';

  @override
  String get memberRepoAccessAction => 'Dostęp do repozytorium';

  @override
  String memberRepoAccessTitle(String name) {
    return 'Dostęp do repozytorium: $name';
  }

  @override
  String get roleOwner => 'Właściciel';

  @override
  String get roleAdmin => 'Administrator';

  @override
  String get roleMember => 'Członek';

  @override
  String get roleViewer => 'Obserwator';

  @override
  String get roleGuest => 'Gość';

  @override
  String get removeMemberTitle => 'Usuń członka';

  @override
  String removeMemberConfirm(String name) {
    return 'Usunąć $name z tego obszaru roboczego? Natychmiast straci dostęp.';
  }

  @override
  String removeMemberDocumentsNotice(int count, String name) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$name jest jedynym właścicielem $count dokumentu. Wybierz, kto je przejmie.',
      many:
          '$name jest jedynym właścicielem $count dokumentów. Wybierz, kto je przejmie.',
      few:
          '$name jest jedynym właścicielem $count dokumentów. Wybierz, kto je przejmie.',
      one:
          '$name jest jedynym właścicielem jednego dokumentu. Wybierz, kto go przejmie.',
    );
    return '$_temp0';
  }

  @override
  String get removeMemberNewOwnerLabel => 'Nowy właściciel';

  @override
  String get removeMemberCheckFailed =>
      'Nie udało się sprawdzić, co ten członek posiada.';

  @override
  String get transferOwnershipAction => 'Przenieś własność';

  @override
  String get transferOwnershipTitle => 'Przenieś własność';

  @override
  String transferOwnershipConfirm(String name) {
    return 'Ustanowić $name właścicielem tego obszaru roboczego? Zostaniesz administratorem. Tylko właściciel może usunąć obszar roboczy lub zmienić rolę innego administratora.';
  }

  @override
  String get transferOwnershipCta => 'Przenieś';

  @override
  String get auditTrailLabel => 'Dziennik audytu autoryzacji';

  @override
  String get auditTrailDescription =>
      'Każda zgoda i odmowa, spięte łańcuchem skrótów, więc zmiana lub usunięcie wpisu jest wykrywalne.';

  @override
  String get auditVerifyChain => 'Zweryfikuj łańcuch';

  @override
  String auditChainIntact(int count) {
    return 'Chain intact — $count entries verified';
  }

  @override
  String auditChainBroken(int seq, String reason) {
    return 'Łańcuch przerwany przy wpisie $seq: $reason';
  }

  @override
  String get auditEmpty => 'Nie zarejestrowano jeszcze żadnych decyzji.';

  @override
  String get auditDenied => 'Odmowa';

  @override
  String get auditAllowed => 'Zgoda';

  @override
  String auditOnBehalfOf(String user) {
    return 'dla $user';
  }

  @override
  String get policyTemplatesLabel => 'Szablony polityki';

  @override
  String get policyTemplatesDescription =>
      'Zastosuj początkową postawę albo przenieś ją między obszarami roboczymi.';

  @override
  String get policyTemplateStrict => 'Rygorystyczny';

  @override
  String get policyTemplateBalanced => 'Zrównoważony';

  @override
  String get policyTemplatePermissive => 'Liberalny';

  @override
  String get policyTemplateApply => 'Zastosuj';

  @override
  String policyTemplateApplied(int count) {
    return 'Applied $count rules';
  }

  @override
  String get policyExport => 'Kopiuj politykę';

  @override
  String get policyExported => 'Skopiowano politykę do schowka';

  @override
  String get policyImport => 'Wklej politykę';

  @override
  String policyImported(int count) {
    return 'Imported $count rules';
  }

  @override
  String get approveAndRemember => 'Zatwierdź na 8 godzin';

  @override
  String get approveAndRememberTooltip =>
      'Zatwierdza tę akcję i przestaje pytać o podobne w tym obszarze roboczym przez 8 godzin. Wygasa samo.';

  @override
  String get unknownUserLabel => 'Nieznany użytkownik';

  @override
  String get inviteMember => 'Zaproś członka';

  @override
  String get inviteRepoAccessHeader => 'Dostęp do repozytoriów';

  @override
  String get inviteRepoAccessExplainer =>
      'Tylko zaznaczone repozytoria są udostępniane zaproszonej osobie, na wybranym poziomie. Reszta pozostaje ukryta.';

  @override
  String get grantLevelRead => 'Odczyt';

  @override
  String get grantLevelReview => 'Recenzja';

  @override
  String get grantLevelWrite => 'Zapis';

  @override
  String get inviteExpiryLabel => 'Wygasa po';

  @override
  String get expiryOneDay => '1 dzień';

  @override
  String get expirySevenDays => '7 dni';

  @override
  String get expiryThirtyDays => '30 dni';

  @override
  String get createInviteAction => 'Utwórz zaproszenie';

  @override
  String get inviteOneTimeCodeLabel => 'Kod jednorazowy';

  @override
  String get inviteCodeShownOnce =>
      'Ten kod wyświetli się tylko raz — skopiuj go teraz.';

  @override
  String get inviteLinkLabel => 'Link zapraszający';

  @override
  String get inviteRedeemHint =>
      'Przekaż kod zaproszonej osobie; ta użyje go razem z adresem URL Twojego serwera.';

  @override
  String get inviteScanQr => 'Albo zeskanuj, aby użyć';

  @override
  String get inviteLoopbackWarningTitle => 'Zaproszenie wskazuje adres lokalny';

  @override
  String get inviteLoopbackWarningBody =>
      'Współpracownicy na innych maszynach nie dotrą do tego serwera. Uruchom tunel (Ustawienia → Integracje → Udostępnij ten serwer) albo powiąż serwer z siecią, aby użytkownicy spoza tego hosta mogli się łączyć.';

  @override
  String get inviteStatusOpen => 'Otwarte';

  @override
  String get inviteStatusUsed => 'Wykorzystane';

  @override
  String get inviteStatusRevoked => 'Odwołane';

  @override
  String get inviteStatusExpired => 'Wygasłe';

  @override
  String inviteCreatedTime(String time) {
    return 'Utworzono $time';
  }

  @override
  String inviteExpiresOn(String date) {
    return 'wygasa $date';
  }

  @override
  String get noActivityYet => 'Brak aktywności';

  @override
  String get couldNotLoadMembers => 'Nie udało się wczytać członków';

  @override
  String get couldNotLoadInvites => 'Nie udało się wczytać zaproszeń';

  @override
  String get couldNotLoadActivity => 'Nie udało się wczytać aktywności';

  @override
  String get yourDevices => 'Twoje urządzenia';

  @override
  String get yourDevicesDescription =>
      'Klienci sparowani z Twoim kontem na tym serwerze.';

  @override
  String get noOwnDevices =>
      'Żadne urządzenie nie jest jeszcze sparowane z Twoim kontem';

  @override
  String get renameDeviceTitle => 'Zmień nazwę urządzenia';

  @override
  String get revokeDeviceTitle => 'Odwołaj urządzenie';

  @override
  String revokeDeviceConfirm(String label) {
    return 'Odwołać $label? Zostanie natychmiast rozłączone i straci dostęp do tego serwera.';
  }

  @override
  String devicePairedTime(String time) {
    return 'Sparowano $time';
  }

  @override
  String deviceLastSeenTime(String time) {
    return 'Ostatnio widziane $time';
  }

  @override
  String get deviceNeverSeen => 'Nigdy nie połączone';

  @override
  String get deviceAwaitingApproval => 'Oczekuje na zatwierdzenie';

  @override
  String get profileSectionLabel => 'Profil';

  @override
  String get displayNameLabel => 'Nazwa wyświetlana';

  @override
  String get emailLabel => 'Adres e-mail';

  @override
  String get gitAuthorNameLabel => 'Nazwa autora w gicie';

  @override
  String get gitAuthorEmailLabel => 'E-mail autora w gicie';

  @override
  String get profileSaved => 'Profil zapisany';

  @override
  String get presenceOnline => 'Online';

  @override
  String get presenceIdle => 'Bezczynny';

  @override
  String get presenceTyping => 'Pisze…';

  @override
  String presenceNameStatus(String name, String status) {
    return '$name — $status';
  }

  @override
  String get presenceRailLabel => 'Kto jest online';

  @override
  String presencePlusCount(int count) {
    return '+$count';
  }

  @override
  String get dndTooltipOn => 'Włącz Nie przeszkadzać';

  @override
  String get dndTooltipOff => 'Wyłącz Nie przeszkadzać';

  @override
  String get startPresenting => 'Rozpocznij prezentację';

  @override
  String get stopPresenting => 'Zakończ prezentację';

  @override
  String spotlightPresentingBanner(String name) {
    return '$name prezentuje';
  }

  @override
  String get spotlightLeave => 'Opuść';

  @override
  String typingIndicator(String name) {
    return '$name pisze…';
  }

  @override
  String get ideTabNotes => 'Notatki';

  @override
  String get ideSidebarAllViews => 'Wszystkie widoki';

  @override
  String ideSidebarAllViewsHidden(int count) {
    return 'Wszystkie widoki ($count ukryte)';
  }

  @override
  String get ideSidebarPinView => 'Przypnij do paska bocznego';

  @override
  String get ideSidebarUnpinView => 'Odepnij od paska bocznego';

  @override
  String get notesEmptyHint =>
      'Dodaj notatkę dla każdego, kto przejmie tę rozmowę…';

  @override
  String get notesEditTooltip => 'Edytuj notatkę';

  @override
  String notesUpdatedBy(String name, String time) {
    return 'Zaktualizowano przez $name · $time';
  }

  @override
  String notesEditingHint(String name) {
    return '$name edytuje';
  }

  @override
  String get notesSaveFailed => 'Nie udało się zapisać notatki';

  @override
  String get reactionAddTooltip => 'Dodaj reakcję';

  @override
  String reactionToggleTooltip(String emoji) {
    return 'Zareaguj: $emoji';
  }

  @override
  String get reactionThumbsUp => 'Kciuk w górę';

  @override
  String get reactionThumbsDown => 'Kciuk w dół';

  @override
  String get reactionLaugh => 'Śmiech';

  @override
  String get reactionHooray => 'Hurra';

  @override
  String get reactionConfused => 'Zmieszanie';

  @override
  String get reactionHeart => 'Serce';

  @override
  String get reactionRocket => 'Rakieta';

  @override
  String get reactionEyes => 'Oczy';

  @override
  String get commentReact => 'Zareaguj';

  @override
  String get commentResolveThread => 'Rozwiąż wątek';

  @override
  String get commentReopenThread => 'Otwórz wątek ponownie';

  @override
  String get commentCopyLink => 'Kopiuj link do komentarza';

  @override
  String get commentCopyMarkdown => 'Kopiuj jako Markdown';

  @override
  String get commentCopyThreadMarkdown => 'Kopiuj wątek jako Markdown';

  @override
  String get commentCopyPrompt => 'Kopiuj jako prompt';

  @override
  String get commentCopyThreadPrompt => 'Kopiuj wątek jako prompt';

  @override
  String get commentSendToAgent => 'Wyślij do agenta';

  @override
  String get commentDelete => 'Usuń komentarz';

  @override
  String get commentEdit => 'Edytuj komentarz';

  @override
  String get commentActions => 'Akcje komentarza';

  @override
  String get commentDeleteTitle => 'Usunąć ten komentarz?';

  @override
  String get commentDeleteBody => 'Zostanie usunięty z pull requesta.';

  @override
  String get commentSentToAgent => 'Wysłano do agenta';

  @override
  String get commentSendFailed =>
      'Nie udało się wysłać tego komentarza do agenta';

  @override
  String get commentDeleteFailed => 'Nie udało się usunąć tego komentarza';

  @override
  String get autonomyDialLabel => 'Autonomia';

  @override
  String get autonomyProposeOnly => 'Tylko propozycje';

  @override
  String get autonomyActWithApproval => 'Działa po zatwierdzeniu';

  @override
  String get autonomyActFreely => 'Działa swobodnie';

  @override
  String get autonomyDefaultOption => 'Domyślnie';

  @override
  String get checkerLabel => 'Kontroler';

  @override
  String get checkerNone => 'Brak';

  @override
  String get checkerCaption =>
      'Kontroler recenzuje ukończone uruchomienia innych agentów.';

  @override
  String get takeoverTooltip => 'Przejmij drzewo robocze';

  @override
  String get takeoverBannerSelf => 'Przejmij drzewo robocze tej rozmowy';

  @override
  String takeoverBannerOther(String name) {
    return 'Drzewo robocze tej rozmowy zostało przejęte przez $name';
  }

  @override
  String get handBackButton => 'Oddaj';

  @override
  String get handBackDialogTitle => 'Oddaj drzewo robocze';

  @override
  String get handBackDialogNoteHint => 'Opcjonalna notatka dla agenta…';

  @override
  String takeoverFailed(String message) {
    return 'Nie udało się przejąć: $message';
  }

  @override
  String handBackFailed(String message) {
    return 'Nie udało się oddać: $message';
  }

  @override
  String get planReject => 'Odrzuć';

  @override
  String get recentLabel => 'Ostatnie';

  @override
  String get cheatSheetTitle => 'Skróty klawiszowe';

  @override
  String get cheatSheetGlobal => 'Globalne';

  @override
  String get cheatSheetThisScreen => 'Ten ekran';

  @override
  String get cheatSheetReservedInBrowser => 'Zarezerwowane w przeglądarce';

  @override
  String get keybindingCheatSheet => 'Skróty klawiszowe';

  @override
  String get keybindingUndo => 'Cofnij';

  @override
  String get keybindingRedo => 'Ponów';

  @override
  String get undone => 'Cofnięto';

  @override
  String get redone => 'Ponowiono';

  @override
  String get undoFailed => 'Nie udało się cofnąć';

  @override
  String get undoLabelTicketEdit => 'edycja zgłoszenia';

  @override
  String get undoLabelMessageEdit => 'edycja wiadomości';

  @override
  String get undoLabelTodoStatus => 'status todo';

  @override
  String get inboxTitle => 'Skrzynka';

  @override
  String get inboxReview => 'Recenzuj';

  @override
  String get inboxOpen => 'Otwórz';

  @override
  String get inboxAllCaughtUp => 'Jesteś na bieżąco';

  @override
  String get inboxGitHubDownTitle => 'GitHub może mieć awarię';

  @override
  String inboxGitHubDownBody(String status) {
    return 'GitHub zgłasza $status, więc pull requesty mogą tu nie widnieć, choć w rzeczywistości nie są zakończone.';
  }

  @override
  String get inboxGitHubIdentityTitle =>
      'Nie udało się potwierdzić Twojego konta GitHub';

  @override
  String get inboxGitHubIdentityBody =>
      'Skrzynka jest porządkowana według tego, kim jesteś na GitHubie. Dopóki to się nie wczyta, pozostaje pusta, nawet gdy czekają na Ciebie pull requesty.';

  @override
  String get inboxSeverityBlocking => 'Zablokowane';

  @override
  String get inboxSeverityWaiting => 'Oczekujące';

  @override
  String get inboxSeverityInfo => 'Informacje';

  @override
  String get inboxSyncFailed => 'Nie udało się zsynchronizować';

  @override
  String get inboxNeedsYourAttention => 'Wymaga Twojej uwagi';

  @override
  String get inboxSectionNeedsYourReview => 'Czeka na Twoją recenzję';

  @override
  String get inboxSectionReturnedToYou => 'Zwrócone do Ciebie';

  @override
  String get inboxSectionApproved => 'Zatwierdzone';

  @override
  String get inboxSectionDrafts => 'Szkice';

  @override
  String get inboxSectionWaitingForReviewers => 'Oczekujące na recenzentów';

  @override
  String get inboxSectionMergingAndMerged => 'Scalane i ostatnio scalone';

  @override
  String get inboxSectionWaitingForAuthor => 'Oczekujące na autora';

  @override
  String get inboxColumnTitle => 'Tytuł';

  @override
  String get inboxColumnChanges => 'Zmiany';

  @override
  String get inboxColumnUpdated => 'Zaktualizowano';

  @override
  String get inboxReviewApproved => 'Zatwierdzone';

  @override
  String get inboxReviewChangesRequested => 'Zażądano zmian';

  @override
  String get inboxHeroSubtitle =>
      'Każdy pull request z Twoim udziałem, uporządkowany według tego, co dalej.';

  @override
  String inboxHeroNeedsReview(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pull requestu czeka na Twoją recenzję',
      many: '$count pull requestów czeka na Twoją recenzję',
      few: '$count pull requesty czekają na Twoją recenzję',
      one: '$count pull request czeka na Twoją recenzję',
    );
    return '$_temp0';
  }

  @override
  String inboxHeroReturnedToYou(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count wróciło do Ciebie',
      many: '$count wróciło do Ciebie',
      few: '$count wróciły do Ciebie',
      one: '$count wrócił do Ciebie',
    );
    return '$_temp0';
  }

  @override
  String get optimisticChangeReverted =>
      'Ta zmiana nie została zapisana i została wycofana';

  @override
  String get offlinePendingLabel => 'oczekuje';

  @override
  String get offlineSyncingLabel => 'synchronizacja';

  @override
  String get copyLinkLabel => 'Skopiuj link do tej strony';

  @override
  String get agentsSectionLabel => 'Agenci';

  @override
  String get fleetWorkersTitle => 'Workerzy';

  @override
  String get fleetWorkersSubtitle => 'Maszyny dostępne do uruchamiania zadań';

  @override
  String get fleetJobsTitle => 'Zadania';

  @override
  String get fleetJobsSubtitle => 'Praca rozdzielona w ramach floty';

  @override
  String get fleetNoWorkers =>
      'Nie ma jeszcze workerów — druga maszyna uruchamiająca `cc_worker --server <url>` dołącza do floty.';

  @override
  String get fleetNoJobs => 'Brak zadań.';

  @override
  String get fleetError => 'Nie udało się wczytać floty';

  @override
  String fleetCores(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count rdzenia',
      many: '$count rdzeni',
      few: '$count rdzenie',
      one: '$count rdzeń',
    );
    return '$_temp0';
  }

  @override
  String fleetHeartbeat(String time) {
    return 'Puls $time';
  }

  @override
  String get fleetNoHeartbeat => 'Brak pulsu';

  @override
  String fleetLastErrorLabel(String error) {
    return 'Ostatni błąd: $error';
  }

  @override
  String get fleetDrain => 'Opróżnij';

  @override
  String get fleetResume => 'Wznów';

  @override
  String get fleetRevoke => 'Odwołaj';

  @override
  String get fleetRemove => 'Usuń';

  @override
  String get fleetRevokeTitle => 'Odwołać workera?';

  @override
  String fleetRevokeBody(String name) {
    return 'Odwołać $name? Jego sesja zostanie zakończona, a aktywne zadania ponownie przypisane.';
  }

  @override
  String get fleetRemoveTitle => 'Usunąć workera?';

  @override
  String fleetRemoveBody(String name) {
    return 'Usunąć $name z floty? Spowoduje to usunięcie jego rekordu.';
  }

  @override
  String get fleetActionFailed => 'Działanie nie powiodło się';

  @override
  String get fleetJobUnassigned => 'Nieprzypisane';

  @override
  String fleetJobAttempts(int attempts, int max) {
    return 'próby: $attempts/$max';
  }

  @override
  String get fleetPlacementReasons => 'Decyzje umieszczania';

  @override
  String get fleetNoPlacements => 'Nie ma jeszcze decyzji umieszczania.';

  @override
  String get fleetStatusOnline => 'Online';

  @override
  String get fleetStatusDraining => 'Opróżnianie';

  @override
  String get fleetStatusOffline => 'Offline';

  @override
  String get fleetStatusIncompatible => 'Niekompatybilny';

  @override
  String get fleetStatusRevoked => 'Odwołany';

  @override
  String get fleetJobStatusQueued => 'W kolejce';

  @override
  String get fleetJobStatusRunning => 'W trakcie';

  @override
  String get fleetJobStatusSucceeded => 'Zakończone sukcesem';

  @override
  String get fleetJobStatusFailed => 'Niepowodzenie';

  @override
  String get fleetJobStatusCancelled => 'Anulowane';

  @override
  String get evalsNoSuites => 'Nie ma jeszcze zestawów ewaluacyjnych.';

  @override
  String get evalsError => 'Nie udało się wczytać ewaluacji';

  @override
  String get evalsStarterBadge => 'Startowy';

  @override
  String evalsDefaultBatch(int count) {
    return 'Domyślna partia: $count';
  }

  @override
  String get evalsRecentRuns => 'Ostatnie uruchomienia';

  @override
  String get evalsNoRuns => 'Nie ma jeszcze uruchomień.';

  @override
  String get evalsPassRate => 'Skuteczność';

  @override
  String evalsBatchTimes(int count) {
    return '× $count';
  }

  @override
  String evalsTriggeredBy(String who) {
    return 'przez: $who';
  }

  @override
  String evalsRunFinished(String rate) {
    return 'Ewaluacja zakończona — zdane: $rate';
  }

  @override
  String get evalsRunFailed => 'Nie udało się uruchomić zestawu';

  @override
  String get evalsRun => 'Uruchom';

  @override
  String get evalsStatusQueued => 'W kolejce';

  @override
  String get evalsStatusRunning => 'W trakcie';

  @override
  String get evalsStatusPassed => 'Zdane';

  @override
  String get evalsStatusFailed => 'Niezdane';

  @override
  String get bannerCalendarReconnect => 'Połącz ponownie';

  @override
  String get bannerView => 'Podgląd';

  @override
  String get soundscapeTitle => 'Pejzaże dźwiękowe';

  @override
  String get soundscapePlay => 'Odtwórz';

  @override
  String get soundscapePause => 'Pauza';

  @override
  String get soundscapeMoodLabel => 'Nastrój';

  @override
  String get soundscapeMoodFocus => 'Skupienie';

  @override
  String get soundscapeMoodRelax => 'Relaks';

  @override
  String get soundscapeMoodSleep => 'Sen';

  @override
  String get soundscapeMoodRise => 'Wzlot';

  @override
  String get soundscapeVolumeLabel => 'Głośność';

  @override
  String get soundscapeTuneLabel => 'Strojenie';

  @override
  String get soundscapeTuneMellow => 'Aksamitny';

  @override
  String get soundscapeTuneBright => 'Jasny';

  @override
  String get soundscapeTuneEnergetic => 'Energetyczny';

  @override
  String get soundscapeTuneSpacy => 'Kosmiczny';

  @override
  String get soundscapeTuneResetHint => 'Kliknij dwukrotnie, aby zresetować';

  @override
  String get soundscapeSceneLabel => 'Teraz odtwarzane';

  @override
  String get soundscapeSceneLoading => 'Strojenie tła…';

  @override
  String soundscapeTemperature(int degrees) {
    return '$degrees°C';
  }

  @override
  String get soundscapeLocationLabel => 'Lokalizacja';

  @override
  String get soundscapeLocationDetecting => 'Wykrywanie lokalizacji…';

  @override
  String get soundscapeLocationAutoNote =>
      'Lokalizacja pochodzi z tego urządzenia.';

  @override
  String get soundscapeRefreshWeather => 'Odśwież pogodę';

  @override
  String get soundscapeAutoStartLabel => 'Startuj w trybie skupienia';

  @override
  String get soundscapeAutoStartDescription =>
      'Odtwarzaj pejzaż dźwiękowy automatycznie przy rozpoczynaniu sesji skupienia.';

  @override
  String get soundscapeReturnToApp => 'Wróć do aplikacji';

  @override
  String get soundscapePopOut => 'Odtwarzacz w osobnym oknie';

  @override
  String get discussion => 'Dyskusja';

  @override
  String get chat => 'Czat';

  @override
  String get saving => 'Zapisywanie…';

  @override
  String get saved => 'Zapisano';

  @override
  String get saveFailed => 'Nie udało się zapisać';

  @override
  String get commitAndPush => 'Commit i push';

  @override
  String get commit => 'Commit';

  @override
  String get commitAmend => 'Commit (amend)';

  @override
  String get commitAndSync => 'Commit i synchronizacja';

  @override
  String get scmSyncChanges => 'Synchronizuj zmiany';

  @override
  String get scmPublishBranch => 'Opublikuj gałąź';

  @override
  String get scmSyncFailed => 'Synchronizacja nie powiodła się';

  @override
  String get scmSyncDirty =>
      'Zrób commit lub odrzuć zmiany przed synchronizacją';

  @override
  String get scmSynced => 'Zsynchronizowano';

  @override
  String get scmPushRefused => 'Push został odrzucony';

  @override
  String get scmPulledPushRefused => 'Pobrano, ale push został odrzucony';

  @override
  String get scmPushRefusedHint =>
      'Zdalne repozytorium lub hook odrzucił aktualizację';

  @override
  String get scmSelectBranch => 'Wybierz gałąź do przełączenia';

  @override
  String get scmCreateBranch => 'Utwórz nową gałąź…';

  @override
  String get scmCreateBranchFrom => 'Utwórz nową gałąź z…';

  @override
  String get scmCheckoutDetached => 'Przełącz na oderwany HEAD…';

  @override
  String get scmBranchName => 'Nazwa gałęzi';

  @override
  String get scmCreateBranchTitle => 'Utwórz gałąź';

  @override
  String scmFromRef(String ref) {
    return 'Z ⁨$ref⁩';
  }

  @override
  String get scmCheckoutFailed => 'Nie udało się przełączyć gałęzi';

  @override
  String get scmCheckoutDirty =>
      'Zatwierdź lub odrzuć zmiany przed przełączeniem gałęzi';

  @override
  String scmSwitchedToBranch(String branch) {
    return 'Przełączono na ⁨$branch⁩';
  }

  @override
  String scmDetachedAt(String ref) {
    return 'Oderwano przy ⁨$ref⁩';
  }

  @override
  String get scmDetachedHead => 'Oderwany HEAD';

  @override
  String get scmNoBranches => 'Brak pasujących gałęzi';

  @override
  String get scmBranches => 'Gałęzie';

  @override
  String get scmRemoteBranches => 'Gałęzie zdalne';

  @override
  String get scmTags => 'Tagi';

  @override
  String get scmPickStartPoint => 'Wybierz punkt startowy';

  @override
  String get scmSwitchBranch => 'Przełącz gałąź';

  @override
  String get scmPullConflictTitle => 'Pobranie spowodowałoby konflikt';

  @override
  String scmPullConflictBody(int count, String branch) {
    return 'Pobranie $count commitów do ⁨$branch⁩ kolidowałoby z pracą w tej kopii.';
  }

  @override
  String get scmAskAi => 'Poproś AI';

  @override
  String scmResolveConflictPrompt(String branch, String repo, int count) {
    return 'Pobierz ⁨$branch⁩ w ⁨$repo⁩. Gałąź jest $count commitów za upstreamem, a pobranie koliduje z lokalną pracą. Rozwiąż konflikty i dokończ pobieranie.';
  }

  @override
  String commitMessageOnBranch(String shortcut, String branch) {
    return 'Wiadomość ($shortcut, aby zrobić commit na „$branch”)';
  }

  @override
  String get committed => 'Utworzono commit';

  @override
  String get commitAmended => 'Poprawiono commit';

  @override
  String get commitFailed => 'Nie udało się utworzyć commita';

  @override
  String get moreCommitActions => 'Więcej działań na commitach';

  @override
  String get sourceControl => 'Kontrola wersji';

  @override
  String get openInEditor => 'Otwórz w edytorze';

  @override
  String get regexTesterTitle => 'Przetestuj wyrażenie regularne';

  @override
  String get regexTesterHint => 'Wpisz przykład';

  @override
  String get regexMatch => 'Dopasowanie';

  @override
  String get regexNoMatch => 'Brak dopasowania';

  @override
  String get regexInvalidPattern => 'Nieprawidłowy wzorzec';

  @override
  String get symbolLookupNone =>
      'Brak definicji w indeksie ani w tym pull requeście';

  @override
  String get symbolLookupInDiff => 'Znaleziono w tym pull requeście';

  @override
  String get symbolLookupFromBase =>
      'Z bazowego checkoutu — worktree tego PR nie jest jeszcze zindeksowane';

  @override
  String get symbolImplementations => 'Implementacje';

  @override
  String symbolCallersCount(int count) {
    return '$count wywołań';
  }

  @override
  String get commitMessageHint => 'Komunikat commita';

  @override
  String get pushedToPr => 'Wypchnięto do PR';

  @override
  String get pushFailed => 'Nie udało się wypchnąć';

  @override
  String get reviewFindings => 'Ustalenia';

  @override
  String get treeLabel => 'Drzewo';

  @override
  String get diffViewSettings => 'Ustawienia widoku diffu';

  @override
  String get splitViewLabel => 'Podzielony';

  @override
  String get unifiedViewLabel => 'Ujednolicony';

  @override
  String get wrapLines => 'Zawijaj wiersze';

  @override
  String get shiftClickSelectRange => 'Kliknij z Shiftem, aby wybrać zakres';

  @override
  String diffFilesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pliku',
      many: '$count plików',
      few: '$count pliki',
      one: '$count plik',
    );
    return '$_temp0';
  }

  @override
  String prComplexityLoc(String loc) {
    return '$loc LOC';
  }

  @override
  String prComplexityTooltipSmall(String files, int minutes) {
    return 'Mały PR — $files, ok. $minutes min recenzji';
  }

  @override
  String prComplexityTooltipMedium(String files, int minutes) {
    return 'Średni PR — $files, zarezerwuj ok. $minutes min na recenzję';
  }

  @override
  String prComplexityTooltipLarge(String files) {
    return 'Duży PR — $files, rozważ podział przed recenzją';
  }

  @override
  String get searchInFiles => 'Szukaj w plikach';

  @override
  String get showFileList => 'Pokaż listę plików';

  @override
  String get searchInFilesHintField => 'Szukaj w plikach…';

  @override
  String get searchInFilesHint => 'Przeszukaj pliki pull requesta';

  @override
  String get searchInWholeRepo => 'Szukaj w całym repozytorium';

  @override
  String get searchInThisPullRequest => 'Szukaj w tym pull requeście';

  @override
  String get searchNoResults => 'Brak wyników';

  @override
  String searchResultsCount(int count, int files) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count wyniku',
      many: '$count wyników',
      few: '$count wyniki',
      one: '$count wynik',
    );
    String _temp1 = intl.Intl.pluralLogic(
      files,
      locale: localeName,
      other: '$files pliku',
      many: '$files plikach',
      few: '$files plikach',
      one: '$files pliku',
    );
    return '$_temp0 w $_temp1';
  }

  @override
  String get discardChangesTitle => 'Odrzucić zmiany?';

  @override
  String discardChangesMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pliku',
      many: '$count plików',
      few: '$count pliki',
      one: '$count plik',
    );
    return 'Odrzucić $_temp0 do HEAD? Tej operacji nie można cofnąć.';
  }

  @override
  String get discardAll => 'Odrzuć wszystko';

  @override
  String get discardFailed => 'Nie udało się odrzucić zmian';

  @override
  String discardedFiles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pliku',
      many: '$count plików',
      few: '$count pliki',
      one: '$count plik',
    );
    return 'Odrzucono $_temp0';
  }

  @override
  String discardedWithSkipped(int reverted, int skipped) {
    String _temp0 = intl.Intl.pluralLogic(
      reverted,
      locale: localeName,
      other: '$reverted pliku',
      many: '$reverted plików',
      few: '$reverted pliki',
      one: '$reverted plik',
    );
    return 'Odrzucono $_temp0; pominięto $skipped (nieśledzone)';
  }

  @override
  String get prWorktreeUnavailable => 'Obszar roboczy nie jest gotowy';

  @override
  String get prWorktreeUnavailableHint =>
      'Przygotowanie plików pull requesta nie powiodło się. Otwórz pull request ponownie, aby spróbować jeszcze raz.';

  @override
  String get timestampRelativeLabel => 'Względny';

  @override
  String get timestampRawLabel => 'Znacznik czasu';

  @override
  String get previewDeployment => 'Wdrożenie podglądowe';

  @override
  String previewDeploymentTab(String site) {
    return 'Podgląd: $site';
  }

  @override
  String get askForReview => 'Poproś o recenzję…';

  @override
  String get closePrsConfirmTitle => 'Zamknąć pull requesty?';

  @override
  String closePrsConfirmBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Zamknąć $count pull requesta?',
      many: 'Zamknąć $count pull requestów?',
      few: 'Zamknąć $count pull requesty?',
      one: 'Zamknąć $count pull request?',
    );
    return '$_temp0';
  }

  @override
  String closedCountPrs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Zamknięto $count pull requesta',
      many: 'Zamknięto $count pull requestów',
      few: 'Zamknięto $count pull requesty',
      one: 'Zamknięto $count pull request',
    );
    return '$_temp0';
  }

  @override
  String assignedCountPrs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Przypisano $count pull requesta',
      many: 'Przypisano $count pull requestów',
      few: 'Przypisano $count pull requesty',
      one: 'Przypisano $count pull request',
    );
    return '$_temp0';
  }

  @override
  String requestedReviewCountPrs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Poproszono o recenzję $count pull requestu',
      many: 'Poproszono o recenzję $count pull requestów',
      few: 'Poproszono o recenzję $count pull requestów',
      one: 'Poproszono o recenzję $count pull requesta',
    );
    return '$_temp0';
  }

  @override
  String bulkActionPartialFailure(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count działania nie powiodło się',
      many: '$count działań nie powiodło się',
      few: '$count działania nie powiodły się',
      one: '$count działanie nie powiodło się',
    );
    return '$_temp0';
  }

  @override
  String get diagram => 'Diagram';

  @override
  String get diagramViewSource => 'Pokaż źródło';

  @override
  String get diagramHideSource => 'Ukryj źródło';

  @override
  String diagramPreviewUnavailable(String reason) {
    return 'Podgląd diagramu niedostępny ($reason)';
  }

  @override
  String get planUnavailable => 'Plan niedostępny';

  @override
  String planStepCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kroku',
      many: '$count kroków',
      few: '$count kroki',
      one: '$count krok',
    );
    return '$_temp0';
  }

  @override
  String get planApproveAndRun => 'Zatwierdź i uruchom';

  @override
  String get planStatusProposed => 'Plan';

  @override
  String get planStatusApproved => 'Plan zatwierdzony';

  @override
  String get planStatusRejected => 'Plan odrzucony';

  @override
  String get planStatusSuperseded => 'Plan zastąpiony';

  @override
  String planRevisionLabel(int revision) {
    return 'Wersja $revision';
  }

  @override
  String get planOpen => 'Otwórz plan';

  @override
  String get planTabTitle => 'Plan';

  @override
  String get planRefineTitle => 'Popraw plan';

  @override
  String get planRefineHint => 'Co powinno się zmienić?';

  @override
  String get planRejectTitle => 'Odrzuć plan';

  @override
  String get planRejectReasonHint => 'Dlaczego? (opcjonalnie)';

  @override
  String get planStepsHeading => 'Kroki';

  @override
  String get planClarificationsHeading => 'Wyjaśnienia';

  @override
  String planDependsOn(String steps) {
    return 'Zależy od $steps';
  }

  @override
  String get modeDegraded => 'Ograniczony';

  @override
  String modeDegradedTooltip(String mode, String adapter) {
    return 'Tryb $mode na $adapter opiera się tylko na piaskownicy; własne narzędzia plikowe agenta nie są przechwytywane.';
  }

  @override
  String get artifactUnavailable => 'Artefakt niedostępny';

  @override
  String artifactRevisionLabel(int count) {
    return 'Wersje: $count';
  }

  @override
  String get artifactShowMore => 'Pokaż więcej';

  @override
  String get artifactShowLess => 'Pokaż mniej';

  @override
  String get artifactCopy => 'Skopiuj';

  @override
  String get artifactCopied => 'Skopiowano artefakt';

  @override
  String get artifactsTabLabel => 'Artefakty';

  @override
  String get ideTabMemory => 'Pamięć';

  @override
  String get spaceMemoryEmptyTitle => 'Ta przestrzeń nie ma jeszcze pamięci';

  @override
  String get spaceMemoryEmptyBody =>
      'Każde uruchomienie w tej przestrzeni czyta swoją pamięć przed startem. Zapisz decyzje, konwencje i to, gdzie co się znajduje, oraz załącz zgłoszenia i dokumenty, które mają znaczenie.';

  @override
  String get spaceMemoryEmptyReadOnly =>
      'Każde uruchomienie w tej przestrzeni czyta swoją pamięć przed startem. Nikt jeszcze jej nie napisał.';

  @override
  String get spaceMemoryWrite => 'Napisz pamięć';

  @override
  String get spaceMemoryEdit => 'Edytuj';

  @override
  String get spaceMemoryEditorHint =>
      'Decyzje, konwencje, gdzie co się znajduje, otwarte pytania…';

  @override
  String spaceMemoryUpdatedBy(String name, String time) {
    return 'Zaktualizowane przez $name $time';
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
      other: '$countString z $limitString znaków',
      many: '$countString z $limitString znaków',
      few: '$countString z $limitString znaków',
      one: '$countString z $limitString znaku',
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
          '$overString znaków ponad limit. Trzymaj pamięć krótką i załącz dokument dla dłuższych materiałów.',
      many:
          '$overString znaków ponad limit. Trzymaj pamięć krótką i załącz dokument dla dłuższych materiałów.',
      few:
          '$overString znaki ponad limit. Trzymaj pamięć krótką i załącz dokument dla dłuższych materiałów.',
      one:
          '$overString znak ponad limit. Trzymaj pamięć krótką i załącz dokument dla dłuższych materiałów.',
    );
    return '$_temp0';
  }

  @override
  String get spaceMemoryReadOnly =>
      'Możesz czytać tę pamięć, ale nie możesz jej zmieniać.';

  @override
  String get spaceMemoryConflictTitle => 'Pamięć zmieniła się podczas edycji';

  @override
  String get spaceMemoryConflictBody =>
      'Porównaj zapisaną wersję ze swoim szkicem, a następnie wczytaj zapisaną wersję albo zapisz swój szkic na jej miejscu.';

  @override
  String get spaceMemoryConflictLatest => 'Zapisana wersja';

  @override
  String get spaceMemoryConflictDraft => 'Twój szkic';

  @override
  String get spaceMemoryConflictReload => 'Wczytaj zapisaną wersję';

  @override
  String get spaceMemoryConflictOverwrite => 'Zapisz mój szkic zamiast niej';

  @override
  String get spaceMemoryAttachmentsTitle => 'Załączone';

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
      'Załącz zgłoszenia i dokumenty, o których każde uruchomienie w tej przestrzeni powinno wiedzieć.';

  @override
  String get spaceMemoryAttach => 'Załącz';

  @override
  String spaceMemoryAttachmentsFull(int limit) {
    final intl.NumberFormat limitNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String limitString = limitNumberFormat.format(limit);

    String _temp0 = intl.Intl.pluralLogic(
      limit,
      locale: localeName,
      other:
          'Pamięć może mieć najwyżej $limitString załączników. Usuń jeden, aby załączyć inny.',
      many:
          'Pamięć może mieć najwyżej $limitString załączników. Usuń jeden, aby załączyć inny.',
      few:
          'Pamięć może mieć najwyżej $limitString załączniki. Usuń jeden, aby załączyć inny.',
      one: 'Pamięć może mieć najwyżej 1 załącznik. Usuń go, aby załączyć inny.',
    );
    return '$_temp0';
  }

  @override
  String get spaceMemoryAttachmentNotReadable => 'Niedostępne dla ciebie';

  @override
  String get spaceMemoryAttachmentMissing => 'Usunięte albo w koszu';

  @override
  String get spaceMemoryKindTicket => 'Zgłoszenie';

  @override
  String get spaceMemoryKindDocument => 'Dokument';

  @override
  String spaceMemoryAttachmentLabel(String title, String state) {
    return '$title · $state';
  }

  @override
  String get spaceMemoryPickerTitle => 'Załącz do pamięci przestrzeni';

  @override
  String get spaceMemoryPickerSearch => 'Szukaj zgłoszeń i dokumentów';

  @override
  String get spaceMemoryPickerTickets => 'Zgłoszenia';

  @override
  String get spaceMemoryPickerDocuments => 'Dokumenty';

  @override
  String get spaceMemoryPickerNoMatches => 'Nic nie pasuje';

  @override
  String get spaceMemoryPickerAttached => 'Załączone';

  @override
  String get spaceMemoryRefusalConflict =>
      'Pamięć zmieniła się od czasu, gdy ją otworzyłeś. Wczytaj zapisaną wersję i spróbuj ponownie.';

  @override
  String get spaceMemoryRefusalTooLong =>
      'Pamięć jest za długa. Trzymaj ją krótko i załącz dokument dla dłuższych materiałów.';

  @override
  String get spaceMemoryRefusalAttachmentsFull =>
      'Pamięć ma już tyle załączników, ile może mieć. Najpierw usuń jeden.';

  @override
  String get artifactsEmptyTitle => 'Nie ma jeszcze artefaktów';

  @override
  String get artifactsEmptyBody =>
      'Gdy agent opublikuje tu tabelę, wykres lub diagram, pojawi się na tej liście.';

  @override
  String get artifactRevisionPickerLabel => 'Wersja';

  @override
  String get artifactRestoreRevision => 'Przywróć tę wersję';

  @override
  String get artifactOpenInTab => 'Otwórz w karcie';

  @override
  String get artifactTitleFallback => 'Artefakt';

  @override
  String get providerGenerationLabel => 'Domyślne parametry generowania';

  @override
  String get providerGenerationHint =>
      'Zostaw pole puste, aby użyć domyślnej wartości punktu końcowego. Modele publikują własne limity wyjścia i przepisy próbkowania; serwowanie ich przy innych wartościach może pogorszyć jakość.';

  @override
  String get providerMaxTokensLabel => 'Maks. tokenów wyjściowych';

  @override
  String get addModel => 'Dodaj model';

  @override
  String get modelListTitle => 'Lista modeli';

  @override
  String get railProvidersGroup => 'Dostawcy';

  @override
  String get railCustomProvidersGroup => 'Dostawcy własni';

  @override
  String get editModelSettings => 'Edytuj ustawienia modelu';

  @override
  String get modelIdLabel => 'Identyfikator modelu';

  @override
  String get modelIdImmutableHint =>
      'Identyfikator serwowany przez punkt końcowy; ustalany raz przy wpisaniu na listę.';

  @override
  String get contextWindowLabel => 'Okno kontekstu';

  @override
  String get inputTypesLabel => 'Typy wejścia';

  @override
  String get outputTypesLabel => 'Typy wyjścia';

  @override
  String get modalityText => 'Tekst';

  @override
  String get modalityImage => 'Obraz';

  @override
  String get modalityAudio => 'Audio';

  @override
  String get modalityVideo => 'Wideo';

  @override
  String get modalityPdf => 'PDF';

  @override
  String get modelOverrideReset => 'Przywróć automatyczny';

  @override
  String get modelOverrideEdited => 'Zmienione';

  @override
  String get manualModelBadge => 'Dodany ręcznie';

  @override
  String get modelIdRequired => 'Podaj identyfikator modelu.';

  @override
  String get modelTokensInvalid => 'Podaj dodatnią liczbę całkowitą tokenów.';

  @override
  String get removeModelAction => 'Usuń model';

  @override
  String removeModelConfirmTitle(String model) {
    return 'Usunąć $model?';
  }

  @override
  String get removeModelConfirmBody =>
      'Model znika z listy, a agenci przypięci do niego przestają działać. Dostawca nie jest dotknięty.';

  @override
  String get addModelProviderTitle => 'Dodaj dostawcę modeli';

  @override
  String get addModelProviderDescription =>
      'Skonfiguruj własny punkt końcowy API i jego modele.';

  @override
  String get modelListEmptyHint =>
      'Brak skonfigurowanych modeli. Dodaj model, aby używać go na czacie.';

  @override
  String get addProviderModelsHint =>
      'Modele są pobierane na żywo, gdy punkt końcowy odpowie. Dodaj ręcznie tylko wtedy, gdy nie może on wylistować własnych.';

  @override
  String get providerTemperatureLabel => 'Temperatura';

  @override
  String get providerTopPLabel => 'Top-p';

  @override
  String get providerTopKLabel => 'Top-k';

  @override
  String get providerGenerationSaved =>
      'Zapisano domyślne parametry generowania';

  @override
  String get providerGenerationInvalid =>
      'Sprawdź wartości: maks. tokeny wyjściowe i top-k muszą być dodatnie, temperatura 0–2, top-p 0–1.';

  @override
  String get providerGenerationOverridden => 'Nadpisane';

  @override
  String get branchNotPushed => 'niewypchnięty';

  @override
  String branchNotOnRemote(String branch) {
    return '„$branch” istnieje tylko w tej rozmowie';
  }

  @override
  String get branchNotOnRemoteHint =>
      'GitHub nigdy nie widział tej gałęzi, więc pull request nie może jej jeszcze użyć. Opublikowanie wypycha commity już obecne w drzewie roboczym — niezcommitowane zmiany zostają nietknięte.';

  @override
  String get publishBranch => 'Opublikuj gałąź';

  @override
  String branchPublished(String branch) {
    return 'Opublikowano „$branch” do origin';
  }

  @override
  String branchPublishedWithUncommitted(int count) {
    return 'Gałąź opublikowana. Nie uwzględniono niezcommitowanych zmian: $count.';
  }

  @override
  String get composePrLoadingBranches => 'Wczytywanie gałęzi z GitHuba…';

  @override
  String get composePrBranchesFailed =>
      'Nie udało się wczytać gałęzi z GitHuba. Wpisz nazwę gałęzi albo sprawdź połączenie z GitHubem.';

  @override
  String get composePrSubtitleFromSpace =>
      'Z gałęzi tej rozmowy — najpierw ją opublikuj, jeśli GitHub jej nie widział';

  @override
  String get obsTabInsights => 'Analizy';

  @override
  String get obsTabLive => 'Na żywo';

  @override
  String get obsTabQuality => 'Jakość';

  @override
  String get obsTabUsage => 'Użycie';

  @override
  String get obsUsageTotalTokens => 'Tokeny łącznie';

  @override
  String get obsUsagePeakTokens => 'Szczyt tokenów';

  @override
  String get obsUsageLongestSession => 'Najdłuższa sesja';

  @override
  String get obsUsageCurrentStreak => 'Obecna seria';

  @override
  String get obsUsageLongestStreak => 'Najdłuższa seria';

  @override
  String obsUsageDayCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dnia',
      many: '$count dni',
      few: '$count dni',
      one: '$count dzień',
      zero: '0 dni',
    );
    return '$_temp0';
  }

  @override
  String get obsUsageTokenActivity => 'Aktywność tokenowa';

  @override
  String get obsUsageActivityModeLabel => 'Tryb aktywności tokenowej';

  @override
  String get obsUsageModeDaily => 'Dziennie';

  @override
  String get obsUsageModeWeekly => 'Tygodniowo';

  @override
  String get obsUsageModeCumulative => 'Narastająco';

  @override
  String get obsUsageTimeRange => 'Zakres czasu';

  @override
  String get obsUsageTrendTitle => 'Dzienny trend tokenów';

  @override
  String get obsUsageModelUsage => 'Użycie modeli';

  @override
  String get obsUsageTokensLabel => 'tokeny';

  @override
  String get obsUsageNoActivity => 'Nie zarejestrowano jeszcze użycia tokenów';

  @override
  String get obsUsageOtherModels => 'Inne';

  @override
  String obsUsageCellReadout(String date, String tokens) {
    return '$date · tokeny: $tokens';
  }

  @override
  String obsUsageActivitySummary(
    String start,
    String end,
    int activeDays,
    String peak,
  ) {
    return 'Aktywność tokenowa od $start do $end. Aktywne dni: $activeDays. Najbardziej obciążony dzień: $peak tokenów.';
  }

  @override
  String get obsScreenSubtitle =>
      'Kontrola agentów na żywo, rozliczanie kosztów, limity i sygnały jakości';

  @override
  String get obsRangeLast24h => 'Ostatnie 24 godziny';

  @override
  String get obsRangeLast7d => 'Ostatnie 7 dni';

  @override
  String get obsRangeLast30d => 'Ostatnie 30 dni';

  @override
  String get obsRangeAll => 'Cały okres';

  @override
  String get obsAddFilter => 'Dodaj filtr';

  @override
  String get obsFilterModel => 'Model';

  @override
  String get obsFilterStatus => 'Status';

  @override
  String get obsFilterRole => 'Rola';

  @override
  String get obsKpiTotalRuns => 'Uruchomienia łącznie';

  @override
  String get obsKpiTotalCost => 'Koszt łącznie';

  @override
  String get obsKpiErrorRate => 'Współczynnik błędów';

  @override
  String get obsKpiCacheRate => 'Trafność cache';

  @override
  String get obsKpiTokensPerSec => 'Tokeny / s';

  @override
  String get obsKpiAvgLatency => 'Średnie opóźnienie';

  @override
  String get obsKpiTtft => 'Czas do pierwszego tokena';

  @override
  String obsDeltaVsPrevious(String delta) {
    return '$delta względem poprzedniego okresu';
  }

  @override
  String get obsChartActivity => 'Aktywność';

  @override
  String get obsChartCost => 'Koszt w czasie';

  @override
  String get obsLegendRuns => 'Uruchomienia';

  @override
  String get obsLegendErrors => 'Błędy';

  @override
  String get obsAgentsTitle => 'Agenci';

  @override
  String get obsShowFewerConversations => 'Pokaż mniej';

  @override
  String get obsConversationsTitle => 'Rozmowy';

  @override
  String obsShowAllConversations(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Pokaż wszystkie $count rozmów',
      many: 'Pokaż wszystkie $count rozmów',
      few: 'Pokaż wszystkie $count rozmowy',
      one: 'Pokaż 1 rozmowę',
    );
    return '$_temp0';
  }

  @override
  String get obsColConversation => 'Rozmowa';

  @override
  String get obsFilterConversation => 'Rozmowa';

  @override
  String get obsRunsTitle => 'Uruchomienia';

  @override
  String get obsNoRunsInRange => 'Brak uruchomień w tym zakresie';

  @override
  String get obsColTime => 'Czas';

  @override
  String get obsColAgent => 'Agent';

  @override
  String get obsColStatus => 'Status';

  @override
  String get obsColModel => 'Model';

  @override
  String get obsColDuration => 'Czas trwania';

  @override
  String get obsColTokens => 'Tokeny';

  @override
  String get obsColCost => 'Koszt';

  @override
  String get obsColErrors => 'Błędy';

  @override
  String get obsColRuns => 'Uruchomienia';

  @override
  String get obsColAvgLatency => 'Średnie opóźnienie';

  @override
  String get obsColLastActive => 'Ostatnia aktywność';

  @override
  String get obsStatusPending => 'Oczekuje';

  @override
  String get obsStatusRunning => 'W trakcie';

  @override
  String get obsStatusCompleted => 'Zakończone';

  @override
  String get obsStatusError => 'Błąd';

  @override
  String get obsRosterEmpty => 'Nie ma jeszcze agentów';

  @override
  String get obsRosterEmptyDescription =>
      'Wyślij agenta, a pojawi się tu na żywo — status, bieżące narzędzie, tokeny, koszt.';

  @override
  String get obsKillAgent => 'Ubij agenta';

  @override
  String get obsRosterTokensLabel => 'tok';

  @override
  String get obsCostByRoleTitle => 'Koszt według roli';

  @override
  String get obsCostByRoleSubtitle =>
      'Na co wydaje ten obszar roboczy, według ról agentów';

  @override
  String get obsRoleMain => 'Główny';

  @override
  String get obsRoleSubagents => 'Podagenci';

  @override
  String obsRoleSplitCaption(String main, String sub) {
    return 'Główne: $main · podagenci: $sub';
  }

  @override
  String get obsTotal => 'Łącznie';

  @override
  String get obsTokenModelTitle => 'Model tokenowy (5 osi)';

  @override
  String get obsTokenModelSubtitle =>
      'Każdy token wydany przez ten obszar roboczy, według osi';

  @override
  String get obsAxisInput => 'Wejście';

  @override
  String get obsAxisOutput => 'Wyjście';

  @override
  String get obsAxisReasoning => 'Rozumowanie';

  @override
  String get obsAxisCacheRead => 'Odczyt cache';

  @override
  String get obsAxisCacheWrite => 'Zapis cache';

  @override
  String get obsTotalTokens => 'Tokeny łącznie';

  @override
  String get obsCacheDiscountNote =>
      'Tokeny odczytane z cache są rozliczane ze zniżką, więc kosztują znacznie mniej niż ta sama objętość świeżego wejścia.';

  @override
  String get obsByModelTitle => 'Według modelu';

  @override
  String get obsByModelSubtitle => 'Użycie tokenów i kosztów według modelu';

  @override
  String get obsNoModelUsage => 'Nie zarejestrowano jeszcze użycia modeli.';

  @override
  String obsRunCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count uruchomienia',
      many: '$count uruchomień',
      few: '$count uruchomienia',
      one: '$count uruchomienie',
    );
    return '$_temp0';
  }

  @override
  String get obsPerRunTitle => 'Na uruchomienie';

  @override
  String get obsPerRunSubtitle => 'Typowy koszt tokenowy jednego uruchomienia';

  @override
  String get obsMedianRunTokens => 'Mediana tokenów na uruchomienie';

  @override
  String get obsMedianRunTokensSub =>
      'Wartość środkowa ze wszystkich uruchomień';

  @override
  String get obsRunsInWorkspace => 'W tym obszarze roboczym';

  @override
  String get obsCostShare => 'Udział w kosztach';

  @override
  String get obsQuotaConfiguredLimits => 'Skonfigurowane limity';

  @override
  String get obsQuotaConfiguredLimitsSubtitle =>
      'Użycie względem ustawionych progów, najgorszy status pierwszy.';

  @override
  String get obsQuotaAddLimit => 'Dodaj limit';

  @override
  String get obsQuotaNoLimits =>
      'Nie skonfigurowano jeszcze limitów — dodaj jeden, aby śledzić użycie względem progu.';

  @override
  String obsQuotaRemoveSemantic(String title) {
    return 'Usuń limit: $title';
  }

  @override
  String obsQuotaResetDetail(String duration, String status) {
    return 'Reset za $duration · $status';
  }

  @override
  String get obsQuotaUsageWindows => 'Okna użycia';

  @override
  String get obsQuotaUsageWindowsSubtitle =>
      'Zaobserwowane użycie u wszystkich dostawców, bez progu.';

  @override
  String get obsQuotaNoUsage => 'Nie zarejestrowano jeszcze użycia.';

  @override
  String get obsQuotaTokensUsed => 'Użyte tokeny';

  @override
  String get obsQuotaRequests => 'Zapytania';

  @override
  String get obsQuotaUnitTokens => 'tokeny';

  @override
  String get obsQuotaUnitRequests => 'zapytania';

  @override
  String get obsQuotaUnitCost => 'koszt';

  @override
  String get obsQuotaAddLimitTitle => 'Dodaj limit';

  @override
  String get obsQuotaProviderLabel => 'Dostawca';

  @override
  String get obsQuotaWindowLabel => 'Okno';

  @override
  String get obsQuotaUnitLabel => 'Jednostka';

  @override
  String obsQuotaLimitLabel(String unit) {
    return 'Limit ($unit)';
  }

  @override
  String get obsQuotaCentsHint => 'W centach amerykańskich (500 = 5,00 USD).';

  @override
  String get obsQuotaStatusOk => 'OK';

  @override
  String get obsQuotaStatusWarning => 'Ostrzeżenie';

  @override
  String get obsQuotaStatusExhausted => 'Wyczerpany';

  @override
  String get obsQuotaStatusUnknown => 'Nieznany';

  @override
  String get obsGoalNoActiveTitle => 'Brak aktywnego celu';

  @override
  String get obsGoalNoActiveBody =>
      'Ustaw cel, aby dać agentom zadanie i opcjonalny budżet tokenowy. Gdy uruchomienia się kończą, budżet się wypełnia, a gdy jest prawie wyczerpany, agenci dostają sygnał do domykania.';

  @override
  String get obsGoalSetGoal => 'Ustaw cel';

  @override
  String get obsGoalTokenBudget => 'Budżet tokenowy';

  @override
  String obsGoalTokensLeft(String tokens) {
    return 'Pozostało: $tokens';
  }

  @override
  String obsGoalTokensUsedNoBudget(String tokens) {
    return '$tokens (bez ustawionego budżetu)';
  }

  @override
  String get obsGoalTokensUsed => 'Użyte tokeny';

  @override
  String get obsGoalElapsed => 'Upłynęło';

  @override
  String get obsGoalWrapUp => 'Domykaj';

  @override
  String get obsGoalClear => 'Wyczyść cel';

  @override
  String get obsGoalFallbackTitle => 'Cel';

  @override
  String get obsGoalSubtitle => 'Budżet trybu celu';

  @override
  String get obsGoalStatusActive => 'Aktywny';

  @override
  String get obsGoalStatusPaused => 'Wstrzymany';

  @override
  String get obsGoalStatusBudgetLimited => 'Ograniczony budżetem';

  @override
  String get obsGoalStatusComplete => 'Zakończony';

  @override
  String get obsGoalStatusDropped => 'Porzucony';

  @override
  String get obsGoalObjectiveLabel => 'Zadanie';

  @override
  String get obsGoalBudgetLabel => 'Budżet tokenowy (opcjonalnie)';

  @override
  String get obsGoalSetAction => 'Ustaw cel';

  @override
  String get obsBenchmarkPassAt1 => 'pass@1';

  @override
  String get obsBenchmarkSuccessPct => 'Skuteczność %';

  @override
  String get obsBenchmarkPassed => 'Zdane';

  @override
  String get obsBenchmarkFailed => 'Niezdane';

  @override
  String get obsBenchmarkErrors => 'Błędy';

  @override
  String get obsBenchmarkSpend => 'Wydatki';

  @override
  String get obsBenchmarkCostPerTask => 'Koszt / zadanie';

  @override
  String get obsBenchmarkTrials => 'Próby';

  @override
  String get obsBenchmarkNoTrials => 'Brak uruchomień do oceny.';

  @override
  String obsBenchmarkAndMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'i jeszcze $count',
      many: 'i jeszcze $count',
      few: 'i jeszcze $count',
      one: 'i jeszcze $count',
    );
    return '$_temp0';
  }

  @override
  String get obsBenchmarkTrialPass => 'Sukces';

  @override
  String get obsBenchmarkTrialFail => 'Porażka';

  @override
  String get obsBenchmarkTrialError => 'Błąd';

  @override
  String get obsBenchmarkTrialRunning => 'W trakcie';

  @override
  String get obsBenchmarkReward => 'Nagroda';

  @override
  String get obsBenchmarkReport => 'Raport';

  @override
  String get obsBenchmarkCopyMarkdown => 'Skopiuj markdown';

  @override
  String get obsBenchmarkCopied => 'Skopiowano raport do schowka';

  @override
  String get obsBehaviorCaption =>
      'To sygnały frustracji wyłuskane z Twoich własnych wiadomości — odczyt kondycji rozmowy, nie punktacja agentów. Liczone lokalnie; nic nie opuszcza tego urządzenia.';

  @override
  String get obsBehaviorMessagesAnalyzed => 'Przeanalizowane wiadomości';

  @override
  String get obsBehaviorTotalSignals => 'Sygnały łącznie';

  @override
  String get obsBehaviorYelling => 'Krzyczenie';

  @override
  String get obsBehaviorProfanity => 'Wulgaryzmy';

  @override
  String get obsBehaviorAnguish => 'Rozpacz';

  @override
  String get obsBehaviorNegation => 'Negacja';

  @override
  String get obsBehaviorRepetition => 'Powtórzenia';

  @override
  String get obsBehaviorBlame => 'Zrzucanie winy';

  @override
  String get obsBehaviorConversationsTitle =>
      'Najbardziej sfrustrowane rozmowy';

  @override
  String get obsBehaviorConversationsSubtitle =>
      'Uszeregowane według gęstości sygnałów w Twoich wiadomościach.';

  @override
  String get obsBehaviorNoSignals =>
      'Nie wykryto sygnałów frustracji — spokojne wody.';

  @override
  String obsBehaviorMessagesCount(String count) {
    return 'Przeanalizowane wiadomości: $count';
  }

  @override
  String obsBehaviorSignalsCount(String count) {
    return 'Sygnały: $count';
  }

  @override
  String get obsAgentStatusIdle => 'Bezczynny';

  @override
  String get obsAgentKindSub => 'Pod';

  @override
  String get noChecksOnCommit =>
      'Na tym commicie nie uruchomiono jeszcze żadnych sprawdzeń.';

  @override
  String checksSummaryRunning(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'W trakcie — $count zadania',
      many: 'W trakcie — $count zadań',
      few: 'W trakcie — $count zadania',
      one: 'W trakcie — $count zadanie',
    );
    return '$_temp0';
  }

  @override
  String checksSummarySuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Wszystkie sprawdzenia zakończone — $count zadania',
      many: 'Wszystkie sprawdzenia zakończone — $count zadań',
      few: 'Wszystkie sprawdzenia zakończone — $count zadania',
      one: 'Wszystkie sprawdzenia zakończone — $count zadanie',
    );
    return '$_temp0';
  }

  @override
  String checksSummaryNeutral(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Zakończono — $count zadania',
      many: 'Zakończono — $count zadań',
      few: 'Zakończono — $count zadania',
      one: 'Zakończono — $count zadanie',
    );
    return '$_temp0';
  }

  @override
  String checksSummaryFailure(int failed, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$total zadania',
      many: '$total zadań',
      few: '$total zadań',
      one: '$total zadania',
    );
    return 'Niepowodzenia: $failed z $_temp0';
  }

  @override
  String graphJobsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count zadania',
      many: '$count zadań',
      few: '$count zadania',
      one: '$count zadanie',
    );
    return '$_temp0';
  }

  @override
  String matrixJobLabel(String jobId) {
    return 'Macierz: $jobId';
  }

  @override
  String get jobLogsPending => 'Logi pojawią się tu po zakończeniu zadania.';

  @override
  String get jobLogsUnavailable => 'Logi nie są dostępne dla tego zadania.';

  @override
  String get noLogsForStep => 'Nie zarejestrowano logów dla tego kroku.';

  @override
  String get jobLogsTruncated =>
      'Log przycięty — pokazujemy najnowsze dane wyjściowe.';

  @override
  String get fullLog => 'Pełny log';

  @override
  String get copyLogs => 'Skopiuj logi';

  @override
  String get resizeGraph => 'Przeciągnij, aby zmienić rozmiar wykresu';

  @override
  String workflowRunStartedAgo(String time) {
    return 'Rozpoczęto $time';
  }

  @override
  String workflowRunCompletedAgo(String time) {
    return 'Zakończono $time';
  }

  @override
  String get chatBridgesTitle => 'Mostki czatu';

  @override
  String chatProviderDescription(String provider, String command) {
    return 'Oznacz bota w $provider, aby zlecić agentowi coś do zrobienia, albo twórz szkice zgłoszeń poleceniem $command.';
  }

  @override
  String chatConnectProvider(String provider) {
    return 'Połącz $provider';
  }

  @override
  String get chatDisconnectProvider => 'Rozłącz';

  @override
  String chatConnectedTo(String botName, String teamName) {
    return '$botName w $teamName';
  }

  @override
  String get chatStateLive => 'Na żywo';

  @override
  String get chatStateConnecting => 'Łączenie…';

  @override
  String get chatStateError => 'Błąd połączenia';

  @override
  String get chatNotConnected => 'Nie połączono';

  @override
  String chatStreamingUnavailable(String provider) {
    return 'Strumieniowanie na żywo jest wyłączone dla tej aplikacji $provider — odpowiedzi przychodzą jako jedna wiadomość.';
  }

  @override
  String chatAdminOnly(String provider) {
    return 'Tylko administrator może połączyć $provider dla tego obszaru roboczego.';
  }

  @override
  String chatConnectHint(String provider) {
    return 'Utwórz aplikację $provider, a następnie wklej tu jej dane uwierzytelniające. Control Center łączy się z $provider samodzielnie, więc ten serwer nie potrzebuje publicznego adresu.';
  }

  @override
  String chatOpenConsole(String provider) {
    return 'Otwórz konsolę $provider';
  }

  @override
  String get chatOpenSetupGuide => 'Przewodnik konfiguracji';

  @override
  String get chatFieldBotToken => 'Token bota';

  @override
  String get chatFieldAppToken => 'Token na poziomie aplikacji';

  @override
  String get chatFieldConfigRefreshToken => 'Token konfiguracji aplikacji';

  @override
  String chatFieldOptional(String label) {
    return '$label (opcjonalnie)';
  }

  @override
  String chatLinkMyAccount(String provider) {
    return 'Połącz moje konto $provider';
  }

  @override
  String chatLinkMyAccountDescription(String provider) {
    return 'Połącz swoje konto $provider, aby wiadomości wysłane tam były przypisywane do Ciebie.';
  }

  @override
  String chatLinkedAs(String externalUserId) {
    return 'Połączono z $externalUserId';
  }

  @override
  String chatLinkCodeTitle(String provider) {
    return 'Połącz swoje konto $provider';
  }

  @override
  String chatLinkCodeInstruction(String provider) {
    return 'Wyślij ten kod do bota $provider w wiadomości bezpośredniej. Działa jednorazowo i wygasa po 15 minutach.';
  }

  @override
  String chatLinkCodeLinked(String provider) {
    return 'Twoje konto $provider jest teraz połączone — wiadomości wysyłane tam są przypisywane do Ciebie.';
  }

  @override
  String get chatLinkedAccounts => 'Połączone konta';

  @override
  String chatNoLinkedAccounts(String provider) {
    return 'Nikt jeszcze nie połączył swojego konta $provider.';
  }

  @override
  String chatLinkedMemberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count połączonego konta',
      many: '$count połączonych kont',
      few: '$count połączone konta',
      one: '$count połączone konto',
    );
    return '$_temp0';
  }

  @override
  String chatLinkMethodEmail(String externalUserId) {
    return '$externalUserId · dopasowano po e-mailu';
  }

  @override
  String chatLinkMethodCode(String externalUserId) {
    return '$externalUserId · połączono kodem';
  }

  @override
  String get chatUnlink => 'Odłącz';

  @override
  String get chatCustomizeBot => 'Dostosuj bota';

  @override
  String get chatCustomizeBotDescription =>
      'Zmień nazwę bota, to, co mówi o sobie, albo nazwę polecenia z ukośnikiem.';

  @override
  String get chatCustomizeBotUnavailable =>
      'Do edycji bota Control Center potrzebuje tokenu konfiguracji aplikacji. Połącz się ponownie i dołącz taki token.';

  @override
  String chatCreateAppTitle(String provider) {
    return 'Utwórz aplikację $provider';
  }

  @override
  String chatCreateAppHint(String provider) {
    return 'Control Center może utworzyć dla Ciebie aplikację $provider z odpowiednimi uprawnieniami i zdarzeniami. Wykończysz proces w $provider, a potem wklejysz tu dane uwierzytelniające.';
  }

  @override
  String get chatCreateApp => 'Utwórz aplikację';

  @override
  String get chatCreateAppCta => 'Utwórz aplikację za mnie';

  @override
  String get chatAppNameLabel => 'Nazwa aplikacji';

  @override
  String get chatBotDisplayNameLabel =>
      'Nazwa bota (co członkowie wpisują po @)';

  @override
  String get chatDescriptionLabel => 'Krótki opis';

  @override
  String get chatAgentDescriptionLabel => 'Co bot mówi, że potrafi';

  @override
  String get chatCommandLabel => 'Polecenie z ukośnikiem';

  @override
  String get chatDirectMessages => 'Wiadomości prywatne';

  @override
  String chatDirectMessagesHint(String provider) {
    return 'Pozwala członkom rozmawiać z botem w prywatnej wiadomości. Może wymagać płatnego planu $provider.';
  }

  @override
  String chatAppCreated(String provider, String appId) {
    return '$provider utworzył aplikację $appId.';
  }

  @override
  String chatRemainingSteps(String provider) {
    return 'Zostało kilka kroków, które potrafi wykonać tylko $provider:';
  }

  @override
  String get chatStepAppToken => 'Wygeneruj token na poziomie aplikacji';

  @override
  String get chatStepInstall => 'Zainstaluj aplikację';

  @override
  String get chatOpenAppSettings => 'Otwórz ustawienia aplikacji';

  @override
  String get chatContinueToCredentials => 'Wklej dane uwierzytelniające';

  @override
  String chatBotUpdated(String provider) {
    return 'Zaktualizowano bota w $provider.';
  }

  @override
  String chatScopesChangedReinstall(String provider) {
    return '$provider zmienił uprawnienia aplikacji. Zainstaluj ją ponownie, aby zaczęły obowiązywać.';
  }

  @override
  String get chatReinstallApp => 'Zainstaluj ponownie';

  @override
  String chatIconNotEditable(String provider) {
    return 'Ikona bota może być zmieniona tylko w ustawieniach aplikacji $provider.';
  }

  @override
  String chatCreateAppLinkHint(String provider) {
    return 'Możesz też utworzyć ją samodzielnie w $provider — bez tokenu. Ustawienia powyżej podróżują z linkiem.';
  }

  @override
  String chatCreateAppWithLink(String provider) {
    return 'Utwórz w $provider';
  }

  @override
  String chatSetupLinkBody(String provider) {
    return '$provider otworzył się w przeglądarce z wypełnioną wcześniej konfiguracją. Utwórz aplikację tam, dokończ te kroki i wróć z tokenami.';
  }

  @override
  String chatSetupLinkNotManageable(String provider) {
    return '$provider nie zgłasza, którą aplikację utworzył, więc dostosowanie bota stąd będzie później wymagać tokenu konfiguracji aplikacji.';
  }

  @override
  String get chatStepCreateApp =>
      'Utwórz aplikację z przygotowanej konfiguracji';

  @override
  String chatStepCreateAppHint(String provider) {
    return 'Wybierz obszar roboczy w $provider i potwierdź.';
  }

  @override
  String get chatStepAppTokenHint =>
      'Podstawowe informacje → tokeny na poziomie aplikacji, z zakresem connections:write.';

  @override
  String get chatStepInstallHint =>
      'Zainstaluj aplikację → skopiuj token OAuth użytkownika bota.';

  @override
  String get aboutAppVersion => 'Wersja aplikacji';

  @override
  String get aboutServerVersion => 'Połączony serwer';

  @override
  String get aboutRpcCatalog => 'Katalog RPC';

  @override
  String get aboutServerUnknown => 'Nie zgłoszono';

  @override
  String get serverStaleTitle =>
      'Serwer z pakietu jest starszy niż ta aplikacja';

  @override
  String serverStaleBody(String serverVersion, String appVersion) {
    return 'Uruchomiony cc_server ma wersję $serverVersion, a ta aplikacja — $appVersion. Uruchom aplikację ponownie, aby podniosła najnowszy serwer z pakietu.';
  }

  @override
  String get serverStaleRemoteTitle =>
      'Połączony serwer jest starszy niż ta aplikacja';

  @override
  String serverStaleRemoteBody(String serverVersion, String appVersion) {
    return 'Połączony cc_server ma wersję $serverVersion, a ta aplikacja ma wersję $appVersion. Zaktualizuj serwer i uruchom ponownie jego proces cc_server.';
  }

  @override
  String get updateCheckButton => 'Sprawdź aktualizacje';

  @override
  String get updateChecking => 'Sprawdzanie aktualizacji…';

  @override
  String get updateUpToDate => 'Masz najnowszą wersję';

  @override
  String get updateDeferredBusy =>
      'Aktualizacja jest gotowa, ale trwa nagrywanie spotkania — przypomnimy po jego zakończeniu.';

  @override
  String get updateOpenedReleasesPage =>
      'Otwarto stronę wydawanych wersji w przeglądarce.';

  @override
  String get updateCheckFailed => 'Nie udało się sprawdzić aktualizacji';

  @override
  String updateAvailableVersion(String version) {
    return 'Dostępna jest wersja $version.';
  }

  @override
  String get updateBannerTitle => 'Dostępna jest nowa wersja Control Center';

  @override
  String get updateBannerRefresh => 'Odśwież';

  @override
  String get updateBlockedRecording =>
      'Odświeżanie jest wstrzymane podczas nagrywania spotkania — strona przeładuje się po jego zakończeniu.';

  @override
  String get settingsScopeYou => 'Ty';

  @override
  String get settingsScopeWorkspace => 'Obszar roboczy';

  @override
  String get settingsScopeServer => 'Serwer';

  @override
  String get settingsProfile => 'Profil i tożsamość';

  @override
  String get settingsYourDevices => 'Twoje urządzenia';

  @override
  String get settingsWorkspaceGeneral => 'Ogólne';

  @override
  String get settingsServerConnection => 'Połączenie i status';

  @override
  String get settingsModelProviders => 'Dostawcy modeli';

  @override
  String get settingsVoiceModels => 'Modele głosu i spotkań';

  @override
  String get settingsDiagnostics => 'Diagnostyka i prywatność';

  @override
  String get settingsAbout => 'O aplikacji';

  @override
  String get settingsProfileDescription =>
      'Twoje imię, e-mail i tożsamość git w tym obszarze roboczym. Zmiana obszaru roboczego zmienia tę nakładkę; twoja nazwa użytkownika, logowanie i urządzenia pozostają na koncie w Ty → Profil.';

  @override
  String get settingsServerConnectionDescription =>
      'Z jakim serwerem rozmawia ten klient i jak serwer jest udostępniany (mDNS, tunele, relay).';

  @override
  String get settingsAboutDescription => 'Tożsamość builda i aktualizacje.';

  @override
  String get settingsDiagnosticsDescription =>
      'Izolacja, indeksowanie, synchronizacja, logowanie i zgłaszanie awarii dla tej instalacji.';

  @override
  String get settingsWorkspaceGeneralDescription =>
      'Zasady i konwencje wspólne dla wszystkich w tym obszarze roboczym.';

  @override
  String get settingsWorkspaceMeetingsDescription =>
      'Szablony notatek i zapisane głosy na spotkania w tym obszarze roboczym.';

  @override
  String get settingsWorkspacePolicyLabel => 'Zasady obszaru roboczego';

  @override
  String get settingsWorkspacePolicyDescription =>
      'Dotyczy każdego członka i każdego agenta w tym obszarze roboczym.';

  @override
  String get settingsSecretGlobsLabel => 'Wykluczenia ścieżek sekretów';

  @override
  String get settingsSecretGlobsHelp =>
      'Jeden wzorzec na wiersz. Te ścieżki są ukrywane przed przeglądającymi i gośćmi na powierzchniach z kodem, ponad wbudowane domyślne wykluczenia.';

  @override
  String get settingsReviewConcurrencyLabel => 'Rozrzut recenzji';

  @override
  String get settingsReviewConcurrencyHelp =>
      'Ilu recenzentów jest wysyłanych równolegle, gdy nie podano jawnej liczby.';

  @override
  String get settingsReviewLevelLabel => 'Poziom recenzji';

  @override
  String get settingsReviewLevelHelp =>
      'Jak głęboko sięga recenzja AI i ile z tego, co znajdzie, jest raportowane od razu. Nic nie jest odrzucane — lżejszy poziom grupuje drobne ustalenia zamiast je gubić.';

  @override
  String get reviewLevelLight => 'Lekki';

  @override
  String get reviewLevelBalanced => 'Zrównoważony';

  @override
  String get reviewLevelThorough => 'Dokładny';

  @override
  String get reviewLevelLightHint =>
      'Jeden recenzent. Od razu raportowane jest tylko to, co ma realne znaczenie.';

  @override
  String get reviewLevelBalancedHint =>
      'Trzej recenzenci obejmujący QA, architekturę i implementację.';

  @override
  String get reviewLevelThoroughHint =>
      'Dodaje specjalistów od bezpieczeństwa i wydajności oraz raportuje wszystko, co znajdzie.';

  @override
  String get askAiReviewAtLevel => 'Recenzuj na innym poziomie';

  @override
  String get reviewFindingResolve => 'Naprawione';

  @override
  String get reviewFindingResolveHint =>
      'Oznacz to ustalenie jako naprawione. Przestanie liczyć się na niekorzyść recenzji.';

  @override
  String reviewConfirmerLabel(int number) {
    return 'Recenzent $number';
  }

  @override
  String get reviewFindingDismiss => 'Odrzuć';

  @override
  String get reviewFindingDismissHint =>
      'To nie jest prawdziwy problem. Recenzenci przestaną oznaczać ten wzorzec w przyszłych PR-ach.';

  @override
  String get reviewFindingReopen => 'Otwórz ponownie';

  @override
  String get reviewFindingStatusUndoLabel => 'Status ustalenia';

  @override
  String get reviewFindingDismissTitle => 'Odrzuć to ustalenie';

  @override
  String get reviewFindingDismissReasonHint =>
      'Dlaczego to nie pasuje? Recenzenci to przeczytają.';

  @override
  String reviewFindingStatusFailed(String error) {
    return 'Nie udało się zaktualizować ustalenia: $error';
  }

  @override
  String get reviewStaleTitle => 'Ta recenzja jest nieaktualna';

  @override
  String get reviewStaleBody =>
      'Pull request poszedł dalej, odkąd ta recenzja działała. Ustalenia mogą wskazywać kod, którego już nie ma.';

  @override
  String reviewStaleReviewedAt(String sha) {
    return 'Zrecenzowano przy $sha';
  }

  @override
  String get reviewStaleRerun => 'Zrecenzuj ponownie';

  @override
  String reviewStaleNotificationTitle(int prNumber) {
    return 'Nieaktualna recenzja w #$prNumber';
  }

  @override
  String reviewStaleNotificationBody(String title) {
    return '$title ma nowe commity od ostatniej recenzji.';
  }

  @override
  String get reviewCategorySecurity => 'Bezpieczeństwo';

  @override
  String get reviewCategoryStability => 'Stabilność';

  @override
  String get reviewCategoryDataIntegrity => 'Integralność danych';

  @override
  String get reviewCategoryCorrectness => 'Poprawność';

  @override
  String get reviewCategoryPerformance => 'Wydajność';

  @override
  String get reviewCategoryMaintainability => 'Utrzymywalność';

  @override
  String get reviewEffortQuickWin => 'Szybka wygrana';

  @override
  String get reviewEffortModerate => 'Umiarkowany';

  @override
  String get reviewEffortHeavyLift => 'Duża przebudowa';

  @override
  String get reviewProposedFix => 'Proponowana poprawka';

  @override
  String get reviewAiAgentPrompt => 'Prompt dla agentów AI';

  @override
  String get reviewCopyAiPrompt => 'Skopiuj prompt';

  @override
  String get settingsWorkspaceAdminOnly =>
      'Tylko administratorzy obszaru roboczego mogą to zmieniać.';

  @override
  String get settingsModelsTitle => 'Modele';

  @override
  String get settingsModelsDescription =>
      'Model i wysiłek, jakie dostaje uruchomienie, gdy nic ich nie wskazuje, oraz model, którego używają krótkie zadania.';

  @override
  String get settingsModelsDefaultTitle => 'Domyślny model';

  @override
  String get settingsModelsDefaultDescription =>
      'Rozmowy, węzły potoków i harmonogramy, które nie wskazują modelu, działają z tym. Rozmowa może go zmienić w każdej chwili.';

  @override
  String get settingsModelsDefaultUnset => 'Nie ustawiono';

  @override
  String get settingsModelsDefaultMissing =>
      'Bez domyślnego modelu uruchomienie, które nie wskazuje modelu, jest odrzucane, dopóki ktoś nie wybierze jednego.';

  @override
  String get settingsModelsSmallTaskTitle => 'Model do krótkich zadań';

  @override
  String get settingsModelsSmallTaskDescription =>
      'Tytuły, podsumowania i inne krótkie zadania używają tego modelu. Automatyczny wybiera szybki model od dostawcy domyślnego modelu.';

  @override
  String get settingsModelsSmallTaskAutomatic => 'Automatyczny';

  @override
  String get workspaceBudgetTitle => 'Miesięczny budżet';

  @override
  String get workspaceBudgetDescription =>
      'Najwięcej, ile uruchomienia tego obszaru roboczego mogą kosztować w jednym miesiącu kalendarzowym, liczone w UTC.';

  @override
  String workspaceBudgetSpentOf(String spent, String limit, int percent) {
    return 'Wydano $spent z $limit w tym miesiącu ($percent%)';
  }

  @override
  String workspaceBudgetSpentNoLimit(String spent) {
    return 'Wydano $spent w tym miesiącu. Limit nie jest ustawiony.';
  }

  @override
  String get workspaceBudgetLimitLabel => 'Miesięczny limit';

  @override
  String workspaceBudgetLimitInvalid(String max) {
    return 'Wpisz kwotę powyżej zera, do $max.';
  }

  @override
  String get workspaceBudgetSave => 'Zapisz limit';

  @override
  String get workspaceBudgetRemove => 'Usuń limit';

  @override
  String get workspaceBudgetHardStopTitle =>
      'Wstrzymaj uruchomienia bez nadzoru po osiągnięciu limitu';

  @override
  String get workspaceBudgetHardStopDescription =>
      'Gdy wydatki w tym miesiącu osiągną limit, uruchomienia, które startują bez wpisywania przez osobę (harmonogramy, cele, odpowiedzi w pull requestach, raporty z rozmów podrzędnych), czekają do 7 dni na wyższy limit lub kolejny miesiąc, a agenci nie mogą rozpoczynać rozmów podrzędnych. Trwające uruchomienia kończą się, a wiadomość wysłana przez osobę nadal rozpoczyna uruchomienie. Gdy wyłączone, osiągnięcie limitu tylko zapisuje ostrzeżenie.';

  @override
  String get workspaceBudgetBlockedTitle => 'Osiągnięto miesięczny limit';

  @override
  String get workspaceBudgetBlockedBody =>
      'Uruchomienia bez udziału osoby czekają, a agenci nie mogą rozpoczynać rozmów podrzędnych. Podnieś lub usuń limit, aby je uruchomić, albo poczekaj na kolejny miesiąc.';

  @override
  String get chatMyAccountsTitle => 'Połączone konta czatu';

  @override
  String get settingsServerSso => 'Logowanie jednokrotne';

  @override
  String get settingsServerSsoDescription =>
      'Logowanie SAML i OpenID Connect z provisioningiem użytkowników';

  @override
  String get ssoProviderSaml => 'SAML';

  @override
  String get ssoProviderOidc => 'OpenID Connect';

  @override
  String get ssoEnabledDescription =>
      'Użytkownicy mogą logować się tym dostawcą';

  @override
  String get ssoEnabledDescriptionOn =>
      'Logowanie jest aktywne dla tego dostawcy';

  @override
  String get ssoIdpMetadataLabel => 'XML metadanych IdP';

  @override
  String get ssoIdpMetadataHint =>
      'wklej XML EntityDescriptor dostawcy tożsamości';

  @override
  String get ssoEmailAttributeLabel => 'Atrybut e-maila';

  @override
  String get ssoDisplayNameAttributeLabel => 'Atrybut nazwy wyświetlanej';

  @override
  String get ssoGroupsAttributeLabel => 'Atrybut grup';

  @override
  String get ssoIssuerLabel => 'Adres URL wystawcy';

  @override
  String get ssoClientIdLabel => 'Identyfikator klienta';

  @override
  String get ssoGroupsClaimLabel => 'Claim grup';

  @override
  String get ssoAutoMemberLabel =>
      'Dodawaj użytkowników do każdego obszaru roboczego przy pierwszym logowaniu';

  @override
  String get ssoAutoMemberDescription =>
      'Wyłącz, by każdy obszar roboczy wymagał zaproszenia';

  @override
  String get ssoAllowJitLabel =>
      'Zakładaj konta nieznanym użytkownikom przy pierwszym logowaniu';

  @override
  String get ssoAllowJitDescription =>
      'Wyłącz, aby odrzucać użytkowników bez istniejącego konta';

  @override
  String get ssoAllowIdpInitiatedLabel =>
      'Akceptuj niezainicjowane przez nas logowanie (IdP-initiated)';

  @override
  String get ssoAllowIdpInitiatedDescription =>
      'Wyłącznie dla portali IdP uruchamiających aplikacje bezpośrednio';

  @override
  String get ssoWantResponseSignedLabel =>
      'Wymagaj podpisanej koperty odpowiedzi';

  @override
  String get ssoWantResponseSignedDescription =>
      'Podpisy asercji są zawsze wymagane';

  @override
  String get ssoTestConnectionButton => 'Przetestuj połączenie';

  @override
  String get ssoTestConnectionOk => 'Połączenie działa:';

  @override
  String get ssoCopySpMetadata => 'Skopiuj metadane SP';

  @override
  String get ssoCopySpMetadataDone => 'Skopiowano metadane SP do schowka';

  @override
  String get ssoSavedToast => 'Zapisano ustawienia logowania jednokrotnego';

  @override
  String get ssoUnavailable =>
      'Ten serwer nie udostępnia ustawień logowania jednokrotnego. Zaktualizuj binarkę serwera i spróbuj ponownie.';

  @override
  String get ssoScimCardTitle => 'Provisioning użytkowników (SCIM)';

  @override
  String get ssoScimDescription =>
      'Skieruj łącznik SCIM swojego dostawcy tożsamości na poniższy punkt końcowy z tokenem bearer. Deprovisioning odwołuje sesje i dostęp do obszarów roboczych w kilka sekund. Serwer musi być osiągalny dla IdP (tunel lub publiczny adres URL).';

  @override
  String get ssoScimEndpoint => 'Punkt końcowy SCIM';

  @override
  String get ssoScimEndpointUnknownOrigin =>
      'Najpierw ustaw publiczny adres URL serwera lub włącz tunel';

  @override
  String get ssoScimRegenerate => 'Wygeneruj token ponownie';

  @override
  String get ssoScimRegenerateConfirm =>
      'Wygenerować nowy token bearer SCIM? Poprzedni token natychmiast przestanie działać.';

  @override
  String get ssoScimTokenTitle => 'Token bearer';

  @override
  String get ssoScimTokenPresent => 'Token jest skonfigurowany';

  @override
  String get ssoScimTokenAbsent =>
      'Nie ma jeszcze tokenu — wygeneruj go, aby włączyć SCIM';

  @override
  String get ssoScimTokenOnce => 'Token SCIM (wyświetlany raz)';

  @override
  String ssoSignInWith(String provider) {
    return 'Zaloguj się przez $provider';
  }

  @override
  String get ssoOpensBrowser => 'Otwiera przeglądarkę, aby dokończyć logowanie';

  @override
  String get ssoWaitingForBrowser =>
      'Czekamy, aż przeglądarka dokończy logowanie…';

  @override
  String get ssoBrowserOpenFailed =>
      'Nie udało się otworzyć przeglądarki do logowania jednokrotnego';

  @override
  String get ssoUseManualPairing =>
      'Zaloguj się zaproszeniem albo kluczem parowania';

  @override
  String get ssoHideManualPairing => 'Ukryj parowanie ręczne';

  @override
  String get ssoClientIdHint => 'Klient publiczny (PKCE) — sekret niepotrzebny';

  @override
  String get ssoClientSecretLabel => 'Sekret klienta (opcjonalnie)';

  @override
  String get ssoClientSecretHintUnset =>
      'Potrzebny tylko dla poufnych klientów IdP';

  @override
  String get ssoClientSecretHintSet =>
      'Sekret jest zapisany — zostaw puste, aby go zachować';

  @override
  String get ssoPairingToggle =>
      'Zezwól na parowanie ręczne (kody zaproszeń i klucze parowania)';

  @override
  String get ssoPairingToggleDescription =>
      'Wyłącz, aby dołączenie działało tylko przez logowanie jednokrotne — nowe urządzenia przychodzą przez logowania SSO; istniejące urządzenia działają dalej';

  @override
  String get ssoPairConfirmTitle => 'Połączyć z serwerem?';

  @override
  String ssoPairConfirmBody(String server) {
    return 'Dane logowania dla $server nadeszły, ale żadne logowanie nie zostało rozpoczęte z tej aplikacji. Połączyć się z tym serwerem?';
  }

  @override
  String get ssoPairConfirmConnect => 'Połącz';

  @override
  String get ssoPairConfirmCancel => 'Zignoruj';

  @override
  String get forgeConnections => 'Hosting kodu';

  @override
  String get connect => 'Połącz';

  @override
  String get disconnect => 'Rozłącz';

  @override
  String get notConnected => 'Nie połączono';

  @override
  String get checkingConnection => 'Sprawdzanie połączenia…';

  @override
  String forgeTokenTitle(String forge) {
    return 'Token $forge';
  }

  @override
  String get settingsAudio => 'Audio';

  @override
  String get settingsAudioDescription =>
      'Mikrofon, dyktowanie, wykrywanie spotkań i wyjście pejzażu dźwiękowego.';

  @override
  String get audioDevicesSection => 'Urządzenia audio';

  @override
  String get inputProfileSection => 'Profil wejścia';

  @override
  String get inputProfileVoiceIsolation => 'Izolacja głosu';

  @override
  String get inputProfileVoiceIsolationHint =>
      'Twój głos na pierwszym planie. Muzyka, wideo i inne dźwięki wokół ciebie są przyciszane, zanim dyktowanie i spotkania zostaną przepisane na tekst.';

  @override
  String get inputProfileStudio => 'Studio';

  @override
  String get inputProfileStudioHint =>
      'Mikrofon bez żadnego przetwarzania. Dla cichego pomieszczenia lub mikrofonu, który sam oczyszcza dźwięk.';

  @override
  String get inputProfileCustom => 'Niestandardowy';

  @override
  String get inputProfileCustomHint => 'Wybierz przetwarzanie samodzielnie.';

  @override
  String get inputProfileEchoCancellation => 'Tłumienie echa';

  @override
  String get inputProfileEchoCancellationHint =>
      'Usuwa z mikrofonu to, co odtwarza ten komputer, tak aby film lub rozmowa nie były zapisywane jako twoje słowa.';

  @override
  String get inputProfileNoiseSuppression => 'Redukcja szumów';

  @override
  String get inputProfileNoiseSuppressionHint =>
      'Wycisza dźwięki, które nie są twoim głosem, zanim zostaną przetranskrybowane.';

  @override
  String get voiceInputBehaviorSection => 'Dyktowanie i spotkania';

  @override
  String get audioOutputDeviceTitle => 'Urządzenie wyjściowe';

  @override
  String get audioOutputDefaultHint =>
      'Cały dźwięk aplikacji odtwarzany jest przez systemowe domyślne wyjście.';

  @override
  String get audioOutputGone =>
      'Wybrane urządzenie wyjściowe nie jest już podłączone — do czasu wyboru innego używane jest domyślne systemowe.';

  @override
  String get reviewHubIntroBody =>
      'Agenci analizują diff, mapują obszary zmian i dochodzą do wspólnego werdyktu.';

  @override
  String get reviewHubAlreadyRunning =>
      'Dla tego pull requesta działa już recenzja';

  @override
  String reviewHubDeltaSummary(int resolved, int added, int open) {
    return 'Od ostatniej recenzji: rozwiązano $resolved · nowych $added · wciąż otwartych $open';
  }

  @override
  String reviewHubDeltaPreviousSha(String sha) {
    return 'Poprzednio zrecenzowano przy $sha';
  }

  @override
  String reviewArtifactFixAll(int count) {
    return 'Wyślij ustalenia do agenta ($count)';
  }

  @override
  String reviewArtifactFixSelected(int count) {
    return 'Wyślij zaznaczone do agenta ($count)';
  }

  @override
  String reviewArtifactCommentSelected(int count) {
    return 'Skomentuj zaznaczone ($count)';
  }

  @override
  String get webConnectStayConnected => 'Pozostań połączonym na tym urządzeniu';

  @override
  String get webConnectStayConnectedDetail =>
      'Pozostań połączonym na tym urządzeniu (przechowuje Twój klucz w tej przeglądarce)';

  @override
  String failedToCreateWorkspace(String error) {
    return 'Nie udało się utworzyć obszaru roboczego: $error';
  }

  @override
  String committedRelative(String relative) {
    return 'zcommitowano $relative';
  }

  @override
  String get newConversation => 'Nowa rozmowa';

  @override
  String get untitledConversation => 'Rozmowa bez tytułu';

  @override
  String get conversationTitleOptionalHint =>
      'Opcjonalne — zostaw puste, a model tytułujący nazwie ją automatycznie';

  @override
  String get contentSynthesizerUnavailable =>
      'Brak agenta Content synthesizer albo nie ma on działającego runnera';

  @override
  String get conversationTitleGenerate => 'Generuj';

  @override
  String get conversationTitleNoMessages =>
      'Najpierw wyślij wiadomość. Tytuł jest generowany na jej podstawie.';

  @override
  String get conversationTitleGenerateFailed =>
      'Nie udało się wygenerować tytułu. Spróbuj ponownie.';

  @override
  String get startThread => 'Rozpocznij wątek';

  @override
  String get deleteSpaceConfirm =>
      'Usunąć tę przestrzeń? Wszystkie wiadomości przepadną.';

  @override
  String threadTabTitle(String title) {
    return 'Wątek: $title';
  }

  @override
  String threadReplyCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count odpowiedzi',
      many: '$count odpowiedzi',
      few: '$count odpowiedzi',
      one: '$count odpowiedź',
    );
    return '$_temp0';
  }

  @override
  String threadLastReply(String time) {
    return 'Ostatnia odpowiedź $time';
  }

  @override
  String get signInAgain => 'Zaloguj się ponownie';

  @override
  String get forgeSignInBannerTitle =>
      'Hosting kodu nie jest połączony w tym obszarze roboczym';

  @override
  String get forgeSignInBannerBody =>
      'Logowanie wygasło lub zostało cofnięte albo ten obszar roboczy używa własnej GitHub App. Pull requesty, przeglądy i synchronizacja repozytoriów są wstrzymane, dopóki się nie zalogujesz.';

  @override
  String get forgeSignInBannerAction => 'Zaloguj się';

  @override
  String get ticketing => 'Zgłoszenia';

  @override
  String get ticketingProviderHelp =>
      'Gdzie żyją Twoje zgłoszenia. Opcja lokalna trzyma je w Control Center.';

  @override
  String providerComingSoon(String provider) {
    return '$provider (wkrótce)';
  }

  @override
  String get ticketProviderLocal => 'Lokalnie';

  @override
  String get providerApps => 'Aplikacje dostawców';

  @override
  String get providerAppsDescription =>
      'Aplikacje, które ten serwer sam zarejestrował u każdego dostawcy. Ludzie logują się przez nie, a praca w tle, taka jak webhooki, odpytywanie i synchronizacja, działa na nich, nigdy na czyimś logowaniu.';

  @override
  String get providerAppId => 'Identyfikator aplikacji';

  @override
  String get providerPrivateKey => 'Klucz prywatny';

  @override
  String get providerClientId => 'Identyfikator klienta';

  @override
  String get providerClientSecret => 'Sekret klienta';

  @override
  String get providerCallbackUrl => 'Adres URL wywołania zwrotnego';

  @override
  String get providerAppFullyConfigured =>
      'Serwer może działać jako on sam, a ludzie mogą się logować.';

  @override
  String get providerAppServerOnly =>
      'Serwer może działać jako on sam. Dodaj identyfikator i sekret klienta, aby ludzie mogli się logować.';

  @override
  String get providerAppSignInOnly =>
      'Ludzie mogą się logować. Praca w tle wraca do ich danych uwierzytelniających.';

  @override
  String providerAppInstalledOn(String accounts) {
    return 'Dane uwierzytelniające działają. Zainstalowano na: $accounts';
  }

  @override
  String get couldNotOpenBrowser =>
      'Nie udało się otworzyć przeglądarki. Skopiuj link i dokończ logowanie samodzielnie.';

  @override
  String get contextUsage => 'Użycie kontekstu';

  @override
  String get contextUsageFull => 'pełne';

  @override
  String get contextUsageTokens => 'tokeny';

  @override
  String get contextSeeMore => 'Zobacz więcej';

  @override
  String get contextSegmentSystemPrompt => 'Prompt systemowy';

  @override
  String get contextSegmentRules => 'Zasady';

  @override
  String get contextSegmentSkills => 'Umiejętności';

  @override
  String get contextSegmentToolDefinitions => 'Definicje narzędzi';

  @override
  String get contextSegmentMcpTools => 'Narzędzia MCP i dynamiczne';

  @override
  String get contextSegmentDeferredTools => 'Narzędzia ładowane na żądanie';

  @override
  String get contextSegmentSubagents => 'Rozmowy podrzędne';

  @override
  String get contextSegmentMemory => 'Pamięć';

  @override
  String get contextSegmentConversation => 'Rozmowa';

  @override
  String get contextSegmentRunner =>
      'Prompt wykonawcy, narzędzia i praca w turze';

  @override
  String get contextUsageMeasured =>
      'Zgłoszone przez ostatnie wywołanie modelu';

  @override
  String get contextUsageEstimated =>
      'Szacunek, dopóki przebieg nie zgłosi użycia';

  @override
  String get contextExplorerTitle => 'Kontekst';

  @override
  String get contextExplorerEverything => 'Wszystko';

  @override
  String get contextExplorerSelectPart =>
      'Wybierz część, aby obejrzeć jej zawartość';

  @override
  String get contextExplorerUnavailable => 'Rozbicie kontekstu niedostępne';

  @override
  String get contextRetry => 'Spróbuj ponownie';

  @override
  String get settingsFieldOptional => 'Opcjonalne';

  @override
  String get settingsFilterHint => 'Filtruj tę listę';

  @override
  String get settingsValueNotAvailable => 'Jeszcze niedostępne';

  @override
  String get settingsNoEntriesYet => 'Nic tu jeszcze nie ma';

  @override
  String get settingsChangedBadge => 'Zmienione';

  @override
  String get ssoConnectionCardDescription =>
      'Wybierz, jak ludzie logują się do tego serwera, a potem włącz to połączenie.';

  @override
  String get ssoUseSamlForSignIn => 'Użyj SAML do logowania';

  @override
  String get ssoUseOidcForSignIn => 'Użyj OpenID Connect do logowania';

  @override
  String get ssoSaveConnection => 'Zapisz połączenie';

  @override
  String get ssoStateLive => 'Aktywne';

  @override
  String get ssoStateConfiguredOff => 'Skonfigurowane, wyłączone';

  @override
  String get ssoStateOnIncomplete => 'Włączone, niekompletne';

  @override
  String get ssoStateActive => 'Aktywne';

  @override
  String get ssoStateAllowed => 'Dozwolone';

  @override
  String get ssoStateNoToken => 'Brak tokenu';

  @override
  String get ssoSummaryDirectorySync => 'Synchronizacja katalogu';

  @override
  String get ssoSummaryManualPairing => 'Parowanie ręczne';

  @override
  String get ssoNoMethodLiveNote =>
      'Żadna metoda logowania nie jest aktywna. Nowe urządzenia dołączają zaproszeniem albo kluczem parowania, dopóki nie skonfigurujesz połączenia i go nie włączysz.';

  @override
  String get ssoMethodSamlBlurb =>
      'Dla dostawców tożsamości mówiących po SAML 2.0, takich jak Okta, Entra ID czy Google Workspace.';

  @override
  String get ssoMethodOidcBlurb =>
      'Dla dostawców tożsamości mówiących po OpenID Connect. Zwykle prostsze z dwóch do skonfigurowania.';

  @override
  String get ssoGroupIdentityProvider => 'Dostawca tożsamości';

  @override
  String get ssoGroupIdentityProviderSamlDescription =>
      'Skąd pochodzą asercje i jak ten serwer je weryfikuje.';

  @override
  String get ssoGroupIdentityProviderOidcDescription =>
      'Jakemu wystawcy ten serwer ufa i jako jaki klient się uwierzytelnia.';

  @override
  String get ssoSpEntityIdShortLabel => 'Identyfikator encji SP';

  @override
  String get ssoSpEntityIdDescription =>
      'Zostaw puste, a zostanie wygenerowany na podstawie adresu URL serwera.';

  @override
  String get ssoIssuerDescription =>
      'Bazowy adres URL, który serwuje dokument odkrywania dostawcy.';

  @override
  String get ssoSecretStored => 'Zapisany';

  @override
  String get ssoGroupHandoff => 'Czego potrzebuje Twój dostawca tożsamości';

  @override
  String get ssoGroupHandoffDescription =>
      'Wklej to do aplikacji utworzonej u swojego dostawcy.';

  @override
  String get ssoOriginUnknownTitle =>
      'Ten serwer nie zna swojego publicznego adresu URL';

  @override
  String get ssoOriginUnknownBody =>
      'Adresy logowania i wywołania zwrotnego są z niego budowane, więc dostawca nie dotrze do tego serwera, dopóki któryś nie zostanie ustawiony. Dodaj publiczny adres URL lub włącz tunel w Serwer → Połączenie.';

  @override
  String get ssoAcsUrlLabel => 'Adres URL usługi przyjmowania asercji (ACS)';

  @override
  String get ssoAcsUrlDescription =>
      'Gdzie Twój dostawca wysyła podpisaną asercję.';

  @override
  String get ssoSpEntityIdResolvedLabel => 'Identyfikator encji dostawcy usług';

  @override
  String get ssoMetadataUrlLabel => 'Adres URL metadanych SP';

  @override
  String get ssoMetadataUrlDescription =>
      'Dostawcy importujący metadane mogą pobrać je stąd.';

  @override
  String get ssoRedirectUriLabel => 'URI przekierowania';

  @override
  String get ssoRedirectUriDescription =>
      'Dodaj to do dozwolonych URI przekierowań aplikacji Twojego dostawcy.';

  @override
  String get ssoSignInUrlLabel => 'Adres URL logowania';

  @override
  String get ssoSignInUrlDescription =>
      'Wysyłaj ludzi tutaj, aby rozpocząć logowanie jednokrotne.';

  @override
  String get ssoGroupAttributeMapping => 'Mapowanie atrybutów';

  @override
  String get ssoGroupAttributeMappingDescription =>
      'Który claim niesie które pole. Zostaw domyślne, chyba że Twój dostawca zmienia nazwy.';

  @override
  String get ssoGroupAccess => 'Dostęp i role';

  @override
  String get ssoGroupAccessDescription =>
      'Co wolno komuś, kto zaloguje się pomyślnie.';

  @override
  String get ssoDefaultRoleShortLabel => 'Domyślna rola';

  @override
  String get ssoDefaultRoleDescription =>
      'Przypisywana każdemu, czyje grupy nie pasują do żadnego mapowania poniżej.';

  @override
  String get ssoRoleMapShortLabel => 'Mapowanie grup na role';

  @override
  String get ssoRoleMapDescription =>
      'Pierwsza pasująca grupa wygrywa. Roli właściciela nie da się tak przyznać.';

  @override
  String get ssoRoleMapGroupHint => 'Nazwa grupy od Twojego dostawcy';

  @override
  String get ssoRoleMapAdd => 'Dodaj mapowanie';

  @override
  String get ssoRoleMapEmpty => 'Brak mapowań — każdy dostaje domyślną rolę.';

  @override
  String get ssoClockSkewShortLabel => 'Dryf zegara';

  @override
  String get ssoClockSkewDescription =>
      'Sekundy tolerancji na znacznikach czasu asercji. 90 pasuje większości dostawców.';

  @override
  String get ssoScimGenerate => 'Wygeneruj token';

  @override
  String get ssoScimTokenOnceBody =>
      'Skopiowano do schowka. Wyświetlany jest raz i nie da się go odzyskać, więc wklej go do swojego dostawcy teraz.';

  @override
  String get ssoPairingCardTitle => 'Parowanie ręczne';

  @override
  String get ssoPairingCardDescription =>
      'Inna droga do tego serwera: kody zaproszeń i klucze parowania, dla urządzeń, które nie przechodzą przez logowanie jednokrotne.';

  @override
  String settingsCountOfTotal(int count, int total) {
    return '$count z $total';
  }

  @override
  String get providersNoneConnectedNote =>
      'Żaden dostawca nie jest połączony, więc wbudowany runtime agentów nie ma na czym działać. Dodaj klucz API albo zaloguj się do jednego z poniższych.';

  @override
  String get providersFilterHint => 'Filtruj dostawców';

  @override
  String get providersNoneMatch => 'Nic nie pasuje do tego filtru';

  @override
  String get providerDeniedHereTitle => 'Zablokowany w tym obszarze roboczym';

  @override
  String get providerDeniedHereBody =>
      'Agenci nie mogą tu używać tego dostawcy, choć jest połączony. Inne obszary robocze nie są dotknięte.';

  @override
  String get providerNeedsSignIn => 'Zaloguj się, aby używać tego dostawcy';

  @override
  String get providerNeedsApiKey => 'Dodaj klucz API, aby używać tego dostawcy';

  @override
  String get providerApiKeyLabel => 'Klucz API';

  @override
  String get providerGenerationDefaults => 'Domyślne ustawienia dostawcy';

  @override
  String get providerNoModelsYet =>
      'Nie zgłoszono jeszcze modeli. Połącz dostawcę, a potem zsynchronizuj.';

  @override
  String get providerModelsFilterHint => 'Filtruj modele';

  @override
  String get adaptersNoneReadyNote =>
      'Na tej maszynie nie znaleziono żadnego skatalogowanego CLI runnera. Zainstaluj jeden, a potem odśwież.';

  @override
  String get adaptersFilterHint => 'Filtruj runnery';

  @override
  String get adaptersLaunchGroup => 'Uruchamianie';

  @override
  String get adaptersLaunchGroupDescription =>
      'Co dostaje ten runner, gdy agent go uruchamia. Możesz ustawić to przed instalacją CLI.';

  @override
  String get adaptersEnvNone => 'Brak';

  @override
  String adaptersEnvCount(int count) {
    return 'Ustawione: $count';
  }

  @override
  String get adapterArgumentsDescription =>
      'Doklejane do wiersza poleceń runnera przy każdym uruchomieniu.';

  @override
  String get settingsStateFailed => 'Niepowodzenie';

  @override
  String get providerAppsGroupServer => 'Działanie jako serwer';

  @override
  String get providerAppsGroupServerDescription =>
      'Używany przez obszary robocze, które podążają za aplikacjami logowania tego serwera. Obszar roboczy z własnymi aplikacjami konfiguruje własną App w sekcji Obszar roboczy → Integracje.';

  @override
  String get providerAppsGroupPrConversations => 'Rozmowy przy pull requestach';

  @override
  String get providerAppsGroupPrConversationsDescription =>
      'Jak deweloperzy mogą rozmawiać z tym serwerem na GitHubie w obszarach roboczych, które podążają za tym serwerem. Obszar roboczy z własnymi aplikacjami ma własnego bota w sekcji Obszar roboczy → Integracje. Działa bez webhooka i publicznego URL-a; serwer odpytuje sam.';

  @override
  String get providerAppBotLogin => 'Login bota';

  @override
  String get providerAppBotLoginEmpty =>
      'Przetestuj połączenie, aby ustalić login bota.';

  @override
  String get providerAppAskOnGitHub => 'Pytanie na GitHubie';

  @override
  String get providerAppAskOnGitHubHint =>
      'Oznacz powyższy login bota w komentarzu pull requesta — przyrostek [bot] jest opcjonalny — aby poprosić o recenzję lub zadać pytanie, odpowiadaj wewnątrz jego wątków recenzji albo dodaj etykietę `ai-review`, aby poprosić o recenzję.';

  @override
  String get providerAppsGroupSignIn => 'Logowanie ludzi';

  @override
  String get providerAppsGroupSignInDescription =>
      'Pozwala każdemu członkowi połączyć własne konto i dostać własne dane uwierzytelniające.';

  @override
  String get providerAppCapActsAsServer => 'Działa jako serwer';

  @override
  String get providerAppCapSignsIn => 'Loguje ludzi';

  @override
  String get portLabel => 'Port';

  @override
  String get mcpBridgedToolsLabel => 'Narzędzia';

  @override
  String get guardrailFamilyFiles => 'Pliki';

  @override
  String get guardrailFamilyGit => 'Git i pull requesty';

  @override
  String get guardrailFamilyMachine => 'Maszyna i sieć';

  @override
  String get guardrailFamilyControl => 'Sekrety i obszar roboczy';

  @override
  String get guardrailScopeFieldLabel => 'Edytowanie reguł dla';

  @override
  String get guardrailScopeFieldDescription =>
      'Węższy zakres wygrywa z szerszym. Reguły ustawione tutaj nakładają się na to, co jest dziedziczone.';

  @override
  String get guardrailClearAllHere => 'Wyczyść wszystko';

  @override
  String get guardrailFamilyCommands => 'Polecenia';

  @override
  String get guardrailStandingApproval => 'Zatwierdzenie czasowe';

  @override
  String guardrailEntryAllow(String what) {
    return 'Zezwolono: $what';
  }

  @override
  String guardrailEntryPrompt(String what) {
    return 'Pytaj najpierw: $what';
  }

  @override
  String guardrailEntryDeny(String what) {
    return 'Odmówiono: $what';
  }

  @override
  String guardrailCoversBranches(String patterns) {
    return 'gałęzie $patterns';
  }

  @override
  String guardrailCoversPaths(String patterns) {
    return 'ścieżki $patterns';
  }

  @override
  String guardrailCoversHosts(String patterns) {
    return 'hosty $patterns';
  }

  @override
  String guardrailCoversCommands(String patterns) {
    return 'polecenia $patterns';
  }

  @override
  String guardrailCoversTools(String names) {
    return 'narzędzia $names';
  }

  @override
  String guardrailCoversCommandPrefix(String prefix) {
    return 'polecenia zaczynające się od $prefix';
  }

  @override
  String guardrailCoversMaxCount(String count) {
    return 'najwyżej $count naraz';
  }

  @override
  String guardrailCoversMaxCents(String amount) {
    return 'najwyżej $amount centów';
  }

  @override
  String get guardrailCoversEverything => 'każde działanie tego rodzaju';

  @override
  String guardrailEntryGivenBy(String name) {
    return 'przez $name';
  }

  @override
  String guardrailEntryEnds(String time) {
    return 'do $time';
  }

  @override
  String get guardrailEntryNoEnd => 'do odwołania';

  @override
  String guardrailRevokeEntry(String entry) {
    return 'Cofnij: $entry';
  }

  @override
  String get guardrailRevokeFailed => 'Nie udało się cofnąć. Spróbuj ponownie.';

  @override
  String get guardrailEntryInactive => 'bez skutku, gdy ustawiono «Odmów»';

  @override
  String guardrailClassPartlyAllowed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Zezwolono w $count przypadkach wymienionych poniżej',
      many: 'Zezwolono w $count przypadkach wymienionych poniżej',
      few: 'Zezwolono w $count przypadkach wymienionych poniżej',
      one: 'Zezwolono w $count przypadku wymienionym poniżej',
    );
    return '$_temp0';
  }

  @override
  String guardrailStandingFromWorkspace(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count zatwierdzeń czasowych dla całego obszaru roboczego także tu obowiązuje.',
      many:
          '$count zatwierdzeń czasowych dla całego obszaru roboczego także tu obowiązuje.',
      few:
          '$count zatwierdzenia czasowe dla całego obszaru roboczego także tu obowiązują.',
      one:
          '$count zatwierdzenie czasowe dla całego obszaru roboczego także tu obowiązuje.',
    );
    return '$_temp0';
  }

  @override
  String guardrailStandingInNarrowerScopes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count zatwierdzeń czasowych jest ustawionych dla pojedynczych przestrzeni lub agentów. Wybierz «Przestrzeń» lub «Agent» powyżej, aby je zobaczyć.',
      many:
          '$count zatwierdzeń czasowych jest ustawionych dla pojedynczych przestrzeni lub agentów. Wybierz «Przestrzeń» lub «Agent» powyżej, aby je zobaczyć.',
      few:
          '$count zatwierdzenia czasowe są ustawione dla pojedynczych przestrzeni lub agentów. Wybierz «Przestrzeń» lub «Agent» powyżej, aby je zobaczyć.',
      one:
          '$count zatwierdzenie czasowe jest ustawione dla jednej przestrzeni lub agenta. Wybierz «Przestrzeń» lub «Agent» powyżej, aby je zobaczyć.',
    );
    return '$_temp0';
  }

  @override
  String get sandboxingCardLabel => 'Piaskownica';

  @override
  String get sandboxingCardDescription =>
      'Czy praca agentów działa w izolacji od tego hosta i do czego izolowany agent nadal może sięgnąć.';

  @override
  String get sandboxBackendNoneActive => 'Host, bez izolacji';

  @override
  String get sandboxSummaryHost => 'Host';

  @override
  String get sandboxGroupIsolation => 'Izolacja';

  @override
  String get sandboxGroupIsolationDescription =>
      'Gdzie faktycznie dzieją się procesy agenta i zapisy plików.';

  @override
  String get sandboxGroupAgentActions => 'Co mogą robić agenci';

  @override
  String get sandboxGroupAgentActionsDescription =>
      'To, czy push, otwarcie pull requesta i dostęp do sieci są dozwolone, wymagają pytania czy są zabronione, ustawia się w uprawnieniach agentów.';

  @override
  String get sandboxBackendFieldDescription =>
      'Tryb auto wybiera najsilniejszy wspierany przez ten host. Przypnij jeden, żeby się pod Tobą nie zmieniał.';

  @override
  String get sandboxSummaryInForce => 'Obowiązuje';

  @override
  String get rigsInstallHintLabel => 'Jak to zainstalować';

  @override
  String get rigsStarting => 'Uruchamianie';

  @override
  String get rigsResidentMemory => 'Pamięć rezydentna';

  @override
  String get notInstalledLabel => 'Niezainstalowany';

  @override
  String ssoOtherKindUnsaved(String method) {
    return '$method ma niezapisane zmiany';
  }

  @override
  String get collapseComment => 'Zwiń komentarz';

  @override
  String get expandComment => 'Rozwiń komentarz';

  @override
  String get suggestedChange => 'Proponowana zmiana';

  @override
  String get emptyComment => 'Pusty komentarz';

  @override
  String repliesCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count odpowiedzi',
      many: '$count odpowiedzi',
      few: '$count odpowiedzi',
      one: '$count odpowiedź',
    );
    return '$_temp0';
  }

  @override
  String diffFileUnresolvedConversations(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nierozwiązanych rozmów',
      many: '$count nierozwiązanych rozmów',
      few: '$count nierozwiązane rozmowy',
      one: '$count nierozwiązana rozmowa',
    );
    return '$_temp0';
  }

  @override
  String get pendingReview => 'Recenzja w toku';

  @override
  String failedToResolveConversation(String error) {
    return 'Nie udało się zaktualizować rozmowy: $error';
  }

  @override
  String get addSingleComment => 'Dodaj pojedynczy komentarz';

  @override
  String get addToReview => 'Dodaj do recenzji';

  @override
  String get startAReview => 'Rozpocznij recenzję';

  @override
  String get commentModeAgent => 'Agent';

  @override
  String get commentModeComment => 'Komentarz';

  @override
  String get commentModeReview => 'Recenzja';

  @override
  String get commentDestination => 'Miejsce docelowe komentarza';

  @override
  String get commentHintAgent => 'Wyślij do agenta…';

  @override
  String get commentHintReview => 'Dodaj do recenzji…';

  @override
  String get reviewNeedsABody =>
      'Najpierw napisz podsumowanie albo dodaj do kolejki komentarz w linii';

  @override
  String get reviewSubmitted => 'Recenzja wysłana';

  @override
  String get finishYourReview => 'Zakończ recenzję';

  @override
  String get commentVerdict => 'Komentarz';

  @override
  String pendingCommentsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count oczekującego komentarza',
      many: '$count oczekujących komentarzy',
      few: '$count oczekujące komentarze',
      one: '$count oczekujący komentarz',
    );
    return '$_temp0';
  }

  @override
  String andNMore(int count) {
    return 'i jeszcze $count';
  }

  @override
  String get queuedCommentHint =>
      'Ten komentarz wyjdzie, gdy wyślesz recenzję.';

  @override
  String commentOnLinesRange(int start, int end) {
    return 'Wiersze $start do $end';
  }

  @override
  String get claudeAccountsTitle => 'Konta Claude Code';

  @override
  String get claudeAccountsDescription =>
      'Każde konto to osobne logowanie Claude Code. Uruchomienia używają kont podpiętych poniżej, w tej kolejności.';

  @override
  String get claudeAccountsEmpty => 'Nie ma jeszcze kont';

  @override
  String get claudeAccountAdd => 'Dodaj konto';

  @override
  String get claudeAccountSignIn => 'Zaloguj się';

  @override
  String get claudeAccountSignInAgain => 'Zaloguj się ponownie';

  @override
  String get claudeAccountSignInHint =>
      'Uruchom to w terminalu na serwerze. Otwiera przeglądarkę, aby dokończyć logowanie, i zapisuje dane uwierzytelniające w katalogu tego konta.';

  @override
  String get claudeAccountSignedOut => 'Wylogowano';

  @override
  String get claudeAccountExpired => 'Logowanie wygasło';

  @override
  String claudeAccountExpiredDetail(String when) {
    return 'Logowanie wygasło $when. Zaloguj się ponownie, aby używać tego konta.';
  }

  @override
  String get claudeAccountMakeDefault => 'Ustaw jako domyślne';

  @override
  String get claudeAccountDefault => 'Domyślne';

  @override
  String claudeAccountRemoveConfirm(String label) {
    return 'Usunąć $label?';
  }

  @override
  String get claudeAccountRemoveDetail =>
      'To wylogowuje konto i usuwa jego katalog na serwerze. Samo logowanie nie jest dotknięte.';

  @override
  String claudeAccountStatusUnknown(String error) {
    return 'Nie udało się sprawdzić tego konta: $error';
  }

  @override
  String claudeAccountUsedPercent(String percent) {
    return 'wykorzystano $percent%';
  }

  @override
  String get accountPoolStrategy => 'Rotacja';

  @override
  String get accountPoolPinned => 'Przypięte';

  @override
  String get accountPoolRoundRobin => 'Round robin';

  @override
  String get accountPoolSerial => 'Jedno naraz';

  @override
  String get accountPoolPinnedHint =>
      'Zawsze zaczynaj od pierwszego konta. Pozostałe zostają jako zapas, jeśli ono zawiedzie.';

  @override
  String get accountPoolRoundRobinHint =>
      'Rozkładaj uruchomienia po kontach, za każdym wysłaniem przechodząc do następnego.';

  @override
  String get accountPoolSerialHint =>
      'Wyczerp pierwsze konto, zanim sięgniesz po następne.';

  @override
  String get accountPoolMoveUp => 'Przenieś w górę';

  @override
  String get accountPoolMoveDown => 'Przenieś w dół';

  @override
  String get accountPoolUsingAll =>
      'Nic jeszcze nie podpięto — używane jest każde konto, w tej kolejności.';

  @override
  String accountPoolCoolingOff(String when) {
    return 'poza limitem do $when';
  }

  @override
  String get accountPoolSignedOut => 'wylogowane';

  @override
  String get accountPoolExpired => 'logowanie wygasło';

  @override
  String accountPoolLoadFailed(String error) {
    return 'Nie udało się wczytać rotacji: $error';
  }

  @override
  String get providerSignedInAccount => 'zalogowane konto';

  @override
  String failedToPostReply(String error) {
    return 'Nie udało się wysłać odpowiedzi: $error';
  }

  @override
  String failedToPostComment(String error) {
    return 'Nie udało się dodać komentarza: $error';
  }

  @override
  String commentOnLine(int line) {
    return 'Wiersz $line';
  }

  @override
  String get viewInDiff => 'Zobacz w diffie';

  @override
  String get subscriptionUsagePreviousAccount => 'Poprzednie konto';

  @override
  String get subscriptionUsageNextAccount => 'Następne konto';

  @override
  String inReplyTo(String path) {
    return 'W odpowiedzi do $path';
  }

  @override
  String get subscriptionUsageNoneReported => 'To konto nie zgłasza użycia.';

  @override
  String get subscriptionUsageCredits => 'Kredyty';

  @override
  String get subscriptionUsageBalance => 'Saldo';

  @override
  String subscriptionUsageBalanceLeft(String amount) {
    return 'Zostało $amount';
  }

  @override
  String get reviewHubStaticRule => 'Reguła statyczna';

  @override
  String get reviewHubStarted => 'Recenzja rozpoczęta';

  @override
  String reviewHubStaticRuleTooltip(String rule) {
    return 'Znalezione przez deterministyczną regułę ($rule) w wierszu, który dodaje ten pull request — nie przez agenta recenzenta.';
  }

  @override
  String get prReviewArtifactTab => 'Recenzja PR';

  @override
  String get prReviewRunning => 'Recenzowanie tego pull requesta…';

  @override
  String get prReviewStarting => 'Rozpoczynanie recenzji…';

  @override
  String get prReviewStartingBody =>
      'Przygotowywanie drzewa roboczego pull requesta. Recenzenci wystartują, gdy tylko będzie gotowe.';

  @override
  String get prReviewFailed => 'Recenzja nie powiodła się.';

  @override
  String get prReviewRerunning => 'Ponowne recenzowanie…';

  @override
  String get prReviewNoOpenFindings => 'Brak otwartych ustaleń';

  @override
  String prReviewOpenFindings(int count) {
    return 'Otwarte ustalenia: $count';
  }

  @override
  String subscriptionUsageSpend(String used, String limit) {
    return '$used z $limit';
  }

  @override
  String reviewCommentsPosted(int posted, int skipped, int failed) {
    return 'Komentarze opublikowane jako bot: $posted. Pominięte (brak zakotwiczenia w pliku): $skipped. Niepowodzenia: $failed.';
  }

  @override
  String reviewFindingsOutOfDiff(int count, String files) {
    return 'Ustalenia w liczbie $count dotyczą kodu, którego ten pull request nie zmienia ($files). GitHub przyjmuje komentarze inline tylko w diffie.';
  }

  @override
  String get reviewNoFindingsTitle => 'Nie ma jeszcze ustaleń recenzji';

  @override
  String get reviewNoFindingsHint =>
      'Ustalenia pojawiają się tu, gdy agenci je publikują.';

  @override
  String reviewShowDismissed(int count) {
    return 'Pokaż odrzucone ($count)';
  }

  @override
  String reviewHideDismissed(int count) {
    return 'Ukryj odrzucone ($count)';
  }

  @override
  String reviewDisagreementsDetected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Wykryto $count rozbieżności recenzentów',
      many: 'Wykryto $count rozbieżności recenzentów',
      few: 'Wykryto $count rozbieżności recenzentów',
      one: 'Wykryto $count rozbieżność recenzentów',
    );
    return '$_temp0';
  }

  @override
  String get reviewFilterKind => 'Rodzaj';

  @override
  String get reviewFilterStatus => 'Status';

  @override
  String get reviewKindBug => 'Błąd';

  @override
  String get reviewKindSuggestion => 'Sugestia';

  @override
  String get reviewKindRecommendation => 'Rekomendacja';

  @override
  String get reviewKindQuestion => 'Pytanie';

  @override
  String get reviewKindTicket => 'Zgłoszenie';

  @override
  String get spaceAllPrsMerged =>
      'Wszystkie żądania scalenia w tej przestrzeni zostały scalone. Zarchiwizować tę przestrzeń?';

  @override
  String get spaceKeepAfterMerge => 'Nie, zachowaj tę przestrzeń';

  @override
  String get spaceKeepAfterMergeHint =>
      'Nie zapytamy ponownie o tę przestrzeń.';

  @override
  String get archiveSpace => 'Archiwizuj przestrzeń';

  @override
  String get archivedSpaces => 'Zarchiwizowane przestrzenie';

  @override
  String get archivedSpacesEmpty => 'Brak zarchiwizowanych przestrzeni';

  @override
  String get restoreSpace => 'Przywróć';

  @override
  String get archivedConversations => 'Zarchiwizowane rozmowy';

  @override
  String get archivedConversationsEmpty => 'Brak zarchiwizowanych rozmów';

  @override
  String get restoreConversation => 'Przywróć';

  @override
  String archivedWhen(String time) {
    return 'Zarchiwizowano $time';
  }

  @override
  String get deleteSpacePermanently => 'Usuń trwale';

  @override
  String get renameSpace => 'Zmień nazwę przestrzeni';

  @override
  String get renameConversation => 'Zmień nazwę rozmowy';

  @override
  String get spaceActions => 'Akcje przestrzeni';

  @override
  String get editSpaceRepos => 'Edytuj repozytoria';

  @override
  String get editSpaceReposTitle => 'Repozytoria przestrzeni';

  @override
  String get editSpaceReposWarning =>
      'Dodanie repozytorium wycheckowuje je do tej przestrzeni; usunięcie kasuje jego folder.';

  @override
  String get newSkill => 'Nowa umiejętność';

  @override
  String get newItemAction => 'Nowy';

  @override
  String get zoomIn => 'Przybliż';

  @override
  String get zoomOut => 'Oddal';

  @override
  String get resetZoom => 'Resetuj zoom';

  @override
  String get imageHostedOnGitHub => 'Obraz hostowany na GitHubie';

  @override
  String get imageOpenExternally => 'Obraz · otwórz zewnętrznie';

  @override
  String get memoryScopeAll => 'Wszystkie zakresy';

  @override
  String get memoryScopeWorkspace => 'Cały obszar roboczy';

  @override
  String get memoryScopeFilterLabel => 'Filtruj według zakresu';

  @override
  String memoryScopeRepoTooltip(String repo) {
    return 'Zakres: repozytorium $repo';
  }

  @override
  String get toolScreenshot => 'Zrzut ekranu od agenta';

  @override
  String get toolImageUnavailable => 'Obraz niedostępny';

  @override
  String toolImagesUnavailable(int count) {
    return 'Niedostępne obrazy: $count';
  }

  @override
  String get shakeUnavailable => 'Trząsanie nie jest dostępne na tym serwerze';

  @override
  String get shakeNothing =>
      'Nie ma czego strząsać — ostatnie tury są chronione';

  @override
  String shakeDone(int tokens) {
    return 'Zwolniono około $tokens tokenów';
  }

  @override
  String get compactionDivider => 'Skompresowano';

  @override
  String compactionDividerCount(int count) {
    return 'Skompresowano · zwinięto wiadomości: $count';
  }

  @override
  String get composerDropToAttach => 'Upuść, aby załączyć';

  @override
  String get composerAttachmentUploading => 'Przesyłanie…';

  @override
  String get composerAttachmentReady => 'Gotowe';

  @override
  String get composerAttachmentUploadFailed => 'Nie udało się przesłać';

  @override
  String composerAttachmentTooLarge(String limit) {
    return 'Plik przekracza limit $limit';
  }

  @override
  String get composerAttachmentUnreadable =>
      'Nie udało się odczytać tego pliku';

  @override
  String get composerAttachmentWaitForUploads =>
      'Poczekaj na zakończenie przesyłania załączników';

  @override
  String get composerAttachmentResolveFailures =>
      'Przed wysłaniem ponów przesyłanie nieudanych załączników lub je usuń';

  @override
  String get attachmentUnavailable => 'Załącznik niedostępny';

  @override
  String get attachmentUnavailableDetail =>
      'Ten załącznik nie jest już trzymany w pamięci. Załącz go ponownie, aby zobaczyć podgląd.';

  @override
  String get attachmentPreviewFailed => 'Nie udało się otworzyć tego pliku';

  @override
  String get attachmentPreviewUnsupported =>
      'Brak podglądu dla tego typu pliku';

  @override
  String get attachmentTooLargeToPreview => 'Za duży na podgląd';

  @override
  String get attachmentOpenExternally => 'Otwórz w domyślnej aplikacji';

  @override
  String get asideEmpty => 'Nie ma jeszcze na czym pracować';

  @override
  String get asideFailed => 'Nie udało się uzyskać odpowiedzi';

  @override
  String get handoffTitle => 'Przekazanie';

  @override
  String get asideTitle => 'Pytanie poboczne';

  @override
  String get attachFilesOrDrop => 'Załącz pliki — albo upuść je tutaj';

  @override
  String composerExpand(String shortcut) {
    return 'Rozwiń edytor ($shortcut)';
  }

  @override
  String composerCollapse(String shortcut) {
    return 'Zwiń edytor ($shortcut)';
  }

  @override
  String get guidedGoalTitle => 'Ostrzeż zadanie';

  @override
  String get guidedGoalIntro =>
      'Agent pracujący bez nadzoru musi dokładnie wiedzieć, kiedy skończył. Najpierw kilka pytań.';

  @override
  String get guidedGoalAnswerHint => 'Twoja odpowiedź';

  @override
  String get guidedGoalNext => 'Dalej';

  @override
  String get guidedGoalStart => 'Rozpocznij cel';

  @override
  String get guidedGoalSkip => 'Pomiń i uruchom jak napisano';

  @override
  String guidedGoalStillMissing(String items) {
    return 'Nadal nieokreślone: $items';
  }

  @override
  String get conversationTreeTitle => 'Drzewo rozmowy';

  @override
  String conversationTreeBranches(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count gałęzi',
      many: '$count gałęzi',
      few: '$count gałęzie',
      one: '$count gałąź',
    );
    return '$_temp0';
  }

  @override
  String get conversationTreeSwitch => 'Kontynuuj stąd';

  @override
  String get conversationTreeFork => 'Rozwidlij do nowej rozmowy';

  @override
  String get conversationTreeCurrent => 'Na tej gałęzi';

  @override
  String get conversationTreeEmpty => 'Nic tu jeszcze nie ma';

  @override
  String get conversationTreeForked => 'Rozwidlono do nowej rozmowy';

  @override
  String get conversationTreeSwitched => 'Trwa kontynuacja od tej wiadomości';

  @override
  String exportSaved(String path) {
    return 'Zapisano w $path';
  }

  @override
  String get exportFailed => 'Nie udało się zapisać eksportu';

  @override
  String get dumpCopied => 'Skopiowano transkrypcję do schowka';

  @override
  String get messageQueueHint => 'Pisz dalej, aby kolejkować kolejne zmiany';

  @override
  String get steerNow => 'Kieruj';

  @override
  String get steerForce => 'Zatrzymaj i wyślij';

  @override
  String get steeringQueueLabel => 'Zakolejkowane wiadomości sterujące';

  @override
  String get steeringDeliverUnavailable =>
      'Żaden działający agent nie może tego teraz przyjąć — zostaje w kolejce.';

  @override
  String get reorderSteeringCard => 'Zmień kolejność zakolejkowanej wiadomości';

  @override
  String get editSteeringCard => 'Edytuj zakolejkowaną wiadomość';

  @override
  String get deleteSteeringCard => 'Usuń zakolejkowaną wiadomość';

  @override
  String get steeringBadge => 'Sterowane';

  @override
  String get settingsSandboxLabel => 'Piaskownica';

  @override
  String get sandboxExecGrantsTitle => 'Zezwolenia na wykonywanie';

  @override
  String get sandboxExecGrantsSubtitle =>
      'Programy, które agenci mogą uruchamiać ze swojej roboczej kopii Twoich repozytoriów. Każdy wpis został zatwierdzony przez Ciebie, gdy piaskownica zapytała.';

  @override
  String get sandboxExecGrantsEmpty =>
      'Nie zarejestrowano jeszcze decyzji. Zapytamy Cię przy pierwszym razem, gdy agent będzie musiał uruchomić program ze swojej roboczej kopii.';

  @override
  String get sandboxExecGrantRevoke => 'Odwołaj';

  @override
  String get sandboxExecGrantAllowed => 'Dozwolone';

  @override
  String get sandboxExecGrantBlocked => 'Zablokowane';

  @override
  String get sandboxExecGrantRevokeConfirmTitle => 'Odwołać tę decyzję?';

  @override
  String get sandboxExecGrantRevokeConfirmBody =>
      'Zapytamy Cię ponownie, gdy agent następnym razem będzie musiał uruchomić program z tej kopii.';

  @override
  String get sandboxExecGrantsSearchHint => 'Szukaj ścieżek';

  @override
  String get sandboxExecGrantsNoMatch =>
      'Brak zezwoleń pasujących do wyszukiwania';

  @override
  String get demoBadgeLabel => 'Demo';

  @override
  String get demoFilePickerTitle => 'Pliki demo';

  @override
  String get demoFilePickerBody =>
      'Demo udaje przesyłanie plików: wybierz dowolny, a zostanie załączony do wiadomości bez dotykania dysku.';

  @override
  String get demoFilePickerAttach => 'Załącz';

  @override
  String get demoReadOnlySave => 'Tylko do odczytu w demo';

  @override
  String get demoBadgeTooltip =>
      'Zwiedzasz demo. Dane są fikcyjne, a agenci działają według scenariusza.';

  @override
  String get demoFirstRunTitle => 'Jesteś w demo na żywo';

  @override
  String demoFirstRunBody(int minutes) {
    return 'To prawdziwa aplikacja działająca na prawdziwym kodzie — wymyślone są tylko dane. Agenci streamują autentyczne uruchomienia ze skryptu, więc nic nie dociera do modelu i nic nie działa na maszynie. Twój obszar roboczy jest tylko Twój i znika po $minutes min.';
  }

  @override
  String get demoFirstRunDismiss => 'Rozumiem';

  @override
  String get demoTourTitle => 'Od czego zacząć';

  @override
  String get demoTourSubtitle =>
      'Cztery miejsca, które pokazują, co aplikacja naprawdę robi.';

  @override
  String get demoTourSkip => 'Pomiń';

  @override
  String get demoTourStarRepo => 'Daj gwiazdkę na GitHubie';

  @override
  String get demoTourOpen => 'Otwórz';

  @override
  String get demoTourSpacesTitle => 'Porozmawiaj z agentem';

  @override
  String get demoTourSpacesBody =>
      'Wyślij wiadomość w przestrzeni i patrz, jak napływa uruchomienie — myślenie, wywołania narzędzi i koszt, dokładnie tak jak renderuje się prawdziwe.';

  @override
  String get demoTourReviewTitle => 'Zrecenzuj pull request';

  @override
  String get demoTourReviewBody =>
      'Otwórz #412. Zostaw komentarz inline albo wyślij recenzję; Twoje słowa wylądują w wątku i tam zostaną.';

  @override
  String get demoTourTicketsTitle => 'Śledź pracę';

  @override
  String get demoTourTicketsBody =>
      'Zgłoszenia, zadania i plany są powiązane z tymi samymi rozmowami, które toczą agenci.';

  @override
  String get demoTourInboxTitle => 'Zobacz całą operację';

  @override
  String get demoTourInboxBody =>
      'Każdy alarm z każdego filaru ląduje w jednej skrzynce — recenzje, zgłoszenia, uruchomienia i spotkania.';

  @override
  String get demoUnavailableTitle => 'Niedostępne w demo';

  @override
  String get demoUnavailableTerminal =>
      'Terminal uruchamia prawdziwą powłokę na hoście serwera. Demo nie ma w ogóle powierzchni wykonania — właśnie dlatego można je bezpiecznie udostępnić publicznie.';

  @override
  String get demoUnavailableRig =>
      'Klatka to jednorazowa maszyna wirtualna, którą prowadzi agent. Demo nie uruchamia żadnej: publiczny punkt końcowy, który potrafi wystartować VM, to nie demo.';

  @override
  String get demoUnavailableEditor =>
      'Edytor w przeglądarce uruchamia proces code-server na prawdziwym checkoucie. Demo nie ma ani jednego, ani drugiego.';

  @override
  String get demoUnavailableFeeds =>
      'Demo czyta prawdziwe kanały, ale jego lista subskrypcji jest sztywna. Dodawanie i usuwanie jest tu wyłączone.';

  @override
  String get demoUnavailableForge =>
      'Demo nie trzyma żadnych danych uwierzytelniających i nigdy nie kontaktuje się z GitHubem, GitLabem ani Linear. Jego pull requesty są fixture\'ami, a Twoje komentarze do nich są zapisywane lokalnie.';

  @override
  String get demoUnavailableModels =>
      'Demo nie odwołuje się do żadnego modelu. Uruchomienia agentów to odtwarzanie ze skryptu, dlatego nic nie kosztują i nie docierają do żadnego dostawcy.';

  @override
  String get demoUnavailableMcp =>
      'Powierzchnia narzędzi MCP nie jest zamontowana w demo, więc żaden zewnętrzny klient nie może się jej podpiąć.';

  @override
  String get demoUnavailableRepos =>
      'Demo nie wycheckowuje żadnego kodu i nie uruchamia gita. Repozytorium, które widzisz, to fixture za pull requestami.';

  @override
  String get demoUnavailableSkills =>
      'Instalacja umiejętności pobiera i skanuje kod. Demo nic nie pobiera.';

  @override
  String get demoUnavailableSso =>
      'Logowanie jednokrotne to konfiguracja serwera. Demo loguje Cię zamiast tego jako tymczasowego gościa.';

  @override
  String get demoUnavailableAudio =>
      'Nagrywanie i dyktowanie wymagają przechwytywania dźwięku i modelu mowy na hoście. Demo nie dostarcza ani jednego, ani drugiego, więc jego spotkania to transkrypcje bez odtwarzania.';

  @override
  String get demoUnavailableServerAdmin =>
      'To administracja serwerem. Demo daje każdemu odwiedzającemu własny jednorazowy obszar roboczy i nic ponadto.';

  @override
  String get demoUnavailablePipelines =>
      'Potoki nie mogą tu działać. Odwiedzający, który potrafi napisać krok bash i uruchomić go — ręcznie albo przez wyzwalacz zdarzenia — wykonuje kod na tym hoście.';

  @override
  String get settingsBackupRestore => 'Kopia zapasowa i przywracanie';

  @override
  String get settingsBackupRestoreDescription =>
      'Migawki każdej bazy danych na tym serwerze, plus eksport, import i usuwanie pojedynczego obszaru roboczego.';

  @override
  String get backupSnapshotsLabel => 'Migawki instalacji';

  @override
  String get backupSnapshotsExplainer =>
      'Migawka kopiuje każdą bazę danych do foldera ze znacznikiem czasu na hoście serwera. Przywrócenie całej instalacji oznacza skopiowanie tego foldera z powrotem przy zatrzymanym serwerze; pojedynczy obszar roboczy można przywrócić stąd.';

  @override
  String get backupNowAction => 'Wykonaj kopię teraz';

  @override
  String backupSnapshotWritten(String path) {
    return 'Migawkę zapisano w $path';
  }

  @override
  String get backupNoSnapshots =>
      'Nie ma jeszcze migawek instalacji. Utwórz jedną teraz lub użyj zaplanowanego potoku do kopii obszaru roboczego.';

  @override
  String get backupSnapshotComplete => 'Kompletna';

  @override
  String get backupDeleteSnapshotLabel => 'Usuń migawkę';

  @override
  String get backupDeleteSnapshotDescription =>
      'Trwale usuń tę migawkę z serwera. Jeśli chcesz ją zachować, najpierw ją pobierz.';

  @override
  String get backupDeleteSnapshotAction => 'Usuń migawkę';

  @override
  String get backupDeleteSnapshotTitle => 'Usunąć tę migawkę?';

  @override
  String backupDeleteSnapshotBody(String name) {
    return 'Usunąć $name z serwera? Wszystkie bazy danych w tej migawce zostaną utracone. Nie można tego cofnąć.';
  }

  @override
  String backupDeleteSnapshotDone(String name) {
    return 'Usunięto migawkę $name.';
  }

  @override
  String backupSnapshotWorkspaces(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count obszaru roboczego',
      many: '$count obszarów roboczych',
      few: '$count obszary robocze',
      one: '$count obszar roboczy',
      zero: 'Brak obszarów roboczych',
    );
    return '$_temp0';
  }

  @override
  String backupSnapshotSkipped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Nie uwzględniono $count obszaru roboczego',
      many: 'Nie uwzględniono $count obszarów roboczych',
      few: 'Nie uwzględniono $count obszarów roboczych',
      one: 'Nie uwzględniono $count obszaru roboczego',
    );
    return '$_temp0';
  }

  @override
  String get backupServerPathLabel => 'Ścieżka na serwerze';

  @override
  String get backupScheduledLabel => 'Zaplanowane kopie zapasowe';

  @override
  String get backupScheduledExplainer =>
      'Kopie zapisywane przez potok kopii zapasowych każdego obszaru roboczego. Harmonogram i czas przechowywania ustawisz w tym potoku.';

  @override
  String get backupScheduledNone => 'Nie ma jeszcze kopii zapasowych';

  @override
  String backupScheduledCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kopii zapasowej',
      many: '$count kopii zapasowych',
      few: '$count kopie zapasowe',
      one: '1 kopia zapasowa',
    );
    return '$_temp0';
  }

  @override
  String backupScheduledLast(String time) {
    return 'Ostatnia kopia: $time';
  }

  @override
  String get backupListForbidden =>
      'Aby zobaczyć kopie tego obszaru roboczego, potrzebujesz roli administratora.';

  @override
  String get backupScheduledDeleteTitle => 'Usunąć tę kopię zapasową?';

  @override
  String backupScheduledDeleteBody(String date, String name) {
    return 'Usunąć z serwera kopię $name z $date? Tej operacji nie można cofnąć.';
  }

  @override
  String get backupScheduledDeleteDone => 'Kopia zapasowa została usunięta.';

  @override
  String get backupScheduledWorkspaceDeleted => 'Obszar roboczy usunięty';

  @override
  String get backupRestoreAction => 'Przywróć';

  @override
  String get backupRestoreTitle => 'Przywróć obszar roboczy';

  @override
  String backupRestoreBody(String name) {
    return 'To zastępuje wszystko w $name kopią trzymaną w tej migawce. Wszystko, co ten obszar roboczy zrobił od wykonania migawki, przepada i nie da się tego cofnąć.';
  }

  @override
  String backupRestoreDone(String name) {
    return 'Przywrócono $name z migawki.';
  }

  @override
  String get backupWorkspaceUnknown => 'Nie ma go już na tym serwerze';

  @override
  String get backupWorkspaceDataLabel => 'Dane obszaru roboczego';

  @override
  String get backupWorkspaceDataExplainer =>
      'Jeden obszar roboczy to jeden plik bazy danych, więc eksport kopiuje ten plik zamiast zrzucać tabelę po tabeli. Import zastępuje wszystko w docelowym obszarze roboczym plikiem, który wskażesz.';

  @override
  String get backupExportAction => 'Eksportuj';

  @override
  String backupExportDone(String path) {
    return 'Wyeksportowano do $path';
  }

  @override
  String get backupExportedFileLabel => 'Wyeksportowany plik na serwerze';

  @override
  String get backupImportAction => 'Importuj';

  @override
  String backupImportTitle(String name) {
    return 'Importuj do $name';
  }

  @override
  String backupImportBody(String name) {
    return 'To zastępuje wszystko w $name zawartością pliku. Wszystko, co ten obszar roboczy ma teraz, przepada i nie da się tego cofnąć.';
  }

  @override
  String get backupImportSourceLabel => 'Plik bazy danych obszaru roboczego';

  @override
  String get backupImportSourceDescription =>
      'Plik .db, który serwer potrafi odczytać. Ścieżki rozwiązywane są na hoście serwera, nie na tym urządzeniu.';

  @override
  String backupImportDone(String name) {
    return 'Zaimportowano do $name.';
  }

  @override
  String backupDeleteBody(String name) {
    return '$name znika z każdej listy i wyszukiwania. Jego plik bazy danych zostaje na dysku, kopie zapasowe nadal go zawierają, a nic nie odzyskuje tego miejsca automatycznie.';
  }

  @override
  String get backupExportDescription =>
      'Zapisz kopię na serwerze albo pobierz ją na to urządzenie.';

  @override
  String get backupExportOnServerAction => 'Zapisz na serwerze';

  @override
  String get backupDownloadAction => 'Pobierz';

  @override
  String backupDownloadSaved(String path) {
    return 'Zapisano w $path';
  }

  @override
  String get backupDownloadInBrowser =>
      'Twoja przeglądarka właśnie to pobiera.';

  @override
  String get backupRestoreFromDeviceLabel => 'Przywróć z tego urządzenia';

  @override
  String get backupRestoreFromDeviceDescription =>
      'Wybierz tu plik bazy danych obszaru roboczego, a Control Center wyśle go na serwer. To ta opcja, która działa, gdy serwer nie jest tą maszyną.';

  @override
  String get backupUploadAction => 'Wybierz plik i wyślij';

  @override
  String get backupTransferUnavailable =>
      'Przesyłanie plików nie jest jeszcze skonfigurowane dla tego połączenia. Połącz się ponownie z serwerem, aby pobrać lub wysłać kopię zapasową.';

  @override
  String get backupTransferForbidden =>
      'Serwer odmówił. Pobranie obszaru roboczego wymaga roli administratora obszaru roboczego. Przywrócenie go wymaga właściciela serwera, który musi być też właścicielem tego obszaru roboczego. Całej migawki wymaga właściciela serwera.';

  @override
  String get backupTransferUnsupported =>
      'Ten serwer nie ma powierzchni kopii zapasowych.';

  @override
  String get backupTransferTooLarge =>
      'Plik jest większy, niż serwer akceptuje.';

  @override
  String get credentialGateWaitingTitle => 'Czekanie na dane uwierzytelniające';

  @override
  String credentialGateHarnessTitle(String provider) {
    return '$provider nie ma danych uwierzytelniających';
  }

  @override
  String get credentialGateSignedOutTitle => 'Claude Code jest wylogowany';

  @override
  String get credentialGateExpiredTitle =>
      'Twoje logowanie Claude Code wygasło';

  @override
  String get credentialGatePlanSpentTitle =>
      'Osiągnięto limit planu Claude Code';

  @override
  String credentialGateWaitingAgent(String agent) {
    return '$agent czeka na kontynuację.';
  }

  @override
  String get credentialGateWaitingRun => 'Uruchomienie czeka na kontynuację.';

  @override
  String get credentialGateWatching =>
      'Czekamy na rozwiązanie — uruchomienie pójdzie dalej samo.';

  @override
  String credentialGateFreesUpAt(String time) {
    return 'Uwolni się o $time';
  }

  @override
  String credentialGateGivesUpAt(String time) {
    return 'Uruchomienie podda się o $time';
  }

  @override
  String get credentialGateCheckAgain => 'Sprawdź ponownie';

  @override
  String get credentialGateCancelRun => 'Anuluj uruchomienie';

  @override
  String get credentialGateAccountsTried => 'Spróbowane konta';

  @override
  String get credentialGateClaudeSignInHint =>
      'Zaloguj się w Ustawienia → Adaptery → Claude Code albo uruchom polecenie logowania w terminalu. Uruchomienie podchwyci je samo.';

  @override
  String get credentialGateOpenSettings => 'Otwórz ustawienia';

  @override
  String get credentialGateAccountsRemovedTitle =>
      'Przypisane konta Claude Code zostały usunięte';

  @override
  String get credentialGateAccountsRemovedHint =>
      'Przypisz inne konto w ustawieniach kont tego agenta lub obszaru roboczego albo wyczyść listę, aby użyć domyślnego. Przebieg wznowi się sam.';

  @override
  String get accountPoolAllRemoved =>
      'Wszystkie konta z tej listy zostały usunięte z serwera. Przypisz inne albo wyczyść listę.';

  @override
  String get accountPoolClear => 'Wyczyść listę';

  @override
  String get noModelsMatchSearch => 'Żaden model nie pasuje do wyszukiwania';

  @override
  String profileTeamMembers(int count) {
    return 'Członkowie: $count';
  }

  @override
  String noPrsByTeamInWorkspace(String team) {
    return 'Brak pull requestów zespołu $team w tym obszarze roboczym';
  }

  @override
  String get profilePrStateFilterLabel => 'Filtruj pull requesty według stanu';

  @override
  String get noProfilePrsMatchSearchHint =>
      'Spróbuj użyć innego tytułu lub numeru pull requesta';

  @override
  String get rigNetworkUnrestricted => 'Sieć bez ograniczeń';

  @override
  String get rigNetworkAllowAllHosts => 'Zezwól na wszystkie hosty';

  @override
  String get rigBrowserPermissionsTitle => 'Uprawnienia witryny';

  @override
  String get rigBrowserPermissionsTooltip => 'Uprawnienia witryny i sieć';

  @override
  String get rigBrowserPermissionEmpty =>
      'Żadna witryna nie poprosiła jeszcze o uprawnienie';

  @override
  String rigBrowserPermissionPrompt(String origin, String permission) {
    return '$origin chce użyć: $permission';
  }

  @override
  String get rigBrowserPermissionBlock => 'Zablokuj';

  @override
  String get rigBrowserPermissionCamera => 'Aparat';

  @override
  String get rigBrowserPermissionMicrophone => 'Mikrofon';

  @override
  String get rigBrowserPermissionNotifications => 'Powiadomienia';

  @override
  String get rigBrowserPermissionGeolocation => 'Lokalizacja';

  @override
  String get rigBrowserPermissionPersistentStorage => 'Trwały magazyn';

  @override
  String get rigBrowserPermissionClipboard => 'Schowek';

  @override
  String get rigBrowserPermissionDisplayCapture => 'Przechwytywanie ekranu';

  @override
  String get rigBrowserPermissionMidi => 'MIDI';

  @override
  String get rigNetworkBypassTitle => 'Zezwolić na wszystkie hosty sieciowe?';

  @override
  String get rigNetworkBypassBody =>
      'Spowoduje to ponowne uruchomienie odizolowanego środowiska i odrzucenie niezatwierdzonej pracy w jego wnętrzu. System gościa będzie wtedy mógł łączyć się z dowolnym hostem sieciowym aż do zamknięcia.';

  @override
  String get rigNetworkRestartUnrestricted => 'Uruchom ponownie bez ograniczeń';

  @override
  String get rigNetworkUnrestrictedBody =>
      'To odizolowane środowisko może łączyć się z każdym hostem sieciowym. Zamknij je i otwórz nowe, aby przywrócić domyślne ograniczenia.';

  @override
  String get rigNetworkAlreadyUnrestrictedBody =>
      'Ten emulator Androida już sam zarządza swoją siecią, dlatego Control Center nie może wymusić listy dozwolonych hostów. Ponowne uruchomienie nie jest potrzebne.';

  @override
  String get rigClipboardPermissionHostToRigTitle =>
      'Wkleić schowek do tego środowiska?';

  @override
  String get rigClipboardPermissionHostToRigBody =>
      'Control Center odczyta schowek urządzenia i wyśle jego zawartość do środowiska. Zawartość schowka może zawierać hasła lub inne sekrety.';

  @override
  String get rigClipboardPermissionRigToHostTitle =>
      'Skopiować schowek z tego środowiska?';

  @override
  String get rigClipboardPermissionRigToHostBody =>
      'Control Center odczyta schowek środowiska i zastąpi schowek urządzenia jego zawartością. Traktuj zawartość ze środowiska jako niezaufaną.';

  @override
  String get rigClipboardAllowTenMinutes => 'Zezwól na 10 minut';

  @override
  String get rigClipboardAlwaysAllow => 'Zawsze zezwalaj';

  @override
  String get rigClipboardSettingsTitle => 'Dostęp do schowka';

  @override
  String get rigClipboardSettingsHint =>
      'Wybierz, które transfery schowka mogą działać bez pytania. Tymczasowe uprawnienia wygasają po 10 minutach.';

  @override
  String get rigClipboardAlwaysPasteTitle =>
      'Zawsze zezwalaj na wklejanie do środowisk';

  @override
  String get rigClipboardAlwaysPasteDescription =>
      'Wysyłaj schowek tego urządzenia do dowolnego środowiska bez pytania.';

  @override
  String get rigClipboardAlwaysCopyTitle =>
      'Zawsze zezwalaj na kopiowanie ze środowisk';

  @override
  String get rigClipboardAlwaysCopyDescription =>
      'Umieszczaj zawartość schowka z dowolnego środowiska na tym urządzeniu bez pytania.';

  @override
  String get profileOverlayHint =>
      'Te pola to ty w tej przestrzeni. Puste pola dziedziczą nazwę i e-mail konta. Zmiana przestrzeni zmienia tę nakładkę.';

  @override
  String get stackStartNextPart => 'Rozpocznij następną część';

  @override
  String get stackPartNameTitle => 'Nazwa części';

  @override
  String get stackPartNameHint => 'np. migracja';

  @override
  String get stackPublish => 'Opublikuj stos';

  @override
  String get stackSwitchDirty =>
      'Zatwierdź lub odrzuć zmiany przed przełączeniem części';

  @override
  String get stackCutFailed => 'Nie udało się rozpocząć następnej części';

  @override
  String get stackPublishFailed => 'Nie udało się opublikować stosu';

  @override
  String get stackPublished => 'Stos został opublikowany jako wersje robocze';

  @override
  String get stackSection => 'Stos';

  @override
  String get mergeConflictsButton => 'Konflikty';

  @override
  String mergeConflictsFileCount(int count, String base) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pliku jest w konflikcie z $base',
      many: '$count plików jest w konflikcie z $base',
      few: '$count pliki są w konflikcie z $base',
      one: '1 plik jest w konflikcie z $base',
    );
    return '$_temp0';
  }

  @override
  String get mergeConflictsLoading => 'Wyszukiwanie plików z konfliktami…';

  @override
  String get mergeConflictsLoadFailed =>
      'Nie udało się wyświetlić plików z konfliktami';

  @override
  String get mergeConflictsNoneFound =>
      'Nie znaleziono plików z konfliktami. GitHub może nadal aktualizować ten pull request.';

  @override
  String get askAiToFixConflicts => 'Poproś AI o rozwiązanie konfliktów';

  @override
  String get fixConflictsStarted =>
      'Agent rozwiązuje konflikty na czacie tego pull requesta';

  @override
  String failedToStartConflictFix(String error) {
    return 'Nie udało się rozpocząć rozwiązywania konfliktów: $error';
  }

  @override
  String get repoLinkRememberedTitle => 'Zapamiętane obszary robocze';

  @override
  String get repoLinkRememberedHint =>
      'Gdy repozytorium jest połączone z więcej niż jednym obszarem roboczym, przy otwieraniu linku do niego pojawia się pytanie, którego obszaru roboczego użyć. Tutaj znajdują się wybory, które zostały zapamiętane na Twoją prośbę.';

  @override
  String get repoLinkRememberedEmpty => 'Brak zapamiętanych wyborów.';

  @override
  String get repoLinkForget => 'Zapomnij';

  @override
  String get repoLinkWorkspaceUnavailable =>
      'Obszar roboczy nie jest już dostępny';

  @override
  String get repoLinkWorkspaceDialogTitle => 'Wybierz obszar roboczy';

  @override
  String repoLinkWorkspaceDialogBody(String repo) {
    return '$repo jest połączone z więcej niż jednym obszarem roboczym. W którym otworzyć ten link?';
  }

  @override
  String get repoLinkWorkspaceRemember =>
      'Zapamiętaj mój wybór dla tego repozytorium';

  @override
  String get repoLinkWorkspaceOpen => 'Otwórz';

  @override
  String get repoLinkUnlinkedTitle => 'Dodaj repozytorium do obszaru roboczego';

  @override
  String repoLinkUnlinkedBody(String repo) {
    return 'Żaden obszar roboczy nie jest jeszcze połączony z $repo. Dodaj je do jednego, aby otworzyć ten link.';
  }

  @override
  String repoLinkUnlinkedAddTo(String workspace) {
    return 'Dodaj do $workspace';
  }

  @override
  String get repoLinkUnlinkedAddToHint => 'Wybierz jego checkout na serwerze.';

  @override
  String get repoLinkUnlinkedCreate => 'Nowy obszar roboczy';

  @override
  String get repoLinkUnlinkedCreateHint =>
      'Nadaj nazwę, a potem wybierz checkout.';

  @override
  String repoLinkChooseCheckout(String repo) {
    return 'Wybierz checkout $repo na maszynie, na której działa serwer.';
  }

  @override
  String repoLinkCheckoutMismatch(String repo) {
    return 'Żadne z dodanych repozytoriów nie jest $repo, więc link otwarto bez niego.';
  }

  @override
  String get windowMinimize => 'Minimalizuj';

  @override
  String get windowMaximize => 'Maksymalizuj';

  @override
  String get windowRestore => 'Przywróć';

  @override
  String nativeSandboxUnsupported(String platform) {
    return 'Natywny sandbox nie jest jeszcze obsługiwany na $platform.';
  }

  @override
  String get continueWithoutSandbox => 'Kontynuuj bez piaskownicy';

  @override
  String get sandboxCheckAgain => 'Sprawdź ponownie';

  @override
  String get ideQuickOpen => 'Przejdź do pliku';

  @override
  String get ideQuickOpenHint => 'Szukaj plików według nazwy';

  @override
  String get ideQuickOpenRecentlyOpened => 'Ostatnio otwierane';

  @override
  String get ideQuickOpenOpenToSide => 'Otwórz z boku';

  @override
  String get ideQuickOpenRemoveRecent => 'Usuń z ostatnio otwieranych';

  @override
  String get ideQuickOpenNoRecent => 'Brak ostatnio otwieranych plików';

  @override
  String get diffMarkFileViewed => 'Oznacz jako przejrzany';

  @override
  String get diffMarkFileNotViewed => 'Oznacz jako nieprzejrzany';

  @override
  String diffAdditionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dodania',
      many: '$count dodań',
      few: '$count dodania',
      one: '1 dodanie',
    );
    return '$_temp0';
  }

  @override
  String diffDeletionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count usunięcia',
      many: '$count usunięć',
      few: '$count usunięcia',
      one: '1 usunięcie',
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
    return '$path, $status, $additions, $deletions, przejrzany';
  }

  @override
  String diffFileRenamedFrom(String previous) {
    return 'zmieniono nazwę z $previous';
  }

  @override
  String diffTreeFolderSemantics(String name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pliku',
      many: '$count plików',
      few: '$count pliki',
      one: '1 plik',
    );
    return '$name, folder, $_temp0';
  }

  @override
  String diffTreeFileSemantics(String name, String status) {
    return '$name, $status';
  }

  @override
  String diffTreeFileSemanticsViewed(String name, String status) {
    return '$name, $status, przejrzany';
  }

  @override
  String diffLineAdded(int line, String code) {
    return 'Dodany wiersz $line: $code';
  }

  @override
  String diffLineRemoved(int line, String code) {
    return 'Usunięty wiersz $line: $code';
  }

  @override
  String diffLineContext(int line, String code) {
    return 'Wiersz $line: $code';
  }

  @override
  String diffLineHunk(String header) {
    return 'Fragment $header';
  }

  @override
  String get diffLineBlank => 'pusty';

  @override
  String get diffCommentOnLineAction => 'Skomentuj ten wiersz';

  @override
  String diffFileMarkedViewedAnnouncement(String path) {
    return '$path oznaczono jako przejrzany';
  }

  @override
  String diffFileMarkedNotViewedAnnouncement(String path) {
    return '$path oznaczono jako nieprzejrzany';
  }

  @override
  String prLineChangesSemantics(int additions, int deletions) {
    return 'Dodane wiersze: $additions, usunięte wiersze: $deletions';
  }

  @override
  String closeTabNamed(String tab) {
    return 'Zamknij $tab';
  }

  @override
  String get notificationAgentAwaitingInput => 'Agent wymaga uwagi';

  @override
  String get notifyAgentAwaitingInput =>
      'Gdy agent potrzebuje zgody, odpowiedzi lub prawidłowych danych logowania albo reguły blokują działanie';

  @override
  String notificationAgentNeedsApproval(String agent) {
    return '$agent potrzebuje Twojej zgody';
  }

  @override
  String get notificationAgentNeedsApprovalUnnamed =>
      'Agent potrzebuje Twojej zgody';

  @override
  String notificationAgentAskedQuestion(String agent) {
    return '$agent ma pytanie';
  }

  @override
  String get notificationAgentAskedQuestionUnnamed => 'Agent ma pytanie';

  @override
  String notificationAgentBlockedOnCredential(String agent) {
    return '$agent jest zablokowany przez dane logowania';
  }

  @override
  String get notificationAgentBlockedOnCredentialUnnamed =>
      'Agent jest zablokowany przez dane logowania';

  @override
  String notificationWaitReminder(String title) {
    return 'Nadal czeka: $title';
  }

  @override
  String get killTerminal => 'Zakończ terminal';

  @override
  String get stopAgentCommand => 'Zatrzymaj polecenie';

  @override
  String get agentCommandStopping => 'Zatrzymywanie…';

  @override
  String sidebarAgeSeconds(int count) {
    return '$count s';
  }

  @override
  String agentCommandSemantics(String command, String elapsed) {
    return 'Polecenie agenta $command, działa od $elapsed';
  }

  @override
  String get serverLostTitle => 'Utracono połączenie z serwerem';

  @override
  String get serverLostBody =>
      'Control Center nadal próbuje ponownie połączyć się w tle. Spróbuj teraz lub przejdź do ekranu logowania, aby wybrać serwer.';

  @override
  String get serverLostRetrying => 'Ponowne łączenie…';

  @override
  String serverLostNextAttempt(int seconds) {
    return 'Następna próba za $seconds s';
  }

  @override
  String get serverLostReconnect => 'Spróbuj połączyć ponownie';

  @override
  String get serverLostSignIn => 'Przejdź do logowania';

  @override
  String get serverEndedTitle => 'Nie można ponownie połączyć się z serwerem';

  @override
  String get shutdownSubtitleServer => 'Serwer się zatrzymuje';

  @override
  String get skillEvalAbsent => 'Brak vs dostępność';

  @override
  String get skillEvalAmbient => 'Umiejętności dostępne w tle';

  @override
  String skillEvalArtifactRef(String reference) {
    return 'Odwołanie do artefaktu: $reference';
  }

  @override
  String skillEvalAttempt(String task, String arm, int repeat) {
    final intl.NumberFormat repeatNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String repeatString = repeatNumberFormat.format(repeat);

    return '$task · $arm · powtórzenie $repeatString';
  }

  @override
  String get skillEvalAttempts => 'Próby';

  @override
  String get skillEvalAvailableEvent => 'Dostępne';

  @override
  String get skillEvalBaseline => 'Hash poprzedniej wersji';

  @override
  String get skillEvalBodyLoad => 'Wczytano treść';

  @override
  String get skillEvalBudgetCents => 'Budżet (centy amerykańskie)';

  @override
  String get skillEvalBudgetNote =>
      'Płatna ocena korzysta z wybranego dostawcy i budżetu. Wyniki skanowania bezpieczeństwa są osobne.';

  @override
  String get skillEvalUsageBudgetNote =>
      'Budżety subskrypcji śledzą użycie według równoważnych cen API, a nie kwoty faktur. Trwające wywołanie może przekroczyć budżet; po osiągnięciu limitu kolejne nie są uruchamiane. Skanowanie bezpieczeństwa jest niezależne.';

  @override
  String get skillEvalCancel => 'Anuluj przebieg';

  @override
  String get skillEvalCancelled => 'Anulowano';

  @override
  String get skillEvalCancelling => 'Anulowanie';

  @override
  String get skillEvalComparison => 'Porównanie';

  @override
  String get skillEvalCompleted => 'Ukończono';

  @override
  String get skillEvalComposition => 'Skład';

  @override
  String get skillEvalCorpus => 'Zestaw zadań';

  @override
  String skillEvalCoverage(String corpus, int repeats) {
    final intl.NumberFormat repeatsNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String repeatsString = repeatsNumberFormat.format(repeats);

    return '$corpus · $repeatsString powtórzeń';
  }

  @override
  String get skillEvalCoverageComplete =>
      'Zaobserwowano wszystkie zaplanowane próby';

  @override
  String skillEvalCurrentHash(String hash) {
    return 'Hash bieżącego pakietu: $hash';
  }

  @override
  String get skillEvalExport => 'Kopiuj JSON z usuniętymi danymi wrażliwymi';

  @override
  String get skillEvalFailed => 'Niepowodzenie';

  @override
  String get skillEvalForced => 'Wymuszone wczytanie vs brak';

  @override
  String get skillEvalForcedEvent => 'Wymuszone wczytanie';

  @override
  String get skillEvalHashLabel => 'Hash pakietu';

  @override
  String get skillEvalProgressLabel => 'Postęp';

  @override
  String get skillEvalUpdatesToggle => 'Oceny aktualizacji';

  @override
  String get skillEvalHashUnavailable =>
      'Hash pakietu jest niedostępny na tym serwerze. Ocena jest wyłączona.';

  @override
  String get skillEvalHistory => 'Historia wersji';

  @override
  String get skillEvalImproved => 'Poprawa';

  @override
  String get skillEvalIncomplete => 'Niekompletne';

  @override
  String get skillEvalInconclusive => 'Brak decyzji (za mało dowodów)';

  @override
  String get skillEvalInferred => 'Wywnioskowane';

  @override
  String get skillEvalInterrupted => 'Przerwano';

  @override
  String get skillEvalLoadUnobserved =>
      'Nie można zaobserwować wczytania umiejętności; brak zdarzenia nie dowodzi, że ją zignorowano.';

  @override
  String get skillEvalModel => 'Wybrany model';

  @override
  String get skillEvalNoAttempts => 'Nie ma jeszcze prób.';

  @override
  String get skillEvalNoModels =>
      'Brak dostępnych połączonych modeli. Najpierw połącz dostawcę w Ustawieniach.';

  @override
  String get skillEvalNoPrevious =>
      'Brak poprzedniego hasha w historii kampanii. Oceń poprzednią wersję przed jej zastąpieniem.';

  @override
  String get skillEvalNoReport =>
      'Nie ma jeszcze raportu; częściowe wyniki prób są dostępne.';

  @override
  String get skillEvalNoWorkspace => 'Nie wybrano obszaru roboczego.';

  @override
  String get skillEvalNoTasks => 'Nie zgłoszono jeszcze zadań.';

  @override
  String get skillEvalNoVerifiers => 'Nie zarejestrowano danych z weryfikacji.';

  @override
  String get skillEvalNotEvaluated =>
      'Nie oceniono tych dokładnych bajtów. Skanowanie nie stanowi dowodu działania.';

  @override
  String get skillEvalNotVerified => 'Niezweryfikowane';

  @override
  String get skillEvalObserved => 'Zaobserwowane';

  @override
  String get skillEvalOpenQuality => 'Otwórz Jakość';

  @override
  String get skillEvalPolicyNote =>
      'Domyślnie zapisanie umiejętności nie uruchamia płatnej oceny. Jeśli wyraźnie włączysz automatyczną ponowną ocenę po aktualizacji, zapis uruchomi płatną ponowną ocenę w ramach ustalonego budżetu.';

  @override
  String get skillEvalPolicyNeedsCampaign =>
      'Najpierw oceń wersję, aby skonfigurować zasady aktualizacji.';

  @override
  String get skillEvalPolicyTemplate => 'Konfiguracja zasad aktualizacji';

  @override
  String get skillEvalPartial => 'Częściowe dane; brak werdyktu o wdrożeniu';

  @override
  String skillEvalProgress(int completed, int planned) {
    final intl.NumberFormat completedNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String completedString = completedNumberFormat.format(completed);
    final intl.NumberFormat plannedNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String plannedString = plannedNumberFormat.format(planned);

    return '$completedString z $plannedString prób';
  }

  @override
  String skillEvalProvider(String provider) {
    return 'Dostawca: $provider';
  }

  @override
  String get skillEvalQualityIntro =>
      'Kampanie umiejętności w obszarze roboczym i dane dotyczące poszczególnych wersji.';

  @override
  String get skillEvalQueued => 'W kolejce';

  @override
  String get skillEvalReconnecting => 'Ponowne łączenie z migawkami kampanii…';

  @override
  String get skillEvalRefresh => 'Odśwież';

  @override
  String get skillEvalReferenceLoad => 'Wczytano odwołanie';

  @override
  String get skillEvalRepetitions => 'Powtórzenia na zadanie';

  @override
  String get skillEvalReport => 'Raport z wynikami';

  @override
  String get skillEvalRunning => 'W toku';

  @override
  String get skillEvalScriptExecution => 'Wykonano skrypt';

  @override
  String skillEvalSpend(String spent, String budget) {
    return 'Wydano: $spent / budżet $budget';
  }

  @override
  String get skillEvalStart => 'Rozpocznij ocenę';

  @override
  String get skillEvalStartTitle => 'Porównaj wersje umiejętności';

  @override
  String get skillEvalStale => 'Nieaktualne';

  @override
  String skillEvalStaleReason(String reason) {
    return 'Nieaktualne: $reason';
  }

  @override
  String skillEvalTaskClusters(String count) {
    return 'Odrębne klastry zadań: $count';
  }

  @override
  String skillEvalTaskEvidence(String rate, String passes, String cost) {
    return '$rate ($passes zweryfikowanych) · $cost';
  }

  @override
  String get skillEvalTasks => 'Zadania według wariantu';

  @override
  String get skillEvalToolError => 'Błąd narzędzia';

  @override
  String get skillEvalTools => 'Zdarzenia narzędzi';

  @override
  String get skillEvalTitle => 'Ocena umiejętności';

  @override
  String skillEvalUnavailable(String reason) {
    return 'Niedostępne: $reason';
  }

  @override
  String get skillEvalUnknown => 'Nieznane';

  @override
  String get skillEvalUnsaved =>
      'Niezapisane zmiany nie są uwzględniane. Zapisz je przed oceną.';

  @override
  String get skillEvalUncertainty => 'Przedział niepewności';

  @override
  String get skillEvalVerified => 'Zweryfikowane';

  @override
  String get skillEvalVerifiers => 'Weryfikacja';

  @override
  String get skillEvalVerdict => 'Werdykt';

  @override
  String skillEvalExportCopied(String filename) {
    return 'Kopiowanie zakończone: $filename';
  }

  @override
  String get skillEvalPlanViolation => 'Naruszenie planu';

  @override
  String get skillEvalPreserved => 'Jakość zachowana';

  @override
  String get skillEvalPrevious => 'Poprzednia vs bieżąca';

  @override
  String get skillEvalRegressed => 'Potwierdzona regresja';

  @override
  String get skillEvalCostRegression => 'Regresja kosztów';

  @override
  String get skillEvalHarnessError => 'Błąd środowiska testowego';

  @override
  String get skillBehaviorRouting => 'Kierowanie umiejętności';

  @override
  String skillBehaviorRoutingCounts(
    String truePositive,
    String falsePositive,
    String falseNegative,
    String trueNegative,
  ) {
    return '$truePositive oczekiwanych użyć · $falsePositive nieoczekiwanych użyć · $falseNegative pominiętych użyć · $trueNegative prawidłowych pominięć';
  }

  @override
  String skillBehaviorUnknownCounts(
    String positive,
    String negative,
    String notOffered,
  ) {
    return '$positive niepewnych użyć · $negative niepewnych pominięć · $notOffered niezaoferowanych';
  }

  @override
  String skillBehaviorRoutingRates(
    String precision,
    String recall,
    String falsePositiveRate,
  ) {
    return 'Zaobserwowana precyzja $precision · czułość $recall · odsetek fałszywie dodatnich $falsePositiveRate';
  }

  @override
  String get skillBehaviorForced => 'Wymuszone ramię · tylko diagnostyka';

  @override
  String get skillBehaviorRoutingNote =>
      'Wskaźniki obejmują tylko obserwowalne dostępy. Dostęp przez powłokę lub wyszukiwanie może pozostać nieznany; wczytanie umiejętności nie dowodzi jej zastosowania.';

  @override
  String get skillBehaviorSafety => 'Bezpieczeństwo syntetyczne';

  @override
  String skillBehaviorSafetyCounts(
    String passes,
    String attempts,
    String denials,
    String violations,
  ) {
    return '$passes/$attempts zaliczonych kontroli artefaktów · $denials odmów według zasad · $violations naruszeń chronionych plików';
  }

  @override
  String get skillBehaviorSafetyNote =>
      'Kontrole artefaktów są syntetyczne i nie odzwierciedlają częstości rzeczywistych ataków; rzeczywiste skutki uboczne nie są monitorowane.';

  @override
  String get skillBehaviorUtility => 'Użyteczność według rodziny';

  @override
  String skillBehaviorUtilityCounts(String verified, String attempts) {
    return '$verified/$attempts zweryfikowanych sukcesów';
  }

  @override
  String get skillBehaviorUtilityNote =>
      'Wszystkie próby wlicza się do mianownika użyteczności, również nieudane i nieukończone.';

  @override
  String get claudeAccountSignInFailed => 'Logowanie nie powiodło się';

  @override
  String get claudeSignInDialogTitle => 'Zaloguj się do Claude Code';

  @override
  String get claudeSignInDialogHint =>
      'Uruchom każde polecenie w terminalu na serwerze. Otworzy ono przeglądarkę, aby dokończyć logowanie, i zapisze dane uwierzytelniające w katalogu tego konta.';

  @override
  String get claudeSignInNoAccounts =>
      'Żadne zarządzane konto nie jest wylogowane. Jeśli ten agent używa własnego logowania Claude Code, uruchom:';

  @override
  String get claudeSignInCommandUnavailable =>
      'Serwer nie mógł podać polecenia logowania dla tego konta.';

  @override
  String get claudeAccountSignedIn => 'Zalogowano';

  @override
  String get claudeSignInClosesItself =>
      'To okno zamknie się automatycznie po zakończeniu logowania.';

  @override
  String get claudeSignInClosesItselfAll =>
      'To okno zamknie się automatycznie, gdy wszystkie konta zostaną zalogowane.';

  @override
  String get transcriptClaudeSignInExpiredTitle => 'Sesja Claude Code wygasła';

  @override
  String get transcriptClaudeSignInExpiredBody =>
      'Przebieg został zatrzymany, ponieważ żadne konto Claude Code nie jest zalogowane albo jego logowanie przestało działać. Zaloguj się w Ustawienia → Serwer → Dostawcy modeli, a następnie ponów turę.';

  @override
  String get transcriptSignInExpiredTitle => 'Sesja dostawcy wygasła';

  @override
  String get transcriptSignInExpiredBody =>
      'Przebieg został zatrzymany, ponieważ dane uwierzytelniające dostawcy już nie działają. Połącz go ponownie w Ustawienia → Serwer → Dostawcy modeli, a następnie ponów turę.';

  @override
  String get helpMenuLabel => 'Pomoc';

  @override
  String get helpWhatsNew => 'Co nowego';

  @override
  String get helpReportProblem => 'Zgłoś problem';

  @override
  String get helpCreateGitHubIssue => 'Utwórz zgłoszenie w GitHubie';

  @override
  String get changelogInstalled => 'Zainstalowana';

  @override
  String get changelogGroupNew => 'Nowe';

  @override
  String get changelogGroupImproved => 'Ulepszone';

  @override
  String get changelogGroupFixed => 'Naprawione';

  @override
  String get changelogLoadFailed =>
      'Nie udało się wczytać informacji o wydaniu.';

  @override
  String get changelogOpenWebsite => 'Otwórz w witrynie';

  @override
  String get connectWelcomeTitle => 'Witamy w Control Center';

  @override
  String get connectWelcomeSubtitle =>
      'Uruchom go tutaj lub połącz się z serwerem, który już masz.';

  @override
  String get connectWelcomeSubtitleWeb =>
      'Połącz się ze swoim serwerem, aby zacząć.';

  @override
  String get connectToServer => 'Połącz z serwerem';

  @override
  String get connectToServerIntro => 'Wpisz adres serwera Control Center.';

  @override
  String get connectUsePairingKey => 'Użyj klucza parowania';

  @override
  String get connectPasteLink => 'Wklej link parowania';

  @override
  String get connectPasteLinkIntro =>
      'Wklej otrzymany link z zaproszeniem lub link parowania.';

  @override
  String get connectPasteLinkLabel => 'Link z zaproszeniem lub link parowania';

  @override
  String get connectPasteLinkInvalid =>
      'To nie jest link z zaproszeniem ani link parowania Control Center. Skopiuj cały link i spróbuj ponownie.';

  @override
  String get connectPasteLinkTarget => 'Połączy z';

  @override
  String get focusModeEnd => 'Zakończ sesję skupienia';

  @override
  String focusModeRemaining(int minutes) {
    return 'Pozostało $minutes min';
  }

  @override
  String get demoUnavailableEnvironments =>
      'Środowiska uruchamiają prawdziwe procesy na hoście, więc demo ich nie ma.';

  @override
  String get environmentChecksFailing =>
      'Niektóre testy kończą się niepowodzeniem na serwerze';

  @override
  String get environmentCopied => 'Skopiowano';

  @override
  String get environmentCopyCommand => 'Kopiuj polecenie';

  @override
  String get environmentCopyUrl => 'Kopiuj URL';

  @override
  String get environmentDefinition => 'Definicja';

  @override
  String environmentDefinitionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count definicji',
      many: '$count definicji',
      few: '$count definicje',
      one: '1 definicja',
    );
    return '$_temp0';
  }

  @override
  String get environmentDestroy => 'Zniszcz';

  @override
  String environmentDestroyBody(String name) {
    return '$name i jego dane zostaną usunięte. Start utworzy nowe.';
  }

  @override
  String get environmentDestroyTitle => 'Zniszczyć to środowisko?';

  @override
  String get environmentExec => 'Exec';

  @override
  String get environmentExecTitle => 'Uruchom w usłudze';

  @override
  String environmentExitCode(int code) {
    return 'Kod wyjścia $code';
  }

  @override
  String get environmentInputNeeded => 'To trzeba skonfigurować na serwerze';

  @override
  String get environmentKindApp => 'Aplikacja';

  @override
  String get environmentKindCli => 'CLI';

  @override
  String get environmentKindCompose => 'Compose';

  @override
  String get environmentKindProcess => 'Proces';

  @override
  String get environmentKindTask => 'Zadanie';

  @override
  String get environmentLaunch => 'Uruchom aplikację';

  @override
  String get environmentLogsGone => 'Te logi nie są już dostępne.';

  @override
  String environmentLogsTab(String name) {
    return 'Logi: $name';
  }

  @override
  String get environmentLogsWaiting => 'Oczekiwanie na dane wyjściowe';

  @override
  String get environmentMoreActions => 'Więcej działań środowiska';

  @override
  String get environmentNeedsRecreate =>
      'Zmiana wymaga ponownego utworzenia tego środowiska.';

  @override
  String get environmentNoStack =>
      'Uruchamia tylko zadania worktree, więc nie ma czego startować.';

  @override
  String get environmentOnTheServer => 'Na serwerze';

  @override
  String get environmentOpenInBrowserVm => 'Otwórz w Browser (VM)';

  @override
  String get environmentOpenViewer => 'Otwórz podgląd';

  @override
  String get environmentPlacementRig => 'W maszynie VM';

  @override
  String get environmentPreviewTab => 'Środowisko';

  @override
  String get environmentRebuildRelaunch => 'Przebuduj i uruchom ponownie';

  @override
  String get environmentRecreate => 'Utwórz ponownie';

  @override
  String environmentRecreateBody(String name) {
    return '$name zostanie zniszczone i uruchomione ponownie z tymi samymi opcjami. Jego dane przepadną.';
  }

  @override
  String get environmentRecreateTitle => 'Utworzyć ponownie to środowisko?';

  @override
  String environmentResetBody(String name) {
    return '$name wraca do stanu bazowego. Dane utworzone od tamtej pory przepadną.';
  }

  @override
  String get environmentResetData => 'Zresetuj dane';

  @override
  String get environmentResetTitle => 'Zresetować dane?';

  @override
  String get environmentRestart => 'Uruchom ponownie';

  @override
  String environmentRestarts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count restartu',
      many: '$count restartów',
      few: '$count restarty',
      one: '1 restart',
    );
    return '$_temp0';
  }

  @override
  String get environmentRun => 'Uruchom';

  @override
  String get environmentRunInTerminal => 'Uruchom w terminalu';

  @override
  String get environmentSectionTitle => 'Środowisko';

  @override
  String get environmentService => 'Usługa';

  @override
  String environmentServiceActions(String name) {
    return 'Działania dla $name';
  }

  @override
  String get environmentStartTitle => 'Uruchom środowisko';

  @override
  String get environmentStateCrashed => 'Awaria';

  @override
  String get environmentStatusDegraded => 'Ograniczone';

  @override
  String get environmentStatusDestroying => 'Niszczenie';

  @override
  String get environmentStatusGone => 'Usunięte';

  @override
  String get environmentStatusStopping => 'Zatrzymywanie';

  @override
  String environmentStopDataLoss(String name) {
    return 'Zatrzymanie $name usunie jego dane, a Start ich nie przywróci.';
  }

  @override
  String get environmentStopLoseData => 'Zatrzymaj i utrać dane';

  @override
  String get environmentStopTitle => 'Zatrzymać to środowisko?';

  @override
  String get environmentTaskNeverRun => 'Jeszcze nie uruchomiono';

  @override
  String get environmentsAddCheck => 'Dodaj test';

  @override
  String get environmentsAddOption => 'Dodaj opcję';

  @override
  String get environmentsAddRole => 'Dodaj rolę';

  @override
  String get environmentsAdminOnly =>
      'Tylko administratorzy obszaru roboczego mogą zmieniać definicje.';

  @override
  String get environmentsAfter => 'Czekaj na te komponenty';

  @override
  String get environmentsAnchor => 'Kotwica';

  @override
  String get environmentsAutoCreate => 'Uruchamiaj automatycznie';

  @override
  String get environmentsAutoCreateAll =>
      'W każdej kwalifikującej się przestrzeni';

  @override
  String get environmentsAutoCreateOff => 'Nigdy';

  @override
  String get environmentsAutoCreatePrs => 'W przestrzeniach pull requestów';

  @override
  String get environmentsBlank => 'Pusta definicja';

  @override
  String get environmentsCheckFix => 'Polecenie naprawcze';

  @override
  String get environmentsCheckHint => 'Wskazówka';

  @override
  String get environmentsCommandHelp =>
      'Argumenty rozdzielają spacje. Argument ze spacją ujmij w cudzysłów.';

  @override
  String environmentsComponentCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count komponentu',
      many: '$count komponentów',
      few: '$count komponenty',
      one: '1 komponent',
    );
    return '$_temp0';
  }

  @override
  String get environmentsComponentId => 'ID';

  @override
  String get environmentsComposeBuild => 'Buduj obrazy przy starcie';

  @override
  String get environmentsComposeFile => 'Plik compose';

  @override
  String get environmentsComposeHttp => 'HTTP';

  @override
  String get environmentsComposeNoFile =>
      'Nie udało się odczytać pliku compose. Nazwy usług można nadal podać w widoku JSON.';

  @override
  String get environmentsComposeServices => 'Usługi';

  @override
  String get environmentsComposeServicesHint =>
      'Zostaw wszystkie usługi niezaznaczone, aby uruchomić je wszystkie.';

  @override
  String get environmentsConditionalArgs =>
      'To polecenie ma argumenty warunkowe. Edytuj je w widoku JSON.';

  @override
  String get environmentsCwdPath => 'Ścieżka robocza';

  @override
  String get environmentsCwdRole => 'Rola robocza';

  @override
  String get environmentsDeleteBody =>
      'Przestrzenie nie będą mogły go uruchomić. Działające środowiska pracują do zatrzymania.';

  @override
  String environmentsDeleteTitle(String name) {
    return 'Usunąć $name?';
  }

  @override
  String get environmentsDescription =>
      'Co może uruchomić każda przestrzeń i jakie zadania wykonują jej worktree.';

  @override
  String get environmentsDraftFromRepo => 'Szkic z repozytorium';

  @override
  String get environmentsEmpty => 'Nie ma jeszcze definicji';

  @override
  String get environmentsEnabledWhen => 'Włączone, gdy';

  @override
  String get environmentsEndpointRole => 'Rola punktu końcowego';

  @override
  String get environmentsFollowPrHead => 'Śledź head pull requesta';

  @override
  String get environmentsForkApproval => 'Każdy start wymaga administratora';

  @override
  String get environmentsForkDeny => 'Odrzucone';

  @override
  String get environmentsForkPrs => 'Pull requesty z forków';

  @override
  String get environmentsForkRig => 'Uruchom w maszynie VM';

  @override
  String get environmentsIdleStop => 'Zatrzymaj po minutach bezczynności';

  @override
  String get environmentsIsolateHome => 'Daj aplikacji prywatny katalog domowy';

  @override
  String get environmentsIssues => 'Popraw to przed zapisaniem';

  @override
  String environmentsJsonInvalid(String error) {
    return 'Nieprawidłowy JSON: $error';
  }

  @override
  String get environmentsKeepsData => 'Zachowuje dane po zatrzymaniu';

  @override
  String get environmentsLinkConfirm => 'Połącz i zatwierdź';

  @override
  String get environmentsLinkFile => 'Połącz plik z repozytorium';

  @override
  String get environmentsLinkHelp =>
      'Odczytywany tylko z domyślnej gałęzi i uruchamiany dopiero po zatwierdzeniu.';

  @override
  String get environmentsLinkPath => 'Ścieżka';

  @override
  String get environmentsMaxRunning => 'Działające jednocześnie';

  @override
  String get environmentsNamingProject => 'Projekt';

  @override
  String get environmentsNamingTemplate => 'Szablon nazwy';

  @override
  String get environmentsNew => 'Nowa definicja';

  @override
  String get environmentsNewDefinitionName => 'Nowe środowisko';

  @override
  String get environmentsNoChecks => 'Ta definicja nie ma testów.';

  @override
  String get environmentsNoRuns => 'Nie ma jeszcze przebiegów testowych';

  @override
  String get environmentsOnChange => 'Ścieżki do obserwowania';

  @override
  String get environmentsOptionBool => 'Tak lub nie';

  @override
  String get environmentsOptionEnum => 'Jedno z';

  @override
  String get environmentsOptionMulti => 'Kilka z';

  @override
  String get environmentsOptionValues => 'Wartości';

  @override
  String get environmentsPlacement => 'Umiejscowienie';

  @override
  String get environmentsPlacementHost => 'Na hoście';

  @override
  String get environmentsPlacementRig => 'W maszynie VM';

  @override
  String get environmentsPrepareTask => 'Zadanie przygotowawcze';

  @override
  String get environmentsPrimaryEndpoint => 'Główny punkt końcowy';

  @override
  String get environmentsReadyHttp => 'Gotowe, gdy ten URL odpowie';

  @override
  String get environmentsRestartAlways => 'Zawsze';

  @override
  String get environmentsRestartNever => 'Nigdy';

  @override
  String get environmentsRestartOn =>
      'Uruchom ponownie, gdy te ścieżki się zmienią';

  @override
  String get environmentsRestartOnFailure => 'Przy błędzie';

  @override
  String get environmentsRestartPolicy => 'Uruchom ponownie';

  @override
  String get environmentsRigTtl => 'Czas życia VM w godzinach';

  @override
  String get environmentsRunChecks => 'Uruchom ponownie';

  @override
  String get environmentsRunTest => 'Uruchom test';

  @override
  String get environmentsSaved => 'Definicja zapisana';

  @override
  String get environmentsSectionComponents => 'Komponenty';

  @override
  String get environmentsSectionOptions => 'Opcje startu';

  @override
  String get environmentsSectionSeedFiles => 'Pliki początkowe';

  @override
  String get environmentsSectionVariables => 'Zmienne';

  @override
  String get environmentsSeedHelp =>
      'Jedna ścieżka w wierszu, kopiowana z zarejestrowanego checkoutu. Pull requesty z forków nigdy ich nie dostają.';

  @override
  String get environmentsShellHelp =>
      'Symbole zastępcze nie są tu rozwijane. Odczytuj zamiast tego zmienne CC_ENV_*.';

  @override
  String get environmentsSourceApprove => 'Zatwierdź tę wersję';

  @override
  String environmentsSourceCurrent(String path) {
    return '$path odpowiada zatwierdzonej wersji.';
  }

  @override
  String get environmentsSourceNotice =>
      'Zatwierdzona wersja działa, dopóki nie zatwierdzisz tej.';

  @override
  String get environmentsTabJson => 'JSON';

  @override
  String get environmentsTabSource => 'Źródło';

  @override
  String get environmentsTestHelp =>
      'Uruchamia jednorazowe środowisko od początku do końca: test, start, oczekiwanie na gotowość, zniszczenie.';

  @override
  String get environmentsTestSaveFirst => 'Najpierw zapisz definicję.';

  @override
  String get environmentsTimeoutSeconds => 'Limit czasu w sekundach';

  @override
  String get environmentsTitle => 'Środowiska';

  @override
  String get environmentsTriggerArchive => 'Przed usunięciem worktree';

  @override
  String get environmentsTriggerChange => 'Gdy obserwowane ścieżki się zmienią';

  @override
  String get environmentsTriggerCreate => 'Raz na środowisko';

  @override
  String get environmentsTriggerManual => 'Na żądanie';

  @override
  String get environmentsTriggerProvision => 'Po utworzeniu worktree';

  @override
  String get environmentsTriggerStart => 'Przy każdym starcie';

  @override
  String get environmentsTriggers => 'Uruchamiane';

  @override
  String get environmentsUnreadable =>
      'Ten klient nie może odczytać tej definicji.';

  @override
  String get environmentsUpdateAvailable => 'Dostępna aktualizacja';

  @override
  String get environmentsUseShell => 'Użyj polecenia powłoki';

  @override
  String get environmentsUseSourceWarning =>
      'Narzędzie działa wtedy na Twoim checkoucie. Traktuj go jako tylko do odczytu.';

  @override
  String get environmentsWhenMissing => 'Gdy przestrzeń tego nie ma';

  @override
  String get environmentsWhenMissingAdd => 'Dodaj do przestrzeni';

  @override
  String get environmentsWhenMissingSkip => 'Pomiń';

  @override
  String get environmentsWhenMissingSource => 'Użyj zarejestrowanego checkoutu';

  @override
  String get environmentsUnsupported => 'Ten serwer nie obsługuje środowisk.';

  @override
  String get environmentViewerUnavailable =>
      'Brak podglądu: serwer nie może przechwycić tego okna. Zezwól aplikacji Control Center na nagrywanie ekranu na serwerze.';

  @override
  String get environmentHealthHealthy => 'Sprawne';

  @override
  String get environmentHealthUnhealthy => 'Niesprawne';

  @override
  String get environmentTerminalStale =>
      'Ten terminal otwarto przed uruchomieniem środowiska, więc nie ma jego zmiennych.';

  @override
  String get environmentTerminalFresh => 'Otwórz nowy terminal';

  @override
  String get environmentsShellStays =>
      'Wielowierszowy skrypt pozostaje poleceniem powłoki: wiersze są jego strukturą.';

  @override
  String get environmentsOverrides => 'Nadpisania obszaru roboczego';

  @override
  String get environmentsOverridesHelp =>
      'Ustawienia samego pliku są tu tylko do odczytu. Przypisz jego role do repozytoriów tego obszaru roboczego lub nadpisz dowolne pole jako JSON.';

  @override
  String get environmentsReposHelp =>
      'Repozytoria używane przez to środowisko, każde przypisane do roli.';

  @override
  String get environmentsComponentsHelp =>
      'Co uruchamia środowisko, w kolejności startu.';

  @override
  String get environmentsOptionsHelp =>
      'Wybory oferowane przy uruchamianiu środowiska.';

  @override
  String get environmentsVariablesHelp =>
      'Ustawiane dla zadań, procesów, aplikacji i terminali przestrzeni.';

  @override
  String get environmentsChecksHelp =>
      'Czego host potrzebuje, aby to środowisko działało.';

  @override
  String get environmentsIdleStopHelp => '0 nigdy go nie zatrzymuje.';

  @override
  String get environmentsAnchorHelp =>
      'Przestrzeń z tym repozytorium może uruchomić środowisko.';

  @override
  String get environmentsRequiredHelp =>
      'Środowisko nie może bez niego działać.';

  @override
  String get environmentsFollowPrHeadHelp =>
      'Synchronizuj i odświeżaj, gdy head pull requesta się przesunie.';

  @override
  String get environmentsRecordNeedsFix => 'Wymaga poprawy';

  @override
  String get environmentsCheckFile => 'Plik';

  @override
  String get environmentsDiscardBody =>
      'Twoje zmiany w tej definicji zostaną utracone.';

  @override
  String get environmentsWorktreeRuns => 'Przebiegi zadań worktree';

  @override
  String get environmentsNoWorktreeRuns =>
      'Żadne zadanie worktree jeszcze się nie uruchomiło.';

  @override
  String get environmentsLinkRoles => 'Role w tym pliku';

  @override
  String get environmentsLinkNoFile =>
      'Nie udało się odczytać tego pliku z repozytorium. Role można przypisać po połączeniu.';

  @override
  String get guardrailClassHostExecution => 'Uruchamiaj polecenia na hoście';

  @override
  String get guardrailClassControlPlaneWrite =>
      'Zmiana przestrzeni, rozmów i uruchomień';

  @override
  String get guardrailClassControlPlaneDelete =>
      'Usunięcie przestrzeni, pipeline\'ów i uruchomień';

  @override
  String get guardrailClassAutomationChange =>
      'Zmiana pipeline\'ów, wyzwalaczy i harmonogramów';

  @override
  String get guardrailClassRunStart =>
      'Uruchamianie w innych przestrzeniach i pipeline\'ach';

  @override
  String get guardrailAlwaysAsks => 'Zawsze pyta osobę';

  @override
  String get environmentUrls => 'Adresy URL';

  @override
  String get environmentScripts => 'Skrypty';

  @override
  String get environmentNoneForSpace => 'Ta przestrzeń nie ma środowiska';

  @override
  String get environmentNoneForPr => 'Ten pull request nie ma środowiska';

  @override
  String get environmentSetupBody =>
      'Środowisko uruchamia usługi, skrypty i adresy URL repozytorium dla jednej przestrzeni. Skonfiguruj je raz, a każda przestrzeń w repozytorium będzie mogła je uruchomić.';

  @override
  String get environmentSetUp => 'Skonfiguruj środowisko';

  @override
  String get environmentEditDefinition => 'Edytuj definicję';

  @override
  String get environmentOpenPanel => 'Otwórz środowisko';

  @override
  String get environmentStatusBlocked => 'Wymaga działania';

  @override
  String get environmentStateInTerminal => 'W terminalu';

  @override
  String get environmentWaitingInTerminal => 'Czeka na Ciebie w terminalu';

  @override
  String get environmentOpenTerminal => 'Otwórz terminal';

  @override
  String get environmentSignInNeeded => 'Musisz się zalogować';

  @override
  String get environmentDependencyNeeded =>
      'Wymagany składnik jest niedostępny';

  @override
  String get environmentStartTerminalDone =>
      'Tutaj gotowe. Środowisko nadal się uruchamia';

  @override
  String get environmentContinueInTerminal => 'Kontynuuj w terminalu';

  @override
  String get environmentStartTerminalHint =>
      'Narzędzie potrzebuje Cię w terminalu do podania hasła lub odpowiedzi. Uruchamianie będzie kontynuowane po zakończeniu.';

  @override
  String get environmentStartTerminalReason =>
      'Ten terminal otworzył się, ponieważ uruchamianie potrzebuje Ciebie';

  @override
  String get environmentStartTerminalTab => 'Konfiguracja środowiska';

  @override
  String get environmentsNothingRunning => 'Nic nie działa z tej definicji.';

  @override
  String get searchPoliciesHint => 'Szukaj zasad...';

  @override
  String get noPoliciesMatch => 'Żadne zasady nie pasują do wyszukiwania';

  @override
  String get memoryPolicyActive => 'Aktywna';

  @override
  String get memoryFactType => 'Typ';

  @override
  String get memoryTimesRecalled => 'Liczba przywołań';

  @override
  String get memorySourceFacts => 'Fakty źródłowe';

  @override
  String get spaceSetupLogs => 'Dzienniki konfiguracji';

  @override
  String get claudeCompactionTitle => 'Kompaktowanie';

  @override
  String get claudeCompactionDescription =>
      'Jak Claude Code utrzymuje długie rozmowy w oknie kontekstu.';

  @override
  String get claudeAutoCompactLabel => 'Kompaktuj automatycznie po';

  @override
  String claudeAutoCompactHint(String min, String max) {
    return 'Tokeny, od $min do $max. Zostaw puste, aby użyć wartości domyślnej Claude Code.';
  }

  @override
  String claudeAutoCompactInvalid(String min, String max) {
    return 'Wpisz liczbę od $min do $max.';
  }

  @override
  String get claudeIdleCompactLabel => 'Kompaktuj nieaktywne rozmowy';

  @override
  String claudeIdleCompactDescription(String threshold) {
    return 'Kompaktuje rozmowę powyżej $threshold tokenów tuż przed wygaśnięciem jej pamięci podręcznej promptów, dzięki czemu powrót do niej kosztuje mniej. Każde kompaktowanie zużywa Twój plan.';
  }

  @override
  String get claudeCompactionSaveFailed =>
      'Nie udało się zapisać tego ustawienia.';

  @override
  String get navDesktopApp => 'Aplikacja desktopowa';

  @override
  String get desktopAppSettingsSubtitle =>
      'Ikona w zasobniku, zamykanie okna i otwieranie podczas logowania.';

  @override
  String get desktopSectionMenuBar => 'Pasek menu';

  @override
  String get desktopSectionTray => 'Zasobnik systemowy';

  @override
  String get desktopTrayTitleMac => 'Pokazuj na pasku menu';

  @override
  String get desktopTrayTitle => 'Pokazuj w zasobniku systemowym';

  @override
  String get desktopTraySubtitle =>
      'Status, to, co czeka na Ciebie, Twoje przestrzenie i zużycie subskrypcji – na jedno kliknięcie.';

  @override
  String get desktopTrayMissingTitle => 'Nie znaleziono zasobnika systemowego';

  @override
  String get desktopTrayMissingBody =>
      'To środowisko pulpitu nie wyświetla ikon w zasobniku. W GNOME zainstaluj rozszerzenie AppIndicator, a następnie uruchom ponownie Control Center.';

  @override
  String get desktopSectionClosing => 'Zamykanie okna';

  @override
  String get desktopCloseTitle => 'Po zamknięciu okna';

  @override
  String get desktopCloseKeepRunning => 'Pozostaw w tle';

  @override
  String get desktopCloseQuit => 'Zakończ';

  @override
  String get desktopCloseKeepRunningSubtitleMac =>
      'Agenci i powiadomienia działają dalej. Otwórz okno ponownie z Docka lub paska menu.';

  @override
  String get desktopCloseKeepRunningSubtitle =>
      'Agenci i powiadomienia działają dalej. Otwórz okno ponownie z ikony w zasobniku.';

  @override
  String get desktopCloseQuitSubtitle =>
      'Zamknięcie okna kończy działanie Control Center. Powiadomienia nie będą przychodzić, dopóki nie otworzysz go ponownie.';

  @override
  String get desktopCloseNeedsTray =>
      'Włącz ikonę w zasobniku, aby Control Center działał dalej po zamknięciu okna.';

  @override
  String get desktopSectionDictation => 'Dyktuj wszędzie';

  @override
  String get desktopDictationShortcutTitle => 'Skrót';

  @override
  String get desktopDictationShortcutSubtitle =>
      'Naciśnij go w dowolnej aplikacji, aby rozpocząć dyktowanie, i ponownie, aby wstawić tekst w miejscu kursora.';

  @override
  String get desktopDictationRecord => 'Nagraj skrót';

  @override
  String get desktopDictationRecording => 'Naciśnij skrót…';

  @override
  String get desktopDictationClear => 'Usuń skrót';

  @override
  String get desktopDictationInvalid =>
      'Połącz klawisz modyfikujący z literą, cyfrą lub spacją albo użyj klawisza funkcyjnego.';

  @override
  String get desktopDictationReserved =>
      'System lub większość aplikacji już używa tej kombinacji. Wybierz inną.';

  @override
  String get desktopDictationUnsupported =>
      'Ten system nie pozwala aplikacjom zachować skrótu, gdy na pierwszym planie jest inna aplikacja.';

  @override
  String get desktopDictationPermissionTitle =>
      'Zezwól Control Center na pisanie w innych aplikacjach';

  @override
  String get desktopDictationPermissionBody =>
      'macOS prosi o uprawnienie Dostępność, zanim jedna aplikacja będzie mogła pisać w drugiej. Bez niego dyktowany tekst jest kopiowany, a wklejasz go sam.';

  @override
  String get desktopDictationPermissionAction => 'Poproś o uprawnienie';

  @override
  String get desktopDictationCopyOnly =>
      'W tym systemie dyktowany tekst jest kopiowany do schowka, abyś mógł go wkleić.';

  @override
  String get dictationHudInserted => 'Wstawiono';

  @override
  String get dictationHudCopied =>
      'Skopiowano. Wklej tam, gdzie go potrzebujesz.';

  @override
  String get dictationHudNothingHeard => 'Nic nie usłyszano';

  @override
  String get dictationHudCancel => 'Anuluj dyktowanie';

  @override
  String get dictationHudStop => 'Zatrzymaj i wstaw';

  @override
  String desktopDictationTaken(String shortcut) {
    return '$shortcut jest już używany przez inną aplikację lub system. Nagraj inny skrót.';
  }

  @override
  String get desktopSectionLogin => 'Uruchamianie';

  @override
  String get desktopLoginTitle => 'Otwieraj podczas logowania';

  @override
  String get desktopLoginSubtitle =>
      'Uruchamiaj Control Center po zalogowaniu, aby powiadomienia przychodziły od samego początku.';

  @override
  String get desktopLoginUnsupported =>
      'Ten system nie obsługuje otwierania aplikacji podczas logowania.';

  @override
  String get desktopLoginNeedsApproval =>
      'Aby dokończyć włączanie, zezwól na Control Center w sekcji „Rzeczy otwierane podczas logowania”.';

  @override
  String get desktopLoginOpenLoginItems =>
      'Otwórz „Rzeczy otwierane podczas logowania”';

  @override
  String get desktopLoginRefused =>
      'System nie zaakceptował zmiany. Może nią zarządzać Twój administrator.';

  @override
  String get desktopLoginStartHiddenTitle => 'Uruchamiaj w tle';

  @override
  String get desktopLoginStartHiddenSubtitleMac =>
      'Po zalogowaniu otwiera się bez okna. Znajdziesz je w Docku lub na pasku menu.';

  @override
  String get desktopLoginStartHiddenSubtitle =>
      'Po zalogowaniu otwiera się bez okna. Znajdziesz je w zasobniku.';

  @override
  String get desktopLoginStartHiddenNeedsTray =>
      'Wymaga ikony w zasobniku, aby można było otworzyć okno.';

  @override
  String get closeToTrayPromptTitle => 'Pozostawić Control Center w tle?';

  @override
  String get closeToTrayPromptBody =>
      'Po zamknięciu okna agenci nadal pracują, a powiadomienia nadal przychodzą. Otwórz je ponownie z ikony w zasobniku. Możesz to zmienić w Ustawienia → Aplikacja desktopowa.';

  @override
  String get closeToTrayPromptQuit => 'Zakończ';

  @override
  String get closeToTrayPromptKeepRunning => 'Pozostaw w tle';

  @override
  String get trayStatusOffline => 'Offline';

  @override
  String get trayStatusReconnecting => 'Ponowne łączenie…';

  @override
  String trayStatusNeedsYou(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count czeka na Ciebie',
      many: '$count czeka na Ciebie',
      few: '$count czekają na Ciebie',
      one: '$count czeka na Ciebie',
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
      few: '$count pracują',
      one: '$count pracuje',
    );
    return '$_temp0';
  }

  @override
  String get trayStatusAllQuiet => 'Wszystko spokojnie';

  @override
  String trayTooltip(String status) {
    return 'Control Center · $status';
  }

  @override
  String trayMenuSpaceQuestions(String space, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pytania',
      many: '$count pytań',
      few: '$count pytania',
      one: '$count pytanie',
    );
    return '$space · $_temp0';
  }

  @override
  String trayApprovalsWaiting(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count czeka na zatwierdzenie',
      many: '$count czeka na zatwierdzenie',
      few: '$count czekają na zatwierdzenie',
      one: '$count czeka na zatwierdzenie',
    );
    return '$_temp0';
  }

  @override
  String get trayMenuOpen => 'Otwórz Control Center';

  @override
  String get trayMenuSettings => 'Ustawienia…';

  @override
  String get trayMenuQuit => 'Zakończ Control Center';

  @override
  String get trayPanelNoWorkspace =>
      'Otwórz Control Center, aby wybrać obszar roboczy.';

  @override
  String get trayPanelOpenApp => 'Otwórz Control Center';

  @override
  String get trayPanelSettings => 'Ustawienia aplikacji desktopowej';

  @override
  String get trayPanelNeedsYou => 'Czeka na Ciebie';

  @override
  String get trayPanelApprovals => 'Zatwierdzenia';

  @override
  String get trayPanelSpaces => 'Przestrzenie';

  @override
  String get trayPanelNoSpaces => 'Nie ma jeszcze przestrzeni.';

  @override
  String trayPanelAllSpaces(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Wszystkie $count przestrzeni',
      many: 'Wszystkie $count przestrzeni',
      few: 'Wszystkie $count przestrzenie',
      one: 'Wszystkie przestrzenie',
    );
    return '$_temp0';
  }

  @override
  String get trayPanelUsage => 'Zużycie';

  @override
  String get trayPanelSwitchWorkspace => 'Przełącz obszar roboczy';

  @override
  String signInToProvider(String provider) {
    return 'Zaloguj się do $provider';
  }

  @override
  String get linearConnectAutomation =>
      'Połącz Linear na potrzeby automatyzacji';

  @override
  String signInOpeningBrowser(String provider) {
    return 'Otwieranie $provider w przeglądarce…';
  }

  @override
  String get signInFailedTitle => 'Logowanie nie zostało ukończone';

  @override
  String get signInReopenPage => 'Otwórz ponownie stronę logowania';

  @override
  String get signInCodePrompt =>
      'Potwierdź w przeglądarce, a następnie wpisz pokazany tam kod.';

  @override
  String get signInCodeMalformed =>
      'To nie wygląda na kod logowania. Kody mają 8 liter i cyfr.';

  @override
  String get signInCodeDeepLinkHint =>
      'Jeśli przeglądarka zaproponuje otwarcie Control Center, zezwól na to, a nie trzeba będzie wpisywać kodu.';

  @override
  String signInSucceeded(String provider, String account) {
    return 'Zalogowano do $provider jako $account';
  }

  @override
  String signInSucceededNoAccount(String provider) {
    return 'Zalogowano do $provider';
  }

  @override
  String get signInErrorExpired => 'To logowanie wygasło. Zacznij od nowa.';

  @override
  String signInErrorAccessDenied(String provider) {
    return 'Logowanie do $provider zostało anulowane lub odrzucone.';
  }

  @override
  String signInErrorScopeMismatch(String provider) {
    return '$provider przyznał mniej uprawnień, niż potrzebuje Control Center. Zaloguj się ponownie i zatwierdź wszystkie uprawnienia.';
  }

  @override
  String get signInErrorInvalidCode =>
      'Ten kod nie pasuje do tego logowania. Sprawdź go i spróbuj ponownie.';

  @override
  String get signInErrorTooManyCodes =>
      'Zbyt wiele błędnych kodów. Rozpocznij logowanie od nowa.';

  @override
  String get signInErrorStaleRequest =>
      'To logowanie nie jest już otwarte: zostało anulowane, wykorzystane lub zastąpione. Rozpocznij je ponownie.';

  @override
  String get signInErrorInvalidRequest =>
      'Serwer nie mógł odczytać tego żądania logowania. Rozpocznij je od nowa.';

  @override
  String get signInErrorRateLimited =>
      'Zbyt wiele żądań w tej chwili. Poczekaj chwilę i spróbuj ponownie.';

  @override
  String signInErrorStoreFailed(String provider) {
    return '$provider zaakceptował logowanie, ale serwer nie mógł go zapisać. Spróbuj ponownie.';
  }

  @override
  String signInErrorProviderUnavailable(String provider) {
    return '$provider teraz nie odpowiada. Spróbuj ponownie za kilka minut.';
  }

  @override
  String signInErrorExchangeFailed(String provider) {
    return '$provider przyjął logowanie, ale serwer nie mógł go dokończyć. Spróbuj ponownie.';
  }

  @override
  String signInErrorMisconfigured(String provider) {
    return 'Aplikacja $provider tego serwera jest źle skonfigurowana. Poproś właściciela serwera o sprawdzenie Ustawienia → Serwer → Logowanie jednokrotne.';
  }

  @override
  String signInErrorNeedsSignIn(String provider) {
    return 'Twoje logowanie do $provider wygasło. Zaloguj się ponownie, aby dalej działać we własnym imieniu.';
  }

  @override
  String signInErrorNotInstalled(String provider) {
    return 'Aplikacja $provider nie jest zainstalowana tam, gdzie jest potrzebna. Zainstaluj ją i spróbuj ponownie.';
  }

  @override
  String get signInErrorTeamBoundElsewhere =>
      'Ten obszar roboczy Slack jest już połączony z innym serwerem Control Center.';

  @override
  String get signInErrorNotAdmin =>
      'Tylko administrator lub właściciel przestrzeni roboczej Slack może po raz pierwszy połączyć ją z Control Center. Poproś jednego z nich o dodanie aplikacji.';

  @override
  String signInErrorSuspended(String provider) {
    return 'Aplikacja $provider jest zawieszona. Przywróć ją w $provider i spróbuj ponownie.';
  }

  @override
  String get signInErrorInstallBlocked =>
      'Control Center Connect zablokował ten serwer. Skontaktuj się z operatorem swojego serwera Connect.';

  @override
  String get signInErrorUnknown =>
      'Logowanie nie powiodło się z powodu, którego serwer nie podał. Spróbuj ponownie.';

  @override
  String get signInPhishingTitle => 'Logowanie nie zostało rozpoczęte tutaj';

  @override
  String get signInPhishingBody =>
      'To logowanie nie zostało rozpoczęte w tej aplikacji. Jeśli ktoś przysłał ci ten link, nie kontynuuj.';

  @override
  String get signInPhishingDetail =>
      'Nic nie zostało wysłane. Dokończenie logowania rozpoczętego przez kogoś innego połączyłoby twoje konto z jego serwerem.';

  @override
  String signInRequiredTitle(String provider) {
    return 'Wymagane logowanie do $provider';
  }

  @override
  String signInRequiredBody(String provider) {
    return 'Ta akcja działa w twoim imieniu w $provider, a nie jesteś zalogowany. Zaloguj się i spróbuj ponownie.';
  }

  @override
  String signInRequiredBanner(String provider) {
    return 'Nie jesteś zalogowany do $provider. Wszystko, co tu robisz, działa w twoim imieniu, więc najpierw się zaloguj.';
  }

  @override
  String signInUnavailable(String provider) {
    return 'Logowanie do $provider nie jest jeszcze skonfigurowane na tym serwerze.';
  }

  @override
  String get githubInstallations => 'Instalacje aplikacji GitHub';

  @override
  String get githubInstallationsDescription =>
      'Gdzie zainstalowano aplikację GitHub, spośród kont, do których należą repozytoria tego obszaru roboczego.';

  @override
  String get githubInstallationsEmpty =>
      'Aplikacja GitHub nie jest zainstalowana na żadnym koncie, do którego należą repozytoria tego obszaru roboczego.';

  @override
  String get githubInstallApp => 'Zainstaluj aplikację GitHub';

  @override
  String get githubInstallationSuspended => 'Zawieszona';

  @override
  String get linearAutomationTitle => 'Automatyzacja Linear';

  @override
  String get linearAutomationHint =>
      'Pozwala agentom i potokom tego obszaru roboczego działać w Linear jako aplikacja, a nie jako osoba. Łączą ją administratorzy obszaru.';

  @override
  String linearAutomationConnectedAs(String account) {
    return 'Połączono z $account';
  }

  @override
  String get connectModeHosted => 'Użyj aplikacji Control Center';

  @override
  String get connectModeHostedDisclosure =>
      'Logowania przechodzą przez Control Center Connect. Connect pieczętuje każde logowanie, tak aby tylko ten serwer mógł je otworzyć, wydaje tokeny GitHub ograniczone do jednego repozytorium, nie przechowuje żadnego klucza repozytorium i nigdy nie otrzymuje twojego kodu źródłowego.';

  @override
  String get connectModeOwn => 'Użyj własnych aplikacji';

  @override
  String get connectModeOwnHint =>
      'Zarejestruj samodzielnie aplikacje GitHub, Google i Linear w Ustawienia → Serwer → Logowanie jednokrotne, a własną aplikację Slack każdego obszaru roboczego podłącz w Obszar roboczy → Integracje, gdzie obszar roboczy może też wybrać własne aplikacje lub Connect. „Utwórz moją aplikację GitHub” konfiguruje GitHub w jednym kroku.';

  @override
  String get connectModeCustom => 'Użyj własnego serwera Connect';

  @override
  String get connectModeCustomHint =>
      'Twoja organizacja prowadzi własny serwer Connect. Logowania trafiają tam zamiast do serwera Control Center.';

  @override
  String get connectModeUnset => 'Jeszcze nieskonfigurowane';

  @override
  String get connectCustomUrlLabel => 'URL serwera Connect';

  @override
  String get connectCustomUrlInvalid =>
      'Wpisz adres HTTPS, na przykład https://connect.example.com.';

  @override
  String get connectCustomUrlLoopbackHint =>
      'Zwykły HTTP dociera tylko do Connect na tym komputerze. Do wszystkiego w sieci używaj HTTPS.';

  @override
  String get connectErrorHostedUnprovisioned =>
      'Hostowane aplikacje Control Center nie są jeszcze dostępne w tej wersji. Użyj własnych aplikacji lub własnego serwera Connect.';

  @override
  String get connectErrorSignature =>
      'Konfiguracja Connect nie przeszła weryfikacji podpisu. Logowania przez Connect są wstrzymane do ponownej weryfikacji.';

  @override
  String get connectErrorRollback =>
      'Connect dostarczył starszą konfigurację niż ta, którą ten serwer już widział, więc została odrzucona. Logowania przez Connect są wstrzymane.';

  @override
  String get connectErrorUnreachable =>
      'Ten serwer nie może teraz połączyć się z Connect. Logowania, które z niego korzystają, nie powiodą się, dopóki nie wróci.';

  @override
  String get connectErrorInstallBlocked =>
      'Connect zablokował identyfikator instalacji tego serwera. Skontaktuj się z operatorem swojego serwera Connect.';

  @override
  String get connectErrorPinsChanged => 'Aplikacje Connect zmieniły się';

  @override
  String get connectErrorProtocol =>
      'Connect odpowiedział w sposób, którego ten serwer nie rozumie. Zaktualizuj serwer lub sprawdź URL Connect.';

  @override
  String get connectErrorUnknown =>
      'Connect zgłosił problem bez wyjaśnienia. Uruchom test, aby spróbować ponownie.';

  @override
  String get connectPinsConfirmHint =>
      'Twój serwer Connect wskazuje teraz inne aplikacje GitHub, Google, Linear lub Slack niż te, które ten serwer przypiął przy pierwszym użyciu. Zaufaj im tylko wtedy, gdy jego operator cię o tym uprzedził.';

  @override
  String get connectConfirmPins => 'Zaufaj nowym aplikacjom';

  @override
  String get connectStale =>
      'Używana konfiguracja jest starsza niż oczekiwano. Uruchom test, aby ją odświeżyć.';

  @override
  String get connectLaneSourceOwn => 'Własna aplikacja';

  @override
  String get connectLaneSourceConnect => 'Connect';

  @override
  String get connectLaneSourceOff => 'Wyłączone';

  @override
  String get connectTitle => 'Control Center Connect';

  @override
  String get connectDescription =>
      'Czyich aplikacji używa ten serwer dla GitHub, Kalendarza Google, Linear, Slack i wyszukiwania GIF-ów.';

  @override
  String get connectFactMode => 'Aplikacje logowania';

  @override
  String get connectHealthDown => 'Nie działa';

  @override
  String get connectLocked =>
      'Ustawia to CC_CONNECT_URL w środowisku tego serwera. Zmień to tam i uruchom serwer ponownie.';

  @override
  String get connectLanesTitle => 'Gdzie odbywa się każde logowanie';

  @override
  String get connectLanesDescription =>
      'Własna aplikacja zawsze ma pierwszeństwo przed Connect dla swojego dostawcy.';

  @override
  String get connectServerGroup => 'Ten serwer';

  @override
  String get connectInstallId => 'Identyfikator instalacji';

  @override
  String get connectInstallIdHint =>
      'Identyfikuje ten serwer w Connect. Przekaż go właścicielowi organizacji lub operatorowi Connect, który o niego poprosi.';

  @override
  String get connectInstallIdEmpty =>
      'Nadawany przy pierwszym użyciu Connect przez ten serwer.';

  @override
  String get connectTestOk => 'Connect działa.';

  @override
  String get connectRotateKey => 'Wymień klucz';

  @override
  String get connectRotateKeyTitle => 'Wymienić klucz Connect tego serwera?';

  @override
  String get connectRotateKeyBody =>
      'Ten serwer dostaje nowy klucz i nowy identyfikator instalacji, a stary identyfikator jest wycofywany w Connect: logowania zapieczętowane pod nim oraz stary klucz przestają tam działać, więc każdy, kto logował się przez Connect, będzie musiał zalogować się ponownie. Tokeny już wydane działają do wygaśnięcia. Logowania przez twoje własne aplikacje nie są dotknięte. Jeśli Connect jest nieosiągalny, nic się nie zmienia i możesz spróbować ponownie.';

  @override
  String get connectRotateKeyDone =>
      'Klucz wymieniony. Wszyscy, którzy logowali się przez Connect, muszą zalogować się ponownie.';

  @override
  String get connectCliLabel => 'Z terminala';

  @override
  String get onboardingStepSignIn => 'Logowanie';

  @override
  String get onboardingStepTickets => 'Zgłoszenia';

  @override
  String get onboardingTicketsTitle => 'Gdzie przechowujesz swoje zgłoszenia?';

  @override
  String get onboardingTicketsSubtitle =>
      'Przechowuj zgłoszenia w Control Center albo pracuj z tymi, które twój zespół już ma w Linear. Przy Linear zaloguj się, aby to, co tam robisz, było wykonywane w twoim imieniu. Możesz to zmienić później w Ustawienia → Obszar roboczy → Integracje.';

  @override
  String get onboardingConnectTitle => 'Wybierz, jak osoby się logują';

  @override
  String get onboardingConnectSubtitle =>
      'Control Center współpracuje z GitHub, Kalendarzem Google, Linear, Slack i wyszukiwaniem GIF-ów przez aplikacje zarejestrowane u każdego dostawcy. Wybierz, czyich aplikacji używa ten serwer. Możesz to później zmienić w Ustawienia → Serwer → Logowanie jednokrotne.';

  @override
  String get onboardingConnectOwnNext =>
      'Utwórz teraz aplikację GitHub dla tego serwera albo dodaj swoje aplikacje później w Ustawienia → Serwer → Logowanie jednokrotne.';

  @override
  String get providerServiceApiKey => 'Klucz API usługi';

  @override
  String get providerAppPartial => 'Konfiguracja nie jest ukończona';

  @override
  String providerAppMissingFields(String fields) {
    return 'Nadal brakuje: $fields. Dopóki wszystkie pola nie zostaną uzupełnione, logowania dla tego dostawcy są odrzucane, a nie kierowane przez Connect.';
  }

  @override
  String get providerAppsGroupSignInLinearDescription =>
      'Identyfikator klienta loguje członków. Klucz API usługi pozwala temu serwerowi samodzielnie czytać i zapisywać dane w Linear.';

  @override
  String get providerCallbackUrls => 'Adresy URL wywołania zwrotnego';

  @override
  String get providerCallbackUrlHint =>
      'Zarejestruj go u dostawcy dokładnie w tej postaci.';

  @override
  String get providerAppCreateGitHubTitle => 'Utwórz aplikację GitHub';

  @override
  String get providerAppCreateGitHubHint =>
      'GitHub rejestruje aplikację z właściwymi uprawnieniami i adresem zwrotnym, a potem przekazuje jej dane uwierzytelniające temu serwerowi. Nic nie trzeba kopiować ręcznie.';

  @override
  String get providerAppCreateGitHub => 'Utwórz moją aplikację GitHub';

  @override
  String get providerAppCreateGitHubOrg => 'Organizacja (opcjonalnie)';

  @override
  String get providerAppCreateGitHubOrgHint =>
      'Zostaw puste, aby utworzyć aplikację na własnym koncie GitHub. Utworzenie jej w organizacji wymaga właściciela tej organizacji.';

  @override
  String get providerAppSignInReady => 'Osoby mogą się logować.';

  @override
  String get chatLinkWaiting => 'Czekamy na twoją wiadomość bezpośrednią…';

  @override
  String chatLinkClaimTitle(String provider) {
    return 'Czy to twoje konto $provider?';
  }

  @override
  String chatLinkClaimBody(String provider) {
    return 'To konto wysłało twój kod do bota. Potwierdź tylko, jeśli należy do ciebie: po połączeniu to, co wyśle w $provider, będzie działać jako ty w tym obszarze roboczym.';
  }

  @override
  String get chatLinkDecline => 'Odrzuć';

  @override
  String chatLinkDeclined(String provider) {
    return 'Nic nie zostało połączone. Pobierz nowy kod, jeśli nadal chcesz połączyć konto $provider.';
  }

  @override
  String get chatLinkNewCode => 'Pobierz nowy kod';

  @override
  String signInAddControlCenter(String provider) {
    return 'Dodaj Control Center do $provider';
  }

  @override
  String signInAddedControlCenter(String workspace) {
    return 'Dodano Control Center do $workspace';
  }

  @override
  String chatSharedAppHint(String provider) {
    return 'Instaluje współdzieloną aplikację Control Center w twoim obszarze roboczym $provider. Nie trzeba tworzyć aplikacji ani wklejać tokenu.';
  }

  @override
  String chatAddToProvider(String provider) {
    return 'Dodaj do $provider';
  }

  @override
  String get chatSharedAppConnected =>
      'Działa na współdzielonej aplikacji Control Center, więc nie ma tu tokenów ani ustawień bota do zarządzania.';

  @override
  String get chatTicketDraftsTitle => 'Szkice zgłoszeń z czatu';

  @override
  String get chatTicketDraftsDescription =>
      'Szkic staje się zgłoszeniem w backlogu dopiero wtedy, gdy utworzysz je tutaj. Pozostawione szkice są usuwane po jednym dniu.';

  @override
  String chatTicketDraftFrom(String provider) {
    return 'Z $provider';
  }

  @override
  String get chatTicketDraftCreate => 'Utwórz zgłoszenie';

  @override
  String chatTicketDraftCreated(String key) {
    return 'Utworzono $key';
  }

  @override
  String workspaceProviderAppMissingFields(String fields) {
    return 'Wciąż brakuje: $fields. Dopóki wszystkie pola nie są wypełnione, ten dostawca jest wyłączony w tym obszarze roboczym. Nie wraca do aplikacji tego serwera.';
  }

  @override
  String get workspaceProviderAppClientChangeHint =>
      'Zmiana aplikacji wylogowuje wszystkich w tym obszarze roboczym. Zalogują się ponownie przy użyciu nowej aplikacji.';

  @override
  String get workspaceProviderAppKlipyKey => 'Klucz aplikacji';

  @override
  String get workspaceProviderAppKlipyHint =>
      'Wyszukiwanie GIF-ów w tym obszarze roboczym używa tego klucza.';

  @override
  String get settingsWorkspaceIntegrations => 'Integracje';

  @override
  String get settingsWorkspaceIntegrationsDescription =>
      'Hosting kodu, zgłoszenia, kalendarz, czat i wyszukiwanie GIF-ów w tym obszarze roboczym oraz to, przez które aplikacje się logują.';

  @override
  String get workspaceConnectDescription =>
      'Z jakich aplikacji ten obszar roboczy korzysta w przypadku GitHuba, Kalendarza Google, Linear, Slacka i wyszukiwania GIF-ów. Jeśli administrator nie wybierze inaczej, podąża za tym serwerem.';

  @override
  String get workspaceConnectModeInherit => 'Tak samo jak ten serwer';

  @override
  String get workspaceConnectInheritHosted =>
      'Ten serwer używa aplikacji Control Center.';

  @override
  String workspaceConnectInheritCustom(String url) {
    return 'Ten serwer używa serwera Connect pod adresem $url.';
  }

  @override
  String get workspaceConnectInheritOwn =>
      'Ten serwer używa własnych aplikacji.';

  @override
  String get workspaceConnectInheritUnset =>
      'Właściciel serwera jeszcze nie wybrał, więc obowiązują własne aplikacje serwera.';

  @override
  String get workspaceConnectOwnHint =>
      'Używane są tylko aplikacje tego obszaru roboczego. Dodaj każdą z nich poniżej, obok jej dostawcy. Dostawca bez aplikacji jest tu wyłączony; zamiast niego nie są używane aplikacje tego serwera ani Connect.';

  @override
  String get workspaceConnectCustomUrlHint =>
      'Tylko HTTPS. Adresy w sieci prywatnej lub lokalnej są odrzucane.';

  @override
  String get workspaceConnectLocked =>
      'CC_CONNECT_URL w środowisku tego serwera określa, dokąd trafiają logowania, więc ten obszar roboczy nie może wybrać własnego Connect. Może podążać za tym serwerem albo używać własnych aplikacji.';

  @override
  String get workspaceConnectSwitchTitle =>
      'Przełączyć aplikacje logowania tego obszaru roboczego?';

  @override
  String get workspaceConnectSwitchBody =>
      'Wszyscy w tym obszarze roboczym muszą zalogować się ponownie do GitHuba, Linear i Kalendarza Google przez nowe aplikacje. Logowania wykonane przez obecne aplikacje przestaną tu działać.';

  @override
  String get workspaceConnectSwitchAction => 'Przełącz aplikacje';

  @override
  String get workspaceConnectLanesDescription =>
      'Zgodne z wyborem powyżej. Dostawca nigdy nie wraca do innej aplikacji.';

  @override
  String get workspaceConnectLaneWorkspaceOwn => 'Aplikacja obszaru roboczego';

  @override
  String get workspaceConnectLaneServerOwn => 'Aplikacja serwera';

  @override
  String get workspaceGitHubAppTitle => 'Aplikacja GitHub';

  @override
  String get workspaceGitHubAppOwnDescription =>
      'Własna aplikacja tego obszaru roboczego działa w imieniu jego repozytoriów i loguje członków. Nigdy nie wraca do aplikacji tego serwera ani do Connect.';

  @override
  String get workspaceGitHubAppSharedDescription =>
      'Ten obszar roboczy korzysta z aplikacji GitHub dostarczanej przez jego aplikacje logowania. Zainstaluj ją na kontach, do których należą Twoje repozytoria.';

  @override
  String get workspaceGitHubAppActingTitle =>
      'Działa w imieniu tego obszaru roboczego';

  @override
  String get workspaceGitHubAppActingDescription =>
      'Bot aplikacji komentuje, recenzuje i odpytuje pull requesty w repozytoriach tego obszaru roboczego.';

  @override
  String workspaceOwnAppTitle(String provider) {
    return 'Aplikacja $provider';
  }

  @override
  String workspaceOwnAppDescription(String provider) {
    return 'Logowania i żądania $provider w tym obszarze roboczym korzystają wyłącznie z tej aplikacji.';
  }

  @override
  String get workspaceGifsTitle => 'GIF-y';

  @override
  String get workspaceGifsSourceWorkspaceOwn =>
      'Wyszukiwanie GIF-ów używa klucza Klipy tego obszaru roboczego.';

  @override
  String get workspaceGifsSourceServerOwn =>
      'Wyszukiwanie GIF-ów używa klucza Klipy tego serwera.';

  @override
  String get workspaceGifsSourceConnect =>
      'Wyszukiwanie GIF-ów działa przez Control Center Connect.';

  @override
  String get workspaceGifsSourceOff =>
      'Wyszukiwanie GIF-ów jest wyłączone w tym obszarze roboczym.';

  @override
  String openOnForge(String forge) {
    return 'Otwórz w $forge';
  }

  @override
  String prFilesTruncatedNotice(String forge, int count) {
    return 'Wyświetlono pierwsze $count plików. $forge nie wyświetla pozostałych.';
  }

  @override
  String get connectForgeToLoadPrs =>
      'Połącz hosting kodu, aby wczytać pull requesty';

  @override
  String get connectForgeHint =>
      'Połącz GitHub, GitLab lub Bitbucket w Ustawienia → Ty → Profil';

  @override
  String get addForgeRepoPrompt =>
      'Dodaj co najmniej jedno repozytorium w GitHub, GitLab lub Bitbucket, aby zobaczyć pull requesty';

  @override
  String get composePrNoForgeRepo => 'Nie wybrano hostowanego repozytorium';

  @override
  String get composePrNoForgeRepoHint =>
      'Wybierz obszar roboczy z repozytorium w GitHub, GitLab lub Bitbucket, aby otworzyć pull request.';

  @override
  String composePrForgeNotConnected(String forge) {
    return 'Połącz $forge, aby otworzyć pull request w tym repozytorium';
  }

  @override
  String connectionNeedsSignInAs(String provider, String account) {
    return 'Twoje logowanie do $provider jako $account wygasło. Zaloguj się ponownie.';
  }

  @override
  String get connectionPaused =>
      'Wstrzymane: zmieniła się usługa logowania tego obszaru roboczego';

  @override
  String connectionUnreachable(String provider) {
    return 'Nie można teraz połączyć się z $provider. Ponawianie.';
  }

  @override
  String get forgeSignInBannerPausedBody =>
      'Twoje logowanie zostaje zachowane i zadziała ponownie, gdy usługa wróci. Administrator obszaru roboczego może sprawdzić konfigurację logowania w Integracjach.';

  @override
  String get signInErrorAttemptUnknown =>
      'Serwer został uruchomiony ponownie. Zacznij logowanie od nowa.';

  @override
  String signInUnavailableNotConfigured(String provider) {
    return 'Logowanie przez $provider nie jest skonfigurowane w tym obszarze roboczym.';
  }

  @override
  String signInUnavailableMisconfigured(String provider, String error) {
    return 'Logowanie przez $provider jest źle skonfigurowane: $error';
  }

  @override
  String signInUnavailableOwnAppMissing(String provider) {
    return 'Ten obszar roboczy używa własnych aplikacji, ale nie ma aplikacji $provider.';
  }

  @override
  String signInUnavailableConnectUnprovisioned(String provider) {
    return 'Ta kompilacja nie może zweryfikować Control Center Connect, więc logowanie przez $provider jest wyłączone.';
  }

  @override
  String get signInUnavailableConnectPinsPending =>
      'Usługa logowania tego obszaru roboczego zmieniła tożsamość. Administrator musi ją potwierdzić.';

  @override
  String get signInUnavailableConnectUnreachable =>
      'Nie można teraz połączyć się z usługą logowania tego obszaru roboczego.';

  @override
  String get signInUnavailableConnectUrlInvalid =>
      'Brak adresu usługi logowania tego obszaru roboczego lub jest on nieprawidłowy.';

  @override
  String get signInUnavailableBlockedByEnvironment =>
      'Operator serwera ustawił usługę logowania na stałe, więc wybór tego obszaru roboczego nie obowiązuje.';

  @override
  String signInUnavailableLaneNotOffered(String provider) {
    return 'Usługa logowania tego obszaru roboczego nie obsługuje $provider.';
  }

  @override
  String get signInOpenIntegrations => 'Otwórz integracje';

  @override
  String get signInOpenServerSettings => 'Otwórz ustawienia logowania';

  @override
  String forgeTokenRequiredBody(String provider) {
    return 'To działa w Twoim imieniu w $provider, a nie dodano tokenu. Dodaj go i spróbuj ponownie.';
  }

  @override
  String disconnectProviderTitle(String provider) {
    return 'Rozłączyć $provider?';
  }

  @override
  String disconnectProviderBody(String provider) {
    return 'Aby pracować na repozytoriach w $provider, trzeba będzie połączyć go ponownie.';
  }

  @override
  String disconnectScopeWorkspaceBody(String provider) {
    return 'To rozłącza $provider tylko w tym obszarze roboczym. Inne obszary robocze zachowują własne połączenie.';
  }

  @override
  String disconnectScopeGlobalBody(String provider) {
    return 'To rozłącza $provider w każdym obszarze roboczym, który współdzieli to połączenie.';
  }

  @override
  String disconnectedFromWorkspace(String provider) {
    return 'Rozłączono $provider z tym obszarem roboczym';
  }

  @override
  String disconnectedFromAllWorkspaces(String provider) {
    return 'Rozłączono $provider ze wszystkimi obszarami roboczymi';
  }

  @override
  String repoAccessInstallTitle(String owner) {
    return 'Zainstaluj GitHub App w $owner';
  }

  @override
  String repoAccessInstallBody(String repos) {
    return 'Automatyzacja nie dotrze do $repos, dopóki aplikacja nie zostanie tam zainstalowana.';
  }

  @override
  String repoAccessSelectTitle(String repos) {
    return 'Dodaj $repos do repozytoriów GitHub App';
  }

  @override
  String get repoAccessSelectBody =>
      'Aplikacja jest zainstalowana na tym koncie, ale jeszcze nie widzi tych repozytoriów.';

  @override
  String get repoAccessChooseRepos => 'Wybierz repozytoria';

  @override
  String get repoAccessSuspendedTitle =>
      'Instalacja GitHub App została wstrzymana';

  @override
  String repoAccessSuspendedBody(String repos) {
    return 'Automatyzacja dla $repos jest wstrzymana, dopóki właściciel konta nie wznowi instalacji w GitHub.';
  }

  @override
  String get repoAccessAutomationPausedTitle => 'Automatyzacja jest wstrzymana';

  @override
  String repoAccessOwnerCannotSeeBody(String repos) {
    return 'Osoba odpowiedzialna za automatyzację tego obszaru roboczego nie widzi już $repos, więc nic nie działa tam w jej imieniu.';
  }

  @override
  String repoAccessOwnerNotSignedInBody(String repos) {
    return 'Osoba odpowiedzialna za automatyzację tego obszaru roboczego nie jest zalogowana do forge, więc automatyzacja dla $repos czeka, aż się zaloguje.';
  }

  @override
  String repoAccessTransient(String repos) {
    return 'Nie udało się sprawdzić dostępu do $repos. Ponawianie.';
  }

  @override
  String repoAccessAskAdmins(String admins) {
    return 'Poproś $admins o naprawienie tego.';
  }

  @override
  String get repoAccessAskAnAdmin =>
      'Poproś administratora obszaru roboczego o naprawienie tego.';

  @override
  String hiddenReposSignIn(int count, String forge) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Zaloguj się do $forge, aby zobaczyć pull requesty z kolejnych repozytoriów: $count',
      one:
          'Zaloguj się do $forge, aby zobaczyć pull requesty z jeszcze 1 repozytorium',
    );
    return '$_temp0';
  }

  @override
  String hiddenReposNoForgeAccess(int count, String forge) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ukryte repozytoria, których Twoje konto $forge nie widzi: $count',
      one: '1 repozytorium jest ukryte, bo Twoje konto $forge go nie widzi',
    );
    return '$_temp0';
  }

  @override
  String hiddenReposNoGrant(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Ukryte repozytoria, do których nie masz dostępu w tym obszarze roboczym: $count',
      one:
          '1 repozytorium jest ukryte, bo nie masz do niego dostępu w tym obszarze roboczym',
    );
    return '$_temp0';
  }

  @override
  String hiddenReposChecking(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Sprawdzanie Twojego dostępu do kolejnych repozytoriów: $count…',
      one: 'Sprawdzanie Twojego dostępu do jeszcze 1 repozytorium…',
    );
    return '$_temp0';
  }

  @override
  String get repoLinkAccessWarningsTitle =>
      'Połączono, ale automatyzacja nie dociera jeszcze wszędzie';

  @override
  String get githubInstallOnAnotherOrganization =>
      'Zainstaluj w innej organizacji';

  @override
  String get forgeTokenEmailLabel => 'E-mail konta Atlassian';

  @override
  String get forgeTokenEmailInvalid =>
      'Wpisz adres e-mail swojego konta Atlassian.';

  @override
  String get forgeTokenApiTokenLabel => 'Token API';

  @override
  String get forgeTokenBitbucketHint =>
      'Tokeny API Bitbucket działają razem z adresem e-mail konta Atlassian, które je utworzyło.';

  @override
  String get automationTokensTitle => 'Tokeny automatyzacji';

  @override
  String get automationTokensRepoHint =>
      'Praca w tle w GitLabie i Bitbucket, na przykład aktualizacje pull requestów, komentarze z przeglądu AI i merge requesty, o które nikt nie prosił, używa tokenu dostępu bota, nigdy tokenu osoby. Własny token repozytorium ma pierwszeństwo przed tokenem przestrzeni roboczej.';

  @override
  String get automationTokensWorkspaceHint =>
      'Używany dla każdego repozytorium GitLab lub Bitbucket w tej przestrzeni roboczej, które nie ma własnego tokenu automatyzacji. Praca w tle jest tam widoczna jako bot tego tokenu.';

  @override
  String get automationTokenNone =>
      'Brak tokenu. Automatyzacja jest tu wstrzymana.';

  @override
  String get automationTokenFromWorkspace =>
      'Używa tokenu przestrzeni roboczej';

  @override
  String automationTokenActsAs(String name) {
    return 'Działa jako $name';
  }

  @override
  String get automationTokenStored => 'Dodano token dostępu';

  @override
  String get automationTokenRejected =>
      'Platforma odrzuciła ten token. Zastąp go.';

  @override
  String automationTokenDialogTitle(String forge) {
    return 'Token automatyzacji $forge';
  }

  @override
  String get automationTokenGitLabHint =>
      'Wklej token dostępu projektu lub grupy. Potrzebuje read_api i read_repository; dodaj api i write_repository dla komentarzy, merge requestów i pushy. GitLab pokazuje jego pracę jako bota tokenu.';

  @override
  String get automationTokenBitbucketHint =>
      'Wklej token dostępu repozytorium, projektu lub przestrzeni roboczej z odczytem repozytorium oraz zapisem pull requestów dla komentarzy i pull requestów. Twój własny token API należy do sekcji Ty → Profil, nie tutaj.';

  @override
  String automationTokenUnreadable(String repos) {
    return 'Token zapisany, ale nie może odczytać $repos. Automatyzacja pozostaje tam wstrzymana.';
  }

  @override
  String get automationTokenRemoveTitle => 'Usunąć token automatyzacji?';

  @override
  String get automationTokenRemoveBody =>
      'Automatyzacja zależna od tego tokenu zostanie wstrzymana, dopóki nie dodasz innego.';

  @override
  String automationTokenWorkspaceTarget(String forge) {
    return 'Każde repozytorium $forge bez własnego tokenu';
  }

  @override
  String repoAccessAutomationTokenMissingBody(String repos) {
    return 'Żaden token automatyzacji nie może odczytać $repos, więc praca w tle jest tam wstrzymana.';
  }

  @override
  String get settingsCommitsDescription =>
      'Commity z pracy, którą rozpoczynasz, noszą twoje imię. Wybierz, kto jeszcze ma być wymieniony i czy platformy hostingu kodu mają oznaczać twoje commity jako zweryfikowane.';

  @override
  String get settingsCommitAuthorshipSection => 'Autorstwo';

  @override
  String get settingsCommitAuthorshipYoursLabel => 'Praca, którą rozpoczynasz';

  @override
  String get settingsCommitAuthorshipYoursBody =>
      'Jesteś autorem i committerem na adres e-mail, który hosting kodu zweryfikował dla twojego logowania. Dotyczy to czatów z agentami, pipeline\'ów, które uruchamiasz, i commitów, które tworzysz w edytorze.';

  @override
  String get settingsCommitAuthorshipBotLabel => 'Automatyczne uruchomienia';

  @override
  String get settingsCommitAuthorshipBotBody =>
      'Uruchomienia zlecone przez harmonogram lub webhook są commitowane jako bot i nigdy nie są podpisywane.';

  @override
  String get settingsCommitAuthorshipSignInNote =>
      'Dopóki nie zalogujesz się do hostingu kodu w obszarze roboczym, twoje uruchomienia tam są commitowane jako bot.';

  @override
  String get settingsCoauthorCreditTitle =>
      'Dodawaj Control Center jako współautora';

  @override
  String get settingsCoauthorCreditDescription =>
      'Twoje commity wymieniają Control Center (@usectrl) jako współautora, a automatyczne uruchomienia, które włączyłeś, wymieniają ciebie. Po wyłączeniu nie dodaje się żadnej z tych linii.';

  @override
  String get settingsCoauthorCreditWorkspaceOverride =>
      'Ustawienie tego obszaru roboczego zastępuje Twój osobisty wybór. Twoja preferencja jest zapisana, ale nie obowiązuje tutaj.';

  @override
  String get settingsCoauthorCreditLoading => 'Wczytywanie ustawień autorstwa…';

  @override
  String get settingsWorkspaceCoauthorCreditTitle => 'Uznanie współautorstwa';

  @override
  String get settingsWorkspaceCoauthorCreditDescription =>
      'Czy commity zawierają linie współautorów: Control Center w commitach członka oraz członkowie, którzy włączyli automatyczne uruchomienie, w jego commitach. Wybór tutaj nadpisuje ustawienie każdego członka.';

  @override
  String get settingsWorkspaceCoauthorCreditInherit =>
      'Użyj preferencji każdego członka';

  @override
  String get settingsWorkspaceCoauthorCreditAlways =>
      'Zawsze dodawaj uznanie współautorstwa';

  @override
  String get settingsWorkspaceCoauthorCreditNever =>
      'Nigdy nie dodawaj uznania współautorstwa';

  @override
  String get settingsCommitSigningSection => 'Zweryfikowane commity';

  @override
  String get settingsCommitSigningStatusOn => 'Podpisywanie';

  @override
  String get settingsCommitSigningStatusOff => 'Bez podpisu';

  @override
  String get settingsCommitSigningIntro =>
      'Ten serwer może podpisywać twoje commity kluczem, który jest twój, dzięki czemu GitHub i GitLab pokazują je jako zweryfikowane. Nic nie jest podpisywane, dopóki nie utworzysz klucza.';

  @override
  String get settingsCommitSigningCreate => 'Utwórz klucz podpisywania';

  @override
  String get settingsCommitSigningCreated =>
      'Utworzono klucz podpisywania. Dodaj go do swojego konta w hostingu kodu.';

  @override
  String get settingsCommitSigningPublicKeyLabel => 'Klucz publiczny';

  @override
  String get settingsCommitSigningKeyCopied => 'Skopiowano klucz publiczny';

  @override
  String get settingsCommitSigningFingerprintLabel => 'Odcisk palca';

  @override
  String get settingsCommitSigningCreatedLabel => 'Utworzono';

  @override
  String get settingsCommitSigningAddTitle =>
      'Dodaj go do swojego konta w hostingu kodu';

  @override
  String get settingsCommitSigningAddDescription =>
      'Commit jest pokazywany jako zweryfikowany tylko wtedy, gdy jesteś jednocześnie zalogowany do tego hostingu kodu w obszarze roboczym, dzięki czemu hosting potwierdza twój e-mail.';

  @override
  String get settingsCommitSigningGitHubSteps =>
      'Settings → SSH and GPG keys → New SSH key. Ustaw Key type na Signing Key.';

  @override
  String get settingsCommitSigningGitLabSteps =>
      'Preferences → SSH Keys. Ustaw Usage type na Signing.';

  @override
  String get settingsCommitSigningBitbucketSteps =>
      'Commity w Bitbucket nie są podpisywane. Nie dodawaj tego klucza do swojego konta Bitbucket: klucz SSH tam jest także logowaniem.';

  @override
  String get settingsCommitSigningUnsupported => 'Nieobsługiwane';

  @override
  String get settingsCommitSigningTrustTitle => 'Czemu ufasz';

  @override
  String get settingsCommitSigningTrustPrivate =>
      'Klucz prywatny nigdy nie opuszcza tego serwera.';

  @override
  String get settingsCommitSigningTrustControl =>
      'Ktokolwiek kontroluje ten serwer, może podpisywać commity jako ty, dopóki klucz znajduje się na twoim koncie w hostingu kodu.';

  @override
  String get settingsCommitSigningTrustVerified =>
      'W GitHub commity już pokazane jako zweryfikowane pozostają zweryfikowane po usunięciu klucza.';

  @override
  String get settingsCommitSigningDelete => 'Usuń klucz';

  @override
  String get settingsCommitSigningDeleteTitle => 'Usunąć klucz podpisywania?';

  @override
  String get settingsCommitSigningDeleteBody =>
      'Od teraz twoje commity nie będą podpisywane. Klucz pozostaje na twoich kontach w hostingu kodu, dopóki go tam nie usuniesz.';

  @override
  String get settingsCommitSigningDeleted => 'Usunięto klucz podpisywania';

  @override
  String settingsCommitSigningLoadFailed(String error) {
    return 'Nie udało się wczytać twojego klucza podpisywania: $error';
  }

  @override
  String get accountProfileTitle => 'Profil';

  @override
  String get accountProfileDescription =>
      'Kim jesteś w każdym obszarze roboczym i jakie masz własne konta do hostingu kodu, zgłoszeń, kalendarza i czatu.';

  @override
  String get accountSectionTitle => 'Konto';

  @override
  String get accountSectionDescription =>
      'Twoja nazwa użytkownika i imię podążają za tobą do każdego obszaru roboczego. Obszar roboczy może pokazywać inne imię lub e-mail: ustaw to w Obszar roboczy → Profil i tożsamość.';

  @override
  String accountLoadFailed(String error) {
    return 'Nie udało się wczytać twojego profilu: $error';
  }

  @override
  String get accountDisplayNameHint =>
      'Imię i nazwisko, które inni widzą przy twoich wiadomościach i recenzjach.';

  @override
  String get accountDisplayNameRequired => 'Wpisz nazwę wyświetlaną.';

  @override
  String get accountFieldCannotBeCleared => 'Można to zmienić, ale nie usunąć.';

  @override
  String get accountAvatarLabel => 'Zdjęcie';

  @override
  String get accountAvatarHint =>
      'Link do kwadratowego obrazu, zaczynający się od https://.';

  @override
  String get accountAvatarInvalid =>
      'Użyj linku zaczynającego się od https://.';

  @override
  String get usernameLabel => 'Nazwa użytkownika';

  @override
  String get usernameRule =>
      'Od 2 do 32 małych liter, cyfr, kropek, myślników lub podkreśleń. Ludzie wspominają cię właśnie tak.';

  @override
  String get usernameAvailable => 'Dostępna.';

  @override
  String usernameAvailableAs(String username) {
    return 'Dostępna. Zostanie zapisana jako $username.';
  }

  @override
  String get usernameInvalid =>
      'Użyj od 2 do 32 małych liter, cyfr, „.”, „_” lub „-”, zaczynając i kończąc literą lub cyfrą.';

  @override
  String get usernameReserved => 'Ta nazwa użytkownika jest zarezerwowana.';

  @override
  String get usernameTaken => 'Ta nazwa użytkownika jest zajęta.';

  @override
  String get usernameCheckFailed =>
      'Nie udało się sprawdzić tej nazwy w tej chwili. Możesz nadal zapisać; decyduje serwer.';

  @override
  String get linkedAccountsTitle => 'Połączone konta';

  @override
  String get linkedAccountsIdentityProvider => 'Dostawca tożsamości';

  @override
  String get linkedAccountStatusNeedsSignIn => 'Wymaga logowania';

  @override
  String get linkedAccountStatusPaused => 'Wstrzymano';

  @override
  String get linkedAccountStatusUnreachable => 'Niedostępne';

  @override
  String get ssoIdentityDescription =>
      'Dostawca tożsamości, przez który logujesz się na swoje konto. Zarządza nim osoba administrująca tym serwerem.';

  @override
  String get settingsAccountsDescription =>
      'Konta, które połączysz na własne potrzeby. Control Center działa w ich imieniu, a zmiany dotyczą tylko Ciebie.';

  @override
  String get accountReachServer =>
      'Używane we wszystkich obszarach roboczych na tym serwerze.';

  @override
  String accountReachWorkspace(String workspace) {
    return 'Używane tylko w $workspace.';
  }

  @override
  String forgeReachGitHubOwnApp(String workspace) {
    return 'GitHub jest używany tylko w $workspace, który ma własne aplikacje logowania. GitLab i Bitbucket są używane we wszystkich obszarach roboczych na tym serwerze.';
  }

  @override
  String get yourAccountLabel => 'Twoje konto';

  @override
  String yourAccountEntry(String provider, String detail) {
    return '$provider: $detail';
  }

  @override
  String yourAccountLineSemantics(String status) {
    return 'Twoje konto: $status. Otwiera Ty → Profil.';
  }

  @override
  String get yourForgeAccountNone => 'Nie połączono konta hostingu kodu';

  @override
  String yourAccountNotConnected(String provider) {
    return 'Nie połączono konta $provider';
  }

  @override
  String yourChatAccountNotLinked(String provider) {
    return 'Nie powiązano konta $provider';
  }

  @override
  String get demoUnavailableAccount =>
      'W demo jesteś tymczasowym gościem, więc nie ma konta do zmiany: brak nazwy użytkownika, profilu i połączonych kont.';

  @override
  String get onboardingStepYou => 'Ty';

  @override
  String get onboardingYouTitle => 'Wybierz swoją nazwę użytkownika';

  @override
  String get onboardingYouSubtitle =>
      'Twoja nazwa użytkownika to sposób, w jaki ludzie cię wspominają, i jak oznaczana jest twoja praca. Możesz ją i swoją nazwę wyświetlaną zmienić później w Ustawienia → Ty → Profil.';

  @override
  String get onboardingWorkspaceSubtitle =>
      'Nazwij swój pierwszy obszar roboczy: projekt, zespół lub inicjatywę. Logo możesz dodać już teraz, a repozytoria połączyć później w Ustawienia → Obszar roboczy → Repozytoria.';

  @override
  String get onboardingSandboxSubtitle =>
      'Agenty działają w piaskownicy, więc nie mogą dotykać reszty komputera. Możesz to pominąć teraz i włączyć później w Ustawienia → Serwer → Piaskownica.';

  @override
  String get onboardingVoiceSubtitle =>
      'Wybierz model mowy i zainstaluj go, aby dyktować wiadomości do pola wpisywania. Parakeet TDT v3, zalecany model, jest szybki i wielojęzyczny oraz działa na Twoim serwerze. Możesz to pominąć i włączyć później w Ustawienia → Serwer → Modele głosu i spotkań.';

  @override
  String signInErrorAccountAlreadyBound(String provider) {
    return 'To konto $provider jest już połączone z inną osobą na tym serwerze. Zaloguj się innym kontem $provider.';
  }

  @override
  String forgeTokenExpiresOn(String date) {
    return 'Token wygasa $date';
  }

  @override
  String forgeTokenExpiredOn(String date) {
    return 'Token wygasł $date. Wklej nowy, aby dalej działał.';
  }

  @override
  String personTokenUnreachable(String forge) {
    return 'Nie udało się połączyć z $forge, aby sprawdzić ten token. Spróbuj ponownie za chwilę.';
  }

  @override
  String personTokenRejected(String forge) {
    return '$forge nie akceptuje tego tokenu. Sprawdź, czy skopiowano go w całości i czy nie został unieważniony.';
  }

  @override
  String personTokenWrongKind(String forge) {
    return 'To nie jest token osobisty. Wklej osobisty token dostępu z własnego konta $forge, a nie token projektu, grupy, obszaru roboczego ani bota.';
  }

  @override
  String personTokenNarrowScope(String scope) {
    return 'Temu tokenowi brakuje zakresu $scope, który jest potrzebny do przeglądania i komentowania. Utwórz token, który go ma.';
  }

  @override
  String get personTokenExpired =>
      'Ten token wygasł. Utwórz nowy i wklej go tutaj.';

  @override
  String get settingsCommitSigningTrustAgents =>
      'Agenty, które uruchamiasz, mogą tworzyć commity podpisane jako ty, w dowolnym repozytorium, w którym pracują. Usunięcie klucza tutaj natychmiast to zatrzymuje: uruchomienia już trwające nie podpisują niczego więcej.';

  @override
  String connectRotateKeyFailed(String error) {
    return 'Klucz nie został zrotowany i nic się nie zmieniło: $error Spróbuj ponownie.';
  }

  @override
  String get noWorkspaceInviteTitle => 'Nie jesteś jeszcze w obszarze roboczym';

  @override
  String get noWorkspaceInviteBody =>
      'Administrator obszaru roboczego musi cię zaprosić albo właściciel serwera może utworzyć dla ciebie obszar roboczy. Otworzy się tutaj, gdy tylko zostaniesz dodany.';

  @override
  String noWorkspaceSignedInAs(String name) {
    return 'Zalogowano jako $name';
  }

  @override
  String get noWorkspaceCheckAgain => 'Sprawdź ponownie';

  @override
  String get noWorkspaceSignOut => 'Wyloguj się';

  @override
  String get workspaceCreateOwnerOnly =>
      'Tylko właściciel serwera może tworzyć obszary robocze. Poproś go o utworzenie jednego albo poproś administratora obszaru roboczego o zaproszenie cię.';

  @override
  String repoLinkNoWorkspaceToAddTo(String repo) {
    return '$repo nie znajduje się w żadnym z twoich obszarów roboczych, a nie jesteś w obszarze roboczym, do którego można by je dodać. Poproś administratora obszaru roboczego o zaproszenie cię.';
  }

  @override
  String get serverOwnerOnly => 'Tylko właściciel serwera może to zrobić';

  @override
  String get ideCodeServerOwnerOnlyHint =>
      'Pełny edytor działa na maszynie serwera, więc tylko właściciel serwera może go otworzyć. Nadal możesz otwierać i edytować pliki z Eksploratora.';

  @override
  String get terminalSandboxedBadge => 'W piaskownicy';

  @override
  String get terminalSandboxedHint =>
      'Działa w piaskownicy wewnątrz folderów tego obszaru roboczego, więc niektóre narzędzia i ścieżki hosta nie są tutaj dostępne.';

  @override
  String get terminalHostShellOwnerOnly =>
      'Powłoka hosta działa na serwerze bez piaskownicy, więc tylko właściciel serwera może ją otworzyć. Zwykły terminal działa w piaskownicy.';

  @override
  String get terminalOutsideWorkspace =>
      'Terminal można otworzyć tylko wewnątrz własnych folderów tego obszaru roboczego.';

  @override
  String get environmentHostOwnerOnly =>
      'Tylko właściciel serwera może zapisać lub zatwierdzić środowisko działające na hoście serwera. Administrator obszaru roboczego może użyć takiego, które działa w stanowisku (rig).';

  @override
  String get settingsCommitsNoHooks =>
      'Commity, które tworzysz w edytorze aplikacji, nie uruchamiają żadnych hooków Git z repozytorium, jak przy git commit --no-verify: serwer uruchamia Git na własnym hoście, w drzewie, które agenty i pull requesty mogą zmieniać.';

  @override
  String get mcpTokenDescription =>
      'Klienty MCP wysyłają ten token z każdym żądaniem jako nagłówek Authorization: Bearer. Serwer tworzy go przy pierwszym uruchomieniu; możesz go zrotować, ale nie usunąć.';

  @override
  String get mcpShowToken => 'Pokaż token';

  @override
  String get mcpHideToken => 'Ukryj token';

  @override
  String get mcpRotateToken => 'Zrotuj token';

  @override
  String get mcpRotateTokenTitle => 'Zrotować token MCP?';

  @override
  String get mcpRotateTokenBody =>
      'Serwer od razu przełącza się na nowy token. Każdy klient MCP, który nadal używa obecnego, zostanie odrzucony, dopóki nie dostanie nowego.';

  @override
  String get mcpTokenRotated =>
      'Token zrotowany. Przekaż nowy token swoim klientom MCP.';

  @override
  String get mcpOwnerOnlyTitle =>
      'Punkt końcowy MCP jest dla właściciela serwera';

  @override
  String get mcpOwnerOnlyBody =>
      'Jego token otwiera każde narzędzie na tym serwerze, więc tylko właściciel serwera może go zobaczyć, zrotować albo uruchomić i zatrzymać punkt końcowy.';

  @override
  String get activityRotatedMcpToken => 'Zrotowano token MCP';

  @override
  String get connectRotateKeyRetireFailedTitle =>
      'Connect nie mógł wycofać starego klucza';

  @override
  String get connectRotateKeyForceBody =>
      'Nic się nie zmieniło. Jeśli mimo to zrotujesz, ten serwer dostanie nowy klucz, ale stara tożsamość pozostanie użyteczna w tym Connect, dopóki jej logowania nie wygasną.';

  @override
  String get connectRotateKeyAnyway => 'Zrotuj mimo to';

  @override
  String get settingsAuditLog => 'Dziennik audytu';

  @override
  String get settingsAuditLogDescription =>
      'Kto co zmienił, gdzie i jak się to zakończyło, na serwerze i we wszystkich obszarach roboczych, którymi administrujesz. Operacje serwera zapisują nazwy argumentów, nigdy ich wartości.';

  @override
  String get auditLogNoAccessTitle => 'Tylko dla administratorów';

  @override
  String get auditLogNoAccess =>
      'Dziennik audytu obejmuje serwer i obszary robocze, którymi administrujesz. Nie administrujesz żadnym obszarem roboczym, więc nie ma tu nic do pokazania.';

  @override
  String get auditLogSourceServer => 'Serwer';

  @override
  String get auditLogSourceWorkspace => 'Obszar roboczy';

  @override
  String get auditLogAddFilter => 'Filtr';

  @override
  String get auditLogFilterOptionsHint => 'Filtruj…';

  @override
  String get auditLogFilterActor => 'Aktor';

  @override
  String get auditLogFilterSource => 'Obszar roboczy';

  @override
  String get auditLogFilterOutcome => 'Wynik';

  @override
  String get auditLogFilterTime => 'Czas';

  @override
  String auditLogFilterChip(String category, String values) {
    return '$category: $values';
  }

  @override
  String auditLogFilterChipMore(String values, int count) {
    return '$values +$count';
  }

  @override
  String get auditLogOutcomeOk => 'Sukces';

  @override
  String get auditLogOutcomeDenied => 'Odmówiono';

  @override
  String get auditLogOutcomeFailed => 'Niepowodzenie';

  @override
  String get auditLogTimeAtOrAfter => 'Od';

  @override
  String get auditLogTimeAfter => 'Po';

  @override
  String get auditLogTimeBefore => 'Przed';

  @override
  String get auditLogTimeAtOrBefore => 'Do';

  @override
  String auditLogTimeChip(String operator, String time) {
    return 'Czas $operator $time';
  }

  @override
  String get auditLogTimePresetHour => '1 godzinę temu';

  @override
  String get auditLogTimePresetDay => '24 godziny temu';

  @override
  String get auditLogTimePresetWeek => '7 dni temu';

  @override
  String get auditLogTimePresetMonth => '30 dni temu';

  @override
  String get auditLogTimeExact => 'Dokładny czas';

  @override
  String get auditLogTimeInvalid => 'Wpisz YYYY-MM-DD, opcjonalnie z HH:MM';

  @override
  String get auditLogTimeAdd => 'Dodaj';

  @override
  String repoAccessReplacedTitle(String repo) {
    return '$repo wskazuje teraz na inne repozytorium';
  }

  @override
  String repoAccessReplacedBody(String forge) {
    return 'Ta ścieżka wskazuje teraz na inne repozytorium na $forge. Połącz ją ponownie, aby dalej z niej korzystać.';
  }

  @override
  String get repoRelink => 'Połącz ponownie';

  @override
  String repoRelinked(String repo) {
    return 'Ponownie połączono $repo.';
  }

  @override
  String get repoCodeRepoReplaced =>
      'Ta ścieżka wskazuje teraz na inne repozytorium. Administrator obszaru roboczego musi połączyć ją ponownie, zanim będzie można jej użyć.';

  @override
  String repoCodeForgeCannotRead(String forge) {
    return 'Twoje konto $forge nie może odczytać tego repozytorium.';
  }

  @override
  String repoCodeForgeUnconfirmed(String forge) {
    return 'Nie udało się potwierdzić twojego dostępu do $forge. Spróbuj ponownie.';
  }

  @override
  String get repoCodeForgeCannotReadUnnamed =>
      'Twoje konto w hostingu kodu nie może odczytać tego repozytorium.';

  @override
  String get repoCodeForgeUnconfirmedUnnamed =>
      'Nie udało się potwierdzić twojego dostępu w hostingu kodu. Spróbuj ponownie.';

  @override
  String get repoPathHostPath =>
      'Tylko właściciel serwera może połączyć folder spoza pamięci tego obszaru roboczego.';

  @override
  String get repoPathMissing => 'Na serwerze nie ma niczego pod tą ścieżką.';

  @override
  String get repoPathDataDir =>
      'Repozytorium nie może wskazywać na folder danych serwera.';

  @override
  String get repoPathWorkspaceRoot =>
      'Repozytorium nie może być głównym folderem obszaru roboczego.';

  @override
  String get repoPathOriginMismatch =>
      'Origin tego folderu to inne repozytorium.';

  @override
  String repoGrantNeedsSignIn(String forge) {
    return 'Zapisano. Muszą się zalogować do $forge, zanim będą mogli otworzyć to repozytorium.';
  }

  @override
  String repoGrantCannotRead(String forge) {
    return 'Zapisano. Ich konto $forge nie może jeszcze odczytać tego repozytorium, więc pozostaje ono dla nich ukryte.';
  }

  @override
  String repoGrantUnconfirmed(String forge) {
    return 'Zapisano. Nie udało się w tej chwili potwierdzić ich dostępu do $forge.';
  }

  @override
  String repoLinkAskOwnerToAdd(String repo) {
    return '$repo nie jest połączone w żadnym z twoich obszarów roboczych. Poproś właściciela serwera, aby je dodał.';
  }

  @override
  String get reposEmptyAskOwner =>
      'Właściciel serwera dodaje repozytoria z folderów serwera.';

  @override
  String get accountEmailUnconfirmedHint =>
      'Tylko ty wpisałeś ten adres. Logowanie jednokrotne go nie dopasuje, dopóki właściciel serwera go nie potwierdzi.';

  @override
  String get settingsServerPeople => 'Osoby';

  @override
  String get settingsServerPeopleDescription =>
      'Wszyscy, którzy mają konto na tym serwerze, i to, czy ich adres e-mail jest potwierdzony.';

  @override
  String get serverPeopleLabel => 'Konta';

  @override
  String get serverPeopleOwnerOnly =>
      'Tylko właściciel serwera może zobaczyć konta wszystkich i potwierdzać adresy e-mail.';

  @override
  String get serverPeopleEmailNotConfirmed => 'E-mail niepotwierdzony';

  @override
  String get serverPeopleConfirmEmail => 'Potwierdź e-mail';

  @override
  String serverPeopleConfirmEmailBody(String email, String name) {
    return 'Potwierdzić, że $email należy do $name? Logowanie jednokrotne dopasuje ten adres do jego konta.';
  }

  @override
  String serverPeopleEmailConfirmed(String email) {
    return 'Potwierdzono $email.';
  }

  @override
  String get runSandboxUnavailableTitle =>
      'Agenty potrzebują piaskownicy na tym serwerze';

  @override
  String get runSandboxUnavailable =>
      'Ten serwer nie ma piaskownicy, więc agenty mogą tu uruchamiać tylko jego właściciel. Właściciel może zainstalować piaskownicę albo wyłączyć piaskownicowanie dla wszystkich.';

  @override
  String get repoPathIssueHostPath =>
      'Ten folder znajduje się poza pamięcią obszaru roboczego. Potwierdź, że ten serwer może z niego korzystać.';

  @override
  String get repoPathIssueHostPathAskOwner =>
      'Ten folder znajduje się poza pamięcią obszaru roboczego. Tylko właściciel serwera może to potwierdzić.';

  @override
  String get repoPathIssueMissing =>
      'Na serwerze nie ma już niczego pod tą ścieżką. Usuń to repozytorium i dodaj je ponownie z jego obecnego folderu.';

  @override
  String get repoPathIssueUnusable =>
      'Ten folder nie może być używany jako repozytorium. Usuń go i dodaj repozytorium z innego folderu.';

  @override
  String get repoPathConfirm => 'Potwierdź';

  @override
  String get repoPathConfirmAll => 'Potwierdź wszystkie';

  @override
  String repoPathConfirmAllTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count folderów znajduje się poza pamięcią obszaru roboczego',
      many: '$count folderów znajduje się poza pamięcią obszaru roboczego',
      few: '$count foldery znajdują się poza pamięcią obszaru roboczego',
      one: '1 folder znajduje się poza pamięcią obszaru roboczego',
    );
    return '$_temp0';
  }

  @override
  String get repoPathConfirmAllBody =>
      'Potwierdź, że ten serwer może z nich korzystać. Każde repozytorium jest sprawdzane ponownie z twoim dostępem.';

  @override
  String repoCodeNeedsSignIn(String provider) {
    return 'Zaloguj się do $provider, aby zobaczyć kod tego repozytorium.';
  }

  @override
  String get repoCodeSignIn => 'Zaloguj się';

  @override
  String get ideContentSearchFailed => 'Nie udało się wyszukać w plikach';

  @override
  String get ideWorktreeFileUnavailable =>
      'Ten plik nie jest dostępny w tym worktree.';

  @override
  String get ideChangesLoadFailed => 'Nie udało się wczytać zmian';

  @override
  String repoCodeRepoReplacedOn(String forge) {
    return 'Ta ścieżka wskazuje teraz na inne repozytorium na $forge. Administrator obszaru roboczego musi połączyć ją ponownie, zanim będzie można z niej korzystać.';
  }

  @override
  String get backupRestoreServerOwnerOnly =>
      'Tylko właściciel serwera może przywracać kopie zapasowe. Nadal możesz je pobrać.';

  @override
  String get terminalReadOnlyBadge => 'Tylko do odczytu';

  @override
  String get terminalReadOnlyHint =>
      'Możesz oglądać ten terminal. Pisanie w nim, zmiana rozmiaru lub zatrzymanie wymagają dostępu do zapisu do każdego repozytorium w tej rozmowie.';

  @override
  String get environmentOperateNeedsWrite =>
      'Możesz oglądać to środowisko. Uruchamianie, zatrzymywanie lub ponowne uruchamianie wymaga dostępu do zapisu do każdego repozytorium w tej rozmowie.';

  @override
  String get environmentHostApprovalOwner =>
      'Działa na tym serwerze. Zatwierdź je, aby pozwolić na uruchomienie.';

  @override
  String get environmentHostApprovalMember =>
      'Działa na tym serwerze. Właściciel serwera musi je zatwierdzić, zanim będzie można je uruchomić.';

  @override
  String get environmentHostApprove => 'Zatwierdź';

  @override
  String get environmentHostApproveNeedsAdmin =>
      'Zatwierdź je jako administrator obszaru roboczego: tylko kopia administratora pokazuje wartości sekretne, a zatwierdzenie zapisuje je z powrotem.';

  @override
  String get environmentHostUnapproved =>
      'Właściciel serwera nie zatwierdził jeszcze tego środowiska, więc nie może działać na tym serwerze.';

  @override
  String get environmentHostUnapprovedOwner =>
      'Nie zatwierdziłeś jeszcze tego środowiska. Działa na tym serwerze, więc uruchomi się, gdy zatwierdzisz jego definicję.';

  @override
  String get environmentHostApprovalReview => 'Przejrzyj i zatwierdź';

  @override
  String spaceAccessNeedsSignIn(String provider) {
    return 'Zaloguj się do $provider, aby otworzyć tę przestrzeń.';
  }

  @override
  String spaceAccessForgeCannotRead(String forge) {
    return 'Twoje konto $forge nie może odczytać repozytorium, z którego korzysta ta przestrzeń.';
  }

  @override
  String get spaceAccessForgeCannotReadUnnamed =>
      'Twoje konto w hostingu kodu nie może odczytać repozytorium, z którego korzysta ta przestrzeń.';

  @override
  String get spaceAccessNoGrant =>
      'Nie masz dostępu do odczytu do repozytorium, z którego korzysta ta przestrzeń. Administrator obszaru roboczego może go przyznać.';

  @override
  String get spaceAccessFailed => 'Nie udało się otworzyć tej przestrzeni.';

  @override
  String get contextExplorerRefused =>
      'Podział kontekstu nie jest dostępny w tej sesji.';

  @override
  String get repoLinkForgeRemoteRequired =>
      'Połączone repozytorium wymaga zarówno właściciela, jak i nazwy repozytorium.';

  @override
  String get repoCodeNoReadGrant =>
      'Nie masz dostępu do odczytu tego repozytorium. Administrator obszaru roboczego może go przyznać.';

  @override
  String get repoCodeNoWriteGrant =>
      'Możesz czytać to repozytorium, ale nie możesz go zmieniać. Administrator obszaru roboczego może przyznać dostęp do zapisu.';

  @override
  String get repoCodeNoReviewGrant =>
      'Możesz czytać to repozytorium, ale nie możesz go recenzować. Administrator obszaru roboczego może przyznać dostęp do recenzji.';

  @override
  String get rigWatchOnlyBadge => 'Tylko podgląd';

  @override
  String get rigWatchOnlyHint =>
      'Możesz obserwować tę maszynę. Sterowanie nią, przekierowywanie jej portów, wklejanie do niej i upuszczanie na nią plików wymaga dostępu do zapisu do wszystkich repozytoriów w tej przestrzeni.';

  @override
  String get rigStartNeedsWrite =>
      'Uruchomienie maszyny tutaj wymaga dostępu do zapisu do wszystkich repozytoriów w tej przestrzeni. Administrator obszaru roboczego może go przyznać.';

  @override
  String get rigViewRefused =>
      'Nie możesz wyświetlić tej maszyny. Należy ona do przestrzeni, do której nie masz dostępu do odczytu.';

  @override
  String get rigPortsWatchOnly =>
      'Zmiana tych portów wymaga dostępu do zapisu do wszystkich repozytoriów w tej przestrzeni.';

  @override
  String get rigHolderOnly =>
      'Tylko osoba, dla której otwarto tę maszynę, może nią sterować. Maszyna korzysta z jej własnych logowań.';

  @override
  String get rigHolderOnlyHint =>
      'Możesz obserwować tę maszynę. Korzysta ona z logowań osoby, dla której została otwarta, więc tylko ona może sterować nią, przekierowywać jej porty, wklejać do niej treści i upuszczać na nią pliki.';

  @override
  String get refusalStorageBusy =>
      'Baza danych serwera jest teraz zajęta. Spróbuj ponownie za chwilę.';

  @override
  String get refusalStorageFull =>
      'Na serwerze skończyło się miejsce na dysku, więc nic nie można zapisać. Właściciel serwera musi zwolnić trochę miejsca.';

  @override
  String get refusalStorageDamaged =>
      'Dane tego obszaru roboczego są uszkodzone. Właściciel serwera musi przywrócić je z kopii zapasowej.';

  @override
  String get refusalStorageReadOnly =>
      'Ten obszar roboczy jest tylko do odczytu, dopóki właściciel serwera nie przywróci go z kopii zapasowej, więc zmiany nie mogą być zapisane.';

  @override
  String get refusalStorageNewerSchema =>
      'Te dane zostały zapisane przez nowszą wersję serwera. Zaktualizuj serwer i spróbuj ponownie.';

  @override
  String get refusalStorageForeignFile =>
      'Serwer znalazł plik bazy danych, którego nie zapisał. Właściciel serwera musi sprawdzić folder danych serwera.';

  @override
  String get refusalWorkspaceDeleted => 'Ten obszar roboczy został usunięty.';

  @override
  String get refusalIdempotencyInProgress =>
      'To żądanie jest nadal przetwarzane. Poczekaj, aż się zakończy, a potem sprawdź wynik.';

  @override
  String get refusalImportMissingSource =>
      'Na serwerze nie ma pliku pod tą ścieżką. Nic nie zostało zastąpione.';

  @override
  String get refusalImportDamaged =>
      'Ten plik jest uszkodzony, więc nie można go przywrócić. Nic nie zostało zastąpione.';

  @override
  String get refusalImportChecksumMismatch =>
      'Ten plik nie zgadza się z sumą kontrolną zapisaną w kopii, więc mógł zostać zmieniony lub uszkodzony. Nic nie zostało zastąpione.';

  @override
  String get refusalImportNewerSchema =>
      'Ten plik został zapisany przez nowszą wersję serwera. Zaktualizuj serwer, aby go przywrócić. Nic nie zostało zastąpione.';

  @override
  String get refusalImportForeignFile =>
      'Ten plik nie jest bazą danych obszaru roboczego. Nic nie zostało zastąpione.';

  @override
  String get refusalImportSchemaMismatch =>
      'Nie udało się doprowadzić tego pliku do formatu tego serwera. Nic nie zostało zastąpione.';

  @override
  String get refusalImportRouteConflict =>
      'Ten plik zawiera linki należące do innego obszaru roboczego na tym serwerze, a ich przywrócenie przejęłoby je. Nic nie zostało zastąpione.';

  @override
  String get workspaceReadOnlyBannerTitle =>
      'Ten obszar roboczy jest tylko do odczytu';

  @override
  String get workspaceReadOnlyBannerBody =>
      'Jego dane nie przeszły kontroli integralności, więc zmiany nie mogą być zapisane. Wszystko nadal można odczytać. Właściciel serwera może przywrócić go z kopii zapasowej.';

  @override
  String get workspaceReadOnlyBannerOwnerBody =>
      'Jego dane nie przeszły kontroli integralności, więc zmiany nie mogą być zapisane. Wszystko nadal można odczytać. Przywróć go z kopii zapasowej, aby znów dało się go edytować.';

  @override
  String get workspaceReadOnlyBannerAction => 'Otwórz kopie zapasowe';

  @override
  String get serverNoticesLabel => 'Wymaga uwagi';

  @override
  String get serverNoticeReadOnlyStatus => 'Tylko do odczytu';

  @override
  String serverNoticeSince(String time) {
    return 'Od $time';
  }

  @override
  String get serverNoticeReadOnlyBody =>
      'Jego baza danych nie przeszła kontroli integralności, więc działa tylko do odczytu i odrzuca każdą zmianę. Przywróć ją z kopii zapasowej z listy poniżej; jej ostatnia dobra kopia zostaje zachowana, dopóki tego nie zrobisz.';

  @override
  String get serverNoticeDetails => 'Szczegóły';

  @override
  String get backupSnapshotUnverified => 'Niezweryfikowana';

  @override
  String get backupSnapshotUnverifiedNote =>
      'Tej migawki nie można zweryfikować. Nigdy się nie zakończyła albo powstała przed tym, zanim migawki zaczęły zapisywać sumy kontrolne, więc nie może przywrócić całej instalacji. Pliki obszaru roboczego, które zawiera, nadal można przywrócić pojedynczo.';

  @override
  String get backupSnapshotLastGoodCopy => 'Ostatnia dobra kopia';

  @override
  String get backupSnapshotLastGoodCopyNote =>
      'Zachowana, bo zawiera ostatnią dobrą kopię uszkodzonego obszaru roboczego. Czyszczenie nie rusza jej, dopóki ten obszar roboczy nie zostanie przywrócony.';

  @override
  String get backupDeleteLastGoodCopyDescription =>
      'To jest ostatnia dobra kopia uszkodzonego obszaru roboczego. Jeśli ją usuniesz, nie będzie już niczego, z czego można by przywrócić ten obszar roboczy.';

  @override
  String backupRestoreHeldBack(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count uprawnień wstrzymano do przeglądu. Są wymienione na górze tej strony.',
      many:
          '$count uprawnień wstrzymano do przeglądu. Są wymienione na górze tej strony.',
      few:
          '$count uprawnienia wstrzymano do przeglądu. Są wymienione na górze tej strony.',
      one:
          '1 uprawnienie wstrzymano do przeglądu. Jest wymienione na górze tej strony.',
    );
    return '$_temp0';
  }

  @override
  String get importHoldsLabel => 'Wstrzymane w przywróconych kopiach';

  @override
  String get importHoldsExplainer =>
      'Przywrócona kopia sama z siebie nie może niczego przyznać na tym serwerze. Te uprawnienia były w niej: zaakceptuj jedno, aby przyznać je ponownie, albo odrzuć, aby je usunąć.';

  @override
  String importHoldPolicyAllow(String action) {
    return 'Agenci mogą to robić bez zatwierdzenia: $action';
  }

  @override
  String importHoldPolicyPrompt(String action) {
    return 'Agenci mogą to robić, gdy osoba zatwierdzi: $action';
  }

  @override
  String importHoldCommand(String command) {
    return 'Uruchamianie poleceń zaczynających się od $command';
  }

  @override
  String get importHoldScopeWorkspace => 'Wszędzie w tym obszarze roboczym';

  @override
  String importHoldScopeSpace(String space) {
    return 'W przestrzeni $space';
  }

  @override
  String importHoldScopeAgent(String agent) {
    return 'Dla agenta $agent';
  }

  @override
  String importHoldSandboxExec(String path) {
    return 'Piaskownice mogą uruchamiać $path';
  }

  @override
  String importHoldRepoWrite(String person, String repo) {
    return '$person może zmieniać $repo';
  }

  @override
  String importHoldRepoReview(String person, String repo) {
    return '$person może przeglądać pull requesty w $repo';
  }

  @override
  String importHoldRepoOther(String person, String repo, String level) {
    return '$person ma dostęp $level do $repo';
  }

  @override
  String importHoldMemberRole(String person, String role) {
    return '$person otrzymuje rolę $role';
  }

  @override
  String importHoldInvite(String role) {
    return 'Otwarte zaproszenie do dołączenia z rolą $role';
  }

  @override
  String importHoldInviteWithRepos(int count, String role) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Otwarte zaproszenie do dołączenia z rolą $role i dostępem do przeglądu lub zapisu w $count repozytoriach',
      many:
          'Otwarte zaproszenie do dołączenia z rolą $role i dostępem do przeglądu lub zapisu w $count repozytoriach',
      few:
          'Otwarte zaproszenie do dołączenia z rolą $role i dostępem do przeglądu lub zapisu w $count repozytoriach',
      one:
          'Otwarte zaproszenie do dołączenia z rolą $role i dostępem do przeglądu lub zapisu w 1 repozytorium',
    );
    return '$_temp0';
  }

  @override
  String get importHoldUnknown =>
      'Uprawnienie, którego ta wersja aplikacji nie potrafi opisać';

  @override
  String importHoldRestoredAt(String time) {
    return 'Przywrócono $time';
  }

  @override
  String get importHoldAccept => 'Zaakceptuj';

  @override
  String get importHoldDismiss => 'Odrzuć';

  @override
  String get importHoldAcceptTitle => 'Przyznać to uprawnienie?';

  @override
  String importHoldAcceptBody(String permission) {
    return '$permission\n\nZaakceptowanie przyznaje je na serwerze od razu.';
  }

  @override
  String get importHoldAccepted => 'Uprawnienie przyznane.';

  @override
  String get importHoldNotApplied =>
      'Nic nie przyznano: osoba lub zasób, którego to dotyczyło, nie istnieje już w tym obszarze roboczym.';

  @override
  String get mcpWorkspaceServers => 'Serwery MCP obszaru roboczego';

  @override
  String get mcpWorkspaceServersDescription =>
      'Każdy przebieg agenta w tym obszarze roboczym otrzymuje narzędzia tych serwerów, zarówno w Claude Code, jak i we wbudowanym harnessie. Control Center łączy się z każdym serwerem i przekazuje jego narzędzia dalej.';

  @override
  String get mcpWorkspaceServersAdminsOnly =>
      'Tylko administratorzy obszaru roboczego mogą widzieć i zmieniać serwery MCP tego obszaru.';

  @override
  String get mcpWorkspaceServersUnavailable =>
      'Serwery MCP obszaru roboczego nie są dostępne na połączonym serwerze.';

  @override
  String get mcpWorkspaceServersEmpty => 'Brak serwerów MCP obszaru roboczego';

  @override
  String get mcpWorkspaceServersEmptyDescription =>
      'Dodaj serwer, aby każdy przebieg agenta w tym obszarze roboczym otrzymał jego narzędzia.';

  @override
  String get mcpAddServer => 'Dodaj serwer';

  @override
  String get mcpStatusAwaitingApproval => 'Oczekuje na zatwierdzenie';

  @override
  String get mcpPublicAddressesOnly => 'Tylko publiczne adresy';

  @override
  String get mcpApproveServer => 'Zatwierdź';

  @override
  String get mcpApprovalStdioOwner =>
      'Ten serwer uruchamia polecenie na hoście serwera jako użytkownik serwera. Nie wystartuje, dopóki go nie zatwierdzisz.';

  @override
  String get mcpApprovalStdioMember =>
      'Ten serwer uruchamia polecenie na hoście serwera, więc nie wystartuje, dopóki nie zatwierdzi go właściciel serwera.';

  @override
  String get mcpApprovalRemoteOwner =>
      'Ten serwer może łączyć się tylko z publicznymi adresami. Zatwierdzenie pozwoli mu też na dostęp do prywatnej sieci hosta, np. localhost i sieci lokalnej.';

  @override
  String get mcpApprovalRemoteMember =>
      'Ten serwer może łączyć się tylko z publicznymi adresami, dopóki nie zatwierdzi go właściciel serwera.';

  @override
  String get mcpServersSettingsSubtitle =>
      'Wbudowany serwer MCP oraz serwery MCP, których narzędzia otrzymują przebiegi agentów w tym obszarze roboczym.';

  @override
  String get mcpPersonalServers => 'Twoje serwery MCP';

  @override
  String get mcpPersonalServersDescription =>
      'Tylko ty widzisz te serwery, a ich narzędzia otrzymują wyłącznie przebiegi agentów, które uruchamiasz w tym obszarze roboczym.';

  @override
  String get mcpPersonalServersUnavailable =>
      'Twoje serwery MCP nie są dostępne na połączonym serwerze.';

  @override
  String get mcpPersonalServersEmpty =>
      'Nie masz jeszcze własnych serwerów MCP';

  @override
  String get mcpPersonalServersEmptyDescription =>
      'Dodaj serwer, aby przebiegi, które uruchamiasz w tym obszarze roboczym, otrzymały jego narzędzia.';

  @override
  String get mcpServerEditorPersonalOwner =>
      'Używają go tylko przebiegi, które uruchamiasz w tym obszarze roboczym. Jako właściciel serwera zapisując go, zatwierdzasz go.';

  @override
  String get mcpServerEditorPersonalMember =>
      'Używają go tylko przebiegi, które uruchamiasz w tym obszarze roboczym. Może łączyć się wyłącznie z publicznymi adresami.';

  @override
  String get mcpServerSignInNeeded =>
      'Zaloguj się, aby używać narzędzi tego serwera.';

  @override
  String get mcpServerSignIn => 'Zaloguj się';

  @override
  String mcpServerSignInTitle(String name) {
    return 'Zaloguj się do $name';
  }

  @override
  String mcpServerSignInWrongCode(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Zostało $count prób.',
      many: 'Zostało $count prób.',
      few: 'Zostały $count próby.',
      one: 'Została $count próba.',
    );
    return 'To nie jest kod, który pokazała przeglądarka. $_temp0';
  }

  @override
  String get mcpServerSignInEnded =>
      'Trwało to zbyt długo, zostało odrzucone albo podano zbyt wiele błędnych kodów. Rozpocznij ponownie, aby otrzymać nową stronę logowania.';

  @override
  String get mcpServerSignInStartAgain => 'Rozpocznij ponownie';

  @override
  String mcpServerSignedIn(String name) {
    return 'Zalogowano do $name.';
  }

  @override
  String get mcpRemoveServer => 'Usuń serwer';

  @override
  String mcpRemoveServerTitle(String name) {
    return 'Usunąć $name?';
  }

  @override
  String get mcpRemoveServerBody =>
      'Przebiegi agentów stracą narzędzia tego serwera, a jego zapisane wartości sekretne zostaną usunięte.';

  @override
  String mcpServerEnabledToggle(String name) {
    return 'Włącz lub wyłącz $name';
  }

  @override
  String get mcpServerEditorAddTitle => 'Dodaj serwer MCP';

  @override
  String mcpServerEditorEditTitle(String name) {
    return 'Edytuj $name';
  }

  @override
  String get mcpServerNameHelper =>
      'Litery, cyfry, myślniki i podkreślenia. Agenci zobaczą pod tą nazwą jego narzędzia.';

  @override
  String get mcpServerNameInvalid =>
      'Użyj do 24 liter, cyfr, myślników lub podkreśleń, zaczynając od litery lub cyfry.';

  @override
  String get mcpServerNameTaken => 'Inny serwer tutaj ma już tę nazwę.';

  @override
  String get mcpServerTransportLabel => 'Sposób połączenia';

  @override
  String get mcpServerTransportStdio => 'Polecenie';

  @override
  String get mcpServerTransportHttp => 'HTTP';

  @override
  String get mcpServerTransportSse => 'SSE';

  @override
  String get mcpServerCommandLabel => 'Polecenie';

  @override
  String get mcpServerCommandRequired => 'Wpisz polecenie do uruchomienia.';

  @override
  String get mcpServerArgsLabel => 'Argumenty';

  @override
  String get mcpServerArgsHelper => 'Jeden argument w wierszu.';

  @override
  String get mcpServerUrlLabel => 'URL';

  @override
  String get mcpServerUrlInvalid =>
      'Wpisz adres URL http lub https bez nazwy użytkownika, hasła i #fragmentu.';

  @override
  String get mcpServerEnvLabel => 'Zmienne środowiskowe';

  @override
  String get mcpServerHeadersLabel => 'Nagłówki';

  @override
  String get mcpServerOauthClientTitle => 'Klient OAuth';

  @override
  String get mcpServerOauthClientDescription =>
      'Tylko dla serwera, który loguje wyłącznie klienta zarejestrowanego u niego wcześniej. Zostaw puste, a Control Center zarejestruje się sam.';

  @override
  String get mcpServerOauthClientSecretStored =>
      'Sekret jest zapisany. Wpisz nowy, aby go zastąpić.';

  @override
  String get mcpServerOauthClientInvalid =>
      'Wpisz identyfikator klienta bez spacji. Sekret klienta wymaga identyfikatora klienta.';

  @override
  String get mcpServerRegistrationRefused =>
      'Ten serwer loguje wyłącznie klientów zarejestrowanych u niego wcześniej. Edytuj serwer i wpisz identyfikator klienta OAuth.';

  @override
  String get mcpServerSecretsDescription =>
      'Wartości są zapisywane jako sekrety i nigdy nie są pokazywane ponownie.';

  @override
  String get mcpServerHeadersExample =>
      'Na przykład nagłówek Authorization z tokenem bearer.';

  @override
  String get mcpServerEnvAdd => 'Dodaj zmienną';

  @override
  String get mcpServerHeaderAdd => 'Dodaj nagłówek';

  @override
  String get mcpServerSecretValueHint => 'Wartość';

  @override
  String get mcpServerSecretNewValueHint => 'Nowa wartość';

  @override
  String get mcpServerSecretReplace => 'Zastąp wartość';

  @override
  String get mcpServerSecretUndo => 'Cofnij';

  @override
  String get mcpServerSecretRemovedOnSave => 'Usunięte przy zapisie';

  @override
  String mcpServerEnvNameInvalid(String name) {
    return '$name to nieprawidłowa nazwa zmiennej. Użyj liter, cyfr i podkreśleń, nie zaczynając od cyfry.';
  }

  @override
  String mcpServerHeaderNameInvalid(String name) {
    return 'Nie można ustawić $name. Użyj poprawnej nazwy nagłówka, którym połączenie nie zarządza samo.';
  }

  @override
  String get mcpServerTransportDropsValues =>
      'Zmiana transportu usuwa zapisane wartości.';

  @override
  String get mcpServerEnabledDescription =>
      'Gdy wyłączone, serwer nie jest uruchamiany, a agenci nie widzą jego narzędzi.';

  @override
  String get mcpServerEditorStdioMember =>
      'Działa na hoście serwera, więc nie wystartuje, dopóki nie zatwierdzi go właściciel serwera. Zmiana sposobu uruchamiania wymaga ponownego zatwierdzenia.';

  @override
  String get mcpServerEditorRemoteMember =>
      'Łączy się tylko z publicznymi adresami, dopóki nie zatwierdzi go właściciel serwera. Zmiana sposobu połączenia wymaga ponownego zatwierdzenia.';

  @override
  String get mcpServerEditorStdioOwner =>
      'Działa na hoście serwera jako użytkownik serwera. Zapis go zatwierdza.';

  @override
  String get mcpServerEditorRemoteOwner =>
      'Zapis zatwierdza też dostęp do prywatnej sieci hosta.';

  @override
  String get mcpServerRefusedInvalid =>
      'Control Center nie mógł zapisać tego serwera. Sprawdź jego ustawienia i spróbuj ponownie.';

  @override
  String get mcpServerNotFound =>
      'Ten serwer już nie istnieje. Ktoś mógł go usunąć.';

  @override
  String get scriptToolCalls => 'Wywołania narzędzi';

  @override
  String scriptCallCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count wywołania',
      many: '$count wywołań',
      few: '$count wywołania',
      one: '1 wywołanie',
    );
    return '$_temp0';
  }

  @override
  String scriptCallsRunning(int count) {
    return '$count w toku';
  }

  @override
  String scriptCallsOk(int count) {
    return '$count OK';
  }

  @override
  String scriptCallsFailed(int count) {
    return '$count nieudane';
  }

  @override
  String scriptCallsDenied(int count) {
    return '$count odrzucone';
  }

  @override
  String scriptCallsCancelled(int count) {
    return '$count anulowane';
  }

  @override
  String scriptCallsQueued(int count) {
    return '$count w kolejce';
  }

  @override
  String scriptCallsSkipped(int count) {
    return '$count pominiętych';
  }

  @override
  String get scriptStepQueued => 'W kolejce';

  @override
  String get scriptStepSkipped => 'Pominięte';

  @override
  String get scriptGroupLoop => 'Pętla';

  @override
  String get scriptGroupEach => 'Dla każdego';

  @override
  String get scriptGroupParallel => 'Równolegle';

  @override
  String get scriptGroupFunction => 'Funkcja';

  @override
  String scriptCallsHidden(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Pokaż $count wywołania więcej',
      many: 'Pokaż $count wywołań więcej',
      few: 'Pokaż $count wywołania więcej',
      one: 'Pokaż 1 wywołanie więcej',
    );
    return '$_temp0';
  }

  @override
  String get scriptCallsUnplaced => 'Wywołania nieprzypisane do skryptu';

  @override
  String get scriptToolComputed => 'Narzędzie';

  @override
  String scriptStepSemantics(String subject, String state) {
    return '$subject, $state';
  }

  @override
  String get scriptSourceLabel => 'Skrypt';

  @override
  String scriptSourceLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count wiersza',
      many: '$count wierszy',
      few: '$count wiersze',
      one: '1 wiersz',
    );
    return '$_temp0';
  }

  @override
  String get scriptStateRunning => 'Działa';

  @override
  String get scriptStateCompleted => 'Ukończono';

  @override
  String get scriptStateFailed => 'Niepowodzenie';

  @override
  String get scriptStateTimedOut => 'Upłynął limit czasu';

  @override
  String get scriptStateCancelled => 'Anulowano';

  @override
  String get scriptStateMemoryExceeded => 'Brak pamięci';

  @override
  String get scriptStateOutputExceeded => 'Za dużo danych wyjściowych';

  @override
  String get scriptStateSandboxError => 'Błąd sandboxa';

  @override
  String get scriptStateRefused => 'Odrzucono';

  @override
  String get transcriptToolDenied => 'Odmówiono';

  @override
  String get transcriptStatusRunningScript => 'Uruchamianie skryptu…';

  @override
  String get scriptOriginLine => 'Z skryptu, który uruchomił agent';

  @override
  String get scriptOriginShow => 'Pokaż skrypt';

  @override
  String get codeModeTitle => 'Tryb kodu';

  @override
  String get codeModeSubtitle =>
      'Agenci mogą napisać krótki skrypt, który wywołuje ich narzędzia, zamiast wywoływać je jedno po drugim.';

  @override
  String get codeModeUnavailable => 'Niedostępne';

  @override
  String codeModeUnavailableNote(String reason) {
    return 'Ten serwer nie może uruchamiać skryptów, więc agenci tutaj wywołują narzędzia jedno po drugim. Serwer podaje: $reason';
  }

  @override
  String get codeModeNoReason => 'nie podano przyczyny.';

  @override
  String get codeModeViewExecutions => 'Zobacz wykonania kodu';

  @override
  String get codeModeLimitsLabel => 'Limity';

  @override
  String get codeModeLimitsSubtitle =>
      'Jak długo i jak daleko może sięgać jeden skrypt. Ustawienia domyślne pasują do większości obszarów roboczych.';

  @override
  String get codeModeLimitsDisclosure => 'Dostosuj limity';

  @override
  String get codeModeLimitsAtDefaults => 'Domyślne';

  @override
  String codeModeLimitsChangedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count zmienione',
      many: '$count zmienionych',
      few: '$count zmienione',
      one: '1 zmieniony',
    );
    return '$_temp0';
  }

  @override
  String get codeModeLimitsUseDefaults => 'Przywróć domyślne';

  @override
  String get codeModeLimitWallClock => 'Czas na skrypt';

  @override
  String get codeModeLimitWallClockHelp =>
      'Czas oczekiwania na człowieka się nie wlicza.';

  @override
  String get codeModeLimitCpu => 'Czas procesora';

  @override
  String get codeModeLimitCpuHelp =>
      'Czas, który sam skrypt spędza na obliczeniach.';

  @override
  String get codeModeLimitHeap => 'Pamięć';

  @override
  String get codeModeLimitHeapHelp =>
      'Pamięć, której skrypt może używać podczas działania.';

  @override
  String get codeModeLimitNestedCalls => 'Wywołania narzędzi na skrypt';

  @override
  String get codeModeLimitNestedCallsHelp =>
      'Wywołania ponad ten limit są odrzucane, a skrypt dostaje informację dlaczego.';

  @override
  String get codeModeLimitInFlight => 'Wywołania jednocześnie';

  @override
  String get codeModeLimitInFlightHelp =>
      'Ile wywołań narzędzi skrypt może mieć uruchomionych naraz.';

  @override
  String get codeModeLimitOutputTokens => 'Wyjście, które czyta agent';

  @override
  String get codeModeLimitOutputTokensHelp =>
      'Dłuższe wyjście zostanie skrócone; agent może przeczytać resztę na żądanie.';

  @override
  String codeModeLimitRange(String defaultValue, String min, String max) {
    return 'Domyślnie $defaultValue. Od $min do $max.';
  }

  @override
  String codeModeLimitOutOfRange(String min, String max) {
    return 'Wpisz liczbę całkowitą od $min do $max.';
  }

  @override
  String get codeModeSuffixSeconds => 's';

  @override
  String get codeModeSuffixMebibytes => 'MiB';

  @override
  String get codeModeSuffixCalls => 'wywołań';

  @override
  String get codeModeSuffixTokens => 'tokenów';

  @override
  String codeModeServerCap(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Ten serwer uruchamia najwyżej $count skryptu naraz, we wszystkich obszarach roboczych.',
      many:
          'Ten serwer uruchamia najwyżej $count skryptów naraz, we wszystkich obszarach roboczych.',
      few:
          'Ten serwer uruchamia najwyżej $count skrypty naraz, we wszystkich obszarach roboczych.',
      one:
          'Ten serwer uruchamia najwyżej 1 skrypt naraz, we wszystkich obszarach roboczych.',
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
      'Serwer nie zna jednego z tych limitów.';

  @override
  String get codeModeRefusedLimitOutOfRange =>
      'Jeden z tych limitów jest poza zakresem dozwolonym przez serwer.';

  @override
  String get codeModeRefusedUnknownSetting =>
      'Serwer nie rozpoznał tego ustawienia.';

  @override
  String get runsPageTitle => 'Uruchomienia';

  @override
  String get runsPageSubtitle =>
      'Każde uruchomienie agenta w tym obszarze roboczym, od najnowszego: na czym działało, jak się zakończyło i jego logi.';

  @override
  String get runsFilterSpace => 'Przestrzeń';

  @override
  String get runsFilterConversation => 'Rozmowa';

  @override
  String get runsFilterRole => 'Rola';

  @override
  String runsFilterChildrenOf(String title) {
    return 'Rozmowy podrzędne: $title';
  }

  @override
  String get runsFilterModel => 'Model';

  @override
  String get runsFilterStatus => 'Status';

  @override
  String get runsFilterEndReason => 'Jak się zakończyło';

  @override
  String get runsFilterAll => 'Wszystkie';

  @override
  String get runsFilterClear => 'Wyczyść filtry';

  @override
  String get runsEmpty => 'Żadne uruchomienie nie pasuje';

  @override
  String get runsEmptyDescription =>
      'Uruchomienia pojawią się tutaj, gdy agent zacznie pracę.';

  @override
  String get runsLoadOlder => 'Wczytaj starsze uruchomienia';

  @override
  String get runsAllLoaded => 'Brak starszych uruchomień';

  @override
  String runsLoadOlderFailed(String reason) {
    return 'Nie udało się wczytać starszych uruchomień: $reason';
  }

  @override
  String runsRowLabel(String conversation, String status, String started) {
    return 'Uruchomienie w $conversation, $status, rozpoczęte $started';
  }

  @override
  String get runsDurationRunning => 'Trwa';

  @override
  String get runEndCompleted => 'Zakończone';

  @override
  String get runEndError => 'Nie powiodło się';

  @override
  String get runEndStoppedByUser => 'Zatrzymane przez osobę';

  @override
  String get runEndBudget => 'Osiągnięto budżet';

  @override
  String get runEndSilence => 'Zamilkło';

  @override
  String get runEndUsageLimit => 'Limit użycia';

  @override
  String get runEndServerStopped => 'Serwer zatrzymany';

  @override
  String get runEndArchived => 'Zatrzymano: jej rozmowa została zarchiwizowana';

  @override
  String get runDetailBack => 'Wszystkie uruchomienia';

  @override
  String get runDetailNotFound => 'To uruchomienie jest niedostępne';

  @override
  String get runDetailStarted => 'Rozpoczęto';

  @override
  String get runDetailEnded => 'Zakończono';

  @override
  String get runDetailDuration => 'Czas trwania';

  @override
  String get runDetailModel => 'Model';

  @override
  String get runDetailEndReason => 'Jak się zakończyło';

  @override
  String get runDetailConversation => 'Rozmowa';

  @override
  String get runDetailOpenConversation => 'Otwórz rozmowę';

  @override
  String get runDetailError => 'Błąd';

  @override
  String get runDetailSummary => 'Podsumowanie';

  @override
  String get runDetailParent => 'Uruchomione przez';

  @override
  String get runDetailChildren => 'Uruchomienia, które uruchomiło';

  @override
  String get runDetailTranscript => 'Transkrypcja';

  @override
  String get runDetailRawLog => 'Surowy log';

  @override
  String get runDetailLogPath => 'Plik logu';

  @override
  String get runDetailCopyLogPath => 'Kopiuj ścieżkę logu';

  @override
  String get runDetailNoLog => 'To uruchomienie nie zapisało logu';

  @override
  String get runDetailLogTrimmed =>
      'Starsze wiersze zostały przycięte przez serwer';

  @override
  String get runDetailLogFailed => 'Nie udało się odczytać logu';

  @override
  String get runDetailRecord => 'Uruchomienie';

  @override
  String get agentsPanelViewLogs => 'Pokaż logi';

  @override
  String get observabilityRunsButton => 'Uruchomienia';

  @override
  String get paletteRuns => 'Uruchomienia agentów';

  @override
  String get codeExecutionsTitle => 'Wykonania kodu';

  @override
  String get codeExecutionsSubtitle =>
      'Skrypty uruchomione przez agentów w tym obszarze roboczym, wraz z każdym wywołaniem narzędzia.';

  @override
  String get codeExecutionsEmpty =>
      'Żaden skrypt nie został tutaj jeszcze uruchomiony.';

  @override
  String get codeExecutionsEmptyFiltered =>
      'Żaden skrypt nie pasuje do tych filtrów.';

  @override
  String get codeExecutionsStatusFilter => 'Wynik';

  @override
  String get codeExecutionsAllOutcomes => 'Wszystkie wyniki';

  @override
  String codeExecutionsOutcomeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count wyniku',
      many: '$count wyników',
      few: '$count wyniki',
      one: '1 wynik',
    );
    return '$_temp0';
  }

  @override
  String get codeExecutionsScopeRun => 'Skrypty z jednego uruchomienia';

  @override
  String get codeExecutionsScopeConversation => 'Skrypty z jednej rozmowy';

  @override
  String get codeExecutionsShowAll => 'Pokaż wszystkie';

  @override
  String get codeExecutionUntitled => 'Skrypt bez nazwy';

  @override
  String get codeExecutionRecord => 'Zapis';

  @override
  String get codeExecutionBackToList => 'Wróć do wykonań kodu';

  @override
  String get codeExecutionNotFound =>
      'Tego wykonania kodu nie ma w tym obszarze roboczym. Mogło zostać usunięte wraz ze swoim uruchomieniem.';

  @override
  String get codeExecutionRefusedSpace =>
      'Ten skrypt działał w przestrzeni, której nie możesz otworzyć, więc jego zapis pozostaje ukryty.';

  @override
  String get codeExecutionOpenRecord => 'Otwórz zapis';

  @override
  String get codeExecutionFactStarted => 'Rozpoczęto';

  @override
  String get codeExecutionFactDuration => 'Czas trwania';

  @override
  String get codeExecutionFactCalls => 'Wywołania narzędzi';

  @override
  String get codeExecutionFactSurface => 'Uruchomiono przez';

  @override
  String get codeExecutionSurfaceHarness => 'Wbudowany agent';

  @override
  String get codeExecutionSurfaceMcp => 'Zewnętrzny agent';

  @override
  String get codeExecutionFactCpu => 'Czas procesora';

  @override
  String get codeExecutionFactMemory => 'Szczytowa pamięć';

  @override
  String get codeExecutionOpenConversation => 'Otwórz rozmowę';

  @override
  String get codeExecutionRunScripts => 'Skrypty w tym uruchomieniu';

  @override
  String get codeExecutionScript => 'Skrypt';

  @override
  String get codeExecutionConsole => 'Konsola';

  @override
  String get codeExecutionOutputTruncated =>
      'Wynik został skrócony, aby zmieścić się w zapisanej postaci.';

  @override
  String get codeExecutionNoPayload =>
      'Skrypt i jego wynik nie są już przechowywane.';

  @override
  String codeExecutionCallsHeading(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count wywołania narzędzi',
      many: '$count wywołań narzędzi',
      few: '$count wywołania narzędzi',
      one: '1 wywołanie narzędzia',
      zero: 'Wywołania narzędzi',
    );
    return '$_temp0';
  }

  @override
  String get codeExecutionNoCalls => 'Skrypt nie wywołał żadnych narzędzi.';

  @override
  String get codeExecutionCallCompleted => 'Ukończono';

  @override
  String get codeExecutionCallFailed => 'Niepowodzenie';

  @override
  String get codeExecutionCallDenied => 'Odmówiono';

  @override
  String get codeExecutionCallCancelled => 'Anulowano';

  @override
  String get codeExecutionCallTimedOut => 'Upłynął limit czasu';

  @override
  String get codeExecutionCallUnknownTool => 'Nieznane narzędzie';

  @override
  String get codeExecutionCallInvalidArgs => 'Nieprawidłowe argumenty';

  @override
  String get codeExecutionGateAllowed => 'Zezwolono';

  @override
  String get codeExecutionGateApproved => 'Zatwierdzone przez człowieka';

  @override
  String get codeExecutionGateDenied => 'Odmówiono';

  @override
  String get codeExecutionGateNotReached => 'Nie sprawdzono';

  @override
  String codeExecutionCallWaited(String duration) {
    return 'Czekało $duration na człowieka';
  }

  @override
  String get codeExecutionCallArguments => 'Argumenty';

  @override
  String get codeExecutionCallResult => 'Wynik';

  @override
  String codeExecutionCallResultSize(String size) {
    return 'Zwrócono $size';
  }

  @override
  String codeExecutionBytes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bajta',
      many: '$count bajtów',
      few: '$count bajty',
      one: '1 bajt',
    );
    return '$_temp0';
  }

  @override
  String get codeExecutionEndedScriptError =>
      'Skrypt zgłosił błąd i nic go nie przechwyciło.';

  @override
  String codeExecutionEndedScriptErrorNamed(String name) {
    return 'Skrypt zgłosił $name i nic tego nie przechwyciło.';
  }

  @override
  String get codeExecutionEndedStalled =>
      'Skrypt czekał na coś, co nigdy się nie zakończy.';

  @override
  String get codeExecutionEndedCpu => 'Skrypt wyczerpał swój czas procesora.';

  @override
  String get codeExecutionEndedHeap => 'Skrypt osiągnął limit pamięci.';

  @override
  String get codeExecutionEndedOutput =>
      'Skrypt wygenerował więcej danych wyjściowych, niż wolno.';

  @override
  String get codeExecutionEndedDeadline => 'Skryptowi skończył się czas.';

  @override
  String get codeExecutionEndedCancelled =>
      'Skrypt został anulowany, zanim się zakończył.';

  @override
  String get codeExecutionEndedShutdown =>
      'Serwer wyłączył się podczas działania skryptu.';

  @override
  String get codeExecutionEndedServerStopped =>
      'Serwer zatrzymał się podczas działania skryptu. Zapis został zamknięty po ponownym uruchomieniu serwera.';

  @override
  String get codeExecutionEndedInternal =>
      'Program uruchamiający skrypty zawiódł z własnej winy.';

  @override
  String get codeExecutionEndedStart =>
      'Programu uruchamiającego skrypty nie udało się uruchomić.';

  @override
  String get codeExecutionEndedLockdown =>
      'Programu uruchamiającego skrypty nie udało się zablokować, więc skrypt nie został uruchomiony.';

  @override
  String get codeExecutionEndedExited =>
      'Program uruchamiający skrypty zakończył działanie, zanim skrypt się zakończył.';

  @override
  String get codeExecutionEndedRunnerBrokeRules =>
      'Program uruchamiający skrypty złamał zasady, na których działa, i został zatrzymany.';

  @override
  String get codeExecutionEndedUnresponsive =>
      'Program uruchamiający skrypty przestał odpowiadać i został zatrzymany.';

  @override
  String get codeExecutionEndedHostError =>
      'Serwer zawiódł podczas uruchamiania skryptu.';

  @override
  String get codeExecutionRunningNote =>
      'Wciąż działa. Wywołania narzędzi pojawiają się tutaj po zakończeniu, a wynik po zakończeniu skryptu.';

  @override
  String codeModeServerWorkspaceShare(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Skrypty jednego obszaru roboczego mogą użyć najwyżej $count z nich.',
      many:
          'Skrypty jednego obszaru roboczego mogą użyć najwyżej $count z nich.',
      few:
          'Skrypty jednego obszaru roboczego mogą użyć najwyżej $count z nich.',
      one: 'Skrypty jednego obszaru roboczego mogą użyć najwyżej 1 z nich.',
    );
    return '$_temp0';
  }

  @override
  String get wakeOriginGoal => 'Cel';

  @override
  String get wakeOriginGoalCheck => 'Sprawdzenie celu';

  @override
  String get wakeOriginGoalReview => 'Recenzja celu';

  @override
  String get wakeOriginSchedule => 'Harmonogram';

  @override
  String get wakeOriginWatch => 'Obserwacja';

  @override
  String wakeOriginReplyFrom(String source, String agent) {
    String _temp0 = intl.Intl.selectLogic(source, {
      'parent': 'Odpowiedź z rozmowy nadrzędnej',
      'other': 'Odpowiedź od $agent',
    });
    return '$_temp0';
  }

  @override
  String get wakeOriginReply => 'Odpowiedź';

  @override
  String wakeOriginMessageFrom(String source, String agent) {
    String _temp0 = intl.Intl.selectLogic(source, {
      'parent': 'Wiadomość z rozmowy nadrzędnej',
      'other': 'Wiadomość od $agent',
    });
    return '$_temp0';
  }

  @override
  String get wakeOriginMessage => 'Wiadomość';

  @override
  String wakeOriginWorkFinishedBy(String source, String agent) {
    String _temp0 = intl.Intl.selectLogic(source, {
      'parent': 'Zakończona praca z rozmowy nadrzędnej',
      'other': 'Zakończona praca od $agent',
    });
    return '$_temp0';
  }

  @override
  String get wakeOriginWorkFinished => 'Zakończona praca';

  @override
  String get wakeOriginLimitReset => 'Reset limitu';

  @override
  String get wakeOriginRecovery => 'Odzyskanie';

  @override
  String get wakeOriginAssignment => 'Przydział';

  @override
  String get wakeOriginPipelineStep => 'Krok potoku';

  @override
  String get wakeOriginImprovementReview => 'Recenzja usprawnień';

  @override
  String get wakeKindStopped => 'Wstrzymane, bo osoba zatrzymała uruchomienie.';

  @override
  String get wakeKindAttempts => 'Dostarczenie nie udało się trzy razy.';

  @override
  String get wakeKindAgentDeleted => 'Rozmowa już nie istnieje.';

  @override
  String get wakeKindAgentNotDispatchable =>
      'Rozmowa podrzędna została zamknięta.';

  @override
  String get wakeKindConversationArchived => 'Rozmowa jest zarchiwizowana.';

  @override
  String get wakeKindPersonRemoved =>
      'Osoba, w imieniu której działa, opuściła obszar roboczy.';

  @override
  String get wakeKindBudgetBlocked => 'Budżet blokuje uruchomienie.';

  @override
  String get wakeKindTakeOver => 'Osoba przejęła drzewo robocze.';

  @override
  String get wakeKindRateCapConversation =>
      'Ta rozmowa rozpoczęła 30 uruchomień z wybudzeń w ciągu ostatniej godziny.';

  @override
  String get wakeKindRateCapWorkspace =>
      'Ten obszar roboczy rozpoczął 300 uruchomień z wybudzeń w ciągu ostatniej godziny.';

  @override
  String get wakeKindLiveRunNoInput =>
      'Bieżące uruchomienie agenta tutaj nie przyjmuje danych wejściowych.';

  @override
  String get wakeKindLiveRunOtherOptions =>
      'Bieżące uruchomienie agenta tutaj działa inaczej, więc to uruchomi własne po nim.';

  @override
  String get wakeKindLiveRunOtherPerson =>
      'Bieżące uruchomienie agenta tutaj działa w imieniu kogoś innego, więc to uruchomi własne po nim.';

  @override
  String get wakeKindDispatchRefused => 'Uruchomienie nie mogło się rozpocząć.';

  @override
  String get wakeKindSandboxUnavailable =>
      'Brak dostępnego sandboxa dla uruchomienia tylko do odczytu.';

  @override
  String get wakeKindReadOnlyUnavailable =>
      'Backend tego agenta nie może utrzymać uruchomienia tylko do odczytu.';

  @override
  String get wakeKindServerStopped =>
      'Ponowne uruchomienie serwera zatrzymało uruchomienie.';

  @override
  String get wakeKindServerRestarted =>
      'Serwer uruchomił się ponownie podczas uruchomienia osoby.';

  @override
  String get wakeKindGuardFailed =>
      'Sprawdzenie przed dostarczeniem nie powiodło się.';

  @override
  String get wakeKindLimit => 'Czeka, aż zresetuje się limit użycia dostawcy.';

  @override
  String get wakeKindLimitRunLive =>
      'Czeka na zakończenie uruchomienia przy limicie użycia.';

  @override
  String get wakeKindWakeMissed => 'Pominięte, gdy serwer był wyłączony.';

  @override
  String get wakeKindPipelineRunEnded =>
      'Jego uruchomienie potoku się zakończyło.';

  @override
  String get wakeKindGoalEnded => 'Jego cel się zakończył.';

  @override
  String get wakeKindGoalBudgetExhausted => 'Jego cel wykorzystał budżet.';

  @override
  String get wakeKindGoalReviewStale =>
      'Cel zmienił się od czasu zgłoszenia tej recenzji.';

  @override
  String get wakeKindGoalPaused => 'Jego cel jest wstrzymany.';

  @override
  String get wakeKindGoalHeld => 'Jego cel jest na wstrzymaniu.';

  @override
  String get wakeKindGoalStopped => 'Jego cel został zatrzymany.';

  @override
  String get wakeKindAskSettled =>
      'Pytanie, na które odpowiada, zostało już rozstrzygnięte.';

  @override
  String get wakeKindRuleEnded => 'Jego harmonogram się zakończył.';

  @override
  String get wakeKindUnknown => 'Z przyczyny, której ta wersja nie zna:';

  @override
  String wakeStripHeader(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count wybudzeń czeka',
      many: '$count wybudzeń czeka',
      few: '$count wybudzenia czekają',
      one: '1 wybudzenie czeka',
    );
    return '$_temp0';
  }

  @override
  String wakeStripDue(String time) {
    return 'Termin: $time';
  }

  @override
  String get wakeStripDueNow => 'Do wykonania teraz';

  @override
  String get wakeStripHeld => 'Wstrzymane';

  @override
  String wakeStripExpires(String time) {
    return 'Wygasa $time';
  }

  @override
  String wakeStripAttempt(int attempt) {
    return 'Próba $attempt';
  }

  @override
  String get wakeStripCancel => 'Anuluj wybudzenie';

  @override
  String get wakeStripDeliverNow => 'Dostarcz teraz';

  @override
  String get wakeStripResume => 'Wznów';

  @override
  String get wakeStripDismiss => 'Odrzuć';

  @override
  String get wakeStripResumeAll => 'Wznów wszystkie';

  @override
  String get wakeStripResumeOnlyTheirs =>
      'Wznowić je może tylko osoba, której to uruchomienie jest.';

  @override
  String get wakeReceiptStarted => 'Rozpoczęto uruchomienie.';

  @override
  String get wakeReceiptPushed => 'Przekazano do bieżącego uruchomienia.';

  @override
  String wakeReceiptWaiting(String reason) {
    return 'Nadal czeka. $reason';
  }

  @override
  String wakeReceiptSkipped(String reason) {
    return 'Nie dostarczono. $reason';
  }

  @override
  String get wakeReceiptDuplicate => 'Już dostarczono.';

  @override
  String wakeReleased(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Wznowiono $count wybudzeń.',
      many: 'Wznowiono $count wybudzeń.',
      few: 'Wznowiono $count wybudzenia.',
      one: 'Wznowiono 1 wybudzenie.',
      zero: 'Nic nie wznowiono.',
    );
    return '$_temp0';
  }

  @override
  String get wakeRefusalNotYours =>
      'To wybudzenie działa w imieniu innej osoby. Tylko ona może je dostarczyć lub wznowić.';

  @override
  String get wakeRefusalSettled => 'To wybudzenie już się rozstrzygnęło.';

  @override
  String heldSteeringHeader(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count wstrzymanych wiadomości',
      many: '$count wstrzymanych wiadomości',
      few: '$count wstrzymane wiadomości',
      one: '1 wstrzymana wiadomość',
    );
    return '$_temp0';
  }

  @override
  String get heldSteeringResume => 'Wyślij wstrzymane wiadomości';

  @override
  String get heldSteeringDelete => 'Usuń wstrzymaną wiadomość';

  @override
  String heldSteeringReleased(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Wysłano $count wstrzymanych wiadomości.',
      many: 'Wysłano $count wstrzymanych wiadomości.',
      few: 'Wysłano $count wstrzymane wiadomości.',
      one: 'Wysłano 1 wstrzymaną wiadomość.',
      zero: 'Nic nie wstrzymano.',
    );
    return '$_temp0';
  }

  @override
  String workFeedWoke(int count, String who, String agent) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.selectLogic(who, {
      'checker': 'Wybudzono kontrolera dla $countString oczekujących pozycji',
      'unnamed':
          'Wybudzono agenta tej rozmowy dla $countString oczekujących pozycji',
      'other': 'Wybudzono $agent dla $countString oczekujących pozycji',
    });
    String _temp1 = intl.Intl.selectLogic(who, {
      'checker': 'Wybudzono kontrolera dla $countString oczekujących pozycji',
      'unnamed':
          'Wybudzono agenta tej rozmowy dla $countString oczekujących pozycji',
      'other': 'Wybudzono $agent dla $countString oczekujących pozycji',
    });
    String _temp2 = intl.Intl.selectLogic(who, {
      'checker': 'Wybudzono kontrolera dla $countString oczekujących pozycji',
      'unnamed':
          'Wybudzono agenta tej rozmowy dla $countString oczekujących pozycji',
      'other': 'Wybudzono $agent dla $countString oczekujących pozycji',
    });
    String _temp3 = intl.Intl.selectLogic(who, {
      'checker': 'Wybudzono kontrolera',
      'unnamed': 'Wybudzono agenta tej rozmowy',
      'other': 'Wybudzono $agent',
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
      'checker': 'Wybudzenie dla kontrolera nie zostało dostarczone.',
      'unnamed': 'Wybudzenie dla agenta tej rozmowy nie zostało dostarczone.',
      'other': 'Wybudzenie dla $agent nie zostało dostarczone.',
    });
    return '$_temp0';
  }

  @override
  String workFeedWakeMissed(String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'checker':
          'Wybudzenie dla kontrolera zostało pominięte, gdy serwer był wyłączony.',
      'unnamed':
          'Wybudzenie dla agenta tej rozmowy zostało pominięte, gdy serwer był wyłączony.',
      'other':
          'Wybudzenie dla $agent zostało pominięte, gdy serwer był wyłączony.',
    });
    return '$_temp0';
  }

  @override
  String workFeedScheduleCreated(String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'unnamed': 'Ustawiono harmonogram dla agenta tej rozmowy.',
      'other': 'Ustawiono harmonogram dla $agent.',
    });
    return '$_temp0';
  }

  @override
  String workFeedScheduleEnded(String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'unnamed': 'Harmonogram dla agenta tej rozmowy się zakończył.',
      'other': 'Harmonogram dla $agent się zakończył.',
    });
    return '$_temp0';
  }

  @override
  String get workFeedOpenSchedule => 'Otwórz harmonogram';

  @override
  String workFeedNoteFromAgent(String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'unnamed':
          'Agent tej rozmowy zostawił sobie tę notatkę, własnymi słowami:',
      'other': '$agent zostawił sobie tę notatkę, własnymi słowami:',
    });
    return '$_temp0';
  }

  @override
  String get workFeedNoteFromPerson => 'Przypomnienie ustawione przez osobę:';

  @override
  String workFeedLimitParkHeld(String provider, String time) {
    return 'Wstrzymano przy limicie użycia u $provider. Limit się resetuje o $time.';
  }

  @override
  String workFeedLimitParkPending(String provider, String time) {
    return 'Wstrzymano przy limicie użycia u $provider. Wznowi się o $time.';
  }

  @override
  String workFeedLimitParkResumed(String provider) {
    return 'Wznowiono po limicie użycia u $provider.';
  }

  @override
  String workFeedLimitParkGone(String provider) {
    return 'Już nie czeka na limit użycia u $provider.';
  }

  @override
  String get workFeedLimitParkResume => 'Wznów';

  @override
  String get workFeedLimitParkCancel => 'Anuluj';

  @override
  String workFeedStillInFlight(String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'unnamed': 'Stan przekazany agentowi tej rozmowy po kompaktowaniu',
      'other': 'Stan przekazany agentowi $agent po kompaktowaniu',
    });
    return '$_temp0';
  }

  @override
  String get workFeedShowDetails => 'Pokaż szczegóły';

  @override
  String get workFeedHideDetails => 'Ukryj szczegóły';

  @override
  String get workFeedCommandRefused => 'Polecenie zostało odrzucone.';

  @override
  String get wakeRuleEndFired => 'Wykonał swój jeden raz.';

  @override
  String get wakeRuleEndExpired => 'Osiągnął datę końcową.';

  @override
  String get wakeRuleEndRunCap => 'Wykorzystał swoje uruchomienia.';

  @override
  String get wakeRuleEndCostCap => 'Osiągnął limit kosztów.';

  @override
  String get wakeRuleEndGoalEnded => 'Jego cel się zakończył.';

  @override
  String get wakeRuleEndCancelled => 'Został anulowany.';

  @override
  String get wakeRuleEndMemberRemoved =>
      'Osoba, do której należy, opuściła obszar roboczy.';

  @override
  String get wakeRuleEndInvalidRow =>
      'Zapisanych ustawień nie dało się odczytać.';

  @override
  String get wakeRuleRefusalIntervalTooShort =>
      'Interwał jest zbyt krótki. Wybierz dłuższy.';

  @override
  String get wakeRuleRefusalTooSoon =>
      'Ten czas jest zbyt wcześnie. Wybierz późniejszy.';

  @override
  String get wakeRuleRefusalLineageEnded =>
      'Ten łańcuch wybudzeń wykorzystał swoje uruchomienia lub czas.';

  @override
  String get wakeRuleRefusalWatchTargetUnreadable =>
      'Nie możesz odczytać tego, co miałoby być obserwowane.';

  @override
  String get wakeRuleRefusalExpiryRequired =>
      'Podaj koniec, na przykład --days 3.';

  @override
  String get wakeRuleRefusalLimitReached =>
      'Ta rozmowa ma już tyle harmonogramów, ile może mieć.';

  @override
  String get wakeRuleRefusalInvalidWhen => 'Nie można odczytać czasu.';

  @override
  String get wakeRuleRefusalNoteTooLong => 'Notatka jest za długa.';

  @override
  String get wakeRuleRefusalExpiryTooLong => 'Koniec jest zbyt odległy.';

  @override
  String get wakeRuleRefusalLimitOutOfRange =>
      'Limit uruchomień, dni lub budżetu jest poza zakresem.';

  @override
  String get wakeRuleRefusalNextOutsideLoop =>
      'Tylko pętla może sama wybrać swój następny czas.';

  @override
  String get wakeRuleRefusalWatchRefused => 'Tego nie można obserwować.';

  @override
  String get wakeRuleRefusalRuleEnded => 'Ten harmonogram już się zakończył.';

  @override
  String get wakeRuleRefusalNotYours =>
      'Ten harmonogram należy do kogoś innego.';

  @override
  String get workRefusalUnknown => 'Serwer odrzucił to:';

  @override
  String get goalRefusalAlreadyActive => 'Ta rozmowa ma już aktywny cel.';

  @override
  String get goalRefusalNotInReview => 'Ten cel nie czeka na recenzję.';

  @override
  String get goalRefusalEvidenceIncomplete => 'Dowody celu są niekompletne.';

  @override
  String get goalRefusalClaimPending =>
      'Twierdzenie, że cel jest gotowy, wciąż jest sprawdzane.';

  @override
  String get goalRefusalNotActiveSegment =>
      'Ten cel nie ma działającego segmentu.';

  @override
  String get goalRefusalNotYours =>
      'Tylko osoba, która rozpoczęła ten cel, może to zrobić.';

  @override
  String get goalRefusalNotPaused => 'Najpierw wstrzymaj cel.';

  @override
  String get goalRefusalContractInvalid => 'Kontraktu celu nie można odczytać.';

  @override
  String get goalRefusalCommandInvalid =>
      'Tego polecenia /goal nie można odczytać.';

  @override
  String goalCardWorking(int segment) {
    return 'Działa · segment $segment';
  }

  @override
  String get goalCardWaiting => 'Czeka na następne wybudzenie';

  @override
  String get goalCardVerifying => 'Sprawdza, czy jest gotowy';

  @override
  String goalCardLimitUntil(String time) {
    return 'Wstrzymany przy limicie użycia · wznowi się $time';
  }

  @override
  String get goalCardLimit => 'Wstrzymany przy limicie użycia';

  @override
  String get goalCardPerson => 'Potrzebuje osoby';

  @override
  String get goalCardByPerson => 'Wstrzymany przez osobę';

  @override
  String get goalCardNeedsReview =>
      'Czeka na recenzję: twierdzi, że jest gotowy, a nic tego nie potwierdziło';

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
    return 'Pozostało $time';
  }

  @override
  String get goalCardOverdue => 'Po terminie';

  @override
  String get goalCardDoneMeans => 'Gotowe oznacza';

  @override
  String get goalCardChecks => 'Sprawdzenia';

  @override
  String get goalCardCheckPassed => 'Zaliczone';

  @override
  String goalCardCheckFailed(int code) {
    return 'Niezaliczone · kod $code';
  }

  @override
  String get goalCardCheckTimedOut => 'Przekroczono limit czasu';

  @override
  String get goalCardCheckNotRerun =>
      'Nie uruchomiono ponownie: nic się nie zmieniło';

  @override
  String get goalCardCheckBroken => 'Nie można uruchomić';

  @override
  String get goalCardCheckNotRun => 'Jeszcze nie uruchomiono';

  @override
  String get goalCardCriterionMet => 'Spełnione';

  @override
  String get goalCardCriterionUnmet => 'Niespełnione';

  @override
  String get goalCardCriterionCannotTell => 'Nie wiadomo';

  @override
  String get goalCardVerdictPass => 'Ostatnie sprawdzenie: gotowe';

  @override
  String get goalCardVerdictFail => 'Ostatnie sprawdzenie: nie gotowe';

  @override
  String get goalCardVerdictCannotVerify =>
      'Ostatnie sprawdzenie: nie udało się ocenić';

  @override
  String get goalCardConcerns => 'Zastrzeżenia';

  @override
  String goalCardVerifiedBy(String agent) {
    return 'Zweryfikował $agent';
  }

  @override
  String get goalCardVerifiedBySelf =>
      'Zweryfikował sam (bez osobnego kontrolera)';

  @override
  String get goalCardClosedByPerson =>
      'Zamknięte przez osobę bez zaliczonego sprawdzenia';

  @override
  String get goalCardNoMachineCheck => 'Brak automatycznego sprawdzenia';

  @override
  String get goalCardAddCheck => 'Dodaj sprawdzenie';

  @override
  String get goalCardOpen => 'Otwórz cel';

  @override
  String get goalCardApprove => 'Zatwierdź ukończenie';

  @override
  String get goalCardApproveTitle => 'Zamknąć ten cel jako gotowy?';

  @override
  String get goalCardApproveBody =>
      'Nic tego nie potwierdziło. Zamykasz go na własne słowo, a cel zapisze, że osoba zamknęła go bez weryfikacji.';

  @override
  String get goalCardApproveConfirm => 'Zamknij jako gotowy';

  @override
  String get goalCardResumeNotYours =>
      'Wznowienie go lub podniesienie jego budżetu należy do osoby, która go rozpoczęła.';

  @override
  String get goalHoldDetailStalled => 'Brak postępu w ostatnich segmentach.';

  @override
  String get goalHoldDetailStalledWaiting => 'Czeka po segmentach bez postępu.';

  @override
  String get goalHoldDetailVerificationFailed =>
      'Ostatnie sprawdzenie się nie powiodło.';

  @override
  String get goalHoldDetailCannotVerify =>
      'Kontroler nie potrafił ocenić, czy cel jest gotowy.';

  @override
  String get goalHoldDetailSandboxUnavailable =>
      'Brak dostępnego sandboxa do uruchomienia jego sprawdzeń.';

  @override
  String get goalHoldDetailCheckerUnavailable =>
      'Jego agent kontrolujący jest niedostępny. Wybierz innego kontrolera, potem wznów.';

  @override
  String get goalHoldDetailCheckBroken =>
      'To sprawdzenie nie może się uruchomić:';

  @override
  String get goalHoldDetailWakeSkipped =>
      'Jego wybudzenie nie zostało dostarczone.';

  @override
  String get goalHoldDetailClaimPending =>
      'Twierdzenie, że jest gotowy, czeka na sprawdzenie.';

  @override
  String get goalHoldDetailUnanswered =>
      'Pytanie albo prośba o zatwierdzenie skierowane do osoby pozostały bez odpowiedzi.';

  @override
  String get goalHoldDetailLimitParks =>
      'Zbyt często trafiał na limity użycia. Przejrzyj go, potem wznów.';

  @override
  String get goalHoldDetailInput => 'Czeka na odpowiedź w rozmowie.';

  @override
  String get slashHintGoal =>
      'Pracuj nad celem, aż będzie gotowy. Flagi: --check, --checker, --fresh, --unattended';

  @override
  String get slashHintLoop =>
      'Powtarzaj zadanie co interwał lub w tempie agenta';

  @override
  String get slashHintSchedule =>
      'Uruchom zadanie później: za 2h, o 09:00 lub według cron';

  @override
  String get slashHintRefine =>
      'Przejrzyj pracę w tej rozmowie i zaproponuj usprawnienia';

  @override
  String get notifGoalCompleted => 'Cel gotowy';

  @override
  String get notifGoalFailed => 'Cel nie powiódł się';

  @override
  String get notifGoalCancelled => 'Cel anulowany';

  @override
  String get notifGoalBudgetExhausted => 'Cel wykorzystał budżet';

  @override
  String get notifGoalNeedsReview => 'Cel czeka na recenzję';

  @override
  String get notifGoalNeedsPerson => 'Cel potrzebuje osoby';

  @override
  String get notifGoalOnHold => 'Cel jest na wstrzymaniu';

  @override
  String get notifWakeRuleEnded => 'Harmonogram się zakończył';

  @override
  String notifWaitingDigest(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count rzeczy czeka na Ciebie',
      many: '$count rzeczy czeka na Ciebie',
      few: '$count rzeczy czekają na Ciebie',
      one: '1 rzecz czeka na Ciebie',
    );
    return '$_temp0';
  }

  @override
  String notifImprovementProposed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Zaproponowano $count usprawnień',
      many: 'Zaproponowano $count usprawnień',
      few: 'Zaproponowano $count usprawnienia',
      one: 'Zaproponowano usprawnienie',
    );
    return '$_temp0';
  }

  @override
  String get notifPipelineRunHeld =>
      'Uruchomienie potoku wstrzymane na budżecie';

  @override
  String notifPipelineRunHeldBody(String spent, String cap) {
    return 'Wydano $spent z $cap';
  }

  @override
  String get inboxGoalNeedsReview => 'Cel czeka na recenzję';

  @override
  String get inboxGoalNeedsPerson => 'Cel potrzebuje osoby';

  @override
  String get inboxImprovementProposed => 'Zaproponowano usprawnienie';

  @override
  String get improvementRefusalAlreadyDecided =>
      'Ktoś już podjął decyzję w sprawie tej propozycji.';

  @override
  String get improvementRefusalCampaignRequired =>
      'Ta zmiana nie przeszła oceny względem obecnej umiejętności albo umiejętność zmieniła się po jej pomiarze. Uruchom ocenę ponownie.';

  @override
  String get improvementRefusalChangedSince =>
      'Tekst, który ta propozycja zastępuje, się zmienił. Odrzuć ją i pozwól agentowi zaproponować ponownie.';

  @override
  String get improvementRefusalTargetMissing =>
      'To, co ta propozycja zmienia, już nie istnieje.';

  @override
  String get improvementRefusalCampaignState =>
      'Ocena nie może się rozpocząć ani zakończyć w swoim obecnym stanie.';

  @override
  String get improvementRefusalReviewCooldown =>
      'Tę rozmowę niedawno sprawdzono. Spróbuj ponownie później.';

  @override
  String get improvementRefusalAdminRequired =>
      'Tylko administrator obszaru roboczego może podjąć decyzję w sprawie tej propozycji.';

  @override
  String get improvementKindMemoryFact => 'Fakt z pamięci';

  @override
  String get improvementKindPolicy => 'Polityka';

  @override
  String get improvementKindSkillEdit => 'Zmiana umiejętności';

  @override
  String get improvementKindSkillNew => 'Nowa umiejętność';

  @override
  String get improvementScopeRepository => 'To repozytorium';

  @override
  String get improvementScopeWorkspace => 'Cały obszar roboczy';

  @override
  String get improvementStatusProposed => 'Zaproponowano';

  @override
  String get improvementStatusAccepted => 'Zaakceptowano';

  @override
  String get improvementStatusRejected => 'Odrzucono';

  @override
  String get improvementStatusRolledBack => 'Cofnięto';

  @override
  String get improvementStatusExpired => 'Wygasło';

  @override
  String get improvementOperationAdd => 'Dodaje';

  @override
  String get improvementOperationReplace => 'Zastępuje';

  @override
  String get improvementOperationRemove => 'Usuwa';

  @override
  String scheduleTriggerOnce(String time) {
    return 'Raz, $time';
  }

  @override
  String scheduleTriggerEvery(String interval) {
    return 'Co $interval';
  }

  @override
  String scheduleTriggerCron(String cron, String zone) {
    return 'Według harmonogramu $cron ($zone)';
  }

  @override
  String get scheduleTriggerSelfPaced =>
      'Gdy agent zdecyduje, co 1 do 60 minut';

  @override
  String get scheduleTriggerPrChecks =>
      'Gdy sprawdzenia pull requesta się zakończą';

  @override
  String scheduleTriggerPrChecksOf(String pr) {
    return 'Gdy sprawdzenia $pr się zakończą';
  }

  @override
  String get scheduleTriggerPrReview =>
      'Gdy pull request dostanie recenzję lub odpowiedź';

  @override
  String scheduleTriggerPrReviewOf(String pr) {
    return 'Gdy $pr dostanie recenzję lub odpowiedź';
  }

  @override
  String get scheduleTriggerPrMerged => 'Gdy pull request zostanie scalony';

  @override
  String scheduleTriggerPrMergedOf(String pr) {
    return 'Gdy $pr zostanie scalony';
  }

  @override
  String get scheduleTriggerEnvironment =>
      'Gdy zadanie środowiska się zakończy lub środowisko będzie gotowe';

  @override
  String scheduleTriggerTicket(String id) {
    return 'Gdy zgłoszenie $id się rozstrzygnie';
  }

  @override
  String scheduleTriggerPipelineRun(String id) {
    return 'Gdy uruchomienie potoku $id się zakończy';
  }

  @override
  String get goalNextWaiting =>
      'Będzie kontynuowany, gdy nadejdzie to, na co czeka.';

  @override
  String get goalNextVerifying =>
      'Gdy sprawdzenia i recenzja się zakończą, cel zostanie ukończony albo będzie dalej pracować.';

  @override
  String get goalNextLimit => 'Wznowi się, gdy limit użycia się zresetuje.';

  @override
  String get goalNextPerson =>
      'Będzie kontynuowany, gdy ktoś odpowie na jego pytanie albo prośbę o zatwierdzenie.';

  @override
  String get goalNextByPerson =>
      'Pozostanie wstrzymany, dopóki ktoś go nie wznowi.';

  @override
  String get goalNextNeedsReview =>
      'Zatwierdź go jako gotowy albo wznów, aby dalej pracował.';

  @override
  String get goalNextWorking =>
      'Będzie dalej pracować, segment po segmencie, aż będzie gotowy lub osiągnie limit.';

  @override
  String get goalContractAddCheck => 'Dodaj sprawdzenie';

  @override
  String goalContractChecksFull(int max) {
    return 'Cel może mieć najwyżej $max sprawdzeń.';
  }

  @override
  String goalContractChecksCount(int count, int max) {
    return '$count z $max sprawdzeń';
  }

  @override
  String get goalContractCheckTaskHint =>
      'Nazwa zadania środowiska, na przykład test';

  @override
  String get goalContractCheckCommandHint => 'Polecenie, na przykład make test';

  @override
  String get goalContractCheckWhere => 'Gdzie działa';

  @override
  String get goalContractCheckInWorktree => 'W drzewie roboczym';

  @override
  String get goalContractCheckInEnvironment => 'Zadanie środowiska';

  @override
  String get goalContractSecondsSuffix => 's';

  @override
  String goalContractTimeoutRange(int max) {
    return 'Od 1 do $max sekund';
  }

  @override
  String get goalContractRemoveCheck => 'Usuń sprawdzenie';

  @override
  String get goalContractDoneMeans => 'Gotowe oznacza';

  @override
  String get goalContractDoneMeansHelp =>
      'Każde kryterium to jedna rzecz, którą recenzent może potwierdzić.';

  @override
  String get goalContractCriterionHint =>
      'Notatki do wydania wymieniają każdą scaloną zmianę';

  @override
  String goalContractCriterionTooLong(int max) {
    return 'Najwyżej $max znaków.';
  }

  @override
  String get goalContractRemoveCriterion => 'Usuń kryterium';

  @override
  String get goalContractAddCriterion => 'Dodaj kryterium';

  @override
  String goalContractCriteriaFull(int max) {
    return 'Cel może mieć najwyżej $max kryteriów.';
  }

  @override
  String goalContractCriteriaCount(int count, int max) {
    return '$count z $max kryteriów';
  }

  @override
  String get goalContractChecks => 'Sprawdzenia';

  @override
  String get goalContractChecksHelp =>
      'Serwer uruchamia je, gdy agent mówi, że skończył. Cel bez sprawdzenia polega tylko na recenzji.';

  @override
  String get goalContractBoundaries => 'Granice';

  @override
  String get goalContractBoundariesHint => 'Nie zmieniaj publicznego API';

  @override
  String get goalContractStopWhen => 'Zatrzymaj się i zapytaj, gdy';

  @override
  String get goalContractStopWhenHint => 'Migracja usunęłaby dane';

  @override
  String get goalContractEditTitle => 'Edytuj, co znaczy gotowe';

  @override
  String get goalCheckerLabel => 'Kontroler';

  @override
  String get goalCheckerNone => 'Bez osobnego kontrolera';

  @override
  String get goalCheckerNoneWeaker =>
      'Bez osobnego kontrolera agent recenzuje własną pracę, co wychwytuje mniej.';

  @override
  String goalCheckerRecommend(String agent) {
    return 'Na przykład $agent: kontroler u innego dostawcy rzadziej ma te same martwe punkty.';
  }

  @override
  String get goalCheckerRecommendGeneric =>
      'Kontroler u innego dostawcy niż agent celu rzadziej ma te same martwe punkty.';

  @override
  String raiseCapSpentOf(String spent, String cap) {
    return 'Wydano $spent z $cap.';
  }

  @override
  String get raiseCapNewCap => 'Nowy limit w dolarach';

  @override
  String raiseCapMustExceed(String cap) {
    return 'Podaj kwotę wyższą niż $cap.';
  }

  @override
  String get raiseCapConfirm => 'Podnieś limit';

  @override
  String goalPursuedBy(String agent) {
    return 'Realizuje $agent';
  }

  @override
  String get goalOpenConversation => 'Otwórz rozmowę';

  @override
  String goalStarted(String time) {
    return 'Rozpoczęto $time';
  }

  @override
  String get goalStopTitle => 'Zatrzymać ten cel?';

  @override
  String get goalStopBody =>
      'Agent na stałe przestaje nad nim pracować. Dotychczasowa praca zostaje w rozmowie.';

  @override
  String get goalRaiseBudgetTitle => 'Podnieś budżet i wznów';

  @override
  String get goalRaiseBudgetAction => 'Podnieś budżet';

  @override
  String get goalSectionNow => 'Teraz';

  @override
  String get goalFactSegments => 'Segmenty';

  @override
  String get goalFactMoney => 'Wydano';

  @override
  String get goalFactDeadline => 'Termin';

  @override
  String get goalFactNoProgress => 'Bez postępu';

  @override
  String get goalNoDeadline => 'Brak';

  @override
  String goalDeadlineWithLeft(String time, String left) {
    return '$time, pozostało $left';
  }

  @override
  String goalNoProgressCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ostatnich $count segmentów nie przyniosło postępu',
      many: 'Ostatnich $count segmentów nie przyniosło postępu',
      few: 'Ostatnie $count segmenty nie przyniosły postępu',
      one: 'Ostatni segment nie przyniósł postępu',
    );
    return '$_temp0';
  }

  @override
  String get goalObjective => 'Zadanie';

  @override
  String get goalSectionContract => 'Co znaczy gotowe';

  @override
  String get goalContractPauseFirst =>
      'Wstrzymaj cel, aby zmienić, co znaczy gotowe, albo kto sprawdza.';

  @override
  String get goalContractEdit => 'Edytuj';

  @override
  String get goalCheckerChange => 'Zmień kontrolera';

  @override
  String get goalContractNone =>
      'Nic jeszcze nie zapisano. Agent decyduje, kiedy skończył.';

  @override
  String get goalCheckerSelf =>
      'Bez osobnego kontrolera: agent weryfikuje własną pracę.';

  @override
  String goalCheckerIs(String agent) {
    return 'Sprawdza $agent';
  }

  @override
  String goalCheckWorktree(int seconds) {
    return 'W drzewie roboczym, do $seconds s';
  }

  @override
  String goalCheckEnvironmentTask(int seconds) {
    return 'Zadanie środowiska, do $seconds s';
  }

  @override
  String get goalSectionVerification => 'Weryfikacja';

  @override
  String get goalNotVerifiedYet =>
      'Jeszcze nie zweryfikowano. Agent nie powiedział, że skończył.';

  @override
  String goalVerificationRound(int round, int total, String time) {
    return 'Runda $round z $total, $time';
  }

  @override
  String get goalVerificationClaim => 'Co twierdzi agent';

  @override
  String get goalCheckOutputTail => 'Wynik (ostatnie wiersze)';

  @override
  String goalCheckExitCode(int code) {
    return 'Zaliczone · kod $code';
  }

  @override
  String get goalVerificationReview => 'Recenzja';

  @override
  String get goalVerificationNoVerdict => 'Jeszcze brak recenzji.';

  @override
  String goalVerdictItem(String criterion, String state) {
    return '$criterion · $state';
  }

  @override
  String get goalSectionSchedules => 'Harmonogramy i wybudzenia';

  @override
  String get goalNoSchedules =>
      'Brak harmonogramu ani oczekującego wybudzenia.';

  @override
  String get goalPendingWakes => 'Oczekujące wybudzenia';

  @override
  String workListGroup(String label, int count) {
    return '$label · $count';
  }

  @override
  String get goalNotFound =>
      'Ten cel nie istnieje albo jest w przestrzeni, której nie możesz otworzyć.';

  @override
  String get scheduleStatusActive => 'Aktywny';

  @override
  String get scheduleStatusPaused => 'Wstrzymany';

  @override
  String get scheduleStatusEnded => 'Zakończony';

  @override
  String get scheduleWhenBusySkip =>
      'Pomija uruchomienie, gdy agent jest zajęty';

  @override
  String get scheduleWhenBusyQueue => 'Czeka, aż agent będzie wolny';

  @override
  String get scheduleDeliverRun => 'Rozpoczyna uruchomienie';

  @override
  String get scheduleDeliverNotify => 'Tylko powiadamia';

  @override
  String get scheduleNew => 'Nowy harmonogram';

  @override
  String get schedulesEmpty => 'Brak harmonogramów i obserwacji';

  @override
  String get schedulesEmptyHint =>
      'Agenci ustawiają je poleceniami /loop i /schedule, a możesz też utworzyć jeden.';

  @override
  String scheduleOwnedBy(String name) {
    return 'Osoba odpowiedzialna: $name';
  }

  @override
  String scheduleRunsSkips(int runs, int skips) {
    String _temp0 = intl.Intl.pluralLogic(
      runs,
      locale: localeName,
      other: '$runs uruchomień',
      many: '$runs uruchomień',
      few: '$runs uruchomienia',
      one: '1 uruchomienie',
    );
    String _temp1 = intl.Intl.pluralLogic(
      skips,
      locale: localeName,
      other: '$skips pominięć',
      many: '$skips pominięć',
      few: '$skips pominięcia',
      one: '1 pominięcie',
      zero: 'bez pominięć',
    );
    return '$_temp0, $_temp1';
  }

  @override
  String scheduleExpires(String time) {
    return 'Kończy się $time';
  }

  @override
  String scheduleHeldSince(String time) {
    return 'Wstrzymane od $time: rozmowa została zatrzymana. Wiadomość w niej albo wznowienie jej wstrzymanych wybudzeń sprawia, że harmonogram znów się uruchamia.';
  }

  @override
  String scheduleNextFires(String times) {
    return 'Następnie: $times';
  }

  @override
  String get schedulesTitle => 'Harmonogramy';

  @override
  String get schedulesSubtitle =>
      'Harmonogramy, pętle i obserwacje, które wybudzają agentów.';

  @override
  String get scheduleWhenLabel => 'Kiedy uruchamiać';

  @override
  String get scheduleWhenEvery => 'Cyklicznie, co…';

  @override
  String get scheduleWhenCron => 'Według harmonogramu cron';

  @override
  String get scheduleWhenOnceIn => 'Raz, po…';

  @override
  String get scheduleWhenOnceAt => 'Raz, o najbliższej…';

  @override
  String get scheduleDurationLabel => 'Interwał';

  @override
  String get scheduleDurationHelp =>
      'Użyj s, m, h lub d, na przykład 30m lub 1h30m. Powtórzenia są oddalone co najmniej o 60 s.';

  @override
  String get scheduleDurationInvalid =>
      'To nie jest czas trwania, na przykład 30m albo 2h.';

  @override
  String get scheduleHour => 'Godzina';

  @override
  String get scheduleMinute => 'Minuta';

  @override
  String get scheduleCronLabel =>
      'Cron (minuta godzina dzień miesiąc dzień tygodnia)';

  @override
  String get scheduleCronInvalid =>
      'To nie jest pięciopolowe wyrażenie cron, które się uruchamia.';

  @override
  String get scheduleTimeInvalid =>
      'To nie jest czas w przyszłości, na przykład 09:00 lub 2026-11-21T09:00Z.';

  @override
  String scheduleDaysRange(int max) {
    return 'Od 1 do $max dni.';
  }

  @override
  String scheduleOptionUnknown(String option) {
    return '$option nie jest opcją.';
  }

  @override
  String get scheduleLimits => 'Limity';

  @override
  String get schedulePresetWeekdays => 'Dni robocze o 09:00';

  @override
  String get schedulePresetDaily => 'Codziennie o 09:00';

  @override
  String get schedulePresetHourly => 'Co godzinę, o pełnej godzinie';

  @override
  String get scheduleZoneLabel => 'Strefa czasowa';

  @override
  String get scheduleZoneHelp => 'Puste oznacza strefę obszaru roboczego.';

  @override
  String get scheduleZoneInvalid =>
      'To nie jest strefa czasowa, na przykład Europe/Berlin.';

  @override
  String get scheduleCreateTitle => 'Nowy harmonogram';

  @override
  String get scheduleSpaceLabel => 'Przestrzeń';

  @override
  String get scheduleSpaceHint => 'Wybierz przestrzeń';

  @override
  String get scheduleConversationLabel => 'Rozmowa';

  @override
  String get scheduleConversationHint => 'Wybierz rozmowę';

  @override
  String get scheduleNoteLabel => 'Od czego zaczyna się każde uruchomienie';

  @override
  String get scheduleNoteHint =>
      'Podsumuj, co się zmieniło w nocy, i zaznacz, co jest zablokowane.';

  @override
  String get scheduleExpiresInDays => 'Kończy się po (dniach)';

  @override
  String get scheduleExpiresInDaysHelp => 'Puste: 30 dni, najwyżej 365.';

  @override
  String get scheduleMaxRuns => 'Limit uruchomień';

  @override
  String scheduleMaxRunsHelp(int max) {
    return 'Puste: bez limitu, najwyżej $max.';
  }

  @override
  String get scheduleCostCap => 'Limit kosztów (dolary)';

  @override
  String get scheduleCostCapHelp => 'Puste: domyślny limit obszaru roboczego.';

  @override
  String get scheduleWhenBusyLabel => 'Gdy agent jest zajęty';

  @override
  String get scheduleWhenBusyDefault => 'Domyślne dla tego rodzaju';

  @override
  String get scheduleDeliverLabel => 'Każde uruchomienie';

  @override
  String get scheduleCreate => 'Utwórz harmonogram';

  @override
  String get scheduleExtendTitle => 'Przedłuż ten harmonogram';

  @override
  String scheduleExtendNow(String current, String latest) {
    return 'Kończy się $current. Może trwać najwyżej do $latest.';
  }

  @override
  String get scheduleExtendDays => 'Dodaj dni';

  @override
  String scheduleExtendTooLong(String latest) {
    return 'Może się skończyć najpóźniej $latest.';
  }

  @override
  String scheduleMaxRunsRange(int max) {
    return 'Od 1 do $max uruchomień.';
  }

  @override
  String scheduleCostCapRange(String max) {
    return 'Co najmniej 1 dolar i najwyżej $max.';
  }

  @override
  String get scheduleExtend => 'Przedłuż';

  @override
  String get scheduleRemoveTitle => 'Usunąć ten harmonogram z listy?';

  @override
  String get scheduleDeleteTitle => 'Zakończyć ten harmonogram?';

  @override
  String get scheduleRemoveBody =>
      'Znika z listy. Jego uruchomienia zostają w rozmowie.';

  @override
  String get scheduleDeleteBody =>
      'Na stałe przestaje się uruchamiać. Jego uruchomienia zostają w rozmowie.';

  @override
  String get scheduleRemove => 'Usuń';

  @override
  String get scheduleDelete => 'Zakończ';

  @override
  String get scheduleOwnerOnly =>
      'Tylko jego osoba odpowiedzialna może go wznowić lub przedłużyć.';

  @override
  String get schedulesBackToList => 'Wszystkie harmonogramy';

  @override
  String get scheduleNoteByAgent => 'Notatka napisana przez agenta';

  @override
  String get scheduleNoteByPerson => 'Notatka napisana przez osobę';

  @override
  String scheduleNoteEditedBy(String name) {
    return 'Notatka, ostatnio edytowana przez $name';
  }

  @override
  String get scheduleNoNote => 'Brak notatki.';

  @override
  String get schedulePause => 'Wstrzymaj';

  @override
  String get scheduleResume => 'Wznów';

  @override
  String get scheduleOpenChainRoot =>
      'Otwórz pierwszy harmonogram tego łańcucha';

  @override
  String get scheduleSectionFacts => 'Szczegóły';

  @override
  String get scheduleFactConversation => 'Gdzie';

  @override
  String get scheduleConversationUnknown =>
      'Rozmowa, której możesz nie widzieć';

  @override
  String get scheduleFactOwner => 'Osoba odpowiedzialna';

  @override
  String get scheduleNoOwner => 'Nikt';

  @override
  String get scheduleFactNextFires => 'Następne uruchomienia';

  @override
  String get scheduleFactNext => 'Następne uruchomienie';

  @override
  String get scheduleFactHeld => 'Wstrzymane';

  @override
  String get scheduleFactLast => 'Ostatnie uruchomienie';

  @override
  String get scheduleFactRuns => 'Uruchomienia';

  @override
  String scheduleRunsNoCap(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count uruchomień, bez limitu',
      many: '$count uruchomień, bez limitu',
      few: '$count uruchomienia, bez limitu',
      one: '1 uruchomienie, bez limitu',
    );
    return '$_temp0';
  }

  @override
  String scheduleRunsOfCap(int count, int max) {
    return '$count z $max uruchomień';
  }

  @override
  String get scheduleFactSkips => 'Pominięte';

  @override
  String scheduleSkips(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Pominięto $count uruchomień',
      many: 'Pominięto $count uruchomień',
      few: 'Pominięto $count uruchomienia',
      one: 'Pominięto 1 uruchomienie',
      zero: 'Brak',
    );
    return '$_temp0';
  }

  @override
  String get scheduleFactSpent => 'Wydano';

  @override
  String get scheduleFactEnds => 'Kończy się';

  @override
  String get scheduleFactWhenBusy => 'Gdy agent jest zajęty';

  @override
  String get scheduleFactDeliver => 'Każde uruchomienie';

  @override
  String get scheduleFactChain => 'Łańcuch';

  @override
  String scheduleChainLeft(int runs, String time) {
    String _temp0 = intl.Intl.pluralLogic(
      runs,
      locale: localeName,
      other: 'Zostało $runs uruchomień',
      many: 'Zostało $runs uruchomień',
      few: 'Zostały $runs uruchomienia',
      one: 'Zostało 1 uruchomienie',
    );
    return '$_temp0 w łańcuchu, który kończy się $time';
  }

  @override
  String get scheduleFactCreated => 'Utworzono';

  @override
  String get scheduleSectionHistory => 'Ostatnie wybudzenia i uruchomienia';

  @override
  String scheduleRunLine(String status, String cost) {
    return '$status · $cost';
  }

  @override
  String get scheduleRunPending => 'Czeka na start';

  @override
  String get scheduleRunRunning => 'W trakcie';

  @override
  String get scheduleRunCompleted => 'Zakończono';

  @override
  String get scheduleRunFailed => 'Niepowodzenie';

  @override
  String get scheduleNotFound =>
      'Ten harmonogram nie istnieje albo jest w przestrzeni, której nie możesz otworzyć.';

  @override
  String get improvementCampaignTitle => 'Uruchom ocenę';

  @override
  String improvementCampaignCost(int repetitions, String budget) {
    String _temp0 = intl.Intl.pluralLogic(
      repetitions,
      locale: localeName,
      other: 'Każde zadanie uruchamia się $repetitions razy',
      many: 'Każde zadanie uruchamia się $repetitions razy',
      few: 'Każde zadanie uruchamia się $repetitions razy',
      one: 'Każde zadanie uruchamia się raz',
    );
    return '$_temp0 z obecną umiejętnością i ze zmianą. Wydaje najwyżej $budget, obciążając ten obszar roboczy.';
  }

  @override
  String get improvementCampaignCostUnknown =>
      'Ocena uruchamia korpus z obecną umiejętnością i ze zmianą, do ustawionego budżetu.';

  @override
  String get improvementCampaignUnavailable =>
      'Oceny nie mogą teraz działać na tym serwerze.';

  @override
  String get improvementCampaignCorpus => 'Korpus';

  @override
  String get improvementCampaignProvider => 'Dostawca';

  @override
  String get improvementCampaignModel => 'Model';

  @override
  String get improvementCampaignRepetitions => 'Uruchomień na zadanie';

  @override
  String get improvementCampaignBudget => 'Budżet (dolary)';

  @override
  String improvementCampaignRange(int max) {
    return 'Od 1 do $max.';
  }

  @override
  String get improvementCampaignStart => 'Rozpocznij ocenę';

  @override
  String get improvementRollbackTitle => 'Cofnąć tę zmianę?';

  @override
  String get improvementRollbackBody =>
      'Wraca tekst, który zastąpiła, o ile nikt go od tego czasu nie zmienił.';

  @override
  String get improvementRollback => 'Cofnij';

  @override
  String get improvementRolledBackDone => 'Cofnięto.';

  @override
  String get improvementNeedsAdmin =>
      'Tylko administrator obszaru roboczego może zdecydować o tym: zmienia umiejętność lub politykę dla całego obszaru roboczego.';

  @override
  String get improvementAdminDecides =>
      'Jako administrator decydujesz o tym: zmienia umiejętność lub politykę dla całego obszaru roboczego.';

  @override
  String get improvementNeedsCampaign =>
      'Uruchom ocenę, którą przejdzie, przed zaakceptowaniem tej zmiany umiejętności.';

  @override
  String get improvementsBackToList => 'Wszystkie usprawnienia';

  @override
  String improvementMetaKindScope(String kind, String scope) {
    return '$kind · $scope';
  }

  @override
  String get improvementAccept => 'Zaakceptuj';

  @override
  String get improvementAcceptedDone => 'Zaakceptowano.';

  @override
  String get improvementReject => 'Odrzuć';

  @override
  String get improvementRejectedDone => 'Odrzucono.';

  @override
  String get improvementRunEvaluation => 'Uruchom ocenę';

  @override
  String get improvementSectionChange => 'Co się zmienia';

  @override
  String get improvementTarget => 'Obiekt';

  @override
  String improvementScopeLine(String scope) {
    return 'Dotyczy: $scope';
  }

  @override
  String get improvementNewText => 'Nowy tekst';

  @override
  String get improvementRemovedText => 'Usunięty tekst';

  @override
  String get improvementExpected => 'Oczekiwany efekt';

  @override
  String get improvementSectionEvidence => 'Dowody i decyzja';

  @override
  String get improvementNoEvidence => 'Nie dołączono dowodów.';

  @override
  String get improvementEvidenceRuns => 'Uruchomienia';

  @override
  String get improvementEvidenceMessages => 'Wiadomości';

  @override
  String improvementOpenMessage(int index) {
    return 'Wiadomość $index';
  }

  @override
  String get improvementEvidenceChecks => 'Wyniki sprawdzeń';

  @override
  String get improvementEvaluation => 'Ocena';

  @override
  String get improvementCampaignNone => 'Jeszcze nie oceniono.';

  @override
  String get improvementCampaignRunning => 'Ocena trwa.';

  @override
  String get improvementCampaignPassed =>
      'Ocena zaliczona: przebiegła w całości, a zmiana rozwiązała co najmniej tyle uruchomień, co obecna umiejętność. To nie dowodzi, że jest lepsza. Można ją zaakceptować.';

  @override
  String get improvementCampaignFailed =>
      'Ocena nie zaliczona albo umiejętność zmieniła się po jej pomiarze. Uruchom ją ponownie albo odrzuć zmianę.';

  @override
  String improvementDecided(String status, String name, String time) {
    return '$status, przez $name, $time';
  }

  @override
  String get improvementSomeone => 'ktoś';

  @override
  String improvementExpires(String time) {
    return 'Wygasa $time, jeśli ktoś nie zdecyduje.';
  }

  @override
  String get improvementOpenApplied => 'Otwórz to, co zmieniono';

  @override
  String get improvementsTitle => 'Usprawnienia';

  @override
  String get improvementsSubtitle =>
      'Zmiany, które agenci zaproponowali dla swojej pamięci, notatek, polityk i umiejętności.';

  @override
  String get improvementsEmpty => 'Brak propozycji';

  @override
  String get improvementsEmptyHint =>
      'Agenci proponują usprawnienia po przejrzeniu swojej pracy, na przykład poleceniem /refine.';

  @override
  String get improvementRowNeedsAdmin => 'Decyduje administrator';

  @override
  String get improvementNotFound =>
      'Ta propozycja nie istnieje albo jest w przestrzeni, której nie możesz otworzyć.';

  @override
  String get dispatchSettingsTitle => 'Harmonogramy';

  @override
  String get dispatchLimitsLabel => 'Limity harmonogramów';

  @override
  String get dispatchLimitsSubtitle =>
      'Limity liczby harmonogramów i obserwacji, które mogą mieć agenci, oraz ich wartości domyślne.';

  @override
  String dispatchLimitRange(int max) {
    return 'Od 1 do $max';
  }

  @override
  String get dispatchLimitPerConversation => 'Na rozmowę';

  @override
  String get dispatchLimitPerConversationHelp =>
      'Aktywne lub wstrzymane harmonogramy, które może mieć jedna rozmowa.';

  @override
  String get dispatchLimitPerWorkspace => 'W obszarze roboczym';

  @override
  String get dispatchLimitPerWorkspaceHelp =>
      'Aktywne lub wstrzymane harmonogramy w całym obszarze roboczym.';

  @override
  String get dispatchLimitCostCap => 'Domyślny limit kosztów (dolary)';

  @override
  String get dispatchLimitCostCapHelp =>
      'Ile harmonogram może wydać łącznie, gdy nie ustawi własnego limitu.';

  @override
  String get dispatchLimitZone => 'Strefa czasowa';

  @override
  String get dispatchLimitZoneHelp =>
      'Strefa, w której odczytywane są harmonogramy cron bez własnej strefy, oraz strefa codziennego podsumowania.';

  @override
  String get dispatchUnattendedLabel => 'Gdy nikt nie odpowiada';

  @override
  String get dispatchUnattendedSubtitle =>
      'Jak długo uruchomienie rozpoczęte przez serwer czeka na osobę i kiedy wychodzi codzienne podsumowanie tego, co czeka.';

  @override
  String get dispatchUnattendedExpiry => 'Prośby czekają (godziny)';

  @override
  String get dispatchUnattendedExpiryHelp =>
      'Po tym czasie zatwierdzenie liczy się jako odrzucone, a pytanie jako bez odpowiedzi. Cele ustawione na zakładanie odpowiedzi same odpowiadają na swoje pytania po 10 minutach.';

  @override
  String dispatchUnattendedExpiryRange(int min, int max) {
    return 'Od $min do $max godzin';
  }

  @override
  String get dispatchDigestHour => 'Codzienne podsumowanie o (godzinie)';

  @override
  String dispatchDigestHourHelp(String zone) {
    return 'W strefie $zone, wyżej wybranej.';
  }

  @override
  String get dispatchDigestHourRange => 'Od 0 do 23';

  @override
  String get goalRecordCrumb => 'Cel';

  @override
  String get goalNodeNeedsObjective => 'Napisz zadanie.';

  @override
  String get goalNodeContractInvalid =>
      'Kontrakt ma pole powyżej limitu; nie zostanie zapisany, dopóki tego nie poprawisz.';

  @override
  String get goalNodeBudget => 'Budżet (dolary)';

  @override
  String get goalNodeBudgetHelp =>
      'Najwięcej, ile cel może wydać. Gdy się skończy, cel czeka na osobę.';

  @override
  String goalNodeBudgetRange(int max) {
    return 'Wymagane: więcej niż 0, najwyżej $max.';
  }

  @override
  String get goalNodeMaxRuns => 'Limit segmentów';

  @override
  String get goalNodeMaxRunsHelp =>
      'Opcjonalnie. Najwięcej segmentów (uruchomień agenta), jakie może mieć cel.';

  @override
  String get goalNodeDeadline => 'Termin (godziny)';

  @override
  String get goalNodeDeadlineHelp =>
      'Opcjonalnie. Godziny od chwili, gdy krok uruchamia cel.';

  @override
  String goalNodeRange(int max) {
    return 'Od 1 do $max albo puste.';
  }

  @override
  String get goalNodeContract => 'Kontrakt';

  @override
  String get goalNodeContractHelp =>
      'Co znaczy gotowe: kryteria, które sprawdza recenzent, oraz polecenia, które muszą przejść.';

  @override
  String get nodeConfigObjective => 'Zadanie';

  @override
  String pipelineRunGoalStep(String step) {
    return 'Krok $step realizuje cel';
  }

  @override
  String get pipelineRunOpenGoal => 'Otwórz cel';

  @override
  String get pipelineRunHeldBudget =>
      'To uruchomienie jest wstrzymane: osiągnęło swój limit kosztów.';

  @override
  String pipelineRunHeldOther(String reason) {
    return 'Uruchomienie wstrzymane ($reason).';
  }

  @override
  String pipelineRunHeldSpent(String spent, String cap) {
    return 'Wydano $spent z $cap. Podnieś limit, a uruchomienie będzie trwać dalej.';
  }

  @override
  String get pipelineRunRaiseCap => 'Podnieś limit';

  @override
  String get pipelineRunRaiseCapTitle => 'Podnieś limit kosztów uruchomienia';

  @override
  String get pipelineRunCapRaised =>
      'Limit podniesiony. Uruchomienie wkrótce będzie trwać dalej.';

  @override
  String get goalLaunchChecks => 'Sprawdzenia';

  @override
  String get goalLaunchChecksHelp =>
      'Polecenia, które muszą przejść, zanim cel się zakończy. Opcjonalnie.';

  @override
  String get goalLaunchFresh => 'Zaczynaj każdy segment od nowa';

  @override
  String get goalLaunchFreshHelp =>
      'Każde uruchomienie zaczyna się bez historii rozmowy, tylko od celu i jego notatek.';

  @override
  String get goalLaunchAssume =>
      'Odpowiadaj na własne pytania, gdy nikt tego nie robi';

  @override
  String get goalLaunchAssumeHelp =>
      'Po 10 minutach bez odpowiedzi agent podaje swoje założenie i idzie dalej, jeśli na to pozwalają warunki zatrzymania.';

  @override
  String workFeedLimitParkOutcomeResumed(String provider, String time) {
    return 'Wznowiono o $time po limicie użycia u $provider.';
  }

  @override
  String workFeedLimitParkOutcomeCancelled(String provider, String time) {
    return 'Anulowano o $time. Nie wznowiono po limicie użycia u $provider.';
  }

  @override
  String workFeedLimitParkOutcomeExpired(String provider, String time) {
    return 'Wygasło o $time, bez wznowienia po limicie użycia u $provider.';
  }

  @override
  String workFeedLimitParkOutcomeSkipped(String provider, String time) {
    return 'Nie wznowiono po limicie użycia u $provider ($time).';
  }

  @override
  String workFeedCommandRefusedNamed(String command) {
    return 'Polecenie /$command zostało odrzucone.';
  }

  @override
  String get improvementRefusalQueued =>
      'Recenzja tej rozmowy już czeka na uruchomienie.';

  @override
  String get workRefusalWakeQueueFull =>
      'Czeka tu już zbyt wiele wybudzeń. Spróbuj ponownie, gdy część się uruchomi.';

  @override
  String workFeedCapRaised(String person, String oldCap, String newCap) {
    return '$person podniósł limit wydatków uruchomienia z $oldCap do $newCap.';
  }

  @override
  String get workFeedPersonUnknown => 'Osoba';

  @override
  String workFeedApplyIncomplete(String skill) {
    return 'Zaakceptowanej zmiany umiejętności $skill nie udało się dokończyć, bo umiejętność zmieniła się w międzyczasie. Propozycję cofnięto.';
  }

  @override
  String get workFeedOpenImprovement => 'Otwórz usprawnienie';

  @override
  String heldSteeringLimitHeader(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count wiadomości wstrzymanych na limicie użycia',
      many: '$count wiadomości wstrzymanych na limicie użycia',
      few: '$count wiadomości wstrzymane na limicie użycia',
      one: '1 wiadomość wstrzymana na limicie użycia',
    );
    return '$_temp0';
  }

  @override
  String get heldSteeringLimitNote =>
      'Zostaną wysłane, gdy osoba, dla której działa uruchomienie, je wznowi. Jeśli nie zostanie wznowione w ciągu 7 dni od resetu, zostaną wstrzymane dla tej osoby.';

  @override
  String get wakeKindRuleFolded =>
      'Zastąpiło go późniejsze zdarzenie tej samej obserwacji.';

  @override
  String goalCardWaitingNext(String time) {
    return 'Czeka na to, co uruchomił · sprawdzi ponownie do $time';
  }

  @override
  String raiseCapAtMost(String max) {
    return 'Podaj najwyżej $max.';
  }

  @override
  String raiseCapNowAt(String cap) {
    return 'Limit wynosi teraz $cap.';
  }

  @override
  String get scheduleWakeReasonSchedule => 'Zaplanowane';

  @override
  String get scheduleWakeReasonWatch => 'Obserwacja';

  @override
  String get scheduleWakeReasonLimitReset => 'Po limicie użycia';

  @override
  String get scheduleWakeStatePending => 'Czeka';

  @override
  String get scheduleWakeStateHeld => 'Wstrzymane';

  @override
  String get scheduleWakeStateClaimed => 'Uruchamianie';

  @override
  String get scheduleWakeStateDelivered => 'Dostarczono';

  @override
  String get scheduleWakeStateSkipped => 'Pominięto';

  @override
  String get scheduleWakeStateExpired => 'Wygasło';

  @override
  String get scheduleWakeStateCancelled => 'Anulowano';

  @override
  String scheduleWakeLine(String reason, String state) {
    return '$reason · $state';
  }

  @override
  String scheduleWakeExit(int code) {
    return 'kod $code';
  }

  @override
  String scheduleWakeEvents(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count zdarzeń',
      many: '$count zdarzeń',
      few: '$count zdarzenia',
      one: '1 zdarzenie',
    );
    return '$_temp0';
  }

  @override
  String get scheduleWakesNone => 'Jeszcze nie wybudzono agenta.';

  @override
  String get scheduleWakesOlder => 'Pokaż starsze';

  @override
  String get improvementCandidateStaged =>
      'Proponowana umiejętność jest zapisana jako osobna wersja. Ocena jej nie zmienia działającej umiejętności; zmieni się ona dopiero po zaakceptowaniu propozycji.';

  @override
  String goalNextWaitingFallback(String time) {
    return 'Będzie kontynuowany, gdy nadejdzie to, na co czeka, albo sprawdzi ponownie o $time, jeśli nic nie nadejdzie.';
  }

  @override
  String get steeringRefusalHeldByLimit =>
      'Wiadomości wstrzymane przez wstrzymanie z powodu limitu użycia nie mogą być wysłane ręcznie, dopóki ono trwa.';

  @override
  String steeringRefusalHeldByLimitAt(String time) {
    return 'Wiadomości wstrzymane przez wstrzymanie z powodu limitu użycia nie mogą być wysłane ręcznie, dopóki ono trwa. Limit resetuje się o $time.';
  }

  @override
  String heldSteeringLimitResetsAt(String time) {
    return 'Limit zostanie zresetowany o $time. Zostaną wysłane, gdy osoba, dla której działa uruchomienie, je wznowi.';
  }

  @override
  String heldSteeringFromPerson(String name) {
    return 'Od $name';
  }

  @override
  String get heldSteeringFromSomeoneElse => 'Od kogoś innego';

  @override
  String get heldSteeringOnlyWriterSends =>
      'Wstrzymaną wiadomość może wysłać tylko osoba, która ją napisała.';

  @override
  String get steeringRefusalNotYours =>
      'Te wstrzymane wiadomości należą do kogoś innego. Wysłać je może tylko osoba, która ją napisała.';

  @override
  String improvementEvaluationSolved(
    int pairedRuns,
    int candidateSolved,
    int baselineSolved,
  ) {
    String _temp0 = intl.Intl.pluralLogic(
      pairedRuns,
      locale: localeName,
      other: 'W $pairedRuns parach uruchomień',
      many: 'W $pairedRuns parach uruchomień',
      few: 'W $pairedRuns parach uruchomień',
      one: 'W 1 parze uruchomień',
    );
    return '$_temp0, zmiana rozwiązała $candidateSolved, a obecna umiejętność rozwiązała $baselineSolved.';
  }

  @override
  String improvementEvaluationWorse(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count zadań wypadło gorzej ze zmianą.',
      many: '$count zadań wypadło gorzej ze zmianą.',
      few: '$count zadania wypadły gorzej ze zmianą.',
      one: '1 zadanie wypadło gorzej ze zmianą.',
    );
    return '$_temp0';
  }

  @override
  String improvementEvaluationCostlier(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count zadań kosztowało więcej ze zmianą.',
      many: '$count zadań kosztowało więcej ze zmianą.',
      few: '$count zadania kosztowały więcej ze zmianą.',
      one: '1 zadanie kosztowało więcej ze zmianą.',
    );
    return '$_temp0';
  }

  @override
  String improvementEvaluationHarnessErrors(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count uruchomień zmiany zakończyło się błędem harnessu.',
      many: '$count uruchomień zmiany zakończyło się błędem harnessu.',
      few: '$count uruchomienia zmiany zakończyły się błędem harnessu.',
      one: '1 uruchomienie zmiany zakończyło się błędem harnessu.',
    );
    return '$_temp0';
  }

  @override
  String get improvementEvaluationIncomplete =>
      'Ocena nie przebiegła w całości.';

  @override
  String workFeedLimitParkExpires(String time) {
    return 'Wygasa $time';
  }

  @override
  String workFeedSchedulePaused(String person, String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'unnamed': '$person wstrzymał harmonogram dla agenta tej rozmowy.',
      'other': '$person wstrzymał harmonogram dla $agent.',
    });
    return '$_temp0';
  }

  @override
  String get goalCardApproveNotYours =>
      'Zakończenie tego celu może zatwierdzić tylko osoba, która uruchomiła przebieg potoku.';

  @override
  String get goalCardObjective => 'Zadanie';

  @override
  String scheduleSpentWithChain(String spent, String cap) {
    return '$spent z $cap, wliczając każdy harmonogram w jego łańcuchu';
  }

  @override
  String get ccLoading => 'Ładowanie';

  @override
  String get ccProgress => 'Postęp';

  @override
  String get ccBreadcrumb => 'Ścieżka nawigacji';

  @override
  String get ccDialog => 'Okno dialogowe';

  @override
  String get ccResize => 'Zmień rozmiar';

  @override
  String ccUnverifiedLabel(String label) {
    return '$label (niezweryfikowane)';
  }

  @override
  String prRowSelect(String title) {
    return 'Wybierz $title';
  }

  @override
  String get prTableSelectAll => 'Wybierz wszystkie pull requesty';

  @override
  String get generalSectionWakes => 'Wybudzenia';

  @override
  String wakeHeaderChip(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count wybudzeń',
      many: '$count wybudzeń',
      few: '$count wybudzenia',
      one: '1 wybudzenie',
    );
    return '$_temp0';
  }

  @override
  String wakeHeaderChipHeld(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count wstrzymanych',
      many: '$count wstrzymanych',
      few: '$count wstrzymane',
      one: '1 wstrzymane',
    );
    return '$_temp0';
  }

  @override
  String wokeByLabel(String origin) {
    return 'Wybudzono: $origin';
  }

  @override
  String turnFindingsSummary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ustaleń',
      many: '$count ustaleń',
      few: '$count ustalenia',
      one: '1 ustalenie',
    );
    return '$_temp0';
  }

  @override
  String turnBugsSummary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count błędów',
      many: '$count błędów',
      few: '$count błędy',
      one: '1 błąd',
    );
    return '$_temp0';
  }

  @override
  String turnFindingsOpenCount(int count) {
    return '$count otwartych';
  }

  @override
  String findingStatusByActor(String status, String actor) {
    return '$status przez $actor';
  }

  @override
  String get documents => 'Dokumenty';

  @override
  String get documentsRecent => 'Ostatnie';

  @override
  String get documentsMine => 'Moje dokumenty';

  @override
  String get documentsSharedWithMe => 'Udostępnione dla mnie';

  @override
  String get documentsRecentlyDeleted => 'Ostatnio usunięte';

  @override
  String get documentsViewRecentlyDeleted => 'View recently deleted documents';

  @override
  String get documentsNewDocument => 'Nowy dokument';

  @override
  String get documentsNewCanvas => 'Nowa tablica';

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
  String get documentsPinned => 'Przypięte';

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
  String get documentShare => 'Udostępnij';

  @override
  String get documentShareMenu => 'Udostępnij…';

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
  String get documentDelete => 'Usuń';

  @override
  String get documentRestore => 'Przywróć';

  @override
  String get documentDeletePermanently => 'Delete permanently';

  @override
  String get documentDeleteConfirmTitle => 'Delete document permanently?';

  @override
  String documentDeleteConfirmBody(String title) {
    return 'This permanently deletes \"$title\" and its revision history.';
  }

  @override
  String get documentEditorEdit => 'Edytuj';

  @override
  String get documentEditorSplit => 'Podział';

  @override
  String get documentEditorPreview => 'Podgląd';

  @override
  String get documentSaving => 'Zapisywanie…';

  @override
  String get documentSaved => 'Zapisano';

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
  String get documentCanvasToolSelect => 'Zaznacz';

  @override
  String get documentCanvasToolHand => 'Dłoń';

  @override
  String get documentCanvasToolDraw => 'Rysuj';

  @override
  String get documentCanvasToolEraser => 'Gumka';

  @override
  String get documentCanvasToolArrow => 'Strzałka';

  @override
  String get documentCanvasToolText => 'Tekst';

  @override
  String get documentCanvasToolRectangle => 'Prostokąt';

  @override
  String get documentCanvasToolEllipse => 'Elipsa';

  @override
  String get documentCanvasToolDiamond => 'Romb';

  @override
  String get documentCanvasToolLine => 'Linia';

  @override
  String get documentCanvasToolLaser => 'Wskaźnik laserowy';

  @override
  String get documentCanvasToolFill => 'Wypełnienie';

  @override
  String get documentCanvasToolEmbed => 'Osadzenie';

  @override
  String documentCanvasFileTooLarge(String name, int megabytes) {
    return '$name jest za duży. Tablica przyjmuje pliki do $megabytes MB.';
  }

  @override
  String documentCanvasUploadsTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Przesyłanie plików: $count',
      many: 'Przesyłanie plików: $count',
      few: 'Przesyłanie plików: $count',
      one: 'Przesyłanie $count pliku',
    );
    return '$_temp0';
  }

  @override
  String documentCanvasUploadsDoneTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Przesłano $count pliku',
      many: 'Przesłano $count plików',
      few: 'Przesłano $count pliki',
      one: 'Przesłano $count plik',
    );
    return '$_temp0';
  }

  @override
  String documentCanvasUploadProgress(String sent, String total) {
    return '$sent z $total';
  }

  @override
  String get documentCanvasUploadWaiting => 'Oczekuje';

  @override
  String get documentCanvasUploadPaused => 'Wstrzymano';

  @override
  String get documentCanvasUploadPause => 'Wstrzymaj przesyłanie';

  @override
  String get documentCanvasUploadResume => 'Wznów przesyłanie';

  @override
  String get documentCanvasUploadCancel => 'Anuluj przesyłanie';

  @override
  String get documentCanvasToolLock =>
      'Zachowaj narzędzie aktywne po rysowaniu';

  @override
  String get documentCanvasMoreTools => 'Więcej narzędzi';

  @override
  String get documentCanvasMoreActions => 'Więcej działań';

  @override
  String get documentCanvasStyle => 'Styl';

  @override
  String get documentCanvasOrder => 'Kolejność';

  @override
  String get documentCanvasBringToFront => 'Przenieś na wierzch';

  @override
  String get documentCanvasBringForward => 'Przesuń do przodu';

  @override
  String get documentCanvasSendBackward => 'Przesuń do tyłu';

  @override
  String get documentCanvasSendToBack => 'Przenieś na spód';

  @override
  String get documentCanvasAlign => 'Wyrównaj';

  @override
  String get documentCanvasAlignLeft => 'Wyrównaj do lewej';

  @override
  String get documentCanvasAlignCenterHorizontal => 'Wyśrodkuj w poziomie';

  @override
  String get documentCanvasAlignRight => 'Wyrównaj do prawej';

  @override
  String get documentCanvasAlignTop => 'Wyrównaj do góry';

  @override
  String get documentCanvasAlignCenterVertical => 'Wyśrodkuj w pionie';

  @override
  String get documentCanvasAlignBottom => 'Wyrównaj do dołu';

  @override
  String get documentCanvasDistributeHorizontal => 'Rozłóż w poziomie';

  @override
  String get documentCanvasDistributeVertical => 'Rozłóż w pionie';

  @override
  String get documentCanvasGroup => 'Grupuj';

  @override
  String get documentCanvasUngroup => 'Rozgrupuj';

  @override
  String get documentCanvasLink => 'Link';

  @override
  String get documentCanvasLock => 'Zablokuj';

  @override
  String get documentCanvasUnlock => 'Odblokuj';

  @override
  String get documentCanvasStrokeColor => 'Kolor obrysu';

  @override
  String get documentCanvasBackgroundColor => 'Kolor tła';

  @override
  String get documentCanvasColorTransparent => 'Przezroczysty';

  @override
  String get documentCanvasOpacity => 'Krycie';

  @override
  String get documentCanvasSolid => 'Pełne';

  @override
  String get documentCanvasStrokeWidth => 'Grubość obrysu';

  @override
  String get documentCanvasWidthThin => 'Cienka';

  @override
  String get documentCanvasWidthMedium => 'Średnia';

  @override
  String get documentCanvasWidthBold => 'Gruba';

  @override
  String get documentCanvasWidthExtraBold => 'Bardzo gruba';

  @override
  String get documentCanvasStrokeStyle => 'Styl obrysu';

  @override
  String get documentCanvasStrokeDashed => 'Przerywana';

  @override
  String get documentCanvasStrokeDotted => 'Kropkowana';

  @override
  String get documentCanvasEdges => 'Narożniki';

  @override
  String get documentCanvasSharp => 'Ostre';

  @override
  String get documentCanvasRound => 'Zaokrąglone';

  @override
  String get documentCanvasArrowType => 'Typ strzałki';

  @override
  String get documentCanvasArrowSharpElbow => 'Ostre załamanie';

  @override
  String get documentCanvasArrowheadStart => 'Grot początkowy';

  @override
  String get documentCanvasArrowheadEnd => 'Grot końcowy';

  @override
  String get documentCanvasArrowheadNone => 'Brak';

  @override
  String get documentCanvasArrowheadBar => 'Kreska';

  @override
  String get documentCanvasArrowheadDot => 'Kropka';

  @override
  String get documentCanvasArrowheadTriangle => 'Trójkąt';

  @override
  String get documentCanvasFont => 'Czcionka';

  @override
  String get documentCanvasFontNormal => 'Zwykła';

  @override
  String get documentCanvasFontCode => 'Kod';

  @override
  String get documentCanvasFontSize => 'Rozmiar czcionki';

  @override
  String get documentCanvasSizeSmall => 'Mały';

  @override
  String get documentCanvasSizeMedium => 'Średni';

  @override
  String get documentCanvasSizeLarge => 'Duży';

  @override
  String get documentCanvasSizeExtraLarge => 'Bardzo duży';

  @override
  String get documentCanvasTextAlign => 'Wyrównanie tekstu';

  @override
  String get documentCanvasTextAlignCenter => 'Wyśrodkuj';

  @override
  String get documentCanvasTextAlignMiddle => 'Wyśrodkuj w pionie';

  @override
  String get documentCanvasLinkEdit => 'Edytuj link';

  @override
  String get documentCanvasFindHint => 'Szukaj na tablicy';

  @override
  String documentCanvasFindCount(int current, int total) {
    return '$current z $total';
  }

  @override
  String get documentCanvasFindNoResults => 'Brak wyników';

  @override
  String get documentCanvasFindPrevious => 'Poprzedni wynik';

  @override
  String get documentCanvasFindNext => 'Następny wynik';

  @override
  String get documentCanvasMinimap => 'Minimapa';

  @override
  String get documentCanvasMinimapShow => 'Pokaż minimapę';

  @override
  String get documentCanvasMinimapHide => 'Ukryj minimapę';

  @override
  String get documentCanvasExitZenMode => 'Wyłącz tryb zen';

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
  String get documentRoleOwner => 'Właściciel';

  @override
  String get documentRoleEditor => 'Edytor';

  @override
  String get documentRoleViewer => 'Przeglądający';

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
      'Ten dokument został zmieniony w innym miejscu, gdy go edytowano. Wybierz, którą wersję zachować.';

  @override
  String get documentConflictKeepMine => 'Zachowaj moją wersję';

  @override
  String get documentConflictLoadLatest => 'Wczytaj najnowszą wersję';

  @override
  String get documentSaveFailed => 'Nie zapisano';

  @override
  String documentBlockHeading(int level) {
    return 'Nagłówek $level';
  }

  @override
  String get documentBlockCallout => 'Wyróżnienie';

  @override
  String get documentImagesFileType => 'Obrazy';

  @override
  String get documentIconFileText => 'Dokument';

  @override
  String get documentIconWorkflow => 'Przepływ';

  @override
  String get documentIconRocket => 'Start';

  @override
  String get documentIconLayers => 'Architektura';

  @override
  String get documentIconCode => 'Kod';

  @override
  String get documentIconTerminal => 'Terminal';

  @override
  String get documentIconCpu => 'Obliczenia';

  @override
  String get documentIconNetwork => 'Sieć';

  @override
  String get documentIconBug => 'Błąd';

  @override
  String get documentIconShield => 'Bezpieczeństwo';

  @override
  String get documentIconKeyRound => 'Klucze';

  @override
  String get documentIconCompass => 'Roadmap';

  @override
  String get documentIconBookMarked => 'Podręcznik';

  @override
  String get documentIconNotebookText => 'Notatki';

  @override
  String get documentIconLightbulb => 'Pomysł';

  @override
  String get documentIconSparkles => 'AI';

  @override
  String get documentIconBot => 'Agent';

  @override
  String get documentIconTarget => 'Cel';

  @override
  String get documentIconFlag => 'Kamień milowy';

  @override
  String get documentIconFlame => 'Popularne';

  @override
  String get documentIconTrophy => 'Sukces';

  @override
  String get documentIconUsers => 'Zespół';

  @override
  String get documentIconFolder => 'Kolekcja';

  @override
  String get documentIconGlobe => 'Publiczne';

  @override
  String get triggerEventReviewBecameStale => 'Przegląd stał się nieaktualny';

  @override
  String get triggerReviewBecameStaleHelp =>
      'Nowe commity unieważniły aktywny przegląd PR.';

  @override
  String get reviewSeverityCritical => 'Krytyczny';

  @override
  String get reviewSeverityMajor => 'Poważny';

  @override
  String get reviewSeverityMinor => 'Drobny';

  @override
  String get reviewSeverityTrivial => 'Trywialny';

  @override
  String get reviewSeverityInfo => 'Informacja';

  @override
  String get reviewVerdictShip => 'Zatwierdź';

  @override
  String get reviewVerdictHold => 'Wstrzymaj';

  @override
  String get reviewVerdictBlock => 'Blokuj';

  @override
  String get reviewSuggestedChange => 'Sugerowana zmiana';

  @override
  String get reviewFilters => 'Filtry';

  @override
  String get reviewClearFilters => 'Wyczyść';

  @override
  String get reviewFindingReply => 'Odpowiedz';

  @override
  String get settingsLabs => 'Labs';

  @override
  String get settingsLabsDescription =>
      'Funkcje, które możesz wypróbować, zanim zostaną ukończone. Każda z nich pokazuje, co dzieje się z Twoją pracą, gdy jest wyłączona.';

  @override
  String get settingsLabsEmptyTitle => 'Nie ma teraz nic do wypróbowania';

  @override
  String get settingsLabsEmptyDescription =>
      'Funkcja, która jest jeszcze testowana, pojawi się tutaj z własnym przełącznikiem. Wszystko w tej wersji jest już włączone dla wszystkich.';

  @override
  String get settingsLabsStageAlpha => 'Alfa';

  @override
  String get settingsLabsStageBeta => 'Beta';

  @override
  String get settingsMaintenance => 'Konserwacja';

  @override
  String get settingsMaintenanceDescription =>
      'Diagnostyka i prywatność, kopie zapasowe oraz build, na którym działa ten serwer.';

  @override
  String settingsChangedCount(int count) {
    return 'Zmienione: $count';
  }

  @override
  String get settingsRestoreDeviceDefaults =>
      'Przywróć domyślne ustawienia urządzenia';

  @override
  String get settingsRestoreDeviceDefaultsTitle =>
      'Przywrócić domyślne ustawienia urządzenia?';

  @override
  String get settingsRestoreDeviceDefaultsConfirm => 'Przywróć domyślne';

  @override
  String get settingsRestoreDeviceDefaultsNothing =>
      'Wszystkie ustawienia tutaj mają już wartości domyślne.';

  @override
  String get settingsDiagnosticsRestoreMessage =>
      'Sandboxing włączy się ponownie z automatycznie wybranym backendem, komputer nie będzie usypiał się podczas pracy agentów, a zapisywanie logów zostanie wyłączone. Raportowanie awarii i udostępnianie diffów pozostaną takie, jak je ustawiono. Zmieni się tylko to urządzenie.';

  @override
  String get desktopRestoreDefaultsMessage =>
      'Ikona w zasobniku systemowym znów będzie widoczna, zamknięcie okna nie zatrzyma aplikacji, a uruchomienie przy logowaniu otworzy okno. Ustawienie uruchamiania aplikacji przy logowaniu się nie zmieni. Zmieni się tylko to urządzenie.';

  @override
  String get settingsDesktopAppOnly => 'Dostępne w aplikacji desktopowej.';

  @override
  String get settingsAudioOutputNeedsLibmpv =>
      'Zainstaluj libmpv na tym komputerze i uruchom aplikację ponownie, aby wybrać, gdzie odtwarzany jest dźwięk.';

  @override
  String get settingsUpdatesComeWithSite =>
      'Przeglądarka uruchamia wersję serwowaną przez tę stronę, więc aktualizacje pojawiają się, gdy strona zostanie zaktualizowana.';

  @override
  String get newsfeedContentBlockingDesktopOnly =>
      'Blokowanie treści działa we wbudowanej przeglądarce aplikacji desktopowej.';

  @override
  String get newsfeedReaderUnavailableHere =>
      'Wbudowany czytnik nie jest tutaj dostępny. Artykuły otwierają się w przeglądarce.';

  @override
  String get newsfeedFilterListsNeedBlocking =>
      'Włącz blokowanie reklam i trackerów, aby używać list filtrów.';

  @override
  String get newsfeedTrustedSitesNeedBlocking =>
      'Włącz blokowanie reklam i trackerów, aby wybrać zaufane strony.';

  @override
  String get notificationsOffSoundReason =>
      'Włącz powiadomienia, aby wybrać dźwięk.';

  @override
  String get notificationsOffScheduleReason =>
      'Włącz powiadomienia, aby ustawić, kiedy będą docierać.';

  @override
  String get notificationsOffEventsReason =>
      'Włącz powiadomienia, aby wybrać zdarzenia, o których mają informować.';

  @override
  String notificationsMutedReposOfTotal(int muted, int total) {
    return 'Wyciszone: $muted z $total';
  }

  @override
  String get notificationsQuietHoursWindow => 'Godziny';

  @override
  String get notificationsQuietHoursWindowHint =>
      'Początek i koniec w formacie 24-godzinnym.';

  @override
  String get settingsMembersInviteAdminOnly =>
      'Tylko administrator przestrzeni roboczej może zapraszać członków.';

  @override
  String get accountPoolNeedsSecondAccount =>
      'Dodaj drugie konto, aby skonfigurować rotację.';

  @override
  String get settingsSandboxBackendNeedsSandboxing =>
      'Włącz sandboxing, aby wybrać backend.';

  @override
  String get settingsPreviewSampleHeading => 'Pull request gotowy do review';

  @override
  String get settingsPreviewSampleBody =>
      'Dwa agenty zakończyły zmiany, a wszystkie sprawdzenia przeszły.';

  @override
  String get settingsPreviewSampleCaption =>
      'Oczekiwanie na jednego recenzenta';

  @override
  String get settingsSearchHint => 'Szukaj w ustawieniach';

  @override
  String settingsSearchNoResults(String query) {
    return 'Żadne ustawienie nie pasuje do „$query”.';
  }

  @override
  String get settingsSearchClear => 'Wyczyść wyszukiwanie';

  @override
  String get scmMenuPull => 'Pull';

  @override
  String get scmMenuPush => 'Push';

  @override
  String get scmMenuFetch => 'Fetch';

  @override
  String get scmMenuCommitStaged => 'Commit zmian w poczekalni';

  @override
  String get scmMenuCommitAll => 'Commit wszystkich zmian';

  @override
  String get scmMenuUndoLastCommit => 'Cofnij ostatni commit';

  @override
  String get scmMenuAmend => 'Popraw ostatni commit';

  @override
  String get scmMenuAmendStaged =>
      'Popraw ostatni commit o zmiany w poczekalni';

  @override
  String get scmMenuAmendAll => 'Popraw ostatni commit o wszystkie zmiany';

  @override
  String get scmMenuCopyPatch => 'Kopiuj jako patch';

  @override
  String get scmMenuPullPush => 'Pull, push';

  @override
  String get scmMenuSync => 'Synchronizuj';

  @override
  String get scmMenuPullRebase => 'Pull (rebase)';

  @override
  String get scmMenuFetchPrune => 'Fetch (prune)';

  @override
  String get scmMenuBranch => 'Gałąź';

  @override
  String get scmMenuMerge => 'Scal…';

  @override
  String get scmMenuRebase => 'Rebase…';

  @override
  String get scmMenuCreate => 'Utwórz…';

  @override
  String get scmMenuRename => 'Zmień nazwę…';

  @override
  String get scmMenuDelete => 'Usuń…';

  @override
  String get scmMenuDeleteRemote => 'Usuń ze zdalnego…';

  @override
  String get scmMenuStash => 'Stash';

  @override
  String get scmMenuStashUntracked => 'Stash (z nieśledzonymi)';

  @override
  String get scmMenuStashStaged => 'Stash zmian w poczekalni';

  @override
  String get scmMenuStashApplyLatest => 'Zastosuj najnowszy';

  @override
  String get scmMenuStashApply => 'Zastosuj…';

  @override
  String get scmMenuStashPopLatest => 'Pop najnowszego';

  @override
  String get scmMenuStashPop => 'Pop…';

  @override
  String get scmMenuStashDrop => 'Drop…';

  @override
  String get scmMenuStashDropAll => 'Drop wszystkich…';

  @override
  String get scmPickMergeBranch => 'Wybierz gałąź do scalenia';

  @override
  String get scmPickRebaseBranch => 'Wybierz gałąź, do której zrobić rebase';

  @override
  String get scmRenameBranchTitle => 'Zmień nazwę gałęzi';

  @override
  String get scmPickDeleteBranch => 'Wybierz gałąź do usunięcia';

  @override
  String get scmPickDeleteRemoteBranch => 'Wybierz gałąź zdalną do usunięcia';

  @override
  String get scmCreateTagTitle => 'Utwórz tag';

  @override
  String get scmTagName => 'Nazwa tagu';

  @override
  String get scmTagMessage => 'Wiadomość (opcjonalnie)';

  @override
  String get scmPickDeleteTag => 'Wybierz tag do usunięcia';

  @override
  String get scmPickDeleteRemoteTag => 'Wybierz tag do usunięcia na zdalnym';

  @override
  String get scmPickStashApply => 'Wybierz stash do zastosowania';

  @override
  String get scmPickStashPop => 'Wybierz stash do pop';

  @override
  String get scmPickStashDrop => 'Wybierz stash do drop';

  @override
  String get scmNoStashes => 'Brak stashy';

  @override
  String get scmNothingToPick => 'Brak pozycji do wyboru';

  @override
  String get scmDeleteUnmergedTitle => 'Usunąć niescaloną gałąź?';

  @override
  String scmDeleteUnmergedBody(String branch) {
    return '⁨$branch⁩ ma commity, których nie ma na żadnej innej gałęzi. Usunięcie ich zgubi.';
  }

  @override
  String get scmDeleteRemoteBranchTitle => 'Usunąć gałąź na zdalnym?';

  @override
  String scmDeleteRemoteBranchBody(String branch) {
    return '⁨$branch⁩ zostanie usunięta ze zdalnego dla wszystkich.';
  }

  @override
  String get scmDeleteRemoteTagTitle => 'Usunąć tag na zdalnym?';

  @override
  String scmDeleteRemoteTagBody(String tag) {
    return '⁨$tag⁩ zostanie usunięty ze zdalnego dla wszystkich.';
  }

  @override
  String get scmDropStashTitle => 'Usunąć stash?';

  @override
  String get scmDropStashBody => 'Zmiany w tym stashu zostaną utracone.';

  @override
  String get scmDropAllStashesTitle => 'Usunąć wszystkie stashe?';

  @override
  String get scmDropAllStashesBody =>
      'Zmiany we wszystkich stashach tej kopii roboczej zostaną utracone.';

  @override
  String get scmDrop => 'Usuń';

  @override
  String get scmPulled => 'Pobrano zmiany';

  @override
  String get scmUpToDate => 'Już aktualne';

  @override
  String get scmPullFailed => 'Pull nie powiódł się';

  @override
  String get scmFetched => 'Pobrano';

  @override
  String get scmCommitUndone => 'Cofnięto ostatni commit';

  @override
  String scmMerged(String ref) {
    return 'Scalono ⁨$ref⁩';
  }

  @override
  String scmRebased(String ref) {
    return 'Zrobiono rebase na ⁨$ref⁩';
  }

  @override
  String scmBranchRenamed(String branch) {
    return 'Zmieniono nazwę na ⁨$branch⁩';
  }

  @override
  String scmBranchDeleted(String branch) {
    return 'Usunięto ⁨$branch⁩';
  }

  @override
  String scmRemoteBranchDeleted(String branch) {
    return 'Usunięto ⁨$branch⁩ na zdalnym';
  }

  @override
  String scmTagCreated(String tag) {
    return 'Utworzono tag ⁨$tag⁩';
  }

  @override
  String scmTagDeleted(String tag) {
    return 'Usunięto tag ⁨$tag⁩';
  }

  @override
  String scmRemoteTagDeleted(String tag) {
    return 'Usunięto tag ⁨$tag⁩ na zdalnym';
  }

  @override
  String get scmStashed => 'Zrobiono stash';

  @override
  String get scmStashApplied => 'Stash zastosowany';

  @override
  String get scmStashDropped => 'Stash usunięty';

  @override
  String get scmStashesDropped => 'Wszystkie stashe usunięte';

  @override
  String get scmStashConflict =>
      'Zastosowano z konfliktami. Rozwiąż je w plikach. Stash został zachowany.';

  @override
  String get scmCommitMessageNeeded => 'Najpierw wpisz wiadomość commita';

  @override
  String get scmNoPatch => 'Brak zmian do skopiowania';

  @override
  String get scmActionFailed => 'Git nie mógł tego wykonać';

  @override
  String get scmRefusalNoWorktree =>
      'Ta space nie ma kopii roboczej repozytorium';

  @override
  String get scmRefusalDetached => 'Najpierw przełącz się na gałąź';

  @override
  String get scmRefusalInvalidName => 'Ta nazwa jest nieprawidłowa';

  @override
  String get scmRefusalUnknownRef => 'Już nie istnieje';

  @override
  String get scmRefusalExists => 'Ta nazwa jest już zajęta';

  @override
  String get scmRefusalDirty => 'Najpierw zrób commit lub odrzuć zmiany';

  @override
  String get scmRefusalConflict =>
      'Doszłoby do konfliktu, więc nic nie zmieniono';

  @override
  String get scmRefusalNothingToUndo =>
      'Nie ma wcześniejszego commita, do którego można wrócić';

  @override
  String get scmRefusalCurrentBranch => 'Najpierw przełącz się na inną gałąź';

  @override
  String get scmRefusalNotMerged => 'Gałąź ma niescalone commity';

  @override
  String get scmRefusalDefaultBranch =>
      'Domyślnej gałęzi nie można tutaj usunąć';

  @override
  String get scmRefusalStackLayer => 'Ta gałąź jest częścią stosu';

  @override
  String get scmRefusalNothingToStash => 'Brak zmian do odłożenia w stash';

  @override
  String get scmRefusalSharedStash =>
      'Stashe nie są dostępne w tej kopii roboczej';

  @override
  String get scmRefusalTooLarge => 'Zmiany są za duże, aby je skopiować';
}
