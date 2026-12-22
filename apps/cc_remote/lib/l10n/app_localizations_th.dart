// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Thai (`th`).
class AppLocalizationsTh extends AppLocalizations {
  AppLocalizationsTh([String locale = 'th']) : super(locale);

  @override
  String get appTitle => 'Control Center';

  @override
  String get back => 'กลับ';

  @override
  String get cancel => 'ยกเลิก';

  @override
  String get retry => 'ลองใหม่';

  @override
  String get tryAgain => 'ลองอีกครั้ง';

  @override
  String get settings => 'การตั้งค่า';

  @override
  String get refresh => 'รีเฟรช';

  @override
  String get approve => 'อนุมัติ';

  @override
  String get deny => 'ปฏิเสธ';

  @override
  String get continueLabel => 'ดำเนินการต่อ';

  @override
  String get agentQuestionHeader => 'คำถามสำหรับคุณ';

  @override
  String get agentQuestionAnsweredLabel => 'ตอบแล้ว';

  @override
  String get agentQuestionSkip => 'ข้าม';

  @override
  String get agentQuestionSkippedLabel => 'ข้ามแล้ว';

  @override
  String get agentQuestionFreeformHint => 'พิมพ์คำตอบของคุณ…';

  @override
  String get agentApprovalRequired => 'ต้องอนุมัติ';

  @override
  String get copyCommand => 'คัดลอกคำสั่ง';

  @override
  String get approveAndRemember => 'อนุมัติ 8 ชั่วโมง';

  @override
  String get decline => 'ปฏิเสธ';

  @override
  String get confirm => 'ยืนยัน';

  @override
  String get send => 'ส่ง';

  @override
  String get close => 'ปิด';

  @override
  String get expand => 'ขยาย';

  @override
  String get zoomIn => 'ซูมเข้า';

  @override
  String get zoomOut => 'ซูมออก';

  @override
  String get resetZoom => 'รีเซ็ตซูม';

  @override
  String get scanQrPrompt =>
      'สแกนรหัส QR จาก Control Center เพื่อจับคู่โทรศัพท์นี้';

  @override
  String get scanQrHelp =>
      'เปิดกล้องแล้วเล็งไปที่ QR ที่แสดงใน Control Center โทรศัพท์นี้เชื่อมต่อโดยตรงผ่านลิงก์ส่วนตัว';

  @override
  String get connectingToMac => 'กำลังเชื่อมต่อกับ Control Center…';

  @override
  String get connectingDetail => 'กำลังสร้างลิงก์โดยตรงที่ปลอดภัย';

  @override
  String get identityChangedTitle => 'ตัวตนของเซิร์ฟเวอร์เปลี่ยนแล้ว';

  @override
  String get identityChangedBody =>
      'เซิร์ฟเวอร์นี้ไม่ตรงกับตัวตนที่บันทึกตอนจับคู่ อาจหมายความว่าเซิร์ฟเวอร์ถูกติดตั้งใหม่ — หรือมีสิ่งใดกำลังดักการเชื่อมต่อ เพื่อความปลอดภัย อุปกรณ์นี้จะไม่เชื่อมต่อ ลบการจับคู่ แล้วสแกนรหัส QR ใหม่จาก Control Center เพื่อจับคู่อีกครั้ง';

  @override
  String get removePairing => 'ลบการจับคู่';

  @override
  String get couldntConnect => 'เชื่อมต่อไม่ได้';

  @override
  String get pendingPairingTitle => 'เชื่อมต่อเซิร์ฟเวอร์นี้หรือไม่?';

  @override
  String get pendingPairingBody =>
      'มีลิงก์ขอให้ Control Center จับคู่กับเซิร์ฟเวอร์นี้ ดำเนินการต่อเฉพาะเมื่อคุณเป็นผู้เริ่มเอง';

  @override
  String get connect => 'เชื่อมต่อ';

  @override
  String get failureNotPaired =>
      'ยังไม่ได้จับคู่ — สแกนรหัส QR จาก Control Center';

  @override
  String get failureUnreachable =>
      'เข้าถึงเซิร์ฟเวอร์ไม่ได้ทุกเส้นทาง — ตรวจว่าเซิร์ฟเวอร์กำลังทำงาน หรือลองเครือข่ายเดียวกัน';

  @override
  String get failureIdentityChanged =>
      'ตัวตนของเซิร์ฟเวอร์เปลี่ยนแล้ว — หากติดตั้งใหม่ ให้จับคู่อุปกรณ์นี้อีกครั้ง';

  @override
  String get failureAuthRejected =>
      'เซิร์ฟเวอร์ปฏิเสธอุปกรณ์นี้ — จับคู่ใหม่จาก Control Center';

  @override
  String get failureUnknown => 'เชื่อมต่อไม่ได้ — แตะเพื่อลองใหม่';

  @override
  String get statusConnected => 'เชื่อมต่อแล้ว';

  @override
  String get statusConnecting => 'กำลังเชื่อมต่อ';

  @override
  String get statusOffline => 'ออฟไลน์';

  @override
  String get statusIdentityMismatch => 'ตัวตนไม่ตรง';

  @override
  String get statusNotPaired => 'ยังไม่ได้จับคู่';

  @override
  String get statusConfirmPairing => 'ยืนยันการจับคู่';

  @override
  String get connectionFailed => 'การเชื่อมต่อล้มเหลว';

  @override
  String get identityMismatchBanner =>
      'ตัวตนของเซิร์ฟเวอร์เปลี่ยนแล้ว — หยุดการเชื่อมต่อแล้ว จับคู่อุปกรณ์นี้อีกครั้งเพื่อดำเนินการต่อ';

  @override
  String get tabInbox => 'อินบ็อกซ์';

  @override
  String get tabTickets => 'ทิกเก็ต';

  @override
  String get tabChat => 'แชท';

  @override
  String get tabPrs => 'PRs';

  @override
  String get tabCalendar => 'ปฏิทิน';

  @override
  String get tabNews => 'ข่าว';

  @override
  String tabWaitingCount(String label, int count) {
    return '$label รอ $count รายการ';
  }

  @override
  String get updateAvailable => 'มี Control Center เวอร์ชันใหม่แล้ว';

  @override
  String get appearance => 'ลักษณะ';

  @override
  String get language => 'ภาษา';

  @override
  String get device => 'อุปกรณ์';

  @override
  String get themeSystem => 'ระบบ';

  @override
  String get themeLight => 'สว่าง';

  @override
  String get themeDark => 'มืด';

  @override
  String get languageSystem => 'ระบบ';

  @override
  String get disconnectTapAgain =>
      'แตะอีกครั้งเพื่อยกเลิกการเชื่อมต่ออุปกรณ์นี้จาก Control Center';

  @override
  String get disconnectDevice => 'ยกเลิกการเชื่อมต่ออุปกรณ์นี้';

  @override
  String get disconnect => 'ยกเลิกการเชื่อมต่อ';

  @override
  String get chooseWorkspace => 'เลือกเวิร์กสเปซ';

  @override
  String get workspaces => 'เวิร์กสเปซ';

  @override
  String get workspacesLoadFailed => 'โหลดเวิร์กสเปซไม่ได้';

  @override
  String get noWorkspacesYet => 'ยังไม่มีเวิร์กสเปซ';

  @override
  String selectWorkspace(String name) {
    return 'เลือก $name';
  }

  @override
  String get inboxLoadFailed => 'โหลดอินบ็อกซ์ไม่ได้';

  @override
  String get allCaughtUp => 'ตามทันหมดแล้ว';

  @override
  String get inboxNothingWaiting =>
      'ไม่มีรายการถูกบล็อก และไม่มีพูลรีเควสต์รอคุณ';

  @override
  String get blocked => 'ถูกบล็อก';

  @override
  String get sectionNeedsYourReview => 'รอรีวิวจากคุณ';

  @override
  String get sectionReturnedToYou => 'ส่งกลับมาให้คุณ';

  @override
  String get sectionApprovedAndReady => 'อนุมัติแล้ว พร้อมรวม';

  @override
  String get sectionYourDrafts => 'ฉบับร่างของคุณ';

  @override
  String get sectionWaitingForReviewers => 'รอผู้รีวิว';

  @override
  String get sectionMergingAndMerged => 'กำลังรวมและเพิ่งรวมแล้ว';

  @override
  String get sectionWaitingForAuthor => 'รอผู้เขียน';

  @override
  String waitingAgo(String ago) {
    return 'รอมา $ago';
  }

  @override
  String get openConversation => 'เปิดการสนทนา';

  @override
  String get calendarLoadFailed => 'โหลดปฏิทินไม่ได้';

  @override
  String get nothingScheduled => 'ไม่มีตาราง';

  @override
  String get calendarEmptyDescription =>
      'เหตุการณ์จากปฏิทินที่เชื่อมต่อจะปรากฏที่นี่';

  @override
  String get agenda => 'วาระ';

  @override
  String get syncCalendarsNow => 'ซิงค์ปฏิทินตอนนี้';

  @override
  String get event => 'เหตุการณ์';

  @override
  String get eventNotFound => 'ไม่พบเหตุการณ์';

  @override
  String get eventNotFoundDescription =>
      'อาจอยู่นอกช่วงวาระ หรือถูกลบที่ต้นทาง';

  @override
  String get joinMeeting => 'เข้าร่วมการประชุม';

  @override
  String attendeesCount(int count) {
    return 'ผู้เข้าร่วม ($count)';
  }

  @override
  String get details => 'รายละเอียด';

  @override
  String get allDay => 'ทั้งวัน';

  @override
  String get happeningNow => 'กำลังดำเนินอยู่';

  @override
  String inDuration(String duration) {
    return 'อีก $duration';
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
  String get attendeeAccepted => 'ตอบรับ';

  @override
  String get attendeeDeclined => 'ปฏิเสธ';

  @override
  String get attendeeMaybe => 'อาจไป';

  @override
  String get attendeeNoReply => 'ยังไม่ตอบ';

  @override
  String get organizer => 'ผู้จัด';

  @override
  String get calendarNoAccounts =>
      'เวิร์กสเปซนี้ยังไม่ได้เชื่อมต่อปฏิทิน เชื่อมต่อจากแอปเดสก์ท็อป — การลงชื่อเข้าใช้จะเก็บโทเค็นไว้บนเซิร์ฟเวอร์';

  @override
  String get calendarReauthNeeded =>
      'ต้องเชื่อมต่อบัญชีปฏิทินอีกครั้ง — ข้อมูลด้านล่างอาจไม่เป็นปัจจุบัน เชื่อมต่อใหม่จากแอปเดสก์ท็อป';

  @override
  String get spacesLoadFailed => 'โหลดสเปซไม่ได้';

  @override
  String get noSpaces => 'ไม่มีสเปซ';

  @override
  String get spacesEmptyDescription => 'สเปซในเวิร์กสเปซนี้จะปรากฏที่นี่';

  @override
  String get newSpaceFolder => 'โฟลเดอร์ใหม่';

  @override
  String get folderName => 'ชื่อโฟลเดอร์';

  @override
  String get renameSpaceFolder => 'เปลี่ยนชื่อโฟลเดอร์';

  @override
  String get deleteSpaceFolder => 'ลบโฟลเดอร์';

  @override
  String get moveSpaceToFolder => 'ย้ายไปยังโฟลเดอร์';

  @override
  String get removeSpaceFromFolder => 'นำออกจากโฟลเดอร์';

  @override
  String get spaceFolderActions => 'การดำเนินการของโฟลเดอร์';

  @override
  String get deleteFolderWithSpacesWarning =>
      'การลบพื้นที่อย่างถาวรจะนำข้อความและไดเรกทอรีงานของพื้นที่ออกสำหรับทุกคน ไม่สามารถยกเลิกการดำเนินการนี้ได้';

  @override
  String get deleteSpacesInFolder => 'ลบพื้นที่ในโฟลเดอร์นี้อย่างถาวร';

  @override
  String get deleteFolderAndSpaces => 'ลบโฟลเดอร์และพื้นที่';

  @override
  String get keepSpacesInFolder => 'มิฉะนั้น พื้นที่จะยังคงอยู่นอกโฟลเดอร์';

  @override
  String get create => 'สร้าง';

  @override
  String get otherSpaces => 'พื้นที่อื่น ๆ';

  @override
  String get folderUpdateFailed => 'อัปเดตโฟลเดอร์ไม่ได้';

  @override
  String get thread => 'เธรด';

  @override
  String get agentWorking => 'เอเจนต์กำลังทำงาน';

  @override
  String get messagesLoadFailed => 'โหลดข้อความไม่ได้';

  @override
  String get noMessagesYet => 'ยังไม่มีข้อความ';

  @override
  String get noMessagesDescription => 'ส่งข้อความเพื่อเริ่มการสนทนา';

  @override
  String get agentResponding => 'เอเจนต์กำลังตอบ';

  @override
  String get agentFinished => 'เอเจนต์ทำงานเสร็จแล้ว';

  @override
  String attachmentsTooLarge(int count, String names) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$names มีขนาดใหญ่เกินไปที่จะส่งจากที่นี่',
      one: '$names มีขนาดใหญ่เกินไปที่จะส่งจากที่นี่',
    );
    return '$_temp0';
  }

  @override
  String get teammate => 'เพื่อนร่วมทีม';

  @override
  String get systemSender => 'ระบบ';

  @override
  String get agent => 'เอเจนต์';

  @override
  String get attachFile => 'แนบไฟล์';

  @override
  String get messageHint => 'ข้อความ';

  @override
  String get articlesLoadFailed => 'โหลดบทความไม่ได้';

  @override
  String get noArticles => 'ไม่มีบทความ';

  @override
  String get articlesEmptyDescription =>
      'บทความใหม่จะปรากฏที่นี่เมื่อฟีดอัปเดต';

  @override
  String get unread => 'ยังไม่ได้อ่าน';

  @override
  String get allFeeds => 'ทุกฟีด';

  @override
  String get save => 'บันทึก';

  @override
  String get unsave => 'เลิกบันทึก';

  @override
  String get readFullArticle => 'อ่านบทความเต็ม';

  @override
  String get ticketsLoadFailed => 'โหลดทิกเก็ตไม่ได้';

  @override
  String get noTickets => 'ไม่มีทิกเก็ต';

  @override
  String get ticketsEmptyDescription => 'ทิกเก็ตในเวิร์กสเปซนี้จะปรากฏที่นี่';

  @override
  String get all => 'ทั้งหมด';

  @override
  String get ticket => 'ทิกเก็ต';

  @override
  String get ticketLoadFailed => 'โหลดทิกเก็ตไม่ได้';

  @override
  String assignedTo(String name) {
    return 'มอบหมายให้ $name';
  }

  @override
  String get openInBrowser => 'เปิดในเบราว์เซอร์';

  @override
  String get status => 'สถานะ';

  @override
  String get assign => 'มอบหมาย';

  @override
  String get reassign => 'มอบหมายใหม่';

  @override
  String get statusOpen => 'เปิด';

  @override
  String get statusInProgress => 'กำลังดำเนินการ';

  @override
  String get statusBlocked => 'ถูกบล็อก';

  @override
  String get statusInReview => 'กำลังรีวิว';

  @override
  String get statusDone => 'เสร็จแล้ว';

  @override
  String get statusBacklog => 'แบ็กล็อก';

  @override
  String get lensNeedsMe => 'รอฉัน';

  @override
  String get lensMine => 'ของฉัน';

  @override
  String get prsLoadFailed => 'โหลดพูลรีเควสต์ไม่ได้';

  @override
  String get noOpenPullRequests => 'ไม่มีพูลรีเควสต์ที่เปิดอยู่';

  @override
  String get nothingWaitingOnReview => 'ไม่มีรายการรอรีวิวจากคุณ';

  @override
  String get noOwnOpenPullRequests => 'คุณไม่มีพูลรีเควสต์ที่เปิดอยู่';

  @override
  String get nothingBlocked => 'ไม่มีรายการถูกบล็อก';

  @override
  String get prsEmptyDescription =>
      'พูลรีเควสต์จากรีโปในเวิร์กสเปซนี้จะปรากฏที่นี่';

  @override
  String get refreshPullRequests => 'รีเฟรชพูลรีเควสต์';

  @override
  String get noForgeConnected =>
      'เซิร์ฟเวอร์ยังไม่ได้เชื่อมต่อ forge จึงดึงพูลรีเควสต์ไม่ได้ เชื่อมต่อจากแอปเดสก์ท็อป';

  @override
  String get draft => 'ฉบับร่าง';

  @override
  String get merged => 'รวมแล้ว';

  @override
  String get closed => 'ปิดแล้ว';

  @override
  String get open => 'เปิด';

  @override
  String get approved => 'อนุมัติแล้ว';

  @override
  String get changesRequested => 'ขอให้แก้ไข';

  @override
  String get reviewRequired => 'ต้องรีวิว';

  @override
  String get checksPassing => 'การตรวจผ่าน';

  @override
  String get checksFailing => 'การตรวจไม่ผ่าน';

  @override
  String get checksRunning => 'กำลังตรวจ';

  @override
  String prSemanticLabel(String title, String status) {
    return '$title, $status';
  }

  @override
  String get pullRequest => 'พูลรีเควสต์';

  @override
  String get prLoadFailed => 'โหลดพูลรีเควสต์นี้ไม่ได้';

  @override
  String get openOnForge => 'เปิดบน forge';

  @override
  String get requestChangesNeedsComment =>
      'เพิ่มความคิดเห็นอธิบายว่าต้องเปลี่ยนอะไร';

  @override
  String get conversation => 'การสนทนา';

  @override
  String get files => 'ไฟล์';

  @override
  String get checks => 'การตรวจ';

  @override
  String labelWithCount(String label, int count) {
    return '$label ($count)';
  }

  @override
  String filesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ไฟล์',
      one: '1 ไฟล์',
    );
    return '$_temp0';
  }

  @override
  String commitsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count คอมมิต',
      one: '1 คอมมิต',
    );
    return '$_temp0';
  }

  @override
  String get conflicts => 'คอนฟลิกต์';

  @override
  String get reviewers => 'ผู้รีวิว';

  @override
  String get noDescriptionNoComments => 'ยังไม่มีคำอธิบายและความคิดเห็น';

  @override
  String get noChangedFiles => 'ไม่มีไฟล์ที่เปลี่ยน';

  @override
  String get noChecksReported => 'ไม่มีการตรวจสำหรับคอมมิตหัว';

  @override
  String get reviewCommentHint => 'เขียนความคิดเห็นรีวิว…';

  @override
  String get comment => 'ความคิดเห็น';

  @override
  String get commentPosted => 'โพสต์ความคิดเห็นแล้ว';

  @override
  String get request => 'ขอแก้ไข';

  @override
  String get squashAndMerge => 'สควอชแล้วรวม';

  @override
  String noActionsAvailable(String status) {
    return '$status — ไม่มีคำสั่งที่ใช้ได้';
  }

  @override
  String get reviewApproved => 'อนุมัติแล้ว';

  @override
  String get reviewRequestedChanges => 'ขอให้แก้ไข';

  @override
  String get reviewCommented => 'รีวิวแล้ว';

  @override
  String get reviewPending => 'รอดำเนินการ';

  @override
  String get unknownAuthor => 'ไม่ทราบ';

  @override
  String get githubBotAccount => 'บอท';

  @override
  String hideDiffFor(String file) {
    return 'ซ่อน diff ของ $file';
  }

  @override
  String showDiffFor(String file) {
    return 'แสดง diff ของ $file';
  }

  @override
  String get checkRunning => 'กำลังรัน';

  @override
  String get checkPassed => 'ผ่าน';

  @override
  String get checkFailed => 'ไม่ผ่าน';

  @override
  String get checkCancelled => 'ยกเลิกแล้ว';

  @override
  String get checkSkipped => 'ข้าม';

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
      'ไม่มี diff ข้อความสำหรับไฟล์นี้ — เป็นไบนารี หรือใหญ่เกินกว่าที่ forge จะส่งกลับ';

  @override
  String showRemainingLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'แสดงอีก $count บรรทัด',
      one: 'แสดงบรรทัดที่เหลือ',
    );
    return '$_temp0';
  }

  @override
  String unchangedLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count บรรทัดที่ไม่เปลี่ยน',
      one: '1 บรรทัดที่ไม่เปลี่ยน',
    );
    return '$_temp0';
  }

  @override
  String get jumpToLatest => 'ไปยังล่าสุด';

  @override
  String get streaming => 'กำลังสตรีม';

  @override
  String get working => 'กำลังทำงาน';

  @override
  String get input => 'อินพุต';

  @override
  String get output => 'เอาต์พุต';

  @override
  String get now => 'ตอนนี้';

  @override
  String agoMinutes(int count) {
    return '$count นาที';
  }

  @override
  String agoHours(int count) {
    return '$count ชม.';
  }

  @override
  String agoDays(int count) {
    return '$count วัน';
  }

  @override
  String get today => 'วันนี้';

  @override
  String get tomorrow => 'พรุ่งนี้';

  @override
  String get yesterday => 'เมื่อวาน';

  @override
  String durationMinutes(int count) {
    return '$count นาที';
  }

  @override
  String durationHours(int count) {
    return '$count ชม.';
  }

  @override
  String durationHoursMinutes(int hours, int minutes) {
    return '$hours ชม. $minutes นาที';
  }

  @override
  String get mobileConversations => 'การสนทนา';

  @override
  String get mobileNewConversation => 'การสนทนาใหม่';

  @override
  String get mobileConversationName => 'ชื่อการสนทนา';

  @override
  String get mobileRename => 'เปลี่ยนชื่อ';

  @override
  String get mobileManageSpace => 'จัดการสเปซ';

  @override
  String get mobileArchived => 'เก็บถาวรแล้ว';

  @override
  String get mobileSearchMessages => 'ค้นหาข้อความทั้งหมดในสเปซนี้';

  @override
  String get mobileSearch => 'ค้นหา';

  @override
  String get mobileNoResults => 'ไม่พบผลลัพธ์';

  @override
  String get mobileReopen => 'เปิดอีกครั้ง';

  @override
  String get mobileArchive => 'เก็บถาวร';

  @override
  String get mobileProgress => 'ความคืบหน้าและบริบท';

  @override
  String get mobileReadFailed => 'ทำเครื่องหมายการสนทนานี้ว่าอ่านแล้วไม่ได้';

  @override
  String get mobileSendFailed => 'ส่งข้อความไม่สำเร็จ ฉบับร่างของคุณยังอยู่';

  @override
  String get sentAttachmentUnavailable => 'ไฟล์แนบไม่พร้อมใช้งาน';

  @override
  String get sentAttachmentLoadFailed => 'โหลดไฟล์แนบไม่ได้';

  @override
  String get mobileActionFailed => 'การกระทำล้มเหลว';

  @override
  String get mobileRemove => 'ลบออก';

  @override
  String get mobileLinkedMessage => 'ข้อความที่ลิงก์ไว้';

  @override
  String get mobileOlderMessages => 'ข้อความก่อนหน้า';

  @override
  String get mobileMessageActions => 'การดำเนินการกับข้อความ';

  @override
  String get mobileOpenThread => 'เปิดเธรด';

  @override
  String get mobileCopyLink => 'คัดลอกลิงก์';

  @override
  String get mobileStopRun => 'หยุดรัน';

  @override
  String get mobileStopRunConfirm =>
      'หยุดการรันของเอเจนต์นี้ไหม? งานที่เสร็จแล้วจะยังคงอยู่';

  @override
  String get mobileControlUnsupported =>
      'การรันนี้สิ้นสุดแล้วหรือไม่รองรับการควบคุมนี้';

  @override
  String get mobilePauseRequested =>
      'ส่งคำขอให้หยุดชั่วคราวเมื่อจบรอบปัจจุบันแล้ว';

  @override
  String get mobileResumed => 'รันต่อแล้ว';

  @override
  String get mobileStopRequested => 'ส่งคำขอหยุดแล้ว';

  @override
  String get mobileQueuedMessages => 'ข้อความที่คิวไว้';

  @override
  String get mobilePauseRun => 'หยุดชั่วคราวก่อนรอบถัดไป';

  @override
  String get mobileResumeRun => 'ทำต่อ';

  @override
  String get mobileEditQueued => 'แก้ไขข้อความที่คิว';

  @override
  String get mobileSteerNow => 'ปรับทิศทางทันที';

  @override
  String get mobileMoveUp => 'ย้ายขึ้น';

  @override
  String get mobileMoveDown => 'ย้ายลง';

  @override
  String get mobileQueueChanged =>
      'คิวมีการเปลี่ยนแปลง หรือการรันนี้ไม่รองรับการปรับทิศทางขณะรัน รีเฟรชแล้วลองอีกครั้ง';

  @override
  String get mobileActivity => 'กิจกรรม';

  @override
  String get mobilePermissions => 'สิทธิ์และบันทึกการตรวจสอบ';

  @override
  String get mobileGoals => 'เป้าหมายภายใต้การดูแล';

  @override
  String get mobileCredentials => 'การเชื่อมต่อและข้อมูลรับรอง';

  @override
  String get mobileWorkspaceUnavailable =>
      'เวิร์กสเปซนี้ไม่พร้อมใช้งาน หรือคุณไม่มีสิทธิ์เข้าถึงแล้ว';

  @override
  String get mobilePrReviewThreads => 'เธรดรีวิว';

  @override
  String get mobilePrThreadsLoadFailed => 'โหลดเธรดรีวิวไม่ได้';

  @override
  String get mobilePrNoReviewThreads => 'ยังไม่มีเธรดรีวิวแบบระบุบรรทัด';

  @override
  String get mobilePrCommentPermissionDenied =>
      'คุณไม่มีสิทธิ์แสดงความคิดเห็นในรีโพสิทอรีนี้';

  @override
  String get mobilePrPermissionChecking => 'กำลังตรวจสอบสิทธิ์แสดงความคิดเห็น…';

  @override
  String get mobilePrPermissionLoadFailed =>
      'ตรวจสอบสิทธิ์แสดงความคิดเห็นไม่ได้ ลองอีกครั้งเพื่อแสดงความคิดเห็น';

  @override
  String mobilePrThreadLine(String side, String line) {
    return '$side บรรทัด $line';
  }

  @override
  String get mobilePrOriginalSide => 'ต้นฉบับ';

  @override
  String get mobilePrSelectCommentLine =>
      'เลือกบรรทัดที่ต้องการแสดงความคิดเห็น';

  @override
  String get mobilePrUpdatedSide => 'อัปเดตแล้ว';

  @override
  String get mobilePrThreadResolved => 'ปิดแล้ว';

  @override
  String get mobilePrReplyHint => 'เขียนคำตอบ…';

  @override
  String get mobilePrCommentRequired => 'เขียนความคิดเห็นก่อนโพสต์';

  @override
  String get mobilePrReply => 'ตอบกลับ';

  @override
  String get mobilePrReopenThread => 'เปิดเธรดอีกครั้ง';

  @override
  String get mobilePrResolveThread => 'ปิดเธรด';

  @override
  String get mobilePrResolvePermissionDenied =>
      'เฉพาะผู้สร้าง pull request หรือผู้ที่มีสิทธิ์เขียนเท่านั้นที่ปิดเธรดนี้ได้';

  @override
  String mobilePrCommentOnLine(String side, String line) {
    return 'แสดงความคิดเห็นที่ $side บรรทัด $line';
  }

  @override
  String get mobilePrInlineCommentHint => 'เขียนความคิดเห็นในบรรทัด…';

  @override
  String get mobilePrPostInlineComment => 'โพสต์ความคิดเห็น';

  @override
  String get mobilePrCommentUnavailable =>
      'แสดงความคิดเห็นในบรรทัดสำหรับ pull request นี้ไม่ได้';

  @override
  String get mobilePrPatchUnavailable =>
      'แพลตฟอร์มโฮสต์โค้ดไม่ได้ให้แพตช์แบบข้อความสำหรับไฟล์นี้';

  @override
  String get mobilePrNoPatchForFile => 'ไม่มีแพตช์สำหรับไฟล์นี้';

  @override
  String get mobileTicketNew => 'ตั๋วงานใหม่';

  @override
  String get mobileTicketCreate => 'สร้างตั๋วงาน';

  @override
  String get mobileTicketEdit => 'แก้ไขตั๋วงาน';

  @override
  String get mobileTicketTitle => 'ชื่อ';

  @override
  String get mobileTicketTitleRequired => 'ป้อนชื่อเพื่อบันทึกตั๋วงานนี้';

  @override
  String get mobileTicketDescription => 'คำอธิบาย';

  @override
  String get mobileTicketMarkdownHint => 'เพิ่มรายละเอียดในรูปแบบ Markdown';

  @override
  String get mobileTicketPriority => 'ลำดับความสำคัญ';

  @override
  String get mobileTicketPriorityNone => 'ไม่ระบุลำดับความสำคัญ';

  @override
  String get mobileTicketPriorityUrgent => 'เร่งด่วน';

  @override
  String get mobileTicketPriorityHigh => 'สูง';

  @override
  String get mobileTicketPriorityMedium => 'ปานกลาง';

  @override
  String get mobileTicketPriorityLow => 'ต่ำ';

  @override
  String get mobileTicketLabels => 'ป้ายกำกับ';

  @override
  String get mobileTicketLabelsHint => 'หนึ่งป้ายกำกับต่อบรรทัด';

  @override
  String get mobileTicketLabelsHelp => 'ป้อนป้ายกำกับแต่ละรายการแยกบรรทัด';

  @override
  String mobileTicketWorkspaceProvider(String provider) {
    return 'บันทึกไว้ใน $provider';
  }

  @override
  String get mobileTicketProviderLocal => 'Control Center';

  @override
  String get mobileTicketUnassigned => 'ยังไม่มอบหมาย';

  @override
  String get mobileTicketAssignedFilter => 'มอบหมายแล้ว';

  @override
  String get mobileTicketSearch => 'ค้นหาตั๋วงาน';

  @override
  String get mobileTicketSearchHint =>
      'ชื่อ รหัส คำอธิบาย ป้ายกำกับ หรือผู้รับมอบหมาย';

  @override
  String get mobileTicketClearSearch => 'ล้างการค้นหาตั๋วงาน';

  @override
  String get mobileTicketNoMatches => 'ไม่พบตั๋วงานที่ตรงกัน';

  @override
  String get mobileTicketAdjustFilters =>
      'ลองค้นหาด้วยคำอื่นหรือเปลี่ยนตัวกรอง';

  @override
  String get mobileTicketClearFilters => 'ล้างตัวกรอง';

  @override
  String get mobileTicketNotFound => 'ไม่พบตั๋วงาน';

  @override
  String get mobileTicketNotFoundDescription =>
      'ตั๋วงานนี้อาจถูกลบหรือย้ายออกจากเวิร์กสเปซนี้แล้ว';

  @override
  String get mobileTicketWorkspaceChanged =>
      'เวิร์กสเปซเปลี่ยนไปแล้ว กลับไปที่เวิร์กสเปซปัจจุบันก่อนบันทึก';

  @override
  String get mobileTicketOpenLinkedSpace => 'เปิดสเปซที่ลิงก์ไว้';

  @override
  String get mobileTicketReadOnly =>
      'ต้องมีบทบาทสมาชิกเวิร์กสเปซจึงจะเปลี่ยนแปลงตั๋วงานได้';

  @override
  String get permissionTitle => 'สิทธิ์';

  @override
  String get permissionWorkspaceFailed => 'โหลดเวิร์กสเปซไม่ได้';

  @override
  String get permissionNoWorkspace => 'เลือกเวิร์กสเปซเพื่อตรวจสอบสิทธิ์';

  @override
  String get permissionLoading => 'กำลังโหลดสิทธิ์…';

  @override
  String get permissionScopeDescription =>
      'ตรวจสอบวิธีตัดสินแต่ละการกระทำในขอบเขตนี้ เอเจนต์และสเปซสามารถสืบทอดกฎของเวิร์กสเปซได้';

  @override
  String get permissionScope => 'ขอบเขตนโยบาย';

  @override
  String get permissionWorkspaceScope => 'เวิร์กสเปซ';

  @override
  String get permissionSpaceScope => 'สเปซ';

  @override
  String get permissionTargetsFailed => 'โหลดเป้าหมายของขอบเขตไม่ได้';

  @override
  String get permissionNoTargets => 'ไม่มีเป้าหมายในขอบเขตนี้';

  @override
  String get permissionRoleFailed => 'ยืนยันบทบาทของคุณในเวิร์กสเปซไม่ได้';

  @override
  String get permissionMemberRequired =>
      'ต้องมีบทบาทสมาชิกเวิร์กสเปซจึงจะดูกฎนโยบายได้';

  @override
  String get permissionRulesFailed => 'โหลดกฎนโยบายไม่ได้';

  @override
  String get permissionAuditAdminOnly =>
      'เฉพาะผู้ดูแลเวิร์กสเปซเท่านั้นที่ดูประวัติการอนุญาตได้';

  @override
  String get permissionAllow => 'อนุญาต';

  @override
  String get permissionAsk => 'ถามก่อน';

  @override
  String get permissionDeny => 'ปฏิเสธ';

  @override
  String get permissionFileDelete => 'ลบไฟล์';

  @override
  String get permissionFileWriteOutsideWorktree => 'เขียนนอกเวิร์กทรี';

  @override
  String get permissionGitCommit => 'คอมมิตการเปลี่ยนแปลง';

  @override
  String get permissionGitPush => 'พุชคอมมิต';

  @override
  String get permissionPrCreate => 'สร้าง pull request';

  @override
  String get permissionPrPublish => 'อัปเดตหรือรวม pull request';

  @override
  String get permissionVendorSyncWrite => 'เขียนไปยังตัวติดตามภายนอก';

  @override
  String get permissionNetworkEgress => 'เข้าถึงเครือข่าย';

  @override
  String get permissionSecretAccess => 'อ่านความลับ';

  @override
  String get permissionPackageInstall => 'ติดตั้งแพ็กเกจ';

  @override
  String get permissionProcessSpawn => 'สร้างโปรเซส';

  @override
  String get permissionWorkspaceMutation => 'เปลี่ยนแปลงเวิร์กสเปซ';

  @override
  String get permissionEnclosureControl => 'ควบคุมเอนโคลเจอร์ (ริก)';

  @override
  String get permissionChangeFailed => 'เปลี่ยนกฎไม่ได้';

  @override
  String get permissionEffectiveDescription =>
      'มีผลกับขอบเขตนี้เมื่อไม่มีอาร์กิวเมนต์ของการกระทำ การอนุญาตแบบมีเงื่อนไขด้านล่างใช้เฉพาะกับคำขอที่ตรงเงื่อนไข โดยเซิร์ฟเวอร์เป็นผู้ตัดสินขั้นสุดท้าย';

  @override
  String get permissionScopedGrants => 'กฎในขอบเขตนี้';

  @override
  String get permissionModePreset => 'พรีเซ็ตโหมด';

  @override
  String get permissionBuiltInDefault => 'ค่าเริ่มต้นในตัว';

  @override
  String get permissionRemembered => 'การอนุมัติที่มีผลต่อเนื่อง';

  @override
  String get permissionSource => 'ต้นฉบับ';

  @override
  String permissionSetAtThisScope(String source) {
    return '$source · ตั้งไว้ที่นี่';
  }

  @override
  String permissionInheritedFrom(String source) {
    return '$source · สืบทอด';
  }

  @override
  String permissionExpiresAt(String date) {
    return 'หมดอายุ $date';
  }

  @override
  String get permissionSetHere => 'ตั้งกฎที่นี่';

  @override
  String get permissionConfirmRevoke => 'ยืนยันการเพิกถอน';

  @override
  String get permissionRevokeRule => 'เพิกถอนกฎ';

  @override
  String permissionCommandPrefix(String prefix) {
    return 'คำนำหน้าคำสั่ง: $prefix';
  }

  @override
  String get permissionNoExpiry => 'ไม่มีวันหมดอายุ';

  @override
  String get permissionExpired => 'หมดอายุแล้ว';

  @override
  String get permissionExplicitRule => 'กฎที่กำหนดไว้โดยตรง';

  @override
  String get permissionEnforcementAdvisory =>
      'โหมดแนะนำ: บันทึกกฎแบบถามก่อนโดยไม่แสดงคำถาม';

  @override
  String get permissionEnforcementSoft =>
      'บังคับใช้แบบยืดหยุ่น: ต้องได้รับอนุญาตจึงจะข้ามกฎได้';

  @override
  String get permissionEnforcementHard => 'บังคับใช้แบบเข้มงวด: ข้ามกฎไม่ได้';

  @override
  String permissionPaths(String paths) {
    return 'พาธ: $paths';
  }

  @override
  String permissionRefs(String refs) {
    return 'การอ้างอิง Git: $refs';
  }

  @override
  String permissionHosts(String hosts) {
    return 'โฮสต์: $hosts';
  }

  @override
  String permissionCommands(String commands) {
    return 'คำสั่ง: $commands';
  }

  @override
  String permissionTools(String tools) {
    return 'เครื่องมือ: $tools';
  }

  @override
  String get permissionNotInEffect => 'ไม่มีผลขณะที่การกระทำนี้ถูกปฏิเสธ';

  @override
  String permissionMaxCount(String count) {
    return 'จำนวนสูงสุด: $count';
  }

  @override
  String permissionMaxCents(String cents) {
    return 'จำนวนเซนต์สูงสุด: $cents';
  }

  @override
  String get permissionAuditHeading => 'ประวัติการอนุญาต';

  @override
  String get permissionAuditDescription =>
      'การตัดสินใจล่าสุดที่เซิร์ฟเวอร์บันทึกไว้ เฉพาะผู้ดูแลเวิร์กสเปซเท่านั้นที่ดูบันทึกหรือตรวจสอบสายโซ่แฮชได้';

  @override
  String permissionOnBehalfOf(String user) {
    return 'ในนามของ $user';
  }

  @override
  String get permissionPrompted => 'ขออนุมัติจากผู้ใช้แล้ว';

  @override
  String get permissionVerifyChain => 'ตรวจสอบสายโซ่บันทึก';

  @override
  String get permissionVerifyFailed => 'ตรวจสอบสายโซ่บันทึกไม่ได้';

  @override
  String permissionChainIntact(String count) {
    return 'สายโซ่สมบูรณ์ · ตรวจสอบแล้ว $count รายการ';
  }

  @override
  String permissionChainBroken(String sequence, String reason) {
    return 'สายโซ่ขาดที่รายการ $sequence: $reason';
  }

  @override
  String get permissionAuditEmpty => 'ยังไม่มีบันทึกการตัดสินใจอนุญาต';

  @override
  String get permissionAuditFailed => 'โหลดประวัติการอนุญาตไม่ได้';

  @override
  String get mobilePlanMissing => 'แผนนี้ไม่อยู่ในเวิร์กสเปซนี้แล้ว';

  @override
  String get mobilePlanProposed => 'รอรีวิว';

  @override
  String get mobilePlanApproved => 'อนุมัติแล้ว';

  @override
  String get mobilePlanRejected => 'ถูกปฏิเสธ';

  @override
  String get mobilePlanSuperseded => 'ถูกแทนที่';

  @override
  String get mobilePlanSteps => 'ขั้นตอน';

  @override
  String get mobilePlanNoSteps => 'ไม่มีขั้นตอนที่ส่งมาสำหรับแผนนี้';

  @override
  String get mobilePlanAssumptions => 'คำชี้แจง';

  @override
  String mobilePlanDependsOn(String keys) {
    return 'ขึ้นอยู่กับ $keys';
  }

  @override
  String get mobilePlanReject => 'ปฏิเสธแผน';

  @override
  String get mobilePlanRejectConfirm =>
      'ปฏิเสธแผนนี้หรือไม่? แผนนี้จะไม่ถูกดำเนินการ';

  @override
  String get mobilePlanApproveAndRun => 'อนุมัติและรัน';

  @override
  String get mobilePlanApproveConfirmTitle => 'อนุมัติแผนนี้ใช่ไหม?';

  @override
  String get mobilePlanApproveConfirm =>
      'เอเจนต์ของการสนทนาจะเริ่มลงมือทำตามแผนทันที การรันนี้อาจมีค่าใช้จ่ายเกิดขึ้น';

  @override
  String get mobileGoalsTitle => 'เป้าหมายภายใต้การดูแล';

  @override
  String get mobileGoalsLoadFailed => 'โหลดเป้าหมายภายใต้การดูแลไม่ได้';

  @override
  String get mobileGoalsEmpty => 'ยังไม่มีเป้าหมายภายใต้การดูแล';

  @override
  String get mobileGoalsEmptyDescription =>
      'เริ่มเป้าหมายในสเปซ หรือส่ง /goal ในการสนทนา';

  @override
  String get mobileGoalMissing => 'เป้าหมายนี้ไม่อยู่ในเวิร์กสเปซนี้แล้ว';

  @override
  String get mobileGoalActive => 'ใช้งานอยู่';

  @override
  String get mobileGoalPaused => 'หยุดชั่วคราว';

  @override
  String get mobileGoalCompleted => 'เสร็จแล้ว';

  @override
  String get mobileGoalFailed => 'ล้มเหลว';

  @override
  String get mobileGoalCancelled => 'ยกเลิกแล้ว';

  @override
  String get mobileGoalBudgetExhausted => 'ใช้งบถึงขีดจำกัดแล้ว';

  @override
  String mobileGoalFailures(String count) {
    return 'รันล้มเหลวติดต่อกัน: $count รอบ';
  }

  @override
  String get mobileGoalFailedDescription =>
      'ผู้ควบคุมหยุดทำงานหลังจากรันล้มเหลวหลายครั้ง ดูรายละเอียดได้ในการสนทนา';

  @override
  String get mobileGoalPause => 'หยุดเป้าหมายชั่วคราว';

  @override
  String get mobileGoalResume => 'ทำเป้าหมายต่อ';

  @override
  String get mobileGoalStop => 'ยกเลิกเป้าหมาย';

  @override
  String get mobileGoalStopConfirm =>
      'ยกเลิกเป้าหมายภายใต้การดูแลนี้อย่างถาวรหรือไม่? จะกลับมาทำต่อไม่ได้';

  @override
  String get mobileGoalRaiseBudget => 'เพิ่มงบและทำต่อ';

  @override
  String mobileGoalRaiseTo(String amount) {
    return 'เพิ่มงบเป็น $amount และทำต่อ';
  }

  @override
  String mobileGoalRaiseConfirm(String oldCap, String newCap) {
    return 'เพิ่มเพดานค่าใช้จ่ายของเป้าหมายนี้จาก $oldCap เป็น $newCap และกลับมาใช้จ่ายต่อหรือไม่?';
  }

  @override
  String get mobileGoalOpenConversation => 'เปิดการสนทนาของเป้าหมาย';

  @override
  String get mobileGoalCreate => 'เริ่มเป้าหมายภายใต้การดูแล';

  @override
  String get mobileGoalChooseSpace => 'รันในสเปซ';

  @override
  String get mobileGoalNoSpaces => 'สร้างสเปซก่อนเริ่มเป้าหมาย';

  @override
  String get mobileGoalObjectiveHint =>
      'ต้องการให้เอเจนต์ทำให้เกิดผลลัพธ์อะไร?';

  @override
  String get mobileGoalBudgetUsd => 'เพดานค่าใช้จ่าย (USD)';

  @override
  String get mobileGoalCreateInvalid =>
      'เลือกสเปซและเอเจนต์ ระบุวัตถุประสงค์ และตั้งเพดานค่าใช้จ่ายเป็น USD ที่มากกว่าศูนย์';

  @override
  String mobileGoalCreateConfirm(String cap) {
    return 'เริ่มเป้าหมายภายใต้การดูแลโดยมีค่าใช้จ่ายสูงสุด $cap หรือไม่? เอเจนต์อาจเริ่มทำงานทันที';
  }

  @override
  String get mobileGoalUnavailable =>
      'การเชื่อมต่อเซิร์ฟเวอร์ยังไม่พร้อม โปรดลองใหม่หลังเชื่อมต่ออีกครั้ง';

  @override
  String get mobileGoalConversationMissing =>
      'การสนทนาที่เลือกไม่อยู่ในเวิร์กสเปซนี้แล้ว';

  @override
  String get mobileGoalCreateSent =>
      'เริ่มเป้าหมายแล้ว สถานะของผู้ควบคุมจะปรากฏในรายการนี้';

  @override
  String get mobileGoalStartRefused =>
      'ยังไม่ได้เริ่มรันเป้าหมาย ดูเหตุผลจากผู้ควบคุมได้ในการสนทนา';

  @override
  String mobileGoalSelectedSpace(String name) {
    return 'เลือก $name แล้ว';
  }

  @override
  String get requestUnavailable =>
      'คำขอนี้ไม่อยู่ในเวิร์กสเปซที่ใช้งานอยู่แล้ว';

  @override
  String get requestAlreadyResolved => 'คำขอนี้ได้รับการจัดการแล้ว';

  @override
  String get inboxCredentialsBlocked => 'ข้อมูลรับรองทำให้รันไม่ได้';

  @override
  String get inboxSyncFailures => 'ซิงค์กับผู้ให้บริการล้มเหลว';

  @override
  String get inboxConfigureCredentials => 'ตั้งค่าข้อมูลรับรอง';

  @override
  String get openTicket => 'เปิดตั๋วงาน';

  @override
  String get activityTitle => 'กิจกรรม';

  @override
  String get activityClearAll => 'ล้างกิจกรรม';

  @override
  String get activityClearConfirm =>
      'การดำเนินการนี้จะซ่อนกิจกรรมทั้งหมดที่บันทึกไว้จนถึงตอนนี้จากทุกอุปกรณ์ของคุณ กิจกรรมใหม่จะยังคงปรากฏ';

  @override
  String get activityMarkAllRead => 'ทำเครื่องหมายทั้งหมดว่าอ่านแล้ว';

  @override
  String get activityMarkAllConfirm =>
      'ทำเครื่องหมายกิจกรรมทุกรายการในเวิร์กสเปซนี้ว่าอ่านแล้วบนทุกอุปกรณ์ของคุณหรือไม่?';

  @override
  String get activityMarkRead => 'ทำเครื่องหมายว่าอ่านแล้ว';

  @override
  String get activityMarkUnread => 'ทำเครื่องหมายว่ายังไม่อ่าน';

  @override
  String get activityDismiss => 'ปิด';

  @override
  String get activityResolved => 'ปิดแล้ว';

  @override
  String get activityOpen => 'เปิด';

  @override
  String get activityEmpty => 'ยังไม่มีกิจกรรม';

  @override
  String get activityLoadFailed => 'โหลดกิจกรรมไม่ได้';

  @override
  String get activityAgentWaiting => 'เอเจนต์ต้องการข้อมูลเพิ่มเติม';

  @override
  String get activityAgentBlocked => 'การกระทำของเอเจนต์ถูกบล็อก';

  @override
  String get activityMessage => 'ข้อความใหม่';

  @override
  String get activityPullRequest => 'อัปเดต pull request';

  @override
  String get activityRig => 'อัปเดตริก';

  @override
  String get activityEvent => 'อัปเดต';

  @override
  String get activityPrReady => 'Pull request พร้อมรวมแล้ว';

  @override
  String get activityPrBlocked => 'การรวม pull request ถูกบล็อก';

  @override
  String get activityPrApproved => 'อนุมัติ pull request แล้ว';

  @override
  String get activityPrChanges => 'ขอให้แก้ไข';

  @override
  String get activityPrChecksFailed => 'การตรวจสอบ pull request ล้มเหลว';

  @override
  String get activityPrChecksRecovered =>
      'การตรวจสอบ pull request กลับมาผ่านแล้ว';

  @override
  String get activityPrComment => 'ความคิดเห็นใน pull request';

  @override
  String get activityPrPublished => 'เผยแพร่ pull request แล้ว';

  @override
  String get activityPrMerged => 'รวม pull request แล้ว';

  @override
  String get activityPrMentioned => 'ถูกกล่าวถึงใน pull request';

  @override
  String get activityPrReviewRequested => 'ขอรีวิว';

  @override
  String get activityPrReviewStale => 'ต้องรีวิวใหม่';

  @override
  String get activityTicketAssigned => 'มอบหมายตั๋วงาน';

  @override
  String get activityTicketChanged => 'สถานะตั๋วงานเปลี่ยน';

  @override
  String get activityMeetingSoon => 'การประชุมกำลังจะเริ่ม';

  @override
  String get activityCalendarExpired => 'การเชื่อมต่อปฏิทินหมดอายุแล้ว';

  @override
  String get activityRigControl => 'การควบคุมริกเปลี่ยนแปลง';

  @override
  String get activityRigClosed => 'ริกหยุดทำงานแล้ว';

  @override
  String get mobileSpacesSearch => 'ค้นหาสเปซ';

  @override
  String get mobileSpacesArchived => 'เก็บถาวรแล้ว';

  @override
  String get mobileSpacesActive => 'ใช้งานอยู่';

  @override
  String get mobileSpacesNew => 'สเปซใหม่';

  @override
  String get mobileSpacesManage => 'จัดการสเปซ';

  @override
  String get mobileSpacesName => 'ชื่อสเปซ';

  @override
  String get mobileSpacesMembers => 'บุคคล';

  @override
  String get mobileSpacesRepos => 'รีโพสิทอรี';

  @override
  String get mobileSpacesAllRepos => 'รีโพสิทอรีที่เชื่อมโยงทั้งหมด';

  @override
  String get mobileSpacesNoRepos => 'ไม่มีรีโพสิทอรี';

  @override
  String get mobileSpacesBaseBranch => 'บรานช์ฐาน (ไม่บังคับ)';

  @override
  String get mobileSpacesDefaultBranch => 'บรานช์เริ่มต้น';

  @override
  String get mobileSpacesMode => 'โหมด';

  @override
  String get modeAgent => 'เอเจนต์';

  @override
  String get modeReview => 'รีวิว';

  @override
  String get modePlan => 'แผน';

  @override
  String get modeOrchestrate => 'ประสานงาน';

  @override
  String get modeAgentDescription =>
      'ลงมือทำงานนั้นเอง: อ่าน แก้ไขไฟล์ และรันคำสั่ง';

  @override
  String get modePlanDescription =>
      'อ่านและเสนอแผนให้คุณอนุมัติ ยังไม่เปลี่ยนแปลงอะไรจนกว่าคุณจะอนุมัติ';

  @override
  String get modeReviewDescription =>
      'ตรวจงานและรายงานข้อสังเกต ไม่เปลี่ยนแปลงอะไร';

  @override
  String get modeOrchestrateDescription =>
      'มอบหมายงานให้การสนทนาย่อยและกำกับดูแลการสนทนาเหล่านั้น ตัวเองแก้ไขไฟล์หรือรันคำสั่งไม่ได้';

  @override
  String get mobileSpacesAutonomy => 'กำหนดระดับอิสระเฉพาะสเปซ';

  @override
  String get mobileSpacesAutonomyInherited => 'สืบทอด';

  @override
  String get mobileSpacesAutonomyPropose => 'เสนออย่างเดียว';

  @override
  String get mobileSpacesAutonomyApproval => 'ทำเมื่อได้รับอนุมัติ';

  @override
  String get mobileSpacesAutonomyFreely => 'ทำได้อย่างอิสระ';

  @override
  String get mobileSpacesAutonomyNotice =>
      'การตั้งค่าเฉพาะนี้ไม่สามารถข้ามการถามยืนยันหรือการปฏิเสธตามนโยบายการกระทำได้ เฉพาะผู้ดูแลเวิร์กสเปซเท่านั้นที่เปลี่ยนได้';

  @override
  String get mobileSpacesArchive => 'เก็บถาวรสเปซ';

  @override
  String get mobileSpacesReopen => 'เปิดสเปซอีกครั้ง';

  @override
  String get mobileSpacesSave => 'บันทึกการเปลี่ยนแปลง';

  @override
  String get mobileSpacesCreate => 'สร้างสเปซ';

  @override
  String get mobileSpacesOperationFailed => 'อัปเดตสเปซไม่ได้';

  @override
  String get mobileSpacesMissing => 'ไม่พบสเปซในเวิร์กสเปซนี้';

  @override
  String get mobileSpacesEmptyName => 'ป้อนชื่อสเปซ';

  @override
  String get mobileSpacesNoMatches => 'ไม่มีสเปซที่ตรงกัน';

  @override
  String get mobileSpacesUnread => 'มีคำตอบจากเอเจนต์ที่ยังไม่ได้อ่าน';

  @override
  String get mobileSpacesNeedsInput => 'ต้องการข้อมูลจากคุณ';

  @override
  String get mobileSpacesRunning => 'เอเจนต์กำลังรัน';

  @override
  String get mobileSpacesNoMembers => 'ไม่มีสมาชิกคนอื่นในเวิร์กสเปซ';

  @override
  String get mobileSpacesRepoError => 'โหลดรีโพสิทอรีไม่ได้';

  @override
  String get mobileSpacesRetry => 'ลองใหม่';

  @override
  String get mobileSpacesBranchUnavailable =>
      'เลือกหรือพิมพ์บรานช์ฐานเมื่อสร้างสเปซ บรานช์ฐานของสเปซที่มีอยู่แล้วไม่สามารถเปลี่ยนได้';

  @override
  String get mobileSpacesArchivedEmpty => 'ไม่มีสเปซที่เก็บถาวร';

  @override
  String get mobileSpacesAllRepoWarning =>
      'รีโพสิทอรีที่เชื่อมโยงกับเวิร์กสเปซนี้ในภายหลังก็จะรวมอยู่ในสเปซนี้ด้วย';

  @override
  String get mobileSpacesCreatedRetry =>
      'สร้างสเปซแล้ว ลองเพิ่มบุคคลอีกครั้ง หรือเปิดหน้าจัดการสเปซ';

  @override
  String get progressTitle => 'ความคืบหน้า';

  @override
  String get progressConversation => 'การสนทนา';

  @override
  String get progressLoadFailed => 'โหลดความคืบหน้าไม่ได้';

  @override
  String get progressUnavailable => 'การสนทนาไม่พร้อมใช้งาน';

  @override
  String get progressUnavailableDescription =>
      'การสนทนานี้ไม่ได้อยู่ในเวิร์กสเปซและสเปซที่ใช้งานอยู่ กลับไปที่สเปซของการสนทนาเพื่อทำต่อ';

  @override
  String get progressSaveFailed => 'อัปเดตความคืบหน้าไม่ได้';

  @override
  String get progressGoal => 'เป้าหมาย';

  @override
  String get progressNoGoal => 'ยังไม่ได้ตั้งเป้าหมายการทำงาน';

  @override
  String get progressSetGoal => 'ตั้งเป้าหมาย';

  @override
  String get progressEditGoal => 'แก้ไขเป้าหมาย';

  @override
  String get progressClearGoal => 'ล้างเป้าหมาย';

  @override
  String get progressGoalRequired => 'ป้อนเป้าหมายก่อนบันทึก';

  @override
  String get progressTodos => 'งาน';

  @override
  String get transcriptToolTodos => 'งาน';

  @override
  String get transcriptToolSearchMemory => 'ค้นหาในความจำ';

  @override
  String get transcriptToolRenderMedia => 'แสดงสื่อ';

  @override
  String get progressNoTodos => 'ยังไม่มีงาน';

  @override
  String get progressNewTodo => 'งานใหม่';

  @override
  String get progressAddTodo => 'เพิ่มงาน';

  @override
  String get progressEditTodo => 'แก้ไขงาน';

  @override
  String get progressTodoRequired => 'ป้อนงานก่อนบันทึก';

  @override
  String get progressTodoNoLongerExists =>
      'งานนั้นถูกลบแล้ว โหลดรายการใหม่แล้วลองอีกครั้ง';

  @override
  String get progressWorkspaceChanged =>
      'เวิร์กสเปซที่ใช้งานอยู่เปลี่ยนไป กลับไปที่การสนทนานี้แล้วลองอีกครั้ง';

  @override
  String progressRemoveTodo(String name) {
    return 'ลบงาน $name';
  }

  @override
  String get progressPending => 'รอดำเนินการ';

  @override
  String get progressInProgress => 'กำลังดำเนินการ';

  @override
  String get progressCompleted => 'เสร็จแล้ว';

  @override
  String get progressMoveUp => 'ย้ายงานขึ้น';

  @override
  String get progressMoveDown => 'ย้ายงานลง';

  @override
  String get progressRunTree => 'การรันของเอเจนต์';

  @override
  String get progressNoRuns => 'ยังไม่มีการรันในการสนทนานี้';

  @override
  String get progressRunning => 'กำลังรัน';

  @override
  String get progressFailed => 'ล้มเหลว';

  @override
  String get progressUnknown => 'ไม่ทราบ';

  @override
  String get progressHealthy => 'ใช้งานอยู่';

  @override
  String get progressBlocked => 'ถูกบล็อก';

  @override
  String get progressLooping => 'กำลังวนซ้ำ';

  @override
  String get progressStalled => 'ค้าง';

  @override
  String get progressDead => 'หยุดโดยไม่คาดคิด';

  @override
  String get progressQuiet => 'ยังไม่มีผลลัพธ์';

  @override
  String get progressCostReported => 'ค่าใช้จ่ายที่ผู้ให้บริการรายงาน';

  @override
  String get progressCostNotional =>
      'ราคาตามรายการของการสมัครสมาชิกโดยประมาณ ไม่ใช่ยอดเรียกเก็บจริง';

  @override
  String get progressCostMixed => 'ค่าใช้จ่ายจากหลายแหล่ง';

  @override
  String get progressCostEstimated => 'ค่าใช้จ่ายโดยประมาณ';

  @override
  String progressDurationSeconds(String seconds) {
    return '$seconds วินาที';
  }

  @override
  String progressRunDetails(String model, String duration, String cost) {
    return 'โมเดล: $model · เวลา: $duration · ค่าใช้จ่าย: $cost';
  }

  @override
  String progressStartedAt(String time) {
    return 'เริ่มเมื่อ $time';
  }

  @override
  String progressLiveness(String state) {
    return 'สถานะการทำงาน: $state';
  }

  @override
  String progressRunTokens(String input, String output) {
    return 'อินพุต: $input · เอาต์พุต: $output โทเคน';
  }

  @override
  String get progressOutputPreviewLimited =>
      'แสดงเฉพาะ 6,000 อักขระแรกของผลลัพธ์แบบมีโครงสร้าง';

  @override
  String progressRetryOf(String runId) {
    return 'รันซ้ำจากการรัน $runId';
  }

  @override
  String get progressContext => 'บริบทและขีดจำกัด';

  @override
  String progressContextReading(String used, String window) {
    return '$used / $window โทเคน';
  }

  @override
  String get progressMeasured =>
      'บริบทที่ผู้ให้บริการรายงานในการเรียกใช้ล่าสุด';

  @override
  String get progressEstimated => 'ประมาณจากการสนทนาที่จัดเก็บไว้และบริบทถาวร';

  @override
  String get progressContextUnknown => 'ยังไม่มีรายงานการใช้บริบท';

  @override
  String progressContextPercent(String percent) {
    return '$percent% ของความจุบริบท';
  }

  @override
  String progressConversationTokens(String tokens) {
    return 'การสนทนาปัจจุบันที่จัดเก็บไว้: ประมาณ $tokens โทเคน';
  }

  @override
  String progressInspectionFor(String agent, String model) {
    return 'บริบทถาวรของ $agent · $model';
  }

  @override
  String get progressContextSystem => 'พรอมต์ระบบ';

  @override
  String get progressContextRules => 'กฎ';

  @override
  String get progressContextSkills => 'สกิล';

  @override
  String get progressContextTools => 'คำจำกัดความเครื่องมือ';

  @override
  String get progressContextMcp => 'เครื่องมือ MCP';

  @override
  String get progressContextDeferred => 'เครื่องมือที่เลื่อนการโหลดไว้';

  @override
  String get progressContextSubagents => 'การสนทนาย่อย';

  @override
  String get progressContextRunner => 'ตัวรันภายนอก';

  @override
  String get progressContextMemory => 'หน่วยความจำ';

  @override
  String get progressContextHistory => 'ประวัติการสนทนา';

  @override
  String progressContextSegment(String label, String tokens) {
    return '$label · $tokens โทเคน';
  }

  @override
  String progressContextPart(String title, String tokens) {
    return '$title · $tokens โทเคน';
  }

  @override
  String get progressOutputs => 'ผลลัพธ์ล่าสุด';

  @override
  String get progressNoOutputs => 'ไม่มีผลลัพธ์ล่าสุดจากเอเจนต์';

  @override
  String get progressStructuredOutputsAbove =>
      'ผลลัพธ์การรันแบบมีโครงสร้างแสดงอยู่ในการรันของเอเจนต์ด้านบน';

  @override
  String get progressRecentOutputsOnly =>
      'แสดงเฉพาะข้อความล่าสุด เปิดการสนทนาเพื่อดูงานก่อนหน้า';

  @override
  String get progressPlan => 'แผน';

  @override
  String get progressArtifact => 'อาร์ติแฟกต์';

  @override
  String get progressResult => 'ผลลัพธ์';

  @override
  String get progressHideArtifact => 'ซ่อนอาร์ติแฟกต์';

  @override
  String get progressReadArtifact => 'อ่านอาร์ติแฟกต์';

  @override
  String get progressArtifactUnavailable => 'อาร์ติแฟกต์ไม่พร้อมใช้งานแล้ว';

  @override
  String get progressArtifactPreviewLimited =>
      'แสดงตัวอย่างอาร์ติแฟกต์นี้เพียงบางส่วน';

  @override
  String get progressDiagramSource => 'ซอร์สของแผนภาพ';

  @override
  String progressOpenAttachment(String name) {
    return 'เปิด $name';
  }

  @override
  String get progressOpenPlan => 'เปิดแผน';

  @override
  String get progressHidePlan => 'ซ่อนแผน';

  @override
  String progressOpenDiff(String label) {
    return 'รีวิวไฟล์ที่เปลี่ยนแปลง: $label';
  }

  @override
  String get progressViewMessage => 'ดูข้อความ';

  @override
  String get pushTitle => 'การแจ้งเตือนเบื้องหลัง';

  @override
  String get pushIntro =>
      'รับการแจ้งเตือนส่วนตัวเมื่อมีเรื่องที่ต้องให้คุณจัดการ แม้ปิดแอปอยู่ รายละเอียดจะอยู่ภายในการเชื่อมต่อที่เข้ารหัสของคุณเท่านั้น';

  @override
  String get pushLoading => 'กำลังตรวจสอบการตั้งค่าการแจ้งเตือน…';

  @override
  String get pushError =>
      'อัปเดตการแจ้งเตือนไม่ได้ ตรวจสอบการเชื่อมต่อแล้วลองอีกครั้ง';

  @override
  String get pushEnable => 'เปิดการแจ้งเตือน';

  @override
  String get pushDisable => 'ปิดการแจ้งเตือน';

  @override
  String get pushQuiet => 'พักการแจ้งเตือนบนอุปกรณ์นี้';

  @override
  String get pushCategories => 'แจ้งเตือนฉันเกี่ยวกับ';

  @override
  String get pushCategoryAgents => 'เอเจนต์';

  @override
  String get pushCategoryMessages => 'ข้อความ';

  @override
  String get pushCategoryPullRequests => 'Pull request';

  @override
  String get pushCategoryTickets => 'ตั๋วงาน';

  @override
  String get pushCategoryCalendar => 'ปฏิทิน';

  @override
  String get pushCategoryMachines => 'เครื่อง';

  @override
  String get pushSecureOrigin => 'การแจ้งเตือนต้องใช้ HTTPS';

  @override
  String get pushInstallIos =>
      'บน iPhone หรือ iPad ให้เพิ่มแอปนี้ไปยังหน้าจอโฮม แล้วเปิดจากที่นั่นเพื่อเปิดการแจ้งเตือน';

  @override
  String get pushUnsupported => 'เบราว์เซอร์นี้ไม่รองรับการแจ้งเตือนเบื้องหลัง';

  @override
  String get pushDenied =>
      'เบราว์เซอร์แจ้งว่าการแจ้งเตือนถูกบล็อก ตรวจสอบสิทธิ์ของเว็บไซต์นี้และการตั้งค่าการแจ้งเตือนของเบราว์เซอร์หรืออุปกรณ์ แล้วรีเฟรชหน้า';

  @override
  String get pushOsHint =>
      'เบราว์เซอร์ของคุณต้องได้รับสิทธิ์แสดงการแจ้งเตือนในการตั้งค่าระบบของอุปกรณ์ด้วย';

  @override
  String get pushServiceUnavailable =>
      'บริการพุชของเบราว์เซอร์ปฏิเสธการสมัครรับ เบราว์เซอร์บางตัว เช่น Brave ปิดบริการนี้ไว้เป็นค่าเริ่มต้น: มองหาตัวเลือกข้อความพุชในการตั้งค่าความเป็นส่วนตัวของเบราว์เซอร์ แล้วลองอีกครั้ง';

  @override
  String get pushWorkerUnavailable =>
      'ไม่สามารถเริ่มบริการการแจ้งเตือนในเบราว์เซอร์นี้ได้ โหลดหน้าใหม่แล้วลองอีกครั้ง';

  @override
  String get pushResubscribe => 'เชื่อมต่อการแจ้งเตือนอีกครั้ง';

  @override
  String get pushStatusEnabled => 'เปิดการแจ้งเตือนสำหรับอุปกรณ์นี้แล้ว';

  @override
  String get pushStatusDisabled => 'ปิดการแจ้งเตือนสำหรับอุปกรณ์นี้แล้ว';

  @override
  String get credentialsTitle => 'การเชื่อมต่อและข้อมูลรับรอง';

  @override
  String get credentialsIntro =>
      'เชื่อมต่อบัญชีที่ใช้ในการรันและการผสานการทำงาน ข้อมูลลับเก็บไว้บนเซิร์ฟเวอร์ของคุณ ไม่ใช่ในโทรศัพท์นี้';

  @override
  String get credentialsModelProviders => 'ผู้ให้บริการโมเดล';

  @override
  String get credentialsOwnerOnly =>
      'เฉพาะเจ้าของเซิร์ฟเวอร์เท่านั้นที่เพิ่ม ลงชื่อเข้าใช้ หรือลบข้อมูลรับรองของผู้ให้บริการโมเดลได้ คีย์เหล่านี้ใช้ร่วมกันระหว่างเวิร์กสเปซ';

  @override
  String get credentialsContactOwner =>
      'ขอให้เจ้าของเซิร์ฟเวอร์เชื่อมต่อผู้ให้บริการที่การรันซึ่งถูกบล็อกต้องใช้';

  @override
  String get credentialsClaudeCode => 'Claude Code';

  @override
  String get credentialsClaudeHostOnly =>
      'Claude Code ลงชื่อเข้าใช้ผ่าน CLI บนเครื่องโฮสต์ ขอให้เจ้าของเซิร์ฟเวอร์ลงชื่อเข้าใช้หรือต่ออายุการเข้าสู่ระบบผ่านเทอร์มินัลของเครื่องโฮสต์ โทรศัพท์นี้ทำไม่ได้';

  @override
  String get credentialsYourForgeAccounts => 'บัญชีแพลตฟอร์มโฮสต์โค้ดของคุณ';

  @override
  String get credentialsYourTicketingAccount => 'บัญชีระบบตั๋วงานของคุณ';

  @override
  String get credentialsLocalTicketsNoLogin =>
      'ตั๋วงานในเครื่องไม่ต้องลงชื่อเข้าใช้ หากเวิร์กสเปซใช้ Linear ให้เชื่อมต่อ Linear ที่นี่';

  @override
  String get credentialsMembershipRequired =>
      'เข้าร่วมเวิร์กสเปซเพื่อจัดการข้อมูลรับรองของแพลตฟอร์มโฮสต์โค้ดหรือระบบตั๋วงาน ขอสิทธิ์จากผู้ดูแลเวิร์กสเปซ';

  @override
  String get credentialsSwitchWorkspace =>
      'ลิงก์นี้ชี้ไปยังเวิร์กสเปซอื่น สลับไปยังเวิร์กสเปซนั้นก่อนเปลี่ยนข้อมูลรับรอง';

  @override
  String get credentialsReturnToInbox =>
      'กลับไปที่กล่องขาเข้าเพื่อลองรันงานที่ถูกบล็อกอีกครั้งเมื่อเชื่อมต่อข้อมูลรับรองแล้ว เครื่องโฮสต์จะตรวจสอบการรันที่พักไว้โดยอัตโนมัติด้วย';

  @override
  String get credentialsLoadFailed =>
      'โหลดการเชื่อมต่อไม่ได้ ตรวจสอบการเชื่อมต่อเซิร์ฟเวอร์แล้วลองอีกครั้ง';

  @override
  String get credentialsOperationFailed =>
      'เปลี่ยนการเชื่อมต่อนี้ไม่ได้ ตรวจสอบการเชื่อมต่อเซิร์ฟเวอร์ สิทธิ์ของคุณ และข้อมูลรับรอง แล้วลองอีกครั้ง';

  @override
  String get credentialsConnected => 'เชื่อมต่อแล้ว';

  @override
  String get credentialsNotConnected => 'ยังไม่เชื่อมต่อ';

  @override
  String credentialsSignedInAs(String username) {
    return 'ลงชื่อเข้าใช้เป็น $username';
  }

  @override
  String get credentialsAccount => 'บัญชีที่เชื่อมต่อ';

  @override
  String get credentialsStoredKey => 'คีย์ที่จัดเก็บไว้';

  @override
  String get credentialsActive => 'ใช้งานอยู่';

  @override
  String get credentialsRemove => 'ลบออก';

  @override
  String get credentialsRemoveConfirm =>
      'ลบข้อมูลรับรองที่บันทึกไว้หรือไม่? คุณอาจต้องลงชื่อเข้าใช้อีกครั้ง';

  @override
  String get credentialsApiKey => 'คีย์ API';

  @override
  String get credentialsApiKeyHint => 'วางคีย์ API ของผู้ให้บริการ';

  @override
  String get credentialsBrowserLogin => 'ลงชื่อเข้าใช้ผ่านเบราว์เซอร์';

  @override
  String get credentialsSignInAgain => 'ลงชื่อเข้าใช้อีกครั้ง';

  @override
  String get credentialsWaitingForLogin =>
      'กำลังรอการอนุญาตในเบราว์เซอร์ของคุณ…';

  @override
  String get credentialsConnectCodePrompt => 'รหัสยืนยัน';

  @override
  String get credentialsConnectCodeMalformed =>
      'ดูไม่เหมือนรหัสลงชื่อเข้าใช้ รหัสประกอบด้วยตัวอักษรและตัวเลข 8 ตัว';

  @override
  String get credentialsSignInInvalidCode =>
      'รหัสนี้ไม่ตรงกับการลงชื่อเข้าใช้นี้ ตรวจสอบแล้วลองอีกครั้ง';

  @override
  String get credentialsSignInTooManyCodes =>
      'ใส่รหัสผิดหลายครั้งเกินไป เริ่มการลงชื่อเข้าใช้ใหม่';

  @override
  String get credentialsSignInRetryLater =>
      'บริการลงชื่อเข้าใช้ไม่ตอบสนองในขณะนี้ รอหนึ่งนาทีแล้วลองอีกครั้ง';

  @override
  String get credentialsSignInRefused =>
      'การลงชื่อเข้าใช้ถูกปฏิเสธ เริ่มใหม่และอนุมัติสิทธิ์ทั้งหมดที่ขอ';

  @override
  String get credentialsSignInNotSaved =>
      'ลงชื่อเข้าใช้สำเร็จ แต่เซิร์ฟเวอร์บันทึกไม่ได้ ลองอีกครั้ง';

  @override
  String credentialsSignInUnavailable(String provider) {
    return 'เซิร์ฟเวอร์นี้ยังไม่ได้ตั้งค่าการลงชื่อเข้าใช้ $provider';
  }

  @override
  String get credentialsSignInPhoneUnreachable =>
      'ไม่สามารถเข้าถึงที่อยู่ตอบกลับการลงชื่อเข้าใช้ของเซิร์ฟเวอร์นี้จากโทรศัพท์ได้อย่างปลอดภัย ลงชื่อเข้าใช้จากแอปเดสก์ท็อป หรือขอให้เจ้าของเซิร์ฟเวอร์ตั้งค่าที่อยู่ HTTPS สาธารณะ';

  @override
  String get credentialsLoginTimedOut =>
      'การเข้าสู่ระบบหมดอายุแล้ว เริ่มลงชื่อเข้าใช้อีกครั้ง';

  @override
  String get credentialsCopyCode => 'คัดลอกรหัส';

  @override
  String get credentialsDeviceCodeHint =>
      'ยืนยันรหัสนี้บนหน้าของผู้ให้บริการ เปิดหน้าจอนี้ไว้ระหว่างที่เซิร์ฟเวอร์ลงชื่อเข้าใช้ให้เสร็จ';

  @override
  String get credentialsPasteRedirect => 'รหัสอนุญาตหรือ URL เปลี่ยนเส้นทาง';

  @override
  String get credentialsPasteRedirectHint =>
      'วางรหัสหรือ URL เปลี่ยนเส้นทางแบบเต็มจากผู้ให้บริการ';

  @override
  String get credentialsCompleteLogin => 'ลงชื่อเข้าใช้ให้เสร็จ';

  @override
  String get credentialsUpdateToken => 'อัปเดตโทเค็น';

  @override
  String get credentialsAddToken => 'เพิ่มโทเค็น';

  @override
  String get credentialsPersonalToken => 'โทเค็นการเข้าถึงส่วนบุคคล';

  @override
  String get credentialsPersonalTokenHint => 'วางโทเค็นการเข้าถึงส่วนบุคคล';

  @override
  String get credentialsStopWatching => 'หยุดติดตาม';

  @override
  String get transcriptClaudeSignInExpiredTitle =>
      'การลงชื่อเข้าใช้ Claude Code หมดอายุ';

  @override
  String get transcriptClaudeSignInExpiredBody =>
      'การทำงานหยุดลงเพราะไม่ได้ลงชื่อเข้าใช้บัญชี Claude Code หรือการลงชื่อเข้าใช้ใช้ไม่ได้อีกต่อไป ลงชื่อเข้าใช้ในการตั้งค่า → เซิร์ฟเวอร์ → ผู้ให้บริการโมเดล แล้วลองรอบนี้ใหม่';

  @override
  String get transcriptSignInExpiredTitle =>
      'การลงชื่อเข้าใช้ผู้ให้บริการหมดอายุ';

  @override
  String get transcriptSignInExpiredBody =>
      'การทำงานหยุดลงเพราะข้อมูลรับรองของผู้ให้บริการใช้ไม่ได้อีกต่อไป เชื่อมต่อใหม่ในการตั้งค่า → เซิร์ฟเวอร์ → ผู้ให้บริการโมเดล แล้วลองรอบนี้ใหม่';

  @override
  String get permissionHostExecution => 'รันคำสั่งบนโฮสต์';

  @override
  String get permissionControlPlaneWrite => 'เปลี่ยนแปลงสเปซ การสนทนา และรัน';

  @override
  String get permissionControlPlaneDelete => 'ลบสเปซ ไปป์ไลน์ และรัน';

  @override
  String get permissionAutomationChange =>
      'เปลี่ยนไปป์ไลน์ ทริกเกอร์ และตารางเวลา';

  @override
  String get permissionRunStart => 'เริ่มรันในสเปซและไปป์ไลน์อื่น';

  @override
  String credentialsSignInLapsed(String provider) {
    return 'การลงชื่อเข้าใช้ $provider ของคุณหมดอายุแล้ว ลงชื่อเข้าใช้อีกครั้ง';
  }

  @override
  String get credentialsSignInPaused =>
      'หยุดชั่วคราว: บริการลงชื่อเข้าใช้ของเวิร์กสเปซนี้เปลี่ยนไป จะใช้งานได้อีกครั้งเมื่อบริการกลับมา';

  @override
  String credentialsProviderUnreachable(String provider) {
    return 'ติดต่อ $provider ไม่ได้ในขณะนี้ กำลังลองใหม่';
  }

  @override
  String get credentialsScopeWorkspace => 'เฉพาะเวิร์กสเปซนี้';

  @override
  String get credentialsScopeAllWorkspaces => 'ทุกเวิร์กสเปซ';

  @override
  String get credentialsRemoveConfirmWorkspace =>
      'ลบข้อมูลรับรองที่บันทึกไว้ออกจากเวิร์กสเปซนี้หรือไม่ เวิร์กสเปซอื่นยังคงเก็บของตัวเองไว้';

  @override
  String get credentialsRemoveConfirmAllWorkspaces =>
      'ลบข้อมูลรับรองที่บันทึกไว้ออกจากทุกเวิร์กสเปซที่ใช้ร่วมกันหรือไม่';

  @override
  String get credentialsSignInServerRestarted =>
      'เซิร์ฟเวอร์รีสตาร์ตแล้ว เริ่มลงชื่อเข้าใช้ใหม่อีกครั้ง';

  @override
  String repoAccessInstallApp(String owner, String names) {
    return 'ติดตั้ง GitHub App บน $owner เพื่อให้ระบบอัตโนมัติเข้าถึง $names ได้ แตะเพื่อเปิด GitHub';
  }

  @override
  String repoAccessAskAdminInstall(String owner, String names) {
    return 'ยังไม่ได้ติดตั้ง GitHub App บน $owner ระบบอัตโนมัติจึงเข้าถึง $names ไม่ได้ ขอให้ผู้ดูแลเวิร์กสเปซติดตั้ง';
  }

  @override
  String repoAccessAddToApp(String names) {
    return 'เพิ่ม $names ในรีโพสิทอรีของ GitHub App แตะเพื่อเปิด GitHub';
  }

  @override
  String repoAccessAskAdminAdd(String names) {
    return 'GitHub App ยังมองไม่เห็น $names ขอให้ผู้ดูแลเวิร์กสเปซเพิ่มลงในรีโพสิทอรีของแอป';
  }

  @override
  String repoAccessSuspended(String names) {
    return 'การติดตั้ง GitHub App ถูกระงับ ระบบอัตโนมัติสำหรับ $names หยุดชั่วคราวจนกว่าเจ้าของบัญชีจะกลับมาใช้การติดตั้งบน GitHub';
  }

  @override
  String repoAccessOwnerCannotSee(String names) {
    return 'ผู้รับผิดชอบระบบอัตโนมัติของเวิร์กสเปซนี้มองไม่เห็น $names อีกต่อไป จึงไม่มีอะไรทำงานที่นั่นในนามของเขา';
  }

  @override
  String repoAccessOwnerNotSignedIn(String names) {
    return 'ผู้รับผิดชอบระบบอัตโนมัติของเวิร์กสเปซนี้ยังไม่ได้ลงชื่อเข้าใช้ forge ระบบอัตโนมัติสำหรับ $names จึงรอจนกว่าเขาจะลงชื่อเข้าใช้';
  }

  @override
  String repoAccessRetrying(String names) {
    return 'ตรวจสอบสิทธิ์เข้าถึง $names ไม่ได้ กำลังลองใหม่';
  }

  @override
  String hiddenReposSignIn(int count, String forge) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'ลงชื่อเข้าใช้ $forge เพื่อดู pull request จากรีโพสิทอรีอีก $count รายการ',
    );
    return '$_temp0';
  }

  @override
  String hiddenReposNoForgeAccess(int count, String forge) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ซ่อนรีโพสิทอรี $count รายการ เพราะบัญชี $forge ของคุณมองไม่เห็น',
    );
    return '$_temp0';
  }

  @override
  String hiddenReposNoGrant(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'ซ่อนรีโพสิทอรี $count รายการ เพราะคุณไม่มีสิทธิ์เข้าถึงในเวิร์กสเปซนี้',
    );
    return '$_temp0';
  }

  @override
  String hiddenReposChecking(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'กำลังตรวจสอบสิทธิ์เข้าถึงรีโพสิทอรีอีก $count รายการ…',
    );
    return '$_temp0';
  }

  @override
  String get credentialsAtlassianEmail => 'อีเมลบัญชี Atlassian';

  @override
  String get credentialsAtlassianEmailInvalid =>
      'ป้อนที่อยู่อีเมลของบัญชี Atlassian ของคุณ';

  @override
  String get credentialsBitbucketApiToken => 'โทเค็น API';

  @override
  String repoAccessAutomationTokenMissing(String names) {
    return 'ไม่มีโทเค็นระบบอัตโนมัติใดอ่าน $names ได้ งานเบื้องหลังในนั้นจึงหยุดชั่วคราว ผู้ดูแลระบบเพิ่มโทเค็นได้ที่ การตั้งค่า → รีโพสิทอรี';
  }

  @override
  String get credentialsSignInConfirmInBrowser =>
      'ยืนยันในเบราว์เซอร์ของคุณ แล้วป้อนรหัสที่แสดงขึ้นมา';

  @override
  String get credentialsSignInAccountAlreadyBound =>
      'บัญชีนี้เชื่อมต่ออยู่กับผู้ใช้อีกคนบนเซิร์ฟเวอร์นี้แล้ว ลงชื่อเข้าใช้ด้วยบัญชีอื่น';

  @override
  String credentialsTokenUnreachable(String provider) {
    return 'ติดต่อ $provider เพื่อตรวจสอบโทเค็นนี้ไม่ได้ ลองอีกครั้งในอีกสักครู่';
  }

  @override
  String credentialsTokenRejected(String provider) {
    return '$provider ไม่ยอมรับโทเค็นนี้ ตรวจสอบว่าคุณคัดลอกครบทั้งหมดและยังไม่ถูกเพิกถอน';
  }

  @override
  String credentialsTokenWrongKind(String provider) {
    return 'นี่ไม่ใช่โทเค็นส่วนตัว วางโทเค็นการเข้าถึงส่วนตัวจากบัญชี $provider ของคุณเอง ไม่ใช่โทเค็นของโปรเจกต์ กลุ่ม เวิร์กสเปซ หรือบอท';
  }

  @override
  String credentialsTokenNarrowScope(String scope) {
    return 'โทเค็นนี้ไม่มีสิทธิ์ $scope ซึ่งจำเป็นสำหรับการรีวิวและแสดงความคิดเห็น สร้างโทเค็นที่มีสิทธิ์นั้น';
  }

  @override
  String get credentialsTokenExpired =>
      'โทเค็นนี้หมดอายุแล้ว สร้างโทเค็นใหม่และวางที่นี่';

  @override
  String get credentialsSignInRateLimited =>
      'มีคำขอมากเกินไปในตอนนี้ รอสักครู่แล้วลองอีกครั้ง';

  @override
  String get credentialsSignInCancelled =>
      'การลงชื่อเข้าใช้ถูกยกเลิกหรือถูกปฏิเสธ เริ่มใหม่เมื่อคุณพร้อม';

  @override
  String get credentialsSignInNoLongerOpen =>
      'การลงชื่อเข้าใช้นี้ไม่เปิดอยู่แล้ว: ถูกยกเลิก ใช้ไปแล้ว หรือถูกแทนที่ เริ่มใหม่อีกครั้ง';

  @override
  String get noWorkspacesYetHint =>
      'ผู้ดูแลเวิร์กสเปซต้องเชิญคุณ หรือเจ้าของเซิร์ฟเวอร์สามารถสร้างเวิร์กสเปซให้คุณได้';

  @override
  String repoAccessReplaced(String repos, String forge) {
    return '$repos ตอนนี้ชี้ไปยังรีโพสิทอรีอื่นบน $forge เชื่อมโยงใหม่จากแอปเดสก์ท็อปหรือเว็บเพื่อใช้งานต่อ';
  }

  @override
  String repoAccessAskAdminRelink(String repos, String forge) {
    return '$repos ตอนนี้ชี้ไปยังรีโพสิทอรีอื่นบน $forge ผู้ดูแลเวิร์กสเปซต้องเชื่อมโยงใหม่ก่อนจึงจะใช้ได้อีก';
  }

  @override
  String get runSandboxUnavailableTitle =>
      'เอเจนต์ต้องมีแซนด์บ็อกซ์บนเซิร์ฟเวอร์นี้';

  @override
  String get runSandboxUnavailable =>
      'เซิร์ฟเวอร์นี้ไม่มีแซนด์บ็อกซ์ ดังนั้นมีเพียงเจ้าของเท่านั้นที่รันเอเจนต์ที่นี่ได้ เจ้าของสามารถติดตั้งแซนด์บ็อกซ์หรือปิดการใช้แซนด์บ็อกซ์สำหรับทุกคนได้';

  @override
  String get scriptToolCalls => 'การเรียกเครื่องมือ';

  @override
  String scriptCallCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count การเรียก',
      one: '1 การเรียก',
    );
    return '$_temp0';
  }

  @override
  String scriptCallsRunning(int count) {
    return 'กำลังรัน $count รายการ';
  }

  @override
  String scriptCallsOk(int count) {
    return 'สำเร็จ $count';
  }

  @override
  String scriptCallsFailed(int count) {
    return 'ล้มเหลว $count';
  }

  @override
  String scriptCallsDenied(int count) {
    return 'ปฏิเสธ $count';
  }

  @override
  String scriptCallsCancelled(int count) {
    return 'ยกเลิก $count';
  }

  @override
  String scriptCallsQueued(int count) {
    return 'อยู่ในคิว $count';
  }

  @override
  String scriptCallsSkipped(int count) {
    return 'ข้ามแล้ว $count';
  }

  @override
  String get scriptStepQueued => 'อยู่ในคิว';

  @override
  String get scriptStepSkipped => 'ข้ามแล้ว';

  @override
  String get scriptGroupLoop => 'ลูป';

  @override
  String get scriptGroupEach => 'สำหรับแต่ละรายการ';

  @override
  String get scriptGroupParallel => 'ทำพร้อมกัน';

  @override
  String get scriptGroupFunction => 'ฟังก์ชัน';

  @override
  String scriptCallsHidden(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'แสดงเพิ่ม $count การเรียก',
      one: 'แสดงเพิ่ม 1 การเรียก',
    );
    return '$_temp0';
  }

  @override
  String get scriptCallsUnplaced => 'การเรียกที่ไม่ตรงกับตำแหน่งในสคริปต์';

  @override
  String get scriptToolComputed => 'เครื่องมือ';

  @override
  String scriptStepSemantics(String subject, String state) {
    return '$subject, $state';
  }

  @override
  String get scriptSourceLabel => 'สคริปต์';

  @override
  String scriptSourceLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count บรรทัด',
      one: '1 บรรทัด',
    );
    return '$_temp0';
  }

  @override
  String get scriptStateRunning => 'กำลังรัน';

  @override
  String get scriptStateCompleted => 'เสร็จแล้ว';

  @override
  String get scriptStateFailed => 'ล้มเหลว';

  @override
  String get scriptStateTimedOut => 'หมดเวลา';

  @override
  String get scriptStateCancelled => 'ยกเลิกแล้ว';

  @override
  String get scriptStateMemoryExceeded => 'หน่วยความจำไม่พอ';

  @override
  String get scriptStateOutputExceeded => 'เอาต์พุตมากเกินไป';

  @override
  String get scriptStateSandboxError => 'ข้อผิดพลาดของแซนด์บ็อกซ์';

  @override
  String get scriptStateRefused => 'ปฏิเสธ';

  @override
  String get scriptOriginLine => 'จากสคริปต์ที่เอเจนต์กำลังรันอยู่';

  @override
  String get codeModeTitle => 'โหมดโค้ด';

  @override
  String get codeModeAvailable => 'พร้อมใช้';

  @override
  String get codeModeUnavailable => 'ไม่พร้อมใช้';

  @override
  String codeModeUnavailableNote(String reason) {
    return 'เซิร์ฟเวอร์นี้รันสคริปต์ไม่ได้ เอเจนต์ที่นี่จึงเรียกใช้เครื่องมือทีละอย่าง เซิร์ฟเวอร์ระบุว่า: $reason';
  }

  @override
  String get codeModeNoReason => 'ไม่ได้ระบุเหตุผล';

  @override
  String get workKindUnknown => 'ด้วยเหตุผลที่แอปเวอร์ชันนี้ไม่รู้จัก:';

  @override
  String get workRefusalUnknown => 'เซิร์ฟเวอร์ปฏิเสธสิ่งนี้:';

  @override
  String workActionFailed(String error) {
    return 'ทำไม่สำเร็จ: $error';
  }

  @override
  String get wakeKindStopped => 'พักไว้เพราะมีคนหยุดการรัน';

  @override
  String get wakeKindAttempts => 'ส่งไม่สำเร็จสามครั้ง';

  @override
  String get wakeKindAgentDeleted => 'การสนทนานี้ไม่มีอยู่แล้ว';

  @override
  String get wakeKindAgentNotDispatchable => 'การสนทนาย่อยนี้ถูกปิดแล้ว';

  @override
  String get wakeKindConversationArchived => 'การสนทนานี้ถูกเก็บถาวรแล้ว';

  @override
  String get wakeKindPersonRemoved =>
      'บุคคลที่การปลุกนี้ทำแทนออกจากเวิร์กสเปซแล้ว';

  @override
  String get wakeKindBudgetBlocked => 'งบประมาณกำลังบล็อกการรัน';

  @override
  String get wakeKindTakeOver => 'มีคนเข้าควบคุม worktree แล้ว';

  @override
  String get wakeKindRateCapConversation =>
      'การสนทนานี้เริ่มการรัน 30 ครั้งจากการปลุกในชั่วโมงที่ผ่านมา';

  @override
  String get wakeKindRateCapWorkspace =>
      'เวิร์กสเปซนี้เริ่มการรัน 300 ครั้งจากการปลุกในชั่วโมงที่ผ่านมา';

  @override
  String get wakeKindLiveRunNoInput => 'การรันสดของเอเจนต์ที่นี่ไม่รับอินพุต';

  @override
  String get wakeKindLiveRunOtherOptions =>
      'การรันสดของเอเจนต์ที่นี่ทำงานต่างออกไป จึงจะเริ่มการรันของตัวเองหลังจากนั้น';

  @override
  String get wakeKindLiveRunOtherPerson =>
      'การรันสดของเอเจนต์ที่นี่ทำแทนคนอื่น จึงจะเริ่มการรันของตัวเองหลังจากนั้น';

  @override
  String get wakeKindDispatchRefused => 'ไม่สามารถเริ่มการรันได้';

  @override
  String get wakeKindSandboxUnavailable =>
      'ไม่มีแซนด์บ็อกซ์สำหรับการรันแบบอ่านอย่างเดียว';

  @override
  String get wakeKindReadOnlyUnavailable =>
      'แบ็กเอนด์ของเอเจนต์นี้รักษาการรันให้เป็นแบบอ่านอย่างเดียวไม่ได้';

  @override
  String get wakeKindServerStopped => 'การรีสตาร์ทเซิร์ฟเวอร์หยุดการรัน';

  @override
  String get wakeKindServerRestarted =>
      'เซิร์ฟเวอร์รีสตาร์ทระหว่างการรันของบุคคล';

  @override
  String get wakeKindGuardFailed => 'การตรวจก่อนส่งไม่ผ่าน';

  @override
  String get wakeKindLimit =>
      'กำลังรอให้ขีดจำกัดการใช้งานของผู้ให้บริการรีเซ็ต';

  @override
  String get wakeKindLimitRunLive =>
      'กำลังรอให้การรันที่ถึงขีดจำกัดการใช้งานสิ้นสุด';

  @override
  String get wakeKindWakeMissed => 'พลาดไปขณะเซิร์ฟเวอร์ปิดอยู่';

  @override
  String get wakeKindPipelineRunEnded => 'การรันไปป์ไลน์สิ้นสุดแล้ว';

  @override
  String get wakeKindGoalEnded => 'เป้าหมายสิ้นสุดแล้ว';

  @override
  String get wakeKindGoalBudgetExhausted => 'เป้าหมายใช้งบประมาณหมดแล้ว';

  @override
  String get wakeKindGoalReviewStale => 'เป้าหมายเปลี่ยนไปตั้งแต่ขอการรีวิวนี้';

  @override
  String get wakeKindGoalPaused => 'เป้าหมายหยุดชั่วคราวอยู่';

  @override
  String get wakeKindGoalHeld => 'เป้าหมายถูกพักไว้';

  @override
  String get wakeKindGoalStopped => 'เป้าหมายถูกหยุดแล้ว';

  @override
  String get wakeKindAskSettled => 'คำถามที่การปลุกนี้ตอบ ถูกตัดสินไปแล้ว';

  @override
  String get wakeKindRuleEnded => 'ตารางเวลาสิ้นสุดแล้ว';

  @override
  String get wakeRefusalNotYours =>
      'การปลุกนี้ทำแทนคนอื่น มีเพียงเขาเท่านั้นที่ส่ง ทำต่อ หรือยกเลิกได้';

  @override
  String get wakeRefusalSettled => 'การปลุกนี้จบไปแล้ว';

  @override
  String get goalRefusalAlreadyActive =>
      'การสนทนานี้มีเป้าหมายที่ใช้งานอยู่แล้ว';

  @override
  String get goalRefusalNotInReview => 'เป้าหมายนี้ไม่ได้รอการรีวิว';

  @override
  String get goalRefusalEvidenceIncomplete => 'หลักฐานของเป้าหมายยังไม่ครบถ้วน';

  @override
  String get goalRefusalClaimPending =>
      'การอ้างว่าเสร็จแล้วยังอยู่ระหว่างการตรวจสอบ';

  @override
  String get goalRefusalNotActiveSegment =>
      'เป้าหมายนี้ไม่มีช่วงที่กำลังรันอยู่';

  @override
  String get goalRefusalNotYours =>
      'มีเพียงบุคคลที่เริ่มเป้าหมายนี้เท่านั้นที่ทำสิ่งนั้นได้';

  @override
  String get goalRefusalNotPaused => 'หยุดเป้าหมายชั่วคราวก่อน';

  @override
  String get goalRefusalContractInvalid => 'อ่านข้อกำหนดของเป้าหมายไม่ได้';

  @override
  String get goalRefusalCommandInvalid => 'อ่านเป้าหมายนี้ไม่ได้:';

  @override
  String get wakeRuleRefusalIntervalTooShort =>
      'ช่วงเวลาสั้นเกินไป เลือกอย่างน้อยหนึ่งนาที';

  @override
  String get wakeRuleRefusalTooSoon =>
      'เวลานั้นใกล้เกินไป เลือกเวลาที่ช้ากว่านี้';

  @override
  String get wakeRuleRefusalLineageEnded =>
      'ชุดการปลุกนี้ใช้จำนวนรันหรือเวลาครบแล้ว';

  @override
  String get wakeRuleRefusalWatchTargetUnreadable =>
      'คุณอ่านสิ่งที่จะเฝ้าดูนี้ไม่ได้';

  @override
  String get wakeRuleRefusalExpiryRequired => 'ใส่วันสิ้นสุดหรือจำนวนรัน';

  @override
  String get wakeRuleRefusalLimitReached =>
      'การสนทนานี้มีตารางเวลาครบตามจำนวนที่กำหนดแล้ว';

  @override
  String get wakeRuleRefusalInvalidWhen => 'อ่านเวลานั้นไม่ได้';

  @override
  String get wakeRuleRefusalNoteTooLong => 'โน้ตยาวเกินไป';

  @override
  String get wakeRuleRefusalExpiryTooLong => 'วันสิ้นสุดอยู่ไกลเกินไป';

  @override
  String get wakeRuleRefusalLimitOutOfRange =>
      'จำนวนรัน วัน หรืองบประมาณที่จำกัดอยู่นอกช่วงที่อนุญาต';

  @override
  String get wakeRuleRefusalNextOutsideLoop =>
      'มีเพียงลูปเท่านั้นที่เลือกเวลาครั้งถัดไปเองได้';

  @override
  String get wakeRuleRefusalWatchRefused => 'สิ่งนี้เฝ้าดูไม่ได้';

  @override
  String get wakeRuleRefusalRuleEnded => 'ตารางเวลานั้นสิ้นสุดแล้ว';

  @override
  String get wakeRuleRefusalNotYours => 'ตารางเวลานั้นเป็นของคนอื่น';

  @override
  String get wakeRuleEndFired => 'รันครั้งเดียวตามที่ตั้งไว้แล้ว';

  @override
  String get wakeRuleEndExpired => 'ถึงวันสิ้นสุดแล้ว';

  @override
  String get wakeRuleEndRunCap => 'ใช้จำนวนรันครบแล้ว';

  @override
  String get wakeRuleEndCostCap => 'ถึงเพดานค่าใช้จ่ายแล้ว';

  @override
  String get wakeRuleEndGoalEnded => 'เป้าหมายสิ้นสุดแล้ว';

  @override
  String get wakeRuleEndCancelled => 'ถูกยกเลิกแล้ว';

  @override
  String get wakeRuleEndMemberRemoved =>
      'บุคคลที่เป็นเจ้าของออกจากเวิร์กสเปซแล้ว';

  @override
  String get wakeRuleEndInvalidRow => 'ไม่สามารถอ่านการตั้งค่าที่เก็บไว้ได้';

  @override
  String goalHoldWorking(int segment) {
    final intl.NumberFormat segmentNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String segmentString = segmentNumberFormat.format(segment);

    return 'กำลังทำงานช่วงที่ $segmentString ไม่ต้องให้ใครดำเนินการ';
  }

  @override
  String get goalHoldWaiting =>
      'กำลังรองานที่ต้องได้รับ จะดำเนินการต่อเองโดยอัตโนมัติ';

  @override
  String goalHoldWaitingUntil(String time) {
    return 'กำลังรองานที่ต้องได้รับ จะดำเนินการต่อเองเวลา $time ที่ช้าที่สุด';
  }

  @override
  String get goalHoldVerifying =>
      'เป้าหมายบอกว่าเสร็จแล้ว เซิร์ฟเวอร์กำลังรันการตรวจ แล้วตัวตรวจจะตัดสิน';

  @override
  String get goalHoldLimit =>
      'หยุดชั่วคราวที่ขีดจำกัดการใช้งานของผู้ให้บริการ จะทำต่อเองหลังรีเซ็ต';

  @override
  String goalHoldLimitUntil(String time) {
    return 'หยุดชั่วคราวที่ขีดจำกัดการใช้งานของผู้ให้บริการ จะทำต่อเองเวลา $time';
  }

  @override
  String get goalHoldPerson =>
      'กำลังรอให้คนตอบในการสนทนา จะดำเนินการต่อเมื่อมีคนตอบ';

  @override
  String get goalHoldByPerson =>
      'บุคคลหยุดชั่วคราว จะหยุดอยู่จนกว่าจะมีคนทำต่อ';

  @override
  String get goalHoldNeedsReview =>
      'รอการรีวิว: ไปต่อเองไม่ได้ อนุมัติว่าเสร็จแล้ว ทำต่อ หรือยกเลิก';

  @override
  String get goalHoldBudget => 'ใช้งบประมาณหมดแล้ว เพิ่มงบประมาณเพื่อให้ทำต่อ';

  @override
  String goalHoldLimitParks(int count, int max) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);
    final intl.NumberFormat maxNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String maxString = maxNumberFormat.format(max);

    return 'การหยุดที่ขีดจำกัดการใช้งาน: $countString จาก $maxString';
  }

  @override
  String get goalHoldDetailStalled => 'ไม่มีความคืบหน้าในช่วงล่าสุด';

  @override
  String get goalHoldDetailStalledWaiting =>
      'รองานเดิมมา 24 ชั่วโมงโดยไม่มีความคืบหน้า';

  @override
  String get goalHoldDetailVerificationFailed => 'การตรวจล่าสุดไม่ผ่าน';

  @override
  String get goalHoldDetailCannotVerify => 'ตัวตรวจบอกไม่ได้ว่าเสร็จหรือยัง';

  @override
  String get goalHoldDetailSandboxUnavailable =>
      'ไม่มีแซนด์บ็อกซ์สำหรับรันการตรวจ';

  @override
  String get goalHoldDetailCheckerUnavailable =>
      'เอเจนต์ตัวตรวจใช้ไม่ได้ เลือกตัวตรวจอื่นแล้วทำต่อ';

  @override
  String get goalHoldDetailCheckBroken => 'การตรวจนี้รันไม่ได้:';

  @override
  String get goalHoldDetailWakeSkipped => 'การปลุกของเป้าหมายนี้ยังไม่ได้ส่ง';

  @override
  String get goalHoldDetailClaimPending => 'การอ้างว่าเสร็จแล้วกำลังรอการตรวจ';

  @override
  String get goalHoldDetailUnanswered =>
      'คำถามหรือคำขออนุมัติถึงบุคคลยังไม่ได้รับคำตอบ';

  @override
  String get goalHoldDetailLimitParks =>
      'หยุดที่ขีดจำกัดการใช้งานบ่อยเกินไป ตรวจดูแล้วทำต่อ';

  @override
  String get goalHoldDetailInput => 'กำลังรอคำตอบในการสนทนา';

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

    return 'ช่วงที่ $runString จาก $maxString';
  }

  @override
  String goalSegmentsNoCap(int run) {
    final intl.NumberFormat runNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String runString = runNumberFormat.format(run);

    return 'ช่วงที่ $runString ไม่จำกัด';
  }

  @override
  String goalMoney(String spent, String cap) {
    return 'ใช้ไป $spent จาก $cap';
  }

  @override
  String goalDeadline(String time) {
    return 'กำหนดเวลา $time';
  }

  @override
  String get goalPipelineStep => 'ขั้นตอนไปป์ไลน์กำลังดำเนินการตามเป้าหมายนี้';

  @override
  String get goalSummaryHeading => 'สรุปล่าสุด';

  @override
  String get goalDoneMeans => 'เสร็จแล้วหมายถึง';

  @override
  String get goalChecks => 'การตรวจสอบ';

  @override
  String get goalBoundaries => 'ขอบเขต';

  @override
  String get goalStopWhen => 'หยุดและถามเมื่อ';

  @override
  String get goalNoMachineCheck =>
      'ไม่มีการตรวจด้วยเครื่อง ตัวตรวจจะตัดสินจากสิ่งที่อ่านได้';

  @override
  String get goalCheckEnvironment => 'งานของสภาพแวดล้อม';

  @override
  String goalLastCheck(int round, String time) {
    final intl.NumberFormat roundNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String roundString = roundNumberFormat.format(round);

    return 'การตรวจล่าสุด รอบที่ $roundString เวลา $time';
  }

  @override
  String get goalClaim => 'สิ่งที่อ้าง';

  @override
  String get goalCheckPassed => 'ผ่าน';

  @override
  String goalCheckFailed(int code) {
    return 'ไม่ผ่าน exit $code';
  }

  @override
  String get goalCheckTimedOut => 'หมดเวลา';

  @override
  String get goalCheckNotRerun => 'ไม่รันซ้ำ: ไม่มีอะไรเปลี่ยน';

  @override
  String get goalCheckBroken => 'รันไม่ได้';

  @override
  String get goalCriterionMet => 'เป็นไปตามเกณฑ์';

  @override
  String get goalCriterionUnmet => 'ไม่เป็นไปตามเกณฑ์';

  @override
  String get goalCriterionCannotTell => 'บอกไม่ได้';

  @override
  String get goalVerdictPass => 'ผลสรุป: เสร็จแล้ว';

  @override
  String get goalVerdictFail => 'ผลสรุป: ยังไม่เสร็จ';

  @override
  String get goalVerdictCannotVerify => 'ผลสรุป: บอกไม่ได้';

  @override
  String get goalConcerns => 'ข้อกังวล';

  @override
  String goalVerifiedBy(String agent) {
    return 'ตรวจสอบโดย $agent';
  }

  @override
  String get goalClosedByPerson => 'บุคคลปิดโดยไม่มีการตรวจที่ผ่าน';

  @override
  String get goalApprove => 'อนุมัติการเสร็จสิ้น';

  @override
  String get goalApproveTitle => 'ปิดเป้าหมายนี้ว่าเสร็จแล้วใช่ไหม';

  @override
  String get goalApproveBody =>
      'ไม่มีการตรวจใดยืนยัน คุณปิดด้วยคำของตัวเอง และเป้าหมายจะบันทึกว่าบุคคลปิดโดยไม่ได้ตรวจสอบ';

  @override
  String get goalApproveConfirm => 'ปิดว่าเสร็จแล้ว';

  @override
  String get goalResumeNotYours =>
      'การทำต่อหรือเพิ่มงบประมาณเป็นสิทธิ์ของผู้ที่เริ่มเป้าหมายนี้';

  @override
  String get goalChooseChecker => 'เลือกตัวตรวจอื่น';

  @override
  String goalCheckerSet(String agent) {
    return '$agent ตรวจอยู่ตอนนี้ ทำต่อเพื่อตรวจอีกครั้ง';
  }

  @override
  String get goalSchedules => 'ตารางเวลา';

  @override
  String get goalRepeat => 'ซ้ำ';

  @override
  String get goalCreateChecks => 'การตรวจสอบ (ไม่บังคับ)';

  @override
  String get goalCreateCheckHint => 'คำสั่งที่ผ่านเมื่องานเสร็จ';

  @override
  String get goalCreateAddCheck => 'เพิ่มการตรวจ';

  @override
  String get goalCreateRemoveCheck => 'ลบการตรวจ';

  @override
  String get goalCreateSegmentCap => 'เพดานช่วง (ไม่บังคับ)';

  @override
  String get goalCreateSegmentInvalid =>
      'เพดานช่วงต้องเป็นจำนวนเต็มอย่างน้อย 1';

  @override
  String get scheduleCreateTitle => 'ซ้ำคำสั่ง';

  @override
  String get scheduleCadence => 'ความถี่';

  @override
  String get scheduleEveryMinutes => 'ทุก N นาที';

  @override
  String get scheduleEveryHours => 'ทุก N ชั่วโมง';

  @override
  String get scheduleSelfPaced => 'ตามจังหวะของเอเจนต์';

  @override
  String get scheduleSelfPacedHint =>
      'เอเจนต์เลือกระยะรอก่อนการรันครั้งถัดไปเองหลังแต่ละการรัน ตั้งแต่ 1 นาทีถึง 1 ชั่วโมง';

  @override
  String get scheduleInterval => 'ช่วงเวลา';

  @override
  String get scheduleNote => 'แต่ละการรันควรทำอะไร';

  @override
  String get scheduleCostCap => 'เพดานค่าใช้จ่ายเป็น USD (ไม่บังคับ)';

  @override
  String get scheduleExpiryDays => 'สิ้นสุดหลังจาก N วัน (ไม่บังคับ)';

  @override
  String get scheduleCreateInvalid =>
      'เลือกสเปซและเอเจนต์ เขียนว่าแต่ละการรันควรทำอะไร และกรอกจำนวนเต็มที่อย่างน้อยเป็น 1';

  @override
  String get scheduleCreateButton => 'เริ่มตารางเวลา';

  @override
  String get scheduleCreateConfirmTitle => 'เริ่มตารางเวลานี้ไหม';

  @override
  String scheduleCreateConfirmEveryMinutes(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'จะรันทุก $countString นาที เริ่มตอนนี้',
      one: 'จะรันทุกนาที เริ่มตอนนี้',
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
      other: 'จะรันทุก $countString ชั่วโมง เริ่มตอนนี้',
      one: 'จะรันทุกชั่วโมง เริ่มตอนนี้',
    );
    return '$_temp0';
  }

  @override
  String get scheduleCreateConfirmSelfPaced =>
      'จะรันตอนนี้ แล้วเอเจนต์เลือกว่าจะรันอีกเมื่อไร';

  @override
  String get scheduleCreated => 'เริ่มตารางเวลาแล้ว จะแสดงอยู่ใต้ตารางเวลา';

  @override
  String get schedulesTitle => 'ตารางเวลา';

  @override
  String get schedulesLoadFailed => 'โหลดตารางเวลาไม่ได้';

  @override
  String get schedulesEmpty => 'ไม่มีตารางเวลาหรือการเฝ้าดู';

  @override
  String get schedulesEmptyDescription =>
      'ซ้ำคำสั่งจากหน้าเป้าหมาย หรือส่ง /loop หรือ /schedule ในการสนทนา';

  @override
  String get scheduleMissing => 'ตารางเวลานี้ไม่มีให้ใช้แล้วในเวิร์กสเปซนี้';

  @override
  String scheduleEvery(String interval) {
    return 'ทุก $interval';
  }

  @override
  String get scheduleSelfPacedLoop => 'ลูปตามจังหวะของเอเจนต์';

  @override
  String get scheduleCron => 'ตารางเวลาแบบ cron';

  @override
  String scheduleOnce(String time) {
    return 'ครั้งเดียวเวลา $time';
  }

  @override
  String scheduleWatch(String event) {
    return 'เฝ้าดู: $event';
  }

  @override
  String get scheduleWatchPrChecks => 'การตรวจของ pull request';

  @override
  String get scheduleWatchPrReview => 'การรีวิวของ pull request';

  @override
  String get scheduleWatchPrMerged => 'การรวม pull request';

  @override
  String get scheduleWatchEnvironment => 'สภาพแวดล้อม';

  @override
  String get scheduleWatchTicket => 'ตั๋วงาน';

  @override
  String get scheduleWatchPipelineRun => 'การรันไปป์ไลน์';

  @override
  String get scheduleStatusActive => 'ใช้งานอยู่';

  @override
  String get scheduleStatusPaused => 'หยุดชั่วคราว';

  @override
  String get scheduleStatusEnded => 'สิ้นสุดแล้ว';

  @override
  String scheduleNext(String time) {
    return 'การรันครั้งถัดไป $time';
  }

  @override
  String scheduleLast(String time) {
    return 'การรันล่าสุด $time';
  }

  @override
  String scheduleRuns(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'รัน $countString ครั้ง',
      one: 'รัน 1 ครั้ง',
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

    return 'รัน $countString จาก $maxString ครั้ง';
  }

  @override
  String scheduleSkipped(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ข้าม $countString ครั้ง',
      one: 'ข้าม 1 ครั้ง',
    );
    return '$_temp0';
  }

  @override
  String scheduleEnds(String time) {
    return 'สิ้นสุด $time';
  }

  @override
  String scheduleChain(int count, String time) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'เป็นส่วนหนึ่งของสายโซ่: เหลือ $countString รัน สิ้นสุด $time';
  }

  @override
  String get scheduleNoteAgent => 'โน้ตของเอเจนต์ด้วยคำพูดของตัวเอง:';

  @override
  String get scheduleNotePerson => 'โน้ตของบุคคล:';

  @override
  String scheduleActsFor(String name) {
    return 'ทำแทน $name';
  }

  @override
  String get scheduleActsForBot => 'ไม่ได้ทำแทนบุคคลใด';

  @override
  String get scheduleGoalBound => 'สิ้นสุดไปพร้อมกับเป้าหมาย';

  @override
  String get schedulePause => 'หยุดชั่วคราว';

  @override
  String get scheduleResume => 'ทำต่อ';

  @override
  String get scheduleDelete => 'ลบ';

  @override
  String get scheduleRemove => 'ลบออก';

  @override
  String get scheduleDeleteTitle => 'ลบตารางเวลานี้ไหม';

  @override
  String get scheduleDeleteBody => 'จะหยุดถาวร สิ่งที่ทำไปแล้วจะไม่ถูกย้อนกลับ';

  @override
  String get scheduleRemoveTitle => 'ลบตารางเวลานี้ไหม';

  @override
  String get scheduleRemoveBody => 'รายการนี้จะหายไปจากรายการ';

  @override
  String get scheduleResumeNotYours =>
      'มีเพียงบุคคลที่ตารางเวลานี้ทำแทนเท่านั้นที่ทำต่อได้';

  @override
  String get scheduleResumeAdminOnly =>
      'มีเพียงผู้ดูแลเวิร์กสเปซเท่านั้นที่ทำต่อตารางเวลาที่ไม่มีบุคคลเป็นเจ้าของได้';

  @override
  String get scheduleOpenConversation => 'เปิดการสนทนา';

  @override
  String get progressWaiting => 'กำลังรอ';

  @override
  String get progressNothingWaiting => 'ไม่มีอะไรกำลังรอ';

  @override
  String get wakeOriginGoal => 'เป้าหมาย';

  @override
  String get wakeOriginGoalCheck => 'การตรวจสอบเป้าหมาย';

  @override
  String get wakeOriginGoalReview => 'การรีวิวเป้าหมาย';

  @override
  String get wakeOriginSchedule => 'ตารางเวลา';

  @override
  String get wakeOriginWatch => 'การเฝ้าดู';

  @override
  String get wakeOriginReply => 'ตอบกลับ';

  @override
  String get wakeOriginMessage => 'ข้อความ';

  @override
  String get wakeOriginWorkFinished => 'งานที่เสร็จแล้ว';

  @override
  String get wakeOriginLimitReset => 'ขีดจำกัดการใช้งานรีเซ็ต';

  @override
  String get wakeOriginRecovery => 'การกู้คืน';

  @override
  String get wakeOriginAssignment => 'การมอบหมาย';

  @override
  String get wakeOriginPipelineStep => 'ขั้นตอนไปป์ไลน์';

  @override
  String get wakeOriginImprovementReview => 'การรีวิวเพื่อปรับปรุง';

  @override
  String wakeOriginReplyFrom(String source, String agent) {
    String _temp0 = intl.Intl.selectLogic(source, {
      'parent': 'ตอบกลับจากการสนทนาแม่',
      'other': 'ตอบกลับจาก $agent',
    });
    return '$_temp0';
  }

  @override
  String wakeOriginMessageFrom(String source, String agent) {
    String _temp0 = intl.Intl.selectLogic(source, {
      'parent': 'ข้อความจากการสนทนาแม่',
      'other': 'ข้อความจาก $agent',
    });
    return '$_temp0';
  }

  @override
  String wakeOriginWorkFinishedBy(String source, String agent) {
    String _temp0 = intl.Intl.selectLogic(source, {
      'parent': 'งานที่เสร็จจากการสนทนาแม่',
      'other': 'งานที่เสร็จจาก $agent',
    });
    return '$_temp0';
  }

  @override
  String wakeDue(String time) {
    return 'ครบกำหนด $time';
  }

  @override
  String get wakeDueNow => 'ครบกำหนดตอนนี้';

  @override
  String get wakeHeld => 'พักไว้';

  @override
  String wakeExpires(String time) {
    return 'หมดอายุ $time';
  }

  @override
  String wakeAttempt(int attempt) {
    final intl.NumberFormat attemptNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String attemptString = attemptNumberFormat.format(attempt);

    return 'ครั้งที่ลอง $attemptString';
  }

  @override
  String get wakeCancel => 'ยกเลิก';

  @override
  String get wakeDeliverNow => 'ส่งตอนนี้';

  @override
  String get wakeResume => 'ทำต่อ';

  @override
  String get wakeDismiss => 'ปิดทิ้ง';

  @override
  String get wakeResumeOnlyTheirs =>
      'มีเพียงบุคคลที่การรันนี้เป็นของเท่านั้นที่ทำต่อได้';

  @override
  String get wakeRecovery =>
      'เซิร์ฟเวอร์รีสตาร์ทระหว่างการรันนี้ ทำต่อเพื่อดำเนินการต่อ หรือปิดทิ้ง';

  @override
  String limitParkTitle(String provider, String time) {
    return 'หยุดชั่วคราวเมื่อถึงขีดจำกัดการใช้งานของ $provider ซึ่งจะรีเซ็ตเวลา $time รันจะรอให้กดทำต่อ สูงสุด 7 วันหลังการรีเซ็ต';
  }

  @override
  String limitParkTitleUnnamed(String time) {
    return 'หยุดชั่วคราวเมื่อถึงขีดจำกัดการใช้งานของผู้ให้บริการ ซึ่งจะรีเซ็ตเวลา $time รันจะรอให้กดทำต่อ สูงสุด 7 วันหลังการรีเซ็ต';
  }

  @override
  String get limitParkResumeNow => 'ทำต่อตอนนี้';

  @override
  String get limitParkCancel => 'ยกเลิก';

  @override
  String limitParkResumed(String provider) {
    return 'ทำต่อหลังขีดจำกัดการใช้งานของ $provider แล้ว';
  }

  @override
  String limitParkGone(String provider) {
    return 'ไม่ได้รอที่ขีดจำกัดการใช้งานของ $provider แล้ว';
  }

  @override
  String get limitParkProviderUnknown => 'ผู้ให้บริการ';

  @override
  String get mobileHeldMessages => 'ข้อความที่พักไว้';

  @override
  String get heldSteeringTitle =>
      'พักไว้เพราะการรันจบลงก่อนจะรับข้อความได้ ส่งของคุณตอนนี้หรือลบออก';

  @override
  String get heldSteeringRelease => 'ส่งข้อความที่พักไว้';

  @override
  String get notifGoalCompleted => 'เป้าหมายเสร็จแล้ว';

  @override
  String get notifGoalFailed => 'เป้าหมายล้มเหลว';

  @override
  String get notifGoalCancelled => 'ยกเลิกเป้าหมายแล้ว';

  @override
  String get notifGoalBudgetExhausted => 'เป้าหมายใช้งบประมาณหมดแล้ว';

  @override
  String get notifGoalNeedsReview => 'มีเป้าหมายรอการรีวิวของคุณ';

  @override
  String get notifGoalNeedsPerson => 'มีเป้าหมายที่ต้องการคุณ';

  @override
  String get notifGoalOnHold => 'เป้าหมายถูกพักไว้';

  @override
  String get notifWakeRuleEnded => 'ตารางเวลาสิ้นสุดแล้ว';

  @override
  String notifWaitingDigest(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'มี $countString สิ่งรอคุณอยู่',
      one: 'มี 1 สิ่งรอคุณอยู่',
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
      other: 'มีการเสนอการปรับปรุง $countString รายการ',
      one: 'มีการเสนอการปรับปรุง 1 รายการ',
    );
    return '$_temp0';
  }

  @override
  String get notifPipelineRunHeld => 'การรันไปป์ไลน์ถูกพักไว้ที่งบประมาณ';

  @override
  String notifPipelineRunHeldBody(String spent, String cap) {
    return 'ใช้ไป $spent จาก $cap';
  }

  @override
  String get notifNeedsYou => 'ต้องการคุณ';

  @override
  String get notifDigestGoalReview => 'เป้าหมายรอการรีวิว';

  @override
  String get notifDigestGoalPerson => 'เป้าหมายต้องการบุคคล';

  @override
  String get notifDigestHeldWake => 'การปลุกที่พักไว้';

  @override
  String get notifDigestImprovement => 'การปรับปรุงที่เสนอ';

  @override
  String get wakeKindRulePaused => 'ตารางเวลาของการปลุกนี้ถูกหยุดชั่วคราว';

  @override
  String get wakeKindRuleBusy =>
      'เอเจนต์ไม่ว่าง และตารางเวลานี้ข้ามเวลาที่ไม่ว่าง';

  @override
  String get wakeKindRuleFolded =>
      'มีเหตุการณ์ของการเฝ้าดูเดียวกันที่มาทีหลังมาแทนที่';

  @override
  String get wakeKindRuleSuperseded =>
      'มีเวลาที่มาทีหลังของตารางเวลานี้มาแทนที่';

  @override
  String get wakeKindRuleNotified =>
      'ตารางเวลานี้ส่งแค่การแจ้งเตือน จึงไม่ได้เริ่มการรัน';

  @override
  String get wakeKindRuleLimitParked =>
      'ตารางเวลานี้รอให้ขีดจำกัดการใช้งานของผู้ให้บริการรีเซ็ต';

  @override
  String get improvementRefusalCooldown =>
      'การรีวิวการปรับปรุงในการสนทนานี้เพิ่งทำไปเมื่อสักครู่ ลองอีกครั้งภายหลัง';

  @override
  String get improvementRefusalQueued =>
      'การรีวิวการปรับปรุงของการสนทนานี้กำลังรอให้รันอยู่แล้ว';

  @override
  String get steeringRefusalHeldByLimit =>
      'ข้อความที่พักไว้ที่ขีดจำกัดการใช้งานส่งเองไม่ได้ จะรอให้การรันที่หยุดชั่วคราวทำต่อ';

  @override
  String limitParkCancelled(String provider) {
    return 'การรอที่ขีดจำกัดการใช้งานของ $provider ถูกยกเลิก';
  }

  @override
  String limitParkExpired(String provider) {
    return 'การรอที่ขีดจำกัดการใช้งานของ $provider หมดอายุก่อนการรันจะทำต่อ';
  }

  @override
  String limitParkSkipped(String provider) {
    return 'การรันไม่ได้ทำต่อหลังขีดจำกัดการใช้งานของ $provider';
  }

  @override
  String get heldSteeringLimitTitle =>
      'พักไว้ขณะรอขีดจำกัดการใช้งานรีเซ็ต ข้อความจะถูกส่งเมื่อบุคคลที่รันทำงานให้กดทำต่อ';

  @override
  String heldSteeringLimitAt(String time) {
    return 'พักไว้จนกว่าขีดจำกัดการใช้งานจะรีเซ็ตเวลา $time ข้อความจะถูกส่งเมื่อบุคคลที่รันทำงานให้กดทำต่อ';
  }

  @override
  String get heldSteeringOtherTitle => 'เซิร์ฟเวอร์พักไว้ คุณลบออกได้';

  @override
  String workRowWoke(int count, String who, String agent) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.selectLogic(who, {
      'checker': 'ปลุกตัวตรวจ สำหรับ $countString รายการที่รออยู่',
      'unnamed':
          'ปลุกเอเจนต์ของการสนทนานี้ สำหรับ $countString รายการที่รออยู่',
      'other': 'ปลุก $agent สำหรับ $countString รายการที่รออยู่',
    });
    String _temp1 = intl.Intl.selectLogic(who, {
      'checker': 'ปลุกตัวตรวจแล้ว',
      'unnamed': 'ปลุกเอเจนต์ของการสนทนานี้แล้ว',
      'other': 'ปลุก $agent แล้ว',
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
      'checker': 'พลาดการปลุกสำหรับตัวตรวจขณะเซิร์ฟเวอร์ปิดอยู่',
      'unnamed': 'พลาดการปลุกสำหรับเอเจนต์ของการสนทนานี้ขณะเซิร์ฟเวอร์ปิดอยู่',
      'other': 'พลาดการปลุกสำหรับ $agent ขณะเซิร์ฟเวอร์ปิดอยู่',
    });
    return '$_temp0';
  }

  @override
  String workRowWakeSkipped(String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'checker': 'การปลุกสำหรับตัวตรวจยังไม่ได้ส่ง',
      'unnamed': 'การปลุกสำหรับเอเจนต์ของการสนทนานี้ยังไม่ได้ส่ง',
      'other': 'การปลุกสำหรับ $agent ยังไม่ได้ส่ง',
    });
    return '$_temp0';
  }

  @override
  String get wakeForChecker => 'สำหรับตัวตรวจ';

  @override
  String workRowScheduleCreated(String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'unnamed': 'ตั้งตารางเวลาสำหรับเอเจนต์ของการสนทนานี้แล้ว',
      'other': 'ตั้งตารางเวลาสำหรับ $agent แล้ว',
    });
    return '$_temp0';
  }

  @override
  String workRowScheduleEnded(String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'unnamed': 'ตารางเวลาของเอเจนต์ในการสนทนานี้สิ้นสุดแล้ว',
      'other': 'ตารางเวลาของ $agent สิ้นสุดแล้ว',
    });
    return '$_temp0';
  }

  @override
  String workRowNoteFromAgent(String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'unnamed':
          'เอเจนต์ของการสนทนานี้ทิ้งโน้ตนี้ไว้ให้ตัวเอง ด้วยคำพูดของตัวเอง:',
      'other': '$agent ทิ้งโน้ตนี้ไว้ให้ตัวเอง ด้วยคำพูดของตัวเอง:',
    });
    return '$_temp0';
  }

  @override
  String get workRowNoteFromPerson => 'โน้ตตารางเวลาจากบุคคล:';

  @override
  String workRowCommandRefusedNamed(String command) {
    return 'คำสั่ง $command ถูกปฏิเสธ';
  }

  @override
  String get workRowCommandRefused => 'มีคำสั่งถูกปฏิเสธ';

  @override
  String workRowCapRaised(String person, String from, String to) {
    return '$person เพิ่มเพดานการใช้จ่ายของไปป์ไลน์จาก $from เป็น $to';
  }

  @override
  String workRowCapRaisedNoAmounts(String person) {
    return '$person เพิ่มเพดานการใช้จ่ายของไปป์ไลน์';
  }

  @override
  String get workRowApplyIncomplete =>
      'การเปลี่ยนแปลงที่ได้รับอนุมัติของสกิลนี้ทำให้เสร็จไม่ได้ เพราะสกิลเปลี่ยนไปในระหว่างนั้น ข้อเสนอถูกย้อนกลับแล้ว';

  @override
  String get workRowOpenSchedule => 'เปิดตารางเวลา';

  @override
  String get heldSteeringOthersTitle =>
      'พักไว้เพราะการรันจบลงก่อนจะรับข้อความได้ มีเพียงบุคคลที่เขียนข้อความเท่านั้นที่ส่งได้';

  @override
  String get heldSteeringOnlyYours =>
      'จะส่งเฉพาะข้อความของคุณ ข้อความอื่นจะรอให้คนที่เขียนส่งเอง';

  @override
  String heldSteeringWrittenBy(String name) {
    return 'เขียนโดย $name';
  }

  @override
  String get steeringRefusalNotYours =>
      'มีเพียงบุคคลที่เขียนข้อความที่พักไว้เท่านั้นที่ส่งได้ และข้อความเหล่านี้ไม่มีของคุณ';

  @override
  String get steeringRefusalNeedsWrite =>
      'คุณต้องมีสิทธิ์เขียนในรีโพสิทอรีของสเปซนี้ จึงจะปรับทิศทางรันที่ทำงานให้บุคคลอื่นได้';

  @override
  String get refusalPlanAlreadyDecided =>
      'แผนนี้ได้รับการอนุมัติ ปฏิเสธ หรือแทนที่ไปแล้ว';

  @override
  String get refusalConversationNotChild =>
      'หยุดหรือปิดได้ด้วยวิธีนี้เฉพาะการสนทนาย่อยเท่านั้น';

  @override
  String get refusalAgentChildClosed =>
      'การสนทนาย่อยนั้นปิดแล้วและไม่รับข้อความเพิ่มอีก';

  @override
  String get refusalConversationChildTarget =>
      'ใช้การสนทนาย่อยที่นี่ไม่ได้ เลือกการสนทนาแม่ที่การสนทนาย่อยนั้นสังกัดอยู่';

  @override
  String get refusalConversationChildMode => 'เปลี่ยนโหมดของการสนทนาย่อยไม่ได้';

  @override
  String get refusalConversationChildArchive =>
      'การสนทนาย่อยจะถูกเก็บถาวรพร้อมการสนทนาที่สังกัดอยู่ ให้ปิดแทน';

  @override
  String get refusalConversationChildFork =>
      'แยกสาขาการสนทนาย่อยไม่ได้ ให้แยกสาขาการสนทนาหลักแทน';

  @override
  String get refusalAgentTurnCeiling =>
      'การสนทนานี้และการสนทนาย่อยส่งข้อความครบจำนวนที่หนึ่งรอบอนุญาตแล้ว ลองอีกครั้งหลังรอบถัดไปของการสนทนาหลักเริ่ม';

  @override
  String get refusalAgentBusBusy =>
      'การสนทนานี้และการสนทนาย่อยกำลังยุ่งอยู่ ลองอีกครั้งในอีกสักครู่';

  @override
  String get refusalAgentRosterFull =>
      'การสนทนานี้มีการสนทนาย่อยเต็มจำนวนที่รองรับได้แล้ว ปิดหนึ่งรายการก่อน';

  @override
  String get refusalAgentTitleTaken =>
      'การสนทนาย่อยอื่นที่นี่มีชื่อนั้นอยู่แล้ว';

  @override
  String get refusalAgentTitleInvalid =>
      'ชื่อของการสนทนาย่อยต้องมี 1 ถึง 80 อักขระ และห้ามเป็น parent, all หรือ you';

  @override
  String get refusalRunSettingsUnavailable =>
      'เวิร์กสเปซนี้รันโมเดลนั้นไม่ได้อีกแล้ว เลือกโมเดลอื่นแล้วลองอีกครั้ง';

  @override
  String get refusalRunSettingsDefaultUnavailable =>
      'โมเดลเริ่มต้นของเวิร์กสเปซใช้บนเซิร์ฟเวอร์นี้ไม่ได้ เลือกโมเดลสำหรับการสนทนานี้ หรือเปลี่ยนค่าเริ่มต้นในการตั้งค่า → เวิร์กสเปซ → โมเดล บนแอปเดสก์ท็อปหรือเว็บ';

  @override
  String get refusalGoalCheckerUnavailable =>
      'เวิร์กสเปซนี้รันโมเดลตัวตรวจนั้นไม่ได้ เลือกตัวตรวจอื่น';

  @override
  String get refusalApprovalAuthorityRequired =>
      'มีเพียงบุคคลที่เอเจนต์นี้ทำงานให้ หรือผู้ดูแลเวิร์กสเปซ เท่านั้นที่ตอบคำขอนี้ได้';

  @override
  String get refusalPersonAnswersEveryTime =>
      'การกระทำชนิดนี้ต้องถามทุกครั้ง กฎจะอนุญาตไม่ได้';

  @override
  String get refusalStorageBusy =>
      'ฐานข้อมูลของเซิร์ฟเวอร์กำลังไม่ว่างในขณะนี้ ลองใหม่อีกครั้งในอีกสักครู่';

  @override
  String get refusalStorageFull =>
      'พื้นที่ดิสก์ของเซิร์ฟเวอร์เต็ม จึงบันทึกอะไรไม่ได้ เจ้าของเซิร์ฟเวอร์ต้องเพิ่มพื้นที่ว่างก่อน';

  @override
  String get refusalStorageDamaged =>
      'ข้อมูลของเวิร์กสเปซนี้เสียหาย เจ้าของเซิร์ฟเวอร์ต้องกู้คืนจากการสำรองข้อมูล';

  @override
  String get refusalStorageReadOnly =>
      'เวิร์กสเปซนี้เป็นแบบอ่านอย่างเดียวจนกว่าเจ้าของเซิร์ฟเวอร์จะกู้คืนจากการสำรองข้อมูล จึงบันทึกการเปลี่ยนแปลงไม่ได้';

  @override
  String get refusalStorageNewerSchema =>
      'ข้อมูลนี้ถูกเขียนโดยเซิร์ฟเวอร์เวอร์ชันที่ใหม่กว่า อัปเดตเซิร์ฟเวอร์แล้วลองอีกครั้ง';

  @override
  String get refusalStorageForeignFile =>
      'เซิร์ฟเวอร์พบไฟล์ฐานข้อมูลที่ไม่ได้เป็นผู้เขียน เจ้าของเซิร์ฟเวอร์ต้องตรวจสอบโฟลเดอร์ข้อมูลของเซิร์ฟเวอร์';

  @override
  String get refusalWorkspaceDeleted => 'เวิร์กสเปซนี้ถูกลบแล้ว';

  @override
  String get refusalIdempotencyInProgress =>
      'คำขอนี้ยังดำเนินการอยู่ รอให้เสร็จก่อน แล้วค่อยตรวจสอบผลลัพธ์';

  @override
  String workRowSchedulePaused(String name, String who, String agent) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'unnamed': '$name หยุดชั่วคราวตารางเวลาของเอเจนต์ในการสนทนานี้.',
      'other': '$name หยุดชั่วคราวตารางเวลาของ $agent.',
    });
    return '$_temp0';
  }

  @override
  String get goalVerdictObjective => 'วัตถุประสงค์โดยรวม';

  @override
  String get notifDigestRequest => 'รอคำตอบจากคุณ';

  @override
  String get mobileTicketAssigneesLoadFailed =>
      'โหลดรายชื่อคนของเวิร์กสเปซไม่ได้';

  @override
  String get mobileTicketNoAssignees => 'ไม่มีใครในเวิร์กสเปซให้มอบหมาย';

  @override
  String get mobileTicketUnassign => 'ยกเลิกการมอบหมาย';

  @override
  String get ticketStartWithAi => 'เริ่มด้วย AI';

  @override
  String get ticketOpenAiConversation => 'เปิดการสนทนา AI';

  @override
  String get ticketStartNoModel =>
      'ยังไม่มีโมเดลให้เริ่ม ตั้งค่าโมเดลเริ่มต้นของเวิร์กสเปซในแอปเดสก์ท็อปก่อน';

  @override
  String get ticketStartClosed => 'ตั๋วงานนี้ปิดแล้ว';

  @override
  String get ticketStartNoSpace => 'ตั๋วงานนี้ไม่มีสเปซให้ทำงาน';

  @override
  String get ticketStartAlreadyStarted =>
      'มีการสนทนากำลังทำงานกับตั๋วงานนี้อยู่แล้ว';

  @override
  String get runSettingsTitle => 'โมเดล';

  @override
  String get runSettingsModelsFailed => 'โหลดโมเดลไม่ได้';

  @override
  String get runSettingsNoModels =>
      'ไม่มีโมเดลให้ใช้ เชื่อมต่อผู้ให้บริการในแอปเดสก์ท็อป';

  @override
  String get runSettingsEffort => 'ความพยายาม';

  @override
  String get runSettingsEffortDefault => 'ค่าเริ่มต้น';

  @override
  String get runSettingsWorkspaceDefault => 'ใช้ค่าเริ่มต้นของเวิร์กสเปซ';

  @override
  String get runSettingsNoWorkspaceDefault =>
      'ยังไม่ได้ตั้งค่าเริ่มต้นของเวิร์กสเปซ';

  @override
  String get runSettingsPickModel => 'เลือกโมเดล';

  @override
  String get runSettingsProviderSignIn => 'ลงชื่อเข้าใช้ผู้ให้บริการ';

  @override
  String get runSettingsProviderMissing => 'ไม่มีโมเดลที่ใช้ได้';

  @override
  String get composerProviderNoticeOwner =>
      'ยังไม่มีโมเดลที่รันได้ในเวิร์กสเปซนี้ ลงชื่อเข้าใช้ผู้ให้บริการโมเดลในการตั้งค่า → เซิร์ฟเวอร์ → ผู้ให้บริการโมเดลบนแอปเดสก์ท็อปหรือเว็บ เพื่อแชตกับเอเจนต์';

  @override
  String get composerProviderNoticeMember =>
      'ยังไม่มีโมเดลที่รันได้ในเวิร์กสเปซนี้ ขอให้เจ้าของเซิร์ฟเวอร์ลงชื่อเข้าใช้ผู้ให้บริการโมเดลเพื่อให้คุณแชตกับเอเจนต์ได้';

  @override
  String get composerModelsUnknownNotice =>
      'ไม่สามารถอ่านรายการโมเดลที่เวิร์กสเปซนี้รันได้ คุณยังส่งข้อความได้';

  @override
  String get runSettingsModelsUnreadable =>
      'ตอนนี้อ่านรายการโมเดลจากผู้ให้บริการไม่ได้ จึงแสดงรายการโมเดลไม่ได้ ลองใหม่';

  @override
  String runSettingsLanesUnread(String lanes) {
    return 'ไม่สามารถอ่านโมเดลของ $lanes ได้';
  }

  @override
  String runSettingsChipSemantics(String model) {
    return 'โมเดล: $model เปลี่ยนโมเดล';
  }

  @override
  String get runSettingsDefaultMarker => 'ค่าเริ่มต้น';

  @override
  String get agentAssistant => 'ผู้ช่วย';

  @override
  String get agentMessageKindQuestion => 'คำถาม';

  @override
  String get agentMessageKindAnswer => 'คำตอบ';

  @override
  String get agentMessageKindProgress => 'ความคืบหน้า';

  @override
  String get agentMessageKindReport => 'รายงาน';

  @override
  String agentMessageRowSemantics(String from, String to) {
    return 'ข้อความจาก $from ถึง $to';
  }

  @override
  String get agentMessageShowMore => 'แสดงเพิ่ม';

  @override
  String get agentMessageShowLess => 'แสดงน้อยลง';

  @override
  String get progressSubAgentIdle => 'ว่าง';

  @override
  String get progressSubAgentStopped => 'หยุดแล้ว';

  @override
  String get progressSubAgentReadOnly => 'อ่านอย่างเดียว';

  @override
  String get progressStopSubAgent => 'หยุด';

  @override
  String get progressChildConversations => 'การสนทนาย่อย';

  @override
  String get progressNoChildConversations =>
      'เอเจนต์ของการสนทนานี้ยังไม่ได้เริ่มการสนทนาย่อยใด ๆ';

  @override
  String get progressChildQueued => 'อยู่ในคิว';

  @override
  String progressOpenChild(String title) {
    return 'เปิด $title';
  }

  @override
  String progressStopChildTitle(String title) {
    return 'หยุด $title ใช่ไหม?';
  }

  @override
  String get progressStopChildBody =>
      'การรันที่กำลังทำงานอยู่จะหยุด การสนทนาย่อยยังเปิดอยู่ และจะกลับมาทำงานอีกเมื่อคุณเขียนข้อความในนั้น';

  @override
  String get progressCloseChild => 'ปิด';

  @override
  String progressCloseChildTitle(String title) {
    return 'ปิด $title ใช่หรือไม่?';
  }

  @override
  String get progressCloseChildBody =>
      'การรันจะหยุดและการปลุกที่รอดำเนินการอยู่จะถูกยกเลิก การสนทนาแม่จะเขียนลงในการสนทนานี้ไม่ได้อีก การเขียนข้อความในการสนทนานี้ด้วยตัวคุณเองจะเปิดมันอีกครั้ง';

  @override
  String get progressRunChecker => 'ตัวตรวจ';

  @override
  String get progressRunSubagent => 'ซับเอเจนต์';

  @override
  String get goalCheckerDefault => 'ตัวตรวจเริ่มต้น';

  @override
  String get goalCheckerDefaultDetail => 'ตัวตรวจของสเปซ หรือโมเดลของการสนทนา';

  @override
  String goalCheckerModel(String model) {
    return 'ตรวจโดย $model';
  }

  @override
  String get workModel => 'โมเดล';

  @override
  String get workModelConversation => 'โมเดลของการสนทนา';

  @override
  String get workModelConversationDetail =>
      'สิ่งที่การสนทนาใช้รัน หรือค่าเริ่มต้นของเวิร์กสเปซ';

  @override
  String get refusalConversationArchived =>
      'การสนทนานี้ถูกเก็บถาวรแล้ว เลิกเก็บถาวรเพื่อเริ่มเอเจนต์อีกครั้ง';

  @override
  String get refusalSpaceArchived =>
      'สเปซนี้ถูกเก็บถาวร เลิกเก็บถาวรเพื่อเริ่มเอเจนต์อีกครั้ง';

  @override
  String get childStateHeld => 'พักไว้';

  @override
  String get childStateWaiting => 'รออยู่';

  @override
  String get workRunSettingsMissing =>
      'เลือกโมเดลก่อน การสนทนานี้ไม่มีโมเดล และเวิร์กสเปซก็ไม่มีค่าเริ่มต้น';
}
