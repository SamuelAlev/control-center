// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Korean (`ko`).
class AppLocalizationsKo extends AppLocalizations {
  AppLocalizationsKo([String locale = 'ko']) : super(locale);

  @override
  String get appTitle => 'Control Center';

  @override
  String get back => '뒤로';

  @override
  String get cancel => '취소';

  @override
  String get retry => '재시도';

  @override
  String get tryAgain => '다시 시도';

  @override
  String get settings => '설정';

  @override
  String get refresh => '새로 고침';

  @override
  String get approve => '승인';

  @override
  String get deny => '거부';

  @override
  String get continueLabel => '계속';

  @override
  String get agentQuestionHeader => '질문이 있습니다';

  @override
  String get agentQuestionAnsweredLabel => '답변 완료';

  @override
  String get agentQuestionSkip => '건너뛰기';

  @override
  String get agentQuestionSkippedLabel => '건너뜀';

  @override
  String get agentQuestionFreeformHint => '답변을 입력하세요…';

  @override
  String get agentApprovalRequired => '승인이 필요합니다';

  @override
  String get copyCommand => '명령 복사';

  @override
  String get approveAndRemember => '8시간 동안 승인';

  @override
  String get decline => '거절';

  @override
  String get confirm => '확인';

  @override
  String get send => '보내기';

  @override
  String get close => '닫기';

  @override
  String get expand => '펼치기';

  @override
  String get zoomIn => '확대';

  @override
  String get zoomOut => '축소';

  @override
  String get resetZoom => '줌 재설정';

  @override
  String get scanQrPrompt => 'Control Center의 QR 코드를 스캔해 이 폰을 페어링하세요.';

  @override
  String get scanQrHelp =>
      '카메라를 열어 Control Center에 표시된 QR을 비추세요. 이 폰은 비공개 링크로 직접 연결됩니다.';

  @override
  String get connectingToMac => 'Control Center에 연결하는 중…';

  @override
  String get connectingDetail => '보안 직접 연결을 설정하는 중입니다.';

  @override
  String get identityChangedTitle => '서버 ID가 변경됨';

  @override
  String get identityChangedBody =>
      '이 서버는 페어링 당시 저장된 ID와 더 이상 일치하지 않습니다. 서버가 재설치되었거나 연결이 가로채졌을 수 있습니다. 안전을 위해 이 기기는 연결하지 않습니다. 페어링을 삭제한 뒤 Control Center에서 새 QR 코드를 스캔해 다시 페어링하세요.';

  @override
  String get removePairing => '페어링 삭제';

  @override
  String get couldntConnect => '연결할 수 없음';

  @override
  String get pendingPairingTitle => '이 서버에 연결할까요?';

  @override
  String get pendingPairingBody =>
      '링크가 Control Center에 이 서버와의 페어링을 요청했습니다. 직접 시작한 경우에만 계속하세요.';

  @override
  String get connect => '연결';

  @override
  String get failureNotPaired => '페어링되지 않음 — Control Center의 QR 코드를 스캔하세요';

  @override
  String get failureUnreachable =>
      '어떤 경로로도 서버에 도달하지 못함 — 실행 중인지 확인하거나 같은 네트워크에서 시도하세요';

  @override
  String get failureIdentityChanged => '서버 ID가 변경됨 — 재설치했다면 이 기기를 다시 페어링하세요';

  @override
  String get failureAuthRejected =>
      '서버가 이 기기를 거부함 — Control Center에서 다시 페어링하세요';

  @override
  String get failureUnknown => '연결할 수 없음 — 눌러서 다시 시도';

  @override
  String get statusConnected => '연결됨';

  @override
  String get statusConnecting => '연결 중';

  @override
  String get statusOffline => '오프라인';

  @override
  String get statusIdentityMismatch => 'ID 불일치';

  @override
  String get statusNotPaired => '페어링되지 않음';

  @override
  String get statusConfirmPairing => '페어링 확인';

  @override
  String get connectionFailed => '연결 실패';

  @override
  String get identityMismatchBanner =>
      '서버 ID가 변경되어 연결이 중단되었습니다. 계속하려면 이 기기를 다시 페어링하세요.';

  @override
  String get tabInbox => '받은편지함';

  @override
  String get tabTickets => '티켓';

  @override
  String get tabChat => '채팅';

  @override
  String get tabPrs => 'PR';

  @override
  String get tabCalendar => '캘린더';

  @override
  String get tabNews => '뉴스';

  @override
  String tabWaitingCount(String label, int count) {
    return '$label, $count건 대기';
  }

  @override
  String get updateAvailable => '새 Control Center를 사용할 수 있습니다';

  @override
  String get appearance => '화면';

  @override
  String get language => '언어';

  @override
  String get device => '기기';

  @override
  String get themeSystem => '시스템';

  @override
  String get themeLight => '라이트';

  @override
  String get themeDark => '다크';

  @override
  String get languageSystem => '시스템';

  @override
  String get disconnectTapAgain => '다시 눌러 이 기기를 Control Center에서 연결 해제';

  @override
  String get disconnectDevice => '이 기기 연결 해제';

  @override
  String get disconnect => '연결 해제';

  @override
  String get chooseWorkspace => '워크스페이스 선택';

  @override
  String get workspaces => '워크스페이스';

  @override
  String get workspacesLoadFailed => '워크스페이스를 불러올 수 없음';

  @override
  String get noWorkspacesYet => '워크스페이스가 아직 없음';

  @override
  String selectWorkspace(String name) {
    return '$name 선택';
  }

  @override
  String get inboxLoadFailed => '받은편지함을 불러올 수 없음';

  @override
  String get allCaughtUp => '모두 확인했습니다';

  @override
  String get inboxNothingWaiting => '막힌 항목이 없고 대기 중인 풀 리퀘스트도 없습니다.';

  @override
  String get blocked => '차단됨';

  @override
  String get sectionNeedsYourReview => '내 리뷰 필요';

  @override
  String get sectionReturnedToYou => '나에게 반환됨';

  @override
  String get sectionApprovedAndReady => '승인됨, 머지 가능';

  @override
  String get sectionYourDrafts => '내 초안';

  @override
  String get sectionWaitingForReviewers => '리뷰어 대기 중';

  @override
  String get sectionMergingAndMerged => '머지 중 및 최근 머지됨';

  @override
  String get sectionWaitingForAuthor => '작성자 대기 중';

  @override
  String waitingAgo(String ago) {
    return '$ago 대기';
  }

  @override
  String get openConversation => '대화 열기';

  @override
  String get calendarLoadFailed => '캘린더를 불러올 수 없음';

  @override
  String get nothingScheduled => '일정 없음';

  @override
  String get calendarEmptyDescription => '연결된 캘린더의 이벤트가 여기에 표시됩니다.';

  @override
  String get agenda => '일정';

  @override
  String get syncCalendarsNow => '지금 캘린더 동기화';

  @override
  String get event => '이벤트';

  @override
  String get eventNotFound => '이벤트를 찾을 수 없음';

  @override
  String get eventNotFoundDescription => '일정 범위를 벗어났거나 원본에서 삭제되었을 수 있습니다.';

  @override
  String get joinMeeting => '회의 참가';

  @override
  String attendeesCount(int count) {
    return '참석자 ($count)';
  }

  @override
  String get details => '세부정보';

  @override
  String get allDay => '종일';

  @override
  String get happeningNow => '진행 중';

  @override
  String inDuration(String duration) {
    return '$duration 후';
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
  String get attendeeAccepted => '수락';

  @override
  String get attendeeDeclined => '거절';

  @override
  String get attendeeMaybe => '미정';

  @override
  String get attendeeNoReply => '무응답';

  @override
  String get organizer => '주최자';

  @override
  String get calendarNoAccounts =>
      '이 워크스페이스에 연결된 캘린더가 없습니다. 데스크톱 앱에서 연결하세요. 로그인은 토큰을 서버에 저장합니다.';

  @override
  String get calendarReauthNeeded =>
      '캘린더 계정을 다시 연결해야 합니다. 아래 정보가 오래되었을 수 있습니다. 데스크톱 앱에서 다시 연결하세요.';

  @override
  String get spacesLoadFailed => '스페이스를 불러올 수 없음';

  @override
  String get noSpaces => '스페이스 없음';

  @override
  String get spacesEmptyDescription => '이 워크스페이스의 스페이스가 여기에 표시됩니다.';

  @override
  String get newSpaceFolder => '새 폴더';

  @override
  String get folderName => '폴더 이름';

  @override
  String get renameSpaceFolder => '폴더 이름 변경';

  @override
  String get deleteSpaceFolder => '폴더 삭제';

  @override
  String get moveSpaceToFolder => '폴더로 이동';

  @override
  String get removeSpaceFromFolder => '폴더에서 제거';

  @override
  String get spaceFolderActions => '폴더 작업';

  @override
  String get deleteFolderWithSpacesWarning =>
      '스페이스를 영구 삭제하면 모든 사용자에게 해당 메시지와 작업 트리가 제거됩니다. 이 작업은 되돌릴 수 없습니다.';

  @override
  String get deleteSpacesInFolder => '이 폴더의 스페이스 영구 삭제';

  @override
  String get deleteFolderAndSpaces => '폴더와 스페이스 삭제';

  @override
  String get keepSpacesInFolder => '그렇지 않으면 스페이스가 폴더에 속하지 않은 상태로 남습니다.';

  @override
  String get create => '만들기';

  @override
  String get otherSpaces => '다른 스페이스';

  @override
  String get folderUpdateFailed => '폴더를 업데이트할 수 없습니다';

  @override
  String get thread => '스레드';

  @override
  String get agentWorking => '에이전트 작업 중';

  @override
  String get messagesLoadFailed => '메시지를 불러올 수 없음';

  @override
  String get noMessagesYet => '아직 메시지가 없습니다';

  @override
  String get noMessagesDescription => '메시지를 보내 대화를 시작하세요.';

  @override
  String get agentResponding => '에이전트 응답 중';

  @override
  String get agentFinished => '에이전트 완료';

  @override
  String attachmentsTooLarge(int count, String names) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$names은(는) 여기서 보내기에 너무 큽니다.',
      one: '$names은(는) 여기서 보내기에 너무 큽니다.',
    );
    return '$_temp0';
  }

  @override
  String get teammate => '팀원';

  @override
  String get systemSender => '시스템';

  @override
  String get agent => '에이전트';

  @override
  String get attachFile => '파일 첨부';

  @override
  String get messageHint => '메시지';

  @override
  String get articlesLoadFailed => '글을 불러오지 못함';

  @override
  String get noArticles => '글 없음';

  @override
  String get articlesEmptyDescription => '피드가 업데이트되면 새 글이 여기에 표시됩니다.';

  @override
  String get unread => '읽지 않음';

  @override
  String get allFeeds => '모든 피드';

  @override
  String get save => '저장';

  @override
  String get unsave => '저장 취소';

  @override
  String get readFullArticle => '전체 글 보기';

  @override
  String get ticketsLoadFailed => '티켓을 불러오지 못함';

  @override
  String get noTickets => '티켓 없음';

  @override
  String get ticketsEmptyDescription => '이 워크스페이스의 티켓이 여기에 표시됩니다.';

  @override
  String get all => '전체';

  @override
  String get ticket => '티켓';

  @override
  String get ticketLoadFailed => '티켓을 불러오지 못함';

  @override
  String assignedTo(String name) {
    return '$name에게 할당됨';
  }

  @override
  String get openInBrowser => '브라우저에서 열기';

  @override
  String get status => '상태';

  @override
  String get assign => '할당';

  @override
  String get reassign => '재할당';

  @override
  String get statusOpen => '열림';

  @override
  String get statusInProgress => '진행 중';

  @override
  String get statusBlocked => '차단됨';

  @override
  String get statusInReview => '검토 중';

  @override
  String get statusDone => '완료';

  @override
  String get statusBacklog => '백로그';

  @override
  String get lensNeedsMe => '내 검토 필요';

  @override
  String get lensMine => '내 PR';

  @override
  String get prsLoadFailed => '풀 리퀘스트를 불러오지 못함';

  @override
  String get noOpenPullRequests => '열린 풀 리퀘스트가 없습니다';

  @override
  String get nothingWaitingOnReview => '검토를 기다리는 항목이 없습니다';

  @override
  String get noOwnOpenPullRequests => '열린 풀 리퀘스트가 없습니다';

  @override
  String get nothingBlocked => '차단된 항목이 없습니다';

  @override
  String get prsEmptyDescription => '이 워크스페이스 저장소의 풀 리퀘스트가 여기에 표시됩니다.';

  @override
  String get refreshPullRequests => '풀 리퀘스트 새로고침';

  @override
  String get noForgeConnected =>
      '서버에 연결된 포지가 없어 풀 리퀘스트를 가져올 수 없습니다. 데스크톱 앱에서 연결하세요.';

  @override
  String get draft => '초안';

  @override
  String get merged => '병합됨';

  @override
  String get closed => '닫힘';

  @override
  String get open => '열림';

  @override
  String get approved => '승인됨';

  @override
  String get changesRequested => '변경 요청됨';

  @override
  String get reviewRequired => '검토 필요';

  @override
  String get checksPassing => '검사 통과';

  @override
  String get checksFailing => '검사 실패';

  @override
  String get checksRunning => '검사 실행 중';

  @override
  String prSemanticLabel(String title, String status) {
    return '$title, $status';
  }

  @override
  String get pullRequest => '풀 리퀘스트';

  @override
  String get prLoadFailed => '이 풀 리퀘스트를 불러오지 못함';

  @override
  String get openOnForge => '포지에서 열기';

  @override
  String get requestChangesNeedsComment => '변경이 필요한 이유를 댓글로 작성하세요.';

  @override
  String get conversation => '대화';

  @override
  String get files => '파일';

  @override
  String get checks => '검사';

  @override
  String labelWithCount(String label, int count) {
    return '$label ($count)';
  }

  @override
  String filesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '파일 $count개',
      one: '파일 1개',
    );
    return '$_temp0';
  }

  @override
  String commitsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '커밋 $count개',
      one: '커밋 1개',
    );
    return '$_temp0';
  }

  @override
  String get conflicts => '충돌';

  @override
  String get reviewers => '리뷰어';

  @override
  String get noDescriptionNoComments => '설명과 댓글이 아직 없습니다.';

  @override
  String get noChangedFiles => '변경된 파일이 없습니다.';

  @override
  String get noChecksReported => '헤드 커밋에 보고된 검사가 없습니다.';

  @override
  String get reviewCommentHint => '검토 댓글 남기기…';

  @override
  String get comment => '댓글';

  @override
  String get commentPosted => '댓글을 게시했습니다';

  @override
  String get request => '요청';

  @override
  String get squashAndMerge => '스쿼시 후 병합';

  @override
  String noActionsAvailable(String status) {
    return '$status — 사용 가능한 작업이 없습니다.';
  }

  @override
  String get reviewApproved => '승인함';

  @override
  String get reviewRequestedChanges => '변경 요청함';

  @override
  String get reviewCommented => '검토함';

  @override
  String get reviewPending => '대기 중';

  @override
  String get unknownAuthor => '알 수 없음';

  @override
  String get githubBotAccount => '봇';

  @override
  String hideDiffFor(String file) {
    return '$file 차이 숨기기';
  }

  @override
  String showDiffFor(String file) {
    return '$file 차이 보기';
  }

  @override
  String get checkRunning => '실행 중';

  @override
  String get checkPassed => '통과';

  @override
  String get checkFailed => '실패';

  @override
  String get checkCancelled => '취소됨';

  @override
  String get checkSkipped => '건너뜀';

  @override
  String labelWithDuration(String label, String duration) {
    return '$label · $duration';
  }

  @override
  String checkSemanticLabel(String name, String state) {
    return '$name, $state';
  }

  @override
  String get noTextDiff => '이 파일의 텍스트 차이가 없습니다. 바이너리이거나 포지가 반환하기에 너무 큽니다.';

  @override
  String showRemainingLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '남은 $count줄 보기',
      one: '남은 줄 보기',
    );
    return '$_temp0';
  }

  @override
  String unchangedLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '변경되지 않은 줄 $count개',
      one: '변경되지 않은 줄 1개',
    );
    return '$_temp0';
  }

  @override
  String get jumpToLatest => '최신으로 이동';

  @override
  String get streaming => '스트리밍';

  @override
  String get working => '작업 중';

  @override
  String get input => '입력';

  @override
  String get output => '출력';

  @override
  String get now => '방금';

  @override
  String agoMinutes(int count) {
    return '$count분';
  }

  @override
  String agoHours(int count) {
    return '$count시간';
  }

  @override
  String agoDays(int count) {
    return '$count일';
  }

  @override
  String get today => '오늘';

  @override
  String get tomorrow => '내일';

  @override
  String get yesterday => '어제';

  @override
  String durationMinutes(int count) {
    return '$count분';
  }

  @override
  String durationHours(int count) {
    return '$count시간';
  }

  @override
  String durationHoursMinutes(int hours, int minutes) {
    return '$hours시간 $minutes분';
  }

  @override
  String get mobileConversations => '대화';

  @override
  String get mobileNewConversation => '새 대화';

  @override
  String get mobileConversationName => '대화 이름';

  @override
  String get mobileRename => '이름 바꾸기';

  @override
  String get mobileManageSpace => '스페이스 관리';

  @override
  String get mobileArchived => '보관됨';

  @override
  String get mobileSearchMessages => '이 스페이스의 모든 메시지 검색';

  @override
  String get mobileSearch => '검색';

  @override
  String get mobileNoResults => '결과 없음';

  @override
  String get mobileReopen => '다시 열기';

  @override
  String get mobileArchive => '보관';

  @override
  String get mobileProgress => '진행 상황 및 컨텍스트';

  @override
  String get mobileReadFailed => '이 대화를 읽음으로 표시하지 못했습니다';

  @override
  String get mobileSendFailed => '메시지를 보내지 못했습니다. 작성 중인 내용은 그대로 있습니다.';

  @override
  String get sentAttachmentUnavailable => '첨부 파일을 사용할 수 없음';

  @override
  String get sentAttachmentLoadFailed => '첨부 파일을 불러올 수 없습니다';

  @override
  String get mobileActionFailed => '실행에 실패했습니다';

  @override
  String get mobileRemove => '제거';

  @override
  String get mobileLinkedMessage => '연결된 메시지';

  @override
  String get mobileOlderMessages => '이전 메시지';

  @override
  String get mobileMessageActions => '메시지 작업';

  @override
  String get mobileOpenThread => '스레드 열기';

  @override
  String get mobileCopyLink => '링크 복사';

  @override
  String get mobileStopRun => '실행 중지';

  @override
  String get mobileStopRunConfirm => '이 에이전트의 실행을 중지하시겠습니까? 이미 완료된 작업은 유지됩니다.';

  @override
  String get mobileControlUnsupported => '이 실행은 종료되었거나 이 기능을 지원하지 않습니다.';

  @override
  String get mobilePauseRequested => '다음 턴이 끝나면 일시 중지하도록 요청했습니다';

  @override
  String get mobileResumed => '실행 재개됨';

  @override
  String get mobileStopRequested => '중지 요청됨';

  @override
  String get mobileQueuedMessages => '대기 중인 메시지';

  @override
  String get mobilePauseRun => '다음 턴에 일시 중지';

  @override
  String get mobileResumeRun => '다시 시작';

  @override
  String get mobileEditQueued => '대기 메시지 편집';

  @override
  String get mobileSteerNow => '지금 방향 변경';

  @override
  String get mobileMoveUp => '위로 이동';

  @override
  String get mobileMoveDown => '아래로 이동';

  @override
  String get mobileQueueChanged =>
      '대기열이 변경되었거나 이 실행에서 실시간 지시를 받을 수 없습니다. 새로고침한 후 다시 시도하세요.';

  @override
  String get mobileActivity => '활동';

  @override
  String get mobilePermissions => '권한 및 감사';

  @override
  String get mobileGoals => '관리형 목표';

  @override
  String get mobileCredentials => '연결 및 자격 증명';

  @override
  String get mobileWorkspaceUnavailable =>
      '이 워크스페이스를 사용할 수 없거나 더 이상 접근 권한이 없습니다.';

  @override
  String get mobilePrReviewThreads => '리뷰 스레드';

  @override
  String get mobilePrThreadsLoadFailed => '리뷰 스레드를 불러오지 못했습니다';

  @override
  String get mobilePrNoReviewThreads => '아직 인라인 리뷰 스레드가 없습니다';

  @override
  String get mobilePrCommentPermissionDenied => '이 리포지토리에 댓글을 작성할 권한이 없습니다.';

  @override
  String get mobilePrPermissionChecking => '댓글 권한 확인 중…';

  @override
  String get mobilePrPermissionLoadFailed =>
      '댓글 권한을 확인하지 못했습니다. 댓글을 작성하려면 다시 시도하세요.';

  @override
  String mobilePrThreadLine(String side, String line) {
    return '$side $line행';
  }

  @override
  String get mobilePrOriginalSide => '원본';

  @override
  String get mobilePrSelectCommentLine => '댓글을 달 줄 선택';

  @override
  String get mobilePrUpdatedSide => '업데이트';

  @override
  String get mobilePrThreadResolved => '해결됨';

  @override
  String get mobilePrReplyHint => '답글 작성…';

  @override
  String get mobilePrCommentRequired => '게시하기 전에 댓글을 작성하세요.';

  @override
  String get mobilePrReply => '답글';

  @override
  String get mobilePrReopenThread => '스레드 다시 열기';

  @override
  String get mobilePrResolveThread => '스레드 해결';

  @override
  String get mobilePrResolvePermissionDenied =>
      '풀 리퀘스트 작성자 또는 쓰기 권한이 있는 사용자만 이 스레드를 해결할 수 있습니다.';

  @override
  String mobilePrCommentOnLine(String side, String line) {
    return '$side $line행에 댓글 작성';
  }

  @override
  String get mobilePrInlineCommentHint => '인라인 댓글 작성…';

  @override
  String get mobilePrPostInlineComment => '댓글 게시';

  @override
  String get mobilePrCommentUnavailable => '이 풀 리퀘스트에서는 인라인 댓글을 사용할 수 없습니다.';

  @override
  String get mobilePrPatchUnavailable =>
      '코드 호스팅 서비스에서 이 파일의 텍스트 패치를 제공하지 않았습니다.';

  @override
  String get mobilePrNoPatchForFile => '이 파일의 패치를 사용할 수 없습니다.';

  @override
  String get mobileTicketNew => '새 티켓';

  @override
  String get mobileTicketCreate => '티켓 만들기';

  @override
  String get mobileTicketEdit => '티켓 편집';

  @override
  String get mobileTicketTitle => '제목';

  @override
  String get mobileTicketTitleRequired => '티켓을 저장하려면 제목을 입력하세요.';

  @override
  String get mobileTicketDescription => '설명';

  @override
  String get mobileTicketMarkdownHint => 'Markdown으로 상세 정보 추가';

  @override
  String get mobileTicketPriority => '우선순위';

  @override
  String get mobileTicketPriorityNone => '우선순위 없음';

  @override
  String get mobileTicketPriorityUrgent => '긴급';

  @override
  String get mobileTicketPriorityHigh => '높음';

  @override
  String get mobileTicketPriorityMedium => '중간';

  @override
  String get mobileTicketPriorityLow => '낮음';

  @override
  String get mobileTicketLabels => '레이블';

  @override
  String get mobileTicketLabelsHint => '한 줄에 레이블 하나';

  @override
  String get mobileTicketLabelsHelp => '각 레이블을 별도의 줄에 입력하세요.';

  @override
  String mobileTicketWorkspaceProvider(String provider) {
    return '$provider에 등록됨';
  }

  @override
  String get mobileTicketProviderLocal => 'Control Center';

  @override
  String get mobileTicketUnassigned => '미할당';

  @override
  String get mobileTicketAssignedFilter => '할당됨';

  @override
  String get mobileTicketSearch => '티켓 검색';

  @override
  String get mobileTicketSearchHint => '제목, 키, 설명, 레이블 또는 담당자';

  @override
  String get mobileTicketClearSearch => '티켓 검색어 지우기';

  @override
  String get mobileTicketNoMatches => '일치하는 티켓 없음';

  @override
  String get mobileTicketAdjustFilters => '다른 검색어를 사용하거나 필터를 변경하세요.';

  @override
  String get mobileTicketClearFilters => '필터 지우기';

  @override
  String get mobileTicketNotFound => '티켓을 찾을 수 없음';

  @override
  String get mobileTicketNotFoundDescription =>
      '이 티켓이 삭제되었거나 이 워크스페이스에서 이동되었을 수 있습니다.';

  @override
  String get mobileTicketWorkspaceChanged =>
      '워크스페이스가 변경되었습니다. 저장하기 전에 현재 워크스페이스로 돌아가세요.';

  @override
  String get mobileTicketOpenLinkedSpace => '연결된 스페이스 열기';

  @override
  String get mobileTicketReadOnly => '티켓을 변경하려면 워크스페이스 멤버 권한이 필요합니다.';

  @override
  String get permissionTitle => '권한';

  @override
  String get permissionWorkspaceFailed => '워크스페이스를 불러오지 못했습니다';

  @override
  String get permissionNoWorkspace => '권한을 확인할 워크스페이스를 선택하세요.';

  @override
  String get permissionLoading => '권한 불러오는 중…';

  @override
  String get permissionScopeDescription =>
      '이 범위에서 각 작업의 허용 여부가 어떻게 결정되는지 확인하세요. 워크스페이스 규칙은 에이전트와 스페이스에 상속될 수 있습니다.';

  @override
  String get permissionScope => '정책 적용 범위';

  @override
  String get permissionWorkspaceScope => '워크스페이스';

  @override
  String get permissionSpaceScope => '스페이스';

  @override
  String get permissionTargetsFailed => '적용 대상 목록을 불러오지 못했습니다';

  @override
  String get permissionNoTargets => '이 범위에서 사용할 수 있는 대상이 없습니다.';

  @override
  String get permissionRoleFailed => '워크스페이스 내 역할을 확인하지 못했습니다';

  @override
  String get permissionMemberRequired => '정책 규칙을 보려면 워크스페이스 멤버 권한이 필요합니다.';

  @override
  String get permissionRulesFailed => '정책 규칙을 불러오지 못했습니다';

  @override
  String get permissionAuditAdminOnly => '권한 승인 기록은 워크스페이스 관리자만 볼 수 있습니다.';

  @override
  String get permissionAllow => '허용';

  @override
  String get permissionAsk => '먼저 묻기';

  @override
  String get permissionDeny => '거부';

  @override
  String get permissionFileDelete => '파일 삭제';

  @override
  String get permissionFileWriteOutsideWorktree => '작업 트리 외부에 쓰기';

  @override
  String get permissionGitCommit => '변경 사항 커밋';

  @override
  String get permissionGitPush => '커밋 푸시';

  @override
  String get permissionPrCreate => '풀 리퀘스트 만들기';

  @override
  String get permissionPrPublish => '풀 리퀘스트 업데이트 또는 병합';

  @override
  String get permissionVendorSyncWrite => '외부 서비스 동기화 쓰기';

  @override
  String get permissionNetworkEgress => '네트워크 접근';

  @override
  String get permissionSecretAccess => '비밀 정보 접근';

  @override
  String get permissionPackageInstall => '패키지 설치';

  @override
  String get permissionProcessSpawn => '프로세스 시작';

  @override
  String get permissionWorkspaceMutation => '워크스페이스 변경';

  @override
  String get permissionEnclosureControl => '인클로저 제어';

  @override
  String get permissionChangeFailed => '규칙을 변경하지 못했습니다';

  @override
  String get permissionEffectiveDescription =>
      '작업 인수 없이 이 범위에 적용되는 규칙입니다. 아래의 조건부 허용은 조건에 맞는 요청에만 적용되며, 최종 결정은 서버에서 내립니다.';

  @override
  String get permissionScopedGrants => '이 범위의 규칙';

  @override
  String get permissionModePreset => '모드 프리셋';

  @override
  String get permissionBuiltInDefault => '내장 기본값';

  @override
  String get permissionRemembered => '기간 승인';

  @override
  String get permissionSource => '소스';

  @override
  String permissionSetAtThisScope(String source) {
    return '$source · 여기에서 설정';
  }

  @override
  String permissionInheritedFrom(String source) {
    return '$source · 상속됨';
  }

  @override
  String permissionExpiresAt(String date) {
    return '$date에 만료';
  }

  @override
  String get permissionSetHere => '여기에 규칙 설정';

  @override
  String get permissionConfirmRevoke => '취소 확인';

  @override
  String get permissionRevokeRule => '규칙 취소';

  @override
  String permissionCommandPrefix(String prefix) {
    return '명령어 접두사: $prefix';
  }

  @override
  String get permissionNoExpiry => '만료일 없음';

  @override
  String get permissionExpired => '만료됨';

  @override
  String get permissionExplicitRule => '명시적 규칙';

  @override
  String get permissionEnforcementAdvisory => '권고: 먼저 묻기 규칙은 사용자에게 묻지 않고 기록됩니다';

  @override
  String get permissionEnforcementSoft => '완화 적용: 재정의하려면 승인이 필요합니다';

  @override
  String get permissionEnforcementHard => '엄격 적용: 재정의할 수 없습니다';

  @override
  String permissionPaths(String paths) {
    return '경로: $paths';
  }

  @override
  String permissionRefs(String refs) {
    return 'Git 참조: $refs';
  }

  @override
  String permissionHosts(String hosts) {
    return '호스트: $hosts';
  }

  @override
  String permissionCommands(String commands) {
    return '명령어: $commands';
  }

  @override
  String permissionTools(String tools) {
    return '도구: $tools';
  }

  @override
  String get permissionNotInEffect => '이 작업이 거부로 설정된 동안 적용되지 않음';

  @override
  String permissionMaxCount(String count) {
    return '최대 개수: $count';
  }

  @override
  String permissionMaxCents(String cents) {
    return '최대 센트: $cents';
  }

  @override
  String get permissionAuditHeading => '권한 승인 기록';

  @override
  String get permissionAuditDescription =>
      '서버에 기록된 최근 결정입니다. 관리자만 로그를 보거나 해시 체인을 검증할 수 있습니다.';

  @override
  String permissionOnBehalfOf(String user) {
    return '$user을(를) 대신하여';
  }

  @override
  String get permissionPrompted => '사용자 승인 요청됨';

  @override
  String get permissionVerifyChain => '감사 체인 검증';

  @override
  String get permissionVerifyFailed => '감사 체인을 검증하지 못했습니다';

  @override
  String permissionChainIntact(String count) {
    return '체인 정상 · 항목 $count개 확인';
  }

  @override
  String permissionChainBroken(String sequence, String reason) {
    return '체인 손상 · 항목 $sequence: $reason';
  }

  @override
  String get permissionAuditEmpty => '아직 기록된 권한 승인 결정이 없습니다.';

  @override
  String get permissionAuditFailed => '권한 승인 기록을 불러오지 못했습니다';

  @override
  String get mobilePlanMissing => '이 워크스페이스에서 더 이상 이 플랜을 사용할 수 없습니다.';

  @override
  String get mobilePlanProposed => '검토 대기 중';

  @override
  String get mobilePlanApproved => '승인됨';

  @override
  String get mobilePlanRejected => '거절됨';

  @override
  String get mobilePlanSuperseded => '대체됨';

  @override
  String get mobilePlanSteps => '단계';

  @override
  String get mobilePlanNoSteps => '이 플랜에 제출된 단계가 없습니다.';

  @override
  String get mobilePlanAssumptions => '확인할 사항';

  @override
  String mobilePlanDependsOn(String keys) {
    return '$keys에 종속';
  }

  @override
  String get mobilePlanReject => '플랜 거절';

  @override
  String get mobilePlanRejectConfirm => '이 플랜을 거절하시겠습니까? 실행되지 않습니다.';

  @override
  String get mobilePlanApproveAndRun => '승인 후 실행';

  @override
  String get mobilePlanApproveConfirmTitle => '이 계획을 승인할까요?';

  @override
  String get mobilePlanApproveConfirm =>
      '대화의 에이전트가 지금 이 계획을 실행하기 시작합니다. 실행에는 비용이 발생할 수 있습니다.';

  @override
  String get mobileGoalsTitle => '관리형 목표';

  @override
  String get mobileGoalsLoadFailed => '관리형 목표를 불러오지 못했습니다';

  @override
  String get mobileGoalsEmpty => '아직 관리형 목표가 없습니다';

  @override
  String get mobileGoalsEmptyDescription =>
      '스페이스에서 목표를 시작하거나 대화에서 /goal을 보내세요.';

  @override
  String get mobileGoalMissing => '이 워크스페이스에서 더 이상 이 목표를 사용할 수 없습니다.';

  @override
  String get mobileGoalActive => '활성';

  @override
  String get mobileGoalPaused => '일시 중지됨';

  @override
  String get mobileGoalCompleted => '완료됨';

  @override
  String get mobileGoalFailed => '실패';

  @override
  String get mobileGoalCancelled => '취소됨';

  @override
  String get mobileGoalBudgetExhausted => '예산 한도 도달';

  @override
  String mobileGoalFailures(String count) {
    return '연속 실행 실패: $count회';
  }

  @override
  String get mobileGoalFailedDescription =>
      '반복된 실행 실패로 관리자가 목표를 중지했습니다. 자세한 내용은 대화를 확인하세요.';

  @override
  String get mobileGoalPause => '목표 일시 중지';

  @override
  String get mobileGoalResume => '목표 재개';

  @override
  String get mobileGoalStop => '목표 취소';

  @override
  String get mobileGoalStopConfirm =>
      '이 관리형 목표를 영구적으로 취소하시겠습니까? 다시 시작할 수 없습니다.';

  @override
  String get mobileGoalRaiseBudget => '예산 늘리고 재개';

  @override
  String mobileGoalRaiseTo(String amount) {
    return '예산을 $amount로 늘리고 재개';
  }

  @override
  String mobileGoalRaiseConfirm(String oldCap, String newCap) {
    return '이 목표의 비용 상한을 $oldCap에서 $newCap(으)로 늘리고 지출을 재개하시겠습니까?';
  }

  @override
  String get mobileGoalOpenConversation => '목표 대화 열기';

  @override
  String get mobileGoalCreate => '관리형 목표 시작';

  @override
  String get mobileGoalChooseSpace => '실행할 스페이스';

  @override
  String get mobileGoalNoSpaces => '목표를 시작하기 전에 스페이스를 만드세요.';

  @override
  String get mobileGoalObjectiveHint => '에이전트가 달성할 결과를 입력하세요';

  @override
  String get mobileGoalBudgetUsd => '비용 상한(USD)';

  @override
  String get mobileGoalCreateInvalid =>
      '스페이스와 에이전트를 선택하고 목표를 입력한 다음 USD 기준 양수의 비용 상한을 설정하세요.';

  @override
  String mobileGoalCreateConfirm(String cap) {
    return '최대 비용 $cap으로 관리형 목표를 시작하시겠습니까? 에이전트가 즉시 실행될 수 있습니다.';
  }

  @override
  String get mobileGoalUnavailable => '서버 연결이 준비되지 않았습니다. 다시 연결한 후 재시도하세요.';

  @override
  String get mobileGoalConversationMissing =>
      '선택한 대화를 이 워크스페이스에서 더 이상 사용할 수 없습니다.';

  @override
  String get mobileGoalCreateSent => '목표가 시작되었습니다. 이 목록에 관리 상태가 표시됩니다.';

  @override
  String get mobileGoalStartRefused => '목표 실행이 시작되지 않았습니다. 이유는 대화에서 확인하세요.';

  @override
  String mobileGoalSelectedSpace(String name) {
    return '$name 선택됨';
  }

  @override
  String get requestUnavailable => '이 요청을 현재 워크스페이스에서 더 이상 사용할 수 없습니다.';

  @override
  String get requestAlreadyResolved => '이 요청은 이미 처리되었습니다.';

  @override
  String get inboxCredentialsBlocked => '실행을 차단하는 자격 증명';

  @override
  String get inboxSyncFailures => '실패한 외부 서비스 동기화';

  @override
  String get inboxConfigureCredentials => '자격 증명 설정';

  @override
  String get openTicket => '티켓 열기';

  @override
  String get activityTitle => '활동';

  @override
  String get activityClearAll => '활동 모두 지우기';

  @override
  String get activityClearConfirm =>
      '모든 기기에서 지금까지 기록된 활동이 숨겨집니다. 새 활동은 계속 표시됩니다.';

  @override
  String get activityMarkAllRead => '모두 읽음으로 표시';

  @override
  String get activityMarkAllConfirm =>
      '이 워크스페이스의 모든 활동을 모든 기기에서 읽음으로 표시하시겠습니까?';

  @override
  String get activityMarkRead => '읽음으로 표시';

  @override
  String get activityMarkUnread => '읽지 않음으로 표시';

  @override
  String get activityDismiss => '닫기';

  @override
  String get activityResolved => '해결됨';

  @override
  String get activityOpen => '열림';

  @override
  String get activityEmpty => '아직 활동이 없습니다';

  @override
  String get activityLoadFailed => '활동을 불러오지 못했습니다';

  @override
  String get activityAgentWaiting => '에이전트가 입력을 기다림';

  @override
  String get activityAgentBlocked => '에이전트 작업 차단됨';

  @override
  String get activityMessage => '새 메시지';

  @override
  String get activityPullRequest => '풀 리퀘스트 업데이트';

  @override
  String get activityRig => '인클로저 업데이트';

  @override
  String get activityEvent => '업데이트';

  @override
  String get activityPrReady => '풀 리퀘스트 병합 준비됨';

  @override
  String get activityPrBlocked => '풀 리퀘스트 병합 차단됨';

  @override
  String get activityPrApproved => '풀 리퀘스트 승인됨';

  @override
  String get activityPrChanges => '변경 요청됨';

  @override
  String get activityPrChecksFailed => '풀 리퀘스트 검사 실패';

  @override
  String get activityPrChecksRecovered => '풀 리퀘스트 검사 정상화';

  @override
  String get activityPrComment => '풀 리퀘스트 댓글';

  @override
  String get activityPrPublished => '풀 리퀘스트 게시됨';

  @override
  String get activityPrMerged => '풀 리퀘스트가 병합되었습니다';

  @override
  String get activityPrMentioned => '풀 리퀘스트에서 나를 언급함';

  @override
  String get activityPrReviewRequested => '리뷰 요청됨';

  @override
  String get activityPrReviewStale => '리뷰를 새로 확인해야 함';

  @override
  String get activityTicketAssigned => '티켓 할당됨';

  @override
  String get activityTicketChanged => '티켓 상태 변경';

  @override
  String get activityMeetingSoon => '회의가 곧 시작됩니다';

  @override
  String get activityCalendarExpired => '캘린더 연결 만료됨';

  @override
  String get activityRigControl => '인클로저 제어 변경됨';

  @override
  String get activityRigClosed => '인클로저 중지됨';

  @override
  String get mobileSpacesSearch => '스페이스 검색';

  @override
  String get mobileSpacesArchived => '보관됨';

  @override
  String get mobileSpacesActive => '활성';

  @override
  String get mobileSpacesNew => '새 스페이스';

  @override
  String get mobileSpacesManage => '스페이스 관리';

  @override
  String get mobileSpacesName => '스페이스 이름';

  @override
  String get mobileSpacesMembers => '사람';

  @override
  String get mobileSpacesRepos => '리포지토리';

  @override
  String get mobileSpacesAllRepos => '연결된 모든 리포지토리';

  @override
  String get mobileSpacesNoRepos => '리포지토리 없음';

  @override
  String get mobileSpacesBaseBranch => '기준 브랜치(선택 사항)';

  @override
  String get mobileSpacesDefaultBranch => '기본 브랜치';

  @override
  String get mobileSpacesMode => '모드';

  @override
  String get modeAgent => '에이전트';

  @override
  String get modeReview => '리뷰';

  @override
  String get modePlan => '계획';

  @override
  String get modeOrchestrate => '오케스트레이트';

  @override
  String get modeAgentDescription => '작업 자체를 처리합니다: 파일을 읽고 수정하며 명령을 실행합니다.';

  @override
  String get modePlanDescription =>
      '계획을 읽고 승인받을 계획을 제안합니다. 승인하기 전까지는 아무것도 바꾸지 않습니다.';

  @override
  String get modeReviewDescription => '작업을 검토하고 발견한 내용을 보고합니다. 아무것도 바꾸지 않습니다.';

  @override
  String get modeOrchestrateDescription =>
      '작업을 하위 대화에 맡기고 그 대화들을 감독합니다. 파일을 직접 수정하거나 명령을 실행할 수는 없습니다.';

  @override
  String get mobileSpacesAutonomy => '자율성 설정 재정의';

  @override
  String get mobileSpacesAutonomyInherited => '상속됨';

  @override
  String get mobileSpacesAutonomyPropose => '제안만';

  @override
  String get mobileSpacesAutonomyApproval => '승인 후 실행';

  @override
  String get mobileSpacesAutonomyFreely => '자유롭게 실행';

  @override
  String get mobileSpacesAutonomyNotice =>
      '재정의 설정으로 작업 정책의 승인 요청이나 거부를 우회할 수 없습니다. 워크스페이스 관리자만 변경할 수 있습니다.';

  @override
  String get mobileSpacesArchive => '스페이스 보관';

  @override
  String get mobileSpacesReopen => '스페이스 다시 열기';

  @override
  String get mobileSpacesSave => '변경 사항 저장';

  @override
  String get mobileSpacesCreate => '스페이스 만들기';

  @override
  String get mobileSpacesOperationFailed => '스페이스를 업데이트하지 못했습니다';

  @override
  String get mobileSpacesMissing => '이 워크스페이스에서 스페이스를 찾을 수 없음';

  @override
  String get mobileSpacesEmptyName => '스페이스 이름을 입력하세요';

  @override
  String get mobileSpacesNoMatches => '일치하는 스페이스 없음';

  @override
  String get mobileSpacesUnread => '읽지 않은 에이전트 답변';

  @override
  String get mobileSpacesNeedsInput => '입력 필요';

  @override
  String get mobileSpacesRunning => '에이전트 실행 중';

  @override
  String get mobileSpacesNoMembers => '다른 워크스페이스 멤버가 없습니다';

  @override
  String get mobileSpacesRepoError => '리포지토리를 불러오지 못했습니다';

  @override
  String get mobileSpacesRetry => '재시도';

  @override
  String get mobileSpacesBranchUnavailable =>
      '스페이스를 만들 때 기준 브랜치를 선택하거나 입력하세요. 기존 스페이스의 기준 브랜치는 변경할 수 없습니다.';

  @override
  String get mobileSpacesArchivedEmpty => '보관된 스페이스가 없습니다';

  @override
  String get mobileSpacesAllRepoWarning =>
      '워크스페이스에 새로 연결된 리포지토리도 이 스페이스에 포함됩니다.';

  @override
  String get mobileSpacesCreatedRetry =>
      '스페이스를 만들었습니다. 사람 추가를 다시 시도하거나 관리 페이지를 여세요.';

  @override
  String get progressTitle => '진행 상황';

  @override
  String get progressConversation => '대화';

  @override
  String get progressLoadFailed => '진행 상황을 불러오지 못했습니다';

  @override
  String get progressUnavailable => '대화를 사용할 수 없음';

  @override
  String get progressUnavailableDescription =>
      '이 대화는 현재 워크스페이스와 스페이스에 속하지 않습니다. 계속하려면 해당 스페이스로 돌아가세요.';

  @override
  String get progressSaveFailed => '진행 상황을 업데이트하지 못했습니다';

  @override
  String get progressGoal => '목표';

  @override
  String get progressNoGoal => '진행 목표가 설정되지 않음';

  @override
  String get progressSetGoal => '목표 설정';

  @override
  String get progressEditGoal => '목표 편집';

  @override
  String get progressClearGoal => '목표 지우기';

  @override
  String get progressGoalRequired => '저장하기 전에 목표를 입력하세요.';

  @override
  String get progressTodos => '작업';

  @override
  String get transcriptToolTodos => '작업';

  @override
  String get transcriptToolSearchMemory => '메모리 검색';

  @override
  String get transcriptToolRenderMedia => '미디어 표시';

  @override
  String get progressNoTodos => '아직 작업이 없습니다';

  @override
  String get progressNewTodo => '새 작업';

  @override
  String get progressAddTodo => '작업 추가';

  @override
  String get progressEditTodo => '작업 편집';

  @override
  String get progressTodoRequired => '저장하기 전에 작업을 입력하세요.';

  @override
  String get progressTodoNoLongerExists =>
      '해당 작업이 삭제되었습니다. 목록을 다시 불러온 후 재시도하세요.';

  @override
  String get progressWorkspaceChanged =>
      '현재 워크스페이스가 변경되었습니다. 이 대화로 돌아와 다시 시도하세요.';

  @override
  String progressRemoveTodo(String name) {
    return '작업 $name 제거';
  }

  @override
  String get progressPending => '대기 중';

  @override
  String get progressInProgress => '진행 중';

  @override
  String get progressCompleted => '완료됨';

  @override
  String get progressMoveUp => '작업 위로 이동';

  @override
  String get progressMoveDown => '작업 아래로 이동';

  @override
  String get progressRunTree => '에이전트 실행';

  @override
  String get progressNoRuns => '이 대화에는 아직 실행 기록이 없습니다';

  @override
  String get progressRunning => '실행 중';

  @override
  String get progressFailed => '실패';

  @override
  String get progressUnknown => '알 수 없음';

  @override
  String get progressHealthy => '활성';

  @override
  String get progressBlocked => '차단됨';

  @override
  String get progressLooping => '반복 중';

  @override
  String get progressStalled => '진행 멈춤';

  @override
  String get progressDead => '예기치 않게 중지됨';

  @override
  String get progressQuiet => '아직 출력 없음';

  @override
  String get progressCostReported => '서비스 제공자가 보고한 요금';

  @override
  String get progressCostNotional => '구독 정가를 기준으로 계산한 참고 가격이며 청구 금액이 아닙니다';

  @override
  String get progressCostMixed => '여러 비용 출처';

  @override
  String get progressCostEstimated => '예상 비용';

  @override
  String progressDurationSeconds(String seconds) {
    return '$seconds초';
  }

  @override
  String progressRunDetails(String model, String duration, String cost) {
    return '모델: $model · 시간: $duration · 비용: $cost';
  }

  @override
  String progressStartedAt(String time) {
    return '$time에 시작됨';
  }

  @override
  String progressLiveness(String state) {
    return '상태: $state';
  }

  @override
  String progressRunTokens(String input, String output) {
    return '입력: $input · 출력: $output토큰';
  }

  @override
  String get progressOutputPreviewLimited => '구조화된 출력의 처음 6,000자만 표시됩니다.';

  @override
  String progressRetryOf(String runId) {
    return '실행 $runId의 재시도';
  }

  @override
  String get progressContext => '컨텍스트 및 한도';

  @override
  String progressContextReading(String used, String window) {
    return '$used / $window토큰';
  }

  @override
  String get progressMeasured => '최근 호출에서 서비스 제공자가 보고한 컨텍스트';

  @override
  String get progressEstimated => '저장된 대화와 지속 컨텍스트를 바탕으로 추정';

  @override
  String get progressContextUnknown => '아직 컨텍스트 사용량이 보고되지 않았습니다';

  @override
  String progressContextPercent(String percent) {
    return '컨텍스트 창의 $percent%';
  }

  @override
  String progressConversationTokens(String tokens) {
    return '저장된 현재 대화: 예상 $tokens토큰';
  }

  @override
  String progressInspectionFor(String agent, String model) {
    return '$agent의 지속 컨텍스트 · $model';
  }

  @override
  String get progressContextSystem => '시스템 프롬프트';

  @override
  String get progressContextRules => '규칙';

  @override
  String get progressContextSkills => '스킬';

  @override
  String get progressContextTools => '도구 정의';

  @override
  String get progressContextMcp => 'MCP 도구';

  @override
  String get progressContextDeferred => '지연 로드 도구';

  @override
  String get progressContextSubagents => '하위 대화';

  @override
  String get progressContextRunner => '외부 실행기';

  @override
  String get progressContextMemory => '메모리';

  @override
  String get progressContextHistory => '대화 기록';

  @override
  String progressContextSegment(String label, String tokens) {
    return '$label · $tokens토큰';
  }

  @override
  String progressContextPart(String title, String tokens) {
    return '$title · $tokens토큰';
  }

  @override
  String get progressOutputs => '최근 출력';

  @override
  String get progressNoOutputs => '최근 에이전트 출력이 없습니다';

  @override
  String get progressStructuredOutputsAbove => '구조화된 실행 출력은 위의 에이전트 실행에 표시됩니다.';

  @override
  String get progressRecentOutputsOnly => '최근 메시지만 표시됩니다. 이전 작업은 대화에서 확인하세요.';

  @override
  String get progressPlan => '계획';

  @override
  String get progressArtifact => '아티팩트';

  @override
  String get progressResult => '결과';

  @override
  String get progressHideArtifact => '아티팩트 숨기기';

  @override
  String get progressReadArtifact => '아티팩트 읽기';

  @override
  String get progressArtifactUnavailable => '아티팩트를 더 이상 사용할 수 없습니다';

  @override
  String get progressArtifactPreviewLimited => '이 아티팩트의 일부 미리보기만 표시됩니다.';

  @override
  String get progressDiagramSource => '다이어그램 소스';

  @override
  String progressOpenAttachment(String name) {
    return '$name 열기';
  }

  @override
  String get progressOpenPlan => '플랜 열기';

  @override
  String get progressHidePlan => '계획 숨기기';

  @override
  String progressOpenDiff(String label) {
    return '변경된 파일 검토: $label';
  }

  @override
  String get progressViewMessage => '메시지 보기';

  @override
  String get pushTitle => '백그라운드 알림';

  @override
  String get pushIntro =>
      '앱이 닫혀 있어도 확인이 필요한 일이 생기면 개인 알림을 받습니다. 자세한 내용은 암호화된 연결 안에만 유지됩니다.';

  @override
  String get pushLoading => '알림 설정 확인 중…';

  @override
  String get pushError => '알림을 업데이트하지 못했습니다. 연결을 확인하고 다시 시도하세요.';

  @override
  String get pushEnable => '알림 활성화';

  @override
  String get pushDisable => '알림 끄기';

  @override
  String get pushQuiet => '이 기기의 알림 일시 중지';

  @override
  String get pushCategories => '알림 받을 항목';

  @override
  String get pushCategoryAgents => '에이전트';

  @override
  String get pushCategoryMessages => '메시지';

  @override
  String get pushCategoryPullRequests => '풀 리퀘스트';

  @override
  String get pushCategoryTickets => '티켓';

  @override
  String get pushCategoryCalendar => '캘린더';

  @override
  String get pushCategoryMachines => '머신';

  @override
  String get pushSecureOrigin => '알림을 사용하려면 HTTPS가 필요합니다.';

  @override
  String get pushInstallIos =>
      'iPhone 또는 iPad에서 알림을 사용하려면 이 앱을 홈 화면에 추가하고 홈 화면에서 여세요.';

  @override
  String get pushUnsupported => '이 브라우저는 백그라운드 알림을 지원하지 않습니다.';

  @override
  String get pushDenied =>
      '브라우저에서 알림이 차단된 것으로 보고합니다. 이 사이트의 권한과 브라우저 또는 기기의 알림 설정을 확인한 뒤 새로고침하세요.';

  @override
  String get pushOsHint => '브라우저도 기기의 시스템 설정에서 알림 표시 권한이 있어야 합니다.';

  @override
  String get pushServiceUnavailable =>
      '브라우저의 푸시 서비스가 구독을 거부했습니다. Brave 등 일부 브라우저는 기본적으로 이 서비스를 꺼 둡니다. 브라우저의 개인정보 설정에서 푸시 메시지 옵션을 찾은 후 다시 시도하세요.';

  @override
  String get pushWorkerUnavailable =>
      '이 브라우저에서 알림 서비스를 시작할 수 없습니다. 페이지를 새로고침한 후 다시 시도하세요.';

  @override
  String get pushResubscribe => '알림 다시 연결';

  @override
  String get pushStatusEnabled => '이 기기의 알림이 켜져 있습니다.';

  @override
  String get pushStatusDisabled => '이 기기의 알림이 꺼져 있습니다.';

  @override
  String get credentialsTitle => '연결 및 자격 증명';

  @override
  String get credentialsIntro =>
      '실행과 연동에 사용하는 계정을 연결하세요. 비밀 정보는 이 휴대전화가 아닌 서버에 저장됩니다.';

  @override
  String get credentialsModelProviders => '모델 제공업체';

  @override
  String get credentialsOwnerOnly =>
      '모델 제공업체의 자격 증명은 서버 소유자만 추가하거나 로그인하거나 제거할 수 있습니다. 이 키는 워크스페이스 간에 공유됩니다.';

  @override
  String get credentialsContactOwner =>
      '차단된 실행에 필요한 제공업체를 연결해 달라고 서버 소유자에게 요청하세요.';

  @override
  String get credentialsClaudeCode => 'Claude Code';

  @override
  String get credentialsClaudeHostOnly =>
      'Claude Code는 호스트의 CLI에서 로그인합니다. 서버 소유자에게 호스트 터미널에서 계정 로그인을 완료하거나 갱신해 달라고 요청하세요. 이 휴대전화에서는 실행할 수 없습니다.';

  @override
  String get credentialsYourForgeAccounts => '내 코드 호스팅 계정';

  @override
  String get credentialsYourTicketingAccount => '내 티켓 서비스 계정';

  @override
  String get credentialsLocalTicketsNoLogin =>
      '로컬 티켓에는 로그인이 필요하지 않습니다. 워크스페이스에서 Linear를 사용한다면 여기에서 연결하세요.';

  @override
  String get credentialsMembershipRequired =>
      '코드 호스팅 또는 티켓 서비스 자격 증명을 관리하려면 워크스페이스에 가입하세요. 워크스페이스 관리자에게 접근 권한을 요청하세요.';

  @override
  String get credentialsSwitchWorkspace =>
      '이 링크는 다른 워크스페이스를 가리킵니다. 자격 증명을 변경하기 전에 해당 워크스페이스로 전환하세요.';

  @override
  String get credentialsReturnToInbox =>
      '자격 증명이 연결되면 받은 편지함으로 돌아가 차단된 실행을 다시 시도하세요. 호스트에서도 대기 중인 실행을 자동으로 확인합니다.';

  @override
  String get credentialsLoadFailed => '연결을 불러오지 못했습니다. 서버 연결을 확인하고 다시 시도하세요.';

  @override
  String get credentialsOperationFailed =>
      '이 연결을 변경하지 못했습니다. 서버 연결, 접근 권한, 자격 증명을 확인하고 다시 시도하세요.';

  @override
  String get credentialsConnected => '연결됨';

  @override
  String get credentialsNotConnected => '연결되지 않음';

  @override
  String credentialsSignedInAs(String username) {
    return '$username(으)로 로그인됨';
  }

  @override
  String get credentialsAccount => '연결된 계정';

  @override
  String get credentialsStoredKey => '저장된 키';

  @override
  String get credentialsActive => '활성';

  @override
  String get credentialsRemove => '제거';

  @override
  String get credentialsRemoveConfirm =>
      '저장된 자격 증명을 제거하시겠습니까? 다시 로그인해야 할 수 있습니다.';

  @override
  String get credentialsApiKey => 'API 키';

  @override
  String get credentialsApiKeyHint => '제공업체 API 키 붙여넣기';

  @override
  String get credentialsBrowserLogin => '브라우저에서 로그인';

  @override
  String get credentialsSignInAgain => '다시 로그인하세요';

  @override
  String get credentialsWaitingForLogin => '브라우저에서 승인 대기 중…';

  @override
  String get credentialsConnectCodePrompt => '확인 코드';

  @override
  String get credentialsConnectCodeMalformed =>
      '로그인 코드가 아닌 것 같습니다. 코드는 영문자와 숫자 8자입니다.';

  @override
  String get credentialsSignInInvalidCode =>
      '이 코드는 이 로그인과 일치하지 않습니다. 확인한 뒤 다시 시도하세요.';

  @override
  String get credentialsSignInTooManyCodes =>
      '잘못된 코드를 너무 많이 입력했습니다. 로그인을 다시 시작하세요.';

  @override
  String get credentialsSignInRetryLater =>
      '로그인 서비스가 지금 응답하지 않습니다. 1분 기다린 뒤 다시 시도하세요.';

  @override
  String get credentialsSignInRefused =>
      '로그인이 거부되었습니다. 다시 시작하고 요청된 모든 권한을 승인하세요.';

  @override
  String get credentialsSignInNotSaved => '로그인은 되었지만 서버가 저장하지 못했습니다. 다시 시도하세요.';

  @override
  String credentialsSignInUnavailable(String provider) {
    return '이 서버에는 아직 $provider 로그인이 설정되지 않았습니다.';
  }

  @override
  String get credentialsSignInPhoneUnreachable =>
      '이 서버의 로그인 콜백 주소는 휴대폰에서 안전하게 접근할 수 없습니다. 데스크톱 앱에서 로그인하거나 서버 소유자에게 공개 HTTPS 주소를 설정해 달라고 요청하세요.';

  @override
  String get credentialsLoginTimedOut => '로그인 시간이 만료되었습니다. 다시 로그인해 보세요.';

  @override
  String get credentialsCopyCode => '코드 복사';

  @override
  String get credentialsDeviceCodeHint =>
      '제공업체 페이지에서 이 코드를 확인하세요. 서버에서 로그인을 완료할 때까지 이 화면을 열어 두세요.';

  @override
  String get credentialsPasteRedirect => '승인 코드 또는 리디렉션 URL';

  @override
  String get credentialsPasteRedirectHint => '제공업체의 코드 또는 전체 리디렉션 URL 붙여넣기';

  @override
  String get credentialsCompleteLogin => '로그인 완료';

  @override
  String get credentialsUpdateToken => '토큰 업데이트';

  @override
  String get credentialsAddToken => '토큰 추가';

  @override
  String get credentialsPersonalToken => '개인용 액세스 토큰';

  @override
  String get credentialsPersonalTokenHint => '개인용 액세스 토큰 붙여넣기';

  @override
  String get credentialsStopWatching => '상태 확인 중지';

  @override
  String get transcriptClaudeSignInExpiredTitle => 'Claude Code 로그인이 만료되었습니다';

  @override
  String get transcriptClaudeSignInExpiredBody =>
      'Claude Code 계정이 로그인되어 있지 않거나 로그인이 더 이상 작동하지 않아 실행이 중지되었습니다. 설정 → 서버 → 모델 제공업체에서 로그인한 뒤 이 턴을 재시도하세요.';

  @override
  String get transcriptSignInExpiredTitle => '제공자 로그인이 만료되었습니다';

  @override
  String get transcriptSignInExpiredBody =>
      '제공자 자격 증명이 더 이상 작동하지 않아 실행이 중지되었습니다. 설정 → 서버 → 모델 제공업체에서 다시 연결한 뒤 이 턴을 재시도하세요.';

  @override
  String get permissionHostExecution => '호스트에서 명령 실행';

  @override
  String get permissionControlPlaneWrite => '스페이스, 대화, 실행 변경';

  @override
  String get permissionControlPlaneDelete => '스페이스, 파이프라인, 실행 삭제';

  @override
  String get permissionAutomationChange => '파이프라인, 트리거, 스케줄 변경';

  @override
  String get permissionRunStart => '다른 스페이스와 파이프라인에서 실행 시작';

  @override
  String credentialsSignInLapsed(String provider) {
    return '$provider 로그인이 만료되었습니다. 다시 로그인하세요.';
  }

  @override
  String get credentialsSignInPaused =>
      '일시 중지됨: 이 워크스페이스의 로그인 서비스가 변경되었습니다. 서비스가 돌아오면 다시 작동합니다.';

  @override
  String credentialsProviderUnreachable(String provider) {
    return '지금은 $provider에 연결할 수 없습니다. 다시 시도하는 중입니다.';
  }

  @override
  String get credentialsScopeWorkspace => '이 워크스페이스만';

  @override
  String get credentialsScopeAllWorkspaces => '모든 워크스페이스';

  @override
  String get credentialsRemoveConfirmWorkspace =>
      '저장된 자격 증명을 이 워크스페이스에서 제거할까요? 다른 워크스페이스는 각자의 자격 증명을 유지합니다.';

  @override
  String get credentialsRemoveConfirmAllWorkspaces =>
      '저장된 자격 증명을 공유하는 모든 워크스페이스에서 제거할까요?';

  @override
  String get credentialsSignInServerRestarted =>
      '서버가 다시 시작되었습니다. 로그인을 다시 시작하세요.';

  @override
  String repoAccessInstallApp(String owner, String names) {
    return '자동화가 $names에 접근할 수 있도록 $owner에 GitHub App을 설치하세요. 탭하면 GitHub가 열립니다.';
  }

  @override
  String repoAccessAskAdminInstall(String owner, String names) {
    return '$owner에 GitHub App이 설치되어 있지 않아 자동화가 $names에 접근할 수 없습니다. 워크스페이스 관리자에게 설치를 요청하세요.';
  }

  @override
  String repoAccessAddToApp(String names) {
    return '$names을(를) GitHub App 리포지토리에 추가하세요. 탭하면 GitHub가 열립니다.';
  }

  @override
  String repoAccessAskAdminAdd(String names) {
    return 'GitHub App이 아직 $names을(를) 볼 수 없습니다. 워크스페이스 관리자에게 App 리포지토리에 추가해 달라고 요청하세요.';
  }

  @override
  String repoAccessSuspended(String names) {
    return 'GitHub App 설치가 일시 중단됨. 계정 소유자가 GitHub에서 설치를 재개할 때까지 $names의 자동화가 일시 중지됩니다.';
  }

  @override
  String repoAccessOwnerCannotSee(String names) {
    return '이 워크스페이스 자동화의 책임자가 더 이상 $names을(를) 볼 수 없어서, 그곳에서는 그 사람을 대신해 아무것도 실행되지 않습니다.';
  }

  @override
  String repoAccessOwnerNotSignedIn(String names) {
    return '이 워크스페이스 자동화의 책임자가 포지에 로그인하지 않아서, $names의 자동화는 그 사람이 로그인할 때까지 기다립니다.';
  }

  @override
  String repoAccessRetrying(String names) {
    return '$names 접근 권한을 확인하지 못했습니다. 다시 시도하는 중입니다.';
  }

  @override
  String hiddenReposSignIn(int count, String forge) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$forge에 로그인하면 리포지토리 $count개의 풀 리퀘스트를 더 볼 수 있습니다',
    );
    return '$_temp0';
  }

  @override
  String hiddenReposNoForgeAccess(int count, String forge) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$forge 계정에서 볼 수 없어 리포지토리 $count개가 숨겨져 있습니다',
    );
    return '$_temp0';
  }

  @override
  String hiddenReposNoGrant(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '이 워크스페이스에서 접근 권한이 없어 리포지토리 $count개가 숨겨져 있습니다',
    );
    return '$_temp0';
  }

  @override
  String hiddenReposChecking(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '리포지토리 $count개에 대한 접근 권한을 더 확인하는 중…',
    );
    return '$_temp0';
  }

  @override
  String get credentialsAtlassianEmail => 'Atlassian 계정 이메일';

  @override
  String get credentialsAtlassianEmailInvalid => 'Atlassian 계정의 이메일 주소를 입력하세요.';

  @override
  String get credentialsBitbucketApiToken => 'API 토큰';

  @override
  String repoAccessAutomationTokenMissing(String names) {
    return '$names을(를) 읽을 수 있는 자동화 토큰이 없어 그곳의 백그라운드 작업이 일시 중지되었습니다. 관리자가 설정 → 저장소에서 추가할 수 있습니다.';
  }

  @override
  String get credentialsSignInConfirmInBrowser =>
      '브라우저에서 확인한 뒤 표시된 코드를 아래 입력란에 입력하세요.';

  @override
  String get credentialsSignInAccountAlreadyBound =>
      '이 계정은 이 서버의 다른 사용자에게 이미 연결되어 있습니다. 다른 계정으로 로그인하세요.';

  @override
  String credentialsTokenUnreachable(String provider) {
    return '토큰을 확인하려고 $provider에 연결할 수 없습니다. 잠시 후 다시 시도하세요.';
  }

  @override
  String credentialsTokenRejected(String provider) {
    return '$provider가 이 토큰을 허용하지 않습니다. 전체를 복사했는지, 취소되지 않았는지 확인하세요.';
  }

  @override
  String credentialsTokenWrongKind(String provider) {
    return '개인 토큰이 아닙니다. 프로젝트, 그룹, 워크스페이스, 봇 토큰이 아니라 내 $provider 계정의 개인 액세스 토큰을 붙여넣으세요.';
  }

  @override
  String credentialsTokenNarrowScope(String scope) {
    return '이 토큰에는 $scope 스코프가 없습니다. 리뷰와 댓글 작성에 필요합니다. 해당 스코프가 포함된 토큰을 만드세요.';
  }

  @override
  String get credentialsTokenExpired => '이 토큰은 만료되었습니다. 새 토큰을 만들어 여기에 붙여넣으세요.';

  @override
  String get credentialsSignInRateLimited =>
      '지금은 요청이 너무 많습니다. 잠시 기다린 후 다시 시도하세요.';

  @override
  String get credentialsSignInCancelled =>
      '로그인이 취소되었거나 거부되었습니다. 준비되면 다시 시작하세요.';

  @override
  String get credentialsSignInNoLongerOpen =>
      '이 로그인은 취소되었거나, 사용되었거나, 교체되어 더 이상 열려 있지 않습니다. 다시 시작하세요.';

  @override
  String get noWorkspacesYetHint =>
      '워크스페이스 관리자가 초대하거나 서버 소유자가 워크스페이스를 만들어 줄 수 있습니다.';

  @override
  String repoAccessReplaced(String repos, String forge) {
    return '$repos는 이제 $forge의 다른 리포지토리를 가리킵니다. 계속 사용하려면 데스크톱 또는 웹 앱에서 다시 연결하세요.';
  }

  @override
  String repoAccessAskAdminRelink(String repos, String forge) {
    return '$repos는 이제 $forge의 다른 리포지토리를 가리킵니다. 다시 사용하려면 워크스페이스 관리자가 다시 연결해야 합니다.';
  }

  @override
  String get runSandboxUnavailableTitle => '에이전트에는 이 서버의 샌드박스가 필요합니다';

  @override
  String get runSandboxUnavailable =>
      '이 서버에는 샌드박스가 없으므로 서버 소유자만 여기서 에이전트를 실행할 수 있습니다. 소유자는 샌드박스를 설치하거나 모든 사용자에 대해 샌드박스를 끌 수 있습니다.';

  @override
  String get scriptToolCalls => '도구 호출';

  @override
  String scriptCallCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '호출 $count회',
      one: '호출 1회',
    );
    return '$_temp0';
  }

  @override
  String scriptCallsRunning(int count) {
    return '$count개 실행 중';
  }

  @override
  String scriptCallsOk(int count) {
    return '$count개 성공';
  }

  @override
  String scriptCallsFailed(int count) {
    return '$count개 실패';
  }

  @override
  String scriptCallsDenied(int count) {
    return '$count개 거부됨';
  }

  @override
  String scriptCallsCancelled(int count) {
    return '$count개 취소됨';
  }

  @override
  String scriptCallsQueued(int count) {
    return '$count개 대기 중';
  }

  @override
  String scriptCallsSkipped(int count) {
    return '$count개 건너뜀';
  }

  @override
  String get scriptStepQueued => '대기 중';

  @override
  String get scriptStepSkipped => '건너뜀';

  @override
  String get scriptGroupLoop => '반복';

  @override
  String get scriptGroupEach => '항목마다';

  @override
  String get scriptGroupParallel => '동시 실행';

  @override
  String get scriptGroupFunction => '함수';

  @override
  String scriptCallsHidden(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '호출 $count개 더 표시',
      one: '호출 1개 더 표시',
    );
    return '$_temp0';
  }

  @override
  String get scriptCallsUnplaced => '스크립트에 배치되지 않은 호출';

  @override
  String get scriptToolComputed => '도구';

  @override
  String scriptStepSemantics(String subject, String state) {
    return '$subject, $state';
  }

  @override
  String get scriptSourceLabel => '스크립트';

  @override
  String scriptSourceLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count줄',
      one: '1줄',
    );
    return '$_temp0';
  }

  @override
  String get scriptStateRunning => '실행 중';

  @override
  String get scriptStateCompleted => '완료됨';

  @override
  String get scriptStateFailed => '실패';

  @override
  String get scriptStateTimedOut => '시간 초과';

  @override
  String get scriptStateCancelled => '취소됨';

  @override
  String get scriptStateMemoryExceeded => '메모리 부족';

  @override
  String get scriptStateOutputExceeded => '출력 초과';

  @override
  String get scriptStateSandboxError => '샌드박스 오류';

  @override
  String get scriptStateRefused => '거부됨';

  @override
  String get scriptOriginLine => '에이전트가 실행 중인 스크립트에서 온 요청';

  @override
  String get codeModeTitle => '코드 모드';

  @override
  String get codeModeAvailable => '사용 가능';

  @override
  String get codeModeUnavailable => '사용 불가';

  @override
  String codeModeUnavailableNote(String reason) {
    return '이 서버는 스크립트를 실행할 수 없으므로, 여기의 에이전트는 도구를 하나씩 호출합니다. 서버의 설명: $reason';
  }

  @override
  String get codeModeNoReason => '이유가 제공되지 않았습니다.';

  @override
  String get workKindUnknown => '이 버전이 알지 못하는 종류:';

  @override
  String get workRefusalUnknown => '서버가 이를 거부했습니다:';

  @override
  String workActionFailed(String error) {
    return '처리하지 못했습니다: $error';
  }

  @override
  String get wakeKindStopped => '사람이 실행을 중지해서 보류되었습니다.';

  @override
  String get wakeKindAttempts => '전달이 세 번 실패했습니다.';

  @override
  String get wakeKindAgentDeleted => '대화가 더 이상 없습니다.';

  @override
  String get wakeKindAgentNotDispatchable => '하위 대화가 닫혔습니다.';

  @override
  String get wakeKindConversationArchived => '대화가 보관되었습니다.';

  @override
  String get wakeKindPersonRemoved => '이 깨우기가 대신 행동하는 사람이 워크스페이스를 떠났습니다.';

  @override
  String get wakeKindBudgetBlocked => '예산 때문에 실행이 막혔습니다.';

  @override
  String get wakeKindTakeOver => '사람이 워크트리를 넘겨받았습니다.';

  @override
  String get wakeKindRateCapConversation =>
      '이 대화는 지난 한 시간 동안 깨우기로 실행을 30회 시작했습니다.';

  @override
  String get wakeKindRateCapWorkspace =>
      '이 워크스페이스는 지난 한 시간 동안 깨우기로 실행을 300회 시작했습니다.';

  @override
  String get wakeKindLiveRunNoInput => '여기서 에이전트의 라이브 실행은 입력을 받지 않습니다.';

  @override
  String get wakeKindLiveRunOtherOptions =>
      '여기서 에이전트의 라이브 실행은 다르게 돌고 있어서, 이 깨우기는 그 뒤에 자체 실행을 시작합니다.';

  @override
  String get wakeKindLiveRunOtherPerson =>
      '여기서 에이전트의 라이브 실행은 다른 사람을 대신하고 있어서, 이 깨우기는 그 뒤에 자체 실행을 시작합니다.';

  @override
  String get wakeKindDispatchRefused => '실행을 시작할 수 없었습니다.';

  @override
  String get wakeKindSandboxUnavailable => '읽기 전용 실행에 사용할 샌드박스가 없습니다.';

  @override
  String get wakeKindReadOnlyUnavailable =>
      '이 에이전트의 백엔드는 실행을 읽기 전용으로 유지할 수 없습니다.';

  @override
  String get wakeKindServerStopped => '서버 재시작으로 실행이 중지되었습니다.';

  @override
  String get wakeKindServerRestarted => '사람의 실행 중에 서버가 재시작되었습니다.';

  @override
  String get wakeKindGuardFailed => '전달 전 확인이 실패했습니다.';

  @override
  String get wakeKindLimit => '제공업체의 사용량 한도가 초기화되기를 기다리는 중입니다.';

  @override
  String get wakeKindLimitRunLive => '사용량 한도에 걸린 실행이 끝나기를 기다리는 중입니다.';

  @override
  String get wakeKindWakeMissed => '서버가 꺼져 있는 동안 놓쳤습니다.';

  @override
  String get wakeKindPipelineRunEnded => '파이프라인 실행이 끝났습니다.';

  @override
  String get wakeKindGoalEnded => '목표가 끝났습니다.';

  @override
  String get wakeKindGoalBudgetExhausted => '목표가 예산을 모두 썼습니다.';

  @override
  String get wakeKindGoalReviewStale => '이 리뷰를 요청한 뒤 목표가 바뀌었습니다.';

  @override
  String get wakeKindGoalPaused => '목표가 일시 중지되었습니다.';

  @override
  String get wakeKindGoalHeld => '목표가 보류 중입니다.';

  @override
  String get wakeKindGoalStopped => '목표가 중지되었습니다.';

  @override
  String get wakeKindAskSettled => '이 깨우기가 답하는 질문은 이미 정리되었습니다.';

  @override
  String get wakeKindRuleEnded => '일정이 끝났습니다.';

  @override
  String get wakeRefusalNotYours =>
      '이 깨우기는 다른 사람을 대신합니다. 그 사람만 전달하거나 다시 시작할 수 있습니다.';

  @override
  String get wakeRefusalSettled => '이 깨우기는 이미 정리되었습니다.';

  @override
  String get goalRefusalAlreadyActive => '이 대화에는 이미 활성 목표가 있습니다.';

  @override
  String get goalRefusalNotInReview => '이 목표는 리뷰를 기다리는 중이 아닙니다.';

  @override
  String get goalRefusalEvidenceIncomplete => '목표의 근거가 불완전합니다.';

  @override
  String get goalRefusalClaimPending => '완료했다는 주장을 아직 확인하는 중입니다.';

  @override
  String get goalRefusalNotActiveSegment => '이 목표는 실행 중인 구간이 없습니다.';

  @override
  String get goalRefusalNotYours => '이 목표를 시작한 사람만 그렇게 할 수 있습니다.';

  @override
  String get goalRefusalNotPaused => '먼저 목표를 일시 중지하세요.';

  @override
  String get goalRefusalContractInvalid => '목표의 계약을 읽을 수 없습니다.';

  @override
  String get goalRefusalCommandInvalid => '이 목표를 읽을 수 없습니다:';

  @override
  String get wakeRuleRefusalIntervalTooShort => '간격이 너무 짧습니다. 최소 1분 이상을 고르세요.';

  @override
  String get wakeRuleRefusalTooSoon => '그 시간은 너무 가깝습니다. 더 나중 시간을 고르세요.';

  @override
  String get wakeRuleRefusalLineageEnded => '이 깨우기 체인은 실행 횟수나 시간을 모두 썼습니다.';

  @override
  String get wakeRuleRefusalWatchTargetUnreadable => '이것이 감시하려는 대상을 읽을 수 없습니다.';

  @override
  String get wakeRuleRefusalExpiryRequired => '종료 날짜나 실행 횟수를 정해 주세요.';

  @override
  String get wakeRuleRefusalLimitReached => '이 대화에는 허용된 만큼 일정이 이미 있습니다.';

  @override
  String get wakeRuleRefusalInvalidWhen => '시간을 읽을 수 없습니다.';

  @override
  String get wakeRuleRefusalNoteTooLong => '메모가 너무 깁니다.';

  @override
  String get wakeRuleRefusalExpiryTooLong => '종료 시점이 너무 멉니다.';

  @override
  String get wakeRuleRefusalLimitOutOfRange => '실행, 일수 또는 예산 한도가 범위를 벗어났습니다.';

  @override
  String get wakeRuleRefusalNextOutsideLoop => '다음 시간을 스스로 고를 수 있는 것은 반복뿐입니다.';

  @override
  String get wakeRuleRefusalWatchRefused => '감시할 수 없습니다.';

  @override
  String get wakeRuleRefusalRuleEnded => '그 일정은 이미 끝났습니다.';

  @override
  String get wakeRuleRefusalNotYours => '그 일정은 다른 사람의 것입니다.';

  @override
  String get wakeRuleEndFired => '한 번 실행을 마쳤습니다.';

  @override
  String get wakeRuleEndExpired => '종료 날짜에 도달했습니다.';

  @override
  String get wakeRuleEndRunCap => '실행 횟수를 모두 썼습니다.';

  @override
  String get wakeRuleEndCostCap => '비용 상한에 도달했습니다.';

  @override
  String get wakeRuleEndGoalEnded => '목표가 끝났습니다.';

  @override
  String get wakeRuleEndCancelled => '취소되었습니다.';

  @override
  String get wakeRuleEndMemberRemoved => '이 일정을 맡은 사람이 워크스페이스를 떠났습니다.';

  @override
  String get wakeRuleEndInvalidRow => '저장된 설정을 읽을 수 없었습니다.';

  @override
  String goalHoldWorking(int segment) {
    final intl.NumberFormat segmentNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String segmentString = segmentNumberFormat.format(segment);

    return '$segmentString 구간을 작업하는 중입니다. 아무도 조치할 필요가 없습니다.';
  }

  @override
  String get goalHoldWaiting => '받아야 할 작업을 기다리는 중입니다. 스스로 계속됩니다.';

  @override
  String goalHoldWaitingUntil(String time) {
    return '받아야 할 작업을 기다리는 중입니다. 늦어도 $time에는 스스로 계속됩니다.';
  }

  @override
  String get goalHoldVerifying => '완료했다고 말했습니다. 서버가 검사를 실행하고, 그다음 리뷰어가 결정합니다.';

  @override
  String get goalHoldLimit =>
      '제공업체의 사용량 한도에 걸려 일시 중지되었습니다. 초기화 후 스스로 다시 시작합니다.';

  @override
  String goalHoldLimitUntil(String time) {
    return '제공업체의 사용량 한도에 걸려 일시 중지되었습니다. $time에 스스로 다시 시작합니다.';
  }

  @override
  String get goalHoldPerson => '대화에서 사람이 답하기를 기다리는 중입니다. 누군가 답하면 계속됩니다.';

  @override
  String get goalHoldByPerson =>
      '사람이 일시 중지했습니다. 누군가 다시 시작할 때까지 일시 중지된 상태로 있습니다.';

  @override
  String get goalHoldNeedsReview =>
      '리뷰 대기 중: 스스로 계속할 수 없습니다. 완료로 승인하거나, 다시 시작하거나, 취소하세요.';

  @override
  String get goalHoldBudget => '예산을 모두 썼습니다. 계속하려면 예산을 올리세요.';

  @override
  String goalHoldLimitParks(int count, int max) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);
    final intl.NumberFormat maxNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String maxString = maxNumberFormat.format(max);

    return '사용량 한도 일시 중지: $countString회 / 최대 $maxString회';
  }

  @override
  String get goalHoldDetailStalled => '마지막 구간들에서 진전이 없었습니다.';

  @override
  String get goalHoldDetailStalledWaiting => '진전 없이 같은 작업을 24시간 동안 기다렸습니다.';

  @override
  String get goalHoldDetailVerificationFailed => '마지막 검사가 실패했습니다.';

  @override
  String get goalHoldDetailCannotVerify => '검사기가 완료 여부를 판단하지 못했습니다.';

  @override
  String get goalHoldDetailSandboxUnavailable => '검사를 실행할 샌드박스가 없습니다.';

  @override
  String get goalHoldDetailCheckerUnavailable =>
      '검사기 에이전트를 사용할 수 없습니다. 다른 검사기를 고른 뒤 다시 시작하세요.';

  @override
  String get goalHoldDetailCheckBroken => '이 검사를 실행할 수 없습니다:';

  @override
  String get goalHoldDetailWakeSkipped => '깨우기가 전달되지 않았습니다.';

  @override
  String get goalHoldDetailClaimPending => '완료했다는 주장이 검사를 기다리고 있습니다.';

  @override
  String get goalHoldDetailUnanswered => '사람에게 한 질문이나 승인 요청에 답이 없습니다.';

  @override
  String get goalHoldDetailLimitParks => '사용량 한도에 너무 자주 걸렸습니다. 살펴본 뒤 다시 시작하세요.';

  @override
  String get goalHoldDetailInput => '대화에서 답을 기다리는 중입니다.';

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

    return '구간 $runString / $maxString';
  }

  @override
  String goalSegmentsNoCap(int run) {
    final intl.NumberFormat runNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String runString = runNumberFormat.format(run);

    return '구간 $runString, 상한 없음';
  }

  @override
  String goalMoney(String spent, String cap) {
    return '$cap 중 $spent 사용';
  }

  @override
  String goalDeadline(String time) {
    return '기한 $time';
  }

  @override
  String get goalPipelineStep => '파이프라인 단계가 이 목표를 추진합니다.';

  @override
  String get goalSummaryHeading => '마지막 요약';

  @override
  String get goalDoneMeans => '완료 기준';

  @override
  String get goalChecks => '검사';

  @override
  String get goalBoundaries => '경계';

  @override
  String get goalStopWhen => '다음일 때 멈추고 묻기';

  @override
  String get goalNoMachineCheck => '기계 검사 없음. 리뷰어가 읽을 수 있는 내용으로 판단합니다.';

  @override
  String get goalCheckEnvironment => '환경 작업';

  @override
  String goalLastCheck(int round, String time) {
    final intl.NumberFormat roundNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String roundString = roundNumberFormat.format(round);

    return '마지막 검사, 라운드 $roundString, $time';
  }

  @override
  String get goalClaim => '주장한 내용';

  @override
  String get goalCheckPassed => '통과';

  @override
  String goalCheckFailed(int code) {
    return '실패, 종료 코드 $code';
  }

  @override
  String get goalCheckTimedOut => '시간 초과';

  @override
  String get goalCheckNotRerun => '다시 실행 안 함: 바뀐 것이 없음';

  @override
  String get goalCheckBroken => '실행할 수 없음';

  @override
  String get goalCriterionMet => '충족';

  @override
  String get goalCriterionUnmet => '미충족';

  @override
  String get goalCriterionCannotTell => '판단할 수 없음';

  @override
  String get goalVerdictPass => '판정: 완료';

  @override
  String get goalVerdictFail => '판정: 미완료';

  @override
  String get goalVerdictCannotVerify => '판정: 판단할 수 없음';

  @override
  String get goalConcerns => '우려 사항';

  @override
  String goalVerifiedBy(String agent) {
    return '$agent가 검증함';
  }

  @override
  String get goalClosedByPerson => '통과한 검사 없이 사람이 닫음';

  @override
  String get goalApprove => '완료 승인';

  @override
  String get goalApproveTitle => '이 목표를 완료로 닫을까요?';

  @override
  String get goalApproveBody =>
      '어떤 검사도 확인하지 않았습니다. 자신의 판단으로 닫는 것이며, 목표에는 사람이 검증 없이 닫았다고 기록됩니다.';

  @override
  String get goalApproveConfirm => '완료로 닫기';

  @override
  String get goalResumeNotYours => '다시 시작하거나 예산을 올리는 일은 시작한 사람만 할 수 있습니다.';

  @override
  String get goalChooseChecker => '다른 검사기 고르기';

  @override
  String goalCheckerSet(String agent) {
    return '이제 $agent가 검사합니다. 다시 검증하려면 다시 시작하세요.';
  }

  @override
  String get goalSchedules => '일정';

  @override
  String get goalRepeat => '반복';

  @override
  String get goalCreateChecks => '검사 (선택 사항)';

  @override
  String get goalCreateCheckHint => '작업이 끝났을 때 통과하는 명령';

  @override
  String get goalCreateAddCheck => '검사 추가';

  @override
  String get goalCreateRemoveCheck => '검사 제거';

  @override
  String get goalCreateSegmentCap => '구간 상한 (선택 사항)';

  @override
  String get goalCreateSegmentInvalid => '구간 상한은 1 이상의 정수여야 합니다.';

  @override
  String get scheduleCreateTitle => '프롬프트 반복하기';

  @override
  String get scheduleCadence => '얼마나 자주';

  @override
  String get scheduleEveryMinutes => 'N분마다';

  @override
  String get scheduleEveryHours => 'N시간마다';

  @override
  String get scheduleSelfPaced => '자율 조정';

  @override
  String get scheduleSelfPacedHint =>
      '에이전트가 각 실행 뒤 1분에서 1시간 사이에서 다음 실행까지의 지연을 정합니다.';

  @override
  String get scheduleInterval => '간격';

  @override
  String get scheduleNote => '각 실행은 무엇을 해야 하나요?';

  @override
  String get scheduleCostCap => '비용 상한(USD, 선택 사항)';

  @override
  String get scheduleExpiryDays => 'N일 뒤 종료 (선택 사항)';

  @override
  String get scheduleCreateInvalid =>
      '스페이스와 에이전트를 고르고, 각 실행이 무엇을 할지 쓰고, 1 이상의 정수를 입력하세요.';

  @override
  String get scheduleCreateButton => '일정 시작';

  @override
  String get scheduleCreateConfirmTitle => '이 일정을 시작할까요?';

  @override
  String scheduleCreateConfirmEveryMinutes(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString분마다 지금부터 실행합니다.',
      one: '1분마다 지금부터 실행합니다.',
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
      other: '$countString시간마다 지금부터 실행합니다.',
      one: '1시간마다 지금부터 실행합니다.',
    );
    return '$_temp0';
  }

  @override
  String get scheduleCreateConfirmSelfPaced =>
      '지금 실행한 뒤, 에이전트가 다시 실행할 시점을 정합니다.';

  @override
  String get scheduleCreated => '일정을 시작했습니다. 일정 목록에 나옵니다.';

  @override
  String get schedulesTitle => '일정';

  @override
  String get schedulesLoadFailed => '일정을 불러오지 못했습니다';

  @override
  String get schedulesEmpty => '일정이나 감시가 없습니다';

  @override
  String get schedulesEmptyDescription =>
      '목표 화면에서 프롬프트를 반복하거나, 대화에서 /loop 또는 /schedule을 보내세요.';

  @override
  String get scheduleMissing => '이 일정은 이 워크스페이스에서 더 이상 사용할 수 없습니다.';

  @override
  String scheduleEvery(String interval) {
    return '$interval마다';
  }

  @override
  String get scheduleSelfPacedLoop => '자율 조정 반복';

  @override
  String get scheduleCron => 'Cron 일정';

  @override
  String scheduleOnce(String time) {
    return '$time에 한 번';
  }

  @override
  String scheduleWatch(String event) {
    return '감시: $event';
  }

  @override
  String get scheduleWatchPrChecks => '풀 리퀘스트 검사';

  @override
  String get scheduleWatchPrReview => '풀 리퀘스트 리뷰';

  @override
  String get scheduleWatchPrMerged => '풀 리퀘스트 병합';

  @override
  String get scheduleWatchEnvironment => '환경';

  @override
  String get scheduleWatchTicket => '티켓';

  @override
  String get scheduleWatchPipelineRun => '파이프라인 실행';

  @override
  String get scheduleStatusActive => '활성';

  @override
  String get scheduleStatusPaused => '일시 중지됨';

  @override
  String get scheduleStatusEnded => '종료됨';

  @override
  String scheduleNext(String time) {
    return '다음 실행 $time';
  }

  @override
  String scheduleLast(String time) {
    return '마지막 실행 $time';
  }

  @override
  String scheduleRuns(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '실행 $countString회',
      one: '실행 1회',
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

    return '$maxString회 중 $countString회 실행';
  }

  @override
  String scheduleSkipped(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString회 건너뜀',
      one: '1회 건너뜀',
    );
    return '$_temp0';
  }

  @override
  String scheduleEnds(String time) {
    return '$time에 종료';
  }

  @override
  String scheduleChain(int count, String time) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '체인의 일부: 실행 $countString회 남음, $time에 종료';
  }

  @override
  String get scheduleNoteAgent => '에이전트가 직접 남긴 메모:';

  @override
  String get scheduleNotePerson => '사람이 남긴 메모:';

  @override
  String scheduleActsFor(String name) {
    return '$name 대신 실행';
  }

  @override
  String get scheduleActsForBot => '어떤 사람도 대신하지 않음';

  @override
  String get scheduleGoalBound => '목표와 함께 끝납니다.';

  @override
  String get schedulePause => '일시 중지';

  @override
  String get scheduleResume => '다시 시작';

  @override
  String get scheduleDelete => '삭제';

  @override
  String get scheduleRemove => '제거';

  @override
  String get scheduleDeleteTitle => '이 일정을 삭제할까요?';

  @override
  String get scheduleDeleteBody => '영원히 멈춥니다. 이미 실행된 내용은 되돌려지지 않습니다.';

  @override
  String get scheduleRemoveTitle => '이 일정을 제거할까요?';

  @override
  String get scheduleRemoveBody => '목록에서 사라집니다.';

  @override
  String get scheduleResumeNotYours => '이 일정이 대신하는 사람만 다시 시작할 수 있습니다.';

  @override
  String get scheduleResumeAdminOnly =>
      '어떤 사람도 소유하지 않은 일정은 워크스페이스 관리자만 다시 시작할 수 있습니다.';

  @override
  String get scheduleOpenConversation => '대화 열기';

  @override
  String get progressWaiting => '대기 중';

  @override
  String get progressNothingWaiting => '기다리는 것이 없습니다.';

  @override
  String get wakeOriginGoal => '목표';

  @override
  String get wakeOriginGoalCheck => '목표 검사';

  @override
  String get wakeOriginGoalReview => '목표 리뷰';

  @override
  String get wakeOriginSchedule => '일정';

  @override
  String get wakeOriginWatch => '감시';

  @override
  String get wakeOriginReply => '답글';

  @override
  String get wakeOriginMessage => '메시지';

  @override
  String get wakeOriginWorkFinished => '끝난 작업';

  @override
  String get wakeOriginLimitReset => '한도 초기화';

  @override
  String get wakeOriginRecovery => '복구';

  @override
  String get wakeOriginAssignment => '할당';

  @override
  String get wakeOriginPipelineStep => '파이프라인 단계';

  @override
  String get wakeOriginImprovementReview => '개선 리뷰';

  @override
  String wakeOriginReplyFrom(String source, String agent) {
    String _temp0 = intl.Intl.selectLogic(source, {
      'parent': '상위 대화의 답변',
      'other': '$agent의 답변',
    });
    return '$_temp0';
  }

  @override
  String wakeOriginMessageFrom(String source, String agent) {
    String _temp0 = intl.Intl.selectLogic(source, {
      'parent': '상위 대화의 메시지',
      'other': '$agent의 메시지',
    });
    return '$_temp0';
  }

  @override
  String wakeOriginWorkFinishedBy(String source, String agent) {
    String _temp0 = intl.Intl.selectLogic(source, {
      'parent': '상위 대화가 끝낸 작업',
      'other': '$agent가 끝낸 작업',
    });
    return '$_temp0';
  }

  @override
  String wakeDue(String time) {
    return '$time에 실행 예정';
  }

  @override
  String get wakeDueNow => '지금 실행 예정';

  @override
  String get wakeHeld => '보류됨';

  @override
  String wakeExpires(String time) {
    return '$time에 만료';
  }

  @override
  String wakeAttempt(int attempt) {
    final intl.NumberFormat attemptNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String attemptString = attemptNumberFormat.format(attempt);

    return '시도 $attemptString';
  }

  @override
  String get wakeCancel => '취소';

  @override
  String get wakeDeliverNow => '지금 전달';

  @override
  String get wakeResume => '다시 시작';

  @override
  String get wakeDismiss => '무시';

  @override
  String get wakeResumeOnlyTheirs => '이 실행의 주인인 사람만 다시 시작할 수 있습니다.';

  @override
  String get wakeRecovery => '이 실행 중에 서버가 재시작되었습니다. 다시 시작해서 이어 가거나 무시하세요.';

  @override
  String limitParkTitle(String provider, String time) {
    return '$provider의 사용량 한도에 걸려 일시 중지되었습니다. 한도는 $time에 재설정됩니다. 실행은 재설정 후 최대 7일 동안 다시 시작을 기다립니다.';
  }

  @override
  String limitParkTitleUnnamed(String time) {
    return '프로바이더의 사용량 한도에 걸려 일시 중지되었습니다. 한도는 $time에 재설정됩니다. 실행은 재설정 후 최대 7일 동안 다시 시작을 기다립니다.';
  }

  @override
  String get limitParkResumeNow => '지금 다시 시작';

  @override
  String get limitParkCancel => '취소';

  @override
  String limitParkResumed(String provider) {
    return '$provider 사용량 한도 이후 다시 시작했습니다.';
  }

  @override
  String limitParkGone(String provider) {
    return '더 이상 $provider 사용량 한도를 기다리지 않습니다.';
  }

  @override
  String get limitParkProviderUnknown => '제공업체';

  @override
  String get mobileHeldMessages => '보류된 메시지';

  @override
  String get heldSteeringTitle =>
      '실행이 가져가기 전에 끝나서 보류되었습니다. 지금 자신의 메시지를 보내거나 제거하세요.';

  @override
  String get heldSteeringRelease => '보류된 메시지 보내기';

  @override
  String get notifGoalCompleted => '목표 완료';

  @override
  String get notifGoalFailed => '목표 실패';

  @override
  String get notifGoalCancelled => '목표 취소됨';

  @override
  String get notifGoalBudgetExhausted => '목표가 예산을 모두 사용함';

  @override
  String get notifGoalNeedsReview => '목표가 내 리뷰를 기다립니다';

  @override
  String get notifGoalNeedsPerson => '목표에 내 확인이 필요합니다';

  @override
  String get notifGoalOnHold => '목표가 보류되었습니다';

  @override
  String get notifWakeRuleEnded => '일정이 끝났습니다';

  @override
  String notifWaitingDigest(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '나를 기다리는 항목 $countString개',
      one: '나를 기다리는 항목 1개',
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
      other: '개선안 $countString건이 제안되었습니다',
      one: '개선안이 제안되었습니다',
    );
    return '$_temp0';
  }

  @override
  String get notifPipelineRunHeld => '파이프라인 실행이 예산에서 보류되었습니다';

  @override
  String notifPipelineRunHeldBody(String spent, String cap) {
    return '$cap 중 $spent 사용';
  }

  @override
  String get notifNeedsYou => '내 확인 필요';

  @override
  String get notifDigestGoalReview => '목표가 리뷰를 기다립니다';

  @override
  String get notifDigestGoalPerson => '목표에 사람이 필요합니다';

  @override
  String get notifDigestHeldWake => '보류된 깨우기';

  @override
  String get notifDigestImprovement => '제안된 개선안';

  @override
  String get wakeKindRulePaused => '이 일정이 일시 중지되었습니다.';

  @override
  String get wakeKindRuleBusy => '에이전트가 바빴고, 이 일정은 그럴 때 건너뛰도록 설정되어 있습니다.';

  @override
  String get wakeKindRuleFolded => '같은 감시의 이후 이벤트가 그 자리를 대신했습니다.';

  @override
  String get wakeKindRuleSuperseded => '이 일정의 이후 시각이 이를 대체했습니다.';

  @override
  String get wakeKindRuleNotified => '이 일정은 알림만 보내므로 실행이 시작되지 않았습니다.';

  @override
  String get wakeKindRuleLimitParked => '이 일정은 제공업체의 사용량 한도가 초기화되기를 기다리는 중입니다.';

  @override
  String get improvementRefusalCooldown =>
      '이 대화에서 개선안 리뷰가 조금 전에 실행되었습니다. 나중에 다시 시도하세요.';

  @override
  String get improvementRefusalQueued => '이 대화의 개선안 리뷰가 이미 실행을 기다리고 있습니다.';

  @override
  String get steeringRefusalHeldByLimit =>
      '사용량 한도에서 보류된 메시지는 직접 보낼 수 없습니다. 일시 중지된 실행이 다시 시작되기를 기다립니다.';

  @override
  String limitParkCancelled(String provider) {
    return '$provider 사용량 한도 대기가 취소되었습니다.';
  }

  @override
  String limitParkExpired(String provider) {
    return '$provider 사용량 한도 대기가 실행이 다시 시작되기 전에 만료되었습니다.';
  }

  @override
  String limitParkSkipped(String provider) {
    return '실행이 $provider 사용량 한도 이후 다시 시작하지 않았습니다.';
  }

  @override
  String get heldSteeringLimitTitle =>
      '실행이 사용량 한도 재설정을 기다리는 동안 보류됩니다. 실행을 대신하는 사람이 다시 시작하면 전송됩니다.';

  @override
  String heldSteeringLimitAt(String time) {
    return '사용량 한도가 $time에 재설정될 때까지 보류됩니다. 실행을 대신하는 사람이 다시 시작하면 전송됩니다.';
  }

  @override
  String get heldSteeringOtherTitle => '서버가 보류했습니다. 제거할 수 있습니다.';

  @override
  String workRowWoke(int count, String who, String agent) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.selectLogic(who, {
      'checker': '대기 중인 항목 $countString건 때문에 검사기를 깨웠습니다',
      'unnamed': '대기 중인 항목 $countString건 때문에 이 대화의 에이전트를 깨웠습니다',
      'other': '대기 중인 항목 $countString건 때문에 $agent를 깨웠습니다',
    });
    String _temp1 = intl.Intl.selectLogic(who, {
      'checker': '검사기를 깨웠습니다',
      'unnamed': '이 대화의 에이전트를 깨웠습니다',
      'other': '$agent를 깨웠습니다',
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
      'checker': '서버가 꺼져 있는 동안 검사기에 대한 깨우기를 놓쳤습니다.',
      'unnamed': '서버가 꺼져 있는 동안 이 대화의 에이전트에 대한 깨우기를 놓쳤습니다.',
      'other': '서버가 꺼져 있는 동안 $agent에 대한 깨우기를 놓쳤습니다.',
    });
    return '$_temp0';
  }

  @override
  String workRowWakeSkipped(String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'checker': '검사기에 대한 깨우기가 전달되지 않았습니다.',
      'unnamed': '이 대화의 에이전트에 대한 깨우기가 전달되지 않았습니다.',
      'other': '$agent에 대한 깨우기가 전달되지 않았습니다.',
    });
    return '$_temp0';
  }

  @override
  String get wakeForChecker => '검사기용';

  @override
  String workRowScheduleCreated(String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'unnamed': '이 대화의 에이전트에 일정을 설정했습니다.',
      'other': '$agent의 일정을 설정했습니다.',
    });
    return '$_temp0';
  }

  @override
  String workRowScheduleEnded(String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'unnamed': '이 대화의 에이전트 일정이 끝났습니다.',
      'other': '$agent의 일정이 끝났습니다.',
    });
    return '$_temp0';
  }

  @override
  String workRowNoteFromAgent(String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'unnamed': '이 대화의 에이전트가 자신을 위해 자기 말로 이 메모를 남겼습니다:',
      'other': '$agent가 자신을 위해 자기 말로 이 메모를 남겼습니다:',
    });
    return '$_temp0';
  }

  @override
  String get workRowNoteFromPerson => '사람이 남긴 일정 메모:';

  @override
  String workRowCommandRefusedNamed(String command) {
    return '$command 명령을 서버가 거부했습니다.';
  }

  @override
  String get workRowCommandRefused => '명령을 서버가 거부했습니다.';

  @override
  String workRowCapRaised(String person, String from, String to) {
    return '$person이(가) 파이프라인의 지출 상한을 $from에서 $to로 올렸습니다.';
  }

  @override
  String workRowCapRaisedNoAmounts(String person) {
    return '$person이(가) 파이프라인의 지출 상한을 올렸습니다.';
  }

  @override
  String get workRowApplyIncomplete =>
      '이 스킬에 대한 승인된 변경을 마치지 못했습니다. 그 사이 스킬이 바뀌었기 때문입니다. 제안은 되돌려졌습니다.';

  @override
  String get workRowOpenSchedule => '일정 열기';

  @override
  String get heldSteeringOthersTitle =>
      '실행이 가져가기 전에 끝나서 보류되었습니다. 메시지를 작성한 사람만 보낼 수 있습니다.';

  @override
  String get heldSteeringOnlyYours =>
      '자신의 메시지만 전송됩니다. 나머지는 작성한 사람이 보낼 때까지 기다립니다.';

  @override
  String heldSteeringWrittenBy(String name) {
    return '$name이(가) 작성';
  }

  @override
  String get steeringRefusalNotYours =>
      '보류된 메시지는 작성한 사람만 보낼 수 있으며, 여기 있는 메시지는 모두 다른 사람의 것입니다.';

  @override
  String get steeringRefusalNeedsWrite =>
      '다른 사람을 대신해 수행하는 실행에 메시지를 보내려면 이 스페이스 저장소에 대한 작성 권한이 필요합니다.';

  @override
  String get refusalPlanAlreadyDecided => '이 계획은 이미 승인, 거절 또는 대체되었습니다.';

  @override
  String get refusalConversationNotChild => '이 방법으로는 하위 대화만 중지하거나 닫을 수 있습니다.';

  @override
  String get refusalAgentChildClosed => '그 하위 대화는 닫혀 있어 더 이상 메시지를 받지 않습니다.';

  @override
  String get refusalConversationChildTarget =>
      '하위 대화는 여기서 사용할 수 없습니다. 그 하위 대화가 속한 대화를 고르세요.';

  @override
  String get refusalConversationChildMode => '하위 대화의 모드는 바꿀 수 없습니다.';

  @override
  String get refusalConversationChildArchive =>
      '하위 대화는 속한 대화와 함께 보관됩니다. 대신 닫으세요.';

  @override
  String get refusalConversationChildFork =>
      '하위 대화는 포크할 수 없습니다. 대신 주 대화를 포크하세요.';

  @override
  String get refusalAgentTurnCeiling =>
      '이 대화와 하위 대화들이 한 턴에 허용된 메시지 수를 모두 보냈습니다. 주 대화의 다음 턴이 시작된 뒤 다시 시도하세요.';

  @override
  String get refusalAgentBusBusy => '이 대화와 하위 대화들이 바쁩니다. 잠시 후 다시 시도하세요.';

  @override
  String get refusalAgentRosterFull =>
      '이 대화가 가질 수 있는 하위 대화 수가 가득 찼습니다. 먼저 하나를 닫으세요.';

  @override
  String get refusalAgentTitleTaken => '이 안의 다른 하위 대화가 이미 그 제목을 사용하고 있습니다.';

  @override
  String get refusalAgentTitleInvalid =>
      '하위 대화의 제목은 1자 이상 80자 이하여야 하며, parent, all, you 중 하나일 수 없습니다.';

  @override
  String get refusalRunSettingsUnavailable =>
      '이 워크스페이스에서는 그 모델을 더 이상 실행할 수 없습니다. 다른 모델을 고르고 다시 시도하세요.';

  @override
  String get refusalRunSettingsDefaultUnavailable =>
      '워크스페이스 기본 모델은 이 서버에서 실행할 수 없습니다. 이 대화에 쓸 모델을 고르거나, 데스크톱 또는 웹 앱의 설정 → 워크스페이스 → 모델에서 기본값을 바꾸세요.';

  @override
  String get refusalGoalCheckerUnavailable =>
      '이 워크스페이스에서는 그 검사기 모델을 실행할 수 없습니다. 다른 검사기를 고르세요.';

  @override
  String get refusalApprovalAuthorityRequired =>
      '이 요청에는 이 에이전트가 대신하는 사람 또는 워크스페이스 관리자만 답할 수 있습니다.';

  @override
  String get refusalPersonAnswersEveryTime =>
      '이 종류의 작업은 항상 묻습니다. 규칙으로 허용할 수 없습니다.';

  @override
  String get refusalStorageBusy => '서버 데이터베이스가 지금 사용 중입니다. 잠시 후 다시 시도하세요.';

  @override
  String get refusalStorageFull =>
      '서버 디스크 공간이 부족해 아무것도 저장할 수 없습니다. 서버 소유자가 공간을 확보해야 합니다.';

  @override
  String get refusalStorageDamaged =>
      '이 워크스페이스의 데이터가 손상되었습니다. 서버 소유자가 백업에서 복원해야 합니다.';

  @override
  String get refusalStorageReadOnly =>
      '데이터베이스 무결성 검사에 실패해서, 서버 소유자가 백업에서 복원하기 전까지 이 워크스페이스는 읽기 전용입니다. 변경 사항을 저장할 수 없습니다.';

  @override
  String get refusalStorageNewerSchema =>
      '이 데이터는 더 최신 버전의 서버에서 작성되었습니다. 서버를 업데이트한 뒤 다시 시도하세요.';

  @override
  String get refusalStorageForeignFile =>
      '서버가 직접 작성하지 않은 데이터베이스 파일을 찾았습니다. 서버 소유자가 서버의 데이터 폴더를 확인해야 합니다.';

  @override
  String get refusalWorkspaceDeleted => '이 워크스페이스는 삭제되었습니다.';

  @override
  String get refusalIdempotencyInProgress =>
      '이 요청은 아직 처리 중입니다. 완료될 때까지 기다린 뒤 결과를 확인하세요.';

  @override
  String workRowSchedulePaused(String name, String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'unnamed': '$name이(가) 이 대화의 에이전트 일정을 일시정지했습니다.',
      'other': '$name이(가) $agent의 일정을 일시정지했습니다.',
    });
    return '$_temp0';
  }

  @override
  String get goalVerdictObjective => '목표 전체';

  @override
  String get notifDigestRequest => '답변 대기 중';

  @override
  String get mobileTicketAssigneesLoadFailed => '워크스페이스 사람 목록을 불러오지 못했습니다';

  @override
  String get mobileTicketNoAssignees => '이 워크스페이스에 담당자로 지정할 사람이 없습니다';

  @override
  String get mobileTicketUnassign => '담당자 해제';

  @override
  String get ticketStartWithAi => 'AI로 시작';

  @override
  String get ticketOpenAiConversation => 'AI 대화 열기';

  @override
  String get ticketStartNoModel =>
      '시작할 모델이 없습니다. 먼저 데스크톱 앱에서 워크스페이스 기본 모델을 설정하세요.';

  @override
  String get ticketStartClosed => '이 티켓은 닫혀 있습니다.';

  @override
  String get ticketStartNoSpace => '이 티켓에는 작업할 스페이스가 없습니다.';

  @override
  String get ticketStartAlreadyStarted => '이 티켓은 이미 대화가 진행 중입니다.';

  @override
  String get runSettingsTitle => '모델';

  @override
  String get runSettingsModelsFailed => '모델을 불러오지 못했습니다';

  @override
  String get runSettingsNoModels => '사용할 수 있는 모델이 없습니다. 데스크톱 앱에서 제공자를 연결하세요.';

  @override
  String get runSettingsEffort => '추론 강도';

  @override
  String get runSettingsEffortDefault => '기본값';

  @override
  String get runSettingsWorkspaceDefault => '워크스페이스 기본값 사용';

  @override
  String get runSettingsNoWorkspaceDefault => '워크스페이스 기본값이 설정되지 않았습니다';

  @override
  String get runSettingsPickModel => '모델 선택';

  @override
  String get runSettingsProviderSignIn => '제공자에 로그인';

  @override
  String get runSettingsProviderMissing => '사용 가능한 모델 없음';

  @override
  String get composerProviderNoticeOwner =>
      '이 워크스페이스에서는 아직 실행할 수 있는 모델이 없습니다. 에이전트와 대화하려면 데스크톱 또는 웹 앱의 설정 → 서버 → 모델 제공업체에서 모델 제공자에 로그인하세요.';

  @override
  String get composerProviderNoticeMember =>
      '이 워크스페이스에서는 아직 실행할 수 있는 모델이 없습니다. 에이전트와 대화할 수 있도록 서버 소유자에게 모델 제공자에 로그인해 달라고 요청하세요.';

  @override
  String get composerModelsUnknownNotice =>
      '이 워크스페이스에서 실행할 수 있는 모델 목록을 읽을 수 없습니다. 그래도 메시지를 보낼 수 있습니다.';

  @override
  String get runSettingsModelsUnreadable =>
      '지금은 모델 제공자 정보를 읽을 수 없어 모델을 표시할 수 없습니다. 다시 시도하세요.';

  @override
  String runSettingsLanesUnread(String lanes) {
    return '$lanes의 모델을 읽을 수 없습니다.';
  }

  @override
  String runSettingsChipSemantics(String model) {
    return '모델: $model. 모델 변경';
  }

  @override
  String get runSettingsDefaultMarker => '기본값';

  @override
  String get agentAssistant => '어시스턴트';

  @override
  String get agentMessageKindQuestion => '질문';

  @override
  String get agentMessageKindAnswer => '답변';

  @override
  String get agentMessageKindProgress => '진행';

  @override
  String get agentMessageKindReport => '리포트';

  @override
  String agentMessageRowSemantics(String from, String to) {
    return '$from에서 $to(으)로 보낸 메시지';
  }

  @override
  String get agentMessageShowMore => '더 보기';

  @override
  String get agentMessageShowLess => '접기';

  @override
  String get progressSubAgentIdle => '대기 중';

  @override
  String get progressSubAgentStopped => '중지됨';

  @override
  String get progressSubAgentReadOnly => '읽기 전용';

  @override
  String get progressStopSubAgent => '중지';

  @override
  String get progressChildConversations => '하위 대화';

  @override
  String get progressNoChildConversations => '이 대화의 에이전트가 아직 하위 대화를 시작하지 않았습니다';

  @override
  String get progressChildQueued => '대기 중';

  @override
  String progressOpenChild(String title) {
    return '$title 열기';
  }

  @override
  String progressStopChildTitle(String title) {
    return '$title 중지할까요?';
  }

  @override
  String get progressStopChildBody =>
      '진행 중인 실행이 중지됩니다. 하위 대화는 열린 상태로 남아 있으며, 그 대화에 메시지를 쓰면 다시 실행됩니다.';

  @override
  String get progressCloseChild => '닫기';

  @override
  String progressCloseChildTitle(String title) {
    return '$title을(를) 닫을까요?';
  }

  @override
  String get progressCloseChildBody =>
      '실행이 중지되고 대기 중인 깨우기는 취소됩니다. 상위 대화는 더 이상 이 대화에 쓸 수 없으며, 직접 메시지를 쓰면 다시 열립니다.';

  @override
  String get progressRunChecker => '검사기';

  @override
  String get progressRunSubagent => '서브에이전트';

  @override
  String get goalCheckerDefault => '기본 검사기';

  @override
  String get goalCheckerDefaultDetail => '스페이스의 검사기 또는 대화의 모델';

  @override
  String goalCheckerModel(String model) {
    return '$model이(가) 검사함';
  }

  @override
  String get workModel => '모델';

  @override
  String get workModelConversation => '대화의 모델';

  @override
  String get workModelConversationDetail => '대화가 쓰는 모델 또는 워크스페이스 기본값';

  @override
  String get refusalConversationArchived =>
      '이 대화는 보관되었습니다. 에이전트를 다시 시작하려면 보관을 해제하세요.';

  @override
  String get refusalSpaceArchived =>
      '이 스페이스는 보관되었습니다. 에이전트를 다시 시작하려면 스페이스를 복원하세요.';

  @override
  String get childStateHeld => '보류됨';

  @override
  String get childStateWaiting => '대기 중';

  @override
  String get workRunSettingsMissing =>
      '먼저 모델을 고르세요. 이 대화에는 모델이 없고 워크스페이스 기본값도 없습니다.';
}
