// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Norwegian Bokmål (`nb`).
class AppLocalizationsNb extends AppLocalizations {
  AppLocalizationsNb([String locale = 'nb']) : super(locale);

  @override
  String get appTitle => 'Control Center';

  @override
  String get back => 'Tilbake';

  @override
  String get cancel => 'Avbryt';

  @override
  String get retry => 'Prøv på nytt';

  @override
  String get tryAgain => 'Prøv på nytt';

  @override
  String get settings => 'Innstillinger';

  @override
  String get refresh => 'Oppdater';

  @override
  String get approve => 'Godkjenn';

  @override
  String get deny => 'Nekt';

  @override
  String get continueLabel => 'Fortsett';

  @override
  String get agentQuestionHeader => 'Spørsmål til deg';

  @override
  String get agentQuestionAnsweredLabel => 'Besvart';

  @override
  String get agentQuestionSkip => 'Hopp over';

  @override
  String get agentQuestionSkippedLabel => 'Hoppet over';

  @override
  String get agentQuestionFreeformHint => 'Skriv svaret ditt…';

  @override
  String get agentApprovalRequired => 'Godkjenning kreves';

  @override
  String get copyCommand => 'Kopier kommando';

  @override
  String get approveAndRemember => 'Godkjenn i 8 timer';

  @override
  String get decline => 'Avslå';

  @override
  String get confirm => 'Bekreft';

  @override
  String get send => 'Send';

  @override
  String get close => 'Lukk';

  @override
  String get expand => 'Utvid';

  @override
  String get zoomIn => 'Zoom inn';

  @override
  String get zoomOut => 'Zoom ut';

  @override
  String get resetZoom => 'Tilbakestill zoom';

  @override
  String get scanQrPrompt =>
      'Skann QR-koden fra Control Center for å pare denne telefonen.';

  @override
  String get scanQrHelp =>
      'Åpne kameraet og pek det mot QR-koden som vises i Control Center. Denne telefonen kobler seg direkte over en privat lenke.';

  @override
  String get connectingToMac => 'Kobler til Control Center…';

  @override
  String get connectingDetail => 'Oppretter en sikker, direkte lenke.';

  @override
  String get identityChangedTitle => 'Serveridentiteten er endret';

  @override
  String get identityChangedBody =>
      'Denne serveren samsvarer ikke lenger med identiteten som ble lagret da du paret. Det kan bety at serveren ble installert på nytt — eller at noe avlytter tilkoblingen. For sikkerhets skyld kobler ikke denne enheten til. Fjern paringen, og skann deretter en ny QR-kode fra Control Center for å pare på nytt.';

  @override
  String get removePairing => 'Fjern paring';

  @override
  String get couldntConnect => 'Kunne ikke koble til';

  @override
  String get pendingPairingTitle => 'Koble til denne serveren?';

  @override
  String get pendingPairingBody =>
      'En lenke ba Control Center om å pare med denne serveren. Fortsett bare hvis du startet det selv.';

  @override
  String get connect => 'Koble til';

  @override
  String get failureNotPaired =>
      'Ikke paret — skann QR-koden fra Control Center';

  @override
  String get failureUnreachable =>
      'Nådde ikke serveren på noen sti — sjekk at den kjører, eller prøv samme nettverk';

  @override
  String get failureIdentityChanged =>
      'Serveridentiteten er endret — hvis den ble installert på nytt, par denne enheten på nytt';

  @override
  String get failureAuthRejected =>
      'Serveren avviste denne enheten — par den på nytt fra Control Center';

  @override
  String get failureUnknown =>
      'Kunne ikke koble til — trykk for å prøve på nytt';

  @override
  String get statusConnected => 'Tilkoblet';

  @override
  String get statusConnecting => 'Kobler til';

  @override
  String get statusOffline => 'Frakoblet';

  @override
  String get statusIdentityMismatch => 'Identitetsavvik';

  @override
  String get statusNotPaired => 'Ikke paret';

  @override
  String get statusConfirmPairing => 'Bekreft paring';

  @override
  String get connectionFailed => 'Tilkoblingen mislyktes';

  @override
  String get identityMismatchBanner =>
      'Serveridentiteten er endret — tilkoblingen ble stoppet. Par denne enheten på nytt for å fortsette.';

  @override
  String get tabInbox => 'Innboks';

  @override
  String get tabTickets => 'Saker';

  @override
  String get tabChat => 'Chat';

  @override
  String get tabPrs => 'PRs';

  @override
  String get tabCalendar => 'Kalender';

  @override
  String get tabNews => 'Nyheter';

  @override
  String tabWaitingCount(String label, int count) {
    return '$label, $count venter';
  }

  @override
  String get updateAvailable => 'En ny Control Center er tilgjengelig';

  @override
  String get appearance => 'Utseende';

  @override
  String get language => 'Språk';

  @override
  String get device => 'Enhet';

  @override
  String get themeSystem => 'System';

  @override
  String get themeLight => 'Lys';

  @override
  String get themeDark => 'Mørk';

  @override
  String get languageSystem => 'System';

  @override
  String get disconnectTapAgain =>
      'Trykk igjen for å koble denne enheten fra Control Center';

  @override
  String get disconnectDevice => 'Koble fra denne enheten';

  @override
  String get disconnect => 'Koble fra';

  @override
  String get chooseWorkspace => 'Velg arbeidsområde';

  @override
  String get workspaces => 'Arbeidsområder';

  @override
  String get workspacesLoadFailed => 'Kunne ikke laste arbeidsområder';

  @override
  String get noWorkspacesYet => 'Ingen arbeidsområder ennå';

  @override
  String selectWorkspace(String name) {
    return 'Velg $name';
  }

  @override
  String get inboxLoadFailed => 'Kunne ikke laste innboksen';

  @override
  String get allCaughtUp => 'Du er à jour';

  @override
  String get inboxNothingWaiting =>
      'Ingenting er blokkert, og ingen pull request venter på deg.';

  @override
  String get blocked => 'Blokkert';

  @override
  String get sectionNeedsYourReview => 'Trenger gjennomgangen din';

  @override
  String get sectionReturnedToYou => 'Returnert til deg';

  @override
  String get sectionApprovedAndReady => 'Godkjent og klare';

  @override
  String get sectionYourDrafts => 'Dine utkast';

  @override
  String get sectionWaitingForReviewers => 'Venter på reviewere';

  @override
  String get sectionMergingAndMerged => 'Sammenslåing og nylig slått sammen';

  @override
  String get sectionWaitingForAuthor => 'Venter på forfatter';

  @override
  String waitingAgo(String ago) {
    return 'venter $ago';
  }

  @override
  String get openConversation => 'Åpne samtalen';

  @override
  String get calendarLoadFailed => 'Kunne ikke laste kalenderen';

  @override
  String get nothingScheduled => 'Ingenting planlagt';

  @override
  String get calendarEmptyDescription =>
      'Hendelser fra de tilkoblede kalenderne vises her.';

  @override
  String get agenda => 'Agenda';

  @override
  String get syncCalendarsNow => 'Synkroniser kalendere nå';

  @override
  String get event => 'Hendelse';

  @override
  String get eventNotFound => 'Hendelsen ble ikke funnet';

  @override
  String get eventNotFoundDescription =>
      'Den kan ligge utenfor agendavinduet, eller være fjernet oppstrøms.';

  @override
  String get joinMeeting => 'Bli med i møte';

  @override
  String attendeesCount(int count) {
    return 'Deltakere ($count)';
  }

  @override
  String get details => 'Detaljer';

  @override
  String get allDay => 'Hele dagen';

  @override
  String get happeningNow => 'Pågår nå';

  @override
  String inDuration(String duration) {
    return 'Om $duration';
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
  String get attendeeAccepted => 'akseptert';

  @override
  String get attendeeDeclined => 'avslått';

  @override
  String get attendeeMaybe => 'kanskje';

  @override
  String get attendeeNoReply => 'ingen svar';

  @override
  String get organizer => 'arrangør';

  @override
  String get calendarNoAccounts =>
      'Ingen kalender er tilkoblet for dette arbeidsområdet. Koble til én fra skrivebordsappen — innloggingen lagrer tokenet på serveren.';

  @override
  String get calendarReauthNeeded =>
      'En kalenderkonto må kobles til på nytt — det du ser under kan være utdatert. Koble den til på nytt fra skrivebordsappen.';

  @override
  String get spacesLoadFailed => 'Kunne ikke laste områder';

  @override
  String get noSpaces => 'Ingen områder';

  @override
  String get spacesEmptyDescription =>
      'Områder i dette arbeidsområdet vises her.';

  @override
  String get newSpaceFolder => 'Ny mappe';

  @override
  String get folderName => 'Mappenavn';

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
  String get create => 'Opprett';

  @override
  String get otherSpaces => 'Andre områder';

  @override
  String get folderUpdateFailed => 'Kunne ikke oppdatere mappene';

  @override
  String get thread => 'Tråd';

  @override
  String get agentWorking => 'Agenten jobber';

  @override
  String get messagesLoadFailed => 'Kunne ikke laste meldinger';

  @override
  String get noMessagesYet => 'Ingen meldinger ennå';

  @override
  String get noMessagesDescription => 'Send en melding for å starte samtalen.';

  @override
  String get agentResponding => 'Agenten svarer';

  @override
  String get agentFinished => 'Agent ferdig';

  @override
  String attachmentsTooLarge(int count, String names) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$names er for store til å sendes herfra.',
      one: '$names er for stor til å sendes herfra.',
    );
    return '$_temp0';
  }

  @override
  String get teammate => 'Kollega';

  @override
  String get systemSender => 'System';

  @override
  String get agent => 'Agent';

  @override
  String get attachFile => 'Legg ved en fil';

  @override
  String get messageHint => 'Melding';

  @override
  String get articlesLoadFailed => 'Kunne ikke laste artikler';

  @override
  String get noArticles => 'Ingen artikler';

  @override
  String get articlesEmptyDescription =>
      'Nye artikler vises her etter hvert som strømmene oppdateres.';

  @override
  String get unread => 'Ulest';

  @override
  String get allFeeds => 'Alle strømmer';

  @override
  String get save => 'Lagre';

  @override
  String get unsave => 'Fjern lagring';

  @override
  String get readFullArticle => 'Les hele artikkelen';

  @override
  String get ticketsLoadFailed => 'Kunne ikke laste saker';

  @override
  String get noTickets => 'Ingen saker';

  @override
  String get ticketsEmptyDescription =>
      'Saker i dette arbeidsområdet vises her.';

  @override
  String get all => 'Alle';

  @override
  String get ticket => 'Sak';

  @override
  String get ticketLoadFailed => 'Kunne ikke laste saken';

  @override
  String assignedTo(String name) {
    return 'Tildelt $name';
  }

  @override
  String get openInBrowser => 'Åpne i nettleser';

  @override
  String get status => 'Status';

  @override
  String get assign => 'Tildel';

  @override
  String get reassign => 'Tildel på nytt';

  @override
  String get statusOpen => 'Åpen';

  @override
  String get statusInProgress => 'Pågår';

  @override
  String get statusBlocked => 'Blokkert';

  @override
  String get statusInReview => 'Til gjennomgang';

  @override
  String get statusDone => 'Ferdig';

  @override
  String get statusBacklog => 'Backlog';

  @override
  String get lensNeedsMe => 'Trenger meg';

  @override
  String get lensMine => 'Mine';

  @override
  String get prsLoadFailed => 'Kunne ikke laste pull requests';

  @override
  String get noOpenPullRequests => 'Ingen åpne pull requests';

  @override
  String get nothingWaitingOnReview => 'Ingenting venter på gjennomgangen din';

  @override
  String get noOwnOpenPullRequests => 'Du har ingen åpne pull requests';

  @override
  String get nothingBlocked => 'Ingenting er blokkert';

  @override
  String get prsEmptyDescription =>
      'Pull requests fra repoene i dette arbeidsområdet vises her.';

  @override
  String get refreshPullRequests => 'Oppdater pull requests';

  @override
  String get noForgeConnected =>
      'Ingen forge er tilkoblet på serveren, så ingen pull requests kan hentes. Koble til én fra skrivebordsappen.';

  @override
  String get draft => 'Utkast';

  @override
  String get merged => 'Sammenslått';

  @override
  String get closed => 'Lukket';

  @override
  String get open => 'Åpen';

  @override
  String get approved => 'Godkjent';

  @override
  String get changesRequested => 'Endringer forespurt';

  @override
  String get reviewRequired => 'Gjennomgang kreves';

  @override
  String get checksPassing => 'Sjekker består';

  @override
  String get checksFailing => 'Sjekker feiler';

  @override
  String get checksRunning => 'Sjekker kjører';

  @override
  String prSemanticLabel(String title, String status) {
    return '$title, $status';
  }

  @override
  String get pullRequest => 'Pull request';

  @override
  String get prLoadFailed => 'Kunne ikke laste denne pull requesten';

  @override
  String get openOnForge => 'Åpne på forge';

  @override
  String get requestChangesNeedsComment =>
      'Legg til en kommentar som forklarer hva som må endres.';

  @override
  String get conversation => 'Samtale';

  @override
  String get files => 'Filer';

  @override
  String get checks => 'Sjekker';

  @override
  String labelWithCount(String label, int count) {
    return '$label ($count)';
  }

  @override
  String filesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count filer',
      one: '1 fil',
    );
    return '$_temp0';
  }

  @override
  String commitsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count commits',
      one: '1 commit',
    );
    return '$_temp0';
  }

  @override
  String get conflicts => 'Konflikter';

  @override
  String get reviewers => 'Reviewere';

  @override
  String get noDescriptionNoComments =>
      'Ingen beskrivelse og ingen kommentarer ennå.';

  @override
  String get noChangedFiles => 'Ingen endrede filer.';

  @override
  String get noChecksReported => 'Ingen sjekker rapportert for head-commiten.';

  @override
  String get reviewCommentHint => 'Legg igjen en review-kommentar…';

  @override
  String get comment => 'Kommentar';

  @override
  String get commentPosted => 'Kommentar publisert';

  @override
  String get request => 'Be om';

  @override
  String get squashAndMerge => 'Squash og slå sammen';

  @override
  String noActionsAvailable(String status) {
    return '$status — ingen handlinger tilgjengelig.';
  }

  @override
  String get reviewApproved => 'godkjente';

  @override
  String get reviewRequestedChanges => 'ba om endringer';

  @override
  String get reviewCommented => 'gjennomgikk';

  @override
  String get reviewPending => 'ventende';

  @override
  String get unknownAuthor => 'ukjent';

  @override
  String get githubBotAccount => 'Bot';

  @override
  String hideDiffFor(String file) {
    return 'Skjul diffen for $file';
  }

  @override
  String showDiffFor(String file) {
    return 'Vis diffen for $file';
  }

  @override
  String get checkRunning => 'kjører';

  @override
  String get checkPassed => 'bestått';

  @override
  String get checkFailed => 'mislyktes';

  @override
  String get checkCancelled => 'avbrutt';

  @override
  String get checkSkipped => 'hoppet over';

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
      'Ingen tekst-diff for denne filen — den er binær, eller for stor til at forge kan returnere én.';

  @override
  String showRemainingLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Vis de gjenværende $count linjene',
      one: 'Vis den gjenværende linjen',
    );
    return '$_temp0';
  }

  @override
  String unchangedLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count uendrede linjer',
      one: '1 uendret linje',
    );
    return '$_temp0';
  }

  @override
  String get jumpToLatest => 'Hopp til siste';

  @override
  String get streaming => 'Strømmer';

  @override
  String get working => 'Jobber';

  @override
  String get input => 'Inndata';

  @override
  String get output => 'Utdata';

  @override
  String get now => 'nå';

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
  String get today => 'I dag';

  @override
  String get tomorrow => 'I morgen';

  @override
  String get yesterday => 'I går';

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
  String get mobileConversations => 'Samtaler';

  @override
  String get mobileNewConversation => 'Ny samtale';

  @override
  String get mobileConversationName => 'Samtalenavn';

  @override
  String get mobileRename => 'Gi nytt navn';

  @override
  String get mobileManageSpace => 'Administrer område';

  @override
  String get mobileArchived => 'Arkivert';

  @override
  String get mobileSearchMessages => 'Søk i alle meldinger i dette området';

  @override
  String get mobileSearch => 'Søk';

  @override
  String get mobileNoResults => 'Ingen resultater';

  @override
  String get mobileReopen => 'Åpne på nytt';

  @override
  String get mobileArchive => 'Arkiver';

  @override
  String get mobileProgress => 'Fremdrift og kontekst';

  @override
  String get mobileReadFailed => 'Kunne ikke merke samtalen som lest';

  @override
  String get mobileSendFailed =>
      'Meldingen ble ikke sendt. Utkastet ditt er fortsatt her.';

  @override
  String get sentAttachmentUnavailable => 'Vedlegg utilgjengelig';

  @override
  String get sentAttachmentLoadFailed => 'Kunne ikke laste inn vedlegg';

  @override
  String get mobileActionFailed => 'Handling mislyktes';

  @override
  String get mobileRemove => 'Fjern';

  @override
  String get mobileLinkedMessage => 'Lenket melding';

  @override
  String get mobileOlderMessages => 'Eldre meldinger';

  @override
  String get mobileMessageActions => 'Meldingshandlinger';

  @override
  String get mobileOpenThread => 'Åpne tråd';

  @override
  String get mobileCopyLink => 'Kopier lenke';

  @override
  String get mobileStopRun => 'Stopp kjøring';

  @override
  String get mobileStopRunConfirm =>
      'Stoppe denne agentkjøringen? Arbeid som allerede er fullført, beholdes.';

  @override
  String get mobileControlUnsupported =>
      'Kjøringen er fullført eller støtter ikke denne handlingen.';

  @override
  String get mobilePauseRequested => 'Pause er bedt om ved neste turskifte';

  @override
  String get mobileResumed => 'Kjøringen er gjenopptatt';

  @override
  String get mobileStopRequested => 'Stopp er bedt om';

  @override
  String get mobileQueuedMessages => 'Kølagte meldinger';

  @override
  String get mobilePauseRun => 'Sett på pause ved neste tur';

  @override
  String get mobileResumeRun => 'Fortsett';

  @override
  String get mobileEditQueued => 'Rediger kølagt melding';

  @override
  String get mobileSteerNow => 'Styr nå';

  @override
  String get mobileMoveUp => 'Flytt opp';

  @override
  String get mobileMoveDown => 'Flytt ned';

  @override
  String get mobileQueueChanged =>
      'Køen er endret, eller kjøringen kan ikke styres underveis. Oppdater og prøv igjen.';

  @override
  String get mobileActivity => 'Aktivitet';

  @override
  String get mobilePermissions => 'Tillatelser og revisjonslogg';

  @override
  String get mobileGoals => 'Overvåkede mål';

  @override
  String get mobileCredentials => 'Tilkoblinger og tilgangsopplysninger';

  @override
  String get mobileWorkspaceUnavailable =>
      'Arbeidsområdet er utilgjengelig, eller du har ikke lenger tilgang.';

  @override
  String get mobilePrReviewThreads => 'Gjennomgangstråder';

  @override
  String get mobilePrThreadsLoadFailed => 'Kunne ikke laste gjennomgangstråder';

  @override
  String get mobilePrNoReviewThreads => 'Ingen gjennomgangstråder i koden ennå';

  @override
  String get mobilePrCommentPermissionDenied =>
      'Du har ikke tillatelse til å kommentere i dette arkivet.';

  @override
  String get mobilePrPermissionChecking => 'Sjekker kommentartillatelser …';

  @override
  String get mobilePrPermissionLoadFailed =>
      'Kunne ikke sjekke kommentartillatelser. Prøv igjen for å kommentere.';

  @override
  String mobilePrThreadLine(String side, String line) {
    return '$side linje $line';
  }

  @override
  String get mobilePrOriginalSide => 'Opprinnelig';

  @override
  String get mobilePrSelectCommentLine => 'Velg en linje å kommentere';

  @override
  String get mobilePrUpdatedSide => 'Oppdatert';

  @override
  String get mobilePrThreadResolved => 'Løst';

  @override
  String get mobilePrReplyHint => 'Skriv et svar …';

  @override
  String get mobilePrCommentRequired => 'Skriv en kommentar før du publiserer.';

  @override
  String get mobilePrReply => 'Svar';

  @override
  String get mobilePrReopenThread => 'Åpne tråden igjen';

  @override
  String get mobilePrResolveThread => 'Løs tråden';

  @override
  String get mobilePrResolvePermissionDenied =>
      'Bare forfatteren av pull requesten eller noen med skrivetilgang kan løse denne tråden.';

  @override
  String mobilePrCommentOnLine(String side, String line) {
    return 'Kommenter på $side linje $line';
  }

  @override
  String get mobilePrInlineCommentHint => 'Skriv en kommentar i koden …';

  @override
  String get mobilePrPostInlineComment => 'Publiser kommentar';

  @override
  String get mobilePrCommentUnavailable =>
      'Kommentarer i koden er ikke tilgjengelige for denne pull requesten.';

  @override
  String get mobilePrPatchUnavailable =>
      'Kodeverten leverte ingen tekstbasert endringsoversikt for denne filen.';

  @override
  String get mobilePrNoPatchForFile =>
      'Endringsoversikten for denne filen er ikke tilgjengelig.';

  @override
  String get mobileTicketNew => 'Ny sak';

  @override
  String get mobileTicketCreate => 'Opprett sak';

  @override
  String get mobileTicketEdit => 'Rediger sak';

  @override
  String get mobileTicketTitle => 'Tittel';

  @override
  String get mobileTicketTitleRequired =>
      'Skriv inn en tittel for å lagre saken.';

  @override
  String get mobileTicketDescription => 'Beskrivelse';

  @override
  String get mobileTicketMarkdownHint => 'Legg til detaljer i Markdown';

  @override
  String get mobileTicketPriority => 'Prioritet';

  @override
  String get mobileTicketPriorityNone => 'Ingen prioritet';

  @override
  String get mobileTicketPriorityUrgent => 'Haster';

  @override
  String get mobileTicketPriorityHigh => 'Høy';

  @override
  String get mobileTicketPriorityMedium => 'Middels';

  @override
  String get mobileTicketPriorityLow => 'Lav';

  @override
  String get mobileTicketLabels => 'Etiketter';

  @override
  String get mobileTicketLabelsHint => 'Én etikett per linje';

  @override
  String get mobileTicketLabelsHelp => 'Skriv hver etikett på en egen linje.';

  @override
  String mobileTicketWorkspaceProvider(String provider) {
    return 'Registrert i $provider';
  }

  @override
  String get mobileTicketProviderLocal => 'Control Center';

  @override
  String get mobileTicketUnassigned => 'Ikke tildelt';

  @override
  String get mobileTicketAssignedFilter => 'Tildelt';

  @override
  String get mobileTicketSearch => 'Søk i saker';

  @override
  String get mobileTicketSearchHint =>
      'Tittel, nøkkel, beskrivelse, etikett eller ansvarlig';

  @override
  String get mobileTicketClearSearch => 'Tøm sakssøk';

  @override
  String get mobileTicketNoMatches => 'Ingen treff blant sakene';

  @override
  String get mobileTicketAdjustFilters =>
      'Prøv et annet søk eller endre filtrene.';

  @override
  String get mobileTicketClearFilters => 'Fjern filtre';

  @override
  String get mobileTicketNotFound => 'Fant ikke saken';

  @override
  String get mobileTicketNotFoundDescription =>
      'Saken kan være slettet eller flyttet ut av dette arbeidsområdet.';

  @override
  String get mobileTicketWorkspaceChanged =>
      'Arbeidsområdet er endret. Gå tilbake til det gjeldende arbeidsområdet før du lagrer.';

  @override
  String get mobileTicketOpenLinkedSpace => 'Åpne tilknyttet område';

  @override
  String get mobileTicketReadOnly =>
      'Du må være medlem av arbeidsområdet for å endre saker.';

  @override
  String get permissionTitle => 'Tillatelser';

  @override
  String get permissionWorkspaceFailed => 'Kunne ikke laste arbeidsområdet';

  @override
  String get permissionNoWorkspace =>
      'Velg et arbeidsområde for å se tillatelser.';

  @override
  String get permissionLoading => 'Laster tillatelser …';

  @override
  String get permissionScopeDescription =>
      'Se hvordan hver handling avgjøres på dette nivået. Regler for arbeidsområdet kan arves av agenter og områder.';

  @override
  String get permissionScope => 'Regelomfang';

  @override
  String get permissionWorkspaceScope => 'Arbeidsområde';

  @override
  String get permissionSpaceScope => 'Område';

  @override
  String get permissionTargetsFailed =>
      'Kunne ikke laste mål for regelomfanget';

  @override
  String get permissionNoTargets =>
      'Ingen mål er tilgjengelige på dette nivået.';

  @override
  String get permissionRoleFailed =>
      'Kunne ikke bekrefte rollen din i arbeidsområdet';

  @override
  String get permissionMemberRequired =>
      'Du må være medlem av arbeidsområdet for å se reglene.';

  @override
  String get permissionRulesFailed => 'Kunne ikke laste reglene';

  @override
  String get permissionAuditAdminOnly =>
      'Autorisasjonshistorikk er bare tilgjengelig for administratorer av arbeidsområdet.';

  @override
  String get permissionAllow => 'Tillat';

  @override
  String get permissionAsk => 'Spør først';

  @override
  String get permissionDeny => 'Nekt';

  @override
  String get permissionFileDelete => 'Slett filer';

  @override
  String get permissionFileWriteOutsideWorktree => 'Skriv utenfor arbeidstreet';

  @override
  String get permissionGitCommit => 'Opprett commit';

  @override
  String get permissionGitPush => 'Push committer';

  @override
  String get permissionPrCreate => 'Opprett pull requests';

  @override
  String get permissionPrPublish => 'Oppdater eller slå sammen pull requests';

  @override
  String get permissionVendorSyncWrite =>
      'Skriv til et eksternt oppfølgingssystem';

  @override
  String get permissionNetworkEgress => 'Få tilgang til nettverket';

  @override
  String get permissionSecretAccess => 'Få tilgang til hemmeligheter';

  @override
  String get permissionPackageInstall => 'Installer pakker';

  @override
  String get permissionProcessSpawn => 'Start prosesser';

  @override
  String get permissionWorkspaceMutation => 'Endre arbeidsområdet';

  @override
  String get permissionEnclosureControl => 'Kontroller det isolerte miljøet';

  @override
  String get permissionChangeFailed => 'Kunne ikke endre regelen';

  @override
  String get permissionEffectiveDescription =>
      'Gjelder på dette nivået uten handlingsargumenter. Betingede tillatelser nedenfor gjelder bare forespørsler som oppfyller vilkårene. Serveren tar den endelige avgjørelsen.';

  @override
  String get permissionScopedGrants => 'Regler på dette nivået';

  @override
  String get permissionModePreset => 'Modusforhåndsvalg';

  @override
  String get permissionBuiltInDefault => 'Innebygd standard';

  @override
  String get permissionRemembered => 'Stående godkjenning';

  @override
  String get permissionSource => 'Kilde';

  @override
  String permissionSetAtThisScope(String source) {
    return '$source · angitt her';
  }

  @override
  String permissionInheritedFrom(String source) {
    return '$source · arvet';
  }

  @override
  String permissionExpiresAt(String date) {
    return 'Utløper $date';
  }

  @override
  String get permissionSetHere => 'Angi en regel her';

  @override
  String get permissionConfirmRevoke => 'Bekreft tilbakekalling';

  @override
  String get permissionRevokeRule => 'Tilbakekall regel';

  @override
  String permissionCommandPrefix(String prefix) {
    return 'Kommandoprefiks: $prefix';
  }

  @override
  String get permissionNoExpiry => 'Utløper ikke';

  @override
  String get permissionExpired => 'Utløpt';

  @override
  String get permissionExplicitRule => 'Eksplisitt regel';

  @override
  String get permissionEnforcementAdvisory =>
      'Veiledende: «Spør først»-regler loggføres uten å spørre';

  @override
  String get permissionEnforcementSoft =>
      'Myk håndheving: overstyring krever autorisasjon';

  @override
  String get permissionEnforcementHard =>
      'Streng håndheving: kan ikke overstyres';

  @override
  String permissionPaths(String paths) {
    return 'Filstier: $paths';
  }

  @override
  String permissionRefs(String refs) {
    return 'Git-referanser: $refs';
  }

  @override
  String permissionHosts(String hosts) {
    return 'Verter: $hosts';
  }

  @override
  String permissionCommands(String commands) {
    return 'Kommandoer: $commands';
  }

  @override
  String permissionTools(String tools) {
    return 'Verktøy: $tools';
  }

  @override
  String get permissionNotInEffect =>
      'Uten virkning når denne handlingen er nektet';

  @override
  String permissionMaxCount(String count) {
    return 'Maksimalt antall: $count';
  }

  @override
  String permissionMaxCents(String cents) {
    return 'Maksimalt antall cent: $cents';
  }

  @override
  String get permissionAuditHeading => 'Autorisasjonshistorikk';

  @override
  String get permissionAuditDescription =>
      'Nylige avgjørelser registrert av serveren. Bare administratorer kan se loggen eller kontrollere hashkjeden.';

  @override
  String permissionOnBehalfOf(String user) {
    return 'på vegne av $user';
  }

  @override
  String get permissionPrompted => 'Menneskelig godkjenning forespurt';

  @override
  String get permissionVerifyChain => 'Kontroller loggkjeden';

  @override
  String get permissionVerifyFailed => 'Kunne ikke kontrollere loggkjeden';

  @override
  String permissionChainIntact(String count) {
    return 'Kjeden er intakt · $count oppføringer kontrollert';
  }

  @override
  String permissionChainBroken(String sequence, String reason) {
    return 'Kjeden er brutt ved oppføring $sequence: $reason';
  }

  @override
  String get permissionAuditEmpty =>
      'Ingen autorisasjonsavgjørelser er registrert ennå.';

  @override
  String get permissionAuditFailed =>
      'Kunne ikke laste autorisasjonshistorikken';

  @override
  String get mobilePlanMissing =>
      'Denne planen er ikke lenger tilgjengelig i dette arbeidsområdet.';

  @override
  String get mobilePlanProposed => 'Venter på gjennomgang';

  @override
  String get mobilePlanApproved => 'Godkjent';

  @override
  String get mobilePlanRejected => 'Avvist';

  @override
  String get mobilePlanSuperseded => 'Erstattet';

  @override
  String get mobilePlanSteps => 'Trinn';

  @override
  String get mobilePlanNoSteps => 'Ingen trinn ble sendt inn for denne planen.';

  @override
  String get mobilePlanAssumptions => 'Avklaringer';

  @override
  String mobilePlanDependsOn(String keys) {
    return 'Avhenger av $keys';
  }

  @override
  String get mobilePlanReject => 'Avvis plan';

  @override
  String get mobilePlanRejectConfirm =>
      'Avvise denne planen? Den vil ikke bli kjørt.';

  @override
  String get mobilePlanApproveAndRun => 'Godkjenn og kjør';

  @override
  String get mobilePlanApproveConfirmTitle => 'Godkjenne denne planen?';

  @override
  String get mobilePlanApproveConfirm =>
      'Samtalens agent begynner å utføre den nå. Kjøringen kan medføre kostnader.';

  @override
  String get mobileGoalsTitle => 'Overvåkede mål';

  @override
  String get mobileGoalsLoadFailed => 'Kunne ikke laste overvåkede mål';

  @override
  String get mobileGoalsEmpty => 'Ingen overvåkede mål ennå';

  @override
  String get mobileGoalsEmptyDescription =>
      'Start et mål i et område, eller send /goal i en samtale.';

  @override
  String get mobileGoalMissing =>
      'Dette målet er ikke lenger tilgjengelig i dette arbeidsområdet.';

  @override
  String get mobileGoalActive => 'Aktiv';

  @override
  String get mobileGoalPaused => 'På pause';

  @override
  String get mobileGoalCompleted => 'Fullført';

  @override
  String get mobileGoalFailed => 'Mislyktes';

  @override
  String get mobileGoalCancelled => 'Avbrutt';

  @override
  String get mobileGoalBudgetExhausted => 'Budsjettet er brukt opp';

  @override
  String mobileGoalFailures(String count) {
    return 'Mislykkede kjøringer på rad: $count';
  }

  @override
  String get mobileGoalFailedDescription =>
      'Overvåkeren stoppet etter gjentatte mislykkede kjøringer. Se samtalen for detaljer.';

  @override
  String get mobileGoalPause => 'Sett mål på pause';

  @override
  String get mobileGoalResume => 'Fortsett mål';

  @override
  String get mobileGoalStop => 'Avbryt mål';

  @override
  String get mobileGoalStopConfirm =>
      'Avbryte dette overvåkede målet permanent? Det kan ikke fortsettes.';

  @override
  String get mobileGoalRaiseBudget => 'Øk budsjettet og fortsett';

  @override
  String mobileGoalRaiseTo(String amount) {
    return 'Øk budsjettet til $amount og fortsett';
  }

  @override
  String mobileGoalRaiseConfirm(String oldCap, String newCap) {
    return 'Øke kostnadsgrensen for dette målet fra $oldCap til $newCap og fortsette å bruke penger?';
  }

  @override
  String get mobileGoalOpenConversation => 'Åpne målsamtalen';

  @override
  String get mobileGoalCreate => 'Start overvåket mål';

  @override
  String get mobileGoalChooseSpace => 'Kjør i område';

  @override
  String get mobileGoalNoSpaces => 'Opprett et område før du starter et mål.';

  @override
  String get mobileGoalObjectiveHint =>
      'Hvilket resultat skal agenten jobbe mot?';

  @override
  String get mobileGoalBudgetUsd => 'Kostnadsgrense (USD)';

  @override
  String get mobileGoalCreateInvalid =>
      'Velg et område og en agent, angi et mål og sett en kostnadsgrense i USD som er større enn null.';

  @override
  String mobileGoalCreateConfirm(String cap) {
    return 'Starte et overvåket mål med en maksimal kostnad på $cap? Agenten kan starte umiddelbart.';
  }

  @override
  String get mobileGoalUnavailable =>
      'Tilkoblingen til serveren er ikke klar. Prøv igjen når tilkoblingen er gjenopprettet.';

  @override
  String get mobileGoalConversationMissing =>
      'Den valgte samtalen er ikke lenger tilgjengelig i dette arbeidsområdet.';

  @override
  String get mobileGoalCreateSent =>
      'Målet er startet. Overvåkerens status vises i denne listen.';

  @override
  String get mobileGoalStartRefused =>
      'Ingen målkjøring ble startet. Se samtalen for overvåkerens begrunnelse.';

  @override
  String mobileGoalSelectedSpace(String name) {
    return '$name valgt';
  }

  @override
  String get requestUnavailable =>
      'Denne forespørselen er ikke lenger tilgjengelig i det aktive arbeidsområdet.';

  @override
  String get requestAlreadyResolved => 'Denne forespørselen er allerede løst.';

  @override
  String get inboxCredentialsBlocked =>
      'Tilgangsopplysninger blokkerer kjøringer';

  @override
  String get inboxSyncFailures => 'Mislykket synkronisering med leverandører';

  @override
  String get inboxConfigureCredentials => 'Konfigurer tilgangsopplysninger';

  @override
  String get openTicket => 'Åpne sak';

  @override
  String get activityTitle => 'Aktivitet';

  @override
  String get activityClearAll => 'Fjern all aktivitet';

  @override
  String get activityClearConfirm =>
      'Dette skjuler all aktivitet som hittil er registrert for deg, på alle enheter. Ny aktivitet vises fortsatt.';

  @override
  String get activityMarkAllRead => 'Merk alle som lest';

  @override
  String get activityMarkAllConfirm =>
      'Merke all aktivitet i dette arbeidsområdet som lest på alle enhetene dine?';

  @override
  String get activityMarkRead => 'Merk som lest';

  @override
  String get activityMarkUnread => 'Merk som ulest';

  @override
  String get activityDismiss => 'Avvis';

  @override
  String get activityResolved => 'Løst';

  @override
  String get activityOpen => 'Åpen';

  @override
  String get activityEmpty => 'Ingen aktivitet ennå';

  @override
  String get activityLoadFailed => 'Kunne ikke laste aktivitet';

  @override
  String get activityAgentWaiting => 'Agenten trenger innspill';

  @override
  String get activityAgentBlocked => 'Agenthandling blokkert';

  @override
  String get activityMessage => 'Ny melding';

  @override
  String get activityPullRequest => 'Oppdatering av pull request';

  @override
  String get activityRig => 'Stasjon oppdatert';

  @override
  String get activityEvent => 'Oppdater';

  @override
  String get activityPrReady => 'Pull request klar til sammenslåing';

  @override
  String get activityPrBlocked => 'Sammenslåing av pull request blokkert';

  @override
  String get activityPrApproved => 'Pull request godkjent';

  @override
  String get activityPrChanges => 'Endringer forespurt';

  @override
  String get activityPrChecksFailed => 'Kontroller for pull request mislyktes';

  @override
  String get activityPrChecksRecovered =>
      'Kontroller for pull request fungerer igjen';

  @override
  String get activityPrComment => 'Kommentar til pull request';

  @override
  String get activityPrPublished => 'Pull request publisert';

  @override
  String get activityPrMerged => 'Pull request sammenslått';

  @override
  String get activityPrMentioned => 'Nevnt i en pull request';

  @override
  String get activityPrReviewRequested => 'Gjennomgang forespurt';

  @override
  String get activityPrReviewStale => 'Gjennomgangen må oppdateres';

  @override
  String get activityTicketAssigned => 'Sak tildelt';

  @override
  String get activityTicketChanged => 'Sakstatus endret';

  @override
  String get activityMeetingSoon => 'Møte starter snart';

  @override
  String get activityCalendarExpired => 'Kalendertilkoblingen er utløpt';

  @override
  String get activityRigControl => 'Kontroll over stasjonen endret';

  @override
  String get activityRigClosed => 'Stasjon stoppet';

  @override
  String get mobileSpacesSearch => 'Søk i områder';

  @override
  String get mobileSpacesArchived => 'Arkivert';

  @override
  String get mobileSpacesActive => 'Aktiv';

  @override
  String get mobileSpacesNew => 'Nytt område';

  @override
  String get mobileSpacesManage => 'Administrer område';

  @override
  String get mobileSpacesName => 'Områdenavn';

  @override
  String get mobileSpacesMembers => 'Personer';

  @override
  String get mobileSpacesRepos => 'Arkiv';

  @override
  String get mobileSpacesAllRepos => 'Alle tilknyttede arkiver';

  @override
  String get mobileSpacesNoRepos => 'Ingen arkiver';

  @override
  String get mobileSpacesBaseBranch => 'Basisgren (valgfritt)';

  @override
  String get mobileSpacesDefaultBranch => 'Standardgren';

  @override
  String get mobileSpacesMode => 'Modus';

  @override
  String get modeAgent => 'Agent';

  @override
  String get modeReview => 'Gjennomgang';

  @override
  String get modePlan => 'Plan';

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
  String get mobileSpacesAutonomy => 'Overstyr autonomi';

  @override
  String get mobileSpacesAutonomyInherited => 'Arvet';

  @override
  String get mobileSpacesAutonomyPropose => 'Bare foreslå';

  @override
  String get mobileSpacesAutonomyApproval => 'Handle med godkjenning';

  @override
  String get mobileSpacesAutonomyFreely => 'Handle fritt';

  @override
  String get mobileSpacesAutonomyNotice =>
      'En overstyring kan ikke omgå forespørsler om godkjenning eller avslag i handlingsreglene. Bare administratorer for arbeidsområdet kan endre den.';

  @override
  String get mobileSpacesArchive => 'Arkiver område';

  @override
  String get mobileSpacesReopen => 'Åpne området på nytt';

  @override
  String get mobileSpacesSave => 'Lagre endringer';

  @override
  String get mobileSpacesCreate => 'Opprett område';

  @override
  String get mobileSpacesOperationFailed => 'Kunne ikke oppdatere området';

  @override
  String get mobileSpacesMissing => 'Fant ikke området i dette arbeidsområdet';

  @override
  String get mobileSpacesEmptyName => 'Skriv inn et områdenavn';

  @override
  String get mobileSpacesNoMatches => 'Ingen områder funnet';

  @override
  String get mobileSpacesUnread => 'Ulest agentsvar';

  @override
  String get mobileSpacesNeedsInput => 'Trenger svar fra deg';

  @override
  String get mobileSpacesRunning => 'Agenten kjører';

  @override
  String get mobileSpacesNoMembers => 'Ingen andre personer i arbeidsområdet';

  @override
  String get mobileSpacesRepoError => 'Kunne ikke laste inn arkiver';

  @override
  String get mobileSpacesRetry => 'Prøv på nytt';

  @override
  String get mobileSpacesBranchUnavailable =>
      'Velg eller skriv inn en basisgren når du oppretter et område. Basisgrenen kan ikke endres senere.';

  @override
  String get mobileSpacesArchivedEmpty => 'Ingen arkiverte områder';

  @override
  String get mobileSpacesAllRepoWarning =>
      'Nye arkiver som knyttes til arbeidsområdet, blir også inkludert i dette området.';

  @override
  String get mobileSpacesCreatedRetry =>
      'Området er opprettet. Prøv å legge til personer på nytt, eller åpne siden for administrasjon.';

  @override
  String get progressTitle => 'Fremdrift';

  @override
  String get progressConversation => 'Samtale';

  @override
  String get progressLoadFailed => 'Kunne ikke laste inn fremdrift';

  @override
  String get progressUnavailable => 'Samtalen er utilgjengelig';

  @override
  String get progressUnavailableDescription =>
      'Denne samtalen er ikke i det aktive arbeidsområdet og området. Gå tilbake til området den tilhører for å fortsette.';

  @override
  String get progressSaveFailed => 'Kunne ikke oppdatere fremdrift';

  @override
  String get progressGoal => 'Mål';

  @override
  String get progressNoGoal => 'Ingen mål satt';

  @override
  String get progressSetGoal => 'Sett mål';

  @override
  String get progressEditGoal => 'Rediger mål';

  @override
  String get progressClearGoal => 'Fjern mål';

  @override
  String get progressGoalRequired => 'Skriv inn et mål før du lagrer.';

  @override
  String get progressTodos => 'Oppgaver';

  @override
  String get transcriptToolTodos => 'Oppgaver';

  @override
  String get transcriptToolSearchMemory => 'Søk i minnet';

  @override
  String get transcriptToolRenderMedia => 'Vis medier';

  @override
  String get progressNoTodos => 'Ingen oppgaver ennå';

  @override
  String get progressNewTodo => 'Ny oppgave';

  @override
  String get progressAddTodo => 'Legg til oppgave';

  @override
  String get progressEditTodo => 'Rediger oppgave';

  @override
  String get progressTodoRequired => 'Skriv inn en oppgave før du lagrer.';

  @override
  String get progressTodoNoLongerExists =>
      'Oppgaven er fjernet. Last inn listen på nytt og prøv igjen.';

  @override
  String get progressWorkspaceChanged =>
      'Det aktive arbeidsområdet er endret. Gå tilbake til denne samtalen og prøv igjen.';

  @override
  String progressRemoveTodo(String name) {
    return 'Fjern oppgaven $name';
  }

  @override
  String get progressPending => 'Venter';

  @override
  String get progressInProgress => 'Pågår';

  @override
  String get progressCompleted => 'Fullført';

  @override
  String get progressMoveUp => 'Flytt oppgaven opp';

  @override
  String get progressMoveDown => 'Flytt oppgaven ned';

  @override
  String get progressRunTree => 'Agentkjøringer';

  @override
  String get progressNoRuns => 'Ingen kjøringer i denne samtalen ennå';

  @override
  String get progressRunning => 'Kjører';

  @override
  String get progressFailed => 'Mislyktes';

  @override
  String get progressUnknown => 'Ukjent';

  @override
  String get progressHealthy => 'Aktiv';

  @override
  String get progressBlocked => 'Blokkert';

  @override
  String get progressLooping => 'Går i løkke';

  @override
  String get progressStalled => 'Står fast';

  @override
  String get progressDead => 'Stoppet uventet';

  @override
  String get progressQuiet => 'Ingen utdata ennå';

  @override
  String get progressCostReported => 'Kostnad oppgitt av leverandøren';

  @override
  String get progressCostNotional =>
      'Veiledende abonnementspris, ikke en faktura';

  @override
  String get progressCostMixed => 'Kostnader fra ulike kilder';

  @override
  String get progressCostEstimated => 'Anslått kostnad';

  @override
  String progressDurationSeconds(String seconds) {
    return '${seconds}s';
  }

  @override
  String progressRunDetails(String model, String duration, String cost) {
    return 'Modell: $model · Tid: $duration · Kostnad: $cost';
  }

  @override
  String progressStartedAt(String time) {
    return 'Startet $time';
  }

  @override
  String progressLiveness(String state) {
    return 'Tilstand: $state';
  }

  @override
  String progressRunTokens(String input, String output) {
    return 'Inndata: $input · Utdata: $output tokener';
  }

  @override
  String get progressOutputPreviewLimited =>
      'Bare de første 6 000 tegnene i strukturert utdata vises.';

  @override
  String progressRetryOf(String runId) {
    return 'Nytt forsøk på kjøring $runId';
  }

  @override
  String get progressContext => 'Kontekst og grenser';

  @override
  String progressContextReading(String used, String window) {
    return '$used / $window tokener';
  }

  @override
  String get progressMeasured =>
      'Kontekst oppgitt av leverandøren ved siste kall';

  @override
  String get progressEstimated =>
      'Anslått fra lagret samtale og vedvarende kontekst';

  @override
  String get progressContextUnknown => 'Kontekstbruk er ikke oppgitt ennå';

  @override
  String progressContextPercent(String percent) {
    return '$percent % av kontekstvinduet';
  }

  @override
  String progressConversationTokens(String tokens) {
    return 'Lagret aktiv samtale: anslagsvis $tokens tokener';
  }

  @override
  String progressInspectionFor(String agent, String model) {
    return 'Vedvarende kontekst for $agent · $model';
  }

  @override
  String get progressContextSystem => 'Systemprompt';

  @override
  String get progressContextRules => 'Regler';

  @override
  String get progressContextSkills => 'Ferdigheter';

  @override
  String get progressContextTools => 'Verktøydefinisjoner';

  @override
  String get progressContextMcp => 'MCP-verktøy';

  @override
  String get progressContextDeferred => 'Utsatte verktøy';

  @override
  String get progressContextSubagents => 'Underordnede samtaler';

  @override
  String get progressContextRunner => 'Ekstern kjører';

  @override
  String get progressContextMemory => 'Minne';

  @override
  String get progressContextHistory => 'Samtalehistorikk';

  @override
  String progressContextSegment(String label, String tokens) {
    return '$label · $tokens tokener';
  }

  @override
  String progressContextPart(String title, String tokens) {
    return '$title · $tokens tokener';
  }

  @override
  String get progressOutputs => 'Nylige utdata';

  @override
  String get progressNoOutputs => 'Ingen nylige utdata fra agenter';

  @override
  String get progressStructuredOutputsAbove =>
      'Strukturerte utdata vises i agentkjøringene over.';

  @override
  String get progressRecentOutputsOnly =>
      'Bare nylige meldinger vises. Åpne samtalen for å se eldre arbeid.';

  @override
  String get progressPlan => 'Plan';

  @override
  String get progressArtifact => 'Artefakt';

  @override
  String get progressResult => 'Resultat';

  @override
  String get progressHideArtifact => 'Skjul artefakt';

  @override
  String get progressReadArtifact => 'Les artefakt';

  @override
  String get progressArtifactUnavailable =>
      'Artefakten er ikke lenger tilgjengelig';

  @override
  String get progressArtifactPreviewLimited =>
      'Viser en begrenset forhåndsvisning av artefakten.';

  @override
  String get progressDiagramSource => 'Diagramkilde';

  @override
  String progressOpenAttachment(String name) {
    return 'Åpne $name';
  }

  @override
  String get progressOpenPlan => 'Åpne plan';

  @override
  String get progressHidePlan => 'Skjul plan';

  @override
  String progressOpenDiff(String label) {
    return 'Se gjennom endrede filer: $label';
  }

  @override
  String get progressViewMessage => 'Vis melding';

  @override
  String get pushTitle => 'Bakgrunnsvarsler';

  @override
  String get pushIntro =>
      'Få et privat varsel når noe trenger oppmerksomheten din, også når appen er lukket. Detaljene blir værende i den krypterte tilkoblingen.';

  @override
  String get pushLoading => 'Sjekker varslingsinnstillinger …';

  @override
  String get pushError =>
      'Kunne ikke oppdatere varsler. Sjekk tilkoblingen og prøv på nytt.';

  @override
  String get pushEnable => 'Slå på varslinger';

  @override
  String get pushDisable => 'Slå av varslinger';

  @override
  String get pushQuiet => 'Sett varsler på pause på denne enheten';

  @override
  String get pushCategories => 'Varsle meg om';

  @override
  String get pushCategoryAgents => 'Agenter';

  @override
  String get pushCategoryMessages => 'Meldinger';

  @override
  String get pushCategoryPullRequests => 'Pull requests';

  @override
  String get pushCategoryTickets => 'Saker';

  @override
  String get pushCategoryCalendar => 'Kalender';

  @override
  String get pushCategoryMachines => 'Maskiner';

  @override
  String get pushSecureOrigin => 'Varslinger krever HTTPS.';

  @override
  String get pushInstallIos =>
      'På iPhone eller iPad må du legge appen til på Hjem-skjermen og åpne den derfra for å slå på varslinger.';

  @override
  String get pushUnsupported =>
      'Denne nettleseren støtter ikke bakgrunnsvarsler.';

  @override
  String get pushDenied =>
      'Nettleseren melder at varslinger er blokkert. Kontroller tillatelsen for dette nettstedet og varslingsinnstillingene i nettleseren eller på enheten, og oppdater siden.';

  @override
  String get pushOsHint =>
      'Nettleseren trenger også tillatelse til å vise varsler i enhetens systeminnstillinger.';

  @override
  String get pushServiceUnavailable =>
      'Nettleserens push-tjeneste avviste abonnementet. Enkelte nettlesere, som Brave, slår den av som standard: se etter et valg for push-meldinger i nettleserens personverninnstillinger, og prøv igjen.';

  @override
  String get pushWorkerUnavailable =>
      'Varslingstjenesten kunne ikke starte i denne nettleseren. Last inn siden på nytt og prøv igjen.';

  @override
  String get pushResubscribe => 'Koble til varslinger på nytt';

  @override
  String get pushStatusEnabled => 'Varslinger er på for denne enheten.';

  @override
  String get pushStatusDisabled => 'Varslinger er av for denne enheten.';

  @override
  String get credentialsTitle => 'Tilkoblinger og tilgangsopplysninger';

  @override
  String get credentialsIntro =>
      'Koble til kontoene som kjøringer og integrasjoner bruker. Hemmeligheter lagres på serveren din, ikke på denne telefonen.';

  @override
  String get credentialsModelProviders => 'Modellleverandører';

  @override
  String get credentialsOwnerOnly =>
      'Bare servereieren kan legge til eller fjerne tilgangsopplysninger for modellleverandører og logge inn hos dem. Disse nøklene deles mellom arbeidsområder.';

  @override
  String get credentialsContactOwner =>
      'Be servereieren koble til leverandøren som den blokkerte kjøringen trenger.';

  @override
  String get credentialsClaudeCode => 'Claude Code';

  @override
  String get credentialsClaudeHostOnly =>
      'Claude Code logger inn via kommandolinjen på verten. Be servereieren fullføre eller fornye kontopåloggingen i terminalen på verten. Det kan ikke gjøres fra denne telefonen.';

  @override
  String get credentialsYourForgeAccounts => 'Dine kontoer hos kodeverter';

  @override
  String get credentialsYourTicketingAccount => 'Din konto for saksbehandling';

  @override
  String get credentialsLocalTicketsNoLogin =>
      'Lokale saker krever ikke pålogging. Koble til Linear her hvis arbeidsområdet ditt bruker Linear.';

  @override
  String get credentialsMembershipRequired =>
      'Bli med i et arbeidsområde for å administrere tilgangsopplysninger for kodeverter eller saksbehandling. Be en administrator for arbeidsområdet om tilgang.';

  @override
  String get credentialsSwitchWorkspace =>
      'Denne lenken peker til et annet arbeidsområde. Bytt til det arbeidsområdet før du endrer tilgangsopplysninger.';

  @override
  String get credentialsReturnToInbox =>
      'Gå tilbake til innboksen for å prøve den blokkerte kjøringen på nytt når tilgangsopplysningene er koblet til. Verten sjekker også parkerte kjøringer automatisk.';

  @override
  String get credentialsLoadFailed =>
      'Kunne ikke laste tilkoblinger. Sjekk servertilkoblingen og prøv igjen.';

  @override
  String get credentialsOperationFailed =>
      'Kunne ikke endre denne tilkoblingen. Sjekk servertilkoblingen, tilgangen din og tilgangsopplysningene, og prøv igjen.';

  @override
  String get credentialsConnected => 'Tilkoblet';

  @override
  String get credentialsNotConnected => 'Ikke tilkoblet';

  @override
  String credentialsSignedInAs(String username) {
    return 'Logget inn som $username';
  }

  @override
  String get credentialsAccount => 'Tilkoblet konto';

  @override
  String get credentialsStoredKey => 'Lagret nøkkel';

  @override
  String get credentialsActive => 'Aktiv';

  @override
  String get credentialsRemove => 'Fjern';

  @override
  String get credentialsRemoveConfirm =>
      'Fjerne de lagrede tilgangsopplysningene dine? Du må kanskje logge inn på nytt.';

  @override
  String get credentialsApiKey => 'API-nøkkel';

  @override
  String get credentialsApiKeyHint => 'Lim inn en API-nøkkel fra leverandøren';

  @override
  String get credentialsBrowserLogin => 'Logg inn med nettleseren';

  @override
  String get credentialsSignInAgain => 'Logg inn på nytt';

  @override
  String get credentialsWaitingForLogin =>
      'Venter på autorisasjon i nettleseren …';

  @override
  String get credentialsConnectCodePrompt => 'Bekreftelseskode';

  @override
  String get credentialsConnectCodeMalformed =>
      'Det ser ikke ut som en påloggingskode. Koder har 8 bokstaver og sifre.';

  @override
  String get credentialsSignInInvalidCode =>
      'Koden hører ikke til denne påloggingen. Sjekk den og prøv igjen.';

  @override
  String get credentialsSignInTooManyCodes =>
      'For mange feil koder. Start påloggingen på nytt.';

  @override
  String get credentialsSignInRetryLater =>
      'Påloggingstjenesten svarer ikke akkurat nå. Vent et minutt, og prøv igjen.';

  @override
  String get credentialsSignInRefused =>
      'Påloggingen ble avvist. Start den på nytt og godkjenn alle forespurte tillatelser.';

  @override
  String get credentialsSignInNotSaved =>
      'Påloggingen fungerte, men serveren kunne ikke lagre den. Prøv igjen.';

  @override
  String credentialsSignInUnavailable(String provider) {
    return 'Pålogging på $provider er ikke satt opp på denne serveren ennå.';
  }

  @override
  String get credentialsSignInPhoneUnreachable =>
      'Påloggingsadressen denne serveren sender deg tilbake til, kan ikke nås sikkert fra en telefon. Logg på fra skrivebordsappen, eller be servereieren sette opp en offentlig HTTPS-adresse.';

  @override
  String get credentialsLoginTimedOut =>
      'Påloggingen utløp. Start et nytt påloggingsforsøk.';

  @override
  String get credentialsCopyCode => 'Kopier kode';

  @override
  String get credentialsDeviceCodeHint =>
      'Bekreft denne koden på leverandørens side. La skjermen stå åpen mens serveren fullfører påloggingen.';

  @override
  String get credentialsPasteRedirect =>
      'Autorisasjonskode eller omdirigeringsadresse';

  @override
  String get credentialsPasteRedirectHint =>
      'Lim inn koden eller hele omdirigeringsadressen fra leverandøren';

  @override
  String get credentialsCompleteLogin => 'Fullfør pålogging';

  @override
  String get credentialsUpdateToken => 'Oppdater token';

  @override
  String get credentialsAddToken => 'Legg til token';

  @override
  String get credentialsPersonalToken => 'Personlig tilgangstoken';

  @override
  String get credentialsPersonalTokenHint =>
      'Lim inn et personlig tilgangstoken';

  @override
  String get credentialsStopWatching => 'Slutt å følge med';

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
  String get permissionHostExecution => 'Kjør kommandoer på verten';

  @override
  String get permissionControlPlaneWrite =>
      'Endre områder, samtaler og kjøringer';

  @override
  String get permissionControlPlaneDelete =>
      'Slette områder, pipelines og kjøringer';

  @override
  String get permissionAutomationChange =>
      'Endre pipelines, utløsere og tidsplaner';

  @override
  String get permissionRunStart =>
      'Starte kjøringer i andre områder og pipelines';

  @override
  String credentialsSignInLapsed(String provider) {
    return 'Påloggingen din på $provider er utløpt. Logg inn på nytt.';
  }

  @override
  String get credentialsSignInPaused =>
      'Satt på pause: arbeidsområdets påloggingstjeneste er endret. Den virker igjen når tjenesten er tilbake.';

  @override
  String credentialsProviderUnreachable(String provider) {
    return 'Får ikke kontakt med $provider akkurat nå. Prøver igjen.';
  }

  @override
  String get credentialsScopeWorkspace => 'Bare dette arbeidsområdet';

  @override
  String get credentialsScopeAllWorkspaces => 'Alle arbeidsområder';

  @override
  String get credentialsRemoveConfirmWorkspace =>
      'Fjerne den lagrede påloggingen din fra dette arbeidsområdet? Andre arbeidsområder beholder sin.';

  @override
  String get credentialsRemoveConfirmAllWorkspaces =>
      'Fjerne den lagrede påloggingen din fra alle arbeidsområder som deler den?';

  @override
  String get credentialsSignInServerRestarted =>
      'Serveren ble startet på nytt. Start påloggingen igjen.';

  @override
  String repoAccessInstallApp(String owner, String names) {
    return 'Installer GitHub App på $owner slik at automatiseringen når $names. Trykk for å åpne GitHub.';
  }

  @override
  String repoAccessAskAdminInstall(String owner, String names) {
    return 'GitHub App er ikke installert på $owner, så automatiseringen når ikke $names. Be en administrator for arbeidsområdet om å installere den.';
  }

  @override
  String repoAccessAddToApp(String names) {
    return 'Legg til $names i GitHub-appens arkiver. Trykk for å åpne GitHub.';
  }

  @override
  String repoAccessAskAdminAdd(String names) {
    return 'GitHub App ser ikke $names ennå. Be en administrator for arbeidsområdet om å legge dem til i arkivene dens.';
  }

  @override
  String repoAccessSuspended(String names) {
    return 'GitHub App-installasjonen er suspendert. Automatiseringen for $names er satt på pause til en eier av kontoen gjenopptar installasjonen på GitHub.';
  }

  @override
  String repoAccessOwnerCannotSee(String names) {
    return 'Personen som er ansvarlig for automatiseringen i dette arbeidsområdet, kan ikke lenger se $names, så ingenting kjører der på deres vegne.';
  }

  @override
  String repoAccessOwnerNotSignedIn(String names) {
    return 'Personen som er ansvarlig for automatiseringen i dette arbeidsområdet, er ikke logget inn på forgen, så automatiseringen for $names venter til de logger inn.';
  }

  @override
  String repoAccessRetrying(String names) {
    return 'Kunne ikke sjekke tilgangen til $names. Prøver igjen.';
  }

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
  String get credentialsAtlassianEmail => 'E-post for Atlassian-kontoen';

  @override
  String get credentialsAtlassianEmailInvalid =>
      'Skriv inn e-postadressen til Atlassian-kontoen din.';

  @override
  String get credentialsBitbucketApiToken => 'API-token';

  @override
  String repoAccessAutomationTokenMissing(String names) {
    return 'Ingen automatiseringstoken kan lese $names, så bakgrunnsarbeidet der er satt på pause. En administrator kan legge til en under Innstillinger → Repositoryer.';
  }

  @override
  String get credentialsSignInConfirmInBrowser =>
      'Bekreft i nettleseren, og skriv deretter inn koden den viser.';

  @override
  String get credentialsSignInAccountAlreadyBound =>
      'Denne kontoen er allerede koblet til en annen person på denne serveren. Logg inn med en annen konto.';

  @override
  String credentialsTokenUnreachable(String provider) {
    return '$provider kunne ikke nås for å sjekke denne tokenen. Prøv igjen om litt.';
  }

  @override
  String credentialsTokenRejected(String provider) {
    return '$provider godtar ikke denne tokenen. Kontroller at du kopierte hele, og at den ikke er trukket tilbake.';
  }

  @override
  String credentialsTokenWrongKind(String provider) {
    return 'Dette er ikke en personlig token. Lim inn en personlig tilgangstoken fra din egen $provider-konto, ikke en prosjekt-, gruppe-, arbeidsområde- eller bottoken.';
  }

  @override
  String credentialsTokenNarrowScope(String scope) {
    return 'Denne tokenen mangler $scope-tilgangen som gjennomgang og kommentering krever. Lag en token som har den.';
  }

  @override
  String get credentialsTokenExpired =>
      'Denne tokenen er utløpt. Lag en ny og lim den inn her.';

  @override
  String get credentialsSignInRateLimited =>
      'For mange forespørsler akkurat nå. Vent litt, og prøv igjen.';

  @override
  String get credentialsSignInCancelled =>
      'Påloggingen ble avbrutt eller avslått. Start den på nytt når du er klar.';

  @override
  String get credentialsSignInNoLongerOpen =>
      'Denne påloggingen er ikke lenger åpen: den ble avbrutt, brukt eller erstattet. Start den på nytt.';

  @override
  String get noWorkspacesYetHint =>
      'En administrator for arbeidsområdet må invitere deg, eller serverens eier kan opprette et arbeidsområde for deg.';

  @override
  String repoAccessReplaced(String repos, String forge) {
    return '$repos peker nå på et annet arkiv på $forge. Koble det til på nytt fra skrivebords- eller nettappen for å fortsette å bruke det.';
  }

  @override
  String repoAccessAskAdminRelink(String repos, String forge) {
    return '$repos peker nå på et annet arkiv på $forge. En administrator for arbeidsområdet må koble det til på nytt før det kan brukes igjen.';
  }

  @override
  String get runSandboxUnavailableTitle =>
      'Agenter trenger en sandkasse på denne serveren';

  @override
  String get runSandboxUnavailable =>
      'Denne serveren har ingen sandkasse, så bare eieren kan kjøre agenter her. Eieren kan installere sandkassen eller slå av sandkassing for alle.';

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
  String get scriptOriginLine => 'Fra et skript agenten kjører';

  @override
  String get codeModeTitle => 'Kodemodus';

  @override
  String get codeModeAvailable => 'Tilgjengelig';

  @override
  String get codeModeUnavailable => 'Utilgjengelig';

  @override
  String codeModeUnavailableNote(String reason) {
    return 'Denne serveren kan ikke kjøre skript, så agenter her kaller verktøyene sine én om gangen. Serveren sier: $reason';
  }

  @override
  String get codeModeNoReason => 'ingen grunn ble oppgitt.';

  @override
  String get workKindUnknown => 'Av en grunn denne versjonen ikke kjenner:';

  @override
  String get workRefusalUnknown => 'Serveren avviste dette:';

  @override
  String workActionFailed(String error) {
    return 'Det virket ikke: $error';
  }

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
  String get wakeRefusalNotYours =>
      'Denne vekkingen handler for en annen person. Bare de kan levere eller fortsette den.';

  @override
  String get wakeRefusalSettled => 'Denne vekkingen er allerede avgjort.';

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
  String get goalRefusalCommandInvalid => 'Dette målet kan ikke leses:';

  @override
  String get wakeRuleRefusalIntervalTooShort =>
      'Intervallet er for kort. Velg minst ett minutt.';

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
      'Gi den en sluttdato eller et antall kjøringer.';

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
  String goalHoldWorking(int segment) {
    final intl.NumberFormat segmentNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String segmentString = segmentNumberFormat.format(segment);

    return 'Jobber med segment $segmentString. Ingen trenger å gjøre noe.';
  }

  @override
  String get goalHoldWaiting =>
      'Venter på arbeid den skylder. Den fortsetter av seg selv.';

  @override
  String goalHoldWaitingUntil(String time) {
    return 'Venter på arbeid den skylder. Den fortsetter av seg selv $time senest.';
  }

  @override
  String get goalHoldVerifying =>
      'Den sier at den er ferdig. Serveren kjører sjekkene, og deretter avgjør en vurderer.';

  @override
  String get goalHoldLimit =>
      'Pauset ved leverandørens bruksgrense. Den fortsetter av seg selv etter nullstillingen.';

  @override
  String goalHoldLimitUntil(String time) {
    return 'Pauset ved leverandørens bruksgrense. Den fortsetter av seg selv $time.';
  }

  @override
  String get goalHoldPerson =>
      'Venter på at en person svarer i samtalen. Den fortsetter når noen svarer.';

  @override
  String get goalHoldByPerson =>
      'Pauset av en person. Den forblir pauset til noen fortsetter den.';

  @override
  String get goalHoldNeedsReview =>
      'Venter på gjennomgang: den kan ikke fortsette av seg selv. Godkjenn den som ferdig, fortsett den eller avbryt den.';

  @override
  String get goalHoldBudget =>
      'Den brukte opp budsjettet sitt. Øk budsjettet for at den skal fortsette.';

  @override
  String goalHoldLimitParks(int count, int max) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);
    final intl.NumberFormat maxNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String maxString = maxNumberFormat.format(max);

    return 'Pauser ved bruksgrensen: $countString av $maxString';
  }

  @override
  String get goalHoldDetailStalled => 'Ingen fremdrift i de siste segmentene.';

  @override
  String get goalHoldDetailStalledWaiting =>
      'Den ventet 24 timer på samme arbeid uten fremdrift.';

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
  String goalSegments(int run, int max) {
    final intl.NumberFormat runNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String runString = runNumberFormat.format(run);
    final intl.NumberFormat maxNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String maxString = maxNumberFormat.format(max);

    return 'Segment $runString av $maxString';
  }

  @override
  String goalSegmentsNoCap(int run) {
    final intl.NumberFormat runNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String runString = runNumberFormat.format(run);

    return 'Segment $runString, ingen grense';
  }

  @override
  String goalMoney(String spent, String cap) {
    return 'Brukt $spent av $cap';
  }

  @override
  String goalDeadline(String time) {
    return 'Frist $time';
  }

  @override
  String get goalPipelineStep => 'Et pipeline-steg jobber med dette målet.';

  @override
  String get goalSummaryHeading => 'Siste oppsummering';

  @override
  String get goalDoneMeans => 'Ferdig betyr';

  @override
  String get goalChecks => 'Sjekker';

  @override
  String get goalBoundaries => 'Begrensninger';

  @override
  String get goalStopWhen => 'Stopp og spør når';

  @override
  String get goalNoMachineCheck =>
      'Ingen maskinsjekk. En vurderer bedømmer ut fra det den kan lese.';

  @override
  String get goalCheckEnvironment => 'Miljøoppgave';

  @override
  String goalLastCheck(int round, String time) {
    final intl.NumberFormat roundNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String roundString = roundNumberFormat.format(round);

    return 'Siste sjekk, runde $roundString, $time';
  }

  @override
  String get goalClaim => 'Hva den påsto';

  @override
  String get goalCheckPassed => 'Bestått';

  @override
  String goalCheckFailed(int code) {
    return 'Mislyktes, exit $code';
  }

  @override
  String get goalCheckTimedOut => 'Tidsavbrudd';

  @override
  String get goalCheckNotRerun => 'Ikke kjørt på nytt: ingenting endret seg';

  @override
  String get goalCheckBroken => 'Kan ikke kjøres';

  @override
  String get goalCriterionMet => 'Oppfylt';

  @override
  String get goalCriterionUnmet => 'Ikke oppfylt';

  @override
  String get goalCriterionCannotTell => 'Kan ikke avgjøre';

  @override
  String get goalVerdictPass => 'Dom: ferdig';

  @override
  String get goalVerdictFail => 'Dom: ikke ferdig';

  @override
  String get goalVerdictCannotVerify => 'Dom: kunne ikke avgjøre';

  @override
  String get goalConcerns => 'Bekymringer';

  @override
  String goalVerifiedBy(String agent) {
    return 'Verifisert av $agent';
  }

  @override
  String get goalClosedByPerson => 'Lukket av en person uten bestått sjekk';

  @override
  String get goalApprove => 'Godkjenn fullføring';

  @override
  String get goalApproveTitle => 'Lukke dette målet som ferdig?';

  @override
  String get goalApproveBody =>
      'Ingen sjekk bekreftet det. Du lukker det på ditt eget ord, og målet registrerer at en person lukket det uten verifisering.';

  @override
  String get goalApproveConfirm => 'Lukk som ferdig';

  @override
  String get goalResumeNotYours =>
      'Å fortsette det eller heve budsjettet hører til den som startet det.';

  @override
  String get goalChooseChecker => 'Velg en annen kontrollagent';

  @override
  String goalCheckerSet(String agent) {
    return '$agent kontrollerer nå. Fortsett for å verifisere på nytt.';
  }

  @override
  String get goalSchedules => 'Tidsplaner';

  @override
  String get goalRepeat => 'Gjenta';

  @override
  String get goalCreateChecks => 'Sjekker (valgfritt)';

  @override
  String get goalCreateCheckHint =>
      'En kommando som består når arbeidet er ferdig';

  @override
  String get goalCreateAddCheck => 'Legg til sjekk';

  @override
  String get goalCreateRemoveCheck => 'Fjern sjekk';

  @override
  String get goalCreateSegmentCap => 'Segmentgrense (valgfritt)';

  @override
  String get goalCreateSegmentInvalid =>
      'Segmentgrensen er et heltall, minst 1.';

  @override
  String get scheduleCreateTitle => 'Gjenta en instruks';

  @override
  String get scheduleCadence => 'Hvor ofte';

  @override
  String get scheduleEveryMinutes => 'Hvert N minutt';

  @override
  String get scheduleEveryHours => 'Hver N time';

  @override
  String get scheduleSelfPaced => 'Selvstyrt';

  @override
  String get scheduleSelfPacedHint =>
      'Agenten velger forsinkelsen etter hver kjøring, mellom 1 minutt og 1 time.';

  @override
  String get scheduleInterval => 'Intervall';

  @override
  String get scheduleNote => 'Hva skal hver kjøring gjøre?';

  @override
  String get scheduleCostCap => 'Kostnadsgrense i USD (valgfritt)';

  @override
  String get scheduleExpiryDays => 'Avsluttes etter N dager (valgfritt)';

  @override
  String get scheduleCreateInvalid =>
      'Velg et område og en agent, skriv hva hver kjøring skal gjøre, og oppgi hele tall på minst 1.';

  @override
  String get scheduleCreateButton => 'Start tidsplan';

  @override
  String get scheduleCreateConfirmTitle => 'Start denne tidsplanen?';

  @override
  String scheduleCreateConfirmEveryMinutes(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Den kjører hvert $countString. minutt, fra nå.',
      one: 'Den kjører hvert minutt, fra nå.',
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
      other: 'Den kjører hver $countString. time, fra nå.',
      one: 'Den kjører hver time, fra nå.',
    );
    return '$_temp0';
  }

  @override
  String get scheduleCreateConfirmSelfPaced =>
      'Den kjører nå, og så velger agenten når den skal kjøre igjen.';

  @override
  String get scheduleCreated =>
      'Tidsplanen er startet. Den står under Tidsplaner.';

  @override
  String get schedulesTitle => 'Tidsplaner';

  @override
  String get schedulesLoadFailed => 'Kunne ikke laste tidsplaner';

  @override
  String get schedulesEmpty => 'Ingen tidsplaner eller overvåkinger';

  @override
  String get schedulesEmptyDescription =>
      'Gjenta en instruks fra målskjermen, eller send /loop eller /schedule i en samtale.';

  @override
  String get scheduleMissing =>
      'Denne tidsplanen er ikke lenger tilgjengelig i dette arbeidsområdet.';

  @override
  String scheduleEvery(String interval) {
    return 'Hver $interval';
  }

  @override
  String get scheduleSelfPacedLoop => 'Selvstyrt løkke';

  @override
  String get scheduleCron => 'Cron-tidsplan';

  @override
  String scheduleOnce(String time) {
    return 'Én gang kl. $time';
  }

  @override
  String scheduleWatch(String event) {
    return 'Overvåking: $event';
  }

  @override
  String get scheduleWatchPrChecks => 'sjekker på pull request';

  @override
  String get scheduleWatchPrReview => 'gjennomganger av pull request';

  @override
  String get scheduleWatchPrMerged => 'sammenslåing av pull request';

  @override
  String get scheduleWatchEnvironment => 'miljø';

  @override
  String get scheduleWatchTicket => 'sak';

  @override
  String get scheduleWatchPipelineRun => 'pipeline-kjøring';

  @override
  String get scheduleStatusActive => 'Aktiv';

  @override
  String get scheduleStatusPaused => 'På pause';

  @override
  String get scheduleStatusEnded => 'Avsluttet';

  @override
  String scheduleNext(String time) {
    return 'Neste kjøring $time';
  }

  @override
  String scheduleLast(String time) {
    return 'Sist kjørt $time';
  }

  @override
  String scheduleRuns(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString kjøringer',
      one: '1 kjøring',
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

    return '$countString av $maxString kjøringer';
  }

  @override
  String scheduleSkipped(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString hoppet over',
      one: '1 hoppet over',
    );
    return '$_temp0';
  }

  @override
  String scheduleEnds(String time) {
    return 'Avsluttes $time';
  }

  @override
  String scheduleChain(int count, String time) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Del av en kjede: $countString kjøringer igjen, avsluttes $time';
  }

  @override
  String get scheduleNoteAgent => 'Agentens eget notat, med egne ord:';

  @override
  String get scheduleNotePerson => 'En persons notat:';

  @override
  String scheduleActsFor(String name) {
    return 'Handler for $name';
  }

  @override
  String get scheduleActsForBot => 'Handler for ingen person';

  @override
  String get scheduleGoalBound => 'Den avsluttes med målet sitt.';

  @override
  String get schedulePause => 'Pause';

  @override
  String get scheduleResume => 'Fortsett';

  @override
  String get scheduleDelete => 'Slett';

  @override
  String get scheduleRemove => 'Fjern';

  @override
  String get scheduleDeleteTitle => 'Slette denne tidsplanen?';

  @override
  String get scheduleDeleteBody =>
      'Den slutter for godt. Det den allerede har gjort, angres ikke.';

  @override
  String get scheduleRemoveTitle => 'Fjerne denne tidsplanen?';

  @override
  String get scheduleRemoveBody => 'Den forsvinner fra listen.';

  @override
  String get scheduleResumeNotYours =>
      'Bare personen denne tidsplanen handler for, kan fortsette den.';

  @override
  String get scheduleResumeAdminOnly =>
      'Bare en administrator for arbeidsområdet kan fortsette en tidsplan ingen person eier.';

  @override
  String get scheduleOpenConversation => 'Åpne samtale';

  @override
  String get progressWaiting => 'Venter';

  @override
  String get progressNothingWaiting => 'Ingenting venter.';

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
  String get wakeOriginReply => 'Svar';

  @override
  String get wakeOriginMessage => 'Melding';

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
  String wakeOriginReplyFrom(String source, String agent) {
    String _temp0 = intl.Intl.selectLogic(source, {
      'parent': 'Svar fra overordnet samtale',
      'other': 'Svar fra $agent',
    });
    return '$_temp0';
  }

  @override
  String wakeOriginMessageFrom(String source, String agent) {
    String _temp0 = intl.Intl.selectLogic(source, {
      'parent': 'Melding fra overordnet samtale',
      'other': 'Melding fra $agent',
    });
    return '$_temp0';
  }

  @override
  String wakeOriginWorkFinishedBy(String source, String agent) {
    String _temp0 = intl.Intl.selectLogic(source, {
      'parent': 'Ferdig arbeid fra overordnet samtale',
      'other': 'Ferdig arbeid fra $agent',
    });
    return '$_temp0';
  }

  @override
  String wakeDue(String time) {
    return 'Forfaller $time';
  }

  @override
  String get wakeDueNow => 'Forfaller nå';

  @override
  String get wakeHeld => 'Holdt tilbake';

  @override
  String wakeExpires(String time) {
    return 'Utløper $time';
  }

  @override
  String wakeAttempt(int attempt) {
    final intl.NumberFormat attemptNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String attemptString = attemptNumberFormat.format(attempt);

    return 'Forsøk $attemptString';
  }

  @override
  String get wakeCancel => 'Avbryt';

  @override
  String get wakeDeliverNow => 'Lever nå';

  @override
  String get wakeResume => 'Fortsett';

  @override
  String get wakeDismiss => 'Avvis';

  @override
  String get wakeResumeOnlyTheirs =>
      'Bare personen kjøringen tilhører, kan fortsette den.';

  @override
  String get wakeRecovery =>
      'Serveren startet på nytt under denne kjøringen. Fortsett den for å gå videre, eller avvis.';

  @override
  String limitParkTitle(String provider, String time) {
    return 'Satt på pause ved ${provider}s bruksgrense, som tilbakestilles kl. $time. Kjøringen venter på Fortsett i opptil 7 dager etter tilbakestillingen.';
  }

  @override
  String limitParkTitleUnnamed(String time) {
    return 'Satt på pause ved leverandørens bruksgrense, som tilbakestilles kl. $time. Kjøringen venter på Fortsett i opptil 7 dager etter tilbakestillingen.';
  }

  @override
  String get limitParkResumeNow => 'Fortsett nå';

  @override
  String get limitParkCancel => 'Avbryt';

  @override
  String limitParkResumed(String provider) {
    return 'Fortsatte etter ${provider}s bruksgrense.';
  }

  @override
  String limitParkGone(String provider) {
    return 'Venter ikke lenger på ${provider}s bruksgrense.';
  }

  @override
  String get limitParkProviderUnknown => 'leverandøren';

  @override
  String get mobileHeldMessages => 'Holdte meldinger';

  @override
  String get heldSteeringTitle =>
      'Holdt tilbake fordi kjøringen ble avsluttet før den kunne ta dem. Send dine nå, eller fjern dem.';

  @override
  String get heldSteeringRelease => 'Send holdte meldinger';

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
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString ting venter på deg',
      one: '1 ting venter på deg',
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
      other: '$countString forbedringer ble foreslått',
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
  String get notifNeedsYou => 'Trenger deg';

  @override
  String get notifDigestGoalReview => 'Mål venter på gjennomgang';

  @override
  String get notifDigestGoalPerson => 'Mål trenger en person';

  @override
  String get notifDigestHeldWake => 'Holdt vekking';

  @override
  String get notifDigestImprovement => 'Foreslått forbedring';

  @override
  String get wakeKindRulePaused => 'Tidsplanen ble satt på pause.';

  @override
  String get wakeKindRuleBusy =>
      'Agenten var opptatt, og denne tidsplanen hopper over et tidspunkt når den er det.';

  @override
  String get wakeKindRuleFolded =>
      'En senere hendelse i samme overvåking tok dens plass.';

  @override
  String get wakeKindRuleSuperseded =>
      'Et senere tidspunkt i tidsplanen erstattet den.';

  @override
  String get wakeKindRuleNotified =>
      'Tidsplanen sender bare et varsel, så ingen kjøring startet.';

  @override
  String get wakeKindRuleLimitParked =>
      'Tidsplanen venter på at leverandørens bruksgrense skal nullstilles.';

  @override
  String get improvementRefusalCooldown =>
      'En forbedringsgjennomgang kjørte i denne samtalen for kort tid siden. Prøv igjen senere.';

  @override
  String get improvementRefusalQueued =>
      'En forbedringsgjennomgang av denne samtalen venter allerede på å kjøre.';

  @override
  String get steeringRefusalHeldByLimit =>
      'Meldinger holdt ved bruksgrensen kan ikke sendes manuelt. De venter på at den pausede kjøringen fortsetter.';

  @override
  String limitParkCancelled(String provider) {
    return 'Ventingen ved ${provider}s bruksgrense ble avbrutt.';
  }

  @override
  String limitParkExpired(String provider) {
    return 'Ventingen ved ${provider}s bruksgrense utløp før kjøringen fortsatte.';
  }

  @override
  String limitParkSkipped(String provider) {
    return 'Kjøringen fortsatte ikke etter ${provider}s bruksgrense.';
  }

  @override
  String get heldSteeringLimitTitle =>
      'Holdt tilbake mens kjøringen venter på at bruksgrensen tilbakestilles. De sendes når personen den kjører for, fortsetter den.';

  @override
  String heldSteeringLimitAt(String time) {
    return 'Holdt tilbake til bruksgrensen tilbakestilles kl. $time. De sendes når personen den kjører for, fortsetter den.';
  }

  @override
  String get heldSteeringOtherTitle =>
      'Holdt tilbake av serveren. Du kan fjerne dem.';

  @override
  String workRowWoke(int count, String who, String agent) {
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
  String workRowWakeMissed(String who, String agent) {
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
  String workRowWakeSkipped(String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'checker': 'En vekking for sjekkeren ble ikke levert.',
      'unnamed': 'En vekking for denne samtalens agent ble ikke levert.',
      'other': 'En vekking for $agent ble ikke levert.',
    });
    return '$_temp0';
  }

  @override
  String get wakeForChecker => 'For sjekkeren';

  @override
  String workRowScheduleCreated(String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'unnamed': 'Tidsplan satt for denne samtalens agent.',
      'other': 'Tidsplan satt for $agent.',
    });
    return '$_temp0';
  }

  @override
  String workRowScheduleEnded(String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'unnamed': 'Tidsplanen for denne samtalens agent ble avsluttet.',
      'other': 'Tidsplanen for $agent ble avsluttet.',
    });
    return '$_temp0';
  }

  @override
  String workRowNoteFromAgent(String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'unnamed':
          'Denne samtalens agent la igjen dette notatet til seg selv, med egne ord:',
      'other': '$agent la igjen dette notatet til seg selv, med egne ord:',
    });
    return '$_temp0';
  }

  @override
  String get workRowNoteFromPerson => 'Tidsplannotat fra en person:';

  @override
  String workRowCommandRefusedNamed(String command) {
    return 'Kommandoen $command ble avvist.';
  }

  @override
  String get workRowCommandRefused => 'En kommando ble avvist.';

  @override
  String workRowCapRaised(String person, String from, String to) {
    return '$person hevet grensen for pipelinens utgifter fra $from til $to.';
  }

  @override
  String workRowCapRaisedNoAmounts(String person) {
    return '$person hevet grensen for pipelinens utgifter.';
  }

  @override
  String get workRowApplyIncomplete =>
      'En godtatt endring av denne ferdigheten kunne ikke fullføres, fordi ferdigheten endret seg i mellomtiden. Forslaget ble rullet tilbake.';

  @override
  String get workRowOpenSchedule => 'Åpne tidsplan';

  @override
  String get heldSteeringOthersTitle =>
      'Holdt tilbake fordi kjøringen ble avsluttet før den kunne ta dem. Bare personen som skrev en melding, kan sende den.';

  @override
  String get heldSteeringOnlyYours =>
      'Sender bare dine meldinger. De andre venter på personene som skrev dem.';

  @override
  String heldSteeringWrittenBy(String name) {
    return 'Skrevet av $name';
  }

  @override
  String get steeringRefusalNotYours =>
      'Bare personen som skrev en holdt melding, kan sende den, og ingen av disse er dine.';

  @override
  String get steeringRefusalNeedsWrite =>
      'Du trenger skrivetilgang til arkivene i dette området for å styre en kjøring som handler for en annen person.';

  @override
  String get refusalPlanAlreadyDecided =>
      'Denne planen er allerede godkjent, avvist eller erstattet.';

  @override
  String get refusalConversationNotChild =>
      'Bare en underordnet samtale kan stoppes eller lukkes på denne måten.';

  @override
  String get refusalAgentChildClosed =>
      'Den underordnede samtalen er lukket og tar ikke imot flere meldinger.';

  @override
  String get refusalConversationChildTarget =>
      'En underordnet samtale kan ikke brukes her. Velg samtalen den tilhører.';

  @override
  String get refusalConversationChildMode =>
      'Modusen til en underordnet samtale kan ikke endres.';

  @override
  String get refusalConversationChildArchive =>
      'En underordnet samtale arkiveres sammen med samtalen den tilhører. Lukk den i stedet.';

  @override
  String get refusalConversationChildFork =>
      'En underordnet samtale kan ikke forgrenes. Forgrén hovedsamtalen i stedet.';

  @override
  String get refusalAgentTurnCeiling =>
      'Denne samtalen og dens underordnede samtaler har sendt så mange meldinger som én runde tillater. Prøv igjen når hovedsamtalens neste runde starter.';

  @override
  String get refusalAgentBusBusy =>
      'Denne samtalen og dens underordnede samtaler er opptatt. Prøv igjen om litt.';

  @override
  String get refusalAgentRosterFull =>
      'Denne samtalen har så mange underordnede samtaler som den kan ha. Lukk en først.';

  @override
  String get refusalAgentTitleTaken =>
      'En annen underordnet samtale her har allerede den tittelen.';

  @override
  String get refusalAgentTitleInvalid =>
      'Tittelen på en underordnet samtale må være mellom 1 og 80 tegn og kan ikke være parent, all eller you.';

  @override
  String get refusalRunSettingsUnavailable =>
      'Arbeidsområdet kan ikke lenger kjøre den modellen. Velg en annen modell og prøv igjen.';

  @override
  String get refusalRunSettingsDefaultUnavailable =>
      'Standardmodellen for arbeidsområdet kan ikke kjøre på denne serveren. Velg en modell for denne samtalen, eller endre standarden under Innstillinger → Arbeidsområde → Modeller i skrivebords- eller webappen.';

  @override
  String get refusalGoalCheckerUnavailable =>
      'Arbeidsområdet kan ikke kjøre den sjekkermodellen. Velg en annen sjekker.';

  @override
  String get refusalApprovalAuthorityRequired =>
      'Bare personen agenten jobber for, eller en arbeidsområdeadministrator, kan svare på denne forespørselen.';

  @override
  String get refusalPersonAnswersEveryTime =>
      'Denne typen handling spør alltid. En regel kan ikke tillate den.';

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
  String workRowSchedulePaused(String name, String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'unnamed': '$name satte tidsplanen for denne samtalens agent på pause.',
      'other': '$name satte tidsplanen for $agent på pause.',
    });
    return '$_temp0';
  }

  @override
  String get goalVerdictObjective => 'Målsetningen som helhet';

  @override
  String get notifDigestRequest => 'Venter på svaret ditt';

  @override
  String get mobileTicketAssigneesLoadFailed =>
      'Kunne ikke laste arbeidsområdets personer';

  @override
  String get mobileTicketNoAssignees =>
      'Ingen i dette arbeidsområdet å tildele';

  @override
  String get mobileTicketUnassign => 'Fjern tildeling';

  @override
  String get ticketStartWithAi => 'Start med KI';

  @override
  String get ticketOpenAiConversation => 'Åpne KI-samtale';

  @override
  String get ticketStartNoModel =>
      'Ingen modell å starte med. Velg en standardmodell for arbeidsområdet i skrivebordsappen først.';

  @override
  String get ticketStartClosed => 'Denne saken er lukket.';

  @override
  String get ticketStartNoSpace => 'Denne saken har ingen område å jobbe i.';

  @override
  String get ticketStartAlreadyStarted =>
      'En samtale jobber allerede med denne saken.';

  @override
  String get runSettingsTitle => 'Modell';

  @override
  String get runSettingsModelsFailed => 'Kunne ikke laste modeller';

  @override
  String get runSettingsNoModels =>
      'Ingen modeller er tilgjengelige. Koble til en leverandør i skrivebordsappen.';

  @override
  String get runSettingsEffort => 'Resonneringsinnsats';

  @override
  String get runSettingsEffortDefault => 'Standard';

  @override
  String get runSettingsWorkspaceDefault => 'Bruk arbeidsområdets standard';

  @override
  String get runSettingsNoWorkspaceDefault =>
      'Ingen standard for arbeidsområdet er satt';

  @override
  String get runSettingsPickModel => 'Velg en modell';

  @override
  String get runSettingsProviderSignIn => 'Logg inn hos en leverandør';

  @override
  String get runSettingsProviderMissing => 'Ingen modell tilgjengelig';

  @override
  String get composerProviderNoticeOwner =>
      'Ingen modell kan kjøre i dette arbeidsområdet ennå. Logg inn hos en modellleverandør under Innstillinger → Server → Modellleverandører i skrivebords- eller webappen for å chatte med en agent.';

  @override
  String get composerProviderNoticeMember =>
      'Ingen modell kan kjøre i dette arbeidsområdet ennå. Be serviceeieren logge inn hos en modellleverandør, så du kan chatte med en agent.';

  @override
  String get composerModelsUnknownNotice =>
      'Listen over modeller dette arbeidsområdet kan kjøre, kunne ikke leses. Du kan fortsatt sende en melding.';

  @override
  String get runSettingsModelsUnreadable =>
      'Modelleverandørene kunne ikke leses akkurat nå, så ingen modell kan vises. Prøv igjen.';

  @override
  String runSettingsLanesUnread(String lanes) {
    return 'Kunne ikke lese modellene for $lanes.';
  }

  @override
  String runSettingsChipSemantics(String model) {
    return 'Modell: $model. Endre modell';
  }

  @override
  String get runSettingsDefaultMarker => 'standard';

  @override
  String get agentAssistant => 'Assistent';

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
  String get agentMessageShowMore => 'Vis mer';

  @override
  String get agentMessageShowLess => 'Vis mindre';

  @override
  String get progressSubAgentIdle => 'Inaktiv';

  @override
  String get progressSubAgentStopped => 'Stoppet';

  @override
  String get progressSubAgentReadOnly => 'Skrivebeskyttet';

  @override
  String get progressStopSubAgent => 'Stopp';

  @override
  String get progressChildConversations => 'Underordnede samtaler';

  @override
  String get progressNoChildConversations =>
      'Denne samtalens agent har ikke startet noen underordnede samtaler';

  @override
  String get progressChildQueued => 'I kø';

  @override
  String progressOpenChild(String title) {
    return 'Åpne $title';
  }

  @override
  String progressStopChildTitle(String title) {
    return 'Stoppe $title?';
  }

  @override
  String get progressStopChildBody =>
      'Den pågående kjøringen stopper. Den underordnede samtalen forblir åpen, og den kjører igjen når du skriver i den.';

  @override
  String get progressCloseChild => 'Lukk';

  @override
  String progressCloseChildTitle(String title) {
    return 'Lukke $title?';
  }

  @override
  String get progressCloseChildBody =>
      'Kjøringen stopper, og de ventende vekkingene avbrytes. Overordnet samtale kan ikke lenger skrive til den; skriver du selv i den, åpnes den igjen.';

  @override
  String get progressRunChecker => 'Sjekker';

  @override
  String get progressRunSubagent => 'Underagent';

  @override
  String get goalCheckerDefault => 'Standard kontrollør';

  @override
  String get goalCheckerDefaultDetail =>
      'Områdets kontrollør, eller samtalens modell';

  @override
  String goalCheckerModel(String model) {
    return 'Kontrollert av $model';
  }

  @override
  String get workModel => 'Modell';

  @override
  String get workModelConversation => 'Samtalens modell';

  @override
  String get workModelConversationDetail =>
      'Det samtalen kjører på, eller arbeidsområdets standard';

  @override
  String get refusalConversationArchived =>
      'Samtalen er arkivert. Gjenopprett den for å starte agenten igjen.';

  @override
  String get refusalSpaceArchived =>
      'Dette området er arkivert. Gjenopprett det for å starte agentene igjen.';

  @override
  String get childStateHeld => 'Holdt tilbake';

  @override
  String get childStateWaiting => 'Venter';

  @override
  String get workRunSettingsMissing =>
      'Velg først en modell: denne samtalen har ingen, og arbeidsområdet har ingen standard.';
}
