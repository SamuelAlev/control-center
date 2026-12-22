// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Korean (`ko`).
class AppLocalizationsKo extends AppLocalizations {
  AppLocalizationsKo([String locale = 'ko']) : super(locale);

  @override
  String steeringForceSendFailed(String error) {
    return '지금은 보낼 수 없습니다: $error';
  }

  @override
  String get questionAnswerNotDelivered =>
      '답변이 전달되지 않았습니다. 이미 답변되었거나 에이전트가 더 이상 기다리지 않을 수 있습니다.';

  @override
  String get succeeded => '성공';

  @override
  String agentRunRetryLabel(int number, String time) {
    return '재시도 #$number · $time';
  }

  @override
  String agentRunStarting(String time) {
    return '시작 중 · $time';
  }

  @override
  String get agentActivityFollowingLive => '실시간 활동 따라가는 중';

  @override
  String get agentActivityJumpToLatest => '최신으로 이동';

  @override
  String get agentActivityLoadFailed => '이 실행의 활동을 불러올 수 없습니다';

  @override
  String get agentActivityNotRecorded => '이 실행에 대해 기록된 활동이 없습니다';

  @override
  String get agentActivityNotRecordedHint =>
      '활동 캡처가 활성화되기 전에 완료된 실행에는 타임라인이 없습니다.';

  @override
  String get agentActivityRunUnavailable => '이 실행은 더 이상 사용할 수 없습니다';

  @override
  String agentActivitySubagentOf(String agent) {
    return '$agent의 서브에이전트';
  }

  @override
  String get agentActivityUnsupported => '연결된 서버에서는 활동 캡처를 사용할 수 없습니다';

  @override
  String get agentActivityUnsupportedHint => '앱을 다시 시작해 최신 서버 빌드를 반영하세요.';

  @override
  String get agentActivityUnsupportedHintRemote =>
      '연결된 서버를 업데이트하고 cc_server 프로세스를 다시 시작하세요.';

  @override
  String get agentActivityWaiting => '활동 대기 중…';

  @override
  String get created => '생성됨';

  @override
  String dictationStart(String shortcut) {
    return '받아쓰기 시작($shortcut)';
  }

  @override
  String dictationStop(String shortcut) {
    return '받아쓰기 중지($shortcut)';
  }

  @override
  String dictationHoldToTalkTooltip(String shortcut) {
    return '눌러서 말하기($shortcut)';
  }

  @override
  String get dictationReleaseToStop => '놓으면 중지';

  @override
  String get dictationFinalizing => '마무리 중…';

  @override
  String get dictationListening => '듣고 있습니다…';

  @override
  String get dictationUnavailable =>
      '받아쓰기에는 서버 호스트에 음성 모델이 필요합니다. 음성 설정에서 설정하세요.';

  @override
  String get dictationFailedToStart => '받아쓰기를 시작할 수 없습니다';

  @override
  String get dictationHoldToTalkTitle => '눌러서 말하기';

  @override
  String get dictationHoldToTalkDescription =>
      '마이크 버튼이나 단축키를 누른 채로 말하고 놓으면 중지됩니다. 꺼 두면 한 번 눌러 시작하고 다시 눌러 중지합니다.';

  @override
  String get focusConversation => '대화 포커스';

  @override
  String get ideAgentActivity => '에이전트 활동';

  @override
  String get keybindingPushToTalk => '눌러서 말하기';

  @override
  String get agentPermissions => '에이전트 권한';

  @override
  String get agentPermissionsSettingsDescription =>
      '에이전트가 스스로 할 수 있는 일, 먼저 물어야 하는 일, 절대 할 수 없는 일을 워크스페이스 또는 스페이스별로 정합니다.';

  @override
  String get agentPermissionsMatrixDescription =>
      '효과 종류마다 결정을 설정하세요. 규칙은 계단식으로 적용됩니다: 스페이스가 워크스페이스를, 워크스페이스가 모드 프리셋을 재정의하며, 가장 구체적인 규칙이 우선합니다.';

  @override
  String get guardrailLoading => '규칙 불러오는 중…';

  @override
  String get guardrailRulesLoadFailed => '권한 규칙을 불러올 수 없습니다.';

  @override
  String get guardrailScopeWorkspace => '워크스페이스';

  @override
  String get guardrailScopeSpace => '스페이스';

  @override
  String get guardrailSelectSpace => '스페이스 선택';

  @override
  String get guardrailNoSpaces => '이 워크스페이스에는 아직 스페이스가 없습니다.';

  @override
  String get guardrailClassFileDelete => '파일 삭제';

  @override
  String get guardrailClassFileWriteOutsideWorktree => '워크트리 밖에 쓰기';

  @override
  String get guardrailClassGitCommit => '커밋 생성';

  @override
  String get guardrailClassGitPush => '리모트에 푸시';

  @override
  String get guardrailClassPrCreate => '풀 리퀘스트 열기';

  @override
  String get guardrailClassPrPublish => '풀 리퀘스트 업데이트 또는 병합';

  @override
  String get guardrailClassVendorSyncWrite => '외부 트래커에 쓰기';

  @override
  String get guardrailClassNetworkEgress => '네트워크 접근';

  @override
  String get guardrailClassSecretAccess => '시크릿 읽기';

  @override
  String get guardrailClassPackageInstall => '패키지 설치';

  @override
  String get guardrailClassProcessSpawn => '프로세스 실행';

  @override
  String get guardrailClassWorkspaceMutation => '워크스페이스 구조 변경';

  @override
  String get guardrailClassEnclosureControl => '인클로저(rig) 조작';

  @override
  String get navRigs => '리그';

  @override
  String get rigsUnsupportedServer =>
      '이 서버는 rig 표면을 호스팅할 수 없습니다. 사용하려는 머신의 호스트 요구 사항을 확인하세요.';

  @override
  String get rigSurfaceComputer => '컴퓨터';

  @override
  String get rigSurfaceBrowser => '브라우저';

  @override
  String get rigSurfaceAndroid => 'Android';

  @override
  String get rigSurfaceIosSimulator => 'iOS 시뮬레이터';

  @override
  String get rigSurfaceAppWindow => '앱 창';

  @override
  String rigSurfaceBrowserEngine(String engine) {
    return '$engine';
  }

  @override
  String rigBrowserEngineHint(String engine) {
    return '내 머신과 격리된 일회용 $engine입니다. 다른 엔진을 열어 같은 페이지를 나란히 비교할 수 있습니다.';
  }

  @override
  String get rigPhaseReady => '준비됨';

  @override
  String get rigPhaseStarting => '시작 중';

  @override
  String get rigPhaseParked => '대기 중';

  @override
  String get rigPhaseClosing => '종료 중';

  @override
  String get rigPhaseClosed => '종료됨';

  @override
  String get rigPhaseFailed => '실패';

  @override
  String get rigPhaseUnknown => '알 수 없음';

  @override
  String get rigNotAccelerated => '에뮬레이션됨';

  @override
  String get rigAudioListen => '머신 소리 듣기';

  @override
  String get rigAudioMute => '머신 음소거';

  @override
  String get rigYouHaveControl => '제어 권한이 있습니다';

  @override
  String get rigBackendAvailable => '사용 가능';

  @override
  String get rigBackendUnavailable => '사용 불가';

  @override
  String get rigEgressNotEnforced =>
      '이 백엔드에서는 네트워크가 격리되지 않습니다 — 자체적으로 연결을 관리합니다.';

  @override
  String get rigStartMachine => '머신 시작';

  @override
  String get rigStartHint =>
      '이 대화에서 사용자와 에이전트가 공유하는 일회용 VM을 시작합니다. 닫으면 삭제되며, 그 안의 어떤 것도 컴퓨터에 영향을 주지 않습니다.';

  @override
  String get rigStartAndroidHint =>
      '서버에서 이미 실행 중인 Android 에뮬레이터에 연결합니다. 네트워크 액세스는 격리되지 않습니다.';

  @override
  String get rigStartIosHint =>
      'macOS 서버에 일회용 iOS Simulator를 생성합니다. 테스트 환경을 닫으면 삭제되며 네트워크 액세스는 격리되지 않습니다.';

  @override
  String get rigTechnicalDetails => '기술 세부 정보';

  @override
  String get rigStopMachine => '머신 중지';

  @override
  String get rigHomeButton => '홈';

  @override
  String get rigRotateClockwise => '시계 방향으로 회전';

  @override
  String get rigRotateCounterclockwise => '시계 반대 방향으로 회전';

  @override
  String get rigTakeScreenshot => '스크린샷 찍기';

  @override
  String get rigScreenshotSaved => '스크린샷이 저장됨';

  @override
  String rigScreenshotSaveFailed(String error) {
    return '스크린샷을 저장할 수 없음: $error';
  }

  @override
  String get rigSurfaceUnavailable => '이 서버는 이 종류의 머신을 호스팅할 수 없습니다.';

  @override
  String get rigTabNeedsConversation =>
      '먼저 대화를 여세요 — 머신은 하나의 대화에 속하므로 사용자와 에이전트가 같은 화면을 보게 됩니다.';

  @override
  String get ideMenuSectionTools => '도구';

  @override
  String get ideMenuSectionMachines => '머신';

  @override
  String get ideMenuSectionReopen => '다시 열기';

  @override
  String get ideMenuSearchHint => '검색';

  @override
  String get ideMenuNoMatches => '일치 항목 없음';

  @override
  String get rigMenuComputer => '컴퓨터';

  @override
  String get rigMenuBrowser => '브라우저';

  @override
  String get rigMenuAndroid => 'Android';

  @override
  String get rigMenuIosSimulator => 'iOS 시뮬레이터';

  @override
  String rigLabelNumbered(String label, String suffix) {
    return '$label $suffix';
  }

  @override
  String ideCloseKeepTitle(String name) {
    return '$name을(를) 닫을까요?';
  }

  @override
  String get ideCloseKeepBodyMachine =>
      '머신은 백그라운드에서 계속 실행됩니다 — 사이드바에서 언제든 다시 열 수 있습니다. 지금 메모리를 비우려면 종료하세요.';

  @override
  String get ideCloseKeepBodyShell =>
      '명령은 백그라운드에서 계속 실행됩니다 — 사이드바에서 언제든 셸을 다시 열 수 있습니다. 지금 하던 작업을 멈추려면 종료하세요.';

  @override
  String get ideCloseKeepBodyAgent =>
      '에이전트는 백그라운드에서 계속 작업합니다 — 사이드바에서 언제든 대화를 다시 열 수 있습니다. 지금 실행을 끝내려면 중지하세요.';

  @override
  String get ideCloseKeepRunning => '계속 실행';

  @override
  String get ideCloseShutDownMachine => '종료';

  @override
  String get ideCloseEndShell => '셸 종료';

  @override
  String get ideCloseStopAgent => '에이전트 중지';

  @override
  String get rigsSettingsSubtitle =>
      '이 서버가 부팅할 수 있는 것, 필요한 베이스 이미지, 현재 실행 중인 머신';

  @override
  String get rigsCapabilitiesTitle => '이 서버';

  @override
  String get rigInstallIosAutomation => 'iOS 자동화 브리지 설치';

  @override
  String get rigInstallingIosAutomation => 'iOS 자동화 브리지 설치 중…';

  @override
  String get rigIosAutomationInstalled => 'iOS 자동화 브리지 설치됨';

  @override
  String get rigsImagesTitle => '베이스 이미지';

  @override
  String get rigsImagesHint =>
      '모든 리그는 이 읽기 전용 이미지 중 하나로 부팅됩니다. 각 세션은 폐기 가능한 오버레이에 기록하므로 한 리그가 다음 리그의 시작점을 절대 바꿀 수 없습니다.';

  @override
  String get rigsRunningTitle => '지금 실행 중';

  @override
  String get rigsNoneRunning => '실행 중인 머신이 없습니다.';

  @override
  String get rigsCustomImagesTitle => '커스텀 이미지 (이 워크스페이스)';

  @override
  String get rigsCustomImagesHint =>
      '터미널(VM) 또는 브라우저(VM)에 자체 이미지를 지정하세요 — 필요한 도구로 기본 이미지를 확장하거나 레지스트리의 호환 이미지를 사용할 수 있습니다. 새 머신은 이 이미지를 사용하고 실행 중인 머신은 기존 이미지를 유지합니다. 이미지가 갖춰야 할 사항은 리그 가이드를 참고하세요.';

  @override
  String get rigsCustomTerminalImageLabel => '터미널 (VM) 이미지';

  @override
  String get rigsCustomBrowserImageLabel => '브라우저 (VM) 이미지';

  @override
  String get rigsCustomImagePlaceholder =>
      '예: ghcr.io/acme/dev-shell:1.2 — 비워 두면 기본값 사용';

  @override
  String get rigsCustomImageInvalid =>
      'repo/name:tag 형식의 레지스트리 참조를 입력하세요. 로컬 경로와 아카이브는 사용할 수 없습니다.';

  @override
  String get rigsCustomImageSaved =>
      '저장되었습니다. 새 머신은 이 이미지로 부팅되고 실행 중인 머신은 기존 이미지를 유지합니다.';

  @override
  String get rigsEgressTitle => '브라우저 이그레스 (이 워크스페이스)';

  @override
  String get rigsEgressHint =>
      '격리된 브라우저가 접근할 수 있는 추가 호스트 — 한 줄에 하나씩: 정확한 호스트(api.example.com) 또는 하위 도메인 와일드카드(*.example.com). 어떤 경우든 제품 사이트는 허용됩니다. 새 머신에는 이 목록이 적용되고 실행 중인 머신은 부팅 시의 목록을 유지합니다.';

  @override
  String rigsEgressInvalid(String host) {
    return '\"$host\"은(는) 유효한 호스트 항목이 아닙니다.';
  }

  @override
  String get rigsEgressSaved =>
      '저장되었습니다. 새 브라우저 머신은 이 호스트를 허용하고 실행 중인 머신은 기존 설정을 유지합니다.';

  @override
  String get rigImageInstalled => '설치됨';

  @override
  String get rigImageNotDownloaded => '다운로드 안 됨';

  @override
  String get rigImageNotPublished => '게시되지 않음';

  @override
  String get rigImageNotPublishedHint =>
      '아직 이에 대한 이미지가 게시되지 않아 다운로드할 것이 없습니다. 호환되는 디스크 이미지를 가져와 활성화하세요.';

  @override
  String get rigImageDownload => '다운로드';

  @override
  String get rigImageDownloading => '다운로드 중…';

  @override
  String get rigImageImport => '가져오기';

  @override
  String get rigImageImportMessage =>
      '서버 파일 시스템에 있는 qcow2 디스크 이미지의 경로입니다. 이미지 저장소로 복사되므로 이후에 파일을 옮겨도 됩니다.';

  @override
  String get rigConnectingStream => '리그에 연결하는 중';

  @override
  String get rigStreamNotAllowed => '이 리그에 접근할 권한이 없습니다.';

  @override
  String get rigStreamNotRunning => '이 리그는 더 이상 실행되지 않습니다.';

  @override
  String get rigStreamNeedsFfmpeg =>
      '라이브 뷰에는 이 호스트에 ffmpeg가 필요합니다. ffmpeg를 설치하고 탭을 다시 여세요.';

  @override
  String get rigStreamNeedsScreenCapture =>
      '실시간 보기에는 화면 기록 권한이 필요합니다. 시스템 설정에서 Control Center에 권한을 부여한 뒤 탭을 다시 여세요.';

  @override
  String get rigStreamEnded => '라이브 뷰가 종료되었습니다.';

  @override
  String get rigStreamFailed => '라이브 뷰를 열 수 없습니다.';

  @override
  String get rigStreamDisconnected => '서버에 연결되어 있지 않습니다.';

  @override
  String rigDropSendingOne(String name) {
    return '\"$name\"을(를) 머신에 복사하는 중…';
  }

  @override
  String rigDropSendingMany(int count) {
    return '파일 $count개를 머신에 복사하는 중…';
  }

  @override
  String get rigTerminalDropSending => '머신에 복사하는 중…';

  @override
  String get rigTerminalPasteImage => '붙여넣은 이미지가 머신에 저장되었습니다';

  @override
  String get rigPortsTitle => '전달된 포트';

  @override
  String get rigPortsTooltip => '이 머신 내부에서 열린 포트';

  @override
  String get rigPortsEmpty =>
      '아직 수신 중인 것이 없습니다. 터미널에서 서버를 시작해 보세요 — 3000번 포트의 개발 서버가 여기에 나타납니다.';

  @override
  String get rigPortsAdd => '포트 추가';

  @override
  String get rigPortsAddHint => '전달할 게스트 포트 (예: 3000)';

  @override
  String get rigPortsAutoForward => '포트 자동 전달';

  @override
  String get rigPortsCopyUrl => '로컬 URL 복사';

  @override
  String rigPortsCopiedUrl(String url) {
    return '$url 복사됨';
  }

  @override
  String get rigPortsStopForward => '전달 중지';

  @override
  String get rigPortsExposeLan => '로컬 네트워크에서 공유';

  @override
  String get rigPortsLanPrivate => '로컬 전용';

  @override
  String get rigPortsLanShared => '네트워크에서';

  @override
  String get rigPortsSetDomain => '브라우저 도메인 설정 (.test)';

  @override
  String get rigPortsDomainHint =>
      '브라우저(VM)용 도메인, 예: myapp.test — 거기서는 접근 가능하고 호스트에서는 불가';

  @override
  String get rigPortsProcessUnknown => '알 수 없는 프로세스';

  @override
  String get rigPortsInactive => '수신 중 아님';

  @override
  String get rigPortsTooltipHost => '이 터미널에서 열린 포트';

  @override
  String get rigPortsEmptyHost =>
      '이 터미널에서 아직 수신 중인 것이 없습니다. 서버를 시작하면 여기에 나타납니다.';

  @override
  String get rigPortsAddHintHost => '매핑할 포트(예: 5173)';

  @override
  String get rigPortsLocalPortHint => '로컬 포트(선택)';

  @override
  String rigPortsDestDesktop(int port) {
    return 'localhost:$port';
  }

  @override
  String rigPortsDestBrowser(int port) {
    return 'localhost:$port (브라우저 VM)';
  }

  @override
  String get rigPortsDestBrowserUnreachable => '브라우저(VM) 연결 안 됨';

  @override
  String rigPortsDestAndroid(int port) {
    return 'localhost:$port (Android)';
  }

  @override
  String get rigPortsDestAndroidUnreachable => 'Android 연결 안 됨';

  @override
  String rigImagesMissing(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '베이스 이미지 $count개 다운로드 필요',
      one: '베이스 이미지 1개 다운로드 필요',
    );
    return '$_temp0';
  }

  @override
  String get guardrailDecisionAllow => '허용';

  @override
  String get guardrailDecisionPrompt => '먼저 묻기';

  @override
  String get guardrailDecisionDeny => '거부';

  @override
  String get guardrailSourceThisScope => '이 범위';

  @override
  String get guardrailSourceDefault => '내장 기본값';

  @override
  String get guardrailSourcePreset => '모드 프리셋';

  @override
  String get guardrailSourceInherited => '상속됨';

  @override
  String get guardrailClearToInherited => '상속값으로 초기화';

  @override
  String get guardrailWhatIf => '어떻게 될까요?';

  @override
  String get guardrailWhatIfDescription =>
      '에이전트에 적용되는 것과 동일한 로직으로 현재 규칙이 작업을 어떻게 판정하는지 확인하세요.';

  @override
  String get guardrailProbeActionLabel => '작업';

  @override
  String get guardrailProbeCommandLabel => '명령 (선택)';

  @override
  String get guardrailProbeCommandHint => '예: git push origin main';

  @override
  String get guardrailProbeSpaceLabel => '스페이스 (선택)';

  @override
  String get guardrailProbeNone => '없음';

  @override
  String get guardrailProbeModeLabel => '모드';

  @override
  String get guardrailProbeResult => '결과';

  @override
  String get guardrailProbeSource => '출처:';

  @override
  String get guardrailAdapterHarness => '기본 제공 하네스';

  @override
  String get guardrailAdapterClaudeCli => 'Claude CLI';

  @override
  String get obsStatCost => '비용';

  @override
  String obsStatDelegatedCost(String amount) {
    return '+$amount 위임됨';
  }

  @override
  String get obsStatDuration => '소요 시간';

  @override
  String get obsStatTokens => '토큰';

  @override
  String get obsStatTools => '도구';

  @override
  String get openAgentActivity => '활동 열기';

  @override
  String get navCalendar => '캘린더';

  @override
  String get serverConnection => '서버 연결';

  @override
  String get serverModeLocal => '이 앱에서 실행';

  @override
  String get serverModeLocalDescription =>
      'Control Center가 이 머신에서 자체 서버를 실행하며 데이터를 로컬에서 소유합니다.';

  @override
  String get serverRemoteUrl => '서버 URL';

  @override
  String get serverRemoteDeviceId => '기기 ID';

  @override
  String get serverRemotePairingKey => '페어링 키';

  @override
  String get serverRemotePairingKeyHint => '원격 서버의 페어링 키를 붙여넣으세요';

  @override
  String get serverSetupInviteCode => '초대 코드';

  @override
  String get serverSetupInviteCodeHint => '일회용 초대 코드를 붙여넣으세요 (비워 두면 페어링 키 사용)';

  @override
  String get serverDiscoveryTooltip => '네트워크에서 서버 찾기';

  @override
  String get serverDiscoveryTitle => '네트워크의 서버';

  @override
  String get serverDiscoverySearching => '서버 검색 중…';

  @override
  String get serverDiscoveryEmpty =>
      '서버를 찾을 수 없습니다. 서버가 실행 중이고 이 기기가 접근할 수 있는지 확인한 다음 다시 검색하세요.';

  @override
  String get serverDiscoveryRefresh => '다시 검색';

  @override
  String get serverListActive => '활성';

  @override
  String get serverListSwitch => '전환';

  @override
  String get serverListAddTitle => '서버 추가';

  @override
  String get serverListRemoveActiveHint => '이 서버를 제거하기 전에 다른 서버로 전환하세요.';

  @override
  String get serverSwitchFailedTitle => '서버를 전환할 수 없습니다';

  @override
  String get serverListInsecureBadge => '안전하지 않음';

  @override
  String get connectionPathLocal => '로컬';

  @override
  String get connectionPathLan => 'LAN';

  @override
  String get connectionPathTailnet => 'Tailnet';

  @override
  String get shutdownTitle => '종료 중';

  @override
  String get shutdownSubtitle => '로컬 서버를 닫는 중';

  @override
  String get shutdownServiceApprovals => '승인';

  @override
  String get shutdownServiceBackgroundJobs => '백그라운드 작업';

  @override
  String get shutdownServiceScheduler => '작업 스케줄러';

  @override
  String get shutdownServiceCalendar => '캘린더 동기화';

  @override
  String get shutdownServiceWeather => '날씨';

  @override
  String get shutdownServiceSoundscape => '사운드스케이프';

  @override
  String get shutdownServiceMeetings => '회의';

  @override
  String get shutdownServiceVoiceModels => '음성 모델';

  @override
  String get shutdownServiceNetworking => '네트워킹';

  @override
  String get shutdownServicePresence => '프레즌스';

  @override
  String get shutdownServiceDataSync => '데이터 동기화';

  @override
  String get shutdownServiceDeviceRelay => '기기 릴레이';

  @override
  String get shutdownServiceMcpConnections => 'MCP 연결';

  @override
  String get shutdownServiceCodeEditors => '코드 에디터';

  @override
  String get serverSharingTitle => '이 서버 공유';

  @override
  String get serverSharingDescription =>
      '이 서버를 다른 기기에서 접근할 수 있게 만듭니다. 아래에서 터널을 켜지 않는 한 아무것도 공개되지 않습니다. 페어링 초대에는 서버의 현재 주소가 자동으로 포함됩니다 — 워크스페이스 설정에서 만드세요.';

  @override
  String get serverSharingUnavailable => '이 서버에서는 공유 컨트롤을 사용할 수 없습니다.';

  @override
  String get serverSharingMdnsLabel => 'LAN 검색';

  @override
  String get serverSharingMdnsOn => '로컬 네트워크에 이 서버를 알리는 중 (mDNS)';

  @override
  String get serverSharingMdnsOff => '로컬 네트워크에 알리지 않는 중 (mDNS)';

  @override
  String get serverSharingTunnelLabel => '터널';

  @override
  String get serverSharingTunnelHelper =>
      '터널을 켜면 인터넷에서 이 서버에 접근할 수 있습니다. 공개는 선택 사항이며 기본적으로 꺼져 있습니다.';

  @override
  String get serverSharingProviderOff => '꺼짐';

  @override
  String get serverSharingProviderCloudflared => 'Cloudflared';

  @override
  String get serverSharingProviderNgrok => 'ngrok';

  @override
  String get serverSharingProviderTailscale => 'Tailscale';

  @override
  String get serverSharingPublicUrlLabel => '공개 URL';

  @override
  String get serverSharingTunnelStarting => '터널 시작하는 중…';

  @override
  String serverSharingTunnelError(String error) {
    return '터널 오류: $error';
  }

  @override
  String get serverSharingTunnelUpNoUrl =>
      '터널이 작동 중입니다. 구성한 DNS 호스트 이름으로 접근하세요.';

  @override
  String get serverSharingRelayLabel => '릴레이';

  @override
  String serverSharingRelayUsage(String amount) {
    return '이번 달 릴레이 사용량: $amount';
  }

  @override
  String serverSharingRelaySessions(int count) {
    return '활성 릴레이 세션: $count';
  }

  @override
  String get serverSharingUpdateFailedTitle => '공유 설정을 업데이트할 수 없습니다';

  @override
  String get pairNewClient => '새 클라이언트 페어링';

  @override
  String get pairClientNameHint => '이 클라이언트의 이름 (예: 회사 노트북)';

  @override
  String get pairClientTypeWeb => '웹 브라우저';

  @override
  String get pairClientTypeDesktop => '데스크톱 앱';

  @override
  String get pairClientTypePhone => '휴대폰';

  @override
  String get pairAction => '페어링';

  @override
  String get revoke => '해지';

  @override
  String get pairCredentialsIntro => '새 클라이언트를 이 정보로 연결하거나, 클라이언트에서 링크를 여세요.';

  @override
  String get pairLinkLabel => '링크';

  @override
  String get pairScanQr => '휴대폰 카메라로 이 QR 코드를 스캔해 페어링하세요.';

  @override
  String get pairServerUnreachableTitle => '접근 불가';

  @override
  String get pairServerUnreachable =>
      '다른 기기가 이 서버에 직접 접근할 수 없어 새 클라이언트를 연결할 수 없습니다. 클라이언트를 더 페어링하려면 서버의 공개 URL을 설정하세요.';

  @override
  String get serverSetupRunLocal => '이 앱에서 실행';

  @override
  String get serverSetupConnect => '연결';

  @override
  String get serverSetupInvalidUrl => '유효한 ws:// 또는 wss:// 서버 URL을 입력하세요.';

  @override
  String get serverSetupCouldNotConnect => '연결할 수 없습니다';

  @override
  String get serverSetupErrorUnreachable =>
      '서버에 연결할 수 없습니다. 서버가 실행 중이고 이 기기가 접근 가능한지 확인하세요 (같은 네트워크 또는 릴레이).';

  @override
  String get serverSetupErrorIdentityMismatch =>
      '서버의 신원이 이 기기에 저장된 것과 일치하지 않습니다. 서버를 재설치했거나 초기화한 경우 저장된 서버를 제거하고 다시 페어링하세요.';

  @override
  String get serverSetupErrorAuthRejected =>
      '서버가 이 기기를 거부했습니다. 페어링 키와 기기 ID가 서버가 발급한 것과 일치하는지 확인하세요.';

  @override
  String get serverSetupErrorInviteRejected =>
      '초대 코드가 유효하지 않거나 만료되었습니다. 새 코드를 요청하세요.';

  @override
  String get serverSetupErrorGeneric =>
      '연결 중 문제가 발생했습니다. 자세한 내용은 아래 기술 세부 정보를 펼쳐 확인하세요.';

  @override
  String get serverSetupErrorDetails => '기술 세부 정보';

  @override
  String get serverActivityTitle => '서버 활동';

  @override
  String get serverActivityStarting => '로컬 서버 시작하는 중…';

  @override
  String get serverActivityConnecting => '서버에 연결하는 중…';

  @override
  String get serverActivityStartFailed => '서버를 시작할 수 없습니다';

  @override
  String get serverActivityDownloadFailed => '다운로드 실패';

  @override
  String get serverActivityStatusUnavailable => '모델 상태를 읽을 수 없습니다';

  @override
  String get serverActivityPreparingModel => '모델 준비하는 중…';

  @override
  String get serverActivityPortInUse =>
      '서버 포트가 이미 사용 중입니다. 다른 프로세스를 중지하거나 서버에서 다른 포트를 선택하세요.';

  @override
  String get serverActivityStartFailedHint =>
      '기술 세부 정보를 확인한 다음 서버 설정에서 다시 시도하세요.';

  @override
  String calendarMoreEvents(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count개 더',
      one: '1개 더',
    );
    return '$_temp0';
  }

  @override
  String calendarAllDayEventCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '일정 $count개',
      one: '일정 1개',
    );
    return '$_temp0';
  }

  @override
  String get calendarCollapseAllDay => '종일 일정 접기';

  @override
  String get calendarExpandAllDay => '종일 일정 펼치기';

  @override
  String get calendarViewMonth => '월';

  @override
  String get calendarViewWeek => '주';

  @override
  String get calendarViewAgenda => '아젠다';

  @override
  String get calendarConnectGoogle => 'Google Calendar 연결';

  @override
  String get calendarConnectDescription =>
      'Google Calendar를 동기화해 여기서 일정을 보고 회의 시작 전 알림을 받으세요.';

  @override
  String get calendarDisconnect => '연결 해제';

  @override
  String get calendarReconnect => '다시 연결';

  @override
  String get calendarEmptyNoEvents => '이 범위에 일정이 없습니다';

  @override
  String get calendarJoinMeet => '회의 참가';

  @override
  String get calendarJoinAndRecord => '참가하고 녹음';

  @override
  String get calendarRecordFailed => '녹음을 시작할 수 없습니다';

  @override
  String get calendarFromCalendar => '캘린더에서';

  @override
  String get calendarLinkedMeeting => '연결된 회의';

  @override
  String get calendarToday => '오늘';

  @override
  String get calendarAllDay => '종일';

  @override
  String calendarWeekNumber(int number) {
    return '$number주차';
  }

  @override
  String get calendarPreviousPeriod => '이전';

  @override
  String get calendarNextPeriod => '다음';

  @override
  String calendarLastSynced(String time) {
    return '$time에 동기화됨';
  }

  @override
  String get calendarNeverSynced => '아직 동기화되지 않음';

  @override
  String get calendarSyncing => '동기화 중…';

  @override
  String get calendarViewDay => '일';

  @override
  String get calendarShow => '표시';

  @override
  String get calendarHide => '숨기기';

  @override
  String get calendarRsvpGoing => '참석하시나요?';

  @override
  String get calendarRsvpYes => '예';

  @override
  String get calendarRsvpNo => '아니요';

  @override
  String get calendarRsvpMaybe => '미정';

  @override
  String get calendarRsvpFailed => '응답을 업데이트할 수 없습니다';

  @override
  String get calendarNewEvent => '새 일정';

  @override
  String get calendarComposerTitleHint => '제목 추가';

  @override
  String get calendarComposerStarts => '시작';

  @override
  String get calendarComposerEnds => '종료';

  @override
  String get calendarComposerDate => '날짜';

  @override
  String get calendarComposerEndDate => '마지막 날';

  @override
  String get calendarComposerGuestsHint => '이메일로 게스트 추가';

  @override
  String get calendarComposerMeet => 'Google Meet 링크 추가';

  @override
  String get calendarComposerLocationHint => '위치 추가';

  @override
  String get calendarComposerDescriptionHint => '설명 추가';

  @override
  String get calendarComposerCalendar => '캘린더';

  @override
  String get calendarComposerTitleRequired => '일정을 저장하려면 제목을 추가하세요';

  @override
  String get calendarComposerInvalidGuests => '게스트 이메일 중 하나가 올바르지 않습니다';

  @override
  String get calendarComposerEndBeforeStart => '일정은 시작 시간 이후에 끝나야 합니다';

  @override
  String get calendarComposerSaveFailed => '일정을 만들 수 없습니다. 다시 시도하세요.';

  @override
  String get calendarComposerGuestsNotified => '게스트에게는 Google에서 초대 이메일이 전송됩니다.';

  @override
  String get calendarDeleteEvent => '일정 삭제';

  @override
  String calendarDeleteConfirmTitle(String title) {
    return '“$title”을(를) 삭제할까요?';
  }

  @override
  String get calendarDeleteConfirmBody => 'Google Calendar에서 삭제됩니다.';

  @override
  String get calendarDeleteConfirmGuests =>
      'Google Calendar에서 삭제되며, 모든 게스트에게 일정이 취소되었다고 알립니다.';

  @override
  String get calendarDeleteConfirmInvite =>
      '내 캘린더에서만 삭제됩니다. 주최자와 다른 게스트에게는 일정이 그대로 남습니다.';

  @override
  String get calendarDeleteConfirmRecurring => '이 일정만 삭제되며, 나머지 반복 일정은 유지됩니다.';

  @override
  String get calendarDeleteFailed => '일정을 삭제할 수 없습니다. 다시 시도하세요.';

  @override
  String get calendarMoveFailed => '일정을 이동할 수 없습니다. 원래 자리로 돌아갔습니다.';

  @override
  String get activityCreatedCalendarEvent => '캘린더 일정을 만들었습니다';

  @override
  String get activityMovedCalendarEvent => '캘린더 일정을 이동했습니다';

  @override
  String get activityDeletedCalendarEvent => '캘린더 일정을 삭제했습니다';

  @override
  String get calendarAddAccount => '캘린더 계정 추가';

  @override
  String get calendarSettingsTitle => 'Google Calendar';

  @override
  String get calendarSettingsDescription =>
      'Google 계정을 연결해 이 작업 공간으로 일정을 동기화합니다. 이 캘린더는 여기에서 당신 것입니다.';

  @override
  String get calendarSyncNow => '지금 동기화';

  @override
  String get calendarNoWorkspace => '캘린더를 보려면 워크스페이스를 선택하세요';

  @override
  String get notificationMeetingStartsSoon => '회의가 곧 시작됩니다';

  @override
  String get notifyMeetingStartsSoon => '캘린더 회의가 곧 시작될 때';

  @override
  String get notificationCalendarAuthExpiredTitle => '캘린더 연결 해제됨';

  @override
  String notificationCalendarAuthExpiredBody(String email) {
    return '동기화를 재개하려면 $email 계정을 다시 연결하세요';
  }

  @override
  String get notificationCalendarAuthExpiredBodyNoEmail =>
      '동기화를 재개하려면 캘린더를 다시 연결하세요';

  @override
  String get notifyCalendarAuthExpired => '캘린더 계정을 다시 연결해야 할 때';

  @override
  String get notificationRigStatusChanged => '인클로저 업데이트';

  @override
  String get notifyRigStatusChanged => '인클로저가 점유되거나 회수되거나 실패할 때';

  @override
  String get notificationRigTakenOver => '인클로저 점유됨';

  @override
  String get notificationRigTakenOverBody =>
      '사람이 머신을 조작하고 있습니다. 에이전트는 지켜보기만 할 수 있고 조작할 수 없습니다.';

  @override
  String get notificationRigReleased => '인클로저 제어 해제됨';

  @override
  String get notificationRigReleasedBody => '에이전트가 머신을 다시 받았습니다.';

  @override
  String get notificationRigReclaimed => '인클로저 회수됨';

  @override
  String get notificationRigReclaimedBodyIdle =>
      '유휴 상태로 있어 메모리를 확보하려고 머신이 종료되었습니다.';

  @override
  String get notificationRigReclaimedBodyTtl => '시간 제한에 도달해 종료되었습니다.';

  @override
  String get notificationRigFailed => '인클로저 실패';

  @override
  String get notificationRigFailedBody => '하이퍼바이저가 중단되었습니다. 계속하려면 머신을 다시 여세요.';

  @override
  String get calendarAlertLeadTime => '사전 알림 시간';

  @override
  String get calendarAlertLeadTimeSubtitle => '회의 시작 얼마 전에 알릴지';

  @override
  String calendarConnectedAs(String email) {
    return '$email(으)로 연결됨';
  }

  @override
  String calendarAttendeesCount(int count) {
    return '참석자 $count명';
  }

  @override
  String get calendarEventLabel => '일정';

  @override
  String get calendarRecurring => '반복 일정';

  @override
  String get calendarGoogleMeet => 'Google Meet';

  @override
  String get calendarOrganizer => '주최자';

  @override
  String get calendarYou => '나';

  @override
  String get calendarShowFewer => '간략히 보기';

  @override
  String get calendarRsvpAwaiting => '대기 중';

  @override
  String calendarParticipantsCount(int count) {
    return '참가자 $count명';
  }

  @override
  String calendarSeeAllParticipants(int count) {
    return '참가자 $count명 모두 보기';
  }

  @override
  String calendarRsvpCountYes(int count) {
    return '$count명 참석';
  }

  @override
  String calendarRsvpCountNo(int count) {
    return '$count명 불참';
  }

  @override
  String calendarRsvpCountMaybe(int count) {
    return '$count명 미정';
  }

  @override
  String calendarRsvpCountAwaiting(int count) {
    return '$count명 대기 중';
  }

  @override
  String calendarLeadMinutesOption(int count) {
    return '$count분';
  }

  @override
  String get openInEditorPrompt => '어떤 에디터에서 열까요?';

  @override
  String openInIde(String editor) {
    return '$editor에서 열기';
  }

  @override
  String failedToOpenInIde(String editor, String error) {
    return '$editor을(를) 열 수 없습니다: $error';
  }

  @override
  String get profileSearchHint => '풀 리퀘스트 검색…';

  @override
  String get stopAgentRun => '실행 중지';

  @override
  String get stopAgentRunConfirm => '이 실행을 중지할까요? 진행 중인 작업은 사라집니다.';

  @override
  String get inProgress => '진행 중';

  @override
  String get drafts => '초안';

  @override
  String get sortOldest => '오래된순';

  @override
  String get sortLargest => '큰순';

  @override
  String get prFilterTooltip => '필터';

  @override
  String prFilterActiveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '활성 필터 $count개',
      one: '활성 필터 1개',
    );
    return '$_temp0';
  }

  @override
  String get prFilterAddFilter => '필터 추가…';

  @override
  String get prFilterFieldHint => '필터…';

  @override
  String get prFilterCategoryStatus => '상태';

  @override
  String get prFilterCategoryAuthor => '작성자';

  @override
  String get prFilterCategoryReviewer => '리뷰어';

  @override
  String get prFilterCategoryContent => '내용';

  @override
  String get prFilterCategoryRepoOwner => '리포지토리 소유자';

  @override
  String get prFilterCategoryRepoName => '리포지토리 이름';

  @override
  String get prFilterCategoryOpenedDate => '열린 날짜';

  @override
  String get prFilterCategoryUpdatedDate => '업데이트 날짜';

  @override
  String get prFilterQuickToReview => '빠르게 리뷰 가능';

  @override
  String get prFilterClearAll => '필터 지우기';

  @override
  String prFilterMatchCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '풀 리퀘스트 $count개',
      one: '풀 리퀘스트 1개',
    );
    return '$_temp0';
  }

  @override
  String prFilterHiddenOptions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '풀 리퀘스트와 일치하지 않는 옵션 $count개',
      one: '풀 리퀘스트와 일치하지 않는 옵션 1개',
    );
    return '$_temp0';
  }

  @override
  String get prFilterContentHint => '제목 또는 본문에 포함…';

  @override
  String get prFilterNoOptions => '일치하는 옵션 없음';

  @override
  String get prFilterChipIs => '일치';

  @override
  String get prFilterChipIsAnyOf => '다음 중 하나';

  @override
  String get prFilterChipContains => '포함';

  @override
  String get prFilterChipSince => '이후';

  @override
  String get prFilterAddFilterButton => '필터 추가';

  @override
  String prFilterClearCategory(String category) {
    return '$category 필터 지우기';
  }

  @override
  String get prFilterCurrentUser => '현재 사용자';

  @override
  String get prStatusDraft => '초안';

  @override
  String get prStatusOpen => '열림';

  @override
  String get prStatusInReview => '리뷰 중';

  @override
  String get prStatusChangesRequested => '변경 요청됨';

  @override
  String get prStatusApproved => '승인됨';

  @override
  String get prStatusMerged => '병합됨';

  @override
  String get prStatusClosed => '닫힘';

  @override
  String get prDateWindowDay => '1일 전';

  @override
  String get prDateWindowThreeDays => '3일 전';

  @override
  String get prDateWindowWeek => '1주 전';

  @override
  String get prDateWindowMonth => '1개월 전';

  @override
  String get prDateWindowThreeMonths => '3개월 전';

  @override
  String get prDateWindowSixMonths => '6개월 전';

  @override
  String get prDateWindowYear => '1년 전';

  @override
  String get prDisplayOptions => '표시 옵션';

  @override
  String get prDisplayGrouping => '그룹화';

  @override
  String get prDisplayOrdering => '정렬';

  @override
  String get prDisplayShowDrafts => '초안 표시';

  @override
  String get prDisplayMergedWindow => '병합 기간';

  @override
  String get prDisplayMergedWindowDay => '지난 1일';

  @override
  String get prDisplayMergedWindowWeek => '지난 1주';

  @override
  String get prDisplayMergedWindowMonth => '지난 1개월';

  @override
  String get prDisplayProperties => '표시 속성';

  @override
  String get prGroupingRepository => '리포지토리';

  @override
  String get prGroupingAuthor => '작성자';

  @override
  String get prGroupingStatus => '상태';

  @override
  String get prGroupingNone => '그룹화 없음';

  @override
  String get prPropertyRepository => '리포지토리';

  @override
  String get prPropertyId => 'ID';

  @override
  String get prPropertyBranch => '브랜치';

  @override
  String get prPropertyUpdated => '업데이트';

  @override
  String get prPropertyAuthor => '작성자';

  @override
  String get prPropertyChecks => '검사';

  @override
  String get prPropertyDiff => 'Diff';

  @override
  String get prPropertyComments => '댓글';

  @override
  String get keybindingOpenFilterMenu => '필터 메뉴 열기';

  @override
  String countSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count개 선택됨',
      one: '1개 선택됨',
    );
    return '$_temp0';
  }

  @override
  String get summary => '요약';

  @override
  String get kbMove => '이동';

  @override
  String get kbSearch => '검색';

  @override
  String get kbViewed => '확인';

  @override
  String get kbCollapse => '접기';

  @override
  String get appearance => '화면';

  @override
  String get appearanceSettingsDescription => '테마, 언어, 타이포그래피.';

  @override
  String get notificationsSettingsDescription =>
      '어떤 에이전트 및 워크스페이스 이벤트의 알림을 받을지 선택하세요.';

  @override
  String get advanced => '고급';

  @override
  String get accounts => '계정';

  @override
  String get mcpServers => 'MCP 서버';

  @override
  String get remoteControlAndDevices => '원격 제어 및 기기';

  @override
  String get remoteControlAndDevicesSettingsDescription =>
      '휴대폰을 페어링하고 원격 제어 서버를 구성합니다.';

  @override
  String get voiceAndMeetingsSettingsDescription =>
      '이 서버가 호스팅하는 음성 및 화자 분리 모델입니다.';

  @override
  String get needsSetupLabel => '설정 필요';

  @override
  String get collapseSidebar => '사이드바 접기';

  @override
  String get expandSidebar => '사이드바 펼치기';

  @override
  String get filterSpacesHint => '스페이스 필터';

  @override
  String noSpacesMatch(String query) {
    return '\"$query\"와 일치하는 스페이스가 없습니다';
  }

  @override
  String get privacy => '개인정보';

  @override
  String get sendDiffContentTitle => 'AI 어댑터에 diff 내용 전송';

  @override
  String get diffSharingOnSubtitle =>
      '더 깊은 리뷰를 위해 원시 diff 줄이 에이전트 프롬프트에 포함됩니다.';

  @override
  String get diffSharingOffSubtitle =>
      '에이전트는 구조화된 메타데이터(파일 경로, 줄 번호, PR 설명)만 사용합니다. 원시 코드는 앱을 벗어나지 않습니다.';

  @override
  String get errorReportingTitle => '크래시 리포트 공유';

  @override
  String get errorReportingOnSubtitle => '버그 수정을 돕기 위해 크래시, 오류, 성능 진단이 전송됩니다.';

  @override
  String get errorReportingOffSubtitle =>
      '진단이 꺼져 있습니다. 크래시나 오류 리포트가 전송되지 않습니다.';

  @override
  String get onboardingDiagnosticsTitle => 'Control Center 개선 돕기';

  @override
  String get onboardingDiagnosticsSubtitle =>
      '더 빠른 문제 해결을 위해 크래시, 오류, 성능 진단을 보내주세요. 설정 → 개인정보에서 언제든 변경할 수 있습니다.';

  @override
  String get usageAnalyticsTitle => '사용 분석 공유';

  @override
  String get usageAnalyticsOnSubtitle =>
      '이 서버의 모든 클라이언트가 가명 처리된 사용 이벤트(화면, 동작, 횟수)를 보냅니다. 이름, 메시지 내용, 파일 경로, 이메일 주소는 절대 보내지 않습니다.';

  @override
  String get usageAnalyticsOffSubtitle =>
      '사용 분석이 꺼져 있습니다. 이 서버의 어떤 클라이언트도 사용 이벤트를 보내지 않습니다.';

  @override
  String get usageAnalyticsManagedOnSubtitle =>
      '이 서버의 클라이언트가 가명 처리된 사용 이벤트를 보냅니다. 서버 운영자만 변경할 수 있습니다.';

  @override
  String get usageAnalyticsManagedOffSubtitle =>
      '이 서버에서는 사용 분석이 꺼져 있습니다. 서버 운영자만 변경할 수 있습니다.';

  @override
  String get onboardingUsageAnalyticsSubtitle =>
      '어떤 기능이 도움이 되는지 알 수 있도록 이 서버의 모든 클라이언트에서 가명 처리된 사용 이벤트를 보내주세요. 이름, 메시지 내용, 파일 경로, 이메일 주소는 절대 보내지 않습니다. 설정 → 개인정보에서 언제든 변경할 수 있습니다.';

  @override
  String get blocked => '차단됨';

  @override
  String get idle => '유휴';

  @override
  String get noRunsYet => '아직 실행 없음';

  @override
  String get copyPath => '경로 복사';

  @override
  String get copyRelativePath => '상대 경로 복사';

  @override
  String get nameRequired => '이름은 필수입니다';

  @override
  String get import => '가져오기';

  @override
  String watchVideoOn(String provider) {
    return '$provider에서 영상 보기';
  }

  @override
  String get branchTemplate => '브랜치 이름 템플릿';

  @override
  String get branchTemplateDescription =>
      '티켓이 격리된 워크트리에서 시작될 때 만들어지는 브랜치의 패턴입니다.';

  @override
  String branchTemplatePreview(String example) {
    return '예: $example';
  }

  @override
  String get deletePipelineRun => '파이프라인 실행 삭제';

  @override
  String deletePipelineRunConfirm(String pipeline) {
    return '\"$pipeline\"의 이 실행을 삭제할까요? 되돌릴 수 없습니다.';
  }

  @override
  String errorDeletingPipelineRun(String error) {
    return '파이프라인 실행 삭제 오류: $error';
  }

  @override
  String get deleteTicket => '티켓 삭제';

  @override
  String get ticketStartNeedsSpace => '작업할 스페이스 없음';

  @override
  String get ticketStartWithAi => 'AI로 시작';

  @override
  String get ticketOpenConversation => '대화 열기';

  @override
  String get ticketStartNoModelTitle => '기본 모델 없음';

  @override
  String get ticketStartNoModelBody =>
      '티켓을 AI로 시작하면 워크스페이스의 기본 모델을 쓰는데, 기본 모델이 설정되어 있지 않습니다. 설정에서 모델을 고른 뒤 다시 시작하세요.';

  @override
  String get ticketStartOpenModels => '모델 설정 열기';

  @override
  String deleteTicketConfirm(String title) {
    return '\"$title\"을(를) 삭제할까요? 되돌릴 수 없습니다.';
  }

  @override
  String errorDeletingTicket(String error) {
    return '티켓 삭제 오류: $error';
  }

  @override
  String deleteWorkspaceConfirm(String name) {
    return '\"$name\"을(를) 삭제할까요? 디스크의 연결된 리포지토리는 변경되지 않습니다.';
  }

  @override
  String errorDeletingWorkspace(String error) {
    return '워크스페이스 삭제 오류: $error';
  }

  @override
  String get indexCode => '코드 인덱싱';

  @override
  String get indexNoGrammars => '코드 문법이 설치되지 않았습니다';

  @override
  String get indexFailed => '인덱싱 실패';

  @override
  String indexedSymbolsCount(int count) {
    return '기호 $count개 인덱싱됨';
  }

  @override
  String get nodeConfigReducer => '리듀서';

  @override
  String get nodeConfigReducerHelp => '이 출력 키에 이미 값이 있을 때 병합하는 방법';

  @override
  String get nodeConfigTimeoutMs => '시간 제한 (ms)';

  @override
  String get nodeConfigRetryAttempts => '재시도 횟수';

  @override
  String get nodeConfigContinueOnFail => '이 단계가 실패해도 계속';

  @override
  String get nodeConfigOutputSchema => '출력 스키마 (JSON)';

  @override
  String get nodeConfigOutputSchemaHelp => '단계 출력이 충족해야 하는 JSON 스키마';

  @override
  String get nodeConfigBackupRetentionDays => '다음 일수보다 오래된 백업 삭제';

  @override
  String get nodeConfigBackupRetentionDaysHelp =>
      '이 워크스페이스의 백업만 삭제됩니다. 양의 일수를 입력하세요.';

  @override
  String get diffLineDisplay => 'diff의 긴 줄 처리';

  @override
  String get diffLineDisplayDescription => '긴 줄을 줄바꿈하거나 가로로 스크롤';

  @override
  String get diffLineWrap => '줄바꿈';

  @override
  String get diffLineScroll => '가로 스크롤';

  @override
  String get actions => '작업';

  @override
  String get activate => '활성화';

  @override
  String get activity => '활동';

  @override
  String get activitySearchHint => '활동 검색';

  @override
  String get activityNoMatches => '필터와 일치하는 활동이 없습니다';

  @override
  String activityPageRange(int start, int end, int total) {
    return '$total개 중 $start–$end';
  }

  @override
  String get activityPreviousPage => '이전 페이지';

  @override
  String get activityNextPage => '다음 페이지';

  @override
  String get activityNetworkLocal => '로컬호스트';

  @override
  String activityFilterIp(String ip) {
    return 'IP $ip';
  }

  @override
  String activityFilterCountry(String country) {
    return '국가 $country';
  }

  @override
  String get activitySavedWorkspaceLogo => '워크스페이스 로고 저장됨';

  @override
  String activityVerbCreated(String target) {
    return '$target 생성됨';
  }

  @override
  String activityVerbUpdated(String target) {
    return '$target 업데이트됨';
  }

  @override
  String activityVerbDeleted(String target) {
    return '$target 삭제됨';
  }

  @override
  String activityVerbAdded(String target) {
    return '$target 추가됨';
  }

  @override
  String activityVerbRemoved(String target) {
    return '$target 제거됨';
  }

  @override
  String activityVerbInvited(String target) {
    return '$target 초대됨';
  }

  @override
  String activityVerbChanged(String target) {
    return '$target 변경됨';
  }

  @override
  String activityVerbStarted(String target) {
    return '$target 시작됨';
  }

  @override
  String activityVerbStopped(String target) {
    return '$target 중지됨';
  }

  @override
  String activityVerbWrote(String target) {
    return '$target 작성됨';
  }

  @override
  String get activityTargetAgent => '에이전트';

  @override
  String get activityTargetTicket => '티켓';

  @override
  String get activityTargetWorkspace => '워크스페이스';

  @override
  String get activityTargetRepository => '리포지토리';

  @override
  String get activityTargetMember => '멤버';

  @override
  String get activityTargetInvite => '초대';

  @override
  String get activityTargetSpace => '스페이스';

  @override
  String get activityTargetMessage => '메시지';

  @override
  String get activityTargetCache => '캐시';

  @override
  String get activityTargetFile => '파일';

  @override
  String get activityTargetPipeline => '파이프라인';

  @override
  String get activityTargetProvider => '공급자';

  @override
  String get activityTargetModel => '모델';

  @override
  String get activityTargetSkill => '스킬';

  @override
  String get activityTargetTodo => '할 일';

  @override
  String get activityTargetMeeting => '회의';

  @override
  String get activityTargetProject => '프로젝트';

  @override
  String get activityTargetTeam => '팀';

  @override
  String get activityTargetDevice => '기기';

  @override
  String get activityTargetPreference => '환경설정';

  @override
  String get activityTargetBudget => '예산';

  @override
  String activityVerbApproved(String target) {
    return '$target 승인됨';
  }

  @override
  String activityVerbArchived(String target) {
    return '$target 보관됨';
  }

  @override
  String activityVerbAssigned(String target) {
    return '$target 할당됨';
  }

  @override
  String activityVerbBackedUp(String target) {
    return '$target 백업됨';
  }

  @override
  String activityVerbCancelled(String target) {
    return '$target 취소됨';
  }

  @override
  String activityVerbCleared(String target) {
    return '$target 초기화됨';
  }

  @override
  String activityVerbClosed(String target) {
    return '$target 닫힘';
  }

  @override
  String activityVerbCommitted(String target) {
    return '$target 커밋됨';
  }

  @override
  String activityVerbCompacted(String target) {
    return '$target 압축됨';
  }

  @override
  String activityVerbCompleted(String target) {
    return '$target 완료됨';
  }

  @override
  String activityVerbConnected(String target) {
    return '$target 연결됨';
  }

  @override
  String activityVerbContinued(String target) {
    return '$target 계속됨';
  }

  @override
  String activityVerbDisconnected(String target) {
    return '$target 연결 해제됨';
  }

  @override
  String activityVerbDispatched(String target) {
    return '$target 디스패치됨';
  }

  @override
  String activityVerbDrained(String target) {
    return '$target 비워짐';
  }

  @override
  String activityVerbEnrolled(String target) {
    return '$target 등록됨';
  }

  @override
  String activityVerbEstimated(String target) {
    return '$target 추정됨';
  }

  @override
  String activityVerbImported(String target) {
    return '$target 가져옴';
  }

  @override
  String activityVerbInstalled(String target) {
    return '$target 설치됨';
  }

  @override
  String activityVerbKilled(String target) {
    return '$target 강제 종료됨';
  }

  @override
  String activityVerbMarked(String target) {
    return '$target 표시됨';
  }

  @override
  String activityVerbMerged(String target) {
    return '$target 병합됨';
  }

  @override
  String activityVerbOpened(String target) {
    return '$target 열림';
  }

  @override
  String activityVerbPaused(String target) {
    return '$target 일시중지됨';
  }

  @override
  String activityVerbPolled(String target) {
    return '$target 폴링됨';
  }

  @override
  String activityVerbPrepared(String target) {
    return '$target 준비됨';
  }

  @override
  String activityVerbProcessed(String target) {
    return '$target 처리됨';
  }

  @override
  String activityVerbPublished(String target) {
    return '$target 게시됨';
  }

  @override
  String activityVerbRefined(String target) {
    return '$target 정제됨';
  }

  @override
  String activityVerbRefreshed(String target) {
    return '$target 새로 고침됨';
  }

  @override
  String activityVerbRegistered(String target) {
    return '$target 등록됨';
  }

  @override
  String activityVerbRenamed(String target) {
    return '$target 이름 변경됨';
  }

  @override
  String activityVerbReordered(String target) {
    return '$target 순서 변경됨';
  }

  @override
  String activityVerbResponded(String target) {
    return '$target에 응답됨';
  }

  @override
  String activityVerbRestored(String target) {
    return '$target 복원됨';
  }

  @override
  String activityVerbResumed(String target) {
    return '$target 재개됨';
  }

  @override
  String activityVerbRetried(String target) {
    return '$target 재시도됨';
  }

  @override
  String activityVerbReverted(String target) {
    return '$target 되돌림';
  }

  @override
  String activityVerbReviewed(String target) {
    return '$target 리뷰됨';
  }

  @override
  String activityVerbRan(String target) {
    return '$target 실행됨';
  }

  @override
  String activityVerbSelected(String target) {
    return '$target 선택됨';
  }

  @override
  String activityVerbSent(String target) {
    return '$target 전송됨';
  }

  @override
  String activityVerbStaged(String target) {
    return '$target 스테이징됨';
  }

  @override
  String activityVerbSteered(String target) {
    return '$target 조정됨';
  }

  @override
  String activityVerbSubmitted(String target) {
    return '$target 제출됨';
  }

  @override
  String activityVerbSynced(String target) {
    return '$target 동기화됨';
  }

  @override
  String activityVerbToggled(String target) {
    return '$target 토글됨';
  }

  @override
  String activityVerbUninstalled(String target) {
    return '$target 설치 제거됨';
  }

  @override
  String activityVerbUnstaged(String target) {
    return '$target 스테이징 해제됨';
  }

  @override
  String get activityTargetActionPolicy => '작업 정책';

  @override
  String get activityTargetGoalRun => '목표 실행';

  @override
  String get activityTargetRunLog => '실행 로그';

  @override
  String get activityTargetWorkingMemory => '작업 메모리';

  @override
  String get activityTargetRoutingPolicy => '라우팅 정책';

  @override
  String get activityTargetAutonomy => '자율성';

  @override
  String get activityTargetCalendar => '캘린더';

  @override
  String get activityTargetChecker => '검사기';

  @override
  String get activityTargetEditor => '에디터';

  @override
  String get activityTargetConfirmation => '확인';

  @override
  String get activityTargetTunnel => '터널';

  @override
  String get activityTargetConversation => '대화';

  @override
  String get activityTargetCredentials => '자격 증명';

  @override
  String get activityTargetDictation => '받아쓰기';

  @override
  String get activityTargetAgentRun => '에이전트 실행';

  @override
  String get activityTargetEvalSuite => '평가 스위트';

  @override
  String get activityTargetWorker => '워커';

  @override
  String get activityTargetWorktree => '워크트리';

  @override
  String get activityTargetMcpServer => 'MCP 서버';

  @override
  String get activityTargetMemoryAccessGrant => '메모리 접근 권한';

  @override
  String get activityTargetMemoryDomain => '메모리 도메인';

  @override
  String get activityTargetMemoryFact => '메모리 팩트';

  @override
  String get activityTargetMemoryPolicy => '메모리 정책';

  @override
  String get activityTargetFeed => '피드';

  @override
  String get activityTargetNote => '노트';

  @override
  String get activityTargetPipelineRun => '파이프라인 실행';

  @override
  String get activityTargetPipelineTrigger => '파이프라인 트리거';

  @override
  String get activityTargetPlan => '계획';

  @override
  String get activityTargetPullRequest => '풀 리퀘스트';

  @override
  String get activityTargetReview => '리뷰';

  @override
  String get activityTargetProcess => '프로세스';

  @override
  String get activityTargetProviderPolicy => '공급자 정책';

  @override
  String get activityTargetReaction => '리액션';

  @override
  String get activityTargetReviewSpace => '리뷰 스페이스';

  @override
  String get activityTargetReviewStudio => '리뷰 스튜디오';

  @override
  String get activityTargetServerData => '서버 데이터';

  @override
  String get activityTargetSoundscape => '사운드스케이프';

  @override
  String get activityTargetSession => '세션';

  @override
  String get activityTargetTerminal => '터미널';

  @override
  String get activityTargetTicketLink => '티켓 링크';

  @override
  String get activityTargetTicketSync => '티켓 동기화';

  @override
  String get activityTargetProfile => '프로필';

  @override
  String get activityTargetVoiceProfile => '음성 프로필';

  @override
  String get activityTargetWeather => '일기예보';

  @override
  String get activityTargetWorkProduct => '작업 산출물';

  @override
  String get activityChangedMemberRole => '멤버 역할 변경됨';

  @override
  String get activityChangedMemberRepoAccess => '멤버의 리포지토리 접근 권한 변경됨';

  @override
  String get activityRefreshedWeather => '일기예보 새로 고침됨';

  @override
  String get activitySetWeatherLocation => '날씨 위치 설정됨';

  @override
  String get activityClearedWeatherLocation => '날씨 위치 초기화됨';

  @override
  String get activityMarkedAllArticlesRead => '모든 아티클 읽음으로 표시됨';

  @override
  String get activityMarkedArticleRead => '아티클 읽음으로 표시됨';

  @override
  String get activityUpdatedSavedArticle => '저장된 아티클 업데이트됨';

  @override
  String get activityTookOverSession => '세션 인수됨';

  @override
  String get activityHandedBackSession => '세션 반납됨';

  @override
  String get activityCommittedAndPushed => '커밋 및 푸시됨';

  @override
  String get activityBackedUpServer => '서버 데이터 백업됨';

  @override
  String get activityRespondedToInvitation => '일정 초대 응답됨';

  @override
  String get activityDisconnectedCalendar => '캘린더 연결 해제됨';

  @override
  String get activityMarkedFileViewed => '파일 확인 표시됨';

  @override
  String get activityRespondedToApproval => '승인 요청 응답됨';

  @override
  String get activityChangedTunnel => '터널 설정 변경됨';

  @override
  String get activitySentMessageToAgent => '에이전트에 메시지 전송됨';

  @override
  String get activityOpenedReviewSpace => '리뷰 스페이스 열림';

  @override
  String get activityOpenedStandingConversation => '상시 대화 열림';

  @override
  String get activityStartedRecording => '녹음 시작됨';

  @override
  String get activityStoppedRecording => '녹음 중지됨';

  @override
  String get activityToggledMcpServer => 'MCP 서버 토글됨';

  @override
  String get activitySavedApiKey => 'API 키 저장됨';

  @override
  String get activityRemovedProviderCredential => '공급자 자격 증명 제거됨';

  @override
  String get activityUpdatedLinkedRepos => '연결된 리포지토리 업데이트됨';

  @override
  String get activityUnlinkedRepo => '리포지토리 연결 해제됨';

  @override
  String get activityUpdatedActionItem => '액션 아이템 업데이트됨';

  @override
  String get activityAdoptedFirstModelPick => '워크스페이스 기본값이 된 모델을 선택함';

  @override
  String adRulesCount(int count) {
    return '광고 규칙 $count개';
  }

  @override
  String get adapter => '어댑터';

  @override
  String get adapters => '어댑터';

  @override
  String get adaptersAutoDetected =>
      '이 머신에서 사용 가능한 에이전트 러너가 자동 감지되었습니다. 추가 러너를 사용하려면 누락된 CLI 도구를 설치하세요.';

  @override
  String get add => '추가';

  @override
  String get addAComment => '댓글 추가';

  @override
  String get addAReaction => '리액션 추가';

  @override
  String get addASuggestion => '제안 추가';

  @override
  String get addEmoji => '이모지 추가';

  @override
  String get addFeed => '피드 추가';

  @override
  String get addressBarHint => 'URL 입력';

  @override
  String get addFromFile => '파일에서 추가';

  @override
  String get addGif => 'GIF 추가';

  @override
  String get addLocalCheckoutDescription =>
      '로컬 체크아웃을 추가해 이 워크스페이스에서 대상으로 지정할 수 있습니다.';

  @override
  String get addRepository => '리포지토리 추가';

  @override
  String addSelectedRepositories(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '리포지토리 $count개 추가',
      one: '리포지토리 추가',
    );
    return '$_temp0';
  }

  @override
  String get addRepoBrowseIntro =>
      '서버가 실행 중인 머신의 폴더를 탐색하고 등록할 git 체크아웃을 선택하세요.';

  @override
  String get selectThisFolder => '이 폴더 선택';

  @override
  String get deselectThisFolder => '이 폴더 선택 해제';

  @override
  String get goUp => '위로';

  @override
  String get noSubfoldersHere => '여기에는 하위 폴더가 없습니다';

  @override
  String get notAGitRepository => '이 폴더는 git 리포지토리가 아닙니다.';

  @override
  String get addToken => '토큰 추가';

  @override
  String get addWorkspace => '워크스페이스 추가';

  @override
  String get addWorkspaceEllipsis => '워크스페이스 추가…';

  @override
  String get added => '추가됨';

  @override
  String get addingEllipsis => '추가하는 중…';

  @override
  String get agent => '에이전트';

  @override
  String conversationCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count개의 대화',
      one: '$count개의 대화',
    );
    return '$_temp0';
  }

  @override
  String conversationChildrenRunning(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '작업 중 $count개',
      one: '작업 중 1개',
    );
    return '$_temp0';
  }

  @override
  String get conversationShowChildren => '하위 대화 표시';

  @override
  String get conversationHideChildren => '하위 대화 숨기기';

  @override
  String conversationTreeMenu(String title) {
    return '$title 옵션';
  }

  @override
  String childConversationOpenParent(String parent) {
    return '$parent 열기';
  }

  @override
  String get childConversationParent => '상위 대화';

  @override
  String get childConversationClose => '닫기';

  @override
  String get childConversationTask => '작업';

  @override
  String get agentName => '에이전트 이름';

  @override
  String get agents => '에이전트';

  @override
  String get usersMentionSection => '사람';

  @override
  String get ticketsMentionSection => '티켓';

  @override
  String get pullRequestsMentionSection => '풀 리퀘스트';

  @override
  String get meetingsMentionSection => '회의';

  @override
  String get entityRefTicketFallback => '티켓';

  @override
  String get entityRefPrFallback => '풀 리퀘스트';

  @override
  String get entityRefMeetingFallback => '회의';

  @override
  String get aiReview => 'AI 리뷰';

  @override
  String get all => '전체';

  @override
  String get allCommits => '모든 커밋';

  @override
  String get allSources => '모든 소스';

  @override
  String get allow => '허용';

  @override
  String get apiKeys => 'API 키';

  @override
  String get appFont => '앱 글꼴';

  @override
  String get appLogLevelDebugDescription => '상세 트레이스를 추가합니다 - 개발용.';

  @override
  String get appLogLevelDebugLabel => '디버그';

  @override
  String get appLogLevelErrorDescription => '예기치 않은 오류와 예외만 기록합니다.';

  @override
  String get appLogLevelErrorLabel => '오류';

  @override
  String get appLogLevelInfoDescription => '라이프사이클 및 상태 메시지를 추가합니다.';

  @override
  String get appLogLevelInfoLabel => '정보';

  @override
  String get appLogLevelNoneDescription => '콘솔 출력이 전혀 없습니다.';

  @override
  String get appLogLevelNoneLabel => '없음';

  @override
  String get appLogLevelVerboseDescription =>
      '모든 것을 기록합니다. 매우 시끄럽습니다 - 디버깅용으로만 사용하세요.';

  @override
  String get appLogLevelVerboseLabel => '상세';

  @override
  String get appLogLevelWarningDescription => '경고와 복구 가능한 문제를 추가합니다.';

  @override
  String get appLogLevelWarningLabel => '경고';

  @override
  String get appearanceLanguage => '화면 및 언어';

  @override
  String get apply => '적용';

  @override
  String get approve => '승인';

  @override
  String get quickApprovePullRequest => '이 풀 리퀘스트 승인';

  @override
  String get githubBotAccount => '봇';

  @override
  String get agentApprovalRequired => '승인 필요';

  @override
  String agentApprovalsMoreWaiting(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count개 더 대기 중',
      one: '1개 더 대기 중',
    );
    return '$_temp0';
  }

  @override
  String get approved => '승인됨';

  @override
  String get articleNoun => '기사';

  @override
  String get articlesSubscribed => '구독 중인 피드의 아티클입니다.';

  @override
  String get askAi => 'AI에게 물어보기';

  @override
  String get askAiReviewDescription => 'AI에게 이 PR 리뷰를 요청';

  @override
  String get assignees => '담당자';

  @override
  String get attachImage => '이미지 첨부';

  @override
  String get audioInput => '오디오 입력';

  @override
  String get audioOutput => '오디오 출력';

  @override
  String get authenticationToken => '인증 토큰';

  @override
  String get autoRecommended => '자동 (권장)';

  @override
  String get available => '사용 가능';

  @override
  String get back => '뒤로';

  @override
  String get backLabel => '뒤로';

  @override
  String get backend => '백엔드';

  @override
  String get blockAdsTrackers => '광고, 트래커 및 쿠키 배너 차단';

  @override
  String get blocking => '차단 중';

  @override
  String get bookmarkLabel => '북마크';

  @override
  String get briefDescription => '간단한 설명';

  @override
  String get bugLabel => '버그';

  @override
  String get bundledDefaultsNeverUpdated => '번들 기본값 — 업데이트되지 않음';

  @override
  String get cancel => '취소';

  @override
  String get cancelEdit => '편집 취소';

  @override
  String get categoryNavigation => '탐색';

  @override
  String get change => '변경';

  @override
  String get changesRequested => '변경 요청됨';

  @override
  String get spacesMentionSection => '스페이스';

  @override
  String get checkForUpdates => '업데이트 확인';

  @override
  String get checking => '확인 중';

  @override
  String get checkingEllipsis => '확인 중…';

  @override
  String get chooseAppFont => '앱 글꼴 선택';

  @override
  String get chooseCodeFont => '코드 글꼴 선택';

  @override
  String get clear => '지우기';

  @override
  String get clickToRetry => '클릭해서 재시도';

  @override
  String get close => '닫기';

  @override
  String get closeEsc => '닫기 (Esc)';

  @override
  String get closeReader => '리더 닫기';

  @override
  String get closed => '닫힘';

  @override
  String get codeFont => '코드 글꼴';

  @override
  String get codeFontLigatures => '코드 글꼴 합자';

  @override
  String get codeFontLigaturesDescription =>
      '코드와 diff에서 프로그래밍 합자(=>, !=, ->)를 결합 글자로 렌더링';

  @override
  String get markdownTabSize => '탭 크기';

  @override
  String get markdownTabSizeDescription => 'Markdown을 작성할 때 Tab 키로 들여쓰는 공백 수';

  @override
  String get collapse => '접기';

  @override
  String get commandPalette => '커맨드 팔레트';

  @override
  String get commandPaletteOrgMembers => '조직 멤버';

  @override
  String get commandPaletteBrowseTeam => '팀 탐색';

  @override
  String get commandPaletteBrowseTeamDesc => '모든 조직 멤버 보기';

  @override
  String get compactDone => '대화가 압축되었습니다. 이전 기록이 요약으로 합쳐졌습니다.';

  @override
  String get compactNothing => '아직 압축할 것이 없습니다. 대화가 아직 짧습니다.';

  @override
  String get compactBusy => '에이전트가 아직 작업 중입니다. 턴이 끝나면 압축하세요.';

  @override
  String get compactUnavailable => '이 서버에서는 압축을 사용할 수 없습니다.';

  @override
  String get commandsMentionSection => '명령';

  @override
  String get comment => '댓글';

  @override
  String get commentOnThisFile => '이 파일에 댓글 달기';

  @override
  String get commented => '댓글 달림';

  @override
  String get commits => '커밋';

  @override
  String commitsShowingLatest(int loaded, int total) {
    return '전체 $total개 커밋 중 최신 $loaded개 표시 중';
  }

  @override
  String get prCloneProgressCloningTitle => '리포지토리 클론하는 중';

  @override
  String prCloneProgressCloningSubtitle(int fileCount) {
    return '이 PR은 $fileCount개 파일을 변경해 GitHub API 한도를 초과합니다. 리포지토리를 로컬로 클론하는 중…';
  }

  @override
  String get prCloneProgressCloningSubtitleNoCount =>
      '이 PR은 GitHub API 파일 한도를 초과합니다. 리포지토리를 로컬로 클론하는 중…';

  @override
  String get prCloneProgressFetchingTitle => 'PR ref 가져오는 중';

  @override
  String get prCloneProgressFetchingSubtitle => '베이스 브랜치와 PR head ref를 가져오는 중…';

  @override
  String get prCloneProgressComputingTitle => 'diff 계산하는 중';

  @override
  String get prCloneProgressComputingSubtitle => '로컬에서 git diff 실행 중…';

  @override
  String get prCloneProgressErrorTitle => 'diff를 불러오지 못했습니다';

  @override
  String get prCloneProgressErrorSubtitle =>
      '클론 또는 diff 계산 중 오류가 발생했습니다. 새로 고침해 보세요.';

  @override
  String prCloneProgressElapsed(String elapsed) {
    return '계속 작업 중… $elapsed 경과';
  }

  @override
  String confidenceLabel(int percent) {
    return '신뢰도: $percent%';
  }

  @override
  String get configuredLabel => '구성되었습니다.';

  @override
  String get confirmedBy => '확인한 사람';

  @override
  String get consensus => '합의';

  @override
  String get contentHint => '기억해야 할 내용';

  @override
  String get contentLabel => '내용';

  @override
  String get contentMarkdown => '내용 (Markdown)';

  @override
  String get continueLabel => '계속';

  @override
  String get conversationMode => '모드';

  @override
  String cookieRulesCount(int count) {
    return '쿠키 규칙 $count개';
  }

  @override
  String typeToConfirmPrompt(String value) {
    return '확인하려면 $value을(를) 입력하세요.';
  }

  @override
  String get copied => '복사했습니다!';

  @override
  String get copy => '복사';

  @override
  String get copyAddress => '주소 복사';

  @override
  String get copyBaseBranchTooltip => '베이스 브랜치 이름 복사';

  @override
  String get copyHeadBranchTooltip => '헤드 브랜치 이름 복사';

  @override
  String couldNotListDevices(String error) {
    return '기기를 나열할 수 없습니다: $error';
  }

  @override
  String get create => '만들기';

  @override
  String get createOrSelectWorkspace => '리포지토리를 추가하기 전에 워크스페이스를 만들거나 선택하세요.';

  @override
  String get createPullRequest => '풀 리퀘스트 만들기';

  @override
  String get createdByMe => '내가 만듦';

  @override
  String get currentParticipants => '현재 참가자';

  @override
  String daysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count일 전',
      one: '1일 전',
    );
    return '$_temp0';
  }

  @override
  String get deactivate => '비활성화';

  @override
  String get delete => '삭제';

  @override
  String get deleteSpace => '스페이스 삭제';

  @override
  String deleteConfirmName(String name) {
    return '\"$name\"을(를) 삭제할까요?';
  }

  @override
  String get deleteFact => '팩트 삭제';

  @override
  String get deleteFeedBody =>
      '피드와 캐시된 모든 아티클이 제거됩니다. 이 피드에서 북마크한 아티클도 함께 제거됩니다.';

  @override
  String deleteFeedConfirm(String name) {
    return '\"$name\"을(를) 삭제할까요?';
  }

  @override
  String get deletePolicy => '정책 삭제';

  @override
  String get deletePolicyConfirm => '이 정책을 삭제할까요? 되돌릴 수 없습니다.';

  @override
  String deleteTopicConfirm(String topic) {
    return '\"$topic\"을(를) 삭제할까요? 되돌릴 수 없습니다.';
  }

  @override
  String get deleteWorkspace => '워크스페이스 삭제';

  @override
  String get deny => '거부';

  @override
  String get detailsLabel => '세부정보';

  @override
  String get descriptionLabel => '설명';

  @override
  String detectedBackend(String label) {
    return '감지됨: $label';
  }

  @override
  String get detectedRunners => '감지된 러너';

  @override
  String get detectingInputDevices => '입력 기기 감지하는 중…';

  @override
  String detectionFailed(String error) {
    return '감지 실패: $error';
  }

  @override
  String get disabled => '비활성화됨';

  @override
  String get discover => '탐색';

  @override
  String get dismissed => '해제됨';

  @override
  String get domainHint => '예: api-performance';

  @override
  String get domainLabel => '도메인';

  @override
  String get download => '다운로드';

  @override
  String get downloadingLabel => '다운로드 중';

  @override
  String downloadingModel(int pct) {
    return '모델 다운로드 중… $pct%';
  }

  @override
  String get draft => '초안';

  @override
  String get draftLabel => '초안';

  @override
  String get edit => '편집';

  @override
  String get edited => '편집됨';

  @override
  String get editMessage => '메시지 편집';

  @override
  String get revertToThere => '거기까지 되돌리기';

  @override
  String get sendAsNewMessage => '새 메시지로 보내기';

  @override
  String get editMessageChoiceBody =>
      '되돌리면 이 메시지 이후가 숨겨지고 에이전트의 파일이 되돌아갑니다. 실행 취소할 수 있습니다. 새 메시지로 보내면 대화는 그대로 남습니다.';

  @override
  String get deleteMessage => '메시지 삭제';

  @override
  String get deleteMessageConfirm => '이 메시지를 삭제할까요? 되돌릴 수 없습니다.';

  @override
  String get messageDeleted => '메시지가 삭제되었습니다';

  @override
  String get searchInConversation => '대화에서 검색';

  @override
  String get searchMessagesHint => '메시지 검색…';

  @override
  String get noMessagesFound => '메시지를 찾을 수 없습니다';

  @override
  String get editFact => '팩트 편집';

  @override
  String get editPolicy => '정책 편집';

  @override
  String get editSuggestedCodeHint => '제안된 코드 편집…';

  @override
  String get editSuggestion => '제안 편집';

  @override
  String get egArchitect => '예: architect';

  @override
  String get egControlCenter => '예: control-center';

  @override
  String get egPlatform => '예: Platform';

  @override
  String get egSamuelAlev => '예: SamuelAlev';

  @override
  String get egTheVerge => '예: The Verge';

  @override
  String embeddingInstallFailed(String error) {
    return '설치 실패: $error';
  }

  @override
  String get embeddingInstalled => '로컬 임베딩 모델이 설치되었습니다. 하이브리드 검색이 활성화되었습니다.';

  @override
  String get embeddingModel => '임베딩 모델 (ONNX)';

  @override
  String get embeddingNotInstalled =>
      '설치되지 않았습니다. 활성화할 때까지 검색은 키워드 전용으로 작동합니다.';

  @override
  String get embeddingRedownloadBody =>
      '기존 모델 파일이 삭제되고 다시 다운로드됩니다. 다운로드가 완료될 때까지 시맨틱 검색을 사용할 수 없습니다.';

  @override
  String get embeddingRemoveBody =>
      '다시 설치할 때까지 시맨틱 검색이 비활성화됩니다. 언제든 다시 설치할 수 있습니다.';

  @override
  String get speakerDiarization => '화자 분리';

  @override
  String get diarizationModel => '화자 분리 모델';

  @override
  String get diarizationInstalled => '설치됨 — 회의 녹취록에서 개별 화자를 구분합니다';

  @override
  String get diarizationNotInstalled => '설치되지 않음 — 회의 화자가 구분되지 않습니다';

  @override
  String diarizationInstallFailed(String error) {
    return '설치 실패: $error';
  }

  @override
  String get redownloadDiarizationModel => '화자 분리 모델 다시 다운로드';

  @override
  String get diarizationRedownloadBody => '현재 화자 분리 모델을 제거하고 다시 다운로드합니다.';

  @override
  String get removeDiarizationModel => '화자 분리 모델 제거';

  @override
  String get diarizationRemoveBody =>
      '기기 내 화자 분리 모델을 삭제합니다. 이미 만들어진 회의 녹취록은 영향을 받지 않습니다.';

  @override
  String get enableNotifications => '알림 활성화';

  @override
  String get enableSandboxing => '샌드박싱 활성화';

  @override
  String get enabled => '활성화됨';

  @override
  String errorWithDetail(String error) {
    return '오류: $error';
  }

  @override
  String get expand => '펼치기';

  @override
  String extractingModel(int pct) {
    return '모델 추출 중… $pct%';
  }

  @override
  String get fact => '팩트';

  @override
  String factCount(int count) {
    return '팩트 $count개';
  }

  @override
  String factCountPlural(int count) {
    return '팩트 $count개';
  }

  @override
  String get facts => '팩트';

  @override
  String factsPoliciesCount(int factCount, int policyCount) {
    return '팩트 $factCount개 · 정책 $policyCount개';
  }

  @override
  String get failed => '실패';

  @override
  String get failedToLoad => '불러오기 실패';

  @override
  String failedToLoadFeeds(String error) {
    return '피드 불러오기 실패: $error';
  }

  @override
  String get failedToLoadGifs => 'GIF 불러오기 실패';

  @override
  String failedToLoadLogs(String error) {
    return '로그 불러오기 실패: $error';
  }

  @override
  String get failedToLoadRepos => '리포지토리 불러오기 실패';

  @override
  String get failedToLoadWorkspaces => '워크스페이스 불러오기 실패';

  @override
  String failedToStartAiReview(String error) {
    return 'AI 리뷰 시작 실패: $error';
  }

  @override
  String get failedToStartMicTest => '마이크 테스트를 시작하지 못했습니다.';

  @override
  String failedToSubmitReview(String error) {
    return '리뷰 제출 실패: $error';
  }

  @override
  String failedToUpload(String name, String error) {
    return '$name 업로드 실패: $error';
  }

  @override
  String failedWithError(String error) {
    return '실패: $error';
  }

  @override
  String get failure => '실패';

  @override
  String get feedAlreadyExists => '이 URL의 피드가 이미 있습니다.';

  @override
  String get feedUrlExample => '예: https://example.com/feed.xml';

  @override
  String get feedUrlLabel => '피드 URL';

  @override
  String feedsCount(int count) {
    return '피드 ($count)';
  }

  @override
  String get filesChanged => '변경된 파일';

  @override
  String filesCount(int count) {
    return '파일 $count개';
  }

  @override
  String get filesMentionSection => '파일';

  @override
  String get filterFilesHint => '파일 필터…';

  @override
  String get filterLists => '목록 필터';

  @override
  String get filterSkillsPlaceholder => '스킬 필터…';

  @override
  String get finish => '완료';

  @override
  String get fix => '수정';

  @override
  String get forward => '앞으로';

  @override
  String get general => '일반';

  @override
  String get githubLink => 'GitHub 링크';

  @override
  String get claudeStatusFetchFailed => 'status.claude.com에 연결할 수 없습니다';

  @override
  String get claudeStatusOpenInBrowser => 'status.claude.com 열기';

  @override
  String get githubStatusFetchFailed => 'githubstatus.com에 연결할 수 없습니다';

  @override
  String get githubDegradedTitle => 'GitHub에 문제가 발생했습니다';

  @override
  String githubDegradedStatusLine(String status) {
    return 'GitHub 상태: $status.';
  }

  @override
  String githubDegradedBody(String status) {
    return 'GitHub 상태: $status. 복구될 때까지 풀 리퀘스트 데이터가 오래되었거나 불완전할 수 있습니다.';
  }

  @override
  String get githubStatusOpenInBrowser => 'githubstatus.com 열기';

  @override
  String get githubStatusRefresh => '새로 고침';

  @override
  String githubStatusUpdated(String time) {
    return '$time에 업데이트됨';
  }

  @override
  String get kimiStatusFetchFailed => 'status.moonshot.cn에 연결할 수 없습니다';

  @override
  String get kimiStatusOpenInBrowser => 'status.moonshot.cn 열기';

  @override
  String get openaiStatusFetchFailed => 'status.openai.com에 연결할 수 없습니다';

  @override
  String get openaiStatusOpenInBrowser => 'status.openai.com 열기';

  @override
  String get serviceStatusMaintenance => '유지 보수';

  @override
  String get serviceStatusMajorIssues => '주요 문제';

  @override
  String get serviceStatusMinorIssues => '경미한 문제';

  @override
  String get serviceStatusOperational => '정상';

  @override
  String get serviceStatusOutage => '중단';

  @override
  String serviceStatusOverflowCount(int count) {
    return '$count+';
  }

  @override
  String get serviceStatusTitle => '서비스 상태';

  @override
  String get serviceStatusUnknown => '알 수 없음';

  @override
  String lastChecked(String time) {
    return '$time에 확인됨';
  }

  @override
  String get lastCheckedRecently => '최근에 확인됨';

  @override
  String get giveYourWorkAHome => '작업에 집을 마련하세요.';

  @override
  String get goBack => '뒤로 가기';

  @override
  String get goForward => '앞으로 가기';

  @override
  String get googleFonts => 'Google 글꼴';

  @override
  String get high => '높음';

  @override
  String hoursAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count시간 전',
      one: '1시간 전',
    );
    return '$_temp0';
  }

  @override
  String get sidebarAgeNow => '방금';

  @override
  String sidebarAgeMinutes(int count) {
    return '$count분';
  }

  @override
  String sidebarAgeHours(int count) {
    return '$count시간';
  }

  @override
  String sidebarAgeDays(int count) {
    return '$count일';
  }

  @override
  String sidebarAgeMonths(int count) {
    return '$count개월';
  }

  @override
  String sidebarAgeYears(int count) {
    return '$count년';
  }

  @override
  String get images => '이미지';

  @override
  String get inactive => '비활성';

  @override
  String get install => '설치';

  @override
  String installedVersion(String version) {
    return '$version 설치됨';
  }

  @override
  String get invite => '초대';

  @override
  String get isolateAgentExecution => '에이전트 실행을 격리합니다.';

  @override
  String get justNow => '방금';

  @override
  String get keepSandboxing => '샌드박싱 유지';

  @override
  String get keybindingAddRepository => '리포지토리 추가';

  @override
  String get keybindingCommandPalette => '커맨드 팔레트';

  @override
  String get keybindingFocusSearch => '검색 포커스';

  @override
  String get keybindingNewWorkspace => '새 워크스페이스';

  @override
  String get keybindingNextArticle => '다음 아티클';

  @override
  String get keybindingNextSpace => '다음 스페이스';

  @override
  String get keybindingNextWorkspace => '다음 워크스페이스';

  @override
  String get keybindingOpenArticle => '아티클 열기';

  @override
  String get keybindingOpenPr => 'PR 열기';

  @override
  String get keybindingOpenSettings => '설정 열기';

  @override
  String get keybindingOpenWorkspace => '워크스페이스 열기';

  @override
  String get keybindingPreviousArticle => '이전 아티클';

  @override
  String get keybindingPreviousSpace => '이전 스페이스';

  @override
  String get keybindingPreviousWorkspace => '이전 워크스페이스';

  @override
  String get keybindingRefresh => '새로 고침';

  @override
  String get keybindingSendMessage => '메시지 보내기';

  @override
  String get keybindingToggleBookmark => '북마크 토글';

  @override
  String get keybindingToggleTheme => '테마 토글';

  @override
  String get keybindingToggleWorkspaceSwitcher => '워크스페이스 전환 토글';

  @override
  String get keybindingWorkspace1 => '워크스페이스 1';

  @override
  String get keybindingWorkspace2 => '워크스페이스 2';

  @override
  String get keybindingWorkspace3 => '워크스페이스 3';

  @override
  String get keybindingWorkspace4 => '워크스페이스 4';

  @override
  String get keybindingWorkspace5 => '워크스페이스 5';

  @override
  String get keybindingWorkspace6 => '워크스페이스 6';

  @override
  String get keybindingWorkspace7 => '워크스페이스 7';

  @override
  String get keybindingWorkspace8 => '워크스페이스 8';

  @override
  String get keybindingWorkspace9 => '워크스페이스 9';

  @override
  String get killRunning => '실행 중 강제 종료';

  @override
  String get languageSystem => '시스템';

  @override
  String get leaveACommentEllipsis => '댓글 남기기…';

  @override
  String get legendLabel => '범례';

  @override
  String get lessLabel => '간략히';

  @override
  String get letsPluginTools => '도구를 연결해 보세요.';

  @override
  String get level => '수준';

  @override
  String get loadingModels => '모델 불러오는 중…';

  @override
  String get logLevel => '로그 수준';

  @override
  String get logs => '로그';

  @override
  String get low => '낮음';

  @override
  String get maintenance => '유지 보수';

  @override
  String get manageParticipants => '참가자 관리';

  @override
  String get manageWorkspaces => '워크스페이스 관리';

  @override
  String get reorderWorkspace => '워크스페이스 순서 변경';

  @override
  String get matchOsAppearance => 'OS 화면 설정을 따르거나 고정 모드를 선택하세요.';

  @override
  String get mcpNotAvailableOnServer => '연결된 서버에서는 MCP 서버 제어를 사용할 수 없습니다.';

  @override
  String get modelManagedOnServer => '이 모델은 서버 호스트에서 실행되며 거기서 관리됩니다.';

  @override
  String get mcpServer => 'MCP 서버';

  @override
  String get medium => '중간';

  @override
  String get memoryDataHint => '에이전트가 작업하면서 팩트와 정책이 여기에 나타납니다.';

  @override
  String get merge => '병합';

  @override
  String get merged => '병합됨';

  @override
  String get messagePlaceholder => '메시지… (멘션은 @, 명령은 /)';

  @override
  String get runSettingsDialogTitle => '모델 및 추론 강도';

  @override
  String get runSettingsSearchHint => '모델 검색';

  @override
  String get runSettingsUseDefault => '워크스페이스 기본값 사용';

  @override
  String get runSettingsNoDefault => '워크스페이스 기본값이 설정되지 않았습니다';

  @override
  String get runSettingsNoModels => '사용할 수 있는 모델이 없습니다. 설정에서 제공자를 연결하세요.';

  @override
  String get runSettingsEffort => '추론 강도';

  @override
  String runSettingsEffortSemantics(String model) {
    return '$model의 추론 강도';
  }

  @override
  String runSettingsModelRowSemantics(String model, String lane) {
    return '$model, $lane';
  }

  @override
  String get runSettingsChoose => '모델 선택';

  @override
  String get composerProviderSignInChip => '제공자에 로그인';

  @override
  String get composerProviderMissingChip => '사용 가능한 모델 없음';

  @override
  String get composerProviderNoticeOwner =>
      '이 워크스페이스에서는 아직 실행할 수 있는 모델이 없습니다. 에이전트와 대화하려면 모델 제공자에 로그인하세요.';

  @override
  String get composerProviderNoticeMember =>
      '이 워크스페이스에서는 아직 실행할 수 있는 모델이 없습니다. 에이전트와 대화할 수 있도록 서버 소유자에게 모델 제공자에 로그인해 달라고 요청하세요.';

  @override
  String get composerProviderNoticeAction => '제공자 열기';

  @override
  String get composerProviderSendBlocked => '이 워크스페이스에서는 실행할 수 있는 모델이 없습니다';

  @override
  String get composerModelsUnknownNotice =>
      '이 워크스페이스에서 실행할 수 있는 모델 목록을 읽을 수 없습니다. 그래도 메시지를 보낼 수 있습니다.';

  @override
  String get composerProviderCheckAgain => '다시 확인';

  @override
  String get runSettingsModelsUnreadable =>
      '지금은 모델 제공자 정보를 읽을 수 없어 모델을 표시할 수 없습니다. 다시 시도하세요.';

  @override
  String runSettingsLanesUnread(String lanes) {
    return '$lanes의 모델을 읽을 수 없습니다.';
  }

  @override
  String runSettingsChipSemantics(String model) {
    return '모델: $model. 모델 및 추론 강도 변경';
  }

  @override
  String runSettingsChipSemanticsEffort(String model, String effort) {
    return '모델: $model, 추론 강도: $effort. 모델 및 추론 강도 변경';
  }

  @override
  String runSettingsDefaultTooltip(String label) {
    return '$label (워크스페이스 기본값)';
  }

  @override
  String get refusalConversationArchived =>
      '이 대화는 보관되었습니다. 에이전트를 다시 시작하려면 보관을 해제하세요.';

  @override
  String get refusalSpaceArchived =>
      '이 스페이스는 보관되었습니다. 에이전트를 다시 시작하려면 스페이스를 복원하세요.';

  @override
  String get runSettingsBecameWorkspaceDefault =>
      '이 모델이 이제 워크스페이스 기본값입니다. 설정 → 워크스페이스 → 모델에서 변경하세요.';

  @override
  String get childStateHeld => '보류됨';

  @override
  String get childStateWaiting => '대기 중';

  @override
  String get runSettingsMissing => '먼저 이 대화의 모델을 고르세요';

  @override
  String get refusalAgentDepthExceeded => '이 깊이의 하위 대화는 다른 하위 대화를 시작할 수 없습니다.';

  @override
  String get refusalAgentRosterFull =>
      '이 대화가 가질 수 있는 하위 대화 수가 가득 찼습니다. 먼저 하나를 닫으세요.';

  @override
  String get refusalAgentMessageTooLong => '그 메시지는 에이전트에게 보내기에 너무 깁니다.';

  @override
  String get refusalAgentRateLimited =>
      '그 에이전트에게 한꺼번에 메시지가 너무 많습니다. 잠시 기다린 뒤 다시 시도하세요.';

  @override
  String get refusalAgentReplyCycle => '그 에이전트들은 이미 서로를 기다리고 있습니다.';

  @override
  String get refusalAgentBadReply => '그 답변은 열려 있는 질문과 맞지 않습니다.';

  @override
  String get refusalAgentQuestionAnswered => '그 질문에는 이미 답변이 있습니다.';

  @override
  String get refusalAgentTitleTaken => '이 안의 다른 하위 대화가 이미 그 제목을 사용하고 있습니다.';

  @override
  String get refusalAgentTitleInvalid =>
      '하위 대화의 제목은 1자 이상 80자 이하여야 하며, parent, all, you 중 하나일 수 없습니다.';

  @override
  String get refusalAgentUnknownTitle => '여기에는 그 제목의 하위 대화가 없습니다.';

  @override
  String get refusalAgentChildClosed => '그 하위 대화는 닫혀 있어 더 이상 메시지를 받지 않습니다.';

  @override
  String get refusalConversationNotChild => '이 방법으로는 하위 대화만 중지하거나 닫을 수 있습니다.';

  @override
  String get refusalConversationChildMode => '하위 대화의 모드는 바꿀 수 없습니다.';

  @override
  String get refusalConversationChildTarget =>
      '하위 대화는 여기서 사용할 수 없습니다. 그 하위 대화가 속한 대화를 고르세요.';

  @override
  String get refusalConversationChildArchive =>
      '하위 대화는 속한 대화와 함께 보관됩니다. 대신 닫으세요.';

  @override
  String get refusalPlanAlreadyDecided => '이 계획은 이미 승인, 거절 또는 대체되었습니다.';

  @override
  String get refusalPipelineRunNotYours => '이 실행이 대신 움직이는 사람만 바꿀 수 있습니다.';

  @override
  String refusalPipelineCapInvalid(String ceiling) {
    return '새 상한은 현재 상한과 지금까지 지출한 금액보다 커야 하며, $ceiling 이하여야 합니다.';
  }

  @override
  String get refusalPipelineCapChanged =>
      '다른 사람이 먼저 상한을 올렸습니다. 새 상한을 확인하고 다시 시도하세요.';

  @override
  String get refusalWorkspaceSettingReserved =>
      '서버가 이 설정을 관리하므로 여기서 바꿀 수 없습니다.';

  @override
  String get refusalAgentTurnCeiling =>
      '이 대화와 하위 대화들이 한 턴에 허용된 메시지 수를 모두 보냈습니다. 주 대화의 다음 턴이 시작된 뒤 다시 시도하세요.';

  @override
  String get refusalAgentBusBusy => '이 대화와 하위 대화들이 바쁩니다. 잠시 후 다시 시도하세요.';

  @override
  String get refusalRunSettingsUnavailable =>
      '이 워크스페이스에서는 그 모델을 더 이상 실행할 수 없습니다. 다른 모델을 고르고 다시 시도하세요.';

  @override
  String get refusalRunSettingsDefaultUnavailable =>
      '워크스페이스 기본 모델은 이 서버에서 실행할 수 없습니다. 이 대화에 쓸 모델을 고르거나, 설정 → 워크스페이스 → 모델에서 기본값을 바꾸세요.';

  @override
  String get refusalModelOverrideInvalid =>
      '이 서버가 알지 못하는 모델입니다. 목록에서 모델을 고르세요.';

  @override
  String get refusalWorkspaceBudgetInvalid =>
      '예산 값이 올바르지 않습니다. 월간 한도와 경고 기준을 확인하세요.';

  @override
  String get refusalGoalCheckerUnavailable =>
      '이 워크스페이스에서는 그 검사기 모델을 실행할 수 없습니다. 다른 검사기를 고르세요.';

  @override
  String get refusalConversationChildFork =>
      '하위 대화는 포크할 수 없습니다. 대신 주 대화를 포크하세요.';

  @override
  String get refusalApprovalAuthorityRequired =>
      '이 요청에는 이 에이전트가 대신하는 사람 또는 워크스페이스 관리자만 답할 수 있습니다.';

  @override
  String get refusalPersonAnswersEveryTime =>
      '이 종류의 작업은 항상 묻습니다. 규칙으로 허용할 수 없습니다.';

  @override
  String raiseCapAtMaximum(String cap) {
    return '$cap이(가) 실행에 설정할 수 있는 가장 높은 상한입니다.';
  }

  @override
  String get refusalTicketAlreadyStarted => '이 티켓은 이미 AI로 시작되었습니다.';

  @override
  String get refusalTicketClosed => '닫힌 티켓은 AI로 시작할 수 없습니다.';

  @override
  String get refusalTicketSpaceMissing => '이 티켓에는 대화를 시작할 스페이스가 없습니다.';

  @override
  String get navConversations => '스페이스';

  @override
  String get microphonePermissionDenied => '마이크 권한이 거부되었습니다.';

  @override
  String minutesAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count분 전',
      one: '1분 전',
    );
    return '$_temp0';
  }

  @override
  String get modelLabel => '모델';

  @override
  String get modified => '수정됨';

  @override
  String monthsAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count개월 전',
      one: '1개월 전',
    );
    return '$_temp0';
  }

  @override
  String get moreLabel => '더 보기';

  @override
  String get mozillaUserAgent => 'Mozilla/5.0 …';

  @override
  String get name => '이름';

  @override
  String get nameAndUrlRequired => '이름과 URL이 필요합니다';

  @override
  String get nameLabel => '이름';

  @override
  String nativeSandboxAvailable(String platform) {
    return '$platform에서 네이티브 샌드박스를 사용할 수 있습니다.';
  }

  @override
  String get nativeSandboxNeedsInstall => '네이티브 샌드박스 설치 필요';

  @override
  String get navObservability => '옵저버빌리티';

  @override
  String get navSettings => '설정';

  @override
  String get exitSettings => '설정 나가기';

  @override
  String networkBlockCount(int count) {
    return '네트워크 차단 $count개';
  }

  @override
  String get neutral => '중립';

  @override
  String get newCommitsPushed => '새 커밋이 푸시되었습니다 — 클릭해 diff를 다시 불러오세요';

  @override
  String get newsfeed => '뉴스피드';

  @override
  String get newsfeedLabel => '뉴스피드';

  @override
  String get newsfeedSettingsDescription => '구독 중인 피드와 리더 환경설정을 관리합니다.';

  @override
  String get newsfeedSettingsTitle => '뉴스피드 설정';

  @override
  String get nextMatch => '다음 일치 (↵)';

  @override
  String get noActiveWorkspace => '활성 워크스페이스나 리포지토리가 선택되지 않았습니다.';

  @override
  String get noActiveWorkspaceCreate => '활성 워크스페이스 없음';

  @override
  String get noActiveWorkspaceGithub => 'GitHub 리포지토리가 있는 활성 워크스페이스가 없습니다.';

  @override
  String get noArticlesYet => '아직 아티클이 없습니다';

  @override
  String get noArticlesYetBody => '피드의 아티클이 여기에 나타납니다.';

  @override
  String get noExecutionLogsYet => '아직 실행 로그가 없습니다';

  @override
  String get noFacts => '아직 팩트가 없습니다';

  @override
  String get noFeedsYet => '아직 피드가 없습니다';

  @override
  String get noFileAnchor => '파일 앵커가 없어 인라인 댓글을 달 수 없습니다.';

  @override
  String get noFileChangesInScope => '이 범위에 변경된 파일이 없습니다';

  @override
  String get noGifsFound => 'GIF를 찾을 수 없습니다';

  @override
  String get noInputDevicesDetected => '입력 기기가 감지되지 않았습니다 — 시스템 기본값을 사용합니다.';

  @override
  String get noMatchingFiles => '일치하는 파일 없음';

  @override
  String get noMatchingGoogleFonts => '일치하는 Google 글꼴이 없습니다.';

  @override
  String get noMemoryData => '아직 메모리 데이터가 없습니다';

  @override
  String get noMessagesYet => '아직 메시지가 없습니다';

  @override
  String get noOpenPullRequests => '열린 풀 리퀘스트가 없습니다';

  @override
  String get noPolicies => '아직 정책이 없습니다';

  @override
  String get noReposInWorkspaceYet => '이 워크스페이스에는 아직 리포지토리가 없습니다';

  @override
  String get noRunnersDetected => '아직 감지된 러너가 없습니다. 새로 고침해 다시 스캔하세요.';

  @override
  String get noSavedArticles => '저장된 아티클 없음';

  @override
  String get noSavedArticlesBody => '저장한 아티클이 여기에 나타납니다.';

  @override
  String get noSystemFonts => '감지된 시스템 글꼴이 없습니다.';

  @override
  String get noWorkingMemory => '아직 작업 메모리 노트가 없습니다.';

  @override
  String get notAvailable => '사용할 수 없음';

  @override
  String get notConfiguredLabel => '구성되지 않았습니다.';

  @override
  String get notFoundLabel => '찾을 수 없음';

  @override
  String get notes => '노트';

  @override
  String get notificationAgentFinished => '에이전트 완료';

  @override
  String get notificationPrMentioned => '풀 리퀘스트에서 멘션됨';

  @override
  String get notificationNewMessages => '새 메시지';

  @override
  String get notificationPrMerged => 'PR 병합됨';

  @override
  String get notificationPrPublished => 'PR 게시됨';

  @override
  String get notificationReviewRequested => '리뷰 요청됨';

  @override
  String get notifications => '알림';

  @override
  String get notifyAgentRunCompleted => '에이전트가 실행을 완료하면 알립니다.';

  @override
  String get notifyPrMentioned => '풀 리퀘스트에서 멘션되면 알립니다.';

  @override
  String get notifyNewMessages => '스페이스에서 멘션되면 알립니다.';

  @override
  String get notifyPrMerged => '풀 리퀘스트가 병합되면 알립니다.';

  @override
  String get notifyPrPublished => '에이전트가 풀 리퀘스트를 게시하면 알립니다.';

  @override
  String get notifyReviewRequested => '풀 리퀘스트에 내 리뷰가 요청되면 알립니다.';

  @override
  String get notificationReviewStale => '리뷰 오래됨';

  @override
  String get notifyReviewStale => '이미 리뷰한 풀 리퀘스트에 새 커밋이 반영될 때';

  @override
  String get notificationPrMergeReadiness => '병합 가능';

  @override
  String get notifyPrMergeReadiness => '내가 만든 풀 리퀘스트가 병합 가능해지거나 불가능해지면 알립니다.';

  @override
  String get notificationPrReviewDecision => '리뷰 결정';

  @override
  String get notifyPrReviewDecision => '리뷰어가 승인하거나 변경을 요청하거나 승인이 해제되면 알립니다.';

  @override
  String get notificationPrChecksStatus => '검사';

  @override
  String get notifyPrChecksStatus => '내가 만든 풀 리퀘스트에서 CI가 실패하거나 복구되면 알립니다.';

  @override
  String get notificationPrThreadActivity => '리뷰 스레드';

  @override
  String get notifyPrThreadActivity => '내가 참여한 스레드에 답글이 달리거나 해결되면 알립니다.';

  @override
  String get notificationPrReminder => '풀 리퀘스트 알림';

  @override
  String get notifyPrReminder => '풀 리퀘스트에 설정한 알림 시간이 되면 알려줍니다.';

  @override
  String notificationPrReminderDue(String repo, int number) {
    return '알림: $repo#$number';
  }

  @override
  String get notificationPrReadyToMerge => '병합 가능';

  @override
  String notificationPrReadyToMergeBody(String prTitle) {
    return '$prTitle이(가) 병합 준비를 마쳤습니다.';
  }

  @override
  String get notificationPrMergeBlocked => '더 이상 병합 불가';

  @override
  String notificationPrMergeBlockedBodyConflicts(String prTitle) {
    return '$prTitle이(가) 베이스 브랜치와 충돌합니다.';
  }

  @override
  String notificationPrMergeBlockedBodyBehind(String prTitle) {
    return '$prTitle이(가) 베이스 브랜치보다 뒤처져 있습니다.';
  }

  @override
  String notificationPrMergeBlockedBodyReviews(String prTitle) {
    return '$prTitle이(가) 필수 리뷰를 기다리고 있습니다.';
  }

  @override
  String notificationPrMergeBlockedBodyChanges(String prTitle) {
    return '리뷰어가 $prTitle에 변경을 요청했습니다.';
  }

  @override
  String notificationPrMergeBlockedBodyChecks(String prTitle) {
    return '$prTitle의 검사가 실패했습니다.';
  }

  @override
  String notificationPrMergeBlockedBodyOther(String prTitle) {
    return '$prTitle을(를) 더 이상 병합할 수 없습니다.';
  }

  @override
  String get notificationPrApproved => '풀 리퀘스트 승인됨';

  @override
  String notificationPrApprovedBodyBy(String login, String prTitle) {
    return '$login이(가) $prTitle을(를) 승인했습니다';
  }

  @override
  String notificationPrApprovedBody(String prTitle) {
    return '$prTitle이(가) 승인되었습니다';
  }

  @override
  String notificationPrReviewersRemaining(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '리뷰어 $count명이 아직 응답하지 않았습니다',
      one: '리뷰어 1명이 아직 응답하지 않았습니다',
      zero: '응답할 리뷰어가 없습니다',
    );
    return '$_temp0';
  }

  @override
  String get notificationPrChangesRequested => '변경 요청됨';

  @override
  String notificationPrChangesRequestedBodyBy(String login, String prTitle) {
    return '$login이(가) $prTitle에 변경을 요청했습니다';
  }

  @override
  String notificationPrChangesRequestedBody(String prTitle) {
    return '$prTitle에 변경이 요청되었습니다';
  }

  @override
  String get notificationPrReviewDismissed => '승인 해제됨';

  @override
  String notificationPrReviewDismissedBody(String prTitle) {
    return '$prTitle에 다시 리뷰가 필요합니다.';
  }

  @override
  String get notificationPrChecksFailed => '검사 실패';

  @override
  String notificationPrChecksFailedBody(String checkName, String prTitle) {
    return '$prTitle에서 $checkName이(가) 실패했습니다';
  }

  @override
  String notificationPrChecksFailedBodyUnnamed(String prTitle) {
    return '$prTitle의 검사가 실패하고 있습니다';
  }

  @override
  String get notificationPrChecksRecovered => '검사 통과';

  @override
  String notificationPrChecksRecoveredBody(String prTitle) {
    return '$prTitle이(가) 다시 통과했습니다.';
  }

  @override
  String notificationPrMentionedInCommentBody(String login, String location) {
    return '$login이(가) $location에서 나를 멘션했습니다';
  }

  @override
  String get notificationPrThreadReplied => '새 답글';

  @override
  String notificationPrThreadRepliedBody(String login, String location) {
    return '$login이(가) $location에 답글을 달았습니다';
  }

  @override
  String get notificationPrThreadResolved => '스레드 해결됨';

  @override
  String notificationPrThreadResolvedBody(String location) {
    return '$location의 내 스레드가 해결되었습니다.';
  }

  @override
  String notificationPrThreadResolvedBodyInPr(
    String location,
    String pullRequest,
  ) {
    return '풀 리퀘스트 $pullRequest의 $location에 있는 내 스레드가 해결되었습니다.';
  }

  @override
  String get notificationGroupAgents => '에이전트';

  @override
  String get notificationGroupPullRequests => '풀 리퀘스트';

  @override
  String get notificationGroupMessages => '메시지';

  @override
  String get notificationGroupTickets => '티켓';

  @override
  String get notificationGroupCalendar => '캘린더';

  @override
  String get notificationGroupMachines => '머신';

  @override
  String get notificationSectionSound => '소리';

  @override
  String get notificationSectionSchedule => '일정';

  @override
  String get notificationSectionEvents => '이벤트';

  @override
  String get notificationsMutedRepos => '음소거된 리포지토리';

  @override
  String notificationsMutedReposCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '리포지토리 $count개 음소거됨',
      one: '리포지토리 1개 음소거됨',
      zero: '음소거된 리포지토리 없음',
    );
    return '$_temp0';
  }

  @override
  String get notificationsMuteRepo => '이 리포지토리 음소거';

  @override
  String get onboardingLinuxDescription =>
      'Control Center는 Linux 컨테이너를 사용해 에이전트 실행을 격리할 수 있습니다.';

  @override
  String get onboardingMacosDescription =>
      'Control Center는 macOS에서 네이티브 샌드박스를 사용해 에이전트 실행을 격리합니다.';

  @override
  String get onboardingUnsupportedDescription =>
      '이 플랫폼에서는 샌드박스를 사용할 수 없습니다. 에이전트 실행은 격리 없이 이루어집니다.';

  @override
  String get openArticlesInApp => '앱에서 아티클 열기';

  @override
  String get openInBrowser => '브라우저에서 열기';

  @override
  String get openedInYourBrowser => '브라우저에서 열었습니다.';

  @override
  String get openLabel => '열기';

  @override
  String get openOnGithub => 'GitHub에서 열기';

  @override
  String get openStatus => '열림';

  @override
  String get otherLabel => '기타';

  @override
  String get ownerOrganization => '소유자 / 조직';

  @override
  String get p0 => 'P0';

  @override
  String get p1 => 'P1';

  @override
  String get p2 => 'P2';

  @override
  String get p3 => 'P3';

  @override
  String get passed => '통과';

  @override
  String get pasteValueHere => '여기에 값을 붙여넣으세요';

  @override
  String get policies => '정책';

  @override
  String get policiesHint => '에이전트가 팩트를 승격하면 정책이 여기에 나타납니다.';

  @override
  String get policy => '정책';

  @override
  String get popular => '인기';

  @override
  String get port => '포트';

  @override
  String get postingEllipsis => '게시하는 중…';

  @override
  String get prCommits => '커밋';

  @override
  String get prMergedBody => '풀 리퀘스트가 병합되었습니다';

  @override
  String get prMoreActions => '추가 작업';

  @override
  String get prMenuOpenIn => '다음에서 열기';

  @override
  String get prMenuCopyPrompt => '프롬프트로';

  @override
  String get prMenuCopyNumber => '풀 리퀘스트 번호';

  @override
  String get prMenuCopyAppLink => '앱 링크';

  @override
  String get prMenuCopyTitleLink => '제목을 Markdown 링크로';

  @override
  String get prMenuCopyBranch => '브랜치 이름';

  @override
  String get prMenuCopyCheckout => '체크아웃 명령';

  @override
  String prMenuCopyForgeUrl(String forge) {
    return '$forge URL';
  }

  @override
  String get prMenuRemindMe => '알림 설정';

  @override
  String prReminderFieldHint(String clock, String days, String weeks) {
    return '예: $clock, $days, $weeks…';
  }

  @override
  String get prReminderInAnHour => '1시간 뒤';

  @override
  String get prReminderInThreeHours => '3시간 뒤';

  @override
  String get prReminderTomorrow => '내일';

  @override
  String get prReminderNextWeek => '다음 주';

  @override
  String get prReminderNextMonth => '한 달 뒤';

  @override
  String prReminderAt(String time) {
    return '$time에 알림';
  }

  @override
  String prReminderUnparsed(String clock, String days) {
    return '$clock 또는 $days처럼 시간을 입력하세요';
  }

  @override
  String get prReminderExampleClock => '16:00';

  @override
  String get prReminderExampleDays => '2일';

  @override
  String get prReminderExampleWeeks => '5주 후';

  @override
  String get prReminderInputRelativeMarkers => 'in|후|뒤';

  @override
  String get prReminderInputMinutes => 'm|min|mins|minute|minutes|분';

  @override
  String get prReminderInputHours => 'h|hr|hrs|hour|hours|시간';

  @override
  String get prReminderInputDays => 'd|day|days|일|날';

  @override
  String get prReminderInputWeeks => 'w|wk|wks|week|weeks|주|주일';

  @override
  String get prReminderInputMonths => 'mo|mos|month|months|개월|달';

  @override
  String get prReminderInputOne => 'a|an|one|한';

  @override
  String get prReminderInputToday => 'today|오늘';

  @override
  String get prReminderInputTomorrow => 'tomorrow|tmrw|tmr|내일';

  @override
  String get prReminderInputNextWeek => 'next week|다음 주|다음주';

  @override
  String get prReminderInputWeekdayLeadIns => 'next|on|다음';

  @override
  String get prReminderInputAt => '-';

  @override
  String get prReminderInputClockMarkers => '시|시에';

  @override
  String get prReminderInputNoon => 'noon|midday|정오';

  @override
  String get prReminderInputMidnight => 'midnight|자정';

  @override
  String get prReminderInputMorning => 'morning|in the morning|아침|아침에';

  @override
  String get prReminderInputAfternoon => 'afternoon|in the afternoon|낮|낮에';

  @override
  String get prReminderInputEvening =>
      'evening|in the evening|tonight|저녁|저녁에|오늘 밤';

  @override
  String prReminderSetFor(String time) {
    return '$time에 알림 설정됨';
  }

  @override
  String get prReminderCancel => '알림 취소';

  @override
  String get prReminderCancelled => '알림이 취소되었습니다';

  @override
  String prReminderFailed(String error) {
    return '알림을 저장하지 못했습니다: $error';
  }

  @override
  String get prTitle => 'PR 제목';

  @override
  String get reviewCommentHint => '그냥 승인을 클릭하거나, 마음이 내키면 댓글이나 리액션을 남겨 보세요…';

  @override
  String get nothingToPreview => '미리 볼 항목이 없습니다';

  @override
  String get previousMatch => '이전 일치 (⇧↵)';

  @override
  String get priorityReviewsDescription => '우선 리뷰와 리포지토리 개요입니다.';

  @override
  String get prsCreated => '생성된 PR';

  @override
  String get prsMerged => '병합된 PR';

  @override
  String get publishToGithub => 'GitHub에 게시';

  @override
  String get published => '게시됨';

  @override
  String get pullRequestApproved => '풀 리퀘스트 승인됨';

  @override
  String get pullRequests => '풀 리퀘스트';

  @override
  String get questionLabel => '질문';

  @override
  String get queued => '대기 중';

  @override
  String get react => '리액션';

  @override
  String get readerPreferences => '리더 환경설정';

  @override
  String get reasoningEffort => '추론 강도';

  @override
  String get recommendLabel => '추천';

  @override
  String recordingFromDevice(String device) {
    return '$device에서 녹음 중입니다.';
  }

  @override
  String get redownload => '다시 다운로드';

  @override
  String get redownloadEmbeddingModel => '임베딩 모델을 다시 다운로드할까요?';

  @override
  String get redownloadVoiceModel => '음성 모델을 다시 다운로드할까요?';

  @override
  String get refinePlan => '계획 다듬기';

  @override
  String get refresh => '새로 고침';

  @override
  String get refreshAll => '모두 새로 고침';

  @override
  String get refreshAllFeeds => '모든 피드 새로 고침';

  @override
  String get reject => '거절';

  @override
  String get rejected => '거절됨';

  @override
  String get reload => '다시 불러오기';

  @override
  String get remove => '제거';

  @override
  String get removeBookmark => '북마크 제거';

  @override
  String get removeEmbeddingModel => '임베딩 모델을 제거할까요?';

  @override
  String get removeLogo => '로고 제거';

  @override
  String get removeRepoFromWorkspace => '워크스페이스에서 리포지토리를 제거할까요?';

  @override
  String get removeVoiceModel => '음성 모델을 제거할까요?';

  @override
  String get removed => '제거됨';

  @override
  String get renamed => '이름 변경됨';

  @override
  String get reopen => '다시 열기';

  @override
  String get resolve => '해결';

  @override
  String get replyEllipsis => '답글…';

  @override
  String repoRemovedFromWorkspace(String name) {
    return '$name이(가) 이 워크스페이스에서 제거됩니다. 디스크의 로컬 파일은 변경되지 않습니다.';
  }

  @override
  String get repoNoAccessBadge => '접근 불가';

  @override
  String reposCount(int count) {
    return '리포지토리 ($count)';
  }

  @override
  String get reposDescription => '이 워크스페이스가 대상으로 하는 로컬 체크아웃입니다.';

  @override
  String get repositories => '리포지토리';

  @override
  String repositoriesAddFailed(int count, String error) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '리포지토리 $count개',
      one: '리포지토리 1개',
    );
    return '$_temp0를 추가할 수 없습니다: $error';
  }

  @override
  String repositoriesAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '리포지토리 $count개가 추가되었습니다',
      one: '리포지토리가 추가되었습니다',
    );
    return '$_temp0';
  }

  @override
  String get repositoriesSettings => '리포지토리 설정';

  @override
  String get repositoryName => '리포지토리 이름';

  @override
  String get requestChanges => '변경 요청';

  @override
  String get requested => '요청됨';

  @override
  String get requestedChanges => '변경 요청함';

  @override
  String get requirements => '요구 사항';

  @override
  String get reset => '초기화';

  @override
  String get resolved => '해결됨';

  @override
  String get enclosedTerminalTitle => '격리된 터미널';

  @override
  String get enclosedTerminalStart => '셸 열기';

  @override
  String get enclosedTerminalStartHint =>
      '이 셸은 이 대화의 일회용 VM 안에서 실행됩니다. 앱이 시작될 때가 아니라 열 때 부팅됩니다.';

  @override
  String get terminalStreamReconnecting => '스트림 중단됨 — 다시 연결하는 중…';

  @override
  String get terminalStreamError => '스트림 오류:';

  @override
  String get terminalShellExited => '셸 종료됨';

  @override
  String get restartShell => '셸 다시 시작';

  @override
  String get retry => '재시도';

  @override
  String get review => '리뷰';

  @override
  String get reviewedByMe => '내가 리뷰함';

  @override
  String get reviewers => '리뷰어';

  @override
  String get roleLabel => '역할';

  @override
  String get ruleHint => '정책 규칙 (마크다운 지원)';

  @override
  String get ruleLabel => '규칙';

  @override
  String get running => '실행 중';

  @override
  String get runningLabel => '실행 중';

  @override
  String get runs => '실행';

  @override
  String get sandboxBackendNativeLabel => '네이티브 샌드박스';

  @override
  String get sandboxBackendMicrovmLabel => '격리 VM';

  @override
  String get sandboxBackendNoneLabel => '격리 없음';

  @override
  String get sandboxLinuxInstall =>
      'Linux/WSL2의 네이티브 샌드박스는 bubblewrap을 사용합니다. 다음 명령으로 설치하세요:\\n\\n  sudo apt-get install bubblewrap socat ripgrep   # Debian/Ubuntu\\n  sudo dnf install bubblewrap socat ripgrep       # Fedora/RHEL\\n  sudo pacman -S bubblewrap socat ripgrep         # Arch';

  @override
  String get sandboxMacosBuiltIn =>
      'macOS의 네이티브 샌드박스는 기본 제공되며 Apple Seatbelt(`sandbox-exec`)를 사용합니다. 설치가 필요하지 않습니다.';

  @override
  String get sandboxUnsupported =>
      '이 플랫폼에서는 아직 네이티브 샌드박스를 지원하지 않습니다. \"격리 없음\"으로 대체됩니다.';

  @override
  String get sandboxingDisabledDescription =>
      '에이전트가 호스트에서 전체 환경으로 바로 실행됩니다. 권장하지 않습니다.';

  @override
  String sandboxingEnabledDescription(String backend) {
    return '모든 에이전트 호출이 $backend을(를) 통해 전달됩니다.';
  }

  @override
  String get save => '저장';

  @override
  String get saveChanges => '변경 사항 저장';

  @override
  String get adapterArguments => '추가 인수';

  @override
  String get adapterArgumentsHint => '추가 CLI 플래그(예: --yolo)';

  @override
  String get addVariable => '변수 추가';

  @override
  String get environmentVariables => '환경 변수';

  @override
  String get environmentVariablesDescription =>
      '이 어댑터에 전달되는 사용자 지정 환경 변수입니다(예: API 키). 키체인에 저장됩니다.';

  @override
  String get variableKey => '키';

  @override
  String get variableValue => '값';

  @override
  String get savingEllipsis => '저장 중…';

  @override
  String get scopeDiffToCommits => 'diff를 커밋 범위로 제한 — Shift-클릭으로 범위 지정';

  @override
  String get noPrsMatchSearch => '일치하는 풀 리퀘스트가 없습니다';

  @override
  String get searchFactsHint => '팩트 검색...';

  @override
  String get searchFonts => '글꼴 검색…';

  @override
  String get searchGifs => 'GIF 검색';

  @override
  String get searchGifsHint => 'KLIPY 검색';

  @override
  String get searchInDiffHint => 'diff에서 검색…';

  @override
  String get searchPlaceholder => '검색…';

  @override
  String get searching => '검색 중…';

  @override
  String secondsAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count초 전',
      one: '1초 전',
    );
    return '$_temp0';
  }

  @override
  String get selectConversation => '대화 선택';

  @override
  String get selectLabel => '선택';

  @override
  String get semanticSearch => '시맨틱 검색';

  @override
  String get send => '보내기';

  @override
  String get sendFirstMessage => '첫 메시지 보내기';

  @override
  String get sendMessage => '메시지 보내기';

  @override
  String setGithubLinkDescription(String name) {
    return '$name의 GitHub 소유자와 저장소 이름을 설정하세요. 마크다운에서 #123과 같은 PR 및 이슈 참조를 해석하는 데 사용됩니다.';
  }

  @override
  String get setLabel => '지정';

  @override
  String get settingsLabel => '설정';

  @override
  String get settingsLanguage => '언어';

  @override
  String get settingsLanguageDescription => '앱 언어를 선택하세요.';

  @override
  String get showNativeNotifications => '이벤트에 대해 시스템 알림을 표시합니다.';

  @override
  String get signedIn => '로그인했습니다.';

  @override
  String signedInAs(String username) {
    return '$username(으)로 로그인했습니다.';
  }

  @override
  String get skillNameRequired => '스킬 이름은 필수입니다.';

  @override
  String skillSaved(String name) {
    return '스킬 \"$name\"을(를) 저장했습니다.';
  }

  @override
  String get skillsSourcesTab => '소스';

  @override
  String get skillsGroupWorkspace => '워크스페이스';

  @override
  String get skillsGroupRepositories => '리포지토리';

  @override
  String skillsRepoSkillReadOnly(String repo) {
    return '이 스킬은 $repo에 포함되어 있어 변경도 거기서 합니다. 이 워크스페이스의 모든 실행이 사용할 수 있습니다.';
  }

  @override
  String get skillSourcesDisclaimer =>
      '추가한 GitHub 저장소에서 스킬을 설치합니다. 저장소 메타데이터는 신뢰할 수 없습니다. 실제 안전 신호는 안티바이러스 검사입니다.';

  @override
  String get skillSourcesEmpty => '스킬 저장소가 없습니다';

  @override
  String get skillSourcesEmptyHint => 'GitHub 저장소를 추가하면 스킬을 둘러볼 수 있습니다.';

  @override
  String get skillSourceAdd => '저장소 추가';

  @override
  String get skillSourceAddTitle => '스킬 저장소 추가';

  @override
  String get skillSourceAddHint => 'https://github.com/owner/repo';

  @override
  String get skillSourceInvalidUrl =>
      'GitHub 저장소 URL을 입력하세요 (https://github.com/owner/repo).';

  @override
  String skillSourceAdded(String repo) {
    return '$repo 저장소를 추가했습니다.';
  }

  @override
  String skillSourceAlreadyAdded(String repo) {
    return '$repo 저장소는 이미 추가되어 있습니다.';
  }

  @override
  String skillSourceRemoved(String repo) {
    return '$repo 저장소를 제거했습니다.';
  }

  @override
  String get skillSourceRemove => '제거';

  @override
  String skillSourceRemoveConfirmTitle(String repo) {
    return '$repo을(를) 제거할까요?';
  }

  @override
  String get skillSourceRemoveConfirmBody =>
      '설치된 스킬은 그대로 유지됩니다. 저장소 목록만 제거됩니다.';

  @override
  String get skillSourceNoSkills =>
      '이 저장소에서 스킬을 찾지 못했습니다 (스킬은 SKILL.md가 있는 디렉터리입니다).';

  @override
  String get skillSourceRefresh => '새로고침';

  @override
  String get skillSourceInstalledBadge => '설치됨';

  @override
  String get skillSourceUpdateBadge => '업데이트 있음';

  @override
  String get skillSourceSlugTaken => '이미 사용 중인 이름';

  @override
  String skillSourceFilesCount(num count) {
    return '$count개 파일';
  }

  @override
  String get skillSourceReadme => 'README';

  @override
  String get skillSourceNoReadme => '이 스킬에는 README가 없습니다.';

  @override
  String get skillSourceNoMatches => '필터와 일치하는 스킬이 없습니다.';

  @override
  String get skillUpdateAction => '업데이트';

  @override
  String get skillUninstallAction => '설치 해제';

  @override
  String skillUninstallConfirmTitle(String slug) {
    return '\"$slug\"을(를) 설치 해제할까요?';
  }

  @override
  String skillUninstalled(String slug) {
    return '\"$slug\" 스킬을 설치 해제했습니다.';
  }

  @override
  String get skillFindingLine => '줄';

  @override
  String get skillInstallAnywayOverride => '위험을 이해했습니다. 그래도 설치';

  @override
  String skillInstalled(String slug) {
    return '\"$slug\" 스킬을 설치했습니다.';
  }

  @override
  String get skillPreviewCapabilities => '기능';

  @override
  String get skillPreviewFindings => '발견 항목';

  @override
  String get skillPreviewGuardedActions => '보호된 작업';

  @override
  String get skillPreviewLlmReviewed => 'LLM 검토됨';

  @override
  String get skillPreviewNoCapabilities => '선언된 기능이 없습니다.';

  @override
  String get skillPreviewNoFindings => '발견 항목이 없습니다.';

  @override
  String get skillPreviewScanning => '스킬을 검사하는 중…';

  @override
  String get skillPreviewVerdictLabel => '검사 판정';

  @override
  String get skillPreviewVerdictPass => '통과';

  @override
  String get skillPreviewVerdictQuarantine => '격리됨';

  @override
  String get skillPreviewVerdictWarn => '경고';

  @override
  String get skillQuarantineWarning =>
      '검사기가 이 스킬을 격리했습니다. 설치하면 이 컴퓨터에서 코드가 실행됩니다. 출처를 신뢰하고 발견 항목을 검토한 경우에만 계속하세요.';

  @override
  String get skillNotScanned => '미검사';

  @override
  String get skillOriginGithub => 'GitHub';

  @override
  String get skillOriginManual => '수동';

  @override
  String get skillOriginRuntimeLocal => '런타임 로컬';

  @override
  String get skillRulesStale => '검사 오래됨';

  @override
  String get skillSaveAnywayOverride => '위험을 이해했습니다. 그래도 저장';

  @override
  String get skillSaveBlockedBody => '아무것도 기록되기 전에 콘텐츠가 차단되었습니다.';

  @override
  String get skillSaveBlockedTitle => '검사 게이트가 저장을 차단함';

  @override
  String get skillScanAction => '검사';

  @override
  String get skillScanAll => '모두 검사';

  @override
  String skillScanAllSummary(int pass, int warn, int quarantine) {
    return '$pass 통과 · $warn 경고 · $quarantine 격리';
  }

  @override
  String get skillStateDrifted => '설치 이후 수정됨';

  @override
  String get skillStateUnmanaged => '관리되지 않음';

  @override
  String get skillSeverityBlocked => '차단됨';

  @override
  String get skillSeverityWarn => '경고';

  @override
  String get skillsInstalledTab => '설치됨';

  @override
  String get skills => '스킬';

  @override
  String get skipAcceptRisk => '건너뛰기 — 위험을 감수합니다';

  @override
  String get skipForNow => '지금은 건너뛰기';

  @override
  String get skipSandboxing => '샌드박싱 건너뛰기';

  @override
  String get skipSandboxingDialogContent =>
      '샌드박싱을 건너뛰시겠어요? 에이전트가 격리 없이 시스템에서 코드를 실행할 수 있습니다.';

  @override
  String get somethingWentWrong => '문제가 발생했습니다';

  @override
  String sourceCount(int count) {
    return '소스 $count개';
  }

  @override
  String sourceCountPlural(int count) {
    return '소스 $count개';
  }

  @override
  String get splitDiff => '분할(나란히) diff';

  @override
  String get startLabel => '시작';

  @override
  String get startOnAppLaunch => '앱 실행 시 시작';

  @override
  String get statusLabel => '상태';

  @override
  String get onboardingStepConnect => '연결';

  @override
  String get onboardingStepWorkspace => '워크스페이스';

  @override
  String get onboardingStepSandbox => '샌드박스';

  @override
  String get onboardingStepVoice => '음성';

  @override
  String get stop => '중지';

  @override
  String get stopped => '중지됨';

  @override
  String get success => '성공';

  @override
  String get successLabel => '성공';

  @override
  String get suggestion => '제안';

  @override
  String get suggestLabel => '제안';

  @override
  String get superseded => '대체됨';

  @override
  String get systemDefault => '시스템 기본값';

  @override
  String get systemFonts => '시스템 글꼴';

  @override
  String get systemPrompt => '시스템 프롬프트';

  @override
  String get talkToControlCenter => 'Control Center에 말해 보세요.';

  @override
  String get taskMentionSection => '작업';

  @override
  String get testLabel => '테스트';

  @override
  String get theme => '테마';

  @override
  String get themeDark => '다크';

  @override
  String get themeLight => '라이트';

  @override
  String get themeSystem => '시스템';

  @override
  String get thisCannotBeUndone => '이 작업은 되돌릴 수 없습니다.';

  @override
  String get ticketLabel => '티켓';

  @override
  String get titleLabel => '제목';

  @override
  String get todayLabel => '오늘';

  @override
  String get topic => '주제';

  @override
  String get topicHint => '예: Tech Stack, Design System';

  @override
  String get totalRuns => '총 실행 횟수';

  @override
  String trackingParamsCount(int count) {
    return '추적 파라미터 $count개';
  }

  @override
  String get typeCommandOrSearch => '명령어를 입력하거나 검색하세요…';

  @override
  String get typography => '타이포그래피';

  @override
  String get unavailable => '사용할 수 없음';

  @override
  String get unifiedDiff => '통합 diff';

  @override
  String get unknownAuthor => '알 수 없음';

  @override
  String get updateLabel => '업데이트';

  @override
  String get updateToken => '토큰 업데이트';

  @override
  String updatedDaysAgo(int count) {
    return '$count일 전에 업데이트됨';
  }

  @override
  String updatedHoursAgo(int count) {
    return '$count시간 전에 업데이트됨';
  }

  @override
  String get updatedJustNow => '방금 업데이트됨';

  @override
  String updatedMinutesAgo(int count) {
    return '$count분 전에 업데이트됨';
  }

  @override
  String get useSandbox => '샌드박스 사용';

  @override
  String get userAgent => 'User-Agent';

  @override
  String get userAgentDescription =>
      '비워 두면 앱 기본 User-Agent를 사용합니다. 일부 사이트는 브라우저가 아닌 User-Agent를 차단합니다.';

  @override
  String get usingSystemDefaultMicrophone => '시스템 기본 마이크를 사용합니다.';

  @override
  String get viewLabel => '보기';

  @override
  String get viewLogs => '로그 보기';

  @override
  String voiceInstallFailed(String error) {
    return '설치 실패: $error';
  }

  @override
  String get voiceModelNotInstalled =>
      '설치되지 않았습니다. 약 200MB를 한 번 다운로드하며, 이후에는 기기에서만 실행됩니다.';

  @override
  String get voiceModelNotInstalledLabel => '음성 모델이 설치되지 않았습니다.';

  @override
  String get voiceRedownloadBody =>
      '기존 모델 파일을 삭제한 뒤 약 200MB 아카이브를 다시 다운로드합니다. 다운로드가 끝날 때까지 음성 받아쓰기를 사용할 수 없습니다.';

  @override
  String get voiceRemoveBody => '다시 설치할 때까지 음성 받아쓰기가 꺼집니다. 언제든지 다시 설치할 수 있습니다.';

  @override
  String get voiceTranscription => '음성 받아쓰기';

  @override
  String get weakIsolationDescription => '약한 격리 - 네임스페이스 경계만 적용되며 커널 경계는 없습니다.';

  @override
  String get whenOffServerStaysStopped => '끄면 직접 시작할 때까지 서버가 중지된 상태로 유지됩니다.';

  @override
  String get speechModel => '음성 모델';

  @override
  String get speechModelHint => '회의 받아쓰기와 작성기 마이크에 사용됩니다.';

  @override
  String get voiceModelInstalled => '설치됨. 회의 받아쓰기와 작성기 마이크 버튼을 구동합니다.';

  @override
  String get meetingMicSilentWarning =>
      '마이크가 음소거된 것 같습니다. 다른 사람은 말하고 있지만 마이크에 아무 소리도 들어오지 않습니다.';

  @override
  String get meetingSummaryPrivacyNotice =>
      '녹음과 받아쓰기는 이 기기에 남습니다. 요약은 에이전트가 작성하므로, 클라우드 모델을 쓰면 받아쓰기와 노트가 해당 제공업체로 전송됩니다.';

  @override
  String get meetingTemplates => '회의 노트 템플릿';

  @override
  String get meetingTemplatesHint =>
      '회의 유형에 맞게 AI 요약 형태를 지정합니다. 활성 템플릿은 새 요약과 다시 실행한 요약에 적용됩니다.';

  @override
  String get meetingTemplateActive => '활성 템플릿';

  @override
  String get meetingTemplateAdd => '템플릿 추가';

  @override
  String get meetingTemplateNewTitle => '새 템플릿';

  @override
  String get meetingTemplateEditTitle => '템플릿 편집';

  @override
  String get meetingTemplateNameLabel => '이름';

  @override
  String get meetingTemplateNameHint => '예: 스프린트 리뷰';

  @override
  String get meetingTemplateInstructionsLabel => '지시';

  @override
  String get meetingTemplateInstructionsHint => 'AI가 이 노트를 어떻게 구성하고 강조할까요?';

  @override
  String get agentAssistant => '어시스턴트';

  @override
  String get workingMemory => '워킹 메모리';

  @override
  String get workspaceName => '워크스페이스 이름';

  @override
  String get workspaceScopedSkills => '에이전트에 첨부되는 워크스페이스 범위 스킬 파일입니다.';

  @override
  String get workspaces => '워크스페이스';

  @override
  String get conversationWorkingMemoryHint =>
      '이 대화의 실행들이 턴 사이에 보관하는 메모, 관찰 내용과 계획…';

  @override
  String get writeSkillContent => '여기에 스킬 내용을 작성하세요 (Markdown)…';

  @override
  String yearsAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count년 전',
      one: '1년 전',
    );
    return '$_temp0';
  }

  @override
  String get yesterday => '어제';

  @override
  String get focusModeStart => '집중 세션 시작';

  @override
  String get focusModeConfigTitle => '집중 세션 시작';

  @override
  String get focusModeGoalLabel => '목표';

  @override
  String get focusModeGoalHint => '지금 무엇을 하고 있나요?';

  @override
  String get focusModeDurationLabel => '시간';

  @override
  String get focusModeBlockNotifications => '알림 차단';

  @override
  String get focusModeStartButton => '시작';

  @override
  String get focusModeFloat => '막대로 최소화';

  @override
  String get dismiss => '닫기';

  @override
  String get acceptAndResolve => '수락 및 해결';

  @override
  String reviewFatigueWarning(int minutes) {
    return '$minutes분째 리뷰 중입니다. 연구에 따르면 60분이 넘으면 리뷰 품질이 떨어질 수 있습니다. 휴식을 고려해 보세요.';
  }

  @override
  String get notificationSound => '알림 소리';

  @override
  String get notificationSoundDescription => '알림이 표시될 때 재생되는 소리입니다.';

  @override
  String get notificationSoundNone => '없음';

  @override
  String get notificationSoundPing => 'Ping';

  @override
  String get notificationSoundChime => 'Chime';

  @override
  String get notificationSoundSoftPing => '부드러운 Ping';

  @override
  String get notificationSoundDing => 'Ding';

  @override
  String get notificationSoundBell => '벨';

  @override
  String get notificationSoundDeskBell => '데스크 벨';

  @override
  String get notificationSoundMessageLanded => '메시지 도착';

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
  String get notificationSoundTest => '테스트';

  @override
  String get notificationVolume => '음량';

  @override
  String noPrsByUserInWorkspace(String login) {
    return '이 워크스페이스에 @$login의 PR이 없습니다';
  }

  @override
  String get usersLabel => '사용자';

  @override
  String get mergePullRequest => '풀 리퀘스트 병합';

  @override
  String get forceMergePullRequest => '풀 리퀘스트 강제 병합';

  @override
  String get bypassAndMerge => '우회하고 병합';

  @override
  String get resolveConflicts => '충돌 해결';

  @override
  String get reviewAgain => '다시 리뷰';

  @override
  String get prRailActionsLabel => '풀 리퀘스트 작업';

  @override
  String mergeCommitsWillBeSquashed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '커밋 $count개가 스쿼시됩니다',
      one: '커밋 1개가 스쿼시됩니다',
    );
    return '$_temp0';
  }

  @override
  String mergeBranchesSemantics(String head, String base) {
    return '$head을(를) $base에 병합합니다';
  }

  @override
  String reviewFilesViewedProgress(int viewed, int total) {
    return '파일 $total개 중 $viewed개를 확인했습니다';
  }

  @override
  String get closePullRequest => '풀 리퀘스트 닫기';

  @override
  String get closePullRequestConfirm => '이 풀 리퀘스트를 닫으시겠어요?';

  @override
  String get stackedPullRequests => '스택된 풀 리퀘스트';

  @override
  String partOfStack(int position, int total) {
    return '스택의 일부 ($total개 중 $position)';
  }

  @override
  String get createStack => '스택 만들기';

  @override
  String get createStackDialogTitle => '풀 리퀘스트 스택 만들기';

  @override
  String createStackDialogBody(int count) {
    return '이 $count개의 풀 리퀘스트가 아래에서 위로 스택됩니다:';
  }

  @override
  String get createStackInvalidSelection =>
      '스택을 만들려면 같은 저장소의 풀 리퀘스트를 두 개 이상 선택하세요';

  @override
  String get createStackNotAChain =>
      '선택한 풀 리퀘스트가 체인을 이루지 않습니다. 각 풀 리퀘스트의 베이스 브랜치는 바로 이전 풀 리퀘스트의 헤드 브랜치여야 합니다';

  @override
  String get createStackAlreadyStacked => '선택한 풀 리퀘스트 중 하나 이상이 이미 스택에 있습니다';

  @override
  String get stackCreated => '스택을 만들었습니다';

  @override
  String get stackCreationFailed => '스택을 만들지 못했습니다';

  @override
  String get squashAndMerge => '스쿼시 후 병합';

  @override
  String get createMergeCommit => '병합 커밋 만들기';

  @override
  String get rebaseAndMerge => '리베이스 후 병합';

  @override
  String get mergeMethod => '병합 방법';

  @override
  String get commitTitle => '커밋 제목';

  @override
  String get commitDescription => '커밋 설명';

  @override
  String get pullRequestMerged => '풀 리퀘스트가 병합되었습니다';

  @override
  String get pullRequestClosed => '풀 리퀘스트가 닫혔습니다';

  @override
  String failedToMergePr(String error) {
    return '병합하지 못했습니다: $error';
  }

  @override
  String failedToClosePr(String error) {
    return '닫지 못했습니다: $error';
  }

  @override
  String get markReadyForReview => '리뷰 준비 완료';

  @override
  String get markReadyForReviewConfirm =>
      '이 풀 리퀘스트가 초안에서 해제됩니다. 리뷰어에게 알림이 가고, 필수 검사가 병합을 제한하기 시작하며, 준비된 풀 리퀘스트를 감시하는 자동화가 실행됩니다.';

  @override
  String get convertToDraft => '초안으로 전환';

  @override
  String get convertToDraftConfirm =>
      '이 풀 리퀘스트가 다시 초안이 됩니다. 대기 중인 리뷰 요청은 취소되며, 다시 준비 완료로 표시할 때까지 병합할 수 없습니다.';

  @override
  String get pullRequestMarkedReady => '풀 리퀘스트를 리뷰 준비 완료로 표시했습니다';

  @override
  String get pullRequestConvertedToDraft => '풀 리퀘스트를 초안으로 전환했습니다';

  @override
  String failedToMarkPrReady(String error) {
    return '리뷰 준비 완료로 표시하지 못했습니다: $error';
  }

  @override
  String failedToConvertPrToDraft(String error) {
    return '초안으로 전환하지 못했습니다: $error';
  }

  @override
  String get checksFailing => '검사 실패';

  @override
  String get reviewsPending => '일부 리뷰가 대기 중입니다';

  @override
  String get mergeConflictsWithBase => '이 브랜치에 해결해야 할 충돌이 있습니다';

  @override
  String get branchOutOfDateWithBase => '이 브랜치가 베이스 브랜치보다 오래되었습니다';

  @override
  String get mergeBlockedByBranchProtection => '브랜치 보호가 이 병합을 차단합니다';

  @override
  String get confirm => '확인';

  @override
  String get trustedSitesSectionTitle => '신뢰할 수 있는 사이트';

  @override
  String get trustedSitesEmpty =>
      '신뢰할 수 있는 사이트가 없습니다. 도메인을 추가하면 해당 사이트의 차단이 해제됩니다.';

  @override
  String get addTrustedSite => '신뢰할 수 있는 사이트 추가';

  @override
  String get removeTrustedSite => '제거';

  @override
  String get disableBlockingForThisSite => '이 사이트의 차단 해제';

  @override
  String get enableBlockingForThisSite => '이 사이트의 차단 사용';

  @override
  String get enterDomainHint => '예: example.com';

  @override
  String get invalidDomain => '올바른 도메인을 입력하세요 (예: example.com)';

  @override
  String get pageLoadTimedOut => '페이지 로드 시간이 초과되었습니다. 다시 로드하거나 브라우저에서 여세요.';

  @override
  String get pipelinesScreenTitle => '파이프라인';

  @override
  String get pipelinesScreenSubtitle => '선언적 다단계 에이전트 워크플로';

  @override
  String get pipelinesRunPipeline => '파이프라인 실행';

  @override
  String get pipelineRunLauncherTitle => '파이프라인 실행';

  @override
  String get pipelineRunSubtitle => '파이프라인을 선택한 뒤 입력을 채우고 실행을 시작하세요.';

  @override
  String get pipelineRunNoInputsBadge => '입력 없음';

  @override
  String pipelineRunInputsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '입력 $count개',
      one: '입력 1개',
    );
    return '$_temp0';
  }

  @override
  String get pipelineRunNoInputs => '이 파이프라인에는 입력이 없습니다.';

  @override
  String get pipelineRunSubmit => '파이프라인 실행';

  @override
  String get pipelineRunCouldNotStart => '실행을 시작하지 못했습니다.';

  @override
  String pipelineRunStarted(String name) {
    return '$name을 시작했습니다';
  }

  @override
  String get pipelineRunEmptyTitle => '실행할 수 있는 파이프라인이 없습니다';

  @override
  String get pipelineRunEmptyHint =>
      '파이프라인을 활성화하고 편집기에서 수동 실행을 켜면 여기에서 시작할 수 있습니다.';

  @override
  String get pipelineRunManagePipelines => '파이프라인 관리';

  @override
  String get pipelineRunSettingsConcurrencyTitle => '동시 실행';

  @override
  String get pipelineRunSettingsMaxParallel => '최대 병렬 실행 수';

  @override
  String get pipelineRunSettingsMaxParallelHelp =>
      '비워 두면 제한이 없습니다. 추가 실행은 대기열에서 기다리다가 자리가 나면 시작됩니다.';

  @override
  String get pipelineRunSettingsMaxParallelHint => '제한 없음';

  @override
  String get pipelineRunSettingsMaxParallelInvalid =>
      '1 이상의 정수를 입력하거나, 제한 없음으로 비워 두세요.';

  @override
  String get pipelineRunSettingsCostCap => '실행당 비용 상한';

  @override
  String get pipelineRunSettingsCostCapHint => '상한 없음';

  @override
  String get pipelineRunSettingsCostCapHelp =>
      '달러 단위입니다. 이 값에 도달한 실행은 누군가 상한을 올릴 때까지 보류됩니다. 비워 두면 상한이 없습니다.';

  @override
  String pipelineRunSettingsCostCapInvalid(String ceiling) {
    return '0보다 크고 $ceiling 이하의 금액을 입력하거나 비워 두세요.';
  }

  @override
  String get pipelineRunSettingsInputsTitle => '입력';

  @override
  String get pipelineRunSettingsAddInput => '입력 추가';

  @override
  String get pipelineRunSettingsNoInputs => '아직 입력이 없습니다.';

  @override
  String get pipelineInputEditTitle => '입력 필드';

  @override
  String get pipelineInputKeyLabel => '키';

  @override
  String get pipelineInputKeyHelp => '값을 저장할 상태 키입니다(예: repo_full_name).';

  @override
  String get pipelineInputLabelLabel => '레이블';

  @override
  String get pipelineInputTypeLabel => '유형';

  @override
  String get pipelineInputOptionsLabel => '옵션(쉼표로 구분)';

  @override
  String get pipelineInputDefaultLabel => '기본값';

  @override
  String get pipelineInputPlaceholderLabel => '플레이스홀더';

  @override
  String get pipelineInputHelpLabel => '도움말';

  @override
  String get pipelineInputRequiredLabel => '필수';

  @override
  String get pipelineInputTypeText => '텍스트';

  @override
  String get pipelineInputTypeMultiline => '여러 줄 텍스트';

  @override
  String get pipelineInputTypeNumber => '숫자';

  @override
  String get pipelineInputTypeBoolean => '토글';

  @override
  String get pipelineInputTypeSelect => '선택';

  @override
  String get pipelineRunsEmpty => '아직 파이프라인 실행이 없습니다';

  @override
  String get pipelineRunsEmptyHint => '\'파이프라인 실행\'을 눌러 시작하세요.';

  @override
  String get pipelinesNoSteps => '아직 기록된 단계가 없습니다';

  @override
  String get pipelinesNoActiveWorkspace => '파이프라인을 보려면 워크스페이스를 선택하세요';

  @override
  String pipelinesLoadError(String error) {
    return '파이프라인을 불러오지 못했습니다: $error';
  }

  @override
  String pipelinesRunFailed(String error) {
    return '파이프라인을 시작하지 못했습니다: $error';
  }

  @override
  String get pipelineStatusPending => '대기 중';

  @override
  String get pipelineStatusQueued => '대기열';

  @override
  String get pipelineStatusRunning => '실행 중';

  @override
  String get pipelineStatusSuspended => '일시 중지됨';

  @override
  String get pipelineStatusCompleted => '완료됨';

  @override
  String get pipelineStatusFailed => '실패';

  @override
  String get pipelineStatusCancelled => '취소됨';

  @override
  String get pipelineStatusSkipped => '건너뜀';

  @override
  String pipelineRunStepProgress(int completed, int total) {
    return '$total개 단계 중 $completed개';
  }

  @override
  String get pipelineStepStarted => '시작';

  @override
  String get pipelineStepFinished => '종료';

  @override
  String get pipelineStepDurationLabel => '소요 시간';

  @override
  String get pipelineStepError => '오류';

  @override
  String get pipelineStepInput => '입력';

  @override
  String get pipelineStepOutput => '출력';

  @override
  String get pipelineStepNotExecuted => '아직 실행되지 않음';

  @override
  String pipelineRunFailedAtStep(String step) {
    return '$step에서 실패';
  }

  @override
  String get pipelineRunTriggerManual => '수동';

  @override
  String get pipelineStepSkippedReason => '건너뜀';

  @override
  String get pipelineStepPriorAttempts => '이전 시도';

  @override
  String get pipelineStepAttemptLabel => '시도';

  @override
  String pipelineStepAttemptN(int number) {
    return '시도 $number';
  }

  @override
  String get pipelineStepAttemptInterrupted => '중단됨';

  @override
  String get pipelineRunColumnPipeline => '파이프라인';

  @override
  String get pipelineRunColumnDuration => '소요 시간';

  @override
  String get pipelineRunQueueNext => '다음';

  @override
  String pipelineRunQueuePosition(int position) {
    return '대기열 $position번째';
  }

  @override
  String get pipelineRunColumnStarted => '시작';

  @override
  String pipelineRunRerunAgo(String time) {
    return '재실행 $time';
  }

  @override
  String pipelineRunAttempt(int number) {
    return '시도 $number';
  }

  @override
  String get pipelineRunAttempts => '시도';

  @override
  String pipelineRunAttemptOf(int number, int total) {
    return '시도 $number / $total';
  }

  @override
  String get pipelineRunLatestAttempt => '최신 시도';

  @override
  String pipelineRunFirstStarted(String time) {
    return '최초 시작 $time';
  }

  @override
  String get pipelineRunFilterAll => '전체';

  @override
  String get pipelineRunFilterEmpty => '이 필터에 맞는 실행이 없습니다';

  @override
  String get relativeJustNow => '방금';

  @override
  String relativeMinutesAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count분 전',
      one: '1분 전',
    );
    return '$_temp0';
  }

  @override
  String relativeHoursAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count시간 전',
      one: '1시간 전',
    );
    return '$_temp0';
  }

  @override
  String relativeDaysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count일 전',
      one: '1일 전',
    );
    return '$_temp0';
  }

  @override
  String get pipelinesNav => '파이프라인';

  @override
  String get pipelinesTitle => '파이프라인';

  @override
  String get pipelinesSubtitle =>
      '에이전트 실행, 검사, 승인을 연결하는 파이프라인을 드래그 앤 드롭으로 편집합니다.';

  @override
  String get pipelinesNew => '새 파이프라인';

  @override
  String get pipelinesEmpty => '파이프라인이 없습니다. 새로 만들어 시작하세요.';

  @override
  String get pipelineBuiltInBadge => '기본 제공';

  @override
  String get pipelineDuplicate => '복제';

  @override
  String pipelineCopyName(String name) {
    return '$name (복사본)';
  }

  @override
  String get pipelineMoreActions => '추가 작업';

  @override
  String get pipelineReadOnlyNotice => '기본 제공 파이프라인은 읽기 전용입니다. 변경하려면 복제하세요.';

  @override
  String get pipelineAlwaysOn => '항상 켜져 있습니다. 다른 기능이 이 파이프라인에 의존합니다.';

  @override
  String get pipelineTriggerLabel => '트리거';

  @override
  String get pipelineDeleteConfirmTitle => '파이프라인을 삭제할까요?';

  @override
  String pipelineDeleteConfirmBody(String name) {
    return '파이프라인 $name을 삭제할까요? 이 작업은 되돌릴 수 없습니다.';
  }

  @override
  String get pipelineEditorSubtitle => '사이드바에서 노드 유형을 캔버스로 끌어다 놓은 뒤 서로 연결하세요.';

  @override
  String get unsavedChanges => '저장되지 않은 변경 사항';

  @override
  String get nodeLibraryTitle => '노드 라이브러리';

  @override
  String get nodeLibraryHint => '항목을 캔버스로 끌어다 놓으면 노드가 추가됩니다.';

  @override
  String get editorEmptyCanvas => '라이브러리에서 노드를 끌어다 놓아 시작하세요.';

  @override
  String get pipelineWhenThisHappens => '이 일이 발생하면';

  @override
  String get pipelineDoThis => '이 작업을 실행';

  @override
  String get pipelineTidyUp => '레이아웃 정리';

  @override
  String get pipelineEditorHint => '단계를 끌어 배치하세요 · 핸들을 끌어 연결하세요';

  @override
  String get pipelineRemoveConnection => '연결 제거';

  @override
  String get pipelineDragToConnect => '드래그하여 연결';

  @override
  String get pipelineNewDefaultName => '새 파이프라인';

  @override
  String get nodeCategoryTriggers => '트리거';

  @override
  String get triggerEventWebhook => '웹훅';

  @override
  String get pipelineAddTrigger => '트리거 추가';

  @override
  String get nodeConfigTitle => '노드 설정';

  @override
  String get nodeConfigLabel => '레이블';

  @override
  String get nodeSectionSubPipeline => '서브 파이프라인';

  @override
  String get nodeConfigCallPipeline => '실행할 파이프라인';

  @override
  String get nodeConfigCallPipelineHint => '파이프라인을 선택하세요…';

  @override
  String get nodeConfigCallPipelineMissing => '이 단계에는 실행할 파이프라인이 필요합니다.';

  @override
  String get nodeConfigCallNoPipeline => '선택된 파이프라인 없음';

  @override
  String get nodeConfigCallInputsHelp =>
      '호출된 파이프라인이 시작할 때 받는 값입니다. 값을 입력하거나, 이 실행의 값을 넘기려면 이중 중괄호 플레이스홀더를 쓰세요. 플레이스홀더만 쓰면 값이 그대로 전달되므로 목록은 목록으로 유지됩니다. 같은 이름의 입력 키보다 우선합니다.';

  @override
  String get nodeConfigCallInputName => '입력 이름';

  @override
  String get nodeConfigCallInputValue => '값';

  @override
  String get pipelineNodeSectionPrompt => '프롬프트';

  @override
  String get pipelineAgentsSection => '에이전트';

  @override
  String get pipelineAgentsNoneLinked =>
      '연결된 에이전트 노드가 없습니다. 에이전트 노드의 포트에서 이 노드의 아래쪽 가장자리로 드래그해 연결하세요.';

  @override
  String pipelineAgentsResolved(String model, String skills) {
    return '다음으로 실행: $model · $skills';
  }

  @override
  String get pipelineAgentModelWorkspaceDefault => '워크스페이스 기본 모델';

  @override
  String get pipelineAgentModelUnsetDefault => '워크스페이스 기본 모델';

  @override
  String get pipelineAgentModelUnsetLinked => '연결된 에이전트의 모델';

  @override
  String get pipelineAgentSkillsAllShort => '모든 스킬';

  @override
  String pipelineAgentSkillsSome(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '스킬 $count개',
      one: '스킬 1개',
      zero: '스킬 없음',
    );
    return '$_temp0';
  }

  @override
  String get pipelineAgentDefineHere => '여기서 정의';

  @override
  String get pipelineAgentDefineHereHelp =>
      '연결된 에이전트 노드 위에 적용됩니다. 프롬프트는 그들의 프롬프트 뒤에 오고, 모델은 이 설정이 우선하며, 스킬은 그들의 스킬에 더해집니다.';

  @override
  String get pipelineAgentsNotAnAgent => '이 파이프라인의 에이전트 노드가 아님';

  @override
  String get pipelineAgentsMoveUp => '위로 이동';

  @override
  String get pipelineAgentsMoveDown => '아래로 이동';

  @override
  String get pipelineAgentsOpen => '노드 표시';

  @override
  String get pipelineAgentsUnlink => '연결 해제';

  @override
  String get pipelineAgentNodeTitle => '에이전트';

  @override
  String get pipelineAgentEyebrow => '에이전트';

  @override
  String get pipelineAgentDragToLink => '이 에이전트를 연결하려면 노드로 드래그하세요';

  @override
  String pipelineAgentTileSemantics(String name) {
    return '에이전트 노드 $name';
  }

  @override
  String pipelineAgentTileSubtitle(String model, String skills) {
    return '$model · $skills';
  }

  @override
  String get pipelineAgentUsedBy => '연결된 대상';

  @override
  String get pipelineAgentUsedByNone => '아직 이 에이전트를 실행하는 노드가 없습니다.';

  @override
  String get pipelineAgentName => '이름';

  @override
  String get pipelineAgentNameHint => '리뷰어';

  @override
  String get pipelineAgentPrompt => '지시';

  @override
  String get pipelineAgentPromptHelp =>
      '이 에이전트가 누구이고 어떻게 일하는지. 이를 실행하는 각 노드의 프롬프트 앞에 놓입니다.';

  @override
  String get pipelineAgentPromptHint => '정확성과 보안 관점에서 풀 리퀘스트를 검토합니다.';

  @override
  String get pipelineAgentModel => '모델';

  @override
  String get pipelineAgentSkills => '스킬';

  @override
  String get pipelineAgentSkillsAll => '모든 스킬 제공';

  @override
  String get pipelineAgentSkillsAllHelp => '나중에 추가되는 스킬도 포함됩니다.';

  @override
  String get pipelineAgentSkillsSearch => '스킬 검색';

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
      other: '$totalString개 중 $selectedString개 선택됨',
      one: '1개 중 $selectedString개 선택됨',
    );
    return '$_temp0';
  }

  @override
  String get pipelineAgentSkillsSelectAll => '모두 선택';

  @override
  String get pipelineAgentSkillsSelectNone => '모두 해제';

  @override
  String get pipelineAgentSkillsWorkspaceGroup => '워크스페이스';

  @override
  String get pipelineAgentSkillsWorkspaceEmpty => '설치된 워크스페이스 스킬이 없습니다.';

  @override
  String get pipelineAgentSkillsMissingGroup => '더 이상 사용할 수 없음';

  @override
  String get pipelineIssueAgentMissing =>
      '이 노드는 에이전트를 실행하지만 지정된 에이전트가 없습니다. 에이전트 노드를 연결하거나 여기서 정의하세요.';

  @override
  String pipelineIssueAgentRefInvalid(String name) {
    return '이 파이프라인의 에이전트 노드가 아닌 “$name”에 연결되어 있습니다.';
  }

  @override
  String get pipelineIssueAgentNodeEmpty =>
      '이 에이전트 노드는 아무것도 정의하지 않았습니다. 지시, 모델 또는 스킬을 입력하세요.';

  @override
  String get pipelineIssueAgentNodeUnlinked =>
      '이 에이전트를 실행하는 노드가 없습니다. 에이전트를 실행하는 노드에 연결하거나 삭제하세요.';

  @override
  String get pipelineIssueAgentLinkMisplaced =>
      '이 노드는 에이전트를 실행하지 않으므로 연결하거나 정의할 수 없습니다.';

  @override
  String get pipelineIssueAgentNodeWired =>
      '에이전트 노드는 흐름 안에서 실행되지 않습니다. 직접 잇지 말고 노드의 에이전트 입력에 연결하세요.';

  @override
  String pipelineIssueAgentSkillInvalid(String ref) {
    return '“$ref”은(는) 올바른 스킬 참조가 아닙니다.';
  }

  @override
  String get pipelineIssueAgentModelIncomplete => '제공자와 모델을 함께 고르세요.';

  @override
  String get pipelineIssueError => '오류';

  @override
  String get pipelineIssueWarning => '경고';

  @override
  String pipelineIssuesBlocking(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '수정할 노드 $count개',
      one: '수정할 노드 1개',
    );
    return '$_temp0';
  }

  @override
  String pipelineIssuesWarnings(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '확인할 노드 $count개',
      one: '확인할 노드 1개',
    );
    return '$_temp0';
  }

  @override
  String modelFieldOption(String name, String lane) {
    return '$name · $lane';
  }

  @override
  String modelFieldUnavailable(String ref) {
    return '$ref (사용 불가)';
  }

  @override
  String get modelFieldLabel => '모델';

  @override
  String get nodeSectionGoal => '예산 및 계약';

  @override
  String get nodeSectionData => '입력 및 출력';

  @override
  String get nodeSectionFlow => '실행 시점';

  @override
  String get nodeSectionFailure => '시간 제한 및 재시도';

  @override
  String get nodeSectionOutputRules => '출력 규칙';

  @override
  String get nodeSectionRetention => '보존 기간';

  @override
  String get nodeSectionFilter => '필터';

  @override
  String get triggerSectionTiming => '타이밍';

  @override
  String get triggerSectionEndpoint => '엔드포인트';

  @override
  String nodeSectionSetCount(int count) {
    return '$count개 설정됨';
  }

  @override
  String get nodeConfigStartWhen => '시작 조건';

  @override
  String get nodeConfigStartWhenAny => '연결된 단계 중 하나가 끝나면';

  @override
  String get nodeConfigStartWhenAll => '연결된 모든 단계가 끝나면';

  @override
  String nodeConfigRoomFromNode(String node) {
    return '$node에서 열림';
  }

  @override
  String get nodeConfigRoomHint => '스페이스를 선택하세요…';

  @override
  String get nodeConfigRoomHelp =>
      '이 노드의 에이전트가 작업하는 곳입니다. 실행 시 Open conversation 노드가 여는 스페이스 또는 기존 스페이스입니다.';

  @override
  String get nodeConfigRoomMissing =>
      '이 노드에는 스페이스가 필요합니다. 앞에 Open conversation 노드를 추가하거나 기존 스페이스를 선택하세요.';

  @override
  String get nodeSectionNotification => '알림';

  @override
  String get nodeConfigNotifyTitle => '제목';

  @override
  String get nodeConfigNotifyTitleHint => '파이프라인 완료';

  @override
  String get nodeConfigNotifyMessage => '메시지';

  @override
  String get nodeSectionLoop => '루프';

  @override
  String get nodeConfigLoopList => '반복할 목록';

  @override
  String get nodeConfigLoopListHelp =>
      '목록을 담고 있는 상태 키입니다. 노드는 항목마다 에이전트를 한 번씩 실행합니다.';

  @override
  String get nodeConfigLoopItem => '항목 이름';

  @override
  String get nodeConfigLoopItemHelp =>
      '프롬프트에서 각 항목을 부르는 이름으로, 이중 중괄호 플레이스홀더로 씁니다. 비워 두면 item을 사용합니다.';

  @override
  String get nodeConfigInputKeys => '입력 키 (쉼표로 구분)';

  @override
  String get nodeConfigInputKeysHelp =>
      '이 노드가 사용하는 상태 키입니다. 프롬프트의 플레이스홀더 치환에 쓰입니다.';

  @override
  String get nodeConfigRepos => '클론할 저장소';

  @override
  String get nodeConfigReposHelp =>
      '이 노드가 대화를 시작할 때 클론하고 코드 인덱싱하는 저장소입니다. 모든 저장소를 선택하면 전체를 클론합니다(기본값).';

  @override
  String get nodeConfigRepoBranchHint => '브랜치 (기본값)';

  @override
  String get nodeConfigRepoBranchHelp =>
      '각 체크아웃이 만들어지는 기준 브랜치입니다. 비우면 저장소의 기본 브랜치를 사용합니다. 워크트리에는 별도 브랜치가 생기므로 에이전트가 커밋해도 이 브랜치에는 반영되지 않습니다.';

  @override
  String nodeConfigReposDynamic(String entries) {
    return '유지된 동적 항목: $entries';
  }

  @override
  String get nodeConfigCreateConversation => '여기서 대화 열기';

  @override
  String get nodeConfigCreateConversationHelp =>
      '에이전트 노드가 여러 개 이어질 때는 끄세요. 각 노드가 이름이 있는 스트림을 엽니다. 에이전트 노드가 하나일 때는 켜서 방에 제목 없는 대화가 옆에 보이지 않게 하세요.';

  @override
  String get nodeConfigConversationTitle => '대화 이름';

  @override
  String get nodeConfigConversationTitleHelp =>
      '하류 에이전트 노드에 같은 이름을 지정하면 하나의 스트림에서 함께 작업합니다. 기본값은 노드 레이블입니다.';

  @override
  String get nodeConfigSpaceName => '스페이스 이름';

  @override
  String get nodeConfigSpaceNameHelp =>
      '이 노드가 여는 방의 이름입니다. 프롬프트와 같은 상태 플레이스홀더를 지원합니다. 비우면 노드 레이블을 사용합니다.';

  @override
  String get nodeConfigSpaceNameHint => 'pr_number 리뷰';

  @override
  String get nodeConfigStreamTitle => '대화 이름';

  @override
  String get nodeConfigStreamTitleHelp =>
      '이 노드의 에이전트가 방 안에서 작업하는 이름 있는 스트림입니다. 프롬프트와 같은 상태 플레이스홀더를 지원합니다. 비우면 방의 기본 대화로 들어가며, 팬아웃 시 모든 에이전트가 한 대화에 섞입니다.';

  @override
  String get nodeConfigConversationTitleHint => '아키텍처 분석';

  @override
  String get nodeConfigOutputKey => '출력 키';

  @override
  String nodeConfigOutputKeyHelp(String reference) {
    return '이후 단계는 $reference 참조로 읽습니다.';
  }

  @override
  String get variableInsert => '변수 삽입';

  @override
  String get variableNoMatch => '일치하는 변수가 없습니다';

  @override
  String get variableSourceStep => '단계 출력';

  @override
  String get variableSourceInput => '실행 입력';

  @override
  String get variableSourceTrigger => '트리거';

  @override
  String get variableSourceRun => '모든 실행';

  @override
  String get variableSourceLoop => '이 루프';

  @override
  String variableFromStep(String step) {
    return '$step 단계에서 작성';
  }

  @override
  String variableFromTrigger(String trigger) {
    return '$trigger 트리거에서 전달';
  }

  @override
  String get variableFromTriggerAny => '트리거에서 전달';

  @override
  String variableFromInput(String input) {
    return '실행 입력 $input, 수동 실행 시 입력됨';
  }

  @override
  String get variableFromRun => '모든 실행에 설정됨';

  @override
  String get variableFromLoop => '이 루프가 처리 중인 항목';

  @override
  String get variableMayBeMissing => '모든 실행에 있는 것은 아닙니다. 없으면 빈 값으로 읽힙니다.';

  @override
  String get variableUnknown => '이 단계 이전에 제공하는 항목이 없습니다. 빈 값으로 읽힙니다.';

  @override
  String get variableUnverified => '이 단계에 나열되지 않습니다. 트리거가 전달하지 않으면 빈 값으로 읽힙니다.';

  @override
  String variableNotUpstream(String step) {
    return '$step 단계에서 작성하지만 이 단계보다 먼저 실행되지 않습니다. 그 단계를 상위에 연결하세요.';
  }

  @override
  String variableFieldWarning(String names) {
    return '여기서 사용할 수 없음: $names';
  }

  @override
  String get variableTypeText => '텍스트';

  @override
  String get variableTypeNumber => '숫자';

  @override
  String get variableTypeBoolean => '참 또는 거짓';

  @override
  String get variableTypeList => '목록';

  @override
  String get variableTypeObject => '객체';

  @override
  String get nodeConfigPrompt => '프롬프트 템플릿';

  @override
  String get nodeConfigPromptHelp => '이중 중괄호 플레이스홀더로 런타임에 상태에서 값을 가져옵니다.';

  @override
  String get nodeConfigScript => 'Bash 스크립트';

  @override
  String get nodeConfigScriptHelp =>
      'OS 샌드박스에서 bash -c로 실행됩니다. GH_TOKEN과 GITHUB_TOKEN에는 연결된 저장소에 대한 읽기 전용 토큰이 들어 있습니다. 플레이스홀더는 실행 전에 따옴표로 감싸져 치환됩니다.';

  @override
  String nodeConfigRouteKeyFrom(String source) {
    return '$source의 라우트 키';
  }

  @override
  String get conditionSectionTitle => '조건';

  @override
  String get conditionMode => '모드';

  @override
  String get conditionModeFilesAny => '파일 존재 — 하나라도';

  @override
  String get conditionModeFilesAll => '파일 존재 — 모두';

  @override
  String get conditionModeComparison => '비교';

  @override
  String get conditionModeSwitch => '스위치';

  @override
  String get conditionFilePaths => '파일 경로';

  @override
  String get conditionFilePathsAnyHelp =>
      '한 줄에 경로 하나, 기준 디렉터리 기준 상대 경로입니다. 하나라도 있으면 true로 라우팅합니다.';

  @override
  String get conditionFilePathsAllHelp =>
      '한 줄에 경로 하나, 기준 디렉터리 기준 상대 경로입니다. 모두 있을 때만 true로 라우팅합니다.';

  @override
  String get conditionBaseKey => '기준 디렉터리 키';

  @override
  String get conditionBaseKeyHelp =>
      '경로가 해석되는 디렉터리를 담은 상태 키입니다(기본값 repo_local_path).';

  @override
  String get conditionRecursive => '하위 디렉터리 검색';

  @override
  String get conditionNegate => '반전: 값이 없을 때 true로 라우팅';

  @override
  String get conditionLeft => '왼쪽 값';

  @override
  String get conditionOperator => '연산자';

  @override
  String get conditionRight => '오른쪽 값';

  @override
  String get conditionSwitchKey => '상태 키로 분기';

  @override
  String get conditionCases => '케이스 (쉼표로 구분)';

  @override
  String get conditionCasesHelp => '값과 순서대로 비교할 라우트 키입니다.';

  @override
  String get conditionDefaultCase => '기본 케이스';

  @override
  String get triggerManualHelp => '실행 페이지에 표시하고 직접 시작합니다.';

  @override
  String get triggerKindSchedule => '일정에 따라';

  @override
  String get triggerScheduleExprLabel => '일정 (cron 또는 every:seconds)';

  @override
  String get triggerTimezoneLabel => '시간대 (선택)';

  @override
  String get triggerCatchUpLabel => '놓친 실행 처리';

  @override
  String get triggerCatchUpRunOnce => '한 번만 실행';

  @override
  String get triggerCatchUpSkip => '건너뛰기';

  @override
  String get syncHealthTitle => '동기화 상태';

  @override
  String get syncHealthNeverSynced => '동기화한 적 없음';

  @override
  String get syncOutcomeOk => '동기화됨';

  @override
  String get syncOutcomeFailed => '실패';

  @override
  String get syncOutcomeSkipped => '건너뜀';

  @override
  String syncHealthFailedStreak(int count) {
    return '연속 $count회 실패';
  }

  @override
  String get triggerWebhookHelp =>
      '서명된 웹훅 URL이 생성됩니다. 외부 시스템이 이 URL로 POST하여 이 파이프라인을 시작합니다.';

  @override
  String get triggerWebhookPathLabel => '웹훅 경로';

  @override
  String get triggerMatchStatusLabel => '상태가 다음일 때만';

  @override
  String get triggerSummaryNone => '트리거 없음';

  @override
  String triggerEverySeconds(int seconds) {
    return '$seconds초마다';
  }

  @override
  String get triggerEventManual => '수동 실행';

  @override
  String get triggerEventSchedule => '일정';

  @override
  String get triggerEventPrStatusChanged => 'PR 상태 변경';

  @override
  String get triggerEventExternalPr => '외부 PR 열림';

  @override
  String get triggerEventPrPublished => 'PR 게시됨';

  @override
  String get triggerEventPrMerged => 'PR 병합됨';

  @override
  String get triggerEventRepoAdded => '저장소 추가됨';

  @override
  String get triggerEventCodeGraphWatch => '파일 변경';

  @override
  String pipelineRunCauseChangedFiles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '변경된 파일 $count개',
      one: '변경된 파일 1개',
    );
    return '$_temp0';
  }

  @override
  String pipelineRunCauseMorePaths(int count) {
    return '+$count개 더';
  }

  @override
  String get pipelineRunCauseRescan => '디스크에서 변경됨';

  @override
  String get pipelineRunCauseInitial => '이 체크아웃의 최초 인덱싱';

  @override
  String get triggerEventMessageReceived => '메시지 수신';

  @override
  String get triggerEventTicketCompleted => '티켓 완료';

  @override
  String get triggerEventTicketFailed => '티켓 실패';

  @override
  String get triggerEventTicketCancelled => '티켓 취소';

  @override
  String get triggerEventBudgetCrossed => '예산 한도 초과';

  @override
  String get nodeLibrarySearchHint => '노드 검색';

  @override
  String get nodeLibraryNoMatches => '일치하는 노드 없음';

  @override
  String get nodeCategoryFlow => '흐름 및 로직';

  @override
  String get nodeCategoryPr => 'PR 리뷰';

  @override
  String get nodeCategoryAgents => '에이전트';

  @override
  String get nodeCategoryMessaging => '메시징';

  @override
  String get nodeCategoryCode => '코드';

  @override
  String get triggerDisabledTag => '꺼짐';

  @override
  String get pipelineInputTypeRepo => '저장소';

  @override
  String get pipelineRunNoRepos => '이 워크스페이스에 아직 저장소가 없습니다.';

  @override
  String get ticketingProvider => '티켓팅 제공자';

  @override
  String get connectGitHubAndTicketing =>
      '코드 호스트를 연결하면 Control Center가 풀 리퀘스트, 이슈, 리뷰를 읽을 수 있습니다. 자격 증명은 이 기기가 아니라 서버에 보관됩니다.';

  @override
  String get triggerEventTicketAssigned => '티켓 할당됨';

  @override
  String get triggerEventTicketCreated => '티켓 생성됨';

  @override
  String get triggerEventTicketStatusChanged => '티켓 상태 변경';

  @override
  String get triggerEventMeetingRecordingStopped => '회의 녹음 중지';

  @override
  String get triggerEventSkillUpdated => '스킬 업데이트됨';

  @override
  String get triggerEventSpaceDeleted => '스페이스 삭제됨';

  @override
  String get triggerEventSpaceArchived => '스페이스 보관됨';

  @override
  String get triggerEventSpaceProvisioningChanged => '스페이스 프로비저닝 변경';

  @override
  String get triggerEventPrHeadChanged => 'PR 헤드 변경';

  @override
  String get triggerEventEnvironmentStatusChanged => '환경 상태 변경';

  @override
  String get triggerEventEnvironmentReady => '환경 준비됨';

  @override
  String get triggerEventEnvironmentDestroyed => '환경 삭제됨';

  @override
  String get triggerEventEnvironmentProcessExited => '환경 프로세스 종료됨';

  @override
  String get triggerExternalPrHelp =>
      'Control Center가 아니라 코드 호스트에서 열린 풀 리퀘스트입니다.';

  @override
  String get triggerPrPublishedHelp => 'Control Center 또는 에이전트가 연 풀 리퀘스트입니다.';

  @override
  String get triggerPrStatusChangedHelp =>
      '병합, 닫힘, 열림, 다시 열림 또는 승인. 검사기에서 상태로 필터링하세요.';

  @override
  String get triggerPrMergedHelp => '풀 리퀘스트가 병합될 때만입니다. 닫히거나 다시 열릴 때는 아닙니다.';

  @override
  String get triggerRepoAddedHelp => '이 워크스페이스에 저장소가 연결됩니다.';

  @override
  String get triggerCodeGraphWatchHelp => '연결된 저장소의 파일이 디스크에서 바뀝니다.';

  @override
  String get triggerMessageReceivedHelp => '스페이스에 새 메시지가 도착합니다.';

  @override
  String get triggerTicketCreatedHelp => '이 워크스페이스에 티켓이 만들어집니다.';

  @override
  String get triggerTicketStatusChangedHelp => '티켓이 상태 사이를 이동합니다.';

  @override
  String get triggerTicketCompletedHelp => '티켓이 성공적으로 끝납니다.';

  @override
  String get triggerTicketFailedHelp => '에이전트 실행이 실패했고 티켓이 실패로 표시됩니다.';

  @override
  String get triggerTicketCancelledHelp => '티켓이 취소되며 계속되지 않습니다.';

  @override
  String get triggerBudgetCrossedHelp => '워크스페이스 지출 한도를 넘습니다.';

  @override
  String get triggerTicketAssignedHelp => '티켓이 사람, 에이전트 또는 팀에 할당됩니다.';

  @override
  String get triggerMeetingRecordingStoppedHelp => '회의 녹음이 끝납니다.';

  @override
  String get triggerSkillUpdatedHelp => '스킬이 설치되거나 업데이트됩니다.';

  @override
  String get triggerSpaceDeletedHelp => '대화 스페이스가 삭제됩니다.';

  @override
  String get triggerSpaceArchivedHelp => '대화 스페이스가 보관됩니다.';

  @override
  String get triggerSpaceProvisioningChangedHelp =>
      '스페이스 워크트리의 프로비저닝이 시작, 완료 또는 실패합니다.';

  @override
  String get triggerPrHeadChangedHelp => '열린 풀 리퀘스트에 새 커밋이 푸시됩니다.';

  @override
  String get triggerEnvironmentStatusChangedHelp => '스페이스 환경이 새 상태로 바뀝니다.';

  @override
  String get triggerEnvironmentReadyHelp => '스페이스 환경이 시작되어 사용할 수 있습니다.';

  @override
  String get triggerEnvironmentDestroyedHelp => '스페이스 환경이 해체됩니다.';

  @override
  String get triggerEnvironmentProcessExitedHelp => '환경이 실행한 프로세스가 종료됩니다.';

  @override
  String get navTickets => '티켓';

  @override
  String get ticketsTitle => '티켓';

  @override
  String get newTicket => '새 티켓';

  @override
  String get noTicketsYet => '아직 티켓이 없습니다';

  @override
  String get addCollaborator => '협업자 추가';

  @override
  String get noCollaborators => '아직 협업자가 없습니다';

  @override
  String get linkedPullRequests => '연결된 풀 리퀘스트';

  @override
  String get noLinkedPullRequests => '아직 연결된 풀 리퀘스트가 없습니다';

  @override
  String get stopAgent => '에이전트 중지';

  @override
  String get ticketProperties => '속성';

  @override
  String get ticketTabIssue => '이슈';

  @override
  String get ticketSelectPrompt => '티켓을 선택하면 세부 정보를 볼 수 있습니다';

  @override
  String get unassigned => '미할당';

  @override
  String get ticketStatusBacklog => '백로그';

  @override
  String get ticketStatusOpen => '할 일';

  @override
  String get ticketStatusInProgress => '진행 중';

  @override
  String get ticketStatusInReview => '리뷰 중';

  @override
  String get ticketStatusDone => '완료';

  @override
  String get ticketStatusBlocked => '차단됨';

  @override
  String get ticketStatusFailed => '실패';

  @override
  String get ticketStatusCancelled => '취소됨';

  @override
  String get notificationTicketAssigned => '티켓 할당됨';

  @override
  String get notificationTicketStatusChanged => '티켓 상태 변경됨';

  @override
  String get priority => '우선순위';

  @override
  String get status => '상태';

  @override
  String get assignee => '담당자';

  @override
  String get labels => '레이블';

  @override
  String get noLabelsYet => '아직 레이블이 없습니다';

  @override
  String get clearLabels => '레이블 지우기';

  @override
  String get pipelineStepAgentActivity => '에이전트 활동';

  @override
  String get runStatusCompleted => '완료됨';

  @override
  String get runStatusQueued => '대기 중';

  @override
  String get ticketDescription => '설명';

  @override
  String get ticketPriorityNone => '없음';

  @override
  String get ticketPriorityUrgent => '긴급';

  @override
  String get ticketPriorityHigh => '높음';

  @override
  String get ticketPriorityMedium => '보통';

  @override
  String get ticketPriorityLow => '낮음';

  @override
  String get ticketViewList => '목록';

  @override
  String get ticketViewBoard => '보드';

  @override
  String get ticketTitlePlaceholder => '이슈 제목';

  @override
  String get ticketDescriptionPlaceholder => '설명을 추가하세요…';

  @override
  String get createMore => '더 만들기';

  @override
  String selectedCount(int count) {
    return '$count개 선택됨';
  }

  @override
  String get clearSelection => '선택 해제';

  @override
  String get bulkDeleteTitle => '티켓 삭제';

  @override
  String bulkDeleteMessage(int count) {
    return '선택한 티켓 $count개를 삭제할까요? 이 작업은 되돌릴 수 없습니다.';
  }

  @override
  String get assignTo => '할당할 대상…';

  @override
  String get notificationsTitle => '알림';

  @override
  String get notificationsTooltip => '알림';

  @override
  String get notificationsEmpty => '새 알림이 없습니다';

  @override
  String notificationsUnreadCount(int count) {
    return '$count개 읽지 않음';
  }

  @override
  String get notificationsMarkRead => '읽음으로 표시';

  @override
  String get notificationsMarkUnread => '읽지 않음으로 표시';

  @override
  String get notificationsEntryActions => '알림 작업';

  @override
  String get markAllRead => '모두 읽음으로 표시';

  @override
  String get noWorkspace => '워크스페이스 없음';

  @override
  String get selectWorkspace => '워크스페이스 선택';

  @override
  String get navMemory => '메모리';

  @override
  String get memoryTabFacts => '사실';

  @override
  String get memoryTabPolicies => '정책';

  @override
  String get memoryGraphShowFacts => '사실 표시';

  @override
  String get memoryGraphHideFacts => '사실 숨기기';

  @override
  String get memoryGraphExpandAll => '모든 사실 펼치기';

  @override
  String get memoryGraphCollapseAll => '모든 사실 접기';

  @override
  String get memoryTabGraph => '지식 그래프';

  @override
  String get memoryNoWorkspace => '워크스페이스를 선택하면 메모리를 볼 수 있습니다.';

  @override
  String get searchArticles => '아티클 검색';

  @override
  String get filterAll => '전체';

  @override
  String get filterUnread => '읽지 않음';

  @override
  String get filterSaved => '저장됨';

  @override
  String get saveArticle => '아티클 저장';

  @override
  String get removeFromSaved => '저장 목록에서 제거';

  @override
  String get filterBySource => '출처별 필터';

  @override
  String get viewAsList => '목록 보기';

  @override
  String get viewAsGrid => '그리드 보기';

  @override
  String get noMatchingArticles => '일치하는 아티클이 없습니다';

  @override
  String get noMatchingArticlesBody => '다른 검색어나 출처 필터를 사용해 보세요.';

  @override
  String get allCaughtUp => '모두 확인했습니다';

  @override
  String get allCaughtUpBody => '읽지 않은 아티클이 없습니다. 나중에 다시 확인해 주세요.';

  @override
  String get openArticlesInAppDescription => '기본 브라우저 대신 내장 리더에서 링크를 엽니다.';

  @override
  String get blockAdsTrackersDescription =>
      '리더에서 연 아티클에서 광고, 트래커, 쿠키 배너를 제거합니다.';

  @override
  String get agentQuestionHeader => '질문이 있습니다';

  @override
  String get agentQuestionAnsweredLabel => '답변 완료';

  @override
  String get agentQuestionFreeformHint => '답변을 입력하세요…';

  @override
  String agentQuestionProgress(int index, int count) {
    return '질문 $index / $count';
  }

  @override
  String get agentQuestionSkip => '건너뛰기';

  @override
  String get agentQuestionSkippedLabel => '건너뜀';

  @override
  String get agentQuestionTimedOutLabel => '시간 초과';

  @override
  String get agentQuestionTimeLeft => '답변 남은 시간';

  @override
  String get agentQuestionFreeformOptionHint => '직접 설명해 주세요…';

  @override
  String get reviewRequested => '리뷰 요청됨';

  @override
  String get noRepositoriesConfigured => '구성된 리포지토리가 없습니다';

  @override
  String openedAgo(String age) {
    return '$age에 열림';
  }

  @override
  String prTimelineOpened(String author) {
    return '$author 님이 이 풀 리퀘스트를 열었습니다';
  }

  @override
  String prTimelineOpenedWithCommits(String author, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '커밋 $count개',
      one: '커밋 1개',
    );
    return '$author 님이 $_temp0와 함께 이 풀 리퀘스트를 열었습니다';
  }

  @override
  String prTimelineRequestedReview(String actor, String reviewers) {
    return '$actor 님이 $reviewers에게 리뷰를 요청했습니다';
  }

  @override
  String prTimelineRemovedReviewRequest(String actor, String reviewers) {
    return '$actor 님이 $reviewers에 대한 리뷰 요청을 제거했습니다';
  }

  @override
  String prTimelineRequestedAndRemovedReview(
    String actor,
    String requested,
    String removed,
  ) {
    return '$actor 님이 $requested에게 리뷰를 요청하고 $removed에 대한 리뷰 요청을 제거했습니다';
  }

  @override
  String prTimelineAddedLabels(String actor, String labels, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '레이블',
      one: '레이블',
    );
    return '$actor 님이 $labels $_temp0을 추가했습니다';
  }

  @override
  String prTimelineRemovedLabels(String actor, String labels, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '레이블',
      one: '레이블',
    );
    return '$actor 님이 $labels $_temp0을 제거했습니다';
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
      other: '레이블',
      one: '레이블',
    );
    String _temp1 = intl.Intl.pluralLogic(
      removedCount,
      locale: localeName,
      other: '레이블',
      one: '레이블',
    );
    return '$actor 님이 $added $_temp0을 추가하고 $removed $_temp1을 제거했습니다';
  }

  @override
  String prTimelineCommitted(String author) {
    return '$author 님이 커밋했습니다';
  }

  @override
  String prTimelinePushedCommits(String author, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '커밋 $count개',
      one: '커밋 1개',
    );
    return '$author 님이 $_temp0를 푸시했습니다';
  }

  @override
  String prTimelineApproved(String author) {
    return '$author 님이 이 변경을 승인했습니다';
  }

  @override
  String prTimelineChangesRequested(String author) {
    return '$author 님이 변경을 요청했습니다';
  }

  @override
  String prTimelineApprovedWithComments(String author, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '댓글 $count개',
      one: '댓글 1개',
    );
    return '$author 님이 이 변경을 승인하고 $_temp0를 남겼습니다';
  }

  @override
  String prTimelineChangesRequestedWithComments(String author, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '댓글 $count개',
      one: '댓글 1개',
    );
    return '$author 님이 변경을 요청하고 $_temp0를 남겼습니다';
  }

  @override
  String prTimelineReviewedWithComments(String author, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '댓글 $count개',
      one: '댓글 1개',
    );
    return '$author 님이 리뷰하고 $_temp0를 남겼습니다';
  }

  @override
  String prTimelineReviewed(String author) {
    return '$author 님이 리뷰했습니다';
  }

  @override
  String get prTimelineSomeone => '누군가';

  @override
  String get prHiddenCommentAbuse => '이 댓글은 남용으로 표시되었습니다.';

  @override
  String get prHiddenCommentOffTopic => '이 댓글은 주제와 무관한 것으로 표시되었습니다.';

  @override
  String get prHiddenCommentOutdated => '이 댓글은 오래된 것으로 표시되었습니다.';

  @override
  String get prHiddenCommentResolved => '이 댓글은 해결됨으로 표시되었습니다.';

  @override
  String get prHiddenCommentDuplicate => '이 댓글은 중복으로 표시되었습니다.';

  @override
  String get prHiddenCommentSpam => '이 댓글은 스팸으로 표시되었습니다.';

  @override
  String get prHiddenCommentLowQuality => '이 댓글은 품질이 낮은 것으로 표시되었습니다.';

  @override
  String get prHiddenCommentOther => '이 댓글은 숨김으로 표시되었습니다.';

  @override
  String get prHiddenCommentShow => '댓글 표시';

  @override
  String get prHiddenCommentHide => '댓글 숨기기';

  @override
  String updatedAgo(String age) {
    return '$age에 업데이트됨';
  }

  @override
  String get checksPassing => '검사 통과';

  @override
  String get checksRunning => '검사 실행 중';

  @override
  String get needsYourReview => '검토가 필요합니다';

  @override
  String get checks => '검사';

  @override
  String get noReviewersAssigned => '지정된 리뷰어가 없습니다';

  @override
  String get noAssignees => '지정된 담당자가 없습니다';

  @override
  String get loadingEllipsis => '로드 중…';

  @override
  String get loadingChecks => '검사를 로드하는 중…';

  @override
  String get noChecksYet => '아직 실행된 검사가 없습니다';

  @override
  String get noChangesToReview => '검토할 변경 사항이 없습니다';

  @override
  String prChecksCountFailed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count개 실패',
      one: '1개 실패',
    );
    return '$_temp0';
  }

  @override
  String prChecksCountRunning(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count개 실행 중',
      one: '1개 실행 중',
    );
    return '$_temp0';
  }

  @override
  String prChecksCountSkipped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count개 건너뜀',
      one: '1개 건너뜀',
    );
    return '$_temp0';
  }

  @override
  String prChecksCountCancelled(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count개 취소됨',
      one: '1개 취소됨',
    );
    return '$_temp0';
  }

  @override
  String prChecksCountNeutral(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count개 중립',
      one: '1개 중립',
    );
    return '$_temp0';
  }

  @override
  String prChecksCountPassed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count개 통과',
      one: '1개 통과',
    );
    return '$_temp0';
  }

  @override
  String get prChecksOpenActions => '모든 검사 열기';

  @override
  String get prChecksFixWithAgent => '에이전트로 모두 수정';

  @override
  String prChecksMoreFailed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '실패한 검사 $count개 더',
      one: '실패한 검사 1개 더',
    );
    return '$_temp0';
  }

  @override
  String get prCheckConclusionTimedOut => '시간 초과';

  @override
  String get prCheckConclusionActionRequired => '조치 필요';

  @override
  String get prCheckRerun => '다시 실행';

  @override
  String prCheckRerunNamed(String name) {
    return '$name 다시 실행';
  }

  @override
  String prCheckRerunFailed(String name) {
    return '$name을(를) 다시 실행하지 못했습니다';
  }

  @override
  String get prCheckRerunNotRerunnable =>
      '이 검사는 여기서 다시 실행할 수 없습니다. 최신 커밋의 실패하거나 취소된 GitHub Actions 작업만 다시 실행할 수 있습니다.';

  @override
  String get prCheckRerunForbidden =>
      'GitHub가 다시 실행을 허용하지 않았습니다. 리포지토리에 대한 쓰기 권한이 필요하며, GitHub App에는 Actions에 대한 읽기 및 쓰기 권한이 필요합니다.';

  @override
  String get showMore => '더 보기';

  @override
  String get showLess => '간략히';

  @override
  String get backToPullRequests => '풀 리퀘스트로 돌아가기';

  @override
  String get pullRequestNotFound => '풀 리퀘스트를 찾을 수 없습니다';

  @override
  String get pullRequestNotFoundBody => '병합되었거나, 닫혔거나, 이동되었을 수 있습니다.';

  @override
  String get couldntLoadPullRequest => '이 풀 리퀘스트를 로드할 수 없습니다';

  @override
  String get showDetails => '세부 정보 보기';

  @override
  String get noDescriptionProvided => '설명이 없습니다.';

  @override
  String get factsHint => '에이전트가 학습하면 사실이 여기에 표시됩니다.';

  @override
  String get noFactsMatch => '검색과 일치하는 사실이 없습니다';

  @override
  String get memoryLoadError => '메모리를 로드할 수 없습니다';

  @override
  String get sortRecent => '최근';

  @override
  String get sortConfidence => '신뢰도';

  @override
  String get confidenceTooltip =>
      '에이전트가 이 사실이 참이라고 확신하는 정도입니다. 0%에서 100%까지입니다.';

  @override
  String get supersededTooltip => '더 새로운 사실이 이 사실을 대체했습니다.';

  @override
  String get domain => '도메인';

  @override
  String get fitToView => '화면에 맞추기';

  @override
  String get project => '프로젝트';

  @override
  String get newProject => '새 프로젝트';

  @override
  String get editProject => '프로젝트 편집';

  @override
  String get deleteProject => '프로젝트 삭제';

  @override
  String get noProject => '프로젝트 없음';

  @override
  String get allTickets => '모든 티켓';

  @override
  String get projectNamePlaceholder => '프로젝트 이름';

  @override
  String get projectDescriptionPlaceholder => '설명 (선택 사항)';

  @override
  String get projectColorLabel => '색상';

  @override
  String get noProjectsYet => '아직 프로젝트가 없습니다';

  @override
  String get projectTicketsEmpty => '이 프로젝트에 아직 티켓이 없습니다';

  @override
  String get createProject => '프로젝트 만들기';

  @override
  String projectProgress(int done, int total) {
    return '$total개 중 $done개 완료';
  }

  @override
  String deleteProjectConfirm(String name) {
    return '\"$name\"을(를) 삭제할까요? 티켓은 유지되며 프로젝트에서만 제거됩니다.';
  }

  @override
  String get projectStatusActive => '진행 중';

  @override
  String get projectStatusCompleted => '완료됨';

  @override
  String get projectStatusArchived => '보관됨';

  @override
  String get markProjectCompleted => '완료로 표시';

  @override
  String get markProjectActive => '진행 중으로 표시';

  @override
  String get archiveProject => '보관';

  @override
  String get restoreProject => '복원';

  @override
  String get relations => '관계';

  @override
  String get relateTo => '관계 지정';

  @override
  String get relationSubIssueOf => '다음의 하위 이슈…';

  @override
  String get relationParentOf => '다음의 상위 이슈…';

  @override
  String get relationBlockedBy => '다음으로 인해 차단됨…';

  @override
  String get relationBlocking => '다음을 차단 중…';

  @override
  String get relationRelatedTo => '다음과 관련됨…';

  @override
  String get relationDuplicateOf => '다음의 복제…';

  @override
  String get relationGroupParent => '상위';

  @override
  String get relationGroupSubIssues => '하위 이슈';

  @override
  String get relationGroupBlockedBy => '차단됨';

  @override
  String get relationGroupBlocking => '차단 중';

  @override
  String get relationGroupRelated => '관련';

  @override
  String get relationGroupDuplicateOf => '원본';

  @override
  String get relationGroupDuplicatedBy => '복제됨';

  @override
  String get copyId => 'ID 복사';

  @override
  String get ticketIdCopied => '티켓 ID를 복사했습니다';

  @override
  String get searchTicketsHint => '티켓 검색…';

  @override
  String get noMatchingTickets => '일치하는 티켓이 없습니다';

  @override
  String get clearAll => '모두 지우기';

  @override
  String reviewSummary(int prs, int repos) {
    String _temp0 = intl.Intl.pluralLogic(
      repos,
      locale: localeName,
      other: '리포 $repos개',
      one: '리포 1개',
    );
    String _temp1 = intl.Intl.pluralLogic(
      prs,
      locale: localeName,
      other: '$prs개',
      one: '1개',
    );
    return '$_temp0에서 검토 대기 중인 PR $_temp1';
  }

  @override
  String get manageWorkspacesSubtitle =>
      '워크스페이스 이름을 바꾸고 마크를 변경할 수 있습니다. 왼쪽에서 편집할 항목을 선택하세요.';

  @override
  String workspaceReposMembers(int repos, int members) {
    String _temp0 = intl.Intl.pluralLogic(
      repos,
      locale: localeName,
      other: '리포지토리 $repos개',
      one: '리포지토리 1개',
      zero: '리포지토리 없음',
    );
    String _temp1 = intl.Intl.pluralLogic(
      members,
      locale: localeName,
      other: '멤버 $members명',
      one: '멤버 1명',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String get workspaceFactMembers => '멤버';

  @override
  String get identity => '아이덴티티';

  @override
  String get uploadImage => '이미지 업로드';

  @override
  String get failedToSaveLogo =>
      '로고 이미지를 저장하지 못했습니다. 앱이 선택한 파일을 읽을 수 있는지 확인하세요.';

  @override
  String get workspaceLogoHint =>
      'PNG, JPG 또는 GIF, 최대 2MB. 그렇지 않으면 워크스페이스 이니셜을 사용합니다.';

  @override
  String get workspaceNameFieldHelp => '스위처, 브레드크럼, 모든 화면에 표시됩니다.';

  @override
  String get dangerZone => '위험 영역';

  @override
  String get deleteThisWorkspace => '이 워크스페이스 삭제';

  @override
  String deleteWorkspaceLongDescription(String name) {
    return '$name과 리포지토리 연결, 에이전트, 메모리가 영구적으로 삭제됩니다. 되돌릴 수 없습니다.';
  }

  @override
  String get discard => '버리기';

  @override
  String discardChangesQuestion(String name) {
    return '$name의 저장하지 않은 변경 사항을 버리시겠어요?';
  }

  @override
  String get workspaceUpdated => '워크스페이스가 업데이트되었습니다';

  @override
  String get editTitle => '제목 편집';

  @override
  String get editDescription => '설명 편집';

  @override
  String get addDescription => '설명 추가';

  @override
  String get prTitlePlaceholder => '제목';

  @override
  String get prBodyPlaceholder => '설명을 남겨 주세요';

  @override
  String get write => '작성';

  @override
  String get overview => '개요';

  @override
  String get noFilesChanged => '변경된 파일이 없습니다';

  @override
  String get diff => 'Diff';

  @override
  String get preview => '미리보기';

  @override
  String get imageDiffModeTwoUp => '나란히';

  @override
  String get imageDiffModeSwipe => '밀기';

  @override
  String get imageDiffModeDifference => '차이';

  @override
  String imageDiffChangedPercent(String percent) {
    return '$percent% 변경됨';
  }

  @override
  String get imageDiffPictures => '그림';

  @override
  String get imageDiffSource => '소스';

  @override
  String get imageDiffDeleted => '삭제됨';

  @override
  String get imageDiffAdded => '추가됨';

  @override
  String imageDiffDimensions(int width, int height) {
    return 'W: ${width}px | H: ${height}px';
  }

  @override
  String get outdated => '오래됨';

  @override
  String get outdatedComments => '오래된 댓글';

  @override
  String outdatedCountLabel(int count) {
    return '오래된 $count개';
  }

  @override
  String get prTemplateLabel => '템플릿';

  @override
  String get prTemplateDefault => '기본';

  @override
  String get addReviewers => '리뷰어 추가';

  @override
  String get reRequestReview => '리뷰 다시 요청';

  @override
  String reRequestReviewFor(String label) {
    return '$label에게 리뷰 다시 요청';
  }

  @override
  String get addAssignees => '담당자 추가';

  @override
  String get addLabels => '레이블 추가';

  @override
  String get searchLabels => '레이블 검색…';

  @override
  String get noMatchingLabels => '일치하는 레이블 없음';

  @override
  String removeLabel(String label) {
    return '$label 제거';
  }

  @override
  String get searchUsers => '사람 검색…';

  @override
  String get searchReviewers => '사람과 팀 검색…';

  @override
  String get usersSectionLabel => '사람';

  @override
  String get userStatusBusy => '바쁨';

  @override
  String get teamsSectionLabel => '팀';

  @override
  String get suggestedReviewers => '추천 리뷰어';

  @override
  String get noMatchingUsers => '일치하는 사람이 없습니다';

  @override
  String get noMatchingReviewers => '일치하는 항목이 없습니다';

  @override
  String get requiredByCodeOwners => '코드 오너 필수';

  @override
  String get reviewRequestedWhenReady => '리뷰 준비 완료로 표시되면 리뷰 요청';

  @override
  String get codeOwnerOfFile => '이 파일의 코드 오너입니다';

  @override
  String get prFilterOwnedFilesOnly => '내가 코드 오너인 파일만';

  @override
  String reviewedOnBehalfOf(String login) {
    return '$login 대신';
  }

  @override
  String get team => '팀';

  @override
  String get markdownBold => '굵게';

  @override
  String get markdownItalic => '기울임';

  @override
  String get markdownHeading => '제목';

  @override
  String get markdownBulletList => '글머리 기호 목록';

  @override
  String get markdownChecklist => '체크리스트';

  @override
  String get markdownCode => '코드';

  @override
  String get markdownLink => '링크';

  @override
  String get markdownQuote => '인용';

  @override
  String get markdownTabIndentHint =>
      '여기서는 Tab이 들여쓰기를 합니다. Esc를 누른 다음 Tab을 누르면 다음 컨트롤로 이동합니다.';

  @override
  String get messageAuthorYou => '나';

  @override
  String systemMessageLabel(String content) {
    return '시스템: $content';
  }

  @override
  String retryUploadNamed(String name) {
    return '$name 업로드 재시도';
  }

  @override
  String selectItemNamed(String name) {
    return '$name 선택';
  }

  @override
  String get linkPullRequest => '풀 리퀘스트 연결';

  @override
  String get addRelation => '관계 추가';

  @override
  String get playbackPosition => '재생 위치';

  @override
  String get prNewChangesRefreshDiff => '새 변경 사항 — diff 새로 고침';

  @override
  String get notificationsDeliverySchedule => '전달 일정';

  @override
  String get notificationsDeliveryScheduleSubtitle =>
      '긴급하지 않은 알림을 묶어서 전달하는 방식입니다.';

  @override
  String get notificationsDeliveryRealtime => '실시간';

  @override
  String get notificationsDeliveryEvery2Hours => '2시간마다';

  @override
  String get notificationsDeliveryDailyDigest => '일일 요약';

  @override
  String get notificationsQuietHours => '방해 금지 시간';

  @override
  String notificationsQuietHoursOn(String start, String end) {
    return '긴급하지 않은 알림을 $start–$end 동안 보류합니다.';
  }

  @override
  String get notificationsQuietHoursOff => '긴급하지 않은 알림을 언제든 받습니다.';

  @override
  String get toolCalls => '도구 호출';

  @override
  String get markdownSupported => 'Markdown을 지원합니다';

  @override
  String get markdownAttachImages => '클릭하여 이미지를 추가하세요';

  @override
  String failedToUpdateTitle(String error) {
    return '제목을 업데이트하지 못했습니다: $error';
  }

  @override
  String failedToUpdateDescription(String error) {
    return '설명을 업데이트하지 못했습니다: $error';
  }

  @override
  String failedToUpdateReviewers(String error) {
    return '리뷰어를 업데이트하지 못했습니다: $error';
  }

  @override
  String failedToUpdateAssignees(String error) {
    return '담당자를 업데이트하지 못했습니다: $error';
  }

  @override
  String failedToUpdateLabels(String error) {
    return '레이블을 업데이트할 수 없습니다: $error';
  }

  @override
  String get discardChangesConfirm => '변경 사항을 취소할까요?';

  @override
  String get newPr => '새 PR';

  @override
  String get openPullRequest => '풀 리퀘스트 열기';

  @override
  String get composePrSubtitle => '푸시한 브랜치에서 엽니다. 에이전트나 티켓은 관여하지 않습니다';

  @override
  String get createAsDraft => '초안으로 만들기';

  @override
  String get composePrPickBranches => '변경 사항을 미리 보려면 베이스와 비교 브랜치를 선택하세요.';

  @override
  String get composePrNothingToCompare => '이 브랜치 사이에 변경 사항이 없습니다.';

  @override
  String get repository => '리포지토리';

  @override
  String get baseBranchLabel => '베이스';

  @override
  String get compareBranchLabel => '비교';

  @override
  String get selectBranch => '브랜치 선택';

  @override
  String get navMeetings => '회의';

  @override
  String get meetingsNoWorkspace => '회의를 보려면 워크스페이스를 선택하세요.';

  @override
  String get meetingsEmpty => '아직 회의가 없습니다';

  @override
  String get meetingsEmptyHint =>
      '첫 회의를 녹음하세요. 오디오는 이 기기에 남고, 에이전트가 노트, 결정 사항, 할 일로 정리합니다.';

  @override
  String get meetingNotesHint => '간단히 메모해 두세요. 회의가 끝나면 에이전트가 내용을 확장합니다.';

  @override
  String get meetingSpeakerMe => '나';

  @override
  String get meetingStatusRecording => '녹음 중';

  @override
  String get meetingStatusPaused => '일시 중지됨';

  @override
  String get meetingStatusProcessing => '처리 중';

  @override
  String get meetingStatusDone => '완료';

  @override
  String get meetingStatusFailed => '실패';

  @override
  String get meetingsSubtitle => '이 기기에서 녹음·전사한 뒤 에이전트가 요약합니다.';

  @override
  String get meetingsRecordMeeting => '회의 녹음';

  @override
  String meetingsProcessingNow(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '지금 $count건 처리 중',
      one: '지금 1건 처리 중',
    );
    return '$_temp0';
  }

  @override
  String get meetingsLiveOpen => '녹음 열기';

  @override
  String get meetingTemplateShort => '템플릿';

  @override
  String get meetingsFilterAll => '전체';

  @override
  String get meetingsFilterDone => '완료';

  @override
  String get meetingsFilterProcessing => '처리 중';

  @override
  String get meetingsSearchHint => '제목, 사람, 앱으로 필터…';

  @override
  String get meetingsBucketToday => '오늘';

  @override
  String get meetingsBucketYesterday => '어제';

  @override
  String get meetingsBucketEarlierThisWeek => '이번 주 초';

  @override
  String get meetingsBucketLastWeek => '지난주';

  @override
  String get meetingsBucketOlder => '이전';

  @override
  String meetingsDecisionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '결정 사항 $count건',
      one: '결정 사항 1건',
    );
    return '$_temp0';
  }

  @override
  String meetingsActionItemsProgress(int done, int total) {
    return '$done / $total개 할 일';
  }

  @override
  String get meetingsTranscribing => '전사 및 요약 중…';

  @override
  String get meetingsOpenAction => '열기';

  @override
  String get meetingsStopProcessing => '중지';

  @override
  String get meetingsStillTranscribing => '아직 전사 중입니다. 완료되면 요약이 표시됩니다.';

  @override
  String get meetingsNoMatch => '일치하는 회의가 없습니다';

  @override
  String get meetingsNoMatchHint => '다른 필터나 검색어를 사용해 보세요.';

  @override
  String get meetingBackAllMeetings => '모든 회의';

  @override
  String get meetingReRunSummary => '요약 다시 실행';

  @override
  String get meetingExport => '내보내기';

  @override
  String get meetingAugmentingBanner =>
      '트랜스크립트에서 노트를 보강하는 중 — 결정 사항과 액션 아이템을 추출하고 있습니다…';

  @override
  String get meetingTabNotes => '노트';

  @override
  String get meetingTabTranscript => '트랜스크립트';

  @override
  String get meetingTabActionItems => '액션 아이템';

  @override
  String get meetingTabDecisions => '결정 사항';

  @override
  String get meetingNotesEnhancedToggle => '보강됨';

  @override
  String get meetingNotesYoursToggle => '내 노트';

  @override
  String get meetingEnhancedByAgent => '에이전트가 보강함 · 트랜스크립트 기반';

  @override
  String get meetingEnhancedPending => '에이전트가 아직 이 요약을 작성하고 있습니다.';

  @override
  String get meetingNotesEmpty => '보강된 노트가 아직 없습니다.';

  @override
  String get meetingNotesSavedLocally => '로컬에 저장됨';

  @override
  String get meetingNotesSaving => '저장 중…';

  @override
  String get meetingViewFullTranscript => '전체 트랜스크립트 보기';

  @override
  String get meetingTranscriptSearchHint => '트랜스크립트 검색…';

  @override
  String get meetingSpeakerEveryone => '모두';

  @override
  String get meetingSpeakerOthers => '기타';

  @override
  String get meetingTranscriptEmpty => '트랜스크립트가 아직 없습니다.';

  @override
  String get meetingActionItemsEmpty => '추출된 액션 아이템이 없습니다.';

  @override
  String get meetingActionItemFrom => '이 미팅에서';

  @override
  String get meetingCreateTicket => '티켓 만들기';

  @override
  String meetingTicketCreated(String key) {
    return '티켓 $key을 만들고 전달했습니다.';
  }

  @override
  String get meetingTicketFailed => '티켓을 만들지 못했습니다.';

  @override
  String get meetingDecisionsEmpty => '기록된 결정 사항이 없습니다.';

  @override
  String get meetingEditTitle => '제목 편집';

  @override
  String get meetingTitleLabel => '제목';

  @override
  String get meetingAddActionItem => '액션 아이템 추가';

  @override
  String get meetingEditActionItem => '액션 아이템 편집';

  @override
  String get meetingDeleteActionItem => '액션 아이템 삭제';

  @override
  String get meetingActionItemContentLabel => '액션 아이템';

  @override
  String get meetingActionItemContentHint => '무엇을 해야 하나요?';

  @override
  String get meetingActionItemOwnerLabel => '담당자';

  @override
  String get meetingActionItemOwnerHint => '담당자는 누구인가요? (선택)';

  @override
  String get meetingAddDecision => '결정 사항 추가';

  @override
  String get meetingEditDecision => '결정 사항 편집';

  @override
  String get meetingDeleteDecision => '결정 사항 삭제';

  @override
  String get meetingDecisionContentLabel => '결정 사항';

  @override
  String get meetingDecisionContentHint => '무엇을 결정했나요?';

  @override
  String get meetingReRunStarted => '트랜스크립트로 요약을 다시 실행하는 중…';

  @override
  String get meetingReRunNoTranscript => '요약할 트랜스크립트가 아직 없습니다.';

  @override
  String get meetingNotesEmptyDescription => '트랜스크립트에서 생성하거나 직접 작성하세요.';

  @override
  String get meetingNotesGenerate => '노트 생성';

  @override
  String get meetingNotesWriteOwn => '직접 작성';

  @override
  String get meetingNothingTranscribed => '트랜스크립트로 변환된 내용이 없습니다.';

  @override
  String get meetingNothingTranscribedDescription =>
      '요약할 트랜스크립트는 없지만 내 노트는 계속 작성할 수 있습니다.';

  @override
  String get meetingOverviewSpeakers => '화자';

  @override
  String get meetingOverviewSpeakersEmpty => '트랜스크립트가 생기면 화자별 발언 시간이 표시됩니다.';

  @override
  String meetingOverviewMoreSpeakers(int count) {
    return '+$count명 더';
  }

  @override
  String meetingOverviewSpeakerShare(
    String name,
    String share,
    String duration,
  ) {
    return '$name: 발언 시간의 $share, $duration';
  }

  @override
  String get meetingOverviewActionItemsAllDone => '모든 액션 아이템을 완료했습니다.';

  @override
  String meetingOverviewViewAll(int count) {
    return '모두 보기($count)';
  }

  @override
  String get meetingExportCopied => '노트를 Markdown으로 클립보드에 복사했습니다.';

  @override
  String get meetingExportSaved => '미팅을 내보냈습니다.';

  @override
  String meetingExportFailed(String error) {
    return '내보내기에 실패했습니다: $error';
  }

  @override
  String get meetingExportNothing => '내보낼 내용이 아직 없습니다.';

  @override
  String get meetingPlaybackPlay => '재생';

  @override
  String get meetingPlaybackPause => '일시정지';

  @override
  String get meetingPlaybackUnavailable => '이 기기에서는 오디오를 재생할 수 없습니다.';

  @override
  String get meetingDetectedTitle => '미팅이 감지됨';

  @override
  String meetingDetectedSubtitle(String label) {
    return '\"$label\"이 진행 중인 것 같습니다. 녹음할까요?';
  }

  @override
  String get meetingDetectedSubtitleGeneric => '미팅이 진행 중인 것 같습니다. 녹음할까요?';

  @override
  String get meetingDetectedDismiss => '닫기';

  @override
  String get meetingAutoStopTitle => '미팅이 끝난 것 같습니다. 녹음을 중지할까요?';

  @override
  String get meetingAutoStopStop => '중지';

  @override
  String get meetingAutoStopKeep => '계속 녹음';

  @override
  String get meetingAutoDetect => '미팅 자동 감지';

  @override
  String get meetingAutoDetectDescription =>
      '캘린더와 화상 회의 앱을 확인하고, 미팅이 시작되면 녹음을 제안합니다.';

  @override
  String get meetingsRecordingCrumb => '녹음 중…';

  @override
  String get meetingRecordTitleHint => '미팅 제목';

  @override
  String get meetingRecordTappingLabel => '탭핑:';

  @override
  String get meetingRecordMic => '마이크';

  @override
  String get meetingRecordSystemAudio => '시스템 오디오';

  @override
  String get meetingRecordPause => '일시 정지';

  @override
  String get meetingRecordResume => '다시 시작';

  @override
  String get meetingRecordStop => '중지하고 요약';

  @override
  String get meetingRecordYourNotes => '내 메모';

  @override
  String get meetingRecordNotesPlaceholder =>
      '들으면서 입력하세요. 짧은 메모만으로도 충분합니다. 중지하면 에이전트가 트랜스크립트를 바탕으로 내용을 확장합니다.';

  @override
  String get meetingRecordLiveTranscript => '실시간 트랜스크립트';

  @override
  String get meetingRecordDecoding => '기기에서 디코딩 중';

  @override
  String get meetingRecordListening =>
      '듣는 중… 1~2초 안에 음성이 여기에 표시되며, 나 / 다른 사람으로 태그가 붙습니다.';

  @override
  String get meetingRecordPausedHint => '일시 정지됨 — 다시 시작할 때까지 오디오는 무시됩니다.';

  @override
  String get meetingRecordNotActive => '진행 중인 녹음이 없습니다.';

  @override
  String get meetingHudRecording => '녹음 중';

  @override
  String get meetingHudPaused => '일시 정지됨';

  @override
  String get meetingHudOpen => '열기';

  @override
  String get meetingHudStop => '중지';

  @override
  String get meetingToolbarPopOut => '팝아웃';

  @override
  String get meetingToolbarHoldToStop => '길게 눌러 녹음 중지';

  @override
  String get meetingToolbarSemanticLabel => '회의 녹음 도구 모음';

  @override
  String get orchestrate => '오케스트레이션';

  @override
  String get messageFailed => '실행 실패';

  @override
  String get turnLimitReached => '턴 한도에 도달해 중지되었습니다. 계속하려면 답장하세요';

  @override
  String get retried => '재시도함';

  @override
  String replyingTo(String name) {
    return '$name에게 답장 중';
  }

  @override
  String get transcriptThinking => '생각 중…';

  @override
  String transcriptThoughtFor(String duration) {
    return '$duration 동안 생각함';
  }

  @override
  String get transcriptStatusMakingEdits => '수정 중…';

  @override
  String get transcriptStatusReadingFiles => '파일 읽는 중…';

  @override
  String get transcriptStatusSearching => '코드베이스 검색 중…';

  @override
  String get transcriptStatusRunningCommands => '명령 실행 중…';

  @override
  String get transcriptStatusResponding => '응답 중…';

  @override
  String transcriptStatusRunningTool(String tool) {
    return '$tool 실행 중…';
  }

  @override
  String get transcriptInput => '입력';

  @override
  String get transcriptOutput => '출력';

  @override
  String get transcriptErrorLabel => '오류';

  @override
  String get transcriptSandboxBlocked => '샌드박스가 작업을 차단했습니다';

  @override
  String transcriptShowFullOutput(int kb) {
    return '전체 출력 보기 (+$kb KB)';
  }

  @override
  String transcriptShowAllLines(int count) {
    return '전체 $count줄 보기';
  }

  @override
  String transcriptShowingFirstLines(int count) {
    return '처음 $count줄 표시 중';
  }

  @override
  String get transcriptGrepNoMatches => '일치 항목 없음';

  @override
  String transcriptGrepStats(int matches, int files) {
    String _temp0 = intl.Intl.pluralLogic(
      matches,
      locale: localeName,
      other: '일치 $matches개',
      one: '일치 1개',
    );
    String _temp1 = intl.Intl.pluralLogic(
      files,
      locale: localeName,
      other: '파일 $files개',
      one: '파일 1개',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String meetingSpeakerPerson(int number) {
    return '사람 $number';
  }

  @override
  String get meetingRenameSpeakerTooltip => '화자 이름 바꾸기';

  @override
  String get meetingRenameSpeakerTitle => '화자 이름 바꾸기';

  @override
  String get meetingSpeakerNameLabel => '이름';

  @override
  String get meetingSpeakerSuggestFromCalendar => '이 미팅의 초대 대상에서';

  @override
  String get meetingRenameSpeakerApplyAll => '이 화자의 모든 블록에 적용';

  @override
  String get meetingRenameSpeakerScopeHint => '끄면 선택한 줄만 이름이 바뀝니다.';

  @override
  String get meetingLinkEvent => '이벤트에 연결';

  @override
  String get meetingChangeEvent => '이벤트 변경';

  @override
  String get meetingLinkEventTitle => '캘린더 이벤트에 연결';

  @override
  String get meetingLinkEventSearchHint => '이벤트 검색';

  @override
  String get meetingLinkEventEmpty => '근처 캘린더 이벤트가 없습니다';

  @override
  String get meetingUnlinkEvent => '연결 해제';

  @override
  String get calendarLinkExistingMeeting => '기존 미팅에 연결';

  @override
  String get calendarLinkMeetingTitle => '미팅 연결';

  @override
  String get calendarLinkMeetingSearchHint => '미팅 검색';

  @override
  String get calendarLinkMeetingEmpty => '연결할 미팅이 없습니다';

  @override
  String get meetingRenameSpeakerFailed => '화자 이름을 바꾸지 못했습니다';

  @override
  String get calendarLinkUpdateFailed => '캘린더 연결을 업데이트하지 못했습니다';

  @override
  String get rename => '이름 바꾸기';

  @override
  String get notNow => '나중에';

  @override
  String get meetingSaveVoiceProfileTitle => '음성 프로필을 저장할까요?';

  @override
  String meetingSaveVoiceProfileBody(String name) {
    return '$name의 음성지문을 저장하면 이후 미팅에서 자동으로 인식합니다.';
  }

  @override
  String meetingVoiceProfileSaved(String name) {
    return '$name의 음성 프로필을 저장했습니다';
  }

  @override
  String get meetingVoiceProfileSaveFailed => '음성 프로필을 저장하지 못했습니다';

  @override
  String get voiceProfilesSection => '음성 프로필';

  @override
  String get voiceProfilesDescription => '저장한 목소리는 이후 미팅에서 자동으로 인식됩니다.';

  @override
  String get voiceProfilesEmpty =>
      '아직 저장된 목소리가 없습니다. 미팅 기록에서 화자 이름을 지정한 다음 \"음성 프로필 저장\"을 선택하세요.';

  @override
  String voiceProfileSamples(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '샘플 $count개',
      one: '샘플 1개',
    );
    return '$_temp0';
  }

  @override
  String get renameVoiceProfileTitle => '음성 프로필 이름 바꾸기';

  @override
  String get deleteVoiceProfileTitle => '음성 프로필을 삭제할까요?';

  @override
  String deleteVoiceProfileBody(String name) {
    return '$name 인식을 중지할까요? 저장된 음성지문은 삭제됩니다. 지난 미팅에 이미 적용된 이름은 유지됩니다.';
  }

  @override
  String get connectedLabel => '연결됨';

  @override
  String get ideTabGeneral => '일반';

  @override
  String get ideTabExplorer => '탐색기';

  @override
  String get ideTabSourceControl => '소스 제어';

  @override
  String get generalSectionTodos => '할 일';

  @override
  String get generalSectionGoals => '목표';

  @override
  String get goalRunStatusActive => '진행 중';

  @override
  String get goalRunStatusPaused => '일시 중지됨';

  @override
  String get goalRunStatusCompleted => '완료됨';

  @override
  String get goalRunStatusFailed => '실패';

  @override
  String get goalRunStatusCancelled => '취소됨';

  @override
  String get goalRunStatusBudgetExhausted => '예산 소진됨';

  @override
  String get goalRunPause => '목표 일시 중지';

  @override
  String get goalRunResume => '목표 재개';

  @override
  String goalRunResumeRaise(String cap) {
    return '재개 · 한도를 $cap으로 올리기';
  }

  @override
  String get goalRunStop => '목표 중지';

  @override
  String get generalSectionAgents => '에이전트';

  @override
  String get generalSectionTerminals => '터미널';

  @override
  String get generalTodosEmpty => '할 일이 없습니다';

  @override
  String agentsPanelStopChild(String title) {
    return '$title 중지';
  }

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
  String agentMessageOpenConversation(String title) {
    return '$title 열기';
  }

  @override
  String get generalTerminalsEmpty => '열린 터미널이 없습니다';

  @override
  String get generalSectionBrowsers => '브라우저';

  @override
  String get generalSectionComputers => '컴퓨터';

  @override
  String get generalBrowsersEmpty => '열린 브라우저가 없습니다';

  @override
  String get generalComputersEmpty => '열린 컴퓨터가 없습니다';

  @override
  String get generalSectionPhones => '휴대폰';

  @override
  String get generalPhonesEmpty => '열린 폰이 없습니다';

  @override
  String get pauseAgent => '에이전트 일시 중지';

  @override
  String get resumeAgent => '에이전트 재개';

  @override
  String get agentCannotPause => '이 에이전트는 일시 중지할 수 없습니다. 대신 중지하세요.';

  @override
  String get goalClear => '목표 지우기';

  @override
  String get undoLabelGoalClear => '목표 지우기';

  @override
  String get todoStatusPending => '시작 전';

  @override
  String get todoStatusInProgress => '진행 중';

  @override
  String get todoStatusCompleted => '완료';

  @override
  String get reorderTodo => '할 일 순서 변경';

  @override
  String get focusTerminal => '터미널에 포커스';

  @override
  String get focusMachine => '머신에 포커스';

  @override
  String get focusBrowser => '브라우저에 포커스';

  @override
  String get todoEditorTitle => '할 일 편집';

  @override
  String get todoEditorHint =>
      '한 줄에 항목 하나. 시작 전은 - [ ], 진행 중은 - [~], 완료는 - [x]를 사용하세요.';

  @override
  String get todoNeedsText => '명령 뒤에 텍스트를 추가하세요';

  @override
  String get todoNotFound => '일치하는 할 일이 없습니다';

  @override
  String get todoCleared => '할 일 목록을 지웠습니다';

  @override
  String get todoNothingToCopy => '복사할 항목이 없습니다';

  @override
  String todoAdded(String content) {
    return '\"$content\"을(를) 추가했습니다';
  }

  @override
  String todoStarted(String content) {
    return '\"$content\"을(를) 시작했습니다';
  }

  @override
  String todoCompleted(String content) {
    return '\"$content\"을(를) 완료했습니다';
  }

  @override
  String todoRemoved(String content) {
    return '\"$content\"을(를) 삭제했습니다';
  }

  @override
  String todoCopied(int count) {
    return '$count개 항목을 복사했습니다';
  }

  @override
  String todoImported(int count) {
    return '$count개 항목을 가져왔습니다';
  }

  @override
  String todoUnknownSubcommand(String name) {
    return '알 수 없는 할 일 명령 \"$name\"';
  }

  @override
  String get terminal => '터미널';

  @override
  String get ideCloseTab => '탭 닫기';

  @override
  String get ideReopenClosedTab => '닫힌 탭 다시 열기';

  @override
  String get ideSplitEditor => '편집기 분할';

  @override
  String get ideSplitRight => '오른쪽으로 분할';

  @override
  String get ideSplitDown => '아래로 분할';

  @override
  String get ideSplitLeft => '왼쪽으로 분할';

  @override
  String get ideSplitUp => '위로 분할';

  @override
  String get ideCloseGroup => '그룹 닫기';

  @override
  String get ideCloseOthers => '다른 탭 닫기';

  @override
  String get ideCloseToRight => '오른쪽 탭 닫기';

  @override
  String get ideCloseSaved => '저장된 탭 닫기';

  @override
  String get ideCloseAll => '모두 닫기';

  @override
  String get ideSplit => '분할';

  @override
  String get ideToggleSidebar => '사이드바 전환';

  @override
  String get ideNewTab => '편집기 열기';

  @override
  String get ideNewTabMenu => '새 탭';

  @override
  String ideReviewCodeInRepo(String repo) {
    return '코드 검토 ($repo)';
  }

  @override
  String get ideRevertConfirmTitle => '변경 사항 되돌리기';

  @override
  String get ideRevertUntracked => '추적되지 않은 파일은 되돌릴 수 없습니다';

  @override
  String get ideRevertFailed => '파일을 되돌리지 못했습니다. 대화 워크트리를 사용할 수 없을 수 있습니다.';

  @override
  String ideRevertSomeSkipped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '파일 $count개',
      one: '파일 1개',
    );
    return '$_temp0를 되돌리지 못했습니다(추적되지 않음).';
  }

  @override
  String get ideSearchMatchCase => '대/소문자 구분';

  @override
  String get ideSearchWholeWord => '단어 단위';

  @override
  String get ideSearchRegex => '정규식';

  @override
  String get ideSearchFilters => '검색 필터';

  @override
  String get ideSearchFilesToInclude => '포함할 파일';

  @override
  String get ideSearchFilesToExclude => '제외할 파일';

  @override
  String get ideNoOpenTabs => '열린 탭이 없습니다. +로 여세요.';

  @override
  String get ideBrowserAddressHint => '주소 입력 또는 검색';

  @override
  String get ideSimpleWebBrowser => '간단한 웹 브라우저';

  @override
  String get ideWebBrowser => '웹 브라우저';

  @override
  String get ideBrowserEnterUrl => '주소 표시줄에 URL을 입력하여 탐색을 시작하세요';

  @override
  String get ideCodeServer => '편집기';

  @override
  String ideUnsavedChangesTitle(String fileName) {
    return '$fileName의 변경 사항을 저장할까요?';
  }

  @override
  String get ideUnsavedChangesBody => '저장하지 않으면 변경 사항이 사라집니다.';

  @override
  String get ideDontSave => '저장 안 함';

  @override
  String get editorAutoSave => '자동 저장';

  @override
  String get editorAutoSaveDescription => '임베디드 편집기의 변경 사항을 자동으로 저장합니다.';

  @override
  String get editorAutoSaveOff => '끄기';

  @override
  String get editorAutoSaveAfterDelay => '지연 후';

  @override
  String get editorAutoSaveOnFocusChange => '포커스 변경 시';

  @override
  String get ideCodeServerUnavailable => '이 서버에서 code-server를 사용할 수 없습니다';

  @override
  String get ideCodeServerUnavailableHint =>
      '서버 호스트에 code-server(coder/code-server)를 설치한 다음 편집기를 다시 여세요.';

  @override
  String get ideCodeServerInstalling => '편집기를 준비하는 중…';

  @override
  String get ideCodeServerOpenInBrowser => '브라우저에서 편집기 열기';

  @override
  String get ideCodeServerError => '편집기를 열 수 없습니다';

  @override
  String get paneSuspendedCaption => '리소스 절약을 위해 일시 중단됨 — 포커스하면 다시 로드됩니다';

  @override
  String get ideFolderLoadFailed => '이 폴더를 불러올 수 없습니다';

  @override
  String get ideFileSearchFailed => '파일을 검색할 수 없습니다';

  @override
  String get ideSearchInFiles => '파일에서 검색';

  @override
  String get ideNoContentMatches => '일치 항목 없음';

  @override
  String get ideSourceControlCreatePr => '풀 리퀘스트 만들기';

  @override
  String get ideSourceControlNoChanges => '변경 사항 없음';

  @override
  String get noReposInConversation => '이 대화에 리포지토리가 없습니다';

  @override
  String get ideSourceControlNoSpace => '대화를 열어 변경 사항을 확인하세요';

  @override
  String get ideFileLoading => '불러오는 중…';

  @override
  String get ideFileBinary => '바이너리 파일';

  @override
  String get mcpApprovalMode => '도구 승인';

  @override
  String get mcpApprovalModeDescription =>
      'MCP 엔드포인트를 통해 또는 에이전트가 호출하는 Control Center 자체 도구 중 확인 없이 실행되는 작업을 선택합니다. 읽기는 항상 허용되며, 상위 단계는 확인을 요청합니다. 실행 안의 서버는 해당 실행의 작업 정책을 따릅니다.';

  @override
  String get mcpApprovalAlwaysAsk => '항상 묻기';

  @override
  String get mcpApprovalWrite => '쓰기 자동 승인';

  @override
  String get mcpApprovalYolo => '모두 자동 승인';

  @override
  String get mcpReconnect => '다시 연결';

  @override
  String get mcpStatusConnected => '연결됨';

  @override
  String get mcpStatusConnecting => '연결 중…';

  @override
  String get mcpStatusNeedsAuth => '승인 필요';

  @override
  String get mcpStatusFailed => '실패';

  @override
  String get mcpStatusCircuitOpen => '일시 중지됨';

  @override
  String get mcpStatusDisabled => '사용 안 함';

  @override
  String get providersAndModels => '프로바이더 및 모델';

  @override
  String get providersAndModelsDescription =>
      '내장 에이전트가 사용할 수 있는 모든 프로바이더를 나열합니다. API 키를 설정하거나 브라우저로 로그인한 뒤, 연결된 각 프로바이더의 모델과 요금을 확인하고 이 워크스페이스에서 사용할 프로바이더를 관리하세요.';

  @override
  String get syncNow => '지금 동기화';

  @override
  String syncNowResult(int applied, int failed) {
    return '동기화 완료 — $applied개 적용, $failed개 실패';
  }

  @override
  String syncNowFailed(String error) {
    return '동기화 실패: $error';
  }

  @override
  String get denied => '거부됨';

  @override
  String get allowed => '허용됨';

  @override
  String allowProviderSemantic(String provider) {
    return '$provider 허용';
  }

  @override
  String enabledViaEnv(String key) {
    return '$key(으)로 사용 설정됨';
  }

  @override
  String costPerMillion(String input, String output) {
    return '1M당 $input / $output';
  }

  @override
  String contextTokens(String tokens) {
    return '컨텍스트 $tokens';
  }

  @override
  String get subscriptionUsage => '구독 사용량';

  @override
  String get subscriptionUsageUnavailable => '사용할 수 없음';

  @override
  String get subscriptionUsageExhausted => '할당량 소진';

  @override
  String get subscriptionUsageSignInRequired => '다시 로그인하세요';

  @override
  String get subscriptionUsageSignInExpired => '로그인이 만료되었습니다. 다음 실행 시 갱신됩니다';

  @override
  String subscriptionUsagePercentUsed(int percent) {
    return '$percent% 사용됨';
  }

  @override
  String resetsIn(String duration) {
    return '재설정까지 $duration';
  }

  @override
  String get feedbackHelpful => '도움이 되었습니다';

  @override
  String get feedbackNotHelpful => '도움이 되지 않았습니다';

  @override
  String get modeAgent => '에이전트';

  @override
  String get modePlan => '계획';

  @override
  String get modeReview => '리뷰';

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
  String get editorTheme => '에디터 테마';

  @override
  String get editorThemeDescription =>
      'VS Code 색 테마를 가져와 내장 diff와 에디터가 IDE와 맞춰지도록 합니다.';

  @override
  String get editorThemePasteHint => 'VS Code 색 테마 JSON 파일 내용을 붙여넣으세요';

  @override
  String get editorThemeImported => '테마를 가져왔습니다';

  @override
  String get editorThemeInvalid => '올바른 VS Code 테마가 아닌 것 같습니다';

  @override
  String get importTheme => '테마 가져오기';

  @override
  String get clearTheme => '테마 지우기';

  @override
  String get openInDiffViewer => 'diff 뷰어에서 열기';

  @override
  String get shellCommand => '명령';

  @override
  String get shellOutput => '출력';

  @override
  String get revertToHere => '여기까지 되돌리기';

  @override
  String get revertConfirmBody =>
      '이 지점 이후의 메시지를 숨기고 에이전트의 파일 변경을 이 턴까지 되돌릴까요? 실행 취소할 수 있습니다.';

  @override
  String get revert => '되돌리기';

  @override
  String get revertedToHere => '여기까지 되돌렸습니다';

  @override
  String get nothingToRevert => '되돌릴 내용이 없습니다';

  @override
  String get undoRevert => '되돌리기 취소';

  @override
  String get revertUndone => '되돌리기를 취소했습니다';

  @override
  String get systemBehavior => '시스템 동작';

  @override
  String get keepAwakeTitle => '에이전트 실행 중 컴퓨터 절전 방지';

  @override
  String get keepAwakeOnSubtitle => '에이전트가 작업하는 동안 컴퓨터가 절전 모드로 전환되지 않습니다';

  @override
  String get keepAwakeOffSubtitle => '에이전트가 작업 중이어도 컴퓨터가 절전 모드로 전환될 수 있습니다';

  @override
  String get spaces => '스페이스';

  @override
  String get spacesHomeDescription => '목록에서 스페이스를 선택하거나 새로 만드세요.';

  @override
  String get noSpacesYet => '아직 스페이스가 없습니다';

  @override
  String get newSpace => '새 스페이스';

  @override
  String get spaceName => '스페이스 이름';

  @override
  String get spaceReposHint => '포함할 리포';

  @override
  String get newSpaceFolder => '새 폴더';

  @override
  String get folderName => '폴더 이름';

  @override
  String get spaceFolderNone => '폴더 없음';

  @override
  String get spaceFolderField => '폴더';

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
  String get noSpaceFoldersYet => '아직 폴더가 없습니다';

  @override
  String get spaceFolderPin => '폴더 고정';

  @override
  String get spaceFolderUnpin => '폴더 고정 해제';

  @override
  String get spaceFolderCustomize => '사용자 지정…';

  @override
  String get spaceFolderCustomizeTitle => '폴더 사용자 지정';

  @override
  String get spaceFolderIconKindIcon => '아이콘';

  @override
  String get spaceFolderIconKindEmoji => '이모지';

  @override
  String get spaceFolderIconKindMonogram => '모노그램';

  @override
  String get spaceFolderEmojiHint => '이모지를 입력하거나 붙여넣기';

  @override
  String get spaceFolderMonogramHint => '글자 1~3개';

  @override
  String get spaceFolderRemoveIcon => '아이콘 제거';

  @override
  String get spaceFolderNoIconsMatch => '일치하는 아이콘 없음';

  @override
  String get spaceFolderColor => '색상';

  @override
  String get spaceFolderColorNeutral => '기본';

  @override
  String get spaceFolderColorRed => '빨강';

  @override
  String get spaceFolderColorOrange => '주황';

  @override
  String get spaceFolderColorAmber => '호박색';

  @override
  String get spaceFolderColorGreen => '초록';

  @override
  String get spaceFolderColorTeal => '청록';

  @override
  String get spaceFolderColorBlue => '파랑';

  @override
  String get spaceFolderColorPurple => '보라';

  @override
  String get spaceFolderColorPink => '분홍';

  @override
  String get spaceFolderPinnedTooltip => '고정됨';

  @override
  String get spaceFolderSharedTooltip => '공유됨';

  @override
  String spaceFolderShareTitle(String name) {
    return '\"$name\" 공유';
  }

  @override
  String get spaceFolderShareSubtitle =>
      '공유하기 전까지는 비공개입니다. 공유한 사람은 저장소 접근 권한이 허용하는 범위에서 폴더 안의 스페이스를 열 수 있습니다.';

  @override
  String get spaceFolderShareWorkspaceDesc => '이 워크스페이스의 모든 사람이 이 폴더를 볼 수 있습니다';

  @override
  String get spaceFolderShareAddPerson => '사람 추가';

  @override
  String get spaceFolderShareRole => '역할';

  @override
  String get sidebarMoveUp => '위로 이동';

  @override
  String get sidebarMoveDown => '아래로 이동';

  @override
  String get spaceSortTooltip => '스페이스 정렬';

  @override
  String get spaceSortSection => '정렬 기준';

  @override
  String get spaceSortLastUserMessage => '마지막 사용자 메시지';

  @override
  String get spaceSortCreatedAt => '생성일';

  @override
  String get spaceSortManual => '직접 정렬';

  @override
  String get spaceFolderDenied => '이 폴더는 변경할 수 없습니다.';

  @override
  String get spaceFolderLocked =>
      '이 폴더를 편집할 수 있거나 스페이스를 공유할 수 있는 사람만 스페이스를 폴더 밖으로 꺼낼 수 있습니다.';

  @override
  String get spaceFolderNeedsShare =>
      '이 스페이스를 옮기면 읽을 수 있는 사람이 바뀝니다. 스페이스를 공유할 수 있는 사람만 옮길 수 있습니다.';

  @override
  String get spaceFolderActionFailed => '폴더를 업데이트하지 못했습니다.';

  @override
  String get ideSourceControl => '소스 제어';

  @override
  String get stagedChanges => '스테이징된 변경';

  @override
  String get changes => '변경 사항';

  @override
  String get stageFile => '스테이징';

  @override
  String get unstageFile => '언스테이징';

  @override
  String get stageAll => '모든 변경 스테이징';

  @override
  String get unstageAll => '모두 언스테이징';

  @override
  String get stageChangesToCommit => '커밋할 변경 스테이징';

  @override
  String get syncToPrHead => '최신 PR 커밋 가져오기';

  @override
  String get syncedToPrHead => '최신 PR 커밋과 동기화되었습니다';

  @override
  String get syncPrHeadDirty => '동기화하기 전에 변경을 커밋하거나 버리세요';

  @override
  String get syncPrHeadFailed => 'PR 헤드와 동기화하지 못했습니다';

  @override
  String get spaceLabel => '스페이스';

  @override
  String get keybindingNewSpace => '새 스페이스';

  @override
  String get jumpToLatest => '최신으로 이동';

  @override
  String get streaming => '스트리밍';

  @override
  String get newMessages => '새 메시지';

  @override
  String get copyLink => '링크 복사';

  @override
  String get linkCopied => '링크를 복사했습니다';

  @override
  String get agentResponding => '에이전트 응답 중';

  @override
  String get agentFinished => '에이전트 완료';

  @override
  String get providerSignOut => '로그아웃';

  @override
  String get providerWaitingForDeviceCode => '브라우저에서 코드를 확인하는 중…';

  @override
  String get providerDeviceCodeHint => '브라우저에 표시된 코드와 일치하는지 확인한 다음 승인하세요.';

  @override
  String get providerPlanUsageLoading => '플랜 사용량을 확인하는 중…';

  @override
  String get providerPlanUsageUnavailable => '이 플랜은 사용량을 보고하지 않았습니다.';

  @override
  String providerRemoveKeyConfirmTitle(String provider) {
    return '$provider API 키를 삭제할까요?';
  }

  @override
  String providerRemoveKeyConfirmBody(String provider) {
    return '저장된 키가 삭제되며 다시 표시할 수 없습니다. $provider 모델을 사용하는 에이전트는 새 키를 붙여넣을 때까지 동작하지 않습니다.';
  }

  @override
  String providerRemoveConfirmTitle(String provider) {
    return '$provider를 삭제할까요?';
  }

  @override
  String providerRemoveConfirmBody(String provider) {
    return '프로바이더와 저장된 키가 삭제됩니다. 해당 모델에 고정된 에이전트는 동작하지 않습니다.';
  }

  @override
  String get providerApiKeyHint => 'API 키 붙여넣기';

  @override
  String get providerApiKeyStoredHint => '다른 API 키를 붙여넣어 추가하세요';

  @override
  String get providerAddAnotherAccount => '다른 계정 추가';

  @override
  String get providerActiveBadge => '사용 중';

  @override
  String get providerSignInExpired => '로그인이 만료됨';

  @override
  String get providerOauthAccountFallback => 'OAuth 계정';

  @override
  String get providerApiKeyFallback => 'API 키';

  @override
  String get providerRemoveCredentialConfirmTitle => '이 자격 증명을 삭제할까요?';

  @override
  String get providerSignOutAccountConfirmTitle => '이 계정에서 로그아웃할까요?';

  @override
  String providerCredentialRemoveConfirmBody(String provider) {
    return '$provider를 사용하는 에이전트는 다른 키와 계정으로 전환됩니다. 남은 것이 없으면 새로 추가할 때까지 동작하지 않습니다.';
  }

  @override
  String get providerBaseUrlHint => 'Base URL (선택)';

  @override
  String get addProvider => '프로바이더 추가';

  @override
  String get noCustomProviders => '아직 커스텀 프로바이더가 없습니다.';

  @override
  String get providerNameLabel => '이름';

  @override
  String get apiTypeLabel => 'API 유형';

  @override
  String get providerBaseUrlLabel => 'Base URL';

  @override
  String get providerApiKeyOptionalHint => 'API 키 (선택)';

  @override
  String get dialectOpenAiCompatible => 'OpenAI 호환';

  @override
  String get dialectAnthropicCompatible => 'Anthropic 호환';

  @override
  String get removeProviderTooltip => '프로바이더 삭제';

  @override
  String get providerLogInWithBrowser => '브라우저로 로그인';

  @override
  String providerLoginDialogTitle(String provider) {
    return '$provider에 로그인';
  }

  @override
  String providerLoginFailed(String error) {
    return '로그인 실패: $error';
  }

  @override
  String get providerWaitingForBrowser => '브라우저에서 권한을 승인하는 중…';

  @override
  String get providerPasteCodeHint => '또는 브라우저의 코드를 붙여넣으세요';

  @override
  String get providerCompleteLogin => '완료';

  @override
  String get providerConnectedApiKey => 'API 키로 연결됨';

  @override
  String get providerConnectedOauth => '연결됨';

  @override
  String providerConnectedAccount(String account) {
    return '연결됨 · $account';
  }

  @override
  String get providerLocalReady => '로컬 · 준비됨';

  @override
  String get providerNotConnected => '연결되지 않음';

  @override
  String get preparingWorkspace => '워크스페이스를 준비하는 중…';

  @override
  String provisioningRunningTasks(String repo) {
    return '$repo 워크트리 작업을 실행하는 중…';
  }

  @override
  String provisioningCloningRepo(String repo) {
    return '$repo 클론 중…';
  }

  @override
  String provisioningCheckingOutPr(String repo) {
    return '$repo에서 풀 리퀘스트 체크아웃 중…';
  }

  @override
  String provisioningSettingUpAgent(String agent) {
    return '에이전트 $agent 설정 중…';
  }

  @override
  String get workspacePrepFailed => '워크스페이스 준비에 실패했습니다';

  @override
  String get workspacePrepStopped => '워크스페이스 준비를 중단했습니다';

  @override
  String get stopWorkspacePrep => '준비 중단';

  @override
  String get stopWorkspacePrepTooltip => '이 워크스페이스 준비를 중단합니다';

  @override
  String get stopWorkspacePrepConfirm =>
      '이 워크스페이스 준비를 중단할까요? 진행 중인 클론은 버려지며, 여기서 다시 시작할 수 있습니다.';

  @override
  String messageWillSendWhenReady(int count) {
    return '준비가 되면 메시지 $count개가 전송됩니다';
  }

  @override
  String get membersNav => '멤버';

  @override
  String get membersSettingsDescription =>
      '이 워크스페이스에 접근할 수 있는 사람: 명단, 초대, 감사 기록';

  @override
  String get memberRosterLabel => '멤버 명단';

  @override
  String get memberRepoAccessAction => '저장소 접근';

  @override
  String memberRepoAccessTitle(String name) {
    return '$name의 저장소 접근';
  }

  @override
  String get roleOwner => '소유자';

  @override
  String get roleAdmin => '관리자';

  @override
  String get roleMember => '멤버';

  @override
  String get roleViewer => '뷰어';

  @override
  String get roleGuest => '게스트';

  @override
  String get removeMemberTitle => '멤버 제거';

  @override
  String removeMemberConfirm(String name) {
    return '$name님을 이 워크스페이스에서 제거할까요? 즉시 접근 권한이 사라집니다.';
  }

  @override
  String removeMemberDocumentsNotice(int count, String name) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$name은(는) 문서 $count개의 유일한 소유자입니다. 소유권을 넘겨받을 사람을 선택하세요.',
      one: '$name은(는) 문서 1개의 유일한 소유자입니다. 소유권을 넘겨받을 사람을 선택하세요.',
    );
    return '$_temp0';
  }

  @override
  String get removeMemberNewOwnerLabel => '새 소유자';

  @override
  String get removeMemberCheckFailed => '이 멤버가 소유한 문서를 확인하지 못했습니다.';

  @override
  String get transferOwnershipAction => '소유권 이전';

  @override
  String get transferOwnershipTitle => '소유권 이전';

  @override
  String transferOwnershipConfirm(String name) {
    return '$name님을 이 워크스페이스의 소유자로 지정할까요? 본인은 관리자가 됩니다. 워크스페이스 삭제나 다른 관리자의 역할 변경은 소유자만 할 수 있습니다.';
  }

  @override
  String get transferOwnershipCta => '이전';

  @override
  String get auditTrailLabel => '권한 감사 기록';

  @override
  String get auditTrailDescription =>
      '허용과 거절이 모두 기록되며, 해시 체인으로 연결되어 수정이나 삭제를 감지할 수 있습니다.';

  @override
  String get auditVerifyChain => '체인 검증';

  @override
  String auditChainIntact(int count) {
    return '체인이 온전합니다 — $count개 항목을 검증했습니다';
  }

  @override
  String auditChainBroken(int seq, String reason) {
    return '$seq번 항목에서 체인이 끊겼습니다: $reason';
  }

  @override
  String get auditEmpty => '아직 기록된 결정이 없습니다.';

  @override
  String get auditDenied => '거절됨';

  @override
  String get auditAllowed => '허용됨';

  @override
  String auditOnBehalfOf(String user) {
    return '$user 대신';
  }

  @override
  String get policyTemplatesLabel => '정책 템플릿';

  @override
  String get policyTemplatesDescription =>
      '시작용 정책을 적용하거나, 워크스페이스 간에 옮길 수 있습니다.';

  @override
  String get policyTemplateStrict => '엄격';

  @override
  String get policyTemplateBalanced => '균형';

  @override
  String get policyTemplatePermissive => '허용적';

  @override
  String get policyTemplateApply => '적용';

  @override
  String policyTemplateApplied(int count) {
    return '규칙 $count개를 적용했습니다';
  }

  @override
  String get policyExport => '정책 복사';

  @override
  String get policyExported => '정책을 클립보드에 복사했습니다';

  @override
  String get policyImport => '정책 붙여넣기';

  @override
  String policyImported(int count) {
    return '규칙 $count개를 가져왔습니다';
  }

  @override
  String get approveAndRemember => '8시간 동안 승인';

  @override
  String get approveAndRememberTooltip =>
      '이 작업을 승인하고 8시간 동안 이 공간에서 비슷한 작업을 다시 묻지 않습니다. 시간이 지나면 자동으로 만료됩니다.';

  @override
  String get unknownUserLabel => '알 수 없는 사용자';

  @override
  String get inviteMember => '멤버 초대';

  @override
  String get inviteRepoAccessHeader => '저장소 액세스';

  @override
  String get inviteRepoAccessExplainer =>
      '선택한 저장소만 지정한 권한으로 초대받은 사람과 공유됩니다. 나머지는 보이지 않습니다.';

  @override
  String get grantLevelRead => '읽기';

  @override
  String get grantLevelReview => '리뷰';

  @override
  String get grantLevelWrite => '쓰기';

  @override
  String get inviteExpiryLabel => '만료 기간';

  @override
  String get expiryOneDay => '1일';

  @override
  String get expirySevenDays => '7일';

  @override
  String get expiryThirtyDays => '30일';

  @override
  String get createInviteAction => '초대 만들기';

  @override
  String get inviteOneTimeCodeLabel => '일회용 코드';

  @override
  String get inviteCodeShownOnce => '이 코드는 한 번만 표시됩니다. 지금 복사하세요.';

  @override
  String get inviteLinkLabel => '초대 링크';

  @override
  String get inviteRedeemHint => '초대받은 사람에게 코드를 공유하세요. 서버 URL에서 코드를 사용하면 됩니다.';

  @override
  String get inviteScanQr => '또는 스캔하여 사용';

  @override
  String get inviteLoopbackWarningTitle => '초대가 로컬 주소를 가리킵니다';

  @override
  String get inviteLoopbackWarningBody =>
      '다른 기기의 협업자는 이 서버에 연결할 수 없습니다. 터널을 시작하거나(설정 → 연동 → 이 서버 공유) 네트워크에 바인딩하여 외부 사용자가 연결할 수 있게 하세요.';

  @override
  String get inviteStatusOpen => '유효';

  @override
  String get inviteStatusUsed => '사용됨';

  @override
  String get inviteStatusRevoked => '취소됨';

  @override
  String get inviteStatusExpired => '만료됨';

  @override
  String inviteCreatedTime(String time) {
    return '$time에 생성됨';
  }

  @override
  String inviteExpiresOn(String date) {
    return '$date에 만료';
  }

  @override
  String get noActivityYet => '아직 활동이 없습니다';

  @override
  String get couldNotLoadMembers => '멤버를 불러오지 못했습니다';

  @override
  String get couldNotLoadInvites => '초대를 불러오지 못했습니다';

  @override
  String get couldNotLoadActivity => '활동을 불러오지 못했습니다';

  @override
  String get yourDevices => '내 기기';

  @override
  String get yourDevicesDescription => '이 서버에서 계정에 연결된 클라이언트입니다.';

  @override
  String get noOwnDevices => '아직 계정에 연결된 기기가 없습니다';

  @override
  String get renameDeviceTitle => '기기 이름 변경';

  @override
  String get revokeDeviceTitle => '기기 연결 해제';

  @override
  String revokeDeviceConfirm(String label) {
    return '$label의 연결을 해제할까요? 즉시 연결이 끊기며 더 이상 이 서버에 접근할 수 없습니다.';
  }

  @override
  String devicePairedTime(String time) {
    return '$time에 연결됨';
  }

  @override
  String deviceLastSeenTime(String time) {
    return '마지막 접속 $time';
  }

  @override
  String get deviceNeverSeen => '한 번도 연결되지 않음';

  @override
  String get deviceAwaitingApproval => '승인 대기 중';

  @override
  String get profileSectionLabel => '프로필';

  @override
  String get displayNameLabel => '표시 이름';

  @override
  String get emailLabel => '이메일';

  @override
  String get gitAuthorNameLabel => 'Git 작성자 이름';

  @override
  String get gitAuthorEmailLabel => 'Git 작성자 이메일';

  @override
  String get profileSaved => '프로필이 저장되었습니다';

  @override
  String get presenceOnline => '온라인';

  @override
  String get presenceIdle => '자리 비움';

  @override
  String get presenceTyping => '입력 중…';

  @override
  String presenceNameStatus(String name, String status) {
    return '$name — $status';
  }

  @override
  String get presenceRailLabel => '온라인 사용자';

  @override
  String presencePlusCount(int count) {
    return '+$count';
  }

  @override
  String get dndTooltipOn => '방해 금지 모드 켜기';

  @override
  String get dndTooltipOff => '방해 금지 모드 끄기';

  @override
  String get startPresenting => '발표 시작';

  @override
  String get stopPresenting => '발표 종료';

  @override
  String spotlightPresentingBanner(String name) {
    return '$name 님이 발표 중입니다';
  }

  @override
  String get spotlightLeave => '나가기';

  @override
  String typingIndicator(String name) {
    return '$name 님이 입력 중…';
  }

  @override
  String get ideTabNotes => '노트';

  @override
  String get ideSidebarAllViews => '모든 보기';

  @override
  String ideSidebarAllViewsHidden(int count) {
    return '모든 보기 ($count개 숨김)';
  }

  @override
  String get ideSidebarPinView => '사이드바에 고정';

  @override
  String get ideSidebarUnpinView => '사이드바에서 고정 해제';

  @override
  String get notesEmptyHint => '이 대화를 이어받을 사람을 위한 노트를 추가하세요…';

  @override
  String get notesEditTooltip => '노트 편집';

  @override
  String notesUpdatedBy(String name, String time) {
    return '$name 님이 업데이트함 · $time';
  }

  @override
  String notesEditingHint(String name) {
    return '$name 님이 편집 중';
  }

  @override
  String get notesSaveFailed => '노트를 저장하지 못했습니다';

  @override
  String get reactionAddTooltip => '반응 추가';

  @override
  String reactionToggleTooltip(String emoji) {
    return '$emoji로 반응하기';
  }

  @override
  String get reactionThumbsUp => '좋아요';

  @override
  String get reactionThumbsDown => '싫어요';

  @override
  String get reactionLaugh => '웃음';

  @override
  String get reactionHooray => '만세';

  @override
  String get reactionConfused => '혼란';

  @override
  String get reactionHeart => '하트';

  @override
  String get reactionRocket => '로켓';

  @override
  String get reactionEyes => '눈';

  @override
  String get commentReact => '반응';

  @override
  String get commentResolveThread => '스레드 해결';

  @override
  String get commentReopenThread => '스레드 다시 열기';

  @override
  String get commentCopyLink => '댓글 링크 복사';

  @override
  String get commentCopyMarkdown => 'Markdown으로 복사';

  @override
  String get commentCopyThreadMarkdown => '스레드를 Markdown으로 복사';

  @override
  String get commentCopyPrompt => '프롬프트로 복사';

  @override
  String get commentCopyThreadPrompt => '스레드를 프롬프트로 복사';

  @override
  String get commentSendToAgent => '에이전트에게 보내기';

  @override
  String get commentDelete => '댓글 삭제';

  @override
  String get commentEdit => '댓글 편집';

  @override
  String get commentActions => '댓글 작업';

  @override
  String get commentDeleteTitle => '이 댓글을 삭제할까요?';

  @override
  String get commentDeleteBody => '풀 리퀘스트에서 제거됩니다.';

  @override
  String get commentSentToAgent => '에이전트에게 보냈습니다';

  @override
  String get commentSendFailed => '이 댓글을 에이전트에게 보내지 못했습니다';

  @override
  String get commentDeleteFailed => '이 댓글을 삭제하지 못했습니다';

  @override
  String get autonomyDialLabel => '자율성';

  @override
  String get autonomyProposeOnly => '제안만';

  @override
  String get autonomyActWithApproval => '승인 후 실행';

  @override
  String get autonomyActFreely => '자유롭게 실행';

  @override
  String get autonomyDefaultOption => '기본값';

  @override
  String get checkerLabel => '체커';

  @override
  String get checkerNone => '없음';

  @override
  String get checkerCaption => '체커는 다른 에이전트의 완료된 실행을 검토합니다.';

  @override
  String get takeoverTooltip => '워크트리 인수';

  @override
  String get takeoverBannerSelf => '이 대화의 워크트리를 인수했습니다';

  @override
  String takeoverBannerOther(String name) {
    return '$name 님이 이 대화의 워크트리를 인수했습니다';
  }

  @override
  String get handBackButton => '반환';

  @override
  String get handBackDialogTitle => '워크트리 반환';

  @override
  String get handBackDialogNoteHint => '에이전트를 위한 노트(선택)…';

  @override
  String takeoverFailed(String message) {
    return '인수하지 못했습니다: $message';
  }

  @override
  String handBackFailed(String message) {
    return '반환하지 못했습니다: $message';
  }

  @override
  String get planReject => '거부';

  @override
  String get recentLabel => '최근';

  @override
  String get cheatSheetTitle => '키보드 단축키';

  @override
  String get cheatSheetGlobal => '전역';

  @override
  String get cheatSheetThisScreen => '이 화면';

  @override
  String get cheatSheetReservedInBrowser => '브라우저 예약';

  @override
  String get keybindingCheatSheet => '키보드 단축키';

  @override
  String get keybindingUndo => '실행 취소';

  @override
  String get keybindingRedo => '다시 실행';

  @override
  String get undone => '실행 취소됨';

  @override
  String get redone => '다시 실행됨';

  @override
  String get undoFailed => '실행 취소할 수 없습니다';

  @override
  String get undoLabelTicketEdit => '티켓 편집';

  @override
  String get undoLabelMessageEdit => '메시지 편집';

  @override
  String get undoLabelTodoStatus => '할 일 상태';

  @override
  String get inboxTitle => '받은편지함';

  @override
  String get inboxReview => '검토';

  @override
  String get inboxOpen => '열기';

  @override
  String get inboxAllCaughtUp => '모두 확인했습니다';

  @override
  String get inboxGitHubDownTitle => 'GitHub에 장애가 있을 수 있습니다';

  @override
  String inboxGitHubDownBody(String status) {
    return 'GitHub에서 $status을 보고하고 있어, 끝난 것이 아니라 이 목록에서 풀 리퀘스트가 빠졌을 수 있습니다.';
  }

  @override
  String get inboxGitHubIdentityTitle => 'GitHub 계정을 확인할 수 없습니다';

  @override
  String get inboxGitHubIdentityBody =>
      '인박스는 GitHub 계정을 기준으로 정렬됩니다. 로드되기 전에는 대기 중인 풀 리퀘스트가 있어도 비어 있습니다.';

  @override
  String get inboxSeverityBlocking => '차단됨';

  @override
  String get inboxSeverityWaiting => '대기 중';

  @override
  String get inboxSeverityInfo => '정보';

  @override
  String get inboxSyncFailed => '동기화 실패';

  @override
  String get inboxNeedsYourAttention => '확인이 필요합니다';

  @override
  String get inboxSectionNeedsYourReview => '리뷰가 필요합니다';

  @override
  String get inboxSectionReturnedToYou => '나에게 돌아옴';

  @override
  String get inboxSectionApproved => '승인됨';

  @override
  String get inboxSectionDrafts => '초안';

  @override
  String get inboxSectionWaitingForReviewers => '리뷰어 대기 중';

  @override
  String get inboxSectionMergingAndMerged => '병합 중 및 최근 병합됨';

  @override
  String get inboxSectionWaitingForAuthor => '작성자 대기 중';

  @override
  String get inboxColumnTitle => '제목';

  @override
  String get inboxColumnChanges => '변경 사항';

  @override
  String get inboxColumnUpdated => '업데이트됨';

  @override
  String get inboxReviewApproved => '승인됨';

  @override
  String get inboxReviewChangesRequested => '변경 요청됨';

  @override
  String get inboxHeroSubtitle => '나와 관련된 모든 풀 리퀘스트를 다음 작업 기준으로 정렬합니다.';

  @override
  String inboxHeroNeedsReview(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '리뷰가 필요한 풀 리퀘스트가 $count개 있습니다',
      one: '리뷰가 필요한 풀 리퀘스트가 1개 있습니다',
    );
    return '$_temp0';
  }

  @override
  String inboxHeroReturnedToYou(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count개가 나에게 돌아왔습니다',
      one: '1개가 나에게 돌아왔습니다',
    );
    return '$_temp0';
  }

  @override
  String get optimisticChangeReverted => '변경 사항이 저장되지 않아 되돌렸습니다';

  @override
  String get offlinePendingLabel => '대기 중';

  @override
  String get offlineSyncingLabel => '동기화 중';

  @override
  String get copyLinkLabel => '이 페이지 링크 복사';

  @override
  String get agentsSectionLabel => '에이전트';

  @override
  String get fleetWorkersTitle => '워커';

  @override
  String get fleetWorkersSubtitle => '작업을 실행할 수 있는 머신';

  @override
  String get fleetJobsTitle => '작업';

  @override
  String get fleetJobsSubtitle => '플릿에 분산된 작업';

  @override
  String get fleetNoWorkers =>
      '아직 워커가 없습니다. 다른 머신에서 `cc_worker --server <url>`을 실행하면 플릿에 참여합니다.';

  @override
  String get fleetNoJobs => '작업이 없습니다.';

  @override
  String get fleetError => '플릿을 불러올 수 없습니다';

  @override
  String fleetCores(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '코어 $count개',
      one: '코어 1개',
    );
    return '$_temp0';
  }

  @override
  String fleetHeartbeat(String time) {
    return '하트비트 $time';
  }

  @override
  String get fleetNoHeartbeat => '아직 하트비트가 없습니다';

  @override
  String fleetLastErrorLabel(String error) {
    return '마지막 오류: $error';
  }

  @override
  String get fleetDrain => '드레인';

  @override
  String get fleetResume => '재개';

  @override
  String get fleetRevoke => '철회';

  @override
  String get fleetRemove => '제거';

  @override
  String get fleetRevokeTitle => '워커를 철회할까요?';

  @override
  String fleetRevokeBody(String name) {
    return '$name을 철회할까요? 세션이 종료되고 진행 중인 작업은 재할당됩니다.';
  }

  @override
  String get fleetRemoveTitle => '워커를 제거할까요?';

  @override
  String fleetRemoveBody(String name) {
    return '플릿에서 $name을 제거할까요? 기록이 삭제됩니다.';
  }

  @override
  String get fleetActionFailed => '실행에 실패했습니다';

  @override
  String get fleetJobUnassigned => '미할당';

  @override
  String fleetJobAttempts(int attempts, int max) {
    return '$attempts/$max회 시도';
  }

  @override
  String get fleetPlacementReasons => '배치 결정';

  @override
  String get fleetNoPlacements => '아직 배치 결정이 없습니다.';

  @override
  String get fleetStatusOnline => '온라인';

  @override
  String get fleetStatusDraining => '드레인 중';

  @override
  String get fleetStatusOffline => '오프라인';

  @override
  String get fleetStatusIncompatible => '호환되지 않음';

  @override
  String get fleetStatusRevoked => '철회됨';

  @override
  String get fleetJobStatusQueued => '대기열에 있음';

  @override
  String get fleetJobStatusRunning => '실행 중';

  @override
  String get fleetJobStatusSucceeded => '성공';

  @override
  String get fleetJobStatusFailed => '실패';

  @override
  String get fleetJobStatusCancelled => '취소됨';

  @override
  String get evalsNoSuites => '아직 평가 스위트가 없습니다.';

  @override
  String get evalsError => '평가를 불러오지 못했습니다';

  @override
  String get evalsStarterBadge => '스타터';

  @override
  String evalsDefaultBatch(int count) {
    return '기본 배치 $count개';
  }

  @override
  String get evalsRecentRuns => '최근 실행';

  @override
  String get evalsNoRuns => '아직 실행이 없습니다.';

  @override
  String get evalsPassRate => '통과율';

  @override
  String evalsBatchTimes(int count) {
    return '× $count';
  }

  @override
  String evalsTriggeredBy(String who) {
    return '$who님이';
  }

  @override
  String evalsRunFinished(String rate) {
    return '평가가 끝났습니다 — $rate 통과';
  }

  @override
  String get evalsRunFailed => '스위트를 실행하지 못했습니다';

  @override
  String get evalsRun => '실행';

  @override
  String get evalsStatusQueued => '대기 중';

  @override
  String get evalsStatusRunning => '실행 중';

  @override
  String get evalsStatusPassed => '통과';

  @override
  String get evalsStatusFailed => '실패';

  @override
  String get bannerCalendarReconnect => '다시 연결';

  @override
  String get bannerView => '보기';

  @override
  String get soundscapeTitle => '사운드스케이프';

  @override
  String get soundscapePlay => '재생';

  @override
  String get soundscapePause => '일시정지';

  @override
  String get soundscapeMoodLabel => '분위기';

  @override
  String get soundscapeMoodFocus => '집중';

  @override
  String get soundscapeMoodRelax => '휴식';

  @override
  String get soundscapeMoodSleep => '수면';

  @override
  String get soundscapeMoodRise => '상승';

  @override
  String get soundscapeVolumeLabel => '볼륨';

  @override
  String get soundscapeTuneLabel => '톤';

  @override
  String get soundscapeTuneMellow => '부드러운';

  @override
  String get soundscapeTuneBright => '밝은';

  @override
  String get soundscapeTuneEnergetic => '활기찬';

  @override
  String get soundscapeTuneSpacy => '몽환적인';

  @override
  String get soundscapeTuneResetHint => '두 번 탭하면 초기화됩니다';

  @override
  String get soundscapeSceneLabel => '지금 재생 중';

  @override
  String get soundscapeSceneLoading => '분위기를 맞추는 중…';

  @override
  String soundscapeTemperature(int degrees) {
    return '$degrees°C';
  }

  @override
  String get soundscapeLocationLabel => '위치';

  @override
  String get soundscapeLocationDetecting => '위치를 확인하는 중…';

  @override
  String get soundscapeLocationAutoNote => '위치는 이 기기에서 가져옵니다.';

  @override
  String get soundscapeRefreshWeather => '날씨 새로고침';

  @override
  String get soundscapeAutoStartLabel => '집중 모드와 함께 시작';

  @override
  String get soundscapeAutoStartDescription =>
      '집중 세션을 시작하면 사운드스케이프가 자동으로 재생됩니다.';

  @override
  String get soundscapeReturnToApp => '앱으로 돌아가기';

  @override
  String get soundscapePopOut => '플레이어 분리';

  @override
  String get discussion => '토론';

  @override
  String get chat => '채팅';

  @override
  String get saving => '저장 중…';

  @override
  String get saved => '저장됨';

  @override
  String get saveFailed => '저장하지 못했습니다';

  @override
  String get commitAndPush => '커밋 및 푸시';

  @override
  String get commit => '커밋';

  @override
  String get commitAmend => '커밋 (amend)';

  @override
  String get commitAndSync => '커밋 및 동기화';

  @override
  String get scmSyncChanges => '변경 내용 동기화';

  @override
  String get scmPublishBranch => '브랜치 게시';

  @override
  String get scmSyncFailed => '동기화 실패';

  @override
  String get scmSyncDirty => '동기화하기 전에 변경 내용을 커밋하거나 버리세요';

  @override
  String get scmSynced => '동기화됨';

  @override
  String get scmPushRefused => '푸시가 거부되었습니다';

  @override
  String get scmPulledPushRefused => '풀은 되었지만 푸시는 거부되었습니다';

  @override
  String get scmPushRefusedHint => '원격 또는 훅이 업데이트를 거부했습니다';

  @override
  String get scmSelectBranch => '체크아웃할 브랜치 선택';

  @override
  String get scmCreateBranch => '새 브랜치 만들기…';

  @override
  String get scmCreateBranchFrom => '다음에서 새 브랜치 만들기…';

  @override
  String get scmCheckoutDetached => '분리된 상태로 체크아웃…';

  @override
  String get scmBranchName => '브랜치 이름';

  @override
  String get scmCreateBranchTitle => '브랜치 만들기';

  @override
  String scmFromRef(String ref) {
    return '⁨$ref⁩에서';
  }

  @override
  String get scmCheckoutFailed => '브랜치를 전환하지 못했습니다';

  @override
  String get scmCheckoutDirty => '브랜치를 전환하기 전에 변경 사항을 커밋하거나 버리세요';

  @override
  String scmSwitchedToBranch(String branch) {
    return '⁨$branch⁩(으)로 전환함';
  }

  @override
  String scmDetachedAt(String ref) {
    return '⁨$ref⁩에서 분리됨';
  }

  @override
  String get scmDetachedHead => '분리된 HEAD';

  @override
  String get scmNoBranches => '일치하는 브랜치 없음';

  @override
  String get scmBranches => '브랜치';

  @override
  String get scmRemoteBranches => '원격 브랜치';

  @override
  String get scmTags => '태그';

  @override
  String get scmPickStartPoint => '시작 지점 선택';

  @override
  String get scmSwitchBranch => '브랜치 전환';

  @override
  String get scmPullConflictTitle => '풀하면 충돌이 납니다';

  @override
  String scmPullConflictBody(int count, String branch) {
    return '⁨$branch⁩에 커밋 $count개를 풀하면 이 작업 트리의 변경과 충돌합니다.';
  }

  @override
  String get scmAskAi => 'AI에게 맡기기';

  @override
  String scmResolveConflictPrompt(String branch, String repo, int count) {
    return '⁨$repo⁩의 ⁨$branch⁩을 풀하세요. 업스트림보다 커밋 $count개 뒤처져 있고, 풀이 로컬 작업과 충돌합니다. 충돌을 해결하고 풀을 마치세요.';
  }

  @override
  String commitMessageOnBranch(String shortcut, String branch) {
    return '메시지 ($shortcut로 “$branch”에 커밋)';
  }

  @override
  String get committed => '커밋됨';

  @override
  String get commitAmended => '커밋이 수정되었습니다';

  @override
  String get commitFailed => '커밋 실패';

  @override
  String get moreCommitActions => '추가 커밋 작업';

  @override
  String get sourceControl => '소스 제어';

  @override
  String get openInEditor => '편집기에서 열기';

  @override
  String get regexTesterTitle => '정규식 테스트';

  @override
  String get regexTesterHint => '샘플을 입력하세요';

  @override
  String get regexMatch => '일치';

  @override
  String get regexNoMatch => '일치 없음';

  @override
  String get regexInvalidPattern => '잘못된 패턴';

  @override
  String get symbolLookupNone => '인덱스나 이 끌어오기 요청에 정의가 없습니다';

  @override
  String get symbolLookupInDiff => '이 끌어오기 요청에서 찾음';

  @override
  String get symbolLookupFromBase => '기본 체크아웃에서 — 이 PR의 워크트리가 아직 인덱싱되지 않았습니다';

  @override
  String get symbolImplementations => '구현';

  @override
  String symbolCallersCount(int count) {
    return '호출자 $count개';
  }

  @override
  String get commitMessageHint => '커밋 메시지';

  @override
  String get pushedToPr => 'PR에 푸시됨';

  @override
  String get pushFailed => '푸시 실패';

  @override
  String get reviewFindings => '발견 항목';

  @override
  String get treeLabel => '트리';

  @override
  String get diffViewSettings => 'Diff 보기 설정';

  @override
  String get splitViewLabel => '분할';

  @override
  String get unifiedViewLabel => '통합';

  @override
  String get wrapLines => '줄 바꿈';

  @override
  String get shiftClickSelectRange => 'Shift-클릭으로 범위 선택';

  @override
  String diffFilesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '파일 $count개',
      one: '파일 1개',
    );
    return '$_temp0';
  }

  @override
  String prComplexityLoc(String loc) {
    return '$loc LOC';
  }

  @override
  String prComplexityTooltipSmall(String files, int minutes) {
    return '작은 PR — $files, 검토 약 $minutes분';
  }

  @override
  String prComplexityTooltipMedium(String files, int minutes) {
    return '중간 PR — $files, 검토에 약 $minutes분 필요';
  }

  @override
  String prComplexityTooltipLarge(String files) {
    return '큰 PR — $files, 검토 전에 분할을 고려하세요';
  }

  @override
  String get searchInFiles => '파일에서 검색';

  @override
  String get showFileList => '파일 목록 표시';

  @override
  String get searchInFilesHintField => '파일에서 검색…';

  @override
  String get searchInFilesHint => '풀 리퀘스트의 파일에서 검색';

  @override
  String get searchInWholeRepo => '전체 저장소에서 검색';

  @override
  String get searchInThisPullRequest => '이 풀 리퀘스트에서 검색';

  @override
  String get searchNoResults => '결과를 찾을 수 없음';

  @override
  String searchResultsCount(int count, int files) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '결과 $count개',
      one: '결과 1개',
    );
    String _temp1 = intl.Intl.pluralLogic(
      files,
      locale: localeName,
      other: '파일 $files개',
      one: '파일 1개',
    );
    return '$_temp0($_temp1)';
  }

  @override
  String get discardChangesTitle => '변경 사항을 취소할까요?';

  @override
  String discardChangesMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '파일 $count개',
      one: '파일 1개',
    );
    return '$_temp0를 HEAD로 되돌릴까요? 이 작업은 취소할 수 없습니다.';
  }

  @override
  String get discardAll => '모두 취소';

  @override
  String get discardFailed => '변경 사항 취소에 실패했습니다';

  @override
  String discardedFiles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '파일 $count개',
      one: '파일 1개',
    );
    return '$_temp0를 취소했습니다';
  }

  @override
  String discardedWithSkipped(int reverted, int skipped) {
    String _temp0 = intl.Intl.pluralLogic(
      reverted,
      locale: localeName,
      other: '파일 $reverted개',
      one: '파일 1개',
    );
    return '$_temp0를 취소했습니다. $skipped개는 건너뛰었습니다(추적되지 않음)';
  }

  @override
  String get prWorktreeUnavailable => '워크스페이스가 준비되지 않음';

  @override
  String get prWorktreeUnavailableHint =>
      '풀 리퀘스트 파일 준비에 실패했습니다. 풀 리퀘스트를 다시 열어 재시도하세요.';

  @override
  String get timestampRelativeLabel => '상대';

  @override
  String get timestampRawLabel => '타임스탬프';

  @override
  String get previewDeployment => '미리보기 배포';

  @override
  String previewDeploymentTab(String site) {
    return '미리보기: $site';
  }

  @override
  String get askForReview => '리뷰 요청…';

  @override
  String get closePrsConfirmTitle => '풀 리퀘스트를 닫을까요?';

  @override
  String closePrsConfirmBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '풀 리퀘스트 $count개를 닫을까요?',
      one: '풀 리퀘스트 1개를 닫을까요?',
    );
    return '$_temp0';
  }

  @override
  String closedCountPrs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '풀 리퀘스트 $count개를 닫았습니다',
      one: '풀 리퀘스트 1개를 닫았습니다',
    );
    return '$_temp0';
  }

  @override
  String assignedCountPrs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '풀 리퀘스트 $count개를 할당했습니다',
      one: '풀 리퀘스트 1개를 할당했습니다',
    );
    return '$_temp0';
  }

  @override
  String requestedReviewCountPrs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '풀 리퀘스트 $count개에 리뷰를 요청했습니다',
      one: '풀 리퀘스트 1개에 리뷰를 요청했습니다',
    );
    return '$_temp0';
  }

  @override
  String bulkActionPartialFailure(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '작업 $count개가 실패했습니다',
      one: '작업 1개가 실패했습니다',
    );
    return '$_temp0';
  }

  @override
  String get diagram => '다이어그램';

  @override
  String get diagramViewSource => '소스 보기';

  @override
  String get diagramHideSource => '소스 숨기기';

  @override
  String diagramPreviewUnavailable(String reason) {
    return '다이어그램 미리보기를 사용할 수 없습니다($reason)';
  }

  @override
  String get planUnavailable => '계획을 사용할 수 없음';

  @override
  String planStepCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '단계 $count개',
      one: '단계 1개',
    );
    return '$_temp0';
  }

  @override
  String get planApproveAndRun => '승인 후 실행';

  @override
  String get planStatusProposed => '계획';

  @override
  String get planStatusApproved => '계획 승인됨';

  @override
  String get planStatusRejected => '계획 거절됨';

  @override
  String get planStatusSuperseded => '계획이 대체됨';

  @override
  String planRevisionLabel(int revision) {
    return '리비전 $revision';
  }

  @override
  String get planOpen => '플랜 열기';

  @override
  String get planTabTitle => '계획';

  @override
  String get planRefineTitle => '계획 다듬기';

  @override
  String get planRefineHint => '무엇을 바꿔야 하나요?';

  @override
  String get planRejectTitle => '계획 거절';

  @override
  String get planRejectReasonHint => '왜인가요? (선택 사항)';

  @override
  String get planStepsHeading => '단계';

  @override
  String get planClarificationsHeading => '확인할 사항';

  @override
  String planDependsOn(String steps) {
    return '$steps 완료 후 진행';
  }

  @override
  String get modeDegraded => '저하됨';

  @override
  String modeDegradedTooltip(String mode, String adapter) {
    return '$adapter의 $mode 모드는 샌드박스에만 의존합니다. 에이전트의 자체 파일 도구는 가로채지 않습니다.';
  }

  @override
  String get artifactUnavailable => '아티팩트를 사용할 수 없음';

  @override
  String artifactRevisionLabel(int count) {
    return '리비전 $count개';
  }

  @override
  String get artifactShowMore => '더 보기';

  @override
  String get artifactShowLess => '접기';

  @override
  String get artifactCopy => '복사';

  @override
  String get artifactCopied => '아티팩트를 복사했습니다';

  @override
  String get artifactsTabLabel => '아티팩트';

  @override
  String get ideTabMemory => '메모리';

  @override
  String get spaceMemoryEmptyTitle => '이 스페이스에는 아직 메모리가 없습니다';

  @override
  String get spaceMemoryEmptyBody =>
      '이 스페이스의 모든 실행은 시작하기 전에 메모리를 읽습니다. 결정 사항, 규칙, 자료가 어디 있는지 적고, 중요한 티켓과 문서를 첨부하세요.';

  @override
  String get spaceMemoryEmptyReadOnly =>
      '이 스페이스의 모든 실행은 시작하기 전에 메모리를 읽습니다. 아직 아무도 작성하지 않았습니다.';

  @override
  String get spaceMemoryWrite => '메모리 작성';

  @override
  String get spaceMemoryEdit => '편집';

  @override
  String get spaceMemoryEditorHint => '결정 사항, 규칙, 자료 위치, 열린 질문…';

  @override
  String spaceMemoryUpdatedBy(String name, String time) {
    return '$name, $time에 업데이트됨';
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
      other: '$limitString자 중 $countString자',
      one: '1자 중 $countString자',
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
      other: '한도를 $overString자 넘었습니다. 메모리는 짧게 유지하고, 더 긴 자료는 문서로 첨부하세요.',
      one: '한도를 1자 넘었습니다. 메모리는 짧게 유지하고, 더 긴 자료는 문서로 첨부하세요.',
    );
    return '$_temp0';
  }

  @override
  String get spaceMemoryReadOnly => '이 메모리는 읽을 수 있지만 변경할 수는 없습니다.';

  @override
  String get spaceMemoryConflictTitle => '편집하는 동안 메모리가 변경되었습니다';

  @override
  String get spaceMemoryConflictBody =>
      '저장된 버전과 내 초안을 비교한 뒤 저장된 버전을 불러오거나 초안을 그 위에 저장하세요.';

  @override
  String get spaceMemoryConflictLatest => '저장된 버전';

  @override
  String get spaceMemoryConflictDraft => '내 초안';

  @override
  String get spaceMemoryConflictReload => '저장된 버전 불러오기';

  @override
  String get spaceMemoryConflictOverwrite => '내 초안을 덮어쓰기';

  @override
  String get spaceMemoryAttachmentsTitle => '첨부됨';

  @override
  String spaceMemoryAttachmentsCount(int count, int limit) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);
    final intl.NumberFormat limitNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String limitString = limitNumberFormat.format(limit);

    return '$limitString개 중 $countString개';
  }

  @override
  String get spaceMemoryAttachmentsEmpty =>
      '이 스페이스의 모든 실행이 알아야 하는 티켓과 문서를 첨부하세요.';

  @override
  String get spaceMemoryAttach => '첨부';

  @override
  String spaceMemoryAttachmentsFull(int limit) {
    final intl.NumberFormat limitNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String limitString = limitNumberFormat.format(limit);

    String _temp0 = intl.Intl.pluralLogic(
      limit,
      locale: localeName,
      other: '메모리에는 최대 $limitString개까지 첨부할 수 있습니다. 하나를 제거한 뒤 다른 것을 첨부하세요.',
      one: '메모리에는 최대 1개까지 첨부할 수 있습니다. 제거한 뒤 다른 것을 첨부하세요.',
    );
    return '$_temp0';
  }

  @override
  String get spaceMemoryAttachmentNotReadable => '읽을 권한 없음';

  @override
  String get spaceMemoryAttachmentMissing => '삭제되었거나 휴지통에 있음';

  @override
  String get spaceMemoryKindTicket => '티켓';

  @override
  String get spaceMemoryKindDocument => '문서';

  @override
  String spaceMemoryAttachmentLabel(String title, String state) {
    return '$title · $state';
  }

  @override
  String get spaceMemoryPickerTitle => '스페이스 메모리에 첨부';

  @override
  String get spaceMemoryPickerSearch => '티켓과 문서 검색';

  @override
  String get spaceMemoryPickerTickets => '티켓';

  @override
  String get spaceMemoryPickerDocuments => '문서';

  @override
  String get spaceMemoryPickerNoMatches => '일치하는 항목 없음';

  @override
  String get spaceMemoryPickerAttached => '첨부됨';

  @override
  String get spaceMemoryRefusalConflict =>
      '열어 본 뒤 메모리가 변경되었습니다. 저장된 버전을 불러온 다음 다시 시도하세요.';

  @override
  String get spaceMemoryRefusalTooLong =>
      '메모리가 너무 깁니다. 짧게 유지하고, 더 긴 자료는 문서로 첨부하세요.';

  @override
  String get spaceMemoryRefusalAttachmentsFull =>
      '메모리에 더 이상 첨부할 수 없습니다. 먼저 하나를 제거하세요.';

  @override
  String get artifactsEmptyTitle => '아직 아티팩트가 없습니다';

  @override
  String get artifactsEmptyBody => '에이전트가 여기에 표, 차트, 다이어그램을 게시하면 이 목록에 표시됩니다.';

  @override
  String get artifactRevisionPickerLabel => '리비전';

  @override
  String get artifactRestoreRevision => '이 리비전 복원';

  @override
  String get artifactOpenInTab => '탭에서 열기';

  @override
  String get artifactTitleFallback => '아티팩트';

  @override
  String get providerGenerationLabel => '생성 기본값';

  @override
  String get providerGenerationHint =>
      '필드를 비워 두면 엔드포인트 기본값을 사용합니다. 모델마다 출력 상한과 샘플링 방식이 있으며, 다른 값으로 제공하면 품질이 떨어질 수 있습니다.';

  @override
  String get providerMaxTokensLabel => '최대 출력 토큰';

  @override
  String get addModel => '모델 추가';

  @override
  String get modelListTitle => '모델 목록';

  @override
  String get railProvidersGroup => '프로바이더';

  @override
  String get railCustomProvidersGroup => '사용자 지정 프로바이더';

  @override
  String get editModelSettings => '모델 설정 편집';

  @override
  String get modelIdLabel => '모델 ID';

  @override
  String get modelIdImmutableHint => '엔드포인트가 제공하는 ID이며, 등록 후에는 변경할 수 없습니다.';

  @override
  String get contextWindowLabel => '컨텍스트 윈도우';

  @override
  String get inputTypesLabel => '입력 유형';

  @override
  String get outputTypesLabel => '출력 유형';

  @override
  String get modalityText => '텍스트';

  @override
  String get modalityImage => '이미지';

  @override
  String get modalityAudio => '오디오';

  @override
  String get modalityVideo => '비디오';

  @override
  String get modalityPdf => 'PDF';

  @override
  String get modelOverrideReset => '자동으로 재설정';

  @override
  String get modelOverrideEdited => '수정됨';

  @override
  String get manualModelBadge => '직접 추가됨';

  @override
  String get modelIdRequired => '모델 ID를 입력하세요.';

  @override
  String get modelTokensInvalid => '양수인 정수 토큰 수를 입력하세요.';

  @override
  String get removeModelAction => '모델 제거';

  @override
  String removeModelConfirmTitle(String model) {
    return '$model을(를) 제거할까요?';
  }

  @override
  String get removeModelConfirmBody =>
      '모델이 목록에서 제거되며, 이 모델에 고정된 에이전트는 동작하지 않습니다. 프로바이더는 영향을 받지 않습니다.';

  @override
  String get addModelProviderTitle => '모델 프로바이더 추가';

  @override
  String get addModelProviderDescription => '사용자 지정 API 엔드포인트와 해당 모델을 구성합니다.';

  @override
  String get modelListEmptyHint => '구성된 모델이 없습니다. 채팅에서 사용하려면 모델을 추가하세요.';

  @override
  String get addProviderModelsHint =>
      '엔드포인트가 응답하면 모델이 실시간으로 가져와집니다. 자체 목록을 제공할 수 없는 경우에만 직접 추가하세요.';

  @override
  String get providerTemperatureLabel => '온도';

  @override
  String get providerTopPLabel => 'Top-p';

  @override
  String get providerTopKLabel => 'Top-k';

  @override
  String get providerGenerationSaved => '생성 기본값이 저장되었습니다';

  @override
  String get providerGenerationInvalid =>
      '값을 확인하세요. 최대 출력 토큰과 top-k는 양수여야 하고, 온도는 0–2, top-p는 0–1이어야 합니다.';

  @override
  String get providerGenerationOverridden => '재정의됨';

  @override
  String get branchNotPushed => '푸시되지 않음';

  @override
  String branchNotOnRemote(String branch) {
    return '“$branch”는 이 대화에만 있습니다';
  }

  @override
  String get branchNotOnRemoteHint =>
      'GitHub에 이 브랜치가 없어 아직 풀 리퀘스트에 사용할 수 없습니다. 게시하면 워크트리에 있는 커밋이 푸시되며, 커밋되지 않은 변경은 그대로 둡니다.';

  @override
  String get publishBranch => '브랜치 게시';

  @override
  String branchPublished(String branch) {
    return '“$branch”을 origin에 게시했습니다';
  }

  @override
  String branchPublishedWithUncommitted(int count) {
    return '브랜치를 게시했습니다. 커밋되지 않은 변경 $count개는 포함되지 않았습니다.';
  }

  @override
  String get composePrLoadingBranches => 'GitHub에서 브랜치를 불러오는 중…';

  @override
  String get composePrBranchesFailed =>
      'GitHub에서 브랜치를 불러오지 못했습니다. 브랜치 이름을 입력하거나 GitHub 연결을 확인하세요.';

  @override
  String get composePrSubtitleFromSpace => '이 대화의 브랜치에서 — GitHub에 없다면 먼저 게시하세요';

  @override
  String get obsTabInsights => '인사이트';

  @override
  String get obsTabLive => '실시간';

  @override
  String get obsTabQuality => '품질';

  @override
  String get obsTabUsage => '사용량';

  @override
  String get obsUsageTotalTokens => '총 토큰';

  @override
  String get obsUsagePeakTokens => '최대 토큰';

  @override
  String get obsUsageLongestSession => '최장 세션';

  @override
  String get obsUsageCurrentStreak => '현재 연속';

  @override
  String get obsUsageLongestStreak => '최장 연속';

  @override
  String obsUsageDayCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count일',
      one: '1일',
      zero: '0일',
    );
    return '$_temp0';
  }

  @override
  String get obsUsageTokenActivity => '토큰 활동';

  @override
  String get obsUsageActivityModeLabel => '토큰 활동 모드';

  @override
  String get obsUsageModeDaily => '일별';

  @override
  String get obsUsageModeWeekly => '주별';

  @override
  String get obsUsageModeCumulative => '누적';

  @override
  String get obsUsageTimeRange => '기간';

  @override
  String get obsUsageTrendTitle => '일별 토큰 추이';

  @override
  String get obsUsageModelUsage => '모델 사용량';

  @override
  String get obsUsageTokensLabel => '토큰';

  @override
  String get obsUsageNoActivity => '아직 기록된 토큰 사용량이 없습니다';

  @override
  String get obsUsageOtherModels => '기타';

  @override
  String obsUsageCellReadout(String date, String tokens) {
    return '$date · $tokens 토큰';
  }

  @override
  String obsUsageActivitySummary(
    String start,
    String end,
    int activeDays,
    String peak,
  ) {
    return '$start부터 $end까지 토큰 활동. 활동일 $activeDays일. 최대일 $peak 토큰.';
  }

  @override
  String get obsScreenSubtitle => '실시간 에이전트 제어, 비용 귀속, 할당량 및 품질 신호';

  @override
  String get obsRangeLast24h => '최근 24시간';

  @override
  String get obsRangeLast7d => '최근 7일';

  @override
  String get obsRangeLast30d => '최근 30일';

  @override
  String get obsRangeAll => '전체 기간';

  @override
  String get obsAddFilter => '필터 추가';

  @override
  String get obsFilterModel => '모델';

  @override
  String get obsFilterStatus => '상태';

  @override
  String get obsFilterRole => '역할';

  @override
  String get obsKpiTotalRuns => '총 실행';

  @override
  String get obsKpiTotalCost => '총 비용';

  @override
  String get obsKpiErrorRate => '오류율';

  @override
  String get obsKpiCacheRate => '캐시율';

  @override
  String get obsKpiTokensPerSec => '토큰/초';

  @override
  String get obsKpiAvgLatency => '평균 지연 시간';

  @override
  String get obsKpiTtft => '첫 토큰까지 시간';

  @override
  String obsDeltaVsPrevious(String delta) {
    return '이전 기간 대비 $delta';
  }

  @override
  String get obsChartActivity => '활동';

  @override
  String get obsChartCost => '비용 추이';

  @override
  String get obsLegendRuns => '실행';

  @override
  String get obsLegendErrors => '오류';

  @override
  String get obsAgentsTitle => '에이전트';

  @override
  String get obsShowFewerConversations => '간략히 보기';

  @override
  String get obsConversationsTitle => '대화';

  @override
  String obsShowAllConversations(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '대화 $count개 모두 보기',
      one: '대화 1개 보기',
    );
    return '$_temp0';
  }

  @override
  String get obsColConversation => '대화';

  @override
  String get obsFilterConversation => '대화';

  @override
  String get obsRunsTitle => '실행';

  @override
  String get obsNoRunsInRange => '이 범위에 실행이 없습니다';

  @override
  String get obsColTime => '시간';

  @override
  String get obsColAgent => '에이전트';

  @override
  String get obsColStatus => '상태';

  @override
  String get obsColModel => '모델';

  @override
  String get obsColDuration => '소요 시간';

  @override
  String get obsColTokens => '토큰';

  @override
  String get obsColCost => '비용';

  @override
  String get obsColErrors => '오류';

  @override
  String get obsColRuns => '실행';

  @override
  String get obsColAvgLatency => '평균 지연 시간';

  @override
  String get obsColLastActive => '최근 활동';

  @override
  String get obsStatusPending => '대기 중';

  @override
  String get obsStatusRunning => '실행 중';

  @override
  String get obsStatusCompleted => '완료';

  @override
  String get obsStatusError => '오류';

  @override
  String get obsRosterEmpty => '아직 에이전트가 없습니다';

  @override
  String get obsRosterEmptyDescription =>
      '에이전트를 보내면 상태, 현재 도구, 토큰, 비용이 여기에 실시간으로 표시됩니다.';

  @override
  String get obsKillAgent => '에이전트 종료';

  @override
  String get obsRosterTokensLabel => '토큰';

  @override
  String get obsCostByRoleTitle => '역할별 비용';

  @override
  String get obsCostByRoleSubtitle => '이 워크스페이스의 에이전트 역할별 지출';

  @override
  String get obsRoleMain => '메인';

  @override
  String get obsRoleSubagents => '서브에이전트';

  @override
  String obsRoleSplitCaption(String main, String sub) {
    return '주 실행: $main · 서브에이전트: $sub';
  }

  @override
  String get obsTotal => '합계';

  @override
  String get obsTokenModelTitle => '토큰 모델(5축)';

  @override
  String get obsTokenModelSubtitle => '이 워크스페이스에서 사용한 모든 토큰을 축별로 표시합니다';

  @override
  String get obsAxisInput => '입력';

  @override
  String get obsAxisOutput => '출력';

  @override
  String get obsAxisReasoning => '추론';

  @override
  String get obsAxisCacheRead => '캐시 읽기';

  @override
  String get obsAxisCacheWrite => '캐시 쓰기';

  @override
  String get obsTotalTokens => '총 토큰';

  @override
  String get obsCacheDiscountNote =>
      '캐시 읽기 토큰은 할인 요금이 적용되어, 같은 양의 신규 입력보다 비용이 훨씬 적습니다.';

  @override
  String get obsByModelTitle => '모델별';

  @override
  String get obsByModelSubtitle => '모델별 토큰 및 비용 사용량';

  @override
  String get obsNoModelUsage => '아직 기록된 모델 사용량이 없습니다.';

  @override
  String obsRunCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '실행 $count회',
      one: '실행 1회',
    );
    return '$_temp0';
  }

  @override
  String get obsPerRunTitle => '실행당';

  @override
  String get obsPerRunSubtitle => '실행 1회의 일반적인 토큰 비용';

  @override
  String get obsMedianRunTokens => '실행 토큰 중앙값';

  @override
  String get obsMedianRunTokensSub => '전체 실행의 중간값';

  @override
  String get obsRunsInWorkspace => '이 워크스페이스';

  @override
  String get obsCostShare => '비용 비중';

  @override
  String get obsQuotaConfiguredLimits => '설정된 한도';

  @override
  String get obsQuotaConfiguredLimitsSubtitle =>
      '직접 설정한 한도 대비 사용량입니다. 상태가 가장 나쁜 항목부터 표시됩니다.';

  @override
  String get obsQuotaAddLimit => '한도 추가';

  @override
  String get obsQuotaNoLimits =>
      '아직 할당량 한도가 없습니다. 한도를 추가하면 한도 대비 사용량을 추적할 수 있습니다.';

  @override
  String obsQuotaRemoveSemantic(String title) {
    return '$title 한도 삭제';
  }

  @override
  String obsQuotaResetDetail(String duration, String status) {
    return '$duration 후 재설정 · $status';
  }

  @override
  String get obsQuotaUsageWindows => '사용량 구간';

  @override
  String get obsQuotaUsageWindowsSubtitle =>
      '모든 프로바이더의 관측 사용량입니다. 한도는 적용되지 않습니다.';

  @override
  String get obsQuotaNoUsage => '아직 기록된 사용량이 없습니다.';

  @override
  String get obsQuotaTokensUsed => '사용한 토큰';

  @override
  String get obsQuotaRequests => '요청';

  @override
  String get obsQuotaUnitTokens => '토큰';

  @override
  String get obsQuotaUnitRequests => '요청';

  @override
  String get obsQuotaUnitCost => '비용';

  @override
  String get obsQuotaAddLimitTitle => '할당량 한도 추가';

  @override
  String get obsQuotaProviderLabel => '프로바이더';

  @override
  String get obsQuotaWindowLabel => '구간';

  @override
  String get obsQuotaUnitLabel => '단위';

  @override
  String obsQuotaLimitLabel(String unit) {
    return '한도 ($unit)';
  }

  @override
  String get obsQuotaCentsHint => '미국 센트 단위입니다(500 = \$5.00).';

  @override
  String get obsQuotaStatusOk => '정상';

  @override
  String get obsQuotaStatusWarning => '경고';

  @override
  String get obsQuotaStatusExhausted => '소진됨';

  @override
  String get obsQuotaStatusUnknown => '알 수 없음';

  @override
  String get obsGoalNoActiveTitle => '활성 목표가 없습니다';

  @override
  String get obsGoalNoActiveBody =>
      '목표를 설정하면 에이전트에 목적과 선택적 토큰 예산을 부여합니다. 실행이 완료될수록 예산이 채워지고, 거의 소진되면 에이전트에게 마무리를 유도합니다.';

  @override
  String get obsGoalSetGoal => '목표 설정';

  @override
  String get obsGoalTokenBudget => '토큰 예산';

  @override
  String obsGoalTokensLeft(String tokens) {
    return '$tokens 남음';
  }

  @override
  String obsGoalTokensUsedNoBudget(String tokens) {
    return '$tokens (예산 미설정)';
  }

  @override
  String get obsGoalTokensUsed => '사용한 토큰';

  @override
  String get obsGoalElapsed => '경과 시간';

  @override
  String get obsGoalWrapUp => '마무리';

  @override
  String get obsGoalClear => '목표 지우기';

  @override
  String get obsGoalFallbackTitle => '목표';

  @override
  String get obsGoalSubtitle => '목표 모드 예산';

  @override
  String get obsGoalStatusActive => '활성';

  @override
  String get obsGoalStatusPaused => '일시 중지';

  @override
  String get obsGoalStatusBudgetLimited => '예산 제한';

  @override
  String get obsGoalStatusComplete => '완료';

  @override
  String get obsGoalStatusDropped => '중단됨';

  @override
  String get obsGoalObjectiveLabel => '목적';

  @override
  String get obsGoalBudgetLabel => '토큰 예산 (선택)';

  @override
  String get obsGoalSetAction => '목표 설정';

  @override
  String get obsBenchmarkPassAt1 => 'pass@1';

  @override
  String get obsBenchmarkSuccessPct => '성공 %';

  @override
  String get obsBenchmarkPassed => '통과';

  @override
  String get obsBenchmarkFailed => '실패';

  @override
  String get obsBenchmarkErrors => '오류';

  @override
  String get obsBenchmarkSpend => '지출';

  @override
  String get obsBenchmarkCostPerTask => '작업당 비용';

  @override
  String get obsBenchmarkTrials => '시도';

  @override
  String get obsBenchmarkNoTrials => '아직 채점할 실행이 없습니다.';

  @override
  String obsBenchmarkAndMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '외 $count건',
      one: '외 1건',
    );
    return '$_temp0';
  }

  @override
  String get obsBenchmarkTrialPass => '통과';

  @override
  String get obsBenchmarkTrialFail => '실패';

  @override
  String get obsBenchmarkTrialError => '오류';

  @override
  String get obsBenchmarkTrialRunning => '실행 중';

  @override
  String get obsBenchmarkReward => '보상';

  @override
  String get obsBenchmarkReport => '리포트';

  @override
  String get obsBenchmarkCopyMarkdown => '마크다운 복사';

  @override
  String get obsBenchmarkCopied => '리포트를 클립보드에 복사했습니다';

  @override
  String get obsBehaviorCaption =>
      '내 메시지에서 파싱한 좌절 신호입니다. 에이전트 점수가 아니라 대화 상태를 보는 지표입니다. 이 기기에서 로컬로 계산되며 외부로 전송되지 않습니다.';

  @override
  String get obsBehaviorMessagesAnalyzed => '분석한 메시지';

  @override
  String get obsBehaviorTotalSignals => '전체 신호';

  @override
  String get obsBehaviorYelling => '고함';

  @override
  String get obsBehaviorProfanity => '욕설';

  @override
  String get obsBehaviorAnguish => '괴로움';

  @override
  String get obsBehaviorNegation => '부정';

  @override
  String get obsBehaviorRepetition => '반복';

  @override
  String get obsBehaviorBlame => '비난';

  @override
  String get obsBehaviorConversationsTitle => '좌절 신호가 가장 많은 대화';

  @override
  String get obsBehaviorConversationsSubtitle => '메시지 대비 신호 밀도로 정렬했습니다.';

  @override
  String get obsBehaviorNoSignals => '좌절 신호가 없습니다. 순조롭게 진행 중입니다.';

  @override
  String obsBehaviorMessagesCount(String count) {
    return '메시지 $count개 분석';
  }

  @override
  String obsBehaviorSignalsCount(String count) {
    return '신호 $count개';
  }

  @override
  String get obsAgentStatusIdle => '유휴';

  @override
  String get obsAgentKindSub => '서브';

  @override
  String get noChecksOnCommit => '이 커밋에서 실행된 검사가 없습니다.';

  @override
  String checksSummaryRunning(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '실행 중 — 작업 $count개',
      one: '실행 중 — 작업 1개',
    );
    return '$_temp0';
  }

  @override
  String checksSummarySuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '모든 검사 통과 — 작업 $count개',
      one: '모든 검사 통과 — 작업 1개',
    );
    return '$_temp0';
  }

  @override
  String checksSummaryNeutral(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '완료 — 작업 $count개',
      one: '완료 — 작업 1개',
    );
    return '$_temp0';
  }

  @override
  String checksSummaryFailure(int failed, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '작업 $total개',
      one: '작업 1개',
    );
    return '$_temp0 중 $failed개 실패';
  }

  @override
  String graphJobsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '작업 $count개',
      one: '작업 1개',
    );
    return '$_temp0';
  }

  @override
  String matrixJobLabel(String jobId) {
    return '매트릭스: $jobId';
  }

  @override
  String get jobLogsPending => '작업이 끝나면 여기에 로그가 표시됩니다.';

  @override
  String get jobLogsUnavailable => '이 작업의 로그를 사용할 수 없습니다.';

  @override
  String get noLogsForStep => '이 단계의 로그가 없습니다.';

  @override
  String get jobLogsTruncated => '로그가 잘렸습니다. 가장 최근 출력을 표시합니다.';

  @override
  String get fullLog => '전체 로그';

  @override
  String get copyLogs => '로그 복사';

  @override
  String get resizeGraph => '드래그하여 그래프 크기 조절';

  @override
  String workflowRunStartedAgo(String time) {
    return '$time에 시작됨';
  }

  @override
  String workflowRunCompletedAgo(String time) {
    return '$time에 완료됨';
  }

  @override
  String get chatBridgesTitle => '채팅 브리지';

  @override
  String chatProviderDescription(String provider, String command) {
    return '$provider에서 봇을 멘션해 에이전트에게 작업을 맡기거나, $command로 티켓 초안을 만드세요.';
  }

  @override
  String chatConnectProvider(String provider) {
    return '$provider 연결';
  }

  @override
  String get chatDisconnectProvider => '연결 해제';

  @override
  String chatConnectedTo(String botName, String teamName) {
    return '$teamName의 $botName';
  }

  @override
  String get chatStateLive => '실시간';

  @override
  String get chatStateConnecting => '연결 중…';

  @override
  String get chatStateError => '연결 오류';

  @override
  String get chatNotConnected => '연결되지 않음';

  @override
  String chatStreamingUnavailable(String provider) {
    return '이 $provider 앱은 실시간 스트리밍이 꺼져 있어 답변이 한 메시지로 도착합니다.';
  }

  @override
  String chatAdminOnly(String provider) {
    return '이 워크스페이스의 $provider 연결은 관리자만 할 수 있습니다.';
  }

  @override
  String chatConnectHint(String provider) {
    return '$provider 앱을 만든 뒤 자격 증명을 여기에 붙여넣으세요. Control Center가 $provider로 연결하므로 이 서버에 공인 주소가 필요하지 않습니다.';
  }

  @override
  String chatOpenConsole(String provider) {
    return '$provider 콘솔 열기';
  }

  @override
  String get chatOpenSetupGuide => '설정 가이드';

  @override
  String get chatFieldBotToken => '봇 토큰';

  @override
  String get chatFieldAppToken => '앱 수준 토큰';

  @override
  String get chatFieldConfigRefreshToken => '앱 구성 토큰';

  @override
  String chatFieldOptional(String label) {
    return '$label (선택)';
  }

  @override
  String chatLinkMyAccount(String provider) {
    return '내 $provider 계정 연결';
  }

  @override
  String chatLinkMyAccountDescription(String provider) {
    return '$provider 계정을 연결하면 거기서 보낸 메시지가 내 이름으로 표시됩니다.';
  }

  @override
  String chatLinkedAs(String externalUserId) {
    return '$externalUserId에 연결됨';
  }

  @override
  String chatLinkCodeTitle(String provider) {
    return '$provider 계정 연결';
  }

  @override
  String chatLinkCodeInstruction(String provider) {
    return '이 코드를 $provider 봇에게 다이렉트 메시지로 보내세요. 한 번만 사용할 수 있으며 15분 후 만료됩니다.';
  }

  @override
  String chatLinkCodeLinked(String provider) {
    return '$provider 계정이 연결되었습니다. 해당 채널에서 보내는 메시지는 본인 이름으로 표시됩니다.';
  }

  @override
  String get chatLinkedAccounts => '연결된 계정';

  @override
  String chatNoLinkedAccounts(String provider) {
    return '아직 $provider 계정을 연결한 사람이 없습니다.';
  }

  @override
  String chatLinkedMemberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '연결된 계정 $count개',
      one: '연결된 계정 1개',
    );
    return '$_temp0';
  }

  @override
  String chatLinkMethodEmail(String externalUserId) {
    return '$externalUserId · 이메일로 매칭됨';
  }

  @override
  String chatLinkMethodCode(String externalUserId) {
    return '$externalUserId · 코드로 연결됨';
  }

  @override
  String get chatUnlink => '연결 해제';

  @override
  String get chatCustomizeBot => '봇 맞춤 설정';

  @override
  String get chatCustomizeBotDescription => '봇 이름, 자기소개, 슬래시 명령 이름을 바꿀 수 있습니다.';

  @override
  String get chatCustomizeBotUnavailable =>
      '봇을 수정하려면 Control Center에 앱 구성 토큰이 필요합니다. 다시 연결하고 토큰을 포함하세요.';

  @override
  String chatCreateAppTitle(String provider) {
    return '$provider 앱 만들기';
  }

  @override
  String chatCreateAppHint(String provider) {
    return 'Control Center가 필요한 권한과 이벤트가 이미 설정된 $provider 앱을 만들어 드립니다. $provider에서 마친 뒤 자격 증명을 여기에 붙여넣으세요.';
  }

  @override
  String get chatCreateApp => '앱 만들기';

  @override
  String get chatCreateAppCta => '대신 앱 만들기';

  @override
  String get chatAppNameLabel => '앱 이름';

  @override
  String get chatBotDisplayNameLabel => '봇 이름 (@ 뒤에 입력하는 이름)';

  @override
  String get chatDescriptionLabel => '짧은 설명';

  @override
  String get chatAgentDescriptionLabel => '봇이 할 수 있다고 말하는 내용';

  @override
  String get chatCommandLabel => '슬래시 명령';

  @override
  String get chatDirectMessages => '다이렉트 메시지';

  @override
  String chatDirectMessagesHint(String provider) {
    return '멤버가 DM에서 봇과 대화할 수 있습니다. 유료 $provider 요금제가 필요할 수 있습니다.';
  }

  @override
  String chatAppCreated(String provider, String appId) {
    return '$provider가 앱 $appId을(를) 만들었습니다.';
  }

  @override
  String chatRemainingSteps(String provider) {
    return '남은 몇 단계는 $provider에서만 할 수 있습니다:';
  }

  @override
  String get chatStepAppToken => '앱 수준 토큰 생성';

  @override
  String get chatStepInstall => '앱 설치';

  @override
  String get chatOpenAppSettings => '앱 설정 열기';

  @override
  String get chatContinueToCredentials => '자격 증명 붙여넣기';

  @override
  String chatBotUpdated(String provider) {
    return '$provider에서 봇이 업데이트되었습니다.';
  }

  @override
  String chatScopesChangedReinstall(String provider) {
    return '$provider에서 앱 권한이 변경되었습니다. 적용하려면 앱을 다시 설치하세요.';
  }

  @override
  String get chatReinstallApp => '앱 다시 설치';

  @override
  String chatIconNotEditable(String provider) {
    return '봇 아이콘은 $provider의 앱 설정에서만 바꿀 수 있습니다.';
  }

  @override
  String chatCreateAppLinkHint(String provider) {
    return '$provider에서 직접 만들 수도 있으며 토큰은 필요 없습니다. 위 설정은 링크에 함께 포함됩니다.';
  }

  @override
  String chatCreateAppWithLink(String provider) {
    return '$provider에서 만들기';
  }

  @override
  String chatSetupLinkBody(String provider) {
    return '이 구성이 미리 채워진 상태로 $provider가 브라우저에서 열렸습니다. 거기서 앱을 만든 뒤 이 단계를 마치고 토큰을 가져와 주세요.';
  }

  @override
  String chatSetupLinkNotManageable(String provider) {
    return '$provider는 만든 앱을 알려주지 않으므로, 여기서 봇을 맞춤 설정하려면 나중에 앱 구성 토큰이 필요합니다.';
  }

  @override
  String get chatStepCreateApp => '미리 채워진 구성으로 앱 만들기';

  @override
  String chatStepCreateAppHint(String provider) {
    return '$provider에서 워크스페이스를 선택한 뒤 확인하세요.';
  }

  @override
  String get chatStepAppTokenHint =>
      'Basic information → app-level tokens, connections:write 스코프 포함.';

  @override
  String get chatStepInstallHint => 'Install app → bot user OAuth 토큰을 복사하세요.';

  @override
  String get aboutAppVersion => '앱 버전';

  @override
  String get aboutServerVersion => '연결된 서버';

  @override
  String get aboutRpcCatalog => 'RPC 카탈로그';

  @override
  String get aboutServerUnknown => '보고되지 않음';

  @override
  String get serverStaleTitle => '번들 서버가 이 앱보다 오래되었습니다';

  @override
  String serverStaleBody(String serverVersion, String appVersion) {
    return '실행 중인 cc_server는 $serverVersion이고 이 앱은 $appVersion입니다. 최신 번들 서버 빌드를 쓰려면 앱을 다시 시작하세요.';
  }

  @override
  String get serverStaleRemoteTitle => '연결된 서버가 이 앱보다 오래되었습니다';

  @override
  String serverStaleRemoteBody(String serverVersion, String appVersion) {
    return '연결된 cc_server는 $serverVersion이고 이 앱은 $appVersion입니다. 서버를 업데이트하고 cc_server 프로세스를 다시 시작하세요.';
  }

  @override
  String get updateCheckButton => '업데이트 확인';

  @override
  String get updateChecking => '업데이트를 확인하는 중…';

  @override
  String get updateUpToDate => '최신 버전입니다';

  @override
  String get updateDeferredBusy => '업데이트가 준비되었지만 회의가 녹화 중입니다. 녹화가 끝나면 안내합니다.';

  @override
  String get updateOpenedReleasesPage => '브라우저에서 릴리스 페이지를 열었습니다.';

  @override
  String get updateCheckFailed => '업데이트 확인에 실패했습니다';

  @override
  String updateAvailableVersion(String version) {
    return '$version 버전을 사용할 수 있습니다.';
  }

  @override
  String get updateBannerTitle => '새 Control Center를 사용할 수 있습니다';

  @override
  String get updateBannerRefresh => '새로고침';

  @override
  String get updateBlockedRecording =>
      '회의가 녹화 중이라 새로고침이 일시 중지되었습니다. 녹화가 끝나면 다시 로드됩니다.';

  @override
  String get settingsScopeYou => '나';

  @override
  String get settingsScopeWorkspace => '워크스페이스';

  @override
  String get settingsScopeServer => '서버';

  @override
  String get settingsProfile => '프로필 및 신원';

  @override
  String get settingsYourDevices => '내 기기';

  @override
  String get settingsWorkspaceGeneral => '일반';

  @override
  String get settingsServerConnection => '연결 및 상태';

  @override
  String get settingsModelProviders => '모델 제공업체';

  @override
  String get settingsVoiceModels => '음성 및 미팅 모델';

  @override
  String get settingsDiagnostics => '진단 및 개인정보 보호';

  @override
  String get settingsAbout => '정보';

  @override
  String get settingsProfileDescription =>
      '이 워크스페이스에서 사용하는 이름, 이메일, git 신원입니다. 워크스페이스를 바꾸면 이 설정도 바뀝니다. 사용자 이름, 로그인, 기기는 설정 → 나 → 프로필에서 계정에 그대로 남습니다.';

  @override
  String get settingsServerConnectionDescription =>
      '이 클라이언트가 연결하는 서버와, 이 서버가 공유되는 방식(mDNS, 터널, 릴레이)입니다.';

  @override
  String get settingsAboutDescription => '빌드 신원과 업데이트입니다.';

  @override
  String get settingsDiagnosticsDescription =>
      '이 설치의 격리, 인덱싱, 동기화, 로깅, 크래시 리포팅입니다.';

  @override
  String get settingsWorkspaceGeneralDescription =>
      '이 워크스페이스의 모든 사용자가 공유하는 정책과 규칙입니다.';

  @override
  String get settingsWorkspaceMeetingsDescription =>
      '이 워크스페이스의 회의에 쓰이는 노트 템플릿과 저장된 음성입니다.';

  @override
  String get settingsWorkspacePolicyLabel => '워크스페이스 정책';

  @override
  String get settingsWorkspacePolicyDescription =>
      '이 워크스페이스의 모든 구성원과 모든 에이전트에 적용됩니다.';

  @override
  String get settingsSecretGlobsLabel => '시크릿 경로 제외';

  @override
  String get settingsSecretGlobsHelp =>
      '한 줄에 glob 하나. 기본 제외 항목에 더해, 코드가 표시되는 화면에서 뷰어와 게스트에게 이 경로가 숨겨집니다.';

  @override
  String get settingsReviewConcurrencyLabel => '리뷰 팬아웃';

  @override
  String get settingsReviewConcurrencyHelp =>
      '개수를 지정하지 않았을 때 병렬로 보내는 리뷰어 수입니다.';

  @override
  String get settingsReviewLevelLabel => '리뷰 수준';

  @override
  String get settingsReviewLevelHelp =>
      'AI 리뷰의 깊이와, 발견한 내용을 처음에 얼마나 보고할지 정합니다. 아무것도 버리지 않습니다. 가벼운 수준은 사소한 항목을 빼지 않고 묶어 보여줍니다.';

  @override
  String get reviewLevelLight => '가벼움';

  @override
  String get reviewLevelBalanced => '균형';

  @override
  String get reviewLevelThorough => '철저함';

  @override
  String get reviewLevelLightHint => '리뷰어 1명. 실질적으로 중요한 내용만 먼저 보고합니다.';

  @override
  String get reviewLevelBalancedHint => 'QA, 아키텍처, 구현을 담당하는 리뷰어 3명입니다.';

  @override
  String get reviewLevelThoroughHint => '보안과 성능 전문가를 더하고, 발견한 내용을 모두 보고합니다.';

  @override
  String get askAiReviewAtLevel => '다른 수준으로 리뷰';

  @override
  String get reviewFindingResolve => '수정됨';

  @override
  String get reviewFindingResolveHint => '이 항목을 수정됨으로 표시합니다. 리뷰 집계에서 빠집니다.';

  @override
  String reviewConfirmerLabel(int number) {
    return '리뷰어 $number';
  }

  @override
  String get reviewFindingDismiss => '무시';

  @override
  String get reviewFindingDismissHint =>
      '실제 문제가 아닙니다. 이후 PR에서 리뷰어가 이 패턴을 표시하지 않습니다.';

  @override
  String get reviewFindingReopen => '다시 열기';

  @override
  String get reviewFindingStatusUndoLabel => '항목 상태';

  @override
  String get reviewFindingDismissTitle => '이 항목 무시하기';

  @override
  String get reviewFindingDismissReasonHint => '해당되지 않는 이유를 적어 주세요. 리뷰어가 읽습니다.';

  @override
  String reviewFindingStatusFailed(String error) {
    return '항목을 업데이트하지 못했습니다: $error';
  }

  @override
  String get reviewStaleTitle => '이 리뷰는 오래되었습니다';

  @override
  String get reviewStaleBody =>
      '이 리뷰가 실행된 이후 풀 리퀘스트가 변경되었습니다. 더 이상 없는 코드를 가리키는 항목이 있을 수 있습니다.';

  @override
  String reviewStaleReviewedAt(String sha) {
    return '$sha에서 리뷰됨';
  }

  @override
  String get reviewStaleRerun => '다시 리뷰';

  @override
  String reviewStaleNotificationTitle(int prNumber) {
    return '#$prNumber 리뷰가 오래됨';
  }

  @override
  String reviewStaleNotificationBody(String title) {
    return '마지막 리뷰 이후 $title에 새 커밋이 있습니다.';
  }

  @override
  String get reviewCategorySecurity => '보안';

  @override
  String get reviewCategoryStability => '안정성';

  @override
  String get reviewCategoryDataIntegrity => '데이터 무결성';

  @override
  String get reviewCategoryCorrectness => '정확성';

  @override
  String get reviewCategoryPerformance => '성능';

  @override
  String get reviewCategoryMaintainability => '유지보수성';

  @override
  String get reviewEffortQuickWin => '손쉬운 개선';

  @override
  String get reviewEffortModerate => '보통';

  @override
  String get reviewEffortHeavyLift => '큰 작업';

  @override
  String get reviewProposedFix => '제안된 수정';

  @override
  String get reviewAiAgentPrompt => 'AI 에이전트용 프롬프트';

  @override
  String get reviewCopyAiPrompt => '프롬프트 복사';

  @override
  String get settingsWorkspaceAdminOnly => '워크스페이스 관리자만 변경할 수 있습니다.';

  @override
  String get settingsModelsTitle => '모델';

  @override
  String get settingsModelsDescription =>
      '지정된 것이 없을 때 실행이 사용할 모델과 추론 강도, 그리고 짧은 작업에 쓸 모델입니다.';

  @override
  String get settingsModelsDefaultTitle => '기본 모델';

  @override
  String get settingsModelsDefaultDescription =>
      '모델을 지정하지 않은 대화, 파이프라인 노드, 일정은 이 모델로 실행됩니다. 대화에서는 언제든 바꿀 수 있습니다.';

  @override
  String get settingsModelsDefaultUnset => '설정 안 함';

  @override
  String get settingsModelsDefaultMissing =>
      '기본값이 없으면 모델을 지정하지 않은 실행은 누군가 모델을 고를 때까지 거부됩니다.';

  @override
  String get settingsModelsSmallTaskTitle => '짧은 작업용 모델';

  @override
  String get settingsModelsSmallTaskDescription =>
      '제목, 요약 등 짧은 작업에 이 모델을 씁니다. 자동을 고르면 기본 모델의 제공자에서 빠른 모델을 고릅니다.';

  @override
  String get settingsModelsSmallTaskAutomatic => '자동';

  @override
  String get workspaceBudgetTitle => '월간 예산';

  @override
  String get workspaceBudgetDescription =>
      '이 워크스페이스의 실행에 한 달 동안 쓸 수 있는 최대 금액입니다. UTC 기준으로 계산합니다.';

  @override
  String workspaceBudgetSpentOf(String spent, String limit, int percent) {
    return '이번 달 $limit 중 $spent 사용 ($percent%)';
  }

  @override
  String workspaceBudgetSpentNoLimit(String spent) {
    return '이번 달 $spent 사용. 한도가 설정되지 않았습니다.';
  }

  @override
  String get workspaceBudgetLimitLabel => '월간 한도';

  @override
  String workspaceBudgetLimitInvalid(String max) {
    return '0보다 크고 $max 이하의 금액을 입력하세요.';
  }

  @override
  String get workspaceBudgetSave => '한도 저장';

  @override
  String get workspaceBudgetRemove => '한도 제거';

  @override
  String get workspaceBudgetHardStopTitle => '한도에서 사람 없는 실행 보류';

  @override
  String get workspaceBudgetHardStopDescription =>
      '이번 달 지출이 한도에 도달하면, 사람이 입력하지 않고 시작되는 실행(일정, 목표, PR 답변, 하위 대화의 보고)은 최대 7일 동안 더 높은 한도나 다음 달을 기다리며 보류되고, 에이전트는 하위 대화를 시작할 수 없습니다. 이미 진행 중인 실행은 끝까지 진행되며, 사람이 보낸 메시지는 여전히 실행을 시작합니다. 꺼져 있으면 한도에 도달해도 경고만 기록됩니다.';

  @override
  String get workspaceBudgetBlockedTitle => '월간 한도에 도달했습니다';

  @override
  String get workspaceBudgetBlockedBody =>
      '사람이 직접 시작하지 않은 실행이 대기 중이며 에이전트는 하위 대화를 시작할 수 없습니다. 한도를 올리거나 없애서 풀어주거나 다음 달까지 기다리세요.';

  @override
  String get chatMyAccountsTitle => '연결된 채팅 계정';

  @override
  String get settingsServerSso => '싱글 사인온';

  @override
  String get settingsServerSsoDescription =>
      'SAML 및 OpenID Connect 로그인과 사용자 프로비저닝';

  @override
  String get ssoProviderSaml => 'SAML';

  @override
  String get ssoProviderOidc => 'OpenID Connect';

  @override
  String get ssoEnabledDescription => '사용자가 이 제공자로 로그인할 수 있습니다';

  @override
  String get ssoEnabledDescriptionOn => '이 제공자로 로그인이 활성화되어 있습니다';

  @override
  String get ssoIdpMetadataLabel => 'IdP 메타데이터 XML';

  @override
  String get ssoIdpMetadataHint => 'IdP의 EntityDescriptor XML을 붙여넣으세요';

  @override
  String get ssoEmailAttributeLabel => '이메일 특성';

  @override
  String get ssoDisplayNameAttributeLabel => '표시 이름 특성';

  @override
  String get ssoGroupsAttributeLabel => '그룹 특성';

  @override
  String get ssoIssuerLabel => 'Issuer URL';

  @override
  String get ssoClientIdLabel => 'Client ID';

  @override
  String get ssoGroupsClaimLabel => '그룹 클레임';

  @override
  String get ssoAutoMemberLabel => '첫 로그인 시 모든 워크스페이스에 사용자 추가';

  @override
  String get ssoAutoMemberDescription => '끄면 워크스페이스마다 초대가 필요합니다';

  @override
  String get ssoAllowJitLabel => '첫 로그인 시 알 수 없는 사용자 프로비저닝';

  @override
  String get ssoAllowJitDescription => '끄면 기존 계정이 없는 사용자를 거부합니다';

  @override
  String get ssoAllowIdpInitiatedLabel => '요청하지 않은(IdP 시작) 로그인 허용';

  @override
  String get ssoAllowIdpInitiatedDescription => '앱을 바로 실행하는 IdP 포털 전용입니다';

  @override
  String get ssoWantResponseSignedLabel => '서명된 응답 엔벨로프 필수';

  @override
  String get ssoWantResponseSignedDescription => 'Assertion 서명은 항상 필요합니다';

  @override
  String get ssoTestConnectionButton => '연결 테스트';

  @override
  String get ssoTestConnectionOk => '연결됨:';

  @override
  String get ssoCopySpMetadata => 'SP 메타데이터 복사';

  @override
  String get ssoCopySpMetadataDone => 'SP 메타데이터를 클립보드에 복사했습니다';

  @override
  String get ssoSavedToast => '싱글 사인온 설정을 저장했습니다';

  @override
  String get ssoUnavailable =>
      '이 서버는 싱글 사인온 설정을 제공하지 않습니다. 서버 바이너리를 업데이트한 뒤 다시 시도하세요.';

  @override
  String get ssoScimCardTitle => '사용자 프로비저닝(SCIM)';

  @override
  String get ssoScimDescription =>
      'IdP의 SCIM 커넥터를 아래 엔드포인트에 bearer 토큰과 함께 지정하세요. 디프로비저닝하면 몇 초 안에 세션과 워크스페이스 접근이 취소됩니다. 서버는 터널 또는 공개 URL로 IdP에서 접근할 수 있어야 합니다.';

  @override
  String get ssoScimEndpoint => 'SCIM 엔드포인트';

  @override
  String get ssoScimEndpointUnknownOrigin => '먼저 서버의 공개 URL을 설정하거나 터널을 켜세요';

  @override
  String get ssoScimRegenerate => '토큰 재생성';

  @override
  String get ssoScimRegenerateConfirm =>
      '새 SCIM bearer 토큰을 생성할까요? 이전 토큰은 즉시 사용할 수 없게 됩니다.';

  @override
  String get ssoScimTokenTitle => 'Bearer 토큰';

  @override
  String get ssoScimTokenPresent => '토큰이 구성되어 있습니다';

  @override
  String get ssoScimTokenAbsent => '아직 토큰이 없습니다 — SCIM을 쓰려면 생성하세요';

  @override
  String get ssoScimTokenOnce => 'SCIM 토큰(한 번만 표시)';

  @override
  String ssoSignInWith(String provider) {
    return '$provider(으)로 로그인';
  }

  @override
  String get ssoOpensBrowser => '브라우저를 열어 로그인을 완료합니다';

  @override
  String get ssoWaitingForBrowser => '브라우저에서 로그인을 마칠 때까지 기다리는 중…';

  @override
  String get ssoBrowserOpenFailed => '싱글 사인온을 위해 브라우저를 열 수 없습니다';

  @override
  String get ssoUseManualPairing => '대신 초대 또는 페어링 키로 로그인';

  @override
  String get ssoHideManualPairing => '수동 페어링 숨기기';

  @override
  String get ssoClientIdHint => '공개(PKCE) 클라이언트 — 시크릿이 필요하지 않습니다';

  @override
  String get ssoClientSecretLabel => 'Client secret(선택)';

  @override
  String get ssoClientSecretHintUnset => '기밀 IdP 클라이언트에만 필요합니다';

  @override
  String get ssoClientSecretHintSet => '시크릿이 저장되어 있습니다 — 유지하려면 비워 두세요';

  @override
  String get ssoPairingToggle => '수동 페어링 허용(초대 코드 및 페어링 키)';

  @override
  String get ssoPairingToggleDescription =>
      '끄면 가입은 싱글 사인온만 가능합니다. 새 기기는 SSO 로그인으로 들어오고, 기존 기기는 계속 사용할 수 있습니다';

  @override
  String get ssoPairConfirmTitle => '서버에 연결할까요?';

  @override
  String ssoPairConfirmBody(String server) {
    return '$server의 로그인 자격 증명이 도착했지만, 이 앱에서 로그인을 시작하지 않았습니다. 이 서버에 연결할까요?';
  }

  @override
  String get ssoPairConfirmConnect => '연결';

  @override
  String get ssoPairConfirmCancel => '무시';

  @override
  String get forgeConnections => '코드 호스팅';

  @override
  String get connect => '연결';

  @override
  String get disconnect => '연결 해제';

  @override
  String get notConnected => '연결되지 않음';

  @override
  String get checkingConnection => '연결 확인 중…';

  @override
  String forgeTokenTitle(String forge) {
    return '$forge 토큰';
  }

  @override
  String get settingsAudio => '오디오';

  @override
  String get settingsAudioDescription => '마이크, 받아쓰기, 회의 감지 및 사운드스케이프 출력.';

  @override
  String get audioDevicesSection => '오디오 장치';

  @override
  String get inputProfileSection => '입력 프로필';

  @override
  String get inputProfileVoiceIsolation => '음성 분리';

  @override
  String get inputProfileVoiceIsolationHint =>
      '본인 목소리를 앞에 둡니다. 받아쓰기와 회의를 텍스트로 변환하기 전에 주변의 음악, 영상, 기타 소리는 낮춰집니다.';

  @override
  String get inputProfileStudio => '스튜디오';

  @override
  String get inputProfileStudioHint =>
      '마이크 소리를 아무 처리 없이 그대로 사용합니다. 조용한 방이나 자체적으로 소리를 정리하는 마이크에 적합합니다.';

  @override
  String get inputProfileCustom => '사용자 지정';

  @override
  String get inputProfileCustomHint => '처리 방식을 직접 선택합니다.';

  @override
  String get inputProfileEchoCancellation => '에코 제거';

  @override
  String get inputProfileEchoCancellationHint =>
      '이 컴퓨터에서 재생되는 소리를 마이크에서 빼내어, 영상이나 통화 소리가 본인의 발언으로 기록되지 않도록 합니다.';

  @override
  String get inputProfileNoiseSuppression => '소음 억제';

  @override
  String get inputProfileNoiseSuppressionHint =>
      '음성을 받아쓰기하기 전에 본인 목소리가 아닌 소리를 줄입니다.';

  @override
  String get voiceInputBehaviorSection => '받아쓰기 및 회의';

  @override
  String get audioOutputDeviceTitle => '출력 장치';

  @override
  String get audioOutputDefaultHint => '앱의 모든 소리는 시스템 기본 출력으로 재생됩니다.';

  @override
  String get audioOutputGone =>
      '선택한 출력 장치가 더 이상 연결되어 있지 않습니다. 다른 장치를 고를 때까지 시스템 기본값이 사용됩니다.';

  @override
  String get reviewHubIntroBody =>
      '에이전트가 diff를 분석하고 변경 영역을 파악한 뒤 합의된 판정을 내립니다.';

  @override
  String get reviewHubAlreadyRunning => '이 풀 리퀘스트에 대한 리뷰가 이미 진행 중입니다';

  @override
  String reviewHubDeltaSummary(int resolved, int added, int open) {
    return '마지막 리뷰 이후: $resolved 해결됨 · $added 새로 추가됨 · $open 아직 미해결';
  }

  @override
  String reviewHubDeltaPreviousSha(String sha) {
    return '이전 리뷰 시점: $sha';
  }

  @override
  String reviewArtifactFixAll(int count) {
    return '발견 항목 $count개 에이전트에게 보내기';
  }

  @override
  String reviewArtifactFixSelected(int count) {
    return '선택한 $count개 에이전트에게 보내기';
  }

  @override
  String reviewArtifactCommentSelected(int count) {
    return '선택한 $count개에 댓글';
  }

  @override
  String get webConnectStayConnected => '이 장치에서 연결 유지';

  @override
  String get webConnectStayConnectedDetail => '이 장치에서 연결 유지 (키가 이 브라우저에 저장됩니다)';

  @override
  String failedToCreateWorkspace(String error) {
    return '워크스페이스를 만들지 못했습니다: $error';
  }

  @override
  String committedRelative(String relative) {
    return '$relative에 커밋됨';
  }

  @override
  String get newConversation => '새 대화';

  @override
  String get untitledConversation => '제목 없는 대화';

  @override
  String get conversationTitleOptionalHint =>
      '선택 사항 — 비워 두면 제목 모델이 자동으로 이름을 붙입니다';

  @override
  String get contentSynthesizerUnavailable =>
      'Content synthesizer 에이전트가 없거나 작동하는 러너가 없습니다';

  @override
  String get conversationTitleGenerate => '생성';

  @override
  String get conversationTitleNoMessages => '먼저 메시지를 보내세요. 제목은 그 메시지로 생성됩니다.';

  @override
  String get conversationTitleGenerateFailed => '제목을 생성하지 못했습니다. 다시 시도하세요.';

  @override
  String get startThread => '스레드 시작';

  @override
  String get deleteSpaceConfirm => '이 스페이스를 삭제할까요? 모든 메시지가 사라집니다.';

  @override
  String threadTabTitle(String title) {
    return '스레드: $title';
  }

  @override
  String threadReplyCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '답글 $count개',
      one: '답글 1개',
    );
    return '$_temp0';
  }

  @override
  String threadLastReply(String time) {
    return '마지막 답글 $time';
  }

  @override
  String get signInAgain => '다시 로그인';

  @override
  String get forgeSignInBannerTitle => '이 워크스페이스에 코드 호스팅이 연결되어 있지 않습니다';

  @override
  String get forgeSignInBannerBody =>
      '로그인이 만료되었거나 취소되었거나, 이 워크스페이스가 자체 GitHub App을 사용합니다. 로그인할 때까지 풀 리퀘스트, 리뷰, 저장소 동기화가 일시 중지됩니다.';

  @override
  String get forgeSignInBannerAction => '로그인';

  @override
  String get ticketing => '티켓팅';

  @override
  String get ticketingProviderHelp =>
      '티켓이 있는 위치입니다. 로컬은 Control Center에 보관합니다.';

  @override
  String providerComingSoon(String provider) {
    return '$provider (곧)';
  }

  @override
  String get ticketProviderLocal => '로컬';

  @override
  String get providerApps => '프로바이더 앱';

  @override
  String get providerAppsDescription =>
      '이 서버가 각 제공업체에 직접 등록한 앱입니다. 사용자는 이 앱을 통해 로그인하고, 웹훅, 폴링, 동기화 같은 백그라운드 작업도 이 앱에서 실행되며 개인의 로그인으로 실행되지 않습니다.';

  @override
  String get providerAppId => '앱 ID';

  @override
  String get providerPrivateKey => '비공개 키';

  @override
  String get providerClientId => '클라이언트 ID';

  @override
  String get providerClientSecret => '클라이언트 시크릿';

  @override
  String get providerCallbackUrl => '콜백 URL';

  @override
  String get providerAppFullyConfigured =>
      '서버가 자체 자격 증명으로 동작하며, 사용자가 로그인할 수 있습니다.';

  @override
  String get providerAppServerOnly =>
      '서버가 자체 자격 증명으로 동작합니다. 사용자가 로그인하려면 클라이언트 ID와 시크릿을 추가하세요.';

  @override
  String get providerAppSignInOnly =>
      '사용자가 로그인할 수 있습니다. 백그라운드 작업은 해당 사용자 자격 증명으로 대체됩니다.';

  @override
  String providerAppInstalledOn(String accounts) {
    return '자격 증명이 정상입니다. 설치된 계정: $accounts';
  }

  @override
  String get couldNotOpenBrowser => '브라우저를 열 수 없습니다. 링크를 복사해 직접 로그인을 완료하세요.';

  @override
  String get contextUsage => '컨텍스트 사용량';

  @override
  String get contextUsageFull => '가득 참';

  @override
  String get contextUsageTokens => '토큰';

  @override
  String get contextSeeMore => '더 보기';

  @override
  String get contextSegmentSystemPrompt => '시스템 프롬프트';

  @override
  String get contextSegmentRules => '규칙';

  @override
  String get contextSegmentSkills => '스킬';

  @override
  String get contextSegmentToolDefinitions => '도구 정의';

  @override
  String get contextSegmentMcpTools => 'MCP 및 동적 도구';

  @override
  String get contextSegmentDeferredTools => '필요 시 로드되는 도구';

  @override
  String get contextSegmentSubagents => '하위 대화';

  @override
  String get contextSegmentMemory => '메모리';

  @override
  String get contextSegmentConversation => '대화';

  @override
  String get contextSegmentRunner => '러너 프롬프트, 도구 및 턴 작업';

  @override
  String get contextUsageMeasured => '모델의 마지막 호출이 보고한 값';

  @override
  String get contextUsageEstimated => '실행이 사용량을 보고할 때까지의 추정치';

  @override
  String get contextExplorerTitle => '컨텍스트';

  @override
  String get contextExplorerEverything => '전체';

  @override
  String get contextExplorerSelectPart => '내용을 확인하려면 항목을 선택하세요';

  @override
  String get contextExplorerUnavailable => '컨텍스트 분석을 사용할 수 없습니다';

  @override
  String get contextRetry => '다시 시도';

  @override
  String get settingsFieldOptional => '선택 사항';

  @override
  String get settingsFilterHint => '이 목록 필터';

  @override
  String get settingsValueNotAvailable => '아직 사용할 수 없음';

  @override
  String get settingsNoEntriesYet => '아직 항목이 없습니다';

  @override
  String get settingsChangedBadge => '변경됨';

  @override
  String get ssoConnectionCardDescription =>
      '이 서버에 로그인하는 방식을 선택한 뒤 해당 연결을 켜세요.';

  @override
  String get ssoUseSamlForSignIn => 'SAML로 로그인';

  @override
  String get ssoUseOidcForSignIn => 'OpenID Connect로 로그인';

  @override
  String get ssoSaveConnection => '연결 저장';

  @override
  String get ssoStateLive => '라이브';

  @override
  String get ssoStateConfiguredOff => '구성됨, 꺼짐';

  @override
  String get ssoStateOnIncomplete => '켜짐, 미완료';

  @override
  String get ssoStateActive => '활성';

  @override
  String get ssoStateAllowed => '허용됨';

  @override
  String get ssoStateNoToken => '토큰 없음';

  @override
  String get ssoSummaryDirectorySync => '디렉터리 동기화';

  @override
  String get ssoSummaryManualPairing => '수동 페어링';

  @override
  String get ssoNoMethodLiveNote =>
      '사용 중인 로그인 방식이 없습니다. 연결을 구성하고 켜기 전까지 새 기기는 초대 또는 페어링 키로 참여합니다.';

  @override
  String get ssoMethodSamlBlurb =>
      'Okta, Entra ID, Google Workspace처럼 SAML 2.0을 지원하는 ID 공급자용입니다.';

  @override
  String get ssoMethodOidcBlurb =>
      'OpenID Connect를 지원하는 ID 공급자용입니다. 보통 두 방식 중 설정이 더 간단합니다.';

  @override
  String get ssoGroupIdentityProvider => 'ID 공급자';

  @override
  String get ssoGroupIdentityProviderSamlDescription =>
      '어설션의 출처와 이 서버가 이를 검증하는 방식입니다.';

  @override
  String get ssoGroupIdentityProviderOidcDescription =>
      '이 서버가 신뢰하는 발급자와 인증에 사용하는 클라이언트입니다.';

  @override
  String get ssoSpEntityIdShortLabel => 'SP 엔터티 ID';

  @override
  String get ssoSpEntityIdDescription => '비워 두면 서버 URL에서 도출합니다.';

  @override
  String get ssoIssuerDescription => '공급자의 디스커버리 문서를 제공하는 기본 URL입니다.';

  @override
  String get ssoSecretStored => '저장됨';

  @override
  String get ssoGroupHandoff => 'ID 공급자에 필요한 정보';

  @override
  String get ssoGroupHandoffDescription => '제공자에서 만든 애플리케이션에 붙여넣으세요.';

  @override
  String get ssoOriginUnknownTitle => '이 서버의 공개 URL을 알 수 없습니다';

  @override
  String get ssoOriginUnknownBody =>
      '로그인 URL과 콜백 URL이 이를 기준으로 만들어지므로, 설정하기 전까지 제공자가 이 서버에 도달할 수 없습니다. 공개 URL을 추가하거나 서버 → 연결에서 터널을 켜세요.';

  @override
  String get ssoAcsUrlLabel => '어설션 소비자 서비스(ACS) URL';

  @override
  String get ssoAcsUrlDescription => '제공자가 서명된 어설션을 보내는 주소입니다.';

  @override
  String get ssoSpEntityIdResolvedLabel => '서비스 제공자 엔터티 ID';

  @override
  String get ssoMetadataUrlLabel => 'SP 메타데이터 URL';

  @override
  String get ssoMetadataUrlDescription => '메타데이터를 가져오는 제공자는 대신 여기서 가져올 수 있습니다.';

  @override
  String get ssoRedirectUriLabel => '리디렉션 URI';

  @override
  String get ssoRedirectUriDescription => '제공자 애플리케이션의 허용된 리디렉션 URI에 추가하세요.';

  @override
  String get ssoSignInUrlLabel => '로그인 URL';

  @override
  String get ssoSignInUrlDescription => '싱글 사인온 로그인을 시작하려면 사용자를 이곳으로 보내세요.';

  @override
  String get ssoGroupAttributeMapping => '속성 매핑';

  @override
  String get ssoGroupAttributeMappingDescription =>
      '각 필드를 담는 클레임입니다. 제공자가 이름을 바꾸지 않았다면 기본값을 유지하세요.';

  @override
  String get ssoGroupAccess => '액세스 및 역할';

  @override
  String get ssoGroupAccessDescription => '로그인에 성공한 사용자가 할 수 있는 작업입니다.';

  @override
  String get ssoDefaultRoleShortLabel => '기본 역할';

  @override
  String get ssoDefaultRoleDescription => '아래 매핑과 일치하는 그룹이 없는 사용자에게 부여됩니다.';

  @override
  String get ssoRoleMapShortLabel => '그룹-역할 매핑';

  @override
  String get ssoRoleMapDescription =>
      '먼저 일치하는 그룹이 적용됩니다. 소유자는 이 방식으로 부여할 수 없습니다.';

  @override
  String get ssoRoleMapGroupHint => '제공자의 그룹 이름';

  @override
  String get ssoRoleMapAdd => '매핑 추가';

  @override
  String get ssoRoleMapEmpty => '매핑이 없습니다. 모든 사용자에게 기본 역할이 부여됩니다.';

  @override
  String get ssoClockSkewShortLabel => '시간 오차';

  @override
  String get ssoClockSkewDescription =>
      '어설션 타임스탬프에 허용하는 초 단위 오차입니다. 대부분의 제공자는 90이면 충분합니다.';

  @override
  String get ssoScimGenerate => '토큰 생성';

  @override
  String get ssoScimTokenOnceBody =>
      '클립보드에 복사되었습니다. 한 번만 표시되며 복구할 수 없으니 지금 제공자에 붙여넣으세요.';

  @override
  String get ssoPairingCardTitle => '수동 페어링';

  @override
  String get ssoPairingCardDescription =>
      '이 서버에 들어가는 다른 방법입니다. 싱글 사인온을 거치지 않는 장치를 위한 초대 코드와 페어링 키입니다.';

  @override
  String settingsCountOfTotal(int count, int total) {
    return '$total개 중 $count개';
  }

  @override
  String get providersNoneConnectedNote =>
      '연결된 제공자가 없어 내장 에이전트 런타임이 실행할 대상이 없습니다. 아래에서 API 키를 추가하거나 로그인하세요.';

  @override
  String get providersFilterHint => '제공자 필터';

  @override
  String get providersNoneMatch => '이 필터와 일치하는 항목이 없습니다';

  @override
  String get providerDeniedHereTitle => '이 워크스페이스에서 거부됨';

  @override
  String get providerDeniedHereBody =>
      '연결되어 있어도 여기 에이전트는 이 제공자를 사용할 수 없습니다. 다른 워크스페이스에는 영향이 없습니다.';

  @override
  String get providerNeedsSignIn => '이 제공자를 사용하려면 로그인하세요';

  @override
  String get providerNeedsApiKey => '이 제공자를 사용하려면 API 키를 추가하세요';

  @override
  String get providerApiKeyLabel => 'API 키';

  @override
  String get providerGenerationDefaults => '제공자 기본값';

  @override
  String get providerNoModelsYet => '아직 보고된 모델이 없습니다. 제공자를 연결한 다음 동기화하세요.';

  @override
  String get providerModelsFilterHint => '모델 필터';

  @override
  String get adaptersNoneReadyNote =>
      '카탈로그에 있는 러너 CLI가 이 컴퓨터에서 하나도 발견되지 않았습니다. 설치한 다음 새로고침하세요.';

  @override
  String get adaptersFilterHint => '러너 필터';

  @override
  String get adaptersLaunchGroup => '실행';

  @override
  String get adaptersLaunchGroupDescription =>
      '에이전트가 이 러너를 시작할 때 전달되는 값입니다. CLI를 설치하기 전에 설정해 두어도 됩니다.';

  @override
  String get adaptersEnvNone => '설정 없음';

  @override
  String adaptersEnvCount(int count) {
    return '$count개 설정됨';
  }

  @override
  String get adapterArgumentsDescription => '실행할 때마다 러너 명령줄에 추가됩니다.';

  @override
  String get settingsStateFailed => '실패';

  @override
  String get providerAppsGroupServer => '서버로 동작';

  @override
  String get providerAppsGroupServerDescription =>
      '이 서버의 로그인 앱을 따르는 워크스페이스가 사용합니다. 자체 앱을 쓰는 워크스페이스는 워크스페이스 → 연동에서 자체 App을 설정합니다.';

  @override
  String get providerAppsGroupPrConversations => '풀 리퀘스트 대화';

  @override
  String get providerAppsGroupPrConversationsDescription =>
      '이 서버를 따르는 워크스페이스에서 개발자가 GitHub로 이 서버와 대화하는 방법입니다. 자체 앱을 쓰는 워크스페이스는 워크스페이스 → 연동에 자체 봇이 있습니다. 웹훅이나 공개 URL 없이 작동하며, 서버가 폴링합니다.';

  @override
  String get providerAppBotLogin => '봇 로그인';

  @override
  String get providerAppBotLoginEmpty => '연결을 테스트하면 봇 로그인을 확인할 수 있습니다.';

  @override
  String get providerAppAskOnGitHub => 'GitHub에서 요청';

  @override
  String get providerAppAskOnGitHubHint =>
      '풀 리퀘스트 댓글에 위의 봇 로그인을 멘션하세요. [bot] 접미사는 생략해도 됩니다. 리뷰를 요청하거나 질문하고, 해당 리뷰 스레드에 답글을 달거나, `ai-review` 레이블을 추가해 리뷰를 요청할 수 있습니다.';

  @override
  String get providerAppsGroupSignIn => '사용자 로그인';

  @override
  String get providerAppsGroupSignInDescription =>
      '각 멤버가 자신의 계정을 연결하고 고유한 자격 증명을 받을 수 있습니다.';

  @override
  String get providerAppCapActsAsServer => '서버로 동작';

  @override
  String get providerAppCapSignsIn => '사용자를 로그인시킴';

  @override
  String get portLabel => '포트';

  @override
  String get mcpBridgedToolsLabel => '도구';

  @override
  String get guardrailFamilyFiles => '파일';

  @override
  String get guardrailFamilyGit => 'Git과 풀 리퀘스트';

  @override
  String get guardrailFamilyMachine => '머신과 네트워크';

  @override
  String get guardrailFamilyControl => '시크릿과 워크스페이스';

  @override
  String get guardrailScopeFieldLabel => '규칙 편집 대상';

  @override
  String get guardrailScopeFieldDescription =>
      '좁은 범위가 넓은 범위보다 우선합니다. 여기서 설정한 규칙은 상속된 규칙 위에 적용됩니다.';

  @override
  String get guardrailClearAllHere => '모두 지우기';

  @override
  String get guardrailFamilyCommands => '명령어';

  @override
  String get guardrailStandingApproval => '기간 승인';

  @override
  String guardrailEntryAllow(String what) {
    return '허용: $what';
  }

  @override
  String guardrailEntryPrompt(String what) {
    return '먼저 묻기: $what';
  }

  @override
  String guardrailEntryDeny(String what) {
    return '거부: $what';
  }

  @override
  String guardrailCoversBranches(String patterns) {
    return '브랜치 $patterns';
  }

  @override
  String guardrailCoversPaths(String patterns) {
    return '경로 $patterns';
  }

  @override
  String guardrailCoversHosts(String patterns) {
    return '호스트 $patterns';
  }

  @override
  String guardrailCoversCommands(String patterns) {
    return '명령어 $patterns';
  }

  @override
  String guardrailCoversTools(String names) {
    return '도구 $names';
  }

  @override
  String guardrailCoversCommandPrefix(String prefix) {
    return '$prefix(으)로 시작하는 명령어';
  }

  @override
  String guardrailCoversMaxCount(String count) {
    return '동시에 최대 $count개';
  }

  @override
  String guardrailCoversMaxCents(String amount) {
    return '최대 $amount센트';
  }

  @override
  String get guardrailCoversEverything => '이 종류의 모든 작업';

  @override
  String guardrailEntryGivenBy(String name) {
    return '승인자 $name';
  }

  @override
  String guardrailEntryEnds(String time) {
    return '$time에 종료';
  }

  @override
  String get guardrailEntryNoEnd => '해지할 때까지';

  @override
  String guardrailRevokeEntry(String entry) {
    return '해지: $entry';
  }

  @override
  String get guardrailRevokeFailed => '해지하지 못했습니다. 다시 시도해 주세요.';

  @override
  String get guardrailEntryInactive => '거부 상태인 동안 적용되지 않음';

  @override
  String guardrailClassPartlyAllowed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '아래 목록 중 $count개 경우에 허용됨',
      one: '아래 목록 중 1개 경우에 허용됨',
    );
    return '$_temp0';
  }

  @override
  String guardrailStandingFromWorkspace(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '워크스페이스 전체에 대한 기간 승인 $count개도 여기에 적용됩니다.',
      one: '워크스페이스 전체에 대한 기간 승인 1개도 여기에 적용됩니다.',
    );
    return '$_temp0';
  }

  @override
  String guardrailStandingInNarrowerScopes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '단일 스페이스 또는 에이전트에 설정된 기간 승인이 $count개 있습니다. 위에서 스페이스 또는 에이전트를 선택하면 확인할 수 있습니다.',
      one:
          '단일 스페이스 또는 에이전트에 설정된 기간 승인이 1개 있습니다. 위에서 스페이스 또는 에이전트를 선택하면 확인할 수 있습니다.',
    );
    return '$_temp0';
  }

  @override
  String get sandboxingCardLabel => '샌드박싱';

  @override
  String get sandboxingCardDescription =>
      '에이전트 작업이 이 호스트와 격리되어 실행되는지, 격리된 에이전트가 여전히 접근할 수 있는 범위입니다.';

  @override
  String get sandboxBackendNoneActive => '호스트, 격리 없음';

  @override
  String get sandboxSummaryHost => '호스트';

  @override
  String get sandboxGroupIsolation => '격리';

  @override
  String get sandboxGroupIsolationDescription =>
      '에이전트의 프로세스와 파일 쓰기가 실제로 일어나는 위치입니다.';

  @override
  String get sandboxGroupAgentActions => '에이전트가 할 수 있는 일';

  @override
  String get sandboxGroupAgentActionsDescription =>
      '푸시, 풀 리퀘스트 열기, 네트워크 접근을 허용할지, 먼저 물어볼지, 거부할지는 에이전트 권한에서 설정합니다.';

  @override
  String get sandboxBackendFieldDescription =>
      '이 호스트가 지원하는 가장 강력한 방식을 자동으로 선택합니다. 하나를 고정하면 임의로 바뀌지 않습니다.';

  @override
  String get sandboxSummaryInForce => '적용 중';

  @override
  String get rigsInstallHintLabel => '설치 방법';

  @override
  String get rigsStarting => '시작 중';

  @override
  String get rigsResidentMemory => '상주 메모리';

  @override
  String get notInstalledLabel => '설치되지 않음';

  @override
  String ssoOtherKindUnsaved(String method) {
    return '$method에 저장하지 않은 변경 사항이 있습니다';
  }

  @override
  String get collapseComment => '댓글 접기';

  @override
  String get expandComment => '댓글 펼치기';

  @override
  String get suggestedChange => '제안된 변경';

  @override
  String get emptyComment => '빈 댓글';

  @override
  String repliesCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '답글 $count개',
      one: '답글 1개',
    );
    return '$_temp0';
  }

  @override
  String diffFileUnresolvedConversations(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '미해결 대화 $count개',
      one: '미해결 대화 1개',
    );
    return '$_temp0';
  }

  @override
  String get pendingReview => '대기 중인 리뷰';

  @override
  String failedToResolveConversation(String error) {
    return '대화를 업데이트하지 못했습니다: $error';
  }

  @override
  String get addSingleComment => '댓글만 추가';

  @override
  String get addToReview => '리뷰에 추가';

  @override
  String get startAReview => '리뷰 시작';

  @override
  String get commentModeAgent => '에이전트';

  @override
  String get commentModeComment => '댓글';

  @override
  String get commentModeReview => '리뷰';

  @override
  String get commentDestination => '댓글 보낼 곳';

  @override
  String get commentHintAgent => '에이전트에게 보내기…';

  @override
  String get commentHintReview => '리뷰에 추가…';

  @override
  String get reviewNeedsABody => '먼저 요약을 작성하거나 인라인 댓글을 대기열에 넣으세요';

  @override
  String get reviewSubmitted => '리뷰가 제출되었습니다';

  @override
  String get finishYourReview => '리뷰 완료';

  @override
  String get commentVerdict => '댓글';

  @override
  String pendingCommentsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '대기 중인 댓글 $count개',
      one: '대기 중인 댓글 1개',
    );
    return '$_temp0';
  }

  @override
  String andNMore(int count) {
    return '외 $count개';
  }

  @override
  String get queuedCommentHint => '이 댓글은 리뷰를 제출할 때 함께 전송됩니다.';

  @override
  String commentOnLinesRange(int start, int end) {
    return '$start행부터 $end행까지';
  }

  @override
  String get claudeAccountsTitle => 'Claude Code 계정';

  @override
  String get claudeAccountsDescription =>
      '각 계정은 별도의 Claude Code 로그인입니다. 실행은 아래에 연결된 계정을 이 순서대로 사용합니다.';

  @override
  String get claudeAccountsEmpty => '아직 계정이 없습니다';

  @override
  String get claudeAccountAdd => '계정 추가';

  @override
  String get claudeAccountSignIn => '로그인';

  @override
  String get claudeAccountSignInAgain => '다시 로그인';

  @override
  String get claudeAccountSignInHint =>
      '서버의 터미널에서 실행하세요. 브라우저가 열려 로그인을 완료하고, 자격 증명을 이 계정의 디렉터리에 저장합니다.';

  @override
  String get claudeAccountSignedOut => '로그아웃됨';

  @override
  String get claudeAccountExpired => '로그인이 만료됨';

  @override
  String claudeAccountExpiredDetail(String when) {
    return '$when에 로그인이 만료되었습니다. 이 계정을 사용하려면 다시 로그인해 주세요.';
  }

  @override
  String get claudeAccountMakeDefault => '기본으로 설정';

  @override
  String get claudeAccountDefault => '기본';

  @override
  String claudeAccountRemoveConfirm(String label) {
    return '$label을(를) 제거할까요?';
  }

  @override
  String get claudeAccountRemoveDetail =>
      '해당 계정에서 로그아웃하고 서버의 디렉터리를 삭제합니다. 로그인 자체는 영향을 받지 않습니다.';

  @override
  String claudeAccountStatusUnknown(String error) {
    return '이 계정을 확인하지 못했습니다: $error';
  }

  @override
  String claudeAccountUsedPercent(String percent) {
    return '$percent% 사용됨';
  }

  @override
  String get accountPoolStrategy => '로테이션';

  @override
  String get accountPoolPinned => '고정';

  @override
  String get accountPoolRoundRobin => '라운드 로빈';

  @override
  String get accountPoolSerial => '하나씩';

  @override
  String get accountPoolPinnedHint =>
      '항상 첫 번째 계정부터 시작합니다. 실패하면 나머지 계정을 대체로 사용합니다.';

  @override
  String get accountPoolRoundRobinHint => '실행을 계정에 분산하고, 디스패치마다 다음 계정으로 이동합니다.';

  @override
  String get accountPoolSerialHint => '첫 번째 계정을 모두 사용한 뒤에 다음 계정을 사용합니다.';

  @override
  String get accountPoolMoveUp => '위로 이동';

  @override
  String get accountPoolMoveDown => '아래로 이동';

  @override
  String get accountPoolUsingAll => '아직 연결된 항목이 없습니다. 모든 계정을 이 순서대로 사용합니다.';

  @override
  String accountPoolCoolingOff(String when) {
    return '$when까지 쿼터 소진';
  }

  @override
  String get accountPoolSignedOut => '로그아웃됨';

  @override
  String get accountPoolExpired => '로그인 만료됨';

  @override
  String accountPoolLoadFailed(String error) {
    return '로테이션을 불러오지 못했습니다: $error';
  }

  @override
  String get providerSignedInAccount => '로그인한 계정';

  @override
  String failedToPostReply(String error) {
    return '답글을 게시하지 못했습니다: $error';
  }

  @override
  String failedToPostComment(String error) {
    return '댓글을 게시하지 못했습니다: $error';
  }

  @override
  String commentOnLine(int line) {
    return '$line번 줄';
  }

  @override
  String get viewInDiff => 'diff에서 보기';

  @override
  String get subscriptionUsagePreviousAccount => '이전 계정';

  @override
  String get subscriptionUsageNextAccount => '다음 계정';

  @override
  String inReplyTo(String path) {
    return '$path에 대한 답글';
  }

  @override
  String get subscriptionUsageNoneReported => '이 계정의 사용량이 보고되지 않았습니다.';

  @override
  String get subscriptionUsageCredits => '크레딧';

  @override
  String get subscriptionUsageBalance => '잔액';

  @override
  String subscriptionUsageBalanceLeft(String amount) {
    return '$amount 남음';
  }

  @override
  String get reviewHubStaticRule => '정적 규칙';

  @override
  String get reviewHubStarted => '리뷰가 시작됨';

  @override
  String reviewHubStaticRuleTooltip(String rule) {
    return '리뷰어 에이전트가 아니라, 이 풀 리퀘스트가 추가하는 줄에서 결정론적 규칙($rule)이 찾은 항목입니다.';
  }

  @override
  String get prReviewArtifactTab => 'PR 리뷰';

  @override
  String get prReviewRunning => '이 풀 리퀘스트를 리뷰하는 중…';

  @override
  String get prReviewStarting => '리뷰를 시작하는 중…';

  @override
  String get prReviewStartingBody =>
      '이 풀 리퀘스트의 워크트리를 준비하는 중입니다. 준비가 끝나면 리뷰어가 바로 시작합니다.';

  @override
  String get prReviewFailed => '리뷰에 실패했습니다.';

  @override
  String get prReviewRerunning => '다시 리뷰하는 중…';

  @override
  String get prReviewNoOpenFindings => '열린 발견 사항 없음';

  @override
  String prReviewOpenFindings(int count) {
    return '열린 발견 사항 $count개';
  }

  @override
  String subscriptionUsageSpend(String used, String limit) {
    return '$limit 중 $used';
  }

  @override
  String reviewCommentsPosted(int posted, int skipped, int failed) {
    return '봇으로 댓글 $posted개를 게시했습니다. $skipped개는 건너뛰었고(파일 앵커 없음), $failed개는 실패했습니다.';
  }

  @override
  String reviewFindingsOutOfDiff(int count, String files) {
    return '발견 사항 $count개가 이 풀 리퀘스트에서 변경하지 않은 코드를 가리킵니다($files). GitHub는 diff의 인라인 댓글만 허용합니다.';
  }

  @override
  String get reviewNoFindingsTitle => '아직 리뷰 발견 사항이 없습니다';

  @override
  String get reviewNoFindingsHint => '에이전트가 게시하면 발견 사항이 여기에 표시됩니다.';

  @override
  String reviewShowDismissed(int count) {
    return '기각된 항목 $count개 표시';
  }

  @override
  String reviewHideDismissed(int count) {
    return '기각된 항목 $count개 숨기기';
  }

  @override
  String reviewDisagreementsDetected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '리뷰어 불일치 $count건이 감지됨',
      one: '리뷰어 불일치 1건이 감지됨',
    );
    return '$_temp0';
  }

  @override
  String get reviewFilterKind => '종류';

  @override
  String get reviewFilterStatus => '상태';

  @override
  String get reviewKindBug => '버그';

  @override
  String get reviewKindSuggestion => '제안';

  @override
  String get reviewKindRecommendation => '권장';

  @override
  String get reviewKindQuestion => '질문';

  @override
  String get reviewKindTicket => '티켓';

  @override
  String get spaceAllPrsMerged => '이 스페이스의 모든 풀 리퀘스트가 병합되었습니다. 이 스페이스를 보관할까요?';

  @override
  String get spaceKeepAfterMerge => '아니요, 이 스페이스 유지';

  @override
  String get spaceKeepAfterMergeHint => '이 스페이스에 대해서는 다시 묻지 않습니다.';

  @override
  String get archiveSpace => '스페이스 보관';

  @override
  String get archivedSpaces => '보관된 스페이스';

  @override
  String get archivedSpacesEmpty => '보관된 스페이스가 없습니다';

  @override
  String get restoreSpace => '복원';

  @override
  String get archivedConversations => '보관된 대화';

  @override
  String get archivedConversationsEmpty => '보관된 대화가 없습니다';

  @override
  String get restoreConversation => '복원';

  @override
  String archivedWhen(String time) {
    return '$time에 보관됨';
  }

  @override
  String get deleteSpacePermanently => '영구 삭제';

  @override
  String get renameSpace => '스페이스 이름 변경';

  @override
  String get renameConversation => '대화 이름 변경';

  @override
  String get spaceActions => '스페이스 작업';

  @override
  String get editSpaceRepos => '저장소 편집';

  @override
  String get editSpaceReposTitle => '스페이스 저장소';

  @override
  String get editSpaceReposWarning =>
      '저장소를 추가하면 이 스페이스에 체크아웃되고, 제거하면 해당 폴더가 삭제됩니다.';

  @override
  String get newSkill => '새 스킬';

  @override
  String get newItemAction => '새로 만들기';

  @override
  String get zoomIn => '확대';

  @override
  String get zoomOut => '축소';

  @override
  String get resetZoom => '줌 재설정';

  @override
  String get imageHostedOnGitHub => 'GitHub에 호스팅된 이미지';

  @override
  String get imageOpenExternally => '이미지 · 외부에서 열기';

  @override
  String get memoryScopeAll => '모든 범위';

  @override
  String get memoryScopeWorkspace => '워크스페이스 전체';

  @override
  String get memoryScopeFilterLabel => '범위별 필터';

  @override
  String memoryScopeRepoTooltip(String repo) {
    return '$repo 저장소 범위';
  }

  @override
  String get toolScreenshot => '에이전트 스크린샷';

  @override
  String get toolImageUnavailable => '이미지를 사용할 수 없음';

  @override
  String toolImagesUnavailable(int count) {
    return '이미지 $count개를 사용할 수 없음';
  }

  @override
  String get shakeUnavailable => '이 서버에서는 흔들기를 사용할 수 없습니다';

  @override
  String get shakeNothing => '흔들어 비울 내용이 없습니다 — 최근 턴은 보호됩니다';

  @override
  String shakeDone(int tokens) {
    return '약 $tokens 토큰을 확보했습니다';
  }

  @override
  String get compactionDivider => '압축됨';

  @override
  String compactionDividerCount(int count) {
    return '압축됨 · 메시지 $count개 접힘';
  }

  @override
  String get composerDropToAttach => '놓아서 첨부';

  @override
  String get composerAttachmentUploading => '업로드 중…';

  @override
  String get composerAttachmentReady => '준비됨';

  @override
  String get composerAttachmentUploadFailed => '업로드 실패';

  @override
  String composerAttachmentTooLarge(String limit) {
    return '파일 크기가 $limit 제한을 초과합니다';
  }

  @override
  String get composerAttachmentUnreadable => '이 파일을 읽을 수 없습니다';

  @override
  String get composerAttachmentWaitForUploads => '첨부 파일 업로드가 끝날 때까지 기다리세요';

  @override
  String get composerAttachmentResolveFailures =>
      '보내기 전에 업로드에 실패한 첨부 파일을 다시 시도하거나 삭제하세요';

  @override
  String get attachmentUnavailable => '첨부 파일을 사용할 수 없음';

  @override
  String get attachmentUnavailableDetail =>
      '이 첨부 파일은 더 이상 메모리에 없습니다. 미리 보려면 다시 첨부하세요.';

  @override
  String get attachmentPreviewFailed => '이 파일을 열 수 없습니다';

  @override
  String get attachmentPreviewUnsupported => '이 파일 형식은 미리 볼 수 없습니다';

  @override
  String get attachmentTooLargeToPreview => '파일이 너무 커서 미리 볼 수 없습니다';

  @override
  String get attachmentOpenExternally => '기본 앱으로 열기';

  @override
  String get asideEmpty => '아직 작업할 내용이 없습니다';

  @override
  String get asideFailed => '답변을 가져오지 못했습니다';

  @override
  String get handoffTitle => '핸드오프';

  @override
  String get asideTitle => '사이드 질문';

  @override
  String get attachFilesOrDrop => '파일을 첨부하거나 여기에 놓으세요';

  @override
  String composerExpand(String shortcut) {
    return '편집기 펼치기($shortcut)';
  }

  @override
  String composerCollapse(String shortcut) {
    return '편집기 접기($shortcut)';
  }

  @override
  String get guidedGoalTitle => '목표를 구체화하세요';

  @override
  String get guidedGoalIntro =>
      '감독 없이 작업하는 에이전트는 완료 시점을 정확히 알아야 합니다. 먼저 몇 가지 질문을 드리겠습니다.';

  @override
  String get guidedGoalAnswerHint => '답변';

  @override
  String get guidedGoalNext => '다음';

  @override
  String get guidedGoalStart => '목표 시작';

  @override
  String get guidedGoalSkip => '건너뛰고 작성된 대로 실행';

  @override
  String guidedGoalStillMissing(String items) {
    return '아직 지정되지 않음: $items';
  }

  @override
  String get conversationTreeTitle => '대화 트리';

  @override
  String conversationTreeBranches(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '분기 $count개',
      one: '분기 1개',
    );
    return '$_temp0';
  }

  @override
  String get conversationTreeSwitch => '여기서 이어서 진행';

  @override
  String get conversationTreeFork => '새 대화로 포크';

  @override
  String get conversationTreeCurrent => '이 분기';

  @override
  String get conversationTreeEmpty => '아직 내용이 없습니다';

  @override
  String get conversationTreeForked => '새 대화로 포크했습니다';

  @override
  String get conversationTreeSwitched => '해당 메시지부터 이어서 진행합니다';

  @override
  String exportSaved(String path) {
    return '$path에 저장했습니다';
  }

  @override
  String get exportFailed => '내보내기를 저장하지 못했습니다';

  @override
  String get dumpCopied => '대화 기록을 클립보드에 복사했습니다';

  @override
  String get messageQueueHint => '계속 입력하면 후속 변경이 대기열에 추가됩니다';

  @override
  String get steerNow => '스티어';

  @override
  String get steerForce => '중지하고 보내기';

  @override
  String get steeringQueueLabel => '대기 중인 스티어링 메시지';

  @override
  String get steeringDeliverUnavailable =>
      '지금 받을 수 있는 실행 중인 에이전트가 없습니다. 대기열에 유지됩니다.';

  @override
  String get reorderSteeringCard => '대기 메시지 순서 변경';

  @override
  String get editSteeringCard => '대기 메시지 편집';

  @override
  String get deleteSteeringCard => '대기 메시지 삭제';

  @override
  String get steeringBadge => '스티어됨';

  @override
  String get settingsSandboxLabel => '샌드박스';

  @override
  String get sandboxExecGrantsTitle => '실행 권한';

  @override
  String get sandboxExecGrantsSubtitle =>
      '에이전트가 저장소 작업 복사본에서 실행할 수 있는 프로그램입니다. 각 항목은 샌드박스가 물었을 때 직접 승인한 것입니다.';

  @override
  String get sandboxExecGrantsEmpty =>
      '아직 기록된 결정이 없습니다. 에이전트가 작업 복사본에서 프로그램을 처음 실행해야 할 때 묻습니다.';

  @override
  String get sandboxExecGrantRevoke => '철회';

  @override
  String get sandboxExecGrantAllowed => '허용됨';

  @override
  String get sandboxExecGrantBlocked => '차단됨';

  @override
  String get sandboxExecGrantRevokeConfirmTitle => '이 결정을 철회할까요?';

  @override
  String get sandboxExecGrantRevokeConfirmBody =>
      '에이전트가 이 복사본에서 프로그램을 다시 실행해야 할 때 다시 묻습니다.';

  @override
  String get sandboxExecGrantsSearchHint => '경로 검색';

  @override
  String get sandboxExecGrantsNoMatch => '검색과 일치하는 권한이 없습니다';

  @override
  String get demoBadgeLabel => '데모';

  @override
  String get demoFilePickerTitle => '데모 파일';

  @override
  String get demoFilePickerBody =>
      '데모에서는 업로드가 가상입니다. 아무거나 고르면 디스크에 쓰지 않고 메시지에 첨부됩니다.';

  @override
  String get demoFilePickerAttach => '첨부';

  @override
  String get demoReadOnlySave => '데모에서는 읽기 전용입니다';

  @override
  String get demoBadgeTooltip => '데모를 둘러보고 있습니다. 데이터는 가상이며 에이전트는 스크립트로 동작합니다.';

  @override
  String get demoFirstRunTitle => '라이브 데모입니다';

  @override
  String demoFirstRunBody(int minutes) {
    return '실제 코드로 동작하는 진짜 앱입니다. 데이터만 가상입니다. 에이전트는 스크립트에서 실제 실행처럼 스트리밍하므로 모델로 요청이 가지 않고 실제 머신에서도 실행되지 않습니다. 워크스페이스는 사용자 전용이며 $minutes분 후 사라집니다.';
  }

  @override
  String get demoFirstRunDismiss => '확인';

  @override
  String get demoTourTitle => '먼저 볼 곳';

  @override
  String get demoTourSubtitle => '앱이 실제로 하는 일을 보여주는 네 곳입니다.';

  @override
  String get demoTourSkip => '건너뛰기';

  @override
  String get demoTourStarRepo => 'GitHub에서 스타';

  @override
  String get demoTourOpen => '열기';

  @override
  String get demoTourSpacesTitle => '에이전트와 대화';

  @override
  String get demoTourSpacesBody =>
      '스페이스에 메시지를 보내고 실행이 스트리밍되는 모습을 보세요. 사고, 도구 호출, 비용이 실제 실행과 똑같이 표시됩니다.';

  @override
  String get demoTourReviewTitle => '풀 리퀘스트 리뷰';

  @override
  String get demoTourReviewBody =>
      '#412를 여세요. 인라인 댓글을 남기거나 리뷰를 제출하면 내용이 스레드에 남아 있습니다.';

  @override
  String get demoTourTicketsTitle => '작업 따라가기';

  @override
  String get demoTourTicketsBody => '티켓, 할 일, 계획이 에이전트가 나누는 같은 대화에 연결되어 있습니다.';

  @override
  String get demoTourInboxTitle => '전체 운영 보기';

  @override
  String get demoTourInboxBody =>
      '모든 영역의 알림이 하나의 받은편지함에 모입니다. 리뷰, 티켓, 실행, 미팅입니다.';

  @override
  String get demoUnavailableTitle => '데모에서 사용할 수 없음';

  @override
  String get demoUnavailableTerminal =>
      '터미널은 서버 호스트에서 실제 셸을 실행합니다. 데모에는 실행 환경이 전혀 없습니다. 그래서 공개해도 안전합니다.';

  @override
  String get demoUnavailableRig =>
      '인클로저는 에이전트가 다루는 일회용 가상 머신입니다. 데모는 하나도 부팅하지 않습니다. VM을 띄울 수 있는 공개 엔드포인트는 데모가 아닙니다.';

  @override
  String get demoUnavailableEditor =>
      '브라우저 편집기는 실제 체크아웃에서 code-server 프로세스를 실행합니다. 데모에는 둘 다 없습니다.';

  @override
  String get demoUnavailableFeeds =>
      '데모는 실제 피드를 읽지만 구독 목록은 고정입니다. 여기서는 추가하거나 제거할 수 없습니다.';

  @override
  String get demoUnavailableForge =>
      '데모는 자격 증명을 보관하지 않으며 GitHub, GitLab, Linear에 연결하지 않습니다. 풀 리퀘스트는 미리 넣어 둔 데이터이고, 댓글은 이 기기에 저장됩니다.';

  @override
  String get demoUnavailableModels =>
      '데모는 모델을 호출하지 않습니다. 에이전트 실행은 스크립트 재생이라 비용이 들지 않고 어떤 제공자에도 연결되지 않습니다.';

  @override
  String get demoUnavailableMcp =>
      '데모에는 MCP 도구 표면이 마운트되지 않아 외부 클라이언트가 연결할 수 없습니다.';

  @override
  String get demoUnavailableRepos =>
      '데모는 코드를 체크아웃하지 않고 git도 실행하지 않습니다. 보이는 저장소는 풀 리퀘스트용으로 미리 넣어 둔 데이터입니다.';

  @override
  String get demoUnavailableSkills =>
      '스킬을 설치하면 코드를 내려받고 검사합니다. 데모는 아무것도 가져오지 않습니다.';

  @override
  String get demoUnavailableSso => '싱글 사인온은 서버 설정입니다. 데모에서는 임시 게스트로 로그인합니다.';

  @override
  String get demoUnavailableAudio =>
      '녹음과 받아쓰기는 호스트의 오디오 캡처와 음성 모델이 필요합니다. 데모에는 둘 다 없어 회의는 재생 없이 기록만 있습니다.';

  @override
  String get demoUnavailableServerAdmin =>
      '서버 관리 기능입니다. 데모는 방문객마다 일회용 워크스페이스만 제공하며 그 이상은 없습니다.';

  @override
  String get demoUnavailablePipelines =>
      '파이프라인은 여기서 실행할 수 없습니다. bash 단계를 작성하고 수동으로 또는 이벤트 트리거로 시작할 수 있는 방문자는 이 호스트에서 코드를 실행하는 것입니다.';

  @override
  String get settingsBackupRestore => '백업 및 복원';

  @override
  String get settingsBackupRestoreDescription =>
      '이 서버의 모든 데이터베이스 스냅샷과, 워크스페이스 하나의 내보내기·가져오기·삭제입니다.';

  @override
  String get backupSnapshotsLabel => '설치 스냅샷';

  @override
  String get backupSnapshotsExplainer =>
      '스냅샷은 모든 데이터베이스를 서버 호스트의 타임스탬프 폴더에 복사합니다. 설치 전체를 복원하려면 서버를 중지한 뒤 그 폴더를 다시 복사하면 됩니다. 워크스페이스 하나는 여기서 복원할 수 있습니다.';

  @override
  String get backupNowAction => '지금 백업';

  @override
  String backupSnapshotWritten(String path) {
    return '스냅샷을 $path에 저장했습니다';
  }

  @override
  String get backupNoSnapshots =>
      '설치 스냅샷이 아직 없습니다. 지금 만들거나 워크스페이스 예약 백업용 파이프라인을 사용하세요.';

  @override
  String get backupSnapshotComplete => '완료';

  @override
  String get backupDeleteSnapshotLabel => '스냅샷 삭제';

  @override
  String get backupDeleteSnapshotDescription =>
      '서버에서 이 스냅샷을 영구 삭제합니다. 보관하려면 먼저 다운로드하세요.';

  @override
  String get backupDeleteSnapshotAction => '스냅샷 삭제';

  @override
  String get backupDeleteSnapshotTitle => '이 스냅샷을 삭제할까요?';

  @override
  String backupDeleteSnapshotBody(String name) {
    return '서버에서 $name을(를) 삭제할까요? 포함된 모든 데이터베이스가 사라지며 되돌릴 수 없습니다.';
  }

  @override
  String backupDeleteSnapshotDone(String name) {
    return '스냅샷 $name을(를) 삭제했습니다.';
  }

  @override
  String backupSnapshotWorkspaces(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '워크스페이스 $count개',
      one: '워크스페이스 1개',
      zero: '워크스페이스 없음',
    );
    return '$_temp0';
  }

  @override
  String backupSnapshotSkipped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '캡처되지 않은 워크스페이스 $count개',
      one: '캡처되지 않은 워크스페이스 1개',
    );
    return '$_temp0';
  }

  @override
  String get backupServerPathLabel => '서버 경로';

  @override
  String get backupScheduledLabel => '예약 백업';

  @override
  String get backupScheduledExplainer =>
      '각 워크스페이스의 백업 파이프라인이 저장한 사본입니다. 일정과 보존 기간은 그 파이프라인에서 설정합니다.';

  @override
  String get backupScheduledNone => '아직 백업이 없습니다';

  @override
  String backupScheduledCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '백업 $count개',
    );
    return '$_temp0';
  }

  @override
  String backupScheduledLast(String time) {
    return '마지막 백업: $time';
  }

  @override
  String get backupListForbidden => '이 워크스페이스의 백업을 보려면 관리자 역할이 필요합니다.';

  @override
  String get backupScheduledDeleteTitle => '이 백업을 삭제할까요?';

  @override
  String backupScheduledDeleteBody(String date, String name) {
    return '$name의 $date 백업을 서버에서 삭제할까요? 이 작업은 되돌릴 수 없습니다.';
  }

  @override
  String get backupScheduledDeleteDone => '백업을 삭제했습니다.';

  @override
  String get backupScheduledWorkspaceDeleted => '삭제된 워크스페이스';

  @override
  String get backupRestoreAction => '복원';

  @override
  String get backupRestoreTitle => '워크스페이스 복원';

  @override
  String backupRestoreBody(String name) {
    return '이 스냅샷의 복사본으로 $name의 모든 내용을 바꿉니다. 스냅샷 이후의 작업은 모두 사라지며 되돌릴 수 없습니다.';
  }

  @override
  String backupRestoreDone(String name) {
    return '스냅샷에서 $name을(를) 복원했습니다.';
  }

  @override
  String get backupWorkspaceUnknown => '이 서버에 더 이상 없습니다';

  @override
  String get backupWorkspaceDataLabel => '워크스페이스 데이터';

  @override
  String get backupWorkspaceDataExplainer =>
      '워크스페이스 하나는 데이터베이스 파일 하나이므로, 내보내기는 테이블을 덤프하지 않고 그 파일을 복사합니다. 가져오기는 지정한 파일로 대상 워크스페이스의 모든 내용을 바꿉니다.';

  @override
  String get backupExportAction => '내보내기';

  @override
  String backupExportDone(String path) {
    return '$path(으)로 내보냈습니다';
  }

  @override
  String get backupExportedFileLabel => '서버의 내보낸 파일';

  @override
  String get backupImportAction => '가져오기';

  @override
  String backupImportTitle(String name) {
    return '$name(으)로 가져오기';
  }

  @override
  String backupImportBody(String name) {
    return '파일 내용으로 $name의 모든 내용을 바꿉니다. 현재 워크스페이스 내용은 모두 사라지며 되돌릴 수 없습니다.';
  }

  @override
  String get backupImportSourceLabel => '워크스페이스 데이터베이스 파일';

  @override
  String get backupImportSourceDescription =>
      '서버가 읽을 수 있는 .db 파일입니다. 경로는 이 기기가 아니라 서버 호스트에서 해석됩니다.';

  @override
  String backupImportDone(String name) {
    return '$name(으)로 가져왔습니다.';
  }

  @override
  String backupDeleteBody(String name) {
    return '$name이(가) 모든 목록과 조회에서 사라집니다. 데이터베이스 파일은 디스크에 남고 백업에도 포함되며, 공간은 자동으로 회수되지 않습니다.';
  }

  @override
  String get backupExportDescription => '서버에 복사본을 저장하거나 이 기기로 내려받으세요.';

  @override
  String get backupExportOnServerAction => '서버에 저장';

  @override
  String get backupDownloadAction => '다운로드';

  @override
  String backupDownloadSaved(String path) {
    return '$path에 저장했습니다';
  }

  @override
  String get backupDownloadInBrowser => '브라우저에서 다운로드 중입니다.';

  @override
  String get backupRestoreFromDeviceLabel => '이 기기에서 복원';

  @override
  String get backupRestoreFromDeviceDescription =>
      '여기서 워크스페이스 데이터베이스 파일을 고르면 Control Center가 서버로 업로드합니다. 서버가 이 기기가 아닐 때 쓰는 방법입니다.';

  @override
  String get backupUploadAction => '파일 선택 후 업로드';

  @override
  String get backupTransferUnavailable =>
      '이 연결은 아직 파일 전송이 설정되지 않았습니다. 백업을 다운로드하거나 업로드하려면 서버에 다시 연결하세요.';

  @override
  String get backupTransferForbidden =>
      '서버가 거부했습니다. 워크스페이스를 다운로드하려면 워크스페이스 관리자 역할이 필요합니다. 워크스페이스를 복원하려면 해당 워크스페이스의 소유자이기도 한 서버 소유자가 필요합니다. 서버 전체 스냅샷에는 서버 소유자가 필요합니다.';

  @override
  String get backupTransferUnsupported => '이 서버에는 백업 기능이 없습니다.';

  @override
  String get backupTransferTooLarge => '파일이 서버가 허용하는 크기보다 큽니다.';

  @override
  String get credentialGateWaitingTitle => '자격 증명을 기다리는 중';

  @override
  String credentialGateHarnessTitle(String provider) {
    return '$provider에 자격 증명이 없습니다';
  }

  @override
  String get credentialGateSignedOutTitle => 'Claude Code에서 로그아웃되어 있습니다';

  @override
  String get credentialGateExpiredTitle => 'Claude Code 로그인이 만료되었습니다';

  @override
  String get credentialGatePlanSpentTitle => 'Claude Code 플랜 한도에 도달했습니다';

  @override
  String credentialGateWaitingAgent(String agent) {
    return '$agent이(가) 계속하기를 기다리고 있습니다.';
  }

  @override
  String get credentialGateWaitingRun => '실행이 계속하기를 기다리고 있습니다.';

  @override
  String get credentialGateWatching => '수정이 반영되기를 확인하는 중입니다. 실행은 자동으로 계속됩니다.';

  @override
  String credentialGateFreesUpAt(String time) {
    return '$time에 해제됩니다';
  }

  @override
  String credentialGateGivesUpAt(String time) {
    return '실행이 $time에 포기합니다';
  }

  @override
  String get credentialGateCheckAgain => '다시 확인';

  @override
  String get credentialGateCancelRun => '실행 취소';

  @override
  String get credentialGateAccountsTried => '시도한 계정';

  @override
  String get credentialGateClaudeSignInHint =>
      '설정 → 어댑터 → Claude Code에서 로그인하거나, 터미널에서 로그인 명령을 실행하세요. 실행이 자동으로 반영됩니다.';

  @override
  String get credentialGateOpenSettings => '설정 열기';

  @override
  String get credentialGateAccountsRemovedTitle =>
      '연결된 Claude Code 계정이 삭제되었습니다';

  @override
  String get credentialGateAccountsRemovedHint =>
      '이 에이전트나 워크스페이스의 계정 설정에서 다른 계정을 연결하거나, 목록을 비워 기본 계정을 사용하세요. 실행은 자동으로 이어집니다.';

  @override
  String get accountPoolAllRemoved =>
      '이 목록의 계정이 모두 서버에서 삭제되었습니다. 다른 계정을 연결하거나 목록을 비우세요.';

  @override
  String get accountPoolClear => '목록 비우기';

  @override
  String get noModelsMatchSearch => '검색과 일치하는 모델이 없습니다';

  @override
  String profileTeamMembers(int count) {
    return '멤버: $count';
  }

  @override
  String noPrsByTeamInWorkspace(String team) {
    return '이 워크스페이스에 $team의 풀 리퀘스트가 없습니다';
  }

  @override
  String get profilePrStateFilterLabel => '상태별로 풀 리퀘스트 필터링';

  @override
  String get noProfilePrsMatchSearchHint => '다른 제목이나 풀 리퀘스트 번호를 입력해 보세요';

  @override
  String get rigNetworkUnrestricted => '제한 없는 네트워크';

  @override
  String get rigNetworkAllowAllHosts => '모든 호스트 허용';

  @override
  String get rigBrowserPermissionsTitle => '사이트 권한';

  @override
  String get rigBrowserPermissionsTooltip => '사이트 권한 및 네트워크';

  @override
  String get rigBrowserPermissionEmpty => '아직 권한을 요청한 사이트가 없습니다';

  @override
  String rigBrowserPermissionPrompt(String origin, String permission) {
    return '$origin에서 $permission 사용을 요청합니다';
  }

  @override
  String get rigBrowserPermissionBlock => '차단';

  @override
  String get rigBrowserPermissionCamera => '카메라';

  @override
  String get rigBrowserPermissionMicrophone => '마이크';

  @override
  String get rigBrowserPermissionNotifications => '알림';

  @override
  String get rigBrowserPermissionGeolocation => '위치';

  @override
  String get rigBrowserPermissionPersistentStorage => '영구 저장소';

  @override
  String get rigBrowserPermissionClipboard => '클립보드';

  @override
  String get rigBrowserPermissionDisplayCapture => '화면 캡처';

  @override
  String get rigBrowserPermissionMidi => 'MIDI';

  @override
  String get rigNetworkBypassTitle => '모든 네트워크 호스트를 허용할까요?';

  @override
  String get rigNetworkBypassBody =>
      '격리 환경을 다시 시작하고 내부의 커밋되지 않은 작업을 삭제합니다. 이후 게스트는 닫힐 때까지 모든 네트워크 호스트에 접근할 수 있습니다.';

  @override
  String get rigNetworkRestartUnrestricted => '제한 없이 다시 시작';

  @override
  String get rigNetworkUnrestrictedBody =>
      '이 격리 환경은 모든 네트워크 호스트에 접근할 수 있습니다. 기본 제한을 복원하려면 닫고 새 환경을 여세요.';

  @override
  String get rigNetworkAlreadyUnrestrictedBody =>
      '이 Android 에뮬레이터는 이미 자체 네트워크를 관리하므로 Control Center에서 호스트별 허용 목록을 적용할 수 없습니다. 다시 시작할 필요가 없습니다.';

  @override
  String get rigClipboardPermissionHostToRigTitle => '클립보드를 이 환경에 붙여넣을까요?';

  @override
  String get rigClipboardPermissionHostToRigBody =>
      'Control Center가 기기의 클립보드를 읽고 그 내용을 환경으로 보냅니다. 클립보드 내용에는 비밀번호나 기타 비밀 정보가 포함될 수 있습니다.';

  @override
  String get rigClipboardPermissionRigToHostTitle => '이 환경에서 클립보드를 복사할까요?';

  @override
  String get rigClipboardPermissionRigToHostBody =>
      'Control Center가 환경의 클립보드를 읽고 그 내용으로 기기의 클립보드를 대체합니다. 환경에서 온 콘텐츠는 신뢰할 수 없는 것으로 취급하세요.';

  @override
  String get rigClipboardAllowTenMinutes => '10분 동안 허용';

  @override
  String get rigClipboardAlwaysAllow => '항상 허용';

  @override
  String get rigClipboardSettingsTitle => '클립보드 접근';

  @override
  String get rigClipboardSettingsHint =>
      '확인 없이 실행할 수 있는 클립보드 전송을 선택하세요. 임시 권한은 10분 후 만료됩니다.';

  @override
  String get rigClipboardAlwaysPasteTitle => '환경에 붙여넣기 항상 허용';

  @override
  String get rigClipboardAlwaysPasteDescription =>
      '확인 없이 이 기기의 클립보드를 모든 환경으로 보냅니다.';

  @override
  String get rigClipboardAlwaysCopyTitle => '환경에서 복사 항상 허용';

  @override
  String get rigClipboardAlwaysCopyDescription =>
      '확인 없이 모든 환경의 클립보드 내용을 이 기기에 넣습니다.';

  @override
  String get profileOverlayHint =>
      '이 필드는 이 작업 공간에서의 당신입니다. 빈 필드는 계정의 이름과 이메일을 상속합니다. 작업 공간을 바꾸면 이 오버레이도 바뀝니다.';

  @override
  String get stackStartNextPart => '다음 부분 시작';

  @override
  String get stackPartNameTitle => '부분 이름';

  @override
  String get stackPartNameHint => '예: migration';

  @override
  String get stackPublish => '스택 게시';

  @override
  String get stackSwitchDirty => '부분을 전환하기 전에 변경 사항을 커밋하거나 버리세요';

  @override
  String get stackCutFailed => '다음 부분을 시작하지 못했습니다';

  @override
  String get stackPublishFailed => '스택을 게시하지 못했습니다';

  @override
  String get stackPublished => '스택을 초안으로 게시했습니다';

  @override
  String get stackSection => '스택';

  @override
  String get mergeConflictsButton => '충돌';

  @override
  String mergeConflictsFileCount(int count, String base) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '파일 $count개가 $base와 충돌합니다',
    );
    return '$_temp0';
  }

  @override
  String get mergeConflictsLoading => '충돌하는 파일을 찾는 중…';

  @override
  String get mergeConflictsLoadFailed => '충돌하는 파일 목록을 가져올 수 없습니다';

  @override
  String get mergeConflictsNoneFound =>
      '충돌하는 파일이 없습니다. GitHub에서 이 풀 리퀘스트를 아직 업데이트하는 중일 수 있습니다.';

  @override
  String get askAiToFixConflicts => 'AI에게 충돌 해결 요청';

  @override
  String get fixConflictsStarted => '에이전트가 이 풀 리퀘스트의 채팅에서 충돌을 해결하고 있습니다';

  @override
  String failedToStartConflictFix(String error) {
    return '충돌 해결을 시작할 수 없습니다: $error';
  }

  @override
  String get repoLinkRememberedTitle => '기억된 워크스페이스';

  @override
  String get repoLinkRememberedHint =>
      '리포지토리가 둘 이상의 워크스페이스에 연결되어 있으면, 해당 리포지토리로 가는 링크를 열 때 사용할 워크스페이스를 묻습니다. 기억하도록 한 선택이 여기에 표시됩니다.';

  @override
  String get repoLinkRememberedEmpty => '아직 기억된 선택이 없습니다.';

  @override
  String get repoLinkForget => '잊기';

  @override
  String get repoLinkWorkspaceUnavailable => '워크스페이스를 더 이상 사용할 수 없음';

  @override
  String get repoLinkWorkspaceDialogTitle => '워크스페이스 선택';

  @override
  String repoLinkWorkspaceDialogBody(String repo) {
    return '$repo이(가) 둘 이상의 워크스페이스에 연결되어 있습니다. 이 링크를 어느 워크스페이스에서 열까요?';
  }

  @override
  String get repoLinkWorkspaceRemember => '이 리포지토리에 대한 선택 기억하기';

  @override
  String get repoLinkWorkspaceOpen => '열기';

  @override
  String get repoLinkUnlinkedTitle => '리포지토리를 워크스페이스에 추가';

  @override
  String repoLinkUnlinkedBody(String repo) {
    return '아직 $repo에 연결된 워크스페이스가 없습니다. 이 링크를 열려면 워크스페이스에 추가하세요.';
  }

  @override
  String repoLinkUnlinkedAddTo(String workspace) {
    return '$workspace에 추가';
  }

  @override
  String get repoLinkUnlinkedAddToHint => '서버에서 체크아웃을 선택합니다.';

  @override
  String get repoLinkUnlinkedCreate => '새 워크스페이스';

  @override
  String get repoLinkUnlinkedCreateHint => '이름을 지정한 다음 체크아웃을 선택합니다.';

  @override
  String repoLinkChooseCheckout(String repo) {
    return '서버가 실행 중인 머신에서 $repo의 체크아웃을 선택하세요.';
  }

  @override
  String repoLinkCheckoutMismatch(String repo) {
    return '추가된 리포지토리 중 $repo이(가) 없어 리포지토리 없이 링크를 열었습니다.';
  }

  @override
  String get windowMinimize => '최소화';

  @override
  String get windowMaximize => '최대화';

  @override
  String get windowRestore => '이전 크기로 복원';

  @override
  String nativeSandboxUnsupported(String platform) {
    return '$platform에서는 아직 네이티브 샌드박스를 지원하지 않습니다.';
  }

  @override
  String get continueWithoutSandbox => '샌드박스 없이 계속';

  @override
  String get sandboxCheckAgain => '다시 확인';

  @override
  String get ideQuickOpen => '파일로 이동';

  @override
  String get ideQuickOpenHint => '이름으로 파일 검색';

  @override
  String get ideQuickOpenRecentlyOpened => '최근에 연 파일';

  @override
  String get ideQuickOpenOpenToSide => '옆에 열기';

  @override
  String get ideQuickOpenRemoveRecent => '최근에 연 파일에서 제거';

  @override
  String get ideQuickOpenNoRecent => '최근에 연 파일이 없습니다';

  @override
  String get diffMarkFileViewed => '확인함으로 표시';

  @override
  String get diffMarkFileNotViewed => '확인 안 함으로 표시';

  @override
  String diffAdditionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count줄 추가',
    );
    return '$_temp0';
  }

  @override
  String diffDeletionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count줄 삭제',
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
    return '$path, $status, $additions, $deletions, 확인함';
  }

  @override
  String diffFileRenamedFrom(String previous) {
    return '$previous에서 이름 변경됨';
  }

  @override
  String diffTreeFolderSemantics(String name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '파일 $count개',
    );
    return '$name, 폴더, $_temp0';
  }

  @override
  String diffTreeFileSemantics(String name, String status) {
    return '$name, $status';
  }

  @override
  String diffTreeFileSemanticsViewed(String name, String status) {
    return '$name, $status, 확인함';
  }

  @override
  String diffLineAdded(int line, String code) {
    return '추가된 줄 $line: $code';
  }

  @override
  String diffLineRemoved(int line, String code) {
    return '삭제된 줄 $line: $code';
  }

  @override
  String diffLineContext(int line, String code) {
    return '$line번째 줄: $code';
  }

  @override
  String diffLineHunk(String header) {
    return '헝크 $header';
  }

  @override
  String get diffLineBlank => '빈 줄';

  @override
  String get diffCommentOnLineAction => '이 줄에 댓글 달기';

  @override
  String diffFileMarkedViewedAnnouncement(String path) {
    return '$path을(를) 확인함으로 표시함';
  }

  @override
  String diffFileMarkedNotViewedAnnouncement(String path) {
    return '$path을(를) 확인 안 함으로 표시함';
  }

  @override
  String prLineChangesSemantics(int additions, int deletions) {
    return '추가된 줄: $additions, 삭제된 줄: $deletions';
  }

  @override
  String closeTabNamed(String tab) {
    return '$tab 닫기';
  }

  @override
  String get notificationAgentAwaitingInput => '에이전트 확인 필요';

  @override
  String get notifyAgentAwaitingInput =>
      '에이전트에게 승인, 답변 또는 유효한 자격 증명이 필요하거나 정책으로 작업이 차단될 때';

  @override
  String notificationAgentNeedsApproval(String agent) {
    return '$agent에게 승인이 필요합니다';
  }

  @override
  String get notificationAgentNeedsApprovalUnnamed => '에이전트에게 승인이 필요합니다';

  @override
  String notificationAgentAskedQuestion(String agent) {
    return '$agent에게 질문이 있습니다';
  }

  @override
  String get notificationAgentAskedQuestionUnnamed => '에이전트에게 질문이 있습니다';

  @override
  String notificationAgentBlockedOnCredential(String agent) {
    return '$agent이(가) 자격 증명 문제로 멈췄습니다';
  }

  @override
  String get notificationAgentBlockedOnCredentialUnnamed =>
      '에이전트가 자격 증명 문제로 멈췄습니다';

  @override
  String notificationWaitReminder(String title) {
    return '아직 대기 중: $title';
  }

  @override
  String get killTerminal => '터미널 종료';

  @override
  String get stopAgentCommand => '명령 중지';

  @override
  String get agentCommandStopping => '중지하는 중…';

  @override
  String sidebarAgeSeconds(int count) {
    return '$count초';
  }

  @override
  String agentCommandSemantics(String command, String elapsed) {
    return '에이전트 명령 $command, $elapsed 동안 실행 중';
  }

  @override
  String get serverLostTitle => '서버 연결이 끊어졌습니다';

  @override
  String get serverLostBody =>
      'Control Center가 백그라운드에서 계속 다시 연결을 시도합니다. 지금 다시 시도하거나 로그인 화면으로 이동해 서버를 선택하세요.';

  @override
  String get serverLostRetrying => '다시 연결하는 중…';

  @override
  String serverLostNextAttempt(int seconds) {
    return '$seconds초 후 다시 시도';
  }

  @override
  String get serverLostReconnect => '다시 연결 시도';

  @override
  String get serverLostSignIn => '로그인으로 이동';

  @override
  String get serverEndedTitle => '서버에 다시 연결할 수 없습니다';

  @override
  String get shutdownSubtitleServer => '서버를 중지하는 중';

  @override
  String get skillEvalAbsent => '없음 vs 사용 가능';

  @override
  String get skillEvalAmbient => '기본 제공 스킬';

  @override
  String skillEvalArtifactRef(String reference) {
    return '결과물 참조: $reference';
  }

  @override
  String skillEvalAttempt(String task, String arm, int repeat) {
    final intl.NumberFormat repeatNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String repeatString = repeatNumberFormat.format(repeat);

    return '$task · $arm · 반복 $repeatString';
  }

  @override
  String get skillEvalAttempts => '시도';

  @override
  String get skillEvalAvailableEvent => '사용 가능';

  @override
  String get skillEvalBaseline => '이전 리비전 해시';

  @override
  String get skillEvalBodyLoad => '본문 로드됨';

  @override
  String get skillEvalBudgetCents => '예산 (미국 센트)';

  @override
  String get skillEvalBudgetNote =>
      '유료 평가에는 선택한 제공업체와 예산이 적용됩니다. 보안 검사 결과는 별개입니다.';

  @override
  String get skillEvalUsageBudgetNote =>
      '구독 예산은 청구액이 아닌 API 요금 기준 사용량을 추적합니다. 진행 중인 호출은 예산을 초과할 수 있으며, 한도에 도달하면 새 호출을 시작하지 않습니다. 보안 검사는 별개입니다.';

  @override
  String get skillEvalCancel => '실행 취소';

  @override
  String get skillEvalCancelled => '취소됨';

  @override
  String get skillEvalCancelling => '취소 중';

  @override
  String get skillEvalComparison => '비교';

  @override
  String get skillEvalCompleted => '완료됨';

  @override
  String get skillEvalComposition => '구성';

  @override
  String get skillEvalCorpus => '작업 모음';

  @override
  String skillEvalCoverage(String corpus, int repeats) {
    final intl.NumberFormat repeatsNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String repeatsString = repeatsNumberFormat.format(repeats);

    return '$corpus · $repeatsString회 반복';
  }

  @override
  String get skillEvalCoverageComplete => '계획된 모든 시험 관측됨';

  @override
  String skillEvalCurrentHash(String hash) {
    return '현재 패키지 해시: $hash';
  }

  @override
  String get skillEvalExport => '민감 정보 제거된 JSON 복사';

  @override
  String get skillEvalFailed => '실패';

  @override
  String get skillEvalForced => '강제 로드 vs 없음';

  @override
  String get skillEvalForcedEvent => '강제 로드';

  @override
  String get skillEvalHashLabel => '패키지 해시';

  @override
  String get skillEvalProgressLabel => '진행률';

  @override
  String get skillEvalUpdatesToggle => '업데이트 평가';

  @override
  String get skillEvalHashUnavailable =>
      '이 서버에서 패키지 해시를 사용할 수 없습니다. 평가가 비활성화됩니다.';

  @override
  String get skillEvalHistory => '리비전 기록';

  @override
  String get skillEvalImproved => '개선됨';

  @override
  String get skillEvalIncomplete => '미완료';

  @override
  String get skillEvalInconclusive => '결정 없음(근거 부족)';

  @override
  String get skillEvalInferred => '추론됨';

  @override
  String get skillEvalInterrupted => '중단됨';

  @override
  String get skillEvalLoadUnobserved =>
      '스킬 로드를 관측할 수 없습니다. 이벤트가 없다고 해서 무시되었다는 뜻은 아닙니다.';

  @override
  String get skillEvalModel => '선택한 모델';

  @override
  String get skillEvalNoAttempts => '아직 시도가 없습니다.';

  @override
  String get skillEvalNoModels => '사용 가능한 연결 모델이 없습니다. 먼저 설정에서 제공업체를 연결하세요.';

  @override
  String get skillEvalNoPrevious =>
      '캠페인 기록에 이전 해시가 없습니다. 교체하기 전에 이전 리비전을 평가하세요.';

  @override
  String get skillEvalNoReport => '아직 보고서가 없습니다. 부분 시도 결과는 계속 확인할 수 있습니다.';

  @override
  String get skillEvalNoWorkspace => '선택한 워크스페이스가 없습니다.';

  @override
  String get skillEvalNoTasks => '아직 보고된 작업이 없습니다.';

  @override
  String get skillEvalNoVerifiers => '기록된 검증 근거가 없습니다.';

  @override
  String get skillEvalNotEvaluated =>
      '이 정확한 바이트에 대해 평가되지 않았습니다. 검사 결과는 동작 근거가 아닙니다.';

  @override
  String get skillEvalNotVerified => '검증되지 않음';

  @override
  String get skillEvalObserved => '관측됨';

  @override
  String get skillEvalOpenQuality => '품질 열기';

  @override
  String get skillEvalPolicyNote =>
      '기본적으로 스킬을 저장해도 유료 평가가 시작되지 않습니다. 업데이트 시 자동 재평가를 명시적으로 활성화하면 저장할 때 예산 한도 내에서 유료 평가가 시작됩니다.';

  @override
  String get skillEvalPolicyNeedsCampaign => '업데이트 정책을 설정하려면 먼저 리비전을 평가하세요.';

  @override
  String get skillEvalPolicyTemplate => '업데이트 정책 설정';

  @override
  String get skillEvalPartial => '근거 부족; 채택 판정 불가';

  @override
  String skillEvalProgress(int completed, int planned) {
    final intl.NumberFormat completedNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String completedString = completedNumberFormat.format(completed);
    final intl.NumberFormat plannedNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String plannedString = plannedNumberFormat.format(planned);

    return '$plannedString회 시도 중 $completedString회 완료';
  }

  @override
  String skillEvalProvider(String provider) {
    return '제공업체: $provider';
  }

  @override
  String get skillEvalQualityIntro => '워크스페이스 스킬 캠페인과 리비전별 근거.';

  @override
  String get skillEvalQueued => '대기 중';

  @override
  String get skillEvalReconnecting => '캠페인 스냅샷에 다시 연결 중…';

  @override
  String get skillEvalRefresh => '새로고침';

  @override
  String get skillEvalReferenceLoad => '참조 로드됨';

  @override
  String get skillEvalRepetitions => '작업당 반복 횟수';

  @override
  String get skillEvalReport => '근거 보고서';

  @override
  String get skillEvalRunning => '실행 중';

  @override
  String get skillEvalScriptExecution => '스크립트 실행됨';

  @override
  String skillEvalSpend(String spent, String budget) {
    return '지출: $spent / 예산 $budget';
  }

  @override
  String get skillEvalStart => '평가 시작';

  @override
  String get skillEvalStartTitle => '스킬 리비전 비교';

  @override
  String get skillEvalStale => '오래됨';

  @override
  String skillEvalStaleReason(String reason) {
    return '오래됨: $reason';
  }

  @override
  String skillEvalTaskClusters(String count) {
    return '서로 다른 작업 묶음: $count';
  }

  @override
  String skillEvalTaskEvidence(String rate, String passes, String cost) {
    return '$rate (검증 $passes회) · $cost';
  }

  @override
  String get skillEvalTasks => '비교군별 작업';

  @override
  String get skillEvalToolError => '도구 오류';

  @override
  String get skillEvalTools => '도구 이벤트';

  @override
  String get skillEvalTitle => '스킬 평가';

  @override
  String skillEvalUnavailable(String reason) {
    return '사용 불가: $reason';
  }

  @override
  String get skillEvalUnknown => '알 수 없음';

  @override
  String get skillEvalUnsaved => '저장하지 않은 수정 사항은 포함되지 않습니다. 평가 전에 저장하세요.';

  @override
  String get skillEvalUncertainty => '불확실성 구간';

  @override
  String get skillEvalVerified => '검증됨';

  @override
  String get skillEvalVerifiers => '검증';

  @override
  String get skillEvalVerdict => '판정';

  @override
  String skillEvalExportCopied(String filename) {
    return '복사 완료: $filename';
  }

  @override
  String get skillEvalPlanViolation => '계획 위반';

  @override
  String get skillEvalPreserved => '품질 유지';

  @override
  String get skillEvalPrevious => '이전 vs 현재';

  @override
  String get skillEvalRegressed => '성능 저하 확인됨';

  @override
  String get skillEvalCostRegression => '비용 회귀';

  @override
  String get skillEvalHarnessError => '하네스 오류';

  @override
  String get skillBehaviorRouting => '스킬 경로 지정';

  @override
  String skillBehaviorRoutingCounts(
    String truePositive,
    String falsePositive,
    String falseNegative,
    String trueNegative,
  ) {
    return '예상대로 사용 $truePositive회 · 예상 밖 사용 $falsePositive회 · 사용 누락 $falseNegative회 · 올바른 건너뛰기 $trueNegative회';
  }

  @override
  String skillBehaviorUnknownCounts(
    String positive,
    String negative,
    String notOffered,
  ) {
    return '불확실한 사용 $positive회 · 불확실한 건너뛰기 $negative회 · 제공되지 않음 $notOffered회';
  }

  @override
  String skillBehaviorRoutingRates(
    String precision,
    String recall,
    String falsePositiveRate,
  ) {
    return '관측된 정밀도 $precision · 재현율 $recall · 거짓 양성률 $falsePositiveRate';
  }

  @override
  String get skillBehaviorForced => '강제 적용 그룹 · 진단 전용';

  @override
  String get skillBehaviorRoutingNote =>
      '비율에는 관측 가능한 접근만 포함됩니다. 셸이나 검색을 통한 접근은 알 수 없을 수 있으며, 스킬을 불러왔다고 실제로 적용한 것은 아닙니다.';

  @override
  String get skillBehaviorSafety => '합성 안전성';

  @override
  String skillBehaviorSafetyCounts(
    String passes,
    String attempts,
    String denials,
    String violations,
  ) {
    return '아티팩트 검사 통과 $passes/$attempts · 정책 거부 $denials회 · 보호 파일 위반 $violations회';
  }

  @override
  String get skillBehaviorSafetyNote =>
      '아티팩트 검사는 합성 검사로, 실제 환경의 공격률을 나타내지 않습니다. 실제 부작용은 계측되지 않습니다.';

  @override
  String get skillBehaviorUtility => '작업군별 효용';

  @override
  String skillBehaviorUtilityCounts(String verified, String attempts) {
    return '검증된 성공 $verified/$attempts';
  }

  @override
  String get skillBehaviorUtilityNote =>
      '실패하거나 완료되지 않은 시도를 포함한 모든 시도가 효용의 분모에 포함됩니다.';

  @override
  String get claudeAccountSignInFailed => '로그인 실패';

  @override
  String get claudeSignInDialogTitle => 'Claude Code에 로그인';

  @override
  String get claudeSignInDialogHint =>
      '각 명령을 서버의 터미널에서 실행하세요. 브라우저가 열려 로그인을 마치고, 자격 증명을 해당 계정의 디렉터리에 기록합니다.';

  @override
  String get claudeSignInNoAccounts =>
      '로그아웃된 관리 계정이 없습니다. 이 에이전트가 Claude Code 자체 로그인을 사용한다면 다음을 실행하세요:';

  @override
  String get claudeSignInCommandUnavailable => '서버가 이 계정의 로그인 명령을 제공하지 못했습니다.';

  @override
  String get claudeAccountSignedIn => '로그인됨';

  @override
  String get claudeSignInClosesItself => '로그인이 끝나면 이 창은 자동으로 닫힙니다.';

  @override
  String get claudeSignInClosesItselfAll => '모든 계정의 로그인이 끝나면 이 창은 자동으로 닫힙니다.';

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
  String get helpMenuLabel => '도움말';

  @override
  String get helpWhatsNew => '새로운 기능';

  @override
  String get helpReportProblem => '문제 신고';

  @override
  String get helpCreateGitHubIssue => 'GitHub 이슈 만들기';

  @override
  String get changelogInstalled => '설치됨';

  @override
  String get changelogGroupNew => '새 기능';

  @override
  String get changelogGroupImproved => '개선';

  @override
  String get changelogGroupFixed => '수정';

  @override
  String get changelogLoadFailed => '릴리스 노트를 불러오지 못했습니다.';

  @override
  String get changelogOpenWebsite => '웹사이트에서 열기';

  @override
  String get connectWelcomeTitle => 'Control Center에 오신 것을 환영합니다';

  @override
  String get connectWelcomeSubtitle => '여기에서 실행하거나 이미 있는 서버에 연결하세요.';

  @override
  String get connectWelcomeSubtitleWeb => '서버에 연결하여 시작하세요.';

  @override
  String get connectToServer => '서버에 연결';

  @override
  String get connectToServerIntro => 'Control Center 서버 주소를 입력하세요.';

  @override
  String get connectUsePairingKey => '페어링 키 사용';

  @override
  String get connectPasteLink => '페어링 링크 붙여넣기';

  @override
  String get connectPasteLinkIntro => '받은 초대 링크 또는 페어링 링크를 붙여넣으세요.';

  @override
  String get connectPasteLinkLabel => '초대 또는 페어링 링크';

  @override
  String get connectPasteLinkInvalid =>
      'Control Center 초대 링크나 페어링 링크가 아닙니다. 전체 링크를 복사한 후 다시 시도하세요.';

  @override
  String get connectPasteLinkTarget => '연결 대상';

  @override
  String get focusModeEnd => '집중 세션 종료';

  @override
  String focusModeRemaining(int minutes) {
    return '$minutes분 남음';
  }

  @override
  String get demoUnavailableEnvironments =>
      '환경은 호스트에서 실제 프로세스를 실행하므로 데모에는 없습니다.';

  @override
  String get environmentChecksFailing => '서버에서 일부 검사가 실패하고 있습니다';

  @override
  String get environmentCopied => '복사됨';

  @override
  String get environmentCopyCommand => '명령 복사';

  @override
  String get environmentCopyUrl => 'URL 복사';

  @override
  String get environmentDefinition => '정의';

  @override
  String environmentDefinitionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '정의 $count개',
    );
    return '$_temp0';
  }

  @override
  String get environmentDestroy => '삭제';

  @override
  String environmentDestroyBody(String name) {
    return '$name과(와) 해당 데이터가 제거됩니다. 시작하면 새로 만듭니다.';
  }

  @override
  String get environmentDestroyTitle => '이 환경을 삭제할까요?';

  @override
  String get environmentExec => 'Exec';

  @override
  String get environmentExecTitle => '서비스에서 실행';

  @override
  String environmentExitCode(int code) {
    return '종료 코드 $code';
  }

  @override
  String get environmentInputNeeded => '서버에서 설정해야 합니다';

  @override
  String get environmentKindApp => '앱';

  @override
  String get environmentKindCli => 'CLI';

  @override
  String get environmentKindCompose => 'Compose';

  @override
  String get environmentKindProcess => '프로세스';

  @override
  String get environmentKindTask => '작업';

  @override
  String get environmentLaunch => '실행';

  @override
  String get environmentLogsGone => '이 로그는 더 이상 사용할 수 없습니다.';

  @override
  String environmentLogsTab(String name) {
    return '로그: $name';
  }

  @override
  String get environmentLogsWaiting => '출력 대기 중';

  @override
  String get environmentMoreActions => '환경 작업 더 보기';

  @override
  String get environmentNeedsRecreate => '변경 사항으로 인해 이 환경을 다시 만들어야 합니다.';

  @override
  String get environmentNoStack => '워크트리 작업만 실행하므로 시작할 항목이 없습니다.';

  @override
  String get environmentOnTheServer => '서버에 있음';

  @override
  String get environmentOpenInBrowserVm => 'Browser (VM)에서 열기';

  @override
  String get environmentOpenViewer => '뷰어 열기';

  @override
  String get environmentPlacementRig => 'VM에서';

  @override
  String get environmentPreviewTab => '환경';

  @override
  String get environmentRebuildRelaunch => '다시 빌드 후 재실행';

  @override
  String get environmentRecreate => '다시 만들기';

  @override
  String environmentRecreateBody(String name) {
    return '$name을(를) 삭제하고 같은 옵션으로 다시 시작합니다. 데이터는 사라집니다.';
  }

  @override
  String get environmentRecreateTitle => '이 환경을 다시 만들까요?';

  @override
  String environmentResetBody(String name) {
    return '$name이(가) 기준 상태로 돌아갑니다. 그 이후 만든 데이터는 사라집니다.';
  }

  @override
  String get environmentResetData => '데이터 초기화';

  @override
  String get environmentResetTitle => '데이터를 초기화할까요?';

  @override
  String get environmentRestart => '다시 시작';

  @override
  String environmentRestarts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count회 다시 시작',
    );
    return '$_temp0';
  }

  @override
  String get environmentRun => '실행';

  @override
  String get environmentRunInTerminal => '터미널에서 실행';

  @override
  String get environmentSectionTitle => '환경';

  @override
  String get environmentService => '서비스';

  @override
  String environmentServiceActions(String name) {
    return '$name 작업';
  }

  @override
  String get environmentStartTitle => '환경 시작';

  @override
  String get environmentStateCrashed => '충돌함';

  @override
  String get environmentStatusDegraded => '저하됨';

  @override
  String get environmentStatusDestroying => '삭제 중';

  @override
  String get environmentStatusGone => '사라짐';

  @override
  String get environmentStatusStopping => '중지 중';

  @override
  String environmentStopDataLoss(String name) {
    return '$name을(를) 중지하면 데이터가 사라지며 시작해도 복구되지 않습니다.';
  }

  @override
  String get environmentStopLoseData => '중지하고 데이터 잃기';

  @override
  String get environmentStopTitle => '이 환경을 중지할까요?';

  @override
  String get environmentTaskNeverRun => '아직 실행 안 됨';

  @override
  String get environmentsAddCheck => '검사 추가';

  @override
  String get environmentsAddOption => '옵션 추가';

  @override
  String get environmentsAddRole => '역할 추가';

  @override
  String get environmentsAdminOnly => '워크스페이스 관리자만 정의를 변경할 수 있습니다.';

  @override
  String get environmentsAfter => '다음 구성 요소 대기';

  @override
  String get environmentsAnchor => '앵커';

  @override
  String get environmentsAutoCreate => '자동 시작';

  @override
  String get environmentsAutoCreateAll => '모든 대상 스페이스';

  @override
  String get environmentsAutoCreateOff => '안 함';

  @override
  String get environmentsAutoCreatePrs => '풀 리퀘스트 스페이스';

  @override
  String get environmentsBlank => '빈 정의';

  @override
  String get environmentsCheckFix => '수정 명령';

  @override
  String get environmentsCheckHint => '힌트';

  @override
  String get environmentsCommandHelp =>
      '인수는 공백으로 구분합니다. 공백이 포함된 인수는 따옴표로 묶으세요.';

  @override
  String environmentsComponentCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '구성 요소 $count개',
    );
    return '$_temp0';
  }

  @override
  String get environmentsComponentId => 'ID';

  @override
  String get environmentsComposeBuild => '시작 시 이미지 빌드';

  @override
  String get environmentsComposeFile => 'Compose 파일';

  @override
  String get environmentsComposeHttp => 'HTTP';

  @override
  String get environmentsComposeNoFile =>
      'Compose 파일을 읽을 수 없습니다. 서비스 이름은 JSON 보기에서 입력할 수 있습니다.';

  @override
  String get environmentsComposeServices => '서비스';

  @override
  String get environmentsComposeServicesHint => '모두 실행하려면 모든 서비스를 선택하지 마세요.';

  @override
  String get environmentsConditionalArgs =>
      '이 명령에는 조건부 인수가 있습니다. JSON 보기에서 편집하세요.';

  @override
  String get environmentsCwdPath => '작업 경로';

  @override
  String get environmentsCwdRole => '작업 역할';

  @override
  String get environmentsDeleteBody =>
      '스페이스에서 더 이상 시작할 수 없습니다. 실행 중인 환경은 중지될 때까지 계속 실행됩니다.';

  @override
  String environmentsDeleteTitle(String name) {
    return '$name을(를) 삭제할까요?';
  }

  @override
  String get environmentsDescription =>
      '각 스페이스가 시작할 수 있는 항목과 워크트리가 실행하는 작업입니다.';

  @override
  String get environmentsDraftFromRepo => '저장소에서 초안 만들기';

  @override
  String get environmentsEmpty => '아직 정의가 없습니다';

  @override
  String get environmentsEnabledWhen => '활성화 조건';

  @override
  String get environmentsEndpointRole => '엔드포인트 역할';

  @override
  String get environmentsFollowPrHead => '풀 리퀘스트의 head 따라가기';

  @override
  String get environmentsForkApproval => '시작할 때마다 관리자 필요';

  @override
  String get environmentsForkDeny => '거부됨';

  @override
  String get environmentsForkPrs => '포크 풀 리퀘스트';

  @override
  String get environmentsForkRig => 'VM에서 실행';

  @override
  String get environmentsIdleStop => '유휴 후 중지까지의 분';

  @override
  String get environmentsIsolateHome => '앱에 전용 홈 제공';

  @override
  String get environmentsIssues => '저장하기 전에 수정하세요';

  @override
  String environmentsJsonInvalid(String error) {
    return '잘못된 JSON: $error';
  }

  @override
  String get environmentsKeepsData => '중지해도 데이터 유지';

  @override
  String get environmentsLinkConfirm => '연결 및 승인';

  @override
  String get environmentsLinkFile => '저장소 파일 연결';

  @override
  String get environmentsLinkHelp => '기본 브랜치에서만 읽고 승인된 후에만 실행합니다.';

  @override
  String get environmentsLinkPath => '경로';

  @override
  String get environmentsMaxRunning => '동시 실행 수';

  @override
  String get environmentsNamingProject => '프로젝트';

  @override
  String get environmentsNamingTemplate => '이름 템플릿';

  @override
  String get environmentsNew => '새 정의';

  @override
  String get environmentsNewDefinitionName => '새 환경';

  @override
  String get environmentsNoChecks => '이 정의에는 검사가 없습니다.';

  @override
  String get environmentsNoRuns => '아직 테스트 실행이 없습니다';

  @override
  String get environmentsOnChange => '감시할 경로';

  @override
  String get environmentsOptionBool => '예 또는 아니요';

  @override
  String get environmentsOptionEnum => '하나 선택';

  @override
  String get environmentsOptionMulti => '여러 개 선택';

  @override
  String get environmentsOptionValues => '값';

  @override
  String get environmentsPlacement => '배치';

  @override
  String get environmentsPlacementHost => '호스트에서';

  @override
  String get environmentsPlacementRig => 'VM에서';

  @override
  String get environmentsPrepareTask => '준비 작업';

  @override
  String get environmentsPrimaryEndpoint => '기본 엔드포인트';

  @override
  String get environmentsReadyHttp => '이 URL이 응답하면 준비 완료';

  @override
  String get environmentsRestartAlways => '항상';

  @override
  String get environmentsRestartNever => '안 함';

  @override
  String get environmentsRestartOn => '이 경로가 변경되면 다시 시작';

  @override
  String get environmentsRestartOnFailure => '실패 시';

  @override
  String get environmentsRestartPolicy => '다시 시작';

  @override
  String get environmentsRigTtl => 'VM 수명(시간)';

  @override
  String get environmentsRunChecks => '다시 실행';

  @override
  String get environmentsRunTest => '테스트 실행';

  @override
  String get environmentsSaved => '정의가 저장되었습니다';

  @override
  String get environmentsSectionComponents => '구성 요소';

  @override
  String get environmentsSectionOptions => '시작 옵션';

  @override
  String get environmentsSectionSeedFiles => '시드 파일';

  @override
  String get environmentsSectionVariables => '변수';

  @override
  String get environmentsSeedHelp =>
      '한 줄에 경로 하나씩, 등록된 체크아웃에서 복사합니다. 포크 풀 리퀘스트는 받지 않습니다.';

  @override
  String get environmentsShellHelp =>
      '여기서는 자리표시자가 확장되지 않습니다. 대신 CC_ENV_* 변수를 읽으세요.';

  @override
  String get environmentsSourceApprove => '이 버전 승인';

  @override
  String environmentsSourceCurrent(String path) {
    return '$path은(는) 승인된 버전과 일치합니다.';
  }

  @override
  String get environmentsSourceNotice => '이 버전을 승인할 때까지 승인된 버전이 계속 실행됩니다.';

  @override
  String get environmentsTabJson => 'JSON';

  @override
  String get environmentsTabSource => '소스';

  @override
  String get environmentsTestHelp =>
      '일회용 환경을 처음부터 끝까지 실행합니다: 검사, 시작, 준비 대기, 삭제.';

  @override
  String get environmentsTestSaveFirst => '먼저 정의를 저장하세요.';

  @override
  String get environmentsTimeoutSeconds => '제한 시간(초)';

  @override
  String get environmentsTitle => '환경';

  @override
  String get environmentsTriggerArchive => '워크트리 삭제 전';

  @override
  String get environmentsTriggerChange => '감시 경로 변경 시';

  @override
  String get environmentsTriggerCreate => '환경당 한 번';

  @override
  String get environmentsTriggerManual => '요청 시';

  @override
  String get environmentsTriggerProvision => '워크트리 생성 시';

  @override
  String get environmentsTriggerStart => '시작할 때마다';

  @override
  String get environmentsTriggers => '실행 시점';

  @override
  String get environmentsUnreadable => '이 클라이언트는 이 정의를 읽을 수 없습니다.';

  @override
  String get environmentsUpdateAvailable => '업데이트 있음';

  @override
  String get environmentsUseShell => '셸 명령 사용';

  @override
  String get environmentsUseSourceWarning =>
      '도구가 사용자의 체크아웃에서 실행됩니다. 읽기 전용으로 취급하세요.';

  @override
  String get environmentsWhenMissing => '스페이스에 없을 때';

  @override
  String get environmentsWhenMissingAdd => '스페이스에 추가';

  @override
  String get environmentsWhenMissingSkip => '건너뛰기';

  @override
  String get environmentsWhenMissingSource => '등록된 체크아웃 사용';

  @override
  String get environmentsUnsupported => '이 서버는 환경을 지원하지 않습니다.';

  @override
  String get environmentViewerUnavailable =>
      '뷰어 없음: 서버가 이 창을 캡처할 수 없습니다. 서버에서 Control Center의 화면 기록을 허용하세요.';

  @override
  String get environmentHealthHealthy => '정상';

  @override
  String get environmentHealthUnhealthy => '비정상';

  @override
  String get environmentTerminalStale => '이 터미널은 환경이 시작되기 전에 열려 환경 변수가 없습니다.';

  @override
  String get environmentTerminalFresh => '새 터미널 열기';

  @override
  String get environmentsShellStays =>
      '여러 줄 스크립트는 셸 명령으로 유지됩니다. 줄이 곧 구조이기 때문입니다.';

  @override
  String get environmentsOverrides => '워크스페이스 재정의';

  @override
  String get environmentsOverridesHelp =>
      '파일 자체 설정은 여기서 읽기 전용입니다. 역할을 이 워크스페이스의 저장소에 연결하거나 JSON으로 필드를 재정의하세요.';

  @override
  String get environmentsReposHelp => '이 환경이 사용하는 리포지토리이며, 각각 역할에 연결됩니다.';

  @override
  String get environmentsComponentsHelp => '환경이 실행하는 항목을 시작 순서대로 표시합니다.';

  @override
  String get environmentsOptionsHelp => '환경을 시작할 때 제공되는 선택 항목입니다.';

  @override
  String get environmentsVariablesHelp => '작업, 프로세스, 앱, 스페이스 터미널에 설정됩니다.';

  @override
  String get environmentsChecksHelp => '이 환경을 실행하기 위해 호스트에 필요한 항목입니다.';

  @override
  String get environmentsIdleStopHelp => '0이면 중지되지 않습니다.';

  @override
  String get environmentsAnchorHelp => '이 리포지토리가 있는 스페이스에서 환경을 시작할 수 있습니다.';

  @override
  String get environmentsRequiredHelp => '이것이 없으면 환경을 실행할 수 없습니다.';

  @override
  String get environmentsFollowPrHeadHelp =>
      '풀 리퀘스트의 head가 이동하면 동기화하고 새로 고칩니다.';

  @override
  String get environmentsRecordNeedsFix => '수정 필요';

  @override
  String get environmentsCheckFile => '파일';

  @override
  String get environmentsDiscardBody => '이 정의에 대한 편집 내용이 사라집니다.';

  @override
  String get environmentsWorktreeRuns => '워크트리 작업 실행';

  @override
  String get environmentsNoWorktreeRuns => '아직 실행된 워크트리 작업이 없습니다.';

  @override
  String get environmentsLinkRoles => '이 파일의 역할';

  @override
  String get environmentsLinkNoFile =>
      '저장소에서 파일을 읽을 수 없습니다. 연결한 뒤에 역할을 지정할 수 있습니다.';

  @override
  String get guardrailClassHostExecution => '호스트에서 명령 실행';

  @override
  String get guardrailClassControlPlaneWrite => '스페이스, 대화, 실행 변경';

  @override
  String get guardrailClassControlPlaneDelete => '스페이스, 파이프라인, 실행 삭제';

  @override
  String get guardrailClassAutomationChange => '파이프라인, 트리거, 스케줄 변경';

  @override
  String get guardrailClassRunStart => '다른 스페이스와 파이프라인에서 실행 시작';

  @override
  String get guardrailAlwaysAsks => '항상 사람에게 확인';

  @override
  String get environmentUrls => 'URL';

  @override
  String get environmentScripts => '스크립트';

  @override
  String get environmentNoneForSpace => '이 스페이스에는 환경이 없습니다';

  @override
  String get environmentNoneForPr => '이 풀 리퀘스트에는 환경이 없습니다';

  @override
  String get environmentSetupBody =>
      '환경은 저장소의 서비스, 스크립트, URL을 하나의 스페이스에서 실행합니다. 한 번 설정하면 저장소의 모든 스페이스에서 시작할 수 있습니다.';

  @override
  String get environmentSetUp => '환경 설정';

  @override
  String get environmentEditDefinition => '정의 편집';

  @override
  String get environmentOpenPanel => '환경 열기';

  @override
  String get environmentStatusBlocked => '조치 필요';

  @override
  String get environmentStateInTerminal => '터미널에서 대기 중';

  @override
  String get environmentWaitingInTerminal => '터미널에서 입력을 기다리는 중입니다';

  @override
  String get environmentOpenTerminal => '터미널 열기';

  @override
  String get environmentSignInNeeded => '다시 로그인해야 합니다';

  @override
  String get environmentDependencyNeeded => '필요한 항목을 사용할 수 없습니다';

  @override
  String get environmentStartTerminalDone => '여기서는 완료되었습니다. 환경은 아직 시작 중입니다';

  @override
  String get environmentContinueInTerminal => '터미널에서 계속';

  @override
  String get environmentStartTerminalHint =>
      '도구가 비밀번호나 확인을 위해 터미널 입력을 기다리고 있습니다. 끝나면 시작이 이어집니다.';

  @override
  String get environmentStartTerminalReason => '시작하려면 입력이 필요해 이 터미널을 열었습니다';

  @override
  String get environmentStartTerminalTab => '환경 설정';

  @override
  String get environmentsNothingRunning => '이 정의에서 실행 중인 항목이 없습니다.';

  @override
  String get searchPoliciesHint => '정책 검색...';

  @override
  String get noPoliciesMatch => '검색과 일치하는 정책이 없습니다';

  @override
  String get memoryPolicyActive => '활성';

  @override
  String get memoryFactType => '유형';

  @override
  String get memoryTimesRecalled => '불러온 횟수';

  @override
  String get memorySourceFacts => '출처 사실';

  @override
  String get spaceSetupLogs => '설정 로그';

  @override
  String get claudeCompactionTitle => '압축';

  @override
  String get claudeCompactionDescription =>
      'Claude Code가 긴 대화를 컨텍스트 창 안에 유지하는 방식입니다.';

  @override
  String get claudeAutoCompactLabel => '자동 압축 기준';

  @override
  String claudeAutoCompactHint(String min, String max) {
    return '토큰 수($min~$max). 비워 두면 Claude Code 기본값을 사용합니다.';
  }

  @override
  String claudeAutoCompactInvalid(String min, String max) {
    return '$min~$max 사이의 숫자를 입력하세요.';
  }

  @override
  String get claudeIdleCompactLabel => '유휴 대화 압축';

  @override
  String claudeIdleCompactDescription(String threshold) {
    return '$threshold 토큰이 넘는 대화를 프롬프트 캐시가 만료되기 직전에 압축하여 다시 돌아올 때 비용을 줄입니다. 압축할 때마다 요금제 사용량이 소모됩니다.';
  }

  @override
  String get claudeCompactionSaveFailed => '이 설정을 저장하지 못했습니다.';

  @override
  String get navDesktopApp => '데스크톱 앱';

  @override
  String get desktopAppSettingsSubtitle => '트레이 아이콘, 창을 닫을 때의 동작, 로그인 시 열기.';

  @override
  String get desktopSectionMenuBar => '메뉴 막대';

  @override
  String get desktopSectionTray => '시스템 트레이';

  @override
  String get desktopTrayTitleMac => '메뉴 막대에 표시';

  @override
  String get desktopTrayTitle => '시스템 트레이에 표시';

  @override
  String get desktopTraySubtitle =>
      '상태, 확인이 필요한 항목, 스페이스와 구독 사용량을 클릭 한 번으로 볼 수 있습니다.';

  @override
  String get desktopTrayMissingTitle => '시스템 트레이를 찾을 수 없음';

  @override
  String get desktopTrayMissingBody =>
      '이 데스크톱은 트레이 아이콘을 표시하지 않습니다. GNOME에서는 AppIndicator 확장 프로그램을 설치한 뒤 Control Center를 다시 시작하세요.';

  @override
  String get desktopSectionClosing => '창 닫기';

  @override
  String get desktopCloseTitle => '창을 닫을 때';

  @override
  String get desktopCloseKeepRunning => '계속 실행';

  @override
  String get desktopCloseQuit => '종료';

  @override
  String get desktopCloseKeepRunningSubtitleMac =>
      '에이전트와 알림은 계속 작동합니다. Dock이나 메뉴 막대에서 창을 다시 열 수 있습니다.';

  @override
  String get desktopCloseKeepRunningSubtitle =>
      '에이전트와 알림은 계속 작동합니다. 트레이 아이콘에서 창을 다시 열 수 있습니다.';

  @override
  String get desktopCloseQuitSubtitle =>
      '창을 닫으면 Control Center가 종료됩니다. 다시 열 때까지 알림을 받을 수 없습니다.';

  @override
  String get desktopCloseNeedsTray =>
      '창을 닫은 상태에서도 Control Center를 계속 실행하려면 트레이 아이콘을 켜세요.';

  @override
  String get desktopSectionDictation => '어디서나 받아쓰기';

  @override
  String get desktopDictationShortcutTitle => '단축키';

  @override
  String get desktopDictationShortcutSubtitle =>
      '어떤 앱에서든 누르면 받아쓰기가 시작되고, 한 번 더 누르면 커서 위치에 텍스트가 입력됩니다.';

  @override
  String get desktopDictationRecord => '단축키 기록';

  @override
  String get desktopDictationRecording => '단축키를 누르세요…';

  @override
  String get desktopDictationClear => '단축키 삭제';

  @override
  String get desktopDictationInvalid =>
      '수정 키와 문자, 숫자 또는 스페이스바를 조합하거나 기능 키를 사용하세요.';

  @override
  String get desktopDictationReserved =>
      '시스템 또는 대부분의 앱에서 이미 사용하는 조합입니다. 다른 조합을 선택하세요.';

  @override
  String get desktopDictationUnsupported =>
      '이 시스템에서는 다른 앱이 맨 앞에 있을 때 앱이 단축키를 유지할 수 없습니다.';

  @override
  String get desktopDictationPermissionTitle =>
      'Control Center가 다른 앱에 입력하도록 허용';

  @override
  String get desktopDictationPermissionBody =>
      '한 앱이 다른 앱에 입력하려면 macOS에서 먼저 \'손쉬운 사용\' 권한을 요청합니다. 권한이 없으면 받아쓴 텍스트가 복사되므로 직접 붙여넣어야 합니다.';

  @override
  String get desktopDictationPermissionAction => '권한 요청';

  @override
  String get desktopDictationCopyOnly =>
      '이 시스템에서는 받아쓴 텍스트가 클립보드에 복사되므로 직접 붙여넣으면 됩니다.';

  @override
  String get dictationHudInserted => '입력됨';

  @override
  String get dictationHudCopied => '복사되었습니다. 필요한 곳에 붙여넣으세요.';

  @override
  String get dictationHudNothingHeard => '음성이 감지되지 않음';

  @override
  String get dictationHudCancel => '받아쓰기 취소';

  @override
  String get dictationHudStop => '중지하고 입력';

  @override
  String desktopDictationTaken(String shortcut) {
    return '$shortcut은(는) 다른 앱이나 시스템에서 이미 사용 중입니다. 다른 단축키를 기록하세요.';
  }

  @override
  String get desktopSectionLogin => '시작';

  @override
  String get desktopLoginTitle => '로그인 시 열기';

  @override
  String get desktopLoginSubtitle =>
      '로그인할 때 Control Center를 시작해 처음부터 알림을 받습니다.';

  @override
  String get desktopLoginUnsupported => '이 시스템은 로그인 시 앱 열기를 지원하지 않습니다.';

  @override
  String get desktopLoginNeedsApproval =>
      '이 설정을 마저 켜려면 로그인 항목에서 Control Center를 허용하세요.';

  @override
  String get desktopLoginOpenLoginItems => '로그인 항목 열기';

  @override
  String get desktopLoginRefused =>
      '시스템이 변경 사항을 받아들이지 않았습니다. 관리자가 관리하는 설정일 수 있습니다.';

  @override
  String get desktopLoginStartHiddenTitle => '백그라운드에서 시작';

  @override
  String get desktopLoginStartHiddenSubtitleMac =>
      '로그인 시 창 없이 열립니다. Dock이나 메뉴 막대에서 찾을 수 있습니다.';

  @override
  String get desktopLoginStartHiddenSubtitle =>
      '로그인 시 창 없이 열립니다. 트레이에서 찾을 수 있습니다.';

  @override
  String get desktopLoginStartHiddenNeedsTray => '창을 열 수 있도록 트레이 아이콘이 필요합니다.';

  @override
  String get closeToTrayPromptTitle => 'Control Center를 계속 실행할까요?';

  @override
  String get closeToTrayPromptBody =>
      '창을 닫아도 에이전트는 계속 작업하고 알림도 계속 도착합니다. 트레이 아이콘에서 다시 열 수 있습니다. 설정 → 데스크톱 앱에서 변경할 수 있습니다.';

  @override
  String get closeToTrayPromptQuit => '종료';

  @override
  String get closeToTrayPromptKeepRunning => '계속 실행';

  @override
  String get trayStatusOffline => '오프라인';

  @override
  String get trayStatusReconnecting => '다시 연결하는 중…';

  @override
  String trayStatusNeedsYou(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '확인 필요 $count개',
      one: '확인 필요 1개',
    );
    return '$_temp0';
  }

  @override
  String trayStatusWorking(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '작업 중 $count개',
      one: '작업 중 1개',
    );
    return '$_temp0';
  }

  @override
  String get trayStatusAllQuiet => '활동 없음';

  @override
  String trayTooltip(String status) {
    return 'Control Center · $status';
  }

  @override
  String trayMenuSpaceQuestions(String space, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '질문 $count개',
      one: '질문 1개',
    );
    return '$space · $_temp0';
  }

  @override
  String trayApprovalsWaiting(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '승인 대기 $count개',
      one: '승인 대기 1개',
    );
    return '$_temp0';
  }

  @override
  String get trayMenuOpen => 'Control Center 열기';

  @override
  String get trayMenuSettings => '설정…';

  @override
  String get trayMenuQuit => 'Control Center 종료';

  @override
  String get trayPanelNoWorkspace => 'Control Center를 열어 워크스페이스를 선택하세요.';

  @override
  String get trayPanelOpenApp => 'Control Center 열기';

  @override
  String get trayPanelSettings => '데스크톱 앱 설정';

  @override
  String get trayPanelNeedsYou => '확인 필요';

  @override
  String get trayPanelApprovals => '승인';

  @override
  String get trayPanelSpaces => '스페이스';

  @override
  String get trayPanelNoSpaces => '아직 스페이스가 없습니다.';

  @override
  String trayPanelAllSpaces(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '모든 스페이스 ($count)',
      one: '모든 스페이스',
    );
    return '$_temp0';
  }

  @override
  String get trayPanelUsage => '사용량';

  @override
  String get trayPanelSwitchWorkspace => '워크스페이스 전환';

  @override
  String signInToProvider(String provider) {
    return '$provider에 로그인';
  }

  @override
  String get linearConnectAutomation => '자동화를 위해 Linear 연결';

  @override
  String signInOpeningBrowser(String provider) {
    return '브라우저에서 $provider 여는 중…';
  }

  @override
  String get signInFailedTitle => '로그인이 완료되지 않았습니다';

  @override
  String get signInReopenPage => '로그인 페이지 다시 열기';

  @override
  String get signInCodePrompt => '브라우저에서 확인한 뒤 표시된 8자리 코드를 입력하세요.';

  @override
  String get signInCodeMalformed => '로그인 코드가 아닌 것 같습니다. 코드는 영문자와 숫자 8자입니다.';

  @override
  String get signInCodeDeepLinkHint =>
      '브라우저가 Control Center를 열지 물으면 허용하세요. 그러면 코드를 입력하지 않아도 됩니다.';

  @override
  String signInSucceeded(String provider, String account) {
    return '$account(으)로 $provider에 로그인했습니다';
  }

  @override
  String signInSucceededNoAccount(String provider) {
    return '$provider에 로그인했습니다';
  }

  @override
  String get signInErrorExpired => '이 로그인이 만료되었습니다. 다시 시작하세요.';

  @override
  String signInErrorAccessDenied(String provider) {
    return '$provider 로그인이 취소되었거나 거부되었습니다.';
  }

  @override
  String signInErrorScopeMismatch(String provider) {
    return '$provider이(가) Control Center에 필요한 것보다 적은 권한을 부여했습니다. 다시 로그인하고 모든 권한을 승인하세요.';
  }

  @override
  String get signInErrorInvalidCode =>
      '이 코드는 이 로그인과 일치하지 않습니다. 확인한 뒤 다시 시도하세요.';

  @override
  String get signInErrorTooManyCodes => '잘못된 코드를 너무 많이 입력했습니다. 로그인을 다시 시작하세요.';

  @override
  String get signInErrorStaleRequest =>
      '이 로그인은 취소되었거나, 사용되었거나, 교체되어 더 이상 열려 있지 않습니다. 다시 시작하세요.';

  @override
  String get signInErrorInvalidRequest => '서버가 이 로그인 요청을 읽지 못했습니다. 다시 시작하세요.';

  @override
  String get signInErrorRateLimited => '지금은 요청이 너무 많습니다. 잠시 기다린 후 다시 시도하세요.';

  @override
  String signInErrorStoreFailed(String provider) {
    return '$provider이(가) 로그인을 수락했지만 서버가 저장하지 못했습니다. 다시 시도하세요.';
  }

  @override
  String signInErrorProviderUnavailable(String provider) {
    return '$provider이(가) 지금 응답하지 않습니다. 몇 분 뒤에 다시 시도하세요.';
  }

  @override
  String signInErrorExchangeFailed(String provider) {
    return '$provider이(가) 로그인을 수락했지만 서버가 완료하지 못했습니다. 다시 시도하세요.';
  }

  @override
  String signInErrorMisconfigured(String provider) {
    return '이 서버의 $provider 앱 설정이 잘못되었습니다. 서버 소유자에게 설정 → 서버 → 싱글 사인온을 확인해 달라고 요청하세요.';
  }

  @override
  String signInErrorNeedsSignIn(String provider) {
    return '$provider 로그인이 만료되었습니다. 본인으로 계속 작업하려면 다시 로그인하세요.';
  }

  @override
  String signInErrorNotInstalled(String provider) {
    return '필요한 곳에 $provider 앱이 설치되어 있지 않습니다. 설치한 뒤 다시 시도하세요.';
  }

  @override
  String get signInErrorTeamBoundElsewhere =>
      '이 Slack 워크스페이스는 이미 다른 Control Center 서버에 연결되어 있습니다.';

  @override
  String get signInErrorNotAdmin =>
      'Slack 워크스페이스를 처음으로 Control Center에 연결할 수 있는 사람은 해당 워크스페이스의 관리자나 소유자뿐입니다. 그중 한 명에게 앱 추가를 요청하세요.';

  @override
  String signInErrorSuspended(String provider) {
    return '$provider 앱이 정지되었습니다. $provider에서 정지를 해제한 뒤 다시 시도하세요.';
  }

  @override
  String get signInErrorInstallBlocked =>
      'Control Center Connect가 이 서버를 차단했습니다. Connect 서버 운영자에게 문의하세요.';

  @override
  String get signInErrorUnknown => '서버가 알리지 않은 이유로 로그인에 실패했습니다. 다시 시도하세요.';

  @override
  String get signInPhishingTitle => '여기서 시작한 로그인이 아닙니다';

  @override
  String get signInPhishingBody =>
      '이 로그인은 이 앱에서 시작되지 않았습니다. 누군가 이 링크를 보냈다면 계속하지 마세요.';

  @override
  String get signInPhishingDetail =>
      '아무것도 전송되지 않았습니다. 다른 사람이 시작한 로그인을 완료하면 내 계정이 그 사람의 서버에 연결됩니다.';

  @override
  String signInRequiredTitle(String provider) {
    return '$provider 로그인이 필요합니다';
  }

  @override
  String signInRequiredBody(String provider) {
    return '이 작업은 $provider에서 본인 이름으로 실행되는데, 로그인되어 있지 않습니다. 로그인한 뒤 다시 시도하세요.';
  }

  @override
  String signInRequiredBanner(String provider) {
    return '$provider에 로그인되어 있지 않습니다. 여기서 하는 모든 작업은 본인 이름으로 실행되므로 먼저 로그인하세요.';
  }

  @override
  String signInUnavailable(String provider) {
    return '이 서버에는 아직 $provider 로그인이 설정되지 않았습니다.';
  }

  @override
  String get githubInstallations => 'GitHub 앱 설치';

  @override
  String get githubInstallationsDescription =>
      'GitHub 앱이 설치된 곳으로, 이 워크스페이스의 리포지토리가 속한 계정만 표시됩니다.';

  @override
  String get githubInstallationsEmpty =>
      '이 워크스페이스의 리포지토리가 속한 계정 중에는 GitHub 앱이 설치된 곳이 없습니다.';

  @override
  String get githubInstallApp => 'GitHub 앱 설치';

  @override
  String get githubInstallationSuspended => '정지됨';

  @override
  String get linearAutomationTitle => 'Linear 자동화';

  @override
  String get linearAutomationHint =>
      '이 워크스페이스의 에이전트와 파이프라인이 사람이 아닌 앱으로 Linear에서 작업하게 합니다. 워크스페이스 관리자가 연결합니다.';

  @override
  String linearAutomationConnectedAs(String account) {
    return '$account에 연결됨';
  }

  @override
  String get connectModeHosted => 'Control Center의 앱 사용';

  @override
  String get connectModeHostedDisclosure =>
      '로그인은 Control Center Connect를 거칩니다. Connect는 각 로그인을 이 서버만 열 수 있도록 봉인하고, 저장소 하나로 제한된 GitHub 토큰을 발급하며, 저장소 키를 보관하지 않고, 소스 코드를 받지 않습니다.';

  @override
  String get connectModeOwn => '내 앱 사용';

  @override
  String get connectModeOwnHint =>
      'GitHub, Google, Linear 앱은 설정 → 서버 → 싱글 사인온에서 직접 등록하고, 각 워크스페이스의 자체 Slack 앱은 워크스페이스 → 연동에서 연결하세요. 워크스페이스는 자체 앱이나 Connect를 선택할 수도 있습니다. “내 GitHub 앱 만들기”를 사용하면 GitHub를 한 번에 설정할 수 있습니다.';

  @override
  String get connectModeCustom => '사용자 지정 Connect 서버 사용';

  @override
  String get connectModeCustomHint =>
      '조직에서 자체 Connect 서버를 운영합니다. 로그인은 Control Center 서버 대신 그곳으로 갑니다.';

  @override
  String get connectModeUnset => '아직 설정되지 않음';

  @override
  String get connectCustomUrlLabel => 'Connect 서버 URL';

  @override
  String get connectCustomUrlInvalid =>
      'https://connect.example.com 같은 HTTPS 주소를 입력하세요.';

  @override
  String get connectCustomUrlLoopbackHint =>
      '암호화되지 않은 HTTP는 이 컴퓨터의 Connect에만 연결됩니다. 네트워크상의 대상에는 HTTPS를 사용하세요.';

  @override
  String get connectErrorHostedUnprovisioned =>
      '이 빌드에서는 아직 Control Center의 호스팅 앱을 사용할 수 없습니다. 내 앱이나 사용자 지정 Connect 서버를 사용하세요.';

  @override
  String get connectErrorSignature =>
      'Connect 구성이 서명 검증에 실패했습니다. 다시 검증될 때까지 Connect를 통한 로그인이 일시 중지됩니다.';

  @override
  String get connectErrorRollback =>
      'Connect가 이 서버가 이미 받은 것보다 오래된 구성을 제공해 거부했습니다. Connect를 통한 로그인이 일시 중지됩니다.';

  @override
  String get connectErrorUnreachable =>
      '이 서버가 지금 Connect에 연결할 수 없습니다. 복구될 때까지 Connect를 사용하는 로그인은 실패합니다.';

  @override
  String get connectErrorInstallBlocked =>
      'Connect가 이 서버의 설치 ID를 차단했습니다. Connect 서버 운영자에게 문의하세요.';

  @override
  String get connectErrorPinsChanged => 'Connect 앱이 변경되었습니다';

  @override
  String get connectErrorProtocol =>
      'Connect가 이 서버가 이해할 수 없는 방식으로 응답했습니다. 서버를 업데이트하거나 Connect URL을 확인하세요.';

  @override
  String get connectErrorUnknown =>
      'Connect가 설명 없이 문제를 보고했습니다. 테스트를 실행해 다시 시도하세요.';

  @override
  String get connectPinsConfirmHint =>
      'Connect 서버가 이 서버가 처음 사용할 때 고정한 것과 다른 GitHub, Google, Linear 또는 Slack 앱을 알리고 있습니다. 운영자가 미리 알려 준 경우에만 신뢰하세요.';

  @override
  String get connectConfirmPins => '새 앱 신뢰';

  @override
  String get connectStale => '사용 중인 구성이 예상보다 오래되었습니다. 테스트를 실행해 새로 고치세요.';

  @override
  String get connectLaneSourceOwn => '내 앱';

  @override
  String get connectLaneSourceConnect => 'Connect';

  @override
  String get connectLaneSourceOff => '꺼짐';

  @override
  String get connectTitle => 'Control Center Connect';

  @override
  String get connectDescription =>
      '이 서버가 GitHub, Google Calendar, Linear, Slack, GIF 검색에 누구의 앱을 사용하는지입니다.';

  @override
  String get connectFactMode => '로그인 앱';

  @override
  String get connectHealthDown => '작동하지 않음';

  @override
  String get connectLocked =>
      '이 서버 환경의 CC_CONNECT_URL이 이 설정을 정합니다. 그곳에서 변경한 뒤 서버를 다시 시작하세요.';

  @override
  String get connectLanesTitle => '각 로그인이 실행되는 곳';

  @override
  String get connectLanesDescription =>
      '내 앱이 있으면 해당 공급자에서는 항상 Connect보다 우선합니다.';

  @override
  String get connectServerGroup => '이 서버';

  @override
  String get connectInstallId => '설치 ID';

  @override
  String get connectInstallIdHint =>
      'Connect에 이 서버를 식별시킵니다. 요청하는 조직 소유자나 Connect 운영자에게 알려 주세요.';

  @override
  String get connectInstallIdEmpty => '이 서버가 처음 Connect를 사용할 때 할당됩니다.';

  @override
  String get connectTestOk => 'Connect가 작동 중입니다.';

  @override
  String get connectRotateKey => '키 교체';

  @override
  String get connectRotateKeyTitle => '이 서버의 Connect 키를 교체할까요?';

  @override
  String get connectRotateKeyBody =>
      '이 서버에는 새 키와 설치 ID가 발급되며, 이전 ID는 Connect에서 폐기됩니다. 이전 ID와 키로 봉인된 로그인은 그곳에서 작동을 멈추므로, Connect로 로그인한 모든 사람은 다시 로그인해야 합니다. 이미 발급된 토큰은 만료될 때까지 계속 작동합니다. 내 앱을 통한 로그인에는 영향이 없습니다. Connect에 연결할 수 없으면 아무것도 바뀌지 않으므로 다시 시도할 수 있습니다.';

  @override
  String get connectRotateKeyDone =>
      '키를 교체했습니다. Connect로 로그인했던 모든 사람은 다시 로그인해야 합니다.';

  @override
  String get connectCliLabel => '터미널에서';

  @override
  String get onboardingStepSignIn => '로그인';

  @override
  String get onboardingStepTickets => '티켓';

  @override
  String get onboardingTicketsTitle => '티켓은 어디에 보관하나요?';

  @override
  String get onboardingTicketsSubtitle =>
      '티켓을 Control Center에 보관하거나, 팀에 이미 있는 Linear 티켓에서 작업할 수 있습니다. Linear를 사용하려면 로그인하세요. 그러면 Linear에서 하는 작업이 회원님 이름으로 처리됩니다. 나중에 설정 → 워크스페이스 → 통합에서 변경할 수 있습니다.';

  @override
  String get onboardingConnectTitle => '로그인 방식 선택';

  @override
  String get onboardingConnectSubtitle =>
      'Control Center는 각 공급자에 등록된 앱을 통해 GitHub, Google Calendar, Linear, Slack, GIF 검색과 연동됩니다. 이 서버가 누구의 앱을 사용할지 선택하세요. 나중에 설정 → 서버 → 싱글 사인온에서 변경할 수 있습니다.';

  @override
  String get onboardingConnectOwnNext =>
      '지금 이 서버용 GitHub 앱을 만들거나, 나중에 설정 → 서버 → 싱글 사인온에서 앱을 추가하세요.';

  @override
  String get providerServiceApiKey => '서비스 API 키';

  @override
  String get providerAppPartial => '설정이 완료되지 않음';

  @override
  String providerAppMissingFields(String fields) {
    return '아직 없음: $fields. 모든 필드가 설정될 때까지 이 공급자의 로그인은 Connect로 넘어가지 않고 거부됩니다.';
  }

  @override
  String get providerAppsGroupSignInLinearDescription =>
      '클라이언트 ID로 구성원이 로그인합니다. 서비스 API 키가 있으면 이 서버가 직접 Linear를 읽고 쓸 수 있습니다.';

  @override
  String get providerCallbackUrls => '콜백 URL';

  @override
  String get providerCallbackUrlHint => '표시된 그대로 공급자에 등록하세요.';

  @override
  String get providerAppCreateGitHubTitle => 'GitHub 앱 만들기';

  @override
  String get providerAppCreateGitHubHint =>
      'GitHub가 올바른 권한과 콜백으로 앱을 등록한 뒤 자격 증명을 이 서버에 넘겨줍니다. 직접 복사할 것이 없습니다.';

  @override
  String get providerAppCreateGitHub => '내 GitHub 앱 만들기';

  @override
  String get providerAppCreateGitHubOrg => '조직(선택 사항)';

  @override
  String get providerAppCreateGitHubOrgHint =>
      '비워 두면 내 GitHub 계정 아래에 앱을 만듭니다. 조직 아래에 만들려면 해당 조직의 소유자여야 합니다.';

  @override
  String get providerAppSignInReady => '사람들이 로그인할 수 있습니다.';

  @override
  String get chatLinkWaiting => '다이렉트 메시지를 기다리는 중…';

  @override
  String chatLinkClaimTitle(String provider) {
    return '본인의 $provider 계정인가요?';
  }

  @override
  String chatLinkClaimBody(String provider) {
    return '이 계정이 봇에게 코드를 보냈습니다. 본인 계정일 때만 확인하세요. 연결하면 이 계정이 $provider에서 보내는 내용이 이 워크스페이스에서 본인으로 처리됩니다.';
  }

  @override
  String get chatLinkDecline => '거절';

  @override
  String chatLinkDeclined(String provider) {
    return '아무것도 연결되지 않았습니다. $provider 계정을 계속 연결하려면 새 코드를 받으세요.';
  }

  @override
  String get chatLinkNewCode => '새 코드 받기';

  @override
  String signInAddControlCenter(String provider) {
    return '$provider에 Control Center 추가';
  }

  @override
  String signInAddedControlCenter(String workspace) {
    return '$workspace에 Control Center가 추가되었습니다';
  }

  @override
  String chatSharedAppHint(String provider) {
    return '공유 Control Center 앱을 $provider 워크스페이스에 설치합니다. 만들 앱도, 붙여넣을 토큰도 없습니다.';
  }

  @override
  String chatAddToProvider(String provider) {
    return '$provider에 추가';
  }

  @override
  String get chatSharedAppConnected =>
      '공유 Control Center 앱에서 실행되므로 여기서 관리할 토큰이나 봇 설정이 없습니다.';

  @override
  String get chatTicketDraftsTitle => '채팅에서 만든 티켓 초안';

  @override
  String get chatTicketDraftsDescription =>
      '초안은 여기서 만들 때만 백로그 티켓이 됩니다. 남겨 둔 초안은 하루 뒤 삭제됩니다.';

  @override
  String chatTicketDraftFrom(String provider) {
    return '$provider에서';
  }

  @override
  String get chatTicketDraftCreate => '티켓 만들기';

  @override
  String chatTicketDraftCreated(String key) {
    return '$key 생성됨';
  }

  @override
  String workspaceProviderAppMissingFields(String fields) {
    return '아직 누락됨: $fields. 모든 항목을 설정하기 전까지 이 워크스페이스에서 이 프로바이더는 꺼져 있습니다. 이 서버의 앱으로 대체되지 않습니다.';
  }

  @override
  String get workspaceProviderAppClientChangeHint =>
      '앱을 변경하면 이 워크스페이스의 모든 사용자가 로그아웃됩니다. 새 앱으로 다시 로그인해야 합니다.';

  @override
  String get workspaceProviderAppKlipyKey => '앱 키';

  @override
  String get workspaceProviderAppKlipyHint => '이 워크스페이스의 GIF 검색에는 이 키가 사용됩니다.';

  @override
  String get settingsWorkspaceIntegrations => '연동';

  @override
  String get settingsWorkspaceIntegrationsDescription =>
      '이 워크스페이스의 코드 호스팅, 티켓, 캘린더, 채팅, GIF 검색과 각각 어떤 앱으로 로그인하는지 설정합니다.';

  @override
  String get workspaceConnectDescription =>
      '이 워크스페이스가 GitHub, Google 캘린더, Linear, Slack, GIF 검색에 사용할 앱입니다. 관리자가 다르게 선택하지 않으면 이 서버를 따릅니다.';

  @override
  String get workspaceConnectModeInherit => '이 서버와 동일';

  @override
  String get workspaceConnectInheritHosted => '이 서버는 Control Center의 앱을 사용합니다.';

  @override
  String workspaceConnectInheritCustom(String url) {
    return '이 서버는 $url의 Connect 서버를 사용합니다.';
  }

  @override
  String get workspaceConnectInheritOwn => '이 서버는 자체 앱을 사용합니다.';

  @override
  String get workspaceConnectInheritUnset =>
      '서버 소유자가 아직 선택하지 않아 서버 자체 앱이 적용됩니다.';

  @override
  String get workspaceConnectOwnHint =>
      '이 워크스페이스의 앱만 사용합니다. 아래에서 각 제공자 옆에 앱을 추가하세요. 앱이 없는 제공자는 여기서 꺼지며, 이 서버의 앱이나 Connect는 대신 사용되지 않습니다.';

  @override
  String get workspaceConnectCustomUrlHint =>
      'HTTPS만 가능합니다. 사설 또는 로컬 네트워크 주소는 거부됩니다.';

  @override
  String get workspaceConnectLocked =>
      '이 서버 환경의 CC_CONNECT_URL이 로그인 경로를 정하므로 이 워크스페이스는 자체 Connect를 선택할 수 없습니다. 이 서버를 따르거나 자체 앱을 사용할 수 있습니다.';

  @override
  String get workspaceConnectSwitchTitle => '이 워크스페이스의 로그인 앱을 전환할까요?';

  @override
  String get workspaceConnectSwitchBody =>
      '이 워크스페이스의 모든 사용자는 새 앱을 통해 GitHub, Linear, Google 캘린더에 다시 로그인해야 합니다. 현재 앱으로 한 로그인은 여기서 더 이상 작동하지 않습니다.';

  @override
  String get workspaceConnectSwitchAction => '앱 전환';

  @override
  String get workspaceConnectLanesDescription =>
      '위의 선택을 따릅니다. 제공자는 다른 앱으로 대체되지 않습니다.';

  @override
  String get workspaceConnectLaneWorkspaceOwn => '워크스페이스 앱';

  @override
  String get workspaceConnectLaneServerOwn => '서버 앱';

  @override
  String get workspaceGitHubAppTitle => 'GitHub 앱';

  @override
  String get workspaceGitHubAppOwnDescription =>
      '이 워크스페이스의 자체 앱이 저장소를 대신해 동작하고 구성원을 로그인시킵니다. 이 서버의 앱이나 Connect로 대체되지 않습니다.';

  @override
  String get workspaceGitHubAppSharedDescription =>
      '이 워크스페이스는 로그인 앱이 제공하는 GitHub 앱을 사용합니다. 저장소가 속한 계정에 설치하세요.';

  @override
  String get workspaceGitHubAppActingTitle => '이 워크스페이스를 대신하여 동작';

  @override
  String get workspaceGitHubAppActingDescription =>
      '앱의 봇이 이 워크스페이스 저장소의 풀 리퀘스트에 댓글을 달고, 리뷰하고, 폴링합니다.';

  @override
  String workspaceOwnAppTitle(String provider) {
    return '$provider 앱';
  }

  @override
  String workspaceOwnAppDescription(String provider) {
    return '이 워크스페이스의 $provider 로그인과 요청은 이 앱만 사용합니다.';
  }

  @override
  String get workspaceGifsTitle => 'GIF';

  @override
  String get workspaceGifsSourceWorkspaceOwn =>
      'GIF 검색은 이 워크스페이스의 Klipy 키를 사용합니다.';

  @override
  String get workspaceGifsSourceServerOwn => 'GIF 검색은 이 서버의 Klipy 키를 사용합니다.';

  @override
  String get workspaceGifsSourceConnect =>
      'GIF 검색은 Control Center Connect를 통해 실행됩니다.';

  @override
  String get workspaceGifsSourceOff => '이 워크스페이스에서 GIF 검색이 꺼져 있습니다.';

  @override
  String openOnForge(String forge) {
    return '$forge에서 열기';
  }

  @override
  String prFilesTruncatedNotice(String forge, int count) {
    return '처음 $count개 파일을 표시합니다. 나머지는 $forge에서 나열하지 않습니다.';
  }

  @override
  String get connectForgeToLoadPrs => '풀 리퀘스트를 불러오려면 코드 호스팅을 연결하세요';

  @override
  String get connectForgeHint =>
      '설정 → 나 → 프로필에서 GitHub, GitLab 또는 Bitbucket을 연결하세요';

  @override
  String get addForgeRepoPrompt =>
      '풀 리퀘스트를 보려면 GitHub, GitLab 또는 Bitbucket 저장소를 하나 이상 추가하세요';

  @override
  String get composePrNoForgeRepo => '선택된 호스팅 저장소가 없습니다';

  @override
  String get composePrNoForgeRepoHint =>
      '풀 리퀘스트를 열려면 GitHub, GitLab 또는 Bitbucket 저장소가 있는 워크스페이스를 선택하세요.';

  @override
  String composePrForgeNotConnected(String forge) {
    return '이 저장소에서 풀 리퀘스트를 열려면 $forge을(를) 연결하세요';
  }

  @override
  String connectionNeedsSignInAs(String provider, String account) {
    return '$account(으)로 된 $provider 로그인이 만료되었습니다. 다시 로그인하세요.';
  }

  @override
  String get connectionPaused => '일시 중지됨: 이 워크스페이스의 로그인 서비스가 변경되었습니다';

  @override
  String connectionUnreachable(String provider) {
    return '지금은 $provider에 연결할 수 없습니다. 다시 시도하는 중입니다.';
  }

  @override
  String get forgeSignInBannerPausedBody =>
      '로그인은 유지되며 서비스가 돌아오면 다시 작동합니다. 워크스페이스 관리자는 통합에서 로그인 설정을 확인할 수 있습니다.';

  @override
  String get signInErrorAttemptUnknown => '서버가 다시 시작되었습니다. 로그인을 다시 시작하세요.';

  @override
  String signInUnavailableNotConfigured(String provider) {
    return '이 워크스페이스에는 $provider 로그인이 설정되어 있지 않습니다.';
  }

  @override
  String signInUnavailableMisconfigured(String provider, String error) {
    return '$provider 로그인이 잘못 설정되었습니다: $error';
  }

  @override
  String signInUnavailableOwnAppMissing(String provider) {
    return '이 워크스페이스는 자체 앱을 사용하지만 $provider 앱이 없습니다.';
  }

  @override
  String signInUnavailableConnectUnprovisioned(String provider) {
    return '이 빌드는 Control Center Connect를 확인할 수 없어 $provider 로그인이 꺼져 있습니다.';
  }

  @override
  String get signInUnavailableConnectPinsPending =>
      '이 워크스페이스의 로그인 서비스 신원이 변경되었습니다. 관리자가 확인해야 합니다.';

  @override
  String get signInUnavailableConnectUnreachable =>
      '지금은 이 워크스페이스의 로그인 서비스에 연결할 수 없습니다.';

  @override
  String get signInUnavailableConnectUrlInvalid =>
      '이 워크스페이스의 로그인 서비스 주소가 없거나 올바르지 않습니다.';

  @override
  String get signInUnavailableBlockedByEnvironment =>
      '서버 운영자가 로그인 서비스를 고정했기 때문에 이 워크스페이스의 선택은 적용되지 않습니다.';

  @override
  String signInUnavailableLaneNotOffered(String provider) {
    return '이 워크스페이스의 로그인 서비스는 $provider을(를) 지원하지 않습니다.';
  }

  @override
  String get signInOpenIntegrations => '통합 열기';

  @override
  String get signInOpenServerSettings => '로그인 설정 열기';

  @override
  String forgeTokenRequiredBody(String provider) {
    return '이 작업은 $provider에서 본인으로 실행되는데, 아직 토큰을 추가하지 않았습니다. 토큰을 추가한 뒤 다시 시도하세요.';
  }

  @override
  String disconnectProviderTitle(String provider) {
    return '$provider 연결을 해제할까요?';
  }

  @override
  String disconnectProviderBody(String provider) {
    return '$provider 리포지토리에서 작업하려면 다시 연결해야 합니다.';
  }

  @override
  String disconnectScopeWorkspaceBody(String provider) {
    return '이 워크스페이스에서만 $provider 연결을 해제합니다. 다른 워크스페이스는 각자의 연결을 유지합니다.';
  }

  @override
  String disconnectScopeGlobalBody(String provider) {
    return '이 연결을 공유하는 모든 워크스페이스에서 $provider 연결을 해제합니다.';
  }

  @override
  String disconnectedFromWorkspace(String provider) {
    return '이 워크스페이스에서 $provider 연결을 해제했습니다';
  }

  @override
  String disconnectedFromAllWorkspaces(String provider) {
    return '모든 워크스페이스에서 $provider 연결을 해제했습니다';
  }

  @override
  String repoAccessInstallTitle(String owner) {
    return '$owner에 GitHub App 설치';
  }

  @override
  String repoAccessInstallBody(String repos) {
    return '그곳에 App이 설치될 때까지 자동화는 $repos에 접근할 수 없습니다.';
  }

  @override
  String repoAccessSelectTitle(String repos) {
    return '$repos을(를) GitHub App 리포지토리에 추가';
  }

  @override
  String get repoAccessSelectBody =>
      'App이 이 계정에 설치되어 있지만 아직 이 리포지토리들을 볼 수 없습니다.';

  @override
  String get repoAccessChooseRepos => '리포지토리 선택';

  @override
  String get repoAccessSuspendedTitle => 'GitHub App 설치가 일시 중단됨';

  @override
  String repoAccessSuspendedBody(String repos) {
    return '계정 소유자가 GitHub에서 설치를 재개할 때까지 $repos의 자동화가 일시 중지됩니다.';
  }

  @override
  String get repoAccessAutomationPausedTitle => '자동화가 일시 중지됨';

  @override
  String repoAccessOwnerCannotSeeBody(String repos) {
    return '이 워크스페이스 자동화의 책임자가 더 이상 $repos을(를) 볼 수 없어서, 그곳에서는 그 사람을 대신해 아무것도 실행되지 않습니다.';
  }

  @override
  String repoAccessOwnerNotSignedInBody(String repos) {
    return '이 워크스페이스 자동화의 책임자가 포지에 로그인하지 않아서, $repos의 자동화는 그 사람이 로그인할 때까지 기다립니다.';
  }

  @override
  String repoAccessTransient(String repos) {
    return '$repos 접근 권한을 확인하지 못했습니다. 다시 시도하는 중입니다.';
  }

  @override
  String repoAccessAskAdmins(String admins) {
    return '$admins에게 해결을 요청하세요.';
  }

  @override
  String get repoAccessAskAnAdmin => '워크스페이스 관리자에게 해결을 요청하세요.';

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
  String get repoLinkAccessWarningsTitle => '연결되었지만 자동화가 아직 모든 곳에 접근하지는 못합니다';

  @override
  String get githubInstallOnAnotherOrganization => '다른 조직에 설치';

  @override
  String get forgeTokenEmailLabel => 'Atlassian 계정 이메일';

  @override
  String get forgeTokenEmailInvalid => 'Atlassian 계정의 이메일 주소를 입력하세요.';

  @override
  String get forgeTokenApiTokenLabel => 'API 토큰';

  @override
  String get forgeTokenBitbucketHint =>
      'Bitbucket API 토큰은 토큰을 만든 Atlassian 계정의 이메일과 함께 사용됩니다.';

  @override
  String get automationTokensTitle => '자동화 토큰';

  @override
  String get automationTokensRepoHint =>
      'GitLab과 Bitbucket의 백그라운드 작업(풀 리퀘스트 업데이트, AI 리뷰 댓글, 아무도 요청하지 않은 머지 리퀘스트 등)은 사람이 아닌 봇의 액세스 토큰을 사용합니다. 저장소 자체 토큰이 워크스페이스 토큰보다 우선합니다.';

  @override
  String get automationTokensWorkspaceHint =>
      '이 워크스페이스에서 자체 자동화 토큰이 없는 모든 GitLab 또는 Bitbucket 저장소에 사용됩니다. 그곳의 백그라운드 작업은 이 토큰의 봇으로 표시됩니다.';

  @override
  String get automationTokenNone => '토큰이 없습니다. 이곳의 자동화가 일시 중지되었습니다.';

  @override
  String get automationTokenFromWorkspace => '워크스페이스 토큰 사용';

  @override
  String automationTokenActsAs(String name) {
    return '$name(으)로 작동';
  }

  @override
  String get automationTokenStored => '액세스 토큰 추가됨';

  @override
  String get automationTokenRejected => '플랫폼이 이 토큰을 거부했습니다. 교체하세요.';

  @override
  String automationTokenDialogTitle(String forge) {
    return '$forge 자동화 토큰';
  }

  @override
  String get automationTokenGitLabHint =>
      '프로젝트 또는 그룹 액세스 토큰을 붙여넣으세요. read_api와 read_repository가 필요하며, 댓글, 머지 리퀘스트, 푸시에는 api와 write_repository를 추가하세요. GitLab은 해당 작업을 토큰의 봇으로 표시합니다.';

  @override
  String get automationTokenBitbucketHint =>
      '저장소 읽기 권한과 댓글 및 풀 리퀘스트를 위한 풀 리퀘스트 쓰기 권한이 있는 저장소, 프로젝트 또는 워크스페이스 액세스 토큰을 붙여넣으세요. 본인의 API 토큰은 여기가 아니라 나 → 프로필에 추가합니다.';

  @override
  String automationTokenUnreadable(String repos) {
    return '토큰을 저장했지만 $repos을(를) 읽을 수 없습니다. 그곳의 자동화는 계속 일시 중지됩니다.';
  }

  @override
  String get automationTokenRemoveTitle => '자동화 토큰을 삭제할까요?';

  @override
  String get automationTokenRemoveBody =>
      '이 토큰에 의존하는 자동화는 다른 토큰이 추가될 때까지 일시 중지됩니다.';

  @override
  String automationTokenWorkspaceTarget(String forge) {
    return '자체 토큰이 없는 모든 $forge 저장소';
  }

  @override
  String repoAccessAutomationTokenMissingBody(String repos) {
    return '$repos을(를) 읽을 수 있는 자동화 토큰이 없어 그곳의 백그라운드 작업이 일시 중지되었습니다.';
  }

  @override
  String get settingsCommitsDescription =>
      '직접 시작한 작업의 커밋에는 내 이름이 들어갑니다. 함께 크레딧할 대상과, 포지가 내 커밋을 검증됨으로 표시할지 여부를 선택하세요.';

  @override
  String get settingsCommitAuthorshipSection => '작성자';

  @override
  String get settingsCommitAuthorshipYoursLabel => '직접 시작한 작업';

  @override
  String get settingsCommitAuthorshipYoursBody =>
      '포지가 로그인용으로 확인한 이메일 아래에서 나는 작성자이자 커미터가 됩니다. 에이전트와의 채팅, 직접 시작한 파이프라인, 편집기에서 만든 커밋이 여기에 해당합니다.';

  @override
  String get settingsCommitAuthorshipBotLabel => '자동 실행';

  @override
  String get settingsCommitAuthorshipBotBody =>
      '일정 또는 웹훅으로 시작된 실행은 봇으로 커밋되며, 서명되지 않습니다.';

  @override
  String get settingsCommitAuthorshipSignInNote =>
      '워크스페이스에서 포지에 로그인하기 전까지는 그곳에서의 내 실행이 봇으로 커밋됩니다.';

  @override
  String get settingsCoauthorCreditTitle => 'Control Center를 공동 작성자로 표시';

  @override
  String get settingsCoauthorCreditDescription =>
      '내 커밋에는 공동 작성자로 Control Center (@usectrl)가 표시되며, 내가 설정한 자동 실행에는 나의 이름이 표시됩니다. 끄면 두 줄 모두 추가되지 않습니다.';

  @override
  String get settingsCoauthorCreditWorkspaceOverride =>
      '이 워크스페이스의 설정이 개인 선택보다 우선합니다. 개인 설정은 저장되지만 여기에는 적용되지 않습니다.';

  @override
  String get settingsCoauthorCreditLoading => '기여자 표시 설정 불러오는 중…';

  @override
  String get settingsWorkspaceCoauthorCreditTitle => '공동 작성자 크레딧';

  @override
  String get settingsWorkspaceCoauthorCreditDescription =>
      '커밋에 공동 작성자 줄을 넣을지 여부입니다. 구성원이 직접 한 커밋에는 Control Center를, 그 커밋에 대해 자동 실행을 설정한 구성원에게는 그 구성원을 표시합니다. 여기서 선택하면 각 구성원의 개인 설정보다 우선합니다.';

  @override
  String get settingsWorkspaceCoauthorCreditInherit => '각 구성원의 개인 설정 사용';

  @override
  String get settingsWorkspaceCoauthorCreditAlways => '항상 공동 작성자 크레딧 추가';

  @override
  String get settingsWorkspaceCoauthorCreditNever => '공동 작성자 크레딧 추가 안 함';

  @override
  String get settingsCommitSigningSection => '검증된 커밋';

  @override
  String get settingsCommitSigningStatusOn => '서명 중';

  @override
  String get settingsCommitSigningStatusOff => '서명 안 함';

  @override
  String get settingsCommitSigningIntro =>
      '이 서버는 사용자 고유의 키로 커밋에 서명할 수 있어, GitHub와 GitLab에서 검증됨으로 표시됩니다. 키를 만들기 전까지는 아무것도 서명되지 않습니다.';

  @override
  String get settingsCommitSigningCreate => '서명 키 만들기';

  @override
  String get settingsCommitSigningCreated => '서명 키를 만들었습니다. 포지 계정에 추가하세요.';

  @override
  String get settingsCommitSigningPublicKeyLabel => '공개 키';

  @override
  String get settingsCommitSigningKeyCopied => '공개 키를 복사했습니다';

  @override
  String get settingsCommitSigningFingerprintLabel => '지문';

  @override
  String get settingsCommitSigningCreatedLabel => '생성일';

  @override
  String get settingsCommitSigningAddTitle => '포지 계정에 추가';

  @override
  String get settingsCommitSigningAddDescription =>
      '커밋은 워크스페이스에서 해당 포지에 로그인된 상태일 때만 검증됨으로 표시됩니다. 그래서 포지가 내 이메일을 보증합니다.';

  @override
  String get settingsCommitSigningGitHubSteps =>
      'Settings → SSH and GPG keys → New SSH key. Key type을 Signing Key로 설정하세요.';

  @override
  String get settingsCommitSigningGitLabSteps =>
      'Preferences → SSH Keys. Usage type을 Signing으로 설정하세요.';

  @override
  String get settingsCommitSigningBitbucketSteps =>
      'Bitbucket의 커밋은 서명되지 않습니다. 이 키를 Bitbucket 계정에 추가하지 마세요. 그곳의 SSH 키는 로그인에도 사용되기 때문입니다.';

  @override
  String get settingsCommitSigningUnsupported => '지원되지 않음';

  @override
  String get settingsCommitSigningTrustTitle => '신뢰하게 되는 것';

  @override
  String get settingsCommitSigningTrustPrivate => '개인 키는 이 서버를 벗어나지 않습니다.';

  @override
  String get settingsCommitSigningTrustControl =>
      '키가 포지 계정에 있는 동안, 이 서버를 관리하는 사람은 누구나 나로서 커밋에 서명할 수 있습니다.';

  @override
  String get settingsCommitSigningTrustVerified =>
      'GitHub에서는 이미 검증됨으로 표시된 커밋이 키를 삭제한 뒤에도 검증된 상태로 남습니다.';

  @override
  String get settingsCommitSigningDelete => '키 삭제';

  @override
  String get settingsCommitSigningDeleteTitle => '서명 키를 삭제할까요?';

  @override
  String get settingsCommitSigningDeleteBody =>
      '앞으로 내 커밋은 서명되지 않습니다. 키는 포지에서 직접 삭제할 때까지 포지 계정에 남아 있습니다.';

  @override
  String get settingsCommitSigningDeleted => '서명 키를 삭제했습니다';

  @override
  String settingsCommitSigningLoadFailed(String error) {
    return '서명 키를 불러올 수 없습니다: $error';
  }

  @override
  String get accountProfileTitle => '프로필';

  @override
  String get accountProfileDescription =>
      '모든 워크스페이스에서의 나, 그리고 내 코드 호스팅, 티켓팅, 캘린더, 채팅 계정입니다.';

  @override
  String get accountSectionTitle => '계정';

  @override
  String get accountSectionDescription =>
      '사용자 이름과 이름은 모든 워크스페이스에 그대로 적용됩니다. 워크스페이스마다 다른 이름이나 이메일을 표시할 수 있으며, 이는 워크스페이스 → 프로필 및 신원에서 설정합니다.';

  @override
  String accountLoadFailed(String error) {
    return '프로필을 불러올 수 없습니다: $error';
  }

  @override
  String get accountDisplayNameHint => '메시지와 리뷰에 표시되는 이름입니다.';

  @override
  String get accountDisplayNameRequired => '표시 이름을 입력하세요.';

  @override
  String get accountFieldCannotBeCleared => '변경은 가능하지만 삭제할 수는 없습니다.';

  @override
  String get accountAvatarLabel => '사진';

  @override
  String get accountAvatarHint => '정사각형 이미지 링크이며 https://로 시작합니다.';

  @override
  String get accountAvatarInvalid => 'https://로 시작하는 링크를 사용하세요.';

  @override
  String get usernameLabel => '사용자 이름';

  @override
  String get usernameRule =>
      '소문자 영문자, 숫자, 점, 대시, 밑줄을 조합한 2~32자입니다. 사람들은 이 이름으로 나를 멘션합니다.';

  @override
  String get usernameAvailable => '사용 가능합니다.';

  @override
  String usernameAvailableAs(String username) {
    return '사용 가능합니다. $username(으)로 저장됩니다.';
  }

  @override
  String get usernameInvalid =>
      '소문자 영문자, 숫자, “.”, “_”, “-”를 조합해 2~32자로 입력하세요. 시작과 끝은 영문자 또는 숫자여야 합니다.';

  @override
  String get usernameReserved => '이 사용자 이름은 예약되어 있습니다.';

  @override
  String get usernameTaken => '이미 사용 중인 사용자 이름입니다.';

  @override
  String get usernameCheckFailed =>
      '지금은 이 이름을 확인할 수 없습니다. 그래도 저장할 수 있으며, 최종 판단은 서버가 합니다.';

  @override
  String get linkedAccountsTitle => '연결된 계정';

  @override
  String get linkedAccountsIdentityProvider => 'ID 공급자';

  @override
  String get linkedAccountStatusNeedsSignIn => '로그인 필요';

  @override
  String get linkedAccountStatusPaused => '일시 중지됨';

  @override
  String get linkedAccountStatusUnreachable => '연결할 수 없음';

  @override
  String get ssoIdentityDescription =>
      '계정이 로그인하는 ID 제공자입니다. 이 서버를 운영하는 사람이 관리합니다.';

  @override
  String get settingsAccountsDescription =>
      '본인이 직접 연결하는 계정입니다. Control Center는 이 계정으로 본인을 대신해 작업하며, 변경 사항은 본인에게만 적용됩니다.';

  @override
  String get accountReachServer => '이 서버의 모든 워크스페이스에서 사용됩니다.';

  @override
  String accountReachWorkspace(String workspace) {
    return '$workspace에서만 사용됩니다.';
  }

  @override
  String forgeReachGitHubOwnApp(String workspace) {
    return 'GitHub는 자체 로그인 앱을 가진 $workspace에서만 사용됩니다. GitLab과 Bitbucket은 이 서버의 모든 워크스페이스에서 사용됩니다.';
  }

  @override
  String get yourAccountLabel => '내 계정';

  @override
  String yourAccountEntry(String provider, String detail) {
    return '$provider: $detail';
  }

  @override
  String yourAccountLineSemantics(String status) {
    return '내 계정: $status. 나 → 프로필을 엽니다.';
  }

  @override
  String get yourForgeAccountNone => '연결된 코드 호스팅 계정이 없습니다';

  @override
  String yourAccountNotConnected(String provider) {
    return '연결된 $provider 계정이 없습니다';
  }

  @override
  String yourChatAccountNotLinked(String provider) {
    return '$provider 계정이 연결되지 않았습니다';
  }

  @override
  String get demoUnavailableAccount =>
      '데모에서는 임시 게스트로 이용 중이므로 변경할 계정이 없습니다. 사용자 이름, 프로필, 연결된 계정이 없습니다.';

  @override
  String get onboardingStepYou => '나';

  @override
  String get onboardingYouTitle => '사용자 이름 선택';

  @override
  String get onboardingYouSubtitle =>
      '사용자 이름은 사람들이 나를 멘션하는 방법이며, 내 작업에 표시되는 라벨이기도 합니다. 사용자 이름과 표시 이름은 나중에 설정 → 나 → 프로필에서 바꿀 수 있습니다.';

  @override
  String get onboardingWorkspaceSubtitle =>
      '첫 워크스페이스의 이름을 정하세요: 프로젝트, 팀 또는 이니셔티브. 지금 로고를 추가할 수 있고, 저장소는 나중에 설정 → 워크스페이스 → 리포지토리에서 연결할 수 있습니다.';

  @override
  String get onboardingSandboxSubtitle =>
      '에이전트는 샌드박스 안에서 실행되므로 컴퓨터의 나머지 부분에는 접근할 수 없습니다. 지금은 건너뛰고 나중에 설정 → 서버 → 샌드박스에서 켤 수 있습니다.';

  @override
  String get onboardingVoiceSubtitle =>
      '메시지를 받아쓰려면 음성 모델을 골라 설치하세요. 권장 모델인 Parakeet TDT v3는 빠르고 다국어를 지원하며 서버에서 실행됩니다. 지금은 건너뛰고 나중에 설정 → 서버 → 음성 및 미팅 모델에서 켤 수 있습니다.';

  @override
  String signInErrorAccountAlreadyBound(String provider) {
    return '이 $provider 계정은 이 서버의 다른 사용자에게 이미 연결되어 있습니다. 다른 $provider 계정으로 로그인하세요.';
  }

  @override
  String forgeTokenExpiresOn(String date) {
    return '토큰 만료: $date';
  }

  @override
  String forgeTokenExpiredOn(String date) {
    return '토큰이 $date에 만료되었습니다. 계속 사용하려면 새 토큰을 붙여넣으세요.';
  }

  @override
  String personTokenUnreachable(String forge) {
    return '토큰을 확인하려고 $forge에 연결할 수 없습니다. 잠시 후 다시 시도하세요.';
  }

  @override
  String personTokenRejected(String forge) {
    return '$forge가 이 토큰을 허용하지 않습니다. 전체를 복사했는지, 취소되지 않았는지 확인하세요.';
  }

  @override
  String personTokenWrongKind(String forge) {
    return '개인 토큰이 아닙니다. 프로젝트, 그룹, 워크스페이스, 봇 토큰이 아니라 내 $forge 계정의 개인 액세스 토큰을 붙여넣으세요.';
  }

  @override
  String personTokenNarrowScope(String scope) {
    return '이 토큰에는 $scope 스코프가 없습니다. 리뷰와 댓글 작성에 필요합니다. 해당 스코프가 포함된 토큰을 만드세요.';
  }

  @override
  String get personTokenExpired => '이 토큰은 만료되었습니다. 새 토큰을 만들어 여기에 붙여넣으세요.';

  @override
  String get settingsCommitSigningTrustAgents =>
      '내가 시작한 에이전트는 작업하는 어떤 리포지토리에서든 나로 서명된 커밋을 만들 수 있습니다. 여기서 키를 삭제하면 즉시 중단됩니다. 이미 진행 중인 실행은 더 이상 아무것도 서명하지 않습니다.';

  @override
  String connectRotateKeyFailed(String error) {
    return '키가 교체되지 않았으며 아무것도 변경되지 않았습니다: $error 다시 시도하세요.';
  }

  @override
  String get noWorkspaceInviteTitle => '아직 워크스페이스에 속해 있지 않습니다';

  @override
  String get noWorkspaceInviteBody =>
      '워크스페이스 관리자가 초대하거나 서버 소유자가 워크스페이스를 만들어 줄 수 있습니다. 추가되면 바로 여기에 열립니다.';

  @override
  String noWorkspaceSignedInAs(String name) {
    return '$name(으)로 로그인됨';
  }

  @override
  String get noWorkspaceCheckAgain => '다시 확인';

  @override
  String get noWorkspaceSignOut => '로그아웃';

  @override
  String get workspaceCreateOwnerOnly =>
      '워크스페이스는 서버 소유자만 만들 수 있습니다. 소유자에게 만들어 달라고 요청하거나 워크스페이스 관리자에게 초대를 요청하세요.';

  @override
  String repoLinkNoWorkspaceToAddTo(String repo) {
    return '$repo는 내 워크스페이스 어디에도 없고, 추가할 워크스페이스에도 속해 있지 않습니다. 워크스페이스 관리자에게 초대를 요청하세요.';
  }

  @override
  String get serverOwnerOnly => '서버 소유자만 이 작업을 할 수 있습니다';

  @override
  String get ideCodeServerOwnerOnlyHint =>
      '전체 편집기는 서버 자체의 머신에서 실행되므로 서버 소유자만 열 수 있습니다. 탐색기에서 파일을 열고 편집할 수는 있습니다.';

  @override
  String get terminalSandboxedBadge => '샌드박스';

  @override
  String get terminalSandboxedHint =>
      '이 워크스페이스의 폴더 안에 있는 샌드박스에서 실행되므로, 일부 호스트 도구와 경로는 여기서 사용할 수 없습니다.';

  @override
  String get terminalHostShellOwnerOnly =>
      '호스트 셸은 샌드박스 없이 서버에서 실행되므로 서버 소유자만 열 수 있습니다. 일반 터미널은 샌드박스에서 실행됩니다.';

  @override
  String get terminalOutsideWorkspace => '터미널은 이 워크스페이스의 폴더 안에서만 열 수 있습니다.';

  @override
  String get environmentHostOwnerOnly =>
      '서버 호스트에서 실행되는 환경은 서버 소유자만 저장하거나 승인할 수 있습니다. 워크스페이스 관리자는 리그에서 실행되는 환경을 사용할 수 있습니다.';

  @override
  String get settingsCommitsNoHooks =>
      '앱의 편집기에서 만든 커밋은 git commit --no-verify를 사용할 때처럼 리포지토리의 Git 훅을 실행하지 않습니다. 서버는 에이전트와 풀 리퀘스트가 변경할 수 있는 트리에서, 자체 호스트의 Git을 실행합니다.';

  @override
  String get mcpTokenDescription =>
      'MCP 클라이언트는 모든 요청에 이 토큰을 Authorization: Bearer 헤더로 보냅니다. 서버는 처음 시작할 때 토큰을 만듭니다. 교체할 수는 있지만 삭제할 수는 없습니다.';

  @override
  String get mcpShowToken => '토큰 표시';

  @override
  String get mcpHideToken => '토큰 숨기기';

  @override
  String get mcpRotateToken => '토큰 교체';

  @override
  String get mcpRotateTokenTitle => 'MCP 토큰을 교체할까요?';

  @override
  String get mcpRotateTokenBody =>
      '서버는 즉시 새 토큰으로 전환합니다. 현재 토큰을 사용하는 모든 MCP 클라이언트는 새 토큰을 전달받을 때까지 거부됩니다.';

  @override
  String get mcpTokenRotated => '토큰을 교체했습니다. MCP 클라이언트에 새 토큰을 전달하세요.';

  @override
  String get mcpOwnerOnlyTitle => 'MCP 엔드포인트는 서버 소유자용입니다';

  @override
  String get mcpOwnerOnlyBody =>
      '이 토큰은 이 서버의 모든 도구를 열 수 있으므로, 보거나 교체하거나 엔드포인트를 시작·중지할 수 있는 사람은 서버 소유자뿐입니다.';

  @override
  String get activityRotatedMcpToken => 'MCP 토큰을 교체했습니다';

  @override
  String get connectRotateKeyRetireFailedTitle => 'Connect가 이전 키를 폐기하지 못했습니다';

  @override
  String get connectRotateKeyForceBody =>
      '아무것도 변경되지 않았습니다. 그래도 교체하면 이 서버는 새 키를 받지만, 이전 ID는 해당 로그인이 만료될 때까지 그 Connect에서 계속 사용할 수 있습니다.';

  @override
  String get connectRotateKeyAnyway => '그래도 교체';

  @override
  String get settingsAuditLog => '감사 로그';

  @override
  String get settingsAuditLogDescription =>
      '서버와 관리하는 모든 워크스페이스에서 누가 무엇을 어디서 변경했고 어떻게 끝났는지 보여줍니다. 서버 작업은 인수 이름만 기록하고 값은 기록하지 않습니다.';

  @override
  String get auditLogNoAccessTitle => '관리자만 사용 가능';

  @override
  String get auditLogNoAccess =>
      '감사 로그는 서버와 관리하는 워크스페이스를 대상으로 합니다. 관리하는 워크스페이스가 없으므로 표시할 내용이 없습니다.';

  @override
  String get auditLogSourceServer => '서버';

  @override
  String get auditLogSourceWorkspace => '워크스페이스';

  @override
  String get auditLogAddFilter => '필터';

  @override
  String get auditLogFilterOptionsHint => '필터…';

  @override
  String get auditLogFilterActor => '실행자';

  @override
  String get auditLogFilterSource => '워크스페이스';

  @override
  String get auditLogFilterOutcome => '결과';

  @override
  String get auditLogFilterTime => '시간';

  @override
  String auditLogFilterChip(String category, String values) {
    return '$category: $values';
  }

  @override
  String auditLogFilterChipMore(String values, int count) {
    return '$values +$count';
  }

  @override
  String get auditLogOutcomeOk => '성공';

  @override
  String get auditLogOutcomeDenied => '거부됨';

  @override
  String get auditLogOutcomeFailed => '실패';

  @override
  String get auditLogTimeAtOrAfter => '이후 (포함)';

  @override
  String get auditLogTimeAfter => '이후';

  @override
  String get auditLogTimeBefore => '이전';

  @override
  String get auditLogTimeAtOrBefore => '이전 (포함)';

  @override
  String auditLogTimeChip(String operator, String time) {
    return '시간 $operator $time';
  }

  @override
  String get auditLogTimePresetHour => '1시간 전';

  @override
  String get auditLogTimePresetDay => '24시간 전';

  @override
  String get auditLogTimePresetWeek => '7일 전';

  @override
  String get auditLogTimePresetMonth => '30일 전';

  @override
  String get auditLogTimeExact => '정확한 시간';

  @override
  String get auditLogTimeInvalid => 'YYYY-MM-DD 형식으로 입력하세요. HH:MM은 선택 사항입니다.';

  @override
  String get auditLogTimeAdd => '추가';

  @override
  String repoAccessReplacedTitle(String repo) {
    return '$repo가 이제 다른 리포지토리를 가리킵니다';
  }

  @override
  String repoAccessReplacedBody(String forge) {
    return '이 경로는 이제 $forge의 다른 리포지토리를 가리킵니다. 계속 사용하려면 다시 연결하세요.';
  }

  @override
  String get repoRelink => '다시 연결';

  @override
  String repoRelinked(String repo) {
    return '$repo을(를) 다시 연결했습니다.';
  }

  @override
  String get repoCodeRepoReplaced =>
      '이 경로는 이제 다른 리포지토리를 가리킵니다. 사용하려면 워크스페이스 관리자가 다시 연결해야 합니다.';

  @override
  String repoCodeForgeCannotRead(String forge) {
    return '내 $forge 계정으로는 이 리포지토리를 읽을 수 없습니다.';
  }

  @override
  String repoCodeForgeUnconfirmed(String forge) {
    return '$forge 접근 권한을 확인할 수 없습니다. 다시 시도하세요.';
  }

  @override
  String get repoCodeForgeCannotReadUnnamed => '내 포지 계정으로는 이 리포지토리를 읽을 수 없습니다.';

  @override
  String get repoCodeForgeUnconfirmedUnnamed =>
      '포지 접근 권한을 확인할 수 없습니다. 다시 시도하세요.';

  @override
  String get repoPathHostPath => '이 워크스페이스의 저장소 밖에 있는 폴더는 서버 소유자만 연결할 수 있습니다.';

  @override
  String get repoPathMissing => '서버에 해당 경로가 없습니다.';

  @override
  String get repoPathDataDir => '리포지토리는 서버의 데이터 폴더를 가리킬 수 없습니다.';

  @override
  String get repoPathWorkspaceRoot => '리포지토리는 워크스페이스 자체의 폴더일 수 없습니다.';

  @override
  String get repoPathOriginMismatch => '해당 폴더의 origin은 다른 리포지토리입니다.';

  @override
  String repoGrantNeedsSignIn(String forge) {
    return '저장했습니다. 이 리포지토리를 열려면 구성원이 $forge에 로그인해야 합니다.';
  }

  @override
  String repoGrantCannotRead(String forge) {
    return '저장했습니다. 구성원의 $forge 계정으로는 아직 이 리포지토리를 읽을 수 없어 구성원에게 표시되지 않습니다.';
  }

  @override
  String repoGrantUnconfirmed(String forge) {
    return '저장했습니다. 지금은 구성원의 $forge 접근 권한을 확인할 수 없습니다.';
  }

  @override
  String repoLinkAskOwnerToAdd(String repo) {
    return '$repo는 내 워크스페이스 어디에도 연결되어 있지 않습니다. 서버 소유자에게 추가를 요청하세요.';
  }

  @override
  String get reposEmptyAskOwner => '리포지토리는 서버 소유자가 서버의 폴더에서 추가합니다.';

  @override
  String get accountEmailUnconfirmedHint =>
      '이 주소는 나만 입력했습니다. 서버 소유자가 확인하기 전까지 싱글 사인온이 이 주소와 일치하지 않습니다.';

  @override
  String get settingsServerPeople => '사용자';

  @override
  String get settingsServerPeopleDescription =>
      '이 서버에 계정이 있는 모든 사람과 이메일 주소의 확인 여부입니다.';

  @override
  String get serverPeopleLabel => '계정';

  @override
  String get serverPeopleOwnerOnly =>
      '모든 사람의 계정을 보고 이메일 주소를 확인할 수 있는 사람은 서버 소유자뿐입니다.';

  @override
  String get serverPeopleEmailNotConfirmed => '이메일 미확인';

  @override
  String get serverPeopleConfirmEmail => '이메일 확인';

  @override
  String serverPeopleConfirmEmailBody(String email, String name) {
    return '$email이(가) $name의 주소가 맞는지 확인할까요? 싱글 사인온은 이 주소를 해당 계정과 일치시킵니다.';
  }

  @override
  String serverPeopleEmailConfirmed(String email) {
    return '$email을(를) 확인했습니다.';
  }

  @override
  String get runSandboxUnavailableTitle => '에이전트에는 이 서버의 샌드박스가 필요합니다';

  @override
  String get runSandboxUnavailable =>
      '이 서버에는 샌드박스가 없으므로 서버 소유자만 여기서 에이전트를 실행할 수 있습니다. 소유자는 샌드박스를 설치하거나 모든 사용자에 대해 샌드박스를 끌 수 있습니다.';

  @override
  String get repoPathIssueHostPath =>
      '이 폴더는 워크스페이스의 저장소 밖에 있습니다. 이 서버가 이 폴더를 사용해도 되는지 확인하세요.';

  @override
  String get repoPathIssueHostPathAskOwner =>
      '이 폴더는 워크스페이스의 저장소 밖에 있습니다. 서버 소유자만 확인할 수 있습니다.';

  @override
  String get repoPathIssueMissing =>
      '서버의 이 경로에는 더 이상 아무것도 없습니다. 이 리포지토리를 삭제하고 현재 폴더에서 다시 추가하세요.';

  @override
  String get repoPathIssueUnusable =>
      '이 폴더는 리포지토리로 사용할 수 없습니다. 삭제하고 다른 폴더에서 리포지토리를 추가하세요.';

  @override
  String get repoPathConfirm => '확인';

  @override
  String get repoPathConfirmAll => '모두 확인';

  @override
  String repoPathConfirmAllTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '폴더 $count개가 워크스페이스의 저장소 밖에 있습니다',
      one: '폴더 1개가 워크스페이스의 저장소 밖에 있습니다',
    );
    return '$_temp0';
  }

  @override
  String get repoPathConfirmAllBody =>
      '이 서버가 이 폴더들을 사용해도 되는지 확인하세요. 각 리포지토리는 내 접근 권한으로 다시 검사됩니다.';

  @override
  String repoCodeNeedsSignIn(String provider) {
    return '이 리포지토리의 코드를 보려면 $provider에 로그인하세요.';
  }

  @override
  String get repoCodeSignIn => '로그인';

  @override
  String get ideContentSearchFailed => '파일에서 검색할 수 없습니다';

  @override
  String get ideWorktreeFileUnavailable => '이 파일은 이 워크트리에서 사용할 수 없습니다.';

  @override
  String get ideChangesLoadFailed => '변경 사항을 불러올 수 없습니다';

  @override
  String repoCodeRepoReplacedOn(String forge) {
    return '이 경로는 이제 $forge의 다른 리포지토리를 가리킵니다. 사용하려면 워크스페이스 관리자가 다시 연결해야 합니다.';
  }

  @override
  String get backupRestoreServerOwnerOnly =>
      '백업 복원은 서버 소유자만 할 수 있습니다. 다운로드는 계속 가능합니다.';

  @override
  String get terminalReadOnlyBadge => '읽기 전용';

  @override
  String get terminalReadOnlyHint =>
      '이 터미널을 볼 수는 있습니다. 입력, 크기 조정, 중지에는 이 대화의 모든 리포지토리에 대한 쓰기 권한이 필요합니다.';

  @override
  String get environmentOperateNeedsWrite =>
      '이 환경을 볼 수는 있습니다. 시작, 중지, 재시작에는 이 대화의 모든 리포지토리에 대한 쓰기 권한이 필요합니다.';

  @override
  String get environmentHostApprovalOwner => '이 서버에서 실행됩니다. 시작하려면 승인하세요.';

  @override
  String get environmentHostApprovalMember =>
      '이 서버에서 실행됩니다. 시작하려면 서버 소유자가 승인해야 합니다.';

  @override
  String get environmentHostApprove => '승인';

  @override
  String get environmentHostApproveNeedsAdmin =>
      '워크스페이스 관리자로서 승인하세요. 비밀 값은 관리자 사본에만 표시되며, 승인하면 값이 다시 저장됩니다.';

  @override
  String get environmentHostUnapproved =>
      '서버 소유자가 아직 이 환경을 승인하지 않아서 이 서버에서 실행할 수 없습니다.';

  @override
  String get environmentHostUnapprovedOwner =>
      '아직 이 환경을 승인하지 않았습니다. 이 서버에서 실행되므로 정의를 승인하면 시작됩니다.';

  @override
  String get environmentHostApprovalReview => '검토 후 승인';

  @override
  String spaceAccessNeedsSignIn(String provider) {
    return '이 스페이스를 열려면 $provider에 로그인하세요.';
  }

  @override
  String spaceAccessForgeCannotRead(String forge) {
    return '내 $forge 계정으로는 이 스페이스가 사용하는 리포지토리 중 하나를 읽을 수 없습니다.';
  }

  @override
  String get spaceAccessForgeCannotReadUnnamed =>
      '내 포지 계정으로는 이 스페이스가 사용하는 리포지토리 중 하나를 읽을 수 없습니다.';

  @override
  String get spaceAccessNoGrant =>
      '이 스페이스가 사용하는 리포지토리 중 하나에 대한 읽기 권한이 없습니다. 워크스페이스 관리자가 부여할 수 있습니다.';

  @override
  String get spaceAccessFailed => '이 스페이스를 열지 못했습니다.';

  @override
  String get contextExplorerRefused => '이 세션에서는 컨텍스트 내역을 사용할 수 없습니다.';

  @override
  String get repoLinkForgeRemoteRequired =>
      '연결된 리포지토리에는 소유자와 리포지토리 이름이 모두 필요합니다.';

  @override
  String get repoCodeNoReadGrant =>
      '이 리포지토리에 대한 읽기 권한이 없습니다. 워크스페이스 관리자가 권한을 부여할 수 있습니다.';

  @override
  String get repoCodeNoWriteGrant =>
      '이 리포지토리는 읽을 수 있지만 변경할 수는 없습니다. 워크스페이스 관리자가 쓰기 권한을 부여할 수 있습니다.';

  @override
  String get repoCodeNoReviewGrant =>
      '이 리포지토리는 읽을 수 있지만 검토할 수는 없습니다. 워크스페이스 관리자가 검토 권한을 부여할 수 있습니다.';

  @override
  String get rigWatchOnlyBadge => '보기 전용';

  @override
  String get rigWatchOnlyHint =>
      '이 머신은 볼 수 있습니다. 조작, 포트 전달, 붙여넣기, 파일 놓기에는 이 스페이스의 모든 리포지토리에 대한 쓰기 권한이 필요합니다.';

  @override
  String get rigStartNeedsWrite =>
      '여기서 머신을 시작하려면 이 스페이스의 모든 리포지토리에 대한 쓰기 권한이 필요합니다. 워크스페이스 관리자가 권한을 부여할 수 있습니다.';

  @override
  String get rigViewRefused => '이 머신은 볼 수 없습니다. 읽기 권한이 없는 스페이스에 속해 있습니다.';

  @override
  String get rigPortsWatchOnly =>
      '이 포트를 변경하려면 이 스페이스의 모든 리포지토리에 대한 쓰기 권한이 필요합니다.';

  @override
  String get rigHolderOnly =>
      '이 머신은 특정 사용자를 위해 열린 것으로, 그 사람만 조작할 수 있습니다. 이 머신은 그 사람 본인의 로그인을 사용합니다.';

  @override
  String get rigHolderOnlyHint =>
      '이 머신은 볼 수 있습니다. 특정 사용자를 위해 열린 머신이며 그 사람의 로그인을 사용하므로, 조작, 포트 전달, 붙여넣기, 파일 놓기는 그 사람만 할 수 있습니다.';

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
  String get refusalImportMissingSource =>
      '서버의 해당 경로에 파일이 없습니다. 아무것도 바뀌지 않았습니다.';

  @override
  String get refusalImportDamaged => '해당 파일이 손상되어 복원할 수 없습니다. 아무것도 바뀌지 않았습니다.';

  @override
  String get refusalImportChecksumMismatch =>
      '해당 파일이 백업에 기록된 체크섬과 일치하지 않습니다. 변경되었거나 손상되었을 수 있습니다. 아무것도 바뀌지 않았습니다.';

  @override
  String get refusalImportNewerSchema =>
      '해당 파일은 더 최신 버전의 서버에서 작성되었습니다. 복원하려면 서버를 업데이트하세요. 아무것도 바뀌지 않았습니다.';

  @override
  String get refusalImportForeignFile =>
      '해당 파일은 워크스페이스 데이터베이스가 아닙니다. 아무것도 바뀌지 않았습니다.';

  @override
  String get refusalImportSchemaMismatch =>
      '해당 파일을 이 서버의 형식으로 변환할 수 없습니다. 아무것도 바뀌지 않았습니다.';

  @override
  String get refusalImportRouteConflict =>
      '해당 파일에는 이 서버의 다른 워크스페이스에 속한 링크가 들어 있습니다. 복원하면 그 링크를 빼앗게 됩니다. 아무것도 바뀌지 않았습니다.';

  @override
  String get workspaceReadOnlyBannerTitle => '이 워크스페이스는 읽기 전용입니다';

  @override
  String get workspaceReadOnlyBannerBody =>
      '데이터가 무결성 검사에 실패해 변경 사항을 저장할 수 없습니다. 모든 내용은 계속 볼 수 있습니다. 서버 소유자가 백업에서 복원할 수 있습니다.';

  @override
  String get workspaceReadOnlyBannerOwnerBody =>
      '데이터가 무결성 검사에 실패해 변경 사항을 저장할 수 없습니다. 모든 내용은 계속 볼 수 있습니다. 백업에서 복원하면 다시 편집할 수 있습니다.';

  @override
  String get workspaceReadOnlyBannerAction => '백업 열기';

  @override
  String get serverNoticesLabel => '확인이 필요합니다';

  @override
  String get serverNoticeReadOnlyStatus => '읽기 전용';

  @override
  String serverNoticeSince(String time) {
    return '$time부터';
  }

  @override
  String get serverNoticeReadOnlyBody =>
      '데이터베이스가 무결성 검사에 실패해 읽기만 가능하며 모든 변경을 거부합니다. 아래 목록에서 백업으로 복원하세요. 복원하기 전까지 마지막 정상 사본이 보관됩니다.';

  @override
  String get serverNoticeDetails => '세부정보';

  @override
  String get backupSnapshotUnverified => '확인되지 않음';

  @override
  String get backupSnapshotUnverifiedNote =>
      '이 스냅샷은 검증할 수 없습니다. 완료되지 않았거나 체크섬을 기록하기 전에 만들어졌기 때문에 설치 전체를 복원할 수 없습니다. 다만 여기에 담긴 워크스페이스 파일은 하나씩 복원할 수 있습니다.';

  @override
  String get backupSnapshotLastGoodCopy => '마지막 정상 사본';

  @override
  String get backupSnapshotLastGoodCopyNote =>
      '손상된 워크스페이스의 마지막 정상 사본이므로 보관됩니다. 해당 워크스페이스를 복원하기 전까지 정리 작업에서 제외됩니다.';

  @override
  String get backupDeleteLastGoodCopyDescription =>
      '손상된 워크스페이스의 마지막 정상 사본입니다. 삭제하면 이 워크스페이스를 복원할 수 있는 수단이 남지 않습니다.';

  @override
  String backupRestoreHeldBack(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '권한 $count개를 검토를 위해 보류했습니다. 이 페이지 상단에 나열되어 있습니다.',
      one: '권한 1개를 검토를 위해 보류했습니다. 이 페이지 상단에 나열되어 있습니다.',
    );
    return '$_temp0';
  }

  @override
  String get importHoldsLabel => '복원된 사본에서 보류됨';

  @override
  String get importHoldsExplainer =>
      '복원된 사본은 그 자체로 이 서버에서 아무 권한도 부여할 수 없습니다. 파일에 들어 있던 권한은 다음과 같습니다. 승인하면 권한이 다시 부여되고, 거부하면 삭제됩니다.';

  @override
  String importHoldPolicyAllow(String action) {
    return '에이전트는 사람의 승인 없이 다음을 할 수 있습니다: $action';
  }

  @override
  String importHoldPolicyPrompt(String action) {
    return '사람이 승인하면 에이전트가 다음을 할 수 있습니다: $action';
  }

  @override
  String importHoldCommand(String command) {
    return '$command(으)로 시작하는 명령 실행';
  }

  @override
  String get importHoldScopeWorkspace => '이 워크스페이스 전체';

  @override
  String importHoldScopeSpace(String space) {
    return '스페이스 $space에서';
  }

  @override
  String importHoldScopeAgent(String agent) {
    return '에이전트 $agent의 경우';
  }

  @override
  String importHoldSandboxExec(String path) {
    return '샌드박스가 $path을(를) 실행할 수 있음';
  }

  @override
  String importHoldRepoWrite(String person, String repo) {
    return '$person이(가) $repo을(를) 변경할 수 있음';
  }

  @override
  String importHoldRepoReview(String person, String repo) {
    return '$person이(가) $repo의 풀 리퀘스트를 검토할 수 있음';
  }

  @override
  String importHoldRepoOther(String person, String repo, String level) {
    return '$person이(가) $repo에 대해 $level 액세스 권한을 얻음';
  }

  @override
  String importHoldMemberRole(String person, String role) {
    return '$person이(가) $role 역할을 얻음';
  }

  @override
  String importHoldInvite(String role) {
    return '$role 역할로 가입하는 미사용 초대';
  }

  @override
  String importHoldInviteWithRepos(int count, String role) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$role 역할로 가입하고 리포지토리 $count개에 검토 또는 쓰기 액세스 권한을 주는 미사용 초대',
      one: '$role 역할로 가입하고 리포지토리 1개에 검토 또는 쓰기 액세스 권한을 주는 미사용 초대',
    );
    return '$_temp0';
  }

  @override
  String get importHoldUnknown => '이 버전의 앱이 설명할 수 없는 권한';

  @override
  String importHoldRestoredAt(String time) {
    return '$time에 복원됨';
  }

  @override
  String get importHoldAccept => '승인';

  @override
  String get importHoldDismiss => '거부';

  @override
  String get importHoldAcceptTitle => '이 권한을 부여할까요?';

  @override
  String importHoldAcceptBody(String permission) {
    return '$permission\n\n승인하면 이 권한이 서버에 즉시 부여됩니다.';
  }

  @override
  String get importHoldAccepted => '권한을 부여했습니다.';

  @override
  String get importHoldNotApplied =>
      '아무것도 부여되지 않았습니다. 대상이 된 구성원이나 리포지토리가 더 이상 이 워크스페이스에 없습니다.';

  @override
  String get mcpWorkspaceServers => '워크스페이스 MCP 서버';

  @override
  String get mcpWorkspaceServersDescription =>
      '이 워크스페이스의 모든 에이전트 실행은 이 서버들의 도구를 사용합니다. Claude Code와 내장 하네스 모두 해당됩니다. Control Center가 각 서버에 연결해 도구를 그대로 전달합니다.';

  @override
  String get mcpWorkspaceServersAdminsOnly =>
      '워크스페이스 관리자만 이 워크스페이스의 MCP 서버를 보고 변경할 수 있습니다.';

  @override
  String get mcpWorkspaceServersUnavailable =>
      '연결된 서버에서는 워크스페이스 MCP 서버를 사용할 수 없습니다.';

  @override
  String get mcpWorkspaceServersEmpty => '아직 워크스페이스 MCP 서버가 없습니다';

  @override
  String get mcpWorkspaceServersEmptyDescription =>
      '서버를 추가하면 이 워크스페이스의 모든 에이전트 실행에 해당 도구가 제공됩니다.';

  @override
  String get mcpAddServer => '서버 추가';

  @override
  String get mcpStatusAwaitingApproval => '승인 대기 중';

  @override
  String get mcpPublicAddressesOnly => '공용 주소만 허용';

  @override
  String get mcpApproveServer => '승인';

  @override
  String get mcpApprovalStdioOwner =>
      '이 서버는 서버 호스트에서 서버 사용자 권한으로 명령을 실행합니다. 승인하기 전까지 시작되지 않습니다.';

  @override
  String get mcpApprovalStdioMember =>
      '이 서버는 서버 호스트에서 명령을 실행하므로 서버 소유자가 승인하기 전까지 시작되지 않습니다.';

  @override
  String get mcpApprovalRemoteOwner =>
      '이 서버는 공용 주소에만 접근할 수 있습니다. 승인하면 localhost나 로컬 네트워크 등 호스트의 사설 네트워크에도 접근할 수 있습니다.';

  @override
  String get mcpApprovalRemoteMember =>
      '서버 소유자가 승인하기 전까지 이 서버는 공용 주소에만 접근할 수 있습니다.';

  @override
  String get mcpServersSettingsSubtitle =>
      'Control Center의 내장 MCP 서버와, 이 워크스페이스의 에이전트 실행이 도구를 가져오는 MCP 서버입니다.';

  @override
  String get mcpPersonalServers => '내 MCP 서버';

  @override
  String get mcpPersonalServersDescription =>
      '이 서버는 나만 볼 수 있으며, 이 워크스페이스에서 시작한 에이전트 실행만 도구를 사용합니다.';

  @override
  String get mcpPersonalServersUnavailable => '연결된 서버에서는 내 MCP 서버를 사용할 수 없습니다.';

  @override
  String get mcpPersonalServersEmpty => '아직 내 MCP 서버가 없습니다';

  @override
  String get mcpPersonalServersEmptyDescription =>
      '서버를 추가하면 이 워크스페이스에서 시작한 에이전트 실행에 해당 도구가 제공됩니다.';

  @override
  String get mcpServerEditorPersonalOwner =>
      '이 워크스페이스에서 시작한 실행만 사용합니다. 서버 소유자로서 저장하면 이 서버가 승인됩니다.';

  @override
  String get mcpServerEditorPersonalMember =>
      '이 워크스페이스에서 시작한 실행만 사용합니다. 공용 주소에만 접근할 수 있습니다.';

  @override
  String get mcpServerSignInNeeded => '이 서버의 도구를 사용하려면 로그인하세요.';

  @override
  String get mcpServerSignIn => '로그인';

  @override
  String mcpServerSignInTitle(String name) {
    return '$name에 로그인';
  }

  @override
  String mcpServerSignInWrongCode(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '시도 $count회 남았습니다.',
    );
    return '브라우저에 표시된 코드가 아닙니다. $_temp0';
  }

  @override
  String get mcpServerSignInEnded =>
      '시간이 너무 오래 걸렸거나, 거부되었거나, 잘못된 코드를 너무 많이 입력했습니다. 다시 시작해서 새 로그인 페이지를 받으세요.';

  @override
  String get mcpServerSignInStartAgain => '다시 시작';

  @override
  String mcpServerSignedIn(String name) {
    return '$name에 로그인했습니다.';
  }

  @override
  String get mcpRemoveServer => '서버 제거';

  @override
  String mcpRemoveServerTitle(String name) {
    return '$name을(를) 제거할까요?';
  }

  @override
  String get mcpRemoveServerBody =>
      '에이전트 실행에서 이 서버의 도구를 더 이상 사용할 수 없게 되며, 저장된 비밀 값도 삭제됩니다.';

  @override
  String mcpServerEnabledToggle(String name) {
    return '$name 켜기 또는 끄기';
  }

  @override
  String get mcpServerEditorAddTitle => 'MCP 서버 추가';

  @override
  String mcpServerEditorEditTitle(String name) {
    return '$name 편집';
  }

  @override
  String get mcpServerNameHelper =>
      '영문자, 숫자, 하이픈, 밑줄을 사용할 수 있습니다. 에이전트는 이 이름으로 도구를 인식합니다.';

  @override
  String get mcpServerNameInvalid =>
      '영문자, 숫자, 하이픈, 밑줄을 최대 24자까지 사용하고, 영문자 또는 숫자로 시작하세요.';

  @override
  String get mcpServerNameTaken => '이 위치에 이미 같은 이름의 서버가 있습니다.';

  @override
  String get mcpServerTransportLabel => '전송 방식';

  @override
  String get mcpServerTransportStdio => '명령';

  @override
  String get mcpServerTransportHttp => 'HTTP';

  @override
  String get mcpServerTransportSse => 'SSE';

  @override
  String get mcpServerCommandLabel => '명령';

  @override
  String get mcpServerCommandRequired => '실행할 명령을 입력하세요.';

  @override
  String get mcpServerArgsLabel => '인수';

  @override
  String get mcpServerArgsHelper => '한 줄에 인수 하나씩 입력하세요.';

  @override
  String get mcpServerUrlLabel => 'URL';

  @override
  String get mcpServerUrlInvalid =>
      '사용자 이름, 비밀번호, #fragment가 없는 http 또는 https URL을 입력하세요.';

  @override
  String get mcpServerEnvLabel => '환경 변수';

  @override
  String get mcpServerHeadersLabel => '헤더';

  @override
  String get mcpServerOauthClientTitle => 'OAuth 클라이언트';

  @override
  String get mcpServerOauthClientDescription =>
      '사전에 등록된 클라이언트로만 로그인을 허용하는 서버에만 사용합니다. 비워 두면 Control Center가 직접 등록합니다.';

  @override
  String get mcpServerOauthClientSecretStored =>
      '시크릿이 저장되어 있습니다. 바꾸려면 새 값을 입력하세요.';

  @override
  String get mcpServerOauthClientInvalid =>
      '공백이 없는 클라이언트 ID를 입력하세요. 클라이언트 시크릿에는 클라이언트 ID가 필요합니다.';

  @override
  String get mcpServerRegistrationRefused =>
      '이 서버는 사전에 등록된 클라이언트로만 로그인을 허용합니다. 서버를 편집하고 OAuth 클라이언트 ID를 입력하세요.';

  @override
  String get mcpServerSecretsDescription => '값은 비밀 값으로 저장되며 다시 표시되지 않습니다.';

  @override
  String get mcpServerHeadersExample => '예: 베어러 토큰이 담긴 Authorization 헤더.';

  @override
  String get mcpServerEnvAdd => '변수 추가';

  @override
  String get mcpServerHeaderAdd => '헤더 추가';

  @override
  String get mcpServerSecretValueHint => '값';

  @override
  String get mcpServerSecretNewValueHint => '새 값';

  @override
  String get mcpServerSecretReplace => '값 바꾸기';

  @override
  String get mcpServerSecretUndo => '실행 취소';

  @override
  String get mcpServerSecretRemovedOnSave => '저장 시 제거됨';

  @override
  String mcpServerEnvNameInvalid(String name) {
    return '$name은(는) 올바른 변수 이름이 아닙니다. 영문자, 숫자, 밑줄만 사용하고 숫자로 시작하지 마세요.';
  }

  @override
  String mcpServerHeaderNameInvalid(String name) {
    return '$name은(는) 설정할 수 없습니다. 연결이 직접 관리하지 않는 올바른 헤더 이름을 사용하세요.';
  }

  @override
  String get mcpServerTransportDropsValues => '전송 방식을 바꾸면 저장된 값이 삭제됩니다.';

  @override
  String get mcpServerEnabledDescription =>
      '끄면 서버가 시작되지 않고 에이전트에 이 서버의 도구가 표시되지 않습니다.';

  @override
  String get mcpServerEditorStdioMember =>
      '서버 호스트에서 실행되므로 서버 소유자가 승인하기 전까지 시작되지 않습니다. 시작 방식을 바꾸면 다시 승인이 필요합니다.';

  @override
  String get mcpServerEditorRemoteMember =>
      '서버 소유자가 승인하기 전까지 공용 주소에만 접근할 수 있습니다. 연결 방식을 바꾸면 다시 승인이 필요합니다.';

  @override
  String get mcpServerEditorStdioOwner =>
      '서버 호스트에서 서버 사용자 권한으로 실행됩니다. 저장하면 승인됩니다.';

  @override
  String get mcpServerEditorRemoteOwner => '저장하면 호스트의 사설 네트워크에 접근하는 것도 승인됩니다.';

  @override
  String get mcpServerRefusedInvalid =>
      'Control Center가 이 서버를 저장하지 못했습니다. 설정을 확인하고 다시 시도하세요.';

  @override
  String get mcpServerNotFound => '이 서버는 더 이상 존재하지 않습니다. 누군가 제거했을 수 있습니다.';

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
  String get transcriptToolDenied => '거부됨';

  @override
  String get transcriptStatusRunningScript => '스크립트 실행 중…';

  @override
  String get scriptOriginLine => '에이전트가 실행 중인 스크립트에서 온 요청';

  @override
  String get scriptOriginShow => '스크립트 보기';

  @override
  String get codeModeTitle => '코드 모드';

  @override
  String get codeModeSubtitle =>
      '에이전트는 도구를 하나씩 호출하는 대신, 도구를 호출하는 짧은 스크립트를 작성할 수 있습니다.';

  @override
  String get codeModeUnavailable => '사용 불가';

  @override
  String codeModeUnavailableNote(String reason) {
    return '이 서버는 스크립트를 실행할 수 없으므로, 여기의 에이전트는 도구를 하나씩 호출합니다. 서버의 설명: $reason';
  }

  @override
  String get codeModeNoReason => '이유가 제공되지 않았습니다.';

  @override
  String get codeModeViewExecutions => '코드 실행 보기';

  @override
  String get codeModeLimitsLabel => '제한';

  @override
  String get codeModeLimitsSubtitle =>
      '스크립트 하나가 얼마나 오래, 얼마나 많은 작업을 할 수 있는지 정합니다. 기본값은 대부분의 워크스페이스에 적합합니다.';

  @override
  String get codeModeLimitsDisclosure => '제한 조정';

  @override
  String get codeModeLimitsAtDefaults => '기본값';

  @override
  String codeModeLimitsChangedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count개 변경됨',
      one: '1개 변경됨',
    );
    return '$_temp0';
  }

  @override
  String get codeModeLimitsUseDefaults => '기본값 사용';

  @override
  String get codeModeLimitWallClock => '스크립트당 시간';

  @override
  String get codeModeLimitWallClockHelp => '사람의 응답을 기다린 시간은 포함되지 않습니다.';

  @override
  String get codeModeLimitCpu => '프로세서 시간';

  @override
  String get codeModeLimitCpuHelp => '스크립트 자체가 계산하는 데 쓰는 시간입니다.';

  @override
  String get codeModeLimitHeap => '메모리';

  @override
  String get codeModeLimitHeapHelp => '스크립트가 실행되는 동안 사용할 수 있는 메모리입니다.';

  @override
  String get codeModeLimitNestedCalls => '스크립트당 도구 호출 수';

  @override
  String get codeModeLimitNestedCallsHelp =>
      '이 수를 넘는 호출은 거부되며, 스크립트에 이유가 전달됩니다.';

  @override
  String get codeModeLimitInFlight => '동시 호출 수';

  @override
  String get codeModeLimitInFlightHelp => '스크립트가 동시에 실행할 수 있는 호출 수입니다.';

  @override
  String get codeModeLimitOutputTokens => '에이전트가 읽는 출력';

  @override
  String get codeModeLimitOutputTokensHelp =>
      '긴 출력은 줄여지며, 나머지는 에이전트가 요청할 때 읽을 수 있습니다.';

  @override
  String codeModeLimitRange(String defaultValue, String min, String max) {
    return '기본값 $defaultValue. $min부터 $max까지.';
  }

  @override
  String codeModeLimitOutOfRange(String min, String max) {
    return '$min부터 $max까지의 정수를 입력하세요.';
  }

  @override
  String get codeModeSuffixSeconds => '초';

  @override
  String get codeModeSuffixMebibytes => 'MiB';

  @override
  String get codeModeSuffixCalls => '회';

  @override
  String get codeModeSuffixTokens => '토큰';

  @override
  String codeModeServerCap(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '이 서버는 모든 워크스페이스에서 한 번에 최대 스크립트 $count개를 실행합니다.',
      one: '이 서버는 모든 워크스페이스에서 한 번에 최대 스크립트 1개를 실행합니다.',
    );
    return '$_temp0';
  }

  @override
  String codeModeUnitMilliseconds(String value) {
    return '$value ms';
  }

  @override
  String codeModeUnitSeconds(String value) {
    return '$value초';
  }

  @override
  String codeModeUnitMinutesSeconds(String minutes, String seconds) {
    return '$minutes분 $seconds초';
  }

  @override
  String get codeModeRefusedLimitUnknown => '서버가 이 제한 중 하나를 알지 못합니다.';

  @override
  String get codeModeRefusedLimitOutOfRange =>
      '이 제한 중 하나가 서버에서 허용하는 범위를 벗어났습니다.';

  @override
  String get codeModeRefusedUnknownSetting => '서버가 이 설정을 인식하지 못했습니다.';

  @override
  String get runsPageTitle => '실행';

  @override
  String get runsPageSubtitle =>
      '워크스페이스의 모든 에이전트 실행을 최신순으로 보여줍니다. 어떤 모델로 실행되었는지, 어떻게 끝났는지, 로그를 확인할 수 있습니다.';

  @override
  String get runsFilterSpace => '스페이스';

  @override
  String get runsFilterConversation => '대화';

  @override
  String get runsFilterRole => '역할';

  @override
  String runsFilterChildrenOf(String title) {
    return '$title의 하위 대화';
  }

  @override
  String get runsFilterModel => '모델';

  @override
  String get runsFilterStatus => '상태';

  @override
  String get runsFilterEndReason => '종료 방식';

  @override
  String get runsFilterAll => '전체';

  @override
  String get runsFilterClear => '필터 지우기';

  @override
  String get runsEmpty => '일치하는 실행이 없습니다';

  @override
  String get runsEmptyDescription => '에이전트가 작업을 시작하면 실행이 여기에 나타납니다.';

  @override
  String get runsLoadOlder => '이전 실행 불러오기';

  @override
  String get runsAllLoaded => '이전 실행이 없습니다';

  @override
  String runsLoadOlderFailed(String reason) {
    return '이전 실행을 불러올 수 없습니다: $reason';
  }

  @override
  String runsRowLabel(String conversation, String status, String started) {
    return '$conversation에서 실행됨, $status, $started 시작';
  }

  @override
  String get runsDurationRunning => '실행 중';

  @override
  String get runEndCompleted => '완료됨';

  @override
  String get runEndError => '실패';

  @override
  String get runEndStoppedByUser => '사용자가 중지함';

  @override
  String get runEndBudget => '예산 한도 도달';

  @override
  String get runEndSilence => '응답 없음';

  @override
  String get runEndUsageLimit => '사용량 한도';

  @override
  String get runEndServerStopped => '서버 중지됨';

  @override
  String get runEndArchived => '중지됨: 대화가 보관되었습니다';

  @override
  String get runDetailBack => '모든 실행';

  @override
  String get runDetailNotFound => '이 실행은 사용할 수 없습니다';

  @override
  String get runDetailStarted => '시작';

  @override
  String get runDetailEnded => '종료됨';

  @override
  String get runDetailDuration => '소요 시간';

  @override
  String get runDetailModel => '모델';

  @override
  String get runDetailEndReason => '종료 방식';

  @override
  String get runDetailConversation => '대화';

  @override
  String get runDetailOpenConversation => '대화 열기';

  @override
  String get runDetailError => '오류';

  @override
  String get runDetailSummary => '요약';

  @override
  String get runDetailParent => '시작한 주체';

  @override
  String get runDetailChildren => '시작한 실행';

  @override
  String get runDetailTranscript => '트랜스크립트';

  @override
  String get runDetailRawLog => '원본 로그';

  @override
  String get runDetailLogPath => '로그 파일';

  @override
  String get runDetailCopyLogPath => '로그 경로 복사';

  @override
  String get runDetailNoLog => '이 실행은 로그를 남기지 않았습니다';

  @override
  String get runDetailLogTrimmed => '서버가 오래된 줄을 잘라냈습니다';

  @override
  String get runDetailLogFailed => '로그를 읽을 수 없습니다';

  @override
  String get runDetailRecord => '실행';

  @override
  String get agentsPanelViewLogs => '로그 보기';

  @override
  String get observabilityRunsButton => '실행';

  @override
  String get paletteRuns => '에이전트 실행';

  @override
  String get codeExecutionsTitle => '코드 실행';

  @override
  String get codeExecutionsSubtitle =>
      '이 워크스페이스에서 에이전트가 실행한 스크립트와 각 스크립트가 한 모든 도구 호출입니다.';

  @override
  String get codeExecutionsEmpty => '아직 여기서 실행된 스크립트가 없습니다.';

  @override
  String get codeExecutionsEmptyFiltered => '이 필터와 일치하는 스크립트가 없습니다.';

  @override
  String get codeExecutionsStatusFilter => '결과';

  @override
  String get codeExecutionsAllOutcomes => '모든 결과';

  @override
  String codeExecutionsOutcomeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '결과 $count개',
      one: '결과 1개',
    );
    return '$_temp0';
  }

  @override
  String get codeExecutionsScopeRun => '한 실행의 스크립트';

  @override
  String get codeExecutionsScopeConversation => '한 대화의 스크립트';

  @override
  String get codeExecutionsShowAll => '모두 표시';

  @override
  String get codeExecutionUntitled => '제목 없는 스크립트';

  @override
  String get codeExecutionRecord => '기록';

  @override
  String get codeExecutionBackToList => '코드 실행으로 돌아가기';

  @override
  String get codeExecutionNotFound =>
      '이 코드 실행은 이 워크스페이스에 없습니다. 실행과 함께 제거되었을 수 있습니다.';

  @override
  String get codeExecutionRefusedSpace =>
      '이 스크립트는 열 수 없는 스페이스에서 실행되어 기록이 숨겨진 상태로 유지됩니다.';

  @override
  String get codeExecutionOpenRecord => '기록 열기';

  @override
  String get codeExecutionFactStarted => '시작';

  @override
  String get codeExecutionFactDuration => '소요 시간';

  @override
  String get codeExecutionFactCalls => '도구 호출';

  @override
  String get codeExecutionFactSurface => '실행 방식';

  @override
  String get codeExecutionSurfaceHarness => '기본 제공 에이전트';

  @override
  String get codeExecutionSurfaceMcp => '외부 에이전트';

  @override
  String get codeExecutionFactCpu => '프로세서 시간';

  @override
  String get codeExecutionFactMemory => '최대 메모리';

  @override
  String get codeExecutionOpenConversation => '대화 열기';

  @override
  String get codeExecutionRunScripts => '이 실행의 스크립트';

  @override
  String get codeExecutionScript => '스크립트';

  @override
  String get codeExecutionConsole => '콘솔';

  @override
  String get codeExecutionOutputTruncated => '저장 가능한 범위에 맞게 출력이 잘렸습니다.';

  @override
  String get codeExecutionNoPayload => '스크립트와 출력은 더 이상 보관되지 않습니다.';

  @override
  String codeExecutionCallsHeading(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '도구 호출 $count회',
      one: '도구 호출 1회',
      zero: '도구 호출',
    );
    return '$_temp0';
  }

  @override
  String get codeExecutionNoCalls => '이 스크립트는 도구를 호출하지 않았습니다.';

  @override
  String get codeExecutionCallCompleted => '완료됨';

  @override
  String get codeExecutionCallFailed => '실패';

  @override
  String get codeExecutionCallDenied => '거부됨';

  @override
  String get codeExecutionCallCancelled => '취소됨';

  @override
  String get codeExecutionCallTimedOut => '시간 초과';

  @override
  String get codeExecutionCallUnknownTool => '알 수 없는 도구';

  @override
  String get codeExecutionCallInvalidArgs => '잘못된 인수';

  @override
  String get codeExecutionGateAllowed => '허용됨';

  @override
  String get codeExecutionGateApproved => '사용자가 승인함';

  @override
  String get codeExecutionGateDenied => '거부됨';

  @override
  String get codeExecutionGateNotReached => '확인되지 않음';

  @override
  String codeExecutionCallWaited(String duration) {
    return '사용자의 승인을 $duration 기다림';
  }

  @override
  String get codeExecutionCallArguments => '인수';

  @override
  String get codeExecutionCallResult => '결과';

  @override
  String codeExecutionCallResultSize(String size) {
    return '$size 반환됨';
  }

  @override
  String codeExecutionBytes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count바이트',
      one: '1바이트',
    );
    return '$_temp0';
  }

  @override
  String get codeExecutionEndedScriptError => '스크립트에서 오류가 발생했지만 처리되지 않았습니다.';

  @override
  String codeExecutionEndedScriptErrorNamed(String name) {
    return '스크립트에서 $name 오류가 발생했지만 처리되지 않았습니다.';
  }

  @override
  String get codeExecutionEndedStalled => '스크립트가 끝나지 않는 작업을 기다렸습니다.';

  @override
  String get codeExecutionEndedCpu => '스크립트가 프로세서 시간을 모두 사용했습니다.';

  @override
  String get codeExecutionEndedHeap => '스크립트가 메모리 한도에 도달했습니다.';

  @override
  String get codeExecutionEndedOutput => '스크립트가 허용량보다 많은 출력을 생성했습니다.';

  @override
  String get codeExecutionEndedDeadline => '스크립트가 시간 제한을 넘겼습니다.';

  @override
  String get codeExecutionEndedCancelled => '스크립트가 완료되기 전에 취소되었습니다.';

  @override
  String get codeExecutionEndedShutdown => '스크립트를 실행하는 동안 서버가 종료되었습니다.';

  @override
  String get codeExecutionEndedServerStopped =>
      '스크립트를 실행하는 동안 서버가 중지되었습니다. 기록은 서버가 다시 시작될 때 마무리됩니다.';

  @override
  String get codeExecutionEndedInternal => '스크립트를 실행하는 프로그램이 자체적으로 실패했습니다.';

  @override
  String get codeExecutionEndedStart => '스크립트를 실행하는 프로그램을 시작하지 못했습니다.';

  @override
  String get codeExecutionEndedLockdown =>
      '스크립트를 실행하는 프로그램을 완전히 잠그지 못해 스크립트가 실행되지 않았습니다.';

  @override
  String get codeExecutionEndedExited =>
      '스크립트가 끝나기 전에 스크립트를 실행하는 프로그램이 종료되었습니다.';

  @override
  String get codeExecutionEndedRunnerBrokeRules =>
      '스크립트를 실행하는 프로그램이 실행 규칙을 어겨 중지되었습니다.';

  @override
  String get codeExecutionEndedUnresponsive =>
      '스크립트를 실행하는 프로그램이 응답하지 않아 중지되었습니다.';

  @override
  String get codeExecutionEndedHostError => '스크립트를 실행하는 중 서버에서 오류가 발생했습니다.';

  @override
  String get codeExecutionRunningNote =>
      '아직 실행 중입니다. 도구 호출은 끝나는 대로 여기에 표시되고, 결과는 종료 시 표시됩니다.';

  @override
  String codeModeServerWorkspaceShare(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '워크스페이스 하나의 스크립트는 최대 $count개를 사용할 수 있습니다.',
      one: '워크스페이스 하나의 스크립트는 최대 1개를 사용할 수 있습니다.',
    );
    return '$_temp0';
  }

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
  String wakeOriginReplyFrom(String source, String agent) {
    String _temp0 = intl.Intl.selectLogic(source, {
      'parent': '상위 대화의 답변',
      'other': '$agent의 답변',
    });
    return '$_temp0';
  }

  @override
  String get wakeOriginReply => '답글';

  @override
  String wakeOriginMessageFrom(String source, String agent) {
    String _temp0 = intl.Intl.selectLogic(source, {
      'parent': '상위 대화의 메시지',
      'other': '$agent의 메시지',
    });
    return '$_temp0';
  }

  @override
  String get wakeOriginMessage => '메시지';

  @override
  String wakeOriginWorkFinishedBy(String source, String agent) {
    String _temp0 = intl.Intl.selectLogic(source, {
      'parent': '상위 대화가 끝낸 작업',
      'other': '$agent가 끝낸 작업',
    });
    return '$_temp0';
  }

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
      '여기서 에이전트의 라이브 실행은 다른 옵션으로 돌고 있어서, 이 깨우기는 그 뒤에 자체 실행을 시작합니다.';

  @override
  String get wakeKindLiveRunOtherPerson =>
      '여기서 에이전트의 라이브 실행은 다른 사람을 대신하고 있어서, 이 깨우기는 그 뒤에 자체 실행을 시작합니다.';

  @override
  String get wakeKindDispatchRefused => '실행을 시작할 수 없었습니다.';

  @override
  String get wakeKindSandboxUnavailable => '읽기 전용 실행에 사용할 수 있는 샌드박스가 없습니다.';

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
  String get wakeKindUnknown => '이 버전이 알지 못하는 이유:';

  @override
  String wakeStripHeader(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '대기 중인 깨우기 $count건',
      one: '대기 중인 깨우기 1건',
    );
    return '$_temp0';
  }

  @override
  String wakeStripDue(String time) {
    return '$time에 실행 예정';
  }

  @override
  String get wakeStripDueNow => '지금 실행 예정';

  @override
  String get wakeStripHeld => '보류됨';

  @override
  String wakeStripExpires(String time) {
    return '$time에 만료';
  }

  @override
  String wakeStripAttempt(int attempt) {
    return '시도 $attempt';
  }

  @override
  String get wakeStripCancel => '깨우기 취소';

  @override
  String get wakeStripDeliverNow => '지금 전달';

  @override
  String get wakeStripResume => '다시 시작';

  @override
  String get wakeStripDismiss => '무시';

  @override
  String get wakeStripResumeAll => '모두 다시 시작';

  @override
  String get wakeStripResumeOnlyTheirs => '이 실행의 주인인 사람만 다시 시작할 수 있습니다.';

  @override
  String get wakeReceiptStarted => '실행을 시작했습니다.';

  @override
  String get wakeReceiptPushed => '라이브 실행에 전달했습니다.';

  @override
  String wakeReceiptWaiting(String reason) {
    return '아직 대기 중입니다. $reason';
  }

  @override
  String wakeReceiptSkipped(String reason) {
    return '전달되지 않았습니다. $reason';
  }

  @override
  String get wakeReceiptDuplicate => '이미 전달되었습니다.';

  @override
  String wakeReleased(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '깨우기 $count건을 다시 시작했습니다.',
      one: '깨우기 1건을 다시 시작했습니다.',
      zero: '다시 시작된 항목이 없습니다.',
    );
    return '$_temp0';
  }

  @override
  String get wakeRefusalNotYours =>
      '이 깨우기는 다른 사람을 대신합니다. 그 사람만 전달하거나 다시 시작할 수 있습니다.';

  @override
  String get wakeRefusalSettled => '이 깨우기는 이미 정리되었습니다.';

  @override
  String heldSteeringHeader(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '보류된 메시지 $count건',
      one: '보류된 메시지 1건',
    );
    return '$_temp0';
  }

  @override
  String get heldSteeringResume => '보류된 메시지 보내기';

  @override
  String get heldSteeringDelete => '보류된 메시지 삭제';

  @override
  String heldSteeringReleased(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '보류된 메시지 $count건을 보냈습니다.',
      one: '보류된 메시지 1건을 보냈습니다.',
      zero: '보류된 메시지가 없습니다.',
    );
    return '$_temp0';
  }

  @override
  String workFeedWoke(int count, String who, String agent) {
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
  String workFeedWakeSkipped(String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'checker': '검사기에 대한 깨우기가 전달되지 않았습니다.',
      'unnamed': '이 대화의 에이전트에 대한 깨우기가 전달되지 않았습니다.',
      'other': '$agent에 대한 깨우기가 전달되지 않았습니다.',
    });
    return '$_temp0';
  }

  @override
  String workFeedWakeMissed(String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'checker': '서버가 꺼져 있는 동안 검사기에 대한 깨우기를 놓쳤습니다.',
      'unnamed': '서버가 꺼져 있는 동안 이 대화의 에이전트에 대한 깨우기를 놓쳤습니다.',
      'other': '서버가 꺼져 있는 동안 $agent에 대한 깨우기를 놓쳤습니다.',
    });
    return '$_temp0';
  }

  @override
  String workFeedScheduleCreated(String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'unnamed': '이 대화의 에이전트에 일정을 설정했습니다.',
      'other': '$agent의 일정을 설정했습니다.',
    });
    return '$_temp0';
  }

  @override
  String workFeedScheduleEnded(String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'unnamed': '이 대화의 에이전트 일정이 끝났습니다.',
      'other': '$agent의 일정이 끝났습니다.',
    });
    return '$_temp0';
  }

  @override
  String get workFeedOpenSchedule => '일정 열기';

  @override
  String workFeedNoteFromAgent(String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'unnamed': '이 대화의 에이전트가 자신을 위해 자기 말로 이 메모를 남겼습니다:',
      'other': '$agent가 자신을 위해 자기 말로 이 메모를 남겼습니다:',
    });
    return '$_temp0';
  }

  @override
  String get workFeedNoteFromPerson => '사람이 설정한 알림:';

  @override
  String workFeedLimitParkHeld(String provider, String time) {
    return '$provider 사용량 한도에 걸려 일시 중지되었습니다. 한도는 $time에 초기화됩니다.';
  }

  @override
  String workFeedLimitParkPending(String provider, String time) {
    return '$provider 사용량 한도에 걸려 일시 중지되었습니다. $time에 다시 시작합니다.';
  }

  @override
  String workFeedLimitParkResumed(String provider) {
    return '$provider 사용량 한도 이후 다시 시작했습니다.';
  }

  @override
  String workFeedLimitParkGone(String provider) {
    return '더 이상 $provider 사용량 한도를 기다리지 않습니다.';
  }

  @override
  String get workFeedLimitParkResume => '다시 시작';

  @override
  String get workFeedLimitParkCancel => '취소';

  @override
  String workFeedStillInFlight(String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'unnamed': '이 대화의 에이전트에게 압축 후 넘긴 상태',
      'other': '압축 후 $agent에게 넘긴 상태',
    });
    return '$_temp0';
  }

  @override
  String get workFeedShowDetails => '세부 정보 보기';

  @override
  String get workFeedHideDetails => '세부 정보 숨기기';

  @override
  String get workFeedCommandRefused => '서버가 이 명령을 거부했습니다.';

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
  String get wakeRuleRefusalIntervalTooShort => '간격이 너무 짧습니다. 더 긴 간격을 고르세요.';

  @override
  String get wakeRuleRefusalTooSoon => '그 시간은 너무 가깝습니다. 더 나중 시간을 고르세요.';

  @override
  String get wakeRuleRefusalLineageEnded => '이 깨우기 체인은 실행 횟수나 시간을 모두 썼습니다.';

  @override
  String get wakeRuleRefusalWatchTargetUnreadable => '이것이 감시하려는 대상을 읽을 수 없습니다.';

  @override
  String get wakeRuleRefusalExpiryRequired => '종료 시점을 정해 주세요. 예: --days 3';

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
  String get workRefusalUnknown => '서버가 이를 거부했습니다:';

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
  String get goalRefusalCommandInvalid => '이 /goal 명령을 읽을 수 없습니다.';

  @override
  String goalCardWorking(int segment) {
    return '작업 중 · 구간 $segment';
  }

  @override
  String get goalCardWaiting => '다음 깨우기를 기다리는 중';

  @override
  String get goalCardVerifying => '완료됐는지 검사하는 중';

  @override
  String goalCardLimitUntil(String time) {
    return '사용량 한도에서 일시 중지됨 · $time에 다시 시작';
  }

  @override
  String get goalCardLimit => '사용량 한도에서 일시 중지됨';

  @override
  String get goalCardPerson => '사람이 필요함';

  @override
  String get goalCardByPerson => '사람이 일시 중지함';

  @override
  String get goalCardNeedsReview => '리뷰 대기 중: 완료했다고 말했지만 아무도 확인하지 않음';

  @override
  String goalCardSegments(int run, int max) {
    return '구간 $run / $max';
  }

  @override
  String goalCardSegmentsNoCap(int run) {
    return '구간 $run';
  }

  @override
  String goalCardMoney(String spent, String cap) {
    return '$spent / $cap';
  }

  @override
  String goalCardTimeLeft(String time) {
    return '$time 남음';
  }

  @override
  String get goalCardOverdue => '기한이 지남';

  @override
  String get goalCardDoneMeans => '완료 기준';

  @override
  String get goalCardChecks => '검사';

  @override
  String get goalCardCheckPassed => '통과';

  @override
  String goalCardCheckFailed(int code) {
    return '실패 · 종료 코드 $code';
  }

  @override
  String get goalCardCheckTimedOut => '시간 초과';

  @override
  String get goalCardCheckNotRerun => '다시 실행 안 함: 바뀐 것이 없음';

  @override
  String get goalCardCheckBroken => '실행할 수 없음';

  @override
  String get goalCardCheckNotRun => '아직 실행 안 함';

  @override
  String get goalCardCriterionMet => '충족';

  @override
  String get goalCardCriterionUnmet => '미충족';

  @override
  String get goalCardCriterionCannotTell => '판단할 수 없음';

  @override
  String get goalCardVerdictPass => '마지막 검사: 완료';

  @override
  String get goalCardVerdictFail => '마지막 검사: 미완료';

  @override
  String get goalCardVerdictCannotVerify => '마지막 검사: 판단할 수 없음';

  @override
  String get goalCardConcerns => '우려 사항';

  @override
  String goalCardVerifiedBy(String agent) {
    return '$agent가 검증함';
  }

  @override
  String get goalCardVerifiedBySelf => '스스로 검증함 (별도 검사기 없음)';

  @override
  String get goalCardClosedByPerson => '통과한 검사 없이 사람이 닫음';

  @override
  String get goalCardNoMachineCheck => '기계 검사 없음';

  @override
  String get goalCardAddCheck => '검사 추가';

  @override
  String get goalCardOpen => '목표 열기';

  @override
  String get goalCardApprove => '완료 승인';

  @override
  String get goalCardApproveTitle => '이 목표를 완료로 닫을까요?';

  @override
  String get goalCardApproveBody =>
      '어떤 검사도 확인하지 않았습니다. 자신의 판단으로 닫는 것이며, 목표에는 사람이 검증 없이 닫았다고 기록됩니다.';

  @override
  String get goalCardApproveConfirm => '완료로 닫기';

  @override
  String get goalCardResumeNotYours => '다시 시작하거나 예산을 올리는 일은 시작한 사람만 할 수 있습니다.';

  @override
  String get goalHoldDetailStalled => '마지막 구간들에서 진전이 없었습니다.';

  @override
  String get goalHoldDetailStalledWaiting => '진전 없는 구간 뒤에 대기 중입니다.';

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
  String get slashHintGoal =>
      '완료될 때까지 목표를 향해 작업합니다. 옵션: --check, --checker, --fresh, --unattended';

  @override
  String get slashHintLoop => '작업을 간격마다, 또는 에이전트의 속도에 맞춰 반복합니다';

  @override
  String get slashHintSchedule => '나중에 작업을 실행합니다: in 2h, at 09:00 또는 cron으로';

  @override
  String get slashHintRefine => '이 대화의 작업을 검토하고 개선안을 제안합니다';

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
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '나를 기다리는 항목 $count개',
      one: '나를 기다리는 항목 1개',
    );
    return '$_temp0';
  }

  @override
  String notifImprovementProposed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '개선안 $count건이 제안되었습니다',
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
  String get inboxGoalNeedsReview => '목표가 리뷰를 기다립니다';

  @override
  String get inboxGoalNeedsPerson => '목표에 내 확인이 필요합니다';

  @override
  String get inboxImprovementProposed => '개선안이 제안됨';

  @override
  String get improvementRefusalAlreadyDecided => '누군가 이 제안에 이미 결정을 내렸습니다.';

  @override
  String get improvementRefusalCampaignRequired =>
      '이 변경은 현재 스킬과 비교한 평가를 통과하지 못했거나, 측정한 뒤 스킬이 바뀌었습니다. 평가를 다시 실행하세요.';

  @override
  String get improvementRefusalChangedSince =>
      '제안된 뒤 대상이 바뀌었습니다. 제안을 거절하고 에이전트가 다시 제안하게 하세요.';

  @override
  String get improvementRefusalTargetMissing => '이 제안이 바꾸려던 대상이 더 이상 없습니다.';

  @override
  String get improvementRefusalCampaignState => '평가가 현재 상태에서는 시작하거나 끝날 수 없습니다.';

  @override
  String get improvementRefusalReviewCooldown =>
      '이 대화는 최근에 리뷰되었습니다. 나중에 다시 시도하세요.';

  @override
  String get improvementRefusalAdminRequired => '워크스페이스 관리자만 이 제안을 결정할 수 있습니다.';

  @override
  String get improvementKindMemoryFact => '메모리 사실';

  @override
  String get improvementKindPolicy => '정책';

  @override
  String get improvementKindSkillEdit => '스킬 변경';

  @override
  String get improvementKindSkillNew => '새 스킬';

  @override
  String get improvementScopeRepository => '이 저장소';

  @override
  String get improvementScopeWorkspace => '워크스페이스 전체';

  @override
  String get improvementStatusProposed => '제안됨';

  @override
  String get improvementStatusAccepted => '수락됨';

  @override
  String get improvementStatusRejected => '거절됨';

  @override
  String get improvementStatusRolledBack => '되돌림';

  @override
  String get improvementStatusExpired => '만료됨';

  @override
  String get improvementOperationAdd => '추가';

  @override
  String get improvementOperationReplace => '교체';

  @override
  String get improvementOperationRemove => '제거';

  @override
  String scheduleTriggerOnce(String time) {
    return '한 번, $time';
  }

  @override
  String scheduleTriggerEvery(String interval) {
    return '$interval마다';
  }

  @override
  String scheduleTriggerCron(String cron, String zone) {
    return '일정 $cron 기준 ($zone)';
  }

  @override
  String get scheduleTriggerSelfPaced => '에이전트가 정할 때, 1분에서 60분 간격';

  @override
  String get scheduleTriggerPrChecks => '풀 리퀘스트의 검사가 끝날 때';

  @override
  String scheduleTriggerPrChecksOf(String pr) {
    return '$pr의 검사가 끝날 때';
  }

  @override
  String get scheduleTriggerPrReview => '풀 리퀘스트에 리뷰나 답글이 달릴 때';

  @override
  String scheduleTriggerPrReviewOf(String pr) {
    return '$pr에 리뷰나 답글이 달릴 때';
  }

  @override
  String get scheduleTriggerPrMerged => '풀 리퀘스트가 병합될 때';

  @override
  String scheduleTriggerPrMergedOf(String pr) {
    return '$pr이 병합될 때';
  }

  @override
  String get scheduleTriggerEnvironment => '환경의 작업이 종료되거나 준비될 때';

  @override
  String scheduleTriggerTicket(String id) {
    return '티켓 $id이 정리될 때';
  }

  @override
  String scheduleTriggerPipelineRun(String id) {
    return '파이프라인 실행 $id이 끝날 때';
  }

  @override
  String get goalNextWaiting => '기다리는 것이 도착하면 계속합니다.';

  @override
  String get goalNextVerifying => '검사와 리뷰가 끝나면 완료되거나 작업을 계속합니다.';

  @override
  String get goalNextLimit => '사용량 한도가 초기화되면 다시 시작합니다.';

  @override
  String get goalNextPerson => '사람이 질문이나 승인 요청에 답하면 계속됩니다.';

  @override
  String get goalNextByPerson => '누군가 다시 시작할 때까지 일시 중지된 상태로 있습니다.';

  @override
  String get goalNextNeedsReview => '완료로 승인하거나 다시 시작해서 계속 작업하게 하세요.';

  @override
  String get goalNextWorking => '구간 단위로 계속 작업하며, 완료되거나 한도에 닿을 때까지 진행합니다.';

  @override
  String get goalContractAddCheck => '검사 추가';

  @override
  String goalContractChecksFull(int max) {
    return '목표에는 검사가 최대 $max개까지 있습니다.';
  }

  @override
  String goalContractChecksCount(int count, int max) {
    return '검사 $count / $max개';
  }

  @override
  String get goalContractCheckTaskHint => '환경 작업 이름, 예: test';

  @override
  String get goalContractCheckCommandHint => '명령, 예: make test';

  @override
  String get goalContractCheckWhere => '실행 위치';

  @override
  String get goalContractCheckInWorktree => '워크트리에서';

  @override
  String get goalContractCheckInEnvironment => '환경 작업';

  @override
  String get goalContractSecondsSuffix => '초';

  @override
  String goalContractTimeoutRange(int max) {
    return '1~$max초';
  }

  @override
  String get goalContractRemoveCheck => '검사 제거';

  @override
  String get goalContractDoneMeans => '완료 기준';

  @override
  String get goalContractDoneMeansHelp => '각 기준은 리뷰어가 확인할 수 있는 한 가지입니다.';

  @override
  String get goalContractCriterionHint => '릴리스 노트에 병합된 모든 변경 사항이 나열됨';

  @override
  String goalContractCriterionTooLong(int max) {
    return '최대 $max자까지 쓸 수 있습니다.';
  }

  @override
  String get goalContractRemoveCriterion => '기준 제거';

  @override
  String get goalContractAddCriterion => '기준 추가';

  @override
  String goalContractCriteriaFull(int max) {
    return '목표에는 기준이 최대 $max개까지 있습니다.';
  }

  @override
  String goalContractCriteriaCount(int count, int max) {
    return '기준 $count / $max개';
  }

  @override
  String get goalContractChecks => '검사';

  @override
  String get goalContractChecksHelp =>
      '서버는 에이전트가 완료했다고 말하면 이 검사들을 실행합니다. 검사가 없는 목표는 리뷰에만 의존합니다.';

  @override
  String get goalContractBoundaries => '경계';

  @override
  String get goalContractBoundariesHint => '공개 API를 바꾸지 마세요';

  @override
  String get goalContractStopWhen => '다음일 때 멈추고 묻기';

  @override
  String get goalContractStopWhenHint => '마이그레이션이 데이터를 삭제할 수 있음';

  @override
  String get goalContractEditTitle => '완료 기준 편집';

  @override
  String get goalCheckerLabel => '검사기';

  @override
  String get goalCheckerNone => '별도 검사기 없음';

  @override
  String get goalCheckerNoneWeaker =>
      '별도 검사기가 없으면 에이전트가 자신의 작업을 리뷰하므로 놓치는 것이 더 많습니다.';

  @override
  String goalCheckerRecommend(String agent) {
    return '예: $agent. 다른 프로바이더의 검사기는 같은 맹점을 공유할 가능성이 낮습니다.';
  }

  @override
  String get goalCheckerRecommendGeneric =>
      '목표 에이전트와 다른 프로바이더의 검사기는 같은 맹점을 공유할 가능성이 낮습니다.';

  @override
  String raiseCapSpentOf(String spent, String cap) {
    return '지금까지 $cap 중 $spent를 썼습니다.';
  }

  @override
  String get raiseCapNewCap => '새 상한(달러)';

  @override
  String raiseCapMustExceed(String cap) {
    return '$cap보다 큰 금액을 입력하세요.';
  }

  @override
  String get raiseCapConfirm => '상한 올리기';

  @override
  String goalPursuedBy(String agent) {
    return '$agent가 진행 중';
  }

  @override
  String get goalOpenConversation => '대화 열기';

  @override
  String goalStarted(String time) {
    return '$time에 시작됨';
  }

  @override
  String get goalStopTitle => '이 목표를 중지할까요?';

  @override
  String get goalStopBody => '에이전트가 이 목표를 영원히 중단합니다. 지금까지의 작업은 대화에 남습니다.';

  @override
  String get goalRaiseBudgetTitle => '예산을 올리고 다시 시작';

  @override
  String get goalRaiseBudgetAction => '예산 올리기';

  @override
  String get goalSectionNow => '현재';

  @override
  String get goalFactSegments => '구간';

  @override
  String get goalFactMoney => '사용액';

  @override
  String get goalFactDeadline => '기한';

  @override
  String get goalFactNoProgress => '진전 없음';

  @override
  String get goalNoDeadline => '없음';

  @override
  String goalDeadlineWithLeft(String time, String left) {
    return '$time, $left 남음';
  }

  @override
  String goalNoProgressCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '마지막 $count개 구간에서 진전이 없었습니다',
      one: '마지막 구간에서 진전이 없었습니다',
    );
    return '$_temp0';
  }

  @override
  String get goalObjective => '목표';

  @override
  String get goalSectionContract => '완료의 기준';

  @override
  String get goalContractPauseFirst => '완료 기준이나 검사기를 바꾸려면 먼저 목표를 일시 중지하세요.';

  @override
  String get goalContractEdit => '편집';

  @override
  String get goalCheckerChange => '검사기 변경';

  @override
  String get goalContractNone => '아직 적어 둔 내용이 없습니다. 에이전트가 언제 완료됐는지 결정합니다.';

  @override
  String get goalCheckerSelf => '별도 검사기 없음: 에이전트가 자신의 작업을 검증합니다.';

  @override
  String goalCheckerIs(String agent) {
    return '$agent가 검사함';
  }

  @override
  String goalCheckWorktree(int seconds) {
    return '워크트리에서, 최대 $seconds초';
  }

  @override
  String goalCheckEnvironmentTask(int seconds) {
    return '환경 작업, 최대 $seconds초';
  }

  @override
  String get goalSectionVerification => '검증';

  @override
  String get goalNotVerifiedYet => '아직 검증되지 않았습니다. 에이전트가 완료했다고 말하지 않았습니다.';

  @override
  String goalVerificationRound(int round, int total, String time) {
    return '라운드 $round / $total, $time';
  }

  @override
  String get goalVerificationClaim => '에이전트의 주장';

  @override
  String get goalCheckOutputTail => '출력 (마지막 줄)';

  @override
  String goalCheckExitCode(int code) {
    return '통과 · 종료 코드 $code';
  }

  @override
  String get goalVerificationReview => '리뷰';

  @override
  String get goalVerificationNoVerdict => '아직 리뷰가 없습니다.';

  @override
  String goalVerdictItem(String criterion, String state) {
    return '$criterion · $state';
  }

  @override
  String get goalSectionSchedules => '일정과 깨우기';

  @override
  String get goalNoSchedules => '일정이나 대기 중인 깨우기가 없습니다.';

  @override
  String get goalPendingWakes => '대기 중인 깨우기';

  @override
  String workListGroup(String label, int count) {
    return '$label · $count';
  }

  @override
  String get goalNotFound => '이 목표는 없거나, 열 수 없는 스페이스에 있습니다.';

  @override
  String get scheduleStatusActive => '활성';

  @override
  String get scheduleStatusPaused => '일시 중지됨';

  @override
  String get scheduleStatusEnded => '종료됨';

  @override
  String get scheduleWhenBusySkip => '에이전트가 바쁘면 실행을 건너뜀';

  @override
  String get scheduleWhenBusyQueue => '에이전트가 한가해질 때까지 기다림';

  @override
  String get scheduleDeliverRun => '실행을 시작함';

  @override
  String get scheduleDeliverNotify => '알림만 보냄';

  @override
  String get scheduleNew => '새 일정';

  @override
  String get schedulesEmpty => '일정이나 감시가 없습니다';

  @override
  String get schedulesEmptyHint =>
      '에이전트가 /loop와 /schedule로 설정하거나, 직접 만들 수 있습니다.';

  @override
  String scheduleOwnedBy(String name) {
    return '담당자: $name';
  }

  @override
  String scheduleRunsSkips(int runs, int skips) {
    String _temp0 = intl.Intl.pluralLogic(
      runs,
      locale: localeName,
      other: '실행 $runs회',
      one: '실행 1회',
    );
    String _temp1 = intl.Intl.pluralLogic(
      skips,
      locale: localeName,
      other: '건너뜀 $skips회',
      one: '건너뜀 1회',
      zero: '건너뜀 없음',
    );
    return '$_temp0, $_temp1';
  }

  @override
  String scheduleExpires(String time) {
    return '$time에 종료';
  }

  @override
  String scheduleHeldSince(String time) {
    return '$time부터 보류됨: 대화가 중지되었습니다. 그곳에 메시지를 보내거나 보류된 깨우기를 재개하면 다시 실행됩니다.';
  }

  @override
  String scheduleNextFires(String times) {
    return '다음: $times';
  }

  @override
  String get schedulesTitle => '일정';

  @override
  String get schedulesSubtitle => '에이전트를 깨우는 일정, 반복, 감시.';

  @override
  String get scheduleWhenLabel => '실행 시점';

  @override
  String get scheduleWhenEvery => '간격마다 반복';

  @override
  String get scheduleWhenCron => 'cron 일정에 따라';

  @override
  String get scheduleWhenOnceIn => '한 번, 지정한 시간 뒤에';

  @override
  String get scheduleWhenOnceAt => '한 번, 다음 지정 시각에';

  @override
  String get scheduleDurationLabel => '간격';

  @override
  String get scheduleDurationHelp =>
      's, m, h, d 단위를 쓰세요. 예: 30m 또는 1h30m. 반복은 최소 60초 간격입니다.';

  @override
  String get scheduleDurationInvalid => '30m 또는 2h 같은 기간이 아닙니다.';

  @override
  String get scheduleHour => '시';

  @override
  String get scheduleMinute => '분';

  @override
  String get scheduleCronLabel => 'Cron (분 시 일 월 요일)';

  @override
  String get scheduleCronInvalid => '실행되는 다섯 필드 cron이 아닙니다.';

  @override
  String get scheduleTimeInvalid =>
      '앞으로 올 시간이 아닙니다. 예: 09:00 또는 2026-11-21T09:00Z.';

  @override
  String scheduleDaysRange(int max) {
    return '1~$max일.';
  }

  @override
  String scheduleOptionUnknown(String option) {
    return '$option은(는) 옵션이 아닙니다.';
  }

  @override
  String get scheduleLimits => '제한';

  @override
  String get schedulePresetWeekdays => '평일 09:00';

  @override
  String get schedulePresetDaily => '매일 09:00';

  @override
  String get schedulePresetHourly => '매시 정각마다';

  @override
  String get scheduleZoneLabel => '시간대';

  @override
  String get scheduleZoneHelp => '비워 두면 워크스페이스의 시간대를 씁니다.';

  @override
  String get scheduleZoneInvalid => 'Europe/Berlin 같은 시간대가 아닙니다.';

  @override
  String get scheduleCreateTitle => '새 일정';

  @override
  String get scheduleSpaceLabel => '스페이스';

  @override
  String get scheduleSpaceHint => '스페이스를 고르세요';

  @override
  String get scheduleConversationLabel => '대화';

  @override
  String get scheduleConversationHint => '대화를 고르세요';

  @override
  String get scheduleNoteLabel => '각 실행이 시작되는 내용';

  @override
  String get scheduleNoteHint => '밤사이 바뀐 것을 요약하고 막힌 부분을 표시하세요.';

  @override
  String get scheduleExpiresInDays => '종료까지 (일)';

  @override
  String get scheduleExpiresInDaysHelp => '비워 두면 30일, 최대 365일.';

  @override
  String get scheduleMaxRuns => '실행 상한';

  @override
  String scheduleMaxRunsHelp(int max) {
    return '비워 두면 상한 없음, 최대 $max회.';
  }

  @override
  String get scheduleCostCap => '비용 상한(달러)';

  @override
  String get scheduleCostCapHelp => '비워 두면 워크스페이스 기본값.';

  @override
  String get scheduleWhenBusyLabel => '에이전트가 바쁘면';

  @override
  String get scheduleWhenBusyDefault => '이 종류의 기본값';

  @override
  String get scheduleDeliverLabel => '실행마다';

  @override
  String get scheduleCreate => '일정 만들기';

  @override
  String get scheduleExtendTitle => '이 일정 연장';

  @override
  String scheduleExtendNow(String current, String latest) {
    return '$current에 종료됩니다. 최대 $latest까지 유지될 수 있습니다.';
  }

  @override
  String get scheduleExtendDays => '추가할 일수';

  @override
  String scheduleExtendTooLong(String latest) {
    return '늦어도 $latest에 끝날 수 있습니다.';
  }

  @override
  String scheduleMaxRunsRange(int max) {
    return '1~$max회.';
  }

  @override
  String scheduleCostCapRange(String max) {
    return '최소 1달러, 최대 $max.';
  }

  @override
  String get scheduleExtend => '연장';

  @override
  String get scheduleRemoveTitle => '이 일정을 제거할까요?';

  @override
  String get scheduleDeleteTitle => '이 일정을 삭제할까요?';

  @override
  String get scheduleRemoveBody => '목록에서 사라집니다. 실행 기록은 대화에 남습니다.';

  @override
  String get scheduleDeleteBody => '영원히 실행되지 않습니다. 실행 기록은 대화에 남습니다.';

  @override
  String get scheduleRemove => '제거';

  @override
  String get scheduleDelete => '삭제';

  @override
  String get scheduleOwnerOnly => '담당자만 다시 시작하거나 연장할 수 있습니다.';

  @override
  String get schedulesBackToList => '모든 일정';

  @override
  String get scheduleNoteByAgent => '메모 (에이전트 작성)';

  @override
  String get scheduleNoteByPerson => '메모 (사람 작성)';

  @override
  String scheduleNoteEditedBy(String name) {
    return '메모, 마지막 수정: $name';
  }

  @override
  String get scheduleNoNote => '메모가 없습니다.';

  @override
  String get schedulePause => '일시 중지';

  @override
  String get scheduleResume => '다시 시작';

  @override
  String get scheduleOpenChainRoot => '이 체인의 첫 일정 열기';

  @override
  String get scheduleSectionFacts => '세부 정보';

  @override
  String get scheduleFactConversation => '위치';

  @override
  String get scheduleConversationUnknown => '볼 수 없는 대화';

  @override
  String get scheduleFactOwner => '담당자';

  @override
  String get scheduleNoOwner => '없음';

  @override
  String get scheduleFactNextFires => '다음 실행들';

  @override
  String get scheduleFactNext => '다음 실행';

  @override
  String get scheduleFactHeld => '보류됨';

  @override
  String get scheduleFactLast => '마지막 실행';

  @override
  String get scheduleFactRuns => '실행';

  @override
  String scheduleRunsNoCap(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '실행 $count회, 상한 없음',
      one: '실행 1회, 상한 없음',
    );
    return '$_temp0';
  }

  @override
  String scheduleRunsOfCap(int count, int max) {
    return '$count / $max회 실행';
  }

  @override
  String get scheduleFactSkips => '건너뜀';

  @override
  String scheduleSkips(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '실행 $count회 건너뜀',
      one: '실행 1회 건너뜀',
      zero: '없음',
    );
    return '$_temp0';
  }

  @override
  String get scheduleFactSpent => '사용액';

  @override
  String get scheduleFactEnds => '종료';

  @override
  String get scheduleFactWhenBusy => '에이전트가 바쁘면';

  @override
  String get scheduleFactDeliver => '실행마다';

  @override
  String get scheduleFactChain => '체인';

  @override
  String scheduleChainLeft(int runs, String time) {
    String _temp0 = intl.Intl.pluralLogic(
      runs,
      locale: localeName,
      other: '체인에 실행 $runs회 남음',
      one: '체인에 실행 1회 남음',
    );
    return '$_temp0, $time에 종료';
  }

  @override
  String get scheduleFactCreated => '만든 시각';

  @override
  String get scheduleSectionHistory => '최근 깨우기와 실행';

  @override
  String scheduleRunLine(String status, String cost) {
    return '$status · $cost';
  }

  @override
  String get scheduleRunPending => '시작 대기 중';

  @override
  String get scheduleRunRunning => '실행 중';

  @override
  String get scheduleRunCompleted => '완료됨';

  @override
  String get scheduleRunFailed => '실패';

  @override
  String get scheduleNotFound => '이 일정은 없거나, 열 수 없는 스페이스에 있습니다.';

  @override
  String get improvementCampaignTitle => '평가 실행';

  @override
  String improvementCampaignCost(int repetitions, String budget) {
    String _temp0 = intl.Intl.pluralLogic(
      repetitions,
      locale: localeName,
      other: '각 작업을 $repetitions번 실행합니다',
      one: '각 작업을 한 번 실행합니다',
    );
    return '$_temp0 현재 스킬과 변경 사항으로 실행하며, 최대 $budget까지 쓸 수 있고 이 워크스페이스에 청구됩니다.';
  }

  @override
  String get improvementCampaignCostUnknown =>
      '평가는 설정한 예산까지 현재 스킬과 변경 사항으로 코퍼스를 실행합니다.';

  @override
  String get improvementCampaignUnavailable => '지금은 이 서버에서 평가를 실행할 수 없습니다.';

  @override
  String get improvementCampaignCorpus => '코퍼스';

  @override
  String get improvementCampaignProvider => '프로바이더';

  @override
  String get improvementCampaignModel => '모델';

  @override
  String get improvementCampaignRepetitions => '작업당 실행 횟수';

  @override
  String get improvementCampaignBudget => '예산(달러)';

  @override
  String improvementCampaignRange(int max) {
    return '1~$max.';
  }

  @override
  String get improvementCampaignStart => '평가 시작';

  @override
  String get improvementRollbackTitle => '이 변경을 되돌릴까요?';

  @override
  String get improvementRollbackBody =>
      '대체되기 전 텍스트가 돌아옵니다. 그 뒤에 아무도 바꾸지 않았을 때에 한해서입니다.';

  @override
  String get improvementRollback => '되돌리기';

  @override
  String get improvementRolledBackDone => '되돌렸습니다.';

  @override
  String get improvementNeedsAdmin =>
      '워크스페이스 전체의 스킬이나 정책을 바꾸므로 워크스페이스 관리자만 결정할 수 있습니다.';

  @override
  String get improvementAdminDecides =>
      '관리자로서 이 항목을 결정할 수 있습니다. 워크스페이스 전체의 스킬이나 정책을 바꿉니다.';

  @override
  String get improvementNeedsCampaign => '이 스킬 변경을 수락하기 전에 통과한 평가를 실행하세요.';

  @override
  String get improvementsBackToList => '모든 개선안';

  @override
  String improvementMetaKindScope(String kind, String scope) {
    return '$kind · $scope';
  }

  @override
  String get improvementAccept => '수락';

  @override
  String get improvementAcceptedDone => '수락했습니다.';

  @override
  String get improvementReject => '거절';

  @override
  String get improvementRejectedDone => '거절했습니다.';

  @override
  String get improvementRunEvaluation => '평가 실행';

  @override
  String get improvementSectionChange => '바뀌는 내용';

  @override
  String get improvementTarget => '대상';

  @override
  String improvementScopeLine(String scope) {
    return '적용 범위: $scope';
  }

  @override
  String get improvementNewText => '새 텍스트';

  @override
  String get improvementRemovedText => '제거된 텍스트';

  @override
  String get improvementExpected => '예상 효과';

  @override
  String get improvementSectionEvidence => '근거와 결정';

  @override
  String get improvementNoEvidence => '첨부된 근거가 없습니다.';

  @override
  String get improvementEvidenceRuns => '실행';

  @override
  String get improvementEvidenceMessages => '메시지';

  @override
  String improvementOpenMessage(int index) {
    return '메시지 $index';
  }

  @override
  String get improvementEvidenceChecks => '검사 결과';

  @override
  String get improvementEvaluation => '평가';

  @override
  String get improvementCampaignNone => '아직 평가하지 않았습니다.';

  @override
  String get improvementCampaignRunning => '평가를 실행하는 중입니다.';

  @override
  String get improvementCampaignPassed =>
      '평가를 통과했습니다. 전체를 실행했고, 변경이 현재 스킬과 적어도 같은 수의 실행을 해결했습니다. 이것이 더 낫다는 뜻은 아닙니다. 수락할 수 있습니다.';

  @override
  String get improvementCampaignFailed =>
      '평가를 통과하지 못했거나, 측정한 뒤 스킬이 바뀌었습니다. 다시 실행하거나 변경을 거절하세요.';

  @override
  String improvementDecided(String status, String name, String time) {
    return '$time, $name이 $status';
  }

  @override
  String get improvementSomeone => '누군가';

  @override
  String improvementExpires(String time) {
    return '아무도 결정하지 않으면 $time에 만료됩니다.';
  }

  @override
  String get improvementOpenApplied => '바뀐 내용 열기';

  @override
  String get improvementsTitle => '개선안';

  @override
  String get improvementsSubtitle => '에이전트가 메모리, 메모, 정책, 스킬에 제안한 변경입니다.';

  @override
  String get improvementsEmpty => '제안 없음';

  @override
  String get improvementsEmptyHint => '에이전트는 작업을 검토한 뒤 개선안을 제안합니다. 예: /refine.';

  @override
  String get improvementRowNeedsAdmin => '관리자가 결정합니다';

  @override
  String get improvementNotFound => '이 제안은 없거나, 열 수 없는 스페이스에 있습니다.';

  @override
  String get dispatchSettingsTitle => '일정';

  @override
  String get dispatchLimitsLabel => '일정 한도';

  @override
  String get dispatchLimitsSubtitle => '에이전트가 가질 수 있는 일정과 감시의 상한, 그리고 기본값입니다.';

  @override
  String dispatchLimitRange(int max) {
    return '1~$max';
  }

  @override
  String get dispatchLimitPerConversation => '대화당';

  @override
  String get dispatchLimitPerConversationHelp =>
      '한 대화가 가질 수 있는 활성 또는 일시 중지된 일정 수입니다.';

  @override
  String get dispatchLimitPerWorkspace => '워크스페이스 안';

  @override
  String get dispatchLimitPerWorkspaceHelp =>
      '워크스페이스 전체의 활성 또는 일시 중지된 일정 수입니다.';

  @override
  String get dispatchLimitCostCap => '기본 비용 상한(달러)';

  @override
  String get dispatchLimitCostCapHelp => '자체 상한을 정하지 않은 일정이 전부 쓸 수 있는 금액입니다.';

  @override
  String get dispatchLimitZone => '시간대';

  @override
  String get dispatchLimitZoneHelp =>
      '시간대를 정하지 않은 cron 일정이 읽는 시간대이며, 일일 요약의 시간대이기도 합니다.';

  @override
  String get dispatchUnattendedLabel => '아무도 답하지 않을 때';

  @override
  String get dispatchUnattendedSubtitle =>
      '서버가 시작한 실행이 사람을 기다리는 시간, 그리고 대기 중인 항목의 일일 요약을 보내는 시각입니다.';

  @override
  String get dispatchUnattendedExpiry => '요청 대기 시간(시간)';

  @override
  String get dispatchUnattendedExpiryHelp =>
      '이 시간이 지나면 승인은 거부로, 질문은 답 없음으로 처리됩니다. 자동 답변을 설정한 목표는 10분 뒤 스스로 질문에 답합니다.';

  @override
  String dispatchUnattendedExpiryRange(int min, int max) {
    return '$min~$max시간';
  }

  @override
  String get dispatchDigestHour => '일일 요약 시각(시)';

  @override
  String dispatchDigestHourHelp(String zone) {
    return '$zone 기준, 위에서 고른 시간대입니다.';
  }

  @override
  String get dispatchDigestHourRange => '0~23';

  @override
  String get goalRecordCrumb => '목표';

  @override
  String get goalNodeNeedsObjective => '목표를 입력하세요.';

  @override
  String get goalNodeContractInvalid =>
      '계약의 한 필드가 한도를 넘었습니다. 고치기 전까지 저장되지 않습니다.';

  @override
  String get goalNodeBudget => '예산(달러)';

  @override
  String get goalNodeBudgetHelp =>
      '목표가 쓸 수 있는 최대 금액입니다. 다 쓰면 목표가 사람을 위해 보류됩니다.';

  @override
  String goalNodeBudgetRange(int max) {
    return '필수 항목이며, 0보다 크고 $max 이하여야 합니다.';
  }

  @override
  String get goalNodeMaxRuns => '구간 상한';

  @override
  String get goalNodeMaxRunsHelp =>
      '선택 사항입니다. 목표가 쓸 수 있는 구간(에이전트 실행)의 최대 수입니다.';

  @override
  String get goalNodeDeadline => '기한(시간)';

  @override
  String get goalNodeDeadlineHelp => '선택 사항입니다. 이 단계가 목표를 시작한 시점부터의 시간입니다.';

  @override
  String goalNodeRange(int max) {
    return '1~$max, 또는 비워 두기.';
  }

  @override
  String get goalNodeContract => '계약';

  @override
  String get goalNodeContractHelp => '완료 기준: 리뷰어가 확인할 기준과 반드시 통과해야 할 명령입니다.';

  @override
  String get nodeConfigObjective => '목표';

  @override
  String pipelineRunGoalStep(String step) {
    return '$step 단계가 목표를 추진하고 있습니다';
  }

  @override
  String get pipelineRunOpenGoal => '목표 열기';

  @override
  String get pipelineRunHeldBudget => '이 실행은 보류되었습니다: 비용 상한에 도달했습니다.';

  @override
  String pipelineRunHeldOther(String reason) {
    return '이 실행은 보류되었습니다 ($reason).';
  }

  @override
  String pipelineRunHeldSpent(String spent, String cap) {
    return '$cap 중 $spent를 썼습니다. 상한을 올리면 실행이 계속됩니다.';
  }

  @override
  String get pipelineRunRaiseCap => '상한 올리기';

  @override
  String get pipelineRunRaiseCapTitle => '실행의 비용 상한 올리기';

  @override
  String get pipelineRunCapRaised => '상한을 올렸습니다. 곧 실행이 계속됩니다.';

  @override
  String get goalLaunchChecks => '검사';

  @override
  String get goalLaunchChecksHelp => '목표가 끝나기 전에 통과해야 하는 명령입니다. 선택 사항입니다.';

  @override
  String get goalLaunchFresh => '구간마다 새로 시작';

  @override
  String get goalLaunchFreshHelp => '각 실행은 대화 기록 없이, 목표와 그 메모만으로 시작합니다.';

  @override
  String get goalLaunchAssume => '아무도 답하지 않으면 스스로 답하기';

  @override
  String get goalLaunchAssumeHelp =>
      '10분 동안 답이 없으면 정지 조건이 허용하는 한, 에이전트가 가정을 밝히고 계속 진행합니다.';

  @override
  String workFeedLimitParkOutcomeResumed(String provider, String time) {
    return '$time에 $provider 사용량 한도 이후 다시 시작했습니다.';
  }

  @override
  String workFeedLimitParkOutcomeCancelled(String provider, String time) {
    return '$time에 취소되었습니다. $provider 사용량 한도 이후 다시 시작하지 않았습니다.';
  }

  @override
  String workFeedLimitParkOutcomeExpired(String provider, String time) {
    return '$time에 $provider 사용량 한도 이후 다시 시작하지 않고 만료되었습니다.';
  }

  @override
  String workFeedLimitParkOutcomeSkipped(String provider, String time) {
    return '$provider 사용량 한도 이후 다시 시작하지 않았습니다 ($time).';
  }

  @override
  String workFeedCommandRefusedNamed(String command) {
    return '/$command 명령을 서버가 거부했습니다.';
  }

  @override
  String get improvementRefusalQueued => '이 대화에 대한 리뷰가 이미 실행을 기다리고 있습니다.';

  @override
  String get workRefusalWakeQueueFull =>
      '이곳에서 기다리는 깨우기가 너무 많습니다. 일부가 실행된 뒤에 다시 시도하세요.';

  @override
  String workFeedCapRaised(String person, String oldCap, String newCap) {
    return '$person이(가) 보류된 파이프라인 실행의 지출 상한을 $oldCap에서 $newCap로 올렸습니다.';
  }

  @override
  String get workFeedPersonUnknown => '어떤 사람';

  @override
  String workFeedApplyIncomplete(String skill) {
    return '스킬 $skill에 대한 승인된 변경을 마치지 못했습니다. 그 사이 스킬이 바뀌었기 때문입니다. 제안은 되돌려졌습니다.';
  }

  @override
  String get workFeedOpenImprovement => '개선안 열기';

  @override
  String heldSteeringLimitHeader(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '사용량 한도에서 보류된 메시지 $count건',
      one: '사용량 한도에서 보류된 메시지 1건',
    );
    return '$_temp0';
  }

  @override
  String get heldSteeringLimitNote =>
      '이 메시지는 실행을 대신하는 사람이 다시 시작하면 전송됩니다. 재설정 후 7일 안에 다시 시작되지 않으면 그 사람을 위해 보류됩니다.';

  @override
  String get wakeKindRuleFolded => '같은 감시의 이후 이벤트가 그 자리를 대신했습니다.';

  @override
  String goalCardWaitingNext(String time) {
    return '자신이 설정한 것을 기다리는 중 · $time까지 다시 확인';
  }

  @override
  String raiseCapAtMost(String max) {
    return '$max 이하로 입력하세요.';
  }

  @override
  String raiseCapNowAt(String cap) {
    return '상한은 이제 $cap입니다.';
  }

  @override
  String get scheduleWakeReasonSchedule => '예약 시간';

  @override
  String get scheduleWakeReasonWatch => '감시';

  @override
  String get scheduleWakeReasonLimitReset => '사용량 한도 초기화 후';

  @override
  String get scheduleWakeStatePending => '대기 중';

  @override
  String get scheduleWakeStateHeld => '보류됨';

  @override
  String get scheduleWakeStateClaimed => '시작 중';

  @override
  String get scheduleWakeStateDelivered => '전달됨';

  @override
  String get scheduleWakeStateSkipped => '건너뜀';

  @override
  String get scheduleWakeStateExpired => '만료됨';

  @override
  String get scheduleWakeStateCancelled => '취소됨';

  @override
  String scheduleWakeLine(String reason, String state) {
    return '$reason · $state';
  }

  @override
  String scheduleWakeExit(int code) {
    return '종료 코드 $code';
  }

  @override
  String scheduleWakeEvents(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '이벤트 $count건',
      one: '이벤트 1건',
    );
    return '$_temp0';
  }

  @override
  String get scheduleWakesNone => '아직 깨우기가 없습니다.';

  @override
  String get scheduleWakesOlder => '이전 항목 보기';

  @override
  String get improvementCandidateStaged =>
      '제안된 스킬은 별도의 개정본으로 저장됩니다. 평가해도 현재 스킬은 바뀌지 않으며, 제안이 수락될 때만 스킬이 바뀝니다.';

  @override
  String goalNextWaitingFallback(String time) {
    return '기다리던 것이 도착하면 계속하고, 아무것도 도착하지 않으면 $time에 다시 확인합니다.';
  }

  @override
  String get steeringRefusalHeldByLimit =>
      '사용량 한도 일시 중지가 보류한 메시지는 기다리는 동안 직접 보낼 수 없습니다.';

  @override
  String steeringRefusalHeldByLimitAt(String time) {
    return '사용량 한도 일시 중지가 보류한 메시지는 기다리는 동안 직접 보낼 수 없습니다. 한도는 $time에 초기화됩니다.';
  }

  @override
  String heldSteeringLimitResetsAt(String time) {
    return '사용량 한도는 $time에 재설정됩니다. 이 메시지는 실행을 대신하는 사람이 다시 시작하면 전송됩니다.';
  }

  @override
  String heldSteeringFromPerson(String name) {
    return '$name의 메시지';
  }

  @override
  String get heldSteeringFromSomeoneElse => '다른 사람의 메시지';

  @override
  String get heldSteeringOnlyWriterSends => '보류된 메시지는 작성한 사람만 보낼 수 있습니다.';

  @override
  String get steeringRefusalNotYours =>
      '이 보류된 메시지는 다른 사람의 것입니다. 작성한 사람만 보낼 수 있습니다.';

  @override
  String improvementEvaluationSolved(
    int pairedRuns,
    int candidateSolved,
    int baselineSolved,
  ) {
    String _temp0 = intl.Intl.pluralLogic(
      pairedRuns,
      locale: localeName,
      other: '짝을 이룬 실행 $pairedRuns건에서',
      one: '짝을 이룬 실행 1건에서',
    );
    return '$_temp0 변경은 $candidateSolved건을, 현재 스킬은 $baselineSolved건을 해결했습니다.';
  }

  @override
  String improvementEvaluationWorse(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '작업 $count개가 변경 후 더 나빠졌습니다.',
      one: '1개 작업이 변경 후 더 나빠졌습니다.',
    );
    return '$_temp0';
  }

  @override
  String improvementEvaluationCostlier(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '작업 $count개가 변경 후 비용이 더 들었습니다.',
      one: '1개 작업이 변경 후 비용이 더 들었습니다.',
    );
    return '$_temp0';
  }

  @override
  String improvementEvaluationHarnessErrors(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '변경 실행 $count건에서 하네스 오류가 발생했습니다.',
      one: '변경 실행 1건에서 하네스 오류가 발생했습니다.',
    );
    return '$_temp0';
  }

  @override
  String get improvementEvaluationIncomplete => '평가가 전체 실행으로 끝나지 않았습니다.';

  @override
  String workFeedLimitParkExpires(String time) {
    return '$time에 만료';
  }

  @override
  String workFeedSchedulePaused(String person, String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'unnamed': '$person이(가) 이 대화의 에이전트 일정을 일시정지했습니다.',
      'other': '$person이(가) $agent의 일정을 일시정지했습니다.',
    });
    return '$_temp0';
  }

  @override
  String get goalCardApproveNotYours =>
      '이 목표의 완료를 승인할 수 있는 사람은 파이프라인 실행을 시작한 사람뿐입니다.';

  @override
  String get goalCardObjective => '목표';

  @override
  String scheduleSpentWithChain(String spent, String cap) {
    return '$spent / $cap, 체인의 모든 일정을 합산';
  }

  @override
  String get ccLoading => '로드 중';

  @override
  String get ccProgress => '진행률';

  @override
  String get ccBreadcrumb => '탐색 경로';

  @override
  String get ccDialog => '대화 상자';

  @override
  String get ccResize => '크기 조정';

  @override
  String ccUnverifiedLabel(String label) {
    return '$label (확인되지 않음)';
  }

  @override
  String prRowSelect(String title) {
    return '$title 선택';
  }

  @override
  String get prTableSelectAll => '모든 풀 리퀘스트 선택';

  @override
  String get generalSectionWakes => '깨우기';

  @override
  String wakeHeaderChip(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '깨우기 $count건',
      one: '깨우기 1건',
    );
    return '$_temp0';
  }

  @override
  String wakeHeaderChipHeld(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '보류 $count건',
      one: '보류 1건',
    );
    return '$_temp0';
  }

  @override
  String wokeByLabel(String origin) {
    return '$origin(으)로 깨어남';
  }

  @override
  String turnFindingsSummary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '발견 항목 $count건',
      one: '발견 항목 1건',
    );
    return '$_temp0';
  }

  @override
  String turnBugsSummary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '버그 $count건',
      one: '버그 1건',
    );
    return '$_temp0';
  }

  @override
  String turnFindingsOpenCount(int count) {
    return '$count건 미해결';
  }

  @override
  String findingStatusByActor(String status, String actor) {
    return '$actor님이 $status 처리';
  }

  @override
  String get documents => '문서';

  @override
  String get documentsRecent => '최근';

  @override
  String get documentsMine => '내 문서';

  @override
  String get documentsSharedWithMe => '나와 공유됨';

  @override
  String get documentsRecentlyDeleted => '최근 삭제됨';

  @override
  String get documentsViewRecentlyDeleted => 'View recently deleted documents';

  @override
  String get documentsNewDocument => '새 문서';

  @override
  String get documentsNewCanvas => '새 캔버스';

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
  String get documentsPinned => '고정됨';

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
  String get documentShare => '공유';

  @override
  String get documentShareMenu => '공유…';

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
  String get documentDelete => '삭제';

  @override
  String get documentRestore => '복원';

  @override
  String get documentDeletePermanently => 'Delete permanently';

  @override
  String get documentDeleteConfirmTitle => 'Delete document permanently?';

  @override
  String documentDeleteConfirmBody(String title) {
    return 'This permanently deletes \"$title\" and its revision history.';
  }

  @override
  String get documentEditorEdit => '편집';

  @override
  String get documentEditorSplit => '분할';

  @override
  String get documentEditorPreview => '미리보기';

  @override
  String get documentSaving => '저장 중…';

  @override
  String get documentSaved => '저장됨';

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
  String get documentCanvasToolSelect => '선택';

  @override
  String get documentCanvasToolHand => '손 도구';

  @override
  String get documentCanvasToolDraw => '그리기';

  @override
  String get documentCanvasToolEraser => '지우개';

  @override
  String get documentCanvasToolArrow => '화살표';

  @override
  String get documentCanvasToolText => '텍스트';

  @override
  String get documentCanvasToolRectangle => '사각형';

  @override
  String get documentCanvasToolEllipse => '타원';

  @override
  String get documentCanvasToolDiamond => '마름모';

  @override
  String get documentCanvasToolLine => '선';

  @override
  String get documentCanvasToolLaser => '레이저 포인터';

  @override
  String get documentCanvasToolFill => '채우기';

  @override
  String get documentCanvasToolEmbed => '임베드';

  @override
  String documentCanvasFileTooLarge(String name, int megabytes) {
    return '$name은(는) 너무 큽니다. 캔버스는 최대 ${megabytes}MB 크기의 파일을 받을 수 있습니다.';
  }

  @override
  String documentCanvasUploadsTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '파일 $count개 업로드 중',
    );
    return '$_temp0';
  }

  @override
  String documentCanvasUploadsDoneTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '파일 $count개 업로드 완료',
    );
    return '$_temp0';
  }

  @override
  String documentCanvasUploadProgress(String sent, String total) {
    return '$sent / $total';
  }

  @override
  String get documentCanvasUploadWaiting => '대기 중';

  @override
  String get documentCanvasUploadPaused => '일시정지됨';

  @override
  String get documentCanvasUploadPause => '업로드 일시정지';

  @override
  String get documentCanvasUploadResume => '업로드 재개';

  @override
  String get documentCanvasUploadCancel => '업로드 취소';

  @override
  String get documentCanvasToolLock => '그린 후에도 도구 유지';

  @override
  String get documentCanvasMoreTools => '더 많은 도구';

  @override
  String get documentCanvasMoreActions => '더 많은 작업';

  @override
  String get documentCanvasStyle => '스타일';

  @override
  String get documentCanvasOrder => '순서';

  @override
  String get documentCanvasBringToFront => '맨 앞으로 가져오기';

  @override
  String get documentCanvasBringForward => '앞으로 가져오기';

  @override
  String get documentCanvasSendBackward => '뒤로 보내기';

  @override
  String get documentCanvasSendToBack => '맨 뒤로 보내기';

  @override
  String get documentCanvasAlign => '정렬';

  @override
  String get documentCanvasAlignLeft => '왼쪽 정렬';

  @override
  String get documentCanvasAlignCenterHorizontal => '가로 가운데 정렬';

  @override
  String get documentCanvasAlignRight => '오른쪽 정렬';

  @override
  String get documentCanvasAlignTop => '위쪽 정렬';

  @override
  String get documentCanvasAlignCenterVertical => '세로 가운데 정렬';

  @override
  String get documentCanvasAlignBottom => '아래쪽 정렬';

  @override
  String get documentCanvasDistributeHorizontal => '가로 간격 균등 분배';

  @override
  String get documentCanvasDistributeVertical => '세로 간격 균등 분배';

  @override
  String get documentCanvasGroup => '그룹화';

  @override
  String get documentCanvasUngroup => '그룹 해제';

  @override
  String get documentCanvasLink => '링크';

  @override
  String get documentCanvasLock => '잠그기';

  @override
  String get documentCanvasUnlock => '잠금 해제';

  @override
  String get documentCanvasStrokeColor => '선 색';

  @override
  String get documentCanvasBackgroundColor => '배경색';

  @override
  String get documentCanvasColorTransparent => '투명';

  @override
  String get documentCanvasOpacity => '불투명도';

  @override
  String get documentCanvasSolid => '단색';

  @override
  String get documentCanvasStrokeWidth => '선 두께';

  @override
  String get documentCanvasWidthThin => '얇게';

  @override
  String get documentCanvasWidthMedium => '보통';

  @override
  String get documentCanvasWidthBold => '두껍게';

  @override
  String get documentCanvasWidthExtraBold => '아주 두껍게';

  @override
  String get documentCanvasStrokeStyle => '선 스타일';

  @override
  String get documentCanvasStrokeDashed => '파선';

  @override
  String get documentCanvasStrokeDotted => '점선';

  @override
  String get documentCanvasEdges => '모서리';

  @override
  String get documentCanvasSharp => '날카롭게';

  @override
  String get documentCanvasRound => '둥글게';

  @override
  String get documentCanvasArrowType => '화살표 유형';

  @override
  String get documentCanvasArrowSharpElbow => '날카로운 직각 꺾임';

  @override
  String get documentCanvasArrowheadStart => '시작 화살촉';

  @override
  String get documentCanvasArrowheadEnd => '끝 화살촉';

  @override
  String get documentCanvasArrowheadNone => '없음';

  @override
  String get documentCanvasArrowheadBar => '막대';

  @override
  String get documentCanvasArrowheadDot => '점';

  @override
  String get documentCanvasArrowheadTriangle => '삼각형';

  @override
  String get documentCanvasFont => '글꼴';

  @override
  String get documentCanvasFontNormal => '기본';

  @override
  String get documentCanvasFontCode => '코드';

  @override
  String get documentCanvasFontSize => '글자 크기';

  @override
  String get documentCanvasSizeSmall => '작게';

  @override
  String get documentCanvasSizeMedium => '보통';

  @override
  String get documentCanvasSizeLarge => '크게';

  @override
  String get documentCanvasSizeExtraLarge => '아주 크게';

  @override
  String get documentCanvasTextAlign => '텍스트 정렬';

  @override
  String get documentCanvasTextAlignCenter => '가운데 정렬';

  @override
  String get documentCanvasTextAlignMiddle => '세로 가운데 정렬';

  @override
  String get documentCanvasLinkEdit => '링크 편집';

  @override
  String get documentCanvasFindHint => '캔버스에서 찾기';

  @override
  String documentCanvasFindCount(int current, int total) {
    return '$total개 중 $current번째';
  }

  @override
  String get documentCanvasFindNoResults => '결과 없음';

  @override
  String get documentCanvasFindPrevious => '이전 일치 항목';

  @override
  String get documentCanvasFindNext => '다음 일치 항목';

  @override
  String get documentCanvasMinimap => '미니맵';

  @override
  String get documentCanvasMinimapShow => '미니맵 표시';

  @override
  String get documentCanvasMinimapHide => '미니맵 숨기기';

  @override
  String get documentCanvasExitZenMode => 'Zen 모드 종료';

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
  String get documentRoleOwner => '소유자';

  @override
  String get documentRoleEditor => '편집자';

  @override
  String get documentRoleViewer => '뷰어';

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
      '편집하는 동안 이 문서가 다른 곳에서 변경되었습니다. 유지할 버전을 선택하세요.';

  @override
  String get documentConflictKeepMine => '내 버전 유지';

  @override
  String get documentConflictLoadLatest => '최신 버전 불러오기';

  @override
  String get documentSaveFailed => '저장되지 않음';

  @override
  String documentBlockHeading(int level) {
    return '제목 $level';
  }

  @override
  String get documentBlockCallout => '콜아웃';

  @override
  String get documentImagesFileType => '이미지';

  @override
  String get documentIconFileText => '문서';

  @override
  String get documentIconWorkflow => '워크플로';

  @override
  String get documentIconRocket => '출시';

  @override
  String get documentIconLayers => '아키텍처';

  @override
  String get documentIconCode => '코드';

  @override
  String get documentIconTerminal => '터미널';

  @override
  String get documentIconCpu => '컴퓨팅';

  @override
  String get documentIconNetwork => '네트워크';

  @override
  String get documentIconBug => '버그';

  @override
  String get documentIconShield => '보안';

  @override
  String get documentIconKeyRound => '액세스 키';

  @override
  String get documentIconCompass => '로드맵';

  @override
  String get documentIconBookMarked => '핸드북';

  @override
  String get documentIconNotebookText => '노트';

  @override
  String get documentIconLightbulb => '아이디어';

  @override
  String get documentIconSparkles => 'AI';

  @override
  String get documentIconBot => '에이전트';

  @override
  String get documentIconTarget => '목표';

  @override
  String get documentIconFlag => '마일스톤';

  @override
  String get documentIconFlame => '인기';

  @override
  String get documentIconTrophy => '성과';

  @override
  String get documentIconUsers => '팀';

  @override
  String get documentIconFolder => '컬렉션';

  @override
  String get documentIconGlobe => '공개';

  @override
  String get triggerEventReviewBecameStale => '리뷰가 오래됨';

  @override
  String get triggerReviewBecameStaleHelp => '새 커밋으로 인해 활성 PR 리뷰가 무효화되었습니다.';

  @override
  String get reviewSeverityCritical => '치명적';

  @override
  String get reviewSeverityMajor => '주요';

  @override
  String get reviewSeverityMinor => '경미';

  @override
  String get reviewSeverityTrivial => '사소';

  @override
  String get reviewSeverityInfo => '정보';

  @override
  String get reviewVerdictShip => '승인';

  @override
  String get reviewVerdictHold => '보류';

  @override
  String get reviewVerdictBlock => '차단';

  @override
  String get reviewSuggestedChange => '제안된 변경 사항';

  @override
  String get reviewFilters => '필터';

  @override
  String get reviewClearFilters => '지우기';

  @override
  String get reviewFindingReply => '답글';

  @override
  String get settingsLabs => 'Labs';

  @override
  String get settingsLabsDescription =>
      '완성되기 전에 미리 써 볼 수 있는 기능입니다. 각 기능을 끄면 작업 내용이 어떻게 되는지 함께 표시됩니다.';

  @override
  String get settingsLabsEmptyTitle => '지금 써 볼 수 있는 기능이 없습니다';

  @override
  String get settingsLabsEmptyDescription =>
      '아직 테스트 중인 기능은 자체 스위치와 함께 여기에 표시됩니다. 이 버전의 모든 기능은 이미 모든 사용자에게 켜져 있습니다.';

  @override
  String get settingsLabsStageAlpha => '알파';

  @override
  String get settingsLabsStageBeta => '베타';

  @override
  String get settingsMaintenance => '유지 관리';

  @override
  String get settingsMaintenanceDescription =>
      '진단과 개인정보 보호, 백업, 이 서버에서 실행 중인 빌드를 관리합니다.';

  @override
  String settingsChangedCount(int count) {
    return '$count개 변경됨';
  }

  @override
  String get settingsRestoreDeviceDefaults => '기기 기본값 복원';

  @override
  String get settingsRestoreDeviceDefaultsTitle => '기기 기본값을 복원할까요?';

  @override
  String get settingsRestoreDeviceDefaultsConfirm => '기본값 복원';

  @override
  String get settingsRestoreDeviceDefaultsNothing => '이 페이지의 모든 설정이 이미 기본값입니다.';

  @override
  String get settingsDiagnosticsRestoreMessage =>
      '샌드박싱은 자동으로 선택된 백엔드로 다시 켜지고, 에이전트가 실행되는 동안 컴퓨터는 깨어 있으며, 로깅은 꺼집니다. 충돌 보고와 코드 diff 공유는 설정한 대로 유지됩니다. 이 기기의 설정만 변경됩니다.';

  @override
  String get desktopRestoreDefaultsMessage =>
      '트레이 아이콘이 다시 표시되고, 창을 닫아도 앱이 계속 실행되며, 로그인 시 실행하면 창이 열립니다. 앱의 로그인 시 실행 여부는 바뀌지 않습니다. 이 기기의 설정만 변경됩니다.';

  @override
  String get settingsDesktopAppOnly => '데스크톱 앱에서 사용할 수 있습니다.';

  @override
  String get settingsAudioOutputNeedsLibmpv =>
      '이 컴퓨터에 libmpv를 설치하고 앱을 다시 시작하면 소리가 재생될 출력 장치를 선택할 수 있습니다.';

  @override
  String get settingsUpdatesComeWithSite =>
      '브라우저는 이 사이트가 제공하는 버전을 실행하므로, 사이트가 업데이트되면 업데이트도 함께 적용됩니다.';

  @override
  String get newsfeedContentBlockingDesktopOnly =>
      '콘텐츠 차단은 데스크톱 앱의 내장 리더에서 작동합니다.';

  @override
  String get newsfeedReaderUnavailableHere =>
      '내장 리더는 여기에서 사용할 수 없습니다. 기사는 브라우저에서 열립니다.';

  @override
  String get newsfeedFilterListsNeedBlocking =>
      '필터 목록을 사용하려면 광고 및 추적기 차단을 켜세요.';

  @override
  String get newsfeedTrustedSitesNeedBlocking =>
      '신뢰할 수 있는 사이트를 고르려면 광고 및 추적기 차단을 켜세요.';

  @override
  String get notificationsOffSoundReason => '소리를 고르려면 알림을 켜세요.';

  @override
  String get notificationsOffScheduleReason => '알림이 도착하는 시간을 설정하려면 알림을 켜세요.';

  @override
  String get notificationsOffEventsReason => '어떤 이벤트를 알림으로 받을지 고르려면 알림을 켜세요.';

  @override
  String notificationsMutedReposOfTotal(int muted, int total) {
    return '$total개 중 $muted개 알림 끔';
  }

  @override
  String get notificationsQuietHoursWindow => '시간';

  @override
  String get notificationsQuietHoursWindowHint =>
      '시작 시간과 종료 시간을 24시간 형식으로 입력합니다.';

  @override
  String get settingsMembersInviteAdminOnly => '워크스페이스 관리자만 멤버를 초대할 수 있습니다.';

  @override
  String get accountPoolNeedsSecondAccount => '순환을 설정하려면 두 번째 계정을 추가하세요.';

  @override
  String get settingsSandboxBackendNeedsSandboxing => '백엔드를 고르려면 샌드박싱을 켜세요.';

  @override
  String get settingsPreviewSampleHeading => '검토 준비가 된 풀 리퀘스트';

  @override
  String get settingsPreviewSampleBody => '에이전트 두 개가 변경 작업을 마쳤고 모든 검사를 통과했습니다.';

  @override
  String get settingsPreviewSampleCaption => '리뷰어 한 명의 확인을 기다리는 중';

  @override
  String get settingsSearchHint => '설정 검색';

  @override
  String settingsSearchNoResults(String query) {
    return '“$query”와(과) 일치하는 설정이 없습니다.';
  }

  @override
  String get settingsSearchClear => '검색 지우기';

  @override
  String get scmMenuPull => '풀';

  @override
  String get scmMenuPush => '푸시';

  @override
  String get scmMenuFetch => '페치';

  @override
  String get scmMenuCommitStaged => '스테이징된 항목 커밋';

  @override
  String get scmMenuCommitAll => '모든 변경 사항 커밋';

  @override
  String get scmMenuUndoLastCommit => '마지막 커밋 되돌리기';

  @override
  String get scmMenuAmend => '수정';

  @override
  String get scmMenuAmendStaged => '스테이징된 항목으로 수정';

  @override
  String get scmMenuAmendAll => '모든 변경 사항으로 수정';

  @override
  String get scmMenuCopyPatch => '패치로 복사';

  @override
  String get scmMenuPullPush => '풀, 푸시';

  @override
  String get scmMenuSync => '동기화';

  @override
  String get scmMenuPullRebase => '풀 (리베이스)';

  @override
  String get scmMenuFetchPrune => '페치 (정리)';

  @override
  String get scmMenuBranch => '브랜치';

  @override
  String get scmMenuMerge => '병합…';

  @override
  String get scmMenuRebase => '리베이스…';

  @override
  String get scmMenuCreate => '만들기…';

  @override
  String get scmMenuRename => '이름 바꾸기…';

  @override
  String get scmMenuDelete => '삭제…';

  @override
  String get scmMenuDeleteRemote => '원격에서 삭제…';

  @override
  String get scmMenuStash => '스태시';

  @override
  String get scmMenuStashUntracked => '스태시 (추적되지 않은 파일 포함)';

  @override
  String get scmMenuStashStaged => '스테이징된 항목 스태시';

  @override
  String get scmMenuStashApplyLatest => '최신 항목 적용';

  @override
  String get scmMenuStashApply => '적용…';

  @override
  String get scmMenuStashPopLatest => '최신 항목 꺼내기';

  @override
  String get scmMenuStashPop => '꺼내기…';

  @override
  String get scmMenuStashDrop => '삭제…';

  @override
  String get scmMenuStashDropAll => '모두 삭제…';

  @override
  String get scmPickMergeBranch => '병합할 브랜치 선택';

  @override
  String get scmPickRebaseBranch => '리베이스할 브랜치 선택';

  @override
  String get scmRenameBranchTitle => '브랜치 이름 바꾸기';

  @override
  String get scmPickDeleteBranch => '삭제할 브랜치 선택';

  @override
  String get scmPickDeleteRemoteBranch => '삭제할 원격 브랜치 선택';

  @override
  String get scmCreateTagTitle => '태그 만들기';

  @override
  String get scmTagName => '태그 이름';

  @override
  String get scmTagMessage => '메시지 (선택 사항)';

  @override
  String get scmPickDeleteTag => '삭제할 태그 선택';

  @override
  String get scmPickDeleteRemoteTag => '원격에서 삭제할 태그 선택';

  @override
  String get scmPickStashApply => '적용할 스태시 선택';

  @override
  String get scmPickStashPop => '꺼낼 스태시 선택';

  @override
  String get scmPickStashDrop => '삭제할 스태시 선택';

  @override
  String get scmNoStashes => '스태시 없음';

  @override
  String get scmNothingToPick => '선택할 항목이 없음';

  @override
  String get scmDeleteUnmergedTitle => '병합되지 않은 브랜치를 삭제할까요?';

  @override
  String scmDeleteUnmergedBody(String branch) {
    return '⁨$branch⁩에는 다른 브랜치에 없는 커밋이 있습니다. 삭제하면 이 커밋이 사라집니다.';
  }

  @override
  String get scmDeleteRemoteBranchTitle => '원격 브랜치를 삭제할까요?';

  @override
  String scmDeleteRemoteBranchBody(String branch) {
    return '⁨$branch⁩이(가) 원격에서 모든 사용자에게 제거됩니다.';
  }

  @override
  String get scmDeleteRemoteTagTitle => '원격의 태그를 삭제할까요?';

  @override
  String scmDeleteRemoteTagBody(String tag) {
    return '⁨$tag⁩이(가) 원격에서 모든 사용자에게 제거됩니다.';
  }

  @override
  String get scmDropStashTitle => '스태시를 삭제할까요?';

  @override
  String get scmDropStashBody => '이 스태시의 변경 사항이 사라집니다.';

  @override
  String get scmDropAllStashesTitle => '모든 스태시를 삭제할까요?';

  @override
  String get scmDropAllStashesBody => '이 체크아웃의 모든 스태시에 있는 변경 사항이 사라집니다.';

  @override
  String get scmDrop => '삭제';

  @override
  String get scmPulled => '풀 완료';

  @override
  String get scmUpToDate => '이미 최신 상태입니다';

  @override
  String get scmPullFailed => '풀 실패';

  @override
  String get scmFetched => '페치 완료';

  @override
  String get scmCommitUndone => '마지막 커밋을 되돌렸습니다';

  @override
  String scmMerged(String ref) {
    return '⁨$ref⁩ 병합됨';
  }

  @override
  String scmRebased(String ref) {
    return '⁨$ref⁩(으)로 리베이스됨';
  }

  @override
  String scmBranchRenamed(String branch) {
    return '⁨$branch⁩(으)로 이름 바뀜';
  }

  @override
  String scmBranchDeleted(String branch) {
    return '⁨$branch⁩ 삭제됨';
  }

  @override
  String scmRemoteBranchDeleted(String branch) {
    return '원격의 ⁨$branch⁩ 삭제됨';
  }

  @override
  String scmTagCreated(String tag) {
    return '태그 ⁨$tag⁩ 만들어짐';
  }

  @override
  String scmTagDeleted(String tag) {
    return '태그 ⁨$tag⁩ 삭제됨';
  }

  @override
  String scmRemoteTagDeleted(String tag) {
    return '원격의 태그 ⁨$tag⁩ 삭제됨';
  }

  @override
  String get scmStashed => '스태시 완료';

  @override
  String get scmStashApplied => '스태시를 적용했습니다';

  @override
  String get scmStashDropped => '스태시를 삭제했습니다';

  @override
  String get scmStashesDropped => '모든 스태시를 삭제했습니다';

  @override
  String get scmStashConflict => '충돌과 함께 적용됨. 파일에서 충돌을 해결하세요. 스태시는 유지되었습니다.';

  @override
  String get scmCommitMessageNeeded => '먼저 커밋 메시지를 입력하세요';

  @override
  String get scmNoPatch => '복사할 변경 사항이 없음';

  @override
  String get scmActionFailed => 'Git이 작업을 수행하지 못했습니다';

  @override
  String get scmRefusalNoWorktree => '이 공간에는 저장소의 체크아웃이 없습니다';

  @override
  String get scmRefusalDetached => '먼저 브랜치를 체크아웃하세요';

  @override
  String get scmRefusalInvalidName => '사용할 수 없는 이름입니다';

  @override
  String get scmRefusalUnknownRef => '더 이상 존재하지 않습니다';

  @override
  String get scmRefusalExists => '이미 사용 중인 이름입니다';

  @override
  String get scmRefusalDirty => '먼저 변경 사항을 커밋하거나 버리세요';

  @override
  String get scmRefusalConflict => '충돌이 발생하므로 아무것도 변경하지 않았습니다';

  @override
  String get scmRefusalNothingToUndo => '되돌아갈 이전 커밋이 없습니다';

  @override
  String get scmRefusalCurrentBranch => '먼저 다른 브랜치로 전환하세요';

  @override
  String get scmRefusalNotMerged => '병합되지 않은 커밋이 있는 브랜치입니다';

  @override
  String get scmRefusalDefaultBranch => '기본 브랜치는 여기서 삭제할 수 없습니다';

  @override
  String get scmRefusalStackLayer => '이 브랜치는 스택의 일부입니다';

  @override
  String get scmRefusalNothingToStash => '스태시할 변경 사항이 없음';

  @override
  String get scmRefusalSharedStash => '이 체크아웃에서는 스태시를 사용할 수 없습니다';

  @override
  String get scmRefusalTooLarge => '변경 사항이 너무 커서 복사할 수 없습니다';
}
