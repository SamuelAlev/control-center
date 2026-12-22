// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hungarian (`hu`).
class AppLocalizationsHu extends AppLocalizations {
  AppLocalizationsHu([String locale = 'hu']) : super(locale);

  @override
  String get appTitle => 'Control Center';

  @override
  String get back => 'Vissza';

  @override
  String get cancel => 'Mégse';

  @override
  String get retry => 'Újrapróbálás';

  @override
  String get tryAgain => 'Próbálja újra';

  @override
  String get settings => 'Beállítások';

  @override
  String get refresh => 'Frissítés';

  @override
  String get approve => 'Jóváhagyás';

  @override
  String get deny => 'Tiltás';

  @override
  String get continueLabel => 'Folytatás';

  @override
  String get agentQuestionHeader => 'Kérdés Önhöz';

  @override
  String get agentQuestionAnsweredLabel => 'Megválaszolva';

  @override
  String get agentQuestionSkip => 'Kihagyás';

  @override
  String get agentQuestionSkippedLabel => 'Kihagyva';

  @override
  String get agentQuestionFreeformHint => 'Írja be a válaszát…';

  @override
  String get agentApprovalRequired => 'Jóváhagyás szükséges';

  @override
  String get copyCommand => 'Parancs másolása';

  @override
  String get approveAndRemember => 'Jóváhagyás 8 órára';

  @override
  String get decline => 'Elutasítás';

  @override
  String get confirm => 'Megerősítés';

  @override
  String get send => 'Küldés';

  @override
  String get close => 'Bezárás';

  @override
  String get expand => 'Kinyitás';

  @override
  String get zoomIn => 'Nagyítás';

  @override
  String get zoomOut => 'Kicsinyítés';

  @override
  String get resetZoom => 'Nagyítás visszaállítása';

  @override
  String get scanQrPrompt =>
      'Olvassa be a QR-kódot a Control Centerben, hogy párosítsa ezt a telefont.';

  @override
  String get scanQrHelp =>
      'Nyissa meg a kamerát, és irányítsa a Control Centerben megjelenő QR-kódra. Ez a telefon közvetlenül, privát kapcsolaton csatlakozik.';

  @override
  String get connectingToMac => 'Csatlakozás a Control Centerhez…';

  @override
  String get connectingDetail =>
      'Biztonságos, közvetlen kapcsolat létrehozása.';

  @override
  String get identityChangedTitle => 'A szerver identitása megváltozott';

  @override
  String get identityChangedBody =>
      'Ez a szerver már nem egyezik a párosításkor mentett identitással. Ez azt jelentheti, hogy a szervert újratelepítették — vagy hogy valami közbeékelődik a kapcsolatba. Biztonságból ez az eszköz nem csatlakozik. Távolítsa el a párosítást, majd olvasson be egy új QR-kódot a Control Centerben az újbóli párosításhoz.';

  @override
  String get removePairing => 'Párosítás eltávolítása';

  @override
  String get couldntConnect => 'Nem sikerült csatlakozni';

  @override
  String get pendingPairingTitle => 'Csatlakozik ehhez a szerverhez?';

  @override
  String get pendingPairingBody =>
      'Egy link azt kérte a Control Centertől, hogy párosodjon ezzel a szerverrel. Csak akkor folytassa, ha Ön indította.';

  @override
  String get connect => 'Csatlakozás';

  @override
  String get failureNotPaired =>
      'Nincs párosítva — olvassa be a QR-kódot a Control Centerben';

  @override
  String get failureUnreachable =>
      'A szerver egyik úton sem érhető el — ellenőrizze, hogy fut-e, vagy próbálja ugyanazon a hálózaton';

  @override
  String get failureIdentityChanged =>
      'A szerver identitása megváltozott — ha újratelepítették, párosítsa újra ezt az eszközt';

  @override
  String get failureAuthRejected =>
      'A szerver elutasította ezt az eszközt — párosítsa újra a Control Centerben';

  @override
  String get failureUnknown =>
      'Nem sikerült csatlakozni — koppintson az újrapróbáláshoz';

  @override
  String get statusConnected => 'Csatlakoztatva';

  @override
  String get statusConnecting => 'Csatlakozás';

  @override
  String get statusOffline => 'Offline';

  @override
  String get statusIdentityMismatch => 'Identitáseltérés';

  @override
  String get statusNotPaired => 'Nincs párosítva';

  @override
  String get statusConfirmPairing => 'Párosítás megerősítése';

  @override
  String get connectionFailed => 'A kapcsolat sikertelen';

  @override
  String get identityMismatchBanner =>
      'A szerver identitása megváltozott — a kapcsolat leállt. Párosítsa újra ezt az eszközt a folytatáshoz.';

  @override
  String get tabInbox => 'Beérkezett';

  @override
  String get tabTickets => 'Jegyek';

  @override
  String get tabChat => 'Csevegés';

  @override
  String get tabPrs => 'PRs';

  @override
  String get tabCalendar => 'Naptár';

  @override
  String get tabNews => 'Hírek';

  @override
  String tabWaitingCount(String label, int count) {
    return '$label, $count várakozik';
  }

  @override
  String get updateAvailable => 'Új Control Center érhető el';

  @override
  String get appearance => 'Megjelenés';

  @override
  String get language => 'Nyelv';

  @override
  String get device => 'Eszköz';

  @override
  String get themeSystem => 'Rendszer';

  @override
  String get themeLight => 'Világos';

  @override
  String get themeDark => 'Sötét';

  @override
  String get languageSystem => 'Rendszer';

  @override
  String get disconnectTapAgain =>
      'Koppintson újra, hogy leválassza ezt az eszközt a Control Centerről';

  @override
  String get disconnectDevice => 'Eszköz leválasztása';

  @override
  String get disconnect => 'Leválasztás';

  @override
  String get chooseWorkspace => 'Munkaterület kiválasztása';

  @override
  String get workspaces => 'Munkaterületek';

  @override
  String get workspacesLoadFailed =>
      'Nem sikerült betölteni a munkaterületeket';

  @override
  String get noWorkspacesYet => 'Még nincsenek munkaterületek';

  @override
  String selectWorkspace(String name) {
    return '$name kiválasztása';
  }

  @override
  String get inboxLoadFailed => 'Nem sikerült betölteni a beérkezettet';

  @override
  String get allCaughtUp => 'Minden elolvasva';

  @override
  String get inboxNothingWaiting =>
      'Semmi sincs blokkolva, és egyetlen pull request sem vár Önre.';

  @override
  String get blocked => 'Blokkolva';

  @override
  String get sectionNeedsYourReview => 'Az Ön átnézésére van szükség';

  @override
  String get sectionReturnedToYou => 'Visszaküldve Önnek';

  @override
  String get sectionApprovedAndReady => 'Jóváhagyva és kész';

  @override
  String get sectionYourDrafts => 'Az Ön piszkozatai';

  @override
  String get sectionWaitingForReviewers => 'Átnézőkre vár';

  @override
  String get sectionMergingAndMerged => 'Összefésülés és nemrég összefésülve';

  @override
  String get sectionWaitingForAuthor => 'Szerzőre vár';

  @override
  String waitingAgo(String ago) {
    return 'vár $ago';
  }

  @override
  String get openConversation => 'Beszélgetés megnyitása';

  @override
  String get calendarLoadFailed => 'Nem sikerült betölteni a naptárat';

  @override
  String get nothingScheduled => 'Nincs ütemezve semmi';

  @override
  String get calendarEmptyDescription =>
      'A csatlakoztatott naptárak eseményei itt jelennek meg.';

  @override
  String get agenda => 'Napirend';

  @override
  String get syncCalendarsNow => 'Naptárak szinkronizálása most';

  @override
  String get event => 'Esemény';

  @override
  String get eventNotFound => 'Az esemény nem található';

  @override
  String get eventNotFoundDescription =>
      'Lehet, hogy a napirend ablakán kívül esik, vagy forrásoldalon törölték.';

  @override
  String get joinMeeting => 'Csatlakozás a megbeszéléshez';

  @override
  String attendeesCount(int count) {
    return 'Résztvevők ($count)';
  }

  @override
  String get details => 'Részletek';

  @override
  String get allDay => 'Egész nap';

  @override
  String get happeningNow => 'Most zajlik';

  @override
  String inDuration(String duration) {
    return '$duration múlva';
  }

  @override
  String eventTimeRange(String start, String end, String duration) {
    return '$start – $end · $duration';
  }

  @override
  String upNextSemantic(String lead, String title) {
    return '$lead: $title';
  }

  @override
  String get attendeeAccepted => 'elfogadva';

  @override
  String get attendeeDeclined => 'elutasítva';

  @override
  String get attendeeMaybe => 'talán';

  @override
  String get attendeeNoReply => 'nincs válasz';

  @override
  String get organizer => 'szervező';

  @override
  String get calendarNoAccounts =>
      'Ehhez a munkaterülethez nincs csatlakoztatott naptár. Csatlakoztasson egyet az asztali alkalmazásból — a bejelentkezés a tokent a szerveren tárolja.';

  @override
  String get calendarReauthNeeded =>
      'Egy naptárfiókot újra kell csatlakoztatni — a lentiek elavultak lehetnek. Csatlakoztassa újra az asztali alkalmazásból.';

  @override
  String get spacesLoadFailed => 'Nem sikerült betölteni a tereket';

  @override
  String get noSpaces => 'Nincsenek terek';

  @override
  String get spacesEmptyDescription => 'A munkaterület terei itt jelennek meg.';

  @override
  String get newSpaceFolder => 'Új mappa';

  @override
  String get folderName => 'Mappa neve';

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
  String get create => 'Létrehozás';

  @override
  String get otherSpaces => 'Egyéb terek';

  @override
  String get folderUpdateFailed => 'Nem sikerült frissíteni a mappákat';

  @override
  String get thread => 'Szál';

  @override
  String get agentWorking => 'Az ügynök dolgozik';

  @override
  String get messagesLoadFailed => 'Nem sikerült betölteni az üzeneteket';

  @override
  String get noMessagesYet => 'Még nincsenek üzenetek';

  @override
  String get noMessagesDescription =>
      'Küldjön üzenetet a beszélgetés indításához.';

  @override
  String get agentResponding => 'Az ügynök válaszol';

  @override
  String get agentFinished => 'Az ügynök befejezte';

  @override
  String attachmentsTooLarge(int count, String names) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$names túl nagy ahhoz, hogy innen küldje.',
      one: '$names túl nagy ahhoz, hogy innen küldje.',
    );
    return '$_temp0';
  }

  @override
  String get teammate => 'Csapattárs';

  @override
  String get systemSender => 'Rendszer';

  @override
  String get agent => 'Ügynök';

  @override
  String get attachFile => 'Fájl csatolása';

  @override
  String get messageHint => 'Üzenet';

  @override
  String get articlesLoadFailed => 'Nem sikerült betölteni a cikkeket';

  @override
  String get noArticles => 'Nincsenek cikkek';

  @override
  String get articlesEmptyDescription =>
      'Az új cikkek a hírfolyamok frissülésekor jelennek meg itt.';

  @override
  String get unread => 'Olvasatlan';

  @override
  String get allFeeds => 'Minden hírfolyam';

  @override
  String get save => 'Mentés';

  @override
  String get unsave => 'Mentés visszavonása';

  @override
  String get readFullArticle => 'Teljes cikk olvasása';

  @override
  String get ticketsLoadFailed => 'Nem sikerült betölteni a jegyeket';

  @override
  String get noTickets => 'Nincsenek jegyek';

  @override
  String get ticketsEmptyDescription =>
      'A munkaterület jegyei itt jelennek meg.';

  @override
  String get all => 'Mind';

  @override
  String get ticket => 'Jegy';

  @override
  String get ticketLoadFailed => 'Nem sikerült betölteni a jegyet';

  @override
  String assignedTo(String name) {
    return 'Hozzárendelve: $name';
  }

  @override
  String get openInBrowser => 'Megnyitás böngészőben';

  @override
  String get status => 'Állapot';

  @override
  String get assign => 'Hozzárendelés';

  @override
  String get reassign => 'Újra-hozzárendelés';

  @override
  String get statusOpen => 'Nyitott';

  @override
  String get statusInProgress => 'Folyamatban';

  @override
  String get statusBlocked => 'Blokkolva';

  @override
  String get statusInReview => 'Átnézés alatt';

  @override
  String get statusDone => 'Kész';

  @override
  String get statusBacklog => 'Backlog';

  @override
  String get lensNeedsMe => 'Rám vár';

  @override
  String get lensMine => 'Saját';

  @override
  String get prsLoadFailed => 'Nem sikerült betölteni a pull requesteket';

  @override
  String get noOpenPullRequests => 'Nincsenek nyitott pull requestek';

  @override
  String get nothingWaitingOnReview => 'Semmi sem vár az átnézésére';

  @override
  String get noOwnOpenPullRequests => 'Nincs nyitott pull requestje';

  @override
  String get nothingBlocked => 'Semmi sincs blokkolva';

  @override
  String get prsEmptyDescription =>
      'A munkaterület repóinak pull requestjei itt jelennek meg.';

  @override
  String get refreshPullRequests => 'Pull requestek frissítése';

  @override
  String get noForgeConnected =>
      'A szerveren nincs csatlakoztatott forge, ezért nem lehet pull requesteket lekérni. Csatlakoztasson egyet az asztali alkalmazásból.';

  @override
  String get draft => 'Piszkozat';

  @override
  String get merged => 'Összefésülve';

  @override
  String get closed => 'Lezárva';

  @override
  String get open => 'Nyitott';

  @override
  String get approved => 'Jóváhagyva';

  @override
  String get changesRequested => 'Módosítást kértek';

  @override
  String get reviewRequired => 'Átnézés szükséges';

  @override
  String get checksPassing => 'Ellenőrzések rendben';

  @override
  String get checksFailing => 'Ellenőrzések sikertelenek';

  @override
  String get checksRunning => 'Ellenőrzések futnak';

  @override
  String prSemanticLabel(String title, String status) {
    return '$title, $status';
  }

  @override
  String get pullRequest => 'Pull request';

  @override
  String get prLoadFailed => 'Nem sikerült betölteni ezt a pull requestet';

  @override
  String get openOnForge => 'Megnyitás a forge-on';

  @override
  String get requestChangesNeedsComment =>
      'Adjon megjegyzést, amely elmagyarázza, mit kell változtatni.';

  @override
  String get conversation => 'Beszélgetés';

  @override
  String get files => 'Fájlok';

  @override
  String get checks => 'Ellenőrzések';

  @override
  String labelWithCount(String label, int count) {
    return '$label ($count)';
  }

  @override
  String filesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fájl',
      one: '1 fájl',
    );
    return '$_temp0';
  }

  @override
  String commitsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count commit',
      one: '1 commit',
    );
    return '$_temp0';
  }

  @override
  String get conflicts => 'Ütközések';

  @override
  String get reviewers => 'Átnézők';

  @override
  String get noDescriptionNoComments =>
      'Még nincs leírás és nincsenek megjegyzések.';

  @override
  String get noChangedFiles => 'Nincsenek módosított fájlok.';

  @override
  String get noChecksReported =>
      'A head commithoz nem jelentettek ellenőrzéseket.';

  @override
  String get reviewCommentHint => 'Hagyjon átnézési megjegyzést…';

  @override
  String get comment => 'Megjegyzés';

  @override
  String get commentPosted => 'Megjegyzés közzétéve';

  @override
  String get request => 'Kérés';

  @override
  String get squashAndMerge => 'Squash és összefésülés';

  @override
  String noActionsAvailable(String status) {
    return '$status — nincs elérhető művelet.';
  }

  @override
  String get reviewApproved => 'jóváhagyta';

  @override
  String get reviewRequestedChanges => 'módosítást kért';

  @override
  String get reviewCommented => 'átnézte';

  @override
  String get reviewPending => 'függőben';

  @override
  String get unknownAuthor => 'ismeretlen';

  @override
  String get githubBotAccount => 'Bot';

  @override
  String hideDiffFor(String file) {
    return '$file diffjének elrejtése';
  }

  @override
  String showDiffFor(String file) {
    return '$file diffjének megjelenítése';
  }

  @override
  String get checkRunning => 'fut';

  @override
  String get checkPassed => 'sikeres';

  @override
  String get checkFailed => 'sikertelen';

  @override
  String get checkCancelled => 'törölve';

  @override
  String get checkSkipped => 'kihagyva';

  @override
  String labelWithDuration(String label, String duration) {
    return '$label · $duration';
  }

  @override
  String checkSemanticLabel(String name, String state) {
    return '$name, $state';
  }

  @override
  String get noTextDiff =>
      'Ehhez a fájlhoz nincs szöveges diff — bináris, vagy túl nagy ahhoz, hogy a forge visszaadja.';

  @override
  String showRemainingLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'A maradék $count sor megjelenítése',
      one: 'A maradék sor megjelenítése',
    );
    return '$_temp0';
  }

  @override
  String unchangedLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count változatlan sor',
      one: '1 változatlan sor',
    );
    return '$_temp0';
  }

  @override
  String get jumpToLatest => 'Ugrás a legújabbra';

  @override
  String get streaming => 'Streamelés';

  @override
  String get working => 'Dolgozik';

  @override
  String get input => 'Bemenet';

  @override
  String get output => 'Kimenet';

  @override
  String get now => 'most';

  @override
  String agoMinutes(int count) {
    return '${count}m';
  }

  @override
  String agoHours(int count) {
    return '${count}h';
  }

  @override
  String agoDays(int count) {
    return '${count}d';
  }

  @override
  String get today => 'Ma';

  @override
  String get tomorrow => 'Holnap';

  @override
  String get yesterday => 'Tegnap';

  @override
  String durationMinutes(int count) {
    return '${count}m';
  }

  @override
  String durationHours(int count) {
    return '${count}h';
  }

  @override
  String durationHoursMinutes(int hours, int minutes) {
    return '${hours}h ${minutes}m';
  }

  @override
  String get mobileConversations => 'Beszélgetések';

  @override
  String get mobileNewConversation => 'Új beszélgetés';

  @override
  String get mobileConversationName => 'Beszélgetés neve';

  @override
  String get mobileRename => 'Átnevezés';

  @override
  String get mobileManageSpace => 'Tér kezelése';

  @override
  String get mobileArchived => 'Archiválva';

  @override
  String get mobileSearchMessages => 'Keresés a tér összes üzenetében';

  @override
  String get mobileSearch => 'Keresés';

  @override
  String get mobileNoResults => 'Nincs találat';

  @override
  String get mobileReopen => 'Újranyitás';

  @override
  String get mobileArchive => 'Archiválás';

  @override
  String get mobileProgress => 'Haladás és kontextus';

  @override
  String get mobileReadFailed =>
      'Nem sikerült olvasottként megjelölni a beszélgetést';

  @override
  String get mobileSendFailed =>
      'Az üzenet nem ment el. A piszkozat megmaradt.';

  @override
  String get sentAttachmentUnavailable => 'A melléklet nem elérhető';

  @override
  String get sentAttachmentLoadFailed => 'Nem sikerült betölteni a mellékletet';

  @override
  String get mobileActionFailed => 'A művelet sikertelen';

  @override
  String get mobileRemove => 'Eltávolítás';

  @override
  String get mobileLinkedMessage => 'Hivatkozott üzenet';

  @override
  String get mobileOlderMessages => 'Régebbi üzenetek';

  @override
  String get mobileMessageActions => 'Üzenetműveletek';

  @override
  String get mobileOpenThread => 'Szál megnyitása';

  @override
  String get mobileCopyLink => 'Hivatkozás másolása';

  @override
  String get mobileStopRun => 'Futtatás leállítása';

  @override
  String get mobileStopRunConfirm =>
      'Leállítja az ügynök futtatását? Az eddig elvégzett munka megmarad.';

  @override
  String get mobileControlUnsupported =>
      'Ez a futtatás befejeződött, vagy nem támogatja ezt a vezérlést.';

  @override
  String get mobilePauseRequested =>
      'Szüneteltetés kérése a következő forduló végén';

  @override
  String get mobileResumed => 'Futtatás folytatva';

  @override
  String get mobileStopRequested => 'Leállítás kérve';

  @override
  String get mobileQueuedMessages => 'Várólistás üzenetek';

  @override
  String get mobilePauseRun => 'Szüneteltetés a következő forduló után';

  @override
  String get mobileResumeRun => 'Folytatás';

  @override
  String get mobileEditQueued => 'Várólistás üzenet szerkesztése';

  @override
  String get mobileSteerNow => 'Irányítás most';

  @override
  String get mobileMoveUp => 'Mozgatás fel';

  @override
  String get mobileMoveDown => 'Mozgatás le';

  @override
  String get mobileQueueChanged =>
      'A várólista megváltozott, vagy ez a futtatás nem fogad élő irányítást. Frissítsen, és próbálja újra.';

  @override
  String get mobileActivity => 'Tevékenység';

  @override
  String get mobilePermissions => 'Engedélyek és napló';

  @override
  String get mobileGoals => 'Felügyelt célok';

  @override
  String get mobileCredentials => 'Kapcsolatok és hitelesítő adatok';

  @override
  String get mobileWorkspaceUnavailable =>
      'Ez a munkaterület nem érhető el, vagy már nincs hozzáférése.';

  @override
  String get mobilePrReviewThreads => 'Átnézési szálak';

  @override
  String get mobilePrThreadsLoadFailed =>
      'Nem sikerült betölteni az átnézési szálakat';

  @override
  String get mobilePrNoReviewThreads => 'Még nincsenek sorközi átnézési szálak';

  @override
  String get mobilePrCommentPermissionDenied =>
      'Nincs jogosultsága hozzászólni ehhez a tárolóhoz.';

  @override
  String get mobilePrPermissionChecking =>
      'Hozzászólási jogosultság ellenőrzése…';

  @override
  String get mobilePrPermissionLoadFailed =>
      'Nem sikerült ellenőrizni a hozzászólási jogosultságot. Próbálja újra.';

  @override
  String mobilePrThreadLine(String side, String line) {
    return '$side oldal, $line. sor';
  }

  @override
  String get mobilePrOriginalSide => 'Eredeti';

  @override
  String get mobilePrSelectCommentLine => 'Válasszon sort a hozzászóláshoz';

  @override
  String get mobilePrUpdatedSide => 'Frissítve';

  @override
  String get mobilePrThreadResolved => 'Megoldva';

  @override
  String get mobilePrReplyHint => 'Válasz írása…';

  @override
  String get mobilePrCommentRequired => 'Küldés előtt írjon hozzászólást.';

  @override
  String get mobilePrReply => 'Válasz';

  @override
  String get mobilePrReopenThread => 'Szál újranyitása';

  @override
  String get mobilePrResolveThread => 'Szál lezárása';

  @override
  String get mobilePrResolvePermissionDenied =>
      'Csak a pull request szerzője vagy írási jogosultsággal rendelkező személy zárhatja le ezt a szálat.';

  @override
  String mobilePrCommentOnLine(String side, String line) {
    return 'Hozzászólás: $side oldal, $line. sor';
  }

  @override
  String get mobilePrInlineCommentHint => 'Sorközi hozzászólás írása…';

  @override
  String get mobilePrPostInlineComment => 'Hozzászólás küldése';

  @override
  String get mobilePrCommentUnavailable =>
      'Ehhez a pull requesthez nem lehet sorközi hozzászólást írni.';

  @override
  String get mobilePrPatchUnavailable =>
      'A szolgáltató nem adott szöveges javítást ehhez a fájlhoz.';

  @override
  String get mobilePrNoPatchForFile => 'A fájl javítása nem érhető el.';

  @override
  String get mobileTicketNew => 'Új jegy';

  @override
  String get mobileTicketCreate => 'Jegy létrehozása';

  @override
  String get mobileTicketEdit => 'Jegy szerkesztése';

  @override
  String get mobileTicketTitle => 'Cím';

  @override
  String get mobileTicketTitleRequired => 'A jegy mentéséhez adjon meg címet.';

  @override
  String get mobileTicketDescription => 'Leírás';

  @override
  String get mobileTicketMarkdownHint => 'Részletek hozzáadása Markdownban';

  @override
  String get mobileTicketPriority => 'Prioritás';

  @override
  String get mobileTicketPriorityNone => 'Nincs prioritás';

  @override
  String get mobileTicketPriorityUrgent => 'Sürgős';

  @override
  String get mobileTicketPriorityHigh => 'Magas';

  @override
  String get mobileTicketPriorityMedium => 'Közepes';

  @override
  String get mobileTicketPriorityLow => 'Alacsony';

  @override
  String get mobileTicketLabels => 'Címkék';

  @override
  String get mobileTicketLabelsHint => 'Soronként egy címke';

  @override
  String get mobileTicketLabelsHelp => 'Minden címkét külön sorba írjon.';

  @override
  String mobileTicketWorkspaceProvider(String provider) {
    return 'Rögzítve itt: $provider';
  }

  @override
  String get mobileTicketProviderLocal => 'Control Center';

  @override
  String get mobileTicketUnassigned => 'Nincs hozzárendelve';

  @override
  String get mobileTicketAssignedFilter => 'Hozzárendelve';

  @override
  String get mobileTicketSearch => 'Jegyek keresése';

  @override
  String get mobileTicketSearchHint =>
      'Cím, azonosító, leírás, címke vagy felelős';

  @override
  String get mobileTicketClearSearch => 'Jegykeresés törlése';

  @override
  String get mobileTicketNoMatches => 'Nincs megfelelő jegy';

  @override
  String get mobileTicketAdjustFilters =>
      'Próbáljon másik keresést, vagy módosítsa a szűrőket.';

  @override
  String get mobileTicketClearFilters => 'Szűrők törlése';

  @override
  String get mobileTicketNotFound => 'A jegy nem található';

  @override
  String get mobileTicketNotFoundDescription =>
      'Lehet, hogy a jegyet törölték, vagy áthelyezték ebből a munkaterületből.';

  @override
  String get mobileTicketWorkspaceChanged =>
      'A munkaterület megváltozott. Mentés előtt térjen vissza az aktuális munkaterülethez.';

  @override
  String get mobileTicketOpenLinkedSpace => 'Kapcsolódó tér megnyitása';

  @override
  String get mobileTicketReadOnly =>
      'A jegyek módosításához munkaterületi tagság szükséges.';

  @override
  String get permissionTitle => 'Engedélyek';

  @override
  String get permissionWorkspaceFailed =>
      'Nem sikerült betölteni a munkaterületet';

  @override
  String get permissionNoWorkspace =>
      'Válasszon munkaterületet az engedélyek megtekintéséhez.';

  @override
  String get permissionLoading => 'Engedélyek betöltése…';

  @override
  String get permissionScopeDescription =>
      'Nézze meg, hogyan dőlnek el a műveletek ezen a szinten. A munkaterületi szabályokat az ügynökök és terek örökölhetik.';

  @override
  String get permissionScope => 'Szabály hatóköre';

  @override
  String get permissionWorkspaceScope => 'Munkaterület';

  @override
  String get permissionSpaceScope => 'Tér';

  @override
  String get permissionTargetsFailed =>
      'Nem sikerült betölteni a hatókör célpontjait';

  @override
  String get permissionNoTargets => 'Ezen a szinten nincs elérhető célpont.';

  @override
  String get permissionRoleFailed =>
      'Nem sikerült megerősíteni a munkaterületi szerepkörét';

  @override
  String get permissionMemberRequired =>
      'A szabályok megtekintéséhez munkaterületi tagság szükséges.';

  @override
  String get permissionRulesFailed => 'Nem sikerült betölteni a szabályokat';

  @override
  String get permissionAuditAdminOnly =>
      'A jogosultsági előzményeket csak a munkaterület adminisztrátorai láthatják.';

  @override
  String get permissionAllow => 'Engedélyezés';

  @override
  String get permissionAsk => 'Előbb kérdezzen';

  @override
  String get permissionDeny => 'Tiltás';

  @override
  String get permissionFileDelete => 'Fájlok törlése';

  @override
  String get permissionFileWriteOutsideWorktree => 'Írás a munkafán kívül';

  @override
  String get permissionGitCommit => 'Módosítások commitolása';

  @override
  String get permissionGitPush => 'Commitok feltöltése';

  @override
  String get permissionPrCreate => 'Pull requestek létrehozása';

  @override
  String get permissionPrPublish => 'Pull requestek frissítése vagy egyesítése';

  @override
  String get permissionVendorSyncWrite => 'Szolgáltatói szinkron írása';

  @override
  String get permissionNetworkEgress => 'Hálózati hozzáférés';

  @override
  String get permissionSecretAccess => 'Titkos adatok elérése';

  @override
  String get permissionPackageInstall => 'Csomagok telepítése';

  @override
  String get permissionProcessSpawn => 'Folyamatok indítása';

  @override
  String get permissionWorkspaceMutation => 'Munkaterület módosítása';

  @override
  String get permissionEnclosureControl => 'Elkülönített környezet vezérlése';

  @override
  String get permissionChangeFailed => 'Nem sikerült módosítani a szabályt';

  @override
  String get permissionEffectiveDescription =>
      'Ezen a szinten műveleti argumentumok nélkül érvényes. Az alábbi feltételes engedélyek csak az egyező kérésekre vonatkoznak; a végső döntést a szerver hozza meg.';

  @override
  String get permissionScopedGrants => 'Szabályok ezen a szinten';

  @override
  String get permissionModePreset => 'Módkészlet';

  @override
  String get permissionBuiltInDefault => 'Beépített alapértelmezett';

  @override
  String get permissionRemembered => 'Időkorlátos jóváhagyás';

  @override
  String get permissionSource => 'Forrás';

  @override
  String permissionSetAtThisScope(String source) {
    return '$source · itt beállítva';
  }

  @override
  String permissionInheritedFrom(String source) {
    return '$source · örökölt';
  }

  @override
  String permissionExpiresAt(String date) {
    return 'Lejár: $date';
  }

  @override
  String get permissionSetHere => 'Szabály beállítása itt';

  @override
  String get permissionConfirmRevoke => 'Visszavonás megerősítése';

  @override
  String get permissionRevokeRule => 'Szabály visszavonása';

  @override
  String permissionCommandPrefix(String prefix) {
    return 'Parancselőtag: $prefix';
  }

  @override
  String get permissionNoExpiry => 'Nincs lejárat';

  @override
  String get permissionExpired => 'Lejárt';

  @override
  String get permissionExplicitRule => 'Kifejezett szabály';

  @override
  String get permissionEnforcementAdvisory =>
      'Tájékoztató: az előzetes jóváhagyást kérő szabályokat kérdés nélkül naplózzuk';

  @override
  String get permissionEnforcementSoft =>
      'Rugalmas érvényesítés: a felülbíráláshoz engedély szükséges';

  @override
  String get permissionEnforcementHard =>
      'Szigorú érvényesítés: nem bírálható felül';

  @override
  String permissionPaths(String paths) {
    return 'Útvonalak: $paths';
  }

  @override
  String permissionRefs(String refs) {
    return 'Git-referenciák: $refs';
  }

  @override
  String permissionHosts(String hosts) {
    return 'Hosztok: $hosts';
  }

  @override
  String permissionCommands(String commands) {
    return 'Parancsok: $commands';
  }

  @override
  String permissionTools(String tools) {
    return 'Eszközök: $tools';
  }

  @override
  String get permissionNotInEffect =>
      'Nincs hatálya, amíg ez a művelet Tiltás értékre van állítva';

  @override
  String permissionMaxCount(String count) {
    return 'Legnagyobb darabszám: $count';
  }

  @override
  String permissionMaxCents(String cents) {
    return 'Legnagyobb összeg centben: $cents';
  }

  @override
  String get permissionAuditHeading => 'Jogosultsági előzmények';

  @override
  String get permissionAuditDescription =>
      'A szerver által rögzített legutóbbi döntések. A naplót és a hash-láncot csak adminisztrátorok ellenőrizhetik.';

  @override
  String permissionOnBehalfOf(String user) {
    return '$user nevében';
  }

  @override
  String get permissionPrompted => 'Emberi jóváhagyást kértek';

  @override
  String get permissionVerifyChain => 'Naplólánc ellenőrzése';

  @override
  String get permissionVerifyFailed => 'Nem sikerült ellenőrizni a naplóláncot';

  @override
  String permissionChainIntact(String count) {
    return 'A lánc sértetlen · $count bejegyzés ellenőrizve';
  }

  @override
  String permissionChainBroken(String sequence, String reason) {
    return 'A lánc megszakadt a(z) $sequence. bejegyzésnél: $reason';
  }

  @override
  String get permissionAuditEmpty => 'Még nincs rögzített jogosultsági döntés.';

  @override
  String get permissionAuditFailed =>
      'Nem sikerült betölteni a jogosultsági előzményeket';

  @override
  String get mobilePlanMissing =>
      'Ez a terv már nem érhető el ebben a munkaterületben.';

  @override
  String get mobilePlanProposed => 'Átnézésre vár';

  @override
  String get mobilePlanApproved => 'Jóváhagyva';

  @override
  String get mobilePlanRejected => 'Elutasítva';

  @override
  String get mobilePlanSuperseded => 'Felülírva';

  @override
  String get mobilePlanSteps => 'Lépések';

  @override
  String get mobilePlanNoSteps => 'Ehhez a tervhez nem adtak meg lépéseket.';

  @override
  String get mobilePlanAssumptions => 'Pontosítások';

  @override
  String mobilePlanDependsOn(String keys) {
    return 'Függ ettől: $keys';
  }

  @override
  String get mobilePlanReject => 'Terv elutasítása';

  @override
  String get mobilePlanRejectConfirm =>
      'Elutasítja ezt a tervet? Nem lesz végrehajtva.';

  @override
  String get mobilePlanApproveAndRun => 'Jóváhagyás és futtatás';

  @override
  String get mobilePlanApproveConfirmTitle => 'Jóváhagyja ezt a tervet?';

  @override
  String get mobilePlanApproveConfirm =>
      'A beszélgetés ügynöke most elkezdi végrehajtani. A futtatás költséget okozhat.';

  @override
  String get mobileGoalsTitle => 'Felügyelt célok';

  @override
  String get mobileGoalsLoadFailed =>
      'Nem sikerült betölteni a felügyelt célokat';

  @override
  String get mobileGoalsEmpty => 'Még nincsenek felügyelt célok';

  @override
  String get mobileGoalsEmptyDescription =>
      'Indítson egyet egy térben, vagy küldje el a /goal parancsot egy beszélgetésben.';

  @override
  String get mobileGoalMissing =>
      'Ez a cél már nem érhető el ebben a munkaterületben.';

  @override
  String get mobileGoalActive => 'Aktív';

  @override
  String get mobileGoalPaused => 'Szüneteltetve';

  @override
  String get mobileGoalCompleted => 'Befejezve';

  @override
  String get mobileGoalFailed => 'Sikertelen';

  @override
  String get mobileGoalCancelled => 'Megszakítva';

  @override
  String get mobileGoalBudgetExhausted => 'Költségkeret elérve';

  @override
  String mobileGoalFailures(String count) {
    return 'Egymást követő sikertelen futtatások: $count';
  }

  @override
  String get mobileGoalFailedDescription =>
      'A felügyelő az ismétlődő sikertelen futtatások után leállt. A részleteket a beszélgetésben találja.';

  @override
  String get mobileGoalPause => 'Cél szüneteltetése';

  @override
  String get mobileGoalResume => 'Cél folytatása';

  @override
  String get mobileGoalStop => 'Cél megszakítása';

  @override
  String get mobileGoalStopConfirm =>
      'Végleg megszakítja ezt a felügyelt célt? Nem folytatható.';

  @override
  String get mobileGoalRaiseBudget => 'Keret emelése és folytatás';

  @override
  String mobileGoalRaiseTo(String amount) {
    return 'Keret emelése $amount értékre és folytatás';
  }

  @override
  String mobileGoalRaiseConfirm(String oldCap, String newCap) {
    return '$oldCap értékről $newCap értékre emeli a cél költségkorlátját, és folytatja a költést?';
  }

  @override
  String get mobileGoalOpenConversation => 'Célbeszélgetés megnyitása';

  @override
  String get mobileGoalCreate => 'Felügyelt cél indítása';

  @override
  String get mobileGoalChooseSpace => 'Futtatás térben';

  @override
  String get mobileGoalNoSpaces => 'Cél indítása előtt hozzon létre egy teret.';

  @override
  String get mobileGoalObjectiveHint => 'Milyen eredményt érjen el az ügynök?';

  @override
  String get mobileGoalBudgetUsd => 'Költségkorlát (USD)';

  @override
  String get mobileGoalCreateInvalid =>
      'Válasszon teret és ügynököt, adjon meg célt és pozitív USD-költségkorlátot.';

  @override
  String mobileGoalCreateConfirm(String cap) {
    return 'Elindít egy felügyelt célt legfeljebb $cap költséggel? Az ügynök azonnal elkezdheti.';
  }

  @override
  String get mobileGoalUnavailable =>
      'A szerverkapcsolat még nem áll készen. Csatlakozás után próbálja újra.';

  @override
  String get mobileGoalConversationMissing =>
      'A kiválasztott beszélgetés már nem érhető el ebben a munkaterületben.';

  @override
  String get mobileGoalCreateSent =>
      'A cél elindult. A felügyelő állapota megjelenik ebben a listában.';

  @override
  String get mobileGoalStartRefused =>
      'Nem indult célfuttatás. A felügyelő indokát a beszélgetésben találja.';

  @override
  String mobileGoalSelectedSpace(String name) {
    return 'Kiválasztva: $name';
  }

  @override
  String get requestUnavailable =>
      'Ez a kérés már nem érhető el az aktív munkaterületen.';

  @override
  String get requestAlreadyResolved => 'Ezt a kérést már elbírálták.';

  @override
  String get inboxCredentialsBlocked =>
      'Hitelesítő adatok miatt blokkolt futtatások';

  @override
  String get inboxSyncFailures => 'Sikertelen szolgáltatói szinkronok';

  @override
  String get inboxConfigureCredentials => 'Hitelesítő adatok beállítása';

  @override
  String get openTicket => 'Jegy megnyitása';

  @override
  String get activityTitle => 'Tevékenység';

  @override
  String get activityClearAll => 'Tevékenység törlése';

  @override
  String get activityClearConfirm =>
      'Ezzel az eddig rögzített összes tevékenység eltűnik az Ön minden eszközén. Az új tevékenységek továbbra is megjelennek.';

  @override
  String get activityMarkAllRead => 'Összes megjelölése olvasottként';

  @override
  String get activityMarkAllConfirm =>
      'Minden tevékenységet olvasottként jelöl ezen a munkaterületen, minden eszközén?';

  @override
  String get activityMarkRead => 'Megjelölés olvasottként';

  @override
  String get activityMarkUnread => 'Megjelölés olvasatlanként';

  @override
  String get activityDismiss => 'Elvetés';

  @override
  String get activityResolved => 'Megoldva';

  @override
  String get activityOpen => 'Nyitott';

  @override
  String get activityEmpty => 'Még nincs tevékenység';

  @override
  String get activityLoadFailed => 'Nem sikerült betölteni a tevékenységeket';

  @override
  String get activityAgentWaiting => 'Az ügynök bevitelre vár';

  @override
  String get activityAgentBlocked => 'Az ügynök művelete blokkolva';

  @override
  String get activityMessage => 'Új üzenet';

  @override
  String get activityPullRequest => 'Pull request frissítése';

  @override
  String get activityRig => 'Elkülönített környezet frissítése';

  @override
  String get activityEvent => 'Frissítés';

  @override
  String get activityPrReady => 'A pull request összefésülhető';

  @override
  String get activityPrBlocked => 'A pull request összefésülése blokkolva';

  @override
  String get activityPrApproved => 'Pull request jóváhagyva';

  @override
  String get activityPrChanges => 'Módosítást kértek';

  @override
  String get activityPrChecksFailed =>
      'A pull request ellenőrzései sikertelenek';

  @override
  String get activityPrChecksRecovered =>
      'A pull request ellenőrzései ismét sikeresek';

  @override
  String get activityPrComment => 'Hozzászólás pull requesthez';

  @override
  String get activityPrPublished => 'Pull request közzétéve';

  @override
  String get activityPrMerged => 'Pull request összefésülve';

  @override
  String get activityPrMentioned => 'Megemlítették egy pull requestben';

  @override
  String get activityPrReviewRequested => 'Átnézést kértek';

  @override
  String get activityPrReviewStale => 'Az átnézést frissíteni kell';

  @override
  String get activityTicketAssigned => 'Jegy hozzárendelve';

  @override
  String get activityTicketChanged => 'Jegy állapota megváltozott';

  @override
  String get activityMeetingSoon => 'Hamarosan kezdődő megbeszélés';

  @override
  String get activityCalendarExpired => 'A naptárkapcsolat lejárt';

  @override
  String get activityRigControl =>
      'Az elkülönített környezet vezérlése megváltozott';

  @override
  String get activityRigClosed => 'Az elkülönített környezet leállt';

  @override
  String get mobileSpacesSearch => 'Terek keresése';

  @override
  String get mobileSpacesArchived => 'Archiválva';

  @override
  String get mobileSpacesActive => 'Aktív';

  @override
  String get mobileSpacesNew => 'Új tér';

  @override
  String get mobileSpacesManage => 'Tér kezelése';

  @override
  String get mobileSpacesName => 'Tér neve';

  @override
  String get mobileSpacesMembers => 'Emberek';

  @override
  String get mobileSpacesRepos => 'Tárolók';

  @override
  String get mobileSpacesAllRepos => 'Összes kapcsolódó tároló';

  @override
  String get mobileSpacesNoRepos => 'Nincsenek tárolók';

  @override
  String get mobileSpacesBaseBranch => 'Alapág (nem kötelező)';

  @override
  String get mobileSpacesDefaultBranch => 'Alapértelmezett ág';

  @override
  String get mobileSpacesMode => 'Mód';

  @override
  String get modeAgent => 'Ügynök';

  @override
  String get modeReview => 'Átnézés';

  @override
  String get modePlan => 'Terv';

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
  String get mobileSpacesAutonomy => 'Autonómia felülbírálása';

  @override
  String get mobileSpacesAutonomyInherited => 'Örökölt';

  @override
  String get mobileSpacesAutonomyPropose => 'Csak javaslat';

  @override
  String get mobileSpacesAutonomyApproval => 'Cselekvés jóváhagyással';

  @override
  String get mobileSpacesAutonomyFreely => 'Szabad cselekvés';

  @override
  String get mobileSpacesAutonomyNotice =>
      'A felülbírálás nem kerülheti meg a műveleti szabályok jóváhagyási kéréseit vagy tiltásait. Csak a munkaterület adminisztrátorai módosíthatják.';

  @override
  String get mobileSpacesArchive => 'Tér archiválása';

  @override
  String get mobileSpacesReopen => 'Tér újranyitása';

  @override
  String get mobileSpacesSave => 'Módosítások mentése';

  @override
  String get mobileSpacesCreate => 'Tér létrehozása';

  @override
  String get mobileSpacesOperationFailed => 'Nem sikerült frissíteni a teret';

  @override
  String get mobileSpacesMissing =>
      'A tér nem található ebben a munkaterületben';

  @override
  String get mobileSpacesEmptyName => 'Adja meg a tér nevét';

  @override
  String get mobileSpacesNoMatches => 'Nincs megfelelő tér';

  @override
  String get mobileSpacesUnread => 'Olvasatlan ügynökválasz';

  @override
  String get mobileSpacesNeedsInput => 'Az Ön válaszára vár';

  @override
  String get mobileSpacesRunning => 'Ügynök fut';

  @override
  String get mobileSpacesNoMembers => 'Nincsenek más munkaterületi tagok';

  @override
  String get mobileSpacesRepoError => 'Nem sikerült betölteni a tárolókat';

  @override
  String get mobileSpacesRetry => 'Újrapróbálás';

  @override
  String get mobileSpacesBranchUnavailable =>
      'Tér létrehozásakor válasszon vagy adjon meg egy alapágat; a meglévő terek alapága nem módosítható.';

  @override
  String get mobileSpacesArchivedEmpty => 'Nincsenek archivált terek';

  @override
  String get mobileSpacesAllRepoWarning =>
      'Az újonnan kapcsolt munkaterületi tárolók is bekerülnek ebbe a térbe.';

  @override
  String get mobileSpacesCreatedRetry =>
      'A tér létrejött. Próbálja meg újra hozzáadni az embereket, vagy nyissa meg a kezelőoldalát.';

  @override
  String get progressTitle => 'Haladás';

  @override
  String get progressConversation => 'Beszélgetés';

  @override
  String get progressLoadFailed => 'Nem sikerült betölteni a haladást';

  @override
  String get progressUnavailable => 'A beszélgetés nem érhető el';

  @override
  String get progressUnavailableDescription =>
      'Ez a beszélgetés nincs az aktív munkaterületen és térben. A folytatáshoz térjen vissza a terébe.';

  @override
  String get progressSaveFailed => 'Nem sikerült frissíteni a haladást';

  @override
  String get progressGoal => 'Cél';

  @override
  String get progressNoGoal => 'Nincs kitűzött munkacél';

  @override
  String get progressSetGoal => 'Cél beállítása';

  @override
  String get progressEditGoal => 'Cél szerkesztése';

  @override
  String get progressClearGoal => 'Cél törlése';

  @override
  String get progressGoalRequired => 'Mentés előtt adjon meg célt.';

  @override
  String get progressTodos => 'Feladatok';

  @override
  String get transcriptToolTodos => 'Feladatok';

  @override
  String get transcriptToolSearchMemory => 'Keresés a memóriában';

  @override
  String get transcriptToolRenderMedia => 'Média megjelenítése';

  @override
  String get progressNoTodos => 'Még nincsenek feladatok';

  @override
  String get progressNewTodo => 'Új feladat';

  @override
  String get progressAddTodo => 'Feladat hozzáadása';

  @override
  String get progressEditTodo => 'Feladat szerkesztése';

  @override
  String get progressTodoRequired => 'Mentés előtt adjon meg feladatot.';

  @override
  String get progressTodoNoLongerExists =>
      'A feladatot eltávolították. Töltse be újra a listát, és próbálja újra.';

  @override
  String get progressWorkspaceChanged =>
      'Az aktív munkaterület megváltozott. Térjen vissza ehhez a beszélgetéshez, és próbálja újra.';

  @override
  String progressRemoveTodo(String name) {
    return 'Feladat eltávolítása: $name';
  }

  @override
  String get progressPending => 'Függőben';

  @override
  String get progressInProgress => 'Folyamatban';

  @override
  String get progressCompleted => 'Befejezve';

  @override
  String get progressMoveUp => 'Feladat mozgatása fel';

  @override
  String get progressMoveDown => 'Feladat mozgatása le';

  @override
  String get progressRunTree => 'Ügynökfuttatások';

  @override
  String get progressNoRuns => 'Ebben a beszélgetésben még nem volt futtatás';

  @override
  String get progressRunning => 'Fut';

  @override
  String get progressFailed => 'Sikertelen';

  @override
  String get progressUnknown => 'Ismeretlen';

  @override
  String get progressHealthy => 'Aktív';

  @override
  String get progressBlocked => 'Blokkolva';

  @override
  String get progressLooping => 'Ciklusban fut';

  @override
  String get progressStalled => 'Elakadt';

  @override
  String get progressDead => 'Váratlanul leállt';

  @override
  String get progressQuiet => 'Még nincs kimenet';

  @override
  String get progressCostReported => 'Szolgáltató által jelentett költség';

  @override
  String get progressCostNotional => 'Elméleti előfizetési listaár; nem számla';

  @override
  String get progressCostMixed => 'Vegyes költségforrások';

  @override
  String get progressCostEstimated => 'Becsült költség';

  @override
  String progressDurationSeconds(String seconds) {
    return '$seconds mp';
  }

  @override
  String progressRunDetails(String model, String duration, String cost) {
    return 'Modell: $model · Idő: $duration · Költség: $cost';
  }

  @override
  String progressStartedAt(String time) {
    return 'Elindítva $time';
  }

  @override
  String progressLiveness(String state) {
    return 'Állapot: $state';
  }

  @override
  String progressRunTokens(String input, String output) {
    return 'Bemenet: $input · Kimenet: $output token';
  }

  @override
  String get progressOutputPreviewLimited =>
      'A strukturált kimenetnek csak az első 6000 karaktere látható.';

  @override
  String progressRetryOf(String runId) {
    return 'A(z) $runId futtatás újrapróbálása';
  }

  @override
  String get progressContext => 'Kontextus és korlátok';

  @override
  String progressContextReading(String used, String window) {
    return '$used / $window token';
  }

  @override
  String get progressMeasured =>
      'A szolgáltató által jelentett kontextus a legutóbbi híváskor';

  @override
  String get progressEstimated =>
      'A tárolt beszélgetés és az állandó kontextus alapján becsülve';

  @override
  String get progressContextUnknown =>
      'A kontextushasználatot még nem jelentették';

  @override
  String progressContextPercent(String percent) {
    return 'A kontextusablak $percent%-a';
  }

  @override
  String progressConversationTokens(String tokens) {
    return 'Tárolt aktív beszélgetés: becslés szerint $tokens token';
  }

  @override
  String progressInspectionFor(String agent, String model) {
    return 'Állandó kontextus: $agent · $model';
  }

  @override
  String get progressContextSystem => 'Rendszerprompt';

  @override
  String get progressContextRules => 'Szabályok';

  @override
  String get progressContextSkills => 'Készségek';

  @override
  String get progressContextTools => 'Eszközdefiníciók';

  @override
  String get progressContextMcp => 'MCP-eszközök';

  @override
  String get progressContextDeferred => 'Késleltetett eszközök';

  @override
  String get progressContextSubagents => 'Gyermekbeszélgetések';

  @override
  String get progressContextRunner => 'Külső futtató';

  @override
  String get progressContextMemory => 'Memória';

  @override
  String get progressContextHistory => 'Beszélgetési előzmények';

  @override
  String progressContextSegment(String label, String tokens) {
    return '$label · $tokens token';
  }

  @override
  String progressContextPart(String title, String tokens) {
    return '$title · $tokens token';
  }

  @override
  String get progressOutputs => 'Legutóbbi kimenetek';

  @override
  String get progressNoOutputs => 'Nincs újabb ügynökkimenet';

  @override
  String get progressStructuredOutputsAbove =>
      'A strukturált futtatási kimenetek a fenti ügynökfuttatásoknál láthatók.';

  @override
  String get progressRecentOutputsOnly =>
      'Csak a legutóbbi üzenetek láthatók. A régebbi munkához nyissa meg a beszélgetést.';

  @override
  String get progressPlan => 'Terv';

  @override
  String get progressArtifact => 'Artifact';

  @override
  String get progressResult => 'Eredmény';

  @override
  String get progressHideArtifact => 'Artifact elrejtése';

  @override
  String get progressReadArtifact => 'Artifact megnyitása';

  @override
  String get progressArtifactUnavailable => 'Az artifact már nem érhető el';

  @override
  String get progressArtifactPreviewLimited =>
      'Az artifactból csak korlátozott előnézet látható.';

  @override
  String get progressDiagramSource => 'Diagram forrása';

  @override
  String progressOpenAttachment(String name) {
    return '$name megnyitása';
  }

  @override
  String get progressOpenPlan => 'Terv megnyitása';

  @override
  String get progressHidePlan => 'Terv elrejtése';

  @override
  String progressOpenDiff(String label) {
    return 'Módosított fájlok átnézése: $label';
  }

  @override
  String get progressViewMessage => 'Üzenet megtekintése';

  @override
  String get pushTitle => 'Háttérértesítések';

  @override
  String get pushIntro =>
      'Privát értesítést kap, ha valami figyelmet igényel, akkor is, ha az alkalmazás zárva van. A részletek a titkosított kapcsolatban maradnak.';

  @override
  String get pushLoading => 'Értesítési beállítások ellenőrzése…';

  @override
  String get pushError =>
      'Nem sikerült frissíteni az értesítéseket. Ellenőrizze a kapcsolatot, és próbálja újra.';

  @override
  String get pushEnable => 'Értesítések engedélyezése';

  @override
  String get pushDisable => 'Értesítések kikapcsolása';

  @override
  String get pushQuiet => 'Értesítések szüneteltetése ezen az eszközön';

  @override
  String get pushCategories => 'Értesítést kérek ezekről';

  @override
  String get pushCategoryAgents => 'Ügynökök';

  @override
  String get pushCategoryMessages => 'Üzenetek';

  @override
  String get pushCategoryPullRequests => 'Pull requestek';

  @override
  String get pushCategoryTickets => 'Jegyek';

  @override
  String get pushCategoryCalendar => 'Naptár';

  @override
  String get pushCategoryMachines => 'Gépek';

  @override
  String get pushSecureOrigin => 'Az értesítésekhez HTTPS szükséges.';

  @override
  String get pushInstallIos =>
      'iPhone-on vagy iPaden adja hozzá az alkalmazást a Főképernyőhöz, és onnan nyissa meg az értesítések engedélyezéséhez.';

  @override
  String get pushUnsupported =>
      'Ez a böngésző nem támogatja a háttérértesítéseket.';

  @override
  String get pushDenied =>
      'A böngésző szerint az értesítések blokkolva vannak. Ellenőrizze a webhely engedélyét és a böngésző vagy az eszköz értesítési beállításait, majd frissítsen.';

  @override
  String get pushOsHint =>
      'A böngészőnek az eszköz rendszerbeállításaiban is engedélyre van szüksége az értesítések megjelenítéséhez.';

  @override
  String get pushServiceUnavailable =>
      'A böngésző push szolgáltatása elutasította a feliratkozást. Egyes böngészők, például a Brave, alapértelmezés szerint kikapcsolják: keress push üzenetekre vonatkozó beállítást a böngésző adatvédelmi beállításai között, majd próbáld újra.';

  @override
  String get pushWorkerUnavailable =>
      'Az értesítési szolgáltatás nem tudott elindulni ebben a böngészőben. Töltsd újra az oldalt, és próbáld újra.';

  @override
  String get pushResubscribe => 'Értesítések újracsatlakoztatása';

  @override
  String get pushStatusEnabled =>
      'Az értesítések be vannak kapcsolva ezen az eszközön.';

  @override
  String get pushStatusDisabled =>
      'Az értesítések ki vannak kapcsolva ezen az eszközön.';

  @override
  String get credentialsTitle => 'Kapcsolatok és hitelesítő adatok';

  @override
  String get credentialsIntro =>
      'Csatlakoztassa a futtatásokhoz és integrációkhoz használt fiókokat. A titkos adatok a szerveren tárolódnak, nem ezen a telefonon.';

  @override
  String get credentialsModelProviders => 'Modellszolgáltatók';

  @override
  String get credentialsOwnerOnly =>
      'Modellszolgáltatói hitelesítő adatokat csak a szerver tulajdonosa adhat hozzá, jelentkeztethet be és távolíthat el. Ezek a kulcsok a munkaterületek között megosztottak.';

  @override
  String get credentialsContactOwner =>
      'Kérje meg a szerver tulajdonosát, hogy csatlakoztassa a blokkolt futtatáshoz szükséges szolgáltatót.';

  @override
  String get credentialsClaudeCode => 'Claude Code';

  @override
  String get credentialsClaudeHostOnly =>
      'A Claude Code a hoszton futó CLI-n keresztül jelentkezik be. Kérje meg a szerver tulajdonosát, hogy a hoszt terminálján végezze el vagy újítsa meg a bejelentkezést; ez a telefon nem tudja futtatni.';

  @override
  String get credentialsYourForgeAccounts => 'Kódtárszolgáltatói fiókjai';

  @override
  String get credentialsYourTicketingAccount => 'Jegykezelési fiókja';

  @override
  String get credentialsLocalTicketsNoLogin =>
      'A helyi jegyekhez nem kell bejelentkezés. Ha a munkaterület Linear-t használ, itt csatlakoztassa.';

  @override
  String get credentialsMembershipRequired =>
      'A kódtárszolgáltatói vagy jegykezelési hitelesítő adatok kezeléséhez csatlakozzon egy munkaterülethez. Hozzáférésért forduljon a munkaterület adminisztrátorához.';

  @override
  String get credentialsSwitchWorkspace =>
      'Ez a hivatkozás másik munkaterületre mutat. Hitelesítő adatok módosítása előtt váltson arra a munkaterületre.';

  @override
  String get credentialsReturnToInbox =>
      'A hitelesítő adatok csatlakoztatása után térjen vissza a Beérkezett üzenetekhez a blokkolt futtatás újrapróbálásához. A hoszt az álló futtatásokat automatikusan is ellenőrzi.';

  @override
  String get credentialsLoadFailed =>
      'Nem sikerült betölteni a kapcsolatokat. Ellenőrizze a szerverkapcsolatot, és próbálja újra.';

  @override
  String get credentialsOperationFailed =>
      'Nem sikerült módosítani ezt a kapcsolatot. Ellenőrizze a szerverkapcsolatot, a hozzáférését és a hitelesítő adatot, majd próbálja újra.';

  @override
  String get credentialsConnected => 'Csatlakoztatva';

  @override
  String get credentialsNotConnected => 'Nincs csatlakoztatva';

  @override
  String credentialsSignedInAs(String username) {
    return 'Bejelentkezve: $username';
  }

  @override
  String get credentialsAccount => 'Csatlakoztatott fiók';

  @override
  String get credentialsStoredKey => 'Tárolt kulcs';

  @override
  String get credentialsActive => 'Aktív';

  @override
  String get credentialsRemove => 'Eltávolítás';

  @override
  String get credentialsRemoveConfirm =>
      'Eltávolítja a mentett hitelesítő adatát? Lehet, hogy újra be kell jelentkeznie.';

  @override
  String get credentialsApiKey => 'API-kulcs';

  @override
  String get credentialsApiKeyHint => 'Illessze be a szolgáltató API-kulcsát';

  @override
  String get credentialsBrowserLogin => 'Bejelentkezés böngészővel';

  @override
  String get credentialsSignInAgain => 'Jelentkezzen be újra';

  @override
  String get credentialsWaitingForLogin =>
      'Várakozás a böngészőben történő engedélyezésre…';

  @override
  String get credentialsConnectCodePrompt => 'Megerősítő kód';

  @override
  String get credentialsConnectCodeMalformed =>
      'Ez nem bejelentkezési kódnak tűnik. A kódok 8 betűből és számjegyből állnak.';

  @override
  String get credentialsSignInInvalidCode =>
      'Ez a kód nem ehhez a bejelentkezéshez tartozik. Ellenőrizd, és próbáld újra.';

  @override
  String get credentialsSignInTooManyCodes =>
      'Túl sok hibás kód. Indítsa újra a bejelentkezést.';

  @override
  String get credentialsSignInRetryLater =>
      'A bejelentkezési szolgáltatás most nem válaszol. Várjon egy percet, majd próbálja újra.';

  @override
  String get credentialsSignInRefused =>
      'A bejelentkezést elutasították. Indítsa újra, és hagyja jóvá az összes kért engedélyt.';

  @override
  String get credentialsSignInNotSaved =>
      'A bejelentkezés sikerült, de a szerver nem tudta menteni. Próbálja újra.';

  @override
  String credentialsSignInUnavailable(String provider) {
    return 'A(z) $provider bejelentkezés még nincs beállítva ezen a szerveren.';
  }

  @override
  String get credentialsSignInPhoneUnreachable =>
      'A szerver bejelentkezési visszahívási címe telefonról nem érhető el biztonságosan. Jelentkezz be az asztali alkalmazásban, vagy kérd meg a szerver tulajdonosát, hogy állítson be nyilvános HTTPS-címet.';

  @override
  String get credentialsLoginTimedOut =>
      'A bejelentkezés lejárt. Indítson új bejelentkezést.';

  @override
  String get credentialsCopyCode => 'Kód másolása';

  @override
  String get credentialsDeviceCodeHint =>
      'Erősítse meg ezt a kódot a szolgáltató oldalán. Tartsa nyitva ezt a képernyőt, amíg a szerver befejezi a bejelentkezést.';

  @override
  String get credentialsPasteRedirect =>
      'Engedélyezési kód vagy átirányítási URL';

  @override
  String get credentialsPasteRedirectHint =>
      'Illessze be a szolgáltatótól kapott kódot vagy a teljes átirányítási URL-t';

  @override
  String get credentialsCompleteLogin => 'Bejelentkezés befejezése';

  @override
  String get credentialsUpdateToken => 'Token frissítése';

  @override
  String get credentialsAddToken => 'Token hozzáadása';

  @override
  String get credentialsPersonalToken => 'Személyes hozzáférési token';

  @override
  String get credentialsPersonalTokenHint =>
      'Illesszen be egy személyes hozzáférési tokent';

  @override
  String get credentialsStopWatching => 'Figyelés leállítása';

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
  String get permissionHostExecution => 'Parancsok futtatása a gazdagépen';

  @override
  String get permissionControlPlaneWrite =>
      'Terek, beszélgetések és futtatások módosítása';

  @override
  String get permissionControlPlaneDelete =>
      'Terek, pipeline-ok és futtatások törlése';

  @override
  String get permissionAutomationChange =>
      'Pipeline-ok, triggerek és ütemezések módosítása';

  @override
  String get permissionRunStart =>
      'Futtatások indítása más tereken és pipeline-okban';

  @override
  String credentialsSignInLapsed(String provider) {
    return 'A(z) $provider bejelentkezésed lejárt. Jelentkezz be újra.';
  }

  @override
  String get credentialsSignInPaused =>
      'Szüneteltetve: a munkaterület bejelentkezési szolgáltatása megváltozott. Újra működik, amint a szolgáltatás visszatér.';

  @override
  String credentialsProviderUnreachable(String provider) {
    return 'A(z) $provider most nem érhető el. Újrapróbálkozás folyamatban.';
  }

  @override
  String get credentialsScopeWorkspace => 'Csak ez a munkaterület';

  @override
  String get credentialsScopeAllWorkspaces => 'Minden munkaterület';

  @override
  String get credentialsRemoveConfirmWorkspace =>
      'Eltávolítod a mentett hitelesítő adataidat ebből a munkaterületből? A többi megtartja a sajátját.';

  @override
  String get credentialsRemoveConfirmAllWorkspaces =>
      'Eltávolítod a mentett hitelesítő adataidat minden munkaterületből, amely használja őket?';

  @override
  String get credentialsSignInServerRestarted =>
      'A szerver újraindult. Kezdd újra a bejelentkezést.';

  @override
  String repoAccessInstallApp(String owner, String names) {
    return 'Telepítsd a GitHub Appot ide: $owner, hogy az automatizálás elérje ezeket: $names. Koppints a GitHub megnyitásához.';
  }

  @override
  String repoAccessAskAdminInstall(String owner, String names) {
    return 'A GitHub App nincs telepítve ide: $owner, ezért az automatizálás nem éri el ezeket: $names. Kérd meg a munkaterület egyik adminját a telepítésre.';
  }

  @override
  String repoAccessAddToApp(String names) {
    return 'Add hozzá a GitHub App tárolóihoz: $names. Koppints a GitHub megnyitásához.';
  }

  @override
  String repoAccessAskAdminAdd(String names) {
    return 'A GitHub App még nem látja ezeket: $names. Kérd meg a munkaterület egyik adminját, hogy adja hozzá őket a tárolóihoz.';
  }

  @override
  String repoAccessSuspended(String names) {
    return 'A GitHub App telepítése fel van függesztve. Az automatizálás szünetel ezekben: $names, amíg a fiók egyik tulajdonosa folytatja a telepítést a GitHubon.';
  }

  @override
  String repoAccessOwnerCannotSee(String names) {
    return 'A munkaterület automatizálásáért felelős személy már nem látja ezeket: $names, ezért ott semmi sem fut a nevében.';
  }

  @override
  String repoAccessOwnerNotSignedIn(String names) {
    return 'A munkaterület automatizálásáért felelős személy nincs bejelentkezve a forge-ba, ezért az automatizálás ezekben: $names vár, amíg be nem jelentkezik.';
  }

  @override
  String repoAccessRetrying(String names) {
    return 'Nem sikerült ellenőrizni a hozzáférést ezekhez: $names. Újrapróbálkozás folyamatban.';
  }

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
  String get credentialsAtlassianEmail => 'Az Atlassian-fiók e-mail-címe';

  @override
  String get credentialsAtlassianEmailInvalid =>
      'Add meg az Atlassian-fiókod e-mail-címét.';

  @override
  String get credentialsBitbucketApiToken => 'API-token';

  @override
  String repoAccessAutomationTokenMissing(String names) {
    return 'Egyetlen automatizálási token sem tudja olvasni ezt: $names, ezért az ottani háttérmunka szünetel. Egy admin hozzáadhat egyet a Beállítások → Tárolók menüben.';
  }

  @override
  String get credentialsSignInConfirmInBrowser =>
      'Erősítse meg a böngészőjében, majd írja be a megjelenő kódot.';

  @override
  String get credentialsSignInAccountAlreadyBound =>
      'Ez a fiók már másik személyhez van csatlakoztatva ezen a szerveren. Jelentkezzen be egy másik fiókkal.';

  @override
  String credentialsTokenUnreachable(String provider) {
    return 'A(z) $provider nem érhető el a token ellenőrzéséhez. Próbálja újra egy pillanat múlva.';
  }

  @override
  String credentialsTokenRejected(String provider) {
    return 'A(z) $provider nem fogadja el ezt a tokent. Ellenőrizze, hogy mindent átmásolt-e, és hogy nem vonták-e vissza.';
  }

  @override
  String credentialsTokenWrongKind(String provider) {
    return 'Ez nem személyes token. Személyes hozzáférési tokent illesszen be a saját $provider-fiókjából, ne projekt-, csoport-, munkaterület- vagy botos tokent.';
  }

  @override
  String credentialsTokenNarrowScope(String scope) {
    return 'Ebből a tokenből hiányzik a(z) $scope hatókör, amely az átnézéshez és a kommentekhez szükséges. Hozzon létre olyat, amelyikben megvan.';
  }

  @override
  String get credentialsTokenExpired =>
      'Ez a token lejárt. Hozzon létre egy újat, és illessze be ide.';

  @override
  String get credentialsSignInRateLimited =>
      'Most túl sok kérés érkezett. Várjon egy kicsit, majd próbálja újra.';

  @override
  String get credentialsSignInCancelled =>
      'A bejelentkezés megszakadt vagy el lett utasítva. Indítsa újra, amikor készen áll.';

  @override
  String get credentialsSignInNoLongerOpen =>
      'Ez a bejelentkezés már nincs nyitva: megszakították, felhasználták vagy újabb váltotta fel. Indítsa újra.';

  @override
  String get noWorkspacesYetHint =>
      'Egy munkaterület-adminisztrátornak meg kell hívnia Önt, vagy a szerver tulajdonosa létrehozhat Önnek egy munkaterületet.';

  @override
  String repoAccessReplaced(String repos, String forge) {
    return 'A(z) $repos most egy másik tárolóra mutat a(z) $forge oldalon. Az újrakapcsoláshoz használja az asztali vagy a webes alkalmazást, hogy tovább használhassa.';
  }

  @override
  String repoAccessAskAdminRelink(String repos, String forge) {
    return 'A(z) $repos most egy másik tárolóra mutat a(z) $forge oldalon. Egy munkaterület-adminisztrátornak újra kell kapcsolnia, mielőtt ismét használható lenne.';
  }

  @override
  String get runSandboxUnavailableTitle =>
      'Az ügynökökhöz homokozó kell ezen a szerveren';

  @override
  String get runSandboxUnavailable =>
      'Ezen a szerveren nincs homokozó, ezért itt csak a tulajdonosa futtathat ügynököket. A tulajdonos telepítheti a homokozót, vagy mindenki számára kikapcsolhatja a homokozást.';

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
  String get scriptOriginLine => 'Az ügynök által futtatott szkriptből';

  @override
  String get codeModeTitle => 'Kódmód';

  @override
  String get codeModeAvailable => 'Elérhető';

  @override
  String get codeModeUnavailable => 'Nem elérhető';

  @override
  String codeModeUnavailableNote(String reason) {
    return 'Ez a szerver nem tud szkripteket futtatni, ezért az ügynökök itt egyesével hívják az eszközeiket. A szerver szerint: $reason';
  }

  @override
  String get codeModeNoReason => 'nem adtak meg okot.';

  @override
  String get workKindUnknown => 'Ebben a verzióban nem ismert ok:';

  @override
  String get workRefusalUnknown => 'A szerver ezt elutasította:';

  @override
  String workActionFailed(String error) {
    return 'Nem sikerült: $error';
  }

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
  String get wakeRefusalNotYours =>
      'Ez az ébresztő egy másik személy nevében fut. Csak ő kézbesítheti vagy folytathatja.';

  @override
  String get wakeRefusalSettled => 'Ez az ébresztő már le van zárva.';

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
  String get goalRefusalCommandInvalid => 'Ez a cél nem olvasható:';

  @override
  String get wakeRuleRefusalIntervalTooShort =>
      'Az időköz túl rövid. Legalább egy percet válasszon.';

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
      'Adjon meg befejezési dátumot vagy futtatásszámot.';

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
  String goalHoldWorking(int segment) {
    final intl.NumberFormat segmentNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String segmentString = segmentNumberFormat.format(segment);

    return 'A(z) $segmentString. szakaszon dolgozik. Senkinek nem kell lépnie.';
  }

  @override
  String get goalHoldWaiting =>
      'Egy neki járó munkára vár. Magától folytatódik.';

  @override
  String goalHoldWaitingUntil(String time) {
    return 'Egy neki járó munkára vár. Magától folytatódik, legkésőbb ekkor: $time.';
  }

  @override
  String get goalHoldVerifying =>
      'Azt állítja, hogy kész. A szerver lefuttatja az ellenőrzéseit, majd az átnéző dönt.';

  @override
  String get goalHoldLimit =>
      'A szolgáltató használati korlátjánál szüneteltetve. A visszaállás után magától folytatódik.';

  @override
  String goalHoldLimitUntil(String time) {
    return 'A szolgáltató használati korlátjánál szüneteltetve. Magától folytatódik ekkor: $time.';
  }

  @override
  String get goalHoldPerson =>
      'Egy személyre vár, hogy válaszoljon a beszélgetésben. Folytatódik, amint valaki válaszol.';

  @override
  String get goalHoldByPerson =>
      'Egy személy szüneteltette. Addig szüneteltetve marad, amíg valaki folytatja.';

  @override
  String get goalHoldNeedsReview =>
      'Átnézésre vár: magától nem mehet tovább. Hagyja jóvá késznek, folytassa, vagy mondja le.';

  @override
  String get goalHoldBudget =>
      'Elhasználta a költségkeretét. Emelje meg a keretet, hogy folytatódhasson.';

  @override
  String goalHoldLimitParks(int count, int max) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);
    final intl.NumberFormat maxNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String maxString = maxNumberFormat.format(max);

    return 'Használati korlát miatti szünetek: $countString / $maxString';
  }

  @override
  String get goalHoldDetailStalled =>
      'Az utolsó szakaszaiban nem volt előrehaladás.';

  @override
  String get goalHoldDetailStalledWaiting =>
      '24 órát várt ugyanazon a munkán, előrehaladás nélkül.';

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
  String goalSegments(int run, int max) {
    final intl.NumberFormat runNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String runString = runNumberFormat.format(run);
    final intl.NumberFormat maxNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String maxString = maxNumberFormat.format(max);

    return '$runString. szakasz, összesen $maxString';
  }

  @override
  String goalSegmentsNoCap(int run) {
    final intl.NumberFormat runNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String runString = runNumberFormat.format(run);

    return '$runString. szakasz, nincs korlát';
  }

  @override
  String goalMoney(String spent, String cap) {
    return 'Elköltve: $spent / $cap';
  }

  @override
  String goalDeadline(String time) {
    return 'Határidő: $time';
  }

  @override
  String get goalPipelineStep => 'Egy pipeline-lépés dolgozik ezen a célon.';

  @override
  String get goalSummaryHeading => 'Legutóbbi összefoglaló';

  @override
  String get goalDoneMeans => 'Kész, ha';

  @override
  String get goalChecks => 'Ellenőrzések';

  @override
  String get goalBoundaries => 'Korlátok';

  @override
  String get goalStopWhen => 'Álljon meg és kérdezzen, ha';

  @override
  String get goalNoMachineCheck =>
      'Nincs gépi ellenőrzés. Az átnéző abból ítél, amit el tud olvasni.';

  @override
  String get goalCheckEnvironment => 'Környezeti feladat';

  @override
  String goalLastCheck(int round, String time) {
    final intl.NumberFormat roundNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String roundString = roundNumberFormat.format(round);

    return 'Legutóbbi ellenőrzés, $roundString. kör, $time';
  }

  @override
  String get goalClaim => 'Amit állított';

  @override
  String get goalCheckPassed => 'Sikeres';

  @override
  String goalCheckFailed(int code) {
    return 'Sikertelen, kilépési kód: $code';
  }

  @override
  String get goalCheckTimedOut => 'Lejárt az idő';

  @override
  String get goalCheckNotRerun => 'Nem futott újra: semmi sem változott';

  @override
  String get goalCheckBroken => 'Nem tud futni';

  @override
  String get goalCriterionMet => 'Teljesült';

  @override
  String get goalCriterionUnmet => 'Nem teljesült';

  @override
  String get goalCriterionCannotTell => 'Nem megállapítható';

  @override
  String get goalVerdictPass => 'Döntés: kész';

  @override
  String get goalVerdictFail => 'Döntés: nincs kész';

  @override
  String get goalVerdictCannotVerify => 'Döntés: nem derült ki';

  @override
  String get goalConcerns => 'Aggályok';

  @override
  String goalVerifiedBy(String agent) {
    return 'Ellenőrizte: $agent';
  }

  @override
  String get goalClosedByPerson =>
      'Egy személy zárta le sikeres ellenőrzés nélkül';

  @override
  String get goalApprove => 'Befejezés jóváhagyása';

  @override
  String get goalApproveTitle => 'Lezárja késznek ezt a célt?';

  @override
  String get goalApproveBody =>
      'Semmi sem erősítette meg. Az Ön szava alapján zárja le, a cél pedig rögzíti, hogy egy személy ellenőrzés nélkül zárta le.';

  @override
  String get goalApproveConfirm => 'Lezárás késznek';

  @override
  String get goalResumeNotYours =>
      'A folytatás és a költségkeret emelése annak a személynek a joga, aki indította.';

  @override
  String get goalChooseChecker => 'Válasszon másik ellenőrzőt';

  @override
  String goalCheckerSet(String agent) {
    return 'Most $agent ellenőrzi. Folytassa, hogy újra ellenőrizzék.';
  }

  @override
  String get goalSchedules => 'Ütemezések';

  @override
  String get goalRepeat => 'Ismétlés';

  @override
  String get goalCreateChecks => 'Ellenőrzések (nem kötelező)';

  @override
  String get goalCreateCheckHint =>
      'Olyan parancs, amely sikeres, ha a munka kész';

  @override
  String get goalCreateAddCheck => 'Ellenőrzés hozzáadása';

  @override
  String get goalCreateRemoveCheck => 'Ellenőrzés eltávolítása';

  @override
  String get goalCreateSegmentCap => 'Szakaszkorlát (nem kötelező)';

  @override
  String get goalCreateSegmentInvalid =>
      'A szakaszkorlát egész szám, legalább 1.';

  @override
  String get scheduleCreateTitle => 'Parancs ismétlése';

  @override
  String get scheduleCadence => 'Milyen gyakran';

  @override
  String get scheduleEveryMinutes => 'N percenként';

  @override
  String get scheduleEveryHours => 'N óránként';

  @override
  String get scheduleSelfPaced => 'Az ügynök ütemezi';

  @override
  String get scheduleSelfPacedHint =>
      'Az ügynök minden futtatás után maga választja meg a várakozást, 1 perc és 1 óra között.';

  @override
  String get scheduleInterval => 'Időköz';

  @override
  String get scheduleNote => 'Mit tegyen minden futtatás?';

  @override
  String get scheduleCostCap => 'Költségplafon USD-ben (nem kötelező)';

  @override
  String get scheduleExpiryDays => 'Véget ér N nap múlva (nem kötelező)';

  @override
  String get scheduleCreateInvalid =>
      'Válasszon egy teret és egy ügynököt, írja le, mit tegyen minden futtatás, és adjon meg legalább 1-es egész számokat.';

  @override
  String get scheduleCreateButton => 'Ütemezés indítása';

  @override
  String get scheduleCreateConfirmTitle => 'Elindítja ezt az ütemezést?';

  @override
  String scheduleCreateConfirmEveryMinutes(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString percenként fut, most kezdve.',
      one: 'Percenként fut, most kezdve.',
    );
    return '$_temp0';
  }

  @override
  String scheduleCreateConfirmEveryHours(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString óránként fut, most kezdve.',
      one: 'Óránként fut, most kezdve.',
    );
    return '$_temp0';
  }

  @override
  String get scheduleCreateConfirmSelfPaced =>
      'Most fut, utána az ügynök dönti el, mikor fusson újra.';

  @override
  String get scheduleCreated =>
      'Az ütemezés elindult. Az Ütemezések alatt látható.';

  @override
  String get schedulesTitle => 'Ütemezések';

  @override
  String get schedulesLoadFailed => 'Az ütemezéseket nem sikerült betölteni';

  @override
  String get schedulesEmpty => 'Nincs ütemezés vagy figyelő';

  @override
  String get schedulesEmptyDescription =>
      'Ismételjen egy parancsot a célok képernyőjéről, vagy küldjön /loop vagy /schedule parancsot egy beszélgetésben.';

  @override
  String get scheduleMissing =>
      'Ez az ütemezés már nem érhető el ebben a munkaterületen.';

  @override
  String scheduleEvery(String interval) {
    return 'Minden $interval';
  }

  @override
  String get scheduleSelfPacedLoop => 'Ügynök által ütemezett ciklus';

  @override
  String get scheduleCron => 'Cron-ütemezés';

  @override
  String scheduleOnce(String time) {
    return 'Egyszer: $time';
  }

  @override
  String scheduleWatch(String event) {
    return 'Figyelő: $event';
  }

  @override
  String get scheduleWatchPrChecks => 'pull request ellenőrzései';

  @override
  String get scheduleWatchPrReview => 'pull request átnézései';

  @override
  String get scheduleWatchPrMerged => 'pull request összefésülése';

  @override
  String get scheduleWatchEnvironment => 'környezet';

  @override
  String get scheduleWatchTicket => 'jegy';

  @override
  String get scheduleWatchPipelineRun => 'pipeline-futtatás';

  @override
  String get scheduleStatusActive => 'Aktív';

  @override
  String get scheduleStatusPaused => 'Szüneteltetve';

  @override
  String get scheduleStatusEnded => 'Véget ért';

  @override
  String scheduleNext(String time) {
    return 'Következő futtatás: $time';
  }

  @override
  String scheduleLast(String time) {
    return 'Utolsó futtatás: $time';
  }

  @override
  String scheduleRuns(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString futtatás',
      one: '1 futtatás',
    );
    return '$_temp0';
  }

  @override
  String scheduleRunsOf(int count, int max) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);
    final intl.NumberFormat maxNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String maxString = maxNumberFormat.format(max);

    return '$countString / $maxString futtatás';
  }

  @override
  String scheduleSkipped(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString kihagyva',
      one: '1 kihagyva',
    );
    return '$_temp0';
  }

  @override
  String scheduleEnds(String time) {
    return 'Véget ér: $time';
  }

  @override
  String scheduleChain(int count, String time) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Egy lánc része: $countString futtatás maradt, a vége: $time';
  }

  @override
  String get scheduleNoteAgent => 'Az ügynök saját jegyzete, saját szavaival:';

  @override
  String get scheduleNotePerson => 'Egy személy jegyzete:';

  @override
  String scheduleActsFor(String name) {
    return '$name nevében fut';
  }

  @override
  String get scheduleActsForBot => 'Nem személy nevében fut';

  @override
  String get scheduleGoalBound => 'A céljával együtt ér véget.';

  @override
  String get schedulePause => 'Szünet';

  @override
  String get scheduleResume => 'Folytatás';

  @override
  String get scheduleDelete => 'Törlés';

  @override
  String get scheduleRemove => 'Eltávolítás';

  @override
  String get scheduleDeleteTitle => 'Törli ezt az ütemezést?';

  @override
  String get scheduleDeleteBody =>
      'Véglegesen leáll. Amit már elvégzett, az nem vonódik vissza.';

  @override
  String get scheduleRemoveTitle => 'Eltávolítja ezt az ütemezést?';

  @override
  String get scheduleRemoveBody => 'Eltűnik a listából.';

  @override
  String get scheduleResumeNotYours =>
      'Csak az a személy folytathatja, akinek nevében ez az ütemezés fut.';

  @override
  String get scheduleResumeAdminOnly =>
      'Olyan ütemezést, amelyet nem birtokol személy, csak munkaterület-adminisztrátor folytathat.';

  @override
  String get scheduleOpenConversation => 'Beszélgetés megnyitása';

  @override
  String get progressWaiting => 'Várakozik';

  @override
  String get progressNothingWaiting => 'Nincs várakozó elem.';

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
  String get wakeOriginReply => 'Válasz';

  @override
  String get wakeOriginMessage => 'Üzenet';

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
  String wakeOriginReplyFrom(String source, String agent) {
    String _temp0 = intl.Intl.selectLogic(source, {
      'parent': 'Válasz a szülőbeszélgetéstől',
      'other': 'Válasz tőle: $agent',
    });
    return '$_temp0';
  }

  @override
  String wakeOriginMessageFrom(String source, String agent) {
    String _temp0 = intl.Intl.selectLogic(source, {
      'parent': 'Üzenet a szülőbeszélgetéstől',
      'other': 'Üzenet tőle: $agent',
    });
    return '$_temp0';
  }

  @override
  String wakeOriginWorkFinishedBy(String source, String agent) {
    String _temp0 = intl.Intl.selectLogic(source, {
      'parent': 'Befejezett munka a szülőbeszélgetéstől',
      'other': 'Befejezett munka tőle: $agent',
    });
    return '$_temp0';
  }

  @override
  String wakeDue(String time) {
    return 'Esedékes: $time';
  }

  @override
  String get wakeDueNow => 'Most esedékes';

  @override
  String get wakeHeld => 'Visszatartva';

  @override
  String wakeExpires(String time) {
    return 'Lejár: $time';
  }

  @override
  String wakeAttempt(int attempt) {
    final intl.NumberFormat attemptNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String attemptString = attemptNumberFormat.format(attempt);

    return '$attemptString. kísérlet';
  }

  @override
  String get wakeCancel => 'Mégse';

  @override
  String get wakeDeliverNow => 'Kézbesítés most';

  @override
  String get wakeResume => 'Folytatás';

  @override
  String get wakeDismiss => 'Elvetés';

  @override
  String get wakeResumeOnlyTheirs =>
      'Csak az a személy folytathatja, akinek a futtatása ez.';

  @override
  String get wakeRecovery =>
      'A szerver újraindult ennek a futtatásnak a közepén. Folytassa a futtatást, vagy vesse el.';

  @override
  String limitParkTitle(String provider, String time) {
    return '$provider használati korlátja miatt szüneteltetve, a korlát $time-kor áll vissza. A futtatás a folytatásra vár, a visszaállítás után legfeljebb 7 napig.';
  }

  @override
  String limitParkTitleUnnamed(String time) {
    return 'A szolgáltató használati korlátja miatt szüneteltetve, a korlát $time-kor áll vissza. A futtatás a folytatásra vár, a visszaállítás után legfeljebb 7 napig.';
  }

  @override
  String get limitParkResumeNow => 'Folytatás most';

  @override
  String get limitParkCancel => 'Mégse';

  @override
  String limitParkResumed(String provider) {
    return 'Folytatva $provider használati korlátja után.';
  }

  @override
  String limitParkGone(String provider) {
    return 'Már nem vár $provider használati korlátjára.';
  }

  @override
  String get limitParkProviderUnknown => 'a szolgáltató';

  @override
  String get mobileHeldMessages => 'Visszatartott üzenetek';

  @override
  String get heldSteeringTitle =>
      'Visszatartva, mert a futtatás véget ért, mielőtt átvehette volna őket. Küldje el most a sajátját, vagy törölje őket.';

  @override
  String get heldSteeringRelease => 'Visszatartott üzenetek küldése';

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
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString dolog vár Önre',
      one: '1 dolog vár Önre',
    );
    return '$_temp0';
  }

  @override
  String notifImprovementProposed(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString fejlesztési javaslat érkezett',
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
  String get notifNeedsYou => 'Önre vár';

  @override
  String get notifDigestGoalReview => 'A cél átnézésre vár';

  @override
  String get notifDigestGoalPerson => 'A célnak szüksége van egy személyre';

  @override
  String get notifDigestHeldWake => 'Visszatartott ébresztő';

  @override
  String get notifDigestImprovement => 'Javasolt fejlesztés';

  @override
  String get wakeKindRulePaused => 'A hozzá tartozó ütemezést szüneteltették.';

  @override
  String get wakeKindRuleBusy =>
      'Az ügynök elfoglalt volt, és ez az ütemezés ilyenkor kihagyja az indítást.';

  @override
  String get wakeKindRuleFolded =>
      'Ugyanennek a figyelőnek egy későbbi eseménye vette át a helyét.';

  @override
  String get wakeKindRuleSuperseded =>
      'Az ütemezésének egy későbbi időpontja felváltotta.';

  @override
  String get wakeKindRuleNotified =>
      'Az ütemezése csak értesítést küld, ezért nem indult futtatás.';

  @override
  String get wakeKindRuleLimitParked =>
      'Az ütemezése a szolgáltató használati korlátjának visszaállására vár.';

  @override
  String get improvementRefusalCooldown =>
      'Ebben a beszélgetésben nemrég futott fejlesztési átnézés. Próbálja újra később.';

  @override
  String get improvementRefusalQueued =>
      'Ennek a beszélgetésnek egy fejlesztési átnézése már futásra vár.';

  @override
  String get steeringRefusalHeldByLimit =>
      'A használati korlátnál visszatartott üzenetek nem küldhetők el kézzel. A szüneteltetett futtatás folytatásáig várnak.';

  @override
  String limitParkCancelled(String provider) {
    return 'A $provider használati korlátjára való várakozást törölték.';
  }

  @override
  String limitParkExpired(String provider) {
    return 'A $provider használati korlátjára való várakozás lejárt, mielőtt a futtatás folytatódott volna.';
  }

  @override
  String limitParkSkipped(String provider) {
    return 'A futtatás nem folytatódott $provider használati korlátja után.';
  }

  @override
  String get heldSteeringLimitTitle =>
      'Visszatartva, amíg a futtatás a használati korlát visszaállására vár. Akkor küldjük el, amikor a futtatás szerinti személy folytatja.';

  @override
  String heldSteeringLimitAt(String time) {
    return 'Visszatartva a használati korlát $time-kori visszaállásáig. Akkor küldjük el, amikor a futtatás szerinti személy folytatja.';
  }

  @override
  String get heldSteeringOtherTitle =>
      'A szerver visszatartotta. Eltávolíthatja őket.';

  @override
  String workRowWoke(int count, String who, String agent) {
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
  String workRowWakeMissed(String who, String agent) {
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
  String workRowWakeSkipped(String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'checker': 'Az ellenőrzőnek szóló ébresztést nem kézbesítettük.',
      'unnamed':
          'Ennek a beszélgetésnek az ügynökének szóló ébresztést nem kézbesítettük.',
      'other': '$agent egyik ébresztőjét nem kézbesítettük.',
    });
    return '$_temp0';
  }

  @override
  String get wakeForChecker => 'Az ellenőrzőnek';

  @override
  String workRowScheduleCreated(String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'unnamed': 'Ütemezés beállítva ennek a beszélgetésnek az ügynökéhez.',
      'other': 'Ütemezés beállítva: $agent.',
    });
    return '$_temp0';
  }

  @override
  String workRowScheduleEnded(String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'unnamed': 'Ennek a beszélgetésnek az ügynökének ütemezése véget ért.',
      'other': '$agent ütemezése véget ért.',
    });
    return '$_temp0';
  }

  @override
  String workRowNoteFromAgent(String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'unnamed':
          'Ennek a beszélgetésnek az ügynöke saját szavaival hagyott magának ezt a jegyzetet:',
      'other': '$agent saját szavaival hagyott magának ezt a jegyzetet:',
    });
    return '$_temp0';
  }

  @override
  String get workRowNoteFromPerson => 'Ütemezési jegyzet egy személytől:';

  @override
  String workRowCommandRefusedNamed(String command) {
    return 'A(z) $command parancsot a szerver elutasította.';
  }

  @override
  String get workRowCommandRefused => 'Egy parancsot elutasítottak.';

  @override
  String workRowCapRaised(String person, String from, String to) {
    return '$person a pipeline költségplafonját $from-ról $to-ra emelte.';
  }

  @override
  String workRowCapRaisedNoAmounts(String person) {
    return '$person emelte a pipeline költségplafonját.';
  }

  @override
  String get workRowApplyIncomplete =>
      'Az ehhez a készséghez elfogadott módosítást nem lehetett befejezni, mert a készség időközben változott. A javaslatot visszavonták.';

  @override
  String get workRowOpenSchedule => 'Ütemezés megnyitása';

  @override
  String get heldSteeringOthersTitle =>
      'Visszatartva, mert a futtatás véget ért, mielőtt átvehette volna őket. Visszatartott üzenetet csak az küldhet el, aki írta.';

  @override
  String get heldSteeringOnlyYours =>
      'Csak az Ön üzeneteit küldi el. A többiek az íróikra várnak.';

  @override
  String heldSteeringWrittenBy(String name) {
    return 'Írta: $name';
  }

  @override
  String get steeringRefusalNotYours =>
      'Visszatartott üzenetet csak az küldhet el, aki írta, és ezek egyike sem Öné.';

  @override
  String get steeringRefusalNeedsWrite =>
      'Ennek a térnek a tárolóihoz írási jogosultság kell ahhoz, hogy egy más személy nevében futó futtatást irányíthasson.';

  @override
  String get refusalPlanAlreadyDecided =>
      'Ezt a tervet már jóváhagyták, elutasították vagy lecserélték.';

  @override
  String get refusalConversationNotChild =>
      'Csak gyermekbeszélgetés állítható le vagy zárható le így.';

  @override
  String get refusalAgentChildClosed =>
      'Ez a gyermekbeszélgetés le van zárva, nem fogad több üzenetet.';

  @override
  String get refusalConversationChildTarget =>
      'Gyermekbeszélgetés itt nem használható. Válassza ki azt a beszélgetést, amelyhez tartozik.';

  @override
  String get refusalConversationChildMode =>
      'Gyermekbeszélgetés módja nem módosítható.';

  @override
  String get refusalConversationChildArchive =>
      'A gyermekbeszélgetés a hozzá tartozó beszélgetéssel együtt archiválódik. Helyette zárja le.';

  @override
  String get refusalConversationChildFork =>
      'Gyermekbeszélgetés nem ágaztatható el. Helyette a főbeszélgetést ágaztassa el.';

  @override
  String get refusalAgentTurnCeiling =>
      'Ez a beszélgetés és gyermekbeszélgetései annyi üzenetet küldtek, amennyit egy kör megenged. Próbálja újra a főbeszélgetés következő körének indulása után.';

  @override
  String get refusalAgentBusBusy =>
      'Ez a beszélgetés és gyermekbeszélgetései foglaltak. Próbálja újra egy pillanat múlva.';

  @override
  String get refusalAgentRosterFull =>
      'Ennek a beszélgetésnek annyi gyermekbeszélgetése van, amennyit tartani tud. Előbb zárjon be egyet.';

  @override
  String get refusalAgentTitleTaken =>
      'Egy másik gyermekbeszélgetésnek már van ilyen címe itt.';

  @override
  String get refusalAgentTitleInvalid =>
      'A gyermekbeszélgetés címének 1 és 80 karakter közötti hosszúságúnak kell lennie, és nem lehet parent, all vagy you.';

  @override
  String get refusalRunSettingsUnavailable =>
      'Ez a munkaterület már nem tudja futtatni ezt a modellt. Válasszon másik modellt, és próbálja újra.';

  @override
  String get refusalRunSettingsDefaultUnavailable =>
      'A munkaterület alapértelmezett modellje nem futhat ezen a szerveren. Válassz modellt ehhez a beszélgetéshez, vagy módosítsd az alapértelmezettet a Beállítások → Munkaterület → Modellek menüpontban az asztali vagy webalkalmazásban.';

  @override
  String get refusalGoalCheckerUnavailable =>
      'Ez a munkaterület nem tudja futtatni ezt az ellenőrzőmodellt. Válasszon másik ellenőrzőt.';

  @override
  String get refusalApprovalAuthorityRequired =>
      'Erre a kérésre csak az a személy válaszolhat, akinek az ügynök dolgozik, vagy munkaterület-adminisztrátor.';

  @override
  String get refusalPersonAnswersEveryTime =>
      'Ez a fajta művelet mindig kérdez. Szabály nem engedélyezheti.';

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
  String workRowSchedulePaused(String name, String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'unnamed':
          '$name szüneteltette ennek a beszélgetésnek az ügynökének ütemezését.',
      'other': '$name szüneteltette $agent ütemezését.',
    });
    return '$_temp0';
  }

  @override
  String get goalVerdictObjective => 'A célkitűzés egészében';

  @override
  String get notifDigestRequest => 'Az Ön válaszára vár';

  @override
  String get mobileTicketAssigneesLoadFailed =>
      'A munkaterület személyeit nem sikerült betölteni';

  @override
  String get mobileTicketNoAssignees =>
      'Nincs senki ebben a munkaterületen, akinek hozzá lehetne rendelni';

  @override
  String get mobileTicketUnassign => 'Hozzárendelés megszüntetése';

  @override
  String get ticketStartWithAi => 'Indítás AI-val';

  @override
  String get ticketOpenAiConversation => 'AI-beszélgetés megnyitása';

  @override
  String get ticketStartNoModel =>
      'Nincs modell, amellyel el lehetne indítani. Előbb állítson be munkaterület-alapértelmezett modellt az asztali alkalmazásban.';

  @override
  String get ticketStartClosed => 'Ez a jegy le van zárva.';

  @override
  String get ticketStartNoSpace =>
      'Ennek a jegynek nincs tere, ahol dolgozni lehetne.';

  @override
  String get ticketStartAlreadyStarted =>
      'Egy beszélgetés már dolgozik ezen a jegyen.';

  @override
  String get runSettingsTitle => 'Modell';

  @override
  String get runSettingsModelsFailed => 'A modelleket nem sikerült betölteni';

  @override
  String get runSettingsNoModels =>
      'Nincs elérhető modell. Csatlakoztasson szolgáltatót az asztali alkalmazásban.';

  @override
  String get runSettingsEffort => 'Erőfeszítés';

  @override
  String get runSettingsEffortDefault => 'Alapértelmezett';

  @override
  String get runSettingsWorkspaceDefault =>
      'Munkaterület alapértelmezettjének használata';

  @override
  String get runSettingsNoWorkspaceDefault =>
      'Nincs munkaterület-alapértelmezett beállítva';

  @override
  String get runSettingsPickModel => 'Válasszon modellt';

  @override
  String get runSettingsProviderSignIn => 'Jelentkezz be egy szolgáltatóba';

  @override
  String get runSettingsProviderMissing => 'Nincs elérhető modell';

  @override
  String get composerProviderNoticeOwner =>
      'Ebben a munkaterületen még nem futhat modell. Jelentkezz be egy modellszolgáltatóba a Beállítások → Szerver → Modellszolgáltatók menüpontban az asztali vagy a webes alkalmazásban, hogy ügynökkel beszélgethess.';

  @override
  String get composerProviderNoticeMember =>
      'Ebben a munkaterületen még nem futhat modell. Kérd meg a szerver tulajdonosát, hogy jelentkezzen be egy modellszolgáltatóba, hogy ügynökkel beszélgethess.';

  @override
  String get composerModelsUnknownNotice =>
      'A munkaterület futtatható modelljeinek listáját nem sikerült beolvasni. Üzenetet így is küldhetsz.';

  @override
  String get runSettingsModelsUnreadable =>
      'A modellszolgáltatók adatait most nem sikerült beolvasni, ezért nincs listázható modell. Próbáld újra.';

  @override
  String runSettingsLanesUnread(String lanes) {
    return 'Nem sikerült beolvasni a következők modelljeit: $lanes.';
  }

  @override
  String runSettingsChipSemantics(String model) {
    return 'Modell: $model. Modell módosítása';
  }

  @override
  String get runSettingsDefaultMarker => 'alapértelmezett';

  @override
  String get agentAssistant => 'Asszisztens';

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
  String get agentMessageShowMore => 'Több megjelenítése';

  @override
  String get agentMessageShowLess => 'Kevesebb megjelenítése';

  @override
  String get progressSubAgentIdle => 'Tétlen';

  @override
  String get progressSubAgentStopped => 'Leállítva';

  @override
  String get progressSubAgentReadOnly => 'Csak olvasható';

  @override
  String get progressStopSubAgent => 'Leállítás';

  @override
  String get progressChildConversations => 'Gyermekbeszélgetések';

  @override
  String get progressNoChildConversations =>
      'Ennek a beszélgetésnek az ügynöke még nem indított gyermekbeszélgetéseket';

  @override
  String get progressChildQueued => 'Sorban áll';

  @override
  String progressOpenChild(String title) {
    return '$title megnyitása';
  }

  @override
  String progressStopChildTitle(String title) {
    return '$title leállítása?';
  }

  @override
  String get progressStopChildBody =>
      'Az élő futtatása leáll. A gyermekbeszélgetés nyitva marad, és akkor fut újra, amikor írnak bele.';

  @override
  String get progressCloseChild => 'Lezárás';

  @override
  String progressCloseChildTitle(String title) {
    return 'Bezárod a(z) $title gyermekbeszélgetést?';
  }

  @override
  String get progressCloseChildBody =>
      'Futása leáll, a függőben lévő ébresztései pedig törlődnek. A szülőbeszélgetés már nem írhat bele; ha te írsz bele, újra megnyílik.';

  @override
  String get progressRunChecker => 'Ellenőrző';

  @override
  String get progressRunSubagent => 'Alügynök';

  @override
  String get goalCheckerDefault => 'Alapértelmezett ellenőrző';

  @override
  String get goalCheckerDefaultDetail =>
      'A tér ellenőrzője vagy a beszélgetés modellje';

  @override
  String goalCheckerModel(String model) {
    return 'Ellenőrzi: $model';
  }

  @override
  String get workModel => 'Modell';

  @override
  String get workModelConversation => 'A beszélgetés modellje';

  @override
  String get workModelConversationDetail =>
      'Az, amelyen a beszélgetés fut, vagy a munkaterület alapértelmezettje';

  @override
  String get refusalConversationArchived =>
      'Ez a beszélgetés archivált. Az ügynök újraindításához vond vissza az archiválást.';

  @override
  String get refusalSpaceArchived =>
      'Ez a tér archivált. Az ügynökei újraindításához állítsd vissza.';

  @override
  String get childStateHeld => 'Visszatartva';

  @override
  String get childStateWaiting => 'Várakozik';

  @override
  String get workRunSettingsMissing =>
      'Előbb válasszon modellt: ennek a beszélgetésnek nincs, a munkaterületnek pedig nincs alapértelmezettje.';
}
